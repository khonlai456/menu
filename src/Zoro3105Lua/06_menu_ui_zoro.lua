-- ============================================================================
-- ZORO 3105 • V2 (No-Auth) — Module 06: Unity IMGUI Menu UI
-- Dark-emerald & gold ZORO 3105 theme, 5 full tabs, draggable pill & window.
-- ============================================================================

local ZORO_UI = rawget(_G, 'ZORO_UI') or {}
if ZORO_UI.initialized == nil then ZORO_UI.initialized = false end
if ZORO_UI.statusMsg == nil then ZORO_UI.statusMsg = 'ZORO 3105 • Đã kích hoạt' end
if ZORO_UI.reportLines == nil then ZORO_UI.reportLines = {} end
if ZORO_UI.reportScroll == nil then ZORO_UI.reportScroll = nil end
rawset(_G, 'ZORO_UI', ZORO_UI)

local TABS = {
  'Hackmap & Cam',
  'AIM & Auto',
  'Skin & Ngoại Trang',
  'Bảo Mật & Tố Cáo',
  'Bypass & Hệ Thống',
  'Âm Nhạc',
}

local AIM_TARGET_MODES = {
  [0] = 'Máu Thấp',
  [1] = 'Gần Nhất',
  [2] = 'Sát Thương Cao',
}

local SOLDIER_PRESETS = {
  [0] = 'Mặc Định',
  [1] = 'Conan',
  [2] = 'Cinnamon',
  [3] = 'Goblin',
  [4] = 'Titan',
  [5] = 'Turbo',
}

-- Drag state for floating pill and main window
local dragState = {
  pillActive = false,
  pillMoved  = false,
  pillStartX = 0,
  pillStartY = 0,
  pillOrigX  = 20,
  pillOrigY  = 120,

  winActive  = false,
  winStartX  = 0,
  winStartY  = 0,
  winOrigX   = 165,
  winOrigY   = 90,
}

-- Cached textures & GUIStyles (built once, recreated if Unity GC clears them)
local theme = { ready = false }

local function safeUE()
  local ok, ue = pcall(function()
    return CS and CS.UnityEngine
  end)
  if ok and ue ~= nil then return ue end
  return nil
end

local function makeColor(UE, r, g, b, a)
  local ok, col = pcall(function()
    return UE.Color(r, g, b, a)
  end)
  return ok and col or nil
end

local function makeSolidTex(UE, r, g, b, a)
  local ok, tex = pcall(function()
    local t = UE.Texture2D(1, 1)
    t:SetPixel(0, 0, UE.Color(r, g, b, a))
    t:Apply()
    return t
  end)
  return ok and tex or nil
end

local function makeBorderTex(UE, fillR, fillG, fillB, fillA, brdR, brdG, brdB, brdA)
  local ok, tex = pcall(function()
    local sz = 8
    local t = UE.Texture2D(sz, sz)
    local fill = UE.Color(fillR, fillG, fillB, fillA)
    local brd  = UE.Color(brdR, brdG, brdB, brdA)
    for y = 0, sz - 1 do
      for x = 0, sz - 1 do
        local isEdge = (x == 0 or y == 0 or x == sz - 1 or y == sz - 1)
        t:SetPixel(x, y, isEdge and brd or fill)
      end
    end
    t:Apply()
    return t
  end)
  return ok and tex or nil
end

local function makeStyle(UE, bgTex, hoverTex, activeTex, textCol, fontSize, fontStyle, align, wordWrap)
  local ok, st = pcall(function()
    local s = UE.GUIStyle()
    if bgTex then
      s.normal.background = bgTex
      s.hover.background  = hoverTex or bgTex
      s.active.background = activeTex or hoverTex or bgTex
    end
    if textCol then
      s.normal.textColor = textCol
      s.hover.textColor  = textCol
      s.active.textColor = textCol
    end
    s.fontSize  = fontSize or 13
    s.alignment = align or UE.TextAnchor.MiddleCenter
    s.wordWrap  = wordWrap == true
    if fontStyle then s.fontStyle = fontStyle end
    return s
  end)
  return ok and st or nil
