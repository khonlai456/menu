-- PUBG V2 • Owen V5 Full Anti-Ban / Bypass Suite + NetUtil Blocker + B8 Christmas Loader
_G.OWENLicenseValidated = true
_G.OWENLicenseAuthState = "authorized"
_G.OWENLicenseSession = { ok = true }
_G.MWConfig = _G.MWConfig or {}
_G.MWState = _G.MWState or {}
_G.MWDefaultConfig = _G.MWDefaultConfig or function() return _G.MWConfig end

local function v63() return _G.OWENLicenseValidated == true and _G.OWENLicenseAuthState == "authorized" and type(_G.OWENLicenseSession) == "string" and #_G.OWENLicenseSession > 0
end
do
  _G.MWNetBlock = _G.MWNetBlock or {
}
local B = _G.MWNetBlock B.BLOCK = {
  player_cheat_state_notify = "always", notify_credit_punish_type_is_open = "always", sync_player_ban = "always", ban_info_notify = "ban_flag", kickout = "ban_reason", cheat_warn_notify = "always", voice_ban_notify = "always", team_change_type_mil_ban_notify = "always", notify_credit_info_v2 = "always", notify_kick_out_game = "always", kickout_simulator_user_notify = "always", get_emulators_cfg_res = "always",
}
B.BLOCK_SEND = {
  report_simulator_check = true, get_emulators_cfg_req = true, cheat_warn_reply = true, report_general_illegal_click_req = true, get_ban_id_req = true, accept_credit_pact = true, credit_punish_return_lobby_user_reaction = true, begin_hawkeye_inspect_req = true, hawkeye_report_broadcast = true, leave_hawkeye_watch = true, ReportHawkeyeBanFlow = true, get_patrol_broadcast_setting_req = true, query_patroller_privilege_level_req = true, query_patroller_stat_info_req = true, set_patrol_broadcast_setting_req = true, kickout_simulator_user_req = true,
}
function B.installNetHook() return true
end
end
do
  local function v64() return true
  end
  local function v65() return false
  end
  local function v66() return true
  end
  local function v67() return ""
  end
  _G.BypassPermissions = {
    SecurityBypass = true, AntiCheatBypass = true, ReportBypass = false, BanBypass = true, TelemetryBypass = true, NetworkBypass = false, MD5Bypass = true, SignatureBypass = true, DNSBypass = true, DeviceBypass = true, IPBypass = true, MACBypass = true, IMEIBypass = true, AndroidIDBypass = true, AllFeaturesEnabled = true, NoReports = false, NoBan = true, NoDetection = true, NoTelemetry = true, NoCrashReport = true, NoAnalytics = true, NoMonitor = true, NoTrack = true, NoScan = true, NoVerify = true, NoCheck = true, NoValidate = true
  }
  _G.AntiCheatBlock = {
    BlockAllAntiCheat = true, BlockTSS = true, BlockGokuba = true, BlockSwiftHawk = true, BlockCoronaLab = true, BlockHawkEye = true, BlockHiggsBoson = true, BlockClientBan = true, BlockRealTimeBan = true, BlockReportSystem = false, BlockTLog = true, BlockMD5Check = false, BlockSignatureVerify = true, BlockDeviceFingerprint = true, BlockDNSMonitor = false, BlockTelemetry = true, BlockAnalytics = true, BlockCrashReport = true, BlockMemoryScan = true, BlockSpeedCheck = true, BlockWallCheck = true, BlockShootVerify = false, BlockModifierException = true, BlockSimulateLocation = false, BlockPlayerSecurity = true, BlockCircleFlow = false, BlockMrpcsFlow = true, BlockKillFlow = true, BlockBehaviorScore = true, BlockAFKReport = true, BlockAvatarException = true, BlockFileCheck = true, BlockPakVerify = true, BlockIntegrityCheck = true, BlockRacingAntiCheat = true, BlockClientEntry = true, BlockNetworkException = false, BlockUnrealNet = true, BlockReplay = true, BlockScreenshot = true, BlockDebugLog = true
  }
  local function ClientEntryBypass() return pcall(function() local B = _G.OWENBypassLifecycle if not B then
        return
      end
      local loaded, mod = pcall(require, "client.network.Protocol.ClientEntryHandler") if not loaded or type(mod) ~= "table" then
        return
      end
      for _, key in ipairs({
        "send_report_unrealnet_event", "send_report_unrealnet_exception",
      }) do
        if type(mod [key]) == "function" then
          B.InstallOnce(mod, key, function() return function()
            end
          end)
        end
      end
    end)
  end
  local function HawkEyeBypass() return pcall(function() if ClientHawkEyePatrolSubsystem then
        ClientHawkEyePatrolSubsystem._OnHawkSync = function()
        end
        ClientHawkEyePatrolSubsystem._OnHawkReportSuccess = function()
        end
        ClientHawkEyePatrolSubsystem._OnRecvInspectorBroadcastCount = function()
        end
        ClientHawkEyePatrolSubsystem.ReportCheat = function()
        end
        ClientHawkEyePatrolSubsystem.RequestImprison = function()
        end
        ClientHawkEyePatrolSubsystem.SendReportTLog = function()
        end
        ClientHawkEyePatrolSubsystem.IsDuringHawkEyePatrol = function() return false
        end
        ClientHawkEyePatrolSubsystem._CollectBeWatchedPlayerInfo = function()
        end
        ClientHawkEyePatrolSubsystem.HasReported = function() return true
        end
        ClientHawkEyePatrolSubsystem.GetBeWatchedPlayerInfo = function() return nil
        end
        ClientHawkEyePatrolSubsystem._OnPlayerKilledOtherPlayer = function()
        end
        ClientHawkEyePatrolSubsystem._StartFrameUIRefreshTimer = function()
        end
        ClientHawkEyePatrolSubsystem.ExitWatching = function()
        end
        ClientHawkEyePatrolSubsystem.WantMatchNextPatrol = function()
        end
        ClientHawkEyePatrolSubsystem._InitHawkEyePatrolSubsystem = function(self) self._bHasInitialized = true self._bHasReported = true
        end
        ClientHawkEyePatrolSubsystem._StartHideUITimer = function()
        end
        ClientHawkEyePatrolSubsystem._StartShowDistanceUITimer = function()
        end
        ClientHawkEyePatrolSubsystem._StartCloseBattleEndedTipsTimer = function()
        end
        ClientHawkEyePatrolSubsystem._StartBattleTimeUsageTimer = function()
        end
        ClientHawkEyePatrolSubsystem._StartQuitVoiceRoomTimer = function()
        end
        ClientHawkEyePatrolSubsystem._StartExitGameTimer = function()
        end
        ClientHawkEyePatrolSubsystem._CloseExitGameTimer = function()
        end
        ClientHawkEyePatrolSubsystem._CreateOvertimerTimerForNextPatrol = function()
        end
        ClientHawkEyePatrolSubsystem.ClearNextPatrolOvertimeTimer = function()
        end
        ClientHawkEyePatrolSubsystem.ReturnLobbyAndOpenH5 = function()
        end
        ClientHawkEyePatrolSubsystem.ForceNeverCloseBattleEndedTips = function()
        end
        ClientHawkEyePatrolSubsystem.CheckShowReportedTips = function() return false
        end
        ClientHawkEyePatrolSubsystem.TryShowReportedTips = function()
        end
        ClientHawkEyePatrolSubsystem.ShowWatchEndedTips = function()
        end
        ClientHawkEyePatrolSubsystem.HasShownWatchEndedTips = function() return true
        end
        ClientHawkEyePatrolSubsystem.OnShowWatchEndedTips = function()
        end
        ClientHawkEyePatrolSubsystem.OnClickLowerLeftExitWatching = function()
        end
        ClientHawkEyePatrolSubsystem.OnClickBottomRightOpenReportWindow = function()
        end
        ClientHawkEyePatrolSubsystem._MarkHasReported = function()
        end
        ClientHawkEyePatrolSubsystem.GetForbidNextPatrolRemainingTimeInSeconds = function() return 0
        end
        ClientHawkEyePatrolSubsystem.GetUsedDailyTimeInSeconds = function() return 0
        end
        ClientHawkEyePatrolSubsystem.GetInspectorBroadcastCount = function() return - 1
        end
        ClientHawkEyePatrolSubsystem.GetMaxInspectorBroadcastCount = function() return 0
        end
        ClientHawkEyePatrolSubsystem.CanInspectorBroadcast = function() return false
        end
        ClientHawkEyePatrolSubsystem.IsCharacterLocationShouldDraw = function() return false
        end
        ClientHawkEyePatrolSubsystem.InitHawkEyePatrolSubsystem = function()
        end
        ClientHawkEyePatrolSubsystem._PostConstruct = function(self) self._bHasInitialized = true self._bHasReported = true self.nInspectorBroadcastCount = - 1
        end
        ClientHawkEyePatrolSubsystem.OnRelease = function()
        end
        ClientHawkEyePatrolSubsystem._bHasInitialized = true ClientHawkEyePatrolSubsystem._bHasReported = true ClientHawkEyePatrolSubsystem._bHasShownWatchEndedTips = true ClientHawkEyePatrolSubsystem.bShowBeReportedTips = true ClientHawkEyePatrolSubsystem.nInspectorBroadcastCount = - 1
      end
      if DSHawkEyePatrolSubsystem then
        DSHawkEyePatrolSubsystem.OnInit = function()
        end
        DSHawkEyePatrolSubsystem.ReportCheat = function()
        end
        DSHawkEyePatrolSubsystem.RequestImprison = function()
        end
      end
    end)
  end
  local function BanLogicBypass() return pcall(function() local B = _G.OWENBypassLifecycle if not B then
        return
      end
      local loaded, mod = pcall(require, "GameLua.Mod.BaseMod.Client.Ban.ClientBanLogic") if not loaded or type(mod) ~= "table" then
        return
      end
      for _, key in ipairs({
        "PostBannedNotif", "OnVoiceBanNotify", "OnRealTimeVoiceBanNotify", "OnNotifyWarningTips", "OnSyncMicSuspicious", "OnSyncMicPreFilter", "OnSyncBanInfo", "OnVoiceSwitchNotify",
      }) do
        if type(mod [key]) == "function" then
          B.InstallOnce(mod, key, function() return function()
            end
          end)
        end
      end
      if type(mod.IsBanned) == "function" then
        B.InstallOnce(mod, "IsBanned", function() return function() return false
          end
        end)
      end
      if type(mod.IsVoiceReportEnable) == "function" then
        B.InstallOnce(mod, "IsVoiceReportEnable", function() return function() return false
          end
        end)
      end
      mod.bEnableVoiceReport = false mod.VoiceBanEndTime = 0
    end)
  end
  local function v68(l367) if not l367 then
      return true
    end
    local l368 = _G.OWENBypassLifecycle if not l368 then
      return false, "lifecycle_unavailable"
    end
    for _, key in ipairs({
      "Info", "Warning", "Error", "Debug", "Report", "Send", "Flush"
    }) do
      if type(l367 [key]) == "function" then
        local ok, reason = l368.InstallOnce(l367, key, function() return function() return nil
          end
        end) if not ok then
          return false, reason
        end
      end
    end
    return true
  end
  local function TLogBypass() return pcall(function() if tlog_report_utils then
        tlog_report_utils.ReportTLogEvent = function()
        end
        tlog_report_utils.IsCanReportLobbyEvent = function() return false
        end
        tlog_report_utils.IsBusinessReport = function() return false
        end
        tlog_report_utils.SetMarketStayUpdateEnable = function()
        end
        tlog_report_utils.GetMarketStayUpdateEnable = function() return false
        end
        tlog_report_utils.SetBusinessReportEnable = function()
        end
        tlog_report_utils.SendTLogReportImmediate = function()
        end
        tlog_report_utils.SetTlogBeginType = function()
        end
        tlog_report_utils.SetTlogEndType = function()
        end
        _G.SendTLogReportImmediate = function()
        end
        _extraTlogReportEnableCfg = {
      }
      _isCanReportMarketStay = false _BusinessReportEnable = false _isInitConfig = true start_timestamp_map = {
    }
  end
  if ToolReportUtil then
    ToolReportUtil.GetReportSwitch = function() return false
    end
    ToolReportUtil.GetPackageInfo = function() return nil
    end
    ToolReportUtil.ReParseError = function(error, l369) return error or ""
    end
    ToolReportUtil.IsReleaseVersion = function() return true
    end
    ToolReportUtil.IsWhite = function() return false
    end
    ToolReportUtil.IsXPcallOpenInBattle = function() return false
    end
    ToolReportUtil.IsClientToolOpen = function() return false
    end
    MyOpenID = false MyUID = false VersionInfo = nil
  end
  if DSSecurityTLogSubsystem then
    DSSecurityTLogSubsystem.OnInit = function()
    end
    DSSecurityTLogSubsystem._OnReportServerJumpFlow = function()
    end
    DSSecurityTLogSubsystem._OnDevAlert = function()
    end
    DSSecurityTLogSubsystem._InitWhenEditor = function()
    end
    DSSecurityTLogSubsystem._nInitGameSafeCallbacksTimer = nil
  end
  local ok, reason = v68(_G.TLog) if not ok then
    error(reason)
  end
end)
end
local function DNSDeviceBypass() return true
end
local function GokubaBypass() return pcall(function() local Gokuba = package.loaded ["GameLua.Mod.BaseMod.Client.Security.Gokuba"] if Gokuba then
      Gokuba.ForwardFeature = function() return {
          0, 0, 0, 0, 0
        }
      end
      Gokuba.InitGokubaLogic = function()
      end
      if Gokuba.TimerHandle then
        local time_ticker = require("common.time_ticker") time_ticker.RemoveTimer(Gokuba.TimerHandle) Gokuba.TimerHandle = nil
      end
      for k, v in pairs(Gokuba) do
        if type(v) == "function" and (k:find("Init") or k:find("Start") or k:find("Check") or k:find("Scan") or k:find("Report") or k:find("Forward") or k:find("Feature") or k:find("Detect") or k:find("Collect") or k:find("Send") or k:find("Upload") or k:find("Verify") or k:find("Analyze") or k:find("Process") or k:find("Handle")) then
          Gokuba [k] = function()
          end
        end
      end
    end
    if _G.GokubaLogic then
      _G.GokubaLogic.ForwardFeature = function()
      end
      _G.GokubaLogic.InitGokubaLogic = function()
      end
    end
  end)
end
local function RacingAntiCheatBypass() return pcall(function() if RacingAntiCheatLogic then
      RacingAntiCheatLogic.HandleRacingEnter = function()
      end
      RacingAntiCheatLogic.HandleRacingStart = function()
      end
      RacingAntiCheatLogic.HandleRacingEnd = function()
      end
      RacingAntiCheatLogic.StartDetectTimer = function()
      end
      RacingAntiCheatLogic.StopDetectTimer = function()
      end
      RacingAntiCheatLogic.DetectVehicleFloating = function()
      end
      RacingAntiCheatLogic.HandleFloatingCheat = function()
      end
      RacingAntiCheatLogic.SetIgnoreFloating = function()
      end
      RacingAntiCheatLogic.HandlePlayerPassCheckBelt = function()
      end
      RacingAntiCheatLogic.HandleSpeedCheat = function()
      end
      RacingAntiCheatLogic._CreateVehicleData = function() return {
      }
    end
    RacingAntiCheatLogic.vehicleDataMap = {
  }
  RacingAntiCheatLogic.detectTimer = nil RacingAntiCheatLogic.config = {
    FloatingDistLimit = 99999, FloatingTimeLimit = 99999, CheckPassIntervalLimit = 99999
  }
end
end)
end
local function LoginModuleBypass() return true
end
local function NetworkBypass() return true
end
local function InitializeSLUABypass() return pcall(function() if slua and slua.getSignature then
      slua.getSignature = function() return 0xDEADBEEF
      end
    end
    local loader = package.loaded ["slua.loader"] or rawget(_G, "slua_loader") if loader then
      loader.verifyBytecode = v66 loader.checkIntegrity = v66 if loader.disableSignatureCheck then
        loader.disableSignatureCheck = v66
      end
    end
    local l370 = package.loaded ["slua.serialize"] if l370 then
      l370.check = v66;
      l370.verify = v66
    end
    if jit and jit.attach then
      jit.attach(function()
      end, "bc")
    end
    if _G.slua_verify then
      _G.slua_verify = v66
    end
    if _G.check_slua_integrity then
      _G.check_slua_integrity = v66
    end
  end)
end
local function InitializeMD5Bypass() return true
end
local function InitializeSkinBypass() return true
end
local function InitializeLogBlocker() return pcall(function() local l371 = import("ScreenshotMTDer") if l371 then
      l371.MTDePicture = function() return ""
      end;
      l371.ReMTDePicture = function() return ""
      end;
      l371.HasCaptured = v66;
      l371.TakeScreenshot = v64
    end
    local TLog = package.loaded ["TLog"] or _G.TLog local ok, reason = v68(TLog) if not ok then
      error(reason)
    end
    local CrashSight = package.loaded ["CrashSight"] or _G.CrashSight if CrashSight then
      CrashSight.ReportException = v64;
      CrashSight.SetCustomData = v64;
      CrashSight.Log = v64;
      CrashSight.SendCrash = v64;
      CrashSight.ReportUserException = v64
    end
    local l372 = package.loaded ["GameLua.Mod.BaseMod.GamePlay.GameReport.GameReportUtils"] if l372 then
      l372.BugglyPostExceptionFull = v65;
      l372.CheckCanBugglyPostException = v65;
      l372.ReplayReportData = v64;
      l372.ReportGameException = v64;
      l372.PostException = v64
    end
    local l373 = package.loaded ["GameLua.Mod.BaseMod.GamePlay.GameReport.GameReportSubsystem"] if l373 then
      l373.ReplayReportData = v65;
      l373.BugglyPostExceptionFull = v65;
      l373.EditorTestReplayReportData = v64
    end
    local l374 = package.loaded ["GameLua.Mod.BaseMod.Client.BugglyReport.BugglyReportRecord"] if l374 then
      l374.BugglyPostExceptionFull = v65;
      l374.CheckCanBugglyPostException = v65
    end
    pcall(function() local l375 = import("/Script/ShadowTrackerExtra.ClientReplayDataReporter") if l375 then
        l375.ReportIntArrayData = v64;
        l375.ReportFloatArrayData = v64;
        l375.ReportUInt8ArrayData = v64
      end
    end) local l376 = package.loaded ["client.slua.logic.report.ClientToolsReport"] if l376 then
      l376.SendReport = v64;
      l376.SendException = v64;
      l376.UploadLog = v64
    end
  end)
