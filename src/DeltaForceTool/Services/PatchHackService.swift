import Foundation
import CryptoKit

struct PatchHackTarget: Identifiable, Hashable {
    var id: String { bundleID }
    let bundleID: String
    let displayName: String
}

enum PatchProgressPhase: Equatable {
    case downloading
    case installing
    case launching
}

enum PatchHackTargetResult: Identifiable, Hashable {
    case success(target: PatchHackTarget, detail: String)
    case removed(target: PatchHackTarget, detail: String)
    case containerNotFound(target: PatchHackTarget)
    case downloadFailed(target: PatchHackTarget, reason: String)
    case writeFailed(target: PatchHackTarget, reason: String)

    var id: String { target.bundleID }

    var target: PatchHackTarget {
        switch self {
        case .success(let t, _),
             .removed(let t, _),
             .containerNotFound(let t),
             .downloadFailed(let t, _),
             .writeFailed(let t, _):
            return t
        }
    }

    var isSuccess: Bool {
        switch self {
        case .success, .removed: return true
        default: return false
        }
    }

    var detailMessage: String {
        switch self {
        case .success(_, let d): return d
        case .removed(_, let d): return d
        case .containerNotFound: return "Not installed / container unavailable"
        case .downloadFailed(_, let r): return r
        case .writeFailed(_, let r): return r
        }
    }
}

enum LienQuanMenuChoice: String, CaseIterable, Identifiable {
    case meoCheatV6 = "meo_v6"
    case yong38Menu2 = "yong38_menu2"
    case custom = "custom"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .meoCheatV6: return "Mèo Cheat • v6 (Mặc định)"
        case .yong38Menu2: return "Yong38 • Menu 2 (1.64.1)"
        case .custom: return "Menu Khác (File / Link)"
        }
    }

    var subtitle: String {
        switch self {
        case .meoCheatV6: return "Menu tích hợp sẵn trong app"
        case .yong38Menu2: return "HeroSkin 1/2 + 7 gói Lua 1.64.1 (Từ PatchAOV)"
        case .custom: return "Dùng file .bin/.bytes hoặc link tải riêng"
        }
    }
}

enum PubgMenuChoice: String, CaseIterable, Identifiable {
    case victoryVIP = "victory_vip"
    case owenNoAuth = "owen_v5"
    case custom = "custom"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .victoryVIP: return "Victory VIP (Mặc định)"
        case .owenNoAuth: return "OWEN V5 • No-Auth (Mới)"
        case .custom: return "Menu Khác (File .lua / .3105)"
        }
    }

    var subtitle: String {
        switch self {
        case .victoryVIP: return "gtr_victory.lua • ModSkin, ESP Cờ/Item/Xe, Aim Scope"
        case .owenNoAuth: return "owen_v5_noauth.lua + file mồi .pak • Mở khoá VIP"
        case .custom: return "Nạp file .lua / .3105 hoặc link tải riêng"
        }
    }
}

enum PatchHackService {
    static let menuChoiceKey = "patchHack.lienQuanMenuChoice"
    static let customMenuFilenameKey = "patchHack.lienQuanCustomFilename"
    static let customMenuURLKey = "3105.online.url.lienquan"
    static let pubgMenuChoiceKey = "patchHack.pubgMenuChoice"
    static let customPubgMenuFilenameKey = "patchHack.pubgCustomFilename"
    static let customPubgMenuURLKey = "3105.online.url.pubg"
    struct PakRemoteInfo {
        let fingerprint: String
        let contentLength: Int64
    }

    struct ApplyOutcome {
        let results: [PatchHackTargetResult]
        let fingerprint: String
    }

    static let targets: [PatchHackTarget] = [
        PatchHackTarget(bundleID: "com.garena.game.kgvn", displayName: "Liên Quân Mobile VN"),
        PatchHackTarget(bundleID: "vn.vng.pubgmobile", displayName: "PUBG Mobile VN")
    ]

