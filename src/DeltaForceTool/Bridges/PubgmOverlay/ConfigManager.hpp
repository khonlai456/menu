#pragma once

#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <string>
#include <unordered_map>

namespace re_tempmail {

struct EspCategoryConfig {
    std::string title;
    uint32_t color = 0xFFFFFFFF;
    bool enabled = false;
    int iconid = 0;
    std::string weaponicon;
    std::string itemtype;
    std::string vehicletype;
    float radius = 0.0f;
    float remainingtime = 0.0f;
    float distance = 300.0f;
};

/**
 * Full settings.cfg schema reconstructed from TEA-decrypted strings at 0x100347cf0..0x100354a40.
 */
struct ModConfig {
    bool menu_visible = false;

    // Security / Overlay
    bool antiscreenshot = true;
    bool stream_proof = true;
    bool disableesp = false;
    bool overlayfps = true;
    bool textborder = true;

    // Player ESP
    bool playerbox = true;
    int playerboxtype = 0;
    float playerboxthick = 1.5f;
    uint32_t playerboxcolor = 0xFF00FF80;
    bool playerline = false;
    float playerlinethick = 1.0f;
    uint32_t playerlinecolor = 0xFFFFFFFF;
    bool playerhealth = true;
    int playerhealthbartype = 0;
    bool playerbone = true;
    float playerbonethick = 1.2f;
    uint32_t playerbonecolor = 0xFFFFFFFF;
    bool playerteam = true;
    bool playername = true;
    float playernamefontsize = 13.0f;
    uint32_t playernamecolor = 0xFFFFFFFF;
    bool playernation = false;
    float playernationfontsize = 12.0f;
    uint32_t playernationcolor = 0xFFFFFFFF;
    bool playerdistance = true;
    float playerdistancefontsize = 12.0f;
    uint32_t playerdistancecolor = 0xFFFFFFFF;
    bool playerweapon = true;
    float playerweaponfontsize = 12.0f;
    uint32_t playerweaponcolor = 0xFFFFD700;
    bool playerweaponammo = false;
    bool playerweaponicon = false;
    uint32_t playerweaponiconcolor = 0xFFFFFFFF;
    bool playerdirection = false;
    float playerdirectionthick = 1.5f;
    uint32_t playerdirectioncolor = 0xFFFFFFFF;
    bool playeraimstatus = false;
    float playeraimstatusfontsize = 12.0f;
    uint32_t playeraimstatuscolor = 0xFFFF4040;
    bool playervisibility = true;
    uint32_t playervisiblecolor = 0xFF00FF80;
    uint32_t playerinvisiblecolor = 0xFFFF4040;
    float playerrenderdistance = 350.0f;

    // Bot (AI) ESP
    int typeofbotbox = 0;
    float botboxthick = 1.2f;
    uint32_t botboxcolor = 0xFF00BFFF;
    float botlinethick = 1.0f;
    uint32_t botlinecolor = 0xFF00BFFF;
    bool bothealth = true;
    int bothealthbartype = 0;
    float botbonethick = 1.0f;
    uint32_t botbonecolor = 0xFF00BFFF;
    float botnamefontsize = 12.0f;
    uint32_t botnamecolor = 0xFF00BFFF;
    bool botnation = false;
    bool botdistance = true;
    float botdistancefontsize = 12.0f;
    uint32_t botdistancecolor = 0xFF00BFFF;
    bool botweapon = false;
    float botweaponfontsize = 12.0f;
    uint32_t botweaponcolor = 0xFF00BFFF;
    bool botweaponammo = false;
    bool botweaponicon = false;
    uint32_t botweaponiconcolor = 0xFF00BFFF;
    bool botdirection = false;
    float botdirectionthick = 1.0f;
    uint32_t botdirectioncolor = 0xFF00BFFF;
    bool botaimstatus = false;
    float botaimstatusfontsize = 12.0f;
    uint32_t botaimstatuscolor = 0xFFFF8000;
    bool botvisibility = false;
    uint32_t botvisiblecolor = 0xFF00FF80;
    uint32_t botinvisiblecolor = 0xFF00BFFF;
    float botrenderdistance = 250.0f;

