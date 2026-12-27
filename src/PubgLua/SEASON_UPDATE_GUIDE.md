# Hướng Dẫn Cập Nhật Mùa Mới PUBG Mobile VN (Từ IPA Gốc)

Tài liệu đối chiếu từ IPA gốc `hvpmj1d.ipa` (`4.7.0`, build `21730`, `CFBundleIdentifier: vn.vng.pubgmobile.1`, executable `ShadowTrackerExtra`).

---

## 1. Cấu trúc quan trọng bên trong IPA gốc (`Payload/ShadowTrackerExtra.app/`)

| Thành phần | Đường dẫn trong IPA | Kích thước (bản 4.7.0) | Vai trò khi cập nhật mùa |
|---|---|---|---|
| **Info.plist** | `Payload/ShadowTrackerExtra.app/Info.plist` | — | Kiểm tra `CFBundleIdentifier` (`vn.vng.pubgmobile` hoặc bản clone `.1`), `CFBundleShortVersionString` (`4.7.0`), `CFBundleVersion` (`21730`). |
| **Main Binary (UE4)** | `Payload/ShadowTrackerExtra.app/ShadowTrackerExtra` | `183,248,288` bytes | Chứa toàn bộ class UE4, `Puffer`, `GameLua`, `HiggsBoson` (`SecurityPak.cpp`, `GlueHiaCamo.cpp`, `TableGuard.cpp`). |
| **Anti-Cheat SDK** | `Payload/ShadowTrackerExtra.app/Frameworks/anogs.framework/anogs` | `2,835,680` bytes | Tầng C++ (`TssSDKLifecycle`, `TssInfoReceiver`, kiểm tra tính toàn vẹn). |
| **Crash / Telemetry** | `Payload/ShadowTrackerExtra.app/Frameworks/CrashSight.framework/CrashSight` | `1,974,288` bytes | Gửi log crash/exception. |
| **Pak gốc của game** | `Payload/ShadowTrackerExtra.app/cookeddata/shadowtrackerextra/content/paks/*.pak` | `mini_obb.pak` (`932 MB`), `mini_obb6..8.pak`, `mini_obbzsdic_obb.pak` (`140 MB`), `res_tempmini_obb.pak` (`62 KB`) | Dùng để đối chiếu header/footer `.pak` (footer kết thúc bằng magic `d4b47ad1a6` của mùa `4.7.0`) và Zstd dictionary (`mini_obbzsdic_obb.pak`) khi dump Lua/asset. |

---

## 2. Quy trình 5 bước tìm nhanh khi sang mùa mới

### Bước 1: Kiểm tra phiên bản & Bundle ID trong `Info.plist`
Giải nén hoặc đọc `Payload/ShadowTrackerExtra.app/Info.plist` để lấy:
- `CFBundleIdentifier`: phải khớp với target trong `PatchHackService.swift` (`vn.vng.pubgmobile`). Nếu cài bản clone/mod thì kiểm tra đuôi (ví dụ `vn.vng.pubgmobile.1`).
- `CFBundleShortVersionString` + `CFBundleVersion`: lấy số build mới (ví dụ `21730` / `21826`) để cập nhật tên file `.pak` mồi nếu game đổi theo version.

### Bước 2: Tìm đường dẫn `.pak` mồi & nơi nạp Lua
Trong game UE4, các file hotfix/puffer được lưu tại sandbox `Documents/ShadowTrackerExtra/Saved/Paks/`:
1. **File `.pak` mồi**: `Documents/ShadowTrackerExtra/Saved/Paks/res_pufferpatch_<tag>_<ver>.pak` (hiện tại là `res_pufferpatch_iospakXBpw82_5.0.0.21826.pak`, footer `...06046e500e000000...4db80aeefb1f...d4b47ad1a6`).
   - Khi sang mùa mới, nếu bản cũ bị báo *"chỉnh sửa dữ liệu"* dù đã đổi script Lua (`1.lua`), tức là **file `.pak` mồi đã bị quét chữ ký/hash** -> cần thay `.pak` mồi mới sạch tương thích footer của mùa mới.
2. **File Lua được nạp**: `Documents/ShadowTrackerExtra/Saved/Paks/puffer_temp/1.lua`.
3. Cập nhật cả đường dẫn cũ và mới vào `fallbackRelativePaths` trong `src/DeltaForceTool/Services/PatchHackService.swift` để nút **Xóa Inject** dọn sạch.

