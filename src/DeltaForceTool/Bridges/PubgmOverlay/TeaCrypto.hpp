#pragma once

#include <array>
#include <cstdint>
#include <cstring>
#include <string>
#include <vector>

namespace re_tempmail {

/**
 * Reconstructed from sub_0x1000252a0 in TempMail (__text).
 * 64-round TEA decryption:
 *   init sum = 0x8DDE6E40u (which equals (-0x9E3779B9u * 64) & 0xFFFFFFFF)
 *   step delta = 0x61C88647u (two's complement of 0x9E3779B9u, added each round)
 */
inline uint64_t tea_decrypt_block(uint32_t v0, uint32_t v1, const uint32_t key[4]) noexcept {
    uint32_t sum = 0x8DDE6E40u;
    constexpr uint32_t kDelta = 0x61C88647u;

    for (int i = 0; i < 64; ++i) {
        v1 -= ((v0 << 4) + key[2]) ^ (v0 + sum) ^ ((v0 >> 5) + key[3]);
        v0 -= ((v1 << 4) + key[0]) ^ (v1 + sum) ^ ((v1 >> 5) + key[1]);
        sum += kDelta;
    }

    return static_cast<uint64_t>(v0) | (static_cast<uint64_t>(v1) << 32);
}

inline std::string tea_decrypt_string(const std::vector<uint64_t>& blocks,
                                      const std::array<uint32_t, 4>& key,
                                      size_t expected_len) {
    std::string out;
    out.resize(blocks.size() * sizeof(uint64_t));
    for (size_t i = 0; i < blocks.size(); ++i) {
        uint32_t v0 = static_cast<uint32_t>(blocks[i] & 0xFFFFFFFFu);
        uint32_t v1 = static_cast<uint32_t>((blocks[i] >> 32) & 0xFFFFFFFFu);
        uint64_t plain = tea_decrypt_block(v0, v1, key.data());
        std::memcpy(out.data() + i * sizeof(uint64_t), &plain, sizeof(uint64_t));
    }
    if (expected_len < out.size()) {
        out.resize(expected_len);
    }
    if (auto nul = out.find('\0'); nul != std::string::npos) {
        out.resize(nul);
    }
    return out;
}

} // namespace re_tempmail
