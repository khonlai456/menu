-- PUBG V2 • Safe NetUtil/Higgs/BanLogic Shield (TSS/Hades/Zeus heartbeats intact) + B8 Christmas Core
local function noop() end
local function retFalse() return false end
local function retTrue() return true end
local function retEmpty() return "" end

local function safeReq(modName)
  if type(package) == "table" and type(package.loaded) == "table" and package.loaded[modName] ~= nil then
    return package.loaded[modName]
  end
  local ok, res = pcall(require, modName)
  return ok and res or nil
end

local function findLoaded(suffix)
  if type(package) ~= "table" or type(package.loaded) ~= "table" then return nil end
  if package.loaded[suffix] then return package.loaded[suffix] end
  local low = string.lower(suffix)
  for k, v in pairs(package.loaded) do
    if type(k) == "string" and type(v) == "table" and string.find(string.lower(k), low, 1, true) then
      return v
    end
  end
  return nil
end

local function neuterMethods(tbl, patterns)
  if type(tbl) ~= "table" then return end
  for k, v in pairs(tbl) do
    if type(k) == "string" and type(v) == "function" then
      for _, pat in ipairs(patterns) do
        if string.find(k, pat, 1, true) then
          pcall(function() tbl[k] = noop end)
          break
        end
      end
    end
  end
end

-- Only block explicit cheat/error report packets; NEVER touch TSS/Hades/Zeus/Gokuba heartbeats or HWID/Eigeninfo
local blocked = {
  report_simulator_check = true, get_emulators_cfg_req = true,
  cheat_warn_reply = true, report_general_illegal_click_req = true,
  get_ban_id_req = true, accept_credit_pact = true,
  credit_punish_return_lobby_user_reaction = true,
  begin_hawkeye_inspect_req = true, hawkeye_report_broadcast = true,
  leave_hawkeye_watch = true, ReportHawkeyeBanFlow = true,
  get_patrol_broadcast_setting_req = true,
  query_patroller_privilege_level_req = true,
  query_patroller_stat_info_req = true,
  set_patrol_broadcast_setting_req = true,
  kickout_simulator_user_req = true,
  report_mrpcs_data = true, report_puffer_error = true,
  report_res_check_error = true, report_client_res_error = true,
  report_asset_error = true, report_anticheat_log = true,
  report_avatar_exception = true, report_pak_check_error = true,
  report_unrealnet_exception = true, report_dh_calc_key_error = true,
  report_client_net_continuous_saturate = true, report_player_ip = true,
  report_unrealnet_clientstats = true, shutdown_after_error = true,
  send_ds_error_log = true, send_ds_hawkeye_patrol_log = true,
  send_report_unrealnet_event = true, send_report_unrealnet_exception = true,
}

local blockedRecv = {
  player_cheat_state_notify = true, notify_credit_punish_type_is_open = true,
  sync_player_ban = true, ban_info_notify = true, kickout = true,
  cheat_warn_notify = true, voice_ban_notify = true,
  team_change_type_mil_ban_notify = true, notify_credit_info_v2 = true,
  notify_kick_out_game = true, kickout_simulator_user_notify = true,
  get_emulators_cfg_res = true,
}

local SYN_BASE = 23130 * 4294967296
local SYN_MAX  = SYN_BASE + 4294967295
local function isSynIns(id)
  local n = tonumber(id)
  return n ~= nil and n >= SYN_BASE and n <= SYN_MAX
end
local function containsSynIns(v, seen)
  local tv = type(v)
  if tv == "number" then return isSynIns(v) end
  if tv ~= "table" then return false end
  seen = seen or {}
  if seen[v] then return false end
  seen[v] = true
  for k, val in pairs(v) do
    if containsSynIns(k, seen) or containsSynIns(val, seen) then return true end
  end
  return false
end

