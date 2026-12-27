import Foundation
import BackgroundTasks
import UserNotifications

enum PatchUpdateNotifier {
    static func requestAuthorizationIfNeeded() async {
        let center = UNUserNotificationCenter.current()
        _ = try? await center.requestAuthorization(options: [.alert, .sound, .badge])
    }

    static func postUpdateAvailableNotification() async {
        let content = UNMutableNotificationContent()
        content.title = NSLocalizedString("ph.notify_update_title", comment: "")
        content.body = NSLocalizedString("ph.notify_update_body", comment: "")
        content.sound = .default

        let req = UNNotificationRequest(
            identifier: "patchhack.update.available",
            content: content,
            trigger: nil
        )
        try? await UNUserNotificationCenter.current().add(req)
    }
}

enum PatchUpdateBackgroundTask {
    static let identifier = "com.yangjiii.3105.patch-update"

    static func register() {
        BGTaskScheduler.shared.register(forTaskWithIdentifier: identifier, using: nil) { task in
            guard let refresh = task as? BGAppRefreshTask else {
                task.setTaskCompleted(success: false)
                return
            }
            handle(refresh)
        }
    }

    static func scheduleNext() {
        let req = BGAppRefreshTaskRequest(identifier: identifier)
        req.earliestBeginDate = Date(timeIntervalSinceNow: 6 * 3600)
        try? BGTaskScheduler.shared.submit(req)
    }

    private static func handle(_ task: BGAppRefreshTask) {
        scheduleNext()
        let completion = Completion(task: task)
        task.expirationHandler = {
            completion.finish(success: false)
        }

        Task {
            if let info = await PatchHackService.fetchRemoteInfo() {
                let applied = UserDefaults.standard.string(forKey: "patchHack.pakFingerprint") ?? ""
                let notified = UserDefaults.standard.string(forKey: "patchHack.notifiedFingerprint") ?? ""
                if !info.fingerprint.isEmpty, info.fingerprint != applied, info.fingerprint != notified {
                    UserDefaults.standard.set(info.fingerprint, forKey: "patchHack.notifiedFingerprint")
                    await PatchUpdateNotifier.postUpdateAvailableNotification()
                }
            }
            completion.finish(success: true)
        }
    }

    private final class Completion {
        private let lock = NSLock()
        private var done = false
        private let task: BGAppRefreshTask

        init(task: BGAppRefreshTask) {
            self.task = task
        }

        func finish(success: Bool) {
            lock.lock()
            defer { lock.unlock() }
            guard !done else { return }
            done = true
            task.setTaskCompleted(success: success)
        }
    }
}