    // Aimbot (Touch + Breakpoint Silent Aim)
    bool enableaimbot = false;
    bool breakpoint_silent_aim = false;
    bool skipknocked = true;
    bool skipbots = false;
    bool skipinvisible = true;
    bool aimcircle = true;
    bool aimprediction = true;
    bool recoilcomp = false;
    bool autolock = false;
    bool limitaimdistance = true;
    float maxaimdistance = 200.0f;
    float aimbotsmooth = 6.0f;
    float aimbotfov = 90.0f;
    uint32_t aimbotfovcolor = 0xA0FFFFFF;
    int aimbot_hitbox = 0; // 0 = Head, 1 = Chest
    bool seperateaimbone = false;
    uint32_t aimlinecolor = 0xFFFF0000;
    uint32_t aimbonecolor = 0xFFFF0000;
    float aimlinethick = 1.5f;
    float aimbonethick = 2.0f;

    // World / Items / Vehicles / Zones / Radar
    bool drawvehicles = false;
    bool drawvehiclesicons = false;
    bool enginestartedvehicles = false;
    bool vehiclefuel = false;
    bool vehiclehealth = false;
    float vehiclesdistance = 400.0f;
    float vehiclesfontsize = 12.0f;
    float carpictransparency = 0.85f;

    bool drawitemsinsideboxes = false;
    bool drawitemscount = false;
    bool drawitemsicons = false;
    float itemsdistance = 100.0f;
    float itemsfontsize = 11.0f;
    float itemspictransparency = 0.85f;

    bool drawnextzone = false;
    float nextzonefontsize = 13.0f;
    uint32_t nextzonecolor = 0xFF00FFFF;
    bool nextzoneicon = false;

    bool nearbyenemies = true;
    float nearbyenemiesfontsize = 15.0f;
    uint32_t nearbyenemiescolor = 0xFFFF4040;

    bool triangleradar = false;
    bool showplayerstriangleradar = true;
    bool showbotstriangleradar = false;
    uint32_t playertriangleradarcolor = 0xFFFF0000;
    uint32_t bottriangleradarcolor = 0xFF00BFFF;

    bool redzoneprediction = false;
    bool drawredzoneicon = false;
    bool drawredzonecircle = false;
    uint32_t redzonecolor = 0x80FF0000;
    float redzonecircle1 = 0.0f;
    float redzonecircle2 = 0.0f;
    float redzonefontsize = 12.0f;
    uint32_t redzonetrailcolor = 0xFFFF0000;

    bool drawwarnings = true;
    bool drawwarningsicon = false;
    bool drawwarningsradius = false;
    float warningsfontsize = 13.0f;

    // Fight mode
    bool fightmode = false;
    bool vehiclesfightmode = false;
    bool fightmode2 = false;
    int fightmodelevel = 0;
    int fightmodekey = 0;

    // Memory / Risky features (off by default)
    bool nospread = false;
    bool nocamshake = false;
    bool autosnipermem = false;
    bool ipadview = false;
    float ipadviewslider = 90.0f;
    float camdistance = 0.0f;
    float cam_z_pos = 0.0f;
    bool maxgraphics = false;
    bool unlock_max_fps = false;
    bool ray_tracing_visibility = false;

    std::unordered_map<std::string, EspCategoryConfig> categories;

