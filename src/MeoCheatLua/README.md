# MÈO CHEAT • v6 — Full Decrypted Lua Source (`LuaGameFramework_lua.bytes`)

Extracted from:
1. `b4a9e27c-a51d-4b13-8c61-d9e3a0f7c244.bin` (`3105AG01` -> `3105PATCH\0`)
2. `Documents/Resources/1.64.1/MetalGear.pkg.bytes` -> `Lua_Signed/AOV/LuaGameFramework_lua.bytes` (`129,275` bytes)
3. Decompressed (`523,210` bytes, `12,227` lines) using Zstd dictionary `0x0b4355e7` (`114,688` bytes) extracted from `com.garena.game.kgvn_v1.64.1.14_und3fined.ipa` (`Payload/kgvn.app/Data/resources.assets @ 0x20259c`).

## Module Breakdown

| File | Lines | Scope |
|---|---|---|
| `00_bootstrap_loader.lua` | 269 | Stock `LuaGameFramework.lua` bytecode (`stockBytes`) + `scheduleFix104` hook on `Canvas.willRenderCanvases` / `Application.onBeforeRender` + `LWS3-OFFLINE` session injector |
| `01_config_bus_and_orbs.lua` | 1,366 | `_uS` XOR string decoder (all 52 keys decoded inline as comments), `lwsExt` event/config bus, `zoomSteps = {1.0, 1.3, 1.6, 2.0, 3.0}`, `features`, `loadOrbPos`/`saveOrbPos`, `paintMiniOrb` |
| `02_esp_minimap_skin_camera.lua` | 3,015 | `CS.Kyrios.Actor.VActorHelper` entity traversal, `WorldToScreenPoint`, `Set3DUIWorldPos_ByScreenPoint`, `UpdateMiniMapHeroHp`, `readSlotCooldown`, `UnlockSkin` (`FullSkin`), Camera zoom |
| `03_quick_equip_autopulse.lua` | 1,180 | `QuickEquip` (auto item swap / `Đổi Đồ`), `cooldownClock`, `autoPulse`, `T.pulse` |
| `04_aim_prediction_25_heroes.lua` | 1,649 | `Aim` 2nd-order trajectory prediction (25 heroes), `readPosXZ`, `withAimed...`, charge/skill state checks |
| `05_checkto_elo_profile.lua` | 1,746 | `VitduckCheckToR15` (`/vitduck_checkto`), `Check Elo - Huỷ`, `Check Profile` (`p.resolve`, `p.batch`, `observeHistoryReply`) |
| `06_autoskill_smite_execute.lua` | 1,055 | Auto `Bộc Phá` / `Trừng Trị` (`SmiteLive`, `BdLive`, `EdrasLive`, `AutoR6A2`), splat/skill dispatch |
| `07_menu_ui_meo_v6.lua` | 1,947 | Complete `MÈO CHEAT • v6` Unity uGUI builder (`LogoBadge`, `StatusHud`, 5 tabs, toggles, camera slider, draggable orbs `[S] [TT] [BD] [AIM] [EDR]`) |

## Note on Dictionary Drift
`LuaGameFramework_lua.bytes` (`dict_id = 0` in header) was compressed against `1.64.1` while the provided IPA was `1.64.1.14`, leaving minor token-match artifacts in a small fraction of lines (`_uS` keys and common Lua keywords were normalized automatically).

## Repack Instructions

To reassemble `00_bootstrap_loader.lua`..`07_menu_ui_meo_v6.lua`, compress `Lua_Signed/AOV/LuaGameFramework_lua.bytes` with the Zstd dictionary from `com.garena.game.kgvn_v1.64.1.14_und3fined.ipa`, preserve existing `HeroSkin_1..4.bytes` rules in `src/DeltaForceTool/Resources/b4a9e27c-a51d-4b13-8c61-d9e3a0f7c244.bin`, and verify SHA-256 digests + `lupa` `load(s)` syntax:

```powershell
cd src\MeoCheatLua
python pack_meo_lua.py
```

Dependencies: `zstandard`, `pycryptodome`, `lupa`.
