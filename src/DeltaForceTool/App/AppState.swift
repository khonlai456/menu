import Foundation
import SwiftUI
import Combine

enum ExploitStatus: Equatable {
    case notStarted
    case unsupported(String)
    case failed(String)
    case success
}

enum ExploitSupportPolicy {
    static func currentOSVersionString() -> String {
        let v = ProcessInfo.processInfo.operatingSystemVersion
        return "\(v.majorVersion).\(v.minorVersion).\(v.patchVersion)"
    }

    static func validateHostBundleIdentifier() -> Bool {
        Bundle.main.bundleIdentifier == "com.apple.mobile.MobileHouseArrest"
    }
}

@MainActor
final class AppState: ObservableObject {
    @Published var exploitStatus: ExploitStatus = .notStarted
    @Published var unsupportedMessage: String?
    @Published var isKernelExploitRunning: Bool = false
    @Published var autoRunAttempted: Bool = false

    @AppStorage("app.languageCode") var languageCode: String = AppLanguage.vietnamese.rawValue

    var language: AppLanguage {
        get { AppLanguage(rawValue: languageCode) ?? .vietnamese }
        set { languageCode = newValue.rawValue }
    }

    func runExploitIfNeeded() async {
        guard !isKernelExploitRunning else { return }
        if case .success = exploitStatus { return }

        isKernelExploitRunning = true
        defer { isKernelExploitRunning = false }

        if sandbox_access_is_active() == 1 {
            AppLog.shared.log("Sandbox escape already active", level: .success)
            exploitStatus = .success
            return
        }

        AppLog.shared.log("Starting kexploit_opa334 + sandbox_escape (iOS \(ExploitSupportPolicy.currentOSVersionString()))...", level: .info)
        let code = await Task.detached(priority: .userInitiated) { () -> Int32 in
            run_container_access_session()
        }.value

        if code == 0 || sandbox_access_is_active() == 1 {
            AppLog.shared.log("Container & sandbox access active", level: .success)
            exploitStatus = .success
        } else if MCMBridgeAvailable() && ExploitSupportPolicy.validateHostBundleIdentifier() {
            AppLog.shared.log("Exploit returned \(code); falling back to MCM bridge", level: .warning)
            exploitStatus = .success
        } else {
            let msg = "Exploit/container access failed (code \(code))"
            AppLog.shared.log(msg, level: .error)
            exploitStatus = .failed(msg)
        }
    }
}
