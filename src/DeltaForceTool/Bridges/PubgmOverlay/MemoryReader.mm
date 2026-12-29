#include "MemoryReader.hpp"

#include <algorithm>
#include <cstring>
#include <dlfcn.h>
#include <sys/sysctl.h>
#include <unistd.h>
#include <vector>

extern "C" {
#import "../KernelExploitBridge.h"
#import "../kexploit/krw.h"
#import "../kexploit/kutils.h"
#import "../kexploit/offsets.h"
}

namespace re_tempmail {

namespace {

constexpr uint64_t kPageSize16K = 0x4000ULL;
constexpr uint64_t kPageMask16K = kPageSize16K - 1ULL;
constexpr uint64_t kPteAddrMask16K = 0x0000FFFFFFFFC000ULL;

struct MachIpcReadRequest {
    mach_msg_header_t header;
    uint32_t op_code;
    int32_t pid;
    uint64_t address;
    uint64_t size;
    uint8_t payload[0x418 - sizeof(mach_msg_header_t) - 24];
};

struct IosKinfoProc {
    uint8_t pad0[40];
    int32_t p_pid;
    uint8_t pad1[199];
    char p_comm[17];
    uint8_t pad2[648 - 40 - 4 - 199 - 17];
};

bool is_valid_proc_kaddr(uint64_t proc) {
    return proc != 0 && proc != UINT64_MAX && is_kaddr_valid(proc);
}

uint64_t find_kernel_proc_by_prefix(const char* prefix, size_t prefix_len, pid_t* out_pid) {
    if (!is_kernel_rw_active()) return 0;
    uint64_t start = proc_self();
    if (!is_valid_proc_kaddr(start)) return 0;

    for (int dir = 0; dir < 2; ++dir) {
        uint64_t proc = start;
        for (int steps = 0; steps < 4096 && is_valid_proc_kaddr(proc); ++steps) {
            char* name = proc_get_p_name(proc);
            if (name && std::strncmp(name, prefix, prefix_len) == 0) {
                if (out_pid) {
                    *out_pid = static_cast<pid_t>(kread32(proc + off_proc_p_pid));
                }
                return proc;
            }
            proc = kread64(proc + (dir == 0 ? off_proc_p_list_le_next : off_proc_p_list_le_prev));
        }
    }
    return 0;
}

} // namespace

const std::vector<const char*>& MemoryReader::supported_bundles() {
    static const std::vector<const char*> kBundles = {
        "com.tencent.ig",       // Global
        "com.pubg.krmobile",    // KR
        "vn.vng.pubgmobile",    // VN
        "com.rekoo.pubgm",      // TW
        "com.pubg.imobile",     // BGMI
        "com.tencent.igfit"
    };
    return kBundles;
}

MemoryReader::~MemoryReader() {
    detach();
    if (libjb_handle_) {
        dlclose(libjb_handle_);
        libjb_handle_ = nullptr;
    }
}

bool MemoryReader::init_libjailbreak() {
    const char* paths[] = {
        "/.jbroot/basebin/libjailbreak.dylib",
        "/basebin/libjailbreak.dylib"
    };
    for (const char* p : paths) {
        libjb_handle_ = dlopen(p, RTLD_LAZY);
        if (libjb_handle_) break;
    }
    if (!libjb_handle_) return false;

    fn_jb_init_ = reinterpret_cast<JbClientInitFn>(dlsym(libjb_handle_, "jbclient_initialize_primitives"));
    fn_proc_find_ = reinterpret_cast<JbProcFindFn>(dlsym(libjb_handle_, "proc_find"));
    fn_proc_task_ = reinterpret_cast<JbProcTaskFn>(dlsym(libjb_handle_, "proc_task"));
    fn_kreadbuf_ = reinterpret_cast<JbKReadWriteFn>(dlsym(libjb_handle_, "kreadbuf"));
    fn_kwritebuf_ = reinterpret_cast<JbKReadWriteFn>(dlsym(libjb_handle_, "kwritebuf"));
    fn_vreadbuf_ = reinterpret_cast<JbVReadWriteFn>(dlsym(libjb_handle_, "vreadbuf"));
    fn_vwritebuf_ = reinterpret_cast<JbVReadWriteFn>(dlsym(libjb_handle_, "vwritebuf"));

    if (fn_jb_init_) {
        fn_jb_init_();
    }
    return fn_vreadbuf_ != nullptr || fn_kreadbuf_ != nullptr;
}

bool MemoryReader::init_symbols() {
    init_libjailbreak();

    void* libkernel = dlopen("/usr/lib/system/libsystem_kernel.dylib", RTLD_LAZY);
    if (!libkernel) libkernel = RTLD_DEFAULT;

    fn_task_for_pid_ = reinterpret_cast<TaskForPidFn>(dlsym(libkernel, "task_for_pid"));
    fn_pset_default_ = reinterpret_cast<ProcessorSetDefaultFn>(dlsym(libkernel, "processor_set_default"));
    fn_host_pset_priv_ = reinterpret_cast<HostProcessorSetPrivFn>(dlsym(libkernel, "host_processor_set_priv"));
    fn_pset_tasks_ = reinterpret_cast<ProcessorSetTasksFn>(dlsym(libkernel, "processor_set_tasks"));
    fn_pid_for_task_ = reinterpret_cast<PidForTaskFn>(dlsym(libkernel, "pid_for_task"));
    fn_vm_read_overwrite_ = reinterpret_cast<VmReadOverwriteFn>(dlsym(libkernel, "vm_read_overwrite"));

    return is_kernel_rw_active() || fn_vreadbuf_ != nullptr || fn_vm_read_overwrite_ != nullptr;
}

bool MemoryReader::walk_va_to_pa(uint64_t tte_va, uint64_t ptov, bool use_l0, uint64_t va, uint64_t* out_pa) const {
    if (!is_kaddr_valid(tte_va) || !out_pa) return false;
    uint64_t table_va = tte_va;

    if (use_l0) {
        uint64_t l0_idx = (va >> 47) & 0x7FFULL;
        uint64_t l0e = kread64(table_va + l0_idx * 8ULL);
        if ((l0e & 0x3ULL) != 0x3ULL) return false;
        table_va = (l0e & kPteAddrMask16K) + ptov;
        if (!is_kaddr_valid(table_va)) return false;
    }

    uint64_t l1_idx = (va >> 36) & 0x7FFULL;
    uint64_t l1e = kread64(table_va + l1_idx * 8ULL);
    if ((l1e & 0x1ULL) == 0) return false;
    if ((l1e & 0x2ULL) == 0) {
        *out_pa = (l1e & 0x0000FFF000000000ULL) | (va & 0x0000000FFFFFFFFFULL);
        return true;
    }
    table_va = (l1e & kPteAddrMask16K) + ptov;
    if (!is_kaddr_valid(table_va)) return false;

    uint64_t l2_idx = (va >> 25) & 0x7FFULL;
    uint64_t l2e = kread64(table_va + l2_idx * 8ULL);
    if ((l2e & 0x1ULL) == 0) return false;
    if ((l2e & 0x2ULL) == 0) {
        *out_pa = (l2e & 0x0000FFFFFE000000ULL) | (va & 0x01FFFFFFULL);
        return true;
    }
    table_va = (l2e & kPteAddrMask16K) + ptov;
    if (!is_kaddr_valid(table_va)) return false;

    uint64_t l3_idx = (va >> 14) & 0x7FFULL;
    uint64_t l3e = kread64(table_va + l3_idx * 8ULL);
    if ((l3e & 0x3ULL) != 0x3ULL) return false;

    *out_pa = (l3e & kPteAddrMask16K) | (va & kPageMask16K);
    return true;
}

bool MemoryReader::calibrate_kernel_pmap() {
    if (krw_calibrated_) return true;
    if (!is_kernel_rw_active()) return false;

    uint64_t self_task = task_self();
    if (!is_kaddr_valid(self_task)) return false;
    uint64_t self_map = task_get_vm_map(self_task);
    if (!is_kaddr_valid(self_map)) return false;

    volatile uint64_t probe_magic = 0x4153545249584B52ULL;
    uint64_t probe_va = reinterpret_cast<uint64_t>(&probe_magic);

    for (uint32_t off_pmap = 0x38; off_pmap <= 0x80; off_pmap += 8) {
        uint64_t pmap = kread_ptr(self_map + off_pmap);
        if (!is_kaddr_valid(pmap)) continue;

        for (uint32_t off_tte = 0x00; off_tte <= 0x48; off_tte += 8) {
            uint64_t cand_tte = kread_ptr(pmap + off_tte);
            uint64_t cand_ttep = kread64(pmap + off_tte + 8);
            if (!is_kaddr_valid(cand_tte)) continue;
            if ((cand_tte & kPageMask16K) != 0 || (cand_ttep & kPageMask16K) != 0) continue;
            if (cand_ttep < 0x100000000ULL || cand_ttep >= 0x4000000000ULL) continue;

            uint64_t ptov = cand_tte - cand_ttep;
            for (int l0 = 0; l0 <= 1; ++l0) {
                uint64_t pa = 0;
                if (walk_va_to_pa(cand_tte, ptov, l0 != 0, probe_va, &pa)) {
                    uint64_t readback = kread64(pa + ptov);
                    if (readback == probe_magic) {
                        off_vm_map_pmap_ = off_pmap;
                        off_pmap_tte_ = off_tte;
                        off_pmap_ttep_ = off_tte + 8;
                        ptov_offset_ = ptov;
                        krw_use_l0_ = (l0 != 0);
                        krw_calibrated_ = true;
                        printf("[+] KernelKrw calibrated: vm_map+0x%x pmap+0x%x ptov=0x%llx l0=%d\n",
                               off_vm_map_pmap_, off_pmap_tte_, ptov_offset_, krw_use_l0_ ? 1 : 0);
                        return true;
                    }
                }
            }
        }
    }
    printf("[-] KernelKrw calibrate_kernel_pmap failed\n");
    return false;
}

uintptr_t MemoryReader::resolve_kernel_module_base(uint64_t vm_map_kaddr) const {
    if (!is_kaddr_valid(vm_map_kaddr) || !krw_calibrated_ || !is_kaddr_valid(target_tte_va_)) {
        return 0x100000000ULL;
    }

    uint64_t hdr = vm_map_kaddr + off_vm_map_hdr;
    uint32_t nentries = kread32(hdr + off_vm_map_header_nentries);
    if (nentries == 0 || nentries > 8192) {
        return 0x100000000ULL;
    }

    uint64_t entry = kread64(hdr + off_vm_map_header_links_next);
    for (uint32_t i = 0; i < nentries && is_kaddr_valid(entry); ++i) {
        uint64_t start = kread64(entry + 0x10);
        if (start >= 0x100000000ULL && start < 0x200000000ULL && (start & kPageMask16K) == 0) {
            uint32_t header[4]{};
            if (read_bytes(static_cast<uintptr_t>(start), header, sizeof(header))) {
                if (header[0] == 0xFEEDFACFU && header[3] == 2U /* MH_EXECUTE */) {
                    return static_cast<uintptr_t>(start);
                }
            }
        }
        entry = kread64(entry + off_vm_map_entry_links_next);
    }
    return 0x100000000ULL;
}

bool MemoryReader::attach_kernel_proc(pid_t pid, uint64_t proc_kaddr) {
    if (!is_valid_proc_kaddr(proc_kaddr) || !calibrate_kernel_pmap()) {
        return false;
    }

    uint64_t task = proc_task(proc_kaddr);
    if (!is_kaddr_valid(task)) return false;

    uint64_t vm_map = task_get_vm_map(task);
    if (!is_kaddr_valid(vm_map)) return false;

    uint64_t pmap = kread_ptr(vm_map + off_vm_map_pmap_);
    if (!is_kaddr_valid(pmap)) return false;

    uint64_t tte_va = kread_ptr(pmap + off_pmap_tte_);
    uint64_t ttep = kread64(pmap + off_pmap_ttep_);
    if (!is_kaddr_valid(tte_va) || ttep == 0) return false;

    target_pid_ = pid;
    target_proc_kaddr_ = proc_kaddr;
    target_task_kaddr_ = task;
    target_ttep_ = ttep;
    target_tte_va_ = tte_va;
    backend_ = MemBackend::KernelKrw;
    module_base_ = resolve_kernel_module_base(vm_map);
    printf("[+] KernelKrw attached pid=%d ttep=0x%llx module_base=0x%llx\n",
           pid, target_ttep_, static_cast<uint64_t>(module_base_));
    return true;
}

bool MemoryReader::find_task_via_processor_set(pid_t pid, mach_port_t& out_task) const {
    if (!fn_pset_default_ || !fn_host_pset_priv_ || !fn_pset_tasks_ || !fn_pid_for_task_) {
        return false;
    }

    mach_port_t pset = MACH_PORT_NULL;
    mach_port_t pset_priv = MACH_PORT_NULL;
    if (fn_pset_default_(mach_host_self(), &pset) != KERN_SUCCESS) return false;
    if (fn_host_pset_priv_(mach_host_self(), pset, &pset_priv) != KERN_SUCCESS) return false;

    mach_port_array_t tasks = nullptr;
    mach_msg_type_number_t count = 0;
    if (fn_pset_tasks_(pset_priv, &tasks, &count) != KERN_SUCCESS || !tasks) {
        return false;
    }

    bool found = false;
    for (mach_msg_type_number_t i = 0; i < count; ++i) {
        int t_pid = -1;
        if (fn_pid_for_task_(tasks[i], &t_pid) == KERN_SUCCESS && t_pid == pid) {
            out_task = tasks[i];
            found = true;
        } else {
            mach_port_deallocate(mach_task_self(), tasks[i]);
        }
    }
    vm_deallocate(mach_task_self(), reinterpret_cast<vm_address_t>(tasks), count * sizeof(mach_port_t));
    return found;
}

bool MemoryReader::attach_pubgm() {
    if (is_attached()) return true;

    // 1. Kernel proc_list scan (bypasses sandbox sysctl restrictions)
    if (is_kernel_rw_active()) {
        pid_t kpid = -1;
        uint64_t proc = find_kernel_proc_by_prefix("ShadowTrackerEx", 15, &kpid);
        if (is_valid_proc_kaddr(proc) && kpid > 0) {
            if (attach_kernel_proc(kpid, proc)) {
                return true;
            }
        }
    }

    // 2. Fallback to sysctl KERN_PROC_ALL
    int mib[4] = {CTL_KERN, KERN_PROC, KERN_PROC_ALL, 0};
    size_t buf_size = 0;
    if (sysctl(mib, 4, nullptr, &buf_size, nullptr, 0) != 0 || buf_size == 0) {
        return false;
    }

    std::vector<uint8_t> buf(buf_size);
    if (sysctl(mib, 4, buf.data(), &buf_size, nullptr, 0) != 0) {
        return false;
    }

#ifdef KERN_PROC_PID
    const auto* procs = reinterpret_cast<const struct kinfo_proc*>(buf.data());
    size_t count = buf_size / sizeof(struct kinfo_proc);
    for (size_t i = 0; i < count; ++i) {
        if (std::strncmp(procs[i].kp_proc.p_comm, "ShadowTrackerEx", 15) == 0) {
            return attach_pid(procs[i].kp_proc.p_pid);
        }
    }
#else
    const auto* procs = reinterpret_cast<const IosKinfoProc*>(buf.data());
    size_t count = buf_size / sizeof(IosKinfoProc);
    for (size_t i = 0; i < count; ++i) {
        if (std::strncmp(procs[i].p_comm, "ShadowTrackerEx", 15) == 0) {
            return attach_pid(procs[i].p_pid);
        }
    }
#endif
    return false;
}

bool MemoryReader::attach_pid(pid_t pid) {
    detach();
    if (pid <= 0) return false;
    init_symbols();

    // 1. Dopamine libjailbreak kernel primitives
    if (fn_proc_find_ && fn_vreadbuf_) {
        target_proc_kaddr_ = fn_proc_find_(pid);
        if (target_proc_kaddr_ != 0) {
            if (fn_proc_task_) {
                target_task_kaddr_ = fn_proc_task_(target_proc_kaddr_);
            }
            target_pid_ = pid;
            backend_ = MemBackend::LibJailbreak;
            module_base_ = 0x100000000ULL;
            return true;
        }
    }

    // 2. kexploit_opa334 KernelKrw (non-jailbroken iOS 15-18.7.1 & 26.x)
    if (is_kernel_rw_active()) {
        uint64_t proc = proc_find(pid);
        if (is_valid_proc_kaddr(proc) && attach_kernel_proc(pid, proc)) {
            return true;
        }
    }

    // 3. processor_set_tasks / task_for_pid
    mach_port_t task = MACH_PORT_NULL;
    if (find_task_via_processor_set(pid, task) ||
        (fn_task_for_pid_ && fn_task_for_pid_(mach_task_self(), pid, &task) == KERN_SUCCESS)) {
        if (task != MACH_PORT_NULL) {
            target_pid_ = pid;
            target_task_ = task;
            backend_ = MemBackend::MachTask;
            vm_address_t addr = 0x100000000ULL;
            vm_size_t size = 0;
            vm_region_basic_info_data_64_t info{};
            mach_msg_type_number_t info_count = VM_REGION_BASIC_INFO_COUNT_64;
            mach_port_t obj_name = MACH_PORT_NULL;
            if (vm_region_64(task, &addr, &size, VM_REGION_BASIC_INFO_64,
                             reinterpret_cast<vm_region_info_t>(&info), &info_count, &obj_name) == KERN_SUCCESS) {
                module_base_ = static_cast<uintptr_t>(addr);
            }
            return true;
        }
    }

    return false;
}

void MemoryReader::detach() {
    if (target_task_ != MACH_PORT_NULL) {
        mach_port_deallocate(mach_task_self(), target_task_);
        target_task_ = MACH_PORT_NULL;
    }
    if (ipc_port_ != MACH_PORT_NULL) {
        mach_port_deallocate(mach_task_self(), ipc_port_);
        ipc_port_ = MACH_PORT_NULL;
    }
    backend_ = MemBackend::None;
    target_pid_ = -1;
    target_proc_kaddr_ = 0;
    target_task_kaddr_ = 0;
    target_ttep_ = 0;
    target_tte_va_ = 0;
    module_base_ = 0;
}

bool MemoryReader::read_bytes(uintptr_t address, void* out_buf, size_t size) const {
    if (!out_buf || size == 0 || !is_valid_ptr(address) || size > 0x1000000) {
        return false;
    }

    switch (backend_) {
        case MemBackend::LibJailbreak:
            if (fn_vreadbuf_ && target_ttep_ != 0) {
                return fn_vreadbuf_(target_ttep_, static_cast<uint64_t>(address), out_buf, size) == 0;
            }
            return false;
        case MemBackend::KernelKrw: {
            if (!krw_calibrated_ || !is_kaddr_valid(target_tte_va_)) return false;
            uint8_t* dst = static_cast<uint8_t*>(out_buf);
            size_t offset = 0;
            while (offset < size) {
                uint64_t cur_va = static_cast<uint64_t>(address) + offset;
                uint64_t page_rem = kPageSize16K - (cur_va & kPageMask16K);
                size_t chunk = std::min<size_t>(size - offset, static_cast<size_t>(page_rem));
                uint64_t pa = 0;
                if (!walk_va_to_pa(target_tte_va_, ptov_offset_, krw_use_l0_, cur_va, &pa)) {
                    return false;
                }
                uint64_t kva = pa + ptov_offset_;
                if (!is_kaddr_valid(kva)) return false;
                kreadbuf(kva, dst + offset, chunk);
                offset += chunk;
            }
            return true;
        }
        case MemBackend::MachTask:
            if (fn_vm_read_overwrite_ && target_task_ != MACH_PORT_NULL) {
                vm_size_t out_size = 0;
                return fn_vm_read_overwrite_(
                    target_task_,
                    static_cast<vm_address_t>(address),
                    static_cast<vm_size_t>(size),
                    reinterpret_cast<vm_address_t>(out_buf),
                    &out_size
                ) == KERN_SUCCESS && out_size == size;
            }
            return false;
        case MemBackend::MachIpc:
            return read_via_mach_ipc(address, out_buf, size);
        default:
            return false;
    }
}

bool MemoryReader::write_bytes(uintptr_t address, const void* data, size_t size) const {
    if (!data || size == 0 || !is_valid_ptr(address)) return false;

    if (backend_ == MemBackend::LibJailbreak && fn_vwritebuf_ && target_ttep_ != 0) {
        return fn_vwritebuf_(target_ttep_, static_cast<uint64_t>(address), const_cast<void*>(data), size) == 0;
    }

    if (backend_ == MemBackend::KernelKrw && krw_calibrated_ && is_kaddr_valid(target_tte_va_)) {
        const uint8_t* src = static_cast<const uint8_t*>(data);
        size_t offset = 0;
        while (offset < size) {
            uint64_t cur_va = static_cast<uint64_t>(address) + offset;
            uint64_t page_rem = kPageSize16K - (cur_va & kPageMask16K);
            size_t chunk = std::min<size_t>(size - offset, static_cast<size_t>(page_rem));
            uint64_t pa = 0;
            if (!walk_va_to_pa(target_tte_va_, ptov_offset_, krw_use_l0_, cur_va, &pa)) {
                return false;
            }
            uint64_t kva = pa + ptov_offset_;
            if (!is_kaddr_valid(kva)) return false;
            kwritebuf(kva, src + offset, chunk);
            offset += chunk;
        }
        return true;
    }

    return false;
}

bool MemoryReader::read_via_mach_ipc(uintptr_t address, void* out_buf, size_t size) const {
    if (ipc_port_ == MACH_PORT_NULL || size > sizeof(MachIpcReadRequest::payload)) {
        return false;
    }

    MachIpcReadRequest msg{};
    msg.header.msgh_bits = MACH_MSGH_BITS(MACH_MSG_TYPE_COPY_SEND, MACH_MSG_TYPE_MAKE_SEND_ONCE);
    msg.header.msgh_size = sizeof(MachIpcReadRequest);
    msg.header.msgh_remote_port = ipc_port_;
    msg.header.msgh_local_port = mig_get_reply_port();
    msg.header.msgh_id = 0x50C;
    msg.op_code = 1;
    msg.pid = target_pid_;
    msg.address = static_cast<uint64_t>(address);
    msg.size = static_cast<uint64_t>(size);

    kern_return_t kr = mach_msg(
        &msg.header,
        MACH_SEND_MSG | MACH_RCV_MSG,
        sizeof(MachIpcReadRequest),
        sizeof(MachIpcReadRequest),
        msg.header.msgh_local_port,
        MACH_MSG_TIMEOUT_NONE,
        MACH_PORT_NULL
    );
    if (kr != KERN_SUCCESS) return false;

    std::memcpy(out_buf, msg.payload, size);
    return true;
}

} // namespace re_tempmail
