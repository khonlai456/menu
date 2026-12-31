local function _Ux(_Uy)
  local _qSeed = { 3863959090, 3687871736 }
  local _Uz = {
    _qS = _qSeed,
    lastTurbo = false,
    nextWatchdog = 0,
    nextPump = 0,
    nextUiSync = 0,
  }
  local function _UA(_UB)
    local _UC = _UB or _b.Time.realtimeSinceStartup
    local _UD = rawget(_G, 'VitduckCheckToR15')
    if (not _Uz.silencedDone) or (type(_UD) == 'table' and type(_UD.quickEquip) == 'table' and not _UD.quickEquip.__lwsSilenced) then
      _Uz.silencedDone = true
      _c3()
    end
    if type(_at.lwsQe) ~= 'table' then
      _at.lwsQe = _DW(_Uy)
    end
    local _UE = _at.lwsQe
    local _UF = _by()
    _Uz.lastTurbo = _UF
    if not _UF then
      if _UE.status ~= 'Đang tắt' then
        _UE.status = 'Đang tắt'
      end
      return
    end
    if _UC >= _Uz.nextWatchdog or _UC < _Uz.nextWatchdog - 2.0 then
      _Uz.nextWatchdog = _UC + 1.0
      _c3()
      if _b.PlayerPrefs.GetInt('vitduck.QuickEquip.Enabled.R33', 0) ~= 1 then
        _b.PlayerPrefs.SetInt('vitduck.QuickEquip.Enabled.R33', 1)
      end
      if rawget(_G, '__LWS_NATIVE_V534') == true and _b.PlayerPrefs.GetInt('LWS2K6.Qe.Enabled', 0) ~= 1 then
        _b.PlayerPrefs.SetInt('LWS2K6.Qe.Enabled', 1)
      end
    end
    local _UG = (_UE.pending ~= nil or _UE.recovery ~= nil)
    local _UH = _UG and 0.025 or 0.05
    if _UC >= _Uz.nextPump or _UC < _Uz.nextPump - 2.0 then
      _Uz.nextPump = _UC + _UH
      pcall(_UE.fastTick)
    end
    if _UC >= _Uz.nextUiSync or _UC < _Uz.nextUiSync - 2.0 then
      _Uz.nextUiSync = _UC + 0.35
      if _y and _y.refreshEquipStatus then
        pcall(_y.refreshEquipStatus)
      end
    end
  end
  function _Uz.pulse(_UI)
    pcall(_UA, _UI)
  end
  return _Uz
