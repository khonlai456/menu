-- ============================================================================
-- ZORO 3105 • V2 (No-Auth) — Module 04: AIM Chiêu Thức, Auto Trừng Trị & Auto Mua
-- Target: AOV 1.64.1 (com.garena.game.kgvn)
-- ============================================================================

local ZORO_AIM = rawget(_G, 'ZORO_AIM') or {
  installed = false,
  lastTarget = nil,
  lastPredPos = nil,
  velCache = {},
  smiteCooldownAt = 0,
  buyCooldownAt = 0,
  lineTex = nil,
}
rawset(_G, 'ZORO_AIM', ZORO_AIM)

local function getCfg()
  return rawget(_G, 'ZORO_CFG') or {}
end

local function nowTime()
  local ok, t = pcall(function()
    return CS.UnityEngine.Time.realtimeSinceStartup
  end)
  return (ok and tonumber(t)) or os.clock()
end

local function resolveClass(name)
  local found = nil
  pcall(function()
    local as = CS.Assets and CS.Assets.Scripts
    if as and as.GameLogic and as.GameLogic[name] then
      found = as.GameLogic[name]
      return
    end
    if as and as.GameSystem and as.GameSystem[name] then
      found = as.GameSystem[name]
      return
    end
    if CS.Kyrios and CS.Kyrios[name] then
      found = CS.Kyrios[name]
      return
    end
    if CS[name] then
      found = CS[name]
    end
  end)
  return found
end

local function unwrapActor(h)
  if not h then return nil end
  local actor = nil
  pcall(function()
    if h.handle then
      actor = h.handle
    elseif h.TheActorMeta ~= nil or h.ValueComponent ~= nil then
      actor = h
    end
  end)
  return actor
end

local function getHostActor()
  local hostActor = nil
  pcall(function()
    local ky = CS.Kyrios and CS.Kyrios.KyriosFramework
    local hl = ky and ky.hostLogic
    local hp = hl and hl.hostPlayer
    if hp then
      hostActor = unwrapActor(hp.CaptainLinker) or unwrapActor(hp.Captain)
      if hostActor then return end
    end

    local gk = CS.Assets and CS.Assets.Scripts and CS.Assets.Scripts.GameLogic and CS.Assets.Scripts.GameLogic.GameKernal
    if gk and gk.GetHostPlayer then
      local ghp = gk.GetHostPlayer()
      if ghp then
        hostActor = unwrapActor(ghp.CaptainLinker) or unwrapActor(ghp.Captain)
        if hostActor then return end
      end
    end

    local mgr = CS.Kyrios and CS.Kyrios.Actor and CS.Kyrios.Actor.ActorMgr and CS.Kyrios.Actor.ActorMgr.instance
    local hList = mgr and mgr.HeroActors
    local cnt = hList and tonumber(hList.Count) or 0
    for i = 0, math.min(cnt, 20) - 1 do
      local a = unwrapActor(hList[i])
      if a then
        local okH, isH = pcall(function() return a:IsHostPlayer() end)
        if okH and isH == true then
          hostActor = a
          return
        end
      end
    end
  end)
  return hostActor
end

local function readActorWorldPos(actor)
  local x, y, z = nil, nil, nil
  pcall(function()
    local p = actor.position or actor.groundPosition
    if p then
      x, y, z = tonumber(p.x), tonumber(p.y) or 0, tonumber(p.z)
      if x and z then return end
    end
    local loc = actor.location
    if loc then
      local lx, ly, lz = tonumber(loc.x), tonumber(loc.y) or 0, tonumber(loc.z)
      if lx and lz then
        x, y, z = lx * 0.001, ly * 0.001, lz * 0.001
        return
      end
    end
    local tf = actor.myTransform or actor.transform
    local tp = tf and tf.position
    if tp then
      x, y, z = tonumber(tp.x), tonumber(tp.y) or 0, tonumber(tp.z)
    end
  end)
  if x and z and x == x and z == z then
    return x, y or 0, z
  end
  return nil, nil, nil
end

local function isActorAliveAndVisible(actor, myCamp)
  local ok, valid, hp = pcall(function()
    if not actor then return false, 0 end
    if actor.IsHostCamp == true then return false, 0 end
    local meta = actor.TheActorMeta
    if myCamp ~= nil and meta and meta.ActorCamp == myCamp then return false, 0 end
    if actor.bVisible == false or actor.Visible == false then return false, 0 end

    local ac = actor.ActorControl
    if ac and ac.IsDeadState == true then return false, 0 end

    local vc = actor.ValueComponent
    local curHp = vc and tonumber(vc.actorHp) or 0
    if curHp <= 0 then return false, 0 end
    return true, curHp
  end)
  if ok and valid then
    return true, hp
  end
  return false, 0
