import SwiftUI
import Combine

struct PatchHackView: View {
    @EnvironmentObject private var appState: AppState
    @Environment(\.appLanguage) private var language
    @Environment(\.scenePhase) private var scenePhase

    @AppStorage("patchHack.selection") private var storedSelection: String = PatchHackService.targets.first?.bundleID ?? "com.garena.game.kgvn"
    @AppStorage("patchHack.pakFingerprint") private var appliedPakFingerprint: String = ""
    @AppStorage("patchHack.notifiedFingerprint") private var notifiedPakFingerprint: String = ""

    @State private var selectedBundleIDs: Set<String> = []
    @State private var isWorking = false
    @State private var results: [PatchHackTargetResult] = []
    @State private var showsResult = false
    @State private var resultTitleKey = "ph.result_title"
    @State private var showsNoSelectionAlert = false
    @State private var isUnpatchResult = false
    @State private var updateAvailable = false
    @State private var showsProgressOverlay = false
    @State private var showsCheatMenu = false
    @State private var overlayPhase: PatchProgressPhase = .downloading
    @State private var overlayTargetName = ""
    @State private var ringSpin = false
    @State private var glowPulse = false
    @State private var bannerGlow = false
    @State private var downloadProgress: Double = 0

    var body: some View {
        ZStack {
            ScrollView {
                VStack(spacing: 16) {
                    heroHeaderCard
                    if updateAvailable {
                        updateBanner
                    }
                    targetsCard
                    actionsSection
                    infoCard
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
            }
            .background(AppPageBackground())
            .navigationTitle(language.string("ph.title"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        showsCheatMenu = true
                    } label: {
                        Image(systemName: "slider.horizontal.3")
                            .foregroundStyle(Color(red: 0.96, green: 0.80, blue: 0.24))
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        ForEach(AppLanguage.allCases) { lang in
                            Button {
                                appState.languageCode = lang.rawValue
                            } label: {
                                HStack {
                                    Text(lang.displayName)
                                    if appState.language == lang {
                                        Image(systemName: "checkmark")
                                    }
                                }
                            }
                        }
                    } label: {
                        Image(systemName: "globe")
                            .foregroundStyle(.white)
                    }
                }
            }

            if showsProgressOverlay {
                progressOverlay
            }
        }
        .task {
            restoreSelection()
            await checkForUpdate()
        }
        .onChange(of: scenePhase) { phase in
            if phase == .active {
                Task { await checkForUpdate() }
            }
        }
        .alert(language.string("ph.no_selection_title"), isPresented: $showsNoSelectionAlert) {
            Button(language.string("ph.done"), role: .cancel) {}
        } message: {
            Text(language.string("ph.no_selection_message"))
        }
        .sheet(isPresented: $showsResult) {
            resultSheet
        }
        .fullScreenCover(isPresented: $showsCheatMenu) {
            MeoCheatMenuView()
        }
    }

