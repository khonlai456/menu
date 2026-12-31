#import "MCMBridge.h"
#import <dlfcn.h>

typedef void *mcm_query_t;
typedef void *mcm_object_t;
typedef void *mcm_xpc_t;

typedef struct {
    void *handle;
    mcm_query_t (*query_create)(void);
    void (*query_set_class)(mcm_query_t, uint64_t);
    void (*query_set_identifiers)(mcm_query_t, mcm_xpc_t);
    void (*query_set_group_identifiers)(mcm_query_t, mcm_xpc_t);
    void (*query_operation_set_flags)(mcm_query_t, uint64_t);
    mcm_object_t (*query_get_single_result)(mcm_query_t);
    void (*query_free)(mcm_query_t);
    mcm_object_t (*object_copy)(mcm_object_t);
    const char *(*object_get_path)(mcm_object_t);
    bool (*object_sandbox_extension_activate)(mcm_object_t);
    char *(*copy_sandbox_token)(mcm_object_t);
    int64_t (*sandbox_extension_consume)(const char *);
    int (*sandbox_extension_release)(int64_t);
    void (*object_free)(mcm_object_t);
    mcm_xpc_t (*xpc_array_create)(const mcm_xpc_t *, size_t);
    void (*xpc_array_set_string)(mcm_xpc_t, size_t, const char *);
    void (*release_xpc)(mcm_xpc_t);
} MCMAPI;

static MCMAPI *MCMSharedAPI(void) {
    static MCMAPI api;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        api.handle = dlopen("/usr/lib/system/libsystem_containermanager.dylib", RTLD_LAZY);
        if (!api.handle) return;
        api.query_create = dlsym(api.handle, "container_query_create");
        api.query_set_class = dlsym(api.handle, "container_query_set_class");
        api.query_set_identifiers = dlsym(api.handle, "container_query_set_identifiers");
        api.query_set_group_identifiers = dlsym(api.handle, "container_query_set_group_identifiers");
        api.query_operation_set_flags = dlsym(api.handle, "container_query_operation_set_flags");
        api.query_get_single_result = dlsym(api.handle, "container_query_get_single_result");
        api.query_free = dlsym(api.handle, "container_query_free");
        api.object_copy = dlsym(api.handle, "container_object_copy");
        api.object_get_path = dlsym(api.handle, "container_object_get_path");
        api.object_sandbox_extension_activate = dlsym(api.handle, "container_object_sandbox_extension_activate");
        api.copy_sandbox_token = dlsym(api.handle, "container_copy_sandbox_token");
        api.sandbox_extension_consume = dlsym(RTLD_DEFAULT, "sandbox_extension_consume");
        api.sandbox_extension_release = dlsym(RTLD_DEFAULT, "sandbox_extension_release");
        api.object_free = dlsym(api.handle, "container_object_free");
        api.xpc_array_create = dlsym(RTLD_DEFAULT, "xpc_array_create");
        api.xpc_array_set_string = dlsym(RTLD_DEFAULT, "xpc_array_set_string");
        api.release_xpc = dlsym(RTLD_DEFAULT, "xpc_release");
    });
    return &api;
}

BOOL MCMBridgeAvailable(void) {
    MCMAPI *api = MCMSharedAPI();
    return api->handle != NULL && api->query_create != NULL && api->object_get_path != NULL && api->xpc_array_create != NULL;
}

BOOL MCMSafeIdentifier(NSString *identifier) {
    if (identifier.length == 0 || [identifier containsString:@".."]) return NO;
    NSCharacterSet *allowed = [NSCharacterSet characterSetWithCharactersInString:@"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789.-_"];
    return [[identifier stringByTrimmingCharactersInSet:allowed] length] == 0;
}

@interface MCMRetainedLease () {
    mcm_object_t _retainedObject;
    int64_t _sandboxTokenHandle;
}
@end

@implementation MCMRetainedLease

