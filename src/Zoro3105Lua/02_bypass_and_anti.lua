-- ============================================================================
-- ZORO 3105 • V2 (No-Auth) — Module 02: Bypass & Anti-Report Protection
-- AOV 1.64.1 (com.garena.game.kgvn) CS.* bypasses in pure editable Lua.
-- ============================================================================

local ZORO_BYPASS = rawget(_G, 'ZORO_BYPASS') or { installed = false }
rawset(_G, 'ZORO_BYPASS', ZORO_BYPASS)

do
  local function resolveClass(nsTable, clsName)
    local ok, cls = pcall(function()
      return nsTable and nsTable[clsName] or nil
    end)
    if ok and cls ~= nil then return cls end
    return nil
  end

  local function safeHook(clsName, methodName, fn)
    pcall(function()
      if not xlua or not xlua.hotfix then return end
      local gs = CS and CS.Assets and CS.Assets.Scripts and CS.Assets.Scripts.GameSystem
      local fw = CS and CS.Assets and CS.Assets.Scripts and CS.Assets.Scripts.Framework
      local cls = resolveClass(gs, clsName)
        or resolveClass(fw, clsName)
        or resolveClass(CS, clsName)
      if cls ~= nil then
        pcall(xlua.hotfix, cls, methodName, fn)
      end
    end)
  end

  local function silenceTLog()
    pcall(function()
      if type(_G.TLog) == 'table' and type(_G.TLog.Send) == 'function' then
        _G.TLog.Send = function() end
      end
    end)
    pcall(function()
      if not xlua or not xlua.hotfix then return end
      local candidates = {
        CS and CS.TLog,
        CS and CS.Apollo and CS.Apollo.TLog,
        CS and CS.Assets and CS.Assets.Scripts and CS.Assets.Scripts.GameSystem and CS.Assets.Scripts.GameSystem.TLog,
        CS and CS.Assets and CS.Assets.Scripts and CS.Assets.Scripts.Framework and CS.Assets.Scripts.Framework.TLog,
      }
      for i = 1, #candidates do
        local cls = candidates[i]
        if cls ~= nil then
          pcall(xlua.hotfix, cls, 'Send', function() end)
        end
      end
    end)
  end

  function ZORO_BYPASS.install()
    if ZORO_BYPASS.installed then return end
    ZORO_BYPASS.installed = true

    local cfg = rawget(_G, 'ZORO_CFG') or {}

    -- 1. Bypass CBattleResourceCheckSystem (file/resource integrity & unsync check)
    if cfg.bypassResource ~= false then
      safeHook('CBattleResourceCheckSystem', 'DoLocalFix', function(self)
        local c = rawget(_G, 'ZORO_CFG')
        if not c or c.bypassResource ~= false then return end
      end)
      safeHook('CBattleResourceCheckSystem', 'ReportRepairResult', function(self, res)
        local c = rawget(_G, 'ZORO_CFG')
        if not c or c.bypassResource ~= false then return end
      end)
      safeHook('CBattleResourceCheckSystem', 'CheckLastGameUnsync', function(self)
        local c = rawget(_G, 'ZORO_CFG')
        if not c or c.bypassResource ~= false then return false end
        return false
      end)
      safeHook('CBattleResourceCheckSystem', 'OnEnterLobby', function(self, param)
        local c = rawget(_G, 'ZORO_CFG')
        if not c or c.bypassResource ~= false then return end
      end)
    end

    -- 2. Bypass privacy / host profile checks
    if cfg.bypassPrivacy ~= false then
      safeHook('CRoleInfoManager', 'IsPrivaceOn', function(self, a, b)
        local c = rawget(_G, 'ZORO_CFG')
        if not c or c.bypassPrivacy ~= false then return false end
        return false
      end)
      safeHook('CPlayerProfile', 'get_IsHostProfile', function(self)
        local c = rawget(_G, 'ZORO_CFG')
        if not c or c.bypassPrivacy ~= false then return true end
        return true
      end)
    end

    -- 3. Skip live-event intro video blocks
    safeHook('CLiveEventSystem', 'FinishIntroVideo', function(self, ...)
      return true
    end)

    -- 4. Silence TLog telemetry
    silenceTLog()
  end
end