    static let fallbackRelativePaths: [String] = [
        "Documents/Resources/1.64.1/MetalGear.pkg.bytes",
        "Documents/Resources/1.64.1/Thanos/HeroSkin_1.bytes",
        "Documents/Resources/1.64.1/Thanos/HeroSkin_2.bytes",
        "Documents/Resources/1.64.1/Thanos/HeroSkin_3.bytes",
        "Documents/Resources/1.64.1/Thanos/HeroSkin_4.bytes",
        "Documents/Resources/1.64.1/Customization.pkg.bytes",
        "Documents/Resources/1.64.1/GameVip.pkg.bytes",
        "Documents/Resources/1.64.1/HeroInfoLua.pkg.bytes",
        "Documents/Resources/1.64.1/KernelLua.pkg.bytes",
        "Documents/Resources/1.64.1/PlayerInfoLua.pkg.bytes",
        "Documents/Resources/1.64.1/StableSystems_3.pkg.bytes",
        "Documents/Resources/1.64.1/systemLua_default.pkg.bytes",
        "Documents/ShadowTrackerExtra/Saved/Paks/res_pufferpatch_iospakXBpw82_5.0.0.21826.pak",
        "Documents/ShadowTrackerExtra/Saved/Paks/puffer_temp/1.lua",
        "Documents/ShadowTrackerExtra/Saved/Paks/res_pufferpatch_dungEricMelo_5.0.0.21826.pak",
        "Documents/ShadowTrackerExtra/Saved/puffer_temp/VIPMUACUATELE@DUNG0610ZALO0922520900.lua",
        "Documents/ShadowTrackerExtra/Saved/Paks/lundx.lua",
        "Documents/ShadowTrackerExtra/Saved/Paks/game_patch_4.7.0.21565",
        "Documents/ShadowTrackerExtra/Saved/Paks/game_patch_4.7.0.21826.pak"
    ]

    static let embeddedPackageFilename = "b4a9e27c-a51d-4b13-8c61-d9e3a0f7c244.bin"

    private static let outerMagic = Data("3105AG01".utf8)
    private static let outerAAD = Data("3105.embedded.patch.v1".utf8)
    private static let outerKeyPartA: [UInt8] = [
        0xad, 0xb3, 0xf4, 0x13, 0x94, 0xd9, 0x9d, 0xd9,
        0xde, 0x07, 0xd9, 0x0e, 0x17, 0xfe, 0x8e, 0xfa,
        0x3e, 0xaa, 0x4e, 0x79, 0xb4, 0x71, 0xc4, 0x56,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    ]
    private static let outerKeyPartB: [UInt8] = [
        0xdc, 0x81, 0x65, 0x41, 0xba, 0x0a, 0xb2, 0x6f,
        0x63, 0x0d, 0xe9, 0xef, 0xc0, 0x5a, 0xa4, 0x7e,
        0x1c, 0xb7, 0xba, 0x47, 0x68, 0x67, 0xbf, 0x4c,
        0x40, 0xda, 0x1d, 0x52, 0x04, 0x41, 0x1c, 0xf4
    ]

    private static var outerSymmetricKey: SymmetricKey {
        let bytes = zip(outerKeyPartA, outerKeyPartB).map(^)
        return SymmetricKey(data: bytes)
    }

    static var selectedLienQuanMenu: LienQuanMenuChoice {
        get {
            let raw = UserDefaults.standard.string(forKey: menuChoiceKey) ?? LienQuanMenuChoice.meoCheatV6.rawValue
            return LienQuanMenuChoice(rawValue: raw) ?? .meoCheatV6
        }
        set {
            UserDefaults.standard.set(newValue.rawValue, forKey: menuChoiceKey)
        }
    }

