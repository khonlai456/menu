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
from Crypto.Util.Padding import pad, unpad

ROOT = pathlib.Path(__file__).resolve().parent
REPO = ROOT.parent.parent
IPA_PATH = REPO / "com.garena.game.kgvn_v1.64.1.14_und3fined.ipa"
MEO85_SRC = REPO / "Meo_V85_Lua"
BASE_METALGEAR_PKG = MEO85_SRC / "MetalGear.pkg.bytes"
OUT_BIN = REPO / "src" / "DeltaForceTool" / "Resources" / "b4a9e27c-a51d-4b13-8c61-d9e3a0f7c244.bin"

BOOTSTRAP_MODULE = "00_bootstrap_loader.lua"
PAYLOAD_MODULES = [
    "01_string_table.lua",
    "02_config_and_aim_sync.lua",
    "03_esp_minimap_skin.lua",
    "04_aim_prediction.lua",
    "05_quickequip_smite_checkto.lua",
    "06_cosmetics_and_bugskill.lua",
    "07_menu_ui_and_pulse.lua",
]
ENTRY_MODULE = "08_bot_gate_and_entry.lua"
PAYLOAD_MARKER = "-- [[PAYLOAD_MODULES]]"

ZSTD_MAGIC = b"\x22\x4a\x00\xef"
RESD_MAGIC = b"\x22\x4a\x67\x00"
LUA_FW_ENTRY = "Lua_Signed/AOV/LuaGameFramework_lua.bytes"
METALGEAR_REL_PATH = "Documents/Resources/1.64.1/MetalGear.pkg.bytes"

# CommonLibs.FileModule.ResDReader._rawKey & IV (from kgvn 1.64.1.14 UnityFramework/global-metadata.dat)
RESD_RAW_KEY = bytes.fromhex("9964b1b06b038d7fb77db6a754908b73")
RESD_IV = bytes(16)

# 3105AG01 outer AES-256-GCM key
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


def str_upper_hash(s: str) -> int:
    h = 0
    for ch in s:
        c = ord(ch)
        if 0x61 <= c <= 0x7A:
            c -= 0x20
        h = (h * 31 + c) & 0xFFFFFFFF
    return h


def resd_mixed_key(asset_name: str) -> bytes:
    h = str_upper_hash(asset_name)
    return bytes(RESD_RAW_KEY[i] ^ ((h >> ((i & 3) * 8)) & 0xFF) for i in range(16))


def resd_encode(plain: bytes, asset_name: str) -> bytes:
    key = resd_mixed_key(asset_name)
    ct = AES.new(key, AES.MODE_CBC, iv=RESD_IV).encrypt(pad(plain, 16))
    return RESD_MAGIC + struct.pack("<I", len(plain)) + ct


def resd_decode(blob: bytes, asset_name: str) -> bytes:
    assert blob[:4] == RESD_MAGIC, f"Invalid ResD magic: {blob[:4].hex()}"
    plain_len = struct.unpack("<I", blob[4:8])[0]
    key = resd_mixed_key(asset_name)
    plain = unpad(AES.new(key, AES.MODE_CBC, iv=RESD_IV).decrypt(blob[8:]), 16)
    assert len(plain) == plain_len, f"ResD length mismatch: {len(plain)} != {plain_len}"
    return plain


def verify_lua_syntax(lua_bytes: bytes, label: str = "chunk") -> None:
    lua = lupa.LuaRuntime(encoding=None)
    ok, err = lua.eval("function(s) local fn, err = load(s); return fn ~= nil, err end")(lua_bytes)
    if not ok:
        msg = err.decode("utf-8", "replace") if isinstance(err, (bytes, bytearray)) else str(err)
        raise RuntimeError(f"Lua syntax check failed ({label}): {msg}")


def build_combined_lua() -> bytes:
    boot = (ROOT / BOOTSTRAP_MODULE).read_text(encoding="utf-8")
    payload_body = "".join((ROOT / m).read_text(encoding="utf-8") for m in PAYLOAD_MODULES)
    wrapped_payload = f"return function(sessionCtx){payload_body}end"

    entry = (ROOT / ENTRY_MODULE).read_text(encoding="utf-8")
    assert PAYLOAD_MARKER in entry, f"Missing {PAYLOAD_MARKER!r} in {ENTRY_MODULE}"
    entry_filled = entry.replace(PAYLOAD_MARKER, wrapped_payload, 1)

    combined = boot + entry_filled
    return combined.encode("utf-8")


def rebuild_metalgear_pkg(base_pkg: bytes, fw_bytes: bytes) -> bytes:
    buf = io.BytesIO()
    with zipfile.ZipFile(buf, "w", compression=zipfile.ZIP_STORED) as zout:
        with zipfile.ZipFile(io.BytesIO(base_pkg), "r") as zin:
            for info in zin.infolist():
                if info.filename == LUA_FW_ENTRY:
                    continue
                zout.writestr(info.filename, zin.read(info.filename))
        zout.writestr(LUA_FW_ENTRY, fw_bytes)
    return buf.getvalue()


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


