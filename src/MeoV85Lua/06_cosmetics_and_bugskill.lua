local function _v3f2(_v3f3)
  local _v3f4 = CS.System
  local _v3f5 = _v3f4.Enum.Parse(typeof(_v3f4.Reflection.BindingFlags), 'DeclaredOnly, Public, NonPublic, Instance')
  local _v3f6 = _v3f3:GetType()
  for _v3f7 = 1, 16 do
    if not _v3f6 then
      break
    end
    local _v3f8 = _v3f6:GetMethods(_v3f5)
    for _v3f9 = 0, _v3f8.Length - 1 do
      local _v3fa = _v3f8[_v3f9]
      if tostring(_v3fa.Name) == '_CustomReconnect' and not _v3fa.IsStatic and _v3fa:GetParameters().Length == 0 then
        return _v3fa
      end
    end
    _v3f6 = _v3f6.BaseType
  end
end
local function _v3fb(_v3fc, _v3fd)
  local _v3fe = CS.System
  local _v3ff = _v3fe.Enum.Parse(typeof(_v3fe.Reflection.BindingFlags), 'Default')
  local _v400 = _v3fe.Array.CreateInstance(typeof(_v3fe.Object), 0)
  return _v3fc:Invoke(_v3fd, _v3ff, nil, _v400, nil)