### Bước 3: Kiểm tra chuỗi trong `ShadowTrackerExtra` (Binary chính)
Dùng Python hoặc `strings` / IDA / Ghidra quét `Payload/ShadowTrackerExtra.app/ShadowTrackerExtra`:
- Quét `GameLua.` để kiểm tra các module Lua C++ còn giữ nguyên tên không:
  - `GameLua/DynamicLuaFeatureComponent.cpp`
  - `GameLua/GameLuaAPI.cpp`
  - `GameLua.Mod.BaseMod.Common.GamePlayTools`
- Quét `HiggsBoson` để kiểm tra các lớp bảo vệ:
  - `HiggsBoson/Private/SecurityPak.cpp` (kiểm tra `.pak` trong `Saved/Paks`)
  - `HiggsBoson/Private/GlueHiaCamo.cpp`
  - `HiggsBoson/Private/TableGuard.cpp`
- Quét `Puffer` để xem cơ chế tải `PUFFER_DownloadBatchODPaks` / `RebuildIOSBGDownloadPath4Puffer` có đổi thư mục lưu từ `Saved/Paks/puffer_temp/` sang tên khác không.

### Bước 4: Dump SDK (`dump.cs`) & kiểm tra script Lua (`1.lua`)
Khi đã có `dump.cs` của bản mới, kiểm tra các điểm sau trong `src/PubgLua/gtr_victory.lua` (hoặc `lundx_nokey.lua`):
1. **Giao diện (Menu sảnh & trong trận)**:
   - `InGameUITools.GetMainControlBaseUI()` -> `CanvasPanel_0` / `CanvasPanel_42` / `RootCanvas`
   - `UIManager.UI_Config` (tìm các key `lobby` / `maincity` / `hall` để gắn menu ở sảnh).
2. **Aim / Bone**:
   - Kiểm tra tên bone trên `Mesh`: `Head`, `head`, `spine_03`, `spine_01`, `pelvis`, `calf_l`.
   - Kiểm tra hàm `PlayerCameraManager:GetCameraLocation()`, `GetCameraRotation()`, `PlayerController:SetControlRotation()`.
3. **Bypass tầng Lua (`OWENStartBypass` / `MWHiggs` / `MWNetBlock`)**:
   - `HiggsBosonComponent`: `ControlMHActive`, `bMHActive`, `ControlMoveInputRecord`.
   - `NetUtil.SendPacket` / `NetUtil.SendPkg`: kiểm tra xem bản mới có thêm tên gói report mới ngoài `MWNetBlock.BLOCK_SEND` không.
   - `LobbySystem.SendEigeninfo`, `ClientHawkEyePatrolSubsystem`, `tlog_report_utils`, `CrashSight`.
   - **Lưu ý quan trọng**: Không giả mạo trả lời `on_on_hades_update_ntf`, `on_on_zeus_update_ntf`, `SendTssSdkAntiDataToLobby` bằng payload rỗng `{0,0,0,0,0}` vì server sẽ kick ngay sau ~3 phút.

### Bước 5: Đóng gói `.bin` và build lại IPA
1. Thay `1.lua` và `.pak` mới cho rule `vn.vng.pubgmobile` trong `src/DeltaForceTool/Resources/b4a9e27c-a51d-4b13-8c61-d9e3a0f7c244.bin` (cập nhật đúng `replacementDigests` SHA-256).
2. Giữ nguyên rule của `com.garena.game.kgvn` (`Documents/Resources/1.64.1/MetalGear.pkg.bytes` và `Thanos/HeroSkin_1..4.bytes` — chỉ đổi số version khi Liên Quân lên bản mới).
3. Commit + push lên `main` để GitHub Actions (`Build iOS IPA`) xuất `DeltaForceTool_unsigned.ipa`.

---

## 3. Lệnh Python nhanh kiểm tra IPA mùa mới

```python
import zipfile, plistlib

with zipfile.ZipFile("IPA_MOI.ipa") as zf:
    info = plistlib.loads(zf.read("Payload/ShadowTrackerExtra.app/Info.plist"))
    print("BundleID:", info.get("CFBundleIdentifier"))
    print("Version:", info.get("CFBundleShortVersionString"), "Build:", info.get("CFBundleVersion"))
    for n in zf.namelist():
        if n.endswith(".pak") or "anogs" in n:
            print(n, zf.getinfo(n).file_size)
```