end

local function getActorCarryScore(actor, hp)
  local dmgScore = 0
  pcall(function()
    local vc = actor.ValueComponent
    if not vc then return end
    local phy = tonumber(vc.actorPhyDmg) or tonumber(vc.actorAtt) or 0
    local mag = tonumber(vc.actorEp) or 0
    local gold = tonumber(vc.GoldCoinInBattle) or 0
    dmgScore = math.max(phy, mag) + gold * 0.05 + (10000 - math.min(hp, 10000)) * 0.01
  end)
  return dmgScore
end

local function updateAndPredictTarget(target, myX, myZ)
  if not target then
    ZORO_AIM.lastPredPos = nil
    return nil
  end
  local tx, ty, tz = readActorWorldPos(target)
  if not tx then
    ZORO_AIM.lastPredPos = nil
    return nil
  end

  local tNow = nowTime()
  local objId = 0
  pcall(function() objId = tonumber(target.ObjID) or 0 end)
  local key = (objId ~= 0) and objId or tostring(target)

  local vx, vz = 0, 0
  local prev = ZORO_AIM.velCache[key]
  if prev then
    local dt = tNow - prev.t
    if dt > 0.008 and dt < 0.35 then
      local rawVx = (tx - prev.x) / dt
      local rawVz = (tz - prev.z) / dt
      local spd = math.sqrt(rawVx * rawVx + rawVz * rawVz)
      if spd > 0.2 and spd < 18.0 then
        vx = prev.vx * 0.4 + rawVx * 0.6
        vz = prev.vz * 0.4 + rawVz * 0.6
      end
    end
  end
  ZORO_AIM.velCache[key] = { x = tx, z = tz, vx = vx, vz = vz, t = tNow }

  local dx, dz = tx - myX, tz - myZ
  local dist = math.sqrt(dx * dx + dz * dz)
  local projSpeed = 18.5
  local leadTime = math.min(0.45, dist / projSpeed)

  local px = tx + vx * leadTime
  local pz = tz + vz * leadTime
  ZORO_AIM.lastPredPos = { x = px, y = ty, z = pz }
  return px, ty, pz
end

-- ----------------------------------------------------------------------------
-- 2. Target Selection (0=LowestHP, 1=Nearest, 2=HighestDmg/Carry)
-- ----------------------------------------------------------------------------
local function findBestEnemy()
  local cfg = getCfg()
  local mode = tonumber(cfg.aimTargetMode) or 0
  local best = nil
  local bestScore = (mode == 2) and -math.huge or math.huge
  local hostX, hostZ = 0, 0

  pcall(function()
    local mgr = CS.Kyrios and CS.Kyrios.Actor and CS.Kyrios.Actor.ActorMgr and CS.Kyrios.Actor.ActorMgr.instance
    local myActor = getHostActor()
    if not mgr or not myActor then return end

    local mx, _, mz = readActorWorldPos(myActor)
    if not mx then return end
    hostX, hostZ = mx, mz

    local myCamp = myActor.TheActorMeta and myActor.TheActorMeta.ActorCamp
    local list = mgr.HeroActors
    local count = list and tonumber(list.Count) or 0

    for i = 0, math.min(count, 20) - 1 do
      local actor = unwrapActor(list[i])
      local alive, hp = isActorAliveAndVisible(actor, myCamp)
      if alive then
        local tx, _, tz = readActorWorldPos(actor)
        if tx then
          local dx = tx - mx
          local dz = tz - mz
          local dist2 = dx * dx + dz * dz
          if dist2 <= 900.0 then -- 30m max aim range
            if mode == 1 then
              if dist2 < bestScore then
                bestScore = dist2
                best = actor
              end
            elseif mode == 2 then
              local carryScore = getActorCarryScore(actor, hp) - dist2 * 0.05
              if carryScore > bestScore then
                bestScore = carryScore
                best = actor
              end
            else
              local hpScore = hp + dist2 * 0.05
              if hpScore < bestScore then
                bestScore = hpScore
                best = actor
              end
            end
          end
        end
      end
    end
  end)

  ZORO_AIM.lastTarget = best
  if best then
    updateAndPredictTarget(best, hostX, hostZ)
  else
    ZORO_AIM.lastPredPos = nil
  end
  return best
