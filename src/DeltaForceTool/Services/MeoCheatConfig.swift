import Foundation
import Combine

enum MeoCheatTab: String, CaseIterable, Identifiable, Codable {
    case main = "Chính"
    case esp = "ESP"
    case aim = "Aim"
    case skin = "Đổi Đồ"
    case report = "Check Tố"

    var id: String { rawValue }
}

struct MeoCheatSettings: Codable, Equatable {
    // Tab Chính
    var espEnabled: Bool = true
    var checkEloCancel: Bool = false
    var unlockSkinVIP: Bool = false
    var aimPredict: Bool = false
    var autoExecutePunish: Bool = false
    var checkProfile: Bool = false
    var cameraScale: Double = 2.2

    // Tab ESP
    var espBox: Bool = true
    var espLine: Bool = true
    var espHealth: Bool = true
    var espCooldown: Bool = true
    var espMinimap: Bool = true

    // Tab Aim
    var aimFovRadius: Double = 120
    var aimSmooth: Double = 0.65
    var aimTargetLowestHP: Bool = true
    var aimHeroCount: Int = 25

    // Tab Đổi Đồ & Check Tố
    var selectedServerTag: String = "VN"
    var pillOffsetX: Double = 0
    var pillOffsetY: Double = 0
}

@MainActor
final class MeoCheatConfig: ObservableObject {
    @Published var settings: MeoCheatSettings {
        didSet { save() }
    }

    private let configURL: URL = {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return docs.appendingPathComponent("meo_cheat_config.json")
    }()

    init() {
        if let data = try? Data(contentsOf: configURL),
           let decoded = try? JSONDecoder().decode(MeoCheatSettings.self, from: data) {
            self.settings = decoded
        } else {
            self.settings = MeoCheatSettings()
        }
    }

    var cameraLabel: String {
        let formatted = String(format: "%.1fx", settings.cameraScale)
        if settings.cameraScale >= 2.5 { return "\(formatted) Siêu Xa" }
        if settings.cameraScale >= 2.0 { return "\(formatted) Rất Xa" }
        if settings.cameraScale >= 1.5 { return "\(formatted) Xa" }
        return "\(formatted) Mặc Định"
    }

    func save() {
        guard let data = try? JSONEncoder().encode(settings) else { return }
        try? data.write(to: configURL, options: .atomic)
    }

    func resetToDefaults() {
        settings = MeoCheatSettings()
    }
}