+ (nullable instancetype)leaseForClass:(uint64_t)containerClass
                            identifier:(NSString *)identifier
                                 group:(nullable NSString *)group
                                 error:(NSError * _Nullable * _Nullable)error {
    if (!MCMBridgeAvailable() || !MCMSafeIdentifier(identifier)) {
        if (error) {
            *error = [NSError errorWithDomain:@"MCMBridge" code:1 userInfo:@{NSLocalizedDescriptionKey: @"MCM unavailable or identifier contains unsupported characters"}];
        }
        return nil;
    }

    MCMAPI *api = MCMSharedAPI();
    mcm_query_t q = api->query_create();
    if (!q) return nil;

    if (api->query_set_class) api->query_set_class(q, containerClass);

    mcm_xpc_t idArr = api->xpc_array_create(NULL, 0);
    if (idArr && api->xpc_array_set_string) {
        api->xpc_array_set_string(idArr, (size_t)-1, identifier.UTF8String);
        if (group && api->query_set_group_identifiers) {
            mcm_xpc_t grpArr = api->xpc_array_create(NULL, 0);
            if (grpArr) {
                api->xpc_array_set_string(grpArr, (size_t)-1, group.UTF8String);
                api->query_set_group_identifiers(q, grpArr);
                if (api->release_xpc) api->release_xpc(grpArr);
            }
        } else if (api->query_set_identifiers) {
            api->query_set_identifiers(q, idArr);
        }
        if (api->release_xpc) api->release_xpc(idArr);
    }

    if (api->query_operation_set_flags) api->query_operation_set_flags(q, 0x900000000ULL);

    mcm_object_t obj = api->query_get_single_result ? api->query_get_single_result(q) : NULL;
    if (!obj) {
        if (api->query_free) api->query_free(q);
        return nil;
    }

    const char *rawPath = api->object_get_path(obj);
    if (!rawPath) {
        if (api->query_free) api->query_free(q);
        return nil;
    }

    NSString *pathStr = [NSString stringWithUTF8String:rawPath];
    mcm_object_t copied = api->object_copy ? api->object_copy(obj) : NULL;
    if (api->query_free) api->query_free(q);

    MCMRetainedLease *lease = [[MCMRetainedLease alloc] init];
    lease->_retainedObject = copied;
    lease->_sandboxTokenHandle = -1;
    lease.rootPath = pathStr;
    return lease;
}

- (BOOL)activate:(NSError * _Nullable * _Nullable)error {
    if (_activated) return YES;
    MCMAPI *api = MCMSharedAPI();
    if (!_retainedObject) return NO;
    BOOL ok = NO;
    if (api->object_sandbox_extension_activate) {
        ok = api->object_sandbox_extension_activate(_retainedObject) ? YES : NO;
    }
    if (api->copy_sandbox_token && api->sandbox_extension_consume) {
        char *tok = api->copy_sandbox_token(_retainedObject);
        if (tok) {
            int64_t h = api->sandbox_extension_consume(tok);
            free(tok);
            if (h >= 0) {
                _sandboxTokenHandle = h;
                ok = YES;
            }
        }
    }
    _activated = ok;
    return _activated;
}

- (void)dealloc {
    MCMAPI *api = MCMSharedAPI();
    if (_sandboxTokenHandle >= 0 && api->sandbox_extension_release) {
        api->sandbox_extension_release(_sandboxTokenHandle);
        _sandboxTokenHandle = -1;
    }
    if (_retainedObject && api->object_free) {
        api->object_free(_retainedObject);
        _retainedObject = NULL;
    }
}

@end

NSString * _Nullable MCMContainerPathForIdentifier(NSString *identifier, NSError * _Nullable * _Nullable error) {
    MCMRetainedLease *lease = [MCMRetainedLease leaseForClass:2 identifier:identifier group:nil error:error];
    [lease activate:error];
    return lease.rootPath;
}

BOOL MCMActivateContainerPath(NSString *path, NSError * _Nullable * _Nullable error) {
    return path.length > 0 && [path hasPrefix:@"/"];
}
