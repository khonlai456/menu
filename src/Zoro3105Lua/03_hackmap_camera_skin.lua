-- ============================================================================
-- ZORO 3105 • V2 (No-Auth) — Module 03: Hackmap, Cam Xa & Full Skin Unlock
-- AOV 1.64.1 (com.garena.game.kgvn) CS.* APIs + xlua.hotfix hooks.
-- ============================================================================

local ZORO_WORLD = rawget(_G, 'ZORO_WORLD') or {
  installed = false,
  selectedSkins = {},
  origSkins = {},
  lastZoomRate = nil,
  wasZoomActive = false,
  mmForced = {},
}
rawset(_G, 'ZORO_WORLD', ZORO_WORLD)

do
  local ORIG_PFX = 'iFix.OrigSkinMatch.v1.'
  local _inSetVisible = false
  local _camInstCache = nil
  local _mmSysCache = nil

  local function getCfg()
    return rawget(_G, 'ZORO_CFG') or {}
  end

  local function getPP()
    local ok, pp = pcall(function() return CS.UnityEngine.PlayerPrefs end)
    return ok and pp or nil
  end

  local function safeResolve(getter)
    local ok, res = pcall(getter)
    if ok then return res end
    return nil
  end

  local function safeHotfix(clsGetter, methodName, fn)
    pcall(function()
      if not xlua or not xlua.hotfix then return end
      local ok, cls = pcall(clsGetter)
      if ok and cls ~= nil then
        pcall(xlua.hotfix, cls, methodName, fn)
      end
    end)
  end

  local function getActorMgr()
    return safeResolve(function()
      local mgr = CS.Kyrios and CS.Kyrios.Actor and CS.Kyrios.Actor.ActorMgr and CS.Kyrios.Actor.ActorMgr.instance
      if mgr ~= nil then return mgr end
      local fw = CS.Kyrios and CS.Kyrios.KyriosFramework
      return fw and fw.actorManager or nil
    end)
  end

  local function getMiniMapSys()
    if _mmSysCache ~= nil then return _mmSysCache end
    _mmSysCache = safeResolve(function()
      local gs = CS.Assets and CS.Assets.Scripts and CS.Assets.Scripts.GameSystem
      return gs and (gs.MiniMapSysUT or gs.MinimapSys) or nil
    end)
    return _mmSysCache
  end

  local function getHostCamp()
    return safeResolve(function()
      local fw = CS.Kyrios and CS.Kyrios.KyriosFramework
      local hl = fw and fw.hostLogic
      local hp = hl and hl.hostPlayer
      return hp and hp.PlayerCamp or nil
    end)
  end

  local function updateMinimapForActor(actor, enable)
    pcall(function()
      if actor == nil then return end
      local id = actor.ObjID
      if id == nil then return end
      local lk = actor
      if actor.handle ~= nil then lk = actor.handle end
      local hud = lk.HudControl
      if hud == nil then return end

      local ptrGo = hud.m_mapPointer_small
      local ptrTr = hud.m_mapPointer_small_Trans
      local headTr = hud.m_heroHead_small_Trans
      if ptrGo == nil or ptrTr == nil or headTr == nil then return end

      if not enable then
        if ZORO_WORLD.mmForced[id] then
          ZORO_WORLD.mmForced[id] = nil
          if lk.bVisible ~= true then
            pcall(function() ptrGo:SetActive(false) end)
            pcall(function()
              local hgo = headTr.gameObject
              if hgo ~= nil then hgo:SetActive(false) end
            end)
          end
        end
        return
      end

      local mmSys = getMiniMapSys()
      if mmSys == nil then return end
      local loc = lk.location
      if loc == nil then return end
      local x, y, z = tonumber(loc.x), tonumber(loc.y), tonumber(loc.z)
      if not x or not y or not z then return end
      x, y, z = x * 0.001, y * 0.001, z * 0.001

      local okPos, mapPos = pcall(function() return mmSys.GetMapPos(x, y, z) end)
      if not okPos or mapPos == nil then
        okPos, mapPos = pcall(function() return mmSys.SetMapPos(x, y, z) end)
      end
      if not okPos or mapPos == nil then return end

      pcall(function()
        if ptrGo.activeSelf ~= true then ptrGo:SetActive(true) end
        local hgo = headTr.gameObject
        if hgo ~= nil and hgo.activeSelf ~= true then hgo:SetActive(true) end
        ptrTr.position = mapPos
        headTr.position = mapPos
      end)
      ZORO_WORLD.mmForced[id] = true
    end)
  end

  -- --------------------------------------------------------------------------
  -- OrigSkinMatch Persistence (Settlement Restore)
  -- --------------------------------------------------------------------------
  function ZORO_WORLD.saveOrigSkinMatch(playerId, heroId, skinId, wake)
    pcall(function()
      local pp = getPP()
      if not pp then return end
      pp.SetInt(ORIG_PFX .. 'active', 1)
      if playerId ~= nil then pp.SetString(ORIG_PFX .. 'playerId', tostring(playerId)) end
      if heroId ~= nil then pp.SetInt(ORIG_PFX .. 'heroId', tonumber(heroId) or 0) end
      if skinId ~= nil then pp.SetInt(ORIG_PFX .. 'skin', tonumber(skinId) or 0) end
      if wake ~= nil then pp.SetInt(ORIG_PFX .. 'wake', tonumber(wake) or 0) end
      pp.SetInt(ORIG_PFX .. 'fighting', 1)
      pp.SetInt(ORIG_PFX .. 'restored', 0)
      pp.Save()
      if heroId ~= nil then
        ZORO_WORLD.origSkins[tonumber(heroId) or 0] = tonumber(skinId) or 0
      end
    end)
  end

  function ZORO_WORLD.restoreOrigSkinMatch()
    pcall(function()
      local pp = getPP()
      if not pp then return end
      if pp.GetInt(ORIG_PFX .. 'active', 0) ~= 1 then return end
      local heroId = pp.GetInt(ORIG_PFX .. 'heroId', 0)
      local origSkin = pp.GetInt(ORIG_PFX .. 'skin', 0)
      if heroId > 0 then
        ZORO_WORLD.selectedSkins[heroId] = origSkin
      end
      pp.SetInt(ORIG_PFX .. 'fighting', 0)
      pp.SetInt(ORIG_PFX .. 'restored', 1)
      pp.SetInt(ORIG_PFX .. 'active', 0)
      pp.Save()
    end)
  end

  -- --------------------------------------------------------------------------
  -- Tick: Hackmap
  -- --------------------------------------------------------------------------
  function ZORO_WORLD.tickHackmap()
    local cfg = getCfg()
    local enabled = (cfg.hackmap == true)

    pcall(function()
      local mgr = getActorMgr()
      if not mgr or not mgr.HeroActors then return end
      local list = mgr.HeroActors
      local count = tonumber(list.Count) or 0
      local hostCamp = getHostCamp()

      for i = 0, count - 1 do
        local handle = list[i]
        if handle ~= nil then
          local actor = handle.handle or handle
          if actor ~= nil then
            if enabled then
              pcall(function()
                if actor.Visible == false then actor.Visible = true end
                if actor.bVisible == false then actor.bVisible = true end
              end)
              pcall(function()
                if actor.HudControl and actor.HudControl.SetVisible then
                  actor.HudControl:SetVisible(true)
                end
              end)
              if hostCamp == nil or actor.TheActorMeta == nil or actor.TheActorMeta.ActorCamp ~= hostCamp then
                updateMinimapForActor(actor, true)
              end
            else
              updateMinimapForActor(actor, false)
            end
          end
        end
      end
    end)
  end

  -- --------------------------------------------------------------------------
  -- Tick: Camera Zoom (Cam Xa)
  -- --------------------------------------------------------------------------
  function ZORO_WORLD.tickCamera()
    local cfg = getCfg()
    pcall(function()
      local camSys = _camInstCache
      if camSys == nil then
        camSys = CS.CameraSystem and (CS.CameraSystem.instance or (CS.CameraSystem.GetInstance and CS.CameraSystem.GetInstance()))
        _camInstCache = camSys
      end
      if camSys == nil then return end

      if cfg.camZoomEnabled then
        local targetZoom = tonumber(cfg.camZoomRate) or 1.35
        if camSys.ZoomRate ~= targetZoom then
          camSys.ZoomRate = targetZoom
        end
        if ZORO_WORLD.lastZoomRate ~= targetZoom or not ZORO_WORLD.wasZoomActive then
          ZORO_WORLD.lastZoomRate = targetZoom
          ZORO_WORLD.wasZoomActive = true
          if camSys.OnCameraHeightChanged then
            pcall(function() camSys:OnCameraHeightChanged() end)
          end
        end
      elseif ZORO_WORLD.wasZoomActive then
        ZORO_WORLD.wasZoomActive = false
        ZORO_WORLD.lastZoomRate = 1.0
        camSys.ZoomRate = 1.0
        if camSys.OnCameraHeightChanged then
          pcall(function() camSys:OnCameraHeightChanged() end)
        end
      end
    end)
  end

  -- --------------------------------------------------------------------------
  -- Install All xlua.hotfix Hooks
  -- --------------------------------------------------------------------------
  function ZORO_WORLD.installHooks()
    if ZORO_WORLD.installed then return end
    ZORO_WORLD.installed = true

    -- 1. Hackmap: LVActorLinker.SetVisible
    safeHotfix(function() return CS.NucleusDrive.Logic.LVActorLinker end, 'SetVisible', function(self, visible, ...)
      if _inSetVisible then return end
      _inSetVisible = true
      local cfg = getCfg()
      local extra = { ... }
      local unpackFn = table.unpack or unpack
      pcall(function()
        if cfg.hackmap then
          self.bVisible = true
          self:SetVisible(true, unpackFn(extra))
        else
          self:SetVisible(visible, unpackFn(extra))
        end
      end)
      _inSetVisible = false
    end)

    -- 2. CameraSystem.GetZoomRate
    safeHotfix(function() return CS.CameraSystem end, 'GetZoomRate', function(self)
      local cfg = getCfg()
      if cfg.camZoomEnabled then
        return tonumber(cfg.camZoomRate) or 1.35
      end
      return tonumber(self and self.ZoomRate) or 1.0
    end)

    -- 3. CRoleInfo Skin & Awakening Unlock
    safeHotfix(function() return CS.Assets.Scripts.GameSystem.CRoleInfo end, 'IsHaveHeroSkin', function(self, heroId, skinId, ...)
      if getCfg().unlockSkin then return true end
      return false
    end)

    safeHotfix(function() return CS.Assets.Scripts.GameSystem.CRoleInfo end, 'GetSkinOwnState', function(self, heroId, skinId, ...)
      if getCfg().unlockSkin then return 1 end
      return 0
    end)

    safeHotfix(function() return CS.Assets.Scripts.GameSystem.CRoleInfo end, 'IsCanUseSkin', function(self, heroId, skinId, ...)
      if getCfg().unlockSkin then return true end
      return false
    end)

    safeHotfix(function() return CS.Assets.Scripts.GameSystem.CRoleInfo end, 'GetHeroSkinCount', function(self, heroId, ...)
      if getCfg().unlockSkin then return 99 end
      return 0
    end)

    safeHotfix(function() return CS.Assets.Scripts.GameSystem.CRoleInfo end, 'GetHeroSkinWakeData', function(self, heroId, skinId, ...)
      local cfg = getCfg()
      if cfg.unlockSkin then
        local ok, data = pcall(function()
          local cls = CS.Assets.Scripts.GameSystem.HeroSkinWakeData
          return cls and cls() or {}
        end)
        if ok and data ~= nil then
          pcall(function()
            data.dwSkinWakeLevel = 5
            data.bActive = true
          end)
          return data
        end
      end
      return nil
    end)

    safeHotfix(function() return CS.Assets.Scripts.GameSystem.CRoleInfo end, 'GetHeroWearSkinId', function(self, heroId, ...)
      local cfg = getCfg()
      local hId = tonumber(heroId) or 0
      if cfg.unlockSkin and hId > 0 and ZORO_WORLD.selectedSkins[hId] ~= nil then
        return ZORO_WORLD.selectedSkins[hId]
      end
      if ZORO_WORLD.origSkins[hId] ~= nil then
        return ZORO_WORLD.origSkins[hId]
      end
      return 0
    end)

    -- 4. CSkinInfo.GetSkinCfgId & GameDataMgr.IsSkinAvailable
    safeHotfix(function() return CS.Assets.Scripts.GameSystem.CSkinInfo end, 'GetSkinCfgId', function(self, heroId, skinId, ...)
      local hId = tonumber(heroId) or 0
      local sId = tonumber(skinId) or 0
      local ok, res = pcall(function()
        return CS.Assets.Scripts.GameSystem.CSkinInfo.GetHeroSkinID(hId, sId)
      end)
      if ok and res ~= nil then return res end
      return hId * 100 + sId
    end)

    safeHotfix(function() return CS.Assets.Scripts.Framework.GameDataMgr end, 'IsSkinAvailable', function(self, skinId, ...)
      if getCfg().unlockSkin then return true end
      return true
    end)

    -- 5. Hero Select & BanPick Skin Selection
    safeHotfix(function() return CS.Assets.Scripts.GameSystem.HeroSelectNormalWindow end, 'OnClickSelectHeroSkin', function(self, uiEvent, ...)
      if getCfg().unlockSkin then
        pcall(function()
          local heroId = tonumber(self and (self.m_selectHeroID or self.m_curHeroId)) or 0
          local skinId = tonumber(uiEvent and uiEvent.m_eventParams and uiEvent.m_eventParams.tag) or 0
          if heroId > 0 then
            if ZORO_WORLD.origSkins[heroId] == nil then
              ZORO_WORLD.saveOrigSkinMatch(nil, heroId, 0, 0)
            end
            ZORO_WORLD.selectedSkins[heroId] = skinId
          end
        end)
      end
    end)

    safeHotfix(function() return CS.Assets.Scripts.GameSystem.HeroSelectBanPickWindow end, 'HeroSelect_OnSkinSelect', function(self, uiEvent, ...)
      if getCfg().unlockSkin then
        pcall(function()
          local heroId = tonumber(self and (self.m_selectHeroID or self.m_curHeroId)) or 0
          local skinId = tonumber(uiEvent and uiEvent.m_eventParams and uiEvent.m_eventParams.tag) or 0
          if heroId > 0 then
            if ZORO_WORLD.origSkins[heroId] == nil then
              ZORO_WORLD.saveOrigSkinMatch(nil, heroId, 0, 0)
            end
            ZORO_WORLD.selectedSkins[heroId] = skinId
          end
        end)
      end
    end)

    safeHotfix(function() return CS.Assets.Scripts.GameSystem.BanPickPlayerItemView end, 'ShowAllyInfo', function(self, ...)
      pcall(function()
        if getCfg().unlockSkin and self ~= nil and self.m_heroSkinId ~= nil then
          local hId = tonumber(self.m_heroId) or 0
          if hId > 0 and ZORO_WORLD.selectedSkins[hId] ~= nil then
            self.m_heroSkinId = ZORO_WORLD.selectedSkins[hId]
          end
        end
      end)
    end)

    -- 6. AwakeSkinHelper & CharacterModelParam
    local function getAwakeHelper()
      return (CS.Assets and CS.Assets.Scripts and CS.Assets.Scripts.GameSystem and CS.Assets.Scripts.GameSystem.AwakeSkinHelper)
        or CS.AwakeSkinHelper
    end
    safeHotfix(getAwakeHelper, 'IsSkinAwake', function(self, ...)
      if getCfg().unlockSkin then return true end
      return false
    end)
    safeHotfix(getAwakeHelper, 'IsHaveAwakeSkin', function(self, ...)
      if getCfg().unlockSkin then return true end
      return false
    end)
    safeHotfix(getAwakeHelper, 'IsCanUseAwakeSkin', function(self, ...)
      if getCfg().unlockSkin then return true end
      return false
    end)
    safeHotfix(getAwakeHelper, 'GetSkinWakeLevel', function(self, ...)
      if getCfg().unlockSkin then return 5 end
      return 0
    end)

    safeHotfix(function()
      return (CS.Assets and CS.Assets.Scripts and CS.Assets.Scripts.GameLogic and CS.Assets.Scripts.GameLogic.CharacterModelParam)
        or CS.CharacterModelParam
    end, 'InitMasterAwakeSkin', function(self, ...)
      if getCfg().unlockSkin then
        pcall(function()
          if self ~= nil then
            self.bAwakeSkin = true
            self.awakeLevel = 5
          end
        end)
      end
    end)

    -- 7. HeadFrame & HeadIcon
    safeHotfix(function() return CS.Assets.Scripts.GameSystem.HeadFrameSys end, 'IsHeadFrameLocked', function(self, id)
      if getCfg().unlockSkin then return false end
      return false
    end)
    safeHotfix(function() return CS.Assets.Scripts.GameSystem.HeadFrameSys end, 'IsHeadFrameValid', function(self, id)
      return true
    end)
    safeHotfix(function() return CS.Assets.Scripts.GameSystem.HeadIconSys end, 'HasOwnHeadIcon', function(self, id)
      if getCfg().unlockSkin then return true end
      return false
    end)

    -- 8. KillNotify3D
    local function getKillNotify3D()
      return (CS.Assets and CS.Assets.Scripts and CS.Assets.Scripts.GameSystem and CS.Assets.Scripts.GameSystem.KillNotify3D)
        or CS.KillNotify3D
    end
    safeHotfix(getKillNotify3D, 'InitScale', function(self, ...)
      if getCfg().killNotifyMod then
        pcall(function()
          if self ~= nil and self.transform ~= nil then
            self.transform.localScale = CS.UnityEngine.Vector3.one
          end
        end)
      end
    end)
    safeHotfix(getKillNotify3D, 'IsShowDefault', function(self, ...)
      if getCfg().killNotifyMod then return false end
      return true
    end)
    safeHotfix(getKillNotify3D, 'IsPlaySkinKillNotify', function(self, ...)
      if getCfg().killNotifyMod then return true end
      return false
    end)

    -- 9. PersonalButton
    local function getPersonalButton()
      return (CS.Assets and CS.Assets.Scripts and CS.Assets.Scripts.GameSystem and CS.Assets.Scripts.GameSystem.PersonalButton)
        or CS.PersonalButton
    end
    safeHotfix(getPersonalButton, 'IsOpen', function(self, ...)
      local cfg = getCfg()
      if cfg.unlockSkin or cfg.killNotifyMod then return true end
      return false
    end)
    safeHotfix(getPersonalButton, 'get_PersonalBtnId', function(self, ...)
      local cfg = getCfg()
      if cfg.unlockSkin or cfg.killNotifyMod then
        return tonumber(self and self.m_personalBtnId) or 1
      end
      return 0
    end)

    -- 10. Soldier Skin (PlayerBase)
    local function getPlayerBase()
      return (CS.Assets and CS.Assets.Scripts and CS.Assets.Scripts.GameLogic and CS.Assets.Scripts.GameLogic.GameKernal and CS.Assets.Scripts.GameLogic.GameKernal.PlayerBase)
        or (CS.Assets and CS.Assets.Scripts and CS.Assets.Scripts.GameSystem and CS.Assets.Scripts.GameSystem.PlayerBase)
        or CS.PlayerBase
    end
    safeHotfix(getPlayerBase, 'GetUsingSoldierSkinId', function(self, ...)
      local cfg = getCfg()
      if cfg.soldierSkinOn and tonumber(cfg.soldierSkinId) and tonumber(cfg.soldierSkinId) > 0 then
        return tonumber(cfg.soldierSkinId)
      end
      return 0
    end)
    safeHotfix(getPlayerBase, 'UpdateUsingSoldierSkin', function(self, skinId, ...)
      local cfg = getCfg()
      pcall(function()
        if cfg.soldierSkinOn and tonumber(cfg.soldierSkinId) and tonumber(cfg.soldierSkinId) > 0 then
          if self ~= nil then self.UsingSoldierSkinId = tonumber(cfg.soldierSkinId) end
        end
      end)
    end)

    -- 11. SettlementSystem hide-skin-at-end + OrigSkinMatch restore
    local function getSettlementSys()
      return CS.Assets and CS.Assets.Scripts and CS.Assets.Scripts.GameSystem and CS.Assets.Scripts.GameSystem.SettlementSystem
    end
    local function onSettlementHook(self, ...)
      if getCfg().hideSettleSkin then
        ZORO_WORLD.restoreOrigSkinMatch()
      end
    end
    safeHotfix(getSettlementSys, 'ShowSettlement', onSettlementHook)
    safeHotfix(getSettlementSys, 'EnterSettlement', onSettlementHook)
    safeHotfix(getSettlementSys, 'OnBattleResult', onSettlementHook)
  end
end
