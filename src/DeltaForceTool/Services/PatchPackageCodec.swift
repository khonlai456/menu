import Foundation
import CryptoKit
import CommonCrypto

struct PatchDirectory: Codable, Hashable, Identifiable {
    var id: UUID = UUID()
    var bundleID: String
    var relativePath: String
}

struct PatchRule: Codable, Hashable, Identifiable {
    var id: UUID = UUID()
    var bundleID: String
    var relativePath: String
    var replacementFilename: String
    var replacementData: Data
}

struct PatchProject: Codable, Hashable, Identifiable {
    var id: UUID = UUID()
    var name: String
    var author: String?
    var isPrivate: Bool = false
    var createdAt: Date = Date()
    var updatedAt: Date = Date()
    var bundleIdentifiers: [String]
    var directories: [PatchDirectory] = []
    var rules: [PatchRule]

    init(
        id: UUID = UUID(),
        name: String,
        author: String? = nil,
        isPrivate: Bool = false,
        createdAt: Date = Date(),
        updatedAt: Date = Date(),
        bundleIdentifiers: [String],
        directories: [PatchDirectory] = [],
        rules: [PatchRule]
    ) {
        self.id = id
        self.name = name
        self.author = author
        self.isPrivate = isPrivate
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.bundleIdentifiers = bundleIdentifiers
        self.directories = directories
        self.rules = rules
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = try c.decode(UUID.self, forKey: .id)
        name = try c.decode(String.self, forKey: .name)
        author = try c.decodeIfPresent(String.self, forKey: .author)
        isPrivate = try c.decodeIfPresent(Bool.self, forKey: .isPrivate) ?? false
        createdAt = try c.decodeIfPresent(Date.self, forKey: .createdAt) ?? Date()
        updatedAt = try c.decodeIfPresent(Date.self, forKey: .updatedAt) ?? Date()
        bundleIdentifiers = try c.decode([String].self, forKey: .bundleIdentifiers)
        directories = try c.decodeIfPresent([PatchDirectory].self, forKey: .directories) ?? []
        rules = try c.decode([PatchRule].self, forKey: .rules)
    }
}

struct PatchPackageSummary: Hashable {
    var packageID: UUID
    var schemaVersion: Int
    var isPasswordProtected: Bool
    var keyFingerprint: String
    var repositoryName: String?
    var repositoryURL: URL?
    var packageIdentifier: String?
}

enum PatchPackageOrigin: Hashable {
    case draft
    case file(URL)
    case remote(URL)
}

enum PatchPackageError: LocalizedError {
    case targetAppUnavailable
    case targetOccupied
    case restoreTargetsChanged
    case unsupportedFormat
    case unsupportedVersion
    case invalidPasswordOrCorruptedPackage
    case invalidBundleIdentifier
    case unsafeTargetPath
    case sizeLimitExceeded
    case duplicateTarget
    case invalidProject
    case keychainFailed
    case symbolicLinkUnsupported
    case projectAlreadyApplied
    case activePatchCannotBeDeleted
    case privatePatchRequiresPassword
    case privateOperationFailed
    case applyFailed
    case restoreFailed
    case resetFailed
    case invalidImportLink
    case remoteImportFailed

    var errorDescription: String? {
        switch self {
        case .targetAppUnavailable: return "patch.error.app_unavailable"
        case .targetOccupied: return "patch.error.target_occupied"
        case .restoreTargetsChanged: return "patch.error.restore_targets_changed"
        case .unsupportedFormat: return "patch.error.unsupported_format"
        case .unsupportedVersion: return "patch.error.unsupported_version"
        case .invalidPasswordOrCorruptedPackage: return "patch.error.password_or_corrupt"
        case .invalidBundleIdentifier: return "patch.error.invalid_bundle"
        case .unsafeTargetPath: return "patch.error.unsafe_path"
        case .sizeLimitExceeded: return "patch.error.size_limit"
        case .duplicateTarget: return "patch.error.duplicate_target"
        case .invalidProject: return "patch.error.invalid_project"
        case .keychainFailed: return "patch.error.keychain"
        case .symbolicLinkUnsupported: return "patch.error.symlink"
        case .projectAlreadyApplied: return "patch.error.already_applied"
        case .activePatchCannotBeDeleted: return "patch.error.active_delete"
        case .privatePatchRequiresPassword: return "patch.error.private_password"
        case .privateOperationFailed: return "patch.error.private_operation"
        case .applyFailed: return "patch.error.apply"
        case .restoreFailed: return "patch.error.restore"
        case .resetFailed: return "patch.error.reset"
        case .invalidImportLink: return "patch.error.invalid_import_link"
        case .remoteImportFailed: return "patch.error.remote_import"
        }
    }
}

enum PatchPathValidator {
    private static let allowedBundleChars = CharacterSet(charactersIn: "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789.-_")