---

## 4. Danh Sách Anti-Cheat & Điểm Bypass Tìm Thấy Trong `hvpmj1d.ipa`

### A. Tầng UE4 / Lua trong `ShadowTrackerExtra`
| Hệ thống | Symbol / File nguồn tìm thấy | Vai trò & Cách xử lý |
|---|---|---|
| **HiggsBoson** | `HiggsBoson/Private/SecurityPak.cpp`, `GlueHiaCamo.cpp`, `TableGuard.cpp`, `HiggsBosonAttrLimit`, `HiggsBosonComp` | Quét `.pak` trong `Saved/Paks`, kiểm tra bảng/thuộc tính nhân vật và ghi nhận input bất thường (`ControlMHActive`, `bMHActive`, `ControlMoveInputRecord`). |
| **PakCheck** | `PakCheck`, `PakCheckMatchExt` | Kiểm tra file `.pak` hợp lệ trước/trong trận. Nếu đổi `.lua` vẫn bị kick -> do `.pak` mồi bị `SecurityPak` / `PakCheck` gắn cờ. |
| **Eigeninfo** | `EigeninfoCode`, `EigeninfoCode_LuaState`, `EigeninfoData`, `EigeninfoData_LuaState` | Thu thập trạng thái Lua VM (`LuaState`) gửi về lobby (`LobbySystem.SendEigeninfo`). |
| **CoronaLab & SwiftHawk** | `CoronaLabVerify`, `CoronaLabClientDataPointer`, `SwiftHawk`, `SwiftHawkWithParams` | Kiểm tra dữ liệu client và phản hồi thách thức từ server. |
| **Mrpcs & HawkEye** | `MrpcsData`, `MrpcsFlow`, `MrpcsInCircleFlow`, `HawkEyePatrolSubsystem` | Gửi telemetry vòng bo, di chuyển và tuần tra (`_OnHawkSync`, `_OnHawkReport...`). |
| **SecurityLog & AntiCheat** | `AntiCheat/AntiCheatUtils.cpp`, `ShovelAntiCheat.cpp`, `AntiCheatComponent.cpp`, `SecurityLogSender`, `SecurityLogHitTargetInfo`, `SecurityLogWeaponCollector`, `CheatAvatar`, `CheatBackpack`, `CheatCheckSumFailed`, `CheatClientLocation` | Ghi nhận log bắn, vũ khí, trang phục (`CheatAvatar`), balo (`CheatBackpack`), vị trí (`CheatClientLocation`) và checksum. |

### B. Tầng Native C++ trong `anogs.framework/anogs`
- **API chính (`AnoSDK` / `TssSDK`)**:
  - `AnoSDKInit`, `AnoSDKInitEx`, `AnoSDKIoctl`, `AnoSDKGetReportData` / `2` / `3` / `4`, `AnoSDKDelReportData` / `3` / `4`, `AnoSDKFree`
  - `TssSDKLifecycle`, `TssSDKUUID`
- **Các hàm hệ thống iOS được `anogs` gọi trực tiếp**:
  - Quét thư viện/dylib nạp vào tiến trình: `dyld_image_count`, `dyld_get_image_name`, `dyld_get_image_header`, `dyld_get_image_vmaddr_slide`.
  - Quét vùng nhớ & patch bộ nhớ: `mach_vm_region_recurse`, `mach_vm_remap`, `mach_task_self_`.
  - Kiểm tra môi trường/debugger: `sysctl`, `sysctlbyname`.
  - Kiểm tra toàn vẹn file/bộ nhớ: `crc:%08x, t:%s`, `crc_error`, `md5:%s,size:%d`.

> **Kết luận kỹ thuật**: Lua chỉ chặn/tắt được nhóm **A** (telemetry Lua, `HiggsBosonComp`, `Eigeninfo`, `SecurityLog`, `HawkEye`). Các kiểm tra ở nhóm **B** (`anogs` quét `dyld` / `mach_vm_region_recurse` / `md5` / `crc` / `SecurityPak`) chạy ở tầng C++ nên cần `.pak` mồi sạch đúng chữ ký mùa mới hoặc hook ở tầng native (`anogs` / `AnoSDKIoctl` / `AnoSDKGetReportData`).