end
local function _UJ(_UK)
  local _curveLut = { 0x83, 0x0e, 0x91, 0x4f, 0xf3, 0x53, 0x9f, 0x51 }
  local _UL = {
    _cL = _curveLut,
    heroId = 0,
    nextHeroScan = 0,
    nextTick = 0,
    logicCache = nil,
    logicUntil = 0,
    ref = nil,
    bulletRef = nil,
    lSkillRef = nil,
    slotEnum = nil,
    slotEnumType = nil,
    bsType = nil,
    giType = nil,
    camBasisAt = 0,
    camUx = 1,
    camUz = 0,
    camVx = 0,
    camVz = 1,
    camDet = 1,
    s2HoldSec = 0.168,
    lastSlot = 0,
    lastSkillEndAt = 0,
    lastNonS3 = 0,
    s3EndAt = 0,
    confirmWait = false,
    pendingS3FollowS1 = false,
    pendingPostS2AA = false,
    s2CancelAt = 0,
    s2CdStartAt = 0,
    aaKickCount = 0,
    aaKickAt = 0,
    sidestepActive = false,
    sidestepDoneForSkill = false,
    sidestepSlot = 0,
    sidestepStartAt = 0,
    sidestepPulse = 0,
    sidestepDirX = 0,
    sidestepDirZ = 0,
    sidestepSign = false,
    curUseSlot = -1,
    curUseStartAt = 0,
    curUseFinished = false,
    lastCurSkillObj = nil,
    lastFinSlot = -1,
    lastFinAt = 0,
    logicSlotReady = { [1] = nil, [2] = nil, [13] = nil },
    prevCdMs = { [1] = -1, [2] = -1, [13] = -1 },
    prevCdAt = 0,
    passiveAAHitAt = 0,
    chargeCtxIsCharging = false,
    chargeCtxSlot = -1,
    chargeCtxTimeMs = 0,
    aaStartAt = 0,
    aaFinishAt = 0,
    aaBulletSpawnAt = 0,
    s2BulletSpawnAt = 0,
    s3BulletSpawnAt = 0,
    s2BulletCountSinceCast = 0,
    seenBullets = {},
    seenBulletCount = 0,
    wasAttacking = false,
    lastHumanTapAt = 0,
    attackLatchUntil = 0,
    lastAttackPulseAt = 0,
    lastCastAt = { [1] = 0, [2] = 0, [13] = 0 },
    failedCastAt = { [1] = 0, [2] = 0, [13] = 0 },
    pending = nil,
    status = 'Đang tắt',
  }
  local _UM = { [595] = true, [798] = true }
  local _UN = 59542
  local _UO = 8.5 * 8.5
  local _UP = 8.5 * 8.5
  local _UQ = 8.5 * 8.5
  local _UR = 8.5 * 8.5
  local _US = 3.0 * 3.0
  local _UT = 0.650
  local _UU = 1.500
  local _UV = 0.040
  local _UW = 0.168
  local _UX = 0.360
  local _UY = 0.145
  local _UZ = 0.205
  local _U_ = 0.010
  local _V0 = 0.015
  local _V1 = 0.031
  local _V2 = 0.200
  local _V3 = 0.250
  local _V4 = 0.065
  local _V5 = 0.045
  local _V6 = 1.199
  local _V7 = 600
  local _V8 = 1.0472
  local _V9 = 0.05236
  local _Va = 0.220
  local _Vb = 0.250
  local _Vc = 0.080
  local _Vd = 0.120
  local _Ve = 0.185
  local _Vf = 0.045
  local _Vg = 0.055
  local _Vh = 0.260
  local function _Vi(_Vj, _Vk)
    if _Vj == nil then
      return nil
    end
    return _Vj[_Vk]
  end
  local function _Vl(_Vm, _Vn)
    if _Vm == nil then
      return nil
    end
    local _Vo, _Vp = pcall(_Vi, _Vm, _Vn)
    return _Vo and _Vp or nil
  end
  local function _Vq(_Vr, ...)
    if type(_Vr) ~= 'function' and type(_Vr) ~= 'userdata' then
      return nil
    end
    local _Vs, _Vt = pcall(_Vr, ...)
    return _Vs and _Vt or nil
  end
  local function _Vu(_Vv)
    if _Vv == nil then
      return nil
    end
    local _Vw, _Vx = pcall(typeof, _Vv)
    if _Vw and _Vx ~= nil then
      return _Vx
    end
    return nil
  end
  local function _Vy(_Vz)
    if _Vz == nil then
      return nil
    end
    local _VA = _Vl(_Vz, 'HasValue')
    if _VA == false then
      return nil
    end
    local _VB = _Vl(_Vz, 'handle')
    if _VB ~= nil then
      return _VB
    end
    return _Vz
  end
  local function _VC(_VD)
    if _VD == nil then
      return nil
    end
    local _VE = tonumber(_VD)
    if _VE ~= nil and _VE == _VE then
      return _VE
    end
    local _VF, _VG = pcall(function ()
      return _VD:ToInt()
    end)
    if _VF then
      local _VH = tonumber(_VG)
      if _VH ~= nil and _VH == _VH then
        return _VH
      end
    end
    local _VI = tonumber(tostring(_VD))
    if _VI ~= nil and _VI == _VI then
      return _VI
    end
    return nil
  end
  local function _VJ(_VK)
    if _VK == nil then
      return -1
    end
    if _UL.slotEnum then
      if _VK == _UL.slotEnum[0] then
        return 0
      end
      if _VK == _UL.slotEnum[1] then
        return 1
      end
      if _VK == _UL.slotEnum[2] then
        return 2
      end
      if _VK == _UL.slotEnum[13] then
        return 13
      end
      if _VK == _UL.slotEnum[17] then
        return 17
      end
    end
    local _VL = tonumber(_VK)
    if _VL ~= nil then
      return _VL
    end
    local _VM = tostring(_VK)
    if _VM:find('SLOT_SKILL_0', 1, true) then
      return 0
    end
    if _VM:find('SLOT_SKILL_EX3', 1, true) then
      return 13
    end
    if _VM == 'SLOT_SKILL_1' or _VM:match('SLOT_SKILL_1$') or _VM:match('SLOT_SKILL_1%D') then
      return 1
    end
    if _VM == 'SLOT_SKILL_2' or _VM:match('SLOT_SKILL_2$') or _VM:match('SLOT_SKILL_2%D') then
      return 2
    end
    if _VM == 'SLOT_SKILL_3' or _VM:match('SLOT_SKILL_3$') or _VM:match('SLOT_SKILL_3%D') then
      return 3
    end
    if _VM:find('SLOT_SKILL_VALID', 1, true) then
      return 17
    end
    return -1
  end
  local function _VN(_VO)
    local _VP = _Vl(_Vl(_Vl(CS, 'System'), 'Reflection'), 'BindingFlags')
    if _VP then
      local _VQ, _VR = pcall(function ()
        return CS.System.Enum.ToObject(typeof(_VP), _VO)
      end)
      if _VQ and _VR ~= nil then
        return _VR
      end
    end
    return _VO
  end
  local function _VS(_VT, _VU, _VV, _VW)
    if not _VT then
      return nil
    end
    local _VX = _VW and 56 or 52
    local _VY, _VZ = pcall(function ()
      return _VT:GetMethods(_VN(_VX))
    end)
    if not _VY or not _VZ then
      _VY, _VZ = pcall(function ()
        return _VT:GetMethods()
      end)
    end
    if not _VY or not _VZ then
      return nil
    end
    local _V_ = tonumber(_Vl(_VZ, 'Length')) or 0
    for _W0 = 0, _V_ - 1 do
      local _W1 = _VZ[_W0]
      if _W1 and _Vl(_W1, 'Name') == _VU then
        if _VV == nil then
          return _W1
        end
        local _W2, _W3 = pcall(function ()
          return _W1:GetParameters()
        end)
        local _W4 = (_W2 and _W3 and tonumber(_Vl(_W3, 'Length'))) or -1
        if _W4 == _VV then
          return _W1
        end
      end
    end
    return nil
  end
  local function _W5(_W6, _W7, _W8)
    if not _W6 then
      return nil
    end
    local _W9 = _W8 and 56 or 52
    local _Wa, _Wb = pcall(function ()
      return _W6:GetField(_W7, _VN(_W9))
    end)
    if _Wa and _Wb ~= nil then
      return _Wb
    end
    _Wa, _Wb = pcall(function ()
      return _W6:GetField(_W7)
    end)
    if _Wa and _Wb ~= nil then
      return _Wb
    end
    return nil
  end
  local function _Wc(_Wd, _We, _Wf)
    if not _Wd then
      return nil
    end
    local _Wg = _Wf and 56 or 52
    local _Wh, _Wi = pcall(function ()
      return _Wd:GetProperty(_We, _VN(_Wg))
    end)
    if _Wh and _Wi ~= nil then
      return _Wi
    end
    _Wh, _Wi = pcall(function ()
      return _Wd:GetProperty(_We)
    end)
    if _Wh and _Wi ~= nil then
      return _Wi
    end
    return nil
  end
  local function _Wj(_Wk)
    return {
      [0] = CS.System.Enum.ToObject(_Wk, 0),
      [1] = CS.System.Enum.ToObject(_Wk, 1),
      [2] = CS.System.Enum.ToObject(_Wk, 2),
      [13] = CS.System.Enum.ToObject(_Wk, 13),
      [17] = CS.System.Enum.ToObject(_Wk, 17),
    }
  end
  local function _Wl()
    if _UL.slotEnum then
      return _UL.slotEnum
    end
    local _Wm = nil
    local _Wn, _Wo = pcall(function ()
      return CS.Assets.Scripts.GameLogic.SkillSlotType
    end)
    if _Wn and _Wo then
      _Wm = _Vu(_Wo)
    end
    if not _Wm then
      local _Wp, _Wq = pcall(function ()
        return CS.NucleusDrive.Logic.SkillSlotType
      end)
      if _Wp and _Wq then
        _Wm = _Vu(_Wq)
      end
    end
    if not _Wm then
      _Wm = _Vq(function ()
        return CS.System.Type.GetType('Assets.Scripts.GameLogic.SkillSlotType, Assembly-CSharp')
      end) or _Vq(function ()
        return CS.System.Type.GetType('NucleusDrive.Logic.SkillSlotType, Assembly-CSharp')
      end)
    end
    if not _Wm then
      return nil
    end
    _UL.slotEnumType = _Wm
    local _Wr, _Ws = pcall(_Wj, _Wm)
    if _Wr and _Ws then
      _UL.slotEnum = _Ws
    end
    return _UL.slotEnum
  end
  local function _Wt(_Wu, _Wv)
    if _UL.ref and _UL.ref.ready then
      return _UL.ref
    end
    if not _Wu then
      return nil
    end
    local _WD = pcall(function ()
      local _Ww = typeof(CS.System.Object)
      local _Wx = {
        defaultFlags = _VN(0),
        args0 = CS.System.Array.CreateInstance(_Ww, 0),
        args1 = CS.System.Array.CreateInstance(_Ww, 1),
        args2 = CS.System.Array.CreateInstance(_Ww, 2),
        args2Start = CS.System.Array.CreateInstance(_Ww, 2),
      }
      _Wx.args2Start:SetValue(nil, 0)
      local _Wy = _Wu:GetType()
      _Wx.cancelCharge = _VS(_Wy, 'CancleChargeSkill', 1, false) or _VS(_Wy, 'CancelChargeSkill', 1, false)
      _Wx.startCharge = _VS(_Wy, 'StartChargeSkill', 2, false)
      _Wx.setCharging = _VS(_Wy, 'set_IsCharging', 1, false)
      _Wx.sendAttack = _VS(_Wy, 'SendUseCommonAttack', 2, false)
      _Wx.curSlotFld = _W5(_Wy, 'm_currentSkillSlotType', false)
      _Wx.chargingSlotFld = _W5(_Wy, 'm_chargingSkillSlot', false)
      if not _UL.slotEnum and _Wx.cancelCharge then
        local _Wz, _WA = pcall(function ()
          return _Wx.cancelCharge:GetParameters()
        end)
        if _Wz and _WA and (tonumber(_Vl(_WA, 'Length')) or 0) >= 1 then
          local _WB = _Vl(_WA[0], 'ParameterType')
          if _WB then
            _UL.slotEnumType = _WB
            _UL.slotEnum = _Wj(_WB)
          end
        end
      end
      if not _UL.slotEnum then
        _Wl()
      end
      if _Wv then
        local _WC = _Wv:GetType()
        _Wx.sendUseSkill = _VS(_WC, 'SendRequestUseSkill', 0, false)
        _Wx.chargingSkill = _VS(_WC, 'ChargingSkill', 1, false)
      end
      _Wx.ready = (_Wx.cancelCharge ~= nil) and (_Wx.sendUseSkill ~= nil) and (_UL.slotEnum ~= nil)
      _UL.ref = _Wx
    end)
    return (_WD and _UL.ref and _UL.ref.ready) and _UL.ref or nil
  end
  local function _WE(_WF)
    if _UL.bulletRef then
      return _UL.bulletRef
    end
    if not _WF then
      return nil
    end
    local _WH, _WI = pcall(function ()
      local _WG = _WF:GetType()
      if not _WG then
        return nil
      end
      return {
        ownerFld = _W5(_WG, 'm_bulletOwner', false),
        skillFld = _W5(_WG, 'm_bulletSkill', false),
        getSkillMeth = _VS(_WG, 'GetBulletSkill', 0, false),
      }
    end)
    if _WH and _WI and (_WI.ownerFld or _WI.skillFld or _WI.getSkillMeth) then
      _UL.bulletRef = _WI
      return _WI
    end
    return nil
  end
  local function _WJ(_WK)
    if _UL.lSkillRef ~= nil then
      return _UL.lSkillRef
    end
    if not _WK then
      return nil
    end
    local _WO, _WP = pcall(function ()
      local _WL = _WK:GetType()
      if not _WL then
        return false
      end
      local _WM = _W5(_WL, 'chargeSkillContext', false)
      local _WN = _WM and _Vl(_WM, 'FieldType') or nil
      return {
        ctxFld = _WM,
        isChgFld = _WN and _W5(_WN, 'isCharging', false) or nil,
        timeFld = _WN and _W5(_WN, 'chargingTime', false) or nil,
        slotFld = _WN and _W5(_WN, 'skillSlot', false) or nil,
      }
    end)
    _UL.lSkillRef = (_WO and _WP) or false
    return _UL.lSkillRef
  end
  local function _WQ(_WR, _WS)
    local _WT = _UL.ref
    if not _WT or not _WR or _WS == nil then
      return nil
    end
    return _WR:Invoke(_WS, _WT.defaultFlags, nil, _WT.args0, nil)
  end
  local function _WU(_WV, _WW, _WX)
    local _WY = _UL.ref
    if not _WY or not _WV or _WW == nil then
      return nil
    end
    _WY.args1:SetValue(_WX, 0)
    return _WV:Invoke(_WW, _WY.defaultFlags, nil, _WY.args1, nil)
  end
  local function _WZ(_W_, _X0, _X1, _X2)
    local _X3 = _UL.ref
    if not _X3 or not _W_ or _X0 == nil then
      return nil
    end
    _X3.args2:SetValue(_X1, 0)
    _X3.args2:SetValue(_X2, 1)
    return _W_:Invoke(_X0, _X3.defaultFlags, nil, _X3.args2, nil)
  end
  local function _X4()
    local _X5 = _Vl(_Vl(_Vl(CS, 'Assets'), 'Scripts'), 'GameLogic')
    local _X6 = _X5 and _Vl(_X5, 'GameInput') or nil
    if _X6 and _Vu(_X6) then
      local _X7 = _Vl(_X6, 'instance')
      if _X7 ~= nil then
        return _X7
      end
      local _X8 = _Vl(_X6, 'GetInstance')
      if _X8 ~= nil then
        _X7 = _Vq(_X8)
        if _X7 ~= nil then
          return _X7
        end
      end
    end
    local _X9 = _UL.giType
    if not _X9 then
      _X9 = (_X6 and _Vu(_X6)) or _Vq(function ()
        return CS.System.Type.GetType('Assets.Scripts.GameLogic.GameInput, Assembly-CSharp')
      end)
      _UL.giType = _X9
    end
    if not _X9 then
      return nil
    end
    local _Xe, _Xf = pcall(function ()
      local _Xa = _Wc(_X9, 'instance', true) or _Wc(_X9, 'Instance', true)
      if _Xa then
        local _Xb = _Xa:GetValue(nil, nil)
        if _Xb ~= nil then
          return _Xb
        end
      end
      local _Xc = _VS(_X9, 'GetInstance', 0, true) or _VS(_X9, 'get_instance', 0, true)
      if _Xc then
        local _Xd = _Xc:Invoke(nil, nil)
        if _Xd ~= nil then
          return _Xd
        end
      end
      return nil
    end)
    return (_Xe and _Xf) or nil
  end
  local function _Xg()
    if _UL.joyScript ~= nil then
      return _UL.joyScript
    end
    local _Xh = _UL.fightForm
    if not _Xh then
      return nil
    end
    local _Xi, _Xj = pcall(function ()
      return _Xh:GetJoystick()
    end)
    if _Xi and _Xj ~= nil then
      _UL.joyScript = _Xj
      return _Xj
    end
    if _UL.ffJoyFld == nil then
      local _Xk, _Xl = pcall(function ()
        return _W5(_Xh:GetType(), '_joystick', false)
      end)
      _UL.ffJoyFld = (_Xk and _Xl) or false
    end
    if _UL.ffJoyFld then
      local _Xm, _Xn = pcall(function ()
        return _UL.ffJoyFld:GetValue(_Xh)
      end)
      if _Xm and _Xn ~= nil then
        _UL.joyScript = _Xn
        return _Xn
      end
    end
    return nil
  end
  local function _Xo(_Xp)
    local _Xq = _Xg()
    if _Xq ~= nil then
      if _UL.joyRef == nil then
        local _Xs, _Xt = pcall(function ()
          local _Xr = _Xq:GetType()
          if not _Xr then
            return false
          end
          return {
            ptrFld = _W5(_Xr, 'm_curPointerId', false),
            axisFld = _W5(_Xr, 'm_axis', false),
          }
        end)
        _UL.joyRef = (_Xs and _Xt) or false
      end
      local _Xu = _UL.joyRef
      local _Xv, _Xw = pcall(function ()
        return _Xq:GetAxis()
      end)
      if (not _Xv or _Xw == nil) and _Xu and _Xu.axisFld then
        _Xv, _Xw = pcall(function ()
          return _Xu.axisFld:GetValue(_Xq)
        end)
      end
      if _Xv and _Xw ~= nil then
        local _Xx = tonumber(_Vl(_Xw, 'x')) or 0
        local _Xy = tonumber(_Vl(_Xw, 'y')) or 0
        if (_Xx * _Xx + _Xy * _Xy) > 0.0025 then
          return true
        end
      end
      if _Xu and _Xu.ptrFld then
        local _Xz, _XA = pcall(function ()
          return _Xu.ptrFld:GetValue(_Xq)
        end)
        if _Xz and _XA ~= nil then
          if type(_XA) == 'number' then
            return true
          end
          if _Vl(_XA, 'HasValue') == true then
            return true
          end
        end
      end
      return false
    end
    if _UL.sidestepActive or ((_UL.lastTickNow or 0) - (_UL.sidestepStopAt or 0)) < 0.30 then
      return false
    end
    if not _Xp then
      return false
    end
    local _XB = _Vl(_Xp, 'MoveInput')
    if _XB == nil then
      return false
    end
    local _XC = tonumber(_Vl(_XB, 'x')) or 0
    local _XD = tonumber(_Vl(_XB, 'z')) or 0
    return (_XC * _XC + _XD * _XD) > 100
  end
  local function _XE(_XF, _XG, _XH, _XI, _XJ)
    if not _XF then
      return false
    end
    if (_XJ - _UL.camBasisAt) >= 0.5 or _UL.camBasisAt <= 0 then
      local _XU = pcall(function ()
        local _XK = CS.UnityEngine.Vector2(0, 0)
        local _XL = CS.UnityEngine.Vector2(1, 0)
        local _XM = CS.UnityEngine.Vector2(0, 1)
        local _XN = _XF:CalcDirectionByTouchPosition(_XK, _XL)
        local _XO = _XF:CalcDirectionByTouchPosition(_XK, _XM)
        local _XP, _XQ = tonumber(_XN.x) or 0, tonumber(_XN.z) or 0
        local _XR, _XS = tonumber(_XO.x) or 0, tonumber(_XO.z) or 0
        local _XT = _XP * _XS - _XQ * _XR
        if math.abs(_XT) > 1e-3 then
          _UL.camUx, _UL.camUz, _UL.camVx, _UL.camVz, _UL.camDet = _XP, _XQ, _XR, _XS, _XT
          _UL.camBasisAt = _XJ
        end
      end)
      if not _XU and _UL.camBasisAt <= 0 then
        return false
      end
    end
    local _XV = _UL.camDet
    if math.abs(_XV) <= 1e-3 then
      return false
    end
    local _XW = math.atan2 or math.atan
    local _XX = ((_XI % 2) == 1) and _V9 or -_V9
    local _XY = _XW(_XH, _XG) + _XX
    local _XZ, _X_ = math.cos(_XY), math.sin(_XY)
    local _Y0 = (_XZ * _UL.camVz - _X_ * _UL.camVx) / _XV
    local _Y1 = (_UL.camUx * _X_ - _UL.camUz * _XZ) / _XV
    local _Y2 = math.sqrt(_Y0 * _Y0 + _Y1 * _Y1)
    if _Y2 < 1e-6 or _Y2 ~= _Y2 then
      return false
    end
    _Y0, _Y1 = _Y0 / _Y2, _Y1 / _Y2
    return pcall(function ()
      _XF:SendMoveDirection(CS.UnityEngine.Vector2(0, 0), CS.UnityEngine.Vector2(_Y0, _Y1))
    end)
  end
  local function _Y3(_Y4, _Y5)
    if not _UL.sidestepActive then
      return
    end
    _UL.sidestepActive = false
    _UL.sidestepSlot = 0
    _UL.sidestepStopAt = _UL.lastTickNow or 0
    if _Y4 and not _Y5 then
      pcall(function ()
        _Y4:SendStopMove(nil, true)
      end)
    end
  end
  local function _Y6(_Y7, _Y8, _Y9, _Ya, _Yb, _Yc, _Yd)
    if not _Y7 or not _Y9 or not _Yb then
      return false
    end
    local _Ye, _Yf = _Yb - _Y9, _Yc - _Ya
    local _Yg = math.sqrt(_Ye * _Ye + _Yf * _Yf)
    if _Yg < 0.30 then
      return false
    end
    local _Yh = math.atan2 or math.atan
    local _Yi = _Yh(_Yf, _Ye)
    _UL.sidestepSign = not _UL.sidestepSign
    local _Yj = _Yi + (_UL.sidestepSign and _V8 or -_V8)
    local _Yk, _Yl = math.cos(_Yj), math.sin(_Yj)
    if _XE(_Y7, _Yk, _Yl, 0, _Yd) then
      _UL.sidestepActive = true
      _UL.sidestepDoneForSkill = true
      _UL.sidestepSlot = _Y8
      _UL.sidestepStartAt = _Yd
      _UL.sidestepPulse = 1
      _UL.sidestepDirX = _Yk
      _UL.sidestepDirZ = _Yl
      return true
    end
    return false
  end
  local function _Ym(_Yn)
    local _Yo = rawget(_G, 'VitduckCheckToR15')
    local _Yp = _Yo and _Yo.enemySkills
    if _Yp and _Yp.api and _Yp.api.logic then
      local _Yq, _Yr = pcall(_Yp.api.logic, _Yn)
      if _Yq and _Yr then
        return _Yr
      end
    end
    if _UL.logicUntil and _Yn < _UL.logicUntil and _Yn >= _UL.logicUntil - 0.5 then
      return _UL.logicCache
    end
    _UL.logicUntil = _Yn + 0.5
    _UL.logicCache = nil
    local _YB, _YC = pcall(function ()
      local _Ys = typeof(CS.NucleusDrive.Logic.LLogicCore)
      local _Yt = _Ys and _Ys.BaseType and _Ys.BaseType:GetField('s_instance', 56)
      local _Yu = _Yt and _Yt:GetValue(nil)
      local _Yv = _Vl(_Yu, 'instances')
      _Yv = _Vl(_Yv, 'Context') or _Yv
      local _Yw = tonumber(_Vl(_Yv, 'Count') or _Vl(_Yv, 'Length'))
      if not _Yw or _Yw < 0 or _Yw > 16 then
        return nil
      end
      local _Yx = nil
      for _Yy = 0, _Yw - 1 do
        local _Yz = _Vl(_Yv, _Yy)
        local _YA = _Vl(_Yz, 'DeskBattleLogic') or _Vl(_Yz, 'mainBattleLogic')
        if _YA then
          if _Yx then
            return nil
          end
          _Yx = _YA
        end
      end
      return _Yx
    end)
    if _YB and _YC then
      _UL.logicCache = _YC
    end
    return _UL.logicCache
  end
  local function _YD(_YE, _YF, _YG, _YH)
    local _YI = { [1] = _YE, [2] = _YF, [13] = _YG }
    if _UL.prevCdAt > 0 then
      local _YJ = (_YH - _UL.prevCdAt) * 1000.0
      if _YJ >= 1.0 and _YJ <= 500.0 then
        local _YK = 0
        for _YL, _YM in ipairs({ 1, 2, 13 }) do
          local _YN = _UL.prevCdMs[_YM]
          local _YO = _YI[_YM]
          if _YN ~= nil and _YN > 0 and _YO ~= nil and _YO >= 0 then
            local _YP = _YN - (_YO + _YJ)
            if _YP > _YK then
              _YK = _YP
            end
          end
        end
        if _YK >= _V7 then
          _UL.passiveAAHitAt = _YH
        end
        if (_UL.prevCdMs[2] == nil or _UL.prevCdMs[2] <= 0) and (_YF ~= nil and _YF > 0) then
          _UL.s2CdStartAt = _YH
        end
      end
    end
    for _YQ, _YR in ipairs({ 1, 2, 13 }) do
      if _YI[_YR] ~= nil and _YI[_YR] >= 0 and _YI[_YR] <= 600000 then
        _UL.prevCdMs[_YR] = _YI[_YR]
      end
    end
    _UL.prevCdAt = _YH
  end
  local function _YS(_YT, _YU, _YV)
    local _YW, _YX, _YY = nil, nil, nil
    local _YZ = false
    _UL.chargeCtxIsCharging = false
    _UL.chargeCtxSlot = -1
    _UL.chargeCtxTimeMs = 0
    local _Y_ = _Ym(_YV)
    local _Z0 = _Y_ and _Vl(_Y_, 'gameActorMgr')
    local _Z1 = tonumber(_Vl(_YT, 'ObjID')) or 0
    if _Z0 and _Z1 > 0 then
      _YZ = true
      local _Z2, _Z3 = pcall(function ()
        return _Z0:GetActor(_Z1)
      end)
      local _Z4 = _Z2 and _Vy(_Z3) or nil
      local _Z5 = _Z4 and _Vl(_Z4, 'SkillControl') or nil
      if _Z5 then
        local _Z6 = _Vl(_Z5, 'SkillSlotArray')
        if _Z6 then
          for _Z7, _Z8 in ipairs({ 1, 2, 13 }) do
            local _Z9, _Za = pcall(function ()
              return _Z6[_Z8]
            end)
            if _Z9 and _Za ~= nil then
              local _Zb = _Vl(_Za, 'IsCDReady')
              if _Zb ~= nil then
                _UL.logicSlotReady[_Z8] = (_Zb == true)
              end
              local _Zc = _VC(_Vl(_Za, 'CurSkillCD'))
              if _Zc ~= nil and _Zc >= 0 and _Zc <= 600000 then
                if _Z8 == 1 then
                  _YW = _Zc
                elseif _Z8 == 2 then
                  _YX = _Zc
                elseif _Z8 == 13 then
                  _YY = _Zc
                end
              end
            end
          end
        end
        local _Zd = _WJ(_Z5)
        if _Zd and _Zd.ctxFld then
          local _Ze, _Zf = pcall(function ()
            return _Zd.ctxFld:GetValue(_Z5)
          end)
          if _Ze and _Zf ~= nil then
            if _Zd.isChgFld then
              local _Zg, _Zh = pcall(function ()
                return _Zd.isChgFld:GetValue(_Zf)
              end)
              if _Zg then
                _UL.chargeCtxIsCharging = (_Zh == true)
              end
            end
            if _UL.chargeCtxIsCharging then
              if _Zd.slotFld then
                local _Zi, _Zj = pcall(function ()
                  return _Zd.slotFld:GetValue(_Zf)
                end)
                if _Zi then
                  _UL.chargeCtxSlot = _VJ(_Zj)
                end
              end
              if _Zd.timeFld then
                local _Zk, _Zl = pcall(function ()
                  return _Zd.timeFld:GetValue(_Zf)
                end)
                if _Zk then
                  _UL.chargeCtxTimeMs = tonumber(_Zl) or 0
                end
              end
            end
          end
        end
        local _Zm = _Vl(_Z5, 'CurUseSkill')
        if _Zm ~= nil then
          local _Zn = _Vl(_Zm, 'skillContext')
          local _Zo = _VJ(_Zn and _Vl(_Zn, 'SlotType'))
          local _Zp = _Vl(_Zm, 'isFinish')
          if _Zp == nil then
            _Zp = _Vq(function ()
              return _Zm:get_isFinish()
            end)
          end
          local _Zq = _Vl(_Zm, 'CurAction')
          local _Zr = (_Zq ~= nil and _Vl(_Zq, 'HasValue') == false)
          local _Zs = (_Zp == true) or _Zr
          if _Zm ~= _UL.lastCurSkillObj or _Zo ~= _UL.curUseSlot then
            if _UL.curUseSlot >= 0 and not _UL.curUseFinished then
              _UL.lastFinSlot = _UL.curUseSlot
              _UL.lastFinAt = _YV
              if _UL.curUseSlot == 0 then
                _UL.aaFinishAt = _YV
              end
            end
            _UL.curUseStartAt = _YV
            if _Zo == 0 then
              _UL.aaStartAt = _YV
            end
          end
          if _Zs and (not _UL.curUseFinished or _Zm ~= _UL.lastCurSkillObj) then
            _UL.lastFinSlot = _Zo
            _UL.lastFinAt = _YV
            if _Zo == 0 then
              _UL.aaFinishAt = _YV
            end
          end
          _UL.lastCurSkillObj = _Zm
          _UL.curUseSlot = _Zo
          _UL.curUseFinished = _Zs
        else
          if _UL.curUseSlot >= 0 and not _UL.curUseFinished then
            _UL.lastFinSlot = _UL.curUseSlot
            _UL.lastFinAt = _YV
            if _UL.curUseSlot == 0 then
              _UL.aaFinishAt = _YV
            end
          end
          _UL.lastCurSkillObj = nil
          _UL.curUseSlot = -1
          _UL.curUseFinished = false
        end
      end
      if _UL.seenBulletCount > 64 then
        _UL.seenBullets = {}
        _UL.seenBulletCount = 0
      end
      local _Zt = _Vl(_Z0, 'BulletActors')
      if _Zt then
        local _Zu = tonumber(_Vl(_Zt, 'Count')) or 0
        local _Zv = math.max(0, _Zu - 32)
        for _Zw = _Zu - 1, _Zv, -1 do
          local _Zx = _Vy(_Zt[_Zw])
          if _Zx then
            local _Zy = tonumber(_Vl(_Zx, 'ObjID')) or 0
            if _Zy > 0 and not _UL.seenBullets[_Zy] then
              _UL.seenBullets[_Zy] = true
              _UL.seenBulletCount = _UL.seenBulletCount + 1
              local _Zz = _Vl(_Zx, 'ActorControl')
              if _Zz then
                local _ZA = _Vl(_Zz, 'm_bulletOwner')
                if _ZA == nil then
                  local _ZB = _WE(_Zz)
                  if _ZB and _ZB.ownerFld then
                    local _ZC, _ZD = pcall(function ()
                      return _ZB.ownerFld:GetValue(_Zz)
                    end)
                    if _ZC then
                      _ZA = _ZD
                    end
                  end
                end
                local _ZE = _Vy(_ZA)
                local _ZF = _ZE and tonumber(_Vl(_ZE, 'ObjID')) or 0
                if _ZF == _Z1 then
                  local _ZG = _Vl(_Zz, 'm_bulletSkill') or _Vq(function ()
                    return _Zz:GetBulletSkill()
                  end)
                  if _ZG == nil then
                    local _ZH = _WE(_Zz)
                    if _ZH then
                      if _ZH.skillFld then
                        local _ZI, _ZJ = pcall(function ()
                          return _ZH.skillFld:GetValue(_Zz)
                        end)
                        if _ZI then
                          _ZG = _ZJ
                        end
                      end
                      if _ZG == nil and _ZH.getSkillMeth then
                        local _ZK, _ZL = pcall(_WQ, _ZH.getSkillMeth, _Zz)
                        if _ZK then
                          _ZG = _ZL
                        end
                      end
                    end
                  end
                  local _ZM = _ZG and _Vl(_ZG, 'skillContext') or nil
                  local _ZN = _VJ(_ZM and _Vl(_ZM, 'SlotType'))
                  if _ZN == 0 then
                    _UL.aaBulletSpawnAt = _YV
                  elseif _ZN == 2 then
                    _UL.s2BulletSpawnAt = _YV
                    _UL.s2BulletCountSinceCast = _UL.s2BulletCountSinceCast + 1
                  elseif _ZN == 13 or _ZN == 3 then
                    _UL.s3BulletSpawnAt = _YV
                  end
                end
              end
            end
          end
        end
      end
    end
    if _YU then
      if _YW == nil and _YU[1] then
        _YW = _VC(_Vl(_YU[1], 'CurSkillCD'))
      end
      if _YX == nil and _YU[2] then
        _YX = _VC(_Vl(_YU[2], 'CurSkillCD'))
      end
      if _YY == nil and _YU[13] then
        _YY = _VC(_Vl(_YU[13], 'CurSkillCD'))
      end
    end
    _YD(_YW, _YX, _YY, _YV)
    return _YZ
  end
  local function _ZO()
    local _ZP = _Vl(_Vl(_Vl(CS, 'Assets'), 'Scripts'), 'GameSystem')
    local _ZQ = _ZP and _Vl(_ZP, 'CBattleSystem') or nil
    if _ZQ and _Vu(_ZQ) then
      local _ZR = _Vl(_ZQ, 'instance')
      if _ZR ~= nil then
        return _ZR
      end
      local _ZS = _Vl(_ZQ, 'GetInstance')
      if _ZS ~= nil then
        _ZR = _Vq(_ZS)
        if _ZR ~= nil then
          return _ZR
        end
      end
    end
    local _ZT = _UL.bsType
    if not _ZT then
      _ZT = (_ZQ and _Vu(_ZQ)) or _Vq(function ()
        return CS.System.Type.GetType('Assets.Scripts.GameSystem.CBattleSystem, Assembly-CSharp')
      end)
      _UL.bsType = _ZT
    end
    if not _ZT then
      return nil
    end
    local _ZZ, _Z_ = pcall(function ()
      local _ZU = _Wc(_ZT, 'instance', true) or _Wc(_ZT, 'Instance', true)
      if _ZU then
        local _ZV = _ZU:GetValue(nil, nil)
        if _ZV ~= nil then
          return _ZV
        end
      end
      local _ZW = _VS(_ZT, 'GetInstance', 0, true) or _VS(_ZT, 'get_instance', 0, true)
      if _ZW then
        local _ZX = _ZW:Invoke(nil, nil)
        if _ZX ~= nil then
          return _ZX
        end
      end
      local _ZY = _W5(_ZT, 's_instance', true)
      if _ZY then
        return _ZY:GetValue(nil)
      end
      return nil
    end)
    return (_ZZ and _Z_) or nil
  end
  local function _v10(_v11)
    if not _v11 then
      return nil
    end
    local _v12 = _Vl(_v11, 'FightForm')
    if not _v12 then
      local _v16, _v17 = pcall(function ()
        local _v13 = _v11:GetType()
        local _v14 = _VS(_v13, 'get_FightForm', 0, false)
        if _v14 then
          return _v14:Invoke(_v11, nil)
        end
        local _v15 = _W5(_v13, '_battleForm', false)
        if _v15 then
          return _v15:GetValue(_v11)
        end
        return nil
      end)
      if _v16 then
        _v12 = _v17
      end
    end
    if not _v12 then
      _UL.fightForm = nil
      return nil
    end
    if _UL.fightForm ~= _v12 then
      _UL.fightForm = _v12
      _UL.ffJoyFld = nil
      _UL.joyScript = nil
      _UL.joyRef = nil
    end
    local _v18 = _Vl(_v12, 'm_skillButtonManager')
    if not _v18 then
      local _v1c, _v1d = pcall(function ()
        local _v19 = _v12:GetType()
        local _v1a = _VS(_v19, 'get_m_skillButtonManager', 0, false)
        if _v1a then
          return _v1a:Invoke(_v12, nil)
        end
        local _v1b = _W5(_v19, '<m_skillButtonManager>k__BackingField', false)
        if _v1b then
          return _v1b:GetValue(_v12)
        end
        return nil
      end)
      if _v1c then
        _v18 = _v1d
      end
    end
    return _v18
  end
  local function _v1e(_v1f, _v20)
    local _v21 = _v1f and _Vl(_v1f, 'hostPlayer') or nil
    if _v21 then
      local _v22 = _Vy(_Vl(_v21, 'CaptainLinker'))
      if _v22 and _Vl(_v22, 'TheActorMeta') ~= nil then
        return _v22
      end
      _v22 = _Vy(_Vl(_v21, 'Captain'))
      if _v22 and _Vl(_v22, 'TheActorMeta') ~= nil then
        return _v22
      end
    end
    local _v23 = _v20 and _Vl(_v20, 'HeroActors') or nil
    if _v23 then
      local _v24 = tonumber(_Vl(_v23, 'Count')) or 0
      for _v25 = 0, math.min(_v24, 20) - 1 do
        local _v26 = _Vy(_v23[_v25])
        if _v26 then
          local _v27, _v28 = pcall(function ()
            return _v26:IsHostPlayer()
          end)
          if _v27 and _v28 == true then
            return _v26
          end
        end
      end
    end
    return nil
  end
  local function _v29()
    local _v2a = _Vl(CS, 'Kyrios')
    local _v2b = _v2a and _Vl(_v2a, 'KyriosFramework')
    if not _v2b then
      return nil, 'no_fw'
    end
    local _v2c = _Vl(_v2b, 'hostLogic')
    local _v2d = _Vl(_v2b, 'actorManager')
    if not _v2d then
      return nil, 'no_am'
    end
    local _v2e = _v1e(_v2c, _v2d)
    if not _v2e then
      return nil, 'no_host'
    end
    local _v2f = _Vl(_v2e, 'TheActorMeta')
    local _v30 = _v2f and tonumber(_Vl(_v2f, 'ConfigId')) or 0
    _UL.heroId = _v30
    if not _UM[_v30] then
      return nil, 'not_edras'
    end
    local _v31 = _Vl(_v2e, 'ActorControl')
    if _v31 and _Vl(_v31, 'IsDeadState') == true then
      return nil, 'dead'
    end
    local _v32 = _Vl(_v2e, 'ValueComponent')
    local _v33 = _v32 and tonumber(_Vl(_v32, 'actorHp')) or 1
    if _v33 <= 0 then
      return nil, 'dead'
    end
    local _v34 = _ZO()
    if not _v34 then
      return nil, 'no_bs'
    end
    if _Vl(_v34, 'm_isInBattle') == false then
      return nil, 'not_in_battle'
    end
    local _v35 = _v10(_v34)
    if not _v35 then
      return nil, 'no_btnMgr'
    end
    local _v36 = _Vl(_v2e, 'SkillControl')
    if not _v36 then
      return nil, 'no_skillCtrl'
    end
    return _v2b, _v2c, _v2e, _v35, _v36, _v2d
  end
  local function _v37(_v38)
    local _v39 = _Vl(_v38, 'm_currentSkillSlotType')
    if _v39 == nil and _UL.ref and _UL.ref.curSlotFld then
      local _v3a, _v3c = pcall(function ()
        return _UL.ref.curSlotFld:GetValue(_v38)
      end)
      if _v3a then
        _v39 = _v3c
      end
    end
    return _v39 ~= nil and _VJ(_v39) == 0
  end
  local function _v3d(_v3e)
    local _v3f = _Vl(_v3e, 'position')
    if _v3f ~= nil then
      local _v40, _v41 = tonumber(_Vl(_v3f, 'x')), tonumber(_Vl(_v3f, 'z'))
      if _v40 and _v41 and _v40 == _v40 and _v41 == _v41 then
        return _v40, _v41
      end
    end
    local _v42 = _Vl(_v3e, 'location')
    if _v42 ~= nil then
      local _v43, _v44 = tonumber(_Vl(_v42, 'x')), tonumber(_Vl(_v42, 'z'))
      if _v43 and _v44 then
        return _v43 * 0.001, _v44 * 0.001
      end
    end
    return nil, nil
  end
  local function _v45(_v46)
    if not _v46 then
      return true
    end
    local _v47, _v48 = pcall(function ()
      return _v46:IsHostCamp()
    end)
    if _v47 and type(_v48) == 'boolean' then
      return _v48
    end
    return _Vl(_v46, 'IsHostCamp') == true
  end
  local function _v49(_v4a, _v4b, _v4c, _v4d)
    local _v4e, _v4f, _v50, _v51, _v52 = nil, 0, 0, _UO, 0
    local _v53 = _v4b and _Vl(_v4b, 'enemyCamp') or nil
    local _v54, _v55 = pcall(function ()
      if _v53 ~= nil and _v4a.GetCampHeroActors then
        return _v4a:GetCampHeroActors(_v53)
      end
      return _v4a.HeroActors
    end)
    if _v54 and _v55 then
      local _v56 = tonumber(_Vl(_v55, 'Count')) or 0
      for _v57 = 0, math.min(_v56, 20) - 1 do
        local _v58 = _Vy(_v55[_v57])
        if _v58 and (not _v45(_v58)) and _Vl(_v58, 'bVisible') ~= false then
          local _v59 = _Vl(_v58, 'ActorControl')
          local _v5a = _Vl(_v58, 'ValueComponent')
          local _v5b = _v5a and tonumber(_Vl(_v5a, 'actorHp')) or 0
          if (not _v59 or _Vl(_v59, 'IsDeadState') ~= true) and _v5b > 0 then
            local _v5c, _v5d = _v3d(_v58)
            if _v5c then
              local _v5e, _v5f = _v5c - _v4c, _v5d - _v4d
              local _v60 = _v5e * _v5e + _v5f * _v5f
              if _v60 < _v51 and _v60 > 0.0001 then
                _v51 = _v60
                _v4e = _v58
                _v4f, _v50 = _v5c, _v5d
                _v52 = tonumber(_Vl(_v58, 'ObjID')) or 0
              end
            end
          end
        end
      end
    end
    if _v4e then
      return _v4e, _v4f, _v50, _v51, _v52, true
    end
    _v51 = _UQ
    local _v61 = _Vl(_v4a, 'MonsterActors')
    if _v61 then
      local _v62 = tonumber(_Vl(_v61, 'Count')) or 0
      for _v63 = 0, math.min(_v62, 32) - 1 do
        local _v64 = _Vy(_v61[_v63])
        if _v64 and (not _v45(_v64)) and _Vl(_v64, 'bVisible') ~= false then
          local _v65 = _Vl(_v64, 'ActorControl')
          local _v66 = _Vl(_v64, 'ValueComponent')
          local _v67 = _v66 and tonumber(_Vl(_v66, 'actorHp')) or 0
          if (not _v65 or _Vl(_v65, 'IsDeadState') ~= true) and _v67 > 0 then
            local _v68, _v69 = _v3d(_v64)
            if _v68 then
              local _v6a, _v6b = _v68 - _v4c, _v69 - _v4d
              local _v6c = _v6a * _v6a + _v6b * _v6b
              if _v6c < _v51 and _v6c > 0.0001 then
                _v51 = _v6c
                _v4e = _v64
                _v4f, _v50 = _v68, _v69
                _v52 = tonumber(_Vl(_v64, 'ObjID')) or 0
              end
            end
          end
        end
      end
    end
    if _v4e then
      return _v4e, _v4f, _v50, _v51, _v52, false
    end
    return nil
  end
  local function _v6d(_v6e, _v6f)
    local _v70 = _Vl(_v6e, 'SkillSlotArray')
    if _v70 then
      local _v71, _v72 = pcall(function ()
        return _v70[_v6f]
      end)
      if _v71 and _v72 ~= nil then
        return _v72
      end
    end
    if _UL.slotEnum and _UL.slotEnum[_v6f] then
      local _v73, _v74 = pcall(function ()
        return _v6e:GetSkillSlot(_UL.slotEnum[_v6f])
      end)
      if _v73 and _v74 ~= nil then
        return _v74
      end
    end
    return nil
  end
  local function _v75(_v76)
    local _v77 = _v6d(_v76, 3)
    if not _v77 then
      return false, 0
    end
    local _v78 = _Vl(_v77, 'RealSkillObj')
    if not _v78 then
      return false, 0
    end
    local _v79 = tonumber(_Vl(_v78, 'SkillID')) or 0
    return (_v79 == _UN), _v79
  end
  local function _v7a(_v7b, _v7c, _v7d)
    if not _v7b then
      return false
    end
    if (_v7d - (_UL.lastCastAt[_v7c] or 0)) < 0.060 then
      return false
    end
    if _UL.failedCastAt[_v7c] > 0 and (_v7d - _UL.failedCastAt[_v7c]) < _V3 then
      return false
    end
    local _v7e, _v7f = pcall(function ()
      return _v7b:GetSkillLevel()
    end)
    if _v7e and tonumber(_v7f) and tonumber(_v7f) <= 0 then
      return false
    end
    if _UL.logicSlotReady[_v7c] == false then
      return false
    end
    local _v80 = _Vl(_v7b, 'IsCDReady')
    if _v80 == false then
      return false
    end
    local _v81, _v82 = pcall(function ()
      return _v7b:IsEnableSkillSlot()
    end)
    if _v81 and _v82 == false then
      return false
    end
    return true
  end
  local function _v83(_v84)
    if not _v84 then
      return false
    end
    local _v85, _v86 = pcall(function ()
      return _v84:IsChargeSkill()
    end)
    return _v85 and _v86 == true
  end
  local function _v87(_v88, _v89)
    local _v8a = pcall(function ()
      _v88.IsCharging = _v89
    end)
    if _v8a then
      return true
    end
    if _UL.ref and _UL.ref.setCharging then
      return pcall(_WU, _UL.ref.setCharging, _v88, _v89)
    end
    return false
  end
  local function _v8b(_v8c, _v8d)
    if not _v8c then
      return false
    end
    local _v8e = pcall(function ()
      _v8c:ChargingSkill(_v8d)
    end)
    if _v8e then
      return true
    end
    if _UL.ref and _UL.ref.chargingSkill then
      return pcall(_WU, _UL.ref.chargingSkill, _v8c, _v8d)
    end
    return false
  end
  local function _v8f(_v90, _v91)
    _v8b(_v91, false)
    _v87(_v90, false)
    if _v90 and _UL.slotEnum and _UL.slotEnum[17] then
      local _v92 = pcall(function ()
        _v90.m_chargingSkillSlot = _UL.slotEnum[17]
      end)
      if not _v92 and _UL.ref and _UL.ref.chargingSlotFld then
        pcall(function ()
          _UL.ref.chargingSlotFld:SetValue(_v90, _UL.slotEnum[17])
        end)
      end
    end
  end
  local function _v93(_v94, _v95, _v96)
    local _v97 = _v96 or 0
    local _v98 = pcall(function ()
      _v94:SendUseCommonAttack(_v95, _v97)
    end)
    if _v98 then
      return true
    end
    local _v99 = _UL.ref
    if _v99 and _v99.sendAttack then
      return pcall(function ()
        local _v9a = CS.System.Convert.ToSByte(_v95)
        local _v9b = CS.System.Convert.ToUInt32(_v97)
        _WZ(_v99.sendAttack, _v94, _v9a, _v9b)
      end)
    end
    return false
  end
  local function _v9c(_v9d, _v9e, _v9f, _va0, _va1, _va2)
    local _va3 = _Vl(_v9d, 'skillIndicator')
    local _va4 = _va3 and _Vl(_va3, 'useSkillDirection') or nil
    if _va3 and _va0 and _va1 then
      local _va5, _va6 = _va0 - _v9e, _va1 - _v9f
      local _va7 = math.sqrt(_va5 * _va5 + _va6 * _va6)
      if _va7 > 0.25 then
        pcall(function ()
          _va3.useSkillDirection = CS.UnityEngine.Vector3(_va5 / _va7, 0, _va6 / _va7)
        end)
      end
    end
    local _va8 = pcall(_va2)
    if _va3 and _va4 ~= nil then
      pcall(function ()
        _va3.useSkillDirection = _va4
      end)
    end
    return _va8
  end
  local function _va9(_vaa, _vab, _vac, _vad, _vae, _vaf, _vb0, _vb1, _vb2)
    local _vb3 = _UL.ref
    if not _vb3 or not _vb3.sendUseSkill or not _vab then
      return false
    end
    local _vb4 = _v9c(_vab, _vad, _vae, _vaf, _vb0, function ()
      _WQ(_vb3.sendUseSkill, _vab)
    end)
    _v8f(_vaa, _vab)
    _UL.lastSlot = _vac
    _UL.lastSkillEndAt = _vb2
    _UL.confirmWait = true
    _UL.sidestepDoneForSkill = false
    if _vac == 13 then
      _UL.pendingS3FollowS1 = true
      _UL.s3EndAt = _vb2
    else
      _UL.pendingS3FollowS1 = false
      _UL.s3EndAt = 0
      _UL.lastNonS3 = _vac
      if _vb1 and _vb1 > 0 then
        _v93(_vaa, 1, _vb1)
        _UL.lastAttackPulseAt = _vb2
      end
    end
    return _vb4
  end
  local function _vb5(_vb6, _vb7, _vb8, _vb9, _vba)
    local _vbb = _UL.ref
    if not _vbb or not _vbb.cancelCharge or not _UL.slotEnum or not _UL.slotEnum[_vb8] then
      return false
    end
    _v87(_vb6, true)
    local _vbc = pcall(_WU, _vbb.cancelCharge, _vb6, _UL.slotEnum[_vb8])
    _v8f(_vb6, _vb7)
    if _vb8 == 2 and _vb9 then
      local _vbd = _UL.s2HoldSec - _U_
      _UL.s2HoldSec = (_vbd > _UY) and _vbd or _UY
    end
    _UL.lastSlot = _vb8
    if _vb8 ~= 13 then
      _UL.lastNonS3 = _vb8
    end
    _UL.lastSkillEndAt = _vba
    _UL.confirmWait = true
    _UL.sidestepDoneForSkill = false
    _UL.pendingS3FollowS1 = false
    _UL.s3EndAt = 0
    _UL.pendingPostS2AA = true
    _UL.s2CancelAt = _vba
    _UL.lastCancelSlot = _vb8
    return _vbc
  end
  local function _vbe(_vbf, _vc0, _vc1, _vc2, _vc3, _vc4, _vc5, _vc6, _vc7, _vc8, _vc9)
    local _vca = _UL.ref
    if not _vca or not _UL.slotEnum or not _vc1 then
      return false
    end
    if _vc2 ~= 1 and _vc2 ~= 2 and _vc2 ~= 13 then
      return false
    end
    local _vcb = _UL.slotEnum[_vc2]
    if not _vcb then
      return false
    end
    _Y3(_vc0, _vc8)
    if _vc2 == 2 then
      _UL.s2BulletCountSinceCast = 0
    end
    local _vcc = (_vc2 == 2) or (_vc8 == true and (_vc2 == 1 or _vc2 == 13))
    if _v83(_vc1) and _vca.startCharge then
      if _vcc then
        _v93(_vbf, 0, 0)
      end
      local _vcd = _v9c(_vc1, _vc3, _vc4, _vc5, _vc6, function ()
        _vca.args2Start:SetValue(_vcb, 1)
        _vca.startCharge:Invoke(_vbf, _vca.defaultFlags, nil, _vca.args2Start, nil)
      end)
      if _vcd then
        _UL.lastCastAt[_vc2] = _vc9
        _UL.failedCastAt[_vc2] = 0
        _UL.pending = {
          enumId = _vc2,
          mode = _vcc and 'charge_cancel' or 'release',
          startAt = _vc9,
          chargeStartAt = 0,
          restartedCharge = false,
        }
        return true
      end
      _UL.failedCastAt[_vc2] = _vc9
      return false
    end
    if _vca.sendUseSkill then
      local _vce = _v9c(_vc1, _vc3, _vc4, _vc5, _vc6, function ()
        _WQ(_vca.sendUseSkill, _vc1)
      end)
      if _vce then
        _UL.lastCastAt[_vc2] = _vc9
        _UL.failedCastAt[_vc2] = 0
        _UL.lastSlot = _vc2
        _UL.lastSkillEndAt = _vc9
        _UL.confirmWait = true
        _UL.sidestepDoneForSkill = false
        if _vc2 == 13 then
          _UL.pendingS3FollowS1 = true
          _UL.s3EndAt = _vc9
        else
          _UL.pendingS3FollowS1 = false
          _UL.s3EndAt = 0
          _UL.lastNonS3 = _vc2
          if _vc7 and _vc7 > 0 then
            _v93(_vbf, 1, _vc7)
            _UL.lastAttackPulseAt = _vc9
          end
        end
        return true
      end
    end
    _UL.failedCastAt[_vc2] = _vc9
    return false
  end
  local function _vcf(_vd0, _vd1, _vd2, _vd3)
    if _UL.lastSkillEndAt <= 0 then
      return true
    end
    local _vd4 = _UL.lastSkillEndAt
    if _UL.lastFinSlot == _UL.lastSlot and _UL.lastFinAt >= _UL.lastSkillEndAt then
      _vd4 = _UL.lastFinAt
    end
    local _vd5 = false
    if _UL.lastSlot == 2 and _UL.s2CdStartAt >= _UL.lastSkillEndAt then
      _vd4 = _UL.s2CdStartAt
      _vd5 = true
    end
    if _vd5 then
      if _UL.aaStartAt >= _vd4 and _UL.passiveAAHitAt > _UL.aaStartAt then
        return true
      end
      if _UL.passiveAAHitAt >= (_vd4 + 0.040) then
        return true
      end
    else
      if _UL.passiveAAHitAt > _vd4 then
        return true
      end
    end
    if _UL.aaBulletSpawnAt > _vd4 then
      return true
    end
    local _vd6 = _Vd
    if _vd0 == 2 then
      local _vd7 = (_vd2 < _US) and _Vg or _Vf
      local _vd8 = _Ve - _UL.s2HoldSec
      _vd6 = (_vd8 > _vd7) and _vd8 or _vd7
    end
    if not _vd1 then
      local _vd9 = (_vd0 == 2) and 0.240 or 0.210
      return (_vd3 - _vd4) >= _vd9
    end
    if _UL.aaStartAt >= _vd4 and _UL.aaFinishAt > _UL.aaStartAt then
      return true
    end
    if _UL.curUseSlot == 0 and _UL.aaStartAt >= _vd4 and (_vd3 - _UL.aaStartAt) >= _vd6 then
      return true
    end
    if (_vd3 - _vd4) >= _Vh then
      return true
    end
    return false
  end
  local function _vda(_vdb)
    _Y3(_vdb, false)
    _UL.pending = nil
    _UL.lastSlot = 0
    _UL.lastSkillEndAt = 0
    _UL.lastNonS3 = 0
    _UL.s3EndAt = 0
    _UL.confirmWait = false
    _UL.pendingS3FollowS1 = false
    _UL.pendingPostS2AA = false
    _UL.s2CancelAt = 0
    _UL.lastCancelSlot = 0
    _UL.s2CdStartAt = 0
    _UL.aaKickCount = 0
    _UL.aaKickAt = 0
    _UL.sidestepDoneForSkill = false
    _UL.sidestepPulse = 0
  end
  function _UL.reset()
    _vda(_X4())
    _UL.s2HoldSec = 0.168
    _UL.wasAttacking = false
    _UL.lastHumanTapAt = 0
    _UL.attackLatchUntil = 0
    _UL.curUseSlot = -1
    _UL.curUseStartAt = 0
    _UL.curUseFinished = false
    _UL.lastCurSkillObj = nil
    _UL.lastFinSlot = -1
    _UL.lastFinAt = 0
    _UL.logicSlotReady[1], _UL.logicSlotReady[2], _UL.logicSlotReady[13] = nil, nil, nil
    _UL.prevCdMs[1], _UL.prevCdMs[2], _UL.prevCdMs[13] = -1, -1, -1
    _UL.prevCdAt = 0
    _UL.passiveAAHitAt = 0
    _UL.chargeCtxIsCharging = false
    _UL.chargeCtxSlot = -1
    _UL.chargeCtxTimeMs = 0
    _UL.aaStartAt = 0
    _UL.aaFinishAt = 0
    _UL.aaBulletSpawnAt = 0
    _UL.s2BulletSpawnAt = 0
    _UL.s3BulletSpawnAt = 0
    _UL.s2BulletCountSinceCast = 0
    _UL.seenBullets = {}
    _UL.seenBulletCount = 0
    _UL.lastCastAt[1], _UL.lastCastAt[2], _UL.lastCastAt[13] = 0, 0, 0
    _UL.failedCastAt[1], _UL.failedCastAt[2], _UL.failedCastAt[13] = 0, 0, 0
    _UL.fightForm = nil
    _UL.ffJoyFld = nil
    _UL.joyScript = nil
    _UL.joyRef = nil
    _UL.sidestepStopAt = 0
    _UL.status = 'Đang tắt'
  end
  local function _vdc(_vdd)
    _UL.lastTickNow = _vdd
    if _UK() ~= true then
      if _UL.status ~= 'Đang tắt' then
        _UL.reset()
      end
      return
    end
    if _UL.heroId ~= 0 and not _UM[_UL.heroId] then
      if _vdd < _UL.nextHeroScan and _vdd >= _UL.nextHeroScan - 3.0 then
        return
      end
      _UL.nextHeroScan = _vdd + 0.60
    else
      if _vdd < _UL.nextTick and _vdd >= _UL.nextTick - 2.0 then
        return
      end
      _UL.nextTick = _vdd + 0.016
    end
    local _vde, _vdf, _ve0, _ve1, _ve2, _ve3 = _v29()
    if not _ve0 then
      local _ve4 = _vdf
      _UL.nextTick = _vdd + 0.50
      if _ve4 == 'no_fw' or _ve4 == 'no_am' or _ve4 == 'no_host' then
        _UL.heroId = 0
      end
      if _UL.heroId ~= 0 and not _UM[_UL.heroId] then
        local _ve5 = 'Chờ tướng Edras (đang cầm #' .. tostring(_UL.heroId) .. ')'
        if _UL.status ~= _ve5 then
          _UL.status = _ve5
        end
      elseif _ve4 == 'no_bs' or _ve4 == 'no_btnMgr' then
        local _ve6 = 'Edras: chờ BattleUI (' .. tostring(_ve4) .. ')'
        if _UL.status ~= _ve6 then
          _UL.status = _ve6
        end
      else
        if _UL.status ~= 'Sẵn sàng (vào trận Edras sẽ tự kích hoạt)' then
          _UL.status = 'Sẵn sàng (vào trận Edras sẽ tự kích hoạt)'
        end
      end
      return
    end
    local _ve7 = _X4()
    local _ve8, _ve9 = _v75(_ve2)
    if not _ve8 then
      _vda(_ve7)
      _UL.wasAttacking = false
      _UL.lastHumanTapAt = 0
      _UL.attackLatchUntil = 0
      _UL.nextTick = _vdd + 0.10
      local _vea = 'Edras: chỉ chạy ở Dạng Thần (hiện #' .. tostring(_ve9) .. ')'
      if _UL.status ~= _vea then
        _UL.status = _vea
      end
      return
    end
    local _veb = _v6d(_ve2, 1)
    local _vec = _v6d(_ve2, 2)
    local _ved = _v6d(_ve2, 13)
    local _vee = _Wt(_ve1, _veb or _vec or _ved)
    if not _vee then
      _UL.status = 'Edras: thiếu hook (' .. tostring(_UL.slotEnum ~= nil) .. ')'
      return
    end
    local _vef = _YS(_ve0, { [1] = _veb, [2] = _vec, [13] = _ved }, _vdd)
    local _vf0 = _v37(_ve1)
    if _vf0 then
      _UL.lastHumanTapAt = _vdd
      _UL.attackLatchUntil = _vdd + _UT
    end
    local _vf1 = _UL.wasAttacking and (_UL.lastHumanTapAt > 0) and ((_vdd - _UL.lastHumanTapAt) <= _UU) and (_UL.pending ~= nil or (_UL.curUseSlot == 13 and not _UL.curUseFinished) or (_UL.s3EndAt > 0 and (_vdd - _UL.s3EndAt) <= 0.85) or (_UL.s2CancelAt > 0 and (_vdd - _UL.s2CancelAt) <= 0.40))
    local _vf2 = _vf0 or (_vdd <= _UL.attackLatchUntil) or _vf1
    local _vf3, _vf4 = _v3d(_ve0)
    local _vf5, _vf6, _vf7, _vf8, _vf9, _vfa = nil, nil, nil, 999, 0, false
    if _vf3 then
      _vf5, _vf6, _vf7, _vf8, _vf9, _vfa = _v49(_ve3, _vdf, _vf3, _vf4)
    end
    local _vfb = _UL.pending
    if _vfb then
      local _vfc = _vdd - _vfb.startAt
      local _vfd = false
      local _vfe = false
      local _vff = (_vfb.enumId == 1 and _veb) or (_vfb.enumId == 2 and _vec) or (_vfb.enumId == 13 and _ved) or nil
      if _vfb.mode == 'charge_cancel' then
        local _v100 = _vfb.enumId
        local _v101 = (_UL.chargeCtxIsCharging and _UL.chargeCtxSlot == _v100)
        local _v102 = (_Vl(_vff, 'IsCharging') == true)
        if (_v101 or _v102) and _vfb.chargeStartAt == 0 then
          _vfb.chargeStartAt = _vdd
        end
        if _v100 == 2 then
          _vfe = (_UL.s2BulletSpawnAt >= (_vfb.startAt - _V1))
          if _vfe then
            _vfd = true
          elseif _vfc >= _UX then
            _vfd = true
          elseif _v101 and _UL.chargeCtxTimeMs >= 168 then
            _vfd = true
          elseif _v102 and _vfb.chargeStartAt > 0 then
            if (_vdd - _vfb.chargeStartAt) >= _UW then
              _vfd = true
            end
          else
            if _vfc >= _UL.s2HoldSec then
              _vfd = true
            end
          end
        else
          local _v103 = (_v100 == 13 and _UL.s3BulletSpawnAt >= (_vfb.startAt - _V1))
          if _v103 or _vfc >= 0.145 then
            _vfd = true
          elseif _v101 and _UL.chargeCtxTimeMs >= 85 then
            _vfd = true
          elseif _v102 and _vfb.chargeStartAt > 0 and (_vdd - _vfb.chargeStartAt) >= 0.085 then
            _vfd = true
          end
        end
        if (not _vfd) and (not _vfb.restartedCharge) and _vfc >= 0.032 and _vee.startCharge and _vff and _UL.slotEnum[_v100] then
          local _v104 = (_Vl(_ve1, 'IsCharging') == true)
          local _v105 = _VJ(_Vl(_ve1, 'm_chargingSkillSlot'))
          if (not _v104) or (_v105 ~= _v100) then
            _vfb.restartedCharge = true
            _v9c(_vff, _vf3, _vf4, _vf6, _vf7, function ()
              _vee.args2Start:SetValue(_UL.slotEnum[_v100], 1)
              _vee.startCharge:Invoke(_ve1, _vee.defaultFlags, nil, _vee.args2Start, nil)
            end)
          end
        end
      else
        if _vfc >= _UV then
          _vfd = true
        end
      end
      if _vfd then
        _UL.pending = nil
        local _v106 = _vff
        if _vfb.mode == 'charge_cancel' then
          _vb5(_ve1, _v106, _vfb.enumId, _vfe, _vdd)
          if _vfb.enumId == 2 then
            if _vfe and _vf8 <= _UR then
              _UL.pendingPostS2AA = false
              _v93(_ve1, 1, _vf9)
              _UL.lastAttackPulseAt = _vdd
              _UL.aaKickCount = 1
              _UL.aaKickAt = _vdd
            end
            _UL.status = 'Edras Thần: C2 hủy LWS2K6 (' .. tostring(math.floor(_UL.s2HoldSec * 1000)) .. 'ms)'
          else
            _UL.status = 'Edras Thần: Hủy C' .. (_vfb.enumId == 13 and '3' or '1') .. ' di chuyển → ĐT nội tại xa'
          end
        else
          _va9(_ve1, _v106, _vfb.enumId, _vf3, _vf4, _vf6, _vf7, _vf9, _vdd)
          _UL.status = (_vfb.enumId == 13) and 'Edras Thần: C3 (reset C2) → chờ mở khóa nối C1' or 'Edras Thần: C1 → ĐT nội tại'
        end
      end
      return
    end
    if not _vf2 then
      if _UL.wasAttacking or _UL.sidestepActive then
        _UL.wasAttacking = false
        _vda(_ve7)
        _v93(_ve1, 0, 0)
      end
      if _UL.status ~= 'Edras Thần: chờ bạn bấm Đánh thường' then
        _UL.status = 'Edras Thần: chờ bạn bấm Đánh thường'
      end
      return
    end
    _UL.wasAttacking = true
    local _v107 = _Xo(_ve7)
    if not _vf5 then
      _Y3(_ve7, _v107)
      if _UL.status ~= 'Edras Thần: đang đánh thường (chờ mục tiêu)' then
        _UL.status = 'Edras Thần: đang đánh thường (chờ mục tiêu)'
      end
      return
    end
    if _UL.pendingPostS2AA then
      local _v108 = (_UL.lastSlot == 2) and _V4 or 0.045
      local _v109 = (_UL.s2CdStartAt >= _UL.s2CancelAt) or (_UL.s2BulletSpawnAt >= _UL.s2CancelAt) or (_UL.lastFinSlot == _UL.lastSlot and _UL.lastFinAt >= _UL.s2CancelAt and _UL.curUseSlot ~= _UL.lastSlot) or ((_vdd - _UL.s2CancelAt) >= _v108)
      if _v109 then
        _UL.pendingPostS2AA = false
        if _vf8 <= _UR then
          _v93(_ve1, 1, _vf9)
          _UL.lastAttackPulseAt = _vdd
          _UL.aaKickCount = 1
          _UL.aaKickAt = _vdd
        end
      end
    end
    if _UL.aaKickCount >= 1 then
      if (_UL.aaStartAt >= _UL.s2CancelAt and _UL.aaStartAt > 0) or (_UL.passiveAAHitAt >= _UL.s2CancelAt and _UL.passiveAAHitAt > 0) or (_UL.aaBulletSpawnAt >= _UL.s2CancelAt and _UL.aaBulletSpawnAt > 0) then
        _UL.aaKickCount = 0
      elseif _UL.aaKickCount < 3 then
        if (_vdd - _UL.aaKickAt) >= _V5 then
          if not _vf0 then
            _v93(_ve1, 0, 0)
          end
          _v93(_ve1, 1, _vf9)
          _UL.aaKickCount = _UL.aaKickCount + 1
          _UL.aaKickAt = _vdd
          _UL.lastAttackPulseAt = _vdd
        end
      elseif (_vdd - _UL.aaKickAt) >= 0.140 then
        _UL.aaKickCount = 0
      end
    end
    if _UL.confirmWait then
      local _v10a = (_UL.lastSlot == 1 and _veb) or (_UL.lastSlot == 2 and _vec) or (_UL.lastSlot == 13 and _ved) or nil
      local _v10b = (_UL.curUseSlot == _UL.lastSlot and _UL.curUseStartAt >= (_UL.lastSkillEndAt - _V1)) or (_UL.lastFinSlot == _UL.lastSlot and _UL.lastFinAt >= (_UL.lastSkillEndAt - _V1)) or (_UL.logicSlotReady[_UL.lastSlot] == false) or (_v10a ~= nil and _Vl(_v10a, 'IsCDReady') == false)
      if _v10b then
        _UL.confirmWait = false
      elseif (_vdd - _UL.lastSkillEndAt) >= _V2 then
        _UL.confirmWait = false
        if _UL.lastSlot > 0 then
          _UL.failedCastAt[_UL.lastSlot] = _vdd
        end
        if _UL.lastSlot == 2 then
          local _v10c = _UL.s2HoldSec + _V0
          _UL.s2HoldSec = (_v10c < _UZ) and _v10c or _UZ
        end
      else
        return
      end
    end
    local _v10d = _v7a(_veb, 1, _vdd)
    local _v10e = _v7a(_vec, 2, _vdd)
    local _v10f = _v7a(_ved, 13, _vdd)
    if _UL.pendingS3FollowS1 then
      local _v110 = _vdd - _UL.s3EndAt
      if _v110 > _V6 then
        _UL.pendingS3FollowS1 = false
      elseif _v10d and _vf8 <= _UP and (_UL.curUseSlot ~= 13 or _UL.curUseFinished or _v110 >= 0.120) then
        _UL.pendingS3FollowS1 = false
        if _vbe(_ve1, _ve7, _veb, 1, _vf3, _vf4, _vf6, _vf7, _vf9, _v107, _vdd) then
          _UL.status = 'Edras Thần: C3 → C1 tức thì (LWS2K6)!'
          return
        end
      elseif (not _v10d) and (not _v10e) and _v110 < 0.85 then
        _UL.status = 'Edras Thần: C3 Miễn khống → chuẩn bị nối C1...'
        return
      end
    end
    if _UL.sidestepActive then
      local _v111 = (not _UL.curUseFinished) and (_UL.curUseSlot == _UL.sidestepSlot)
      if _v107 or (not _v111) or ((_vdd - _UL.sidestepStartAt) >= _Vc) then
        _Y3(_ve7, _v107)
        if _vf8 <= _UR then
          _v93(_ve1, 1, _vf9)
          _UL.lastAttackPulseAt = _vdd
        end
      else
        _XE(_ve7, _UL.sidestepDirX, _UL.sidestepDirZ, _UL.sidestepPulse, _vdd)
        _UL.sidestepPulse = _UL.sidestepPulse + 1
        return
      end
    elseif (not _v107) and (not _UL.sidestepDoneForSkill) and (_UL.lastSlot == 1 or _UL.lastSlot == 2) then
      if (not _UL.curUseFinished) and (_UL.curUseSlot == _UL.lastSlot) and _UL.curUseStartAt >= (_UL.lastSkillEndAt - 0.12) then
        local _v112 = _vdd - _UL.curUseStartAt
        local _v113 = false
        if _UL.lastSlot == 1 then
          _v113 = (_UL.passiveAAHitAt >= _UL.curUseStartAt) or (_v112 >= _Va)
        elseif _UL.lastSlot == 2 then
          _v113 = (_UL.s2BulletCountSinceCast >= 2) or (_v112 >= _Vb)
        end
        if _v113 then
          if _Y6(_ve7, _UL.lastSlot, _vf3, _vf4, _vf6, _vf7, _vdd) then
            _UL.status = 'Edras Thần: Hủy động tác thừa...'
            return
          end
        end
      end
    end
    if not _UL.curUseFinished and (_UL.curUseSlot == 1 or _UL.curUseSlot == 2 or _UL.curUseSlot == 3 or _UL.curUseSlot == 13) then
      local _v114 = _vdd - _UL.curUseStartAt
      local _v115 = false
      local _v116 = (_UL.lastCancelSlot == _UL.curUseSlot) and (_UL.s2CancelAt >= (_UL.curUseStartAt - 0.05))
      if _UL.curUseSlot == 1 then
        _v115 = (not _v116) and (_UL.passiveAAHitAt < _UL.curUseStartAt) and (_v114 >= 0 and _v114 < 0.14)
      elseif _UL.curUseSlot == 2 then
        _v115 = (not _v116) and (_v114 >= 0 and _v114 < 0.16)
      else
        _v115 = (not _v116) and (_v114 >= 0 and _v114 < 0.72)
      end
      if _v115 then
        return
      end
    end
    if _vf8 <= _UP then
      if _UL.lastSlot == 13 and _UL.s3EndAt > 0 and (_vdd - _UL.s3EndAt) <= _V6 and _v10d then
        if _vbe(_ve1, _ve7, _veb, 1, _vf3, _vf4, _vf6, _vf7, _vf9, _v107, _vdd) then
          _UL.status = 'Edras Thần: C3 → C1 nối tức thì!'
          return
        end
      end
      local _v117 = nil
      if _v10f and _UL.lastSkillEndAt > 0 and ((not _v10e) or _UL.lastNonS3 == 2) then
        _v117 = 13
      elseif _v10d and _v10e then
        _v117 = (_UL.lastNonS3 == 2) and 1 or 2
      elseif _v10e then
        _v117 = 2
      elseif _v10d then
        _v117 = 1
      elseif _v10f then
        _v117 = 13
      end
      if _v117 then
        if _vcf(_v117, _vef, _vf8, _vdd) then
          local _v118 = (_v117 == 1 and _veb) or (_v117 == 2 and _vec) or (_v117 == 13 and _ved) or nil
          if _v118 and _vbe(_ve1, _ve7, _v118, _v117, _vf3, _vf4, _vf6, _vf7, _vf9, _v107, _vdd) then
            if _v117 == 2 then
              _UL.status = 'Edras Thần: C2 hủy LWS2K6 (' .. tostring(math.floor(_UL.s2HoldSec * 1000)) .. 'ms)...'
            elseif _v117 == 13 then
              _UL.status = 'Edras Thần: C3 (reset C2)...'
            else
              _UL.status = 'Edras Thần: Ra C1...'
            end
            return
          end
        end
      end
    end
    if _vf8 <= _UR and (_vdd - _UL.lastAttackPulseAt) >= 0.065 then
      _v93(_ve1, 1, _vf9)
      _UL.lastAttackPulseAt = _vdd
      _UL.status = _vfa and 'Edras Thần: ĐT nội tại (vô hạn LWS2K6)...' or 'Edras Thần: Combo Quái/Lính'
    end
  end
  function _UL.pulse(_v119)
    pcall(_vdc, _v119)
  end
  return _UL