    bool save_json(const std::string& path) const;
    bool load_json(const std::string& path);
};

inline bool ModConfig::save_json(const std::string& path) const {
    std::ofstream ofs(path, std::ios::trunc);
    if (!ofs.is_open()) return false;
    ofs << "{\n"
        << "  \"antiscreenshot\": " << (antiscreenshot ? "true" : "false") << ",\n"
        << "  \"stream_proof\": " << (stream_proof ? "true" : "false") << ",\n"
        << "  \"disableesp\": " << (disableesp ? "true" : "false") << ",\n"
        << "  \"overlayfps\": " << (overlayfps ? "true" : "false") << ",\n"
        << "  \"textborder\": " << (textborder ? "true" : "false") << ",\n"
        << "  \"playerbox\": " << (playerbox ? "true" : "false") << ",\n"
        << "  \"playerline\": " << (playerline ? "true" : "false") << ",\n"
        << "  \"playerbone\": " << (playerbone ? "true" : "false") << ",\n"
        << "  \"playerhealth\": " << (playerhealth ? "true" : "false") << ",\n"
        << "  \"playerdistance\": " << (playerdistance ? "true" : "false") << ",\n"
        << "  \"playerweapon\": " << (playerweapon ? "true" : "false") << ",\n"
        << "  \"playerteam\": " << (playerteam ? "true" : "false") << ",\n"
        << "  \"playervisibility\": " << (playervisibility ? "true" : "false") << ",\n"
        << "  \"playerrenderdistance\": " << playerrenderdistance << ",\n"
        << "  \"bothealth\": " << (bothealth ? "true" : "false") << ",\n"
        << "  \"botdistance\": " << (botdistance ? "true" : "false") << ",\n"
        << "  \"botrenderdistance\": " << botrenderdistance << ",\n"
        << "  \"enableaimbot\": " << (enableaimbot ? "true" : "false") << ",\n"
        << "  \"breakpoint_silent_aim\": " << (breakpoint_silent_aim ? "true" : "false") << ",\n"
        << "  \"skipknocked\": " << (skipknocked ? "true" : "false") << ",\n"
        << "  \"skipbots\": " << (skipbots ? "true" : "false") << ",\n"
        << "  \"skipinvisible\": " << (skipinvisible ? "true" : "false") << ",\n"
        << "  \"aimcircle\": " << (aimcircle ? "true" : "false") << ",\n"
        << "  \"aimprediction\": " << (aimprediction ? "true" : "false") << ",\n"
        << "  \"recoilcomp\": " << (recoilcomp ? "true" : "false") << ",\n"
        << "  \"autolock\": " << (autolock ? "true" : "false") << ",\n"
        << "  \"aimbotfov\": " << aimbotfov << ",\n"
        << "  \"aimbotsmooth\": " << aimbotsmooth << ",\n"
        << "  \"drawvehicles\": " << (drawvehicles ? "true" : "false") << ",\n"
        << "  \"triangleradar\": " << (triangleradar ? "true" : "false") << ",\n"
        << "  \"nearbyenemies\": " << (nearbyenemies ? "true" : "false") << ",\n"
        << "  \"ray_tracing_visibility\": " << (ray_tracing_visibility ? "true" : "false") << "\n"
        << "}\n";
    return ofs.good();
}

inline bool ModConfig::load_json(const std::string& path) {
    std::ifstream ifs(path);
    if (!ifs.is_open()) return false;
    std::string content((std::istreambuf_iterator<char>(ifs)), std::istreambuf_iterator<char>());
    auto parse_bool = [&](const char* key, bool& dst) {
        std::string pat = std::string("\"") + key + "\":";
        auto pos = content.find(pat);
        if (pos == std::string::npos) return;
        auto val = content.find_first_not_of(" \t", pos + pat.size());
        if (val != std::string::npos) {
            dst = content.compare(val, 4, "true") == 0;
        }
    };
    auto parse_float = [&](const char* key, float& dst) {
        std::string pat = std::string("\"") + key + "\":";
        auto pos = content.find(pat);
        if (pos == std::string::npos) return;
        auto val = content.find_first_not_of(" \t", pos + pat.size());
        if (val != std::string::npos) {
            dst = std::strtof(content.c_str() + val, nullptr);
        }
    };
    parse_bool("antiscreenshot", antiscreenshot);
    parse_bool("stream_proof", stream_proof);
    parse_bool("disableesp", disableesp);
    parse_bool("overlayfps", overlayfps);
    parse_bool("textborder", textborder);
    parse_bool("playerbox", playerbox);
    parse_bool("playerline", playerline);
    parse_bool("playerbone", playerbone);
    parse_bool("playerhealth", playerhealth);
    parse_bool("playerdistance", playerdistance);
    parse_bool("playerweapon", playerweapon);
    parse_bool("playerteam", playerteam);
    parse_bool("playervisibility", playervisibility);
    parse_float("playerrenderdistance", playerrenderdistance);
    parse_bool("bothealth", bothealth);
    parse_bool("botdistance", botdistance);
    parse_float("botrenderdistance", botrenderdistance);
    parse_bool("enableaimbot", enableaimbot);
    parse_bool("breakpoint_silent_aim", breakpoint_silent_aim);
    parse_bool("skipknocked", skipknocked);
    parse_bool("skipbots", skipbots);
    parse_bool("skipinvisible", skipinvisible);
    parse_bool("aimcircle", aimcircle);
    parse_bool("aimprediction", aimprediction);
    parse_bool("recoilcomp", recoilcomp);
    parse_bool("autolock", autolock);
    parse_float("aimbotfov", aimbotfov);
    parse_float("aimbotsmooth", aimbotsmooth);
    parse_bool("drawvehicles", drawvehicles);
    parse_bool("triangleradar", triangleradar);
    parse_bool("nearbyenemies", nearbyenemies);
    parse_bool("ray_tracing_visibility", ray_tracing_visibility);
    return true;
}

} // namespace re_tempmail