end

local function ensureTheme(UE)
  if theme.ready and theme.texBg ~= nil then
    local ok, valid = pcall(function() return theme.texBg.width > 0 end)
    if ok and valid then return true end
  end

  local built = pcall(function()
    theme.texBg        = makeSolidTex(UE, 0.04, 0.11, 0.09, 0.96)
    theme.texHeader    = makeSolidTex(UE, 0.03, 0.08, 0.06, 0.99)
    theme.texCard      = makeBorderTex(UE, 0.05, 0.14, 0.11, 0.95, 0.14, 0.36, 0.27, 0.85)
    theme.texGold      = makeSolidTex(UE, 0.85, 0.68, 0.22, 1.00)
    theme.texGoldDim   = makeSolidTex(UE, 0.45, 0.36, 0.12, 0.80)
    theme.texTabOn     = makeBorderTex(UE, 0.09, 0.38, 0.26, 1.00, 0.85, 0.68, 0.22, 1.00)
    theme.texTabOff    = makeBorderTex(UE, 0.05, 0.14, 0.11, 0.95, 0.16, 0.34, 0.27, 0.80)
    theme.texBtnOn     = makeBorderTex(UE, 0.09, 0.42, 0.28, 1.00, 0.85, 0.68, 0.22, 0.95)
    theme.texBtnOff    = makeBorderTex(UE, 0.07, 0.17, 0.14, 0.95, 0.20, 0.36, 0.30, 0.75)
    theme.texBtnHover  = makeBorderTex(UE, 0.11, 0.25, 0.20, 0.98, 0.85, 0.68, 0.22, 0.90)
    theme.texAction    = makeBorderTex(UE, 0.12, 0.30, 0.22, 0.98, 0.85, 0.68, 0.22, 1.00)
    theme.texClose     = makeBorderTex(UE, 0.46, 0.13, 0.13, 0.96, 0.85, 0.35, 0.30, 0.95)
    theme.texPill      = makeBorderTex(UE, 0.04, 0.14, 0.11, 0.95, 0.85, 0.68, 0.22, 1.00)
    theme.texScrollBg  = makeBorderTex(UE, 0.03, 0.08, 0.07, 0.98, 0.20, 0.40, 0.31, 0.85)

    local colGold   = makeColor(UE, 0.95, 0.80, 0.35, 1.00)
    local colWhite  = makeColor(UE, 0.93, 0.97, 0.95, 1.00)
    local colMuted  = makeColor(UE, 0.68, 0.80, 0.75, 1.00)
    local colMint   = makeColor(UE, 0.42, 0.95, 0.68, 1.00)

    local bold = UE.FontStyle and UE.FontStyle.Bold or nil
    local left = UE.TextAnchor and UE.TextAnchor.MiddleLeft or nil
    local topLeft = UE.TextAnchor and UE.TextAnchor.UpperLeft or left
    local center = UE.TextAnchor and UE.TextAnchor.MiddleCenter or nil

    theme.stTitle    = makeStyle(UE, nil, nil, nil, colGold,  15, bold, left, false)
    theme.stSub      = makeStyle(UE, nil, nil, nil, colMint,  11, nil,  left, false)
    theme.stSection  = makeStyle(UE, nil, nil, nil, colGold,  12, bold, left, false)
    theme.stLabel    = makeStyle(UE, nil, nil, nil, colWhite, 13, nil,  left, true)
    theme.stMuted    = makeStyle(UE, nil, nil, nil, colMuted, 11, nil,  left, true)
    theme.stTabOn    = makeStyle(UE, theme.texTabOn,  theme.texTabOn,  theme.texTabOn,  colGold,  12, bold, center, false)
    theme.stTabOff   = makeStyle(UE, theme.texTabOff, theme.texBtnHover, theme.texTabOn, colMuted, 12, nil,  center, false)
    theme.stBtnOn    = makeStyle(UE, theme.texBtnOn,  theme.texBtnOn,  theme.texBtnHover, colWhite, 13, bold, left, false)
    theme.stBtnOff   = makeStyle(UE, theme.texBtnOff, theme.texBtnHover, theme.texBtnOn,  colMuted, 13, nil,  left, false)
    theme.stChipOn   = makeStyle(UE, theme.texBtnOn,  theme.texBtnOn,  theme.texBtnHover, colGold,  12, bold, center, false)
    theme.stChipOff  = makeStyle(UE, theme.texBtnOff, theme.texBtnHover, theme.texBtnOn,  colMuted, 12, nil,  center, false)
    theme.stAction   = makeStyle(UE, theme.texAction, theme.texBtnOn,  theme.texTabOn,  colGold,  13, bold, center, false)
    theme.stClose    = makeStyle(UE, theme.texClose,  theme.texClose,  theme.texClose,  colWhite, 13, bold, center, false)
    theme.stPill     = makeStyle(UE, theme.texPill,   theme.texBtnHover, theme.texTabOn, colGold, 13, bold, center, false)
    theme.stReport   = makeStyle(UE, nil, nil, nil, colWhite, 12, nil, topLeft, true)

    if theme.stBtnOn and UE.RectOffset then
      theme.stBtnOn.padding  = UE.RectOffset(12, 10, 0, 0)
      theme.stBtnOff.padding = UE.RectOffset(12, 10, 0, 0)
    end
    theme.ready = true
  end)

  return built and theme.ready