    static func validateBundleID(_ bundleID: String) throws {
        guard !bundleID.isEmpty,
              bundleID.unicodeScalars.allSatisfy({ allowedBundleChars.contains($0) }),
              !bundleID.contains("..") else {
            throw PatchPackageError.invalidBundleIdentifier
        }
    }

    static func validateRelativePath(_ path: String) throws -> String {
        let trimmed = path.trimmingCharacters(in: CharacterSet(charactersIn: "/"))
        guard !trimmed.isEmpty,
              !trimmed.hasPrefix("/"),
              !trimmed.split(separator: "/").contains(".."),
              !trimmed.contains("\0") else {
            throw PatchPackageError.unsafeTargetPath
        }
        return trimmed
    }
}

struct DecodedPatchPackage {
    let project: PatchProject
    let contentKey: SymmetricKey
    let summary: PatchPackageSummary
}

enum PatchPackageCodec {
    private static let magic = Data("3105PATCH\0".utf8)
    private static let currentSchemaVersion = 2
    private static let supportedSchemaVersions = [1, 2, 3]
    private static let maxPackageSize = 96 * 1024 * 1024

    private struct Envelope: Codable {
        var schemaVersion: Int
        var keyAADVersion: Int?
        var packageID: UUID
        var isPasswordProtected: Bool
        var kdfSalt: Data?
        var kdfIterations: Int?
        var wrappedContentKey: Data?
        var publicContentKey: Data?
        var keyFingerprint: Data
        var encryptedPayload: Data
    }

    private struct Payload: Codable {
        var project: PatchProject
        var replacementDigests: [String: Data]
    }

    private static func keyAAD(for packageID: UUID, version: Int, purpose: String) -> Data {
        Data("3105PATCH/v\(version)/\(purpose)/\(packageID.uuidString)".utf8)
    }

    private static func open(_ combined: Data, key: SymmetricKey, aad: Data) throws -> Data {
        let box = try AES.GCM.SealedBox(combined: combined)
        return try AES.GCM.open(box, using: key, authenticating: aad)
    }

    static func validate(_ project: PatchProject) throws {
        guard !project.name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
              !project.rules.isEmpty else {
            throw PatchPackageError.invalidProject
        }
        var seen = Set<String>()
        var totalBytes = 0
        for rule in project.rules {
            try PatchPathValidator.validateBundleID(rule.bundleID)
            let rel = try PatchPathValidator.validateRelativePath(rule.relativePath)
            let targetKey = "\(rule.bundleID)::\(rel)"
            guard seen.insert(targetKey).inserted else {
                throw PatchPackageError.duplicateTarget
            }
            totalBytes += rule.replacementData.count
            if totalBytes > maxPackageSize {
                throw PatchPackageError.sizeLimitExceeded
            }
        }
    }

    static func encode(project: PatchProject, password: String? = nil) throws -> Data {
        try validate(project)

        let contentKey = SymmetricKey(size: .bits256)
        var digests: [String: Data] = [:]
        for rule in project.rules {
            digests[rule.id.uuidString] = Data(SHA256.hash(data: rule.replacementData))
        }

        let payload = Payload(project: project, replacementDigests: digests)
        let encoder = PropertyListEncoder()
        encoder.outputFormat = .binary
        let payloadData = try encoder.encode(payload)

        let payloadAAD = keyAAD(for: project.id, version: currentSchemaVersion, purpose: "payload")
        let sealedPayload = try AES.GCM.seal(payloadData, using: contentKey, authenticating: payloadAAD)
        guard let combinedPayload = sealedPayload.combined else {
            throw PatchPackageError.invalidProject
        }

        let keyRaw = contentKey.withUnsafeBytes { Data($0) }
        let fingerprint = Data(SHA256.hash(data: keyRaw))

        let envelope: Envelope
        if let password, !password.isEmpty {
            var salt = Data(count: 16)
            _ = salt.withUnsafeMutableBytes { SecRandomCopyBytes(kSecRandomDefault, 16, $0.baseAddress!) }
            let iterations = 100_000
            let kek = try deriveKey(password: password, salt: salt, iterations: iterations)
            let keyWrapAAD = keyAAD(for: project.id, version: currentSchemaVersion, purpose: "key")
            let wrapped = try AES.GCM.seal(keyRaw, using: kek, authenticating: keyWrapAAD)
            envelope = Envelope(
                schemaVersion: currentSchemaVersion,
                keyAADVersion: currentSchemaVersion,
                packageID: project.id,
                isPasswordProtected: true,
                kdfSalt: salt,
                kdfIterations: iterations,
                wrappedContentKey: wrapped.combined,
                publicContentKey: nil,
                keyFingerprint: fingerprint,
                encryptedPayload: combinedPayload
            )
        } else {
            envelope = Envelope(
                schemaVersion: currentSchemaVersion,
                keyAADVersion: currentSchemaVersion,
                packageID: project.id,
                isPasswordProtected: false,
                kdfSalt: nil,
                kdfIterations: nil,
                wrappedContentKey: nil,
                publicContentKey: keyRaw,
                keyFingerprint: fingerprint,
                encryptedPayload: combinedPayload
            )
        }

        let envData = try encoder.encode(envelope)
        var out = Data()
        out.append(magic)
        out.append(envData)
        return out
    }

