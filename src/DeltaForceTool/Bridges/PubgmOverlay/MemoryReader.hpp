#pragma once

#include <cstddef>
#include <cstdint>
#include <mach/mach.h>
#include <string>
#include <vector>

namespace re_tempmail {

enum class MemBackend {
    None = 0,
    LibJailbreak,   // /.jbroot/basebin/libjailbreak.dylib (Dopamine rootless)
    KernelKrw,      // kexploit_opa334 + self-calibrated pmap/ttep page table walk
    MachTask,       // processor_set_tasks / task_for_pid + vm_read_overwrite
    MachIpc         // mach_msg 0x418-byte daemon RPC
};

/**
 * MemoryReader with Dopamine libjailbreak, kexploit_opa334 KernelKrw,
 * processor_set/task_for_pid, and Mach IPC backends.
 */
class MemoryReader {
public:
    MemoryReader() = default;
    ~MemoryReader();

    MemoryReader(const MemoryReader&) = delete;
    MemoryReader& operator=(const MemoryReader&) = delete;

    bool init_symbols();
    bool attach_pubgm();
    bool attach_pid(pid_t pid);
    void detach();

    bool is_attached() const noexcept { return backend_ != MemBackend::None; }
    MemBackend backend() const noexcept { return backend_; }
    pid_t pid() const noexcept { return target_pid_; }
    mach_port_t task_port() const noexcept { return target_task_; }
    uintptr_t module_base() const noexcept { return module_base_; }

    bool read_bytes(uintptr_t address, void* out_buf, size_t size) const;
    bool write_bytes(uintptr_t address, const void* data, size_t size) const;

    template <typename T>
    bool read(uintptr_t address, T& out) const {
        return read_bytes(address, &out, sizeof(T));
    }

    template <typename T>
    T read_or(uintptr_t address, T fallback = T{}) const {
        T val{};
        if (!read_bytes(address, &val, sizeof(T))) {
            return fallback;
        }
        return val;
    }

    static bool is_valid_ptr(uintptr_t ptr) noexcept {
        return ptr > 0x100000000ULL && ptr < 0x2000000000ULL;
    }

    static const std::vector<const char*>& supported_bundles();

private:
    using JbClientInitFn = int (*)(void);
    using JbProcFindFn = uint64_t (*)(pid_t pid);
    using JbProcTaskFn = uint64_t (*)(uint64_t proc);
    using JbKReadWriteFn = int (*)(uint64_t kaddr, void* buf, size_t size);
    using JbVReadWriteFn = int (*)(uint64_t ttep, uint64_t va, void* buf, size_t size);

    using TaskForPidFn = kern_return_t (*)(mach_port_name_t, int, mach_port_name_t*);
    using ProcessorSetDefaultFn = kern_return_t (*)(mach_port_t, mach_port_t*);
    using HostProcessorSetPrivFn = kern_return_t (*)(mach_port_t, mach_port_t, mach_port_t*);
    using ProcessorSetTasksFn = kern_return_t (*)(mach_port_t, mach_port_array_t*, mach_msg_type_number_t*);
    using PidForTaskFn = kern_return_t (*)(mach_port_t, int*);
    using VmReadOverwriteFn = kern_return_t (*)(vm_map_t, vm_address_t, vm_size_t, vm_address_t, vm_size_t*);

    void* libjb_handle_ = nullptr;
    JbClientInitFn fn_jb_init_ = nullptr;
    JbProcFindFn fn_proc_find_ = nullptr;
    JbProcTaskFn fn_proc_task_ = nullptr;
    JbKReadWriteFn fn_kreadbuf_ = nullptr;
    JbKReadWriteFn fn_kwritebuf_ = nullptr;
    JbVReadWriteFn fn_vreadbuf_ = nullptr;
    JbVReadWriteFn fn_vwritebuf_ = nullptr;

    TaskForPidFn fn_task_for_pid_ = nullptr;
    ProcessorSetDefaultFn fn_pset_default_ = nullptr;
    HostProcessorSetPrivFn fn_host_pset_priv_ = nullptr;
    ProcessorSetTasksFn fn_pset_tasks_ = nullptr;
    PidForTaskFn fn_pid_for_task_ = nullptr;
    VmReadOverwriteFn fn_vm_read_overwrite_ = nullptr;

    MemBackend backend_ = MemBackend::None;
    pid_t target_pid_ = -1;
    mach_port_t target_task_ = MACH_PORT_NULL;
    mach_port_t ipc_port_ = MACH_PORT_NULL;
    uint64_t target_proc_kaddr_ = 0;
    uint64_t target_task_kaddr_ = 0;
    uint64_t target_ttep_ = 0;
    uint64_t target_tte_va_ = 0;
    uintptr_t module_base_ = 0;

    // Self-calibrated KernelKrw page-table walker parameters
    bool krw_calibrated_ = false;
    bool krw_use_l0_ = false;
    uint32_t off_vm_map_pmap_ = 0;
    uint32_t off_pmap_tte_ = 0;
    uint32_t off_pmap_ttep_ = 0;
    uint64_t ptov_offset_ = 0;

    bool init_libjailbreak();
    bool calibrate_kernel_pmap();
    bool attach_kernel_proc(pid_t pid, uint64_t proc_kaddr);
    uintptr_t resolve_kernel_module_base(uint64_t vm_map_kaddr) const;
    bool walk_va_to_pa(uint64_t tte_va, uint64_t ptov, bool use_l0, uint64_t va, uint64_t* out_pa) const;
    bool find_task_via_processor_set(pid_t pid, mach_port_t& out_task) const;
    bool read_via_mach_ipc(uintptr_t address, void* out_buf, size_t size) const;
};

} // namespace re_tempmail