end

local function getAimDirectionVec3()
  local cfg = getCfg()
  if not cfg.aimEnabled then return nil end

  local target = findBestEnemy()
  if not target or not ZORO_AIM.lastPredPos then return nil end

  local myActor = getHostActor()
  if not myActor then return nil end
  local mx, _, mz = readActorWorldPos(myActor)
  if not mx then return nil end

  local px, pz = ZORO_AIM.lastPredPos.x, ZORO_AIM.lastPredPos.z
  local dx, dz = px - mx, pz - mz
  local len = math.sqrt(dx * dx + dz * dz)
  if len < 0.01 then return nil end

  local dirVec, posVec = nil, nil
  pcall(function()
    dirVec = CS.UnityEngine.Vector3(dx / len, 0, dz / len)
    posVec = CS.UnityEngine.Vector3(px, ZORO_AIM.lastPredPos.y or 0, pz)
  end)
  return dirVec, posVec
end

-- ----------------------------------------------------------------------------
-- 1. xlua.hotfix Hooks for SkillControlIndicator & AttackModes
-- ----------------------------------------------------------------------------
function ZORO_AIM.installHooks()
  if ZORO_AIM.installed then return end
  ZORO_AIM.installed = true

  pcall(function()
    if not xlua or not xlua.hotfix then return end

    local okUtil, util = pcall(require, 'xlua.util')
    local hookFn = (okUtil and util and util.hotfix_ex) and util.hotfix_ex or xlua.hotfix
    local isEx = (hookFn == (okUtil and util and util.hotfix_ex))

    local sci = resolveClass('SkillControlIndicator')
    if sci then
      hookFn(sci, 'UpdateUseSkillDirection', function(self, dir, ...)
        local aimDir, aimPos = getAimDirectionVec3()
        if aimDir then
          pcall(function()
            self.useSkillDirection = aimDir
            if aimPos then self.useSkillPosition = aimPos end
          end)
          if isEx then return self:UpdateUseSkillDirection(aimDir, ...) end
          return
        end
        if isEx then return self:UpdateUseSkillDirection(dir, ...) end
        pcall(function() self.useSkillDirection = dir end)
      end)
    end

    local dam = resolveClass('DefaultAttackMode')
    if dam then
      hookFn(dam, 'SelectSkillDirection', function(self, ...)
        local aimDir = getAimDirectionVec3()
        if aimDir then return aimDir end
        if isEx then return self:SelectSkillDirection(...) end
        local ok, fallback = pcall(function() return CS.UnityEngine.Vector3.forward end)
        return ok and fallback or nil
      end)
      hookFn(dam, 'SelectSkillPos', function(self, ...)
        local _, aimPos = getAimDirectionVec3()
        if aimPos then return aimPos end
        if isEx then return self:SelectSkillPos(...) end
        local ok, fallback = pcall(function() return CS.UnityEngine.Vector3.zero end)
        return ok and fallback or nil
      end)
    end

    local ltam = resolveClass('LockTargetAttackMode')
    if ltam then
      hookFn(ltam, 'SelectSkillDirection', function(self, ...)
        local aimDir = getAimDirectionVec3()
        if aimDir then return aimDir end
        if isEx then return self:SelectSkillDirection(...) end
        local ok, fallback = pcall(function() return CS.UnityEngine.Vector3.forward end)
        return ok and fallback or nil
      end)
      hookFn(ltam, 'SelectSkillPos', function(self, ...)
        local _, aimPos = getAimDirectionVec3()
        if aimPos then return aimPos end
        if isEx then return self:SelectSkillPos(...) end
        local ok, fallback = pcall(function() return CS.UnityEngine.Vector3.zero end)
        return ok and fallback or nil
      end)
    end
  end)
end

-- ----------------------------------------------------------------------------
-- 3. Overlay: AimLine Prediction & Floating Nút AIM Nhanh
-- ----------------------------------------------------------------------------
local function ensureLineTexture()
  if ZORO_AIM.lineTex then return ZORO_AIM.lineTex end
  pcall(function()
    local tex = CS.UnityEngine.Texture2D(1, 1)
    tex:SetPixel(0, 0, CS.UnityEngine.Color.white)
    tex:Apply()
    ZORO_AIM.lineTex = tex
  end)
  return ZORO_AIM.lineTex
end

