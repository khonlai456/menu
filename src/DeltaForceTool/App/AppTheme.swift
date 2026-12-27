import SwiftUI

enum AppLanguage: String, CaseIterable, Identifiable {
    case english = "en"
    case vietnamese = "vi"
    case simplifiedChinese = "zh-Hans"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .english: return "English"
        case .vietnamese: return "Tiếng Việt"
        case .simplifiedChinese: return "简体中文"
        }
    }

    var locale: Locale { Locale(identifier: rawValue) }

    var bundle: Bundle {
        if let path = Bundle.main.path(forResource: rawValue, ofType: "lproj"),
           let b = Bundle(path: path) {
            return b
        }
        return .main
    }

    func string(_ key: String, _ args: CVarArg...) -> String {
        let fmt = bundle.localizedString(forKey: key, value: key, table: nil)
        guard !args.isEmpty else { return fmt }
        return String(format: fmt, locale: locale, arguments: args)
    }
}

private struct AppLanguageEnvironmentKey: EnvironmentKey {
    static let defaultValue: AppLanguage = .vietnamese
}

extension EnvironmentValues {
    var appLanguage: AppLanguage {
        get { self[AppLanguageEnvironmentKey.self] }
        set { self[AppLanguageEnvironmentKey.self] = newValue }
    }
}

enum AppTheme {
    static let accent = Color(red: 0.28, green: 0.66, blue: 1.0)
    static let accentSecondary = Color(red: 0.44, green: 0.48, blue: 1.0)
    static let backgroundTop = Color(red: 0.05, green: 0.06, blue: 0.10)
    static let backgroundBottom = Color(red: 0.08, green: 0.09, blue: 0.15)
    static let cardFill = Color.white.opacity(0.06)
    static let cardBorder = Color.white.opacity(0.11)
    static let cornerRadius: CGFloat = 18
}

struct AppPageBackground: View {
    var body: some View {
        LinearGradient(
            colors: [AppTheme.backgroundTop, AppTheme.backgroundBottom],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }
}

struct AppCardBorder: ViewModifier {
    var highlightColor: Color?

    func body(content: Content) -> some View {
        content
            .background(
                RoundedRectangle(cornerRadius: AppTheme.cornerRadius, style: .continuous)
                    .fill(AppTheme.cardFill)
            )
            .overlay(
                RoundedRectangle(cornerRadius: AppTheme.cornerRadius, style: .continuous)
                    .strokeBorder(
                        (highlightColor ?? AppTheme.cardBorder).opacity(highlightColor == nil ? 1 : 0.45),
                        lineWidth: 1
                    )
            )
    }
}

struct AppCard<Content: View>: View {
    let highlightColor: Color?
    let padding: CGFloat
    @ViewBuilder let content: () -> Content

    init(highlightColor: Color? = nil, padding: CGFloat = 16, @ViewBuilder content: @escaping () -> Content) {
        self.highlightColor = highlightColor
        self.padding = padding
        self.content = content
    }

    var body: some View {
        content()
            .padding(padding)
            .modifier(AppCardBorder(highlightColor: highlightColor))
    }
}

struct AppStatusPill: View {
    enum Kind {
        case neutral, info, success, warning, danger

        var color: Color {
            switch self {
            case .neutral: return .secondary
            case .info: return AppTheme.accent
            case .success: return .green
            case .warning: return .orange
            case .danger: return .red
            }
        }
    }

    let text: String
    let kind: Kind

    var body: some View {
        Text(text)
            .font(.caption.weight(.semibold))
            .foregroundStyle(kind.color)
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(kind.color.opacity(0.16), in: Capsule())
            .overlay(Capsule().strokeBorder(kind.color.opacity(0.35), lineWidth: 1))
    }
}

struct AppSectionHeader<Trailing: View>: View {
    let title: String
    let subtitle: String?
    @ViewBuilder let trailing: () -> Trailing

    init(_ title: String, subtitle: String? = nil, @ViewBuilder trailing: @escaping () -> Trailing = { EmptyView() }) {
        self.title = title
        self.subtitle = subtitle
        self.trailing = trailing
    }

    var body: some View {
        HStack(alignment: .center, spacing: 10) {
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.headline.weight(.semibold))
                    .foregroundStyle(.white)
                if let subtitle, !subtitle.isEmpty {
                    Text(subtitle)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            Spacer()
            trailing()
        }
    }
}

struct AppButtonStyle: ButtonStyle {
    enum Kind { case primary, secondary, destructive }
    let kind: Kind

    func makeBody(configuration: Configuration) -> some View {
        let bg: Color = {
            switch kind {
            case .primary: return AppTheme.accent
            case .secondary: return Color.white.opacity(0.10)
            case .destructive: return Color.red.opacity(0.85)
            }
        }()
        configuration.label
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(kind == .secondary ? Color.white : Color.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 13)
            .background(bg.opacity(configuration.isPressed ? 0.72 : 1.0), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
            .scaleEffect(configuration.isPressed ? 0.985 : 1.0)
            .animation(.easeOut(duration: 0.12), value: configuration.isPressed)
    }
}

struct AppLogo: View {
    var size: CGFloat = 52

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: size * 0.26, style: .continuous)
                .fill(LinearGradient(colors: [AppTheme.accent, AppTheme.accentSecondary], startPoint: .topLeading, endPoint: .bottomTrailing))
            Image(systemName: "shield.lefthalf.filled.badge.checkmark")
                .font(.system(size: size * 0.48, weight: .semibold))
                .foregroundStyle(.white)
        }
        .frame(width: size, height: size)
    }
}
