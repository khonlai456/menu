import SwiftUI

enum MeoCheatTab: String, CaseIterable, Identifiable {
    case main = "Chính"
    case esp = "ESP"
    case aim = "Aim"
    case skin = "Đổi Đồ"
    case report = "Check Tố"

    var id: String { rawValue }
}

final class MeoCheatConfig: ObservableObject {
    @Published var espEnabled = true
    @Published var checkEloCancel = false
    @Published var unlockSkinVIP = false
    @Published var aimPredict = false
    @Published var autoExecutePunish = false
    @Published var checkProfile = false
    @Published var cameraScale: Double = 2.2

    // ESP sub-options
    @Published var espBox = true
    @Published var espLine = true
    @Published var espHealth = true
    @Published var espCooldown = true
    @Published var espMinimap = true

    // Aim sub-options
    @Published var aimFovRadius: Double = 120
    @Published var aimSmooth: Double = 0.65
    @Published var aimTargetLowestHP = true

    var cameraLabel: String {
        let formatted = String(format: "%.1fx", cameraScale)
        if cameraScale >= 2.5 { return "\(formatted) Siêu Xa" }
        if cameraScale >= 2.0 { return "\(formatted) Rất Xa" }
        if cameraScale >= 1.5 { return "\(formatted) Xa" }
        return "\(formatted) Mặc Định"
    }
}

struct MeoCheatMenuView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var config = MeoCheatConfig()
    @State private var activeTab: MeoCheatTab = .main
    @State private var isCollapsed = false

    private let gold = Color(red: 0.96, green: 0.80, blue: 0.24)
    private let panelBg = Color(red: 0.09, green: 0.10, blue: 0.12).opacity(0.95)
    private let cardBg = Color(red: 0.14, green: 0.15, blue: 0.18)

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
                    Button {
                        if tag == "S" { isCollapsed = false }
                    } label: {
                        Text(tag)
                            .font(.caption.bold())
                            .foregroundStyle(tag == "S" ? .black : .white)
                            .frame(width: 34, height: 34)
                            .background(tag == "S" ? gold : cardBg, in: Circle())
                            .overlay(Circle().strokeBorder(gold.opacity(0.55), lineWidth: 1))
                    }
                }
            }
            .padding(.top, 20)
            Spacer()
        }
    }

    private var mainPanel: some View {
        VStack(spacing: 14) {
            headerBar
            tabContent
            cameraSliderCard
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
                featureCard(icon: "circle.inset.filled", title: "ESP", subtitle: "Bật/tắt tổng • Chỉnh chi tiết ở", isOn: $config.espEnabled)
                featureCard(icon: "eye.circle", title: "CHECK ELO - HUỶ", subtitle: "Xem ELO hai đội và huỷ ở màn", isOn: $config.checkEloCancel)
                featureCard(icon: "sparkles", title: "UNLOCK SKIN VIP", subtitle: "Mở khoá full skin, hiệu ứng hạ", isOn: $config.unlockSkinVIP)
                featureCard(icon: "scope", title: "AIM ĐOÁN HƯỚNG", subtitle: "Đón hướng bậc 2 (25 tướng)", isOn: $config.aimPredict)
                featureCard(icon: "bolt.shield", title: "BỌC PHÁ & TRỪNG", subtitle: "Bộc Phá & Trừng Trị tự động", isOn: $config.autoExecutePunish)
                featureCard(icon: "person.text.rectangle", title: "CHECK PROFILE", subtitle: "Xem hồ sơ 2 đội lúc chọn", isOn: $config.checkProfile)
            }
        case .esp:
            VStack(spacing: 8) {
                featureCard(icon: "square.dashed", title: "ESP KHUNG", subtitle: "Hiển thị khung định vị địch", isOn: $config.espBox)
                featureCard(icon: "line.diagonal", title: "ESP TIA", subtitle: "Kẻ tia nối tới tướng địch", isOn: $config.espLine)
                featureCard(icon: "heart.fill", title: "ESP MÁU & NĂNG LƯỢNG", subtitle: "Thanh HP/MP chính xác", isOn: $config.espHealth)
                featureCard(icon: "timer", title: "ESP HỒI CHIÊU", subtitle: "Hiện thời gian hồi chiêu cuối & phép", isOn: $config.espCooldown)
                featureCard(icon: "map", title: "ESP MINIMAP", subtitle: "Hiện vị trí địch trên bản đồ nhỏ", isOn: $config.espMinimap)
            }
        case .aim:
            VStack(spacing: 10) {
                featureCard(icon: "scope", title: "AIM ĐOÁN HƯỚNG", subtitle: "Dự đoán quỹ đạo di chuyển", isOn: $config.aimPredict)
                featureCard(icon: "target", title: "ƯU TIÊN MÁU THẤP", subtitle: "Khoá mục tiêu ít máu nhất", isOn: $config.aimTargetLowestHP)
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text("BÁN KÍNH AIM").font(.caption.bold()).foregroundStyle(.white)
                        Spacer()
                        Text("\(Int(config.aimFovRadius)) px").font(.caption.bold()).foregroundStyle(gold)
                    }
                    Slider(value: $config.aimFovRadius, in: 40...260, step: 5).tint(gold)
                }
                .padding(12)
                .background(cardBg, in: RoundedRectangle(cornerRadius: 12))
            }
        case .skin:
            VStack(spacing: 10) {
                featureCard(icon: "sparkles", title: "UNLOCK SKIN VIP", subtitle: "Kích hoạt skin SS/SSS & hiệu ứng hạ", isOn: $config.unlockSkinVIP)
                Text("Áp dụng gói Thanos/HeroSkin_1..4.bytes khi vào trận.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 4)
            }
        case .report:
            VStack(spacing: 10) {
                featureCard(icon: "eye.circle", title: "CHECK ELO - HUỶ", subtitle: "Kiểm tra Elo & lịch sử tố cáo", isOn: $config.checkEloCancel)
                featureCard(icon: "person.text.rectangle", title: "CHECK PROFILE", subtitle: "Xem thông tin 2 đội lúc ban/pick", isOn: $config.checkProfile)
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
                Button { config.cameraScale = max(1.0, (config.cameraScale - 0.1)) } label: {
                    Image(systemName: "minus").font(.caption.bold()).foregroundStyle(.white)
                        .frame(width: 24, height: 24).background(Color.white.opacity(0.08), in: Circle())
                }
                Slider(value: $config.cameraScale, in: 1.0...3.0, step: 0.1)
                    .tint(gold)
                Button { config.cameraScale = min(3.0, (config.cameraScale + 0.1)) } label: {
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
