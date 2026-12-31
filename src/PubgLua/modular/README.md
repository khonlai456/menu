# PUBG Lua Modular Workspace

Editable module layout for `src/DeltaForceTool/Resources/PubgMenus/victory_elite.lua` and `src/DeltaForceTool/Resources/PubgMenus/gtr_victory.lua`.

After editing any module, run:

```powershell
python src\PubgLua\pack_pubg_lua.py
```

`pack_pubg_lua.py` reassembles the modules in numeric order (`01_...`, `02_...`, ...) into `src/DeltaForceTool/Resources/PubgMenus/`, verifies Lua 5.4 syntax via `lupa.lua54` `load(s)` -> `(True, None)`, and checks required runtime symbols and byte parity. Use `--check` to verify without writing.

---

## Where to Edit Next Season

| Feature Area | `gtr_victory` Module | `victory_elite` Module | Notes |
|---|---|---|---|
| **Bypass / Anti-Ban** | [06_bypass_anti.lua](gtr_victory/06_bypass_anti.lua) | [01_shield_bypass.lua](victory_elite/01_shield_bypass.lua) | `NetUtil` packet filters (`blocked` / `blockedRecv`), `HiggsBosonComponent`, `ClientHawkEyePatrolSubsystem`, `ClientBanLogic`, `Eigeninfo`/`tlog`. Keep TSS/Hades/Zeus heartbeats intact. |
| **UI (Menu & Assets)** | [05_menu_ui.lua](gtr_victory/05_menu_ui.lua) | [03_runtime_hooks.lua](victory_elite/03_runtime_hooks.lua) | `ShowLexusVIPMenu`, `xerr0rUIAssets`, `xerr0rUI_Start`, `xerr0rUI_Boot`, `CBRPlayerCharacterBase` registration. Native settings page UI is in `02_config_and_esp.lua` (`g_HackShooterVIP_EnsureHackMenu`). |
| **ESP (Player / Radar / Loot)** | [02_config_and_esp.lua](gtr_victory/02_config_and_esp.lua) | [02_b8_core_payload.lua](victory_elite/02_b8_core_payload.lua) | `ESPShared`, `ESPWidgetPool`, skeleton/nametag/health/counter, radar, weapon icons, loot/grenade/vehicle/tomb-box ESP, `g_HackShooterVIP_ESPTick`. |
| **Aim / BulletTrack / Wallhack** | [03_aim_wall_features.lua](gtr_victory/03_aim_wall_features.lua) | [02_b8_core_payload.lua](victory_elite/02_b8_core_payload.lua) | `LunarFeatures` (`F`), `Wallhack` (`W`), `AimTouch`, `AimSpeed`, `AimTarget`, `BulletTrackFOV`/`Size`, `IpadFOV`, `g_HackShooterVIP_FastTick`. |
| **ModSkin** | [04_mod_skin.lua](gtr_victory/04_mod_skin.lua) | [02_b8_core_payload.lua](victory_elite/02_b8_core_payload.lua) | `__HackShooterInstallSkinCore()`, `BaseAttachToIndex`, `FRAME_IDS`, `AVATAR_IDS`, weapon/vehicle/outfit/wingman skin tables. |
| **RPC / Character Base** | [01_rpc_structs.lua](gtr_victory/01_rpc_structs.lua) | — | `BRPlayerCharacterBase` RPC containers, `GameplayData`/`GamePlayTools` imports, local auth stubs, emote handles. |

> **Note on `victory_elite`**: `02_b8_core_payload.lua` holds `_B8_CORE_B64` (compiled Lua bytecode in base64). Season-level Lua bypass and hook updates live in `01_shield_bypass.lua` and `03_runtime_hooks.lua`.