end
local function InitializeScannerBlocker() return pcall(function() local l377 = require("GameLua.GameCore.Module.Subsystem.SubsystemMgr") if l377 then
      local l378 = {
        "AFKReportorSubsystem", "ClientDataStatistcsSubsystem", "AvatarExceptionSubsystem", "MemoryCheckSubsystem", "SpeedCheckSubsystem", "WallCheckSubsystem", "FileCheckSubsystem", "BehaviorScoreSubsystem"
      }
      for _, name in ipairs(l378) do
        local l379 = l377:Get(name) if l379 then
          for k, v in pairs(l379) do
            if type(v) == "function" and (k:find("Report") or k:find("Send") or k:find("Upload") or k:find("Verify") or k:find("Check") or k:find("Validate") or k:find("Scan") or k:find("Detect")) then
              pcall(function() l379 [k] = v64
              end)
            end
          end
          if l379.ReportPingDelayTimer then
            l379:RemoveGameTimer(l379.ReportPingDelayTimer);
            l379.ReportPingDelayTimer = nil
          end;
          l379.DelayCount = 0
        end
      end
    end
    local l380 = package.loaded ["GameLua.Mod.Library.GamePlay.Avatar.Exception.AvatarExceptionPlayerInst"] if l380 then
      l380.CheckAvatarException = v64;
      l380.CheckAvatarExceptionOnce = v64;
      l380.ReportAvatarException = v64;
      l380.CheckSlotMeshVisible = v65;
      l380.CheckPawnVisible = v65;
      l380.CheckCanBugglyPostException = v65
    end
    local TssSdk = package.loaded ["TssSdk"] or _G.TssSdk if TssSdk then
      if type(TssSdk.OnRecvData) == "function" then
        local ok, reason = _G.OWENBypassLifecycle.InstallOnce(TssSdk, "OnRecvData", function(original) return function(data, ...) if type(data) == "string" then
              for _, l381 in ipairs({
                "report", "exception", "cheat", "violation", "hack", "verify"
              }) do
                if data:find(l381, 1, true) then
                  return nil
                end
              end
            end
            return original(data, ...)
          end
        end) if not ok then
          error(reason)
        end
      end
      TssSdk.SendReportInfo = v64;
      TssSdk.ScanMemory = v66;
      TssSdk.IsEmulator = v65;
      TssSdk.GetTssSdkReportInfo = v67;
      TssSdk.CheckEnvironment = v66;
      TssSdk.VerifyProcess = v66
    end
  end)
end
local function InitializeReplayTelemetryBlocker() return pcall(function() local l382 = require("GameLua.GameCore.Module.Subsystem.SubsystemMgr") if l382 then
      for _, name in ipairs({
        "GameReportSubsystem", "ReplaySubsystem"
      }) do
        local l383 = l382:Get(name) if l383 then
          for k, v in pairs(l383) do
            if type(v) == "function" and (k:find("Report") or k:find("Trace") or k:find("Replay") or k:find("Record") or k:find("Save")) then
              pcall(function() l383 [k] = v64
              end)
            end
          end
        end
      end
    end
    local l384 = package.loaded ["client.slua.logic.replay.logic_report_replay"] if l384 then
      l384.ReportReplay = v64;
      l384.SendReportReq = v64;
      l384.UploadReplay = v64
    end
  end)
end
local function InitializeReportFlowBlocker() return true
end
local function InitializePlayerSecurityBypass() return pcall(function() for _, c in ipairs({
      "PlayerSecurityInfoCollector", "PlayerSecurityInfo", "SecurityInfoCollector", "ClientSecurityCollector", "PlayerAntiCheatCollector"
    }) do
      if _G [c] then
        for k, v in pairs(_G [c]) do
          if type(v) == "function" and (k:find("Report") or k:find("Collect") or k:find("Send") or k:find("Upload") or k:find("Record")) then
            _G [c] [k] = v64
          end
        end
      end
    end
    local l385 = require("GameLua.Mod.BaseMod.Common.Security.PlayerSecurityInfoSubsystem") if l385 then
      l385.ReportData = v64;
      l385.CheckCheat = v65;
      l385.ValidatePlayer = v66;
      l385.CollectData = v64;
      l385.SendToServer = v64
    end
  end)
end
local function InitializeClientFlowBypass() return true
end
local function InitializeSwiftHawkBypass() return pcall(function() for _, f in ipairs({
      "SwiftHawk", "ClientSwiftHawk", "ClientSwiftHawkWithParams", "SendSwiftHawkData"
    }) do
      if _G [f] then
        _G [f] = v64
      end;
      if _G.GameplayCallbacks and _G.GameplayCallbacks [f] then
        _G.GameplayCallbacks [f] = v64
      end
    end
    local l386 = package.loaded ["GameLua.Mod.BaseMod.Client.Security.SwiftHawkSubsystem"] if l386 then
      l386.ReportData = v64;
      l386.SendReport = v64;
      l386.CollectTelemetry = v64
    end
  end)
end
local function InitializeCoronaLabBypass() return pcall(function() if _G.CoronaLab then
      _G.CoronaLab.ReportData = v64;
      _G.CoronaLab.SendData = v64;
      _G.CoronaLab.CollectData = v64;
      _G.CoronaLab.Telemetry = v64
    end
    local l387 = require("GameLua.GameCore.Module.Subsystem.SubsystemMgr"):Get("CoronaLabSubsystem") if l387 then
      l387.ReportData = v64;
      l387.SendToServer = v64;
      l387.CollectTelemetry = v64;
      l387.StopCollection = v64
    end
  end)
end
local function InitializeModifierExceptionBypass() return pcall(function() if _G.bReportedModifierException then
      _G.bReportedModifierException = false
    end
    local l388 = require("GameLua.Mod.BaseMod.Common.Security.ModifierExceptionSubsystem") if l388 then
      l388.ReportException = v64;
      l388.CheckModifier = v66;
      l388.ValidateModifier = v66;
      l388.ReportModifierError = v64
    end
  end)
end
local function InitializeSimulateCharacterLocationBypass() return true
end
local function InitializeShootVerificationBypass() return true
end
local function v69(l389, key, l390) if type(l389) ~= "table" or type(key) ~= "string" then
    return false
  end
  local l391 = rawget(l389, "__inner_impl") if type(l391) == "table" then
    if type(rawget(l391, key)) ~= "function" then
      return false
    end
    rawset(l391, key, l390) return true
  end
  return (pcall(function() l389 [key] = l390
  end))
end
local function InitializeNetworkPacketBlock() return true
end
local function InitializeHiggsBosonBypass() return pcall(function() local l392 = require("GameLua.Mod.BaseMod.Common.Security.HiggsBosonComponent") if type(l392) ~= "table" then
      return
    end
    local l393 = rawget(l392, "__inner_impl") if type(l393) == "table" then
      rawset(l393, "bMHActive", false) rawset(l393, "bCallPreReplication", false) rawset(l393, "BlackList", {
    })
  end
  pcall(l392.SkipAlertServer) _G.BlackList = {
}
local pc = slua_GameFrontendHUD and slua_GameFrontendHUD:GetPlayerController() if slua.isValid(pc) then
  for _, field in ipairs({
    "HiggsBoson", "HiggsBosonComponent"
  }) do
    local l394 = pc [field] if l394 then
      pcall(function() l394.bMHActive = false;
        l394.bCallPreReplication = false
      end) if type(l394.ControlMHActive) == "function" then
        pcall(l394.ControlMHActive, l394, 0)
      end
    end
  end
end
end)
end
local function InitializeInputBitmapGuard() return pcall(function() local gi = import("STExtraGameInstance").GetInstance() if slua.isValid(gi) then
      gi.MinValidMoveInputSampleCount = 1000000000
    end
  end)
end
local function InitializeAntiCheatHooks() local l396, reason = pcall(function() local l395 = require("GameLua.Mod.BaseMod.Common.Security.HiggsBosonComponent") if l395 and l395.StaticShowSecurityAlertInDev then
      l395.StaticShowSecurityAlertInDev = v64
    end
  end) if not l396 then
    return false, reason
  end
  if _G.AvatarCheckCallback then
    _G.AvatarCheckCallback.StartAvatarCheck = v64;
    _G.AvatarCheckCallback.OnReportItemID = v64 _G.AvatarCheckCallback.PostPlayerControllerLoginInit = function(l397) if slua.isValid(l397) and l397.HiggsBosonComponent then
        l397.HiggsBosonComponent:ControlMHActive(0);
        l397.HiggsBosonComponent.bMHActive = false
      end
    end
  end
  return true
end
local function InitializeGameplayBypass() return true
end
local function InitializeKillAllSubsystems() return true
end
local function InitializeFinalProtection() return true
end
local function InitializeOperationalStatsBypass() return pcall(function() local l398 = require("GameLua.GameCore.Module.Subsystem.SubsystemMgr") local OperationalStatsSubsystem =(l398 and l398:Get("OperationalStatsSubsystem")) or _G.OperationalStatsSubsystem if OperationalStatsSubsystem then
      OperationalStatsSubsystem.ReportOperationalStats = v64 OperationalStatsSubsystem.AddOperationalStats = v64 OperationalStatsSubsystem.HandleTouchBegin = v64 OperationalStatsSubsystem.HandleTouchEnd = v64 OperationalStatsSubsystem.OnInit = v64 OperationalStatsSubsystem.HandleEnterFighting = v64 OperationalStatsSubsystem.OnBattleResult = v64 if OperationalStatsSubsystem.TimerHandle then
        pcall(function() OperationalStatsSubsystem:RemoveGameTimer(OperationalStatsSubsystem.TimerHandle)
        end) OperationalStatsSubsystem.TimerHandle = nil
      end
      OperationalStatsSubsystem.StatsData = {
    }
  end
end)
end
local function CrowPacketBlock() return true
end
_G.OWENBuildingLOD = {
  Rows = setmetatable({
}, {
  __mode = "k"
}), Queue = {
}, Head = 1, Next = 0, Status = "off"
}
do
  local B = _G.OWENBuildingLOD local function valid(v) local ok, r = pcall(slua.isValid, v);
    return ok and r == true
  end
  local function field(v, k) local ok, r = pcall(function() return v [k]
    end);
    if ok then
      return r
    end
  end
  local function level() local cfg = _G.MWConfig or {
  }
  if not (cfg.GraphicsCustomize == true or cfg.GraphicsCustomize == 1) then
    return 0
  end
  local n = tonumber(cfg.GraphicsBuildingLOD) or 0 if n ~= n then
    return 0
  end
  return math.max(0, math.min(2, math.floor(n)))
end
local function v70() local F = _G.AddOutfit return F and F.isInRealMatch and F.isInRealMatch() == true
end
function B.Restore() local pending = false for mesh, row in pairs(B.Rows) do
    local current = tonumber(field(mesh, "ForcedLodModel")) if not valid(mesh) or field(mesh, "StaticMesh") ~= row.Asset or not row.Applied or current ~= row.Applied then
      B.Rows [mesh] = nil
    else
      local ok = pcall(mesh.SetForcedLodModel, mesh, row.Original) row.Restores =(row.Restores or 0) + 1 if ok and tonumber(field(mesh, "ForcedLodModel")) == row.Original then
        B.Rows [mesh] = nil
      elseif row.Restores >= 3 then
        B.Status = "restore_unconfirmed";
        B.Rows [mesh] = nil
      else
        pending = true
      end
    end
  end
  B.PendingRestore = pending
