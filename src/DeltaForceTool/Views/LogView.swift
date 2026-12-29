import SwiftUI
import UIKit

struct LogView: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject private var appLog = AppLog.shared
    @State private var filterLevel: AppLog.Level? = nil
    @State private var copiedToast = false

    private static let timeFormatter: DateFormatter = {
        let df = DateFormatter()
        df.dateFormat = "HH:mm:ss"
        return df
    }()

    private var filteredEntries: [AppLog.Entry] {
        guard let filter = filterLevel else { return appLog.entries }
        return appLog.entries.filter { $0.level == filter }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                filterBar
                Divider().overlay(Color.white.opacity(0.12))
                ScrollViewReader { proxy in
                    ScrollView {
                        LazyVStack(alignment: .leading, spacing: 6) {
                            ForEach(filteredEntries) { entry in
                                logRow(entry)
                                    .id(entry.id)
                            }
                        }
                        .padding(12)
                    }
                    .background(Color.black.opacity(0.92))
                    .onChange(of: appLog.entries.count) { _ in
                        if let last = filteredEntries.last {
                            withAnimation(.easeOut(duration: 0.15)) {
                                proxy.scrollTo(last.id, anchor: .bottom)
                            }
                        }
                    }
                }
            }
            .background(Color.black)
            .navigationTitle("Debug Logs (\(filteredEntries.count))")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Đóng") { dismiss() }
                }
                ToolbarItemGroup(placement: .topBarTrailing) {
                    Button {
                        UIPasteboard.general.string = appLog.formattedDump()
                        copiedToast = true
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                            copiedToast = false
                        }
                    } label: {
                        Image(systemName: copiedToast ? "checkmark" : "doc.on.doc")
                    }
                    Button(role: .destructive) {
                        appLog.clear()
                    } label: {
                        Image(systemName: "trash")
                    }
                }
            }
        }
    }

    private var filterBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                filterChip(title: "All (\(appLog.entries.count))", level: nil)
                ForEach(AppLog.Level.allCases, id: \.self) { lvl in
                    let count = appLog.entries.filter { $0.level == lvl }.count
                    filterChip(title: "\(lvl.rawValue) (\(count))", level: lvl)
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
        }
        .background(Color(white: 0.08))
    }

    private func filterChip(title: String, level: AppLog.Level?) -> some View {
        let selected = filterLevel == level
        return Button {
            filterLevel = level
        } label: {
            Text(title)
                .font(.caption.monospaced().weight(.semibold))
                .foregroundStyle(selected ? .black : .white)
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(selected ? AppTheme.accent : Color.white.opacity(0.10), in: Capsule())
        }
        .buttonStyle(.plain)
    }

    private func logRow(_ entry: AppLog.Entry) -> some View {
        HStack(alignment: .top, spacing: 6) {
            Text(Self.timeFormatter.string(from: entry.timestamp))
                .font(.system(size: 11, design: .monospaced))
                .foregroundStyle(.secondary)
            Text("[\(entry.level.rawValue)]")
                .font(.system(size: 11, weight: .bold, design: .monospaced))
                .foregroundStyle(color(for: entry.level))
            Text(entry.message)
                .font(.system(size: 11.5, design: .monospaced))
                .foregroundStyle(.white.opacity(0.92))
                .textSelection(.enabled)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private func color(for level: AppLog.Level) -> Color {
        switch level {
        case .info: return .cyan
        case .success: return .green
        case .warning: return .orange
        case .error: return .red
        }
    }
}
