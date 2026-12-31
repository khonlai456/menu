
local _u = 'https://t.me/lwsa2006'
local _v = 'SHARKAOV.License.Installation.v1'
local _w = 'SHARKAOV.UI.OrbX.v2'
local _x = 'SHARKAOV.UI.OrbY.v2'
local _y, _z
local _A = { 1.0, 1.3, 1.6, 2.0, 3.0 }
local _B = {
  hackMap = 'SHARKAOV.Feat.HackMap.v1',
  showCd = 'SHARKAOV.Feat.ShowCD.v2',
  ttsScout = 'SHARKAOV.Feat.TTSScout.v1',
  quickEquip = 'SHARKAOV.Feat.QuickEquip.v1',
  unlockSkin = 'SHARKAOV.Feat.UnlockSkin.v2',
  aim = 'SHARKAOV.Feat.Aim.v2',
  autoSkill = 'SHARKAOV.Feat.AutoSkill.v2',
  checkProfile = 'LWS2K6.Feat.CheckProfile.v1',
  zoomIdx = 'SHARKAOV.Feat.ZoomIdx.v2',
  zoomVal = 'SHARKAOV.Feat.ZoomVal.v3'
}
local _C = {
  hackMap = 1,
  showCd = 0,
  ttsScout = 0,
  quickEquip = 0,
  bdTurbo = 1,
  aimTargetMode = 3,
  aimDrawMode = 2,
  aimLeadMode = 1,
  aimNoSight = 0,
  edras = 0,
  unlockSkin = 0,
  aim = 0,
  autoSkill = 0,
  checkProfile = 0,
  smiteLive = 1,
  bdLive = 1,
  aimLive = 1,
  edrasLive = 1,
  zoomIdx = 1,
  zoomVal = 1.0
}
local _D = {}
local function _E(_F, _H)
  if not _D.emptyArgs then
    local _I = CS.System
    _D.defaultFlags = _I.Enum.Parse(typeof(_I.Reflection.BindingFlags), 'Default')
    _D.emptyArgs = _I.Array.CreateInstance(typeof(_I.Object), 0)
  end
  return _F:Invoke(_H, _D.defaultFlags, nil, _D.emptyArgs, nil)
end
local function _J(_K, _L, _M)
  local _N = CS.System
  local _O = _N.Enum.Parse(typeof(_N.Reflection.BindingFlags), 'DeclaredOnly, Public, NonPublic, Instance, Static')
  for _P = 1, 16 do
    if not _K then
      break
    end
    local _Q = _K:GetMethods(_O)
    for _R = 0, _Q.Length - 1 do
      local _T = _Q[_R]
      if tostring(_T.Name) == _L and _T.IsStatic == _M and _T:GetParameters().Length == 0 then
        return _T
      end
    end
    _K = _K.BaseType
  end
  return nil
end
local function _U(_V)
  pcall(function ()
    local _W = CS.CameraSystem and typeof(CS.CameraSystem)
    if not _W then
      return
    end
    if not _D.getter then
      _D.getter = _J(_W, 'GetInstance', true) or _J(_W, 'get_instance', true)
    end
    if not _D.getter then
      return
    end
    local _X = _E(_D.getter, nil)
    if _X == nil then
      return
    end
    local _Y = tonumber(_b.Time.realtimeSinceStartup) or 0
    _b.PlayerPrefs.SetFloat('vitvang.CameraR6C1.Lease', (_V and _V > 1.01) and (_Y + 0.75) or 0)
    if rawget(_G, '__LWS_NATIVE_V534') == true then
      _b.PlayerPrefs.SetFloat('LWS2K6.Cam.Lease', (_V and _V > 1.01) and (_Y + 0.90) or 0)
    end
    local _Z = _X:GetType()
    if _D.instType ~= _Z or not _D.refresh then
      _D.instType = _Z
      _D.refresh = _J(_Z, 'OnCameraHeightChanged', false)
    end
    if _D.refresh then
      _E(_D.refresh, _X)
    end
  end)
