-- ============================================================================
-- ZORO 3105 • V2 (No-Auth) — Module 01: Config & Runtime Bus
-- Full config defaults, clamping, and PlayerPrefs persistence.
-- ============================================================================

local function getPlayerPrefs()
  local ok, pp = pcall(function()
    return CS and CS.UnityEngine and CS.UnityEngine.PlayerPrefs
  end)
  if ok and pp ~= nil then return pp end
  return nil
end

local bus = rawget(_G, '__y38_bus')
if type(bus) ~= 'table' then
  bus = {}
  rawset(_G, '__y38_bus', bus)
end

-- Always-active No-Auth bus state
bus.y38_ok  = true
bus.y38_sig = 'ZORO3105_NOAUTH'
bus.y38_mac = 'AST_NOAUTH'
bus.y38_exp = 4102444800 -- 2100-01-01 UTC

local DEFAULTS = {
  version = '3105-V2-LUA',
  patch   = '1.64.1',

  -- UI state
  menuOpen  = false,
  activeTab = 1, -- 1=Hackmap/Cam, 2=AIM/Auto, 3=Skin, 4=BaoMat/ToCao, 5=Bypass
  menuPosX  = 165,
  menuPosY  = 90,
  pillPosX  = 20,
  pillPosY  = 120,

  -- Tab 1: Hackmap & Cam
  hackmap        = true,
  camZoomEnabled = false,
  camZoomRate    = 1.35,

  -- Tab 2: AIM & Auto
  aimEnabled     = false,
  aimQuickBtn    = false,
  aimDrawLine    = true,
  aimTargetMode  = 0, -- 0=Máu Thấp, 1=Gần Nhất, 2=Sát Thương Cao
  autoSmite      = false,
  autoBuy        = false,

  -- Tab 3: Skin & Ngoại Trang
  unlockSkin     = true,
  hideSettleSkin = true,
  killNotifyMod  = false,
  soldierSkinOn  = false,
  soldierSkinId  = 0, -- 0=Mặc Định, 1=Conan, 2=Cinnamon, 3=Goblin, 4=Titan, 5=Turbo

  -- Tab 4 & 5: Bảo Mật, Tố Cáo & Bypass
  autoScanReport = true,
  bypassResource = true,
  bypassPrivacy  = true,
}

local ZORO_CFG = rawget(_G, 'ZORO_CFG')
if type(ZORO_CFG) ~= 'table' then
  ZORO_CFG = {}
end
for k, v in pairs(DEFAULTS) do
  if ZORO_CFG[k] == nil then
    ZORO_CFG[k] = v
  end
end
rawset(_G, 'ZORO_CFG', ZORO_CFG)

local PREF_KEYS = {
  activeTab      = 'iFix.Menu.Tab.v1',
  menuPosX       = 'iFix.Menu.PosX.v1',
  menuPosY       = 'iFix.Menu.PosY.v1',
  pillPosX       = 'iFix.Menu.PillX.v1',
  pillPosY       = 'iFix.Menu.PillY.v1',

  hackmap        = 'iFix.MapAOV.Enabled.v1',
  camZoomEnabled = 'iFix.Camera.ZoomEnabled.v1',
  camZoomRate    = 'iFix.Camera.Zoom.v1',

  aimEnabled     = 'iFix.AIM.Enabled.v1',
  aimQuickBtn    = 'iFix.AIM.FloatBtn.v1',
  aimDrawLine    = 'iFix.AIM.Lines.v1',
  aimTargetMode  = 'iFix.AIM.TargetMode.v1',
  autoSmite      = 'iFix.AutoSmite.Enabled.v1',
  autoBuy        = 'iFix.AutoBuy.Enabled.v1',

  unlockSkin     = 'iFix.SkinUnlock.Enabled.v1',
  hideSettleSkin = 'iFix.HideSettleSkin.Enabled.v1',
  killNotifyMod  = 'iFix.Broadcast.ForcedId.v1',
  soldierSkinOn  = 'iFix.SoldierSkin.Enabled.v1',
  soldierSkinId  = 'iFix.SoldierSkin.ForceId.v1',

  autoScanReport = 'iFix.Complaint.Enabled.v1',
  bypassResource = 'iFix.BypassResource.Enabled.v1',
  bypassPrivacy  = 'iFix.BypassPrivacy.Enabled.v1',
}

