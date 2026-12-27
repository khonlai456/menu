import Foundation
import Combine

struct PatchLibraryItem: Identifiable, Hashable {
    var id: UUID { summary.packageID }
    var data: Data
    var summary: PatchPackageSummary
    var existingURL: URL
    var origin: PatchPackageOrigin
}

struct PatchPasswordRequest: Identifiable {
    let id = UUID()
    let data: Data
    let summary: PatchPackageSummary
    let existingURL: URL?
    let origin: PatchPackageOrigin
}

struct PatchStoreAlert: Identifiable {
    let id = UUID()
    let titleKey: String
    let messageKey: String
    let messageArgument: String?
}

struct PatchProjectDraft: Codable, Hashable {
    var name: String
    var bundleIdentifiers: [String]
    var directories: [PatchDirectory]
    var rules: [PatchRule]
}

struct PatchDraftRequest: Identifiable {
    let id = UUID()
    let draft: PatchProjectDraft
}

struct PatchImportRequest: Identifiable {
    let id = UUID()
    let source: PatchImportSource
}

enum PatchImportSource: Hashable {
    case file(URL)
    case remote(URL)
    case invalid
}

final class PatchDraftCoordinator: ObservableObject {
    @Published var request: PatchDraftRequest?
    @Published var importRequest: PatchImportRequest?

    func openDraft(_ draft: PatchProjectDraft) {
        request = PatchDraftRequest(draft: draft)
    }

    func openImport(_ source: PatchImportSource) {
        importRequest = PatchImportRequest(source: source)
    }
}

@MainActor
final class PatchProjectStore: ObservableObject {
    @Published private(set) var items: [PatchLibraryItem] = []
    @Published var isBusy = false
    @Published var passwordRequest: PatchPasswordRequest?
    @Published var alert: PatchStoreAlert?
    @Published var unlockErrorKey: String?

    private let fm = FileManager.default
    private var projectsDirectory: URL {
        let docs = fm.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let dir = docs.appendingPathComponent("PatchProjects", isDirectory: true)
        try? fm.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }

    func reload() {
        let urls = (try? fm.contentsOfDirectory(at: projectsDirectory, includingPropertiesForKeys: nil)) ?? []
        var loaded: [PatchLibraryItem] = []
        for url in urls where url.pathExtension == "3105" || url.pathExtension == "bin" {
            if let data = try? Data(contentsOf: url),
               let decoded = try? PatchPackageCodec.decode(data: data, origin: .file(url)) {
                loaded.append(PatchLibraryItem(data: data, summary: decoded.summary, existingURL: url, origin: .file(url)))
            }
        }
        items = loaded
    }

    func save(project: PatchProject, password: String? = nil) throws -> URL {
        let data = try PatchPackageCodec.encode(project: project, password: password)
        let url = projectsDirectory.appendingPathComponent("\(project.id.uuidString).3105")
        try data.write(to: url, options: .atomic)
        reload()
        return url
    }

    func delete(_ item: PatchLibraryItem) throws {
        try fm.removeItem(at: item.existingURL)
        reload()
    }
}

enum AppliedPatchRegistry {
    private static let defaultsKey = "3105.applied_patch_registry.v1"

    struct Target: Codable, Hashable {
        var bundleID: String
        var relativePath: String
    }

    struct Record: Codable, Hashable {
        var projectID: UUID
        var appliedAt: Date
        var targets: [Target]
    }

    static func load(forKey key: String = "default") -> Record? {
        guard let dict = UserDefaults.standard.dictionary(forKey: defaultsKey) as? [String: Data],
              let data = dict[key] else { return nil }
        return try? JSONDecoder().decode(Record.self, from: data)
    }

    static func save(projectID: UUID, targets: [Target], forKey key: String = "default") {
        var dict = (UserDefaults.standard.dictionary(forKey: defaultsKey) as? [String: Data]) ?? [:]
        let record = Record(projectID: projectID, appliedAt: Date(), targets: targets)
        if let encoded = try? JSONEncoder().encode(record) {
            dict[key] = encoded
            UserDefaults.standard.set(dict, forKey: defaultsKey)
        }
    }

    static func clear(forKey key: String = "default") {
        var dict = (UserDefaults.standard.dictionary(forKey: defaultsKey) as? [String: Data]) ?? [:]
        dict.removeValue(forKey: key)
        UserDefaults.standard.set(dict, forKey: defaultsKey)
    }
}

enum PatchWorkspaceService {
    static func backupOriginalFile(at targetURL: URL, backupURL: URL) throws {
        let fm = FileManager.default
        let parent = backupURL.deletingLastPathComponent()
        try fm.createDirectory(at: parent, withIntermediateDirectories: true)
        if !fm.fileExists(atPath: backupURL.path), fm.fileExists(atPath: targetURL.path) {
            try fm.copyItem(at: targetURL, to: backupURL)
        }
    }

    static func restoreOriginalFile(from backupURL: URL, to targetURL: URL) throws {
        let fm = FileManager.default
        guard fm.fileExists(atPath: backupURL.path) else { return }
        if fm.fileExists(atPath: targetURL.path) {
            try fm.removeItem(at: targetURL)
        }
        try fm.copyItem(at: backupURL, to: targetURL)
        try fm.removeItem(at: backupURL)
    }
}
