#import "LWSAuth.h"
#import <UIKit/UIKit.h>

static BOOL gLWSVerified = YES;
static NSString *gLWSWatermarkID = nil;

BOOL LWSAuthEnsureVerified(void) {
    return gLWSVerified;
}

void LWSSetVerifiedContext(NSString * _Nullable key, NSString * _Nullable expire) {
    gLWSVerified = YES;
    if (key.length >= 6) {
        gLWSWatermarkID = [NSString stringWithFormat:@"LWSW%@", [key substringToIndex:6]];
    }
}

NSString * _Nullable LWSGetCurrentWatermarkID(void) {
    return gLWSWatermarkID;
}

void LWSShowAuthWindow(void) {
    LWSAttachCheckToOverlay();
}

void LWSLoadProtectedModule(void) {
    LWSApplySavedTargetOverride();
}
