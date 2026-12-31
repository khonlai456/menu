#!/usr/bin/env python3
"""Reassemble modular PUBG Lua sources into PubgMenus/*.lua and verify syntax/parity."""

from __future__ import annotations

import argparse
import hashlib
import pathlib
import sys
from typing import Iterable

import lupa.lua54 as lua54

ROOT = pathlib.Path(__file__).resolve().parents[2]
MODULAR_DIR = ROOT / "src" / "PubgLua" / "modular"
MENUS_DIR = ROOT / "src" / "DeltaForceTool" / "Resources" / "PubgMenus"

TARGETS = (
    (
        "victory_elite",
        MODULAR_DIR / "victory_elite",
        MENUS_DIR / "victory_elite.lua",
        ("applySafeBypass", "_B8_CORE_B64", "loadCore", "scheduleNext"),
    ),
    (
        "gtr_victory",
        MODULAR_DIR / "gtr_victory",
        MENUS_DIR / "gtr_victory.lua",
        (
            "BRPlayerCharacterBase",
            "g_HackShooterVIP_ESPTick",
            "LunarFeatures",
            "__HackShooterInstallSkinCore",
            "xerr0rUI_Boot",
            "__GTR_BypassTicker",
        ),
    ),
)


def assemble_modules(mod_dir: pathlib.Path) -> tuple[bytes, list[pathlib.Path]]:
    parts = sorted(p for p in mod_dir.glob("*.lua") if p.is_file())
    if not parts:
        raise FileNotFoundError(f"No .lua modules found in {mod_dir}")
    chunks = [p.read_bytes().replace(b"\r\n", b"\n") for p in parts]
    return b"\n".join(chunks), parts


def verify_lua_syntax(source_bytes: bytes, chunk_name: str) -> tuple[bool, str | None]:
    runtime = lua54.LuaRuntime()
    checker = runtime.eval("function(s, n) local f, e = load(s, n) return f ~= nil, e end")
    ok, err = checker(source_bytes.decode("utf-8"), f"@{chunk_name}")
    return bool(ok), None if err is None else str(err)


def verify_symbols(source_text: str, symbols: Iterable[str]) -> list[str]:
    return [sym for sym in symbols if sym not in source_text]


def main() -> int:
    parser = argparse.ArgumentParser(description="Pack and verify modular PUBG Lua menus.")
    parser.add_argument(
        "--check",
        action="store_true",
        help="Verify assembled modules against existing PubgMenus/*.lua without writing.",
    )
    args = parser.parse_args()

    all_ok = True
    for name, mod_dir, out_path, required_symbols in TARGETS:
        assembled, parts = assemble_modules(mod_dir)
        assembled_sha = hashlib.sha256(assembled).hexdigest()

        ok, err = verify_lua_syntax(assembled, out_path.name)
        missing_syms = verify_symbols(assembled.decode("utf-8"), required_symbols)

        existing_bytes = out_path.read_bytes() if out_path.exists() else None
        existing_len = len(existing_bytes) if existing_bytes is not None else 0
        existing_sha = hashlib.sha256(existing_bytes).hexdigest() if existing_bytes is not None else None
        byte_parity = existing_bytes == assembled

        if not args.check and ok and not missing_syms:
            out_path.parent.mkdir(parents=True, exist_ok=True)
            out_path.write_bytes(assembled)

        print(f"[{name}] modules={len(parts)} bytes={len(assembled)} sha256={assembled_sha[:16]}")
        print(f"  lupa.lua54 load(s): ({ok}, {err!r})")
        print(f"  required symbols missing: {missing_syms or 'none'}")
        if existing_bytes is not None:
            delta = len(assembled) - existing_len
            print(
                f"  parity vs existing: exact={byte_parity} "
                f"(existing={existing_len} bytes, delta={delta:+d}, existing_sha={existing_sha[:16]})"
            )
        else:
            print("  parity vs existing: target file did not exist (created)")

        if not ok or missing_syms:
            all_ok = False
        if args.check and not byte_parity:
            all_ok = False

    return 0 if all_ok else 1


if __name__ == "__main__":
    sys.exit(main())
