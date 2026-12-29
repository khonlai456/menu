local function finite(v)
return type(v) == 'number' and v == v and math_abs(v) < math_huge
end
local function num(v)
if type(v) == 'number' then
return (v == v and math_abs(v) < math_huge) and v or nil
end
if v == nil then return nil end
local n = tonumber(v)
if finite(n) then return n end
local ok, res = pcall(callToInt, v)
if ok then
n = tonumber(res)
if finite(n) then return n end
end
n = tonumber(tostring(v))
return finite(n) and n or nil
end
local function live(o)
if o == nil then return false end
local ok, dead = pcall(callEqualsNil, o)
return not ok or not dead
end
local function _z66(now)
if M.legacyDone then return end
if now < M.nextLegacyCheck and now >= M.nextLegacyCheck - 3.0 then return end
M.nextLegacyCheck = now + 0.50
pcall(function()
local P = U.PlayerPrefs
local vd = rawget(_G, _S[30])
if type(vd) == 'table' then
if type(vd.acePermissions) == 'table' then
vd.acePermissions.esp = false
vd.acePermissions.skilltext = false
vd.acePermissions.profile = false
vd.acePermissions.rank = false
vd.acePermissions.equip = true
end
if type(vd.rank) == 'table' then
vd.rank.enabled = false
vd.rank.notified = true
vd.rank.rows = {}
vd.rank.collect = function() return false end
vd.rank.render = function() return '' end
end
if type(vd.rankTick) == 'function' then
vd.rankTick = function() end
end
if type(vd.rankScheduler) == 'table' then
vd.rankScheduler.pulse = function() end
end
if type(vd.profile) == 'table' then
vd.profile.enabled = function() return false end
vd.profile.snapshot = function() return {} end
vd.profile.rows = {}
end
if not vd.__meoLegacySuppressed then
vd.__meoLegacySuppressed = true
if type(vd.menu) == 'table' and type(vd.menu.set) == 'function' then
local origSet = vd.menu.set
vd.menu.set = function(feature, value, ...)
if feature == 'profile' or feature == 'equip' then return '' end
if feature == 'esp' or feature == 'skilltext' or feature == 'rank' then
value = false
end
return origSet(feature, value, ...)
end
pcall(vd.menu.set, 'esp', false)
pcall(vd.menu.set, 'skilltext', false)
pcall(vd.menu.set, 'rank', false)
end
if type(vd.enemySkills) == 'table' then
if type(vd.enemySkills.cleanup) == 'function' then
pcall(vd.enemySkills.cleanup)
end
if type(vd.enemySkills.cleanupForMatchEnd) == 'function' then
pcall(vd.enemySkills.cleanupForMatchEnd)
end
vd.enemySkills.pulse = function() end
end
for _, lk in ipairs({'minimap', 'ultimate', 'reportScheduler', 'exportImage', 'diagnosticFeed', 'fullScheduler', 'lifecycle', 'memoryGuard', 'processBudget', 'continuousCleanup'}) do
local lv = vd[lk]
if type(lv) == 'table' then
if type(lv.pulse) == 'function' then lv.pulse = function() end end
if type(lv.cosmetics) == 'function' then lv.cosmetics = function() end end
end
end
if type(vd.keyUi) == 'table' then
if type(vd.keyUi.stop) == 'function' then pcall(vd.keyUi.stop) end
vd.keyUi.pulse = function() end
vd.keyUi.listener = function() end
end
if type(vd.menuStartup) == 'table' then vd.menuStartup.wake = function() return false end; vd.menuStartup = nil end
if type(vd.keyUi) == 'table' then vd.keyUi.subscribed = false; vd.keyUi = nil end
vd.tick = function() end
vd.menuTick = function() end
for _, ck in ipairs({'chat', 'chatCmd', 'commands', 'chatCommands', 'onChat'}) do
local cv = vd[ck]
if type(cv) == 'function' then
vd[ck] = function() end
elseif type(cv) == 'table' then
if type(cv.enabled) == 'function' then cv.enabled = function() return false end else cv.enabled = false end
if type(cv.pulse) == 'function' then cv.pulse = function() end end
if type(cv.handle) == 'function' then cv.handle = function() return false end end
end
end
M.legacyDone = true
end
if type(vd.api) == 'table' and type(vd.api.account) == 'function' then
local okAcc, acc = pcall(vd.api.account)
if okAcc and type(acc) == 'string' and acc ~= '' then
local rkKey = _S[36] .. acc .. '.Enabled'
if P.GetInt(rkKey, 0) ~= 0 then
P.SetInt(rkKey, 0)
end
end
end
end
if P.GetInt('__ifxEnemyEspEnabledV1', 0) ~= 0 then
P.SetInt('__ifxEnemyEspEnabledV1', 0)
end
if P.GetFloat(_S[32], 0) > 0 then
P.SetFloat(_S[32], 0)
end
if P.GetInt(_S[37], 0) ~= 0 then
P.SetInt(_S[37], 0)
end
local oldSkillRoot = U.GameObject.Find(_S[38])
if live(oldSkillRoot) then
oldSkillRoot:SetActive(false)
U.Object.Destroy(oldSkillRoot)
end
end)
end
local mmSysCache = nil
local function getMiniMapSys()
if mmSysCache ~= nil then return mmSysCache end
mmSysCache = fast(fast(fast(fast(CS, 'Assets'), 'Scripts'), 'GameSystem'), 'MiniMapSysUT')
return mmSysCache
end
local function resolveHeroHud(record, lk)
if lk == nil then return nil end
if record.hud ~= nil and live(record.mmPtrGo) and live(record.mmPtrTr) and live(record.mmHeadTr) then
return record.hud
end
local hud = safe(lk, 'HudControl')
if hud == nil then return nil end
local ptrGo = safe(hud, 'm_mapPointer_small')
local ptrTr = safe(hud, 'm_mapPointer_small_Trans')
local headTr = safe(hud, 'm_heroHead_small_Trans')
if not live(ptrGo) or not live(ptrTr) or not live(headTr) then return nil end
local headGo = fast(headTr, 'gameObject')
record.hud = hud
record.mmPtrGo = ptrGo
record.mmPtrTr = ptrTr
record.mmHeadTr = headTr
record.mmHeadGo = headGo
return hud
end
local function _z17(record)
if not record or not record.mmForced then return end
record.mmForced = false
record.mmHas = false
record.mmLastHp = nil
if record.linker ~= nil and fast(record.linker, 'bVisible') == true then return end
if live(record.mmPtrGo) then pcall(setActive, record.mmPtrGo, false) end
if live(record.mmHeadGo) then pcall(setActive, record.mmHeadGo, false) end
end
local function _z16(record, actor, lk, blend)
local mmSys = getMiniMapSys()
if mmSys == nil then return false end
local hud = resolveHeroHud(record, lk)
if hud == nil then return false end
local p = fast(actor, 'location')
if p == nil then return false end
local x, y, z = num(fast(p, 'x')), num(fast(p, 'y')), num(fast(p, 'z'))
if not x or not y or not z then return false end
x, y, z = x * 0.001, y * 0.001, z * 0.001
local ok, mapPos = pcall(mmPos2, mmSys, x, y, z)
if not ok or mapPos == nil then
ok, mapPos = pcall(mmPos4, mmSys, x, y, z)
end
if not ok or mapPos == nil then return false end
local tx, ty, tz = num(fast(mapPos, 'x')), num(fast(mapPos, 'y')), num(fast(mapPos, 'z'))
if not tx or not ty or not tz then return false end
if not record.mmHas or math_abs(tx - record.mmX) > 25 or math_abs(ty - record.mmY) > 25 then
record.mmX, record.mmY, record.mmZ = tx, ty, tz
record.mmHas = true
else
record.mmX = record.mmX + (tx - record.mmX) * blend
record.mmY = record.mmY + (ty - record.mmY) * blend
record.mmZ = record.mmZ + (tz - record.mmZ) * blend
end
if fast(record.mmPtrGo, 'activeSelf') ~= true then pcall(setActive, record.mmPtrGo, true) end
if live(record.mmHeadGo) and fast(record.mmHeadGo, 'activeSelf') ~= true then pcall(setActive, record.mmHeadGo, true) end
local posVec = v3(record.mmX, record.mmY, record.mmZ)
pcall(setTfPos, record.mmPtrTr, posVec)
pcall(setTfPos, record.mmHeadTr, posVec)
local ratio = record.healthRatio
if finite(ratio) and (record.mmLastHp == nil or math_abs(ratio - record.mmLastHp) >= 0.01) then
record.mmLastHp = ratio
pcall(_z6c, hud, ratio)
end
record.mmForced = true
return true
end
local uiFormCamCache = nil
local function getUiFormCamera()
if uiFormCamCache ~= nil and live(uiFormCamCache) then return uiFormCamCache end
uiFormCamCache = nil
pcall(function()
local uiMgr = fast(fast(fast(fast(CS, 'Assets'), 'Scripts'), 'UI'), 'CUIManager')
local inst = uiMgr and (fast(uiMgr, 'instance') or call0(uiMgr, 'GetInstance'))
local cam = inst and fast(inst, 'FormCamera')
if live(cam) then uiFormCamCache = cam end
end)
return uiFormCamCache
end
local function _z10(mmSys, isMini, x, y, z, width, height)
if mmSys == nil then return nil end
local ok, mapPos, sx, sy = pcall(mmPos4Ex, mmSys, x, y, z, isMini)
if ok and finite(sx) and finite(sy) and (sx ~= 0 or sy ~= 0)
and sx >= 0 and sx <= width and sy >= 0 and sy <= height then
return sx, sy
end
if not ok or mapPos == nil then
ok, mapPos = pcall(mmPos2, mmSys, x, y, z)
end
if ok and mapPos ~= nil then
local fCam = getUiFormCamera()
if fCam ~= nil then
local okP, pt = pcall(_z6d, fCam, mapPos.x, mapPos.y, mapPos.z)
if okP and pt ~= nil and finite(pt.x) and finite(pt.y)
and pt.x >= 0 and pt.x <= width and pt.y >= 0 and pt.y <= height then
return pt.x, pt.y
end
end
end
return nil
end
local function inBattle()
local framework = fast(fast(CS, 'Kyrios'), 'KyriosFramework')
if fast(framework, 'IsRunning') == true then return true end
local b = rawget(_G, 'N')
b = b and fast(fast(b, 'BattleLogic'), 'instance')
return fast(b, 'isRuning') == true
end
local function usable(world, host, manager, camera, width, height)
return world ~= nil and host ~= nil and manager ~= nil and live(camera)
and finite(width) and finite(height) and width > 0 and height > 0
end
local logicCache, logicUntil
local function findLogic(observer, now)
if observer and observer.api and observer.api.logic then
local ok, world = pcall(observer.api.logic, now)
if ok and world then return world end
end
if logicUntil and now < logicUntil and now >= logicUntil - 0.5 then return logicCache end
logicUntil = now + 0.5
logicCache = nil
local ok, world = pcall(function()
local kind = typeof(CS.NucleusDrive.Logic.LLogicCore)
local fld = kind.BaseType:GetField('s_instance', 56)
local core = fld and fld:GetValue(nil)
local desks = safe(core, 'instances')
desks = safe(desks, 'Context') or desks
local count = num(safe(desks, 'Count') or safe(desks, 'Length'))
if not count or count < 0 or count > 16 then return nil end
local result
for i = 0, count - 1 do
local desk = safe(desks, i)
if not desk then
local okItem, it = pcall(getItem, desks, i)
if okItem then desk = it end
end
local current = safe(desk, 'mainBattleLogic')
if current then
if result then return nil end
result = current
end
end
return result
end)
if ok then logicCache = world; return world end
end
local function getContext(now)
if M._ctxUntil and now < M._ctxUntil and now >= M._ctxUntil - 1.0 and M._ctxCam and live(M._ctxCam) and M._ctxWorld and M._ctxHost and M._ctxMgr then
return M._ctxWorld, M._ctxHost, M._ctxMgr, M._ctxCam, M._ctxW, M._ctxH
end
local vd = rawget(_G, _S[30])
local observer = vd and vd.enemySkills
if observer and observer.api and observer.api.context then
local ok, world, host, manager, camera, width, height = pcall(observer.api.context)
if ok and usable(world, host, manager, camera, width, height) then
M.source = 'logic'
M._ctxWorld, M._ctxHost, M._ctxMgr, M._ctxCam, M._ctxW, M._ctxH, M._ctxUntil = world, host, manager, camera, width, height, now + 0.25
return world, host, manager, camera, width, height
end
end
local framework = fast(fast(CS, 'Kyrios'), 'KyriosFramework')
local host = safe(framework, 'hostLogic')
local camera = fast(U.Camera, 'main')
local width, height = num(U.Screen.width), num(U.Screen.height)
local world = findLogic(observer, now)
local manager = safe(world, 'gameActorMgr')
if usable(world, host, manager, camera, width, height) then
M.source = 'logic'
return world, host, manager, camera, width, height
end
manager = safe(framework, 'actorManager')
if inBattle() and usable(manager, host, manager, camera, width, height) then
M.source = 'linker'
return manager, host, manager, camera, width, height
end
M.source = nil
end
local function unwrap(handle)
if handle == nil then return nil end
if fast(handle, 'HasValue') == false then return nil end
return fast(handle, 'handle') or handle
end
local function fetchLinker(id, source, actor)
if source == 'linker' then return actor end
local ok, h = pcall(getLinkerById, id)
if not ok or h == nil then return nil end
local lk = unwrap(h)
if lk ~= nil and num(fast(lk, 'ObjID')) == id then return lk end
return nil
end
local function _z12(record, actor, now)
local lk = record.linker
if lk ~= nil and fast(lk, 'isRecycled') == true then
if record.kind == 'jungle' then record.linkerRecycled = true end
lk = nil
record.linker = nil
record.linkerTf = nil
record.hud = nil
end
if lk == nil and now >= (record.nextLinkerTry or 0) then
record.nextLinkerTry = now + ((record.kind == 'jungle' and record.linkerRecycled) and 1.0 or 0.20)
lk = fetchLinker(record.id, record.source, actor)
record.linker = lk
record.linkerTf = lk and fast(lk, 'myTransform') or nil
if lk ~= nil and fast(lk, 'isRecycled') ~= true and num(fast(lk, 'ObjID')) == record.id then
record.hadLinker = true
record.linkerRecycled = false
end
end
if lk ~= nil and fast(lk, 'bVisible') == true then
return true, lk
end
return false, lk
end
local function _z13(record, now)
local actor = record.actor
if actor == nil then
actor = unwrap(record.handle)
record.actor = actor
record.liveHp = nil
record.nextLiveHp = nil
end
if actor == nil or fast(actor, 'isRecycled') == true or num(fast(actor, 'ObjID')) ~= record.id then
record.actor = nil
record.liveHp = nil
record.nextLiveHp = nil
return nil
end
local ctrl = record.ctrl
if ctrl == nil then ctrl = safe(actor, 'ActorControl'); record.ctrl = ctrl end
if fast(ctrl, 'IsDeadState') == true or fast(ctrl, 'IsFakeDead') == true or fast(ctrl, 'bIsLifeDead') == true then
record.liveHp = nil
return nil
end
local val = record.val
if val == nil then val = safe(actor, 'ValueComponent'); record.val = val end
local hp = record.liveHp
if now == nil or hp == nil or record.nextLiveHp == nil or now >= record.nextLiveHp or now < record.nextLiveHp - 1.0 then
hp = num(fast(val, 'actorHp'))
record.liveHp = hp
if now ~= nil then record.nextLiveHp = now + (record.kind == 'heroes' and 0.05 or 0.12) end
end
if not finite(hp) or hp <= 0 then return nil end
return actor, hp
end
local function updateHealth(record, now, currentHp)
if record.nextHp and now < record.nextHp and record.healthRatio ~= nil then return end
record.nextHp = now + (record.kind == 'jungle' and 0.10 or 0.05)
local val = record.val
local current = currentHp or num(fast(val, 'actorHp'))
if not finite(current) or current < 0 then
record.health, record.maxHealth, record.healthRatio = nil, nil, nil
return
end
local total = record.maxHealth
if not finite(total) or total <= 0 or current > total then
total = num(fast(val, 'actorHpTotal'))
end
if finite(total) and total > 0 then
record.health = current
record.maxHealth = total
record.healthRatio = math_max(0, math_min(1, current / total))
return
end
local ok, rate = pcall(call0, val, 'GetHpRate')
rate = ok and num(rate) or nil
if finite(rate) and rate >= 0 and rate <= 1 then
record.health = current
record.healthRatio = rate
end
end
local function readStrField(cfg, nameKey, bytesKey)
local val = fast(cfg, nameKey)
if type(val) == 'string' and val ~= '' then return val:gsub('%z.*$', '') end
local bytes = (bytesKey and fast(cfg, bytesKey)) or val
if bytes == nil then return nil end
local n = num(fast(bytes, 'Length'))
if not n or n < 1 or n > 512 then return nil end
local chars = {}
for i = 0, n - 1 do
local b = num(fast(bytes, i))
if not b or b == 0 then break end
if b < 0 then b = b + 256 end
if b > 255 then return nil end
chars[#chars + 1] = string.char(b)
end
return table.concat(chars)
end
local function toUInt32(n)
local ok, u = pcall(CS.System.Convert.ToUInt32, math_floor(n))
return ok and u or math_floor(n)
end
local function loadPrefabSpriteAndMat(util, fullPath)
if type(fullPath) ~= 'string' or fullPath == '' then return nil, nil end
local okPref, prefab = pcall(util.GetSpritePrefeb, fullPath, true, false)
if not okPref or not live(prefab) then return nil, nil end
local okSp, sp = pcall(util.GetSpriteByPrefab, prefab)
if not okSp or not live(sp) then return nil, nil end
local mat = nil
pcall(function()
local sr = prefab:GetComponent(typeof(U.SpriteRenderer))
if live(sr) then
mat = sr.sharedMaterial or sr.material
end
if not live(mat) then
local img = prefab:GetComponent(typeof(U.UI.Image))
if live(img) then mat = img.material end
end
end)
return sp, live(mat) and mat or nil
end
local function tryLoadPrefabSprite(util, fullPath)
local sp = loadPrefabSpriteAndMat(util, fullPath)
return sp
end
local function resolveHeroIconAsset(heroId, skinId, linker)
local util = fast(fast(fast(fast(CS, 'Assets'), 'Scripts'), 'UI'), 'CUIUtility')
if util == nil then return nil end
local candidates, seenPath = {}, {}
local function addCand(p, isCirc)
if type(p) == 'string' and p ~= '' and not seenPath[p] then
seenPath[p] = true
candidates[#candidates + 1] = { path = p, isCircular = isCirc == true }
end
end
if linker ~= nil and live(linker) then
local kn = fast(fast(fast(fast(CS, 'Assets'), 'Scripts'), 'GameSystem'), 'KillNotifyUT')
if kn ~= nil then
local okK, kp = pcall(kn.GetHero_Icon, linker, true)
if okK and type(kp) == 'string' and kp ~= '' then addCand(kp, true) end
local okK2, kp2 = pcall(kn.GetHero_Icon, linker, false)
if okK2 and type(kp2) == 'string' and kp2 ~= '' then addCand(kp2, false) end
end
end
if finite(heroId) and heroId > 0 then
local tus = fast(fast(fast(fast(CS, 'Assets'), 'Scripts'), 'GameSystem'), 'CTeamUpSystem')
if tus ~= nil then
local okT, tp = pcall(tus.GetTeamUpHeadIconPathByID, toUInt32(heroId), true)
if okT and type(tp) == 'string' and tp ~= '' then addCand(tp, true) end
end
local ids, seenId = {}, {}
local function addId(v)
local n = num(v)
if finite(n) and n > 0 and not seenId[n] then seenId[n] = true; ids[#ids + 1] = n end
end
local skinInfo = fast(fast(fast(fast(CS, 'Assets'), 'Scripts'), 'GameSystem'), 'CSkinInfo')
if skinInfo ~= nil then
if finite(skinId) and skinId > 0 then
local ok1, id1 = pcall(skinInfo.GetHeroSkinID, toUInt32(heroId), toUInt32(skinId))
if ok1 then addId(id1) end
end
local ok0, id0 = pcall(skinInfo.GetHeroSkinID, toUInt32(heroId), toUInt32(0))
if ok0 then addId(id0) end
end
addId(heroId)
addId(math_floor(heroId) * 100)
local getSqPath = fast(util, 'GetSquareHeroIconPath')
if getSqPath ~= nil then
for i = 1, #ids do
local cid = ids[i]
local okP, path = pcall(getSqPath, toUInt32(cid))
if not okP or type(path) ~= 'string' or path == '' then okP, path = pcall(getSqPath, cid) end
if okP and type(path) == 'string' and path ~= '' then addCand(path, false) end
end
end
local gdm = fast(fast(fast(fast(CS, 'Assets'), 'Scripts'), 'Framework'), 'GameDataMgr')
local hbin = gdm and fast(gdm, 'heroDatabin')
if hbin ~= nil then
local okCfg, cfg = pcall(call1, hbin, 'GetDataByKey', toUInt32(heroId))
local pic = (okCfg and cfg ~= nil) and readStrField(cfg, 'szImagePath', 'szImagePath_ByteArray') or nil
if type(pic) == 'string' and pic ~= '' then
local common = fast(fast(fast(fast(CS, 'Assets'), 'Scripts'), 'GameSystem'), 'CUICommonSystem')
if common ~= nil then
local okH, hp = pcall(common.GetHeroHeadIconPath, pic)
if okH and type(hp) == 'string' and hp ~= '' then addCand(hp, false) end
end
end
end
end
for i = 1, #candidates do
local c = candidates[i]
local sp, mat = loadPrefabSpriteAndMat(util, c.path)
if sp ~= nil then
return { path = c.path, sprite = sp, material = mat, isCircular = c.isCircular }
end
end
return nil
end
local function _z68(img, entry)
if img == nil or entry == nil then return false end
if type(entry.path) == 'string' and entry.path ~= '' then
local imgExt = fast(fast(fast(fast(CS, 'Assets'), 'Scripts'), 'UI'), 'ImageExtension')
if imgExt ~= nil then
local ok = pcall(imgExt.SetSprite, img, entry.path)
if ok and live(img.sprite) then return true end
end
local ok2 = pcall(call1, img, 'SetSprite', entry.path)
if ok2 and live(img.sprite) then return true end
end
if live(entry.sprite) then
img.sprite = entry.sprite
if live(entry.material) then
pcall(function() img.material = entry.material end)
end
return true
end
return false
end
local function queueHeroSprite(record, now)
local key = record.heroKey
if not key or M.heroSpriteQueued[key] then return end
local cached = M.heroSpriteCache[key]
if cached and (live(cached.sprite) or now < cached.retry) then return end
if #M.heroSpriteQueue >= 12 then return end
M.heroSpriteQueue[#M.heroSpriteQueue + 1] = {
key = key,
heroId = record.heroId or 0,
skinId = record.skinId or 0,
linker = record.linker,
}
M.heroSpriteQueued[key] = true
end
local slotEnumCache = {}
local function getSlotEnum(idx)
local e = slotEnumCache[idx]
if e ~= nil then return e end
local sst = fast(CS, 'SkillSlotType')
e = sst and fast(sst, 'SLOT_SKILL_' .. idx) or nil
slotEnumCache[idx] = e or false
return e
end
local function readSkillId(slot)
if slot == nil then return 0 end
local ok, v = pcall(call0, slot, 'GetCurSkillID')
local n = ok and num(v) or nil
if n and n > 0 then return n end
n = num(fast(slot, 'CurSkillID'))
if n and n > 0 then return n end
local sk = fast(slot, 'RealSkillObj') or fast(slot, 'SkillObj') or fast(slot, 'NextSkillObj') or fast(slot, 'InitSkillObj')
if sk ~= nil then
local sid = num(fast(sk, 'SkillID'))
if sid and sid > 0 then return sid end
local scfg = fast(sk, 'cfgData')
sid = scfg and num(fast(scfg, 'iCfgID')) or nil
if sid and sid > 0 then return sid end
end
local icfg = fast(slot, 'InitSkillCfg')
if icfg ~= nil then
local sid = num(fast(icfg, 'iCfgID'))
if sid and sid > 0 then return sid end
end
return 0
end
local function getSlotAt(control, idx)
if control == nil then return nil end
local se = getSlotEnum(idx)
if se and se ~= false then
local ok, slot = pcall(getSkillSlot, control, se)
if ok and slot ~= nil and readSkillId(slot) > 0 then return slot end
end
local arr = fast(control, 'SkillSlotArray')
if arr ~= nil then
local cand = fast(arr, idx)
if cand ~= nil and readSkillId(cand) > 0 then
local st = num(fast(cand, 'SlotType'))
if st == nil or st == idx then return cand end
end
end
return nil
end
local function readSlotCfg(slot, expectedId)
if slot == nil then return nil end
local sk = fast(slot, 'SkillObj')
if sk == nil then
local ok, v = pcall(call0, slot, 'GetSkillObj')
if ok then sk = v end
end
local cfg = fast(sk, 'cfgData') or fast(slot, 'InitSkillCfg')
if cfg ~= nil and num(fast(cfg, 'iCfgID')) == expectedId then return cfg end
return nil
end
local function findSpellSlot(control)
if control == nil then return nil, 0, nil end
local chosen, chosenId, chosenIdx, slot6
for idx = 4, 6 do
local slot = getSlotAt(control, idx)
local id = readSkillId(slot)
local cfg = (id > 0) and readSlotCfg(slot, id) or nil
local skType = cfg and num(fast(cfg, 'bSkillType')) or nil
if idx == 6 and (skType == nil or EQUIPPED_SPELL_KINDS[skType]) then
slot6 = slot
end
if id > 0 and skType and EQUIPPED_SPELL_KINDS[skType] then
if chosen and (chosenId ~= id or chosenIdx ~= idx) then
return slot6, readSkillId(slot6), 6
end
chosen, chosenId, chosenIdx = slot, id, idx
end
end
if chosen then return chosen, chosenId, chosenIdx end
return slot6, readSkillId(slot6), 6
end
local function readSlotCooldown(slot, isSpell, isView, expectedId)
if slot == nil then return -1 end
if not isSpell then
local okLv, lv = pcall(call0, slot, 'GetSkillLevel')
local level = okLv and num(lv) or nil
if level ~= nil then
if level < 0 or level > 20 then return -1 end
if level == 0 and fast(slot, 'IsUsableZeroLevel') ~= true then return -2 end
end
end
local limit
if isView and expectedId then
local cfg = readSlotCfg(slot, expectedId)
local bean = cfg and num(fast(cfg, 'dwSkillBeanID')) or nil
if bean == 0 then
limit = 1
elseif bean and bean > 0 then
local bcfg = fast(slot, 'beanCfg')
if bcfg and num(fast(bcfg, 'dwConfigID')) == bean then
limit = num(fast(bcfg, 'dwUpperLimit'))
end
end
end
if limit == nil then
local okLim, lim = pcall(call0, slot, 'GetBeanUpperLimit')
limit = okLim and num(lim) or 1
end
if not finite(limit) or limit < 0 or limit > 100 then limit = 1 end
local ready = fast(slot, 'IsCDReady') == true
if limit > 1 then
local amt = num(fast(slot, isView and 'SkillBeanAmount' or 'GetSkillBeanAmount'))
if finite(amt) and amt >= 0 and amt <= limit then
if amt > 0 then return ready and 0 or -1 end
if not isView then
local okB, rem, tot = pcall(call2, slot, 'GetSkillBeanCD', 0, 0)
rem, tot = okB and num(rem) or nil, okB and num(tot) or nil
if rem and rem > 0 and rem <= 3600000 and tot and tot > 0 and rem <= tot then
return rem * 0.001
end
end
return -1
end
end
local rawMs = fast(slot, 'CurSkillCD')
local ms = num(rawMs)
if not finite(ms) and rawMs ~= nil then ms = num(tostring(rawMs)) or num(fast(rawMs, 'nValue')) end
if finite(ms) and ms >= 0 and ms <= 3600000 then
if ms > 0 then return ms * 0.001 end
return ready and 0 or -1
end
return -1
end
local function sameAssetPath(a, b)
return a:lower():gsub('%.prefab$', '') == b:lower():gsub('%.prefab$', '')
end
local function resolveSkillSprite(id)
local gdm = fast(fast(fast(fast(CS, 'Assets'), 'Scripts'), 'Framework'), 'GameDataMgr')
local bin = gdm and fast(gdm, 'skillDatabin')
if bin == nil then return nil end
local okCfg, cfg = pcall(call1, bin, 'GetDataByKey', toUInt32(id))
if not okCfg or cfg == nil or num(fast(cfg, 'iCfgID')) ~= id then return nil end
local raw = readStrField(cfg, 'szIconPath', 'szIconPath_ByteArray')
if not raw or raw == '' then return nil end
local expected
if raw:find('UGUI/', 1, true) == 1 then
expected = raw
else
local tc = fast(fast(fast(fast(CS, 'Assets'), 'Scripts'), 'Common'), 'TextCache')
if tc == nil then return nil end
local okExp, expPath = pcall(tc.GetIconPath, raw)
expected = okExp and expPath or nil
end
if type(expected) ~= 'string' or expected == '' then return nil end
local common = fast(fast(fast(fast(CS, 'Assets'), 'Scripts'), 'GameSystem'), 'CUICommonSystem')
if common == nil then return nil end
local okPath, path = pcall(common.TryGetSkillIconPathByBattle, expected)
if not okPath or type(path) ~= 'string' or not sameAssetPath(path, expected) then return nil end
local util = fast(fast(fast(fast(CS, 'Assets'), 'Scripts'), 'UI'), 'CUIUtility')
if util == nil then return nil end
return tryLoadPrefabSprite(util, path)
end
local function queueSkillSprite(id, now)
if not finite(id) or id <= 0 or M.spriteQueued[id] then return end
local cached = M.spriteCache[id]
if cached and (live(cached.sprite) or now < cached.retry) then return end
if #M.spriteQueue >= 24 then return end
M.spriteQueue[#M.spriteQueue + 1] = id
M.spriteQueued[id] = true
end
local function pumpSpriteQueue(now)
if now < M.nextSpriteLoad then return end
if #M.heroSpriteQueue > 0 then
M.nextSpriteLoad = now + 0.12
local req = table.remove(M.heroSpriteQueue, 1)
M.heroSpriteQueued[req.key] = nil
local ok, asset = pcall(resolveHeroIconAsset, req.heroId, req.skinId, req.linker)
if ok and asset and live(asset.sprite) then
asset.retry = now + 30.0
M.heroSpriteCache[req.key] = asset
else
M.heroSpriteCache[req.key] = { sprite = nil, retry = now + 1.5 }
end
return
end
if #M.spriteQueue == 0 then return end
M.nextSpriteLoad = now + 0.12
local id = table.remove(M.spriteQueue, 1)
M.spriteQueued[id] = nil
local ok, sp = pcall(resolveSkillSprite, id)
if not M.spriteCache[id] then
if M.spriteCacheCount >= 160 then
M.spriteCache = {}
M.spriteCacheCount = 0
end
M.spriteCacheCount = M.spriteCacheCount + 1
end
local found = ok and live(sp)
M.spriteCache[id] = { sprite = found and sp or nil, retry = now + 3.0 }
end
local function _z15(record, actor, lk, seen, now, onlyUltSpell)
if record.nextSkillSample and now < record.nextSkillSample then return end
local phase = record.nextSkillSample == nil and (((record.id or 0) % 5) * 0.05) or 0
record.nextSkillSample = now + 0.25 + phase
queueHeroSprite(record, now)
local ids = record.skillIds
local vals = record.skillVals
local est = record.skillEst
local obs = record.skillObs
if not ids then
ids  = { 0, 0, 0, 0 }
vals = { -1, -1, -1, -1 }
est  = { false, false, false, false }
obs  = { {}, {}, {}, {} }
record.skillIds, record.skillVals, record.skillEst, record.skillObs = ids, vals, est, obs
end
local control = record.skillCtrl
if control == nil then
control = safe(actor, 'SkillControl')
record.skillCtrl = control
end
local viewCtrl = (lk ~= nil) and fast(lk, 'SkillControl') or nil
for j = (onlyUltSpell and 3 or 1), 4 do
local slot, sid, sIdx
if j == 4 then
if record.spellSlotIdx then
slot = getSlotAt(control, record.spellSlotIdx)
sid = readSkillId(slot)
sIdx = record.spellSlotIdx
end
if not sid or sid <= 0 then
slot, sid, sIdx = findSpellSlot(control)
if sid and sid > 0 and sIdx then record.spellSlotIdx = sIdx end
end
if (not sid or sid <= 0) and viewCtrl ~= nil then
local vSlot, vId, vIdx = findSpellSlot(viewCtrl)
if vId and vId > 0 then
slot, sid, sIdx = vSlot, vId, vIdx
end
end
else
slot = getSlotAt(control, j)
sid = readSkillId(slot)
if (not sid or sid <= 0) and viewCtrl ~= nil then
local vSlot = getSlotAt(viewCtrl, j)
local vId = readSkillId(vSlot)
if vId and vId > 0 then slot, sid = vSlot, vId end
end
end
if sid and sid > 0 then
ids[j] = sid
queueSkillSprite(sid, now)
end
local rawCd = -1
local o = obs[j]
if (seen or M.source == 'logic' or o.cd == nil) and sid and sid > 0 then
if j == 4 then
rawCd = readSlotCooldown(slot, true, slot ~= nil and viewCtrl ~= nil and slot == getSlotAt(viewCtrl, sIdx or 6), sid)
if rawCd < 0 and viewCtrl ~= nil then
local vSlot, vId = findSpellSlot(viewCtrl)
if vSlot ~= nil and vId == sid then
rawCd = readSlotCooldown(vSlot, true, true, sid)
end
end
else
rawCd = readSlotCooldown(slot, false, false, sid)
end
end
if rawCd >= 0 then
local sec = (rawCd == 0) and 0 or math_ceil(rawCd)
vals[j] = sec
est[j] = false
o.cd, o.at, o.id = rawCd, now, sid
elseif rawCd == -2 then
vals[j] = -2
est[j] = false
o.cd = nil
elseif o.cd ~= nil and o.id == ids[j] then
local rem = o.cd - (now - o.at)
if rem <= 0 then
vals[j] = 0
est[j] = false
else
vals[j] = math_ceil(rem)
est[j] = true
end
else
vals[j] = -1
est[j] = false
end
end
end
local function callList0(manager, name)
local ok, res = pcall(call0, manager, name)
if ok then return res end
end
local function callList1(manager, name, arg)
local ok, res = pcall(call1, manager, name, arg)
if ok then return res end
end
local function listItem(list, i)
local item = fast(list, i)
if item ~= nil then return item end
local ok, value = pcall(getItem, list, i)
if ok then return value end
end
local function isNeutralCamp(camp, hostCampStr, enemyCampStr, midCampStr)
if camp == nil then return false end
local s = tostring(camp)
if s == '' then return false end
if enemyCampStr and s == enemyCampStr then return false end
if hostCampStr and s == hostCampStr then return false end
if s == '1' or s == '2' or s:find('CAMP_1', 1, true) or s:find('CAMP_2', 1, true) then
return false
end
if midCampStr and s == midCampStr then return true end
if s == '0' or s:find('MID', 1, true) or s:find('NEUTRAL', 1, true) then return true end
return false
end
local LANE_SOLDIER_TYPES = {
[1]  = true, [2]  = true, [3]  = true, [4]  = true, [5]  = true, [6]  = true,
[12] = true, [21] = true, [35] = true, [36] = true, [38] = true, [39] = true, [49] = true,
}
local function _z1a(actor, meta)
if meta ~= nil then
local aType = fast(meta, 'ActorType')
if aType ~= nil then
local aNum = num(aType)
if aNum ~= nil then
if aNum ~= 1 then return false end
else
local ts = tostring(aType):upper()
if ts:find('EYE', 1, true) or ts:find('ORGAN', 1, true) or ts:find('BULLET', 1, true) or ts:find('BLOCK', 1, true) then return false end
end
end
if fast(meta, 'Invincible') == true then return false end
end
local ctrl = safe(actor, 'ActorControl')
if ctrl ~= nil then
if fast(ctrl, 'm_bIsCallMonster') == true or fast(ctrl, 'isCalledMonster') == true then return false end
local cfg = safe(ctrl, 'cfgInfo')
if cfg ~= nil then
local sType = num(fast(cfg, 'bSoldierType'))
if sType ~= nil and not LANE_SOLDIER_TYPES[sType] then return false end
local spd = num(fast(cfg, 'iBaseSpeed'))
if spd ~= nil and spd <= 0 then return false end
end
end
local subSol = num(fast(actor, 'actorSubSoldierType')) or num(fast(actor, 'ActorSubSoldierType'))
if subSol ~= nil and not LANE_SOLDIER_TYPES[subSol] then return false end
return true
end
local EXCLUDED_SOLDIER_TYPES = {
[1]  = true, [2]  = true, [3]  = true, [4]  = true, [5]  = true, [6]  = true,
[12] = true, [17] = true, [18] = true, [19] = true, [20] = true, [21] = true,
[22] = true, [24] = true, [25] = true, [26] = true, [27] = true, [28] = true,
[35] = true, [36] = true, [38] = true, [39] = true, [43] = true, [44] = true,
[46] = true, [47] = true, [48] = true, [49] = true,
}
local function _z19(actor, meta)
if meta ~= nil then
local aType = fast(meta, 'ActorType')
if aType ~= nil then
local aNum = num(aType)
if aNum ~= nil then
if aNum ~= 1 then return true end
else
local ts = tostring(aType):upper()
if ts:find('EYE', 1, true) or ts:find('ORGAN', 1, true)
or ts:find('BULLET', 1, true) or ts:find('BLOCK', 1, true) then
return true
end
end
end
if fast(meta, 'Invincible') == true then return true end
end
local ctrl = safe(actor, 'ActorControl')
if ctrl ~= nil then
if fast(ctrl, 'm_bIsCallMonster') == true or fast(ctrl, 'isCalledMonster') == true then
return true
end
end
local cfg = safe(ctrl, 'cfgInfo')
if cfg ~= nil then
local isBoss = (num(fast(cfg, 'bIsBoss')) == 1)
local sType = num(fast(cfg, 'bSoldierType'))
if sType ~= nil and EXCLUDED_SOLDIER_TYPES[sType] then return true end
local sType2 = num(fast(cfg, 'bSecondarySoldierType'))
if sType2 ~= nil and EXCLUDED_SOLDIER_TYPES[sType2] then return true end
local mType = num(fast(cfg, 'bMonsterType'))
if mType == 1 then return true end
if mType ~= nil and mType ~= 0 and mType ~= 2 and not isBoss then
return true
end
if not isBoss then
local gold = num(fast(cfg, 'wStartingGoldCoinInBattle'))
local exp = num(fast(cfg, 'iSoulExp'))
local punish = num(fast(cfg, 'iShowPunishPrompt'))
if gold ~= nil and exp ~= nil and gold <= 0 and exp <= 0 and (punish == nil or punish <= 0) then
return true
end
local spd = num(fast(cfg, 'iBaseSpeed'))
local att = num(fast(cfg, 'iBaseATT'))
if spd ~= nil and att ~= nil and spd <= 0 and att <= 0 then
return true
end
local name = readStrField(cfg, 'szName', 'szName_ByteArray')
if type(name) == 'string' and name ~= '' then
local ln = name:lower()
if ln:find('eye', 1, true) or ln:find('watchtower', 1, true) or ln:find('beacon', 1, true)
or ln:find('ward', 1, true) or ln:find('vision', 1, true) or ln:find('sight', 1, true)
or ln:find('platform', 1, true) or ln:find('mắt', 1, true) or ln:find('tầm nhìn', 1, true) then
return true
end
end
end
end
local sub = num(fast(actor, 'SubType'))
if sub == 1 then
local cfgId = meta and num(fast(meta, 'ConfigId')) or nil
if cfgId and cfgId >= 1000 and cfgId < 2000 then return true end
end
local subSol = num(fast(actor, 'actorSubSoldierType')) or num(fast(actor, 'ActorSubSoldierType'))
if subSol ~= nil and EXCLUDED_SOLDIER_TYPES[subSol] then return true end
local aname = fast(actor, 'name')
if type(aname) == 'string' and aname ~= '' then
local ln = aname:lower()
if ln:find('eyetower', 1, true) or ln:find('eyepoint', 1, true) or ln:find('eyeponit', 1, true)
or ln:find('watchtower', 1, true) or ln:find('vision', 1, true) or ln:find('jungleplatform', 1, true) then
return true
end
end
return false
end
local function listsFor(manager, host, kind)
if kind == 'heroes' then
return { callList1(manager, 'GetCampHeroActors', safe(host, 'enemyCamp')) or safe(manager, 'HeroActors') }
end
local lists, seen = {}, {}
local function include(list)
if list and not seen[list] then seen[list] = true; lists[#lists + 1] = list end
end
include(safe(manager, 'DragonActors'))
include(safe(manager, 'KillPromptMonsterActors'))
include(callList0(manager, 'GetAllJungleMonsters'))
include(safe(manager, 'JungleMonsters'))
include(safe(manager, 'MonsterActors'))
include(callList0(manager, 'GetAllMonsters'))
return lists
end
local function _z14(manager, host, espOn)
local targets, seen = {}, {}
local previous = {}
for i = 1, #M.targets do
local rec = M.targets[i]
previous[rec.kind .. ':' .. rec.id] = rec
end
local enemyCamp = safe(host, 'enemyCamp')
local hostCamp = safe(host, 'myCamp') or safe(host, 'hostCamp')
local midCamp = fast(fast(fast(CS, 'CSProtocol'), 'COM_PLAYERCAMP'), 'COM_PLAYERCAMP_MID')
local enemyStr = enemyCamp ~= nil and tostring(enemyCamp) or nil
local hostStr = hostCamp ~= nil and tostring(hostCamp) or nil
local midStr = midCamp ~= nil and tostring(midCamp) or nil
local wantJungle = (espOn == true) and (M.cfg.jungle3d == true or M.cfg.jungleMm == true)
local wantSoldiers = false
local soldierIds = {}
local soldiers = {}
if wantJungle or wantSoldiers then
local prevSoldiers = {}
if wantSoldiers then
for i = 1, #M.soldiers do
local sr = M.soldiers[i]
prevSoldiers[sr.id] = sr
end
end
local soldierList = safe(manager, 'SoldierActors')
if soldierList ~= nil then
local sCount = num(safe(soldierList, 'Count') or safe(soldierList, 'Length')) or 0
for i = 0, math_min(sCount, 256) - 1 do
local sh = listItem(soldierList, i)
local sa = unwrap(sh)
local sid = num(fast(sa, 'ObjID'))
if finite(sid) and sid > 0 then
soldierIds[sid] = true
if wantSoldiers and #soldiers < MAX_SOLDIERS and enemyStr ~= nil and fast(sa, 'isRecycled') ~= true then
local smeta = safe(sa, 'TheActorMeta')
local scamp = safe(smeta, 'ActorCamp') or safe(sa, 'objCamp')
if scamp ~= nil and tostring(scamp) == enemyStr and _z1a(sa, smeta) then
local srec = prevSoldiers[sid]
if not srec or srec.source ~= M.source then
srec = { id = sid, kind = 'soldier', source = M.source }
end
srec.handle = sh
srec.actor = sa
srec.ctrl = safe(sa, 'ActorControl')
srec.val = safe(sa, 'ValueComponent')
if _z13(srec) then
local slk = fetchLinker(sid, M.source, sa)
local slkOk = (slk ~= nil and fast(slk, 'isRecycled') ~= true and num(fast(slk, 'ObjID')) == sid)
if slkOk or (M.source == 'logic' and slk == nil) then
local okNd, nd = pcall(call0, srec.ctrl, 'IsNeedSetDeadState')
if not (okNd and nd == true) then
srec.linker = slkOk and slk or nil
srec.nextLinkerTry = 0
soldiers[#soldiers + 1] = srec
end
end
end
end
end
end
end
end
end
M.soldiers = soldiers
for k = 1, #M.kinds do
local kind = M.kinds[k]
if kind == 'jungle' and not wantJungle then
else
local ok, lists = pcall(listsFor, manager, host, kind)
local added = 0
local limit = M.limits[kind]
if ok and lists then
for li = 1, #lists do
local list = lists[li]
local count = num(safe(list, 'Count') or safe(list, 'Length')) or 0
for i = 0, math_min(count, 256) - 1 do
if added >= limit or #targets >= M.maxViews then break end
local handle = listItem(list, i)
local actor = unwrap(handle)
local id = num(fast(actor, 'ObjID'))
if finite(id) and id > 0 and not seen[id] and fast(actor, 'isRecycled') ~= true then
local meta = safe(actor, 'TheActorMeta')
local camp = safe(meta, 'ActorCamp') or safe(actor, 'objCamp')
local keep = false
if kind == 'heroes' then
keep = (enemyStr ~= nil and camp ~= nil and tostring(camp) == enemyStr)
else
if not soldierIds[id] and isNeutralCamp(camp, hostStr, enemyStr, midStr) and not _z19(actor, meta) then
keep = true
end
end
if keep then
local record = previous[kind .. ':' .. id]
if not record or record.source ~= M.source then
record = { id = id, kind = kind, source = M.source }
end
record.handle = handle
record.actor = actor
record.ctrl = safe(actor, 'ActorControl')
record.val = safe(actor, 'ValueComponent')
if kind == 'heroes' then
record.skillCtrl = safe(actor, 'SkillControl')
record.heroId = num(fast(meta, 'ConfigId')) or record.heroId or 0
record.skinId = num(fast(meta, 'SkinID')) or record.skinId or 0
record.heroKey = tostring(id) .. ':' .. tostring(record.heroId) .. ':' .. tostring(record.skinId)
M.enemyRoster[id] = record
elseif not record.jTier then
local jTier = 1
local cId = meta and num(fast(meta, 'ConfigId')) or 0
local jCfg = record.ctrl and safe(record.ctrl, 'cfgInfo') or nil
if (jCfg and num(fast(jCfg, 'bIsBoss')) == 1) or M.bossIds[cId] then
jTier = 3
elseif M.buffIds[cId] or (jCfg and (num(fast(jCfg, 'iShowPunishPrompt')) or 0) > 0) then
jTier = 2
elseif jCfg then
local jn = readStrField(jCfg, 'szName', 'szName_ByteArray')
if type(jn) == 'string' and jn ~= '' then
local ljn = jn:lower()
if ljn:find('dragon', 1, true) or ljn:find('caesar', 1, true) or ljn:find('slayer', 1, true) or ljn:find('kraydus', 1, true) or ljn:find('rồng', 1, true) or ljn:find('tà thần', 1, true) then
jTier = 3
elseif ljn:find('buff', 1, true) or ljn:find('golem', 1, true) or ljn:find('sage', 1, true) or ljn:find('might', 1, true) or ljn:find('bùa', 1, true) or ljn:find('khổng lồ', 1, true) then
jTier = 2
end
end
end
record.jTier = jTier
end
if _z13(record) then
local lk = fetchLinker(id, M.source, actor)
record.linker = lk
record.linkerTf = lk and fast(lk, 'myTransform') or nil
if lk ~= nil and fast(lk, 'isRecycled') ~= true and num(fast(lk, 'ObjID')) == id then
record.hadLinker = true
record.linkerRecycled = false
end
record.nextLinkerTry = 0
seen[id] = true
added = added + 1
targets[#targets + 1] = record
else
if kind == 'heroes' then _z17(record) end
end
end
end
end
if added >= limit or #targets >= M.maxViews then break end
end
end
end
end
for _, oldRec in pairs(previous) do
if not seen[oldRec.id] then
if oldRec.kind == 'heroes' then
_z17(oldRec)
else
oldRec.actor, oldRec.handle, oldRec.ctrl, oldRec.val, oldRec.linker, oldRec.linkerTf, oldRec.cAct, oldRec.cLk = nil, nil, nil, nil, nil, nil, nil, nil
end
end
end
M.targets = targets
end
local function _z1b(record, actor, useVisualTransform, now)
if now ~= nil and record.kind == 'jungle' and record.wx ~= nil and record.nextWPos ~= nil and now < record.nextWPos and now >= record.nextWPos - 1.0 and record.liveHp == record.wPosHp then
return record.wx, record.wy, record.wz
end
local p = fast(actor, 'location')
if p == nil then return nil end
local x, y, z = num(fast(p, 'x')), num(fast(p, 'y')), num(fast(p, 'z'))
if not x or not y or not z then return nil end
x, y, z = x * 0.001, y * 0.001, z * 0.001
if now ~= nil and record.kind == 'jungle' then
record.wx, record.wy, record.wz = x, y, z
record.nextWPos = now + 0.15
record.wPosHp = record.liveHp
end
if useVisualTransform and record.linker ~= nil then
local tf = record.linkerTf
if tf == nil then tf = fast(record.linker, 'myTransform'); record.linkerTf = tf end
local ap = tf and fast(tf, 'position') or nil
if ap ~= nil then
local ax, ay, az = num(fast(ap, 'x')), num(fast(ap, 'y')), num(fast(ap, 'z'))
if ax and ay and az and math_abs(ax - x) < 8 and math_abs(az - z) < 8 then
return ax, ay, az
end
end
end
return x, y, z
end
local function _z11(record, actor, camera, width, height, near, yOffset, useVisualTransform, now)
local x, y, z = _z1b(record, actor, useVisualTransform, now)
if not x then return nil end
local ok, pt = pcall(_z6d, camera, x, y + yOffset, z)
if not ok or pt == nil then return nil end
local px, py, pz = pt.x, pt.y, pt.z
if not finite(px) or not finite(py) or not finite(pz) or pz <= near then return nil end
if px < -100 or px > width + 100 or py < -120 or py > height + 100 then return nil end
return px, py
end
local function smoothPos(record, tx, ty, blend, snapDist)
if not record.sHas or math_abs(tx - record.sx) > snapDist or math_abs(ty - record.sy) > snapDist then
record.sx, record.sy = tx, ty
record.sHas = true
else
record.sx = record.sx + (tx - record.sx) * blend
record.sy = record.sy + (ty - record.sy) * blend
end
return record.sx, record.sy
end
local function smoothSkillPos(record, tx, ty, blend, snapDist, immediate)
if immediate or not record.skHas or math_abs(tx - record.skX) > snapDist or math_abs(ty - record.skY) > snapDist then
record.skX, record.skY = tx, ty
record.skHas = true
else
record.skX = record.skX + (tx - record.skX) * blend
record.skY = record.skY + (ty - record.skY) * blend
end
return record.skX, record.skY
end
local function uiNode(name, parent, x, y, w, h)
local ok, go = pcall(U.GameObject, name, typeof(U.RectTransform))
if not ok then
local types = CS.System.Array.CreateInstance(typeof(CS.System.Type), 1)
types:SetValue(typeof(U.RectTransform), 0)
go = U.GameObject(name, types)
end
go.layer = 5
local rt = go.transform
if parent then rt:SetParent(parent, false) end
rt.anchorMin = U.Vector2(0, 0)
rt.anchorMax = U.Vector2(0, 0)
rt.pivot = U.Vector2(0, 0)
rt.anchoredPosition = U.Vector2(x, y)
rt.sizeDelta = U.Vector2(w, h)
return go, rt
end
local function uiCenterNode(name, parent, w, h)
local go, rt = uiNode(name, parent, 0, 0, w, h)
rt.anchorMin = U.Vector2(0.5, 0.5)
rt.anchorMax = U.Vector2(0.5, 0.5)
rt.pivot = U.Vector2(0.5, 0.5)
rt.anchoredPosition = U.Vector2(0, 0)
return go, rt
end
local function uiRect(name, parent, x, y, w, h, color)
local go, rt = uiNode(name, parent, x, y, w, h)
local im = go:AddComponent(typeof(U.UI.Image))
im.color = color
im.raycastTarget = false
return go, rt, im
end
local function uiLabel(name, parent, x, y, w, h, size, bold)
local go, rt = uiNode(name, parent, x, y, w, h)
local tx = go:AddComponent(typeof(U.UI.Text))
tx.font = M.font
tx.fontSize = size or 10
if bold then pcall(function() tx.fontStyle = U.FontStyle.Bold end) end
tx.alignment = U.TextAnchor.MiddleCenter
tx.raycastTarget = false
tx.supportRichText = false
tx.horizontalOverflow = U.HorizontalWrapMode.Overflow
tx.verticalOverflow = U.VerticalWrapMode.Overflow
tx.color = COL_WHITE
tx.text = ''
return tx
end
local function _z67()
if not (M.useSliced and live(M.boxSprite) and live(M.boxTex)) then
M.boxTex, M.boxSprite, M.useSliced = nil, nil, false
pcall(function()
local tex = U.Texture2D(16, 16)
pcall(function() tex.filterMode = U.FilterMode.Point end)
pcall(function() tex.wrapMode = U.TextureWrapMode.Clamp end)
local clear = U.Color(0, 0, 0, 0)
local outer = U.Color(0, 0, 0, 0.88)
local inner = U.Color(0, 0, 0, 0.72)
for py = 0, 15 do
for px = 0, 15 do
local d = math_min(px, py, 15 - px, 15 - py)
if d == 0 then tex:SetPixel(px, py, outer)
elseif d == 1 or d == 2 then tex:SetPixel(px, py, COL_WHITE)
elseif d == 3 then tex:SetPixel(px, py, inner)
else tex:SetPixel(px, py, clear) end
end
end
tex:Apply()
pcall(U.Object.DontDestroyOnLoad, tex)
local sp = U.Sprite.Create(
tex, U.Rect(0, 0, 16, 16), U.Vector2(0.5, 0.5), 100, 0,
U.SpriteMeshType.FullRect, U.Vector4(4, 4, 4, 4)
)
if sp ~= nil then
pcall(U.Object.DontDestroyOnLoad, sp)
M.boxTex, M.boxSprite, M.useSliced = tex, sp, true
else
pcall(U.Object.Destroy, tex)
end
end)
end
if not live(M.ringSprite) then
pcall(function()
local sz = 48
local cx, cy = sz * 0.5, sz * 0.5
local rTex = U.Texture2D(sz, sz)
local clear = U.Color(0, 0, 0, 0)
for py = 0, sz - 1 do
local dy = (py + 0.5) - cy
for px = 0, sz - 1 do
local dx = (px + 0.5) - cx
local dist = math_sqrt(dx * dx + dy * dy)
if dist >= 22.0 and dist <= 23.6 then
local a = 1 - math_abs(dist - 22.8) / 0.9
rTex:SetPixel(px, py, U.Color(0, 0, 0, math_max(0, math_min(0.92, a))))
elseif dist >= 19.6 and dist < 22.0 then
local a = 1
if dist < 20.4 then a = (dist - 19.6) / 0.8 end
rTex:SetPixel(px, py, U.Color(1.0, 0.24, 0.30, math_max(0, math_min(1, a))))
else
rTex:SetPixel(px, py, clear)
end
end
end
rTex:Apply()
pcall(U.Object.DontDestroyOnLoad, rTex)
local rSp = U.Sprite.Create(rTex, U.Rect(0, 0, sz, sz), U.Vector2(0.5, 0.5))
if rSp ~= nil then
pcall(U.Object.DontDestroyOnLoad, rSp)
M.ringTex, M.ringSprite = rTex, rSp
end
end)
end
if not live(M.dotSprite) then
pcall(function()
local sz = 20
local c = sz * 0.5
local dTex = U.Texture2D(sz, sz)
local clear = U.Color(0, 0, 0, 0)
local rim = U.Color(0.06, 0.02, 0.03, 0.96)
local fill = U.Color(1.0, 1.0, 1.0, 1.0)
for py = 0, sz - 1 do
local dy = (py + 0.5) - c
for px = 0, sz - 1 do
local dx = (px + 0.5) - c
local dist = math_sqrt(dx * dx + dy * dy)
if dist <= 7.4 then
dTex:SetPixel(px, py, fill)
elseif dist <= 9.4 then
local a = math_max(0, math_min(1, (9.4 - dist) / 2.0))
dTex:SetPixel(px, py, U.Color(rim.r, rim.g, rim.b, a * 0.96))
else
dTex:SetPixel(px, py, clear)
end
end
end
dTex:Apply()
pcall(U.Object.DontDestroyOnLoad, dTex)
local dSp = U.Sprite.Create(dTex, U.Rect(0, 0, sz, sz), U.Vector2(0.5, 0.5))
if dSp ~= nil then
pcall(U.Object.DontDestroyOnLoad, dSp)
M.dotTex, M.dotSprite = dTex, dSp
end
end)
end
if not live(M.circleFillSprite) then
pcall(function()
local sz = 32
local c = sz * 0.5
local cTex = U.Texture2D(sz, sz)
local clear = U.Color(0, 0, 0, 0)
for py = 0, sz - 1 do
local dy = (py + 0.5) - c
for px = 0, sz - 1 do
local dx = (px + 0.5) - c
local dist = math_sqrt(dx * dx + dy * dy)
if dist <= 14.4 then
cTex:SetPixel(px, py, COL_WHITE)
elseif dist <= 15.6 then
local a = math_max(0, math_min(1, (15.6 - dist) / 1.2))
cTex:SetPixel(px, py, U.Color(1.0, 1.0, 1.0, a))
else
cTex:SetPixel(px, py, clear)
end
end
end
cTex:Apply(false, true)
pcall(U.Object.DontDestroyOnLoad, cTex)
local cSp = U.Sprite.Create(cTex, U.Rect(0, 0, sz, sz), U.Vector2(0.5, 0.5))
if cSp ~= nil then
pcall(U.Object.DontDestroyOnLoad, cSp)
M.circleFillTex, M.circleFillSprite = cTex, cSp
end
end)
end
end
local function ensureRoot()
if live(M.root) then return true end
M.font = nil
for _, name in ipairs({ 'LegacyRuntime.ttf', 'Arial.ttf' }) do
local ok, font = pcall(U.Resources.GetBuiltinResource, typeof(U.Font), name)
if ok and live(font) then M.font = font; break end
end
if not M.font then return false end
_z67()
local root, rt = uiNode(_S[39], nil, 0, 0, 0, 0)
M.root = root
local canvas = root:AddComponent(typeof(U.Canvas))
canvas.renderMode = U.RenderMode.ScreenSpaceOverlay
canvas.sortingOrder = 60
canvas.overrideSorting = true
canvas.pixelPerfect = false
M.canvas = canvas
M.lastScale = -1
local boxGo, boxRt = uiNode(_S[39], rt, 0, 0, 0, 0)
boxRt.anchorMin = U.Vector2(0, 0)
boxRt.anchorMax = U.Vector2(1, 1)
boxRt.pivot = U.Vector2(0, 0)
boxRt.offsetMin = U.Vector2(0, 0)
boxRt.offsetMax = U.Vector2(0, 0)
pcall(function() local c = boxGo:AddComponent(typeof(U.Canvas)); c.overrideSorting = false; c.pixelPerfect = false end)
M.boxRoot = boxRt
local skGo, skillRt = uiNode(_S[39], rt, 0, 0, 0, 0)
skillRt.anchorMin = U.Vector2(0, 0)
skillRt.anchorMax = U.Vector2(1, 1)
skillRt.pivot = U.Vector2(0, 0)
skillRt.offsetMin = U.Vector2(0, 0)
skillRt.offsetMax = U.Vector2(0, 0)
pcall(function() local c = skGo:AddComponent(typeof(U.Canvas)); c.overrideSorting = false; c.pixelPerfect = false end)
M.skillRoot = skillRt
local mmDotGo, mmDotRt = uiNode(_S[39], rt, 0, 0, 0, 0)
mmDotRt.anchorMin = U.Vector2(0, 0)
mmDotRt.anchorMax = U.Vector2(1, 1)
mmDotRt.pivot = U.Vector2(0, 0)
mmDotRt.offsetMin = U.Vector2(0, 0)
mmDotRt.offsetMax = U.Vector2(0, 0)
pcall(function() local c = mmDotGo:AddComponent(typeof(U.Canvas)); c.overrideSorting = false; c.pixelPerfect = false end)
M.mmDotRoot = mmDotRt
local aimGo, aimRt = uiNode(_S[39], rt, 0, 0, 0, 0)
aimRt.anchorMin = U.Vector2(0, 0)
aimRt.anchorMax = U.Vector2(1, 1)
aimRt.pivot = U.Vector2(0, 0)
aimRt.offsetMin = U.Vector2(0, 0)
aimRt.offsetMax = U.Vector2(0, 0)
pcall(function() local c = aimGo:AddComponent(typeof(U.Canvas)); c.overrideSorting = false; c.pixelPerfect = false end)
M.aimLineRoot = aimRt
local lGo, lRt, lImg = uiRect('AimLine247', aimRt, 0, 0, 100, 2.6, COL_AIM_SIGHT)
lRt.pivot = U.Vector2(0, 0.5)
lGo:SetActive(false)
M.aimLine = { go = lGo, rt = lRt, img = lImg, active = false, lx1 = -9999, ly1 = -9999, llen = -1, lang = -9999, lcol = nil }
local dGo, dRt, dImg = uiRect('AimDot247', aimRt, 0, 0, 9, 9, COL_AIM_SIGHT)
dRt.pivot = U.Vector2(0.5, 0.5)
if live(M.dotSprite) then dImg.sprite = M.dotSprite end
dGo:SetActive(false)
M.aimDot = { go = dGo, rt = dRt, img = dImg, active = false, lx = -9999, ly = -9999, lcol = nil }
local ebGo, ebRt = uiNode(_S[39], rt, 318, -64, 246, 56)
ebRt.anchorMin = U.Vector2(0, 1)
ebRt.anchorMax = U.Vector2(0, 1)
ebRt.pivot = U.Vector2(0, 1)
ebRt.anchoredPosition = U.Vector2(318, -64)
ebRt.sizeDelta = U.Vector2(246, 56)
pcall(function() local c = ebGo:AddComponent(typeof(U.Canvas)); c.overrideSorting = false; c.pixelPerfect = false end)
ebGo:SetActive(false)
M.enemyBarGo = ebGo
M.enemyBarRoot = ebRt
M.enemyBarLastX = 390
M.enemyBarActive = false
M.enemyBarSlots = {}
return true
end
function M.makeEnemyBarSlot(idx)
local xOff = (idx - 1) * 48 + 24
local sGo, sRt = uiNode('EBSlot' .. idx, M.enemyBarRoot, xOff, -28, 46, 54)
sRt.anchorMin = U.Vector2(0, 1); sRt.anchorMax = U.Vector2(0, 1); sRt.pivot = U.Vector2(0.5, 0.5)
sRt.anchoredPosition = U.Vector2(xOff, -28)
local avBgGo, avBgRt, avBgImg = uiRect('AvBg', sRt, 0, 2, 36, 36, COL_HP_BG)
avBgRt.anchorMin = U.Vector2(0.5, 0.5); avBgRt.anchorMax = U.Vector2(0.5, 0.5); avBgRt.pivot = U.Vector2(0.5, 0.5); avBgRt.anchoredPosition = U.Vector2(0, 2)
if live(M.circleFillSprite) then avBgImg.sprite = M.circleFillSprite end
local avGo, avRt, avImg = uiRect('Av', sRt, 0, 2, 33, 33, COL_WHITE)
avRt.anchorMin = U.Vector2(0.5, 0.5); avRt.anchorMax = U.Vector2(0.5, 0.5); avRt.pivot = U.Vector2(0.5, 0.5); avRt.anchoredPosition = U.Vector2(0, 2)
local rmGo, rmRt, rmImg = uiRect('Rim', sRt, 0, 2, 38, 38, COL_HERO)
rmRt.anchorMin = U.Vector2(0.5, 0.5); rmRt.anchorMax = U.Vector2(0.5, 0.5); rmRt.pivot = U.Vector2(0.5, 0.5); rmRt.anchoredPosition = U.Vector2(0, 2)
if live(M.ringSprite) then rmImg.sprite = M.ringSprite end
local udGo, udRt, udImg = uiRect('UltDia', sRt, 0, 19, 11, 11, M.colUltCd)
udRt.anchorMin = U.Vector2(0.5, 0.5); udRt.anchorMax = U.Vector2(0.5, 0.5); udRt.pivot = U.Vector2(0.5, 0.5); udRt.anchoredPosition = U.Vector2(0, 19)
pcall(function() udRt.localEulerAngles = U.Vector3(0, 0, 45) end)
local utTxt = uiLabel('UltTxt', sRt, 0, 19, 28, 14, 10, true)
utTxt.rectTransform.anchorMin = U.Vector2(0.5, 0.5); utTxt.rectTransform.anchorMax = U.Vector2(0.5, 0.5); utTxt.rectTransform.pivot = U.Vector2(0.5, 0.5); utTxt.rectTransform.anchoredPosition = U.Vector2(0, 19)
local sbGo, sbRt, sbImg = uiRect('SpBdr', sRt, 13, -9, 19, 19, COL_BDR_CD)
sbRt.anchorMin = U.Vector2(0.5, 0.5); sbRt.anchorMax = U.Vector2(0.5, 0.5); sbRt.pivot = U.Vector2(0.5, 0.5); sbRt.anchoredPosition = U.Vector2(13, -9)
if live(M.circleFillSprite) then sbImg.sprite = M.circleFillSprite end
local siGo, siRt, siImg = uiRect('SpIc', sbRt, 0, 0, 16, 16, COL_ICON_MISS)
siRt.anchorMin = U.Vector2(0.5, 0.5); siRt.anchorMax = U.Vector2(0.5, 0.5); siRt.pivot = U.Vector2(0.5, 0.5); siRt.anchoredPosition = U.Vector2(0, 0)
if live(M.circleFillSprite) then siImg.sprite = M.circleFillSprite end
local sdGo, sdRt, sdImg = uiRect('SpDim', sbRt, 0, 0, 16, 16, COL_CD_BG)
sdRt.anchorMin = U.Vector2(0.5, 0.5); sdRt.anchorMax = U.Vector2(0.5, 0.5); sdRt.pivot = U.Vector2(0.5, 0.5); sdRt.anchoredPosition = U.Vector2(0, 0)
if live(M.circleFillSprite) then sdImg.sprite = M.circleFillSprite end
sdGo:SetActive(false)
local stTxt = uiLabel('SpTxt', sbRt, 0, 0, 22, 14, 10, true)
stTxt.rectTransform.anchorMin = U.Vector2(0.5, 0.5); stTxt.rectTransform.anchorMax = U.Vector2(0.5, 0.5); stTxt.rectTransform.pivot = U.Vector2(0.5, 0.5); stTxt.rectTransform.anchoredPosition = U.Vector2(0, 0)
local hbGo, hbRt = uiRect('HpBg', sRt, 0, -20, 36, 5, COL_HP_BG)
hbRt.anchorMin = U.Vector2(0.5, 0.5); hbRt.anchorMax = U.Vector2(0.5, 0.5); hbRt.pivot = U.Vector2(0.5, 0.5); hbRt.anchoredPosition = U.Vector2(0, -20)
local hfGo, hfRt, hfImg = uiRect('HpFill', hbRt, 1, 1, 34, 3, M.colBarHp)
hfRt.anchorMin = U.Vector2(0, 0.5); hfRt.anchorMax = U.Vector2(0, 0.5); hfRt.pivot = U.Vector2(0, 0.5); hfRt.anchoredPosition = U.Vector2(1, 0)
sGo:SetActive(false)
return { go=sGo, avImg=avImg, rmGo=rmGo, rmImg=rmImg, udImg=udImg, utTxt=utTxt, sbImg=sbImg, siImg=siImg, sdGo=sdGo, stTxt=stTxt, hfRt=hfRt, hfImg=hfImg, active=false, lKey=nil, lAvOk=false, lAlive=nil, lUlt=-999, lSpId=-1, lSpOk=false, lSpVal=-999, lHpW=-1, lHpCol=nil }
end
function M.updateEnemyBar(now, espOn)
if not live(M.enemyBarGo) then return end
local want = (espOn == true) and (M.cfg.enemyBar == true)
if not want then
if M.enemyBarActive then M.enemyBarActive = false; M.enemyBarGo:SetActive(false) end
return
end
if now < M.nextEnemyBarPulse and now >= M.nextEnemyBarPulse - 1.0 then return end
M.nextEnemyBarPulse = now + 0.33
local safeX = (M.cachedSafeX or 0) / (M.scale or 1)
local targetX = math_floor(safeX + 318 + 0.5)
if M.enemyBarRoot and M.enemyBarLastX ~= targetX then
M.enemyBarLastX = targetX
M.enemyBarRoot.anchoredPosition = v2(targetX, -64)
end
local list = M.enemyBarList
if not list then list = {}; M.enemyBarList = list end
local cnt = 0
for _, rec in pairs(M.enemyRoster) do cnt = cnt + 1; list[cnt] = rec end
for k = cnt + 1, #list do list[k] = nil end
if cnt == 0 then
if M.enemyBarActive then M.enemyBarActive = false; M.enemyBarGo:SetActive(false) end
return
end
if cnt > 1 then
for a = 2, cnt do
local cur = list[a]; local cid = cur.id or 0; local b = a - 1
while b >= 1 and (list[b].id or 0) > cid do list[b + 1] = list[b]; b = b - 1 end
list[b + 1] = cur
end
end
if not M.enemyBarActive then M.enemyBarActive = true; M.enemyBarGo:SetActive(true) end
local n = math_min(5, cnt)
for i = 1, 5 do
local sl = M.enemyBarSlots[i]
if i <= n then
if not sl then sl = M.makeEnemyBarSlot(i); M.enemyBarSlots[i] = sl end
local rec = list[i]
if not sl.active then sl.active = true; sl.go:SetActive(true) end
if sl.lKey ~= rec.heroKey then sl.lKey = rec.heroKey; sl.lAvOk = false end
if not sl.lAvOk and rec.heroKey then
local he = M.heroSpriteCache[rec.heroKey]
if he and live(he.sprite) then
if _z68(sl.avImg, he) then sl.lAvOk = true; if sl.rmGo then sl.rmGo:SetActive(he.isCircular == true) end end
end
end
local alive = (rec.ebAlive == true)
if sl.lAlive ~= alive then
sl.lAlive = alive
sl.avImg.color = alive and COL_WHITE or COL_ICON_DIM
sl.rmImg.color = alive and COL_HERO or M.colDeadRim
end
local ratio = alive and (rec.healthRatio or 1.0) or 0
local hpW = math_floor(17 * math_max(0, math_min(1, ratio)) + 0.5) * 2
if sl.lHpW ~= hpW then sl.lHpW = hpW; sl.hfRt.sizeDelta = v2(hpW, 3) end
local hpCol = (ratio > 0.35 and M.colBarHp) or (ratio > 0.15 and COL_HP_MID) or COL_HP_LOW
if sl.lHpCol ~= hpCol then sl.lHpCol = hpCol; sl.hfImg.color = hpCol end
local vals = rec.skillVals
local ids = rec.skillIds
local uVal = (vals and vals[3]) or -1
if sl.lUlt ~= uVal then
sl.lUlt = uVal
if uVal == 0 then
sl.udImg.color = M.colUltReady
sl.utTxt.text = ''
elseif uVal > 0 then
sl.udImg.color = M.colUltCd
sl.utTxt.text = tostring(uVal)
else
sl.udImg.color = M.colUltCd
sl.utTxt.text = ''
end
end
local spId = (ids and ids[4]) or 0
if sl.lSpId ~= spId then sl.lSpId = spId; sl.lSpOk = false end
if not sl.lSpOk and spId > 0 then
local se = M.spriteCache[spId]
if se and live(se.sprite) then
sl.siImg.sprite = se.sprite; sl.siImg.color = COL_WHITE; sl.lSpOk = true
end
end
local spVal = (vals and vals[4]) or -1
if sl.lSpVal ~= spVal then
sl.lSpVal = spVal
if spVal == 0 then
sl.sbImg.color = COL_BDR_READY; sl.sdGo:SetActive(false); sl.stTxt.text = ''
elseif spVal > 0 then
sl.sbImg.color = COL_BDR_CD; sl.sdGo:SetActive(true); sl.stTxt.text = tostring(spVal)
else
sl.sbImg.color = COL_BDR_CD; sl.sdGo:SetActive(false); sl.stTxt.text = ''
end
end
elseif sl and sl.active then
sl.active = false; sl.go:SetActive(false)
end
end
end
local function makeMinimapDot(index)
local go, rt, im = uiRect('MmDot' .. index, M.mmDotRoot, 0, 0, 5.5, 5.5, COL_WHITE)
rt.pivot = U.Vector2(0.5, 0.5)
if live(M.dotSprite) then
im.sprite = M.dotSprite
end
im.color = COL_HERO
go:SetActive(false)
return { go = go, rt = rt, img = im, active = false, lx = -9999, ly = -9999, sz = 5.5, lcol = COL_HERO }
end
local function _z18(dotIdx, sx, sy, sizePx, invS, col)
local d = M.mmDots[dotIdx]
if not d then
d = makeMinimapDot(dotIdx)
M.mmDots[dotIdx] = d
end
local lx, ly = sx * invS, sy * invS
if math_abs(lx - d.lx) >= 0.45 or math_abs(ly - d.ly) >= 0.45 then
d.rt.anchoredPosition = v2(lx, ly)
d.lx, d.ly = lx, ly
end
if d.sz ~= sizePx then
d.rt.sizeDelta = v2(sizePx, sizePx)
d.sz = sizePx
end
local c = col or COL_HERO
if d.lcol ~= c then
d.img.color = c
d.lcol = c
end
if not d.active then
d.active = true
d.go:SetActive(true)
end
end
local function hideAimLine()
if M.aimLine and M.aimLine.active then
M.aimLine.active = false
pcall(setActive, M.aimLine.go, false)
end
if M.aimDot and M.aimDot.active then
M.aimDot.active = false
pcall(setActive, M.aimDot.go, false)
end
M.aimLineShown = false
end
local function _z1c(manager, host, now)
local hr = M.hostRec
if hr ~= nil and hr.actor ~= nil and fast(hr.actor, 'isRecycled') ~= true then
local ctrl = hr.ctrl or safe(hr.actor, 'ActorControl')
hr.ctrl = ctrl
if fast(ctrl, 'IsDeadState') ~= true then return hr end
return nil
end
if now < M.nextHostScan and now >= M.nextHostScan - 2.0 then return nil end
M.nextHostScan = now + 0.50
M.hostRec = nil
local found = nil
pcall(function()
local cap = host and (safe(host, 'CaptainLinker') or safe(host, 'Captain') or safe(host, 'actor'))
local ca = unwrap(cap)
if ca ~= nil and fast(ca, 'isRecycled') ~= true then
found = ca
end
if not found then
local hlist = safe(manager, 'HeroActors')
if hlist ~= nil then
local cnt = num(safe(hlist, 'Count') or safe(hlist, 'Length')) or 0
for i = 0, math_min(cnt, 20) - 1 do
local a = unwrap(listItem(hlist, i))
if a ~= nil and fast(a, 'isRecycled') ~= true then
local okH, isH = pcall(call0, a, 'IsHostPlayer')
if okH and isH == true then found = a; break end
end
end
end
end
end)
if found ~= nil then
local hid = num(fast(found, 'ObjID')) or 0
M.hostRec = {
id = hid,
actor = found,
ctrl = safe(found, 'ActorControl'),
val = safe(found, 'ValueComponent'),
linker = (hid > 0) and fetchLinker(hid, M.source, found) or nil,
linkerTf = nil,
}
if M.hostRec.linker then M.hostRec.linkerTf = fast(M.hostRec.linker, 'myTransform') end
if fast(M.hostRec.ctrl, 'IsDeadState') ~= true then return M.hostRec end
end
return nil
end
local COL_AIM_DRAG = U.Color(0.96, 0.99, 1.0, 0.90)
local function _z1d(hr, now)
local bm = M.aimBm
if bm == nil and now >= (M.nextAimBmCheck or 0) then
M.nextAimBmCheck = now + 1.0
local okB, b = pcall(function()
local asg = CS and CS.Assets and CS.Assets.Scripts and CS.Assets.Scripts.GameSystem
local bsCls = asg and asg.CBattleSystem
local bs = bsCls and (bsCls.instance or (bsCls.GetInstance and bsCls.GetInstance())) or nil
local ff = bs and bs.FightForm
return ff and ff.m_skillButtonManager or nil
end)
bm = (okB and b) or nil
M.aimBm = bm
end
if not bm then return false, nil, nil end
local cur = nil
local fld = M.aimCurSlotFld
if fld == nil then
cur = fast(bm, 'm_currentSkillSlotType')
if cur == nil then
local okF, f = pcall(function()
local bt = bm:GetType()
local bf = CS.System.Enum.ToObject(typeof(CS.System.Reflection.BindingFlags), 52)
return bt and bt:GetField('m_currentSkillSlotType', bf) or false
end)
fld = (okF and f) or false
M.aimCurSlotFld = fld
end
end
if cur == nil and fld and fld ~= false then
local okV, v = pcall(fld.GetValue, fld, bm)
if okV then cur = v else M.aimBm = nil; return false, nil, nil end
elseif cur == nil then
cur = fast(bm, 'm_currentSkillSlotType')
end
if cur == nil then return false, nil, nil end
local slotInt
if cur == M.lastSlotRaw then
slotInt = M.lastSlotInt
else
slotInt = num(cur)
if not slotInt then
local cs = tostring(cur)
if cs:find('SLOT_SKILL_EX3', 1, true) then slotInt = 13
elseif cs:find('SLOT_SKILL_1', 1, true) then slotInt = 1
elseif cs:find('SLOT_SKILL_2', 1, true) then slotInt = 2
elseif cs:find('SLOT_SKILL_3', 1, true) then slotInt = 3
else slotInt = -1 end
end
M.lastSlotRaw = cur
M.lastSlotInt = slotInt
end
if slotInt ~= 1 and slotInt ~= 2 and slotInt ~= 3 and slotInt ~= 13 then return false, nil, nil end
local hLk = hr and (hr.linker or hr.actor) or nil
local sc = hLk and fast(hLk, 'SkillControl') or nil
local sArr = sc and fast(sc, 'SkillSlotArray') or nil
local slot = sArr and fast(sArr, slotInt) or nil
local ind = slot and fast(slot, 'skillIndicator') or nil
if ind then
local rd = fast(ind, 'rotateDirection') or fast(ind, 'useSkillDirection')
if rd ~= nil then
local rx, rz = num(fast(rd, 'x')), num(fast(rd, 'z'))
if rx and rz then
local rm = math_sqrt(rx * rx + rz * rz)
if rm > 0.01 then return true, rx / rm, rz / rm end
end
end
end
return true, nil, nil
end
local function _z09(manager, host, camera, width, height, near, invS, now, dt, aimCfg)
if not aimCfg or aimCfg.active ~= true or (aimCfg.drawMode ~= 1 and aimCfg.drawMode ~= 2) then
hideAimLine()
return
end
if not M.aimLine or not live(M.aimLine.go) then return end
local hr = _z1c(manager, host, now)
if not hr then hideAimLine(); return end
local dragFx, dragFz = nil, nil
if aimCfg.drawMode == 2 then
local dragging
dragging, dragFx, dragFz = _z1d(hr, now)
if not dragging then hideAimLine(); return end
end
local hx, hy, hz = _z1b(hr, hr.actor, true)
if not hx then hideAimLine(); return end
local fx, fz = 0, 1
if dragFx and dragFz then
fx, fz = dragFx, dragFz
else
local fwd = fast(hr.actor, 'forward')
if fwd ~= nil then
local x, z = num(fast(fwd, 'x')), num(fast(fwd, 'z'))
if x and z then
local mag = math_sqrt(x * x + z * z)
if mag > 0.001 then fx, fz = x / mag, z / mag end
end
end
end
local maxRange = (aimCfg.range and aimCfg.range > 500) and (aimCfg.range * 0.001) or 15.0
local speed = (aimCfg.speed and aimCfg.speed > 500) and (aimCfg.speed * 0.001) or 20.0
local delay = (aimCfg.delay or 80) * 0.001
local tMode = aimCfg.targetMode or 3
local allowNoSight = (aimCfg.noSight == true)
local bestRec, bestScore, bestHp, bestSeen = nil, math_huge, math_huge, false
local bestTx, bestTy, bestTz = nil, nil, nil
local targets = M.targets
for i = 1, #targets do
local rec = targets[i]
if rec.kind == 'heroes' then
local actor, hp, seen = rec.cAct, rec.cHp, rec.cSeen
if actor == nil then
actor, hp = _z13(rec, now)
if actor ~= nil then seen = _z12(rec, actor, now) end
elseif fast(actor, 'isRecycled') == true then
actor = nil
end
if actor ~= nil and hp and hp > 0 then
if seen or allowNoSight then
local tx, ty, tz = _z1b(rec, actor, seen)
if tx then
if rec.aimPx ~= nil and rec.aimPt ~= nil then
local vdt = now - rec.aimPt
if vdt >= 0.008 and vdt <= 0.15 then
local dx, dz = tx - rec.aimPx, tz - rec.aimPz
local jump = math_sqrt(dx * dx + dz * dz)
if jump < 8.0 then
local nvx, nvz = dx / vdt, dz / vdt
local sp = math_sqrt(nvx * nvx + nvz * nvz)
if sp > 10.5 then local k = 10.5 / sp; nvx, nvz = nvx * k, nvz * k end
rec.aimVx = (rec.aimVx or nvx) * 0.55 + nvx * 0.45
rec.aimVz = (rec.aimVz or nvz) * 0.55 + nvz * 0.45
else
rec.aimVx, rec.aimVz = 0, 0
end
elseif vdt > 0.20 then
rec.aimVx, rec.aimVz = 0, 0
end
end
rec.aimPx, rec.aimPz, rec.aimPt = tx, tz, now
local rx, rz = tx - hx, tz - hz
local dist = math_sqrt(rx * rx + rz * rz)
if dist > 0.1 and dist <= maxRange then
local score
if tMode == 1 then
updateHealth(rec, now, hp)
score = rec.healthRatio or 1.0
elseif tMode == 2 then
score = dist
elseif tMode == 3 then
local proj = rx * fx + rz * fz
if proj < 0 then proj = 0 end
local px, pz = rx - fx * proj, rz - fz * proj
score = math_sqrt(px * px + pz * pz)
else
score = hp
end
if score < bestScore or (score == bestScore and hp < bestHp) then
bestRec, bestScore, bestHp, bestSeen = rec, score, hp, seen
bestTx, bestTy, bestTz = tx, ty, tz
end
end
end
end
end
end
end
if not bestRec then hideAimLine(); return end
local vx, vz = bestRec.aimVx or 0, bestRec.aimVz or 0
if vx * vx + vz * vz < 0.04 then vx, vz = 0, 0 end
local p0x = bestTx + vx * delay
local p0z = bestTz + vz * delay
local rx, rz = p0x - hx, p0z - hz
local a = (vx * vx + vz * vz) - (speed * speed)
local b = 2.0 * (rx * vx + rz * vz)
local c = rx * rx + rz * rz
local tFlight = 0
if math_abs(a) < 1e-4 then
if math_abs(b) > 1e-4 then
local tl = -c / b
if tl > 0 then tFlight = tl end
end
else
local disc = b * b - 4.0 * a * c
if disc >= 0 then
local s = math_sqrt(disc)
local inv2a = 0.5 / a
local t1 = (-b - s) * inv2a
local t2 = (-b + s) * inv2a
if t1 > 0 and t2 > 0 then
tFlight = (t1 < t2) and t1 or t2
elseif t1 > 0 then
tFlight = t1
elseif t2 > 0 then
tFlight = t2
end
end
end
local maxFlight = maxRange / speed
if tFlight < 0 then tFlight = 0 elseif tFlight > maxFlight then tFlight = maxFlight end
local px = p0x + vx * tFlight
local pz = p0z + vz * tFlight
local fdx, fdz = px - hx, pz - hz
if math_sqrt(fdx * fdx + fdz * fdz) > maxRange + 2.0 then
local p0dx, p0dz = p0x - hx, p0z - hz
if math_sqrt(p0dx * p0dx + p0dz * p0dz) <= maxRange + 2.0 then
px, pz = p0x, p0z
else
px, pz = bestTx, bestTz
end
end
local okA, pA = pcall(_z6d, camera, hx, hy + 0.6, hz)
local okB, pB = pcall(_z6d, camera, px, bestTy + 0.6, pz)
if not (okA and okB and pA and pB and finite(pA.x) and finite(pA.y) and finite(pB.x) and finite(pB.y)) then
hideAimLine(); return
end
if pA.z <= near or pB.z <= near then hideAimLine(); return end
local sx1, sy1 = pA.x * invS, pA.y * invS
local sx2, sy2 = pB.x * invS, pB.y * invS
local ldx, ldy = sx2 - sx1, sy2 - sy1
local len = math_sqrt(ldx * ldx + ldy * ldy)
if len < 4 or len > 2400 then hideAimLine(); return end
local isDragMode = (aimCfg.drawMode == 2)
local col = bestSeen and (isDragMode and COL_AIM_DRAG or COL_AIM_SIGHT) or COL_AIM_FOG
local lineH = isDragMode and 1.8 or 2.6
local ang = math_atan2(ldy, ldx) * RAD2DEG
local ln = M.aimLine
if math_abs(sx1 - (ln.lx1 or -9999)) >= 0.40 or math_abs(sy1 - (ln.ly1 or -9999)) >= 0.40 then
ln.rt.anchoredPosition = v2(sx1, sy1)
ln.lx1, ln.ly1 = sx1, sy1
end
if math_abs(len - (ln.llen or -1)) >= 0.8 or ln.lH ~= lineH then
ln.rt.sizeDelta = v2(len, lineH)
ln.llen = len; ln.lH = lineH
end
if math_abs(ang - (ln.lang or -9999)) >= 0.35 then
ln.rt.localEulerAngles = v3(0, 0, ang)
ln.lang = ang
end
if ln.lcol ~= col then ln.img.color = col; ln.lcol = col end
if not ln.active then ln.active = true; ln.go:SetActive(true) end
local dtUi = M.aimDot
if dtUi then
if math_abs(sx2 - (dtUi.lx or -9999)) >= 0.40 or math_abs(sy2 - (dtUi.ly or -9999)) >= 0.40 then
dtUi.rt.anchoredPosition = v2(sx2, sy2)
dtUi.lx, dtUi.ly = sx2, sy2
end
if dtUi.lcol ~= col then dtUi.img.color = col; dtUi.lcol = col end
if not dtUi.active then dtUi.active = true; dtUi.go:SetActive(true) end
end
M.aimLineShown = true
end
local function makeView(index)
local go, rt = uiNode('Box' .. index, M.boxRoot, 0, 0, M.heroBoxW, M.heroBoxH)
local v = {
go = go,
rt = rt,
active = false,
frameVisible = false,
avatarActive = false,
ringActive = false,
avatarKey = nil,
avatarLoaded = false,
avatarIsCircular = true,
hpActive = false,
txtActive = false,
kind = nil,
hpTier = -1,
lastHpInt = -1,
lx = -9999, ly = -9999,
lastFill = -1,
}
if M.useSliced and M.boxSprite ~= nil then
local im = go:AddComponent(typeof(U.UI.Image))
im.sprite = M.boxSprite
im.type = U.UI.Image.Type.Sliced
im.fillCenter = false
im.raycastTarget = false
im.color = COL_HERO
im.enabled = false
v.boxImg = im
else
local bw, bh, t = M.heroBoxW, M.heroBoxH, 2.0
v.edges = {}
local dims = {
{ 0, 0, t, bh },
{ bw - t, 0, t, bh },
{ 0, 0, bw, t },
{ 0, bh - t, bw, t },
}
for i = 1, 4 do
local d = dims[i]
local ego, er, im = uiRect('Edge' .. i, rt, d[1], d[2], d[3], d[4], COL_HERO)
ego:SetActive(false)
v.edges[i] = { go = ego, rt = er, im = im }
end
end
local diam = M.heroAvatarDiam
local icoGo, icoRt = uiCenterNode('HeroFace', rt, diam, diam)
local icoImg = icoGo:AddComponent(typeof(U.UI.Image))
icoImg.raycastTarget = false
icoImg.preserveAspect = true
icoImg.color = COL_WHITE
icoGo:SetActive(false)
local ringGo, ringRt = uiCenterNode('HeroRing', rt, diam + 2, diam + 2)
local ringImg = ringGo:AddComponent(typeof(U.UI.Image))
ringImg.raycastTarget = false
ringImg.color = COL_WHITE
if M.ringSprite ~= nil then ringImg.sprite = M.ringSprite end
ringGo:SetActive(false)
v.avatar = {
go = icoGo, rt = icoRt, img = icoImg,
ringGo = ringGo, ringRt = ringRt, ringImg = ringImg,
}
local bg, br = uiRect('HealthBg', rt, 0, 0, 0, 0, COL_HP_BG)
local _, fr, im = uiRect('HealthFill', br, 1, 1, 0, 0, COL_HP_HIGH)
v.health = { go = bg, rt = br, fill = fr, image = im }
bg:SetActive(false)
local tx = uiLabel('HealthVal', rt, -10, 7, M.jungleBarW + 20, 12, 10, true)
v.healthText = tx
v.healthTextRt = tx.rectTransform
v.healthTextGo = tx.gameObject
v.healthTextGo:SetActive(false)
go:SetActive(false)
return v
end
local SKILL_STRIP_W = 118
local SKILL_STRIP_H = 28
local function makeSkillView(index)
local go, rt = uiNode('HeroSkills' .. index, M.skillRoot, 0, 0, SKILL_STRIP_W, SKILL_STRIP_H)
local sv = {
go = go,
rt = rt,
active = false,
lx = -9999,
ly = -9999,
cells = {},
}
for j = 1, 4 do
local x = (j - 1) * 30
local _, _, border = uiRect('Bdr' .. j, rt, x, 0, 28, 28, COL_BDR_CD)
if live(M.circleFillSprite) then border.sprite = M.circleFillSprite end
local _, _, icon = uiRect('Ico' .. j, rt, x + 2, 2, 24, 24, COL_ICON_MISS)
if live(M.circleFillSprite) then icon.sprite = M.circleFillSprite end
icon.preserveAspect = true
local cdBgGo, _, cdBg = uiRect('CdBg' .. j, rt, x + 2, 2, 24, 24, COL_CD_BG)
if live(M.circleFillSprite) then cdBg.sprite = M.circleFillSprite end
local tx = uiLabel('CdTxt' .. j, rt, x, 0, 28, 28, 14, true)
sv.cells[j] = {
border = border,
icon = icon,
cdBgGo = cdBgGo,
cdBg = cdBg,
text = tx,
id = -1,
loaded = false,
sig = nil,
cdBgActive = true,
lastFontSize = 14,
}
end
go:SetActive(false)
return sv
end
local function setViewActive(v, flag)
if v.active ~= flag then
v.active = flag
v.go:SetActive(flag)
end
end
local function setFrameVisible(v, flag)
if v.frameVisible == flag then return end
v.frameVisible = flag
if v.boxImg then
v.boxImg.enabled = flag
elseif v.edges then
for i = 1, 4 do v.edges[i].go:SetActive(flag) end
end
end
local function setAvatarVisible(v, flag, showRing)
if v.avatarActive ~= flag then
v.avatarActive = flag
v.avatar.go:SetActive(flag)
end
local rFlag = flag and (showRing == true)
if v.ringActive ~= rFlag then
v.ringActive = rFlag
v.avatar.ringGo:SetActive(rFlag)
end
end
local function _z6b(v, record)
local key = record.heroKey
if v.avatarKey ~= key then
v.avatarKey = key
v.avatarLoaded = false
v.avatar.img.sprite = nil
end
if v.avatarLoaded and not live(v.avatar.img.sprite) then
v.avatarLoaded = false
v.avatar.img.sprite = nil
end
if not v.avatarLoaded and key then
local entry = M.heroSpriteCache[key]
if entry and live(entry.sprite) then
if _z68(v.avatar.img, entry) then
v.avatarIsCircular = (entry.isCircular == true)
v.avatarLoaded = true
end
end
end
if not v.avatarLoaded then
setAvatarVisible(v, false, false)
return
end
setAvatarVisible(v, true, v.avatarIsCircular)
end
local function _z6a(v, record, cxScreen, cyScreen)
local invS = 1 / (M.scale or 1)
local cx, cy = cxScreen * invS, cyScreen * invS
local isJungle = (record.kind == 'jungle')
local kindChanged = (v.kind ~= record.kind)
if isJungle then
setFrameVisible(v, false)
setAvatarVisible(v, false, false)
local barW = M.jungleBarW
local bx = cx - barW * 0.5
local by = cy + 16
if math_abs(bx - v.lx) >= 0.6 or math_abs(by - v.ly) >= 0.6 then
v.rt.anchoredPosition = v2(bx, by)
v.lx, v.ly = bx, by
end
if kindChanged then
v.rt.sizeDelta = U.Vector2(barW, 18)
v.health.rt.anchoredPosition = U.Vector2(0, 0)
v.health.rt.sizeDelta = U.Vector2(barW, 6)
v.healthTextRt.anchoredPosition = U.Vector2(-10, 7)
v.healthTextRt.sizeDelta = U.Vector2(barW + 20, 12)
v.healthText.color = COL_WHITE
v.lastFill = -1
v.lastHpInt = -1
end
local hp = v.health
local ratio = record.healthRatio
if finite(ratio) then
if not v.hpActive then v.hpActive = true; hp.go:SetActive(true) end
local fillPx = (barW - 2) * ratio
if math_abs(fillPx - v.lastFill) >= 0.5 then
hp.fill.sizeDelta = v2(fillPx, 4)
v.lastFill = fillPx
end
local hpInt = math_floor(record.health or 0)
if hpInt ~= v.lastHpInt then
v.healthText.text = tostring(hpInt)
v.lastHpInt = hpInt
end
local jt = record.jTier or 1
if jt ~= v.lastJTier or kindChanged then
v.lastJTier = jt
v.healthText.color = (jt == 3 and M.colJBoss) or (jt == 2 and M.colJBuff) or COL_WHITE
end
if not v.txtActive then v.txtActive = true; v.healthTextGo:SetActive(true) end
local tier = ratio > 0.6 and 2 or (ratio > 0.3 and 1 or 0)
if tier ~= v.hpTier then
v.hpTier = tier
hp.image.color = (tier == 2 and COL_HP_HIGH) or (tier == 1 and COL_HP_MID) or COL_HP_LOW
end
else
if v.hpActive then v.hpActive = false; hp.go:SetActive(false) end
if v.txtActive then v.txtActive = false; v.healthTextGo:SetActive(false) end
end
v.kind = record.kind
v.id = record.id
setViewActive(v, true)
return
end
local cfg = M.cfg
local showBox = (cfg.box == true)
local showHpBar = (cfg.hpBar == true)
local showHpText = (cfg.hpText == true)
setFrameVisible(v, showBox)
local bw, bh = M.heroBoxW, M.heroBoxH
local lx = cx - bw * 0.5
local ly = cy - bh * 0.5
if math_abs(lx - v.lx) >= 0.35 or math_abs(ly - v.ly) >= 0.35 then
v.rt.anchoredPosition = v2(lx, ly)
v.lx, v.ly = lx, ly
end
if kindChanged then
v.rt.sizeDelta = U.Vector2(bw, bh)
v.health.rt.anchoredPosition = U.Vector2(-8, 0)
v.health.rt.sizeDelta = U.Vector2(5, bh)
v.healthTextRt.anchoredPosition = U.Vector2(-10, bh + 2)
v.healthTextRt.sizeDelta = U.Vector2(bw + 20, 14)
v.lastFill = -1
v.lastHpInt = -1
v.hpTier = -1
end
if showBox then
_z6b(v, record)
else
setAvatarVisible(v, false, false)
end
local hp = v.health
local ratio = record.healthRatio
if finite(ratio) then
local tier = ratio > 0.6 and 2 or (ratio > 0.3 and 1 or 0)
local hpCol = (tier == 2 and COL_HP_HIGH) or (tier == 1 and COL_HP_MID) or COL_HP_LOW
if showHpBar then
if not v.hpActive then v.hpActive = true; hp.go:SetActive(true) end
local fillPx = (bh - 2) * ratio
if math_abs(fillPx - v.lastFill) >= 0.5 then
hp.fill.sizeDelta = v2(3, fillPx)
v.lastFill = fillPx
end
if tier ~= v.hpTier then
hp.image.color = hpCol
end
elseif v.hpActive then
v.hpActive = false; hp.go:SetActive(false)
end
if showHpText and finite(record.health) and record.health > 0 then
local hpVal = record.health
local hpKey = (hpVal >= 1000) and (100000 + math_floor(hpVal / 100 + 0.5)) or math_floor(hpVal + 0.5)
if hpKey ~= v.lastHpInt then
v.healthText.text = formatHpCompact(hpVal)
v.lastHpInt = hpKey
end
if tier ~= v.hpTier then
v.healthText.color = hpCol
end
if not v.txtActive then v.txtActive = true; v.healthTextGo:SetActive(true) end
elseif v.txtActive then
v.txtActive = false; v.healthTextGo:SetActive(false)
end
v.hpTier = tier
else
if v.hpActive then v.hpActive = false; hp.go:SetActive(false) end
if v.txtActive then v.txtActive = false; v.healthTextGo:SetActive(false) end
end
v.kind = record.kind
v.id = record.id
setViewActive(v, true)
end
local function _z69(sv, record, px, py, screenW, screenH)
local s = M.scale or 1
local invS = 1 / s
local lx = px * invS - SKILL_STRIP_W * 0.5
local ly = py * invS
local maxX = screenW * invS - SKILL_STRIP_W - 2
local maxY = screenH * invS - SKILL_STRIP_H - 2
if lx < 2 then lx = 2 elseif lx > maxX then lx = maxX end
if ly < 2 then ly = 2 elseif ly > maxY then ly = maxY end
if math_abs(lx - sv.lx) >= 0.35 or math_abs(ly - sv.ly) >= 0.35 then
sv.rt.anchoredPosition = v2(lx, ly)
sv.lx, sv.ly = lx, ly
end
local ids = record.skillIds
local vals = record.skillVals
local est = record.skillEst
for j = 1, 4 do
local cell = sv.cells[j]
local id = ids and ids[j] or 0
local val = vals and vals[j] or -1
local isEst = est and est[j] == true
if cell.id ~= id then
cell.id = id
cell.icon.sprite = live(M.circleFillSprite) and M.circleFillSprite or nil
cell.loaded = false
cell.sig = nil
end
if cell.loaded and not live(cell.icon.sprite) then
cell.loaded = false
cell.icon.sprite = live(M.circleFillSprite) and M.circleFillSprite or nil
cell.sig = nil
end
if not cell.loaded and id > 0 then
local entry = M.spriteCache[id]
if entry and live(entry.sprite) then
cell.icon.sprite = entry.sprite
cell.loaded = true
cell.sig = nil
end
end
local sig = (val + 10) * 4 + (isEst and 2 or 0) + (cell.loaded and 1 or 0)
if cell.sig ~= sig then
cell.sig = sig
local ready = (val == 0)
local onCd = (val > 0)
if not cell.loaded then
cell.icon.color = COL_ICON_MISS
elseif onCd or val < 0 then
cell.icon.color = COL_ICON_DIM
else
cell.icon.color = COL_WHITE
end
cell.border.color = ready and COL_BDR_READY or ((onCd and isEst) and COL_BDR_EST or COL_BDR_CD)
if ready then
if cell.cdBgActive then cell.cdBgActive = false; cell.cdBgGo:SetActive(false) end
cell.text.text = ''
else
if not cell.cdBgActive then cell.cdBgActive = true; cell.cdBgGo:SetActive(true) end
local wantSize = 14
if val >= 100 then
wantSize = 12
elseif val < 0 then
wantSize = 13
end
if cell.lastFontSize ~= wantSize then
cell.lastFontSize = wantSize
cell.text.fontSize = wantSize
end
if val > 0 then
cell.text.text = tostring(val)
cell.text.color = isEst and COL_TXT_EST or COL_WHITE
elseif val == -2 then
cell.text.text = '—'
cell.text.color = COL_WHITE
else
cell.text.text = '?'
cell.text.color = COL_WHITE
end
end
end
end
setViewActive(sv, true)
end
local function clearBoxes()
for i = 1, #M.targets do
local rec = M.targets[i]
if rec.kind == 'heroes' then _z17(rec) end
end
for i = 1, #M.views do
local v = M.views[i]
if v.active then
v.active = false
pcall(setActive, v.go, false)
end
end
for i = 1, #M.skillViews do
local sv = M.skillViews[i]
if sv.active then
sv.active = false
pcall(setActive, sv.go, false)
end
end
for i = 1, #M.mmDots do
local d = M.mmDots[i]
if d.active then
d.active = false
pcall(setActive, d.go, false)
end
end
hideAimLine()
if M.enemyBarGo and M.enemyBarActive then M.enemyBarActive = false; pcall(setActive, M.enemyBarGo, false) end
M.enemyRoster = {}
M.targets = {}
M.soldiers = {}
M.shown = 0
M.skillsShown = 0
M.minimapShown = 0
M.mmDotsShown = 0
M.nextRoster = 0
end
local function destroyRoot()
for i = 1, #M.targets do
local rec = M.targets[i]
if rec.kind == 'heroes' then _z17(rec) end
end
if M.root then pcall(U.Object.Destroy, M.root) end
M.root = nil; M.canvas = nil; M.boxRoot = nil; M.skillRoot = nil
M.mmDotRoot = nil; M.aimLineRoot = nil; M.aimLine = nil; M.aimDot = nil; M.aimLineShown = false
M.enemyBarGo = nil; M.enemyBarRoot = nil; M.enemyBarSlots = {}; M.enemyBarActive = false; M.enemyRoster = {}; M.aimBm = nil
M.views = {}; M.skillViews = {}; M.mmDots = {}; M.targets = {}; M.soldiers = {}; M.hostRec = nil; M.world = nil
M.mmDotsShown = 0; uiFormCamCache = nil
M.lastCamera = nil; M.lastScale = -1; M.lastPulseTime = nil; M._ctxUntil = nil; M._ctxCam = nil; M._ctxWorld = nil; M._ctxHost = nil; M._ctxMgr = nil
M.spriteCache = {}; M.spriteCacheCount = 0
M.spriteQueue = {}; M.spriteQueued = {}
M.heroSpriteCache = {}; M.heroSpriteQueue = {}; M.heroSpriteQueued = {}
M.lastSlotRaw = nil; memberCache = {}; memberCount = 0; logicCache = nil; logicUntil = nil
M.nextRoster = 0; M.shown = 0; M.skillsShown = 0; M.minimapShown = 0
pcall(collectgarbage, 'collect')
end
local function update(nowArg)
if M.disposed then destroyRoot(); return end
local now = nowArg or num(U.Time.realtimeSinceStartup)
if not finite(now) then return end
_z66(now)
local espOn = (isEnabledFn() == true)
local aimCfg = (type(getAimLineCfgFn) == 'function') and getAimLineCfgFn() or nil
local wantAimLine = (aimCfg ~= nil and aimCfg.active == true and (aimCfg.drawMode == 1 or aimCfg.drawMode == 2))
if not espOn and not wantAimLine then
if M.root and (M.shown > 0 or M.skillsShown > 0 or M.minimapShown > 0 or M.mmDotsShown > 0 or M.aimLineShown or #M.targets > 0) then
clearBoxes()
end
return
end
local frame = num(U.Time.frameCount)
if M.lastFrame == frame then return end
if now < M.nextPulse and now >= M.nextPulse - 1.0 then return end
local dt = M.lastPulseTime and math_max(0.004, math_min(0.05, now - M.lastPulseTime)) or 0.016
M.lastPulseTime = now
M.lastFrame = frame
M.nextPulse = now + M.minInterval
local world, host, manager, camera, width, height = getContext(now)
if not usable(world, host, manager, camera, width, height) then
if not inBattle() then
if M.root then destroyRoot() end
elseif M.root and (M.shown > 0 or M.skillsShown > 0 or M.minimapShown > 0) then
clearBoxes()
end
return
end
if M.world ~= world then destroyRoot() end
M.world = world
if not ensureRoot() then return end
if M.lastCamera ~= camera then
M.lastCamera = camera
M.cachedNear = num(fast(camera, 'nearClipPlane')) or 0.01
end
if width ~= M.lastSafeW or height ~= M.lastSafeH then
M.lastSafeW, M.lastSafeH = width, height
local safeArea = U.Screen.safeArea
M.cachedSw = (safeArea and safeArea.width) or width
M.cachedSh = (safeArea and safeArea.height) or height
M.cachedSafeX = (safeArea and safeArea.x) or 0
end
local sw, sh = M.cachedSw, M.cachedSh
local scale = math_max(0.7, math_min(2.4, math_min(sw / 1280, sh / 720)))
M.scale = scale
if math_abs(scale - M.lastScale) > 0.005 then
M.lastScale = scale
M.canvas.scaleFactor = scale
end
if now >= M.nextRoster or now < M.nextRoster - 2.0 then
M.nextRoster = now + 1.20
_z14(manager, host, espOn)
end
local blend = 1 - math_exp(-30 * dt)
local invS = 1 / scale
local snapDist = 180 * scale
local count = 0
local skillCount = 0
local mmCount = 0
local dotCount = 0
local targets = M.targets
local near = M.cachedNear
local cfg = M.cfg
if espOn then
local wantHeroView = (cfg.box == true or cfg.hpBar == true or cfg.hpText == true)
local wantSkillCd = (cfg.skillCd == true)
local wantEnemyBar = (cfg.enemyBar == true)
local wantHeroMm = (cfg.heroMm == true)
local wantJungle3d = (cfg.jungle3d == true)
local wantJungleMm = (cfg.jungleMm == true)
local wantBossBuffOnly = (cfg.bossBuffOnly == true)
local wantSoldierMm = false
local doMmDots = (wantJungleMm or wantSoldierMm) and (now >= M.nextMmDotPulse or now < M.nextMmDotPulse - 1.0)
local mmSys, isMini = nil, M.cachedIsMini
if doMmDots then
M.nextMmDotPulse = now + 0.10
local _hRec = M.hostRec
local _hAct = (_hRec and _hRec.actor) or (host and unwrap(safe(host, 'Captain') or safe(host, 'CaptainLinker'))) or nil
if _hAct then
local _hx, _, _hz = _z1b(_hRec or {}, _hAct, true)
if not (_hx and _hz) then
local _htf = fast(_hAct, 'myTransform')
local _hp = _htf and fast(_htf, 'position') or nil
if _hp then _hx, _hz = num(fast(_hp, 'x')), num(fast(_hp, 'z')) end
end
if _hx and _hz then M.cachedHostX, M.cachedHostZ = _hx, _hz end
end
mmSys = getMiniMapSys()
if mmSys ~= nil and (now >= M.nextMiniCheck or now < M.nextMiniCheck - 1.0) then
M.nextMiniCheck = now + 0.25
local okM, resM = pcall(call0, mmSys, 'IsCurMapInMiniState')
if okM and resM ~= nil then M.cachedIsMini = (resM == true); isMini = M.cachedIsMini end
end
end
local halfHeroH = (M.heroBoxH * 0.5) * scale
local skillStripH = SKILL_STRIP_H * scale
local fogSkillBelow = halfHeroH + M.skillFogGapY * scale + skillStripH
local sightSkillBelow = M.skillFootDropY * scale + skillStripH
local doJungleSample = (now >= (M.nextJungleSample or 0) or now < (M.nextJungleSample or 0) - 1.0)
if doJungleSample then M.nextJungleSample = now + 0.066 end
for i = 1, #targets do
local record = targets[i]
local actor, hp, seen, lk
if record.kind == 'heroes' or doJungleSample or record.cAct == nil then
actor, hp = _z13(record, now)
if actor ~= nil then seen, lk = _z12(record, actor, now) end
record.cAct, record.cHp, record.cSeen, record.cLk = actor, hp, seen, lk
else
actor, hp, seen, lk = record.cAct, record.cHp, record.cSeen, record.cLk
end
if actor ~= nil then
if record.kind == 'heroes' then
if wantSkillCd or wantEnemyBar then
_z15(record, actor, lk, seen, now, (not wantSkillCd))
end
record.ebAlive = (hp ~= nil and hp > 0)
if wantEnemyBar then
updateHealth(record, now, hp)
end
if not seen then
if (not wantEnemyBar) and (wantHeroMm or cfg.hpBar or cfg.hpText) then
updateHealth(record, now, hp)
end
if wantHeroMm then
if _z16(record, actor, lk, blend) then
mmCount = mmCount + 1
end
else
_z17(record)
end
if wantHeroView or wantSkillCd then
local px, py = _z11(record, actor, camera, width, height, near, 1.0, false)
if px ~= nil then
px, py = smoothPos(record, px, py, blend, snapDist)
if wantHeroView and count < M.maxViews then
count = count + 1
local v = M.views[count]
if not v then v = makeView(count); M.views[count] = v end
_z6a(v, record, px, py)
end
if wantSkillCd and skillCount < 5 then
local sx, sy = smoothSkillPos(record, px, py - fogSkillBelow, blend, snapDist, false)
skillCount = skillCount + 1
local sv = M.skillViews[skillCount]
if not sv then sv = makeSkillView(skillCount); M.skillViews[skillCount] = sv end
_z69(sv, record, sx, sy, width, height)
end
else
record.sHas = false
record.skHas = false
end
end
else
record.mmForced = false
record.mmHas = false
record.sHas = false
if wantSkillCd and skillCount < 5 then
local fx, fy = _z11(record, actor, camera, width, height, near, M.skillFootWorldY, true)
if fx ~= nil then
local sx, sy = smoothSkillPos(record, fx, fy - sightSkillBelow, blend, snapDist, true)
skillCount = skillCount + 1
local sv = M.skillViews[skillCount]
if not sv then sv = makeSkillView(skillCount); M.skillViews[skillCount] = sv end
_z69(sv, record, sx, sy, width, height)
else
record.skHas = false
end
end
end
else
local jTier = record.jTier or 1
if (not seen) and ((not wantBossBuffOnly) or jTier >= 2) then
if wantJungle3d and count < M.maxViews then
local px, py = _z11(record, actor, camera, width, height, near, 1.1, false, now)
if px ~= nil then
px, py = smoothPos(record, px, py, blend, snapDist)
if doJungleSample or not record.healthRatio then updateHealth(record, now, hp) end
count = count + 1
local v = M.views[count]
if not v then v = makeView(count); M.views[count] = v end
_z6a(v, record, px, py)
else
record.sHas = false
end
end
if doMmDots and wantJungleMm and mmSys ~= nil and dotCount < MAX_MM_DOTS then
local jAlive = (fast(record.ctrl, 'bIsLifeDead') ~= true) and (fast(record.ctrl, 'IsDeadState') ~= true) and (fast(record.ctrl, 'IsFakeDead') ~= true)
if jAlive then
if lk ~= nil then
if fast(lk, 'isRecycled') == true or num(fast(lk, 'ObjID')) ~= record.id or fast(lk, 'bVisible') == true then
jAlive = false
else
record.hadLinker = true
local lkCtrl = fast(lk, 'ActorControl')
if lkCtrl ~= nil and (fast(lkCtrl, 'IsDeadState') == true or fast(lkCtrl, 'IsFakeDead') == true) then jAlive = false end
end
elseif record.hadLinker == true or record.linkerRecycled == true then
jAlive = false
end
end
if jAlive then
if now >= (record.nextJDeadChk or 0) or now < (record.nextJDeadChk or 0) - 2.0 then
record.nextJDeadChk = now + 0.30
local jDead = false
local jMax = record.val and num(fast(record.val, 'actorHpTotal')) or nil
if jMax ~= nil and jMax <= 100 then jDead = true end
if not jDead and record.ctrl ~= nil then
local okNd, nd = pcall(call0, record.ctrl, 'IsNeedSetDeadState')
if okNd and nd == true then jDead = true end
end
if not jDead and record.val ~= nil then
local okHr, hr = pcall(call0, record.val, 'GetHpRate')
if okHr and num(hr) ~= nil and num(hr) <= 0 then jDead = true end
end
record.jDeadCached = jDead
end
if record.jDeadCached == true then jAlive = false end
end
if jAlive then
local jx, jy, jz = _z1b(record, actor, false, now)
if jx and jy > -5 and (math_abs(jx) >= 0.05 or math_abs(jz) >= 0.05) and math_abs(jx) <= 62 and math_abs(jz) <= 62 then
local nearMe = false
if M.cachedHostX and M.cachedHostZ then
local dxh, dzh = jx - M.cachedHostX, jz - M.cachedHostZ
if (dxh * dxh + dzh * dzh) <= 121.0 then nearMe = true end
end
if not nearMe then
local mx, my = _z10(mmSys, isMini, jx, jy, jz, width, height)
if mx then
dotCount = dotCount + 1
local dSz = (jTier == 3 and 12.5) or (jTier == 2 and 10.5) or 8.5
local dCol = (jTier == 3 and M.colJBoss) or (jTier == 2 and M.colJBuff) or M.colJSmall
_z18(dotCount, mx, my, dSz, invS, dCol)
end
end
end
end
end
else
record.sHas = false
end
end
else
if record.kind == 'heroes' then
record.ebAlive = false
_z17(record)
end
end
end
if doMmDots and wantSoldierMm and mmSys ~= nil and dotCount < MAX_MM_DOTS then
local soldiers = M.soldiers
for i = 1, #soldiers do
if dotCount >= MAX_MM_DOTS then break end
local srec = soldiers[i]
local hx3, hz3 = nil, nil
if i == 1 then
local hRec = M.hostRec
local hAct = (hRec and hRec.actor) or (host and unwrap(safe(host, 'CaptainLinker') or safe(host, 'Captain'))) or nil
if hAct then
local _hx, _, _hz = _z1b(hRec or {}, hAct, true)
if _hx and _hz then M.cachedHostX, M.cachedHostZ = _hx, _hz end
end
end
hx3, hz3 = M.cachedHostX, M.cachedHostZ
local sactor, shp = _z13(srec, now)
if sactor ~= nil and shp and shp > 0 then
local sSeen, slk = _z12(srec, sactor, now)
local slkValid = (slk ~= nil and fast(slk, 'isRecycled') ~= true and num(fast(slk, 'ObjID')) == srec.id)
local slkHidden = (not slkValid and M.source == 'logic') or (slkValid and fast(slk, 'bVisible') ~= true)
if (not sSeen) and slkHidden then
local slkCtrl = slkValid and fast(slk, 'ActorControl') or nil
local slkDead = (slkCtrl ~= nil) and (fast(slkCtrl, 'IsDeadState') == true or fast(slkCtrl, 'IsFakeDead') == true)
if not slkDead then
local sx3, sy3, sz3 = _z1b(srec, sactor, false)
if sx3 and (math_abs(sx3) >= 0.05 or math_abs(sz3) >= 0.05) and math_abs(sx3) <= 68 and math_abs(sz3) <= 68 and sy3 > -10 then
local nearHost = false
if hx3 and hz3 then
local dxh, dzh = sx3 - hx3, sz3 - hz3
if (dxh * dxh + dzh * dzh) <= 90.25 then nearHost = true end
end
if not nearHost then
local mx, my = _z10(mmSys, isMini, sx3, sy3, sz3, width, height)
if mx then
dotCount = dotCount + 1
_z18(dotCount, mx, my, 7.0, invS, M.colJSmall)
end
end
end
end
end
end
end
end
else
for i = 1, #targets do
local rec = targets[i]
if rec.kind == 'heroes' and rec.mmForced then _z17(rec) end
end
end
for i = count + 1, #M.views do
setViewActive(M.views[i], false)
end
for i = skillCount + 1, #M.skillViews do
setViewActive(M.skillViews[i], false)
end
if (not espOn) or (not (cfg.jungleMm == true or cfg.soldierMm == true)) or doMmDots then
for i = dotCount + 1, #M.mmDots do
local d = M.mmDots[i]
if d.active then
d.active = false
d.go:SetActive(false)
end
end
M.mmDotsShown = dotCount
end
pcall(M.updateEnemyBar, now, espOn)
_z09(manager, host, camera, width, height, near, invS, now, dt, aimCfg)
M.shown = count
M.skillsShown = skillCount
M.minimapShown = mmCount
if espOn then pumpSpriteQueue(now) end
end
function M.setConfig(k, v)
if type(k) == 'table' then
for ck, cv in pairs(k) do M.cfg[ck] = (cv == true) end
elseif type(k) == 'string' then
M.cfg[k] = (v == true)
end
if M.cfg.heroMm == false then
for i = 1, #M.targets do
local rec = M.targets[i]
if rec.kind == 'heroes' then _z17(rec) end
end
end
M.nextRoster = 0
end
function M.pulse(nowArg)
if M.busy then return end
M.busy = true
local ok = pcall(update, nowArg)
M.busy = false
if not ok then pcall(clearBoxes) end
end
function M.clear()
pcall(clearBoxes)
end
function M.destroy()
M.disposed = true
pcall(destroyRoot)
end
return M
end
local function _z3c(isTurboFn)
local isV534 = (rawget(_G, '__LWS_NATIVE_V534') == true)
local enabledKey = isV534 and 'LWS2K6.Qe.Enabled' or _S[31]
local cdPfx = isV534 and 'LWS2K6.Qe.CD.' or _S[40]
local procPfx = isV534 and 'LWS2K6.Qe.Proc.' or _S[41]
local usedPfx = isV534 and 'LWS2K6.Qe.Used.' or _S[42]
local q = {
enabledKey = enabledKey,
nextPoll = 0,
status = 'Đang tắt',
used = {},
cycleUsed = {},
processedAt = {},
cooldowns = {},
procCount = {},
lastSeq = {},
blocked = {},
lastCD = {},
cdOwned = {},
observed = {},
itemCache = {},
sells = 0,
buys = 0,
casts = 0,
index = 1,
loops = 0,
passiveStaleSince = nil,
}
local autoDefaults = { orb = 25, rock = 35 }
local sickleBuffs = { 911271, 9112710, 9112713, 9112714 }
local catalog = {
{ key = 'armor', name = 'Giáp hộ mệnh', id = 1337, passive = 91337 },
{ key = 'orb', name = 'Quả cầu băng sương', id = 1242, hold = 2 },
{ key = 'sickle', name = 'Liềm đoạt mệnh', id = 11271, alias = 1127, passive = 911271 },
{ key = 'diminisher', name = 'Thương khung kiếm', id = 1149, hold = 3 },
{ key = 'rock', name = 'Thuẫn nham thạch', id = 1340, hold = 3 },
{ key = 'hercules', name = 'Hercules thịnh nộ', id = 1327, hold = 3 },
{ key = 'bow', name = 'Cung tà ma', id = 1145, hold = 3 },
{ key = 'eclipse', name = 'Xạ Nhật cung', id = 1148, hold = 3 },
{ key = 'carano', name = 'Thệ ước Carano', id = 1249, passive = 91249, hold = 3 },
{ key = 'stealth', name = 'Vô ảnh tiễn', id = 1161, hold = 3 },
{ key = 'pain', name = 'Giáp thống khổ', id = 1328, passive = 91328, hold = 3 },
}
q.catalog = catalog
local byKey = {}
for _, v in ipairs(catalog) do byKey[v.key] = v end
local function finite(n)
n = tonumber(n)
return n and n == n and n ~= math.huge and n ~= -math.huge and n or nil
end
local function wipe(t)
for k in pairs(t) do t[k] = nil end
return t
end
local function isTurbo()
return type(isTurboFn) == 'function' and isTurboFn() == true
end
function q.enabled()
return _z5f()
end
function q.selected(k) return _z61(k) end
function q.allOrder() return qeAllOrder() end
function q.order() return qeSelectedOrder() end
function q.autoEnabled(k) return autoDefaults[k] ~= nil and _z5a(k) end
function q.autoThreshold(k) return _z5b(k) end
function q.dropSnapshot() q.current = nil; q.snapshotPool = nil; q.sickleCandidates = nil end
function q.enable(val)
local vInt = val and 1 or 0
E.PlayerPrefs.SetInt(_S[31], vInt)
if isV534 then E.PlayerPrefs.SetInt('LWS2K6.Qe.Enabled', vInt) end
E.PlayerPrefs.Save()
q.nextPoll = 0
if not val then
q.dropSnapshot(); q.pending = nil; q.recovery = nil; q.autoPending = nil; q.autoHoldUntil = 0; q.status = 'Đang tắt'
else
q.status = 'Sẵn sàng'
end
end
local function configuration(id)
local info = CS.Assets.Scripts.GameSystem.CBattleEquipSystem.GetEquipInfo(id)
local c = info and info.m_resEquipInBattle
if not c or tonumber(c.bInvalid or 0) ~= 0 then return nil end
local checked, sickle = pcall(function()
local list = c.astPassiveSkill
if not list then return nil end
local size = tonumber(list.Length) or 4
for i = 0, math.min(8, size) - 1 do
local passive = list[i]
local pid = passive and tonumber(passive.dwID)
if pid == 911271 or pid == 91127 then return true end
end
return false
end)
return {
id = tonumber(c.wID),
buy = tonumber(c.dwBuyPrice),
sale = tonumber(c.dwSalePrice),
active = tonumber(c.dwActiveSkillID or 0),
top = tonumber(c.bIsTopGear or 0) == 1,
sickle = checked and sickle or nil,
passiveChecked = checked and sickle ~= nil,
}
end
local function resolveSickle(shop, inventory)
local candidates = q.sickleCandidates or {}; q.sickleCandidates = candidates
for i = #candidates, 1, -1 do candidates[i] = nil end
for _, id in ipairs({ 1138, 11271, 1127 }) do
local item = q.itemCache[id]
if item == nil then
local ok, val = pcall(configuration, id)
item = ok and val or false
q.itemCache[id] = item
end
if item and (id == 1138 and item.sickle == true or id == 11271 and (item.sickle == true or not item.passiveChecked) or (id == 1127 and item.sickle == true)) then
candidates[#candidates + 1] = item
end
end
local owned
for _, item in ipairs(candidates) do
for _, v in ipairs(inventory) do
if v.id == item.id then
if owned and owned.id ~= item.id then return nil, 'Có nhiều loại Liềm trong túi' end
owned = item
end
end
end
if owned then return owned end
for _, item in ipairs(candidates) do
if shop:IsEquipAllowBought(item.id) == true then return item end
end
return nil, 'Game chưa cho mua Liềm ở chế độ này'
end
local function find(s, id)
local slot, count = nil, 0
for _, v in ipairs(s.inventory) do
if v.id == id then slot = v.slot; count = count + math.max(1, v.amount or 1) end
end
return slot, count
end
local markerKinds = { 'armor', 'sickle', 'carano', 'pain' }
local markerKeys, markerValues = {}, {}
for _, kind in ipairs(markerKinds) do
local pfx = procPfx .. kind .. '.'
markerKeys[kind] = { seq = pfx .. 'Seq', actor = pfx .. 'Actor', at = pfx .. 'Time', cd = pfx .. 'CD' }
markerValues[kind] = {}
end
local useValue = {}
local function context()
local bl = CS.Assets.Scripts.GameLogic.BattleLogic and CS.Assets.Scripts.GameLogic.BattleLogic.instance
if not bl or bl.isRuning ~= true then return nil, 'outside' end
local host = CS.Kyrios.KyriosFramework.hostLogic
local player = host and host.hostPlayer
local h = player and player.CaptainLinker
if not h or not h.HasValue then return nil, 'waiting' end
local actor = h.handle
local battle = CS.Assets.Scripts.GameSystem.CBattleSystem.instance
local shop = battle and battle.TheBattleEquipSystem
local eq = shop and shop.HostEquipComp
if not actor or not eq then return nil, 'waiting' end
local sh = shop.m_hostCtrlHero
if not sh or not sh.HasValue or sh.handle.ObjID ~= actor.ObjID then return nil, 'waiting' end
local value = actor.ValueComponent
if not value then return nil, 'waiting' end
local pool = q.snapshotPool
if not pool then
pool = { snapshot = {}, inventory = {}, inventoryRows = {}, items = {}, cds = {}, activeSlots = {}, activeReady = {}, controls = {}, controlRows = {}, effect = {} }
q.snapshotPool = pool
end
local inventory = wipe(pool.inventory)
for i = 0, 5 do
local v = eq:GetEquipInfo(i)
local id = v and tonumber(v.m_equipID or 0) or 0
if id > 0 then
local n = #inventory + 1
local row = pool.inventoryRows[n]
if not row then row = {}; pool.inventoryRows[n] = row end
row.slot = i; row.id = id; row.amount = tonumber(v.m_amount or 1)
inventory[n] = row
if not q.itemCache[id] then q.itemCache[id] = configuration(id) end
end
end
local items = wipe(pool.items)
local cds = wipe(pool.cds)
local sickleNotice
local hasSelectedOwned = false
local ownedPassive = false
local ownedActive = false
local wantAutoOrb, wantAutoRock = false, false
for _, c in ipairs(catalog) do
if _z61(c.key) then
local item
if c.key == 'sickle' then
item, sickleNotice = resolveSickle(shop, inventory)
else
item = q.itemCache[c.id]
if not item then item = configuration(c.id); q.itemCache[c.id] = item end
end
items[c.key] = item
if item then
for i = 1, #inventory do
if inventory[i].id == item.id then
hasSelectedOwned = true
if c.passive then ownedPassive = true else ownedActive = true end
if c.key == 'orb' and _z5a('orb') then wantAutoOrb = true end
if c.key == 'rock' and _z5a('rock') then wantAutoRock = true end
break
end
end
end
end
end
local aid = tostring(actor.ObjID)
local res = pool.snapshot
if not hasSelectedOwned and not q.pending and not q.recovery then
res.id = aid; res.session = (isV534 and 'v534:' or 'v532:') .. aid
res.hp = 1; res.maxHp = 1; res.gold = 0; res.dead = false
res.inventory = inventory; res.items = items; res.cds = cds; res.full = false
res.shop = shop; res.actor = actor; res.permitted = false
res.hasSelectedOwned = false; res.ownedPassive = false; res.ownedActive = false
res.activeSlots = wipe(pool.activeSlots); res.activeReady = wipe(pool.activeReady); res.controls = wipe(pool.controls)
res.sickleEffect = nil; res.battleTime = nil
return res
end
local hp, maxHp, gold = finite(value.actorHp), finite(value.actorHpTotal), finite(value.GoldCoinInBattle)
if not hp or not maxHp or maxHp <= 0 or not gold then return nil, 'waiting' end
local prefs = E.PlayerPrefs
local now = finite(E.Time.unscaledTime)
local passiveFresh = false
if ownedPassive or items.armor or items.sickle or items.carano or items.pain then
local at = finite(prefs.GetFloat(cdPfx .. 'At', -1))
passiveFresh = (now and at and at <= now + 0.25 and now - at <= 1.5 and prefs.GetString(cdPfx .. 'Actor', '') == aid) == true
if passiveFresh then
q.passiveStaleSince = nil
elseif not q.passiveStaleSince and now then
q.passiveStaleSince = now
end
end
for _, c in ipairs(catalog) do
local item = items[c.key]
if item then
local okCd, cd = pcall(function()
if c.passive then
if not passiveFresh then return nil end
local k = c.key
if k == 'sickle' and item.id == 1127 then k = 'sickleLegacy' end
return prefs.GetInt(cdPfx .. k, -1)
end
return eq:GetEquipActiveSkillCD(item.id)
end)
if okCd then
local cv = finite(cd)
if cv and cv >= 0 then cds[c.key] = cv end
end
end
end
local okBt, battleTime = pcall(function()
local mgr = CS.Kyrios.KyriosFramework.KdaMgr
local st = mgr and mgr.statistics
local tv = st and st.LogicFrameTick
local tk = finite(tv)
if not tk and tv then tk = finite(CS.System.Convert.ToDouble(tv)) end
return tk and tk >= 0 and tk / 1000 or nil
end)
if not okBt then battleTime = nil end
local activeSlots = wipe(pool.activeSlots)
local activeReady = wipe(pool.activeReady)
local controls = wipe(pool.controls)
local needAutoScan = false
if hp > 0 and (wantAutoOrb or wantAutoRock) then
local hpPct = (hp * 100) / maxHp
if (wantAutoOrb and hpPct < (_z5b('orb') + 12)) or (wantAutoRock and hpPct < (_z5b('rock') + 12)) then
needAutoScan = true
end
