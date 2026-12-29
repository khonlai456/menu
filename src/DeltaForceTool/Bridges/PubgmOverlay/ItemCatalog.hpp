#pragma once

#include <array>
#include <cstdint>
#include <string_view>

namespace re_tempmail {

enum class LootCategory {
    AssaultRifles,
    SniperRifles,
    DMR,
    SMG,
    Shotguns,
    LMG,
    Melee,
    Grenades,
    Attachments,
    Ammunition,
    Equipments,
    Consumables,
    OtherItems,
    Vehicles
};

struct CatalogEntry {
    std::string_view name;
    LootCategory category;
};

// Reconstructed from TEA-decrypted strings at 0x100069f54..0x1000799e4
inline constexpr std::array<CatalogEntry, 108> kLootAndVehicleCatalog = {{
    // Vehicles (0x10006a2a0..0x10006cfdc)
    {"Motorcycle", LootCategory::Vehicles},
    {"Sidecar Motorcycle", LootCategory::Vehicles},
    {"Mini Bus", LootCategory::Vehicles},
    {"Pickup (Open Top)", LootCategory::Vehicles},
    {"Pickup (Closed Top)", LootCategory::Vehicles},
    {"UAZ (Closed Top)", LootCategory::Vehicles},
    {"UAZ (Open Top)", LootCategory::Vehicles},
    {"Mirado (Closed Top)", LootCategory::Vehicles},
    {"Mirado (Open Top)", LootCategory::Vehicles},
    {"Snowmobile", LootCategory::Vehicles},
    {"Snowbike", LootCategory::Vehicles},
    {"Snowboard", LootCategory::Vehicles},
    {"Helicopter UH-60", LootCategory::Vehicles},
    {"Motor Glider", LootCategory::Vehicles},
    {"Monster Truck", LootCategory::Vehicles},
    {"Coupe RB", LootCategory::Vehicles},
    {"Zima UAZ", LootCategory::Vehicles},
    {"2-Seat Bike", LootCategory::Vehicles},
    {"Mountain Bike", LootCategory::Vehicles},
    {"Velociraptor", LootCategory::Vehicles},
    {"Pterosaur", LootCategory::Vehicles},
    {"Shop Bus", LootCategory::Vehicles},
    {"Pico Bus", LootCategory::Vehicles},
    {"Hovercraft", LootCategory::Vehicles},

    // Weapons (0x10006df9c..0x1000799e4)
    {"Mk47 Mutant", LootCategory::AssaultRifles},
    {"Honey Badger", LootCategory::AssaultRifles},
    {"ASM Abakan AR", LootCategory::AssaultRifles},
    {"Mosin Nagant Sniper Rifle", LootCategory::SniperRifles},
    {"PP-19 Bizon", LootCategory::SMG},
    {"Thompson SMG", LootCategory::SMG},
    {"Skorpion", LootCategory::SMG},
    {"Vector-XT", LootCategory::SMG},
    {"Dual MP7", LootCategory::SMG},
    {"Sawed-off", LootCategory::Shotguns},
    {"M1014 Shotgun", LootCategory::Shotguns},
    {"MG3 Light Machine Gun", LootCategory::LMG},
    {"Desert Eagle", LootCategory::OtherItems},
    {"Crossbow", LootCategory::OtherItems},
    {"Tactical Crossbow", LootCategory::OtherItems},
    {"Flare Gun", LootCategory::OtherItems},
    {"M79 Smoke Grenade Launcher", LootCategory::OtherItems},
    {"Stun Gun", LootCategory::OtherItems},
    {"Welding Gun", LootCategory::OtherItems},
    {"TR-2A Air Gun", LootCategory::OtherItems},

    // Ammunition
    {".300 Magnum", LootCategory::Ammunition},
    {"12 Gauge", LootCategory::Ammunition},
    {"Fire Bolt", LootCategory::Ammunition},
    {"Smoke Ammo", LootCategory::Ammunition},

    // Attachments & Scopes
    {"Flash Hider (AR)", LootCategory::Attachments},
    {"Compensator (AR)", LootCategory::Attachments},
    {"Suppressor (AR)", LootCategory::Attachments},
    {"Muzzle Brake (AR)", LootCategory::Attachments},
    {"Flash Hider (SMG)", LootCategory::Attachments},
    {"Compensator (SMG)", LootCategory::Attachments},
    {"Muzzle Brake (SMG)", LootCategory::Attachments},
    {"Suppressor (SMG, Pistols)", LootCategory::Attachments},
    {"Flash Hider (Snipers)", LootCategory::Attachments},
    {"Compensator (Snipers)", LootCategory::Attachments},
    {"Suppressor (Snipers)", LootCategory::Attachments},
    {"Muzzle Brake (Snipers)", LootCategory::Attachments},
    {"Tactical Stock (Rifles, SMG)", LootCategory::Attachments},
    {"Stock (Micro UZI)", LootCategory::Attachments},
    {"Cheek pad (Snipers)", LootCategory::Attachments},
    {"Duckbill (Shotguns)", LootCategory::Attachments},
    {"Choke (SG)", LootCategory::Attachments},
    {"Extended Quickdraw Mag (Snipers)", LootCategory::Attachments},
    {"Extended Mag (Snipers)", LootCategory::Attachments},
    {"Quickdraw Mag (Snipers)", LootCategory::Attachments},
    {"Extended Quickdraw Mag (AR)", LootCategory::Attachments},
    {"Extended Mag (AR)", LootCategory::Attachments},
    {"Quickdraw Mag (AR)", LootCategory::Attachments},
    {"Extended Quickdraw Mag (SMG, Pistols)", LootCategory::Attachments},
    {"Extended Mag (SMG, Pistols)", LootCategory::Attachments},
    {"Quickdraw Mag (SMG, Pistols)", LootCategory::Attachments},
    {"Extended Mag (Machine Guns)", LootCategory::Attachments},
    {"Bullet Loop (Shotguns, Sniper Rifles)", LootCategory::Attachments},
    {"Barrel Extender (SMG)", LootCategory::Attachments},
    {"Barrel Extender (AR, Sniper Rifle)", LootCategory::Attachments},
    {"Full-Auto Mod", LootCategory::Attachments},
    {"Thumb Grip", LootCategory::Attachments},
    {"Laser Sight", LootCategory::Attachments},
    {"Angled Foregrip", LootCategory::Attachments},
    {"Light Grip", LootCategory::Attachments},
    {"Vertical Foregrip", LootCategory::Attachments},
    {"Half Grip", LootCategory::Attachments},
    {"Ergonomic Grip", LootCategory::Attachments},
    {"Red Dot Sight", LootCategory::Attachments},
    {"Holographic Sight", LootCategory::Attachments},
    {"Canted Sight", LootCategory::Attachments},
    {"2x Scope", LootCategory::Attachments},
    {"3x Scope", LootCategory::Attachments},
    {"4x Scope", LootCategory::Attachments},
    {"6x Scope", LootCategory::Attachments},
    {"8x Scope", LootCategory::Attachments},

    // Equipments (Helmets, Vests, Backpacks)
    {"Backpack (Lv. 1) (Green)", LootCategory::Equipments},
    {"Backpack (Lv. 1) (Tan)", LootCategory::Equipments},
    {"Backpack (Lv. 2) (Dark Green)", LootCategory::Equipments},
    {"Backpack (Lv. 2) (Light Green)", LootCategory::Equipments},
    {"Backpack (Lv. 3) (MultiCam Camo)", LootCategory::Equipments},
    {"Backpack (Lv. 3) (Desert Camo)", LootCategory::Equipments},
    {"Police Vest (Lv. 1)", LootCategory::Equipments},
    {"Police Vest (Lv. 2)", LootCategory::Equipments},
    {"Military Vest (Lv. 3)", LootCategory::Equipments},
    {"Motorcycle Helmet (Lv. 1) (Green)", LootCategory::Equipments},
    {"Motorcycle Helmet (Lv. 1) (Grey)", LootCategory::Equipments},
    {"Military Helmet (Lv. 2) (Desert)", LootCategory::Equipments},
    {"Military Helmet (Lv. 2) (Woodland)", LootCategory::Equipments},
    {"Spetsnaz Helmet (Lv. 3)", LootCategory::Equipments},
}};

inline constexpr std::array<std::string_view, 12> kExtraItemsAndGrenades = {{
    "Frag Grenade",
    "Smoke Grenade",
    "Molotov Cocktail",
    "Stun Grenade",
    "Sticky Bomb",
    "Painkiller",
    "Adrenaline Syringe",
    "Energy Drink",
    "First Aid Kit",
    "Bandages",
    "Self AED",
    "Shop Token"
}};

// Reconstructed from 0x1000572c8..0x100067adc (sample country table for Player/AI Country ESP)
inline constexpr std::array<std::string_view, 24> kCountrySampleTable = {{
    "Afghanistan", "Argentina", "Australia", "Azerbaijan", "Bangladesh", "Bulgaria",
    "Cambodia", "Czech Republic", "Hong Kong SAR", "Indonesia", "Kazakhstan", "Malaysia",
    "Netherlands", "New Zealand", "Pakistan", "Philippines", "Portugal", "Saudi Arabia",
    "Singapore", "South Korea", "Sri Lanka", "Switzerland", "Thailand", "United Kingdom"
}};

} // namespace re_tempmail