local function clamp(val, minVal, maxVal)
  if type(val) ~= 'number' then return minVal end
  if val < minVal then return minVal end
  if val > maxVal then return maxVal end
  return val
end

local function readBool(PP, key, fallback)
  if PP.HasKey(key) then
    return PP.GetInt(key, fallback and 1 or 0) == 1
  end
  return fallback
end

local function readInt(PP, key, fallback)
  if PP.HasKey(key) then
    return PP.GetInt(key, fallback)
  end
  return fallback
end

local function readFloat(PP, key, fallback)
  if PP.HasKey(key) then
    return PP.GetFloat(key, fallback)
  end
  return fallback
end

function ZORO_CFG.clampAll()
  ZORO_CFG.activeTab     = math.floor(clamp(tonumber(ZORO_CFG.activeTab) or 1, 1, 5))
  ZORO_CFG.camZoomRate   = clamp(tonumber(ZORO_CFG.camZoomRate) or DEFAULTS.camZoomRate, 1.00, 2.50)
  ZORO_CFG.aimTargetMode = math.floor(clamp(tonumber(ZORO_CFG.aimTargetMode) or 0, 0, 2))
  ZORO_CFG.soldierSkinId = math.floor(clamp(tonumber(ZORO_CFG.soldierSkinId) or 0, 0, 5))
  ZORO_CFG.menuPosX      = tonumber(ZORO_CFG.menuPosX) or DEFAULTS.menuPosX
  ZORO_CFG.menuPosY      = tonumber(ZORO_CFG.menuPosY) or DEFAULTS.menuPosY
  ZORO_CFG.pillPosX      = tonumber(ZORO_CFG.pillPosX) or DEFAULTS.pillPosX
  ZORO_CFG.pillPosY      = tonumber(ZORO_CFG.pillPosY) or DEFAULTS.pillPosY
end

function ZORO_CFG.load()
  pcall(function()
    local PP = getPlayerPrefs()
    if not PP then return end

    ZORO_CFG.activeTab      = readInt(PP, PREF_KEYS.activeTab, DEFAULTS.activeTab)
    ZORO_CFG.menuPosX       = readFloat(PP, PREF_KEYS.menuPosX, DEFAULTS.menuPosX)
    ZORO_CFG.menuPosY       = readFloat(PP, PREF_KEYS.menuPosY, DEFAULTS.menuPosY)
    ZORO_CFG.pillPosX       = readFloat(PP, PREF_KEYS.pillPosX, DEFAULTS.pillPosX)
    ZORO_CFG.pillPosY       = readFloat(PP, PREF_KEYS.pillPosY, DEFAULTS.pillPosY)

    ZORO_CFG.hackmap        = readBool(PP, PREF_KEYS.hackmap, DEFAULTS.hackmap)
    ZORO_CFG.camZoomEnabled = readBool(PP, PREF_KEYS.camZoomEnabled, DEFAULTS.camZoomEnabled)
    ZORO_CFG.camZoomRate    = readFloat(PP, PREF_KEYS.camZoomRate, DEFAULTS.camZoomRate)

    ZORO_CFG.aimEnabled     = readBool(PP, PREF_KEYS.aimEnabled, DEFAULTS.aimEnabled)
    ZORO_CFG.aimQuickBtn    = readBool(PP, PREF_KEYS.aimQuickBtn, DEFAULTS.aimQuickBtn)
    ZORO_CFG.aimDrawLine    = readBool(PP, PREF_KEYS.aimDrawLine, DEFAULTS.aimDrawLine)
    ZORO_CFG.aimTargetMode  = readInt(PP, PREF_KEYS.aimTargetMode, DEFAULTS.aimTargetMode)
    ZORO_CFG.autoSmite      = readBool(PP, PREF_KEYS.autoSmite, DEFAULTS.autoSmite)
    ZORO_CFG.autoBuy        = readBool(PP, PREF_KEYS.autoBuy, DEFAULTS.autoBuy)

    ZORO_CFG.unlockSkin     = readBool(PP, PREF_KEYS.unlockSkin, DEFAULTS.unlockSkin)
    ZORO_CFG.hideSettleSkin = readBool(PP, PREF_KEYS.hideSettleSkin, DEFAULTS.hideSettleSkin)
    ZORO_CFG.killNotifyMod  = readBool(PP, PREF_KEYS.killNotifyMod, DEFAULTS.killNotifyMod)
    ZORO_CFG.soldierSkinOn  = readBool(PP, PREF_KEYS.soldierSkinOn, DEFAULTS.soldierSkinOn)
    ZORO_CFG.soldierSkinId  = readInt(PP, PREF_KEYS.soldierSkinId, DEFAULTS.soldierSkinId)

    ZORO_CFG.autoScanReport = readBool(PP, PREF_KEYS.autoScanReport, DEFAULTS.autoScanReport)
    ZORO_CFG.bypassResource = readBool(PP, PREF_KEYS.bypassResource, DEFAULTS.bypassResource)
    ZORO_CFG.bypassPrivacy  = readBool(PP, PREF_KEYS.bypassPrivacy, DEFAULTS.bypassPrivacy)
  end)
  ZORO_CFG.clampAll()