local function drawGuiLine(x1, y1, x2, y2, thickness, color)
  pcall(function()
    local E = CS.UnityEngine
    local tex = ensureLineTexture()
    if not tex then return end

    local dx = x2 - x1
    local dy = y2 - y1
    local dist = math.sqrt(dx * dx + dy * dy)
    if dist < 2 then return end

    local atan2 = math.atan2 or math.atan
    local angle = atan2(dy, dx) * 57.2957795

    local savedMatrix = E.GUI.matrix
    local savedColor = E.GUI.color
    E.GUI.color = color
    E.GUIUtility.RotateAroundPivot(angle, E.Vector2(x1, y1))
    E.GUI.DrawTexture(E.Rect(x1, y1 - thickness * 0.5, dist, thickness), tex)
    E.GUI.matrix = savedMatrix
    E.GUI.color = savedColor
  end)
end

function ZORO_AIM.drawOverlay()
  local cfg = getCfg()

  pcall(function()
    local E = CS.UnityEngine

    -- Floating Nút AIM Nhanh
    if cfg.aimQuickBtn then
      local bx = tonumber(cfg.aimQuickX) or (E.Screen.width - 175)
      local by = tonumber(cfg.aimQuickY) or (E.Screen.height * 0.52)
      local label = cfg.aimEnabled and '[BẬT] Nút AIM Nhanh' or '[TẮT] Nút AIM Nhanh'
      if E.GUI.Button(E.Rect(bx, by, 155, 38), label) then
        cfg.aimEnabled = not cfg.aimEnabled
        if cfg.save then cfg.save() end
      end
    end

    -- AimLine prediction line
    if not cfg.aimEnabled or not cfg.aimDrawLine then return end
    local pred = ZORO_AIM.lastPredPos
    if not pred then return end

    local myActor = getHostActor()
    if not myActor then return end
    local mx, my, mz = readActorWorldPos(myActor)
    if not mx then return end

    local cam = E.Camera.main
    if not cam then return end

    local p1 = cam:WorldToScreenPoint(E.Vector3(mx, my + 0.5, mz))
    local p2 = cam:WorldToScreenPoint(E.Vector3(pred.x, (pred.y or my) + 0.5, pred.z))
    if not p1 or not p2 or p1.z <= 0.05 or p2.z <= 0.05 then return end

    local sh = E.Screen.height
    local gx1, gy1 = p1.x, sh - p1.y
    local gx2, gy2 = p2.x, sh - p2.y

    drawGuiLine(gx1, gy1, gx2, gy2, 2.5, E.Color(1.0, 0.88, 0.15, 0.9))
    E.GUI.Box(E.Rect(gx2 - 6, gy2 - 6, 12, 12), '')
  end)
end

-- ----------------------------------------------------------------------------
-- 4. AutoSmite & AutoBuy
-- ----------------------------------------------------------------------------
local SMITE_SKILL_IDS = {
  [80104] = true, -- Punish / Trừng Trị
  [80116] = true, -- Frostbite / Tê Tái
  [80117] = true, -- Upgraded Punish
}

local function findSmiteSlot(myActor)
  local foundSlot = nil
  pcall(function()
    local sc = myActor.SkillControl
    local slots = sc and sc.SkillSlotArray
    if not slots then return end
    local len = tonumber(slots.Length) or 0
    for i = 0, math.min(len - 1, 15) do
      local slot = slots[i]
      if slot and slot.IsCDReady == true then
        local disabled = false
        pcall(function() disabled = sc:IsDisableSkillSlot(slot.SlotType) == true end)
        if not disabled then
          local sid = tonumber(slot.CurSkillID) or 0
          local stStr = tostring(slot.SlotType or '')
          if SMITE_SKILL_IDS[sid] or stStr:find('SLOT_SKILL_5', 1, true) then
            foundSlot = slot
            return
          end
        end
      end
    end
  end)
  return foundSlot
end

local function isJungleBossOrObjective(actor)
  local isObj = false
  pcall(function()
    local ac = actor.ActorControl
    local cfgInfo = ac and ac.cfgInfo
    if cfgInfo then
      if tonumber(cfgInfo.bIsBoss) == 1 then
        isObj = true
        return
      end
      local sName = tostring(cfgInfo.szName or ''):lower()
      if sName:find('dragon', 1, true) or sName:find('caesar', 1, true)
        or sName:find('slayer', 1, true) or sName:find('kraydus', 1, true)
        or sName:find('rồng', 1, true) or sName:find('tà thần', 1, true) then
        isObj = true
        return
      end
    end
    local aname = tostring(actor.name or ''):lower()
    if aname:find('dragon', 1, true) or aname:find('caesar', 1, true)
      or aname:find('slayer', 1, true) or aname:find('boss', 1, true) then
      isObj = true
    end
  end)
  return isObj
