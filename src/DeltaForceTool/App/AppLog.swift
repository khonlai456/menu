import Foundation
import Combine
import Darwin

@MainActor
final class AppLog: ObservableObject {
    enum Level: String, CaseIterable {
        case info = "INFO"
        case success = "OK"
        case warning = "WARN"
        case error = "ERR"
    }

    struct Entry: Identifiable, Hashable {
        let id = UUID()
        let timestamp: Date
        let level: Level
        let message: String
    }

    static let shared = AppLog()

    @Published private(set) var entries: [Entry] = []
    private let maxEntries = 800
    private var captureInstalled = false
    private var stdoutSource: DispatchSourceRead?
    private var stderrSource: DispatchSourceRead?
    private var origStdoutFd: Int32 = -1
    private var origStderrFd: Int32 = -1

    private init() {}

    func setupLogCapture() {
        guard !captureInstalled else { return }
        captureInstalled = true

        setvbuf(stdout, nil, _IONBF, 0)
        setvbuf(stderr, nil, _IONBF, 0)

        origStdoutFd = dup(STDOUT_FILENO)
        origStderrFd = dup(STDERR_FILENO)

        installPipe(targetFd: STDOUT_FILENO, echoFd: origStdoutFd, isErrorStream: false)
        installPipe(targetFd: STDERR_FILENO, echoFd: origStderrFd, isErrorStream: true)
        log("[*] Log capture active (stdout + stderr)", level: .info)
    }

    private func installPipe(targetFd: Int32, echoFd: Int32, isErrorStream: Bool) {
        var fds: [Int32] = [0, 0]
        guard pipe(&fds) == 0 else { return }
        let readFd = fds[0]
        let writeFd = fds[1]
        dup2(writeFd, targetFd)
        close(writeFd)

        let source = DispatchSource.makeReadSource(fileDescriptor: readFd, queue: DispatchQueue.global(qos: .utility))
        var pending = Data()
        source.setEventHandler { [weak self] in
            var buf = [UInt8](repeating: 0, count: 4096)
            let n = read(readFd, &buf, buf.count)
            guard n > 0 else { return }
            if echoFd >= 0 {
                _ = buf.withUnsafeBytes { raw in
                    Darwin.write(echoFd, raw.baseAddress, n)
                }
            }
            pending.append(contentsOf: buf[0..<n])
            while let nl = pending.firstIndex(of: 0x0A) {
                let lineData = pending.subdata(in: 0..<nl)
                pending.removeSubrange(0...nl)
                let text = String(data: lineData, encoding: .utf8)?
                    .trimmingCharacters(in: .newlines) ?? ""
                guard !text.isEmpty else { continue }
                let inferred = Self.inferLevel(from: text, isErrorStream: isErrorStream)
                Task { @MainActor [weak self] in
                    self?.log(text, level: inferred)
                }
            }
        }
        source.setCancelHandler {
            close(readFd)
        }
        source.resume()
        if isErrorStream {
            stderrSource = source
        } else {
            stdoutSource = source
        }
    }

    private nonisolated static func inferLevel(from text: String, isErrorStream: Bool) -> Level {
        if text.contains("[-]") || text.localizedCaseInsensitiveContains("error") || text.localizedCaseInsensitiveContains("failed") {
            return .error
        }
        if text.contains("[+]") || text.contains("win??") {
            return .success
        }
        if text.contains("[!]") || text.localizedCaseInsensitiveContains("warn") {
            return .warning
        }
        return isErrorStream ? .info : .info
    }

    func log(_ message: String, level: Level = .info) {
        let entry = Entry(timestamp: Date(), level: level, message: message)
        entries.append(entry)
        if entries.count > maxEntries {
            entries.removeFirst(entries.count - maxEntries)
        }
    }

    func clear() {
        entries.removeAll()
    }

    func formattedDump() -> String {
        let df = DateFormatter()
        df.dateFormat = "HH:mm:ss.SSS"
        return entries.map { "[\(df.string(from: $0.timestamp))] [\($0.level.rawValue)] \($0.message)" }
            .joined(separator: "\n")
    }
}