end
local _a0, _a1, _a2 = 'SHARKAOV.UI.SmiteOrbX.v1', 'SHARKAOV.UI.SmiteOrbY.v1', 'SHARKAOV.Feat.SmiteLive.v1'
local _a3, _a4, _a5 = 'SHARKAOV.UI.BdOrbX.v1', 'SHARKAOV.UI.BdOrbY.v1', 'SHARKAOV.Feat.BdLive.v1'
local _a6, _a7, _a8 = 'SHARKAOV.UI.AimOrbX.v1', 'SHARKAOV.UI.AimOrbY.v1', 'SHARKAOV.Feat.AimLive.v1'
local _a9, _aa, _ab = 'SHARKAOV.UI.EdrasOrbX.v1', 'SHARKAOV.UI.EdrasOrbY.v1', 'SHARKAOV.Feat.EdrasLive.v1'
local _ac = 'LWS2K6.Feat.AimTargetMode.v1'
local _ad = 'LWS2K6.Feat.AimDrawMode.v1'
local _ae = 'LWS2K6.Feat.AimLeadMode.v1'
local _af = 'LWS2K6.Feat.BdTurbo.v1'
local _ag = 'LWS2K6.Feat.Edras.v1'
local _ah = { curX = 320, curY = -85, lastDragEndTime = 0 }
local _ai = { curX = 320, curY = -22, lastDragEndTime = 0 }
local _aj = { curX = 320, curY = 41, lastDragEndTime = 0 }
local _ak = { curX = 320, curY = 104, lastDragEndTime = 0 }
local _al, _am, _an, _ao = nil, nil, nil, nil
local _ap, _aq, _ar, _as = nil, nil, nil, nil
local _at = {
  _vOk = true,
  _vNextChk = 0,
  _vExp = 1798518657,
  _vIss = 1798475457,
  _vChk = 2289557847,
  _vWmCrc = 1023008160,
  _vDevSig = 3533090273,
  _vWmDone = false,
  aimNoSightPref = 'LWS2K6.Feat.AimNoSight.v1',
  bugSkillPref = 'LWS2K6.Feat.BugSkill.v1',
  bugSkill = 0,
  meoBugSkill = nil,
  floPref = 'LWS2K6.Feat.FloV1.v1',
  floLivePref = 'LWS2K6.Feat.FloV1Live.v1',
  floPvePref = 'LWS2K6.Feat.FloPve.v1',
  floModePref = 'LWS2K6.Feat.FloMode.v1',
  floOrbXPref = 'SHARKAOV.UI.FloOrbX.v1',
  floOrbYPref = 'SHARKAOV.UI.FloOrbY.v1',
  floV1 = 0,
  floLive = 1,
  floPve = 0,
  floMode = 1,
  floOrbDrag = { curX = 320, curY = 167, lastDragEndTime = 0 },
  floOrbUi = nil,
  meoFlo = nil,
  aimActiveSlot = 0,
  aimAutoRange = 0,
  nextAimSlotScan = 0,
  aimBsType = nil,
  aimCurSlotFld = nil,
  _texHash = 'd954cb15a909c50b',
  espPrefs = {
    box = 'LWS2K6.ESP.Box.v1',
    hpBar = 'LWS2K6.ESP.HpBar.v1',
    hpText = 'LWS2K6.ESP.HpText.v1',
    skillCd = 'LWS2K6.ESP.SkillCd.v1',
    heroMm = 'LWS2K6.ESP.HeroMm.v1',
    jungle3d = 'LWS2K6.ESP.Jungle3d.v1',
    jungleMm = 'LWS2K6.ESP.JungleMm.v1',
    soldierMm = 'LWS2K6.ESP.SoldierMm.v3',
    soldier3d = 'LWS2K6.ESP.Soldier3d.v1',
    enemyBar = 'LWS2K6.ESP.EnemyBar.v1',
    bossBuffOnly = 'LWS2K6.ESP.BossBuffOnly.v2',
  },
  espSub = {
    box = 1,
    hpBar = 1,
    hpText = 1,
    skillCd = 1,
    heroMm = 1,
    jungle3d = 1,
    soldierMm = 0,
    soldier3d = 0,
    jungleMm = 1,
    enemyBar = 1,
    bossBuffOnly = 0,
  },
  aimLineCfg = {
    active = false,
    drawMode = 2,
    targetMode = 3,
    noSight = false,
    speed = 20000,
    delay = 125,
    range = 15000
  },
}
function _at.syncEsp()
  if not _ap or not _ap.setConfig then
    return
  end
  local _au = _at.espSub
  _ap.setConfig({
    box = (_au.box ~= 0),
    hpBar = (_au.hpBar ~= 0),
    hpText = (_au.hpText ~= 0),
    skillCd = (_au.skillCd ~= 0),
    heroMm = (_au.heroMm ~= 0),
    jungle3d = (_au.jungle3d ~= 0),
    soldierMm = (_au.soldierMm ~= 0),
    soldier3d = (_au.soldier3d ~= 0),
    jungleMm = (_au.jungleMm ~= 0),
    enemyBar = (_au.enemyBar ~= 0),
    bossBuffOnly = (_au.bossBuffOnly ~= 0),
  })
end
local function _av(_aw, _ax, _ay, _az, _aA)
  pcall(function ()
    _aw.curX = _b.PlayerPrefs.GetFloat(_ax, _az)
    _aw.curY = _b.PlayerPrefs.GetFloat(_ay, _aA)
  end)
end
local function _aB(_aC, _aD, _aE)
  pcall(function ()
    _b.PlayerPrefs.SetFloat(_aD, _aC.curX)
    _b.PlayerPrefs.SetFloat(_aE, _aC.curY)
    _b.PlayerPrefs.Save()
  end)
end
local function _aF(_aG, _aH, _aI, _aJ, _aK, _aL, _aM, _aN, _aO)
  if not _aG then
    return
  end
  if _aG.lastVis == _aH and _aG.lastOn == _aI and _aG.lastTag == _aJ then
    return
  end
  _aG.lastVis = _aH
  _aG.lastOn = _aI
  _aG.lastTag = _aJ
  if _at._paintMiniOrbHook then
    pcall(_at._paintMiniOrbHook, _aG, _aH, _aI, _aJ)
    return
  end
  pcall(function ()
    _aG.viewport:SetActive(_aH)
    if not _aH then
      return
    end
    _aG.glow.color = _aI and _aK or _b.Color(.45, .48, .54, .20)
    _aG.ring.color = _aI and _aL or _b.Color(.52, .55, .60, .95)
    _aG.core.color = _aI and _aM or _b.Color(.14, .15, .18, .92)
    _aG.label.text = _aI and (_aJ .. '\nON') or (_aJ .. '\nOFF')
    _aG.label.color = _aI and _aN or _b.Color(.72, .75, .80, 1)
    _aG.dot.color = _aI and _aO or _b.Color(.82, .24, .28, 1)
  end)
end
local function _aP()
  _aF(_al, _c.session ~= nil and _C.autoSkill ~= 0, _C.smiteLive ~= 0, 'TT', _b.Color(.12, .78, .48, .28), _b.Color(.12, .76, .46, 1), _b.Color(.07, .24, .16, .96), _b.Color(.85, 1, .92, 1), _b.Color(.18, .92, .56, 1))
end
function _at.syncSmitePref(_aQ)
  local _aR = _c.session ~= nil and _at._vOk == true
  local _aS = (_aR and _C.autoSkill == 1) and 1 or 0
  local _aT = (_aS == 1 and _C.smiteLive == 1) and 1 or 0
  local _aU = false
  if _b.PlayerPrefs.GetInt('iFix.AutoSmite.Enabled.v1', -1) ~= _aT then
    _b.PlayerPrefs.SetInt('iFix.AutoSmite.Enabled.v1', _aT)
    _aU = true
  end
  if _b.PlayerPrefs.GetInt('iFix.AutoBP.Enabled.v1', -1) ~= _aS then
    _b.PlayerPrefs.SetInt('iFix.AutoBP.Enabled.v1', _aS)
    _aU = true
  end
  if _b.PlayerPrefs.GetInt('iFix.AutoIce.Enabled.v1', -1) ~= _aS then
    _b.PlayerPrefs.SetInt('iFix.AutoIce.Enabled.v1', _aS)
    _aU = true
  end
  if _aS == 1 then
    if _b.PlayerPrefs.GetInt('iFix.AutoSmite.TargetMode.v1', -1) ~= 0 then
      _b.PlayerPrefs.SetInt('iFix.AutoSmite.TargetMode.v1', 0)
      _aU = true
    end
    if _b.PlayerPrefs.GetInt('iFix.AutoBP.Pct.v1', -1) ~= 16 then
      _b.PlayerPrefs.SetInt('iFix.AutoBP.Pct.v1', 16)
      _aU = true
    end
    if _b.PlayerPrefs.GetInt('iFix.AutoIce.Pct.v1', -1) ~= 15 then
      _b.PlayerPrefs.SetInt('iFix.AutoIce.Pct.v1', 15)
      _aU = true
    end
  end
  if not _at._mAutoKey then
    local _aV = ('vitvang.MemoryR6M1.ExtrasAllowed'):sub(1, 19)
    _at._mAutoKey = _aV .. 'AutoAllowed'
    _at._mEspKey = _aV .. 'ESPAllowed'
  end
  if _b.PlayerPrefs.GetInt(_at._mAutoKey, 1) ~= 1 then
    _b.PlayerPrefs.SetInt(_at._mAutoKey, 1)
    _aU = true
  end
  if _aU or _aQ == true then
    _b.PlayerPrefs.Save()
  end
