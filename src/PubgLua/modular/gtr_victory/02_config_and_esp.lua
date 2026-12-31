_G.LexusConfig = _G.LexusConfig or {}
_G.LexusConfig.IpadView = _G.LexusConfig.IpadView or false
_G.LexusState = _G.LexusState or {}
_G.LexusState.CustomTextData = _G.LexusState.CustomTextData or {}
_G.LexusState.CustomTextData.IpadViewFOV = _G.LexusState.CustomTextData.IpadViewFOV or 120
_G.LexusConfig = _G.LexusConfig or {}
if _G.LexusConfig.ModEmote == nil then
  _G.LexusConfig.ModEmote = false
end
if _G.LexusConfig.SkinOpenLink == nil then
  _G.LexusConfig.SkinOpenLink = false
end
if _G.LexusConfig.ModSkin == nil then
  _G.LexusConfig.ModSkin = false
end
if _G.LexusConfig.SkinDeadBox == nil then
  _G.LexusConfig.SkinDeadBox = false
end
if _G.LexusConfig.SkinAttachment == nil then
  _G.LexusConfig.SkinAttachment = false
end
if _G.LexusConfig.KillMessage == nil then
  _G.LexusConfig.KillMessage = false
end
if _G.LexusConfig.KillCountUI == nil then
  _G.LexusConfig.KillCountUI = false
end
if _G.LexusConfig.UnlockXSuit == nil then
  _G.LexusConfig.UnlockXSuit = true
end
if _G.LexusConfig.HideHelmet == nil then
  _G.LexusConfig.HideHelmet = false
end
if _G.LexusConfig.HideBackpack == nil then
  _G.LexusConfig.HideBackpack = false
end
if _G.LexusConfig.HideArmor == nil then
  _G.LexusConfig.HideArmor = false
end
if _G.LexusConfig.LobbySkinSync == nil then
  _G.LexusConfig.LobbySkinSync = true
end
if _G.LexusConfig.ModGrenade == nil then
  _G.LexusConfig.ModGrenade = true
end
if _G.LexusConfig.ModInspect == nil then
  _G.LexusConfig.ModInspect = true
end
if _G.LexusConfig.ModWingman == nil then
  _G.LexusConfig.ModWingman = true
end
if _G.LexusConfig.SkinOptionOpen == nil then
  _G.LexusConfig.SkinOptionOpen = false
end
if _G.LexusConfig.SkinEnable_Suit == nil then
  _G.LexusConfig.SkinEnable_Suit = false
end
if _G.LexusConfig.SkinEnable_Top == nil then
  _G.LexusConfig.SkinEnable_Top = false
end
if _G.LexusConfig.SkinEnable_Gloves == nil then
  _G.LexusConfig.SkinEnable_Gloves = false
end
if _G.LexusConfig.SkinEnable_Bottom == nil then
  _G.LexusConfig.SkinEnable_Bottom = false
end
if _G.LexusConfig.SkinEnable_Shoes == nil then
  _G.LexusConfig.SkinEnable_Shoes = false
end
if _G.LexusConfig.SkinEnable_Bag == nil then
  _G.LexusConfig.SkinEnable_Bag = false
end
if _G.LexusConfig.SkinEnable_Helmet == nil then
  _G.LexusConfig.SkinEnable_Helmet = false
end
if _G.LexusConfig.SkinEnable_Parachute == nil then
  _G.LexusConfig.SkinEnable_Parachute = false
end
if _G.LexusConfig.SkinEnable_M416 == nil then
  _G.LexusConfig.SkinEnable_M416 = false
end
if _G.LexusConfig.SkinEnable_AKM == nil then
  _G.LexusConfig.SkinEnable_AKM = false
end
if _G.LexusConfig.SkinEnable_SCAR == nil then
  _G.LexusConfig.SkinEnable_SCAR = false
end
if _G.LexusConfig.SkinEnable_M762 == nil then
  _G.LexusConfig.SkinEnable_M762 = false
end
if _G.LexusConfig.SkinEnable_AUG == nil then
  _G.LexusConfig.SkinEnable_AUG = false
end
if _G.LexusConfig.SkinEnable_UMP == nil then
  _G.LexusConfig.SkinEnable_UMP = false
end
if _G.LexusConfig.SkinEnable_UZI == nil then
  _G.LexusConfig.SkinEnable_UZI = false
end
if _G.LexusConfig.SkinEnable_Groza == nil then
  _G.LexusConfig.SkinEnable_Groza = false
end
if _G.LexusConfig.SkinEnable_S12K == nil then
  _G.LexusConfig.SkinEnable_S12K = false
end
if _G.LexusConfig.SkinEnable_DBS == nil then
  _G.LexusConfig.SkinEnable_DBS = false
end
if _G.LexusConfig.SkinEnable_Dacia == nil then
  _G.LexusConfig.SkinEnable_Dacia = false
end
if _G.LexusConfig.SkinEnable_UAZ == nil then
  _G.LexusConfig.SkinEnable_UAZ = false
end
if _G.LexusConfig.SkinEnable_Coupe == nil then
  _G.LexusConfig.SkinEnable_Coupe = false
end
if _G.LexusConfig.SkinEnable_Buggy == nil then
  _G.LexusConfig.SkinEnable_Buggy = false
end
if _G.LexusConfig.SkinEnable_Mirado == nil then
  _G.LexusConfig.SkinEnable_Mirado = false
end
_G.LexusState = _G.LexusState or {}
_G.LexusState.CustomTextData = _G.LexusState.CustomTextData or {}
local g_HackShooterVIP_GetLocalPlayer = function()
  local ok, GDP = pcall(require, "GameLua.GameCore.Data.GameplayData")
  if not ok or not GDP then
    return nil
  end
  local player = GDP.GetPlayerCharacter()
  if player and slua.isValid(player) then
    return player
  end
  return nil
end
local g_HackShooterVIP_ApplyiPadView = function()
  local player = g_HackShooterVIP_GetLocalPlayer()
  if not player then
    return
  end
  local cam = player.ThirdPersonCameraComponent
  if not cam or not slua.isValid(cam) then
    return
  end
  if player.bIsWeaponAiming then
    return
  end
  if _G.LexusConfig.IpadView then
    local targetFOV = _G.LexusState.CustomTextData.IpadViewFOV or 120
    if cam.FieldOfView ~= targetFOV then
      cam.FieldOfView = targetFOV
    end
  elseif cam.FieldOfView ~= 90 then
    cam.FieldOfView = 90
  end
end
local g_HackShooterVIP_ESPOptionDefaults = {
  Name = false,
  Line = false,
  Box = false,
  Health = false,
  Distance = false,
  Skeleton = false,
  Weapon = false,
  Nation = false,
  ItemESP = true,
  ItemDist = 60,
  GrenadeAlert = true,
  VehicleESP = false,
  BoxESP = false,
  Counter = false,
  Radar = false
}
_G.g_HackShooterVIP_ESPOptions = _G.g_HackShooterVIP_ESPOptions or {}
for k, v in pairs(g_HackShooterVIP_ESPOptionDefaults) do
  if _G.g_HackShooterVIP_ESPOptions[k] == nil then
    _G.g_HackShooterVIP_ESPOptions[k] = v
  end
end
local g_HackShooterVIP_ESPSettingsFile = "VICTORY_ESP_settings.lua"
local g_HackShooterVIP_ESPSettingsPaths = function()
  local paths = {
    "//storage/emulated/0/Android/data/com.tencent.ig/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/SaveGames/" .. g_HackShooterVIP_ESPSettingsFile,
    "//storage/emulated/0/Android/data/com.vng.pubgmobile/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/SaveGames/" .. g_HackShooterVIP_ESPSettingsFile,
    "//storage/emulated/0/Android/data/com.pubg.krmobile/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/SaveGames/" .. g_HackShooterVIP_ESPSettingsFile,
    "//storage/emulated/0/Android/data/com.rekoo.pubgm/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/SaveGames/" .. g_HackShooterVIP_ESPSettingsFile,
    "//storage/emulated/0/Android/data/com.pubg.imobile/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/SaveGames/" .. g_HackShooterVIP_ESPSettingsFile,
    "//storage/emulated/0/Android/data/com.krafton.bgmilite/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/SaveGames/" .. g_HackShooterVIP_ESPSettingsFile,
    "//storage/emulated/0/Android/data/com.tencent.igfit/files/UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/SaveGames/" .. g_HackShooterVIP_ESPSettingsFile,
    "Documents/ShadowTrackerExtra/Saved/SaveGames/" .. g_HackShooterVIP_ESPSettingsFile,
    "ShadowTrackerExtra/Saved/SaveGames/" .. g_HackShooterVIP_ESPSettingsFile,
    g_HackShooterVIP_ESPSettingsFile
  }
  local home
  pcall(function()
    if os and os.getenv then
      home = os.getenv("HOME")
    end
  end)
  if type(home) == "string" and home ~= "" then
    table.insert(paths, 1, home .. "/Documents/ShadowTrackerExtra/Saved/SaveGames/" .. g_HackShooterVIP_ESPSettingsFile)
  end
  return paths
end
local g_HackShooterVIP_ESPWriteSettings = function(path, payload)
  local atomic = os and type(os.rename) == "function"
  local target = atomic and path .. ".tmp" or path
  local opened, file = pcall(io.open, target, "w")
  if not opened or not file then
    return false, "Open failed: " .. target
  end
  local closed = false
  local ok, err = pcall(function()
    local result, reason = file:write(payload)
    assert(result, reason or "Settings write failed")
    if file.flush then
      local flushed, why = file:flush()
      assert(flushed, why or "Settings flush failed")
    end
    local result, reason = file:close()
    closed = true
    assert(result, reason or "Settings close failed")
  end)
  if not closed then
    pcall(function()
      file:close()
    end)
  end
  if ok and atomic then
    local called, result, reason = pcall(os.rename, target, path)
    ok = called and result ~= nil and result ~= false
    if ok then
    end
    err = reason or result or "Settings rename failed"
  end
  if not ok and atomic and os.remove then
    pcall(os.remove, target)
  end
  return ok, err, atomic
end
local g_HackShooterVIP_ESPLoadedSettingsPath
local g_HackShooterVIP_ESPLoadSettings = function()
  if not io or type(io.open) ~= "function" then
    return false
  end
  local paths = g_HackShooterVIP_ESPSettingsPaths()
  local content
  for _, path in ipairs(paths) do
    local ok, f = pcall(io.open, path, "r")
    if ok and f then
      do
        local rok, text = pcall(function()
          return f:read("*a")
        end)
        pcall(function()
          f:close()
        end)
        if rok and type(text) == "string" and text ~= "" then
          content = text
          g_HackShooterVIP_ESPLoadedSettingsPath = path
          break
        end
      end
    end
  end
  if not content then
    return false
  end
  for k, defVal in pairs(g_HackShooterVIP_ESPOptionDefaults) do
    if type(defVal) == "number" then
      local num = tonumber(content:match(k .. "%s*=%s*(%-?%d+%.?%d*)"))
      if num then _G.g_HackShooterVIP_ESPOptions[k] = num end
    else
      local v = content:match(k .. "%s*=%s*(true)") or content:match(k .. "%s*=%s*(false)")
      if v then
        _G.g_HackShooterVIP_ESPOptions[k] = v == "true"
      end
    end
  end
  return true
end
g_HackShooterVIP_ESPLoadSettings()
local g_HackShooterVIP_EnsureHackMenu
do
  local VERSION = "LunarSettings.V9.6.LastPage.NoV1NoWall"
  local runtime = function()
    local state = _G.LunarNativeSettingsRuntime
    if type(state) ~= "table" then
      state = {}
      _G.LunarNativeSettingsRuntime = state
    end
    return state
  end
  local member = function(object, key)
    if object == nil then
      return nil
    end
    local ok, value = pcall(function()
      return object[key]
    end)
    if ok then
      return value
    end
  end
  local loadTable = function(name)
    local ok, value = pcall(require, name)
    if not ok then
      if package and package.loaded and type(package.loaded[name]) ~= "table" then
        package.loaded[name] = nil
      end
      error(name .. ": " .. tostring(value), 0)
    end
    assert(type(value) == "table", name .. ": SETTINGS_MODULE_NOT_READY")
    return value
  end
  local register = function(catalog, page)
    if type(catalog) ~= "table" or type(page) ~= "table" then
      return false
    end
    if catalog[#catalog] == page then
      local duplicate = false
      for i = 1, #catalog - 1 do
        if type(catalog[i]) == "table" and catalog[i].Key == "HackMenu" then
          duplicate = true
          break
        end
      end
      if not duplicate then
        return true
      end
    end
    for i = #catalog, 1, -1 do
      local entry = catalog[i]
      if type(entry) == "table" and entry.Key == "HackMenu" then
        table.remove(catalog, i)
      end
    end
    catalog[#catalog + 1] = page
    return true
  end
  local looksLikeCatalog = function(value, allowEmpty)
    if type(value) ~= "table" then
      return false
    end
    local first = value[1]
    if type(first) == "table" and first.Key ~= nil then
      return true
    end
    return allowEmpty and next(value) == nil
  end
  local isMainSettings = function(config)
    local key
    if type(config) == "string" then
      key = config
    else
      key = member(config, "keyName") or member(config, "KeyName") or member(config, "key") or member(config, "Key")
    end
    if key == nil then
      return false
    end
    local lower = string.lower(tostring(key))
    return lower:find("setting_main", 1, true) ~= nil and lower:find("custom", 1, true) == nil
  end
  local injectShowCatalog = function(manager, config, args, count)
    local actual, first = config, 1
    if config == manager then
      actual, first = args[1], 2
    end
    if not isMainSettings(actual) then
      return
    end
    local state = runtime()
    if not state.Page then
      return
    end
    state.LastShowUIInjected = false
    for i = first, count do
      if looksLikeCatalog(args[i], false) then
        state.LastShowUIInjected = register(args[i], state.Page)
        state.LastShowUICatalogIndex = i
        break
      end
    end
    if not state.LastShowUIInjected and looksLikeCatalog(args[first], true) then
      state.LastShowUIInjected = register(args[first], state.Page)
      state.LastShowUICatalogIndex = first
    end
  end
  local installManagers = function(state)
    local managers = {}
    local add = function(manager)
      if manager == nil then
        return
      end
      for _, current in ipairs(managers) do
        if current == manager then
          return
        end
      end
      managers[#managers + 1] = manager
    end
    add(_G.UIManager)
    local ok, loaded = pcall(loadTable, "client.slua_ui_framework.manager")
    if ok then
      add(loaded)
      state.ManagerModuleError = nil
    else
      state.ManagerModuleError = tostring(loaded)
    end
    local count = 0
    for _, manager in ipairs(managers) do
      local show = member(manager, "ShowUI")
      if type(show) == "function" then
        local record = member(manager, "__LunarSettingsUIHook")
        if type(record) ~= "table" or record.Version ~= VERSION or record.Wrapper ~= show then
          local baseShow = show
          if type(record) == "table" and record.Wrapper == show and type(record.Original) == "function" then
            baseShow = record.Original
          end
          record = {Version = VERSION, Original = baseShow}

          function record.Wrapper(config, ...)
            local current = runtime()
            if not current.Initializing and type(current.Ensure) == "function" then
              pcall(current.Ensure)
            end
            local args, n = {
              ...
            }, select("#", ...)
            injectShowCatalog(manager, config, args, n)
            return record.Original(config, (table.unpack or unpack)(args, 1, n))
          end

          manager.ShowUI = record.Wrapper
          manager.__LunarSettingsUIHook = record
        end
        count = count + 1
      end
    end
    state.Managers = managers
    state.HookCount = count
    state.HookInstalled = 0 < count
    return state.HookInstalled
  end
  local restoreAliases = function(state, aliases)
    for _, manager in ipairs(state.Managers or {}) do
      local config = member(manager, "UI_Config")
      if config then
        for _, key in ipairs({"Switcher", "Slider"}) do
          if type(aliases[key]) ~= "table" then
            local value = member(config, "Setting_Option_" .. key)
            if type(value) == "table" then
              aliases[key] = value
            end
          end
        end
      end
    end
  end
  local syncModeCatalogs = function(state)
    local names = {
      "GameLua.Mod.BaseMod.Client.Config.SettingCatalog",
      "GameLua.Mod.D350.Client.Config.SettingCatalog",
      "GameLua.Mod.PlanPH.Client.Config.SettingCatalog"
    }
    for i, name in ipairs(names) do
      local catalog = package and package.loaded and package.loaded[name]
      if type(catalog) ~= "table" and i == 1 then
        local ok, value = pcall(loadTable, name)
        if ok then
          catalog = value
          state.ModeCatalogError = nil
        else
          state.ModeCatalogError = tostring(value)
        end
      end
      if type(catalog) == "table" then
        register(catalog, state.Page)
      end
    end
  end
  _G.HackShooterPlayerSpeedConfig = _G.HackShooterPlayerSpeedConfig or {
    SpeedHack = false,
    SpeedPercent = 150,
    ServerSync = false,
    SyncInterval = 0.25,
    SyncMethod = "Attribute",
    Randomize = true,
    RandomRange = 0.15
  }
  _G.HackShooterPlayerSpeedState = _G.HackShooterPlayerSpeedState or {
    active = false,
    timer = nil,
    modifyId = nil,
    currentChar = nil,
    syncTimer = 0,
    lastPos = nil,
    lastVel = nil,
    currentSpeed = 150
  }
  do
    local RemoveSpeedModify = function(char)
      if not slua.isValid(char) or not char.AttrModifyComp then
        return
      end
      if _G.HackShooterPlayerSpeedState.modifyId then
        pcall(function()
          char.AttrModifyComp:RemoveModifyItemFromCache(_G.HackShooterPlayerSpeedState.modifyId)
        end)
        _G.HackShooterPlayerSpeedState.modifyId = nil
      end
    end
    local ApplySpeedModify = function(char)
      if not slua.isValid(char) or not char.AttrModifyComp then
        return
      end
      RemoveSpeedModify(char)
      local base = _G.HackShooterPlayerSpeedConfig.SpeedPercent or 150
      local finalSpeed = base
      if _G.HackShooterPlayerSpeedConfig.Randomize then
        local variation = 1.0 + math.random() * 2 * _G.HackShooterPlayerSpeedConfig.RandomRange - _G.HackShooterPlayerSpeedConfig.RandomRange
        finalSpeed = base * variation
        if finalSpeed < 100 then
          finalSpeed = 100
        end
        if 500 < finalSpeed then
          finalSpeed = 500
        end
      end
      _G.HackShooterPlayerSpeedState.currentSpeed = finalSpeed
      local rate = finalSpeed / 100.0 - 1.0
      pcall(function()
        _G.HackShooterPlayerSpeedState.modifyId = char.AttrModifyComp:AddModifyItemAndCache("SpeedRate", 0, rate, true, char, false)
      end)
    end
    local DoServerSync = function(char)
      if not _G.HackShooterPlayerSpeedConfig.ServerSync then
        return
      end
      if not char or not slua.isValid(char) then
        return
      end
      pcall(function()
        local cm = char.CharacterMovement or char.STCharacterMovement
        if not slua.isValid(cm) then
          return
        end
        local pos = char:K2_GetActorLocation()
        if not pos then
          return
        end
        local pc = char:GetPlayerControllerSafety()
        if not slua.isValid(pc) then
          return
        end
        if _G.HackShooterPlayerSpeedConfig.SyncMethod == "Attribute" and char.ForceNetUpdate then
          char:ForceNetUpdate()
        end
      end)
    end
    local UpdateSpeedHack = function()
      if not _G.HackShooterPlayerSpeedConfig.SpeedHack then
        return
      end
      local pc = slua_GameFrontendHUD and slua_GameFrontendHUD:GetPlayerController()
      if not slua.isValid(pc) then
        return
      end
      local char = pc:GetPlayerCharacterSafety()
      if not slua.isValid(char) then
        return
      end
      if _G.HackShooterPlayerSpeedState.currentChar ~= char then
        if _G.HackShooterPlayerSpeedState.currentChar then
          RemoveSpeedModify(_G.HackShooterPlayerSpeedState.currentChar)
        end
        _G.HackShooterPlayerSpeedState.currentChar = char
      end
      ApplySpeedModify(char)
      if _G.HackShooterPlayerSpeedConfig.ServerSync then
        local dt = 0.033
        _G.HackShooterPlayerSpeedState.syncTimer = (_G.HackShooterPlayerSpeedState.syncTimer or 0) + dt
        if _G.HackShooterPlayerSpeedState.syncTimer >= _G.HackShooterPlayerSpeedConfig.SyncInterval then
          _G.HackShooterPlayerSpeedState.syncTimer = 0
          DoServerSync(char)
        end
      end
    end

    function SetHackShooterPlayerSpeed(enabled)
      _G.HackShooterPlayerSpeedConfig.SpeedHack = enabled
      if enabled then
        if _G.HackShooterPlayerSpeedState.timer then
          return
        end
        _G.HackShooterPlayerSpeedState.active = true
        _G.HackShooterPlayerSpeedState.syncTimer = 0
        local pc = slua_GameFrontendHUD and slua_GameFrontendHUD:GetPlayerController()
        if slua.isValid(pc) and pc.AddGameTimer then
          _G.HackShooterPlayerSpeedState.timer = pc:AddGameTimer(0.2, true, UpdateSpeedHack)
        end
      else
        _G.HackShooterPlayerSpeedState.active = false
        if _G.HackShooterPlayerSpeedState.timer then
          local pc = slua_GameFrontendHUD and slua_GameFrontendHUD:GetPlayerController()
          if slua.isValid(pc) and pc.RemoveGameTimer then
            pc:RemoveGameTimer(_G.HackShooterPlayerSpeedState.timer)
          end
          _G.HackShooterPlayerSpeedState.timer = nil
        end
        if _G.HackShooterPlayerSpeedState.currentChar then
          RemoveSpeedModify(_G.HackShooterPlayerSpeedState.currentChar)
          _G.HackShooterPlayerSpeedState.currentChar = nil
        end
      end
    end

    function SetHackShooterPlayerSpeedPercent(val)
      _G.HackShooterPlayerSpeedConfig.SpeedPercent = val
      if _G.HackShooterPlayerSpeedConfig.SpeedHack and _G.HackShooterPlayerSpeedState.currentChar then
        ApplySpeedModify(_G.HackShooterPlayerSpeedState.currentChar)
      end
    end
  end
  local buildPage = function(F, AliasMap, sliderReady)
    local featureState = function()
      return _G.LunarFeatures
    end
    local value = function(c, v)
      if v == nil then
        return c
      end
      return v
    end
    local espAll = function()
      return {
        Key = "LunarV2_All",
        UI = AliasMap.Switcher,
        Text = "Bật/Tắt Tất Cả ESP",
        LunarBulk = true,
        SwitcherText = {"All On", "All Off"},
        EventType = F.ESPSettingsEventType,
        EventID = F.ESPSettingsEventID,
        GetFunc = function()
          return featureState().GetESPAll(2)
        end,
        SetFunc = function(c, v)
          return featureState().SetESPAll(2, value(c, v))
        end
      }
    end
    local espSwitch = function(key, label)
      return {
        Key = "HackShooterVIPESP_" .. key,
        UI = AliasMap.Switcher,
        Text = label,
        EventType = F.ESPSettingsEventType,
        EventID = F.ESPSettingsEventID,
        GetFunc = function()
          return _G.g_HackShooterVIP_ESPOptions[key] == true
        end,
        SetFunc = function(c, v)
          local val = value(c, v)
          local on = val == true or val == 1
          if _G.g_HackShooterVIP_ESPOptions then
            _G.g_HackShooterVIP_ESPOptions[key] = on
          end
          local fs = featureState()
          if fs and fs.SetESP then
            pcall(fs.SetESP, 2, key, val)
          end
          if _G.g_HackShooterVIP_HackShooterVIPShotESPForceRefresh then
            pcall(_G.g_HackShooterVIP_HackShooterVIPShotESPForceRefresh)
          end
          return true
        end
      }
    end
    local V2 = {
      espAll(),
      espSwitch("Name", "ESP Tên"),
      espSwitch("Line", "ESP Đường Kẻ"),
      espSwitch("Box", "ESP Khung Hộp"),
      espSwitch("Health", "ESP Thanh Máu"),
      espSwitch("Distance", "ESP Khoảng Cách"),
      espSwitch("Skeleton", "ESP Khung Xương"),
      espSwitch("Weapon", "ESP Vũ Khí"),
      espSwitch("Nation", "ESP Cờ Quốc Gia"),
      espSwitch("ItemESP", "ESP Vật Phẩm (Item)"),
      espSwitch("GrenadeAlert", "Cảnh Báo Bom / Lửa"),
      espSwitch("VehicleESP", "ESP Xe Cộ"),
      espSwitch("BoxESP", "ESP Thông Tin Hòm Xác"),
      {
        Key = "LunarV2_ItemDist",
        UI = AliasMap.Slider,
        Text = "Khoảng Cách Item (m)",
        Min = 10,
        Max = 100,
        GetFunc = function()
          return tonumber(_G.g_HackShooterVIP_ESPOptions and _G.g_HackShooterVIP_ESPOptions.ItemDist) or 80
        end,
        SetFunc = function(c, v)
          local val = math.max(10, math.min(100, math.floor((tonumber(value(c, v)) or 80) + 0.5)))
          if _G.g_HackShooterVIP_ESPOptions then
            _G.g_HackShooterVIP_ESPOptions.ItemDist = val
          end
          return true
        end
      },
      espSwitch("Counter", "Đếm Địch / Bot"),
      espSwitch("Radar", "Bản Đồ Radar")
    }
    local Other = {
      {
        Key = "LunarIpad",
        UI = AliasMap.Switcher,
        Text = "Góc Nhìn iPad",
        ExpandIndex = 0,
        GetFunc = function()
          return _G.LexusConfig.IpadView
        end,
        SetFunc = function(c, v)
          featureState().SetIpad(value(c, v))
          return true
        end
      },
      {
        Key = "LunarAim",
        UI = AliasMap.Switcher,
        Text = "Tự Ngắm V1",
        ExpandIndex = 0,
        EventType = F.AimSettingsEventType,
        EventID = F.AimSettingsEventID,
        GetFunc = function()
          return featureState().Settings.AimEnabled
        end,
        SetFunc = function(c, v)
          featureState().SetAim(value(c, v))
          return true
        end
      },
      {
        Key = "LunarAutoHeadshot",
        UI = AliasMap.Switcher,
        Text = "Tự Động Bắn Đầu",
        ExpandIndex = 0,
        GetFunc = function()
          return featureState().Settings.AutoHeadshotEnabled == true
        end,
        SetFunc = function(c, v)
          local state = featureState()
          state.Settings.AutoHeadshotEnabled = value(c, v) == true or value(c, v) == 1
          if state.MarkDirty then
            state.MarkDirty(true)
          end
          if state.Wake then
            state.Wake()
          end
          return true
        end
      },
      {
        Key = "LunarBulletTrack",
        UI = AliasMap.Switcher,
        Text = "Đạn Đuổi (Bullet Track)",
        ExpandIndex = 0,
        GetFunc = function()
          return featureState().Settings.BulletTrackEnabled == true
        end,
        SetFunc = function(c, v)
          featureState().SetBulletTrack(value(c, v))
          return true
        end
      }
    }
    local rangeItem = function(key, label, lo, hi, parent, get, set)
      return {
        Key = key,
        UI = AliasMap.Slider,
        Text = label,
        Min = lo,
        Max = hi,
        ExpandHandle = parent,
        GetFunc = function()
          return get()
        end,
        SetFunc = function(c, v)
          featureState()[set](value(c, v))
          featureState().Save(true)
          return true
        end
      }
    end
    Other[#Other + 1] = {
      Key = "LunarBulletTrackDistance",
      UI = AliasMap.Switcher,
      Text = "Ưu Tiên Khoảng Cách",
      ExpandIndex = 0,
      GetFunc = function()
        return featureState().Settings.BulletTrackDistancePriority == true
      end,
      SetFunc = function(c, v)
        local state = featureState()
        state.Settings.BulletTrackDistancePriority = value(c, v) == true or value(c, v) == 1
        state.MarkDirty(true)
        return true
      end
    }
    Other[#Other + 1] = {
      Key = "LunarBulletTrackVisibility",
      UI = AliasMap.Switcher,
      Text = "Kiểm Tra Vật Cản Đạn",
      ExpandIndex = 0,
      GetFunc = function()
        return featureState().Settings.BulletTrackVisibility ~= false
      end,
      SetFunc = function(c, v)
        local state = featureState()
        state.Settings.BulletTrackVisibility = value(c, v) == true or value(c, v) == 1
        state.MarkDirty(true)
        return true
      end
    }
    if sliderReady then
      Other[#Other + 1] = rangeItem("LunarBulletTrackLock", "Phạm Vi Khóa Đạn", 20, 100, "LunarBulletTrack", function()
        return featureState().Settings.BulletTrackSize
      end, "SetBulletTrackSize")
    end
    if sliderReady then
      table.insert(Other, 2, rangeItem("LunarIpadFOV", "Góc Nhìn FOV iPad", 90, 120, "LunarIpad", function()
        return featureState().Settings.IpadFOV
      end, "SetIpadFOV"))
    end
    if sliderReady then
      Other[#Other + 1] = rangeItem("LunarAimSpeed", "Tốc Độ Ngắm", 100, 120, "LunarAim", function()
        return featureState().Settings.AimSpeed
      end, "SetAimSpeed")
    end
    Other[#Other + 1] = {
      Key = "LunarAimTarget",
      UI = AliasMap.Switcher,
      Text = "Mục Tiêu Ngắm",
      ExpandHandle = "LunarAim",
      SwitcherText = {
        "Đầu",
        "Thân",
        "Chân"
      },
      SwitcherValue = {
        1,
        2,
        3
      },
      GetFunc = function()
        return featureState().Settings.AimTarget
      end,
      SetFunc = function(c, v)
        featureState().SetAimTarget(value(c, v))
        return true
      end
    }
    local CharacterTools = {
      {
        Key = "HackShooterQuickGiveUp",
        UI = AliasMap.Switcher,
        Text = "Gục Tự Kết Liễu Nhanh",
        GetFunc = function()
          return _G.HackShooterQuickGiveUpEnabled == true
        end,
        SetFunc = function(c, v)
          _G.HackShooterQuickGiveUpEnabled = value(c, v) == true or value(c, v) == 1
          return true
        end
      }
    }
    local SkinStack = {
      {
        Key = "HackShooterModEmote",
        UI = AliasMap.Switcher,
        Text = "Mở Khóa Tất Cả Hành Động VIP",
        GetFunc = function()
          return _G.LexusConfig.ModEmote == true
        end,
        SetFunc = function(c, v)
          _G.LexusConfig.ModEmote = v == true or v == 1
          return true
        end
      },
      {
        Key = "HackShooterOriginalSkin",
        UI = AliasMap.Switcher,
        Text = "Skin VIP (Mở Kho Đồ)",
        GetFunc = function()
          return _G.LexusConfig.ModSkin == true
        end,
        SetFunc = function(c, v)
          if _G.LicenseValid ~= true then
            return false
          end
          _G.LexusConfig.ModSkin = v == true or v == 1
          if _G.LexusConfig.ModSkin then
            pcall(function()
              if _G.AddOutfit and _G.AddOutfit.start then
                _G.AddOutfit.start()
              end
            end)
            pcall(function()
              if _G.HackShooterEnableAppearanceResources then
                _G.HackShooterEnableAppearanceResources()
              end
            end)
          end
          return true
        end
      },
      {
        Key = "HackShooterSkinDeadBox",
        UI = AliasMap.Switcher,
        Text = "Skin Hòm Xác",
        GetFunc = function()
          return _G.LexusConfig.SkinDeadBox == true
        end,
        SetFunc = function(c, v)
          _G.LexusConfig.SkinDeadBox = v == true or v == 1
          return true
        end
      },
      {
        Key = "HackShooterSkinAttachment",
        UI = AliasMap.Switcher,
        Text = "Skin Phụ Kiện Súng",
        GetFunc = function()
          return _G.LexusConfig.SkinAttachment == true
        end,
        SetFunc = function(c, v)
          _G.LexusConfig.SkinAttachment = v == true or v == 1
          return true
        end
      },
      {
        Key = "HackShooterKillMessage",
        UI = AliasMap.Switcher,
        Text = "Thông Báo Hạ VIP",
        GetFunc = function()
          return _G.LexusConfig.KillMessage == true
        end,
        SetFunc = function(c, v)
          _G.LexusConfig.KillMessage = v == true or v == 1
          return true
        end
      },
      {
        Key = "HackShooterKillCount",
        UI = AliasMap.Switcher,
        Text = "Đếm Hạ Gục Trên Súng",
        GetFunc = function()
          return _G.LexusConfig.KillCountUI == true
        end,
        SetFunc = function(c, v)
          _G.LexusConfig.KillCountUI = v == true or v == 1
          return true
        end
      },
      {
        Key = "HackShooterUnlockXSuit",
        UI = AliasMap.Switcher,
        Text = "Mở Khóa X-Suit & Súng Nâng Cấp",
        GetFunc = function()
          return _G.LexusConfig.UnlockXSuit ~= false
        end,
        SetFunc = function(c, v)
          _G.LexusConfig.UnlockXSuit = v == true or v == 1
          if _G.LexusConfig.UnlockXSuit and _G.AddOutfit and _G.AddOutfit.applyUnlockXSuitAndUpgrade then
            pcall(_G.AddOutfit.applyUnlockXSuitAndUpgrade)
          end
          return true
        end
      },
      {
        Key = "HackShooterLobbySync",
        UI = AliasMap.Switcher,
        Text = "Đồng Bộ Skin Sảnh & Hồ Sơ",
        GetFunc = function()
          return _G.LexusConfig.LobbySkinSync ~= false
        end,
        SetFunc = function(c, v)
          _G.LexusConfig.LobbySkinSync = v == true or v == 1
          if _G.LexusConfig.LobbySkinSync and _G.AddOutfit and _G.AddOutfit.applyLobbyHomeSync then
            pcall(_G.AddOutfit.applyLobbyHomeSync)
          end
          return true
        end
      },
      {
        Key = "HackShooterModGrenade",
        UI = AliasMap.Switcher,
        Text = "Mod Skin Bom / Khói / Lửa",
        GetFunc = function()
          return _G.LexusConfig.ModGrenade ~= false
        end,
        SetFunc = function(c, v)
          _G.LexusConfig.ModGrenade = v == true or v == 1
          if _G.LexusConfig.ModGrenade and _G.AddOutfit and _G.AddOutfit.applyGrenadeSkins then
            pcall(_G.AddOutfit.applyGrenadeSkins)
          end
          return true
        end
      },
      {
        Key = "HackShooterModInspect",
        UI = AliasMap.Switcher,
        Text = "Mod Soi Súng Trong Trận",
        GetFunc = function()
          return _G.LexusConfig.ModInspect ~= false
        end,
        SetFunc = function(c, v)
          _G.LexusConfig.ModInspect = v == true or v == 1
          if _G.LexusConfig.ModInspect and _G.AddOutfit and _G.AddOutfit.applyWeaponInspectHook then
            pcall(_G.AddOutfit.applyWeaponInspectHook)
          end
          return true
        end
      },
      {
        Key = "HackShooterModWingman",
        UI = AliasMap.Switcher,
        Text = "Mod Bạn Đồng Hành (Pet)",
        GetFunc = function()
          return _G.LexusConfig.ModWingman ~= false
        end,
        SetFunc = function(c, v)
          _G.LexusConfig.ModWingman = v == true or v == 1
          if _G.LexusConfig.ModWingman and _G.AddOutfit and _G.AddOutfit.applyWingmanHook then
            pcall(_G.AddOutfit.applyWingmanHook)
          end
          return true
        end
      },
      {
        Key = "HackShooterHideHelmet",
        UI = AliasMap.Switcher,
        Text = "Ẩn Mũ Trong Trận",
        GetFunc = function()
          return _G.LexusConfig.HideHelmet == true
        end,
        SetFunc = function(c, v)
          _G.LexusConfig.HideHelmet = v == true or v == 1
          if _G.AddOutfit and _G.AddOutfit.applyEquipHide then
            pcall(_G.AddOutfit.applyEquipHide, true)
          end
          return true
        end
      },
      {
        Key = "HackShooterHideBackpack",
        UI = AliasMap.Switcher,
        Text = "Ẩn Balo Trong Trận",
        GetFunc = function()
          return _G.LexusConfig.HideBackpack == true
        end,
        SetFunc = function(c, v)
          _G.LexusConfig.HideBackpack = v == true or v == 1
          if _G.AddOutfit and _G.AddOutfit.applyEquipHide then
            pcall(_G.AddOutfit.applyEquipHide, true)
          end
          return true
        end
      },
      {
        Key = "HackShooterHideArmor",
        UI = AliasMap.Switcher,
        Text = "Ẩn Giáp Trong Trận",
        GetFunc = function()
          return _G.LexusConfig.HideArmor == true
        end,
        SetFunc = function(c, v)
          _G.LexusConfig.HideArmor = v == true or v == 1
          if _G.AddOutfit and _G.AddOutfit.applyEquipHide then
            pcall(_G.AddOutfit.applyEquipHide, true)
          end
          return true
        end
      },
      {
        Key = "HackShooterSkinGuide",
        UI = AliasMap.Switcher,
        Text = "Hướng Dẫn Skin (Link)",
        GetFunc = function()
          return _G.LexusConfig.SkinOpenLink == true
        end,
        SetFunc = function(c, v)
          _G.LexusConfig.SkinOpenLink = v == true or v == 1
          if _G.LexusConfig.SkinOpenLink then
            pcall(function()
              local Web = require("client.slua.logic.url.logic_webview_sdk")
              if Web and Web.OpenURL then
                Web:OpenURL("https://t.me/VICTORY")
              end
            end)
          end
          return true
        end
      }
    }
    local WallStack = {
      {
        Key = "HackShooterWallMain",
        UI = AliasMap.Switcher,
        Text = "Xuyên Tường / Đổi Màu Địch",
        GetFunc = function()
          return _G.LunarFeatures and _G.LunarFeatures.Settings.WallEnabled == true
        end,
        SetFunc = function(c, v)
          return _G.LunarFeatures and _G.LunarFeatures.SetWall(v)
        end
      }
    }
    local WallColors = {
      "Pink",
      "White",
      "Cyan",
      "Green",
      "Yellow",
      "Saffron",
      "Red"
    }
    for _, entry in ipairs({
      {
        "WallVisible",
        "Visible color"
      },
      {
        "WallOccluded",
        "Behind-wall color"
      }
    }) do
      local key, label = entry[1], entry[2]
      WallStack[#WallStack + 1] = {
        Key = "VICTORY" .. key,
        UI = AliasMap.CompactSwitcher or AliasMap.Switcher,
        Text = label,
        SwitcherText = WallColors,
        SwitcherValue = {
          1,
          2,
          3,
          4,
          5,
          6,
          7
        },
        GetFunc = function()
          return _G.LunarFeatures and _G.LunarFeatures.Settings[key] or 1
        end,
        SetFunc = function(c, v)
          return _G.LunarFeatures and _G.LunarFeatures.SetWallColor(key, v or c)
        end
      }
    end
    local StackAimbotV2 = {
      {
        Key = "ModMenu_AT_Ex",
        UI = AliasMap.TitleSwitcher or AliasMap.Switcher,
        Text = "▶ Bật Tự Ngắm V2",
        ExpandIndex = 0,
        GetFunc = function()
          return featureState().GodV2.Config.AimTouchEnable
        end,
        SetFunc = function(c, v)
          return featureState().GodV2.SetEnabled(value(c, v))
        end
      },
      {
        Key = "ModMenu_FovCircle_Main",
        UI = AliasMap.Switcher,
        Text = "▶ Hiện Vòng FOV Aimbot",
        GetFunc = function()
          return featureState().GodV2.Config.EspFovCircle
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Config.EspFovCircle = value(c, v) == true or value(c, v) == 1
          if featureState().Wake then
            featureState().Wake()
          end
          return true
        end
      },
      {
        Key = "ModMenu_FovRadius_Main",
        UI = AliasMap.Slider,
        Text = "Bán Kính Vòng Aim (1-100)",
        Min = 1,
        Max = 100,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchHipFOV or 30
        end,
        SetFunc = function(c, v)
          local val = tonumber(value(c, v)) or 30
          local d = featureState().GodV2.Data
          d.AimTouchHipFOV = val
          d.AimTouchScopeFOV = val
          d.AimTouchSGFOV = val
          d.AimTouchSniperFOV = val
          return true
        end
      },
      {
        Key = "ModMenu_FovColor_Main",
        UI = AliasMap.Slider,
        Text = "Màu Vòng Aim (1-7)",
        Min = 1,
        Max = 7,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchHipFOVColor or 7
        end,
        SetFunc = function(c, v)
          local val = tonumber(value(c, v)) or 7
          local d = featureState().GodV2.Data
          d.AimTouchHipFOVColor = val
          d.AimTouchScopeFOVColor = val
          d.AimTouchSGFOVColor = val
          d.AimTouchSniperFOVColor = val
          return true
        end
      },
      {
        Key = "ModMenu_AimDist_Main",
        UI = AliasMap.Slider,
        Text = "Khoảng Cách Aim (m)",
        Min = 20,
        Max = 500,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchHipDist or 250
        end,
        SetFunc = function(c, v)
          local val = tonumber(value(c, v)) or 250
          local d = featureState().GodV2.Data
          d.AimTouchHipDist = val
          d.AimTouchScopeDist = val
          d.AimTouchSniperDist = val
          d.AimTouchSGDist = math.min(val, 150)
          local x = _G.XthrlenState and _G.XthrlenState.CustomTextData
          if type(x) == "table" then
            x.AimTouchHipDist = val
            x.AimTouchScopeDist = val
            x.AimTouchSniperDist = val
            x.AimTouchSGDist = math.min(val, 150)
          end
          return true
        end
      },
      {
        Key = "ModMenu_AT_Hip_Ex",
        UI = AliasMap.TitleSwitcher or AliasMap.Switcher,
        Text = "▶ Aimbot Bắn Thẳng (Hipfire)",
        ExpandHandle = "ModMenu_AT_Ex",
        ExpandIndex = 0,
        GetFunc = function()
          return featureState().GodV2.Config.AimTouchHipfire
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Config.AimTouchHipfire = value(c, v) == true or value(c, v) == 1
          if featureState().Wake then
            featureState().Wake()
          end
          return true
        end
      },
      {
        Key = "ModMenu_AT_Hip_IgKnock",
        UI = AliasMap.Switcher,
        Text = "Bỏ Qua Địch Đã Gục",
        ExpandHandle = "ModMenu_AT_Hip_Ex",
        GetFunc = function()
          return featureState().GodV2.Config.AimTouchHipIgKnock
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Config.AimTouchHipIgKnock = value(c, v) == true or value(c, v) == 1
          if featureState().Wake then
            featureState().Wake()
          end
          return true
        end
      },
      {
        Key = "ModMenu_AT_Hip_IgBot",
        UI = AliasMap.Switcher,
        Text = "Bỏ Qua Bot",
        ExpandHandle = "ModMenu_AT_Hip_Ex",
        GetFunc = function()
          return featureState().GodV2.Config.AimTouchHipIgBot
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Config.AimTouchHipIgBot = value(c, v) == true or value(c, v) == 1
          if featureState().Wake then
            featureState().Wake()
          end
          return true
        end
      },
      {
        Key = "ModMenu_AT_Hip_Vis",
        UI = AliasMap.Switcher,
        Text = "Kiểm Tra Vật Cản",
        ExpandHandle = "ModMenu_AT_Hip_Ex",
        GetFunc = function()
          return featureState().GodV2.Config.AimTouchHipVisCheck
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Config.AimTouchHipVisCheck = value(c, v) == true or value(c, v) == 1
          if featureState().Wake then
            featureState().Wake()
          end
          return true
        end
      },
      {
        Key = "ModMenu_AT_Hip_Prio",
        UI = AliasMap.Slider,
        Text = "Ưu Tiên (1:Gần Tâm 2:Khoảng Cách 3:Máu)",
        ExpandHandle = "ModMenu_AT_Hip_Ex",
        Min = 1,
        Max = 4,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchHipPrio or 1
        end,
        SetFunc = function(c, v)
          local val = math.floor(value(c, v) + 0.5)
          if val < 1 then
            val = 1
          end
          if 5 < val then
            val = 5
          end
          featureState().GodV2.Data.AimTouchHipPrio = val
          return true
        end
      },
      {
        Key = "ModMenu_AT_Hip_Bone",
        UI = AliasMap.Slider,
        Text = "Vị Trí (1:Đầu 2:Ngực 3:Bụng 4:Hông)",
        ExpandHandle = "ModMenu_AT_Hip_Ex",
        Min = 1,
        Max = 5,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchHipBone or 1
        end,
        SetFunc = function(c, v)
          local val = math.floor(value(c, v) + 0.5)
          if val < 1 then
            val = 1
          end
          if 5 < val then
            val = 5
          end
          featureState().GodV2.Data.AimTouchHipBone = val
          return true
        end
      },
      {
        Key = "ModMenu_AT_Hip_Cond",
        UI = AliasMap.Slider,
        Text = "Kích Hoạt (1:Khi Bắn, 2:Luôn Bật)",
        ExpandHandle = "ModMenu_AT_Hip_Ex",
        Min = 1,
        Max = 2,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchHipCond or 1
        end,
        SetFunc = function(c, v)
          local val = math.floor(value(c, v) + 0.5)
          if val < 1 then
            val = 1
          end
          if 2 < val then
            val = 2
          end
          featureState().GodV2.Data.AimTouchHipCond = val
          return true
        end
      },
      {
        Key = "ModMenu_AT_Hip_Spd",
        UI = AliasMap.Slider,
        Text = "Độ Mượt / Tốc Độ (1-100)",
        ExpandHandle = "ModMenu_AT_Hip_Ex",
        Min = 1,
        Max = 100,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchHipSpeed or 50
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.AimTouchHipSpeed = value(c, v)
          return true
        end
      },
      {
        Key = "ModMenu_AT_Hip_Dist",
        UI = AliasMap.Slider,
        Text = "Giới Hạn Khoảng Cách (1-500m)",
        ExpandHandle = "ModMenu_AT_Hip_Ex",
        Min = 1,
        Max = 100,
        GetFunc = function()
          return math.floor((featureState().GodV2.Data.AimTouchHipDist or 250) / 5)
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.AimTouchHipDist = value(c, v) * 5
          return true
        end
      },
      {
        Key = "ModMenu_AT_Hip_FOV",
        UI = AliasMap.Slider,
        Text = "Bán Kính FOV (1-100)",
        ExpandHandle = "ModMenu_AT_Hip_Ex",
        Min = 1,
        Max = 100,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchHipFOV or 30
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.AimTouchHipFOV = value(c, v)
          return true
        end
      },
      {
        Key = "ModMenu_AT_Hip_FOVColor",
        UI = AliasMap.Slider,
        Text = "Màu Vòng FOV (1-7)",
        ExpandHandle = "ModMenu_AT_Hip_Ex",
        Min = 1,
        Max = 7,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchHipFOVColor or 7
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.AimTouchHipFOVColor = value(c, v)
          return true
        end
      },
      {
        Key = "ModMenu_AT_SG_Ex",
        UI = AliasMap.TitleSwitcher or AliasMap.Switcher,
        Text = "▶ Aimbot Shotgun",
        ExpandHandle = "ModMenu_AT_Ex",
        ExpandIndex = 0,
        GetFunc = function()
          return featureState().GodV2.Config.AimTouchSG
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Config.AimTouchSG = value(c, v) == true or value(c, v) == 1
          if featureState().Wake then
            featureState().Wake()
          end
          return true
        end
      },
      {
        Key = "ModMenu_AT_SG_AutoFire",
        UI = AliasMap.Switcher,
        Text = "Tự Động Bắn",
        ExpandHandle = "ModMenu_AT_SG_Ex",
        GetFunc = function()
          return featureState().GodV2.Config.AimTouchSGAutoFire
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Config.AimTouchSGAutoFire = value(c, v) == true or value(c, v) == 1
          if featureState().Wake then
            featureState().Wake()
          end
          return true
        end
      },
      {
        Key = "ModMenu_AT_SG_IgKnock",
        UI = AliasMap.Switcher,
        Text = "Bỏ Qua Địch Đã Gục",
        ExpandHandle = "ModMenu_AT_SG_Ex",
        GetFunc = function()
          return featureState().GodV2.Config.AimTouchSGIgKnock
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Config.AimTouchSGIgKnock = value(c, v) == true or value(c, v) == 1
          if featureState().Wake then
            featureState().Wake()
          end
          return true
        end
      },
      {
        Key = "ModMenu_AT_SG_IgBot",
        UI = AliasMap.Switcher,
        Text = "Bỏ Qua Bot",
        ExpandHandle = "ModMenu_AT_SG_Ex",
        GetFunc = function()
          return featureState().GodV2.Config.AimTouchSGIgBot
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Config.AimTouchSGIgBot = value(c, v) == true or value(c, v) == 1
          if featureState().Wake then
            featureState().Wake()
          end
          return true
        end
      },
      {
        Key = "ModMenu_AT_SG_Vis",
        UI = AliasMap.Switcher,
        Text = "Kiểm Tra Vật Cản",
        ExpandHandle = "ModMenu_AT_SG_Ex",
        GetFunc = function()
          return featureState().GodV2.Config.AimTouchSGVisCheck
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Config.AimTouchSGVisCheck = value(c, v) == true or value(c, v) == 1
          if featureState().Wake then
            featureState().Wake()
          end
          return true
        end
      },
      {
        Key = "ModMenu_AT_SG_Prio",
        UI = AliasMap.Slider,
        Text = "Ưu Tiên (1:Gần Tâm 2:Khoảng Cách 3:Máu)",
        ExpandHandle = "ModMenu_AT_SG_Ex",
        Min = 1,
        Max = 4,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchSGPrio or 1
        end,
        SetFunc = function(c, v)
          local val = math.floor(value(c, v) + 0.5)
          if val < 1 then
            val = 1
          end
          if 5 < val then
            val = 5
          end
          featureState().GodV2.Data.AimTouchSGPrio = val
          return true
        end
      },
      {
        Key = "ModMenu_AT_SG_Bone",
        UI = AliasMap.Slider,
        Text = "Vị Trí (1:Đầu 2:Ngực 3:Bụng 4:Hông)",
        ExpandHandle = "ModMenu_AT_SG_Ex",
        Min = 1,
        Max = 5,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchSGBone or 2
        end,
        SetFunc = function(c, v)
          local val = math.floor(value(c, v) + 0.5)
          if val < 1 then
            val = 1
          end
          if 5 < val then
            val = 5
          end
          featureState().GodV2.Data.AimTouchSGBone = val
          return true
        end
      },
      {
        Key = "ModMenu_AT_SG_Cond",
        UI = AliasMap.Slider,
        Text = "Kích Hoạt (1:Khi Bắn, 2:Luôn Bật)",
        ExpandHandle = "ModMenu_AT_SG_Ex",
        Min = 1,
        Max = 2,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchSGCond or 1
        end,
        SetFunc = function(c, v)
          local val = math.floor(value(c, v) + 0.5)
          if val < 1 then
            val = 1
          end
          if 2 < val then
            val = 2
          end
          featureState().GodV2.Data.AimTouchSGCond = val
          return true
        end
      },
      {
        Key = "ModMenu_AT_SG_Spd",
        UI = AliasMap.Slider,
        Text = "Độ Mượt / Tốc Độ (1-100)",
        ExpandHandle = "ModMenu_AT_SG_Ex",
        Min = 1,
        Max = 100,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchSGSpeed or 80
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.AimTouchSGSpeed = value(c, v)
          return true
        end
      },
      {
        Key = "ModMenu_AT_SG_Dist",
        UI = AliasMap.Slider,
        Text = "Giới Hạn Khoảng Cách (1-100m)",
        ExpandHandle = "ModMenu_AT_SG_Ex",
        Min = 1,
        Max = 100,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchSGDist or 30
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.AimTouchSGDist = value(c, v)
          return true
        end
      },
      {
        Key = "ModMenu_AT_SG_FOV",
        UI = AliasMap.Slider,
        Text = "Bán Kính FOV (1-100)",
        ExpandHandle = "ModMenu_AT_SG_Ex",
        Min = 1,
        Max = 100,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchSGFOV or 40
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.AimTouchSGFOV = value(c, v)
          return true
        end
      },
      {
        Key = "ModMenu_AT_SG_FOVColor",
        UI = AliasMap.Slider,
        Text = "Màu Vòng FOV (1-7)",
        ExpandHandle = "ModMenu_AT_SG_Ex",
        Min = 1,
        Max = 7,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchSGFOVColor or 1
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.AimTouchSGFOVColor = value(c, v)
          return true
        end
      },
      {
        Key = "ModMenu_AT_ScopeAll_Ex",
        UI = AliasMap.TitleSwitcher or AliasMap.Switcher,
        Text = "▶ Aimbot Khi Mở Ngắm (Scope)",
        ExpandHandle = "ModMenu_AT_Ex",
        ExpandIndex = 0,
        GetFunc = function()
          return featureState().GodV2.Config.AimTouchScopeAll
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Config.AimTouchScopeAll = value(c, v) == true or value(c, v) == 1
          if featureState().Wake then
            featureState().Wake()
          end
          return true
        end
      },
      {
        Key = "ModMenu_AT_ScopeAll_IgKnock",
        UI = AliasMap.Switcher,
        Text = "Bỏ Qua Địch Đã Gục",
        ExpandHandle = "ModMenu_AT_ScopeAll_Ex",
        GetFunc = function()
          return featureState().GodV2.Config.AimTouchScopeIgKnock
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Config.AimTouchScopeIgKnock = value(c, v) == true or value(c, v) == 1
          if featureState().Wake then
            featureState().Wake()
          end
          return true
        end
      },
      {
        Key = "ModMenu_AT_ScopeAll_IgBot",
        UI = AliasMap.Switcher,
        Text = "Bỏ Qua Bot",
        ExpandHandle = "ModMenu_AT_ScopeAll_Ex",
        GetFunc = function()
          return featureState().GodV2.Config.AimTouchScopeIgBot
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Config.AimTouchScopeIgBot = value(c, v) == true or value(c, v) == 1
          if featureState().Wake then
            featureState().Wake()
          end
          return true
        end
      },
      {
        Key = "ModMenu_AT_ScopeAll_Vis",
        UI = AliasMap.Switcher,
        Text = "Kiểm Tra Vật Cản",
        ExpandHandle = "ModMenu_AT_ScopeAll_Ex",
        GetFunc = function()
          return featureState().GodV2.Config.AimTouchScopeVisCheck
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Config.AimTouchScopeVisCheck = value(c, v) == true or value(c, v) == 1
          if featureState().Wake then
            featureState().Wake()
          end
          return true
        end
      },
      {
        Key = "ModMenu_AT_ScopeAll_Prio",
        UI = AliasMap.Slider,
        Text = "Ưu Tiên (1:Gần Tâm 2:Khoảng Cách 3:Máu)",
        ExpandHandle = "ModMenu_AT_ScopeAll_Ex",
        Min = 1,
        Max = 4,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchScopePrio or 1
        end,
        SetFunc = function(c, v)
          local val = math.floor(value(c, v) + 0.5)
          if val < 1 then
            val = 1
          end
          if 5 < val then
            val = 5
          end
          featureState().GodV2.Data.AimTouchScopePrio = val
          return true
        end
      },
      {
        Key = "ModMenu_AT_ScopeAll_Bone",
        UI = AliasMap.Slider,
        Text = "Vị Trí (1:Đầu 2:Ngực 3:Bụng 4:Hông)",
        ExpandHandle = "ModMenu_AT_ScopeAll_Ex",
        Min = 1,
        Max = 5,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchScopeBone or 2
        end,
        SetFunc = function(c, v)
          local val = math.floor(value(c, v) + 0.5)
          if val < 1 then
            val = 1
          end
          if 5 < val then
            val = 5
          end
          featureState().GodV2.Data.AimTouchScopeBone = val
          if _G.XthrlenState and _G.XthrlenState.CustomTextData then
            _G.XthrlenState.CustomTextData.AimTouchScopeBone = val
          end
          if featureState().Settings then
            featureState().Settings.AimTarget = (val == 1 and 1) or (val == 5 and 3) or 2
          end
          return true
        end
      },
      {
        Key = "ModMenu_AT_ScopeAll_Cond",
        UI = AliasMap.Slider,
        Text = "Kích Hoạt (1:Khi Bắn, 2:Luôn Bật)",
        ExpandHandle = "ModMenu_AT_ScopeAll_Ex",
        Min = 1,
        Max = 2,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchScopeCond or 1
        end,
        SetFunc = function(c, v)
          local val = math.floor(value(c, v) + 0.5)
          if val < 1 then
            val = 1
          end
          if 2 < val then
            val = 2
          end
          featureState().GodV2.Data.AimTouchScopeCond = val
          return true
        end
      },
      {
        Key = "ModMenu_AT_ScopeAll_Spd",
        UI = AliasMap.Slider,
        Text = "Độ Mượt / Tốc Độ (1-100)",
        ExpandHandle = "ModMenu_AT_ScopeAll_Ex",
        Min = 1,
        Max = 100,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchScopeSpeed or 40
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.AimTouchScopeSpeed = value(c, v)
          return true
        end
      },
      {
        Key = "ModMenu_AT_ScopeAll_Dist",
        UI = AliasMap.Slider,
        Text = "Giới Hạn Khoảng Cách (1-500m)",
        ExpandHandle = "ModMenu_AT_ScopeAll_Ex",
        Min = 1,
        Max = 100,
        GetFunc = function()
          return math.floor((featureState().GodV2.Data.AimTouchScopeDist or 300) / 5)
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.AimTouchScopeDist = value(c, v) * 5
          return true
        end
      },
      {
        Key = "ModMenu_AT_ScopeAll_Pred",
        UI = AliasMap.Slider,
        Text = "Giá Trị Đoán Hướng",
        ExpandHandle = "ModMenu_AT_ScopeAll_Ex",
        Min = 0,
        Max = 100,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchScopePred or 0
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.AimTouchScopePred = value(c, v)
          return true
        end
      },
      {
        Key = "ModMenu_AT_ScopeAll_Recoil",
        UI = AliasMap.Slider,
        Text = "Tự Động Giảm Giật",
        ExpandHandle = "ModMenu_AT_ScopeAll_Ex",
        Min = 0,
        Max = 50,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchScopeRecoil or 0
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.AimTouchScopeRecoil = value(c, v)
          return true
        end
      },
      {
        Key = "ModMenu_AT_ScopeAll_FOV",
        UI = AliasMap.Slider,
        Text = "Bán Kính FOV (1-100)",
        ExpandHandle = "ModMenu_AT_ScopeAll_Ex",
        Min = 1,
        Max = 100,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchScopeFOV or 20
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.AimTouchScopeFOV = value(c, v)
          return true
        end
      },
      {
        Key = "ModMenu_AT_ScopeAll_FOVColor",
        UI = AliasMap.Slider,
        Text = "Màu Vòng FOV (1-7)",
        ExpandHandle = "ModMenu_AT_ScopeAll_Ex",
        Min = 1,
        Max = 7,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchScopeFOVColor or 6
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.AimTouchScopeFOVColor = value(c, v)
          return true
        end
      },
      {
        Key = "ModMenu_AT_Sniper_Ex",
        UI = AliasMap.TitleSwitcher or AliasMap.Switcher,
        Text = "▶ Aimbot Súng Ngắm (Sniper)",
        ExpandHandle = "ModMenu_AT_Ex",
        ExpandIndex = 0,
        GetFunc = function()
          return featureState().GodV2.Config.AimTouchScopeSniper
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Config.AimTouchScopeSniper = value(c, v) == true or value(c, v) == 1
          if featureState().Wake then
            featureState().Wake()
          end
          return true
        end
      },
      {
        Key = "ModMenu_AT_Sniper_IgKnock",
        UI = AliasMap.Switcher,
        Text = "Bỏ Qua Địch Đã Gục",
        ExpandHandle = "ModMenu_AT_Sniper_Ex",
        GetFunc = function()
          return featureState().GodV2.Config.AimTouchSniperIgKnock
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Config.AimTouchSniperIgKnock = value(c, v) == true or value(c, v) == 1
          if featureState().Wake then
            featureState().Wake()
          end
          return true
        end
      },
      {
        Key = "ModMenu_AT_Sniper_IgBot",
        UI = AliasMap.Switcher,
        Text = "Bỏ Qua Bot",
        ExpandHandle = "ModMenu_AT_Sniper_Ex",
        GetFunc = function()
          return featureState().GodV2.Config.AimTouchSniperIgBot
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Config.AimTouchSniperIgBot = value(c, v) == true or value(c, v) == 1
          if featureState().Wake then
            featureState().Wake()
          end
          return true
        end
      },
      {
        Key = "ModMenu_AT_Sniper_Vis",
        UI = AliasMap.Switcher,
        Text = "Kiểm Tra Vật Cản",
        ExpandHandle = "ModMenu_AT_Sniper_Ex",
        GetFunc = function()
          return featureState().GodV2.Config.AimTouchSniperVisCheck
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Config.AimTouchSniperVisCheck = value(c, v) == true or value(c, v) == 1
          if featureState().Wake then
            featureState().Wake()
          end
          return true
        end
      },
      {
        Key = "ModMenu_AT_Sniper_Prio",
        UI = AliasMap.Slider,
        Text = "Ưu Tiên (1:Gần Tâm 2:Khoảng Cách 3:Máu)",
        ExpandHandle = "ModMenu_AT_Sniper_Ex",
        Min = 1,
        Max = 4,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchSniperPrio or 1
        end,
        SetFunc = function(c, v)
          local val = math.floor(value(c, v) + 0.5)
          if val < 1 then
            val = 1
          end
          if 5 < val then
            val = 5
          end
          featureState().GodV2.Data.AimTouchSniperPrio = val
          return true
        end
      },
      {
        Key = "ModMenu_AT_Sniper_Bone",
        UI = AliasMap.Slider,
        Text = "Vị Trí (1:Đầu 2:Ngực 3:Bụng 4:Hông)",
        ExpandHandle = "ModMenu_AT_Sniper_Ex",
        Min = 1,
        Max = 5,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchSniperBone or 1
        end,
        SetFunc = function(c, v)
          local val = math.floor(value(c, v) + 0.5)
          if val < 1 then
            val = 1
          end
          if 5 < val then
            val = 5
          end
          featureState().GodV2.Data.AimTouchSniperBone = val
          return true
        end
      },
      {
        Key = "ModMenu_AT_Sniper_Cond",
        UI = AliasMap.Slider,
        Text = "Kích Hoạt (1:Khi Bắn, 2:Luôn Bật)",
        ExpandHandle = "ModMenu_AT_Sniper_Ex",
        Min = 1,
        Max = 2,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchSniperCond or 2
        end,
        SetFunc = function(c, v)
          local val = math.floor(value(c, v) + 0.5)
          if val < 1 then
            val = 1
          end
          if 2 < val then
            val = 2
          end
          featureState().GodV2.Data.AimTouchSniperCond = val
          return true
        end
      },
      {
        Key = "ModMenu_AT_Sniper_Spd",
        UI = AliasMap.Slider,
        Text = "Độ Mượt / Tốc Độ (1-100)",
        ExpandHandle = "ModMenu_AT_Sniper_Ex",
        Min = 1,
        Max = 100,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchSniperSpeed or 30
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.AimTouchSniperSpeed = value(c, v)
          return true
        end
      },
      {
        Key = "ModMenu_AT_Sniper_Dist",
        UI = AliasMap.Slider,
        Text = "Giới Hạn Khoảng Cách (1-500m)",
        ExpandHandle = "ModMenu_AT_Sniper_Ex",
        Min = 1,
        Max = 100,
        GetFunc = function()
          return math.floor((featureState().GodV2.Data.AimTouchSniperDist or 400) / 5)
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.AimTouchSniperDist = value(c, v) * 5
          return true
        end
      },
      {
        Key = "ModMenu_AT_Sniper_Pred",
        UI = AliasMap.Slider,
        Text = "Đoán Hướng (0-100)",
        ExpandHandle = "ModMenu_AT_Sniper_Ex",
        Min = 0,
        Max = 100,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchSniperPred or 0
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.AimTouchSniperPred = value(c, v)
          return true
        end
      },
      {
        Key = "ModMenu_AT_Sniper_FOV",
        UI = AliasMap.Slider,
        Text = "Bán Kính FOV (1-100)",
        ExpandHandle = "ModMenu_AT_Sniper_Ex",
        Min = 1,
        Max = 100,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchSniperFOV or 20
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.AimTouchSniperFOV = value(c, v)
          return true
        end
      },
      {
        Key = "ModMenu_AT_Sniper_FOVColor",
        UI = AliasMap.Slider,
        Text = "Màu Vòng FOV (1-7)",
        ExpandHandle = "ModMenu_AT_Sniper_Ex",
        Min = 1,
        Max = 7,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchSniperFOVColor or 4
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.AimTouchSniperFOVColor = value(c, v)
          return true
        end
      },
      {
        Key = "ModMenu_AT_Mortar_Ex",
        UI = AliasMap.TitleSwitcher or AliasMap.Switcher,
        Text = "▶ Aimbot Súng Cối (Mortar)",
        ExpandHandle = "ModMenu_AT_Ex",
        ExpandIndex = 0,
        GetFunc = function()
          return featureState().GodV2.Config.AimTouchMortar
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Config.AimTouchMortar = value(c, v) == true or value(c, v) == 1
          if featureState().Wake then
            featureState().Wake()
          end
          return true
        end
      },
      {
        Key = "ModMenu_AT_Mortar_Pred",
        UI = AliasMap.Slider,
        Text = "Đoán Hướng (0-100)",
        ExpandHandle = "ModMenu_AT_Mortar_Ex",
        Min = 0,
        Max = 100,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchMortarPred or 0
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.AimTouchMortarPred = value(c, v)
          return true
        end
      },
      {
        Key = "ModMenu_AT_Mortar_FOV",
        UI = AliasMap.Slider,
        Text = "Bán Kính FOV (1-360)",
        ExpandHandle = "ModMenu_AT_Mortar_Ex",
        Min = 1,
        Max = 360,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchMortarFOV or 360
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.AimTouchMortarFOV = value(c, v)
          return true
        end
      },
      {
        Key = "ModMenu_AT_Mortar_FOVColor",
        UI = AliasMap.Slider,
        Text = "Màu Vòng FOV (1-7)",
        ExpandHandle = "ModMenu_AT_Mortar_Ex",
        Min = 1,
        Max = 7,
        GetFunc = function()
          return featureState().GodV2.Data.AimTouchMortarFOVColor or 5
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.AimTouchMortarFOVColor = value(c, v)
          return true
        end
      }
    }
    if not sliderReady then
      for i = #StackAimbotV2, 1, -1 do
        if StackAimbotV2[i].UI == nil then
          table.remove(StackAimbotV2, i)
        end
      end
    end
    local SpeedStack = {
      {
        Key = "HackShooterFastCar",
        UI = AliasMap.TitleSwitcher or AliasMap.Switcher,
        Text = "Xe Nhanh / Xe Bay",
        ExpandIndex = 0,
        GetFunc = function()
          return featureState().GodV2.Config.FastCar
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Config.FastCar = value(c, v) == true or value(c, v) == 1
          featureState().Wake()
          return true
        end
      },
      {
        Key = "HackShooterGodFastShoot",
        UI = AliasMap.Switcher,
        Text = "Bắn Nhanh (Có Rủi Ro Ban)",
        GetFunc = function()
          return featureState().GodV2.Config.GodMode
        end,
        SetFunc = function(c, v)
          featureState().GodV2.SetFastShoot(value(c, v))
          return true
        end
      }
    }
    table.insert(SpeedStack, {
      Key = "HackShooterAutoFireAll",
      UI = AliasMap.Switcher,
      Text = "Tự Bắn (Khi Thấy Địch)",
      GetFunc = function()
        return featureState().GodV2.Config.AutoFireAll
      end,
      SetFunc = function(c, v)
        return featureState().GodV2.SetAutoFire(value(c, v) == true or value(c, v) == 1)
      end
    })
    table.insert(SpeedStack, {
      Key = "HackShooterHairStyle",
      UI = AliasMap.Slider,
      Text = "Kiểu Tóc",
      Min = 1,
      Max = math.max(1, #(_G.HackShooterHairOptions or {})),
      GetFunc = function()
        local list = _G.HackShooterHairOptions or {}
        local okC, cur = pcall(function()
          return tonumber(DataMgr.avatarData.hairid) or 0
        end)
        cur = okC and cur or 0
        for i, id in ipairs(list) do
          if id == cur then
            return i
          end
        end
        return 1
      end,
      SetFunc = function(c, v)
        local list = _G.HackShooterHairOptions or {}
        local idx = math.floor(tonumber(value(c, v)) or 1)
        idx = math.max(1, math.min(#list, idx))
        if list[idx] then
          F.setLobbyHair(list[idx])
        end
        return true
      end
    })
    table.insert(SpeedStack, {
      Key = "HackShooterUCEnabled",
      UI = AliasMap.Switcher,
      Text = "Ví UC (Ảo Local)",
      GetFunc = function()
        return _G.HackShooterUC.enabled
      end,
      SetFunc = function(c, v)
        _G.HackShooterUC.enabled = value(c, v) == true or value(c, v) == 1
        _G.HackShooterUC.apply()
        return true
      end
    })
    table.insert(SpeedStack, {
      Key = "HackShooterUCAmount",
      UI = AliasMap.Slider,
      Text = "Số Lượng UC",
      Min = 1,
      Max = 19000,
      GetFunc = function()
        return _G.HackShooterUC.amount
      end,
      SetFunc = function(c, v)
        _G.HackShooterUC.amount = math.max(1, math.min(19000, math.floor(tonumber(value(c, v)) or 1000)))
        return true
      end
    })
    table.insert(SpeedStack, {
      Key = "HackShooterUCAdd",
      UI = AliasMap.Switcher,
      Text = "Thêm UC",
      GetFunc = function()
        return false
      end,
      SetFunc = function(c, v)
        if (value(c, v) == true or value(c, v) == 1) and _G.HackShooterUC.enabled then
          _G.HackShooterUC.add(_G.HackShooterUC.amount)
          print("[HackShooter] UC balance: " .. tostring(_G.HackShooterUC.balance))
        end
        return true
      end
    })
    table.insert(SpeedStack, {
      Key = "HackShooterUCImport",
      UI = AliasMap.Switcher,
      Text = "Nhập Mã UC",
      GetFunc = function()
        return false
      end,
      SetFunc = function(c, v)
        if (value(c, v) == true or value(c, v) == 1) and _G.HackShooterUC.enabled then
          local applied, skipped, bad = _G.HackShooterUC.importCodes()
          print("[HackShooter] UC codes applied=" .. applied .. " skipped=" .. skipped .. " bad=" .. bad .. " balance=" .. tostring(_G.HackShooterUC.balance))
        end
        return true
      end
    })
    table.insert(SpeedStack, {
      Key = "HackShooterUCCrate",
      UI = AliasMap.Switcher,
      Text = "Mở Hòm Bằng UC Ảo",
      GetFunc = function()
        return _G.HackShooterUC.crateOn
      end,
      SetFunc = function(c, v)
        _G.HackShooterUC.setCrate(value(c, v) == true or value(c, v) == 1)
        return true
      end
    })
    table.insert(SpeedStack, {
      Key = "HackShooterProfile",
      UI = AliasMap.Switcher,
      Text = "Giả Lập Hồ Sơ",
      GetFunc = function()
        return _G.HackShooterProfile.enabled
      end,
      SetFunc = function(c, v)
        _G.HackShooterProfile.enabled = value(c, v) == true or value(c, v) == 1
        _G.HackShooterProfile.apply()
        return true
      end
    })
    table.insert(SpeedStack, {
      Key = "HackShooterProfileLevel",
      UI = AliasMap.Slider,
      Text = "Cấp Độ Nhân Vật",
      Min = 1,
      Max = 100,
      GetFunc = function()
        return _G.HackShooterProfile.level
      end,
      SetFunc = function(c, v)
        _G.HackShooterProfile.level = math.max(1, math.min(100, math.floor(tonumber(value(c, v)) or 86)))
        _G.HackShooterProfile.apply()
        return true
      end
    })
    table.insert(SpeedStack, {
      Key = "HackShooterProfileFrame",
      UI = AliasMap.Slider,
      Text = "Khung Ảnh Đại Diện",
      Min = 1,
      Max = 1070,
      GetFunc = function()
        return _G.HackShooterProfile.frame
      end,
      SetFunc = function(c, v)
        _G.HackShooterProfile.frame = math.max(1, math.min(1070, math.floor(tonumber(value(c, v)) or 1)))
        _G.HackShooterProfile.apply()
        return true
      end
    })
    table.insert(SpeedStack, {
      Key = "HackShooterProfileAvatar",
      UI = AliasMap.Slider,
      Text = "Ảnh Đại Diện",
      Min = 1,
      Max = 1583,
      GetFunc = function()
        return _G.HackShooterProfile.avatar
      end,
      SetFunc = function(c, v)
        _G.HackShooterProfile.avatar = math.max(1, math.min(1583, math.floor(tonumber(value(c, v)) or 1)))
        _G.HackShooterProfile.apply()
        return true
      end
    })
    if sliderReady then
      table.insert(SpeedStack, 2, {
        Key = "HackShooterFastCarLimit",
        UI = AliasMap.Slider,
        Text = "Giới Hạn Tốc Độ Xe (1-100)",
        Min = 1,
        Max = 100,
        ExpandHandle = "HackShooterFastCar",
        GetFunc = function()
          return math.floor(featureState().GodV2.Data.FastCarSpeed / 60)
        end,
        SetFunc = function(c, v)
          featureState().GodV2.Data.FastCarSpeed = featureState().Clamp(value(c, v), 1, 100, 33) * 60
          return true
        end
      })
    end
    local playerSpeedIndex = sliderReady and 3 or 2
    table.insert(SpeedStack, playerSpeedIndex, {
      Key = "HackShooterPlayerFastSpeed",
      UI = AliasMap.TitleSwitcher or AliasMap.Switcher,
      Text = "Chạy Nhanh (Nhân Vật)",
      ExpandIndex = 0,
      GetFunc = function()
        return _G.HackShooterPlayerSpeedConfig.SpeedHack
      end,
      SetFunc = function(c, v)
        local enabled = value(c, v)
        SetHackShooterPlayerSpeed(enabled == true or enabled == 1)
        return true
      end
    })
    if sliderReady then
      table.insert(SpeedStack, playerSpeedIndex + 1, {
        Key = "HackShooterPlayerFastSpeedPercent",
        UI = AliasMap.Slider,
        Text = "Tốc Độ Chạy % (100-500)",
        ExpandHandle = "HackShooterPlayerFastSpeed",
        Min = 0,
        Max = 100,
        min = 0,
        max = 100,
        MinValue = 0,
        MaxValue = 100,
        GetFunc = function()
          return ((_G.HackShooterPlayerSpeedConfig.SpeedPercent or 150) - 100) / 4
        end,
        SetFunc = function(c, v)
          SetHackShooterPlayerSpeedPercent(100 + featureState().Clamp(value(c, v), 0, 100, 12.5) * 4)
          return true
        end
      })
    end
    local MagicStack = {
      {
        Key = "HackShooterMagicBullet",
        UI = AliasMap.TitleSwitcher or AliasMap.Switcher,
        Text = "(Rủi Ro Ban) Đạn Ma Thuật",
        ExpandIndex = 0,
        GetFunc = function()
          return featureState().GodV2.Config.CustomMagicBullet
        end,
        SetFunc = function(c, v)
          featureState().GodV2.SetMagic(value(c, v))
          return true
        end
      }
    }
    if sliderReady then
      for _, entry in ipairs({
        {
          "Head",
          "Head Damage"
        },
        {
          "Body",
          "Body Damage"
        },
        {
          "Legs",
          "Legs Damage"
        }
      }) do
        local key = "Magic" .. entry[1]
        table.insert(MagicStack, {
          Key = "VICTORY" .. key,
          UI = AliasMap.Slider,
          Text = entry[2] .. " (0.0 - 5.0)",
          ExpandHandle = "HackShooterMagicBullet",
          Min = 0,
          Max = 100,
          min = 0,
          max = 100,
          GetFunc = function()
            return math.floor((featureState().GodV2.Data[key] or 1) / 5 * 100 + 0.5)
          end,
          SetFunc = function(c, v)
            local F = featureState()
            F.GodV2.Data[key] = F.Clamp(value(c, v), 0, 100, 20) * 0.05
            F.Wake()
            return true
          end
        })
      end
    end
    local page = {
      Key = "HackMenu",
      Text = "VICTORY",
      UIKey = "Setting_Page_Privacy",
      Category = {
        {
          Key = "Lunar_ESP_V2",
          Text = "Hiển Thị",
          Stack = V2
        },
        {
          Key = "HackShooterGodWall",
          Text = "Nhìn Xuyên Tường",
          Stack = WallStack
        },
        {
          Key = "Lunar_Other",
          Text = "Bổ Sung",
          Stack = Other
        },
        {
          Key = "HackShooterGodV2",
          Text = "Hỗ Trợ Ngắm",
          Stack = StackAimbotV2
        },
        {
          Key = "HackShooterGodSpeed",
          Text = "Di Chuyển & Kinh Tế",
          Stack = SpeedStack
        },
        {
          Key = "HackShooterGodMagic",
          Text = "Tinh Chỉnh Đạn",
          Stack = MagicStack
        },
        {
          Key = "HackShooter_Skins",
          Text = "Trang Phục & Skin",
          Stack = SkinStack
        }
      }
    }
    return page
  end
  local initialize = function(state)
    local F = _G.LunarFeatures
    assert(type(F) == "table", "FEATURE_RUNTIME_NOT_READY")
    local pages = loadTable("client.logic.NewSetting.SettingPageDefine")
    local catalog = loadTable("client.logic.NewSetting.SettingCatalog")
    local aliases = loadTable("client.slua.umg.NewSetting.Item.AliasMap")
    restoreAliases(state, aliases)
    assert(type(aliases.Switcher) == "table", "AliasMap.Switcher_not_ready")
    local sliderReady = type(aliases.Slider) == "table"
    local compact = aliases.CompactSwitcher or aliases.Switcher
    local rebuild = state.Version ~= VERSION or not state.Page or state.Features ~= F or state.Alias ~= aliases or state.Switcher ~= aliases.Switcher or state.Slider ~= aliases.Slider or state.CompactSwitcher ~= compact
    if rebuild then
      state.Page = buildPage(F, aliases, sliderReady)
      state.PageBuilds = (state.PageBuilds or 0) + 1
    end
    state.Version, state.Features, state.PageDefine, state.Catalog = VERSION, F, pages, catalog
    state.Alias, state.Switcher, state.Slider = aliases, aliases.Switcher, aliases.Slider
    state.CompactSwitcher = compact
    state.SliderReady = sliderReady
    state.DeferredSliderRows = sliderReady and 0 or 2
    pages.HackMenu = state.Page
    state.Registered = register(catalog, state.Page)
    syncModeCatalogs(state)
    local okClass, switchClass = pcall(loadTable, "client.slua.umg.NewSetting.Item.Setting_Option_Switcher")
    if okClass and type(F.InstallNativeBulkSwitch) == "function" then
      local okBulk, result = pcall(F.InstallNativeBulkSwitch, switchClass)
      state.BulkSwitchReady = okBulk and result == true
      state.BulkSwitchError = not okBulk and tostring(result) or nil
    else
      state.BulkSwitchReady = false
      state.BulkSwitchError = not okClass and tostring(switchClass) or "BULK_SWITCH_HELPER_UNAVAILABLE"
    end
    state.Ready = state.Registered and state.HookInstalled == true
    if state.Ready then
      state.LastError = nil
      _G.HackMenuInitialized = "HackShooterVIP_NATIVE_SETTINGS_V9_2"
    else
      state.LastError = "SETTINGS_UI_MANAGER_NOT_READY"
    end
    return state.Ready
  end

  function g_HackShooterVIP_EnsureHackMenu()
    if _G.HackShooterSolution_AuthActive and not _G.HackShooterSolution_AuthActive() then
      return false
    end
    local state = runtime()
    state.Ensure = g_HackShooterVIP_EnsureHackMenu
    if state.Initializing then
      return false
    end
    state.Initializing = true
    state.Attempts = (state.Attempts or 0) + 1
    local okHook, hookError = pcall(installManagers, state)
    if not okHook then
      state.HookInstalled = false
      state.HookError = tostring(hookError)
    else
      state.HookError = nil
    end
    local ok, result = pcall(initialize, state)
    state.Initializing = false
    if not ok then
      state.Ready = false
      state.LastError = tostring(result)
    end
    return ok and result == true
  end

  function _G.LunarSettingsDiagnostics()
    local state = runtime()
    local timer = _G.__HackShooterVIPShotFastRunner
    return {
      version = state.Version,
      ready = state.Ready == true,
      registered = state.Registered == true,
      attempts = state.Attempts or 0,
      lastError = state.LastError,
      hookInstalled = state.HookInstalled == true,
      hookCount = state.HookCount or 0,
      hookError = state.HookError,
      managerModuleError = state.ManagerModuleError,
      pageBuilt = state.Page ~= nil,
      pageBuilds = state.PageBuilds or 0,
      pageUIKey = state.Page and state.Page.UIKey or nil,
      sliderReady = state.SliderReady == true,
      deferredSliderRows = state.DeferredSliderRows,
      lastShowUIInjected = state.LastShowUIInjected,
      lastShowUICatalogIndex = state.LastShowUICatalogIndex,
      maintenanceProvider = type(timer) == "table" and timer.Provider or nil,
      maintenanceError = type(timer) == "table" and timer.LastError or nil
    }
  end
end
_G.g_HackShooterVIP_HackShooterVIPShotESP = _G.g_HackShooterVIP_HackShooterVIPShotESP or {
  Enabled = true,
  MaxRangeMeters = 450.0,
  ScanInterval = 0.35,
  UpdateInterval = 0.016666666666666666,
  WidgetBuildBudget = 96,
  Profile = false,
  TransformInterval = 0.6,
  MaxRendered = 24,
  CounterY = 36.0,
  CounterWidth = 400.0,
  CounterHeight = 58.0,
  CounterDiamondSize = 0.0,
  TracerThickness = 1.8,
  NameGap = 2.0,
  NameFontSize = 14,
  DistanceFontSize = 20,
  DistanceBelowFeet = 8.0
}
if (tonumber(_G.g_HackShooterVIP_HackShooterVIPShotESP.MaxRendered) or 0) < 1 then
  _G.g_HackShooterVIP_HackShooterVIPShotESP.MaxRendered = 24
end
if 400.0 > (tonumber(_G.g_HackShooterVIP_HackShooterVIPShotESP.MaxRangeMeters) or 0) then
  _G.g_HackShooterVIP_HackShooterVIPShotESP.MaxRangeMeters = 450.0
end
if 20 > (tonumber(_G.g_HackShooterVIP_HackShooterVIPShotESP.DistanceFontSize) or 0) then
  _G.g_HackShooterVIP_HackShooterVIPShotESP.DistanceFontSize = 20
end
_G.g_HackShooterVIP_HackShooterVIPShotESP.CounterWidth = 400.0
_G.g_HackShooterVIP_HackShooterVIPShotESP.CounterHeight = 58.0
_G.g_HackShooterVIP_HackShooterVIPShotESP.CounterDiamondSize = 0.0
if not _G.g_HackShooterVIP_HackShooterVIPShotESP.PerformanceRevision then
  if _G.g_HackShooterVIP_HackShooterVIPShotESP.UpdateInterval == 0.033 then
    _G.g_HackShooterVIP_HackShooterVIPShotESP.UpdateInterval = 0.016666666666666666
  end
  _G.g_HackShooterVIP_HackShooterVIPShotESP.PerformanceRevision = 1
end
_G.HackShooterVIPShotESP = _G.g_HackShooterVIP_HackShooterVIPShotESP
local g_HackShooterVIP_ShotESP = {
  Canvas = nil,
  RootUI = nil,
  Counter = nil,
  Enemies = {},
  Lines = {},
  Names = {},
  Boxes = {},
  HealthBars = {},
  Skeletons = {},
  Headers = {},
  Footers = {},
  BuildStage = {},
  BoneNameCache = {},
  Decorations = {},
  TemplateFont = nil,
  TemplateFontObject = nil,
  TemplateTypeface = nil,
  TemplateColorAndOpacity = nil,
  LastScanClock = -999.0,
  LastTransformClock = -999.0,
  LastWorld = nil,
  TracerOrigin = nil,
  CanvasScaleX = 1.0,
  CanvasScaleY = 1.0,
  CanvasOffsetX = 0.0,
  CanvasOffsetY = 0.0,
  ViewportW = nil,
  ViewportH = nil,
  RawViewportW = nil,
  RawViewportH = nil,
  HeaderRoots = {},
  Active = {},
  Alive = {},
  BoneMeshes = {},
  BonePoints = {},
  TimerClock = 0.0,
  Now = 0.0,
  Disabled = false,
  _BotCache = {},
  RealCount = 0,
  BotCount = 0,
  RadarLines = {},
  RadarLastCanvas = nil,
  RadarUI = nil,
  RadarOpen = false,
  RadarCanvas = nil
}
local V2 = _G.FVector2D
if not V2 then
  pcall(function()
    V2 = import("Vector2D")
  end)
end
local V3 = _G.FVector
if not V3 then
  pcall(function()
    V3 = import("Vector")
  end)
end
local LinearColor = _G.FLinearColor
if not LinearColor then
  pcall(function()
    LinearColor = import("LinearColor")
  end)
end
local Anchors = _G.FAnchors
if not Anchors then
  pcall(function()
    Anchors = import("Anchors") or import("/Script/Slate.Anchors")
  end)
end
local SlateBlueprintLibrary
pcall(function()
  SlateBlueprintLibrary = import("SlateBlueprintLibrary")
end)
local WidgetLayoutLibrary
pcall(function()
  WidgetLayoutLibrary = import("WidgetLayoutLibrary")
end)
local SlateColor
pcall(function()
  SlateColor = import("SlateColor") or import("/Script/SlateCore.SlateColor")
end)
local KismetTextLibrary
pcall(function()
  KismetTextLibrary = import("KismetTextLibrary") or import("/Script/Engine.KismetTextLibrary")
end)
local GameplayStaticsESP
pcall(function()
  GameplayStaticsESP = import("GameplayStatics")
end)
local ESPGameplayData
pcall(function()
  ESPGameplayData = require("GameLua.GameCore.Data.GameplayData")
end)
local g_HackShooterVIP_ESPV2 = function(x, y)
  if V2 then
    return V2(x, y)
  end
  return {X = x, Y = y}
end
local g_HackShooterVIP_ESPV3 = function(x, y, z)
  if V3 then
    local ok, v = pcall(V3, x, y, z)
    if ok and v then
      return v
    end
  end
  return {
    X = x,
    Y = y,
    Z = z
  }
end
local g_HackShooterVIP_ESPColor = function(r, g, b, a)
  if LinearColor then
    return LinearColor(r, g, b, a or 1.0)
  end
  return {
    R = r,
    G = g,
    B = b,
    A = a or 1.0
  }
end
local ESP_REAL = g_HackShooterVIP_ESPColor(1.0, 0.92, 0.05, 1.0)
local ESP_BOT = g_HackShooterVIP_ESPColor(1.0, 0.92, 0.05, 1.0)
local ESP_COVER_RED = g_HackShooterVIP_ESPColor(1.0, 0.02, 0.02, 1.0)
local ESP_WHITE = g_HackShooterVIP_ESPColor(1.0, 1.0, 1.0, 1.0)
local ESP_NAME_YELLOW = g_HackShooterVIP_ESPColor(1.0, 0.92, 0.05, 1.0)
local ESP_SKELETON_YELLOW = g_HackShooterVIP_ESPColor(1.0, 0.92, 0.05, 1.0)
local ESP_BLACK = g_HackShooterVIP_ESPColor(0.0, 0.0, 0.0, 1.0)

local ESP_VIS_OK = g_HackShooterVIP_ESPColor(0.0, 1.0, 0.0, 1.0)
local ESP_VIS_COVER = g_HackShooterVIP_ESPColor(1.0, 0.0, 0.0, 1.0)

local ESP_HP_TRACK = g_HackShooterVIP_ESPColor(0.11, 0.11, 0.118, 0.86)
local ESP_HP_FILL = g_HackShooterVIP_ESPColor(1.0, 0.231, 0.188, 1.0)

local g_HackShooterVIP_ESPHealthTint = function(ratio)
  local t = math.max(0.0, math.min(1.0, ratio))
  return g_HackShooterVIP_ESPColor(0.42 + 0.54 * t, 0.03 + 0.07 * t, 0.04 + 0.08 * t, 1.0)
end
local ESP_HP_EDGE = g_HackShooterVIP_ESPColor(1.0, 1.0, 1.0, 0.96)
local ESP_TEXT_CLEAR = g_HackShooterVIP_ESPColor(0.0, 0.0, 0.0, 0.0)
local ESP_HEADER_BG = g_HackShooterVIP_ESPColor(0.0, 0.0, 0.0, 0.78)
local ESP_COUNTER_RED = g_HackShooterVIP_ESPColor(0.92, 0.06, 0.12, 1.0)
local ESP_COUNTER_RED_DARK = g_HackShooterVIP_ESPColor(0.055, 0.008, 0.016, 1.0)
local ESP_COUNTER_BLUE = g_HackShooterVIP_ESPColor(1.0, 0.2, 0.24, 1.0)
local ESP_COUNTER_BLUE_DARK = g_HackShooterVIP_ESPColor(0.1, 0.012, 0.022, 1.0)
local ESP_COUNTER_CENTER = g_HackShooterVIP_ESPColor(0.025, 0.006, 0.012, 1.0)
local g_HackShooterVIP_ESPScaleColor = function(color, factor, alphaMul)
  if not color then
    return g_HackShooterVIP_ESPColor(1, 1, 1, 1)
  end
  local r = math.max(0.0, math.min(1.0, (tonumber(color.R) or 1.0) * (factor or 1.0)))
  local g = math.max(0.0, math.min(1.0, (tonumber(color.G) or 1.0) * (factor or 1.0)))
  local b = math.max(0.0, math.min(1.0, (tonumber(color.B) or 1.0) * (factor or 1.0)))
  local a = math.max(0.0, math.min(1.0, (tonumber(color.A) or 1.0) * (alphaMul or 1.0)))
  return g_HackShooterVIP_ESPColor(r, g, b, a)
end
local ESP_REAL_DARK = g_HackShooterVIP_ESPScaleColor(ESP_REAL, 0.68, 1.0)
local ESP_REAL_LIGHT = g_HackShooterVIP_ESPScaleColor(ESP_REAL, 1.12, 0.82)
local ESP_BOT_DARK = g_HackShooterVIP_ESPScaleColor(ESP_BOT, 0.68, 1.0)
local ESP_BOT_LIGHT = g_HackShooterVIP_ESPScaleColor(ESP_BOT, 1.1, 0.82)
local ESP_WHITE_SOFT = g_HackShooterVIP_ESPColor(0.94, 0.94, 0.94, 0.98)
local ESP_WHITE_GLOSS = g_HackShooterVIP_ESPColor(1.0, 1.0, 1.0, 0.34)
local ESPShared = {}
ESPShared.TYP = {
  BoxCover = g_HackShooterVIP_ESPColor(0.0, 1.0, 1.0, 1.0),
  Bg = g_HackShooterVIP_ESPColor(15/255, 15/255, 15/255, 180/255),
  Dist = g_HackShooterVIP_ESPColor(1.0, 220/255, 90/255, 1.0),
  BadgeKnock = g_HackShooterVIP_ESPColor(215/255, 170/255, 0.0, 1.0),
  BadgeBot = g_HackShooterVIP_ESPColor(35/255, 145/255, 55/255, 1.0),
  BadgePlayer = g_HackShooterVIP_ESPColor(185/255, 25/255, 25/255, 1.0),
  HpKnock = g_HackShooterVIP_ESPColor(1.0, 210/255, 0.0, 1.0),
  HpBot = g_HackShooterVIP_ESPColor(60/255, 210/255, 80/255, 1.0),
  HpPlayer = g_HackShooterVIP_ESPColor(225/255, 40/255, 40/255, 1.0),
  BorderKnock = g_HackShooterVIP_ESPColor(1.0, 225/255, 60/255, 1.0),
  BorderBot = g_HackShooterVIP_ESPColor(90/255, 230/255, 100/255, 1.0),
  BorderPlayer = g_HackShooterVIP_ESPColor(1.0, 70/255, 70/255, 1.0),
  WpnKnock = g_HackShooterVIP_ESPColor(1.0, 220/255, 40/255, 1.0),
  WpnBot = g_HackShooterVIP_ESPColor(120/255, 1.0, 120/255, 1.0),
  WpnPlayer = g_HackShooterVIP_ESPColor(1.0, 80/255, 80/255, 1.0),
  LineKnock = g_HackShooterVIP_ESPColor(1.0, 215/255, 0.0, 1.0),
  LineBot = g_HackShooterVIP_ESPColor(90/255, 1.0, 90/255, 1.0),
  LinePlayer = g_HackShooterVIP_ESPColor(1.0, 45/255, 45/255, 1.0),
}
function ESPShared.TYPScale()
  return 1.0
end
local g_HackShooterVIP_ESPTheme
do
  local ESP_VIS_THEME = {
    Key = "VIS_IN_SIGHT",
    Main = ESP_VIS_OK,
    Light = g_HackShooterVIP_ESPColor(1.0, 1.0, 1.0, 0.78),
    Text = g_HackShooterVIP_ESPColor(1.0, 1.0, 1.0, 1.0),
    Background = g_HackShooterVIP_ESPColor(0.04, 0.04, 0.05, 0.62),
    Empty = g_HackShooterVIP_ESPColor(0.2, 0.2, 0.22, 0.6)
  }
  local ESP_COVER_THEME = {
    Key = "VIS_OUT_OF_SIGHT",
    Main = ESP_VIS_COVER,
    Light = g_HackShooterVIP_ESPColor(1.0, 0.55, 0.5, 0.9),
    Text = g_HackShooterVIP_ESPColor(1.0, 0.92, 0.9, 1.0),
    Background = g_HackShooterVIP_ESPColor(0.16, 0.03, 0.03, 0.62),
    Empty = g_HackShooterVIP_ESPColor(0.3, 0.07, 0.07, 0.55)
  }

  function g_HackShooterVIP_ESPTheme(isBot)
    return ESPShared.CurrentCovered and ESP_COVER_THEME or ESP_VIS_THEME
  end
end
local g_HackShooterVIP_ESPValid = function(obj)
  if not obj then
    return false
  end
  if not slua or not slua.isValid then
    return false
  end
  local ok, valid = pcall(slua.isValid, obj)
  return ok and valid == true
end

function ESPShared.Finite(n)
  return type(n) == "number" and n == n and n > -math.huge and n < math.huge
end

function ESPShared.SafeNumber(value, fallback, lo, hi)
  local n = tonumber(value)
  if not ESPShared.Finite(n) then
    n = fallback
  end
  return math.max(lo, math.min(hi, n))
end

function ESPShared.VectorComponents(v)
  return tonumber(v.X), tonumber(v.Y), tonumber(v.Z)
end

function ESPShared.VectorValues(v)
  if v == nil then
    return nil
  end
  local ok, x, y, z = pcall(ESPShared.VectorComponents, v)
  if ok and ESPShared.Finite(x) and ESPShared.Finite(y) and ESPShared.Finite(z) and math.abs(x) < 1.0E12 and math.abs(y) < 1.0E12 and math.abs(z) < 1.0E12 then
    return x, y, z
  end
end

local g_HackShooterVIP_ESPNow = function()
  local t
  pcall(function()
    local w = slua and slua.getWorld and slua.getWorld() or nil
    if GameplayStaticsESP and w and GameplayStaticsESP.GetRealTimeSeconds then
      t = GameplayStaticsESP.GetRealTimeSeconds(w)
    end
  end)
  t = tonumber(t)
  if ESPShared.Finite(t) and 0 <= t then
    return t
  end
  return ESPShared.SafeNumber(g_HackShooterVIP_ShotESP.TimerClock, 0.0, 0.0, 1.0E12)
end
local g_HackShooterVIP_ESPWorld = function()
  local w
  pcall(function()
    if slua and slua.getWorld then
      w = slua.getWorld()
    end
  end)
  return w
end
local g_HackShooterVIP_ESPGetController = function()
  local pc
  pcall(function()
    local GDP = ESPGameplayData
    if GDP and GDP.GetPlayerController then
      pc = GDP.GetPlayerController()
    end
  end)
  if not g_HackShooterVIP_ESPValid(pc) then
    pcall(function()
      if slua_GameFrontendHUD then
        pc = slua_GameFrontendHUD:GetPlayerController()
      end
    end)
  end
  return g_HackShooterVIP_ESPValid(pc) and pc or nil
end
local g_HackShooterVIP_ESPGetLocalCharacter = function()
  local c
  pcall(function()
    local GDP = ESPGameplayData
    if GDP then
      if GDP.GetPlayerCharacter then
        c = GDP.GetPlayerCharacter()
      end
      if not g_HackShooterVIP_ESPValid(c) and GDP.GetLocalCharacter then
        c = GDP.GetLocalCharacter()
      end
    end
  end)
  if not g_HackShooterVIP_ESPValid(c) then
    local pc = g_HackShooterVIP_ESPGetController()
    pcall(function()
      if pc and pc.GetPawn then
        c = pc:GetPawn()
      end
    end)
  end
  return g_HackShooterVIP_ESPValid(c) and c or nil
end
local g_HackShooterVIP_ESPGetPlayerState = function(character)
  if not g_HackShooterVIP_ESPValid(character) then
    return nil
  end
  local ps
  pcall(function()
    if character.GetPlayerStateSafety then
      ps = character:GetPlayerStateSafety()
    end
  end)
  if not g_HackShooterVIP_ESPValid(ps) then
    pcall(function()
      if character.GetPlayerState then
        ps = character:GetPlayerState()
      end
    end)
  end
  if not g_HackShooterVIP_ESPValid(ps) then
    pcall(function()
      ps = character.PlayerState
    end)
  end
  return g_HackShooterVIP_ESPValid(ps) and ps or nil
end
local g_HackShooterVIP_ESPNormalizeName = function(value)
  if value == nil or value == false then
    return nil
  end
  local ok, text = pcall(tostring, value)
  if not ok or not text then
    return nil
  end
  text = text:gsub("^%s+", ""):gsub("%s+$", "")
  if text == "" or text == "nil" or text == "None" or text == "NULL" or text == "UNKNOWN" then
    return nil
  end
  if text:find("^userdata:") or text:find("^table:") then
    return nil
  end
  return text
end
local g_HackShooterVIP_ESPResolvePlayerName = function(character)
  if not g_HackShooterVIP_ESPValid(character) then
    return nil
  end
  local name
  local take = function(value)
    if not name then
      name = g_HackShooterVIP_ESPNormalizeName(value)
    end
  end
  pcall(function()
    if character.GetPlayerNameSafety then
      take(character:GetPlayerNameSafety())
    end
  end)
  pcall(function()
    if not name and character.GetPlayerName then
      take(character:GetPlayerName())
    end
  end)
  pcall(function()
    if not name then
      take(character.PlayerName)
    end
  end)
  pcall(function()
    if not name then
      take(character.NickName)
    end
  end)
  pcall(function()
    if not name then
      take(character.AIPlayerName)
    end
  end)
  pcall(function()
    if not name then
      take(character.BotName)
    end
  end)
  if not name then
    local ps = g_HackShooterVIP_ESPGetPlayerState(character)
    if ps then
      pcall(function()
        if ps.GetPlayerName then
          take(ps:GetPlayerName())
        end
      end)
      pcall(function()
        if not name then
          take(ps.PlayerName)
        end
      end)
      pcall(function()
        if not name then
          take(ps.PlayerNamePrivate)
        end
      end)
      pcall(function()
        if not name then
          take(ps.NickName)
        end
      end)
      pcall(function()
        if not name then
          take(ps.AccountName)
        end
      end)
      pcall(function()
        if not name then
          take(ps.AIPlayerName)
        end
      end)
    end
  end
  return name
end
local g_HackShooterVIP_ESPGetPlayerKey = function(character)
  local key
  pcall(function()
    if character.GetPlayerKey then
      key = character:GetPlayerKey()
    end
  end)
  if key == nil then
    pcall(function()
      key = character.PlayerKey
    end)
  end
  if key == nil then
    local ps = g_HackShooterVIP_ESPGetPlayerState(character)
    if ps then
      pcall(function()
        key = ps.PlayerKey
      end)
    end
  end
  if key == nil or tostring(key) == "" or tostring(key) == "0" or tostring(key) == "-1" then
    return tostring(character)
  end
  return tostring(key) .. "_" .. tostring(character)
end
local g_HackShooterVIP_ESPGetTeamID = function(character)
  if not g_HackShooterVIP_ESPValid(character) then
    return nil
  end
  local id
  pcall(function()
    if character.GetTeamID then
      id = character:GetTeamID()
    end
  end)
  if id == nil then
    pcall(function()
      id = character.TeamID
    end)
  end
  if id == nil then
    local ps = g_HackShooterVIP_ESPGetPlayerState(character)
    if ps then
      pcall(function()
        if ps.GetTeamID then
          id = ps:GetTeamID()
        end
      end)
      if id == nil then
        pcall(function()
          id = ps.TeamID
        end)
      end
    end
  end
  return id
end
local ESPFinishedLastBreath, ESPDeadPawnState
pcall(function()
  ESPFinishedLastBreath = import("ECharacterHealthStatus").FinishedLastBreath
end)
pcall(function()
  ESPDeadPawnState = EPawnState and EPawnState.Dead
end)
local ESPActorField = function(actor, key)
  return actor[key]
end
local ESPReadActorField = function(actor, key)
  local ok, value = pcall(ESPActorField, actor, key)
  if ok then
    return value
  end
end
local ESPReadActorMethod = function(actor, key, ...)
  local method = ESPReadActorField(actor, key)
  if type(method) == "function" then
    local ok, value = pcall(method, actor, ...)
    if ok then
      return value
    end
  end
end
local ESPActorDeadFlag = function(actor, key)
  local value = ESPReadActorField(actor, key)
  return value == true or value == 1
end
local g_HackShooterVIP_ESPIsAlive = function(character)
  if not g_HackShooterVIP_ESPValid(character) then
    return false
  end
  if ESPActorDeadFlag(character, "bDead") or ESPActorDeadFlag(character, "bIsDead") or ESPActorDeadFlag(character, "bIsDeadFlag") then
    return false
  end
  if ESPFinishedLastBreath ~= nil and ESPReadActorField(character, "HealthStatus") == ESPFinishedLastBreath then
    return false
  end
  if ESPDeadPawnState ~= nil and ESPReadActorMethod(character, "HasPawnState", ESPDeadPawnState) == true then
    return false
  end
  if ESPReadActorMethod(character, "IsDead") == true then
    return false
  end
  local alive = ESPReadActorMethod(character, "IsAlive")
  if type(alive) == "boolean" then
    return alive
  end
  local hp = ESPReadActorField(character, "Health")
  if type(hp) ~= "number" then
    hp = ESPReadActorField(character, "HP")
  end
  if type(hp) ~= "number" then
    hp = ESPReadActorMethod(character, "GetHealth")
  end
  if type(hp) == "number" then
    return hp == hp and 0 < hp
  end
  return true
end
local g_HackShooterVIP_ESPIsBot = function(character, key, providedCache, providedNow)
  if not g_HackShooterVIP_ESPValid(character) then
    return false
  end
  key = key or g_HackShooterVIP_ESPGetPlayerKey(character)
  local cache = providedCache or g_HackShooterVIP_ShotESP._BotCache
  local now = providedNow or g_HackShooterVIP_ShotESP.Now
  local entry = cache[key]
  if entry and now >= entry.Clock and now - entry.Clock < 2.0 then
    return entry.Value
  end
  local result
  local take = function(v)
    if result == nil and (v == true or v == false or v == 1 or v == 0) then
      result = v == true or v == 1
    end
  end
  pcall(function()
    if Game and Game.IsAI then
      take(Game:IsAI(character))
    end
  end)
  if result == nil then
    pcall(function()
      take(character.bIsAI)
    end)
  end
  if result == nil then
    pcall(function()
      if character.IsBot then
        take(character:IsBot())
      end
    end)
  end
  if result == nil then
    local ps = g_HackShooterVIP_ESPGetPlayerState(character)
    if ps then
      pcall(function()
        take(ps.bIsABot)
      end)
      pcall(function()
        take(ps.bIsBot)
      end)
      pcall(function()
        take(ps.bIsAI)
      end)
      if result == nil then
        pcall(function()
          if ps.IsBot then
            take(ps:IsBot())
          end
        end)
      end
    end
  end
  cache[key] = result ~= nil and {Value = result, Clock = now} or nil
  return result == true
end
local g_HackShooterVIP_ESPActorLocation = function(character)
  local loc
  if not g_HackShooterVIP_ESPValid(character) then
    return nil
  end
  pcall(function()
    if character.K2_GetActorLocation then
      loc = character:K2_GetActorLocation()
    elseif Game and Game.GetActorLocation then
      loc = Game:GetActorLocation(character)
    end
  end)
  return loc
end
local g_HackShooterVIP_ESPDistanceMeters = function(a, b)
  local ax, ay, az = ESPShared.VectorValues(a)
  local bx, by, bz = ESPShared.VectorValues(b)
  if not ax or not bx then
    return math.huge
  end
  local dx, dy, dz = ax - bx, ay - by, az - bz
  return math.sqrt(dx * dx + dy * dy + dz * dz) / 100.0
end
ESPShared.Frame = {
  Active = false,
  Entries = {},
  Pool = {},
  PoolLimit = 256,
  Now = 0,
  ViewAt = -999,
  Controllers = {},
  Transforms = {},
  TransformPool = {}
}

function ESPShared.Frame.Finish()
  local frame = ESPShared.Frame
  for actor, entry in pairs(frame.Entries) do
    frame.Entries[actor] = nil
    entry.Location = nil
    entry.LocationX = nil
    entry.LocationY = nil
    entry.LocationZ = nil
    entry.DistanceOrigin = nil
    entry.DistanceSquared = nil
    entry.DistanceMeters = nil
    entry.Alive = false
    entry.Projected = false
    entry.OnScreen = false
    entry.HasHead = false
    entry.HasFeet = false
    entry.PC = nil
    if #frame.Pool < frame.PoolLimit then
      frame.Pool[#frame.Pool + 1] = entry
    end
  end
  for pc in pairs(frame.Controllers) do
    frame.Controllers[pc] = nil
  end
  for state, value in pairs(frame.Transforms) do
    frame.Transforms[state] = nil
    if #frame.TransformPool < 4 then
      frame.TransformPool[#frame.TransformPool + 1] = value
    end
  end
  frame.DistanceOrigin = nil
  frame.OriginX = nil
  frame.OriginY = nil
  frame.OriginZ = nil
  frame.Pawns = nil
  frame.Active = false
end

function ESPShared.Frame.Begin(now)
  ESPShared.Frame.Finish()
  ESPShared.Frame.Now = now
  ESPShared.Frame.Active = true
end

function ESPShared.GetFrameRecord(actor)
  local frame = ESPShared.Frame
  local entry = frame.Active and frame.Entries[actor]
  if entry then
    return entry
  end
  entry = frame.Active and table.remove(frame.Pool) or nil
  entry = entry or {}
  entry.Alive = g_HackShooterVIP_ESPIsAlive(actor)
  entry.Projected = false
  entry.OnScreen = false
  entry.HasHead = false
  entry.HasFeet = false
  entry.Location = entry.Alive and g_HackShooterVIP_ESPActorLocation(actor) or nil
  entry.LocationX, entry.LocationY, entry.LocationZ = ESPShared.VectorValues(entry.Location)
  if not entry.LocationX then
    entry.Location = nil
  end
  if frame.Active and actor ~= nil then
    frame.Entries[actor] = entry
  end
  return entry
end

function ESPShared.GetFramePawns()
  if ESPShared.Frame.Active and ESPShared.Frame.Pawns then
    return ESPShared.Frame.Pawns
  end
  local pawns
  pcall(function()
    if Game and Game.GetAllPlayerPawns then
      pawns = Game:GetAllPlayerPawns()
    end
  end)
  if ESPShared.Frame.Active then
    ESPShared.Frame.Pawns = pawns
  end
  return pawns
end

function ESPShared.DistanceSquaredFrom(entry, origin)
  if not entry or not entry.LocationX then
    return math.huge
  end
  local frame = ESPShared.Frame
  if frame.Active and entry.DistanceOrigin == origin and entry.DistanceSquared ~= nil then
    return entry.DistanceSquared
  end
  local x, y, z
  if frame.Active and frame.DistanceOrigin == origin then
    x, y, z = frame.OriginX, frame.OriginY, frame.OriginZ
  else
    x, y, z = ESPShared.VectorValues(origin)
    if frame.Active then
      frame.DistanceOrigin = origin
      frame.OriginX = x
      frame.OriginY = y
      frame.OriginZ = z
    end
  end
  if not x then
    if frame.Active then
      entry.DistanceOrigin = origin
      entry.DistanceSquared = math.huge
      entry.DistanceMeters = nil
    end
    return math.huge
  end
  local dx, dy, dz = x - entry.LocationX, y - entry.LocationY, z - entry.LocationZ
  local squared = dx * dx + dy * dy + dz * dz
  if frame.Active then
    entry.DistanceOrigin = origin
    entry.DistanceSquared = squared
    entry.DistanceMeters = nil
  end
  return squared
end

function ESPShared.DistanceMetersFrom(entry, origin)
  local squared = ESPShared.DistanceSquaredFrom(entry, origin)
  if ESPShared.Frame.Active and entry.DistanceMeters ~= nil then
    return entry.DistanceMeters
  end
  local distance = math.sqrt(squared) / 100.0
  if ESPShared.Frame.Active then
    entry.DistanceMeters = distance
  end
  return distance
end

function ESPShared.InRange(entry, origin, maxRange)
  if not ESPShared.Finite(maxRange) or maxRange <= 0 then
    return maxRange >= ESPShared.DistanceMetersFrom(entry, origin)
  end
  local squared = ESPShared.DistanceSquaredFrom(entry, origin)
  if squared == math.huge then
    return false
  end
  local limit = maxRange * 100.0
  limit = limit * limit
  if math.abs(squared - limit) <= math.max(1, limit) * 1.0E-12 then
    return maxRange >= ESPShared.DistanceMetersFrom(entry, origin)
  end
  return squared < limit
end

function ESPShared.ProjectionControllerValid(pc)
  if pc == nil then
    return false
  end
  local frame = ESPShared.Frame
  if frame.Active then
    local cached = frame.Controllers[pc]
    if cached ~= nil then
      return cached
    end
    local valid = g_HackShooterVIP_ESPValid(pc)
    frame.Controllers[pc] = valid
    return valid
  end
  return g_HackShooterVIP_ESPValid(pc)
end

function ESPShared.CanvasTransform(state)
  local frame = ESPShared.Frame
  local value = frame.Active and frame.Transforms[state]
  local rx, ry, rox, roy = state.CanvasScaleX, state.CanvasScaleY, state.CanvasOffsetX, state.CanvasOffsetY
  if not value or value.RX ~= rx or value.RY ~= ry or value.ROX ~= rox or value.ROY ~= roy then
    value = value or frame.Active and table.remove(frame.TransformPool) or {}
    value.RX = rx
    value.RY = ry
    value.ROX = rox
    value.ROY = roy
    value.SX = ESPShared.SafeNumber(rx, 1, 1.0E-5, 100)
    value.SY = ESPShared.SafeNumber(ry, 1, 1.0E-5, 100)
    value.OX = ESPShared.SafeNumber(rox, 0, -1.0E7, 1.0E7)
    value.OY = ESPShared.SafeNumber(roy, 0, -1.0E7, 1.0E7)
    if frame.Active then
      frame.Transforms[state] = value
    end
  end
  return value.SX, value.SY, value.OX, value.OY
end

function ESPShared.AssignProbeVector(vector, x, y, z)
  vector.X = x
  vector.Y = y
  vector.Z = z
end

function ESPShared.UpdateProbeVector(vector, x, y, z)
  if vector and pcall(ESPShared.AssignProbeVector, vector, x, y, z) then
    return vector
  end
  return g_HackShooterVIP_ESPV3(x, y, z)
end

local g_HackShooterVIP_ESPFilterEnemies = function(list, myLocation, maxRange, alive)
  for key in pairs(alive) do
    alive[key] = nil
  end
  local count, kept, realCount, botCount = #list, 0, 0, 0
  maxRange = tonumber(maxRange) or 450.0
  if maxRange ~= maxRange or maxRange <= 0 or maxRange == math.huge then
    maxRange = 450.0
  end
  for i = 1, count do
    local item = list[i]
    local character = item and item.Character
    local snapshot = item and item.Key and ESPShared.GetFrameRecord(character)
    if snapshot and snapshot.Alive then
      local location = snapshot.Location
      local distance = ESPShared.DistanceMetersFrom(snapshot, myLocation)
      if maxRange >= distance then
        item.Distance = distance
        kept = kept + 1
        list[kept] = item
        alive[item.Key] = true
        if item.IsBot then
          botCount = botCount + 1
        else
          realCount = realCount + 1
        end
      end
    end
  end
  for i = kept + 1, count do
    list[i] = nil
  end
  return realCount, botCount
end
local g_HackShooterVIP_ESPGetCharacterVerticalBounds = function(character, cachedLocation)
  if not g_HackShooterVIP_ESPValid(character) then
    return nil, nil
  end
  local center, halfHeight, capsule
  pcall(function()
    if character.GetCapsuleComponent then
      capsule = character:GetCapsuleComponent()
    elseif character.CapsuleComponent then
      capsule = character.CapsuleComponent
    end
  end)
  if capsule and g_HackShooterVIP_ESPValid(capsule) then
    pcall(function()
      if capsule.K2_GetComponentLocation then
        center = capsule:K2_GetComponentLocation()
      elseif capsule.GetComponentLocation then
        center = capsule:GetComponentLocation()
      end
      if capsule.GetScaledCapsuleHalfHeight then
        halfHeight = capsule:GetScaledCapsuleHalfHeight()
      elseif capsule.GetUnscaledCapsuleHalfHeight then
        halfHeight = capsule:GetUnscaledCapsuleHalfHeight()
      elseif capsule.CapsuleHalfHeight then
        halfHeight = capsule.CapsuleHalfHeight
      end
    end)
  end
  local cx, cy, cz = ESPShared.VectorValues(center)
  if center and not cx then
    center = nil
  end
  center = center or cachedLocation
  if not center then
    pcall(function()
      if character.K2_GetActorLocation then
        center = character:K2_GetActorLocation()
      end
    end)
  end
  if not center then
    pcall(function()
      if Game and Game.GetActorLocation then
        center = Game:GetActorLocation(character)
      end
    end)
  end
  if not cx then
    cx, cy, cz = ESPShared.VectorValues(center)
  end
  if not cx then
    return nil, nil
  end
  halfHeight = tonumber(halfHeight)
  if not ESPShared.Finite(halfHeight) or halfHeight < 10 or 200 < halfHeight then
    halfHeight = 85
    pcall(function()
      if character.bIsCrouched then
        halfHeight = 60
      end
      if character.IsProne and character:IsProne() then
        halfHeight = 25
      end
    end)
  end
  return center, halfHeight, cx, cy, cz
end
local g_HackShooterVIP_ESPGetCharacterBoxLocs = function(character, cachedLocation)
  local center, halfHeight, x, y, z = g_HackShooterVIP_ESPGetCharacterVerticalBounds(character, cachedLocation)
  if not x or not halfHeight then
    return nil, nil
  end
  local headLoc = g_HackShooterVIP_ESPV3(x, y, z + halfHeight)
  local feetLoc = g_HackShooterVIP_ESPV3(x, y, z - halfHeight)
  return headLoc, feetLoc, center
end
local ESPWidgetPool = {}
do
  local shapes = {
    Line = {
      Fields = {
        "Widget",
        "Slot",
        "PosVec",
        "SizeVec",
        "VectorReuseDisabled"
      },
      Check = {"Widget", "Slot"},
      Limit = 256
    },
    NameV2 = {
      Fields = {
        "Widget",
        "Text",
        "DistanceText",
        "TextSlot",
        "DistanceSlot",
        "Slot"
      },
      Check = {
        "Widget",
        "Text",
        "DistanceText",
        "TextSlot",
        "DistanceSlot",
        "Slot"
      },
      Limit = 16
    },
    Decor = {
      Fields = {
        "Widget",
        "Slot",
        "Groups"
      },
      Check = {"Widget", "Slot"},
      Limit = 8
    },
    Header = {
      Fields = {
        "Widget",
        "Slot",
        "Groups"
      },
      Check = {"Widget", "Slot"},
      Limit = 8
    }
  }
  local remove = function(widget)
    if widget then
      pcall(function()
        widget:RemoveFromParent()
      end)
    end
  end
  local weight = function(data)
    local count = 1
    if data.Groups then
      for _, group in pairs(data.Groups) do
        count = count + #group
      end
    elseif data.Text then
      count = data.BottomLine and 6 or 3
    end
    return count
  end
  local resetGroups = function(groups)
    if not groups then
      return
    end
    for _, group in pairs(groups) do
      for field in pairs(group) do
        if type(field) ~= "number" then
          group[field] = nil
        end
      end
      for _, piece in ipairs(group) do
        local w, s, pv, sv, disabled = piece.Widget, piece.Slot, piece.PosVec, piece.SizeVec, piece.VectorReuseDisabled
        for field in pairs(piece) do
          piece[field] = nil
        end
        piece.Widget, piece.Slot, piece.PosVec, piece.SizeVec, piece.VectorReuseDisabled = w, s, pv, sv, disabled
        piece.Visible = false
      end
    end
  end

  function ESPWidgetPool.New(capacity)
    return {
      Bins = {},
      Canvas = nil,
      Enabled = true,
      Weight = 0,
      Capacity = capacity,
      Reused = 0,
      Released = 0,
      Created = 0,
      Discarded = 0
    }
  end

  ESPWidgetPool.V2 = ESPWidgetPool.New(1024)

  function ESPWidgetPool.Flush(pool)
    for kind, bin in pairs(pool.Bins) do
      for i = #bin, 1, -1 do
        local item = bin[i]
        bin[i] = nil
        remove(item.Widget)
        for key in pairs(item) do
          item[key] = nil
        end
      end
      pool.Bins[kind] = nil
    end
    pool.Canvas = nil
    pool.Weight = 0
  end

  function ESPWidgetPool.Tag(pool, kind, canvas, data)
    if pool.Canvas ~= canvas then
      ESPWidgetPool.Flush(pool)
      pool.Canvas = canvas
    end
    data.PoolOwner = pool
    data.PoolKind = kind
    data.PoolCanvas = canvas
    pool.Created = pool.Created + 1
    return data
  end

  function ESPWidgetPool.Release(data)
    if data.PoolReleased then
      return true
    end
    local pool, kind, canvas = data.PoolOwner, data.PoolKind, data.PoolCanvas
    if not (pool and pool.Enabled) or pool.Canvas ~= canvas or data.Broken or not g_HackShooterVIP_ESPValid(data.Widget) then
      return false
    end
    local shape = shapes[kind]
    if not shape then
      return false
    end
    local bin = pool.Bins[kind]
    if not bin then
      bin = {}
      pool.Bins[kind] = bin
    end
    local cost = weight(data)
    if #bin >= shape.Limit or pool.Weight + cost > pool.Capacity then
      return false
    end
    local ok = pcall(function()
      data.Widget:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
      if data.Text then
        data.Text:SetText("")
      end
      if data.DistanceText then
        data.DistanceText:SetText("")
      end
      if data.Groups then
        for _, group in pairs(data.Groups) do
          for _, piece in ipairs(group) do
            if piece.Broken then
              error("POOL_BROKEN_PIECE")
            end
            if piece.Visible ~= false then
              piece.Widget:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
            end
          end
        end
      end
    end)
    if not ok then
      return false
    end
    resetGroups(data.Groups)
    local item = {Weight = cost}
    for _, field in ipairs(shape.Fields) do
      item[field] = data[field]
    end
    for field in pairs(data) do
      data[field] = nil
    end
    data.PoolReleased = true
    bin[#bin + 1] = item
    pool.Weight = pool.Weight + cost
    pool.Released = pool.Released + 1
    return true
  end

  function ESPWidgetPool.Take(pool, kind, canvas)
    if pool.Canvas ~= canvas then
      ESPWidgetPool.Flush(pool)
      pool.Canvas = canvas
    end
    if not pool.Enabled then
      return nil
    end
    local shape, bin = shapes[kind], pool.Bins[kind]
    if not shape or not bin then
      return nil
    end
    while 0 < #bin do
      local item = bin[#bin]
      bin[#bin] = nil
      pool.Weight = pool.Weight - item.Weight
      local valid = true
      for _, field in ipairs(shape.Check) do
        if not g_HackShooterVIP_ESPValid(item[field]) then
          valid = false
          break
        end
      end
      if valid and item.Groups then
        for _, group in pairs(item.Groups) do
          for _, piece in ipairs(group) do
            if not g_HackShooterVIP_ESPValid(piece.Widget) or not g_HackShooterVIP_ESPValid(piece.Slot) then
              valid = false
              break
            end
          end
          if not valid then
            break
          end
        end
      end
      if valid then
        local ok, parent = pcall(function()
          return item.Widget:GetParent()
        end)
        valid = ok and parent == canvas
      end
      if valid then
        local data = {
          PoolOwner = pool,
          PoolKind = kind,
          PoolCanvas = canvas
        }
        for _, field in ipairs(shape.Fields) do
          data[field] = item[field]
        end
        resetGroups(data.Groups)
        pool.Reused = pool.Reused + 1
        return data
      end
      remove(item.Widget)
      pool.Discarded = pool.Discarded + 1
      for key in pairs(item) do
        item[key] = nil
      end
    end
    return nil
  end
end
local g_HackShooterVIP_ESPDestroyWidgetData = function(data)
  if not data then
    return
  end
  if ESPWidgetPool.Release(data) then
    return
  end
  for _, field in ipairs({
    "Widget",
    "Container",
    "Text",
    "DistanceText"
  }) do
    local widget = data[field]
    if g_HackShooterVIP_ESPValid(widget) then
      pcall(function()
        widget:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
      end)
      pcall(function()
        widget:RemoveFromParent()
      end)
    end
  end
end
local g_HackShooterVIP_ESPDestroyMark = function(mark)
  if not mark then
    return
  end
  for _, set in ipairs({ mark.Box or {}, mark.PlateBorder or {}, mark.Dot or {} }) do
    for _, data in pairs(set) do
      g_HackShooterVIP_ESPDestroyWidgetData(data)
    end
  end
  g_HackShooterVIP_ESPDestroyWidgetData(mark.PlateFill)
  g_HackShooterVIP_ESPDestroyWidgetData(mark.TeamBadge)
  g_HackShooterVIP_ESPDestroyWidgetData(mark.HpTrack)
  g_HackShooterVIP_ESPDestroyWidgetData(mark.HpFill)
  g_HackShooterVIP_ESPDestroyWidgetData(mark.Name)
  g_HackShooterVIP_ESPDestroyWidgetData(mark.TeamText)
  g_HackShooterVIP_ESPDestroyWidgetData(mark.Dist)
  g_HackShooterVIP_ESPDestroyWidgetData(mark.Weapon)
  g_HackShooterVIP_ESPDestroyWidgetData(mark.WeaponIcon)
  g_HackShooterVIP_ESPDestroyWidgetData(mark.FlagIcon)
  g_HackShooterVIP_ESPDestroyWidgetData(mark.FlagText)
end
local g_HackShooterVIP_ESPResetWidgets = function()
  local radarUI = g_HackShooterVIP_ShotESP.RadarUI
  if radarUI then
    for _, eventName in ipairs({
      "ToggleEvent",
      "CloseEvent"
    }) do
      local event = radarUI[eventName]
      local handle = radarUI[eventName .. "Handle"]
      if event and handle ~= nil then
        pcall(function()
          event:Remove(handle)
        end)
      end
    end
    for _, widgetName in ipairs({
      "ToggleLabel",
      "ToggleButton",
      "CloseLabel",
      "CloseButton"
    }) do
      local widget = radarUI[widgetName]
      if widget and g_HackShooterVIP_ESPValid(widget) then
        pcall(function()
          widget:RemoveFromParent()
        end)
      end
    end
  end
  g_HackShooterVIP_ShotESP.RadarUI = nil
  g_HackShooterVIP_ShotESP.RadarCanvas = nil
  ESPWidgetPool.V2.Enabled = false
  for _, data in pairs(g_HackShooterVIP_ShotESP.Lines) do
    g_HackShooterVIP_ESPDestroyWidgetData(data)
  end
  for _, mark in pairs(g_HackShooterVIP_ShotESP.Marks or {}) do
    g_HackShooterVIP_ESPDestroyMark(mark)
  end
  g_HackShooterVIP_ShotESP.Marks = {}
  for _, data in pairs(g_HackShooterVIP_ShotESP.Names) do
    g_HackShooterVIP_ESPDestroyWidgetData(data)
  end
  for _, data in pairs(g_HackShooterVIP_ShotESP.RadarLines or {}) do
    g_HackShooterVIP_ESPDestroyWidgetData(data)
  end
  for _, group in pairs(g_HackShooterVIP_ShotESP.Boxes) do
    for _, data in ipairs(group) do
      g_HackShooterVIP_ESPDestroyWidgetData(data)
    end
  end
  for _, group in pairs(g_HackShooterVIP_ShotESP.HealthBars) do
    for _, data in ipairs(group) do
      g_HackShooterVIP_ESPDestroyWidgetData(data)
    end
  end
  for _, group in pairs(g_HackShooterVIP_ShotESP.Skeletons) do
    for _, data in ipairs(group) do
      g_HackShooterVIP_ESPDestroyWidgetData(data)
    end
  end
  for _, group in pairs(g_HackShooterVIP_ShotESP.Headers) do
    for _, data in ipairs(group) do
      g_HackShooterVIP_ESPDestroyWidgetData(data)
    end
  end
  for _, group in pairs(g_HackShooterVIP_ShotESP.Footers) do
    for _, data in ipairs(group) do
      g_HackShooterVIP_ESPDestroyWidgetData(data)
    end
  end
  g_HackShooterVIP_ShotESP.Lines = {}
  g_HackShooterVIP_ShotESP.RadarLines = {}
  g_HackShooterVIP_ShotESP.Names = {}
  g_HackShooterVIP_ShotESP.Boxes = {}
  g_HackShooterVIP_ShotESP.HealthBars = {}
  g_HackShooterVIP_ShotESP.Skeletons = {}
  for _, data in pairs(g_HackShooterVIP_ShotESP.HeaderRoots) do
    g_HackShooterVIP_ESPDestroyWidgetData(data)
  end
  g_HackShooterVIP_ShotESP.HeaderRoots = {}
  g_HackShooterVIP_ShotESP.Headers = {}
  g_HackShooterVIP_ShotESP.Footers = {}
  g_HackShooterVIP_ShotESP.BuildStage = {}
  g_HackShooterVIP_ShotESP.BoneNameCache = {}
  for _, data in pairs(g_HackShooterVIP_ShotESP.Decorations) do
    g_HackShooterVIP_ESPDestroyWidgetData(data)
  end
  g_HackShooterVIP_ShotESP.Decorations = {}
  if g_HackShooterVIP_ShotESP.Counter then
    g_HackShooterVIP_ESPDestroyWidgetData(g_HackShooterVIP_ShotESP.Counter)
  end
  g_HackShooterVIP_ShotESP.Counter = nil
  g_HackShooterVIP_ShotESP.Canvas = nil
  g_HackShooterVIP_ShotESP.RootUI = nil
  g_HackShooterVIP_ShotESP.Enemies = {}
  g_HackShooterVIP_ShotESP.Active = {}
  g_HackShooterVIP_ShotESP.Alive = {}
  g_HackShooterVIP_ShotESP.BoneMeshes = {}
  g_HackShooterVIP_ShotESP.BonePoints = {}
  g_HackShooterVIP_ShotESP.TemplateFont = nil
  g_HackShooterVIP_ShotESP.TemplateFontObject = nil
  g_HackShooterVIP_ShotESP.TemplateTypeface = nil
  g_HackShooterVIP_ShotESP.TemplateColorAndOpacity = nil
  g_HackShooterVIP_ShotESP.ViewportW, g_HackShooterVIP_ShotESP.ViewportH = nil, nil
  g_HackShooterVIP_ShotESP.RawViewportW, g_HackShooterVIP_ShotESP.RawViewportH = nil, nil
  g_HackShooterVIP_ShotESP.TracerOrigin = nil
  g_HackShooterVIP_ShotESP.LastScanClock = -999.0
  g_HackShooterVIP_ShotESP.LastTransformClock = -999.0
  g_HackShooterVIP_ShotESP.LastController = nil
  g_HackShooterVIP_ShotESP.LastPawn = nil
  g_HackShooterVIP_ShotESP._BotCache = {}
  g_HackShooterVIP_ShotESP.RealCount = 0
  g_HackShooterVIP_ShotESP.BotCount = 0
  ESPWidgetPool.Flush(ESPWidgetPool.V2)
  ESPWidgetPool.V2.Enabled = true
end
local g_HackShooterVIP_ESPGetCanvas = function()
  if g_HackShooterVIP_ESPValid(g_HackShooterVIP_ShotESP.Canvas) then
    return g_HackShooterVIP_ShotESP.Canvas
  end
  local root
  pcall(function()
    local InGameUITools = require("GameLua.Mod.BaseMod.Common.UI.InGameUITools")
    if InGameUITools and InGameUITools.GetMainControlBaseUI then
      root = InGameUITools.GetMainControlBaseUI()
    end
  end)
  if not g_HackShooterVIP_ESPValid(root) then
    return nil
  end
  g_HackShooterVIP_ShotESP.RootUI = root
  local canvas
  pcall(function()
    if g_HackShooterVIP_ESPValid(root.CanvasPanel_0) then
      canvas = root.CanvasPanel_0
    elseif g_HackShooterVIP_ESPValid(root.CanvasPanel_42) then
      canvas = root.CanvasPanel_42
    end
  end)
  if g_HackShooterVIP_ESPValid(canvas) then
    g_HackShooterVIP_ShotESP.Canvas = canvas
    return canvas
  end
  return nil
end
local g_HackShooterVIP_ESPGetTemplateTextStyle = function()
  if g_HackShooterVIP_ESPValid(g_HackShooterVIP_ShotESP.TemplateFontObject) then
    return g_HackShooterVIP_ShotESP.TemplateFont
  end
  local visited = 0

  local function scanWidget(w, depth)
    if not w or 6 < depth or 250 < visited then
      return false
    end
    if not g_HackShooterVIP_ESPValid(w) then
      return false
    end
    visited = visited + 1
    local found = false
    pcall(function()
      if w.SetText and w.SetFont and w.Font then
        local f = w.Font
        if f and g_HackShooterVIP_ESPValid(f.FontObject) then
          g_HackShooterVIP_ShotESP.TemplateFont = f
          g_HackShooterVIP_ShotESP.TemplateFontObject = f.FontObject
          pcall(function()
            g_HackShooterVIP_ShotESP.TemplateTypeface = f.TypefaceFontName
          end)
          pcall(function()
            g_HackShooterVIP_ShotESP.TemplateColorAndOpacity = w.ColorAndOpacity
          end)
          found = true
        end
      end
    end)
    if found then
      return true
    end
    local childCount = 0
    pcall(function()
      if w.GetChildrenCount then
        childCount = tonumber(w:GetChildrenCount()) or 0
      end
    end)
    for i = 0, childCount - 1 do
      local child
      pcall(function()
        child = w:GetChildAt(i)
      end)
      if child and scanWidget(child, depth + 1) then
        return true
      end
    end
    local treeRoot
    pcall(function()
      if w.WidgetTree and w.WidgetTree.RootWidget then
        treeRoot = w.WidgetTree.RootWidget
      end
    end)
    if treeRoot and treeRoot ~= w and scanWidget(treeRoot, depth + 1) then
      return true
    end
    return false
  end

  local canvas = g_HackShooterVIP_ESPGetCanvas()
  if canvas then
    scanWidget(canvas, 0)
  end
  if not g_HackShooterVIP_ESPValid(g_HackShooterVIP_ShotESP.TemplateFontObject) and g_HackShooterVIP_ESPValid(g_HackShooterVIP_ShotESP.RootUI) then
    scanWidget(g_HackShooterVIP_ShotESP.RootUI, 0)
  end
  if not g_HackShooterVIP_ESPValid(g_HackShooterVIP_ShotESP.TemplateFontObject) and slua and slua.loadObject then
    for _, path in ipairs({
      "/Engine/EngineFonts/Roboto.Roboto",
      "/Engine/EngineFonts/Roboto",
      "/Engine/EngineFonts/DroidSansFallback.DroidSansFallback"
    }) do
      local ok, obj = pcall(slua.loadObject, path)
      if ok and g_HackShooterVIP_ESPValid(obj) then
        g_HackShooterVIP_ShotESP.TemplateFontObject = obj
        break
      end
    end
  end
  return g_HackShooterVIP_ShotESP.TemplateFont
end
local g_HackShooterVIP_ESPViewport = function(pc)
  local w, h
  local take = function(x, y)
    x, y = tonumber(x), tonumber(y)
    if ESPShared.Finite(x) and ESPShared.Finite(y) and 200 < x and 200 < y and x < 1000000.0 and y < 1000000.0 then
      w, h = x, y
      return true
    end
  end
  pcall(function()
    if WidgetLayoutLibrary and WidgetLayoutLibrary.GetViewportSize then
      local v = WidgetLayoutLibrary.GetViewportSize(pc)
      if v then
        take(v.X, v.Y)
      end
    end
  end)
  if not w then
    pcall(function()
      local x, y = pc:GetViewportSize()
      take(x, y)
    end)
  end
  if not w then
    pcall(function()
      local v = g_HackShooterVIP_ESPV2(0, 0)
      pc:GetViewportSize(v)
      take(v.X, v.Y)
    end)
  end
  if not w then
    pcall(function()
      local x, y = pc:GetViewportSize(0, 0)
      take(x, y)
    end)
  end
  return w or 2400.0, h or 1080.0
end
local g_HackShooterVIP_ESPGetCanvasLocalSize = function()
  local canvas = g_HackShooterVIP_ESPGetCanvas()
  if not g_HackShooterVIP_ESPValid(canvas) then
    return nil, nil
  end
  local cw, ch
  pcall(function()
    local geo = canvas:GetCachedGeometry()
    if not geo then
      return
    end
    local size
    if geo.GetLocalSize then
      size = geo:GetLocalSize()
    elseif SlateBlueprintLibrary and SlateBlueprintLibrary.GetLocalSize then
      size = SlateBlueprintLibrary.GetLocalSize(geo)
    end
    if size and ESPShared.Finite(size.X) and ESPShared.Finite(size.Y) and size.X > 100 and size.Y > 100 then
      cw, ch = tonumber(size.X), tonumber(size.Y)
    end
  end)
  return cw, ch
end
local g_HackShooterVIP_ESPUpdateCanvasTransform = function(pc)
  local canvas = g_HackShooterVIP_ESPGetCanvas()
  if not g_HackShooterVIP_ESPValid(canvas) then
    return false
  end
  local calibrated = false
  pcall(function()
    if SlateBlueprintLibrary and SlateBlueprintLibrary.AbsoluteToLocal then
      local geo = canvas:GetCachedGeometry()
      if geo then
        local p0 = SlateBlueprintLibrary.AbsoluteToLocal(geo, g_HackShooterVIP_ESPV2(0, 0))
        local p1 = SlateBlueprintLibrary.AbsoluteToLocal(geo, g_HackShooterVIP_ESPV2(100, 100))
        if p0 and p1 and ESPShared.Finite(p0.X) and ESPShared.Finite(p0.Y) and ESPShared.Finite(p1.X) and ESPShared.Finite(p1.Y) and math.abs(p0.X) < 1.0E7 and math.abs(p0.Y) < 1.0E7 and p1.X > p0.X and p1.Y > p0.Y and p1.X - p0.X < 10000 and p1.Y - p0.Y < 10000 then
          g_HackShooterVIP_ShotESP.CanvasScaleX = (p1.X - p0.X) / 100.0
          g_HackShooterVIP_ShotESP.CanvasScaleY = (p1.Y - p0.Y) / 100.0
          g_HackShooterVIP_ShotESP.CanvasOffsetX = p0.X
          g_HackShooterVIP_ShotESP.CanvasOffsetY = p0.Y
          calibrated = true
        end
      end
    end
  end)
  if not calibrated then
    local scale = 1.0
    pcall(function()
      if WidgetLayoutLibrary and WidgetLayoutLibrary.GetViewportScale then
        local s = WidgetLayoutLibrary.GetViewportScale(pc)
        if ESPShared.Finite(s) and 0.01 <= s and s <= 100 then
          scale = s
        end
      end
    end)
    g_HackShooterVIP_ShotESP.CanvasScaleX = 1.0 / scale
    g_HackShooterVIP_ShotESP.CanvasScaleY = 1.0 / scale
    g_HackShooterVIP_ShotESP.CanvasOffsetX = 0.0
    g_HackShooterVIP_ShotESP.CanvasOffsetY = 0.0
  end
  return true
end
local g_HackShooterVIP_ESPProject = function(pc, worldLoc)
  local frame = ESPShared.Frame
  if not frame.RawPixel then
    frame.RawPixel = g_HackShooterVIP_ESPV2(0, 0)
  end
  local pix = ESPShared.ProjectRaw(pc, worldLoc, frame.Active and frame.RawPixel or nil)
  if not pix then
    return nil
  end
  local sx, sy, ox, oy = ESPShared.CanvasTransform(g_HackShooterVIP_ShotESP)
  return g_HackShooterVIP_ESPV2(pix.X * sx + ox, pix.Y * sy + oy)
end
local g_HackShooterVIP_ESPActorOnScreen = function(head, feet, minX, minY, maxX, maxY)
  local usable = function(p)
    return p and ESPShared.Finite(p.X) and ESPShared.Finite(p.Y)
  end
  head = usable(head) and head or nil
  feet = usable(feet) and feet or nil
  if not head and not feet then
    return false
  end
  head = head or feet
  feet = feet or head
  local hx, hy = head.X, head.Y
  local fx, fy = feet.X, feet.Y
  if math.abs(hx - fx) > (maxX - minX) * 0.75 then return false end
  local cx, cy = (hx + fx) * 0.5, (hy + fy) * 0.5
  return cx > (minX + 52.0) and cx < (maxX - 52.0) and cy > (minY + 30.0) and cy < (maxY - 20.0)
end

function ESPShared.ViewSize(pc)
  local now = ESPShared.Frame.Active and ESPShared.Frame.Now or g_HackShooterVIP_ESPNow()
  if not ESPShared.Frame.Active or ESPShared.Frame.ViewPC ~= pc or now < ESPShared.Frame.ViewAt or now - ESPShared.Frame.ViewAt >= 0.25 then
    ESPShared.Frame.ViewW, ESPShared.Frame.ViewH = g_HackShooterVIP_ESPViewport(pc)
    ESPShared.Frame.ViewPC = pc
    ESPShared.Frame.ViewAt = now
  end
  return ESPShared.Frame.ViewW, ESPShared.Frame.ViewH
end

function ESPShared.NativeProject(pc, location, pix)
  return pc:ProjectWorldLocationToScreen(location, pix, true)
end

function ESPShared.ActorProbeLocations(actor, entry)
  local center, height, x, y, z = g_HackShooterVIP_ESPGetCharacterVerticalBounds(actor, entry.Location)
  if not x or not height then
    return nil, nil
  end
  entry.WorldHead = ESPShared.UpdateProbeVector(entry.WorldHead, x, y, z + height)
  entry.WorldFeet = ESPShared.UpdateProbeVector(entry.WorldFeet, x, y, z - height)
  return entry.WorldHead, entry.WorldFeet
end

function ESPShared.GetCameraBasis(pc)
  local frame = ESPShared.Frame
  local now = frame.Active and frame.Now or g_HackShooterVIP_ESPNow()
  if frame.Active and frame.CamPC == pc and frame.CamAt == now and frame.CamBasis then
    return frame.CamBasis
  end
  local basis = nil
  pcall(function()
    local cm = pc.PlayerCameraManager
    if not cm then return end
    local camLoc, camRot, fov
    pcall(function()
      local pov = cm.CameraCachePrivate and cm.CameraCachePrivate.POV
      if pov and pov.Location and pov.Rotation then
        camLoc = pov.Location
        camRot = pov.Rotation
        fov = tonumber(pov.FOV)
      end
    end)
    if not camLoc and cm.GetCameraLocation then camLoc = cm:GetCameraLocation() end
    if not camRot and cm.GetCameraRotation then camRot = cm:GetCameraRotation() end
    if not camRot and pc.GetControlRotation then camRot = pc:GetControlRotation() end
    if not fov or fov <= 1.0 or fov > 180.0 then
      pcall(function() fov = tonumber(cm:GetFOVAngle()) end)
    end
    if not fov or fov <= 1.0 or fov > 180.0 then
      pcall(function() fov = tonumber(cm.DefaultFOV) end)
    end
    if not fov or fov <= 1.0 or fov > 180.0 then
      fov = (_G.LexusState and _G.LexusState.CustomTextData and tonumber(_G.LexusState.CustomTextData.IpadViewFOV)) or 90.0
    end
    if not camLoc or not camRot then return end
    local radPitch = (tonumber(camRot.Pitch) or 0) * (math.pi / 180.0)
    local radYaw = (tonumber(camRot.Yaw) or 0) * (math.pi / 180.0)
    local radRoll = (tonumber(camRot.Roll) or 0) * (math.pi / 180.0)
    local SP, CP = math.sin(radPitch), math.cos(radPitch)
    local SY, CY = math.sin(radYaw), math.cos(radYaw)
    local SR, CR = math.sin(radRoll), math.cos(radRoll)
    local vw, vh = ESPShared.ViewSize(pc)
    local cx, cy = vw * 0.5, vh * 0.5
    local projScale = cx / math.tan(fov * (math.pi / 360.0))
    basis = {
      lx = tonumber(camLoc.X) or 0, ly = tonumber(camLoc.Y) or 0, lz = tonumber(camLoc.Z) or 0,
      ax0 = CP * CY, ax1 = CP * SY, ax2 = SP,
      ay0 = SR * SP * CY - CR * SY, ay1 = SR * SP * SY + CR * CY, ay2 = -SR * CP,
      az0 = -(CR * SP * CY + SR * SY), az1 = CY * SR - CR * SP * SY, az2 = CR * CP,
      cx = cx, cy = cy, projScale = projScale, vw = vw, vh = vh
    }
  end)
  if frame.Active then
    frame.CamPC = pc
    frame.CamAt = now
    frame.CamBasis = basis
  end
  return basis
end

function ESPShared.ProjectRaw(pc, location, pix)
  if not ESPShared.VectorValues(location) or not ESPShared.ProjectionControllerValid(pc) then
    return nil
  end
  local b = ESPShared.GetCameraBasis(pc)
  if b then
    local dx = (tonumber(location.X) or 0) - b.lx
    local dy = (tonumber(location.Y) or 0) - b.ly
    local dz = (tonumber(location.Z) or 0) - b.lz
    local tx = dx * b.ay0 + dy * b.ay1 + dz * b.ay2
    local ty = dx * b.az0 + dy * b.az1 + dz * b.az2
    local tz = dx * b.ax0 + dy * b.ax1 + dz * b.ax2
    if tz < 1.0 then
      return nil
    end
    local sx = b.cx + tx * b.projScale / tz
    local sy = b.cy - ty * b.projScale / tz
    if not (ESPShared.Finite(sx) and ESPShared.Finite(sy)) or math.abs(sx) >= 1.0E7 or math.abs(sy) >= 1.0E7 then
      return nil
    end
    pix = pix or g_HackShooterVIP_ESPV2(0, 0)
    pix.X = sx
    pix.Y = sy
    return pix
  end
  pix = pix or g_HackShooterVIP_ESPV2(0, 0)
  pix.X = 0
  pix.Y = 0
  local ok, result, out = pcall(ESPShared.NativeProject, pc, location, pix)
  if out then
    pix = out
  end
  local good, x, y = pcall(function()
    return tonumber(pix.X), tonumber(pix.Y)
  end)
  if not (ok and good and ESPShared.Finite(x) and ESPShared.Finite(y)) or math.abs(x) >= 1.0E7 or math.abs(y) >= 1.0E7 then
    return nil
  end
  if result ~= true and result ~= 1 and (result ~= nil or x == 0 and y == 0) then
    return nil
  end
  return pix
end

function ESPShared.ProbeActor(pc, actor)
  local entry = ESPShared.GetFrameRecord(actor)
  if entry.Projected and entry.PC == pc then
    return entry
  end
  entry.Projected = true
  entry.PC = pc
  entry.OnScreen = false
  if not entry.Alive or not entry.Location then
    return entry
  end
  local ok, head, feet = pcall(ESPShared.ActorProbeLocations, actor, entry)
  if not ok then
    return entry
  end
  entry.RawHead = entry.RawHead or g_HackShooterVIP_ESPV2(0, 0)
  entry.RawFeet = entry.RawFeet or g_HackShooterVIP_ESPV2(0, 0)
  local hp = ESPShared.ProjectRaw(pc, head, entry.RawHead)
  local fp = ESPShared.ProjectRaw(pc, feet, entry.RawFeet)
  if hp then
    entry.RawHead = hp
  end
  if fp then
    entry.RawFeet = fp
  end
  entry.HasHead = hp ~= nil
  entry.HasFeet = fp ~= nil
  local width, height = ESPShared.ViewSize(pc)
  entry.OnScreen = hp ~= nil and fp ~= nil and g_HackShooterVIP_ESPActorOnScreen(hp, fp, 0, 0, width, height)
  return entry
end

function ESPShared.CanvasBounds(pc, state)
  local width, height = ESPShared.ViewSize(pc)
  local sx, sy, ox, oy = ESPShared.CanvasTransform(state)
  local maxX, maxY = ox + width * sx, oy + height * sy
  if ESPShared.Finite(state.ViewportW) and state.ViewportW > 1 then
    maxX = math.min(maxX, ox + state.ViewportW)
  end
  if ESPShared.Finite(state.ViewportH) and 1 < state.ViewportH then
    maxY = math.min(maxY, oy + state.ViewportH)
  end
  return ox, oy, maxX, maxY
end

function ESPShared.ProjectActor(pc, actor, state)
  local entry = ESPShared.ProbeActor(pc, actor)
  if not entry.OnScreen then
    return nil, nil, false
  end
  local sx, sy, ox, oy = ESPShared.CanvasTransform(state)
  local prefix = "V2"
  local convert = function(raw, field)
    local p = entry[field] or g_HackShooterVIP_ESPV2(0, 0)
    entry[field] = p
    p.X = raw.X * sx + ox
    p.Y = raw.Y * sy + oy
    return p
  end
  local head = entry.HasHead and convert(entry.RawHead, prefix .. "Head") or nil
  local feet = entry.HasFeet and convert(entry.RawFeet, prefix .. "Feet") or nil
  local minX, minY, maxX, maxY = ESPShared.CanvasBounds(pc, state)
  return head, feet, g_HackShooterVIP_ESPActorOnScreen(head, feet, minX, minY, maxX, maxY)
end

local g_HackShooterVIP_ESPSetFont = function(textWidget, size)
  if not g_HackShooterVIP_ESPValid(textWidget) then
    return
  end
  g_HackShooterVIP_ESPGetTemplateTextStyle()
  pcall(function()
    local f = textWidget.Font or g_HackShooterVIP_ShotESP.TemplateFont
    if f then
      if g_HackShooterVIP_ESPValid(g_HackShooterVIP_ShotESP.TemplateFontObject) then
        pcall(function()
          f.FontObject = g_HackShooterVIP_ShotESP.TemplateFontObject
        end)
      end
      if g_HackShooterVIP_ShotESP.TemplateTypeface then
        pcall(function()
          f.TypefaceFontName = g_HackShooterVIP_ShotESP.TemplateTypeface
        end)
      end
      pcall(function()
        f.Size = size
      end)
      if f.OutlineSettings then
        pcall(function()
          local os = f.OutlineSettings
          os.OutlineSize = 0
          os.OutlineColor = ESP_TEXT_CLEAR
          f.OutlineSettings = os
        end)
      end
      pcall(function()
        textWidget:SetFont(f)
      end)
      pcall(function()
        textWidget.Font = f
      end)
    end
    if textWidget.SetShadowOffset then
      pcall(function()
        textWidget:SetShadowOffset(g_HackShooterVIP_ESPV2(0.0, 0.0))
      end)
    end
    if textWidget.SetShadowColorAndOpacity then
      pcall(function()
        textWidget:SetShadowColorAndOpacity(ESP_TEXT_CLEAR)
      end)
    end
  end)
end
local g_HackShooterVIP_ESPSetTextColor = function(textWidget, color)
  if not g_HackShooterVIP_ESPValid(textWidget) or not color then
    return
  end
  local applied = false
  pcall(function()
    local sc = not textWidget.ColorAndOpacity and not g_HackShooterVIP_ShotESP.TemplateColorAndOpacity and SlateColor and SlateColor()
    if sc then
      sc.SpecifiedColor = color
      pcall(function()
        sc.ColorUseRule = 0
      end)
      local check = sc.SpecifiedColor
      if check and tonumber(check.A) and tonumber(check.A) > 0 then
        textWidget:SetColorAndOpacity(sc)
        pcall(function()
          textWidget.ColorAndOpacity = sc
        end)
        applied = true
      end
    end
  end)
  if not applied then
    pcall(function()
      textWidget:SetColorAndOpacity(color)
    end)
  end
  pcall(function()
    if textWidget.SetOpacity then
      textWidget:SetOpacity(1.0)
    end
  end)
  pcall(function()
    if textWidget.SetRenderOpacity then
      textWidget:SetRenderOpacity(1.0)
    end
  end)
end
local g_HackShooterVIP_ESPCreateLine = function(color, parent)
  local canvas = parent or g_HackShooterVIP_ESPGetCanvas()
  if not g_HackShooterVIP_ESPValid(canvas) then
    return nil
  end
  local budget = g_HackShooterVIP_ShotESP.BuildRemaining
  if budget ~= nil then
    if budget <= 0 then
      return nil
    end
    g_HackShooterVIP_ShotESP.BuildRemaining = budget - 1
  end
  local pooled = canvas == g_HackShooterVIP_ShotESP.Canvas and ESPWidgetPool.Take(ESPWidgetPool.V2, "Line", canvas)
  if pooled then
    local ok = pcall(function()
      pooled.Widget:SetBrushColor(color)
    end)
    if ok then
      pooled.Visible = false
      return pooled
    end
    pcall(function()
      pooled.Widget:RemoveFromParent()
    end)
  end
  local border
  pcall(function()
    border = CGame:NewObjectFromPath("/Script/UMG.Border", canvas)
  end)
  if not g_HackShooterVIP_ESPValid(border) then
    return nil
  end
  pcall(function()
    border:SetBrushColor(color)
    border:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
    border:SetRenderTransformPivot(g_HackShooterVIP_ESPV2(0.0, 0.5))
  end)
  local slot
  pcall(function()
    slot = canvas:AddChildToCanvas(border)
  end)
  if not slot then
    g_HackShooterVIP_ESPDestroyWidgetData({Widget = border})
    return nil
  end
  pcall(function()
    slot:SetAutoSize(false)
    slot:SetZOrder(30)
  end)
  local data = {Widget = border, Slot = slot}
  if canvas == g_HackShooterVIP_ShotESP.Canvas then
    ESPWidgetPool.Tag(ESPWidgetPool.V2, "Line", canvas, data)
  end
  return data
end
local g_HackShooterVIP_ESPDrawLine = function(data, x1, y1, x2, y2, thickness)
  if not (data and data.Widget) or not data.Slot then
    return false
  end
  local dx, dy = x2 - x1, y2 - y1
  local len = math.sqrt(dx * dx + dy * dy)
  if len < 1 then
    if data.Visible ~= false then
      pcall(function()
        data.Widget:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
      end)
      data.Visible = false
    end
    return false
  end
  local angle = (math.atan2 and math.atan2(dy, dx) or math.atan(dy, dx)) * 180.0 / math.pi
  local unchanged = data.Visible == true and data.X1 and math.abs(data.X1 - x1) < 0.25 and 0.25 > math.abs(data.Y1 - y1) and 0.25 > math.abs(data.X2 - x2) and 0.25 > math.abs(data.Y2 - y2) and math.abs((data.Thickness or 0) - thickness) < 0.05
  if unchanged then
    return true
  end
  local setterOK = pcall(function()
    if data.VectorReuseDisabled then
      data.Slot:SetPosition(g_HackShooterVIP_ESPV2(x1, y1 - thickness * 0.5))
      data.Slot:SetSize(g_HackShooterVIP_ESPV2(len, thickness))
    else
      data.PosVec = data.PosVec or g_HackShooterVIP_ESPV2(x1, y1 - thickness * 0.5)
      data.SizeVec = data.SizeVec or g_HackShooterVIP_ESPV2(len, thickness)
      data.PosVec.X = x1
      data.PosVec.Y = y1 - thickness * 0.5
      data.SizeVec.X = len
      data.SizeVec.Y = thickness
      data.Slot:SetPosition(data.PosVec)
      data.Slot:SetSize(data.SizeVec)
    end
    data.Widget:SetRenderAngle(angle)
    if not data.Visible then
      data.Widget:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
    end
  end)
  if not setterOK and not data.VectorReuseDisabled then
    data.VectorReuseDisabled = true
    data.PosVec = nil
    data.SizeVec = nil
    setterOK = pcall(function()
      data.Slot:SetPosition(g_HackShooterVIP_ESPV2(x1, y1 - thickness * 0.5))
      data.Slot:SetSize(g_HackShooterVIP_ESPV2(len, thickness))
      data.Widget:SetRenderAngle(angle)
      if not data.Visible then
        data.Widget:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
      end
    end)
  end
  if not setterOK then
    data.Broken = true
    return false
  end
  data.Broken = false
  data.X1, data.Y1, data.X2, data.Y2, data.Thickness = x1, y1, x2, y2, thickness
  data.Visible = true
  return true
end
local g_HackShooterVIP_ESPHide = function(data)
  if data and data.Visible ~= false and data.Widget then
    local ok = pcall(function()
      data.Widget:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
    end)
    if not ok then
      data.Broken = true
    end
    data.Visible = false
  end
end
local g_HackShooterVIP_ESPDestroyGroup = function(group)
  if not group then
    return
  end
  for _, data in ipairs(group) do
    g_HackShooterVIP_ESPDestroyWidgetData(data)
  end
end
local g_HackShooterVIP_ESPGroupHealthy = function(group)
  if not group then
    return false
  end
  local now = g_HackShooterVIP_ShotESP.Now
  local validate = not group.ValidatedAt or now < group.ValidatedAt or now - group.ValidatedAt >= 0.35
  for _, data in ipairs(group) do
    if data.Broken or validate and not g_HackShooterVIP_ESPValid(data.Widget) then
      return false
    end
  end
  if validate then
    group.ValidatedAt = now
  end
  return true
end
local g_HackShooterVIP_ESPLineGroup = function(registry, key, count, color, parent)
  local group = registry[key]
  if group and not g_HackShooterVIP_ESPGroupHealthy(group) then
    g_HackShooterVIP_ESPDestroyGroup(group)
    group = nil
  end
  if not group or count < #group then
    g_HackShooterVIP_ESPDestroyGroup(group)
    group = {}
    registry[key] = group
  end
  while count > #group do
    local data = g_HackShooterVIP_ESPCreateLine(color, parent)
    if not data then
      return nil
    end
    group[#group + 1] = data
    g_HackShooterVIP_ESPHide(data)
  end
  return group
end
local g_HackShooterVIP_ESPApplyGroupTheme = function(group, theme, kind)
  if not group or group.ThemeKey == theme.Key then
    return
  end
  local ok = pcall(function()
    for i, piece in ipairs(group) do
      local color = theme.Main
      if kind == "Header" then
        if 23 <= i then
          color = theme.Background
        elseif 9 <= i and i <= 12 then
          color = theme.Light
        end
      elseif kind == "Arcs" then
        if 11 <= i and i <= 20 then
          color = theme.Light
        end
      elseif kind == "Footer" then
        if i <= 4 then
          color = theme.Light
        end
      elseif kind == "Health" then
        if i == 1 then
          color = theme.Background
        elseif 10 <= i then
          color = theme.Light
        else
          color = theme.Empty
        end
      end
      piece.Widget:SetBrushColor(color)
    end
  end)
  if ok then
    group.ThemeKey = theme.Key
  end
end
local g_HackShooterVIP_ESPHideGroup = function(group)
  if not group then
    return
  end
  for _, data in ipairs(group) do
    g_HackShooterVIP_ESPHide(data)
  end
end
local g_HackShooterVIP_ESPHideDetailedEnemy = function(key)
  g_HackShooterVIP_ESPHide(g_HackShooterVIP_ShotESP.Lines[key])
  g_HackShooterVIP_ESPHideGroup(g_HackShooterVIP_ShotESP.Boxes[key])
  g_HackShooterVIP_ESPHideGroup(g_HackShooterVIP_ShotESP.HealthBars[key])
  g_HackShooterVIP_ESPHideGroup(g_HackShooterVIP_ShotESP.Skeletons[key])
  g_HackShooterVIP_ESPHideGroup(g_HackShooterVIP_ShotESP.Headers[key])
  local decor = g_HackShooterVIP_ShotESP.Decorations[key]
  if decor and decor.Visible ~= false then
    pcall(function()
      decor.Widget:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
    end)
    decor.Visible = false
  end
end
local g_HackShooterVIP_ESPHealthRatio
local g_HackShooterVIP_ESPSetGroupVisible = function(group, visible)
  if not group or group.GroupVisible == visible then
    return
  end
  for _, data in ipairs(group) do
    if visible then
      pcall(function()
        data.Widget:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
      end)
      data.Visible = true
    else
      g_HackShooterVIP_ESPHide(data)
    end
  end
  group.GroupVisible = visible
end
local g_HackShooterVIP_ESPCreateDecorationRoot = function(poolKind)
  local canvas = g_HackShooterVIP_ESPGetCanvas()
  if not g_HackShooterVIP_ESPValid(canvas) then
    return nil
  end
  poolKind = poolKind or "Decor"
  local pooled = ESPWidgetPool.Take(ESPWidgetPool.V2, poolKind, canvas)
  if pooled then
    local ok = pcall(function()
      pooled.Slot:SetZOrder(poolKind == "Header" and 30 or 29)
      pooled.Widget:SetRenderScale(g_HackShooterVIP_ESPV2(1.0, 1.0))
      pooled.Widget:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
    end)
    if ok then
      pooled.Visible = true
      return pooled
    end
    pcall(function()
      pooled.Widget:RemoveFromParent()
    end)
  end
  local root
  pcall(function()
    root = CGame:NewObjectFromPath("/Script/UMG.CanvasPanel", canvas)
  end)
  if not g_HackShooterVIP_ESPValid(root) then
    return nil
  end
  local slot
  pcall(function()
    slot = canvas:AddChildToCanvas(root)
  end)
  if not slot then
    g_HackShooterVIP_ESPDestroyWidgetData({Widget = root})
    return nil
  end
  pcall(function()
    slot:SetAutoSize(false)
    slot:SetSize(g_HackShooterVIP_ESPV2(1000.0, 1400.0))
    slot:SetZOrder(29)
    root:SetRenderTransformPivot(g_HackShooterVIP_ESPV2(0.0, 0.0))
    root:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
  end)
  return ESPWidgetPool.Tag(ESPWidgetPool.V2, poolKind, canvas, {
    Widget = root,
    Slot = slot,
    Groups = {},
    Visible = true
  })
end
local g_HackShooterVIP_ESPDecorGroup = function(data, name, count, color)
  return g_HackShooterVIP_ESPLineGroup(data.Groups, name, count, color, data.Widget)
end
local g_HackShooterVIP_ESPBuildArcs = function(data)
  local group = g_HackShooterVIP_ESPDecorGroup(data, "Arcs", 26, ESP_REAL)
  if not group then
    return nil
  end
  if group.Built then
    return group
  end
  local cx, cy, hw, hh = 500.0, 385.0, 268.0, 180.0
  local top = {
    cx,
    cy - hh
  }
  local right = {
    cx + hw,
    cy
  }
  local bottom = {
    cx,
    cy + hh
  }
  local left = {
    cx - hw,
    cy
  }
  local tr = {
    cx + hw * 0.5,
    cy - hh * 0.5
  }
  local br = {
    cx + hw * 0.5,
    cy + hh * 0.5
  }
  local bl = {
    cx - hw * 0.5,
    cy + hh * 0.5
  }
  local tl = {
    cx - hw * 0.5,
    cy - hh * 0.5
  }
  local innerTop = {
    cx,
    cy - hh * 0.7
  }
  local innerRight = {
    cx + hw * 0.7,
    cy
  }
  local innerBottom = {
    cx,
    cy + hh * 0.7
  }
  local innerLeft = {
    cx - hw * 0.7,
    cy
  }
  local itr = {
    cx + hw * 0.35,
    cy - hh * 0.35
  }
  local ibr = {
    cx + hw * 0.35,
    cy + hh * 0.35
  }
  local ibl = {
    cx - hw * 0.35,
    cy + hh * 0.35
  }
  local itl = {
    cx - hw * 0.35,
    cy - hh * 0.35
  }
  local lines = {
    {
      top[1],
      top[2],
      tr[1],
      tr[2]
    },
    {
      tr[1],
      tr[2],
      right[1],
      right[2]
    },
    {
      right[1],
      right[2],
      br[1],
      br[2]
    },
    {
      br[1],
      br[2],
      bottom[1],
      bottom[2]
    },
    {
      bottom[1],
      bottom[2],
      bl[1],
      bl[2]
    },
    {
      bl[1],
      bl[2],
      left[1],
      left[2]
    },
    {
      left[1],
      left[2],
      tl[1],
      tl[2]
    },
    {
      tl[1],
      tl[2],
      top[1],
      top[2]
    },
    {
      innerTop[1],
      innerTop[2],
      itr[1],
      itr[2]
    },
    {
      itr[1],
      itr[2],
      innerRight[1],
      innerRight[2]
    },
    {
      innerRight[1],
      innerRight[2],
      ibr[1],
      ibr[2]
    },
    {
      ibr[1],
      ibr[2],
      innerBottom[1],
      innerBottom[2]
    },
    {
      innerBottom[1],
      innerBottom[2],
      ibl[1],
      ibl[2]
    },
    {
      ibl[1],
      ibl[2],
      innerLeft[1],
      innerLeft[2]
    },
    {
      innerLeft[1],
      innerLeft[2],
      itl[1],
      itl[2]
    },
    {
      itl[1],
      itl[2],
      innerTop[1],
      innerTop[2]
    },
    {
      cx - 15,
      cy - hh - 4,
      cx,
      cy - hh - 22
    },
    {
      cx,
      cy - hh - 22,
      cx + 15,
      cy - hh - 4
    },
    {
      cx - 15,
      cy + hh + 4,
      cx,
      cy + hh + 22
    },
    {
      cx,
      cy + hh + 22,
      cx + 15,
      cy + hh + 4
    },
    {
      cx - hw - 4,
      cy - 15,
      cx - hw - 22,
      cy
    },
    {
      cx - hw - 22,
      cy,
      cx - hw - 4,
      cy + 15
    },
    {
      cx + hw + 4,
      cy - 15,
      cx + hw + 22,
      cy
    },
    {
      cx + hw + 22,
      cy,
      cx + hw + 4,
      cy + 15
    },
    {
      cx - 20,
      cy,
      cx - 8,
      cy
    },
    {
      cx + 8,
      cy,
      cx + 20,
      cy
    }
  }
  for i, line in ipairs(lines) do
    if 17 <= i then
      pcall(function()
        group[i].Widget:SetBrushColor(ESP_WHITE)
      end)
    end
    g_HackShooterVIP_ESPDrawLine(group[i], line[1], line[2], line[3], line[4], i <= 8 and 3.2 or i <= 16 and 1.5 or 1.8)
  end
  group.Built = true
  group.GroupVisible = true
  return group
end
local g_HackShooterVIP_ESPBuildHealth = function(data)
  local group = g_HackShooterVIP_ESPDecorGroup(data, "Health", 11, ESP_HP_TRACK)
  if not group then
    return nil
  end
  if group.Built then
    return group
  end
  local cx, barY, barW, barH = 500.0, 120.0, 240.0, 9.0
  local left, right = cx - barW * 0.5, cx + barW * 0.5

  g_HackShooterVIP_ESPDrawLine(group[1], left, barY, right, barY, barH)
  pcall(function()
    group[1].Widget:SetBrushColor(ESP_HP_TRACK)
    group[2].Widget:SetBrushColor(ESP_HP_FILL)
  end)
  for i = 3, 9 do
    g_HackShooterVIP_ESPHide(group[i])
  end
  pcall(function()
    group[10].Widget:SetBrushColor(ESP_HP_EDGE)
    group[11].Widget:SetBrushColor(ESP_HP_EDGE)
  end)
  g_HackShooterVIP_ESPDrawLine(group[10], left, barY - barH * 0.5 - 0.6, right, barY - barH * 0.5 - 0.6, 1.2)
  g_HackShooterVIP_ESPDrawLine(group[11], left, barY + barH * 0.5 + 0.6, right, barY + barH * 0.5 + 0.6, 1.2)
  group.Built = true
  group.GroupVisible = true
  group.Filled = -1
  return group
end
local g_HackShooterVIP_ESPBuildFooter = function(data)
  local group = g_HackShooterVIP_ESPDecorGroup(data, "Footer", 6, ESP_WHITE)
  if not group then
    return nil
  end
  if group.Built then
    return group
  end
  local cx, y, w = 500.0, 1243.0, 394.0
  local s = {
    {
      cx - w * 0.5,
      y,
      cx - w * 0.5 + 18,
      y - 10
    },
    {
      cx - w * 0.5 + 18,
      y - 10,
      cx - w * 0.5 + 36,
      y
    },
    {
      cx + w * 0.5 - 36,
      y,
      cx + w * 0.5 - 18,
      y - 10
    },
    {
      cx + w * 0.5 - 18,
      y - 10,
      cx + w * 0.5,
      y
    },
    {
      cx - 15,
      y,
      cx,
      y - 9
    },
    {
      cx,
      y - 9,
      cx + 15,
      y
    }
  }
  for i, v in ipairs(s) do
    pcall(function()
      group[i].Widget:SetBrushColor(5 <= i and ESP_REAL or ESP_WHITE)
    end)
    g_HackShooterVIP_ESPDrawLine(group[i], v[1], v[2], v[3], v[4], 5 <= i and 2.8 or 2.0)
  end
  group.Built = true
  group.GroupVisible = true
  return group
end
local function g_HackShooterVIP_ESPRecordError(stage, err)
  local diag = _G.g_HackShooterVIP_ESPDiagnostics
  if diag then
    diag.Errors = (diag.Errors or 0) + 1
    diag.LastError = tostring(stage) .. ": " .. tostring(err)
    diag.LastFeatureError = stage
  end
end

local function g_HackShooterVIP_ESPStep(stage, fn, ...)
  local ok, err = pcall(fn, ...)
  if not ok then
    g_HackShooterVIP_ESPRecordError(stage, err)
  end
  return ok
end
local function g_HackShooterVIP_ESPUpdateHealthFill(health, character)
  local hp = g_HackShooterVIP_ESPHealthRatio(character)
  local ratio = math.max(0.0, math.min(1.0, type(hp) == "number" and hp or 1.0))
  local stepped = math.floor(ratio * 100 + 0.5)
  if health.Filled ~= stepped then
    health.Filled = stepped
    local barW, left = 240.0, 500.0 - 120.0
    g_HackShooterVIP_ESPDrawLine(health[2], left, 120.0, left + barW * ratio, 120.0, 9.0)
    pcall(function()
      health[2].Widget:SetBrushColor(g_HackShooterVIP_ESPHealthTint(ratio))
    end)
  end
end
local g_HackShooterVIP_ESPUpdateDecoration = function(key, character, head, feet, opt, stage, isBot)
  local enabled = opt.Name or opt.Box or opt.Health or opt.Distance
  local data = g_HackShooterVIP_ShotESP.Decorations[key]
  if not (enabled and head) or not feet then
    if data and data.Visible ~= false then
      pcall(function()
        data.Widget:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
      end)
      data.Visible = false
    end
    return
  end
  if not data or not g_HackShooterVIP_ESPValid(data.Widget) then
    g_HackShooterVIP_ESPDestroyWidgetData(data)
    data = g_HackShooterVIP_ESPCreateDecorationRoot()
    g_HackShooterVIP_ShotESP.Decorations[key] = data
  end
  if not data then
    return
  end
  local h = math.max(14.0, math.abs(feet.Y - head.Y))
  local scale = h / 1000.0
  local x, y = head.X - 500.0 * scale, head.Y - 200.0 * scale
  local moved = not data.X or math.abs(data.X - x) >= 0.25 or math.abs(data.Y - y) >= 0.25
  local scaled = not data.Scale or math.abs(data.Scale - scale) >= 0.001
  if moved then
    local ok = pcall(function()
      data.Slot:SetPosition(g_HackShooterVIP_ESPV2(x, y))
    end)
    if ok then
      data.X, data.Y = x, y
    end
  end
  if scaled then
    local ok = pcall(function()
      data.Widget:SetRenderScale(g_HackShooterVIP_ESPV2(scale, scale))
    end)
    if ok then
      data.Scale = scale
    else
      data.Scale = nil
    end
  end
  if data.Visible ~= true then
    local ok = pcall(function()
      data.Widget:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
    end)
    if ok then
      data.Visible = true
    end
  end
  if data.Groups.Header then
    g_HackShooterVIP_ESPSetGroupVisible(data.Groups.Header, false)
  end
  local theme = g_HackShooterVIP_ESPTheme(isBot)
  local arcs = data.Groups.Arcs
  if opt.Box then
    arcs = g_HackShooterVIP_ESPBuildArcs(data)
  end
  if arcs then
    g_HackShooterVIP_ESPApplyGroupTheme(arcs, theme, "Arcs")
  end
  g_HackShooterVIP_ESPSetGroupVisible(arcs, opt.Box == true)
  local health = data.Groups.Health
  if opt.Health then
    health = g_HackShooterVIP_ESPBuildHealth(data)
  end
  g_HackShooterVIP_ESPSetGroupVisible(health, opt.Health == true)
  if health and opt.Health then
    g_HackShooterVIP_ESPStep("Health", g_HackShooterVIP_ESPUpdateHealthFill, health, character)
  end
  local footer = data.Groups.Footer
  if opt.Distance then
    footer = g_HackShooterVIP_ESPBuildFooter(data)
  end
  if footer then
    g_HackShooterVIP_ESPApplyGroupTheme(footer, theme, "Footer")
  end
  g_HackShooterVIP_ESPSetGroupVisible(footer, opt.Distance == true)
end
local g_HackShooterVIP_ESPUpdateHeaderFrame = function(key, head, feet, enabled, isBot)
  local group = g_HackShooterVIP_ShotESP.Headers[key]
  if not (enabled and head) or not feet then
    g_HackShooterVIP_ESPHideGroup(group)
    return
  end
  local h = math.abs(feet.Y - head.Y)
  local w = math.max(68.0, math.min(232.0, h * 0.315))
  local cached = g_HackShooterVIP_ShotESP.Names[key] and g_HackShooterVIP_ShotESP.Names[key].CachedName or ""
  w = math.max(w, math.min(232.0, 28.0 + #tostring(cached) * 6.0))
  local hh = math.max(18.0, math.min(48.0, h * 0.07))
  local headGap = math.max(4.0, math.min(10.0, h * 0.025))
  local cx = head.X
  local b = head.Y - headGap
  local t = b - hh
  local cy = (t + b) * 0.5
  local l, r = cx - w * 0.5, cx + w * 0.5
  local cut = hh * 0.28
  local root = g_HackShooterVIP_ShotESP.HeaderRoots[key]
  if not root or not g_HackShooterVIP_ESPValid(root.Widget) then
    g_HackShooterVIP_ESPDestroyGroup(group)
    g_HackShooterVIP_ShotESP.Headers[key] = nil
    group = nil
    g_HackShooterVIP_ESPDestroyWidgetData(root)
    root = g_HackShooterVIP_ESPCreateDecorationRoot("Header")
    g_HackShooterVIP_ShotESP.HeaderRoots[key] = root
    if not root then
      return
    end
    group = root.Groups.__Header
    root.Groups.__Header = nil
    g_HackShooterVIP_ShotESP.Headers[key] = group
    pcall(function()
      root.Slot:SetZOrder(30)
    end)
  end
  local rootY = b
  local moved = not root.X or math.abs(root.X - cx) >= 0.25 or math.abs(root.Y - rootY) >= 0.25
  if moved then
    local ok = pcall(function()
      root.Slot:SetPosition(g_HackShooterVIP_ESPV2(cx, rootY))
    end)
    if ok then
      root.X, root.Y = cx, rootY
    end
  end
  local theme = g_HackShooterVIP_ESPTheme(isBot)
  local ready = group and #group == 57
  if ready then
    g_HackShooterVIP_ESPApplyGroupTheme(group, theme, "Header")
  end
  if ready and group.Width and 0.25 > math.abs(group.Width - w) and 0.25 > math.abs(group.Height - hh) then
    local healthy = g_HackShooterVIP_ESPGroupHealthy(group)
    if healthy then
      for _, piece in ipairs(group) do
        if piece.Drawn then
          if piece.Visible ~= true then
            local ok = pcall(function()
              piece.Widget:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
            end)
            if ok then
              piece.Visible = true
            end
          end
        else
          g_HackShooterVIP_ESPHide(piece)
        end
      end
      return
    end
  end
  group = g_HackShooterVIP_ESPLineGroup(g_HackShooterVIP_ShotESP.Headers, key, 57, ESP_REAL, root.Widget)
  if not group then
    return
  end
  cx, b, t, cy = 0.0, 0.0, -hh, -hh * 0.5
  l, r = -w * 0.5, w * 0.5
  local seg = {
    {
      l + cut,
      t,
      r - cut,
      t
    },
    {
      r - cut,
      t,
      r,
      t + cut
    },
    {
      r,
      t + cut,
      r,
      b - cut
    },
    {
      r,
      b - cut,
      r - cut,
      b
    },
    {
      r - cut,
      b,
      l + cut,
      b
    },
    {
      l + cut,
      b,
      l,
      b - cut
    },
    {
      l,
      b - cut,
      l,
      t + cut
    },
    {
      l,
      t + cut,
      l + cut,
      t
    }
  }
  if not group.HeaderStyled then
    local ok = pcall(function()
      for i = 23, 57 do
        group[i].Slot:SetZOrder(0)
      end
    end)
    if ok then
      group.HeaderStyled = true
    end
  end
  g_HackShooterVIP_ESPApplyGroupTheme(group, theme, "Header")
  for i, s in ipairs(seg) do
    g_HackShooterVIP_ESPDrawLine(group[i], s[1], s[2], s[3], s[4], 2.0)
  end
  g_HackShooterVIP_ESPDrawLine(group[9], l + cut * 1.05, t, l + w * 0.16, t, 1.25)
  g_HackShooterVIP_ESPDrawLine(group[10], r - w * 0.16, t, r - cut * 1.05, t, 1.25)
  g_HackShooterVIP_ESPDrawLine(group[11], l + cut * 1.05, b, l + w * 0.16, b, 1.25)
  g_HackShooterVIP_ESPDrawLine(group[12], r - w * 0.16, b, r - cut * 1.05, b, 1.25)
  g_HackShooterVIP_ESPDrawLine(group[13], cx - cut * 0.7, b, cx, b + cut, 2.0)
  g_HackShooterVIP_ESPDrawLine(group[14], cx, b + cut, cx + cut * 0.7, b, 2.0)
  local co = cut * 0.7
  g_HackShooterVIP_ESPDrawLine(group[15], l - co * 1.9, cy, l - co * 1.25, cy - co, 2.2)
  g_HackShooterVIP_ESPDrawLine(group[16], l - co * 1.9, cy, l - co * 1.25, cy + co, 2.2)
  g_HackShooterVIP_ESPDrawLine(group[17], r + co * 1.9, cy, r + co * 1.25, cy - co, 2.2)
  g_HackShooterVIP_ESPDrawLine(group[18], r + co * 1.9, cy, r + co * 1.25, cy + co, 2.2)
  g_HackShooterVIP_ESPDrawLine(group[19], l - co * 2.8, cy, l - co * 2.15, cy - co, 2.2)
  g_HackShooterVIP_ESPDrawLine(group[20], l - co * 2.8, cy, l - co * 2.15, cy + co, 2.2)
  g_HackShooterVIP_ESPDrawLine(group[21], r + co * 2.8, cy, r + co * 2.15, cy - co, 2.2)
  g_HackShooterVIP_ESPDrawLine(group[22], r + co * 2.8, cy, r + co * 2.15, cy + co, 2.2)
  g_HackShooterVIP_ESPDrawLine(group[23], l + cut, cy, r - cut, cy, hh)
  g_HackShooterVIP_ESPDrawLine(group[24], l, cy, l + cut, cy, hh - 2 * cut)
  g_HackShooterVIP_ESPDrawLine(group[25], r - cut, cy, r, cy, hh - 2 * cut)
  local cornerSteps = 8
  local bandH = cut / cornerSteps
  for i = 1, cornerSteps do
    local inset = (i - 1) * bandH
    local topY = t + (i - 0.5) * bandH
    local bottomY = b - (i - 0.5) * bandH
    local leftStart = l + cut - inset
    local rightEnd = r - cut + inset
    if 0.5 < inset then
      g_HackShooterVIP_ESPDrawLine(group[25 + i], leftStart, topY, l + cut + 0.5, topY, bandH)
      g_HackShooterVIP_ESPDrawLine(group[33 + i], r - cut - 0.5, topY, rightEnd, topY, bandH)
      g_HackShooterVIP_ESPDrawLine(group[41 + i], leftStart, bottomY, l + cut + 0.5, bottomY, bandH)
      g_HackShooterVIP_ESPDrawLine(group[49 + i], r - cut - 0.5, bottomY, rightEnd, bottomY, bandH)
    else
      g_HackShooterVIP_ESPHide(group[25 + i])
      g_HackShooterVIP_ESPHide(group[33 + i])
      g_HackShooterVIP_ESPHide(group[41 + i])
      g_HackShooterVIP_ESPHide(group[49 + i])
    end
  end
  group.Width, group.Height = w, hh
  for _, piece in ipairs(group) do
    piece.Drawn = piece.Visible == true
  end
end

function g_HackShooterVIP_ESPHealthRatio(character)
  local hp, maxHp
  pcall(function()
    hp = character.Health or character.HP or character.CurrentHealth
    maxHp = character.HealthMax or character.MaxHealth or character.MaxHP
    if not tonumber(hp) and character.GetHealth then
      hp = character:GetHealth()
    end
    if not tonumber(maxHp) and character.GetMaxHealth then
      maxHp = character:GetMaxHealth()
    end
  end)
  hp, maxHp = tonumber(hp), tonumber(maxHp)
  if not (hp and maxHp) or maxHp <= 0 then
    return 1.0
  end
  return math.max(0.0, math.min(1.0, hp / maxHp))
end

local g_HackShooterVIP_ESPBones = {
  head = {
    "Head",
    "head",
    "head_01"
  },
  neck = {
    "neck_01",
    "Neck",
    "neck"
  },
  pelvis = {"pelvis", "Pelvis"},
  ls = {
    "upperarm_l",
    "UpperArm_L",
    "clavicle_l"
  },
  le = {"lowerarm_l", "LowerArm_L"},
  lw = {"hand_l", "Hand_L"},
  rs = {
    "upperarm_r",
    "UpperArm_R",
    "clavicle_r"
  },
  re = {"lowerarm_r", "LowerArm_R"},
  rw = {"hand_r", "Hand_R"},
  lh = {
    "thigh_l",
    "Thigh_L",
    "hip_l"
  },
  lk = {
    "calf_l",
    "Calf_L",
    "knee_l"
  },
  la = {"foot_l", "Foot_L"},
  rh = {
    "thigh_r",
    "Thigh_R",
    "hip_r"
  },
  rk = {
    "calf_r",
    "Calf_R",
    "knee_r"
  },
  ra = {"foot_r", "Foot_R"}
}
local g_HackShooterVIP_ESPBoneLinks = {
  {"head", "neck"},
  {"neck", "ls"},
  {"ls", "le"},
  {"le", "lw"},
  {"neck", "rs"},
  {"rs", "re"},
  {"re", "rw"},
  {"neck", "pelvis"},
  {"pelvis", "lh"},
  {"lh", "lk"},
  {"lk", "la"},
  {"pelvis", "rh"},
  {"rh", "rk"},
  {"rk", "ra"}
}

function g_HackShooterVIP_ESPBoneScreen(pc, mesh, id, names, cache)
  local cached = cache[id]
  if cached then
    local ok, loc = pcall(function()
      if mesh.GetSocketLocation then
        return mesh:GetSocketLocation(cached)
      elseif mesh.GetBoneLocation then
        return mesh:GetBoneLocation(cached)
      end
    end)
    if ok and loc and tonumber(loc.X) then
      return g_HackShooterVIP_ESPProject(pc, loc)
    end
    cache[id] = nil
  end
  for _, name in ipairs(names) do
    local ok, loc = pcall(function()
      local exists
      if mesh.DoesSocketExist then
        exists = mesh:DoesSocketExist(name)
      elseif mesh.GetBoneIndex then
        exists = (tonumber(mesh:GetBoneIndex(name)) or -1) >= 0
      end
      if exists ~= false then
        if mesh.GetSocketLocation then
          return mesh:GetSocketLocation(name)
        elseif mesh.GetBoneLocation then
          return mesh:GetBoneLocation(name)
        end
      end
    end)
    if ok and loc and tonumber(loc.X) then
      cache[id] = name
      return g_HackShooterVIP_ESPProject(pc, loc)
    end
  end
  return nil
end

local g_HackShooterVIP_ESPUpdateSkeleton = function(key, character, pc, enabled, isBot)
  local group = g_HackShooterVIP_ShotESP.Skeletons[key]
  if not enabled then
    g_HackShooterVIP_ESPHideGroup(group)
    return
  end

  local mesh
  pcall(function()
    mesh = character.Mesh
    if not g_HackShooterVIP_ESPValid(mesh) and character.GetMesh then
      mesh = character:GetMesh()
    end
  end)
  if not g_HackShooterVIP_ESPValid(mesh) then
    g_HackShooterVIP_ESPHideGroup(group)
    return
  end
  if g_HackShooterVIP_ShotESP.BoneMeshes[key] ~= mesh then
    g_HackShooterVIP_ShotESP.BoneMeshes[key] = mesh
    g_HackShooterVIP_ShotESP.BoneNameCache[key] = {}
    g_HackShooterVIP_ShotESP.BonePoints[key] = {}
  end
  local points = g_HackShooterVIP_ShotESP.BonePoints[key]
  local cache = g_HackShooterVIP_ShotESP.BoneNameCache[key]
  local skeletonColor = isBot and ESPShared.TYP.LineBot or ESPShared.TYP.LinePlayer
  local skelKey = isBot and "SKELETON_BOT" or "SKELETON_PLAYER"
  group = g_HackShooterVIP_ESPLineGroup(g_HackShooterVIP_ShotESP.Skeletons, key, #g_HackShooterVIP_ESPBoneLinks, skeletonColor)
  if not group then
    return
  end
  g_HackShooterVIP_ESPApplyGroupTheme(group, {
    Key = skelKey,
    Main = skeletonColor,
    Light = skeletonColor,
    Background = skeletonColor,
    Empty = skeletonColor
  }, "Skeleton")
  for id, names in pairs(g_HackShooterVIP_ESPBones) do
    points[id] = g_HackShooterVIP_ESPBoneScreen(pc, mesh, id, names, cache)
  end
  local ankle = points.la or points.ra
  local skeletonH = points.head and ankle and math.abs(ankle.Y - points.head.Y) or 360.0
  local thickness = math.max(1.2, math.min(2.0, skeletonH * 0.0022))
  for i, link in ipairs(g_HackShooterVIP_ESPBoneLinks) do
    local a, b = points[link[1]], points[link[2]]
    if a and b then
      g_HackShooterVIP_ESPDrawLine(group[i], a.X, a.Y, b.X, b.Y, thickness)
    else
      g_HackShooterVIP_ESPHide(group[i])
    end
  end
end
local g_HackShooterVIP_ESPCreateNameTag = function(isBot)
  local canvas = g_HackShooterVIP_ESPGetCanvas()
  if not g_HackShooterVIP_ESPValid(canvas) then
    return nil
  end
  local pooled = ESPWidgetPool.Take(ESPWidgetPool.V2, "NameV2", canvas)
  if pooled then
    local theme = g_HackShooterVIP_ESPTheme(isBot)
    g_HackShooterVIP_ESPSetTextColor(pooled.Text, theme.Text)
    g_HackShooterVIP_ESPSetTextColor(pooled.DistanceText, theme.Text)
    g_HackShooterVIP_ESPSetFont(pooled.Text, tonumber(_G.g_HackShooterVIP_HackShooterVIPShotESP.NameFontSize) or 16, 0)
    g_HackShooterVIP_ESPSetFont(pooled.DistanceText, tonumber(_G.g_HackShooterVIP_HackShooterVIPShotESP.DistanceFontSize) or 20, 0)
    pooled.IsBot = isBot
    pooled.ContainerVisible = false
    if pooled then
      return pooled
    end
  end
  local container, nameText, distanceText, namePlate, badgeText
  pcall(function()
    container = CGame:NewObjectFromPath("/Script/UMG.CanvasPanel", canvas)
  end)
  if not g_HackShooterVIP_ESPValid(container) then
    return nil
  end
  pcall(function()
    namePlate = CGame:NewObjectFromPath("/Script/UMG.Border", container)
  end)
  pcall(function()
    badgeText = CGame:NewObjectFromPath("/Script/UMG.TextBlock", container)
  end)
  pcall(function()
    nameText = CGame:NewObjectFromPath("/Script/UMG.TextBlock", container)
  end)
  pcall(function()
    distanceText = CGame:NewObjectFromPath("/Script/UMG.TextBlock", container)
  end)
  if not g_HackShooterVIP_ESPValid(nameText) or not g_HackShooterVIP_ESPValid(distanceText) then
    pcall(function()
      container:RemoveFromParent()
    end)
    return nil
  end
  pcall(function()
    if g_HackShooterVIP_ESPValid(namePlate) then
      namePlate:SetBrushColor(isBot and g_HackShooterVIP_ESPColor(0.012, 0.042, 0.075, 0.96) or g_HackShooterVIP_ESPColor(0.055, 0.026, 0.012, 0.96))
      namePlate:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
    end
    if g_HackShooterVIP_ESPValid(badgeText) then
      badgeText:SetText(isBot and "B" or "D")
      badgeText:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
      if badgeText.SetJustification then
        badgeText:SetJustification(1)
      end
    end
    nameText:SetText("")
    distanceText:SetText("")
    nameText:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
    distanceText:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
    if nameText.SetJustification then
      nameText:SetJustification(1)
    end
    if nameText.SetRenderTransformPivot then
      nameText:SetRenderTransformPivot(g_HackShooterVIP_ESPV2(0.5, 0.5))
    end
    if distanceText.SetJustification then
      distanceText:SetJustification(1)
    end
    if distanceText.SetRenderTransformPivot then
      distanceText:SetRenderTransformPivot(g_HackShooterVIP_ESPV2(0.5, 0.5))
    end
  end)
  local theme = g_HackShooterVIP_ESPTheme(isBot)
  g_HackShooterVIP_ESPSetTextColor(nameText, g_HackShooterVIP_ESPColor(1.0, 0.97, 0.88, 1.0))
  g_HackShooterVIP_ESPSetTextColor(distanceText, theme.Text)
  g_HackShooterVIP_ESPSetTextColor(badgeText, theme.Light)
  g_HackShooterVIP_ESPSetFont(badgeText, 11, 0)
  g_HackShooterVIP_ESPSetFont(nameText, math.min(12, tonumber(_G.g_HackShooterVIP_HackShooterVIPShotESP.NameFontSize) or 12), 0)
  g_HackShooterVIP_ESPSetFont(distanceText, math.min(14, tonumber(_G.g_HackShooterVIP_HackShooterVIPShotESP.DistanceFontSize) or 14), 0)
  local nameSlot, distanceSlot, mainSlot, plateSlot, badgeSlot
  if g_HackShooterVIP_ESPValid(namePlate) then
    pcall(function()
      plateSlot = container:AddChildToCanvas(namePlate)
    end)
  end
  if g_HackShooterVIP_ESPValid(badgeText) then
    pcall(function()
      badgeSlot = container:AddChildToCanvas(badgeText)
    end)
  end
  pcall(function()
    nameSlot = container:AddChildToCanvas(nameText)
  end)
  pcall(function()
    distanceSlot = container:AddChildToCanvas(distanceText)
  end)
  if not nameSlot or not distanceSlot then
    pcall(function()
      container:RemoveFromParent()
    end)
    return nil
  end
  pcall(function()
    mainSlot = canvas:AddChildToCanvas(container)
  end)
  if not mainSlot then
    pcall(function()
      container:RemoveFromParent()
    end)
    return nil
  end
  pcall(function()
    mainSlot:SetAutoSize(false)
    mainSlot:SetAlignment(g_HackShooterVIP_ESPV2(0.0, 0.0))
    mainSlot:SetZOrder(65)
    if plateSlot then
      plateSlot:SetAutoSize(false)
      plateSlot:SetPosition(g_HackShooterVIP_ESPV2(0, 0))
      plateSlot:SetSize(g_HackShooterVIP_ESPV2(180, 28))
      plateSlot:SetZOrder(0)
    end
    if badgeSlot then
      badgeSlot:SetAutoSize(false)
      badgeSlot:SetPosition(g_HackShooterVIP_ESPV2(8, 0))
      badgeSlot:SetSize(g_HackShooterVIP_ESPV2(22, 28))
      badgeSlot:SetZOrder(2)
    end
    nameSlot:SetAutoSize(true)
    nameSlot:SetAlignment(g_HackShooterVIP_ESPV2(0.5, 0.5))
    nameSlot:SetZOrder(1)
    distanceSlot:SetAutoSize(true)
    distanceSlot:SetAlignment(g_HackShooterVIP_ESPV2(0.5, 0.5))
    distanceSlot:SetZOrder(1)
  end)
  local data = {
    Widget = container,
    Text = nameText,
    DistanceText = distanceText,
    Plate = namePlate,
    PlateSlot = plateSlot,
    BadgeText = badgeText,
    BadgeSlot = badgeSlot,
    TextSlot = nameSlot,
    DistanceSlot = distanceSlot,
    Slot = mainSlot,
    IsBot = isBot
  }
  return ESPWidgetPool.Tag(ESPWidgetPool.V2, "NameV2", canvas, data)
end
local g_HackShooterVIP_ESPUpdateNameTag = function(key, character, headScreen, footScreen, isBot, distance, forceName, forceDistance, distanceColor, distanceColorKey)
  local showName = _G.g_HackShooterVIP_ESPOptions.Name == true
  local showDistance = _G.g_HackShooterVIP_ESPOptions.Distance == true
  if forceName ~= nil then
    showName = forceName == true
  end
  if forceDistance ~= nil then
    showDistance = forceDistance == true
  end
  local data = g_HackShooterVIP_ShotESP.Names[key]
  if not showName and not showDistance then
    if data and data.ContainerVisible ~= false and g_HackShooterVIP_ESPValid(data.Widget) then
      pcall(function()
        data.Widget:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
      end)
      data.ContainerVisible = false
    end
    return
  end
  local name
  if showName then
    local cached = data and data.CachedName
    if type(cached) == "string" and 0 < #cached then
      name = cached
    else
      name = g_HackShooterVIP_ESPResolvePlayerName(character)
      if data and type(name) == "string" and 0 < #name then
        data.CachedName = name
      end
    end
    if type(name) ~= "string" or not (0 < #name) then
      name = isBot and "BOT PLAYER" or "PLAYER"
    end
  else
    name = ""
  end
  if not headScreen then
    if data and g_HackShooterVIP_ESPValid(data.Widget) then
      pcall(function()
        data.Widget:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
      end)
      data.ContainerVisible = false
    end
    return
  end
  if not data or not g_HackShooterVIP_ESPValid(data.Widget) then
    g_HackShooterVIP_ESPDestroyWidgetData(data)
    data = g_HackShooterVIP_ESPCreateNameTag(isBot)
    g_HackShooterVIP_ShotESP.Names[key] = data
    if data and type(name) == "string" and 0 < #name and name ~= "BOT" and name ~= "BOT PLAYER" and name ~= "PLAYER" then
      data.CachedName = name
    end
  end
  if not data then
    return
  end
  local nameTheme = g_HackShooterVIP_ESPTheme(isBot)
  if data.IsBot ~= isBot or data.ThemeKey ~= nameTheme.Key then
    g_HackShooterVIP_ESPSetTextColor(data.Text, nameTheme.Text)
    data.IsBot = isBot
    data.ThemeKey = nameTheme.Key
  end
  if distanceColor then
    g_HackShooterVIP_ESPSetTextColor(data.DistanceText, distanceColor)
    data.DistanceColorKey = distanceColorKey
  end
  local dist = math.max(0, math.floor((tonumber(distance) or 0) + 0.5))
  local distanceLabel = string.format("%dm", dist)
  local bodyH = footScreen and math.abs(footScreen.Y - headScreen.Y) or 120.0
  local charCount = #name
  pcall(function()
    if utf8 and utf8.len then
      charCount = utf8.len(name) or charCount
    end
  end)
  local w = math.max(68.0, math.min(232.0, bodyH * 0.315))
  w = math.max(w, math.min(220.0, 24.0 + charCount * 5.2))
  local hh = math.max(18.0, math.min(48.0, bodyH * 0.07))
  local nameScale = math.max(0.62, math.min(0.9, math.min(bodyH / 390.0, w * 0.76 / math.max(1.0, charCount * 7.2))))
  local distanceScale = math.max(0.52, math.min(0.92, bodyH / 250.0))
  local offscreenDistance = forceDistance == true and forceName == false
  if offscreenDistance then
    distanceScale = math.max(distanceScale, 0.78)
  end
  local cx = headScreen.X
  local headGap = math.max(4.0, math.min(10.0, bodyH * 0.025))
  local bottomY = headScreen.Y - headGap
  local x = cx - w * 0.5
  local y = bottomY - hh
  local footY = footScreen and footScreen.Y or headScreen.Y + bodyH
  local distY = footY - y + bodyH * 0.02
  local distX = footScreen and footScreen.X - x or w * 0.5
  local nameVisibilityChanged = data.ShowName ~= showName
  local distanceVisibilityChanged = data.ShowDistance ~= showDistance
  local layoutChanged = not data.LayoutX or math.abs(data.LayoutX - x) >= 0.25 or 0.25 <= math.abs(data.LayoutY - y) or 0.25 <= math.abs((data.LayoutW or 0) - w) or 0.25 <= math.abs((data.LayoutH or 0) - hh)
  local applied = pcall(function()
    local targetPrefix = isBot and "BOT  /  " or "TARGET  /  "
    local shownName = showName and targetPrefix .. name or ""
    local shownDistance = showDistance and distanceLabel or ""
    if data.PlateSlot then
      data.PlateSlot:SetSize(g_HackShooterVIP_ESPV2(math.max(112.0, math.min(250.0, w + 22.0)), hh))
    end
    if data.BadgeText and data.LastBadgeType ~= isBot then
      data.BadgeText:SetText(isBot and "B" or "D")
      data.LastBadgeType = isBot
    end
    if data.LastName ~= shownName then
      data.Text:SetText(shownName)
      data.LastName = shownName
    end
    if data.NameScale ~= nameScale then
      data.Text:SetRenderScale(g_HackShooterVIP_ESPV2(nameScale, nameScale))
    end
    if data.DistanceScale ~= distanceScale then
      data.DistanceText:SetRenderScale(g_HackShooterVIP_ESPV2(distanceScale, distanceScale))
    end
    if data.LastDistance ~= shownDistance then
      data.DistanceText:SetText(shownDistance)
      data.LastDistance = shownDistance
    end
    if nameVisibilityChanged then
      data.Text:SetWidgetVisibility(showName and UEnums.ESlateVisibility.SelfHitTestInvisible or UEnums.ESlateVisibility.Collapsed)
    end
    if distanceVisibilityChanged then
      data.DistanceText:SetWidgetVisibility(showDistance and UEnums.ESlateVisibility.SelfHitTestInvisible or UEnums.ESlateVisibility.Collapsed)
    end
    if layoutChanged then
      data.Slot:SetPosition(g_HackShooterVIP_ESPV2(x, y))
      data.Slot:SetSize(g_HackShooterVIP_ESPV2(w, hh))
    end
    if data.LayoutW ~= w or data.LayoutH ~= hh then
      data.TextSlot:SetPosition(g_HackShooterVIP_ESPV2(w * 0.5, hh * 0.5))
    end
    local distChanged = not data.DistX or math.abs(data.DistX - distX) >= 0.25 or 0.25 <= math.abs((data.DistY or 0) - distY)
    if distChanged then
      data.DistanceSlot:SetPosition(g_HackShooterVIP_ESPV2(distX, distY))
    end
    if data.ContainerVisible ~= true then
      data.Widget:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
    end
  end)
  if not applied then
    return
  end
  data.ShowName, data.ShowDistance = showName, showDistance
  data.NameScale = nameScale
  data.DistanceScale = distanceScale
  data.LayoutX, data.LayoutY, data.LayoutW, data.LayoutH = x, y, w, hh
  data.DistX, data.DistY = distX, distY
  data.ContainerVisible = true
end
local g_HackShooterVIP_ESPUpdateCounter = function(realCount, botCount, pc)
  if type(_G.xerr0rUI_SetCounter) == "function" then
    pcall(_G.xerr0rUI_SetCounter, tonumber(realCount) or 0, tonumber(botCount) or 0)
  end
end
local g_HackShooterVIP_ESPPawnSource = function()
  local now = g_HackShooterVIP_ESPNow()
  local pawns = ESPShared.GetFramePawns()
  local usable = type(pawns) == "table" and next(pawns) ~= nil
  if not usable then
    local fallback
    pcall(function()
      local GDP = ESPGameplayData
      if GDP and GDP.GetAllPlayerCharacters then
        fallback = GDP.GetAllPlayerCharacters()
      end
    end)
    if type(fallback) == "table" and next(fallback) ~= nil then
      pawns = fallback
      usable = true
    end
  end
  if usable then
    g_HackShooterVIP_ShotESP.LastGoodPawns = pawns
    g_HackShooterVIP_ShotESP.LastGoodClock = now
  elseif g_HackShooterVIP_ShotESP.LastGoodPawns and now - (g_HackShooterVIP_ShotESP.LastGoodClock or -999) < 2.0 then
    pawns = g_HackShooterVIP_ShotESP.LastGoodPawns
  end
  return pawns
end
local g_HackShooterVIP_ESPScanEnemies = function()
  local pc = g_HackShooterVIP_ESPGetController()
  local me = g_HackShooterVIP_ESPGetLocalCharacter()
  if not pc or not me then
    g_HackShooterVIP_ShotESP.Enemies = {}
    return nil, 0, 0
  end
  local myLoc = ESPShared.GetFrameRecord(me).Location
  if not myLoc then
    g_HackShooterVIP_ShotESP.Enemies = {}
    return pc, 0, 0
  end
  local myTeam = g_HackShooterVIP_ESPGetTeamID(me)
  local list = {}
  local realCount, botCount = 0, 0
  local seen, far, dead = 0, 0, 0
  local pawns = g_HackShooterVIP_ESPPawnSource()
  if pawns then
    for _, character in pairs(pawns) do
      if character ~= me then seen = seen + 1 end
      if character ~= me and not ESPShared.GetFrameRecord(character).Alive then dead = dead + 1 end
      if character ~= me and ESPShared.GetFrameRecord(character).Alive then
        local team = g_HackShooterVIP_ESPGetTeamID(character)
        local sameTeam = false
        if myTeam ~= nil and team ~= nil then
          local tNum, mNum = tonumber(team), tonumber(myTeam)
          sameTeam = tNum and mNum and 0 < tNum and 0 < mNum and tNum == mNum
        end
        if not sameTeam then
          local loc = ESPShared.GetFrameRecord(character).Location
          local dist = ESPShared.DistanceMetersFrom(ESPShared.GetFrameRecord(character), myLoc)
          if dist > (tonumber(_G.g_HackShooterVIP_HackShooterVIPShotESP.MaxRangeMeters) or 400.0) then far = far + 1 end
          if dist <= (tonumber(_G.g_HackShooterVIP_HackShooterVIPShotESP.MaxRangeMeters) or 400.0) then
            local key = g_HackShooterVIP_ESPGetPlayerKey(character)
            local isBot = g_HackShooterVIP_ESPIsBot(character, key)
            if isBot then
              botCount = botCount + 1
            else
              realCount = realCount + 1
            end
            list[#list + 1] = {
              Character = character,
              Key = key,
              IsBot = isBot,
              Distance = dist
            }
          end
        end
      end
    end
  end
  table.sort(list, function(a, b)
    if a.Distance == b.Distance then
      return a.Key < b.Key
    end
    return (a.Distance or 99999) < (b.Distance or 99999)
  end)
  g_HackShooterVIP_ShotESP.Enemies = list

  g_HackShooterVIP_ShotESP.ScanStats = { seen = seen, dead = dead, far = far, real = realCount, bots = botCount }
  return pc, realCount, botCount
end
local g_HackShooterVIP_ESPPrune = function(active, alive)
  for key, mark in pairs(g_HackShooterVIP_ShotESP.Marks or {}) do
    if not active[key] then
      g_HackShooterVIP_ESPDestroyMark(mark)
      g_HackShooterVIP_ShotESP.Marks[key] = nil
    end
  end
  for key, root in pairs(g_HackShooterVIP_ShotESP.HeaderRoots) do
    if not active[key] and root.PoolOwner and root.Groups then
      root.Groups.__Header = g_HackShooterVIP_ShotESP.Headers[key]
      g_HackShooterVIP_ShotESP.Headers[key] = nil
    end
  end
  for _, registry in ipairs({
    g_HackShooterVIP_ShotESP.Lines,
    g_HackShooterVIP_ShotESP.Names,
    g_HackShooterVIP_ShotESP.Decorations,
    g_HackShooterVIP_ShotESP.HeaderRoots
  }) do
    for key, data in pairs(registry) do
      if not active[key] then
        g_HackShooterVIP_ESPDestroyWidgetData(data)
        registry[key] = nil
      end
    end
  end
  for _, registry in ipairs({
    g_HackShooterVIP_ShotESP.Boxes,
    g_HackShooterVIP_ShotESP.HealthBars,
    g_HackShooterVIP_ShotESP.Skeletons,
    g_HackShooterVIP_ShotESP.Headers,
    g_HackShooterVIP_ShotESP.Footers
  }) do
    for key, group in pairs(registry) do
      if not active[key] then
        g_HackShooterVIP_ESPDestroyGroup(group)
        registry[key] = nil
      end
    end
  end
  for _, registry in ipairs({
    g_HackShooterVIP_ShotESP.BuildStage,
    g_HackShooterVIP_ShotESP.BoneNameCache,
    g_HackShooterVIP_ShotESP.BoneMeshes,
    g_HackShooterVIP_ShotESP.BonePoints
  }) do
    for key in pairs(registry) do
      if not active[key] then
        registry[key] = nil
      end
    end
  end
  for key in pairs(g_HackShooterVIP_ShotESP._BotCache) do
    if not alive[key] then
      g_HackShooterVIP_ShotESP._BotCache[key] = nil
    end
  end
end
_G.g_HackShooterVIP_TrackedVehicles = _G.g_HackShooterVIP_TrackedVehicles or {}

function _G.g_HackShooterVIP_TrackRadarVehicle(vehicleActor)
  if not vehicleActor then
    return false
  end
  local valid = false
  pcall(function()
    valid = vehicleActor.K2_GetActorLocation ~= nil
  end)
  if not valid then
    return false
  end
  local list = _G.g_HackShooterVIP_TrackedVehicles
  for _, entry in pairs(list) do
    local actor = type(entry) == "table" and (entry.Vehicle or entry.Actor or entry[1]) or entry
    if actor == vehicleActor then
      return true
    end
  end
  list[#list + 1] = vehicleActor
  return true
end

function _G.g_HackShooterVIP_ClearRadarVehicles()
  _G.g_HackShooterVIP_TrackedVehicles = {}
end

local g_HackShooterVIP_ESPRadarLine = function(index, color)
  local state = g_HackShooterVIP_ShotESP
  local line = state.RadarLines[index]
  if line and (line.Broken or not g_HackShooterVIP_ESPValid(line.Widget)) then
    g_HackShooterVIP_ESPDestroyWidgetData(line)
    state.RadarLines[index] = nil
    line = nil
  end
  if not line then
    line = g_HackShooterVIP_ESPCreateLine(color)
    if line then
      state.RadarLines[index] = line
    end
  elseif line.RadarColor ~= color then
    pcall(function()
      line.Widget:SetBrushColor(color)
    end)
    line.RadarColor = color
  end
  return line
end
local g_HackShooterVIP_RadarActiveLines = {}
local g_HackShooterVIP_ESPRadarDraw = function(index, x1, y1, x2, y2, thick, color)
  local line = g_HackShooterVIP_ESPRadarLine(index, color)
  if line then
    g_HackShooterVIP_ESPDrawLine(line, x1, y1, x2, y2, thick)
    g_HackShooterVIP_RadarActiveLines[index] = true
  end
end
local g_HackShooterVIP_ESPRadarHideInactive = function()
  local state = g_HackShooterVIP_ShotESP
  if not state or type(state.RadarLines) ~= "table" then
    return
  end
  for i, line in pairs(state.RadarLines) do
    if line and not g_HackShooterVIP_RadarActiveLines[i] then
      g_HackShooterVIP_ESPHide(line)
    end
  end
end
local g_HackShooterVIP_ESPRadarHideFrom = function(index)
  local state = g_HackShooterVIP_ShotESP
  if not state or type(state.RadarLines) ~= "table" then
    return
  end
  for i, line in pairs(state.RadarLines) do
    if index <= i and line then
      g_HackShooterVIP_ESPHide(line)
    end
  end
end
local g_HackShooterVIP_ESPRadarEnsureControls = function(canvas, canvasW, canvasH)
  local state = g_HackShooterVIP_ShotESP
  local ui = state.RadarUI
  if ui then
    for _, name in ipairs({
      "ToggleEvent",
      "CloseEvent"
    }) do
      local ev, handle = ui[name], ui[name .. "Handle"]
      if ev and handle ~= nil then
        pcall(function()
          ev:Remove(handle)
        end)
      end
    end
    for _, name in ipairs({
      "ToggleLabel",
      "ToggleButton",
      "CloseLabel",
      "CloseButton"
    }) do
      if g_HackShooterVIP_ESPValid(ui[name]) then
        pcall(function()
          ui[name]:RemoveFromParent()
        end)
      end
    end
    state.RadarUI = nil
    state.RadarCanvas = nil
  end
  state.RadarOpen = true
end
local g_HackShooterVIP_RadarSRGB = function(r, g, b, a)
  local function lin(c)
    c = c / 255
    if c <= 0.04045 then return c / 12.92 end
    return ((c + 0.055) / 1.055) ^ 2.4
  end
  return g_HackShooterVIP_ESPColor(lin(r), lin(g), lin(b), a or 1.0)
end

local g_HackShooterVIP_RadarPalette = nil
local function g_HackShooterVIP_RadarColors()
  if g_HackShooterVIP_RadarPalette then return g_HackShooterVIP_RadarPalette end
  local P = {
    disc = g_HackShooterVIP_RadarSRGB(22, 22, 28, 0.74),
    ringOuter = g_HackShooterVIP_RadarSRGB(255, 255, 255, 0.26),
    ringInner = g_HackShooterVIP_RadarSRGB(255, 255, 255, 0.13),
    tick = g_HackShooterVIP_RadarSRGB(255, 255, 255, 0.55),
    cross = g_HackShooterVIP_RadarSRGB(255, 255, 255, 0.09),
    self = g_HackShooterVIP_RadarSRGB(10, 132, 255, 1.0),
    selfArrow = g_HackShooterVIP_RadarSRGB(255, 255, 255, 1.0),
    visible = g_HackShooterVIP_RadarSRGB(48, 209, 88, 1.0),
    hidden = g_HackShooterVIP_RadarSRGB(255, 69, 58, 1.0),
    player = g_HackShooterVIP_RadarSRGB(255, 69, 58, 1.0),
    bot = g_HackShooterVIP_RadarSRGB(255, 159, 10, 1.0),
    vehicle = g_HackShooterVIP_RadarSRGB(191, 90, 242, 1.0),
    sweep = {},
  }

  for k = 1, 9 do
    local f = (k / 9) ^ 2
    P.sweep[k] = g_HackShooterVIP_RadarSRGB(10, 132, 255, 0.04 + 0.40 * f)
  end
  g_HackShooterVIP_RadarPalette = P
  return P
end

local g_HackShooterVIP_ESPUpdateRadar = function(canvasW, canvasH, me, myLoc, items)
  if not (canvasW and canvasH and me) or not myLoc then
    return
  end
  local state = g_HackShooterVIP_ShotESP
  g_HackShooterVIP_RadarActiveLines = {}
  local canvas = g_HackShooterVIP_ESPGetCanvas()
  g_HackShooterVIP_ESPRadarEnsureControls(canvas, canvasW, canvasH)
  if _G.g_HackShooterVIP_ESPOptions.Radar ~= true then
    g_HackShooterVIP_ESPRadarHideFrom(1)
    return
  end

  local R = math.floor(math.max(64.0, math.min(96.0, canvasW * 0.085, canvasH * 0.16)) + 0.5)
  local cx = math.floor(canvasW - R - 30.0 + 0.5)
  local cy = math.floor(canvasH * 0.60 + 0.5)
  local rangeMeters = 200.0
  local yaw = 0.0
  pcall(function()
    local rot = me:K2_GetActorRotation()
    yaw = math.rad(tonumber(rot.Yaw) or 0.0)
  end)
  local C = g_HackShooterVIP_RadarColors()
  local idx = 1
  local function seg(x1, y1, x2, y2, thick, color)
    g_HackShooterVIP_ESPRadarDraw(idx, x1, y1, x2, y2, thick, color)
    idx = idx + 1
  end

  for yy = -R, R, 2.0 do
    local half = math.sqrt(math.max(0, R * R - yy * yy))
    if half >= 1.0 then
      seg(cx - half, cy + yy, cx + half, cy + yy, 2.4, C.disc)
    end
  end

  local function ring(r, thick, color)
    local N = 48
    for i = 0, N - 1 do
      local a1 = (i / N) * math.pi * 2.0
      local a2 = ((i + 1) / N) * math.pi * 2.0
      seg(cx + math.cos(a1) * r, cy + math.sin(a1) * r, cx + math.cos(a2) * r, cy + math.sin(a2) * r, thick, color)
    end
  end
  ring(R - 0.5, 2.0, C.ringOuter)
  ring(R * 0.66, 1.5, C.ringInner)
  ring(R * 0.33, 1.5, C.ringInner)

  seg(cx - R * 0.92, cy, cx + R * 0.92, cy, 1.0, C.cross)
  seg(cx, cy - R * 0.92, cx, cy + R * 0.92, 1.0, C.cross)
  for k = 0, 3 do
    local a = -math.pi * 0.5 + k * math.pi * 0.5
    seg(cx + math.cos(a) * (R - 7), cy + math.sin(a) * (R - 7), cx + math.cos(a) * (R - 1), cy + math.sin(a) * (R - 1), 2.0, C.tick)
  end

  local tNow = (g_HackShooterVIP_ESPNow and g_HackShooterVIP_ESPNow()) or 0
  local head = (tNow * 1.4) % (math.pi * 2.0)
  for k = 1, 9 do
    local a = -math.pi * 0.5 + head - (k - 1) * (math.pi / 90.0)
    seg(cx, cy, cx + math.cos(a) * (R - 3), cy + math.sin(a) * (R - 3), 1.8, C.sweep[10 - k])
  end

  local function dot(px, py, r, color)
    for _, dy in ipairs({ -r * 0.6, 0, r * 0.6 }) do
      local half = math.sqrt(math.max(0, r * r - dy * dy))
      seg(px - half, py + dy, px + half, py + dy, 1.5, color)
    end
  end
  local function plot(actor, color, rad)
    local loc
    pcall(function()
      if actor and actor.K2_GetActorLocation then
        loc = actor:K2_GetActorLocation()
      end
    end)
    if not loc then
      local rec
      pcall(function() rec = ESPShared.GetFrameRecord(actor) end)
      loc = rec and rec.Location or nil
    end
    if not loc then return end
    local dx = (tonumber(loc.X) or 0) - (tonumber(myLoc.X) or 0)
    local dy = (tonumber(loc.Y) or 0) - (tonumber(myLoc.Y) or 0)
    local forward = dx * math.cos(yaw) + dy * math.sin(yaw)
    local right = -dx * math.sin(yaw) + dy * math.cos(yaw)
    local mx, my = right / 100.0, forward / 100.0
    local dist = math.sqrt(mx * mx + my * my)
    if dist > rangeMeters then return end
    local px = cx + mx / rangeMeters * (R - 6)
    local py = cy - my / rangeMeters * (R - 6)
    dot(px, py, rad, color)
  end

  dot(cx, cy, 3.0, C.self)

  local tipY, len, half = cy - R * 0.30, R * 0.15, 4.0
  for yy = 1, math.floor(len), 1 do
    local w = half * (yy / len)
    seg(cx - w, tipY + yy, cx + w, tipY + yy, 1.1, C.selfArrow)
  end

  local drawn = 0
  local tNowVis = g_HackShooterVIP_ESPNow()
  for _, item in ipairs(items or {}) do
    if drawn >= 40 then break end
    if item and item.Character then
      local covered = ESPShared.IsCovered(state.LastController, item.Character, item.Key, tNowVis)
      plot(item.Character, covered and C.hidden or C.visible, 3.2)
      drawn = drawn + 1
    end
  end
  local vehicles = _G.g_HackShooterVIP_TrackedVehicles
  if type(vehicles) == "table" then
    local vdrawn = 0
    for _, entry in pairs(vehicles) do
      if vdrawn >= 10 then break end
      local vehicle = entry
      if type(entry) == "table" then
        vehicle = entry.Vehicle or entry.Actor or entry.Character or entry.Pawn or entry[1]
      end
      if vehicle then
        local valid = false
        pcall(function() valid = vehicle.K2_GetActorLocation ~= nil end)
        if valid then
          plot(vehicle, C.vehicle, 3.0)
          vdrawn = vdrawn + 1
        end
      end
    end
  end
  g_HackShooterVIP_ESPRadarHideInactive()
end

local g_HackShooterVIP_ESPVisCache = {}
function ESPShared.IsCovered(pc, c, key, now)
  local entry = key and g_HackShooterVIP_ESPVisCache[key]
  if entry and now >= entry.Clock and now - entry.Clock < 0.12 then
    return entry.Covered
  end
  local covered = false
  if pc and c and pc.LineOfSightTo then
    local ok, los = pcall(pc.LineOfSightTo, pc, c)
    if ok then covered = not los end
  end
  if key then
    g_HackShooterVIP_ESPVisCache[key] = { Covered = covered, Clock = now }
  end
  return covered
end
local function g_HackShooterVIP_ESPUpdateTracer(key, colorKey, color, headScreen, footScreen, originCenter, opt)
  local line = g_HackShooterVIP_ShotESP.Lines[key]
  if opt.Line and (not line or not g_HackShooterVIP_ESPValid(line.Widget)) then
    g_HackShooterVIP_ESPDestroyWidgetData(line)
    line = g_HackShooterVIP_ESPCreateLine(color)
    if line then
      line.ColorKey = colorKey
    end
    g_HackShooterVIP_ShotESP.Lines[key] = line
  elseif opt.Line and line and line.ColorKey ~= colorKey then
    pcall(function()
      line.Widget:SetBrushColor(color)
    end)
    line.ColorKey = colorKey
  end
  if opt.Line and line then
    local tracerTarget = headScreen or footScreen
    if tracerTarget then
      local targetX, targetY = tracerTarget.X, tracerTarget.Y

      if headScreen then
        local barY = headScreen.Y - 4.0 - 13.0
        targetX = headScreen.X
        local topOff = 2.0
        if opt.Weapon == true then topOff = topOff + 19.0 end
        if opt.Nation == true then topOff = topOff + 20.0 end
        targetY = barY - topOff
      end
      g_HackShooterVIP_ESPDrawLine(line, originCenter.X, originCenter.Y, targetX, targetY, tonumber(_G.g_HackShooterVIP_HackShooterVIPShotESP.TracerThickness) or 1.8)
    end
  elseif line then
    g_HackShooterVIP_ESPHide(line)
  end
end

do
local ESP_WEAPON_NAMES = {
  [101001] = "AKM", [101002] = "M16A4", [101003] = "SCAR-L", [101004] = "M416",
  [101005] = "GROZA", [101006] = "AUG", [101007] = "QBZ", [101008] = "M762",
  [101009] = "MK47", [101010] = "G36C", [101012] = "HONEY BADGER", [101013] = "ACE32",
  [101014] = "FAMAS",
  [102001] = "UZI", [102002] = "UMP45", [102003] = "VECTOR", [102004] = "THOMPSON",
  [102005] = "PP-19", [102006] = "MP5K", [102007] = "P90",
  [103001] = "KAR98K", [103002] = "M24", [103003] = "AWM", [103004] = "SKS",
  [103005] = "VSS", [103006] = "MINI14", [103007] = "MK14", [103008] = "WIN94",
  [103009] = "SLR", [103010] = "QBU", [103011] = "MOSIN", [103012] = "AMR",
  [103013] = "MK12", [103014] = "M417", [103015] = "DSR",
  [104001] = "S686", [104002] = "S1897", [104003] = "S12K", [104004] = "DBS",
  [104005] = "M1014", [104006] = "SPAS-12", [104100] = "NS2000",
  [105001] = "M249", [105002] = "DP-28", [105010] = "MG3",
  [106001] = "P92", [106002] = "P1911", [106003] = "R1895", [106004] = "P18C",
  [106005] = "R45", [106006] = "SAWED-OFF", [106007] = "FLARE", [106008] = "SKORPION",
  [106010] = "DEAGLE",
  [107001] = "CROSSBOW",
  [108001] = "MACHETE", [108002] = "CROWBAR", [108003] = "SICKLE", [108004] = "PAN",
}

local g_HackShooterVIP_ESPWeaponLabel = function(pawn)
  local w
  pcall(function()
    if type(pawn.GetCurrentShootWeapon) == "function" then
      w = pawn:GetCurrentShootWeapon()
    end
  end)
  if not g_HackShooterVIP_ESPValid(w) then
    pcall(function()
      if type(pawn.GetCurrentWeapon) == "function" then
        w = pawn:GetCurrentWeapon()
      end
    end)
  end
  if not g_HackShooterVIP_ESPValid(w) then
    pcall(function()
      local wm = pawn.WeaponManagerComponent
      if g_HackShooterVIP_ESPValid(wm) then
        if type(wm.GetCurrentUsingWeapon) == "function" then
          w = wm:GetCurrentUsingWeapon()
        end
        if not g_HackShooterVIP_ESPValid(w) then
          w = wm.CurrentWeaponReplicated
        end
      end
    end)
  end
  if not g_HackShooterVIP_ESPValid(w) then
    return "FIST"
  end
  local wid
  pcall(function()
    if type(w.GetWeaponID) == "function" then
      wid = w:GetWeaponID()
    end
    wid = wid or w.WeaponID
  end)
  wid = tonumber(wid)
  if not wid or wid <= 0 then
    pcall(function()
      local def = type(w.GetItemDefineID) == "function" and w:GetItemDefineID() or nil
      wid = tonumber(def and (def.TypeSpecificID or def.ItemID))
    end)
  end
  local label = "?"
  if wid and ESP_WEAPON_NAMES[wid] then
    label = ESP_WEAPON_NAMES[wid]
  else
    local raw
    pcall(function()
      raw = w.WeaponName or (type(w.GetWeaponName) == "function" and w:GetWeaponName()) or nil
    end)
    if raw ~= nil and tostring(raw) ~= "" and tostring(raw) ~= "None" then
      label = tostring(raw):upper():sub(1, 14)
    end
  end
  return label, wid
end

local TYP_WEAPON_META = { [0]={w=113,h=22}, [1]={w=97,h=32}, [2]={w=101,h=29}, [3]={w=107,h=22}, [4]={w=64,h=27}, [5]={w=102,h=31}, [6]={w=117,h=18}, [7]={w=98,h=37}, [8]={w=116,h=23}, [9]={w=99,h=31}, [10]={w=104,h=26}, [11]={w=112,h=23}, [12]={w=115,h=24}, [13]={w=109,h=20}, [14]={w=101,h=30}, [15]={w=113,h=19}, [16]={w=100,h=27}, [17]={w=68,h=30}, [18]={w=220,h=180}, [19]={w=220,h=180}, [20]={w=220,h=180}, [21]={w=126,h=40}, [22]={w=110,h=16}, [23]={w=102,h=30}, [24]={w=98,h=28}, [25]={w=112,h=27}, [26]={w=115,h=27}, [27]={w=67,h=25}, [28]={w=74,h=28}, [29]={w=89,h=26}, [30]={w=42,h=31}, [31]={w=46,h=31}, [32]={w=112,h=23}, [33]={w=98,h=31}, [34]={w=70,h=23}, [35]={w=84,h=20}, [36]={w=101,h=24}, [37]={w=220,h=180}, [38]={w=100,h=43}, [39]={w=100,h=43}, [40]={w=100,h=43}, [41]={w=100,h=43} }
local TYP_WEAPON_SLOTS = { [101001]=23, [101002]=2, [101003]=5, [101004]=1, [101005]=4, [101006]=27, [101007]=28, [101008]=14, [101009]=10, [101010]=9, [101011]=1, [101012]=1, [101100]=1, [101101]=1, [101102]=1, [101901]=23, [101903]=5, [101908]=14, [102001]=30, [102002]=17, [102003]=34, [102004]=33, [102005]=29, [102007]=17, [102008]=17, [102105]=17, [102901]=30, [102903]=34, [103001]=0, [103002]=6, [103003]=22, [103004]=12, [103005]=16, [103006]=13, [103007]=3, [103008]=32, [103009]=26, [103010]=25, [103011]=22, [103012]=22, [103100]=22, [103101]=22, [103102]=22, [103103]=22, [103901]=0, [103902]=6, [103903]=22, [104001]=15, [104002]=11, [104003]=7, [104004]=7, [104100]=7, [104101]=7, [104102]=7, [105001]=24, [105002]=8, [105010]=24, [106001]=31, [106002]=31, [106003]=31, [106004]=31, [106005]=31, [106006]=35, [106007]=31, [106008]=31, [106009]=31, [106010]=31, [106011]=31, [106101]=31, [106103]=31, [106106]=31, [106107]=31, [106203]=31, [106908]=31, [107001]=36, [107002]=36, [107003]=36, [107004]=36, [107005]=36, [108001]=40, [108002]=39, [108003]=41, [108004]=38, [602001]=37, [602002]=19, [602003]=20, [602004]=18 }
local TYP_WEAPON_CAT_SLOTS = { [101]=1, [102]=17, [103]=22, [104]=7, [105]=24, [106]=31, [107]=36, [108]=38, [602]=18 }
local function g_HackShooterVIP_TYPWeaponSlot(wid)
  wid = tonumber(wid)
  if not wid or wid <= 0 then return 21 end
  local s = TYP_WEAPON_SLOTS[wid]
  if s ~= nil then return s end
  return TYP_WEAPON_CAT_SLOTS[math.floor(wid / 1000)] or 21
end

local g_HackShooterVIP_ESPNewTextData = function(canvas)
  local txt, slot
  pcall(function()
    txt = CGame:NewObjectFromPath("/Script/UMG.TextBlock", canvas)
  end)
  if not g_HackShooterVIP_ESPValid(txt) then
    return nil
  end
  pcall(function()
    slot = canvas:AddChildToCanvas(txt)
  end)
  if not slot then
    pcall(function()
      txt:RemoveFromParent()
    end)
    return nil
  end
  pcall(function()
    slot:SetAutoSize(true)
  end)
  pcall(function()
    slot:SetZOrder(1002)
  end)
  pcall(function()
    txt:SetJustification(1)
  end)
  pcall(function()
    txt:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
  end)
  g_HackShooterVIP_ESPSetTextColor(txt, ESP_WHITE)
  return { Widget = txt, Slot = slot, Visible = false }
end

local g_HackShooterVIP_ESPSetWidgetShown = function(data, shown)
  if not data or not data.Widget or data.Visible == shown then
    return
  end
  local ok = pcall(function()
    data.Widget:SetWidgetVisibility(shown and UEnums.ESlateVisibility.SelfHitTestInvisible or UEnums.ESlateVisibility.Collapsed)
  end)
  if ok then
    data.Visible = shown
  end
end

local g_HackShooterVIP_ESPPlaceText = function(data, text, x, y, anchorY, fontSize, anchorX)
  anchorX = anchorX or 0.5
  if data.LastText ~= text then
    pcall(function()
      data.Widget:SetText(text)
    end)
    data.LastText = text
  end
  if data.LastFont ~= fontSize then
    g_HackShooterVIP_ESPSetFont(data.Widget, fontSize)
    data.LastFont = fontSize
  end
  if not data.X or math.abs(data.X - x) >= 0.5 or math.abs(data.Y - y) >= 0.5 or data.AnchorY ~= anchorY or data.AnchorX ~= anchorX then
    pcall(function()
      data.Slot:SetPosition(g_HackShooterVIP_ESPV2(x, y))
      data.Slot:SetAlignment(g_HackShooterVIP_ESPV2(anchorX, anchorY))
    end)
    data.X, data.Y, data.AnchorY, data.AnchorX = x, y, anchorY, anchorX
  end
  g_HackShooterVIP_ESPSetWidgetShown(data, true)
end

function ESPShared.NewImageData(canvas)
  local img, slot
  pcall(function()
    img = CGame:NewObjectFromPath("/Script/UMG.Image", canvas)
  end)
  if not g_HackShooterVIP_ESPValid(img) then
    return nil
  end
  pcall(function()
    slot = canvas:AddChildToCanvas(img)
  end)
  if not slot then
    pcall(function()
      img:RemoveFromParent()
    end)
    return nil
  end
  pcall(function()
    slot:SetAutoSize(false)
    slot:SetZOrder(1001)
    slot:SetAlignment(g_HackShooterVIP_ESPV2(0.0, 0.0))
    img:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
  end)
  return { Widget = img, Slot = slot, Canvas = canvas, Visible = false }
end

local function resetImageWidgetForReuse(data)
  if not data then return end
  pcall(function()
    if data.Widget and g_HackShooterVIP_ESPValid(data.Widget) then
      data.Widget:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
      data.Widget:RemoveFromParent()
    end
  end)
  data.Visible = false
  data.LastTex = nil
  data.LastPath = nil
  data.LastTintKey = nil
  data.X, data.Y, data.W, data.H = nil, nil, nil, nil
  data.HadAsyncPath = false
  if not g_HackShooterVIP_ESPValid(data.Canvas) then
    data.Widget = nil
    data.Slot = nil
    return
  end
  local fresh = ESPShared.NewImageData(data.Canvas)
  if fresh then
    data.Widget = fresh.Widget
    data.Slot = fresh.Slot
  else
    data.Widget = nil
    data.Slot = nil
  end
end

function ESPShared.PlaceImage(data, tex, x, y, w, h, tint, tintKey)
  if not data or not g_HackShooterVIP_ESPValid(data.Widget) then
    return
  end
  if data.LastTex ~= tex then
    pcall(function()
      data.Widget:SetBrushFromTexture(tex, false)
    end)
    data.LastTex = tex
  end
  if data.LastTintKey ~= tintKey then
    pcall(function()
      data.Widget:SetColorAndOpacity(tint)
    end)
    data.LastTintKey = tintKey
  end
  if not data.X or math.abs(data.X - x) >= 0.5 or math.abs(data.Y - y) >= 0.5 then
    pcall(function()
      data.Slot:SetPosition(g_HackShooterVIP_ESPV2(x, y))
    end)
    data.X, data.Y = x, y
  end
  if not data.W or math.abs(data.W - w) >= 0.5 or math.abs(data.H - h) >= 0.5 then
    pcall(function()
      data.Slot:SetSize(g_HackShooterVIP_ESPV2(w, h))
    end)
    data.W, data.H = w, h
  end
  g_HackShooterVIP_ESPSetWidgetShown(data, true)
end

function ESPShared.PlaceImagePath(data, tex, path, x, y, w, h, tint, tintKey)
  if not data or not g_HackShooterVIP_ESPValid(data.Widget) then
    return false
  end
  if tex and g_HackShooterVIP_ESPValid(tex) then
    if data.HadAsyncPath then
      resetImageWidgetForReuse(data)
    end
    ESPShared.PlaceImage(data, tex, x, y, w, h, tint, tintKey)
    data.LastPath = nil
    return true
  end
  if type(path) ~= "string" or path == "" then
    g_HackShooterVIP_ESPSetWidgetShown(data, false)
    return false
  end
  if data.LastPath ~= path then
    if data.HadAsyncPath then
      resetImageWidgetForReuse(data)
    end
    local applied = false
    pcall(function()
      local img = data.Widget
      if type(img.SetBrushFromPathAsync) == "function" then
        img:SetBrushFromPathAsync(path, false)
        data.HadAsyncPath = true
        applied = true
      end
      if not applied then
        local okU, util = pcall(require, "client.slua_ui_framework.util")
        if okU and type(util) == "table" and type(util.SetTexture) == "function" then
          util.SetTexture(img, path, { sync = false, bMatchSize = false })
          data.HadAsyncPath = true
          applied = true
        end
      end
    end)
    if not applied then
      g_HackShooterVIP_ESPSetWidgetShown(data, false)
      return false
    end
    data.LastPath = path
    data.LastTex = nil
  end
  if data.LastTintKey ~= tintKey then
    pcall(function()
      data.Widget:SetColorAndOpacity(tint)
    end)
    data.LastTintKey = tintKey
  end
  if not data.X or math.abs(data.X - x) >= 0.5 or math.abs(data.Y - y) >= 0.5 then
    pcall(function()
      data.Slot:SetPosition(g_HackShooterVIP_ESPV2(x, y))
    end)
    data.X, data.Y = x, y
  end
  if not data.W or math.abs(data.W - w) >= 0.5 or math.abs(data.H - h) >= 0.5 then
    pcall(function()
      data.Slot:SetSize(g_HackShooterVIP_ESPV2(w, h))
    end)
    data.W, data.H = w, h
  end
  g_HackShooterVIP_ESPSetWidgetShown(data, true)
  return true
end

local g_HackShooterVIP_ESPHideMark = function(mark)
  if not mark then
    return
  end
  for _, set in ipairs({ mark.Box or {}, mark.PlateBorder or {}, mark.Dot or {} }) do
    for _, data in pairs(set) do
      g_HackShooterVIP_ESPHide(data)
    end
  end
  g_HackShooterVIP_ESPHide(mark.PlateFill)
  g_HackShooterVIP_ESPHide(mark.TeamBadge)
  g_HackShooterVIP_ESPHide(mark.HpTrack)
  g_HackShooterVIP_ESPHide(mark.HpFill)
  g_HackShooterVIP_ESPSetWidgetShown(mark.Name, false)
  g_HackShooterVIP_ESPSetWidgetShown(mark.TeamText, false)
  g_HackShooterVIP_ESPSetWidgetShown(mark.Dist, false)
  g_HackShooterVIP_ESPSetWidgetShown(mark.Weapon, false)
  g_HackShooterVIP_ESPSetWidgetShown(mark.WeaponIcon, false)
  g_HackShooterVIP_ESPSetWidgetShown(mark.FlagIcon, false)
  g_HackShooterVIP_ESPSetWidgetShown(mark.FlagText, false)
end

local ESP_PLATE_GLASS = g_HackShooterVIP_ESPColor(0.0, 0.0, 0.0, 0.0)
local ESP_NAME_HEALTH_BG = g_HackShooterVIP_ESPColor(1.0, 0.231, 0.188, 0.34)
local ESP_NAME_HEALTH_EDGE = g_HackShooterVIP_ESPColor(1.0, 0.82, 0.82, 0.96)

local g_HackShooterVIP_ESPDrawEdges = function(set, color, l, t, r, b, thick, shown)
  if not shown then
    for _, data in pairs(set) do
      g_HackShooterVIP_ESPHide(data)
    end
    return
  end
  local segs = { { l, t, r, t }, { r, t, r, b }, { r, b, l, b }, { l, b, l, t } }
  for i, sg in ipairs(segs) do
    local data = set[i]
    if not data then
      data = g_HackShooterVIP_ESPCreateLine(color)
      set[i] = data
    end
    if data then
      g_HackShooterVIP_ESPDrawLine(data, sg[1], sg[2], sg[3], sg[4], thick)
    end
  end
end

local g_HackShooterVIP_ESPPaintSet = function(set, color)
  for _, data in pairs(set) do
    pcall(function()
      data.Widget:SetBrushColor(color)
    end)
  end
end

local g_HackShooterVIP_ESPDrawDot = function(set, color, x, y, shown)
  if not shown then
    for _, data in pairs(set) do
      g_HackShooterVIP_ESPHide(data)
    end
    return
  end
  local rows = { { -2.0, 1.4 }, { 0.0, 2.6 }, { 2.0, 1.4 } }
  for i, row in ipairs(rows) do
    local data = set[i]
    if not data then
      data = g_HackShooterVIP_ESPCreateLine(color)
      set[i] = data
    end
    if data then
      g_HackShooterVIP_ESPDrawLine(data, x - row[2], y + row[1], x + row[2], y + row[1], 1.6)
    end
  end
end

local g_HackShooterVIP_ESPUpdateMark = function(key, item, character, headScreen, footScreen, opt, visCol, now)
  local shotESP = g_HackShooterVIP_ShotESP
  shotESP.Marks = shotESP.Marks or {}
  local mark = shotESP.Marks[key]
  if not mark then
    mark = { Box = {}, PlateBorder = {}, Dot = {} }
    shotESP.Marks[key] = mark
  end
  local canvas = g_HackShooterVIP_ESPGetCanvas()
  if not headScreen or not footScreen or not g_HackShooterVIP_ESPValid(canvas) then
    g_HackShooterVIP_ESPHideMark(mark)
    return
  end
  local top, bot = headScreen.Y, footScreen.Y
  local h = math.abs(bot - top)
  if h < 14 then
    h = 14
    bot = top + h
  end
  local cx = (headScreen.X + footScreen.X) * 0.5
  local w = math.max(8, h * 0.55)
  local l, r = cx - w * 0.5, cx + w * 0.5

  local boxCol = (item.IsBot == true) and ESPShared.TYP.LineBot or ESPShared.TYP.LinePlayer
  if mark.ColorKey ~= boxCol then
    g_HackShooterVIP_ESPPaintSet(mark.Box, boxCol)
    mark.ColorKey = boxCol
  end
  local uiFont = 7
  local distFont = 8

  g_HackShooterVIP_ESPDrawEdges(mark.Box, boxCol, l, top, r, bot, 1.4, opt.Box == true)
  g_HackShooterVIP_ESPDrawDot(mark.Dot, boxCol, headScreen.X, headScreen.Y, opt.Skeleton == true)

  local hpOn = opt.Health == true
  local nameOn = opt.Name == true
  local ratio = g_HackShooterVIP_ESPHealthRatio(character)
  ratio = math.max(0, math.min(1, type(ratio) == "number" and ratio or 1))
  local isBot = item.IsBot == true
  local isKnocked = ratio <= 0.001
  local stateKey = isKnocked and "KNOCK" or (isBot and "BOT" or "PLAYER")

  local badgeCol = isKnocked and ESPShared.TYP.BadgeKnock or (isBot and ESPShared.TYP.BadgeBot or ESPShared.TYP.BadgePlayer)
  local hpCol = isKnocked and ESPShared.TYP.HpKnock or (isBot and ESPShared.TYP.HpBot or ESPShared.TYP.HpPlayer)
  local borderCol = isKnocked and ESPShared.TYP.BorderKnock or (isBot and ESPShared.TYP.BorderBot or ESPShared.TYP.BorderPlayer)
  local wpnTint = isKnocked and ESPShared.TYP.WpnKnock or (isBot and ESPShared.TYP.WpnBot or ESPShared.TYP.WpnPlayer)

  local totalW = 96.0
  local barH = 13.0
  local badgeW = 18.0
  local barX = cx - totalW * 0.5
  local barY = top - 4.0 - barH
  local midY = barY + barH * 0.5

  if hpOn or nameOn then
    mark.PlateFill = mark.PlateFill or g_HackShooterVIP_ESPCreateLine(ESPShared.TYP.Bg)
    mark.TeamBadge = mark.TeamBadge or g_HackShooterVIP_ESPCreateLine(badgeCol)
    mark.HpFill = mark.HpFill or g_HackShooterVIP_ESPCreateLine(hpCol)
    g_HackShooterVIP_ESPHide(mark.HpTrack)

    if mark.PlateFill then
      g_HackShooterVIP_ESPDrawLine(mark.PlateFill, barX, midY, barX + totalW, midY, barH)
    end
    if mark.StateKey ~= stateKey then
      mark.StateKey = stateKey
      if mark.TeamBadge then pcall(function() mark.TeamBadge.Widget:SetBrushColor(badgeCol) end) end
      if mark.HpFill then pcall(function() mark.HpFill.Widget:SetBrushColor(hpCol) end) end
      g_HackShooterVIP_ESPPaintSet(mark.PlateBorder, borderCol)
    end
    if mark.TeamBadge then
      g_HackShooterVIP_ESPDrawLine(mark.TeamBadge, barX, midY, barX + badgeW, midY, barH)
    end
    if mark.HpFill then
      if hpOn and ratio > 0.01 then
        local fillR = barX + badgeW + (totalW - badgeW) * ratio
        g_HackShooterVIP_ESPDrawLine(mark.HpFill, barX + badgeW, midY, fillR, midY, barH)
      else
        g_HackShooterVIP_ESPHide(mark.HpFill)
      end
    end
    g_HackShooterVIP_ESPDrawEdges(mark.PlateBorder, borderCol, barX, barY, barX + totalW, barY + barH, 1.0, true)

    if not mark.TeamClock or now - mark.TeamClock >= 1.0 or now < mark.TeamClock then
      local tid = math.max(0, math.floor(tonumber(g_HackShooterVIP_ESPGetTeamID(character)) or 0))
      mark.TeamStr = (tid >= 1000) and tostring(tid % 100) or tostring(tid)
      mark.TeamClock = now
    end
    mark.TeamText = mark.TeamText or g_HackShooterVIP_ESPNewTextData(canvas)
    if mark.TeamText then
      g_HackShooterVIP_ESPPlaceText(mark.TeamText, mark.TeamStr or "0", barX + badgeW * 0.5, midY, 0.5, uiFont, 0.5)
      pcall(function() if mark.TeamText.Widget then mark.TeamText.Widget:SetColorAndOpacity(ESP_WHITE) end end)
    end

    if nameOn then
      local name = g_HackShooterVIP_ESPResolvePlayerName(character)
      if type(name) ~= "string" or name == "" then name = isBot and "BOT" or "PLAYER" end
      if #name > 10 then name = name:sub(1, 10) end
      mark.Name = mark.Name or g_HackShooterVIP_ESPNewTextData(canvas)
      if mark.Name then
        g_HackShooterVIP_ESPPlaceText(mark.Name, name, barX + badgeW + (totalW - badgeW) * 0.5, midY, 0.5, uiFont, 0.5)
        pcall(function() if mark.Name.Widget then mark.Name.Widget:SetColorAndOpacity(ESP_WHITE) end end)
      end
    else
      g_HackShooterVIP_ESPSetWidgetShown(mark.Name, false)
    end
  else
    g_HackShooterVIP_ESPHide(mark.PlateFill)
    g_HackShooterVIP_ESPHide(mark.TeamBadge)
    g_HackShooterVIP_ESPHide(mark.HpTrack)
    g_HackShooterVIP_ESPHide(mark.HpFill)
    g_HackShooterVIP_ESPDrawEdges(mark.PlateBorder, borderCol, 0, 0, 0, 0, 0, false)
    g_HackShooterVIP_ESPSetWidgetShown(mark.TeamText, false)
    g_HackShooterVIP_ESPSetWidgetShown(mark.Name, false)
  end

  if opt.Distance == true then
    local meters = math.max(0, math.floor((tonumber(item.Distance) or 0) + 0.5))
    mark.Dist = mark.Dist or g_HackShooterVIP_ESPNewTextData(canvas)
    if mark.Dist then
      g_HackShooterVIP_ESPPlaceText(mark.Dist, string.format("%dM", meters), barX, barY - 2.0, 1.0, distFont, 0.0)
      if mark.DistColorSet ~= true then
        mark.DistColorSet = true
        pcall(function() if mark.Dist.Widget then mark.Dist.Widget:SetColorAndOpacity(ESPShared.TYP.Dist) end end)
      end
    end
  else
    g_HackShooterVIP_ESPSetWidgetShown(mark.Dist, false)
  end

  if opt.Weapon == true then
    if not mark.WeaponClock or now - mark.WeaponClock >= 0.5 or now < mark.WeaponClock then
      local ok, label, wid = pcall(g_HackShooterVIP_ESPWeaponLabel, character)
      mark.WeaponLabel = ok and label or "?"
      mark.WeaponSlot = ok and g_HackShooterVIP_TYPWeaponSlot(wid) or 21
      mark.WeaponClock = now
    end
    local slot = mark.WeaponSlot or 21
    local U = rawget(_G, "xerr0rUI")
    local tex = (type(U) == "table" and type(U.LoadAsset) == "function") and U.LoadAsset("typ_w_" .. tostring(slot)) or nil
    if tex and g_HackShooterVIP_ESPValid(tex) then
      local meta = TYP_WEAPON_META[slot] or { w = 110, h = 24 }
      local drawH = 16.0
      local drawW = math.min(42.0, drawH * (meta.w / math.max(1, meta.h)))
      local wx = cx - drawW * 0.5
      local wy = barY - drawH - 3.0
      mark.WeaponIcon = mark.WeaponIcon or ESPShared.NewImageData(canvas)
      if mark.WeaponIcon then
        ESPShared.PlaceImage(mark.WeaponIcon, tex, wx, wy, drawW, drawH, wpnTint, stateKey)
      end
      g_HackShooterVIP_ESPSetWidgetShown(mark.Weapon, false)
    else
      g_HackShooterVIP_ESPSetWidgetShown(mark.WeaponIcon, false)
      mark.Weapon = mark.Weapon or g_HackShooterVIP_ESPNewTextData(canvas)
      if mark.Weapon then
        g_HackShooterVIP_ESPPlaceText(mark.Weapon, mark.WeaponLabel or "?", cx, barY - 3.0, 1.0, uiFont, 0.5)
        pcall(function() if mark.Weapon.Widget then mark.Weapon.Widget:SetColorAndOpacity(wpnTint) end end)
      end
    end
  else
    g_HackShooterVIP_ESPSetWidgetShown(mark.WeaponIcon, false)
    g_HackShooterVIP_ESPSetWidgetShown(mark.Weapon, false)
  end

  if opt.Nation == true and not isBot then
    if not mark.NationClock or now - mark.NationClock >= 2.0 or now < mark.NationClock then
      local code = "G1"
      pcall(function()
        local ps = character.PlayerState or (type(character.GetPlayerStateSafety) == "function" and character:GetPlayerStateSafety())
        local raw = (ps and (ps.Nation or ps.Country or (type(ps.GetNation) == "function" and ps:GetNation())))
          or character.Nation or character.Country or (type(character.GetNation) == "function" and character:GetNation())
        if raw ~= nil then
          local s = tostring(raw):gsub("%s+", "")
          if s ~= "" and s ~= "0" and s ~= "nil" and s:upper() ~= "NONE" then
            code = s:upper()
          end
        end
      end)
      if mark.NationCode ~= code then
        mark.NationCode = code
        mark.NationPath = nil
        mark.NationTex = nil
        pcall(function()
          local cdt = rawget(_G, "CDataTable") or CDataTable
          local row = cdt and type(cdt.GetTableData) == "function"
            and (cdt.GetTableData("RegionConfig", code) or cdt.GetTableData("RegionConfig", "G1"))
          mark.NationPath = (row and row.res_path and row.res_path ~= "" and row.res_path)
            or "/Game/UMG/Texture/Atlas/NationalflagUI/Frames/T_icon_flag_iland_png.T_icon_flag_iland_png"
        end)
      end
      mark.NationClock = now
    end
    local code = mark.NationCode or "G1"
    local fy = (opt.Weapon == true) and (barY - 16.0 - 3.0 - 22.0) or (barY - 22.0)
    local path = mark.NationPath or "/Game/UMG/Texture/Atlas/NationalflagUI/Frames/T_icon_flag_iland_png.T_icon_flag_iland_png"
    local ftex = mark.NationTex
    if not (ftex and g_HackShooterVIP_ESPValid(ftex)) then
      local U = rawget(_G, "xerr0rUI")
      ftex = (type(U) == "table" and type(U.LoadAsset) == "function") and U.LoadAsset("flag_" .. code:sub(1, 2)) or nil
      if not (ftex and g_HackShooterVIP_ESPValid(ftex)) then
        pcall(function()
          if type(LoadObject) == "function" then ftex = LoadObject(path) end
          if not ftex and UE4 and UE4.UObject and type(UE4.UObject.Load) == "function" then
            ftex = UE4.UObject.Load(path)
          end
        end)
      end
      if ftex and g_HackShooterVIP_ESPValid(ftex) then
        mark.NationTex = ftex
      end
    end
    mark.FlagIcon = mark.FlagIcon or ESPShared.NewImageData(canvas)
    if mark.FlagIcon and mark.FlagIcon.Widget and g_HackShooterVIP_ESPValid(mark.FlagIcon.Widget) then
      if ftex and g_HackShooterVIP_ESPValid(ftex) then
        ESPShared.PlaceImage(mark.FlagIcon, ftex, cx - 15.0, fy, 30.0, 20.0, ESP_WHITE, "FLAG_WHITE")
        g_HackShooterVIP_ESPSetWidgetShown(mark.FlagText, false)
      else
        local applied = false
        if mark.FlagLoadedPath ~= path then
          pcall(function()
            local w = mark.FlagIcon.Widget
            if type(w.SetBrushFromPathAsync) == "function" then
              w:SetBrushFromPathAsync(path, false)
              applied = true
            else
              local util = require("client.slua_ui_framework.util")
              if util and type(util.SetTexture) == "function" then
                util.SetTexture(w, path, { sync = false, bMatchSize = false })
                applied = true
              end
            end
          end)
          if applied then mark.FlagLoadedPath = path end
        else
          applied = true
        end
        if applied or mark.FlagLoadedPath == path then
          g_HackShooterVIP_ESPSetWidgetShown(mark.FlagIcon, true)
          pcall(function()
            if mark.FlagIcon.Slot then
              mark.FlagIcon.Slot:SetPosition(g_HackShooterVIP_ESPV2(cx - 15.0, fy))
              mark.FlagIcon.Slot:SetSize(g_HackShooterVIP_ESPV2(30.0, 20.0))
            end
          end)
          g_HackShooterVIP_ESPSetWidgetShown(mark.FlagText, false)
        else
          g_HackShooterVIP_ESPSetWidgetShown(mark.FlagIcon, false)
          mark.FlagText = mark.FlagText or g_HackShooterVIP_ESPNewTextData(canvas)
          if mark.FlagText then
            g_HackShooterVIP_ESPPlaceText(mark.FlagText, code:sub(1, 2), cx, fy + 10.0, 0.5, 8, 0.5)
            pcall(function() if mark.FlagText.Widget then mark.FlagText.Widget:SetColorAndOpacity(ESP_WHITE) end end)
          end
        end
      end
    else
      g_HackShooterVIP_ESPSetWidgetShown(mark.FlagIcon, false)
      mark.FlagText = mark.FlagText or g_HackShooterVIP_ESPNewTextData(canvas)
      if mark.FlagText then
        g_HackShooterVIP_ESPPlaceText(mark.FlagText, code:sub(1, 2), cx, fy + 10.0, 0.5, 8, 0.5)
        pcall(function() if mark.FlagText.Widget then mark.FlagText.Widget:SetColorAndOpacity(ESP_WHITE) end end)
      end
    end
  else
    g_HackShooterVIP_ESPSetWidgetShown(mark.FlagIcon, false)
    g_HackShooterVIP_ESPSetWidgetShown(mark.FlagText, false)
  end
end

ESPShared.DrawMark = g_HackShooterVIP_ESPUpdateMark
end

do
  local LOOT_DEFS = {
    [103003] = { markId = 72004, label = "AWM", tier = 1, slot = 22, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_AWM.Icon_WEP_AWM" },
    [103012] = { markId = 72005, label = "AMR", tier = 1, slot = 22, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_AMR.Icon_WEP_AMR" },
    [101005] = { markId = 72006, label = "GROZA", tier = 1, slot = 4, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_GROZA.Icon_WEP_GROZA" },
    [105010] = { markId = 72008, label = "MG3", tier = 1, slot = 24, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_MG3.Icon_WEP_MG3" },
    [502001] = { markId = 72020, label = "NON 1", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Equipment/Icon_Helmet_Lv1.Icon_Helmet_Lv1" },
    [502002] = { markId = 72020, label = "NON 2", tier = 2, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Equipment/Icon_Helmet_Lv2.Icon_Helmet_Lv2" },
    [502003] = { markId = 72020, label = "NON 3", tier = 1, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Equipment/Icon_Helmet_Lv3.Icon_Helmet_Lv3" },
    [502005] = { markId = 72020, label = "NON 3", tier = 1, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Equipment/Icon_Helmet_Lv3.Icon_Helmet_Lv3" },
    [503001] = { markId = 72021, label = "GIAP 1", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Equipment/Icon_Armor_Lv1.Icon_Armor_Lv1" },
    [503002] = { markId = 72021, label = "GIAP 2", tier = 2, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Equipment/Icon_Armor_Lv2.Icon_Armor_Lv2" },
    [503003] = { markId = 72021, label = "GIAP 3", tier = 1, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Equipment/Icon_Armor_Lv3.Icon_Armor_Lv3" },
    [501001] = { markId = 72022, label = "BALO 1", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Equipment/Icon_Bag_Lv1_A.Icon_Bag_Lv1_A" },
    [501002] = { markId = 72022, label = "BALO 2", tier = 2, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Equipment/Icon_Bag_Lv2_A.Icon_Bag_Lv2_A" },
    [501003] = { markId = 72022, label = "BALO 3", tier = 1, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Equipment/Icon_Bag_Lv3_A.Icon_Bag_Lv3_A" },
    [501006] = { markId = 72022, label = "BALO 3", tier = 1, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Equipment/Icon_Bag_Lv3_A.Icon_Bag_Lv3_A" },
    [203001] = { markId = 72025, label = "RED DOT", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Attach/Icon_MZJ_HD.Icon_MZJ_HD" },
    [203002] = { markId = 72025, label = "HOLO", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Attach/Icon_MZJ_QX.Icon_MZJ_QX" },
    [203003] = { markId = 72025, label = "2X", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Attach/Icon_MZJ_2X.Icon_MZJ_2X" },
    [203005] = { markId = 72023, label = "8X", tier = 1, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Attach/Icon_MZJ_8X.Icon_MZJ_8X" },
    [20300500] = { markId = 72023, label = "8X", tier = 1, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Attach/Icon_MZJ_8X.Icon_MZJ_8X" },
    [203006] = { markId = 72023, label = "8X", tier = 1, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Attach/Icon_MZJ_8X.Icon_MZJ_8X" },
    [101004] = { markId = 72010, label = "M416", tier = 2, slot = 1, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_M416.Icon_WEP_M416" },
    [101001] = { markId = 72011, label = "AKM", tier = 2, slot = 23, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_AK47.Icon_WEP_AK47" },
    [101003] = { markId = 72034, label = "SCAR-L", tier = 2, slot = 5, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_SCAR.Icon_WEP_SCAR" },
    [103002] = { markId = 72014, label = "M24", tier = 2, slot = 6, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_M24.Icon_WEP_M24" },
    [103001] = { markId = 72014, label = "KAR98K", tier = 2, slot = 0, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_Kar98k.Icon_WEP_Kar98k" },
    [101008] = { markId = 72011, label = "M762", tier = 2, slot = 14, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_M762.Icon_WEP_M762" },
    [102105] = { markId = 72016, label = "P90", tier = 2, slot = 17, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_P90.Icon_WEP_P90" },
    [102002] = { markId = 72017, label = "UMP45", tier = 2, slot = 17, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_UMP45.Icon_WEP_UMP45" },
    [104004] = { markId = 72044, label = "DBS", tier = 2, slot = 7, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_DP12.Icon_WEP_DP12" },
    [104003] = { markId = 72045, label = "S12K", tier = 2, slot = 7, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_S12K.Icon_WEP_S12K" },
    [203015] = { markId = 72024, label = "6X", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Attach/Icon_MZJ_6X.Icon_MZJ_6X" },
    [20301500] = { markId = 72024, label = "6X", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Attach/Icon_MZJ_6X.Icon_MZJ_6X" },
    [203004] = { markId = 72025, label = "4X", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Attach/Icon_MZJ_4X.Icon_MZJ_4X" },
    [20300400] = { markId = 72025, label = "4X", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Attach/Icon_MZJ_4X.Icon_MZJ_4X" },
    [203014] = { markId = 72032, label = "3X", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Attach/Icon_MZJ_3X.Icon_MZJ_3X" },
    [20301400] = { markId = 72032, label = "3X", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Attach/Icon_MZJ_3X.Icon_MZJ_3X" },
    [602004] = { markId = 72029, label = "BOM", tier = 3, slot = 18, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_Grenade.Icon_WEP_Grenade" },
    [60200400] = { markId = 72029, label = "BOM", tier = 3, slot = 18, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_Grenade.Icon_WEP_Grenade" },
    [602002] = { markId = 72030, label = "SMOKE", tier = 3, slot = 19, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_SmokeBomb.Icon_WEP_SmokeBomb" },
    [60200200] = { markId = 72030, label = "SMOKE", tier = 3, slot = 19, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_SmokeBomb.Icon_WEP_SmokeBomb" },
    [602003] = { markId = 72031, label = "LUA", tier = 3, slot = 20, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_FireBomb.Icon_WEP_FireBomb" },
    [602005] = { markId = 72031, label = "LUA", tier = 3, slot = 20, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_FireBomb.Icon_WEP_FireBomb" },
    [60200300] = { markId = 72031, label = "LUA", tier = 3, slot = 20, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_FireBomb.Icon_WEP_FireBomb" },
    [601005] = { markId = 72026, label = "MEDKIT", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Supply/Icon_Supply_MedKit.Icon_Supply_MedKit" },
    [601001] = { markId = 72027, label = "FIRST AID", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Supply/Icon_Supply_FirstAidKit.Icon_Supply_FirstAidKit" },
    [601006] = { markId = 72028, label = "ADRENALINE", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Supply/Icon_Supply_Adrenaline.Icon_Supply_Adrenaline" },
    [601003] = { markId = 72039, label = "NUOC", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Supply/Icon_Supply_EnergyDrink.Icon_Supply_EnergyDrink" },
    [601002] = { markId = 72040, label = "THUOC", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Supply/Icon_Supply_Painkiller.Icon_Supply_Painkiller" },
    [601004] = { markId = 72027, label = "BANDAGE", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Supply/Icon_Supply_Bandage.Icon_Supply_Bandage" },
    [302001] = { label = "5.56mm", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Ammo/Icon_Ammo_556mm.Icon_Ammo_556mm" },
    [303001] = { label = "7.62mm", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Ammo/Icon_Ammo_762mm.Icon_Ammo_762mm" },
    [301001] = { label = "9mm", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Ammo/Icon_Ammo_9mm.Icon_Ammo_9mm" },
    [306001] = { label = ".45 ACP", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Ammo/Icon_Ammo_45ACP.Icon_Ammo_45ACP" },
    [304001] = { label = "12G", tier = 3, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Ammo/Icon_Ammo_12Guage.Icon_Ammo_12Guage" },
    [305001] = { label = ".300", tier = 1, icon = "/Game/Arts/UI/TableIcons/ItemIcon/Ammo/Icon_Ammo_300Magnum.Icon_Ammo_300Magnum" },
  }
  local LOOT_NAMEMAP = {
    { "wep_awm", 103003 }, { "wep_amr", 103012 }, { "wep_groza", 101005 }, { "wep_mg3", 105010 },
    { "helmet_lv3", 502003 }, { "armor_lv3", 503003 }, { "vest_3", 503003 }, { "bag_lv3", 501003 },
    { "mzj_8x", 203005 },
    { "wep_m416", 101004 }, { "wep_ak47", 101001 }, { "wep_scar", 101003 },
    { "wep_m24", 103002 }, { "wep_p90", 102105 }, { "wep_ump", 102002 },
    { "wep_dp12", 104004 }, { "wep_s12k", 104003 },
    { "mzj_6x", 203015 }, { "mzj_4x", 203004 }, { "mzj_3x", 203014 },
    { "boost_mkit", 601005 }, { "firstaid", 601001 }, { "first_aid", 601001 },
    { "adrenaline", 601006 }, { "boost_drink", 601003 }, { "boost_pills", 601002 },
    { "wep_grenade", 602004 }, { "smokebomb", 602002 }, { "smoke", 602002 }, { "firebomb", 602003 }, { "molotov", 602003 },
  }
  local gameTexCache = {}
  local function loadLootTex(def)
    if not def then return nil end
    if def.icon then
      local c = gameTexCache[def.icon]
      if c ~= nil then
        if c ~= false and g_HackShooterVIP_ESPValid(c) then return c end
      else
        local o = nil
        pcall(function()
          if slua and type(slua.loadObject) == "function" then o = slua.loadObject(def.icon) end
          if not o and type(LoadObject) == "function" then o = LoadObject(def.icon) end
          if not o and UE4 and UE4.UObject and type(UE4.UObject.Load) == "function" then o = UE4.UObject.Load(def.icon) end
        end)
        if o and g_HackShooterVIP_ESPValid(o) then
          gameTexCache[def.icon] = o
          return o
        end
        gameTexCache[def.icon] = false
      end
    end
    if def.slot then
      local U = rawget(_G, "xerr0rUI")
      local t = (type(U) == "table" and type(U.LoadAsset) == "function") and U.LoadAsset("typ_w_" .. tostring(def.slot)) or nil
      if t and g_HackShooterVIP_ESPValid(t) then return t end
    end
    return nil
  end
  local TIER_COLS = {
    [1] = g_HackShooterVIP_ESPColor(1.0, 0.84, 0.0, 1.0),
    [2] = g_HackShooterVIP_ESPColor(0.0, 0.90, 1.0, 1.0),
    [3] = g_HackShooterVIP_ESPColor(0.55, 1.0, 0.65, 1.0),
  }
  local BOM_RED = g_HackShooterVIP_ESPColor(1.0, 0.20, 0.20, 1.0)
  local MOL_ORANGE = g_HackShooterVIP_ESPColor(1.0, 0.55, 0.10, 1.0)

  local lootCache = { items = {}, scanAt = -999, pool = {}, iconPool = {}, clsCache = {}, nativeMarks = {}, smcPatchedMax = 0, uiHooked = false }
  local LOOT_MARK_UI = "/Game/Mod/EvoBase/BluePrints/UI/ScreenMark/Item/CommonActorScreenMark_UIBP.CommonActorScreenMark_UIBP_C"
  local LOOT_MARK_IDS = {}
  for _, d in pairs(LOOT_DEFS) do if d.markId then LOOT_MARK_IDS[d.markId] = d.icon end end
  LOOT_MARK_IDS[101005] = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_FireBomb.Icon_WEP_FireBomb"

  local function getMarkTools()
    local t = rawget(_G, "InGameMarkTools") or (package and package.loaded and package.loaded["GameLua.Mod.BaseMod.Common.InGameMarkTools"])
    if not t then
      local ok, loaded = pcall(require, "GameLua.Mod.BaseMod.Common.InGameMarkTools")
      if ok and loaded then t = loaded; _G.InGameMarkTools = loaded end
    end
    return t
  end

  local function hideNativeLootMark(mId)
    if not mId then return end
    local t = getMarkTools()
    if t and type(t.HideMapMark) == "function" then pcall(t.HideMapMark, mId) end
    if t and type(t.GetMarkDispatchManager) == "function" then
      local okM, mgr = pcall(t.GetMarkDispatchManager)
      if okM and g_HackShooterVIP_ESPValid(mgr) and type(mgr.ShowOrHideMapMark) == "function" then
        pcall(mgr.ShowOrHideMapMark, mgr, mId, false)
      end
    end
  end

  local function clearAllNativeLootMarks()
    for k, mId in pairs(lootCache.nativeMarks) do
      hideNativeLootMark(mId)
      lootCache.nativeMarks[k] = nil
    end
  end

  local function ensureNativeLootMarkSetup(maxCm)
    if not lootCache.uiHooked then
      pcall(function()
        local uiMod = (package and package.loaded and package.loaded["GameLua.Mod.BaseMod.Client.ScreenMarkUI.CommonActorScreenMarkUI"])
          or require("GameLua.Mod.BaseMod.Client.ScreenMarkUI.CommonActorScreenMarkUI")
        if uiMod and not uiMod._victory_loot_mark_hooked then
          uiMod._victory_loot_mark_hooked = true
          local oldSetup = uiMod.SetUpInfoInternal
          local oldSwitch = uiMod.SwitchIfOutOfScreen
          local ESlate = rawget(_G, "UEnums") and _G.UEnums.ESlateVisibility
          local visVal = (ESlate and ESlate.SelfHitTestInvisible) or 4
          local colVal = (ESlate and ESlate.Collapsed) or 1
          uiMod.SetUpInfoInternal = function(self, markId)
            if type(oldSetup) == "function" then pcall(oldSetup, self, markId) end
            local id = tonumber(markId) or markId
            if not LOOT_MARK_IDS[id] then return end
            pcall(function()
              if self.Image_Icon and self.Image_Icon.SetWidgetVisibility then self.Image_Icon:SetWidgetVisibility(visVal) end
              if self.Image_BG and self.Image_BG.SetWidgetVisibility then self.Image_BG:SetWidgetVisibility(visVal) end
              local iconPath = LOOT_MARK_IDS[id]
              if iconPath and self.Image_Icon and type(self.Image_Icon.SetBrushFromTexture) == "function" then
                local tex = loadLootTex({ icon = iconPath })
                if tex then self.Image_Icon:SetBrushFromTexture(tex, true) end
              end
              local mc = self.SCMarkConfig
              if self.Text_Distance and self.Text_Distance.SetWidgetVisibility and mc and mc.CommonMarkConfig and mc.CommonMarkConfig.bDistance then
                self.Text_Distance:SetWidgetVisibility(visVal)
              end
            end)
          end
          uiMod.SwitchIfOutOfScreen = function(self, isOutOfScreen)
            local id = tonumber(self and self.ID) or (self and self.ID)
            if not LOOT_MARK_IDS[id] then
              if type(oldSwitch) == "function" then return oldSwitch(self, isOutOfScreen) end
              return
            end
            if type(oldSwitch) == "function" then pcall(oldSwitch, self, isOutOfScreen) end
            pcall(function()
              if self.Image_Icon and self.Image_Icon.SetWidgetVisibility then self.Image_Icon:SetWidgetVisibility(visVal) end
              if self.Image_BG and self.Image_BG.SetWidgetVisibility then self.Image_BG:SetWidgetVisibility(visVal) end
              if self.Image_Arrow and self.Image_Arrow.SetWidgetVisibility then self.Image_Arrow:SetWidgetVisibility(colVal) end
              local mc = self.SCMarkConfig
              if self.Text_Distance and self.Text_Distance.SetWidgetVisibility and mc and mc.CommonMarkConfig and mc.CommonMarkConfig.bDistance then
                self.Text_Distance:SetWidgetVisibility(visVal)
              end
            end)
          end
        end
        lootCache.uiHooked = true
      end)
    end
    if lootCache.smcPatchedMax ~= maxCm then
      local patched = false
      local function applySmc(smc)
        if type(smc) ~= "table" then return end
        local off = g_HackShooterVIP_ESPV3 and g_HackShooterVIP_ESPV3(0, 0, 35) or { X = 0, Y = 0, Z = 35 }
        for markId, iconPath in pairs(LOOT_MARK_IDS) do
          if markId ~= 101005 then
            smc[markId] = {
              UIPathName = LOOT_MARK_UI,
              MaxWidgetNum = 99,
              MaxShowDistance = maxCm,
              bBindOutScreen = false,
              bBindBlocked = true,
              bIsBindingActor = true,
              bScaleByDistance = false,
              bUseLuaWorldOffset = true,
              bNeedUpdateState = true,
              WorldPositionOffset = off,
              bNeedPreLoad = true,
              Priority = 2,
              CommonMarkConfig = { Icon = iconPath, bDistance = true }
            }
          end
        end
        smc[1010] = {
          UIPathName = "/Game/BluePrints/ControlInput/IngameUI/ShouleiGrenadePosition_UIBP.ShouleiGrenadePosition_UIBP_C",
          MaxWidgetNum = 99,
          MaxShowDistance = 6000,
          bBindOutScreen = true,
          bBindBlocked = true,
          bIsBindingActor = true,
          bNeedPreLoad = true,
          Priority = 3
        }
        smc[101005] = {
          UIPathName = LOOT_MARK_UI,
          MaxWidgetNum = 99,
          MaxShowDistance = 6000,
          bBindOutScreen = true,
          bBindBlocked = true,
          bIsBindingActor = true,
          bScaleByDistance = false,
          bUseLuaWorldOffset = true,
          bNeedUpdateState = true,
          WorldPositionOffset = g_HackShooterVIP_ESPV3 and g_HackShooterVIP_ESPV3(0, 0, 45) or { X = 0, Y = 0, Z = 45 },
          bNeedPreLoad = true,
          Priority = 4,
          CommonMarkConfig = { Icon = "/Game/Arts/UI/TableIcons/ItemIcon/Weapon/Icon_WEP_FireBomb.Icon_WEP_FireBomb", bDistance = true }
        }
        patched = true
      end
      pcall(function()
        local gpt = rawget(_G, "GamePlayTools")
        if not gpt then
          local okG, loadedG = pcall(require, "GameLua.Mod.BaseMod.Common.GamePlayTools")
          if okG and loadedG then gpt = loadedG; _G.GamePlayTools = loadedG end
        end
        if gpt and type(gpt.GetCurrentConfig) == "function" then
          if not gpt._victory_smc_hooked then
            gpt._victory_smc_hooked = true
            local origGetCfg = gpt.GetCurrentConfig
            gpt.GetCurrentConfig = function(Key)
              local res = origGetCfg(Key)
              if Key == "ScreenMarkConfig" and type(res) == "table" then
                pcall(applySmc, res)
              end
              return res
            end
          end
          applySmc(gpt.GetCurrentConfig("ScreenMarkConfig"))
        end
        local cgm = (package and package.loaded and package.loaded["GameLua.GameCore.Main.ClientGameMain"]) or rawget(_G, "CGM") or rawget(_G, "ConfigDataManager")
        if not cgm then
          local okC, loadedC = pcall(require, "GameLua.GameCore.Main.ClientGameMain")
          if okC and loadedC then cgm = loadedC end
        end
        if cgm and type(cgm.GetCurrentConfig) == "function" then
          if not cgm._victory_smc_hooked then
            cgm._victory_smc_hooked = true
            local origCgmCfg = cgm.GetCurrentConfig
            cgm.GetCurrentConfig = function(Key)
              local res = origCgmCfg(Key)
              if Key == "ScreenMarkConfig" and type(res) == "table" then
                pcall(applySmc, res)
              end
              return res
            end
          end
          applySmc(cgm.GetCurrentConfig("ScreenMarkConfig"))
        end
        if cgm and cgm.CurrentConfig and cgm.CurrentConfig.ScreenMarkConfig then applySmc(cgm.CurrentConfig.ScreenMarkConfig) end
        local okP, planCfg = pcall(require, "GameLua.Mod.PlanCH.Client.Config.ScreenMarkConfig")
        if okP then applySmc(planCfg) end
        if package and package.loaded then
          for k, v in pairs(package.loaded) do
            if type(k) == "string" and string.find(k, "ScreenMarkConfig", 1, true) and type(v) == "table" then
              applySmc(v)
            end
          end
        end
        local UIManager = (package and package.loaded and package.loaded["GameLua.Mod.BaseMod.Client.UIManager"]) or (import and import("UIManager"))
        local panel = UIManager and UIManager.UI_Config_InGame and UIManager.UI_Config_InGame.DefaultScreenMarkPanel
        if UIManager and UIManager.ShowUI and panel then
          local ui = UIManager.ShowUI(panel)
          if ui and ui.SelfHitTestInvisible then pcall(ui.SelfHitTestInvisible, ui) end
        end
        local t = getMarkTools()
        local smm = t and t.ScreenMarkManager
        if smm then
          if smm.InitMarkGroupData then
            pcall(smm.InitMarkGroupData, smm, 1010, true)
            pcall(smm.InitMarkGroupData, smm, 101005, true)
          end
          if smm.OnInitMarkGroupData then
            pcall(smm.OnInitMarkGroupData, smm, 1010)
            pcall(smm.OnInitMarkGroupData, smm, 101005)
          end
          for markId in pairs(LOOT_MARK_IDS) do
            if markId ~= 101005 then
              if smm.InitMarkGroupData then pcall(smm.InitMarkGroupData, smm, markId, true) end
              if smm.OnInitMarkGroupData then pcall(smm.OnInitMarkGroupData, smm, markId) end
              if type(smm.GetMarkGroupData) == "function" then
                local okG, gd = pcall(smm.GetMarkGroupData, smm, markId)
                if okG and gd then
                  pcall(function()
                    gd.bBindOutScreen = false
                    gd.MaxShowDistance = maxCm
                  end)
                end
              end
            end
          end
        end
      end)
      if patched then lootCache.smcPatchedMax = maxCm end
    end
  end

  local grenCache = { items = {}, scanAt = -999, pool = {}, iconPool = {}, banner = nil, handBanner = nil, seenAt = setmetatable({}, { __mode = "k" }), handCookStart = nil, handCookWpn = nil, clsCache = {}, nativeMarks = {} }

  local function resolveCls(cache, path, shortName)
    local key = path or shortName
    if cache[key] ~= nil then return cache[key] or nil end
    local cls = nil
    if shortName then pcall(function() cls = import(shortName) end) end
    if not cls and path then pcall(function() cls = import(path) end) end
    if not cls and path then
      pcall(function()
        if UE4 and UE4.UClass and type(UE4.UClass.Load) == "function" then
          cls = UE4.UClass.Load(path)
        end
      end)
    end
    cache[key] = cls or false
    return cls
  end

  local function iterList(srcList, fn)
    if not srcList then return end
    if type(srcList) == "table" then
      for _, v in pairs(srcList) do fn(v) end
    else
      pcall(function()
        local n = srcList.Num and srcList:Num() or 0
        for i = 0, n - 1 do
          fn(srcList:Get(i))
        end
      end)
    end
  end

  local function isLootActorAlive(actor)
    if not g_HackShooterVIP_ESPValid(actor) then return false end
    local hidden = false
    pcall(function()
      if type(actor.IsPendingKill) == "function" and actor:IsPendingKill() == true then hidden = true end
      if not hidden and type(actor.IsActorBeingDestroyed) == "function" and actor:IsActorBeingDestroyed() == true then hidden = true end
      if not hidden and (actor.bHidden == true or actor.bHiddenInGame == true or actor.bHasBeenPickedUp == true) then hidden = true end
      if not hidden and (actor.bCanBePicked == false or actor.bCanBePickUp == false) then hidden = true end
      if not hidden and type(actor.GetHasBeenPickedUp) == "function" and actor:GetHasBeenPickedUp() == true then hidden = true end
      if not hidden and type(actor.IsPickupVisible) == "function" and actor:IsPickupVisible() == false then hidden = true end
      if not hidden and type(actor.CanBePickedUp) == "function" and actor:CanBePickedUp() == false then hidden = true end
      if not hidden and type(actor.IsHidden) == "function" and actor:IsHidden() == true then hidden = true end
      if not hidden and actor.RootComponent and (actor.RootComponent.bVisible == false or actor.RootComponent.bHiddenInGame == true) then hidden = true end
      if not hidden and type(actor.GetOwner) == "function" and actor:GetOwner() ~= nil then hidden = true end
      if not hidden and type(actor.GetAttachParentActor) == "function" and actor:GetAttachParentActor() ~= nil then hidden = true end
      if not hidden then
        local cnt = tonumber(actor.Count or actor.ItemCount or actor.Num)
        if cnt and cnt <= 0 then hidden = true end
      end
    end)
    return not hidden
  end

  local function readLootEntryDef(entry)
    if not entry then return nil end
    local def = nil
    pcall(function()
      if entry.bHasBeenPickedUp == true or entry.bCanBePicked == false or entry.bCanBePickUp == false then return end
      local rawCount = tonumber(entry.Count or entry.ItemCount or entry.Num)
      if rawCount and rawCount <= 0 then return end
      local function readId(v)
        if v == nil then return nil end
        local k = type(v)
        if k == "number" or k == "string" then return tonumber(v) end
        if k ~= "table" and k ~= "userdata" then return nil end
        local val = nil
        pcall(function() val = v.TypeSpecificID or v.ID or v.ItemTypeID or v.ItemID end)
        return tonumber(val)
      end
      local id = readId(entry.ID) or readId(entry.DefineID) or readId(entry.ItemDefineID)
        or readId(entry.PickUpData) or readId(entry.PickUpItemData) or readId(entry.MainItemData) or readId(entry.TriggerMainItemData)
        or tonumber(entry.TypeSpecificID or entry.ItemTypeID or entry.ItemID or entry.WeaponID)
      if not id and type(entry.GetItemDefineID) == "function" then
        id = readId(entry:GetItemDefineID())
      end
      if not id and type(entry.GetItemID) == "function" then
        id = tonumber(entry:GetItemID())
      end
      if id and id > 10000000 then id = math.floor(id / 100) end
      if id then
        def = LOOT_DEFS[id]
        if not def then
          local cdt = rawget(_G, "CDataTable") or CDataTable
          local row = cdt and type(cdt.GetTableData) == "function" and cdt.GetTableData("Item", id) or nil
          if row then
            local nm = tostring(row.ItemName or row.ItemShortName or ("ID:" .. tostring(id)))
            local ic = (row.ItemSmallIcon and row.ItemSmallIcon ~= "" and row.ItemSmallIcon)
              or (row.ItemIcon and row.ItemIcon ~= "" and row.ItemIcon) or nil
            def = { label = nm, tier = 3, icon = ic }
            LOOT_DEFS[id] = def
          end
        end
      end
    end)
    return def
  end

  local function resolveLootDef(actor)
    if not g_HackShooterVIP_ESPValid(actor) then return nil end
    local found = readLootEntryDef(actor)
    if not found then
      pcall(function()
        local list = (type(actor.GetPickUpDataList) == "function" and actor:GetPickUpDataList())
          or actor.PickUpDataList
          or (actor.PickUpDataComponent and actor.PickUpDataComponent.PickUpDataList)
        if list then
          local best, bestTier = nil, 99
          iterList(list, function(entry)
            local cand = readLootEntryDef(entry)
            if cand and (cand.tier or 9) < bestTier then
              best, bestTier = cand, (cand.tier or 9)
            end
          end)
          if best then found = best end
        end
      end)
    end
    if found then return found end
    local nStr = ""
    pcall(function()
      if actor.GetName then nStr = tostring(actor:GetName()) end
      if actor.GetClass then
        local cls = actor:GetClass()
        if cls and cls.GetName then nStr = nStr .. " " .. tostring(cls:GetName()) end
      end
      if actor.StaticMeshComponent and actor.StaticMeshComponent.StaticMesh then
        nStr = nStr .. " " .. tostring(actor.StaticMeshComponent.StaticMesh:GetName())
      end
      if actor.RootComponent and type(actor.RootComponent.GetChildrenComponents) == "function" then
        local ch = actor.RootComponent:GetChildrenComponents(true)
        local n = (ch and ch.Num and ch:Num()) or 0
        for i = 0, math.min(n - 1, 8) do
          local c = ch:Get(i)
          if c and c.GetName then nStr = nStr .. " " .. tostring(c:GetName()) end
        end
      end
    end)
    local low = string.lower(nStr)
    for _, pair in ipairs(LOOT_NAMEMAP) do
      if string.find(low, pair[1], 1, true) then
        return LOOT_DEFS[pair[2]]
      end
    end
    return nil
  end

  local function clearPoolOnCanvasChange(cache, canvas)
    if cache.canvas and cache.canvas ~= canvas then
      for k, w in pairs(cache.pool or {}) do
        pcall(function() if w and w.Widget and g_HackShooterVIP_ESPValid(w.Widget) then w.Widget:RemoveFromParent() end end)
        cache.pool[k] = nil
      end
      for k, iw in pairs(cache.iconPool or {}) do
        pcall(function() if iw and iw.Widget and g_HackShooterVIP_ESPValid(iw.Widget) then iw.Widget:RemoveFromParent() end end)
        cache.iconPool[k] = nil
      end
    end
    cache.canvas = canvas
  end

  local function collectActorsByClass(pc, myLoc, maxCm, cls, onActor)
    if not cls then return end
    local seen = {}
    local function push(a)
      if a and not seen[a] then
        seen[a] = true
        onActor(a)
      end
    end
    local game = rawget(_G, "Game") or Game or CGame
    if game and type(game.GetActorsInSphere) == "function" then
      local okL, actors = pcall(game.GetActorsInSphere, game, myLoc, maxCm, cls)
      if okL and actors then iterList(actors, push) end
    end
    local ue = rawget(_G, "UE4") or UE4
    local gps = (ue and ue.GameplayStatics) or rawget(_G, "GameplayStatics")
    if not gps then pcall(function() gps = import("GameplayStatics") end) end
    if gps and type(gps.GetAllActorsOfClass) == "function" then
      local ctx = (slua and type(slua.getWorld) == "function" and slua.getWorld()) or pc or game
      local okA, r1, r2 = pcall(gps.GetAllActorsOfClass, ctx, cls)
      local arr = okA and (r2 or r1) or nil
      if not arr and pc and ctx ~= pc then
        okA, r1, r2 = pcall(gps.GetAllActorsOfClass, pc, cls)
        arr = okA and (r2 or r1) or nil
      end
      if arr then iterList(arr, push) end
    end
  end

  function ESPShared.UpdateLootESP(pc, myLoc, canvas, now, opt)
    if not (opt and opt.ItemESP == true and pc and myLoc and g_HackShooterVIP_ESPValid(canvas)) then
      clearAllNativeLootMarks()
      for _, w in pairs(lootCache.pool) do g_HackShooterVIP_ESPSetWidgetShown(w, false) end
      for _, iw in pairs(lootCache.iconPool) do g_HackShooterVIP_ESPSetWidgetShown(iw, false) end
      return
    end
    clearPoolOnCanvasChange(lootCache, canvas)

    local maxM = math.max(10, math.min(100, tonumber(opt.ItemDist) or 80))
    local maxCm = maxM * 100.0
    local tools = getMarkTools()
    local canNative = tools and type(tools.ClientAddMapMark) == "function"
    if canNative then ensureNativeLootMarkSetup(maxCm) end

    if now - lootCache.scanAt >= 0.35 or now < lootCache.scanAt then
      lootCache.scanAt = now
      local list = {}
      local seenKeys = {}
      local zero = g_HackShooterVIP_ESPV3 and g_HackShooterVIP_ESPV3(0, 0, 0) or { X = 0, Y = 0, Z = 0 }
      local classes = {
        { "/Script/ShadowTrackerExtra.PickUpWrapperActor", "PickUpWrapperActor" },
        { "/Script/ShadowTrackerExtra.MultiPickUpWrapperActor", "MultiPickUpWrapperActor" },
        { "/Script/ShadowTrackerExtra.PickUpListWrapperActor", "PickUpListWrapperActor" },
        { "/Script/ShadowTrackerExtra.PickUpBaseActor", "PickUpBaseActor" },
      }
      local seenActors = {}
      local function handleLootActor(a)
        if not a or seenActors[a] then return end
        seenActors[a] = true
        if not isLootActorAlive(a) then return end
        local loc = nil
        pcall(function()
          loc = (a.K2_GetActorLocation and a:K2_GetActorLocation()) or (a.RootComponent and a.RootComponent:K2_GetComponentLocation())
        end)
        if not loc or not ESPShared.VectorValues(loc) then return end
        local dx, dy, dz = loc.X - myLoc.X, loc.Y - myLoc.Y, loc.Z - myLoc.Z
        local distM = math.sqrt(dx * dx + dy * dy + dz * dz) / 100.0
        if distM > maxM then return end
        local def = resolveLootDef(a)
        if def then
          local aKey = tostring(a)
          list[#list + 1] = { actor = a, key = aKey, loc = loc, def = def, label = def.label, tier = def.tier, dist = distM, hasNative = false }
        end
      end
      for _, ci in ipairs(classes) do
        local cls = resolveCls(lootCache.clsCache, ci[1], ci[2])
        if cls then
          collectActorsByClass(pc, myLoc, maxCm, cls, handleLootActor)
        end
      end
      table.sort(list, function(a, b) return a.dist < b.dist end)
      while #list > 40 do list[#list] = nil end
      lootCache.items = list

      if canNative then
        for _, it in ipairs(list) do
          if it.def.markId then
            local mId = lootCache.nativeMarks[it.key]
            if not mId then
              local okM, val = pcall(tools.ClientAddMapMark, it.def.markId, zero, 0, "", 4, it.actor)
              if not okM or not val or val == 0 then
                okM, val = pcall(tools.ClientAddMapMark, it.def.markId, it.loc, 0, "", 4, nil)
              end
              if okM and val and val ~= 0 then
                mId = val
                lootCache.nativeMarks[it.key] = mId
              end
            end
            if mId then
              seenKeys[it.key] = true
              it.hasNative = true
            end
          end
        end
        for k, mId in pairs(lootCache.nativeMarks) do
          if not seenKeys[k] then
            hideNativeLootMark(mId)
            lootCache.nativeMarks[k] = nil
          end
        end
      end
    end

    local sx, sy, ox, oy = ESPShared.CanvasTransform(g_HackShooterVIP_ShotESP)
    local minX, minY, maxX, maxY = ESPShared.CanvasBounds(pc, g_HackShooterVIP_ShotESP)
    local used = 0
    for _, it in ipairs(lootCache.items) do
      local alive = isLootActorAlive(it.actor)
      if alive then
        local dx, dy, dz = it.loc.X - myLoc.X, it.loc.Y - myLoc.Y, it.loc.Z - myLoc.Z
        local curDist = math.sqrt(dx * dx + dy * dy + dz * dz) / 100.0
        if curDist <= maxM then
          it.dist = curDist
          if not it.hasNative then
            local raw = ESPShared.ProjectRaw(pc, it.loc)
            if raw then
              local px, py = raw.X * sx + ox, raw.Y * sy + oy
              if px > minX + 4 and px < maxX - 4 and py > minY + 4 and py < maxY - 4 then
                used = used + 1
                local tex = loadLootTex(it.def)
                local iconPath = it.def and it.def.icon or nil
                local iw = lootCache.iconPool[used]
                if tex or iconPath then
                  if not iw or not g_HackShooterVIP_ESPValid(iw.Widget) then
                    iw = ESPShared.NewImageData(canvas)
                    lootCache.iconPool[used] = iw
                  end
                  if iw then
                    local isWide = (it.def and it.def.slot ~= nil and it.def.slot ~= 18 and it.def.slot ~= 19 and it.def.slot ~= 20)
                    local dw = isWide and 44.0 or 32.0
                    local dh = isWide and 22.0 or 32.0
                    ESPShared.PlaceImagePath(iw, tex, iconPath, px - dw * 0.5, py - dh - 3.0, dw, dh, TIER_COLS[it.tier] or ESP_WHITE, "LOOT_" .. tostring(it.tier))
                  end
                elseif iw then
                  g_HackShooterVIP_ESPSetWidgetShown(iw, false)
                end
                local w = lootCache.pool[used] or g_HackShooterVIP_ESPNewTextData(canvas)
                lootCache.pool[used] = w
                if w then
                  g_HackShooterVIP_ESPPlaceText(w, string.format("%s %dM", it.label or "ITEM", math.floor(it.dist + 0.5)), px, py + 4.0, 0.0, 10, 0.5)
                  local col = TIER_COLS[it.tier] or TIER_COLS[3]
                  if w.LastTier ~= it.tier then
                    w.LastTier = it.tier
                    pcall(function() if w.Widget then w.Widget:SetColorAndOpacity(col) end end)
                  end
                end
              end
            end
          end
        else
          alive = false
        end
      end
      if not alive and lootCache.nativeMarks[it.key] then
        hideNativeLootMark(lootCache.nativeMarks[it.key])
        lootCache.nativeMarks[it.key] = nil
      end
    end
    for k, w in pairs(lootCache.pool) do
      if k > used then g_HackShooterVIP_ESPSetWidgetShown(w, false) end
    end
    for k, iw in pairs(lootCache.iconPool) do
      if k > used then g_HackShooterVIP_ESPSetWidgetShown(iw, false) end
    end
  end

  local function isThreatFinished(actor, kind)
    if not g_HackShooterVIP_ESPValid(actor) then return true end
    local fin = false
    pcall(function()
      if actor._sx_detonated or actor._sx_fire_ended then fin = true end
      if not fin and type(actor.IsPendingKill) == "function" and actor:IsPendingKill() == true then fin = true end
      if not fin and type(actor.IsActorBeingDestroyed) == "function" and actor:IsActorBeingDestroyed() == true then fin = true end
      if not fin and type(actor.GetCurStateType) == "function" then
        local st = actor:GetCurStateType()
        local tag = st and st.TagName and tostring(st.TagName) or nil
        if tag then
          if kind == "LUA" then
            if tag == "PostEffect" or tag == "Destroyed" then fin = true end
          else
            if tag == "InEffect" or tag == "PostEffect" or tag == "Destroyed" then fin = true end
          end
        end
      end
    end)
    return fin
  end

  function ESPShared.UpdateGrenadeAlert(pc, myLoc, canvas, now, opt)
    if not (opt and opt.GrenadeAlert == true and pc and myLoc and g_HackShooterVIP_ESPValid(canvas)) then
      for k, mId in pairs(grenCache.nativeMarks) do hideNativeLootMark(mId); grenCache.nativeMarks[k] = nil end
      pcall(function()
        local t = getMarkTools()
        local mgr = t and t.GetMarkDispatchManager and t.GetMarkDispatchManager()
        if mgr and type(mgr.ClearMarkDataByTypeID) == "function" then
          pcall(mgr.ClearMarkDataByTypeID, mgr, 1010, 0, nil)
          pcall(mgr.ClearMarkDataByTypeID, mgr, 101005, 0, nil)
        end
      end)
      for _, w in pairs(grenCache.pool) do g_HackShooterVIP_ESPSetWidgetShown(w, false) end
      for _, iw in pairs(grenCache.iconPool) do g_HackShooterVIP_ESPSetWidgetShown(iw, false) end
      g_HackShooterVIP_ESPSetWidgetShown(grenCache.banner, false)
      g_HackShooterVIP_ESPSetWidgetShown(grenCache.handIcon, false)
      g_HackShooterVIP_ESPSetWidgetShown(grenCache.handBanner, false)
      grenCache.handCookStart = nil
      return
    end
    clearPoolOnCanvasChange(grenCache, canvas)

    local maxM = 60.0
    local maxCm = 6000.0
    local gTools = getMarkTools()
    local gCanNative = gTools and type(gTools.ClientAddMapMark) == "function"
    if gCanNative then ensureNativeLootMarkSetup(math.max(6000, lootCache.smcPatchedMax or 6000)) end
    if now - grenCache.scanAt >= 0.25 or now < grenCache.scanAt then
      grenCache.scanAt = now
      local list = {}
      local seenGNative = {}
      local gClasses = {
        { "/Game/Arts_PlayerBluePrints/Weapon/Projectile/FragGrenade/BP_Projectile_FragGrenade.BP_Projectile_FragGrenade_C", "BP_Projectile_FragGrenade_C", "BOM" },
        { "/Game/Arts_PlayerBluePrints/Weapon/Projectile/BurnGrenade/BP_Projectile_BurnGrenade.BP_Projectile_BurnGrenade_C", "BP_Projectile_BurnGrenade_C", "LUA" },
        { "/Game/Arts_PlayerBluePrints/Weapon/Grenade/BurningSpreading.BurningSpreading_C", "BurningSpreading_C", "LUA" },
        { "/Game/Arts_PlayerBluePrints/Weapon/Projectile/BP_Projectile_Base.BP_Projectile_Base_C", "BP_Projectile_Base_C", nil },
        { "STBuffApplifierSpreading", "STBuffApplifierSpreading", "LUA" },
      }
      local seenActors = {}
      local function handleGrenActor(a, kindHint)
        if not g_HackShooterVIP_ESPValid(a) or seenActors[a] then return end
        seenActors[a] = true
        local nStr = ""
        pcall(function() if a.GetName then nStr = string.lower(tostring(a:GetName())) end end)
        if string.find(nStr, "smoke", 1, true) or string.find(nStr, "stun", 1, true)
          or string.find(nStr, "flash", 1, true) or string.find(nStr, "apple", 1, true)
          or string.find(nStr, "snow", 1, true) or string.find(nStr, "arrow", 1, true)
          or string.find(nStr, "bolt", 1, true) or string.find(nStr, "healsmoke", 1, true) then
          return
        end
        local kind = kindHint
        if not kind then
          if string.find(nStr, "burn", 1, true) or string.find(nStr, "molotov", 1, true)
            or string.find(nStr, "fire", 1, true) or string.find(nStr, "spreading", 1, true)
            or string.find(nStr, "flame", 1, true) or string.find(nStr, "ranshaodan", 1, true) then
            kind = "LUA"
          elseif string.find(nStr, "frag", 1, true) or string.find(nStr, "shoulei", 1, true)
            or string.find(nStr, "grenade", 1, true) then
            kind = "BOM"
          else
            return
          end
        end
        if isThreatFinished(a, kind) then return end
        local loc = nil
        pcall(function()
          loc = (a.K2_GetActorLocation and a:K2_GetActorLocation()) or (a.RootComponent and a.RootComponent:K2_GetComponentLocation())
        end)
        if not loc or not ESPShared.VectorValues(loc) then return end
        local dx, dy, dz = loc.X - myLoc.X, loc.Y - myLoc.Y, loc.Z - myLoc.Z
        local distM = math.sqrt(dx * dx + dy * dy + dz * dz) / 100.0
        if distM <= maxM then
          local gKey = tostring(a)
          local hasNative = false
          if gCanNative then
            local mId = grenCache.nativeMarks[gKey]
            if not mId then
              local markCode = (kind == "LUA") and 101005 or 1010
              local okM, val = pcall(gTools.ClientAddMapMark, markCode, loc, 0, nil, 4, a)
              if (not okM or not val or val == 0) and markCode == 101005 then
                okM, val = pcall(gTools.ClientAddMapMark, 1010, loc, 0, nil, 4, a)
              end
              if not okM or not val or val == 0 then
                okM, val = pcall(gTools.ClientAddMapMark, markCode, loc, 0, nil, 4, nil)
              end
              if okM and val and val ~= 0 then
                mId = val
                grenCache.nativeMarks[gKey] = mId
              end
            end
            if mId then
              seenGNative[gKey] = true
              hasNative = true
            end
          end
          list[#list + 1] = { actor = a, key = gKey, loc = loc, kind = kind, dist = distM, hasNative = hasNative }
        end
      end
      for _, ci in ipairs(gClasses) do
        local cls = resolveCls(grenCache.clsCache, ci[1], ci[2])
        if cls then
          collectActorsByClass(pc, myLoc, maxCm, cls, function(a) handleGrenActor(a, ci[3]) end)
        end
      end
      if gCanNative then
        for k, mId in pairs(grenCache.nativeMarks) do
          if not seenGNative[k] then hideNativeLootMark(mId); grenCache.nativeMarks[k] = nil end
        end
      end
      grenCache.items = list
    end

    local sx, sy, ox, oy = ESPShared.CanvasTransform(g_HackShooterVIP_ShotESP)
    local minX, minY, maxX, maxY = ESPShared.CanvasBounds(pc, g_HackShooterVIP_ShotESP)
    local used = 0
    for _, it in ipairs(grenCache.items) do
      if isThreatFinished(it.actor, it.kind) then
        if grenCache.nativeMarks[it.key] then
          hideNativeLootMark(grenCache.nativeMarks[it.key])
          grenCache.nativeMarks[it.key] = nil
        end
      elseif not it.hasNative then
        pcall(function()
          local nl = (it.actor.K2_GetActorLocation and it.actor:K2_GetActorLocation()) or (it.actor.RootComponent and it.actor.RootComponent:K2_GetComponentLocation())
          if nl and ESPShared.VectorValues(nl) then
            it.loc = nl
            local dx, dy, dz = nl.X - myLoc.X, nl.Y - myLoc.Y, nl.Z - myLoc.Z
            it.dist = math.sqrt(dx * dx + dy * dy + dz * dz) / 100.0
          end
        end)
        local raw = ESPShared.ProjectRaw(pc, it.loc)
        if raw then
          local px, py = raw.X * sx + ox, raw.Y * sy + oy
          if px > minX + 12 and px < maxX - 12 and py > minY + 12 and py < maxY - 12 then
            used = used + 1
            local col = (it.kind == "LUA") and MOL_ORANGE or BOM_RED
            local gDef = LOOT_DEFS[it.kind == "LUA" and 602003 or 602004]
            local gtex = loadLootTex(gDef)
            local gPath = gDef and gDef.icon or nil
            local iw = grenCache.iconPool[used]
            if gtex or gPath then
              iw = iw or ESPShared.NewImageData(canvas)
              grenCache.iconPool[used] = iw
              if iw then
                ESPShared.PlaceImagePath(iw, gtex, gPath, px - 18.0, py - 38.0, 36.0, 36.0, col, "GREN_" .. it.kind)
              end
            elseif iw then
              g_HackShooterVIP_ESPSetWidgetShown(iw, false)
            end
            local w = grenCache.pool[used] or g_HackShooterVIP_ESPNewTextData(canvas)
            grenCache.pool[used] = w
            if w then
              local lbl = (it.kind == "LUA") and string.format("[LUA] %dM", math.floor(it.dist + 0.5)) or string.format("[BOM] %dM", math.floor(it.dist + 0.5))
              g_HackShooterVIP_ESPPlaceText(w, lbl, px, py + 4.0, 0.0, 11, 0.5)
              if w.LastKind ~= it.kind then
                w.LastKind = it.kind
                pcall(function() if w.Widget then w.Widget:SetColorAndOpacity(col) end end)
              end
            end
          end
        end
      end
    end
    for k, w in pairs(grenCache.pool) do
      if k > used then g_HackShooterVIP_ESPSetWidgetShown(w, false) end
    end
    for k, iw in pairs(grenCache.iconPool) do
      if k > used then g_HackShooterVIP_ESPSetWidgetShown(iw, false) end
    end
  end

  local vehCache = { items = {}, scanAt = -999, pool = {}, iconPool = {}, clsCache = {} }
  local VEH_COL = g_HackShooterVIP_ESPColor(0.35, 0.90, 1.0, 1.0)
  local VEH_MAP = {
    VST_UAZ_0 = "UAZ", VST_UAZ_1 = "UAZ", VST_UAZ_2 = "UAZ", VST_UAZ_3 = "UAZ", VST_UAZ_PS = "UAZ", VST_HeavyUAZ = "Heavy UAZ",
    VST_Dacia = "Dacia", VST_HeavyDacia = "Heavy Dacia",
    VST_CoupeRB = "Coupe RB", VST_Mirado = "Mirado", VST_Mirado_1 = "Mirado", VST_GoldMirado = "Gold Mirado",
    VST_Buggy_0 = "Buggy", VST_HeavyBuggy = "Heavy Buggy",
    VST_BigFoot = "Monster Truck", VST_CustomVehicle1 = "Roadster",
    VST_Motorbike = "Motorbike", VST_Motorbike_SideCart = "Trike", VST_ATGMotorCycle = "ATV",
    VST_Scooter = "Scooter", VST_SnowBike = "Snowbike", VST_SnowMobile = "Snowmobile",
    VST_TukTukTuk = "Tukshai", VST_Bike = "Bicycle", VST_ATV = "Quad", VST_UTV = "UTV",
    VST_PickUp = "Pickup", VST_PickUp_1 = "Pickup", VST_HeavyPickup = "Heavy Pickup", VST_Rony = "Rony",
    VST_MiniBus = "Van", VST_LadaNiva = "Zima", VST_Blanc = "Blanc", VST_PoliceCar = "Police Car",
    VST_Amphibious = "BRDM", VST_PG117 = "Boat", VST_Aquarail = "Aquarail",
    VST_Motorglider = "Glider", VST_UH60 = "Helicopter", VST_HeavyUH60 = "Helicopter",
    VST_LightTank = "Tank", VST_MediumTank = "Tank", VST_HeavyTank = "Heavy Tank",
    VST_Lamborghini = "Sports Car", VST_Lamborghini_1 = "Sports Car", VST_ModelY = "EV Car", VST_CustomVehicle2 = "Sports Car",
  }
  local vehShapeCache = nil
  local function resolveVehicleInfo(a)
    if not vehShapeCache then
      vehShapeCache = {}
      pcall(function()
        local en = import("ESTExtraVehicleShapeType")
        if en then
          for k, v in pairs(VEH_MAP) do
            local val = en[k]
            if val ~= nil then vehShapeCache[val] = v end
          end
        end
      end)
    end
    local label = nil
    pcall(function()
      local shape = a.VehicleShapeType
      if shape == nil and type(a.GetVehicleShapeType) == "function" then shape = a:GetVehicleShapeType() end
      if shape ~= nil then label = vehShapeCache[shape] or VEH_MAP[tostring(shape)] end
    end)
    if not label then
      local raw = ""
      pcall(function() if a.GetName then raw = string.lower(tostring(a:GetName())) end end)
      if string.find(raw, "uaz", 1, true) then label = "UAZ"
      elseif string.find(raw, "dacia", 1, true) then label = "Dacia"
      elseif string.find(raw, "coupe", 1, true) then label = "Coupe RB"
      elseif string.find(raw, "mirado", 1, true) then label = "Mirado"
      elseif string.find(raw, "buggy", 1, true) then label = "Buggy"
      elseif string.find(raw, "bigfoot", 1, true) or string.find(raw, "monster", 1, true) then label = "Monster Truck"
      elseif string.find(raw, "motor", 1, true) or string.find(raw, "bike", 1, true) then label = "Motorbike"
      elseif string.find(raw, "pickup", 1, true) then label = "Pickup"
      elseif string.find(raw, "brdm", 1, true) or string.find(raw, "amphib", 1, true) then label = "BRDM"
      elseif string.find(raw, "boat", 1, true) or string.find(raw, "pg117", 1, true) then label = "Boat"
      elseif string.find(raw, "glider", 1, true) then label = "Glider"
      elseif string.find(raw, "uh60", 1, true) or string.find(raw, "heli", 1, true) then label = "Helicopter"
      elseif string.find(raw, "tank", 1, true) then label = "Tank"
      elseif string.find(raw, "zima", 1, true) or string.find(raw, "lada", 1, true) then label = "Zima"
      elseif string.find(raw, "rony", 1, true) then label = "Rony"
      elseif string.find(raw, "blanc", 1, true) then label = "Blanc"
      elseif string.find(raw, "scooter", 1, true) then label = "Scooter"
      else label = "Vehicle"
      end
    end
    local vLow = string.lower(label)
    local vIconKey = "veh_car"
    if string.find(vLow, "uaz", 1, true) or string.find(vLow, "pickup", 1, true) or string.find(vLow, "brdm", 1, true) or string.find(vLow, "monster", 1, true) or string.find(vLow, "van", 1, true) or string.find(vLow, "tank", 1, true) or string.find(vLow, "zima", 1, true) or string.find(vLow, "rony", 1, true) then
      vIconKey = "veh_uaz"
    elseif string.find(vLow, "motor", 1, true) or string.find(vLow, "trike", 1, true) or string.find(vLow, "scooter", 1, true) or string.find(vLow, "bike", 1, true) or string.find(vLow, "atv", 1, true) then
      vIconKey = "veh_moto"
    elseif string.find(vLow, "buggy", 1, true) or string.find(vLow, "quad", 1, true) or string.find(vLow, "utv", 1, true) then
      vIconKey = "veh_buggy"
    elseif string.find(vLow, "boat", 1, true) or string.find(vLow, "aqua", 1, true) then
      vIconKey = "veh_boat"
    elseif string.find(vLow, "heli", 1, true) or string.find(vLow, "glider", 1, true) or string.find(vLow, "air", 1, true) or string.find(vLow, "jet", 1, true) then
      vIconKey = "veh_heli"
    end
    return label, vIconKey
  end

  function ESPShared.UpdateVehicleESP(pc, myLoc, canvas, now, opt)
    if not (opt and opt.VehicleESP == true and pc and myLoc and g_HackShooterVIP_ESPValid(canvas)) then
      for _, w in pairs(vehCache.pool) do g_HackShooterVIP_ESPSetWidgetShown(w, false) end
      for _, iw in pairs(vehCache.iconPool) do g_HackShooterVIP_ESPSetWidgetShown(iw, false) end
      g_HackShooterVIP_ESPSetWidgetShown(vehCache.nearestBanner, false)
      return
    end
    local maxM = 600.0
    local maxCm = 60000.0
    if now - vehCache.scanAt >= 0.45 or now < vehCache.scanAt then
      vehCache.scanAt = now
      local list = {}
      local cls = resolveCls(vehCache.clsCache, "/Script/ShadowTrackerExtra.STExtraVehicleBase", "STExtraVehicleBase")
      if cls then
        collectActorsByClass(pc, myLoc, maxCm, cls, function(a)
          if not g_HackShooterVIP_ESPValid(a) then return end
          local alive = true
          pcall(function()
            if a.VehicleCommon and a.VehicleCommon.HP ~= nil and tonumber(a.VehicleCommon.HP) <= 0 then
              alive = false
            end
          end)
          if not alive then return end
          local loc = nil
          pcall(function()
            loc = (a.K2_GetActorLocation and a:K2_GetActorLocation()) or (a.RootComponent and a.RootComponent:K2_GetComponentLocation())
          end)
          if not loc or not ESPShared.VectorValues(loc) then return end
          local dx, dy, dz = loc.X - myLoc.X, loc.Y - myLoc.Y, loc.Z - myLoc.Z
          local distM = math.sqrt(dx * dx + dy * dy + dz * dz) / 100.0
          if distM <= maxM and distM >= 2.0 then
            local moving = false
            pcall(function()
              if type(a.GetVelocity) == "function" then
                local vel = a:GetVelocity()
                if vel and (vel.X * vel.X + vel.Y * vel.Y) > 2500 then moving = true end
              end
            end)
            local vLbl, vIconKey = resolveVehicleInfo(a)
            local gameIconPath = nil
            pcall(function()
              local vc = a.VehicleCommon
              local p = vc and (vc.VehicleIconPath or vc.IconPath)
              if type(p) == "string" and p ~= "" then gameIconPath = p end
              if not gameIconPath and CDataTable and CDataTable.GetTableData then
                local vid = tonumber(a.VehicleID or (vc and vc.VehicleID)) or 0
                if vid > 0 then
                  local row = CDataTable.GetTableData("VehicleBPTable", vid)
                  local ip = row and (row.IconPath or row.BigIconPath or row.VehicleIcon)
                  if type(ip) == "string" and ip ~= "" then gameIconPath = ip end
                end
              end
            end)
            list[#list + 1] = { loc = loc, label = vLbl, iconKey = vIconKey, gameIcon = gameIconPath, dist = distM, moving = moving }
          end
        end)
      end
      table.sort(list, function(a, b) return a.dist < b.dist end)
      while #list > 24 do list[#list] = nil end
      vehCache.items = list
    end

    local sx, sy, ox, oy = ESPShared.CanvasTransform(g_HackShooterVIP_ShotESP)
    local minX, minY, maxX, maxY = ESPShared.CanvasBounds(pc, g_HackShooterVIP_ShotESP)
    local used = 0
    local nearest = vehCache.items[1]
    if nearest then
      vehCache.nearestBanner = vehCache.nearestBanner or g_HackShooterVIP_ESPNewTextData(canvas)
      if vehCache.nearestBanner then
        local nTag = nearest.moving and " [DANG CHAY]" or ""
        g_HackShooterVIP_ESPPlaceText(vehCache.nearestBanner, string.format("XE GAN NHAT: %s %dM%s", nearest.label, math.floor(nearest.dist + 0.5), nTag), (minX + maxX) * 0.5, minY + (maxY - minY) * 0.085, 0.5, 10, 0.5)
        pcall(function() if vehCache.nearestBanner.Widget then vehCache.nearestBanner.Widget:SetColorAndOpacity(nearest.moving and BOM_RED or VEH_COL) end end)
      end
    else
      g_HackShooterVIP_ESPSetWidgetShown(vehCache.nearestBanner, false)
    end
    for idx, it in ipairs(vehCache.items) do
      local raw = ESPShared.ProjectRaw(pc, it.loc)
      if raw then
        local px, py = raw.X * sx + ox, raw.Y * sy + oy
        if px > minX + 16 and px < maxX - 16 and py > minY + 12 and py < maxY - 12 then
          used = used + 1
          local U = rawget(_G, "xerr0rUI")
          local vtex = (type(U) == "table" and type(U.LoadAsset) == "function") and U.LoadAsset(it.iconKey or "veh_car") or nil
          local col = it.moving and BOM_RED or (idx == 1 and TIER_COLS[1] or VEH_COL)
          local cKey = it.moving and "VEH_MOV" or (idx == 1 and "VEH_NEAR" or "VEH_CYAN")
          local iw = vehCache.iconPool[used]
          if vtex and g_HackShooterVIP_ESPValid(vtex) then
            iw = iw or ESPShared.NewImageData(canvas)
            vehCache.iconPool[used] = iw
            if iw then
              ESPShared.PlaceImage(iw, vtex, px - 18.0, py - 19.0, 36.0, 18.0, col, cKey)
            end
          elseif iw then
            g_HackShooterVIP_ESPSetWidgetShown(iw, false)
          end
          local w = vehCache.pool[used] or g_HackShooterVIP_ESPNewTextData(canvas)
          vehCache.pool[used] = w
          if w then
            local mTag = it.moving and " [CHAY]" or ""
            g_HackShooterVIP_ESPPlaceText(w, string.format("%s %dM%s", it.label, math.floor(it.dist + 0.5), mTag), px, py + 3.0, 0.0, 9, 0.5)
            if w.LastVehKey ~= cKey then
              w.LastVehKey = cKey
              pcall(function() if w.Widget then w.Widget:SetColorAndOpacity(col) end end)
            end
          end
        end
      end
    end
    for k, w in pairs(vehCache.pool) do
      if k > used then g_HackShooterVIP_ESPSetWidgetShown(w, false) end
    end
    for k, iw in pairs(vehCache.iconPool) do
      if k > used then g_HackShooterVIP_ESPSetWidgetShown(iw, false) end
    end
  end

  local boxCache = { items = {}, scanAt = -999, pool = {}, clsCache = {} }
  local BOX_GOLD = g_HackShooterVIP_ESPColor(1.0, 0.85, 0.25, 1.0)
  local BOX_EXTRA = {
    [502002] = { label = "NON 2", tier = 2 }, [502004] = { label = "NON 2", tier = 2 },
    [503002] = { label = "GIAP 2", tier = 2 }, [501002] = { label = "BALO 2", tier = 2 }, [501005] = { label = "BALO 2", tier = 2 },
    [103006] = { label = "MINI14", tier = 2 }, [103009] = { label = "SLR", tier = 2 },
    [103004] = { label = "SKS", tier = 2 }, [103007] = { label = "MK14", tier = 1 },
    [105002] = { label = "DP28", tier = 2 }, [102003] = { label = "VECTOR", tier = 2 }, [102001] = { label = "UZI", tier = 2 },
  }

  local function readBoxEntry(entry)
    local d = readLootEntryDef(entry)
    if d then return d end
    local res = nil
    pcall(function()
      local function rId(v)
        if v == nil then return nil end
        if type(v) == "number" or type(v) == "string" then return tonumber(v) end
        return tonumber(v.TypeSpecificID or v.ID or v.ItemTypeID or v.ItemID)
      end
      local id = rId(entry.ID) or rId(entry.DefineID) or rId(entry.ItemDefineID)
        or rId(entry.PickUpData) or rId(entry.MainItemData)
        or tonumber(entry.TypeSpecificID or entry.ItemTypeID or entry.ItemID or entry.WeaponID)
      if id and id > 10000000 then id = math.floor(id / 100) end
      if id then res = BOX_EXTRA[id] end
    end)
    return res
  end

  function ESPShared.UpdateTombBoxESP(pc, myLoc, canvas, now, opt)
    if not (opt and opt.BoxESP == true and pc and myLoc and g_HackShooterVIP_ESPValid(canvas)) then
      for _, w in pairs(boxCache.pool) do g_HackShooterVIP_ESPSetWidgetShown(w, false) end
      return
    end
    local maxM = math.max(50, math.min(120, tonumber(opt.ItemDist) or 50))
    local maxCm = maxM * 100.0
    if now - boxCache.scanAt >= 0.6 or now < boxCache.scanAt then
      boxCache.scanAt = now
      local list = {}
      local game = rawget(_G, "Game") or Game or CGame
      if game and type(game.GetActorsInSphere) == "function" then
        local cls = resolveCls(boxCache.clsCache, "/Script/ShadowTrackerExtra.PlayerTombBox", "PlayerTombBox")
        if cls then
          local okB, actors = pcall(game.GetActorsInSphere, game, myLoc, maxCm, cls)
          if okB and actors then
            iterList(actors, function(a)
              if not g_HackShooterVIP_ESPValid(a) then return end
              local loc = nil
              pcall(function()
                loc = (a.K2_GetActorLocation and a:K2_GetActorLocation()) or (a.RootComponent and a.RootComponent:K2_GetComponentLocation())
              end)
              if not loc or not ESPShared.VectorValues(loc) then return end
              local dx, dy, dz = loc.X - myLoc.X, loc.Y - myLoc.Y, loc.Z - myLoc.Z
              local distM = math.sqrt(dx * dx + dy * dy + dz * dz) / 100.0
              if distM > maxM then return end
              local found, seenLbl = {}, {}
              local function scanList(src)
                if not src then return end
                iterList(src, function(entry)
                  local d = readBoxEntry(entry)
                  if d and d.label and not seenLbl[d.label] then
                    seenLbl[d.label] = true
                    found[#found + 1] = { label = d.label, tier = d.tier or 3 }
                  end
                end)
              end
              local function scanBox(boxActor, depth)
                if not g_HackShooterVIP_ESPValid(boxActor) or depth > 1 then return end
                pcall(function()
                  scanList((type(boxActor.GetPickUpDataList) == "function" and boxActor:GetPickUpDataList()) or boxActor.PickUpDataList or (boxActor.PickUpDataComponent and boxActor.PickUpDataComponent.PickUpDataList))
                  if type(boxActor.GetItemArray) == "function" then scanList(boxActor:GetItemArray()) end
                  if depth == 0 then
                    if type(boxActor.GetBoxPickupWrapperActor) == "function" then scanBox(boxActor:GetBoxPickupWrapperActor(), 1) end
                    if type(boxActor.GetPickupWrapperActor) == "function" then scanBox(boxActor:GetPickupWrapperActor(), 1) end
                    if boxActor.ChildPickUpWrapperActors then
                      iterList(boxActor.ChildPickUpWrapperActors, function(ch) scanBox(ch, 1) end)
                    end
                  end
                end)
              end
              scanBox(a, 0)
              table.sort(found, function(x, y) return x.tier < y.tier end)
              local names = {}
              for i = 1, math.min(5, #found) do names[i] = found[i].label end
              local ownerName = ""
              pcall(function()
                local pn = a.PlayerName or a.OwnerPlayerName
                if type(pn) == "string" and pn ~= "" then ownerName = " " .. pn end
              end)
              local summary = (#names > 0) and table.concat(names, " | ") or "Trong"
              list[#list + 1] = { loc = loc, dist = distM, header = "[HOM XAC" .. ownerName .. "]", summary = summary }
            end)
          end
        end
      end
      table.sort(list, function(a, b) return a.dist < b.dist end)
      while #list > 12 do list[#list] = nil end
      boxCache.items = list
    end
    local sx, sy, ox, oy = ESPShared.CanvasTransform(g_HackShooterVIP_ShotESP)
    local minX, minY, maxX, maxY = ESPShared.CanvasBounds(pc, g_HackShooterVIP_ShotESP)
    local used = 0
    for _, it in ipairs(boxCache.items) do
      local raw = ESPShared.ProjectRaw(pc, it.loc)
      if raw then
        local px, py = raw.X * sx + ox, raw.Y * sy + oy
        if px > minX + 16 and px < maxX - 16 and py > minY + 12 and py < maxY - 12 then
          used = used + 1
          local w = boxCache.pool[used] or g_HackShooterVIP_ESPNewTextData(canvas)
          boxCache.pool[used] = w
          if w then
            local txt = string.format("%s %dM\n%s", it.header, math.floor(it.dist + 0.5), it.summary)
            g_HackShooterVIP_ESPPlaceText(w, txt, px, py, 0.0, 9, 0.5)
            if not w.Colored then
              w.Colored = true
              pcall(function() if w.Widget then w.Widget:SetColorAndOpacity(BOX_GOLD) end end)
            end
          end
        end
      end
    end
    for i = used + 1, #boxCache.pool do
      g_HackShooterVIP_ESPSetWidgetShown(boxCache.pool[i], false)
    end
  end
end
local function g_HackShooterVIP_ESPDrawEnemy(item, key, headScreen, footScreen, pc, c, opt, originCenter, now)
  local buildStage = g_HackShooterVIP_ShotESP.BuildStage[key] or 1
  local isCovered = ESPShared.IsCovered(pc, c, key, now)
  ESPShared.CurrentCovered = isCovered
  local skeletonVisibilityColor = isCovered and ESP_VIS_COVER or ESP_VIS_OK
  local hpRatio = g_HackShooterVIP_ESPHealthRatio(c)
  local isKnocked = (type(hpRatio) == "number" and hpRatio <= 0.001)
  local tracerKey = isKnocked and "KNOCK" or (item.IsBot and "BOT" or "PLAYER")
  local tracerColor = isKnocked and ESPShared.TYP.LineKnock or (item.IsBot and ESPShared.TYP.LineBot or ESPShared.TYP.LinePlayer)
  g_HackShooterVIP_ESPStep("Tracer", g_HackShooterVIP_ESPUpdateTracer, key, tracerKey, tracerColor, headScreen, footScreen, originCenter, opt)
  g_HackShooterVIP_ESPStep("Mark", ESPShared.DrawMark, key, item, c, headScreen, footScreen, opt, skeletonVisibilityColor, now)
  g_HackShooterVIP_ESPStep("Skeleton", g_HackShooterVIP_ESPUpdateSkeleton, key, c, pc, opt.Skeleton == true, item.IsBot, skeletonVisibilityColor)
  g_HackShooterVIP_ShotESP.BuildStage[key] = math.min(5, buildStage + 1)
end
local g_HackShooterVIP_ESPUpdate = function()
  if _G.HackShooterSolution_AuthActive and not _G.HackShooterSolution_AuthActive() then
    return
  end
  local opt = _G.g_HackShooterVIP_ESPOptions
  local anyEnabled = opt and (opt.Name or opt.Line or opt.Box or opt.Health or opt.Distance or opt.Skeleton or opt.Weapon or opt.Nation or opt.ItemESP or opt.GrenadeAlert or opt.VehicleESP or opt.BoxESP or opt.Counter or opt.Radar)
  if not _G.g_HackShooterVIP_HackShooterVIPShotESP.Enabled or not anyEnabled then
    if not g_HackShooterVIP_ShotESP.Disabled then
      g_HackShooterVIP_ESPResetWidgets()
    end
    g_HackShooterVIP_ShotESP.Disabled = true
    return
  end
  g_HackShooterVIP_ShotESP.Disabled = false
  local buildBudget = tonumber(_G.g_HackShooterVIP_HackShooterVIPShotESP.WidgetBuildBudget) or 96
  if buildBudget ~= buildBudget or buildBudget == math.huge then
    buildBudget = 96
  end
  g_HackShooterVIP_ShotESP.BuildRemaining = math.max(1, math.floor(buildBudget))
  local world = g_HackShooterVIP_ESPWorld()
  if world ~= g_HackShooterVIP_ShotESP.LastWorld then
    g_HackShooterVIP_ESPResetWidgets()
    g_HackShooterVIP_ShotESP.LastWorld = world
    g_HackShooterVIP_ShotESP.LastScanClock = -999.0
    g_HackShooterVIP_ShotESP.LastTransformClock = -999.0
    g_HackShooterVIP_ShotESP.TracerOrigin = nil
  end
  if g_HackShooterVIP_ShotESP.Canvas and not g_HackShooterVIP_ESPValid(g_HackShooterVIP_ShotESP.Canvas) then
    g_HackShooterVIP_ESPResetWidgets()
  end
  local canvas = g_HackShooterVIP_ESPGetCanvas()
  if not canvas then
    return
  end
  local now = g_HackShooterVIP_ESPNow()
  g_HackShooterVIP_ShotESP.Now = now
  if now < g_HackShooterVIP_ShotESP.LastScanClock then
    g_HackShooterVIP_ShotESP.LastScanClock = -999.0
    g_HackShooterVIP_ShotESP.LastTransformClock = -999.0
  end
  local pc = g_HackShooterVIP_ESPGetController()
  local me = g_HackShooterVIP_ESPGetLocalCharacter()
  if pc ~= g_HackShooterVIP_ShotESP.LastController or me ~= g_HackShooterVIP_ShotESP.LastPawn then
    g_HackShooterVIP_ESPResetWidgets()
    g_HackShooterVIP_ShotESP.LastController, g_HackShooterVIP_ShotESP.LastPawn = pc, me
    canvas = g_HackShooterVIP_ESPGetCanvas()
    if not canvas then
      return
    end
  end
  if not pc or not me then
    return
  end
  local myLoc = ESPShared.GetFrameRecord(me).Location
  local realCount, botCount
  if now - g_HackShooterVIP_ShotESP.LastScanClock >= (tonumber(_G.g_HackShooterVIP_HackShooterVIPShotESP.ScanInterval) or 0.3) then
    pc, realCount, botCount = g_HackShooterVIP_ESPScanEnemies()
    g_HackShooterVIP_ShotESP.LastScanClock = now
    g_HackShooterVIP_ShotESP.RealCount, g_HackShooterVIP_ShotESP.BotCount = realCount, botCount
  end
  pc = pc or g_HackShooterVIP_ESPGetController()
  if not pc then
    return
  end
  if now - (g_HackShooterVIP_ShotESP.LastTransformClock or -999.0) >= (tonumber(_G.g_HackShooterVIP_HackShooterVIPShotESP.TransformInterval) or 0.5) then
    g_HackShooterVIP_ESPUpdateCanvasTransform(pc)
    local cw, ch = g_HackShooterVIP_ESPGetCanvasLocalSize()
    if cw and ch then
      g_HackShooterVIP_ShotESP.ViewportW, g_HackShooterVIP_ShotESP.ViewportH = cw, ch
    end
    local rw, rh = g_HackShooterVIP_ESPViewport(pc)
    g_HackShooterVIP_ShotESP.RawViewportW, g_HackShooterVIP_ShotESP.RawViewportH = rw, rh
    g_HackShooterVIP_ShotESP.LastTransformClock = now
  end
  local rawW, rawH = ESPShared.ViewSize(pc)
  local canvasScaleX = ESPShared.SafeNumber(g_HackShooterVIP_ShotESP.CanvasScaleX, 1.0, 1.0E-5, 100)
  local canvasScaleY = ESPShared.SafeNumber(g_HackShooterVIP_ShotESP.CanvasScaleY, 1.0, 1.0E-5, 100)
  local canvasOffsetX = ESPShared.SafeNumber(g_HackShooterVIP_ShotESP.CanvasOffsetX, 0.0, -1.0E7, 1.0E7)
  local canvasOffsetY = ESPShared.SafeNumber(g_HackShooterVIP_ShotESP.CanvasOffsetY, 0.0, -1.0E7, 1.0E7)
  local originCenter = g_HackShooterVIP_ESPV2(rawW * 0.5 * canvasScaleX + canvasOffsetX, 4.0 * canvasScaleY + canvasOffsetY)
  local active, alive = g_HackShooterVIP_ShotESP.Active, g_HackShooterVIP_ShotESP.Alive
  g_HackShooterVIP_ShotESP.RealCount, g_HackShooterVIP_ShotESP.BotCount = g_HackShooterVIP_ESPFilterEnemies(g_HackShooterVIP_ShotESP.Enemies, myLoc, _G.g_HackShooterVIP_HackShooterVIPShotESP.MaxRangeMeters, alive)
  local radarW, radarH = g_HackShooterVIP_ESPGetCanvasLocalSize()
  if radarW and radarH then
    g_HackShooterVIP_ESPStep("Radar", g_HackShooterVIP_ESPUpdateRadar, radarW, radarH, me, myLoc, g_HackShooterVIP_ShotESP.Enemies)
  end
  if opt.Counter then
    g_HackShooterVIP_ESPStep("Counter", g_HackShooterVIP_ESPUpdateCounter, g_HackShooterVIP_ShotESP.RealCount or 0, g_HackShooterVIP_ShotESP.BotCount or 0, pc)
  elseif g_HackShooterVIP_ShotESP.Counter then
    g_HackShooterVIP_ESPHide(g_HackShooterVIP_ShotESP.Counter)
  end
  pcall(ESPShared.UpdateLootESP, pc, myLoc, canvas, now, opt)
  pcall(ESPShared.UpdateGrenadeAlert, pc, myLoc, canvas, now, opt)
  pcall(ESPShared.UpdateVehicleESP, pc, myLoc, canvas, now, opt)
  pcall(ESPShared.UpdateTombBoxESP, pc, myLoc, canvas, now, opt)
  local detailedEnabled = opt.Name or opt.Line or opt.Box or opt.Health or opt.Distance or opt.Skeleton or opt.Weapon or opt.Nation
  if not detailedEnabled then
    for key in pairs(active) do
      active[key] = nil
    end
    g_HackShooterVIP_ESPPrune(active, alive)
    return
  end
  for key in pairs(active) do
    active[key] = nil
  end
  local configuredMax = math.floor(ESPShared.SafeNumber(_G.g_HackShooterVIP_HackShooterVIPShotESP.MaxRendered, 8, 1, 64))
  local maxRendered = configuredMax
  local renderedCount = 0
  for index, item in ipairs(g_HackShooterVIP_ShotESP.Enemies) do
    if index > maxRendered then
      break
    end
    local c, key = item.Character, item.Key
    local projOK, headScreen, footScreen, onScreen = pcall(ESPShared.ProjectActor, pc, c, g_HackShooterVIP_ShotESP)
    if not projOK then
      g_HackShooterVIP_ESPRecordError("Project", headScreen)
      onScreen = false
    end
    if onScreen and maxRendered > renderedCount then
      renderedCount = renderedCount + 1
      active[key] = true
      g_HackShooterVIP_ESPStep("Enemy", g_HackShooterVIP_ESPDrawEnemy, item, key, headScreen, footScreen, pc, c, opt, originCenter, now)
    elseif opt.Line and maxRendered > renderedCount then
      local offPt = nil
      pcall(function()
        local rec = ESPShared.GetFrameRecord(c)
        local loc = (rec and rec.Location) or (c.K2_GetActorLocation and c:K2_GetActorLocation())
        local cm = pc.PlayerCameraManager
        local camLoc = cm and cm.GetCameraLocation and cm:GetCameraLocation() or myLoc
        local camRot = (cm and cm.GetCameraRotation and cm:GetCameraRotation()) or (pc.GetControlRotation and pc:GetControlRotation())
        if loc and camLoc and camRot then
          local dx, dy, dz = loc.X - camLoc.X, loc.Y - camLoc.Y, loc.Z - camLoc.Z
          local yawRad = math.rad(camRot.Yaw or 0)
          local pitchRad = math.rad(camRot.Pitch or 0)
          local cp, sp = math.cos(pitchRad), math.sin(pitchRad)
          local cy, sy = math.cos(yawRad), math.sin(yawRad)
          local rx, ry = -sy, cy
          local ux, uy, uz = -sp * cy, -sp * sy, cp
          local fx, fy, fz = cp * cy, cp * sy, sp
          local dotR = dx * rx + dy * ry
          local dotU = dx * ux + dy * uy + dz * uz
          local dotF = dx * fx + dy * fy + dz * fz
          local vx = dotR
          local vy = (dotF < 0) and math.max(0.35, -dotU) or (-dotU)
          local mag = math.sqrt(vx * vx + vy * vy)
          if mag > 1e-4 then
            vx, vy = vx / mag, vy / mag
            local minX, minY, maxX, maxY = ESPShared.CanvasBounds(pc, g_HackShooterVIP_ShotESP)
            local cx, cyScreen = (minX + maxX) * 0.5, (minY + maxY) * 0.5
            local pad = 16.0
            local halfW = math.max(20.0, (maxX - minX) * 0.5 - pad)
            local halfH = math.max(20.0, (maxY - minY) * 0.5 - pad)
            local tx = (math.abs(vx) > 1e-4) and (halfW / math.abs(vx)) or 1e9
            local ty = (math.abs(vy) > 1e-4) and (halfH / math.abs(vy)) or 1e9
            local tEdge = math.min(tx, ty)
            offPt = g_HackShooterVIP_ESPV2(cx + vx * tEdge, cyScreen + vy * tEdge)
          end
        end
      end)
      if offPt then
        renderedCount = renderedCount + 1
        active[key] = true
        if g_HackShooterVIP_ShotESP.Marks and g_HackShooterVIP_ShotESP.Marks[key] then
          g_HackShooterVIP_ESPDestroyMark(g_HackShooterVIP_ShotESP.Marks[key])
          g_HackShooterVIP_ShotESP.Marks[key] = nil
        end
        if g_HackShooterVIP_ShotESP.Skeletons and g_HackShooterVIP_ShotESP.Skeletons[key] then
          g_HackShooterVIP_ESPDestroyGroup(g_HackShooterVIP_ShotESP.Skeletons[key])
          g_HackShooterVIP_ShotESP.Skeletons[key] = nil
        end
        local hpRatio = g_HackShooterVIP_ESPHealthRatio(c)
        local isKnocked = (type(hpRatio) == "number" and hpRatio <= 0.001)
        local col = isKnocked and ESPShared.TYP.LineKnock or (item.IsBot and ESPShared.TYP.LineBot or ESPShared.TYP.LinePlayer)
        local cKey = isKnocked and "KNOCK" or (item.IsBot and "BOT" or "PLAYER")
        g_HackShooterVIP_ESPStep("Tracer", g_HackShooterVIP_ESPUpdateTracer, key, cKey, col, nil, offPt, originCenter, opt)
      end
    end
  end
  g_HackShooterVIP_ESPPrune(active, alive)
end
local g_HackShooterVIP_ESPRunnerToken = {}
if type(_G.__HackShooterVIPShotESPCleanup) == "function" then
  pcall(_G.__HackShooterVIPShotESPCleanup)
end
_G.__HackShooterVIPShotESPRunner = g_HackShooterVIP_ESPRunnerToken
_G.__HackShooterVIPShotESPCleanup = g_HackShooterVIP_ESPResetWidgets
local g_HackShooterVIP_ESPDiagnostics = {
  Build = "2.7.1",
  Updates = 0,
  Errors = 0,
  LastError = nil
}
_G.g_HackShooterVIP_ESPDiagnostics = g_HackShooterVIP_ESPDiagnostics
local g_HackShooterVIP_ESPTicker
pcall(function()
  g_HackShooterVIP_ESPTicker = require("common.time_ticker")
end)
local g_HackShooterVIP_ESPTick
local g_HackShooterVIP_ESPSchedule = function(delay)
  delay = ESPShared.SafeNumber(delay, 0.5, 0.001, 0.5)
  if _G.__HackShooterVIPShotESPRunner ~= g_HackShooterVIP_ESPRunnerToken then
    return
  end
  if not g_HackShooterVIP_ESPTicker or not g_HackShooterVIP_ESPTicker.AddTimerOnce then
    g_HackShooterVIP_ESPDiagnostics.LastError = "common.time_ticker.AddTimerOnce unavailable"
    return
  end
  local serial = (g_HackShooterVIP_ESPRunnerToken.Serial or 0) + 1
  g_HackShooterVIP_ESPRunnerToken.Serial = serial
  g_HackShooterVIP_ESPRunnerToken.Due = g_HackShooterVIP_ESPNow() + delay
  local ok, err = pcall(g_HackShooterVIP_ESPTicker.AddTimerOnce, delay, function()
    if _G.__HackShooterVIPShotESPRunner ~= g_HackShooterVIP_ESPRunnerToken or g_HackShooterVIP_ESPRunnerToken.Serial ~= serial then
      return
    end
    g_HackShooterVIP_ESPRunnerToken.Due = nil
    g_HackShooterVIP_ShotESP.TimerClock = g_HackShooterVIP_ShotESP.TimerClock + delay
    g_HackShooterVIP_ESPTick()
  end)
  if not ok or err == false then
    g_HackShooterVIP_ESPRunnerToken.Due = nil
    g_HackShooterVIP_ESPRunnerToken.NeedRearm = true
    g_HackShooterVIP_ESPDiagnostics.Errors = g_HackShooterVIP_ESPDiagnostics.Errors + 1
    g_HackShooterVIP_ESPDiagnostics.LastError = tostring(err)
  end
end

local g_HackShooterVIP_ESPWatchdog = function()
  if _G.__HackShooterVIPShotESPRunner ~= g_HackShooterVIP_ESPRunnerToken then
    return
  end
  local token = g_HackShooterVIP_ESPRunnerToken
  local now = g_HackShooterVIP_ESPNow()
  if token.NeedRearm or not token.Due or not token.LastTickClock or now - token.LastTickClock > 1.5 then
    token.NeedRearm = false
    g_HackShooterVIP_ESPSchedule(0.001)
  end
end
if g_HackShooterVIP_ESPTicker and type(g_HackShooterVIP_ESPTicker.AddTimerLoop) == "function" then
  pcall(g_HackShooterVIP_ESPTicker.AddTimerLoop, 0, g_HackShooterVIP_ESPWatchdog, -1, 0.5)
end

function g_HackShooterVIP_ESPTick()
  local token = g_HackShooterVIP_ESPRunnerToken
  if _G.__HackShooterVIPShotESPRunner ~= token then
    return
  end
  local now = g_HackShooterVIP_ESPNow()
  token.LastTickClock = now
  local profiling = _G.g_HackShooterVIP_HackShooterVIPShotESP.Profile and os and type(os.clock) == "function"
  local callbackStarted = profiling and os.clock() or nil
  ESPShared.Frame.Begin(now)
  local F = _G.LunarFeatures
  if F then
    F.TimerClock = g_HackShooterVIP_ShotESP.TimerClock
  end
  if not token.RenderDue or now >= token.RenderDue - 1.0E-6 or token.LastRenderClock and now < token.LastRenderClock then
    local previous = g_HackShooterVIP_ESPDiagnostics.LastTickSeconds
    if previous and now > previous then
      g_HackShooterVIP_ESPDiagnostics.UpdateHz = 1 / (now - previous)
    end
    g_HackShooterVIP_ESPDiagnostics.LastTickSeconds = now
    local started = profiling and os.clock() or nil
    local ok, err = pcall(g_HackShooterVIP_ESPUpdate)
    g_HackShooterVIP_ESPDiagnostics.LastUpdateOK = ok
    g_HackShooterVIP_ESPDiagnostics.Updates = g_HackShooterVIP_ESPDiagnostics.Updates + 1
    if not ok then
      g_HackShooterVIP_ESPDiagnostics.Errors = g_HackShooterVIP_ESPDiagnostics.Errors + 1
      g_HackShooterVIP_ESPDiagnostics.LastError = tostring(err)
    end
    if started then
      local elapsed = os.clock() - started
      g_HackShooterVIP_ESPDiagnostics.LastUpdateCPUSeconds = elapsed
      g_HackShooterVIP_ESPDiagnostics.MaxUpdateCPUSeconds = math.max(elapsed, g_HackShooterVIP_ESPDiagnostics.MaxUpdateCPUSeconds or 0)
    end
    local o = _G.g_HackShooterVIP_ESPOptions or {}
    local enabled = _G.g_HackShooterVIP_HackShooterVIPShotESP.Enabled
    local detailed = enabled and (o.Name or o.Line or o.Box or o.Health or o.Distance or o.Skeleton or o.Weapon)
    local interval = tonumber(_G.g_HackShooterVIP_HackShooterVIPShotESP.UpdateInterval) or 0.016666666666666666
    if not detailed then
      interval = enabled and o.Counter and math.max(0.05, tonumber(_G.g_HackShooterVIP_HackShooterVIPShotESP.ScanInterval) or 0.35) or 0.5
    end
    if interval ~= interval or math.abs(interval) == math.huge or interval <= 0 then
      interval = 0.016666666666666666
    end
    token.LastRenderClock = now
    token.RenderDue = now + math.max(0.001, interval)
  end
  if profiling then
    g_HackShooterVIP_ESPDiagnostics.LastPumpCPUSeconds = 0
  end
  if F and F.Pump and not F.Token.Stopped then
    local pumpStarted = profiling and os.clock() or nil
    local ok, err = pcall(F.Pump, now)
    if not ok then
      F.Error("Scheduler", err)
    end
    if pumpStarted then
      local elapsed = os.clock() - pumpStarted
      g_HackShooterVIP_ESPDiagnostics.LastPumpCPUSeconds = elapsed
      g_HackShooterVIP_ESPDiagnostics.MaxPumpCPUSeconds = math.max(elapsed, g_HackShooterVIP_ESPDiagnostics.MaxPumpCPUSeconds or 0)
    end
  end
  ESPShared.Frame.Finish()
  local after = g_HackShooterVIP_ESPNow()
  local interval = math.max(0.001, token.RenderDue - after)
  if F and F.NextInterval and not F.Token.Stopped then
    interval = math.min(interval, F.NextInterval(after))
  end
  g_HackShooterVIP_ESPSchedule(interval)
  if callbackStarted then
    local elapsed = os.clock() - callbackStarted
    g_HackShooterVIP_ESPDiagnostics.LastCallbackCPUSeconds = elapsed
    g_HackShooterVIP_ESPDiagnostics.MaxCallbackCPUSeconds = math.max(elapsed, g_HackShooterVIP_ESPDiagnostics.MaxCallbackCPUSeconds or 0)
    g_HackShooterVIP_ESPDiagnostics.TotalCallbackCPUSeconds = (g_HackShooterVIP_ESPDiagnostics.TotalCallbackCPUSeconds or 0) + elapsed
    g_HackShooterVIP_ESPDiagnostics.CallbackSamples = (g_HackShooterVIP_ESPDiagnostics.CallbackSamples or 0) + 1
  end
end

function _G.g_HackShooterVIP_HackShooterVIPShotESPForceRefresh()
  if _G.__HackShooterVIPShotESPRunner ~= g_HackShooterVIP_ESPRunnerToken then
    return
  end
  g_HackShooterVIP_ESPRunnerToken.RenderDue = nil
  g_HackShooterVIP_ShotESP.LastScanClock = -999.0
  g_HackShooterVIP_ShotESP.LastTransformClock = -999.0
  local due = g_HackShooterVIP_ESPRunnerToken.Due
  if not due or 0.002 < due - g_HackShooterVIP_ESPNow() then
    g_HackShooterVIP_ESPSchedule(0.001)
  end
end