def main() -> None:
    # 1. Verify every .lua file in src/MeoV85Lua passes lupa load(s)
    for lua_path in sorted(ROOT.glob("*.lua")):
        verify_lua_syntax(lua_path.read_bytes(), lua_path.name)

    # 2. Reassemble 00..08 and verify combined Lua syntax
    lua_bytes = build_combined_lua()
    verify_lua_syntax(lua_bytes, "combined_LuaGameFramework")

    # 3. Prepend original 128-byte Lua_Signed header & compress with 112,640 B Zstd dict (write_dict_id=True)
    assert BASE_METALGEAR_PKG.exists(), f"Missing base MetalGear.pkg.bytes: {BASE_METALGEAR_PKG}"
    base_pkg_bytes = BASE_METALGEAR_PKG.read_bytes()
    with zipfile.ZipFile(io.BytesIO(base_pkg_bytes), "r") as zf:
        orig_fw = zf.read("Lua_Signed/AOV/LuaGameFramework_lua.bytes")
    zd = load_zstd_dict()
    sig_128 = zstandard.ZstdDecompressor(dict_data=zd).decompress(orig_fw[8:])[:128]
    assert len(sig_128) == 128
    signed_payload = sig_128 + lua_bytes
    comp = zstandard.ZstdCompressor(level=12, dict_data=zd, write_dict_id=True).compress(signed_payload)
    fw_bytes = ZSTD_MAGIC + struct.pack("<I", len(signed_payload)) + comp
    assert zstandard.ZstdDecompressor(dict_data=zd).decompress(fw_bytes[8:]) == signed_payload

    pkg_data = rebuild_metalgear_pkg(base_pkg_bytes, fw_bytes)

    # 4. Encode HeroSkin_1_ifix.bin..HeroSkin_4_ifix.bin via ResDReader (22 4a 67 00 AES-128-CBC)
    heroskin_blobs: dict[str, tuple[bytes, bytes]] = {}
    for idx in range(1, 5):
        ifix_path = MEO85_SRC / f"HeroSkin_{idx}_ifix.bin"
        assert ifix_path.exists(), f"Missing {ifix_path}"
        plain = ifix_path.read_bytes()
        enc = resd_encode(plain, f"HeroSkin_{idx}")
        assert resd_decode(enc, f"HeroSkin_{idx}") == plain
        heroskin_blobs[f"HeroSkin_{idx}.bytes"] = (plain, enc)

    # 5. Load or initialize b4a9e27c-a51d-4b13-8c61-d9e3a0f7c244.bin and update all 5 rules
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

    def upsert_rule(filename: str, rel_path: str, data: bytes) -> None:
        rule = next((r for r in rules if r.get("replacementFilename") == filename), None)
        if rule is None:
            rule = {
                "id": str(uuid.uuid4()).upper(),
                "bundleID": "com.garena.game.kgvn",
                "relativePath": rel_path,
                "replacementFilename": filename,
                "replacementData": data,
            }
            rules.append(rule)
        else:
            rule["relativePath"] = rel_path
            rule["replacementData"] = data
        digests[rule["id"]] = hashlib.sha256(data).digest()

    upsert_rule("MetalGear.pkg.bytes", METALGEAR_REL_PATH, pkg_data)
    for idx in range(1, 5):
        fn = f"HeroSkin_{idx}.bytes"
        upsert_rule(fn, f"Documents/Resources/1.64.1/Thanos/{fn}", heroskin_blobs[fn][1])

    OUT_BIN.write_bytes(encrypt_bin(env, payload))

    # 6. Independent round-trip verification
    _, v_payload = decrypt_bin(OUT_BIN)
    v_rules = v_payload["project"]["rules"]
    v_digests = v_payload["replacementDigests"]
    assert len(v_rules) == 5, f"Expected 5 rules, got {len(v_rules)}"
    for r in v_rules:
        assert hashlib.sha256(r["replacementData"]).digest() == v_digests[r["id"]], (
            f"SHA-256 mismatch on {r['replacementFilename']}"
        )

    v_mg = next(r for r in v_rules if r["replacementFilename"] == "MetalGear.pkg.bytes")
    with zipfile.ZipFile(io.BytesIO(v_mg["replacementData"]), "r") as zf:
        v_fw = zf.read(LUA_FW_ENTRY)
    v_lua = zstandard.ZstdDecompressor(dict_data=zd).decompress(v_fw[8:])
    assert v_lua == signed_payload
    verify_lua_syntax(v_lua[128:], "roundtrip_LuaGameFramework")

    for idx in range(1, 5):
        fn = f"HeroSkin_{idx}.bytes"
        v_hs = next(r for r in v_rules if r["replacementFilename"] == fn)
        assert resd_decode(v_hs["replacementData"], f"HeroSkin_{idx}") == heroskin_blobs[fn][0]

    print(
        f"Packed {len(lua_bytes)} B Lua -> MetalGear.pkg.bytes ({len(pkg_data)} B) + "
        f"HeroSkin_1..4.bytes -> {OUT_BIN.name} ({OUT_BIN.stat().st_size} B), "
        f"5 rules verified (SHA-256 + ResDReader + Zstd + lupa OK)"
    )


if __name__ == "__main__":
    main()