end
local function _v11a()
  local _sTag = 'osghpukgvslspglu'
  local _v11b = {
    _sT = _sTag,
    tickets = {},
    account = '',
    lastSummary = 'Bấm "Làm mới" để tải lịch sử tố cáo của tài khoản.',
    page = 1,
    pageSize = 4,
  }
  local _v11c = {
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
  local function _v11d(_v11e)
    if type(_v11e) ~= 'string' then
      return ''
    end
    return (_v11e:gsub('^%s+', ''):gsub('%s+$', ''))
  end
  local function _v11f(_v120)
    local _v121 = {}
    local _v122 = 1
    local _v123 = #_v120
    while true do
      local _v124 = _v120:find('\t', _v122, true)
      if not _v124 then
        _v121[#_v121 + 1] = _v120:sub(_v122)
        break
      end
      _v121[#_v121 + 1] = _v120:sub(_v122, _v124 - 1)
      _v122 = _v124 + 1
      if _v122 > _v123 + 1 then
        break
      end
    end
    return _v121
  end
  local function _v125(_v126, _v127)
    local _v128 = _v11d(_v126)
    if _v128 == '' then
      _v128 = _v11d(_v127)
    end
    if _v128 == '' then
      return 'Chưa có lý do cụ thể trong bản ghi'
    end
    local _v129, _v12a = {}, {}
    for _v12b in _v128:gmatch('[^,;|/]+') do
      local _v12c = _v11d(_v12b)
      if _v12c ~= '' then
        local _v12d = _v11c[_v12c:lower()] or _v12c
        if not _v12a[_v12d] then
          _v12a[_v12d] = true
          _v129[#_v129 + 1] = _v12d
        end
      end
    end
    return (#_v129 > 0) and table.concat(_v129, ' • ') or _v128
  end
  local function _v12e(_v12f)
    local _v130 = tonumber(_v11d(_v12f))
    if not _v130 or _v130 <= 0 then
      return 0
    end
    if _v130 > 1e12 then
      _v130 = math.floor(_v130 / 1000)
    end
    return _v130
  end
  local function _v131(_v132)
    if not _v132 or _v132 <= 0 then
      return 'Không rõ thời gian'
    end
    local _v133, _v134 = pcall(os.date, '%H:%M • %d/%m/%Y', math.floor(_v132))
    return (_v133 and type(_v134) == 'string' and _v134 ~= '') and _v134 or tostring(_v132)
  end
  local function _v135(_v136, _v137, _v138, _v139)
    local _v13a = {}
    local _v13b = _v11d(_v136)
    if _v13b ~= '' and _v13b ~= 'Unknown' then
      _v13a[#_v13a + 1] = 'Trạng thái: ' .. _v13b
    elseif _v11d(_v139) ~= '' then
      _v13a[#_v13a + 1] = 'Nguồn: ' .. _v11d(_v139)
    end
    local _v13c = tonumber(_v11d(_v137))
    if _v13c and _v13c ~= 0 then
      _v13a[#_v13a + 1] = 'Trừ uy tín: ' .. tostring(_v13c)
    end
    local _v13d = tonumber(_v11d(_v138))
    if _v13d and _v13d ~= 0 then
      _v13a[#_v13a + 1] = 'Trừ hành vi: ' .. tostring(_v13d)
    end
    return (#_v13a > 0) and table.concat(_v13a, ' | ') or 'Bản ghi tố cáo đã lưu'
  end
  local function _v13e(_v13f)
    local _v140, _v141 = pcall(function ()
      if CS.System.IO.File.Exists(_v13f) then
        return CS.System.IO.File.ReadAllText(_v13f)
      end
      return nil
    end)
    if _v140 and type(_v141) == 'string' then
      return _v141
    end
    local _v142 = io and io.open and io.open(_v13f, 'r')
    if _v142 then
      local _v143 = _v142:read('*a')
      _v142:close()
      return _v143
    end
    return nil
  end
  local function _v144(_v145, _v146)
    local _v147 = pcall(function ()
      CS.System.IO.File.WriteAllText(_v145, _v146 or '')
    end)
    if _v147 then
      return true
    end
    local _v148 = io and io.open and io.open(_v145, 'w')
    if _v148 then
      _v148:write(_v146 or '')
      _v148:close()
      return true
    end
    return false
  end
  local function _v149()
    local _v14a = rawget(_G, 'VitduckCheckToR15')
    if type(_v14a) == 'table' and type(_v14a.api) == 'table' and type(_v14a.api.root) == 'function' then
      local _v14b, _v14c = pcall(_v14a.api.root)
      if _v14b and type(_v14c) == 'string' and _v14c ~= '' then
        return _v14c
      end
    end
    local _v14d, _v14e = pcall(function ()
      return CS.UnityEngine.Application.persistentDataPath
    end)
    if _v14d and type(_v14e) == 'string' and _v14e ~= '' then
      return _v14e .. '/vitduck_checkto'
    end
    return nil
  end
  local function _v14f(_v150)
    local _v151 = {}
    if not _v150 then
      return _v151
    end
    local _v152, _v153 = pcall(function ()
      if CS.System.IO.Directory.Exists(_v150) then
        return CS.System.IO.Directory.GetDirectories(_v150)
      end
      return nil
    end)
    if _v152 and _v153 then
      local _v154 = tonumber(_v153.Length) or 0
      for _v155 = 0, _v154 - 1 do
        local _v156 = tostring(_v153[_v155] or '')
        if _v156 ~= '' then
          local _v157 = _v156:match('([^/\\]+)$') or _v156
          _v151[#_v151 + 1] = { path = _v156, account = _v157 }
        end
      end
    end
    local _v158 = rawget(_G, 'VitduckCheckToR15')
    if type(_v158) == 'table' and type(_v158.dir) == 'string' and _v158.dir ~= '' then
      local _v159 = false
      for _v15a, _v15b in ipairs(_v151) do
        if _v15b.path == _v158.dir then
          _v159 = true
          break
        end
      end
      if not _v159 then
        _v151[#_v151 + 1] = {
          path = _v158.dir,
          account = tostring(_v158.account or 'Tài khoản hiện tại')
        }
      end
    end
    return _v151
  end
  local function _v15c(_v15d)
    local _v15e = {}
    local _v15f = _v13e(_v15d .. '/server_details_R6S1.tsv')
    if not _v15f or _v15f == '' then
      return _v15e
    end
    for _v160 in _v15f:gmatch('[^\r\n]+') do
      local _v161 = _v11f(_v160)
      if #_v161 == 19 and _v11d(_v161[1]) == 'S1' and _v11d(_v161[2]) ~= '' then
        _v15e[_v11d(_v161[2])] = _v161
      end
    end
    return _v15e
  end
  local _v162 = string.char(118, 105, 116, 100, 117, 99, 107, 46, 67, 104, 101, 99, 107, 84, 111, 46, 82, 49, 53, 46)
  _v11b.nextBgSync = 0
  _v11b.nextMailPoll = 0
  _v11b.nextDiskSync = 0
  _v11b.wasBattle = false
  _v11b.lastVdVer = ''
  function _v11b.syncBg(_v163, _v164)
    local _v165 = CS and CS.Kyrios and CS.Kyrios.KyriosFramework
    local _v166 = (_v165 ~= nil and _v165.IsRunning == true)
    local _v167 = (_v11b.wasBattle == true and not _v166)
    _v11b.wasBattle = _v166
    local _v168 = tonumber(_v163) or 0
    if _v166 and not _v164 then
      if _v168 > 0 and _v168 < _v11b.nextBgSync and _v168 >= (_v11b.nextBgSync - 60.0) then
        return
      end
      if _v168 > 0 then
        _v11b.nextBgSync = _v168 + 25.0
      end
      local _v169 = rawget(_G, 'VitduckCheckToR15')
      if type(_v169) == 'table' and type(_v169.queryPulse) == 'function' then
        _v169.enabled = true
        if type(_v169.acePermissions) == 'table' then
          _v169.acePermissions.checkto = true
        end
        pcall(_v169.queryPulse)
      end
      return
    end
    if (not _v164) and (not _v167) and _v168 > 0 and _v168 < _v11b.nextBgSync and _v168 >= (_v11b.nextBgSync - 60.0) then
      return
    end
    if _v168 > 0 then
      _v11b.nextBgSync = _v168 + 0.35
    end
    local _v16a = rawget(_G, 'VitduckCheckToR15')
    if type(_v16a) ~= 'table' then
      return
    end
    local _v16b = false
    pcall(function ()
      if type(_v16a.reportScheduler) == 'table' then
        _v16a.reportScheduler.retired = true
        _v16a.reportScheduler.pulse = function ()
        end
      end
      if type(_v16a.acePermissions) == 'table' then
        _v16a.acePermissions.checkto = true
      end
      if _v164 or _v167 or _v168 <= 0 or _v168 >= _v11b.nextDiskSync or _v168 < (_v11b.nextDiskSync - 60.0) then
        if _v168 > 0 then
          _v11b.nextDiskSync = _v168 + 8.0
        end
        local _v16c = ''
        if type(_v16a.api) == 'table' and type(_v16a.api.account) == 'function' then
          local _v16d, _v16e = pcall(_v16a.api.account)
          if _v16d and type(_v16e) == 'string' then
            _v16c = _v16e
          end
        end
        if _v16c == '' and type(_v16a.account) == 'string' then
          _v16c = _v16a.account
        end
        if _v16c ~= '' then
          local _v16f = _v162 .. _v16c .. '.Enabled'
          if _b.PlayerPrefs.GetInt(_v16f, 0) ~= 1 then
            _b.PlayerPrefs.SetInt(_v16f, 1)
          end
        end
        _v16a.enabled = true
        if type(_v16a.refresh) == 'function' then
          pcall(_v16a.refresh)
        end
        if not _v16a.enabled then
          _v16a.enabled = true
        end
        if type(_v16a.installMail) == 'function' then
          pcall(_v16a.installMail)
        end
        if type(_v16a.serverDetails) == 'table' and type(_v16a.serverDetails.load) == 'function' then
          pcall(_v16a.serverDetails.load)
        end
      end
      _v16a.enabled = true
      if type(_v16a.queryPulse) == 'function' then
        pcall(_v16a.queryPulse)
      end
      if _v164 or _v167 or _v168 <= 0 or _v168 >= _v11b.nextMailPoll or _v168 < (_v11b.nextMailPoll - 30.0) then
        if _v168 > 0 then
          _v11b.nextMailPoll = _v168 + 4.0
        end
        if type(_v16a.scan) == 'function' then
          pcall(_v16a.scan, 'poll')
        end
      end
      local _v170 = type(_v16a.queryMeta) == 'table' and _v16a.queryMeta or nil
      local _v171 = type(_v16a.serverDetails) == 'table' and _v16a.serverDetails or nil
      local _v172 = tostring(type(_v16a.records) == 'table' and #_v16a.records or 0) .. ':' .. tostring(_v171 and type(_v171.records) == 'table' and #_v171.records or 0) .. ':' .. tostring(_v170 and _v170.candidates or 0) .. ':' .. tostring(_v170 and _v170.recv or 0) .. ':' .. tostring(_v16a.queryStatus or '')
      if _v172 ~= _v11b.lastVdVer then
        _v11b.lastVdVer = _v172
        _v16b = true
      end
    end)
    if _v16b and not _v164 then
      pcall(_v11b.refresh, true)
      if type(_v11b.onUpdated) == 'function' then
        pcall(_v11b.onUpdated)
      end
    end
  end
  function _v11b.refresh(_v173)
    if not _v173 then
      local _v174 = (_b and _b.Time and tonumber(_b.Time.realtimeSinceStartup)) or 0
      _v11b.syncBg(_v174, true)
    end
    local _v175, _v176 = {}, {}
    local _v177, _v178, _v179, _v17a = '', 0, 0, 0
    local _v17b = rawget(_G, 'VitduckCheckToR15')
    if type(_v17b) == 'table' then
      pcall(function ()
        if type(_v17b.acePermissions) == 'table' then
          _v17b.acePermissions.checkto = true
        end
        if type(_v17b.account) == 'string' and _v17b.account ~= '' then
          _v177 = _v17b.account
        end
        if type(_v17b.queryMeta) == 'table' then
          _v178 = tonumber(_v17b.queryMeta.candidates) or 0
          _v179 = tonumber(_v17b.queryMeta.sent) or 0
          _v17a = tonumber(_v17b.queryMeta.recv) or 0
        end
      end)
    end
    local _v17c = _v149()
    local _v17d = _v14f(_v17c)
    for _v17e, _v17f in ipairs(_v17d) do
      local _v180 = _v17f.account or ''
      local _v181 = _v15c(_v17f.path)
      local _v182 = _v13e(_v17f.path .. '/received_reports.tsv')
      if _v182 and _v182 ~= '' then
        for _v183 in _v182:gmatch('[^\r\n]+') do
          local _v184 = _v11f(_v183)
          if #_v184 == 11 then
            local _v185 = _v11d(_v184[1])
            local _v186 = _v11d(_v184[2])
            local _v187 = _v11d(_v184[11])
            local _v188 = (_v187 == 'server_history')
            local _v189 = (_v187 == 'mail' or _v187 == 'poll' or _v187 == 'cached' or _v187 == 'live')
            if _v185 == 'R15' and _v186 ~= '' and (_v188 or _v189) then
              local _v18a = _v180 .. '|' .. _v186
              if not _v176[_v18a] then
                local _v18b = _v12e(_v184[3])
                local _v18c = _v12e(_v184[4])
                if _v18b <= 0 then
                  _v18b = _v18c
                end
                if _v18b > 0 then
                  _v176[_v18a] = true
                  local _v18d = _v181[_v186]
                  local _v18e = (_v18d and #_v18d == 19) and _v18d[9] or ''
                  local _v18f = (_v18d and #_v18d == 19) and _v18d[10] or ''
                  local _v190 = (_v18d and #_v18d == 19) and _v18d[11] or ''
                  local _v191 = (_v18d and #_v18d == 19) and _v18d[12] or ''
                  local _v192 = (_v18d and #_v18d == 19) and _v18d[17] or ''
                  local _v193, _v194
                  if _v188 then
                    _v193 = _v125((_v11d(_v192) ~= '' and _v192 or _v184[8]), _v18e)
                    _v194 = (_v11d(_v184[10]) ~= '') and _v11d(_v184[10]) or 'Bản ghi tố cáo từ máy chủ'
                  else
                    local _v195 = (_v11d(_v184[8]) ~= '') and _v125(_v184[8], '') or ''
                    _v193 = (_v11d(_v184[10]) ~= '') and _v11d(_v184[10]) or ((_v195 ~= '') and _v195 or 'Thư cảnh báo tố cáo hệ thống')
                    _v194 = (_v195 ~= '') and ('Thư hệ thống • ' .. _v195) or 'Thư cảnh báo tố cáo hệ thống'
                  end
                  local _v196 = (_v11d(_v191) ~= '') and _v191 or _v184[9]
                  _v175[#_v175 + 1] = {
                    reason = _v193,
                    subtitle = _v194,
                    state = _v135(_v196, _v18f, _v190, _v184[5]),
                    timeText = _v131(_v18b),
                    account = _v180,
                    sortTime = _v18b,
                  }
                end
              end
            end
          end
        end
      end
      for _v197, _v198 in pairs(_v181) do
        local _v199 = _v180 .. '|' .. _v197
        if not _v176[_v199] and #_v198 == 19 then
          local _v19a = _v12e(_v198[8])
          if _v19a <= 0 then
            _v19a = _v12e(_v198[3])
          end
          if _v19a > 0 then
            _v176[_v199] = true
            local _v19b = _v11d(_v198[5])
            _v175[#_v175 + 1] = {
              reason = _v125(_v198[17], _v198[9]),
              subtitle = (_v19b ~= '') and ('Máy chủ • UID tố cáo: ' .. _v19b) or 'Bản ghi tố cáo từ máy chủ',
              state = _v135(_v198[12], _v198[10], _v198[11], 'Chi tiết máy chủ'),
              timeText = _v131(_v19a),
              account = _v180,
              sortTime = _v19a,
            }
          end
        end
      end
    end
    table.sort(_v175, function (_v19c, _v19d)
      return (_v19c.sortTime or 0) > (_v19d.sortTime or 0)
    end)
    _v11b.tickets = _v175
    _v11b.account = _v177
    local _v19e = math.max(1, math.ceil(#_v175 / _v11b.pageSize))
    if _v11b.page > _v19e then
      _v11b.page = _v19e
    end
    if _v11b.page < 1 then
      _v11b.page = 1
    end
    local _v19f = (_v177 ~= '') and (' • TK: ' .. _v177) or ''
    if #_v175 > 0 then
      _v11b.lastSummary = 'Đã tải ' .. tostring(#_v175) .. ' bản ghi tố cáo' .. _v19f .. ' • LWS2K6'
    elseif _v17a > 0 or _v179 > 0 then
      _v11b.lastSummary = 'Sạch! Chưa ghi nhận vé tố cáo (' .. tostring(math.max(_v17a, _v179)) .. '/' .. tostring(math.max(_v178, _v17a, _v179)) .. ' mục tiêu)' .. _v19f .. ' • LWS2K6'
    elseif _v178 > 0 then
      _v11b.lastSummary = 'Đang quét ' .. tostring(_v178) .. ' mục tiêu trận gần đây...' .. _v19f .. ' • LWS2K6'
    elseif #_v17d > 0 then
      _v11b.lastSummary = 'Chưa có trận để quét (vào Lịch sử đấu / Hòm thư game rồi Làm mới)' .. _v19f .. ' • LWS2K6'
    else
      _v11b.lastSummary = 'Chưa có nhật ký tố cáo (hãy vào sảnh/hòm thư game để đồng bộ) • LWS2K6'
    end
    return _v175
  end
  function _v11b.clearAll()
    local _v1a0 = _v149()
    local _v1a1 = _v14f(_v1a0)
    local _v1a2 = 0
    for _v1a3, _v1a4 in ipairs(_v1a1) do
      if _v144(_v1a4.path .. '/received_reports.tsv', '') then
        _v1a2 = _v1a2 + 1
      end
      _v144(_v1a4.path .. '/server_details_R6S1.tsv', '')
    end
    local _v1a5 = rawget(_G, 'VitduckCheckToR15')
    if type(_v1a5) == 'table' then
      pcall(function ()
        _v1a5.records = {}
        _v1a5.seen = {}
        _v1a5.pending = 0
        if type(_v1a5.serverDetails) == 'table' then
          _v1a5.serverDetails.records = {}
          _v1a5.serverDetails.seen = {}
        end
      end)
    end
    _v11b.tickets = {}
    _v11b.page = 1
    _v11b.lastSummary = (_v1a2 > 0) and 'Đã xóa sạch lịch sử vé tố cáo đã lưu • LWS2K6' or 'Không có dữ liệu tố cáo để xóa • LWS2K6'
  end
  return _v11b
end
local _v1a6
local function _v1a7()
  if _v1a6 then
    return _v1a6
  end
  if not rawget(_G, 'U') then
    rawset(_G, 'U', _b)
  end
  local function _v1a8()
    local function _v1a9(_v1aa, _v1ab, _v1ac)
      local _v1ad = '__lwsMatchProfileNames'
      local _v1ae = rawget(_G, _v1ad)
      if type(_v1ae) == 'table' and _v1ae.version == 14 then
        return _v1ae
      end
      local _v1af = {
        version = 14,
        records = {},
        count = 0,
        serial = 0,
        status = 'idle',
        sent = 0,
        enqueued = 0,
        replies = 0,
        applied = 0,
        ranked = 0,
        rankErrors = 0,
        empty = 0,
        errors = 0,
        timeouts = 0,
        forwarded = 0,
        retries = 0,
        ingress = 0,
        moduleReplies = 0,
        ingressPending = 0,
        ingressConsumed = 0,
        localApplied = 0,
        localRanked = 0,
        revision = 0,
        tailRetries = 0,
        rttSamples = 0,
        retryTimeout = 1.2
      }
      local _v1b0, _v1b1 = 32, 1.0
      local _v1b2 = { 0.03, 0.18, 0.40 }
      local _v1b3 = 0.35
      local _v1b4, _v1b5, _v1b6, _v1b7, _v1b8
      local _v1b9, _v1ba
      local _v1bb, _v1bc
      local _v1bd, _v1be = {}, nil
      local _v1bf = {}
      local _v1c0, _v1c1 = {}, {}
      local function _v1c2(_v1c3)
        if _v1c3 == nil then
          return _v1c0
        end
        if type(_v1c3) == 'number' and _v1c3 ~= _v1c3 then
          return _v1c1
        end
        return _v1c3
      end
      local function _v1c4()
        local _v1c5 = _v1aa(rawget(_G, "U"), 'Time')
        local _v1c6 = _v1ab(_v1aa(_v1c5, 'realtimeSinceStartup'))
        if _v1c6 and _v1c6 == _v1c6 and _v1c6 >= 0 and _v1c6 < math.huge then
          return _v1c6
        end
      end
      local function _v1c7()
        local _v1c8 = _v1ab(_v1aa(_v1aa(rawget(_G, "U"), 'Time'), 'frameCount'))
        if _v1c8 and _v1c8 >= 0 and _v1c8 < math.huge and _v1c8 == math.floor(_v1c8) then
          return _v1c8
        end
      end
      local function _v1c9(_v1ca, _v1cb)
        _v1cb = _v1ab(_v1cb)
        if _v1ca == nil or not _v1cb or _v1cb ~= math.floor(_v1cb) or _v1cb < -2147483648 or _v1cb > 2147483647 then
          return nil
        end
        if type(_v1ca) == 'number' and math.type and math.type(_v1ca) == 'float' and math.abs(_v1ca) > 9007199254740991 then
          return nil
        end
        local _v1cc = tostring(_v1ca):gsub('%.0$', "")
        if not _v1cc:match('^%d+$') or not _v1cc:find('[1-9]') then
          return nil
        end
        return _v1cc .. ":" .. string.format('%.0f', _v1cb), _v1cb
      end
      local function _v1cd(_v1ce, _v1cf, _v1d0, _v1d1)
        local _v1d2 = _v1c9(_v1ce, _v1cf)
        _v1d1 = _v1ab(_v1d1)
        if not _v1d2 or _v1d0 == nil or not _v1d1 or _v1d1 ~= math.floor(_v1d1) or _v1d1 < 0 or _v1d1 > 4294967295 then
          return nil
        end
        if type(_v1d0) == 'number' and math.type and math.type(_v1d0) == 'float' and math.abs(_v1d0) > 9007199254740991 then
          return nil
        end
        local _v1d3 = tostring(_v1d0):gsub('%.0$', "")
        if not _v1d3:match('^%d+$') then
          return nil
        end
        return _v1d2 .. ":" .. _v1d3 .. ":" .. string.format('%.0f', _v1d1), _v1d2
      end
      local function _v1d4(_v1d5, _v1d6)
        if _v1af.records[_v1d5] and (not _v1d6 or _v1af.records[_v1d5] == _v1d6) then
          _v1af.records[_v1d5] = nil
          _v1af.count = _v1af.count - 1
        end
      end
      local function _v1d7()
        local _v1d8 = 0
        for _v1d9, _v1da in pairs(_v1af.records) do
          if _v1da.waiting then
            _v1d8 = _v1d8 + 1
          end
        end
        return _v1d8
      end
      local function _v1db(_v1dc)
        if not _v1dc then
          return
        end
        for _v1dd, _v1de in pairs(_v1af.records) do
          if _v1de.waiting and _v1de.deadline and _v1dc >= _v1de.deadline then
            _v1de.waiting = false
            _v1de.timedOut = true
            _v1af.timeouts = _v1af.timeouts + 1
            _v1af.status = 'timeout'
            if not _v1de.owner or _v1de.collided then
              _v1d4(_v1dd, _v1de)
            end
          end
        end
        if _v1af.count < _v1b0 then
          _v1af.trackingFull = nil
        end
      end
      local function _v1df(_v1e0, _v1e1, _v1e2)
        if _v1b4 ~= _v1e0 or _v1e0.closed or _v1e1.owner ~= _v1e0 or _v1af.records[_v1e1.key] ~= _v1e1 or _v1e1.collided or _v1e1.attempts ~= 1 or _v1e1.remaining ~= 1 or not _v1e2 or not _v1e1.firstSent then
          return
        end
        local _v1e3 = _v1e2 - _v1e1.firstSent
        if _v1e3 <= 0 or _v1e3 ~= _v1e3 or _v1e3 == math.huge then
          return
        end
        if _v1e0.rttSamples == 0 then
          _v1e0.srtt = _v1e3
          _v1e0.rttvar = _v1e3 / 2
        else
          local _v1e4 = math.abs(_v1e0.srtt - _v1e3)
          _v1e0.rttvar = _v1e0.rttvar * 0.75 + _v1e4 * 0.25
          _v1e0.srtt = _v1e0.srtt * 0.875 + _v1e3 * 0.125
        end
        _v1e0.rttSamples = _v1e0.rttSamples + 1
        if _v1e0.rttSamples >= 2 then
          _v1e0.retryTimeout = math.min(_v1b1, math.max(_v1b3, _v1e0.srtt + 4 * _v1e0.rttvar))
          for _v1e5, _v1e6 in pairs(_v1af.records) do
            if _v1e6.owner == _v1e0 and _v1e6.waiting and not _v1e6.completed and not _v1e6.collided and _v1e6.attempts == 1 and _v1e6.remaining == 1 then
              _v1e6.retryTimeout = _v1e0.retryTimeout
              _v1e6.deadline = _v1e6.firstSent + _v1e6.retryTimeout
              _v1e6.retryAt = _v1e6.deadline
            end
          end
        end
        _v1af.rttSamples = _v1e0.rttSamples
        _v1af.srtt = _v1e0.srtt
        _v1af.rttvar = _v1e0.rttvar
        _v1af.retryTimeout = _v1e0.retryTimeout
      end
      local function _v1e7(_v1e8)
        if type(_v1e8) ~= 'string' or #_v1e8 > 64 then
          return ""
        end
        _v1e8 = _v1e8:gsub('%z+$', "")
        if utf8 and utf8.len and not utf8.len(_v1e8) then
          return ""
        end
        return _v1ac(_v1e8)
      end
      local _v1e9 = {
        { 'FiveVsFiveInfo', 'stFiveVsFiveInfo' },
        { 'ThreeVsThreeInfo', 'stThreeVsThreeInfo' },
        { 'SoulDoubleDuel', 'stSoulDoubleDuel' },
        { 'NationalBattleInfo', 'stNationalBattleInfo' },
        { 'OneVsOneInfo', 'stOneVsOneInfo' },
        { 'LadderInfo', 'stLadderInfo' },
        { 'EntertainmentInfo', 'stEntertainmentInfo' },
        { 'HookInfo', 'stHookInfo' },
        { 'SoccerInfo', 'stSoccerInfo', true },
        { 'CloneInfo', 'stCloneInfo' },
        { 'MasterMatchInfo', 'stMasterMatchInfo' },
        { 'MiniRaceInfo', 'stMiniRaceInfo' },
        { 'OMInfo', 'stOMInfo' },
        { 'BianShenInfo', 'stBianShenInfo' },
        { 'MultipleSkillInfo', 'stMultipleSkillInfo' },
        { 'CloneNightmareInfo', 'stCloneNightmareInfo' },
      }
      local function _v1ea(_v1eb, _v1ec)
        if _v1eb == nil then
          return "", ""
        end
        local _v1ed, _v1ee = 0, 0
        for _v1ef, _v1f0 in ipairs(_v1e9) do
          local _v1f1 = _v1aa(_v1eb, _v1f0[_v1ec and 2 or 1])
          local _v1f2 = _v1f0[3] and (_v1ec and 'dwCount' or 'Count') or (_v1ec and 'dwTotalNum' or 'TotalNum')
          local _v1f3 = _v1f0[3] and (_v1ec and 'dwWinCnt' or 'WinCnt') or (_v1ec and 'dwWinNum' or 'WinNum')
          local _v1f4 = _v1ab(_v1aa(_v1f1, _v1f2))
          local _v1f5 = _v1ab(_v1aa(_v1f1, _v1f3))
          if not _v1f4 or not _v1f5 or _v1f4 ~= math.floor(_v1f4) or _v1f5 ~= math.floor(_v1f5) or _v1f4 < 0 or _v1f4 > 4294967295 or _v1f5 < 0 or _v1f5 > _v1f4 then
            return "", ""
          end
          _v1ed = _v1ed + _v1f4
          _v1ee = _v1ee + _v1f5
        end
        return string.format('%.0f', _v1ed), string.format('%.1f%%', _v1ed > 0 and _v1ee / _v1ed * 100 or 0)
      end
      local function _v1f6(_v1f7)
        local _v1f8 = _v1ab(_v1aa(_v1f7, 'GradeOfRank'))
        local _v1f9 = _v1ab(_v1aa(_v1f7, 'CurClassOfRank'))
        local _v1fa = _v1ab(_v1aa(_v1aa(_v1f7, 'RankInfo'), 'Score'))
        if not _v1f8 or _v1f8 ~= math.floor(_v1f8) or _v1f8 < 0 or _v1f8 > 255 then
          return ""
        end
        if _v1f8 == 0 then
          local _v1fb = rawget(_G, "T")
          local _v1fc, _v1fd = pcall(function ()
            return _v1fb('Symbol_Not_Own')
          end)
          return _v1fc and type(_v1fd) == 'string' and _v1ac(_v1fd) or ""
        end
        if not _v1f9 or _v1f9 ~= math.floor(_v1f9) or _v1f9 < 0 or _v1f9 > 4294967295 or not _v1fa or _v1fa ~= math.floor(_v1fa) or _v1fa < 0 or _v1fa > 4294967295 then
          return ""
        end
        local _v1fe = _v1aa(rawget(_G, "N"), 'CLadderView')
        local _v1ff = _v1aa(_v1fe, 'GetRankTitle')
        local _v200, _v201 = pcall(function ()
          return _v1ff(_v1f8, _v1f9 % 256, _v1fa)
        end)
        if not _v200 or type(_v201) ~= 'string' or #_v201 > 512 then
          return ""
        end
        return _v1ac(_v201)
      end
      local function _v202(_v203)
        local _v204 = _v1aa(_v203, 'RankInfo', 'stRankInfo')
        if _v204 == nil then
          return ""
        end
        local _v205 = _v1ab(_v1aa(_v204, "MMR", 'iMMR'))
        if _v205 and _v205 == math.floor(_v205) and _v205 > 0 and _v205 < 100000 then
          return string.format('%.0f', _v205)
        end
        return ""
      end
      local function _v206(_v207)
        if not _v1b4 or _v1b4.closed or #_v1bd == 0 then
          return false
        end
        local _v208 = _v1aa(_v207, 'PkgData', 'stPkgData') or _v207
        local _v209 = _v1aa(_v208, 'FightHistoryListRsp', 'stFightHistoryListRsp')
        if not _v209 then
          return false
        end
        local _v20a = _v1aa(_v209, 'RecordDetail', 'stRecordDetail') or _v209
        local _v20b = _v1ab(_v1aa(_v20a, 'Fail', 'chFail')) or 0
        local _v20c = _v1aa(_v20a, 'Succ', 'stSucc', 'OfSucc') or _v20a
        local _v20d = _v1aa(_v20a, "Uid", 'ullUid') or _v1aa(_v20c, "Uid", 'ullUid')
        local _v20e = _v20d ~= nil and tostring(_v20d):gsub('%.0$', "") or ""
        if _v20b ~= 0 then
          local _v20f
          if _v20e ~= "" and _v20e ~= "0" then
            for _v210, _v211 in ipairs(_v1bd) do
              if _v211.uidText == _v20e then
                _v20f = table.remove(_v1bd, _v210)
                break
              end
            end
          else
            _v20f = table.remove(_v1bd, 1)
          end
          if _v20f and _v1b4 == _v20f.owner and not _v1b4.closed and _v20f.base then
            _v1b4.history[_v20f.base] = { hidden = true, recentWr = "", streak = 'Ẩn', form = "" }
            _v1af.revision = _v1af.revision + 1
          end
          return true
        end
        local _v212 = _v1aa(_v20c, "Uid", 'ullUid')
        local _v213 = _v212 ~= nil and tostring(_v212):gsub('%.0$', "") or ""
        local _v214, _v215
        local _v216
        if _v213 ~= "" and _v213 ~= "0" then
          for _v217, _v218 in ipairs(_v1bd) do
            if _v218.uidText == _v213 then
              _v214 = _v218.base
              _v215 = _v218.uidText
              _v216 = _v217
              break
            end
          end
          if not _v214 then
            for _v219, _v21a in pairs(_v1b4.wanted) do
              if tostring(_v21a.uid):gsub('%.0$', "") == _v213 then
                _v214 = _v219
                _v215 = _v213
                break
              end
            end
          end
        end
        if _v216 then
          table.remove(_v1bd, _v216)
        elseif not _v214 then
          return false
        end
        if not _v214 then
          return false
        end
        local _v21b = _v1aa(_v20c, 'RecordList', 'stRecordList') or _v20c
        local _v21c = _v1aa(_v21b, 'Record', 'astRecord', 'RecordList')
        local _v21d = {}
        local function _v21e(_v21f)
          if _v21f == nil then
            return
          end
          local _v220 = _v1ab(_v1aa(_v21f, 'GameStartTime', 'dwGameStartTime')) or 0
          if _v220 <= 0 then
            return
          end
          local _v221 = _v1ab(_v1aa(_v21f, 'WinCamp', 'bWinCamp')) or 0
          local _v222 = _v1aa(_v21f, 'PlayerFightData', 'astPlayerFightData')
          local _v223 = 0
          local function _v224(_v225)
            if _v225 == nil then
              return false
            end
            local _v226 = _v1aa(_v225, 'PlayerUid', 'ullPlayerUid', "Uid")
            local _v227 = _v1aa(_v225, 'RealAcntUid', 'ullRealAcntUid')
            local _v228 = _v1aa(_v225, 'MirrorUid', 'ullMirrorUid')
            local function _v229(_v22a)
              return _v22a ~= nil and tostring(_v22a):gsub('%.0$', "") == _v215
            end
            if _v229(_v226) or _v229(_v227) or _v229(_v228) then
              _v223 = _v1ab(_v1aa(_v225, 'PlayerCamp', 'bPlayerCamp')) or 0
              return true
            end
            return false
          end
          if _v222 ~= nil then
            if type(_v222) == 'table' then
              for _v22b, _v22c in ipairs(_v222) do
                if _v224(_v22c) then
                  break
                end
              end
            else
              local _v22d = _v1ab(_v1aa(_v21f, 'bPlayerCnt', 'PlayerCnt')) or _v1ab(_v1aa(_v222, 'Length')) or 0
              if _v22d <= 0 or _v22d > 10 then
                _v22d = _v1ab(_v1aa(_v222, 'Length')) or 0
              end
              for _v22e = 0, _v22d - 1 do
                if _v224(_v1aa(_v222, _v22e)) then
                  break
                end
              end
            end
          end
          if _v223 > 0 and _v221 > 0 then
            _v21d[#_v21d + 1] = { startTime = _v220, won = (_v223 == _v221) }
          end
        end
        if _v21c ~= nil then
          if type(_v21c) == 'table' then
            for _v22f, _v230 in ipairs(_v21c) do
              _v21e(_v230)
            end
          else
            local _v231 = _v1ab(_v1aa(_v21c, 'Length')) or 0
            for _v232 = 0, _v231 - 1 do
              _v21e(_v1aa(_v21c, _v232))
            end
          end
        end
        if #_v21d > 0 then
          table.sort(_v21d, function (_v233, _v234)
            return _v233.startTime > _v234.startTime
          end)
          local _v235 = math.min(20, #_v21d)
          local _v236 = 0
          local _v237 = _v21d[1].won
          local _v238 = 0
          local _v239 = false
          local _v23a = {}
          for _v23b = 1, _v235 do
            local _v23c = _v21d[_v23b].won
            if _v23c then
              _v236 = _v236 + 1
            end
            if not _v239 then
              if _v23c == _v237 then
                _v238 = _v238 + 1
              else
                _v239 = true
              end
            end
            if _v23b <= 5 then
              _v23a[#_v23a + 1] = _v23c and "T" or "B"
            end
          end
          local _v23d = string.format('%.0f%%', math.floor((_v236 * 100 / _v235) + 0.5))
          local _v23e = tostring(_v238) .. (_v237 and "W" or "L")
          _v1b4.history[_v214] = {
            hidden = false,
            recentWr = _v23d,
            streak = _v23e,
            form = table.concat(_v23a),
            count = _v235,
          }
        else
          _v1b4.history[_v214] = { hidden = true, recentWr = "", streak = 'Ẩn', form = "" }
        end
        _v1af.revision = _v1af.revision + 1
        return true
      end
      local function _v23f(_v240)
        local _v241 = _v1aa(_v1aa(_v1aa(_v240, 'pendingReqInfoList'), 2607), 1)
        if _v241 == nil then
          _v1bb, _v1bc = nil, nil
          return false
        end
        local _v242 = _v1c4()
        if _v241 ~= _v1bb then
          _v1bb = _v241
          _v1bc = _v242 or 0
          return true
        end
        if _v242 and _v1bc and (_v242 - _v1bc) >= 0.8 then
          return false
        end
        return true
      end
      local function _v243()
        local _v244 = _v1b5
        if not _v244 then
          return
        end
        _v1b5 = nil
        if rawget(_v244.profile, 'ResPlyaerDetailInfo') == _v244.response then
          rawset(_v244.profile, 'ResPlyaerDetailInfo', _v244.rawResponse)
        end
        if rawget(_v244.peer, 'handleLobbyMsgRecv') == _v244.receive then
          rawset(_v244.peer, 'handleLobbyMsgRecv', _v244.rawReceive)
        end
        if rawget(_v244.peer, 'SendLobbyMsg') == _v244.send then
          rawset(_v244.peer, 'SendLobbyMsg', _v244.rawSend)
        end
      end
      local function _v245()
        if _v1b4 or not _v1b5 then
          return
        end
        _v243()
        _v1af.status = 'idle'
      end
      local function _v246()
        if _v1b4 then
          _v1b4.closed = true
        end
        _v1b4 = nil
        _v1bd = {}
        _v1af.records = {}
        _v1af.count = 0
        _v1af.trackingFull = nil
        _v245()
      end
      local function _v247(_v248, _v249)
        if _v1b4 ~= _v248 or _v248.closed then
          return false
        end
        local _v24a = _v1aa(_v248.owner, 'canCheck')
        if type(_v24a) == 'function' then
          local _v24b, _v24c = pcall(_v24a, _v248.key)
          if not _v24b or _v24c == false then
            _v246()
            return false
          end
          if _v24c ~= true then
            _v1af.status = 'profile_context_pending'
            return _v249 == true
          end
        end
        return true
      end
      local function _v24d(_v24e)
        if _v1b4 then
          _v1b4.paused = _v24e
        end
        _v1af.status = _v24e
      end
      local function _v24f(_v250)
        if _v250 == _v1b6 then
          return
        end
        if _v1ab(_v1aa(_v1aa(_v250, 'PkgHead'), 'MsgID')) ~= 2606 then
          return
        end
        local _v251 = _v1aa(_v1aa(_v250, 'PkgData'), 'GetAcntDetailInfoReq')
        local _v252 = _v1cd(_v1aa(_v251, "Uid"), _v1aa(_v251, 'LogicWorldId'), _v1aa(_v251, 'MirrorUid'), _v1aa(_v251, 'BattleId'))
        if not _v252 then
          return
        end
        local _v253 = _v1c4() or 0
        local _v254 = _v1af.records[_v252]
        if _v254 then
          _v254.remaining = _v254.remaining + 1
          _v254.collided = true
          _v254.waiting = true
          _v254.deadline = _v253 + _v1b1
        elseif _v1af.count < _v1b0 then
          _v1af.records[_v252] = {
            key = _v252,
            remaining = 1,
            collided = true,
            waiting = true,
            deadline = _v253 + _v1b1
          }
          _v1af.count = _v1af.count + 1
        else
          _v1af.trackingFull = true
        end
      end
      local function _v255(_v256)
        _v1af.replies = _v1af.replies + 1
        local _v257 = _v1c4()
        _v1db(_v257)
        local _v258 = _v1aa(_v1aa(_v256, 'PkgData'), 'GetAcntDetailInfoRsp')
        local _v259 = _v1ab(_v1aa(_v1aa(_v258, 'ResultInfo'), 'ResultId'))
        if _v259 ~= 0 or _v1ab(_v1aa(_v258, 'SelectType')) ~= 0 then
          if _v1d7() > 0 then
            _v1af.status = 'unidentified_profile_result'
          end
          return false
        end
        local _v25a = _v1aa(_v1aa(_v258, 'AcntDetail'), 'OfSucc')
        local _v25b, _v25c = _v1cd(_v1aa(_v25a, "Uid"), _v1aa(_v25a, 'LogicWorldId'), _v1aa(_v25a, 'MirrorUid'), _v1aa(_v25a, 'BattleId'))
        if not _v25b then
          _v1af.status = 'profile_reply_context_missing'
          return false
        end
        local _v25d = _v1af.records[_v25b]
        local _v25e = _v1aa(_v25a, 'AcntName')
        if not _v25d then
          if _v1b4 and not _v1b4.closed and _v25c and _v1b4.wanted[_v25c] and not _v1b4.loaded[_v25c] and _v247(_v1b4, true) then
            local _v25f = _v1e7(_v25e)
            local _v260, _v261 = _v1ea(_v1aa(_v25a, 'Statistic'), false)
            local _v262 = _v202(_v25a)
            local _v263, _v264 = pcall(_v1f6, _v25a)
            if _v25f ~= "" then
              _v1b4.names[_v25c] = _v25f
              _v1af.applied = _v1af.applied + 1
            end
            if _v263 and _v264 ~= "" then
              _v1b4.ranks[_v25c] = _v264
              _v1af.ranked = _v1af.ranked + 1
            end
            if _v260 ~= "" then
              _v1b4.statistics[_v25c] = { games = _v260, winRate = _v261 }
            end
            if _v262 ~= "" then
              _v1b4.mmrs[_v25c] = _v262
            end
            _v1b4.loaded[_v25c] = _v1b4.names[_v25c] ~= nil and _v1b4.names[_v25c] ~= ""
            _v1af.revision = _v1af.revision + 1
          end
          _v1af.status = 'profile_reply_unmatched'
          return false
        end
        local _v265 = _v25d.owner
        local _v266 = (_v265 and _v265 == _v1b4 and not _v265.closed) and _v265 or ((not _v265 or _v25d.collided) and _v1b4 and not _v1b4.closed and _v25c and _v1b4.wanted[_v25c] and _v1b4 or nil)
        local _v267 = _v25d.completed == true or _v25d.processing == true
        local _v268 = not _v267 and not _v25d.collided and _v265 == _v1b4 and _v25d.attempts == 1 and _v25d.remaining == 1
        if _v266 and not _v267 then
          _v25d.processing = true
          local _v269 = _v1e7(_v25e)
          local _v26a, _v26b = _v1ea(_v1aa(_v25a, 'Statistic'), false)
          local _v26c = _v202(_v25a)
          local _v26d, _v26e = pcall(_v1f6, _v25a)
          if _v247(_v266, true) then
            if _v269 ~= "" then
              _v266.names[_v25c] = _v269
              _v1af.applied = _v1af.applied + 1
            elseif type(_v25e) == 'string' and #_v25e <= 64 then
              _v1af.empty = _v1af.empty + 1
            end
            if _v26d and _v26e ~= "" then
              _v266.ranks[_v25c] = _v26e
              _v1af.ranked = _v1af.ranked + 1
            else
              _v1af.rankErrors = _v1af.rankErrors + 1
            end
            if _v26a ~= "" then
              _v266.statistics[_v25c] = { games = _v26a, winRate = _v26b }
            end
            if _v26c ~= "" then
              _v266.mmrs[_v25c] = _v26c
            end
            _v266.loaded[_v25c] = _v266.names[_v25c] ~= nil and _v266.names[_v25c] ~= ""
            _v25d.completed = _v266.loaded[_v25c]
            _v1af.revision = _v1af.revision + 1
            if _v268 then
              _v1df(_v266, _v25d, _v257)
            end
          end
          _v25d.processing = false
        end
        _v25d.waiting = false
        _v25d.remaining = math.max(0, _v25d.remaining - 1)
        local _v26f = _v25d.owner ~= nil and not _v25d.collided
        if _v25d.remaining <= 0 and (_v25d.completed or _v25d.collided or not _v25d.owner) then
          _v1d4(_v25b, _v25d)
          if _v265 and _v265 == _v1b4 and not _v265.loaded[_v25c] then
            _v265.attempted[_v25c] = nil
          end
        end
        if _v1b4 then
          _v1af.status = _v26f and 'received' or 'forwarded_collision'
        end
        _v245()
        return _v26f
      end
      local function _v270()
        if _v1b5 then
          local _v271 = _v1aa(_v1aa(rawget(_G, "N"), 'NetworkModule'), 'instance')
          local _v272 = _v1aa(_v1aa(rawget(_G, 'package'), 'loaded'), 'AOV.PlayerInfo.PlayerInfoSys')
          if _v272 ~= _v1b5.profile or _v271 ~= _v1b5.network or rawget(_v1b5.profile, 'ResPlyaerDetailInfo') ~= _v1b5.response or _v1aa(_v271, 'SendLobbyMsg') ~= _v1b5.send or _v1aa(_v271, 'handleLobbyMsgRecv') ~= _v1b5.receive then
            _v243()
            _v24d('profile_binding_changed')
            return false
          end
          if type((_v1aa(_v1aa(_v271, 'registeredHandlers'), 2607))) ~= 'function' then
            _v24d('profile_response_route_missing')
            return false
          end
          return true
        end
        local _v273 = _v1aa(rawget(_G, 'package'), 'loaded')
        local _v274 = _v1aa(_v273, 'AOV.PlayerInfo.PlayerInfoSys')
        if type(_v274) ~= 'table' then
          pcall(require, 'AOV.PlayerInfo.PlayerInfoSys')
          _v273 = _v1aa(rawget(_G, 'package'), 'loaded')
          _v274 = _v1aa(_v273, 'AOV.PlayerInfo.PlayerInfoSys')
        end
        local _v275 = _v1aa(_v1aa(rawget(_G, "N"), 'NetworkModule'), 'instance')
        local _v276 = _v1aa(_v274, 'ResPlyaerDetailInfo')
        local _v277 = _v1aa(_v275, 'SendLobbyMsg')
        local _v278 = _v1aa(_v275, 'handleLobbyMsgRecv')
        local _v279 = _v1aa(_v275, 'CreateDefaultCSPKG')
        if type(_v274) ~= 'table' or type(_v276) ~= 'function' or type(_v277) ~= 'function' or type(_v278) ~= 'function' or type(_v279) ~= 'function' then
          _v1af.status = 'profile_bindings_missing'
          return false
        end
        if type((_v1aa(_v1aa(_v275, 'registeredHandlers'), 2607))) ~= 'function' then
          _v1af.status = 'profile_response_route_missing'
          return false
        end
        local _v27a = _v275
        if type(_v27a) ~= 'table' then
          local _v27b = _v1aa(rawget(_G, 'xlua'), 'getpeer')
          local _v27c, _v27d = pcall(function ()
            return _v27b(_v275)
          end)
          _v27a = _v27c and _v27d or nil
        end
        if type(_v27a) ~= 'table' then
          _v1af.status = 'network_peer_missing'
          return false
        end
        local _v27e = {
          profile = _v274,
          network = _v275,
          peer = _v27a,
          rawResponse = rawget(_v274, 'ResPlyaerDetailInfo'),
          rawSend = rawget(_v27a, 'SendLobbyMsg'),
          rawReceive = rawget(_v27a, 'handleLobbyMsgRecv')
        }
        _v27e.response = function (_v27f, ...)
          if _v1b5 ~= _v27e or not _v1b4 or _v1b4.closed then
            return _v276(_v27f, ...)
          end
          _v1af.moduleReplies = _v1af.moduleReplies + 1
          if _v1bf[_v1c2(_v27f)] then
            return _v276(_v27f, ...)
          end
          local _v280, _v281 = pcall(_v255, _v27f)
          if not _v280 then
            _v1af.errors = _v1af.errors + 1
            _v1af.status = 'profile_observe_error'
          end
          if not _v280 or not _v281 then
            _v1af.forwarded = _v1af.forwarded + 1
            return _v276(_v27f, ...)
          end
        end
        _v27e.receive = function (self, _v282, _v283, ...)
          if _v1b5 ~= _v27e or not _v1b4 or _v1b4.closed then
            return _v278(self, _v282, _v283, ...)
          end
          local _v284 = _v1ab(_v282)
          if _v284 == 1442 then
            local _v285, _v286 = pcall(_v206, _v283)
            if _v285 and _v286 then
              return true
            end
            return _v278(self, _v282, _v283, ...)
          end
          if _v284 ~= 2607 then
            return _v278(self, _v282, _v283, ...)
          end
          _v1af.ingress = _v1af.ingress + 1
          local _v287, _v288 = pcall(function ()
            if _v23f(self) then
              _v1af.ingressPending = _v1af.ingressPending + 1
            end
            return _v255(_v283)
          end)
          if not _v287 then
            _v1af.errors = _v1af.errors + 1
            _v1af.status = 'profile_observe_error'
          end
          if _v287 and _v288 then
            _v1af.ingressConsumed = _v1af.ingressConsumed + 1
            return true
          end
          _v1af.forwarded = _v1af.forwarded + 1
          local _v289 = _v1c2(_v283)
          _v1bf[_v289] = (_v1bf[_v289] or 0) + 1
          local _v28a = table.pack(pcall(_v278, self, _v282, _v283, ...))
          local _v28b = _v1bf[_v289] - 1
          _v1bf[_v289] = _v28b > 0 and _v28b or nil
          if not _v28a[1] then
            error(_v28a[2], 0)
          end
          return table.unpack(_v28a, 2, _v28a.n)
        end
        _v27e.send = function (self, _v28c, ...)
          if _v1b5 ~= _v27e or not _v1b4 or _v1b4.closed then
            return _v277(self, _v28c, ...)
          end
          local _v28d = pcall(_v24f, _v28c)
          if not _v28d then
            _v1af.errors = _v1af.errors + 1
            _v24d('profile_send_observe_error')
          end
          return _v277(self, _v28c, ...)
        end
        rawset(_v27a, 'SendLobbyMsg', _v27e.send)
        if _v1aa(_v275, 'SendLobbyMsg') ~= _v27e.send then
          if rawget(_v27a, 'SendLobbyMsg') == _v27e.send then
            rawset(_v27a, 'SendLobbyMsg', _v27e.rawSend)
          end
          _v1af.status = 'network_peer_shadow_failed'
          return false
        end
        rawset(_v27a, 'handleLobbyMsgRecv', _v27e.receive)
        if _v1aa(_v275, 'handleLobbyMsgRecv') ~= _v27e.receive then
          if rawget(_v27a, 'handleLobbyMsgRecv') == _v27e.receive then
            rawset(_v27a, 'handleLobbyMsgRecv', _v27e.rawReceive)
          end
          if rawget(_v27a, 'SendLobbyMsg') == _v27e.send then
            rawset(_v27a, 'SendLobbyMsg', _v27e.rawSend)
          end
          _v1af.status = 'network_receive_shadow_failed'
          return false
        end
        rawset(_v274, 'ResPlyaerDetailInfo', _v27e.response)
        _v1b5 = _v27e
        _v1af.status = 'ready'
        return true
      end
      function _v1af.attach(_v28e)
        if _v1b7 ~= _v28e then
          _v246()
        end
        _v1b7 = _v28e
      end
      function _v1af.begin(_v28f, _v290)
        if not _v1b4 or _v1b4.owner ~= _v28f or _v1b4.key ~= _v290.key then
          _v246()
          _v1af.serial = _v1af.serial + 1
          local _v291 = _v1c4()
          _v1b4 = {
            owner = _v28f,
            key = _v290.key,
            id = _v290.id,
            seq = _v290.seq,
            serial = _v1af.serial,
            names = {},
            ranks = {},
            statistics = {},
            mmrs = {},
            history = {},
            histAttempted = {},
            loaded = {},
            attempted = {},
            wanted = {},
            order = {},
            started = _v291,
            nextSend = _v291 or 0,
            rttSamples = 0,
            retryTimeout = _v1b1
          }
          _v1af.rttSamples = 0
          _v1af.retryTimeout = _v1b1
          _v1af.srtt = nil
          _v1af.rttvar = nil
        end
        _v1b4.wanted = {}
        _v1b4.order = {}
      end
      function _v1af.resolve(_v292, _v293, _v294, _v295)
        if not _v1b4 or _v1b4.owner ~= _v292 or _v1b4.closed then
          return ""
        end
        local _v296 = _v1aa(_v293, 'ullUid')
        local _v297, _v298 = _v1c9(_v296, _v1aa(_v293, 'iLogicWorldID'))
        if not _v297 then
          return ""
        end
        if not _v1b4.wanted[_v297] and #_v1b4.order < 10 then
          _v1b4.wanted[_v297] = { uid = _v296, world = _v298 }
          _v1b4.order[#_v1b4.order + 1] = _v297
        end
        return _v1b4.names[_v297] or ""
      end
      function _v1af.rank(_v299, _v29a)
        if not _v1b4 or _v1b4.owner ~= _v299 or _v1b4.closed then
          return ""
        end
        local _v29b = _v1c9(_v1aa(_v29a, 'ullUid'), _v1aa(_v29a, 'iLogicWorldID'))
        return _v29b and _v1b4.ranks[_v29b] or ""
      end
      function _v1af.statistics(_v29c, _v29d)
        if not _v1b4 or _v1b4.owner ~= _v29c or _v1b4.closed then
          return "", ""
        end
        local _v29e = _v1c9(_v1aa(_v29d, 'ullUid'), _v1aa(_v29d, 'iLogicWorldID'))
        local _v29f = _v29e and _v1b4.statistics[_v29e]
        return _v29f and _v29f.games or "", _v29f and _v29f.winRate or ""
      end
      function _v1af.mmr(_v2a0, _v2a1)
        if not _v1b4 or _v1b4.owner ~= _v2a0 or _v1b4.closed then
          return ""
        end
        local _v2a2 = _v1c9(_v1aa(_v2a1, 'ullUid'), _v1aa(_v2a1, 'iLogicWorldID'))
        return _v2a2 and _v1b4.mmrs[_v2a2] or ""
      end
      function _v1af.history(_v2a3, _v2a4)
        if not _v1b4 or _v1b4.owner ~= _v2a3 or _v1b4.closed then
          return "", "", ""
        end
        local _v2a5 = _v1c9(_v1aa(_v2a4, 'ullUid'), _v1aa(_v2a4, 'iLogicWorldID'))
        local _v2a6 = _v2a5 and _v1b4.history[_v2a5]
        if not _v2a6 then
          return "", "", ""
        end
        return _v2a6.recentWr or "", _v2a6.streak or "", _v2a6.form or ""
      end
      function _v1af.batch(_v2a7)
        if not _v1b4 or _v1b4.owner ~= _v2a7 or _v1b4.closed then
          return 'unavailable', false
        end
        for _v2a8, _v2a9 in ipairs(_v1b4.order) do
          if not _v1b4.loaded[_v2a9] then
            return 'loading', false
          end
        end
        return 'complete', false
      end
      local function _v2aa(_v2ab)
        if not _v2ab or _v2ab.closed or _v2ab.localSelfRead then
          return
        end
        pcall(function ()
          local _v2ac = _v1aa(_v1aa(rawget(_G, "N"), 'CRoleInfoManager'), 'instance')
          local _v2ad, _v2ae = pcall(function ()
            return _v2ac:GetMasterRoleInfo()
          end)
          local _v2af = _v2ad and _v1aa(_v2ae, 'playerUllUID')
          local _v2b0, _v2b1 = _v1c9(_v2af, _v1aa(_v2ae, 'logicWorldID'))
          if not _v2b0 or not _v2b1 or not _v2ab.wanted[_v2b0] or _v2ab.loaded[_v2b0] then
            return
          end
          local _v2b2 = _v1e7(_v1aa(_v2ae, 'Name'))
          local _v2b3, _v2b4 = _v1ea(_v1aa(_v2ae, 'pvpDetail'), true)
          local _v2b5, _v2b6 = pcall(_v1f6, {
            GradeOfRank = _v1aa(_v2ae, 'm_rankShowGrade'),
            CurClassOfRank = _v1aa(_v2ae, 'm_rankClass'),
            RankInfo = { Score = _v1aa(_v2ae, 'm_rankScore') }
          })
          if _v1b4 ~= _v2ab or _v2ab.closed then
            return
          end
          _v2ab.localSelfRead = true
          if _v2b2 ~= "" then
            _v2ab.names[_v2b0] = _v2b2
            _v1af.localApplied = _v1af.localApplied + 1
            _v2ab.statistics[_v2b0] = { games = _v2b3, winRate = _v2b4 }
            if _v2b5 and _v2b6 ~= "" then
              _v2ab.ranks[_v2b0] = _v2b6
              _v1af.localRanked = _v1af.localRanked + 1
            end
            local _v2b7 = _v1ab(_v1aa(_v2ae, 'm_rankMMR', 'm_mmr', "MMR", 'iMMR'))
            if _v2b7 and _v2b7 > 0 and _v2b7 < 100000 then
              _v2ab.mmrs[_v2b0] = string.format('%.0f', _v2b7)
              _v2ab.loaded[_v2b0] = true
              _v2ab.attempted[_v2b0] = true
            end
            _v1af.revision = _v1af.revision + 1
          end
        end)
      end
      local function _v2b8(_v2b9, _v2ba)
        local _v2bb = _v1b4
        if _v1b8 or not _v2bb or _v2bb.owner ~= _v2b9 or not _v247(_v2bb) or _v2bb.paused then
          return
        end
        _v2aa(_v2bb)
        local _v2bc = _v1c4()
        if not _v2bc then
          _v1af.status = 'profile_clock_missing'
          return
        end
        _v1db(_v2bc)
        local _v2bd = _v1c7()
        if not _v2ba then
          if _v2bc < _v2bb.nextSend or (_v2bd and _v1b9 == _v2bd) or (_v1ba and _v2bc < _v1ba + _v1b2[1]) then
            return
          end
        end
        if _v1af.trackingFull then
          _v24d('profile_manual_tracking_limit')
          return
        end
        local _v2be, _v2bf, _v2c0
        for _v2c1, _v2c2 in ipairs(_v2bb.order) do
          if not _v2bb.loaded[_v2c2] and not _v2bb.attempted[_v2c2] and not _v1af.records[_v2c2 .. ':0:0'] then
            _v2be = _v2c2
            _v2bf = _v2bb.wanted[_v2c2]
            break
          end
        end
        if not _v2be and not _v2ba then
          for _v2c3, _v2c4 in ipairs(_v2bb.order) do
            local _v2c5 = _v1af.records[_v2c4 .. ':0:0']
            if not _v2bb.loaded[_v2c4] and _v2c5 and _v2c5.owner == _v2bb and not _v2c5.completed and not _v2c5.collided and _v2bc >= (_v2c5.retryAt or math.huge) and (not _v2c0 or _v2c5.attempts < _v2c0.attempts or (_v2c5.attempts == _v2c0.attempts and _v2c5.retryAt < _v2c0.retryAt)) then
              _v2be = _v2c4
              _v2bf = _v2bb.wanted[_v2c4]
              _v2c0 = _v2c5
            end
          end
        end
        if not _v2be then
          return
        end
        if not _v2c0 and _v1af.count >= _v1b0 then
          _v24d('profile_unresolved_limit')
          return
        end
        local _v2c6 = _v2be .. ':0:0'
        _v1b8 = true
        _v2bb.dispatching = true
        local _v2d5 = pcall(function ()
          if not _v270() then
            return
          end
          local _v2c7 = _v1b5.network
          if _v23f(_v2c7) then
            _v1af.status = 'profile_response_waiter_active'
            return
          end
          local _v2c8 = _v1aa(_v1aa(rawget(_G, "N"), 'CRoleInfoManager'), 'instance')
          local _v2c9, _v2ca = pcall(function ()
            return _v2c8:GetMasterRoleInfo()
          end)
          local _v2cb = _v2c9 and _v1aa(_v2ca, 'playerUllUID')
          local _v2cc, _v2cd = _v1c9(_v2cb, _v1aa(_v2ca, 'logicWorldID'))
          if not _v2cd then
            _v24d('profile_master_missing')
            return
          end
          if _v1b4 ~= _v2bb or _v2bb.closed or _v2bb.paused then
            return
          end
          _v2aa(_v2bb)
          if _v2bb.loaded[_v2be] then
            return
          end
          if _v2c0 then
            if _v1af.records[_v2c6] ~= _v2c0 or _v2c0.completed or _v2c0.collided then
              return
            end
          elseif _v1af.records[_v2c6] or _v1af.count >= _v1b0 then
            return
          end
          local _v2ce = {
            GetAcntDetailInfoReq = {
              Uid = _v2bf.uid,
              LogicWorldId = _v2bf.world,
              RealAcntUid = _v2cb,
              RealAcntLogicWorldID = _v2cd,
              MirrorUid = 0,
              BattleId = 0
            }
          }
          local _v2cf, _v2d0 = pcall(function ()
            return _v2c7:CreateDefaultCSPKG(2606, _v2ce)
          end)
          if not _v2cf or not _v2d0 or _v1ab(_v1aa(_v1aa(_v2d0, 'PkgHead'), 'MsgID')) ~= 2606 then
            _v1af.errors = _v1af.errors + 1
            _v2bb.paused = 'profile_pack_error'
            _v1af.status = _v2bb.paused
            return
          end
          if _v1b4 ~= _v2bb or _v2bb.closed or _v2bb.paused or not _v270() then
            return
          end
          local _v2d1 = _v1c4()
          local _v2d2 = _v1c7()
          if not _v247(_v2bb) or _v2bb.paused or not _v2d1 then
            return
          end
          if not _v2ba then
            if _v2d1 < _v2bb.nextSend or (_v1ba and _v2d1 < _v1ba + _v1b2[1]) then
              return
            end
            if _v2d2 and _v1b9 == _v2d2 then
              return
            end
          end
          if _v23f(_v2c7) then
            _v1af.status = 'profile_response_waiter_active'
            return
          end
          if _v2c0 then
            if _v1af.records[_v2c6] ~= _v2c0 or _v2c0.completed or _v2c0.collided then
              return
            end
          else
            if _v1af.records[_v2c6] or _v1af.count >= _v1b0 then
              return
            end
            _v2c0 = { key = _v2c6, owner = _v2bb, remaining = 0, attempts = 0 }
            _v1af.records[_v2c6] = _v2c0
            _v1af.count = _v1af.count + 1
          end
          if _v2c0.attempts == 0 then
            _v2c0.retryTimeout = _v2bb.retryTimeout
          else
            _v2c0.retryTimeout = math.min(_v1b1, math.max(_v2c0.retryTimeout or _v1b1, _v2bb.retryTimeout) * 2)
          end
          _v2c0.attempts = _v2c0.attempts + 1
          _v2c0.remaining = _v2c0.remaining + 1
          _v2c0.firstSent = _v2c0.firstSent or _v2d1
          _v2c0.lastSent = _v2d1
          _v2c0.lastFrame = _v2d2
          _v2c0.waiting = true
          _v2c0.deadline = _v2d1 + _v2c0.retryTimeout
          _v2c0.retryAt = _v2c0.deadline
          _v2bb.attempted[_v2be] = true
          _v2bb.nextSend = _v2d1 + _v1b2[math.min(_v2c0.attempts, #_v1b2)]
          _v1b9 = _v2d2
          _v1ba = _v2d1
          if _v2c0.attempts > 1 then
            _v1af.retries = _v1af.retries + 1
          end
          _v1b6 = _v2d0
          local _v2d3, _v2d4 = pcall(function ()
            return _v2c7:SendLobbyMsg(_v2d0, false)
          end)
          _v1b6 = nil
          _v1af.sent = _v1af.sent + 1
          if not _v2d3 or _v2d4 ~= true then
            _v1af.errors = _v1af.errors + 1
            _v2c0.waiting = false
            _v2c0.timedOut = true
            _v1af.status = 'profile_send_error'
          else
            _v1af.enqueued = _v1af.enqueued + 1
            if _v1b4 == _v2bb and not _v2bb.closed and not _v2bb.paused then
              _v1af.status = 'waiting'
            end
          end
        end) _v1b6 = nil
        _v2bb.dispatching = false
        _v1b8 = false if not _v2d5 then
          _v1af.errors = _v1af.errors + 1
          _v2bb.paused = 'profile_dispatch_error'
          _v1af.status = _v2bb.paused
        end _v245() return _v2d5 and _v1b4 == _v2bb and not _v2bb.closed and _v2bb.attempted[_v2be] == true
      end local function _v2d6(_v2d7)
        local _v2d8 = _v1b4
        if _v1b8 or not _v2d8 or _v2d8.owner ~= _v2d7 or not _v247(_v2d8) then
          return
        end
        local _v2d9 = _v1c4()
        if not _v2d9 then
          return
        end
        for _v2da = #_v1bd, 1, -1 do
          local _v2db = _v1bd[_v2da]
          if _v2db.owner ~= _v2d8 or _v2d9 >= _v2db.deadline then
            if _v2db.owner == _v2d8 and _v2db.base and not _v2d8.history[_v2db.base] then
              _v2d8.history[_v2db.base] = { hidden = true, recentWr = "", streak = 'Ẩn', form = "" }
            end
            table.remove(_v1bd, _v2da)
          end
        end
        if #_v1bd >= 2 then
          return
        end
        if _v1be and _v2d9 < _v1be + 0.03 then
          return
        end
        if not _v270() then
          return
        end
        local _v2dc = _v1b5.network
        if not _v2dc then
          return
        end
        local _v2dd = _v1aa(rawget(_G, "M"), 'CSID_CMD_FIGHTHISTORYLIST_REQ') or 1441
        local _v2de = _v1aa(rawget(_G, "M"), 'SCID_CMD_FIGHTHISTORYLIST_RSP') or _v1aa(rawget(_G, "M"), 'CSID_CMD_FIGHTHISTORYLIST_RSP') or 1442
        while #_v1bd < 2 do
          local _v2df, _v2e0
          for _v2e1, _v2e2 in ipairs(_v2d8.order) do
            if not _v2d8.history[_v2e2] and not _v2d8.histAttempted[_v2e2] then
              _v2df = _v2e2
              _v2e0 = _v2d8.wanted[_v2e2]
              break
            end
          end
          if not _v2df or not _v2e0 then
            break
          end
          local _v2e4, _v2e5 = pcall(function ()
            local _v2e3 = _v2dc:CreateDefaultCSPKG(_v2dd, {
              FightHistoryListReq = { Uid = _v2e0.uid, LogicWorldID = _v2e0.world, }
            })
            pcall(function ()
              _v2e3.stPkgData.stFightHistoryListReq.ullUid = _v2e0.uid
              _v2e3.stPkgData.stFightHistoryListReq.dwLogicWorldID = _v2e0.world
            end)
            return _v2e3
          end)
          _v2d8.histAttempted[_v2df] = true
          if _v2e4 and _v2e5 then
            local _v2e6 = {
              owner = _v2d8,
              base = _v2df,
              uidText = tostring(_v2e0.uid):gsub('%.0$', ""),
              deadline = _v2d9 + 0.85,
            }
            _v1bd[#_v1bd + 1] = _v2e6
            _v1be = _v2d9
            local _v2e7 = pcall(function ()
              _v2dc:SendLobbyMsg(_v2e5, false)
            end)
            if not _v2e7 then
              table.remove(_v1bd)
              break
            end
          end
        end
      end function _v1af.step(_v2e8)
        local _v2e9 = _v1b4
        if _v1b8 or not _v2e9 or _v2e9.owner ~= _v2e8 or not _v247(_v2e9) then
          return
        end
        _v2e9.paused = nil
        _v2aa(_v2e9)
        local _v2ea = 0
        for _v2eb, _v2ec in ipairs(_v2e9.order) do
          if not _v2e9.loaded[_v2ec] and not _v2e9.attempted[_v2ec] and not _v1af.records[_v2ec .. ':0:0'] then
            local _v2ed = _v1c4()
            if _v2ea == 0 and (not _v1ba or (_v2ed and _v2ed >= _v1ba + _v1b2[1])) then
              for _v2ee = 1, 4 do
                if not _v2b8(_v2e8, true) then
                  break
                end
                _v2ea = _v2ea + 1
                if _v1b4 ~= _v2e9 or _v2e9.closed then
                  return
                end
              end
            end
            pcall(_v2d6, _v2e8)
            return
          end
        end
        _v2b8(_v2e8, false)
        pcall(_v2d6, _v2e8)
      end function _v1af.maintain()
        if _v1b4 and _v247(_v1b4) then
          _v1db(_v1c4())
        end
      end function _v1af.endRoom(_v2ef)
        if _v1b4 and _v1b4.owner == _v2ef then
          _v246()
        end
      end function _v1af.stop(_v2f0)
        if _v1b7 == _v2f0 then
          _v1b7 = nil
        end
        if _v1b4 and _v1b4.owner == _v2f0 then
          _v246()
        else
          _v245()
        end
      end rawset(_G, _v1ad, _v1af) return _v1af
    end local _v2f1 local _v2f2, _v2f3 local function _v2f4(_v2f5, ...)
      if _v2f5 == nil then
        return nil
      end
      for _v2f6 = 1, select("#", ...) do
        local _v2f7 = select(_v2f6, ...)
        local _v2f8, _v2f9 = pcall(function ()
          return _v2f5[_v2f7]
        end)
        if _v2f8 and _v2f9 ~= nil then
          return _v2f9
        end
      end
    end local function _v2fa(_v2fb)
      return tonumber(_v2fb) or tonumber(_v2f4(_v2fb, 'value__'))
    end local function _v2fc(_v2fd)
      return (tostring(_v2fd or ""):gsub('[%c]', " "))
    end local function _v2fe(_v2ff)
      local _v300 = _v2f4(_v2ff, 'CoundownTime')
      if _v300 and _v300:IsRunning() then
        return _v300
      end
      if not _v2ff then
        return nil
      end
      local _v301, _v302 = pcall(function ()
        return _v2ff:GetComponentInChildren(typeof(CS.Assets.Scripts.GameSystem.MatchingConfirmBoxHolidayBGView))
      end)
      _v300 = _v301 and _v2f4(_v302, 'CoundownTime')
      if _v300 and _v300:IsRunning() then
        return _v300
      end
    end local _v303, _v304 = nil, nil local function _v305()
      local _v306 = rawget(_G, "N")
      if type(_v306) ~= 'table' then
        return nil
      end
      local _v307 = _v2f4(_v2f4(_v2f4(_v2f4(CS, 'Assets'), 'Scripts'), "UI"), 'CUIManager')
      local _v308 = _v307 and (_v2f4(_v307, 'instance') or (type(_v2f4(_v307, 'GetInstance')) == 'function' and select(2, pcall(_v307.GetInstance)) or nil))
      if not _v308 then
        return nil
      end
      local _v309 = {}
      local _v30a = _v2f4(_v306.CMatchingSystem, 'PATH_MASTER_MATCHING_CONFIRMBOX')
      if type(_v30a) == 'string' and _v30a ~= "" then
        _v309[#_v309 + 1] = _v30a
      end
      _v309[#_v309 + 1] = 'UGUI/Form/System/PvP/Matching/Form_MasterMatchingConfirmBox.prefab'
      for _v30b = 1, #_v309 do
        local _v30c, _v30d = pcall(function ()
          return _v308:GetForm(_v309[_v30b])
        end)
        if _v30c and _v30d ~= nil then
          return _v30d
        end
      end
      return nil
    end local function _v30e(_v30f)
      if not _v30f then
        return nil
      end
      local _v310, _v311 = pcall(function ()
        return _v2fa(_v30f:GetCurrentTime())
      end)
      if not _v310 or not _v311 then
        return nil
      end
      local _v312 = _v2f4(_v30f, 'm_timerType')
      if _v2fa(_v312) == 1 or tostring(_v312) == 'CountDown' then
        return _v311
      elseif _v2fa(_v2f4(_v30f, 'm_totalTime')) then
        return _v2fa(_v2f4(_v30f, 'm_totalTime')) - _v311
      end
      return nil
    end
    local function _v313()
      local _v314 = rawget(_G, "N")
      if type(_v314) ~= 'table' then
        return nil, 'pending'
      end
      local _v315 = _v2f4(_v314.CMatchingSystem, 'instance')
      local _v316 = _v2f4(_v315, 'IsMatchSucess')
      if _v316 == false then
        _v303, _v304 = nil, nil
        return nil, 'closed'
      end
      if _v316 ~= true then
        return nil, 'pending'
      end
      local _v317 = _v2f4(_v2f4(_v314.CRoomSystem, 'instance'), 'roomInfo')
      local _v318 = _v2fa(_v2f4(_v317, 'dwRoomID'))
      local _v319 = _v2fa(_v2f4(_v317, 'dwRoomSeq'))
      if not _v318 or _v318 == 0 or not _v319 then
        return nil, 'pending'
      end
      local _v31a = _v317:GetSelfMemberInfo()
      if not _v31a then
        return nil, 'pending'
      end
      local _v31b = tostring(_v318) .. "/" .. tostring(_v319)
      local _v31c
      local _v31d = false
      local _v31e, _v31f = pcall(function ()
        return _v314.CMatchingSystem.GetMatchingConfirmBoxHolidayView(false)
      end)
      local _v320 = (_v31e and _v31f ~= nil) and _v2f4(_v2f4(_v31f, 'gameObject'), 'activeInHierarchy') or nil
      if _v320 == true then
        _v31c = _v30e(_v2fe(_v31f))
      else
        local _v321, _v322 = pcall(function ()
          return _v317:IsMasterMatchingMode() == true
        end)
        local _v323 = _v305()
        local _v324 = (_v323 ~= nil) and _v2f4(_v2f4(_v323, 'gameObject'), 'activeInHierarchy') or nil
        if _v324 == true or (_v321 and _v322 == true and _v324 ~= false) then
          _v31d = true
          if _v323 ~= nil then
            local _v325 = _v2f4(_v323, 'CoundownTime')
            if not (_v325 and _v325:IsRunning()) then
              local _v327, _v328 = pcall(function ()
                local _v326 = CS.Assets.Scripts.UI.CUITimerScript
                return _v326 and _v323:GetComponentInChildren(typeof(_v326)) or nil
              end)
              if _v327 and _v328 and _v328:IsRunning() then
                _v325 = _v328
              end
            end
            _v31c = _v30e(_v325)
          end
          if not _v31c then
            local _v329 = _v2fa(_v2f4(_v2f4(CS.UnityEngine, 'Time'), 'realtimeSinceStartup')) or 0
            if _v303 ~= _v31b then
              _v303, _v304 = _v31b, _v329
            end
            _v31c = math.max(0, 20 - (_v329 - (_v304 or _v329)))
            if _v31c <= 0 then
              return nil, 'closed'
            end
          end
        else
          if _v320 == false or _v324 == false then
            return nil, 'closed'
          end
          return nil, 'pending'
        end
      end
      return {
        key = _v31b,
        id = _v318,
        seq = _v319,
        isMaster = _v31d,
        matching = _v315,
        room = _v317,
        me = _v31a,
        seconds = _v31c,
        total = _v2fa(_v2f4(_v315, 'currentMapPlayerNum')),
        selfConfirmed = _v2f4(_v31a, 'HaveConfirm') == true,
      }
    end
    local function _v32a(_v32b, ...)
      local _v32c = _v2f4(_v2f2, _v32b)
      if type(_v32c) ~= 'function' then
        return false
      end
      return pcall(_v32c, _v2f3, ...)
    end
    local function _v32d(_v32e)
      if type(_v32e) ~= 'string' or #_v32e > 2048 then
        return ""
      end
      _v32e = _v2fc(_v32e:gsub('%z+$', ""))
      local _v32f = _v2f4(rawget(_G, 'utf8'), "len")
      if type(_v32f) == 'function' then
        local _v330, _v331 = pcall(_v32f, _v32e)
        if not _v330 or not _v331 then
          return ""
        end
      end
      return _v32e:find("%S") and _v32e or ""
    end
    local function _v332(_v333)
      if _v333 == nil then
        return ""
      end
      local _v334, _v335 = pcall(tostring, _v333)
      if not _v334 then
        return ""
      end
      _v335 = _v335:gsub('%.0$', "")
      return _v335:match('^%d+$') and _v335 or ""
    end
    local function _v336(_v337)
      local _v338 = _v2fa(_v337)
      return _v338 and _v338 == math.floor(_v338) and _v338 >= 1 and _v338 <= 6 and _v338 or nil
    end
    local function _v339(_v33a)
      local _v33b = _v2fa(_v33a)
      if not _v33b or _v33b ~= math.floor(_v33b) or _v33b < 0 or _v33b > 4294967295 then
        return nil
      end
      if _v33b == 62 then
        return 6
      end
      for _v33c = 1, 5 do
        if math.floor(_v33b / 2 ^ _v33c) % 2 == 1 then
          return _v33c
        end
      end
    end
    local function _v33d(_v33e)
      if type(_v33e) ~= 'string' then
        return
      end
      local _v33f, _v340, _v341 = _v33e:match('^([un]):(%d+):(-?%d+)$')
      if _v340 then
        return _v340, tonumber(_v341), _v33f == "n" and 2 or 1
      end
    end
    local function _v342(_v343, _v344, _v345, _v346)
      local _v347, _v348, _v349 = _v33d(_v343)
      if not _v347 or (_v346 and _v346 ~= 0 and _v346 ~= _v349) then
        return false
      end
      if _v349 == 2 and _v346 == 2 and (_v347 == "0" or (_v344 ~= "" and _v344 == _v347 and _v345 == 0)) then
        return true
      end
      if _v344 ~= "" and _v344 ~= _v347 then
        return false
      end
      return _v345 == nil or _v348 == _v345
    end
    local _v34a
    local function _v34b(_v34c, _v34d, _v34e)
      local _v34f = rawget(_G, "N")
      if type(_v34f) ~= 'table' then
        return 'names_stale'
      end
      local _v350 = _v2f4(_v2f4(_v34f.CRoomSystem, 'instance'), 'roomInfo')
      if type(_v34e) ~= 'table' or _v2fa(_v2f4(_v350, 'dwRoomID')) ~= _v34c or _v2fa(_v2f4(_v350, 'dwRoomSeq')) ~= _v34d then
        return 'names_stale'
      end
      local _v351 = _v34a and _v34a.id == _v34c and _v34a.seq == _v34d and _v34a or {
        id = _v34c,
        seq = _v34d,
        values = {}
      }
      local _v352 = {}
      for _v353, _v354 in pairs(_v351.values) do
        _v352[_v353] = _v354
      end
      local _v355 = {}
      for _v356, _v357 in pairs(_v34e) do
        if type(_v356) == 'string' and type(_v357) == 'string' and _v357 ~= "" then
          local _v358, _v359 = _v356:match('^([oa]):(.+)$')
          if _v358 and _v352[_v356] ~= _v357 then
            _v355[_v352[_v356] or ""] = true
            _v352[(_v358 == "o" and "p:" or "c:") .. _v359] = nil
            _v352[(_v358 == "o" and "l:" or "b:") .. _v359] = nil
          end
          if _v358 then
            _v352[_v356] = _v2fc(_v357)
          end
        end
      end
      for _v35a in pairs(_v355) do
        local _v35b = false
        for _v35c, _v35d in pairs(_v352) do
          if _v35c:match('^[oa]:') and _v35d == _v35a then
            _v35b = true
            break
          end
        end
        local _v35e, _v35f = _v33d(_v35a)
        if _v35e and not _v35b then
          _v352["u:" .. _v35e .. ":" .. string.format('%.0f', _v35f)] = nil
        end
      end
      for _v360, _v361 in pairs(_v34e) do
        if type(_v360) == 'string' and type(_v361) == 'string' and _v361 ~= "" then
          if _v360:match('^[pcu]:') then
            local _v362 = _v32d(_v361)
            if _v362 ~= "" then
              _v352[_v360] = _v362
            end
          elseif _v360:match('^[lb]:') then
            local _v363 = _v336(_v361)
            if _v363 then
              _v352[_v360] = tostring(_v363)
            end
          elseif _v360:match('^[oa]:') then
            _v352[_v360] = _v2fc(_v361)
          end
        end
      end
      _v34a = { id = _v34c, seq = _v34d, values = _v352 }
      return 'names_ok'
    end
    local function _v364(_v365, _v366, _v367, _v368, _v369, _v36a, _v36b)
      if not _v34a or _v34a.id ~= _v365.id or _v34a.seq ~= _v365.seq then
        return "", nil
      end
      local _v36c = _v34a.values
      local _v36d = tostring(_v366) .. ":" .. tostring(_v368)
      local _v36e = tostring(_v367) .. ":" .. tostring(_v368)
      local _v36f, _v370 = "", nil
      local _v371 = false
      local _v372 = _v36b ~= 2
      for _v373, _v374 in ipairs({
        { "a:", "c:", "b:", _v36d },
        { "o:", "p:", "l:", _v36e }
      }) do
        local _v375 = _v36c[_v374[1] .. _v374[4]]
        if _v375 then
          if _v342(_v375, _v369, _v36a, _v36b) then
            local _v376, _v377, _v378 = _v33d(_v375)
            if _v378 == 2 then
              _v372 = false
            end
            if _v36f == "" then
              _v36f = _v32d(_v36c[_v374[2] .. _v374[4]])
            end
            _v370 = _v370 or _v336(_v36c[_v374[3] .. _v374[4]])
          else
            _v371 = true
          end
        end
      end
      if _v36f == "" and _v372 and not _v371 and _v369 ~= "" and _v369 ~= "0" then
        if _v36a ~= nil then
          _v36f = _v32d(_v36c["u:" .. _v369 .. ":" .. string.format('%.0f', _v36a)])
        else
          local _v379, _v37a = "", false
          for _v37b, _v37c in pairs(_v36c) do
            if _v37b:match("^u:" .. _v369 .. ':%-?%d+$') then
              local _v37d = _v32d(_v37c)
              if _v37d ~= "" then
                if _v379 ~= "" then
                  _v37a = true
                  break
                end
                _v379 = _v37d
              end
            end
          end
          if not _v37a then
            _v36f = _v379
          end
        end
      end
      return _v36f, _v370
    end
    local function _v37e(_v37f, _v380, _v381, _v382, _v383)
      if not _v37f then
        return false
      end
      if _v37f.uid ~= "" and _v381 ~= "" and _v37f.uid ~= _v381 then
        return false
      end
      if _v37f.world ~= nil and _v382 ~= nil and _v37f.world ~= _v382 then
        return false
      end
      if _v37f.kind and _v37f.kind ~= 0 and _v383 and _v383 ~= 0 and _v37f.kind ~= _v383 then
        return false
      end
      if _v381 == "" or _v381 == "0" or _v37f.uid == "" or _v37f.uid == "0" then
        return _v37f.item == _v380
      end
      return true
    end
    local function _v384(_v385, _v386, _v387, _v388, _v389)
      local _v38a = _v332(_v2f4(_v386, 'ullUid'))
      local _v38b = _v2fa(_v2f4(_v386, 'iLogicWorldID'))
      local _v38c = _v2fa(_v2f4(_v386, 'RoomMemberType'))
      local _v38d = _v2fa(_v2f4(_v386, 'dwPosOfCamp')) or _v389
      local _v38e = tostring(_v388) .. ":" .. tostring(_v38d)
      local _v38f = _v34a and _v34a.id == _v385.id and _v34a.seq == _v385.seq and _v34a.values
      local _v390 = _v38f and (_v38f["a:" .. _v387 .. ":" .. _v38d] or _v38f["o:" .. _v388 .. ":" .. _v38d])
      local _v391 = _v2f1.basic[_v38e]
      if not _v37e(_v391, _v386, _v38a, _v38b, _v38c) or (_v391 and _v390 and _v391.nativeOwner and _v390 ~= _v391.nativeOwner) or (_v391 and _v390 and not _v342(_v390, _v391.uid, _v391.world, _v391.kind)) then
        _v391 = nil
      end
      local _v392, _v393 = _v364(_v385, _v387, _v388, _v38d, _v38a, _v38b, _v38c)
      local _v394 = _v32d(_v2f4(_v386, 'MemberName'))
      local _v395 = _v392 ~= "" and _v392 or _v394
      if _v395 == "" and _v391 then
        _v395 = _v391.name
      end
      local _v396 = _v339(_v2f4(_v386, 'dwSvrAllocLaneFlag')) or _v393 or (_v391 and _v391.lane)
      local _v397, _v398, _v399, _v39a, _v39b, _v39c, _v39d = "", "", "", "", "", "", ""
      if _v385.profilesReady then
        local _v39e, _v39f = _v32a('resolve', _v386, _v388, _v389)
        if _v395 == "" and _v39e then
          _v395 = _v32d(_v39f)
        end
        local _v3a0, _v3a1 = _v32a('rank', _v386)
        if _v3a0 and type(_v3a1) == 'string' then
          _v397 = _v2fc(_v3a1)
        end
        local _v3a2, _v3a3, _v3a4 = _v32a('statistics', _v386)
        if _v3a2 then
          if type(_v3a3) == 'string' then
            _v398 = _v2fc(_v3a3)
          end
          if type(_v3a4) == 'string' then
            _v399 = _v2fc(_v3a4)
          end
        end
        local _v3a5, _v3a6 = _v32a("mmr", _v386)
        if _v3a5 and type(_v3a6) == 'string' then
          _v39a = _v2fc(_v3a6)
        end
        local _v3a7, _v3a8, _v3a9, _v3aa = _v32a('history', _v386)
        if _v3a7 then
          if type(_v3a8) == 'string' then
            _v39b = _v2fc(_v3a8)
          end
          if type(_v3a9) == 'string' then
            _v39c = _v2fc(_v3a9)
          end
          if type(_v3aa) == 'string' then
            _v39d = _v2fc(_v3aa)
          end
        end
      end
      if _v38c == 2 and (_v38a == "" or _v38a == "0") then
        if _v395 == "" then
          _v395 = 'Máy'
        end
        if _v397 == "" then
          _v397 = "—"
        end
        if _v398 == "" then
          _v398 = "—"
        end
        if _v399 == "" then
          _v399 = "—"
        end
        if _v39a == "" then
          _v39a = "—"
        end
        if _v39c == "" then
          _v39c = "—"
        end
      end
      _v2f1.basic[_v38e] = {
        item = _v386,
        uid = _v38a,
        world = _v38b,
        kind = _v38c,
        name = _v395,
        lane = _v396,
        nativeOwner = _v390
      }
      local _v3ab = _v332(_v2f4(_v385.me, 'ullUid'))
      return {
        side = _v388,
        name = _v395,
        lane = _v396,
        rank = _v397,
        games = _v398,
        winRate = _v399,
        mmr = _v39a,
        recentWr = _v39b,
        streak = _v39c,
        form = _v39d,
        item = _v386,
        uid = _v38a,
        world = _v38b,
        kind = _v38c,
        camp = _v387,
        pos = _v38d,
        token = _v38e .. ":" .. _v38a .. ":" .. tostring(_v38b),
        mine = _v386 == _v385.me or (_v38a ~= "" and _v38a ~= "0" and _v38a == _v3ab),
        ready = _v2f4(_v386, 'HaveConfirm') == true
      }
    end
    local function _v3ac(_v3ad, _v3ae, _v3af, _v3b0, _v3b1)
      local _v3b2 = _v34a and _v34a.id == _v3ad.id and _v34a.seq == _v3ad.seq and _v34a.values
      local _v3b3 = _v3b2 and (_v3b2["a:" .. _v3ae .. ":" .. _v3b0] or _v3b2["o:" .. _v3af .. ":" .. _v3b0])
      if _v3b1 and (not _v3b3 or _v342(_v3b3, _v3b1.uid, _v3b1.world, _v3b1.kind)) then
        return _v3b1
      end
      local _v3b4, _v3b5, _v3b6 = _v33d(_v3b3)
      if not _v3b4 then
        return
      end
      local _v3b7, _v3b8 = _v364(_v3ad, _v3ae, _v3af, _v3b0, _v3b4, _v3b5, _v3b6)
      return {
        side = _v3af,
        name = _v3b7,
        lane = _v3b8,
        rank = "",
        games = "",
        winRate = "",
        uid = _v3b4,
        world = _v3b5,
        kind = _v3b6,
        camp = _v3ae,
        pos = _v3b0,
        token = tostring(_v3af) .. ":" .. _v3b0 .. ":" .. _v3b3,
        mine = _v3b4 ~= "0" and _v3b4 == _v332(_v2f4(_v3ad.me, 'ullUid')),
        ready = false
      }
    end
    local function _v3b9(_v3ba, _v3bb, _v3bc, _v3bd)
      local _v3be, _v3bf = pcall(function ()
        return _v3ba.room:GetMemberInfos(_v3bb)
      end)
      local _v3c0 = _v3be and _v2fa(_v2f4(_v3bf, 'Count'))
      if _v3c0 then
        _v3c0 = math.max(0, math.min(5, math.floor(_v3c0)))
      end
      local _v3c1 = _v2f1.rows[_v3bc] or {}
      local _v3c2 = {}
      for _v3c3 = 0, 4 do
        local _v3c4
        if _v3c0 and _v3c3 < _v3c0 then
          _v3c4 = _v2f4(_v3bf, _v3c3)
          if not _v3c4 and type(_v2f4(_v3bf, 'get_Item')) == 'function' then
            local _v3c5, _v3c6 = pcall(function ()
              return _v3bf:get_Item(_v3c3)
            end)
            if _v3c5 then
              _v3c4 = _v3c6
            end
          end
        end
        local _v3c7
        if _v3c4 then
          _v3c7 = _v384(_v3ba, _v3c4, _v3bb, _v3bc, _v3c3)
        else
          local _v3c8 = not _v3c0 or _v3c0 == 0 or _v3c3 < _v3c0
          local _v3c9 = _v3c8 and _v3c1[_v3c3] or nil
          _v3c7 = _v3ac(_v3ba, _v3bb, _v3bc, _v3c3, _v3c9)
          if _v3c8 or _v3c7 then
            _v3ba.basicPending = true
          end
        end
        if _v3c7 then
          _v3c2[_v3c3] = _v3c7
          _v3bd[#_v3bd + 1] = _v3c7
          if _v3c7.name ~= "" then
            _v2f1.names.named = _v2f1.names.named + 1
          end
          if _v3c7.rank ~= "" then
            _v2f1.names.ranked = _v2f1.names.ranked + 1
          end
        end
      end
      _v2f1.rows[_v3bc] = _v3c2
    end
    local function _v3ca(_v3cb, _v3cc)
      local _v3cd = math.max(#_v3cc, _v3cb.total or 0)
      local _v3ce, _v3cf = _v32a('batch')
      if #_v3cc < _v3cd or _v3cb.basicPending or not _v3ce or _v3cf == 'loading' then
        return 'loading'
      end
      local _v3d0 = false
      for _v3d1, _v3d2 in ipairs(_v3cc) do
        if _v3d2.name == "" then
          return 'loading'
        end
        if _v3d2.rank == "" then
          _v3d0 = true
        end
      end
      return _v3d0 and 'partial' or 'ready'
    end
    local function _v3d3(_v3d4)
      local _v3d5, _v3d6 = _v313()
      if not _v3d5 and _v3d6 == 'pending' then
        return 'pending'
      end
      if not _v3d5 then
        _v32a('endRoom')
        _v2f1 = nil
        return 'idle'
      end
      if not _v2f1 or _v2f1.key ~= _v3d5.key then
        _v2f1 = {
          key = _v3d5.key,
          basic = {},
          rows = {},
          camps = {}
        }
      end
      if _v2f1.acted or _v3d5.selfConfirmed or (_v3d5.seconds and _v3d5.seconds <= 0) then
        _v32a('endRoom')
        return 'idle'
      end
      _v3d5.profilesReady = _v32a('begin', _v3d5)
      _v2f1.names = { named = 0, ranked = 0 }
      local _v3d7 = {}
      local _v3d8, _v3d9 = pcall(function ()
        return _v3d5.room:GetSelfCamp()
      end)
      _v3d9 = _v3d8 and _v2fa(_v3d9) or _v2f1.camps.self
      local _v3da, _v3db = pcall(function ()
        return _v3d5.room:GetEnemyCamp(_v3d9)
      end)
      _v3db = _v3da and _v2fa(_v3db) or _v2f1.camps.enemy
      if not _v3d9 or not _v3db or _v3d9 <= 0 or _v3db <= 0 or _v3d9 == _v3db then
        return 'pending'
      end
      _v2f1.camps = { self = _v3d9, enemy = _v3db }
      _v3b9(_v3d5, _v3db, 0, _v3d7)
      _v3b9(_v3d5, _v3d9, 1, _v3d7)
      local _v3dc = _v2f4(_v2f2, 'revision')
      if _v3d4 ~= false and _v3d5.profilesReady then
        _v32a('step')
      end
      if not _v2f1 or _v2f1.acted then
        return 'idle'
      end
      local _v3dd, _v3de = _v313()
      if not _v3dd and _v3de == 'pending' then
        return 'pending'
      end
      if not _v3dd or _v3dd.key ~= _v3d5.key or _v3dd.selfConfirmed or (_v3dd.seconds and _v3dd.seconds <= 0) then
        _v32a('endRoom')
        return 'idle'
      end
      if _v3dc ~= _v2f4(_v2f2, 'revision') then
        _v3d5.profilesReady = _v32a('begin', _v3d5)
        _v2f1.names = { named = 0, ranked = 0 }
        _v3d7 = {}
        _v3b9(_v3d5, _v3db, 0, _v3d7)
        _v3b9(_v3d5, _v3d9, 1, _v3d7)
      end
      local _v3df = _v3ca(_v3d5, _v3d7)
      local _v3e0 = 0
      local _v3e1 = {}
      for _v3e2, _v3e3 in ipairs(_v3d7) do
        if _v3e3.ready then
          _v3e0 = _v3e0 + 1
        end
        _v3e1[#_v3e1 + 1] = table.concat({
          tostring(_v3e3.side),
          _v3e3.name,
          _v3e3.lane and tostring(_v3e3.lane) or "",
          _v3e3.mine and "1" or "0",
          _v3e3.rank,
          _v3e3.games,
          _v3e3.winRate,
          _v3e3.ready and "1" or "0",
          _v3e3.mmr or "",
          _v3e3.recentWr or "",
          _v3e3.streak or "",
          _v3e3.form or "",
        }, "\t")
      end
      local _v3e4 = _v3d5.seconds and _v3d5.seconds > 0
      local _v3e5 = table.concat({
        'room',
        _v3d5.key,
        _v3e4 and tostring(math.ceil(_v3d5.seconds)) or "",
        tostring(_v3e0),
        _v3e4 and "1" or "0",
        tostring(math.max(#_v3d7, _v3d5.total or 0)),
        _v3df,
        tostring(_v2f1.names.named) .. "/" .. tostring(math.max(#_v3d7, _v3d5.total or 0)),
      }, "\t")
      return _v3e5 .. "\n" .. table.concat(_v3e1, "\n")
    end
    local function _v3e6(_v3e7, _v3e8)
      if _v3e7 ~= 'confirm' and _v3e7 ~= 'cancel' and _v3e7 ~= 'close' then
        return 'stale'
      end
      local _v3e9 = _v313()
      if not _v3e9 or not _v2f1 or _v3e9.key ~= _v3e8 or _v2f1.key ~= _v3e8 or _v2f1.acted or _v3e9.selfConfirmed then
        return 'stale'
      end
      _v2f1.acted = true
      _v32a('endRoom')
      if _v3e7 == 'close' then
        return 'idle'
      end
      if not _v3e9.seconds or _v3e9.seconds <= 0 then
        return 'stale'
      end
      if _v3e7 == 'cancel' then
        return 'cancel_requested'
      end
      if _v3e7 == 'confirm' then
        pcall(function ()
          _v3e9.matching:ConfirmGame()
        end)
        if _v3e9.isMaster and _v2f4(_v3e9.me, 'HaveConfirm') ~= true then
          pcall(function ()
            N.CMatchingSystem.SendMatchingConfirm()
          end)
        end
        return 'confirmed'
      end
      return 'stale'
    end
    local _v3ea, _v3eb = pcall(_v1a9, _v2f4, _v2fa, _v2fc)
    _v2f2 = _v3ea and _v3eb or nil
    _v2f3 = {
      canCheck = function (_v3ec)
        if not _v2f1 or _v2f1.acted or _v2f1.key ~= _v3ec then
          return false
        end
        local _v3ed, _v3ee = _v313()
        if not _v3ed and _v3ee == 'pending' then
          return nil
        end
        return _v3ed ~= nil and _v3ed.key == _v3ec and not _v3ed.selfConfirmed and (not _v3ed.seconds or _v3ed.seconds > 0)
      end
    }
    _v32a('attach')
    rawset(_G, '__lwsMatchTrial', {
      poll = _v3d3,
      nativeNames = _v34b,
      act = _v3e6,
      stop = function ()
        _v32a('stop')
        _v2f1 = nil
        _v34a = nil
      end,
    })
    return "ok"
  end
  local _v3ef, _v3f0 = pcall(_v1a8)
  if not _v3ef then
    return nil, tostring(_v3f0)
  end
  local _v3f1 = rawget(_G, '__lwsMatchTrial')
  if type(_v3f1) ~= 'table' or type(_v3f1.poll) ~= 'function' or type(_v3f1.act) ~= 'function' then
    return nil, 'Thiếu bộ đọc trận LWS2K6'
  end
  _v1a6 = _v3f1
  return _v3f1
end
