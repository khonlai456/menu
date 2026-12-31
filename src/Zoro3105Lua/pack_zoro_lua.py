import hashlib
import os
import pathlib
import plistlib
import struct
import uuid
import zipfile
import zstandard
from Crypto.Cipher import AES

ROOT = pathlib.Path(__file__).resolve().parent
REPO = ROOT.parent.parent
IPA_PATH = REPO / "com.garena.game.kgvn_v1.64.1.14_und3fined.ipa"
BASE_METALGEAR = REPO / "Meo_V85_Lua" / "MetalGear.pkg.bytes"
MEO_BOOT = REPO / "src" / "MeoCheatLua" / "00_bootstrap_loader.lua"
OUT_BIN = REPO / "src" / "DeltaForceTool" / "Resources" / "zoro_v2_noauth.bin"

MODULES = [
    "01_config_bus.lua",
    "02_bypass_and_anti.lua",
    "03_hackmap_camera_skin.lua",
    "04_aim_autoskill.lua",
    "05_complaint_check.lua",
    "06_menu_ui_zoro.lua",
    "07_music_player_zoro.lua",
]

DRIVER_TAIL = r"""
-- Runtime Driver: deferred non-blocking hook on Canvas.willRenderCanvases & FowTexutrePrinter.OnGUI
local function attachZoroRuntime()
  if rawget(_G, '__ZORO3105_ATTACHED') then return end
  rawset(_G, '__ZORO3105_ATTACHED', true)

  local hooksReady = false
  local function onFrameTick()
    if not hooksReady then
      local okInit = pcall(function()
        if not (CS and CS.UnityEngine and CS.Assets and CS.Assets.Scripts) then return end
        hooksReady = true
        if ZORO_BYPASS and ZORO_BYPASS.install then ZORO_BYPASS.install() end
        if ZORO_WORLD and ZORO_WORLD.installHooks then ZORO_WORLD.installHooks() end
        if ZORO_AIM and ZORO_AIM.installHooks then ZORO_AIM.installHooks() end
        if xlua and xlua.hotfix and CS.Kyrios and CS.Kyrios.FowTexutrePrinter then
          local okUtil, util = pcall(require, 'xlua.util')
          if okUtil and util and util.hotfix_ex then
            util.hotfix_ex(CS.Kyrios.FowTexutrePrinter, 'OnGUI', function(self)
              self:OnGUI()
              if ZORO_UI and ZORO_UI.onGUI then ZORO_UI.onGUI() end
            end)
          else
            xlua.hotfix(CS.Kyrios.FowTexutrePrinter, 'OnGUI', function(self)
              if ZORO_UI and ZORO_UI.onGUI then ZORO_UI.onGUI() end
            end)
          end
        end
      end)
      if not okInit then hooksReady = false end
      return
    end
    if ZORO_WORLD then
      ZORO_WORLD.tickHackmap()
      ZORO_WORLD.tickCamera()
    end
    if ZORO_AIM then ZORO_AIM.tick() end
    if ZORO_MUSIC then ZORO_MUSIC.tick() end
  end

  local hookedCanvas = pcall(function()
    CS.UnityEngine.Canvas.willRenderCanvases('+', onFrameTick)
  end)
  if not hookedCanvas then
    pcall(function()
      CS.UnityEngine.Application.onBeforeRender('+', onFrameTick)
    end)
  end
end

attachZoroRuntime()
"""

def build_combined_lua() -> bytes:
    boot_lines = MEO_BOOT.read_text(encoding="utf-8", errors="replace").splitlines()
    # Extract stockBytes loader header from "local function diag(" up to "if not original then\n  error(why, 0)\nend"
    start_idx = 0
    end_idx = 0
    for i, ln in enumerate(boot_lines):
        if start_idx == 0 and ln.lstrip().startswith("local function diag("):
            start_idx = i
        if ln.strip() == "error(why, 0)":
            end_idx = i + 2
            break
    assert end_idx > start_idx + 10, "Could not locate stockBytes range in MeoCheatLua/00_bootstrap_loader.lua"
    parts = ["\n".join(boot_lines[start_idx:end_idx]), "pcall(original)"]
    for mod in MODULES:
        parts.append(f"\n-- >>> {mod} <<<")
        mod_src = (ROOT / mod).read_text(encoding="utf-8")
        parts.append("pcall(function()\n" + mod_src + "\nend)")
    parts.append(DRIVER_TAIL)
    return ("\n".join(parts) + "\n").encode("utf-8")

