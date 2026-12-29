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

/**
 * PUBGM 4.7.0 offsets inside the 31 CustomVM-virtualized functions (__RTCODE
 * 0x100f70000..0x103108000). FILL: resolve via Frida Interceptor on
 * MemoryReader::read_bytes or __RTCODE devirtualization.
 */
namespace pubgm_offsets {
constexpr uintptr_t kGWorld = 0x0; // FILL: ShadowTrackerEx UWorld/GWorld
constexpr uintptr_t kGNames = 0x0; // FILL: FNamePool / GNames
constexpr uintptr_t kPersistentLevel = 0x0; // FILL: UWorld::PersistentLevel
constexpr uintptr_t kActorArray = 0x0; // FILL: ULevel::Actors (TArray<AActor*>)
constexpr uintptr_t kActorCount = 0x8; // TArray::Count
constexpr uintptr_t kRootComponent = 0x0; // FILL: AActor::RootComponent
constexpr uintptr_t kRelativeLocation =
    0x0; // FILL: USceneComponent::RelativeLocation
constexpr uintptr_t kPlayerHealth = 0x0; // FILL: ASTExtraCharacter::Health
constexpr uintptr_t kPlayerTeamId = 0x0; // FILL: ASTExtraCharacter::TeamID
constexpr uintptr_t kPlayerIsAI = 0x0;   // FILL: ASTExtraCharacter::bIsAI
constexpr uintptr_t kViewMatrix =
    0x0; // FILL: PlayerCameraManager / ViewProjection
constexpr uintptr_t kSilentAimHook =
    0x0; // FILL: BreakpointSilentAim target instruction VA
} // namespace pubgm_offsets

inline bool world_to_screen(const Vec3 &world, const Matrix4x4 &view_proj,
                            float screen_w, float screen_h,
                            Vec2 &out_screen) noexcept {
  const float *m = view_proj.m;
  float w = m[3] * world.x + m[7] * world.y + m[11] * world.z + m[15];
  if (w < 0.01f || !std::isfinite(w)) {
    return false;
  }

  float x = m[0] * world.x + m[4] * world.y + m[8] * world.z + m[12];
  float y = m[1] * world.x + m[5] * world.y + m[9] * world.z + m[13];

  float inv_w = 1.0f / w;
  out_screen.x = (screen_w * 0.5f) + (x * inv_w) * (screen_w * 0.5f);
  out_screen.y = (screen_h * 0.5f) - (y * inv_w) * (screen_h * 0.5f);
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
  if (!reader.is_attached() || pubgm_offsets::kGWorld == 0 ||
      pubgm_offsets::kActorArray == 0) {
    return;
  }

  uintptr_t uworld =
      reader.read_or<uintptr_t>(reader.module_base() + pubgm_offsets::kGWorld);
  if (!MemoryReader::is_valid_ptr(uworld))
    return;

  uintptr_t level =
      reader.read_or<uintptr_t>(uworld + pubgm_offsets::kPersistentLevel);
  if (!MemoryReader::is_valid_ptr(level))
    return;

  uintptr_t actors_ptr =
      reader.read_or<uintptr_t>(level + pubgm_offsets::kActorArray);
  int32_t actor_count = reader.read_or<int32_t>(
      level + pubgm_offsets::kActorArray + pubgm_offsets::kActorCount);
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
    if (!MemoryReader::is_valid_ptr(actor))
      continue;
    uintptr_t root =
        reader.read_or<uintptr_t>(actor + pubgm_offsets::kRootComponent);
    if (!MemoryReader::is_valid_ptr(root))
      continue;

    Vec3 pos = reader.read_or<Vec3>(root + pubgm_offsets::kRelativeLocation);
    if (!std::isfinite(pos.x) || !std::isfinite(pos.y) || !std::isfinite(pos.z))
      continue;

    float dx = pos.x - local_pos.x;
    float dy = pos.y - local_pos.y;
    float dz = pos.z - local_pos.z;
    float dist_m = std::sqrt(dx * dx + dy * dy + dz * dz) * 0.01f;

    // Actor classification via FName (kGNames) -> STExtraPlayerCharacter /
    // Vehicle / PickUp / Grenade / AirAttackBomb
    PlayerEntity p{};
    p.address = actor;
    p.world_pos = pos;
    p.head_pos = {pos.x, pos.y, pos.z + 75.0f};
    p.health = (pubgm_offsets::kPlayerHealth != 0)
                   ? reader.read_or<float>(actor + pubgm_offsets::kPlayerHealth,
                                           100.0f)
                   : 100.0f;
    p.team_id =
        (pubgm_offsets::kPlayerTeamId != 0)
            ? reader.read_or<int32_t>(actor + pubgm_offsets::kPlayerTeamId, 0)
            : 0;
    p.is_bot = (pubgm_offsets::kPlayerIsAI != 0)
                   ? (reader.read_or<uint8_t>(
                          actor + pubgm_offsets::kPlayerIsAI, 0) != 0)
                   : false;
    p.distance = dist_m;
    if (p.health > 0.0f) {
      out_players.push_back(std::move(p));
    }
  }
}

static uintptr_t g_locked_target_addr = 0;

bool find_best_aim_target(const ModConfig &cfg, const MemoryReader &reader,
                          const std::vector<PlayerEntity> &players,
                          float screen_w, float screen_h, Vec2 &out_target_2d) {
  if (!cfg.enableaimbot || !reader.is_attached() ||
      pubgm_offsets::kViewMatrix == 0) {
    g_locked_target_addr = 0;
    return false;
  }

  Matrix4x4 vp{};
  if (!reader.read(reader.module_base() + pubgm_offsets::kViewMatrix, vp)) {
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
      if (world_to_screen(compute_aim_point(p), vp, screen_w, screen_h, aim_2d)) {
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
    if (!world_to_screen(compute_aim_point(p), vp, screen_w, screen_h, aim_2d))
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
  if (!cfg.disableesp && reader.is_attached() &&
      pubgm_offsets::kViewMatrix != 0) {
    Matrix4x4 vp{};
    if (reader.read(reader.module_base() + pubgm_offsets::kViewMatrix, vp)) {
      int nearby_count = 0;
      for (const auto &p : players) {
        float max_dist =
            p.is_bot ? cfg.botrenderdistance : cfg.playerrenderdistance;
        if (p.distance > max_dist || p.health <= 0.0f)
          continue;
        ++nearby_count;

        Vec2 feet_2d{}, head_2d{};
        if (!world_to_screen(p.world_pos, vp, screen_w, screen_h, feet_2d))
          continue;
        if (!world_to_screen(p.head_pos, vp, screen_w, screen_h, head_2d))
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
                    if (world_to_screen(dir_end, vp, screen_w, screen_h, dir_2d)) {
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
        if (!world_to_screen(item.world_pos, vp, screen_w, screen_h, pos_2d))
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