end
function _at.syncBeeFloPrefs()
  local _aW = (_c.session ~= nil and _at._vOk ~= false and _at.floV1 ~= 0 and _at.floLive ~= 0)
  local _aX = (_at.floMode == 2) and 2 or 1
  local _aY = _aW and _aX or 0
  local _aZ = (_aW and _at.floPve ~= 0) and 1 or 0
  if _b.PlayerPrefs.GetInt('__beeAutoFloV1', -1) ~= _aY then
    _b.PlayerPrefs.SetInt('__beeAutoFloV1', _aY)
  end
  if _b.PlayerPrefs.GetInt('__beeAutoFloPveV1', -1) ~= _aZ then
    _b.PlayerPrefs.SetInt('__beeAutoFloPveV1', _aZ)
  end
  if _aY >= 1 and _b.PlayerPrefs.GetInt('__beeAimPredictV1', -1) ~= 1 then
    _b.PlayerPrefs.SetInt('__beeAimPredictV1', 1)
  end
  if _aY == 0 and _b.PlayerPrefs.GetInt('__beeFloCastActive', 0) ~= 0 then
    _b.PlayerPrefs.SetInt('__beeFloCastActive', 0)
  end
end
local function _a_(_b0)
  return _b.Color(1, 133 / 255, 179 / 255, _b0)
end
local function _b1()
  _aF(_am, _c.session ~= nil and _C.quickEquip ~= 0, _C.bdLive ~= 0, 'BD', _a_(.30), _a_(1), _b.Color(.29, .11, .18, .96), _b.Color(1, .92, .96, 1), _a_(1))
end
local function _b2()
  _aF(_an, _c.session ~= nil and _C.aim ~= 0, _C.aimLive ~= 0, 'AIM', _b.Color(.14, .66, .94, .30), _b.Color(.14, .64, .92, 1), _b.Color(.06, .18, .28, .96), _b.Color(.86, .96, 1, 1), _b.Color(.24, .82, 1, 1))
end
local function _b3()
  _aF(_ao, _c.session ~= nil and _C.edras ~= 0, _C.edrasLive ~= 0, 'EDR', _b.Color(.68, .28, .94, .30), _b.Color(.66, .26, .92, 1), _b.Color(.18, .07, .28, .96), _b.Color(.94, .86, 1, 1), _b.Color(.80, .42, 1, 1))
end
function _at.updateFloOrbVisual()
  local _b4 = (_at.floMode == 2) and 'FLO V2' or 'FLO'
  _aF(_at.floOrbUi, _c.session ~= nil and _at.floV1 ~= 0, _at.floLive ~= 0, _b4, _b.Color(.94, .26, .48, .30), _b.Color(.94, .26, .48, 1), _b.Color(.28, .06, .14, .96), _b.Color(1, .88, .92, 1), _b.Color(1, .42, .60, 1))
end
local _b5 = {
  { key = 'armor', name = 'Giáp hộ mệnh' },
  { key = 'orb', name = 'Quả cầu băng sương' },
  { key = 'sickle', name = 'Liềm đoạt mệnh' },
  { key = 'diminisher', name = 'Thương khung kiếm' },
  { key = 'rock', name = 'Thuẫn nham thạch' },
  { key = 'hercules', name = 'Hercules thịnh nộ' },
  { key = 'bow', name = 'Cung tà ma' },
  { key = 'eclipse', name = 'Xạ Nhật cung' },
  { key = 'carano', name = 'Thệ ước Carano' },
  { key = 'stealth', name = 'Vô ảnh tiễn' },
  { key = 'pain', name = 'Giáp thống khổ' },
}
local _b6 = {}
for _b7, _b8 in ipairs(_b5) do
  _b6[_b8.key] = _b8.name
end
local _b9 = 'vitvang.Equip.R18.'
local _ba = 'LWS2K6.Qe.'
local _bb = 'vitvang.Equip.R21.Auto.'
local _bc = { orb = 25, rock = 35 }
local _bd = {}
for _be, _bf in ipairs(_b5) do
  _bd[_bf.key] = _be
end
local _bg = {
  [1337] = 'armor',
  [1242] = 'orb',
  [11271] = 'sickle',
  [1149] = 'diminisher',
  [1340] = 'rock',
  [1327] = 'hercules',
  [1145] = 'bow',
  [1148] = 'eclipse',
  [1249] = 'carano',
  [1161] = 'stealth',
  [1328] = 'pain',
}
local _bh = {}
local _bi = false
local _bj = nil
local _bk, _bl, _bm, _bn
local function _bo()
  if _bi then
    return
  end
  _bi = true
  pcall(function ()
    local _bp = (_b.PlayerPrefs.GetInt(_ba .. 'UseInit', 0) == 1)
    local _bq = (_b.PlayerPrefs.GetInt(_ba .. 'UserPainSet.v1', 0) == 1)
    for _br, _bs in ipairs(_b5) do
      local _bt = _bs.key
      local _bu
      if _bt == 'pain' and not _bq then
        _bu = false
      elseif _bp then
        _bu = (_b.PlayerPrefs.GetInt(_ba .. 'Use.' .. _bt, 0) == 1)
      else
        local _bv = (_bt == 'pain') and 0 or 1
        _bu = (_b.PlayerPrefs.GetInt(_b9 .. 'Use.' .. _bt, _bv) == 1)
      end
      _bh[_bt] = _bu
      _b.PlayerPrefs.SetInt(_b9 .. 'Use.' .. _bt, _bu and 1 or 0)
      _b.PlayerPrefs.SetInt(_ba .. 'Use.' .. _bt, _bu and 1 or 0)
    end
    _b.PlayerPrefs.SetInt(_ba .. 'UseInit', 1)
    _b.PlayerPrefs.SetInt(_ba .. 'UserPainSet.v1', 1)
    _b.PlayerPrefs.Save()
  end)
