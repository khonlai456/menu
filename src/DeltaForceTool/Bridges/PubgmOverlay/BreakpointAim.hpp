#pragma once

#include <atomic>
#include <cstdint>
#include <mach/mach.h>
#include <thread>

namespace re_tempmail {

/**
 * Reconstructed from 0x10016d46c..0x10016ff40:
 *   mach_port_allocate, mach_port_insert_right, task_set_exception_ports,
 *   task_threads, thread_get_state, thread_set_state, task_set_state, mach_port_deallocate.
 *
 * Implements "Breakpoint Silent Aim" (0x100008c18) by setting ARM64 hardware debug
 * breakpoints (ARM_DEBUG_STATE64) on target game threads and handling EXC_BREAKPOINT
 * on a dedicated Mach exception port listener thread.
 */
class BreakpointSilentAim {
public:
    BreakpointSilentAim() = default;
    ~BreakpointSilentAim();

    bool install(mach_port_t target_task, uintptr_t hook_address);
    void uninstall();
    bool is_installed() const noexcept { return installed_.load(); }

    void set_aim_angles(float pitch, float yaw) noexcept {
        target_pitch_.store(pitch);
        target_yaw_.store(yaw);
    }

private:
    void exception_loop();

    mach_port_t target_task_ = MACH_PORT_NULL;
    mach_port_t exception_port_ = MACH_PORT_NULL;
    uintptr_t hook_address_ = 0;
    std::atomic<bool> installed_{false};
    std::atomic<bool> stop_requested_{false};
    std::atomic<float> target_pitch_{0.0f};
    std::atomic<float> target_yaw_{0.0f};
    std::thread listener_thread_;
};

} // namespace re_tempmail
