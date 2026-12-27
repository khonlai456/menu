return val
end
local function findField(t, name)
if not t then return nil end
local ok, f = pcall(function() return t:GetField(name, enumFlags(52)) end)
if ok and f ~= nil then return f end
ok, f = pcall(function() return t:GetField(name) end)
return (ok and f) or nil
end
local function getField(obj, fieldName, cacheKey)
local v = safe(obj, fieldName)
if v ~= nil then return v end
local fi = M.ref[cacheKey]
if fi == nil then
local ok, t = pcall(function() return obj:GetType() end)
fi = (ok and t) and findField(t, fieldName) or false
M.ref[cacheKey] = fi
end
if fi and fi ~= false then
local ok, rv = pcall(function() return fi:GetValue(obj) end)
if ok then return rv end
end
return nil
end
local function setField(obj, fieldName, cacheKey, val)
local ok = pcall(function() obj[fieldName] = val end)
if ok then return true end
local fi = M.ref[cacheKey]
if fi == nil then
local okT, t = pcall(function() return obj:GetType() end)
fi = (okT and t) and findField(t, fieldName) or false
M.ref[cacheKey] = fi
end
if fi and fi ~= false then
return pcall(function() fi:SetValue(obj, val) end)
end
return false
end
local function hideVis()
if M.visShown and M.vis and M.vis.root then
pcall(function() M.vis.root:SetActive(false) end)
M.visShown = false
end
end
local function ensureVis()
if M.vis and M.vis.root then
local ok = pcall(function() return M.vis.root.name end)
if ok then return M.vis end
M.vis = nil
M.visShown = false
end
local parent, canvas = nil, nil
if type(getOverlayRootFn) == 'function' then
local ok, r, c = pcall(getOverlayRootFn)
if ok then parent, canvas = r, c end
end
if not parent then return nil end
local ok, v = pcall(function()
local V, C = E.Vector2, E.Color
local rootGo = E.GameObject('LwsBugSkillVis', typeof(E.RectTransform))
local rootRt = rootGo:GetComponent(typeof(E.RectTransform))
rootRt:SetParent(parent.transform, false)
rootRt.anchorMin, rootRt.anchorMax = V(0, 0), V(1, 1)
rootRt.offsetMin, rootRt.offsetMax = V(0, 0), V(0, 0)
local function mkImg(nm, col)
local go = E.GameObject(nm, typeof(E.RectTransform))
local rt = go:GetComponent(typeof(E.RectTransform))
rt:SetParent(rootRt, false)
rt.anchorMin, rt.anchorMax, rt.pivot = V(0, 0), V(0, 0), V(0.5, 0.5)
local im = go:AddComponent(typeof(U.Image))
im.color = col
im.raycastTarget = false
return rt
end
local lineRt = mkImg('Line', C(1.0, 0.88, 0.15, 0.88))
local ringRt = mkImg('Ring', C(1.0, 1.0, 1.0, 0.92))
ringRt.sizeDelta = V(11, 11)
local dotRt = mkImg('Dot', C(0.05, 0.90, 1.0, 1.0))
dotRt.sizeDelta = V(7, 7)
rootGo:SetActive(false)
return { root = rootGo, canvas = canvas, line = lineRt, ring = ringRt, dot = dotRt }
end)
if ok and v then
M.vis = v
return v
end
return nil
end
local function drawVis(hx, hy, hz, tx, ty, tz)
local cam = safe(E.Camera, 'main')
if not cam then hideVis(); return end
local ok1, p1 = pcall(function() return cam:WorldToScreenPoint(E.Vector3(hx, hy, hz)) end)
local ok2, p2 = pcall(function() return cam:WorldToScreenPoint(E.Vector3(tx, ty, tz)) end)
if not ok1 or not ok2 or not p1 or not p2 or (p1.z or 0) <= 0.05 or (p2.z or 0) <= 0.05 then
hideVis(); return
end
local v = ensureVis()
if not v then return end
local sf = 1.0
if v.canvas then
local csf = tonumber(safe(v.canvas, 'scaleFactor'))
if csf and csf > 0.05 then sf = csf end
end
local x1, y1 = p1.x / sf, p1.y / sf
local x2, y2 = p2.x / sf, p2.y / sf
local dx, dy = x2 - x1, y2 - y1
local dist = math.sqrt(dx * dx + dy * dy)
if dist < 2 then hideVis(); return end
local atan2 = math.atan2 or math.atan
local deg = atan2(dy, dx) * 57.2957795
pcall(function()
if not M.visShown then
v.root:SetActive(true)
M.visShown = true
end
v.line.anchoredPosition = E.Vector2((x1 + x2) * 0.5, (y1 + y2) * 0.5)
v.line.sizeDelta = E.Vector2(dist, 2.5)
v.line.localEulerAngles = E.Vector3(0, 0, deg)
v.ring.anchoredPosition = E.Vector2(x2, y2)
v.dot.anchoredPosition = E.Vector2(x2, y2)
end)
end
local function _z1c()
local ky = safe(CS, 'Kyrios')
local fw = ky and safe(ky, 'KyriosFramework')
if not fw then return nil end
local hl = safe(fw, 'hostLogic')
local hp = hl and safe(hl, 'hostPlayer')
if hp then
local host = unwrap(safe(hp, 'CaptainLinker'))
if host and safe(host, 'TheActorMeta') ~= nil then return host end
host = unwrap(safe(hp, 'Captain'))
if host and safe(host, 'TheActorMeta') ~= nil then return host end
end
local am = safe(fw, 'actorManager')
local hList = am and safe(am, 'HeroActors')
if hList then
local cnt = tonumber(safe(hList, 'Count')) or 0
for i = 0, math.min(cnt, 20) - 1 do
local a = unwrap(hList[i])
if a then
local okH, isH = pcall(function() return a:IsHostPlayer() end)
if okH and isH == true then return a end
end
end
end
return nil
end
local function readCurHeldSlot()
local ok, res = pcall(function()
local gs = safe(safe(safe(CS, 'Assets'), 'Scripts'), 'GameSystem')
local bsCls = gs and safe(gs, 'CBattleSystem')
local bs = bsCls and (safe(bsCls, 'instance') or (safe(bsCls, 'GetInstance') and bsCls.GetInstance()))
if not bs then return -1 end
local ff = safe(bs, 'FightForm')
local bm = ff and safe(ff, 'm_skillButtonManager')
if not bm then return -1 end
local cur = getField(bm, 'm_currentSkillSlotType', 'curSlot')
if cur == nil then return -1 end
local n = tonumber(cur)
if n then return n end
local s = tostring(cur)
if s:find('SLOT_SKILL_1', 1, true) then return 1 end
if s:find('SLOT_SKILL_2', 1, true) then return 2 end
if s:find('SLOT_SKILL_3', 1, true) then return 3 end
return -1
end)
return (ok and type(res) == 'number') and res or -1
end
local function restoreAll()
hideVis()
if not M.hasPatched then return end
for k, rec in pairs(M.patched) do
if rec and rec.cfg then
if rec.origRadius ~= nil then
setField(rec.cfg, 'iRangeRadius', 'cfgRadius', rec.origRadius)
end
if rec.origGuide ~= nil then
setField(rec.cfg, 'iGuideDistance', 'cfgGuide', rec.origGuide)
end
end
M.patched[k] = nil
end
M.hasPatched = false
end
function M.reset()
restoreAll()
M.heroId = 0
M.matched = false
M.nextScan = 0
M.status = 'Đang tắt'
end
function M.pulse(now)
if not isActiveFn() then
if M.hasPatched or M.visShown then restoreAll() end
M.matched = false
M.status = 'Đang tắt'
return
end
now = now or (tonumber(E.Time.realtimeSinceStartup) or 0)
if not M.matched and now < M.nextScan then return end
if M.matched and now < (M.nextPulse or 0) and now >= (M.nextPulse or 0) - 1.0 then return end
if M.matched then M.nextPulse = now + (M.visShown and 0.016 or 0.033) end
local host = _z1c()
if not host then
if M.hasPatched or M.visShown then restoreAll() end
M.heroId = 0
M.matched = false
M.nextScan = now + 0.45
M.status = 'Chờ vào trận (27 tướng)'
return
end
local meta = safe(host, 'TheActorMeta')
local cfgId = meta and tonumber(safe(meta, 'ConfigId')) or 0
if cfgId ~= M.heroId then
if M.hasPatched or M.visShown then restoreAll() end
M.heroId = cfgId
end
local entry = HERO_CFG[cfgId]
if not entry then
if M.hasPatched or M.visShown then restoreAll() end
M.matched = false
M.nextScan = now + 0.50
M.status = 'Tướng hiện tại không trong DS 27 tướng'
return
end
M.matched = true
local sc = safe(host, 'SkillControl')
local slots = sc and safe(sc, 'SkillSlotArray')
local slot = slots and safe(slots, entry.slot)
if not slot then hideVis(); return end
local cfg = getField(slot, 'InitSkillCfg', 'initCfg')
if cfg then
local cKey = tostring(cfg)
local rec = M.patched[cKey]
local maxAtk = tonumber(getField(cfg, 'iMaxAttackDistance', 'cfgMaxAtk'))
local curGuide = tonumber(getField(cfg, 'iGuideDistance', 'cfgGuide'))
local curRad = tonumber(getField(cfg, 'iRangeRadius', 'cfgRadius'))
if not rec then
rec = { cfg = cfg, origRadius = curRad, origGuide = curGuide }
M.patched[cKey] = rec
M.hasPatched = true
end
if maxAtk and curGuide and curGuide ~= maxAtk then
setField(cfg, 'iGuideDistance', 'cfgGuide', math.floor(maxAtk))
end
if rec.origRadius and rec.origRadius > 0 then
local newRad = math.floor(rec.origRadius * (entry.rExt / entry.rBase))
if curRad ~= newRad then
setField(cfg, 'iRangeRadius', 'cfgRadius', newRad)
end
end
end
M.status = string.format('BẬT: %s (C%d • %.2f→%.2fm)', entry.name, entry.slot, entry.rBase, entry.rExt)
local ind = getField(slot, 'skillIndicator', 'slotInd')
if not ind then hideVis(); return end
local off = getField(ind, 'useOffsetPosition', 'indOff')
if not off then hideVis(); return end
local ox, oy, oz = tonumber(safe(off, 'x')) or 0, tonumber(safe(off, 'y')) or 0, tonumber(safe(off, 'z')) or 0
local len2d = math.sqrt(ox * ox + oz * oz)
if len2d <= entry.rBase then
hideVis()
return
end
local len3d = math.sqrt(ox * ox + oy * oy + oz * oz)
if len3d > 0.0001 then
local inv = entry.rExt / len3d
ox, oy, oz = ox * inv, oy * inv, oz * inv
end
local pos = safe(host, 'groundPosition') or safe(host, 'position')
if not pos then
local tf = safe(host, 'myTransform') or safe(host, 'transform')
pos = tf and safe(tf, 'position')
end
if not pos then hideVis(); return end
local hx, hy, hz = tonumber(safe(pos, 'x')) or 0, tonumber(safe(pos, 'y')) or 0, tonumber(safe(pos, 'z')) or 0
local tx, ty, tz = hx + ox, hy + oy, hz + oz
setField(ind, 'useSkillPosition', 'indPos', E.Vector3(tx, ty, tz))
if readCurHeldSlot() == entry.slot then
drawVis(hx, hy, hz, tx, ty, tz)
else
hideVis()
end
end
return M
end
local function showMenu()
if menuUi then return end
_z0a()
_z0d()
_z0e()
loadOrbPos()
local U, V, C = E.UI, E.Vector2, E.Color
local root = E.GameObject(_S[44], typeof(E.RectTransform))
local callbacks = {}
local fitScreen
local created, why = pcall(function()
local canvas = root:AddComponent(typeof(E.Canvas))
canvas.renderMode = E.RenderMode.ScreenSpaceOverlay
canvas.overrideSorting, canvas.sortingOrder = true, 31000
local scaler = root:AddComponent(typeof(U.CanvasScaler))
scaler.uiScaleMode = U.CanvasScaler.ScaleMode.ScaleWithScreenSize
local portrait
fitScreen = function()
local vertical = E.Screen.height > E.Screen.width
if portrait == vertical then return end
portrait = vertical
scaler.referenceResolution = vertical and V(680, 960) or V(1100, 620)
scaler.matchWidthOrHeight = vertical and 0 or .5
end
fitScreen()
root:AddComponent(typeof(U.GraphicRaycaster))
E.Object.DontDestroyOnLoad(root)
local font = findUIFont()
local sp = getSprites()
local obsidian     = C(.055, .058, .072, .98)
local velvetCard   = C(.095, .100, .122, .99)
local tileOff      = C(.130, .136, .165, 1)
local tileOn       = C(.195, .205, .248, 1)
local gold         = C(.980, .820, .280, 1)
local goldSoft     = C(.980, .820, .280, .16)
local goldRim      = C(.980, .820, .280, .42)
local violet       = C(.720, .740, .800, 1)
local emerald      = C(.180, .880, .540, 1)
local pearl        = C(.985, .988, .995, 1)
local silver       = C(.680, .710, .765, 1)
local switchOffTrk = C(.220, .230, .275, 1)
local darkInk      = C(.050, .052, .065, 1)
local function node(parent, name, x, y, width, height)
local go = E.GameObject(name, typeof(E.RectTransform))
local t = go.transform
t:SetParent(parent.transform, false)
t.anchorMin, t.anchorMax, t.pivot = V(.5, .5), V(.5, .5), V(.5, .5)
t.anchoredPosition, t.sizeDelta = V(x, y), V(width, height)
return go
end
local function image(go, color, hit, spriteInfo)
local img = go:AddComponent(typeof(U.Image))
img.color, img.raycastTarget = color, hit
if spriteInfo then applySprite(img, spriteInfo) end
return img
end
local function label(parent, name, text, x, y, width, height, size, color, align)
local t = node(parent, name, x, y, width, height):AddComponent(typeof(U.Text))
t.text, t.font, t.fontSize, t.color = text, font, size, color
t.alignment, t.raycastTarget = align or E.TextAnchor.MiddleLeft, false
t.supportRichText = false
return t
end
local function button(go, color, fn, spriteInfo)
local b = go:AddComponent(typeof(U.Button))
local img = image(go, color, true, spriteInfo)
b.targetGraphic = img
local wrapped, action = pcall(function() return E.Events.UnityAction(fn) end)
if not wrapped then action = fn end
callbacks[#callbacks + 1] = action
b.onClick:AddListener(action)
return b, img
end
local panelOpen = true
local menuOuter = node(root, 'MenuOuterGlow', 0, 0, 636, 442)
local orbViewport = node(root, 'OrbDragZone', 0, 0, 0, 0)
local ovt = orbViewport.transform
ovt.anchorMin, ovt.anchorMax = V(0, 0), V(1, 1)
ovt.offsetMin, ovt.offsetMax = V(0, 0), V(0, 0)
local orbNode = node(orbViewport, 'FloatingOrb', orbDrag.curX, orbDrag.curY, 48, 48)
image(orbNode, goldSoft, false, sp.circle)
local orbRing = node(orbNode, 'OrbRing', 0, 0, 44, 44)
image(orbRing, gold, false, sp.circle)
local orbCore = node(orbRing, 'OrbCore', 0, 0, 38, 38)
local function togglePanel()
pcall(function()
local p = orbNode.transform.anchoredPosition
orbDrag.curX, orbDrag.curY = p.x, p.y
saveOrbPos()
end)
panelOpen = not panelOpen
menuOuter:SetActive(panelOpen)
end
button(orbCore, obsidian, function()
local now = E.Time.realtimeSinceStartup
if now - orbDrag.lastDragEndTime < 0.18 then return end
local p = orbNode.transform.anchoredPosition
if math.abs(p.x - orbDrag.curX) > 6 or math.abs(p.y - orbDrag.curY) > 6 then
orbDrag.curX, orbDrag.curY = p.x, p.y
saveOrbPos()
return
end
togglePanel()
end, sp.circle)
pcall(function()
local sr = orbViewport:AddComponent(typeof(U.ScrollRect))
sr.content = orbNode:GetComponent(typeof(E.RectTransform))
sr.viewport = orbViewport:GetComponent(typeof(E.RectTransform))
sr.horizontal = true
sr.vertical = true
sr.movementType = U.ScrollRect.MovementType.Unrestricted
sr.inertia = false
sr.scrollSensitivity = 0
pcall(function()
local onMoved = function()
local p = orbNode.transform.anchoredPosition
local sw, sh = E.Screen.width, E.Screen.height
local scale = canvas.scaleFactor
if not scale or scale <= 0.01 then scale = sw / 1100 end
local halfW = math.max(120, (sw * 0.5) / scale - 28)
local halfH = math.max(90, (sh * 0.5) / scale - 28)
local nx = math.max(-halfW, math.min(halfW, p.x))
local ny = math.max(-halfH, math.min(halfH, p.y))
if math.abs(nx - p.x) > 0.5 or math.abs(ny - p.y) > 0.5 then
orbNode.transform.anchoredPosition = V(nx, ny)
end
if math.abs(nx - orbDrag.curX) > 2 or math.abs(ny - orbDrag.curY) > 2 then
orbDrag.lastDragEndTime = E.Time.realtimeSinceStartup
end
orbDrag.curX, orbDrag.curY = nx, ny
end
callbacks[#callbacks + 1] = onMoved
sr.onValueChanged:AddListener(onMoved)
end)
end)
local orbLetter = label(orbCore, 'Monogram', 'S', 0, 1, 36, 36, 20, gold, E.TextAnchor.MiddleCenter)
orbLetter.fontStyle = E.FontStyle.Bold
addShadow(orbLetter.gameObject, C(0, 0, 0, .12), 0, -1)
local orbDotRim = node(orbNode, 'DotRim', 15, -15, 13, 13)
image(orbDotRim, obsidian, false, sp.circle)
local orbDot = node(orbDotRim, 'Dot', 0, 0, 9, 9)
image(orbDot, emerald, false, sp.circle)
local function createMiniOrb(namePrefix, drag, xPref, yPref, defX, defY, tag, onTap)
loadOrbPos(drag, xPref, yPref, defX, defY)
local vp = node(root, namePrefix .. 'OrbDragZone', 0, 0, 0, 0)
local vt = vp.transform
vt.anchorMin, vt.anchorMax = V(0, 0), V(1, 1)
vt.offsetMin, vt.offsetMax = V(0, 0), V(0, 0)
local orbN = node(vp, namePrefix .. 'FloatingOrb', drag.curX, drag.curY, 50, 50)
local glowImg = image(orbN, C(.45, .48, .54, .20), false, sp.circle)
local ringN = node(orbN, namePrefix .. 'Ring', 0, 0, 46, 46)
local ringImg = image(ringN, C(.52, .55, .60, .95), false, sp.circle)
local coreN = node(ringN, namePrefix .. 'Core', 0, 0, 40, 40)
local _, coreImg = button(coreN, C(.14, .15, .18, .92), function()
local now = E.Time.realtimeSinceStartup
if now - drag.lastDragEndTime < 0.18 then return end
local p = orbN.transform.anchoredPosition
if math.abs(p.x - drag.curX) > 6 or math.abs(p.y - drag.curY) > 6 then
drag.curX, drag.curY = p.x, p.y
saveOrbPos(drag, xPref, yPref)
return
end
onTap()
end, sp.circle)
pcall(function()
local sr = vp:AddComponent(typeof(U.ScrollRect))
sr.content = orbN:GetComponent(typeof(E.RectTransform))
sr.viewport = vp:GetComponent(typeof(E.RectTransform))
sr.horizontal = true
sr.vertical = true
sr.movementType = U.ScrollRect.MovementType.Unrestricted
sr.inertia = false
sr.scrollSensitivity = 0
pcall(function()
local onMoved = function()
local p = orbN.transform.anchoredPosition
local sw, sh = E.Screen.width, E.Screen.height
local scale = canvas.scaleFactor
if not scale or scale <= 0.01 then scale = sw / 1100 end
local halfW = math.max(120, (sw * 0.5) / scale - 28)
local halfH = math.max(90, (sh * 0.5) / scale - 28)
local nx = math.max(-halfW, math.min(halfW, p.x))
local ny = math.max(-halfH, math.min(halfH, p.y))
if math.abs(nx - p.x) > 0.5 or math.abs(ny - p.y) > 0.5 then
orbN.transform.anchoredPosition = V(nx, ny)
end
if math.abs(nx - drag.curX) > 2 or math.abs(ny - drag.curY) > 2 then
drag.lastDragEndTime = E.Time.realtimeSinceStartup
end
drag.curX, drag.curY = nx, ny
end
callbacks[#callbacks + 1] = onMoved
sr.onValueChanged:AddListener(onMoved)
end)
end)
local lbl = label(coreN, namePrefix .. 'Lbl', tag .. '\nON', 0, 0, 38, 38, 11, C(.9, .95, 1, 1), E.TextAnchor.MiddleCenter)
lbl.fontStyle = E.FontStyle.Bold
addShadow(lbl.gameObject, C(0, 0, 0, .25), 0, -1)
local dotRim = node(orbN, namePrefix .. 'DotRim', 16, -16, 13, 13)
image(dotRim, obsidian, false, sp.circle)
local dotN = node(dotRim, namePrefix .. 'Dot', 0, 0, 9, 9)
local dotImg = image(dotN, C(.82, .24, .28, 1), false, sp.circle)
return { viewport = vp, glow = glowImg, ring = ringImg, core = coreImg, label = lbl, dot = dotImg }
end
smiteOrbUi = createMiniOrb('Smite', smiteOrbDrag, smiteOrbXPref, smiteOrbYPref, 320, -85, 'TT', function()
featState.smiteLive = (featState.smiteLive == 0) and 1 or 0
pcall(function()
E.PlayerPrefs.SetInt(smiteLivePref, featState.smiteLive)
E.PlayerPrefs.SetInt('iFix.AutoSmite.Enabled.v1', (featState.autoSkill ~= 0 and featState.smiteLive ~= 0) and 1 or 0)
E.PlayerPrefs.Save()
end)
_z22()
end)
bdOrbUi = createMiniOrb('Bd', bdOrbDrag, bdOrbXPref, bdOrbYPref, 320, -22, 'BD', function()
featState.bdLive = (featState.bdLive == 0) and 1 or 0
pcall(function()
E.PlayerPrefs.SetInt(bdLivePref, featState.bdLive)
E.PlayerPrefs.Save()
end)
_z26()
_z23()
if menuUi and menuUi.refreshEquipUI then menuUi.refreshEquipUI() end
end)
aimOrbUi = createMiniOrb('Aim', aimOrbDrag, aimOrbXPref, aimOrbYPref, 320, 41, 'AIM', function()
featState.aimLive = (featState.aimLive == 0) and 1 or 0
pcall(function()
local active = (featState.aim ~= 0 and featState.aimLive ~= 0)
E.PlayerPrefs.SetInt(aimLivePref, featState.aimLive)
E.PlayerPrefs.SetInt('iFix.AIM.Enabled.v1', active and 1 or 0)
_z1f(active)
E.PlayerPrefs.SetInt('iFix.AIM.TargetMode.v1', featState.aimTargetMode or 3)
E.PlayerPrefs.Save()
end)
if featState.aim ~= 0 and featState.aimLive ~= 0 then
lastAimHeroId = -1
nextAimHeroScan = 0
end
_z24()
if menuUi and menuUi.refreshAimTabUI then menuUi.refreshAimTabUI() end
end)
edrasOrbUi = createMiniOrb('Edras', edrasOrbDrag, edrasOrbXPref, edrasOrbYPref, 320, 104, 'EDR', function()
featState.edrasLive = (featState.edrasLive == 0) and 1 or 0
pcall(function()
E.PlayerPrefs.SetInt(edrasLivePref, featState.edrasLive)
E.PlayerPrefs.Save()
end)
if featState.edrasLive == 0 and meoEdras then meoEdras.reset() end
_z25()
if menuUi and menuUi.refreshAimTabUI then menuUi.refreshAimTabUI() end
end)
_z22()
_z23()
_z24()
lwsExt.floOrbUi = createMiniOrb('FloV1', lwsExt.floOrbDrag, lwsExt.floOrbXPref, lwsExt.floOrbYPref, 320, 167, 'FLO', function()
lwsExt.floLive = (lwsExt.floLive == 0) and 1 or 0
pcall(function()
E.PlayerPrefs.SetInt(lwsExt.floLivePref, lwsExt.floLive)
E.PlayerPrefs.Save()
end)
if lwsExt.floLive == 0 and lwsExt.meoFlo then lwsExt.meoFlo.reset() end
lwsExt.updateFloOrbVisual()
if menuUi and menuUi.refreshAimTabUI then menuUi.refreshAimTabUI() end
end)
_z25()
lwsExt.updateFloOrbVisual()
image(menuOuter, goldRim, true, sp.card)
local card = node(menuOuter, 'MenuCard', 0, 0, 626, 432)
image(card, obsidian, true, sp.card)
local crown = node(card, 'CrownBar', 0, 213, 220, 4)
image(crown, gold, false, sp.pill)
local hdr = node(card, 'HeaderCard', 0, 168, 594, 64)
image(hdr, velvetCard, false, sp.tile)
local logoBadge = node(hdr, 'LogoBadge', -260, 0, 42, 42)
image(logoBadge, goldSoft, false, sp.circle)
local logoInner = node(logoBadge, 'LogoInner', 0, 0, 36, 36)
image(logoInner, obsidian, false, sp.circle)
local logoTxt = label(logoInner, 'Txt', '◈', 0, 0, 36, 36, 19, gold, E.TextAnchor.MiddleCenter)
logoTxt.fontStyle = E.FontStyle.Bold
local brandTitle = label(hdr, 'Brand', 'VICTORY • v6', -156, 11, 182, 22, 14, pearl)
brandTitle.fontStyle = E.FontStyle.Bold
addShadow(brandTitle.gameObject, C(0, 0, 0, .10), 0, -1)
local rem = (state.session and state.session.remainingTxt and state.session.remainingTxt ~= '')
and (' • ' .. tostring(state.session.remainingTxt)) or ''
label(hdr, 'Sub', host .. rem, -170, -11, 154, 18, 10, gold)
pcall(function()
local bTap = node(hdr, 'HdrTap', -170, 0, 168, 48)
button(bTap, C(0, 0, 0, 0), function()
local pf = lwsExt.perf
if not pf then
local pHud = node(root, 'StatusHud', 0, 0, 740, 38)
local pRt = pHud:GetComponent(typeof(E.RectTransform))
pRt.anchorMin, pRt.anchorMax = V(0.5, 1), V(0.5, 1)
pRt.pivot = V(0.5, 1)
pRt.anchoredPosition = V(0, -6)
local pBg = image(pHud, C(.05, .06, .09, .86), false, sp.pill)
pBg.raycastTarget = false
local pL1 = label(pHud, 'L1', 'PERF 28.17 READY', 0, 8, 720, 16, 10, gold, E.TextAnchor.MiddleCenter)
pL1.fontStyle = E.FontStyle.Bold; pL1.raycastTarget = false
pL1.resizeTextForBestFit = true; pL1.resizeTextMinSize, pL1.resizeTextMaxSize = 7, 10
local pL2 = label(pHud, 'L2', 'Tap header to hide', 0, -9, 720, 16, 10, pearl, E.TextAnchor.MiddleCenter)
pL2.raycastTarget = false
pL2.resizeTextForBestFit = true; pL2.resizeTextMinSize, pL2.resizeTextMaxSize = 7, 10
pf = { on = false, go = pHud, l1 = pL1, l2 = pL2, frames = 0, winStart = 0, sumTot = 0, peakTot = 0, sumEsp = 0, sumQe = 0, sumAim = 0, sumCb = 0, sumSc = 0, lastLuaKb = 0, swFreq = 0 }
pcall(function()
local sw = CS.System.Diagnostics.Stopwatch
if sw and sw.Frequency then pf.swFreq = tonumber(sw.Frequency) or 0 end
end)
lwsExt.perf = pf
end
pf.on = not pf.on
pf.frames = 0; pf.winStart = 0; pf.sumTot = 0; pf.peakTot = 0
pf.sumEsp = 0; pf.sumQe = 0; pf.sumAim = 0; pf.sumCb = 0; pf.sumSc = 0
pf.lastLuaKb = tonumber(collectgarbage('count')) or 0
pcall(function() pf.go:SetActive(pf.on) end)
end, nil)
end)
local activeTab = 1
local tabMain = node(card, 'TabMain', 0, 0, 626, 432)
local tabEsp = node(card, 'TabEsp', 0, 0, 626, 432)
local tabAim = node(card, 'TabAim', 0, 0, 626, 432)
local tabEquip = node(card, 'TabEquip', 0, 0, 626, 432)
local tabCheckTo = node(card, 'TabCheckTo', 0, 0, 626, 432)
tabEsp:SetActive(false)
tabAim:SetActive(false)
tabEquip:SetActive(false)
tabCheckTo:SetActive(false)
local tabBar = node(hdr, 'TabBar', 76, 0, 328, 34)
image(tabBar, tileOff, false, sp.pill)
local tabBtns = {}
local refreshEspTabUI, refreshAimTabUI, refreshEquipUI, refreshEquipStatus, refreshCheckToUI
local function switchTab(idx)
activeTab = idx
tabMain:SetActive(idx == 1)
tabEsp:SetActive(idx == 2)
tabAim:SetActive(idx == 3)
tabEquip:SetActive(idx == 4)
tabCheckTo:SetActive(idx == 5)
for i = 1, 5 do
local tb = tabBtns[i]
if tb then
local act = (i == idx)
tb.bg.color = act and gold or C(0, 0, 0, 0)
tb.txt.color = act and darkInk or silver
end
end
if idx == 2 and refreshEspTabUI then refreshEspTabUI() end
if idx == 3 and refreshAimTabUI then refreshAimTabUI() end
if idx == 4 and refreshEquipUI then refreshEquipUI() end
if idx == 5 and refreshCheckToUI then
if meoCheckTo then pcall(meoCheckTo.refresh) end
refreshCheckToUI()
end
end
local tabDefs = { { 'Chính', -128 }, { 'ESP', -64 }, { 'Aim', 0 }, { 'Đổi Đồ', 64 }, { 'Check Tố', 128 } }
for i = 1, 5 do
local tbNode = node(tabBar, 'TabBtn_' .. i, tabDefs[i][2], 0, 62, 28)
local _, tbBg = button(tbNode, i == 1 and gold or C(0, 0, 0, 0), function() switchTab(i) end, sp.pill)
local tbTxt = label(tbNode, 'Lbl', tabDefs[i][1], 0, 0, 60, 26, 10, i == 1 and darkInk or silver, E.TextAnchor.MiddleCenter)
tbTxt.fontStyle = E.FontStyle.Bold
tabBtns[i] = { bg = tbBg, txt = tbTxt }
end
local closeBtn = node(hdr, 'CloseBtn', 266, 0, 38, 38)
button(closeBtn, tileOff, togglePanel, sp.circle)
local closeLbl = label(closeBtn, 'X', '×', 0, 1, 38, 38, 22, gold, E.TextAnchor.MiddleCenter)
closeLbl.fontStyle = E.FontStyle.Bold
local bentoItems = {
{ key = 'hackMap',    icon = '◉', title = 'ESP',                desc = 'Bật/tắt tổng • Chỉnh chi tiết ở Tab ESP', x = -152, y = 88,  w = 290, h = 72 },
{ key = 'ttsScout',   icon = '◎', title = 'CHECK ELO - HUỶ TRẬN', desc = 'Xem ELO hai đội và huỷ ở màn xác nhận', x =  152, y = 88,  w = 290, h = 72 },
{ key = 'unlockSkin', icon = '✦', title = 'UNLOCK SKIN VIP',    desc = 'Mở khóa full skin, hiệu ứng hạ gục', x = -152, y = 6,   w = 290, h = 72 },
{ key = 'aim',        icon = '⊕', title = 'AIM ĐOÁN HƯỚNG',     desc = 'Đón hướng bậc 2 (25 tướng) • Chỉnh ở Tab Aim',  x =  152, y = 6,   w = 290, h = 72 },
{ key = 'autoSkill',  icon = '⚡', title = 'BỘC PHÁ & TRỪNG TRỊ', desc = 'Bộc Phá & Trừng Trị tự động', x = -152, y = -72, w = 290, h = 64 },
{ key = 'checkProfile', icon = '◈', title = 'CHECK PROFILE', desc = 'Xem hồ sơ 2 đội lúc chọn tướng', x =  152, y = -72, w = 290, h = 64 }
}
local uiToggles = {}
local zoomButtons = {}
local function refreshUI()
for _, item in ipairs(bentoItems) do
local on = featState[item.key] ~= 0
local w = uiToggles[item.key]
if w then
w.cardBg.color = on and tileOn or tileOff
w.iconBg.color = on and goldSoft or C(.18, .19, .23, 1)
w.iconTxt.color = on and gold or silver
w.track.color = on and gold or switchOffTrk
w.knob.transform.anchoredPosition = V(on and 13 or -13, 0)
w.knobImg.color = on and darkInk or silver
w.stateTxt.text = on and 'ON' or 'OFF'
w.stateTxt.color = on and gold or silver
end
end
local zv = featState.zoomVal or 1.0
if menuUi and menuUi.zoomSliderSync then
pcall(menuUi.zoomSliderSync, zv)
end
if menuUi and menuUi.zoomBadgeTxt then
local ztag = (zv <= 1.05 and 'Gốc') or (zv < 1.6 and 'Vừa') or (zv < 2.2 and 'Xa') or (zv < 2.7 and 'Rất Xa') or 'Siêu Xa'
menuUi.zoomBadgeTxt.text = string.format('%.1fx %s', zv, ztag)
end
end
for _, item in ipairs(bentoItems) do
local halfW = item.w * 0.5
local tile = node(tabMain, 'Bento_' .. item.key, item.x, item.y, item.w, item.h)
local function onToggle()
if item.key == 'aim' and featState.aim == 0 then featState.aimLive = 1; pcall(E.PlayerPrefs.SetInt, aimLivePref, 1) end
if item.key == 'autoSkill' and featState.autoSkill == 0 then featState.smiteLive = 1; pcall(E.PlayerPrefs.SetInt, smiteLivePref, 1) end
featState[item.key] = (featState[item.key] == 0) and 1 or 0
_z0e()
refreshUI()
end
local _, tileImg = button(tile, tileOff, onToggle, sp.tile)
local icBg = node(tile, 'IconBg', -halfW + 30, 0, 38, 38)
local icImg = image(icBg, goldSoft, false, sp.circle)
local icTxt = label(icBg, 'I', item.icon, 0, 0, 38, 38, 17, gold, E.TextAnchor.MiddleCenter)
icTxt.fontStyle = E.FontStyle.Bold
local textW = item.w - 138
local textX = -halfW + 56 + textW * 0.5
local tLbl = label(tile, 'Title', item.title, textX, 10, textW, 22, 14, pearl)
tLbl.fontStyle = E.FontStyle.Bold
label(tile, 'Desc', item.desc, textX, -11, textW, 18, 11, silver)
local swTrack = node(tile, 'Track', halfW - 38, -4, 52, 26)
local trkImg = image(swTrack, gold, false, sp.pill)
local swKnob = node(swTrack, 'Knob', 13, 0, 20, 20)
local knbImg = image(swKnob, darkInk, false, sp.circle)
local stTxt = label(tile, 'State', 'ON', halfW - 38, 16, 48, 14, 10, gold, E.TextAnchor.MiddleCenter)
stTxt.fontStyle = E.FontStyle.Bold
uiToggles[item.key] = {
cardBg = tileImg,
iconBg = icImg,
iconTxt = icTxt,
track = trkImg,
knob = swKnob,
knobImg = knbImg,
stateTxt = stTxt
}
end
local zCard = node(tabMain, 'ZoomSection', 0, -148, 594, 72)
image(zCard, velvetCard, false, sp.tile)
local zHdr = label(zCard, 'ZTitle', '✦  GÓC NHÌN CAMERA (1.0x — 3.0x)', -140, 20, 290, 20, 13, gold)
zHdr.fontStyle = E.FontStyle.Bold
local zBadge = node(zCard, 'ZBadge', 232, 20, 104, 22)
local zSliderComp, zFillRt, zKnobRt, zSyncing = nil, nil, nil, false
local zLastCamTick = 0
local function setZoomValue(newVal, isDrag)
local v = math.floor(math.max(1.0, math.min(3.0, tonumber(newVal) or 1.0)) * 10 + 0.5) / 10
if math.abs(v - (featState.zoomVal or 1.0)) < 0.01 and isDrag then return end
featState.zoomVal = v
if isDrag then
pcall(function()
E.PlayerPrefs.SetFloat(featPrefs.zoomVal, v)
E.PlayerPrefs.SetFloat('__ifxChatCameraV1', v)
E.PlayerPrefs.SetFloat('iFix.Camera.Zoom.v1', v)
local nowT = E.Time.realtimeSinceStartup or 0
if nowT - zLastCamTick >= 0.08 or nowT < zLastCamTick then
zLastCamTick = nowT
E.PlayerPrefs.Save()
_z0c(v)
end
end)
refreshUI()
else
_z0e()
refreshUI()
end
end
button(zBadge, goldSoft, function() setZoomValue(1.0, false) end, sp.pill)
local zBadgeTxt = label(zBadge, 'Txt', '1.0x Gốc', 0, 0, 100, 20, 11, gold, E.TextAnchor.MiddleCenter)
zBadgeTxt.fontStyle = E.FontStyle.Bold
local zMinusBtn = node(zCard, 'ZMinus', -266, -10, 34, 26)
button(zMinusBtn, tileOff, function() setZoomValue((featState.zoomVal or 1.0) - 0.1, false) end, sp.pill)
local zMinusTxt = label(zMinusBtn, 'L', '−', 0, 0, 32, 24, 16, gold, E.TextAnchor.MiddleCenter)
zMinusTxt.fontStyle = E.FontStyle.Bold
local zPlusBtn = node(zCard, 'ZPlus', 266, -10, 34, 26)
button(zPlusBtn, tileOff, function() setZoomValue((featState.zoomVal or 1.0) + 0.1, false) end, sp.pill)
local zPlusTxt = label(zPlusBtn, 'L', '+', 0, 0, 32, 24, 16, gold, E.TextAnchor.MiddleCenter)
zPlusTxt.fontStyle = E.FontStyle.Bold
local zTrackW = 474
local zTrackBox = node(zCard, 'ZSlider', 0, -10, zTrackW, 28)
image(zTrackBox, C(0, 0, 0, 0), true)
local zTrackBg = node(zTrackBox, 'Bg', 0, 0, zTrackW, 8)
image(zTrackBg, switchOffTrk, false, sp.pill)
local zFillArea = node(zTrackBox, 'FillArea', 0, 0, zTrackW, 8)
local zFillGo = node(zFillArea, 'Fill', 0, 0, 0, 0)
zFillRt = zFillGo:GetComponent(typeof(E.RectTransform))
zFillRt.anchorMin, zFillRt.anchorMax, zFillRt.pivot = V(0, 0), V(0, 1), V(0, 0.5)
zFillRt.offsetMin, zFillRt.offsetMax = V(0, 0), V(0, 0)
image(zFillGo, gold, false, sp.pill)
local zHandleArea = node(zTrackBox, 'HandleArea', 0, 0, zTrackW - 22, 28)
local zKnobGo = node(zHandleArea, 'Handle', 0, 0, 22, 22)
zKnobRt = zKnobGo:GetComponent(typeof(E.RectTransform))
local zKnobImg = image(zKnobGo, gold, true, sp.circle)
local zKnobCore = node(zKnobGo, 'Core', 0, 0, 8, 8)
image(zKnobCore, darkInk, false, sp.circle)
pcall(function()
local sl = zTrackBox:AddComponent(typeof(U.Slider))
sl.minValue = 10
sl.maxValue = 30
sl.wholeNumbers = true
sl.direction = U.Slider.Direction.LeftToRight
sl.fillRect = zFillRt
sl.handleRect = zKnobRt
sl.targetGraphic = zKnobImg
sl.value = math.floor((featState.zoomVal or 1.0) * 10 + 0.5)
local onSlide = function(rawV)
if zSyncing then return end
setZoomValue((tonumber(rawV) or 10) / 10, true)
end
callbacks[#callbacks + 1] = onSlide
sl.onValueChanged:AddListener(onSlide)
zSliderComp = sl
end)
local zTicks = { {1.0, '1.0x'}, {1.5, '1.5x'}, {2.0, '2.0x'}, {2.5, '2.5x'}, {3.0, '3.0x'} }
for _, tk in ipairs(zTicks) do
local tx = ((tk[1] - 1.0) / 2.0 - 0.5) * (zTrackW - 24)
label(zCard, 'ZT_' .. tk[2], tk[2], tx, -27, 42, 12, 9, silver, E.TextAnchor.MiddleCenter)
end
local function syncZoomSliderUI(val)
local frac = math.max(0, math.min(1, ((val or 1.0) - 1.0) / 2.0))
if zSliderComp then
zSyncing = true
pcall(function() zSliderComp.value = math.floor((val or 1.0) * 10 + 0.5) end)
zSyncing = false
else
if zFillRt then zFillRt.anchorMax = V(frac, 1) end
if zKnobRt then zKnobRt.anchoredPosition = V((frac - 0.5) * (zTrackW - 22), 0) end
end
end
label(tabMain, 'FooterLeft', '●  Kéo nút tròn [S] [TT] [BD] [AIM] [EDR] đến vị trí bất kỳ trên màn hình', -100, -198, 390, 18, 11, silver)
local hideHintBtn = node(tabMain, 'HideBtn', 226, -198, 136, 24)
button(hideHintBtn, goldSoft, togglePanel, sp.pill)
local hideTxt = label(hideHintBtn, 'Txt', 'Thu gọn Menu  ▲', 0, 0, 130, 22, 11, gold, E.TextAnchor.MiddleCenter)
hideTxt.fontStyle = E.FontStyle.Bold
pcall(function()
local espHdrCard = node(tabEsp, 'EspHeaderCard', 0, 100, 594, 44)
image(espHdrCard, velvetCard, false, sp.tile)
local espHdrTitle = label(espHdrCard, 'T', '◉  ESP RỜI — LWS2K6 (BẬT/TẮT TỪNG PHẦN)', -146, 9, 288, 20, 12, pearl)
espHdrTitle.fontStyle = E.FontStyle.Bold
local espHdrSub = label(espHdrCard, 'Sub', 'Mục nào tắt sẽ bỏ qua hoàn toàn — tối ưu FPS cao nhất', -146, -10, 288, 16, 10, silver)
local espAllBtn = node(espHdrCard, 'EspAllBtn', 76, 0, 84, 28)
button(espAllBtn, tileOff, function()
local anyOff = false
for _, v in pairs(lwsExt.espSub) do if v == 0 then anyOff = true; break end end
local nv = anyOff and 1 or 0
for k, pref in pairs(lwsExt.espPrefs) do
lwsExt.espSub[k] = nv
pcall(E.PlayerPrefs.SetInt, pref, nv)
end
pcall(E.PlayerPrefs.Save)
lwsExt.syncEsp()
if refreshEspTabUI then refreshEspTabUI() end
end, sp.pill)
local espAllTxt = label(espAllBtn, 'Lbl', 'Bật/Tắt hết', 0, 0, 80, 22, 10, pearl, E.TextAnchor.MiddleCenter)
espAllTxt.fontStyle = E.FontStyle.Bold
local espMasterBtn = node(espHdrCard, 'EspMaster', 208, 0, 154, 30)
local _, espMasterBg = button(espMasterBtn, tileOff, function()
featState.hackMap = (featState.hackMap == 0) and 1 or 0
_z0e()
refreshUI()
if refreshEspTabUI then refreshEspTabUI() end
end, sp.pill)
local espMasterTxt = label(espMasterBtn, 'Lbl', 'ESP: TẮT', 0, 0, 146, 24, 11, pearl, E.TextAnchor.MiddleCenter)
espMasterTxt.fontStyle = E.FontStyle.Bold
local ESP_TOGGLE_DEFS = {
{ key = 'box',          icon = '▣', title = 'ESP Khung & Avatar',   desc = 'Khung đỏ + mặt tướng khi ẩn sight',        x = -151, y =   48 },
{ key = 'hpBar',        icon = '▮', title = 'ESP Thanh Máu Địch',   desc = 'Thanh máu dọc bên cạnh khung đỏ',          x =  151, y =   48 },
{ key = 'hpText',       icon = '♥', title = 'ESP Số Máu (4.5k)',    desc = 'Số máu trên khung (tự mất khi lộ sight)',   x = -151, y =   -2 },
{ key = 'skillCd',      icon = '⏱', title = 'ESP Hồi Chiêu 4 Ô',    desc = 'Hồi chiêu + bổ trợ dưới chân tướng địch',  x =  151, y =   -2 },
{ key = 'enemyBar',     icon = '★', title = 'Thanh 5 Tướng + Bổ Trợ', desc = '5 avatar địch, chiêu cuối & bổ trợ cố định', x = -151, y =  -52 },
{ key = 'heroMm',       icon = '◎', title = 'ESP Minimap Tướng',    desc = 'Hiện icon tướng địch ẩn sight trên map',    x =  151, y =  -52 },
{ key = 'jungle3d',     icon = '◈', title = 'ESP Máu Quái 3D',      desc = 'Vàng: Rồng/Tà • Xanh: Bùa • Trắng: Quái',  x = -151, y = -102 },
{ key = 'jungleMm',     icon = '●', title = 'Minimap Quái Rừng',    desc = 'Phân màu Rồng/Tà (vàng), Bùa (xanh), Quái', x =  151, y = -102 },
{ key = 'bossBuffOnly', icon = '◆', title = 'Lọc: Chỉ Rồng & Bùa',  desc = 'Ẩn quái nhỏ, chỉ hiện Rồng/Tà & 2 Bùa',     x = -151, y = -152 },
}
local espToggleCards = {}
for _, td in ipairs(ESP_TOGGLE_DEFS) do
local cNode = node(tabEsp, 'EspCard_' .. td.key, td.x, td.y, 291, 44)
local _, cBg = button(cNode, tileOff, function()
lwsExt.espSub[td.key] = (lwsExt.espSub[td.key] == 0) and 1 or 0
pcall(function()
E.PlayerPrefs.SetInt(lwsExt.espPrefs[td.key], lwsExt.espSub[td.key])
E.PlayerPrefs.Save()
end)
lwsExt.syncEsp()
if refreshEspTabUI then refreshEspTabUI() end
end, sp.tile)
local icBg = node(cNode, 'IcBg', -122, 0, 32, 32)
local icImg = image(icBg, goldSoft, false, sp.circle)
local icTxt = label(icBg, 'I', td.icon, 0, 0, 30, 30, 14, gold, E.TextAnchor.MiddleCenter)
icTxt.fontStyle = E.FontStyle.Bold
local tLbl = label(cNode, 'T', td.title, -14, 9, 172, 18, 11, pearl)
tLbl.fontStyle = E.FontStyle.Bold
local dLbl = label(cNode, 'D', td.desc, -14, -9, 172, 15, 9, silver)
local stPill = node(cNode, 'St', 106, 0, 58, 24)
local stBg = image(stPill, switchOffTrk, false, sp.pill)
local stTxt = label(stPill, 'L', 'ON', 0, 0, 54, 20, 10, darkInk, E.TextAnchor.MiddleCenter)
stTxt.fontStyle = E.FontStyle.Bold
espToggleCards[td.key] = { bg = cBg, icImg = icImg, icTxt = icTxt, stBg = stBg, stTxt = stTxt }
end
label(tabEsp, 'EspFooterLeft', '●  Bật công tắc tổng ESP (Tab Chính hoặc phía trên) để kích hoạt bộ ESP', -100, -198, 390, 18, 11, silver)
local espHideBtn = node(tabEsp, 'EspHideBtn', 226, -198, 136, 24)
button(espHideBtn, goldSoft, togglePanel, sp.pill)
local espHideTxt = label(espHideBtn, 'Txt', 'Thu gọn Menu  ▲', 0, 0, 130, 22, 11, gold, E.TextAnchor.MiddleCenter)
espHideTxt.fontStyle = E.FontStyle.Bold
refreshEspTabUI = function()
pcall(function()
local on = (featState.hackMap ~= 0)
espMasterBg.color = on and gold or tileOff
espMasterTxt.color = on and darkInk or pearl
espMasterTxt.text = on and 'ESP: ĐANG BẬT' or 'ESP: TẮT'
local enabledCnt = 0
for key, w in pairs(espToggleCards) do
local subOn = (lwsExt.espSub[key] ~= 0)
if subOn then enabledCnt = enabledCnt + 1 end
w.bg.color = subOn and tileOn or tileOff
w.icImg.color = subOn and goldSoft or C(.18, .19, .23, 1)
w.icTxt.color = subOn and gold or silver
w.stBg.color = subOn and gold or switchOffTrk
w.stTxt.color = subOn and darkInk or silver
w.stTxt.text = subOn and 'BẬT' or 'TẮT'
end
espAllTxt.text = (enabledCnt == 10) and 'Tắt hết' or 'Bật hết'
end)
end
end)
pcall(function()
local aimHdrCard = node(tabAim, 'AimHeaderCard', 0, 100, 594, 46)
image(aimHdrCard, velvetCard, false, sp.tile)
local aimCardTitle = label(aimHdrCard, 'T', '⊕  AIM ĐOÁN HƯỚNG BẬC 2 — 25 TƯỚNG', -148, 9, 280, 20, 12, pearl)
aimCardTitle.fontStyle = E.FontStyle.Bold
local aimHeroBadge = label(aimHdrCard, 'HeroInfo', 'Preset: Tự động • Ping +40 • Khi dùng chiêu', -148, -10, 280, 16, 9, silver)
local aimNoSightBtn = node(aimHdrCard, 'AimNoSight', 64, 0, 128, 30)
local _, aimNoSightBg = button(aimNoSightBtn, tileOff, function()
featState.aimNoSight = (featState.aimNoSight == 0) and 1 or 0
pcall(function()
E.PlayerPrefs.SetInt(lwsExt.aimNoSightPref, featState.aimNoSight)
local active = (featState.aim ~= 0 and featState.aimLive ~= 0)
_z1f(active)
E.PlayerPrefs.Save()
end)
if refreshAimTabUI then refreshAimTabUI() end
end, sp.pill)
local aimNoSightTxt = label(aimNoSightBtn, 'Lbl', 'Aim Bụi: TẮT', 0, 0, 122, 24, 10, pearl, E.TextAnchor.MiddleCenter)
aimNoSightTxt.fontStyle = E.FontStyle.Bold
local aimMasterBtn = node(aimHdrCard, 'AimMaster', 210, 0, 148, 30)
local _, aimMasterBg = button(aimMasterBtn, tileOff, function()
featState.aim = (featState.aim == 0) and 1 or 0
if featState.aim ~= 0 then
featState.aimLive = 1
pcall(E.PlayerPrefs.SetInt, aimLivePref, 1)
end
_z0e()
refreshUI()
if refreshAimTabUI then refreshAimTabUI() end
end, sp.pill)
local aimMasterTxt = label(aimMasterBtn, 'Lbl', 'AIM: TẮT', 0, 0, 142, 24, 11, pearl, E.TextAnchor.MiddleCenter)
aimMasterTxt.fontStyle = E.FontStyle.Bold
local modeCard = node(tabAim, 'AimModeCard', 0, 38, 594, 64)
image(modeCard, velvetCard, false, sp.tile)
local modeHdr = label(modeCard, 'Title', '✦  MỤC TIÊU AIM (LIVE)', -186, 19, 200, 18, 11, gold)
modeHdr.fontStyle = E.FontStyle.Bold
local modeDescLbl = label(modeCard, 'Desc', 'Ưu tiên địch gần tia kỹ năng nhất (Khuyên dùng)', 106, 19, 360, 16, 10, silver, E.TextAnchor.MiddleRight)
local aimModeBtns = {}
for idx, md in ipairs(AIM_TARGET_MODES) do
local bx = -216 + (idx - 1) * 144
local mBtn = node(modeCard, 'AimMode_' .. md.id, bx, -11, 134, 28)
local _, mBg = button(mBtn, tileOff, function()
featState.aimTargetMode = md.id
pcall(function()
E.PlayerPrefs.SetInt(aimTargetModePref, md.id)
E.PlayerPrefs.SetInt('iFix.AIM.TargetMode.v1', md.id)
E.PlayerPrefs.Save()
end)
if refreshAimTabUI then refreshAimTabUI() end
end, sp.pill)
local mTxt = label(mBtn, 'Lbl', md.label, 0, 0, 128, 24, 11, pearl, E.TextAnchor.MiddleCenter)
mTxt.fontStyle = E.FontStyle.Bold
aimModeBtns[md.id] = { bg = mBg, txt = mTxt, desc = md.desc }
end
local tuneCard = node(tabAim, 'AimTuneCard', 0, -32, 594, 66)
image(tuneCard, velvetCard, false, sp.tile)
local drawHdr = label(tuneCard, 'DrawHdr', '✦  ĐƯỜNG KẺ AIM', -148, 19, 270, 18, 11, gold, E.TextAnchor.MiddleLeft)
drawHdr.fontStyle = E.FontStyle.Bold
local leadHdr = label(tuneCard, 'LeadHdr', '✦  BÙ PING / ĐỘ CHUẨN', 152, 19, 270, 18, 11, gold, E.TextAnchor.MiddleLeft)
leadHdr.fontStyle = E.FontStyle.Bold
local aimDrawBtns = {}
for idx, dm in ipairs(AIM_DRAW_MODES) do
local bx = -240 + (idx - 1) * 92
local dBtn = node(tuneCard, 'AimDraw_' .. dm.id, bx, -11, 86, 28)
local _, dBg = button(dBtn, tileOff, function()
featState.aimDrawMode = dm.id
pcall(function()
E.PlayerPrefs.SetInt(aimDrawModePref, dm.id)
local active = (featState.aim ~= 0 and featState.aimLive ~= 0)
_z1f(active)
E.PlayerPrefs.Save()
end)
if refreshAimTabUI then refreshAimTabUI() end
end, sp.pill)
local dTxt = label(dBtn, 'Lbl', dm.label, 0, 0, 82, 24, 10, pearl, E.TextAnchor.MiddleCenter)
dTxt.fontStyle = E.FontStyle.Bold
aimDrawBtns[dm.id] = { bg = dBg, txt = dTxt, name = dm.name }
end
local aimLeadBtns = {}
for idx, lm in ipairs(AIM_LEAD_MODES) do
local bx = 56 + (idx - 1) * 92
local lBtn = node(tuneCard, 'AimLead_' .. lm.id, bx, -11, 86, 28)
local _, lBg = button(lBtn, tileOff, function()
featState.aimLeadMode = lm.id
pcall(function()
E.PlayerPrefs.SetInt(aimLeadModePref, lm.id)
_z7d(lastAimHeroId > 0 and lastAimHeroId or 0)
E.PlayerPrefs.Save()
end)
if refreshAimTabUI then refreshAimTabUI() end
end, sp.pill)
local lTxt = label(lBtn, 'Lbl', lm.label, 0, 0, 82, 24, 10, pearl, E.TextAnchor.MiddleCenter)
lTxt.fontStyle = E.FontStyle.Bold
aimLeadBtns[lm.id] = { bg = lBg, txt = lTxt, name = lm.name }
end
local edrasCard = node(tabAim, 'EdrasCard', -151, -98, 291, 52)
image(edrasCard, velvetCard, false, sp.tile)
local edrIconBg = node(edrasCard, 'IconBg', -124, 0, 30, 30)
local edrIconImg = image(edrIconBg, goldSoft, false, sp.circle)
local edrIconTxt = label(edrIconBg, 'I', '⚡', 0, 0, 28, 28, 14, gold, E.TextAnchor.MiddleCenter)
edrIconTxt.fontStyle = E.FontStyle.Bold
local edrTitle = label(edrasCard, 'Title', 'AUTO EDRAS [EDR]', -24, 10, 156, 17, 11, pearl)
edrTitle.fontStyle = E.FontStyle.Bold
local edrStatusLbl = label(edrasCard, 'Status', 'Combo hủy chiêu (0% FPS)', -24, -9, 156, 15, 9, silver)
local edrToggleBtn = node(edrasCard, 'EdrasToggle', 100, 0, 76, 28)
local _, edrToggleBg = button(edrToggleBtn, tileOff, function()
featState.edras = (featState.edras == 0) and 1 or 0
if featState.edras ~= 0 then
featState.edrasLive = 1
pcall(E.PlayerPrefs.SetInt, edrasLivePref, 1)
elseif meoEdras then
meoEdras.reset()
end
_z0e()
if refreshAimTabUI then refreshAimTabUI() end
end, sp.pill)
local edrToggleTxt = label(edrToggleBtn, 'Lbl', 'TẮT', 0, 0, 72, 22, 10, pearl, E.TextAnchor.MiddleCenter)
edrToggleTxt.fontStyle = E.FontStyle.Bold
local floCard = node(tabAim, 'FloV1Card', 151, -98, 291, 52)
image(floCard, velvetCard, false, sp.tile)
local floIconBg = node(floCard, 'IconBg', -124, 0, 30, 30)
local floIconImg = image(floIconBg, C(.18, .19, .23, 1), false, sp.circle)
local floIconTxt = label(floIconBg, 'I', '✿', 0, 0, 28, 28, 14, silver, E.TextAnchor.MiddleCenter)
floIconTxt.fontStyle = E.FontStyle.Bold
local floTitle = label(floCard, 'Title', 'AUTO FLO V1 [FLO]', -24, 10, 156, 17, 11, pearl)
floTitle.fontStyle = E.FontStyle.Bold
local floStatusLbl = label(floCard, 'Status', 'Full Auto • C1 + Nhặt hoa + ĐT + C2', -24, -9, 156, 15, 9, silver)
local floToggleBtn = node(floCard, 'FloV1Toggle', 100, 0, 76, 28)
local _, floToggleBg = button(floToggleBtn, tileOff, function()
lwsExt.floV1 = (lwsExt.floV1 == 0) and 1 or 0
if lwsExt.floV1 ~= 0 then
lwsExt.floLive = 1
pcall(E.PlayerPrefs.SetInt, lwsExt.floLivePref, 1)
elseif lwsExt.meoFlo then
lwsExt.meoFlo.reset()
end
_z0e()
if refreshAimTabUI then refreshAimTabUI() end
end, sp.pill)
local floToggleTxt = label(floToggleBtn, 'Lbl', 'TẮT', 0, 0, 72, 22, 10, pearl, E.TextAnchor.MiddleCenter)
floToggleTxt.fontStyle = E.FontStyle.Bold
local bugCard = node(tabAim, 'BugSkillCard', 0, -156, 594, 52)
image(bugCard, velvetCard, false, sp.tile)
local bugIconBg = node(bugCard, 'IconBg', -266, 0, 34, 34)
local bugIconImg = image(bugIconBg, C(.18, .19, .23, 1), false, sp.circle)
local bugIconTxt = label(bugIconBg, 'I', '⌖', 0, 0, 32, 32, 16, silver, E.TextAnchor.MiddleCenter)
