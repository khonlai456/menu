import Foundation

enum ContainerStore {
    private static var activeLeases: [String: MCMRetainedLease] = [:]

    static func resolveDataContainer(forBundleID bundleID: String) -> URL? {
        guard MCMSafeIdentifier(bundleID) else { return nil }

        if let lease = activeLeases[bundleID], lease.activated, let path = lease.rootPath {
            return URL(fileURLWithPath: path, isDirectory: true)
        }

        if let lease = try? MCMRetainedLease(forClass: 2, identifier: bundleID, group: nil),
           (try? lease.activate()) != nil,
           let path = lease.rootPath {
            activeLeases[bundleID] = lease
            return URL(fileURLWithPath: path, isDirectory: true)
        }

        if let path = try? MCMContainerPathForIdentifier(bundleID) {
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
