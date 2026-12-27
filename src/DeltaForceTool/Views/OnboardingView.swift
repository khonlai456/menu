import SwiftUI

enum OnboardingStep: Int, CaseIterable {
    case language
    case welcome
    case versions
    case install
}

enum OnboardingNavigationDirection {
    case forward
    case backward
}

enum OnboardingStore {
    private static let completedFingerprintKey = "onboarding.completedFingerprint"
    private static let completedVersionKey = "onboarding.completedVersion"

    static var currentVersion: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "2.0"
    }

    static func isCompletedForCurrentBuild() -> Bool {
        let ud = UserDefaults.standard
        return ud.string(forKey: completedVersionKey) == currentVersion
            && ud.string(forKey: completedFingerprintKey) != nil
    }

    static func markCompleted() {
        let ud = UserDefaults.standard
        ud.set(currentVersion, forKey: completedVersionKey)
        ud.set(Bundle.main.bundleIdentifier ?? "com.apple.mobile.MobileHouseArrest", forKey: completedFingerprintKey)
    }
}

struct OnboardingView: View {
    @EnvironmentObject private var appState: AppState
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.appLanguage) private var language

    @State private var step: OnboardingStep = .language
    @State private var direction: OnboardingNavigationDirection = .forward
    let onComplete: () -> Void

    var body: some View {
        ZStack {
            AppPageBackground()
            VStack(spacing: 24) {
                Spacer()
                Group {
                    switch step {
                    case .language: languageStep
                    case .welcome: welcomeStep
                    case .versions: versionsStep
                    case .install: installStep
                    }
                }
                .transition(reduceMotion ? .opacity : .asymmetric(
                    insertion: .move(edge: direction == .forward ? .trailing : .leading).combined(with: .opacity),
                    removal: .move(edge: direction == .forward ? .leading : .trailing).combined(with: .opacity)
                ))
                Spacer()
                HStack(spacing: 12) {
                    if step != .language {
                        Button(language.string("ph.retry").isEmpty ? "Back" : "Back") {
                            direction = .backward
                            withAnimation { step = OnboardingStep(rawValue: step.rawValue - 1) ?? .language }
                        }
                        .buttonStyle(AppButtonStyle(kind: .secondary))
                    }
                    Button(step == .install ? language.string("ph.done") : "Continue") {
                        if let next = OnboardingStep(rawValue: step.rawValue + 1) {
                            direction = .forward
                            withAnimation { step = next }
                        } else {
                            onComplete()
                        }
                    }
                    .buttonStyle(AppButtonStyle(kind: .primary))
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 24)
            }
        }
    }

    private var languageStep: some View {
        AppCard {
            VStack(alignment: .leading, spacing: 14) {
                AppSectionHeader(language.string("onboarding.language_title"), subtitle: language.string("onboarding.language_subtitle"))
                ForEach(AppLanguage.allCases) { lang in
                    Button {
                        appState.languageCode = lang.rawValue
                    } label: {
                        HStack {
                            Text(lang.displayName).foregroundStyle(.white)
                            Spacer()
                            if appState.language == lang {
                                Image(systemName: "checkmark.circle.fill").foregroundStyle(AppTheme.accent)
                            }
                        }
                        .padding(12)
                        .background(Color.white.opacity(appState.language == lang ? 0.12 : 0.05), in: RoundedRectangle(cornerRadius: 12))
                    }
                }
                Text(language.string("onboarding.language_hint"))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.horizontal, 20)
    }

    private var welcomeStep: some View {
        AppCard {
            VStack(spacing: 16) {
                AppLogo(size: 64)
                AppStatusPill(text: language.string("onboarding.welcome_badge"), kind: .info)
                Text(language.string("onboarding.welcome_title"))
                    .font(.title2.bold())
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                Text(language.string("onboarding.welcome_message"))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
        }
        .padding(.horizontal, 20)
    }

    private var versionsStep: some View {
        AppCard {
            VStack(alignment: .leading, spacing: 12) {
                AppSectionHeader(language.string("onboarding.versions_title"), subtitle: language.string("onboarding.versions_subtitle"))
                Label(language.string("onboarding.developer_beta"), systemImage: "checkmark.circle.fill")
                    .foregroundStyle(.green)
                Label(language.string("onboarding.public_beta"), systemImage: "checkmark.circle.fill")
                    .foregroundStyle(.green)
                Text(language.string("onboarding.versions_footer"))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.horizontal, 20)
    }

    private var installStep: some View {
        let validHost = ExploitSupportPolicy.validateHostBundleIdentifier()
        return AppCard(highlightColor: validHost ? .green : .orange) {
            VStack(alignment: .leading, spacing: 12) {
                AppSectionHeader(language.string("onboarding.install_title"))
                Text(language.string("onboarding.install_message"))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                HStack(spacing: 10) {
                    Image(systemName: validHost ? "checkmark.seal.fill" : "exclamationmark.triangle.fill")
                        .foregroundStyle(validHost ? .green : .orange)
                    Text(validHost ? language.string("onboarding.install_ok") : language.string("onboarding.install_bad"))
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.white)
                }
                Text(language.string("onboarding.install_footer"))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.horizontal, 20)
    }
}
