-- === Integrated Anti-Ban / Bypass Module (Clean Lua Layer v2) ===
pcall(function()
  local noop = function() end
  local retFalse = function() return false end
  local retTrue = function() return true end
  local retEmpty = function() return "" end

  -- 1. NetUtil report packet filter (keeps TSS/Hades/Zeus heartbeats intact)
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
  if _G.NetUtil and not _G.NetUtil._GTRNetHooked then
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
    local oRecv = _G.NetUtil.OnRecvPacket or _G.NetUtil.DispatchPacket
    if type(oRecv) == "function" then
      local keyRecv = _G.NetUtil.OnRecvPacket and "OnRecvPacket" or "DispatchPacket"
      _G.NetUtil[keyRecv] = function(name, ...)
        if blockedRecv[name] then return nil end
        return oRecv(name, ...)
      end
    end
    _G.NetUtil._GTRNetHooked = true
  end

  -- 2. GameplayCallbacks telemetry & crash/report blockers
  if _G.GameplayCallbacks then
    for _, k in ipairs({
      "ReportPlayerIP", "SendClientStats", "ReportPlayerFramePingRecord",
      "OnDSConnectionSaturated", "ReportDSNetSaturation",
      "ReportNetContinuousSaturate", "ReportDSNetRate",
      "SendDSErrorLogToLobby", "SendDSHawkEyePatrolLogToLobby",
      "SwiftHawk", "ClientSwiftHawk", "ClientSwiftHawkWithParams", "SendSwiftHawkData"
    }) do
      _G.GameplayCallbacks[k] = noop
    end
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

  local function applyLuaBypass()
    pcall(function()
      -- Login / Lobby / Emulator / Gem Report
      local login = findLoaded("client.logic.login.login_module")
      if type(login) == "table" and login.PakMonitorStart then login.PakMonitorStart = noop end

      local lobby = rawget(_G, "LobbySystem") or findLoaded("client.logic.login.logic_lobby")
      if type(lobby) == "table" and lobby.SendEigeninfo then lobby.SendEigeninfo = noop end

      local em = findLoaded("logic_emulator")
      if type(em) == "table" and type(em.Tick) == "function" then em.Tick = noop end

      local gm = findLoaded("gem_report_utils")
      if type(gm) == "table" then
        for _, fnName in ipairs({ "ReportBtnClickEvent", "ReportBtnClickEventInBattle", "ReportLobbyClickEvent", "ReportEventImmediate", "ReportEventDelay", "SaveGemReportInFile" }) do
          if type(gm[fnName]) == "function" then gm[fnName] = noop end
        end
      end

      -- ClientEntryHandler
      local ceh = findLoaded("client.network.Protocol.ClientEntryHandler")
      if type(ceh) == "table" then
        ceh.send_report_unrealnet_event = noop
        ceh.send_report_unrealnet_exception = noop
      end

      -- AvatarCheck & HiggsBoson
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

      -- HawkEye Patrol
      if _G.ClientHawkEyePatrolSubsystem then
        for _, fnName in ipairs({
          "_OnHawkSync", "_OnHawkReportSuccess", "_OnRecvInspectorBroadcastCount",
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

      -- ClientBanLogic
      local banLogic = findLoaded("GameLua.Mod.BaseMod.Client.Ban.ClientBanLogic")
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

      -- TLog & ToolReportUtil & DSSecurityTLogSubsystem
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
      if _G.DSSecurityTLogSubsystem then
        _G.DSSecurityTLogSubsystem.OnInit = noop
        _G.DSSecurityTLogSubsystem._OnReportServerJumpFlow = noop
        _G.DSSecurityTLogSubsystem._OnDevAlert = noop
      end
      local tlog = findLoaded("TLog") or rawget(_G, "TLog")
      if type(tlog) == "table" then
        neuterMethods(tlog, { "Report", "Send", "Flush" })
      end

      -- CrashSight / Buggly / GameReport / Replay / ClientToolsReport
      local cs = findLoaded("CrashSight") or _G.CrashSight
      if type(cs) == "table" then
        cs.ReportException = noop; cs.SendCrash = noop; cs.ReportUserException = noop; cs.SetCustomData = noop; cs.Log = noop
      end
      for _, modName in ipairs({
        "GameLua.Mod.BaseMod.GamePlay.GameReport.GameReportUtils",
        "GameLua.Mod.BaseMod.GamePlay.GameReport.GameReportSubsystem",
        "GameLua.Mod.BaseMod.Client.BugglyReport.BugglyReportRecord",
        "client.slua.logic.report.ClientToolsReport",
        "client.slua.logic.replay.logic_report_replay",
      }) do
        local m = findLoaded(modName)
        if type(m) == "table" then
          neuterMethods(m, { "Report", "PostException", "Send", "Upload", "Replay" })
          if type(m.CheckCanBugglyPostException) == "function" then m.CheckCanBugglyPostException = retFalse end
        end
      end

      -- SecurityLogSender / Gokuba / SwiftHawk / CoronaLab / ModifierException / PlayerSecurityInfo
      local sls = rawget(_G, "SecurityLogSender") or findLoaded("GameLua.Mod.BaseMod.Client.Security.SecurityLogSender")
      neuterMethods(sls, { "Send", "Report", "Collect" })

      local gokuba = findLoaded("GameLua.Mod.BaseMod.Client.Security.Gokuba")
      if type(gokuba) == "table" then
        gokuba.ForwardFeature = function() return { 0, 0, 0, 0, 0 } end
        gokuba.InitGokubaLogic = noop
        if gokuba.TimerHandle then
          pcall(function()
            local tt = package.loaded["common.time_ticker"] or require("common.time_ticker")
            if tt and tt.RemoveTimer then tt.RemoveTimer(gokuba.TimerHandle) end
          end)
          gokuba.TimerHandle = nil
        end
        neuterMethods(gokuba, { "Init", "Start", "Check", "Scan", "Report", "Forward", "Detect", "Collect", "Send", "Upload", "Verify" })
      end
      if type(_G.GokubaLogic) == "table" then
        _G.GokubaLogic.ForwardFeature = noop
        _G.GokubaLogic.InitGokubaLogic = noop
      end

      local sh = findLoaded("GameLua.Mod.BaseMod.Client.Security.SwiftHawkSubsystem")
      neuterMethods(sh, { "Report", "Send", "Collect" })

      if type(_G.CoronaLab) == "table" then
        neuterMethods(_G.CoronaLab, { "Report", "Send", "Collect", "Telemetry" })
      end

      -- SubsystemMgr scanners & telemetry
      local subMgr = findLoaded("GameLua.GameCore.Module.Subsystem.SubsystemMgr")
      if type(subMgr) == "table" and type(subMgr.Get) == "function" then
        for _, sName in ipairs({
          "AFKReportorSubsystem", "ClientDataStatistcsSubsystem", "AvatarExceptionSubsystem",
          "MemoryCheckSubsystem", "SpeedCheckSubsystem", "WallCheckSubsystem",
          "FileCheckSubsystem", "BehaviorScoreSubsystem", "GameReportSubsystem",
          "ReplaySubsystem", "OperationalStatsSubsystem", "CoronaLabSubsystem"
        }) do
          local okS, sub = pcall(subMgr.Get, subMgr, sName)
          if okS and type(sub) == "table" then
            neuterMethods(sub, { "Report", "Send", "Upload", "Verify", "Check", "Validate", "Scan", "Detect", "Collect", "Stop", "Trace", "Replay", "Record", "Save", "AddOperationalStats" })
            if sub.ReportPingDelayTimer and type(sub.RemoveGameTimer) == "function" then
              pcall(sub.RemoveGameTimer, sub, sub.ReportPingDelayTimer)
              sub.ReportPingDelayTimer = nil
            end
          end
        end
      end

      local modEx = findLoaded("ModifierExceptionSubsystem")
      if type(modEx) == "table" then
        modEx.ReportException = noop; modEx.ReportModifierError = noop
        modEx.CheckModifier = retTrue; modEx.ValidateModifier = retTrue
      end
      if _G.bReportedModifierException then _G.bReportedModifierException = false end

      local psi = findLoaded("PlayerSecurityInfoSubsystem")
      if type(psi) == "table" then
        psi.ReportData = noop; psi.CollectData = noop; psi.SendToServer = noop
        psi.CheckCheat = retFalse; psi.ValidatePlayer = retTrue
      end

      local avEx = findLoaded("AvatarExceptionPlayerInst")
      if type(avEx) == "table" then
        avEx.CheckAvatarException = noop; avEx.CheckAvatarExceptionOnce = noop; avEx.ReportAvatarException = noop
        avEx.CheckSlotMeshVisible = retFalse; avEx.CheckPawnVisible = retFalse
      end

      -- ScreenshotMTDer & ClientReplayDataReporter
      pcall(function()
        local ss = import and import("ScreenshotMTDer")
        if ss then
          ss.MTDePicture = retEmpty; ss.ReMTDePicture = retEmpty
          ss.HasCaptured = retTrue; ss.TakeScreenshot = noop
        end
      end)
      pcall(function()
        local rdr = import and import("/Script/ShadowTrackerExtra.ClientReplayDataReporter")
        if rdr then
          rdr.ReportIntArrayData = noop; rdr.ReportFloatArrayData = noop; rdr.ReportUInt8ArrayData = noop
        end
      end)

      local gi = import and pcall(import, "STExtraGameInstance") and import("STExtraGameInstance").GetInstance()
      if gi and slua and slua.isValid and slua.isValid(gi) then
        gi.MinValidMoveInputSampleCount = 1000000000
      end
    end)

    -- 3. HiggsBosonComponent per-tick guard
    pcall(function()
      local hb = findLoaded("HiggsBosonComponent")
      if type(hb) == "table" then
        local impl = rawget(hb, "__inner_impl")
        if type(impl) == "table" then
          rawset(impl, "bMHActive", false)
          rawset(impl, "bCallPreReplication", false)
          rawset(impl, "BlackList", {})
        end
        if type(hb.SkipAlertServer) == "function" then pcall(hb.SkipAlertServer) end
      end
      local pc = nil
      if slua_GameFrontendHUD and slua_GameFrontendHUD.GetPlayerController then
        pc = slua_GameFrontendHUD:GetPlayerController()
      elseif GameplayData and GameplayData.GetPlayerController then
        pc = GameplayData.GetPlayerController()
      end
      if pc and slua and slua.isValid and slua.isValid(pc) then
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

  applyLuaBypass()
  local ticker = package.loaded["common.time_ticker"] or require("common.time_ticker")
  if ticker and type(ticker.AddTimerLoop) == "function" then
    local tok = {}
    _G.__GTR_BypassTicker = tok
    ticker.AddTimerLoop(2.0, function()
      if _G.__GTR_BypassTicker ~= tok then return end
      applyLuaBypass()
    end, -1, 2.0)
  end
end)

if _okClass then return _classRes end
