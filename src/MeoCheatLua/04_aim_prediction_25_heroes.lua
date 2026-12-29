if ok and w then return w end
end
if M.logicUntil and now < M.logicUntil and now >= M.logicUntil - 0.5 then
return M.logicCache
end
M.logicUntil = now + 0.5
M.logicCache = nil
local ok, world = pcall(function()
local kind = typeof(CS.NucleusDrive.Logic.LLogicCore)
local fld = kind and kind.BaseType and kind.BaseType:GetField('s_instance', 56)
local core = fld and fld:GetValue(nil)
local desks = safe(core, 'instances')
desks = safe(desks, 'Context') or desks
local count = tonumber(safe(desks, 'Count') or safe(desks, 'Length'))
if not count or count < 0 or count > 16 then return nil end
local result = nil
for i = 0, count - 1 do
local desk = safe(desks, i)
local cur = safe(desk, 'DeskBattleLogic') or safe(desk, 'mainBattleLogic')
if cur then
if result then return nil end
result = cur
end
end
return result
end)
if ok and world then M.logicCache = world end
return M.logicCache
end
local function updateCdDropTelemetry(cd1, cd2, cd13, now)
local cur = { [1] = cd1, [2] = cd2, [13] = cd13 }
if M.prevCdAt > 0 then
local dtMs = (now - M.prevCdAt) * 1000.0
if dtMs >= 1.0 and dtMs <= 500.0 then
local maxDrop = 0
for _, idx in ipairs({ 1, 2, 13 }) do
local p = M.prevCdMs[idx]
local c = cur[idx]
if p ~= nil and p > 0 and c ~= nil and c >= 0 then
local drop = p - (c + dtMs)
if drop > maxDrop then maxDrop = drop end
end
end
if maxDrop >= CD_DROP_HIT_MS then
M.passiveAAHitAt = now
end
if (M.prevCdMs[2] == nil or M.prevCdMs[2] <= 0) and (cd2 ~= nil and cd2 > 0) then
M.s2CdStartAt = now
end
end
end
for _, idx in ipairs({ 1, 2, 13 }) do
if cur[idx] ~= nil and cur[idx] >= 0 and cur[idx] <= 600000 then
M.prevCdMs[idx] = cur[idx]
end
end
M.prevCdAt = now
end
local function _z6e(hostLinker, viewSlots, now)
local cd1, cd2, cd13 = nil, nil, nil
local hasLogic = false
M.chargeCtxIsCharging = false
M.chargeCtxSlot = -1
M.chargeCtxTimeMs = 0
local world = _z3e(now)
local gmgr = world and safe(world, 'gameActorMgr')
local hostId = tonumber(safe(hostLinker, 'ObjID')) or 0
if gmgr and hostId > 0 then
hasLogic = true
local okA, hHandle = pcall(function() return gmgr:GetActor(hostId) end)
local lActor = okA and unwrapHandle(hHandle) or nil
local lSkill = lActor and safe(lActor, 'SkillControl') or nil
if lSkill then
local lArr = safe(lSkill, 'SkillSlotArray')
if lArr then
for _, idx in ipairs({ 1, 2, 13 }) do
local okS, ls = pcall(function() return lArr[idx] end)
if okS and ls ~= nil then
local lReady = safe(ls, 'IsCDReady')
if lReady ~= nil then M.logicSlotReady[idx] = (lReady == true) end
local ms = readCrypticInt(safe(ls, 'CurSkillCD'))
if ms ~= nil and ms >= 0 and ms <= 600000 then
if idx == 1 then cd1 = ms
elseif idx == 2 then cd2 = ms
elseif idx == 13 then cd13 = ms end
end
end
end
end
local lr = ensureLSkillRef(lSkill)
if lr and lr.ctxFld then
local okC, cObj = pcall(function() return lr.ctxFld:GetValue(lSkill) end)
if okC and cObj ~= nil then
if lr.isChgFld then
local okI, isC = pcall(function() return lr.isChgFld:GetValue(cObj) end)
if okI then M.chargeCtxIsCharging = (isC == true) end
end
if M.chargeCtxIsCharging then
if lr.slotFld then
local okSl, slV = pcall(function() return lr.slotFld:GetValue(cObj) end)
if okSl then M.chargeCtxSlot = slotEnumToInt(slV) end
end
if lr.timeFld then
local okT, tV = pcall(function() return lr.timeFld:GetValue(cObj) end)
if okT then M.chargeCtxTimeMs = tonumber(tV) or 0 end
end
end
end
end
local cur = safe(lSkill, 'CurUseSkill')
if cur ~= nil then
local ctx = safe(cur, 'skillContext')
local slotInt = slotEnumToInt(ctx and safe(ctx, 'SlotType'))
local finVal = safe(cur, 'isFinish')
if finVal == nil then finVal = safeCall(function() return cur:get_isFinish() end) end
local curAct = safe(cur, 'CurAction')
local actDead = (curAct ~= nil and safe(curAct, 'HasValue') == false)
local fin = (finVal == true) or actDead
if cur ~= M.lastCurSkillObj or slotInt ~= M.curUseSlot then
if M.curUseSlot >= 0 and not M.curUseFinished then
M.lastFinSlot = M.curUseSlot
M.lastFinAt = now
if M.curUseSlot == 0 then M.aaFinishAt = now end
end
M.curUseStartAt = now
if slotInt == 0 then M.aaStartAt = now end
end
if fin and (not M.curUseFinished or cur ~= M.lastCurSkillObj) then
M.lastFinSlot = slotInt
M.lastFinAt = now
if slotInt == 0 then M.aaFinishAt = now end
end
M.lastCurSkillObj = cur
M.curUseSlot = slotInt
M.curUseFinished = fin
else
if M.curUseSlot >= 0 and not M.curUseFinished then
M.lastFinSlot = M.curUseSlot
M.lastFinAt = now
if M.curUseSlot == 0 then M.aaFinishAt = now end
end
M.lastCurSkillObj = nil
M.curUseSlot = -1
M.curUseFinished = false
end
end
if M.seenBulletCount > 64 then
M.seenBullets = {}
M.seenBulletCount = 0
end
local bList = safe(gmgr, 'BulletActors')
if bList then
local cnt = tonumber(safe(bList, 'Count')) or 0
local firstIdx = math.max(0, cnt - 32)
for i = cnt - 1, firstIdx, -1 do
local bActor = unwrapHandle(bList[i])
if bActor then
local bId = tonumber(safe(bActor, 'ObjID')) or 0
if bId > 0 and not M.seenBullets[bId] then
M.seenBullets[bId] = true
M.seenBulletCount = M.seenBulletCount + 1
local bWrap = safe(bActor, 'ActorControl')
if bWrap then
local rawOwner = safe(bWrap, 'm_bulletOwner')
if rawOwner == nil then
local br = ensureBulletRef(bWrap)
if br and br.ownerFld then
local okO, vO = pcall(function() return br.ownerFld:GetValue(bWrap) end)
if okO then rawOwner = vO end
end
end
local owner = unwrapHandle(rawOwner)
local ownerId = owner and tonumber(safe(owner, 'ObjID')) or 0
if ownerId == hostId then
local bSkill = safe(bWrap, 'm_bulletSkill') or safeCall(function() return bWrap:GetBulletSkill() end)
if bSkill == nil then
local br = ensureBulletRef(bWrap)
if br then
if br.skillFld then
local okK, vK = pcall(function() return br.skillFld:GetValue(bWrap) end)
if okK then bSkill = vK end
end
if bSkill == nil and br.getSkillMeth then
local okM, vM = pcall(invoke0, br.getSkillMeth, bWrap)
if okM then bSkill = vM end
end
end
end
local bCtx = bSkill and safe(bSkill, 'skillContext') or nil
local bSlot = slotEnumToInt(bCtx and safe(bCtx, 'SlotType'))
if bSlot == 0 then
M.aaBulletSpawnAt = now
elseif bSlot == 2 then
M.s2BulletSpawnAt = now
M.s2BulletCountSinceCast = M.s2BulletCountSinceCast + 1
elseif bSlot == 13 or bSlot == 3 then
M.s3BulletSpawnAt = now
end
end
end
end
end
end
end
end
if viewSlots then
if cd1 == nil and viewSlots[1] then cd1 = readCrypticInt(safe(viewSlots[1], 'CurSkillCD')) end
if cd2 == nil and viewSlots[2] then cd2 = readCrypticInt(safe(viewSlots[2], 'CurSkillCD')) end
if cd13 == nil and viewSlots[13] then cd13 = readCrypticInt(safe(viewSlots[13], 'CurSkillCD')) end
end
updateCdDropTelemetry(cd1, cd2, cd13, now)
return hasLogic
end
local function resolveBattleSystem()
local gs = safe(safe(safe(CS, 'Assets'), 'Scripts'), 'GameSystem')
local bsCls = gs and safe(gs, 'CBattleSystem') or nil
if bsCls and tryTypeof(bsCls) then
local inst = safe(bsCls, 'instance')
if inst ~= nil then return inst end
local getInst = safe(bsCls, 'GetInstance')
if getInst ~= nil then
inst = safeCall(getInst)
if inst ~= nil then return inst end
end
end
local bt = M.bsType
if not bt then
bt = (bsCls and tryTypeof(bsCls))
or safeCall(function() return CS.System.Type.GetType('Assets.Scripts.GameSystem.CBattleSystem, Assembly-CSharp') end)
M.bsType = bt
end
if not bt then return nil end
local ok, inst = pcall(function()
local p = findProp(bt, 'instance', true) or findProp(bt, 'Instance', true)
if p then
local v = p:GetValue(nil, nil)
if v ~= nil then return v end
end
local m = findMethod(bt, 'GetInstance', 0, true) or findMethod(bt, 'get_instance', 0, true)
if m then
local v = m:Invoke(nil, nil)
if v ~= nil then return v end
end
local f = findField(bt, 's_instance', true)
if f then return f:GetValue(nil) end
return nil
end)
return (ok and inst) or nil
end
local function _z70(bs)
if not bs then return nil end
local ff = safe(bs, 'FightForm')
if not ff then
local ok, v = pcall(function()
local bt = bs:GetType()
local m = findMethod(bt, 'get_FightForm', 0, false)
if m then return m:Invoke(bs, nil) end
local f = findField(bt, '_battleForm', false)
if f then return f:GetValue(bs) end
return nil
end)
if ok then ff = v end
end
if not ff then M.fightForm = nil; return nil end
if M.fightForm ~= ff then
M.fightForm = ff
M.ffJoyFld = nil
M.joyScript = nil
M.joyRef = nil
end
local btnMgr = safe(ff, 'm_skillButtonManager')
if not btnMgr then
local ok, v = pcall(function()
local ft = ff:GetType()
local m = findMethod(ft, 'get_m_skillButtonManager', 0, false)
if m then return m:Invoke(ff, nil) end
local f = findField(ft, '<m_skillButtonManager>k__BackingField', false)
if f then return f:GetValue(ff) end
return nil
end)
if ok then btnMgr = v end
end
return btnMgr
end
local function _z1c(hl, am)
local hp = hl and safe(hl, 'hostPlayer') or nil
if hp then
local host = unwrapHandle(safe(hp, 'CaptainLinker'))
if host and safe(host, 'TheActorMeta') ~= nil then return host end
host = unwrapHandle(safe(hp, 'Captain'))
if host and safe(host, 'TheActorMeta') ~= nil then return host end
end
local hList = am and safe(am, 'HeroActors') or nil
if hList then
local cnt = tonumber(safe(hList, 'Count')) or 0
for i = 0, math.min(cnt, 20) - 1 do
local a = unwrapHandle(hList[i])
if a then
local okH, isHost = pcall(function() return a:IsHostPlayer() end)
if okH and isHost == true then return a end
end
end
end
return nil
end
local function getBattleContext()
local ky = safe(CS, 'Kyrios')
local fw = ky and safe(ky, 'KyriosFramework')
if not fw then return nil, 'no_fw' end
local hl = safe(fw, 'hostLogic')
local am = safe(fw, 'actorManager')
if not am then return nil, 'no_am' end
local host = _z1c(hl, am)
if not host then return nil, 'no_host' end
local meta = safe(host, 'TheActorMeta')
local cfgId = meta and tonumber(safe(meta, 'ConfigId')) or 0
M.heroId = cfgId
if not EDRAS_HERO_IDS[cfgId] then
return nil, 'not_edras'
end
local ctrl = safe(host, 'ActorControl')
if ctrl and safe(ctrl, 'IsDeadState') == true then return nil, 'dead' end
local val = safe(host, 'ValueComponent')
local hpVal = val and tonumber(safe(val, 'actorHp')) or 1
if hpVal <= 0 then return nil, 'dead' end
local bs = resolveBattleSystem()
if not bs then return nil, 'no_bs' end
if safe(bs, 'm_isInBattle') == false then return nil, 'not_in_battle' end
local btnMgr = _z70(bs)
if not btnMgr then return nil, 'no_btnMgr' end
local skillCtrl = safe(host, 'SkillControl')
if not skillCtrl then return nil, 'no_skillCtrl' end
return fw, hl, host, btnMgr, skillCtrl, am
end
local function isFingerPressingBasicAttack(btnMgr)
local slotType = safe(btnMgr, 'm_currentSkillSlotType')
if slotType == nil and M.ref and M.ref.curSlotFld then
local ok, v = pcall(function() return M.ref.curSlotFld:GetValue(btnMgr) end)
if ok then slotType = v end
end
return slotType ~= nil and slotEnumToInt(slotType) == 0
end
local function readPosXZ(actor)
local p = safe(actor, 'position')
if p ~= nil then
local x, z = tonumber(safe(p, 'x')), tonumber(safe(p, 'z'))
if x and z and x == x and z == z then return x, z end
end
local loc = safe(actor, 'location')
if loc ~= nil then
local x, z = tonumber(safe(loc, 'x')), tonumber(safe(loc, 'z'))
if x and z then return x * 0.001, z * 0.001 end
end
return nil, nil
end
local function findBestTarget(am, hl, myX, myZ)
local bestActor, bestX, bestZ, bestD2, bestId = nil, 0, 0, HERO_RANGE_SQ, 0
local enemyCamp = hl and safe(hl, 'enemyCamp') or nil
local okH, hList = pcall(function()
if enemyCamp ~= nil and am.GetCampHeroActors then
return am:GetCampHeroActors(enemyCamp)
end
return am.HeroActors
end)
if okH and hList then
local cnt = tonumber(safe(hList, 'Count')) or 0
for i = 0, math.min(cnt, 20) - 1 do
local a = unwrapHandle(hList[i])
if a and safe(a, 'IsHostCamp') ~= true and safe(a, 'bVisible') ~= false then
local ac = safe(a, 'ActorControl')
local vc = safe(a, 'ValueComponent')
local ahp = vc and tonumber(safe(vc, 'actorHp')) or 0
if (not ac or safe(ac, 'IsDeadState') ~= true) and ahp > 0 then
local tx, tz = readPosXZ(a)
if tx then
local dx, dz = tx - myX, tz - myZ
local d2 = dx * dx + dz * dz
if d2 < bestD2 and d2 > 0.0001 then
bestD2 = d2
bestActor = a
bestX, bestZ = tx, tz
bestId = tonumber(safe(a, 'ObjID')) or 0
end
end
end
end
end
end
if bestActor then
return bestActor, bestX, bestZ, bestD2, bestId, true
end
bestD2 = MOB_RANGE_SQ
local mobList = safe(am, 'MonsterActors')
if mobList then
local cnt = tonumber(safe(mobList, 'Count')) or 0
for i = 0, math.min(cnt, 32) - 1 do
local a = unwrapHandle(mobList[i])
if a and safe(a, 'IsHostCamp') ~= true and safe(a, 'bVisible') ~= false then
local ac = safe(a, 'ActorControl')
local vc = safe(a, 'ValueComponent')
local ahp = vc and tonumber(safe(vc, 'actorHp')) or 0
if (not ac or safe(ac, 'IsDeadState') ~= true) and ahp > 0 then
local tx, tz = readPosXZ(a)
if tx then
local dx, dz = tx - myX, tz - myZ
local d2 = dx * dx + dz * dz
if d2 < bestD2 and d2 > 0.0001 then
bestD2 = d2
bestActor = a
bestX, bestZ = tx, tz
bestId = tonumber(safe(a, 'ObjID')) or 0
end
end
end
end
end
end
if bestActor then
return bestActor, bestX, bestZ, bestD2, bestId, false
end
return nil
end
local function getSkillSlot(skillCtrl, arrIdx)
local arr = safe(skillCtrl, 'SkillSlotArray')
if arr then
local ok, s = pcall(function() return arr[arrIdx] end)
if ok and s ~= nil then return s end
end
if M.slotEnum and M.slotEnum[arrIdx] then
local ok, s = pcall(function() return skillCtrl:GetSkillSlot(M.slotEnum[arrIdx]) end)
if ok and s ~= nil then return s end
end
return nil
end
local function _z76(skillCtrl)
local transformSlot = getSkillSlot(skillCtrl, 3)
if not transformSlot then return false, 0 end
local realObj = safe(transformSlot, 'RealSkillObj')
if not realObj then return false, 0 end
local sid = tonumber(safe(realObj, 'SkillID')) or 0
return (sid == EDRAS_GOD_FORM_SKILL_ID), sid
end
local function _z74(slot, enumId, now)
if not slot then return false end
if (now - (M.lastCastAt[enumId] or 0)) < 0.060 then return false end
if M.failedCastAt[enumId] > 0 and (now - M.failedCastAt[enumId]) < FAILED_CAST_BACKOFF then
return false
end
local okL, lvl = pcall(function() return slot:GetSkillLevel() end)
if okL and tonumber(lvl) and tonumber(lvl) <= 0 then return false end
if M.logicSlotReady[enumId] == false then return false end
local cdReady = safe(slot, 'IsCDReady')
if cdReady == false then return false end
local okEn, en = pcall(function() return slot:IsEnableSkillSlot() end)
if okEn and en == false then return false end
return true
end
local function isChargeSlot(slot)
if not slot then return false end
local okC, chg = pcall(function() return slot:IsChargeSkill() end)
return okC and chg == true
end
local function setBtnCharging(btnMgr, val)
local ok = pcall(function() btnMgr.IsCharging = val end)
if ok then return true end
if M.ref and M.ref.setCharging then
return pcall(invoke1, M.ref.setCharging, btnMgr, val)
end
return false
end
local function setSlotCharging(slot, val)
if not slot then return false end
local ok = pcall(function() slot:ChargingSkill(val) end)
if ok then return true end
if M.ref and M.ref.chargingSkill then
return pcall(invoke1, M.ref.chargingSkill, slot, val)
end
return false
end
local function stopCharging(btnMgr, slot)
setSlotCharging(slot, false)
setBtnCharging(btnMgr, false)
if btnMgr and M.slotEnum and M.slotEnum[17] then
local ok = pcall(function() btnMgr.m_chargingSkillSlot = M.slotEnum[17] end)
if not ok and M.ref and M.ref.chargingSlotFld then
pcall(function() M.ref.chargingSlotFld:SetValue(btnMgr, M.slotEnum[17]) end)
end
end
end
local function sendCommonAttack(btnMgr, startVal, targetId)
local tid = targetId or 0
local ok = pcall(function()
btnMgr:SendUseCommonAttack(startVal, tid)
end)
if ok then return true end
local R = M.ref
if R and R.sendAttack then
return pcall(function()
local sbyteVal = CS.System.Convert.ToSByte(startVal)
local uintVal = CS.System.Convert.ToUInt32(tid)
invoke2(R.sendAttack, btnMgr, sbyteVal, uintVal)
end)
end
return false
end
local function withAimedIndicator(slot, myX, myZ, tx, tz, fn)
local ind = safe(slot, 'skillIndicator')
local savedDir = ind and safe(ind, 'useSkillDirection') or nil
if ind and tx and tz then
local dx, dz = tx - myX, tz - myZ
local dist = math.sqrt(dx * dx + dz * dz)
if dist > 0.25 then
pcall(function()
ind.useSkillDirection = CS.UnityEngine.Vector3(dx / dist, 0, dz / dist)
end)
end
end
local ok = pcall(fn)
if ind and savedDir ~= nil then
pcall(function() ind.useSkillDirection = savedDir end)
end
return ok
end
local function _z7b(btnMgr, slot, enumId, myX, myZ, tx, tz, targetId, now)
local R = M.ref
if not R or not R.sendUseSkill or not slot then return false end
local ok = withAimedIndicator(slot, myX, myZ, tx, tz, function()
invoke0(R.sendUseSkill, slot)
end)
stopCharging(btnMgr, slot)
M.lastSlot = enumId
M.lastSkillEndAt = now
M.confirmWait = true
M.sidestepDoneForSkill = false
if enumId == 13 then
M.pendingS3FollowS1 = true
M.s3EndAt = now
else
M.pendingS3FollowS1 = false
M.s3EndAt = 0
M.lastNonS3 = enumId
if targetId and targetId > 0 then
sendCommonAttack(btnMgr, 1, targetId)
M.lastAttackPulseAt = now
end
end
return ok
end
local function _z7a(btnMgr, slot, enumId, sawS2Bullet, now)
local R = M.ref
if not R or not R.cancelCharge or not M.slotEnum or not M.slotEnum[enumId] then return false end
setBtnCharging(btnMgr, true)
local ok = pcall(invoke1, R.cancelCharge, btnMgr, M.slotEnum[enumId])
stopCharging(btnMgr, slot)
if enumId == 2 and sawS2Bullet then
local nxt = M.s2HoldSec - S2_HOLD_STEP_DOWN
M.s2HoldSec = (nxt > S2_HOLD_MIN_SEC) and nxt or S2_HOLD_MIN_SEC
end
M.lastSlot = enumId
if enumId ~= 13 then M.lastNonS3 = enumId end
M.lastSkillEndAt = now
M.confirmWait = true
M.sidestepDoneForSkill = false
M.pendingS3FollowS1 = false
M.s3EndAt = 0
M.pendingPostS2AA = true
M.s2CancelAt = now
return ok
end
local function beginSlotCast(btnMgr, gi, slot, enumId, myX, myZ, tx, tz, targetId, manualMove, now)
local R = M.ref
if not R or not M.slotEnum or not slot then return false end
if enumId ~= 1 and enumId ~= 2 and enumId ~= 13 then return false end
local slotEnum = M.slotEnum[enumId]
if not slotEnum then return false end
_z79(gi, manualMove)
if enumId == 2 then
M.s2BulletCountSinceCast = 0
end
local wantCancel = (enumId == 2) or (manualMove == true and (enumId == 1 or enumId == 13))
if isChargeSlot(slot) and R.startCharge then
if wantCancel then
sendCommonAttack(btnMgr, 0, 0)
end
local ok = withAimedIndicator(slot, myX, myZ, tx, tz, function()
R.args2Start:SetValue(slotEnum, 1)
R.startCharge:Invoke(btnMgr, R.defaultFlags, nil, R.args2Start, nil)
end)
if ok then
M.lastCastAt[enumId] = now
M.failedCastAt[enumId] = 0
M.pending = {
enumId = enumId,
mode = wantCancel and 'charge_cancel' or 'release',
startAt = now,
chargeStartAt = 0,
restartedCharge = false,
}
return true
end
M.failedCastAt[enumId] = now
return false
end
if R.sendUseSkill then
local ok = withAimedIndicator(slot, myX, myZ, tx, tz, function()
invoke0(R.sendUseSkill, slot)
end)
if ok then
M.lastCastAt[enumId] = now
M.failedCastAt[enumId] = 0
M.lastSlot = enumId
M.lastSkillEndAt = now
M.confirmWait = true
M.sidestepDoneForSkill = false
if enumId == 13 then
M.pendingS3FollowS1 = true
M.s3EndAt = now
else
M.pendingS3FollowS1 = false
M.s3EndAt = 0
M.lastNonS3 = enumId
if targetId and targetId > 0 then
sendCommonAttack(btnMgr, 1, targetId)
M.lastAttackPulseAt = now
end
end
return true
end
end
M.failedCastAt[enumId] = now
return false
end
local function isAAWeaveReady(pickEnum, hasLogic, d2, now)
if M.lastSkillEndAt <= 0 then return true end
local refTime = M.lastSkillEndAt
if M.lastFinSlot == M.lastSlot and M.lastFinAt >= M.lastSkillEndAt then
refTime = M.lastFinAt
end
local usedS2CdRef = false
if M.lastSlot == 2 and M.s2CdStartAt >= M.lastSkillEndAt then
refTime = M.s2CdStartAt
usedS2CdRef = true
end
if usedS2CdRef then
if M.aaStartAt >= refTime and M.passiveAAHitAt > M.aaStartAt then
return true
end
if M.passiveAAHitAt >= (refTime + 0.040) then
return true
end
else
if M.passiveAAHitAt > refTime then
return true
end
end
if M.aaBulletSpawnAt > refTime then
return true
end
local aaMinHoldSec = AA_HOLD_OTHER_SEC
if pickEnum == 2 then
local floorSec = (d2 < MELEE_RANGE_SQ) and AA_HOLD_S2_MELEE_MIN or AA_HOLD_S2_MIN_SEC
local diff = AA_HOLD_S2_BASE_SEC - M.s2HoldSec
aaMinHoldSec = (diff > floorSec) and diff or floorSec
end
if not hasLogic then
local waitNoLogic = (pickEnum == 2) and 0.240 or 0.210
return (now - refTime) >= waitNoLogic
end
if M.aaStartAt >= refTime and M.aaFinishAt > M.aaStartAt then
return true
end
if M.curUseSlot == 0 and M.aaStartAt >= refTime and (now - M.aaStartAt) >= aaMinHoldSec then
return true
end
if (now - refTime) >= AA_WAIT_FAILSAFE_SEC then
return true
end
return false
end
local function _z6f(gi)
_z79(gi, false)
M.pending = nil
M.lastSlot = 0
M.lastSkillEndAt = 0
M.lastNonS3 = 0
M.s3EndAt = 0
M.confirmWait = false
M.pendingS3FollowS1 = false
M.pendingPostS2AA = false
M.s2CancelAt = 0
M.s2CdStartAt = 0
M.aaKickCount = 0
M.aaKickAt = 0
M.sidestepDoneForSkill = false
M.sidestepPulse = 0
end
function M.reset()
_z6f(_z48())
M.s2HoldSec = 0.168
M.wasAttacking = false
M.lastHumanTapAt = 0
M.attackLatchUntil = 0
M.curUseSlot = -1
M.curUseStartAt = 0
M.curUseFinished = false
M.lastCurSkillObj = nil
M.lastFinSlot = -1
M.lastFinAt = 0
M.logicSlotReady[1], M.logicSlotReady[2], M.logicSlotReady[13] = nil, nil, nil
M.prevCdMs[1], M.prevCdMs[2], M.prevCdMs[13] = -1, -1, -1
M.prevCdAt = 0
M.passiveAAHitAt = 0
M.chargeCtxIsCharging = false
M.chargeCtxSlot = -1
M.chargeCtxTimeMs = 0
M.aaStartAt = 0
M.aaFinishAt = 0
M.aaBulletSpawnAt = 0
M.s2BulletSpawnAt = 0
M.s3BulletSpawnAt = 0
M.s2BulletCountSinceCast = 0
M.seenBullets = {}
M.seenBulletCount = 0
M.lastCastAt[1], M.lastCastAt[2], M.lastCastAt[13] = 0, 0, 0
M.failedCastAt[1], M.failedCastAt[2], M.failedCastAt[13] = 0, 0, 0
M.fightForm = nil
M.ffJoyFld = nil
M.joyScript = nil
M.joyRef = nil
M.sidestepStopAt = 0
M.status = 'Đang tắt'
end
local function pulseInner(now)
M.lastTickNow = now
if isActiveFn() ~= true then
if M.status ~= 'Đang tắt' then M.reset() end
return
end
if M.heroId ~= 0 and not EDRAS_HERO_IDS[M.heroId] then
if now < M.nextHeroScan and now >= M.nextHeroScan - 3.0 then return end
M.nextHeroScan = now + 0.60
else
if now < M.nextTick and now >= M.nextTick - 2.0 then return end
M.nextTick = now + 0.016
end
local fw, hl, host, btnMgr, skillCtrl, am = getBattleContext()
if not host then
local reason = hl
if M.heroId ~= 0 and not EDRAS_HERO_IDS[M.heroId] then
M.status = 'Chờ tướng Edras (đang cầm #' .. tostring(M.heroId) .. ')'
elseif reason == 'no_bs' or reason == 'no_btnMgr' then
M.status = 'Edras: chờ BattleUI (' .. tostring(reason) .. ')'
else
M.status = 'Sẵn sàng (vào trận Edras sẽ tự kích hoạt)'
end
return
end
local gi = _z48()
local inGodForm, formSid = _z76(skillCtrl)
if not inGodForm then
_z6f(gi)
M.wasAttacking = false
M.lastHumanTapAt = 0
M.attackLatchUntil = 0
M.status = 'Edras: chỉ chạy ở Dạng Thần (hiện #' .. tostring(formSid) .. ')'
return
end
local s1 = getSkillSlot(skillCtrl, 1)
local s2 = getSkillSlot(skillCtrl, 2)
local sEx3 = getSkillSlot(skillCtrl, 13)
local R = ensureReflection(btnMgr, s1 or s2 or sEx3)
if not R then
M.status = 'Edras: thiếu hook (' .. tostring(M.slotEnum ~= nil) .. ')'
return
end
local hasLogic = _z6e(host, { [1] = s1, [2] = s2, [13] = sEx3 }, now)
local fingerDown = isFingerPressingBasicAttack(btnMgr)
if fingerDown then
M.lastHumanTapAt = now
M.attackLatchUntil = now + TAP_BRIDGE_SEC
end
local inProtectedSkillLock = M.wasAttacking
and (M.lastHumanTapAt > 0)
and ((now - M.lastHumanTapAt) <= ACTIVE_COMBAT_MAX_SEC)
and (
M.pending ~= nil
or (M.curUseSlot == 13 and not M.curUseFinished)
or (M.s3EndAt > 0 and (now - M.s3EndAt) <= 0.85)
or (M.s2CancelAt > 0 and (now - M.s2CancelAt) <= 0.40)
)
local playerWantsCombo = fingerDown or (now <= M.attackLatchUntil) or inProtectedSkillLock
local myX, myZ = readPosXZ(host)
local target, tx, tz, d2, targetId, isHero = nil, nil, nil, 999, 0, false
if myX then
target, tx, tz, d2, targetId, isHero = findBestTarget(am, hl, myX, myZ)
end
local pend = M.pending
if pend then
local elapsed = now - pend.startAt
local readyToFinish = false
local sawS2Bullet = false
local pSlotNow = (pend.enumId == 1 and s1) or (pend.enumId == 2 and s2) or (pend.enumId == 13 and sEx3) or nil
if pend.mode == 'charge_cancel' then
local pe = pend.enumId
local logicChg = (M.chargeCtxIsCharging and M.chargeCtxSlot == pe)
local slotCharging = (safe(pSlotNow, 'IsCharging') == true)
if (logicChg or slotCharging) and pend.chargeStartAt == 0 then
pend.chargeStartAt = now
end
if pe == 2 then
sawS2Bullet = (M.s2BulletSpawnAt >= (pend.startAt - BULLET_SKEW_SEC))
if sawS2Bullet then
readyToFinish = true
elseif elapsed >= S2_MAX_TIMEOUT_SEC then
readyToFinish = true
elseif logicChg and M.chargeCtxTimeMs >= 168 then
readyToFinish = true
elseif slotCharging and pend.chargeStartAt > 0 then
if (now - pend.chargeStartAt) >= S2_CHARGE_CANCEL_SEC then
readyToFinish = true
end
else
if elapsed >= M.s2HoldSec then
readyToFinish = true
end
end
else
local sawS3B = (pe == 13 and M.s3BulletSpawnAt >= (pend.startAt - BULLET_SKEW_SEC))
if sawS3B or elapsed >= 0.145 then
readyToFinish = true
elseif logicChg and M.chargeCtxTimeMs >= 85 then
readyToFinish = true
elseif slotCharging and pend.chargeStartAt > 0 and (now - pend.chargeStartAt) >= 0.085 then
readyToFinish = true
end
end
if (not readyToFinish) and (not pend.restartedCharge) and elapsed >= 0.032 and R.startCharge and pSlotNow and M.slotEnum[pe] then
local btnChg = (safe(btnMgr, 'IsCharging') == true)
local chgSlot = slotEnumToInt(safe(btnMgr, 'm_chargingSkillSlot'))
if (not btnChg) or (chgSlot ~= pe) then
pend.restartedCharge = true
withAimedIndicator(pSlotNow, myX, myZ, tx, tz, function()
R.args2Start:SetValue(M.slotEnum[pe], 1)
R.startCharge:Invoke(btnMgr, R.defaultFlags, nil, R.args2Start, nil)
end)
end
end
else
if elapsed >= RELEASE_MIN_SEC then
readyToFinish = true
end
end
if readyToFinish then
M.pending = nil
local pSlot = pSlotNow
if pend.mode == 'charge_cancel' then
_z7a(btnMgr, pSlot, pend.enumId, sawS2Bullet, now)
if pend.enumId == 2 then
if sawS2Bullet and d2 <= AA_RANGE_SQ then
M.pendingPostS2AA = false
sendCommonAttack(btnMgr, 1, targetId)
M.lastAttackPulseAt = now
M.aaKickCount = 1
M.aaKickAt = now
end
M.status = 'Edras Thần: C2 hủy LWS2K6 (' .. tostring(math.floor(M.s2HoldSec * 1000)) .. 'ms)'
else
M.status = 'Edras Thần: Hủy C' .. (pend.enumId == 13 and '3' or '1') .. ' di chuyển → ĐT nội tại xa'
end
else
_z7b(btnMgr, pSlot, pend.enumId, myX, myZ, tx, tz, targetId, now)
M.status = (pend.enumId == 13)
and 'Edras Thần: C3 (reset C2) → chờ mở khóa nối C1'
or 'Edras Thần: C1 → ĐT nội tại'
end
end
return
end
if not playerWantsCombo then
if M.wasAttacking or M.sidestepActive then
M.wasAttacking = false
_z6f(gi)
sendCommonAttack(btnMgr, 0, 0)
end
M.status = 'Edras Thần: chờ bạn bấm Đánh thường'
return
end
M.wasAttacking = true
local manualMove = isPlayerMovingManually(gi)
if not target then
_z79(gi, manualMove)
M.status = 'Edras Thần: đang đánh thường (chờ mục tiêu)'
return
end
if M.pendingPostS2AA then
local postCap = (M.lastSlot == 2) and POST_S2_AA_CAP_SEC or 0.045
local s2WaveReady = (M.s2CdStartAt >= M.s2CancelAt)
or (M.s2BulletSpawnAt >= M.s2CancelAt)
or (M.lastFinSlot == M.lastSlot and M.lastFinAt >= M.s2CancelAt and M.curUseSlot ~= M.lastSlot)
or ((now - M.s2CancelAt) >= postCap)
if s2WaveReady then
M.pendingPostS2AA = false
if d2 <= AA_RANGE_SQ then
sendCommonAttack(btnMgr, 1, targetId)
M.lastAttackPulseAt = now
M.aaKickCount = 1
M.aaKickAt = now
end
end
end
if M.aaKickCount >= 1 then
if (M.aaStartAt >= M.s2CancelAt and M.aaStartAt > 0)
or (M.passiveAAHitAt >= M.s2CancelAt and M.passiveAAHitAt > 0)
or (M.aaBulletSpawnAt >= M.s2CancelAt and M.aaBulletSpawnAt > 0)
then
M.aaKickCount = 0
elseif M.aaKickCount < 3 then
if (now - M.aaKickAt) >= AA_KICK_INTERVAL_SEC then
if not fingerDown then sendCommonAttack(btnMgr, 0, 0) end
sendCommonAttack(btnMgr, 1, targetId)
M.aaKickCount = M.aaKickCount + 1
M.aaKickAt = now
M.lastAttackPulseAt = now
end
elseif (now - M.aaKickAt) >= 0.140 then
M.aaKickCount = 0
end
end
if M.confirmWait then
local lastObj = (M.lastSlot == 1 and s1) or (M.lastSlot == 2 and s2) or (M.lastSlot == 13 and sEx3) or nil
local confirmed = (M.curUseSlot == M.lastSlot and M.curUseStartAt >= (M.lastSkillEndAt - BULLET_SKEW_SEC))
or (M.lastFinSlot == M.lastSlot and M.lastFinAt >= (M.lastSkillEndAt - BULLET_SKEW_SEC))
or (M.logicSlotReady[M.lastSlot] == false)
or (lastObj ~= nil and safe(lastObj, 'IsCDReady') == false)
if confirmed then
M.confirmWait = false
elseif (now - M.lastSkillEndAt) >= CONFIRM_TIMEOUT_SEC then
M.confirmWait = false
if M.lastSlot > 0 then M.failedCastAt[M.lastSlot] = now end
if M.lastSlot == 2 then
local nxt = M.s2HoldSec + S2_HOLD_STEP_UP
M.s2HoldSec = (nxt < S2_HOLD_MAX_SEC) and nxt or S2_HOLD_MAX_SEC
end
else
return
end
end
local r1 = _z74(s1, 1, now)
local r2 = _z74(s2, 2, now)
local r3 = _z74(sEx3, 13, now)
if M.pendingS3FollowS1 then
local s3Age = now - M.s3EndAt
if s3Age > S3_FAST_S1_WINDOW_SEC then
M.pendingS3FollowS1 = false
elseif r1 and d2 <= ENGAGE_RANGE_SQ and (M.curUseSlot ~= 13 or M.curUseFinished or s3Age >= 0.120) then
M.pendingS3FollowS1 = false
if beginSlotCast(btnMgr, gi, s1, 1, myX, myZ, tx, tz, targetId, manualMove, now) then
M.status = 'Edras Thần: C3 → C1 tức thì (LWS2K6)!'
return
end
elseif (not r1) and (not r2) and s3Age < 0.85 then
M.status = 'Edras Thần: C3 Miễn khống → chuẩn bị nối C1...'
return
end
end
if M.sidestepActive then
local stillInSlot = (not M.curUseFinished) and (M.curUseSlot == M.sidestepSlot)
if manualMove or (not stillInSlot) or ((now - M.sidestepStartAt) >= SIDESTEP_MAX_SEC) then
_z79(gi, manualMove)
if d2 <= AA_RANGE_SQ then
sendCommonAttack(btnMgr, 1, targetId)
M.lastAttackPulseAt = now
end
else
sendSidestepMove(gi, M.sidestepDirX, M.sidestepDirZ, M.sidestepPulse, now)
M.sidestepPulse = M.sidestepPulse + 1
return
end
elseif (not manualMove) and (not M.sidestepDoneForSkill) and (M.lastSlot == 1 or M.lastSlot == 2) then
if (not M.curUseFinished) and (M.curUseSlot == M.lastSlot) and M.curUseStartAt >= (M.lastSkillEndAt - 0.12) then
local curElapsed = now - M.curUseStartAt
local shouldStep = false
if M.lastSlot == 1 then
shouldStep = (M.passiveAAHitAt >= M.curUseStartAt) or (curElapsed >= SIDESTEP_C1_TRIG_SEC)
elseif M.lastSlot == 2 then
shouldStep = (M.s2BulletCountSinceCast >= 2) or (curElapsed >= SIDESTEP_C2_TRIG_SEC)
end
if shouldStep then
if _z78(gi, M.lastSlot, myX, myZ, tx, tz, now) then
M.status = 'Edras Thần: Hủy động tác thừa...'
return
end
end
end
end
if not M.curUseFinished and (M.curUseSlot == 1 or M.curUseSlot == 2 or M.curUseSlot == 3 or M.curUseSlot == 13) then
local curAge = now - M.curUseStartAt
local stillBusy = false
local wasCanceledNow = (M.s2CancelAt >= (M.curUseStartAt - 0.05))
if M.curUseSlot == 1 then
stillBusy = (not wasCanceledNow) and (M.passiveAAHitAt < M.curUseStartAt) and (curAge >= 0 and curAge < 0.14)
elseif M.curUseSlot == 2 then
stillBusy = (not wasCanceledNow) and (curAge >= 0 and curAge < 0.16)
else
stillBusy = (not wasCanceledNow) and (curAge >= 0 and curAge < 0.72)
end
if stillBusy then
return
end
end
if d2 <= ENGAGE_RANGE_SQ then
if M.lastSlot == 13 and M.s3EndAt > 0 and (now - M.s3EndAt) <= S3_FAST_S1_WINDOW_SEC and r1 then
if beginSlotCast(btnMgr, gi, s1, 1, myX, myZ, tx, tz, targetId, manualMove, now) then
M.status = 'Edras Thần: C3 → C1 nối tức thì!'
return
end
end
local pick = nil
if r3 and M.lastSkillEndAt > 0 and ((not r2) or M.lastNonS3 == 2) then
pick = 13
elseif r1 and r2 then
pick = (M.lastNonS3 == 2) and 1 or 2
elseif r2 then
pick = 2
elseif r1 then
pick = 1
elseif r3 then
pick = 13
end
if pick then
if isAAWeaveReady(pick, hasLogic, d2, now) then
local pickSlot = (pick == 1 and s1) or (pick == 2 and s2) or (pick == 13 and sEx3) or nil
if pickSlot and beginSlotCast(btnMgr, gi, pickSlot, pick, myX, myZ, tx, tz, targetId, manualMove, now) then
if pick == 2 then
M.status = 'Edras Thần: C2 hủy LWS2K6 (' .. tostring(math.floor(M.s2HoldSec * 1000)) .. 'ms)...'
elseif pick == 13 then
M.status = 'Edras Thần: C3 (reset C2)...'
else
M.status = 'Edras Thần: Ra C1...'
end
return
end
end
end
end
if d2 <= AA_RANGE_SQ and (now - M.lastAttackPulseAt) >= 0.065 then
sendCommonAttack(btnMgr, 1, targetId)
M.lastAttackPulseAt = now
M.status = isHero and 'Edras Thần: ĐT nội tại (vô hạn LWS2K6)...' or 'Edras Thần: Combo Quái/Lính'
end
end
function M.pulse(now)
pcall(pulseInner, now)
end
return M
end
local function _z04()
local _sTag = 'lgsokqugvlklgqqn'
local C = {
_sT = _sTag,
tickets = {},
account = '',
lastSummary = 'Bấm "Làm mới" để tải lịch sử tố cáo của tài khoản.',
page = 1,
pageSize = 4,
}
local REASON_MAP = {
guaji = 'Rớt mạng / treo máy (AFK)',
hangup = 'Rớt mạng / treo máy (AFK)',
['1'] = 'Rớt mạng / treo máy (AFK)',
['7'] = 'Rớt mạng / treo máy (AFK)',
song = 'Cố ý để đối phương hạ gục',
['2'] = 'Cố ý để đối phương hạ gục',
xiaoji = 'Cố ý không tham gia giao tranh',
['3'] = 'Cố ý không tham gia giao tranh',
maren = 'Chửi bới, lăng mạ người chơi',
abuses = 'Chửi bới, lăng mạ người chơi',
['4'] = 'Chửi bới, lăng mạ người chơi',
['14'] = 'Chửi bới, lăng mạ người chơi',
yanyuan = 'Buff bẩn / dàn xếp kết quả trận',
['5'] = 'Buff bẩn / dàn xếp kết quả trận',
gua = 'Nghi vấn sử dụng công cụ gian lận',
['6'] = 'Nghi vấn sử dụng công cụ gian lận',
notselectaspreselect = 'Chiếm vị trí đã chọn trước',
['19'] = 'Chiếm vị trí đã chọn trước',
messequip = 'Cố ý mua trang bị phá trận',
systemmessequip = 'Cố ý mua trang bị phá trận',
['29'] = 'Cố ý mua trang bị phá trận',
['30'] = 'Cố ý mua trang bị phá trận',
ugcillegal = 'Nội dung vi phạm quy định',
['31'] = 'Nội dung vi phạm quy định',
}
local function trim(s)
if type(s) ~= 'string' then return '' end
return (s:gsub('^%s+', ''):gsub('%s+$', ''))
end
local function splitTab(line)
local out = {}
local pos = 1
local len = #line
while true do
local found = line:find('\t', pos, true)
if not found then
out[#out + 1] = line:sub(pos)
break
end
out[#out + 1] = line:sub(pos, found - 1)
pos = found + 1
if pos > len + 1 then break end
end
return out
end
local function formatReason(displayReason, rawCodes)
local src = trim(displayReason)
if src == '' then src = trim(rawCodes) end
if src == '' then return 'Chưa có lý do cụ thể trong bản ghi' end
local out, seen = {}, {}
for tok in src:gmatch('[^,;|/]+') do
local t = trim(tok)
if t ~= '' then
local tr = REASON_MAP[t:lower()] or t
if not seen[tr] then
seen[tr] = true
out[#out + 1] = tr
end
end
end
return (#out > 0) and table.concat(out, ' • ') or src
end
local function parseEpoch(val)
local n = tonumber(trim(val))
if not n or n <= 0 then return 0 end
if n > 1e12 then n = math.floor(n / 1000) end
return n
end
local function formatTime(ts)
if not ts or ts <= 0 then return 'Không rõ thời gian' end
local ok, s = pcall(os.date, '%H:%M • %d/%m/%Y', math.floor(ts))
return (ok and type(s) == 'string' and s ~= '') and s or tostring(ts)
end
local function buildStateText(statusText, creditDel, behaviorDel, fallbackBasis)
local segs = {}
local st = trim(statusText)
if st ~= '' and st ~= 'Unknown' then
segs[#segs + 1] = 'Trạng thái: ' .. st
elseif trim(fallbackBasis) ~= '' then
segs[#segs + 1] = 'Nguồn: ' .. trim(fallbackBasis)
end
local cr = tonumber(trim(creditDel))
if cr and cr ~= 0 then
segs[#segs + 1] = 'Trừ uy tín: ' .. tostring(cr)
end
local bh = tonumber(trim(behaviorDel))
if bh and bh ~= 0 then
segs[#segs + 1] = 'Trừ hành vi: ' .. tostring(bh)
end
return (#segs > 0) and table.concat(segs, ' | ') or 'Bản ghi tố cáo đã lưu'
end
local function readFileText(path)
local ok, txt = pcall(function()
if CS.System.IO.File.Exists(path) then
return CS.System.IO.File.ReadAllText(path)
end
return nil
end)
if ok and type(txt) == 'string' then return txt end
local f = io and io.open and io.open(path, 'r')
if f then
local content = f:read('*a')
f:close()
return content
end
return nil
end
local function writeFileText(path, content)
local ok = pcall(function()
CS.System.IO.File.WriteAllText(path, content or '')
end)
if ok then return true end
local f = io and io.open and io.open(path, 'w')
if f then
f:write(content or '')
f:close()
return true
end
return false
end
local function getBaseCheckToDir()
local vd = rawget(_G, _S[30])
if type(vd) == 'table' and type(vd.api) == 'table' and type(vd.api.root) == 'function' then
local ok, r = pcall(vd.api.root)
if ok and type(r) == 'string' and r ~= '' then return r end
end
local okP, pd = pcall(function() return CS.UnityEngine.Application.persistentDataPath end)
if okP and type(pd) == 'string' and pd ~= '' then
return pd .. _S[43]
end
return nil
end
local function listAccountDirs(baseDir)
local dirs = {}
if not baseDir then return dirs end
local ok, arr = pcall(function()
if CS.System.IO.Directory.Exists(baseDir) then
return CS.System.IO.Directory.GetDirectories(baseDir)
end
return nil
end)
if ok and arr then
local len = tonumber(arr.Length) or 0
for i = 0, len - 1 do
local d = tostring(arr[i] or '')
if d ~= '' then
local name = d:match('([^/\\]+)$') or d
dirs[#dirs + 1] = { path = d, account = name }
end
end
end
local vd = rawget(_G, _S[30])
if type(vd) == 'table' and type(vd.dir) == 'string' and vd.dir ~= '' then
local found = false
for _, item in ipairs(dirs) do
if item.path == vd.dir then found = true; break end
end
if not found then
dirs[#dirs + 1] = { path = vd.dir, account = tostring(vd.account or 'Tài khoản hiện tại') }
end
end
return dirs
end
local function parseDetailsMap(folderPath)
local map = {}
local txt = readFileText(folderPath .. '/server_details_R6S1.tsv')
if not txt or txt == '' then return map end
for rawLine in txt:gmatch('[^\r\n]+') do
local parts = splitTab(rawLine)
if #parts == 19 and trim(parts[1]) == 'S1' and trim(parts[2]) ~= '' then
map[trim(parts[2])] = parts
end
end
return map
end
local CT_PREF_PREFIX = string.char(118,105,116,100,117,99,107,46,67,104,101,99,107,84,111,46,82,49,53,46)
C.nextBgSync = 0
C.nextMailPoll = 0
C.wasBattle = false
function C.syncBg(now, force)
local ky = CS and CS.Kyrios and CS.Kyrios.KyriosFramework
local inBat = (ky ~= nil and ky.IsRunning == true)
local postBattle = (C.wasBattle == true and not inBat)
C.wasBattle = inBat
if inBat and not force then return end
local t = tonumber(now) or 0
if (not force) and (not postBattle) and t > 0 and t < C.nextBgSync and t >= (C.nextBgSync - 60.0) then return end
if t > 0 then C.nextBgSync = t + 15.0 end
local vd = rawget(_G, _S[30])
if type(vd) ~= 'table' then return end
pcall(function()
if type(vd.reportScheduler) == 'table' then vd.reportScheduler.retired = true; vd.reportScheduler.pulse = function() end end
if type(vd.acePermissions) == 'table' then vd.acePermissions.checkto = true end
local acc = ''
if type(vd.api) == 'table' and type(vd.api.account) == 'function' then
local okA, a = pcall(vd.api.account)
if okA and type(a) == 'string' then acc = a end
end
if acc == '' and type(vd.account) == 'string' then acc = vd.account end
if acc ~= '' then
local enKey = CT_PREF_PREFIX .. acc .. '.Enabled'
if E.PlayerPrefs.GetInt(enKey, 0) ~= 1 then E.PlayerPrefs.SetInt(enKey, 1) end
end
vd.enabled = true
if type(vd.refresh) == 'function' then pcall(vd.refresh) end
if not vd.enabled then vd.enabled = true end
if type(vd.installMail) == 'function' then pcall(vd.installMail) end
if type(vd.queryPulse) == 'function' then pcall(vd.queryPulse) end
if force or postBattle or t <= 0 or t >= C.nextMailPoll or t < (C.nextMailPoll - 30.0) then
if t > 0 then C.nextMailPoll = t + 20.0 end
if type(vd.scan) == 'function' then pcall(vd.scan, 'poll') end
end
if type(vd.serverDetails) == 'table' and type(vd.serverDetails.load) == 'function' then
pcall(vd.serverDetails.load)
end
end)
end
function C.refresh()
C.syncBg(0, true)
local tickets, seen = {}, {}
local curAcc = ''
local vd = rawget(_G, _S[30])
if type(vd) == 'table' then
pcall(function()
if type(vd.acePermissions) == 'table' then vd.acePermissions.checkto = true end
if type(vd.refresh) == 'function' then vd.refresh() end
if type(vd.serverDetails) == 'table' and type(vd.serverDetails.load) == 'function' then
vd.serverDetails.load()
end
if type(vd.account) == 'string' and vd.account ~= '' then curAcc = vd.account end
end)
end
local baseDir = getBaseCheckToDir()
local accDirs = listAccountDirs(baseDir)
for _, entry in ipairs(accDirs) do
local acc = entry.account or ''
local detailsMap = parseDetailsMap(entry.path)
local ledgerTxt = readFileText(entry.path .. '/received_reports.tsv')
if ledgerTxt and ledgerTxt ~= '' then
for rawLine in ledgerTxt:gmatch('[^\r\n]+') do
local f = splitTab(rawLine)
if #f == 11 then
local tag = trim(f[1])
local recId = trim(f[2])
local src = trim(f[11])
local isServerHist = (src == 'server_history')
local isMail = (src == 'mail' or src == 'poll' or src == 'cached' or src == 'live')
if tag == 'R15' and recId ~= '' and (isServerHist or isMail) then
local dk = acc .. '|' .. recId
if not seen[dk] then
local ev = parseEpoch(f[3])
local rc = parseEpoch(f[4])
if ev <= 0 then ev = rc end
if ev > 0 then
seen[dk] = true
local s1 = detailsMap[recId]
local s1Raw = (s1 and #s1 == 19) and s1[9] or ''
local s1Cre = (s1 and #s1 == 19) and s1[10] or ''
local s1Beh = (s1 and #s1 == 19) and s1[11] or ''
local s1St  = (s1 and #s1 == 19) and s1[12] or ''
local s1Rsn = (s1 and #s1 == 19) and s1[17] or ''
local reason, sub
if isServerHist then
reason = formatReason((trim(s1Rsn) ~= '' and s1Rsn or f[8]), s1Raw)
sub = (trim(f[10]) ~= '') and trim(f[10]) or 'Bản ghi tố cáo từ máy chủ'
else
local br = (trim(f[8]) ~= '') and formatReason(f[8], '') or ''
reason = (trim(f[10]) ~= '') and trim(f[10]) or ((br ~= '') and br or 'Thư cảnh báo tố cáo hệ thống')
sub = (br ~= '') and ('Thư hệ thống • ' .. br) or 'Thư cảnh báo tố cáo hệ thống'
end
local stVal = (trim(s1St) ~= '') and s1St or f[9]
tickets[#tickets + 1] = {
reason = reason,
subtitle = sub,
state = buildStateText(stVal, s1Cre, s1Beh, f[5]),
timeText = formatTime(ev),
account = acc,
sortTime = ev,
}
end
end
end
end
end
end
for recId, s1 in pairs(detailsMap) do
local dk = acc .. '|' .. recId
if not seen[dk] and #s1 == 19 then
local ev = parseEpoch(s1[8])
if ev <= 0 then ev = parseEpoch(s1[3]) end
if ev > 0 then
seen[dk] = true
local uid = trim(s1[5])
tickets[#tickets + 1] = {
reason = formatReason(s1[17], s1[9]),
subtitle = (uid ~= '') and ('Máy chủ • UID tố cáo: ' .. uid) or 'Bản ghi tố cáo từ máy chủ',
state = buildStateText(s1[12], s1[10], s1[11], 'Chi tiết máy chủ'),
timeText = formatTime(ev),
account = acc,
sortTime = ev,
}
end
end
end
end
table.sort(tickets, function(a, b) return (a.sortTime or 0) > (b.sortTime or 0) end)
C.tickets = tickets
C.account = curAcc
local maxPage = math.max(1, math.ceil(#tickets / C.pageSize))
if C.page > maxPage then C.page = maxPage end
if C.page < 1 then C.page = 1 end
if #tickets > 0 then
C.lastSummary = 'Đã tải ' .. tostring(#tickets) .. ' bản ghi tố cáo' .. ((curAcc ~= '') and (' • TK: ' .. curAcc) or '') .. ' • LWS2K6'
elseif #accDirs > 0 then
C.lastSummary = 'Sạch! Chưa ghi nhận vé tố cáo nào' .. ((curAcc ~= '') and (' • TK: ' .. curAcc) or '') .. ' • LWS2K6'
else
C.lastSummary = 'Chưa có nhật ký tố cáo (hãy vào sảnh/hòm thư game để đồng bộ) • LWS2K6'
end
return tickets
end
function C.clearAll()
local baseDir = getBaseCheckToDir()
local accDirs = listAccountDirs(baseDir)
local cleared = 0
for _, entry in ipairs(accDirs) do
if writeFileText(entry.path .. '/received_reports.tsv', '') then cleared = cleared + 1 end
writeFileText(entry.path .. '/server_details_R6S1.tsv', '')
end
local vd = rawget(_G, _S[30])
if type(vd) == 'table' then
pcall(function()
vd.records = {}
vd.seen = {}
vd.pending = 0
end)
end
C.tickets = {}
C.page = 1
C.lastSummary = (cleared > 0) and 'Đã xóa sạch lịch sử vé tố cáo đã lưu • LWS2K6' or 'Không có dữ liệu tố cáo để xóa • LWS2K6'
end
return C
end
local scoutRuntime
local function _z05()
if scoutRuntime then return scoutRuntime end
if not rawget(_G, 'U') then rawset(_G, 'U', E) end
local function _z65()
local function matchProfileNameManager(field, number, clean)
local registryKey = "__lwsMatchProfileNames"
local saved = rawget(_G, registryKey)
if type(saved) == "table" and saved.version == 14 then return saved end
local p = {version=14, records={}, count=0, serial=0, status="idle",
sent=0, enqueued=0, replies=0, applied=0, ranked=0, rankErrors=0,
empty=0, errors=0, timeouts=0, forwarded=0, retries=0,
ingress=0, moduleReplies=0, ingressPending=0, ingressConsumed=0,
localApplied=0, localRanked=0, revision=0, tailRetries=0,
rttSamples=0, retryTimeout=1.2}
local MAX_RECORDS, TIMEOUT = 32, 1.0
local SEND_GAPS = {0.03,0.18,0.40}
local MIN_RETRY_TIMEOUT=0.35
local active, hooks, sendingMessage, attached, dispatching
local lastSendFrame, lastSendTime
local staleWaiterItem, staleWaiterSince
local histQueue, lastHistSendTime = {}, nil
local forwardingMessages={}
local nilMessage,nanMessage={},{}
local function forwardingKey(message)
if message==nil then return nilMessage end
if type(message)=="number" and message~=message then return nanMessage end
return message
end
local function clock()
local time = field(rawget(_G, "U"), "Time")
local value = number(field(time, "realtimeSinceStartup"))
if value and value == value and value >= 0 and value < math.huge then return value end
end
local function frame()
local value=number(field(field(rawget(_G,"U"),"Time"),"frameCount"))
if value and value>=0 and value<math.huge and value==math.floor(value) then return value end
end
local function identity(uid, world)
world = number(world)
if uid == nil or not world or world ~= math.floor(world)
or world < -2147483648 or world > 2147483647 then return nil end
if type(uid) == "number" and math.type and math.type(uid) == "float"
and math.abs(uid) > 9007199254740991 then return nil end
local text = tostring(uid):gsub("%.0$", "")
if not text:match("^%d+$") or not text:find("[1-9]") then return nil end
return text..":"..string.format("%.0f", world), world
end
local function context(uid,world,mirror,battle)
local base=identity(uid,world)
battle=number(battle)
if not base or mirror == nil or not battle or battle ~= math.floor(battle)
or battle < 0 or battle > 4294967295 then return nil end
if type(mirror) == "number" and math.type and math.type(mirror) == "float"
and math.abs(mirror) > 9007199254740991 then return nil end
local text=tostring(mirror):gsub("%.0$", "")
if not text:match("^%d+$") then return nil end
return base..":"..text..":"..string.format("%.0f",battle),base
end
local function erase(key,expected)
if p.records[key] and (not expected or p.records[key]==expected) then
p.records[key]=nil; p.count=p.count-1
end
end
local function pendingCount()
local count=0
for _,record in pairs(p.records) do if record.waiting then count=count+1 end end
return count
end
local function expire(now)
if not now then return end
for key,record in pairs(p.records) do
if record.waiting and record.deadline and now >= record.deadline then
record.waiting=false; record.timedOut=true
p.timeouts=p.timeouts+1; p.status="timeout"
if not record.owner or record.collided then
erase(key, record)
end
end
end
if p.count < MAX_RECORDS then p.trackingFull = nil end
end
local function learnRtt(owner,record,receivedAt)
if active~=owner or owner.closed or record.owner~=owner or p.records[record.key]~=record
or record.collided or record.attempts~=1 or record.remaining~=1
or not receivedAt or not record.firstSent then return end
local sample=receivedAt-record.firstSent
if sample<=0 or sample~=sample or sample==math.huge then return end
if owner.rttSamples==0 then
owner.srtt=sample;owner.rttvar=sample/2
else
local delta=math.abs(owner.srtt-sample)
owner.rttvar=owner.rttvar*0.75+delta*0.25
owner.srtt=owner.srtt*0.875+sample*0.125
end
owner.rttSamples=owner.rttSamples+1
if owner.rttSamples>=2 then
owner.retryTimeout=math.min(TIMEOUT,math.max(MIN_RETRY_TIMEOUT,owner.srtt+4*owner.rttvar))
for _,candidate in pairs(p.records) do
if candidate.owner==owner and candidate.waiting and not candidate.completed
and not candidate.collided and candidate.attempts==1 and candidate.remaining==1 then
candidate.retryTimeout=owner.retryTimeout
candidate.deadline=candidate.firstSent+candidate.retryTimeout
candidate.retryAt=candidate.deadline
end
end
end
p.rttSamples=owner.rttSamples;p.srtt=owner.srtt;p.rttvar=owner.rttvar
p.retryTimeout=owner.retryTimeout
end
local function profileName(value)
if type(value)~="string" or #value>64 then return "" end
value=value:gsub("%z+$", "")
if utf8 and utf8.len and not utf8.len(value) then return "" end
return clean(value)
end
local STAT_MODES = {
{"FiveVsFiveInfo","stFiveVsFiveInfo"},
{"ThreeVsThreeInfo","stThreeVsThreeInfo"},
{"SoulDoubleDuel","stSoulDoubleDuel"},
{"NationalBattleInfo","stNationalBattleInfo"},
{"OneVsOneInfo","stOneVsOneInfo"},
{"LadderInfo","stLadderInfo"},
{"EntertainmentInfo","stEntertainmentInfo"},
{"HookInfo","stHookInfo"},
{"SoccerInfo","stSoccerInfo",true},
{"CloneInfo","stCloneInfo"},
{"MasterMatchInfo","stMasterMatchInfo"},
{"MiniRaceInfo","stMiniRaceInfo"},
{"OMInfo","stOMInfo"},
{"BianShenInfo","stBianShenInfo"},
{"MultipleSkillInfo","stMultipleSkillInfo"},
{"CloneNightmareInfo","stCloneNightmareInfo"},
}
local function profileStatistics(statistic,native)
if statistic==nil then return "","" end
local total,wins=0,0
for _,mode in ipairs(STAT_MODES) do
local bucket=field(statistic,mode[native and 2 or 1])
local totalField=mode[3] and (native and "dwCount" or "Count") or (native and "dwTotalNum" or "TotalNum")
local winField=mode[3] and (native and "dwWinCnt" or "WinCnt") or (native and "dwWinNum" or "WinNum")
local played=number(field(bucket,totalField))
local won=number(field(bucket,winField))
if not played or not won or played~=math.floor(played) or won~=math.floor(won)
or played<0 or played>4294967295 or won<0 or won>played then return "","" end
total=total+played;wins=wins+won
end
return string.format("%.0f",total),string.format("%.1f%%",total>0 and wins/total*100 or 0)
end
local function rankTitle(detail)
local grade=number(field(detail,"GradeOfRank"))
local class=number(field(detail,"CurClassOfRank"))
local score=number(field(field(detail,"RankInfo"),"Score"))
if not grade or grade ~= math.floor(grade) or grade < 0 or grade > 255 then return "" end
if grade == 0 then
local translate=rawget(_G,"T")
local ok,text=pcall(function() return translate("Symbol_Not_Own") end)
return ok and type(text)=="string" and clean(text) or ""
end
if not class or class ~= math.floor(class) or class < 0 or class > 4294967295
or not score or score ~= math.floor(score) or score < 0 or score > 4294967295 then return "" end
local kind=field(rawget(_G,"N"),"CLadderView")
local formatter=field(kind,"GetRankTitle")
local ok,text=pcall(function() return formatter(grade,class%256,score) end)
if not ok or type(text) ~= "string" or #text > 512 then return "" end
return clean(text)
end
local function extractMmr(detail)
local ri = field(detail, "RankInfo", "stRankInfo")
if ri == nil then return "" end
local mmr = number(field(ri, "MMR", "iMMR"))
if mmr and mmr == math.floor(mmr) and mmr > 0 and mmr < 100000 then
return string.format("%.0f", mmr)
end
return ""
end
local function observeHistoryReply(message)
if not active or active.closed or #histQueue == 0 then return false end
local body = field(message, "PkgData", "stPkgData") or message
local hrsp = field(body, "FightHistoryListRsp", "stFightHistoryListRsp")
if not hrsp then return false end
local rd = field(hrsp, "RecordDetail", "stRecordDetail") or hrsp
local failCode = number(field(rd, "Fail", "chFail")) or 0
if failCode ~= 0 then
local entry = table.remove(histQueue, 1)
if entry and active == entry.owner and not active.closed and entry.base then
active.history[entry.base] = { hidden = true, recentWr = "", streak = "Ẩn", form = "" }
p.revision = p.revision + 1
end
return true
end
local succ = field(rd, "Succ", "stSucc", "OfSucc") or rd
local uidVal = field(succ, "Uid", "ullUid")
local rspUid = uidVal ~= nil and tostring(uidVal):gsub("%.0$", "") or ""
local matchedBase, matchedUid
local removedIdx
if rspUid ~= "" and rspUid ~= "0" then
for idx, entry in ipairs(histQueue) do
if entry.uidText == rspUid then
matchedBase = entry.base
matchedUid = entry.uidText
removedIdx = idx
break
end
end
if not matchedBase then
for b, info in pairs(active.wanted) do
if tostring(info.uid):gsub("%.0$", "") == rspUid then
matchedBase = b
matchedUid = rspUid
break
end
end
end
end
if removedIdx then
table.remove(histQueue, removedIdx)
elseif not matchedBase then
local entry = table.remove(histQueue, 1)
if not entry then return false end
matchedBase = entry.base
matchedUid = entry.uidText
end
if not matchedBase then return false end
local rl = field(succ, "RecordList", "stRecordList") or succ
local recList = field(rl, "Record", "astRecord", "RecordList")
local matches = {}
local function processRec(rec)
if rec == nil then return end
local startTime = number(field(rec, "GameStartTime", "dwGameStartTime")) or 0
if startTime <= 0 then return end
local winCamp = number(field(rec, "WinCamp", "bWinCamp")) or 0
local pList = field(rec, "PlayerFightData", "astPlayerFightData")
local pCamp = 0
local function checkPd(pd)
if pd == nil then return false end
local u1 = field(pd, "PlayerUid", "ullPlayerUid", "Uid")
local u2 = field(pd, "RealAcntUid", "ullRealAcntUid")
local u3 = field(pd, "MirrorUid", "ullMirrorUid")
local function eqUid(v)
