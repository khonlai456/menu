
local function b64dec(data)
  local b = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
  local lut = {}
  for i = 1, 64 do lut[string.byte(b, i)] = i - 1 end
  local out = {}
  local n = #data
  local k = 0
  for i = 1, n, 4 do
    local c1 = lut[string.byte(data, i)]
    local c2 = lut[string.byte(data, i + 1)]
    local c3 = lut[string.byte(data, i + 2)]
    local c4 = lut[string.byte(data, i + 3)]
    if c1 and c2 then
      local v = c1 * 262144 + c2 * 4096 + (c3 or 0) * 64 + (c4 or 0)
      local b1 = math.floor(v / 65536) % 256
      local b2 = math.floor(v / 256) % 256
      local b3 = v % 256
      k = k + 1
      if c3 and c4 then
        out[k] = string.char(b1, b2, b3)
      elseif c3 then
        out[k] = string.char(b1, b2)
      else
        out[k] = string.char(b1)
      end
    end
  end
  return table.concat(out)
end

local function loadCore()
  if _G.__B8_CORE_LOADED then return true end
  local loader = load or loadstring
  if loader and _B8_CORE_B64 and #_B8_CORE_B64 > 0 then
    local okDec, bin = pcall(b64dec, _B8_CORE_B64)
    if okDec and type(bin) == "string" and #bin > 0 then
      local fn, err = loader(bin, "@b8_core.luac", "bt")
      if not fn then fn, err = loader(bin, "@b8_core.luac") end
      if type(fn) == "function" then
        _G.__B8_CORE_LOADED = true
        local okRun, errRun = pcall(fn)
        if not okRun and _G.MWPLog then
          pcall(_G.MWPLog, "[B8_V2] core run err: " .. tostring(errRun))
        end
        return true
      end
    end
  end
  return false
end

local _V2_GEN = (_G.__B8_V2_GEN or 0) + 1
_G.__B8_V2_GEN = _V2_GEN

local function scheduleNext()
  local tt = safeReq("common.time_ticker")
  if tt and type(tt.AddTimerOnce) == "function" then
    tt.AddTimerOnce(1.0, function()
      if _G.__B8_V2_GEN ~= _V2_GEN then return end
      applySafeBypass()
      if not _G.__B8_CORE_LOADED and isPastLoginScreen() then
        loadCore()
      end
      scheduleNext()
    end)
  elseif tt and type(tt.AddTimer) == "function" then
    if _G.__B8_V2_SHIELD_TIMER and type(tt.RemoveTimer) == "function" then
      pcall(tt.RemoveTimer, _G.__B8_V2_SHIELD_TIMER)
    end
    _G.__B8_V2_SHIELD_TIMER = tt.AddTimer(1.5, function()
      applySafeBypass()
      if not _G.__B8_CORE_LOADED and isPastLoginScreen() then
        loadCore()
      end
    end)
  else
    if isPastLoginScreen() then
      loadCore()
    end
  end
end

scheduleNext()
