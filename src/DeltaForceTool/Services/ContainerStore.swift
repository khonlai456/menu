import Foundation

enum ContainerStore {
    private static var activeLeases: [String: MCMRetainedLease] = [:]

    static func resolveDataContainer(forBundleID bundleID: String) -> URL? {
        guard MCMSafeIdentifier(bundleID) else { return nil }

        if let lease = activeLeases[bundleID], lease.activated, let path = lease.rootPath {
            ensureWritableAccess(at: path)
            return URL(fileURLWithPath: path, isDirectory: true)
        }

        if let lease = try? MCMRetainedLease(forClass: 2, identifier: bundleID, group: nil),
           (try? lease.activate()) != nil,
           let path = lease.rootPath {
            activeLeases[bundleID] = lease
            ensureWritableAccess(at: path)
            return URL(fileURLWithPath: path, isDirectory: true)
        }

        if let path = MCMContainerPathForIdentifier(bundleID, nil) {
            ensureWritableAccess(at: path)
            return URL(fileURLWithPath: path, isDirectory: true)
        }

        if let scanned = resolveAppContainerPathByMetadataScan(bundleID: bundleID) {
            ensureWritableAccess(at: scanned)
            return URL(fileURLWithPath: scanned, isDirectory: true)
        }

        return nil
    }

    private static func ensureWritableAccess(at containerPath: String) {
        let docsPath = (containerPath as NSString).appendingPathComponent("Documents")
        if FileManager.default.isWritableFile(atPath: docsPath) {
            return
        }
        for target in [containerPath, docsPath] {
            target.withCString { cStr in
                _ = bad_query(UnsafeMutablePointer(mutating: cStr), false, nil, false)
            }
        }
        if !FileManager.default.isWritableFile(atPath: docsPath) {
            _ = hd_fid_grant(containerPath)
            _ = hd_fid_grant(docsPath)
        }
    }

    private static func resolveAppContainerPathByMetadataScan(bundleID: String) -> String? {
        let root = "/private/var/mobile/Containers/Data/Application"
        guard let items = try? FileManager.default.contentsOfDirectory(atPath: root) else { return nil }
        for item in items {
            let dir = "\(root)/\(item)"
            let meta = "\(dir)/.com.apple.mobile_container_manager.metadata.plist"
            if let dict = NSDictionary(contentsOfFile: meta),
               let id = dict["MCMMetadataIdentifier"] as? String,
               id == bundleID {
                return dir
            }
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
