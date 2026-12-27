-- Standalone Florentino S1/S3 + Flower Pickup addon (loaded via BqLog.SGameLog)
-- Keeps stock/working LuaGameFramework_lua.bytes untouched to avoid 86% hang.
local SGameLog = setmetatable({}, {
  __index = function(_, k)
    return function() end
  end
})

local FLO_HERO_ID = 521
local SEARCH_RANGE2 = 7.7 * 7.7
local S1_RANGE2 = 7.5 * 7.5
local S3_RANGE2 = 7.2 * 7.2
local FLOWER_RANGE2 = 8.5 * 8.5
local S1_SPEED = 19.2
local S1_DELAY = 0.033

local FLOWER_CFG_IDS = {
  [52110] = true, [52111] = true, [52112] = true, [52113] = true,
  [52120] = true, [52121] = true, [52190] = true, [52191] = true,
}

local M = {
  ref = nil,
  slotEnum = nil,
  bsType = nil,
  giType = nil,
  fightForm = nil,
  joyScript = nil,
  ffJoyFld = nil,
  joyRef = nil,
  camBasisAt = 0,
  camUx = 1, camUz = 0, camVx = 0, camVz = 1, camDet = 1,
  autoMoving = false,
  lastTickAt = 0,
  lastS1At = 0,
  lastS3At = 0,
  prevTargetId = 0,
  prevTx = nil,
  prevTz = nil,
  prevTt = 0,
  velX = 0,
  velZ = 0,
  knownFlowerIds = {},
  knownFlowerCount = 0,
  s1WatchUntil = 0,
  s1TargetX = nil,
  s1TargetZ = nil,
  seenPreCast = {},
}

local function safe(o, k)
  if o == nil then return nil end
  local ok, v = pcall(function() return o[k] end)
  return ok and v or nil
end

local function safeCall(fn)
  local ok, a, b = pcall(fn)
  if ok then return a, b end
  return nil
end

local function tryTypeof(x)
  if x == nil then return nil end
  local ok, t = pcall(typeof, x)
  return ok and t or nil
end

local function readCrypticInt(v)
  if v == nil then return nil end
  local n = tonumber(v)
  if n ~= nil and n == n then return n end
  local s = tonumber(tostring(v))
  if s ~= nil and s == s then return s end
  local nv = safe(v, 'nValue')
  if nv ~= nil then
    local nn = tonumber(nv)
    if nn ~= nil and nn == nn then return nn end
  end
  return nil
end

local function enumFlags(val)
  local bf = safe(safe(safe(CS, 'System'), 'Reflection'), 'BindingFlags')
  if bf then
    local ok, res = pcall(function() return CS.System.Enum.ToObject(typeof(bf), val) end)
    if ok and res ~= nil then return res end
  end
  return val
end

local function findMethod(t, name, paramCount, isStatic)
  if not t then return nil end
  local mask = isStatic and 56 or 52
  local ok, arr = pcall(function() return t:GetMethods(enumFlags(mask)) end)
  if not ok or not arr then ok, arr = pcall(function() return t:GetMethods() end) end
  if not ok or not arr then return nil end
  local len = tonumber(safe(arr, 'Length')) or 0
  for i = 0, len - 1 do
    local m = arr[i]
    if m and safe(m, 'Name') == name then
      if paramCount == nil then return m end
      local okP, ps = pcall(function() return m:GetParameters() end)
      if okP and ps and (tonumber(safe(ps, 'Length')) or -1) == paramCount then return m end
    end
  end
  return nil
end

local function findField(t, name, isStatic)
  if not t then return nil end
  local mask = isStatic and 56 or 52
  local ok, f = pcall(function() return t:GetField(name, enumFlags(mask)) end)
  if ok and f then return f end
  return nil
end

local function findProp(t, name, isStatic)
  if not t then return nil end
  local mask = isStatic and 56 or 52
  local ok, p = pcall(function() return t:GetProperty(name, enumFlags(mask)) end)
  if ok and p then return p end
  return nil
end

