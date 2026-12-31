local function _eX(_eY)
  if not _c.session or _C.aim == 0 or _C.aimLive == 0 then
    return
  end
  if _eY < _d0 and _eY >= _d0 - 3.0 then
    return
  end
  _d0 = _eY + 1.50
  local _eZ = _eE()
  if _eZ and _eZ ~= _c_ then
    _c_ = _eZ
    _at.aimActiveSlot = 0
    _at.aimAutoRange = 0
    _dl(_eZ, 0)
    if _at.resetAimHookRetry then
      _at.resetAimHookRetry()
    end
  elseif not _eZ and _c_ == -1 then
    _c_ = 0
    _dl(0)
  end
end
function _at.resetAimHookRetry()
  local _e_ = _at.aim230Hook
  local _f0 = (_e_ and _e_.slots and _e_.slots[230] ~= nil and _e_.slots[232] ~= nil and _e_.slots[234] ~= nil)
  if not _f0 then
    _at.aim230Tries = 0
    _at.nextAim230Try = 0
  end
end
function _at.syncAimPref()
  local _f1 = _c.session ~= nil and _at._vOk == true and _C.aim ~= 0 and _C.aimLive ~= 0
  local _f2 = _f1 and 1 or 0
  local _f3 = _d5()
  local _f4 = _f1 and _f3 or 0
  local _f5 = (_f1 and _f3 ~= 0) and 1 or 0
  local _f6 = (_C.aimNoSight ~= 0) and 1 or 0
  local _f7 = _f1 and _f6 or 0
  local _f8 = _C.aimTargetMode
  if type(_f8) ~= 'number' or _f8 < 0 or _f8 > 3 then
    _f8 = 3
  end
  local _f9 = false
  local _fa = false
  if _b.PlayerPrefs.GetInt('iFix.AIM.Enabled.v1', -1) ~= _f2 then
    _b.PlayerPrefs.SetInt('iFix.AIM.Enabled.v1', _f2)
    _f9 = true
    if _f1 then
      _fa = true
    end
  end
  if _b.PlayerPrefs.GetInt('iFix.AIM.DrawMode.v1', -1) ~= _f4 then
    _b.PlayerPrefs.SetInt('iFix.AIM.DrawMode.v1', _f4)
    _f9 = true
  end
  if _b.PlayerPrefs.GetInt('iFix.AIM.Lines.v1', -1) ~= _f5 then
    _b.PlayerPrefs.SetInt('iFix.AIM.Lines.v1', _f5)
    _f9 = true
  end
  if _b.PlayerPrefs.GetInt('iFix.AIM.NoSight.v1', -1) ~= _f7 then
    _b.PlayerPrefs.SetInt('iFix.AIM.NoSight.v1', _f7)
    _f9 = true
  end
  if _b.PlayerPrefs.GetInt('iFix.AIM.TargetMode.v1', -1) ~= _f8 then
    _b.PlayerPrefs.SetInt('iFix.AIM.TargetMode.v1', _f8)
    _f9 = true
  end
  if _f1 and (_fa or _b.PlayerPrefs.GetInt('iFix.AIM.SkillMask.v1', -1) <= 0) then
    local _fb = _eE() or 0
    _c_ = (_fb > 0) and _fb or -1
    _d0 = 0
    _at.aimActiveSlot = 0
    _dl(_fb, 0)
    _at.resetAimHookRetry()
    _f9 = true
  end
  if _f9 then
    _b.PlayerPrefs.Save()
  end
end
function _at.bumpHeroRevision()
  local _fc = (tonumber(_b.PlayerPrefs.GetInt('HM_HERO_MENU_V1.meo_sync_rev', 0)) or 0) + 1
  if _fc > 2000000000 then
    _fc = 1
  end
  _b.PlayerPrefs.SetInt('HM_HERO_MENU_V1.meo_sync_rev', _fc)
end
function _at.clearDisabledHeroPrefs(_fd)
  local _fe = _fd or _at.heroTabFailed or not _c.session or _at._vOk == false
  local _ff = _at.v7cfg
  local _fg = false
  if (_fe or not _ff or _ff.dirak ~= 1) and _b.PlayerPrefs.GetInt('HM_HERO_MENU_V1.dirak306_on', 0) ~= 0 then
    _b.PlayerPrefs.SetInt('HM_HERO_MENU_V1.dirak306_on', 0)
    _fg = true
  end
  if (_fe or _C.edras ~= 1 or _C.edrasLive ~= 1) and _b.PlayerPrefs.GetInt('HM_HERO_MENU_V1.edras315_on', 0) ~= 0 then
    _b.PlayerPrefs.SetInt('HM_HERO_MENU_V1.edras315_on', 0)
    _fg = true
  end
  if _fe then
    local _fh = {
      'HM_HERO_MENU_V1.elsu_on',
      'HM_HERO_MENU_V1.preyta_on',
      'HM_HERO_MENU_V1.ilumia_c3',
      'HM_HERO_MENU_V1.tulen_c3'
    }
    for _fi = 1, 4 do
      if _b.PlayerPrefs.GetInt(_fh[_fi], 0) ~= 0 then
        _b.PlayerPrefs.SetInt(_fh[_fi], 0)
        _fg = true
      end
    end
  end
  if _fg then
    _at.bumpHeroRevision()
    _b.PlayerPrefs.Save()
  end
end
local function _fj()
  pcall(_at.clearDisabledHeroPrefs, true)
  pcall(function ()
    _b.PlayerPrefs.SetInt('__ifxEnemyEspEnabledV1', 0)
    _b.PlayerPrefs.SetFloat('vitvang.SlimR6.ESPLease', 0)
    _b.PlayerPrefs.SetInt('vitduck.Profile.Enabled.R24', 0)
    _b.PlayerPrefs.SetInt('vitduck.QuickEquip.Enabled.R33', 0)
    _b.PlayerPrefs.SetInt('iFix.ESP.Enabled.v1', 0)
    _b.PlayerPrefs.SetInt('iFix.ShowCD.Enabled.v1', 0)
    _b.PlayerPrefs.SetInt('iFix.ESP.Monster.v1', 0)
    _b.PlayerPrefs.SetInt('vitduck.FullSkin.Enabled.R28', 0)
    if rawget(_G, '__LWS_NATIVE_V534') == true then
      _b.PlayerPrefs.SetInt('LWS2K6.Skin.Enabled', 0)
      _b.PlayerPrefs.SetInt('LWS2K6.Profile.Enabled', 0)
      _b.PlayerPrefs.SetInt('LWS2K6.Qe.Enabled', 0)
      _b.PlayerPrefs.SetFloat('LWS2K6.Esp.NLease', 0)
      _b.PlayerPrefs.SetFloat('LWS2K6.Cam.Lease', 0)
    end
    _b.PlayerPrefs.SetInt('UnlockEvo5', 0)
    _b.PlayerPrefs.SetInt('iFix.Banner.v1', 0)
    _b.PlayerPrefs.SetInt('iFix.AIM.Enabled.v1', 0)
    _b.PlayerPrefs.SetInt('iFix.AIM.DrawMode.v1', 0)
    _b.PlayerPrefs.SetInt('iFix.AIM.Lines.v1', 0)
    _b.PlayerPrefs.SetInt('iFix.AIM.NoSight.v1', 0)
    _b.PlayerPrefs.SetInt('__beeAutoFloV1', 0)
    _b.PlayerPrefs.SetInt('__beeAutoFloPveV1', 0)
    _b.PlayerPrefs.SetInt('__beeFloCastActive', 0)
    pcall(_at.syncAimFreeIndicator, false, nil, false)
    if _ap and _ap.clear then
      _ap.clear()
    end
    if _at.meoHeroAuto and _at.meoHeroAuto.clear then
      _at.meoHeroAuto.clear()
    end
    if _ar then
      _ar.reset()
    end
    if _at.meoFlo then
      _at.meoFlo.reset()
    end
    if _at.meoBugSkill and _at.meoBugSkill.reset then
      _at.meoBugSkill.reset()
    end
    _b.PlayerPrefs.SetInt('iFix.SkinUnlock.Enabled.v1', 0)
    _b.PlayerPrefs.SetInt('iFix.PersonalBtn.Enabled.v1', 0)
    _c7()
    _aP()
    _b1()
    _b2()
    _b3()
    _at.updateFloOrbVisual()
    _b.PlayerPrefs.SetInt('iFix.AutoBP.Enabled.v1', 0)
    _b.PlayerPrefs.SetInt('iFix.AutoSmite.Enabled.v1', 0)
    _b.PlayerPrefs.SetInt('iFix.AutoIce.Enabled.v1', 0)
    _b.PlayerPrefs.SetFloat('__ifxChatCameraV1', 1.0)
    _b.PlayerPrefs.SetFloat('iFix.Camera.Zoom.v1', 1.0)
    _b.PlayerPrefs.Save()
  end)
end
local function _fk()
  _c3()
  _bo()
  pcall(function ()
    _C.hackMap = _b.PlayerPrefs.GetInt(_B.hackMap, 1) ~= 0 and 1 or 0
    _C.showCd = 0
    _C.ttsScout = _b.PlayerPrefs.GetInt(_B.ttsScout, 0) ~= 0 and 1 or 0
    _C.quickEquip = _b.PlayerPrefs.GetInt(_B.quickEquip, 0) ~= 0 and 1 or 0
    _C.bdTurbo = _b.PlayerPrefs.GetInt(_af, 1) ~= 0 and 1 or 0
    local _fl = _b.PlayerPrefs.GetInt(_ac, 3)
    if _fl < 0 or _fl > 3 then
      _fl = 3
    end
    _C.aimTargetMode = _fl
    local _fm = _b.PlayerPrefs.GetInt(_ad, 2)
    if _fm < 0 or _fm > 2 then
      _fm = 2
    end
    _C.aimDrawMode = _fm
    local _fn = _b.PlayerPrefs.GetInt(_ae, 1)
    if _fn < 0 or _fn > 2 then
      _fn = 1
    end
    _C.aimLeadMode = _fn
    _C.aimNoSight = _b.PlayerPrefs.GetInt(_at.aimNoSightPref, 0) ~= 0 and 1 or 0
    _at.bugSkill = _b.PlayerPrefs.GetInt(_at.bugSkillPref, 0) ~= 0 and 1 or 0
    _C.edras = (_b.PlayerPrefs.GetInt(_ag, 0) ~= 0 or _b.PlayerPrefs.GetInt('LWS2K6.V7.Edras.v1', 0) ~= 0) and 1 or 0
    _at.floV1 = _b.PlayerPrefs.GetInt(_at.floPref, 0) ~= 0 and 1 or 0
    _at.floLive = _b.PlayerPrefs.GetInt(_at.floLivePref, 1) ~= 0 and 1 or 0
    _at.floPve = _b.PlayerPrefs.GetInt(_at.floPvePref, 0) ~= 0 and 1 or 0
    _at.floMode = (_b.PlayerPrefs.GetInt(_at.floModePref, 1) == 2) and 2 or 1
    for _fo, _fp in pairs(_at.espPrefs) do
      local _fq = (_fo == 'bossBuffOnly' or _fo == 'soldierMm' or _fo == 'soldier3d') and 0 or 1
      _at.espSub[_fo] = _b.PlayerPrefs.GetInt(_fp, _fq) ~= 0 and 1 or 0
    end
    pcall(_b.PlayerPrefs.SetInt, 'LWS2K6.ESP.SoldierMm.v2', 0)
    _at.syncEsp()
    _C.unlockSkin = _b.PlayerPrefs.GetInt(_B.unlockSkin, 0) ~= 0 and 1 or 0
    _C.aim = _b.PlayerPrefs.GetInt(_B.aim, 0) ~= 0 and 1 or 0
    _C.autoSkill = _b.PlayerPrefs.GetInt(_B.autoSkill, 0) ~= 0 and 1 or 0
    _C.checkProfile = _b.PlayerPrefs.GetInt(_B.checkProfile, 0) ~= 0 and 1 or 0
    _C.smiteLive = (_C.autoSkill ~= 0) and 1 or (_b.PlayerPrefs.GetInt(_a2, 1) ~= 0 and 1 or 0)
    if _C.autoSkill ~= 0 and _b.PlayerPrefs.GetInt(_a2, 1) == 0 then
      _b.PlayerPrefs.SetInt(_a2, 1)
    end
    _C.bdLive = _b.PlayerPrefs.GetInt(_a5, 1) ~= 0 and 1 or 0
    _C.aimLive = _b.PlayerPrefs.GetInt(_a8, 1) ~= 0 and 1 or 0
    _C.edrasLive = _b.PlayerPrefs.GetInt(_ab, 1) ~= 0 and 1 or 0
    local _fr = _b.PlayerPrefs.GetInt(_B.zoomIdx, 1)
    if _fr < 1 or _fr > #_A then
      _fr = 1
    end
    _C.zoomIdx = _fr
    local _fs = _b.PlayerPrefs.GetFloat(_B.zoomVal, -1)
    if not _fs or _fs ~= _fs or _fs < 1.0 then
      _fs = _A[_fr] or 1.0
    end
    _fs = math.floor(math.max(1.0, math.min(3.0, _fs)) * 10 + 0.5) / 10
    _C.zoomVal = _fs
    _bo()
  end)
end
local function _ft(_fu)
  local _fv = 2166136261
  for _fw = 1, #_fu do
    _fv = ((_fv ~ _fu:byte(_fw)) * 16777619) & 0xFFFFFFFF
  end
  return _fv
end
local function _fx()
  return tonumber(CS.System.DateTimeOffset.UtcNow:ToUnixTimeSeconds())
end
local function _fy(_fz, _fA)
  if true then
    return true
  end
  local _fB = (not _at._vWmDone) and _ap ~= nil and _aq ~= nil and _ar ~= nil and _as ~= nil
  if (not _fA) and (not _fB) and _fz and _fz < (_at._vNextChk or 0) and _fz >= (_at._vNextChk or 0) - 120.0 then
    return _at._vOk ~= false
  end
  if _fz then
    _at._vNextChk = _fz + 60.0
  end
  local _fC, _fD, _fE = tonumber(_at._vExp) or 0, tonumber(_at._vIss) or 0, tonumber(_at._vChk) or -1
  local _fF, _fG = math.floor(_fC), math.floor(_fD)
  local _fH = (_fF > 1700000000) and (_fG > 1700000000) and ((((_fF ~ 0x5A3C7E19) & 0xFFFFFFFF) + ((_fG ~ 0x3C5A197E) & 0xFFFFFFFF)) == _fE)
  if not _fH then
    _at._vOk = false
    return false
  end
  local _fI = _c.session
  if _fI == nil then
    return false
  end
  local _fJ = tonumber(_at._vDevSig) or 0
  if _fJ > 0 then
    local _fK = type(_fI) == 'table' and tostring(_fI.hwid or ''):gsub('^%s+', ''):gsub('%s+$', '') or ''
    if #_fK < 6 or _ft(_fK .. '|' .. tostring(_at._texHash or '')) ~= _fJ then
      _at._vOk = false
      return false
    end
  end
  if _fB then
    local _fL = tonumber(_at._vWmCrc) or -1
    local _fM, _fN = pcall(function ()
      return _ft(tostring(_at._texHash or '') .. '|' .. tostring(_ap.atlasTag or '') .. '|' .. table.concat(_ar._cL, ',') .. '|' .. table.concat(_ap._eLut, ',') .. '|' .. table.concat(_aq._qS, ',') .. '|' .. tostring(_as._sT or '') .. '|' .. string.format('%d', _fF) .. '|' .. string.format('%d', _fG))
    end)
    _at._vWmDone = true
    if (not _fM) or _fN ~= _fL then
      _at._vOk = false
      return false
    end
  end
  local _fO = 0
  local _fP, _fQ = pcall(_fx)
  if _fP and _fQ and _fQ > 1700000000 then
    _fO = _fQ
  else
    local _fR, _fS = pcall(os.time)
    if _fR and _fS and _fS > 1700000000 then
      _fO = _fS
    end
  end
  if _fO > 0 and (_fO > _fF or _fO < (_fG - 14400)) then
    _at._vOk = false
    return false
  end
  if _at._vOk == false then
    return false
  end
  _at._vOk = true
  return true
