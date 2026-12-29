#ifndef PubgmOverlayBridge_h
#define PubgmOverlayBridge_h

#include <stdbool.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

bool PubgmOverlayStart(void);
void PubgmOverlayStop(void);
bool PubgmOverlayIsRunning(void);
bool PubgmOverlayIsAttached(void);
int32_t PubgmOverlayTargetPid(void);
int32_t PubgmOverlayBackendCode(void);
uint64_t PubgmOverlayModuleBase(void);

#ifdef __cplusplus
}
#endif

#endif /* PubgmOverlayBridge_h */