end
function _at.createFloV1Combo(_v401)
  local _v402 = {
    heroId = 0,
    nextHeroScan = 0,
    nextTick = 0,
    ref = nil,
    bsType = nil,
    lastS1At = 0,
    lastS2At = 0,
    lastLungeAt = 0,
    pendingS2 = false,
    aaSent = false,
    prevTargetId = 0,
    prevTx = nil,
    prevTz = nil,
    prevTt = 0,
    velX = 0,
    velZ = 0,
    status = 'Đang tắt',
  }
  local _v403 = 521
  local _v404 = 6.0 * 6.0
  local _v405 = 5.5 * 5.5
  local _v406 = 4.9 * 4.9
  local function _v407(_v408, _v409)
    if _v408 == nil then
      return nil
    end
    local _v40a, _v40b = pcall(_e, _v408, _v409)
    return _v40a and _v40b or nil
  end
  local function _v40c(_v40d)
    local _v40e, _v40f, _v410 = pcall(_v40d)
    if _v40e then
      return _v40f, _v410
    end
    return nil
  end
  local function _v411(_v412)
    if _v412 == nil then
      return nil
    end
    local _v413, _v414 = pcall(typeof, _v412)
    return _v413 and _v414 or nil
  end
  local function _v415(_v416)
    if _v416 == nil then
      return nil
    end
    local _v417 = tonumber(_v416)
    if _v417 ~= nil and _v417 == _v417 then
      return _v417
    end
    local _v418 = tonumber(tostring(_v416))
    if _v418 ~= nil and _v418 == _v418 then
      return _v418
    end
    local _v419 = _v407(_v416, 'nValue')
    if _v419 ~= nil then
      local _v41a = tonumber(_v419)
      if _v41a ~= nil and _v41a == _v41a then
        return _v41a
      end
    end
    return nil
  end
  local function _v41b(_v41c)
    local _v41d = _v407(_v407(_v407(CS, 'System'), 'Reflection'), 'BindingFlags')
    if _v41d then
      local _v41e, _v41f = pcall(function ()
        return CS.System.Enum.ToObject(typeof(_v41d), _v41c)
      end)
      if _v41e and _v41f ~= nil then
        return _v41f
      end
    end
    return _v41c
  end
  local function _v420(_v421, _v422, _v423, _v424)
    if not _v421 then
      return nil
    end
    local _v425 = _v424 and 56 or 52
    local _v426, _v427 = pcall(function ()
      return _v421:GetMethods(_v41b(_v425))
    end)
    if not _v426 or not _v427 then
      _v426, _v427 = pcall(function ()
        return _v421:GetMethods()
      end)
    end
    if not _v426 or not _v427 then
      return nil
    end
    local _v428 = tonumber(_v407(_v427, 'Length')) or 0
    for _v429 = 0, _v428 - 1 do
      local _v42a = _v427[_v429]
      if _v42a and _v407(_v42a, 'Name') == _v422 then
        if _v423 == nil then
          return _v42a
        end
        local _v42b, _v42c = pcall(function ()
          return _v42a:GetParameters()
        end)
        if _v42b and _v42c and (tonumber(_v407(_v42c, 'Length')) or -1) == _v423 then
          return _v42a
        end
      end
    end
    return nil
  end
  local function _v42d(_v42e, _v42f, _v430)
    if not _v42e then
      return nil
    end
    local _v431 = _v430 and 56 or 52
    local _v432, _v433 = pcall(function ()
      return _v42e:GetField(_v42f, _v41b(_v431))
    end)
    if _v432 and _v433 then
      return _v433
    end
    return nil
  end
  local function _v434(_v435, _v436, _v437)
    if not _v435 then
      return nil
    end
    local _v438 = _v437 and 56 or 52
    local _v439, _v43a = pcall(function ()
      return _v435:GetProperty(_v436, _v41b(_v438))
    end)
    if _v439 and _v43a then
      return _v43a
    end
    return nil
  end
  local function _v43b(_v43c)
    if _v43c == nil then
      return nil
    end
    if _v407(_v43c, 'HasValue') == false then
      return nil
    end
    return _v407(_v43c, 'handle') or _v43c
  end
  local function _v43d(_v43e)
    local _v43f = _v407(_v43e, 'myTransform')
    local _v440 = _v43f and _v407(_v43f, 'position') or nil
    if _v440 then
      local _v441, _v442, _v443 = tonumber(_v407(_v440, 'x')), tonumber(_v407(_v440, 'y')) or 0, tonumber(_v407(_v440, 'z'))
      if _v441 and _v443 and _v441 == _v441 and _v443 == _v443 then
        return _v441, _v442, _v443
      end
    end
    local _v444 = _v407(_v43e, 'location')
    if _v444 then
      local _v445, _v446, _v447 = tonumber(_v407(_v444, 'x')), tonumber(_v407(_v444, 'y')) or 0, tonumber(_v407(_v444, 'z'))
      if _v445 and _v447 and _v445 == _v445 and _v447 == _v447 then
        return _v445 * 0.001, _v446 * 0.001, _v447 * 0.001
      end
    end
    return nil
  end
  local function _v448(_v449)
    local _v44a, _v44b, _v44c = _v43d(_v449)
    if _v44a and _v44c then
      return _v44a, _v44c
    end
    return nil
  end
  local function _v44d()
    local _v44e = _v407(_v407(_v407(CS, 'Assets'), 'Scripts'), 'GameSystem')
    local _v44f = _v44e and _v407(_v44e, 'CBattleSystem') or nil
    if _v44f and _v411(_v44f) then
      local _v450 = _v407(_v44f, 'instance')
      if _v450 ~= nil then
        return _v450
      end
      local _v451 = _v407(_v44f, 'GetInstance')
      if _v451 ~= nil then
        _v450 = _v40c(_v451)
        if _v450 ~= nil then
          return _v450
        end
      end
    end
    local _v452 = _v402.bsType
    if not _v452 then
      _v452 = (_v44f and _v411(_v44f)) or _v40c(function ()
        return CS.System.Type.GetType('Assets.Scripts.GameSystem.CBattleSystem, Assembly-CSharp')
      end)
      _v402.bsType = _v452
    end
    if not _v452 then
      return nil
    end
    local _v458, _v459 = pcall(function ()
      local _v453 = _v434(_v452, 'instance', true) or _v434(_v452, 'Instance', true)
      if _v453 then
        local _v454 = _v453:GetValue(nil, nil)
        if _v454 ~= nil then
          return _v454
        end
      end
      local _v455 = _v420(_v452, 'GetInstance', 0, true) or _v420(_v452, 'get_instance', 0, true)
      if _v455 then
        local _v456 = _v455:Invoke(nil, nil)
        if _v456 ~= nil then
          return _v456
        end
      end
      local _v457 = _v42d(_v452, 's_instance', true)
      if _v457 then
        return _v457:GetValue(nil)
      end
      return nil
    end)
    return (_v458 and _v459) or nil
  end
  local function _v45a(_v45b)
    if not _v45b then
      return nil
    end
    local _v45c = _v407(_v45b, 'FightForm')
    if not _v45c then
      local _v460, _v461 = pcall(function ()
        local _v45d = _v45b:GetType()
        local _v45e = _v420(_v45d, 'get_FightForm', 0, false)
        if _v45e then
          return _v45e:Invoke(_v45b, nil)
        end
        local _v45f = _v42d(_v45d, '_battleForm', false)
        if _v45f then
          return _v45f:GetValue(_v45b)
        end
        return nil
      end)
      if _v460 then
        _v45c = _v461
      end
    end
    if not _v45c then
      return nil
    end
    local _v462 = _v407(_v45c, 'm_skillButtonManager')
    if not _v462 then
      local _v466, _v467 = pcall(function ()
        local _v463 = _v45c:GetType()
        local _v464 = _v420(_v463, 'get_m_skillButtonManager', 0, false)
        if _v464 then
          return _v464:Invoke(_v45c, nil)
        end
        local _v465 = _v42d(_v463, '<m_skillButtonManager>k__BackingField', false)
        if _v465 then
          return _v465:GetValue(_v45c)
        end
        return nil
      end)
      if _v466 then
        _v462 = _v467
      end
    end
    return _v462
  end
  local function _v468(_v469, _v46a)
    local _v46b = _v469 and _v407(_v469, 'hostPlayer') or nil
    if _v46b then
      local _v46c = _v43b(_v407(_v46b, 'CaptainLinker'))
      if _v46c and _v407(_v46c, 'TheActorMeta') ~= nil then
        return _v46c
      end
      _v46c = _v43b(_v407(_v46b, 'Captain'))
      if _v46c and _v407(_v46c, 'TheActorMeta') ~= nil then
        return _v46c
      end
    end
    local _v46d = _v46a and _v407(_v46a, 'HeroActors') or nil
    if _v46d then
      local _v46e = tonumber(_v407(_v46d, 'Count')) or 0
      for _v46f = 0, math.min(_v46e, 20) - 1 do
        local _v470 = _v43b(_v46d[_v46f])
        if _v470 then
          local _v471, _v472 = pcall(function ()
            return _v470:IsHostPlayer()
          end)
          if _v471 and _v472 == true then
            return _v470
          end
        end
      end
    end
    return nil
  end
  local function _v473()
    if _v402.slotEnum then
      return _v402.slotEnum
    end
    local _v474 = nil
    local _v475, _v476 = pcall(function ()
      return CS.Assets.Scripts.GameLogic.SkillSlotType
    end)
    if _v475 and _v476 then
      _v474 = _v411(_v476)
    end
    if not _v474 then
      local _v477, _v478 = pcall(function ()
        return CS.NucleusDrive.Logic.SkillSlotType
      end)
      if _v477 and _v478 then
        _v474 = _v411(_v478)
      end
    end
    if not _v474 then
      _v474 = _v40c(function ()
        return CS.System.Type.GetType('Assets.Scripts.GameLogic.SkillSlotType, Assembly-CSharp')
      end) or _v40c(function ()
        return CS.System.Type.GetType('NucleusDrive.Logic.SkillSlotType, Assembly-CSharp')
      end)
    end
    if not _v474 then
      return nil
    end
    local _v479, _v47a = pcall(function ()
      return {
        [0] = CS.System.Enum.ToObject(_v474, 0),
        [1] = CS.System.Enum.ToObject(_v474, 1),
        [2] = CS.System.Enum.ToObject(_v474, 2),
        [3] = CS.System.Enum.ToObject(_v474, 3),
      }
    end)
    if _v479 and _v47a then
      _v402.slotEnum = _v47a
    end
    return _v402.slotEnum
  end
  local function _v47b(_v47c, _v47d, _v47e)
    if _v402.ref and _v402.ref.ready then
      return _v402.ref
    end
    if not _v47c or not _v47d then
      return nil
    end
    pcall(function ()
      local _v47f = typeof(CS.System.Object)
      local _v480 = _v402.ref or {
        defaultFlags = _v41b(0),
        args0 = CS.System.Array.CreateInstance(_v47f, 0),
        args1 = CS.System.Array.CreateInstance(_v47f, 1),
        args2 = CS.System.Array.CreateInstance(_v47f, 2),
      }
      local _v481 = _v47c:GetType()
      if not _v480.sendAttack then
        _v480.sendAttack = _v420(_v481, 'SendUseCommonAttack', 2, false)
      end
      if not _v480.reqUseSlot then
        _v480.reqUseSlot = _v420(_v481, 'RequestUseSkillSlot', 1, false)
      end
      if not _v480.readyUseSlot then
        _v480.readyUseSlot = _v420(_v481, 'ReadyUseSkillSlot', 1, false)
      end
      if not _v402.slotEnum and _v480.reqUseSlot then
        local _v482, _v483 = pcall(function ()
          return _v480.reqUseSlot:GetParameters()
        end)
        if _v482 and _v483 and (tonumber(_v407(_v483, 'Length')) or 0) >= 1 then
          local _v484 = _v407(_v483[0], 'ParameterType')
          if _v484 then
            local _v485, _v486 = pcall(function ()
              return {
                [0] = CS.System.Enum.ToObject(_v484, 0),
                [1] = CS.System.Enum.ToObject(_v484, 1),
                [2] = CS.System.Enum.ToObject(_v484, 2),
                [3] = CS.System.Enum.ToObject(_v484, 3),
              }
            end)
            if _v485 and _v486 then
              _v402.slotEnum = _v486
            end
          end
        end
      end
      if not _v402.slotEnum then
        _v473()
      end
      local _v487 = _v47d:GetType()
      if not _v480.sendUseSkill then
        _v480.sendUseSkill = _v420(_v487, 'SendRequestUseSkill', 0, false)
      end
      if not _v480.sendUseSkillDir then
        _v480.sendUseSkillDir = _v420(_v487, 'SendRequestUseSkillDir', 0, false)
      end
      if not _v480.reqUseSkill then
        _v480.reqUseSkill = _v420(_v487, 'RequestUseSkill', 0, false)
      end
      if _v47e and not _v480.ctrlReqSlot then
        local _v488 = _v47e:GetType()
        _v480.ctrlReqSlot = _v420(_v488, 'RequestUseSkillSlot', 1, false)
      end
      _v480.ready = (_v480.sendUseSkill ~= nil or _v480.reqUseSlot ~= nil or _v480.reqUseSkill ~= nil)
      _v402.ref = _v480
    end)
    return (_v402.ref and _v402.ref.ready) and _v402.ref or nil
  end
  local function _v489(_v48a, _v48b, _v48c)
    local _v48d = _v48c or 0
    local _v48e = pcall(function ()
      _v48a:SendUseCommonAttack(_v48b, _v48d)
    end)
    if _v48e then
      return true
    end
    local _v48f = _v402.ref
    if _v48f and _v48f.sendAttack then
      return pcall(function ()
        _v48f.args2:SetValue(CS.System.Convert.ToSByte(_v48b), 0)
        _v48f.args2:SetValue(CS.System.Convert.ToUInt32(_v48d), 1)
        _v48f.sendAttack:Invoke(_v48a, _v48f.defaultFlags, nil, _v48f.args2, nil)
      end)
    end
    return false
  end
  local function _v490(_v491, _v492)
    local _v493 = _v407(_v491, 'SkillSlotArray')
    if _v493 then
      local _v494, _v495 = pcall(function ()
        return _v493[_v492]
      end)
      if _v494 and _v495 ~= nil then
        return _v495
      end
    end
    return nil
  end
  local function _v496(_v497)
    if not _v497 then
      return false
    end
    local _v498, _v499 = pcall(function ()
      return _v497:GetSkillLevel()
    end)
    if _v498 and tonumber(_v499) and tonumber(_v499) <= 0 then
      return false
    end
    local _v49a, _v49b = pcall(function ()
      return _v497:IsEnableSkillSlot()
    end)
    if _v49a and _v49b == false then
      return false
    end
    local _v49c = _v407(_v497, 'IsEnergyEnough')
    if _v49c == false then
      return false
    end
    local _v49d = _v407(_v497, 'IsCDReady')
    if _v49d == false then
      return false
    end
    local _v49e = _v415(_v407(_v497, 'CurSkillCD'))
    if _v49e ~= nil then
      return _v49e <= 0
    end
    return _v49d == true
  end
  local function _v49f(_v4a0)
    if not _v4a0 then
      return 0
    end
    local _v4a1, _v4a2 = pcall(function ()
      return _v4a0:GetCurSkillID()
    end)
    local _v4a3 = _v4a1 and _v415(_v4a2) or nil
    if _v4a3 and _v4a3 > 0 then
      return _v4a3
    end
    _v4a3 = _v415(_v407(_v4a0, 'CurSkillID'))
    if _v4a3 and _v4a3 > 0 then
      return _v4a3
    end
    local _v4a4 = _v407(_v4a0, 'RealSkillObj') or _v407(_v4a0, 'NextSkillObj') or _v407(_v4a0, 'SkillObj')
    if _v4a4 then
      local _v4a5 = _v415(_v407(_v4a4, 'SkillID'))
      if _v4a5 and _v4a5 > 0 then
        return _v4a5
      end
    end
    return 0
  end
  local function _v4a6(_v4a7)
    if not _v4a7 then
      return true
    end
    local _v4a8, _v4a9 = pcall(function ()
      return _v4a7:IsHostCamp()
    end)
    if _v4a8 and type(_v4a9) == 'boolean' then
      return _v4a9
    end
    local _v4aa = _v407(_v4a7, 'IsHostCamp')
    if type(_v4aa) == 'boolean' then
      return _v4aa
    end
    return false
  end
  local function _v4ab(_v4ac, _v4ad, _v4ae, _v4af, _v4b0, _v4b1, _v4b2, _v4b3, _v4b4, _v4b5, _v4b6)
    local _v4b7 = _v402.ref
    if not _v4ae or not _v4b7 then
      return false
    end
    local _v4b8 = _v407(_v4ae, 'skillIndicator')
    local _v4b9 = _v4b8 and _v407(_v4b8, 'useSkillDirection') or nil
    local _v4ba = _v4b8 and _v407(_v4b8, 'useSkillPosition') or nil
    if _v4b8 and _v4b3 and _v4b5 then
      local _v4bb, _v4bc = _v4b3 - _v4b0, _v4b5 - _v4b2
      local _v4bd = math.sqrt(_v4bb * _v4bb + _v4bc * _v4bc)
      if _v4bd > 0.15 then
        local _v4be = CS.UnityEngine.Vector3(_v4bb / _v4bd, 0, _v4bc / _v4bd)
        pcall(function ()
          _v4b8.useSkillDirection = _v4be
        end)
      end
      pcall(function ()
        _v4b8.useSkillPosition = CS.UnityEngine.Vector3(_v4b3, _v4b4 or _v4b1 or 0, _v4b5)
      end)
      if _v4b6 then
        pcall(function ()
          _v4b8:SetUseSkillTarget(_v4b6)
        end)
      end
    end
    local _v4bf = false
    if _v4af == 1 then
      if _v4b7.sendUseSkill then
        _v4bf = pcall(function ()
          _v4b7.sendUseSkill:Invoke(_v4ae, _v4b7.defaultFlags, nil, _v4b7.args0, nil)
        end)
      end
      if (not _v4bf) and _v4b7.reqUseSlot and _v402.slotEnum and _v402.slotEnum[1] then
        _v4bf = pcall(function ()
          _v4b7.args1:SetValue(_v402.slotEnum[1], 0)
          _v4b7.reqUseSlot:Invoke(_v4ac, _v4b7.defaultFlags, nil, _v4b7.args1, nil)
        end)
      end
    else
      if _v402.aaSent then
        _v402.aaSent = false
        _v489(_v4ac, 0, 0)
      end
      local _v4c0 = _v402.slotEnum and _v402.slotEnum[_v4af] or nil
      if _v4b7.reqUseSlot and _v4c0 then
        _v4bf = pcall(function ()
          _v4b7.args1:SetValue(_v4c0, 0)
          _v4b7.reqUseSlot:Invoke(_v4ac, _v4b7.defaultFlags, nil, _v4b7.args1, nil)
        end)
      end
      if (not _v4bf) and _v4b7.reqUseSkill then
        _v4bf = pcall(function ()
          _v4b7.reqUseSkill:Invoke(_v4ae, _v4b7.defaultFlags, nil, _v4b7.args0, nil)
        end)
      end
      if (not _v4bf) and _v4b7.sendUseSkillDir then
        _v4bf = pcall(function ()
          _v4b7.sendUseSkillDir:Invoke(_v4ae, _v4b7.defaultFlags, nil, _v4b7.args0, nil)
        end)
      end
      if (not _v4bf) and _v4b7.ctrlReqSlot and _v4ad and _v4c0 then
        _v4bf = pcall(function ()
          _v4b7.args1:SetValue(_v4c0, 0)
          _v4b7.ctrlReqSlot:Invoke(_v4ad, _v4b7.defaultFlags, nil, _v4b7.args1, nil)
        end)
      end
      if (not _v4bf) and _v4b7.sendUseSkill then
        _v4bf = pcall(function ()
          _v4b7.sendUseSkill:Invoke(_v4ae, _v4b7.defaultFlags, nil, _v4b7.args0, nil)
        end)
      end
    end
    if _v4b8 and _v4b9 ~= nil then
      pcall(function ()
        _v4b8.useSkillDirection = _v4b9
      end)
    end
    if _v4b8 and _v4ba ~= nil then
      pcall(function ()
        _v4b8.useSkillPosition = _v4ba
      end)
    end
    return _v4bf
  end
  local function _v4c1(_v4c2, _v4c3, _v4c4, _v4c5, _v4c6, _v4c7)
    local _v4c8 = _v4c3 and _v407(_v4c3, 'enemyCamp') or nil
    local _v4c9, _v4ca = pcall(function ()
      if _v4c8 ~= nil and _v4c2.GetCampHeroActors then
        return _v4c2:GetCampHeroActors(_v4c8)
      end
      return _v4c2.HeroActors
    end)
    if not _v4c9 then
      _v4ca = _v407(_v4c2, 'HeroActors')
    end
    local _v4cb, _v4cc, _v4cd, _v4ce, _v4cf = nil, _v404, nil, nil, 0
    if _v4ca then
      local _v4d0 = tonumber(_v407(_v4ca, 'Count')) or 0
      for _v4d1 = 0, math.min(_v4d0, 20) - 1 do
        local _v4d2 = _v43b(_v4ca[_v4d1])
        if _v4d2 and _v4d2 ~= _v4c4 and _v407(_v4d2, 'isRecycled') ~= true and not _v4a6(_v4d2) and _v407(_v4d2, 'bVisible') ~= false then
          local _v4d3 = tonumber(_v407(_v4d2, 'ObjID')) or 0
          if _v4d3 ~= _v4c5 then
            local _v4d4 = _v407(_v4d2, 'ActorControl')
            local _v4d5 = _v4d4 and (_v407(_v4d4, 'IsDeadState') == true or _v407(_v4d4, 'IsFakeDead') == true)
            if not _v4d5 then
              local _v4d6 = _v407(_v4d2, 'ValueComponent')
              local _v4d7 = _v4d6 and _v415(_v407(_v4d6, 'actorHp')) or 1
              if _v4d7 and _v4d7 > 0 then
                local _v4d8, _v4d9 = _v448(_v4d2)
                if _v4d8 and _v4d9 then
                  local _v4da, _v4db = _v4d8 - _v4c6, _v4d9 - _v4c7
                  local _v4dc = _v4da * _v4da + _v4db * _v4db
                  if _v4dc < _v4cc and _v4dc > 0.0001 then
                    _v4cc = _v4dc
                    _v4cb = _v4d2
                    _v4cd = _v4d8
                    _v4ce = _v4d9
                    _v4cf = _v4d3
                  end
                end
              end
            end
          end
        end
      end
    end
    if _v4cb then
      return _v4cb, _v4cc, _v4cd, _v4ce, _v4cf, true
    end
    local _v4dd = _v407(_v4c2, 'MonsterActors')
    if _v4dd then
      local _v4de = tonumber(_v407(_v4dd, 'Count')) or 0
      _v4cc = _v405
      for _v4df = 0, math.min(_v4de, 40) - 1 do
        local _v4e0 = _v43b(_v4dd[_v4df])
        if _v4e0 and _v4e0 ~= _v4c4 and _v407(_v4e0, 'isRecycled') ~= true and not _v4a6(_v4e0) and _v407(_v4e0, 'bVisible') ~= false then
          local _v4e1 = _v407(_v4e0, 'ActorControl')
          local _v4e2 = _v4e1 and (_v407(_v4e1, 'IsDeadState') == true or _v407(_v4e1, 'IsFakeDead') == true)
          if not _v4e2 then
            local _v4e3 = _v407(_v4e0, 'ValueComponent')
            local _v4e4 = _v4e3 and _v415(_v407(_v4e3, 'actorHp')) or 1
            if _v4e4 and _v4e4 > 0 then
              local _v4e5, _v4e6 = _v448(_v4e0)
              if _v4e5 and _v4e6 then
                local _v4e7, _v4e8 = _v4e5 - _v4c6, _v4e6 - _v4c7
                local _v4e9 = _v4e7 * _v4e7 + _v4e8 * _v4e8
                if _v4e9 < _v4cc and _v4e9 > 0.0001 then
                  _v4cc = _v4e9
                  _v4cb = _v4e0
                  _v4cd = _v4e5
                  _v4ce = _v4e6
                  _v4cf = tonumber(_v407(_v4e0, 'ObjID')) or 0
                end
              end
            end
          end
        end
      end
    end
    if _v4cb then
      return _v4cb, _v4cc, _v4cd, _v4ce, _v4cf, false
    end
    return nil
  end
  function _v402.reset()
    _v402.heroId = 0
    _v402.nextHeroScan = 0
    _v402.pendingS2 = false
    _v402.prevTargetId = 0
    _v402.prevTx = nil
    _v402.prevTz = nil
    _v402.velX = 0
    _v402.velZ = 0
    if _v402.aaSent then
      _v402.aaSent = false
      local _v4ea = _v44d()
      local _v4eb = _v45a(_v4ea)
      if _v4eb then
        _v489(_v4eb, 0, 0)
      end
    end
    _v402.status = 'Đang tắt'
  end
  function _v402.pulse(_v4ec)
    if not _v401 or _v401() ~= true then
      if _v402.aaSent or _v402.pendingS2 then
        _v402.reset()
      end
      _v402.status = 'Đang tắt'
      return
    end
    if not _v4ec then
      return
    end
    if _v402.heroId ~= 0 and _v402.heroId ~= _v403 then
      if _v4ec < _v402.nextHeroScan and _v4ec >= _v402.nextHeroScan - 3.0 then
        return
      end
      _v402.heroId = 0
    end
    if _v4ec < _v402.nextTick and _v4ec >= _v402.nextTick - 1.0 then
      return
    end
    _v402.nextTick = _v4ec + 0.04
    local _v4ed = _v407(CS, 'Kyrios')
    local _v4ee = _v4ed and _v407(_v4ed, 'KyriosFramework')
    local _v4ef = _v4ee and _v407(_v4ee, 'hostLogic')
    local _v4f0 = _v4ee and _v407(_v4ee, 'actorManager')
    local _v4f1 = (_v4f0 and _v468(_v4ef, _v4f0)) or nil
    if not _v4f1 or _v407(_v4f1, 'isRecycled') == true then
      if _v402.heroId ~= 0 then
        _v402.reset()
      end
      _v402.status = 'Chờ vào trận'
      _v402.nextTick = _v4ec + 0.45
      return
    end
    if _v402.heroId == 0 or _v4ec >= _v402.nextHeroScan then
      _v402.nextHeroScan = _v4ec + 2.0
      local _v4f2 = _v407(_v4f1, 'TheActorMeta')
      local _v4f3 = tonumber(_v407(_v4f2, 'ConfigId')) or tonumber(_v407(_v4f1, 'ConfigId')) or 0
      _v402.heroId = _v4f3
      if _v4f3 ~= _v403 then
        _v402.status = 'Chờ Flo (đang #' .. tostring(_v4f3) .. ')'
        _v402.nextTick = _v4ec + 1.0
        return
      end
    end
    local _v4f4 = _v407(_v4f1, 'ActorControl')
    if _v4f4 and (_v407(_v4f4, 'IsDeadState') == true or _v407(_v4f4, 'IsFakeDead') == true) then
      _v402.pendingS2 = false
      _v402.status = 'Chờ hồi sinh'
      return
    end
    local _v4f5 = _v44d()
    local _v4f6 = _v45a(_v4f5)
    local _v4f7 = _v407(_v4f1, 'SkillControl')
    if not _v4f6 or not _v4f7 then
      return
    end
    local _v4f8, _v4f9 = _v490(_v4f7, 0), _v490(_v4f7, 2)
    if not _v4f9 then
      return
    end
    if not _v47b(_v4f6, _v4f9, _v4f7) then
      return
    end
    local _v4fa, _v4fb, _v4fc = _v43d(_v4f1)
    if not _v4fa or not _v4fc then
      return
    end
    local _v4fd = tonumber(_v407(_v4f1, 'ObjID')) or 0
    local _v4fe, _v4ff, _v500, _v501, _v502 = _v4c1(_v4f0, _v4ef, _v4f1, _v4fd, _v4fa, _v4fc)
    if not _v4fe then
      _v402.pendingS2 = false
      if _v402.aaSent then
        _v402.aaSent = false
        _v489(_v4f6, 0, 0)
      end
      _v402.status = 'Sẵn sàng • Chờ địch <6m'
      return
    end
    if _v402.aaSent and (_v4ec - _v402.lastLungeAt) >= 0.08 then
      _v402.aaSent = false
      _v489(_v4f6, 0, 0)
    end
    local _v503 = _v49f(_v4f8)
    local _v504 = (_v503 == 52103 or _v503 == 52104)
    local _v505 = _v496(_v4f9)
    if _v402.pendingS2 then
      local _v506 = _v4ec - _v402.lastLungeAt
      if _v506 > 0.48 then
        _v402.pendingS2 = false
      elseif _v506 >= 0.13 and _v505 and _v4ff <= _v406 then
        if _v4ab(_v4f6, _v4f7, _v4f9, 2, _v4fa, _v4fb, _v4fc, _v500, _v4fb, _v501, _v4fe) then
          _v402.pendingS2 = false
          _v402.lastS2At = _v4ec
          _v402.status = 'Lướt → Chém C2!'
          return
        end
      end
    end
    if _v504 and _v4ff <= _v405 and (_v4ec - _v402.lastLungeAt) >= 0.22 then
      _v489(_v4f6, 1, _v502)
      _v402.aaSent = true
      _v402.lastLungeAt = _v4ec
      _v402.pendingS2 = true
      _v402.status = 'Đột kích hoa → C2'
      return
    end
    if _v505 and _v4ff <= _v406 and (_v4ec - _v402.lastS2At) >= 0.22 and (_v4ec - _v402.lastLungeAt) >= 0.13 then
      if _v4ab(_v4f6, _v4f7, _v4f9, 2, _v4fa, _v4fb, _v4fc, _v500, _v4fb, _v501, _v4fe) then
        _v402.lastS2At = _v4ec
        _v402.status = 'Chém C2!'
        return
      end
    end
    _v402.status = 'Sẵn sàng • Kéo cần nhặt hoa'
  end
  return _v402
