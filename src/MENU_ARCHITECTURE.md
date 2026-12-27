# Kiến trúc mã nguồn & Hướng dẫn chỉnh sửa (RE + Source Map)

## 1. Phân tách nguồn gốc thành phần trong IPA gốc (`mèo_2.0_1797733321.ipa`)

| Thành phần | Nguồn gốc từ IPA | Trạng thái trong `src/` |
|---|---|---|
| `DeltaForceTool` (SwiftUI/UIKit) | Binary chính `DeltaForceTool` | Đã dựng lại hoàn chỉnh (`App/`, `Views/`, `Services/`, `Bridges/`) |
| `b4a9e27c-a51d-4b13-8c61-d9e3a0f7c244.bin` | Gói `3105AG01` -> `3105PATCH\0` | Đã giải mã 2 lớp, verify 5/5 SHA-256 (`MetalGear.pkg.bytes` + `HeroSkin_1..4.bytes`) |
| `LWSAuth.dylib` | Dylib overlay & server selector | Đã dựng lại & bỏ bước kiểm tra key (`LWSAuthEnsureVerified() == YES`) |
| `key.dylib` (`PPAPIKey`) | Commercial key gate + BoringSSL | Đã loại bỏ khỏi `project.yml` |
| Menu `MÈO CHEAT • v6` | `LuaGameFramework_lua.bytes` (`22 4A 00 EF`, Zstd-dict TiMi) | File Lua gốc nén bằng Zstd-dict nằm trong binary game Liên Quân (`com.garena.game.kgvn`); đã dựng lại bản SwiftUI hoàn chỉnh có lưu cấu hình JSON và kéo thả pill nổi |

## 2. Cấu trúc Menu & Logic để tùy biến (`MeoCheatMenuView`)

- **Lưu cấu hình (`Documents/meo_cheat_config.json`)**: `DeltaForceTool/Services/MeoCheatConfig.swift`
  - Chỉnh giá trị mặc định trong `MeoCheatSettings` (`espEnabled`, `cameraScale`, `aimFovRadius`, `aimSmooth`, `pillOffsetX/Y`).
- **Xử lý logic chức năng**: `DeltaForceTool/Services/MeoCheatFeatureLogic.swift`
  - `handleQuickPill(_:)`: Gán hành vi cho 5 nút tròn `[S] [TT] [BD] [AIM] [EDR]`.
  - `applySkinAndPatchPack()` / `restoreOriginalFiles()`: Gọi `PatchHackService.apply` / `unpatch` cho `com.garena.game.kgvn`.
  - `adjustCameraScale(by:)`: Giới hạn góc nhìn `1.0x ... 3.0x`.
- **Giao diện Menu**: `DeltaForceTool/Views/MeoCheatMenuView.swift`
  - `headerBar`: Tiêu đề, link, 5 tab `MeoCheatTab` (`Chính`, `ESP`, `Aim`, `Đổi Đồ`, `Check Tố`).
  - `collapsedBar`: Thanh 5 nút tròn có `DragGesture` kéo thả tự do.
  - `featureCard(...)`: Card toggle có thể thêm/bớt hoặc đổi text trực tiếp.

## 3. Lớp giải mã & Ghi container

- **Giải mã `.bin`**: `PatchHackService.swift` (`outerMagic = "3105AG01"`, `outerAAD = "3105.embedded.patch.v1"`) -> `PatchPackageCodec.swift` (`magic = "3105PATCH\0"`, `schemaVersion = 2`, AAD `3105PATCH/v2/payload/<UUID>`).
- **Truy cập container**: `MCMBridge.m` (`libsystem_containermanager.dylib` + `xpc_array_create` + `container_object_copy`) và `ContainerStore.swift`.
