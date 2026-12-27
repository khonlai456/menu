import Foundation
import UIKit
import Combine
import CryptoKit

enum RepositoryPackageKind: String, Codable, CaseIterable {
    case patch
    case wallpaper
}

struct PackageOSRange: Codable, Hashable {
    var minimum: String?
    var maximum: String?
    var builds: [String]?
}

struct RepositoryPackage: Codable, Hashable, Identifiable {
    var id: String { identifier }
    var identifier: String
    var kind: RepositoryPackageKind
    var name: String
    var summary: String
    var author: String
    var version: String
    var details: String?
    var category: String?
    var tags: [String]?
    var publishedAt: Date?
    var iconURL: URL?
    var bannerURL: URL?
    var screenshotURLs: [URL]?
    var downloadURL: URL
    var sha256: String?
    var expectedSize: Int64?
    var supportedOS: PackageOSRange?
    var changelog: String?
    var isFeatured: Bool?
    var isPrivate: Bool?
    var sharedPassword: String?
}

struct PackageRepository: Codable, Hashable {
    var schemaVersion: Int
    var identifier: String
    var name: String
    var summary: String?
    var iconURL: URL?
    var packages: [RepositoryPackage]
}

struct RepositorySource: Codable, Hashable, Identifiable {
    var id: UUID = UUID()
    var manifestURL: URL
    var isEnabled: Bool = true
    var addedAt: Date = Date()
    var displayName: String?
}

enum RepositorySourceState: Hashable {
    case idle
    case loading
    case loaded(Date)
    case failed(String)
}

enum PackageRepositoryError: LocalizedError {
    case insecureURL
    case unsupportedSchema
    case invalidManifest
    case invalidPackage
    case duplicatePackage
    case sourceAlreadyExists
    case sourceUnavailable
    case checksumMismatch
    case packageIdentityMismatch
    case incompatiblePackage
    case importUnavailable

    var errorDescription: String? {
        switch self {
        case .insecureURL: return "repository.error.insecure_url"
        case .unsupportedSchema: return "repository.error.unsupported_schema"
        case .invalidManifest: return "repository.error.invalid_manifest"
        case .invalidPackage: return "repository.error.invalid_package"
        case .duplicatePackage: return "repository.error.duplicate_package"
        case .sourceAlreadyExists: return "repository.error.source_exists"
        case .sourceUnavailable: return "repository.error.source_unavailable"
        case .checksumMismatch: return "repository.error.checksum"
        case .packageIdentityMismatch: return "repository.error.identity"
        case .incompatiblePackage: return "repository.error.incompatible"
        case .importUnavailable: return "repository.error.import_unavailable"
        }
    }
}

enum WallpaperLabError: LocalizedError {
    case unsafeContainerRoot
    case posterStoreUnavailable
    case unsupportedPosterLayout
    case unsupportedPackage
    case unsafeArchive
    case symbolicLinkUnsupported
    case packageTooLarge
    case noDescriptors
    case accessDenied
    case backupFailed
    case installFailed
    case restoreFailed

    var errorDescription: String? {
        switch self {
        case .unsafeContainerRoot: return "wallpaper.error.unsafe_container"
        case .posterStoreUnavailable: return "wallpaper.error.store_unavailable"
        case .unsupportedPosterLayout: return "wallpaper.error.layout"
        case .unsupportedPackage: return "wallpaper.error.package"
        case .unsafeArchive: return "wallpaper.error.archive"
        case .symbolicLinkUnsupported: return "wallpaper.error.symlink"
        case .packageTooLarge: return "wallpaper.error.size"
        case .noDescriptors: return "wallpaper.error.no_descriptors"
        case .accessDenied: return "wallpaper.error.access"
        case .backupFailed: return "wallpaper.error.backup"
        case .installFailed: return "wallpaper.error.install"
        case .restoreFailed: return "wallpaper.error.restore"
        }
    }
}

enum PackageRepositoryURLPolicy {
    static func validate(_ url: URL) throws -> URL {
        guard let scheme = url.scheme?.lowercased(), scheme == "https" else {
            throw PackageRepositoryError.insecureURL
        }
        return url
    }
}

@MainActor
final class PackageRepositoryStore: ObservableObject {
    @Published private(set) var sources: [RepositorySource] = []
    @Published private(set) var repositories: [UUID: PackageRepository] = [:]
    @Published private(set) var sourceStates: [UUID: RepositorySourceState] = [:]
    @Published private(set) var downloadingPackageKeys: Set<String> = []

    func refreshAll() async {
        for source in sources where source.isEnabled {
            sourceStates[source.id] = .loading
            do {
                let (data, _) = try await URLSession.shared.data(from: source.manifestURL)
                let repo = try JSONDecoder().decode(PackageRepository.self, from: data)
                guard repo.schemaVersion == 1 else { throw PackageRepositoryError.unsupportedSchema }
                repositories[source.id] = repo
                sourceStates[source.id] = .loaded(Date())
            } catch {
                sourceStates[source.id] = .failed(error.localizedDescription)
            }
        }
    }

    func addSource(url: URL) throws {
        let valid = try PackageRepositoryURLPolicy.validate(url)
        guard !sources.contains(where: { $0.manifestURL == valid }) else {
            throw PackageRepositoryError.sourceAlreadyExists
        }
        sources.append(RepositorySource(manifestURL: valid))
    }
}

actor RepositoryImagePipeline {
    static let shared = RepositoryImagePipeline()
    private var decodedCache: [URL: UIImage] = [:]

    func image(for url: URL) async throws -> UIImage {
        if let cached = decodedCache[url] {
            return cached
        }
        let (data, resp) = try await URLSession.shared.data(from: url)
        guard let http = resp as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }
        guard data.count <= 16 * 1024 * 1024, let img = UIImage(data: data) else {
            throw URLError(.cannotDecodeContentData)
        }
        decodedCache[url] = img
        return img
    }
}

@MainActor
final class RepositoryImageLoader: ObservableObject {
    @Published var image: UIImage?
    @Published var isLoading = false
    @Published var didFail = false

    func load(url: URL?) async {
        guard let url else { return }
        isLoading = true
        didFail = false
        defer { isLoading = false }
        do {
            image = try await RepositoryImagePipeline.shared.image(for: url)
        } catch {
            didFail = true
        }
    }
}