end

function ZORO_CFG.save()
  ZORO_CFG.clampAll()
  pcall(function()
    local PP = getPlayerPrefs()
    if not PP then return end

    PP.SetInt(PREF_KEYS.activeTab,      ZORO_CFG.activeTab)
    PP.SetFloat(PREF_KEYS.menuPosX,     ZORO_CFG.menuPosX)
    PP.SetFloat(PREF_KEYS.menuPosY,     ZORO_CFG.menuPosY)
    PP.SetFloat(PREF_KEYS.pillPosX,     ZORO_CFG.pillPosX)
    PP.SetFloat(PREF_KEYS.pillPosY,     ZORO_CFG.pillPosY)

    PP.SetInt(PREF_KEYS.hackmap,        ZORO_CFG.hackmap and 1 or 0)
    PP.SetInt(PREF_KEYS.camZoomEnabled, ZORO_CFG.camZoomEnabled and 1 or 0)
    PP.SetFloat(PREF_KEYS.camZoomRate,  ZORO_CFG.camZoomRate)

    PP.SetInt(PREF_KEYS.aimEnabled,     ZORO_CFG.aimEnabled and 1 or 0)
    PP.SetInt(PREF_KEYS.aimQuickBtn,    ZORO_CFG.aimQuickBtn and 1 or 0)
    PP.SetInt(PREF_KEYS.aimDrawLine,    ZORO_CFG.aimDrawLine and 1 or 0)
    PP.SetInt(PREF_KEYS.aimTargetMode,  ZORO_CFG.aimTargetMode)
    PP.SetInt(PREF_KEYS.autoSmite,      ZORO_CFG.autoSmite and 1 or 0)
    PP.SetInt(PREF_KEYS.autoBuy,        ZORO_CFG.autoBuy and 1 or 0)

    PP.SetInt(PREF_KEYS.unlockSkin,     ZORO_CFG.unlockSkin and 1 or 0)
    PP.SetInt(PREF_KEYS.hideSettleSkin, ZORO_CFG.hideSettleSkin and 1 or 0)
    PP.SetInt(PREF_KEYS.killNotifyMod,  ZORO_CFG.killNotifyMod and 1 or 0)
    PP.SetInt(PREF_KEYS.soldierSkinOn,  ZORO_CFG.soldierSkinOn and 1 or 0)
    PP.SetInt(PREF_KEYS.soldierSkinId,  ZORO_CFG.soldierSkinId)

    PP.SetInt(PREF_KEYS.autoScanReport, ZORO_CFG.autoScanReport and 1 or 0)
    PP.SetInt(PREF_KEYS.bypassResource, ZORO_CFG.bypassResource and 1 or 0)
    PP.SetInt(PREF_KEYS.bypassPrivacy,  ZORO_CFG.bypassPrivacy and 1 or 0)

    PP.Save()
  end)
end

function ZORO_CFG.reset()
  for k, v in pairs(DEFAULTS) do
    if k ~= 'menuOpen' then
      ZORO_CFG[k] = v
    end
  end
  ZORO_CFG.save()
end

ZORO_CFG.load()
return ZORO_CFG
