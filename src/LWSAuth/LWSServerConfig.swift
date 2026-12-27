import Foundation

private enum LWSDefaultsKeys {
    static let multiServerAllowed = "lws_multi_server_allowed"
    static let targetBundleID = "lws_target_bundle_id"
    static let targetDisplayName = "lws_target_display_name"
}

public enum LWSTargetServer: CaseIterable {
    case vn, th, tw, twAlt, id

    public var bundleID: String {
        switch self {
        case .vn: return "com.garena.game.kgvn"
        case .th: return "com.garena.game.kgth"
        case .tw: return "com.garena.game.kgtw"
        case .twAlt: return "com.garena.game.kgtw1"
        case .id: return "com.garena.game.kgid"
        }
    }

    public var shortTag: String {
        switch self {
        case .vn: return "VN"
        case .th: return "TH"
        case .tw: return "TW"
        case .twAlt: return "TW1"
        case .id: return "ID"
        }
    }
}

@_cdecl("LWSIsMultiServerEnabled")
public func LWSIsMultiServerEnabled() -> Bool {
    UserDefaults.standard.bool(forKey: LWSDefaultsKeys.multiServerAllowed)
}

@_cdecl("LWSSetMultiServerEnabled")
public func LWSSetMultiServerEnabled(_ enabled: Bool) {
    UserDefaults.standard.set(enabled, forKey: LWSDefaultsKeys.multiServerAllowed)
}

@_cdecl("LWSSetTargetOverride")
public func LWSSetTargetOverride(_ bundleID: UnsafePointer<CChar>, _ displayName: UnsafePointer<CChar>) {
    let bid = String(cString: bundleID)
    let name = String(cString: displayName)
    UserDefaults.standard.set(bid, forKey: LWSDefaultsKeys.targetBundleID)
    UserDefaults.standard.set(name, forKey: LWSDefaultsKeys.targetDisplayName)
}

@_cdecl("LWSGetCurrentTargetBundleId")
public func LWSGetCurrentTargetBundleId() -> NSString {
    (UserDefaults.standard.string(forKey: LWSDefaultsKeys.targetBundleID) ?? "com.garena.game.kgvn") as NSString
}

@_cdecl("LWSGetCurrentTargetShortTag")
public func LWSGetCurrentTargetShortTag() -> NSString {
    let bid = LWSGetCurrentTargetBundleId() as String
    let match = LWSTargetServer.allCases.first { $0.bundleID == bid } ?? .vn
    return match.shortTag as NSString
}

@_cdecl("LWSApplySavedTargetOverride")
public func LWSApplySavedTargetOverride() {
    _ = LWSGetCurrentTargetBundleId()
}
