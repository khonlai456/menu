#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#include <cmath>
#include <cstdint>
#include <dlfcn.h>
#include <mach/mach_time.h>

#include "ConfigManager.hpp"

// Private IOKit / BackBoardServices declarations matching TempMail imports:
// _IOHIDEventCreateDigitizerEvent, _IOHIDEventCreateDigitizerFingerEventWithQuality,
// _IOHIDEventSetIntegerValue, _IOHIDEventAppendEvent, _BKSHIDEventRegisterEventCallback
extern "C" {
typedef struct __IOHIDEvent* IOHIDEventRef;
typedef struct __IOHIDEventSystemClient* IOHIDEventSystemClientRef;

IOHIDEventRef IOHIDEventCreateDigitizerEvent(
    CFAllocatorRef allocator,
    uint64_t timeStamp,
    uint32_t transducerType,
    uint32_t index,
    uint32_t identity,
    uint32_t eventMask,
    uint32_t buttonMask,
    double x,
    double y,
    double z,
    double tipPressure,
    double barrelPressure,
    Boolean range,
    Boolean touch,
    uint32_t options);

IOHIDEventRef IOHIDEventCreateDigitizerFingerEventWithQuality(
    CFAllocatorRef allocator,
    uint64_t timeStamp,
    uint32_t index,
    uint32_t identity,
    uint32_t eventMask,
    double x,
    double y,
    double z,
    double tipPressure,
    double twist,
    double minorRadius,
    double majorRadius,
    double quality,
    double density,
    double irregularity,
    Boolean range,
    Boolean touch,
    uint32_t options);

void IOHIDEventSetIntegerValue(IOHIDEventRef event, uint32_t field, int32_t value);
void IOHIDEventAppendEvent(IOHIDEventRef parent, IOHIDEventRef child, uint32_t options);
}