def main():
    assert IPA_PATH.exists(), f"Missing {IPA_PATH}"
    with zipfile.ZipFile(IPA_PATH, "r") as z:
        ra = z.read("Payload/kgvn.app/Data/resources.assets")
    exact_sz = struct.unpack("<I", ra[0x202598:0x20259c])[0]
    assert exact_sz == 112640
    zd = zstandard.ZstdCompressionDict(ra[0x20259c:0x20259c + exact_sz])

    assert BASE_METALGEAR.exists(), f"Missing {BASE_METALGEAR}"
    with zipfile.ZipFile(BASE_METALGEAR, "r") as src_zf:
        orig_fw = src_zf.read("Lua_Signed/AOV/LuaGameFramework_lua.bytes")
    sig_128 = zstandard.ZstdDecompressor(dict_data=zd).decompress(orig_fw[8:])[:128]
    assert len(sig_128) == 128

    lua_bytes = build_combined_lua()
    signed_payload = sig_128 + lua_bytes
    cctx = zstandard.ZstdCompressor(level=12, dict_data=zd, write_dict_id=True)
    comp = cctx.compress(signed_payload)
    fw_bytes = b"\x22\x4a\x00\xef" + struct.pack("<I", len(signed_payload)) + comp
    assert zstandard.ZstdDecompressor(dict_data=zd).decompress(fw_bytes[8:]) == signed_payload
    pkg_buf_path = ROOT / "_MetalGear_zoro_tmp.pkg.bytes"
    with zipfile.ZipFile(BASE_METALGEAR, "r") as src_zf, zipfile.ZipFile(pkg_buf_path, "w", compression=zipfile.ZIP_STORED) as dst_zf:
        for info in src_zf.infolist():
            if info.filename == "Lua_Signed/AOV/LuaGameFramework_lua.bytes":
                continue
            dst_zf.writestr(info, src_zf.read(info.filename))
        dst_zf.writestr("Lua_Signed/AOV/LuaGameFramework_lua.bytes", fw_bytes)
    pkg_data = pkg_buf_path.read_bytes()
    pkg_buf_path.unlink()

    rid = str(uuid.uuid4()).upper()
    pkg_id = str(uuid.uuid4()).upper()
    pub_key = os.urandom(32)
    payload = {
        "project": {
            "id": pkg_id,
            "name": "ZORO 3105 • V2 Lua (No-Auth)",
            "bundleIdentifiers": ["com.garena.game.kgvn"],
            "rules": [{
                "id": rid,
                "bundleID": "com.garena.game.kgvn",
                "relativePath": "Documents/Resources/1.64.1/MetalGear.pkg.bytes",
                "replacementFilename": "MetalGear.pkg.bytes",
                "replacementData": pkg_data,
            }],
        },
        "replacementDigests": {rid: hashlib.sha256(pkg_data).digest()},
    }
    payload_bytes = plistlib.dumps(payload, fmt=plistlib.FMT_BINARY)
    aad_in = f"3105PATCH/v2/payload/{pkg_id}".encode()
    nonce_in = os.urandom(12)
    c_in = AES.new(pub_key, AES.MODE_GCM, nonce=nonce_in)
    c_in.update(aad_in)
    ct_in, tag_in = c_in.encrypt_and_digest(payload_bytes)
    env = {
        "schemaVersion": 2,
        "packageID": pkg_id,
        "isPasswordProtected": False,
        "publicContentKey": pub_key,
        "keyFingerprint": hashlib.sha256(pub_key).digest(),
        "encryptedPayload": nonce_in + ct_in + tag_in,
    }
    inner_data = b"3105PATCH\x00" + plistlib.dumps(env, fmt=plistlib.FMT_BINARY)
    part_a = bytes([
        0xad, 0xb3, 0xf4, 0x13, 0x94, 0xd9, 0x9d, 0xd9,
        0xde, 0x07, 0xd9, 0x0e, 0x17, 0xfe, 0x8e, 0xfa,
        0x3e, 0xaa, 0x4e, 0x79, 0xb4, 0x71, 0xc4, 0x56,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    ])
    part_b = bytes([
        0xdc, 0x81, 0x65, 0x41, 0xba, 0x0a, 0xb2, 0x6f,
        0x63, 0x0d, 0xe9, 0xef, 0xc0, 0x5a, 0xa4, 0x7e,
        0x1c, 0xb7, 0xba, 0x47, 0x68, 0x67, 0xbf, 0x4c,
        0x40, 0xda, 0x1d, 0x52, 0x04, 0x41, 0x1c, 0xf4,
    ])
    outer_key = bytes(a ^ b for a, b in zip(part_a, part_b))
    nonce_out = os.urandom(12)
    c_out = AES.new(outer_key, AES.MODE_GCM, nonce=nonce_out)
    c_out.update(b"3105.embedded.patch.v1")
    ct_out, tag_out = c_out.encrypt_and_digest(inner_data)
    OUT_BIN.write_bytes(b"3105AG01" + nonce_out + ct_out + tag_out)
    print(f"Packed Lua ({len(lua_bytes)} B) -> {OUT_BIN} ({OUT_BIN.stat().st_size} B)")

if __name__ == "__main__":
    main()