local function unwrapHandle(h)
  if h == nil then return nil end
  if safe(h, 'TheActorMeta') ~= nil or safe(h, 'ActorControl') ~= nil then return h end
  local p = safe(h, '_handleObj') or safe(h, 'handle') or safe(h, 'Handle')
  if p ~= nil then return p end
  return h
end

local function readPosXZ(actor)
  if not actor then return nil, nil, nil end
  local loc = safe(actor, 'location')
  if loc ~= nil then
    local x = tonumber(safe(loc, 'x'))
    local y = tonumber(safe(loc, 'y')) or 0
    local z = tonumber(safe(loc, 'z'))
    if x and z then
      if math.abs(x) > 300 or math.abs(z) > 300 then
        return x / 1000.0, z / 1000.0, y / 1000.0
      end
      return x, z, y
    end
  end
  local tr = safe(safe(actor, 'gameObject'), 'transform')
  if tr ~= nil then
    local okP, pos = pcall(function() return tr.position end)
    if okP and pos ~= nil then
      return tonumber(pos.x), tonumber(pos.z), tonumber(pos.y) or 0
    end
  end
  return nil, nil, nil
end

local function resolveBattleSys()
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
    if p then local v = p:GetValue(nil, nil); if v ~= nil then return v end end
    local m = findMethod(bt, 'GetInstance', 0, true) or findMethod(bt, 'get_instance', 0, true)
    if m then local v = m:Invoke(nil, nil); if v ~= nil then return v end end
    local f = findField(bt, 's_instance', true)
    if f then return f:GetValue(nil) end
    return nil
  end)
  return (ok and inst) or nil
end

local function resolveButtonMgr(bs)
  if not bs then M.fightForm = nil; return nil end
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
    M.joyScript = nil
    M.ffJoyFld = nil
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

local function resolveGameInput()
  local gl = safe(safe(safe(CS, 'Assets'), 'Scripts'), 'GameLogic')
  local giCls = gl and safe(gl, 'GameInput') or nil
  if giCls and tryTypeof(giCls) then
    local inst = safe(giCls, 'instance')
    if inst ~= nil then return inst end
    local getInst = safe(giCls, 'GetInstance')
    if getInst ~= nil then
      inst = safeCall(getInst)
      if inst ~= nil then return inst end
    end
  end
  local gt = M.giType
  if not gt then
    gt = (giCls and tryTypeof(giCls))
      or safeCall(function() return CS.System.Type.GetType('Assets.Scripts.GameLogic.GameInput, Assembly-CSharp') end)
    M.giType = gt
  end
  if not gt then return nil end
  local ok, inst = pcall(function()
    local p = findProp(gt, 'instance', true) or findProp(gt, 'Instance', true)
    if p then local v = p:GetValue(nil, nil); if v ~= nil then return v end end
    local m = findMethod(gt, 'GetInstance', 0, true) or findMethod(gt, 'get_instance', 0, true)
    if m then local v = m:Invoke(nil, nil); if v ~= nil then return v end end
    return nil
  end)
  return (ok and inst) or nil
end

local function resolveJoystick()
  if M.joyScript ~= nil then return M.joyScript end
  local ff = M.fightForm
  if not ff then return nil end
  local ok, joy = pcall(function() return ff:GetJoystick() end)
  if ok and joy ~= nil then M.joyScript = joy; return joy end
  if M.ffJoyFld == nil then
    local okF, f = pcall(function() return findField(ff:GetType(), '_joystick', false) end)
    M.ffJoyFld = (okF and f) or false
  end
  if M.ffJoyFld then
    local okV, jv = pcall(function() return M.ffJoyFld:GetValue(ff) end)
    if okV and jv ~= nil then M.joyScript = jv; return jv end
  end
  return nil
end

