import SwiftUI

struct MeoCheatMenuView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var config: MeoCheatConfig
    @StateObject private var logic: MeoCheatFeatureLogic
    @State private var activeTab: MeoCheatTab = .main
    @State private var isCollapsed = false
    @GestureState private var dragDelta: CGSize = .zero

    private let gold = Color(red: 0.96, green: 0.80, blue: 0.24)
    private let panelBg = Color(red: 0.09, green: 0.10, blue: 0.12).opacity(0.95)
    private let cardBg = Color(red: 0.14, green: 0.15, blue: 0.18)

    init() {
        let cfg = MeoCheatConfig()
        _config = StateObject(wrappedValue: cfg)
        _logic = StateObject(wrappedValue: MeoCheatFeatureLogic(config: cfg))
    }

    var body: some View {
        ZStack {
            Color.black.opacity(0.72).ignoresSafeArea()

            if isCollapsed {
                collapsedBar
            } else {
                mainPanel
            }
        }
    }

    private var collapsedBar: some View {
        VStack {
            HStack(spacing: 8) {
                ForEach(["S", "TT", "BD", "AIM", "EDR"], id: \.self) { tag in
                    let active = isQuickPillActive(tag)
                    Button {
                        logic.handleQuickPill(tag) { isCollapsed = false }
                    } label: {
                        Text(tag)
                            .font(.caption.bold())
                            .foregroundStyle(active ? .black : .white)
                            .frame(width: 36, height: 36)
                            .background(active ? gold : cardBg, in: Circle())
                            .overlay(Circle().strokeBorder(gold.opacity(0.65), lineWidth: 1))
                    }
                }
            }
            .padding(6)
            .background(panelBg, in: Capsule())
            .offset(
                x: config.settings.pillOffsetX + dragDelta.width,
                y: config.settings.pillOffsetY + dragDelta.height
            )
            .gesture(
                DragGesture()
                    .updating($dragDelta) { value, state, _ in
                        state = value.translation
                    }
                    .onEnded { value in
                        config.settings.pillOffsetX += value.translation.width
                        config.settings.pillOffsetY += value.translation.height
                    }
            )
            .padding(.top, 20)
            Spacer()
        }
    }

    private func isQuickPillActive(_ tag: String) -> Bool {
        switch tag {
        case "S": return true
        case "TT", "BD": return config.settings.autoExecutePunish
        case "AIM": return config.settings.aimPredict
        case "EDR": return config.settings.espEnabled
        default: return false
        }
    }

    private var mainPanel: some View {
        VStack(spacing: 14) {
            headerBar
            tabContent
            cameraSliderCard
            if let status = logic.statusMessage {
                Text(status)
                    .font(.caption2)
                    .foregroundStyle(gold)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            footerBar
        }
        .padding(16)
        .background(panelBg, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .strokeBorder(gold.opacity(0.45), lineWidth: 1.2)
        )
        .padding(.horizontal, 14)
    }

    private var headerBar: some View {
        HStack(spacing: 10) {
            ZStack {
                Circle()
                    .fill(cardBg)
                    .frame(width: 36, height: 36)
                    .overlay(Circle().strokeBorder(gold.opacity(0.6), lineWidth: 1))
                Image(systemName: "diamond.fill")
                    .font(.caption)
                    .foregroundStyle(gold)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text("MÈO CHEAT • v6")
                    .font(.subheadline.bold())
                    .foregroundStyle(.white)
                Text("https://t.me/lwsa2006 • LifeTime")
                    .font(.caption2)
                    .foregroundStyle(gold.opacity(0.85))
            }

            Spacer()

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 6) {
                    ForEach(MeoCheatTab.allCases) { tab in
                        Button {
                            activeTab = tab
                        } label: {
                            Text(tab.rawValue)
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(activeTab == tab ? .black : .white.opacity(0.8))
                                .padding(.horizontal, 11)
                                .padding(.vertical, 6)
                                .background(activeTab == tab ? gold : Color.clear, in: Capsule())
                        }
                    }
                }
            }

            Button {
                dismiss()
            } label: {
                Image(systemName: "xmark")
                    .font(.caption.bold())
                    .foregroundStyle(.white.opacity(0.8))
                    .frame(width: 28, height: 28)
                    .background(cardBg, in: Circle())
            }
        }
    }

    @ViewBuilder
    private var tabContent: some View {
        switch activeTab {
        case .main:
            LazyVGrid(columns: [GridItem(.flexible(), spacing: 10), GridItem(.flexible(), spacing: 10)], spacing: 10) {
                featureCard(icon: "circle.inset.filled", title: "ESP", subtitle: "Bật/tắt tổng • Chỉnh chi tiết ở", isOn: $config.settings.espEnabled)
                featureCard(icon: "eye.circle", title: "CHECK ELO - HUỶ", subtitle: "Xem ELO hai đội và huỷ ở màn", isOn: $config.settings.checkEloCancel)
                featureCard(icon: "sparkles", title: "UNLOCK SKIN VIP", subtitle: "Mở khoá full skin, hiệu ứng hạ", isOn: $config.settings.unlockSkinVIP)
                featureCard(icon: "scope", title: "AIM ĐOÁN HƯỚNG", subtitle: "Đón hướng bậc 2 (\(config.settings.aimHeroCount) tướng)", isOn: $config.settings.aimPredict)
                featureCard(icon: "bolt.shield", title: "BỌC PHÁ & TRỪNG", subtitle: "Bộc Phá & Trừng Trị tự động", isOn: $config.settings.autoExecutePunish)
                featureCard(icon: "person.text.rectangle", title: "CHECK PROFILE", subtitle: "Xem hồ sơ 2 đội lúc chọn", isOn: $config.settings.checkProfile)
            }
        case .esp:
            VStack(spacing: 8) {
                featureCard(icon: "square.dashed", title: "ESP KHUNG", subtitle: "Hiển thị khung định vị địch", isOn: $config.settings.espBox)
                featureCard(icon: "line.diagonal", title: "ESP TIA", subtitle: "Kẻ tia nối tới tướng địch", isOn: $config.settings.espLine)
                featureCard(icon: "heart.fill", title: "ESP MÁU & NĂNG LƯỢNG", subtitle: "Thanh HP/MP chính xác", isOn: $config.settings.espHealth)
                featureCard(icon: "timer", title: "ESP HỒI CHIÊU", subtitle: "Hiện thời gian hồi chiêu cuối & phép", isOn: $config.settings.espCooldown)
                featureCard(icon: "map", title: "ESP MINIMAP", subtitle: "Hiện vị trí địch trên bản đồ nhỏ", isOn: $config.settings.espMinimap)
            }
        case .aim:
            VStack(spacing: 10) {
                featureCard(icon: "scope", title: "AIM ĐOÁN HƯỚNG", subtitle: "Dự đoán quỹ đạo di chuyển", isOn: $config.settings.aimPredict)
                featureCard(icon: "target", title: "ƯU TIÊN MÁU THẤP", subtitle: "Khoá mục tiêu ít máu nhất", isOn: $config.settings.aimTargetLowestHP)
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text("BÁN KÍNH AIM").font(.caption.bold()).foregroundStyle(.white)
                        Spacer()
                        Text("\(Int(config.settings.aimFovRadius)) px").font(.caption.bold()).foregroundStyle(gold)
                    }
                    Slider(value: $config.settings.aimFovRadius, in: 40...260, step: 5).tint(gold)
                    HStack {
                        Text("ĐỘ MƯỢT AIM").font(.caption.bold()).foregroundStyle(.white)
                        Spacer()
                        Text(String(format: "%.2f", config.settings.aimSmooth)).font(.caption.bold()).foregroundStyle(gold)
                    }
                    Slider(value: $config.settings.aimSmooth, in: 0.1...1.0, step: 0.05).tint(gold)
                }
                .padding(12)
                .background(cardBg, in: RoundedRectangle(cornerRadius: 12))
            }
        case .skin:
            VStack(spacing: 10) {
                featureCard(icon: "sparkles", title: "UNLOCK SKIN VIP", subtitle: "Kích hoạt skin SS/SSS & hiệu ứng hạ", isOn: $config.settings.unlockSkinVIP)
                HStack(spacing: 10) {
                    Button(logic.isApplyingPatch ? "Đang cài..." : "Cài Gói Skin & Lua") {
                        Task { await logic.applySkinAndPatchPack() }
                    }
                    .buttonStyle(AppButtonStyle(kind: .primary))
                    .disabled(logic.isApplyingPatch)

                    Button("Gỡ Gói") {
                        Task { await logic.restoreOriginalFiles() }
                    }
                    .buttonStyle(AppButtonStyle(kind: .destructive))
                    .disabled(logic.isApplyingPatch)
                }
            }
        case .report:
            VStack(spacing: 10) {
                featureCard(icon: "eye.circle", title: "CHECK ELO - HUỶ", subtitle: "Kiểm tra Elo & lịch sử tố cáo", isOn: $config.settings.checkEloCancel)
                featureCard(icon: "person.text.rectangle", title: "CHECK PROFILE", subtitle: "Xem thông tin 2 đội lúc ban/pick", isOn: $config.settings.checkProfile)
                Button("Mở CheckTo Overlay") {
                    logic.attachLWSCheckToOverlay()
                }
                .buttonStyle(AppButtonStyle(kind: .secondary))
            }
        }
    }

    private func featureCard(icon: String, title: String, subtitle: String, isOn: Binding<Bool>) -> some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(isOn.wrappedValue ? gold : .secondary)
                .frame(width: 30, height: 30)
                .background(Color.white.opacity(0.05), in: Circle())

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.caption.bold())
                    .foregroundStyle(.white)
                    .lineLimit(1)
                Text(subtitle)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }

            Spacer(minLength: 4)

            VStack(spacing: 2) {
                Text(isOn.wrappedValue ? "ON" : "OFF")
                    .font(.system(size: 9, weight: .bold))
                    .foregroundStyle(isOn.wrappedValue ? gold : .secondary)
                Toggle("", isOn: isOn)
                    .labelsHidden()
                    .tint(gold)
                    .scaleEffect(0.8)
            }
        }
        .padding(10)
        .background(cardBg, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .strokeBorder(isOn.wrappedValue ? gold.opacity(0.45) : Color.white.opacity(0.08), lineWidth: 1)
        )
    }

    private var cameraSliderCard: some View {
        VStack(spacing: 8) {
            HStack {
                Text("GÓC NHÌN CAMERA (1.0x — 3.0x)")
                    .font(.caption.bold())
                    .foregroundStyle(.white)
                Spacer()
                Text(config.cameraLabel)
                    .font(.caption2.bold())
                    .foregroundStyle(gold)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(gold.opacity(0.15), in: Capsule())
            }

            HStack(spacing: 10) {
                Button { logic.adjustCameraScale(by: -0.1) } label: {
                    Image(systemName: "minus").font(.caption.bold()).foregroundStyle(.white)
                        .frame(width: 24, height: 24).background(Color.white.opacity(0.08), in: Circle())
                }
                Slider(value: $config.settings.cameraScale, in: 1.0...3.0, step: 0.1)
                    .tint(gold)
                Button { logic.adjustCameraScale(by: 0.1) } label: {
                    Image(systemName: "plus").font(.caption.bold()).foregroundStyle(.white)
                        .frame(width: 24, height: 24).background(Color.white.opacity(0.08), in: Circle())
                }
            }

            HStack {
                ForEach(["1.0x", "1.5x", "2.0x", "2.5x", "3.0x"], id: \.self) { mark in
                    Text(mark).font(.system(size: 10)).foregroundStyle(.secondary)
                    if mark != "3.0x" { Spacer() }
                }
            }
            .padding(.horizontal, 34)
        }
        .padding(12)
        .background(cardBg, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
    }

    private var footerBar: some View {
        HStack {
            Text("• Kéo nút tròn [S] [TT] [BD] [AIM] [EDR] đến vị trí bất kỳ trên màn hình")
                .font(.system(size: 10))
                .foregroundStyle(.secondary)
                .lineLimit(1)
            Spacer()
            Button("Reset") {
                config.resetToDefaults()
            }
            .font(.caption2)
            .foregroundStyle(.secondary)
            Button {
                isCollapsed = true
            } label: {
                Text("Thu gọn Menu ▲")
                    .font(.caption2.bold())
                    .foregroundStyle(gold)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(gold.opacity(0.14), in: Capsule())
            }
        }
    }
}
