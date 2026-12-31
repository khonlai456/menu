# MÈO V8.5 (`MEO-BOT-EDITION-4`) — Modular Lua Source & Packer

Extracted from `Meo_V85_Lua/MetalGear.pkg.bytes` (`Lua_Signed/AOV/LuaGameFramework_lua.bytes`, 655,320 B decompressed, 2,932 clean lines) using the exact 112,640 B Zstd dictionary from `com.garena.game.kgvn_v1.64.1.14_und3fined.ipa` (`Payload/kgvn.app/Data/resources.assets @ 0x20259c`), plus `Meo_V85_Lua/HeroSkin_1..4_ifix.bin` and `VitduckCheckToR15_HeroSkin_4_readable.lua`.

## Module Breakdown

| File | Scope |
|---|---|
| `00_bootstrap_loader.lua` | Stock `LuaGameFramework.lua` bytecode (`stockBytes`) + `load(stockBytes)` |
| `01_string_table.lua` | `_uS` XOR string decoder + `_S` string table (1,400+ keys) |
| `02_config_and_aim_sync.lua` | `_C` / `_at` config bus, `PlayerPrefs` sync, `syncSmitePref`, `syncAimSlot`, `syncAimPref` |
| `03_esp_minimap_skin.lua` | ESP overlay (`CS.Kyrios.Actor.VActorHelper`), minimap hero HP/CD, camera zoom, `FullSkin` |
| `04_aim_prediction.lua` | Aimbot trajectory prediction, target selection, skill-slot hooks |
| `05_quickequip_smite_checkto.lua` | `QuickEquip` (`_Ux`), Auto `Bộc Phá` / `Trừng Trị` (`_v11a`), `VitduckCheckToR15` / `Check Profile` (`_v1af`) |
| `06_cosmetics_and_bugskill.lua` | Cosmetic/hero unlock helpers & bug-skill hooks |
| `07_menu_ui_and_pulse.lua` | `MÈO V8.5 • BOT EDITION` Unity uGUI builder, perf/GC manager, `Canvas.willRenderCanvases` pulse |
| `08_bot_gate_and_entry.lua` | `scheduleFix104()`, `sessionCtx` (`LWS3-V4EPBPWL6D`), `MEO-BOT-EDITION-4` gate, `finished(original(...))` |
| `ref_vitduck_checkto_heroskin4.lua` | Readable `VitduckCheckToR15` / `HeroSkin_4` reference module (`6,915` lines, `lupa`-valid) |

## Repack Instructions

```powershell
cd "c:\Users\hassk\Music\leak LQ\src\MeoV85Lua"
python pack_meo_v85.py
```

`pack_meo_v85.py`:
1. Verifies every `*.lua` file in `src\MeoV85Lua\` passes `lupa` `load(s)` -> `(True, None)`.
2. Reassembles `00..08`, verifies combined `lupa` `load(s)`, compresses with the 112,640 B Zstd dictionary (`22 4a 00 ef`), and rebuilds `MetalGear.pkg.bytes` preserving all other `Lua_Signed/*` entries from `Meo_V85_Lua\MetalGear.pkg.bytes`.
3. Encodes `Meo_V85_Lua\HeroSkin_1_ifix.bin`..`HeroSkin_4_ifix.bin` via `ResDReader` (`22 4a 67 00`, AES-128-CBC with `GetStrUpperHash("HeroSkin_i")`).
4. Packs all 5 rules into `src\DeltaForceTool\Resources\b4a9e27c-a51d-4b13-8c61-d9e3a0f7c244.bin` (`3105AG01` + `3105PATCH\0`) and runs full round-trip verification.

Dependencies: `zstandard`, `pycryptodome`, `lupa`.