local function isPlayerMovingManually(gi)
  local joy = resolveJoystick()
  if joy ~= nil then
    if M.joyRef == nil then
      local okJ, jr = pcall(function()
        local jt = joy:GetType()
        if not jt then return false end
        return {
          ptrFld = findField(jt, 'm_curPointerId', false),
          axisFld = findField(jt, 'm_axis', false),
        }
      end)
      M.joyRef = (okJ and jr) or false
    end
    local jr = M.joyRef
    local okA, ax = pcall(function() return joy:GetAxis() end)
    if (not okA or ax == nil) and jr and jr.axisFld then
      okA, ax = pcall(function() return jr.axisFld:GetValue(joy) end)
    end
    if okA and ax ~= nil then
      local x = tonumber(safe(ax, 'x')) or 0
      local y = tonumber(safe(ax, 'y')) or 0
      if (x * x + y * y) > 0.0025 then return true end
    end
    if jr and jr.ptrFld then
      local okP, pv = pcall(function() return jr.ptrFld:GetValue(joy) end)
      if okP and pv ~= nil then
        if type(pv) == 'number' then return pv >= 0 end
        if safe(pv, 'HasValue') == true then
          local v = tonumber(safe(pv, 'Value'))
          if v ~= nil then return v >= 0 end
          return true
        end
      end
    end
    return false
  end
  if not gi then return false end
  local mv = safe(gi, 'MoveInput')
  if mv == nil then return false end
  local mx = tonumber(safe(mv, 'x')) or 0
  local mz = tonumber(safe(mv, 'z')) or 0
  return (mx * mx + mz * mz) > 100
end

local function sendMoveToward(gi, worldDirX, worldDirZ, now)
  if not gi then return false end
  if (now - M.camBasisAt) >= 0.5 or M.camBasisAt <= 0 then
    local okB = pcall(function()
      local v0 = CS.UnityEngine.Vector2(0, 0)
      local vx = CS.UnityEngine.Vector2(1, 0)
      local vy = CS.UnityEngine.Vector2(0, 1)
      local bx = gi:CalcDirectionByTouchPosition(v0, vx)
      local by = gi:CalcDirectionByTouchPosition(v0, vy)
      local ux, uz = tonumber(bx.x) or 0, tonumber(bx.z) or 0
      local wx, wz = tonumber(by.x) or 0, tonumber(by.z) or 0
      local det = ux * wz - uz * wx
      if math.abs(det) > 1e-3 then
        M.camUx, M.camUz, M.camVx, M.camVz, M.camDet = ux, uz, wx, wz, det
        M.camBasisAt = now
      end
    end)
    if not okB and M.camBasisAt <= 0 then return false end
  end
  local det = M.camDet
  if math.abs(det) <= 1e-3 then return false end
  local sx = (worldDirX * M.camVz - worldDirZ * M.camVx) / det
  local sy = (M.camUx * worldDirZ - M.camUz * worldDirX) / det
  local mag = math.sqrt(sx * sx + sy * sy)
  if mag < 1e-6 or mag ~= mag then return false end
  sx, sy = sx / mag, sy / mag
  return pcall(function()
    gi:SendMoveDirection(CS.UnityEngine.Vector2(0, 0), CS.UnityEngine.Vector2(sx, sy))
  end)
end

local function stopAutoMove(gi, manualMove)
  if not M.autoMoving then return end
  M.autoMoving = false
  if gi and not manualMove then
    pcall(function() gi:SendStopMove(nil, true) end)
  end
end

local function resolveWorld()
  local ok, w = pcall(function()
    local bl = CS.Assets.Scripts.GameLogic.BattleLogic
    if bl and bl.instance then return bl.instance:GetCurWorld() end
    return nil
  end)
  if ok and w then return w end
  local ok2, w2 = pcall(function() return CS.NucleusDrive.Logic.LLogicCore.instance:GetWorld() end)
  return (ok2 and w2) or nil
end

local function isFlowerActor(a)
  local meta = safe(a, 'TheActorMeta')
  local cid = tonumber(safe(meta, 'ConfigId')) or tonumber(safe(a, 'ConfigId')) or 0
  if cid > 0 and FLOWER_CFG_IDS[cid] then return true end
  local nm = safe(a, 'Name') or safe(safe(a, 'gameObject'), 'name')
  if type(nm) == 'string' then
    local lo = nm:lower()
    if (lo:find('521', 1, true) or lo:find('flo', 1, true)) and (lo:find('hoa', 1, true) or lo:find('flower', 1, true) or lo:find('rose', 1, true) or lo:find('petal', 1, true)) then
      return true
    end
  end
  return false
