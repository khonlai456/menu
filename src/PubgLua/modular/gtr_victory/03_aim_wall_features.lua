if type(_G.__LunarFeaturesCleanup) == "function" then
  pcall(_G.__LunarFeaturesCleanup)
end
do
  local F = {
    Token = {},
    Diagnostics = {Errors = 0},
    TimerClock = 0,
    LastWorld = nil
  }
  _G.LunarFeatures = F
  local settings = _G.LunarFeatureSettings or {}
  _G.LunarFeatureSettings = settings
  F.Settings = settings
  local number = function(value, lo, hi, fallback)
    local v = tonumber(value)
    if not v or v ~= v or v == math.huge or v == -math.huge then
      v = fallback
    end
    return math.floor(math.max(lo, math.min(hi, v)) + 0.5)
  end
  F.Clamp = number
  settings.IpadFOV = number(settings.IpadFOV or _G.LexusState.CustomTextData.IpadViewFOV, 90, 120, 120)
  settings.AimSpeed = number(settings.AimSpeed, 100, 120, 100)
  settings.BulletTrackFOV = number(settings.BulletTrackFOV, 10, 100, 90)
  settings.BulletTrackSize = number(settings.BulletTrackSize, 20, 100, 60)
  settings.BulletTrackDistancePriority = settings.BulletTrackDistancePriority == true
  settings.BulletTrackVisibility = settings.BulletTrackVisibility ~= false
  settings.AimTarget = number(settings.AimTarget, 1, 3, 1)
  settings.AimEnabled = settings.AimEnabled == true
  settings.Aim2Enabled = settings.Aim2Enabled == true
  settings.MortarEnabled = settings.MortarEnabled == true
  settings.BulletTrackEnabled = settings.BulletTrackEnabled == true
  settings.AutoHeadshotEnabled = settings.AutoHeadshotEnabled == true
  settings.WallEnabled = settings.WallEnabled == true
  settings.WallVisible = number(settings.WallVisible, 1, 7, 1)
  settings.WallOccluded = number(settings.WallOccluded, 1, 7, 2)
  _G.g_Botmater_ESPOptions = nil
  _G.g_Botmater_HackShooterVIPShotESP = nil
  local paths = g_HackShooterVIP_ESPSettingsPaths()
  for i, path in ipairs(paths) do
    paths[i] = path:gsub("Telegram_@HackShooter_ESP_settings.lua$", "Telegram_@HackShooter_V3_settings.lua")
  end
  if io and io.open then
    for _, path in ipairs(paths) do
      local ok, file = pcall(io.open, path, "r")
      if ok and file then
        do
          local readOK, payload = pcall(function()
            return file:read("*a")
          end)
          pcall(function()
            file:close()
          end)
          if readOK and type(payload) == "string" then
            F.SettingsReadPath = path
            for _, key in ipairs({
              "AimEnabled",
              "IpadEnabled",
              "Aim2Enabled",
              "MortarEnabled",
              "WallEnabled",
              "BulletTrackEnabled",
              "AutoHeadshotEnabled",
              "BulletTrackFOV",
              "BulletTrackSize",
              "BulletTrackDistancePriority",
              "BulletTrackVisibility"
            }) do
              local val = payload:match("%f[%w_]" .. key .. "%s*=%s*(%a+)")
              if val == "true" or val == "false" then
                if key == "IpadEnabled" then
                  _G.LexusConfig.IpadView = val == "true"
                else
                  settings[key] = val == "true"
                end
              end
            end
            for _, key in ipairs({
              "IpadFOV",
              "AimSpeed",
              "AimTarget",
              "WallVisible",
              "WallOccluded",
              "BulletTrackFOV",
              "BulletTrackSize"
            }) do
              local val = payload:match("%f[%w_]" .. key .. "%s*=%s*([%d%.%-]+)")
              if val then
                settings[key] = number(val, key == "IpadFOV" and 90 or key == "AimSpeed" and 100 or 1, key == "AimTarget" and 3 or (key == "WallVisible" or key == "WallOccluded") and 7 or 120, settings[key])
              end
            end
            for _, key in ipairs({
              "Name",
              "Line",
              "Box",
              "Health",
              "Distance",
              "Skeleton",
              "Counter",
              "Weapon",
              "Nation",
              "ItemESP",
              "GrenadeAlert",
              "VehicleESP",
              "BoxESP"
            }) do
              local val = payload:match("%f[%w_]V2_" .. key .. "%s*=%s*(%a+)")
              if val == "true" or val == "false" then
                _G.g_HackShooterVIP_ESPOptions[key] = val == "true"
              end
            end
            break
          end
        end
      end
    end
  end
  if not F.SettingsReadPath and g_HackShooterVIP_ESPLoadedSettingsPath then
    F.SettingsReadPath = g_HackShooterVIP_ESPLoadedSettingsPath:gsub("Telegram_@HackShooter_ESP_settings%.lua$", "Telegram_@HackShooter_V3_settings.lua")
  end
  settings.WallVisible = number(settings.WallVisible, 1, 7, 1)
  settings.WallOccluded = number(settings.WallOccluded, 1, 7, 2)
  if settings.Aim2Enabled then
    settings.AimEnabled = false
  end
  _G.LexusState.CustomTextData.IpadViewFOV = settings.IpadFOV

  function F.Now()
    local now
    pcall(function()
      local world = g_HackShooterVIP_ESPWorld()
      if world and GameplayStaticsESP and GameplayStaticsESP.GetRealTimeSeconds then
        now = GameplayStaticsESP.GetRealTimeSeconds(world)
      end
    end)
    return tonumber(now) or F.TimerClock
  end

  function F.Save(force)
    if not (F.Dirty and io) or not io.open then
      return
    end
    local lines = {
      "return {",
      "  IpadEnabled = " .. tostring(_G.LexusConfig.IpadView == true) .. ","
    }
    for _, key in ipairs({
      "AimEnabled",
      "Aim2Enabled",
      "MortarEnabled",
      "WallEnabled",
      "BulletTrackEnabled",
      "AutoHeadshotEnabled",
      "BulletTrackFOV",
      "BulletTrackSize",
      "BulletTrackDistancePriority",
      "BulletTrackVisibility",
      "WallVisible",
      "WallOccluded",
      "IpadFOV",
      "AimSpeed",
      "AimTarget"
    }) do
      lines[#lines + 1] = "  " .. key .. " = " .. tostring(settings[key]) .. ","
    end
    for _, key in ipairs({
      "Name",
      "Line",
      "Box",
      "Health",
      "Distance",
      "Skeleton",
      "Counter",
      "Weapon",
      "Radar"
    }) do
      lines[#lines + 1] = "  V2_" .. key .. " = " .. tostring(_G.g_HackShooterVIP_ESPOptions[key] == true) .. ","
    end
    lines[#lines + 1] = "}"
    local payload = table.concat(lines, "\n")
    local savePaths = F.SettingsReadPath and {
      F.SettingsReadPath
    } or paths
    for _, path in ipairs(savePaths) do
      local wrote, reason, atomic = g_HackShooterVIP_ESPWriteSettings(path, payload)
      if wrote then
        F.SettingsReadPath = path
        F.Dirty = false
        F.Diagnostics.LastSaveOK = true
        F.Diagnostics.LastSavePath = path
        F.Diagnostics.AtomicSave = atomic
        return true
      end
      F.Diagnostics.LastSaveError = reason
    end
    F.Diagnostics.LastSaveOK = false
    return false
  end

  function F.MarkDirty(immediate)
    F.Dirty = true
    if immediate then
      F.Save(true)
    end
  end

  function F.SetIpad(enabled)
    _G.LexusConfig.IpadView = enabled == true or enabled == 1
    _G.LexusState.CustomTextData.IpadViewFOV = settings.IpadFOV
    pcall(g_HackShooterVIP_ApplyiPadView)
    F.MarkDirty(true)
  end

  function F.SetIpadFOV(value)
    settings.IpadFOV = number(value, 90, 120, 120)
    _G.LexusState.CustomTextData.IpadViewFOV = settings.IpadFOV
    pcall(g_HackShooterVIP_ApplyiPadView)
    F.MarkDirty()
  end

  function F.SetAimSpeed(value)
    local previousSpeed = settings.AimSpeed
    settings.AimSpeed = number(value, 100, 120, 100)
    if settings.AimSpeed ~= previousSpeed then
      F.AimLastClock = nil
      F.AimDue = 0
      if _G.XthrlenState then
        _G.XthrlenState.offPitch = 0
        _G.XthrlenState.offYaw = 0
      end
    end
    if _G.XthrlenState and _G.XthrlenState.CustomTextData then
      local data = _G.XthrlenState.CustomTextData
      data.AimTouchHipSpeed = settings.AimSpeed
      data.AimTouchScopeSpeed = settings.AimSpeed
    end
    F.MarkDirty()
  end

  function F.SetAimTarget(value)
    settings.AimTarget = number(value, 1, 3, 1)
    local mappedBone = (settings.AimTarget == 2 and 2) or (settings.AimTarget == 3 and 5) or 1
    if F.GodV2 and F.GodV2.Data then
      F.GodV2.Data.AimTouchHipBone = mappedBone
      F.GodV2.Data.AimTouchScopeBone = mappedBone
      F.GodV2.Data.AimTouchSGBone = mappedBone
      F.GodV2.Data.AimTouchSniperBone = mappedBone
    end
    F.MarkDirty(true)
  end

  F.AimSettingsEventType = -14050701
  F.AimSettingsEventID = 1

  function F.SetAimMode(value)
    local mode = F.Clamp(value, 0, 2, 0)
    if 0 < mode and F.GodV2 and F.GodV2.Config.AimTouchEnable then
      F.GodV2.SetEnabled(false)
    end
    local changed = settings.AimEnabled ~= (mode == 1) or settings.Aim2Enabled ~= (mode == 2)
    settings.AimEnabled = mode == 1
    settings.Aim2Enabled = mode == 2
    _G.XthrlenConfig.AimTouchEnable = settings.AimEnabled
    if not settings.AimEnabled then
      _G.XthrlenState.offPitch = 0
      _G.XthrlenState.offYaw = 0
      F.AimLastClock = nil
    end
    if not settings.Aim2Enabled and F.Aim2 then
      F.Aim2.Stop()
    end
    if F.Aim2 then
      F.Aim2.Due = 0
    end
    F.MarkDirty(true)
    if F.Wake then
      F.Wake()
    end
    if changed and EventSystem and type(EventSystem.postEvent) == "function" then
      local ok, err = pcall(EventSystem.postEvent, EventSystem, F.AimSettingsEventType, F.AimSettingsEventID)
      if not ok then
        F.Error("Aim.SettingsRefresh", err)
      end
    end
  end

  function F.SetAim(enabled)
    local on = enabled == true or enabled == 1
    F.SetAimMode(on and 1 or settings.Aim2Enabled and 2 or 0)
  end

  function F.SetAim2(enabled)
    local on = enabled == true or enabled == 1
    F.SetAimMode(on and 2 or settings.AimEnabled and 1 or 0)
  end

  function F.SetMortar(enabled)
    settings.MortarEnabled = enabled == true or enabled == 1
    if not settings.MortarEnabled and F.Mortar then
      F.Mortar.Stop()
    end
    if F.Mortar then
      F.Mortar.Due = 0
    end
    F.MarkDirty(true)
    if F.Wake then
      F.Wake()
    end
  end

  function F.SetBulletTrackFOV(v)
    settings.BulletTrackFOV = number(v, 10, 100, 90)
    F.MarkDirty(true)
    return settings.BulletTrackFOV
  end
  function F.SetBulletTrackSize(v)
    settings.BulletTrackSize = number(v, 20, 100, 60)
    F.MarkDirty(true)
    return settings.BulletTrackSize
  end
  function F.SetBulletTrack(enabled)
    settings.BulletTrackEnabled = enabled == true or enabled == 1
    if F.BulletTrack then
      if not settings.BulletTrackEnabled then
        F.BulletTrack.Stop()
      end
      F.BulletTrack.Due = 0
    end
    F.MarkDirty(true)
    if F.Wake then
      F.Wake()
    end
    return settings.BulletTrackEnabled
  end

  local v2Keys = {
    "Name",
    "Line",
    "Box",
    "Health",
    "Distance",
    "Skeleton",
    "Weapon",
    "Nation",
    "ItemESP",
    "GrenadeAlert",
    "VehicleESP",
    "BoxESP",
    "Counter",
    "Radar"
  }
  local v2Valid = {
    Name = true,
    Line = true,
    Box = true,
    Health = true,
    Distance = true,
    Skeleton = true,
    Weapon = true,
    Nation = true,
    ItemESP = true,
    GrenadeAlert = true,
    VehicleESP = true,
    BoxESP = true,
    Counter = true,
    Radar = true
  }
  F.ESPSettingsEventType = -14050701
  F.ESPSettingsEventID = 2
  local commitESP = function(changed)
    if not changed then
      if F.Dirty then
        return F.Save(true)
      end
      return true
    end
    F.MarkDirty(true)
    _G.g_HackShooterVIP_HackShooterVIPShotESPForceRefresh()
    if EventSystem and type(EventSystem.postEvent) == "function" then
      local ok, err = pcall(EventSystem.postEvent, EventSystem, F.ESPSettingsEventType, F.ESPSettingsEventID)
      if not ok then
        F.Error("ESP.SettingsRefresh", err)
      end
    end
    return true
  end

  function F.SetESP(version, key, value)
    if version ~= 2 or not v2Valid[key] then
      return false
    end
    local on = value == true or value == 1
    local options = _G.g_HackShooterVIP_ESPOptions
    local changed = options[key] ~= on
    if changed then
      options[key] = on
    end
    if key == "Radar" and not on then
      g_HackShooterVIP_ShotESP.RadarOpen = false
    end
    return commitESP(changed)
  end

  function F.GetESPAll(version)
    if version ~= 2 then
      return false
    end
    local options = _G.g_HackShooterVIP_ESPOptions
    for _, key in ipairs(v2Keys) do
      if options[key] ~= true then
        return false
      end
    end
    return true
  end

  function F.SetESPAll(version, value)
    if version ~= 2 then
      return false
    end
    local options = _G.g_HackShooterVIP_ESPOptions
    local on = value == true or value == 1
    local changed = false
    for _, key in ipairs(v2Keys) do
      if options[key] ~= on then
        options[key] = on
        changed = true
      end
    end
    return commitESP(changed)
  end

  function F.InstallNativeBulkSwitch(class)
    if type(class) ~= "table" or type(class.OnSelected) ~= "function" then
      return false
    end
    if class.__LunarBulkSwitchV7 then
      return true
    end
    local original = class.OnSelected

    function class:OnSelected(index)
      local data = self.Data
      local repeatBulk = data and data.LunarBulk and self.UIRoot.Selector:GetSelectedIndex() == index
      local result = original(self, index)
      if repeatBulk then
        return data.SetFunc(data.Key, self:_IndexToValue(index))
      end
      return result
    end

    class.__LunarBulkSwitchV7 = true
    return true
  end

  function F.SetV2(key, value)
    return F.SetESP(2, key, value)
  end

  function F.SetWall(value)
    local on = value == true or value == 1
    if settings.WallEnabled == on then
      return true
    end
    settings.WallEnabled = on
    if not on and F.Wall then
      F.Wall.Stop()
    end
    if F.Wall then
      F.Wall.Due = 0
    end
    F.MarkDirty(true)
    if F.Wake then
      F.Wake()
    end
    return true
  end

  function F.SetWallColor(key, value)
    if key ~= "WallVisible" and key ~= "WallOccluded" then
      return false
    end
    local n = number(value, 1, 7, settings[key])
    settings[key] = n
    if F.Wall then
      F.Wall.UpdateColors()
      F.Wall.Due = 0
    end
    F.MarkDirty(true)
    if settings.WallEnabled and F.Wake then
      F.Wake()
    end
    return true
  end

  function F.Error(area, err)
    F.Diagnostics.Errors = F.Diagnostics.Errors + 1
    F.Diagnostics.LastError = area .. ": " .. tostring(err)
  end

  function _G.__LunarFeaturesCleanup()
    if F.GodV2 then
      F.GodV2.Reset()
    end
    if _G.LunarAllBoneRuntime and _G.LunarAllBoneRuntime.Cleanup then
      pcall(_G.LunarAllBoneRuntime.Cleanup, true)
    end
    F.Token.Stopped = true
    if F.Wall then
      F.Wall.Stop()
    end
    if F.Aim2 then
      F.Aim2.Stop()
    end
    if F.Mortar then
      F.Mortar.Stop()
    end
  end
end
do
  local F = _G.LunarFeatures
  local valid = g_HackShooterVIP_ESPValid
  local classes = {}
  for _, name in ipairs({
    "SkeletalMeshComponent",
    "StaticMeshComponent"
  }) do
    local ok, value = pcall(import, name)
    if ok and value then
      classes[#classes + 1] = value
    end
  end
  local W = {
    Meshes = {},
    Pawns = {},
    LastTick = -999,
    LastCleanup = -999,
    CleanupInterval = 0.016666666666666666,
    ConsoleWorld = nil,
    Applied = 0
  }
  F.Wall = W
  local properties = {
    {
      "SetDrawDyeing",
      "bDrawDyeing"
    },
    {
      "SetDrawHighlight",
      "bDrawHighlight"
    },
    {
      "SetDrawIdeaOutline",
      "bDrawIdeaOutline"
    },
    {
      "SetRenderCustomDepth",
      "bRenderCustomDepth"
    }
  }
  local calls = function(vis, occ)
    return {
      {
        "SetDrawDyeing",
        true
      },
      {
        "SetDrawDyeingMode",
        1
      },
      {
        "SetVisibleDyeingColor",
        vis
      },
      {
        "SetOccludedDyeingColor",
        occ
      },
      {
        "SetDyeingColorFadeDistance",
        99999.0
      },
      {
        "SetDyeingColorMinMaxDistance",
        0.0,
        99999.0
      },
      {
        "SetDrawHighlight",
        true
      },
      {
        "OverrideHighlightColor",
        vis
      },
      {
        "SetHighlightCanBeOccluded",
        false
      },
      {
        "SetDrawIdeaOutline",
        true
      },
      {
        "SetIdeaOutlineNew",
        true
      },
      {
        "SetIdeaOutlineOcclusionHighlight",
        true
      },
      {
        "OverrideIdeaOutlineColor",
        vis
      },
      {
        "SetIdeaOutlineOcclusionColor",
        occ
      },
      {
        "OverrideIdeaOutlineThickness",
        20.0
      },
      {
        "SetIdeaOverrideOutlineAndOcclusion",
        true
      },
      {
        "SetRenderCustomDepth",
        true
      },
      {
        "SetCustomDepthStencilValue",
        255
      }
    }
  end
  local palette = {
    {
      100,
      0,
      35
    },
    {
      100,
      100,
      100
    },
    {
      0,
      100,
      100
    },
    {
      0,
      100,
      0
    },
    {
      100,
      100,
      0
    },
    {
      100,
      1,
      0
    },
    {
      100,
      0,
      0
    }
  }
  W.Palette = palette
  local colorCalls

  function W.UpdateColors()
    local a = palette[F.Settings.WallVisible] or palette[1]
    local b = palette[F.Settings.WallOccluded] or palette[2]
    local vis = g_HackShooterVIP_ESPColor(a[1], a[2], a[3], 100)
    local occ = g_HackShooterVIP_ESPColor(b[1], b[2], b[3], 100)
    colorCalls = calls(vis, occ)
    W.LastTick = -999
  end

  W.UpdateColors()
  local invoke = function(mesh, call)
    local method = mesh[call[1]]
    if not method then
      return
    end
    if call[3] ~= nil then
      method(mesh, call[2], call[3])
    else
      method(mesh, call[2])
    end
  end
  local restore = function(mesh, state)
    if not valid(mesh) then
      return
    end
    for _, pair in ipairs(properties) do
      pcall(function()
        if mesh[pair[1]] then
          mesh[pair[1]](mesh, state[pair[2]] == true)
        end
      end)
    end
  end

  function W.Stop()
    for mesh, state in pairs(W.Meshes) do
      restore(mesh, state)
    end
    W.Meshes = {}
    W.Pawns = {}
    W.LastTick = -999
    W.LastCleanup = -999
  end

  local relevant = function(pawn, myLocation, maxRange, pc)
    local entry = ESPShared.GetFrameRecord(pawn)
    return entry.Alive and ESPShared.InRange(entry, myLocation, maxRange) and pc and ESPShared.ProbeActor(pc, pawn).OnScreen
  end

  function W.Cleanup(myLocation, maxRange, pc)
    for pawn, meshes in pairs(W.Pawns) do
      if not relevant(pawn, myLocation, maxRange, pc) then
        for mesh in pairs(meshes) do
          local state = W.Meshes[mesh]
          if state then
            restore(mesh, state)
            W.Meshes[mesh] = nil
          end
        end
        W.Pawns[pawn] = nil
      end
    end
  end

  local apply = function(mesh, pawn, seen)
    if not valid(mesh) or seen[mesh] then
      return
    end
    seen[mesh] = true
    local original = W.Meshes[mesh]
    if not original then
      original = {}
      for _, pair in ipairs(properties) do
        pcall(function()
          original[pair[2]] = mesh[pair[2]] == true
        end)
      end
      W.Meshes[mesh] = original
    end
    if original.Pawn and original.Pawn ~= pawn then
      local old = W.Pawns[original.Pawn]
      if old then
        old[mesh] = nil
        if next(old) == nil then
          W.Pawns[original.Pawn] = nil
        end
      end
    end
    original.Pawn = pawn
    local owned = W.Pawns[pawn]
    if not owned then
      owned = {}
      W.Pawns[pawn] = owned
    end
    owned[mesh] = true
    for _, call in ipairs(colorCalls) do
      local ok, err = pcall(invoke, mesh, call)
      if not ok then
        F.Error("Wall." .. call[1], err)
      end
    end
    W.Applied = W.Applied + 1
  end

  function W.Tick(now, me, pc)
    if not F.Settings.WallEnabled then
      return
    end
    now = now or F.Now()
    me = me or g_HackShooterVIP_ESPGetLocalCharacter()
    pc = pc or g_HackShooterVIP_ESPGetController()
    if not valid(me) or not valid(pc) then
      W.Stop()
      return
    end
    local maxRange = tonumber(_G.g_HackShooterVIP_HackShooterVIPShotESP.MaxRangeMeters) or 450.0
    if maxRange ~= maxRange or maxRange <= 0 or maxRange == math.huge then
      maxRange = 450.0
    end
    local myLocation = ESPShared.GetFrameRecord(me).Location
    if now < W.LastCleanup or now - W.LastCleanup >= W.CleanupInterval - 1.0E-6 then
      W.Cleanup(myLocation, maxRange, pc)
      W.LastCleanup = now
    end
    if now >= W.LastTick and now - W.LastTick < 0.299999 then
      return
    end
    W.LastTick = now
    local world = g_HackShooterVIP_ESPWorld()
    if world ~= W.ConsoleWorld then
      local ok = pcall(function()
        if not world or not UKismetSystemLibrary.ExecuteConsoleCommand then
          return
        end
        for _, command in ipairs({
          "r.EnableDrawDyeingColor 1",
          "r.CustomDepth 3",
          "r.IdeaOutline.Enable 1",
          "r.Highlight.Enable 1"
        }) do
          UKismetSystemLibrary.ExecuteConsoleCommand(world, command)
        end
      end)
      if ok and world then
        W.ConsoleWorld = world
      end
    end
    local pawns = ESPShared.GetFramePawns()
    if not pawns then
      return
    end
    local seen = {}
    local myTeam = me.TeamID or 0
    for _, pawn in pairs(pawns) do
      if valid(pawn) and pawn ~= me and pawn.TeamID ~= myTeam and relevant(pawn, myLocation, maxRange, pc) then
        pcall(function()
          apply(pawn.Mesh, pawn, seen)
        end)
        local avatar
        pcall(function()
          avatar = pawn.CharacterAvatarComp2_BP
          if not avatar and pawn.getAvatarComponent2 then
            avatar = pawn:getAvatarComponent2()
          end
        end)
        if avatar and avatar.GetMeshCompBySlot then
          for slot = 0, 7 do
            pcall(function()
              apply(avatar:GetMeshCompBySlot(slot), pawn, seen)
            end)
          end
        end
        for _, class in ipairs(classes) do
          pcall(function()
            if not pawn.GetComponentsByClass then
              return
            end
            local components = pawn:GetComponentsByClass(class)
            if components then
              for i = 0, components:Num() - 1 do
                apply(components:Get(i), pawn, seen)
              end
            end
          end)
        end
        pcall(function()
          local weapon = pawn.GetCurrentWeapon and pawn:GetCurrentWeapon()
          if valid(weapon) then
            apply(weapon.Mesh, pawn, seen)
          end
        end)
      end
    end
    for mesh, state in pairs(W.Meshes) do
      if not seen[mesh] then
        restore(mesh, state)
        W.Meshes[mesh] = nil
        local owned = W.Pawns[state.Pawn]
        if owned then
          owned[mesh] = nil
          if next(owned) == nil then
            W.Pawns[state.Pawn] = nil
          end
        end
      end
    end
  end

  function _G.StartWallhack()
    F.SetWall(true)
  end

  function _G.StopWallhack()
    F.SetWall(false)
  end
end
do
  local AimV2, AimGameplayStatics, AimMath, AimUI
  pcall(function()
    AimV2 = import("Vector2D")
  end)
  pcall(function()
    AimGameplayStatics = import("GameplayStatics")
  end)
  pcall(function()
    AimMath = import("KismetMathLibrary")
  end)
  pcall(function()
    AimUI = require("client.common.ui_util")
  end)
  _G.XthrlenConfig = _G.XthrlenConfig or {}
  _G.XthrlenState = _G.XthrlenState or {}
  _G.XthrlenState.CustomTextData = _G.XthrlenState.CustomTextData or {}
  _G.XthrlenConfig.AimTouchEnable = _G.LunarFeatures.Settings.AimEnabled
  _G.XthrlenConfig.AimTouchHipfire = true
  _G.XthrlenConfig.AimTouchScopeAll = true
  _G.XthrlenConfig.AimTouchHipVisCheck = true
  _G.XthrlenConfig.AimTouchScopeVisCheck = true
  _G.XthrlenConfig.AimTouchHipIgKnock = true
  _G.XthrlenConfig.AimTouchScopeIgKnock = true
  _G.XthrlenConfig.AimTouchHipIgBot = false
  _G.XthrlenConfig.AimTouchScopeIgBot = false
  _G.XthrlenConfig.AimTouchSG = false
  _G.XthrlenConfig.AimTouchSGAutoFire = false
  _G.XthrlenConfig.AimTouchScopeSniper = false
  _G.XthrlenConfig.AimTouchMortar = false
  _G.XthrlenConfig.EspFovCircle = false
  _G.XthrlenState.CustomTextData.AimTouchHipPrio = 1
  _G.XthrlenState.CustomTextData.AimTouchHipBone = 1
  _G.XthrlenState.CustomTextData.AimTouchHipCond = 1
  _G.XthrlenState.CustomTextData.AimTouchHipSpeed = _G.LunarFeatures.Settings.AimSpeed
  _G.XthrlenState.CustomTextData.AimTouchHipDist = 120
  _G.XthrlenState.CustomTextData.AimTouchHipFOV = 30
  _G.XthrlenState.CustomTextData.AimTouchScopePrio = 1
  _G.XthrlenState.CustomTextData.AimTouchScopeBone = (_G.LunarFeatures and _G.LunarFeatures.GodV2 and _G.LunarFeatures.GodV2.Data and _G.LunarFeatures.GodV2.Data.AimTouchScopeBone) or 2
  _G.XthrlenState.CustomTextData.AimTouchScopeCond = 1
  _G.XthrlenState.CustomTextData.AimTouchScopeSpeed = _G.LunarFeatures.Settings.AimSpeed
  _G.XthrlenState.CustomTextData.AimTouchScopeDist = 120
  _G.XthrlenState.CustomTextData.AimTouchScopeFOV = 30
  _G.XthrlenState.CustomTextData.AimTouchScopePred = 0
  _G.XthrlenState.offPitch = _G.XthrlenState.offPitch or 0
  _G.XthrlenState.offYaw = _G.XthrlenState.offYaw or 0
  local clampAngles = function(angles)
    if angles.Pitch > 180 then
      angles.Pitch = angles.Pitch - 360
    end
    if angles.Pitch < -180 then
      angles.Pitch = angles.Pitch + 360
    end
    if angles.Pitch < -75 then
      angles.Pitch = -75
    elseif angles.Pitch > 75 then
      angles.Pitch = 75
    end
    while -180 > angles.Yaw do
      angles.Yaw = angles.Yaw + 360
    end
    while 180 < angles.Yaw do
      angles.Yaw = angles.Yaw - 360
    end
    return angles
  end

  function _G.GetEnemyTargetsFromActors(radius)
    local result = {}
    local player = GameplayData.GetPlayerCharacter()
    if not (slua and slua.isValid) or not slua.isValid(player) then
      return result
    end
    local allCharacters = {}
    if GameplayData.GetAllPlayerCharacters then
      allCharacters = GameplayData.GetAllPlayerCharacters()
    elseif GameplayData.GameCharacters then
      for _, char in pairs(GameplayData.GameCharacters) do
        table.insert(allCharacters, char)
      end
    end
    local myTeam = player:GetTeamID()
    for _, actor in pairs(allCharacters) do
      if slua.isValid(actor) and actor ~= player and actor.GetTeamID and actor:IsAlive() and actor:GetTeamID() ~= myTeam then
        local dist = player:GetDistanceTo(actor)
        if radius >= dist then
          table.insert(result, actor)
        end
      end
    end
    return result
  end

  function _G.AimTouch()
    local ok, err = pcall(function()
      if not _G.XthrlenConfig.AimTouchEnable then
        return
      end
      local player = GameplayData.GetPlayerCharacter()
      if not (slua and slua.isValid) or not slua.isValid(player) then
        return
      end
      local pc = player:GetPlayerControllerSafety()
      if not (slua and slua.isValid) or not slua.isValid(pc) then
        return
      end
      local isFiring = player.bIsWeaponFiring
      local isADS = player.bIsGunADS
      if not isFiring then
        return
      end
      local weapon = player.WeaponManagerComponent and player.WeaponManagerComponent.CurrentWeaponReplicated
      if not weapon and type(player.GetCurrentShootWeapon) == "function" then
        weapon = player:GetCurrentShootWeapon()
      end
      if _G.LunarFeatures.Settings.MortarEnabled and weapon and weapon.MortarState == 2 then
        return
      end
      local isShotgun = false
      local isSniper = false
      local isMortar = false
      local currentAmmo = 1
      if slua.isValid(weapon) then
        local wID = type(weapon.GetWeaponID) == "function" and weapon:GetWeaponID() or 0
        local wName = type(weapon.GetWeaponName) == "function" and weapon:GetWeaponName() or ""
        local wLow = wName:lower()
        if (104000 <= wID and wID < 105000) or (1040000 <= wID and wID < 1050000) or wName:find("S686") or wName:find("S1897") or wName:find("S12") or wName:find("DBS") or wName:find("M1014") or wName:find("NS2000") or wLow:find("shotgun") then
          isShotgun = true
        end
        if not isShotgun and ((103000 <= wID and wID < 104000) or (1030000 <= wID and wID < 1040000) or wName:find("Kar98") or wName:find("M24") or wName:find("AWM") or wName:find("Mosin") or wName:find("Win94") or wName:find("AMR") or wName:find("SKS") or wName:find("SLR") or wName:find("Mini") or wName:find("Mk14") or wName:find("QBU") or wName:find("Mk12") or wName:find("VSS")) then
          isSniper = true
        end
        if wName:lower():find("mortar") or wName:lower():find("cối") then
          isMortar = true
        end
        if type(weapon.GetCurrentAmmo) == "function" then
          currentAmmo = weapon:GetCurrentAmmo()
        elseif weapon.ShootWeaponComponent and type(weapon.ShootWeaponComponent.GetCurrentAmmo) == "function" then
          currentAmmo = weapon.ShootWeaponComponent:GetCurrentAmmo()
        elseif weapon.CurrentAmmo ~= nil then
          currentAmmo = weapon.CurrentAmmo
        end
      end
      if _G.XthrlenState.IsAutoFiring then
        pcall(function()
          player.bIsWeaponFiring = false
          if type(player.SetIsWeaponFiring) == "function" then
            player:SetIsWeaponFiring(false)
          end
          if slua.isValid(pc) and type(pc.SetIsWeaponFiring) == "function" then
            pc:SetIsWeaponFiring(false)
          end
          local wepMgr = player.WeaponManagerComponent
          if slua.isValid(wepMgr) then
            wepMgr.bIsWeaponFiring = false
          end
        end)
        _G.XthrlenState.IsAutoFiring = false
      end
      if isShotgun and currentAmmo <= 0 then
        return
      end
      local cond = 2
      local prioMode = 1
      local boneIdx = 1
      local speedVal = 100
      local fovVal = 30
      local maxDistMeters = 100
      local useVisCheck = false
      local igKnock = false
      local igBot = false
      local predVal = 0
      if isMortar and _G.XthrlenConfig.AimTouchMortar then
        local isPlaced = false
        pcall(function()
          if weapon and weapon.MortarState == 2 then
            isPlaced = true
          end
        end)
        if not isPlaced then
          return
        end
        cond = 2
        prioMode = 1
        boneIdx = 4
        speedVal = 100
        fovVal = _G.XthrlenState.CustomTextData.AimTouchMortarFOV or 360
        maxDistMeters = 2000
        useVisCheck = false
        igKnock = false
        igBot = false
        predVal = _G.XthrlenState.CustomTextData.AimTouchMortarPred or 0
      elseif isShotgun and _G.XthrlenConfig.AimTouchSG then
        cond = _G.XthrlenState.CustomTextData.AimTouchSGCond or 1
        if _G.XthrlenConfig.AimTouchSGAutoFire then
          cond = 2
        end
        if cond == 1 and not isFiring then
          return
        end
        prioMode = _G.XthrlenState.CustomTextData.AimTouchSGPrio or 1
        boneIdx = _G.XthrlenState.CustomTextData.AimTouchSGBone or 2
        speedVal = _G.XthrlenState.CustomTextData.AimTouchSGSpeed or 80
        fovVal = _G.XthrlenState.CustomTextData.AimTouchSGFOV or 40
        maxDistMeters = _G.XthrlenState.CustomTextData.AimTouchSGDist or 30
        useVisCheck = _G.XthrlenConfig.AimTouchSGVisCheck
        igKnock = _G.XthrlenConfig.AimTouchSGIgKnock
        igBot = _G.XthrlenConfig.AimTouchSGIgBot
      elseif isADS then
        if isSniper and _G.XthrlenConfig.AimTouchScopeSniper then
          cond = _G.XthrlenState.CustomTextData.AimTouchSniperCond or 2
          if cond == 1 and not isFiring then
            return
          end
          prioMode = _G.XthrlenState.CustomTextData.AimTouchSniperPrio or 1
          boneIdx = _G.XthrlenState.CustomTextData.AimTouchSniperBone or 1
          speedVal = _G.XthrlenState.CustomTextData.AimTouchSniperSpeed or 30
          fovVal = _G.XthrlenState.CustomTextData.AimTouchSniperFOV or 20
          maxDistMeters = _G.XthrlenState.CustomTextData.AimTouchSniperDist or 400
          useVisCheck = _G.XthrlenConfig.AimTouchSniperVisCheck
          igKnock = _G.XthrlenConfig.AimTouchSniperIgKnock
          igBot = _G.XthrlenConfig.AimTouchSniperIgBot
          predVal = _G.XthrlenState.CustomTextData.AimTouchSniperPred or 0
        elseif _G.XthrlenConfig.AimTouchScopeAll then
          cond = _G.XthrlenState.CustomTextData.AimTouchScopeCond or 1
          if cond == 1 and not isFiring then
            return
          end
          prioMode = _G.XthrlenState.CustomTextData.AimTouchScopePrio or 1
          boneIdx = _G.XthrlenState.CustomTextData.AimTouchScopeBone or 2
          speedVal = _G.XthrlenState.CustomTextData.AimTouchScopeSpeed or 100
          fovVal = _G.XthrlenState.CustomTextData.AimTouchScopeFOV or 30
          maxDistMeters = _G.XthrlenState.CustomTextData.AimTouchScopeDist or 100
          useVisCheck = _G.XthrlenConfig.AimTouchScopeVisCheck
          igKnock = _G.XthrlenConfig.AimTouchScopeIgKnock
          igBot = _G.XthrlenConfig.AimTouchScopeIgBot
          predVal = _G.XthrlenState.CustomTextData.AimTouchScopePred or 0
        else
          return
        end
      else
        if not _G.XthrlenConfig.AimTouchHipfire then
          return
        end
        cond = _G.XthrlenState.CustomTextData.AimTouchHipCond or 1
        if cond == 1 and not isFiring then
          return
        end
        prioMode = _G.XthrlenState.CustomTextData.AimTouchHipPrio or 1
        boneIdx = 1
        speedVal = _G.XthrlenState.CustomTextData.AimTouchHipSpeed or 100
        fovVal = _G.XthrlenState.CustomTextData.AimTouchHipFOV or 30
        maxDistMeters = _G.XthrlenState.CustomTextData.AimTouchHipDist or 100
        useVisCheck = _G.XthrlenConfig.AimTouchHipVisCheck
        igKnock = _G.XthrlenConfig.AimTouchHipIgKnock
        igBot = _G.XthrlenConfig.AimTouchHipIgBot
      end
      local currentMaxDist = maxDistMeters * 100
      local enemies = _G.GetEnemyTargetsFromActors(currentMaxDist)
      if not enemies or #enemies == 0 then
        return
      end
      local FVector2D = AimV2
      local UGameplayStatics = AimGameplayStatics
      local KismetMathLibrary = AimMath
      if not (FVector2D and UGameplayStatics) or not KismetMathLibrary then
        return
      end
      local camManager = UGameplayStatics.GetPlayerCameraManager(pc, 0)
      if not slua.isValid(camManager) then
        return
      end
      local camLoc = camManager:GetCameraLocation()
      if not camLoc then
        return
      end
      local ui_util = AimUI
      if not ui_util then
        return
      end
      local viewportSize = ui_util.GetViewportSize()
      if not viewportSize then
        return
      end
      local centerX = viewportSize.X * 0.5
      local centerY = viewportSize.Y * 0.5
      local FOV_RADIUS = fovVal / 100.0 * (viewportSize.X / 2.0)
      local bestTarget
      local bestScore = 99999999
      boneIdx = (boneIdx == 2 and 2) or (boneIdx == 3 and 3) or (boneIdx == 4 and 4) or (boneIdx == 5 and 5) or 1
      local v1Candidates = (boneIdx == 2 and { "spine_03", "spine_02", "Spine_03", "Spine_02", "spine_01", "Spine_01" })
        or (boneIdx == 3 and { "spine_01", "spine_02", "Spine_01", "pelvis", "Pelvis" })
        or (boneIdx == 4 and { "pelvis", "Pelvis" })
        or (boneIdx == 5 and { "calf_l", "Calf_L", "calf_r", "Calf_R", "thigh_l", "Thigh_L", "thigh_r", "Thigh_R" })
        or { "head", "Head", "head_01", "neck_01" }
      local v1Zero = g_HackShooterVIP_ESPV3 and g_HackShooterVIP_ESPV3(0, 0, 0) or import("Vector")(0, 0, 0)
      local function v1MeshBone(mesh, bn)
        local p = nil
        pcall(function()
          local exists = true
          if type(mesh.DoesSocketExist) == "function" then
            exists = mesh:DoesSocketExist(bn)
          elseif type(mesh.GetBoneIndex) == "function" then
            exists = (tonumber(mesh:GetBoneIndex(bn)) or -1) >= 0
          end
          if exists ~= false then
            local loc = (type(mesh.GetSocketLocation) == "function" and mesh:GetSocketLocation(bn))
              or (type(mesh.GetBoneLocation) == "function" and mesh:GetBoneLocation(bn))
            if loc and (loc.X ~= 0 or loc.Y ~= 0 or loc.Z ~= 0) then
              local compLoc = type(mesh.K2_GetComponentLocation) == "function" and mesh:K2_GetComponentLocation() or nil
              if compLoc and math.abs(loc.X - compLoc.X) < 1.0 and math.abs(loc.Y - compLoc.Y) < 1.0 and math.abs(loc.Z - compLoc.Z) < 1.0 then
                return
              end
              p = { X = loc.X, Y = loc.Y, Z = loc.Z }
            end
          end
        end)
        return p
      end
      local function resolveV1Bone(actor)
        if not slua.isValid(actor) then return nil end
        local pos = nil
        local mesh = actor.Mesh
        if slua.isValid(mesh) then
          pcall(function()
            mesh.MeshComponentUpdateFlag = 0
            if type(mesh.RefreshBoneTransforms) == "function" then mesh:RefreshBoneTransforms() end
          end)
          for _, bn in ipairs(v1Candidates) do
            pos = v1MeshBone(mesh, bn)
            if pos then return pos end
          end
          if boneIdx ~= 1 then
            local hp = v1MeshBone(mesh, "head") or v1MeshBone(mesh, "Head")
            local pp = v1MeshBone(mesh, "pelvis") or v1MeshBone(mesh, "Pelvis")
            if hp and pp then
              local f = (boneIdx == 2 and 0.60) or (boneIdx == 3 and 0.30) or (boneIdx == 4 and 0.0) or -0.55
              return { X = pp.X + (hp.X - pp.X) * f, Y = pp.Y + (hp.Y - pp.Y) * f, Z = pp.Z + (hp.Z - pp.Z) * f }
            end
          end
        end
        for _, bn in ipairs(v1Candidates) do
          pcall(function()
            if type(actor.GetBonePos) == "function" then
              local p = actor:GetBonePos(bn, v1Zero)
              if p and (p.X ~= 0 or p.Y ~= 0 or p.Z ~= 0) then pos = { X = p.X, Y = p.Y, Z = p.Z } end
            end
          end)
          if pos then return pos end
        end
        pcall(function()
          if type(actor.K2_GetActorLocation) == "function" then
            local p = actor:K2_GetActorLocation()
            if p and (p.X ~= 0 or p.Y ~= 0 or p.Z ~= 0) then
              local zOff = (boneIdx == 1 and 55) or (boneIdx == 2 and 16) or (boneIdx == 3 and 0) or (boneIdx == 4 and -12) or (boneIdx == 5 and -52) or 0
              if actor.bIsProne == true then zOff = (boneIdx == 1 and 8) or 0 elseif actor.bIsCrouched == true then zOff = zOff * 0.55 end
              pos = { X = p.X, Y = p.Y, Z = p.Z + zOff }
            end
          end
        end)
        return pos
      end
      for i, target in ipairs(enemies) do
        if slua.isValid(target) then
          pcall(function()
            if slua.isValid(target.Mesh) then
              target.Mesh.MeshComponentUpdateFlag = 0
            end
          end)
          if not igKnock or target.HealthStatus ~= 1 then
            if igBot then
              local tIsBot = false
              if target.bIsAI == true or target.IsAI == true then
                tIsBot = true
              end
              local pState = target.PlayerState
              if slua.isValid(pState) and (pState.bIsABot or pState.bIsBot) then
                tIsBot = true
              end
              if tIsBot then
                goto lbl_902
              end
            end
            if useVisCheck then
              local curTime = _G.LunarFeatures.Now()
              local tId = type(target.GetUniqueID) == "function" and target:GetUniqueID() or tostring(target)
              _G.AimTouchVisCache = _G.AimTouchVisCache or {}
              if not _G.AimTouchVisCache[tId] or curTime < _G.AimTouchVisCache[tId].time or curTime - _G.AimTouchVisCache[tId].time > 0.2 then
                local isHidden = true
                pcall(function()
                  if pc:LineOfSightTo(target, camLoc, true) or pc:LineOfSightTo(target) then
                    isHidden = false
                  end
                end)
                _G.AimTouchVisCache[tId] = {hidden = isHidden, time = curTime}
              end
              if _G.AimTouchVisCache[tId].hidden then
                goto lbl_902
              end
            end
            local tPos = resolveV1Bone(target)
            if tPos and (tPos.X ~= 0 or tPos.Y ~= 0 or tPos.Z ~= 0) then
              local screen = FVector2D()
              local wPt = g_HackShooterVIP_ESPV3 and g_HackShooterVIP_ESPV3(tPos.X, tPos.Y, tPos.Z) or import("Vector")(tPos.X, tPos.Y, tPos.Z)
              local success, outScreen = pc:ProjectWorldLocationToScreen(wPt, screen, false)
              if outScreen then
                screen = outScreen
              end
              if success and not (screen.X <= 0) and not (screen.Y <= 0) then
                local dx = screen.X - centerX
                local dy = screen.Y - centerY
                local distScreen = math.sqrt(dx * dx + dy * dy)
                if not (FOV_RADIUS < distScreen) then
                  local currentScore = distScreen
                  if prioMode == 2 then
                    currentScore = player:GetDistanceTo(target)
                  elseif prioMode == 3 then
                    currentScore = target.Health or 100
                  elseif prioMode == 4 then
                    local hp = target.Health or 100
                    local maxhp = target.HealthMax or 100
                    if maxhp <= 0 then
                      maxhp = 100
                    end
                    currentScore = hp / maxhp
                  end
                  if bestScore > currentScore then
                    bestScore = currentScore
                    bestTarget = target
                  end
                end
              end
            end
          end
        end
        ::lbl_902::
      end
      local cache = _G.AimTouchVisCache
      local clock = _G.LunarFeatures.Now()
      if cache and (not _G.LunarFeatures.AimPruneDue or clock >= _G.LunarFeatures.AimPruneDue) then
        for key, entry in pairs(cache) do
          if clock < entry.time or 1 < clock - entry.time then
            cache[key] = nil
          end
        end
        _G.LunarFeatures.AimPruneDue = clock + 0.5
      end
      if not slua.isValid(bestTarget) then
        return
      end
      local finalBonePos = resolveV1Bone(bestTarget)
      if not finalBonePos or finalBonePos.X == 0 and finalBonePos.Y == 0 and finalBonePos.Z == 0 then
        return
      end
      local tVelocity
      pcall(function()
        if type(bestTarget.GetVelocity) == "function" then
          tVelocity = bestTarget:GetVelocity()
        end
      end)
      if not isMortar and 0 < predVal then
        pcall(function()
          local vel = nil
          local veh = bestTarget.CurrentVehicle
          if slua.isValid(veh) and veh.ReplicatedMovement and veh.ReplicatedMovement.LinearVelocity then
            vel = veh.ReplicatedMovement.LinearVelocity
          elseif type(bestTarget.GetVelocity) == "function" then
            vel = bestTarget:GetVelocity()
          end
          if vel and (vel.X ~= 0 or vel.Y ~= 0 or vel.Z ~= 0) then
            local bSpeed = 80000.0
            local wmc = player.WeaponManagerComponent
            local cwp = wmc and wmc.CurrentWeaponReplicated
            local swc = cwp and cwp.ShootWeaponComponent
            local swe = swc and swc.ShootWeaponEntityComponent
            if swe then
              local br = tonumber(swe.BulletFireSpeed or swe.BulletRange)
              if br and br > 1000 then bSpeed = br end
            end
            local distCm = player:GetDistanceTo(bestTarget)
            local ToF = (distCm / bSpeed) * (predVal / 50.0)
            finalBonePos.X = finalBonePos.X + vel.X * ToF
            finalBonePos.Y = finalBonePos.Y + vel.Y * ToF
            finalBonePos.Z = finalBonePos.Z + vel.Z * ToF
          end
        end)
      end
      if isADS and isFiring then
        local recV1 = tonumber(_G.LunarFeatures and _G.LunarFeatures.GodV2 and _G.LunarFeatures.GodV2.Data and _G.LunarFeatures.GodV2.Data.AimTouchScopeRecoil) or 0
        if recV1 > 0 then
          local distM = (player:GetDistanceTo(bestTarget) or 0) / 100.0
          finalBonePos.Z = finalBonePos.Z - distM * (recV1 / 50.0) * 1.25
        end
      end
      local v1TargetVec = g_HackShooterVIP_ESPV3 and g_HackShooterVIP_ESPV3(finalBonePos.X, finalBonePos.Y, finalBonePos.Z) or import("Vector")(finalBonePos.X, finalBonePos.Y, finalBonePos.Z)
      local rot = KismetMathLibrary.FindLookAtRotation(camLoc, v1TargetVec)
      if not rot then
        return
      end
      local currentRot = pc:GetControlRotation()
      if not currentRot then
        return
      end
      local baseRot = currentRot
      if isADS and type(camManager.GetCameraRotation) == "function" then
        local camRot = camManager:GetCameraRotation()
        if camRot then baseRot = camRot end
      end
      if not isADS then
        _G.XthrlenState.offPitch = 0
        _G.XthrlenState.offYaw = 0
      end
      local dPitch = rot.Pitch - baseRot.Pitch
      local dYaw = rot.Yaw - baseRot.Yaw
      if dPitch ~= dPitch or dYaw ~= dYaw or math.abs(dPitch) == math.huge or math.abs(dYaw) == math.huge then
        return
      end
      dPitch = (dPitch + 180) % 360 - 180
      dYaw = (dYaw + 180) % 360 - 180
      local now = _G.LunarFeatures.Now()
      local previous = _G.LunarFeatures.AimLastClock
      local dt = previous and math.max(0.001, math.min(0.05, now - previous)) or 0.011
      _G.LunarFeatures.AimLastClock = now
      local normalized = (_G.LunarFeatures.Clamp(speedVal, 100, 120, 100) - 100) / 20.0
      local strength = 0.02 + 0.48 * normalized * normalized
      local alpha = math.min(0.5, 1.0 - (1.0 - strength) ^ (dt / 0.011))
      local maxTurnRate = 10.0 + 35.0 * normalized
      _G.XthrlenState.offPitch = 0
      _G.XthrlenState.offYaw = 0
      local pitchStep, yawStep = dPitch * alpha, dYaw * alpha
      local stepLength = math.sqrt(pitchStep * pitchStep + yawStep * yawStep)
      local stepLimit = maxTurnRate * dt
      if stepLength > stepLimit then
        local scale = stepLimit / stepLength
        pitchStep = pitchStep * scale
        yawStep = yawStep * scale
      end
      local out = {
        Pitch = currentRot.Pitch + pitchStep,
        Yaw = currentRot.Yaw + yawStep,
        Roll = 0
      }
      out = clampAngles(out)
      pc:SetControlRotation(out, "AimTouch")
    end)
    if not ok then
      _G.LunarFeatures.Error("Aim", err)
    end
  end

  _G.LunarFeatures.Aim = {
    Tick = _G.AimTouch
  }
end
do
  local F = _G.LunarFeatures
  local MathLib, Layout, HealthStates, PawnStates
  pcall(function()
    MathLib = import("KismetMathLibrary")
  end)
  pcall(function()
    Layout = import("WidgetLayoutLibrary")
  end)
  pcall(function()
    HealthStates = import("ECharacterHealthStatus")
  end)
  pcall(function()
    PawnStates = import("EPawnState")
  end)
  local finite = function(v)
    return type(v) == "number" and v == v and v > -math.huge and v < math.huge
  end
  local get = function(obj, key)
    if not obj then
      return nil
    end
    local ok, v = pcall(function()
      return obj[key]
    end)
    if ok then
      return v
    end
  end
  local call = function(obj, key, ...)
    local method = get(obj, key)
    if type(method) ~= "function" then
      return nil
    end
    local ok, v = pcall(method, obj, ...)
    if ok then
      return v
    end
  end
  local valid = function(obj)
    return obj and g_HackShooterVIP_ESPValid(obj)
  end
  local pos = function(v)
    if v and finite(v.X) and finite(v.Y) and finite(v.Z) then
      return {
        X = v.X,
        Y = v.Y,
        Z = v.Z
      }
    end
  end
  local nativeVector = function(v)
    return g_HackShooterVIP_ESPV3(v.X, v.Y, v.Z)
  end
  local team = function(actor)
    local id = call(actor, "GetTeamID") or get(actor, "TeamID")
    if id == nil then
      local state = call(actor, "GetPlayerStateSafety")
      id = call(state, "GetTeamID") or get(state, "TeamID")
    end
    return id
  end
  local dead = function(actor)
    if not valid(actor) then
      return true
    end
    local hp = call(actor, "GetHealth") or get(actor, "Health") or get(actor, "HP")
    if finite(hp) and hp <= 0 then
      return true
    end
    if get(actor, "bIsDead") == true or get(actor, "bDead") == true or get(actor, "bIsDeadFlag") == true then
      return true
    end
    if HealthStates and HealthStates.FinishedLastBreath ~= nil and get(actor, "HealthStatus") == HealthStates.FinishedLastBreath then
      return true
    end
    if PawnStates and PawnStates.Dead ~= nil and call(actor, "HasPawnState", PawnStates.Dead) == true then
      return true
    end
    return false
  end
  local weapon = function(player)
    local w = call(player, "GetCurrentWeapon") or get(player, "CurrentWeapon")
    if not valid(w) then
      local wm = get(player, "WeaponManagerComponent")
      w = get(wm, "CurrentWeaponReplicated") or get(wm, "CurrentWeapon")
    end
    return valid(w) and w or nil
  end
  local kind = function(w)
    local name = call(w, "GetWeaponName")
    if type(name) ~= "string" or not name:find("%S") then
      return "unknown"
    end
    name = name:lower()
    if name:find("mortar", 1, true) or name:find("cối", 1, true) or name:find("cỐi", 1, true) then
      return "mortar"
    end
    return "other"
  end
  local context = function()
    local pc = g_HackShooterVIP_ESPGetController()
    local player = g_HackShooterVIP_ESPGetLocalCharacter()
    if valid(pc) and not dead(player) then
      return g_HackShooterVIP_ESPWorld(), pc, player, weapon(player)
    end
  end
  local pelvis = function(actor)
    local boneIdx = (F.GodV2 and F.GodV2.Data and tonumber(F.GodV2.Data.AimTouchScopeBone))
      or tonumber(F.Settings and F.Settings.AimTarget) or 2
    local cands = (boneIdx == 1 and { "head", "Head", "head_01", "neck_01" })
      or (boneIdx == 2 and { "spine_03", "spine_02", "Spine_03", "Spine_02", "spine_01", "Spine_01" })
      or (boneIdx == 3 and { "spine_01", "spine_02", "Spine_01", "pelvis", "Pelvis" })
      or (boneIdx == 4 and { "pelvis", "Pelvis" })
      or { "calf_l", "Calf_L", "calf_r", "Calf_R", "thigh_l", "Thigh_L", "pelvis" }
    local zero = { X = 0, Y = 0, Z = 0 }
    local mesh = get(actor, "Mesh")
    local function usable(v)
      local q = pos(v)
      if q and (q.X ~= 0 or q.Y ~= 0 or q.Z ~= 0) then return q end
      return nil
    end
    local function meshBone(bn)
      if not valid(mesh) then return nil end
      local exists = true
      if type(mesh.DoesSocketExist) == "function" then
        exists = call(mesh, "DoesSocketExist", bn)
      elseif type(mesh.GetBoneIndex) == "function" then
        local idx = tonumber(call(mesh, "GetBoneIndex", bn))
        exists = idx ~= nil and idx >= 0
      end
      if exists == false then return nil end
      local p = usable(call(mesh, "GetSocketLocation", bn)) or usable(call(mesh, "GetBoneLocation", bn))
      if p then
        local cl = usable(call(mesh, "K2_GetComponentLocation"))
        if cl and math.abs(p.X - cl.X) < 1.0 and math.abs(p.Y - cl.Y) < 1.0 and math.abs(p.Z - cl.Z) < 1.0 then
          return nil
        end
      end
      return p
    end
    if valid(mesh) then
      pcall(function() mesh.MeshComponentUpdateFlag = 0 end)
      for _, bn in ipairs(cands) do
        local p = meshBone(bn)
        if p then return p end
      end
      if boneIdx ~= 1 then
        local hp = meshBone("head") or meshBone("Head")
        local pp = meshBone("pelvis") or meshBone("Pelvis")
        if hp and pp then
          local f = (boneIdx == 2 and 0.60) or (boneIdx == 3 and 0.30) or (boneIdx == 4 and 0.0) or -0.55
          return { X = pp.X + (hp.X - pp.X) * f, Y = pp.Y + (hp.Y - pp.Y) * f, Z = pp.Z + (hp.Z - pp.Z) * f }
        end
      end
    end
    for _, bn in ipairs(cands) do
      local p = usable(call(actor, "GetBonePos", bn, zero)) or usable(call(actor, "GetSocketLocation", bn))
      if p then return p end
    end
    local base = usable(call(actor, "K2_GetActorLocation"))
    if base then
      local zOff = (boneIdx == 1 and 55) or (boneIdx == 2 and 16) or (boneIdx == 3 and 0) or (boneIdx == 4 and -12) or -52
      return { X = base.X, Y = base.Y, Z = base.Z + zOff }
    end
    return base
  end
  local allPlayers = function()
    local list
    pcall(function()
      if GameplayData.GetAllPlayerCharacters then
        list = GameplayData.GetAllPlayerCharacters()
      end
    end)
    return type(list) == "table" and list or {}
  end
  local viewport = function(pc)
    local w, h = g_HackShooterVIP_ESPViewport(pc)
    if not (finite(w) and not (w <= 0) and finite(h)) or h <= 0 then
      return 1920, 1080
    end
    return w, h
  end
  local project = function(pc, p)
    local screen = FVector2D(0, 0)
    local ok, yes, outS = pcall(function()
      return pc:ProjectWorldLocationToScreen(nativeVector(p), screen, false)
    end)
    if outS then screen = outS end
    if ok and (yes == true or yes == 1) and finite(screen.X) and finite(screen.Y) then
      return screen.X, screen.Y
    end
  end
  local camera = function(pc, player, fallback)
    local cm = call(pc, "GetPlayerCameraManager")
    if not valid(cm) then
      pcall(function()
        cm = GameplayStaticsESP.GetPlayerCameraManager(pc, 0)
      end)
    end
    return pos(call(cm, "GetCameraLocation")) or fallback or pos(call(player, "K2_GetActorLocation"))
  end
  local rotation = function(pc, target, source)
    if not (target and finite(target.Pitch) and finite(target.Yaw)) or not finite(target.Roll) then
      return false
    end
    local current = call(pc, "GetControlRotation")
    if current and finite(current.Pitch) and finite(current.Yaw) and finite(current.Roll or 0) and math.abs((target.Pitch - current.Pitch + 180) % 360 - 180) < 1.0E-5 and math.abs((target.Yaw - current.Yaw + 180) % 360 - 180) < 1.0E-5 and math.abs(target.Roll - (current.Roll or 0)) < 1.0E-5 then
      return true
    end
    local ok, accepted = pcall(function()
      return pc:SetControlRotation(target, source)
    end)
    if not ok then
      F.Error(source, accepted)
    end
    return ok and accepted ~= false
  end
  local pending = _G.__LunarAim2RestorePending or {}
  _G.__LunarAim2RestorePending = pending
  local A = {
    Target = nil,
    Enabled = false,
    Due = 0,
    LastTime = nil,
    Records = pending,
    RestoreErrors = {}
  }
  F.Aim2 = A
  local fields = {
    "RecoilKickADS",
    "GameDeviationFactor",
    "GameDeviationAccuracy"
  }
  local restore = function()
    for obj, record in pairs(A.Records) do
      if not valid(obj) then
        A.Records[obj] = nil
        A.RestoreErrors[obj] = nil
      else
        for key, value in pairs(record) do
          local ok, err = true
          if get(obj, key) ~= value then
            ok, err = pcall(function()
              obj[key] = value
            end)
          end
          if ok and get(obj, key) == value then
            record[key] = nil
          elseif not A.RestoreErrors[obj] or not A.RestoreErrors[obj][key] then
            A.RestoreErrors[obj] = A.RestoreErrors[obj] or {}
            A.RestoreErrors[obj][key] = true
            F.Error("Aim2.Restore." .. key, err or "native field did not accept restoration")
          end
        end
        if next(record) == nil then
          A.Records[obj] = nil
          A.RestoreErrors[obj] = nil
        end
      end
    end
  end

  function A.Stop()
    restore()
    A.Target = nil
    A.Enabled = false
    A.LastTime = nil
    A.World = nil
    A.PC = nil
    A.Player = nil
    A.Weapon = nil
    A.Entity = nil
    A.Due = 0
    A.Unsupported = nil
    A.ApplyFailed = nil
  end

  function A.NextInterval(now)
    if not F.Settings.Aim2Enabled then
      return 0.5
    end
    return math.max(0.001, A.Due - (finite(now) and now or F.Now()))
  end

  local hard = function(entity)
    if not valid(entity) then
      return
    end
    local record = A.Records[entity]
    if not record then
      record = {}
      A.Records[entity] = record
    end
    for _, key in ipairs(fields) do
      local current = get(entity, key)
      if finite(current) then
        if record[key] == nil then
          record[key] = current
        end
        if current ~= 0.01 then
          local ok, err = pcall(function()
            entity[key] = 0.01
          end)
          if not ok and (not A.ApplyFailed or not A.ApplyFailed[key]) then
            A.ApplyFailed = A.ApplyFailed or {}
            A.ApplyFailed[key] = true
            F.Error("Aim2.Apply." .. key, err)
          end
        end
      elseif not A.Unsupported or not A.Unsupported[key] then
        A.Unsupported = A.Unsupported or {}
        A.Unsupported[key] = true
        F.Error("Aim2.Unsupported", key .. " is unreadable; left unchanged")
      end
    end
  end

  function A.Tick(now)
    now = finite(now) and now or F.Now()
    if not F.Settings.Aim2Enabled then
      if A.Player or next(A.Records) then
        A.Stop()
      end
      return false
    end
    local world, pc, player, w = context()
    if not (world and w) or kind(w) == "mortar" then
      A.Stop()
      A.Due = now + 0.5
      return false
    end
    local entity = get(w, "ShootWeaponEntityComp")
    if A.World ~= world or A.PC ~= pc or A.Player ~= player or A.Weapon ~= w or A.Entity ~= entity then
      A.Stop()
      A.World = world
      A.PC = pc
      A.Player = player
      A.Weapon = w
      A.Entity = entity
    end
    if now < A.Due - 1.0E-6 and (not A.LastTime or now >= A.LastTime) then
      return false
    end
    local dt = A.LastTime and now - A.LastTime or 0.5
    if not finite(dt) or dt <= 0 then
      dt = 0.5
    end
    A.LastTime = now
    A.Due = now + 0.5
    hard(entity)
    if get(player, "bIsWeaponAiming") ~= true then
      A.Target = nil
      A.Enabled = false
      A.Due = now + 0.2
      return false
    end
    if not MathLib or not MathLib.FindLookAtRotation then
      return false
    end
    local myTeam = team(player)
    if myTeam == nil then
      return false
    end
    local width, height = viewport(pc)
    local scale = 1
    pcall(function()
      if Layout and Layout.GetViewportScale then
        local s = Layout.GetViewportScale(pc)
        if finite(s) and 0 < s then
          scale = s
        end
      end
    end)
    local rx, ry = 105 * scale, 105 * scale
    local best, bestScore = nil, math.huge
    for _, enemy in pairs(allPlayers()) do
      if enemy ~= player and not dead(enemy) then
        local enemyTeam = team(enemy)
        if enemyTeam ~= nil and tostring(enemyTeam) ~= tostring(myTeam) then
          local p = pelvis(enemy)
          if p then
            local x, y = project(pc, p)
            if x and 0 <= x and 0 <= y and width >= x and height >= y then
              local dx, dy = (x - width / 2) / rx, (y - height / 2) / ry
              local score = dx * dx + dy * dy
              if finite(score) and score <= 1 and bestScore > score then
                best, bestScore = enemy, score
              end
            end
          end
        end
      end
    end
    A.Target = best
    A.Enabled = best ~= nil
    if not best then
      return false
    end
    local loc, p = camera(pc, player), pelvis(best)
    if not loc or not p then
      return false
    end
    local desired = MathLib.FindLookAtRotation(nativeVector(loc), nativeVector(p))
    local current = call(pc, "GetControlRotation")
    if not (desired and current and finite(desired.Pitch) and finite(desired.Yaw) and finite(current.Pitch)) or not finite(current.Yaw) then
      return false
    end
    local dp, dy = (desired.Pitch - current.Pitch + 180) % 360 - 180, (desired.Yaw - current.Yaw + 180) % 360 - 180
    local dist = math.sqrt(dp * dp + dy * dy)
    local step = 90 * math.min(dt, 0.5)
    local fraction = dist > step and step / dist or 1
    local final = {
      Pitch = current.Pitch + dp * fraction,
      Yaw = current.Yaw + dy * fraction,
      Roll = current.Roll or 0
    }
    local w2, pc2, p2, wCurrent = context()
    if not F.Settings.Aim2Enabled or world ~= w2 or pc ~= pc2 or player ~= p2 or w ~= wCurrent or get(player, "bIsWeaponAiming") ~= true or dead(best) then
      A.Stop()
      return false
    end
    return rotation(pc, final, "CircleAim")
  end

  local M = {
    Target = nil,
    Candidates = {},
    ScanDue = 0,
    Due = 0,
    LastTime = nil,
    Status = "inactive",
    ActivePlaced = false
  }
  F.Mortar = M

  function M.Stop()
    M.Target = nil
    M.Candidates = {}
    M.ScanDue = 0
    M.Due = 0
    M.LastTime = nil
    M.World = nil
    M.PC = nil
    M.Player = nil
    M.Weapon = nil
    M.ActivePlaced = false
    M.Status = "inactive"
  end

  local distance = function(player, target)
    local d = call(player, "GetDistanceTo", target)
    if finite(d) and 0 <= d then
      return d
    end
    local a, b = pos(call(player, "K2_GetActorLocation")), pos(call(target, "K2_GetActorLocation"))
    if a and b then
      local dx, dy, dz = a.X - b.X, a.Y - b.Y, a.Z - b.Z
      d = math.sqrt(dx * dx + dy * dy + dz * dz)
      if finite(d) then
        return d
      end
    end
  end
  local enemy = function(player, target)
    if target == player or dead(target) then
      return false
    end
    local mine, theirs = team(player), team(target)
    if mine ~= nil and theirs ~= nil and tostring(mine) == tostring(theirs) then
      return false
    end
    local d = distance(player, target)
    return finite(d) and d <= 200000
  end
  local trajectory = function(launch, V, G, target)
    if not (pos(launch) and pos(target) and finite(V) and not (V <= 0) and finite(G)) or G <= 0 then
      return false, 45, 0, 0
    end
    local dx = math.max(500, math.sqrt((target.X - launch.X) ^ 2 + (target.Y - launch.Y) ^ 2) - 80)
    local dy = target.Z - launch.Z
    local minVSq = G * (dy + math.sqrt(dx * dx + dy * dy))
    if not finite(dx) or not finite(minVSq) then
      return false, 45, 0, 0
    end
    if minVSq > V * V then
      V = math.sqrt(math.max(0, minVSq)) + 100
    end
    local v2 = V * V
    local root = v2 * v2 - G * (G * dx * dx + 2 * dy * v2)
    if not finite(root) or root < 0 then
      return false, 45, 0, dx
    end
    local rad = math.atan((v2 + math.sqrt(root)) / (G * dx))
    local deg, tof = math.deg(rad), dx / (V * math.cos(rad))
    if finite(deg) and finite(tof) and 0 < tof and 35 <= deg and deg <= 89.5 then
      return true, deg, tof, dx
    end
    return false, 45, 0, dx
  end
  local solve = function(launch, target)
    local okN, aN, tN, dN = trajectory(launch, 9070, 2744, target)
    local okF, aF, tF, dF = trajectory(launch, 12520, 3920, target)
    local okU, aU, tU, dU = trajectory(launch, 16800, 4410, target)
    if okN and dN <= 25000 then
      return true, aN, tN, dN
    end
    if okF and dF <= 40000 then
      return true, aF, tF, dF
    end
    if okU then
      return true, aU, tU, dU
    end
    if okN then
      return true, aN, tN, dN
    end
    return false, 45, 0, dN
  end
  M.SolveTrajectory = solve
  local predict = function(target, base, launch)
    local velocity = call(target, "GetVelocity")
    if not (velocity and finite(velocity.X) and finite(velocity.Y)) or math.abs(velocity.X) + math.abs(velocity.Y) < 0.01 then
      return base
    end
    local predicted = {
      X = base.X,
      Y = base.Y,
      Z = base.Z
    }
    local fallback
    for _ = 1, 2 do
      local ok, a, tof, d = solve(launch, predicted)
      if not ok then
        break
      end
      fallback = {
        ok,
        a,
        tof,
        d
      }
      if tof <= 0 or 15 < tof then
        break
      end
      predicted.X = base.X + velocity.X * tof
      predicted.Y = base.Y + velocity.Y * tof
      if not pos(predicted) then
        return base
      end
    end
    return predicted, fallback
  end

  function M.NextInterval(now)
    if not F.Settings.MortarEnabled then
      return 0.5
    end
    return math.max(0.001, M.Due - (finite(now) and now or F.Now()))
  end

  function M.Tick(now)
    now = finite(now) and now or F.Now()
    if not F.Settings.MortarEnabled then
      if M.Player then
        M.Stop()
      end
      return false
    end
    local world, pc, player, w = context()
    if not (world and w) or kind(w) ~= "mortar" or get(w, "MortarState") ~= 2 then
      M.Stop()
      M.Status = "not_placed_mortar"
      M.Due = now + 0.5
      return false
    end
    if M.World ~= world or M.PC ~= pc or M.Player ~= player or M.Weapon ~= w then
      M.Stop()
      M.World = world
      M.PC = pc
      M.Player = player
      M.Weapon = w
    end
    if now < M.Due - 1.0E-6 and (not M.LastTime or now >= M.LastTime) then
      return false
    end
    M.LastTime = now
    M.Due = now + 0.5
    M.ActivePlaced = true
    M.Status = "targeting"
    if not enemy(player, M.Target) then
      M.Target = nil
      if now >= M.ScanDue then
        M.Candidates = allPlayers()
        M.ScanDue = now + 0.25
      end
      local width, height = viewport(pc)
      local best, score = nil, math.huge
      for _, target in pairs(M.Candidates) do
        if enemy(player, target) then
          local p = pelvis(target)
          if p then
            local x, y = project(pc, p)
            if x and 0 < x and 0 < y then
              local dx, dy = x - width / 2, y - height / 2
              local d = dx * dx + dy * dy
              if finite(d) and score > d and d <= (3.6 * width / 2) ^ 2 then
                best, score = target, d
              end
            end
          end
        end
      end
      M.Target = best
    end
    local target = M.Target
    if not target then
      M.Status = "no_target"
      return false
    end
    local base, launch = pelvis(target), pos(call(player, "K2_GetActorLocation"))
    if not base or not launch then
      M.Status = "position_unavailable"
      return false
    end
    launch.Z = launch.Z + 50
    local predicted, fallback = predict(target, base, launch)
    local ok, angle, tof = solve(launch, predicted)
    if not ok and fallback then
      ok, angle, tof = fallback[1], fallback[2], fallback[3]
    end
    if not (ok and finite(tof)) or not finite(angle) then
      M.Status = "unreachable"
      return false
    end
    if not MathLib or not MathLib.FindLookAtRotation then
      M.Status = "math_unavailable"
      return false
    end
    local desired = MathLib.FindLookAtRotation(nativeVector(camera(pc, player, launch)), nativeVector(predicted))
    local current = call(pc, "GetControlRotation")
    if not (desired and current and finite(desired.Yaw) and finite(current.Pitch)) or not finite(current.Yaw) then
      return false
    end
    local pitch = (angle - 45) / 43 * 90 - 60
    local dp, dy = (pitch - current.Pitch + 180) % 360 - 180, (desired.Yaw - current.Yaw + 180) % 360 - 180
    local final = {
      Pitch = current.Pitch + dp,
      Yaw = current.Yaw + dy,
      Roll = 0
    }
    local world2, pc2, player2, w2 = context()
    if not F.Settings.MortarEnabled or world2 ~= world or pc2 ~= pc or player2 ~= player or w2 ~= w or get(w, "MortarState") ~= 2 or not enemy(player, target) then
      M.Stop()
      return false
    end
    local accepted = rotation(pc, final, "MortarAim")
    M.Status = accepted and "rotation_call_accepted" or "rotation_failed"
    return accepted
  end
end
do
  local F = _G.LunarFeatures
  local checked = function(fn, area, ...)
    local ok, err = pcall(fn, ...)
    if not ok then
      F.Error(area, err)
    end
  end
  _G.g_HackShooterX_ESPValid = g_HackShooterVIP_ESPValid
  _G.g_HackShooterX_ESPWorld = g_HackShooterVIP_ESPWorld
  _G.g_HackShooterX_ESPGetLocalCharacter = g_HackShooterVIP_ESPGetLocalCharacter
  _G.g_HackShooterX_ESPGetTeamID = g_HackShooterVIP_ESPGetTeamID
  do
    local F = _G.LunarFeatures
    local R = {
      Version = "Lunar.AutoHeadshot.Map.R1",
      Enabled = false,
      Stopped = false,
      Pending = false,
      Interval = 1.0,
      Budget = 4,
      MaxBones = 256,
      Due = 0,
      MaxWrites = 64,
      Records = {},
      Retired = {},
      Queue = {},
      Cursor = 1,
      RetireCursor = 1,
      BoneCache = setmetatable({}, {__mode = "k"}),
      Unsupported = {},
      Stats = {
        Pumps = 0,
        Scans = 0,
        Discovered = 0,
        Changed = 0,
        Rebuilds = 0,
        Restored = 0,
        Conflicts = 0,
        Errors = 0,
        Complete = 0,
        BoneReads = 0,
        DestroyedRecords = 0
      }
    }
    F.AutoHeadshot = R
    local read = function(o, k)
      if o == nil then
        return nil
      end
      local ok, v = pcall(function()
        return o[k]
      end)
      if ok then
        return v
      end
    end
    local invoke = function(o, k, ...)
      local f = read(o, k)
      if type(f) ~= "function" then
        return false, nil
      end
      local ok, value, extra = pcall(f, o, ...)
      if ok and value == false then
        return false, "native method returned false"
      end
      return ok, value, extra
    end
    local valid = function(o)
      if o == nil then
        return false
      end
      local ok, v = pcall(g_HackShooterX_ESPValid, o)
      return ok and v == true
    end
    local isWanted = function()
      return F.Settings.AutoHeadshotEnabled == true and not F.Token.Stopped and not _G._MOD_EXPIRED
    end
    local unsupported = function(reason)
      R.Unsupported[reason] = (R.Unsupported[reason] or 0) + 1
      R.LastUnsupported = reason
    end
    local fault = function(where, why)
      R.Stats.Errors = R.Stats.Errors + 1
      R.LastError = where .. ": " .. tostring(why)
    end
    R.Priors = {}
    for _, key in ipairs({
      "LunarAllBoneRuntime",
      "LunarHeadshotRuntime"
    }) do
      local prior = rawget(_G, key)
      if prior and prior ~= R then
        local cleanup = read(prior, "Cleanup")
        if type(cleanup) == "function" then
          local ok, result = pcall(cleanup, true)
          if not ok or result == false then
            R.Priors[#R.Priors + 1] = {Runtime = prior, Cleanup = cleanup}
          end
        else
          R.Priors[#R.Priors + 1] = {Runtime = prior}
          unsupported("prior cleanup API unavailable")
        end
      end
    end
    local priorCleanup = function()
      local now = F.Now()
      for i = #R.Priors, 1, -1 do
        local p = R.Priors[i]
        p.FirstTry = p.FirstTry or now
        local done = false
        if type(p.Cleanup) == "function" then
          local ok, result = pcall(p.Cleanup, true)
          done = ok and result ~= false
        end
        if done or now - p.FirstTry >= 2.0 then
          table.remove(R.Priors, i)
        end
      end
      return #R.Priors == 0
    end
    local head, parts
    local readyEnum = function()
      if head ~= nil then
        return true
      end
      if parts == nil then
        local ok, value = pcall(import, "EAvatarDamagePosition")
        if ok then
          parts = value
        end
      end
      local value = read(parts, "BigHead")
      if type(value) == "number" and value == value then
        head = value
        R.Head = head
        return true
      end
      unsupported("BigHead enum unavailable")
      return false
    end
    readyEnum()
    local world = function()
      return g_HackShooterX_ESPWorld()
    end
    local localPlayer = function()
      return g_HackShooterahsanyt_ESPGetLocalCharacter()
    end
    local enemy = function(actor, player)
      if not (valid(actor) and valid(player)) or actor == player then
        return false
      end
      local a, b = g_HackShooterahsanyt_ESPGetTeamID(actor), g_HackShooterahsanyt_ESPGetTeamID(player)
      if a == nil or b == nil or tostring(a) == tostring(b) then
        return false
      end
      local frame = ESPShared.GetFrameRecord(actor)
      if not (frame and frame.Alive) or frame.LifeState == "knocked" then
        return false
      end
      return not ESPShared.Events or not ESPShared.Events.Visible or ESPShared.Events.Visible(actor, frame)
    end
    local snapshot = function(map)
      local ok, keys = invoke(map, "GetKeys")
      if not ok or keys == nil then
        local result, count = {}, 0
        local iterated, why = pcall(function()
          for key, value in pairs(map) do
            count = count + 1
            if 4096 < count or type(key) ~= "string" or key == "" or type(value) ~= "number" or value ~= value then
              error("native map iteration unavailable")
            end
            result[key] = {Value = value}
          end
        end)
        if not iterated then
          return nil, why
        end
        return result
      end
      local got, n = invoke(keys, "Num")
      if not got or type(n) ~= "number" or n < 0 or 4096 < n or n % 1 ~= 0 then
        return nil, "map key count unavailable"
      end
      local result = {}
      for i = 0, n - 1 do
        local found, key = invoke(keys, "Get", i)
        if not found or type(key) ~= "string" or key == "" then
          return nil, "map key unreadable"
        end
        local fetched, value = invoke(map, "Get", key)
        if not fetched then
          return nil, "map value unreadable"
        end
        result[key] = {Value = value}
      end
      return result
    end
    local bones = function(mesh, asset)
      local cached = R.BoneCache[mesh]
      if cached and cached.Asset == asset then
        return cached.Names
      end
      local ok, n = invoke(mesh, "GetNumBones")
      if not ok or type(n) ~= "number" or n % 1 ~= 0 or n < 1 then
        return nil, "skeleton bone count unavailable"
      end
      if n > R.MaxBones then
        return nil, "skeleton exceeds bone cap"
      end
      local names, seen = {}, {}
      for i = 0, n - 1 do
        local got, name = invoke(mesh, "GetBoneName", i)
        R.Stats.BoneReads = R.Stats.BoneReads + 1
        if not got or type(name) ~= "string" or name == "" or name == "None" or seen[name] then
          return nil, "complete skeleton names unavailable"
        end
        names[#names + 1] = name
        seen[name] = true
      end
      R.BoneCache[mesh] = {Asset = asset, Names = names}
      R.Stats.Discovered = R.Stats.Discovered + #names
      return names
    end
    local pose = function(actor)
      local ok, v = invoke(actor, "GetCharacterPoseType")
      if ok and v ~= nil then
        return v
      end
    end
    local rebuild = function(record)
      if not (valid(record.Actor) and valid(record.Component)) or read(record.Actor, "NewHitBodyPosMap") ~= record.Map or read(record.Actor, "PartHitComponent") ~= record.Component then
        return true
      end
      local p = pose(record.Actor)
      if p == nil then
        return false, "pose unavailable"
      end
      local ok, why = invoke(record.Component, "InitBodyBoneMap", p)
      if not ok then
        return false, why or "InitBodyBoneMap unavailable"
      end
      record.Pose = p
      R.Stats.Rebuilds = R.Stats.Rebuilds + 1
      return true
    end
    local restore = function(record)
      if not valid(record.Actor) or read(record.Actor, "NewHitBodyPosMap") ~= record.Map then
        for _, entry in pairs(record.Entries) do
          entry.Owned = false
        end
        R.Stats.DestroyedRecords = R.Stats.DestroyedRecords + 1
        return true
      end
      local current, why = snapshot(record.Map)
      if not current then
        return false, why
      end
      local changed = {}
      local complete = true
      for key, entry in pairs(record.Entries) do
        if entry.Owned then
          local value = current[key]
          if value and value.Value == head then
            if R.WritesLeft <= 0 then
              complete = false
              why = why or "write_budget_pending"
            else
              R.WritesLeft = R.WritesLeft - 1
              local ok, reason
              if entry.Present then
                ok, reason = invoke(record.Map, "Add", key, entry.Value)
              else
                ok, reason = invoke(record.Map, "Remove", key)
              end
              changed[key] = entry
              if not ok then
                complete = false
                why = reason
              end
            end
          else
            entry.Owned = false
            R.Stats.Conflicts = R.Stats.Conflicts + 1
          end
        end
      end
      if next(changed) then
        local after, reason = snapshot(record.Map)
        if not after then
          return false, reason
        end
        for key, entry in pairs(changed) do
          local item = after[key]
          local restored = entry.Present and item and item.Value == entry.Value or not entry.Present and not item
          if restored then
            entry.Owned = false
            R.Stats.Restored = R.Stats.Restored + 1
          else
            complete = false
            why = why or "restore read-back rejected"
          end
        end
      end
      for _, entry in pairs(record.Entries) do
        if entry.Owned then
          return false, why or "write_budget_pending"
        end
      end
      return rebuild(record)
    end
    local retire = function(actor)
      local record = R.Records[actor]
      if record then
        R.Records[actor] = nil
        record.Retired = true
        R.Retired[#R.Retired + 1] = record
      end
    end
    local retireAll = function()
      for actor in pairs(R.Records) do
        retire(actor)
      end
      R.Queue = {}
      R.Cursor = 1
      R.BoneCache = setmetatable({}, {__mode = "k"})
    end
    local blocked = function(actor)
      for _, record in ipairs(R.Retired) do
        if record.Actor == actor then
          return true
        end
      end
      return false
    end
    local eligibleRecord = function(actor, player)
      if not enemy(actor, player) then
        return false
      end
      local mesh = read(actor, "Mesh")
      local component = read(actor, "PartHitComponent")
      local map = read(actor, "NewHitBodyPosMap")
      if not (valid(mesh) and valid(component)) or map == nil then
        return false, "mesh, skeleton or hit component unavailable"
      end
      local asset = read(mesh, "SkeletalMesh")
      if not valid(asset) then
        return false, "mesh, skeleton or hit component unavailable"
      end
      if type(read(map, "Add")) ~= "function" or type(read(map, "Remove")) ~= "function" or type(read(component, "InitBodyBoneMap")) ~= "function" then
        return false, "native mapping API unavailable"
      end
      return true, mesh, asset, component, map
    end
    local apply = function(actor, player)
      local ready, mesh, asset, component, map = eligibleRecord(actor, player)
      if not ready then
        if mesh then
          unsupported(mesh)
        end
        return
      end
      local record = R.Records[actor]
      local p = pose(actor)
      if p == nil then
        unsupported("pose unavailable")
        return
      end
      if record and record.Complete then
        local current, reason = snapshot(record.Map)
        if not current then
          fault("complete mapping audit", reason)
          return
        end
        for key, entry in pairs(record.Entries) do
          if not entry.External and (not current[key] or current[key].Value ~= head) then
            entry.Owned = false
            entry.External = true
            record.Partial = true
            R.Stats.Conflicts = R.Stats.Conflicts + 1
          end
        end
        if record.Pose ~= p then
          local ok, why = rebuild(record)
          if not ok then
            fault("pose rebuild", why)
          end
        end
        return
      end
      if not record then
        local names, why = bones(mesh, asset)
        if not names then
          unsupported(why)
          return
        end
        local current, reason = snapshot(map)
        if not current then
          unsupported(reason)
          return
        end
        record = {
          Actor = actor,
          Mesh = mesh,
          Asset = asset,
          Component = component,
          Map = map,
          Pose = p,
          Entries = {},
          Names = names,
          Complete = false
        }
        for _, key in ipairs(names) do
          local item = current[key]
          record.Entries[key] = {
            Present = item ~= nil,
            Value = item and item.Value,
            Attempted = false,
            Owned = false,
            External = false
          }
        end
        R.Records[actor] = record
      end
      local current, why = snapshot(map)
      if not current then
        fault("mapping snapshot", why)
        return
      end
      for _, key in ipairs(record.Names) do
        local entry = record.Entries[key]
        if not entry.External and (not entry.Present or entry.Value ~= head) then
          local item = current[key]
          if entry.Attempted then
            local unchanged = item ~= nil == entry.Present and (not item or item.Value == entry.Value)
            if entry.Failed and unchanged then
              entry.Attempted = false
              entry.Owned = false
            elseif not item or item.Value ~= head then
              entry.External = true
              entry.Owned = false
              R.Stats.Conflicts = R.Stats.Conflicts + 1
            end
          end
          if not entry.Attempted and not entry.External and (item ~= nil ~= entry.Present or item and item.Value ~= entry.Value) then
            entry.External = true
            R.Stats.Conflicts = R.Stats.Conflicts + 1
          elseif not entry.Attempted and not entry.External then
            if not isWanted() then
              return
            end
            if R.WritesLeft <= 0 then
              R.MoreWork = true
              return
            end
            R.WritesLeft = R.WritesLeft - 1
            entry.Attempted = true
            entry.Owned = true
            local ok, err = invoke(map, "Add", key, head)
            if not isWanted() then
              entry.Owned = true
              if R.Records[actor] == record then
                retire(actor)
              else
                local queued = false
                for _, pending in ipairs(R.Retired) do
                  if pending == record then
                    queued = true
                    break
                  end
                end
                if not queued then
                  R.Retired[#R.Retired + 1] = record
                end
              end
              return
            end
            if not ok then
              entry.Failed = true
              fault("map Add", err)
              return
            end
            entry.Failed = false
            R.Stats.Changed = R.Stats.Changed + 1
          end
        end
      end
      local checked, reason = snapshot(map)
      if not checked then
        fault("mapping read-back", reason)
        return
      end
      for key, entry in pairs(record.Entries) do
        if not entry.External and (not checked[key] or checked[key].Value ~= head) then
          if entry.Present and entry.Value == head and not entry.Owned then
            entry.External = true
            record.Partial = true
            R.Stats.Conflicts = R.Stats.Conflicts + 1
          else
            entry.Failed = true
            fault("mapping read-back", "map Add did not commit")
            return
          end
        end
        if entry.External then
          record.Partial = true
        end
      end
      local ok, err = rebuild(record)
      if not ok then
        fault("mapping rebuild", err)
        return
      end
      record.Complete = true
      R.Stats.Complete = R.Stats.Complete + 1
    end
    local roster = function()
      R.Stats.Scans = R.Stats.Scans + 1
      return ESPShared.GetFramePawns()
    end
    local buildQueue = function(player)
      local source = roster()
      if source == nil then
        unsupported("pawn registry unavailable")
        return
      end
      local found, append = {}, {}
      local ok, why = pcall(function()
        local visit = function(actor)
          if enemy(actor, player) and not found[actor] then
            found[actor] = true
            append[#append + 1] = actor
          end
        end
        local num, get = read(source, "Num"), read(source, "Get")
        if type(num) == "function" and type(get) == "function" then
          local n = num(source)
          assert(type(n) == "number" and 0 <= n and n % 1 == 0 and n <= 4096, "invalid pawn array")
          for i = 0, n - 1 do
            visit(get(source, i))
          end
        else
          for _, actor in pairs(source) do
            visit(actor)
          end
        end
      end)
      if not ok then
        fault("pawn registry iteration", why)
        return
      end
      local nextQueue = {}
      local n = #R.Queue
      for offset = 0, n - 1 do
        local actor = R.Queue[(R.Cursor + offset - 1) % n + 1]
        if found[actor] then
          nextQueue[#nextQueue + 1] = actor
          found[actor] = nil
        end
      end
      for _, actor in ipairs(append) do
        if found[actor] then
          nextQueue[#nextQueue + 1] = actor
          found[actor] = nil
        end
      end
      R.Queue = nextQueue
      R.Cursor = 1
    end
    local restoreJobs = function(limit)
      local used = 0
      local attempts = math.min(limit, #R.Retired)
      while used < attempts and 0 < #R.Retired do
        if R.RetireCursor > #R.Retired then
          R.RetireCursor = 1
        end
        local record = R.Retired[R.RetireCursor]
        local ok, why = restore(record)
        used = used + 1
        if ok then
          table.remove(R.Retired, R.RetireCursor)
        else
          if why ~= "write_budget_pending" then
            fault("restore", why)
          end
          R.RetireCursor = R.RetireCursor + 1
        end
      end
      return used
    end

    function R.Pump()
      if R.Stopped or not R.Enabled then
        return
      end
      R.Stats.Pumps = R.Stats.Pumps + 1
      if not readyEnum() then
        R.Active = false
        return
      end
      local player, w = localPlayer(), world()
      if player ~= R.Player or w ~= R.World then
        retireAll()
        R.Player = player
        R.World = w
      end
      if not valid(player) or w == nil then
        retireAll()
        restoreJobs(R.Budget)
        R.Active = false
        return
      end
      R.Active = true
      for actor, record in pairs(R.Records) do
        if not (enemy(actor, player) and valid(record.Mesh) and valid(record.Asset) and valid(record.Component)) or read(actor, "Mesh") ~= record.Mesh or read(record.Mesh, "SkeletalMesh") ~= record.Asset or read(actor, "PartHitComponent") ~= record.Component or read(actor, "NewHitBodyPosMap") ~= record.Map then
          retire(actor)
        end
      end
      buildQueue(player)
      local used = restoreJobs(math.min(2, R.Budget))
      local n, visited = #R.Queue, 0
      while 0 < n and n > visited and used < R.Budget do
        if n < R.Cursor then
          R.Cursor = 1
        end
        local actor = R.Queue[R.Cursor]
        R.Cursor = R.Cursor + 1
        visited = visited + 1
        local record = R.Records[actor]
        local currentPose = record and pose(actor)
        if not blocked(actor) then
          used = used + 1
          apply(actor, player)
        end
      end
      if used < R.Budget then
        restoreJobs(R.Budget - used)
      end
    end

    function R.RefreshMapping(actor)
      if not valid(actor) then
        return false, "invalid_actor"
      end
      local component = read(actor, "PartHitComponent")
      local p = pose(actor)
      if not valid(component) or p == nil then
        return false, "hit_mapping_api_unavailable"
      end
      return invoke(component, "InitBodyBoneMap", p)
    end

    function R.Cleanup(force)
      R.Stopped = true
      R.Active = false
      R.Enabled = false
      if force then
        R.WritesLeft = math.huge
      elseif not R.InTick then
        R.WritesLeft = R.MaxWrites
      end
      retireAll()
      restoreJobs(force and #R.Retired or R.Budget)
      R.Status = #R.Retired > 0 and "restore_pending" or "inactive"
      return #R.Retired == 0 and priorCleanup()
    end

    function R.Stop()
      return R.Cleanup(false)
    end

    local update = function(now)
      now = tonumber(now) or F.Now()
      if R.Last and now < R.Last then
        R.Due = 0
      end
      R.Last = now
      if now < (R.Due or 0) then
        return
      end
      R.Due = now + R.Interval
      local wanted = F.Settings.AutoHeadshotEnabled == true and not F.Token.Stopped and not _G._MOD_EXPIRED
      if not wanted then
        R.Cleanup()
        if 0 < #R.Retired or 0 < #R.Priors then
          R.Due = now + 0.05
        end
        return
      end
      if not priorCleanup() then
        R.Status = "prior_cleanup_pending"
        R.Due = now + 0.5
        return
      end
      R.Enabled = true
      R.Stopped = false
      R.MoreWork = false
      local ok, why = pcall(R.Pump)
      if not ok then
        fault("pump", why)
      end
      if not isWanted() then
        R.Cleanup()
        R.Due = now + (0 < #R.Retired and 0.05 or R.Interval)
        return
      end
      local count, partial, pending = 0, 0, 0
      for _, r in pairs(R.Records) do
        count = count + 1
        if r.Partial then
          partial = partial + 1
        end
        if not r.Complete then
          pending = pending + 1
        end
      end
      if R.Head == nil then
        R.Status = "head_enum_unavailable"
      elseif not R.Active then
        R.Status = "waiting_context"
      elseif 0 < #R.Retired then
        R.Status = "restore_pending"
      elseif 0 < pending then
        R.Status = "mapping_in_progress"
      elseif 0 < partial then
        R.Status = "partial_external_mapping"
      elseif 0 < count then
        R.Status = "native_mapping_rebuilt_server_unverified"
      else
        R.Status = R.LastUnsupported or "waiting_enemy"
      end
      if R.MoreWork or 0 < pending or 0 < #R.Retired then
        R.Due = now + 0.05
      end
    end

    function R.Tick(now)
      if R.InTick then
        return
      end
      R.InTick = true
      R.WritesLeft = R.MaxWrites
      local ok, why = pcall(update, now)
      R.InTick = false
      if not ok then
        fault("tick", why)
        R.Status = "native_error"
        R.Due = F.Now() + R.Interval
      end
    end

    function R.NextInterval(now)
      return math.max(0.001, (R.Due or now + R.Interval) - now)
    end

    function R.GetDiagnosticText()
      return "AUTO HEADSHOT " .. tostring(R.Status or "inactive") .. "\n" .. tostring(R.LastError or R.LastUnsupported or "server damage unverified")
    end

    _G.LunarAllBoneRuntime = R

    function _G.HackShooterAllBoneHeadshotStatus()
      local s = {
        version = R.Version,
        experimental = true,
        enabled = R.Enabled,
        active = R.Active == true,
        stopped = R.Stopped,
        pending = R.Pending,
        enum_ready = R.Head ~= nil,
        server_damage_verified = false,
        pending_restore = #R.Retired,
        last_error = R.LastError,
        last_unsupported = R.LastUnsupported,
        actors = 0,
        unsupported = {}
      }
      for _ in pairs(R.Records) do
        s.actors = s.actors + 1
      end
      for k, v in pairs(R.Stats) do
        s[k] = v
      end
      for k, v in pairs(R.Unsupported) do
        s.unsupported[k] = v
      end
      return s
    end

    R.Due = 0
  end
  do
    local F = _G.LunarFeatures
    local hub = _G.__LunarBulletTrackBindings
    if type(hub) ~= "table" then
      hub = {
        Characters = setmetatable({}, {__mode = "k"}),
        Bullets = setmetatable({}, {__mode = "k"})
      }
      _G.__LunarBulletTrackBindings = hub
    end
    if hub.Current and type(hub.Current.Stop) == "function" then
      pcall(hub.Current.Stop)
    end
    hub.Current = nil
    local journal = _G.__LunarBulletTrackPending
    if type(journal) ~= "table" then
      journal = {
        Records = {},
        Collisions = {}
      }
      _G.__LunarBulletTrackPending = journal
    end
    for _, r in pairs(journal.Records) do
      r.Restoring = true
    end
    for _, r in pairs(journal.Collisions) do
      r.Restoring = true
    end
    local T = {
      Version = "DumpDelegateTrack.R1",
      Speed = 1120000,
      Radius = 300,
      MaxDistance = 400,
      SteerSeconds = 0.15,
      Records = journal.Records,
      Collisions = journal.Collisions,
      Due = 0,
      ScanDue = 0,
      Status = "inactive",
      Diagnostics = {
        Shots = 0,
        Steered = 0,
        HookInstalls = 0,
        Failures = 0
      }
    }
    F.BulletTrack = T
    local get = function(o, k)
      if o == nil then
        return nil
      end
      local ok, v = pcall(function()
        return o[k]
      end)
      if ok then
        return v
      end
    end
    local valid = function(o)
      return o ~= nil and g_HackShooterVIP_ESPValid(o)
    end
    local finite = function(n)
      return type(n) == "number" and n == n and math.abs(n) < math.huge
    end
    local clock = function()
      return F.Now()
    end
    local vector = function(v)
      local x, y, z = get(v, "X"), get(v, "Y"), get(v, "Z")
      if finite(x) and finite(y) and finite(z) then
        return g_HackShooterVIP_ESPV3(x, y, z)
      end
    end
    local equal = function(a, b)
      if a == b then
        return true
      end
      local x, y, z = get(a, "X"), get(a, "Y"), get(a, "Z")
      return finite(x) and finite(y) and finite(z) and x == get(b, "X") and y == get(b, "Y") and z == get(b, "Z")
    end
    local copy = function(v)
      return vector(v) or v
    end
    local call = function(o, key, ...)
      local fn = get(o, key)
      if type(fn) ~= "function" then
        return nil
      end
      local ok, v = pcall(fn, o, ...)
      if ok then
        return v
      end
    end
    local fail = function(reason)
      T.Diagnostics.Failures = T.Diagnostics.Failures + 1
      T.Diagnostics.LastError = tostring(reason)
    end
    local callbackError = function(current, reason)
      if current then
        current.Diagnostics.Failures = current.Diagnostics.Failures + 1
        current.Diagnostics.LastError = tostring(reason)
      end
    end
    local enabled = function()
      return F.Settings.BulletTrackEnabled == true and not _G._MOD_EXPIRED and not F.Token.Stopped
    end
    local liveEnemy = function(enemy)
      if not valid(enemy) or enemy == T.Player then
        return false
      end
      local mine, theirs = g_HackShooterVIP_ESPGetTeamID(T.Player), g_HackShooterVIP_ESPGetTeamID(enemy)
      if mine == nil or theirs == nil or tostring(mine) == tostring(theirs) then
        return false
      end
      local frame = ESPShared.GetFrameRecord(enemy)
      if not (frame and frame.Alive) or frame.LifeState == "knocked" then
        return false
      end
      if ESPShared.Events and ESPShared.Events.Visible and not ESPShared.Events.Visible(enemy, frame) then
        return false
      end
      local origin = g_HackShooterVIP_ESPActorLocation(T.Player)
      local d = origin and ESPShared.DistanceMetersFrom(frame, origin)
      return finite(d) and 0 <= d and d <= T.MaxDistance
    end
    local position = function(enemy)
      local usable = function(value)
        local v = vector(value)
        if v and (v.X ~= 0 or v.Y ~= 0 or v.Z ~= 0) then
          return v
        end
      end
      local scopeBone = F.GodV2 and F.GodV2.Data and tonumber(F.GodV2.Data.AimTouchScopeBone)
      local tgt = scopeBone or tonumber(F.Settings and F.Settings.AimTarget) or 1
      local btBones = (tgt == 2 and { "spine_03", "spine_02", "Spine_03", "Spine_02", "spine_01" })
        or (tgt == 3 and { "spine_01", "spine_02", "Spine_01", "pelvis", "Pelvis" })
        or (tgt == 4 and { "pelvis", "Pelvis" })
        or (tgt == 5 and { "calf_l", "Calf_L", "thigh_l", "Thigh_L", "pelvis" })
        or { "head", "Head", "head_01", "neck_01" }
      local mesh = get(enemy, "Mesh")
      if valid(mesh) then
        pcall(function()
          mesh.MeshComponentUpdateFlag = 0
          if type(mesh.RefreshBoneTransforms) == "function" then mesh:RefreshBoneTransforms() end
        end)
      end
      local function btMeshBone(bn)
        if not valid(mesh) then return nil end
        local exists = true
        if type(mesh.DoesSocketExist) == "function" then
          exists = call(mesh, "DoesSocketExist", bn)
        elseif type(mesh.GetBoneIndex) == "function" then
          local idx = tonumber(call(mesh, "GetBoneIndex", bn))
          exists = idx ~= nil and idx >= 0
        end
        if exists == false then return nil end
        local v = usable(call(mesh, "GetSocketLocation", bn)) or usable(call(mesh, "GetBoneLocation", bn))
        if v then
          local cl = usable(call(mesh, "K2_GetComponentLocation"))
          if cl and math.abs(v.X - cl.X) < 1.0 and math.abs(v.Y - cl.Y) < 1.0 and math.abs(v.Z - cl.Z) < 1.0 then
            return nil
          end
        end
        return v
      end
      for _, bn in ipairs(btBones) do
        local v = btMeshBone(bn)
        if v then
          return v
        end
      end
      if tgt ~= 1 and valid(mesh) then
        local hp = btMeshBone("head") or btMeshBone("Head")
        local pp = btMeshBone("pelvis") or btMeshBone("Pelvis")
        if hp and pp then
          local f = (tgt == 2 and 0.60) or (tgt == 3 and 0.30) or (tgt == 4 and 0.0) or -0.55
          return g_HackShooterVIP_ESPV3(pp.X + (hp.X - pp.X) * f, pp.Y + (hp.Y - pp.Y) * f, pp.Z + (hp.Z - pp.Z) * f)
        end
      end
      local v = vector(call(enemy, "K2_GetActorLocation")) or vector(g_HackShooterVIP_ESPActorLocation(enemy))
      if v then
        local zOff = (tgt == 2 and 16) or (tgt == 3 and 0) or (tgt == 4 and -12) or (tgt == 5 and -52) or 45
        return g_HackShooterVIP_ESPV3(v.X, v.Y, v.Z + zOff)
      end
    end
    local eachPawn = function(list, visit)
      if not list then
        return
      end
      local num, at = get(list, "Num"), get(list, "Get")
      if type(num) == "function" and type(at) == "function" then
        local n = num(list)
        assert(finite(n) and 0 <= n and n % 1 == 0 and n <= 4096, "invalid_pawn_array")
        for i = 0, n - 1 do
          visit(at(list, i))
        end
      else
        local n = 0
        for _, actor in pairs(list) do
          n = n + 1
          assert(n <= 4096, "excessive_pawn_array")
          visit(actor)
        end
      end
    end

    local bulletVisibilityOn = function()
      local BTS = _G.LunarFeatureSettings or {}
      return BTS.BulletTrackVisibility ~= false
    end

    local losClear = function(enemy)
      if not bulletVisibilityOn() then
        return true
      end
      if not (T.Controller and enemy) then
        return false
      end
      local ok, los = pcall(function()
        return T.Controller:LineOfSightTo(enemy)
      end)
      if not ok then
        return not ESPShared.IsCovered(T.Controller, enemy, g_HackShooterVIP_ESPGetPlayerKey(enemy), T.Now or 0)
      end
      return los == true or los == 1
    end
    T.TargetValid = function(enemy)
      return liveEnemy(enemy) and losClear(enemy)
    end
    function T.Scan(now)
      T.ScanDue = now + 0.12
      T.Now = now
      local w, h = g_HackShooterVIP_ESPViewport(T.Controller)
      if not (finite(w) and finite(h)) or w <= 0 or h <= 0 then
        T.Target = nil
        return
      end
      local BTS = _G.LunarFeatureSettings or {}
      local half = math.min(w, h) * 0.5
      local limit = math.huge
      local lockR = half * math.max(20, math.min(100, tonumber(BTS.BulletTrackSize) or 60)) / 100
      local distPriority = BTS.BulletTrackDistancePriority == true
      local distOf = {}
      for _, item in ipairs(g_HackShooterVIP_ShotESP.Enemies or {}) do
        if item.Character and item.Distance then
          distOf[item.Character] = item.Distance
        end
      end
      local function screenDist2(enemy)
        local p = position(enemy)
        if not p then
          return nil
        end
        local screen = g_HackShooterVIP_ESPV2(0, 0)
        local ok, yes, returned = pcall(function()
          return T.Controller:ProjectWorldLocationToScreen(p, screen, false)
        end)
        if not (ok and (yes == true or yes == 1)) then
          return nil
        end
        if returned and finite(get(returned, "X")) and finite(get(returned, "Y")) then
          screen = returned
        end
        if not (finite(screen.X) and finite(screen.Y)) then
          return nil
        end
        if screen.X < 0 or screen.Y < 0 or screen.X > w or screen.Y > h then
          return nil
        end
        local dx, dy = screen.X - w * 0.5, screen.Y - h * 0.5
        return dx * dx + dy * dy
      end
      local function visibleEnemy(enemy)

        return losClear(enemy)
      end
      local target, bestScore = nil, math.huge
      local prev = T.Target
      if prev and liveEnemy(prev) then
        local d2 = screenDist2(prev)
        if d2 and d2 <= lockR * lockR and visibleEnemy(prev) then

          target, bestScore = prev, -1
        end
      end
      if not target then
        eachPawn(ESPShared.GetFramePawns(), function(enemy)
          if not liveEnemy(enemy) then
            return
          end
          local d2 = screenDist2(enemy)
          if not d2 or d2 > limit * limit then
            return
          end
          if not visibleEnemy(enemy) then
            return
          end
          local score = d2
          if distPriority then
            score = distOf[enemy] or math.huge
          end
          if score < bestScore then
            target, bestScore = enemy, score
          end
        end)
      end
      T.Target = target
    end

    local write = function(record, obj, key, value)
      if not enabled() or not valid(obj) then
        return false
      end
      local previous = get(obj, key)
      if equal(previous, value) then
        return true
      end
      local fields = record.Fields[obj]
      if not fields then
        fields = {}
        record.Fields[obj] = fields
      end
      local entry = fields[key]
      if not entry then
        entry = {
          Original = copy(previous)
        }
        fields[key] = entry
      end
      entry.Applied = copy(value)
      local ok = pcall(function()
        obj[key] = value
      end)
      return ok and equal(get(obj, key), value)
    end
    local restoreFields = function(record)
      local complete = true
      for obj, fields in pairs(record.Fields) do
        if not valid(obj) then
          record.Fields[obj] = nil
        else
          for key, entry in pairs(fields) do
            if not equal(get(obj, key), entry.Applied) then
              fields[key] = nil
            else
              local ok = pcall(function()
                obj[key] = entry.Original
              end)
              if ok and equal(get(obj, key), entry.Original) then
                fields[key] = nil
              else
                complete = false
              end
            end
          end
          if not next(fields) then
            record.Fields[obj] = nil
          end
        end
      end
      return complete
    end
    local collisionEnums
    local enums = function()
      if collisionEnums then
        return collisionEnums
      end
      local ok, a, b, c = pcall(function()
        return import("ECollisionEnabled"), import("ECollisionChannel"), import("ECollisionResponse")
      end)
      if ok and a and b and c then
        collisionEnums = {
          a,
          b,
          c
        }
        return collisionEnums
      end
    end
    local ensureCollision = function(enemy)
      local mesh = get(enemy, "Mesh")
      local e = enums()
      if not valid(mesh) or not e then
        return
      end
      local channel = get(e[2], "ECC_GameTraceChannel6")
      local block = get(e[3], "ECR_Block")
      local disabled, query = get(e[1], "NoCollision"), get(e[1], "QueryOnly")
      local r = T.Collisions[mesh]
      if not r then
        r = {}
        T.Collisions[mesh] = r
      end
      if r.Restoring then
        return
      end
      local state = call(mesh, "GetCollisionEnabled")
      if disabled ~= nil and query ~= nil and state == disabled and type(get(mesh, "SetCollisionEnabled")) == "function" then
        if not r.Enabled then
          r.Enabled = {Original = state, Applied = query}
        end
        call(mesh, "SetCollisionEnabled", query)
      end
      local response = channel ~= nil and call(mesh, "GetCollisionResponseToChannel", channel)
      if response ~= nil and block ~= nil and response ~= block and type(get(mesh, "SetCollisionResponseToChannel")) == "function" then
        if not r.Response then
          r.Response = {
            Original = response,
            Applied = block,
            Channel = channel
          }
        end
        call(mesh, "SetCollisionResponseToChannel", channel, block)
      end
    end
    local restoreCollision = function(mesh, r)
      if not valid(mesh) then
        T.Collisions[mesh] = nil
        return
      end
      if r.Enabled then
        if call(mesh, "GetCollisionEnabled") ~= r.Enabled.Applied then
          r.Enabled = nil
        else
          call(mesh, "SetCollisionEnabled", r.Enabled.Original)
          if call(mesh, "GetCollisionEnabled") == r.Enabled.Original then
            r.Enabled = nil
          end
        end
      end
      if r.Response then
        if call(mesh, "GetCollisionResponseToChannel", r.Response.Channel) ~= r.Response.Applied then
          r.Response = nil
        else
          call(mesh, "SetCollisionResponseToChannel", r.Response.Channel, r.Response.Original)
          if call(mesh, "GetCollisionResponseToChannel", r.Response.Channel) == r.Response.Original then
            r.Response = nil
          end
        end
      end
      if not r.Enabled and not r.Response then
        T.Collisions[mesh] = nil
      end
    end
    local contextMatches = function()
      return valid(T.Player) and valid(T.Controller) and T.World ~= nil and T.Player == g_HackShooterVIP_ESPGetLocalCharacter() and T.Controller == g_HackShooterVIP_ESPGetController() and T.World == g_HackShooterVIP_ESPWorld()
    end
    local owned = function(bullet, owner)
      if owner ~= T.Player or not valid(bullet) then
        return false
      end
      local actual = get(bullet, "WeaponOwnerPawn")
      return actual == nil or actual == T.Player
    end

    function T.Steer(bullet, weapon, owner, newShot)
      if not (enabled() and contextMatches()) or not owned(bullet, owner) then
        return false
      end
      local now = clock()
      if now >= T.ScanDue or not T.TargetValid(T.Target) then
        T.Scan(now)
      end
      local r = T.Records[bullet]
      local enemy = r and r.Target
      if not (enemy and T.TargetValid(enemy)) then
        enemy = T.Target
        if r and enemy then
          r.Target = enemy
        end
      end
      if not liveEnemy(enemy) then
        return false
      end
      local aim, from = position(enemy), vector(call(bullet, "K2_GetActorLocation"))
      if not aim or not from then
        return false
      end
      local dx, dy, dz = aim.X - from.X, aim.Y - from.Y, aim.Z - from.Z
      local distance = math.sqrt(dx * dx + dy * dy + dz * dz)
      local flight = distance / T.Speed
      local velocity = vector(call(enemy, "GetVelocity"))
      if velocity and finite(flight) and 0 < flight and flight <= 0.5 then
        aim = g_HackShooterVIP_ESPV3(aim.X + velocity.X * flight, aim.Y + velocity.Y * flight, aim.Z + velocity.Z * flight)
        dx, dy, dz = aim.X - from.X, aim.Y - from.Y, aim.Z - from.Z
        distance = math.sqrt(dx * dx + dy * dy + dz * dz)
      end
      if not finite(distance) or distance <= 1.0E-4 then
        return false
      end
      if not r then
        local count = 0
        for _ in pairs(T.Records) do
          count = count + 1
        end
        if 256 <= count then
          fail("bullet_record_limit")
          return false
        end
        r = {
          Target = enemy,
          Born = now,
          Fields = {},
          Owner = owner
        }
        T.Records[bullet] = r
      elseif r.Restoring then
        return false
      end
      if newShot then
        r.Born = now
      end
      local dir = g_HackShooterVIP_ESPV3(dx / distance, dy / distance, dz / distance)
      local accepted = write(r, bullet, "ShootDir", dir)
      write(r, bullet, "bLaunchWithGravity", false)
      write(r, bullet, "LaunchGravityScale", 0)
      write(r, bullet, "MaxNoGravityRange", T.Speed)
      local pm = get(bullet, "PMComp")
      if valid(pm) then
        write(r, pm, "ProjectileGravityScale", 0)
        write(r, pm, "MaxSpeed", T.Speed * 2)
        write(r, pm, "InitialSpeed", T.Speed)
        local moved = write(r, pm, "Velocity", g_HackShooterVIP_ESPV3(dir.X * T.Speed, dir.Y * T.Speed, dir.Z * T.Speed))
        accepted = moved or accepted
        write(r, pm, "HomingAccelerationMagnitude", 0)
        write(r, pm, "bIsHomingProjectile", false)
      end
      if not enabled() then
        r.Restoring = true
        restoreFields(r)
        return false
      end
      if not accepted then
        fail("projectile_direction_write_rejected")
        return false
      end
      if not T.Math then
        pcall(function()
          T.Math = import("KismetMathLibrary")
        end)
      end
      local makeRot = get(T.Math, "MakeRotFromX")
      if type(makeRot) == "function" then
        local ok, rotation = pcall(makeRot, dir)
        if ok and rotation then
          call(bullet, "K2_SetActorRotation", rotation, false)
        end
      end
      ensureCollision(enemy)
      T.Diagnostics.Steered = T.Diagnostics.Steered + 1
      T.Status = "steering_server_unverified"
      return true
    end

    local bind = function(delegate, callback)
      local add = get(delegate, "Add")
      if type(add) ~= "function" then
        return false
      end
      local ok, result = pcall(add, delegate, callback)
      return ok and result ~= false
    end
    local onBulletEvent = function(binding, reset)
      local current = hub.Current
      if not current or binding.Retired or not binding.Owner then
        return
      end
      local r = current.Records[binding.Bullet]
      if reset then
        if r then
          r.Restoring = true
          if restoreFields(r) then
            current.Records[binding.Bullet] = nil
          else
            return
          end
        end
        current.Steer(binding.Bullet, binding.Weapon, binding.Owner, true)
      else
        current.Steer(binding.Bullet, binding.Weapon, binding.Owner, true)
      end
    end
    local bindBullet = function(bullet, weapon, owner)
      local r = hub.Bullets[bullet]
      if not r then
        r = {Bullet = bullet}
        hub.Bullets[bullet] = r
      end
      r.Owner, r.Weapon = owner, weapon
      local event = function(reset)
        local current = hub.Current
        if not current then
          return
        end
        local ok, why = pcall(onBulletEvent, r, reset)
        if not ok then
          callbackError(current, why)
        end
      end
      if not r.Launch then
        r.Launch = bind(get(bullet, "OnLaunchBullet"), function()
          event(false)
        end)
      end
      if not r.Reset then
        r.Reset = bind(get(bullet, "OnResetBullet"), function()
          event(true)
        end)
      end
    end

    function T.OnShoot(owner, weapon, bullet)
      if not (enabled() and contextMatches()) or not owned(bullet, owner) then
        return false
      end
      T.Diagnostics.Shots = T.Diagnostics.Shots + 1
      bindBullet(bullet, weapon, owner)
      return T.Steer(bullet, weapon, owner, true)
    end

    local install = function()
      local character = T.Player
      local delegate = get(character, "OnCharacterShootBulletDelegate")
      local record = hub.Characters[character]
      if record and record.Delegate == delegate then
        return true
      end
      if not delegate then
        T.Status = "shoot_delegate_unavailable"
        return false
      end
      local r = {
        Delegate = delegate,
        Player = character,
        Live = true
      }
      local ok = bind(delegate, function(weapon, bullet)
        local current = hub.Current
        if not current or not r.Live then
          return
        end
        local worked, why = pcall(current.OnShoot, r.Player, weapon, bullet)
        if not worked then
          callbackError(current, why)
        end
      end)
      if not ok then
        T.Status = "shoot_delegate_bind_failed"
        return false
      end
      if record then
        record.Live = false
      end
      hub.Characters[character] = r
      T.Diagnostics.HookInstalls = T.Diagnostics.HookInstalls + 1
      return true
    end

    function T.Stop()
      if hub.Current == T then
        hub.Current = nil
      end
      T.Target = nil
      T.Enabled = false
      for bullet, r in pairs(T.Records) do
        r.Restoring = true
        if not valid(bullet) or restoreFields(r) then
          T.Records[bullet] = nil
        end
      end
      for mesh, r in pairs(T.Collisions) do
        r.Restoring = true
        restoreCollision(mesh, r)
      end
      T.World, T.Player, T.Controller = nil, nil, nil
      T.ScanDue = 0
      T.Due = clock() + 0.5
      T.Status = (next(T.Records) or next(T.Collisions)) and "restore_pending" or "inactive"
    end

    function T.Tick(now)
      now = finite(now) and now or clock()
      if T.Last and now < T.Last then
        T.ScanDue = 0
        T.Due = 0
        for _, r in pairs(T.Records) do
          r.Born = now
        end
      end
      T.Last = now
      if now < (T.Due or 0) then
        return
      end
      for bullet, r in pairs(T.Records) do
        if r.Restoring and (not valid(bullet) or restoreFields(r)) then
          T.Records[bullet] = nil
        end
      end
      for mesh, r in pairs(T.Collisions) do
        if r.Restoring then
          restoreCollision(mesh, r)
        end
      end
      if now >= (T.SweepDue or 0) then
        T.SweepDue = now + 1
        for character, r in pairs(hub.Characters) do
          if not valid(character) then
            r.Live = false
            hub.Characters[character] = nil
          end
        end
        for bullet, r in pairs(hub.Bullets) do
          if not valid(bullet) then
            r.Retired = true
            hub.Bullets[bullet] = nil
          end
        end
      end
      if not enabled() then
        T.Stop()
        return
      end
      local world, player, pc = g_HackShooterVIP_ESPWorld(), g_HackShooterVIP_ESPGetLocalCharacter(), g_HackShooterVIP_ESPGetController()
      if not (world ~= nil and valid(player)) or not valid(pc) then
        T.Stop()
        T.Status = "waiting_context"
        return
      end
      if T.World ~= world or T.Player ~= player or T.Controller ~= pc then
        T.Stop()
      end
      T.World, T.Player, T.Controller = world, player, pc
      T.Enabled = true
      hub.Current = T
      T.Due = now + 0.05
      if not install() then
        return
      end
      if now >= T.ScanDue or not T.TargetValid(T.Target) then
        T.Scan(now)
      end
      local inFlight, usedMeshes = false, {}
      for bullet, r in pairs(T.Records) do
        if not valid(bullet) then
          T.Records[bullet] = nil
        elseif not (not r.Restoring and owned(bullet, r.Owner)) or now - r.Born > 2 then
          r.Restoring = true
          if restoreFields(r) then
            T.Records[bullet] = nil
          end
        elseif now - r.Born <= T.SteerSeconds and liveEnemy(r.Target) then
          T.Steer(bullet, nil, r.Owner, false)
          inFlight = true
          local mesh = get(r.Target, "Mesh")
          if mesh then
            usedMeshes[mesh] = true
          end
        end
      end
      for mesh, r in pairs(T.Collisions) do
        if not usedMeshes[mesh] then
          restoreCollision(mesh, r)
        end
      end
      if inFlight then
        T.Due = now + 0.016666666666666666
      end
      if not T.Target then
        T.Status = "waiting_target"
      elseif not inFlight then
        T.Status = "ready"
      end
    end

    function T.NextInterval(now)
      return math.max(0.001, (T.Due or now + 0.5) - now)
    end

    function T.GetDiagnosticText()
      return "BULLET TRACK " .. T.Status .. "\n" .. tostring(T.Diagnostics.LastError or "server hit/damage unverified")
    end
  end
  F.AimDue = 0
  F.IpadDue = 0
  F.SaveDue = 0

  function F.Pump(now)
    if _G.HackShooterSolution_AuthActive and not _G.HackShooterSolution_AuthActive() then
      if F.GodV2 then
        F.GodV2.Reset()
      end
      if F.Wall and F.Settings.WallEnabled then
        pcall(F.Wall.Stop)
      end
      return
    end
    F.TimerClock = g_HackShooterVIP_ShotESP.TimerClock
    now = now or F.Now()
    if F.Wall and F.Settings.WallEnabled and _G.LicenseValid == true and (not F.Wall.Due or now >= F.Wall.Due) then
      checked(F.Wall.Tick, "Wall.Tick", now)
      F.Wall.Due = now + 0.3
    end
    local welcome = _G.LunarWelcomeRuntime
    if welcome and welcome.NeedsUpdate and (not F.WelcomeDue or now >= F.WelcomeDue or now < (F.WelcomeLastClock or now)) then
      checked(welcome.Update, "Welcome.Update")
      F.WelcomeDue = now + 0.5
      F.WelcomeLastClock = now
    end
    if F.Dirty and now >= F.SaveDue then
      checked(F.Save, "Settings.Save")
      F.SaveDue = now + 0.5
    end
    local world = g_HackShooterVIP_ESPWorld()
    local pc = g_HackShooterVIP_ESPGetController()
    local pawn = g_HackShooterVIP_ESPGetLocalCharacter()
    local headshot = _G.LunarAllBoneRuntime
    if headshot and headshot.Tick then
      checked(headshot.Tick, "AutoHeadshot.Tick", now)
    end
    local bulletTrack = F.BulletTrack
    if bulletTrack and bulletTrack.Tick then
      checked(bulletTrack.Tick, "BulletTrack.Tick", now)
    end
    if world ~= F.LastWorld or pc ~= F.LastPC or pawn ~= F.LastPawn then
      if F.GodV2 then
        checked(F.GodV2.Reset, "GodV2.Reset")
      end
      checked(F.Aim2.Stop, "Aim2.Reset")
      checked(F.Mortar.Stop, "Mortar.Reset")
      _G.AimTouchVisCache = {}
      _G.XthrlenState.offPitch = 0
      _G.XthrlenState.offYaw = 0
      F.AimLastClock = nil
      F.AimDue = 0
      F.IpadDue = 0
      F.LastWorld, F.LastPC, F.LastPawn = world, pc, pawn
    end
    if F.GodV2 and _G.LicenseValid == true then
      if F.GodV2.Active() or next(F.GodV2.WeaponRecords) or F.GodV2.FovCircleOverlay.Container then
        checked(F.GodV2.Tick, "GodV2.Tick", pc, pawn)
      end
    elseif F.GodV2 then
      checked(F.GodV2.Reset, "GodV2.License")
    end
    if not pc or not pawn then
      if F.Aim2.Player or next(F.Aim2.Records) then
        checked(F.Aim2.Stop, "Aim2.NoPlayer")
      end
      if F.Mortar.Player then
        checked(F.Mortar.Stop, "Mortar.NoPlayer")
      end
      return
    end
    if F.Settings.Aim2Enabled and (now >= F.Aim2.Due - 1.0E-6 or F.Aim2.LastTime and now < F.Aim2.LastTime) then
      checked(F.Aim2.Tick, "Aim2.Tick")
    elseif not F.Settings.Aim2Enabled and next(F.Aim2.Records) and now >= (F.Aim2RestoreDue or 0) then
      checked(F.Aim2.Stop, "Aim2.Restore")
      F.Aim2RestoreDue = now + 0.5
    end
    if F.Settings.MortarEnabled and (now >= F.Mortar.Due - 1.0E-6 or F.Mortar.LastTime and now < F.Mortar.LastTime) then
      checked(F.Mortar.Tick, "Mortar.Tick")
    end
    if F.Settings.AimEnabled and (now >= F.AimDue - 1.0E-6 or F.AimLastTick and now < F.AimLastTick) then
      checked(F.Aim.Tick, "Aim.Render")
      F.AimLastTick = now
      F.AimDue = now + (pawn and pawn.bIsWeaponFiring and 0.011 or 0.05)
      if not pawn or not pawn.bIsWeaponFiring then
        F.AimLastClock = nil
      end
    end
    if _G.LexusConfig.IpadView and now >= F.IpadDue then
      checked(g_HackShooterVIP_ApplyiPadView, "Ipad")
      F.IpadDue = now + 0.5
    end
    if F.Dirty and now >= F.SaveDue then
      checked(F.Save, "Settings.Save")
      F.SaveDue = now + 0.5
    end
  end

  function F.NextInterval(now)
    if not F.LastPC or not F.LastPawn then
      return 0.5
    end
    local nextDelay = 0.5
    local due = function(deadline)
      nextDelay = math.min(nextDelay, math.max(0.001, (deadline or now) - now))
    end
    if F.GodV2 and F.GodV2.Active() then
      nextDelay = math.min(nextDelay, 0.016)
    end
    if F.Settings.WallEnabled and F.Wall then
      due(F.Wall.Due)
    end
    if F.Settings.AutoHeadshotEnabled and _G.LunarAllBoneRuntime then
      due(_G.LunarAllBoneRuntime.Due)
    end
    if F.BulletTrack then
      nextDelay = math.min(nextDelay, F.BulletTrack.NextInterval(now))
    end
    if F.Settings.AimEnabled then
      due(F.AimDue)
    end
    if F.Settings.Aim2Enabled then
      nextDelay = math.min(nextDelay, F.Aim2.NextInterval(now))
    elseif next(F.Aim2.Records) then
      due(F.Aim2RestoreDue)
    end
    if F.Settings.MortarEnabled then
      nextDelay = math.min(nextDelay, F.Mortar.NextInterval(now))
    end
    if _G.LexusConfig.IpadView then
      due(F.IpadDue)
    end
    if F.Dirty then
      due(F.SaveDue)
    end
    return nextDelay
  end

  function F.Wake()
    if F.Token.Stopped then
      return
    end
    local welcome = _G.LunarWelcomeRuntime
    if welcome and welcome.NeedsUpdate then
      F.WelcomeDue = 0
    end
    F.AimDue = 0
    if F.Aim2 then
      F.Aim2.Due = 0
    end
    if F.Mortar then
      F.Mortar.Due = 0
    end
    if F.BulletTrack then
      F.BulletTrack.Due = 0
    end
    local due = g_HackShooterVIP_ESPRunnerToken.Due
    if not due or 0.002 < due - g_HackShooterVIP_ESPNow() then
      g_HackShooterVIP_ESPSchedule(0.001)
    end
  end
end
do
  local F = _G.LunarFeatures
  local G = {
    Config = {
      AimTouchEnable = false,
      AimTouchHipIgKnock = false,
      AimTouchHipIgBot = false,
      AimTouchSGIgKnock = false,
      AimTouchSGIgBot = false,
      AimTouchHipVisCheck = false,
      AimTouchSGVisCheck = false,
      AimTouchHipfire = false,
      AimTouchSG = false,
      AimTouchSGAutoFire = false,
      AimTouchScopeAll = false,
      AimTouchScopeIgKnock = false,
      AimTouchScopeIgBot = false,
      AimTouchScopeVisCheck = false,
      AimTouchScopeSniper = false,
      AimTouchSniperIgKnock = false,
      AimTouchSniperIgBot = false,
      AimTouchSniperVisCheck = false,
      AimTouchMortar = false,
      EspFovCircle = false,
      FastCar = false,
      GodMode = false,
      CustomMagicBullet = false,
      AutoFireAll = false
    },
    Data = {
      AimTouchHipPrio = 1,
      AimTouchHipBone = 1,
      AimTouchHipCond = 1,
      AimTouchHipSpeed = 50,
      AimTouchHipFOV = 30,
      AimTouchHipDist = 250,
      AimTouchSGPrio = 1,
      AimTouchSGBone = 2,
      AimTouchSGCond = 1,
      AimTouchSGSpeed = 80,
      AimTouchSGFOV = 40,
      AimTouchSGDist = 30,
      AimTouchScopePrio = 1,
      AimTouchScopeBone = 2,
      AimTouchScopeCond = 1,
      AimTouchScopeSpeed = 40,
      AimTouchScopeFOV = 20,
      AimTouchScopeDist = 300,
      AimTouchScopePred = 0,
      AimTouchScopeRecoil = 0,
      AimTouchSniperPrio = 1,
      AimTouchSniperBone = 1,
      AimTouchSniperCond = 2,
      AimTouchSniperSpeed = 30,
      AimTouchSniperFOV = 20,
      AimTouchSniperDist = 400,
      AimTouchSniperPred = 0,
      AimTouchMortarPred = 0,
      AimTouchMortarFOV = 360,
      AimTouchHipFOVColor = 7,
      AimTouchSGFOVColor = 1,
      AimTouchScopeFOVColor = 6,
      AimTouchSniperFOVColor = 4,
      AimTouchMortarFOVColor = 5,
      AutoFireDist = 300,
      FastCarSpeed = 2000,
      MagicHead = 1.0,
      MagicBody = 1.0,
      MagicLegs = 1.0
    },
    State = {},
    VisCache = {},
    WeaponRecords = {}
  }
  F.GodV2 = G
  local Valid = g_HackShooterVIP_ESPValid
  local FVector = import("Vector")
  local PlayerMapMarker = {}

  function PlayerMapMarker.UpdateCanvasTransform(pc)
    g_HackShooterVIP_ESPUpdateCanvasTransform(pc)
    PlayerMapMarker._CanvasScaleX = g_HackShooterVIP_ShotESP.CanvasScaleX
  end

  function PlayerMapMarker.ScreenPixelToCanvasLocal(pc, point)
    local x, y, ox, oy = ESPShared.CanvasTransform(g_HackShooterVIP_ShotESP)
    return {
      X = point.X * x + ox,
      Y = point.Y * y + oy
    }
  end

  function G.GetEnemyTargetsFromActors(radius)
    local result = {}
    local player = GameplayData.GetPlayerCharacter()
    if not slua.isValid(player) then
      return result
    end
    local allCharacters = {}
    if GameplayData.GetAllPlayerCharacters then
      allCharacters = GameplayData.GetAllPlayerCharacters()
    elseif GameplayData.GameCharacters then
      for _, char in pairs(GameplayData.GameCharacters) do
        table.insert(allCharacters, char)
      end
    end
    local myTeam = player:GetTeamID()
    for _, actor in pairs(allCharacters) do
      if slua.isValid(actor) and actor ~= player and actor.GetTeamID and actor:IsAlive() and actor:GetTeamID() ~= myTeam then
        local dist = player:GetDistanceTo(actor)
        if radius >= dist then
          table.insert(result, actor)
        end
      end
    end
    return result
  end

  function G.AimTouch()
    local ok, err = pcall(function()
      if not G.Config.AimTouchEnable then
        return
      end
      local player = GameplayData.GetPlayerCharacter()
      if not slua.isValid(player) then
        return
      end
      local pc = player:GetPlayerControllerSafety()
      if not slua.isValid(pc) then
        return
      end
      local isFiring = (player.bIsWeaponFiring == true) or (player.bIsPressingFireBtn == true) or (pc.bIsWeaponFiring == true)
      local isADS = (player.bIsGunADS == true) or (player.bIsWeaponAiming == true)
      local weapon = player.WeaponManagerComponent and player.WeaponManagerComponent.CurrentWeaponReplicated
      if not weapon and type(player.GetCurrentShootWeapon) == "function" then
        weapon = player:GetCurrentShootWeapon()
      end
      local isShotgun = false
      local isSniper = false
      local isMortar = false
      local currentAmmo = 1
      if slua.isValid(weapon) then
        local wID = type(weapon.GetWeaponID) == "function" and weapon:GetWeaponID() or 0
        local wName = type(weapon.GetWeaponName) == "function" and weapon:GetWeaponName() or ""
        local wLow = wName:lower()
        if (104000 <= wID and wID < 105000) or (1040000 <= wID and wID < 1050000) or wName:find("S686") or wName:find("S1897") or wName:find("S12") or wName:find("DBS") or wName:find("M1014") or wName:find("NS2000") or wLow:find("shotgun") then
          isShotgun = true
        end
        if not isShotgun and ((103000 <= wID and wID < 104000) or (1030000 <= wID and wID < 1040000) or wName:find("Kar98") or wName:find("M24") or wName:find("AWM") or wName:find("Mosin") or wName:find("Win94") or wName:find("AMR") or wName:find("SKS") or wName:find("SLR") or wName:find("Mini") or wName:find("Mk14") or wName:find("QBU") or wName:find("Mk12") or wName:find("VSS")) then
          isSniper = true
        end
        if wName:lower():find("mortar") or wName:lower():find("cối") then
          isMortar = true
        end
        if type(weapon.GetCurrentAmmo) == "function" then
          currentAmmo = weapon:GetCurrentAmmo()
        elseif weapon.ShootWeaponComponent and type(weapon.ShootWeaponComponent.GetCurrentAmmo) == "function" then
          currentAmmo = weapon.ShootWeaponComponent:GetCurrentAmmo()
        elseif weapon.CurrentAmmo ~= nil then
          currentAmmo = weapon.CurrentAmmo
        end
      end
      if isShotgun and currentAmmo <= 0 then
        return
      end
      local cond = 2
      local prioMode = 1
      local boneIdx = 1
      local speedVal = 50
      local fovVal = 30
      local maxDistMeters = 50
      local useVisCheck = false
      local igKnock = false
      local igBot = false
      local predVal = 0
      local recoilCompVal = 0
      if isMortar and G.Config.AimTouchMortar then
        local isPlaced = false
        pcall(function()
          local mState = weapon and weapon.MortarState
          if mState == nil or mState == 2 then
            isPlaced = true
          end
        end)
        if not isPlaced then
          return
        end
        cond = 2
        prioMode = 1
        boneIdx = 4
        speedVal = 100
        fovVal = G.Data.AimTouchMortarFOV or 360
        maxDistMeters = 2000
        useVisCheck = false
        igKnock = false
        igBot = false
        predVal = G.Data.AimTouchMortarPred or 0
      elseif isShotgun and G.Config.AimTouchSG then
        cond = G.Data.AimTouchSGCond or 1
        if G.Config.AimTouchSGAutoFire then
          cond = 2
        end
        if cond == 1 and not isFiring then
          return
        end
        prioMode = G.Data.AimTouchSGPrio or 1
        boneIdx = G.Data.AimTouchSGBone or 2
        speedVal = G.Data.AimTouchSGSpeed or 80
        fovVal = G.Data.AimTouchSGFOV or 40
        maxDistMeters = G.Data.AimTouchSGDist or 30
        useVisCheck = G.Config.AimTouchSGVisCheck
        igKnock = G.Config.AimTouchSGIgKnock
        igBot = G.Config.AimTouchSGIgBot
        predVal = 50
      elseif isADS then
        if isSniper and G.Config.AimTouchScopeSniper then
          cond = G.Data.AimTouchSniperCond or 2
          if cond == 1 and not isFiring then
            return
          end
          prioMode = G.Data.AimTouchSniperPrio or 1
          boneIdx = G.Data.AimTouchSniperBone or 1
          speedVal = G.Data.AimTouchSniperSpeed or 30
          fovVal = G.Data.AimTouchSniperFOV or 20
          maxDistMeters = G.Data.AimTouchSniperDist or 400
          useVisCheck = G.Config.AimTouchSniperVisCheck
          igKnock = G.Config.AimTouchSniperIgKnock
          igBot = G.Config.AimTouchSniperIgBot
          predVal = G.Data.AimTouchSniperPred or 0
        elseif G.Config.AimTouchScopeAll then
          cond = G.Data.AimTouchScopeCond or 1
          if cond == 1 and not isFiring then
            return
          end
          prioMode = G.Data.AimTouchScopePrio or 1
          boneIdx = G.Data.AimTouchScopeBone or 2
          speedVal = G.Data.AimTouchScopeSpeed or 40
          fovVal = G.Data.AimTouchScopeFOV or 20
          maxDistMeters = G.Data.AimTouchScopeDist or 300
          useVisCheck = G.Config.AimTouchScopeVisCheck
          igKnock = G.Config.AimTouchScopeIgKnock
          igBot = G.Config.AimTouchScopeIgBot
          predVal = G.Data.AimTouchScopePred or 0
          recoilCompVal = G.Data.AimTouchScopeRecoil or 0
        else
          return
        end
      else
        if not G.Config.AimTouchHipfire then
          return
        end
        cond = G.Data.AimTouchHipCond or 1
        if cond == 1 and not isFiring then
          return
        end
        prioMode = G.Data.AimTouchHipPrio or 1
        boneIdx = G.Data.AimTouchHipBone or 1
        speedVal = G.Data.AimTouchHipSpeed or 50
        fovVal = G.Data.AimTouchHipFOV or 30
        maxDistMeters = G.Data.AimTouchHipDist or 250
        useVisCheck = G.Config.AimTouchHipVisCheck
        igKnock = G.Config.AimTouchHipIgKnock
        igBot = G.Config.AimTouchHipIgBot
      end
      local currentMaxDist = maxDistMeters * 100
      local enemies = G.GetEnemyTargetsFromActors(currentMaxDist)
      if not enemies or #enemies == 0 then
        return
      end
      local FVector2D = import("Vector2D")
      local UGameplayStatics = import("GameplayStatics")
      local KismetMathLibrary = import("KismetMathLibrary")
      local camManager = UGameplayStatics.GetPlayerCameraManager(pc, 0)
      if not slua.isValid(camManager) then
        return
      end
      local camLoc = camManager:GetCameraLocation()
      if not camLoc then
        return
      end
      local ui_util = require("client.common.ui_util")
      if not ui_util then
        return
      end
      local viewportSize = ui_util.GetViewportSize()
      if not viewportSize then
        return
      end
      local centerX = viewportSize.X * 0.5
      local centerY = viewportSize.Y * 0.5
      local FOV_RADIUS = fovVal / 100.0 * (viewportSize.X / 2.0)
      local bestTarget
      local bestScore = 99999999
      local selBoneName = "head"
      local boneCandidates = { "head", "Head", "head_01", "neck_01" }
      if boneIdx == 1 then
        selBoneName = "head"
        boneCandidates = { "head", "Head", "head_01", "neck_01" }
      elseif boneIdx == 2 then
        selBoneName = "spine_03"
        boneCandidates = { "spine_03", "spine_02", "Spine_03", "Spine_02", "spine_01", "Spine_01" }
      elseif boneIdx == 3 then
        selBoneName = "spine_01"
        boneCandidates = { "spine_01", "spine_02", "Spine_01", "pelvis", "Pelvis" }
      elseif boneIdx == 4 then
        selBoneName = "pelvis"
        boneCandidates = { "pelvis", "Pelvis" }
      elseif boneIdx == 5 then
        selBoneName = "calf_l"
        boneCandidates = { "calf_l", "Calf_L", "calf_r", "Calf_R", "thigh_l", "Thigh_L", "thigh_r", "Thigh_R", "foot_l", "foot_r" }
      end
      local zeroVec = g_HackShooterVIP_ESPV3 and g_HackShooterVIP_ESPV3(0, 0, 0) or FVector(0, 0, 0)
      local function getValidMeshBone(mesh, bn)
        local p = nil
        pcall(function()
          local exists = true
          if type(mesh.DoesSocketExist) == "function" then
            exists = mesh:DoesSocketExist(bn)
          elseif type(mesh.GetBoneIndex) == "function" then
            exists = (tonumber(mesh:GetBoneIndex(bn)) or -1) >= 0
          end
          if exists ~= false then
            local loc = (type(mesh.GetSocketLocation) == "function" and mesh:GetSocketLocation(bn))
              or (type(mesh.GetBoneLocation) == "function" and mesh:GetBoneLocation(bn))
            if loc and (loc.X ~= 0 or loc.Y ~= 0 or loc.Z ~= 0) then
              local compLoc = type(mesh.K2_GetComponentLocation) == "function" and mesh:K2_GetComponentLocation() or nil
              if compLoc and math.abs(loc.X - compLoc.X) < 1.0 and math.abs(loc.Y - compLoc.Y) < 1.0 and math.abs(loc.Z - compLoc.Z) < 1.0 then
                return
              end
              p = { X = loc.X, Y = loc.Y, Z = loc.Z }
            end
          end
        end)
        return p
      end
      local function resolveEnemyBonePos(actor)
        if not slua.isValid(actor) then return nil end
        local mesh = actor.Mesh
        if slua.isValid(mesh) then
          pcall(function()
            mesh.MeshComponentUpdateFlag = 0
            if type(mesh.RefreshBoneTransforms) == "function" then
              mesh:RefreshBoneTransforms()
            end
          end)
        end
        local pos = nil
        if slua.isValid(mesh) then
          for _, bname in ipairs(boneCandidates) do
            pos = getValidMeshBone(mesh, bname)
            if pos then return pos end
          end
          if boneIdx ~= 1 then
            local hp = getValidMeshBone(mesh, "head") or getValidMeshBone(mesh, "Head")
            local pp = getValidMeshBone(mesh, "pelvis") or getValidMeshBone(mesh, "Pelvis")
            if hp and pp then
              local f = (boneIdx == 2 and 0.60) or (boneIdx == 3 and 0.30) or (boneIdx == 4 and 0.0) or -0.55
              return { X = pp.X + (hp.X - pp.X) * f, Y = pp.Y + (hp.Y - pp.Y) * f, Z = pp.Z + (hp.Z - pp.Z) * f }
            end
          end
        end
        for _, bname in ipairs(boneCandidates) do
          pcall(function()
            if type(actor.GetBonePos) == "function" then
              local p = actor:GetBonePos(bname, zeroVec)
              if p and (p.X ~= 0 or p.Y ~= 0 or p.Z ~= 0) then pos = { X = p.X, Y = p.Y, Z = p.Z } end
            end
          end)
          if pos then return pos end
        end
        if boneIdx ~= 1 and slua.isValid(mesh) then
          pcall(function()
            local hp = getValidMeshBone(mesh, "head") or getValidMeshBone(mesh, "Head")
              or (type(actor.GetBonePos) == "function" and actor:GetBonePos("Head", zeroVec))
            if hp and (hp.X ~= 0 or hp.Y ~= 0 or hp.Z ~= 0) then
              local zDrop = (boneIdx == 2 and 29.55) or (boneIdx == 3 and 48.0) or (boneIdx == 4 and 62.0) or 105.0
              if actor.bIsProne == true then zDrop = zDrop * 0.25 elseif actor.bIsCrouched == true then zDrop = zDrop * 0.65 end
              pos = { X = hp.X, Y = hp.Y, Z = hp.Z - zDrop }
            end
          end)
          if pos then return pos end
        end
        -- Bone lookup uses Mesh:GetSocketLocation / GetBoneLocation, actor:GetBonePos & head offset above
        pcall(function()
          if type(actor.K2_GetActorLocation) == "function" then
            local p = actor:K2_GetActorLocation()
            if p and (p.X ~= 0 or p.Y ~= 0 or p.Z ~= 0) then
              local zOff = (boneIdx == 1 and 55) or (boneIdx == 2 and 16) or (boneIdx == 3 and 0) or (boneIdx == 4 and -12) or (boneIdx == 5 and -52) or 0
              if actor.bIsProne == true then zOff = (boneIdx == 1 and 8) or 0 elseif actor.bIsCrouched == true then zOff = zOff * 0.55 end
              pos = { X = p.X, Y = p.Y, Z = p.Z + zOff }
            end
          end
        end)
        return pos
      end
      for i, target in ipairs(enemies) do
        if slua.isValid(target) then
          pcall(function()
            if slua.isValid(target.Mesh) then
              target.Mesh.MeshComponentUpdateFlag = 0
            end
          end)
          if not igKnock or target.HealthStatus ~= 1 then
            if igBot then
              local tIsBot = false
              if target.bIsAI == true or target.IsAI == true then
                tIsBot = true
              end
              local pState = target.PlayerState
              if slua.isValid(pState) and (pState.bIsABot or pState.bIsBot) then
                tIsBot = true
              end
              if tIsBot then
                goto lbl_779
              end
            end
            if useVisCheck then
              local curTime = os.clock()
              local tId = type(target.GetUniqueID) == "function" and target:GetUniqueID() or tostring(target)
              G.VisCache = G.VisCache or {}
              if not G.VisCache[tId] or curTime - G.VisCache[tId].time > 0.2 then
                local isHidden = true
                pcall(function()
                  if pc:LineOfSightTo(target, camLoc, true) or pc:LineOfSightTo(target) then
                    isHidden = false
                  end
                end)
                G.VisCache[tId] = {hidden = isHidden, time = curTime}
              end
              if G.VisCache[tId].hidden then
                goto lbl_779
              end
            end
            local tPos = resolveEnemyBonePos(target)
            if tPos and (tPos.X ~= 0 or tPos.Y ~= 0 or tPos.Z ~= 0) then
              local screen = FVector2D()
              local worldPt = g_HackShooterVIP_ESPV3 and g_HackShooterVIP_ESPV3(tPos.X, tPos.Y, tPos.Z) or FVector(tPos.X, tPos.Y, tPos.Z)
              local success, outScreen = pc:ProjectWorldLocationToScreen(worldPt, screen, false)
              if outScreen then screen = outScreen end
              if success and not (screen.X <= 0) and not (screen.Y <= 0) then
                local dx = screen.X - centerX
                local dy = screen.Y - centerY
                local distScreen = math.sqrt(dx * dx + dy * dy)
                if not (FOV_RADIUS < distScreen) then
                  local currentScore = distScreen
                  if prioMode == 2 then
                    currentScore = player:GetDistanceTo(target)
                  elseif prioMode == 3 then
                    currentScore = target.Health or 100
                  elseif prioMode == 4 then
                    local hp = target.Health or 100
                    local maxhp = target.HealthMax or 100
                    if maxhp <= 0 then
                      maxhp = 100
                    end
                    currentScore = hp / maxhp
                  end
                  if bestScore > currentScore then
                    bestScore = currentScore
                    bestTarget = target
                  end
                end
              end
            end
          end
        end
        ::lbl_779::
      end
      if not slua.isValid(bestTarget) then
        return
      end
      local finalBonePos = resolveEnemyBonePos(bestTarget)
      if not finalBonePos or finalBonePos.X == 0 and finalBonePos.Y == 0 and finalBonePos.Z == 0 then
        return
      end
      local tVelocity
      pcall(function()
        if type(bestTarget.GetVelocity) == "function" then
          tVelocity = bestTarget:GetVelocity()
        end
      end)
      if isMortar and G.Config.AimTouchMortar and 0 < predVal then
        pcall(function()
          if tVelocity and (tVelocity.X ~= 0 or tVelocity.Y ~= 0) then
            local approxDist = player:GetDistanceTo(bestTarget) / 100.0
            local approxToF = approxDist / 100.0
            local predScale = predVal / 50.0
            finalBonePos.X = finalBonePos.X + tVelocity.X * approxToF * predScale
            finalBonePos.Y = finalBonePos.Y + tVelocity.Y * approxToF * predScale
          end
        end)
      end
      if not isMortar and 0 < predVal then
        pcall(function()
          local vel = nil
          local veh = bestTarget.CurrentVehicle
          if slua.isValid(veh) and veh.ReplicatedMovement and veh.ReplicatedMovement.LinearVelocity then
            vel = veh.ReplicatedMovement.LinearVelocity
          elseif tVelocity then
            vel = tVelocity
          end
          if vel and (vel.X ~= 0 or vel.Y ~= 0 or vel.Z ~= 0) then
            local bSpeed = 80000.0
            local swc = weapon and weapon.ShootWeaponComponent
            local swe = swc and swc.ShootWeaponEntityComponent
            if swe then
              local br = tonumber(swe.BulletFireSpeed or swe.BulletRange)
              if br and br > 1000 then bSpeed = br end
            end
            local distCm = player:GetDistanceTo(bestTarget)
            local ToF = (distCm / bSpeed) * (predVal / 50.0)
            finalBonePos.X = finalBonePos.X + vel.X * ToF
            finalBonePos.Y = finalBonePos.Y + vel.Y * ToF
            finalBonePos.Z = finalBonePos.Z + vel.Z * ToF
          end
        end)
      end
      if 0 < recoilCompVal and isFiring and isADS then
        local distM = (player:GetDistanceTo(bestTarget) or 0) / 100.0
        finalBonePos.Z = finalBonePos.Z - distM * (recoilCompVal / 50.0) * 1.25
      end
      local aimTargetVec = g_HackShooterVIP_ESPV3 and g_HackShooterVIP_ESPV3(finalBonePos.X, finalBonePos.Y, finalBonePos.Z) or FVector(finalBonePos.X, finalBonePos.Y, finalBonePos.Z)
      local rot = KismetMathLibrary.FindLookAtRotation(camLoc, aimTargetVec)
      if not rot then
        return
      end
      local currentRot = pc:GetControlRotation()
      if not currentRot then
        return
      end
      local baseRot = currentRot
      if isADS and type(camManager.GetCameraRotation) == "function" then
        local camRot = camManager:GetCameraRotation()
        if camRot then baseRot = camRot end
      end
      local deltaYaw = rot.Yaw - baseRot.Yaw
      local deltaPitch = rot.Pitch - baseRot.Pitch
      if 180 < deltaYaw then
        deltaYaw = deltaYaw - 360
      end
      if deltaYaw < -180 then
        deltaYaw = deltaYaw + 360
      end
      if 180 < deltaPitch then
        deltaPitch = deltaPitch - 360
      end
      if deltaPitch < -180 then
        deltaPitch = deltaPitch + 360
      end
      local smoothFactor = 1.0
      if isShotgun then
        if speedVal < 90 then
          smoothFactor = math.max(0.45, math.min(1.0, speedVal / 100.0))
        end
      elseif speedVal < 95 then
        smoothFactor = math.max(0.05, math.min(1.0, speedVal / 100.0))
      end
      local finalPitch = currentRot.Pitch + deltaPitch * smoothFactor
      local finalYaw = currentRot.Yaw + deltaYaw * smoothFactor
      if isMortar and G.Config.AimTouchMortar then
        local targetPos = {
          X = finalBonePos.X,
          Y = finalBonePos.Y,
          Z = finalBonePos.Z
        }
        local launchPos = camLoc
        pcall(function()
          if player.K2_GetActorLocation then
            local pLoc = player:K2_GetActorLocation()
            if pLoc then
              launchPos = {
                X = pLoc.X,
                Y = pLoc.Y,
                Z = pLoc.Z + 50
              }
            end
          end
        end)
        local CalcMortarTrajectory = function(V, G, tX, tY, tZ)
          local mDx = math.sqrt((tX - launchPos.X) ^ 2 + (tY - launchPos.Y) ^ 2) - 80
          if mDx < 500 then
            mDx = 500
          end
          local mDy = tZ - launchPos.Z
          local minVSq = G * (mDy + math.sqrt(mDx * mDx + mDy * mDy))
          if minVSq > V * V then
            V = math.sqrt(minVSq) + 100
          end
          local v2 = V * V
          local root = v2 * v2 - G * (G * mDx * mDx + 2 * mDy * v2)
          if 0 <= root then
            local angleRad = math.atan((v2 + math.sqrt(root)) / (G * mDx))
            local deg = math.deg(angleRad)
            if 35 <= deg and deg <= 89.5 then
              return true, deg, mDx / (V * math.cos(angleRad)), mDx
            end
          end
          return false, 45, 0, mDx
        end
        local vNear, gNear = 9070, 2744.0
        local vFar, gFar = 12520, 3920.0
        local vUltra, gUltra = 16800, 4410.0
        local isValid, physAngle, ToF, finalDx = false, 45, 0, 0
        local okNear, angNear, tofNear, dxN = CalcMortarTrajectory(vNear, gNear, targetPos.X, targetPos.Y, targetPos.Z)
        local okFar, angFar, tofFar, dxF = CalcMortarTrajectory(vFar, gFar, targetPos.X, targetPos.Y, targetPos.Z)
        local okUltra, angUltra, tofUltra, dxU = CalcMortarTrajectory(vUltra, gUltra, targetPos.X, targetPos.Y, targetPos.Z)
        if okNear and dxN <= 25000 then
          isValid, physAngle, ToF, finalDx = okNear, angNear, tofNear, dxN
        elseif okFar and dxF <= 40000 then
          isValid, physAngle, ToF, finalDx = okFar, angFar, tofFar, dxF
        elseif okUltra then
          isValid, physAngle, ToF, finalDx = okUltra, angUltra, tofUltra, dxU
        elseif okNear then
          isValid, physAngle, ToF, finalDx = okNear, angNear, tofNear, dxN
        end
        local targetCameraPitch = (physAngle - 45) / 43.0 * 90.0 - 60.0
        local targetCameraYaw = rot.Yaw
        local deltaPitchMortar = targetCameraPitch - currentRot.Pitch
        local deltaYawMortar = targetCameraYaw - currentRot.Yaw
        if 180 < deltaPitchMortar then
          deltaPitchMortar = deltaPitchMortar - 360
        end
        if deltaPitchMortar < -180 then
          deltaPitchMortar = deltaPitchMortar + 360
        end
        if 180 < deltaYawMortar then
          deltaYawMortar = deltaYawMortar - 360
        end
        if deltaYawMortar < -180 then
          deltaYawMortar = deltaYawMortar + 360
        end
        finalPitch = currentRot.Pitch + deltaPitchMortar * smoothFactor
        finalYaw = currentRot.Yaw + deltaYawMortar * smoothFactor
      end
      while finalPitch > 180 do finalPitch = finalPitch - 360 end
      while finalPitch < -180 do finalPitch = finalPitch + 360 end
      if finalPitch < -75 then finalPitch = -75 elseif finalPitch > 75 then finalPitch = 75 end
      while finalYaw > 180 do finalYaw = finalYaw - 360 end
      while finalYaw < -180 do finalYaw = finalYaw + 360 end
      local finalRot = {
        Pitch = finalPitch,
        Yaw = finalYaw,
        Roll = 0
      }
      local okRot, accepted = pcall(pc.SetControlRotation, pc, finalRot, "AimTouch")
      if not okRot or accepted == false then
        local FRotator = import("Rotator")
        if FRotator then
          local r = FRotator(finalPitch, finalYaw, 0)
          local ok2, acc2 = pcall(pc.SetControlRotation, pc, r, "AimTouch")
          if not ok2 or acc2 == false then
            pcall(pc.SetControlRotation, pc, r)
          end
        end
      end
      if isShotgun and G.Config.AimTouchSGAutoFire then
        pcall(function()
          local distToTarget = player:GetDistanceTo(bestTarget) / 100
          if distToTarget <= maxDistMeters and math.abs(deltaYaw) <= 4.5 and math.abs(deltaPitch) <= 4.5 then
            local canSee = true
            pcall(function() canSee = (pc:LineOfSightTo(bestTarget, camLoc, true) == true) or (pc:LineOfSightTo(bestTarget) == true) end)
            if canSee then
              G.HoldFire("shotgun", player, weapon)
            end
          end
        end)
      end
    end)
    if not ok then
      G.ReportError("AimTouchV2", err)
    end
  end

  G.FovCircleOverlay = {
    Container = nil,
    WidgetSlot = nil,
    Lines = {},
    NumSegments = 45,
    Thickness = 1.5,
    LastRadius = -1,
    LastColor = -1,
    LastCX = -1,
    LastCY = -1,
    PrecalcMath = nil
  }
  local GetFOVColor = function(idx)
    if idx == 1 then
      return 1.0, 0.0, 0.0
    end
    if idx == 2 then
      return 0.0, 1.0, 0.0
    end
    if idx == 3 then
      return 0.0, 0.0, 1.0
    end
    if idx == 4 then
      return 1.0, 1.0, 0.0
    end
    if idx == 5 then
      return 0.65, 0.15, 1.0
    end
    if idx == 6 then
      return 0.0, 1.0, 1.0
    end
    if idx == 7 then
      return 1.0, 1.0, 1.0
    end
    return 1.0, 1.0, 1.0
  end

  function G.FovCircleOverlay.Create()
    if G.FovCircleOverlay.Container and slua.isValid(G.FovCircleOverlay.Container) then
      return true
    end
    local ParentCanvas
    pcall(function()
      local InGameUITools = require("GameLua.Mod.BaseMod.Common.UI.InGameUITools")
      local MainUI = InGameUITools.GetMainControlBaseUI()
      if slua.isValid(MainUI) then
        if slua.isValid(MainUI.CanvasPanel_0) then
          ParentCanvas = MainUI.CanvasPanel_0
        elseif slua.isValid(MainUI.CanvasPanel_42) then
          ParentCanvas = MainUI.CanvasPanel_42
        end
      end
    end)
    if not ParentCanvas or not slua.isValid(ParentCanvas) then
      return false
    end
    local Container
    pcall(function()
      Container = CGame:NewObjectFromPath("/Script/UMG.CanvasPanel", ParentCanvas)
    end)
    if not Container or not slua.isValid(Container) then
      return false
    end
    local FVector2D = import("Vector2D") or _G.FVector2D
    for i = 1, G.FovCircleOverlay.NumSegments do
      local border
      pcall(function()
        border = CGame:NewObjectFromPath("/Script/UMG.Border", Container)
      end)
      if border and slua.isValid(border) then
        pcall(function()
          border.RenderTransformPivot = FVector2D(0, 0.5)
          border:SetRenderTransformPivot(FVector2D(0, 0.5))
          border:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
        end)
        do
          local slot = Container:AddChildToCanvas(border)
          if slot then
            pcall(function()
              slot:SetAlignment(FVector2D(0, 0.5))
            end)
          end
          G.FovCircleOverlay.Lines[i] = {widget = border, slot = slot}
        end
      end
    end
    local MainSlot
    pcall(function()
      MainSlot = ParentCanvas:AddChildToCanvas(Container)
    end)
    if MainSlot then
      pcall(function()
        MainSlot:SetAutoSize(false)
        MainSlot:SetSize(FVector2D(0, 0))
        MainSlot:SetZOrder(995)
        MainSlot:SetAlignment(FVector2D(0, 0))
        MainSlot:SetPosition(FVector2D(0, 0))
      end)
    end
    G.FovCircleOverlay.Container = Container
    G.FovCircleOverlay.WidgetSlot = MainSlot
    return true
  end

  function G.FovCircleOverlay.Update(pc, player)
    if not G.Config.EspFovCircle then
      if G.FovCircleOverlay.Container and slua.isValid(G.FovCircleOverlay.Container) then
        pcall(function()
          G.FovCircleOverlay.Container:SetWidgetVisibility(UEnums.ESlateVisibility.Collapsed)
        end)
        G.FovCircleOverlay.LastRadius = -1
      end
      return
    end
    local fovVal = 30
    local colIdx = 7
    local cData = G.Data
    local WEAPON_TYPE = G.WeaponType or "NORMAL"
    local isADS = player.bIsGunADS or false
    if WEAPON_TYPE == "MORTAR" then
      fovVal = cData.AimTouchMortarFOV or 360
      colIdx = tonumber(cData.AimTouchMortarFOVColor) or 5
    elseif WEAPON_TYPE == "CROSSBOW" then
      fovVal = cData.AimTouchCrossbowFOV or 40
      colIdx = tonumber(cData.AimTouchSGFOVColor) or 1
    elseif WEAPON_TYPE == "BOW" then
      fovVal = cData.AimTouchBowFOV or 40
      colIdx = tonumber(cData.AimTouchSGFOVColor) or 1
    elseif WEAPON_TYPE == "SHOTGUN" then
      fovVal = cData.AimTouchSGFOV or 40
      colIdx = tonumber(cData.AimTouchSGFOVColor) or 1
    elseif isADS then
      if WEAPON_TYPE == "SNIPER" then
        fovVal = cData.AimTouchSniperFOV or 20
        colIdx = tonumber(cData.AimTouchSniperFOVColor) or 4
      else
        fovVal = cData.AimTouchScopeFOV or 30
        colIdx = tonumber(cData.AimTouchScopeFOVColor) or 6
      end
    else
      fovVal = cData.AimTouchHipFOV or 30
      colIdx = tonumber(cData.AimTouchHipFOVColor) or 7
    end
    local rawCX = G.CenterX or 960
    local rawCY = G.CenterY or 540
    local vpX = G.ViewportX or 1920
    if PlayerMapMarker and PlayerMapMarker.UpdateCanvasTransform then
      pcall(function()
        PlayerMapMarker.UpdateCanvasTransform(pc)
      end)
    end
    local FVector2D = import("Vector2D") or _G.FVector2D
    local screenCenter = FVector2D and FVector2D(rawCX, rawCY) or {X = rawCX, Y = rawCY}
    local canvasCenter = {X = rawCX, Y = rawCY}
    pcall(function()
      canvasCenter = PlayerMapMarker.ScreenPixelToCanvasLocal(pc, screenCenter)
    end)
    local centerX = canvasCenter.X
    local centerY = canvasCenter.Y
    local rawRadius = fovVal / 100.0 * (vpX / 2.0)
    local scaleX = PlayerMapMarker and PlayerMapMarker._CanvasScaleX or 1.0
    local targetRadius = rawRadius * scaleX
    if G.FovCircleOverlay.Container and slua.isValid(G.FovCircleOverlay.Container) then
      local parent
      pcall(function()
        parent = G.FovCircleOverlay.Container:GetParent()
      end)
      if not parent or not slua.isValid(parent) then
        G.FovCircleOverlay.Container = nil
      end
    end
    if not G.FovCircleOverlay.Create() then
      return
    end
    pcall(function()
      G.FovCircleOverlay.Container:SetWidgetVisibility(UEnums.ESlateVisibility.SelfHitTestInvisible)
    end)
    if math.abs(G.FovCircleOverlay.LastRadius - targetRadius) < 0.5 and G.FovCircleOverlay.LastColor == colIdx and 0.5 > math.abs(G.FovCircleOverlay.LastCX - centerX) and 0.5 > math.abs(G.FovCircleOverlay.LastCY - centerY) then
      return
    end
    G.FovCircleOverlay.LastRadius = targetRadius
    G.FovCircleOverlay.LastColor = colIdx
    G.FovCircleOverlay.LastCX = centerX
    G.FovCircleOverlay.LastCY = centerY
    local FLinearColor = import("LinearColor") or _G.FLinearColor
    local r, g, b = GetFOVColor(colIdx)
    local dim = 0.55
    local color = FLinearColor and FLinearColor(r * dim, g * dim, b * dim, 1.0) or {
      R = r * dim * 255,
      G = g * dim * 255,
      B = b * dim * 255,
      A = 255
    }
    local numSegments = G.FovCircleOverlay.NumSegments
    if not G.FovCircleOverlay.PrecalcMath then
      G.FovCircleOverlay.PrecalcMath = {}
      local angleStep = 360.0 / numSegments
      local math_cos = math.cos
      local math_sin = math.sin
      local math_rad = math.rad
      local math_atan2 = math.atan2 or math.atan
      for i = 1, numSegments do
        local angle1 = math_rad((i - 1) * angleStep)
        local angle2 = math_rad(i * angleStep)
        local c1, s1 = math_cos(angle1), math_sin(angle1)
        local c2, s2 = math_cos(angle2), math_sin(angle2)
        local dx_unit = c2 - c1
        local dy_unit = s2 - s1
        local dist_unit = math.sqrt(dx_unit * dx_unit + dy_unit * dy_unit)
        local angleDeg = math.deg(math_atan2(dy_unit, dx_unit))
        G.FovCircleOverlay.PrecalcMath[i] = {
          c1 = c1,
          s1 = s1,
          dist_unit = dist_unit,
          angleDeg = angleDeg
        }
      end
    end
    pcall(function()
      local FVector2D = import("Vector2D") or _G.FVector2D
      for i = 1, numSegments do
        local mathData = G.FovCircleOverlay.PrecalcMath[i]
        local x1 = targetRadius * mathData.c1
        local y1 = targetRadius * mathData.s1
        local dist = targetRadius * mathData.dist_unit
        local line = G.FovCircleOverlay.Lines[i]
        if line and line.slot and slua.isValid(line.slot) then
          line.slot:SetPosition(FVector2D(centerX + x1, centerY + y1))
          line.slot:SetSize(FVector2D(dist + 0.8, G.FovCircleOverlay.Thickness))
          line.widget:SetRenderAngle(mathData.angleDeg)
          line.widget:SetBrushColor(color)
        end
      end
    end)
  end

  function G.CleanUpFovCircleOverlay()
    if G.FovCircleOverlay and G.FovCircleOverlay.Container and slua.isValid(G.FovCircleOverlay.Container) then
      pcall(function()
        G.FovCircleOverlay.Container:RemoveFromParent()
      end)
      pcall(function()
        G.FovCircleOverlay.Container:ConditionalBeginDestroy()
      end)
    end
    if G.FovCircleOverlay then
      G.FovCircleOverlay.Container = nil
      G.FovCircleOverlay.WidgetSlot = nil
      G.FovCircleOverlay.LastRadius = -1
    end
  end

  function G.ReleaseAutoFire()
    if not G.State.IsAutoFiring then
      return
    end
    G.State.IsAutoFiring = false
    local heldWeapon = G.State.FireWeapon
    G.State.FireWeapon = nil
    if Valid(heldWeapon) and type(heldWeapon.StopFire) == "function" then
      pcall(heldWeapon.StopFire, heldWeapon)
    end
    pcall(function()
      local p = GameplayData.GetPlayerCharacter()
      if not Valid(p) then
        return
      end
      p.bIsWeaponFiring = false
      if type(p.SetIsWeaponFiring) == "function" then
        p:SetIsWeaponFiring(false)
      end
      local pc = p:GetPlayerControllerSafety()
      if Valid(pc) and type(pc.SetIsWeaponFiring) == "function" then
        pc:SetIsWeaponFiring(false)
      end
      local mgr = p.WeaponManagerComponent
      if Valid(mgr) then
        mgr.bIsWeaponFiring = false
      end
      local w = p:GetCurrentWeapon()
      if Valid(w) and type(w.StopFire) == "function" then
        w:StopFire()
      end
    end)
  end

  function G.SetEnabled(v)
    local on = v == true or v == 1
    if on then
      F.SetAimMode(0)
    else
      G.ReleaseAutoFire()
    end
    G.Config.AimTouchEnable = on
    if on and not G.Config.AimTouchHipfire and not G.Config.AimTouchScopeAll and not G.Config.AimTouchSG and not G.Config.AimTouchScopeSniper then
      G.Config.AimTouchHipfire = true
      G.Config.AimTouchScopeAll = true
      G.Config.AimTouchSG = true
      G.Config.AimTouchScopeSniper = true
    end
    if F.Wake then
      F.Wake()
    end
    return true
  end

  function G.RestoreWeapons(keep)
    for entity, old in pairs(G.WeaponRecords) do
      if not keep or not keep[entity] then
        pcall(function()
          if Valid(entity) then
            entity.BulletFireSpeed = old.BulletFireSpeed
            entity.ShootInterval = old.ShootInterval
          end
        end)
        G.WeaponRecords[entity] = nil
      end
    end
  end

  function G.SetFastShoot(v)
    G.Config.GodMode = v == true or v == 1
    if not G.Config.GodMode then
      G.RestoreWeapons()
    end
    if F.Wake then
      F.Wake()
    end
  end

  function G.FastShootTick(p)
    local keep = {}
    if G.Config.GodMode then
      pcall(function()
        local mgr = p.WeaponManagerComponent
        local w = Valid(mgr) and mgr.GetCurrentWeapon and mgr:GetCurrentWeapon()
        if not Valid(w) and p.GetCurrentShootWeapon then
          w = p:GetCurrentShootWeapon()
        end
        if not Valid(w) and p.GetCurrentWeapon then
          w = p:GetCurrentWeapon()
        end
        if not Valid(w) then
          return
        end
        local apply = function(e)
          if not Valid(e) or keep[e] then
            return
          end
          keep[e] = true
          pcall(function()
            if not G.WeaponRecords[e] then
              G.WeaponRecords[e] = {
                BulletFireSpeed = e.BulletFireSpeed,
                ShootInterval = e.ShootInterval
              }
            end
            e.BulletFireSpeed = 1.5E10
            e.ShootInterval = 1.0E-4
          end)
        end
        apply(w.ShootWeaponEntity_GEN_VARIABLE)
        apply(w.ShootWeaponEntity)
        if Valid(w.ShootWeaponComponent) then
          apply(w.ShootWeaponComponent.ShootWeaponEntityComponent)
        end
      end)
    end
    G.RestoreWeapons(keep)
  end

  G.MagicRecords = {}
  local magicFirst = function(a)
    if a and type(a.Num) == "function" and a:Num() > 0 and type(a.Get) == "function" then
      return a:Get(0)
    end
    if type(a) == "table" then
      return a[1]
    end
  end
  local magicWrite = function(a, elem)
    if type(a.Set) == "function" then
      a:Set(0, elem)
    else
      a[1] = elem
    end
  end
  local magicScale = function(body, original, scale)
    local geom = body.AggGeom
    for _, kind in ipairs({
      "Box",
      "Sphere",
      "Sphyl"
    }) do
      local prop = kind .. "Elems"
      local a = geom and geom[prop] or body[prop]
      local elem = magicFirst(a)
      if elem then
        if not original[kind] then
          if kind == "Box" then
            original[kind] = {
              X = elem.X,
              Y = elem.Y,
              Z = elem.Z
            }
          elseif kind == "Sphere" then
            original[kind] = {
              Radius = elem.Radius
            }
          else
            original[kind] = {
              Radius = elem.Radius,
              Length = elem.Length
            }
          end
        end
        for field, old in pairs(original[kind]) do
          elem[field] = old * scale
        end
        magicWrite(a, elem)
        if geom then
          geom[prop] = a
          body.AggGeom = geom
        else
          body[prop] = a
        end
      end
    end
  end
  local magicRefresh = function(rec)
    for mesh in pairs(rec.Meshes) do
      if Valid(mesh) then
        pcall(function()
          if mesh.SetPhysicsAsset then
            mesh:SetPhysicsAsset(rec.Asset)
          end
          mesh.PhysicsAssetOverride = rec.Asset
        end)
      else
        rec.Meshes[mesh] = nil
      end
    end
  end

  function G.RestoreMagic()
    for asset, rec in pairs(G.MagicRecords) do
      for body, item in pairs(rec.Bodies) do
        if Valid(body) then
          pcall(magicScale, body, item.Original, 1.0)
        end
      end
      if Valid(asset) then
        magicRefresh(rec)
      end
    end
    G.MagicRecords = {}
    G.MagicNextScan = nil
  end

  function G.SetMagic(v)
    G.Config.CustomMagicBullet = v == true or v == 1
    if not G.Config.CustomMagicBullet then
      G.RestoreMagic()
    end
    if F.Wake then
      F.Wake()
    end
  end

  function G.MagicTick(localPlayer)
    if not G.Config.CustomMagicBullet then
      if next(G.MagicRecords) then
        G.RestoreMagic()
      end
      return
    end
    local head, body, legs = G.Data.MagicHead or 1, G.Data.MagicBody or 1, G.Data.MagicLegs or 1
    local hash = tostring(head) .. ":" .. tostring(body) .. ":" .. tostring(legs)
    local now = F.Now()
    if G.MagicHash == hash and G.MagicNextScan and now < G.MagicNextScan then
      return
    end
    G.MagicHash = hash
    G.MagicNextScan = now + 0.25
    local scales = {
      head = head,
      neck_01 = head,
      pelvis = body,
      spine_01 = body,
      spine_02 = body,
      spine_03 = body,
      thigh_l = legs,
      thigh_r = legs,
      calf_l = legs,
      calf_r = legs,
      foot_l = legs,
      foot_r = legs
    }
    local all = {}
    pcall(function()
      if GameplayData.GetAllPlayerCharacters then
        all = GameplayData.GetAllPlayerCharacters() or {}
      elseif GameplayData.GameCharacters then
        for _, actor in pairs(GameplayData.GameCharacters) do
          all[#all + 1] = actor
        end
      end
    end)
    for _, enemy in pairs(all) do
      pcall(function()
        if not Valid(enemy) or enemy == localPlayer or enemy.TeamID == localPlayer.TeamID then
          return
        end
        if type(enemy.IsDead) == "function" and enemy:IsDead() then
          return
        end
        local mesh = enemy.Mesh or type(enemy.getAvatarComponent2) == "function" and enemy:getAvatarComponent2()
        if not Valid(mesh) then
          return
        end
        local asset = mesh.PhysicsAssetOverride
        if not Valid(asset) and mesh.SkeletalMesh then
          asset = mesh.SkeletalMesh.PhysicsAsset
        end
        if not Valid(asset) or not asset.SkeletalBodySetups then
          return
        end
        local rec = G.MagicRecords[asset]
        if not rec then
          rec = {
            Asset = asset,
            Bodies = {},
            Meshes = {}
          }
          G.MagicRecords[asset] = rec
        end
        local newMesh = not rec.Meshes[mesh]
        rec.Meshes[mesh] = true
        if rec.Hash ~= hash then
          local setups = asset.SkeletalBodySetups
          local count = type(setups.Num) == "function" and setups:Num() or #setups
          for i = 1, math.min(count, 50) do
            local setup = type(setups.Get) == "function" and setups:Get(i - 1) or setups[i]
            if Valid(setup) then
              pcall(function()
                local name = string.lower(tostring(setup.BoneName))
                for bone, scale in pairs(scales) do
                  if string.find(name, bone, 1, true) then
                    local item = rec.Bodies[setup] or {
                      Original = {}
                    }
                    rec.Bodies[setup] = item
                    magicScale(setup, item.Original, scale)
                    break
                  end
                end
              end)
            end
          end
          rec.Hash = hash
          magicRefresh(rec)
        elseif newMesh then
          if mesh.SetPhysicsAsset then
            mesh:SetPhysicsAsset(asset)
          end
          mesh.PhysicsAssetOverride = asset
        end
      end)
    end
  end

  function G.ReportError(area, err)
    local now = os.clock()
    G.ErrorAt = G.ErrorAt or {}
    if G.ErrorAt[area] and now - G.ErrorAt[area] < 5 then
      return
    end
    G.ErrorAt[area] = now
    if F.Error then
      F.Error(area, err)
    end
    print("[HackShooter] " .. tostring(area) .. ": " .. tostring(err))
  end

  G.AF = G.AF or { streak = 0, traceOk = nil }
  G.AF.sockets = { "head", "neck_01", "spine_02", "pelvis" }

  function G.AutoFireSamplePoints(target)
    local points = {}
    local mesh = target.Mesh
    if Valid(mesh) then
      for _, name in ipairs(G.AF.sockets) do
        local ok, loc = pcall(function()
          if mesh.DoesSocketExist and mesh:DoesSocketExist(name) == false then
            return nil
          end
          return mesh:GetSocketLocation(name)
        end)
        if ok and loc and tonumber(loc.X) then
          points[#points + 1] = loc
        end
      end
    end
    local okO, origin = pcall(function()
      return target:K2_GetActorLocation()
    end)
    if okO and origin and tonumber(origin.X) then
      points[#points + 1] = origin
    end
    return points
  end

  function G.AutoFireSegmentBlocked(pc, from, to, target)
    local ok, hit = pcall(function()
      local world = pc:GetWorld()
      return UKismetSystemLibrary.LineTraceSingle(world, from, to, 0, false, { target }, 0, {}, true)
    end)
    if not ok then
      return nil
    end
    return hit == true
  end

  function G.IsTargetVisible(pc, target)
    local okL, los = pcall(function()
      return pc:LineOfSightTo(target) == true
    end)
    if not okL or not los then
      return false
    end
    local okE, eye = pcall(function()
      return pc.PlayerCameraManager:GetCameraLocation()
    end)
    if not okE or not eye or not tonumber(eye.X) then
      return true
    end
    local points = G.AutoFireSamplePoints(target)
    if #points == 0 then
      return true
    end
    local checked = false
    for _, p in ipairs(points) do
      local blocked = G.AutoFireSegmentBlocked(pc, eye, p, target)
      if blocked == false then
        G.AF.traceOk = true
        return true
      elseif blocked == true then
        checked = true
      end
    end
    if checked then
      G.AF.traceOk = true
    end
    return not checked
  end

  function G.HoldFire(owner, player, weapon)
    G.State.FireHolds = G.State.FireHolds or {}
    G.State.FireHolds[owner] = true
    pcall(function()
      player.bIsWeaponFiring = true
      if type(player.SetIsWeaponFiring) == "function" then
        player:SetIsWeaponFiring(true)
      end
      local pc = player:GetPlayerControllerSafety()
      if Valid(pc) and type(pc.SetIsWeaponFiring) == "function" then
        pc:SetIsWeaponFiring(true)
      end
      local mgr = player.WeaponManagerComponent
      if Valid(mgr) then
        mgr.bIsWeaponFiring = true
      end
      local w = weapon
      if not Valid(w) then
        w = player:GetCurrentWeapon()
      end
      if not Valid(w) then
        return
      end
      if G.State.IsAutoFiring and G.State.FireWeapon ~= w then
        local old = G.State.FireWeapon
        G.State.IsAutoFiring = false
        G.State.FireWeapon = nil
        if Valid(old) and type(old.StopFire) == "function" then
          pcall(old.StopFire, old)
        end
      end
      if owner == "shotgun" and G.State.IsAutoFiring then
        local nowSg = os.clock()
        if not G.State.LastSgPulse or (nowSg - G.State.LastSgPulse) >= 0.12 then
          G.State.LastSgPulse = nowSg
          if type(w.StopFire) == "function" then pcall(w.StopFire, w) end
          if type(w.StartFire) == "function" then pcall(w.StartFire, w) end
        end
      elseif not G.State.IsAutoFiring and type(w.StartFire) == "function" then
        w:StartFire()
        G.State.FireWeapon = w
        G.State.IsAutoFiring = true
        G.State.LastSgPulse = os.clock()
      end
    end)
  end

  function G.FinishFireHolds()
    local holds = G.State.FireHolds or {}
    G.State.FireHolds = {}
    if next(holds) == nil and G.State.IsAutoFiring then
      G.ReleaseAutoFire()
    end
  end

  function G.AutoFireAllTick(pc, player)
    if not Valid(pc) or not Valid(player) then
      G.AF.streak = 0
      return
    end
    local weapon = player.WeaponManagerComponent and player.WeaponManagerComponent.CurrentWeaponReplicated
    if not Valid(weapon) and type(player.GetCurrentShootWeapon) == "function" then
      weapon = player:GetCurrentShootWeapon()
    end
    if not Valid(weapon) then
      G.AF.streak = 0
      return
    end
    if type(weapon.GetCurrentAmmo) == "function" and (weapon:GetCurrentAmmo() or 0) <= 0 then
      G.AF.streak = 0
      return
    end
    local range = (G.Data.AutoFireDist or 300) * 100
    local enemies = G.GetEnemyTargetsFromActors(range)
    local seen = false
    for _, target in ipairs(enemies) do
      if Valid(target) and target.HealthStatus ~= 1 and G.IsTargetVisible(pc, target) then
        seen = true
        break
      end
    end
    if seen then
      G.AF.streak = G.AF.streak + 1
      if G.AF.streak >= 2 or G.State.IsAutoFiring then
        G.HoldFire("autofire", player, weapon)
      end
    else
      G.AF.streak = 0
    end
  end

  function G.SetAutoFire(v)
    G.Config.AutoFireAll = v == true or v == 1
    G.AF.streak = 0
    if not G.Config.AutoFireAll then
      G.State.FireHolds = {}
      G.ReleaseAutoFire()
    end
    if F.Wake then
      F.Wake()
    end
    return true
  end

  function G.Active()
    return G.Config.AimTouchEnable or G.Config.AutoFireAll or G.Config.EspFovCircle or G.Config.FastCar or G.Config.GodMode or G.Config.CustomMagicBullet
  end

  function G.Reset()
    G.ReleaseAutoFire()
    G.RestoreWeapons()
    G.RestoreMagic()
    G.CleanUpFovCircleOverlay()
    G.VisCache = {}
  end

  function G.Tick(pc, localPlayer)
    if not Valid(pc) or not Valid(localPlayer) then
      G.Reset()
      return
    end
    G.State.FireHolds = {}
    if G.Config.AimTouchEnable then
      G.AimTouch()
    end
    if G.Config.AutoFireAll then
      local okA, errA = pcall(G.AutoFireAllTick, pc, localPlayer)
      if not okA then
        G.ReportError("AutoFire", errA)
      end
    end
    G.FinishFireHolds()
    if G.Config.EspFovCircle then
      pcall(function()
        local ui_util = require("client.common.ui_util")
        if ui_util then
          local vp = ui_util.GetViewportSize()
          if vp then
            G.ViewportX = vp.X
            G.CenterX = vp.X * 0.5
            G.CenterY = vp.Y * 0.5
          end
        end
        local wName = ""
        local weapon = localPlayer.WeaponManagerComponent and localPlayer.WeaponManagerComponent.CurrentWeaponReplicated
        if not weapon and type(localPlayer.GetCurrentShootWeapon) == "function" then
          weapon = localPlayer:GetCurrentShootWeapon()
        end
        if slua.isValid(weapon) then
          wName = type(weapon.GetWeaponName) == "function" and weapon:GetWeaponName() or ""
          local wID = type(weapon.GetWeaponID) == "function" and weapon:GetWeaponID() or 0
          local wLow = wName:lower()
          if (104000 <= wID and wID < 105000) or (1040000 <= wID and wID < 1050000) or wName:find("S686") or wName:find("S1897") or wName:find("S12") or wName:find("DBS") or wName:find("M1014") or wName:find("NS2000") or wLow:find("shotgun") then
            G.WeaponType = "SHOTGUN"
          elseif (103000 <= wID and wID < 104000) or (1030000 <= wID and wID < 1040000) or wName:find("Kar98") or wName:find("M24") or wName:find("AWM") or wName:find("Mosin") or wName:find("Win94") or wName:find("AMR") or wName:find("SKS") or wName:find("SLR") or wName:find("Mini") or wName:find("Mk14") or wName:find("QBU") or wName:find("Mk12") or wName:find("VSS") then
            G.WeaponType = "SNIPER"
          elseif wName:lower():find("mortar") or wName:lower():find("cối") then
            G.WeaponType = "MORTAR"
          elseif wName:lower():find("crossbow") or wName:lower():find("nỏ") then
            G.WeaponType = "CROSSBOW"
          elseif wName:lower():find("bow") or wName:lower():find("cung") then
            G.WeaponType = "BOW"
          else
            G.WeaponType = "NORMAL"
          end
        end
      end)
      pcall(G.FovCircleOverlay.Update, pc, localPlayer)
    elseif G.FovCircleOverlay.Container then
      G.CleanUpFovCircleOverlay()
    end
    if G.Config.FastCar then
      pcall(function()
        local currentVehicle = localPlayer.CurrentVehicle or type(localPlayer.GetVehicle) == "function" and localPlayer:GetVehicle()
        if Valid(currentVehicle) then
          local rootComp = currentVehicle.RootComponent or type(currentVehicle.K2_GetRootComponent) == "function" and currentVehicle:K2_GetRootComponent()
          if Valid(rootComp) and type(rootComp.SetAllPhysicsLinearVelocity) == "function" then
            local isAccelerating = false
            local moveComp = currentVehicle.VehicleMovement or currentVehicle.MovementComponent
            if Valid(moveComp) then
              local throttle = moveComp.ThrottleInput or 0
              if type(moveComp.GetThrottleInput) == "function" then
                throttle = moveComp:GetThrottleInput()
              end
              if 0.05 < throttle or throttle < -0.05 then
                isAccelerating = true
              end
            end
            if currentVehicle.bIsPressingGas or currentVehicle.Throttle and currentVehicle.Throttle ~= 0 then
              isAccelerating = true
            end
            local currentVel
            if type(currentVehicle.GetVelocity) == "function" then
              currentVel = currentVehicle:GetVelocity()
            elseif type(rootComp.GetPhysicsLinearVelocity) == "function" then
              currentVel = rootComp:GetPhysicsLinearVelocity()
            elseif rootComp.ComponentVelocity then
              currentVel = rootComp.ComponentVelocity
            end
            if currentVel then
              local currentSpeed = math.sqrt(currentVel.X ^ 2 + currentVel.Y ^ 2)
              local minSpeedToBoost = 50.0
              local maxSpeed = G.Data.FastCarSpeed or 3000.0
              local accelFactor = 1.5
              local brakeFactor = 0.85
              if currentSpeed > minSpeedToBoost then
                local dirX = currentVel.X / currentSpeed
                local dirY = currentVel.Y / currentSpeed
                if isAccelerating then
                  local targetSpeed = currentSpeed * accelFactor
                  if maxSpeed < targetSpeed then
                    targetSpeed = maxSpeed
                  end
                  local newX = dirX * targetSpeed
                  local newY = dirY * targetSpeed
                  local newZ = currentVel.Z
                  rootComp:SetAllPhysicsLinearVelocity(FVector(newX, newY, newZ), false)
                else
                  local targetSpeed = currentSpeed * brakeFactor
                  if minSpeedToBoost < targetSpeed then
                    local newX = dirX * targetSpeed
                    local newY = dirY * targetSpeed
                    local newZ = currentVel.Z
                    rootComp:SetAllPhysicsLinearVelocity(FVector(newX, newY, newZ), false)
                  end
                end
              end
            end
          end
        end
      end)
    end
    G.FastShootTick(localPlayer)
    G.MagicTick(localPlayer)
  end
end
local g_HackShooterVIP_FastRunnerToken = {}
local previousSettingsRunner = _G.__HackShooterVIPShotFastRunner
if type(previousSettingsRunner) == "table" and previousSettingsRunner.Timer and previousSettingsRunner.Owner then
  pcall(function()
    previousSettingsRunner.Owner:RemoveGameTimer(previousSettingsRunner.Timer)
  end)
end
_G.__HackShooterVIPShotFastRunner = g_HackShooterVIP_FastRunnerToken
local g_HackShooterVIP_FastTick = function()
  if _G.__HackShooterVIPShotFastRunner ~= g_HackShooterVIP_FastRunnerToken then
    return
  end
  g_HackShooterVIP_EnsureHackMenu()
  local render = _G.__HackShooterVIPShotESPRunner
  if not render or not render.Due then
    pcall(g_HackShooterVIP_ApplyiPadView)
  end
end
do
  local token = g_HackShooterVIP_FastRunnerToken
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
  local valid = function(object)
    if object == nil then
      return false
    end
    if slua and type(slua.isValid) == "function" then
      local ok, value = pcall(slua.isValid, object)
      return ok and value == true
    end
    return false
  end
  local timerOwnerReady = function(owner)
    return owner ~= nil and (owner == Game or valid(owner) or valid(member(owner, "Object")))
  end
  local callback = function()
    if _G.__HackShooterVIPShotFastRunner ~= token then
      if token.Timer and token.Owner then
        pcall(function()
          token.Owner:RemoveGameTimer(token.Timer)
        end)
      end
      token.Timer = nil
      return
    end
    g_HackShooterVIP_FastTick()
    g_HackShooterVIP_StartSettingsMaintenance()
  end

  function g_HackShooterVIP_StartSettingsMaintenance(owner)
    if _G.__HackShooterVIPShotFastRunner ~= token then
      return false
    end
    if token.Pending then
      return true
    end
    if token.Timer and (token.Provider == "ticker" or timerOwnerReady(token.Owner)) then
      return true
    end
    if token.Timer and token.Owner then
      pcall(function()
        token.Owner:RemoveGameTimer(token.Timer)
      end)
    end
    token.Timer, token.Owner, token.Provider = nil, nil, nil
    local candidates = {}
    local add = function(candidate, kind)
      if not timerOwnerReady(candidate) or type(member(candidate, "AddGameTimer")) ~= "function" then
        return
      end
      for _, entry in ipairs(candidates) do
        if entry.Object == candidate then
          return
        end
      end
      candidates[#candidates + 1] = {Object = candidate, Kind = kind}
    end
    local pc
    pcall(function()
      if GameplayData.GetPlayerController then
        pc = GameplayData.GetPlayerController()
      end
    end)
    if not valid(pc) then
      pcall(function()
        if slua_GameFrontendHUD then
          pc = slua_GameFrontendHUD:GetPlayerController()
        end
      end)
    end
    add(pc, "controller")
    add(owner, "character")
    add(Game, "game")
    for _, entry in ipairs(candidates) do
      local ok, timer = pcall(function()
        return entry.Object:AddGameTimer(1.0, true, callback)
      end)
      if ok and timer then
        token.Timer, token.Owner, token.Provider = timer, entry.Object, entry.Kind
        token.LastError = nil
        g_HackShooterVIP_FastTick()
        return true
      end
    end
    local okTicker, ticker = pcall(require, "common.time_ticker")
    if okTicker and ticker then
      if type(ticker.AddTimer) == "function" then
        local ok, timer = pcall(ticker.AddTimer, 1.0, true, callback)
        if ok and timer then
          token.Timer, token.Owner, token.Provider = timer, ticker, "ticker"
          token.LastError = nil
          return true
        end
      end
      if type(ticker.AddTimerOnce) == "function" then
        token.Pending, token.Provider = true, "ticker_once"
        local ok, accepted = pcall(ticker.AddTimerOnce, 1.0, function()
          token.Pending = false
          callback()
        end)
        if ok and accepted ~= false then
          token.LastError = nil
          return true
        end
        token.Pending, token.Provider = false, nil
        token.LastError = tostring(accepted)
      else
        token.LastError = "SETTINGS_TIMER_API_UNAVAILABLE"
      end
    else
      if package and package.loaded and type(package.loaded["common.time_ticker"]) ~= "table" then
        package.loaded["common.time_ticker"] = nil
      end
      token.LastError = tostring(ticker)
    end
    return false
  end
end
g_HackShooterVIP_EnsureHackMenu()
if _G.LunarWelcomeRuntime then
  _G.LunarWelcomeRuntime.NeedsUpdate = true
end
g_HackShooterVIP_FastTick()
g_HackShooterVIP_StartSettingsMaintenance()
g_HackShooterVIP_ShotESP.Running = true
g_HackShooterVIP_ESPTick()

function BRPlayerCharacterBase:ForceGiveUp()
  if not (slua and slua.isValid) or not slua.isValid(self.Object) then
    return false
  end
  local ok = pcall(function()
    self.Object.bCanNearDeathGiveup = true
    if self.Object.SetNearDeathGiveup then
      self.Object:SetNearDeathGiveup(true)
    end
    if self.Object.ServerRPC_NearDeathGiveupRescue then
      self.Object:ServerRPC_NearDeathGiveupRescue()
    end
  end)
  return ok
end

function BRPlayerCharacterBase:CheckAndEnableGiveUp()
  if not (slua and slua.isValid) or not slua.isValid(self.Object) then
    return false
  end
  local ok = pcall(function()
    local obj = self.Object
    local knocked = false
    if obj.IsNearDeath then
      knocked = obj:IsNearDeath()
    elseif obj.bNearDeath then
      knocked = true
    elseif obj.PawnState then
      knocked = obj.PawnState == EPawnState.NearDeath or obj.PawnState == EPawnState.Dying
    end
    if knocked then
      obj.bCanNearDeathGiveup = true
      if obj.SetNearDeathGiveup then
        obj:SetNearDeathGiveup(true)
      end
      if obj.ClientRPC_SetShouldCheckPassWall then
        obj:ClientRPC_SetShouldCheckPassWall(true)
      end
    end
  end)
  return ok
end
