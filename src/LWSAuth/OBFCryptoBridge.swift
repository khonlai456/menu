import Foundation
import CryptoKit

enum OBFPipelineFailure: Error {
    case invalidPayload
    case authentication
    case aes
    case utf8
    case unknownStep
}

@objc(OBFCryptoBridge)
final class OBFCryptoBridge: NSObject {
    @objc static func decode(_ encoded: String, keys: [Data]) throws -> String {
        guard let raw = Data(base64Encoded: encoded) else {
            throw OBFPipelineFailure.invalidPayload
        }
        var current = raw
        for keyData in keys.reversed() {
            guard current.count >= 32 else {
                throw OBFPipelineFailure.aes
            }
            let key = SymmetricKey(data: keyData)
            let box = try AES.GCM.SealedBox(combined: current)
            current = try AES.GCM.open(box, using: key)
        }
        guard let text = String(data: current, encoding: .utf8) else {
            throw OBFPipelineFailure.utf8
        }
        return text
    }
}