end

local function drawRect(UE, x, y, w, h, tex)
  if not tex then return end
  UE.GUI.DrawTexture(UE.Rect(x, y, w, h), tex)
end

local function drawBorderedPanel(UE, x, y, w, h, bgTex, borderTex)
  drawRect(UE, x, y, w, h, bgTex)
  if borderTex then
    drawRect(UE, x, y, w, 1, borderTex)
    drawRect(UE, x, y + h - 1, w, 1, borderTex)
    drawRect(UE, x, y, 1, h, borderTex)
    drawRect(UE, x + w - 1, y, 1, h, borderTex)
  end
end

local function saveCfg()
  local cfg = rawget(_G, 'ZORO_CFG')
  if cfg and type(cfg.save) == 'function' then
    cfg.save()
  end
end

local function drawToggle(UE, x, y, w, h, label, value, onChanged)
  local prefix = value and '● [BẬT]  ' or '○ [TẮT]  '
  local style = value and theme.stBtnOn or theme.stBtnOff
  local clicked = false
  if style then
    clicked = UE.GUI.Button(UE.Rect(x, y, w, h), prefix .. label, style)
  else
    clicked = UE.GUI.Button(UE.Rect(x, y, w, h), prefix .. label)
  end
  if clicked then
    onChanged(not value)
    saveCfg()
  end
end

local function drawChip(UE, x, y, w, h, label, selected, onClick)
  local style = selected and theme.stChipOn or theme.stChipOff
  local clicked = false
  if style then
    clicked = UE.GUI.Button(UE.Rect(x, y, w, h), label, style)
  else
    clicked = UE.GUI.Button(UE.Rect(x, y, w, h), (selected and '▸ ' or '') .. label)
  end
  if clicked then
    onClick()
    saveCfg()
  end
end

local function appendReportLine(line)
  table.insert(ZORO_UI.reportLines, 1, line)
  if #ZORO_UI.reportLines > 50 then
    table.remove(ZORO_UI.reportLines)
  end
end