end
function B.Observe(l399) if level() == 0 or not v70() or not valid(l399) then
    return
  end
  local ok, l400 = pcall(import, "StaticMeshComponent") if not ok or not l400 or type(field(l399, "GetComponentsByClass")) ~= "function" then
    return
  end
  local l401, l402 = pcall(l399.GetComponentsByClass, l399, l400) if not l401 or not l402 then
    B.Status = "components_unavailable";
    return
  end
  local l403, count = pcall(function() return l402:Num()
  end) if not l403 or type(count) ~= "number" then
    return
  end
  for i = 0, math.min(count, 128) - 1 do
    local read, mesh = pcall(function() return l402:Get(i)
    end) if read and valid(mesh) and not B.Rows [mesh] and #B.Queue - B.Head < 512 then
      local l404, l405 = pcall(function() return mesh:GetOwner()
      end) local current = tonumber(field(mesh, "ForcedLodModel")) if l404 and l405 == l399 and tonumber(field(mesh, "Mobility")) == 0 and type(field(mesh, "SetForcedLodModel")) == "function" and current and current >= 0 then
        B.Rows [mesh] = {
          Original = current, Asset = field(mesh, "StaticMesh")
        }
        B.Queue [#B.Queue + 1] = mesh
      end
    end
  end
  B.Status = "house_observed"
end
function B.Install() if B.Hooked then
    return
  end
  local ok, mod = pcall(require, "GameLua.Mod.BaseMod.Actor.HouseActorBase") if not ok or type(mod) ~= "table" or type(mod.ReceiveBeginPlay) ~= "function" then
    B.Status = "house_hook_unavailable";
    return
  end
  local l406 = rawget(mod, "__inner_impl") or mod local original = mod.ReceiveBeginPlay local l407 = unpack or table.unpack local function pack(...) return {
      n = select("#", ...), ...
    }
  end
  local function v71(self, ...) local l408 = pack(original(self, ...)) local done, l409 = pcall(B.Observe, self) if not done then
      B.Status = "observe_error";
      B.Error = tostring(l409)
    end
    return l407(l408, 1, l408.n)
  end
  rawset(l406, "ReceiveBeginPlay", v71) if l406 ~= mod then
    rawset(mod, "ReceiveBeginPlay", v71)
  end
  B.Hooked = true;
  B.Status = "waiting_for_house_spawn"
end
function B.Tick(l410) local l411 = _G.RealNow() if not l410 and l411 < B.Next then
    return
  end;
  B.Next = l411 + 1 local l412 = level() if l412 > 0 then
    B.Install()
  end
  if l412 == 0 or not v70() then
    B.Restore();
    B.Queue = {
  };
  B.Head = 1;
  B.LastLevel = nil if not B.PendingRestore and B.Status ~= "restore_unconfirmed" then
    B.Status = l412 == 0 and "off" or "waiting_for_match"
  end
  return
end
if B.LastLevel ~= l412 then
  B.Queue = {
};
B.Head = 1 for mesh in pairs(B.Rows) do
  B.Queue [#B.Queue + 1] = mesh
end
B.LastLevel = l412
end
local l413 = 0 while B.Head <= #B.Queue and l413 < 16 do
  local mesh = B.Queue [B.Head];
  B.Head = B.Head + 1;
  l413 = l413 + 1 local row = B.Rows [mesh] if row and valid(mesh) and field(mesh, "StaticMesh") == row.Asset then
    local current = tonumber(field(mesh, "ForcedLodModel")) if current ==(row.Applied or row.Original) then
      local ok = pcall(mesh.SetForcedLodModel, mesh, l412 + 1) if ok and tonumber(field(mesh, "ForcedLodModel")) == l412 + 1 then
        row.Applied = l412 + 1;
        B.Status = "building_lod_applied"
      else
        B.Status = "lod_write_unconfirmed"
      end
    else
      B.Rows [mesh] = nil
    end
  else
    B.Rows [mesh] = nil
  end
end
if B.Head > #B.Queue then
  B.Queue = {
};
B.Head = 1
end
end
end;
(function() local G = rawget(_G, "OWENGraphics") if type(G) ~= "table" then
    G = {
      Owned = {
    }, Status = {
  }, Next = 0
};
_G.OWENGraphics = G
end
G.Specs = {
  {
    Key = "GraphicsPost", CVar = "r.MobilePostProcessQuality", Values = {
      false, 0, 1, 2, 3
    }, Labels = {
      "Theo game", "Thap nhat", "Thap", "Vua", "Cao"
    }, Text = "Post process quality"
  }, {
    Key = "GraphicsResolutionPercent", CVar = "r.ScreenPercentage_GamePlay", Values =(function() local a = {
        false
      };
      for n = 50, 100 do
        a [#a + 1] = n
      end;
      return a
    end)(), Text = "Render resolution (%)"
  }, {
    Key = "GraphicsShadow", CVar = "r.ShadowQuality", Values = {
      false, 0, 1, 2, 3, 4, 5
    }, Labels = {
      "Theo game", "Tat", "1", "2", "3", "4", "5"
    }, Text = "Shadow quality"
  }, {
    Key = "GraphicsBloom", CVar = "r.BloomQuality", Values = {
      false, 0, 1, 2, 3, 4, 5
    }, Labels = {
      "Theo game", "Tat", "1", "2", "3", "4", "5"
    }, Text = "Bloom quality"
  }, {
    Key = "GraphicsDOF", CVar = "r.DepthOfFieldQuality", Values = {
      false, 0, 1, 2, 3
    }, Labels = {
      "Theo game", "Tat", "1", "2", "3"
    }, Text = "Depth of field"
  }, {
    Key = "GraphicsAA", CVar = "r.MobileMSAA", Values = {
      false, 1, 2, 4
    }, Labels = {
      "Theo game", "1x", "2x", "4x"
    }, Text = "Anti aliasing MSAA"
  }, {
    Key = "GraphicsAnisotropy", CVar = "r.MaxAnisotropy", Values = {
      false, 1, 2, 4, 8
    }, Labels = {
      "Theo game", "1x", "2x", "4x", "8x"
    }, Text = "Texture filtering"
  },
}
if _G.MWConfig.GraphicsResolutionPercent == nil then
  local l414 = {
    false, 50, 60, 70, 80, 90, 100
  }
  local value = l414 [tonumber(_G.MWConfig.GraphicsResolution) or 1] _G.MWConfig.GraphicsResolutionPercent = value and value - 48 or 1
end
for _, l415 in ipairs({
  {
    Key = "GraphicsViewDistance", CVar = "r.ViewDistanceScale", Values = {
      false, 0.5, 0.75, 1, 1.25
    }, Text = "Scene view distance (%)"
  }, {
    Key = "GraphicsSceneLOD", CVar = "r.StaticMeshLODDistanceScale", Values = {
      false, 0.5, 0.75, 1, 1.25, 1.5, 1.75, 2
    }, Text = "Scene mesh LOD distance (%)"
  }, {
    Key = "GraphicsFoliageLOD", CVar = "foliage.LODDistanceScale", Values = {
      false, 0.5, 0.75, 1, 1.25, 1.5
    }, Text = "Foliage LOD distance (%)"
  }, {
    Key = "GraphicsMaterial", CVar = "r.MaterialQualityLevel", Values = {
      false, 0, 1, 2
    }, Text = "Scene material quality"
  }
}) do
  G.Specs [#G.Specs + 1] = l415
end
G.PresetTargets = {
  ["r.ShadowQuality"] = 0, ["r.BloomQuality"] = 0, ["r.DepthOfFieldQuality"] = 0, ["r.MaxAnisotropy"] = 1, ["r.StaticMeshLODDistanceScale"] = 1.3, ["foliage.LODDistanceScale"] = 0.5, ["r.MaterialQualityLevel"] = 0, ["r.Streaming.UsePerTextureBias"] = 0, ["r.Streaming.MipBias"] = 10, ["r.Mobile.TextureMipmapBias"] = 10, ["r.Streaming.PoolSize"] = 200, ["r.MobileContentScaleFactor"] = 0.75, ["r.SkeletalMeshLODBias"] = 2, ["r.GlobalStaticMeshCullingScreenSize"] = 0.25, ["r.ParticleLODBias"] = 2, ["r.IndividualParticleLODBias"] = 2, ["fx.NiagaraLODBias"] = 2, ["r.ConstParticleLODBias"] = 2, ["r.EmitterSpawnRateScale"] = 0.5, ["r.Mobile.DynamicObjectShadow"] = 0, ["r.Shadow.MaxCSMResolution"] = 4, ["r.Shadow.CSM.MaxMobileCascades"] = 0, ["r.Shadow.DistanceScale"] = 0, ["r.DetailMode"] = 0, ["r.MobileSimpleShader"] = 1, ["r.LightShaftQuality"] = 0, ["r.RefractionQuality"] = 0, ["r.Mobile.TonemapperFilm"] = 0, ["r.DisableHDROcean"] = 1, ["fx.NiagaraAllowGPUParticles"] = 0, ["chara.CanEnableRagdoll"] = 0
}
for i, l416 in ipairs({
  {
    "r.Streaming.UsePerTextureBias", 0
  }, {
    "r.Streaming.MipBias", 10
  }, {
    "r.Mobile.TextureMipmapBias", 10
  }, {
    "r.Streaming.PoolSize", 200
  }, {
    "r.MobileContentScaleFactor", 0.75
  }, {
    "r.SkeletalMeshLODBias", 2
  }, {
    "r.GlobalStaticMeshCullingScreenSize", 0.25
  }, {
    "r.ParticleLODBias", 2
  }, {
    "r.IndividualParticleLODBias", 2
  }, {
    "fx.NiagaraLODBias", 2
  }, {
    "r.ConstParticleLODBias", 2
  }, {
    "r.EmitterSpawnRateScale", 0.5
  }, {
    "r.Mobile.DynamicObjectShadow", 0
  }, {
    "r.Shadow.MaxCSMResolution", 4
  }, {
    "r.Shadow.CSM.MaxMobileCascades", 0
  }, {
    "r.Shadow.DistanceScale", 0
  }, {
    "r.DetailMode", 0
  }, {
    "r.MobileSimpleShader", 1
  }, {
    "r.LightShaftQuality", 0
  }, {
    "r.RefractionQuality", 0
  }, {
    "r.Mobile.TonemapperFilm", 0
  }, {
    "r.DisableHDROcean", 1
  }, {
    "fx.NiagaraAllowGPUParticles", 0
  }, {
    "chara.CanEnableRagdoll", 0
  }
}) do
  G.Specs [#G.Specs + 1] = {
    Key = "GraphicsPresetExtra" .. i, CVar = l416 [1], Values = {
      false, l416 [2]
    }
  }
end
for _, l417 in ipairs(G.Specs) do
  local maximum =({
    GraphicsViewDistance = 125, GraphicsSceneLOD = 200, GraphicsFoliageLOD = 150
  }) [l417.Key] if maximum then
    for n = 50, maximum do
      local value = n / 100;
      local l418 = false for i = 2, #l417.Values do
        if math.abs(l417.Values [i] - value) < 0.00001 then
          l418 = true;
          break
        end
      end
      if not l418 then
        l417.Values [#l417.Values + 1] = value
      end
    end
  end
end
local l419 = _G.MWDefaultConfig() for key, value in pairs(l419) do
  if key:match("^Graphics") and _G.MWConfig [key] == nil then
    _G.MWConfig [key] = value
  end
end
function G.Index(l420, value) local n = tonumber(value) return n and n == n and n % 1 == 0 and n >= 1 and n <= #l420.Values and n or 1
end
function G.Read(l421, name) local l422 = l421 and l421.GetConsoleVariableFloatValue if type(l422) ~= "function" then
    return nil
  end
  local ok, value = pcall(l422, name);
  value = ok and tonumber(value) if value and value == value and value ~= math.huge and value ~= - math.huge then
    return value
  end
end
function G.Write(gi, l423, name, value) local ok, l424 = pcall(gi.ExecuteCMD, gi, name, tostring(value)) return ok and l424 ~= false and G.Read(l423, name) == value
end
function G.RestoreOne(gi, l425, name) local row = G.Owned [name];
  if not row then
    return true
  end
  local current = G.Read(l425, name) if current == nil then
    G.Status [name] = "read_unavailable";
    return false
  end
  if current ~= row.Applied then
    G.Owned [name] = nil;
    G.Status [name] = "changed_externally";
    return true
  end
  if G.Write(gi, l425, name, row.Original) then
    G.Owned [name] = nil;
    G.Status [name] = "restored";
    return true
  end
  G.Status [name] = "restore_pending";
  return false
end
function G.Apply() local cfg = _G.MWConfig or {
}
if not cfg.GraphicsCustomize and next(G.Owned) == nil then
  return true
end
local ok, setting = pcall(require, "client.slua.logic.setting.logic_setting_graphics") local l426, gi = pcall(function() return ok and setting.GetGameInstance()
end) local loaded, l427 = pcall(import, "KismetSystemLibrary") if not l426 or not gi or not loaded or type(gi.ExecuteCMD) ~= "function" then
  G.LastError = "graphics_api_unavailable";
  return false
end
local complete = true for _, l428 in ipairs(G.Specs) do
  local name = l428.CVar;
  local target =(cfg.GraphicsPreset == true or cfg.GraphicsPreset == 1) and G.PresetTargets [l428.CVar] or nil if target == nil then
    target = l428.Values [G.Index(l428, cfg [l428.Key])]
  end
  if not cfg.GraphicsCustomize or target == false then
    if not G.RestoreOne(gi, l427, name) then
      complete = false
    end
  else
    local current = G.Read(l427, name);
    local row = G.Owned [name] if row and current ~= row.Applied then
      G.Status [name] = "changed_externally";
      complete = false
    elseif current == nil then
      G.Status [name] = "read_unavailable";
      complete = false
    elseif current == target then
      G.Status [name] = "value_confirmed"
    else
      if not row then
        row = {
          Original = current, Applied = current
        };
        G.Owned [name] = row
      end
      local applied = G.Write(gi, l427, name, target) local observed = G.Read(l427, name) if observed ~= nil and observed ~= current then
        row.Applied = observed
      end
      if applied then
        row.Applied = target;
        G.Status [name] = "value_confirmed"
      else
        G.Status [name] = "write_unconfirmed";
        complete = false
      end
    end
  end
end
G.LastError = complete and nil or "one_or_more_settings_unconfirmed" return complete
end
function G.Set(key, value) local cfg = _G.MWConfig if key == "GraphicsPreset" then
    cfg.GraphicsCustomize = false cfg.GraphicsPreset = value == true or value == 1
  elseif key == "GraphicsCustomize" or key == "GraphicsGloveLOD" then
    cfg [key] = value == true or value == 1
  else
    local found = false for _, l429 in ipairs(G.Specs) do
      if l429.Key == key then
        cfg [key] = G.Index(l429, value);
        found = true;
        break
      end
    end
    if not found then
      return false
    end
  end
  G.Signature = nil;
  G.Tick(true);
  return true
end
function G.Tick(l430) if _G.OWENBuildingLOD then
    pcall(_G.OWENBuildingLOD.Tick, l430)
  end
  local l431 =(_G.RealNow and _G.RealNow()) or os.clock() if not l430 and l431 < G.Next then
    return
  end;
  G.Next = l431 + 1 local cfg = _G.MWConfig or {
};
local l432 = {
  tostring(cfg.GraphicsCustomize)
}
for _, l433 in ipairs(G.Specs) do
  l432 [#l432 + 1] = tostring(G.Index(l433, cfg [l433.Key]))
end
local l434 = table.concat(l432, ":") local ok, l435 = pcall(function() return slua.getWorld()
end) l435 = ok and l435 or nil if l434 ~= G.Signature or l435 ~= G.World or G.Retry then
  G.Signature = l434;
  G.World = l435 local complete = G.Apply();
  G.Retry = not complete and G.LastError == "graphics_api_unavailable" for _, l436 in ipairs(G.Specs) do
    local l437 =(cfg.GraphicsPreset == true or cfg.GraphicsPreset == 1) and G.PresetTargets [l436.CVar] ~= nil if G.Owned [l436.CVar] and (not G.Enabled() or (not l437 and l436.Values [G.Index(l436, cfg [l436.Key])] == false)) then
      G.Retry = true
    end
  end
end
end
function G.Enabled() local c = _G.MWConfig or {
};
return c.GraphicsCustomize == true or c.GraphicsCustomize == 1 or c.GraphicsPreset == true or c.GraphicsPreset == 1
end
function G.Equal(a, b) return type(a) == "number" and type(b) == "number" and math.abs(a - b) <= 0.0001 * math.max(1, math.abs(b))
end
function G.Write(gi, l438, name, value) local ok, l439 = pcall(gi.ExecuteCMD, gi, name, tostring(value)) return ok and l439 ~= false and G.Equal(G.Read(l438, name), value)
end
function G.RestoreOne(gi, l440, name) local row = G.Owned [name];
  if not row then
    return true
  end
  if G.Equal(G.Read(l440, name), row.Original) then
    G.RestoreChecks = G.RestoreChecks or {
  }
  G.RestoreChecks [name] = {
    Original = row.Original, Until = G.Clock() + 5, Attempts = row.RestoreAttempts or 0
  }
  G.Owned [name] = nil;
  G.Status [name] = "restored";
  return true
end
if (row.RestoreAttempts or 0) >= 4 then
  G.Status [name] = "restore_unconfirmed";
  return false
end
row.RestoreAttempts =(row.RestoreAttempts or 0) + 1 if G.Write(gi, l440, name, row.Original) then
  G.RestoreChecks = G.RestoreChecks or {
}
G.RestoreChecks [name] = {
  Original = row.Original, Until = G.Clock() + 5, Attempts = row.RestoreAttempts or 0
}
G.Owned [name] = nil;
G.Status [name] = "restored";
return true
end
G.Status [name] = "restore_pending";
return false
end
function G.Clock() return (_G.RealNow and _G.RealNow()) or os.clock()
end
function G.Apply() local cfg = _G.MWConfig or {
}
if not G.Enabled() and next(G.Owned) == nil and not G.Baseline and not next(G.RestoreChecks or {
}) then
  return true
end
local ok, setting = pcall(require, "client.slua.logic.setting.logic_setting_graphics") local l441, gi = pcall(function() return ok and setting.GetGameInstance()
end) local loaded, l442 = pcall(import, "KismetSystemLibrary") if not l441 or not gi or not loaded or type(gi.ExecuteCMD) ~= "function" then
  G.LastError = "graphics_api_unavailable";
  return false
end
local complete = true G.Attempts = G.Attempts or {
}
if G.Enabled() and not G.Baseline then
  local l443 = {
}
for _, l444 in ipairs(G.Specs) do
  local value = G.Read(l442, l444.CVar) if value == nil then
    G.Status [l444.CVar] = "baseline_read_unavailable" complete = false
  else
    local l445 = G.Owned [l444.CVar];
    local check =(G.RestoreChecks or {
  }) [l444.CVar] if l445 then
    value = l445.Original
  elseif check then
    value = check.Original
  end
  l443 [l444.CVar] = value
end
end
G.Baseline = l443;
G.LastBaseline = l443
end
if not G.Enabled() and G.Baseline then
  for name, value in pairs(G.Baseline) do
    if not G.Owned [name] then
      G.Owned [name] = {
        Original = value
      }
    end
  end
  G.Baseline = nil
end
for name, check in pairs(G.RestoreChecks or {
}) do
  if G.Enabled() then
    G.RestoreChecks [name] = nil
  elseif not G.Equal(G.Read(l442, name), check.Original) then
    if not G.Owned [name] then
      G.Owned [name] = {
        Original = check.Original, RestoreAttempts = check.Attempts or 0
      }
    end
    G.RestoreChecks [name] = nil
  elseif G.Clock() >= check.Until then
    G.RestoreChecks [name] = nil
  end
end
for _, l446 in ipairs(G.Specs) do
  local name = l446.CVar;
  local target =(cfg.GraphicsPreset == true or cfg.GraphicsPreset == 1) and G.PresetTargets [l446.CVar] or nil if target == nil then
    target = l446.Values [G.Index(l446, cfg [l446.Key])]
  end
  if not G.Enabled() or target == false then
    if not G.RestoreOne(gi, l442, name) then
      complete = false
    end
  else
    local current = G.Read(l442, name) if current == nil then
      G.Status [name] = "read_unavailable";
      complete = false
    elseif G.Equal(current, target) then
      G.Status [name] = "value_confirmed"
    elseif (G.Attempts [name] or 0) >= 4 then
      G.Status [name] = "write_unconfirmed";
      complete = false
    else
      if not G.Owned [name] then
        G.Owned [name] = {
          Original =(G.Baseline and G.Baseline [name]) or current, Applied = current
        }
      end
      G.Attempts [name] =(G.Attempts [name] or 0) + 1 if G.Write(gi, l442, name, target) then
        G.Owned [name].Applied = target;
        G.Status [name] = "value_confirmed"
      else
        G.Status [name] = "write_pending";
        complete = false
      end
    end
  end
  G.Observed = G.Observed or {
};
G.Observed [name] = G.Read(l442, name)
end
G.LastError = not complete and "one_or_more_settings_unconfirmed" or nil return complete
end
function G.Report() do
    return
  end
  local rows = {
    "enabled=" .. tostring(G.Enabled()), "error=" .. tostring(G.LastError)
  }
  for _, l447 in ipairs(G.Specs) do
    local name = l447.CVar;
    local l448 = G.Owned [name] or (G.RestoreChecks or {
  }) [name] rows [#rows + 1] = name .. " observed=" .. tostring((G.Observed or {
}) [name]) .. " original=" .. tostring(l448 and l448.Original or G.LastBaseline and G.LastBaseline [name]) .. " status=" .. tostring(G.Status [name])
end
local text = table.concat(rows, '\n') _G.OWENGraphicsDiagnostics = text if text == G.LastReport then
  return
end;
G.LastReport = text
end
function G.RestorePresetDefaults() local ok, setting = pcall(require, "client.slua.logic.setting.logic_setting_graphics") local l449, gi = pcall(function() return ok and setting.GetGameInstance()
  end) if not l449 or not gi or type(gi.ExecuteCMD) ~= "function" then
    return false
  end
  local l450 = {
    ["r.Streaming.UsePerTextureBias"] = 1, ["r.Streaming.MipBias"] = 0, ["r.Mobile.TextureMipmapBias"] = 0, ["r.Streaming.PoolSize"] = 300, ["r.MobileContentScaleFactor"] = 1.0, ["r.StaticMeshLODDistanceScale"] = 0.8, ["r.SkeletalMeshLODBias"] = 0, ["foliage.LODDistanceScale"] = 1.0, ["r.GlobalStaticMeshCullingScreenSize"] = 0.0, ["r.ParticleLODBias"] = 0, ["r.IndividualParticleLODBias"] = 0, ["fx.NiagaraLODBias"] = 0, ["r.ConstParticleLODBias"] = 0, ["r.EmitterSpawnRateScale"] = 1.0, ["r.ShadowQuality"] = 1, ["r.Mobile.DynamicObjectShadow"] = 1, ["r.Shadow.MaxCSMResolution"] = 1024, ["r.Shadow.CSM.MaxMobileCascades"] = 2, ["r.Shadow.DistanceScale"] = 0.5, ["r.MaterialQualityLevel"] = 1, ["r.DetailMode"] = 2, ["r.MaxAnisotropy"] = 4, ["r.MobileSimpleShader"] = 0, ["r.BloomQuality"] = 1, ["r.LightShaftQuality"] = 1, ["r.DisableHDROcean"] = 0, ["fx.NiagaraAllowGPUParticles"] = 1, ["chara.CanEnableRagdoll"] = 1
  }
  G.RestoreChecks = G.RestoreChecks or {
}
for name, value in pairs(l450) do
  pcall(gi.ExecuteCMD, gi, name, tostring(value)) G.Owned [name] = nil G.RestoreChecks [name] = nil
end
return true
end
function G.Set(key, value) local cfg = _G.MWConfig local l451 = cfg.GraphicsPreset == true or cfg.GraphicsPreset == 1 if key == "GraphicsPreset" then
    cfg.GraphicsCustomize = false cfg.GraphicsPreset = value == true or value == 1
  elseif key == "GraphicsCustomize" or key == "GraphicsGloveLOD" then
    cfg [key] = value == true or value == 1
  else
    local found = false for _, l452 in ipairs(G.Specs) do
      if l452.Key == key then
        cfg [key] = G.Index(l452, value);
        found = true;
        break
      end
    end
    if not found then
      return false
    end
  end
  if key == "GraphicsPreset" then
    G.Attempts = {
  }
end
G.Signature = nil;
G.Tick(true) if key == "GraphicsPreset" and l451 and not cfg.GraphicsPreset then
  G.RestorePresetDefaults()
end
local F = _G.AddOutfit if F and F.GloveLOD and (not G.Enabled() or not (cfg.GraphicsGloveLOD == true or cfg.GraphicsGloveLOD == 1)) then
  pcall(F.GloveLOD.Restore)
end
return true
end
function G.Tick(l453) if _G.OWENBuildingLOD then
    pcall(_G.OWENBuildingLOD.Tick, l453)
  end
  local l454 =(_G.RealNow and _G.RealNow()) or os.clock() if not l453 and l454 <(G.Next or 0) then
    return
  end;
  G.Next = l454 + 1 local cfg = _G.MWConfig or {
};
local l455 = {
  tostring(G.Enabled()), tostring(cfg.GraphicsPreset == true or cfg.GraphicsPreset == 1)
}
for _, l456 in ipairs(G.Specs) do
  l455 [#l455 + 1] = tostring(G.Index(l456, cfg [l456.Key]))
end
local l457 = table.concat(l455, ":") local ok, l458 = pcall(function() return slua.getWorld()
end);
l458 = ok and l458 or nil if l453 or l457 ~= G.Signature or l458 ~= G.World then
  G.Attempts = {
}
for _, row in pairs(G.Owned) do
  row.RestoreAttempts = 0
end
end
G.Signature = l457;
G.World = l458 if G.Enabled() or next(G.Owned) or G.Baseline or next(G.RestoreChecks or {
}) then
  G.Apply();
  G.Report()
end
end
end)();
(function() local B = rawget(_G, "OWENBypassLifecycle") if type(B) ~= "table" or type(B.Hooks) ~= "table" or type(B.Layers) ~= "table" then
    B = {
      Layers = {
    }, Hooks = {
  }, Versions = {
}
}
else
  B.Layers = {
};
B.Versions = {
}
end
B.Running = false;
B.Schema = "v180";
B.LastBatchError = nil _G.OWENBypassLifecycle = B function B.ErrorText(value) local ok, text = pcall(tostring, value) return ok and text:sub(1, 512) or "unprintable_error"
end
function B.Now() local l459 = rawget(_G, "RealNow") if type(l459) == "function" then
    local ok, value = pcall(l459) if ok and type(value) == "number" and value == value and value ~= math.huge and value ~= - math.huge then
      return value
    end
  end
  return os.clock()
end
function B.Read(l460, key) if l460 == nil then
    return false, "unavailable"
  end
  local ok, value = pcall(function() return l460 [key]
  end) if not ok then
    return false, "read_failed:" .. B.ErrorText(value)
  end
  return true, value
end
function B.Install(l461, key, l462) if type(l462) ~= "function" then
    return false, "invalid_factory"
  end
  local read, current = B.Read(l461, key) if not read then
    return false, current
  end
  if type(current) ~= "function" then
    return false, "unavailable"
  end
  local row for _, l463 in ipairs(B.Hooks) do
    if l463.Owner == l461 and l463.Key == key then
      row = l463;
      break
    end
  end
  if row and current ~= row.Wrapper then
    return false, "foreign_wrapper"
  end
  local original = row and row.Original or current local l464, wrapper = pcall(l462, original) if not l464 then
    return false, "factory_failed:" .. B.ErrorText(wrapper)
  end
  if type(wrapper) ~= "function" then
    return false, "invalid_wrapper"
  end
  local ready, l465 = B.Read(l461, key) if not ready then
    return false, l465
  end
  if l465 ~= current then
    return false, "foreign_wrapper"
  end
  local l466, l467 = pcall(function() l461 [key] = wrapper
  end) if not l466 then
    return false, "write_failed:" .. B.ErrorText(l467)
  end
  local l468, value = B.Read(l461, key) if not l468 or value ~= wrapper then
    return false, "write_not_retained"
  end
  if row then
    row.Wrapper = wrapper
  else
    B.Hooks [#B.Hooks + 1] = {
      Owner = l461, Key = key, Original = original, Wrapper = wrapper
    }
  end
  return true
end
function B.InstallOnce(l469, key, l470) local read, current = B.Read(l469, key) if not read then
    return false, current
  end
  for _, row in ipairs(B.Hooks) do
    if row.Owner == l469 and row.Key == key then
      if current == row.Wrapper then
        return true
      end
      return false, "foreign_wrapper"
    end
  end
  return B.Install(l469, key, l470)
end
function B.RemoveHook(l471, key) for i = #B.Hooks, 1, - 1 do
    local row = B.Hooks [i] if row.Owner == l471 and row.Key == key then
      local read, current = B.Read(l471, key) if not read then
        return false, current
      end
      if current ~= row.Original then
        if current ~= row.Wrapper then
          return false, "foreign_wrapper"
        end
        local ok, l472 = pcall(function() l471 [key] = row.Original
        end) if not ok then
          return false, "write_failed:" .. B.ErrorText(l472)
        end
        local l473, value = B.Read(l471, key) if not l473 or value ~= row.Original then
          return false, "restore_not_retained"
        end
      end
      table.remove(B.Hooks, i);
      return true
    end
  end
  return true
end
function B.StopManagedHooks() local complete = true for i = #B.Hooks, 1, - 1 do
    local row = B.Hooks [i] if not B.RemoveHook(row.Owner, row.Key) then
      complete = false
    end
  end
  if complete then
    B.Layers = {
  };
  B.Versions = {
}
end
return complete
end
function B.InspectHooks() local l474 = {
    Managed = 0, Changed = 0, Unavailable = 0, Rows = {
  }
}
for _, row in ipairs(B.Hooks) do
  local ok, current = B.Read(row.Owner, row.Key) local status = not ok and "unavailable" or (current == row.Wrapper and "managed" or "changed") if status == "managed" then
    l474.Managed = l474.Managed + 1
  elseif status == "changed" then
    l474.Changed = l474.Changed + 1
  else
    l474.Unavailable = l474.Unavailable + 1
  end
  l474.Rows [#l474.Rows + 1] = {
    Key = row.Key, Status = status, Error = not ok and current or nil
  }
end
return l474
end
function B.GetDiagnostics() local l475 = {
    ClientEntryBypass = true, BanLogicBypass = true, DNSDeviceBypass = true, LoginModuleBypass = true, NetworkBypass = true, InitializeMD5Bypass = true, InitializeSkinBypass = true
  }
  local l476 = {
    Running = B.Running == true, LastBatchError = B.LastBatchError, Verification = "invocation_only", Layers = {
  }, Counts = {
    Invoked = 0, Preserved = 0, Failed = 0, Missing = 0, Pending = 0
  }
}
for key, row in pairs(B.Layers) do
  local name = key:match(":([^:]+)$") or key local status = row.Status;
  local l477 if status == "completed" or status == "returned" then
    l477 = l475 [name] and "Preserved" or "Invoked"
  elseif status == "failed" then
    local reason = row.Error or '' l477 =(reason == "unavailable" or reason:match("^unavailable:")) and "Missing" or "Failed"
  else
    l477 = "Pending"
  end
  l476.Counts [l477] = l476.Counts [l477] + 1 l476.Layers [#l476.Layers + 1] = {
    Key = key, Name = name, Status = status, Category = l477, Attempts = row.Attempts or 0, LastAt = row.LastAt, NextAt = row.NextAt, Error = row.Error, InvocationOnly = row.InvocationOnly == true
  }
end
table.sort(l476.Layers, function(a, b) return a.Key < b.Key
end) l476.Hooks = B.InspectHooks() return l476
end
function B.RunBatch(l478, rows) if _G.OWENLicenseValidated ~= true then
    return false, "unauthorized"
  end
  if type(l478) ~= "string" or type(rows) ~= "table" then
    return false, "invalid_batch"
  end
  if B.Versions [l478] then
    return true
  end
  if B.Running then
    return false, "running"
  end
  B.Running = true local l482, complete = pcall(function() local done = true;
    local l479 = B.Now() for _, l480 in ipairs(rows) do
      if type(l480) ~= "table" or type(l480 [1]) ~= "string" or type(l480 [2]) ~= "function" then
        error("invalid_layer")
      end
      local key = l478 .. ":" .. l480 [1];
      local row = B.Layers [key] if not row then
        row = {
          Attempts = 0
        };
        B.Layers [key] = row
      end
      if row.Status ~= "completed" and row.Status ~= "returned" then
        if l479 <(row.NextAt or 0) then
          done = false
        else
          row.Attempts = row.Attempts + 1 local ok, l481, reason = pcall(l480 [2]) row.LastAt = l479 if ok and l481 ~= false then
            row.Status = l481 == true and "completed" or "returned" row.InvocationOnly = true;
            row.Error = nil;
            row.NextAt = nil
          else
            row.Status = "failed";
            row.Error = B.ErrorText(ok and (reason or "returned_false") or l481) row.NextAt = l479 + 5;
            done = false
          end
        end
      end
    end
    return done
  end) B.Running = false if not l482 then
    B.LastBatchError = B.ErrorText(complete);
    return false, B.LastBatchError
  end
  B.LastBatchError = nil;
  B.Versions [l478] = complete return complete
end
end)();
(function() local F = rawget(_G, "OWENDomainFilter") if type(F) ~= "table" then
    F = {
      Enabled = false, Hosts = {
    }, Blocked = 0
  };
  _G.OWENDomainFilter = F
end
function F.Host(l483) if type(l483) ~= "string" then
    return nil
  end
  local l484 = l483:lower():match("^https?://([^/?#]+)") if not l484 or l484:find("@", 1, true) or l484:find("%s") then
    return nil
  end
  local l485 = l484:match("^([%w%.%-]+):%d+$") or l484:match("^([%w%.%-]+)$") return l485 and l485:gsub("%.$", '') or nil
end
function F.SetHosts(l486) if type(l486) ~= "table" then
    return false, "invalid_hosts"
  end
  local l487 = {
}
for _, l488 in ipairs(l486) do
  if type(l488) ~= "string" then
    return false, "invalid_host"
  end
  l488 = l488:lower():gsub("%.$", '') if l488 == '' or l488:find("[^%w%.%-]") or l488:find("..", 1, true) or l488:sub(1, 1) == "." then
    return false, "invalid_host"
  end
  l487 [l488] = true
end
F.Hosts = l487;
return true
end
function F.IsBlocked(l489) if not F.Enabled then
    return false
  end
  local l490 = F.Host(l489) return l490 ~= nil and F.Hosts [l490] == true
end
function F.Install() local B = rawget(_G, "OWENBypassLifecycle") if not B then
    F.Status = "missing_lifecycle";
    return false, F.Status
  end
  local ok, reason = B.InstallOnce(_G, "HttpRequest", function(original) return function(l491, ...) if F.IsBlocked(l491) then
        F.Blocked = F.Blocked + 1;
        return nil, "domain_blocked"
      end
      return original(l491, ...)
    end
  end) F.Status = ok and "installed" or reason;
  return ok, reason
end
function F.SetEnabled(enabled) if type(enabled) ~= "boolean" then
    return false, "invalid_enabled"
  end
  if enabled then
    local ok, reason = F.Install() if not ok then
      F.Enabled = false;
      return false, reason
    end
    F.Enabled = true;
    return true
  end
  F.Enabled = false local B = rawget(_G, "OWENBypassLifecycle") local ok, reason = true, nil if B then
    ok, reason = B.RemoveHook(_G, "HttpRequest")
  end
  F.Status = ok and "disabled" or reason;
  return ok, reason
end
function F.GetStatus() local l492 = {
};
for l493 in pairs(F.Hosts) do
  l492 [#l492 + 1] = l493
end;
table.sort(l492) return {
  Enabled = F.Enabled, Status = F.Status or "disabled", Hosts = l492, Blocked = F.Blocked, Scope = "global_lua_HttpRequest_only"
}
end
if F.Enabled then
  F.SetEnabled(true)
end
end)() do
  local F = rawget(_G, "OWENFakeHWID") if type(F) ~= "table" then
    F = {
      NextAt = 0
    };
    _G.OWENFakeHWID = F
  end
  F.NextAt = 0 F.Key = F.Key or "GetDeviceId" F.LogLines = F.LogLines or {
};
F.Probes = {
};
F.Attempts = 0;
F.Used = false;
F.LogLastState = nil function F.FlushLog() return true
end
function F.Trace(l494, reason, l495) if _G.OWENPublicNoLogs then
    return true
  end
  local config = rawget(_G, "MWConfig") local requested = type(config) == "table" and config.FakeHWID == true local B = _G.OWENBypassLifecycle local l496 = B and B.ErrorText(reason or F.Error or "none") or "lifecycle_unavailable" l496 = l496:gsub('[\r\n]', " "):sub(1, 180) local l497 = {
}
for _, key in ipairs({
  "GetDeviceId", "GetUniqueDeviceId"
}) do
  l497 [#l497 + 1] = key .. "=" .. tostring(F.Probes [key] or "not_probed")
end
local state = tostring(F.Route) .. "|" .. tostring(requested) .. "|" .. tostring(F.Active == true) .. "|" .. tostring(F.Used == true) .. "|" .. tostring(F.Key) .. "|" .. l496 .. "|" .. table.concat(l497, ",") if not l495 and F.LogLastState == state then
  return
end
F.LogLastState = state local l498 = "?";
pcall(function() l498 = os.date("%Y-%m-%d %H:%M:%S")
end) F.LogLines [#F.LogLines + 1] = l498 .. " " .. l494 .. " requested=" .. tostring(requested) .. " installed=" .. tostring(F.Active == true) .. " used=" .. tostring(F.Used == true) .. " route=" .. tostring(F.Route or "unresolved") .. " attempts=" .. tostring(F.Attempts) .. " " .. table.concat(l497, " ") .. " reason=" .. l496 while #F.LogLines > 96 do
  table.remove(F.LogLines, 1)
end
pcall(F.FlushLog)
end
function F.Generate() local t =(os.time and os.time() or 0) local c = math.floor(((os.clock and os.clock() or 0) % 1000) * 1000000) local state = __owb_band(((t * 1000) + c), 4294967295) if state == 0 then
    state = 0x9E3779B9
  end
  local function v72() local x = state x = __owb_band(__owb_bxor(x, __owb_lshift(x, 13)), 4294967295) x = __owb_bxor(x, __owb_rshift(x, 17)) x = __owb_band(__owb_bxor(x, __owb_lshift(x, 5)), 4294967295) state = x return x
  end
  local hex = "0123456789abcdef" local out = {
}
for i = 1, 32 do
  local r = v72() % 16 out [i] = hex:sub(r + 1, r + 1)
end
out [13] = "4" local y =(v72() % 4) + 8 out [17] = hex:sub(y + 1, y + 1) local s = table.concat(out) return s:sub(1, 8) .. "-" .. s:sub(9, 12) .. "-" .. s:sub(13, 16) .. "-" .. s:sub(17, 20) .. "-" .. s:sub(21, 32)
end
function F.Authorized() return _G.OWENLicenseValidated == true and _G.OWENLicenseAuthState == "authorized" and type(_G.OWENLicenseSession) == "string" and #_G.OWENLicenseSession > 0
end
function F.Stop() local config = rawget(_G, "MWConfig") if type(config) == "table" then
    config.FakeHWID = false
  end
  F.Active = false;
  F.NextAt = 0;
  F.Error = nil local T = rawget(_G, "OWENHWIDGetterTrace") if T and T.Refresh then
    return T.Refresh(true)
  end
  return true
end
function F.Refresh(l499) local config = rawget(_G, "MWConfig") if type(config) == "table" then
    config.FakeHWID = false
  end
  local l500 = false if l500 and not F.EnabledAt then
    F.EnabledAt = os.date("%Y-%m-%d %H:%M:%S");
    F.EnabledSource = "config_observed";
    F.CallsAtEnable =(_G.OWENHWIDGetterTrace and _G.OWENHWIDGetterTrace.Calls) or 0
  end
  if not F.Authorized() then
    return F.Stop()
  end
  F.Key = "GetPhoneDeviceID";
  F.Route = "Client.GetPhoneDeviceID" local T = rawget(_G, "OWENHWIDGetterTrace") if not T or not T.Refresh then
    F.Active = false;
    F.Error = "getter_wrapper_pending";
    return false, F.Error
  end
  local ok, reason = T.Refresh(l499 == true) F.Active = l500 and ok == true and T.Active == true F.Error = not ok and reason or nil return ok, reason
end
function F.SetEnabled(value) local config = rawget(_G, "MWConfig") if type(config) == "table" then
    config.FakeHWID = false
  end
  if true then
    return false, "disabled"
  end
  if type(config) ~= "table" then
    return false, "config_unavailable"
  end
  local enabled = value == true or value == 1 if enabled and not F.Authorized() then
    return false, "unauthorized"
  end
  config.FakeHWID = enabled if enabled then
    F.EnabledSource = "manual_toggle";
    F.EnabledAt = os.date("%Y-%m-%d %H:%M:%S");
    F.EnabledClock = os.clock();
    F.CallsAtEnable =(_G.OWENHWIDGetterTrace and _G.OWENHWIDGetterTrace.Calls) or 0
  end
  local ok, reason = F.Refresh(true) local U = rawget(_G, "OWENUIDGetterTrace");
  if U and U.Refresh then
    pcall(U.Refresh)
  end
  if not ok then
    config.FakeHWID = false;
    F.Active = false
  end
  return ok, reason
end
function F.GetOriginal(...) if type(F.Original) == "function" then
    return F.Original(...)
  end
  local l501 = rawget(_G, "Client");
  local loaded = type(l501) == "table" if not loaded or not l501 then
    return nil, "device_library_unavailable"
  end
  local B = _G.OWENBypassLifecycle if not B then
    return nil, "lifecycle_unavailable"
  end
  for _, row in ipairs(B.Hooks) do
    if row.Owner == l501 and (row.Key == F.Key or row.Key == "GetPhoneDeviceID") then
      return row.Original(...)
    end
  end
  for _, key in ipairs({
    "GetPhoneDeviceID"
  }) do
    local read, l502 = B.Read(l501, key) if read and type(l502) == "function" then
      return l502(...)
    end
  end
  return nil, "device_getter_unavailable"
end
local refresh = F.Refresh function F.Refresh(l503) local l504, ok, reason = pcall(refresh, l503) if not l504 then
    F.Active = false;
    F.Error = _G.OWENBypassLifecycle.ErrorText(ok);
    ok = false;
    reason = F.Error
  end
  pcall(F.Trace, ok and (F.Active and "hook_installed" or "disabled") or "pending", reason, l503 == true) return ok, reason
end
local l505 = F.Stop function F.Stop() local l506, ok, reason = pcall(l505) if not l506 then
    F.Active = false;
    F.Error = _G.OWENBypassLifecycle.ErrorText(ok);
    ok = false;
    reason = F.Error
  end
  F.Used = false pcall(F.Trace, ok and "hook_restored" or "restore_failed", reason, false) return ok, reason
end
local l507 = F.SetEnabled function F.SetEnabled(value) pcall(F.Trace,(value == true or value == 1) and "toggle_requested_on" or "toggle_requested_off", nil, true) local l508, ok, reason = pcall(l507, value) if not l508 then
    F.Active = false;
    F.Error = _G.OWENBypassLifecycle.ErrorText(ok);
    ok = false;
    reason = F.Error
  end
  pcall(F.Trace, "toggle_result", reason, true) if F.LogError and _G.MWNotify then
    pcall(_G.MWNotify, "KH\xc3\x94NG GHI \xc4\x90\xc6\xaf\xe1\xbb\xa2C LOG HWID: " .. F.LogError)
  end
  return ok, reason
end
pcall(F.Trace, "module_loaded", nil, true) _G.GetOriginalHWID = F.GetOriginal
end
do
  local l509 = rawget(_G, "OWENHWIDRuntimeProbe") if type(l509) == "table" and type(l509.Stop) == "function" then
    pcall(l509.Stop)
  end
  local P = {
    Build = "v186", Passes = 0, Rows = {
  }, Limit = 768, Order = {
}, Queue = {
}, ScanOwners = {
}, Scans = {
}, Paths = nil, Status = "waiting_for_paths"
}
_G.OWENHWIDRuntimeProbe = P local function v73(value) if type(value) ~= "string" then
    return "?"
  end
  return value:gsub('[\r\n\t]', " "):sub(1, 160)
end
local function read(l510, key) local ok, value = pcall(function() return l510 [key]
  end) return ok, value
end
local function v74(name) if type(name) ~= "string" or #name > 160 then
    return false
  end
  local n = name:lower() return n:find("hwid", 1, true) or n:find("deviceid", 1, true) or n:find("device_id", 1, true) or n:find("androidid", 1, true) or n:find("android_id", 1, true) or n:find("uniqueid", 1, true) or n:find("uniquedevice", 1, true) or n:find("hook", 1, true) or n:find("override", 1, true) or n:find("replacefunction", 1, true) or n:find("memory", 1, true) or n == "ffi"
end
local function v75(value) local kind = type(value) if kind == "function" then
    local l511 = rawget(_G, "debug") if type(l511) == "table" and type(l511.getinfo) == "function" then
      local ok, l512 = pcall(l511.getinfo, value, "Su") if ok and type(l512) == "table" then
        return "function kind=" .. v73(l512.what) .. " params=" .. tostring(l512.nparams or "?") .. " vararg=" .. tostring(l512.isvararg == true)
      end
    end
  end
  return kind
end
local function v76(label, l513) label = v73(label);
  l513 = v73(l513) if P.Rows [label] == nil then
    if #P.Order >= P.Limit then
      P.Truncated = true;
      return
    end
    P.Order [#P.Order + 1] = label
  end
  P.Rows [label] = l513
end
local fields = {
  "GetDeviceId", "GetDeviceID", "GetUniqueDeviceId", "GetUniqueDeviceID", "GetAndroidID", "GetAndroidId", "GetHWID", "hook", "Hook", "hookFunction", "HookFunction", "hookfunction", "override", "Override", "replaceFunction", "ReplaceFunction", "setFunction", "SetFunction", "setHook", "SetHook", "FindBase", "FindPattern", "NopCode", "Read", "Write"
}
local function v77(label, value) if value == nil then
    v76(label, "nil");
    return
  end
  v76(label, "owner_type=" .. type(value) .. " (not proof of writability)") local ok, mt = pcall(getmetatable, value) if ok then
    v76(label .. ".metatable", "type=" .. type(mt)) if type(mt) == "table" then
      v76(label .. ".__index", v75(rawget(mt, "__index"))) v76(label .. ".__newindex", v75(rawget(mt, "__newindex")))
    end
  end
  for _, key in ipairs(fields) do
    local l514, l515 = read(value, key) if l514 and l515 ~= nil then
      v76(label .. "." .. key, v75(l515))
    elseif key == "GetDeviceId" or key == "GetUniqueDeviceId" then
      v76(label .. "." .. key, l514 and "nil" or "read_failed")
    end
  end
  if type(value) == "table" and P.ScanOwners [label] ~= value then
    if #P.Queue >= 128 then
      P.QueueCapped = true;
      return
    end
    P.ScanOwners [label] = value local scan = {
      Label = label, Owner = value, Count = 0, Done = false
    }
    P.Scans [#P.Scans + 1] = scan;
    P.Queue [#P.Queue + 1] = scan
  end
end
function P.Write() return true
end
function P.Stop() local l516 = rawget(_G, "OWENRuntimeGuard") if type(l516) == "table" and type(l516.Stop) == "function" then
    pcall(l516.Stop, "HWIDCapabilityProbe")
  end
end
local function v78(l517, state, limit, l518) if state.Done or type(l517) ~= "table" then
    return
  end
  for i = 1, limit do
    local ok, key, value = pcall(next, l517, state.Key) if not ok then
      state.Key = nil;
      state.Restarts =(state.Restarts or 0) + 1 if state.Restarts > 2 then
        state.Done = true;
        state.Incomplete = true;
        return
      end
    elseif key == nil then
      state.Done = true;
      return
    else
      state.Key = key;
      state.Count =(state.Count or 0) + 1;
      l518(key, value)
    end
  end
end
local function v79(name, value) if type(name) ~= "string" then
    return false
  end
  local n = name:lower() if v74(name) or n:find("device", 1, true) or n:find("native", 1, true) or n:find("bridge", 1, true) or n == "slua" or n == "slua.loader" or n == "slua.serialize" or n == "ffi" then
    return true
  end
  if type(value) == "table" then
    for _, l519 in ipairs(fields) do
      if type(rawget(value, l519)) == "function" then
        return true
      end
    end
  end
  return false
end
function P.Sample(l520) P.Trigger = l520 or "scheduled";
  P.Passes = P.Passes + 1;
  P.Status = "sampling" local l524 = pcall(function() for _, name in ipairs({
      "Client", "slua", "Memory", "Game", "ffi", "debug"
    }) do
      v77("_G." .. name, rawget(_G, name))
    end
    P.Global = P.Global or {
  }
  v78(_G, P.Global, 512, function(name, value) if v74(name) and name ~= "GetOriginalHWID" and not name:find("OWEN", 1, true) and not name:find("MW", 1, true) then
      if type(value) == "function" then
        v76("_G." .. name, v75(value))
      elseif type(value) == "table" then
        v77("_G." .. name, value)
      end
    end
  end) for _, name in ipairs({
    "KismetSystemLibrary", "STExtraBlueprintFunctionLibrary"
  }) do
    local ok, value = pcall(import, name) if ok then
      v77("import." .. name, value)
    else
      v76("import." .. name, "lookup_failed")
    end
  end
  local l521 = rawget(_G, "package") local loaded = type(l521) == "table" and rawget(l521, "loaded") P.Modules = P.Modules or {
}
if type(loaded) == "table" and P.ModuleOwner ~= loaded then
  P.ModuleOwner = loaded;
  P.Modules = {
}
end
v78(loaded, P.Modules, 128, function(name, value) if v79(name, value) then
    v77("package.loaded." .. name, value)
  end
end) local l522 = 1024 for _, scan in ipairs(P.Scans) do
  if not scan.Done and l522 > 0 then
    local l523 = math.min(128, l522);
    l522 = l522 - l523 v78(scan.Owner, scan, l523, function(key, value) if v74(key) then
        v76(scan.Label .. "." .. key, v75(value))
      end
    end)
  end
end
P.GlobalDone = P.Global.Done and not P.Global.Incomplete P.ModuleDone = P.Modules.Done and not P.Modules.Incomplete P.TablesDone = not P.QueueCapped for _, scan in ipairs(P.Scans) do
  if not scan.Done or scan.Incomplete then
    P.TablesDone = false
  end
  v76(scan.Label .. ".scan", "raw_entries=" .. tostring(scan.Count or 0) .. " complete=" .. tostring(scan.Done == true and not scan.Incomplete))
end
P.GlobalCount = P.Global.Count;
P.ModuleCount = P.Modules.Count
end) local complete = P.GlobalDone and P.ModuleDone and P.TablesDone and not P.Truncated P.Status = not l524 and "partial_snapshot_read_error" or (complete and "snapshot_complete" or "scan_in_progress") if P.Passes >= 64 and not complete then
  P.Status = "snapshot_incomplete_budget_reached"
end
if P.Passes == 1 or l520 == "config_request" or P.Passes % 8 == 0 or complete or P.Passes >= 64 then
  return P.Write()
end
return true
end
function P.Start(l525, l526) if _G.OWENPublicNoLogs then
    return true
  end
  P.Paths = l525;
  P.Stop() P.Passes = 0;
  P.Global = {
};
P.Modules = {
};
P.Queue = {
};
P.Scans = {
};
P.ScanOwners = {
}
P.QueueCapped = false;
P.Truncated = false;
P.Rows = {
};
P.Order = {
}
local ok, reason = P.Sample(l526 or "startup") local l527 = rawget(_G, "OWENRuntimeGuard") if type(l527) == "table" and type(l527.Start) == "function" then
  l527.Start("HWIDCapabilityProbe", 0.25, function() local complete = P.GlobalDone and P.ModuleDone and P.TablesDone if P.Passes >= 64 or (P.Passes >= 8 and complete) then
      P.Stop();
      return
    end
    P.Sample("paged_retry") complete = P.GlobalDone and P.ModuleDone and P.TablesDone if P.Passes >= 64 or (P.Passes >= 8 and complete) then
      P.Stop()
    end
  end, 0.25)
end
return ok, reason
end
end
do
  local l528 = rawget(_G, "OWENHWIDGetterTrace") if type(l528) == "table" and type(l528.Stop) == "function" then
    pcall(l528.Stop)
  end
  local T = {
    Calls = 0, Lines = {
  }, NextAt = 0, Active = false, Status = "disabled"
}
_G.OWENHWIDGetterTrace = T local pack = table.pack or function(...) return {
    n = select("#", ...), ...
  }
end
local l529 = table.unpack or unpack local function v80(value) if type(value) ~= "string" then
    return "unknown"
  end
  return (value:gsub("[%c|=]", "_"):sub(1, 240))
end
local function v81(value) local n = #value local format = "other" if n == 0 then
    format = "empty"
  elseif value:match("^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$") then
    format = "uuid"
  elseif value:match("^%d+$") then
    format = "digits"
  elseif value:match("^%x+$") then
    format = "hex"
  elseif value:match("^[%w]+$") then
    format = "alphanumeric"
  elseif value:match("^[%w_-]+$") then
    format = "alphanumeric_dash_underscore"
  elseif value:match("^[%w+/]+=?=?$") then
    format = "base64_like"
  end
  return "bytes=" .. n .. ",format=" .. format
end
function T.Write() return true
end
function T.Event(l530, l531, l532) if _G.OWENPublicNoLogs then
    return true
  end
  if T.Recording then
    return
  end
  T.Recording = true local ok = pcall(function() local state = l530 .. "|" .. tostring(l531 or '') if not l532 and T.LastEvent == state then
      return
    end
    T.LastEvent = state local l533 = "?";
    pcall(function() l533 = os.date("%Y-%m-%d %H:%M:%S")
    end) T.Lines [#T.Lines + 1] = l533 .. " " .. state while #T.Lines > 64 do
      table.remove(T.Lines, 1)
    end
  end) T.Recording = false if not ok then
    T.LogError = "trace_writer_error"
  end
end
function T.Stop() T.Active = false;
  T.NextAt = 0 if T.Owner then
    local B = _G.OWENBypassLifecycle local ok, reason if B then
      ok, reason = B.RemoveHook(T.Owner, "GetPhoneDeviceID")
    end
    if not ok then
      T.Status = "restore_failed";
      T.Error = reason or "lifecycle_unavailable";
      T.Event("restore_failed", T.Error);
      return false, T.Error
    end
    T.Owner = nil
  end
  T.Status = "disabled";
  T.Error = nil;
  T.Event("disabled", nil) return true
end
function T.Refresh(l534) local config = rawget(_G, "MWConfig") if not v63() or type(config) ~= "table" or (config.HWIDGetterTrace ~= true and config.FakeHWID ~= true) then
    return T.Stop()
  end
  local B = _G.OWENBypassLifecycle if not B then
    T.Status = "lifecycle_unavailable";
    return false, T.Status
  end
  local l535 = B.Now() if not l534 and l535 < T.NextAt then
    return T.Active, T.Error
  end
  T.NextAt = l535 + 5 local l536 = rawget(_G, "Client") if type(l536) ~= "table" then
    T.Active = false;
    T.Status = "client_unavailable";
    T.Error = T.Status;
    T.Event("pending", T.Error);
    return false, T.Error
  end
  if T.Owner and T.Owner ~= l536 then
    local ok, reason = B.RemoveHook(T.Owner, "GetPhoneDeviceID") if not ok then
      T.Active = false;
      T.Status = "restore_failed";
      T.Error = reason;
      T.Event("restore_failed", reason);
      return false, reason
    end
    T.Owner = nil
  end
  local ok, reason = B.InstallOnce(l536, "GetPhoneDeviceID", function(original) return function(...) T.Calls = T.Calls + 1 local argc = select("#", ...) local l537 = pack(pcall(original, ...)) local l538 = l537 [1] local l539 = l538 and l537 [2] or nil local l540 = l538 and type(l537 [2]) == "string" and v81(l537 [2]) or "none" local l541 = rawget(_G, "OWENUIDGetterTrace") if l538 and l541 then
        l541.OriginalUUID = type(l539) == "string" and l539 or l541.OriginalUUID
      end
      local substituted = false local F = rawget(_G, "OWENFakeHWID") local config = rawget(_G, "MWConfig") if l538 and type(F) == "table" and type(config) == "table" and config.FakeHWID == true and F.Authorized() then
        if l537.n == 2 and type(l537 [2]) == "string" and v81(l537 [2]):find("format=uuid", 1, true) then
          if type(F.Value) ~= "string" or #F.Value ~= 36 or F.Value == l537 [2] then
            repeat
              F.Value = F.Generate()
            until F.Value ~= l537 [2] F.Generation =(F.Generation or 0) + 1
          end
          l537 [2] = F.Value;
          substituted = true;
          F.Used = true;
          F.Active = true;
          F.Error = nil
        else
          F.Error = "unexpected_getter_result";
          F.Used = false
        end
      end
      if l541 and l541.ObserveExternal then
        pcall(l541.ObserveExternal, "_G.Client.GetPhoneDeviceID", l538, substituted, l537)
      end
      local D = rawget(_G, "OWENHWIDEvidence") if D and D.ObserveGetter then
        pcall(D.ObserveGetter, l538, substituted, l540, l537, l539)
      end
      local l542 = false if not l538 then
        local l543 = os.clock();
        l542 = l543 >=(T.NextErrorAt or 0) if l542 then
          T.NextErrorAt = l543 + 5
        end
      end
      if not T.Recording and (T.Calls <= 8 or l542) then
        local types = {
      };
      for i = 2, math.min(l537.n, 9) do
        types [#types + 1] = type(l537 [i])
      end
      local caller, l544, name, line, l545 = "unknown", "unknown", "unknown", - 1, - 1 local l546 = "unavailable" if debug and type(debug.getinfo) == "function" then
        local l547, l548 = pcall(debug.getinfo, 3, "Sln") if l547 and type(l548) == "table" then
          l546 = "available";
          caller = v80(l548.what) if type(l548.source) == "string" and l548.source:sub(1, 1) == "@" then
            l544 = v80(l548.source:sub(2))
          elseif caller == "C" then
            l544 = "native"
          else
            l544 = "inline_or_named_chunk"
          end
          name = v80(l548.name) line = tonumber(l548.currentline) or - 1;
          l545 = tonumber(l548.linedefined) or - 1
        elseif l547 then
          l546 = "frame_unavailable"
        else
          l546 = "getinfo_failed"
        end
      end
      local phase = D and D.Phase() or "unknown" if l544:find("/login/", 1, true) then
        phase = "login"
      end
      local l549 = {
    }
    if l538 then
      for i = 2, math.min(l537.n, 9) do
        if type(l537 [i]) == "string" then
          l549 [#l549 + 1] = "r" ..(i - 1) .. ":" .. v81(l537 [i])
        end
      end
    end
    T.Status = l538 and (substituted and "session_uuid_returned" or "original_getter_called") or "original_getter_error" T.Event("observed_call", "count=" .. T.Calls .. " argc=" .. argc .. " return_count=" ..(l538 and (l537.n - 1) or 0) .. " types=" ..(l538 and table.concat(types, ",") or "none") .. " caller_kind=" .. caller .. " caller_file=" .. l544 .. " caller_function=" .. name .. " caller_line=" .. line .. " caller_defined_line=" .. l545 .. " caller_debug=" .. l546 .. " string_shapes=" ..(#l549 > 0 and table.concat(l549, ";") or "none") .. " original_shape=" .. l540 .. " substituted=" .. tostring(substituted) .. " phase=" .. phase .. " session_generation=" .. tostring(F and F.Generation or 0) .. " uid_check=" .. tostring(D and D.UIDStatus or "not_observed") .. " original_matches_uid=" .. tostring(D and D.OriginalMatchesUID) .. " returned_matches_uid=" .. tostring(D and D.ReturnedMatchesUID) .. " ok=" .. tostring(l538), l538)
  end
  if not l538 then
    error(l537 [2], 0)
  end
  return l529(l537, 2, l537.n)
end
end) if not ok then
  T.Active = false;
  T.Status = "install_failed";
  T.Error = reason;
  T.Event("install_failed", reason, l534);
  return false, reason
end
T.Owner = l536;
T.Active = true;
T.Error = nil if T.Calls == 0 then
  T.Status = "installed_waiting_for_call"
end
T.Event("installed", nil, l534) if T.LastWrittenCalls ~= T.Calls then
  pcall(T.Write)
end
return true
end
function T.SetEnabled(value) local config = rawget(_G, "MWConfig") if type(config) ~= "table" then
    return false, "config_unavailable"
  end
  config.HWIDGetterTrace =(value == true or value == 1) local ok, reason = T.Refresh(true) if not ok then
    config.HWIDGetterTrace = false
  end
  return ok, reason
end
end
do
  local l550 = rawget(_G, "OWENHWIDEvidence") if l550 and l550.Stop then
    pcall(l550.Stop)
  end
  local D = {
    Before = 0, After = 0, Substituted = 0, Native = {
  }, Downstream = {
}, Owned = {
}
}
_G.OWENHWIDEvidence = D local pack = table.pack or function(...) return {
    n = select("#", ...), ...
  }
end
local l551 = table.unpack or unpack local function v82() return os.date("%Y-%m-%d %H:%M:%S")
end
local function v83(reason) return type(reason) == "string" and (reason:match("^([%w_]+)") or "error") or "unknown"
end
function D.Phase() local G = rawget(_G, "GameStatus") if type(G) == "table" then
    if type(G.IsInFightingNotMainCity) == "function" then
      local ok, v = pcall(G.IsInFightingNotMainCity);
      if ok and v then
        return "match"
      end
    end
    if type(G.IsInLobbyOrMainCity) == "function" then
      local ok, v = pcall(G.IsInLobbyOrMainCity);
      if ok and v then
        return "lobby"
      end
    end
  end
  return "unknown"
end
local function v84(value) if type(value) == "number" then
    if value ~= value or value <= 0 or value > 9007199254740991 or value % 1 ~= 0 then
      return nil
    end
    return string.format("%.0f", value)
  end
  if type(value) ~= "string" or #value == 0 or #value > 64 or not value:match("^%d+$") then
    return nil
  end
  local l552 = value:gsub("^0+", '') if l552 == '' then
    return nil
  end
  return l552
end
function D.CompareUID(original, returned, l553) D.UIDSource = "DataMgr.roleData.uid";
  D.OriginalMatchesUID = nil;
  D.ReturnedMatchesUID = nil;
  D.UIDBytes = nil;
  D.UIDType = nil if not l553 then
    D.UIDStatus = "getter_error";
    return
  end
  local manager = rawget(_G, "DataMgr") local B = rawget(_G, "OWENBypassLifecycle") if not manager or not B then
    D.UIDStatus = "uid_source_unavailable";
    return
  end
  local ok, role = B.Read(manager, "roleData") if not ok or not role then
    D.UIDStatus = "role_data_unavailable";
    return
  end
  local read, uid = B.Read(role, "uid") local l554 = read and v84(uid) or nil if not l554 then
    D.UIDStatus = "uid_unavailable_or_not_decimal";
    return
  end
  D.UIDBytes = #l554;
  D.UIDType = type(uid) if type(original) ~= "string" and type(original) ~= "number" then
    D.UIDStatus = "getter_result_not_comparable";
    return
  end
  local l555 = v84(original) local l556 = v84(returned) if type(original) == "number" and not l555 then
    D.UIDStatus = "getter_number_not_exactly_comparable";
    return
  end
  D.OriginalMatchesUID = l555 ~= nil and l555 == l554 D.ReturnedMatchesUID = l556 ~= nil and l556 == l554 D.UIDStatus = D.OriginalMatchesUID and "matches_current_account_uid" or "differs_from_current_account_uid" D.UIDComparedCalls =(D.UIDComparedCalls or 0) + 1 if D.OriginalMatchesUID then
    D.UIDMatchedCalls =(D.UIDMatchedCalls or 0) + 1
  end
end
function D.ObserveGetter(l557, substituted, l558, l559, l560) local config = rawget(_G, "MWConfig");
  local F = rawget(_G, "OWENFakeHWID") if config and config.FakeHWID == true then
    D.After = D.After + 1
  else
    D.Before = D.Before + 1
  end
  D.CompareUID(l560, l557 and l559 [2] or nil, l557) D.FirstObservedAt = D.FirstObservedAt or v82() D.OriginalShape = l558;
  D.LastOK = l557;
  D.ReturnCount = l557 and l559.n - 1 or 0 D.ReturnedBytes = l557 and type(l559 [2]) == "string" and #l559 [2] or - 1 if substituted and F then
    D.Substituted = D.Substituted + 1 D.SameAsPrevious = D.PreviousGeneration == nil and "first" or tostring(D.PreviousGeneration == F.Generation) D.PreviousGeneration = F.Generation;
    D.EqualsOriginal = false
  else
    D.EqualsOriginal = l557 and true or nil
  end
end
function D.MatchReturns(l561) local F = rawget(_G, "OWENFakeHWID");
  local value = F and F.Value if type(value) ~= "string" then
    return false, false, 0
  end
  local l562 = {
};
local l563 = 128;
local l564 = 0;
local l565 = false;
local l566 = false local function scan(v, l567) if l563 <= 0 then
    l566 = true;
    return
  end
  l563 = l563 - 1 if type(v) == "string" then
    l564 = l564 + 1;
    if v == value then
      l565 = true
    end
  elseif type(v) == "table" and not l562 [v] then
    if l567 >= 3 then
      l566 = true;
      return
    end
    l562 [v] = true for _, l568 in next, v do
      scan(l568, l567 + 1);
      if l563 <= 0 then
        l566 = true;
        break
      end
    end
  end
end
for i = 2, l561.n do
  scan(l561 [i], 0)
end
return l565, l566, l564
end
local l569 = {
  {
    "client.logic.data.data_device_os", "getDeviceOSInfo"
  }, {
    "client.slua.logic.login.logic_login_verify", "CalcDevListCurDev"
  },
}
function D.NativeProbe() if D.Native.Attempted then
    return
  end
  D.Native.Attempted = true;
  local N = D.Native local ok, l570 = pcall(import, "KismetSystemLibrary");
  N.OwnerType = ok and type(l570) or "unavailable" local B = rawget(_G, "OWENBypassLifecycle") if not ok or not l570 or not B then
    N.Status = "unavailable";
    return
  end
  local read, l571 = B.Read(l570, "GetDeviceId");
  N.GetterKind = read and type(l571) or "read_failed" if not read or type(l571) ~= "function" then
    N.Status = "getter_unavailable";
    return
  end
  for _, row in ipairs(B.Hooks) do
    if row.Owner == l570 and row.Key == "GetDeviceId" then
      N.Status = "existing_managed_hook_skipped";
      return
    end
  end
  N.WriteAttempted = true local l572 local installed, reason = B.InstallOnce(l570, "GetDeviceId", function(original) l572 = function(...) return original(...)
    end;
    return l572
  end) N.WriteOK = installed == true;
  N.Status = installed and "pass_through_test" or v83(reason) if not installed then
    local l573, current = B.Read(l570, "GetDeviceId") if l573 and current == l572 then
      local l574 = pcall(function() l570.GetDeviceId = l571
      end) local l575, v = B.Read(l570, "GetDeviceId");
      N.RestoreOK = l574 and l575 and v == l571
    else
      N.RestoreOK = l573 and current == l571
    end
    return
  end
  local l576, current = B.Read(l570, "GetDeviceId") local row = B.Hooks [#B.Hooks];
  N.ReadbackMatches = l576 and row and current == row.Wrapper local restored, l577 = B.RemoveHook(l570, "GetDeviceId");
  N.RestoreOK = restored == true if not restored then
    N.Status = "restore_failed_" .. v83(l577)
  end
end
function D.Refresh() do
    return
  end
  if _G.OWENPublicNoLogs then
    return true
  end
  local config = rawget(_G, "MWConfig");
  local B = rawget(_G, "OWENBypassLifecycle") if not v63() or not config or (not config.HWIDGetterTrace and not config.FakeHWID) then
    return D.Stop()
  end
  if not B then
    return
  end
  if config.FakeHWID then
    D.NativeProbe()
  end
  for _, l578 in ipairs(l569) do
    local path, key = l578 [1], l578 [2];
    local label = path .. "." .. key local l579 = package.loaded [path] local l580 = D.Owned [label] if l580 and l580 ~= l579 then
      local ok = B.RemoveHook(l580, key);
      if ok then
        D.Owned [label] = nil
      else
        l579 = nil;
        D.Downstream [label] = "restore_failed"
      end
    end
    local read, l581 = B.Read(l579, key) if type(l579) == "table" and read and type(l581) == "function" then
      local ok, reason = B.InstallOnce(l579, key, function(original) return function(...) local l582 = pack(pcall(original, ...)) local row = {
            Calls =((D.Downstream [label] and type(D.Downstream [label]) == "table") and D.Downstream [label].Calls or 0) + 1, OK = l582 [1], Phase = D.Phase(), At = v82()
          }
          if l582 [1] then
            row.Matches, row.Capped, row.Strings = D.MatchReturns(l582)
          end
          D.Downstream [label] = row if not l582 [1] then
            error(l582 [2], 0)
          end
          return l551(l582, 2, l582.n)
        end
      end) if ok then
        D.Owned [label] = l579
      elseif type(D.Downstream [label]) ~= "table" then
        D.Downstream [label] = v83(reason)
      end
    elseif not D.Downstream [label] then
      D.Downstream [label] = "not_loaded_or_not_exposed"
    end
  end
  local T = rawget(_G, "OWENHWIDGetterTrace");
  if T and T.Write then
    pcall(T.Write)
  end
end
function D.Stop() local B = rawget(_G, "OWENBypassLifecycle") if B then
    for label, l583 in pairs(D.Owned) do
      local key = label:match("([^.]+)$");
      if B.RemoveHook(l583, key) then
        D.Owned [label] = nil
      end
    end
  end
end
function D.Headers() local F = rawget(_G, "OWENFakeHWID");
  local T = rawget(_G, "OWENHWIDGetterTrace");
  local B = rawget(_G, "OWENBypassLifecycle") local l584 = "not_managed";
  local present = false if B and T and T.Owner then
    for _, row in ipairs(B.Hooks) do
      if row.Owner == T.Owner and row.Key == "GetPhoneDeviceID" then
        local ok, current = B.Read(row.Owner, row.Key);
        present = ok and current == row.Wrapper l584 = not ok and "unavailable" or present and "managed" or "changed"
      end
    end
  end
  local rows = {
    "EvidenceSchema=v190", "hook_present=" .. tostring(present), "ownership_status=" .. l584, "enabled_at=" .. tostring(F and F.EnabledAt or "not_enabled"), "enabled_at_source=" .. tostring(F and F.EnabledSource or "unobserved"), "first_observed_call_at=" .. tostring(D.FirstObservedAt or "none"), "calls_before_enable=" .. D.Before, "calls_after_enable=" .. D.After, "substituted_calls=" .. D.Substituted, "calls_at_latest_enable=" .. tostring(F and F.CallsAtEnable or 0), "session_generation=" .. tostring(F and F.Generation or 0), "same_as_previous=" .. tostring(D.SameAsPrevious or "unobserved"), "equals_original=" .. tostring(D.EqualsOriginal), "last_original_shape=" .. tostring(D.OriginalShape or "unobserved"), "last_returned_bytes=" .. tostring(D.ReturnedBytes or - 1), "last_return_count=" .. tostring(D.ReturnCount or 0), "uid_source=" .. tostring(D.UIDSource or "not_observed"), "uid_check_status=" .. tostring(D.UIDStatus or "not_observed"), "uid_type=" .. tostring(D.UIDType or "unknown"), "uid_decimal_bytes=" .. tostring(D.UIDBytes or - 1), "original_matches_account_uid=" .. tostring(D.OriginalMatchesUID), "returned_matches_account_uid=" .. tostring(D.ReturnedMatchesUID), "uid_compared_calls=" .. tostring(D.UIDComparedCalls or 0), "uid_matched_calls=" .. tostring(D.UIDMatchedCalls or 0), "uid_check_scope=current_account_uid_equality_only", "login_result=not_observed", "cache_before_install=unknown", "native_call_route=not_observed",
  }
  local native = rawget(_G, "OWENNativeDeviceGetter") rows [#rows + 1] = "native_getter_status=" .. tostring(native and native.Status or "pending") rows [#rows + 1] = "native_getter_calls=" .. tostring(native and native.Calls or 0) rows [#rows + 1] = "native_getter_substituted_calls=" .. tostring(native and native.SubstitutedCalls or 0) for _, key in ipairs({
    "OwnerType", "GetterKind", "Attempted", "WriteAttempted", "WriteOK", "ReadbackMatches", "RestoreOK", "Status"
  }) do
    local value = D.Native [key];
    if value == nil then
      value = "not_observed"
    end;
    rows [#rows + 1] = "native_probe_" .. key .. "=" .. tostring(value)
  end
  for _, l585 in ipairs(l569) do
    local label = l585 [1] .. "." .. l585 [2];
    local row = D.Downstream [label] if type(row) == "table" then
      rows [#rows + 1] = "downstream=" .. label .. " calls=" .. row.Calls .. " ok=" .. tostring(row.OK) .. " matches_session_id=" .. tostring(row.Matches) .. " scan_capped=" .. tostring(row.Capped) .. " strings_scanned=" .. tostring(row.Strings) .. " phase=" .. row.Phase
    else
      rows [#rows + 1] = "downstream=" .. label .. " status=" .. tostring(row or "not_observed")
    end
  end
  return rows
end
end
do
  local l586 = rawget(_G, "OWENUIDGetterTrace");
  if l586 and l586.Stop then
    pcall(l586.Stop)
  end
  local U = {
    Rows = {
  }, Owned = {
}, Events = {
}, Calls = 0, Passes = 0, Status = "pending_paths", PhaseCalls = {
}, Cycle = 0
}
_G.OWENUIDGetterTrace = U local pack = table.pack or function(...) return {
    n = select("#", ...), ...
  }
end
local l587 = table.unpack or unpack local keys = {
  "GetUID", "GetUid", "getUID", "getUid", "GetUserID", "GetUserId", "getUserID", "getUserId", "GetPlayerUID", "GetPlayerUid", "GetSelfUID", "GetSelfUid", "GetRoleID", "GetRoleId", "GetOpenID", "GetOpenId", "GetMyUid", "GetMyUIDString", "GetUIDString", "GetPlayerUIDByName", "GetOriginalUIDByName", "GetUUID", "GetUuid", "GetDeviceId", "GetDeviceID", "GetUniqueDeviceId", "GetUniqueDeviceID", "GetPhoneDeviceID"
}
local l588 = {
};
for _, key in ipairs(keys) do
  l588 [key] = true
end
local function candidate(key) if type(key) ~= "string" or #key > 120 then
    return false
  end
  if l588 [key] then
    return true
  end
  local name = key:lower():gsub("_", '') if name:find("guide", 1, true) or name:find("uidata", 1, true) then
    return false
  end
  if not (name:match("^get") or name:match("^fetch") or name:match("^read")) then
    return false
  end
  return name:find("uid", 1, true) or name:find("uuid", 1, true) or name:find("deviceid", 1, true) or name:find("phoneid", 1, true) or name:find("openid", 1, true) or name:find("userid", 1, true) or name:find("roleid", 1, true)
end
function U.Phase() local D = rawget(_G, "OWENHWIDEvidence");
  return D and D.Phase() or "unknown"
end
function U.Shapes(l589) local shapes = {
}
for i = 2, math.min(l589.n, 9) do
  if type(l589 [i]) == "string" then
    local v = l589 [i];
    local l590 = v:match("^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$") and "uuid" or v:match("^%d+$") and "digits" or "other" shapes [#shapes + 1] = "r" ..(i - 1) .. ":bytes=" .. #v .. ",format=" .. l590
  elseif type(l589 [i]) == "number" then
    shapes [#shapes + 1] = "r" ..(i - 1) .. ":number"
  end
end
return table.concat(shapes, ";")
end
function U.DeviceMatch(l591) local F = rawget(_G, "OWENFakeHWID");
  local original = U.OriginalUUID;
  local fake = F and F.Value if type(original) ~= "string" and type(fake) ~= "string" then
    return nil, nil
  end
  local l592, l593 = false, false for i = 2, math.min(l591.n, 9) do
    if type(l591 [i]) == "string" then
      if l591 [i] == original then
        l592 = true
      end;
      if l591 [i] == fake then
        l593 = true
      end
    end
  end
  if type(original) ~= "string" then
    l592 = nil
  end
  if type(fake) ~= "string" then
    l593 = nil
  end
  return l592, l593
end
function U.CountPhase(row, phase) row.Phases = row.Phases or {
};
row.Phases [phase] =(row.Phases [phase] or 0) + 1 U.PhaseCalls [phase] =(U.PhaseCalls [phase] or 0) + 1
end
function U.ObserveExternal(label, l594, substituted, l595) local row = U.Rows [label] if not row then
    row = {
      Type = "function", Kind = "Lua", Status = "external_phone_wrapper", Calls = 0
    };
    U.Rows [label] = row
  end
  row.Calls = row.Calls + 1;
  U.Calls = U.Calls + 1;
  row.Substituted = substituted if substituted then
    row.SubstitutedCalls =(row.SubstitutedCalls or 0) + 1
  end
  U.CountPhase(row, U.Phase());
  row.RealDeviceMatch, row.FakeDeviceMatch = U.DeviceMatch(l595) row.Shapes = l594 and U.Shapes(l595) or "error"
end
local function v85(v) return type(v) == "string" and v:gsub("[%c|=]", "_"):sub(1, 220) or "unknown"
end
local function v86(v) return type(v) == "string" and (v:match("^[%w_]+") or "error") or "unknown"
end
function U.Write() return true
end
function U.Stop() local B = _G.OWENBypassLifecycle;
  if not B then
    return
  end
  for label, h in pairs(U.Owned) do
    if B.RemoveHook(h.Owner, h.Key) then
      U.Owned [label] = nil
    end
  end
  U.Status = "disabled" if _G.OWENPublicNoLogs then
    U.Queue = nil;
    U.RawKey = nil;
    U.CacheObjects = {
  };
  U.CacheEvidence = {
};
U.Events = {
}
end
end
local function v87(l596) local B = _G.OWENBypassLifecycle;
  local ok, role = B.Read(rawget(_G, "DataMgr"), "roleData") local l597, uid = B.Read(ok and role or nil, "uid") if not l597 or (type(uid) ~= "string" and type(uid) ~= "number") or tostring(uid) == '' or tostring(uid) == "0" then
    return nil, 0, false
  end
  local target = tostring(uid);
  local l598 = false;
  local l599 = {
};
local l600 = 96;
local n = 0;
local l601 = false local function scan(v, l602) if l600 <= 0 then
    l601 = true;
    return
  end;
  l600 = l600 - 1 if type(v) == "string" or type(v) == "number" then
    n = n + 1;
    if tostring(v) == target then
      l598 = true
    end
  elseif type(v) == "table" and not l599 [v] then
    if l602 >= 2 then
      l601 = true;
      return
    end;
    l599 [v] = true for _, value in next, v do
      scan(value, l602 + 1);
      if l600 <= 0 then
        l601 = true;
        break
      end
    end
  end
end
for i = 2, l596.n do
  scan(l596 [i], 0)
end
if n == 0 then
  return nil, n, l601
end
return l598, n, l601
end
function U.Substitute(l603, key, l604) local config = rawget(_G, "MWConfig");
  local F = rawget(_G, "OWENFakeHWID") if l603 ~= rawget(_G, "Game") or key ~= "GetPlayerUID" or not l604 [1] or l604.n ~= 2 then
    return false
  end
  if not config or config.FakeUID ~= true or not F or not F.Authorized() then
    return false
  end
  local B = _G.OWENBypassLifecycle local ok, role = B.Read(rawget(_G, "DataMgr"), "roleData");
  local read, uid = B.Read(ok and role or nil, "uid") local original = l604 [2] if not read or (type(uid) ~= "string" and type(uid) ~= "number") then
    return false
  end
  if type(original) ~= "string" and type(original) ~= "number" then
    return false
  end
  local text = tostring(original) if text ~= tostring(uid) or not text:match("^%d+$") or text == "0" or #text > 64 then
    return false
  end
  if type(original) == "number" and (original % 1 ~= 0 or original <= 0 or original > 9007199254740991 or #text > 15) then
    return false
  end
  if type(F.UIDString) ~= "string" or #F.UIDString ~= #text or F.UIDString == text then
    local value repeat
      local l605 = {
        tostring(math.random(1, 9))
      }
      for i = 2, #text do
        l605 [i] = tostring(math.random(0, 9))
      end
      value = table.concat(l605)
    until value ~= text F.UIDString = value;
    F.UIDGeneration =(F.UIDGeneration or 0) + 1
  end
  l604 [2] = type(original) == "number" and tonumber(F.UIDString) or F.UIDString return true
end
U.CacheEvidence = {
}
local function v88(l606, key) local B = _G.OWENBypassLifecycle;
  if not B then
    return nil
  end
  local ok, value = B.Read(l606, key);
  if ok then
    return value
  end
end
local function v89(a, b) if (type(a) ~= "string" and type(a) ~= "number") or (type(b) ~= "string" and type(b) ~= "number") then
    return nil
  end
  return tostring(a) == tostring(b)
end
local function v90(value) local l607 = v88(v88(rawget(_G, "DataMgr"), "roleData"), "uid") local F = rawget(_G, "OWENFakeHWID") return "type=" .. type(value) .. ",matches_account_uid=" .. tostring(v89(value, l607)) .. ",matches_fake_uid=" .. tostring(v89(value, F and F.UIDString))
end
local function v91(value) local F = rawget(_G, "OWENFakeHWID");
  local l608 = type(value) == "string" and (#value == 36 and value:match("^%x+%-%x+%-%x+%-%x+%-%x+$") and "uuid" or "other") or "not_string" return "type=" .. type(value) .. ",bytes=" .. tostring(type(value) == "string" and #value or - 1) .. ",format=" .. l608 .. ",matches_original_device_uuid=" .. tostring(v89(value, U.OriginalUUID)) .. ",matches_fake_device_uuid=" .. tostring(v89(value, F and F.Value))
end
function U.CacheSnapshot() local loaded = package.loaded ["client.logic.data.data_device_os"] local l609 = v88(loaded, "InfoList") U.CacheEvidence.DeviceOSInfo = "DeviceId:" .. v91(v88(l609, "DeviceId")) .. ";IDFV:" .. v91(v88(l609, "IDFV")) local l610, l611 = pcall(import, "STExtraGameInstance") local get = l610 and v88(l611, "GetInstance") or nil if type(get) == "function" then
    local ok, instance = pcall(get) if ok and instance then
      U.CacheEvidence.HisarData = v91(v88(v88(instance, "HisarData"), "DeviceId"))
    else
      U.CacheEvidence.HisarData = "instance_unavailable"
    end
  else
    U.CacheEvidence.HisarData = "game_instance_api_unavailable"
  end
end
U.CacheObjects = setmetatable({
}, {
  __mode = "v"
});
U.CacheSlots = {
};
U.CacheReceiverCount = 0 function U.ValidCacheReceiver(l612) if type(l612) == "userdata" and slua and type(slua.isValid) == "function" then
    local ok, valid = pcall(slua.isValid, l612);
    return ok and valid == true
  end
  return type(l612) == "table" or type(l612) == "userdata"
end
function U.CaptureCacheCaller() if not debug or type(debug.getinfo) ~= "function" or type(debug.getlocal) ~= "function" then
    U.CacheEvidence.CallerCapture = "debug_api_unavailable";
    return
  end
  for level = 2, 9 do
    local ok, l613 = pcall(debug.getinfo, level, "Sln") if ok and type(l613) == "table" then
      local source = type(l613.source) == "string" and l613.source or '' local l614 = source:find("KillCounter/MainKillCounter", 1, true) or source:find("KillCounter/KillCounterUISubsystem", 1, true) if l614 or l613.name == "CacheUID" or l613.name == "OnRefreshUI" or l613.name == "OnKillCounterRefresh" then
        local l615, l616 for l617 = 1, 32 do
          local l618, name, value = pcall(debug.getlocal, level, l617) if not l618 or not name then
            break
          end
          if name == "self" and (type(value) == "table" or type(value) == "userdata") then
            l615 = value
          end
          if name == "UID" or name == "uid" or name == "nUID" then
            l616 = value
          end
        end
        if l615 then
          local label = source:sub(1, 1) == "@" and source:sub(2):gsub("[%c|=]", "_"):sub(1, 220) or "KillCounter_named_frame" local name = l613.name or "unknown";
          local slot = label if not U.CacheSlots [slot] then
            if U.CacheReceiverCount >= 8 then
              U.CacheEvidence.CallerCapture = "receiver_limit";
              return
            end
            U.CacheReceiverCount = U.CacheReceiverCount + 1;
            U.CacheSlots [slot] = true
          end
          U.CacheObjects [slot] = l615 local l619 = v88(l615, "CachedUID") U.CacheEvidence [slot .. ".caller"] = "function=" .. name .. ";line=" .. tostring(l613.currentline or - 1) .. ";receiver_type=" .. type(l615) .. ";cached_uid_at_call:" .. v90(l619) .. ";event_matches_cache=" .. tostring(v89(l616, l619)) .. ";phase=" .. U.Phase() return
        end
      end
    end
  end
  U.CacheEvidence.CallerCapture = "no_known_receiver_in_observed_stack"
end
function U.SnapshotCacheObjects() local l620 = 0 for label, l621 in pairs(U.CacheObjects) do
    local value = U.ValidCacheReceiver(l621) and v88(l621, "CachedUID") or nil;
    l620 = l620 + 1 U.CacheEvidence [label .. ".deferred_snapshot"] = "cached_uid:" .. v90(value) .. ";phase=" .. U.Phase() .. ";read_only=true"
  end
  U.CacheEvidence.LiveKillCounterReceivers = tostring(l620)
end
function U.InstallKillCounterEventObserver() local B = _G.OWENBypassLifecycle;
  local l622 = rawget(_G, "EventSystem") if type(l622) ~= "table" or not B then
    U.CacheEvidence.KillCounterEventHook = "event_system_unavailable";
    return
  end
  local l623 = rawget(_G, "EVENTTYPE_KILL_COUNTER");
  local l624 = rawget(_G, "EVENTID_KILL_COUNTER_NUM_REFRESH") if l623 == nil or l624 == nil then
    U.CacheEvidence.KillCounterEventHook = "event_constants_pending";
    return
  end
  local label = "_G.EventSystem.postEvent" if not U.Owned [label] then
    for _, h in ipairs(B.Hooks) do
      if h.Owner == l622 and h.Key == "postEvent" then
        U.CacheEvidence.KillCounterEventHook = "existing_managed_wrapper_skipped";
        return
      end
    end
  end
  local ok, reason = B.InstallOnce(l622, "postEvent", function(original) return function(...) local l625 = pack(...);
      local l626 = l625 [1] == l622 and 1 or 0 if l625 [l626 + 1] == l623 and l625 [l626 + 2] == l624 then
        pcall(function() local uid = l625 [l626 + 3];
          U.KillCounterEvents =(U.KillCounterEvents or 0) + 1 U.CacheEvidence.KillCounterEvent = "count=" .. U.KillCounterEvents .. ";event_uid:" .. v90(uid) .. ";phase=" .. U.Phase() for name, l627 in pairs(U.CacheObjects) do
            local l628 = U.ValidCacheReceiver(l627) and v88(l627, "CachedUID") or nil U.CacheEvidence [name .. ".event_comparison"] = "event_matches_cache=" .. tostring(v89(uid, l628)) .. ";cached_uid:" .. v90(l628) .. ";phase=" .. U.Phase()
          end
        end)
      end
      return original(...)
    end
  end) U.CacheEvidence.KillCounterEventHook = ok and "managed_pass_through" or v86(reason) if ok then
    U.Owned [label] = {
      Owner = l622, Key = "postEvent"
    }
  end
end
function U.ActorEvidence(l629) local l630 = l629 [2] local uid = v88(l630, "PlayerUID") local state = v88(l630, "PlayerState") local l631 = v88(state, "PlayerUID") local l632 = v88(l630, "GetUIDString");
  local l633 = l630 if type(l632) ~= "function" then
    l632 = v88(state, "GetUIDString");
    l633 = state
  end
  return "actor_PlayerUID:" .. v90(uid) .. ";state_PlayerUID:" .. v90(l631) .. ";GetUIDString_type=" .. type(l632) .. ";owner_type=" .. type(l633) .. ";native_getter_invoked=false"
end
function U.ObserveCache(label, key, l634, l635) if label:find("MainKillCounter", 1, true) then
    local after = v88(l634 [1], "CachedUID");
    local l636 = l634 [4] U.CacheEvidence [label .. "." .. key] = "cached_uid:" .. v90(after) .. ";cache_changed=" .. tostring((l635 == nil and after ~= nil) or (l635 ~= nil and after == nil) or v89(l635, after) == false) .. ";event_uid:" .. v90(l636) .. ";event_matches_cache=" .. tostring(v89(l636, after)) .. ";phase=" .. U.Phase()
  elseif label:find("KillCounterUISubsystem", 1, true) and key == "OnKillCounterRefresh" then
    U.CacheEvidence [label .. "." .. key] = "event_uid:" .. v90(l634 [4]) .. ";phase=" .. U.Phase()
  end
end
local function v92(l637, label, key) local B = _G.OWENBypassLifecycle;
  local read, l638 = B.Read(l637, key) if not read or type(l638) ~= "function" then
    return
  end
  local name = label .. "." .. key local row = U.Rows [name];
  if not row then
    U.RowCount = U.RowCount or 0;
    if U.RowCount >= 256 then
      U.Capped = true;
      U.RowsCapped = true;
      return
    end
    U.RowCount = U.RowCount + 1;
    row = {
      Type = "function", Kind = "unknown", Status = "pending", Calls = 0
    };
    U.Rows [name] = row
  end
  if l637 == rawget(_G, "Client") and key == "GetPhoneDeviceID" then
    row.Status = "external_phone_wrapper";
    return
  end
  if debug and debug.getinfo then
    local ok, l639 = pcall(debug.getinfo, l638, "S");
    if ok and l639 then
      row.Kind = v85(l639.what)
    end
  end
  if type(l637) ~= "table" then
    row.Status = "non_table_read_only";
    return
  end
  local l640 = U.Owned [name] if l640 and l640.Owner ~= l637 then
    if B.RemoveHook(l640.Owner, l640.Key) then
      U.Owned [name] = nil
    else
      row.Status = "restore_failed";
      return
    end
  end
  for _, h in ipairs(B.Hooks) do
    if h.Owner == l637 and h.Key == key and not U.Owned [name] then
      row.Status = "existing_managed_wrapper";
      return
    end
  end
  local ok, reason = B.InstallOnce(l637, key, function(original) return function(...) if _G.OWENPublicNoLogs then
        local cfg = _G.MWConfig if not cfg or cfg.FakeUID ~= true or not v63() then
          return original(...)
        end
        local l641 = pack(pcall(original, ...)) if not l641 [1] then
          error(l641 [2], 0)
        end
        pcall(U.Substitute, l637, key, l641) return l587(l641, 2, l641.n)
      end
      U.Calls = U.Calls + 1;
      row.Calls = row.Calls + 1 local phase = U.Phase();
      U.CountPhase(row, phase) local l642 = pack(...);
      local l643 = v88(l642 [1], "CachedUID") local argc = l642.n;
      local l644 = pack(pcall(original, ...)) pcall(U.ObserveCache, label, key, l642, l643) if l637 == rawget(_G, "Game") and key == "GetPlayerUID" then
        local ok, l645 = pcall(U.ActorEvidence, l642);
        if ok then
          U.CacheEvidence.GameGetPlayerUID = l645
        end
        pcall(U.CaptureCacheCaller)
      end
      local l646 if l644 [1] then
        l646 = v87(l644)
      end
      local l647, changed = pcall(U.Substitute, l637, key, l644) local substituted = l647 and changed == true row.OriginalMatches = l646;
      row.Substituted = substituted if substituted then
        row.SubstitutedCalls =(row.SubstitutedCalls or 0) + 1
      end
      local l653 = pcall(function() local l648, count, l649 if l644 [1] then
          l648, count, l649 = v87(l644);
          row.Matches = l648
        else
          count = 0;
          l649 = false;
          row.Matches = nil
        end
        row.RealDeviceMatch, row.FakeDeviceMatch = U.DeviceMatch(l644);
        row.Shapes = l644 [1] and U.Shapes(l644) or "error" row.SampledPhases = row.SampledPhases or {
      }
      if not _G.OWENPublicNoLogs and (row.SampledPhases [phase] or 0) < 3 then
        row.SampledPhases [phase] =(row.SampledPhases [phase] or 0) + 1 local l650, name, line = "unknown", "unknown", - 1 if debug and debug.getinfo then
          local l651, l652 = pcall(debug.getinfo, 5, "Sln") if l651 and l652 then
            l650 = type(l652.source) == "string" and l652.source:sub(1, 1) == "@" and v85(l652.source:sub(2)) or "inline_or_native" name = v85(l652.name);
            line = tonumber(l652.currentline) or - 1
          end
        end
        local types = {
      };
      for i = 2, math.min(l644.n, 9) do
        types [#types + 1] = type(l644 [i])
      end
      U.Events [#U.Events + 1] = os.date("%Y-%m-%d %H:%M:%S") .. " api=" .. label .. "." .. key .. " argc=" .. argc .. " ok=" .. tostring(l644 [1]) .. " return_count=" ..(l644 [1] and l644.n - 1 or 0) .. " types=" .. table.concat(types, ",") .. " matches_account_uid=" .. tostring(row.Matches) .. " original_matches_account_uid=" .. tostring(row.OriginalMatches) .. " substituted=" .. tostring(substituted) .. " uid_generation=" .. tostring((_G.OWENFakeHWID and _G.OWENFakeHWID.UIDGeneration) or 0) .. " compared_values=" .. count .. " scan_capped=" .. tostring(l649) .. " phase=" .. phase .. " matches_original_device_uuid=" .. tostring(row.RealDeviceMatch) .. " matches_fake_device_uuid=" .. tostring(row.FakeDeviceMatch) .. " shapes=" .. row.Shapes .. " caller_file=" .. l650 .. " caller_function=" .. name .. " caller_line=" .. line while #U.Events > 96 do
        table.remove(U.Events, 1)
      end
    end
  end) if not l653 then
    U.DiagnosticError = "observation_failed"
  end
  if not l644 [1] then
    error(l644 [2], 0)
  end
  return l587(l644, 2, l644.n)
end
end) row.Status = ok and "managed" or v86(reason) if ok then
  U.Owned [name] = {
    Owner = l637, Key = key
  }
end
end
function U.BuildQueue() U.Queue = {
};
U.Cursor = 1;
U.RawKey = nil;
U.Cycle = U.Cycle + 1;
local l654 = {
}
local function v93(label, l655) if type(l655) == "table" and not l654 [l655] then
    if #U.Queue >= 6000 then
      U.Capped = true;
      return
    end
    l654 [l655] = true;
    U.Queue [#U.Queue + 1] = {
      label, l655
    }
  end
end
for _, name in ipairs({
  "Client", "DataMgr", "Game", "Account", "AccountManager", "UserManager", "RoleManager"
}) do
  v93("_G." .. name, rawget(_G, name))
end
for path, l656 in next, package.loaded do
  if type(path) == "string" then
    v93("package.loaded." .. v85(path), l656)
  end
end
for name, l657 in next, _G do
  if type(name) == "string" and not name:match("^OWEN") and not name:match("^MW") and name ~= "_G" and name ~= "package" then
    v93("_G." .. v85(name), l657)
  end
end
end
function U.Refresh() if _G.OWENPublicNoLogs and not (_G.MWConfig and _G.MWConfig.FakeUID == true) then
    U.Stop();
    return
  end
  if not v63() then
    U.Stop();
    return
  end
  U.Passes = U.Passes + 1;
  U.Capped = false;
  U.Status = "observing" v92(rawget(_G, "Game"), "_G.Game", "GetPlayerUID") if _G.OWENPublicNoLogs then
    return
  end
  pcall(U.InstallKillCounterEventObserver) if not U.Queue or U.Cursor > #U.Queue then
    U.BuildQueue()
  end
  local l658 = 2400;
  local l659 = 0 while U.Cursor <= #U.Queue and l658 > 0 and l659 < 64 do
    local l660 = U.Queue [U.Cursor];
    local label, l661 = l660 [1], l660 [2] if not U.RawKey then
      for _, key in ipairs(keys) do
        v92(l661, label, key)
      end
      if label:find("KillCounter.MainKillCounter", 1, true) then
        v92(l661, label, "CacheUID");
        v92(l661, label, "OnRefreshUI")
      end
      if label:find("KillCounter.KillCounterUISubsystem", 1, true) then
        v92(l661, label, "OnKillCounterRefresh")
      end
    end
    local done = false while l658 > 0 do
      local ok, key, value = pcall(next, l661, U.RawKey) if not ok then
        U.RawKey = nil;
        done = true;
        U.Capped = true;
        break
      end
      if key == nil then
        U.RawKey = nil;
        done = true;
        break
      end
      U.RawKey = key;
      l658 = l658 - 1 if type(value) == "function" and candidate(key) then
        v92(l661, label, key)
      end
    end
    if done then
      U.Cursor = U.Cursor + 1;
      l659 = l659 + 1
    else
      break
    end
  end
  U.PageLimited = l658 <= 0 or l659 >= 64 local l662 = os.clock() if not U.LastCacheAt or l662 - U.LastCacheAt >= 10 then
    U.LastCacheAt = l662;
    pcall(U.CacheSnapshot)
  end
  if not U.LastWriteAt or l662 - U.LastWriteAt >= 5 then
    U.LastWriteAt = l662;
    pcall(U.SnapshotCacheObjects);
    U.Write()
  end
end
end
do
  local T = rawget(_G, "OWENBypassTelemetry") if type(T) ~= "table" or type(T.Owners) ~= "table" then
    T = {
      Owners = {
    }
  }
end
T.NextAt = 0;
T.Active = 0;
T.Missing = 0;
T.Errors = {
}
_G.OWENBypassTelemetry = T local l663 = {
  Replay = {
    "Record", "StopRecord", "Save", "Upload", "Report"
  }, Telemetry = {
    "Send", "Report", "Track", "Log"
  }, Analytics = {
    "Send", "Report", "Track"
  }, Firebase = {
    "logEvent", "trackEvent", "sendEvent", "report", "setEnabled"
  }, Adjust = {
    "logEvent", "trackEvent", "sendEvent", "report", "setEnabled"
  }, AppsFlyer = {
    "logEvent", "trackEvent", "sendEvent", "report", "setEnabled"
  }, FacebookAnalytics = {
    "logEvent", "trackEvent", "sendEvent", "report", "setEnabled"
  }, GameAnalytics = {
    "logEvent", "trackEvent", "sendEvent", "report", "setEnabled"
  },
}
local function v94(name, l664, l665) for _, key in ipairs(l663 [name]) do
    local ok, reason = l665.RemoveHook(l664, key) if not ok then
      T.Errors [name .. "." .. key] = reason;
      return false
    end
  end
  return true
end
function T.Stop() local l666 = _G.OWENBypassLifecycle local complete = true if l666 then
    for name, l667 in pairs(T.Owners) do
      if v94(name, l667, l666) then
        T.Owners [name] = nil
      else
        complete = false
      end
    end
  end
  T.NextAt = 0;
  T.Active = 0;
  T.Missing = 0 if complete then
    T.Errors = {
  }
end
return complete
end
function T.Refresh() if _G.OWENLicenseValidated ~= true then
    return T.Stop()
  end
  local l668 = _G.OWENBypassLifecycle.Now() if l668 < T.NextAt then
    return
  end
  T.NextAt = l668 + 5;
  T.Active = 0;
  T.Missing = 0;
  T.Errors = {
}
local l669 = _G.OWENBypassLifecycle if not l669 then
  T.Errors.lifecycle = "unavailable";
  return
end
for name, l670 in pairs(l663) do
  local l671 = rawget(_G, name) if type(l671) ~= "table" then
    l671 = nil
  end
  local l672 = T.Owners [name] local ready = true if l672 and l672 ~= l671 then
    ready = v94(name, l672, l669)
  end
  if ready then
    T.Owners [name] = l671 for _, key in ipairs(l670) do
      local label = name .. "." .. key if l671 and type(l671 [key]) == "function" then
        local ok, reason = l669.InstallOnce(l671, key, function() if key == "setEnabled" then
            return function() return false
            end
          end
          return function() return nil
          end
        end) if ok then
          T.Active = T.Active + 1
        else
          T.Errors [label] = reason
        end
      else
        T.Missing = T.Missing + 1
      end
    end
  end
end
end
end
do
  local l673 = {
    Hooks = {
  }, BlockedPosts = 0, Errors = {
}
}
local Pack = table.pack or function(...) return {
    n = select("#", ...), ...
  }
end
local l674 = table.unpack or unpack local function Attempt(name, l675) local ok, l676 = pcall(l675);
  l673.Errors [name] = not ok and tostring(l676) or nil;
  return ok
end
_G.OWENBypassExtras = l673 local function v95(l677, key, l678) local l679 = _G.OWENBypassLifecycle if not l679 then
    return false, "lifecycle_unavailable"
  end
  local ok, reason = l679.InstallOnce(l677, key, function() return l678
  end) if not ok then
    return false, reason
  end
  for _, h in ipairs(l673.Hooks) do
    if h.Owner == l677 and h.Key == key then
      return true
    end
  end
  l673.Hooks [#l673.Hooks + 1] = {
    Owner = l677, Key = key
  }
  return true
end
local function v96(l680) if type(l680) ~= "string" then
    return false
  end
  local l681, path = l680:lower():match("^https?://([^/]+)(/[^?#]*)") if not l681 then
    return false
  end
  l681 = l681:match("^([^:]+)") or l681 local l682 = rawget(_G, "OWENLicenseGatewayHost") if type(l682) == "string" and l681 == l682:lower() then
    return false
  end
  if path:match("^/v1/license/") or path == "/v1/manifest" or path:match("^/v1/patch/") or path:match("^/v1/releases/") then
    return false
  end
  local l683 = false for label in l681:gmatch("[^.]+") do
    if label == "ace" or label == "anogs" or label == "tss" or label == "higgs" then
      l683 = true
    end
  end
  local report = false for segment in path:gmatch("[^/]+") do
    if segment == "ace" or segment == "anogs" or segment == "tss" or segment == "higgs" then
      l683 = true
    end
    if segment == "report" or segment == "reports" or segment == "upload" or segment == "collect" then
      report = true
    end
  end
  return l683 and report
end
l673.IsReportURL = v96 function l673.Start() l673.Started = false return true
end
function l673.Stop() local l684 = _G.OWENBypassLifecycle local complete = true for i = #l673.Hooks, 1, - 1 do
    local h = l673.Hooks [i] local ok, reason if l684 then
      ok, reason = l684.RemoveHook(h.Owner, h.Key)
    end
    if ok then
      table.remove(l673.Hooks, i)
    else
      complete = false;
      l673.Errors.stop = reason or "lifecycle_unavailable"
    end
  end
  l673.Started = false return complete
end
end;
(function() local N = {
    Status = "pending", Calls = 0, SubstitutedCalls = 0, NextAt = 0
  }
  _G.OWENNativeDeviceGetter = N local pack = table.pack or function(...) return {
      n = select("#", ...), ...
    }
  end
  local l685 = table.unpack or unpack function N.Refresh() local B = _G.OWENBypassLifecycle;
    local F = _G.OWENFakeHWID;
    local cfg = _G.MWConfig if not B or not F then
      N.Status = "dependencies_pending";
      return false
    end
    if not cfg or cfg.FakeHWID ~= true or not F.Authorized() then
      if N.Owner then
        local ok, reason = B.RemoveHook(N.Owner, "GetDeviceId") if not ok then
          N.Status = reason;
          return false
        end
        N.Owner = nil
      end
      N.Status = "disabled";
      return true
    end
    local l686 = B.Now();
    if l686 < N.NextAt then
      return N.Status == "managed"
    end
    N.NextAt = l686 + 5 local l687, l688 = pcall(import, "KismetSystemLibrary") if not l687 or not l688 then
      N.Status = "import_unavailable";
      return false
    end
    if N.Owner and N.Owner ~= l688 then
      local ok, reason = B.RemoveHook(N.Owner, "GetDeviceId");
      if not ok then
        N.Status = reason;
        return false
      end
      N.Owner = nil
    end
    local ok, reason = B.InstallOnce(l688, "GetDeviceId", function(original) return function(...) N.Calls = N.Calls + 1 local l689 = pack(pcall(original, ...)) if not l689 [1] then
          error(l689 [2], 0)
        end
        local config = _G.MWConfig if config and config.FakeHWID == true and F.Authorized() and l689.n == 2 and type(l689 [2]) == "string" then
          if not F.Value then
            F.Value = F.Generate();
            F.Generation =(F.Generation or 0) + 1
          end
          l689 [2] = F.Value;
          N.SubstitutedCalls = N.SubstitutedCalls + 1
        end
        return l685(l689, 2, l689.n)
      end
    end) N.Status = ok and "managed" or tostring(reason):match("^[%w_]+") or "failed" N.Error = ok and nil or N.Status if ok then
      N.Owner = l688
    end
    return ok, N.Status
  end
end)();
(function() local H = rawget(_G, "OWENEigeninfoHook") if type(H) ~= "table" then
    H = {
      BlockedCalls = 0
    }
  end
  _G.OWENEigeninfoHook = H local function status(value) H.Status = value H.LoggedStatus = value
  end
  local function v97(l690, key, l691) if type(l690) ~= "table" or type(l690 [key]) ~= "function" then
      return false, "target_unavailable"
    end
    local B = rawget(_G, "OWENBypassLifecycle") if not B or type(B.InstallOnce) ~= "function" then
      return false, "lifecycle_unavailable"
    end
    return B.InstallOnce(l690, key, l691)
  end
  local l692 = function() return function() H.BlockedCalls =(H.BlockedCalls or 0) + 1
    end
  end
  function H.Stop() if H.Owner then
      local B = rawget(_G, "OWENBypassLifecycle") if not B or type(B.RemoveHook) ~= "function" then
        status("restore_unavailable");
        return false
      end
      local ok, reason = B.RemoveHook(H.Owner, "SendEigeninfo") if not ok then
        status(reason or "restore_failed");
        return false
      end
      H.Owner = nil
    end
    status("disabled");
    return true
  end
  function H.Refresh() if _G.OWENLicenseValidated ~= true then
      return H.Stop()
    end
    local m = rawget(_G, "LobbySystem") if type(m) ~= "table" or type(m.SendEigeninfo) ~= "function" then
      local loaded = package and package.loaded and package.loaded ["client.logic.login.logic_lobby"] m = type(loaded) == "table" and loaded or nil
    end
    if H.Owner and H.Owner ~= m then
      if not H.Stop() then
        return false
      end
    end
    if type(m) ~= "table" or type(m.SendEigeninfo) ~= "function" then
      status("pending_target");
      return false
    end
    local ok, reason = v97(m, "SendEigeninfo", l692) if ok then
      H.Owner = m;
      status("installed")
    else
      status(reason or "install_failed")
    end
    return ok
  end
  status(H.Owner and "installed" or "pending_target")
end)() _G.StartBypass_VIP_v3 = function() if _G.OWENEigeninfoHook then
    pcall(_G.OWENEigeninfoHook.Refresh)
  end
  if _G.OWENLicenseValidated ~= true then
    if _G.OWENFakeHWID then
      pcall(_G.OWENFakeHWID.Stop)
    end
    return false
  end
  if _G.OWENFakeHWID then
    local ok, l693 = pcall(_G.OWENFakeHWID.Refresh) if not ok then
      _G.OWENFakeHWID.Error = _G.OWENBypassLifecycle.ErrorText(l693)
    end
  end
  if _G.OWENNativeDeviceGetter then
    pcall(_G.OWENNativeDeviceGetter.Refresh)
  end
  if _G.OWENBypassTelemetry then
    local ok, l694 = pcall(_G.OWENBypassTelemetry.Refresh) if not ok then
      _G.OWENBypassTelemetry.Errors.refresh = _G.OWENBypassLifecycle.ErrorText(l694)
    end
  end
  if _G.OWENBypassLifecycle.Versions ["neon-v198-v34-merged"] then
    return _G.OWENBypassExtras.Start()
  end
  return _G.OWENBypassLifecycle.RunBatch("neon-v198-v34-merged", {
    {
      "NetHook", function() if _G.MWNetBlock and _G.MWNetBlock.installNetHook then
          return _G.MWNetBlock.installNetHook()
        end
        return false, "unavailable"
      end
    }, {
      "InitializeSLUABypass", InitializeSLUABypass
    }, {
      "InitializeMD5Bypass", InitializeMD5Bypass
    }, {
      "InitializeSkinBypass", InitializeSkinBypass
    }, {
      "InitializeLogBlocker", InitializeLogBlocker
    }, {
      "InitializeScannerBlocker", InitializeScannerBlocker
    }, {
      "InitializeReplayTelemetryBlocker", InitializeReplayTelemetryBlocker
    }, {
      "InitializeReportFlowBlocker", InitializeReportFlowBlocker
    }, {
      "InitializePlayerSecurityBypass", InitializePlayerSecurityBypass
    }, {
      "InitializeClientFlowBypass", InitializeClientFlowBypass
    }, {
      "InitializeSwiftHawkBypass", InitializeSwiftHawkBypass
    }, {
      "InitializeCoronaLabBypass", InitializeCoronaLabBypass
    }, {
      "InitializeModifierExceptionBypass", InitializeModifierExceptionBypass
    }, {
      "InitializeSimulateCharacterLocationBypass", InitializeSimulateCharacterLocationBypass
    }, {
      "InitializeShootVerificationBypass", InitializeShootVerificationBypass
    }, {
      "InitializeNetworkPacketBlock", InitializeNetworkPacketBlock
    }, {
      "CrowPacketBlock", CrowPacketBlock
    }, {
      "InitializeHiggsBosonBypass", InitializeHiggsBosonBypass
    }, {
      "InitializeInputBitmapGuard", InitializeInputBitmapGuard
    }, {
      "InitializeAntiCheatHooks", InitializeAntiCheatHooks
    }, {
      "InitializeGameplayBypass", InitializeGameplayBypass
    }, {
      "InitializeKillAllSubsystems", InitializeKillAllSubsystems
    }, {
      "InitializeOperationalStatsBypass", InitializeOperationalStatsBypass
    }, {
      "ClientEntryBypass", ClientEntryBypass
    }, {
      "HawkEyeBypass", HawkEyeBypass
    }, {
      "BanLogicBypass", BanLogicBypass
    }, {
      "TLogBypass", TLogBypass
    }, {
      "DNSDeviceBypass", DNSDeviceBypass
    }, {
      "GokubaBypass", GokubaBypass
    }, {
      "RacingAntiCheatBypass", RacingAntiCheatBypass
    }, {
      "LoginModuleBypass", LoginModuleBypass
    }, {
      "NetworkBypass", NetworkBypass
    }, {
      "V33Extras", function() return _G.OWENBypassExtras.Start()
      end
    }, {
      "InitializeFinalProtection", InitializeFinalProtection
    },
  })
end
_G.OWENStartBypass = _G.StartBypass_VIP_v3 _G.MWBypassPerMatch = _G.StartBypass_VIP_v3 _G.MWHiggs = _G.MWHiggs or {
}
function _G.MWHiggs.Tick(pc) local H = _G.MWHiggs local l695 =(_G.RealNow and _G.RealNow()) or os.clock() if l695 >=(H.BypassNextAt or 0) then
    H.BypassNextAt = l695 + 5.11 if _G.OWENLicenseValidated == true then
      pcall(_G.OWENStartBypass)
    else
      if _G.OWENFakeHWID then
        pcall(_G.OWENFakeHWID.Stop)
      end
      if _G.OWENNativeDeviceGetter then
        pcall(_G.OWENNativeDeviceGetter.Refresh)
      end
      if _G.OWENBypassExtras then
        pcall(_G.OWENBypassExtras.Stop)
      end
      if _G.OWENBypassTelemetry then
        pcall(_G.OWENBypassTelemetry.Stop)
      end
      if _G.OWENEigeninfoHook then
        pcall(_G.OWENEigeninfoHook.Stop)
      end
    end
  end
  if not (pc and slua.isValid(pc)) then
    H.pc = nil;
    H.comp = nil;
    return
  end
  if H.pc ~= pc then
    H.pc = pc;
    H.comp = nil pcall(function() local l696 = import("HiggsBosonComponent") if l696 then
        local c = pc:GetComponentByClass(l696);
        if c and slua.isValid(c) then
          H.comp = c
        end
      end
    end) if H.comp then
      pcall(function() H.comp:ControlMHActive(0)
      end)
    end
    if H.comp then
      pcall(function() H.comp:ControlMoveInputRecord(0, 0, 0, 0, 0, 0)
      end)
    end
    if _G.MWBypassPerMatch then
      pcall(_G.MWBypassPerMatch)
    end
  end
  local c = H.comp if c and slua.isValid(c) then
    pcall(function() if c.bMHActive then
        c.bMHActive = false
      end
    end) local l697 =(_G.RealNow and _G.RealNow()) or os.clock() if (l697 -(H.mirT or 0)) >= 5 then
      H.mirT = l697 pcall(function() c:ControlMoveInputRecord(0, 0, 0, 0, 0, 0)
      end) pcall(InitializeInputBitmapGuard)
    end
  end
end
end


-- Real NetUtil + GameplayCallbacks hook (augments MWNetBlock)
local function installRealNetHook()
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
  if _G.NetUtil and not _G.NetUtil._V2NetHooked then
    local oSP, oSPkg = _G.NetUtil.SendPacket, _G.NetUtil.SendPkg
    if type(oSP) == "function" then
      _G.NetUtil.SendPacket = function(name, ...)
        if blocked[name] then return nil end
        return oSP(name, ...)
      end
    end
    if type(oSPkg) == "function" then
      _G.NetUtil.SendPkg = function(name, ...)
        if blocked[name] then return nil end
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
      "SendDSErrorLogToLobby", "SendDSHawkEyePatrolLogToLobby",
      "SwiftHawk", "ClientSwiftHawk", "ClientSwiftHawkWithParams", "SendSwiftHawkData"
    }) do
      _G.GameplayCallbacks[k] = function() end
    end
    _G.GameplayCallbacks._V2CBHooked = true
  end
end

installRealNetHook()
if _G.StartBypass_VIP_v3 then
  pcall(_G.StartBypass_VIP_v3)
end

local function safeReq(modName)
  if type(package) == "table" and type(package.loaded) == "table" and package.loaded[modName] ~= nil then
    return package.loaded[modName]
  end
  local ok, res = pcall(require, modName)
  return ok and res or nil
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

local function loadCore()
  if _G.__B8_CORE_LOADED then return true end
  local candidates = {}
  pcall(function()
    local ksl = import and import("KismetSystemLibrary")
    if ksl and ksl.GetProjectSavedDirectory then
      local okD, savedDir = pcall(ksl.GetProjectSavedDirectory, ksl)
      if okD and type(savedDir) == "string" and savedDir ~= "" then
        candidates[#candidates + 1] = savedDir .. "Paks/puffer_temp/b8_core.luac"
        candidates[#candidates + 1] = savedDir .. "/Paks/puffer_temp/b8_core.luac"
      end
    end
  end)
  candidates[#candidates + 1] = "Documents/ShadowTrackerExtra/Saved/Paks/puffer_temp/b8_core.luac"
  candidates[#candidates + 1] = "ShadowTrackerExtra/Saved/Paks/puffer_temp/b8_core.luac"
  candidates[#candidates + 1] = "UE4Game/ShadowTrackerExtra/ShadowTrackerExtra/Saved/Paks/puffer_temp/b8_core.luac"

  for _, path in ipairs(candidates) do
    local ok, fn = pcall(loadfile, path)
    if ok and type(fn) == "function" then
      _G.__B8_CORE_LOADED = true
      local okRun, errRun = pcall(fn)
      if not okRun and _G.MWPLog then
        pcall(_G.MWPLog, "[B8_V2] core run err: " .. tostring(errRun))
      end
      return true
    end
    if io and io.open then
      local f = io.open(path, "rb")
      if f then
        local data = f:read("*a")
        f:close()
        if data and #data > 0 then
          local loader = load or loadstring
          if loader then
            local fn2 = loader(data, "@" .. path)
            if type(fn2) == "function" then
              _G.__B8_CORE_LOADED = true
              local okRun, errRun = pcall(fn2)
              if not okRun and _G.MWPLog then
                pcall(_G.MWPLog, "[B8_V2] core load err: " .. tostring(errRun))
              end
              return true
            end
          end
        end
      end
    end
  end
  return false
end

local tt = safeReq("common.time_ticker")
if tt and type(tt.AddTimer) == "function" then
  if _G.__B8_V2_SHIELD_TIMER and type(tt.RemoveTimer) == "function" then
    pcall(tt.RemoveTimer, _G.__B8_V2_SHIELD_TIMER)
  end
  _G.__B8_V2_SHIELD_TIMER = tt.AddTimer(1.5, function()
    installRealNetHook()
    if _G.MWHiggs and _G.MWHiggs.Tick then
      pcall(_G.MWHiggs.Tick, getPC())
    elseif _G.StartBypass_VIP_v3 then
      pcall(_G.StartBypass_VIP_v3)
    end
    if not _G.__B8_CORE_LOADED and isPastLoginScreen() then
      loadCore()
    end
  end)
else
  if isPastLoginScreen() then
    loadCore()
  end
end