local function installNetAndCallbacks()
  if _G.NetUtil and not _G.NetUtil._V2NetHooked then
    local oSP, oSPkg = _G.NetUtil.SendPacket, _G.NetUtil.SendPkg
    if type(oSP) == "function" then
      _G.NetUtil.SendPacket = function(name, ...)
        if blocked[name] or containsSynIns({ ... }) then return nil end
        return oSP(name, ...)
      end
    end
    if type(oSPkg) == "function" then
      _G.NetUtil.SendPkg = function(name, ...)
        if blocked[name] or containsSynIns({ ... }) then return nil end
        return oSPkg(name, ...)
      end
    end
    for _, keyRecv in ipairs({ "OnRecvPacket", "DispatchPacket" }) do
      local oRecv = _G.NetUtil[keyRecv]
      if type(oRecv) == "function" then
        _G.NetUtil[keyRecv] = function(name, ...)
          if blockedRecv[name] then return nil end
          return oRecv(name, ...)
        end
      end
    end
    _G.NetUtil._V2NetHooked = true
  end

  if _G.GameplayCallbacks and not _G.GameplayCallbacks._V2CBHooked then
    for _, k in ipairs({
      "ReportPlayerIP", "SendClientStats", "ReportPlayerFramePingRecord",
      "OnDSConnectionSaturated", "ReportDSNetSaturation",
      "ReportNetContinuousSaturate", "ReportDSNetRate",
      "SendDSErrorLogToLobby", "SendDSHawkEyePatrolLogToLobby"
    }) do
      _G.GameplayCallbacks[k] = noop
    end
    _G.GameplayCallbacks._V2CBHooked = true
  end
end

local function getPC()
  local pc = nil
  pcall(function()
    if slua_GameFrontendHUD and slua_GameFrontendHUD.GetPlayerController then
      pc = slua_GameFrontendHUD:GetPlayerController()
    end
  end)
  if not pc then
    pcall(function()
      local gd = safeReq("GameLua.GameCore.Data.GameplayData")
      if gd and gd.GetPlayerController then pc = gd.GetPlayerController() end
    end)
  end
  return pc
end

