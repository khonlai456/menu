#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MCMRetainedLease : NSObject
@property (nonatomic, copy, nullable) NSString *rootPath;
@property (nonatomic, assign) BOOL activated;

+ (nullable instancetype)leaseForClass:(uint64_t)containerClass
                            identifier:(NSString *)identifier
                                 group:(nullable NSString *)group
                                 error:(NSError * _Nullable * _Nullable)error;
- (BOOL)activate:(NSError * _Nullable * _Nullable)error;
@end

BOOL MCMBridgeAvailable(void);
BOOL MCMSafeIdentifier(NSString *identifier);
NSString * _Nullable MCMContainerPathForIdentifier(NSString *identifier, NSError * _Nullable * _Nullable error);
BOOL MCMActivateContainerPath(NSString *path, NSError * _Nullable * _Nullable error);

NS_ASSUME_NONNULL_END
