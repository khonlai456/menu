local installationSucceeded, installationResult = pcall(function()
  rawset(_G, '__Y38_CM_CS_OWNER', true)

  local COMPLAINT_RESULT_NAMES = {
    [0]     = 'Succ',
    [93650] = 'Fail',
    [93651] = 'CntLimit',
    [93652] = 'Timeout',
    [93653] = 'OutOfGame',
    [93654] = 'NewbieProtect',
    [93703] = 'FailMarked',
  }

  local COMPLAINT_REASON_NAMES = {
    [1]='Guaji', [2]='Song', [3]='Xiaoji', [4]='Maren', [5]='Yanyuan',
    [6]='Gua', [7]='Hangup', [8]='NotLogin', [9]='Unconfirm',
    [10]='SettleDel', [11]='SettleAdd', [12]='OutGame', [13]='Recovery',
    [14]='Abuses', [15]='EvilPlayer', [16]='Butuan', [17]='XiaojiSelectHero',
    [18]='Qita', [19]='NotSelectAsPreselect', [20]='LowLevel', [21]='OutOfBattle',
    [22]='RecoveryReturnAcnt', [23]='RecoveryNewAcnt',
    [26]='EmailWarnPunish', [28]='XiaojiWarn',
  }

  local function identifierText(value)
    if value == nil then return nil end
    if type(value) == 'number' then
      if value <= 0 then return nil end
      local ok, formatted = pcall(string.format, '%.0f', value)
      if ok and formatted ~= nil and formatted ~= '0' then return formatted end
    end
    local text = tostring(value)
    local digits = string.match(text, '^(%d+)$') or string.match(text, '^(%d+)[uUlL]+$')
    if digits == nil or digits == '0' then return nil end
    return digits
  end

  local function formatValueName(namesByIdentifier, identifier)
    if identifier == nil then return 'nil' end
    local valueName = namesByIdentifier[identifier]
    if valueName then return valueName .. '(' .. tostring(identifier) .. ')' end
    return tostring(identifier)
  end

  local function getComplaintSys()
    if package and package.loaded and type(package.loaded['AOV.Complaint.ComplaintSys']) == 'table' then
      return package.loaded['AOV.Complaint.ComplaintSys']
    end
    return rawget(_G, 'ComplaintSys')
  end

  local rt = rawget(_G, 'Y38ComplaintRuntime')
  if type(rt) ~= 'table' then
    rt = {
      pendingRecords = {},
      pendingReporterIdentifier = 0,
      accountIdentifier = 0,
      accountWorldIdentifier = 0,
      sentRequestCount = 0,
      receivedResponseCount = 0,
      completedRequestCount = 0,
      errorMessage = '',
      gameReportPauseCount = 0,
      accountGeneration = 0,
      requestSerial = 0,
      activeRequest = nil,
    }
    rawset(_G, 'Y38ComplaintRuntime', rt)
  end

  function rt.resetForAccount(accountIdentifier, worldIdentifier)
    rt.accountGeneration = (rt.accountGeneration or 0) + 1
    rt.previousAccountIdentifier = rt.accountIdentifier
    rt.accountIdentifier = accountIdentifier
    rt.accountWorldIdentifier = worldIdentifier
    rt.pendingRecords = {}
    rt.pendingReporterIdentifier = 0
    rt.activeReporterIdentifier = 0
    rt.sentRequestCount = 0
    rt.receivedResponseCount = 0
    rt.completedRequestCount = 0
    rt.errorMessage = ''
    rt.gameReportPauseCount = 0
    rt.pendingRequestPollCount = 0
    rt.pendingResponsePollCount = 0
    rt.activeRequest = nil
    rt.requestSerial = (rt.requestSerial or 0) + 1
  end

  function rt.identifiersMatch(firstIdentifier, secondIdentifier)
    if firstIdentifier == secondIdentifier and identifierText(firstIdentifier) ~= nil then return true end
    local sa = identifierText(firstIdentifier)
    return sa ~= nil and sa == identifierText(secondIdentifier)
  end

  function rt.refreshAccount()
    local ok, accountIdentifier, worldIdentifier = pcall(function()
      local N = rawget(_G, 'N')
      local CS = rawget(_G, 'CS')
      local roleInfo = nil
      if N and N.CRoleInfoManager and N.CRoleInfoManager.instance then
        roleInfo = N.CRoleInfoManager.instance:GetMasterRoleInfo()
      elseif CS and CS.Assets and CS.Assets.Scripts and CS.Assets.Scripts.GameSystem then
        local mgr = CS.Assets.Scripts.GameSystem.CRoleInfoManager.GetInstance()
        if mgr then roleInfo = mgr:GetMasterRoleInfo() end
      end
      if roleInfo ~= nil then
        return roleInfo.playerUllUID, roleInfo.logicWorldID
      end
    end)
    if not ok then rt.errorMessage = 'vai' end
    if not ok or identifierText(accountIdentifier) == nil then
      return false
    end
    if identifierText(rt.accountIdentifier) == nil then
      rt.accountIdentifier = accountIdentifier
      rt.accountWorldIdentifier = worldIdentifier
      return true, false, 0, accountIdentifier
    end
    if not rt.identifiersMatch(rt.accountIdentifier, accountIdentifier) then
      local previousAccountIdentifier = rt.accountIdentifier
      rt.resetForAccount(accountIdentifier, worldIdentifier)
      return true, true, previousAccountIdentifier, accountIdentifier
    end
    rt.accountWorldIdentifier = worldIdentifier
    return true, false, rt.accountIdentifier, accountIdentifier
  end

  function rt.collectComplaintRecords(responseMessage, reporterIdentifier)
    local response = responseMessage and responseMessage.PkgData and responseMessage.PkgData.ComplaintRecordRsp
    if response == nil then return end

    local resultInformation = response.ResultInfo
    if resultInformation ~= nil and resultInformation.ResultId ~= nil and resultInformation.ResultId ~= 0 then
      rt.errorMessage = 'rs' .. tostring(resultInformation.ResultId)
      return
    end

    local complaintRecords = response.RecordList
    if complaintRecords == nil then return end
    local N = rawget(_G, 'N')
    local T = rawget(_G, 'T')

    for _, complaintRecord in ipairs(complaintRecords) do
      if complaintRecord.BeComplaintUid ~= nil and
         rt.identifiersMatch(complaintRecord.BeComplaintUid, rt.accountIdentifier) then

        local rawReasonNames = ''
        if complaintRecord.ClientReasonArray ~= nil then
          for _, reasonIdentifier in ipairs(complaintRecord.ClientReasonArray) do
            rawReasonNames = rawReasonNames .. formatValueName(COMPLAINT_REASON_NAMES, reasonIdentifier) .. ','
          end
        end

        local displayReasons = ''
        pcall(function()
          local complaintSystem = getComplaintSys()
          if complaintSystem ~= nil and complaintSystem.GetComplaintTitle ~= nil and
             complaintRecord.ClientReasonArray ~= nil then
            local reasonCount = tonumber(complaintRecord.ClientReasonArrayNum) or #complaintRecord.ClientReasonArray
            local translatedTitle = complaintSystem.GetComplaintTitle(complaintRecord.ClientReasonArray, reasonCount)
            if type(translatedTitle) == 'string' then
              displayReasons = string.gsub(translatedTitle, '[|\r\n]', ' ')
            end
          end
          if displayReasons == '' and complaintRecord.ClientReasonArray ~= nil and N and N.GameDataMgr and N.GameDataMgr.instance then
            local complaintRules = N.GameDataMgr.instance.resComplaintRule
            local translatedTitles = {}
            for _, reasonIdentifier in ipairs(complaintRecord.ClientReasonArray) do
              local complaintRule = complaintRules and complaintRules[reasonIdentifier]
              local translatedTitle = complaintRule and complaintRule.ReportTitle and type(T) == 'function' and T(complaintRule.ReportTitle)
              translatedTitles[#translatedTitles + 1] =
                (type(translatedTitle) == 'string' and translatedTitle ~= '') and translatedTitle or tostring(reasonIdentifier)
            end
            displayReasons = string.gsub(table.concat(translatedTitles, ', '), '[|\r\n]', ' ')
          end
        end)

        local gameStartTime = 0
        if complaintRecord.GameBriefInfo ~= nil and complaintRecord.GameBriefInfo.GameStartTime ~= nil then
          gameStartTime = complaintRecord.GameBriefInfo.GameStartTime
        end

        local maximumCheatCount, creditChangeType = 0, 0
        pcall(function()
          local complaintTypeValues = complaintRecord.ComplainTypeValueList
          if complaintTypeValues ~= nil then
            for _, complaintTypeValue in ipairs(complaintTypeValues) do
              local cheatCount = complaintTypeValue.BeComplaintCheatCount or 0
              if cheatCount > maximumCheatCount then maximumCheatCount = cheatCount end
              local currentCreditChangeType = complaintTypeValue.ChgCreditType or 0
              if currentCreditChangeType ~= 0 then creditChangeType = currentCreditChangeType end
            end
          end
        end)

        rt.pendingRecords[#rt.pendingRecords + 1] =
          string.format('R|%s|%s|%s|%s|%s|%s|%s|%s|%s|%s|%s|%s|%s',
            identifierText(reporterIdentifier) or tostring(reporterIdentifier),
            identifierText(complaintRecord.BeComplaintUid) or tostring(complaintRecord.BeComplaintUid),
            identifierText(rt.accountIdentifier) or tostring(rt.accountIdentifier),
            tostring(gameStartTime),
            rawReasonNames,
            tostring(complaintRecord.DelCreditValue or 0),
            tostring(complaintRecord.DelBehaviorValue or 0),
            formatValueName(COMPLAINT_RESULT_NAMES, complaintRecord.Result),
            tostring(maximumCheatCount),
            tostring(complaintRecord.LeftCreditValue or 0),
            tostring(complaintRecord.PassiveEmailWarnCnt or 0),
            formatValueName(COMPLAINT_REASON_NAMES, creditChangeType),
            displayReasons)
      end
    end
  end

  function rt.wrapGameReportRequest()
    pcall(function()
      local complaintSystem = getComplaintSys()
      if complaintSystem == nil then return end
      if rt.reportWrapper == nil and type(complaintSystem.SendComplantRecord) == 'function' then
        local orig = complaintSystem.SendComplantRecord
        rt.reportWrapper = function(...)
          rt.pendingReporterIdentifier = 0
          rt.gameReportPauseCount = 5
          return orig(...)
        end
        complaintSystem.SendComplantRecord = rt.reportWrapper
      end
      if rt.responseWrapper == nil and type(complaintSystem.OnComplantRecordRsp) == 'function' then
        local origRsp = complaintSystem.OnComplantRecordRsp
        rt.responseWrapper = function(...)
          rt.gameReportPauseCount = 0
          return origRsp(...)
        end
        complaintSystem.OnComplantRecordRsp = rt.responseWrapper
      end
    end)
  end

  function rt.finishRequest(serial)
    local active = rt.activeRequest
    if active == nil or active.serial ~= serial then return false end
    rt.activeRequest = nil
    rt.pendingReporterIdentifier = 0
    rt.completedRequestCount = (rt.completedRequestCount or 0) + 1
    return true
  end

  function rt.refreshPendingRequest()
    local active = rt.activeRequest
    if active == nil then return false end
    local M = rawget(_G, 'M')
    local q = M and active.network and active.network.pendingReqInfoList and active.network.pendingReqInfoList[M.CSID_CMD_COMPLAINT_RECORD_RSP]
    if type(q) == 'table' then
      for _, entry in ipairs(q) do
        if entry.handler == active.callback then return true end
      end
    end
    rt.finishRequest(active.serial)
    return false
  end

  function rt.handleComplaintResponse(responseMessage, requestMessage, serial)
    local active = rt.activeRequest
    if active == nil or active.serial ~= serial then return end
    rt.finishRequest(serial)
    rt.receivedResponseCount = rt.receivedResponseCount + 1
    if (rt.gameReportPauseCount or 0) > 0 then return end

    local reporterIdentifier = active.reporter
    pcall(function()
      local u = requestMessage.PkgData.ComplaintRecordReq.Uid
      if identifierText(u) ~= nil then reporterIdentifier = u end
    end)
    if reporterIdentifier == nil then
      reporterIdentifier = rt.activeReporterIdentifier
    end

    local ok, err = pcall(rt.collectComplaintRecords, responseMessage, reporterIdentifier)
    if not ok then
      rt.errorMessage = 'doc:' .. tostring(err)
    end
  end

  function rt.requestComplaintHistory(reporterIdentifier, worldIdentifier)
    local accountReady, accountChanged = rt.refreshAccount()
    if not accountReady then return '0' end
    if accountChanged then return '4' end
    rt.wrapGameReportRequest()

    if (rt.gameReportPauseCount or 0) > 0 then
      rt.gameReportPauseCount = rt.gameReportPauseCount - 1
      return '2'
    end

    if rt.refreshPendingRequest() then
      rt.pendingRequestPollCount = (rt.pendingRequestPollCount or 0) + 1
      if rt.pendingRequestPollCount <= 4 then return '3' end
      rt.activeRequest = nil
      rt.pendingReporterIdentifier = 0
    end
    rt.pendingRequestPollCount = 0

    local N = rawget(_G, 'N')
    local M = rawget(_G, 'M')
    local net = N and N.NetworkModule and N.NetworkModule.instance
    if net == nil or M == nil then return '3' end
    if type(net.pendingReqInfoList) == 'table' then
      local q = net.pendingReqInfoList[M.CSID_CMD_COMPLAINT_RECORD_RSP]
      if q ~= nil and (type(q) ~= 'table' or #q > 0) then return '3' end
    end
    if identifierText(reporterIdentifier) == nil then return '0' end

    local reqGen = rt.accountGeneration or 0
    rt.requestSerial = (rt.requestSerial or 0) + 1
    local serial = rt.requestSerial
    local cb = function(responseMessage, requestMessage)
      if reqGen ~= rt.accountGeneration then return end
      rt.handleComplaintResponse(responseMessage, requestMessage, serial)
    end

    local ok, sent = pcall(function()
      local reqFields = { ComplaintRecordReq = { Uid = reporterIdentifier, LogicWorldID = worldIdentifier } }
      local pkt = net:CreateDefaultCSPKG(M.CSID_CMD_COMPLAINT_RECORD_REQ, reqFields)
      rt.activeRequest = { serial = serial, reporter = reporterIdentifier, network = net, callback = cb }
      rt.pendingReporterIdentifier = reporterIdentifier
      rt.activeReporterIdentifier = reporterIdentifier
      local resSend = net:SendLobbyMsg(pkt, false, M.CSID_CMD_COMPLAINT_RECORD_RSP, cb)
      return resSend ~= false
    end)

    if not ok or not sent then
      if rt.activeRequest and rt.activeRequest.serial == serial then
        rt.activeRequest = nil
        rt.pendingReporterIdentifier = 0
      end
      return '0'
    end
    rt.sentRequestCount = rt.sentRequestCount + 1
    return '1'
  end

  function rt.takePendingRecords()
    rt.refreshPendingRequest()
    if #rt.pendingRecords == 0 then
      local status = string.format('#|%d|%d|%s|%s',
        rt.sentRequestCount,
        rt.receivedResponseCount,
        tostring(rt.pendingReporterIdentifier),
        rt.errorMessage)
      rt.errorMessage = ''
      return status
    end
    local records = table.concat(rt.pendingRecords, '\n')
    rt.pendingRecords = {}
    return records
  end

  local pollingState = rawget(_G, 'Y38ComplaintPolling')
  if type(pollingState) ~= 'table' then
    pollingState = {
      candidates = {},
      candidatesByIdentifier = {},
      candidateIndex = 1,
      cooldownTicks = 0,
      captureError = '',
      buildingBaseline = true,
    }
    rawset(_G, 'Y38ComplaintPolling', pollingState)
  end

  local function sanitizeText(value)
    return (string.gsub(tostring(value or ''), '[|\r\n]', ' '))
  end

  local function splitRecordFields(recordLine)
    local f = {}
    for val in string.gmatch(recordLine .. '|', '(.-)|') do
      f[#f + 1] = val
    end
    return f
  end

  function rt.pollOnce()
    if pollingState.buildingBaseline == nil then pollingState.buildingBaseline = true end
    local ready, changed, prevAcc, curAcc = rt.refreshAccount()
    if not ready then return '#|soito|account_pending' end
    local curUidTxt = identifierText(curAcc) or '0'
    if pollingState.accountGeneration == nil then
      pollingState.accountGeneration = rt.accountGeneration or 0
    end
    if changed or pollingState.accountGeneration ~= (rt.accountGeneration or 0) then
      pollingState.candidates = {}
      pollingState.candidatesByIdentifier = {}
      pollingState.candidateIndex = 1
      pollingState.cooldownTicks = 0
      pollingState.captureError = ''
      pollingState.buildingBaseline = true
      pollingState.accountGeneration = rt.accountGeneration or 0
      pollingState.checkedInUid = curUidTxt
      local prevTxt = identifierText(changed and prevAcc or rt.previousAccountIdentifier) or '0'
      return '#|soito|account_changed|old=' .. prevTxt .. '|new=' .. curUidTxt
    end
    if pollingState.checkedInUid ~= curUidTxt then
      pollingState.checkedInUid = curUidTxt
      return '#|soito|account_ready|uid=' .. curUidTxt
    end

    local function captureCandidates()
      local ok, err = pcall(function()
        local CS = rawget(_G, 'CS')
        local pc = CS and CS.Kyrios and CS.Kyrios.KyriosFramework and CS.Kyrios.KyriosFramework.playerCenter
        if pc == nil then error('player_center') end
        local allPlayers = pc:GetAllPlayers()
        if allPlayers == nil then error('player_list') end
        for idx = 0, allPlayers.Count - 1 do
          local player = allPlayers[idx]
          if player ~= nil and not player.Computer then
            local uid = player.PlayerUId
            local wid = tonumber(player.LogicWrold) or 0
            local k = identifierText(uid)
            if k ~= nil and wid > 0 and pollingState.candidatesByIdentifier[k] == nil then
              if #pollingState.candidates >= 40 then
                local ev = table.remove(pollingState.candidates, 1)
                if ev then
                  local ek = identifierText(ev.userIdentifier)
                  if ek then pollingState.candidatesByIdentifier[ek] = nil end
                end
                if pollingState.candidateIndex > 1 then pollingState.candidateIndex = pollingState.candidateIndex - 1 end
              end
              local cand = { userIdentifier = uid, worldIdentifier = wid, playerName = sanitizeText(player.Name) }
              pollingState.candidatesByIdentifier[k] = cand
              pollingState.candidates[#pollingState.candidates + 1] = cand
            end
          end
        end
      end)
      if not ok then pollingState.captureError = sanitizeText(err) end
    end

    local function convertRecords(recordText)
      local out = {}
      for line in string.gmatch(recordText .. '\n', '(.-)\n') do
        if string.sub(line, 1, 2) == 'R|' then
          local f = splitRecordFields(line)
          local rid = f[2] or '0'
          local cand = pollingState.candidatesByIdentifier[rid]
          local rname = (cand and cand.playerName ~= '' and cand.playerName) or ('UID ' .. rid)
          local kind = pollingState.buildingBaseline and 'B' or 'R'
          out[#out + 1] = table.concat({
            kind, rid, rname, f[3] or '0', f[4] or '0', f[5] or '0',
            f[6] or 'Không rõ', f[9] or 'Unknown', f[14] or '',
            f[7] or '0', f[11] or '0', f[10] or '0', f[12] or '0'
          }, '|')
        end
      end
      if #out == 0 then return recordText end
      return table.concat(out, '\n')
    end

    local pending = rt.takePendingRecords()
    if pending ~= nil and string.sub(pending, 1, 2) == 'R|' then
      return convertRecords(pending)
    end

    if pollingState.buildingBaseline and pollingState.cooldownTicks > 0 and
       (rt.pendingReporterIdentifier or 0) == 0 and
       (rt.sentRequestCount or 0) > 0 and
       (rt.completedRequestCount or 0) >= (rt.sentRequestCount or 0) then
      pollingState.buildingBaseline = false
      return '#|soito|baseline_ready|count=' .. tostring(#pollingState.candidates)
    end

    captureCandidates()
    if #pollingState.candidates == 0 then
      return '#|soito|empty|' .. sanitizeText(pollingState.captureError)
    end

    if pollingState.cooldownTicks > 0 then
      pollingState.cooldownTicks = pollingState.cooldownTicks - 1
      return '#|soito|cooldown|' .. tostring(#pollingState.candidates)
    end

    if pollingState.candidateIndex > #pollingState.candidates then
      pollingState.candidateIndex = 1
    end
    local cand = pollingState.candidates[pollingState.candidateIndex]
    local stReq = rt.requestComplaintHistory(cand.userIdentifier, cand.worldIdentifier)
    if stReq == '1' then
      pollingState.candidateIndex = pollingState.candidateIndex + 1
      if pollingState.candidateIndex > #pollingState.candidates then
        pollingState.candidateIndex = 1
        pollingState.cooldownTicks = 40
      end
    end
    return '#|soito|q=' .. tostring(stReq) .. '|cnt=' .. tostring(#pollingState.candidates) .. '|raw=' .. sanitizeText(pending)
  end
  __y38_cm_poll = rt.pollOnce

  return 'OK'
end)

if installationSucceeded then return installationResult end
return 'E:' .. tostring(installationResult)
