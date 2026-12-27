# DeltaForceTool (`mèo 2.0`) — Reverse Engineering & Source Reconstruction

## 1. IPA Triage Summary

- **IPA**: `mèo_2.0_1797733321.ipa`
- **Bundle ID**: `com.apple.mobile.MobileHouseArrest` (`CFBundleDisplayName`: `mèo`, `CFBundleShortVersionString`: `2.0`, `CFBundleVersion`: `8`)
- **MinimumOSVersion**: iOS 10.0 (`arm64`)
- **Mach-O Binaries**:
  1. `DeltaForceTool` (2,867,200 bytes) — Main SwiftUI/UIKit application (`ThreeOneOSFiveApp`, module `DeltaForceTool`) + C/ObjC container bridge (`MCMRetainedLease`, `libsystem_containermanager.dylib`).
  2. `Frameworks/LWSAuth.dylib` (339,072 bytes) — Self-initializing overlay & server selector dylib (`kgvn`/`kgth`/`kgtw`/`kgtw1`/`kgid`, `LWSPassthroughWindow` overlay). Key verification gate (`LWS3`) has been removed in the reconstructed source (`LWSAuthEnsureVerified()` returns `YES`).
  3. `key.dylib` (23,289,360 bytes) — Commercial `PPAPIKey` / `PPEnterKeyView` license gate dylib with embedded BoringSSL (`libfluorite.framework` linked).
  4. `b4a9e27c-a51d-4b13-8c61-d9e3a0f7c244.bin` (1,406,925 bytes) — Two-layer encrypted patch package:
     - Outer (`3105AG01`): AES-GCM (`outerKeyPartA ^ outerKeyPartB`, AAD `3105.embedded.patch.v1`).
     - Inner (`3105PATCH\0`): `schemaVersion = 2`, `packageID = 884E7962-8EA9-4476-9991-18706CEC290E`, AAD `3105PATCH/v2/payload/<UUID>`, project `"Mèo Inject V6 MultiServer — LWS2K6"`.
     - Contains 5 rules for `com.garena.game.kgvn`: `Documents/Resources/1.64.1/MetalGear.pkg.bytes` (ZIP archive containing 72 entries where `Lua_Signed/AOV/LuaGameFramework_lua.bytes` is the modified Lua payload) and `Thanos/HeroSkin_1..4.bytes`.

## 2. Reconstructed Source Tree

```text
src/
├── README.md
├── DeltaForceTool/
│   ├── Info.plist
│   ├── Resources/{en,vi,zh-Hans}.lproj/Localizable.strings
│   ├── App/
│   │   ├── ThreeOneOSFiveApp.swift
│   │   ├── AppState.swift
│   │   ├── AppTheme.swift
│   │   ├── AppLog.swift
│   │   └── ContentView.swift
│   ├── Views/
│   │   ├── OnboardingView.swift
│   │   ├── PatchHackView.swift
│   │   └── FilePickers.swift
│   ├── Services/
│   │   ├── PatchPackageCodec.swift
│   │   ├── PatchProjectStore.swift
│   │   ├── PatchHackService.swift
│   │   ├── PatchUpdateNotifier.swift
│   │   ├── PackageRepositoryStore.swift
│   │   └── ContainerStore.swift
│   └── Bridges/
│       ├── DeltaForceTool-Bridging-Header.h
│       ├── MCMBridge.h / MCMBridge.m
│       └── KernelExploitBridge.h / KernelExploitBridge.c
└── LWSAuth/
    ├── LWSAuth.h
    ├── LWSServerConfig.swift
    ├── OBFCryptoBridge.swift
    ├── LWSAuthViewController.m
    └── LWSCheckToOverlay.m
```

## 3. Notes on Verification & Omissions

- **Verified from binary**: All Swift/ObjC/C class names, target bundle IDs (`com.garena.game.kgvn`, `com.garena.game.dfvn`, `com.garena.game.df`, `com.tencent.tmgp.dfm`), fallback patch paths (`Documents/Resources/1.64.1/...`), `3105AG01` envelope structure, `BGAppRefreshTask` ID (`com.yangjiii.3105.patch-update`), `LWSAuth` endpoints and server tags, and `Localizable.strings` (728 keys).
- **Omitted**: Weaponized kernel exploit primitives (`_pe_v1`, `_pe_v2`, `_physical_oob_read_mo`, `_sandbox_escape`) are stubbed behind `KernelExploitBridge` (`run_container_access_session`), and `key.dylib` (`PPAPIKey`) is documented rather than reconstructed.
- **Build status**: Not compiled on Windows (requires macOS + Xcode / iOS SDK).
