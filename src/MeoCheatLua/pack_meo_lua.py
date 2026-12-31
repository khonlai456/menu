import hashlib
import io
import os
import pathlib
import plistlib
import struct
import uuid
import zipfile
import lupa
import zstandard
from Crypto.Cipher import AES

ROOT = pathlib.Path(__file__).resolve().parent
REPO = ROOT.parent.parent
IPA_PATH = REPO / "com.garena.game.kgvn_v1.64.1.14_und3fined.ipa"
OUT_BIN = REPO / "src" / "DeltaForceTool" / "Resources" / "b4a9e27c-a51d-4b13-8c61-d9e3a0f7c244.bin"

MODULES = [
    "00_bootstrap_loader.lua",
    "01_config_bus_and_orbs.lua",
    "02_esp_minimap_skin_camera.lua",
    "03_quick_equip_autopulse.lua",
    "04_aim_prediction_25_heroes.lua",
    "05_checkto_elo_profile.lua",
    "06_autoskill_smite_execute.lua",
    "07_menu_ui_meo_v6.lua",
]

ZSTD_MAGIC = b"\x22\x4a\x00\xef"
LUA_FW_ENTRY = "Lua_Signed/AOV/LuaGameFramework_lua.bytes"
METALGEAR_REL_PATH = "Documents/Resources/1.64.1/MetalGear.pkg.bytes"

PART_A = bytes([
    0xad, 0xb3, 0xf4, 0x13, 0x94, 0xd9, 0x9d, 0xd9,
    0xde, 0x07, 0xd9, 0x0e, 0x17, 0xfe, 0x8e, 0xfa,
    0x3e, 0xaa, 0x4e, 0x79, 0xb4, 0x71, 0xc4, 0x56,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
])
PART_B = bytes([
    0xdc, 0x81, 0x65, 0x41, 0xba, 0x0a, 0xb2, 0x6f,
    0x63, 0x0d, 0xe9, 0xef, 0xc0, 0x5a, 0xa4, 0x7e,
    0x1c, 0xb7, 0xba, 0x47, 0x68, 0x67, 0xbf, 0x4c,
    0x40, 0xda, 0x1d, 0x52, 0x04, 0x41, 0x1c, 0xf4,
])
OUTER_KEY = bytes(a ^ b for a, b in zip(PART_A, PART_B))


def load_zstd_dict() -> zstandard.ZstdCompressionDict:
    assert IPA_PATH.exists(), f"Missing IPA: {IPA_PATH}"
    with zipfile.ZipFile(IPA_PATH, "r") as zf:
        ra = zf.read("Payload/kgvn.app/Data/resources.assets")
    exact_sz = struct.unpack("<I", ra[0x202598:0x20259C])[0]
    assert exact_sz == 112640, f"Unexpected Zstd dict size: {exact_sz}"
    return zstandard.ZstdCompressionDict(ra[0x20259C:0x20259C + exact_sz])


def build_combined_lua() -> bytes:
    parts = []
    for fname in MODULES:
        txt = (ROOT / fname).read_text(encoding="utf-8")
        if fname == "00_bootstrap_loader.lua":
            # Strip leading dictionary-drift bytes before the clean Lua header
            idx = txt.find("local function diag(")
            assert idx != -1, "Missing 'local function diag(' in 00_bootstrap_loader.lua"
            txt = txt[idx:]
        parts.append(txt.rstrip("\r\n"))
    combined = "\n".join(parts) + "\n"
    return combined.encode("utf-8")


def verify_lua_syntax(lua_bytes: bytes) -> None:
    lua = lupa.LuaRuntime(encoding=None)
    ok, err = lua.eval("function(s) local fn, err = load(s); return fn ~= nil, err end")(lua_bytes)
    if not ok:
        msg = err.decode("utf-8", "replace") if isinstance(err, (bytes, bytearray)) else str(err)
        raise RuntimeError(f"Lua syntax check failed: {msg}")


def decrypt_bin(bin_path: pathlib.Path) -> tuple[dict, dict]:
    data = bin_path.read_bytes()
    assert data[:8] == b"3105AG01", "Invalid 3105AG01 header"
    nonce_out, ct_out, tag_out = data[8:20], data[20:-16], data[-16:]
    c_out = AES.new(OUTER_KEY, AES.MODE_GCM, nonce=nonce_out)
    c_out.update(b"3105.embedded.patch.v1")
    inner = c_out.decrypt_and_verify(ct_out, tag_out)
    assert inner[:10] == b"3105PATCH\x00", "Invalid 3105PATCH header"
    env = plistlib.loads(inner[10:])
    pkg_id = env["packageID"]
    pub_key = env["publicContentKey"]
    ep = env["encryptedPayload"]
    c_in = AES.new(pub_key, AES.MODE_GCM, nonce=ep[:12])
    c_in.update(f"3105PATCH/v2/payload/{pkg_id}".encode())
    payload = plistlib.loads(c_in.decrypt_and_verify(ep[12:-16], ep[-16:]))
    return env, payload