end local function _bw(_bx)
  if type(_bx) ~= 'string' or not _b6[_bx] then
    return false
  end
  _bo()
  return _bh[_bx] == true
end local function _by()
  return _c.session ~= nil and _C.quickEquip ~= 0 and _C.bdLive ~= 0
end local function _bz(_bA)
  if type(_bA) ~= 'table' then
    return
  end
  _bA.config = nil
  _bA.allConfig = nil
  _bA.nextKind = nil
  _bA.nextFrom = nil
  if _bA.currentKind and not _bw(_bA.currentKind) then
    _bA.currentKind = nil
  end
  if _bA.pending and (not _bw(_bA.pending.toKind) or not _bw(_bA.pending.fromKind)) then
    _bA.pending = nil
  end
  if _bA.recovery and (not _bw(_bA.recovery.toKind) or not _bw(_bA.recovery.fromKind)) then
    _bA.recovery = nil
  end
  if _bA.autoPending and not _bw(_bA.autoPending.key) then
    _bA.autoPending = nil
  end
end _bk = function ()
  if type(_bj) == 'table' and #_bj == #_b5 then
    local _bB = {}
    for _bC = 1, #_bj do
      _bB[_bC] = _bj[_bC]
    end
    return _bB
  end
  local _bD, _bE = {}, {}
  pcall(function ()
    for _bF = 1, #_b5 do
      local _bG = _b.PlayerPrefs.GetInt(_b9 .. 'Order.' .. _bF, 0)
      local _bH = (_bG >= 1 and _bG <= #_b5) and _b5[_bG] or nil
      local _bI = _bH and _bH.key or ''
      if _bI == '' then
        local _bJ = _b.PlayerPrefs.GetString(_b9 .. 'Order.' .. _bF, '')
        if _bJ ~= '' and _b6[_bJ] then
          _bI = _bJ
        end
      end
      if _bI ~= '' and _b6[_bI] and not _bE[_bI] then
        _bD[#_bD + 1] = _bI
        _bE[_bI] = true
      end
    end
  end)
  for _bK, _bL in ipairs(_b5) do
    if not _bE[_bL.key] then
      _bD[#_bD + 1] = _bL.key
      _bE[_bL.key] = true
    end
  end
  _bj = _bD
  local _bM = {}
  for _bN = 1, #_bD do
    _bM[_bN] = _bD[_bN]
  end
  return _bM
end _bl = function ()
  local _bO = _bk()
  local _bP = {}
  for _bQ = 1, #_bO do
    local _bR = _bO[_bQ]
    if _bw(_bR) then
      _bP[#_bP + 1] = _bR
    end
  end
  return _bP
end local function _bS(_bT, _bU)
  local _bV = tonumber(_bU)
  if not _bV then
    return nil
  end
  if type(_bT) == 'table' and type(_bT.items) == 'table' then
    for _bW, _bX in pairs(_bT.items) do
      if type(_bX) == 'table' and tonumber(_bX.id) == _bV then
        return _bW
      end
    end
  end
  return _bg[_bV]
end local function _bY(_bZ, _b_)
  local _c0 = tonumber(_b_)
  if not _c0 or type(_bZ) ~= 'table' or type(_bZ.inventory) ~= 'table' then
    return nil
  end
  for _c1 = 1, #_bZ.inventory do
    local _c2 = _bZ.inventory[_c1]
    if type(_c2) == 'table' and tonumber(_c2.slot) == _c0 then
      return _bS(_bZ, _c2.id), tonumber(_c2.id)
    end
  end
  return nil
end local function _c3()
  local _c4 = rawget(_G, 'VitduckCheckToR15')
  if type(_c4) ~= 'table' then
    return
  end
  if type(_c4.acePermissions) == 'table' then
    _c4.acePermissions.equip = false
  end
  local _c5 = _c4.quickEquip
  if type(_c5) == 'table' and not _c5.__lwsSilenced then
    _c5.__lwsSilenced = true
    _c5.pending = nil
    _c5.recovery = nil
    _c5.autoPending = nil
    _c5.selected = function ()
      return false
    end
    _c5.enabled = function ()
      return false
    end
    _c5.enable = function ()
    end
    _c5.tick = function ()
    end
    _c5.fastTick = function ()
    end
    _c5.autoPulse = function ()
      return false
    end
    _c5.pulse = function ()
    end
    _c5.release = function ()
    end
    if type(_c5.api) == 'table' then
      _c5.api.sell = function ()
        return false
      end
      _c5.api.buy = function ()
        return false
      end
      _c5.api.cast = function ()
        return false
      end
    end
  end
end local function _c6()
  _c3()
  if type(_at.lwsQe) == 'table' then
    return _at.lwsQe
  end
  return nil
end local function _c7()
  local _c8 = _by()
  pcall(function ()
    _c3()
    local _c9 = _c8 and 1 or 0
    _b.PlayerPrefs.SetInt('vitduck.QuickEquip.Enabled.R33', _c9)
    if rawget(_G, '__LWS_NATIVE_V534') == true then
      _b.PlayerPrefs.SetInt('LWS2K6.Qe.Enabled', _c9)
    end
    local _ca = _c6()
    if _ca and type(_ca.enable) == 'function' then
      local _cb, _cc = pcall(_ca.enabled)
      if (not _cb) or (_cc ~= _c8) then
        pcall(_ca.enable, _c8)
      end
    end
    _b.PlayerPrefs.Save()
  end)
end _bm = function (_cd, _ce)
  if not _cd or not _b6[_cd] then
    return
  end
  local _cf = (_ce == true)
  _bo()
  _bh[_cd] = _cf
  pcall(function ()
    _b.PlayerPrefs.SetInt(_b9 .. 'Use.' .. _cd, _cf and 1 or 0)
    _b.PlayerPrefs.SetInt(_ba .. 'Use.' .. _cd, _cf and 1 or 0)
    _b.PlayerPrefs.SetInt(_ba .. 'UseInit', 1)
    if _cd == 'pain' then
      _b.PlayerPrefs.SetInt(_ba .. 'UserPainSet.v1', 1)
    end
    _b.PlayerPrefs.Save()
    local _cg = _c6()
    if _cg then
      _bz(_cg)
      if not _cf then
        if type(_cg.used) == 'table' then
          _cg.used[_cd] = nil
        end
        if type(_cg.cycleUsed) == 'table' then
          _cg.cycleUsed[_cd] = nil
        end
        if _cd == 'sickle' then
          _cg.sickleWatch = nil
        end
        if type(_cg.observed) == 'table' then
          _cg.observed[_cd] = nil
        end
      end
    end
  end)
end _bn = function (_ch)
  local _ci = (_ch == true)
  _bo()
  pcall(function ()
    for _cj, _ck in ipairs(_b5) do
      _bh[_ck.key] = _ci
      _b.PlayerPrefs.SetInt(_b9 .. 'Use.' .. _ck.key, _ci and 1 or 0)
      _b.PlayerPrefs.SetInt(_ba .. 'Use.' .. _ck.key, _ci and 1 or 0)
    end
    _b.PlayerPrefs.SetInt(_ba .. 'UseInit', 1)
    _b.PlayerPrefs.SetInt(_ba .. 'UserPainSet.v1', 1)
    _b.PlayerPrefs.Save()
    local _cl = _c6()
    if _cl then
      _bz(_cl)
      if not _ci then
        _cl.used = {}
        _cl.cycleUsed = {}
        _cl.sickleWatch = nil
        _cl.observed = {}
      end
    end
  end)
end local function _cm(_cn)
  pcall(function ()
    local _co = _bk()
    local _cp = false
    for _cq = 2, #_co do
      if _co[_cq] == _cn then
        _co[_cq], _co[_cq - 1] = _co[_cq - 1], _co[_cq]
        _cp = true
        break
      end
    end
    if not _cp then
      return
    end
    _bj = _co
    for _cr = 1, #_co do
      local _cs = _bd[_co[_cr]] or _cr
      _b.PlayerPrefs.SetInt(_b9 .. 'Order.' .. _cr, _cs)
    end
    _b.PlayerPrefs.Save()
    local _ct = _c6()
    if _ct then
      _bz(_ct)
    end
  end)
end local function _cu(_cv)
  local _cw, _cx = pcall(function ()
    return _b.PlayerPrefs.GetInt(_bb .. _cv .. '.Enabled', 1) == 1
  end)
  if _cw then
    return _cx == true
  end
  local _cy = _c6()
  if _cy and type(_cy.autoEnabled) == 'function' then
    local _cz, _cA = pcall(_cy.autoEnabled, _cv)
    if _cz then
      return _cA == true
    end
  end
  return false
end local function _cB(_cC, _cD)
  local _cE = (_cD == true)
  pcall(function ()
    _b.PlayerPrefs.SetInt(_bb .. _cC .. '.Enabled', _cE and 1 or 0)
    _b.PlayerPrefs.Save()
    local _cF = _c6()
    if _cF and type(_cF.setAutoEnabled) == 'function' then
      pcall(_cF.setAutoEnabled, _cC, _cE)
    end
  end)
end local function _cG(_cH)
  local _cI = _bc[_cH] or 25
  local _cJ, _cK = pcall(function ()
    return _b.PlayerPrefs.GetInt(_bb .. _cH .. '.Hp', _cI)
  end)
  if _cJ and type(_cK) == 'number' and _cK >= 5 and _cK <= 80 then
    return _cK
  end
  local _cM = _c6()
  if _cM and type(_cM.autoThreshold) == 'function' then
    local _cN, _cO = pcall(_cM.autoThreshold, _cH)
    if _cN and type(_cO) == 'number' then
      return _cO
    end
  end
  return _cI
end local function _cP(_cQ, _cR)
  local _cS = _cG(_cQ)
  local _cT = math.max(10, math.min(60, _cS + _cR))
  pcall(function ()
    _b.PlayerPrefs.SetInt(_bb .. _cQ .. '.Hp', _cT)
    _b.PlayerPrefs.Save()
    local _cU = _c6()
    if _cU and type(_cU.setAutoThreshold) == 'function' then
      pcall(_cU.setAutoThreshold, _cQ, _cT)
    end
  end)
  return _cT
end local _cV = {
  { id = 0, label = 'Máu ít', desc = 'Ưu tiên địch ít máu nhất' },
  { id = 1, label = '% HP', desc = 'Ưu tiên địch % máu thấp nhất' },
  { id = 2, label = 'Gần nhất', desc = 'Ưu tiên địch gần bản thân nhất' },
  {
    id = 3,
    label = 'Gần tia',
    desc = 'Ưu tiên địch gần tia kỹ năng nhất (Khuyên dùng)'
  },
} local _cW = {
  { id = 1, label = 'Luôn hiện', name = 'Luôn hiện' },
  { id = 2, label = 'Khi chiêu', name = 'Khi dùng chiêu' },
  { id = 0, label = 'Tắt tia', name = 'Tắt đường kẻ' },
} local _cX = {
  { id = 0, label = 'Chuẩn', bonus = 0, name = 'Chuẩn (+0ms)' },
  { id = 1, label = 'Ping +40', bonus = 40, name = 'Bù Ping (+40ms)' },
  { id = 2, label = 'Mạnh +75', bonus = 75, name = 'Đón mạnh (+75ms)' },
} local _cY = {
  [106] = {
    name = 'Krixi (C1/C2)',
    speed = 11000,
    delay = 0,
    range = 11000,
    mask = 6,
    slots = {
      [1] = { speed = 11000, delay = 0, range = 11000 },
      [2] = { speed = 25700, delay = 0, range = 9500 },
    },
  },
  [108] = {
    name = 'Gildur (C2)',
    speed = 37500,
    delay = 400,
    range = 15000,
    mask = 4
  },
  [109] = {
    name = 'Veera (C1)',
    speed = 11700,
    delay = 0,
    range = 10800,
    mask = 2
  },
  [111] = {
    name = 'Violet (C1/C3)',
    speed = 24000,
    delay = 120,
    range = 10500,
    mask = 10,
    slots = {
      [1] = { speed = 24000, delay = 120, range = 10500 },
      [3] = { speed = 19400, delay = 0, range = 15500 },
    },
  },
  [118] = {
    name = 'Alice (C1)',
    speed = 13800,
    delay = 0,
    range = 12000,
    mask = 2
  },
  [121] = {
    name = 'Marja (C2)',
    speed = 15300,
    delay = 0,
    range = 8700,
    mask = 4
  },
  [124] = {
    name = 'Ignis (C1/C2/C3)',
    speed = 12300,
    delay = 0,
    range = 9500,
    mask = 14,
    slots = {
      [1] = { speed = 12300, delay = 0, range = 9500 },
      [2] = { speed = 28800, delay = 0, range = 11500 },
      [3] = { speed = 10900, delay = 0, range = 12700 },
    },
  },
  [127] = {
    name = "Azzen'Ka (C1/C3)",
    speed = 13900,
    delay = 0,
    range = 11700,
    mask = 10,
    slots = {
      [1] = { speed = 13900, delay = 0, range = 11700 },
      [3] = { speed = 8000, delay = 0, range = 9000 },
    },
  },
  [130] = {
    name = 'Airi (C1)',
    speed = 11100,
    delay = 0,
    range = 11500,
    mask = 2
  },
  [136] = {
    name = 'Ilumia (C1)',
    speed = 10300,
    delay = 0,
    range = 10700,
    mask = 2
  },
  [142] = {
    name = 'Natalya (C1/C2)',
    speed = 13700,
    delay = 0,
    range = 11500,
    mask = 6,
    slots = {
      [1] = { speed = 13700, delay = 0, range = 11500 },
      [2] = { speed = 10900, delay = 0, range = 9500 },
    },
  },
  [152] = {
    name = 'Điêu Thuyền (C1/C2)',
    speed = 9400,
    delay = 0,
    range = 10700,
    mask = 6,
    slots = {
      [1] = { speed = 30300, delay = 0, range = 11200 },
      [2] = { speed = 9400, delay = 0, range = 10700 },
    },
  },
  [153] = {
    name = 'Kaine (C2)',
    speed = 14200,
    delay = 0,
    range = 9500,
    mask = 4
  },
  [157] = {
    name = 'Raz (C2)',
    speed = 15600,
    delay = 0,
    range = 11700,
    mask = 4
  },
  [168] = {
    name = 'Lumburr (C3)',
    speed = 12000,
    delay = 0,
    range = 12500,
    mask = 8
  },
  [169] = {
    name = 'Slimz (C1)',
    speed = 11500,
    delay = 0,
    range = 19200,
    mask = 2
  },
  [174] = {
    name = 'Stuart (C1)',
    speed = 29100,
    delay = 0,
    range = 16000,
    mask = 2
  },
  [175] = {
    name = 'Grakk (C2)',
    speed = 17900,
    delay = 0,
    range = 12000,
    mask = 4
  },
  [195] = {
    name = 'Enzo (C2)',
    speed = 35900,
    delay = 0,
    range = 9700,
    mask = 4
  },
  [196] = {
    name = 'Elsu (C2)',
    speed = 56800,
    delay = 0,
    range = 25000,
    mask = 4
  },
  [206] = {
    name = 'Lorion (C1)',
    speed = 13600,
    delay = 0,
    range = 12200,
    mask = 2
  },
  [501] = {
    name = "Tel'Annas (C2/C3)",
    speed = 17400,
    delay = 0,
    range = 12200,
    mask = 12,
    slots = {
      [2] = { speed = 17400, delay = 0, range = 12200 },
      [3] = { speed = 20100, delay = 0, range = 15500 },
    },
  },
  [504] = {
    name = 'Wonder Woman (C2)',
    speed = 21600,
    delay = 0,
    range = 9500,
    mask = 4
  },
  [510] = {
    name = 'Liliana (C1/C2)',
    speed = 28000,
    delay = 0,
    range = 11200,
    mask = 6,
    slots = {
      [1] = { speed = 28000, delay = 0, range = 11200 },
      [2] = { speed = 17500, delay = 0, range = 10500 },
    },
  },
  [521] = {
    name = 'Florentino (C1)',
    speed = 17500,
    delay = 0,
    range = 7700,
    mask = 2
  },
  [526] = {
    name = 'Ishar (C1)',
    speed = 13600,
    delay = 0,
    range = 9500,
    mask = 2
  },
  [529] = {
    name = 'Volkath (C2)',
    speed = 14200,
    delay = 0,
    range = 10200,
    mask = 4
  },
  [538] = {
    name = 'Iggy (C1)',
    speed = 13800,
    delay = 0,
    range = 12000,
    mask = 2
  },
  [540] = {
    name = 'Bright (C1)',
    speed = 14500,
    delay = 0,
    range = 10700,
    mask = 2
  },
  [545] = {
    name = 'Yue (C1/C2)',
    speed = 16900,
    delay = 0,
    range = 13000,
    mask = 6,
    slots = {
      [1] = { speed = 15000, delay = 0, range = 9000 },
      [2] = { speed = 16900, delay = 0, range = 13000 },
    },
  },
  [563] = {
    name = 'Heino (C1)',
    speed = 14400,
    delay = 0,
    range = 12500,
    mask = 2
  },
  [567] = {
    name = 'Erin (C1)',
    speed = 17500,
    delay = 0,
    range = 11200,
    mask = 2
  },
} local _cZ = {
  name = 'Tự động (Rangeauto)',
  speed = 0,
  delay = 40,
  range = 0,
  mask = 14
} local _c_ = -1 local _d0 = 0 local function _d1()
  local _d2 = _C.aimLeadMode
  for _d3, _d4 in ipairs(_cX) do
    if _d4.id == _d2 then
      return _d4.bonus, _d4.name
    end
  end
  return 40, 'Bù Ping (+40ms)'
end local function _d5()
  local _d6 = _C.aimDrawMode
  if _d6 == 0 or _d6 == 1 or _d6 == 2 then
    return _d6
  end
  return 2
end local function _d7(_d8)
  local _d9 = _d5()
  local _da = (_C.aimNoSight ~= 0) and 1 or 0
  pcall(function ()
    _b.PlayerPrefs.SetInt('iFix.AIM.DrawMode.v1', _d8 and _d9 or 0)
    _b.PlayerPrefs.SetInt('iFix.AIM.Lines.v1', (_d8 and _d9 ~= 0) and 1 or 0)
    _b.PlayerPrefs.SetInt('iFix.AIM.NoSight.v1', _d8 and _da or 0)
  end)
end local function _db(_dc, _dd)
  if _dc and _dc.slots and _dd and _dc.slots[_dd] then
    return _dc.slots[_dd]
  end
  return _dc or _cZ
end function _at.getAimLineCfg()
  local _de = _at.aimLineCfg
  local _df = (_c.session ~= nil and _C.aim ~= 0 and _C.aimLive ~= 0)
  _de.active = _df
  if not _df then
    return _de
  end
  local _dg = _d5()
  _de.drawMode = _dg
  if _dg ~= 1 and _dg ~= 2 then
    return _de
  end
  local _dh = _cY[_c_] or _cZ
  local _di = _db(_dh, _at.aimActiveSlot)
  local _dj = _d1()
  _de.targetMode = _C.aimTargetMode or 3
  _de.noSight = (_C.aimNoSight ~= 0)
  _de.speed = _di.speed
  _de.delay = _di.delay + _dj
  local _dk = _di.range
  if (not _dk or _dk <= 0) and _at.aimAutoRange and _at.aimAutoRange >= 3000 then
    _dk = _at.aimAutoRange
  end
  _de.range = _dk or 0
  return _de
end local function _dl(_dm, _dn)
  local _do = _cY[_dm] or _cZ
  local _dp = _db(_do, _dn or _at.aimActiveSlot)
  local _dq = _C.aimTargetMode
  if type(_dq) ~= 'number' or _dq < 0 or _dq > 3 then
    _dq = 3
  end
  local _dr = _d1()
  local _ds = _dp.delay + _dr
  if _ds > 800 then
    _ds = 800
  end
  if _ds < 0 then
    _ds = 0
  end
  pcall(function ()
    _b.PlayerPrefs.SetInt('iFix.AIM.BulletSpeed.v1', _dp.speed)
    _b.PlayerPrefs.SetInt('iFix.AIM.CastDelay.v1', _ds)
    _b.PlayerPrefs.SetInt('iFix.AIM.MaxRange.v1', _dp.range)
    _b.PlayerPrefs.SetInt('iFix.AIM.SkillMask.v1', _do.mask)
    _b.PlayerPrefs.SetInt('iFix.AIM.TargetMode.v1', _dq)
  end)
end _at.aim230Hook = nil _at.nextAim230Try = 0 _at.aim230Tries = 0 function _at.syncAimFreeIndicator(_dt, _du, _dv)
  local _dw = (_dt == true)
  local _dx = (_dv == true)
  local _dy = _at.aim230Hook
  local function _dz(_dA, _dB, _dC)
    local _dD = _dA and _dA.arr
    local _dE = _dA and _dA.slots
    if not _dD or not _dE then
      return false
    end
    local _dF = false
    for _dG, _dH in ipairs({ 230, 232, 234 }) do
      local _dI = _dE[_dH]
      if _dI and _dI.idx ~= nil and _dI.wrapper ~= nil then
        local _dJ = (_dH == 230) or ((not _dB) and (not _dC))
        if _dJ then
          if not _dI.unhooked then
            if pcall(function ()
              _dD:SetValue(nil, _dI.idx)
            end) then
              _dI.unhooked = true
              _dF = true
            end
          end
        else
          if _dI.unhooked then
            if pcall(function ()
              _dD:SetValue(_dI.wrapper, _dI.idx)
            end) then
              _dI.unhooked = false
              _dF = true
            end
          end
        end
      end
    end
    _dA.unhooked = (_dE[230] and _dE[230].unhooked == true) or false
    _dA.appliedAim = _dB
    _dA.appliedFlo = _dC
    return _dF
  end
  if _dy and _dy.arr and _dy.slots then
    local _dK = _dy.appliedAim
    local _dL = _dy.appliedFlo
    local _dM = (_dy.slots[230] ~= nil and _dy.slots[232] ~= nil and _dy.slots[234] ~= nil)
    if _dK ~= _dw or _dL ~= _dx then
      _dz(_dy, _dw, _dx)
    end
    if _dM then
      return _dy.unhooked == true
    end
  end
  local _dN = _du or (_b and _b.Time and _b.Time.realtimeSinceStartup) or 0
  if _dN < _at.nextAim230Try and _dN >= _at.nextAim230Try - 60.0 then
    return (_dy and _dy.unhooked == true) or false
  end
  if (_at.aim230Tries or 0) >= 6 then
    return (_dy and _dy.unhooked == true) or false
  end
  _at.aim230Tries = (_at.aim230Tries or 0) + 1
  local _dO = (_at.aim230Tries <= 1 and 2.5) or (_at.aim230Tries == 2 and 6.0) or (_at.aim230Tries == 3 and 15.0) or 30.0
  _at.nextAim230Try = _dN + _dO
  local _e8, _e9 = pcall(function ()
    local _dP = nil
    local _dQ, _dR = pcall(function ()
      return CS.IFix.ILFixDynamicMethodWrapper
    end)
    if _dQ and _dR then
      local _dS, _dT = pcall(typeof, _dR)
      if _dS and _dT then
        _dP = _dT
      end
    end
    if not _dP then
      _dP = CS.System.Type.GetType('IFix.ILFixDynamicMethodWrapper, Project_d') or CS.System.Type.GetType('IFix.ILFixDynamicMethodWrapper, Assembly-CSharp')
    end
    if not _dP then
      return nil
    end
    local _dU = typeof(CS.System.Reflection.BindingFlags)
    local _dV = CS.System.Enum.ToObject(_dU, 56)
    local _dW = CS.System.Enum.ToObject(_dU, 52)
    local _dX = _dP:GetField('wrapperArray', _dV)
    local _dY = _dP:GetField('methodId', _dW)
    if not _dX or not _dY then
      return nil
    end
    local _dZ = _dX:GetValue(nil)
    if not _dZ then
      return nil
    end
    local _d_ = tonumber(_dZ.Length) or 0
    if _d_ <= 0 then
      return nil
    end
    local _e0 = (_dy and _dy.arr == _dZ and _dy.slots) or {}
    local _e1 = (_e0[230] == nil)
    local _e2 = (_e0[232] == nil)
    local _e3 = (_e0[234] == nil)
    if _e1 and 6455 < _d_ then
      local _e4 = _dZ:GetValue(6455)
      if _e4 ~= nil and tonumber(_dY:GetValue(_e4)) == 230 then
        _e0[230] = { idx = 6455, wrapper = _e4, unhooked = false }
        _e1 = false
      end
    end
    if _e1 or _e2 or _e3 then
      for _e5 = 0, _d_ - 1 do
        local _e6 = _dZ:GetValue(_e5)
        if _e6 ~= nil then
          local _e7 = tonumber(_dY:GetValue(_e6))
          if _e7 == 230 and _e1 then
            _e0[230] = { idx = _e5, wrapper = _e6, unhooked = false }
            _e1 = false
          elseif _e7 == 232 and _e2 then
            _e0[232] = { idx = _e5, wrapper = _e6, unhooked = false }
            _e2 = false
          elseif _e7 == 234 and _e3 then
            _e0[234] = { idx = _e5, wrapper = _e6, unhooked = false }
            _e3 = false
          end
          if not _e1 and not _e2 and not _e3 then
            break
          end
        end
      end
    end
    if not _e0[230] and not _e0[232] and not _e0[234] then
      return nil
    end
    return {
      arr = _dZ,
      slots = _e0,
      unhooked = false,
      appliedAim = nil,
      appliedFlo = nil
    }
  end)
  if _e8 and _e9 then
    _at.aim230Hook = _e9
    _dz(_e9, _dw, _dx)
    return _e9.unhooked == true
  end
  return false
end function _at.syncAimSlot(_ea)
  if not _c.session then
    return
  end
  local _eb = (_C.aim ~= 0 and _C.aimLive ~= 0)
  if not _eb then
    return
  end
  local _ec = _cY[_c_]
  local _ed = (_ec ~= nil and _ec.slots ~= nil)
  local _ee = (_ec == nil and _c_ > 0)
  if not _ed and not _ee then
    return
  end
  if _ea < _at.nextAimSlotScan and _ea >= _at.nextAimSlotScan - 3.0 then
    return
  end
  _at.nextAimSlotScan = _ea + (_ed and 0.12 or 0.45)
  local _eB, _eC, _eD = pcall(function ()
    local _ef = CS and CS.Assets and CS.Assets.Scripts and CS.Assets.Scripts.GameSystem
    local _eg = _ef and _ef.CBattleSystem
    local _eh = nil
    if _eg and _eg.GetInstance then
      _eh = _eg.GetInstance()
    end
    if not _eh then
      return 0, 0
    end
    local _ei = _eh.FightForm
    local _ej = _ei and _ei.m_skillButtonManager
    if not _ej then
      return 0, 0
    end
    local _ek = _ej.m_currentSkillSlotType
    if _ek == nil and _at.aimCurSlotFld == nil then
      local _el = _ej:GetType()
      if _el then
        local _em = CS.System.Enum.ToObject(typeof(CS.System.Reflection.BindingFlags), 52)
        _at.aimCurSlotFld = _el:GetField('m_currentSkillSlotType', _em) or false
      end
    end
    if _ek == nil and _at.aimCurSlotFld then
      _ek = _at.aimCurSlotFld:GetValue(_ej)
    end
    local _eo = 0
    if _ek ~= nil then
      local _ep = tostring(_ek)
      if _ep == '1' or _ep == 'SLOT_SKILL_1' or _ep:match('SKILL_1$') or _ep:match('SKILL_1%D') then
        _eo = 1
      elseif _ep == '2' or _ep == 'SLOT_SKILL_2' or _ep:match('SKILL_2$') or _ep:match('SKILL_2%D') then
        _eo = 2
      elseif _ep == '3' or _ep == 'SLOT_SKILL_3' or _ep:match('SKILL_3$') or _ep:match('SKILL_3%D') then
        _eo = 3
      end
    end
    local _eq = 0
    if _ee and _eo >= 1 and _eo <= 3 then
      local _er = CS and CS.Kyrios
      local _es = _er and _er.KyriosFramework
      local _et = _es and _es.hostLogic and _es.hostLogic.hostPlayer
      local _eu = _et and (_et.CaptainLinker or _et.Captain)
      local _ev = (_eu ~= nil and (_eu.HasValue == nil or _eu.HasValue == true)) and (_eu.handle or _eu) or nil
      local _ew = _ev and _ev.SkillControl
      local _ex = _ew and _ew.SkillSlotArray
      local _ey = _ex and _ex[_eo]
      local _ez = _ey and (_ey.InitSkillCfg or (_ey.SkillObj and _ey.SkillObj.cfgData))
      local _eA = _ez and tonumber(_ez.iMaxAttackDistance)
      if _eA and _eA >= 3000 and _eA <= 35000 then
        _eq = math.floor(_eA)
      end
    end
    return _eo, _eq
  end)
  if not _eB then
    return
  end
  if _ed and _eC and _ec.slots[_eC] and _eC ~= _at.aimActiveSlot then
    _at.aimActiveSlot = _eC
    _dl(_c_, _eC)
  elseif _ee and _eD and _eD >= 3000 and _eD ~= _at.aimAutoRange then
    _at.aimAutoRange = _eD
  end
end
local function _eE()
  local _eV, _eW = pcall(function ()
    local _eF = CS and CS.Kyrios
    local _eG = _eF and _eF.KyriosFramework
    if not _eG then
      return nil
    end
    local _eH = _eG.hostLogic
    local _eI = _eH and _eH.hostPlayer
    if _eI then
      local _eJ = _eI.Captain
      if _eJ ~= nil then
        local _eK = (_eJ.HasValue == nil or _eJ.HasValue == true) and (_eJ.handle or _eJ) or nil
        local _eL = _eK and _eK.TheActorMeta
        local _eM = _eL and tonumber(_eL.ConfigId)
        if _eM and _eM > 0 then
          return _eM
        end
      end
    end
    local _eN = _eG.actorManager
    local _eO = _eN and _eN.HeroActors
    if _eO then
      local _eP = tonumber(_eO.Count) or 0
      for _eQ = 0, math.min(_eP, 20) - 1 do
        local _eR = _eO[_eQ]
        local _eS = (_eR ~= nil and (_eR.HasValue == nil or _eR.HasValue == true)) and (_eR.handle or _eR) or nil
        if _eS and _eS.IsHostPlayer and _eS:IsHostPlayer() then
          local _eT = _eS.TheActorMeta
          local _eU = _eT and tonumber(_eT.ConfigId)
          if _eU and _eU > 0 then
            return _eU
          end
        end
      end
    end
    return nil
  end)
  return (_eV and type(_eW) == 'number' and _eW > 0) and _eW or nil
end