end

local function snapshotActorsNear(am, gmgr, cx, cz)
  local seen = {}
  local function mark(list)
    if not list then return end
    local cnt = tonumber(safe(list, 'Count')) or 0
    for i = 0, math.min(cnt, 64) - 1 do
      local a = unwrapHandle(list[i])
      if a then
        local aid = tonumber(safe(a, 'ObjID')) or 0
        if aid > 0 then
          local ax, az = readPosXZ(a)
          if ax and az then
            local dx, dz = ax - cx, az - cz
            if (dx * dx + dz * dz) <= 100.0 then seen[aid] = true end
          end
        end
      end
    end
  end
  if am then mark(safe(am, 'MonsterActors')); mark(safe(am, 'SpecialActors')) end
  if gmgr then mark(safe(gmgr, 'BulletActors')) end
  return seen
end

local function findNearestFlower(am, gmgr, host, myX, myZ, now)
  local bestX, bestZ, bestD2 = nil, nil, FLOWER_RANGE2
  if M.knownFlowerCount > 48 then M.knownFlowerIds = {}; M.knownFlowerCount = 0 end
  local watching = (now <= M.s1WatchUntil) and M.s1TargetX ~= nil
  local function scanList(list)
    if not list then return end
    local cnt = tonumber(safe(list, 'Count')) or 0
    for i = 0, math.min(cnt, 64) - 1 do
      local a = unwrapHandle(list[i])
      if a and a ~= host and safe(a, 'isRecycled') ~= true then
        local aid = tonumber(safe(a, 'ObjID')) or 0
        local matched = (aid > 0 and M.knownFlowerIds[aid]) or isFlowerActor(a)
        local ax, az = readPosXZ(a)
        if ax and az then
          if (not matched) and watching and aid > 0 and not M.seenPreCast[aid] then
            local dtx, dtz = ax - M.s1TargetX, az - M.s1TargetZ
            if (dtx * dtx + dtz * dtz) <= 25.0 then
              local ctrl = safe(a, 'ActorControl')
              local isDead = ctrl and (safe(ctrl, 'IsDeadState') == true or safe(ctrl, 'IsFakeDead') == true)
              if not isDead then
                matched = true
                M.knownFlowerIds[aid] = true
                M.knownFlowerCount = M.knownFlowerCount + 1
              end
            end
          end
          if matched then
            local dx, dz = ax - myX, az - myZ
            local d2 = dx * dx + dz * dz
            if d2 > 0.25 and d2 < bestD2 then
              bestD2 = d2; bestX = ax; bestZ = az
            end
          end
        end
      end
    end
  end
  if am then
    scanList(safe(am, 'MonsterActors'))
    scanList(safe(am, 'SpecialActors'))
  end
  if gmgr then
    scanList(safe(gmgr, 'BulletActors'))
  end
  return bestX, bestZ, bestD2
end

local function findHostActor(hl, am)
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

local function ensureSlotEnums()
  if M.slotEnum then return M.slotEnum end
  local t = nil
  local ok1, e = pcall(function() return CS.Assets.Scripts.GameLogic.SkillSlotType end)
  if ok1 and e then t = tryTypeof(e) end
  if not t then
    local ok2, e2 = pcall(function() return CS.NucleusDrive.Logic.SkillSlotType end)
    if ok2 and e2 then t = tryTypeof(e2) end
  end
  if not t then
    t = safeCall(function() return CS.System.Type.GetType('Assets.Scripts.GameLogic.SkillSlotType, Assembly-CSharp') end)
      or safeCall(function() return CS.System.Type.GetType('NucleusDrive.Logic.SkillSlotType, Assembly-CSharp') end)
  end
  if not t then return nil end
  local ok3, map = pcall(function()
    return {
      [0] = CS.System.Enum.ToObject(t, 0),
      [1] = CS.System.Enum.ToObject(t, 1),
      [2] = CS.System.Enum.ToObject(t, 2),
      [3] = CS.System.Enum.ToObject(t, 3),
    }
  end)
  if ok3 and map then M.slotEnum = map; return map end
  return nil