local function applySafeBypass()
  pcall(function()
    installNetAndCallbacks()

    local gm = findLoaded("gem_report_utils")
    if type(gm) == "table" then
      for _, fnName in ipairs({ "ReportBtnClickEvent", "ReportBtnClickEventInBattle", "ReportLobbyClickEvent", "ReportEventImmediate", "ReportEventDelay", "SaveGemReportInFile" }) do
        if type(gm[fnName]) == "function" then gm[fnName] = noop end
      end
    end

    local ceh = findLoaded("client.network.Protocol.ClientEntryHandler")
    if type(ceh) == "table" then
      ceh.send_report_unrealnet_event = noop
      ceh.send_report_unrealnet_exception = noop
    end

    if _G.AvatarCheckCallback then
      _G.AvatarCheckCallback.StartAvatarCheck = noop
      _G.AvatarCheckCallback.OnReportItemID = noop
      _G.AvatarCheckCallback.PostPlayerControllerLoginInit = function(pcObj)
        pcall(function()
          if pcObj and pcObj.HiggsBosonComponent then
            pcObj.HiggsBosonComponent:ControlMHActive(0)
            pcObj.HiggsBosonComponent.bMHActive = false
          end
        end)
      end
    end

    if _G.ClientHawkEyePatrolSubsystem then
      for _, fnName in ipairs({
        "_OnHawkSync", "_OnHawkReportSuccess",
        "ReportCheat", "RequestImprison", "SendReportTLog",
        "_CollectBeWatchedPlayerInfo", "_OnPlayerKilledOtherPlayer",
        "InitHawkEyePatrolSubsystem"
      }) do
        _G.ClientHawkEyePatrolSubsystem[fnName] = noop
      end
      _G.ClientHawkEyePatrolSubsystem.IsDuringHawkEyePatrol = retFalse
      _G.ClientHawkEyePatrolSubsystem.CheckShowReportedTips = retFalse
      _G.ClientHawkEyePatrolSubsystem.CanInspectorBroadcast = retFalse
      _G.ClientHawkEyePatrolSubsystem.IsCharacterLocationShouldDraw = retFalse
    end
    if _G.DSHawkEyePatrolSubsystem then
      _G.DSHawkEyePatrolSubsystem.OnInit = noop
      _G.DSHawkEyePatrolSubsystem.ReportCheat = noop
      _G.DSHawkEyePatrolSubsystem.RequestImprison = noop
    end

    local banLogic = safeReq("GameLua.Mod.BaseMod.Client.Ban.ClientBanLogic") or findLoaded("ClientBanLogic")
    if type(banLogic) == "table" then
      for _, fnName in ipairs({
        "PostBannedNotif", "OnVoiceBanNotify", "OnRealTimeVoiceBanNotify",
        "OnNotifyWarningTips", "OnSyncMicSuspicious", "OnSyncMicPreFilter",
        "OnSyncBanInfo", "OnVoiceSwitchNotify"
      }) do
        if type(banLogic[fnName]) == "function" then banLogic[fnName] = noop end
      end
      if type(banLogic.IsBanned) == "function" then banLogic.IsBanned = retFalse end
      if type(banLogic.IsVoiceReportEnable) == "function" then banLogic.IsVoiceReportEnable = retFalse end
      banLogic.bEnableVoiceReport = false
      banLogic.VoiceBanEndTime = 0
    end

    if _G.tlog_report_utils then
      _G.tlog_report_utils.ReportTLogEvent = noop
      _G.tlog_report_utils.SendTLogReportImmediate = noop
      _G.tlog_report_utils.IsCanReportLobbyEvent = retFalse
      _G.tlog_report_utils.IsBusinessReport = retFalse
    end
    if _G.ToolReportUtil then
      _G.ToolReportUtil.GetReportSwitch = retFalse
      _G.ToolReportUtil.IsXPcallOpenInBattle = retFalse
      _G.ToolReportUtil.IsClientToolOpen = retFalse
    end

    local subMgr = findLoaded("GameLua.GameCore.Module.Subsystem.SubsystemMgr")
    if type(subMgr) == "table" and type(subMgr.Get) == "function" then
      for _, sName in ipairs({
        "AFKReportorSubsystem", "AvatarExceptionSubsystem",
        "BehaviorScoreSubsystem", "GameReportSubsystem", "ReplaySubsystem"
      }) do
        local okS, sub = pcall(subMgr.Get, subMgr, sName)
        if okS and type(sub) == "table" then
          neuterMethods(sub, { "Report", "Send", "Upload", "Replay" })
        end
      end
    end

    local avEx = safeReq("GameLua.Mod.Library.GamePlay.Avatar.Exception.AvatarExceptionPlayerInst") or findLoaded("AvatarExceptionPlayerInst")
    if type(avEx) == "table" then
      avEx.CheckAvatarException = noop; avEx.CheckAvatarExceptionOnce = noop; avEx.ReportAvatarException = noop
      avEx.CheckSlotMeshVisible = retFalse; avEx.CheckPawnVisible = retFalse
    end

    pcall(function()
      local ss = import and import("ScreenshotMTDer")
      if ss then
        ss.MTDePicture = retEmpty; ss.ReMTDePicture = retEmpty
        ss.HasCaptured = retTrue; ss.TakeScreenshot = noop
      end
    end)

    _G.BlackList = {}
    local hb = safeReq("GameLua.Mod.BaseMod.Common.Security.HiggsBosonComponent") or findLoaded("HiggsBosonComponent")
    if type(hb) == "table" then
      hb.StaticShowSecurityAlertInDev = noop
      local impl = rawget(hb, "__inner_impl")
      if type(impl) == "table" then
        rawset(impl, "bMHActive", false)
        rawset(impl, "bCallPreReplication", false)
        rawset(impl, "BlackList", {})
        rawset(impl, "StaticShowSecurityAlertInDev", noop)
      end
    end

    local pc = getPC()
    if pc and slua and slua.isValid and slua.isValid(pc) then
      pcall(function()
        if pc.HiggsBoson then
          pc.HiggsBoson.bMHActive = false
          pc.HiggsBoson.bCallPreReplication = false
        end
      end)
      local hcCls = import and import("HiggsBosonComponent")
      if hcCls then
        local c = pc:GetComponentByClass(hcCls)
        if c and slua.isValid(c) then
          pcall(function() c:ControlMHActive(0) end)
          pcall(function() c:ControlMoveInputRecord(0, 0, 0, 0, 0, 0) end)
          pcall(function() if c.bMHActive then c.bMHActive = false end end)
          pcall(function() if c.bCallPreReplication then c.bCallPreReplication = false end end)
        end
      end
    end
  end)
end

applySafeBypass()

local function isPastLoginScreen()
  local okGS, gs = pcall(function() return rawget(_G, "GameStatus") or safeReq("GameStatus") end)
  if okGS and type(gs) == "table" then
    if type(gs.IsInLobby) == "function" then
      local okL, inL = pcall(gs.IsInLobby)
      if okL and inL == true then return true end
    end
    if type(gs.IsInFightingStatus) == "function" then
      local okF, inF = pcall(gs.IsInFightingStatus)
      if okF and inF == true then return true end
    end
  end
  local pc = getPC()
  if pc and slua and slua.isValid and slua.isValid(pc) then
    return true
  end
  return false
end
