local function _DW(_DX)
  local _DY = (rawget(_G, '__LWS_NATIVE_V534') == true)
  local _DZ = _DY and 'LWS2K6.Qe.Enabled' or 'vitduck.QuickEquip.Enabled.R33'
  local _D_ = _DY and 'LWS2K6.Qe.CD.' or 'vitvang.Equip.R18.CD.'
  local _E0 = _DY and 'LWS2K6.Qe.Proc.' or 'vitduck.QuickEquip.Proc.'
  local _E1 = _DY and 'LWS2K6.Qe.Used.' or 'vitvang.Equip.R25.Used.'
  local _E2 = {
    enabledKey = _DZ,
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
    itemRetryAt = {},
    itemTries = {},
    sells = 0,
    buys = 0,
    casts = 0,
    index = 1,
    loops = 0,
    passiveStaleSince = nil,
  }
  local _E3 = { orb = 25, rock = 35 }
  local _E4 = { 911271, 9112710, 9112713, 9112714 }
  local _E5 = {
    { key = 'armor', name = 'Giáp hộ mệnh', id = 1337, passive = 91337 },
    { key = 'orb', name = 'Quả cầu băng sương', id = 1242, hold = 2 },
    {
      key = 'sickle',
      name = 'Liềm đoạt mệnh',
      id = 11271,
      alias = 1127,
      passive = 911271
    },
    {
      key = 'diminisher',
      name = 'Thương khung kiếm',
      id = 1149,
      hold = 3
    },
    { key = 'rock', name = 'Thuẫn nham thạch', id = 1340, hold = 3 },
    { key = 'hercules', name = 'Hercules thịnh nộ', id = 1327, hold = 3 },
    { key = 'bow', name = 'Cung tà ma', id = 1145, hold = 3 },
    { key = 'eclipse', name = 'Xạ Nhật cung', id = 1148, hold = 3 },
    {
      key = 'carano',
      name = 'Thệ ước Carano',
      id = 1249,
      passive = 91249,
      hold = 3
    },
    { key = 'stealth', name = 'Vô ảnh tiễn', id = 1161, hold = 3 },
    {
      key = 'pain',
      name = 'Giáp thống khổ',
      id = 1328,
      passive = 91328,
      hold = 3
    },
  }
  _E2.catalog = _E5
  local _E6 = {}
  for _E7, _E8 in ipairs(_E5) do
    _E6[_E8.key] = _E8
  end
  local function _E9(_Ea)
    _Ea = tonumber(_Ea)
    return _Ea and _Ea == _Ea and _Ea ~= math.huge and _Ea ~= -math.huge and _Ea or nil
  end
  local function _Eb(_Ec)
    for _Ed in pairs(_Ec) do
      _Ec[_Ed] = nil
    end
    return _Ec
  end
  local function _Ee()
    return type(_DX) == 'function' and _DX() == true
  end
  function _E2.enabled()
    return _by()
  end
  function _E2.selected(_Ef)
    return _bw(_Ef)
  end
  function _E2.allOrder()
    return _bk()
  end
  function _E2.order()
    return _bl()
  end
  function _E2.autoEnabled(_Eg)
    return _E3[_Eg] ~= nil and _cu(_Eg)
  end
  function _E2.autoThreshold(_Eh)
    return _cG(_Eh)
  end
  function _E2.dropSnapshot()
    _E2.current = nil
    _E2.snapshotPool = nil
    _E2.sickleCandidates = nil
  end
  function _E2.enable(_Ei)
    local _Ej = _Ei and 1 or 0
    _b.PlayerPrefs.SetInt('vitduck.QuickEquip.Enabled.R33', _Ej)
    if _DY then
      _b.PlayerPrefs.SetInt('LWS2K6.Qe.Enabled', _Ej)
    end
    _b.PlayerPrefs.Save()
    _E2.nextPoll = 0
    if not _Ei then
      _E2.dropSnapshot()
      _E2.pending = nil
      _E2.recovery = nil
      _E2.autoPending = nil
      _E2.autoHoldUntil = 0
      _E2.status = 'Đang tắt'
    else
      _E2.status = 'Sẵn sàng'
    end
  end
  local function _Ek(_El)
    local _Em = CS.Assets.Scripts.GameSystem.CBattleEquipSystem.GetEquipInfo(_El)
    local _En = _Em and _Em.m_resEquipInBattle
    if not _En or tonumber(_En.bInvalid or 0) ~= 0 then
      return nil
    end
    local _Et, _Eu = pcall(function ()
      local _Eo = _En.astPassiveSkill
      if not _Eo then
        return nil
      end
      local _Ep = tonumber(_Eo.Length) or 4
      for _Eq = 0, math.min(8, _Ep) - 1 do
        local _Er = _Eo[_Eq]
        local _Es = _Er and tonumber(_Er.dwID)
        if _Es == 911271 or _Es == 91127 then
          return true
        end
      end
      return false
    end)
    return {
      id = tonumber(_En.wID),
      buy = tonumber(_En.dwBuyPrice),
      sale = tonumber(_En.dwSalePrice),
      active = tonumber(_En.dwActiveSkillID or 0),
      top = tonumber(_En.bIsTopGear or 0) == 1,
      sickle = _Et and _Eu or nil,
      passiveChecked = _Et and _Eu ~= nil,
    }
  end
  local function _Ev(_Ew, _Ex)
    local _Ey = _E2.itemCache[_Ew]
    if _Ey ~= nil then
      return _Ey
    end
    if (_E2.itemTries[_Ew] or 0) >= 10 then
      return nil
    end
    if (_E2.itemRetryAt[_Ew] or 0) > _Ex then
      return nil
    end
    local _Ez, _EA = pcall(_Ek, _Ew)
    if _Ez and type(_EA) == 'table' then
      _E2.itemCache[_Ew] = _EA
      return _EA
    end
    _E2.itemTries[_Ew] = (_E2.itemTries[_Ew] or 0) + 1
    _E2.itemRetryAt[_Ew] = _Ex + 0.5
    return nil
  end
  local function _EB(_EC, _ED, _EE)
    local _EF = _E2.sickleCandidates or {}
    _E2.sickleCandidates = _EF
    for _EG = #_EF, 1, -1 do
      _EF[_EG] = nil
    end
    for _EH, _EI in ipairs({ 1138, 11271, 1127 }) do
      local _EJ = _Ev(_EI, _EE)
      if _EJ and (_EI == 1138 and _EJ.sickle == true or _EI == 11271 and (_EJ.sickle == true or not _EJ.passiveChecked) or (_EI == 1127 and _EJ.sickle == true)) then
        _EF[#_EF + 1] = _EJ
      end
    end
    local _EK
    for _EL, _EM in ipairs(_EF) do
      for _EN, _EO in ipairs(_ED) do
        if _EO.id == _EM.id then
          if _EK and _EK.id ~= _EM.id then
            return nil, 'Có nhiều loại Liềm trong túi'
          end
          _EK = _EM
        end
      end
    end
    if _EK then
      return _EK
    end
    for _EP, _EQ in ipairs(_EF) do
      if _EC:IsEquipAllowBought(_EQ.id) == true then
        return _EQ
      end
    end
    return nil, 'Game chưa cho mua Liềm ở chế độ này'
  end
  local function _ER(_ES, _ET)
    local _EU, _EV = nil, 0
    for _EW, _EX in ipairs(_ES.inventory) do
      if _EX.id == _ET then
        _EU = _EX.slot
        _EV = _EV + math.max(1, _EX.amount or 1)
      end
    end
    return _EU, _EV
  end
  local _EY = { 'armor', 'sickle', 'carano', 'pain' }
  local _EZ, _E_ = {}, {}
  for _F0, _F1 in ipairs(_EY) do
    local _F2 = _E0 .. _F1 .. '.'
    _EZ[_F1] = {
      seq = _F2 .. 'Seq',
      actor = _F2 .. 'Actor',
      at = _F2 .. 'Time',
      cd = _F2 .. 'CD'
    }
    _E_[_F1] = {}
  end
  local _F3 = {}
  local function _F4(_F5, _F6)
    return _F5:GetEquipActiveSkillCD(_F6)
  end
  local function _F7(_F8, _F9)
    return _F8:GetEnabledActiveSkillEquipIndexInGrid(_F9)
  end
  local function _Fa(_Fb, _Fc)
    return _Fb:FindBuffBySkillCombineId(_Fc)
  end
  local function _Fd()
    local _Fe = CS.Kyrios.KyriosFramework.KdaMgr
    local _Ff = _Fe and _Fe.statistics
    local _Fg = _Ff and _Ff.LogicFrameTick
    local _Fh = _E9(_Fg)
    if not _Fh and _Fg then
      _Fh = _E9(CS.System.Convert.ToDouble(_Fg))
    end
    return _Fh and _Fh >= 0 and _Fh / 1000 or nil
  end
  local function _Fi(_Fj)
    return _Fj:ToInt()
  end
  local function _Fk(_Fl)
    return _Fl:ToString()
  end
  local function _Fm(_Fn, _Fo, _Fp)
    return _Fn:GetEquipBuyPrice(_Fo, _Fp)
  end
  local function _Fq(_Fr, _Fs, _Ft)
    return _Fr:IsEquipCanBought(_Fs, _Ft) == true
  end
  local function _Fu()
    local _Fv = CS.Assets.Scripts.GameLogic.BattleLogic and CS.Assets.Scripts.GameLogic.BattleLogic.instance
    if not _Fv or _Fv.isRuning ~= true then
      return nil, 'outside'
    end
    local _Fw = CS.Kyrios.KyriosFramework.hostLogic
    local _Fx = _Fw and _Fw.hostPlayer
    local _Fy = _Fx and _Fx.CaptainLinker
    if not _Fy or not _Fy.HasValue then
      return nil, 'waiting'
    end
    local _Fz = _Fy.handle
    local _FA = CS.Assets.Scripts.GameSystem.CBattleSystem.instance
    local _FB = _FA and _FA.TheBattleEquipSystem
    local _FC = _FB and _FB.HostEquipComp
    if not _Fz or not _FC then
      return nil, 'waiting'
    end
    local _FD = _FB.m_hostCtrlHero
    if not _FD or not _FD.HasValue or _FD.handle.ObjID ~= _Fz.ObjID then
      return nil, 'waiting'
    end
    local _FE = _Fz.ValueComponent
    if not _FE then
      return nil, 'waiting'
    end
    local _FF = _E2.snapshotPool
    if not _FF then
      _FF = {
        snapshot = {},
        inventory = {},
        inventoryRows = {},
        items = {},
        cds = {},
        activeSlots = {},
        activeReady = {},
        controls = {},
        controlRows = {},
        effect = {}
      }
      _E2.snapshotPool = _FF
    end
    local _FG = _E9(_b.Time.unscaledTime) or 0
    local _FH = _Eb(_FF.inventory)
    for _FI = 0, 5 do
      local _FJ = _FC:GetEquipInfo(_FI)
      local _FK = _FJ and tonumber(_FJ.m_equipID or 0) or 0
      if _FK > 0 then
        local _FL = #_FH + 1
        local _FM = _FF.inventoryRows[_FL]
        if not _FM then
          _FM = {}
          _FF.inventoryRows[_FL] = _FM
        end
        _FM.slot = _FI
        _FM.id = _FK
        _FM.amount = tonumber(_FJ.m_amount or 1)
        _FH[_FL] = _FM
        _Ev(_FK, _FG)
      end
    end
    local _FN = _Eb(_FF.items)
    local _FO = _Eb(_FF.cds)
    local _FP
    local _FQ = false
    local _FR = false
    local _FS = false
    local _FT, _FU = false, false
    for _FV, _FW in ipairs(_E5) do
      if _bw(_FW.key) then
        local _FX
        if _FW.key == 'sickle' then
          _FX, _FP = _EB(_FB, _FH, _FG)
        else
          _FX = _Ev(_FW.id, _FG)
        end
        _FN[_FW.key] = _FX
        if _FX then
          for _FY = 1, #_FH do
            if _FH[_FY].id == _FX.id then
              _FQ = true
              if _FW.passive then
                _FR = true
              else
                _FS = true
              end
              if _FW.key == 'orb' and _cu('orb') then
                _FT = true
              end
              if _FW.key == 'rock' and _cu('rock') then
                _FU = true
              end
              break
            end
          end
        end
      end
    end
    local _FZ = tostring(_Fz.ObjID)
    local _F_ = _FF.snapshot
    if not _FQ and not _E2.pending and not _E2.recovery then
      _F_.id = _FZ
      _F_.session = (_DY and 'v534:' or 'v532:') .. _FZ
      _F_.hp = 1
      _F_.maxHp = 1
      _F_.gold = 0
      _F_.dead = false
      _F_.inventory = _FH
      _F_.items = _FN
      _F_.cds = _FO
      _F_.full = false
      _F_.shop = _FB
      _F_.actor = _Fz
      _F_.permitted = false
      _F_.hasSelectedOwned = false
      _F_.ownedPassive = false
      _F_.ownedActive = false
      _F_.activeSlots = _Eb(_FF.activeSlots)
      _F_.activeReady = _Eb(_FF.activeReady)
      _F_.controls = _Eb(_FF.controls)
      _F_.sickleEffect = nil
      _F_.battleTime = nil
      return _F_
    end
    local _G0, _G1, _G2 = _E9(_FE.actorHp), _E9(_FE.actorHpTotal), _E9(_FE.GoldCoinInBattle)
    if not _G0 or not _G1 or _G1 <= 0 or not _G2 then
      return nil, 'waiting'
    end
    local _G3 = _b.PlayerPrefs
    local _G4 = false
    if _FR or _FN.armor or _FN.sickle or _FN.carano or _FN.pain then
      local _G5 = _E9(_G3.GetFloat(_D_ .. 'At', -1))
      _G4 = (_FG and _G5 and _G5 <= _FG + 0.25 and _FG - _G5 <= 1.5 and _G3.GetString(_D_ .. 'Actor', '') == _FZ) == true
      if _G4 then
        _E2.passiveStaleSince = nil
      elseif not _E2.passiveStaleSince and _FG then
        _E2.passiveStaleSince = _FG
      end
    end
    for _G6, _G7 in ipairs(_E5) do
      local _G8 = _FN[_G7.key]
      if _G8 then
        local _G9, _Ga
        if _G7.passive then
          if _G4 then
            local _Gb = _G7.key
            if _Gb == 'sickle' and _G8.id == 1127 then
              _Gb = 'sickleLegacy'
            end
            _G9, _Ga = pcall(_G3.GetInt, _D_ .. _Gb, -1)
          end
        else
          _G9, _Ga = pcall(_F4, _FC, _G8.id)
        end
        if _G9 then
          local _Gc = _E9(_Ga)
          if _Gc and _Gc >= 0 then
            _FO[_G7.key] = _Gc
          end
        end
      end
    end
    local _Gd, _Ge = pcall(_Fd)
    if not _Gd then
      _Ge = nil
    end
    local _Gf = _Eb(_FF.activeSlots)
    local _Gg = _Eb(_FF.activeReady)
    local _Gh = _Eb(_FF.controls)
    local _Gi = false
    if _G0 > 0 and (_FT or _FU) then
      local _Gj = (_G0 * 100) / _G1
      if (_FT and _Gj < (_cG('orb') + 12)) or (_FU and _Gj < (_cG('rock') + 12)) then
        _Gi = true
      end
    end
    if _Gi then
      local _Gk = _Fz.SkillControl and _Fz.SkillControl.SkillSlotArray
      if _Gk then
        local _Gl = _FT and _FN.orb or nil
        local _Gm = _FU and _FN.rock or nil
        for _Gn = 0, math.min(31, tonumber(_Gk.Length) - 1) do
          local _Go = _Gk[_Gn]
          if _Go then
            local _Gp = tonumber(_Go.CurSkillID)
            if _Gp and _Gp > 0 then
              local _Gq, _Gr = nil, nil
              if _Gl and _Gp == _Gl.active then
                _Gq, _Gr = 'orb', _Gl
              elseif _Gm and _Gp == _Gm.active then
                _Gq, _Gr = 'rock', _Gm
              end
              if _Gq then
                local _Gs = nil
                for _Gt = 1, #_FH do
                  if _FH[_Gt].id == _Gr.id then
                    _Gs = _FH[_Gt].slot
                    break
                  end
                end
                if _Gs ~= nil then
                  local _Gu, _Gv = pcall(_F7, _FC, _Go.SlotType)
                  if not _Gu or tonumber(_Gv) == _Gs then
                    _Gf[_Gq] = _Go
                    _Gg[_Gq] = _Go.IsCDReady == true and not _Fz.SkillControl:IsDisableSkillSlot(_Go.SlotType)
                  end
                end
              end
            end
          end
        end
      end
    end
    local _Gw
    local _Gx = _Eb(_FF.effect)
    local _Gy = _FN.sickle
    local _Gz = false
    if _Gy then
      for _GA = 1, #_FH do
        if _FH[_GA].id == _Gy.id then
          _Gz = true
          break
        end
      end
    end
    if _Gz then
      local _GB = _Fz.BuffControl
      if not _GB then
        _Gx.known = false
        _Gx.active = false
      else
        _Gx.known = true
        _Gx.active = false
        for _GC, _GD in ipairs(_E4) do
          local _GE, _GF = pcall(_Fa, _GB, _GD)
          if not _GE then
            _Gx.known = false
            _Gx.active = false
            break
          elseif _GF then
            local _GG = _GF.cfgData
            local _GH = _GG and _E9(_GG.iDuration)
            local _GI = _E9(_GF.UniqueId)
            if not _GG or tonumber(_GG.iCfgID) ~= _GD or not _GH or _GH <= 0 or _GH > 3000 or not _GI or _GI <= 0 then
              _Gx.known = false
              _Gx.active = false
              break
            end
            if not _Gx.active or _GH > (_Gx.durationMs or 0) then
              _Gx.known = true
              _Gx.active = true
              _Gx.id = _GD
              _Gx.unique = _GI
              _Gx.durationMs = _GH
            end
          end
        end
      end
      _Gw = _Gx
    end
    _F_.id = _FZ
    _F_.session = (_DY and 'v534:' or 'v532:') .. _FZ
    _F_.hp = _G0
    _F_.maxHp = _G1
    _F_.gold = _G2
    _F_.dead = _G0 <= 0 or (_Fz.ActorControl and _Fz.ActorControl.IsDeadState == true)
    _F_.inventory = _FH
    _F_.items = _FN
    _F_.cds = _FO
    _F_.full = (#_FH >= 1)
    _F_.shop = _FB
    _F_.actor = _Fz
    _F_.passiveFresh = (_G4 == true)
    _F_.hasSelectedOwned = _FQ
    _F_.ownedPassive = _FR
    _F_.ownedActive = _FS
    _F_.permitted = _FB.m_hostCtrlHeroPermitedToBuyEquip == true and _FC.IsPermitedToBuyEquip == true
    _F_.sickleNotice = _FP
    _F_.sickleEffect = _Gw
    _F_.battleTime = _Ge
    _F_.activeSlots = _Gf
    _F_.activeReady = _Gg
    _F_.controls = _Gh
    _F_.orbCd = _FO.orb
    _F_.orbSlot = _Gf.orb
    _F_.orbReady = _Gg.orb == true
    return _F_
  end
  _E2.api = {
    clock = function ()
      return _b.Time.unscaledTime
    end,
    snapshot = _Fu,
    markers = function (_GJ)
      local _GK = _b.PlayerPrefs
      for _GL, _GM in ipairs(_EY) do
        local _GN, _GO = _EZ[_GM], _E_[_GM]
        if not _GJ or _bw(_GM) then
          local _GP = _GK.GetInt(_GN.seq, 0)
          if _GP ~= _E2.lastSeq[_GM] then
            _GO.seq = _GP
            _GO.actor = _GK.GetString(_GN.actor, '')
            _GO.at = _GK.GetFloat(_GN.at, -1)
            _GO.cd = _GK.GetInt(_GN.cd, 0)
          else
            _GO.seq = _GP
          end
        end
      end
      return _E_
    end,
    useEvent = function ()
      local _GQ = _b.PlayerPrefs
      local _GR = _GQ.GetInt(_E1 .. 'Seq', 0)
      _F3.seq = _GR
      if _GR ~= _E2.lastUseSeq and _GR > 0 then
        _F3.actor = _GQ.GetString(_E1 .. 'Actor', '')
        _F3.id = _GQ.GetInt(_E1 .. 'Equip', 0)
        _F3.slot = _GQ.GetInt(_E1 .. 'Slot', -1)
        _F3.skill = _GQ.GetInt(_E1 .. 'Skill', 0)
        _F3.at = _GQ.GetFloat(_E1 .. 'At', -1)
      end
      return _F3
    end,
    allowed = function (_GS, _GT)
      return _GS.shop:IsEquipAllowBought(_GT.id) == true
    end,
    quote = function (_GU, _GV)
      if not _E2._buyPrice then
        _E2._buyPrice = CS.CEquipBuyPrice()
      end
      if not _E2._partsBuf then
        _E2._partsBuf = {}
      end
      local _GW, _GX = pcall(_Fm, _GU.shop, _GV.id, _E2._buyPrice)
      if _GW then
        local _GY = _GX or _E2._buyPrice
        local _GZ = _GY.m_buyPrice
        local _G_ = _E9(_GZ)
        if not _G_ then
          local _H0, _H1 = pcall(_Fi, _GZ)
          _G_ = _H0 and _E9(_H1) or nil
        end
        if not _G_ then
          local _H2, _H3 = pcall(_Fk, _GZ)
          _G_ = _H2 and _E9(_H3) or nil
        end
        if _G_ ~= nil then
          local _H4 = _E9(_GY.m_swappedPreEquipInfoCount) or 0
          local _H5 = _E2._partsBuf
          for _H6 = #_H5, 1, -1 do
            _H5[_H6] = nil
          end
          if _H4 > 0 then
            for _H7 = 0, math.min(6, _H4) - 1 do
              local _H8 = _GY.m_swappedPreEquipInfos and _GY.m_swappedPreEquipInfos[_H7]
              if _H8 then
                _H5[#_H5 + 1] = tonumber(_H8.m_equipID)
              end
            end
          end
          return _G_, _H4, _H5
        end
      end
      local _H9 = _E9(_GV and _GV.buy)
      if _H9 and _H9 >= 0 then
        return _H9, 0, _E2._partsBuf
      end
      return nil
    end,
    canBuy = function (_Ha, _Hb)
      if not _E2._buyPrice then
        _E2._buyPrice = CS.CEquipBuyPrice()
      end
      local _Hc, _Hd = pcall(_Fq, _Ha.shop, _Hb.id, _E2._buyPrice)
      if _Hc then
        return _Hd
      end
      return true
    end,
    sell = function (_He, _Hf)
      if not _by() then
        _E2.pending = nil
        _E2.recovery = nil
        return false
      end
      local _Hg = _bY(_He, _Hf)
      if not _Hg or not _bw(_Hg) then
        _E2.pending = nil
        _E2.recovery = nil
        _E2.status = 'Chặn bán món chưa chọn'
        return false
      end
      local _Hh = _E2.pending
      if type(_Hh) == 'table' then
        if not _bw(_Hh.fromKind) or not _bw(_Hh.toKind) then
          _E2.pending = nil
          _E2.recovery = nil
          _E2.status = 'Chặn đổi món chưa chọn'
          return false
        end
        local _Hi = _bS(_He, _Hh.toId)
        if not _Hi or not _bw(_Hi) then
          _E2.pending = nil
          _E2.recovery = nil
          _E2.status = 'Chặn mua món chưa chọn'
          return false
        end
      end
      _He.shop:SendSellEquipFrameCommand(_Hf)
      return true
    end,
    buy = function (_Hj, _Hk)
      if not _by() then
        _E2.pending = nil
        _E2.recovery = nil
        return false
      end
      local _Hl = _bS(_Hj, _Hk)
      if not _Hl or not _bw(_Hl) then
        _E2.pending = nil
        _E2.recovery = nil
        _E2.status = 'Chặn mua món chưa chọn'
        return false
      end
      _Hj.shop:SendBuyEquipFrameCommand(_Hk, false)
      return true
    end,
    cast = function (_Hm, _Hn)
      if not _by() or not _E3[_Hn] or not _bw(_Hn) or not _cu(_Hn) then
        return false
      end
      local _Ho = _Hm.activeSlots and _Hm.activeSlots[_Hn]
      return _Ho and _Ho:RequestUseSkill() == true or false
    end,
    choose = function (_Hp, _Hq, _Hr, _Hs)
      if not _by() or not _E3[_Hq] or not _bw(_Hq) or _Hs < 0 or _Hs > 5 then
        return false
      end
      _Hp.shop:SendPlayerChoseEquipSkillCommand(_Hr, _Hs)
      return true
    end,
  }
  function _E2.release()
    _E2.dropSnapshot()
    _E2.current = nil
    _E2.pending = nil
    _E2.recovery = nil
    _E2.session = nil
    _E2.itemCache = {}
    _E2.itemRetryAt = {}
    _E2.itemTries = {}
    _E2.used = {}
    _E2.cycleUsed = {}
    _E2.processedAt = {}
    _E2.cooldowns = {}
    _E2.procCount = {}
    _E2.lastSeq = {}
    _E2.blocked = {}
    _E2.lastCD = {}
    _E2.cdOwned = {}
    _E2.observed = {}
    _E2.currentKind = nil
    _E2.index = 1
    _E2.loops = 0
    _E2.nextKind = nil
    _E2.nextFrom = nil
    _E2.autoPending = nil
    _E2.autoHoldUntil = 0
    _E2.nextAuto = 0
    _E2.cooldownMode = nil
    _E2.cooldownNow = nil
    _E2.lastBattleTime = nil
    _E2.lastUseSeq = nil
    _E2.armorReadyAt = nil
    _E2.nextPoll = 0
    _E2.sickleWatch = nil
    _E2.passiveStaleSince = nil
  end
  local function _Ht(_Hu, _Hv, _Hw)
    local _Hx = _E9(_Hu.cds and _Hu.cds[_Hv])
    if _Hx and _Hx < 0 then
      _Hx = nil
    end
    local _Hy = _E2.cooldowns[_Hv]
    local _Hz = _E2.cooldownMode == 'battle' and _E2.cooldownNow or _Hw
    local _HA = _Hy and math.max(0, _Hy - _Hz) or nil
    local _HB = _Hu.items[_Hv]
    local _HC = _HB and _ER(_Hu, _HB.id) ~= nil
    if not _HC then
      if _HA ~= nil and _HA > 0 then
        return _HA
      end
      if _Hx ~= nil and _Hx > 0 then
        return _Hx / 1000
      end
      return 0
    end
    if _HA and _HA > 0 then
      return math.max(_HA, (_Hx or 0) / 1000)
    end
    return _Hx and _Hx / 1000 or nil
  end
  local function _HD(_HE, _HF)
    local _HG = _E9(_HE.battleTime)
    if _HG and _HG < 0 then
      _HG = nil
    end
    local _HH = _HG and _E2.lastBattleTime and _HG > _E2.lastBattleTime
    if _HG and (_E2.cooldownMode == 'battle' or _HH) then
      if _E2.cooldownMode == 'wall' or (_E2.cooldownMode == 'battle' and _HG < (_E2.cooldownNow or _HG)) then
        local _HI = _E2.cooldownMode == 'wall' and _HF or (_E2.cooldownNow or _HF)
        local _HJ = _HG - _HI
        for _HK, _HL in pairs(_E2.cooldowns) do
          _E2.cooldowns[_HK] = _HL + _HJ
        end
      end
      _E2.cooldownMode = 'battle'
      _E2.cooldownNow = _HG
    elseif _E2.cooldownMode ~= 'battle' then
      _E2.cooldownMode = 'wall'
      _E2.cooldownNow = _HF
    end
    if _HG then
      _E2.lastBattleTime = _HG
    end
  end
  local function _HM(_HN, _HO)
    local _HP = _HN.items.sickle
    local _HQ, _HR
    if _HP then
      _HQ, _HR = _ER(_HN, _HP.id)
    end
    if not _bw('sickle') or _HQ == nil or _HR ~= 1 then
      _E2.sickleWatch = nil
      return
    end
    local _HS = _E2.sickleWatch
    if not _HS or _HS.id ~= _HP.id or _HS.slot ~= _HQ then
      _HS = {
        id = _HP.id,
        slot = _HQ,
        known = false,
        present = nil,
        clearSince = nil
      }
      _E2.sickleWatch = _HS
    end
    local _HT = _HN.sickleEffect
    if not _HT or _HT.known ~= true then
      _HS.known = false
      _HS.present = nil
      _HS.clearSince = nil
      return
    end
    local _HU = _HT.active == true
    if _HU then
      _HS.clearSince = nil
      local _HV = _E9(_HT.durationMs)
      local _HW = _E9(_HT.unique)
      if not _HW or _HW <= 0 or not _HV or _HV <= 0 or _HV > 3000 then
        _HS.known = false
        _HS.present = nil
        return
      end
      local _HX = tostring(_HT.id) .. ':' .. tostring(_HW)
      local _HY = _E2.used.sickle
      if _HS.known and _HS.present == false and _HS.lastProof ~= _HX and not _HY then
        local _HZ = _E9(_HN.cds and _HN.cds.sickle) or 0
        if _HZ <= 0 then
          _HZ = (_HP.id == 1127) and 90000 or 120000
        end
        _E2.used.sickle = {
          at = _HO,
          ready = _HO + _HZ / 1000,
          counted = true,
          acceptedProc = true,
          sickleEffect = true,
          itemId = _HP.id,
          slot = _HQ,
          buffId = _HT.id,
          holdUntil = _HO + _HV / 1000
        }
        _E2.cycleUsed.sickle = _HO
        _E2.cooldowns.sickle = (_E2.cooldownNow or _HO) + _HZ / 1000
        _E2.procCount.sickle = (_E2.procCount.sickle or 0) + 1
      elseif _HY and _HY.sickleEffect and _HS.lastProof ~= _HX then
        _HY.holdUntil = math.max(_HY.holdUntil or 0, _HO + _HV / 1000)
      end
      _HS.lastProof = _HX
    else
      if not _HS.clearSince then
        _HS.clearSince = _HO
      end
      local _H_ = _E9(_HN.cds and _HN.cds.sickle)
      if _H_ and _H_ >= 1000 and not _E2.used.sickle and (_HO - _HS.clearSince) >= 0.35 then
        _E2.used.sickle = {
          at = _HO,
          ready = _HO + _H_ / 1000,
          counted = true,
          acceptedProc = true,
          sickleEffect = true,
          itemId = _HP.id,
          slot = _HQ,
          holdUntil = 0
        }
        _E2.cycleUsed.sickle = _HO
        _E2.cooldowns.sickle = (_E2.cooldownNow or _HO) + _H_ / 1000
      end
    end
    _HS.known = true
    _HS.present = _HU
  end
  local function _I0(_I1, _I2)
    local _I3 = _I1.items.sickle
    local _I4, _I5
    if _I3 then
      _I4, _I5 = _ER(_I1, _I3.id)
    end
    if not _bw('sickle') or _I4 == nil or _I5 ~= 1 then
      return false
    end
    local _I6 = _E2.used.sickle
    local _I7 = _E2.sickleWatch
    if not _I6 or not _I6.sickleEffect or _I6.itemId ~= _I3.id or _I6.slot ~= _I4 then
      return true
    end
    return not _I7 or not _I7.known or _I7.present or _I2 < (_I6.holdUntil or 0)
  end
  local function _I8(_I9, _Ia, _Ib, _Ic)
    if not _E2.enabled() or not _bw(_Ia) then
      return false, 'Đã tắt hoặc bỏ món khỏi chuỗi'
    end
    if not _I9.permitted then
      return false, 'Chờ shop cho phép'
    end
    local _Id = _Ee()
    if _Ia ~= 'armor' and (_I9.dead or _I9.hp <= 0) then
      return false, 'Chờ tướng sống'
    end
    local _Ie = _I9.items[_Ia]
    local _If, _Ig
    if _Ie then
      _If, _Ig = _ER(_I9, _Ie.id)
    end
    if not _Ie or _If == nil or _Ig ~= 1 or _If ~= _Ic then
      return false, 'Trang bị ở ô cũ đã thay đổi'
    end
    local _Ih = _E2.used[_Ia]
    local _Ii = _E9(_E2.cycleUsed[_Ia])
    if not _Ih or not _Ii or _Ii > _Ib or _Ih.at ~= _Ii or _Ih.itemId ~= _Ie.id or _Ih.slot ~= _If or not (_Ih.acceptedProc or _Ih.confirmedUse) then
      return false, 'Sẵn sàng (chờ dùng ' .. _E6[_Ia].name .. ')'
    end
    if _Ia == 'armor' then
      if not _Ih.seenDown then
        return false, 'Chờ Giáp kích hoạt hồi sinh'
      end
      if not _Id and (_I9.dead or _I9.hp <= 0) then
        return false, 'Chờ Giáp hồi sinh xong'
      end
    elseif _Ia == 'sickle' then
      if _I0(_I9, _Ib) then
        return false, 'Chờ hết miễn tử Liềm'
      end
    else
      local _Ij = _Id and 0.05 or (_E6[_Ia].hold or 0)
      if _Ib - _Ii < _Ij then
        return false, 'Chờ hết hiệu ứng ' .. _E6[_Ia].name
      end
    end
    return true
  end
  local function _Ik(_Il, _Im, _In)
    local _Io, _Ip, _Iq = _E2.api.quote(_Il, _Im)
    _Io = _E9(_Io)
    _Ip = _E9(_Ip) or 0
    if not _Io or _Io < 0 or _Ip < 0 or _Ip ~= math.floor(_Ip) then
      return nil
    end
    if _Ip > 0 then
      if _In and _Iq and #_Iq == _Ip then
        local _Ir = true
        for _Is, _It in ipairs(_Iq) do
          if _It ~= _In.id then
            _Ir = false
            break
          end
        end
        if _Ir then
          local _Iu = _E9(_Im.buy)
          if _Iu and _Iu >= 0 then
            _Io = math.max(_Io, _Iu)
          end
        end
      end
    end
    return _Io
  end
  local function _Iv(_Iw, _Ix, _Iy)
    local _Iz = _Iw.items[_Ix]
    local _IA = _Ht(_Iw, _Ix, _Iy)
    if not _bw(_Ix) or not _Iz or _IA == nil or _IA > 0 or (_E2.blocked[_Ix] or 0) > _Iy then
      return false
    end
    if _Ix == 'armor' and (_E2.procCount.armor or 0) >= 2 then
      return false
    end
    local _IB, _IC = _ER(_Iw, _Iz.id)
    return _IB == nil and _IC == 0 and _E2.api.allowed(_Iw, _Iz)
  end
  local function _ID(_IE, _IF, _IG)
    _E2.pending = nil
    _E2.nextPoll = _IF + 0.08
    if _IG then
      _E2.processedAt[_IE.fromKind] = _E2.cycleUsed[_IE.fromKind]
      _E2.cycleUsed[_IE.fromKind] = nil
      _E2.currentKind = _IE.toKind
      _E2.nextKind = nil
      _E2.nextFrom = nil
      local _IH = _E2.used[_IE.toKind]
      if not _IH or _IH.at < _IE.started then
        _E2.used[_IE.toKind] = nil
        _E2.cycleUsed[_IE.toKind] = nil
      end
      _E2.recovery = nil
      _E2.status = 'Đã đổi sang ' .. _E6[_IE.toKind].name
    else
      if _IE.oldGone then
        _E2.recovery = {
          fromKind = _IE.fromKind,
          toKind = _IE.toKind,
          fromId = _IE.fromId,
          toId = _IE.toId,
          slot = _IE.slot
        }
      end
      _E2.blocked[_IE.toKind] = _IF + 2.5
      _E2.status = 'Chưa xác nhận đổi đồ; tạm chờ'
    end
  end
  local function _II(_IJ, _IK, _IL)
    local _IM, _IN = _I8(_IJ, _IK.fromKind, _IL, _IK.slot)
    if not _IM then
      _E2.pending = nil
      _E2.status = _IN
      return
    end
    _IK.last = _IL
    _IK.sells = _IK.sells + 1
    _E2.sells = _E2.sells + 1
    local _IO, _IP = pcall(_E2.api.sell, _IJ, _IK.slot)
    if not _IO then
      _E2.status = 'Lỗi bán đồ'
    elseif _IP then
      _E2.status = 'Đang bán ' .. _E6[_IK.fromKind].name
    end
  end
  local function _IQ(_IR, _IS, _IT)
    _IS.last = _IT
    _IS.buys = _IS.buys + 1
    _IS.phase = 'buy_wait'
    _E2.buys = _E2.buys + 1
    local _IU, _IV = pcall(_E2.api.buy, _IR, _IS.toId)
    if not _IU then
      _E2.status = 'Lỗi mua đồ'
    elseif _IV then
      _E2.status = 'Đang mua ' .. _E6[_IS.toKind].name
    end
  end
  local function _IW(_IX, _IY)
    local _IZ = _E2.pending
    local _I_, _J0 = _ER(_IX, _IZ.toId)
    local _J1, _J2 = _ER(_IX, _IZ.fromId)
    if _J1 == nil then
      _IZ.oldGone = true
    end
    if _I_ ~= nil and _J0 == 1 and _J1 == nil then
      _ID(_IZ, _IY, true)
      return
    end
    if _IY - _IZ.started > 8 then
      _ID(_IZ, _IY, false)
      return
    end
    if not _bw(_IZ.toKind) or not _bw(_IZ.fromKind) then
      _E2.pending = nil
      _E2.recovery = nil
      _E2.status = 'Đã bỏ món khỏi danh sách'
      return
    end
    if _J0 > 1 or _J2 > 1 then
      _ID(_IZ, _IY, false)
      return
    end
    local _J3 = _Ee() and 0.10 or 0.25
    if _J1 ~= nil then
      if _IZ.phase ~= 'sell_wait' or _J1 ~= _IZ.slot then
        _ID(_IZ, _IY, false)
        return
      end
      if _IY - _IZ.last < _J3 then
        return
      end
      if _IZ.sells >= 5 then
        _ID(_IZ, _IY, false)
        return
      end
      local _J4 = _IX.items[_IZ.toKind]
      local _J5 = _IX.items[_IZ.fromKind]
      if not _J4 or not _J5 or _J4.id ~= _IZ.toId or _J5.id ~= _IZ.fromId or not _Iv(_IX, _IZ.toKind, _IY) then
        _ID(_IZ, _IY, false)
        return
      end
      local _J6 = _Ik(_IX, _J4, _J5)
      local _J7 = _E9(_J5.sale)
      if not _J6 or not _J7 or _IX.gold + _J7 < _J6 then
        _ID(_IZ, _IY, false)
        return
      end
      if not _IX.permitted or (_IZ.fromKind ~= 'armor' and _IX.dead) then
        _E2.status = 'Chờ điều kiện bán'
        return
      end
      _II(_IX, _IZ, _IY)
      return
    end
    _IZ.oldGone = true
    _IZ.phase = (_IZ.phase == 'sell_wait') and 'buy_ready' or _IZ.phase
    if _IZ.phase == 'buy_wait' and _IY - _IZ.last < _J3 then
      return
    end
    if _IZ.buys >= 6 then
      _ID(_IZ, _IY, false)
      return
    end
    if not _IX.permitted or #_IX.inventory >= 6 or (_IZ.fromKind ~= 'armor' and _IX.dead) then
      _E2.status = 'Chờ ô trống / điều kiện mua'
      return
    end
    local _J8 = _IX.items[_IZ.toKind]
    if not _J8 or _J8.id ~= _IZ.toId or not _Iv(_IX, _IZ.toKind, _IY) then
      _ID(_IZ, _IY, false)
      return
    end
    local _J9 = _Ik(_IX, _J8, nil)
    if not _J9 or _IX.gold < _J9 or not _E2.api.canBuy(_IX, _J8) then
      _E2.status = 'Chờ đủ vàng mua ' .. _E6[_IZ.toKind].name
      return
    end
    _IQ(_IX, _IZ, _IY)
  end
  local function _Ja(_Jb, _Jc)
    if _Jb.dead or not _E2.enabled() or _E2.pending or _E2.recovery then
      _E2.autoPending = nil
      return false
    end
    local _Jd = _I0(_Jb, _Jc)
    local _Je = _E2.sickleWatch
    local _Jf = _E2.used.sickle
    if _Jd and ((_Je and _Je.present) or (_Jf and _Jf.sickleEffect)) then
      _E2.autoPending = nil
      return false
    end
    if not _Ee() and _Jc < (_E2.autoHoldUntil or 0) then
      _E2.status = 'Chờ hết hiệu ứng trang bị'
      return true
    end
    if _Jc < (_E2.nextAuto or 0) then
      return false
    end
    for _Jg, _Jh in ipairs(_bl()) do
      if _E3[_Jh] and _cu(_Jh) and not (_Jh == 'orb' and _Jd) then
        local _Ji, _Jj = _E9(_Jb.hp), _E9(_Jb.maxHp)
        if _Ji and _Jj and _Ji > 0 and _Jj > 0 and _Ji * 100 < _Jj * _cG(_Jh) then
          local _Jk = _Jb.items[_Jh]
          local _Jl = _Jk and select(1, _ER(_Jb, _Jk.id)) or nil
          local _Jm = _Ht(_Jb, _Jh, _Jc)
          if _Jl ~= nil and _Jk and _Jk.active > 0 and _Jm == 0 and _Jb.activeReady and _Jb.activeReady[_Jh] == true then
            local _Jn, _Jo = pcall(_E2.api.cast, _Jb, _Jh)
            _E2.nextAuto = _Jc + 0.3
            if _Jn and _Jo == true then
              _E2.casts = _E2.casts + 1
              _E2.autoHoldUntil = _Ee() and 0 or (_Jc + (_E6[_Jh].hold or 0))
              _E2.status = 'Đã tự bật ' .. _E6[_Jh].name
              return true
            end
          end
        end
      end
    end
    return false
  end
  function _E2.tick()
    if not _E2.enabled() then
      _E2.status = 'Đang tắt'
      return
    end
    local _Jp = _E9(_E2.api.clock())
    if not _Jp or _Jp < 0 then
      return
    end
    if _Jp < _E2.nextPoll and _Jp >= _E2.nextPoll - 2 then
      return
    end
    local _Jq, _Jr, _Js = pcall(_E2.api.snapshot)
    if not _Jq then
      _E2.dropSnapshot()
      _E2.observed = {}
      _E2.sickleWatch = nil
      _E2.status = 'Chưa đọc được trang bị'
      _E2.nextPoll = _Jp + 0.5
      return
    end
    if not _Jr then
      _E2.dropSnapshot()
      _E2.observed = {}
      _E2.sickleWatch = nil
      if _Js == 'outside' then
        if _E2.session then
          _E2.release()
        end
        _E2.status = 'Chờ vào trận'
        _E2.nextPoll = _Jp + 0.5
      else
        _E2.status = 'Chờ dữ liệu trang bị'
        _E2.nextPoll = _Jp + 0.25
      end
      return
    end
    if _E2.session ~= _Jr.session then
      _E2.release()
      _E2.session = _Jr.session
      _E2.nextPoll = _Jp + 0.10
      for _Jt, _Ju in pairs(_E2.api.markers(false)) do
        _E2.lastSeq[_Jt] = _Ju.seq
      end
      local _Jv = _E2.api.useEvent()
      if _Jv and _Jv.seq then
        _E2.lastUseSeq = _Jv.seq
      end
    end
    _E2.current = _Jr
    if _Jr.hasSelectedOwned == false and not _E2.pending and not _E2.recovery then
      _E2.status = 'Chờ sở hữu 1 món trong chuỗi'
      _E2.nextPoll = _Jp + 0.35
      return
    end
    local _Jw = (_E2.pending ~= nil or _E2.recovery ~= nil or _Jr.dead == true)
    local _Jx = (not _Jw) and (_Jr.maxHp and _Jr.maxHp > 0 and _Jr.hp * 2 < _Jr.maxHp)
    _E2.nextPoll = _Jp + (_Jw and 0.025 or (_Jx and 0.05 or 0.10))
    _HD(_Jr, _Jp)
    if _Jr.ownedPassive then
      for _Jy, _Jz in pairs(_E2.api.markers(true)) do
        if _E2.lastSeq[_Jy] ~= _Jz.seq then
          _E2.lastSeq[_Jy] = _Jz.seq
          if _Jy ~= 'sickle' and tostring(_Jz.actor) == _Jr.id and _bw(_Jy) then
            local _JA = _E9(_Jz.cd)
            local _JB = _E9(_Jz.at) or _Jp
            local _JC = _Jr.items[_Jy]
            if _JC then
              local _JD, _JE = _ER(_Jr, _JC.id)
              local _JF = _E2.observed[_Jy]
              local _JG = (not _JF or _JF.id ~= _JC.id or _JF.slot ~= _JD or _JB >= (_JF.since - 0.05))
              if _JG and _JA and _JA > 0 and _JA <= 600000 and _JB <= _Jp + 0.15 and _Jp - _JB <= 5 and _JD ~= nil and _JE == 1 then
                local _JH = _Jr.dead or _Jr.hp <= 0 or (_Jy == 'armor' and _JA >= 60000 and ((_JF and _JF.sawReady) or (_Jp - _JB) <= 1.5))
                local _JI = (_Jy ~= 'armor') or _JH
                _E2.used[_Jy] = {
                  at = _JB,
                  ready = _JB + _JA / 1000,
                  seenDown = _JH,
                  counted = _JI,
                  acceptedProc = true,
                  itemId = _JC.id,
                  slot = _JD
                }
                _E2.cooldowns[_Jy] = (_E2.cooldownNow or _Jp) + math.max(0, _JA / 1000 - (_Jp - _JB))
                if _JI then
                  _E2.procCount[_Jy] = (_E2.procCount[_Jy] or 0) + 1
                  if _Jy == 'armor' then
                    _E2.armorReadyAt = _JB + _JA / 1000
                  end
                end
                _E2.cycleUsed[_Jy] = _JB
              end
            end
          end
        end
      end
    end
    if _Jr.ownedActive then
      local _JJ = _E2.api.useEvent()
      if _JJ and _JJ.seq ~= _E2.lastUseSeq then
        _E2.lastUseSeq = _JJ.seq
        if tonumber(_JJ.seq) and tonumber(_JJ.seq) > 0 and tostring(_JJ.actor) == _Jr.id then
          local _JK = _E9(_JJ.at)
          if _JK and _JK <= _Jp + 0.15 and _Jp - _JK <= 1.5 then
            for _JL, _JM in ipairs(_E5) do
              local _JN = _Jr.items[_JM.key]
              if not _JM.passive and _bw(_JM.key) and _JN and _JN.active > 0 and _JN.id == tonumber(_JJ.id) and _JN.active == tonumber(_JJ.skill) then
                local _JO, _JP = _ER(_Jr, _JN.id)
                if _JO ~= nil and _JP == 1 and _JO == tonumber(_JJ.slot) then
                  local _JQ = _E9(_Jr.cds and _Jr.cds[_JM.key]) or 0
                  _E2.used[_JM.key] = {
                    at = _JK,
                    ready = _Jp + math.max(0, _JQ) / 1000,
                    itemId = _JN.id,
                    slot = _JO,
                    confirmedUse = true
                  }
                  _E2.cycleUsed[_JM.key] = _JK
                end
              end
            end
          end
        end
      end
    end
    local _JR = _E2.cooldownNow or _Jp
    for _JS, _JT in ipairs(_E5) do
      local _JU = _E9(_Jr.cds and _Jr.cds[_JT.key])
      if _JU and _JU < 0 then
        _JU = nil
      end
      local _JV = _E2.lastCD[_JT.key]
      local _JW = _Jr.items[_JT.key]
      local _JX, _JY = nil, 0
      if _JW then
        _JX, _JY = _ER(_Jr, _JW.id)
      end
      local _JZ = (_JX ~= nil and _JY == 1)
      if _JZ then
        local _J_ = _E2.observed[_JT.key]
        if not _J_ or _J_.id ~= _JW.id or _J_.slot ~= _JX then
          _J_ = { id = _JW.id, slot = _JX, since = _Jp, sawReady = (_JU == 0) }
          _E2.observed[_JT.key] = _J_
          local _K0 = _E2.used[_JT.key]
          local _K1 = (_JT.key == 'armor' and _K0 and _JU and _JU > 0 and _K0.ready and _Jp < _K0.ready + 1.0)
          if _K1 then
            _K0.itemId = _JW.id
            _K0.slot = _JX
          elseif not _K0 or _K0.itemId ~= _JW.id or _K0.slot ~= _JX or _Jp - _K0.at > 0.25 then
            _E2.used[_JT.key] = nil
            _E2.cycleUsed[_JT.key] = nil
          end
        elseif _JU == 0 then
          _J_.sawReady = true
        end
        if _JU and _JU > 0 then
          _E2.cooldowns[_JT.key] = _JR + _JU / 1000
          local _K2 = _E2.used[_JT.key]
          if not _K2 and _JT.key ~= 'sickle' and _bw(_JT.key) then
            local _K3 = (_JV == 0 or _J_.sawReady)
            local _K4 = (_JU >= 1000 and (_Jp - _J_.since) >= 0.15)
            if _JT.key == 'armor' and _E2.armorReadyAt and _Jp < _E2.armorReadyAt then
              local _K5 = (_Jr.dead or _Jr.hp <= 0)
              local _K6 = _Jp - (_JT.hold or 0)
              _E2.used.armor = {
                at = _K6,
                ready = math.max(_E2.armorReadyAt, _Jp + _JU / 1000),
                seenDown = _K5,
                counted = true,
                acceptedProc = true,
                itemId = _JW.id,
                slot = _JX
              }
              _E2.cycleUsed.armor = _K6
              _K2 = _E2.used.armor
            elseif _K3 or _K4 then
              local _K7 = _K3 and _Jp or (_Jp - (_JT.hold or 0))
              if _JT.key == 'armor' then
                local _K8 = (_Jr.dead or _Jr.hp <= 0 or (_K3 and _JU >= 60000))
                local _K9 = _Jp + _JU / 1000
                local _Ka = _K8 and (_K3 or not (_E2.armorReadyAt and _Jp < _E2.armorReadyAt))
                _E2.used.armor = {
                  at = _K7,
                  ready = _K9,
                  seenDown = _K8,
                  counted = _Ka,
                  acceptedProc = true,
                  itemId = _JW.id,
                  slot = _JX
                }
                if _Ka then
                  _E2.armorReadyAt = _K9
                  _E2.procCount.armor = (_E2.procCount.armor or 0) + 1
                end
              else
                _E2.used[_JT.key] = {
                  at = _K7,
                  ready = _Jp + _JU / 1000,
                  itemId = _JW.id,
                  slot = _JX,
                  confirmedUse = true,
                  acceptedProc = true
                }
              end
              _E2.cycleUsed[_JT.key] = _K7
              _K2 = _E2.used[_JT.key]
            end
          end
          if _JT.key == 'armor' and _K2 and _K2.seenDown and not _K2.counted then
            _E2.procCount.armor = (_E2.procCount.armor or 0) + 1
            _K2.counted = true
            _E2.armorReadyAt = _K2.ready or (_Jp + _JU / 1000)
          end
        elseif _JU == 0 then
          local _Kb = _E2.used[_JT.key]
          if _JT.key == 'armor' then
            _E2.armorReadyAt = nil
            if _Kb and ((not _Kb.seenDown and (_Jp - _Kb.at) > 0.35) or _Kb.counted) then
              _E2.cooldowns.armor = _JR
              _E2.used.armor = nil
              _E2.cycleUsed.armor = nil
            elseif _E2.cooldowns.armor == nil then
              _E2.cooldowns.armor = _JR
            end
          elseif not _JT.passive and not (_Kb and _Kb.confirmedUse) and (not _Kb or _Jp - _Kb.at > 0.2) then
            _E2.cooldowns[_JT.key] = _JR
            _E2.used[_JT.key] = nil
            _E2.cycleUsed[_JT.key] = nil
          elseif _E2.cooldowns[_JT.key] == nil then
            _E2.cooldowns[_JT.key] = _JR
          end
        end
      else
        _E2.observed[_JT.key] = nil
        local _Kc = (_JT.key == 'armor' and _E2.used.armor and ((_JU and _JU > 0) or (_E2.used.armor.ready and _Jp < _E2.used.armor.ready)))
        if not _Kc then
          _E2.used[_JT.key] = nil
          _E2.cycleUsed[_JT.key] = nil
        end
        if _JU ~= nil then
          if _E2.cooldowns[_JT.key] == nil or (_JU > 0 and _JV ~= nil and _JV <= 0) then
            _E2.cooldowns[_JT.key] = _JR + _JU / 1000
          elseif _JU == 0 and _E2.cooldowns[_JT.key] <= _JR then
            _E2.cooldowns[_JT.key] = _JR
            if _JT.key == 'armor' then
              _E2.armorReadyAt = nil
              _E2.used.armor = nil
            end
          end
        end
      end
      _E2.lastCD[_JT.key] = _JU
      _E2.cdOwned[_JT.key] = _JZ
    end
    _HM(_Jr, _Jp)
    local _Kd = _E2.used.armor
    if _Kd and (_Jr.dead or _Jr.hp <= 0) then
      _Kd.seenDown = true
      if not _Kd.counted then
        _E2.procCount.armor = (_E2.procCount.armor or 0) + 1
        _Kd.counted = true
        _E2.armorReadyAt = _Kd.ready
      end
    end
    if _E2.pending then
      _IW(_Jr, _Jp)
      return
    end
    if _Ja(_Jr, _Jp) then
      return
    end
    local _Ke = _bl()
    if #_Ke < 2 then
      _E2.status = 'Chọn ít nhất 2 món để đổi'
      return
    end
    if not _Jr.permitted then
      _E2.status = 'Chờ shop cho phép'
      return
    end
    if _E2.recovery then
      local _Kf = _E2.recovery
      local _Kg = _Jr.items[_Kf.toKind]
      if not _bw(_Kf.fromKind) or not _bw(_Kf.toKind) or _ER(_Jr, _Kf.fromId) ~= nil then
        _E2.recovery = nil
      elseif _Kg and _ER(_Jr, _Kg.id) ~= nil then
        _E2.recovery = nil
      elseif _Kg and #_Jr.inventory < 6 and _Iv(_Jr, _Kf.toKind, _Jp) then
        local _Kh = _Ik(_Jr, _Kg, nil)
        if _Kh and _Jr.gold >= _Kh and _E2.api.canBuy(_Jr, _Kg) then
          _E2.pending = {
            phase = 'buy_ready',
            fromKind = _Kf.fromKind,
            toKind = _Kf.toKind,
            fromId = _Kf.fromId,
            toId = _Kg.id,
            slot = _Kf.slot,
            sells = 0,
            buys = 0,
            started = _Jp,
            last = _Jp,
            oldGone = true
          }
          _IQ(_Jr, _E2.pending, _Jp)
          return
        end
        _E2.status = 'Chờ mua lại ' .. _E6[_Kf.toKind].name
        return
      else
        _E2.status = 'Chờ mua lại ' .. _E6[_Kf.toKind].name
        return
      end
    end
    local _Ki = _E2.currentKind
    local _Kj = _Ki and _Jr.items[_Ki]
    if not _Ki or not _bw(_Ki) or not _Kj or _ER(_Jr, _Kj.id) == nil then
      _Ki = nil
      for _Kk, _Kl in ipairs(_Ke) do
        local _Km = _Jr.items[_Kl]
        if _Km and _ER(_Jr, _Km.id) ~= nil then
          _Ki = _Kl
          _E2.index = _Kk
          break
        end
      end
      _E2.currentKind = _Ki
      _Kj = _Ki and _Jr.items[_Ki]
    end
    if not _Ki then
      _E2.status = 'Chờ sở hữu 1 món trong chuỗi'
      return
    end
    local _Kn, _Ko = _ER(_Jr, _Kj.id)
    if _Ko ~= 1 then
      _E2.status = 'Có trang bị trùng; chờ kiểm tra'
      return
    end
    local _Kp, _Kq = _I8(_Jr, _Ki, _Jp, _Kn)
    if not _Kp then
      _E2.status = _Kq
      return
    end
    local _Kr = 1
    for _Ks, _Kt in ipairs(_Ke) do
      if _Kt == _Ki then
        _Kr = _Ks
        break
      end
    end
    local _Ku = _E9(_Kj.sale)
    if not _Ku or _Ku < 0 then
      _E2.status = 'Chưa đọc được giá bán ' .. _E6[_Ki].name
      return
    end
    local _Kv, _Kw, _Kx, _Ky, _Kz, _KA, _KB, _KC
    for _KD = 1, #_Ke - 1 do
      local _KE = _Ke[(_Kr + _KD - 1) % #_Ke + 1]
      local _KF = _Jr.items[_KE]
      local _KG = _Ht(_Jr, _KE, _Jp)
      if _KE == 'armor' and (_E2.procCount.armor or 0) >= 2 then
        _KA = _KA or 'Giáp đã hết 2 lượt hồi sinh'
      elseif not _KF then
        _KA = _KA or ('Chưa đọc được ' .. _E6[_KE].name)
      else
        local _KH, _KI = _ER(_Jr, _KF.id)
        if _KI > 1 then
          _KA = _KA or 'Có trang bị trùng'
        elseif _KH ~= nil then
          if not _Kz and ((_KG ~= nil and _KG <= 0) or _E2.cycleUsed[_KE] ~= nil) then
            _Kz = _KE
          end
        elseif _KG == nil then
          _KA = _KA or ('Chưa đọc được hồi chiêu ' .. _E6[_KE].name)
        elseif _KG > 0 then
          if not _KC or _KG < _KC then
            _KC = _KG
            _KB = _KE
          end
        elseif (_E2.blocked[_KE] or 0) > _Jp then
          _KA = _KA or ('Chờ xác nhận ' .. _E6[_KE].name)
        elseif not _Iv(_Jr, _KE, _Jp) then
          _KA = _KA or ('Game chưa cho mua ' .. _E6[_KE].name)
        else
          local _KJ = _Ik(_Jr, _KF, _Kj)
          if not _KJ then
            _KA = _KA or ('Chưa đọc được giá ' .. _E6[_KE].name)
          elseif _Jr.gold + _Ku < _KJ then
            _KA = _KA or ('Thiếu vàng mua ' .. _E6[_KE].name)
          else
            _Kv = _KE
            _Kw = _KF
            _Kx = _KJ
            break
          end
        end
      end
    end
    if not _Kv and _Kz then
      _Kv = _Kz
      _Ky = true
    end
    if not _Kv then
      _E2.status = _KA or (_KB and ('Chờ ' .. _E6[_KB].name .. ' hồi ' .. tostring(math.ceil(_KC)) .. 's')) or 'Không còn món kế tiếp'
      return
    end
    if _Ky then
      _E2.processedAt[_Ki] = _E2.cycleUsed[_Ki]
      _E2.cycleUsed[_Ki] = nil
      _E2.currentKind = _Kv
      _E2.status = 'Món kế đã có: ' .. _E6[_Kv].name
      _E2.nextPoll = _Jp + 0.10
      return
    end
    _E2.pending = {
      phase = 'sell_wait',
      fromKind = _Ki,
      toKind = _Kv,
      fromId = _Kj.id,
      toId = _Kw.id,
      slot = _Kn,
      sells = 0,
      buys = 0,
      started = _Jp,
      last = _Jp
    }
    _II(_Jr, _E2.pending, _Jp)
  end
  function _E2.fastTick()
    local _KK = pcall(_E2.tick)
    if not _KK then
      _E2.status = 'Đổi đồ tạm chờ dữ liệu'
      local _KL = _E9(_E2.api.clock())
      _E2.nextPoll = (_KL or 0) + 0.5
    end
  end
  return _E2
end
local function _KM()
  local _KN = CS.UnityEngine
  local _KO = _KN.UI
  local _KP, _KQ, _KR, _KS, _KT, _KU, _KV, _KW = math.sin, math.cos, math.sqrt, math.abs, math.floor, math.max, math.min, math.atan
  local _KX = math.pi * 2
  local _KY = {
    heroId = 0,
    hostActor = nil,
    hostLogicActor = nil,
    hostObjId = 0,
    nextMeta = 0,
    nextDraw = 0,
    nextTick = 0,
    nextActionAt = 0,
    aaReleaseAt = 0,
    status = 'Đang ngủ (0% CPU)',
    comboQueue = nil,
    comboStep = 0,
    comboNextAt = 0,
    comboTargetId = 0,
    comboTargetActor = nil,
    comboTx = nil,
    comboTy = nil,
    comboTz = nil,
    prevSlotCd = {},
    hayateUltAt = 0,
    hayateTalentSent = false,
    thorneIdx = 1,
    thorneNextAt = 0,
    rangeSegs = nil,
    rangeLbl = nil,
    rangeShown = false,
    elandSegs = nil,
    elandLbl = nil,
    elandOrbitSegs = nil,
    elandDot = nil,
    elandShown = false,
    hostCamp = 1,
    lorionSegs = nil,
    lorionLbl = nil,
    lorionShown = false,
    bijanLine = nil,
    bijanLineShown = false,
    aimLine = nil,
    aimLineShown = false,
    bijanDriveActive = false,
    bijanLastMoveAt = 0,
    bijanTargetId = 0,
    veresMoveActive = false,
    elsuPrevPos = {},
    elsuWasDrag = false,
    bmRecPosFld = nil,
    bmRecValFld = nil,
    hayateBadgeGo = nil,
    hayateBadgeTxt = nil,
    hayateBadgeBg = nil,
    hayateBadgeShown = false,
    _v2 = nil,
    _v3 = nil,
    _v2m = false,
    _v3m = false,
    ref = nil,
    slotEnum = nil,
    bulletRef = nil,
    liteListFld = nil,
    logicCache = nil,
    logicUntil = 0,
    camUx = 1,
    camUz = 0,
    camVx = 0,
    camVz = 1,
    camDet = 1,
    camBasisAt = 0,
    floCombatUntil = 0,
    floLastS2At = 0,
    floLastS1At = 0,
    floPostS1GuideUntil = 0,
    floWantPostS1S2Until = 0,
    floLastFlowerCnt = 0,
    floFlowerTrack = {},
    floRef = nil,
    floMoveActive = false,
    floEnemyPrev = {},
    preytaLbl = nil,
    preytaPollAt = 0,
  }
  -- ==========================================================================
  -- DANH SÁCH ID TƯỚNG AUTO TƯỚNG (Hayate, Thorne, Veera, Wukong, Kriknak, Eland'orr, Elsu, Lorion, Preyta, ...)
  -- ==========================================================================
  local _KZ = 190
  local _K_ = 132
  local _L0 = 636
  local _L1 = 532
  local _L2 = 109
  local _L3 = 167
  local _L4 = 162
  local _L5 = 199
  local _L6 = 548
  local _L7 = 136
  local _L8 = 539
  local _L9 = 530
  local _La = 520
  local _Lb = 196
  local _Lc = 148
  local _Ld = 595
  local _Le = 798
  local _Lf = {
    [0] = -0.3256,
    [1] = 0.7771,
    [2] = -0.6293,
    [3] = 0.9903,
    [4] = -0.8480,
    [5] = 0.9724,
    [6] = -0.9903,
    [7] = 0.8090,
    [8] = -0.9397,
    [9] = 0.5736,
    [10] = -0.6428
  }
  local _Lg = {
    [0] = 0.9455,
    [1] = -0.6293,
    [2] = 0.7771,
    [3] = -0.1392,
    [4] = 0.5299,
    [5] = 0.2334,
    [6] = 0.1392,
    [7] = 0.5878,
    [8] = -0.3420,
    [9] = 0.8192,
    [10] = -0.7660
  }
  local _Lh = {
    [0] = -0.5299,
    [1] = 0.5000,
    [2] = -0.9063,
    [3] = 0.7660,
    [4] = -0.9986,
    [5] = 0.9397,
    [6] = -0.8910,
    [7] = 0.9903,
    [8] = -0.6293,
    [9] = 0.8660,
    [10] = -0.4695
  }
  local _Li = {
    [0] = 0.8480,
    [1] = -0.8660,
    [2] = 0.4226,
    [3] = -0.6428,
    [4] = 0.0523,
    [5] = -0.3420,
    [6] = -0.4540,
    [7] = 0.1392,
    [8] = -0.7771,
    [9] = 0.5000,
    [10] = -0.8829
  }
  local function _Lj(_Lk, _Ll, _Lm, _Ln)
    local _Lo = _KT((_Lk + 66.0) / 12.0)
    if _Lo < 0 then
      _Lo = 0
    elseif _Lo > 10 then
      _Lo = 10
    end
    local _Lp = (_Ln == 2)
    local _Lq = _Lp and _Lh[_Lo] or _Lf[_Lo]
    local _Lr = _Lp and _Li[_Lo] or _Lg[_Lo]
    return _Lk + _Lq * 7.0, (_Ll or 0) + 0.2, _Lm + _Lr * 7.0, _Lo
  end
  _KY.calcElandPreSpawn = _Lj
  local _Ls = {
    [190] = 'Tulen',
    [132] = 'Hayate',
    [636] = 'Hayate',
    [532] = 'Thorne',
    [109] = 'Veera',
    [167] = 'Ngộ Không',
    [162] = 'Kriknak',
    [199] = "Eland'orr",
    [521] = 'Florentino',
    [595] = 'Edras',
    [798] = 'Edras',
    [548] = 'Bijan',
    [136] = 'Ilumia',
    [539] = 'Lorion',
    [530] = 'Dirak',
    [520] = 'Veres',
    [196] = 'Elsu',
    [148] = 'Preyta',
    [593] = 'Tamyn',
  }
  local _Lt = {
    {
      id = 1,
      label = '2 Tím + 1 Vàng',
      seq = { 1, 1, 2 }
    },
    {
      id = 2,
      label = '3 Tím (Xuyên giáp)',
      seq = { 1, 1, 1 }
    },
    {
      id = 3,
      label = '2 Vàng + 1 Xanh',
      seq = { 2, 2, 3 }
    },
  }
  _KY.thornePresets = _Lt
  local function _Lu(_Lv, _Lw)
    if _Lv == nil then
      return nil
    end
    local _Lx, _Ly = pcall(_e, _Lv, _Lw)
    if _Lx then
      return _Ly
    end
    return nil
  end
  local function _Lz(_LA)
    if not _LA then
      return 1
    end
    local _LB = _Lu(_LA, 'TheActorMeta')
    local _LC = _LB and _Lu(_LB, 'ActorCamp') or nil
    if _LC == nil then
      return 1
    end
    local _LD = tonumber(_LC)
    if _LD == 2 then
      return 2
    end
    if _LD == 1 then
      return 1
    end
    local _LE = tostring(_LC)
    if _LE:find('2', 1, true) then
      return 2
    end
    return 1
  end
  local function _LF(_LG)
    if _LG == nil then
      return nil
    end
    local _LH, _LI = pcall(function ()
      return _LG.HasValue
    end)
    if _LH and type(_LI) == 'boolean' then
      if not _LI then
        return nil
      end
      local _LJ, _LK = pcall(function ()
        return _LG.handle
      end)
      if _LJ then
        return _LK
      end
      return nil
    end
    return _LG
  end
  local function _LL()
    return (35 + math.random(0, 40)) * 0.001
  end
  local function _LM(_LN)
    local _LO = _at.v7cfg
    return type(_LO) == 'table' and (_LO[_LN] == 1 or _LO[_LN] == true)
  end
  local function _LP()
    local _LQ = _at.v7cfg
    if type(_LQ) ~= 'table' then
      return false
    end
    return _LQ.skillRange == 1 or _LQ.elandor == 1 or _LQ.hayate == 1 or _LQ.thorne == 1 or _LQ.veera == 1 or _LQ.wukong == 1 or _LQ.kriknak == 1 or _LQ.preyta == 1
  end
  local function _LR(_LS)
    if _LS == nil then
      return false
    end
    local _LT, _LU = pcall(function ()
      return not _LS:Equals(nil)
    end)
    return _LT and _LU == true
  end
  local function _LV(_LW, _LX)
    if not _KY._v2 then
      _KY._v2 = _KN.Vector2(0, 0)
      _KY._v2m = pcall(function ()
        _KY._v2.x = 1
        _KY._v2.y = 2
      end) and _KY._v2.x == 1
    end
    if _KY._v2m then
      local _LY = _KY._v2
      _LY.x, _LY.y = _LW, _LX
      return _LY
    end
    return _KN.Vector2(_LW, _LX)
  end
  local function _LZ(_L_, _M0, _M1)
    if not _KY._v3 then
      _KY._v3 = _KN.Vector3(0, 0, 0)
      _KY._v3m = pcall(function ()
        _KY._v3.x = 1
        _KY._v3.y = 2
        _KY._v3.z = 3
      end) and _KY._v3.x == 1
    end
    if _KY._v3m then
      local _M2 = _KY._v3
      _M2.x, _M2.y, _M2.z = _L_, _M0, _M1
      return _M2
    end
    return _KN.Vector3(_L_, _M0, _M1)
  end
  local function _M3(_M4, _M5, _M6)
    if not _KY._v3b then
      _KY._v3b = _KN.Vector3(0, 0, 0)
      _KY._v3bm = pcall(function ()
        _KY._v3b.x = 1
        _KY._v3b.y = 2
        _KY._v3b.z = 3
      end) and _KY._v3b.x == 1
    end
    if _KY._v3bm then
      local _M7 = _KY._v3b
      _M7.x, _M7.y, _M7.z = _M4, _M5, _M6
      return _M7
    end
    return _KN.Vector3(_M4, _M5, _M6)
  end
  local function _M8(_M9)
    local _Ma = tonumber(_M9)
    if _Ma and _Ma == _Ma and _Ma ~= math.huge and _Ma ~= -math.huge then
      return _Ma
    end
    if _M9 ~= nil then
      local _Mb, _Mc = pcall(function ()
        return _M9:ToInt()
      end)
      if _Mb then
        _Ma = tonumber(_Mc)
      end
      if _Ma and _Ma == _Ma and _Ma ~= math.huge and _Ma ~= -math.huge then
        return _Ma
      end
    end
    return nil
  end
  local function _Md(_Me)
    local _Mf, _Mg = pcall(function ()
      return CS.System.Enum.ToObject(typeof(CS.System.Reflection.BindingFlags), _Me)
    end)
    return _Mf and _Mg or _Me
  end
  local function _Mh(_Mi, _Mj, _Mk)
    if not _Mi then
      return nil
    end
    local _Ml = _Md(60)
    local _Mr, _Ms = pcall(function ()
      local _Mm = _Mi:GetMethods(_Ml)
      local _Mn = tonumber(_Mm.Length) or 0
      for _Mo = 0, _Mn - 1 do
        local _Mp = _Mm[_Mo]
        if _Mp and _Mp.Name == _Mj then
          local _Mq = _Mp:GetParameters()
          if (tonumber(_Mq.Length) or 0) == _Mk then
            return _Mp
          end
        end
      end
      return nil
    end)
    return _Mr and _Ms or nil
  end
  local function _Mt(_Mu, _Mv)
    if not _Mu then
      return nil
    end
    local _Mw = _Md(60)
    local _Mx, _My = pcall(function ()
      return _Mu:GetField(_Mv, _Mw)
    end)
    if _Mx and _My then
      return _My
    end
    return nil
  end
  local function _Mz(_MA)
    local _MB = rawget(_G, 'VitduckCheckToR15')
    local _MC = _MB and _MB.enemySkills
    if _MC and _MC.api and _MC.api.logic then
      local _MD, _ME = pcall(_MC.api.logic, _MA)
      if _MD and _ME then
        _KY.logicCache = _ME
        return _ME
      end
    end
    local _MF = _ap
    if _MF and _MF._ctxWorld then
      _KY.logicCache = _MF._ctxWorld
      return _MF._ctxWorld
    end
    if _KY.logicUntil and _MA < _KY.logicUntil and _MA >= _KY.logicUntil - 1.0 and _KY.logicCache then
      return _KY.logicCache
    end
    _KY.logicUntil = _MA + 0.50
    _KY.logicCache = nil
    local _MK, _ML = pcall(function ()
      local _MG = CS.NucleusDrive and CS.NucleusDrive.Logic and CS.NucleusDrive.Logic.LFramework
      if not _MG then
        return nil
      end
      local _MH = _Lu(_MG, 'instance') or _Lu(_MG, 's_instance')
      if _MH then
        local _MI = _Lu(_MH, 'mainBattleLogic')
        if _MI then
          return _MI
        end
        if _MH.get_mainBattleLogic then
          return _MH:get_mainBattleLogic()
        end
      end
      local _MJ = _Lu(_MG, 'mainBattleLogic')
      if _MJ then
        return _MJ
      end
      return nil
    end)
    if _MK and _ML then
      _KY.logicCache = _ML
      return _ML
    end
    local _MW, _MX = pcall(function ()
      local _MM = typeof(CS.NucleusDrive.Logic.LLogicCore)
      local _MN = _Md(56)
      local _MO = _MM and _MM.BaseType and _MM.BaseType:GetField('s_instance', _MN)
      if not _MO and _MM then
        _MO = _MM:GetField('s_instance', _MN)
      end
      local _MP = _MO and _MO:GetValue(nil)
      local _MQ = _Lu(_MP, 'instances')
      _MQ = _Lu(_MQ, 'Context') or _MQ
      local _MR = tonumber(_Lu(_MQ, 'Count') or _Lu(_MQ, 'Length'))
      if not _MR or _MR < 0 or _MR > 16 then
        return nil
      end
      local _MS = nil
      for _MT = 0, _MR - 1 do
        local _MU = _Lu(_MQ, _MT)
        local _MV = _Lu(_MU, 'DeskBattleLogic') or _Lu(_MU, 'mainBattleLogic')
        if _MV then
          _MS = _MV
          break
        end
      end
      return _MS
    end)
    if _MW and _MX then
      _KY.logicCache = _MX
    end
    return _KY.logicCache
  end
  local function _MY()
    local _MZ = _Lu(_Lu(_Lu(_Lu(CS, 'Assets'), 'Scripts'), 'GameSystem'), 'CBattleSystem')
    _MZ = _MZ and _Lu(_MZ, 'instance') or nil
    if not _MZ then
      return nil
    end
    local _M_ = _Lu(_MZ, 'FightForm')
    if not _M_ then
      local _N1, _N2 = pcall(function ()
        local _N0 = _Mt(_MZ:GetType(), '_fightForm')
        return _N0 and _N0:GetValue(_MZ) or nil
      end)
      if _N1 then
        _M_ = _N2
      end
    end
    if not _M_ then
      return nil
    end
    local _N3 = _Lu(_M_, 'm_skillButtonManager')
    if not _N3 then
      local _N7, _N8 = pcall(function ()
        local _N4 = _M_:GetType()
        local _N5 = _Mh(_N4, 'get_m_skillButtonManager', 0)
        if _N5 then
          return _N5:Invoke(_M_, nil)
        end
        local _N6 = _Mt(_N4, '<m_skillButtonManager>k__BackingField')
        return _N6 and _N6:GetValue(_M_) or nil
      end)
      if _N7 then
        _N3 = _N8
      end
    end
    return _N3
  end
  local function _N9(_Na, _Nb, _Nc)
    if _KY.ref and _KY.ref.ready then
      return _KY.ref
    end
    if not _Nb then
      return nil
    end
    pcall(function ()
      local _Nd = typeof(CS.System.Object)
      local _Ne = _KY.ref or {
        defaultFlags = _Md(0),
        args0 = CS.System.Array.CreateInstance(_Nd, 0),
        args1 = CS.System.Array.CreateInstance(_Nd, 1),
        args2 = CS.System.Array.CreateInstance(_Nd, 2),
      }
      if _Na then
        local _Nf = _Na:GetType()
        if not _Ne.sendAttack then
          _Ne.sendAttack = _Mh(_Nf, 'SendUseCommonAttack', 2)
        end
        if not _Ne.reqUseSlot then
          _Ne.reqUseSlot = _Mh(_Nf, 'RequestUseSkillSlot', 1)
        end
        if not _KY.slotEnum and _Ne.reqUseSlot then
          local _Ng, _Nh = pcall(function ()
            return _Ne.reqUseSlot:GetParameters()
          end)
          if _Ng and _Nh and (tonumber(_Lu(_Nh, 'Length')) or 0) >= 1 then
            local _Ni = _Lu(_Nh[0], 'ParameterType')
            if _Ni then
              local _Nj = {}
              for _Nk = 0, 15 do
                local _Nl, _Nm = pcall(CS.System.Enum.ToObject, _Ni, _Nk)
                if _Nl and _Nm ~= nil then
                  _Nj[_Nk] = _Nm
                end
              end
              _KY.slotEnum = _Nj
            end
          end
        end
      end
      local _Nn = _Nb:GetType()
      if not _Ne.sendUseSkill then
        _Ne.sendUseSkill = _Mh(_Nn, 'SendRequestUseSkill', 0)
      end
      if not _Ne.sendUseSkillDir then
        _Ne.sendUseSkillDir = _Mh(_Nn, 'SendRequestUseSkillDir', 0)
      end
      if not _Ne.reqUseSkill then
        _Ne.reqUseSkill = _Mh(_Nn, 'RequestUseSkill', 0)
      end
      if _Nc and not _Ne.ctrlReqSlot then
        _Ne.ctrlReqSlot = _Mh(_Nc:GetType(), 'RequestUseSkillSlot', 1)
      end
      _Ne.ready = (_Ne.sendUseSkill ~= nil or _Ne.reqUseSlot ~= nil or _Ne.reqUseSkill ~= nil or _Ne.ctrlReqSlot ~= nil)
      _KY.ref = _Ne
    end)
    return (_KY.ref and _KY.ref.ready) and _KY.ref or nil
  end
  local function _No(_Np)
    if not _Np then
      return nil
    end
    local _Nq = _Lu(_Np, 'hostLogic')
    local _Nr = _Nq and _Lu(_Nq, 'hostPlayer') or nil
    if _Nr then
      local _Ns = _LF(_Lu(_Nr, 'CaptainLinker'))
      if _Ns and _Lu(_Ns, 'isRecycled') ~= true and _Lu(_Ns, 'TheActorMeta') ~= nil then
        return _Ns
      end
      _Ns = _LF(_Lu(_Nr, 'Captain'))
      if _Ns and _Lu(_Ns, 'isRecycled') ~= true and _Lu(_Ns, 'TheActorMeta') ~= nil then
        return _Ns
      end
    end
    local _Nt = _Lu(_Np, 'actorManager')
    local _Nu = _Nt and _Lu(_Nt, 'HeroActors') or nil
    if _Nu then
      local _Nv = tonumber(_Lu(_Nu, 'Count')) or 0
      for _Nw = 0, _KV(_Nv, 20) - 1 do
        local _Nx = _LF(_Nu[_Nw])
        if _Nx and _Lu(_Nx, 'isRecycled') ~= true then
          local _Ny, _Nz = pcall(function ()
            return _Nx:IsHostPlayer()
          end)
          if _Ny and _Nz == true then
            return _Nx
          end
        end
      end
    end
    return nil
  end
  local function _NA(_NB)
    if _NB == nil then
      return nil
    end
    local _ND, _NE = pcall(function ()
      local _NC = _NB.myTransform
      return _NC and _NC.position
    end)
    if _ND and _NE ~= nil then
      local _NF, _NG, _NH = tonumber(_NE.x), tonumber(_NE.y), tonumber(_NE.z)
      if _NF and _NG and _NH then
        return _NF, _NG, _NH
      end
    end
    local _NI, _NJ = pcall(function ()
      return _NB.location
    end)
    if _NI and _NJ ~= nil then
      local _NK, _NL, _NM = _M8(_NJ.x), _M8(_NJ.y), _M8(_NJ.z)
      if _NK and _NL and _NM then
        return _NK * 0.001, _NL * 0.001, _NM * 0.001
      end
    end
    return nil
  end
  local function _NN(_NO, _NP)
    if not _NO then
      return 0
    end
    local _NX, _NY = pcall(function ()
      local _NQ = _NO.ValueComponent
      local _NR = _NQ and _NQ.mActorValue
      if not _NR then
        return 0
      end
      local _NS = _NR.GetActorValue and _NR:GetActorValue() or nil
      if _NS and _NP >= 0 and _NP < (tonumber(_NS.Length) or 0) then
        local _NT = _NS[_NP]
        if _NT then
          return _M8(_NT.totalValue) or 0
        end
      end
      local _NU = typeof(CS.ResData.RES_FUNCEFT_TYPE)
      local _NV = _NU and CS.System.Enum.ToObject(_NU, _NP) or _NP
      local _NW = _NR:get_Item(_NV)
      return _NW and (_M8(_NW.totalValue) or 0) or 0
    end)
    return (_NX and tonumber(_NY)) or 0
  end
  local function _NZ(_N_, _O0)
    if not _N_ then
      return nil
    end
    local _O3, _O4 = pcall(function ()
      local _O1 = _N_.SkillControl
      if not _O1 then
        return nil
      end
      local _O2 = _O1.SkillSlotArray
      if _O2 and _O0 >= 0 and _O0 < (tonumber(_O2.Length) or 0) then
        return _O2[_O0]
      end
      return nil
    end)
    return _O3 and _O4 or nil
  end
  local function _O5(_O6, _O7)
    if not _O7 then
      return false
    end
    local _Oe, _Of = pcall(function ()
      local _O8, _O9 = pcall(function ()
        return _O7:GetSkillLevel()
      end)
      if _O8 and tonumber(_O9) and tonumber(_O9) <= 0 then
        return false
      end
      local _Oa, _Ob = pcall(function ()
        return _O7:IsEnableSkillSlot()
      end)
      if _Oa and _Ob == false then
        return false
      end
      if _Lu(_O7, 'IsEnergyEnough') == false then
        return false
      end
      local _Oc = _Lu(_O7, 'IsCDReady')
      if _Oc == false then
        return false
      end
      local _Od = _M8(_Lu(_O7, 'CurSkillCD'))
      if _Od ~= nil then
        return _Od <= 0
      end
      return _Oc == true
    end)
    return _Oe and _Of == true
  end
  local function _Og(_Oh)
    if not _Oh then
      return 0
    end
    local _Oi, _Oj = pcall(function ()
      return _Oh:GetCurSkillID()
    end)
    local _Ok = _Oi and _M8(_Oj) or nil
    if _Ok and _Ok > 0 then
      return _Ok
    end
    _Ok = _M8(_Lu(_Oh, 'CurSkillID'))
    if _Ok and _Ok > 0 then
      return _Ok
    end
    local _Ol = _Lu(_Oh, 'RealSkillObj') or _Lu(_Oh, 'NextSkillObj') or _Lu(_Oh, 'SkillObj')
    if _Ol then
      local _Om = _M8(_Lu(_Ol, 'SkillID'))
      if _Om and _Om > 0 then
        return _Om
      end
    end
    return 0
  end
  local function _On(_Oo, _Op, _Oq, _Or, _Os, _Ot, _Ou, _Ov, _Ow)
    local _Ox = _NZ(_Oo, _Op)
    if not _Ox then
      return false
    end
    local _Oy = _Lu(_Oo, 'SkillControl')
    local _Oz = _MY()
    local _OA = _N9(_Oz, _Ox, _Oy)
    local _OB = _Lu(_Ox, 'skillIndicator')
    local _OC = _OB and _Lu(_OB, 'useSkillDirection') or nil
    local _OD = _OB and _Lu(_OB, 'useSkillPosition') or nil
    if _OB and _Ot and _Ov and _Oq and _Os then
      local _OE, _OF = _Ot - _Oq, _Ov - _Os
      local _OG = _KR(_OE * _OE + _OF * _OF)
      if _OG > 0.15 then
        pcall(function ()
          _OB.useSkillDirection = _LZ(_OE / _OG, 0, _OF / _OG)
        end)
      end
      pcall(function ()
        _OB.useSkillPosition = _LZ(_Ot, _Ou or _Or or 0, _Ov)
      end)
      if _Ow then
        pcall(function ()
          _OB:SetUseSkillTarget(_Ow)
        end)
      end
    end
    local _OH = false
    local _OI = _KY.slotEnum and _KY.slotEnum[_Op] or nil
    if _OA and _OA.reqUseSlot and _Oz and _OI then
      _OH = pcall(function ()
        _OA.args1:SetValue(_OI, 0)
        _OA.reqUseSlot:Invoke(_Oz, _OA.defaultFlags, nil, _OA.args1, nil)
      end)
    end
    if not _OH then
      local _OJ, _OK = pcall(function ()
        return _Ox:RequestUseSkill()
      end)
      if _OJ and _OK ~= false then
        _OH = true
      end
    end
    if (not _OH) and _OA and _OA.reqUseSkill then
      _OH = pcall(function ()
        _OA.reqUseSkill:Invoke(_Ox, _OA.defaultFlags, nil, _OA.args0, nil)
      end)
    end
    if (not _OH) and _OA and _OA.sendUseSkillDir then
      _OH = pcall(function ()
        _OA.sendUseSkillDir:Invoke(_Ox, _OA.defaultFlags, nil, _OA.args0, nil)
      end)
    end
    if (not _OH) and _OA and _OA.ctrlReqSlot and _Oy and _OI then
      _OH = pcall(function ()
        _OA.args1:SetValue(_OI, 0)
        _OA.ctrlReqSlot:Invoke(_Oy, _OA.defaultFlags, nil, _OA.args1, nil)
      end)
    end
    if (not _OH) and _OA and _OA.sendUseSkill then
      _OH = pcall(function ()
        _OA.sendUseSkill:Invoke(_Ox, _OA.defaultFlags, nil, _OA.args0, nil)
      end)
    end
    if _OB and _OC ~= nil then
      pcall(function ()
        _OB.useSkillDirection = _OC
      end)
    end
    if _OB and _OD ~= nil then
      pcall(function ()
        _OB.useSkillPosition = _OD
      end)
    end
    return _OH
  end
  local function _OL(_OM, _ON)
    local _OO = _MY()
    if not _OO then
      return false
    end
    local _OP = _ON or 0
    local _OQ = pcall(function ()
      _OO:SendUseCommonAttack(_OM, _OP)
    end)
    if _OQ then
      return true
    end
    local _OR = _KY.ref
    if _OR and _OR.sendAttack then
      return pcall(function ()
        _OR.args2:SetValue(CS.System.Convert.ToSByte(_OM), 0)
        _OR.args2:SetValue(CS.System.Convert.ToUInt32(_OP), 1)
        _OR.sendAttack:Invoke(_OO, _OR.defaultFlags, nil, _OR.args2, nil)
      end)
    end
    return false
  end
  local function _OS(_OT)
    if not _OT then
      return true
    end
    local _OU, _OV = pcall(function ()
      return _OT:IsHostCamp()
    end)
    if _OU and type(_OV) == 'boolean' then
      return _OV
    end
    local _OW = _Lu(_OT, 'IsHostCamp')
    if type(_OW) == 'boolean' then
      return _OW
    end
    return false
  end
  local function _OX(_OY, _OZ, _O_)
    local _P0 = {}
    local _P1 = _O_ * _O_
    local _P2 = _Lu(_Lu(CS, 'Kyrios'), 'KyriosFramework')
    local _P3 = _P2 and _Lu(_P2, 'actorManager') or nil
    local _P4 = _P2 and _Lu(_P2, 'hostLogic') or nil
    local _P5 = nil
    if _P3 then
      local _P6 = _P4 and _Lu(_P4, 'enemyCamp') or nil
      local _P7, _P8 = pcall(function ()
        if _P6 ~= nil and _P3.GetCampHeroActors then
          return _P3:GetCampHeroActors(_P6)
        end
        return _P3.HeroActors
      end)
      _P5 = (_P7 and _P8) or _Lu(_P3, 'HeroActors')
    end
    if _P5 then
      local _P9 = tonumber(_Lu(_P5, 'Count')) or 0
      for _Pa = 0, _KV(_P9, 20) - 1 do
        local _Pb = _LF(_P5[_Pa])
        if _Pb and _Pb ~= _KY.hostActor and _Lu(_Pb, 'isRecycled') ~= true and not _OS(_Pb) then
          local _Pc = _Lu(_Pb, 'ActorControl')
          local _Pd = (_Pc and _Lu(_Pc, 'IsDeadState') == true)
          if not _Pd then
            local _Pe = _Lu(_Pb, 'ValueComponent')
            local _Pf = _Pe and (_M8(_Lu(_Pe, 'actorHp')) or 0) or 0
            if _Pf > 0 then
              local _Pg, _Ph, _Pi = _NA(_Pb)
              if _Pg and _Pi then
                local _Pj, _Pk = _Pg - _OY, _Pi - _OZ
                local _Pl = _Pj * _Pj + _Pk * _Pk
                if _Pl <= _P1 then
                  local _Pm = _Pe and (_M8(_Lu(_Pe, 'actorHpTotal')) or _Pf) or _Pf
                  if _Pm < _Pf then
                    _Pm = _Pf
                  end
                  _P0[#_P0 + 1] = {
                    actor = _Pb,
                    vc = _Pe,
                    objId = tonumber(_Lu(_Pb, 'ObjID')) or 0,
                    hp = _Pf,
                    maxHp = _Pm,
                    mdef = _Pe and (_M8(_Lu(_Pe, 'actorMgcDefPTTotal')) or 0) or 0,
                    x = _Pg,
                    y = _Ph or 0,
                    z = _Pi,
                    dist = _KR(_Pl),
                  }
                end
              end
            end
          end
        end
      end
    end
    return _P0
  end
  local function _Pn()
    if _KY.rangeShown and _KY.rangeSegs then
      for _Po = 1, #_KY.rangeSegs do
        if _LR(_KY.rangeSegs[_Po].go) then
          _KY.rangeSegs[_Po].go:SetActive(false)
        end
      end
      if _KY.rangeLbl and _LR(_KY.rangeLbl.go) then
        _KY.rangeLbl.go:SetActive(false)
      end
      _KY.rangeShown = false
    end
    if _KY.elandShown then
      if _KY.elandSegs then
        for _Pp = 1, #_KY.elandSegs do
          if _LR(_KY.elandSegs[_Pp].go) then
            _KY.elandSegs[_Pp].go:SetActive(false)
          end
        end
      end
      if _KY.elandOrbitSegs then
        for _Pq = 1, #_KY.elandOrbitSegs do
          if _LR(_KY.elandOrbitSegs[_Pq].go) then
            _KY.elandOrbitSegs[_Pq].go:SetActive(false)
          end
        end
      end
      if _KY.elandDot and _LR(_KY.elandDot.go) then
        _KY.elandDot.go:SetActive(false)
      end
      if _KY.elandLbl and _LR(_KY.elandLbl.go) then
        _KY.elandLbl.go:SetActive(false)
      end
      _KY.elandShown = false
    end
    if _KY.hayateBadgeShown and _KY.hayateBadgeGo and _LR(_KY.hayateBadgeGo) then
      _KY.hayateBadgeGo:SetActive(false)
      _KY.hayateBadgeShown = false
    end
    if _KY.lorionShown and _KY.lorionSegs then
      for _Pr = 1, #_KY.lorionSegs do
        if _LR(_KY.lorionSegs[_Pr].go) then
          _KY.lorionSegs[_Pr].go:SetActive(false)
        end
      end
      if _KY.lorionLbl and _LR(_KY.lorionLbl.go) then
        _KY.lorionLbl.go:SetActive(false)
      end
      _KY.lorionShown = false
    end
    if _KY.bijanLineShown and _KY.bijanLine and _LR(_KY.bijanLine.go) then
      _KY.bijanLine.go:SetActive(false)
      _KY.bijanLineShown = false
    end
    if _KY.aimLineShown and _KY.aimLine and _LR(_KY.aimLine.go) then
      _KY.aimLine.go:SetActive(false)
      _KY.aimLineShown = false
    end
  end
  local function _Ps()
    local _Pt = _Lu(_Lu(_Lu(_Lu(CS, 'Assets'), 'Scripts'), 'GameLogic'), 'GameInput')
    return _Pt and _Lu(_Pt, 'instance') or nil
  end
  local function _Pu(_Pv, _Pw, _Px)
    local _Py = _Ps()
    if not _Py then
      return false
    end
    if (_Px - _KY.camBasisAt) >= 0.5 or _KY.camBasisAt <= 0 then
      pcall(function ()
        local _Pz = _KN.Vector2(0, 0)
        local _PA = _Py:CalcDirectionByTouchPosition(_Pz, _KN.Vector2(1, 0))
        local _PB = _Py:CalcDirectionByTouchPosition(_Pz, _KN.Vector2(0, 1))
        local _PC, _PD = tonumber(_PA.x) or 0, tonumber(_PA.z) or 0
        local _PE, _PF = tonumber(_PB.x) or 0, tonumber(_PB.z) or 0
        local _PG = _PC * _PF - _PD * _PE
        if _KS(_PG) > 1e-3 then
          _KY.camUx, _KY.camUz, _KY.camVx, _KY.camVz, _KY.camDet = _PC, _PD, _PE, _PF, _PG
          _KY.camBasisAt = _Px
        end
      end)
    end
    local _PH = _KY.camDet
    if _KS(_PH) <= 1e-3 then
      return false
    end
    local _PI = (_Pv * _KY.camVz - _Pw * _KY.camVx) / _PH
    local _PJ = (_KY.camUx * _Pw - _KY.camUz * _Pv) / _PH
    local _PK = _KR(_PI * _PI + _PJ * _PJ)
    if _PK < 1e-5 or _PK ~= _PK then
      return false
    end
    _PI, _PJ = _PI / _PK, _PJ / _PK
    return pcall(function ()
      _Py:SendMoveDirection(_KN.Vector2(0, 0), _KN.Vector2(_PI, _PJ))
    end)
  end
  local function _PL()
    local _PM = _Ps()
    if _PM then
      pcall(function ()
        _PM:SendStopMove(nil, true)
      end)
    end
  end
  local function _PN(_PO, _PP)
    local _PQ, _PR = 0, false
    local _PS = _Mz(_PP)
    local _PT = _PS and _Lu(_PS, 'gameActorMgr') or nil
    if not (_PT and _PO and _PO > 0) then
      return 0, false
    end
    pcall(function ()
      local _PU = _PT:GetActor(_PO)
      local _PV = _LF(_PU)
      if not _PV then
        return
      end
      local _PW = _Lu(_PV, 'BuffHolderComp')
      if not _PW then
        return
      end
      if _PW.GetShieldValue then
        for _PX, _PY in ipairs({ 0, 1, 2 }) do
          local _PZ, _P_ = pcall(function ()
            return _PW:GetShieldValue(_PY)
          end)
          if _PZ and tonumber(_P_) and tonumber(_P_) > 0 then
            _PQ = _PQ + tonumber(_P_)
          end
        end
      end
      if _PW.BuffImmuneDamage then
        local _Q0, _Q1 = pcall(function ()
          return _PW:BuffImmuneDamage(1, _KY.hostLogicActor)
        end)
        if _Q0 and _Q1 == true then
          _PR = true
        end
      end
    end)
    return _PQ, _PR
  end
  local function _Q2(_Q3, _Q4, _Q5)
    if not _Q4 then
      return false
    end
    if _Lu(_Q4, 'IsCharging') == true then
      return true
    end
    local _Q6 = _Lu(_Q3, 'SkillControl')
    if _Q6 and _Q6.IsThisSlotCharging then
      local _Q7, _Q8 = pcall(function ()
        return _Q6:IsThisSlotCharging(_Q5)
      end)
      if _Q7 and _Q8 == true then
        return true
      end
    end
    return false
  end
  local function _Q9(_Qa, _Qb, _Qc, _Qd, _Qe, _Qf, _Qg, _Qh)
    local _Qi = _Lu(_Qa, 'skillIndicator')
    if not (_Qi and _Qe and _Qg) then
      return false
    end
    local _Qj, _Qk = _Qe - _Qb, _Qg - _Qd
    local _Ql = _KR(_Qj * _Qj + _Qk * _Qk)
    if _Ql <= 0.15 then
      return false
    end
    pcall(function ()
      _Qi.useSkillDirection = _LZ(_Qj / _Ql, 0, _Qk / _Ql)
    end)
    pcall(function ()
      _Qi.useSkillPosition = _LZ(_Qe, _Qf or _Qc or 0, _Qg)
    end)
    if _Qh then
      pcall(function ()
        _Qi:SetUseSkillTarget(_Qh)
      end)
    end
    return true
  end
  local function _Qm()
    local _Qn = nil
    local _Qo = _ap
    if _Qo and _Qo._ctxCam and _LR(_Qo._ctxCam) then
      _Qn = _Qo._ctxCam
    elseif _KY._ovCam and _LR(_KY._ovCam) then
      _Qn = _KY._ovCam
    else
      local _Qp, _Qq = pcall(function ()
        return _KN.Camera.main
      end)
      if _Qp and _Qq and _LR(_Qq) then
        _Qn = _Qq
        _KY._ovCam = _Qq
      end
    end
    local _Qr = nil
    local _Qs = 1.0
    local _Qt = nil
    if _at.v7OverlayRoot and _LR(_at.v7OverlayRoot) then
      _Qr = _at.v7OverlayRoot
      local _Qu = _at.v7MenuCanvas
      local _Qv = _Qu and tonumber(_Lu(_Qu, 'scaleFactor')) or 1.0
      if _Qv and _Qv > 0.05 then
        _Qs = 1.0 / _Qv
      end
      _Qt = _at.v7Font
    elseif _Qo and _Qo.root and _LR(_Qo.root) then
      _Qr = _Qo.root
      _Qs = 1.0 / (_Qo.scale or 1.0)
      _Qt = _Qo.font
    end
    return _Qn, _Qr, _Qs, _Qt
  end
  local function _Qw(_Qx, _Qy, _Qz, _QA, _QB, _QC)
    local _QD = {}
    for _QE = 1, _QA do
      local _QF = _KN.GameObject(_Qz .. '_' .. _QE, typeof(_KN.RectTransform))
      _QF.layer = 5
      _QF.transform:SetParent(_Qx.transform, false)
      local _QG = _QF:GetComponent(typeof(_KN.RectTransform))
      _QG.anchorMin, _QG.anchorMax = _LV(0, 0), _LV(0, 0)
      _QG.pivot = _LV(0.5, 0.5)
      local _QH = _QF:AddComponent(typeof(_KO.Image))
      _QH.color = _QB
      _QH.raycastTarget = false
      _QF:SetActive(false)
      _QD[_QE] = { go = _QF, rt = _QG, img = _QH }
    end
    if _QC then
      return _QD, nil
    end
    local _QI = _KN.GameObject(_Qz .. '_Lbl', typeof(_KN.RectTransform))
    _QI.layer = 5
    _QI.transform:SetParent(_Qx.transform, false)
    local _QJ = _QI:GetComponent(typeof(_KN.RectTransform))
    _QJ.anchorMin, _QJ.anchorMax = _LV(0, 0), _LV(0, 0)
    _QJ.pivot = _LV(0.5, 0.5)
    _QJ.sizeDelta = _LV(124, 20)
    local _QK = _QI:AddComponent(typeof(_KO.Text))
    if _Qy and _LR(_Qy) then
      _QK.font = _Qy
    end
    _QK.fontSize = 11
    _QK.fontStyle = _KN.FontStyle.Bold
    _QK.alignment = _KN.TextAnchor.MiddleCenter
    _QK.color = _QB
    _QK.raycastTarget = false
    _QI:SetActive(false)
    return _QD, { go = _QI, rt = _QJ, txt = _QK }
  end
  local function _QL(_QM, _QN, _QO, _QP, _QQ, _QR, _QS, _QT, _QU, _QV)
    local _QW = #_QM
    local _QX = _KY._ptsX or {}
    _KY._ptsX = _QX
    local _QY = _KY._ptsY or {}
    _KY._ptsY = _QY
    for _QZ = 1, _QW do
      _QX[_QZ], _QY[_QZ] = nil, nil
    end
    local _Q_ = 0
    for _R0 = 1, _QW do
      local _R1 = (_R0 - 1) * (_KX / _QW)
      local _R2 = _QQ + _QT * _KQ(_R1)
      local _R3 = _QS + _QT * _KP(_R1)
      local _R4, _R5 = pcall(function ()
        return _QO:WorldToScreenPoint(_LZ(_R2, _QR, _R3))
      end)
      if _R4 and _R5 and _R5.z > 0.1 then
        _QX[_R0], _QY[_R0] = _R5.x * _QP, _R5.y * _QP
        _Q_ = _Q_ + 1
      end
    end
    if _Q_ < 4 then
      for _R6 = 1, _QW do
        _QM[_R6].go:SetActive(false)
      end
      if _QN then
        _QN.go:SetActive(false)
      end
      return false
    end
    for _R7 = 1, _QW do
      local _R8 = (_R7 % _QW) + 1
      local _R9, _Ra, _Rb, _Rc = _QX[_R7], _QY[_R7], _QX[_R8], _QY[_R8]
      local _Rd = _QM[_R7]
      if _R9 and _Rb then
        local _Re, _Rf = _Rb - _R9, _Rc - _Ra
        local _Rg = _KR(_Re * _Re + _Rf * _Rf)
        if _Rg >= 1 and _Rg <= 800 then
          _Rd.rt.anchoredPosition = _LV((_R9 + _Rb) * 0.5, (_Ra + _Rc) * 0.5)
          _Rd.rt.sizeDelta = _LV(_Rg + 1.5, _QU)
          _Rd.rt.localEulerAngles = _LZ(0, 0, _KW(_Rf, _Re) * 57.2957795)
          if not _Rd.go.activeSelf then
            _Rd.go:SetActive(true)
          end
        else
          if _Rd.go.activeSelf then
            _Rd.go:SetActive(false)
          end
        end
      else
        if _Rd.go.activeSelf then
          _Rd.go:SetActive(false)
        end
      end
    end
    if _QN and _QV then
      local _Rh, _Ri = pcall(function ()
        return _QO:WorldToScreenPoint(_LZ(_QQ, _QR + 0.4, _QS + _QT))
      end)
      if _Rh and _Ri and _Ri.z > 0.1 then
        _QN.rt.anchoredPosition = _LV(_Ri.x * _QP, _Ri.y * _QP)
        if _QN.txt.text ~= _QV then
          _QN.txt.text = _QV
        end
        if not _QN.go.activeSelf then
          _QN.go:SetActive(true)
        end
      elseif _QN.go.activeSelf then
        _QN.go:SetActive(false)
      end
    end
    return true
  end
  -- ==========================================================================
  -- AUTO TƯỚNG: HAYATE (Tự bật Bổ Trợ khi Ulti + Badge Nội Năng)
  -- ==========================================================================
  local function _Rj(_Rk, _Rl, _Rm, _Rn, _Ro)
    local _Rp = _Lu(_Rk, 'ValueComponent')
    local _Rq = _Rp and _M8(_Lu(_Rp, 'actorEp')) or 0
    local _Rr = _Rp and _M8(_Lu(_Rp, 'actorEpTotal')) or 200
    if _Rr <= 0 then
      _Rr = 200
    end
    local _Rs = _NZ(_Rk, 3)
    local _Rt = _O5(_Rk, _Rs)
    local _Ru = _KY.prevSlotCd[3]
    _KY.prevSlotCd[3] = _Rt
    if _Ru == true and not _Rt then
      _KY.hayateUltAt = _Ro
      _KY.hayateTalentSent = false
    end
    if _KY.hayateUltAt > 0 and not _KY.hayateTalentSent and (_Ro - _KY.hayateUltAt) <= 1.2 then
      if (_Ro - _KY.hayateUltAt) >= 0.04 then
        local _Rv = _OX(_Rl, _Rn, 6.8)
        if #_Rv > 0 then
          local _Rw = _NZ(_Rk, 5)
          if _O5(_Rk, _Rw) then
            local _Rx = _Og(_Rw)
            if _Rx ~= 80104 and _Rx ~= 80116 and _Rx ~= 80102 then
              if _On(_Rk, 5, _Rl, _Rm, _Rn, _Rv[1].x, _Rv[1].y, _Rv[1].z, _Rv[1].actor) then
                _KY.hayateTalentSent = true
                _KY.nextActionAt = _Ro + 0.40
                _KY.status = 'Hayate: Đã tự bật Bổ Trợ khi Ulti!'
              end
            end
          end
        end
      end
    end
    local _Ry, _Rz, _RA, _RB = _Qm()
    if _Rz and _LR(_Rz) then
      if not _KY.hayateBadgeGo or not _LR(_KY.hayateBadgeGo) then
        local _RC = _KN.GameObject('V7_HayateEp', typeof(_KN.RectTransform))
        _RC.layer = 5
        _RC.transform:SetParent(_Rz.transform, false)
        local _RD = _RC:GetComponent(typeof(_KN.RectTransform))
        _RD.anchorMin, _RD.anchorMax = _LV(0.5, 0), _LV(0.5, 0)
        _RD.pivot = _LV(0.5, 0.5)
        _RD.anchoredPosition = _LV(0, 128)
        _RD.sizeDelta = _LV(154, 24)
        local _RE = _RC:AddComponent(typeof(_KO.Image))
        _RE.color = _KN.Color(0.06, 0.08, 0.12, 0.84)
        _RE.raycastTarget = false
        local _RF = _KN.GameObject('Txt', typeof(_KN.RectTransform))
        _RF.layer = 5
        _RF.transform:SetParent(_RC.transform, false)
        local _RG = _RF:GetComponent(typeof(_KN.RectTransform))
        _RG.anchorMin, _RG.anchorMax = _LV(0, 0), _LV(1, 1)
        _RG.offsetMin, _RG.offsetMax = _LV(0, 0), _LV(0, 0)
        local _RH = _RF:AddComponent(typeof(_KO.Text))
        if _RB and _LR(_RB) then
          _RH.font = _RB
        end
        _RH.fontSize = 11
        _RH.fontStyle = _KN.FontStyle.Bold
        _RH.alignment = _KN.TextAnchor.MiddleCenter
        _RH.raycastTarget = false
        _KY.hayateBadgeGo, _KY.hayateBadgeTxt, _KY.hayateBadgeBg = _RC, _RH, _RE
      end
      local _RI = (_Rq >= 110)
      local _RJ = _RI and string.format('NỘI NĂNG: %d/%d ✓', _KT(_Rq), _KT(_Rr)) or string.format('THIẾU NỘI NĂNG: %d/110', _KT(_Rq))
      if _KY.hayateBadgeTxt.text ~= _RJ then
        _KY.hayateBadgeTxt.text = _RJ
      end
      if _KY.hayateBadgeOk ~= _RI then
        _KY.hayateBadgeOk = _RI
        if not _KY.colHayOk then
          _KY.colHayOk = _KN.Color(0.28, 0.96, 0.58, 1)
          _KY.colHayLow = _KN.Color(1.0, 0.36, 0.36, 1)
        end
        _KY.hayateBadgeTxt.color = _RI and _KY.colHayOk or _KY.colHayLow
      end
      if not _KY.hayateBadgeGo.activeSelf then
        _KY.hayateBadgeGo:SetActive(true)
      end
      _KY.hayateBadgeShown = true
    end
    if not _KY.hayateTalentSent then
      _KY.status = string.format('Hayate: Nội năng %d/%d', _KT(_Rq), _KT(_Rr))
    end
  end
  -- ==========================================================================
  -- AUTO TƯỚNG: THORNE (Tự nạp đạn theo Preset)
  -- ==========================================================================
  local function _RK(_RL, _RM, _RN, _RO, _RP)
    if _RP < _KY.thorneNextAt then
      return
    end
    local _RQ = _NZ(_RL, 1)
    if not _O5(_RL, _RQ) then
      _KY.status = 'Thorne: chờ hồi S1'
      return
    end
    local _RR = _KY.hostLogicActor
    local _RS = _RR and _Lu(_RR, 'BuffHolderComp') or nil
    local _RT = 0
    if _RS then
      pcall(function ()
        local _RU = _RS.SpawnedBuffList
        local _RV = _RU and tonumber(_RU.Count) or 0
        for _RW = 0, _KV(_RV - 1, 32) do
          local _RX = _RU[_RW]
          local _RY = _RX and _RX.cfgData and tonumber(_RX.cfgData.iCfgID) or 0
          if (_RY >= 532100 and _RY <= 532199) or (_RY >= 532000 and _RY <= 532099) then
            local _RZ = tonumber(_Lu(_RX, 'overlayCount')) or 1
            _RT = _RT + _KU(1, _RZ)
          end
        end
      end)
    end
    if _RT < 3 then
      local _R_ = (_at.v7cfg and tonumber(_at.v7cfg.thornePreset)) or 1
      local _S0 = _Lt[_R_] or _Lt[1]
      if not _KY.thorneSlots or #_KY.thorneSlots < 3 then
        local _S1 = {}
        for _S2 = 7, 15 do
          local _S3 = _NZ(_RL, _S2)
          local _S4 = _Og(_S3)
          if _S4 > 0 and _KT(_S4 / 100) == _L1 then
            _S1[#_S1 + 1] = _S2
          end
        end
        if #_S1 >= 3 then
          _KY.thorneSlots = _S1
        end
      end
      local _S5 = _KV(3, _RT + 1)
      local _S6 = (_S0.seq and _S0.seq[_S5]) or 1
      local _S7 = _KY.thorneSlots and _KY.thorneSlots[_S6] or nil
      local _S8 = false
      if _S7 then
        local _S9 = _NZ(_RL, _S7)
        if _O5(_RL, _S9) then
          _S8 = _On(_RL, _S7, _RM, _RN, _RO)
        end
      end
      if not _S8 then
        _S8 = _On(_RL, 1, _RM, _RN, _RO)
      end
      if _S8 then
        _KY.thorneIdx = (_KY.thorneIdx % 3) + 1
        _KY.thorneNextAt = _RP + 0.40 + _LL()
        _KY.status = string.format('Thorne: Nạp %s (%d/3)', _S0.label, _KV(_RT + 1, 3))
      end
    else
      _KY.status = 'Thorne: Đủ 3 đạn'
    end
  end
  -- ==========================================================================
  -- HỖ TRỢ CHUỖI COMBO KỸ NĂNG (Dùng chung cho Veera & Kriknak)
  -- ==========================================================================
  local function _Sa(_Sb, _Sc, _Sd, _Se, _Sf, _Sg, _Sh, _Si, _Sj, _Sk)
    local _Sl = _NZ(_Sb, _Sc)
    if not _Sl then
      _KY.comboWaitConfirmSlot = nil
      _KY.comboStepDeadline = nil
      _KY.comboStep = _KY.comboStep + 1
      _KY.comboNextAt = _Sg + 0.02
      return
    end
    if not _KY.comboStepDeadline then
      _KY.comboStepDeadline = _Sg + (_Si or 0.38)
    end
    if _O5(_Sb, _Sl) then
      if _KY.comboWaitConfirmSlot == _Sc and _Sg >= _KY.comboStepDeadline then
        _KY.comboWaitConfirmSlot = nil
        _KY.comboStepDeadline = nil
        _KY.comboStep = _KY.comboStep + 1
        _KY.comboNextAt = _Sg + 0.03
      else
        _On(_Sb, _Sc, _Sd, _Se, _Sf, _KY.comboTx, _KY.comboTy, _KY.comboTz, _Sh)
        _KY.comboWaitConfirmSlot = _Sc
        _KY.comboNextAt = _Sg + (_Sj or 0.045)
      end
    else
      local _Sm, _Sn = pcall(function ()
        return _Sl:GetSkillLevel()
      end)
      local _So = (_Sm and tonumber(_Sn) and tonumber(_Sn) <= 0)
      if _KY.comboWaitConfirmSlot == _Sc then
        _KY.comboWaitConfirmSlot = nil
        _KY.comboStepDeadline = nil
        _KY.comboStep = _KY.comboStep + 1
        _KY.comboNextAt = _Sg + (_Sk or 0.04) + _LL()
      elseif _So or _Sg >= _KY.comboStepDeadline then
        _KY.comboWaitConfirmSlot = nil
        _KY.comboStepDeadline = nil
        _KY.comboStep = _KY.comboStep + 1
        _KY.comboNextAt = _Sg + 0.03
      end
    end
  end
  -- ==========================================================================
  -- AUTO TƯỚNG: VEERA (Tự dồn combo 2-3-1)
  -- ==========================================================================
  local function _Sp(_Sq, _Sr, _Ss, _St, _Su)
    if _KY.comboQueue and _KY.comboStep <= #_KY.comboQueue then
      if _Su >= _KY.comboNextAt then
        local _Sv = _KY.comboTargetActor
        if (not _Sv) or _Lu(_Sv, 'isRecycled') == true then
          _KY.comboQueue = nil
          _KY.comboTargetActor = nil
          _KY.comboWaitConfirmSlot = nil
          _KY.comboStepDeadline = nil
          return
        end
        local _Sw, _Sx = _Lu(_Sv, 'ActorControl'), _Lu(_Sv, 'ValueComponent')
        if (_Sw and _Lu(_Sw, 'IsDeadState') == true) or (_Sx and (_M8(_Lu(_Sx, 'actorHp')) or 1) <= 0) then
          _KY.comboQueue = nil
          _KY.comboTargetActor = nil
          _KY.comboWaitConfirmSlot = nil
          _KY.comboStepDeadline = nil
          return
        end
        local _Sy, _Sz, _SA = _NA(_Sv)
        if _Sy and _SA then
          _KY.comboTx, _KY.comboTy, _KY.comboTz = _Sy, _Sz or _KY.comboTy, _SA
        end
        _Sa(_Sq, _KY.comboQueue[_KY.comboStep], _Sr, _Ss, _St, _Su, _Sv, 0.38, 0.045, 0.04)
        if _KY.comboStep > #_KY.comboQueue then
          _KY.comboQueue = nil
          _KY.comboTargetActor = nil
          _KY.comboWaitConfirmSlot = nil
          _KY.comboStepDeadline = nil
          _KY.nextActionAt = _Su + 0.45
          _KY.status = 'Veera: Xong combo 2-3-1'
        end
      end
      return
    end
    local _SB, _SC = _NZ(_Sq, 2), _NZ(_Sq, 3)
    if not (_O5(_Sq, _SB) and _O5(_Sq, _SC)) then
      _KY.status = 'Veera: chờ hồi S2/S3'
      return
    end
    local _SD = _OX(_Sr, _St, 7.2)
    if #_SD > 0 then
      local _SE = _SD[1]
      for _SF = 2, #_SD do
        if _SD[_SF].hp < _SE.hp then
          _SE = _SD[_SF]
        end
      end
      _KY.comboQueue = { 2, 3, 1 }
      _KY.comboStep = 1
      _KY.comboNextAt = _Su
      _KY.comboWaitConfirmSlot = nil
      _KY.comboStepDeadline = nil
      _KY.comboTargetId = _SE.objId
      _KY.comboTargetActor = _SE.actor
      _KY.comboTx, _KY.comboTy, _KY.comboTz = _SE.x, _SE.y, _SE.z
      _KY.status = 'Veera: Dồn combo 2-3-1!'
    else
      _KY.status = 'Veera: Sẵn sàng (chờ địch <7.2m)'
    end
  end
  -- ==========================================================================
  -- AUTO TƯỚNG: WUKONG / NGỘ KHÔNG (Nối đòn đánh cường hóa sau khi tung chiêu)
  -- ==========================================================================
  local function _SG(_SH, _SI, _SJ, _SK, _SL)
    local _SM = false
    for _SN, _SO in ipairs({ 1, 2, 3 }) do
      local _SP = _NZ(_SH, _SO)
      local _SQ = _O5(_SH, _SP)
      local _SR = _KY.prevSlotCd[_SO]
      _KY.prevSlotCd[_SO] = _SQ
      if _SR == true and not _SQ then
        _SM = true
      end
    end
    if _SM then
      local _SS = _OX(_SI, _SK, 5.8)
      if #_SS > 0 then
        local _ST = _SS[1]
        for _SU = 2, #_SS do
          if _SS[_SU].dist < _ST.dist then
            _ST = _SS[_SU]
          end
        end
        if _OL(1, _ST.objId) then
          _KY.aaReleaseAt = _SL + 0.05
          _KY.nextActionAt = _SL + 0.14 + _LL()
          _KY.status = 'Ngộ Không: Đập nội tại cường hóa!'
        end
      end
    else
      _KY.status = 'Ngộ Không: Sẵn sàng nối đòn cường hóa'
    end
  end
  -- ==========================================================================
  -- AUTO TƯỚNG: KRIKNAK (Combo S1-AA-S2-AA sau khi đáp Ulti)
  -- ==========================================================================
  local function _SV(_SW, _SX, _SY, _SZ, _S_)
    if _KY.comboQueue and _KY.comboStep <= #_KY.comboQueue then
      if _S_ >= _KY.comboNextAt then
        local _T0 = _KY.comboTargetActor
        if (not _T0) or _Lu(_T0, 'isRecycled') == true then
          _KY.comboQueue = nil
          _KY.comboTargetActor = nil
          _KY.comboWaitConfirmSlot = nil
          _KY.comboStepDeadline = nil
          return
        end
        local _T1, _T2 = _Lu(_T0, 'ActorControl'), _Lu(_T0, 'ValueComponent')
        if (_T1 and _Lu(_T1, 'IsDeadState') == true) or (_T2 and (_M8(_Lu(_T2, 'actorHp')) or 1) <= 0) then
          _KY.comboQueue = nil
          _KY.comboTargetActor = nil
          _KY.comboWaitConfirmSlot = nil
          _KY.comboStepDeadline = nil
          return
        end
        local _T3, _T4, _T5 = _NA(_T0)
        if _T3 and _T5 then
          _KY.comboTx, _KY.comboTy, _KY.comboTz = _T3, _T4 or _KY.comboTy, _T5
        end
        local _T6 = _KY.comboQueue[_KY.comboStep]
        if _T6 == 0 then
          if _OL(1, _KY.comboTargetId) then
            _KY.aaReleaseAt = _S_ + 0.05
          end
          _KY.comboWaitConfirmSlot = nil
          _KY.comboStepDeadline = nil
          _KY.comboStep = _KY.comboStep + 1
          _KY.comboNextAt = _S_ + 0.10 + _LL()
        else
          _Sa(_SW, _T6, _SX, _SY, _SZ, _S_, _T0, 0.42, 0.045, 0.04)
        end
        if _KY.comboStep > #_KY.comboQueue then
          _KY.comboQueue = nil
          _KY.comboTargetActor = nil
          _KY.comboWaitConfirmSlot = nil
          _KY.comboStepDeadline = nil
          _KY.nextActionAt = _S_ + 0.45
          _KY.status = 'Kriknak: Xong combo S1-AA-S2-AA'
        end
      end
      return
    end
    local _T7 = _NZ(_SW, 3)
    local _T8 = _O5(_SW, _T7)
    local _T9 = _M8(_Lu(_T7, 'CurSkillCD')) or 0
    local _Ta = _KY.prevSlotCd[3]
    _KY.prevSlotCd[3] = _T8
    if _Ta == true and not _T8 and _T9 > 1000 then
      _KY.krikDiveUntil = _S_ + 0.75
    end
    if _KY.krikDiveUntil then
      if _S_ <= _KY.krikDiveUntil then
        local _Tb = _OX(_SX, _SZ, 7.6)
        if #_Tb > 0 then
          local _Tc = _Tb[1]
          for _Td = 2, #_Tb do
            if _Tb[_Td].hp < _Tc.hp then
              _Tc = _Tb[_Td]
            end
          end
          _KY.krikDiveUntil = nil
          _KY.comboQueue = { 1, 0, 2, 0 }
          _KY.comboStep = 1
          _KY.comboNextAt = _S_ + 0.12
          _KY.comboWaitConfirmSlot = nil
          _KY.comboStepDeadline = nil
          _KY.comboTargetId = _Tc.objId
          _KY.comboTargetActor = _Tc.actor
          _KY.comboTx, _KY.comboTy, _KY.comboTz = _Tc.x, _Tc.y, _Tc.z
          _KY.status = 'Kriknak: Dồn S1-AA-S2-AA!'
          return
        end
        _KY.status = 'Kriknak: Đang đáp Ulti...'
        return
      else
        _KY.krikDiveUntil = nil
      end
    end
    _KY.status = 'Kriknak: Sẵn sàng (chờ đáp Ulti)'
  end
  local function _Te(_Tf, _Tg, _Th, _Ti, _Tj, _Tk)
    local _Tn, _To = pcall(function ()
      local _Tl = _LZ(_Tf, _Tg + 0.6, _Th)
      local _Tm = _M3(_Tf + _Ti * _Tk, _Tg + 0.6, _Th + _Tj * _Tk)
      return _KN.Physics.Linecast(_Tl, _Tm) == true
    end)
    if not _Tn then
      return true
    end
    return not _To
  end
  -- ==========================================================================
  -- AUTO TƯỚNG: PREYTA (Theo dõi trạng thái C# Core)
  -- ==========================================================================
  local function _Tp(_Tq)
    if _Tq < _KY.preytaPollAt then
      return
    end
    _KY.preytaPollAt = _Tq + 0.45
    local _Tr = (_KN.PlayerPrefs.GetInt('HM_HERO_MENU_V1.preyta_on', 0) ~= 0)
    _KY.status = _Tr and 'Preyta: ĐANG BẬT (C# Core)' or 'Preyta: Tắt (C# Core)'
  end
  -- ==========================================================================
  -- SKILLRANGE: TÍNH TẦM ĐÁNH & TẦM CHIÊU THỨC
  -- ==========================================================================
  local function _Ts(_Tt)
    if not _Tt then
      return 0
    end
    local _Tw, _Tx = pcall(function ()
      local _Tu = _Tt.InitSkillCfg or (_Tt.SkillObj and _Tt.SkillObj.cfgData)
      if not _Tu then
        return 0
      end
      local _Tv = tonumber(_Tu.iMaxAttackDistance) or 0
      if _Tv <= 0 then
        _Tv = tonumber(_Tu.iGuideDistance) or 0
      end
      if _Tv <= 0 then
        _Tv = tonumber(_Tu.iRangeRadius) or 0
      end
      return _Tv
    end)
    if _Tw and _Tx and _Tx >= 1500 and _Tx <= 32000 then
      return _Tx * 0.001
    end
    return 0
  end
  -- ==========================================================================
  -- SKILLRANGE & AUTO TƯỚNG: ELAND'ORR (Vẽ vòng tầm chiêu & điểm bướm C2)
  -- ==========================================================================
  local function _Ty(_Tz, _TA, _TB, _TC, _TD)
    local _TE, _TF, _TG, _TH = _Qm()
    if not (_TE and _TF) then
      _Pn()
      return
    end
    if _LM('skillRange') then
      if not _KY.rangeSegs or not _LR(_KY.rangeSegs[1].go) then
        _KY.rangeSegs, _KY.rangeLbl = _Qw(_TF, _TH, 'V7_Rng', 24, _KN.Color(0.24, 0.90, 1.0, 0.78))
      end
      local _TI, _TJ = 0, ''
      for _TK, _TL in ipairs({ 3, 2, 1, 0 }) do
        local _TM = _NZ(_Tz, _TL)
        if _TM and (_TL == 0 or _O5(_Tz, _TM)) then
          local _TN = _Ts(_TM)
          if _TN > _TI then
            _TI = _TN
            _TJ = (_TL == 0 and 'AA') or ('S' .. _TL)
          end
        end
      end
      if _TI < 2.0 then
        for _TO, _TP in ipairs({ 3, 2, 1, 0 }) do
          local _TQ = _Ts(_NZ(_Tz, _TP))
          if _TQ > _TI then
            _TI = _TQ
            _TJ = (_TP == 0 and 'AA') or ('S' .. _TP)
          end
        end
      end
      if _TI >= 1.5 then
        _KY.rangeShown = _QL(_KY.rangeSegs, _KY.rangeLbl, _TE, _TG, _TA, _TB, _TC, _TI, 2.0, string.format('%s %.1fm', _TJ, _TI))
        if not (_KY.heroId == _L5 and _LM('elandor')) then
          _KY.status = string.format('%s • Tầm %s %.1fm', _Ls[_KY.heroId] or ('#' .. _KY.heroId), _TJ, _TI)
        end
      elseif _KY.rangeShown then
        for _TR = 1, #_KY.rangeSegs do
          _KY.rangeSegs[_TR].go:SetActive(false)
        end
        _KY.rangeLbl.go:SetActive(false)
        _KY.rangeShown = false
      end
    elseif _KY.rangeShown then
      for _TS = 1, #_KY.rangeSegs do
        _KY.rangeSegs[_TS].go:SetActive(false)
      end
      if _KY.rangeLbl then
        _KY.rangeLbl.go:SetActive(false)
      end
      _KY.rangeShown = false
    end
    -- AUTO TƯỚNG: ELAND'ORR — Vẽ vị trí bướm C2
    if _KY.heroId == _L5 and _LM('elandor') then
      local _TT, _TU, _TV, _TW = _Lj(_TA, _TB, _TC, _KY.hostCamp)
      if not _KY.elandOrbitSegs or not _LR(_KY.elandOrbitSegs[1].go) then
        _KY.elandOrbitSegs = _Qw(_TF, _TH, 'V7_ElOrb', 24, _KN.Color(0.98, 0.85, 0.35, 0.30), true)
      end
      if not _KY.elandSegs or not _LR(_KY.elandSegs[1].go) then
        _KY.elandSegs, _KY.elandLbl = _Qw(_TF, _TH, 'V7_El', 16, _KN.Color(1.0, 0.86, 0.18, 0.96))
      end
      if not _KY.elandDot or not _LR(_KY.elandDot.go) then
        local _TX = _KN.GameObject('V7_ElDot', typeof(_KN.RectTransform))
        _TX.layer = 5
        _TX.transform:SetParent(_TF.transform, false)
        local _TY = _TX:GetComponent(typeof(_KN.RectTransform))
        _TY.anchorMin, _TY.anchorMax = _LV(0, 0), _LV(0, 0)
        _TY.pivot = _LV(0.5, 0.5)
        _TY.sizeDelta = _LV(11, 11)
        local _TZ = _TX:AddComponent(typeof(_KO.Image))
        _TZ.color = _KN.Color(1.0, 0.98, 0.72, 1.0)
        _TZ.raycastTarget = false
        _TX:SetActive(false)
        _KY.elandDot = { go = _TX, rt = _TY, img = _TZ }
      end
      local _T_ = 0.58 + 0.14 * _KP(_TD * 7.5)
      _QL(_KY.elandOrbitSegs, nil, _TE, _TG, _TA, _TB + 0.12, _TC, 7.0, 1.4, nil)
      local _U0 = _QL(_KY.elandSegs, _KY.elandLbl, _TE, _TG, _TT, _TU, _TV, _T_, 2.8, 'BƯỚM C2')
      local _U1, _U2 = pcall(function ()
        return _TE:WorldToScreenPoint(_LZ(_TT, _TU, _TV))
      end)
      if _U1 and _U2 and _U2.z > 0.1 then
        _KY.elandDot.rt.anchoredPosition = _LV(_U2.x * _TG, _U2.y * _TG)
        local _U3 = 9.0 + 3.0 * _KP(_TD * 7.5)
        _KY.elandDot.rt.sizeDelta = _LV(_U3, _U3)
        if not _KY.elandDot.go.activeSelf then
          _KY.elandDot.go:SetActive(true)
        end
      elseif _KY.elandDot.go.activeSelf then
        _KY.elandDot.go:SetActive(false)
      end
      _KY.elandShown = _U0 or (_U1 and _U2 and _U2.z > 0.1)
      _KY.status = string.format("Eland'orr: Điểm bướm C2 (Dải %d • %s)", _TW, _KY.hostCamp == 2 and 'Đỏ' or 'Xanh')
    elseif _KY.elandShown then
      if _KY.elandSegs then
        for _U4 = 1, #_KY.elandSegs do
          if _LR(_KY.elandSegs[_U4].go) then
            _KY.elandSegs[_U4].go:SetActive(false)
          end
        end
      end
      if _KY.elandOrbitSegs then
        for _U5 = 1, #_KY.elandOrbitSegs do
          if _LR(_KY.elandOrbitSegs[_U5].go) then
            _KY.elandOrbitSegs[_U5].go:SetActive(false)
          end
        end
      end
      if _KY.elandDot and _LR(_KY.elandDot.go) then
        _KY.elandDot.go:SetActive(false)
      end
      if _KY.elandLbl and _LR(_KY.elandLbl.go) then
        _KY.elandLbl.go:SetActive(false)
      end
      _KY.elandShown = false
    end
  end
  local function _U6()
    if _at.tabHeroes and _LR(_at.tabHeroes) and _at.tabHeroes.activeSelf and _at.v7StatusLbl then
      local _U7 = 'V9 • ' .. (_KY.status or 'Sẵn sàng')
      if _at.lastV7StatusTxt ~= _U7 then
        _at.lastV7StatusTxt = _U7
        _at.v7StatusLbl.text = _U7
      end
    end
  end
  -- ==========================================================================
  -- VÒNG LẶP CHÍNH AUTO TƯỚNG & SKILLRANGE (pulse)
  -- (Bao gồm Elsu, Lorion, Preyta chạy C# Core và Hayate, Thorne, Veera, Wukong, Kriknak, Eland'orr)
  -- ==========================================================================
  function _KY.pulse(_U8)
    local _U9 = _U8 or tonumber(_KN.Time.realtimeSinceStartup) or 0
    if _KY.aaReleaseAt > 0 and _U9 >= _KY.aaReleaseAt then
      _KY.aaReleaseAt = 0
      _OL(0, 0)
    end
    if not _LP() then
      if _KY.rangeShown or _KY.elandShown or _KY.hayateBadgeShown or _KY.lorionShown or _KY.bijanLineShown or _KY.aimLineShown then
        _Pn()
      end
      _KY.status = 'Đang tắt'
      _U6()
      return
    end
    local _Ua = _at.lwsQe
    if type(_Ua) == 'table' and (_Ua.pending ~= nil or _Ua.recovery ~= nil) then
      return
    end
    if _U9 >= _KY.nextMeta or _U9 < _KY.nextMeta - 5.0 then
      _KY.nextMeta = _U9 + 0.50
      local _Ub = _Lu(_Lu(CS, 'Kyrios'), 'KyriosFramework')
      local _Uc = _No(_Ub)
      if _Uc then
        local _Ud = _Lu(_Uc, 'TheActorMeta')
        local _Ue = tonumber(_Lu(_Ud, 'ConfigId')) or tonumber(_Lu(_Uc, 'ConfigId')) or 0
        local _Uf = tonumber(_Lu(_Uc, 'ObjID')) or 0
        if _Ue > 0 then
          if _KY.heroId ~= _Ue then
            _KY.heroId = _Ue
            _KY.prevSlotCd = {}
            _KY.comboQueue = nil
            _KY.comboTargetActor = nil
            _KY.comboWaitConfirmSlot = nil
            _KY.comboStepDeadline = nil
            _KY.krikDiveUntil = nil
            _KY.hayateUltAt = 0
            _KY.hayateTalentSent = false
            _KY.ref = nil
            _KY.thorneSlots = nil
          end
          _KY.hostActor, _KY.hostObjId = _Uc, _Uf
          _KY.hostCamp = _Lz(_Uc)
          local _Ug = _Mz(_U9)
          local _Uh = _Ug and _Lu(_Ug, 'gameActorMgr') or nil
          if _Uh and _Uf > 0 then
            local _Ui, _Uj = pcall(function ()
              return _Uh:GetActor(_Uf)
            end)
            _KY.hostLogicActor = _Ui and _LF(_Uj) or nil
          else
            _KY.hostLogicActor = nil
          end
        else
          _KY.heroId = 0
          _KY.hostActor = nil
          _KY.hostLogicActor = nil
          _KY.hostObjId = 0
        end
      else
        _KY.heroId = 0
        _KY.hostActor = nil
        _KY.hostLogicActor = nil
        _KY.hostObjId = 0
        _KY.comboQueue = nil
        _KY.comboTargetActor = nil
        _KY.comboWaitConfirmSlot = nil
        _KY.comboStepDeadline = nil
        _KY.krikDiveUntil = nil
        _KY.preytaFindDone = false
        _KY.preytaLbl = nil
        if _KY.rangeShown or _KY.elandShown or _KY.hayateBadgeShown or _KY.lorionShown or _KY.bijanLineShown or _KY.aimLineShown then
          _Pn()
        end
        _KY.status = 'Chờ vào trận'
        _U6()
        return
      end
    end
    if _KY.heroId == 0 or not _KY.hostActor then
      _U6()
      return
    end
    local _Uk = _KY.heroId
    local _Ul = _LM('skillRange')
    local _Um = ((_Uk == _K_ or _Uk == _L0) and _LM('hayate')) or (_Uk == _L1 and _LM('thorne')) or (_Uk == _L2 and _LM('veera')) or (_Uk == _L3 and _LM('wukong')) or (_Uk == _L4 and _LM('kriknak')) or (_Uk == _L5 and _LM('elandor')) or (_Uk == _Lc and _LM('preyta'))
    if not _Ul and not _Um then
      if _KY.rangeShown or _KY.elandShown or _KY.hayateBadgeShown or _KY.lorionShown or _KY.bijanLineShown or _KY.aimLineShown then
        _Pn()
      end
      local _Un = _Ls[_Uk] or ('Hero #' .. _Uk)
      local _Uo = (_Uk == _Ld or _Uk == _Le or _Uk == _Lb or _Uk == _Lc or _Uk == _L8 or _Uk == _L6 or _Uk == _L9 or _Uk == _La or _Uk == _L7 or _Uk == _KZ or _Uk == 593)
      _KY.status = _Uo and (_Un .. ' • C# Core') or (_Un .. ' • Ngủ 0% CPU')
      _U6()
      return
    end
    local _Up = _Lu(_KY.hostActor, 'ActorControl')
    local _Uq = _Lu(_KY.hostActor, 'ValueComponent')
    local _Ur = (_Up and _Lu(_Up, 'IsDeadState') == true) or (_Uq and (_M8(_Lu(_Uq, 'actorHp')) or 1) <= 0)
    if _Ur then
      _KY.comboQueue = nil
      _KY.comboTargetActor = nil
      _KY.comboWaitConfirmSlot = nil
      _KY.comboStepDeadline = nil
      _KY.krikDiveUntil = nil
      if _KY.rangeShown or _KY.elandShown or _KY.hayateBadgeShown or _KY.lorionShown or _KY.bijanLineShown or _KY.aimLineShown then
        _Pn()
      end
      _KY.status = (_Ls[_Uk] or ('Hero #' .. _Uk)) .. ' • Đang hồi sinh'
      _U6()
      return
    end
    local _Us, _Ut, _Uu = _NA(_KY.hostActor)
    if not _Us or not _Uu then
      _U6()
      return
    end
    _Ut = _Ut or 0
    if (_Ul or (_Uk == _L5 and _LM('elandor'))) and (_U9 >= _KY.nextDraw or _U9 < _KY.nextDraw - 2.0) then
      _KY.nextDraw = _U9 + 0.033
      local _Uv, _Uw = pcall(_Ty, _KY.hostActor, _Us, _Ut, _Uu, _U9)
      if not _Uv then
        _KY.status = 'Vẽ lỗi: ' .. tostring(_Uw):sub(1, 40)
      end
    end
    if _Um and _Uk ~= _L5 and (_U9 >= _KY.nextTick or _U9 < _KY.nextTick - 2.0) then
      _KY.nextTick = _U9 + 0.04
      if _U9 >= _KY.nextActionAt then
        if _Uk == _K_ or _Uk == _L0 then
          pcall(_Rj, _KY.hostActor, _Us, _Ut, _Uu, _U9)
        elseif _Uk == _L1 then
          pcall(_RK, _KY.hostActor, _Us, _Ut, _Uu, _U9)
        elseif _Uk == _L2 then
          pcall(_Sp, _KY.hostActor, _Us, _Ut, _Uu, _U9)
        elseif _Uk == _L3 then
          pcall(_SG, _KY.hostActor, _Us, _Ut, _Uu, _U9)
        elseif _Uk == _L4 then
          pcall(_SV, _KY.hostActor, _Us, _Ut, _Uu, _U9)
        elseif _Uk == _Lc then
          pcall(_Tp, _U9)
        end
      end
    end
    _U6()
  end
  _KY.clear = _Pn
  return _KY
end
