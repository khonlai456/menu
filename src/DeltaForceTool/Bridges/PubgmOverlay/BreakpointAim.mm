#include "BreakpointAim.hpp"

#include <cstring>
#include <dlfcn.h>
#include <mach/arm/thread_status.h>

namespace re_tempmail {

namespace {
using MachPortAllocFn = kern_return_t (*)(ipc_space_t, mach_port_right_t, mach_port_t*);
using MachPortInsertRightFn = kern_return_t (*)(ipc_space_t, mach_port_t, mach_port_t, mach_msg_type_name_t);
using TaskSetExceptionPortsFn = kern_return_t (*)(task_t, exception_mask_t, mach_port_t, exception_behavior_t, thread_state_flavor_t);
using TaskThreadsFn = kern_return_t (*)(task_t, thread_act_array_t*, mach_msg_type_number_t*);
using ThreadGetStateFn = kern_return_t (*)(thread_act_t, thread_state_flavor_t, thread_state_t, mach_msg_type_number_t*);
using ThreadSetStateFn = kern_return_t (*)(thread_act_t, thread_state_flavor_t, thread_state_t, mach_msg_type_number_t);

struct MachExceptionMsg {
    mach_msg_header_t header;
    NDR_record_t ndr;
    exception_type_t exception;
    mach_msg_type_number_t code_cnt;
    int64_t code[2];
    int flavor;
    mach_msg_type_number_t old_state_cnt;
    arm_thread_state64_t old_state;
    uint8_t pad[128];
};
} // namespace

BreakpointSilentAim::~BreakpointSilentAim() {
    uninstall();
}

bool BreakpointSilentAim::install(mach_port_t target_task, uintptr_t hook_address) {
    if (installed_.load() || target_task == MACH_PORT_NULL || hook_address == 0) {
        return false;
    }

    auto fn_alloc = reinterpret_cast<MachPortAllocFn>(dlsym(RTLD_DEFAULT, "mach_port_allocate"));
    auto fn_insert = reinterpret_cast<MachPortInsertRightFn>(dlsym(RTLD_DEFAULT, "mach_port_insert_right"));
    auto fn_set_exc = reinterpret_cast<TaskSetExceptionPortsFn>(dlsym(RTLD_DEFAULT, "task_set_exception_ports"));
    auto fn_threads = reinterpret_cast<TaskThreadsFn>(dlsym(RTLD_DEFAULT, "task_threads"));
    auto fn_get_state = reinterpret_cast<ThreadGetStateFn>(dlsym(RTLD_DEFAULT, "thread_get_state"));
    auto fn_set_state = reinterpret_cast<ThreadSetStateFn>(dlsym(RTLD_DEFAULT, "thread_set_state"));

    if (!fn_alloc || !fn_insert || !fn_set_exc || !fn_threads || !fn_get_state || !fn_set_state) {
        return false;
    }

    if (fn_alloc(mach_task_self(), MACH_PORT_RIGHT_RECEIVE, &exception_port_) != KERN_SUCCESS) {
        return false;
    }
    if (fn_insert(mach_task_self(), exception_port_, exception_port_, MACH_MSG_TYPE_MAKE_SEND) != KERN_SUCCESS) {
        mach_port_deallocate(mach_task_self(), exception_port_);
        exception_port_ = MACH_PORT_NULL;
        return false;
    }

    kern_return_t kr = fn_set_exc(
        target_task,
        EXC_MASK_BREAKPOINT,
        exception_port_,
        EXCEPTION_STATE | MACH_EXCEPTION_CODES,
        ARM_THREAD_STATE64
    );
    if (kr != KERN_SUCCESS) {
        uninstall();
        return false;
    }

    thread_act_array_t threads = nullptr;
    mach_msg_type_number_t count = 0;
    if (fn_threads(target_task, &threads, &count) == KERN_SUCCESS && threads) {
        for (mach_msg_type_number_t i = 0; i < count; ++i) {
            arm_debug_state64_t dbg{};
            mach_msg_type_number_t dbg_count = ARM_DEBUG_STATE64_COUNT;
            if (fn_get_state(threads[i], ARM_DEBUG_STATE64, reinterpret_cast<thread_state_t>(&dbg), &dbg_count) == KERN_SUCCESS) {
                dbg.__bvr[0] = hook_address;
                dbg.__bcr[0] = 0x1E5; // Enable hardware breakpoint 0
                fn_set_state(threads[i], ARM_DEBUG_STATE64, reinterpret_cast<thread_state_t>(&dbg), ARM_DEBUG_STATE64_COUNT);
            }
            mach_port_deallocate(mach_task_self(), threads[i]);
        }
        vm_deallocate(mach_task_self(), reinterpret_cast<vm_address_t>(threads), count * sizeof(thread_act_t));
    }

    target_task_ = target_task;
    hook_address_ = hook_address;
    stop_requested_.store(false);
    installed_.store(true);
    listener_thread_ = std::thread(&BreakpointSilentAim::exception_loop, this);
    return true;
}

void BreakpointSilentAim::exception_loop() {
    while (!stop_requested_.load() && exception_port_ != MACH_PORT_NULL) {
        MachExceptionMsg req{};
        kern_return_t kr = mach_msg(
            &req.header,
            MACH_RCV_MSG | MACH_RCV_TIMEOUT,
            0,
            sizeof(req),
            exception_port_,
            100, // 100ms timeout for clean shutdown
            MACH_PORT_NULL
        );
        if (kr == MACH_RCV_TIMED_OUT) {
            continue;
        }
        if (kr != KERN_SUCCESS) {
            break;
        }

        // Advance PC past the hooked instruction and inject pitch/yaw into target registers
        // when triggered at hook_address_ (exact register convention depends on target UE4 function).
        if (req.old_state.__pc == hook_address_) {
            uint32_t pitch_bits = 0;
            uint32_t yaw_bits = 0;
            float p = target_pitch_.load();
            float y = target_yaw_.load();
            std::memcpy(&pitch_bits, &p, sizeof(pitch_bits));
            std::memcpy(&yaw_bits, &y, sizeof(yaw_bits));
            req.old_state.__x[0] = static_cast<uint64_t>(pitch_bits);
            req.old_state.__x[1] = static_cast<uint64_t>(yaw_bits);
            req.old_state.__pc += 4;
        }

        // Send exact 0x24-byte (36-byte) MIG exception reply observed at 0x1001644e0..0x100164518
        struct MachExceptionReply {
            mach_msg_header_t header;
            NDR_record_t ndr;
            kern_return_t ret_code;
        } reply{};
        static_assert(sizeof(MachExceptionReply) == 0x24, "MIG reply must be 0x24 bytes");
        reply.header.msgh_bits = MACH_MSGH_BITS(MACH_MSGH_BITS_REMOTE(req.header.msgh_bits), 0);
        reply.header.msgh_size = sizeof(reply);
        reply.header.msgh_remote_port = req.header.msgh_remote_port;
        reply.header.msgh_id = req.header.msgh_id + 100;
        reply.ndr = NDR_record;
        reply.ret_code = KERN_SUCCESS;
        mach_msg(&reply.header, MACH_SEND_MSG, sizeof(reply), 0, MACH_PORT_NULL, MACH_MSG_TIMEOUT_NONE, MACH_PORT_NULL);
    }
}

void BreakpointSilentAim::uninstall() {
    stop_requested_.store(true);
    if (listener_thread_.joinable()) {
        listener_thread_.join();
    }

    if (installed_.load() && target_task_ != MACH_PORT_NULL) {
        auto fn_threads = reinterpret_cast<TaskThreadsFn>(dlsym(RTLD_DEFAULT, "task_threads"));
        auto fn_get_state = reinterpret_cast<ThreadGetStateFn>(dlsym(RTLD_DEFAULT, "thread_get_state"));
        auto fn_set_state = reinterpret_cast<ThreadSetStateFn>(dlsym(RTLD_DEFAULT, "thread_set_state"));
        if (fn_threads && fn_get_state && fn_set_state) {
            thread_act_array_t threads = nullptr;
            mach_msg_type_number_t count = 0;
            if (fn_threads(target_task_, &threads, &count) == KERN_SUCCESS && threads) {
                for (mach_msg_type_number_t i = 0; i < count; ++i) {
                    arm_debug_state64_t dbg{};
                    mach_msg_type_number_t dbg_count = ARM_DEBUG_STATE64_COUNT;
                    if (fn_get_state(threads[i], ARM_DEBUG_STATE64, reinterpret_cast<thread_state_t>(&dbg), &dbg_count) == KERN_SUCCESS) {
                        dbg.__bvr[0] = 0;
                        dbg.__bcr[0] = 0;
                        fn_set_state(threads[i], ARM_DEBUG_STATE64, reinterpret_cast<thread_state_t>(&dbg), ARM_DEBUG_STATE64_COUNT);
                    }
                    mach_port_deallocate(mach_task_self(), threads[i]);
                }
                vm_deallocate(mach_task_self(), reinterpret_cast<vm_address_t>(threads), count * sizeof(thread_act_t));
            }
        }
    }
    if (exception_port_ != MACH_PORT_NULL) {
        mach_port_deallocate(mach_task_self(), exception_port_);
        exception_port_ = MACH_PORT_NULL;
    }
    installed_.store(false);
    target_task_ = MACH_PORT_NULL;
}

} // namespace re_tempmail
