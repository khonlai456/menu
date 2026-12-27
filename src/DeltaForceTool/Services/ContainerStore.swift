import Foundation

enum ContainerStore {
    private static var activeLeases: [String: MCMRetainedLease] = [:]

    static func resolveDataContainer(forBundleID bundleID: String) -> URL? {
        guard MCMSafeIdentifier(bundleID) else { return nil }

        if let lease = activeLeases[bundleID], lease.activated, let path = lease.rootPath {
            return URL(fileURLWithPath: path, isDirectory: true)
        }

        var error: NSError?
        if let lease = MCMRetainedLease.lease(forClass: 2, identifier: bundleID, group: nil, error: &error),
           lease.activate(&error),
           let path = lease.rootPath {
            activeLeases[bundleID] = lease
            return URL(fileURLWithPath: path, isDirectory: true)
        }

        if let path = MCMContainerPathForIdentifier(bundleID, nil) {
            return URL(fileURLWithPath: path, isDirectory: true)
        }

        return nil
    }

    static func openApp(_ bundleID: String) -> Bool {
        openApplicationForBundleID(bundleID)
    }

    static func terminateApp(_ bundleID: String) -> Bool {
        terminateApplicationForBundleID(bundleID)
    }

    static func restartApp(_ bundleID: String) -> Bool {
        restartApplicationForBundleID(bundleID)
    }
}