end
function _at.syncCheckProfileHook(_fT, _fU)
  local _fV = _at.v7ProfFix
  if not _fV then
    _fV = {
      init = false,
      nextTry = 0,
      nextProfChk = 0,
      nextEnforce = 0,
      nextUiBtn = 0,
      tries = 0,
      idHost = -1,
      idAlly = -1,
      idBp = -1,
      idPs = -1,
      fArr = nil,
      origHost = nil,
      origAlly = nil,
      origBp = nil,
      origPs = nil,
      suppressed = false,
      pickBtns = {}
    }
    _at.v7ProfFix = _fV
  end
  local _fW = _fU or (tonumber(_b.Time.realtimeSinceStartup) or 0)
  if _fT then
    if _fV.suppressed and _fV.fArr and (_fV.idHost >= 0 or _fV.idAlly >= 0 or _fV.idBp >= 0 or _fV.idPs >= 0) then
      pcall(function ()
        local _fX = _fV.fArr:GetValue(nil)
        if not _fX then
          return
        end
        local _fY = tonumber(_fX.Length) or 0
        if _fV.idHost >= 0 and _fV.idHost < _fY and _fV.origHost ~= nil and _fX:GetValue(_fV.idHost) == nil then
          _fX:SetValue(_fV.origHost, _fV.idHost)
        end
        if _fV.idAlly >= 0 and _fV.idAlly < _fY and _fV.origAlly ~= nil and _fX:GetValue(_fV.idAlly) == nil then
          _fX:SetValue(_fV.origAlly, _fV.idAlly)
        end
        if _fV.idBp >= 0 and _fV.idBp < _fY and _fV.origBp ~= nil and _fX:GetValue(_fV.idBp) == nil then
          _fX:SetValue(_fV.origBp, _fV.idBp)
        end
        if _fV.idPs >= 0 and _fV.idPs < _fY and _fV.origPs ~= nil and _fX:GetValue(_fV.idPs) == nil then
          _fX:SetValue(_fV.origPs, _fV.idPs)
        end
        _fV.suppressed = false
      end)
    end
    if type(_fV.pickBtns) == 'table' and #_fV.pickBtns > 0 then
      pcall(function ()
        for _fZ = 1, #_fV.pickBtns do
          local _f_ = _fV.pickBtns[_fZ]
          if _f_ ~= nil and not _f_:Equals(nil) then
            _f_:SetActive(true)
          end
        end
        _fV.pickBtns = {}
      end)
    end
    return
  end
  if not _fV.init and _fW >= (_fV.nextTry or 0) and (_fV.tries or 0) < 30 then
    _fV.tries = (_fV.tries or 0) + 1
    _fV.nextTry = _fW + 1.5
    pcall(function ()
      local _g0 = typeof(CS.System.Reflection.BindingFlags)
      local _g1 = CS.System.Enum.ToObject(_g0, 56)
      local _g2 = CS.System.Enum.ToObject(_g0, 52)
      local _g3, _g4 = pcall(function ()
        return typeof(CS.IFix.ILFixDynamicMethodWrapper)
      end)
      if not (_g3 and _g4) then
        _g4 = CS.System.Type.GetType('IFix.ILFixDynamicMethodWrapper, Project_d') or CS.System.Type.GetType('IFix.ILFixDynamicMethodWrapper, Assembly-CSharp')
      end
      if not _g4 then
        return
      end
      local _g5 = _g4:GetField('wrapperArray', _g1)
      if not _g5 then
        return
      end
      _fV.fArr = _g5
      local _g6 = CS.System.Type.GetType('IFix.IDMAP1, Project_d') or CS.System.Type.GetType('IFix.IDMAP1, Assembly-CSharp')
      local _g7 = CS.System.Convert
      local function _g8(_g9)
        if not _g9 then
          return -1
        end
        local _ga, _gb = pcall(function ()
          return _g9:GetValue(nil)
        end)
        if not _ga or _gb == nil then
          return -1
        end
        local _gc, _gd = pcall(function ()
          return _g7.ToInt32(_gb)
        end)
        return (_gc and tonumber(_gd)) or tonumber(_gb) or -1
      end
      if _g6 then
        if _fV.idHost < 0 then
          _fV.idHost = _g8(_g6:GetField('Assets-Scripts-GameSystem-CPlayerProfile-get_IsHostProfile0', _g1))
        end
        if _fV.idAlly < 0 then
          _fV.idAlly = _g8(_g6:GetField('Assets-Scripts-GameSystem-CHeroSelectBaseSystem-ShowAllyInfo0', _g1))
        end
        if _fV.idBp < 0 then
          _fV.idBp = _g8(_g6:GetField('Assets-Scripts-GameSystem-BanPickPlayerItemView-SetHeroIconAndName0', _g1))
        end
        if _fV.idPs < 0 then
          _fV.idPs = _g8(_g6:GetField('Assets-Scripts-GameSystem-PlayerSelectHeroItemView-SetPatEventScriptClickEvent0', _g1))
        end
      end
      if _fV.idHost < 0 or _fV.idAlly < 0 or _fV.idBp < 0 or _fV.idPs < 0 then
        local _ge = _g4:GetField('methodId', _g2)
        local _gf = _g5:GetValue(nil)
        if _ge and _gf then
          local _gg = tonumber(_gf.Length) or 0
          for _gh = 0, _gg - 1 do
            local _gi = _gf:GetValue(_gh)
            if _gi ~= nil then
              local _gj, _gk = pcall(function ()
                return _g7.ToInt32(_ge:GetValue(_gi))
              end)
              local _gl = (_gj and tonumber(_gk)) or tonumber(_ge:GetValue(_gi)) or -1
              if _gl == 487 and _fV.idHost < 0 then
                _fV.idHost = _gh
              elseif _gl == 491 and _fV.idAlly < 0 then
                _fV.idAlly = _gh
              elseif _gl == 495 and _fV.idBp < 0 then
                _fV.idBp = _gh
              elseif _gl == 496 and _fV.idPs < 0 then
                _fV.idPs = _gh
              end
              if _fV.idHost >= 0 and _fV.idAlly >= 0 and _fV.idBp >= 0 and _fV.idPs >= 0 then
                break
              end
            end
          end
        end
      end
      if _fV.idHost >= 0 and _fV.idAlly >= 0 and _fV.idBp >= 0 and _fV.idPs >= 0 then
        _fV.init = true
      end
    end)
  end
  if _fW >= (_fV.nextUiBtn or 0) or _fW < (_fV.nextUiBtn or 0) - 30.0 then
    local _gm = CS and CS.Assets and CS.Assets.Scripts and CS.Assets.Scripts.GameSystem and CS.Assets.Scripts.GameSystem.CHeroSelectBaseSystem
    local _gn = (_gm ~= nil and _gm.instance ~= nil and _gm.instance.m_isInHeroSelectState == true)
    _fV.nextUiBtn = _fW + (_gn and 0.25 or 1.5)
    if _gn then
      pcall(function ()
        if type(_fV.pickBtns) ~= 'table' then
          _fV.pickBtns = {}
        end
        for _go = 1, 12 do
          local _gp = _b.GameObject.Find('__HM_PICK103')
          if not _gp then
            break
          end
          _fV.pickBtns[#_fV.pickBtns + 1] = _gp
          _gp:SetActive(false)
        end
      end)
    end
  end
  if _fU ~= nil and _fW < (_fV.nextEnforce or 0) and _fW >= (_fV.nextEnforce or 0) - 30.0 then
    return
  end
  if _fV.fArr and (_fV.idHost >= 0 or _fV.idAlly >= 0 or _fV.idBp >= 0 or _fV.idPs >= 0) then
    _fV.nextEnforce = _fW + 1.0
    pcall(function ()
      local _gq = _fV.fArr:GetValue(nil)
      if not _gq then
        return
      end
      local _gr = tonumber(_gq.Length) or 0
      if _fV.idHost >= 0 and _fV.idHost < _gr then
        local _gs = _gq:GetValue(_fV.idHost)
        if _gs ~= nil then
          if _fV.origHost == nil then
            _fV.origHost = _gs
          end
          _gq:SetValue(nil, _fV.idHost)
        end
      end
      if _fV.idAlly >= 0 and _fV.idAlly < _gr then
        local _gt = _gq:GetValue(_fV.idAlly)
        if _gt ~= nil then
          if _fV.origAlly == nil then
            _fV.origAlly = _gt
          end
          _gq:SetValue(nil, _fV.idAlly)
        end
      end
      if _fV.idBp >= 0 and _fV.idBp < _gr then
        local _gu = _gq:GetValue(_fV.idBp)
        if _gu ~= nil then
          if _fV.origBp == nil then
            _fV.origBp = _gu
          end
          _gq:SetValue(nil, _fV.idBp)
        end
      end
      if _fV.idPs >= 0 and _fV.idPs < _gr then
        local _gv = _gq:GetValue(_fV.idPs)
        if _gv ~= nil then
          if _fV.origPs == nil then
            _fV.origPs = _gv
          end
          _gq:SetValue(nil, _fV.idPs)
        end
      end
      _fV.suppressed = true
    end)
  end
end local function _gw()
  if (not _c.session) or (not _fy(tonumber(_b.Time.realtimeSinceStartup) or 0, true)) then
    _fj()
    return
  end
  pcall(function ()
    if _ap and _ap.suppressLegacy then
      pcall(_ap.suppressLegacy, tonumber(_b.Time.realtimeSinceStartup) or 0)
    end
    _b.PlayerPrefs.SetInt(_B.hackMap, _C.hackMap)
    _b.PlayerPrefs.SetInt(_B.showCd, _C.showCd)
    _b.PlayerPrefs.SetInt(_B.ttsScout, _C.ttsScout)
    _b.PlayerPrefs.SetInt(_B.quickEquip, _C.quickEquip)
    _b.PlayerPrefs.SetInt(_af, _C.bdTurbo)
    _b.PlayerPrefs.SetInt(_ac, _C.aimTargetMode)
    _b.PlayerPrefs.SetInt(_ad, _C.aimDrawMode)
    _b.PlayerPrefs.SetInt(_ae, _C.aimLeadMode)
    _b.PlayerPrefs.SetInt(_at.aimNoSightPref, _C.aimNoSight)
    _b.PlayerPrefs.SetInt(_at.bugSkillPref, _at.bugSkill)
    _b.PlayerPrefs.SetInt(_ag, _C.edras)
    _b.PlayerPrefs.SetInt(_at.floPref, _at.floV1)
    _b.PlayerPrefs.SetInt(_at.floLivePref, _at.floLive)
    _b.PlayerPrefs.SetInt(_at.floPvePref, _at.floPve)
    _b.PlayerPrefs.SetInt(_at.floModePref, _at.floMode)
    _b.PlayerPrefs.SetInt(_B.unlockSkin, _C.unlockSkin)
    _b.PlayerPrefs.SetInt(_B.aim, _C.aim)
    _b.PlayerPrefs.SetInt(_B.autoSkill, _C.autoSkill)
    _b.PlayerPrefs.SetInt(_B.checkProfile, _C.checkProfile)
    _b.PlayerPrefs.SetInt(_B.zoomIdx, _C.zoomIdx)
    _b.PlayerPrefs.SetInt('__ifxEnemyEspEnabledV1', 0)
    _b.PlayerPrefs.SetFloat('vitvang.SlimR6.ESPLease', 0)
    _b.PlayerPrefs.SetInt('vitduck.Profile.Enabled.R24', _C.checkProfile)
    _at.syncCheckProfileHook(_C.checkProfile ~= 0)
    if rawget(_G, '__LWS_NATIVE_V534') == true then
      _b.PlayerPrefs.SetInt('LWS2K6.Profile.Enabled', _C.checkProfile)
    end
    _b.PlayerPrefs.SetInt('iFix.ESP.Enabled.v1', _C.hackMap)
    _b.PlayerPrefs.SetInt('iFix.ESP.Monster.v1', 0)
    _b.PlayerPrefs.SetInt('iFix.ShowCD.Enabled.v1', 0)
    _b.PlayerPrefs.SetInt('vitduck.FullSkin.Enabled.R28', _C.unlockSkin)
    _b.PlayerPrefs.SetInt('vitvang.MemoryR6M1.ExtrasAllowed', 1)
    if rawget(_G, '__LWS_NATIVE_V534') == true then
      _b.PlayerPrefs.SetInt('LWS2K6.Mem.ExtrasAllowed', 1)
    end
    if rawget(_G, '__LWS_NATIVE_V534') == true then
      _b.PlayerPrefs.SetInt('LWS2K6.Skin.Enabled', _C.unlockSkin)
      _b.PlayerPrefs.SetInt('LWS2K6.Qe.Enabled', (_C.quickEquip ~= 0 and _C.bdLive ~= 0) and 1 or 0)
      _b.PlayerPrefs.SetFloat('LWS2K6.Esp.NLease', 0)
    end
    _b.PlayerPrefs.SetInt('UnlockEvo5', _C.unlockSkin)
    _b.PlayerPrefs.SetInt('iFix.Banner.v1', _C.unlockSkin)
    local _gx = (_C.aim ~= 0 and _C.aimLive ~= 0)
    _b.PlayerPrefs.SetInt('iFix.AIM.Enabled.v1', _gx and 1 or 0)
    _d7(_gx)
    _b.PlayerPrefs.SetInt('iFix.AIM.TargetMode.v1', _C.aimTargetMode or 3)
    if _gx then
      local _gy = _eE() or 0
      _c_ = (_gy > 0) and _gy or -1
      _d0 = 0
      _at.aimActiveSlot = 0
      _at.aimAutoRange = 0
      _dl(_gy, 0)
    end
    local _gz = (_at._vOk ~= false and _at.floV1 ~= 0 and _at.floLive ~= 0)
    if _gx or _gz then
      _at.resetAimHookRetry()
    end
    pcall(_at.syncAimFreeIndicator, _gx, nil, _gz)
    _at.syncBeeFloPrefs()
    _b.PlayerPrefs.SetInt('iFix.AutoBP.Enabled.v1', _C.autoSkill)
    _b.PlayerPrefs.SetInt('iFix.AutoBP.Pct.v1', 16)
    _at.syncSmitePref()
    _b.PlayerPrefs.SetInt('iFix.AutoSmite.TargetMode.v1', 0)
    _b.PlayerPrefs.SetInt('iFix.AutoIce.Enabled.v1', _C.autoSkill)
    _b.PlayerPrefs.SetInt('iFix.AutoIce.Pct.v1', 15)
    local _gA = _C.zoomVal or _A[_C.zoomIdx] or 1.0
    _gA = math.floor(math.max(1.0, math.min(3.0, _gA)) * 10 + 0.5) / 10
    _C.zoomVal = _gA
    _b.PlayerPrefs.SetFloat(_B.zoomVal, _gA)
    _b.PlayerPrefs.SetFloat('__ifxChatCameraV1', _gA)
    _b.PlayerPrefs.SetFloat('iFix.Camera.Zoom.v1', _gA)
    local _gB = ('vitvang.MemoryR6M1.ExtrasAllowed'):sub(1, 19)
    _b.PlayerPrefs.SetInt(_gB .. 'AutoAllowed', 1)
    _b.PlayerPrefs.SetInt(_gB .. 'ESPAllowed', 1)
    _b.PlayerPrefs.SetInt('vitvang.MemoryR6M1.ExtrasAllowed', 1)
    _b.PlayerPrefs.SetInt(_gB .. 'SkinAllowed', 1)
    local _gC = tonumber(_b.Time.realtimeSinceStartup) or 0
    local _gD = (_C.autoSkill ~= 0) and (_gC + 0.75) or 0
    _b.PlayerPrefs.SetFloat('vitvang.AutoR6A2.Lease', _gD)
    if rawget(_G, '__LWS_NATIVE_V534') == true then
      _b.PlayerPrefs.SetFloat('LWS2K6.Auto.NLease', _gD)
    end
    _c7()
    _b.PlayerPrefs.Save()
    _at.syncEsp()
    if _ap and _C.hackMap == 0 and (_C.aim == 0 or _C.aimLive == 0 or (_d5() ~= 1 and _d5() ~= 2)) then
      _ap.clear()
    end
    if _y and _y.refreshEspTabUI then
      _y.refreshEspTabUI()
    end
    _aP()
    _b1()
    _b2()
    _b3()
    _at.updateFloOrbVisual()
    _U(_gA)
  end)
end _fj() local function _gE()
  _c.nativeReady = true
end local function _gF()
  local _gG, _gH = pcall(function ()
    return _b.PlayerPrefs.GetString(_v, '')
  end)
  if not _gG or type(_gH) ~= 'string' or #_gH ~= 32 or not _gH:match('^%x+$') then
    local _gI, _gJ = pcall(function ()
      return _a.Guid.NewGuid():ToString('N'):lower()
    end)
    if _gI and type(_gJ) == 'string' and #_gJ == 32 then
      _gH = _gJ
    else
      local _gK, _gL = pcall(function ()
        return _b.SystemInfo.deviceUniqueIdentifier:lower():gsub('[^%x]', '')
      end)
      _gH = (_gK and type(_gL) == 'string' and #_gL >= 16) and (_gL .. string.rep('0', 32)):sub(1, 32) or string.rep('a', 32)
    end
    pcall(function ()
      _b.PlayerPrefs.SetString(_v, _gH)
      _b.PlayerPrefs.Save()
    end)
  end
  return _gH
end local function _gM()
  local _gN
  for _gO, _gP in ipairs({ 'LegacyRuntime.ttf', 'Arial.ttf' }) do
    local _gQ, _gR = pcall(_b.Resources.GetBuiltinResource, typeof(_b.Font), _gP)
    if _gQ and _gR then
      _gN = _gR
      break
    end
  end
  if not _gN then
    pcall(function ()
      local _gS = _b.Resources.FindObjectsOfTypeAll(typeof(_b.Font))
      if _gS and _gS.Length > 0 then
        _gN = _gS[0]
      end
    end)
  end
  return assert(_gN, 'Không tìm thấy phông chữ giao diện.')
end local _gT = {} local function _gU(_gV, _gW, _gX, _gY, _gZ)
  if _gT[_gV] then
    return _gT[_gV]
  end
  local _hf, _hg = pcall(function ()
    local _g_ = _b.Texture2D(_gW, _gX)
    local _h0, _h1, _h2 = _b.Color, _b.Vector2, _b.Rect
    local _h3 = _gY
    for _h4 = 0, _gX - 1 do
      local _h5 = _h4 + 0.5
      local _h6 = 0
      if _h5 < _h3 then
        _h6 = _h3 - _h5
      elseif _h5 > _gX - _h3 then
        _h6 = _h5 - (_gX - _h3)
      end
      for _h7 = 0, _gW - 1 do
        local _h8 = _h7 + 0.5
        local _h9 = 0
        if _h8 < _h3 then
          _h9 = _h3 - _h8
        elseif _h8 > _gW - _h3 then
          _h9 = _h8 - (_gW - _h3)
        end
        local _ha = math.sqrt(_h9 * _h9 + _h6 * _h6)
        local _hb = 1.0
        if _ha > _h3 + 0.6 then
          _hb = 0.0
        elseif _ha > _h3 - 0.6 then
          _hb = (_h3 + 0.6 - _ha) / 1.2
        end
        _g_:SetPixel(_h7, _h4, _h0(1, 1, 1, _hb))
      end
    end
    _g_:Apply()
    _b.Object.DontDestroyOnLoad(_g_)
    local _hc
    if _gZ and _gZ > 0 then
      local _hd, _he = pcall(function ()
        return _b.Sprite.Create(_g_, _h2(0, 0, _gW, _gX), _h1(0.5, 0.5), 100, 0, _b.SpriteMeshType.FullRect, _b.Vector4(_gZ, _gZ, _gZ, _gZ))
      end)
      if _hd and _he then
        _hc = _he
      end
    end
    if not _hc then
      _hc = _b.Sprite.Create(_g_, _h2(0, 0, _gW, _gX), _h1(0.5, 0.5))
    end
    _b.Object.DontDestroyOnLoad(_hc)
    return { sprite = _hc, sliced = (_gZ and _gZ > 0) }
  end)
  if _hf and _hg then
    _gT[_gV] = _hg
    return _hg
  end
  return nil
end
local function _hh(_hi, _hj, _hk, _hl, _hn, _ho)
  local _hq, _hr = _hn - _hk, _ho - _hl
  local _hs, _ht = _hi - _hk, _hj - _hl
  local _hu = _hs * _hq + _ht * _hr
  if _hu <= 0 then
    return math.sqrt(_hs * _hs + _ht * _ht)
  end
  local _hv = _hq * _hq + _hr * _hr
  if _hv <= _hu then
    local _hw, _hy = _hi - _hn, _hj - _ho
    return math.sqrt(_hw * _hw + _hy * _hy)
  end
  local _hA = _hu / _hv
  local _hB, _hC = _hi - (_hk + _hA * _hq), _hj - (_hl + _hA * _hr)
  return math.sqrt(_hB * _hB + _hC * _hC)
end
local function _hD(_hE, _hF, _hG, _hH, _hI, _hJ, _hK)
  if _gT[_hF] then
    return _gT[_hF]
  end
  local _i4, _i5 = pcall(function ()
    local _hL = _b.Texture2D(_hG, _hH)
    local _hM, _hN, _hO = _b.Color, _b.Vector2, _b.Rect
    for _hP = 0, _hH - 1 do
      local _hQ = _hP + 0.5
      local _hR = (_hP + 0.5) / _hH
      local _hS = 0
      if _hI and _hI > 0 then
        if _hQ < _hI then
          _hS = _hI - _hQ
        elseif _hQ > _hH - _hI then
          _hS = _hQ - (_hH - _hI)
        end
      end
      for _hT = 0, _hG - 1 do
        local _hU = _hT + 0.5
        local _hV = 0.0
        if _hE == 'mark' then
          local _hW = (_hT + 0.5) / _hG
          local _hX = math.min(_hh(_hW, _hR, 0.24, 0.50, 0.42, 0.30), _hh(_hW, _hR, 0.42, 0.30, 0.77, 0.70))
          _hV = math.max(0.0, math.min(1.0, (0.068 + 0.024 - _hX) / 0.048))
        else
          local _hY = 0
          if _hU < _hI then
            _hY = _hI - _hU
          elseif _hU > _hG - _hI then
            _hY = _hU - (_hG - _hI)
          end
          local _hZ = (_hY > 0 and _hS > 0) and (math.sqrt(_hY * _hY + _hS * _hS) - _hI) or (math.max(_hY, _hS) - _hI)
          if _hY == 0 and _hS == 0 then
            _hZ = -math.min(math.min(_hU, _hG - _hU), math.min(_hQ, _hH - _hQ))
          end
          local _h_ = math.max(0.0, math.min(1.0, (0.6 - _hZ) / 1.2))
          local _i0 = math.max(0.0, math.min(1.0, (-_hJ + 0.6 - _hZ) / 1.2))
          _hV = math.max(0.0, math.min(1.0, _h_ * (1.0 - _i0)))
        end
        _hL:SetPixel(_hT, _hP, _hM(1, 1, 1, _hV))
      end
    end
    _hL:Apply()
    _b.Object.DontDestroyOnLoad(_hL)
    local _i1
    if _hK and _hK > 0 then
      local _i2, _i3 = pcall(function ()
        return _b.Sprite.Create(_hL, _hO(0, 0, _hG, _hH), _hN(0.5, 0.5), 100, 0, _b.SpriteMeshType.FullRect, _b.Vector4(_hK, _hK, _hK, _hK))
      end)
      if _i2 and _i3 then
        _i1 = _i3
      end
    end
    if not _i1 then
      _i1 = _b.Sprite.Create(_hL, _hO(0, 0, _hG, _hH), _hN(0.5, 0.5))
    end
    _b.Object.DontDestroyOnLoad(_i1)
    return { sprite = _i1, sliced = (_hK and _hK > 0) }
  end)
  if _i4 and _i5 then
    _gT[_hF] = _i5
    return _i5
  end
  return nil
end local function _i6()
  return {
    card = _gU('card16', 48, 48, 14, 15),
    tile = _gU('tile12', 40, 40, 11, 12),
    pill = _gU('pill', 56, 28, 13.5, 14),
    circle = _gU('circle', 48, 48, 23.5, 0),
    chkBox = _gU('chkBox', 48, 48, 10, 12),
    chkRim = _hD('rim', 'chkRim', 48, 48, 10, 3.2, 12),
    chkMark = _hD('mark', 'chkMark', 48, 48, 0, 0, 0)
  }
end local function _i7(_i8, _i9)
  if not _i8 or not _i9 or not _i9.sprite then
    return
  end
  pcall(function ()
    _i8.sprite = _i9.sprite
    if _i9.sliced then
      _i8.type = _b.UI.Image.Type.Sliced
    end
  end)
end local function _ia(_ib, _ic, _id, _ie)
  pcall(function ()
    local _if = _ib:AddComponent(typeof(_b.UI.Shadow))
    _if.effectColor = _ic
    _if.effectDistance = _b.Vector2(_id or 0, _ie or -2)
  end)
end local _ig = { curX = -465, curY = 215, lastDragEndTime = 0 } local function _ih()
  pcall(function ()
    _ig.curX = _b.PlayerPrefs.GetFloat(_w, -465)
    _ig.curY = _b.PlayerPrefs.GetFloat(_x, 215)
  end)
end local function _ii()
  pcall(function ()
    _b.PlayerPrefs.SetFloat(_w, _ig.curX)
    _b.PlayerPrefs.SetFloat(_x, _ig.curY)
    _b.PlayerPrefs.Save()
  end)
end local function _ij(_ik, _il)
  local _im = CS.UnityEngine
  local _in = {
    cfg = {
      box = true,
      hpBar = true,
      hpText = true,
      skillCd = true,
      heroMm = true,
      jungle3d = true,
      soldierMm = false,
      soldier3d = false,
      jungleMm = true,
      enemyBar = true,
      bossBuffOnly = false,
    },
    enemyBarGo = nil,
    enemyBarRoot = nil,
    enemyBarSlots = {},
    enemyBarActive = false,
    nextEnemyBarPulse = 0,
    enemyRoster = {},
    _eLut = { 31895, 28374, 3274, 24776 },
    colJBoss = _im.Color(1.0, 0.78, 0.12, 1.0),
    colJBuff = _im.Color(0.22, 0.84, 1.0, 1.0),
    colJSmall = _im.Color(1.0, 0.36, 0.36, 1.0),
    colSoldierTxt = _im.Color(1.0, 0.78, 0.78, 1.0),
    soldierBarW = 42,
    colUltReady = _im.Color(0.14, 0.94, 0.24, 1.0),
    colUltCd = _im.Color(0.18, 0.22, 0.28, 0.92),
    colBarHp = _im.Color(0.32, 0.86, 1.0, 1.0),
    colDeadRim = _im.Color(0.36, 0.38, 0.44, 0.85),
    bossIds = {
      [7050] = true,
      [7051] = true,
      [70504] = true,
      [70514] = true
    },
    buffIds = {
      [7009] = true,
      [7010] = true,
      [7011] = true,
      [7012] = true,
      [7024] = true,
      [70092] = true,
      [70093] = true,
      [70094] = true,
      [547010] = true,
      [547011] = true,
      [34270009] = true,
      [34270010] = true,
      [34270011] = true,
      [34270012] = true,
      [34270024] = true,
      [34270030] = true,
      [34270031] = true,
      [34270092] = true,
      [34270093] = true
    },
    soldiers = {},
    mmDotRoot = nil,
    mmDots = {},
    mmDotsShown = 0,
    dotTex = nil,
    dotSprite = nil,
    aimLineRoot = nil,
    aimLine = nil,
    aimDot = nil,
    aimLineShown = false,
    hostRec = nil,
    nextHostScan = 0,
    disposed = false,
    root = nil,
    canvas = nil,
    boxRoot = nil,
    skillRoot = nil,
    font = nil,
    boxTex = nil,
    boxSprite = nil,
    ringTex = nil,
    ringSprite = nil,
    useSliced = false,
    views = {},
    skillViews = {},
    targets = {},
    maxViews = 48,
    nextRoster = 0,
    nextPulse = 0,
    nextMmDotPulse = 0,
    nextMiniCheck = 0,
    cachedIsMini = true,
    lastSafeW = -1,
    lastSafeH = -1,
    cachedSw = 0,
    cachedSh = 0,
    cachedSafeX = 0,
    nextLegacyCheck = 0,
    lastFrame = -1,
    lastPulseTime = nil,
    lastScale = -1,
    lastCamera = nil,
    cachedNear = 0.01,
    atlasTag = '1af63a30fb16ef37',
    shown = 0,
    skillsShown = 0,
    minimapShown = 0,
    busy = false,
    world = nil,
    source = nil,
    scale = 1,
    kinds = { 'heroes', 'jungle' },
    limits = { heroes = 5, jungle = 32 },
    minInterval = 0.015,
    heroBoxW = 46,
    heroBoxH = 74,
    heroAvatarDiam = 28,
    jungleBarW = 54,
    skillFootWorldY = 0.0,
    skillFootDropY = 14,
    skillFogGapY = 8,
    spriteCache = {},
    spriteCacheCount = 0,
    spriteQueue = {},
    spriteQueued = {},
    heroSpriteCache = {},
    heroSpriteQueue = {},
    heroSpriteQueued = {},
    nextSpriteLoad = 0,
  }
  local _io = _im.Color(1.0, 0.22, 0.28, 1.0)
  local _ip = _im.Color(0.02, 0.02, 0.02, 0.94)
  local _iq = _im.Color(0.20, 1.0, 0.25, 1.0)
  local _ir = _im.Color(1.0, 0.82, 0.10, 1.0)
  local _is = _im.Color(1.0, 0.18, 0.15, 1.0)
  local _it = _im.Color(1.0, 1.0, 1.0, 1.0)
  local _iu = _im.Color(0.42, 0.42, 0.46, 1.0)
  local _iv = _im.Color(0.16, 0.21, 0.28, 1.0)
  local _iw = _im.Color(0.16, 0.78, 0.44, 0.96)
  local _ix = _im.Color(0.24, 0.30, 0.40, 0.96)
  local _iy = _im.Color(0.86, 0.58, 0.16, 0.96)
  local _iz = _im.Color(0.02, 0.03, 0.05, 0.68)
  local _iA = _im.Color(1.0, 0.78, 0.30, 1.0)
  local _iB = _im.Color(0.16, 1.0, 0.46, 0.90)
  local _iC = _im.Color(1.0, 0.72, 0.16, 0.90)
  local _iD = 64
  local _iE = 32
  local _iF = {
    [2] = true,
    [5] = true,
    [6] = true,
    [7] = true,
    [8] = true,
    [9] = true,
    [10] = true,
    [11] = true,
    [12] = true,
    [16] = true,
    [17] = true,
  }
  local _iG = math.abs
  local _iH = math.ceil
  local _iI = math.exp
  local _iJ = math.floor
  local _iK = math.max
  local _iL = math.min
  local _iM = math.sqrt
  local _iN = math.atan2 or math.atan
  local _iO = 57.29577951308232
  local _iP = math.huge
  local _iQ = tostring
  local _iR = tonumber
  local function _iS(_iT, _iU)
    return _iT[_iU](_iT)
  end
  local function _iV(_iW, _iX, _iY)
    return _iW[_iX](_iW, _iY)
  end
  local function _iZ(_i_, _j0, _j1, _j2)
    return _i_[_j0](_i_, _j1, _j2)
  end
  local function _j3(_j4)
    return _j4:ToInt()
  end
  local function _j5(_j6)
    return _j6:Equals(nil)
  end
  local function _j7(_j8, _j9)
    return _j8:get_Item(_j9)
  end
  local function _ja(_jb)
    return CS.Kyrios.Actor.VActorHelper.GetActorLinker(_jb)
  end
  _in._tv3 = _im.Vector3(0, 0, 0)
  _in._tv2 = _im.Vector2(0, 0)
  _in._v3m = pcall(function ()
    _in._tv3.x = 1
    _in._tv3.y = 2
    _in._tv3.z = 3
  end) and _in._tv3.x == 1
  _in._v2m = pcall(function ()
    _in._tv2.x = 1
    _in._tv2.y = 2
  end) and _in._tv2.x == 1
  local function _jc(_jd, _je, _jf)
    if _in._v3m then
      local _jg = _in._tv3
      _jg.x, _jg.y, _jg.z = _jd, _je, _jf
      return _jg
    end
    return _im.Vector3(_jd, _je, _jf)
  end
  local function _jh(_ji, _jj)
    if _in._v2m then
      local _jk = _in._tv2
      _jk.x, _jk.y = _ji, _jj
      return _jk
    end
    return _im.Vector2(_ji, _jj)
  end
  local function _jl(_jm, _jn, _jo, _jp)
    return _jm:WorldToScreenPoint(_jc(_jn, _jo, _jp))
  end
  local function _jq(_jr, _js)
    _jr:SetActive(_js)
  end
  local function _jt(_ju, _jv)
    return _ju:GetSkillSlot(_jv)
  end
  local function _jw(_jx, _jy, _jz, _jA)
    return _jx.Set3DUIWorldPos_ByScreenPoint(_jc(_jy, _jz, _jA), true)
  end
  local function _jC(_jD, _jE, _jG, _jH)
    return _jD.Set3DUIWorldPos_ByScreenPoint(_jc(_jE, _jG, _jH), true, 0, 0)
  end
  local function _jI(_jJ, _jK, _jL, _jM, _jN)
    return _jJ.Set3DUIWorldPos_ByScreenPoint(_jc(_jK, _jL, _jM), _jN, 0, 0)
  end
  local function _jO(_jP)
    if not _jP or _jP <= 0 then
      return ''
    end
    if _jP >= 1000 then
      return string.format('%.1fk', _jP / 1000)
    end
    return _iQ(_iJ(_jP + 0.5))
  end
  local function _jQ(_jR, _jT)
    _jR.position = _jT
  end
  local function _jU(_jV, _jW)
    _jV:UpdateMiniMapHeroHpValue(_jW)
  end
  local _jX, _jY = {}, 0
  local function _jZ(_j_, _k3)
    local _k4 = _j_:GetType()
    local _k5 = _iQ(_k4.FullName) .. ':' .. _k3
    local _k6 = _jX[_k5]
    if _k6 == nil then
      local _k7 = _k4
      for _k8 = 1, 8 do
        if not _k7 then
          break
        end
        local _k9 = _k7:GetField(_k3, 52)
        if _k9 then
          _k6 = { field = _k9 }
          break
        end
        local _ka = _k7:GetProperty(_k3, 52)
        if _ka then
          _k6 = { property = _ka }
          break
        end
        _k7 = _k7.BaseType
      end
      if _jY >= 64 then
        _jX = {}
        _jY = 0
      end
      _jX[_k5] = _k6 or false
      _jY = _jY + 1
    end
    if _k6 and _k6.field then
      return _k6.field:GetValue(_j_)
    end
    if _k6 and _k6.property then
      return _k6.property:GetValue(_j_, nil)
    end
  end
  local function _kb(_kc, _kd)
    if _kc == nil then
      return nil
    end
    local _ke, _kf = pcall(_e, _kc, _kd)
    if _ke and _kf ~= nil then
      return _kf
    end
    if type(_kd) ~= 'string' then
      return nil
    end
    local _kg, _kh = pcall(_jZ, _kc, _kd)
    if _kg then
      return _kh
    end
  end
  local function _ki(_kj, _kk)
    if _kj == nil then
      return nil
    end
    local _kl, _km = pcall(_e, _kj, _kk)
    if _kl then
      return _km
    end
  end
  local function _kn(_ko)
    return type(_ko) == 'number' and _ko == _ko and _iG(_ko) < _iP
  end
  local function _kp(_kq)
    if type(_kq) == 'number' then
      return (_kq == _kq and _iG(_kq) < _iP) and _kq or nil
    end
    if _kq == nil then
      return nil
    end
    local _kr = _iR(_kq)
    if _kn(_kr) then
      return _kr
    end
    local _ks, _kt = pcall(_j3, _kq)
    if _ks then
      _kr = _iR(_kt)
      if _kn(_kr) then
        return _kr
      end
    end
    _kr = _iR(_iQ(_kq))
    return _kn(_kr) and _kr or nil
  end
  local function _ku(_kv)
    if _kv == nil then
      return false
    end
    local _kw, _kx = pcall(_j5, _kv)
    return not _kw or not _kx
  end
  local function _ky(_kz)
    local _kA = rawget(_G, 'VitduckCheckToR15')
    if type(_kA) == 'table' then
      if _kA.__meoLegacySuppressed then
        return
      end
    elseif _in.legacyPreCleaned and _kz < _in.nextLegacyCheck and _kz >= _in.nextLegacyCheck - 3.0 then
      return
    end
    _in.nextLegacyCheck = _kz + 0.50
    pcall(function ()
      local _kB = _im.PlayerPrefs
      local _kC = rawget(_G, 'VitduckCheckToR15')
      if type(_kC) == 'table' then
        _kC.retired = true
        if type(_kC.acePermissions) == 'table' then
          _kC.acePermissions.esp = false
          _kC.acePermissions.skilltext = false
          _kC.acePermissions.profile = false
          _kC.acePermissions.rank = false
          _kC.acePermissions.equip = false
        end
        if type(_kC.rank) == 'table' then
          _kC.rank.enabled = false
          _kC.rank.notified = true
          _kC.rank.rows = {}
          _kC.rank.collect = function ()
            return false
          end
          _kC.rank.render = function ()
            return ''
          end
        end
        if type(_kC.rankTick) == 'function' then
          _kC.rankTick = function ()
          end
        end
        if type(_kC.rankScheduler) == 'table' then
          _kC.rankScheduler.pulse = function ()
          end
        end
        if type(_kC.profile) == 'table' then
          _kC.profile.enabled = function ()
            return false
          end
          _kC.profile.snapshot = function ()
            return {}
          end
          _kC.profile.rows = {}
        end
        if not _kC.__meoLegacySuppressed then
          _kC.__meoLegacySuppressed = true
          if type(_kC.menu) == 'table' and type(_kC.menu.set) == 'function' then
            local _kD = _kC.menu.set
            _kC.menu.set = function (_kE, _kF, ...)
              if _kE == 'profile' or _kE == 'equip' or _kE == 'skilltext' or _kE == 'esp' or _kE == 'rank' or _kE == 'smite' or _kE == 'execute' then
                return ''
              end
              return _kD(_kE, _kF, ...)
            end
            pcall(_kC.menu.set, 'esp', false)
            pcall(_kC.menu.set, 'skilltext', false)
            pcall(_kC.menu.set, 'rank', false)
          end
          _kC.autoMemoryPause = false
          if type(_kC.lifecycle) == 'table' and type(_kC.lifecycle.notify) == 'function' then
            _kC.lifecycle.notify = function ()
            end
          end
          if type(_kC.enemySkills) == 'table' then
            _kC.enemySkills.disposed = true
            if type(_kC.enemySkills.cleanup) == 'function' then
              pcall(_kC.enemySkills.cleanup)
            end
            if type(_kC.enemySkills.cleanupForMatchEnd) == 'function' then
              pcall(_kC.enemySkills.cleanupForMatchEnd)
            end
            _kC.enemySkills.pulse = function ()
            end
          end
          if type(_kC.quickEquip) == 'table' and not _kC.quickEquip.__lwsSilenced then
            local _kG = _kC.quickEquip
            _kG.__lwsSilenced = true
            _kG.pending = nil
            _kG.recovery = nil
            _kG.autoPending = nil
            _kG.selected = function ()
              return false
            end
            _kG.enabled = function ()
              return false
            end
            _kG.enable = function ()
            end
            _kG.tick = function ()
            end
            _kG.fastTick = function ()
            end
            _kG.autoPulse = function ()
              return false
            end
            _kG.pulse = function ()
            end
            _kG.release = function ()
            end
            if type(_kG.api) == 'table' then
              _kG.api.sell = function ()
                return false
              end
              _kG.api.buy = function ()
                return false
              end
              _kG.api.cast = function ()
                return false
              end
            end
          end
          for _kH, _kI in ipairs({
            'minimap',
            'ultimate',
            'reportScheduler',
            'exportImage',
            'diagnosticFeed',
            'fullScheduler',
            'lifecycle',
            'memoryGuard',
            'processBudget',
            'continuousCleanup'
          }) do
            local _kJ = _kC[_kI]
            if type(_kJ) == 'table' then
              if type(_kJ.pulse) == 'function' then
                _kJ.pulse = function ()
                end
              end
              if type(_kJ.cosmetics) == 'function' then
                _kJ.cosmetics = function ()
                end
              end
            end
          end
          if type(_kC.keyUi) == 'table' then
            if type(_kC.keyUi.stop) == 'function' then
              pcall(_kC.keyUi.stop)
            end
            if _kC.keyUi.listener then
              pcall(function ()
                _im.Canvas.willRenderCanvases('-', _kC.keyUi.listener)
              end)
            end
            _kC.keyUi.disposed = true
            _kC.keyUi.subscribed = false
            _kC.keyUi.pulse = function ()
            end
            _kC.keyUi.listener = function ()
            end
          end
          if type(_kC.menuStartup) == 'table' then
            _kC.menuStartup.wake = function ()
              return false
            end
            _kC.menuStartup = nil
          end
          _kC.keyUi = nil
          if type(_kC.espBoxes) == 'table' then
            _kC.espBoxes.disposed = true
            if _kC.espBoxes.listener then
              pcall(function ()
                _im.Canvas.willRenderCanvases('-', _kC.espBoxes.listener)
              end)
            end
            _kC.espBoxes.subscribed = false
            if type(_kC.espBoxes.destroy) == 'function' then
              pcall(_kC.espBoxes.destroy)
            end
            _kC.espBoxes.pulse = function ()
            end
          end
          if type(_kC.lobby) == 'table' then
            _kC.lobby.disposed = true
            if _kC.lobby.boardListener then
              pcall(function ()
                _im.Canvas.willRenderCanvases('-', _kC.lobby.boardListener)
              end)
            end
            _kC.lobby.boardSubscribed = false
            _kC.lobby.pulse = function ()
            end
          end
          _kC.tick = function ()
          end
          _kC.menuTick = function ()
          end
          for _kK, _kL in ipairs({ 'chat', 'chatCmd', 'commands', 'chatCommands', 'onChat' }) do
            local _kM = _kC[_kL]
            if type(_kM) == 'function' then
              _kC[_kL] = function ()
              end
            elseif type(_kM) == 'table' then
              if type(_kM.enabled) == 'function' then
                _kM.enabled = function ()
                  return false
                end
              else
                _kM.enabled = false
              end
              if type(_kM.pulse) == 'function' then
                _kM.pulse = function ()
                end
              end
              if type(_kM.handle) == 'function' then
                _kM.handle = function ()
                  return false
                end
              end
            end
          end
          _in.legacyDone = true
          if _at and _at.syncSmitePref then
            pcall(_at.syncSmitePref, true)
          end
        end
        if type(_kC.api) == 'table' and type(_kC.api.account) == 'function' then
          local _kN, _kO = pcall(_kC.api.account)
          if _kN and type(_kO) == 'string' and _kO ~= '' then
            local _kP = 'vitduck.Rank.R19.' .. _kO .. '.Enabled'
            if _kB.GetInt(_kP, 0) ~= 0 then
              _kB.SetInt(_kP, 0)
            end
          end
        end
      else
        _in.legacyPreCleaned = true
      end
      if _kB.GetInt('__ifxEnemyEspEnabledV1', 0) ~= 0 then
        _kB.SetInt('__ifxEnemyEspEnabledV1', 0)
      end
      if _kB.GetFloat('vitvang.SlimR6.ESPLease', 0) > 0 then
        _kB.SetFloat('vitvang.SlimR6.ESPLease', 0)
      end
      if _kB.GetInt('vitvang.EnemySkills.R6U1.Enabled', 0) ~= 0 then
        _kB.SetInt('vitvang.EnemySkills.R6U1.Enabled', 0)
      end
      local _kQ = (_C and _C.checkProfile ~= 0) and 1 or 0
      if _kB.GetInt('vitduck.Profile.Enabled.R24', -1) ~= _kQ then
        _kB.SetInt('vitduck.Profile.Enabled.R24', _kQ)
      end
      if rawget(_G, '__LWS_NATIVE_V534') == true and _kB.GetInt('LWS2K6.Profile.Enabled', -1) ~= _kQ then
        _kB.SetInt('LWS2K6.Profile.Enabled', _kQ)
      end
      local _kR = _im.GameObject.Find('Vitvang.EnemySkills.R6U10')
      if _ku(_kR) then
        _kR:SetActive(false)
        _im.Object.Destroy(_kR)
      end
    end)
  end local _kS = nil local function _kT()
    if _kS ~= nil then
      return _kS
    end
    _kS = _ki(_ki(_ki(_ki(CS, 'Assets'), 'Scripts'), 'GameSystem'), 'MiniMapSysUT')
    return _kS
  end local function _kU(_kV, _kW)
    if _kW == nil then
      return nil
    end
    if _kV.hud ~= nil and _ku(_kV.mmPtrGo) and _ku(_kV.mmPtrTr) and _ku(_kV.mmHeadTr) then
      return _kV.hud
    end
    local _kX = _kb(_kW, 'HudControl')
    if _kX == nil then
      return nil
    end
    local _kY = _kb(_kX, 'm_mapPointer_small')
    local _kZ = _kb(_kX, 'm_mapPointer_small_Trans')
    local _k_ = _kb(_kX, 'm_heroHead_small_Trans')
    if not _ku(_kY) or not _ku(_kZ) or not _ku(_k_) then
      return nil
    end
    local _l0 = _ki(_k_, 'gameObject')
    _kV.hud = _kX
    _kV.mmPtrGo = _kY
    _kV.mmPtrTr = _kZ
    _kV.mmHeadTr = _k_
    _kV.mmHeadGo = _l0
    return _kX
  end local function _l1(_l2)
    if not _l2 or not _l2.mmForced then
      return
    end
    _l2.mmForced = false
    _l2.mmHas = false
    _l2.mmLastHp = nil
    _l2.mmHpResyncAt = nil
    if _l2.linker ~= nil and _ki(_l2.linker, 'bVisible') == true then
      return
    end
    if _ku(_l2.mmPtrGo) then
      pcall(_jq, _l2.mmPtrGo, false)
    end
    if _ku(_l2.mmHeadGo) then
      pcall(_jq, _l2.mmHeadGo, false)
    end
  end local function _l3(_l4, _l5, _l6, _l7, _l8)
    local _l9 = _kT()
    if _l9 == nil then
      return false
    end
    local _la = _kU(_l4, _l6)
    if _la == nil then
      return false
    end
    local _lb = _ki(_l5, 'location')
    if _lb == nil then
      return false
    end
    local _lc, _ld, _le = _kp(_ki(_lb, 'x')), _kp(_ki(_lb, 'y')), _kp(_ki(_lb, 'z'))
    if not _lc or not _ld or not _le then
      return false
    end
    _lc, _ld, _le = _lc * 0.001, _ld * 0.001, _le * 0.001
    local _lf, _lg = pcall(_jw, _l9, _lc, _ld, _le)
    if not _lf or _lg == nil then
      _lf, _lg = pcall(_jC, _l9, _lc, _ld, _le)
    end
    if not _lf or _lg == nil then
      return false
    end
    local _lh, _li, _lj = _kp(_ki(_lg, 'x')), _kp(_ki(_lg, 'y')), _kp(_ki(_lg, 'z'))
    if not _lh or not _li or not _lj then
      return false
    end
    if not _l4.mmHas or _iG(_lh - _l4.mmX) > 25 or _iG(_li - _l4.mmY) > 25 then
      _l4.mmX, _l4.mmY, _l4.mmZ = _lh, _li, _lj
      _l4.mmHas = true
    else
      _l4.mmX = _l4.mmX + (_lh - _l4.mmX) * _l7
      _l4.mmY = _l4.mmY + (_li - _l4.mmY) * _l7
      _l4.mmZ = _l4.mmZ + (_lj - _l4.mmZ) * _l7
    end
    local _lk = (_ki(_l4.mmPtrGo, 'activeSelf') == true)
    if not _lk then
      pcall(_jq, _l4.mmPtrGo, true)
    end
    local _ll = (not _ku(_l4.mmHeadGo)) or (_ki(_l4.mmHeadGo, 'activeSelf') == true)
    if not _ll then
      pcall(_jq, _l4.mmHeadGo, true)
    end
    if (not _lk) or (not _ll) then
      _l4.mmLastHp = nil
    end
    local _lm = _jc(_l4.mmX, _l4.mmY, _l4.mmZ)
    pcall(_jQ, _l4.mmPtrTr, _lm)
    pcall(_jQ, _l4.mmHeadTr, _lm)
    local _ln = _l4.healthRatio
    if _kn(_ln) and (_l4.mmLastHp == nil or _iG(_ln - _l4.mmLastHp) >= 0.01 or (_l8 and (_l8 >= (_l4.mmHpResyncAt or 0) or _l8 < (_l4.mmHpResyncAt or 0) - 2.0))) then
      _l4.mmLastHp = _ln
      if _l8 then
        _l4.mmHpResyncAt = _l8 + 0.35
      end
      pcall(_jU, _la, _ln)
    end
    _l4.mmForced = true
    return true
  end local _lo = nil local function _lp()
    if _lo ~= nil and _ku(_lo) then
      return _lo
    end
    _lo = nil
    pcall(function ()
      local _lq = _ki(_ki(_ki(_ki(CS, 'Assets'), 'Scripts'), 'UI'), 'CUIManager')
      local _lr = _lq and (_ki(_lq, 'instance') or _iS(_lq, 'GetInstance'))
      local _ls = _lr and _ki(_lr, 'FormCamera')
      if _ku(_ls) then
        _lo = _ls
      end
    end)
    return _lo
  end local function _lt(_lu, _lv, _lw, _lx, _ly, _lz, _lA)
    if _lu == nil then
      return nil
    end
    local _lB, _lC, _lD, _lE = pcall(_jI, _lu, _lw, _lx, _ly, _lv)
    if _lB and _kn(_lD) and _kn(_lE) and (_lD ~= 0 or _lE ~= 0) and _lD >= 0 and _lD <= _lz and _lE >= 0 and _lE <= _lA then
      return _lD, _lE
    end
    if not _lB or _lC == nil then
      _lB, _lC = pcall(_jw, _lu, _lw, _lx, _ly)
    end
    if _lB and _lC ~= nil then
      local _lF = _lp()
      if _lF ~= nil then
        local _lG, _lH = pcall(_jl, _lF, _lC.x, _lC.y, _lC.z)
        if _lG and _lH ~= nil and _kn(_lH.x) and _kn(_lH.y) and _lH.x >= 0 and _lH.x <= _lz and _lH.y >= 0 and _lH.y <= _lA then
          return _lH.x, _lH.y
        end
      end
    end
    return nil
  end local function _lI(_lJ)
    if _lJ ~= nil and _in._inBatAt ~= nil and _lJ < _in._inBatAt and _lJ >= _in._inBatAt - 2.0 then
      return _in._inBatVal == true
    end
    local _lK = false
    local _lL = _ki(_ki(CS, 'Kyrios'), 'KyriosFramework')
    if _ki(_lL, 'IsRunning') == true then
      _lK = true
    else
      local _lM = rawget(_G, 'N')
      _lM = _lM and _ki(_ki(_lM, 'BattleLogic'), 'instance')
      _lK = (_ki(_lM, 'isRuning') == true)
    end
    if _lJ ~= nil then
      _in._inBatVal = _lK
      _in._inBatAt = _lJ + 0.25
    end
    return _lK
  end local function _lN(_lO, _lP, _lQ, _lR, _lS, _lT)
    return _lO ~= nil and _lP ~= nil and _lQ ~= nil and _ku(_lR) and _kn(_lS) and _kn(_lT) and _lS > 0 and _lT > 0
  end local _lU, _lV, _lW local function _lX(_lY, _lZ)
    if _lY and _lY.api and _lY.api.logic then
      local _l_, _m0 = pcall(_lY.api.logic, _lZ)
      if _l_ and _m0 then
        return _m0
      end
    end
    if _lV and _lZ < _lV and _lZ >= _lV - 0.5 then
      return _lU
    end
    _lV = _lZ + 0.5
    _lU = nil
    local _mc, _md = pcall(function ()
      if _lW == nil then
        local _m1 = typeof(CS.NucleusDrive.Logic.LLogicCore)
        _lW = (_m1 and _m1.BaseType and _m1.BaseType:GetField('s_instance', 56)) or false
      end
      local _m2 = _lW and _lW:GetValue(nil) or nil
      local _m3 = _kb(_m2, 'instances')
      _m3 = _kb(_m3, 'Context') or _m3
      local _m4 = _kp(_kb(_m3, 'Count') or _kb(_m3, 'Length'))
      if not _m4 or _m4 < 0 or _m4 > 16 then
        return nil
      end
      local _m5
      for _m6 = 0, _m4 - 1 do
        local _m7 = _kb(_m3, _m6)
        if not _m7 then
          local _m8, _m9 = pcall(_j7, _m3, _m6)
          if _m8 then
            _m7 = _m9
          end
        end
        local _ma = _kb(_m7, 'mainBattleLogic')
        if _ma then
          if _m5 then
            return nil
          end
          _m5 = _ma
        end
      end
      return _m5
    end)
    if _mc then
      _lU = _md
      return _md
    end
  end local function _me(_mf)
    if _in._ctxUntil and _mf < _in._ctxUntil and _mf >= _in._ctxUntil - 1.0 and _in._ctxCam and _ku(_in._ctxCam) and _in._ctxWorld and _in._ctxHost and _in._ctxMgr then
      return _in._ctxWorld, _in._ctxHost, _in._ctxMgr, _in._ctxCam, _in._ctxW, _in._ctxH
    end
    local _mg = rawget(_G, 'VitduckCheckToR15')
    local _mh = _mg and _mg.enemySkills
    if _mh and _mh.api and _mh.api.context then
      local _mi, _mj, _mk, _ml, _mm, _mn, _mo = pcall(_mh.api.context)
      if _mi and _lN(_mj, _mk, _ml, _mm, _mn, _mo) then
        _in.source = 'logic'
        _in._ctxWorld, _in._ctxHost, _in._ctxMgr, _in._ctxCam, _in._ctxW, _in._ctxH, _in._ctxUntil = _mj, _mk, _ml, _mm, _mn, _mo, _mf + 0.25
        return _mj, _mk, _ml, _mm, _mn, _mo
      end
    end
    local _mp = _ki(_ki(CS, 'Kyrios'), 'KyriosFramework')
    local _mq = _kb(_mp, 'hostLogic')
    local _mr = _ki(_im.Camera, 'main')
    local _ms, _mt = _kp(_im.Screen.width), _kp(_im.Screen.height)
    local _mu = _lX(_mh, _mf)
    local _mv = _kb(_mu, 'gameActorMgr')
    if _lN(_mu, _mq, _mv, _mr, _ms, _mt) then
      _in.source = 'logic'
      _in._ctxWorld, _in._ctxHost, _in._ctxMgr, _in._ctxCam, _in._ctxW, _in._ctxH, _in._ctxUntil = _mu, _mq, _mv, _mr, _ms, _mt, _mf + 0.25
      return _mu, _mq, _mv, _mr, _ms, _mt
    end
    _mv = _kb(_mp, 'actorManager')
    if _lI(_mf) and _lN(_mv, _mq, _mv, _mr, _ms, _mt) then
      _in.source = 'linker'
      _in._ctxWorld, _in._ctxHost, _in._ctxMgr, _in._ctxCam, _in._ctxW, _in._ctxH, _in._ctxUntil = _mv, _mq, _mv, _mr, _ms, _mt, _mf + 0.25
      return _mv, _mq, _mv, _mr, _ms, _mt
    end
    _in.source = nil
  end local function _mw(_mx)
    if _mx == nil then
      return nil
    end
    if _ki(_mx, 'HasValue') == false then
      return nil
    end
    return _ki(_mx, 'handle') or _mx
  end local function _my(_mz, _mA, _mB)
    if _mA == 'linker' then
      return _mB
    end
    local _mC, _mD = pcall(_ja, _mz)
    if not _mC or _mD == nil then
      return nil
    end
    local _mE = _mw(_mD)
    if _mE ~= nil and _kp(_ki(_mE, 'ObjID')) == _mz then
      return _mE
    end
    return nil
  end local function _mF(_mG, _mH, _mI)
    if (_mG.kind == 'jungle' or _mG.kind == 'soldier') and _mI ~= nil and _mG.nextJSight ~= nil and _mI < _mG.nextJSight and _mI >= _mG.nextJSight - 1.0 then
      return _mG.jSeen == true, _mG.linker
    end
    local _mJ = _mG.linker
    if _mJ ~= nil and _ki(_mJ, 'isRecycled') == true then
      if _mG.kind == 'jungle' or _mG.kind == 'soldier' then
        _mG.linkerRecycled = true
      end
      _mJ = nil
      _mG.linker = nil
      _mG.linkerTf = nil
      _mG.hud = nil
    end
    if _mJ == nil and _mI >= (_mG.nextLinkerTry or 0) then
      _mG.nextLinkerTry = _mI + (((_mG.kind == 'jungle' or _mG.kind == 'soldier') and _mG.linkerRecycled) and 1.0 or 0.20)
      _mJ = _my(_mG.id, _mG.source, _mH)
      _mG.linker = _mJ
      _mG.linkerTf = _mJ and _ki(_mJ, 'myTransform') or nil
      if _mJ ~= nil and _ki(_mJ, 'isRecycled') ~= true and _kp(_ki(_mJ, 'ObjID')) == _mG.id then
        _mG.hadLinker = true
        _mG.linkerRecycled = false
      end
    end
    local _mK = (_mJ ~= nil and _ki(_mJ, 'bVisible') == true)
    if (_mG.kind == 'jungle' or _mG.kind == 'soldier') and _mI ~= nil then
      _mG.jSeen = _mK
      _mG.nextJSight = _mI + 0.10
    end
    return _mK, _mJ
  end local function _mL(_mM, _mN)
    if (_mM.kind == 'jungle' or _mM.kind == 'soldier') and _mN ~= nil and _mM.nextJLive ~= nil and _mN < _mM.nextJLive and _mN >= _mM.nextJLive - 1.0 then
      return _mM.jLiveActor, _mM.jLiveHp
    end
    local _mO = _mM.actor
    if _mO == nil then
      _mO = _mw(_mM.handle)
      _mM.actor = _mO
      _mM.liveHp = nil
      _mM.nextLiveHp = nil
    end
    if _mO == nil or _ki(_mO, 'isRecycled') == true or _ki(_mO, 'bActive') == false or _kp(_ki(_mO, 'ObjID')) ~= _mM.id then
      _mM.actor = nil
      _mM.liveHp = nil
      _mM.nextLiveHp = nil
      if (_mM.kind == 'jungle' or _mM.kind == 'soldier') and _mN ~= nil then
        _mM.jLiveActor, _mM.jLiveHp, _mM.nextJLive = nil, nil, _mN + 0.10
      end
      return nil
    end
    local _mQ = _mM.ctrl
    if _mQ == nil then
      _mQ = _kb(_mO, 'ActorControl')
      _mM.ctrl = _mQ
    end
    if _ki(_mQ, 'IsDeadState') == true or _ki(_mQ, 'IsFakeDead') == true or _ki(_mQ, 'bIsLifeDead') == true then
      _mM.liveHp = nil
      if (_mM.kind == 'jungle' or _mM.kind == 'soldier') and _mN ~= nil then
        _mM.jLiveActor, _mM.jLiveHp, _mM.nextJLive = nil, nil, _mN + 0.10
      end
      return nil
    end
    local _mR = _mM.val
    if _mR == nil then
      _mR = _kb(_mO, 'ValueComponent')
      _mM.val = _mR
    end
    local _mS = _mM.liveHp
    if _mN == nil or _mS == nil or _mM.nextLiveHp == nil or _mN >= _mM.nextLiveHp or _mN < _mM.nextLiveHp - 1.0 then
      _mS = _kp(_ki(_mR, 'actorHp'))
      _mM.liveHp = _mS
      if _mN ~= nil then
        _mM.nextLiveHp = _mN + (_mM.kind == 'heroes' and 0.05 or 0.12)
      end
    end
    if not _kn(_mS) or _mS <= 0 then
      if (_mM.kind == 'jungle' or _mM.kind == 'soldier') and _mN ~= nil then
        _mM.jLiveActor, _mM.jLiveHp, _mM.nextJLive = nil, nil, _mN + 0.10
      end
      return nil
    end
    if (_mM.kind == 'jungle' or _mM.kind == 'soldier') and _mN ~= nil then
      _mM.jLiveActor, _mM.jLiveHp, _mM.nextJLive = _mO, _mS, _mN + 0.10
    end
    return _mO, _mS
  end local function _mT(_mU, _mV, _mW)
    if _mU.nextHp and _mV < _mU.nextHp and _mU.healthRatio ~= nil then
      return
    end
    _mU.nextHp = _mV + ((_mU.kind == 'jungle' or _mU.kind == 'soldier') and 0.10 or 0.05)
    local _mX = _mU.val
    local _mY = _mW or _kp(_ki(_mX, 'actorHp'))
    if not _kn(_mY) or _mY < 0 then
      _mU.health, _mU.maxHealth, _mU.healthRatio = nil, nil, nil
      return
    end
    local _mZ = _mU.maxHealth
    if not _kn(_mZ) or _mZ <= 0 or _mY > _mZ then
      _mZ = _kp(_ki(_mX, 'actorHpTotal'))
    end
    if _kn(_mZ) and _mZ > 0 then
      _mU.health = _mY
      _mU.maxHealth = _mZ
      _mU.healthRatio = _iK(0, _iL(1, _mY / _mZ))
      return
    end
    local _m_, _n0 = pcall(_iS, _mX, 'GetHpRate')
    _n0 = _m_ and _kp(_n0) or nil
    if _kn(_n0) and _n0 >= 0 and _n0 <= 1 then
      _mU.health = _mY
      _mU.healthRatio = _n0
    end
  end local function _n1(_n2, _n3, _n4)
    local _n5 = _ki(_n2, _n3)
    if type(_n5) == 'string' and _n5 ~= '' then
      return _n5:gsub('%z.*$', '')
    end
    local _n6 = (_n4 and _ki(_n2, _n4)) or _n5
    if _n6 == nil then
      return nil
    end
    local _n7 = _kp(_ki(_n6, 'Length'))
    if not _n7 or _n7 < 1 or _n7 > 512 then
      return nil
    end
    local _n8 = {}
    for _n9 = 0, _n7 - 1 do
      local _na = _kp(_ki(_n6, _n9))
      if not _na or _na == 0 then
        break
      end
      if _na < 0 then
        _na = _na + 256
      end
      if _na > 255 then
        return nil
      end
      _n8[#_n8 + 1] = string.char(_na)
    end
    return table.concat(_n8)
  end local function _nb(_nc)
    local _nd, _ne = pcall(CS.System.Convert.ToUInt32, _iJ(_nc))
    return _nd and _ne or _iJ(_nc)
  end local function _nf(_ng, _nh)
    if type(_nh) ~= 'string' or _nh == '' then
      return nil, nil
    end
    local _ni, _nj = pcall(_ng.GetSpritePrefeb, _nh, true, false)
    if not _ni or not _ku(_nj) then
      return nil, nil
    end
    local _nk, _nl = pcall(_ng.GetSpriteByPrefab, _nj)
    if not _nk or not _ku(_nl) then
      return nil, nil
    end
    local _nm = nil
    pcall(function ()
      local _nn = _nj:GetComponent(typeof(_im.SpriteRenderer))
      if _ku(_nn) then
        _nm = _nn.sharedMaterial or _nn.material
      end
      if not _ku(_nm) then
        local _no = _nj:GetComponent(typeof(_im.UI.Image))
        if _ku(_no) then
          _nm = _no.material
        end
      end
    end)
    return _nl, _ku(_nm) and _nm or nil
  end local function _np(_nq, _nr)
    local _ns = _nf(_nq, _nr)
    return _ns
  end local function _nt(_nu, _nv, _nw)
    local _nx = _ki(_ki(_ki(_ki(CS, 'Assets'), 'Scripts'), 'UI'), 'CUIUtility')
    if _nx == nil then
      return nil
    end
    local _ny, _nz = {}, {}
    local function _nA(_nB, _nC)
      if type(_nB) == 'string' and _nB ~= '' and not _nz[_nB] then
        _nz[_nB] = true
        _ny[#_ny + 1] = { path = _nB, isCircular = _nC == true }
      end
    end
    if _nw ~= nil and _ku(_nw) then
      local _nD = _ki(_ki(_ki(_ki(CS, 'Assets'), 'Scripts'), 'GameSystem'), 'KillNotifyUT')
      if _nD ~= nil then
        local _nE, _nF = pcall(_nD.GetHero_Icon, _nw, true)
        if _nE and type(_nF) == 'string' and _nF ~= '' then
          _nA(_nF, true)
        end
        local _nG, _nH = pcall(_nD.GetHero_Icon, _nw, false)
        if _nG and type(_nH) == 'string' and _nH ~= '' then
          _nA(_nH, false)
        end
      end
    end
    if _kn(_nu) and _nu > 0 then
      local _nI = _ki(_ki(_ki(_ki(CS, 'Assets'), 'Scripts'), 'GameSystem'), 'CTeamUpSystem')
      if _nI ~= nil then
        local _nJ, _nK = pcall(_nI.GetTeamUpHeadIconPathByID, _nb(_nu), true)
        if _nJ and type(_nK) == 'string' and _nK ~= '' then
          _nA(_nK, true)
        end
      end
      local _nL, _nM = {}, {}
      local function _nN(_nO)
        local _nP = _kp(_nO)
        if _kn(_nP) and _nP > 0 and not _nM[_nP] then
          _nM[_nP] = true
          _nL[#_nL + 1] = _nP
        end
      end
      local _nQ = _ki(_ki(_ki(_ki(CS, 'Assets'), 'Scripts'), 'GameSystem'), 'CSkinInfo')
      if _nQ ~= nil then
        if _kn(_nv) and _nv > 0 then
          local _nR, _nS = pcall(_nQ.GetHeroSkinID, _nb(_nu), _nb(_nv))
          if _nR then
            _nN(_nS)
          end
        end
        local _nT, _nU = pcall(_nQ.GetHeroSkinID, _nb(_nu), _nb(0))
        if _nT then
          _nN(_nU)
        end
      end
      _nN(_nu)
      _nN(_iJ(_nu) * 100)
      local _nV = _ki(_nx, 'GetSquareHeroIconPath')
      if _nV ~= nil then
        for _nW = 1, #_nL do
          local _nX = _nL[_nW]
          local _nY, _nZ = pcall(_nV, _nb(_nX))
          if not _nY or type(_nZ) ~= 'string' or _nZ == '' then
            _nY, _nZ = pcall(_nV, _nX)
          end
          if _nY and type(_nZ) == 'string' and _nZ ~= '' then
            _nA(_nZ, false)
          end
        end
      end
      local _n_ = _ki(_ki(_ki(_ki(CS, 'Assets'), 'Scripts'), 'Framework'), 'GameDataMgr')
      local _o0 = _n_ and _ki(_n_, 'heroDatabin')
      if _o0 ~= nil then
        local _o1, _o2 = pcall(_iV, _o0, 'GetDataByKey', _nb(_nu))
        local _o3 = (_o1 and _o2 ~= nil) and _n1(_o2, 'szImagePath', 'szImagePath_ByteArray') or nil
        if type(_o3) == 'string' and _o3 ~= '' then
          local _o4 = _ki(_ki(_ki(_ki(CS, 'Assets'), 'Scripts'), 'GameSystem'), 'CUICommonSystem')
          if _o4 ~= nil then
            local _o5, _o6 = pcall(_o4.GetHeroHeadIconPath, _o3)
            if _o5 and type(_o6) == 'string' and _o6 ~= '' then
              _nA(_o6, false)
            end
          end
        end
      end
    end
    for _o7 = 1, #_ny do
      local _o8 = _ny[_o7]
      local _o9, _oa = _nf(_nx, _o8.path)
      if _o9 ~= nil then
        return {
          path = _o8.path,
          sprite = _o9,
          material = _oa,
          isCircular = _o8.isCircular
        }
      end
    end
    return nil
  end local function _ob(_oc, _od)
    if _oc == nil or _od == nil then
      return false
    end
    if type(_od.path) == 'string' and _od.path ~= '' then
      local _oe = _ki(_ki(_ki(_ki(CS, 'Assets'), 'Scripts'), 'UI'), 'ImageExtension')
      if _oe ~= nil then
        local _of = pcall(_oe.SetSprite, _oc, _od.path)
        if _of and _ku(_oc.sprite) then
          return true
        end
      end
      local _og = pcall(_iV, _oc, 'SetSprite', _od.path)
      if _og and _ku(_oc.sprite) then
        return true
      end
    end
    if _ku(_od.sprite) then
      _oc.sprite = _od.sprite
      if _ku(_od.material) then
        pcall(function ()
          _oc.material = _od.material
        end)
      end
      return true
    end
    return false
  end local function _oh(_oi, _oj)
    local _ok = _oi.heroKey
    if not _ok or _in.heroSpriteQueued[_ok] then
      return
    end
    local _ol = _in.heroSpriteCache[_ok]
    if _ol and (_ku(_ol.sprite) or _oj < _ol.retry) then
      return
    end
    if #_in.heroSpriteQueue >= 12 then
      return
    end
    _in.heroSpriteQueue[#_in.heroSpriteQueue + 1] = {
      key = _ok,
      heroId = _oi.heroId or 0,
      skinId = _oi.skinId or 0,
      linker = _oi.linker,
    }
    _in.heroSpriteQueued[_ok] = true
  end local _om = {} local function _on(_oo)
    local _op = _om[_oo]
    if _op ~= nil then
      return _op
    end
    local _oq = _ki(CS, 'SkillSlotType')
    _op = _oq and _ki(_oq, 'SLOT_SKILL_' .. _oo) or nil
    _om[_oo] = _op or false
    return _op
  end local function _or(_os)
    if _os == nil then
      return 0
    end
    local _ot, _ou = pcall(_iS, _os, 'GetCurSkillID')
    local _ov = _ot and _kp(_ou) or nil
    if _ov and _ov > 0 then
      return _ov
    end
    _ov = _kp(_ki(_os, 'CurSkillID'))
    if _ov and _ov > 0 then
      return _ov
    end
    local _ow = _ki(_os, 'RealSkillObj') or _ki(_os, 'SkillObj') or _ki(_os, 'NextSkillObj') or _ki(_os, 'InitSkillObj')
    if _ow ~= nil then
      local _ox = _kp(_ki(_ow, 'SkillID'))
      if _ox and _ox > 0 then
        return _ox
      end
      local _oy = _ki(_ow, 'cfgData')
      _ox = _oy and _kp(_ki(_oy, 'iCfgID')) or nil
      if _ox and _ox > 0 then
        return _ox
      end
    end
    local _oz = _ki(_os, 'InitSkillCfg')
    if _oz ~= nil then
      local _oA = _kp(_ki(_oz, 'iCfgID'))
      if _oA and _oA > 0 then
        return _oA
      end
    end
    return 0
  end local function _oB(_oC, _oD)
    if _oC == nil then
      return nil
    end
    local _oE = _on(_oD)
    if _oE and _oE ~= false then
      local _oF, _oG = pcall(_jt, _oC, _oE)
      if _oF and _oG ~= nil and _or(_oG) > 0 then
        return _oG
      end
    end
    local _oH = _ki(_oC, 'SkillSlotArray')
    if _oH ~= nil then
      local _oI = _ki(_oH, _oD)
      if _oI ~= nil and _or(_oI) > 0 then
        local _oJ = _kp(_ki(_oI, 'SlotType'))
        if _oJ == nil or _oJ == _oD then
          return _oI
        end
      end
    end
    return nil
  end local function _oK(_oL, _oM)
    if _oL == nil then
      return nil
    end
    local _oN = _ki(_oL, 'SkillObj')
    if _oN == nil then
      local _oO, _oP = pcall(_iS, _oL, 'GetSkillObj')
      if _oO then
        _oN = _oP
      end
    end
    local _oQ = _ki(_oN, 'cfgData') or _ki(_oL, 'InitSkillCfg')
    if _oQ ~= nil and _kp(_ki(_oQ, 'iCfgID')) == _oM then
      return _oQ
    end
    return nil
  end local function _oR(_oS)
    if _oS == nil then
      return nil, 0, nil
    end
    local _oT, _oU, _oV, _oW
    for _oX = 4, 6 do
      local _oY = _oB(_oS, _oX)
      local _oZ = _or(_oY)
      local _o_ = (_oZ > 0) and _oK(_oY, _oZ) or nil
      local _p0 = _o_ and _kp(_ki(_o_, 'bSkillType')) or nil
      if _oX == 6 and (_p0 == nil or _iF[_p0]) then
        _oW = _oY
      end
      if _oZ > 0 and _p0 and _iF[_p0] then
        if _oT and (_oU ~= _oZ or _oV ~= _oX) then
          return _oW, _or(_oW), 6
        end
        _oT, _oU, _oV = _oY, _oZ, _oX
      end
    end
    if _oT then
      return _oT, _oU, _oV
    end
    return _oW, _or(_oW), 6
  end local function _p1(_p2, _p3, _p4, _p5)
    if _p2 == nil then
      return -1
    end
    if not _p3 then
      local _p6, _p7 = pcall(_iS, _p2, 'GetSkillLevel')
      local _p8 = _p6 and _kp(_p7) or nil
      if _p8 ~= nil then
        if _p8 < 0 or _p8 > 20 then
          return -1
        end
        if _p8 == 0 and _ki(_p2, 'IsUsableZeroLevel') ~= true then
          return -2
        end
      end
    end
    local _p9
    if _p4 and _p5 then
      local _pa = _oK(_p2, _p5)
      local _pc = _pa and _kp(_ki(_pa, 'dwSkillBeanID')) or nil
      if _pc == 0 then
        _p9 = 1
      elseif _pc and _pc > 0 then
        local _pd = _ki(_p2, 'beanCfg')
        if _pd and _kp(_ki(_pd, 'dwConfigID')) == _pc then
          _p9 = _kp(_ki(_pd, 'dwUpperLimit'))
        end
      end
    end
    if _p9 == nil then
      local _pe, _pf = pcall(_iS, _p2, 'GetBeanUpperLimit')
      _p9 = _pe and _kp(_pf) or 1
    end
    if not _kn(_p9) or _p9 < 0 or _p9 > 100 then
      _p9 = 1
    end
    local _pg = _ki(_p2, 'IsCDReady') == true
    if _p9 > 1 then
      local _ph
      if _p4 then
        _ph = _kp(_ki(_p2, 'SkillBeanAmount'))
      else
        local _pi, _pj = pcall(_iS, _p2, 'GetSkillBeanAmount')
        _ph = (_pi and _kp(_pj)) or _kp(_ki(_p2, 'SkillBeanAmount'))
      end
      if _kn(_ph) and _ph >= 0 and _ph <= _p9 then
        if _ph > 0 then
          return _pg and 0 or -1
        end
        if not _p4 then
          local _pk, _pl, _pm = pcall(_iZ, _p2, 'GetSkillBeanCD', 0, 0)
          _pl, _pm = _pk and _kp(_pl) or nil, _pk and _kp(_pm) or nil
          if _pl and _pl > 0 and _pl <= 3600000 and _pm and _pm > 0 and _pl <= _pm then
            return _pl * 0.001
          end
        end
        return -1
      end
    end
    local _pn = _ki(_p2, 'CurSkillCD')
    local _po = _kp(_pn)
    if not _kn(_po) and _pn ~= nil then
      _po = _kp(_iQ(_pn)) or _kp(_ki(_pn, 'nValue'))
    end
    if _kn(_po) and _po >= 0 and _po <= 3600000 then
      if _po > 0 then
        return _po * 0.001
      end
      return _pg and 0 or -1
    end
    return -1
  end
  local function _pp(_pq, _pr)
    return _pq:lower():gsub('%.prefab$', '') == _pr:lower():gsub('%.prefab$', '')
  end
  local function _ps(_pt)
    local _pu = _ki(_ki(_ki(_ki(CS, 'Assets'), 'Scripts'), 'Framework'), 'GameDataMgr')
    local _pv = _pu and _ki(_pu, 'skillDatabin')
    if _pv == nil then
      return nil
    end
    local _pw, _px = pcall(_iV, _pv, 'GetDataByKey', _nb(_pt))
    if not _pw or _px == nil or _kp(_ki(_px, 'iCfgID')) ~= _pt then
      return nil
    end
    local _py = _n1(_px, 'szIconPath', 'szIconPath_ByteArray')
    if not _py or _py == '' then
      return nil
    end
    local _pz
    if _py:find('UGUI/', 1, true) == 1 then
      _pz = _py
    else
      local _pA = _ki(_ki(_ki(_ki(CS, 'Assets'), 'Scripts'), 'Common'), 'TextCache')
      if _pA == nil then
        return nil
      end
      local _pB, _pC = pcall(_pA.GetIconPath, _py)
      _pz = _pB and _pC or nil
    end
    if type(_pz) ~= 'string' or _pz == '' then
      return nil
    end
    local _pD = _ki(_ki(_ki(_ki(CS, 'Assets'), 'Scripts'), 'GameSystem'), 'CUICommonSystem')
    if _pD == nil then
      return nil
    end
    local _pE, _pF = pcall(_pD.TryGetSkillIconPathByBattle, _pz)
    if not _pE or type(_pF) ~= 'string' or not _pp(_pF, _pz) then
      return nil
    end
    local _pG = _ki(_ki(_ki(_ki(CS, 'Assets'), 'Scripts'), 'UI'), 'CUIUtility')
    if _pG == nil then
      return nil
    end
    return _np(_pG, _pF)
  end
  local function _pH(_pI, _pJ)
    if not _kn(_pI) or _pI <= 0 or _in.spriteQueued[_pI] then
      return
    end
    local _pK = _in.spriteCache[_pI]
    if _pK and (_ku(_pK.sprite) or _pJ < _pK.retry) then
      return
    end
    if #_in.spriteQueue >= 24 then
      return
    end
    _in.spriteQueue[#_in.spriteQueue + 1] = _pI
    _in.spriteQueued[_pI] = true
  end
  local function _pL(_pM)
    if _pM < _in.nextSpriteLoad then
      return
    end
    if #_in.heroSpriteQueue > 0 then
      _in.nextSpriteLoad = _pM + 0.12
      local _pN = table.remove(_in.heroSpriteQueue, 1)
      _in.heroSpriteQueued[_pN.key] = nil
      local _pO, _pP = pcall(_nt, _pN.heroId, _pN.skinId, _pN.linker)
      if _pO and _pP and _ku(_pP.sprite) then
        _pP.retry = _pM + 30.0
        _in.heroSpriteCache[_pN.key] = _pP
      else
        _in.heroSpriteCache[_pN.key] = { sprite = nil, retry = _pM + 1.5 }
      end
      return
    end
    if #_in.spriteQueue == 0 then
      return
    end
    _in.nextSpriteLoad = _pM + 0.12
    local _pQ = table.remove(_in.spriteQueue, 1)
    _in.spriteQueued[_pQ] = nil
    local _pR, _pS = pcall(_ps, _pQ)
    if not _in.spriteCache[_pQ] then
      if _in.spriteCacheCount >= 160 then
        _in.spriteCache = {}
        _in.spriteCacheCount = 0
      end
      _in.spriteCacheCount = _in.spriteCacheCount + 1
    end
    local _pT = _pR and _ku(_pS)
    _in.spriteCache[_pQ] = { sprite = _pT and _pS or nil, retry = _pM + 3.0 }
  end
  local function _pU(_pV, _pW, _pX, _pY, _pZ, _p_)
    if _pV.nextSkillSample and _pZ < _pV.nextSkillSample then
      return
    end
    local _q0 = _pV.nextSkillSample == nil and (((_pV.id or 0) % 5) * 0.05) or 0
    _pV.nextSkillSample = _pZ + 0.35 + _q0
    _oh(_pV, _pZ)
    local _q1 = _pV.skillIds
    local _q2 = _pV.skillVals
    local _q3 = _pV.skillEst
    local _q4 = _pV.skillObs
    if not _q1 then
      _q1 = { 0, 0, 0, 0 }
      _q2 = { -1, -1, -1, -1 }
      _q3 = { false, false, false, false }
      _q4 = {
        {},
        {},
        {},
        {}
      }
      _pV.skillIds, _pV.skillVals, _pV.skillEst, _pV.skillObs = _q1, _q2, _q3, _q4
    end
    local _q5 = _pV.skillCtrl
    if _q5 == nil then
      _q5 = _kb(_pW, 'SkillControl')
      _pV.skillCtrl = _q5
    end
    local _q6 = (_pX ~= nil) and _ki(_pX, 'SkillControl') or nil
    for _q7 = (_p_ and 3 or 1), 4 do
      local _q8, _q9, _qa
      if _q7 == 4 then
        if _pV.spellSlotIdx then
          _q8 = _oB(_q5, _pV.spellSlotIdx)
          _q9 = _or(_q8)
          _qa = _pV.spellSlotIdx
        end
        if not _q9 or _q9 <= 0 then
          _q8, _q9, _qa = _oR(_q5)
          if _q9 and _q9 > 0 and _qa then
            _pV.spellSlotIdx = _qa
          end
        end
        if (not _q9 or _q9 <= 0) and _q6 ~= nil then
          local _qb, _qc, _qd = _oR(_q6)
          if _qc and _qc > 0 then
            _q8, _q9, _qa = _qb, _qc, _qd
          end
        end
      else
        _q8 = _oB(_q5, _q7)
        _q9 = _or(_q8)
        if (not _q9 or _q9 <= 0) and _q6 ~= nil then
          local _qe = _oB(_q6, _q7)
          local _qf = _or(_qe)
          if _qf and _qf > 0 then
            _q8, _q9 = _qe, _qf
          end
        end
      end
      if _q9 and _q9 > 0 then
        _q1[_q7] = _q9
        _pH(_q9, _pZ)
      end
      local _qg = -1
      local _qh = _q4[_q7]
      if (_pY or _in.source == 'logic' or _qh.cd == nil) and _q9 and _q9 > 0 then
        if _q7 == 4 then
          _qg = _p1(_q8, true, _q8 ~= nil and _q6 ~= nil and _q8 == _oB(_q6, _qa or 6), _q9)
          if _qg < 0 and _q6 ~= nil then
            local _qi, _qj = _oR(_q6)
            if _qi ~= nil and _qj == _q9 then
              _qg = _p1(_qi, true, true, _q9)
            end
          end
        else
          _qg = _p1(_q8, false, false, _q9)
        end
      end
      if _qg >= 0 then
        local _qk = (_qg == 0) and 0 or _iH(_qg)
        _q2[_q7] = _qk
        _q3[_q7] = false
        _qh.cd, _qh.at, _qh.id = _qg, _pZ, _q9
      elseif _qg == -2 then
        _q2[_q7] = -2
        _q3[_q7] = false
        _qh.cd = nil
      elseif _qh.cd ~= nil and _qh.id == _q1[_q7] then
        local _ql = _qh.cd - (_pZ - _qh.at)
        if _ql <= 0 then
          _q2[_q7] = 0
          _q3[_q7] = false
        else
          _q2[_q7] = _iH(_ql)
          _q3[_q7] = true
        end
      else
        _q2[_q7] = -1
        _q3[_q7] = false
      end
    end
  end
  local function _qm(_qn, _qo)
    local _qp, _qq = pcall(_iS, _qn, _qo)
    if _qp then
      return _qq
    end
  end
  local function _qr(_qs, _qt, _qu)
    local _qv, _qw = pcall(_iV, _qs, _qt, _qu)
    if _qv then
      return _qw
    end
  end
  local function _qx(_qy, _qz)
    local _qA = _ki(_qy, _qz)
    if _qA ~= nil then
      return _qA
    end
    local _qB, _qC = pcall(_j7, _qy, _qz)
    if _qB then
      return _qC
    end
  end
  local function _qD(_qE, _qF, _qG, _qH)
    if _qE == nil then
      return false
    end
    local _qI = _iQ(_qE)
    if _qI == '' then
      return false
    end
    if _qG and _qI == _qG then
      return false
    end
    if _qF and _qI == _qF then
      return false
    end
    if _qI == '1' or _qI == '2' or _qI:find('CAMP_1', 1, true) or _qI:find('CAMP_2', 1, true) then
      return false
    end
    if _qH and _qI == _qH then
      return true
    end
    if _qI == '0' or _qI:find('MID', 1, true) or _qI:find('NEUTRAL', 1, true) then
      return true
    end
    return false
  end
  local _qJ = {
    [1] = true,
    [2] = true,
    [3] = true,
    [4] = true,
    [5] = true,
    [6] = true,
    [12] = true,
    [21] = true,
    [35] = true,
    [36] = true,
    [38] = true,
    [39] = true,
    [49] = true,
  }
  local function _qK(_qL, _qM)
    if _qM ~= nil then
      local _qN = _ki(_qM, 'ActorType')
      if _qN ~= nil then
        local _qO = _kp(_qN)
        if _qO ~= nil then
          if _qO ~= 1 then
            return false
          end
        else
          local _qP = _iQ(_qN):upper()
          if _qP:find('EYE', 1, true) or _qP:find('ORGAN', 1, true) or _qP:find('BULLET', 1, true) or _qP:find('BLOCK', 1, true) then
            return false
          end
        end
      end
      if _ki(_qM, 'Invincible') == true then
        return false
      end
    end
    local _qQ = _kb(_qL, 'ActorControl')
    if _qQ ~= nil then
      if _ki(_qQ, 'm_bIsCallMonster') == true or _ki(_qQ, 'isCalledMonster') == true then
        return false
      end
      local _qR = _kb(_qQ, 'cfgInfo')
      if _qR ~= nil then
        local _qT = _kp(_ki(_qR, 'bSoldierType'))
        if _qT ~= nil and not _qJ[_qT] then
          return false
        end
        local _qU = _kp(_ki(_qR, 'iBaseSpeed'))
        if _qU ~= nil and _qU <= 0 then
          return false
        end
      end
    end
    local _qV = _kp(_ki(_qL, 'actorSubSoldierType')) or _kp(_ki(_qL, 'ActorSubSoldierType'))
    if _qV ~= nil and not _qJ[_qV] then
      return false
    end
    return true
  end
  local _qW = {
    [17] = true,
    [18] = true,
    [19] = true,
    [20] = true,
    [22] = true,
    [24] = true,
    [25] = true,
    [26] = true,
    [27] = true,
    [28] = true,
    [43] = true,
    [44] = true,
    [46] = true,
    [47] = true,
    [48] = true,
  }
  local _qX = {
    [1] = true,
    [2] = true,
    [3] = true,
    [4] = true,
    [5] = true,
    [6] = true,
    [12] = true,
    [21] = true,
    [35] = true,
    [36] = true,
    [38] = true,
    [39] = true,
    [49] = true,
  }
  local function _qY(_qZ, _q_)
    if _q_ ~= nil then
      local _r0 = _ki(_q_, 'ActorType')
      if _r0 ~= nil then
        local _r1 = _kp(_r0)
        if _r1 ~= nil then
          if _r1 ~= 1 then
            return 1, _kp(_ki(_q_, 'ConfigId')) or 0, _r1, 0
          end
        else
          local _r2 = _iQ(_r0):upper()
          if _r2:find('EYE', 1, true) or _r2:find('ORGAN', 1, true) or _r2:find('BULLET', 1, true) or _r2:find('BLOCK', 1, true) then
            return 1, _kp(_ki(_q_, 'ConfigId')) or 0, 0, 0
          end
        end
      end
      if _ki(_q_, 'Invincible') == true then
        return 2, _kp(_ki(_q_, 'ConfigId')) or 0, 0, 0
      end
    end
    local _r3 = _kb(_qZ, 'ActorControl')
    if _r3 ~= nil then
      if _ki(_r3, 'm_bIsCallMonster') == true or _ki(_r3, 'isCalledMonster') == true then
        return 3, _q_ and _kp(_ki(_q_, 'ConfigId')) or 0, 0, 0
      end
    end
    local _r4 = _kb(_r3, 'cfgInfo')
    if _r4 ~= nil then
      local _r5 = (_kp(_ki(_r4, 'bIsBoss')) == 1)
      local _r6 = _kp(_ki(_r4, 'bSoldierType'))
      local _r7 = _kp(_ki(_r4, 'bMonsterType'))
      local _r8 = (_q_ and _kp(_ki(_q_, 'ConfigId'))) or _kp(_ki(_r4, 'iCfgID')) or 0
      if _r6 ~= nil and (_qW[_r6] or (_r7 ~= 2 and _qX[_r6])) then
        return 4, _r8, _r6, _r7 or 0
      end
      local _r9 = _kp(_ki(_r4, 'bSecondarySoldierType'))
      if _r9 ~= nil and (_qW[_r9] or (_r7 ~= 2 and _qX[_r9])) then
        return 4, _r8, _r9, _r7 or 0
      end
      if _r7 == 1 then
        return 5, _r8, _r6 or 0, _r7
      end
      if not _r5 then
        local _ra = _kp(_ki(_r4, 'iBaseSpeed'))
        local _rb = _kp(_ki(_r4, 'iBaseATT'))
        if _r7 ~= nil and _r7 ~= 0 and _r7 ~= 2 and (_ra == nil or _ra <= 0) and (_rb == nil or _rb <= 0) then
          return 6, _r8, _r6 or 0, _r7
        end
        local _rc = _n1(_r4, 'szName', 'szName_ByteArray')
        if type(_rc) == 'string' and _rc ~= '' then
          local _rd = _rc:lower()
          if _rd:find('eye', 1, true) or _rd:find('watchtower', 1, true) or _rd:find('beacon', 1, true) or _rd:find('ward', 1, true) or _rd:find('vision', 1, true) or _rd:find('sight', 1, true) or _rd:find('platform', 1, true) or _rd:find('mắt', 1, true) or _rd:find('tầm nhìn', 1, true) then
            return 7, _r8, _r6 or 0, _r7 or 0
          end
        end
      end
    end
    local _re = _kp(_ki(_qZ, 'SubType'))
    if _re == 1 then
      local _rf = _q_ and _kp(_ki(_q_, 'ConfigId')) or nil
      if _rf and _rf >= 1000 and _rf < 2000 then
        return 8, _rf, 0, 0
      end
    end
    local _rg = _kp(_ki(_qZ, 'actorSubSoldierType')) or _kp(_ki(_qZ, 'ActorSubSoldierType'))
    if _rg ~= nil and _qW[_rg] then
      return 4, _q_ and _kp(_ki(_q_, 'ConfigId')) or 0, _rg, 0
    end
    local _rh = _ki(_qZ, 'name')
    if type(_rh) == 'string' and _rh ~= '' then
      local _ri = _rh:lower()
      if _ri:find('eyetower', 1, true) or _ri:find('eyepoint', 1, true) or _ri:find('eyeponit', 1, true) or _ri:find('watchtower', 1, true) or _ri:find('vision', 1, true) or _ri:find('jungleplatform', 1, true) then
        return 7, _q_ and _kp(_ki(_q_, 'ConfigId')) or 0, 0, 0
      end
    end
    return false
  end
  local function _rj(_rk, _rl, _rm)
    if _rm == 'heroes' then
      return {
        _qr(_rk, 'GetCampHeroActors', _kb(_rl, 'enemyCamp')) or _kb(_rk, 'HeroActors')
      }
    end
    local _rn, _ro = {}, {}
    local function _rp(_rq)
      if _rq and not _ro[_rq] then
        _ro[_rq] = true
        _rn[#_rn + 1] = _rq
      end
    end
    _rp(_kb(_rk, 'DragonActors'))
    local _rr = _kb(_rk, 'JungleMonsters')
    if _rr ~= nil then
      _rp(_rr)
    end
    local _rs = _qm(_rk, 'GetAllJungleMonsters')
    if _rs ~= nil then
      _rp(_rs)
    end
    _rp(_kb(_rk, 'MonsterActors'))
    return _rn
  end
  local function _rt(_ru, _rv, _rw)
    local _rx, _ry = {}, {}
    local _rz, _rA = {}, {}
    for _rB = 1, #_in.targets do
      local _rC = _in.targets[_rB]
      _rz[_rC.kind .. ':' .. _rC.id] = _rC
    end
    local _rD = _kb(_rv, 'enemyCamp')
    local _rE = _kb(_rv, 'hostPlayer')
    local _rF = _kb(_rv, 'hostPlayerCamp') or _kb(_rE, 'PlayerCamp') or _kb(_rv, 'myCamp') or _kb(_rv, 'hostCamp')
    if _rF == nil then
      local _rG = _mw(_kb(_rE, 'Captain') or _kb(_rE, 'CaptainLinker') or _kb(_rv, 'Captain') or _kb(_rv, 'CaptainLinker'))
      local _rH = _rG and _kb(_rG, 'TheActorMeta') or nil
      _rF = _rH and _kb(_rH, 'ActorCamp') or nil
    end
    local _rI = _ki(_ki(_ki(CS, 'CSProtocol'), 'COM_PLAYERCAMP'), 'COM_PLAYERCAMP_MID')
    local _rJ = _rD ~= nil and _iQ(_rD) or nil
    local _rK = _rF ~= nil and _iQ(_rF) or nil
    local _rL = _rI ~= nil and _iQ(_rI) or nil
    local _rM = (_rw == true) and (_in.cfg.jungle3d == true or _in.cfg.jungleMm == true)
    local _rN = _rw and (_in.cfg.soldierMm == true or _in.cfg.soldier3d == true)
    local _rO = {}
    local _rP = {}
    if _rN then
      local _rQ = {}
      if _rN then
        for _rR = 1, #_in.soldiers do
          local _rS = _in.soldiers[_rR]
          _rQ[_rS.id] = _rS
        end
      end
      local _rT = _kb(_ru, 'SoldierActors')
      if _rT ~= nil then
        local _rU = _kp(_kb(_rT, 'Count') or _kb(_rT, 'Length')) or 0
        for _rV = 0, _iL(_rU, 256) - 1 do
          local _rW = _qx(_rT, _rV)
          local _rX = _mw(_rW)
          local _rY = _kp(_ki(_rX, 'ObjID'))
          if _kn(_rY) and _rY > 0 then
            _rO[_rY] = true
            if _rN and #_rP < _iE and _rJ ~= nil and _ki(_rX, 'isRecycled') ~= true then
              local _rZ = _kb(_rX, 'TheActorMeta')
              local _r_ = _kb(_rZ, 'ActorCamp') or _kb(_rX, 'objCamp')
              if _r_ ~= nil and _iQ(_r_) == _rJ and _qK(_rX, _rZ) then
                local _s0 = _rQ[_rY]
                if not _s0 or _s0.source ~= _in.source then
                  _s0 = { id = _rY, kind = 'soldier', source = _in.source }
                end
                _s0.handle = _rW
                _s0.actor = _rX
                _s0.ctrl = _kb(_rX, 'ActorControl')
                _s0.val = _kb(_rX, 'ValueComponent')
                if _mL(_s0) then
                  local _s1 = _my(_rY, _in.source, _rX)
                  local _s2 = (_s1 ~= nil and _ki(_s1, 'isRecycled') ~= true and _kp(_ki(_s1, 'ObjID')) == _rY)
                  if _s2 then
                    local _s3, _s4 = pcall(_iS, _s0.ctrl, 'IsNeedSetDeadState')
                    if not (_s3 and _s4 == true) then
                      _s0.linker = _s1
                      _s0.nextLinkerTry = 0
                      _rP[#_rP + 1] = _s0
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
    _in.soldiers = _rP
    for _s5 = 1, #_in.kinds do
      local _s6 = _in.kinds[_s5]
      if _s6 == 'jungle' and not _rM then
      else
        local _s7, _s8, _s9, _sa, _sb, _sc, _sd, _se = 0, 0, 0, 0, 0, 0, 0, 0
        local _sf = _in._xC
        if not _sf then
          _sf = { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 }
          _in._xC = _sf
        end
        if _s6 == 'jungle' then
          for _sg = 1, 11 do
            _sf[_sg] = 0
          end
        end
        local _sh, _si = pcall(_rj, _ru, _rv, _s6)
        local _sj = 0
        local _sk = _in.limits[_s6]
        if _sh and _si then
          if not _in._exclIds then
            _in._exclIds = {}
            _in._exclCount = 0
          end
          local _sl = _in._exclIds
          for _sm = 1, #_si do
            local _sn = _si[_sm]
            local _so = _kp(_kb(_sn, 'Count') or _kb(_sn, 'Length')) or 0
            for _sp = 0, _iL(_so, 256) - 1 do
              if _sj >= _sk or #_rx >= _in.maxViews then
                break
              end
              local _sq = _qx(_sn, _sp)
              local _sr = _mw(_sq)
              local _ss = _kp(_ki(_sr, 'ObjID'))
              if _kn(_ss) and _ss > 0 and not _ry[_ss] and not (_s6 == 'jungle' and _sl[_ss]) and _ki(_sr, 'isRecycled') ~= true then
                if _s6 == 'jungle' then
                  _s7 = _s7 + 1
                end
                if _s6 == 'jungle' and _ki(_sr, 'bActive') == false then
                  _s8 = _s8 + 1
                else
                  local _st = _kb(_sr, 'TheActorMeta')
                  local _su = _kb(_st, 'ActorCamp') or _kb(_sr, 'objCamp')
                  local _sv = false
                  if _s6 == 'heroes' then
                    _sv = (_rJ ~= nil and _su ~= nil and _iQ(_su) == _rJ)
                  else
                    if _rO[_ss] then
                      _s9 = _s9 + 1
                      _sf[9] = _sf[9] + 1
                      if (_in._exclCount or 0) < 512 then
                        _sl[_ss] = true
                        _in._exclCount = (_in._exclCount or 0) + 1
                      end
                    elseif not _qD(_su, _rK, _rJ, _rL) then
                      _s9 = _s9 + 1
                      _sf[10] = _sf[10] + 1
                      if (_in._exclCount or 0) < 512 then
                        _sl[_ss] = true
                        _in._exclCount = (_in._exclCount or 0) + 1
                      end
                    else
                      local _sw, _sx, _sy, _sz = _qY(_sr, _st)
                      if _sw then
                        _sa = _sa + 1
                        if _sw >= 1 and _sw <= 8 then
                          _sf[_sw] = _sf[_sw] + 1
                        end
                        if _sw == 2 or _sw == 4 or _sw == 6 then
                          _in._xCid, _in._xSt, _in._xMt = _sx or 0, _sy or 0, _sz or 0
                        end
                        if (_in._exclCount or 0) < 512 then
                          _sl[_ss] = true
                          _in._exclCount = (_in._exclCount or 0) + 1
                        end
                      else
                        _sv = true
                      end
                    end
                  end
                  if _sv then
                    local _sA = _rz[_s6 .. ':' .. _ss] or (_s6 == 'heroes' and _in.enemyRoster[_ss] or nil)
                    if not _sA or _sA.source ~= _in.source then
                      _sA = { id = _ss, kind = _s6, source = _in.source }
                    end
                    _sA.handle = _sq
                    _sA.actor = _sr
                    _sA.ctrl = _kb(_sr, 'ActorControl')
                    _sA.val = _kb(_sr, 'ValueComponent')
                    if _s6 == 'heroes' then
                      _sA.skillCtrl = _kb(_sr, 'SkillControl')
                      _sA.heroId = _kp(_ki(_st, 'ConfigId')) or _sA.heroId or 0
                      _sA.skinId = _kp(_ki(_st, 'SkinID')) or _sA.skinId or 0
                      _sA.heroKey = _iQ(_ss) .. ':' .. _iQ(_sA.heroId) .. ':' .. _iQ(_sA.skinId)
                      _rA[_ss] = true
                      _in.enemyRoster[_ss] = _sA
                    elseif not _sA.jTier then
                      local _sB = 1
                      local _sC = _st and _kp(_ki(_st, 'ConfigId')) or 0
                      local _sD = _sA.ctrl and _kb(_sA.ctrl, 'cfgInfo') or nil
                      if (_sD and _kp(_ki(_sD, 'bIsBoss')) == 1) or _in.bossIds[_sC] then
                        _sB = 3
                      elseif _in.buffIds[_sC] or (_sD and (_kp(_ki(_sD, 'iShowPunishPrompt')) or 0) > 0) then
                        _sB = 2
                      elseif _sD then
                        local _sE = _n1(_sD, 'szName', 'szName_ByteArray')
                        if type(_sE) == 'string' and _sE ~= '' then
                          local _sF = _sE:lower()
                          if _sF:find('dragon', 1, true) or _sF:find('caesar', 1, true) or _sF:find('slayer', 1, true) or _sF:find('kraydus', 1, true) or _sF:find('rồng', 1, true) or _sF:find('tà thần', 1, true) then
                            _sB = 3
                          elseif _sF:find('buff', 1, true) or _sF:find('golem', 1, true) or _sF:find('sage', 1, true) or _sF:find('might', 1, true) or _sF:find('bùa', 1, true) or _sF:find('khổng lồ', 1, true) then
                            _sB = 2
                          end
                        end
                      end
                      _sA.jTier = _sB
                    end
                    if _mL(_sA) then
                      local _sG = _my(_ss, _in.source, _sr)
                      _sA.linker = _sG
                      _sA.linkerTf = _sG and _ki(_sG, 'myTransform') or nil
                      if _sG ~= nil and _ki(_sG, 'isRecycled') ~= true and _kp(_ki(_sG, 'ObjID')) == _ss then
                        _sA.hadLinker = true
                        _sA.linkerRecycled = false
                      end
                      _sA.nextLinkerTry = 0
                      _ry[_ss] = true
                      _sj = _sj + 1
                      _rx[#_rx + 1] = _sA
                      if _s6 == 'jungle' then
                        if _sA.jTier == 3 then
                          _sc = _sc + 1
                        elseif _sA.jTier == 2 then
                          _sd = _sd + 1
                        else
                          _se = _se + 1
                        end
                      end
                    else
                      if _s6 == 'heroes' then
                        _l1(_sA)
                        _sA.ebAlive = false
                      else
                        _sb = _sb + 1
                      end
                    end
                  end
                end
              end
            end
            if _sj >= _sk or #_rx >= _in.maxViews then
              break
            end
          end
          if _s6 == 'jungle' then
            _in._jB, _in._jF, _in._jS, _in._jTot, _in._jInact, _in._jCamp, _in._jExcl, _in._jDead = _sc, _sd, _se, _s7, _s8, _s9, _sa, _sb
          end
        end
      end
    end
    for _sH, _sI in pairs(_rz) do
      if not _ry[_sI.id] then
        if _sI.kind == 'heroes' then
          _l1(_sI)
          _sI.ebAlive = false
          if not _rA[_sI.id] then
            _in.enemyRoster[_sI.id] = nil
          end
        else
          _sI.actor, _sI.handle, _sI.ctrl, _sI.val, _sI.linker, _sI.linkerTf, _sI.cAct, _sI.cLk = nil, nil, nil, nil, nil, nil, nil, nil
        end
      end
    end
    _in.targets = _rx
  end
  local function _sJ(_sK, _sL, _sM, _sN)
    if _sN ~= nil and _sK.kind == 'jungle' and _sK.wx ~= nil and _sK.nextWPos ~= nil and _sN < _sK.nextWPos and _sN >= _sK.nextWPos - 1.0 and _sK.liveHp == _sK.wPosHp then
      return _sK.wx, _sK.wy, _sK.wz
    end
    local _sO = _ki(_sL, 'location')
    if _sO == nil then
      return nil
    end
    local _sP, _sQ, _sR = _kp(_ki(_sO, 'x')), _kp(_ki(_sO, 'y')), _kp(_ki(_sO, 'z'))
    if not _sP or not _sQ or not _sR then
      return nil
    end
    _sP, _sQ, _sR = _sP * 0.001, _sQ * 0.001, _sR * 0.001
    if _sN ~= nil and _sK.kind == 'jungle' then
      _sK.wx, _sK.wy, _sK.wz = _sP, _sQ, _sR
      _sK.nextWPos = _sN + 0.15
      _sK.wPosHp = _sK.liveHp
    end
    if _sM and _sK.linker ~= nil then
      local _sS = _sK.linkerTf
      if _sS == nil then
        _sS = _ki(_sK.linker, 'myTransform')
        _sK.linkerTf = _sS
      end
      local _sU = _sS and _ki(_sS, 'position') or nil
      if _sU ~= nil then
        local _sV, _sW, _sX = _kp(_ki(_sU, 'x')), _kp(_ki(_sU, 'y')), _kp(_ki(_sU, 'z'))
        if _sV and _sW and _sX and _iG(_sV - _sP) < 8 and _iG(_sX - _sR) < 8 then
          return _sV, _sW, _sX
        end
      end
    end
    return _sP, _sQ, _sR
  end
  local function _sY(_sZ, _s_, _t0, _t1, _t2, _t3, _t4, _t5, _t6)
    local _t7, _t8, _t9 = _sJ(_sZ, _s_, _t5, _t6)
    if not _t7 then
      return nil
    end
    local _ta, _tb = pcall(_jl, _t0, _t7, _t8 + _t4, _t9)
    if not _ta or _tb == nil then
      return nil
    end
    local _tc, _td, _te = _tb.x, _tb.y, _tb.z
    if not _kn(_tc) or not _kn(_td) or not _kn(_te) or _te <= _t3 then
      return nil
    end
    if _tc < -100 or _tc > _t1 + 100 or _td < -120 or _td > _t2 + 100 then
      return nil
    end
    return _tc, _td
  end
  local function _tf(_tg, _th, _ti, _tj, _tk)
    if not _tg.sHas or _iG(_th - _tg.sx) > _tk or _iG(_ti - _tg.sy) > _tk then
      _tg.sx, _tg.sy = _th, _ti
      _tg.sHas = true
    else
      _tg.sx = _tg.sx + (_th - _tg.sx) * _tj
      _tg.sy = _tg.sy + (_ti - _tg.sy) * _tj
    end
    return _tg.sx, _tg.sy
  end
  local function _tl(_tm, _tn, _to, _tp, _tq, _tr)
    if _tr or not _tm.skHas or _iG(_tn - _tm.skX) > _tq or _iG(_to - _tm.skY) > _tq then
      _tm.skX, _tm.skY = _tn, _to
      _tm.skHas = true
    else
      _tm.skX = _tm.skX + (_tn - _tm.skX) * _tp
      _tm.skY = _tm.skY + (_to - _tm.skY) * _tp
    end
    return _tm.skX, _tm.skY
  end
  local function _ts(_tt, _tu, _tv, _tw, _tx, _ty)
    local _tz, _tA = pcall(_im.GameObject, _tt, typeof(_im.RectTransform))
    if not _tz then
      local _tB = CS.System.Array.CreateInstance(typeof(CS.System.Type), 1)
      _tB:SetValue(typeof(_im.RectTransform), 0)
      _tA = _im.GameObject(_tt, _tB)
    end
    _tA.layer = 5
    local _tC = _tA.transform
    if _tu then
      _tC:SetParent(_tu, false)
    end
    _tC.anchorMin = _im.Vector2(0, 0)
    _tC.anchorMax = _im.Vector2(0, 0)
    _tC.pivot = _im.Vector2(0, 0)
    _tC.anchoredPosition = _im.Vector2(_tv, _tw)
    _tC.sizeDelta = _im.Vector2(_tx, _ty)
    return _tA, _tC
  end
  local function _tD(_tE, _tF, _tG, _tH)
    local _tI, _tJ = _ts(_tE, _tF, 0, 0, _tG, _tH)
    _tJ.anchorMin = _im.Vector2(0.5, 0.5)
    _tJ.anchorMax = _im.Vector2(0.5, 0.5)
    _tJ.pivot = _im.Vector2(0.5, 0.5)
    _tJ.anchoredPosition = _im.Vector2(0, 0)
    return _tI, _tJ
  end
  local function _tK(_tL, _tM, _tN, _tO, _tP, _tQ, _tR)
    local _tS, _tT = _ts(_tL, _tM, _tN, _tO, _tP, _tQ)
    local _tU = _tS:AddComponent(typeof(_im.UI.Image))
    _tU.color = _tR
    _tU.raycastTarget = false
    return _tS, _tT, _tU
  end
  local function _tV(_tW, _tX, _tY, _tZ, _t_, _u0, _u1, _u2)
    local _u3, _u4 = _ts(_tW, _tX, _tY, _tZ, _t_, _u0)
    local _u5 = _u3:AddComponent(typeof(_im.UI.Text))
    _u5.font = _in.font
    _u5.fontSize = _u1 or 10
    if _u2 then
      pcall(function ()
        _u5.fontStyle = _im.FontStyle.Bold
      end)
    end
    _u5.alignment = _im.TextAnchor.MiddleCenter
    _u5.raycastTarget = false
    _u5.supportRichText = false
    _u5.horizontalOverflow = _im.HorizontalWrapMode.Overflow
    _u5.verticalOverflow = _im.VerticalWrapMode.Overflow
    _u5.color = _it
    _u5.text = ''
    return _u5
  end
  local function _u6()
    if not (_in.useSliced and _ku(_in.boxSprite) and _ku(_in.boxTex)) then
      _in.boxTex, _in.boxSprite, _in.useSliced = nil, nil, false
      pcall(function ()
        local _u7 = _im.Texture2D(16, 16)
        pcall(function ()
          _u7.filterMode = _im.FilterMode.Point
        end)
        pcall(function ()
          _u7.wrapMode = _im.TextureWrapMode.Clamp
        end)
        local _u8 = _im.Color(0, 0, 0, 0)
        local _u9 = _im.Color(0, 0, 0, 0.88)
        local _ua = _im.Color(0, 0, 0, 0.72)
        for _ub = 0, 15 do
          for _uc = 0, 15 do
            local _ud = _iL(_uc, _ub, 15 - _uc, 15 - _ub)
            if _ud == 0 then
              _u7:SetPixel(_uc, _ub, _u9)
            elseif _ud == 1 or _ud == 2 then
              _u7:SetPixel(_uc, _ub, _it)
            elseif _ud == 3 then
              _u7:SetPixel(_uc, _ub, _ua)
            else
              _u7:SetPixel(_uc, _ub, _u8)
            end
          end
        end
        _u7:Apply()
        pcall(_im.Object.DontDestroyOnLoad, _u7)
        local _ue = _im.Sprite.Create(_u7, _im.Rect(0, 0, 16, 16), _im.Vector2(0.5, 0.5), 100, 0, _im.SpriteMeshType.FullRect, _im.Vector4(4, 4, 4, 4))
        if _ue ~= nil then
          pcall(_im.Object.DontDestroyOnLoad, _ue)
          _in.boxTex, _in.boxSprite, _in.useSliced = _u7, _ue, true
        else
          pcall(_im.Object.Destroy, _u7)
        end
      end)
    end if not _ku(_in.ringSprite) then
      pcall(function ()
        local _uf = 48
        local _ug, _uh = _uf * 0.5, _uf * 0.5
        local _ui = _im.Texture2D(_uf, _uf)
        local _uj = _im.Color(0, 0, 0, 0)
        for _uk = 0, _uf - 1 do
          local _ul = (_uk + 0.5) - _uh
          for _um = 0, _uf - 1 do
            local _un = (_um + 0.5) - _ug
            local _uo = _iM(_un * _un + _ul * _ul)
            if _uo >= 22.0 and _uo <= 23.6 then
              local _up = 1 - _iG(_uo - 22.8) / 0.9
              _ui:SetPixel(_um, _uk, _im.Color(0, 0, 0, _iK(0, _iL(0.92, _up))))
            elseif _uo >= 19.6 and _uo < 22.0 then
              local _uq = 1
              if _uo < 20.4 then
                _uq = (_uo - 19.6) / 0.8
              end
              _ui:SetPixel(_um, _uk, _im.Color(1.0, 0.24, 0.30, _iK(0, _iL(1, _uq))))
            else
              _ui:SetPixel(_um, _uk, _uj)
            end
          end
        end
        _ui:Apply()
        pcall(_im.Object.DontDestroyOnLoad, _ui)
        local _ur = _im.Sprite.Create(_ui, _im.Rect(0, 0, _uf, _uf), _im.Vector2(0.5, 0.5))
        if _ur ~= nil then
          pcall(_im.Object.DontDestroyOnLoad, _ur)
          _in.ringTex, _in.ringSprite = _ui, _ur
        end
      end)
    end if not _ku(_in.dotSprite) then
      pcall(function ()
        local _us = 20
        local _ut = _us * 0.5
        local _uu = _im.Texture2D(_us, _us)
        local _uv = _im.Color(0, 0, 0, 0)
        local _uw = _im.Color(0.06, 0.02, 0.03, 0.96)
        local _ux = _im.Color(1.0, 1.0, 1.0, 1.0)
        for _uy = 0, _us - 1 do
          local _uz = (_uy + 0.5) - _ut
          for _uA = 0, _us - 1 do
            local _uB = (_uA + 0.5) - _ut
            local _uC = _iM(_uB * _uB + _uz * _uz)
            if _uC <= 7.4 then
              _uu:SetPixel(_uA, _uy, _ux)
            elseif _uC <= 9.4 then
              local _uD = _iK(0, _iL(1, (9.4 - _uC) / 2.0))
              _uu:SetPixel(_uA, _uy, _im.Color(_uw.r, _uw.g, _uw.b, _uD * 0.96))
            else
              _uu:SetPixel(_uA, _uy, _uv)
            end
          end
        end
        _uu:Apply()
        pcall(_im.Object.DontDestroyOnLoad, _uu)
        local _uE = _im.Sprite.Create(_uu, _im.Rect(0, 0, _us, _us), _im.Vector2(0.5, 0.5))
        if _uE ~= nil then
          pcall(_im.Object.DontDestroyOnLoad, _uE)
          _in.dotTex, _in.dotSprite = _uu, _uE
        end
      end)
    end if not _ku(_in.circleFillSprite) then
      pcall(function ()
        local _uF = 32
        local _uG = _uF * 0.5
        local _uH = _im.Texture2D(_uF, _uF)
        local _uI = _im.Color(0, 0, 0, 0)
        for _uJ = 0, _uF - 1 do
          local _uK = (_uJ + 0.5) - _uG
          for _uL = 0, _uF - 1 do
            local _uM = (_uL + 0.5) - _uG
            local _uN = _iM(_uM * _uM + _uK * _uK)
            if _uN <= 14.4 then
              _uH:SetPixel(_uL, _uJ, _it)
            elseif _uN <= 15.6 then
              local _uO = _iK(0, _iL(1, (15.6 - _uN) / 1.2))
              _uH:SetPixel(_uL, _uJ, _im.Color(1.0, 1.0, 1.0, _uO))
            else
              _uH:SetPixel(_uL, _uJ, _uI)
            end
          end
        end
        _uH:Apply(false, true)
        pcall(_im.Object.DontDestroyOnLoad, _uH)
        local _uP = _im.Sprite.Create(_uH, _im.Rect(0, 0, _uF, _uF), _im.Vector2(0.5, 0.5))
        if _uP ~= nil then
          pcall(_im.Object.DontDestroyOnLoad, _uP)
          _in.circleFillTex, _in.circleFillSprite = _uH, _uP
        end
      end)
    end
  end local function _uQ()
    if _ku(_in.root) then
      return true
    end
    _in.font = nil
    for _uR, _uT in ipairs({ 'LegacyRuntime.ttf', 'Arial.ttf' }) do
      local _uU, _uV = pcall(_im.Resources.GetBuiltinResource, typeof(_im.Font), _uT)
      if _uU and _ku(_uV) then
        _in.font = _uV
        break
      end
    end
    if not _in.font then
      return false
    end
    _u6()
    local _uW, _uX = _ts('VitvangSC1Menu', nil, 0, 0, 0, 0)
    _in.root = _uW
    local _uY = _uW:AddComponent(typeof(_im.Canvas))
    _uY.renderMode = _im.RenderMode.ScreenSpaceOverlay
    _uY.sortingOrder = 60
    _uY.overrideSorting = true
    _uY.pixelPerfect = false
    _in.canvas = _uY
    _in.lastScale = -1
    local _uZ, _u_ = _ts('VitvangSC1Menu', _uX, 0, 0, 0, 0)
    _u_.anchorMin = _im.Vector2(0, 0)
    _u_.anchorMax = _im.Vector2(1, 1)
    _u_.pivot = _im.Vector2(0, 0)
    _u_.offsetMin = _im.Vector2(0, 0)
    _u_.offsetMax = _im.Vector2(0, 0)
    pcall(function ()
      local _v0 = _uZ:AddComponent(typeof(_im.Canvas))
      _v0.overrideSorting = false
      _v0.pixelPerfect = false
    end)
    _in.boxRoot = _u_
    local _v1, _v4 = _ts('VitvangSC1Menu', _uX, 0, 0, 0, 0)
    _v4.anchorMin = _im.Vector2(0, 0)
    _v4.anchorMax = _im.Vector2(1, 1)
    _v4.pivot = _im.Vector2(0, 0)
    _v4.offsetMin = _im.Vector2(0, 0)
    _v4.offsetMax = _im.Vector2(0, 0)
    pcall(function ()
      local _v5 = _v1:AddComponent(typeof(_im.Canvas))
      _v5.overrideSorting = false
      _v5.pixelPerfect = false
    end)
    _in.skillRoot = _v4
    local _v6, _v7 = _ts('VitvangSC1Menu', _uX, 0, 0, 0, 0)
    _v7.anchorMin = _im.Vector2(0, 0)
    _v7.anchorMax = _im.Vector2(1, 1)
    _v7.pivot = _im.Vector2(0, 0)
    _v7.offsetMin = _im.Vector2(0, 0)
    _v7.offsetMax = _im.Vector2(0, 0)
    pcall(function ()
      local _v8 = _v6:AddComponent(typeof(_im.Canvas))
      _v8.overrideSorting = false
      _v8.pixelPerfect = false
    end)
    _in.mmDotRoot = _v7
    local _v9, _va = _ts('VitvangSC1Menu', _uX, 0, 0, 0, 0)
    _va.anchorMin = _im.Vector2(0, 0)
    _va.anchorMax = _im.Vector2(1, 1)
    _va.pivot = _im.Vector2(0, 0)
    _va.offsetMin = _im.Vector2(0, 0)
    _va.offsetMax = _im.Vector2(0, 0)
    pcall(function ()
      local _vb = _v9:AddComponent(typeof(_im.Canvas))
      _vb.overrideSorting = false
      _vb.pixelPerfect = false
    end)
    _in.aimLineRoot = _va
    local _vc, _vd, _ve = _tK('AimLine247', _va, 0, 0, 100, 2.6, _iB)
    _vd.pivot = _im.Vector2(0, 0.5)
    _vc:SetActive(false)
    _in.aimLine = {
      go = _vc,
      rt = _vd,
      img = _ve,
      active = false,
      lx1 = -9999,
      ly1 = -9999,
      llen = -1,
      lang = -9999,
      lcol = nil
    }
    local _vf, _vg, _vh = _tK('AimDot247', _va, 0, 0, 9, 9, _iB)
    _vg.pivot = _im.Vector2(0.5, 0.5)
    if _ku(_in.dotSprite) then
      _vh.sprite = _in.dotSprite
    end
    _vf:SetActive(false)
    _in.aimDot = {
      go = _vf,
      rt = _vg,
      img = _vh,
      active = false,
      lx = -9999,
      ly = -9999,
      lcol = nil
    }
    local _vi, _vj = _ts('VitvangSC1Menu', _uX, 318, -64, 246, 56)
    _vj.anchorMin = _im.Vector2(0, 1)
    _vj.anchorMax = _im.Vector2(0, 1)
    _vj.pivot = _im.Vector2(0, 1)
    _vj.anchoredPosition = _im.Vector2(318, -64)
    _vj.sizeDelta = _im.Vector2(246, 56)
    pcall(function ()
      local _vk = _vi:AddComponent(typeof(_im.Canvas))
      _vk.overrideSorting = false
      _vk.pixelPerfect = false
    end)
    _vi:SetActive(false)
    _in.enemyBarGo = _vi
    _in.enemyBarRoot = _vj
    _in.enemyBarLastX = 390
    _in.enemyBarActive = false
    _in.enemyBarSlots = {}
    return true
  end function _in.makeEnemyBarSlot(_vl)
    local _vm = (_vl - 1) * 48 + 24
    local _vn, _vo = _ts('EBSlot' .. _vl, _in.enemyBarRoot, _vm, -28, 46, 54)
    _vo.anchorMin = _im.Vector2(0, 1)
    _vo.anchorMax = _im.Vector2(0, 1)
    _vo.pivot = _im.Vector2(0.5, 0.5)
    _vo.anchoredPosition = _im.Vector2(_vm, -28)
    local _vp, _vq, _vr = _tK('AvBg', _vo, 0, 2, 36, 36, _ip)
    _vq.anchorMin = _im.Vector2(0.5, 0.5)
    _vq.anchorMax = _im.Vector2(0.5, 0.5)
    _vq.pivot = _im.Vector2(0.5, 0.5)
    _vq.anchoredPosition = _im.Vector2(0, 2)
    if _ku(_in.circleFillSprite) then
      _vr.sprite = _in.circleFillSprite
    end
    local _vs, _vt, _vu = _tK('Av', _vo, 0, 2, 33, 33, _it)
    _vt.anchorMin = _im.Vector2(0.5, 0.5)
    _vt.anchorMax = _im.Vector2(0.5, 0.5)
    _vt.pivot = _im.Vector2(0.5, 0.5)
    _vt.anchoredPosition = _im.Vector2(0, 2)
    local _vv, _vw, _vx = _tK('Rim', _vo, 0, 2, 38, 38, _io)
    _vw.anchorMin = _im.Vector2(0.5, 0.5)
    _vw.anchorMax = _im.Vector2(0.5, 0.5)
    _vw.pivot = _im.Vector2(0.5, 0.5)
    _vw.anchoredPosition = _im.Vector2(0, 2)
    if _ku(_in.ringSprite) then
      _vx.sprite = _in.ringSprite
    end
    local _vy, _vz, _vA = _tK('UltDia', _vo, 0, 19, 11, 11, _in.colUltCd)
    _vz.anchorMin = _im.Vector2(0.5, 0.5)
    _vz.anchorMax = _im.Vector2(0.5, 0.5)
    _vz.pivot = _im.Vector2(0.5, 0.5)
    _vz.anchoredPosition = _im.Vector2(0, 19)
    pcall(function ()
      _vz.localEulerAngles = _im.Vector3(0, 0, 45)
    end)
    local _vB = _tV('UltTxt', _vo, 0, 19, 28, 14, 10, true)
    _vB.rectTransform.anchorMin = _im.Vector2(0.5, 0.5)
    _vB.rectTransform.anchorMax = _im.Vector2(0.5, 0.5)
    _vB.rectTransform.pivot = _im.Vector2(0.5, 0.5)
    _vB.rectTransform.anchoredPosition = _im.Vector2(0, 19)
    local _vC, _vD, _vE = _tK('SpBdr', _vo, 13, -9, 19, 19, _ix)
    _vD.anchorMin = _im.Vector2(0.5, 0.5)
    _vD.anchorMax = _im.Vector2(0.5, 0.5)
    _vD.pivot = _im.Vector2(0.5, 0.5)
    _vD.anchoredPosition = _im.Vector2(13, -9)
    if _ku(_in.circleFillSprite) then
      _vE.sprite = _in.circleFillSprite
    end
    local _vF, _vG, _vH = _tK('SpIc', _vD, 0, 0, 16, 16, _iv)
    _vG.anchorMin = _im.Vector2(0.5, 0.5)
    _vG.anchorMax = _im.Vector2(0.5, 0.5)
    _vG.pivot = _im.Vector2(0.5, 0.5)
    _vG.anchoredPosition = _im.Vector2(0, 0)
    if _ku(_in.circleFillSprite) then
      _vH.sprite = _in.circleFillSprite
    end
    local _vI, _vJ, _vK = _tK('SpDim', _vD, 0, 0, 16, 16, _iz)
    _vJ.anchorMin = _im.Vector2(0.5, 0.5)
    _vJ.anchorMax = _im.Vector2(0.5, 0.5)
    _vJ.pivot = _im.Vector2(0.5, 0.5)
    _vJ.anchoredPosition = _im.Vector2(0, 0)
    if _ku(_in.circleFillSprite) then
      _vK.sprite = _in.circleFillSprite
    end
    _vI:SetActive(false)
    local _vL = _tV('SpTxt', _vD, 0, 0, 22, 14, 10, true)
    _vL.rectTransform.anchorMin = _im.Vector2(0.5, 0.5)
    _vL.rectTransform.anchorMax = _im.Vector2(0.5, 0.5)
    _vL.rectTransform.pivot = _im.Vector2(0.5, 0.5)
    _vL.rectTransform.anchoredPosition = _im.Vector2(0, 0)
    local _vM, _vN = _tK('HpBg', _vo, 0, -20, 36, 5, _ip)
    _vN.anchorMin = _im.Vector2(0.5, 0.5)
    _vN.anchorMax = _im.Vector2(0.5, 0.5)
    _vN.pivot = _im.Vector2(0.5, 0.5)
    _vN.anchoredPosition = _im.Vector2(0, -20)
    local _vO, _vP, _vQ = _tK('HpFill', _vN, 1, 1, 34, 3, _in.colBarHp)
    _vP.anchorMin = _im.Vector2(0, 0.5)
    _vP.anchorMax = _im.Vector2(0, 0.5)
    _vP.pivot = _im.Vector2(0, 0.5)
    _vP.anchoredPosition = _im.Vector2(1, 0)
    _vn:SetActive(false)
    return {
      go = _vn,
      avImg = _vu,
      rmGo = _vv,
      rmImg = _vx,
      udImg = _vA,
      utTxt = _vB,
      sbImg = _vE,
      siImg = _vH,
      sdGo = _vI,
      stTxt = _vL,
      hfRt = _vP,
      hfImg = _vQ,
      active = false,
      lKey = nil,
      lAvOk = false,
      lAlive = nil,
      lUlt = -999,
      lSpId = -1,
      lSpOk = false,
      lSpVal = -999,
      lHpW = -1,
      lHpCol = nil
    }
  end function _in.updateEnemyBar(_vR, _vS)
    if not _ku(_in.enemyBarGo) then
      return
    end
    local _vT = (_vS == true) and (_in.cfg.enemyBar == true)
    if not _vT then
      if _in.enemyBarActive then
        _in.enemyBarActive = false
        _in.enemyBarGo:SetActive(false)
      end
      return
    end
    if _vR < _in.nextEnemyBarPulse and _vR >= _in.nextEnemyBarPulse - 1.0 then
      return
    end
    _in.nextEnemyBarPulse = _vR + 0.33
    local _vU = (_in.cachedSafeX or 0) / (_in.scale or 1)
    local _vV = _iJ(_vU + 318 + 0.5)
    if _in.enemyBarRoot and _in.enemyBarLastX ~= _vV then
      _in.enemyBarLastX = _vV
      _in.enemyBarRoot.anchoredPosition = _jh(_vV, -64)
    end
    local _vW = _in.enemyBarList
    if not _vW then
      _vW = {}
      _in.enemyBarList = _vW
    end
    local _vX = 0
    for _vY, _vZ in pairs(_in.enemyRoster) do
      _vX = _vX + 1
      _vW[_vX] = _vZ
    end
    for _v_ = _vX + 1, #_vW do
      _vW[_v_] = nil
    end
    if _vX == 0 then
      if _in.enemyBarActive then
        _in.enemyBarActive = false
        _in.enemyBarGo:SetActive(false)
      end
      return
    end
    if _vX > 1 then
      for _w0 = 2, _vX do
        local _w1 = _vW[_w0]
        local _w2 = _w1.id or 0
        local _w3 = _w0 - 1
        while _w3 >= 1 and (_vW[_w3].id or 0) > _w2 do
          _vW[_w3 + 1] = _vW[_w3]
          _w3 = _w3 - 1
        end
        _vW[_w3 + 1] = _w1
      end
    end
    if not _in.enemyBarActive then
      _in.enemyBarActive = true
      _in.enemyBarGo:SetActive(true)
    end
    local _w4 = _iL(5, _vX)
    for _w5 = 1, 5 do
      local _w6 = _in.enemyBarSlots[_w5]
      if _w5 <= _w4 then
        if not _w6 then
          _w6 = _in.makeEnemyBarSlot(_w5)
          _in.enemyBarSlots[_w5] = _w6
        end
        local _w7 = _vW[_w5]
        if not _w6.active then
          _w6.active = true
          _w6.go:SetActive(true)
        end
        if _w6.lKey ~= _w7.heroKey then
          _w6.lKey = _w7.heroKey
          _w6.lAvOk = false
        end
        if not _w6.lAvOk and _w7.heroKey then
          local _w8 = _in.heroSpriteCache[_w7.heroKey]
          if _w8 and _ku(_w8.sprite) then
            if _ob(_w6.avImg, _w8) then
              _w6.lAvOk = true
              if _w6.rmGo then
                _w6.rmGo:SetActive(_w8.isCircular == true)
              end
            end
          end
        end
        local _w9 = (_w7.ebAlive == true)
        if (not _w9) and _w7.skillObs and _w7.skillVals then
          for _wa = 3, 4 do
            local _wb = _w7.skillObs[_wa]
            if _wb and _wb.cd ~= nil and _wb.cd > 0 and _w7.skillIds and _wb.id == _w7.skillIds[_wa] and _wb.at then
              local _wc = _wb.cd - (_vR - _wb.at)
              _w7.skillVals[_wa] = (_wc > 0) and _iH(_wc) or 0
            end
          end
        end
        if _w6.lAlive ~= _w9 then
          _w6.lAlive = _w9
          _w6.avImg.color = _w9 and _it or _iu
          _w6.rmImg.color = _w9 and _io or _in.colDeadRim
        end
        local _wd = _w9 and (_w7.healthRatio or 1.0) or 0
        local _we = _iJ(17 * _iK(0, _iL(1, _wd)) + 0.5) * 2
        if _w6.lHpW ~= _we then
          _w6.lHpW = _we
          _w6.hfRt.sizeDelta = _jh(_we, 3)
        end
        local _wf = (_wd > 0.35 and _in.colBarHp) or (_wd > 0.15 and _ir) or _is
        if _w6.lHpCol ~= _wf then
          _w6.lHpCol = _wf
          _w6.hfImg.color = _wf
        end
        local _wg = _w7.skillVals
        local _wh = _w7.skillIds
        local _wi = (_wg and _wg[3]) or -1
        if _w6.lUlt ~= _wi then
          _w6.lUlt = _wi
          if _wi == 0 then
            _w6.udImg.color = _in.colUltReady
            _w6.utTxt.text = ''
          elseif _wi > 0 then
            _w6.udImg.color = _in.colUltCd
            _w6.utTxt.text = _iQ(_wi)
          else
            _w6.udImg.color = _in.colUltCd
            _w6.utTxt.text = ''
          end
        end
        local _wj = (_wh and _wh[4]) or 0
        if _w6.lSpId ~= _wj then
          _w6.lSpId = _wj
          _w6.lSpOk = false
        end
        if not _w6.lSpOk and _wj > 0 then
          local _wk = _in.spriteCache[_wj]
          if _wk and _ku(_wk.sprite) then
            _w6.siImg.sprite = _wk.sprite
            _w6.siImg.color = _it
            _w6.lSpOk = true
          end
        end
        local _wl = (_wg and _wg[4]) or -1
        if _w6.lSpVal ~= _wl then
          _w6.lSpVal = _wl
          if _wl == 0 then
            _w6.sbImg.color = _iw
            _w6.sdGo:SetActive(false)
            _w6.stTxt.text = ''
          elseif _wl > 0 then
            _w6.sbImg.color = _ix
            _w6.sdGo:SetActive(true)
            _w6.stTxt.text = _iQ(_wl)
          else
            _w6.sbImg.color = _ix
            _w6.sdGo:SetActive(false)
            _w6.stTxt.text = ''
          end
        end
      elseif _w6 and _w6.active then
        _w6.active = false
        _w6.go:SetActive(false)
      end
    end
  end
  local function _wm(_wn)
    local _wo, _wp, _wq = _tK('MmDot' .. _wn, _in.mmDotRoot, 0, 0, 5.5, 5.5, _it)
    _wp.pivot = _im.Vector2(0.5, 0.5)
    if _ku(_in.dotSprite) then
      _wq.sprite = _in.dotSprite
    end
    _wq.color = _io
    _wo:SetActive(false)
    return {
      go = _wo,
      rt = _wp,
      img = _wq,
      active = false,
      lx = -9999,
      ly = -9999,
      sz = 5.5,
      lcol = _io
    }
  end
  local function _wr(_ws, _wt, _wu, _wv, _ww, _wx)
    local _wy = _in.mmDots[_ws]
    if not _wy then
      _wy = _wm(_ws)
      _in.mmDots[_ws] = _wy
    end
    local _wz, _wA = _wt * _ww, _wu * _ww
    if _iG(_wz - _wy.lx) >= 0.45 or _iG(_wA - _wy.ly) >= 0.45 then
      _wy.rt.anchoredPosition = _jh(_wz, _wA)
      _wy.lx, _wy.ly = _wz, _wA
    end
    if _wy.sz ~= _wv then
      _wy.rt.sizeDelta = _jh(_wv, _wv)
      _wy.sz = _wv
    end
    local _wB = _wx or _io
    if _wy.lcol ~= _wB then
      _wy.img.color = _wB
      _wy.lcol = _wB
    end
    if not _wy.active then
      _wy.active = true
      _wy.go:SetActive(true)
    end
  end
  local function _wC()
    if _in.aimLine and _in.aimLine.active then
      _in.aimLine.active = false
      pcall(_jq, _in.aimLine.go, false)
    end
    if _in.aimDot and _in.aimDot.active then
      _in.aimDot.active = false
      pcall(_jq, _in.aimDot.go, false)
    end
    _in.aimLineShown = false
  end
  local function _wD(_wE, _wF, _wG)
    local _wH = _in.hostRec
    if _wH ~= nil and _wH.actor ~= nil and _ki(_wH.actor, 'isRecycled') ~= true then
      local _wI = _wH.ctrl or _kb(_wH.actor, 'ActorControl')
      _wH.ctrl = _wI
      if _ki(_wI, 'IsDeadState') ~= true then
        return _wH
      end
      return nil
    end
    if _wG < _in.nextHostScan and _wG >= _in.nextHostScan - 2.0 then
      return nil
    end
    _in.nextHostScan = _wG + 0.50
    _in.hostRec = nil
    local _wJ = nil
    pcall(function ()
      local _wK = _wF and (_kb(_wF, 'hostPlayer') or _wF) or nil
      local _wL = _wK and (_kb(_wK, 'CaptainLinker') or _kb(_wK, 'Captain') or _kb(_wK, 'actor'))
      local _wM = _mw(_wL)
      if _wM ~= nil and _ki(_wM, 'isRecycled') ~= true then
        _wJ = _wM
      end
      if not _wJ then
        local _wN = _kb(_wE, 'HeroActors')
        if _wN ~= nil then
          local _wO = _kp(_kb(_wN, 'Count') or _kb(_wN, 'Length')) or 0
          for _wP = 0, _iL(_wO, 20) - 1 do
            local _wQ = _mw(_qx(_wN, _wP))
            if _wQ ~= nil and _ki(_wQ, 'isRecycled') ~= true then
              local _wR, _wS = pcall(_iS, _wQ, 'IsHostPlayer')
              if _wR and _wS == true then
                _wJ = _wQ
                break
              end
            end
          end
        end
      end
    end)
    if _wJ ~= nil then
      local _wT = _kp(_ki(_wJ, 'ObjID')) or 0
      _in.hostRec = {
        id = _wT,
        actor = _wJ,
        ctrl = _kb(_wJ, 'ActorControl'),
        val = _kb(_wJ, 'ValueComponent'),
        linker = (_wT > 0) and _my(_wT, _in.source, _wJ) or nil,
        linkerTf = nil,
      }
      if _in.hostRec.linker then
        _in.hostRec.linkerTf = _ki(_in.hostRec.linker, 'myTransform')
      end
      if _ki(_in.hostRec.ctrl, 'IsDeadState') ~= true then
        return _in.hostRec
      end
    end
    return nil
  end
  local _wU = _im.Color(0.96, 0.99, 1.0, 0.90)
  local function _wV(_wW, _wX)
    local _wY = _in.aimBm
    if _wY == nil and _wX >= (_in.nextAimBmCheck or 0) then
      _in.nextAimBmCheck = _wX + 1.0
      local _x2, _x3 = pcall(function ()
        local _wZ = CS and CS.Assets and CS.Assets.Scripts and CS.Assets.Scripts.GameSystem
        local _w_ = _wZ and _wZ.CBattleSystem
        local _x0 = _w_ and (_w_.instance or (_w_.GetInstance and _w_.GetInstance())) or nil
        local _x1 = _x0 and _x0.FightForm
        return _x1 and _x1.m_skillButtonManager or nil
      end)
      _wY = (_x2 and _x3) or nil
      _in.aimBm = _wY
    end
    if not _wY then
      return false, nil, nil
    end
    local _x4 = nil
    local _x5 = _in.aimCurSlotFld
    if _x5 == nil then
      _x4 = _ki(_wY, 'm_currentSkillSlotType')
      if _x4 == nil then
        local _x8, _x9 = pcall(function ()
          local _x6 = _wY:GetType()
          local _x7 = CS.System.Enum.ToObject(typeof(CS.System.Reflection.BindingFlags), 52)
          return _x6 and _x6:GetField('m_currentSkillSlotType', _x7) or false
        end)
        _x5 = (_x8 and _x9) or false
        _in.aimCurSlotFld = _x5
      end
    end
    if _x4 == nil and _x5 and _x5 ~= false then
      local _xa, _xb = pcall(_x5.GetValue, _x5, _wY)
      if _xa then
        _x4 = _xb
      else
        _in.aimBm = nil
        return false, nil, nil
      end
    elseif _x4 == nil then
      _x4 = _ki(_wY, 'm_currentSkillSlotType')
    end
    if _x4 == nil then
      return false, nil, nil
    end
    local _xc
    if _x4 == _in.lastSlotRaw then
      _xc = _in.lastSlotInt
    else
      _xc = _kp(_x4)
      if not _xc then
        local _xd = _iQ(_x4)
        if _xd:find('SLOT_SKILL_EX3', 1, true) then
          _xc = 13
        elseif _xd:find('SLOT_SKILL_1', 1, true) then
          _xc = 1
        elseif _xd:find('SLOT_SKILL_2', 1, true) then
          _xc = 2
        elseif _xd:find('SLOT_SKILL_3', 1, true) then
          _xc = 3
        else
          _xc = -1
        end
      end
      _in.lastSlotRaw = _x4
      _in.lastSlotInt = _xc
    end
    if _xc ~= 1 and _xc ~= 2 and _xc ~= 3 and _xc ~= 13 then
      return false, nil, nil
    end
    local _xe = _wW and (_wW.linker or _wW.actor) or nil
    local _xf = _xe and _ki(_xe, 'SkillControl') or nil
    local _xg = _xf and _ki(_xf, 'SkillSlotArray') or nil
    local _xh = _xg and _ki(_xg, _xc) or nil
    local _xi = _xh and _ki(_xh, 'skillIndicator') or nil
    if _xi then
      local _xj = _ki(_xi, 'rotateDirection') or _ki(_xi, 'useSkillDirection')
      if _xj ~= nil then
        local _xk, _xl = _kp(_ki(_xj, 'x')), _kp(_ki(_xj, 'z'))
        if _xk and _xl then
          local _xm = _iM(_xk * _xk + _xl * _xl)
          if _xm > 0.01 then
            return true, _xk / _xm, _xl / _xm
          end
        end
      end
    end
    return true, nil, nil
  end
  local function _xn(_xo, _xp, _xq, _xr, _xs, _xt, _xu, _xv, _xw, _xx, _xy)
    if not _xx or _xx.active ~= true or (_xx.drawMode ~= 1 and _xx.drawMode ~= 2) then
      _wC()
      return
    end
    if not _in.aimLine or not _ku(_in.aimLine.go) then
      return
    end
    local _xz = _wD(_xo, _xp, _xv)
    if not _xz then
      _wC()
      return
    end
    local _xA, _xB = nil, nil
    if _xx.drawMode == 2 then
      local _xD
      _xD, _xA, _xB = _wV(_xz, _xv)
      if not _xD then
        _wC()
        return
      end
    end
    local _xE, _xF, _xG = _sJ(_xz, _xz.actor, true)
    if not _xE then
      _wC()
      return
    end
    local _xH, _xI = 0, 1
    if _xA and _xB then
      _xH, _xI = _xA, _xB
    else
      local _xJ = _ki(_xz.actor, 'forward')
      if _xJ ~= nil then
        local _xK, _xL = _kp(_ki(_xJ, 'x')), _kp(_ki(_xJ, 'z'))
        if _xK and _xL then
          local _xM = _iM(_xK * _xK + _xL * _xL)
          if _xM > 0.001 then
            _xH, _xI = _xK / _xM, _xL / _xM
          end
        end
      end
    end
    local _xN = (_xx.range and _xx.range > 500) and (_xx.range * 0.001) or 15.0
    local _xO = (_xx.speed and _xx.speed > 500) and (_xx.speed * 0.001) or 20.0
    local _xP = (_xx.delay or 80) * 0.001
    local _xQ = _xx.targetMode or 3
    local _xR = (_xx.noSight == true)
    local _xS, _xT, _xU, _xV = nil, _iP, _iP, false
    local _xW, _xX, _xY = nil, nil, nil
    local _xZ = _in.targets
    for _x_ = 1, #_xZ do
      local _y0 = _xZ[_x_]
      if _y0.kind == 'heroes' then
        local _y1, _y2, _y3
        if _xy then
          _y1, _y2, _y3 = _y0.cAct, _y0.cHp, _y0.cSeen
          if _y1 == nil then
            _y1, _y2 = _mL(_y0, _xv)
            if _y1 ~= nil then
              _y3 = _mF(_y0, _y1, _xv)
            end
          elseif _ki(_y1, 'isRecycled') == true then
            _y1 = nil
          end
        else
          _y1, _y2 = _mL(_y0, _xv)
          if _y1 ~= nil then
            _y3 = _mF(_y0, _y1, _xv)
          end
        end
        if _y1 ~= nil and _y2 and _y2 > 0 then
          if _y3 or _xR then
            local _y4, _y5, _y6 = _sJ(_y0, _y1, _y3)
            if _y4 then
              if _y0.aimPx ~= nil and _y0.aimPt ~= nil then
                local _y7 = _xv - _y0.aimPt
                if _y7 >= 0.008 and _y7 <= 0.15 then
                  local _y8, _y9 = _y4 - _y0.aimPx, _y6 - _y0.aimPz
                  local _ya = _iM(_y8 * _y8 + _y9 * _y9)
                  if _ya < 8.0 then
                    local _yb, _yc = _y8 / _y7, _y9 / _y7
                    local _yd = _iM(_yb * _yb + _yc * _yc)
                    if _yd > 10.5 then
                      local _ye = 10.5 / _yd
                      _yb, _yc = _yb * _ye, _yc * _ye
                    end
                    _y0.aimVx = (_y0.aimVx or _yb) * 0.55 + _yb * 0.45
                    _y0.aimVz = (_y0.aimVz or _yc) * 0.55 + _yc * 0.45
                  else
                    _y0.aimVx, _y0.aimVz = 0, 0
                  end
                elseif _y7 > 0.20 then
                  _y0.aimVx, _y0.aimVz = 0, 0
                end
              end
              _y0.aimPx, _y0.aimPz, _y0.aimPt = _y4, _y6, _xv
              local _yf, _yg = _y4 - _xE, _y6 - _xG
              local _yh = _iM(_yf * _yf + _yg * _yg)
              if _yh > 0.1 and _yh <= _xN then
                local _yi
                if _xQ == 1 then
                  _mT(_y0, _xv, _y2)
                  _yi = _y0.healthRatio or 1.0
                elseif _xQ == 2 then
                  _yi = _yh
                elseif _xQ == 3 then
                  local _yj = _yf * _xH + _yg * _xI
                  if _yj < 0 then
                    _yj = 0
                  end
                  local _yk, _yl = _yf - _xH * _yj, _yg - _xI * _yj
                  _yi = _iM(_yk * _yk + _yl * _yl)
                else
                  _yi = _y2
                end
                if _yi < _xT or (_yi == _xT and _y2 < _xU) then
                  _xS, _xT, _xU, _xV = _y0, _yi, _y2, _y3
                  _xW, _xX, _xY = _y4, _y5, _y6
                end
              end
            end
          end
        end
      end
    end
    if not _xS then
      _wC()
      return
    end
    local _ym, _yn = _xS.aimVx or 0, _xS.aimVz or 0
    if _ym * _ym + _yn * _yn < 0.04 then
      _ym, _yn = 0, 0
    end
    local _yo = _xW + _ym * _xP
    local _yp = _xY + _yn * _xP
    local _yq, _yr = _yo - _xE, _yp - _xG
    local _ys = (_ym * _ym + _yn * _yn) - (_xO * _xO)
    local _yt = 2.0 * (_yq * _ym + _yr * _yn)
    local _yu = _yq * _yq + _yr * _yr
    local _yv = 0
    if _iG(_ys) < 1e-4 then
      if _iG(_yt) > 1e-4 then
        local _yw = -_yu / _yt
        if _yw > 0 then
          _yv = _yw
        end
      end
    else
      local _yx = _yt * _yt - 4.0 * _ys * _yu
      if _yx >= 0 then
        local _yy = _iM(_yx)
        local _yz = 0.5 / _ys
        local _yA = (-_yt - _yy) * _yz
        local _yB = (-_yt + _yy) * _yz
        if _yA > 0 and _yB > 0 then
          _yv = (_yA < _yB) and _yA or _yB
        elseif _yA > 0 then
          _yv = _yA
        elseif _yB > 0 then
          _yv = _yB
        end
      end
    end
    local _yC = _xN / _xO
    if _yv < 0 then
      _yv = 0
    elseif _yv > _yC then
      _yv = _yC
    end
    local _yD = _yo + _ym * _yv
    local _yE = _yp + _yn * _yv
    local _yF, _yG = _yD - _xE, _yE - _xG
    if _iM(_yF * _yF + _yG * _yG) > _xN + 2.0 then
      local _yH, _yI = _yo - _xE, _yp - _xG
      if _iM(_yH * _yH + _yI * _yI) <= _xN + 2.0 then
        _yD, _yE = _yo, _yp
      else
        _yD, _yE = _xW, _xY
      end
    end
    local _yJ, _yK = pcall(_jl, _xq, _xE, _xF + 0.6, _xG)
    local _yL, _yM = pcall(_jl, _xq, _yD, _xX + 0.6, _yE)
    if not (_yJ and _yL and _yK and _yM and _kn(_yK.x) and _kn(_yK.y) and _kn(_yM.x) and _kn(_yM.y)) then
      _wC()
      return
    end
    if _yK.z <= _xt or _yM.z <= _xt then
      _wC()
      return
    end
    local _yN, _yO = _yK.x * _xu, _yK.y * _xu
    local _yP, _yQ = _yM.x * _xu, _yM.y * _xu
    local _yR, _yS = _yP - _yN, _yQ - _yO
    local _yT = _iM(_yR * _yR + _yS * _yS)
    if _yT < 4 or _yT > 2400 then
      _wC()
      return
    end
    local _yU = (_xx.drawMode == 2)
    local _yV = _xV and (_yU and _wU or _iB) or _iC
    local _yW = _yU and 1.8 or 2.6
    local _yX = _iN(_yS, _yR) * _iO
    local _yY = _in.aimLine
    if _iG(_yN - (_yY.lx1 or -9999)) >= 1.0 or _iG(_yO - (_yY.ly1 or -9999)) >= 1.0 then
      _yY.rt.anchoredPosition = _jh(_yN, _yO)
      _yY.lx1, _yY.ly1 = _yN, _yO
    end
    if _iG(_yT - (_yY.llen or -1)) >= 1.5 or _yY.lH ~= _yW then
      _yY.rt.sizeDelta = _jh(_yT, _yW)
      _yY.llen = _yT
      _yY.lH = _yW
    end
    if _iG(_yX - (_yY.lang or -9999)) >= 0.8 then
      _yY.rt.localEulerAngles = _jc(0, 0, _yX)
      _yY.lang = _yX
    end
    if _yY.lcol ~= _yV then
      _yY.img.color = _yV
      _yY.lcol = _yV
    end
    if not _yY.active then
      _yY.active = true
      _yY.go:SetActive(true)
    end
    local _yZ = _in.aimDot
    if _yZ then
      if _iG(_yP - (_yZ.lx or -9999)) >= 1.0 or _iG(_yQ - (_yZ.ly or -9999)) >= 1.0 then
        _yZ.rt.anchoredPosition = _jh(_yP, _yQ)
        _yZ.lx, _yZ.ly = _yP, _yQ
      end
      if _yZ.lcol ~= _yV then
        _yZ.img.color = _yV
        _yZ.lcol = _yV
      end
      if not _yZ.active then
        _yZ.active = true
        _yZ.go:SetActive(true)
      end
    end
    _in.aimLineShown = true
  end
  local function _y_(_z0)
    local _z1, _z2 = _ts('Box' .. _z0, _in.boxRoot, 0, 0, _in.heroBoxW, _in.heroBoxH)
    local _z3 = {
      go = _z1,
      rt = _z2,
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
      lx = -9999,
      ly = -9999,
      lastFill = -1,
    }
    if _in.useSliced and _in.boxSprite ~= nil then
      local _z4 = _z1:AddComponent(typeof(_im.UI.Image))
      _z4.sprite = _in.boxSprite
      _z4.type = _im.UI.Image.Type.Sliced
      _z4.fillCenter = false
      _z4.raycastTarget = false
      _z4.color = _io
      _z4.enabled = false
      _z3.boxImg = _z4
    else
      local _z5, _z6, _z7 = _in.heroBoxW, _in.heroBoxH, 2.0
      _z3.edges = {}
      local _z8 = {
        { 0, 0, _z7, _z6 },
        { _z5 - _z7, 0, _z7, _z6 },
        { 0, 0, _z5, _z7 },
        { 0, _z6 - _z7, _z5, _z7 },
      }
      for _z9 = 1, 4 do
        local _za = _z8[_z9]
        local _zb, _zc, _zd = _tK('Edge' .. _z9, _z2, _za[1], _za[2], _za[3], _za[4], _io)
        _zb:SetActive(false)
        _z3.edges[_z9] = { go = _zb, rt = _zc, im = _zd }
      end
    end
    local _ze = _in.heroAvatarDiam
    local _zf, _zg = _tD('HeroFace', _z2, _ze, _ze)
    local _zh = _zf:AddComponent(typeof(_im.UI.Image))
    _zh.raycastTarget = false
    _zh.preserveAspect = true
    _zh.color = _it
    _zf:SetActive(false)
    local _zi, _zj = _tD('HeroRing', _z2, _ze + 2, _ze + 2)
    local _zk = _zi:AddComponent(typeof(_im.UI.Image))
    _zk.raycastTarget = false
    _zk.color = _it
    if _in.ringSprite ~= nil then
      _zk.sprite = _in.ringSprite
    end
    _zi:SetActive(false)
    _z3.avatar = {
      go = _zf,
      rt = _zg,
      img = _zh,
      ringGo = _zi,
      ringRt = _zj,
      ringImg = _zk,
    }
    local _zl, _zm = _tK('HealthBg', _z2, 0, 0, 0, 0, _ip)
    local _zn, _zo, _zp = _tK('HealthFill', _zm, 1, 1, 0, 0, _iq)
    _z3.health = { go = _zl, rt = _zm, fill = _zo, image = _zp }
    _zl:SetActive(false)
    local _zq = _tV('HealthVal', _z2, -10, 7, _in.jungleBarW + 20, 12, 10, true)
    _z3.healthText = _zq
    _z3.healthTextRt = _zq.rectTransform
    _z3.healthTextGo = _zq.gameObject
    _z3.healthTextGo:SetActive(false)
    _z1:SetActive(false)
    return _z3
  end
  local _zr = 118
  local _zs = 28
  local function _zt(_zu)
    local _zv, _zw = _ts('HeroSkills' .. _zu, _in.skillRoot, 0, 0, _zr, _zs)
    local _zx = {
      go = _zv,
      rt = _zw,
      active = false,
      lx = -9999,
      ly = -9999,
      cells = {},
    }
    for _zy = 1, 4 do
      local _zz = (_zy - 1) * 30
      local _zA, _zB, _zC = _tK('Bdr' .. _zy, _zw, _zz, 0, 28, 28, _ix)
      if _ku(_in.circleFillSprite) then
        _zC.sprite = _in.circleFillSprite
      end
      local _zD, _zE, _zF = _tK('Ico' .. _zy, _zw, _zz + 2, 2, 24, 24, _iv)
      if _ku(_in.circleFillSprite) then
        _zF.sprite = _in.circleFillSprite
      end
      _zF.preserveAspect = true
      local _zG, _zH, _zI = _tK('CdBg' .. _zy, _zw, _zz + 2, 2, 24, 24, _iz)
      if _ku(_in.circleFillSprite) then
        _zI.sprite = _in.circleFillSprite
      end
      local _zJ = _tV('CdTxt' .. _zy, _zw, _zz, 0, 28, 28, 14, true)
      _zx.cells[_zy] = {
        border = _zC,
        icon = _zF,
        cdBgGo = _zG,
        cdBg = _zI,
        text = _zJ,
        id = -1,
        loaded = false,
        sig = nil,
        cdBgActive = true,
        lastFontSize = 14,
      }
    end
    _zv:SetActive(false)
    return _zx
  end
  local function _zK(_zL, _zM)
    if _zL.active ~= _zM then
      _zL.active = _zM
      _zL.go:SetActive(_zM)
    end
  end
  local function _zN(_zO, _zP)
    if _zO.frameVisible == _zP then
      return
    end
    _zO.frameVisible = _zP
    if _zO.boxImg then
      _zO.boxImg.enabled = _zP
    elseif _zO.edges then
      for _zQ = 1, 4 do
        _zO.edges[_zQ].go:SetActive(_zP)
      end
    end
  end
  local function _zR(_zS, _zT, _zU)
    if _zS.avatarActive ~= _zT then
      _zS.avatarActive = _zT
      _zS.avatar.go:SetActive(_zT)
    end
    local _zV = _zT and (_zU == true)
    if _zS.ringActive ~= _zV then
      _zS.ringActive = _zV
      _zS.avatar.ringGo:SetActive(_zV)
    end
  end
  local function _zW(_zX, _zY)
    local _zZ = _zY.heroKey
    if _zX.avatarKey ~= _zZ then
      _zX.avatarKey = _zZ
      _zX.avatarLoaded = false
      _zX.avatar.img.sprite = nil
    end
    if _zX.avatarLoaded and not _ku(_zX.avatar.img.sprite) then
      _zX.avatarLoaded = false
      _zX.avatar.img.sprite = nil
    end
    if not _zX.avatarLoaded and _zZ then
      local _z_ = _in.heroSpriteCache[_zZ]
      if _z_ and _ku(_z_.sprite) then
        if _ob(_zX.avatar.img, _z_) then
          _zX.avatarIsCircular = (_z_.isCircular == true)
          _zX.avatarLoaded = true
        end
      end
    end
    if not _zX.avatarLoaded then
      _zR(_zX, false, false)
      return
    end
    _zR(_zX, true, _zX.avatarIsCircular)
  end
  local function _A0(_A1, _A2, _A3, _A4)
    local _A5 = 1 / (_in.scale or 1)
    local _A6, _A7 = _A3 * _A5, _A4 * _A5
    local _A8 = (_A2.kind == 'jungle')
    local _A9 = (_A2.kind == 'soldier')
    local _Aa = (_A1.kind ~= _A2.kind)
    if _A8 or _A9 then
      _zN(_A1, false)
      _zR(_A1, false, false)
      local _Ab = _A9 and _in.soldierBarW or _in.jungleBarW
      local _Ac = _A9 and 5 or 6
      local _Ad = _A6 - _Ab * 0.5
      local _Ae = _A7 + (_A9 and 12 or 16)
      if _iG(_Ad - _A1.lx) >= 1.2 or _iG(_Ae - _A1.ly) >= 1.2 then
        _A1.rt.anchoredPosition = _jh(_Ad, _Ae)
        _A1.lx, _A1.ly = _Ad, _Ae
      end
      if _Aa then
        _A1.rt.sizeDelta = _im.Vector2(_Ab, 18)
        _A1.health.rt.anchoredPosition = _im.Vector2(0, 0)
        _A1.health.rt.sizeDelta = _im.Vector2(_Ab, _Ac)
        _A1.healthTextRt.anchoredPosition = _im.Vector2(-10, _Ac + 1)
        _A1.healthTextRt.sizeDelta = _im.Vector2(_Ab + 20, 12)
        _A1.healthText.color = _A9 and _in.colSoldierTxt or _it
        _A1.lastFill = -1
        _A1.lastHpInt = -1
        _A1.hpTier = -1
        _A1.lastJTier = -1
      end
      local _Af = _A1.health
      local _Ag = _A2.healthRatio
      if _kn(_Ag) then
        if not _A1.hpActive then
          _A1.hpActive = true
          _Af.go:SetActive(true)
        end
        local _Ah = (_Ab - 2) * _Ag
        if _iG(_Ah - _A1.lastFill) >= 1.5 or _Aa then
          _Af.fill.sizeDelta = _jh(_Ah, _Ac - 2)
          _A1.lastFill = _Ah
        end
        local _Ai = _iJ(_A2.health or 0)
        if _Ai ~= _A1.lastHpInt then
          _A1.healthText.text = _iQ(_Ai)
          _A1.lastHpInt = _Ai
        end
        local _Aj = _A9 and 0 or (_A2.jTier or 1)
        if _Aj ~= _A1.lastJTier or _Aa then
          _A1.lastJTier = _Aj
          _A1.healthText.color = _A9 and _in.colSoldierTxt or ((_Aj == 3 and _in.colJBoss) or (_Aj == 2 and _in.colJBuff) or _it)
        end
        if not _A1.txtActive then
          _A1.txtActive = true
          _A1.healthTextGo:SetActive(true)
        end
        local _Ak = _Ag > 0.6 and 2 or (_Ag > 0.3 and 1 or 0)
        if _Ak ~= _A1.hpTier then
          _A1.hpTier = _Ak
          _Af.image.color = (_Ak == 2 and _iq) or (_Ak == 1 and _ir) or _is
        end
      else
        if _A1.hpActive then
          _A1.hpActive = false
          _Af.go:SetActive(false)
        end
        if _A1.txtActive then
          _A1.txtActive = false
          _A1.healthTextGo:SetActive(false)
        end
      end
      _A1.kind = _A2.kind
      _A1.id = _A2.id
      _zK(_A1, true)
      return
    end
    local _Al = _in.cfg
    local _Am = (_Al.box == true)
    local _An = (_Al.hpBar == true)
    local _Ao = (_Al.hpText == true)
    _zN(_A1, _Am)
    local _Ap, _Aq = _in.heroBoxW, _in.heroBoxH
    local _Ar = _A6 - _Ap * 0.5
    local _As = _A7 - _Aq * 0.5
    if _iG(_Ar - _A1.lx) >= 1.0 or _iG(_As - _A1.ly) >= 1.0 then
      _A1.rt.anchoredPosition = _jh(_Ar, _As)
      _A1.lx, _A1.ly = _Ar, _As
    end
    if _Aa then
      _A1.rt.sizeDelta = _im.Vector2(_Ap, _Aq)
      _A1.health.rt.anchoredPosition = _im.Vector2(-8, 0)
      _A1.health.rt.sizeDelta = _im.Vector2(5, _Aq)
      _A1.healthTextRt.anchoredPosition = _im.Vector2(-10, _Aq + 2)
      _A1.healthTextRt.sizeDelta = _im.Vector2(_Ap + 20, 14)
      _A1.lastFill = -1
      _A1.lastHpInt = -1
      _A1.hpBarTier = -1
      _A1.hpTxtTier = -1
    end
    if _Am then
      _zW(_A1, _A2)
    else
      _zR(_A1, false, false)
    end
    local _At = _A1.health
    local _Au = _A2.healthRatio
    if _kn(_Au) then
      local _Av = _Au > 0.6 and 2 or (_Au > 0.3 and 1 or 0)
      local _Aw = (_Av == 2 and _iq) or (_Av == 1 and _ir) or _is
      if _An then
        if not _A1.hpActive then
          _A1.hpActive = true
          _At.go:SetActive(true)
        end
        local _Ax = (_Aq - 2) * _Au
        if _iG(_Ax - _A1.lastFill) >= 1.5 or _Aa then
          _At.fill.sizeDelta = _jh(3, _Ax)
          _A1.lastFill = _Ax
        end
        if _Av ~= _A1.hpBarTier then
          _At.image.color = _Aw
          _A1.hpBarTier = _Av
        end
      elseif _A1.hpActive then
        _A1.hpActive = false
        _At.go:SetActive(false)
      end
      if _Ao and _kn(_A2.health) and _A2.health > 0 then
        local _Ay = _A2.health
        local _Az = (_Ay >= 1000) and (100000 + _iJ(_Ay / 100 + 0.5)) or _iJ(_Ay + 0.5)
        if _Az ~= _A1.lastHpInt then
          _A1.healthText.text = _jO(_Ay)
          _A1.lastHpInt = _Az
        end
        if _Av ~= _A1.hpTxtTier then
          _A1.healthText.color = _Aw
          _A1.hpTxtTier = _Av
        end
        if not _A1.txtActive then
          _A1.txtActive = true
          _A1.healthTextGo:SetActive(true)
        end
      elseif _A1.txtActive then
        _A1.txtActive = false
        _A1.healthTextGo:SetActive(false)
      end
    else
      if _A1.hpActive then
        _A1.hpActive = false
        _At.go:SetActive(false)
      end
      if _A1.txtActive then
        _A1.txtActive = false
        _A1.healthTextGo:SetActive(false)
      end
    end
    _A1.kind = _A2.kind
    _A1.id = _A2.id
    _zK(_A1, true)
  end
  local function _AA(_AB, _AC, _AD, _AE, _AF, _AG)
    local _AH = _in.scale or 1
    local _AI = 1 / _AH
    local _AJ = _AD * _AI - _zr * 0.5
    local _AK = _AE * _AI
    local _AL = _AF * _AI - _zr - 2
    local _AM = _AG * _AI - _zs - 2
    if _AJ < 2 then
      _AJ = 2
    elseif _AJ > _AL then
      _AJ = _AL
    end
    if _AK < 2 then
      _AK = 2
    elseif _AK > _AM then
      _AK = _AM
    end
    if _iG(_AJ - _AB.lx) >= 1.0 or _iG(_AK - _AB.ly) >= 1.0 then
      _AB.rt.anchoredPosition = _jh(_AJ, _AK)
      _AB.lx, _AB.ly = _AJ, _AK
    end
    local _AN = _AC.skillIds
    local _AO = _AC.skillVals
    local _AP = _AC.skillEst
    for _AQ = 1, 4 do
      local _AR = _AB.cells[_AQ]
      local _AS = _AN and _AN[_AQ] or 0
      local _AT = _AO and _AO[_AQ] or -1
      local _AU = _AP and _AP[_AQ] == true
      if _AR.id ~= _AS then
        _AR.id = _AS
        _AR.icon.sprite = _ku(_in.circleFillSprite) and _in.circleFillSprite or nil
        _AR.loaded = false
        _AR.sig = nil
      end
      if _AR.loaded and not _ku(_AR.icon.sprite) then
        _AR.loaded = false
        _AR.icon.sprite = _ku(_in.circleFillSprite) and _in.circleFillSprite or nil
        _AR.sig = nil
      end
      if not _AR.loaded and _AS > 0 then
        local _AV = _in.spriteCache[_AS]
        if _AV and _ku(_AV.sprite) then
          _AR.icon.sprite = _AV.sprite
          _AR.loaded = true
          _AR.sig = nil
        end
      end
      local _AW = (_AT + 10) * 4 + (_AU and 2 or 0) + (_AR.loaded and 1 or 0)
      if _AR.sig ~= _AW then
        _AR.sig = _AW
        local _AX = (_AT == 0)
        local _AY = (_AT > 0)
        if not _AR.loaded then
          _AR.icon.color = _iv
        elseif _AY or _AT < 0 then
          _AR.icon.color = _iu
        else
          _AR.icon.color = _it
        end
        _AR.border.color = _AX and _iw or ((_AY and _AU) and _iy or _ix)
        if _AX then
          if _AR.cdBgActive then
            _AR.cdBgActive = false
            _AR.cdBgGo:SetActive(false)
          end
          _AR.text.text = ''
        else
          if not _AR.cdBgActive then
            _AR.cdBgActive = true
            _AR.cdBgGo:SetActive(true)
          end
          local _AZ = 14
          if _AT >= 100 then
            _AZ = 12
          elseif _AT < 0 then
            _AZ = 13
          end
          if _AR.lastFontSize ~= _AZ then
            _AR.lastFontSize = _AZ
            _AR.text.fontSize = _AZ
          end
          if _AT > 0 then
            _AR.text.text = _iQ(_AT)
            _AR.text.color = _AU and _iA or _it
          elseif _AT == -2 then
            _AR.text.text = '—'
            _AR.text.color = _it
          else
            _AR.text.text = '?'
            _AR.text.color = _it
          end
        end
      end
    end
    _zK(_AB, true)
  end
  local function _A_()
    for _B0 = 1, #_in.targets do
      local _B1 = _in.targets[_B0]
      if _B1.kind == 'heroes' then
        _l1(_B1)
      end
    end
    for _B2 = 1, #_in.views do
      local _B3 = _in.views[_B2]
      if _B3.active then
        _B3.active = false
        pcall(_jq, _B3.go, false)
      end
    end
    for _B4 = 1, #_in.skillViews do
      local _B5 = _in.skillViews[_B4]
      if _B5.active then
        _B5.active = false
        pcall(_jq, _B5.go, false)
      end
    end
    for _B6 = 1, #_in.mmDots do
      local _B7 = _in.mmDots[_B6]
      if _B7.active then
        _B7.active = false
        pcall(_jq, _B7.go, false)
      end
    end
    _wC()
    if _in.enemyBarGo and _in.enemyBarActive then
      _in.enemyBarActive = false
      pcall(_jq, _in.enemyBarGo, false)
    end
    _in.enemyRoster = {}
    _in.targets = {}
    _in.soldiers = {}
    _in.shown = 0
    _in.skillsShown = 0
    _in.minimapShown = 0
    _in.mmDotsShown = 0
    _in.nextRoster = 0
  end
  local function _B8()
    for _B9 = 1, #_in.targets do
      local _Ba = _in.targets[_B9]
      if _Ba.kind == 'heroes' then
        _l1(_Ba)
      end
    end
    if _in.root then
      pcall(_im.Object.Destroy, _in.root)
    end
    _in.root = nil
    _in.canvas = nil
    _in.boxRoot = nil
    _in.skillRoot = nil
    _in.mmDotRoot = nil
    _in.aimLineRoot = nil
    _in.aimLine = nil
    _in.aimDot = nil
    _in.aimLineShown = false
    _in.enemyBarGo = nil
    _in.enemyBarRoot = nil
    _in.enemyBarSlots = {}
    _in.enemyBarActive = false
    _in.enemyRoster = {}
    _in.aimBm = nil
    _in.views = {}
    _in.skillViews = {}
    _in.mmDots = {}
    _in.targets = {}
    _in.soldiers = {}
    _in.hostRec = nil
    _in.world = nil
    _in.mmDotsShown = 0
    _lo = nil
    _in.lastCamera = nil
    _in.lastScale = -1
    _in.lastPulseTime = nil
    _in._ctxUntil = nil
    _in._ctxCam = nil
    _in._ctxWorld = nil
    _in._ctxHost = nil
    _in._ctxMgr = nil
    _in.spriteCache = {}
    _in.spriteCacheCount = 0
    _in.spriteQueue = {}
    _in.spriteQueued = {}
    _in.heroSpriteCache = {}
    _in.heroSpriteQueue = {}
    _in.heroSpriteQueued = {}
    _in.lastSlotRaw = nil
    _in.lastSlotInt = nil
    _in.aimCurSlotFld = nil
    _in._exclIds = {}
    _in._exclCount = 0
    _in.cachedHostX = nil
    _in.cachedHostZ = nil
    _in.nextLegacyCheck = 0
    _jX = {}
    _jY = 0
    _lU = nil
    _lV = nil
    _in.nextRoster = 0
    _in.shown = 0
    _in.skillsShown = 0
    _in.minimapShown = 0
    pcall(collectgarbage, 'collect')
  end
  local function _Bb(_Bc, _Bd)
    if _in.disposed then
      return
    end
    local _Be = _Bc or _kp(_im.Time.realtimeSinceStartup)
    if not _kn(_Be) then
      return
    end
    if _Be < _in.nextPulse and _Be >= _in.nextPulse - 1.0 then
      return
    end
    _ky(_Be)
    local _Bf = (_ik() == true)
    local _Bg = (type(_il) == 'function') and _il() or nil
    local _Bh = (_Bg ~= nil and _Bg.active == true and (_Bg.drawMode == 1 or _Bg.drawMode == 2))
    if not _Bf and not _Bh then
      if _in.root and (_in.shown > 0 or _in.skillsShown > 0 or _in.minimapShown > 0 or _in.mmDotsShown > 0 or _in.aimLineShown or #_in.targets > 0) then
        _A_()
      end
      return
    end
    _Bd = _Bd or _kp(_im.Time.frameCount)
    if _in.lastFrame == _Bd then
      return
    end
    local _Bi = _in.lastPulseTime and _iK(0.004, _iL(0.05, _Be - _in.lastPulseTime)) or 0.016
    _in.lastPulseTime = _Be
    _in.lastFrame = _Bd
    _in.nextPulse = _Be + _in.minInterval
    local _Bj, _Bk, _Bl, _Bm, _Bn, _Bo = _me(_Be)
    if _Bj == nil then
      if not _lI(_Be) then
        if _in.root then
          _B8()
        end
      elseif _in.root and (_in.shown > 0 or _in.skillsShown > 0 or _in.minimapShown > 0 or _in.mmDotsShown > 0) then
        _A_()
      end
      return
    end
    if _in.world ~= nil and _in.world ~= _Bj then
      _B8()
    end
    _in.world = _Bj
    if not _uQ() then
      return
    end
    if _in.lastCamera ~= _Bm then
      _in.lastCamera = _Bm
      _in.cachedNear = _kp(_ki(_Bm, 'nearClipPlane')) or 0.01
    end
    if _Bn ~= _in.lastSafeW or _Bo ~= _in.lastSafeH then
      _in.lastSafeW, _in.lastSafeH = _Bn, _Bo
      local _Bp = _im.Screen.safeArea
      _in.cachedSw = (_Bp and _Bp.width) or _Bn
      _in.cachedSh = (_Bp and _Bp.height) or _Bo
      _in.cachedSafeX = (_Bp and _Bp.x) or 0
    end
    local _Bq, _Br = _in.cachedSw, _in.cachedSh
    local _Bs = _iK(0.7, _iL(2.4, _iL(_Bq / 1280, _Br / 720)))
    _in.scale = _Bs
    if _iG(_Bs - _in.lastScale) > 0.005 then
      _in.lastScale = _Bs
      _in.canvas.scaleFactor = _Bs
    end
    if _Be >= _in.nextRoster or _Be < _in.nextRoster - 2.0 then
      _in.nextRoster = _Be + 2.0
      _rt(_Bl, _Bk, _Bf)
    end
    local _Bt = 1 - _iI(-30 * _Bi)
    local _Bu = 1 / _Bs
    local _Bv = 180 * _Bs
    local _Bw = 0
    local _Bx = 0
    local _By = 0
    local _Bz = 0
    local _BA = false
    local _BB = _in.targets
    local _BC = _in.cachedNear
    local _BD = _in.cfg
    if _Bf then
      local _BE = (_BD.box == true or _BD.hpBar == true or _BD.hpText == true)
      local _BF = (_BD.skillCd == true)
      local _BG = (_BD.enemyBar == true)
      local _BH = (_BD.heroMm == true)
      local _BI = (_BD.jungle3d == true)
      local _BJ = (_BD.jungleMm == true)
      local _BK = (_BD.bossBuffOnly == true)
      local _BL = _BD.soldierMm == true
      local _BM = (_BD.soldier3d == true)
      _BA = (_BJ or _BL) and (_Be >= _in.nextMmDotPulse or _Be < _in.nextMmDotPulse - 1.0)
      local _BN, _BO = nil, _in.cachedIsMini
      if _BA then
        _in.nextMmDotPulse = _Be + 0.20
        if _BL then
          _in.cachedHostX, _in.cachedHostZ = nil, nil
        end
        local _BP = _in.hostRec
        local _BQ = _Bk and _kb(_Bk, 'hostPlayer') or nil
        local _BR = (_BP and _BP.actor) or (_BQ and _mw(_kb(_BQ, 'Captain') or _kb(_BQ, 'CaptainLinker'))) or (_Bk and _mw(_kb(_Bk, 'Captain') or _kb(_Bk, 'CaptainLinker'))) or nil
        if _BR then
          local _BS, _BT, _BU = _sJ(_BP or {}, _BR, true)
          if not (_BS and _BU) then
            local _BV = _ki(_BR, 'myTransform')
            local _BW = _BV and _ki(_BV, 'position') or nil
            if _BW then
              _BS, _BU = _kp(_ki(_BW, 'x')), _kp(_ki(_BW, 'z'))
            end
          end
          if _BS and _BU then
            _in.cachedHostX, _in.cachedHostZ = _BS, _BU
          end
        end
        local _BX = _in.allyX
        if not _BX then
          _BX = {}
          _in.allyX = _BX
        end
        local _BY = _in.allyZ
        if not _BY then
          _BY = {}
          _in.allyZ = _BY
        end
        local _BZ = 0
        local _B_ = (_Bk and (_kb(_Bk, 'hostPlayerCamp') or _kb(_Bk, 'myCamp') or _kb(_Bk, 'hostCamp'))) or (_BQ and _kb(_BQ, 'PlayerCamp')) or nil
        if _B_ == nil and _BR ~= nil then
          local _C0 = _ki(_BR, 'TheActorMeta')
          _B_ = _C0 and _ki(_C0, 'ActorCamp') or nil
        end
        if _B_ == nil and _Bk ~= nil then
          local _C1 = _kp(_kb(_Bk, 'enemyCamp'))
          if _C1 == 1 then
            _B_ = 2
          elseif _C1 == 2 then
            _B_ = 1
          end
        end
        local _C2 = _B_ ~= nil and _qr(_Bl, 'GetCampHeroActors', _B_) or nil
        if _C2 ~= nil then
          local _C3 = _kp(_kb(_C2, 'Count') or _kb(_C2, 'Length')) or 0
          for _C4 = 0, _iL(_C3, 8) - 1 do
            local _C5 = _mw(_qx(_C2, _C4))
            if _C5 ~= nil and _ki(_C5, 'isRecycled') ~= true then
              local _C6 = _ki(_C5, 'ActorControl')
              if not (_C6 ~= nil and _ki(_C6, 'IsDeadState') == true) then
                local _C7 = _ki(_C5, 'location')
                if _C7 ~= nil then
                  local _C8, _C9 = _kp(_ki(_C7, 'x')), _kp(_ki(_C7, 'z'))
                  if _C8 and _C9 then
                    _BZ = _BZ + 1
                    _BX[_BZ] = _C8 * 0.001
                    _BY[_BZ] = _C9 * 0.001
                  end
                end
              end
            end
          end
        end
        if _BZ == 0 and _in.cachedHostX and _in.cachedHostZ then
          _BZ = 1
          _BX[1] = _in.cachedHostX
          _BY[1] = _in.cachedHostZ
        end
        _in.allyN = _BZ
        _BN = _kT()
        if _BN ~= nil and (_Be >= _in.nextMiniCheck or _Be < _in.nextMiniCheck - 1.0) then
          _in.nextMiniCheck = _Be + 0.25
          local _Ca, _Cb = pcall(_iS, _BN, 'IsCurMapInMiniState')
          if _Ca and _Cb ~= nil then
            _in.cachedIsMini = (_Cb == true)
            _BO = _in.cachedIsMini
          end
        end
      end
      local _Cc = (_in.heroBoxH * 0.5) * _Bs
      local _Cd = _zs * _Bs
      local _Ce = _Cc + _in.skillFogGapY * _Bs + _Cd
      local _Cf = _in.skillFootDropY * _Bs + _Cd
      local _Cg = (_Be >= (_in.nextJungleSample or 0) or _Be < (_in.nextJungleSample or 0) - 1.0)
      if _Cg then
        _in.nextJungleSample = _Be + 0.066
      end
      for _Ch = 1, #_BB do
        local _Ci = _BB[_Ch]
        local _Cj, _Ck, _Cl, _Cm
        if _Ci.kind == 'heroes' or _Cg or _Ci.cAct == nil then
          _Cj, _Ck = _mL(_Ci, _Be)
          if _Cj ~= nil then
            _Cl, _Cm = _mF(_Ci, _Cj, _Be)
          end
          _Ci.cAct, _Ci.cHp, _Ci.cSeen, _Ci.cLk = _Cj, _Ck, _Cl, _Cm
        else
          _Cj, _Ck, _Cl, _Cm = _Ci.cAct, _Ci.cHp, _Ci.cSeen, _Ci.cLk
        end
        if _Cj ~= nil then
          if _Ci.kind == 'heroes' then
            if _BF or _BG then
              _pU(_Ci, _Cj, _Cm, _Cl, _Be, (not _BF))
            end
            _Ci.ebAlive = (_Ck ~= nil and _Ck > 0)
            if _BG then
              _mT(_Ci, _Be, _Ck)
            end
            if not _Cl then
              if (not _BG) and (_BH or _BD.hpBar or _BD.hpText) then
                _mT(_Ci, _Be, _Ck)
              end
              if _BH then
                if _l3(_Ci, _Cj, _Cm, _Bt, _Be) then
                  _By = _By + 1
                end
              else
                _l1(_Ci)
              end
              if _BE or _BF then
                local _Cn, _Co = _sY(_Ci, _Cj, _Bm, _Bn, _Bo, _BC, 1.0, false)
                if _Cn ~= nil then
                  _Cn, _Co = _tf(_Ci, _Cn, _Co, _Bt, _Bv)
                  if _BE and _Bw < _in.maxViews then
                    _Bw = _Bw + 1
                    local _Cp = _in.views[_Bw]
                    if not _Cp then
                      _Cp = _y_(_Bw)
                      _in.views[_Bw] = _Cp
                    end
                    _A0(_Cp, _Ci, _Cn, _Co)
                  end
                  if _BF and _Bx < 5 then
                    local _Cq, _Cr = _tl(_Ci, _Cn, _Co - _Ce, _Bt, _Bv, false)
                    _Bx = _Bx + 1
                    local _Cs = _in.skillViews[_Bx]
                    if not _Cs then
                      _Cs = _zt(_Bx)
                      _in.skillViews[_Bx] = _Cs
                    end
                    _AA(_Cs, _Ci, _Cq, _Cr, _Bn, _Bo)
                  end
                else
                  _Ci.sHas = false
                  _Ci.skHas = false
                end
              end
            else
              _Ci.mmForced = false
              _Ci.mmHas = false
              _Ci.mmLastHp = nil
              _Ci.mmHpResyncAt = nil
              _Ci.sHas = false
              if _BF and _Bx < 5 then
                local _Ct, _Cu = _sY(_Ci, _Cj, _Bm, _Bn, _Bo, _BC, _in.skillFootWorldY, true)
                if _Ct ~= nil then
                  local _Cv, _Cw = _tl(_Ci, _Ct, _Cu - _Cf, _Bt, _Bv, true)
                  _Bx = _Bx + 1
                  local _Cx = _in.skillViews[_Bx]
                  if not _Cx then
                    _Cx = _zt(_Bx)
                    _in.skillViews[_Bx] = _Cx
                  end
                  _AA(_Cx, _Ci, _Cv, _Cw, _Bn, _Bo)
                else
                  _Ci.skHas = false
                end
              end
            end
          else
            local _Cy = _Ci.jTier or 1
            if (not _Cl) and ((not _BK) or _Cy >= 2) then
              if _BI and _Bw < _in.maxViews then
                local _Cz, _CA = _sY(_Ci, _Cj, _Bm, _Bn, _Bo, _BC, 1.1, false, _Be)
                if _Cz ~= nil then
                  _Cz, _CA = _tf(_Ci, _Cz, _CA, _Bt, _Bv)
                  if _Cg or not _Ci.healthRatio then
                    _mT(_Ci, _Be, _Ck)
                  end
                  _Bw = _Bw + 1
                  local _CB = _in.views[_Bw]
                  if not _CB then
                    _CB = _y_(_Bw)
                    _in.views[_Bw] = _CB
                  end
                  _A0(_CB, _Ci, _Cz, _CA)
                else
                  _Ci.sHas = false
                end
              end
              if _BA and _BJ and _BN ~= nil and _Bz < _iD then
                local _CC = true
                if _Cm ~= nil then
                  if _ki(_Cm, 'isRecycled') == true or _kp(_ki(_Cm, 'ObjID')) ~= _Ci.id or _ki(_Cm, 'bVisible') == true then
                    _CC = false
                  else
                    _Ci.hadLinker = true
                    local _CD = _ki(_Cm, 'ActorControl')
                    if _CD ~= nil and (_ki(_CD, 'IsDeadState') == true or _ki(_CD, 'IsFakeDead') == true or _ki(_CD, 'bIsLifeDead') == true) then
                      _CC = false
                    end
                  end
                elseif _Ci.hadLinker == true or _Ci.linkerRecycled == true then
                  _CC = false
                end
                if _CC then
                  if _Be >= (_Ci.nextJDeadChk or 0) or _Be < (_Ci.nextJDeadChk or 0) - 2.0 then
                    _Ci.nextJDeadChk = _Be + 0.80
                    local _CE = false
                    local _CF = _Ci.val and _kp(_ki(_Ci.val, 'actorHpTotal')) or nil
                    if _CF ~= nil and _CF <= 100 then
                      _CE = true
                    end
                    if not _CE and _Ci.ctrl ~= nil then
                      local _CG, _CH = pcall(_iS, _Ci.ctrl, 'IsNeedSetDeadState')
                      if _CG and _CH == true then
                        _CE = true
                      end
                    end
                    if not _CE and (not _kn(_Ck) or _Ck <= 0) and _Ci.val ~= nil then
                      local _CI, _CJ = pcall(_iS, _Ci.val, 'GetHpRate')
                      if _CI and _kp(_CJ) ~= nil and _kp(_CJ) <= 0 then
                        _CE = true
                      end
                    end
                    _Ci.jDeadCached = _CE
                  end
                  if _Ci.jDeadCached == true then
                    _CC = false
                  end
                end
                if _CC then
                  local _CK, _CL, _CM = _sJ(_Ci, _Cj, false, _Be)
                  if _CK and _CL > -5 and (_iG(_CK) >= 0.05 or _iG(_CM) >= 0.05) and _iG(_CK) <= 62 and _iG(_CM) <= 62 then
                    local _CN = false
                    local _CO = _in.allyN or 0
                    local _CP, _CQ = _in.allyX, _in.allyZ
                    for _CR = 1, _CO do
                      local _CS, _CT = _CK - _CP[_CR], _CM - _CQ[_CR]
                      if (_CS * _CS + _CT * _CT) <= 272.25 then
                        _CN = true
                        break
                      end
                    end
                    if not _CN then
                      local _CU, _CV = _lt(_BN, _BO, _CK, _CL, _CM, _Bn, _Bo)
                      if _CU then
                        _Bz = _Bz + 1
                        local _CW = (_Cy == 3 and 12.5) or (_Cy == 2 and 10.5) or 8.5
                        local _CX = (_Cy == 3 and _in.colJBoss) or (_Cy == 2 and _in.colJBuff) or _in.colJSmall
                        _wr(_Bz, _CU, _CV, _CW, _Bu, _CX)
                      end
                    end
                  end
                end
              end
            else
              _Ci.sHas = false
            end
          end
        else
          if _Ci.kind == 'heroes' then
            _Ci.ebAlive = false
            _l1(_Ci)
            if _BG and _Ci.skillObs and _Ci.skillVals then
              local _CY, _CZ, _C_, _D0 = _Ci.skillVals, _Ci.skillEst, _Ci.skillObs, _Ci.skillIds
              for _D1 = 3, 4 do
                local _D2 = _C_[_D1]
                if _D2 and _D2.cd ~= nil and _D0 and _D2.id == _D0[_D1] then
                  local _D3 = _D2.cd - (_Be - _D2.at)
                  if _D3 <= 0 then
                    _CY[_D1] = 0
                    _CZ[_D1] = false
                  else
                    _CY[_D1] = _iH(_D3)
                    _CZ[_D1] = true
                  end
                end
              end
            end
          end
        end
      end
      if _BM and _Bw < _in.maxViews then
        local _D4 = _in.soldiers
        local _D5 = 0
        for _D6 = 1, #_D4 do
          if _Bw >= _in.maxViews or _D5 >= 16 then
            break
          end
          local _D7 = _D4[_D6]
          local _D8, _D9, _Da, _Db
          if _Cg or _D7.cAct == nil then
            _D8, _D9 = _mL(_D7, _Be)
            if _D8 ~= nil then
              _Da, _Db = _mF(_D7, _D8, _Be)
            end
            _D7.cAct, _D7.cHp, _D7.cSeen, _D7.cLk = _D8, _D9, _Da, _Db
          else
            _D8, _D9, _Da, _Db = _D7.cAct, _D7.cHp, _D7.cSeen, _D7.cLk
          end
          if _D8 ~= nil and not _Da and _Db and _ki(_Db, 'isRecycled') ~= true and _kp(_ki(_Db, 'ObjID')) == _D7.id and _ki(_Db, 'bVisible') == false then
            local _Dc = true
            local _Dd = _ki(_Db, 'ActorControl')
            if _Dd and (_ki(_Dd, 'IsDeadState') == true or _ki(_Dd, 'IsFakeDead') == true or _ki(_Dd, 'bIsLifeDead') == true) then
              _Dc = false
            elseif _Be >= (_D7.nextJDeadChk or 0) or _Be < (_D7.nextJDeadChk or 0) - 2.0 then
              _D7.nextJDeadChk = _Be + 0.40
              local _De = false
              if _D7.ctrl ~= nil then
                local _Df, _Dg = pcall(_iS, _D7.ctrl, 'IsNeedSetDeadState')
                if _Df and _Dg == true then
                  _De = true
                end
              end
              if not _De and _D7.val ~= nil then
                local _Dh, _Di = pcall(_iS, _D7.val, 'GetHpRate')
                if _Dh and _kp(_Di) ~= nil and _kp(_Di) <= 0 then
                  _De = true
                end
              end
              _D7.jDeadCached = _De
            end
            if _D7.jDeadCached == true then
              _Dc = false
            end
            if _Dc then
              local _Dj, _Dk = _sY(_D7, _D8, _Bm, _Bn, _Bo, _BC, 0.9, false, _Be)
              if _Dj ~= nil then
                _Dj, _Dk = _tf(_D7, _Dj, _Dk, _Bt, _Bv)
                if _Cg or not _D7.healthRatio then
                  _mT(_D7, _Be, _D9)
                end
                _Bw = _Bw + 1
                _D5 = _D5 + 1
                local _Dl = _in.views[_Bw]
                if not _Dl then
                  _Dl = _y_(_Bw)
                  _in.views[_Bw] = _Dl
                end
                _A0(_Dl, _D7, _Dj, _Dk)
              else
                _D7.sHas = false
              end
            else
              _D7.sHas = false
            end
          else
            _D7.sHas = false
          end
        end
      end
      if _BA and _BL and _BN ~= nil and _Bz < _iD then
        local _Dm = _in.soldiers
        for _Dn = 1, #_Dm do
          if _Bz >= _iD then
            break
          end
          local _Do = _Dm[_Dn]
          local _Dp, _Dq = _in.cachedHostX, _in.cachedHostZ
          local _Dr = _mL(_Do, _Be)
          if _Dr ~= nil then
            local _Ds, _Dt = _mF(_Do, _Dr, _Be)
            if not _Ds and _Dt and _ki(_Dt, 'isRecycled') ~= true and _kp(_ki(_Dt, 'ObjID')) == _Do.id and _ki(_Dt, 'bVisible') == false then
              local _Du = _ki(_Dt, 'ActorControl')
              local _Dv = _Du and (_ki(_Du, 'IsDeadState') == true or _ki(_Du, 'IsFakeDead') == true or _ki(_Du, 'bIsLifeDead') == true)
              if not _Dv then
                if _Be >= (_Do.nextJDeadChk or 0) or _Be < (_Do.nextJDeadChk or 0) - 2.0 then
                  _Do.nextJDeadChk = _Be + 0.60
                  local _Dw = false
                  if _Do.ctrl ~= nil then
                    local _Dx, _Dy = pcall(_iS, _Do.ctrl, 'IsNeedSetDeadState')
                    if _Dx and _Dy == true then
                      _Dw = true
                    end
                  end
                  _Do.jDeadCached = _Dw
                end
                if _Do.jDeadCached ~= true then
                  local _Dz, _DA, _DB = _sJ(_Do, _Dr, false)
                  if _Dz and (_iG(_Dz) >= 0.05 or _iG(_DB) >= 0.05) and _iG(_Dz) <= 68 and _iG(_DB) <= 68 and _DA > -10 then
                    if (not _Dp or not _Dq) or ((_Dz - _Dp) ^ 2 + (_DB - _Dq) ^ 2 > 90.25) then
                      local _DC, _DD = _lt(_BN, _BO, _Dz, _DA, _DB, _Bn, _Bo)
                      if _DC then
                        _Bz = _Bz + 1
                        _wr(_Bz, _DC, _DD, 7.0, _Bu, _in.colJSmall)
                      end
                    end
                  end
                end
              end
            end
          end
        end
      end
    else
      for _DE = 1, #_BB do
        local _DF = _BB[_DE]
        if _DF.kind == 'heroes' then
          _DF.cAct, _DF.cHp, _DF.cSeen, _DF.cLk = nil, nil, nil, nil
          if _DF.mmForced then
            _l1(_DF)
          end
        end
      end
      local _DG = _in.soldiers
      for _DH = 1, #_DG do
        local _DI = _DG[_DH]
        _DI.cAct, _DI.cHp, _DI.cSeen, _DI.cLk, _DI.sHas = nil, nil, nil, nil, false
      end
    end
    for _DJ = _Bw + 1, #_in.views do
      _zK(_in.views[_DJ], false)
    end
    for _DK = _Bx + 1, #_in.skillViews do
      _zK(_in.skillViews[_DK], false)
    end
    if (not _Bf) or (not (_BD.jungleMm == true or _BD.soldierMm == true)) or _BA then
      for _DL = _Bz + 1, #_in.mmDots do
        local _DM = _in.mmDots[_DL]
        if _DM.active then
          _DM.active = false
          _DM.go:SetActive(false)
        end
      end
      _in.mmDotsShown = _Bz
    end
    pcall(_in.updateEnemyBar, _Be, _Bf)
    _xn(_Bl, _Bk, _Bm, _Bn, _Bo, _BC, _Bu, _Be, _Bi, _Bg, _Bf)
    _in.shown = _Bw
    _in.skillsShown = _Bx
    _in.minimapShown = _By
    if _Bf then
      _pL(_Be)
    end
  end
  function _in.setConfig(_DN, _DO)
    if type(_DN) == 'table' then
      for _DP, _DQ in pairs(_DN) do
        _in.cfg[_DP] = (_DQ == true)
      end
    elseif type(_DN) == 'string' then
      _in.cfg[_DN] = (_DO == true)
    end
    if _in.cfg.heroMm == false then
      for _DR = 1, #_in.targets do
        local _DS = _in.targets[_DR]
        if _DS.kind == 'heroes' then
          _l1(_DS)
        end
      end
    end
    _in.nextRoster = 0
  end
  function _in.pulse(_DT, _DU)
    if _in.busy then
      return
    end
    _in.busy = true
    local _DV = pcall(_Bb, _DT, _DU)
    _in.busy = false
    if not _DV then
      pcall(_A_)
    end
  end
  _in.suppressLegacy = _ky
  function _in.clear()
    pcall(_A_)
  end
  function _in.destroy()
    _in.disposed = true
    pcall(_B8)
  end
  return _in
end
