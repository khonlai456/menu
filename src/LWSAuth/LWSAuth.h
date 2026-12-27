#ifndef LWSAuth_h
#define LWSAuth_h

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

#ifdef __cplusplus
extern "C" {
#endif

NS_ASSUME_NONNULL_BEGIN

BOOL LWSAuthEnsureVerified(void);
void LWSShowAuthWindow(void);
void LWSAttachCheckToOverlay(void);
void LWSLoadProtectedModule(void);
void LWSSetVerifiedContext(NSString * _Nullable key, NSString * _Nullable expire);
NSString * _Nullable LWSGetCurrentWatermarkID(void);

BOOL LWSIsMultiServerEnabled(void);
void LWSSetMultiServerEnabled(BOOL enabled);
void LWSSetTargetOverride(const char *bundleID, const char *displayName);
NSString *LWSGetCurrentTargetBundleId(void);
NSString *LWSGetCurrentTargetShortTag(void);
void LWSApplySavedTargetOverride(void);

NS_ASSUME_NONNULL_END

#ifdef __cplusplus
}
#endif

#endif /* LWSAuth_h */