end

local function ensureRef(btnMgr, skillCtrl, slot)
  if M.ref then return M.ref end
  local ok, ref = pcall(function()
    local objArr = CS.System.Array.CreateInstance(typeof(CS.System.Object), 0)
    local obj1 = CS.System.Array.CreateInstance(typeof(CS.System.Object), 1)
    local bf = safe(safe(safe(CS, 'System'), 'Reflection'), 'BindingFlags')
    local defaultFlags = bf and CS.System.Enum.ToObject(typeof(bf), 0) or nil
    local st = slot and slot:GetType() or nil
    local bt = btnMgr and btnMgr:GetType() or nil
    local sct = skillCtrl and skillCtrl:GetType() or nil
    return {
      args0 = objArr,
      args1 = obj1,
      defaultFlags = defaultFlags,
      sendUseSkill = st and findMethod(st, 'SendRequestUseSkill', 0, false) or nil,
      sendUseSkillDir = st and findMethod(st, 'SendRequestUseSkillDir', 0, false) or nil,
      reqUseSkill = st and findMethod(st, 'RequestUseSkill', 0, false) or nil,
      reqUseSlot = bt and findMethod(bt, 'RequestUseSkillSlot', 1, false) or nil,
      ctrlReqSlot = sct and findMethod(sct, 'RequestUseSkillSlot', 1, false) or nil,
    }
  end)
  if ok and ref then M.ref = ref; return ref end
  return nil
end

local function getSlot(skillCtrl, idx)
  if not skillCtrl then return nil end
  local se = ensureSlotEnums()
  if se and se[idx] ~= nil then
    local ok, s = pcall(function() return skillCtrl:GetSkillSlot(se[idx]) end)
    if ok and s ~= nil then return s end
  end
  local arr = safe(skillCtrl, 'SkillSlotArray')
  if arr then
    local ok, s = pcall(function() return arr[idx] end)
    if ok and s ~= nil then return s end
  end
  return nil
end

local function slotReady(slot)
  if not slot then return false end
  local okL, lvl = pcall(function() return slot:GetSkillLevel() end)
  if okL and tonumber(lvl) and tonumber(lvl) <= 0 then return false end
  local okEn, en = pcall(function() return slot:IsEnableSkillSlot() end)
  if okEn and en == false then return false end
  local eng = safe(slot, 'IsEnergyEnough')
  if eng == false then return false end
  local cdReady = safe(slot, 'IsCDReady')
  if cdReady == false then return false end
  local cd = readCrypticInt(safe(slot, 'CurSkillCD'))
  if cd ~= nil then return cd <= 0 end
  return cdReady == true
end

local function readSlotSkillId(slot)
  if not slot then return 0 end
  local rObj = safe(slot, 'RealSkillObj') or safe(slot, 'NextSkillObj')
  if rObj then
    local sid = readCrypticInt(safe(rObj, 'SkillID'))
    if sid and sid > 0 then return sid end
  end
  local ok, v = pcall(function() return slot:GetCurSkillID() end)
  local n = ok and readCrypticInt(v) or nil
  if n and n > 0 then return n end
  n = readCrypticInt(safe(slot, 'CurSkillID'))
  if n and n > 0 then return n end
  return 0
end

local function isSameCamp(a)
  if not a then return true end
  local okM, res = pcall(function() return a:IsHostCamp() end)
  if okM and type(res) == 'boolean' then return res end
  local prop = safe(a, 'IsHostCamp')
  if type(prop) == 'boolean' then return prop end
  return false
end

