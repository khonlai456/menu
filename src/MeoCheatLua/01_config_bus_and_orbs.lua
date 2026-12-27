local state = (type(sessionCtx) == 'table' and sessionCtx.state) or { vms = {} }
local function diag() end
local function _uS(t, k)
local o = {}
for i = 1, #t do
local a, b, r, p = t[i], k, 0, 1
while a > 0 or b > 0 do
local ra, rb = a % 2, b % 2
if ra ~= rb then r = r + p end
a, b, p = (a - ra) * 0.5, (b - rb) * 0.5, p * 2
end
o[i] = string.char(r)
end
return table.concat(o)
end
local _k0 = _uS({31,4,0,97,24,101,125,18,38,39,59,31,54,50,32,54,125,37,98}, 0x53) --[[ 'LWS2K6.AuthLease.v1' ]]
local _k1 = _uS({104,104,100,127,118,101,124,118,120,97,104,100,114,100,100,126,120,121}, 0x37) --[[ '__SHARKAOV_SESSION' ]]
local _k2 = _uS({13,22,18,114,108,23,4,19,8,7,8,4,5}, 0x41) --[[ 'LWS3-VERIFIED' ]]
local _S={_uS({105,114,123,104,113,123,117,108,20,118,83,89,95,84,73,95,20,115,84,73,78,91,86,86,91,78,83,85,84,20,76,11},58) --[[ 'SHARKAOV.License.Installation.v1' ]],_uS({24,3,10,25,0,10,4,29,101,30,2,101,4,57,41,19,101,61,121},75) --[[ 'SHARKAOV.UI.OrbX.v2' ]],_uS({15,20,29,14,23,29,19,10,114,9,21,114,19,46,62,5,114,42,110},92) --[[ 'SHARKAOV.UI.OrbY.v2' ]],_uS({62,37,44,63,38,44,34,59,67,43,8,12,25,67,37,12,14,6,32,12,29,67,27,92},109) --[[ 'SHARKAOV.Feat.HackMap.v1' ]],_uS({124,103,110,125,100,110,96,121,1,105,74,78,91,1,124,71,64,88,108,107,1,89,29},47) --[[ 'SHARKAOV.Feat.ShowCD.v2' ]],_uS({19,8,1,18,11,1,15,22,110,6,37,33,52,110,20,20,19,19,35,47,53,52,110,54,113},64) --[[ 'SHARKAOV.Feat.TTSScout.v1' ]],_uS({2,25,16,3,26,16,30,7,127,23,52,48,37,127,0,36,56,50,58,20,32,36,56,33,127,39,96},81) --[[ 'SHARKAOV.Feat.QuickEquip.v1' ]],_uS({49,42,35,48,41,35,45,52,76,36,7,3,22,76,55,12,14,13,1,9,49,9,11,12,76,20,80},98) --[[ 'SHARKAOV.Feat.UnlockSkin.v2' ]],_uS({32,59,50,33,56,50,60,37,93,53,22,18,7,93,50,26,30,93,5,65},115) --[[ 'SHARKAOV.Feat.Aim.v2' ]],_uS({102,125,116,103,126,116,122,99,27,115,80,84,65,27,116,64,65,90,102,94,92,89,89,27,67,7},53) --[[ 'SHARKAOV.Feat.AutoSkill.v2' ]],_uS({21,14,7,20,13,7,9,16,104,0,35,39,50,104,28,41,41,43,15,34,62,104,48,116},70) --[[ 'SHARKAOV.Feat.ZoomIdx.v2' ]],_uS({4,31,22,5,28,22,24,1,121,17,50,54,35,121,13,56,56,58,1,54,59,121,33,100},87) --[[ 'SHARKAOV.Feat.ZoomVal.v3' ]],_uS({30,1,28,30,9,6,15,70,43,9,5,13,26,9,58,94,43,89,70,36,13,9,27,13},104) --[[ 'vitvang.CameraR6C1.Lease' ]],_uS({121,98,107,120,97,107,101,124,4,127,99,4,121,71,67,94,79,101,88,72,114,4,92,27},42) --[[ 'SHARKAOV.UI.SmiteOrbX.v1' ]],_uS({104,115,122,105,112,122,116,109,21,110,114,21,104,86,82,79,94,116,73,89,98,21,77,10},59) --[[ 'SHARKAOV.UI.SmiteOrbY.v1' ]],_uS({31,4,13,30,7,13,3,26,98,10,41,45,56,98,31,33,37,56,41,0,37,58,41,98,58,125},76) --[[ 'SHARKAOV.Feat.SmiteLive.v1' ]],_uS({14,21,28,15,22,28,18,11,115,8,20,115,31,57,18,47,63,5,115,43,108},93) --[[ 'SHARKAOV.UI.BdOrbX.v1' ]],_uS({61,38,47,60,37,47,33,56,64,59,39,64,44,10,33,28,12,55,64,24,95},110) --[[ 'SHARKAOV.UI.BdOrbY.v1' ]],_uS({99,120,113,98,123,113,127,102,30,118,85,81,68,30,114,84,124,89,70,85,30,70,1},48) --[[ 'SHARKAOV.Feat.BdLive.v1' ]],_uS({18,9,0,19,10,0,14,23,111,20,8,111,0,40,44,14,51,35,25,111,55,112},65) --[[ 'SHARKAOV.UI.AimOrbX.v1' ]],_uS({1,26,19,0,25,19,29,4,124,7,27,124,19,59,63,29,32,48,11,124,36,99},82) --[[ 'SHARKAOV.UI.AimOrbY.v1' ]],_uS({48,43,34,49,40,34,44,53,77,37,6,2,23,77,34,10,14,47,10,21,6,77,21,82},99) --[[ 'SHARKAOV.Feat.AimLive.v1' ]],_uS({39,60,53,38,63,53,59,34,90,33,61,90,49,16,6,21,7,59,6,22,44,90,2,69},116) --[[ 'SHARKAOV.UI.EdrasOrbX.v1' ]],_uS({101,126,119,100,125,119,121,96,24,99,127,24,115,82,68,87,69,121,68,84,111,24,64,7},54) --[[ 'SHARKAOV.UI.EdrasOrbY.v1' ]],_uS({20,15,6,21,12,6,8,17,105,1,34,38,51,105,2,35,53,38,52,11,46,49,34,105,49,118},71) --[[ 'SHARKAOV.Feat.EdrasLive.v1' ]],_uS({11,16,25,10,19,25,23,14,118,13,17,118,30,52,55,23,42,58,0,118,46,105},88) --[[ 'SHARKAOV.UI.FloOrbX.v1' ]],_uS({58,33,40,59,34,40,38,63,71,60,32,71,47,5,6,38,27,11,48,71,31,88},105) --[[ 'SHARKAOV.UI.FloOrbY.v1' ]],_uS({93,66,95,93,74,69,76,5,110,90,94,66,91,5,121,26,19,5},43) --[[ 'vitvang.Equip.R18.' ]],_uS({74,85,72,74,93,82,91,18,121,77,73,85,76,18,110,14,13,18,125,73,72,83,18},60) --[[ 'vitvang.Equip.R21.Auto.' ]],_uS({27,36,57,41,56,46,38,14,37,40,46,38,25,34,31,124,120},77) --[[ 'VitduckCheckToR15' ]],_uS({40,55,42,58,43,61,53,112,15,43,55,61,53,27,47,43,55,46,112,27,48,63,60,50,59,58,112,12,109,109},94) --[[ 'vitduck.QuickEquip.Enabled.R33' ]],_uS({25,6,27,25,14,1,8,65,60,3,6,2,61,89,65,42,60,63,35,10,14,28,10},111) --[[ 'vitvang.SlimR6.ESPLease' ]],_uS({71,88,69,85,68,82,90,31,97,67,94,87,88,93,84,31,116,95,80,83,93,84,85,31,99,3,5},49) --[[ 'vitduck.Profile.Enabled.R24' ]],_uS({52,43,54,38,55,33,41,108,4,55,46,46,17,41,43,44,108,7,44,35,32,46,39,38,108,16,112,122},66) --[[ 'vitduck.FullSkin.Enabled.R28' ]],_uS({37,58,39,37,50,61,52,125,30,54,62,60,33,42,1,101,30,98,125,22,43,39,33,50,32,18,63,63,60,36,54,55},83) --[[ 'vitvang.MemoryR6M1.ExtrasAllowed' ]],_uS({18,13,16,0,17,7,15,74,54,5,10,15,74,54,85,93,74},100) --[[ 'vitduck.Rank.R19.' ]],_uS({3,28,1,3,20,27,18,91,48,27,16,24,12,38,30,28,25,25,6,91,39,67,32,68,91,48,27,20,23,25,16,17},117) --[[ 'vitvang.EnemySkills.R6U1.Enabled' ]],_uS({97,94,67,65,86,89,80,25,114,89,82,90,78,100,92,94,91,91,68,25,101,1,98,6,7},55) --[[ 'Vitvang.EnemySkills.R6U10' ]],_uS({30,33,60,62,41,38,47,27,11,121,5,45,38,61},72) --[[ 'VitvangSC1Menu' ]],_uS({47,48,45,47,56,55,62,119,28,40,44,48,41,119,11,104,97,119,26,29,119},89) --[[ 'vitvang.Equip.R18.CD.' ]],_uS({28,3,30,14,31,9,1,68,59,31,3,9,1,47,27,31,3,26,68,58,24,5,9,68},106) --[[ 'vitduck.QuickEquip.Proc.' ]],_uS({90,69,88,90,77,66,75,2,105,93,89,69,92,2,126,30,25,2,121,95,73,72,2},44) --[[ 'vitvang.Equip.R25.Used.' ]],_uS({18,75,84,73,89,72,94,86,98,94,85,88,94,86,73,82},61) --[[ '/vitduck_checkto' ]],_uS({24,39,58,56,47,32,41,3,43,32,59,28,124,123},78) --[[ 'VitvangMenuR25' ]],_uS({41,54,43,41,62,49,56,113,30,42,43,48,13,105,30,109,113,19,58,62,44,58},95) --[[ 'vitvang.AutoR6A2.Lease' ]],_uS({6,25,4,6,17,30,23,94,54,5,28,28,34,70,54,65,94,62,17,4,25,6,21,60,21,17,3,21},112) --[[ 'vitvang.FullR6F1.NativeLease' ]],_uS({68,91,70,68,83,92,85,28,98,64,93,81,87,65,65,112,71,86,85,87,70,28,127,3,3,28,127,112},50) --[[ 'vitvang.ProcessBudget.M11.MB' ]],_uS({53,42,55,53,34,45,36,109,19,49,44,32,38,48,48,1,54,39,36,38,55,109,14,114,114,109,4,0,17,38,50,54,38,48,55},67) --[[ 'vitvang.ProcessBudget.M11.GCRequest' ]],_uS({7,28,21,6,31,21,27,2,116,2,29,4,116,57,49,58,33,116,38,49,53,48,45},84) --[[ 'SHARKAOV VIP menu ready' ]]}
local host = '@VICTORY'
local installPref = _S[1]
local orbXPref = _S[2]
local orbYPref = _S[3]
local menuUi, _z36
local zoomSteps = {1.0, 1.3, 1.6, 2.0, 3.0}
local featPrefs = {
hackMap = _S[4],
showCd = _S[5],
ttsScout = _S[6],
quickEquip = _S[7],
unlockSkin = _S[8],
aim = _S[9],
autoSkill = _S[10],
checkProfile = 'LWS2K6.Feat.CheckProfile.v1',
zoomIdx = _S[11],
zoomVal = _S[12]
}
local featState = {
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
local liveCamApi = {}
local function liveCamInvoke(method, instance)
if not liveCamApi.emptyArgs then
local sys = CS.System
liveCamApi.defaultFlags = sys.Enum.Parse(typeof(sys.Reflection.BindingFlags), 'Default')
liveCamApi.emptyArgs = sys.Array.CreateInstance(typeof(sys.Object), 0)
end
return method:Invoke(instance, liveCamApi.defaultFlags, nil, liveCamApi.emptyArgs, nil)
end
local function liveCamFindMethod(typ, methodName, isStatic)
local sys = CS.System
local flags = sys.Enum.Parse(typeof(sys.Reflection.BindingFlags),
'DeclaredOnly, Public, NonPublic, Instance, Static')
for _ = 1, 16 do
if not typ then break end
local methods = typ:GetMethods(flags)
for i = 0, methods.Length - 1 do
local m = methods[i]
if tostring(m.Name) == methodName and m.IsStatic == isStatic and m:GetParameters().Length == 0 then
return m
end
end
typ = typ.BaseType
end
return nil
end
local function _z0c(camVal)
pcall(function()
local camType = CS.CameraSystem and typeof(CS.CameraSystem)
if not camType then return end
if not liveCamApi.getter then
liveCamApi.getter = liveCamFindMethod(camType, 'GetInstance', true)
or liveCamFindMethod(camType, 'get_instance', true)
end
if not liveCamApi.getter then return end
local inst = liveCamInvoke(liveCamApi.getter, nil)
if inst == nil then return end
local now = tonumber(E.Time.realtimeSinceStartup) or 0
E.PlayerPrefs.SetFloat(_S[13], (camVal and camVal > 1.01) and (now + 0.75) or 0)
if rawget(_G, '__LWS_NATIVE_V534') == true then
E.PlayerPrefs.SetFloat('LWS2K6.Cam.Lease', (camVal and camVal > 1.01) and (now + 0.90) or 0)
end
local instType = inst:GetType()
if liveCamApi.instType ~= instType or not liveCamApi.refresh then
liveCamApi.instType = instType
liveCamApi.refresh = liveCamFindMethod(instType, 'OnCameraHeightChanged', false)
end
if liveCamApi.refresh then
liveCamInvoke(liveCamApi.refresh, inst)
end
end)
end
local smiteOrbXPref, smiteOrbYPref, smiteLivePref = _S[14], _S[15], _S[16]
local bdOrbXPref, bdOrbYPref, bdLivePref = _S[17], _S[18], _S[19]
local aimOrbXPref, aimOrbYPref, aimLivePref = _S[20], _S[21], _S[22]
local edrasOrbXPref, edrasOrbYPref, edrasLivePref = _S[23], _S[24], _S[25]
local aimTargetModePref = 'LWS2K6.Feat.AimTargetMode.v1'
local aimDrawModePref = 'LWS2K6.Feat.AimDrawMode.v1'
local aimLeadModePref = 'LWS2K6.Feat.AimLeadMode.v1'
local bdTurboPref = 'LWS2K6.Feat.BdTurbo.v1'
local edrasPref = 'LWS2K6.Feat.Edras.v1'
local smiteOrbDrag = { curX = 320, curY = -85, lastDragEndTime = 0 }
local bdOrbDrag = { curX = 320, curY = -22, lastDragEndTime = 0 }
local aimOrbDrag = { curX = 320, curY = 41, lastDragEndTime = 0 }
local edrasOrbDrag = { curX = 320, curY = 104, lastDragEndTime = 0 }
local smiteOrbUi, bdOrbUi, aimOrbUi, edrasOrbUi = nil, nil, nil, nil
local meoEspBoxes, meoQeTurbo, meoEdras, meoCheckTo = nil, nil, nil, nil
local lwsExt = {
_vOk = true,
_vNextChk = 0,
_vExp = 4102444800,
_vIss = 1797407742,
_vChk = 2291592487,
_vWmCrc = 2898471212,
_vDevSig = 0,
_vWmDone = false,
aimNoSightPref = 'LWS2K6.Feat.AimNoSight.v1',
bugSkillPref = 'LWS2K6.Feat.BugSkill.v1',
bugSkill = 0,
meoBugSkill = nil,
floPref = 'LWS2K6.Feat.FloV1.v1',
floLivePref = 'LWS2K6.Feat.FloV1Live.v1',
floOrbXPref = _S[26],
floOrbYPref = _S[27],
floV1 = 0,
floLive = 1,
floOrbDrag = { curX = 320, curY = 167, lastDragEndTime = 0 },
floOrbUi = nil,
meoFlo = nil,
aimActiveSlot = 0,
aimAutoRange = 0,
nextAimSlotScan = 0,
aimBsType = nil,
aimCurSlotFld = nil,
_texHash = '059d1fb5a0105ff2',
espPrefs = {
box       = 'LWS2K6.ESP.Box.v1',
hpBar     = 'LWS2K6.ESP.HpBar.v1',
hpText    = 'LWS2K6.ESP.HpText.v1',
skillCd   = 'LWS2K6.ESP.SkillCd.v1',
heroMm    = 'LWS2K6.ESP.HeroMm.v1',
jungle3d  = 'LWS2K6.ESP.Jungle3d.v1',
jungleMm     = 'LWS2K6.ESP.JungleMm.v1',
enemyBar     = 'LWS2K6.ESP.EnemyBar.v1',
bossBuffOnly = 'LWS2K6.ESP.BossBuffOnly.v1',
},
espSub = {
box = 1, hpBar = 1, hpText = 1, skillCd = 1,
heroMm = 1, jungle3d = 1, soldierMm = 0, jungleMm = 1,
enemyBar = 1, bossBuffOnly = 0,
},
aimLineCfg = { active = false, drawMode = 2, targetMode = 3, noSight = false, speed = 20000, delay = 125, range = 15000 },
}
function lwsExt.syncEsp()
if not meoEspBoxes or not meoEspBoxes.setConfig then return end
local s = lwsExt.espSub
meoEspBoxes.setConfig({
box       = (s.box ~= 0),
hpBar     = (s.hpBar ~= 0),
hpText    = (s.hpText ~= 0),
skillCd   = (s.skillCd ~= 0),
heroMm    = (s.heroMm ~= 0),
jungle3d  = (s.jungle3d ~= 0),
soldierMm    = false,
jungleMm     = (s.jungleMm ~= 0),
enemyBar     = (s.enemyBar ~= 0),
bossBuffOnly = (s.bossBuffOnly ~= 0),
})
end
local function loadOrbPos(drag, xPref, yPref, defX, defY)
pcall(function()
drag.curX = E.PlayerPrefs.GetFloat(xPref, defX)
drag.curY = E.PlayerPrefs.GetFloat(yPref, defY)
end)
end
local function saveOrbPos(drag, xPref, yPref)
pcall(function()
E.PlayerPrefs.SetFloat(xPref, drag.curX)
E.PlayerPrefs.SetFloat(yPref, drag.curY)
E.PlayerPrefs.Save()
end)
end
local function paintMiniOrb(orb, visible, on, tag, onGlow, onRing, onCore, onTxt, onDot)
if not orb then return end
pcall(function()
orb.viewport:SetActive(visible)
if not visible then return end
orb.glow.color = on and onGlow or E.Color(.45, .48, .54, .20)
orb.ring.color = on and onRing or E.Color(.52, .55, .60, .95)
orb.core.color = on and onCore or E.Color(.14, .15, .18, .92)
orb.label.text = on and (tag .. '\nON') or (tag .. '\nOFF')
orb.label.color = on and onTxt or E.Color(.72, .75, .80, 1)
orb.dot.color = on and onDot or E.Color(.82, .24, .28, 1)
end)
end
local function _z22()
paintMiniOrb(
smiteOrbUi, state.session ~= nil and featState.autoSkill ~= 0, featState.smiteLive ~= 0, 'TT',
E.Color(.12, .78, .48, .28), E.Color(.12, .76, .46, 1), E.Color(.07, .24, .16, .96),
E.Color(.85, 1, .92, 1), E.Color(.18, .92, .56, 1)
)
end
local function _z23()
paintMiniOrb(
bdOrbUi, state.session ~= nil and featState.quickEquip ~= 0, featState.bdLive ~= 0, 'BD',
E.Color(.88, .66, .16, .30), E.Color(.85, .62, .14, 1), E.Color(.26, .19, .05, .96),
E.Color(1, .95, .80, 1), E.Color(.98, .78, .22, 1)
)
end
local function _z24()
paintMiniOrb(
aimOrbUi, state.session ~= nil and featState.aim ~= 0, featState.aimLive ~= 0, 'AIM',
E.Color(.14, .66, .94, .30), E.Color(.14, .64, .92, 1), E.Color(.06, .18, .28, .96),
E.Color(.86, .96, 1, 1), E.Color(.24, .82, 1, 1)
)
end
local function _z25()
paintMiniOrb(
edrasOrbUi, state.session ~= nil and featState.edras ~= 0, featState.edrasLive ~= 0, 'EDR',
E.Color(.68, .28, .94, .30), E.Color(.66, .26, .92, 1), E.Color(.18, .07, .28, .96),
E.Color(.94, .86, 1, 1), E.Color(.80, .42, 1, 1)
)
end
function lwsExt.updateFloOrbVisual()
paintMiniOrb(
lwsExt.floOrbUi, state.session ~= nil and lwsExt.floV1 ~= 0, lwsExt.floLive ~= 0, 'FLO',
E.Color(.94, .26, .48, .30), E.Color(.94, .26, .48, 1), E.Color(.28, .06, .14, .96),
E.Color(1, .88, .92, 1), E.Color(1, .42, .60, 1)
)
end
local QE_CATALOG = {
{ key = 'armor',      name = 'Giáp hộ mệnh' },
{ key = 'orb',        name = 'Quả cầu băng sương' },
{ key = 'sickle',     name = 'Liềm đoạt mệnh' },
{ key = 'diminisher', name = 'Thương khung kiếm' },
{ key = 'rock',       name = 'Thuẫn nham thạch' },
{ key = 'hercules',   name = 'Hercules thịnh nộ' },
{ key = 'bow',        name = 'Cung tà ma' },
{ key = 'eclipse',    name = 'Xạ Nhật cung' },
{ key = 'carano',     name = 'Thệ ước Carano' },
{ key = 'stealth',    name = 'Vô ảnh tiễn' },
{ key = 'pain',       name = 'Giáp thống khổ' },
}
local QE_NAMES = {}
for _, item in ipairs(QE_CATALOG) do QE_NAMES[item.key] = item.name end
local QE_P = _S[28]
local QE_LWS = 'LWS2K6.Qe.'
local QE_AUTO = _S[29]
local QE_AUTO_DEF = { orb = 25, rock = 35 }
local QE_KEY_TO_IDX = {}
for idx, item in ipairs(QE_CATALOG) do QE_KEY_TO_IDX[item.key] = idx end
local QE_ID_TO_KEY = {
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
local qeSelCache = {}
local qeSelLoaded = false
local qeOrdCache = nil
local qeAllOrder, qeSelectedOrder, _z28, qeSelectAll
local function _z5c()
if qeSelLoaded then return end
qeSelLoaded = true
pcall(function()
local hasLws = (E.PlayerPrefs.GetInt(QE_LWS .. 'UseInit', 0) == 1)
for _, item in ipairs(QE_CATALOG) do
local k = item.key
local v
if hasLws then
v = (E.PlayerPrefs.GetInt(QE_LWS .. 'Use.' .. k, 0) == 1)
else
v = (E.PlayerPrefs.GetInt(QE_P .. 'Use.' .. k, 1) == 1)
end
qeSelCache[k] = v
E.PlayerPrefs.SetInt(QE_P .. 'Use.' .. k, v and 1 or 0)
E.PlayerPrefs.SetInt(QE_LWS .. 'Use.' .. k, v and 1 or 0)
end
E.PlayerPrefs.SetInt(QE_LWS .. 'UseInit', 1)
E.PlayerPrefs.Save()
end)
end
local function _z61(key)
if type(key) ~= 'string' or not QE_NAMES[key] then return false end
_z5c()
return qeSelCache[key] == true
end
local function _z5f()
return state.session ~= nil and featState.quickEquip ~= 0 and featState.bdLive ~= 0
end
local function _z27(q)
if type(q) ~= 'table' then return end
q.config = nil
q.allConfig = nil
q.nextKind = nil
q.nextFrom = nil
if q.currentKind and not _z61(q.currentKind) then
q.currentKind = nil
end
if q.pending and (not _z61(q.pending.toKind) or not _z61(q.pending.fromKind)) then
q.pending = nil
end
if q.recovery and (not _z61(q.recovery.toKind) or not _z61(q.recovery.fromKind)) then
q.recovery = nil
end
if q.autoPending and not _z61(q.autoPending.key) then
q.autoPending = nil
end
end
qeAllOrder = function()
if type(qeOrdCache) == 'table' and #qeOrdCache == #QE_CATALOG then
local cp = {}
for i = 1, #qeOrdCache do cp[i] = qeOrdCache[i] end
return cp
end
local result, seen = {}, {}
pcall(function()
for i = 1, #QE_CATALOG do
local idx = E.PlayerPrefs.GetInt(QE_P .. 'Order.' .. i, 0)
local item = (idx >= 1 and idx <= #QE_CATALOG) and QE_CATALOG[idx] or nil
local k = item and item.key or ''
if k == '' then
local sk = E.PlayerPrefs.GetString(QE_P .. 'Order.' .. i, '')
if sk ~= '' and QE_NAMES[sk] then k = sk end
end
if k ~= '' and QE_NAMES[k] and not seen[k] then
result[#result + 1] = k
seen[k] = true
end
end
end)
for _, item in ipairs(QE_CATALOG) do
if not seen[item.key] then
result[#result + 1] = item.key
seen[item.key] = true
end
end
qeOrdCache = result
local cp = {}
for i = 1, #result do cp[i] = result[i] end
return cp
end
qeSelectedOrder = function()
local all = qeAllOrder()
local out = {}
for i = 1, #all do
local k = all[i]
if _z61(k) then out[#out + 1] = k end
end
return out
end
local function _z5d(s, id)
local nid = tonumber(id)
if not nid then return nil end
if type(s) == 'table' and type(s.items) == 'table' then
for ck, it in pairs(s.items) do
if type(it) == 'table' and tonumber(it.id) == nid then return ck end
end
end
return QE_ID_TO_KEY[nid]
end
local function _z5e(s, slot)
local nslot = tonumber(slot)
if not nslot or type(s) ~= 'table' or type(s.inventory) ~= 'table' then return nil end
for i = 1, #s.inventory do
local row = s.inventory[i]
if type(row) == 'table' and tonumber(row.slot) == nslot then
return _z5d(s, row.id), tonumber(row.id)
end
end
return nil
end
local function _z63()
local vd = rawget(_G, _S[30])
if type(vd) ~= 'table' then return end
if type(vd.acePermissions) == 'table' then vd.acePermissions.equip = true end
local lq = vd.quickEquip
if type(lq) == 'table' and not lq.__lwsSilenced then
lq.__lwsSilenced = true
lq.pending = nil; lq.recovery = nil; lq.autoPending = nil
lq.tick = function() end
lq.fastTick = function() end
lq.autoPulse = function() return false end
if type(lq.api) == 'table' then
lq.api.sell = function() return false end
lq.api.buy = function() return false end
lq.api.cast = function() return false end
end
end
end
local function _z29()
_z63()
if type(lwsExt.lwsQe) == 'table' then
return lwsExt.lwsQe
end
return nil
end
local function _z26()
local on = _z5f()
pcall(function()
_z63()
local vInt = on and 1 or 0
E.PlayerPrefs.SetInt(_S[31], vInt)
if rawget(_G, '__LWS_NATIVE_V534') == true then
E.PlayerPrefs.SetInt('LWS2K6.Qe.Enabled', vInt)
end
local q = _z29()
if q and type(q.enable) == 'function' then
local curOk, curEn = pcall(q.enabled)
if (not curOk) or (curEn ~= on) then
pcall(q.enable, on)
end
end
E.PlayerPrefs.Save()
end)
end
_z28 = function(key, val)
if not key or not QE_NAMES[key] then return end
local on = (val == true)
_z5c()
qeSelCache[key] = on
pcall(function()
E.PlayerPrefs.SetInt(QE_P .. 'Use.' .. key, on and 1 or 0)
E.PlayerPrefs.SetInt(QE_LWS .. 'Use.' .. key, on and 1 or 0)
E.PlayerPrefs.SetInt(QE_LWS .. 'UseInit', 1)
E.PlayerPrefs.Save()
local q = _z29()
if q then
_z27(q)
if not on then
if type(q.used) == 'table' then q.used[key] = nil end
if type(q.cycleUsed) == 'table' then q.cycleUsed[key] = nil end
if key == 'sickle' then q.sickleWatch = nil end
if type(q.observed) == 'table' then q.observed[key] = nil end
end
end
end)
end
qeSelectAll = function(val)
local on = (val == true)
_z5c()
pcall(function()
for _, item in ipairs(QE_CATALOG) do
qeSelCache[item.key] = on
E.PlayerPrefs.SetInt(QE_P .. 'Use.' .. item.key, on and 1 or 0)
E.PlayerPrefs.SetInt(QE_LWS .. 'Use.' .. item.key, on and 1 or 0)
end
E.PlayerPrefs.SetInt(QE_LWS .. 'UseInit', 1)
E.PlayerPrefs.Save()
local q = _z29()
if q then
_z27(q)
if not on then
q.used = {}; q.cycleUsed = {}; q.sickleWatch = nil; q.observed = {}
end
end
end)
end
local function _z60(key)
pcall(function()
local ord = qeAllOrder()
local moved = false
for i = 2, #ord do
if ord[i] == key then
ord[i], ord[i - 1] = ord[i - 1], ord[i]
moved = true
break
end
end
if not moved then return end
qeOrdCache = ord
for j = 1, #ord do
local cIdx = QE_KEY_TO_IDX[ord[j]] or j
E.PlayerPrefs.SetInt(QE_P .. 'Order.' .. j, cIdx)
end
E.PlayerPrefs.Save()
local q = _z29()
if q then _z27(q) end
end)
end
local function _z5a(key)
local ok, v = pcall(function() return E.PlayerPrefs.GetInt(QE_AUTO .. key .. '.Enabled', 1) == 1 end)
if ok then return v == true end
local q = _z29()
if q and type(q.autoEnabled) == 'function' then
local ok2, v2 = pcall(q.autoEnabled, key)
if ok2 then return v2 == true end
end
return false
end
local function _z62(key, val)
local on = (val == true)
pcall(function()
E.PlayerPrefs.SetInt(QE_AUTO .. key .. '.Enabled', on and 1 or 0)
E.PlayerPrefs.Save()
local q = _z29()
if q and type(q.setAutoEnabled) == 'function' then pcall(q.setAutoEnabled, key, on) end
end)
end
local function _z5b(key)
local def = QE_AUTO_DEF[key] or 25
local ok, v = pcall(function() return E.PlayerPrefs.GetInt(QE_AUTO .. key .. '.Hp', def) end)
if ok and type(v) == 'number' and v >= 5 and v <= 80 then return v end
local q = _z29()
if q and type(q.autoThreshold) == 'function' then
local ok2, v2 = pcall(q.autoThreshold, key)
if ok2 and type(v2) == 'number' then return v2 end
end
return def
end
local function _z64(key, delta)
local cur = _z5b(key)
local nxt = math.max(10, math.min(60, cur + delta))
pcall(function()
E.PlayerPrefs.SetInt(QE_AUTO .. key .. '.Hp', nxt)
E.PlayerPrefs.Save()
local q = _z29()
if q and type(q.setAutoThreshold) == 'function' then pcall(q.setAutoThreshold, key, nxt) end
end)
return nxt
end
local AIM_TARGET_MODES = {
{ id = 0, label = 'Máu ít',   desc = 'Ưu tiên địch ít máu nhất' },
{ id = 1, label = '% HP',     desc = 'Ưu tiên địch % máu thấp nhất' },
{ id = 2, label = 'Gần nhất', desc = 'Ưu tiên địch gần bản thân nhất' },
{ id = 3, label = 'Gần tia',  desc = 'Ưu tiên địch gần tia kỹ năng nhất (Khuyên dùng)' },
}
local AIM_DRAW_MODES = {
{ id = 1, label = 'Luôn hiện', name = 'Luôn hiện' },
{ id = 2, label = 'Khi chiêu', name = 'Khi dùng chiêu' },
{ id = 0, label = 'Tắt tia',   name = 'Tắt đường kẻ' },
}
local AIM_LEAD_MODES = {
{ id = 0, label = 'Chuẩn',    bonus =  0, name = 'Chuẩn (+0ms)' },
{ id = 1, label = 'Ping +40', bonus = 40, name = 'Bù Ping (+40ms)' },
{ id = 2, label = 'Mạnh +75', bonus = 75, name = 'Đón mạnh (+75ms)' },
}
local AIM_HERO_PRESETS = {
[108] = { name = 'Gildur (C2)',       speed = 37500, delay = 400, range = 15000, mask = 4 },
[121] = { name = 'Marja (C2)',        speed = 15300, delay =   0, range =  8700, mask = 4 },
[130] = { name = 'Airi (C1)',         speed = 11100, delay =   0, range = 11500, mask = 2 },
[142] = {
name = 'Natalya (C1/C2)',           speed = 13700, delay =   0, range = 11500, mask = 6,
slots = {
[1] = { speed = 13700, delay =   0, range = 11500 },
[2] = { speed = 11500, delay = 225, range = 13000 },
},
},
[153] = { name = 'Kaine (C2)',        speed = 14200, delay =   0, range =  9500, mask = 4 },
[157] = { name = 'Raz (C2)',          speed = 23400, delay = 250, range = 11700, mask = 4 },
[174] = { name = 'Stuart (C1)',       speed = 29100, delay =   0, range = 16000, mask = 2 },
[175] = { name = 'Grakk (C2)',        speed = 29400, delay = 300, range = 11800, mask = 4 },
[195] = { name = 'Enzo (C2)',         speed = 35900, delay =   0, range =  9700, mask = 4 },
[196] = { name = 'Elsu (C2)',         speed = 62500, delay =  33, range = 25000, mask = 4 },
[504] = { name = 'Wonder Woman (C2)', speed = 23700, delay =  33, range =  9500, mask = 4 },
[521] = { name = 'Florentino (C1)',   speed = 19200, delay =  33, range =  7700, mask = 2 },
[526] = { name = 'Ishar (C1)',        speed = 13600, delay =   0, range =  9500, mask = 2 },
[529] = { name = 'Volkath (C2)',      speed = 13600, delay =   0, range = 10200, mask = 4 },
[538] = { name = 'Iggy (C1)',         speed = 13800, delay =   0, range = 12000, mask = 2 },
[540] = { name = 'Bright (C1)',       speed = 14300, delay =   0, range = 10700, mask = 2 },
[545] = {
name = 'Yue (C1/C2)',               speed = 16900, delay =   0, range = 13000, mask = 6,
slots = {
[1] = { speed = 15000, delay = 0, range =  9000 },
[2] = { speed = 16900, delay = 0, range = 13000 },
},
},
[563] = { name = 'Heino (C1)',        speed = 14400, delay =   0, range = 12500, mask = 2 },
[567] = { name = 'Erin (C1)',         speed = 17500, delay =   0, range = 11200, mask = 2 },
[169] = { name = 'Slimz (C1)',        speed = 15500, delay = 255, range = 19000, mask = 2 },
[106] = { name = 'Krixi (C1)',        speed = 14500, delay = 150, range = 11000, mask = 2 },
[152] = { name = 'Điêu Thuyền (C2)',  speed = 18000, delay = 600, range =  9000, mask = 4 },
[118] = { name = 'Alice (C1)',        speed = 16000, delay = 350, range =  9500, mask = 2 },
[124] = { name = 'Ignis (C1)',        speed = 16500, delay = 120, range =  9500, mask = 2 },
[111] = { name = 'Violet (C1)',       speed = 24000, delay = 120, range = 10500, mask = 2 },
}
local AIM_DEFAULT_PRESET = { name = 'Tự động (Rangeauto)', speed = 0, delay = 40, range = 0, mask = 14 }
local lastAimHeroId = -1
local nextAimHeroScan = 0
local function _z20()
local lm = featState.aimLeadMode
for _, item in ipairs(AIM_LEAD_MODES) do
if item.id == lm then return item.bonus, item.name end
end
return 40, 'Bù Ping (+40ms)'
end
local function _z21()
local dm = featState.aimDrawMode
if dm == 0 or dm == 1 or dm == 2 then return dm end
return 2
end
local function _z1f(aimActive)
local dm = _z21()
local ns = (featState.aimNoSight ~= 0) and 1 or 0
pcall(function()
E.PlayerPrefs.SetInt('iFix.AIM.DrawMode.v1', aimActive and dm or 0)
E.PlayerPrefs.SetInt('iFix.AIM.Lines.v1', (aimActive and dm ~= 0) and 1 or 0)
E.PlayerPrefs.SetInt('iFix.AIM.NoSight.v1', aimActive and ns or 0)
end)
end
local function _z7c(p, slotId)
if p and p.slots and slotId and p.slots[slotId] then
return p.slots[slotId]
end
return p or AIM_DEFAULT_PRESET
end
function lwsExt.getAimLineCfg()
local c = lwsExt.aimLineCfg
local active = (state.session ~= nil and featState.aim ~= 0 and featState.aimLive ~= 0)
c.active = active
if not active then return c end
local dm = _z21()
c.drawMode = dm
if dm ~= 1 and dm ~= 2 then return c end
local p = AIM_HERO_PRESETS[lastAimHeroId] or AIM_DEFAULT_PRESET
local spCfg = _z7c(p, lwsExt.aimActiveSlot)
local leadBonus = _z20()
c.targetMode = featState.aimTargetMode or 3
c.noSight = (featState.aimNoSight ~= 0)
c.speed = spCfg.speed
c.delay = spCfg.delay + leadBonus
local rng = spCfg.range
if (not rng or rng <= 0) and lwsExt.aimAutoRange and lwsExt.aimAutoRange >= 3000 then
rng = lwsExt.aimAutoRange
end
c.range = rng or 0
return c
end
local function _z7d(heroId, slotId)
local p = AIM_HERO_PRESETS[heroId] or AIM_DEFAULT_PRESET
local spCfg = _z7c(p, slotId or lwsExt.aimActiveSlot)
local tm = featState.aimTargetMode
if type(tm) ~= 'number' or tm < 0 or tm > 3 then tm = 3 end
local leadBonus = _z20()
local totalDelay = spCfg.delay + leadBonus
if totalDelay > 800 then totalDelay = 800 end
if totalDelay < 0 then totalDelay = 0 end
pcall(function()
E.PlayerPrefs.SetInt('iFix.AIM.BulletSpeed.v1', spCfg.speed)
E.PlayerPrefs.SetInt('iFix.AIM.CastDelay.v1', totalDelay)
E.PlayerPrefs.SetInt('iFix.AIM.MaxRange.v1', spCfg.range)
E.PlayerPrefs.SetInt('iFix.AIM.SkillMask.v1', p.mask)
E.PlayerPrefs.SetInt('iFix.AIM.TargetMode.v1', tm)
end)
end
lwsExt.aim230Hook = nil
lwsExt.nextAim230Try = 0
lwsExt.aim230Tries = 0
function lwsExt.syncAimFreeIndicator(wantFree, now)
local h = lwsExt.aim230Hook
if h and h.arr and h.idx then
if wantFree then
if not h.unhooked then
if pcall(function() h.arr:SetValue(nil, h.idx) end) then h.unhooked = true end
end
else
if h.unhooked and h.wrapper ~= nil then
if pcall(function() h.arr:SetValue(h.wrapper, h.idx) end) then h.unhooked = false end
end
end
return h.unhooked == true
end
if not wantFree then return false end
local tNow = now or (E and E.Time and E.Time.realtimeSinceStartup) or 0
if tNow < lwsExt.nextAim230Try and tNow >= lwsExt.nextAim230Try - 60.0 then return false end
lwsExt.aim230Tries = (lwsExt.aim230Tries or 0) + 1
local bo = (lwsExt.aim230Tries <= 1 and 2.5) or (lwsExt.aim230Tries == 2 and 6.0) or (lwsExt.aim230Tries == 3 and 15.0) or 30.0
lwsExt.nextAim230Try = tNow + bo
local ok, res = pcall(function()
local wType = nil
local okT1, cls1 = pcall(function() return CS.IFix.ILFixDynamicMethodWrapper end)
if okT1 and cls1 then
local okTo, tt = pcall(typeof, cls1)
if okTo and tt then wType = tt end
end
if not wType then
wType = CS.System.Type.GetType('IFix.ILFixDynamicMethodWrapper, Project_d')
or CS.System.Type.GetType('IFix.ILFixDynamicMethodWrapper, Assembly-CSharp')
end
if not wType then return nil end
local bfType = typeof(CS.System.Reflection.BindingFlags)
local bfStatic = CS.System.Enum.ToObject(bfType, 56)
local bfInst = CS.System.Enum.ToObject(bfType, 52)
local fArr = wType:GetField('wrapperArray', bfStatic)
local fId = wType:GetField('methodId', bfInst)
if not fArr or not fId then return nil end
local arr = fArr:GetValue(nil)
if not arr then return nil end
local len = tonumber(arr.Length) or 0
if len <= 0 then return nil end
local function checkIdx(idx)
if idx < 0 or idx >= len then return nil end
local elem = arr:GetValue(idx)
if elem ~= nil then
local mid = tonumber(fId:GetValue(elem))
if mid == 230 then return elem end
end
return nil
end
local foundElem = checkIdx(6455)
local foundIdx = foundElem and 6455 or nil
if not foundIdx then
for i = 0, len - 1 do
local elem = arr:GetValue(i)
if elem ~= nil then
local mid = tonumber(fId:GetValue(elem))
if mid == 230 then
foundElem = elem
foundIdx = i
break
end
end
end
end
if not foundIdx or not foundElem then return nil end
arr:SetValue(nil, foundIdx)
return { arr = arr, idx = foundIdx, wrapper = foundElem, unhooked = true }
end)
if ok and res then
lwsExt.aim230Hook = res
return true
end
return false
end
function lwsExt.syncAimSlot(now)
if not state.session then return end
if not (lwsExt.aim230Hook and lwsExt.aim230Hook.unhooked) then
pcall(lwsExt.syncAimFreeIndicator, true, now)
end
if featState.aim == 0 or featState.aimLive == 0 then return end
local p = AIM_HERO_PRESETS[lastAimHeroId]
local needSlot = (p ~= nil and p.slots ~= nil)
local needAutoRange = (p == nil and lastAimHeroId > 0)
if not needSlot and not needAutoRange then return end
if now < lwsExt.nextAimSlotScan and now >= lwsExt.nextAimSlotScan - 3.0 then return end
lwsExt.nextAimSlotScan = now + (needSlot and 0.12 or 0.45)
local ok, slotNum, nativeRange = pcall(function()
local asg = CS and CS.Assets and CS.Assets.Scripts and CS.Assets.Scripts.GameSystem
local bsCls = asg and asg.CBattleSystem
local bs = nil
if bsCls and bsCls.GetInstance then bs = bsCls.GetInstance() end
if not bs then return 0, 0 end
local ff = bs.FightForm
local bm = ff and ff.m_skillButtonManager
if not bm then return 0, 0 end
local cur = bm.m_currentSkillSlotType
if cur == nil and lwsExt.aimCurSlotFld == nil then
local bt = bm:GetType()
if bt then
local bf = CS.System.Enum.ToObject(typeof(CS.System.Reflection.BindingFlags), 52)
lwsExt.aimCurSlotFld = bt:GetField('m_currentSkillSlotType', bf) or false
end
end
if cur == nil and lwsExt.aimCurSlotFld then
cur = lwsExt.aimCurSlotFld:GetValue(bm)
end
local sNum = 0
if cur ~= nil then
local st = tostring(cur)
if st == '1' or st == 'SLOT_SKILL_1' or st:find('SKILL_1') then sNum = 1
elseif st == '2' or st == 'SLOT_SKILL_2' or st:find('SKILL_2') then sNum = 2
elseif st == '3' or st == 'SLOT_SKILL_3' or st:find('SKILL_3') then sNum = 3
end
end
local nRange = 0
if needAutoRange and sNum >= 1 and sNum <= 3 then
local ky = CS and CS.Kyrios
local fw = ky and ky.KyriosFramework
local hp = fw and fw.hostLogic and fw.hostLogic.hostPlayer
local cap = hp and (hp.CaptainLinker or hp.Captain)
local h = (cap ~= nil and (cap.HasValue == nil or cap.HasValue == true)) and (cap.handle or cap) or nil
local sc = h and h.SkillControl
local sArr = sc and sc.SkillSlotArray
local slotObj = sArr and sArr[sNum]
local cfg = slotObj and (slotObj.InitSkillCfg or (slotObj.SkillObj and slotObj.SkillObj.cfgData))
local dist = cfg and tonumber(cfg.iMaxAttackDistance)
if dist and dist >= 3000 and dist <= 35000 then nRange = math.floor(dist) end
end
return sNum, nRange
end)
if not ok then return end
if needSlot and slotNum and p.slots[slotNum] and slotNum ~= lwsExt.aimActiveSlot then
lwsExt.aimActiveSlot = slotNum
_z7d(lastAimHeroId, slotNum)
elseif needAutoRange and nativeRange and nativeRange >= 3000 and nativeRange ~= lwsExt.aimAutoRange then
lwsExt.aimAutoRange = nativeRange
end
end
local function _z3d()
local ok, hid = pcall(function()
local ky = CS and CS.Kyrios
local fw = ky and ky.KyriosFramework
if not fw then return nil end
local hl = fw.hostLogic
local hp = hl and hl.hostPlayer
if hp then
local cap = hp.Captain
if cap ~= nil then
local h = (cap.HasValue == nil or cap.HasValue == true) and (cap.handle or cap) or nil
local meta = h and h.TheActorMeta
local cid = meta and tonumber(meta.ConfigId)
if cid and cid > 0 then return cid end
end
end
local am = fw.actorManager
local list = am and am.HeroActors
if list then
local cnt = tonumber(list.Count) or 0
for i = 0, math.min(cnt, 20) - 1 do
local item = list[i]
local h = (item ~= nil and (item.HasValue == nil or item.HasValue == true)) and (item.handle or item) or nil
if h and h.IsHostPlayer and h:IsHostPlayer() then
local meta = h.TheActorMeta
local cid = meta and tonumber(meta.ConfigId)
if cid and cid > 0 then return cid end
end
end
end
return nil
end)
return (ok and type(hid) == 'number' and hid > 0) and hid or nil
end
local function _z1e(now)
if not state.session or featState.aim == 0 or featState.aimLive == 0 then return end
if now < nextAimHeroScan and now >= nextAimHeroScan - 3.0 then return end
nextAimHeroScan = now + 1.50
local hid = _z3d()
if hid and hid ~= lastAimHeroId then
lastAimHeroId = hid
lwsExt.aimActiveSlot = 0
lwsExt.aimAutoRange = 0
_z7d(hid, 0)
elseif not hid and lastAimHeroId == -1 then
lastAimHeroId = 0
_z7d(0)
end
end
local function _z0f()
pcall(function()
E.PlayerPrefs.SetInt('__ifxEnemyEspEnabledV1', 0)
E.PlayerPrefs.SetFloat(_S[32], 0)
E.PlayerPrefs.SetInt(_S[33], 0)
E.PlayerPrefs.SetInt(_S[31], 0)
E.PlayerPrefs.SetInt('iFix.ESP.Enabled.v1', 0)
E.PlayerPrefs.SetInt('iFix.ShowCD.Enabled.v1', 0)
E.PlayerPrefs.SetInt('iFix.ESP.Monster.v1', 0)
E.PlayerPrefs.SetInt(_S[34], 0)
if rawget(_G, '__LWS_NATIVE_V534') == true then
E.PlayerPrefs.SetInt('LWS2K6.Skin.Enabled', 0)
E.PlayerPrefs.SetInt('LWS2K6.Profile.Enabled', 0)
E.PlayerPrefs.SetInt('LWS2K6.Qe.Enabled', 0)
E.PlayerPrefs.SetFloat('LWS2K6.Esp.NLease', 0)
E.PlayerPrefs.SetFloat('LWS2K6.Cam.Lease', 0)
end
E.PlayerPrefs.SetInt('UnlockEvo5', 0)
E.PlayerPrefs.SetInt('iFix.Banner.v1', 0)
E.PlayerPrefs.SetInt('iFix.AIM.Enabled.v1', 0)
E.PlayerPrefs.SetInt('iFix.AIM.DrawMode.v1', 0)
E.PlayerPrefs.SetInt('iFix.AIM.Lines.v1', 0)
E.PlayerPrefs.SetInt('iFix.AIM.NoSight.v1', 0)
if meoEdras then meoEdras.reset() end
if lwsExt.meoFlo then lwsExt.meoFlo.reset() end
_z26()
_z22()
_z23()
_z24()
_z25()
E.PlayerPrefs.SetInt('iFix.AutoBP.Enabled.v1', 0)
E.PlayerPrefs.SetInt('iFix.AutoSmite.Enabled.v1', 0)
E.PlayerPrefs.SetInt('iFix.AutoIce.Enabled.v1', 0)
E.PlayerPrefs.SetFloat('__ifxChatCameraV1', 1.0)
E.PlayerPrefs.SetFloat('iFix.Camera.Zoom.v1', 1.0)
E.PlayerPrefs.Save()
end)
end
local function _z0d()
pcall(function()
featState.hackMap = E.PlayerPrefs.GetInt(featPrefs.hackMap, 1) ~= 0 and 1 or 0
featState.showCd = 0
featState.ttsScout = E.PlayerPrefs.GetInt(featPrefs.ttsScout, 0) ~= 0 and 1 or 0
featState.quickEquip = E.PlayerPrefs.GetInt(featPrefs.quickEquip, 0) ~= 0 and 1 or 0
featState.bdTurbo = E.PlayerPrefs.GetInt(bdTurboPref, 1) ~= 0 and 1 or 0
local tm = E.PlayerPrefs.GetInt(aimTargetModePref, 3)
if tm < 0 or tm > 3 then tm = 3 end
featState.aimTargetMode = tm
local dm = E.PlayerPrefs.GetInt(aimDrawModePref, 2)
if dm < 0 or dm > 2 then dm = 2 end
featState.aimDrawMode = dm
local lm = E.PlayerPrefs.GetInt(aimLeadModePref, 1)
if lm < 0 or lm > 2 then lm = 1 end
featState.aimLeadMode = lm
featState.aimNoSight = E.PlayerPrefs.GetInt(lwsExt.aimNoSightPref, 0) ~= 0 and 1 or 0
lwsExt.bugSkill = E.PlayerPrefs.GetInt(lwsExt.bugSkillPref, 0) ~= 0 and 1 or 0
featState.edras = E.PlayerPrefs.GetInt(edrasPref, 0) ~= 0 and 1 or 0
lwsExt.floV1 = E.PlayerPrefs.GetInt(lwsExt.floPref, 0) ~= 0 and 1 or 0
lwsExt.floLive = E.PlayerPrefs.GetInt(lwsExt.floLivePref, 1) ~= 0 and 1 or 0
for ek, ep in pairs(lwsExt.espPrefs) do
local defVal = (ek == 'bossBuffOnly') and 0 or 1
lwsExt.espSub[ek] = E.PlayerPrefs.GetInt(ep, defVal) ~= 0 and 1 or 0
end
lwsExt.espSub.soldierMm = 0
pcall(E.PlayerPrefs.SetInt, 'LWS2K6.ESP.SoldierMm.v2', 0)
lwsExt.syncEsp()
featState.unlockSkin = E.PlayerPrefs.GetInt(featPrefs.unlockSkin, 0) ~= 0 and 1 or 0
featState.aim = E.PlayerPrefs.GetInt(featPrefs.aim, 0) ~= 0 and 1 or 0
featState.autoSkill = E.PlayerPrefs.GetInt(featPrefs.autoSkill, 0) ~= 0 and 1 or 0
featState.checkProfile = E.PlayerPrefs.GetInt(featPrefs.checkProfile, 0) ~= 0 and 1 or 0
featState.smiteLive = E.PlayerPrefs.GetInt(smiteLivePref, 1) ~= 0 and 1 or 0
featState.bdLive = E.PlayerPrefs.GetInt(bdLivePref, 1) ~= 0 and 1 or 0
featState.aimLive = E.PlayerPrefs.GetInt(aimLivePref, 1) ~= 0 and 1 or 0
featState.edrasLive = E.PlayerPrefs.GetInt(edrasLivePref, 1) ~= 0 and 1 or 0
local z = E.PlayerPrefs.GetInt(featPrefs.zoomIdx, 1)
if z < 1 or z > #zoomSteps then z = 1 end
featState.zoomIdx = z
local zv = E.PlayerPrefs.GetFloat(featPrefs.zoomVal, -1)
if not zv or zv ~= zv or zv < 1.0 then zv = zoomSteps[z] or 1.0 end
zv = math.floor(math.max(1.0, math.min(3.0, zv)) * 10 + 0.5) / 10
featState.zoomVal = zv
end)
end
local function _z39(str)
local h = 2166136261
for i = 1, #str do h = ((h ~ str:byte(i)) * 16777619) & 0xFFFFFFFF end
return h
end
local function _z38(now, force)
lwsExt._vWmDone = true
lwsExt._vOk = true
return true
end
local function _z0e()
if (not state.session) or (not _z38(tonumber(E.Time.realtimeSinceStartup) or 0, true)) then _z0f(); return end
pcall(function()
E.PlayerPrefs.SetInt(featPrefs.hackMap, featState.hackMap)
E.PlayerPrefs.SetInt(featPrefs.showCd, featState.showCd)
E.PlayerPrefs.SetInt(featPrefs.ttsScout, featState.ttsScout)
E.PlayerPrefs.SetInt(featPrefs.quickEquip, featState.quickEquip)
E.PlayerPrefs.SetInt(bdTurboPref, featState.bdTurbo)
E.PlayerPrefs.SetInt(aimTargetModePref, featState.aimTargetMode)
E.PlayerPrefs.SetInt(aimDrawModePref, featState.aimDrawMode)
E.PlayerPrefs.SetInt(aimLeadModePref, featState.aimLeadMode)
E.PlayerPrefs.SetInt(lwsExt.aimNoSightPref, featState.aimNoSight)
E.PlayerPrefs.SetInt(lwsExt.bugSkillPref, lwsExt.bugSkill)
E.PlayerPrefs.SetInt(edrasPref, featState.edras)
E.PlayerPrefs.SetInt(lwsExt.floPref, lwsExt.floV1)
E.PlayerPrefs.SetInt(lwsExt.floLivePref, lwsExt.floLive)
E.PlayerPrefs.SetInt(featPrefs.unlockSkin, featState.unlockSkin)
E.PlayerPrefs.SetInt(featPrefs.aim, featState.aim)
E.PlayerPrefs.SetInt(featPrefs.autoSkill, featState.autoSkill)
E.PlayerPrefs.SetInt(featPrefs.checkProfile, featState.checkProfile)
E.PlayerPrefs.SetInt(featPrefs.zoomIdx, featState.zoomIdx)
E.PlayerPrefs.SetInt('__ifxEnemyEspEnabledV1', 0)
E.PlayerPrefs.SetFloat(_S[32], 0)
E.PlayerPrefs.SetInt(_S[33], featState.checkProfile)
if rawget(_G, '__LWS_NATIVE_V534') == true then
E.PlayerPrefs.SetInt('LWS2K6.Profile.Enabled', featState.checkProfile)
end
E.PlayerPrefs.SetInt('iFix.ESP.Enabled.v1', featState.hackMap)
E.PlayerPrefs.SetInt('iFix.ESP.Monster.v1', 0)
E.PlayerPrefs.SetInt('iFix.ShowCD.Enabled.v1', 0)
E.PlayerPrefs.SetInt(_S[34], featState.unlockSkin)
E.PlayerPrefs.SetInt(_S[35], 1)
if rawget(_G, '__LWS_NATIVE_V534') == true then E.PlayerPrefs.SetInt('LWS2K6.Mem.ExtrasAllowed', 1) end
if rawget(_G, '__LWS_NATIVE_V534') == true then
E.PlayerPrefs.SetInt('LWS2K6.Skin.Enabled', featState.unlockSkin)
E.PlayerPrefs.SetInt('LWS2K6.Qe.Enabled', (featState.quickEquip ~= 0 and featState.bdLive ~= 0) and 1 or 0)
E.PlayerPrefs.SetFloat('LWS2K6.Esp.NLease', 0)
end
E.PlayerPrefs.SetInt('UnlockEvo5', featState.unlockSkin)
E.PlayerPrefs.SetInt('iFix.Banner.v1', featState.unlockSkin)
local aimActive = (featState.aim ~= 0 and featState.aimLive ~= 0)
E.PlayerPrefs.SetInt('iFix.AIM.Enabled.v1', aimActive and 1 or 0)
_z1f(aimActive)
E.PlayerPrefs.SetInt('iFix.AIM.TargetMode.v1', featState.aimTargetMode or 3)
if aimActive then lastAimHeroId = -1; nextAimHeroScan = 0 end
pcall(lwsExt.syncAimFreeIndicator, true)
E.PlayerPrefs.SetInt('iFix.AutoBP.Enabled.v1', featState.autoSkill)
E.PlayerPrefs.SetInt('iFix.AutoBP.Pct.v1', 16)
E.PlayerPrefs.SetInt('iFix.AutoSmite.Enabled.v1', (featState.autoSkill ~= 0 and featState.smiteLive ~= 0) and 1 or 0)
E.PlayerPrefs.SetInt('iFix.AutoSmite.TargetMode.v1', 0)
E.PlayerPrefs.SetInt('iFix.AutoIce.Enabled.v1', featState.autoSkill)
E.PlayerPrefs.SetInt('iFix.AutoIce.Pct.v1', 15)
local camVal = featState.zoomVal or zoomSteps[featState.zoomIdx] or 1.0
camVal = math.floor(math.max(1.0, math.min(3.0, camVal)) * 10 + 0.5) / 10
featState.zoomVal = camVal
E.PlayerPrefs.SetFloat(featPrefs.zoomVal, camVal)
E.PlayerPrefs.SetFloat('__ifxChatCameraV1', camVal)
E.PlayerPrefs.SetFloat('iFix.Camera.Zoom.v1', camVal)
local _mP = _S[35]:sub(1, 19)
E.PlayerPrefs.SetInt(_mP .. 'AutoAllowed', 1)
E.PlayerPrefs.SetInt(_mP .. 'ESPAllowed', 1)
E.PlayerPrefs.SetInt(_S[35], 1)
E.PlayerPrefs.SetInt(_mP .. 'SkinAllowed', 1)
local _nowA = tonumber(E.Time.realtimeSinceStartup) or 0
local _autoLNow = (featState.autoSkill ~= 0) and (_nowA + 0.75) or 0
E.PlayerPrefs.SetFloat(_S[45], _autoLNow)
if rawget(_G, '__LWS_NATIVE_V534') == true then E.PlayerPrefs.SetFloat('LWS2K6.Auto.NLease', _autoLNow) end
_z26()
E.PlayerPrefs.Save()
lwsExt.syncEsp()
if meoEspBoxes and featState.hackMap == 0 and (featState.aim == 0 or featState.aimLive == 0 or (_z21() ~= 1 and _z21() ~= 2)) then meoEspBoxes.clear() end
if menuUi and menuUi.refreshEspTabUI then menuUi.refreshEspTabUI() end
_z22()
_z23()
_z24()
_z25()
lwsExt.updateFloOrbVisual()
_z0c(camVal)
end)
end
_z0f()
local function _z0a()
state.nativeReady = true
end
local function _z35()
local ok, id = pcall(function() return E.PlayerPrefs.GetString(installPref, '') end)
if not ok or type(id) ~= 'string' or #id ~= 32 or not id:match('^%x+$') then
local gok, guid = pcall(function() return S.Guid.NewGuid():ToString('N'):lower() end)
if gok and type(guid) == 'string' and #guid == 32 then
id = guid
else
local dok, dev = pcall(function() return E.SystemInfo.deviceUniqueIdentifier:lower():gsub('[^%x]', '') end)
id = (dok and type(dev) == 'string' and #dev >= 16) and (dev .. string.rep('0', 32)):sub(1, 32) or string.rep('a', 32)
end
pcall(function()
E.PlayerPrefs.SetString(installPref, id)
E.PlayerPrefs.Save()
end)
end
return id
end
local function findUIFont()
local font
for _, name in ipairs({'LegacyRuntime.ttf', 'Arial.ttf'}) do
local found, item = pcall(E.Resources.GetBuiltinResource, typeof(E.Font), name)
if found and item then font = item; break end
end
if not font then
pcall(function()
local fonts = E.Resources.FindObjectsOfTypeAll(typeof(E.Font))
if fonts and fonts.Length > 0 then font = fonts[0] end
end)
end
return assert(font, 'Không tìm thấy phông chữ giao diện.')
end
local spriteCache = {}
local function makeRoundedSprite(key, w, h, radius, border)
if spriteCache[key] then return spriteCache[key] end
local ok, sp = pcall(function()
local tex = E.Texture2D(w, h)
local C, V, R = E.Color, E.Vector2, E.Rect
local r = radius
for y = 0, h - 1 do
local py = y + 0.5
local dy = 0
if py < r then dy = r - py
elseif py > h - r then dy = py - (h - r) end
for x = 0, w - 1 do
local px = x + 0.5
local dx = 0
if px < r then dx = r - px
elseif px > w - r then dx = px - (w - r) end
local dist = math.sqrt(dx * dx + dy * dy)
local alpha = 1.0
if dist > r + 0.6 then
alpha = 0.0
elseif dist > r - 0.6 then
alpha = (r + 0.6 - dist) / 1.2
end
tex:SetPixel(x, y, C(1, 1, 1, alpha))
end
end
tex:Apply()
E.Object.DontDestroyOnLoad(tex)
local s
if border and border > 0 then
local bok, sliced = pcall(function()
return E.Sprite.Create(tex, R(0, 0, w, h), V(0.5, 0.5), 100, 0,
E.SpriteMeshType.FullRect, E.Vector4(border, border, border, border))
end)
if bok and sliced then s = sliced end
end
if not s then
s = E.Sprite.Create(tex, R(0, 0, w, h), V(0.5, 0.5))
end
E.Object.DontDestroyOnLoad(s)
return { sprite = s, sliced = (border and border > 0) }
end)
if ok and sp then
spriteCache[key] = sp
return sp
end
return nil
end
local function getSprites()
return {
card = makeRoundedSprite('card16', 48, 48, 14, 15),
tile = makeRoundedSprite('tile12', 40, 40, 11, 12),
pill = makeRoundedSprite('pill', 56, 28, 13.5, 14),
circle = makeRoundedSprite('circle', 48, 48, 23.5, 0)
}
end
local function applySprite(img, sp)
if not img or not sp or not sp.sprite then return end
pcall(function()
img.sprite = sp.sprite
if sp.sliced then
img.type = E.UI.Image.Type.Sliced
end
end)
end
local function addShadow(go, col, dx, dy)
pcall(function()
local sh = go:AddComponent(typeof(E.UI.Shadow))
sh.effectColor = col
sh.effectDistance = E.Vector2(dx or 0, dy or -2)
end)
end
local orbDrag = {
curX = -465,
curY = 215,
lastDragEndTime = 0
}
local function loadOrbPos()
pcall(function()
orbDrag.curX = E.PlayerPrefs.GetFloat(orbXPref, -465)
orbDrag.curY = E.PlayerPrefs.GetFloat(orbYPref, 215)
end)
end
local function saveOrbPos()
pcall(function()
E.PlayerPrefs.SetFloat(orbXPref, orbDrag.curX)
E.PlayerPrefs.SetFloat(orbYPref, orbDrag.curY)
E.PlayerPrefs.Save()
end)
end
local function _z01(isEnabledFn, getAimLineCfgFn)
local U = CS.UnityEngine
local M = {
cfg = {
box = true,
hpBar = true,
hpText = true,
skillCd = true,
heroMm = true,
jungle3d = true,
soldierMm = false,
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
_eLut = {41054,47734,1491,64049},
colJBoss = U.Color(1.0, 0.78, 0.12, 1.0),
colJBuff = U.Color(0.22, 0.84, 1.0, 1.0),
colJSmall = U.Color(1.0, 0.36, 0.36, 1.0),
colUltReady = U.Color(0.14, 0.94, 0.24, 1.0),
colUltCd = U.Color(0.18, 0.22, 0.28, 0.92),
colBarHp = U.Color(0.32, 0.86, 1.0, 1.0),
colDeadRim = U.Color(0.36, 0.38, 0.44, 0.85),
bossIds = { [7050]=true, [7051]=true, [70504]=true, [70514]=true },
buffIds = { [7009]=true, [7010]=true, [7011]=true, [7012]=true, [7024]=true, [70092]=true, [70093]=true },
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
maxViews = 34,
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
atlasTag = '855faba0f15b73fa',
shown = 0,
skillsShown = 0,
minimapShown = 0,
busy = false,
world = nil,
source = nil,
scale = 1,
kinds = { 'heroes', 'jungle' },
limits = { heroes = 5, jungle = 28 },
minInterval = 0.012,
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
local COL_HERO       = U.Color(1.0,  0.22, 0.28, 1.0)
local COL_HP_BG      = U.Color(0.02, 0.02, 0.02, 0.94)
local COL_HP_HIGH    = U.Color(0.20, 1.0,  0.25, 1.0)
local COL_HP_MID     = U.Color(1.0,  0.82, 0.10, 1.0)
local COL_HP_LOW     = U.Color(1.0,  0.18, 0.15, 1.0)
local COL_WHITE      = U.Color(1.0,  1.0,  1.0,  1.0)
local COL_ICON_DIM   = U.Color(0.42, 0.42, 0.46, 1.0)
local COL_ICON_MISS  = U.Color(0.16, 0.21, 0.28, 1.0)
local COL_BDR_READY  = U.Color(0.16, 0.78, 0.44, 0.96)
local COL_BDR_CD     = U.Color(0.24, 0.30, 0.40, 0.96)
local COL_BDR_EST    = U.Color(0.86, 0.58, 0.16, 0.96)
local COL_CD_BG      = U.Color(0.02, 0.03, 0.05, 0.68)
local COL_TXT_EST    = U.Color(1.0,  0.78, 0.30, 1.0)
local COL_AIM_SIGHT  = U.Color(0.16, 1.0,  0.46, 0.90)
local COL_AIM_FOG    = U.Color(1.0,  0.72, 0.16, 0.90)
local MAX_MM_DOTS    = 48
local MAX_SOLDIERS   = 32
local EQUIPPED_SPELL_KINDS = {
[2] = true, [5] = true, [6] = true, [7] = true, [8] = true,
[9] = true, [10] = true, [11] = true, [12] = true, [16] = true, [17] = true,
}
local math_abs   = math.abs
local math_ceil  = math.ceil
local math_exp   = math.exp
local math_floor = math.floor
local math_max   = math.max
local math_min   = math.min
local math_sqrt  = math.sqrt
local math_atan2 = math.atan2 or math.atan
local RAD2DEG    = 57.29577951308232
local math_huge  = math.huge
local tostring   = tostring
local tonumber   = tonumber
local function rawGet(o, k) return o[k] end
local function call0(o, m) return o[m](o) end
local function call1(o, m, a) return o[m](o, a) end
local function call2(o, m, a, b) return o[m](o, a, b) end
local function callToInt(v) return v:ToInt() end
local function callEqualsNil(o) return o:Equals(nil) end
local function getItem(list, i) return list:get_Item(i) end
local function getLinkerById(id) return CS.Kyrios.Actor.VActorHelper.GetActorLinker(id) end
M._tv3 = U.Vector3(0, 0, 0)
M._tv2 = U.Vector2(0, 0)
M._v3m = pcall(function() M._tv3.x = 1; M._tv3.y = 2; M._tv3.z = 3 end) and M._tv3.x == 1
M._v2m = pcall(function() M._tv2.x = 1; M._tv2.y = 2 end) and M._tv2.x == 1
local function v3(x, y, z)
if M._v3m then local t = M._tv3; t.x, t.y, t.z = x, y, z; return t end
return U.Vector3(x, y, z)
end
local function v2(x, y)
if M._v2m then local t = M._tv2; t.x, t.y = x, y; return t end
return U.Vector2(x, y)
end
local function _z6d(cam, x, y, z) return cam:WorldToScreenPoint(v3(x, y, z)) end
local function setActive(go, flag) go:SetActive(flag) end
local function getSkillSlot(ctrl, slotEnum) return ctrl:GetSkillSlot(slotEnum) end
local function mmPos2(mmSys, x, y, z) return mmSys.Set3DUIWorldPos_ByScreenPoint(v3(x, y, z), true) end
local function mmPos4(mmSys, x, y, z) return mmSys.Set3DUIWorldPos_ByScreenPoint(v3(x, y, z), true, 0, 0) end
local function mmPos4Ex(mmSys, x, y, z, isMini) return mmSys.Set3DUIWorldPos_ByScreenPoint(v3(x, y, z), isMini, 0, 0) end
local function formatHpCompact(hp)
if not hp or hp <= 0 then return '' end
if hp >= 1000 then
return string.format('%.1fk', hp / 1000)
end
return tostring(math_floor(hp + 0.5))
end
local function setTfPos(tf, v) tf.position = v end
local function _z6c(hud, ratio) hud:UpdateMiniMapHeroHpValue(ratio) end
local memberCache, memberCount = {}, 0
local function safeRefl(o, k)
local kind = o:GetType()
local cacheKey = tostring(kind.FullName) .. ':' .. k
local info = memberCache[cacheKey]
if info == nil then
local scan = kind
for _ = 1, 8 do
if not scan then break end
local fld = scan:GetField(k, 52)
if fld then info = { field = fld }; break end
local prop = scan:GetProperty(k, 52)
if prop then info = { property = prop }; break end
scan = scan.BaseType
end
if memberCount >= 64 then memberCache = {}; memberCount = 0 end
memberCache[cacheKey] = info or false
memberCount = memberCount + 1
end
if info and info.field then return info.field:GetValue(o) end
if info and info.property then return info.property:GetValue(o, nil) end
end
local function safe(o, k)
if o == nil then return nil end
local ok, v = pcall(rawGet, o, k)
if ok and v ~= nil then return v end
if type(k) ~= 'string' then return nil end
local good, res = pcall(safeRefl, o, k)
if good then return res end
end
local function fast(o, k)
if o == nil then return nil end
local ok, v = pcall(rawGet, o, k)
if ok then return v end
end