def encrypt_bin(env: dict, payload: dict) -> bytes:
    pkg_id = payload["project"]["id"]
    pub_key = env.get("publicContentKey") or os.urandom(32)
    payload_bytes = plistlib.dumps(payload, fmt=plistlib.FMT_BINARY)
    nonce_in = os.urandom(12)
    c_in = AES.new(pub_key, AES.MODE_GCM, nonce=nonce_in)
    c_in.update(f"3105PATCH/v2/payload/{pkg_id}".encode())
    ct_in, tag_in = c_in.encrypt_and_digest(payload_bytes)

    new_env = {
        "schemaVersion": env.get("schemaVersion", 2),
        "packageID": pkg_id,
        "isPasswordProtected": False,
        "publicContentKey": pub_key,
        "encryptedPayload": nonce_in + ct_in + tag_in,
    }
    if "keyFingerprint" in env:
        new_env["keyFingerprint"] = env["keyFingerprint"]

    inner_data = b"3105PATCH\x00" + plistlib.dumps(new_env, fmt=plistlib.FMT_BINARY)
    nonce_out = os.urandom(12)
    c_out = AES.new(OUTER_KEY, AES.MODE_GCM, nonce=nonce_out)
    c_out.update(b"3105.embedded.patch.v1")
    ct_out, tag_out = c_out.encrypt_and_digest(inner_data)
    return b"3105AG01" + nonce_out + ct_out + tag_out


def rebuild_metalgear_pkg(existing_pkg: bytes | None, fw_bytes: bytes) -> bytes:
    buf = io.BytesIO()
    with zipfile.ZipFile(buf, "w", compression=zipfile.ZIP_STORED) as zout:
        if existing_pkg:
            with zipfile.ZipFile(io.BytesIO(existing_pkg), "r") as zin:
                for info in zin.infolist():
                    if info.filename == LUA_FW_ENTRY:
                        continue
                    zout.writestr(info.filename, zin.read(info.filename))
        zout.writestr(LUA_FW_ENTRY, fw_bytes)
    return buf.getvalue()


def main() -> None:
    zd = load_zstd_dict()
    lua_bytes = build_combined_lua()
    verify_lua_syntax(lua_bytes)

    comp = zstandard.ZstdCompressor(level=12, dict_data=zd, write_dict_id=False).compress(lua_bytes)
    fw_bytes = ZSTD_MAGIC + struct.pack("<I", len(lua_bytes)) + comp
    assert zstandard.ZstdDecompressor(dict_data=zd).decompress(fw_bytes[8:]) == lua_bytes

    if OUT_BIN.exists():
        env, payload = decrypt_bin(OUT_BIN)
    else:
        pkg_id = str(uuid.uuid4()).upper()
        env = {"schemaVersion": 2, "packageID": pkg_id, "publicContentKey": os.urandom(32)}
        payload = {
            "project": {
                "id": pkg_id,
                "name": "Mèo Inject V8.5 RSA — LWS2K6",
                "bundleIdentifiers": ["com.garena.game.kgvn"],
                "rules": [],
            },
            "replacementDigests": {},
        }

    rules = payload["project"]["rules"]
    digests = payload.setdefault("replacementDigests", {})
    mg_rule = next((r for r in rules if r.get("replacementFilename") == "MetalGear.pkg.bytes"), None)

    existing_pkg = mg_rule["replacementData"] if mg_rule else None
    pkg_data = rebuild_metalgear_pkg(existing_pkg, fw_bytes)

    if mg_rule is None:
        rid = str(uuid.uuid4()).upper()
        mg_rule = {
            "id": rid,
            "bundleID": "com.garena.game.kgvn",
            "relativePath": METALGEAR_REL_PATH,
            "replacementFilename": "MetalGear.pkg.bytes",
            "replacementData": pkg_data,
        }
        rules.insert(0, mg_rule)
    else:
        mg_rule["replacementData"] = pkg_data

    digests[mg_rule["id"]] = hashlib.sha256(pkg_data).digest()

    out_bytes = encrypt_bin(env, payload)
    OUT_BIN.write_bytes(out_bytes)

    # Round-trip verification
    _, v_payload = decrypt_bin(OUT_BIN)
    v_rules = v_payload["project"]["rules"]
    v_digests = v_payload["replacementDigests"]
    for r in v_rules:
        assert hashlib.sha256(r["replacementData"]).digest() == v_digests[r["id"]], f"SHA-256 mismatch on {r['replacementFilename']}"
    v_mg = next(r for r in v_rules if r["replacementFilename"] == "MetalGear.pkg.bytes")
    with zipfile.ZipFile(io.BytesIO(v_mg["replacementData"]), "r") as zf:
        v_fw = zf.read(LUA_FW_ENTRY)
    v_lua = zstandard.ZstdDecompressor(dict_data=zd).decompress(v_fw[8:])
    assert v_lua == lua_bytes
    verify_lua_syntax(v_lua)

    print(
        f"Packed {len(lua_bytes)} B Lua -> MetalGear.pkg.bytes ({len(pkg_data)} B) -> "
        f"{OUT_BIN.name} ({OUT_BIN.stat().st_size} B), {len(v_rules)} rules verified (SHA-256 + lupa OK)"
    )


if __name__ == "__main__":
    main()