local function castSkillDir(btnMgr, skillCtrl, slot, enumId, myX, myY, myZ, tx, ty, tz)
  local R = M.ref
  if not slot or not R then return false end
  local ind = safe(slot, 'skillIndicator')
  local savedDir = ind and safe(ind, 'useSkillDirection') or nil
  local savedPos = ind and safe(ind, 'useSkillPosition') or nil
  if ind and tx and tz then
    local dx, dz = tx - myX, tz - myZ
    local d = math.sqrt(dx * dx + dz * dz)
    if d > 0.15 then
      local dirV = CS.UnityEngine.Vector3(dx / d, 0, dz / d)
      pcall(function() ind.useSkillDirection = dirV end)
    end
    pcall(function() ind.useSkillPosition = CS.UnityEngine.Vector3(tx, ty or myY or 0, tz) end)
  end
  local ok = false
  if R.sendUseSkill then
    ok = pcall(function() R.sendUseSkill:Invoke(slot, R.defaultFlags, nil, R.args0, nil) end)
  end
  if (not ok) and R.sendUseSkillDir then
    ok = pcall(function() R.sendUseSkillDir:Invoke(slot, R.defaultFlags, nil, R.args0, nil) end)
  end
  local se = M.slotEnum and M.slotEnum[enumId] or nil
  if (not ok) and R.reqUseSlot and se then
    ok = pcall(function()
      R.args1:SetValue(se, 0)
      R.reqUseSlot:Invoke(btnMgr, R.defaultFlags, nil, R.args1, nil)
    end)
  end
  if (not ok) and R.reqUseSkill then
    ok = pcall(function() R.reqUseSkill:Invoke(slot, R.defaultFlags, nil, R.args0, nil) end)
  end
  if (not ok) and R.ctrlReqSlot and skillCtrl and se then
    ok = pcall(function()
      R.args1:SetValue(se, 0)
      R.ctrlReqSlot:Invoke(skillCtrl, R.defaultFlags, nil, R.args1, nil)
    end)
  end
  if ind and savedDir ~= nil then pcall(function() ind.useSkillDirection = savedDir end) end
  if ind and savedPos ~= nil then pcall(function() ind.useSkillPosition = savedPos end) end
  return ok
end

local function findNearestEnemy(am, host, myX, myZ)
  local hList = am and safe(am, 'HeroActors') or nil
  if not hList then return nil end
  local best, bestX, bestY, bestZ, bestD2 = nil, nil, nil, nil, SEARCH_RANGE2
  local cnt = tonumber(safe(hList, 'Count')) or 0
  for i = 0, math.min(cnt, 20) - 1 do
    local a = unwrapHandle(hList[i])
    if a and a ~= host and safe(a, 'isRecycled') ~= true and not isSameCamp(a) and safe(a, 'bVisible') ~= false then
      local ctrl = safe(a, 'ActorControl')
      local isDead = ctrl and (safe(ctrl, 'IsDeadState') == true or safe(ctrl, 'IsFakeDead') == true)
      if not isDead then
        local ax, az, ay = readPosXZ(a)
        if ax and az then
          local dx, dz = ax - myX, az - myZ
          local d2 = dx * dx + dz * dz
          if d2 < bestD2 then
            best = a; bestX = ax; bestY = ay or 0; bestZ = az; bestD2 = d2
          end
        end
      end
    end
  end
  return best, bestX, bestY, bestZ, bestD2
end

