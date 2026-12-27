import Foundation
import Combine

@MainActor
final class MeoCheatFeatureLogic: ObservableObject {
    @Published var statusMessage: String?
    @Published var isApplyingPatch = false

    let config: MeoCheatConfig

    init(config: MeoCheatConfig) {
        self.config = config
    }

    /// Xử lý nút bấm trên thanh pill nổi: [S] [TT] [BD] [AIM] [EDR]
    func handleQuickPill(_ tag: String, onToggleCollapse: () -> Void) {
        switch tag {
        case "S":
            onToggleCollapse()
        case "TT", "BD":
            config.settings.autoExecutePunish.toggle()
            statusMessage = config.settings.autoExecutePunish ? "Bộc Phá & Trừng: ON" : "Bộc Phá & Trừng: OFF"
        case "AIM":
            config.settings.aimPredict.toggle()
            statusMessage = config.settings.aimPredict ? "Aim Đoán Hướng: ON" : "Aim Đoán Hướng: OFF"
        case "EDR":
            config.settings.espEnabled.toggle()
            statusMessage = config.settings.espEnabled ? "ESP: ON" : "ESP: OFF"
        default:
            break
        }
    }

    func adjustCameraScale(by delta: Double) {
        let next = (config.settings.cameraScale + delta).clamped(to: 1.0...3.0)
        config.settings.cameraScale = (next * 10).rounded() / 10
    }

    func applySkinAndPatchPack() async {
        guard !isApplyingPatch else { return }
        isApplyingPatch = true
        defer { isApplyingPatch = false }

        let target = PatchHackService.targets.first { $0.bundleID == "com.garena.game.kgvn" }
            ?? PatchHackTarget(bundleID: "com.garena.game.kgvn", displayName: "Liên Quân Mobile VN")

        let outcome = await PatchHackService.apply(to: [target])
        if let first = outcome.results.first {
            statusMessage = first.detailMessage
        }
    }

    func restoreOriginalFiles() async {
        guard !isApplyingPatch else { return }
        isApplyingPatch = true
        defer { isApplyingPatch = false }

        let target = PatchHackService.targets.first { $0.bundleID == "com.garena.game.kgvn" }
            ?? PatchHackTarget(bundleID: "com.garena.game.kgvn", displayName: "Liên Quân Mobile VN")

        let res = await PatchHackService.unpatch(from: [target])
        statusMessage = res[target.bundleID]?.detailMessage
    }

    func attachLWSCheckToOverlay() {
        statusMessage = "Đang gắn CheckTo Overlay (LWSAuth)"
    }
}

private extension Comparable {
    func clamped(to range: ClosedRange<Self>) -> Self {
        min(max(self, range.lowerBound), range.upperBound)
    }
}
