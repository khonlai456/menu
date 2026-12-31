# ZORO 3105 • V2 (Full Editable Lua Edition — No-Auth)

Cấu trúc thư mục Lua tương tự `MeoCheatLua` để bạn dễ dàng chỉnh sửa giao diện, tính năng và bypass cho các mùa sau:

- `01_config_bus.lua` — Cấu hình `ZORO_CFG`, `__y38_bus` (luôn `y38_ok = true`), lưu/đọc `PlayerPrefs`.
- `02_bypass_and_anti.lua` — Bypass `CBattleResourceCheckSystem` (`DoLocalFix`, `ReportRepairResult`, `CheckLastGameUnsync`), `IsPrivaceOn`, `TLog`.
- `03_hackmap_camera_skin.lua` — Hackmap (`LVActorLinker.SetVisible` + `ActorMgr`), Cam Xa (`CameraSystem.ZoomRate`), Unlock Skin / HeadFrame / HeadIcon / SoldierSkin.
- `04_aim_autoskill.lua` — AIM chiêu thức, nút AIM nhanh, đường kẻ dự đoán, Auto Trừng Trị Rừng.
- `05_complaint_check.lua` — Script Lua quét & đọc lịch sử tố cáo gốc trích xuất từ `fwwml8n.ipa` (`ComplaintCheck.lua`).
- `06_menu_ui_zoro.lua` — Menu 5 tab `ZORO 3105` (`UnityEngine.GUI`) không khóa key.
- `pack_zoro_lua.py` — Script đóng gói toàn bộ `01..06_*.lua` + `stockBytes` từ `MeoCheatLua/00_bootstrap_loader.lua` thành `LuaGameFramework_lua.bytes` -> `MetalGear.pkg.bytes` -> `src/DeltaForceTool/Resources/zoro_v2_noauth.bin` khi bạn sửa code cho mùa sau.

## Đóng gói lại sau khi chỉnh sửa Lua
```powershell
python "c:\Users\hassk\Music\leak LQ\src\Zoro3105Lua\pack_zoro_lua.py"
```
