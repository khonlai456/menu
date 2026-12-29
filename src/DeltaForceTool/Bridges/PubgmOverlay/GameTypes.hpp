#pragma once

#include <cstdint>
#include <string>

namespace re_tempmail {

struct Vec3 {
    float x = 0.0f;
    float y = 0.0f;
    float z = 0.0f;
};

struct Vec2 {
    float x = 0.0f;
    float y = 0.0f;
};

struct Matrix4x4 {
    float m[16]{};
};

// Matches UE4 actor classes decrypted at 0x100284564..0x100284b74:
// STExtraPlayerCharacter, STExtraVehicleBase, STExtraGrenadeBase, PickUpWrapperActor, AirAttackBomb
struct PlayerEntity {
    uintptr_t address = 0;
    Vec3 world_pos{};
    Vec3 head_pos{};
    Vec3 velocity{};
    float yaw_rad = 0.0f;
    float health = 100.0f;
    float max_health = 100.0f;
    float distance = 0.0f;
    int team_id = 0;
    bool is_bot = false;
    bool is_knocked = false;
    bool is_visible = true;
    bool is_aiming_at_me = false;
    std::string name;
    std::string nation;
    std::string weapon_name;
    std::string weapon_icon;
    int weapon_ammo = 0;
};

struct WorldItemEntity {
    Vec3 world_pos{};
    std::string title;
    std::string item_type;     // PickUpWrapperActor / STExtraGrenadeBase
    std::string vehicle_type;  // STExtraVehicleBase
    uint32_t color = 0xFFFFFFFF;
    int icon_id = 0;
    float radius = 0.0f;       // AirAttackBomb / Red Zone radius
    float remaining_time = 0.0f;
    float distance = 0.0f;
    float vehicle_fuel = 100.0f;
    float vehicle_health = 100.0f;
    bool is_vehicle = false;
    bool is_redzone = false;
};

} // namespace re_tempmail