end

local function runAutoSmite(tNow)
  if tNow < (ZORO_AIM.smiteCooldownAt or 0) then return end

  pcall(function()
    local myActor = getHostActor()
    if not myActor then return end
    local smiteSlot = findSmiteSlot(myActor)
    if not smiteSlot then return end

    local mx, _, mz = readActorWorldPos(myActor)
    if not mx then return end

    local myCamp = myActor.TheActorMeta and myActor.TheActorMeta.ActorCamp
    local vcHost = myActor.ValueComponent
    local lvl = vcHost and tonumber(vcHost.actorLevel) or 1
    local smiteDmg = 1000 + math.max(0, lvl - 1) * 100

    local mgr = CS.Kyrios and CS.Kyrios.Actor and CS.Kyrios.Actor.ActorMgr and CS.Kyrios.Actor.ActorMgr.instance
    if not mgr then return end

    local lists = { mgr.DragonActors, mgr.MonsterActors, mgr.JungleMonsters }
    for _, list in ipairs(lists) do
      local cnt = list and tonumber(list.Count) or 0
      for i = 0, math.min(cnt, 48) - 1 do
        local mob = unwrapActor(list[i])
        local alive, hp = isActorAliveAndVisible(mob, myCamp)
        if alive and hp <= smiteDmg and isJungleBossOrObjective(mob) then
          local tx, _, tz = readActorWorldPos(mob)
          if tx then
            local dx, dz = tx - mx, tz - mz
            if (dx * dx + dz * dz) <= 56.25 then -- ~7.5m smite range
              local okCast, res = pcall(function() return smiteSlot:RequestUseSkill() end)
              if okCast and res ~= false then
                ZORO_AIM.smiteCooldownAt = tNow + 0.5
                return
              end
            end
          end
        end
      end
    end
  end)
end

local function runAutoBuy(tNow)
  if tNow < (ZORO_AIM.buyCooldownAt or 0) then return end
  ZORO_AIM.buyCooldownAt = tNow + 0.5

  pcall(function()
    local gs = CS.Assets and CS.Assets.Scripts and CS.Assets.Scripts.GameSystem
    local bs = gs and gs.CBattleSystem and gs.CBattleSystem.instance
    local eq = gs and gs.CBattleEquipSystem
    local shop = (eq and eq.instance) or (bs and bs.m_battleEquipSystem)
    if not shop then return end

    if shop.m_hostCtrlHeroPermitedToBuyEquip == false then return end
    if eq and eq.IsPermitedToBuyEquip == false then return end

    local rcmdList = nil
    pcall(function()
      if shop.GetQuicklyBuyEquipList then
        rcmdList = shop:GetQuicklyBuyEquipList()
      elseif shop.m_rcmdEquipInfo then
        rcmdList = shop.m_rcmdEquipInfo
      end
    end)
    if not rcmdList then return end

    local cnt = tonumber(rcmdList.Count) or tonumber(rcmdList.Length) or 0
    for i = 0, math.min(cnt, 6) - 1 do
      local item = rcmdList[i]
      local eqId = item and (tonumber(item.m_equipID) or tonumber(item)) or 0
      if eqId > 0 then
        local canBuy = false
        pcall(function()
          if shop.IsEquipCanBought and CS.CEquipBuyPrice then
            canBuy = shop:IsEquipCanBought(eqId, CS.CEquipBuyPrice()) == true
          else
            canBuy = true
          end
        end)
        if canBuy then
          pcall(function() shop:SendBuyEquipFrameCommand(eqId, false) end)
          return
        end
      end
    end
  end)
end

function ZORO_AIM.tick()
  if not ZORO_AIM.installed then
    ZORO_AIM.installHooks()
  end

  local cfg = getCfg()
  local tNow = nowTime()

  if cfg.aimEnabled then
    findBestEnemy()
  else
    ZORO_AIM.lastTarget = nil
    ZORO_AIM.lastPredPos = nil
  end

  if cfg.autoSmite then
    runAutoSmite(tNow)
  end

  if cfg.autoBuy then
    runAutoBuy(tNow)
  end
end

return ZORO_AIM