    static func decode(data: Data, password: String? = nil, origin: PatchPackageOrigin = .draft) throws -> DecodedPatchPackage {
        guard data.count <= maxPackageSize else { throw PatchPackageError.sizeLimitExceeded }
        guard data.starts(with: magic) else { throw PatchPackageError.unsupportedFormat }

        let envData = Data(data.dropFirst(magic.count))
        let envelope: Envelope
        do {
            envelope = try PropertyListDecoder().decode(Envelope.self, from: envData)
        } catch {
            throw PatchPackageError.unsupportedFormat
        }

        guard supportedSchemaVersions.contains(envelope.schemaVersion) else {
            throw PatchPackageError.unsupportedVersion
        }

        let contentKey: SymmetricKey
        if envelope.isPasswordProtected {
            guard let password, !password.isEmpty else {
                throw PatchPackageError.privatePatchRequiresPassword
            }
            guard let salt = envelope.kdfSalt,
                  let iterations = envelope.kdfIterations,
                  let wrapped = envelope.wrappedContentKey else {
                throw PatchPackageError.invalidPasswordOrCorruptedPackage
            }
            let kek = try deriveKey(password: password, salt: salt, iterations: iterations)
            let wrapVer = envelope.keyAADVersion ?? envelope.schemaVersion
            let keyWrapAAD = keyAAD(for: envelope.packageID, version: wrapVer, purpose: "key")
            do {
                let rawKey = try open(wrapped, key: kek, aad: keyWrapAAD)
                contentKey = SymmetricKey(data: rawKey)
            } catch {
                throw PatchPackageError.invalidPasswordOrCorruptedPackage
            }
        } else {
            guard let rawKey = envelope.publicContentKey else {
                throw PatchPackageError.invalidPasswordOrCorruptedPackage
            }
            contentKey = SymmetricKey(data: rawKey)
        }

        let payloadAAD = keyAAD(for: envelope.packageID, version: envelope.schemaVersion, purpose: "payload")
        let payload: Payload
        do {
            let decrypted = try open(envelope.encryptedPayload, key: contentKey, aad: payloadAAD)
            payload = try PropertyListDecoder().decode(Payload.self, from: decrypted)
        } catch {
            throw PatchPackageError.invalidPasswordOrCorruptedPackage
        }

        try validate(payload.project)

        for rule in payload.project.rules {
            if let expected = payload.replacementDigests[rule.id.uuidString] {
                let actual = Data(SHA256.hash(data: rule.replacementData))
                guard actual == expected else {
                    throw PatchPackageError.invalidPasswordOrCorruptedPackage
                }
            }
        }

        let repoURL: URL? = if case .remote(let url) = origin { url } else { nil }
        let summary = PatchPackageSummary(
            packageID: envelope.packageID,
            schemaVersion: envelope.schemaVersion,
            isPasswordProtected: envelope.isPasswordProtected,
            keyFingerprint: envelope.keyFingerprint.map { String(format: "%02x", $0) }.joined(),
            repositoryName: nil,
            repositoryURL: repoURL,
            packageIdentifier: nil
        )
        return DecodedPatchPackage(project: payload.project, contentKey: contentKey, summary: summary)
    }

    private static func deriveKey(password: String, salt: Data, iterations: Int) throws -> SymmetricKey {
        let passwordData = Data(password.utf8)
        var derived = Data(count: 32)
        let status = derived.withUnsafeMutableBytes { outPtr in
            salt.withUnsafeBytes { saltPtr in
                passwordData.withUnsafeBytes { passPtr in
                    CCKeyDerivationPBKDF(
                        CCPBKDFAlgorithm(kCCPBKDF2),
                        passPtr.baseAddress?.assumingMemoryBound(to: Int8.self),
                        passwordData.count,
                        saltPtr.baseAddress?.assumingMemoryBound(to: UInt8.self),
                        salt.count,
                        CCPseudoRandomAlgorithm(kCCPRFHmacAlgSHA256),
                        UInt32(iterations),
                        outPtr.baseAddress?.assumingMemoryBound(to: UInt8.self),
                        32
                    )
                }
            }
        }
        guard status == kCCSuccess else {
            throw PatchPackageError.invalidPasswordOrCorruptedPackage
        }
        return SymmetricKey(data: derived)
    }
}