namespace re_tempmail {

namespace {
constexpr uint32_t kIOHIDDigitizerTransducerTypeHand = 3;
constexpr uint32_t kIOHIDEventFieldIsBuiltIn = 0xB0019; // Observed at 0x1001601a8: movk w1, #0xb, lsl #16 | #0x19

using HIDSystemClientCreateFn = IOHIDEventSystemClientRef (*)(CFAllocatorRef);
using HIDSystemClientDispatchFn = void (*)(IOHIDEventSystemClientRef, IOHIDEventRef);
using BKSHIDSendFn = void (*)(IOHIDEventRef);

HIDSystemClientCreateFn g_hid_create = nullptr;
HIDSystemClientDispatchFn g_hid_dispatch = nullptr;
BKSHIDSendFn g_bks_send = nullptr;
IOHIDEventSystemClientRef g_hid_client = nullptr;
} // namespace

bool init_touch_injector() {
    if (g_hid_client || g_bks_send) {
        return true;
    }

    void* iokit = dlopen("/System/Library/Frameworks/IOKit.framework/IOKit", RTLD_LAZY);
    void* bks = dlopen("/System/Library/PrivateFrameworks/BackBoardServices.framework/BackBoardServices", RTLD_LAZY);

    if (iokit) {
        g_hid_create = reinterpret_cast<HIDSystemClientCreateFn>(dlsym(iokit, "IOHIDEventSystemClientCreate"));
        g_hid_dispatch = reinterpret_cast<HIDSystemClientDispatchFn>(dlsym(iokit, "IOHIDEventSystemClientDispatchEvent"));
        if (g_hid_create && !g_hid_client) {
            g_hid_client = g_hid_create(kCFAllocatorDefault);
        }
    }
    if (bks) {
        g_bks_send = reinterpret_cast<BKSHIDSendFn>(dlsym(bks, "BKSHIDEventSendToFocusedProcess"));
    }

    return (g_hid_client && g_hid_dispatch) || g_bks_send;
}

/**
 * Reconstructed from 0x100160110 (IOHID_SendTouch):
 * Synthesizes a digitizer hand event + finger quality event and dispatches to IOHID/BKS.
 * norm_x, norm_y are normalized screen coordinates in [0.0, 1.0].
 */
void send_hid_touch(double norm_x, double norm_y, uint32_t finger_index, bool is_touching, uint32_t event_mask) {
    if (!init_touch_injector()) {
        return;
    }

    uint64_t ts = mach_absolute_time();
    IOHIDEventRef parent = IOHIDEventCreateDigitizerEvent(
        kCFAllocatorDefault,
        ts,
        kIOHIDDigitizerTransducerTypeHand,
        0,
        0,
        event_mask,
        0,
        0.0, 0.0, 0.0,
        0.0, 0.0,
        true,
        is_touching,
        0
    );
    if (!parent) return;

    IOHIDEventSetIntegerValue(parent, kIOHIDEventFieldIsBuiltIn, 1);

    IOHIDEventRef finger = IOHIDEventCreateDigitizerFingerEventWithQuality(
        kCFAllocatorDefault,
        ts,
        finger_index,
        2,
        event_mask,
        norm_x,
        norm_y,
        0.0,
        is_touching ? 1.0 : 0.0,
        0.0,
        5.0,
        5.0,
        1.0,
        1.0,
        0.0,
        true,
        is_touching,
        0
    );

    if (finger) {
        IOHIDEventSetIntegerValue(finger, kIOHIDEventFieldIsBuiltIn, 1);
        IOHIDEventAppendEvent(parent, finger, 0);
        CFRelease(finger);
    }

    if (g_bks_send) {
        g_bks_send(parent);
    } else if (g_hid_client && g_hid_dispatch) {
        g_hid_dispatch(g_hid_client, parent);
    }

    CFRelease(parent);
}

void release_hid_touch(double touch_norm_x, double touch_norm_y) {
    send_hid_touch(touch_norm_x, touch_norm_y, 1, false, 1);
}

/**
 * Computes smoothed touch delta toward target screen coordinates (px)
 * relative to screen center, matching atan2f usage observed at 0x1001628d4,
 * with optional recoil compensation (recoilcomp).
 */
void step_touch_aimbot(const ModConfig& cfg,
                       float target_x,
                       float target_y,
                       float screen_w,
                       float screen_h,
                       double& touch_norm_x,
                       double& touch_norm_y) {
    if (!cfg.enableaimbot || screen_w <= 0.0f || screen_h <= 0.0f) {
        return;
    }

    float cx = screen_w * 0.5f;
    float cy = screen_h * 0.5f;
    float dx = target_x - cx;
    float dy = target_y - cy;
    if (cfg.recoilcomp) {
        dy += 3.5f; // Vertical recoil pull-down compensation
    }
    float dist = std::hypot(dx, dy);

    if (dist > cfg.aimbotfov || dist < 1.0f) {
        return;
    }

    float smooth = (cfg.aimbotsmooth < 1.0f) ? 1.0f : cfg.aimbotsmooth;
    float angle = std::atan2f(dy, dx);
    float step_mag = dist / smooth;

    double step_nx = static_cast<double>(std::cosf(angle) * step_mag) / static_cast<double>(screen_w);
    double step_ny = static_cast<double>(std::sinf(angle) * step_mag) / static_cast<double>(screen_h);

    touch_norm_x += step_nx;
    touch_norm_y += step_ny;

    // Clamp to [0.05, 0.95] safe touch zone
    if (touch_norm_x < 0.05) touch_norm_x = 0.05;
    if (touch_norm_x > 0.95) touch_norm_x = 0.95;
    if (touch_norm_y < 0.05) touch_norm_y = 0.05;
    if (touch_norm_y > 0.95) touch_norm_y = 0.95;

    // eventMask = 2 (kIOHIDDigitizerEventPosition)
    send_hid_touch(touch_norm_x, touch_norm_y, 1, true, 2);
}

} // namespace re_tempmail