local function formatPollResult(raw)
  local s = tostring(raw or '')
  if s == '' then
    return 'Chưa có dữ liệu từ __y38_cm_poll().'
  end

  -- Parse structured records from 05_complaint_check.lua: R|uid|name|... or B|uid|name|...
  if string.sub(s, 1, 2) == 'R|' or string.sub(s, 1, 2) == 'B|' then
    local out = {}
    for line in string.gmatch(s .. '\n', '(.-)\n') do
      if line ~= '' then
        local f = {}
        for part in string.gmatch(line .. '|', '(.-)|') do
          f[#f + 1] = part
        end
        local tag    = (f[1] == 'B') and '[Gốc]' or '[MỚI]'
        local rname  = f[3] or f[2] or 'Không rõ'
        local reason = (f[9] and f[9] ~= '') and f[9] or (f[7] or 'Không rõ')
        local res    = f[8] or ''
        local formatted = string.format('%s %s • Lý do: %s (%s)', tag, rname, reason, res)
        out[#out + 1] = formatted
        appendReportLine(formatted)
      end
    end
    return (#out > 0) and out[1] or s
  end

  if string.find(s, '^#|soito|empty') then
    return 'Ngoài trận / chưa có danh sách người chơi.'
  elseif string.find(s, '^#|soito|baseline_ready') then
    local cnt = string.match(s, 'count=(%d+)') or '0'
    local msg = 'Đã tạo mốc ban đầu (' .. cnt .. ' người chơi).'
    appendReportLine(msg)
    return msg
  elseif string.find(s, '^#|soito|account_ready') then
    local uid = string.match(s, 'uid=([^|]+)') or '?'
    return 'Sẵn sàng quét tài khoản UID ' .. uid
  elseif string.find(s, '^#|soito|cooldown') then
    return 'Đang chờ lượt quét tiếp theo...'
  elseif string.find(s, '^#|soito|q=') then
    local cnt = string.match(s, 'cnt=(%d+)') or '0'
    return 'Đang quét ' .. cnt .. ' người chơi trong trận...'
  end

  return s
end

local function handleDrag(UE, cfg, pillRect, headerRect, winW, winH, pillW, pillH)
  local ok, ev = pcall(function() return UE.Event.current end)
  if not ok or ev == nil then return false end

  local evType = ev.type
  local mPos = ev.mousePosition
  if not mPos then return false end
  local mx, my = mPos.x, mPos.y

  local sw = (UE.Screen and UE.Screen.width) or 1280
  local sh = (UE.Screen and UE.Screen.height) or 720

  local EventType = UE.EventType
  if not EventType then return false end

  -- Floating Pill Drag
  if evType == EventType.MouseDown and ev.button == 0 then
    if mx >= pillRect.x and mx <= pillRect.x + pillRect.w and my >= pillRect.y and my <= pillRect.y + pillRect.h then
      dragState.pillActive = true
      dragState.pillMoved  = false
      dragState.pillStartX = mx
      dragState.pillStartY = my
      dragState.pillOrigX  = cfg.pillPosX
      dragState.pillOrigY  = cfg.pillPosY
    elseif cfg.menuOpen and mx >= headerRect.x and mx <= headerRect.x + headerRect.w and my >= headerRect.y and my <= headerRect.y + headerRect.h then
      dragState.winActive = true
      dragState.winStartX = mx
      dragState.winStartY = my
      dragState.winOrigX  = cfg.menuPosX
      dragState.winOrigY  = cfg.menuPosY
    end
  elseif evType == EventType.MouseDrag then
    if dragState.pillActive then
      local dx = mx - dragState.pillStartX
      local dy = my - dragState.pillStartY
      if math.abs(dx) > 5 or math.abs(dy) > 5 then
        dragState.pillMoved = true
      end
      cfg.pillPosX = math.max(4, math.min(sw - pillW - 4, dragState.pillOrigX + dx))
      cfg.pillPosY = math.max(4, math.min(sh - pillH - 4, dragState.pillOrigY + dy))
      ev:Use()
    elseif dragState.winActive then
      local dx = mx - dragState.winStartX
      local dy = my - dragState.winStartY
      cfg.menuPosX = math.max(4, math.min(sw - winW - 4, dragState.winOrigX + dx))
      cfg.menuPosY = math.max(4, math.min(sh - winH - 4, dragState.winOrigY + dy))
      ev:Use()
    end
  elseif evType == EventType.MouseUp then
    local wasMoved = dragState.pillMoved
    if dragState.pillActive or dragState.winActive then
      if dragState.pillMoved or dragState.winActive then
        saveCfg()
      end
      dragState.pillActive = false
      dragState.winActive  = false
      dragState.pillMoved  = false
      return wasMoved
    end
  end

  return false
end

local function renderTab1(UE, cfg, x, y, rowW)
  UE.GUI.Label(UE.Rect(x, y, rowW, 20), 'HIỂN THỊ BẢN ĐỒ & CAMERA', theme.stSection)
  drawToggle(UE, x, y + 24, rowW, 34, 'Hackmap (Hiện địch trên bản đồ)', cfg.hackmap, function(v)
    cfg.hackmap = v
  end)

  local zoomLabel = string.format('Cam Xa (Zoom: %.2fx)', tonumber(cfg.camZoomRate) or 1.35)
  drawToggle(UE, x, y + 66, rowW, 34, zoomLabel, cfg.camZoomEnabled, function(v)
    cfg.camZoomEnabled = v
  end)

  UE.GUI.Label(UE.Rect(x, y + 110, rowW, 20), 'Điều chỉnh mức Zoom (1.00x – 2.50x):', theme.stMuted)
  local okSlider, newRate = pcall(function()
    return UE.GUI.HorizontalSlider(UE.Rect(x, y + 134, rowW, 22), cfg.camZoomRate or 1.35, 1.00, 2.50)
  end)
  if okSlider and type(newRate) == 'number' and math.abs(newRate - (cfg.camZoomRate or 1.35)) > 0.005 then
    cfg.camZoomRate = math.floor(newRate * 100 + 0.5) / 100
    saveCfg()
  end

  local btnW = (rowW - 16) / 3
  if UE.GUI.Button(UE.Rect(x, y + 164, btnW, 32), 'Cam -0.10x', theme.stAction) then
    cfg.camZoomRate = math.max(1.00, math.floor(((cfg.camZoomRate or 1.35) - 0.10) * 100 + 0.5) / 100)
    saveCfg()
  end
  if UE.GUI.Button(UE.Rect(x + btnW + 8, y + 164, btnW, 32), 'Mặc định 1.35x', theme.stAction) then
    cfg.camZoomRate = 1.35
    saveCfg()
  end
  if UE.GUI.Button(UE.Rect(x + (btnW + 8) * 2, y + 164, btnW, 32), 'Cam +0.10x', theme.stAction) then
    cfg.camZoomRate = math.min(2.50, math.floor(((cfg.camZoomRate or 1.35) + 0.10) * 100 + 0.5) / 100)
    saveCfg()
  end
end

local function renderTab2(UE, cfg, x, y, rowW)
  local halfW = (rowW - 8) / 2
  drawToggle(UE, x, y, halfW, 34, 'Bật AIM Chiêu Thức', cfg.aimEnabled, function(v) cfg.aimEnabled = v end)
  drawToggle(UE, x + halfW + 8, y, halfW, 34, 'Nút AIM Nhanh', cfg.aimQuickBtn, function(v) cfg.aimQuickBtn = v end)

  drawToggle(UE, x, y + 42, rowW, 34, 'Đường Kẻ Dự Đoán AIM', cfg.aimDrawLine, function(v) cfg.aimDrawLine = v end)

  UE.GUI.Label(UE.Rect(x, y + 84, rowW, 20), 'Mục Tiêu AIM:', theme.stSection)
  local chipW = (rowW - 16) / 3
  for mode = 0, 2 do
    drawChip(UE, x + mode * (chipW + 8), y + 106, chipW, 32, AIM_TARGET_MODES[mode], cfg.aimTargetMode == mode, function()
      cfg.aimTargetMode = mode
    end)
  end

  UE.GUI.Label(UE.Rect(x, y + 148, rowW, 20), 'TỰ ĐỘNG TRONG TRẬN', theme.stSection)
  drawToggle(UE, x, y + 170, halfW, 34, 'Auto Trừng Trị Rừng', cfg.autoSmite, function(v) cfg.autoSmite = v end)
  drawToggle(UE, x + halfW + 8, y + 170, halfW, 34, 'Auto Mua Đồ', cfg.autoBuy, function(v) cfg.autoBuy = v end)
end

local function renderTab3(UE, cfg, x, y, rowW)
  drawToggle(UE, x, y, rowW, 34, 'Unlock Skin & Thức Tỉnh', cfg.unlockSkin, function(v) cfg.unlockSkin = v end)
  drawToggle(UE, x, y + 40, rowW, 34, 'Ẩn Skin Cuối Trận', cfg.hideSettleSkin, function(v) cfg.hideSettleSkin = v end)
  drawToggle(UE, x, y + 80, rowW, 34, 'Mod Thông Báo Hạ (KillNotify3D)', cfg.killNotifyMod, function(v) cfg.killNotifyMod = v end)
  drawToggle(UE, x, y + 120, rowW, 34, 'Mod Skin Lính', cfg.soldierSkinOn, function(v) cfg.soldierSkinOn = v end)

  UE.GUI.Label(UE.Rect(x, y + 160, rowW, 20), 'Preset Skin Lính:', theme.stSection)
  local chipW = (rowW - 16) / 3
  for idx = 0, 5 do
    local col = idx % 3
    local row = math.floor(idx / 3)
    drawChip(
      UE,
      x + col * (chipW + 8),
      y + 182 + row * 34,
      chipW,
      30,
      SOLDIER_PRESETS[idx],
      cfg.soldierSkinId == idx,
      function()
        cfg.soldierSkinId = idx
        cfg.soldierSkinOn = (idx ~= 0)
      end
    )
  end
end

local function renderTab4(UE, cfg, x, y, rowW)
  drawToggle(UE, x, y, rowW, 34, 'Tự quét tố cáo', cfg.autoScanReport, function(v) cfg.autoScanReport = v end)

  if UE.GUI.Button(UE.Rect(x, y + 42, rowW, 34), 'Kiểm Tra Tố Cáo Ngay', theme.stAction) then
    local fn = rawget(_G, '__y38_cm_poll')
    if type(fn) == 'function' then
      local ok, res = pcall(fn)
      ZORO_UI.statusMsg = ok and formatPollResult(res) or ('Lỗi quét: ' .. tostring(res))
    else
      ZORO_UI.statusMsg = 'Chưa vào sảnh / không có dữ liệu'
    end
  end

  UE.GUI.Label(UE.Rect(x, y + 84, rowW, 20), 'Trạng thái: ' .. tostring(ZORO_UI.statusMsg), theme.stSub)

  local boxY = y + 108
  local boxH = 148
  UE.GUI.Label(UE.Rect(x, boxY, rowW, 20), 'Lịch Sử Tố Cáo (' .. tostring(#ZORO_UI.reportLines) .. '):', theme.stSection)
  local scrollRect = UE.Rect(x, boxY + 22, rowW, boxH - 22)
  drawBorderedPanel(UE, scrollRect.x, scrollRect.y, scrollRect.width, scrollRect.height, theme.texScrollBg, theme.texGoldDim)

  local textBody = (#ZORO_UI.reportLines > 0)
    and table.concat(ZORO_UI.reportLines, '\n')
    or 'Chưa phát hiện lượt tố cáo mới trong phiên.'
  local contentH = math.max(scrollRect.height - 8, (#ZORO_UI.reportLines + 1) * 20)

  pcall(function()
    local curScroll = ZORO_UI.reportScroll or UE.Vector2(0, 0)
    ZORO_UI.reportScroll = UE.GUI.BeginScrollView(
      scrollRect,
      curScroll,
      UE.Rect(0, 0, rowW - 22, contentH)
    )
    UE.GUI.Label(UE.Rect(8, 6, rowW - 30, contentH - 8), textBody, theme.stReport)
    UE.GUI.EndScrollView()
  end)
end

local function renderTab5(UE, cfg, x, y, rowW)
  UE.GUI.Label(UE.Rect(x, y, rowW, 20), 'BẢO VỆ & BYPASS HỆ THỐNG', theme.stSection)
  drawToggle(UE, x, y + 24, rowW, 34, 'Bypass CBattleResourceCheckSystem', cfg.bypassResource, function(v)
    cfg.bypassResource = v
  end)
  drawToggle(UE, x, y + 66, rowW, 34, 'Bypass Privacy / Host Profile', cfg.bypassPrivacy, function(v)
    cfg.bypassPrivacy = v
  end)

  if UE.GUI.Button(UE.Rect(x, y + 116, rowW, 36), 'Đặt lại mặc định ZORO 3105', theme.stAction) then
    if type(cfg.reset) == 'function' then
      cfg.reset()
    end
    ZORO_UI.statusMsg = 'Đã đặt lại mặc định ZORO 3105'
  end

  drawBorderedPanel(UE, x, y + 166, rowW, 66, theme.texCard, nil)
  UE.GUI.Label(UE.Rect(x + 12, y + 174, rowW - 24, 22), 'ZORO 3105 • Đã kích hoạt', theme.stSub)
  UE.GUI.Label(UE.Rect(x + 12, y + 198, rowW - 24, 22), 'Không cần kích hoạt key ngoài • ' .. tostring(cfg.version or '3105-V2-LUA'), theme.stMuted)
end

function ZORO_UI.onGUI()
  -- Draw AIM prediction line & quick button overlay even when menu is closed
  local aim = rawget(_G, 'ZORO_AIM')
  if aim and type(aim.drawOverlay) == 'function' then
    pcall(aim.drawOverlay)
  end

  local cfg = rawget(_G, 'ZORO_CFG')
  if not cfg then return end

  local UE = safeUE()
  if not UE or not UE.GUI or not UE.Rect then return end

  pcall(function()
    ensureTheme(UE)

    local sw = (UE.Screen and UE.Screen.width) or 1280
    local sh = (UE.Screen and UE.Screen.height) or 720
    local winW, winH = 540, 396
    local pillW, pillH = 148, 38

    cfg.pillPosX = math.max(4, math.min(sw - pillW - 4, tonumber(cfg.pillPosX) or 20))
    cfg.pillPosY = math.max(4, math.min(sh - pillH - 4, tonumber(cfg.pillPosY) or 120))
    cfg.menuPosX = math.max(4, math.min(sw - winW - 4, tonumber(cfg.menuPosX) or 165))
    cfg.menuPosY = math.max(4, math.min(sh - winH - 4, tonumber(cfg.menuPosY) or 90))

    local pillRect = { x = cfg.pillPosX, y = cfg.pillPosY, w = pillW, h = pillH }
    local headerRect = { x = cfg.menuPosX, y = cfg.menuPosY, w = winW - 42, h = 48 }
    local suppressPillClick = handleDrag(UE, cfg, pillRect, headerRect, winW, winH, pillW, pillH)

    -- Draggable floating ZORO toggle button
    local pillLabel = cfg.menuOpen and '◆ ZORO 3105 (Ẩn)' or '◆ ZORO 3105'
    if UE.GUI.Button(UE.Rect(cfg.pillPosX, cfg.pillPosY, pillW, pillH), pillLabel, theme.stPill) then
      if not suppressPillClick then
        cfg.menuOpen = not cfg.menuOpen
        saveCfg()
      end
    end

    if not cfg.menuOpen then return end

    local wx, wy = cfg.menuPosX, cfg.menuPosY
    drawBorderedPanel(UE, wx, wy, winW, winH, theme.texBg, theme.texGold)

    -- Header bar
    drawRect(UE, wx + 1, wy + 1, winW - 2, 48, theme.texHeader)
    drawRect(UE, wx + 1, wy + 49, winW - 2, 1, theme.texGoldDim)
    UE.GUI.Label(UE.Rect(wx + 14, wy + 5, winW - 180, 22), 'ZORO 3105 • Patch ' .. tostring(cfg.patch or '1.64.1'), theme.stTitle)
    UE.GUI.Label(UE.Rect(wx + 14, wy + 25, winW - 180, 18), 'ZORO 3105 • Đã kích hoạt  •  Không cần kích hoạt key ngoài', theme.stSub)

    if UE.GUI.Button(UE.Rect(wx + winW - 38, wy + 9, 28, 28), '✕', theme.stClose) then
      cfg.menuOpen = false
      saveCfg()
    end

    -- 5-Tab Bar
    local tabPad = 10
    local tabGap = 4
    local tabW = (winW - tabPad * 2 - tabGap * (#TABS - 1)) / #TABS
    for i, title in ipairs(TABS) do
      local tx = wx + tabPad + (i - 1) * (tabW + tabGap)
      local isSel = (cfg.activeTab == i)
      local st = isSel and theme.stTabOn or theme.stTabOff
      if UE.GUI.Button(UE.Rect(tx, wy + 58, tabW, 30), title, st) then
        cfg.activeTab = i
        saveCfg()
      end
    end

    -- Content body
    local cx = wx + 14
    local cy = wy + 98
    local cw = winW - 28
    local ch = winH - 112
    drawBorderedPanel(UE, cx - 4, cy - 4, cw + 8, ch + 8, theme.texCard, nil)

    if cfg.activeTab == 1 then
      renderTab1(UE, cfg, cx + 4, cy + 4, cw - 8)
    elseif cfg.activeTab == 2 then
      renderTab2(UE, cfg, cx + 4, cy + 4, cw - 8)
    elseif cfg.activeTab == 3 then
      renderTab3(UE, cfg, cx + 4, cy + 4, cw - 8)
    elseif cfg.activeTab == 4 then
      renderTab4(UE, cfg, cx + 4, cy + 4, cw - 8)
    elseif cfg.activeTab == 5 then
      renderTab5(UE, cfg, cx + 4, cy + 4, cw - 8)
    elseif cfg.activeTab == 6 then
      local M = rawget(_G, 'ZORO_MUSIC')
      if not M then
        UE.GUI.Label(UE.Rect(cx + 8, cy + 12, cw - 16, 26), 'Module Y38PaovMusicPlayer chưa sẵn sàng', theme.stLabel)
      else
        UE.GUI.Label(UE.Rect(cx + 4, cy + 4, cw - 8, 20), 'TRÌNH PHÁT NHẠC ZORO 3105 (SOUNDCLOUD)', theme.stSection)
        M.query = UE.GUI.TextField(UE.Rect(cx + 4, cy + 28, cw - 104, 28), tostring(M.query or ''), theme.stCard)
        if UE.GUI.Button(UE.Rect(cx + cw - 92, cy + 28, 88, 28), M.isSearching and 'Đang tìm...' or 'Tìm', theme.stBtn) then
          M.search(M.query)
        end

        UE.GUI.Label(UE.Rect(cx + 4, cy + 62, cw - 8, 20), tostring(M.status or ''), theme.stSub)

        local ctlW = (cw - 20) / 4
        if UE.GUI.Button(UE.Rect(cx + 4, cy + 86, ctlW, 26), M.isPlaying and 'Tạm dừng' or 'Phát tiếp', theme.stBtn) then
          M.togglePause()
        end
        if UE.GUI.Button(UE.Rect(cx + 8 + ctlW, cy + 86, ctlW, 26), 'Dừng', theme.stBtn) then
          M.stop()
        end
        if UE.GUI.Button(UE.Rect(cx + 12 + ctlW * 2, cy + 86, ctlW, 26), 'Âm -10%', theme.stBtn) then
          M.setVolume((M.volume or 0.7) - 0.1)
        end
        if UE.GUI.Button(UE.Rect(cx + 16 + ctlW * 3, cy + 86, ctlW, 26), 'Âm +10% (' .. math.floor((M.volume or 0.7) * 100) .. '%)', theme.stBtn) then
          M.setVolume((M.volume or 0.7) + 0.1)
        end

        local list = (#(M.tracks or {}) > 0) and M.tracks or (M.favs or {})
        local yOff = cy + 120
        for idx = 1, math.min(#list, 5) do
          local tr = list[idx]
          if UE.GUI.Button(UE.Rect(cx + 4, yOff, cw - 52, 26), tostring(idx) .. '. ' .. tostring(tr.title or ''):sub(1, 48), theme.stBtn) then
            M.playTrack(tr)
          end
          local favMark = M.isFavorite(tr.id) and '★' or '☆'
          if UE.GUI.Button(UE.Rect(cx + cw - 42, yOff, 38, 26), favMark, theme.stBtn) then
            M.toggleFavorite(tr)
          end
          yOff = yOff + 30
        end
      end
    end
  end)

  ZORO_UI.initialized = true
end

return ZORO_UI