end
local function _v507(_v508, _v509)
  local _v50a = CS.UnityEngine
  local _v50b = _v50a.UI
  local _v50c = {
    heroId = 0,
    nextScan = 0,
    matched = false,
    status = 'Đang tắt',
    patched = {},
    hasPatched = false,
    ref = {},
    vis = nil,
    visShown = false,
    bsType = nil,
  }
  local _v50d = {
    [107] = { name = 'Zephys', slot = 3, rBase = 6.400, rExt = 7.000 },
    [118] = { name = 'Alice', slot = 1, rBase = 8.980, rExt = 9.880 },
    [123] = { name = 'Maloch', slot = 3, rBase = 11.900, rExt = 12.500 },
    [124] = { name = 'Ignis', slot = 2, rBase = 7.980, rExt = 8.420 },
    [137] = { name = 'Paine', slot = 3, rBase = 19.900, rExt = 20.700 },
    [146] = { name = 'Zill', slot = 2, rBase = 6.900, rExt = 7.500 },
    [148] = { name = 'Preyta', slot = 2, rBase = 7.980, rExt = 8.340 },
    [149] = { name = 'Xeniel', slot = 2, rBase = 5.900, rExt = 6.400 },
    [150] = { name = 'Nakroth', slot = 1, rBase = 5.400, rExt = 6.000 },
    [152] = { name = 'Điêu Thuyền', slot = 1, rBase = 7.980, rExt = 8.440 },
    [156] = { name = 'Aleister', slot = 2, rBase = 7.980, rExt = 8.680 },
    [162] = { name = 'Kriknak', slot = 3, rBase = 6.900, rExt = 7.500 },
    [169] = { name = 'Slimz', slot = 2, rBase = 5.900, rExt = 6.300 },
    [171] = { name = 'Cresht', slot = 2, rBase = 6.480, rExt = 6.890 },
    [173] = { name = 'Fennik', slot = 3, rBase = 8.980, rExt = 9.500 },
    [177] = { name = 'Lindis', slot = 2, rBase = 10.980, rExt = 12.070 },
    [187] = { name = 'Arum', slot = 2, rBase = 6.980, rExt = 7.680 },
    [191] = { name = 'Rouie', slot = 2, rBase = 9.980, rExt = 10.460 },
    [510] = { name = 'Liliana', slot = 1, rBase = 7.980, rExt = 8.400 },
    [519] = { name = 'Annette', slot = 1, rBase = 8.980, rExt = 9.580 },
    [523] = { name = "D'Arcy", slot = 2, rBase = 8.980, rExt = 9.600 },
    [531] = { name = 'Keera', slot = 1, rBase = 4.900, rExt = 5.400 },
    [534] = { name = 'Dextra', slot = 2, rBase = 6.480, rExt = 6.900 },
    [536] = { name = 'Aoi', slot = 1, rBase = 5.400, rExt = 6.100 },
    [539] = { name = 'Lorion', slot = 1, rBase = 8.980, rExt = 9.560 },
    [541] = { name = 'Bonnie', slot = 1, rBase = 9.480, rExt = 9.770 },
    [596] = { name = 'Goverra', slot = 2, rBase = 7.900, rExt = 8.780 },
  }
  local function _v50e(_v50f, _v510)
    if _v50f == nil then
      return nil
    end
    return _v50f[_v510]
  end
  local function _v511(_v512, _v513)
    if _v512 == nil then
      return nil
    end
    local _v514, _v515 = pcall(_v50e, _v512, _v513)
    return _v514 and _v515 or nil
  end
  local function _v516(_v517)
    if _v517 == nil then
      return nil
    end
    local _v518 = _v511(_v517, 'HasValue')
    if _v518 == false then
      return nil
    end
    local _v519 = _v511(_v517, 'handle')
    return (_v519 ~= nil) and _v519 or _v517
  end
  local function _v51a(_v51b)
    local _v51c = _v511(_v511(_v511(CS, 'System'), 'Reflection'), 'BindingFlags')
    if _v51c then
      local _v51d, _v51e = pcall(function ()
        return CS.System.Enum.ToObject(typeof(_v51c), _v51b)
      end)
      if _v51d and _v51e ~= nil then
        return _v51e
      end
    end
    return _v51b
  end
  local function _v51f(_v520, _v521)
    if not _v520 then
      return nil
    end
    local _v522, _v523 = pcall(function ()
      return _v520:GetField(_v521, _v51a(52))
    end)
    if _v522 and _v523 ~= nil then
      return _v523
    end
    _v522, _v523 = pcall(function ()
      return _v520:GetField(_v521)
    end)
    return (_v522 and _v523) or nil
  end
  local function _v524(_v525, _v526, _v527)
    local _v528 = _v511(_v525, _v526)
    if _v528 ~= nil then
      return _v528
    end
    local _v529 = _v50c.ref[_v527]
    if _v529 == nil then
      local _v52a, _v52b = pcall(function ()
        return _v525:GetType()
      end)
      _v529 = (_v52a and _v52b) and _v51f(_v52b, _v526) or false
      _v50c.ref[_v527] = _v529
    end
    if _v529 and _v529 ~= false then
      local _v52c, _v52d = pcall(function ()
        return _v529:GetValue(_v525)
      end)
      if _v52c then
        return _v52d
      end
    end
    return nil
  end
  local function _v52e(_v52f, _v530, _v531, _v532)
    local _v533 = pcall(function ()
      _v52f[_v530] = _v532
    end)
    if _v533 then
      return true
    end
    local _v534 = _v50c.ref[_v531]
    if _v534 == nil then
      local _v535, _v536 = pcall(function ()
        return _v52f:GetType()
      end)
      _v534 = (_v535 and _v536) and _v51f(_v536, _v530) or false
      _v50c.ref[_v531] = _v534
    end
    if _v534 and _v534 ~= false then
      return pcall(function ()
        _v534:SetValue(_v52f, _v532)
      end)
    end
    return false
  end
  local function _v537()
    if _v50c.visShown and _v50c.vis and _v50c.vis.root then
      pcall(function ()
        _v50c.vis.root:SetActive(false)
      end)
      _v50c.visShown = false
    end
  end
  local function _v538()
    if _v50c.vis and _v50c.vis.root then
      local _v539 = pcall(function ()
        return _v50c.vis.root.name
      end)
      if _v539 then
        return _v50c.vis
      end
      _v50c.vis = nil
      _v50c.visShown = false
    end
    local _v53a, _v53b = nil, nil
    if type(_v509) == 'function' then
      local _v53c, _v53d, _v53e = pcall(_v509)
      if _v53c then
        _v53a, _v53b = _v53d, _v53e
      end
    end
    if not _v53a then
      return nil
    end
    local _v54c, _v54d = pcall(function ()
      local _v53f, _v540 = _v50a.Vector2, _v50a.Color
      local _v541 = _v50a.GameObject('LwsBugSkillVis', typeof(_v50a.RectTransform))
      local _v542 = _v541:GetComponent(typeof(_v50a.RectTransform))
      _v542:SetParent(_v53a.transform, false)
      _v542.anchorMin, _v542.anchorMax = _v53f(0, 0), _v53f(1, 1)
      _v542.offsetMin, _v542.offsetMax = _v53f(0, 0), _v53f(0, 0)
      local function _v543(_v544, _v545)
        local _v546 = _v50a.GameObject(_v544, typeof(_v50a.RectTransform))
        local _v547 = _v546:GetComponent(typeof(_v50a.RectTransform))
        _v547:SetParent(_v542, false)
        _v547.anchorMin, _v547.anchorMax, _v547.pivot = _v53f(0, 0), _v53f(0, 0), _v53f(0.5, 0.5)
        local _v548 = _v546:AddComponent(typeof(_v50b.Image))
        _v548.color = _v545
        _v548.raycastTarget = false
        return _v547
      end
      local _v549 = _v543('Line', _v540(1.0, 0.88, 0.15, 0.88))
      local _v54a = _v543('Ring', _v540(1.0, 1.0, 1.0, 0.92))
      _v54a.sizeDelta = _v53f(11, 11)
      local _v54b = _v543('Dot', _v540(0.05, 0.90, 1.0, 1.0))
      _v54b.sizeDelta = _v53f(7, 7)
      _v541:SetActive(false)
      return {
        root = _v541,
        canvas = _v53b,
        line = _v549,
        ring = _v54a,
        dot = _v54b
      }
    end)
    if _v54c and _v54d then
      _v50c.vis = _v54d
      return _v54d
    end
    return nil
  end
  local function _v54e(_v54f)
    if _v54f == nil then
      return false
    end
    local _v550, _v551 = pcall(function ()
      return not _v54f:Equals(nil)
    end)
    return _v550 and _v551 == true
  end
  local function _v552(_v553, _v554, _v555, _v556, _v557, _v558)
    local _v559 = _v50c._cam
    if not _v559 or not _v54e(_v559) then
      _v559 = _v511(_v50a.Camera, 'main')
      _v50c._cam = _v559
    end
    if not _v559 then
      _v537()
      return
    end
    local _v55a, _v55b = pcall(function ()
      return _v559:WorldToScreenPoint(_v50a.Vector3(_v553, _v554, _v555))
    end)
    local _v55c, _v55d = pcall(function ()
      return _v559:WorldToScreenPoint(_v50a.Vector3(_v556, _v557, _v558))
    end)
    if not _v55a or not _v55c or not _v55b or not _v55d or (_v55b.z or 0) <= 0.05 or (_v55d.z or 0) <= 0.05 then
      _v537()
      return
    end
    local _v55e = _v538()
    if not _v55e then
      return
    end
    local _v55f = 1.0
    if _v55e.canvas then
      local _v560 = tonumber(_v511(_v55e.canvas, 'scaleFactor'))
      if _v560 and _v560 > 0.05 then
        _v55f = _v560
      end
    end
    local _v561, _v562 = _v55b.x / _v55f, _v55b.y / _v55f
    local _v563, _v564 = _v55d.x / _v55f, _v55d.y / _v55f
    local _v565, _v566 = _v563 - _v561, _v564 - _v562
    local _v567 = math.sqrt(_v565 * _v565 + _v566 * _v566)
    if _v567 < 2 then
      _v537()
      return
    end
    local _v568 = math.atan2 or math.atan
    local _v569 = _v568(_v566, _v565) * 57.2957795
    pcall(function ()
      if not _v50c.visShown then
        _v55e.root:SetActive(true)
        _v50c.visShown = true
      end
      _v55e.line.anchoredPosition = _v50a.Vector2((_v561 + _v563) * 0.5, (_v562 + _v564) * 0.5)
      _v55e.line.sizeDelta = _v50a.Vector2(_v567, 2.5)
      _v55e.line.localEulerAngles = _v50a.Vector3(0, 0, _v569)
      _v55e.ring.anchoredPosition = _v50a.Vector2(_v563, _v564)
      _v55e.dot.anchoredPosition = _v50a.Vector2(_v563, _v564)
    end)
  end
  local function _v56a()
    local _v56b = _v511(CS, 'Kyrios')
    local _v56c = _v56b and _v511(_v56b, 'KyriosFramework')
    if not _v56c then
      return nil
    end
    local _v56d = _v511(_v56c, 'hostLogic')
    local _v56e = _v56d and _v511(_v56d, 'hostPlayer')
    if _v56e then
      local _v56f = _v516(_v511(_v56e, 'CaptainLinker'))
      if _v56f and _v511(_v56f, 'TheActorMeta') ~= nil then
        return _v56f
      end
      _v56f = _v516(_v511(_v56e, 'Captain'))
      if _v56f and _v511(_v56f, 'TheActorMeta') ~= nil then
        return _v56f
      end
    end
    local _v570 = _v511(_v56c, 'actorManager')
    local _v571 = _v570 and _v511(_v570, 'HeroActors')
    if _v571 then
      local _v572 = tonumber(_v511(_v571, 'Count')) or 0
      for _v573 = 0, math.min(_v572, 20) - 1 do
        local _v574 = _v516(_v571[_v573])
        if _v574 then
          local _v575, _v576 = pcall(function ()
            return _v574:IsHostPlayer()
          end)
          if _v575 and _v576 == true then
            return _v574
          end
        end
      end
    end
    return nil
  end
  local function _v577()
    local _v580, _v581 = pcall(function ()
      local _v578 = _v511(_v511(_v511(CS, 'Assets'), 'Scripts'), 'GameSystem')
      local _v579 = _v578 and _v511(_v578, 'CBattleSystem')
      local _v57a = _v579 and (_v511(_v579, 'instance') or (_v511(_v579, 'GetInstance') and _v579.GetInstance()))
      if not _v57a then
        return -1
      end
      local _v57b = _v511(_v57a, 'FightForm')
      local _v57c = _v57b and _v511(_v57b, 'm_skillButtonManager')
      if not _v57c then
        return -1
      end
      local _v57d = _v524(_v57c, 'm_currentSkillSlotType', 'curSlot')
      if _v57d == nil then
        return -1
      end
      local _v57e = tonumber(_v57d)
      if _v57e then
        return _v57e
      end
      local _v57f = tostring(_v57d)
      if _v57f == 'SLOT_SKILL_1' or _v57f:match('SLOT_SKILL_1$') or _v57f:match('SLOT_SKILL_1%D') then
        return 1
      end
      if _v57f == 'SLOT_SKILL_2' or _v57f:match('SLOT_SKILL_2$') or _v57f:match('SLOT_SKILL_2%D') then
        return 2
      end
      if _v57f == 'SLOT_SKILL_3' or _v57f:match('SLOT_SKILL_3$') or _v57f:match('SLOT_SKILL_3%D') then
        return 3
      end
      return -1
    end)
    return (_v580 and type(_v581) == 'number') and _v581 or -1
  end
  local function _v582()
    _v537()
    if not _v50c.hasPatched then
      return
    end
    for _v583, _v584 in pairs(_v50c.patched) do
      if _v584 and _v584.cfg then
        if _v584.origRadius ~= nil then
          _v52e(_v584.cfg, 'iRangeRadius', 'cfgRadius', _v584.origRadius)
        end
        if _v584.origGuide ~= nil then
          _v52e(_v584.cfg, 'iGuideDistance', 'cfgGuide', _v584.origGuide)
        end
      end
      _v50c.patched[_v583] = nil
    end
    _v50c.hasPatched = false
    _v50c.posExtended = false
    _v50c._statusHero = 0
  end
  function _v50c.reset()
    _v582()
    _v50c.heroId = 0
    _v50c.matched = false
    _v50c.nextScan = 0
    _v50c.status = 'Đang tắt'
  end
  function _v50c.pulse(_v585)
    if not _v508() then
      if _v50c.hasPatched or _v50c.visShown then
        _v582()
      end
      _v50c.matched = false
      _v50c.status = 'Đang tắt'
      return
    end
    _v585 = _v585 or (tonumber(_v50a.Time.realtimeSinceStartup) or 0)
    if not _v50c.matched and _v585 < _v50c.nextScan then
      return
    end
    if _v50c.matched and (not _v50c.posExtended) and (not _v50c.visShown) and _v585 < (_v50c.nextPulse or 0) and _v585 >= (_v50c.nextPulse or 0) - 1.0 then
      return
    end
    if _v50c.matched then
      _v50c.nextPulse = (_v50c.posExtended or _v50c.visShown) and 0 or (_v585 + 0.033)
    end
    local _v586 = _v56a()
    if not _v586 then
      if _v50c.hasPatched or _v50c.visShown then
        _v582()
      end
      _v50c.heroId = 0
      _v50c.matched = false
      _v50c.nextScan = _v585 + 0.45
      _v50c.status = 'Chờ vào trận (27 tướng)'
      return
    end
    local _v587 = _v511(_v586, 'TheActorMeta')
    local _v588 = _v587 and tonumber(_v511(_v587, 'ConfigId')) or 0
    if _v588 ~= _v50c.heroId then
      if _v50c.hasPatched or _v50c.visShown then
        _v582()
      end
      _v50c.heroId = _v588
    end
    local _v589 = _v50d[_v588]
    if not _v589 then
      if _v50c.hasPatched or _v50c.visShown then
        _v582()
      end
      _v50c.matched = false
      _v50c.nextScan = _v585 + 0.50
      _v50c.status = 'Tướng hiện tại không trong DS 27 tướng'
      return
    end
    _v50c.matched = true
    local _v58a = _v511(_v586, 'SkillControl')
    local _v58b = _v58a and _v511(_v58a, 'SkillSlotArray')
    local _v58c = _v58b and _v511(_v58b, _v589.slot)
    if not _v58c then
      _v537()
      return
    end
    local _v58d = _v524(_v58c, 'InitSkillCfg', 'initCfg')
    if _v58d then
      local _v58e = tostring(_v58d)
      local _v58f = _v50c.patched[_v58e]
      local _v590 = tonumber(_v524(_v58d, 'iMaxAttackDistance', 'cfgMaxAtk'))
      local _v591 = tonumber(_v524(_v58d, 'iGuideDistance', 'cfgGuide'))
      local _v592 = tonumber(_v524(_v58d, 'iRangeRadius', 'cfgRadius'))
      if not _v58f then
        _v58f = { cfg = _v58d, origRadius = _v592, origGuide = _v591 }
        _v50c.patched[_v58e] = _v58f
        _v50c.hasPatched = true
      end
      if _v590 and _v591 and _v591 ~= _v590 then
        _v52e(_v58d, 'iGuideDistance', 'cfgGuide', math.floor(_v590))
      end
      if _v58f.origRadius and _v58f.origRadius > 0 then
        local _v593 = math.floor(_v58f.origRadius * (_v589.rExt / _v589.rBase))
        if _v592 ~= _v593 then
          _v52e(_v58d, 'iRangeRadius', 'cfgRadius', _v593)
        end
      end
    end
    if _v50c._statusHero ~= _v588 then
      _v50c._statusHero = _v588
      _v50c.status = string.format('BẬT: %s (C%d • %.2f→%.2fm)', _v589.name, _v589.slot, _v589.rBase, _v589.rExt)
    end
    local _v594 = _v524(_v58c, 'skillIndicator', 'slotInd')
    if not _v594 then
      _v537()
      return
    end
    local _v595 = _v524(_v594, 'useOffsetPosition', 'indOff')
    if not _v595 then
      _v537()
      return
    end
    local _v596, _v597, _v598 = tonumber(_v511(_v595, 'x')) or 0, tonumber(_v511(_v595, 'y')) or 0, tonumber(_v511(_v595, 'z')) or 0
    local _v599 = math.sqrt(_v596 * _v596 + _v598 * _v598)
    if _v599 <= _v589.rBase then
      if _v50c.posExtended then
        local _v59a = _v511(_v586, 'groundPosition') or _v511(_v586, 'position')
        if not _v59a then
          local _v59b = _v511(_v586, 'myTransform') or _v511(_v586, 'transform')
          _v59a = _v59b and _v511(_v59b, 'position')
        end
        if _v59a then
          local _v59c, _v59d, _v59e = tonumber(_v511(_v59a, 'x')) or 0, tonumber(_v511(_v59a, 'y')) or 0, tonumber(_v511(_v59a, 'z')) or 0
          _v52e(_v594, 'useSkillPosition', 'indPos', _v50a.Vector3(_v59c + _v596, _v59d + _v597, _v59e + _v598))
        end
        _v50c.posExtended = false
      end
      _v537()
      return
    end
    local _v59f = math.sqrt(_v596 * _v596 + _v597 * _v597 + _v598 * _v598)
    if _v59f > 0.0001 then
      local _v5a0 = _v589.rExt / _v59f
      _v596, _v597, _v598 = _v596 * _v5a0, _v597 * _v5a0, _v598 * _v5a0
    end
    local _v5a1 = _v511(_v586, 'groundPosition') or _v511(_v586, 'position')
    if not _v5a1 then
      local _v5a2 = _v511(_v586, 'myTransform') or _v511(_v586, 'transform')
      _v5a1 = _v5a2 and _v511(_v5a2, 'position')
    end
    if not _v5a1 then
      _v537()
      return
    end
    local _v5a3, _v5a4, _v5a5 = tonumber(_v511(_v5a1, 'x')) or 0, tonumber(_v511(_v5a1, 'y')) or 0, tonumber(_v511(_v5a1, 'z')) or 0
    local _v5a6, _v5a7, _v5a8 = _v5a3 + _v596, _v5a4 + _v597, _v5a5 + _v598
    _v52e(_v594, 'useSkillPosition', 'indPos', _v50a.Vector3(_v5a6, _v5a7, _v5a8))
    _v50c.posExtended = true
    if _v577() == _v589.slot then
      _v552(_v5a3, _v5a4, _v5a5, _v5a6, _v5a7, _v5a8)
    else
      _v537()
    end
  end
  return _v50c
end
