local function scheduleFix104()
  local E = CS.UnityEngine
  local function log(s)
    pcall(function()
      local f = io.open(E.Application.persistentDataPath .. '/nokey_boot.log', 'a')
      if f then f:write(tostring(s) .. '\n'); f:close() end
    end)
  end
  local stateName = '__MG_FIX104_BOOT'
  if rawget(_G, stateName) then return end
  local state = { vms = {} }
  rawset(_G, stateName, state)
  rawset(_G, '__LWS_HAS_BEEFLO_V1', true)

  -- Original MEOV8.5 menu payload delivered by the LWS2K6 payload endpoint.
  -- Its only source-level change is the tiny early-return guard inserted at
  -- the top of its local license validator. Menu layout and feature code are
  -- the original server-delivered bytes.
  local payloadSrc = [=====[
-- [[PAYLOAD_MODULES]]
]=====]

  local function gameDeviceId()
    local ok, dev = pcall(function() return E.SystemInfo.deviceUniqueIdentifier:lower():gsub('[^%x]', '') end)
    if ok and type(dev) == 'string' and #dev >= 16 then return dev:sub(1, 40) end
    local ok2, saved = pcall(function() return E.PlayerPrefs.GetString('LWS2K6.GameDev.v1', '') end)
    if ok2 and type(saved) == 'string' and #saved >= 16 then return saved end
    return 'offline-device-0001'
  end

  local sessionCtx = {
    state = state,
    key = 'LWS3-V4EPBPWL6D',
    hwid = gameDeviceId(),
    wmId = 'd954cb15a909c50b',
    version = '8.5.9',
    expiresAt = 253402300799,
    licenseExp = 253402300799,
    remainingTxt = 'VIP',
    tier = 'VIP',
  }


  local started = tonumber(E.Time.realtimeSinceStartup) or 0
  local BOT_DISCOVERY_URL = "https://raw.githubusercontent.com/markprovjp7-coder/meo-bot-24-7/main/api-url.txt"
  local BOT_DISCOVERY_MIRROR = 'https://cdn.jsdelivr.net/gh/markprovjp7-coder/meo-bot-24-7@main/api-url.txt'
  local BOT_FALLBACK_API = "https://agenda-search-thereby-jury.trycloudflare.com"
  local BOT_EXPECTED_SIG = '2FA297D6AFE6C760'
  local BOT_BUILD = 'MEO-BOT-EDITION-4'
  local BOT_URL = 'https://t.me/tony2027usa'
  local bot = { phase='idle', nextAt=0, req=nil, op=nil, reqAt=0, gateOpen=false,
                token='', reported={}, fired={}, now=0, tamper=nil, apiBase='', discTry=1 }
  local gate = {}
  local menuLocked = false

  local booted = false
  local function boot()
    if booted then return end
    booted = true
    pcall(function() E.PlayerPrefs.SetFloat('LWS2K6.AuthLease.v1', (tonumber(E.Time.realtimeSinceStartup) or 0) + 2.5) end)
    local ok, err = pcall(function()
      local chunk = assert(load(payloadSrc, '@lws_ram', 't', _ENV))
      local builder = chunk()
      if type(builder) ~= 'function' then error('V7 payload did not return its builder') end
      builder(sessionCtx)
    end)
    state.finished = true
    if not ok then
      state.error = tostring(err)
      log('payload error: ' .. tostring(err))
      pcall(function() CS.UnityEngine.Debug.LogError('[LWS_OFFLINE] ' .. tostring(err)) end)
    else
      log('payload ok t=' .. tostring(tonumber(E.Time.realtimeSinceStartup) or -1)
          .. ' active=' .. tostring(state.menuActive == true))
    end
  end

  local function fnv32(s, seed)
    local h = seed
    for i = 1, #s do
      h = h ~ s:byte(i)
      h = (h * 16777619) & 0xffffffff
    end
    return h
  end

  local function payloadSig()
    return string.format('%08X%08X', fnv32(payloadSrc, 2166136261), fnv32(payloadSrc, 3735928559))
  end

  local function clean(s, maxlen)
    s = tostring(s or ''):gsub('[%c]+', ' ')
    maxlen = maxlen or 80
    if #s > maxlen then s = s:sub(1, maxlen) end
    return s
  end

  local function jsonStr(text, key)
    return (tostring(text or ''):match('"' .. key .. '"%s*:%s*"([^"\\]-)"'))
  end

  local function errlog(s)
    log(s)
    pcall(function() E.Debug.LogError('[MEO_BOT] ' .. tostring(s)) end)
  end

  local function gameReady()
    local ok, ready = pcall(function()
      local T = CS.Assets and CS.Assets.Scripts and CS.Assets.Scripts.GameSystem
                and CS.Assets.Scripts.GameSystem.CRoleInfoManager
      local inst = T and T.instance
      return inst ~= nil and inst:GetMasterRoleInfo() ~= nil
    end)
    return ok and ready == true
  end

  local function botInitFields()
    local raw = ''
    pcall(function() raw = tostring(E.SystemInfo.deviceUniqueIdentifier or '') end)
    if #raw < 8 then
      pcall(function() raw = tostring(E.PlayerPrefs.GetString('MEO.BOT.RawDev', '') or '') end)
      if #raw < 8 then
        raw = 'meo-device-' .. tostring(os.time() or 0) .. '-' .. tostring(math.floor((E.Time.realtimeSinceStartup or 0) * 1000)) .. '-' .. tostring(math.random(100000, 999999))
        pcall(function() E.PlayerPrefs.SetString('MEO.BOT.RawDev', raw); E.PlayerPrefs.Save() end)
      end
    end
    local norm = raw:lower():gsub('[^%w]', '')
    if #norm < 4 then norm = 'meo' .. raw end
    bot.rawDev = raw
    bot.deviceId = string.format('MEO-%08X%08X', fnv32('meo|' .. norm, 2166136261), fnv32('dev|' .. norm, 3735928559))
    local dn, model, osname
    pcall(function() dn = CS.UnityEngine.iOS.Device.name end)
    if not dn or tostring(dn) == '' then pcall(function() dn = E.SystemInfo.deviceName end) end
    if not dn or tostring(dn) == '' then pcall(function() dn = E.SystemInfo.deviceModel end) end
    pcall(function() model = E.SystemInfo.deviceModel end)
    pcall(function() osname = E.SystemInfo.operatingSystem end)
    bot.deviceName = clean(dn or 'iPhone', 60)
    bot.model = clean(model or 'iPhone', 40)
    bot.ios = clean(osname or 'iOS', 40)
  end

  local function integrityProblem()
    local sig = payloadSig()
    if sig ~= BOT_EXPECTED_SIG then return 'payload_checksum_mismatch:' .. tostring(sig) end
    local ok, id = pcall(function() return E.Application.identifier end)
    if ok and type(id) == 'string' and id ~= '' and id ~= 'com.garena.game.kgvn' then
      return 'app_identifier_mismatch:' .. clean(id, 60)
    end
    for _, k in ipairs({'frida', 'Frida', 'fridaGadget', 'fridaHooking', 'Interceptor', 'Substrate', 'MSHookFunction', 'objection'}) do
      if rawget(_G, k) ~= nil then return 'suspicious_global:' .. k end
    end
    return nil
  end

  local function ensureGateUI()
    if gate.root then return end
    local createdRoot
    local ok, err = pcall(function()
      local UI = E.UI
      local RT = E.RectTransform
      local root = E.GameObject('MeoBotGate', typeof(RT))
      createdRoot = root
      local cv = root:AddComponent(typeof(E.Canvas))
      cv.renderMode = E.RenderMode.ScreenSpaceOverlay
      cv.overrideSorting = true
      cv.sortingOrder = 35000
      local sc = root:AddComponent(typeof(UI.CanvasScaler))
      sc.uiScaleMode = UI.CanvasScaler.ScaleMode.ScaleWithScreenSize
      local ph = E.Screen.height > E.Screen.width
      sc.referenceResolution = ph and E.Vector2(680, 960) or E.Vector2(1100, 620)
      sc.matchWidthOrHeight = ph and 0 or 0.5
      root:AddComponent(typeof(UI.GraphicRaycaster))
      E.Object.DontDestroyOnLoad(root)
      local font = nil
      for _, nm in ipairs({'LegacyRuntime.ttf', 'Arial.ttf'}) do
        local ok2, f = pcall(E.Resources.GetBuiltinResource, typeof(E.Font), nm)
        if ok2 and f then font = f; break end
      end
      if not font then
        local ok2, arr = pcall(function() return E.Resources.FindObjectsOfTypeAll(typeof(E.Font)) end)
        if ok2 and arr and arr.Length > 0 then font = arr[0] end
      end
      if not font then error('no builtin font') end
      local function rect(name, parent, ax, ay, px, py, x, y, w, h)
        local o = E.GameObject(name, typeof(RT))
        local t = o:GetComponent(typeof(RT))
        t:SetParent(parent.transform, false)
        t.anchorMin = E.Vector2(ax, ay); t.anchorMax = E.Vector2(ax, ay)
        t.pivot = E.Vector2(px, py); t.anchoredPosition = E.Vector2(x, y); t.sizeDelta = E.Vector2(w, h)
        return o, t
      end
      local dim, dr = rect('Dim', root, .5, .5, .5, .5, 0, 0, 10, 10)
      dr.anchorMin = E.Vector2(0, 0); dr.anchorMax = E.Vector2(1, 1)
      dr.offsetMin = E.Vector2(0, 0); dr.offsetMax = E.Vector2(0, 0)
      local dimg = dim:AddComponent(typeof(UI.Image)); dimg.color = E.Color(.015, .02, .03, .90)
      local card = rect('Card', root, .5, .5, .5, .5, 0, 0, 600, 390)
      local cimg = card:AddComponent(typeof(UI.Image)); cimg.color = E.Color(.055, .065, .09, .99)
      local title = rect('Title', card, .5, .5, .5, .5, 0, 128, 560, 64)
      local tt = title:AddComponent(typeof(UI.Text))
      tt.font = font; tt.fontSize = 27; tt.color = E.Color(1, .76, .30, 1)
      tt.alignment = E.TextAnchor.MiddleCenter; tt.raycastTarget = false
      tt.text = 'MÈO V8.5 • BOT EDITION'
      local body = rect('Body', card, .5, .5, .5, .5, 0, 2, 540, 156)
      local bt = body:AddComponent(typeof(UI.Text))
      bt.font = font; bt.fontSize = 20; bt.color = E.Color(.92, .95, 1, 1)
      bt.alignment = E.TextAnchor.MiddleCenter; bt.raycastTarget = false; bt.text = ''
      pcall(function()
        tt.horizontalOverflow = E.HorizontalWrapMode.Wrap; tt.verticalOverflow = E.VerticalWrapMode.Overflow
        bt.horizontalOverflow = E.HorizontalWrapMode.Wrap; bt.verticalOverflow = E.VerticalWrapMode.Overflow
      end)
      local btn = rect('TelegramButton', card, .5, .5, .5, .5, 0, -138, 370, 54)
      local bimg = btn:AddComponent(typeof(UI.Image)); bimg.color = E.Color(.10, .55, .83, 1)
      local b = btn:AddComponent(typeof(UI.Button)); b.targetGraphic = bimg
      local function openTelegram() pcall(function() E.Application.OpenURL(BOT_URL) end) end
      local act
      local okAct, made = pcall(function() return E.Events.UnityAction(openTelegram) end)
      if okAct and made then act = made else act = openTelegram end
      b.onClick:AddListener(act)
      local lbl = rect('Label', btn, .5, .5, .5, .5, 0, 0, 350, 50)
      local lt = lbl:AddComponent(typeof(UI.Text))
      lt.font = font; lt.fontSize = 19; lt.color = E.Color(1, 1, 1, 1)
      lt.alignment = E.TextAnchor.MiddleCenter; lt.raycastTarget = false; lt.text = 'Telegram: @tony2027usa'
      gate.root = root; gate.title = tt; gate.body = bt
    end)
    if not ok then
      gate.root = nil; gate.title = nil; gate.body = nil
      if createdRoot then pcall(function() E.Object.Destroy(createdRoot) end) end
      log('bot gate ui error: ' .. tostring(err))
      pcall(function() E.Debug.LogError('[MEO_BOT] gate ui error: ' .. tostring(err)) end)
    else
      log('bot gate ui ready')
    end
  end

  local function showGate(kind)
    log('bot gate=' .. tostring(kind) .. ' device=' .. tostring(bot.deviceId))
    ensureGateUI()
    if not gate.root then return end
    pcall(function() gate.root:SetActive(true) end)
    local who = 'Thiết bị: ' .. bot.deviceName .. '\n' .. bot.ios .. ' • ' .. bot.model .. '\nMã máy: ' .. bot.deviceId
    if kind == 'pending' then
      gate.title.text = 'ĐANG CHỜ QUẢN TRỊ VIÊN DUYỆT'
      gate.body.text = who .. '\n\nGửi mã máy cho @tony2027usa để được mở khóa.'
    elseif kind == 'banned' then
      gate.title.text = 'THIẾT BỊ ĐÃ BỊ KHÓA'
      gate.body.text = 'Hãy liên hệ admin để được hỗ trợ.\n\n' .. who .. '\n\nTelegram: @tony2027usa'
    elseif kind == 'tamper' then
      gate.title.text = 'PHÁT HIỆN CAN THIỆP TRÁI PHÉP'
      gate.body.text = 'Hãy liên hệ admin để được hỗ trợ.\n\n' .. who .. '\n\nTelegram: @tony2027usa'
    else
      gate.title.text = 'CHƯA KẾT NỐI ĐƯỢC MÁY CHỦ'
      gate.body.text = 'Kiểm tra mạng và thử lại...\n\n' .. who .. '\n\nTelegram: @tony2027usa'
    end
  end

  local function hideGate()
    if gate.root then pcall(function() gate.root:SetActive(false) end) end
  end

  local function closeReq()
    if bot.req then pcall(function() bot.req:Dispose() end) end
    bot.req = nil; bot.op = nil
  end

  local function post(path, fields)
    closeReq()
    local ok, err = pcall(function()
      local form = E.WWWForm()
      for k, v in pairs(fields) do form:AddField(k, tostring(v)) end
      local req = E.Networking.UnityWebRequest.Post((bot.apiBase or '') .. path, form)
      req.timeout = 12
      bot.req = req
      bot.op = req:SendWebRequest()
      bot.reqAt = E.Time.realtimeSinceStartup
    end)
    if not ok then
      errlog('bot post error: ' .. tostring(err))
      closeReq()
      return false
    end
    return true
  end

  local function reportTamper(reason, detail)
    if bot.token == '' or bot.reported[reason] then return end
    bot.reported[reason] = true
    pcall(function()
      local form = E.WWWForm()
      form:AddField('device_id', bot.deviceId); form:AddField('token', bot.token)
      form:AddField('reason', reason); form:AddField('detail', detail or '')
      local req = E.Networking.UnityWebRequest.Post((bot.apiBase or '') .. '/api/report', form)
      req.timeout = 10
      req:SendWebRequest()
      bot.fired[#bot.fired + 1] = req
      if #bot.fired > 3 then
        local old = table.remove(bot.fired, 1)
        pcall(function() old:Dispose() end)
      end
      log('bot tamper report sent: ' .. tostring(reason))
    end)
  end

  local function lockMenu(reason)
    if menuLocked then return end
    menuLocked = true
    log('bot LOCK menu: ' .. tostring(reason))
    pcall(function()
      local f = rawget(_G, '__MEO_BOT_LOCK')
      if type(f) == 'function' then f() end
    end)
    state.finished = true
    booted = true
    pcall(function() E.Application.Quit() end)
  end

  local function beginRegister()
    bot.phase = 'register'
    if not post('/api/register', {
      device_id = bot.deviceId, device_name = bot.deviceName,
      ios = bot.ios, model = bot.model, build = BOT_BUILD,
    }) then
      bot.phase = 'idle'; bot.nextAt = bot.now + 5; showGate('offline')
    end
  end

  local function beginStatus()
    if bot.token == '' then beginRegister(); return end
    bot.phase = 'status'
    if not post('/api/status', {device_id = bot.deviceId, token = bot.token}) then
      bot.phase = 'idle'; bot.nextAt = bot.now + 5
    end
  end

  local function handleStatus(st, now)
    if st == 'approved' and not bot.tamper then
      if not booted then
        hideGate()
        log('bot approved -> boot menu t=' .. tostring(now))
        local ok, err = pcall(boot)
        if not ok then log('bot boot call error: ' .. tostring(err)) end
      end
      bot.phase = 'idle'; bot.nextAt = now + 8
    elseif st == 'banned' then
      if booted then lockMenu('admin deleted device') end
      bot.approved = false; bot.phase = 'idle'; bot.nextAt = now + 8
      showGate('banned')
    elseif st == 'pending' or st == 'restored' or st == nil then
      if bot.tamper then showGate('tamper')
      elseif booted then lockMenu('admin restored to pending'); showGate('pending')
      else showGate('pending') end
      bot.approved = false; bot.phase = 'idle'; bot.nextAt = now + 5
    else
      bot.phase = 'idle'; bot.nextAt = now + 5
      if not booted then showGate('offline') end
    end
  end

  local function handleNetFailure(now, authFail)
    bot.phase = 'idle'; bot.nextAt = now + 5
    bot.apiBase = ''
    bot.discTry = 1
    if authFail then bot.token = ''; bot.nextAt = now + 1 end
    if not booted then showGate(bot.tamper and 'tamper' or 'offline') end
  end

  local function beginDiscovery()
    bot.phase = 'discover'
    closeReq()
    local sources = {BOT_DISCOVERY_URL, BOT_DISCOVERY_MIRROR}
    local idx = tonumber(bot.discTry) or 1
    if idx > #sources then
      idx = 1
      if BOT_FALLBACK_API ~= nil and BOT_FALLBACK_API ~= '' then
        bot.apiBase = BOT_FALLBACK_API
        bot.phase = 'idle'; bot.nextAt = bot.now
        log('bot discovery using baked fallback ' .. bot.apiBase)
        return
      end
    end
    bot.discTry = idx
    local source = sources[idx]
    local ok, err = pcall(function()
      local url = source .. '?t=' .. tostring(os.time() or 0)
      local req = E.Networking.UnityWebRequest.Get(url)
      req.timeout = 12
      bot.req = req
      bot.op = req:SendWebRequest()
      bot.reqAt = E.Time.realtimeSinceStartup
    end)
    if not ok then
      errlog('bot discovery start error: ' .. tostring(err))
      closeReq(); bot.phase = 'idle'; bot.nextAt = bot.now + 5
      if not booted then showGate('offline') end
    end
  end

  local function processResponse(now)
    local code, text = 0, ''
    pcall(function()
      code = tonumber(bot.req.responseCode) or 0
      local dh = bot.req.downloadHandler
      text = (dh and dh.text) or ''
    end)
    local phase = bot.phase
    closeReq()
    if phase == 'discover' then
      local url = tostring(text or ''):match('^%s*(https://[^%s]+)%s*$')
      if code == 200 and url then
        bot.apiBase = url
        log('bot discovery ok ' .. url)
        bot.phase = 'idle'; bot.nextAt = now
      else
        errlog('bot discovery fail try=' .. tostring(bot.discTry) .. ' code=' .. tostring(code))
        bot.apiBase = ''; bot.phase = 'idle'; bot.nextAt = now + 1
        bot.discTry = (tonumber(bot.discTry) or 1) + 1
        if not booted then showGate('offline') end
      end
      return
    end
    if code == 200 and text:find('"ok"%s*:%s*true') then
      local st = jsonStr(text, 'status')
      local tk = jsonStr(text, 'token')
      if tk and #tk > 0 then bot.token = tk end
      if bot.tamper and bot.token ~= '' then reportTamper('client_tamper', bot.tamper) end
      if phase == 'register' then log('bot register ok status=' .. tostring(st) .. ' device=' .. bot.deviceId) end
      if bot.tamper then
        bot.phase = 'idle'; bot.nextAt = now + 8
        showGate('tamper')
      else
        handleStatus(st, now)
      end
    else
      log('bot http fail phase=' .. tostring(phase) .. ' code=' .. tostring(code))
      handleNetFailure(now, phase == 'status' and code == 403)
    end
  end

  local function botStep(now)
    bot.now = now
    if bot.tamper and not booted then showGate('tamper') end
    if bot.phase == 'discover' or bot.phase == 'register' or bot.phase == 'status' then
      if bot.op and bot.op.isDone then
        processResponse(now)
      elseif now - (bot.reqAt or now) > 15 then
        log('bot request timeout phase=' .. tostring(bot.phase))
        closeReq(); handleNetFailure(now, false)
      end
      return
    end
    if now < (bot.nextAt or 0) then return end
    if (bot.apiBase or '') == '' then beginDiscovery(); return end
    if bot.tamper then
      showGate('tamper')
      if bot.token == '' then beginRegister() elseif not bot.reported.client_tamper then
        reportTamper('client_tamper', bot.tamper)
      end
      bot.nextAt = now + 8
      if bot.token ~= '' then
        -- Poll status only if the server has already given us a token.
        bot.phase = 'status'
        if not post('/api/status', {device_id = bot.deviceId, token = bot.token}) then
          bot.phase = 'idle'; bot.nextAt = now + 8
        end
      end
      return
    end
    if bot.token == '' then beginRegister() else beginStatus() end
  end

  local lastTickErr
  local function tick()
    local now = tonumber(E.Time.realtimeSinceStartup) or 0
    bot.now = now
    if not bot.gateOpen then
      local core = rawget(_G, 'VitduckCheckToR15')
      local ready = gameReady()
      if not core and not ready then
        if now - (bot.lastWaitLog or -100) >= 2 then
          bot.lastWaitLog = now
          log('waiting t=' .. tostring(now) .. ' core=false ready=false')
        end
        return
      end
      bot.gateOpen = true
      log('gate open t=' .. tostring(now) .. ' core=' .. tostring(core ~= nil) .. ' ready=' .. tostring(ready))
      botInitFields()
      local prob = integrityProblem()
      if prob then bot.tamper = prob; log('bot tamper: ' .. tostring(prob)) end
      bot.nextAt = now
    end
    local ok, err = pcall(botStep, now)
    if not ok then
      if err ~= lastTickErr then lastTickErr = err; log('bot tick error: ' .. tostring(err)) end
    end
  end

  local hooked = pcall(function() E.Canvas.willRenderCanvases('+', tick) end)
  if not hooked then pcall(function() E.Application.onBeforeRender('+', tick) end) end
  log('boot armed t=' .. tostring(started) .. ' core=' .. tostring(rawget(_G, 'VitduckCheckToR15') ~= nil))
end

local function finished(...)
  diag('original module returned')
  local ok, err = pcall(scheduleFix104)
  if not ok then diag('startup error: ' .. tostring(err)) end
  return ...
end
return finished(original(...))
--