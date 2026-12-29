#include "ConfigManager.hpp"
#include "GameTypes.hpp"
#include "ItemCatalog.hpp"
#include "MemoryReader.hpp"

#include <cmath>
#include <cstdint>
#include <cstdio>
#include <string>
#include <vector>

#ifdef __has_include
#if __has_include("imgui.h")
#include "imgui.h"
#define HAS_IMGUI 1
#endif
#endif

namespace re_tempmail {

namespace pubgm_offsets {
// Verified from TYP/Project/Engine/ImGuiDrawView.mm & ESP.mm (PUBGM 4.7.0)
constexpr uintptr_t kGEngineGlobal = 0x0ACC4680;       // Global (ig) GEngine*
constexpr uintptr_t kGUObjectArrayGlobal = 0x0A87AC70; // Global (ig)
constexpr uintptr_t kGUObjectArrayKR = 0x0AA5C770;     // KR
constexpr uintptr_t kGUObjectArrayTW = 0x0AA36670;     // TW (rekoo)
constexpr uintptr_t kGUObjectArrayVN = 0x0AAAC2E8;     // VN (vng)
constexpr uintptr_t kEngineGameViewport = 0x0810;      // UEngine::GameViewport
constexpr uintptr_t kViewportWorld = 0x0078;           // UGameViewportClient::World

// Verified from TYP/Project/Offset/Offset.hpp & PUBGM_SAQER_Engine_classes.hpp
constexpr uintptr_t kPersistentLevel = 0x0030;         // UWorld::PersistentLevel
constexpr uintptr_t kNetDriver = 0x0038;               // UWorld::NetDriver
constexpr uintptr_t kServerConnection = 0x0078;        // UNetDriver::ServerConnection
constexpr uintptr_t kNetPlayerController = 0x0098;     // UNetConnection::OwningActor
constexpr uintptr_t kControllerPawn = 0x04B8;          // AController::Pawn
constexpr uintptr_t kPlayerCameraManager = 0x0548;     // APlayerController::PlayerCameraManager
constexpr uintptr_t kCameraCachePOV = 0x0530;          // CameraCache (0x0520) + POV (0x0010)

constexpr uintptr_t kActorArray = 0x00A0;              // ULevel::Actors (TArray<AActor*>)
constexpr uintptr_t kActorCount = 0x00A8;              // TArray::Count
constexpr uintptr_t kLevelOwningWorld = 0x00C0;        // ULevel::OwningWorld

constexpr uintptr_t kRootComponent = 0x0208;           // AActor::RootComponent
constexpr uintptr_t kRelativeLocation = 0x01E4;        // USceneComponent::RelativeLocation
constexpr uintptr_t kComponentVelocity = 0x02C0;       // USceneComponent::ComponentVelocity

constexpr uintptr_t kPlayerHealth = 0x0E70;            // STExtraCharacter::Health
constexpr uintptr_t kPlayerHealthMax = 0x0E74;         // STExtraCharacter::HealthMax
constexpr uintptr_t kPlayerDead = 0x0E8C;              // STExtraCharacter::bDead
constexpr uintptr_t kPlayerTeamId = 0x09A8;            // UAECharacter::TeamID
constexpr uintptr_t kPlayerIsAI = 0x0A50;              // UAECharacter::bIsAI
constexpr uintptr_t kNearDeathBreath = 0x1CB0;         // STExtraBaseCharacter::NearDeathBreath
} // namespace pubgm_offsets

struct CameraPOV {
  Vec3 location{};
  Vec3 location_local{};
  Vec3 rotation{}; // x=Pitch, y=Yaw, z=Roll (degrees)
  float fov = 90.0f;
};

static bool validate_uworld(const MemoryReader &reader, uintptr_t world) {
  if (!MemoryReader::is_valid_ptr(world))
    return false;
  uintptr_t level = reader.read_or<uintptr_t>(world + pubgm_offsets::kPersistentLevel);
  if (!MemoryReader::is_valid_ptr(level))
    return false;
  uintptr_t owning = reader.read_or<uintptr_t>(level + pubgm_offsets::kLevelOwningWorld);
  return owning == world;
}

static uintptr_t g_cached_uengine_addr = 0;

static uintptr_t resolve_uworld(const MemoryReader &reader) {
  if (!reader.is_attached() || reader.module_base() == 0)
    return 0;

  // Fast path: cached UEngine*
  if (MemoryReader::is_valid_ptr(g_cached_uengine_addr)) {
    uintptr_t vp = reader.read_or<uintptr_t>(g_cached_uengine_addr + pubgm_offsets::kEngineGameViewport);
    if (MemoryReader::is_valid_ptr(vp)) {
      uintptr_t w = reader.read_or<uintptr_t>(vp + pubgm_offsets::kViewportWorld);
      if (validate_uworld(reader, w))
        return w;
    }
    g_cached_uengine_addr = 0;
  }

  // Direct Global GEngine pointer
  uintptr_t g_engine = reader.read_or<uintptr_t>(reader.module_base() + pubgm_offsets::kGEngineGlobal);
  if (MemoryReader::is_valid_ptr(g_engine)) {
    uintptr_t vp = reader.read_or<uintptr_t>(g_engine + pubgm_offsets::kEngineGameViewport);
    if (MemoryReader::is_valid_ptr(vp)) {
      uintptr_t w = reader.read_or<uintptr_t>(vp + pubgm_offsets::kViewportWorld);
      if (validate_uworld(reader, w)) {
        g_cached_uengine_addr = g_engine;
        return w;
      }
    }
  }

  // Fallback: scan GUObjectArray across Global / VN / KR / TW for UEngine
  const uintptr_t guobj_offsets[] = {
      pubgm_offsets::kGUObjectArrayGlobal,
      pubgm_offsets::kGUObjectArrayVN,
      pubgm_offsets::kGUObjectArrayKR,
      pubgm_offsets::kGUObjectArrayTW,
  };
  for (uintptr_t off : guobj_offsets) {
    uintptr_t objs_ptr = reader.read_or<uintptr_t>(reader.module_base() + off + 0x10);
    int32_t num_elems = reader.read_or<int32_t>(reader.module_base() + off + 0x1C);
    if (!MemoryReader::is_valid_ptr(objs_ptr) || num_elems <= 0 || num_elems > 500000)
      continue;

    constexpr int32_t kBatch = 512;
    struct RawFUObjectItem {
      uintptr_t obj;
      int32_t flags;
      int32_t cluster;
      int32_t serial;
      int32_t pad;
    };
    std::vector<RawFUObjectItem> items(kBatch);
    int32_t limit = std::min<int32_t>(num_elems, 65536);
    for (int32_t base = 0; base < limit; base += kBatch) {
      int32_t count = std::min<int32_t>(kBatch, limit - base);
      if (!reader.read_bytes(objs_ptr + static_cast<size_t>(base) * sizeof(RawFUObjectItem),
                             items.data(),
                             static_cast<size_t>(count) * sizeof(RawFUObjectItem))) {
        continue;
      }
      for (int32_t i = 0; i < count; ++i) {
        uintptr_t obj = items[i].obj;
        if (!MemoryReader::is_valid_ptr(obj))
          continue;
        uintptr_t vp = reader.read_or<uintptr_t>(obj + pubgm_offsets::kEngineGameViewport);
        if (!MemoryReader::is_valid_ptr(vp))
          continue;
        uintptr_t w = reader.read_or<uintptr_t>(vp + pubgm_offsets::kViewportWorld);
        if (validate_uworld(reader, w)) {
          g_cached_uengine_addr = obj;
          return w;
        }
      }
    }
  }
  return 0;
}

static bool read_camera_pov(const MemoryReader &reader, uintptr_t uworld,
                            CameraPOV &out_pov, uintptr_t *out_local_pawn) {
  if (!MemoryReader::is_valid_ptr(uworld))
    return false;
  uintptr_t net_driver = reader.read_or<uintptr_t>(uworld + pubgm_offsets::kNetDriver);
  if (!MemoryReader::is_valid_ptr(net_driver))
    return false;
  uintptr_t conn = reader.read_or<uintptr_t>(net_driver + pubgm_offsets::kServerConnection);
  if (!MemoryReader::is_valid_ptr(conn))
    return false;
  uintptr_t pc = reader.read_or<uintptr_t>(conn + pubgm_offsets::kNetPlayerController);
  if (!MemoryReader::is_valid_ptr(pc))
    return false;

  if (out_local_pawn) {
    *out_local_pawn = reader.read_or<uintptr_t>(pc + pubgm_offsets::kControllerPawn);
  }

  uintptr_t cam_mgr = reader.read_or<uintptr_t>(pc + pubgm_offsets::kPlayerCameraManager);
  if (!MemoryReader::is_valid_ptr(cam_mgr))
    return false;

  if (!reader.read(cam_mgr + pubgm_offsets::kCameraCachePOV, out_pov))
    return false;

  return std::isfinite(out_pov.fov) && out_pov.fov > 1.0f && out_pov.fov < 179.0f;
}

inline bool world_to_screen_pov(const Vec3 &world, const CameraPOV &pov,
                                float screen_w, float screen_h,
                                Vec2 &out_screen) noexcept {
  constexpr float kDegToRad = 3.14159265358979323846f / 180.0f;
  float rad_p = pov.rotation.x * kDegToRad;
  float rad_y = pov.rotation.y * kDegToRad;
  float rad_r = pov.rotation.z * kDegToRad;

  float sp = std::sinf(rad_p), cp = std::cosf(rad_p);
  float sy = std::sinf(rad_y), cy = std::cosf(rad_y);
  float sr = std::sinf(rad_r), cr = std::cosf(rad_r);

  Vec3 axis_x{cp * cy, cp * sy, sp};
  Vec3 axis_y{sr * sp * cy - cr * sy, sr * sp * sy + cr * cy, -sr * cp};
  Vec3 axis_z{-(cr * sp * cy + sr * sy), cy * sr - cr * sp * sy, cr * cp};

  Vec3 delta{world.x - pov.location.x, world.y - pov.location.y, world.z - pov.location.z};
  float tx = delta.x * axis_y.x + delta.y * axis_y.y + delta.z * axis_y.z;
  float ty = delta.x * axis_z.x + delta.y * axis_z.y + delta.z * axis_z.z;
  float tz = delta.x * axis_x.x + delta.y * axis_x.y + delta.z * axis_x.z;

  if (tz < 1.0f || !std::isfinite(tz))
    return false;

  float half_w = screen_w * 0.5f;
  float half_h = screen_h * 0.5f;
  float tan_half_fov = std::tanf(pov.fov * 0.5f * kDegToRad);
  if (tan_half_fov <= 0.001f)
    return false;

  out_screen.x = half_w + tx * (half_w / tan_half_fov) / tz;
  out_screen.y = half_h - ty * (half_w / tan_half_fov) / tz;
  return std::isfinite(out_screen.x) && std::isfinite(out_screen.y);
}

/**
 * Traverses UWorld -> PersistentLevel -> Actors TArray and populates
 * players/items.
 */
void read_ue4_actors(const MemoryReader &reader, const Vec3 &local_pos,
                     std::vector<PlayerEntity> &out_players,
                     std::vector<WorldItemEntity> &out_items) {
  out_players.clear();
  out_items.clear();
  if (!reader.is_attached()) {
    return;
  }

  uintptr_t uworld = resolve_uworld(reader);
  if (!MemoryReader::is_valid_ptr(uworld))
    return;

  CameraPOV pov{};
  uintptr_t local_pawn = 0;
  bool has_pov = read_camera_pov(reader, uworld, pov, &local_pawn);
  Vec3 ref_pos = has_pov ? pov.location : local_pos;
  int32_t local_team = MemoryReader::is_valid_ptr(local_pawn)
                           ? reader.read_or<int32_t>(local_pawn + pubgm_offsets::kPlayerTeamId, -1)
                           : -1;

  uintptr_t level =
      reader.read_or<uintptr_t>(uworld + pubgm_offsets::kPersistentLevel);
  if (!MemoryReader::is_valid_ptr(level))
    return;

  uintptr_t actors_ptr =
      reader.read_or<uintptr_t>(level + pubgm_offsets::kActorArray);
  int32_t actor_count =
      reader.read_or<int32_t>(level + pubgm_offsets::kActorCount);
  if (!MemoryReader::is_valid_ptr(actors_ptr) || actor_count <= 0 ||
      actor_count > 4096) {
    return;
  }

  std::vector<uintptr_t> actor_ptrs(static_cast<size_t>(actor_count));
  if (!reader.read_bytes(actors_ptr, actor_ptrs.data(),
                         actor_ptrs.size() * sizeof(uintptr_t))) {
    return;
  }

  for (uintptr_t actor : actor_ptrs) {
    if (!MemoryReader::is_valid_ptr(actor) || actor == local_pawn)
      continue;

    float health = reader.read_or<float>(actor + pubgm_offsets::kPlayerHealth, -1.0f);
    float health_max = reader.read_or<float>(actor + pubgm_offsets::kPlayerHealthMax, -1.0f);
    if (!std::isfinite(health) || health <= 0.0f || health_max <= 0.0f || health_max > 500.0f)
      continue;

    uint8_t is_dead = reader.read_or<uint8_t>(actor + pubgm_offsets::kPlayerDead, 0);
    if (is_dead != 0)
      continue;

    int32_t team_id = reader.read_or<int32_t>(actor + pubgm_offsets::kPlayerTeamId, 0);
    if (local_team >= 0 && team_id == local_team)
      continue;

    uintptr_t root =
        reader.read_or<uintptr_t>(actor + pubgm_offsets::kRootComponent);
    if (!MemoryReader::is_valid_ptr(root))
      continue;

    Vec3 pos = reader.read_or<Vec3>(root + pubgm_offsets::kRelativeLocation);
    if (!std::isfinite(pos.x) || !std::isfinite(pos.y) || !std::isfinite(pos.z))
      continue;

    float dx = pos.x - ref_pos.x;
    float dy = pos.y - ref_pos.y;
    float dz = pos.z - ref_pos.z;
    float dist_m = std::sqrt(dx * dx + dy * dy + dz * dz) * 0.01f;
    if (dist_m < 0.5f || dist_m > 1000.0f)
      continue;

    PlayerEntity p{};
    p.address = actor;
    p.world_pos = pos;
    p.head_pos = {pos.x, pos.y, pos.z + 75.0f};
    p.velocity = reader.read_or<Vec3>(root + pubgm_offsets::kComponentVelocity);
    p.health = health;
    p.max_health = health_max;
    p.team_id = team_id;
    p.is_bot = reader.read_or<uint8_t>(actor + pubgm_offsets::kPlayerIsAI, 0) != 0;
    p.is_knocked = reader.read_or<float>(actor + pubgm_offsets::kNearDeathBreath, 100.0f) < 100.0f;
    p.distance = dist_m;
    out_players.push_back(std::move(p));
  }
}

static uintptr_t g_locked_target_addr = 0;

bool find_best_aim_target(const ModConfig &cfg, const MemoryReader &reader,
                          const std::vector<PlayerEntity> &players,
                          float screen_w, float screen_h, Vec2 &out_target_2d) {
  if (!cfg.enableaimbot || !reader.is_attached()) {
    g_locked_target_addr = 0;
    return false;
  }

  uintptr_t uworld = resolve_uworld(reader);
  CameraPOV pov{};
  if (!MemoryReader::is_valid_ptr(uworld) || !read_camera_pov(reader, uworld, pov, nullptr)) {
    return false;
  }

  float best_dist = cfg.aimbotfov;
  bool found = false;
  uintptr_t best_addr = 0;
  float cx = screen_w * 0.5f;
  float cy = screen_h * 0.5f;

  auto compute_aim_point = [&](const PlayerEntity &p) -> Vec3 {
    Vec3 base = (cfg.aimbot_hitbox == 0)
                    ? p.head_pos
                    : (cfg.aimbot_hitbox == 1)
                          ? Vec3{p.world_pos.x, p.world_pos.y, p.world_pos.z + 45.0f}
                          : p.world_pos;
    if (cfg.aimprediction) {
      constexpr float kBulletSpeed = 88000.0f; // ~880 m/s in UE4 cm/s
      float travel_t = (p.distance * 100.0f) / kBulletSpeed;
      base.x += p.velocity.x * travel_t;
      base.y += p.velocity.y * travel_t;
      base.z += p.velocity.z * travel_t;
    }
    return base;
  };

  // Auto lock: sticky target while alive and inside FOV
  if (cfg.autolock && g_locked_target_addr != 0) {
    for (const auto &p : players) {
      if (p.address != g_locked_target_addr || p.health <= 0.0f)
        continue;
      if (cfg.skipknocked && p.is_knocked)
        break;
      if (cfg.skipinvisible && !p.is_visible)
        break;
      Vec2 aim_2d{};
      if (world_to_screen_pov(compute_aim_point(p), pov, screen_w, screen_h, aim_2d)) {
        float d = std::hypot(aim_2d.x - cx, aim_2d.y - cy);
        if (d <= cfg.aimbotfov * 1.25f) {
          out_target_2d = aim_2d;
          return true;
        }
      }
      break;
    }
    g_locked_target_addr = 0;
  }

  for (const auto &p : players) {
    if (p.health <= 0.0f)
      continue;
    if (cfg.skipbots && p.is_bot)
      continue;
    if (cfg.skipknocked && p.is_knocked)
      continue;
    if (cfg.skipinvisible && !p.is_visible)
      continue;
    if (cfg.limitaimdistance && p.distance > cfg.maxaimdistance)
      continue;

    Vec2 aim_2d{};
    if (!world_to_screen_pov(compute_aim_point(p), pov, screen_w, screen_h, aim_2d))
      continue;

    float d = std::hypot(aim_2d.x - cx, aim_2d.y - cy);
    if (d < best_dist) {
      best_dist = d;
      out_target_2d = aim_2d;
      best_addr = p.address;
      found = true;
    }
  }
  if (found && cfg.autolock) {
    g_locked_target_addr = best_addr;
  }
  return found;
}

void render_esp_and_menu(ModConfig &cfg, const MemoryReader &reader,
                         float screen_w, float screen_h,
                         const std::vector<PlayerEntity> &players,
                         const std::vector<WorldItemEntity> &items) {
#ifdef HAS_IMGUI
  ImDrawList *draw = ImGui::GetBackgroundDrawList();

  // 1. Aimbot FOV Circle & Aimbot Draw (Target Line / Separate Target Bone)
  if (cfg.enableaimbot && cfg.aimcircle) {
    draw->AddCircle(ImVec2(screen_w * 0.5f, screen_h * 0.5f), cfg.aimbotfov,
                    cfg.aimbotfovcolor, 64, 1.5f);
  }
  if (cfg.enableaimbot) {
    Vec2 aim_target_2d{};
    if (find_best_aim_target(cfg, reader, players, screen_w, screen_h, aim_target_2d)) {
      draw->AddLine(ImVec2(screen_w * 0.5f, screen_h * 0.5f),
                    ImVec2(aim_target_2d.x, aim_target_2d.y),
                    cfg.aimlinecolor, cfg.aimlinethick);
      if (cfg.seperateaimbone) {
        draw->AddCircleFilled(ImVec2(aim_target_2d.x, aim_target_2d.y),
                              4.0f + cfg.aimbonethick, cfg.aimbonecolor);
      }
    }
  }

  // 2. ESP Overlay (when not disabled)
  if (!cfg.disableesp && reader.is_attached()) {
    uintptr_t uworld = resolve_uworld(reader);
    CameraPOV pov{};
    if (MemoryReader::is_valid_ptr(uworld) && read_camera_pov(reader, uworld, pov, nullptr)) {
      int nearby_count = 0;
      for (const auto &p : players) {
        float max_dist =
            p.is_bot ? cfg.botrenderdistance : cfg.playerrenderdistance;
        if (p.distance > max_dist || p.health <= 0.0f)
          continue;
        ++nearby_count;

        Vec2 feet_2d{}, head_2d{};
        if (!world_to_screen_pov(p.world_pos, pov, screen_w, screen_h, feet_2d))
          continue;
        if (!world_to_screen_pov(p.head_pos, pov, screen_w, screen_h, head_2d))
          continue;

        float box_h = std::fabs(feet_2d.y - head_2d.y);
        float box_w = box_h * 0.55f;
        ImU32 col = p.is_bot ? (p.is_visible ? cfg.botvisiblecolor
                                             : cfg.botinvisiblecolor)
                             : (p.is_visible ? cfg.playervisiblecolor
                                             : cfg.playerinvisiblecolor);

        if (cfg.playerbox) {
          draw->AddRect(ImVec2(head_2d.x - box_w * 0.5f, head_2d.y),
                        ImVec2(head_2d.x + box_w * 0.5f, feet_2d.y), col, 0.0f,
                        0, p.is_bot ? cfg.botboxthick : cfg.playerboxthick);
        }

        if (cfg.playerline) {
          draw->AddLine(ImVec2(screen_w * 0.5f, 0.0f),
                        ImVec2(head_2d.x, head_2d.y),
                        p.is_bot ? cfg.botlinecolor : cfg.playerlinecolor,
                        p.is_bot ? cfg.botlinethick : cfg.playerlinethick);
        }

        if (cfg.playerbone) {
          Vec2 chest_2d{(head_2d.x + feet_2d.x) * 0.5f,
                        head_2d.y + box_h * 0.30f};
          Vec2 pelvis_2d{(head_2d.x + feet_2d.x) * 0.5f,
                         head_2d.y + box_h * 0.55f};
          ImU32 bone_col = p.is_bot ? cfg.botbonecolor : cfg.playerbonecolor;
          float bone_thick = p.is_bot ? cfg.botbonethick : cfg.playerbonethick;
          draw->AddLine(ImVec2(head_2d.x, head_2d.y),
                        ImVec2(chest_2d.x, chest_2d.y), bone_col, bone_thick);
          draw->AddLine(ImVec2(chest_2d.x, chest_2d.y),
                        ImVec2(pelvis_2d.x, pelvis_2d.y), bone_col, bone_thick);
          draw->AddLine(ImVec2(chest_2d.x, chest_2d.y),
                        ImVec2(head_2d.x - box_w * 0.35f, pelvis_2d.y),
                        bone_col, bone_thick);
          draw->AddLine(ImVec2(chest_2d.x, chest_2d.y),
                        ImVec2(head_2d.x + box_w * 0.35f, pelvis_2d.y),
                        bone_col, bone_thick);
          draw->AddLine(ImVec2(pelvis_2d.x, pelvis_2d.y),
                        ImVec2(head_2d.x - box_w * 0.25f, feet_2d.y), bone_col,
                        bone_thick);
          draw->AddLine(ImVec2(pelvis_2d.x, pelvis_2d.y),
                        ImVec2(head_2d.x + box_w * 0.25f, feet_2d.y), bone_col,
                        bone_thick);
        }

        if ((p.is_bot ? cfg.bothealth : cfg.playerhealth) &&
            p.max_health > 0.0f) {
          float ratio = p.health / p.max_health;
          if (ratio < 0.0f)
            ratio = 0.0f;
          if (ratio > 1.0f)
            ratio = 1.0f;
          float bar_x = head_2d.x - box_w * 0.5f - 5.0f;
          draw->AddRectFilled(ImVec2(bar_x, head_2d.y),
                              ImVec2(bar_x + 3.0f, feet_2d.y),
                              IM_COL32(0, 0, 0, 180));
          draw->AddRectFilled(ImVec2(bar_x, feet_2d.y - box_h * ratio),
                              ImVec2(bar_x + 3.0f, feet_2d.y),
                              IM_COL32(50, 255, 50, 255));
        }

        if (p.is_bot ? cfg.botdistance : cfg.playerdistance) {
          char buf[128];
          if (p.is_bot) {
            std::snprintf(buf, sizeof(buf), "[AI] %s [%.0fM]", p.name.c_str(),
                          p.distance);
          } else if (cfg.playerteam) {
            std::snprintf(buf, sizeof(buf), "[T%d] %s [%.0fM]", p.team_id,
                          p.name.c_str(), p.distance);
          } else {
            std::snprintf(buf, sizeof(buf), "%s [%.0fM]", p.name.c_str(),
                          p.distance);
          }
          draw->AddText(ImVec2(head_2d.x - box_w * 0.5f, head_2d.y - 16.0f),
                        col, buf);
        }

                if ((p.is_bot ? cfg.botweapon : cfg.playerweapon) && !p.weapon_name.empty()) {
                    char wbuf[96];
                    if ((p.is_bot ? cfg.botweaponammo : cfg.playerweaponammo) && p.weapon_ammo > 0) {
                        std::snprintf(wbuf, sizeof(wbuf), "%s (%d)", p.weapon_name.c_str(), p.weapon_ammo);
                    } else {
                        std::snprintf(wbuf, sizeof(wbuf), "%s", p.weapon_name.c_str());
                    }
                    draw->AddText(ImVec2(head_2d.x - box_w * 0.5f, feet_2d.y + 2.0f),
                                  p.is_bot ? cfg.botweaponcolor : cfg.playerweaponcolor,
                                  wbuf);
                }

                if ((p.is_bot ? cfg.botdirection : cfg.playerdirection)) {
                    Vec3 dir_end{
                        p.head_pos.x + std::cos(p.yaw_rad) * 120.0f,
                        p.head_pos.y + std::sin(p.yaw_rad) * 120.0f,
                        p.head_pos.z
                    };
                    Vec2 dir_2d{};
                    if (world_to_screen_pov(dir_end, pov, screen_w, screen_h, dir_2d)) {
                        draw->AddLine(ImVec2(head_2d.x, head_2d.y), ImVec2(dir_2d.x, dir_2d.y),
                                      p.is_bot ? cfg.botdirectioncolor : cfg.playerdirectioncolor,
                                      p.is_bot ? cfg.botdirectionthick : cfg.playerdirectionthick);
                    }
                }

                if ((p.is_bot ? cfg.botaimstatus : cfg.playeraimstatus) && p.is_aiming_at_me) {
                    draw->AddText(ImVec2(head_2d.x - 32.0f, head_2d.y - 32.0f),
                                  p.is_bot ? cfg.botaimstatuscolor : cfg.playeraimstatuscolor,
                                  "AIMING AT YOU");
                }

        if (cfg.triangleradar &&
            ((p.is_bot && cfg.showbotstriangleradar) ||
             (!p.is_bot && cfg.showplayerstriangleradar))) {
          float cx = screen_w * 0.5f;
          float cy = screen_h * 0.5f;
          float ang = std::atan2(head_2d.y - cy, head_2d.x - cx);
          float r = 130.0f;
          ImVec2 tip(cx + std::cos(ang) * r, cy + std::sin(ang) * r);
          ImVec2 left(cx + std::cos(ang - 0.12f) * (r - 14.0f),
                      cy + std::sin(ang - 0.12f) * (r - 14.0f));
          ImVec2 right(cx + std::cos(ang + 0.12f) * (r - 14.0f),
                       cy + std::sin(ang + 0.12f) * (r - 14.0f));
          draw->AddTriangleFilled(tip, left, right,
                                  p.is_bot ? cfg.bottriangleradarcolor
                                           : cfg.playertriangleradarcolor);
        }
      }

      if (cfg.nearbyenemies && nearby_count > 0) {
        char hdr[64];
        std::snprintf(hdr, sizeof(hdr), "Total Enemies Around You: %d",
                      nearby_count);
        draw->AddText(ImVec2(screen_w * 0.5f - 90.0f, 36.0f),
                      cfg.nearbyenemiescolor, hdr);
      }

      for (const auto &item : items) {
        if (item.is_vehicle && !cfg.drawvehicles)
          continue;
        if (item.is_redzone && !cfg.drawredzonecircle)
          continue;
        if (!item.is_vehicle && !item.is_redzone && !cfg.drawitemsinsideboxes)
          continue;
        Vec2 pos_2d{};
        if (!world_to_screen_pov(item.world_pos, pov, screen_w, screen_h, pos_2d))
          continue;
        char buf[128];
        if (item.is_vehicle && (cfg.vehiclehealth || cfg.vehiclefuel)) {
          std::snprintf(buf, sizeof(buf), "%s [%.0fM] (HP:%.0f F:%.0f)",
                        item.title.c_str(), item.distance, item.vehicle_health,
                        item.vehicle_fuel);
        } else {
          std::snprintf(buf, sizeof(buf), "%s [%.0fM]", item.title.c_str(),
                        item.distance);
        }
        draw->AddText(ImVec2(pos_2d.x, pos_2d.y), item.color, buf);
        if (item.is_redzone) {
          draw->AddCircle(ImVec2(pos_2d.x, pos_2d.y),
                          item.radius > 0.0f ? item.radius : 45.0f,
                          cfg.redzonecolor, 32, 2.0f);
        }
      }
    }
  }

if (cfg.overlayfps) {
  char fps_buf[32];
  std::snprintf(fps_buf, sizeof(fps_buf), "%.0f FPS", ImGui::GetIO().Framerate);
  draw->AddText(ImVec2(16.0f, 16.0f), IM_COL32(0, 255, 128, 255), fps_buf);
}

// 3. ANUBIS | PUBG Mobile ImGui Menu (reconstructed from
// 0x1000974c4..0x10009a764)
if (cfg.menu_visible) {
  ImGui::SetNextWindowSize(ImVec2(480, 360), ImGuiCond_FirstUseEver);
  if (ImGui::Begin("ANUBIS | PUBG Mobile", &cfg.menu_visible,
                   ImGuiWindowFlags_NoCollapse)) {
    ImGui::TextDisabled("* Updated to PUBGM 4.7.0 (Global, KR, VN and TW)");
    if (ImGui::BeginTabBar("##MainTabs")) {
      if (ImGui::BeginTabItem("VisualsTab")) {
        if (ImGui::CollapsingHeader("Player ESP",
                                    ImGuiTreeNodeFlags_DefaultOpen)) {
          ImGui::Checkbox("Player Line", &cfg.playerline);
          ImGui::Checkbox("Player Bone", &cfg.playerbone);
          ImGui::Checkbox("Player Box", &cfg.playerbox);
          ImGui::Checkbox("Player Health", &cfg.playerhealth);
          ImGui::Checkbox("Player Name", &cfg.playername);
          ImGui::Checkbox("Player Distance", &cfg.playerdistance);
          ImGui::Checkbox("Player Weapon", &cfg.playerweapon);
          ImGui::Checkbox("Player Weapon Icon", &cfg.playerweaponicon);
          ImGui::Checkbox("Player Weapon Ammo", &cfg.playerweaponammo);
          ImGui::Checkbox("Player Country", &cfg.playernation);
          ImGui::Checkbox("Player Team ID", &cfg.playerteam);
          ImGui::Checkbox("Player Rotation", &cfg.playerdirection);
          ImGui::Checkbox("Player Aim Status", &cfg.playeraimstatus);
          ImGui::Checkbox("Player Visibility", &cfg.playervisibility);
          ImGui::Checkbox("Ray Tracing Visibility",
                          &cfg.ray_tracing_visibility);
          ImGui::SliderFloat("Render Distance", &cfg.playerrenderdistance,
                             50.0f, 600.0f, "%.0fM");
        }
        if (ImGui::BeginTabItem("AimbotTab")) {
          ImGui::Checkbox("Enable Aimbot", &cfg.enableaimbot);
          ImGui::Checkbox("Breakpoint Silent Aim", &cfg.breakpoint_silent_aim);
          ImGui::Checkbox("Prediction", &cfg.aimprediction);
          ImGui::Checkbox("Recoil Compensation", &cfg.recoilcomp);
          ImGui::Checkbox("Auto lock", &cfg.autolock);
          ImGui::Checkbox("Skip Knocked Enemies", &cfg.skipknocked);
          ImGui::Checkbox("Skip Bots", &cfg.skipbots);
          ImGui::Checkbox("Skip Invisible Enemies", &cfg.skipinvisible);
          ImGui::Checkbox("Limit Aimbot to Max Distance", &cfg.limitaimdistance);
          ImGui::SliderFloat("Aimbot Max Distance:", &cfg.maxaimdistance, 50.0f, 500.0f, "%.0fM");
          ImGui::Checkbox("Draw FOV as Circle", &cfg.aimcircle);
          ImGui::SliderFloat("Aimbot FOV:", &cfg.aimbotfov, 15.0f, 300.0f, "%.0f");
          ImGui::SliderFloat("Aimbot Smooth:", &cfg.aimbotsmooth, 1.0f, 20.0f, "%.1f");
          ImGui::Combo("Aimbot Hitbox:", &cfg.aimbot_hitbox, "Head\0Chest\0Pelvis\0");
          ImGui::Separator();
          ImGui::Text("Aimbot Draw");
          ImGui::Checkbox("Draw Line to Target Bone", &cfg.seperateaimbone);
          ImGui::SliderFloat("##BulletTrackLineThickness", &cfg.aimlinethick, 0.5f, 5.0f, "%.1f");
          ImGui::SliderFloat("##TargetBoneThickness", &cfg.aimbonethick, 1.0f, 8.0f, "%.1f");
          ImGui::EndTabItem();
        }
        if (ImGui::BeginTabItem("MemoryTab")) {
          ImGui::TextColored(ImVec4(1.0f, 0.4f, 0.2f, 1.0f),
                             " - Features carrying Mark means that it's risky or unsafe.");
          ImGui::Checkbox("Remove Weapon Camera Shake", &cfg.nocamshake);
          ImGui::Checkbox("Bolt Action Sniper to Auto", &cfg.autosnipermem);
          ImGui::Checkbox("Unlock Max Graphics Settings", &cfg.maxgraphics);
          ImGui::Checkbox("Unlock Max Frame Rate", &cfg.unlock_max_fps);
          ImGui::Checkbox("Camera Perspective", &cfg.ipadview);
          ImGui::SliderFloat("Camera Distance:", &cfg.camdistance, 0.0f, 200.0f, "%.0f");
          ImGui::SliderFloat("Camera Z:", &cfg.cam_z_pos, -100.0f, 100.0f, "%.0f");
          ImGui::SliderFloat("Field of View Value:", &cfg.ipadviewslider, 70.0f, 130.0f, "%.0f");
          ImGui::EndTabItem();
        }
        if (ImGui::BeginTabItem("SettingsTab")) {
          ImGui::Text("Current Version: 4.7.0\nGame Version: 4.7.0");
          ImGui::Checkbox("Anti Screenshot", &cfg.antiscreenshot);
          ImGui::Checkbox("Text Shadow", &cfg.textborder);
          ImGui::Checkbox("Overlay Framerate", &cfg.overlayfps);
          ImGui::Checkbox("Disable ESP", &cfg.disableesp);
          ImGui::Text("PID: %d | Backend: %d", reader.pid(),
                      static_cast<int>(reader.backend()));
          if (ImGui::Button("Save Settings")) {
            cfg.save_json("settings.cfg");
          }
          ImGui::SameLine();
          if (ImGui::Button("Load Settings")) {
            cfg.load_json("settings.cfg");
          }
          ImGui::EndTabItem();
        }
        ImGui::EndTabItem();
      }
      if (ImGui::BeginTabItem("AimbotTab")) {
        ImGui::Checkbox("Enable Aimbot", &cfg.enableaimbot);
        ImGui::Checkbox("Breakpoint Silent Aim", &cfg.breakpoint_silent_aim);
        ImGui::Checkbox("Prediction", &cfg.aimprediction);
        ImGui::Checkbox("Recoil Compensation", &cfg.recoilcomp);
        ImGui::Checkbox("Auto lock", &cfg.autolock);
        ImGui::Checkbox("Skip Knocked Enemies", &cfg.skipknocked);
        ImGui::Checkbox("Skip Invisible Enemies", &cfg.skipinvisible);
        ImGui::Checkbox("Draw FOV as Circle", &cfg.aimcircle);
        ImGui::SliderFloat("Aimbot FOV:", &cfg.aimbotfov, 15.0f, 300.0f,
                           "%.0f");
        ImGui::SliderFloat("Aimbot Smooth:", &cfg.aimbotsmooth, 1.0f, 20.0f,
                           "%.1f");
        ImGui::Combo("Aimbot Hitbox:", &cfg.aimbot_hitbox, "Head\0Chest\0");
        ImGui::EndTabItem();
      }
      if (ImGui::BeginTabItem("MemoryTab")) {
        ImGui::TextColored(ImVec4(1.0f, 0.4f, 0.2f, 1.0f),
                           "Risky / Unsafe memory features:");
        ImGui::Checkbox("Remove Weapon Camera Shake", &cfg.nocamshake);
        ImGui::Checkbox("Bolt Action Sniper to Auto", &cfg.autosnipermem);
        ImGui::Checkbox("Unlock Max Graphics Settings", &cfg.maxgraphics);
        ImGui::Checkbox("Unlock Max Frame Rate", &cfg.unlock_max_fps);
        ImGui::Checkbox("Camera Perspective (iPad View)", &cfg.ipadview);
        ImGui::SliderFloat("Field of View Value:", &cfg.ipadviewslider, 70.0f,
                           130.0f, "%.0f");
        ImGui::EndTabItem();
      }
      if (ImGui::BeginTabItem("Settings")) {
        ImGui::Checkbox("Anti Screenshot", &cfg.antiscreenshot);
        ImGui::Checkbox("Disable ESP", &cfg.disableesp);
        ImGui::Text("PID: %d | Backend: %d", reader.pid(),
                    static_cast<int>(reader.backend()));
        if (ImGui::Button("Save settings.cfg")) {
          cfg.save_json("settings.cfg");
        }
        ImGui::SameLine();
        if (ImGui::Button("Load settings.cfg")) {
          cfg.load_json("settings.cfg");
        }
        ImGui::EndTabItem();
      }
      ImGui::EndTabBar();
    }
  }
  ImGui::End();
}
#else
  (void)cfg;
  (void)reader;
  (void)screen_w;
  (void)screen_h;
  (void)players;
  (void)items;
#endif
}

} // namespace re_tempmail