local function floAddonStep()
  local pp = CS.UnityEngine.PlayerPrefs
  if pp.GetInt('LWS2K6.Feat.FloV1.v1', 0) == 0 or pp.GetInt('LWS2K6.Feat.FloV1Live.v1', 1) == 0 then
    if M.autoMoving then stopAutoMove(resolveGameInput(), false) end
    return
  end

  local now = tonumber(CS.UnityEngine.Time.realtimeSinceStartup) or 0
  if (now - M.lastTickAt) < 0.03 then return end
  M.lastTickAt = now

  local w = resolveWorld()
  if not w then return end
  local am = safe(w, 'ActorMgr')
  local hl = safe(w, 'HandleMgr')
  if not am then return end
  local host = findHostActor(hl, am)
  if not host then return end

  local meta = safe(host, 'TheActorMeta')
  local cid = tonumber(safe(meta, 'ConfigId')) or 0
  if cid ~= FLO_HERO_ID then return end

  local ctrl = safe(host, 'ActorControl')
  if ctrl and (safe(ctrl, 'IsDeadState') == true or safe(ctrl, 'IsFakeDead') == true) then
    stopAutoMove(resolveGameInput(), false)
    return
  end

  local sc = safe(host, 'SkillControl')
  if not sc then return end
  local bs = resolveBattleSys()
  local btnMgr = resolveButtonMgr(bs)
  local gi = resolveGameInput()
  local s0 = getSlot(sc, 0)
  local s1 = getSlot(sc, 1)
  local s3 = getSlot(sc, 3)
  ensureRef(btnMgr, sc, s1 or s3 or s0)

  local myX, myZ, myY = readPosXZ(host)
  if not myX or not myZ then return end

  local aaSid = s0 and readSlotSkillId(s0) or 0
  local lungeReady = (aaSid >= 52101 and aaSid <= 52199)

  local enemy, ex, ey, ez, ed2 = findNearestEnemy(am, host, myX, myZ)
  if enemy and ex and ez then
    local eid = tonumber(safe(enemy, 'ObjID')) or 0
    if eid == M.prevTargetId and M.prevTx and (now - M.prevTt) > 0.005 and (now - M.prevTt) < 0.5 then
      local dt = now - M.prevTt
      local vx, vz = (ex - M.prevTx) / dt, (ez - M.prevTz) / dt
      local sp2 = vx * vx + vz * vz
      if sp2 > 225.0 then
        local sp = math.sqrt(sp2)
        vx, vz = vx * (15.0 / sp), vz * (15.0 / sp)
      end
      M.velX = M.velX * 0.4 + vx * 0.6
      M.velZ = M.velZ * 0.4 + vz * 0.6
    elseif eid ~= M.prevTargetId then
      M.velX, M.velZ = 0, 0
    end
    M.prevTargetId, M.prevTx, M.prevTz, M.prevTt = eid, ex, ez, now

    local dist = math.sqrt(ed2)
    local tHit = (dist / S1_SPEED) + S1_DELAY
    local px = ex + M.velX * tHit
    local pz = ez + M.velZ * tHit

    local s3Ready = s3 and slotReady(s3)
    if s3Ready and ed2 <= S3_RANGE2 and (now - M.lastS3At) >= 0.35 then
      if castSkillDir(btnMgr, sc, s3, 3, myX, myY, myZ, px, ey, pz) then
        M.lastS3At = now
        local gmgr = safe(w, 'BulletMgr') or safe(w, 'GameObjMgr')
        M.seenPreCast = snapshotActorsNear(am, gmgr, px, pz)
        M.s1TargetX, M.s1TargetZ = px, pz
        M.s1WatchUntil = now + 1.8
        return
      end
    end

    local s1Ready = s1 and slotReady(s1)
    if s1Ready and ed2 <= S1_RANGE2 and (now - M.lastS1At) >= 0.35 then
      local gmgr = safe(w, 'BulletMgr') or safe(w, 'GameObjMgr')
      M.seenPreCast = snapshotActorsNear(am, gmgr, px, pz)
      M.s1TargetX, M.s1TargetZ = px, pz
      M.s1WatchUntil = now + 1.8
      if castSkillDir(btnMgr, sc, s1, 1, myX, myY, myZ, px, ey, pz) then
        M.lastS1At = now
        return
      end
    end
  end

  local manualMove = isPlayerMovingManually(gi)
  if (not manualMove) and (not lungeReady) then
    local gmgr = safe(w, 'BulletMgr') or safe(w, 'GameObjMgr')
    local fx, fz = findNearestFlower(am, gmgr, host, myX, myZ, now)
    if fx and fz then
      if sendMoveToward(gi, fx - myX, fz - myZ, now) then
        M.autoMoving = true
      end
      return
    end
  end
  stopAutoMove(gi, manualMove)
end

local function installFloAddon()
  local function tick()
    pcall(floAddonStep)
  end
  local ok = pcall(function() CS.UnityEngine.Canvas.willRenderCanvases('+', tick) end)
  if not ok then
    pcall(function() CS.UnityEngine.Application.onBeforeRender('+', tick) end)
  end
end

pcall(installFloAddon)
return SGameLog