    private var heroHeaderCard: some View {
        AppCard(highlightColor: statusPillKind.color) {
            HStack(spacing: 14) {
                AppLogo(size: 50)
                VStack(alignment: .leading, spacing: 4) {
                    Text(language.string("ph.title"))
                        .font(.headline.weight(.bold))
                        .foregroundStyle(.white)
                    Text(language.string("ph.device_ios", ExploitSupportPolicy.currentOSVersionString()))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                AppStatusPill(text: statusLabel, kind: statusPillKind)
            }
        }
    }

    private var updateBanner: some View {
        AppCard(highlightColor: AppTheme.accent) {
            HStack(spacing: 12) {
                Image(systemName: "arrow.down.to.line.circle.fill")
                    .font(.title2)
                    .foregroundStyle(AppTheme.accent)
                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 6) {
                        Text(language.string("ph.update_title"))
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.white)
                        AppStatusPill(text: language.string("ph.update_badge"), kind: .info)
                    }
                    Text(language.string("ph.update_message"))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Button(language.string("ph.update_button")) {
                    Task { await runPatch(unpatch: false) }
                }
                .font(.caption.weight(.semibold))
                .buttonStyle(.borderedProminent)
            }
        }
    }

    private var targetsCard: some View {
        AppCard {
            VStack(spacing: 12) {
                AppSectionHeader(
                    language.string("ph.targets"),
                    subtitle: language.string("ph.selected_count", selectedBundleIDs.count, PatchHackService.targets.count)
                ) {
                    Button(selectedBundleIDs.count == PatchHackService.targets.count ? language.string("ph.deselect_all") : language.string("ph.select_all")) {
                        if selectedBundleIDs.count == PatchHackService.targets.count {
                            selectedBundleIDs.removeAll()
                        } else {
                            selectedBundleIDs = Set(PatchHackService.targets.map(\.bundleID))
                        }
                        persistSelection()
                    }
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(AppTheme.accent)
                }

                ForEach(PatchHackService.targets) { target in
                    targetRow(target)
                }
            }
        }
    }

    private func targetRow(_ target: PatchHackTarget) -> some View {
        let isSelected = selectedBundleIDs.contains(target.bundleID)
        return Button {
            if isSelected {
                selectedBundleIDs.remove(target.bundleID)
            } else {
                selectedBundleIDs.insert(target.bundleID)
            }
            persistSelection()
        } label: {
            HStack(spacing: 12) {
                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .font(.title3)
                    .foregroundStyle(isSelected ? AppTheme.accent : .secondary)
                VStack(alignment: .leading, spacing: 2) {
                    Text(target.displayName)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.white)
                    Text(target.bundleID)
                        .font(.caption2.monospaced())
                        .foregroundStyle(.secondary)
                }
                Spacer()
            }
            .padding(12)
            .background(Color.white.opacity(isSelected ? 0.10 : 0.04), in: RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
    }

    private var actionsSection: some View {
        HStack(spacing: 12) {
            Button(language.string("ph.patch", selectedBundleIDs.count)) {
                Task { await runPatch(unpatch: false) }
            }
            .buttonStyle(AppButtonStyle(kind: .primary))
            .disabled(isWorking)

            Button(language.string("ph.unpatch", selectedBundleIDs.count)) {
                Task { await runPatch(unpatch: true) }
            }
            .buttonStyle(AppButtonStyle(kind: .destructive))
            .disabled(isWorking)
        }
    }

    private var infoCard: some View {
        AppCard {
            VStack(alignment: .leading, spacing: 8) {
                AppSectionHeader(language.string("ph.info_title"))
                Label(language.string("ph.info_select"), systemImage: "hand.tap")
                    .font(.caption).foregroundStyle(.secondary)
                Label(language.string("ph.info_actions"), systemImage: "arrow.triangle.2.circlepath")
                    .font(.caption).foregroundStyle(.secondary)
                Label(language.string("ph.info_installed"), systemImage: "checkmark.shield")
                    .font(.caption).foregroundStyle(.secondary)
            }
        }
    }

    private var progressOverlay: some View {
        ZStack {
            Color.black.opacity(0.72)
                .ignoresSafeArea()
            AppCard(highlightColor: AppTheme.accent.opacity(glowPulse ? 0.85 : 0.35), padding: 26) {
                VStack(spacing: 18) {
                    ZStack {
                        Circle()
                            .stroke(AppTheme.accent.opacity(0.18), lineWidth: 5)
                            .frame(width: 82, height: 82)
                            .shadow(color: AppTheme.accent.opacity(glowPulse ? 0.65 : 0.2), radius: glowPulse ? 16 : 6)

                        if overlayPhase == .downloading {
                            Circle()
                                .trim(from: 0, to: max(0.06, downloadProgress))
                                .stroke(
                                    AngularGradient(colors: [AppTheme.accent, AppTheme.accentSecondary], center: .center),
                                    style: StrokeStyle(lineWidth: 5, lineCap: .round)
                                )
                                .frame(width: 82, height: 82)
                                .rotationEffect(.degrees(-90))
                        } else {
                            Circle()
                                .trim(from: 0.1, to: 0.78)
                                .stroke(
                                    AngularGradient(colors: [AppTheme.accent, AppTheme.accentSecondary, .clear], center: .center),
                                    style: StrokeStyle(lineWidth: 5, lineCap: .round)
                                )
                                .frame(width: 82, height: 82)
                                .rotationEffect(.degrees(ringSpin ? 360 : 0))
                        }

                        Image(systemName: phaseIcon)
                            .font(.title2.weight(.semibold))
                            .foregroundStyle(.white)
                    }

                    VStack(spacing: 6) {
                        Text(phaseTitle)
                            .font(.headline.weight(.semibold))
                            .foregroundStyle(.white)
                        if overlayPhase == .downloading {
                            Text("\(Int(downloadProgress * 100))%")
                                .font(.caption.monospacedDigit().weight(.medium))
                                .foregroundStyle(AppTheme.accent)
                        }
                        if !overlayTargetName.isEmpty {
                            Text(overlayTargetName)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .lineLimit(1)
                        }
                    }
                }
                .frame(width: 240)
            }
            .onAppear {
                ringSpin = false
                glowPulse = false
                withAnimation(.linear(duration: 1.05).repeatForever(autoreverses: false)) {
                    ringSpin = true
                }
                withAnimation(.easeInOut(duration: 1.2).repeatForever(autoreverses: true)) {
                    glowPulse = true
                }
            }
        }
    }

    private var phaseIcon: String {
        switch overlayPhase {
        case .downloading: return "arrow.down.circle.fill"
        case .installing: return "shippingbox.fill"
        case .launching: return "play.circle.fill"
        }
    }

    private var resultSheet: some View {
        let okCount = results.filter(\.isSuccess).count
        let failCount = results.count - okCount
        return NavigationStack {
            List {
                Section {
                    Text(language.string("ph.result_summary", okCount, failCount))
                        .font(.subheadline.weight(.semibold))
                    if isUnpatchResult {
                        Text(language.string("ph.unpatch_note"))
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }
                Section {
                    ForEach(results) { item in
                        HStack(spacing: 12) {
                            Image(systemName: item.isSuccess ? "checkmark.circle.fill" : "xmark.circle.fill")
                                .foregroundStyle(item.isSuccess ? .green : .red)
                            VStack(alignment: .leading, spacing: 3) {
                                Text(item.target.displayName).font(.headline)
                                Text(item.detailMessage).font(.caption).foregroundStyle(.secondary)
                            }
                            Spacer()
                            if item.isSuccess && !isUnpatchResult {
                                Button(language.string("ph.open_game")) {
                                    _ = ContainerStore.openApp(item.target.bundleID)
                                }
                                .buttonStyle(.borderedProminent)
                                .controlSize(.small)
                            }
                        }
                    }
                }
            }
            .navigationTitle(language.string(resultTitleKey))
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        showsCheatMenu = true
                    } label: {
                        Image(systemName: "slider.horizontal.3")
                            .foregroundStyle(Color(red: 0.96, green: 0.80, blue: 0.24))
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button(language.string("ph.done")) { showsResult = false }
                }
            }
        }
    }

    private var statusPillKind: AppStatusPill.Kind {
        switch appState.exploitStatus {
        case .notStarted: return appState.isKernelExploitRunning ? .info : .neutral
        case .unsupported: return .warning
        case .failed: return .danger
        case .success: return .success
        }
    }

    private var statusLabel: String {
        switch appState.exploitStatus {
        case .notStarted: return appState.isKernelExploitRunning ? language.string("ph.status_preparing") : language.string("ph.status_idle")
        case .unsupported: return language.string("ph.status_unsupported")
        case .failed: return language.string("ph.status_failed")
        case .success: return language.string("ph.status_ready")
        }
    }

    private var phaseTitle: String {
        switch overlayPhase {
        case .downloading: return language.string("ph.progress_downloading")
        case .installing: return language.string("ph.progress_installing")
        case .launching: return language.string("ph.progress_launching")
        }
    }

    private func restoreSelection() {
        let validIDs = Set(PatchHackService.targets.map(\.bundleID))
        let parsed = Set(storedSelection.split(separator: ",").map(String.init)).intersection(validIDs)
        selectedBundleIDs = parsed.isEmpty ? [PatchHackService.targets[0].bundleID] : parsed
    }

    private func persistSelection() {
        storedSelection = selectedBundleIDs.sorted().joined(separator: ",")
    }

    private func checkForUpdate() async {
        if let info = await PatchHackService.fetchRemoteInfo(),
           !info.fingerprint.isEmpty,
           info.fingerprint != appliedPakFingerprint {
            updateAvailable = true
            notifiedPakFingerprint = info.fingerprint
        }
    }

    private func runPatch(unpatch: Bool) async {
        let chosen = PatchHackService.targets.filter { selectedBundleIDs.contains($0.bundleID) }
        guard !chosen.isEmpty else {
            showsNoSelectionAlert = true
            return
        }

        isWorking = true
        showsProgressOverlay = !unpatch
        overlayTargetName = chosen.count == 1 ? chosen[0].displayName : language.string("ph.progress_multi", chosen.count)
        defer {
            isWorking = false
            showsProgressOverlay = false
        }

        if unpatch {
            let map = await PatchHackService.unpatch(from: chosen)
            results = chosen.compactMap { map[$0.bundleID] }
            resultTitleKey = "ph.result_title_unpatch"
            isUnpatchResult = true
            showsResult = true
        } else {
            let outcome = await PatchHackService.apply(
                to: chosen,
                onPhase: { phase in Task { @MainActor in overlayPhase = phase } },
                onProgress: { p in Task { @MainActor in downloadProgress = p } },
                onStep: { msg in Task { @MainActor in overlayTargetName = msg } }
            )
            results = outcome.results
            if !outcome.fingerprint.isEmpty {
                appliedPakFingerprint = outcome.fingerprint
                updateAvailable = false
            }
            resultTitleKey = "ph.result_title"
            isUnpatchResult = false
            showsResult = true
        }
    }
}