    static var customMenuDirectory: URL {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let dir = docs.appendingPathComponent("CustomMenus", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }

    static var customMenuFileURL: URL {
        customMenuDirectory.appendingPathComponent("lienquan_custom_menu.bin")
    }

    static var customMenuFilename: String {
        get { UserDefaults.standard.string(forKey: customMenuFilenameKey) ?? "" }
        set { UserDefaults.standard.set(newValue, forKey: customMenuFilenameKey) }
    }

    static func saveCustomMenuFile(from sourceURL: URL) throws -> String {
        let scoped = sourceURL.startAccessingSecurityScopedResource()
        defer {
            if scoped { sourceURL.stopAccessingSecurityScopedResource() }
        }
        let data = try Data(contentsOf: sourceURL)
        guard !data.isEmpty, data.count <= 0x600_0000 else {
            throw PatchPackageError.sizeLimitExceeded
        }
        try FileManager.default.createDirectory(at: customMenuDirectory, withIntermediateDirectories: true)
        try data.write(to: customMenuFileURL, options: .atomic)
        let name = sourceURL.lastPathComponent
        customMenuFilename = name
        return name
    }

    static func clearCustomMenuFile() {
        try? FileManager.default.removeItem(at: customMenuFileURL)
        customMenuFilename = ""
    }

    static var selectedPubgMenu: PubgMenuChoice {
        get {
            let raw = UserDefaults.standard.string(forKey: pubgMenuChoiceKey) ?? PubgMenuChoice.victoryVIP.rawValue
            return PubgMenuChoice(rawValue: raw) ?? .victoryVIP
        }
        set {
            UserDefaults.standard.set(newValue.rawValue, forKey: pubgMenuChoiceKey)
        }
    }

    static var customPubgMenuFilename: String {
        get { UserDefaults.standard.string(forKey: customPubgMenuFilenameKey) ?? "" }
        set { UserDefaults.standard.set(newValue, forKey: customPubgMenuFilenameKey) }
    }

    static var customPubgMenuFileURL: URL {
        customMenuDirectory.appendingPathComponent("custom_pubg_menu.bin")
    }

    static func saveCustomPubgMenuFile(from sourceURL: URL) throws -> String {
        let scoped = sourceURL.startAccessingSecurityScopedResource()
        defer {
            if scoped { sourceURL.stopAccessingSecurityScopedResource() }
        }
        let data = try Data(contentsOf: sourceURL)
        guard !data.isEmpty, data.count <= 0x600_0000 else {
            throw PatchPackageError.sizeLimitExceeded
        }
        try FileManager.default.createDirectory(at: customMenuDirectory, withIntermediateDirectories: true)
        try data.write(to: customPubgMenuFileURL, options: .atomic)
        let name = sourceURL.lastPathComponent
        customPubgMenuFilename = name
        return name
    }

    static func clearCustomPubgMenuFile() {
        try? FileManager.default.removeItem(at: customPubgMenuFileURL)
        customPubgMenuFilename = ""
    }

    static var downloadURL: URL {
        if let raw = UserDefaults.standard.string(forKey: customMenuURLKey),
           let validated = validatedOnlineURL(raw) {
            return validated
        }
        return URL(string: "http://127.0.0.1:9/offline00/b4a9e27c-a51d-4b13-8c61-d9e3a0f7c244.bin")!
    }

    static func validatedOnlineURL(_ raw: String) -> URL? {
        guard let url = URL(string: raw.trimmingCharacters(in: .whitespacesAndNewlines)),
              let scheme = url.scheme?.lowercased(),
              scheme == "https" || scheme == "http",
              url.host != nil else {
            return nil
        }
        return url
    }

    static var pakCacheDirectory: URL {
        let caches = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask)[0]
        let dir = caches.appendingPathComponent("PakCache", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }

    static var manualInstallDirectory: URL {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let dir = docs.appendingPathComponent("ManualInstall", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }

    static func fetchRemoteInfo() async -> PakRemoteInfo? {
        if selectedLienQuanMenu == .custom {
            if let attrs = try? FileManager.default.attributesOfItem(atPath: customMenuFileURL.path),
               let size = attrs[.size] as? Int64, size > 0 {
                return PakRemoteInfo(fingerprint: "custom-file-\(customMenuFilename)-\(size)", contentLength: size)
            }
            guard let raw = UserDefaults.standard.string(forKey: customMenuURLKey),
                  let customURL = validatedOnlineURL(raw) else {
                return nil
            }
            var req = URLRequest(url: customURL)
            req.httpMethod = "HEAD"
            req.timeoutInterval = 8
            guard let (_, resp) = try? await URLSession.shared.data(for: req),
                  let http = resp as? HTTPURLResponse,
                  (200..<300).contains(http.statusCode) else {
                return nil
            }
            return PakRemoteInfo(fingerprint: fingerprint(for: http), contentLength: http.expectedContentLength)
        }

        if selectedLienQuanMenu == .yong38Menu2 {
            let totalSize = lienQuanMenu2Specs.reduce(Int64(0)) { acc, spec in
                guard let url = Bundle.main.url(forResource: spec.resourceName, withExtension: "bytes"),
                      let attrs = try? FileManager.default.attributesOfItem(atPath: url.path),
                      let size = attrs[.size] as? Int64 else {
                    return acc
                }
                return acc + size
            }
            if totalSize > 0 {
                return PakRemoteInfo(fingerprint: "yong38-menu2-\(totalSize)", contentLength: totalSize)
            }
            return nil
        }

        if let embeddedURL = Bundle.main.url(forResource: "b4a9e27c-a51d-4b13-8c61-d9e3a0f7c244", withExtension: "bin"),
           let attrs = try? FileManager.default.attributesOfItem(atPath: embeddedURL.path),
           let size = attrs[.size] as? Int64 {
            return PakRemoteInfo(fingerprint: "embedded-\(size)", contentLength: size)
        }

        var req = URLRequest(url: downloadURL)
        req.httpMethod = "HEAD"
        req.timeoutInterval = 8
        guard let (_, resp) = try? await URLSession.shared.data(for: req),
              let http = resp as? HTTPURLResponse,
              (200..<300).contains(http.statusCode) else {
            return nil
        }
        return PakRemoteInfo(fingerprint: fingerprint(for: http), contentLength: http.expectedContentLength)
    }

    static func downloadPakData(onProgress: ((Double) -> Void)? = nil) async throws -> (data: Data, fingerprint: String) {
        if selectedLienQuanMenu == .custom {
            if let data = try? Data(contentsOf: customMenuFileURL), !data.isEmpty {
                onProgress?(1.0)
                let digest = SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
                return (data, "custom-\(digest)")
            }
            guard let raw = UserDefaults.standard.string(forKey: customMenuURLKey),
                  let customURL = validatedOnlineURL(raw) else {
                throw NSError(
                    domain: "PatchHackService",
                    code: 404,
                    userInfo: [NSLocalizedDescriptionKey: "Chưa chọn file hoặc nhập link Menu khác cho Liên Quân"]
                )
            }
            let delegate = PakDownloadDelegate(onProgress: onProgress)
            let session = URLSession(configuration: .ephemeral, delegate: delegate, delegateQueue: nil)
            defer { session.invalidateAndCancel() }
            let (data, resp) = try await session.data(from: customURL)
            let fp = (resp as? HTTPURLResponse).map(fingerprint(for:))
                ?? SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
            return (data, "custom-\(fp)")
        }

        if selectedLienQuanMenu == .yong38Menu2 {
            let totalSize = lienQuanMenu2Specs.reduce(Int64(0)) { acc, spec in
                guard let url = Bundle.main.url(forResource: spec.resourceName, withExtension: "bytes"),
                      let attrs = try? FileManager.default.attributesOfItem(atPath: url.path),
                      let size = attrs[.size] as? Int64 else {
                    return acc
                }
                return acc + size
            }
            if totalSize > 0 {
                return PakRemoteInfo(fingerprint: "yong38-menu2-\(totalSize)", contentLength: totalSize)
            }
            return nil
        }

        if let embeddedURL = Bundle.main.url(forResource: "b4a9e27c-a51d-4b13-8c61-d9e3a0f7c244", withExtension: "bin"),
           let data = try? Data(contentsOf: embeddedURL), !data.isEmpty {
            onProgress?(1.0)
            let digest = SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
            return (data, digest)
        }

        let delegate = PakDownloadDelegate(onProgress: onProgress)
        let session = URLSession(configuration: .ephemeral, delegate: delegate, delegateQueue: nil)
        defer { session.invalidateAndCancel() }

        let (data, resp) = try await session.data(from: downloadURL)
        let fp: String
        if let http = resp as? HTTPURLResponse {
            fp = fingerprint(for: http)
        } else {
            fp = SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
        }
        return (data, fp)
    }

    static func decodePatchPackage(from data: Data) throws -> PatchProject {
        guard data.count >= 36, data.count <= 0x600_0000 else {
            throw PatchPackageError.sizeLimitExceeded
        }
        if data.starts(with: outerMagic) {
            let combined = Data(data.dropFirst(outerMagic.count))
            let box = try AES.GCM.SealedBox(combined: combined)
            let innerData = try AES.GCM.open(box, using: outerSymmetricKey, authenticating: outerAAD)
            return try PatchPackageCodec.decode(data: innerData, origin: .remote(downloadURL)).project
        }
        if let decoded = try? PatchPackageCodec.decode(data: data, origin: .remote(downloadURL)).project {
            return decoded
        }
        if selectedLienQuanMenu == .custom {
            let rule = PatchRule(
                bundleID: "com.garena.game.kgvn",
                relativePath: "Documents/Resources/1.64.1/MetalGear.pkg.bytes",
                replacementFilename: customMenuFilename.isEmpty ? "MetalGear.pkg.bytes" : customMenuFilename,
                replacementData: data
            )
            return PatchProject(
                name: customMenuFilename.isEmpty ? "Custom Liên Quân Menu" : customMenuFilename,
                bundleIdentifiers: ["com.garena.game.kgvn"],
                rules: [rule]
            )
        }
        return try PatchPackageCodec.decode(data: data, origin: .remote(downloadURL)).project
    }

    static func apply(
        to targets: [PatchHackTarget],
        onPhase: ((PatchProgressPhase) -> Void)? = nil,
        onProgress: ((Double) -> Void)? = nil,
        onStep: ((String) -> Void)? = nil
    ) async -> ApplyOutcome {
        onPhase?(.downloading)
        let needsLienQuan = targets.contains { $0.bundleID == "com.garena.game.kgvn" }
        let needsPubg = targets.contains { $0.bundleID == "vn.vng.pubgmobile" }

        var lqLoaded: (project: PatchProject, rawPackageURL: URL, fingerprint: String)?
        var pubgLoaded: (project: PatchProject, rawPackageURL: URL, fingerprint: String)?
        var combinedFingerprint = ""

        if needsLienQuan {
            do {
                let loaded = try await loadDecodedProject(onProgress: onProgress)
                lqLoaded = loaded
                combinedFingerprint += loaded.fingerprint
            } catch {
                let failed = targets.map { PatchHackTargetResult.downloadFailed(target: $0, reason: error.localizedDescription) }
                return ApplyOutcome(results: failed, fingerprint: "")
            }
        }

        if needsPubg {
            do {
                let loaded = try await loadPubgProject(onProgress: onProgress)
                pubgLoaded = loaded
                combinedFingerprint += (combinedFingerprint.isEmpty ? "" : "|") + loaded.fingerprint
            } catch {
                if !needsLienQuan {
                    let failed = targets.map { PatchHackTargetResult.downloadFailed(target: $0, reason: error.localizedDescription) }
                    return ApplyOutcome(results: failed, fingerprint: "")
                }
            }
        }

        onPhase?(.installing)
        var results: [PatchHackTargetResult] = []
        for target in targets {
            onStep?(target.displayName)
            if target.bundleID == "vn.vng.pubgmobile", let pubg = pubgLoaded {
                let res = await applyProject(pubg.project, to: target, rawPackageURL: pubg.rawPackageURL, onStep: onStep)
                results.append(res)
            } else if let lq = lqLoaded {
                let res = await applyProject(lq.project, to: target, rawPackageURL: lq.rawPackageURL, onStep: onStep)
                results.append(res)
            } else {
                results.append(.downloadFailed(target: target, reason: "Không nạp được gói menu cho \(target.displayName)"))
            }
        }

        if let firstSuccess = results.first(where: \.isSuccess) {
            onPhase?(.launching)
            openApplicationForBundleID(firstSuccess.target.bundleID)
        }
        return ApplyOutcome(results: results, fingerprint: combinedFingerprint)
    }

    private static func loadPubgProject(onProgress: ((Double) -> Void)?) async throws -> (project: PatchProject, rawPackageURL: URL, fingerprint: String) {
        let baitPakURL = Bundle.main.url(forResource: "res_pufferpatch_iospakXBpw82_5.0.0.21826", withExtension: "pak")
        let baitPakData = baitPakURL.flatMap { try? Data(contentsOf: $0) }

        func buildPubgProject(name: String, luaData: Data) -> PatchProject {
            var rules: [PatchRule] = [
                PatchRule(
                    bundleID: "vn.vng.pubgmobile",
                    relativePath: "Documents/ShadowTrackerExtra/Saved/Paks/puffer_temp/1.lua",
                    replacementFilename: "1.lua",
                    replacementData: luaData
                )
            ]
            if let pakData = baitPakData, !pakData.isEmpty {
                rules.append(
                    PatchRule(
                        bundleID: "vn.vng.pubgmobile",
                        relativePath: "Documents/ShadowTrackerExtra/Saved/Paks/res_pufferpatch_iospakXBpw82_5.0.0.21826.pak",
                        replacementFilename: "res_pufferpatch_iospakXBpw82_5.0.0.21826.pak",
                        replacementData: pakData
                    )
                )
            }
            return PatchProject(
                name: name,
                bundleIdentifiers: ["vn.vng.pubgmobile"],
                rules: rules
            )
        }

        let rawURL = pakCacheDirectory.appendingPathComponent("pubg_active_menu.bin")
        switch selectedPubgMenu {
        case .victoryVIP:
            if let url = Bundle.main.url(forResource: "gtr_victory", withExtension: "lua"),
               let data = try? Data(contentsOf: url), !data.isEmpty {
                onProgress?(1.0)
                try? data.write(to: rawURL, options: .atomic)
                let fp = SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
                return (buildPubgProject(name: "Victory VIP", luaData: data), rawURL, "victory-\(fp)")
            }
            return try await loadDecodedProject(onProgress: onProgress)

        case .owenNoAuth:
            guard let url = Bundle.main.url(forResource: "owen_v5_noauth", withExtension: "lua"),
                  let data = try? Data(contentsOf: url), !data.isEmpty else {
                throw NSError(domain: "PatchHackService", code: 404, userInfo: [NSLocalizedDescriptionKey: "Thiếu owen_v5_noauth.lua trong bundle"])
            }
            onProgress?(1.0)
            try? data.write(to: rawURL, options: .atomic)
            let fp = SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
            return (buildPubgProject(name: "OWEN V5 No-Auth", luaData: data), rawURL, "owen-\(fp)")

        case .custom:
            let data: Data
            if let fileData = try? Data(contentsOf: customPubgMenuFileURL), !fileData.isEmpty {
                onProgress?(1.0)
                data = fileData
            } else if let raw = UserDefaults.standard.string(forKey: customPubgMenuURLKey),
                      let customURL = validatedOnlineURL(raw) {
                let delegate = PakDownloadDelegate(onProgress: onProgress)
                let session = URLSession(configuration: .ephemeral, delegate: delegate, delegateQueue: nil)
                defer { session.invalidateAndCancel() }
                let (fetched, _) = try await session.data(from: customURL)
                data = fetched
            } else {
                throw NSError(
                    domain: "PatchHackService",
                    code: 404,
                    userInfo: [NSLocalizedDescriptionKey: "Chưa chọn file hoặc nhập link Menu khác cho PUBG Mobile"]
                )
            }
            try? data.write(to: rawURL, options: .atomic)
            let fp = SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
            if let decoded = try? PatchPackageCodec.decode(data: data, origin: .draft).project {
                return (decoded, rawURL, "pubg-custom-\(fp)")
            }
            let title = customPubgMenuFilename.isEmpty ? "Custom PUBGM Menu" : customPubgMenuFilename
            return (buildPubgProject(name: title, luaData: data), rawURL, "pubg-custom-\(fp)")
        }
    }

    static func unpatch(from targets: [PatchHackTarget]) async -> [String: PatchHackTargetResult] {
        var out: [String: PatchHackTargetResult] = [:]
        for target in targets {
            out[target.bundleID] = await restorePatchedFiles(from: target)
        }
        return out
    }

    private static let lienQuanMenu2Specs: [(resourceName: String, relativePath: String)] = [
        ("HeroSkin_1", "Documents/Resources/1.64.1/Thanos/HeroSkin_1.bytes"),
        ("HeroSkin_2", "Documents/Resources/1.64.1/Thanos/HeroSkin_2.bytes"),
        ("Customization.pkg", "Documents/Resources/1.64.1/Customization.pkg.bytes"),
        ("GameVip.pkg", "Documents/Resources/1.64.1/GameVip.pkg.bytes"),
        ("HeroInfoLua.pkg", "Documents/Resources/1.64.1/HeroInfoLua.pkg.bytes"),
        ("KernelLua.pkg", "Documents/Resources/1.64.1/KernelLua.pkg.bytes"),
        ("PlayerInfoLua.pkg", "Documents/Resources/1.64.1/PlayerInfoLua.pkg.bytes"),
        ("StableSystems_3.pkg", "Documents/Resources/1.64.1/StableSystems_3.pkg.bytes"),
        ("systemLua_default.pkg", "Documents/Resources/1.64.1/systemLua_default.pkg.bytes")
    ]

    private static func loadLienQuanMenu2Project(onProgress: ((Double) -> Void)?) throws -> (project: PatchProject, rawPackageURL: URL, fingerprint: String) {
        var rules: [PatchRule] = []
        var hasher = SHA256()
        for spec in lienQuanMenu2Specs {
            guard let url = Bundle.main.url(forResource: spec.resourceName, withExtension: "bytes"),
                  let fileData = try? Data(contentsOf: url), !fileData.isEmpty else {
                throw NSError(
                    domain: "PatchHackService",
                    code: 404,
                    userInfo: [NSLocalizedDescriptionKey: "Thiếu \(spec.resourceName).bytes trong bundle cho Menu 2"]
                )
            }
            hasher.update(data: fileData)
            rules.append(
                PatchRule(
                    bundleID: "com.garena.game.kgvn",
                    relativePath: spec.relativePath,
                    replacementFilename: "\(spec.resourceName).bytes",
                    replacementData: fileData
                )
            )
        }
        onProgress?(1.0)
        let fp = hasher.finalize().map { String(format: "%02x", $0) }.joined()
        let rawURL = pakCacheDirectory.appendingPathComponent("yong38_menu2_active.bin")
        try? Data(fp.utf8).write(to: rawURL, options: .atomic)
        let project = PatchProject(
            name: "Yong38 Menu 2 (1.64.1)",
            bundleIdentifiers: ["com.garena.game.kgvn"],
            rules: rules
        )
        return (project, rawURL, "yong38-menu2-\(fp)")
    }

    private static func loadDecodedProject(onProgress: ((Double) -> Void)?) async throws -> (project: PatchProject, rawPackageURL: URL, fingerprint: String) {
        if selectedLienQuanMenu == .yong38Menu2 {
            return try loadLienQuanMenu2Project(onProgress: onProgress)
        }
        let (data, fp) = try await downloadPakData(onProgress: onProgress)
        let rawURL = pakCacheDirectory.appendingPathComponent(embeddedPackageFilename)
        try data.write(to: rawURL, options: .atomic)
        let project = try decodePatchPackage(from: data)
        return (project, rawURL, fp)
    }

    private static func applyProject(
        _ project: PatchProject,
        to target: PatchHackTarget,
        rawPackageURL: URL,
        onStep: ((String) -> Void)?
    ) async -> PatchHackTargetResult {
        guard let root = ContainerStore.resolveDataContainer(forBundleID: target.bundleID) else {
            return .containerNotFound(target: target)
        }

        let rules = project.rules.filter { $0.bundleID == target.bundleID }
        guard !rules.isEmpty else {
            return .writeFailed(target: target, reason: "No patch rules matched \(target.bundleID)")
        }

        let backupRoot = pakCacheDirectory.appendingPathComponent("Backups/\(target.bundleID)", isDirectory: true)
        var appliedTargets: [AppliedPatchRegistry.Target] = []

        do {
            for rule in rules {
                let rel = try PatchPathValidator.validateRelativePath(rule.relativePath)
                let dst = root.appendingPathComponent(rel)
                try ensureNotSymbolicLink(at: dst)
                let backup = backupRoot.appendingPathComponent(rel)
                try PatchWorkspaceService.backupOriginalFile(at: dst, backupURL: backup)
                try FileManager.default.createDirectory(at: dst.deletingLastPathComponent(), withIntermediateDirectories: true)
                do {
                    try rule.replacementData.write(to: dst, options: .atomic)
                } catch {
                    if FileManager.default.fileExists(atPath: dst.path) {
                        try? FileManager.default.removeItem(at: dst)
                    }
                    try rule.replacementData.write(to: dst, options: [])
                }
                appliedTargets.append(.init(bundleID: target.bundleID, relativePath: rel))
            }
            AppliedPatchRegistry.save(projectID: project.id, targets: appliedTargets, forKey: target.bundleID)
            return .success(target: target, detail: "Patched \(appliedTargets.count) file(s)")
        } catch {
            return .writeFailed(target: target, reason: error.localizedDescription)
        }
    }

    private static func restorePatchedFiles(from target: PatchHackTarget) async -> PatchHackTargetResult {
        guard let root = ContainerStore.resolveDataContainer(forBundleID: target.bundleID) else {
            return .containerNotFound(target: target)
        }

        let backupRoot = pakCacheDirectory.appendingPathComponent("Backups/\(target.bundleID)", isDirectory: true)
        let registryPaths = AppliedPatchRegistry.load(forKey: target.bundleID)?.targets.map(\.relativePath) ?? []
        var seen = Set<String>()
        let paths = (registryPaths + fallbackRelativePaths).filter { seen.insert($0).inserted }

        var restored = 0
        for rel in paths {
            let dst = root.appendingPathComponent(rel)
            let backup = backupRoot.appendingPathComponent(rel)
            if FileManager.default.fileExists(atPath: backup.path) {
                try? PatchWorkspaceService.restoreOriginalFile(from: backup, to: dst)
                restored += 1
            } else if FileManager.default.fileExists(atPath: dst.path) {
                try? FileManager.default.removeItem(at: dst)
                restored += 1
            }
        }
        AppliedPatchRegistry.clear(forKey: target.bundleID)
        return .removed(target: target, detail: "Restored \(restored) path(s)")
    }

    private static func ensureNotSymbolicLink(at url: URL) throws {
        guard FileManager.default.fileExists(atPath: url.path) else { return }
        let attrs = try FileManager.default.attributesOfItem(atPath: url.path)
        if (attrs[.type] as? FileAttributeType) == .typeSymbolicLink {
            throw PatchPackageError.symbolicLinkUnsupported
        }
    }

    private static func fingerprint(for response: HTTPURLResponse) -> String {
        let etag = response.value(forHTTPHeaderField: "ETag") ?? ""
        let lm = response.value(forHTTPHeaderField: "Last-Modified") ?? ""
        let len = response.expectedContentLength
        return "\(etag)|\(lm)|\(len)"
    }

    private final class PakDownloadDelegate: NSObject, URLSessionDataDelegate {
        private let onProgress: ((Double) -> Void)?
        private var received: Int64 = 0

        init(onProgress: ((Double) -> Void)?) {
            self.onProgress = onProgress
        }

        func urlSession(_ session: URLSession, dataTask: URLSessionDataTask, didReceive data: Data) {
            received += Int64(data.count)
            let total = dataTask.countOfBytesExpectedToReceive
            if total > 0 {
                onProgress?(min(1.0, Double(received) / Double(total)))
            }
        }
    }
}
