local _v5a9 = false
local _v5aa = true
local function _v5ab()
  if _y then
    return
  end
  _gE()
  _fk()
  _gw()
  _av(_ig, _w, _x, -465, 215)
  local _v5ac, _v5ad, _v5ae = _b.UI, _b.Vector2, _b.Color
  local _v5af = _b.GameObject('VitvangMenuR25', typeof(_b.RectTransform))
  local _v5b0 = {}
  local _v5b1
  local _v8ea, _v8eb = pcall(function ()
    local _v5b2 = _v5af:AddComponent(typeof(_b.Canvas))
    _v5b2.renderMode = _b.RenderMode.ScreenSpaceOverlay
    _v5b2.overrideSorting, _v5b2.sortingOrder = true, 31000
    local _v5b3 = _v5af:AddComponent(typeof(_v5ac.CanvasScaler))
    _v5b3.uiScaleMode = _v5ac.CanvasScaler.ScaleMode.ScaleWithScreenSize
    local _v5b4
    _v5b1 = function ()
      local _v5b5 = _b.Screen.height > _b.Screen.width
      if _v5b4 == _v5b5 then
        return
      end
      _v5b4 = _v5b5
      _v5b3.referenceResolution = _v5b5 and _v5ad(680, 960) or _v5ad(1100, 620)
      _v5b3.matchWidthOrHeight = _v5b5 and 0 or .5
    end
    _v5b1()
    _v5af:AddComponent(typeof(_v5ac.GraphicRaycaster))
    _b.Object.DontDestroyOnLoad(_v5af)
    local _v5b6 = _gM()
    local _v5b7 = _i6()
    local _v5b8 = _v5ae(.055, .058, .072, .98)
    local _v5b9 = _v5ae(.095, .100, .122, .99)
    local _v5ba = _v5ae(.130, .136, .165, 1)
    local _v5bb = _v5ae(.195, .205, .248, 1)
    local _v5bc = _a_(1)
    local _v5bd = _a_(.16)
    local _v5be = _a_(.42)
    local _v5bf = _v5ae(.720, .740, .800, 1)
    local _v5c0 = _v5ae(.180, .880, .540, 1)
    local _v5c1 = _v5ae(.985, .988, .995, 1)
    local _v5c2 = _v5ae(.680, .710, .765, 1)
    local _v5c3 = {
      boxOff = _v5ae(42 / 255, 17 / 255, 47 / 255, 0.92),
      boxOn = _v5ae(1.0, 104 / 255, 158 / 255, 1.0),
      boxPause = _a_(.28),
      rimOff = _v5ae(1.0, 189 / 255, 216 / 255, 0.38),
      rimOn = _v5ae(1.0, 230 / 255, 242 / 255, 0.88),
      rimPause = _a_(.65),
      markOn = _v5ae(1.0, 244 / 255, 250 / 255, 1.0),
      markPause = _v5ae(1.0, 244 / 255, 250 / 255, 0.55),
    }
    local _v5c4 = _v5ae(.220, .230, .275, 1)
    local _v5c5 = _v5ae(.050, .052, .065, 1)
    local function _v5c6(_v5c7, _v5c8, _v5c9, _v5ca, _v5cb, _v5cc)
      local _v5cd = _b.GameObject(_v5c8, typeof(_b.RectTransform))
      local _v5ce = _v5cd.transform
      _v5ce:SetParent(_v5c7.transform, false)
      _v5ce.anchorMin, _v5ce.anchorMax, _v5ce.pivot = _v5ad(.5, .5), _v5ad(.5, .5), _v5ad(.5, .5)
      _v5ce.anchoredPosition, _v5ce.sizeDelta = _v5ad(_v5c9, _v5ca), _v5ad(_v5cb, _v5cc)
      return _v5cd
    end
    local function _v5cf(_v5d0, _v5d1, _v5d2, _v5d3)
      local _v5d4 = _v5d0:AddComponent(typeof(_v5ac.Image))
      _v5d4.color, _v5d4.raycastTarget = _v5d1, _v5d2
      if _v5d3 then
        _i7(_v5d4, _v5d3)
      end
      return _v5d4
    end
    local function _v5d5(_v5d6, _v5d7, _v5d8, _v5d9, _v5da, _v5db, _v5dc, _v5dd, _v5de, _v5df)
      local _v5e0 = _v5c6(_v5d6, _v5d7, _v5d9, _v5da, _v5db, _v5dc):AddComponent(typeof(_v5ac.Text))
      _v5e0.text, _v5e0.font, _v5e0.fontSize, _v5e0.color = _v5d8, _v5b6, _v5dd, _v5de
      _v5e0.alignment, _v5e0.raycastTarget = _v5df or _b.TextAnchor.MiddleLeft, false
      _v5e0.supportRichText = false
      return _v5e0
    end
    local function _v5e1(_v5e2, _v5e3, _v5e4, _v5e5)
      local _v5e6 = _v5e2:AddComponent(typeof(_v5ac.Button))
      local _v5e7 = _v5cf(_v5e2, _v5e3, true, _v5e5)
      _v5e6.targetGraphic = _v5e7
      local _v5e8, _v5e9 = pcall(function ()
        return _b.Events.UnityAction(_v5e4)
      end)
      if not _v5e8 then
        _v5e9 = _v5e4
      end
      _v5b0[#_v5b0 + 1] = _v5e9
      _v5e6.onClick:AddListener(_v5e9)
      return _v5e6, _v5e7
    end
    local function _v5ea(_v5eb, _v5ec, _v5ed, _v5ee)
      local _v5ef = _v5c6(_v5eb, 'TickBox', _v5ec, _v5ed, _v5ee, _v5ee)
      local _v5f0 = _v5cf(_v5ef, _v5c3.boxOff, false, _v5b7.chkBox or _v5b7.tile)
      local _v5f1 = _v5c6(_v5ef, 'Rim', 0, 0, _v5ee, _v5ee)
      local _v5f2 = _v5cf(_v5f1, _v5c3.rimOff, false, _v5b7.chkRim or _v5b7.tile)
      local _v5f3 = _v5c6(_v5ef, 'Mark', 0, 0, _v5ee, _v5ee)
      local _v5f4 = _v5cf(_v5f3, _v5c3.markOn, false, _v5b7.chkMark)
      _v5f3:SetActive(false)
      return {
        go = _v5ef,
        box = _v5f0,
        rim = _v5f2,
        mk = _v5f3,
        mkImg = _v5f4,
        st = -1
      }
    end
    local function _v5f5(_v5f6, _v5f7, _v5f8)
      if not _v5f6 then
        return
      end
      local _v5f9 = _v5f7 and 1 or (_v5f8 and 2 or 0)
      if _v5f6.st == _v5f9 then
        return
      end
      _v5f6.st = _v5f9
      if _v5f9 == 1 then
        _v5f6.box.color = _v5c3.boxOn
        _v5f6.rim.color = _v5c3.rimOn
        _v5f6.mkImg.color = _v5c3.markOn
        _v5f6.mk:SetActive(true)
      elseif _v5f9 == 2 then
        _v5f6.box.color = _v5c3.boxPause
        _v5f6.rim.color = _v5c3.rimPause
        _v5f6.mkImg.color = _v5c3.markPause
        _v5f6.mk:SetActive(true)
      else
        _v5f6.box.color = _v5c3.boxOff
        _v5f6.rim.color = _v5c3.rimOff
        _v5f6.mk:SetActive(false)
      end
    end
    pcall(function ()
      local function _v5fa(_v5fb)
        if not _v5fb and _v5a9 and pcall(_b.PlayerPrefs.Save) then
          _v5a9 = false
        end
      end
      _b.Application.focusChanged('+', _v5fa)
      _v5b0[#_v5b0 + 1] = _v5fa
    end)
    local function _v5fc(_v5fd, _v5fe, _v5ff, _v600, _v601)
      _v5ff.dragging = false
      _v5ff.dirty = false
      _v5ff.savedX, _v5ff.savedY = _v5ff.curX, _v5ff.curY
      pcall(function ()
        local _v602 = _v5fd:AddComponent(typeof(_v5ac.ScrollRect))
        local _v603 = _v5fd:GetComponent(typeof(_b.RectTransform))
        _v602.content = _v5fe
        _v602.viewport = _v603
        _v602.horizontal = true
        _v602.vertical = true
        _v602.movementType = _v5ac.ScrollRect.MovementType.Unrestricted
        _v602.inertia = false
        _v602.scrollSensitivity = 0
        local function _v604()
          if not _v5ff.dragging then
            return
          end
          local _v605 = _v5fe.anchoredPosition
          local _v606 = _v603.rect
          local _v607, _v608 = tonumber(_v606.width) or 0, tonumber(_v606.height) or 0
          if _v607 < 100 or _v608 < 100 then
            return
          end
          local _v609 = math.max(120, _v607 * 0.5 - _v600)
          local _v60a = math.max(90, _v608 * 0.5 - _v600)
          local _v60b = math.max(-_v609, math.min(_v609, _v605.x))
          local _v60c = math.max(-_v60a, math.min(_v60a, _v605.y))
          if math.abs(_v60b - _v605.x) > 0.5 or math.abs(_v60c - _v605.y) > 0.5 then
            _v5fe.anchoredPosition = _v5ad(_v60b, _v60c)
          end
          if math.abs(_v60b - _v5ff.curX) > 2 or math.abs(_v60c - _v5ff.curY) > 2 then
            _v5ff.lastDragEndTime = _b.Time.realtimeSinceStartup
          end
          _v5ff.curX, _v5ff.curY = _v60b, _v60c
          if math.abs(_v60b - (_v5ff.savedX or 0)) > 1 or math.abs(_v60c - (_v5ff.savedY or 0)) > 1 then
            _v5ff.dirty = true
          end
        end
        _v5b0[#_v5b0 + 1] = _v604
        _v602.onValueChanged:AddListener(_v604)
        local _v60d = _b.EventSystems
        if _v60d and _v60d.EventTrigger and _v60d.EventTriggerType then
          local _v60e = _v5fd:AddComponent(typeof(_v60d.EventTrigger))
          local function _v60f(_v610, _v611)
            local _v612 = _v60d.EventTrigger.Entry()
            _v612.eventID = _v610
            _v5b0[#_v5b0 + 1] = _v611
            _v612.callback:AddListener(_v611)
            _v60e.triggers:Add(_v612)
          end
          _v60f(_v60d.EventTriggerType.BeginDrag, function ()
            _v5ff.dragging = true
          end)
          _v60f(_v60d.EventTriggerType.Drag, _v604)
          _v60f(_v60d.EventTriggerType.EndDrag, function ()
            _v604()
            _v5ff.dragging = false
            _v5ff.lastDragEndTime = _b.Time.realtimeSinceStartup
            if _v5ff.dirty then
              _v5ff.dirty = false
              _v5ff.savedX, _v5ff.savedY = _v5ff.curX, _v5ff.curY
              _v601()
            end
          end)
        end
      end)
    end
    local _v613 = true
    local _v614 = _v5c6(_v5af, 'MenuOuterGlow', 0, 0, 636, 442)
    local _v615 = _v5c6(_v5af, 'OrbDragZone', 0, 0, 0, 0)
    local _v616 = _v615.transform
    _v616.anchorMin, _v616.anchorMax = _v5ad(0, 0), _v5ad(1, 1)
    _v616.offsetMin, _v616.offsetMax = _v5ad(0, 0), _v5ad(0, 0)
    local _v617 = _v5c6(_v615, 'FloatingOrb', _ig.curX, _ig.curY, 48, 48)
    _v5cf(_v617, _v5bd, false, _v5b7.circle)
    local _v618 = _v5c6(_v617, 'OrbRing', 0, 0, 44, 44)
    _v5cf(_v618, _v5bc, false, _v5b7.circle)
    local _v619 = _v5c6(_v618, 'OrbCore', 0, 0, 38, 38)
    local function _v61a()
      pcall(function ()
        local _v61b = _v617.transform.anchoredPosition
        _ig.curX, _ig.curY = _v61b.x, _v61b.y
        if math.abs(_ig.curX - (_ig.savedX or 0)) > 1 or math.abs(_ig.curY - (_ig.savedY or 0)) > 1 then
          _ig.dirty = false
          _ig.savedX, _ig.savedY = _ig.curX, _ig.curY
          _aB(_ig, _w, _x)
        end
      end)
      _v613 = not _v613
      _v614:SetActive(_v613)
    end
    _v5e1(_v619, _v5b8, function ()
      local _v61c = _b.Time.realtimeSinceStartup
      if _ig.dragging or (_v61c - _ig.lastDragEndTime < 0.18) then
        return
      end
      local _v61d = _v617.transform.anchoredPosition
      if math.abs(_v61d.x - _ig.curX) > 6 or math.abs(_v61d.y - _ig.curY) > 6 or _ig.dirty then
        _ig.curX, _ig.curY = _v61d.x, _v61d.y
        _ig.dirty = false
        _ig.savedX, _ig.savedY = _ig.curX, _ig.curY
        _aB(_ig, _w, _x)
        return
      end
      _v61a()
    end, _v5b7.circle)
    _v5fc(_v615, _v617:GetComponent(typeof(_b.RectTransform)), _ig, 28, function ()
      _aB(_ig, _w, _x)
    end)
    local _v61e = 'S'
    if #_v61e > 2 then
      _v61e = 'S'
    end
    local _v61f = _v5d5(_v619, 'Monogram', _v61e, 0, 1, 36, 36, 20, _v5bc, _b.TextAnchor.MiddleCenter)
    _v61f.fontStyle = _b.FontStyle.Bold
    _ia(_v61f.gameObject, _v5ae(0, 0, 0, .12), 0, -1)
    local _v620 = _v5c6(_v617, 'DotRim', 15, -15, 13, 13)
    _v5cf(_v620, _v5b8, false, _v5b7.circle)
    local _v621 = _v5c6(_v620, 'Dot', 0, 0, 9, 9)
    _v5cf(_v621, _v5c0, false, _v5b7.circle)
    local function _v622(_v623, _v624, _v625, _v626, _v627, _v628, _v629, _v62a)
      _av(_v624, _v625, _v626, _v627, _v628)
      local _v62b = _v5c6(_v5af, _v623 .. 'OrbDragZone', 0, 0, 0, 0)
      local _v62c = _v62b.transform
      _v62c.anchorMin, _v62c.anchorMax = _v5ad(0, 0), _v5ad(1, 1)
      _v62c.offsetMin, _v62c.offsetMax = _v5ad(0, 0), _v5ad(0, 0)
      local _v62d = _v5c6(_v62b, _v623 .. 'FloatingOrb', _v624.curX, _v624.curY, 50, 50)
      local _v62e = _v62d:GetComponent(typeof(_b.RectTransform))
      local _v62f = _v5cf(_v62d, _v5ae(.45, .48, .54, .20), false, _v5b7.circle)
      local _v630 = _v5c6(_v62d, _v623 .. 'Ring', 0, 0, 46, 46)
      local _v631 = _v5cf(_v630, _v5ae(.52, .55, .60, .95), false, _v5b7.circle)
      local _v632 = _v5c6(_v630, _v623 .. 'Core', 0, 0, 40, 40)
      local _v635, _v636 = _v5e1(_v632, _v5ae(.14, .15, .18, .92), function ()
        local _v633 = _b.Time.realtimeSinceStartup
        if _v624.dragging or (_v633 - _v624.lastDragEndTime < 0.18) then
          return
        end
        local _v634 = _v62d.transform.anchoredPosition
        if math.abs(_v634.x - _v624.curX) > 6 or math.abs(_v634.y - _v624.curY) > 6 or _v624.dirty then
          _v624.curX, _v624.curY = _v634.x, _v634.y
          _v624.dirty = false
          _v624.savedX, _v624.savedY = _v624.curX, _v624.curY
          _aB(_v624, _v625, _v626)
          return
        end
        _v62a()
      end, _v5b7.circle)
      _v5fc(_v62b, _v62e, _v624, 26, function ()
        _aB(_v624, _v625, _v626)
      end)
      local _v637 = _v5d5(_v632, _v623 .. 'Lbl', _v629 .. '\nON', 0, 0, 38, 38, 11, _v5ae(.9, .95, 1, 1), _b.TextAnchor.MiddleCenter)
      _v637.fontStyle = _b.FontStyle.Bold
      _ia(_v637.gameObject, _v5ae(0, 0, 0, .25), 0, -1)
      local _v638 = _v5c6(_v62d, _v623 .. 'DotRim', 16, -16, 13, 13)
      _v5cf(_v638, _v5b8, false, _v5b7.circle)
      local _v639 = _v5c6(_v638, _v623 .. 'Dot', 0, 0, 9, 9)
      local _v63a = _v5cf(_v639, _v5ae(.82, .24, .28, 1), false, _v5b7.circle)
      return {
        viewport = _v62b,
        rt = _v62e,
        drag = _v624,
        glow = _v62f,
        ring = _v631,
        core = _v636,
        label = _v637,
        dot = _v63a,
        lastVis = nil,
        lastOn = nil
      }
    end
    _al = _v622('Smite', _ah, _a0, _a1, 320, -85, 'TT', function ()
      _C.smiteLive = (_C.smiteLive == 0) and 1 or 0
      pcall(function ()
        _b.PlayerPrefs.SetInt(_a2, _C.smiteLive)
        _at.syncSmitePref()
        _b.PlayerPrefs.Save()
      end)
      _aP()
    end)
    _am = _v622('Bd', _ai, _a3, _a4, 320, -22, 'BD', function ()
      _C.bdLive = (_C.bdLive == 0) and 1 or 0
      pcall(function ()
        _b.PlayerPrefs.SetInt(_a5, _C.bdLive)
        _b.PlayerPrefs.Save()
      end)
      _c7()
      _b1()
      if _y and _y.refreshEquipUI then
        _y.refreshEquipUI()
      end
    end)
    _an = _v622('Aim', _aj, _a6, _a7, 320, 41, 'AIM', function ()
      _C.aimLive = (_C.aimLive == 0) and 1 or 0
      pcall(function ()
        local _v63b = (_C.aim ~= 0 and _C.aimLive ~= 0)
        local _v63c = (_v5aa and _at._vOk ~= false and _at.floV1 ~= 0 and _at.floLive ~= 0)
        _b.PlayerPrefs.SetInt(_a8, _C.aimLive)
        _b.PlayerPrefs.SetInt('iFix.AIM.Enabled.v1', _v63b and 1 or 0)
        _d7(_v63b)
        _b.PlayerPrefs.SetInt('iFix.AIM.TargetMode.v1', _C.aimTargetMode or 3)
        if _v63b then
          local _v63d = _eE() or 0
          _c_ = (_v63d > 0) and _v63d or -1
          _d0 = 0
          _at.aimActiveSlot = 0
          _at.aimAutoRange = 0
          _dl(_v63d, 0)
          _at.resetAimHookRetry()
        end
        pcall(_at.syncAimFreeIndicator, _v63b, nil, _v63c)
        _b.PlayerPrefs.Save()
      end)
      _b2()
      if _y and _y.refreshAimTabUI then
        _y.refreshAimTabUI()
      end
    end)
    _ao = _v622('Edras', _ak, _a9, _aa, 320, 104, 'EDR', function ()
      _C.edrasLive = (_C.edrasLive == 0) and 1 or 0
      pcall(function ()
        _b.PlayerPrefs.SetInt(_ab, _C.edrasLive)
        _b.PlayerPrefs.Save()
      end)
      if _C.edrasLive == 0 and _ar then
        _ar.reset()
      end
      if _at.syncCoreHeroPrefs then
        pcall(_at.syncCoreHeroPrefs)
      end
      _b3()
      if _y and _y.refreshAimTabUI then
        _y.refreshAimTabUI()
      end
    end)
    _aP()
    _b1()
    _b2()
    _at.floOrbUi = _v622('FloV1', _at.floOrbDrag, _at.floOrbXPref, _at.floOrbYPref, 320, 167, 'FLO', function ()
      _at.floLive = (_at.floLive == 0) and 1 or 0
      pcall(function ()
        _b.PlayerPrefs.SetInt(_at.floLivePref, _at.floLive)
        if _at.syncBeeFloPrefs then
          _at.syncBeeFloPrefs()
        end
        local _v63e = (_C.aim ~= 0 and _C.aimLive ~= 0)
        local _v63f = (_v5aa and _at.floV1 ~= 0 and _at.floLive ~= 0)
        if _v63f then
          _at.resetAimHookRetry()
        end
        pcall(_at.syncAimFreeIndicator, _v63e, nil, _v63f)
        _b.PlayerPrefs.Save()
      end)
      if _at.floLive == 0 and _at.meoFlo then
        _at.meoFlo.reset()
      end
      _at.updateFloOrbVisual()
      if _y and _y.refreshAimTabUI then
        _y.refreshAimTabUI()
      end
    end)
    _b3()
    _at.updateFloOrbVisual()
    _v5cf(_v614, _v5be, true, _v5b7.card)
    local _v640 = _v5c6(_v614, 'MenuCard', 0, 0, 626, 432)
    _v5cf(_v640, _v5b8, true, _v5b7.card)
    local _v641 = _v5c6(_v640, 'CrownBar', 0, 213, 220, 4)
    _v5cf(_v641, _v5bc, false, _v5b7.pill)
    local _v642 = _v5c6(_v640, 'HeaderCard', 0, 168, 594, 64)
    _v5cf(_v642, _v5b9, false, _v5b7.tile)
    local _v643 = _v5c6(_v642, 'LogoBadge', -260, 0, 42, 42)
    _v5cf(_v643, _v5bd, false, _v5b7.circle)
    local _v644 = _v5c6(_v643, 'LogoInner', 0, 0, 36, 36)
    _v5cf(_v644, _v5b8, false, _v5b7.circle)
    local _v645 = _v5d5(_v644, 'Txt', '◈', 0, 0, 36, 36, 19, _v5bc, _b.TextAnchor.MiddleCenter)
    _v645.fontStyle = _b.FontStyle.Bold
    local _v646 = _v5d5(_v642, 'Brand', 'MÈO V8.5', -156, 11, 182, 22, 14, _v5c1)
    _v646.fontStyle = _b.FontStyle.Bold
    _ia(_v646.gameObject, _v5ae(0, 0, 0, .10), 0, -1)
    local _v647 = (_c.session and _c.session.remainingTxt and _c.session.remainingTxt ~= '') and (' • ' .. tostring(_c.session.remainingTxt)) or ''
    _v5d5(_v642, 'Sub', _u .. _v647, -170, -11, 154, 18, 10, _v5bc)
    pcall(function ()
      local _v648 = _v5c6(_v642, 'HdrTap', -170, 0, 168, 48)
      _v5e1(_v648, _v5ae(0, 0, 0, 0), function ()
        local _v649 = _at.perf
        if not _v649 then
          local _v64a = _v5c6(_v5af, 'StatusHud', 0, 0, 740, 38)
          local _v64b = _v64a:GetComponent(typeof(_b.RectTransform))
          _v64b.anchorMin, _v64b.anchorMax = _v5ad(0.5, 1), _v5ad(0.5, 1)
          _v64b.pivot = _v5ad(0.5, 1)
          _v64b.anchoredPosition = _v5ad(0, -6)
          local _v64c = _v5cf(_v64a, _v5ae(.05, .06, .09, .86), false, _v5b7.pill)
          _v64c.raycastTarget = false
          local _v64d = _v5d5(_v64a, 'L1', 'PERF V8.5.9 READY', 0, 8, 720, 16, 10, _v5bc, _b.TextAnchor.MiddleCenter)
          _v64d.fontStyle = _b.FontStyle.Bold
          _v64d.raycastTarget = false
          _v64d.resizeTextForBestFit = true
          _v64d.resizeTextMinSize, _v64d.resizeTextMaxSize = 7, 10
          local _v64e = _v5d5(_v64a, 'L2', 'Tap header to hide', 0, -9, 720, 16, 10, _v5c1, _b.TextAnchor.MiddleCenter)
          _v64e.raycastTarget = false
          _v64e.resizeTextForBestFit = true
          _v64e.resizeTextMinSize, _v64e.resizeTextMaxSize = 7, 10
          _v649 = { on = false, go = _v64a, l1 = _v64d, l2 = _v64e, swFreq = 0 }
          pcall(function ()
            local _v64f = CS.System.Diagnostics.Stopwatch
            if _v64f and _v64f.Frequency then
              _v649.swFreq = tonumber(_v64f.Frequency) or 0
              _v649.getTimestamp = _v64f.GetTimestamp
            end
          end)
          _at.perf = _v649
        end
        _v649.on = not _v649.on
        _v649.frames = 0
        _v649.winStart = 0
        _v649.sumTot = 0
        _v649.peakTot = 0
        _v649.sumEsp = 0
        _v649.sumQe = 0
        _v649.sumAim = 0
        _v649.sumCb = 0
        _v649.sumSc = 0
        _v649.samples = 0
        _v649.nextMemory = 0
        _v649.lastFrameAt = nil
        _v649.maxGap = 0
        pcall(function ()
          _v649.go:SetActive(_v649.on)
        end)
      end, nil)
    end)
    local _v650 = 1
    local _v651 = _v5c6(_v640, 'TabMain', 0, 0, 626, 432)
    local _v652 = _v5c6(_v640, 'TabEsp', 0, 0, 626, 432)
    local _v653 = _v5c6(_v640, 'TabAim', 0, 0, 626, 432)
    local _v654 = _v5c6(_v640, 'TabEquip', 0, 0, 626, 432)
    local _v655 = _v5c6(_v640, 'TabCheckTo', 0, 0, 626, 432)
    _v652:SetActive(false)
    _v653:SetActive(false)
    _v654:SetActive(false)
    _v655:SetActive(false)
    local _v656 = _v5c6(_v642, 'TabBar', 76, 0, 328, 34)
    _v5cf(_v656, _v5ba, false, _v5b7.pill)
    local _v657 = {}
    local _v658, _v659, _v65a, _v65b, _v65c
    local function _v65d(_v65e)
      _v650 = _v65e
      _v651:SetActive(_v65e == 1)
      _v652:SetActive(_v65e == 2)
      _v653:SetActive(_v65e == 3)
      _v654:SetActive(_v65e == 4)
      if _at.tabHeroes then
        _at.tabHeroes:SetActive(_v65e == 5)
      end
      _v655:SetActive(_v65e == 6)
      for _v65f = 1, 6 do
        local _v660 = _v657[_v65f]
        if _v660 then
          local _v661 = (_v65f == _v65e)
          _v660.bg.color = _v661 and _v5bc or _v5ae(0, 0, 0, 0)
          _v660.txt.color = _v661 and _v5c5 or _v5c2
        end
      end
      if _v65e == 2 and _v658 then
        _v658()
      end
      if _v65e == 3 and _v659 then
        _v659()
      end
      if _v65e == 4 and _v65a then
        _v65a()
      end
      if _v65e == 5 and _at.refreshHeroesTabUI then
        _at.refreshHeroesTabUI()
      end
      if _v65e == 6 and _v65c then
        if _as then
          pcall(_as.refresh)
        end
        _v65c()
      end
    end
    local _v662 = {
      { 'Chính', -134, 50 },
      { 'ESP', -86, 42 },
      { 'Aim', -42, 42 },
      { 'Đổi Đồ', 8, 54 },
      { 'Tướng', 64, 52 },
      { 'Check Tố', 124, 64 }
    }
    for _v663 = 1, 6 do
      local _v664 = _v5c6(_v656, 'TabBtn_' .. _v663, _v662[_v663][2], 0, _v662[_v663][3], 28)
      local _v665, _v666 = _v5e1(_v664, _v663 == 1 and _v5bc or _v5ae(0, 0, 0, 0), function ()
        _v65d(_v663)
      end, _v5b7.pill)
      local _v667 = _v5d5(_v664, 'Lbl', _v662[_v663][1], 0, 0, _v662[_v663][3] - 2, 26, 9, _v663 == 1 and _v5c5 or _v5c2, _b.TextAnchor.MiddleCenter)
      _v667.fontStyle = _b.FontStyle.Bold
      _v657[_v663] = { bg = _v666, txt = _v667 }
    end
    if not pcall(function ()
      local _v668 = {
        skillRange = 'LWS2K6.V7.SkillRange.v1',
        elandor = 'LWS2K6.V7.Elandor.v1',
        tulen = 'LWS2K6.V7.Tulen.v1',
        hayate = 'LWS2K6.V7.Hayate.v1',
        thorne = 'LWS2K6.V7.Thorne.v1',
        thornePreset = 'LWS2K6.V7.ThornePreset.v1',
        veera = 'LWS2K6.V7.Veera.v1',
        wukong = 'LWS2K6.V7.Wukong.v1',
        kriknak = 'LWS2K6.V7.Kriknak.v1',
        edras = 'LWS2K6.V7.Edras.v1',
        bijan = 'LWS2K6.V7.Bijan.v1',
        ilumia = 'LWS2K6.V7.Ilumia.v1',
        lorion = 'LWS2K6.V7.Lorion.v1',
        dirak = 'LWS2K6.V7.Dirak.v1',
        veres = 'LWS2K6.V7.Veres.v1',
        elsu = 'LWS2K6.V7.Elsu.v1',
        preyta = 'LWS2K6.V7.Preyta.v1',
        tamyn = 'LWS2K6.V7.Tamyn.v1',
      }
      local _v669 = {
        skillRange = _b.PlayerPrefs.GetInt(_v668.skillRange, 0) ~= 0 and 1 or 0,
        elandor = _b.PlayerPrefs.GetInt(_v668.elandor, 0) ~= 0 and 1 or 0,
        tulen = _b.PlayerPrefs.GetInt(_v668.tulen, 0) ~= 0 and 1 or 0,
        hayate = _b.PlayerPrefs.GetInt(_v668.hayate, 0) ~= 0 and 1 or 0,
        thorne = _b.PlayerPrefs.GetInt(_v668.thorne, 0) ~= 0 and 1 or 0,
        thornePreset = _b.PlayerPrefs.GetInt(_v668.thornePreset, 1),
        veera = _b.PlayerPrefs.GetInt(_v668.veera, 0) ~= 0 and 1 or 0,
        wukong = _b.PlayerPrefs.GetInt(_v668.wukong, 0) ~= 0 and 1 or 0,
        kriknak = _b.PlayerPrefs.GetInt(_v668.kriknak, 0) ~= 0 and 1 or 0,
        edras = _b.PlayerPrefs.GetInt(_v668.edras, 0) ~= 0 and 1 or 0,
        bijan = _b.PlayerPrefs.GetInt(_v668.bijan, 0) ~= 0 and 1 or 0,
        ilumia = _b.PlayerPrefs.GetInt(_v668.ilumia, 0) ~= 0 and 1 or 0,
        lorion = _b.PlayerPrefs.GetInt(_v668.lorion, 0) ~= 0 and 1 or 0,
        dirak = _b.PlayerPrefs.GetInt(_v668.dirak, 0) ~= 0 and 1 or 0,
        veres = _b.PlayerPrefs.GetInt(_v668.veres, 0) ~= 0 and 1 or 0,
        elsu = _b.PlayerPrefs.GetInt(_v668.elsu, 0) ~= 0 and 1 or 0,
        preyta = _b.PlayerPrefs.GetInt(_v668.preyta, 0) ~= 0 and 1 or 0,
        tamyn = _b.PlayerPrefs.GetInt(_v668.tamyn, 0) ~= 0 and 1 or 0,
      }
      if _v669.thornePreset < 1 or _v669.thornePreset > 3 then
        _v669.thornePreset = 1
      end
      local _v66a = {
        'HM_HERO_MENU_V1.evade_on',
        'HM_HERO_MENU_V1.evade_mask',
        'HM_HERO_MENU_V1.evade_cc',
        'HM_HERO_MENU_V1.evade_follow',
        'HM_HERO_MENU_V1.esp_flags',
        'HM_HERO_MENU_V1.ulti_on',
        'HM_HERO_MENU_V1.predict_on',
        'HM_HERO_MENU_V1.aim_mask',
        'HM_HERO_MENU_V1.smite_on',
        'HM_HERO_MENU_V1.execute_on',
        'HM_HERO_MENU_V1.match_on',
        'HM_HERO_MENU_V1.shop_on',
        'HM_HERO_MENU_V1.board299_on',
        'HM_HERO_MENU_V1.report303_on',
        'HM_HERO_MENU_V1.skin329_on',
        'HM_HERO_MENU_V1.skin407',
        'HM_HERO_MENU_V1.raz_aim',
        'HM_HERO_MENU_V1.aim386_elsu',
        'HM_HERO_MENU_V1.aim386_gildur',
        'HM_HERO_MENU_V1.aim386_enzo',
        'HM_HERO_MENU_V1.aim386_grakk',
        'HM_HERO_MENU_V1.aim386_natalya',
        'HM_HERO_MENU_V1.aim386_florentino',
        'HM_HERO_MENU_V1.aim386_dieuthuyen',
        'HM_HERO_MENU_V1.aim386_yue',
        'HM_HERO_MENU_V1.aim386_stuart',
        'HM_HERO_MENU_V1.aim386_preyta',
        'HM_HERO_MENU_V1.minimap_enemy_soldiers',
        'HM_HERO_MENU_V1.monster_hp_hidden',
        'HM_HERO_MENU_V1.native_marker_test',
        'HM_HERO_MENU_V1.icon_native_406',
        'HM_HERO_MENU_V1.flor2_on',
        'LWS2K6.V7.Flor2.v1',
        'HM_HERO_MENU_V1.tamyn_auto_c3',
        'HM_HERO_MENU_V1.tamyn_aim',
        'HM_HERO_MENU_V1.tamyn_bearing_enabled',
        'LWS2K6.V7.Tamyn.v1',
        'HM_HERO_MENU_V1.lorion311_on',
        'LWS2K6.V7.Lorion.v1',
        'HM_HERO_MENU_V1.bijan_on',
        'LWS2K6.V7.Bijan.v1',
        'HM_HERO_MENU_V1.veres313_on',
        'LWS2K6.V7.Veres.v1',
      }
      local function _v66b()
        if _at.heroTabFailed or not _c.session or _at._vOk == false then
          _at.clearDisabledHeroPrefs(true)
          return
        end
        for _v66c = 1, #_v66a do
          _b.PlayerPrefs.SetInt(_v66a[_v66c], 0)
        end
        local _v66d = (_C and _C.edras ~= 0 and _C.edrasLive ~= 0) and 1 or 0
        _b.PlayerPrefs.SetInt('HM_HERO_MENU_V1.edras315_on', _v66d)
        _b.PlayerPrefs.SetInt('HM_HERO_MENU_V1.elsu_on', _v669.elsu == 1 and 1 or 0)
        _b.PlayerPrefs.SetInt('HM_HERO_MENU_V1.preyta_on', _v669.preyta == 1 and 1 or 0)
        _b.PlayerPrefs.SetInt('HM_HERO_MENU_V1.dirak306_on', _v669.dirak == 1 and 1 or 0)
        _b.PlayerPrefs.SetInt('HM_HERO_MENU_V1.ilumia_c3', _v669.ilumia == 1 and 1 or 0)
        _b.PlayerPrefs.SetInt('HM_HERO_MENU_V1.tulen_c3', _v669.tulen == 1 and 1 or 0)
        _b.PlayerPrefs.SetInt('HM_HERO_MENU_V1.pick_disabled', (_C and _C.checkProfile == 0) and 1 or 0)
        _at.bumpHeroRevision()
        _b.PlayerPrefs.Save()
      end
      _at.syncCoreHeroPrefs = _v66b
      _v66b()
      _at.v7prefs = _v668
      _at.v7cfg = _v669
      _at.v7Page = 1
      local _v66e = _b.GameObject('V7_OverlayRoot', typeof(_b.RectTransform))
      _v66e.layer = 5
      _v66e.transform:SetParent(_v5af.transform, false)
      _v66e.transform:SetAsFirstSibling()
      local _v66f = _v66e:GetComponent(typeof(_b.RectTransform))
      _v66f.anchorMin, _v66f.anchorMax = _v5ad(0, 0), _v5ad(1, 1)
      _v66f.offsetMin, _v66f.offsetMax = _v5ad(0, 0), _v5ad(0, 0)
      _at.v7OverlayRoot = _v66e
      _at.v7MenuCanvas = _v5b2
      _at.v7Font = _v5b6
      _at.meoHeroAuto = _KM()
      local _v670 = _v5c6(_v640, 'TabHeroes', 0, 0, 626, 432)
      _v670:SetActive(false)
      _at.tabHeroes = _v670
      local _v671 = _v5c6(_v670, 'V7StatusBar', 0, 114, 594, 30)
      _v5cf(_v671, _v5ba, false, _v5b7.pill)
      local _v672 = _v5d5(_v671, 'V7St', 'V8 • Native C# Core', -128, 0, 324, 22, 10, _v5bc, _b.TextAnchor.MiddleLeft)
      _v672.fontStyle = _b.FontStyle.Bold
      _at.v7StatusLbl = _v672
      local _v673 = _v5c6(_v671, 'ThornePresetBtn', 110, 0, 140, 24)
      _v5e1(_v673, _v5ae(.18, .22, .30, 1), function ()
        _v669.thornePreset = (_v669.thornePreset % 3) + 1
        _b.PlayerPrefs.SetInt(_v668.thornePreset, _v669.thornePreset)
        _b.PlayerPrefs.Save()
        if _at.refreshHeroesTabUI then
          _at.refreshHeroesTabUI()
        end
      end, _v5b7.pill)
      local _v674 = _v5d5(_v673, 'Lbl', 'Đạn: 2T+1V', 0, 0, 134, 20, 9, _v5c1, _b.TextAnchor.MiddleCenter)
      _v674.fontStyle = _b.FontStyle.Bold
      local _v675 = _v5c6(_v671, 'V7PageBtn', 238, 0, 102, 24)
      _v5e1(_v675, _v5bc, function ()
        _at.v7Page = (_at.v7Page == 1) and 2 or 1
        if _at.refreshHeroesTabUI then
          _at.refreshHeroesTabUI()
        end
      end, _v5b7.pill)
      local _v676 = _v5d5(_v675, 'Lbl', 'Trang 1/2 ▸', 0, 0, 96, 20, 10, _v5c5, _b.TextAnchor.MiddleCenter)
      _v676.fontStyle = _b.FontStyle.Bold
      local _v677 = {
        {
          pg = 1,
          key = 'skillRange',
          title = 'Đo Tầm Chiêu Thức',
          desc = 'Vòng 3D tầm chiêu S1/S2/S3/AA',
          x = -152,
          y = 60
        },
        {
          pg = 1,
          key = 'elandor',
          title = "Eland'orr · Bướm C2",
          desc = 'Hiện sẵn điểm spawn bướm trước C2',
          x = 152,
          y = 60
        },
        {
          pg = 1,
          key = 'tulen',
          title = 'Tulen · C3 Máu Tử',
          desc = 'C# Core tự xả Lôi Điểu máu tử',
          x = -152,
          y = -6
        },
        {
          pg = 1,
          key = 'hayate',
          title = 'Auto Hayate',
          desc = 'Bổ trợ khi Ulti + Cảnh báo nội năng',
          x = 152,
          y = -6
        },
        {
          pg = 1,
          key = 'thorne',
          title = 'Auto Thorne',
          desc = 'Tự nạp combo 3 viên đạn (S1)',
          x = -152,
          y = -72
        },
        {
          pg = 1,
          key = 'veera',
          title = 'Auto Veera (2-3-1)',
          desc = 'Tự dồn combo 2-3-1 khi địch <7.2m',
          x = 152,
          y = -72
        },
        {
          pg = 1,
          key = 'wukong',
          title = 'Auto Ngộ Không',
          desc = 'Tự đập nội tại cường hóa sau chiêu',
          x = -152,
          y = -138
        },
        {
          pg = 1,
          key = 'kriknak',
          title = 'Auto Kriknak',
          desc = 'Combo S1-AA-S2-AA ngay khi đáp S3',
          x = 152,
          y = -138
        },
        {
          pg = 2,
          key = 'ilumia',
          title = 'Ilumia · C3 Máu Tử',
          desc = 'C# Core tự xả C3 toàn bản đồ',
          x = -152,
          y = 60
        },
        {
          pg = 2,
          key = 'elsu',
          title = 'Elsu · Gom Đạn C2',
          desc = 'C# Core tự gom & ngắm đạn C2',
          x = 152,
          y = 60
        },
        {
          pg = 2,
          key = 'preyta',
          title = 'Preyta · Hướng C3',
          desc = 'Kéo thả C3 khi C2 sẵn (Fake hướng)',
          x = -152,
          y = -6
        },
        {
          pg = 2,
          key = 'dirak',
          title = 'Dirak · Combo C1+C2',
          desc = 'C# Core tự nối combo C1+C2',
          x = 152,
          y = -6
        },
      }
      local _v678 = {}
      for _v679 = 1, #_v677 do
        local _v67a = _v677[_v679]
        local _v67b = _v5c6(_v670, 'V7_' .. _v67a.key, _v67a.x, _v67a.y, 290, 58)
        local _v67c, _v67d = _v5e1(_v67b, _v5ba, function ()
          _v669[_v67a.key] = (_v669[_v67a.key] == 1) and 0 or 1
          _b.PlayerPrefs.SetInt(_v668[_v67a.key], _v669[_v67a.key])
          _v66b()
          if _at.meoHeroAuto then
            _at.meoHeroAuto.nextDraw = 0
            _at.meoHeroAuto.nextTick = 0
          end
          if _at.refreshHeroesTabUI then
            _at.refreshHeroesTabUI()
          end
        end, _v5b7.tile)
        local _v67e = _v5d5(_v67b, 'T', _v67a.title, -32, 10, 206, 20, 12, _v5c1, _b.TextAnchor.MiddleLeft)
        _v67e.fontStyle = _b.FontStyle.Bold
        _v5d5(_v67b, 'D', _v67a.desc, -32, -11, 206, 16, 9, _v5c2, _b.TextAnchor.MiddleLeft)
        local _v67f = _v5ea(_v67b, 118, 0, 24)
        _v678[_v679] = {
          pg = _v67a.pg,
          go = _v67b,
          key = _v67a.key,
          bg = _v67d,
          tick = _v67f
        }
      end
      _at.refreshHeroesTabUI = function ()
        local _v680 = _at.meoHeroAuto
        local _v681 = (_v680 and _v680.status) or 'Sẵn sàng'
        _v672.text = 'V8 • ' .. _v681
        local _v682 = _v680 and _v680.thornePresets and _v680.thornePresets[_v669.thornePreset]
        _v674.text = 'Đạn: ' .. (_v682 and _v682.label or '2T+1V')
        local _v683 = _at.v7Page or 1
        _v673:SetActive(_v683 == 1)
        _v676.text = (_v683 == 1 and 'Trang 1/2 ▸') or '◂ Trang 2/2'
        for _v684 = 1, #_v678 do
          local _v685 = _v678[_v684]
          _v685.go:SetActive(_v685.pg == _v683)
          local _v686 = (_v669[_v685.key] == 1)
          _v685.bg.color = _v686 and _v5bb or _v5ba
          _v5f5(_v685.tick, _v686, false)
        end
      end
      _at.refreshHeroesTabUI()
    end) then
      _at.heroTabFailed = true
      pcall(_at.clearDisabledHeroPrefs, true)
    end
    local _v687 = _v5c6(_v642, 'CloseBtn', 266, 0, 38, 38)
    _v5e1(_v687, _v5ba, _v61a, _v5b7.circle)
    local _v688 = _v5d5(_v687, 'X', '×', 0, 1, 38, 38, 22, _v5bc, _b.TextAnchor.MiddleCenter)
    _v688.fontStyle = _b.FontStyle.Bold
    local _v689 = {
      {
        key = 'hackMap',
        icon = '◉',
        title = 'ESP',
        desc = 'Bật/tắt tổng • Chỉnh chi tiết ở Tab ESP',
        x = -152,
        y = 88,
        w = 290,
        h = 72
      },
      {
        key = 'ttsScout',
        icon = '◎',
        title = 'CHECK ELO - HUỶ TRẬN',
        desc = 'Xem ELO hai đội và huỷ ở màn xác nhận',
        x = 152,
        y = 88,
        w = 290,
        h = 72
      },
      {
        key = 'unlockSkin',
        icon = '✦',
        title = 'UNLOCK SKIN VIP',
        desc = 'Mở khóa full skin, hiệu ứng hạ gục',
        x = -152,
        y = 6,
        w = 290,
        h = 72
      },
      {
        key = 'aim',
        icon = '⊕',
        title = 'AIM ĐOÁN HƯỚNG',
        desc = 'Đón hướng bậc 2 (25 tướng) • Chỉnh ở Tab Aim',
        x = 152,
        y = 6,
        w = 290,
        h = 72
      },
      {
        key = 'autoSkill',
        icon = '⚡',
        title = 'BỘC PHÁ & TRỪNG TRỊ',
        desc = 'Bộc Phá & Trừng Trị tự động',
        x = -152,
        y = -72,
        w = 290,
        h = 64
      },
      {
        key = 'checkProfile',
        icon = '◈',
        title = 'CHECK PROFILE',
        desc = 'Xem hồ sơ 2 đội lúc chọn tướng',
        x = 152,
        y = -72,
        w = 290,
        h = 64
      }
    }
    local _v68a = {}
    local _v68b = {}
    local function _v68c()
      for _v68d, _v68e in ipairs(_v689) do
        local _v68f = _C[_v68e.key] ~= 0
        local _v690 = _v68a[_v68e.key]
        if _v690 then
          _v690.cardBg.color = _v68f and _v5bb or _v5ba
          _v690.iconBg.color = _v68f and _v5bd or _v5ae(.18, .19, .23, 1)
          _v690.iconTxt.color = _v68f and _v5bc or _v5c2
          _v5f5(_v690.tick, _v68f, false)
        end
      end
      local _v691 = _C.zoomVal or 1.0
      if _y and _y.zoomSliderSync then
        pcall(_y.zoomSliderSync, _v691)
      end
      if _y and _y.zoomBadgeTxt then
        local _v692 = (_v691 <= 1.05 and 'Gốc') or (_v691 < 1.6 and 'Vừa') or (_v691 < 2.2 and 'Xa') or (_v691 < 2.7 and 'Rất Xa') or 'Siêu Xa'
        _y.zoomBadgeTxt.text = string.format('%.1fx %s', _v691, _v692)
      end
    end
    for _v693, _v694 in ipairs(_v689) do
      local _v695 = _v694.w * 0.5
      local _v696 = _v5c6(_v651, 'Bento_' .. _v694.key, _v694.x, _v694.y, _v694.w, _v694.h)
      local function _v697()
        if _v694.key == 'aim' and _C.aim == 0 then
          _C.aimLive = 1
          pcall(_b.PlayerPrefs.SetInt, _a8, 1)
        end
        if _v694.key == 'autoSkill' and _C.autoSkill == 0 then
          _C.smiteLive = 1
          pcall(_b.PlayerPrefs.SetInt, _a2, 1)
        end
        _C[_v694.key] = (_C[_v694.key] == 0) and 1 or 0
        _gw()
        _v68c()
      end
      local _v698, _v699 = _v5e1(_v696, _v5ba, _v697, _v5b7.tile)
      local _v69a = _v5c6(_v696, 'IconBg', -_v695 + 30, 0, 38, 38)
      local _v69b = _v5cf(_v69a, _v5bd, false, _v5b7.circle)
      local _v69c = _v5d5(_v69a, 'I', _v694.icon, 0, 0, 38, 38, 17, _v5bc, _b.TextAnchor.MiddleCenter)
      _v69c.fontStyle = _b.FontStyle.Bold
      local _v69d = _v694.w - 104
      local _v69e = -_v695 + 56 + _v69d * 0.5
      local _v69f = _v5d5(_v696, 'Title', _v694.title, _v69e, 10, _v69d, 22, 14, _v5c1)
      _v69f.fontStyle = _b.FontStyle.Bold
      _v5d5(_v696, 'Desc', _v694.desc, _v69e, -11, _v69d, 18, 11, _v5c2)
      local _v6a0 = _v5ea(_v696, _v695 - 26, 0, 24)
      _v68a[_v694.key] = { cardBg = _v699, iconBg = _v69b, iconTxt = _v69c, tick = _v6a0, }
    end
    local _v6a1 = _v5c6(_v651, 'ZoomSection', 0, -148, 594, 72)
    _v5cf(_v6a1, _v5b9, false, _v5b7.tile)
    local _v6a2 = _v5d5(_v6a1, 'ZTitle', '✦  GÓC NHÌN CAMERA (1.0x — 3.0x)', -140, 20, 290, 20, 13, _v5bc)
    _v6a2.fontStyle = _b.FontStyle.Bold
    local _v6a3 = _v5c6(_v6a1, 'ZBadge', 232, 20, 104, 22)
    local _v6a4, _v6a5, _v6a6, _v6a7 = nil, nil, nil, false
    local _v6a8 = 0
    local function _v6a9(_v6aa, _v6ab)
      local _v6ac = math.floor(math.max(1.0, math.min(3.0, tonumber(_v6aa) or 1.0)) * 10 + 0.5) / 10
      if math.abs(_v6ac - (_C.zoomVal or 1.0)) < 0.01 and _v6ab then
        return
      end
      _C.zoomVal = _v6ac
      if _v6ab then
        pcall(function ()
          _b.PlayerPrefs.SetFloat(_B.zoomVal, _v6ac)
          _b.PlayerPrefs.SetFloat('__ifxChatCameraV1', _v6ac)
          _b.PlayerPrefs.SetFloat('iFix.Camera.Zoom.v1', _v6ac)
          local _v6ad = _b.Time.realtimeSinceStartup or 0
          if _v6ad - _v6a8 >= 0.08 or _v6ad < _v6a8 then
            _v6a8 = _v6ad
            _b.PlayerPrefs.Save()
            _U(_v6ac)
          end
        end)
        _v68c()
      else
        _gw()
        _v68c()
      end
    end
    _v5e1(_v6a3, _v5bd, function ()
      _v6a9(1.0, false)
    end, _v5b7.pill)
    local _v6ae = _v5d5(_v6a3, 'Txt', '1.0x Gốc', 0, 0, 100, 20, 11, _v5bc, _b.TextAnchor.MiddleCenter)
    _v6ae.fontStyle = _b.FontStyle.Bold
    local _v6af = _v5c6(_v6a1, 'ZMinus', -266, -10, 34, 26)
    _v5e1(_v6af, _v5ba, function ()
      _v6a9((_C.zoomVal or 1.0) - 0.1, false)
    end, _v5b7.pill)
    local _v6b0 = _v5d5(_v6af, 'L', '−', 0, 0, 32, 24, 16, _v5bc, _b.TextAnchor.MiddleCenter)
    _v6b0.fontStyle = _b.FontStyle.Bold
    local _v6b1 = _v5c6(_v6a1, 'ZPlus', 266, -10, 34, 26)
    _v5e1(_v6b1, _v5ba, function ()
      _v6a9((_C.zoomVal or 1.0) + 0.1, false)
    end, _v5b7.pill)
    local _v6b2 = _v5d5(_v6b1, 'L', '+', 0, 0, 32, 24, 16, _v5bc, _b.TextAnchor.MiddleCenter)
    _v6b2.fontStyle = _b.FontStyle.Bold
    local _v6b3 = 474
    local _v6b4 = _v5c6(_v6a1, 'ZSlider', 0, -10, _v6b3, 28)
    _v5cf(_v6b4, _v5ae(0, 0, 0, 0), true)
    local _v6b5 = _v5c6(_v6b4, 'Bg', 0, 0, _v6b3, 8)
    _v5cf(_v6b5, _v5c4, false, _v5b7.pill)
    local _v6b6 = _v5c6(_v6b4, 'FillArea', 0, 0, _v6b3, 8)
    local _v6b7 = _v5c6(_v6b6, 'Fill', 0, 0, 0, 0)
    _v6a5 = _v6b7:GetComponent(typeof(_b.RectTransform))
    _v6a5.anchorMin, _v6a5.anchorMax, _v6a5.pivot = _v5ad(0, 0), _v5ad(0, 1), _v5ad(0, 0.5)
    _v6a5.offsetMin, _v6a5.offsetMax = _v5ad(0, 0), _v5ad(0, 0)
    _v5cf(_v6b7, _v5bc, false, _v5b7.pill)
    local _v6b8 = _v5c6(_v6b4, 'HandleArea', 0, 0, _v6b3 - 22, 28)
    local _v6b9 = _v5c6(_v6b8, 'Handle', 0, 0, 22, 22)
    _v6a6 = _v6b9:GetComponent(typeof(_b.RectTransform))
    local _v6ba = _v5cf(_v6b9, _v5bc, true, _v5b7.circle)
    local _v6bb = _v5c6(_v6b9, 'Core', 0, 0, 8, 8)
    _v5cf(_v6bb, _v5c5, false, _v5b7.circle)
    pcall(function ()
      local _v6bc = _v6b4:AddComponent(typeof(_v5ac.Slider))
      _v6bc.minValue = 10
      _v6bc.maxValue = 30
      _v6bc.wholeNumbers = true
      _v6bc.direction = _v5ac.Slider.Direction.LeftToRight
      _v6bc.fillRect = _v6a5
      _v6bc.handleRect = _v6a6
      _v6bc.targetGraphic = _v6ba
      _v6bc.value = math.floor((_C.zoomVal or 1.0) * 10 + 0.5)
      local _v6be = function (_v6bd)
        if _v6a7 then
          return
        end
        _v6a9((tonumber(_v6bd) or 10) / 10, true)
      end
      _v5b0[#_v5b0 + 1] = _v6be
      _v6bc.onValueChanged:AddListener(_v6be)
      _v6a4 = _v6bc
    end)
    local _v6bf = {
      { 1.0, '1.0x' },
      { 1.5, '1.5x' },
      { 2.0, '2.0x' },
      { 2.5, '2.5x' },
      { 3.0, '3.0x' }
    }
    for _v6c0, _v6c1 in ipairs(_v6bf) do
      local _v6c2 = ((_v6c1[1] - 1.0) / 2.0 - 0.5) * (_v6b3 - 24)
      _v5d5(_v6a1, 'ZT_' .. _v6c1[2], _v6c1[2], _v6c2, -27, 42, 12, 9, _v5c2, _b.TextAnchor.MiddleCenter)
    end
    local function _v6c3(_v6c4)
      local _v6c5 = math.max(0, math.min(1, ((_v6c4 or 1.0) - 1.0) / 2.0))
      if _v6a4 then
        _v6a7 = true
        pcall(function ()
          _v6a4.value = math.floor((_v6c4 or 1.0) * 10 + 0.5)
        end)
        _v6a7 = false
      else
        if _v6a5 then
          _v6a5.anchorMax = _v5ad(_v6c5, 1)
        end
        if _v6a6 then
          _v6a6.anchoredPosition = _v5ad((_v6c5 - 0.5) * (_v6b3 - 22), 0)
        end
      end
    end
    _v5d5(_v651, 'FooterLeft', '●  Kéo nút tròn [S] [TT] [BD] [AIM] [EDR] đến vị trí bất kỳ trên màn hình', -100, -198, 390, 18, 11, _v5c2)
    local _v6c6 = _v5c6(_v651, 'HideBtn', 226, -198, 136, 24)
    _v5e1(_v6c6, _v5bd, _v61a, _v5b7.pill)
    local _v6c7 = _v5d5(_v6c6, 'Txt', 'Thu gọn Menu  ▲', 0, 0, 130, 22, 11, _v5bc, _b.TextAnchor.MiddleCenter)
    _v6c7.fontStyle = _b.FontStyle.Bold
    pcall(function ()
      local _v6c8 = _v5c6(_v652, 'EspHeaderCard', 0, 100, 594, 44)
      _v5cf(_v6c8, _v5b9, false, _v5b7.tile)
      local _v6c9 = _v5d5(_v6c8, 'T', '◉  ESP RỜI — LWS2K6 (BẬT/TẮT TỪNG PHẦN)', -146, 9, 288, 20, 12, _v5c1)
      _v6c9.fontStyle = _b.FontStyle.Bold
      local _v6ca = _v5d5(_v6c8, 'Sub', 'Mục nào tắt sẽ bỏ qua hoàn toàn — tối ưu FPS cao nhất', -146, -10, 288, 16, 10, _v5c2)
      local _v6cb = _v5c6(_v6c8, 'EspAllBtn', 76, 0, 84, 28)
      _v5e1(_v6cb, _v5ba, function ()
        local _v6cc = false
        for _v6cd, _v6ce in pairs(_at.espSub) do
          if _v6cd ~= 'bossBuffOnly' and _v6ce == 0 then
            _v6cc = true
            break
          end
        end
        local _v6cf = _v6cc and 1 or 0
        for _v6d0, _v6d1 in pairs(_at.espPrefs) do
          if _v6d0 ~= 'bossBuffOnly' then
            _at.espSub[_v6d0] = _v6cf
            pcall(_b.PlayerPrefs.SetInt, _v6d1, _v6cf)
          end
        end
        pcall(_b.PlayerPrefs.Save)
        _at.syncEsp()
        if _v658 then
          _v658()
        end
      end, _v5b7.pill)
      local _v6d2 = _v5d5(_v6cb, 'Lbl', 'Bật/Tắt hết', 0, 0, 80, 22, 10, _v5c1, _b.TextAnchor.MiddleCenter)
      _v6d2.fontStyle = _b.FontStyle.Bold
      local _v6d3 = _v5c6(_v6c8, 'EspMaster', 208, 0, 154, 30)
      local _v6d4, _v6d5 = _v5e1(_v6d3, _v5ba, function ()
        _C.hackMap = (_C.hackMap == 0) and 1 or 0
        _gw()
        _v68c()
        if _v658 then
          _v658()
        end
      end, _v5b7.tile)
      local _v6d6 = _v5d5(_v6d3, 'Lbl', 'ESP Tổng', -14, 0, 104, 24, 11, _v5c1, _b.TextAnchor.MiddleLeft)
      _v6d6.fontStyle = _b.FontStyle.Bold
      local _v6d7 = _v5ea(_v6d3, 56, 0, 20)
      local _v6d8 = {
        {
          key = 'box',
          icon = '▣',
          title = 'ESP Khung & Avatar',
          desc = 'Khung đỏ + mặt tướng khi ẩn sight',
          x = -151,
          y = 53
        },
        {
          key = 'hpBar',
          icon = '▮',
          title = 'ESP Thanh Máu Địch',
          desc = 'Thanh máu dọc bên cạnh khung đỏ',
          x = 151,
          y = 53
        },
        {
          key = 'hpText',
          icon = '♥',
          title = 'ESP Số Máu (4.5k)',
          desc = 'Số máu trên khung (tự mất khi lộ sight)',
          x = -151,
          y = 11
        },
        {
          key = 'skillCd',
          icon = '⏱',
          title = 'ESP Hồi Chiêu 4 Ô',
          desc = 'Hồi chiêu + bổ trợ dưới chân tướng địch',
          x = 151,
          y = 11
        },
        {
          key = 'enemyBar',
          icon = '★',
          title = 'Thanh 5 Tướng + Bổ Trợ',
          desc = '5 avatar địch, chiêu cuối & bổ trợ cố định',
          x = -151,
          y = -31
        },
        {
          key = 'heroMm',
          icon = '◎',
          title = 'ESP Minimap Tướng',
          desc = 'Hiện icon tướng địch ẩn sight trên map',
          x = 151,
          y = -31
        },
        {
          key = 'jungle3d',
          icon = '◈',
          title = 'ESP Máu Quái 3D',
          desc = 'Vàng: Rồng/Tà • Xanh: Bùa • Trắng: Quái',
          x = -151,
          y = -73
        },
        {
          key = 'jungleMm',
          icon = '●',
          title = 'Minimap Quái Rừng',
          desc = 'Phân màu Rồng/Tà (vàng), Bùa (xanh), Quái',
          x = 151,
          y = -73
        },
        {
          key = 'soldierMm',
          icon = '●',
          title = 'Minimap Lính Địch',
          desc = 'Chấm đỏ lính còn sống ngoài tầm nhìn',
          x = 151,
          y = -115
        },
        {
          key = 'soldier3d',
          icon = '▤',
          title = 'ESP Máu Lính 3D',
          desc = 'Thanh máu lính ngoài tầm nhìn',
          x = -151,
          y = -115
        },
        {
          key = 'bossBuffOnly',
          icon = '◆',
          title = 'Lọc: Chỉ Rồng & Bùa',
          desc = 'Ẩn quái nhỏ, chỉ hiện Rồng/Tà & 2 Bùa',
          x = -151,
          y = -157
        },
      }
      local _v6d9 = {}
      for _v6da, _v6db in ipairs(_v6d8) do
        local _v6dc = _v5c6(_v652, 'EspCard_' .. _v6db.key, _v6db.x, _v6db.y, 291, 37)
        local _v6dd, _v6de = _v5e1(_v6dc, _v5ba, function ()
          _at.espSub[_v6db.key] = (_at.espSub[_v6db.key] == 0) and 1 or 0
          pcall(function ()
            _b.PlayerPrefs.SetInt(_at.espPrefs[_v6db.key], _at.espSub[_v6db.key])
            _b.PlayerPrefs.Save()
          end)
          _at.syncEsp()
          if _v658 then
            _v658()
          end
        end, _v5b7.tile)
        local _v6df = _v5c6(_v6dc, 'IcBg', -122, 0, 28, 28)
        local _v6e0 = _v5cf(_v6df, _v5bd, false, _v5b7.circle)
        local _v6e1 = _v5d5(_v6df, 'I', _v6db.icon, 0, 0, 26, 26, 13, _v5bc, _b.TextAnchor.MiddleCenter)
        _v6e1.fontStyle = _b.FontStyle.Bold
        local _v6e2 = _v5d5(_v6dc, 'T', _v6db.title, -2, 8, 196, 16, 11, _v5c1)
        _v6e2.fontStyle = _b.FontStyle.Bold
        local _v6e3 = _v5d5(_v6dc, 'D', _v6db.desc, -2, -8, 196, 14, 9, _v5c2)
        local _v6e4 = _v5ea(_v6dc, 120, 0, 22)
        _v6d9[_v6db.key] = { bg = _v6de, icImg = _v6e0, icTxt = _v6e1, tick = _v6e4 }
      end
      _v5d5(_v652, 'EspFooterLeft', '●  Bật công tắc tổng ESP (Tab Chính hoặc phía trên) để kích hoạt bộ ESP', -100, -198, 390, 18, 11, _v5c2)
      local _v6e5 = _v5c6(_v652, 'EspHideBtn', 226, -198, 136, 24)
      _v5e1(_v6e5, _v5bd, _v61a, _v5b7.pill)
      local _v6e6 = _v5d5(_v6e5, 'Txt', 'Thu gọn Menu  ▲', 0, 0, 130, 22, 11, _v5bc, _b.TextAnchor.MiddleCenter)
      _v6e6.fontStyle = _b.FontStyle.Bold
      _v658 = function ()
        pcall(function ()
          local _v6e7 = (_C.hackMap ~= 0)
          _v6d5.color = _v6e7 and _v5bb or _v5ba
          _v6d6.color = _v6e7 and _v5c1 or _v5c2
          _v5f5(_v6d7, _v6e7, false)
          local _v6e8 = 0
          for _v6e9, _v6ea in pairs(_v6d9) do
            local _v6eb = (_at.espSub[_v6e9] ~= 0)
            if _v6e9 ~= 'bossBuffOnly' and _v6eb then
              _v6e8 = _v6e8 + 1
            end
            _v6ea.bg.color = _v6eb and _v5bb or _v5ba
            _v6ea.icImg.color = _v6eb and _v5bd or _v5ae(.18, .19, .23, 1)
            _v6ea.icTxt.color = _v6eb and _v5bc or _v5c2
            _v5f5(_v6ea.tick, _v6eb, false)
          end
          _v6d2.text = (_v6e8 == 10) and 'Tắt hết' or 'Bật hết'
        end)
      end
    end)
    pcall(function ()
      local _v6ec = _v5c6(_v653, 'AimHeaderCard', 0, 100, 594, 46)
      _v5cf(_v6ec, _v5b9, false, _v5b7.tile)
      local _v6ed = _v5d5(_v6ec, 'T', '⊕  AIM ĐOÁN HƯỚNG BẬC 2 — 25 TƯỚNG', -148, 9, 280, 20, 12, _v5c1)
      _v6ed.fontStyle = _b.FontStyle.Bold
      local _v6ee = _v5d5(_v6ec, 'HeroInfo', 'Preset: Tự động • Ping +40 • Khi dùng chiêu', -148, -10, 280, 16, 9, _v5c2)
      local _v6ef = _v5c6(_v6ec, 'AimNoSight', 64, 0, 128, 30)
      local _v6f1, _v6f2 = _v5e1(_v6ef, _v5ba, function ()
        _C.aimNoSight = (_C.aimNoSight == 0) and 1 or 0
        pcall(function ()
          _b.PlayerPrefs.SetInt(_at.aimNoSightPref, _C.aimNoSight)
          local _v6f0 = (_C.aim ~= 0 and _C.aimLive ~= 0)
          _d7(_v6f0)
          _b.PlayerPrefs.Save()
        end)
        if _v659 then
          _v659()
        end
      end, _v5b7.tile)
      local _v6f3 = _v5d5(_v6ef, 'Lbl', 'Aim Bụi', -14, 0, 82, 24, 10, _v5c1, _b.TextAnchor.MiddleLeft)
      _v6f3.fontStyle = _b.FontStyle.Bold
      local _v6f4 = _v5ea(_v6ef, 44, 0, 20)
      local _v6f5 = _v5c6(_v6ec, 'AimMaster', 210, 0, 148, 30)
      local _v6f6, _v6f7 = _v5e1(_v6f5, _v5ba, function ()
        _C.aim = (_C.aim == 0) and 1 or 0
        if _C.aim ~= 0 then
          _C.aimLive = 1
          pcall(_b.PlayerPrefs.SetInt, _a8, 1)
        end
        _gw()
        _v68c()
        if _v659 then
          _v659()
        end
      end, _v5b7.tile)
      local _v6f8 = _v5d5(_v6f5, 'Lbl', 'AIM Tổng', -14, 0, 98, 24, 11, _v5c1, _b.TextAnchor.MiddleLeft)
      _v6f8.fontStyle = _b.FontStyle.Bold
      local _v6f9 = _v5ea(_v6f5, 54, 0, 20)
      local _v6fa = _v5c6(_v653, 'AimModeCard', 0, 38, 594, 64)
      _v5cf(_v6fa, _v5b9, false, _v5b7.tile)
      local _v6fb = _v5d5(_v6fa, 'Title', '✦  MỤC TIÊU AIM (LIVE)', -186, 19, 200, 18, 11, _v5bc)
      _v6fb.fontStyle = _b.FontStyle.Bold
      local _v6fc = _v5d5(_v6fa, 'Desc', 'Ưu tiên địch gần tia kỹ năng nhất (Khuyên dùng)', 106, 19, 360, 16, 10, _v5c2, _b.TextAnchor.MiddleRight)
      local _v6fd = {}
      for _v6fe, _v6ff in ipairs(_cV) do
        local _v700 = -216 + (_v6fe - 1) * 144
        local _v701 = _v5c6(_v6fa, 'AimMode_' .. _v6ff.id, _v700, -11, 134, 28)
        local _v702, _v703 = _v5e1(_v701, _v5ba, function ()
          _C.aimTargetMode = _v6ff.id
          pcall(function ()
            _b.PlayerPrefs.SetInt(_ac, _v6ff.id)
            _b.PlayerPrefs.SetInt('iFix.AIM.TargetMode.v1', _v6ff.id)
            _b.PlayerPrefs.Save()
          end)
          if _v659 then
            _v659()
          end
        end, _v5b7.pill)
        local _v704 = _v5d5(_v701, 'Lbl', _v6ff.label, 0, 0, 128, 24, 11, _v5c1, _b.TextAnchor.MiddleCenter)
        _v704.fontStyle = _b.FontStyle.Bold
        _v6fd[_v6ff.id] = { bg = _v703, txt = _v704, desc = _v6ff.desc }
      end
      local _v705 = _v5c6(_v653, 'AimTuneCard', 0, -32, 594, 66)
      _v5cf(_v705, _v5b9, false, _v5b7.tile)
      local _v706 = _v5d5(_v705, 'DrawHdr', '✦  ĐƯỜNG KẺ AIM', -148, 19, 270, 18, 11, _v5bc, _b.TextAnchor.MiddleLeft)
      _v706.fontStyle = _b.FontStyle.Bold
      local _v707 = _v5d5(_v705, 'LeadHdr', '✦  BÙ PING / ĐỘ CHUẨN', 152, 19, 270, 18, 11, _v5bc, _b.TextAnchor.MiddleLeft)
      _v707.fontStyle = _b.FontStyle.Bold
      local _v708 = {}
      for _v709, _v70a in ipairs(_cW) do
        local _v70b = -240 + (_v709 - 1) * 92
        local _v70c = _v5c6(_v705, 'AimDraw_' .. _v70a.id, _v70b, -11, 86, 28)
        local _v70e, _v70f = _v5e1(_v70c, _v5ba, function ()
          _C.aimDrawMode = _v70a.id
          pcall(function ()
            _b.PlayerPrefs.SetInt(_ad, _v70a.id)
            local _v70d = (_C.aim ~= 0 and _C.aimLive ~= 0)
            _d7(_v70d)
            _b.PlayerPrefs.Save()
          end)
          if _v659 then
            _v659()
          end
        end, _v5b7.pill)
        local _v710 = _v5d5(_v70c, 'Lbl', _v70a.label, 0, 0, 82, 24, 10, _v5c1, _b.TextAnchor.MiddleCenter)
        _v710.fontStyle = _b.FontStyle.Bold
        _v708[_v70a.id] = { bg = _v70f, txt = _v710, name = _v70a.name }
      end
      local _v711 = {}
      for _v712, _v713 in ipairs(_cX) do
        local _v714 = 56 + (_v712 - 1) * 92
        local _v715 = _v5c6(_v705, 'AimLead_' .. _v713.id, _v714, -11, 86, 28)
        local _v716, _v717 = _v5e1(_v715, _v5ba, function ()
          _C.aimLeadMode = _v713.id
          pcall(function ()
            _b.PlayerPrefs.SetInt(_ae, _v713.id)
            _dl(_c_ > 0 and _c_ or 0)
            _b.PlayerPrefs.Save()
          end)
          if _v659 then
            _v659()
          end
        end, _v5b7.pill)
        local _v718 = _v5d5(_v715, 'Lbl', _v713.label, 0, 0, 82, 24, 10, _v5c1, _b.TextAnchor.MiddleCenter)
        _v718.fontStyle = _b.FontStyle.Bold
        _v711[_v713.id] = { bg = _v717, txt = _v718, name = _v713.name }
      end
      local _v719 = _v5c6(_v653, 'EdrasCard', -151, -98, 291, 52)
      _v5cf(_v719, _v5b9, false, _v5b7.tile)
      local _v71a = _v5c6(_v719, 'IconBg', -124, 0, 30, 30)
      local _v71b = _v5cf(_v71a, _v5bd, false, _v5b7.circle)
      local _v71c = _v5d5(_v71a, 'I', '⚡', 0, 0, 28, 28, 14, _v5bc, _b.TextAnchor.MiddleCenter)
      _v71c.fontStyle = _b.FontStyle.Bold
      local _v71d = _v5d5(_v719, 'Title', 'AUTO EDRAS [EDR]', -14, 10, 178, 17, 11, _v5c1)
      _v71d.fontStyle = _b.FontStyle.Bold
      local _v71e = _v5d5(_v719, 'Status', 'Combo vô hạn • C# Core', -14, -9, 178, 15, 9, _v5c2)
      local _v71f = _v5c6(_v719, 'EdrasToggle', 116, 0, 42, 34)
      local _v720, _v721 = _v5e1(_v71f, _v5ae(0, 0, 0, 0.004), function ()
        _C.edras = (_C.edras == 0) and 1 or 0
        if _C.edras ~= 0 then
          _C.edrasLive = 1
          pcall(_b.PlayerPrefs.SetInt, _ab, 1)
        elseif _ar then
          _ar.reset()
        end
        _gw()
        if _at.syncCoreHeroPrefs then
          pcall(_at.syncCoreHeroPrefs)
        end
        if _v659 then
          _v659()
        end
      end, _v5b7.tile) local _v722 = _v5ea(_v71f, 0, 0, 24) local _v723 = _v5c6(_v653, 'FloV1Card', 151, -98, 291, 52) _v5cf(_v723, _v5b9, false, _v5b7.tile) local _v724 = _v5c6(_v723, 'IconBg', -124, 0, 30, 30) local _v725 = _v5cf(_v724, _v5ae(.18, .19, .23, 1), false, _v5b7.circle) local _v726 = _v5d5(_v724, 'I', '✿', 0, 0, 28, 28, 14, _v5c2, _b.TextAnchor.MiddleCenter) _v726.fontStyle = _b.FontStyle.Bold local _v727 = _v5d5(_v723, 'Title', _v5aa and 'AUTO FLO [FLO]' or 'AUTO FLO V1 [FLO]', _v5aa and -54 or -14, 10, _v5aa and 108 or 178, 17, 10, _v5c1) _v727.fontStyle = _b.FontStyle.Bold local _v728 = _v5d5(_v723, 'Status', _v5aa and 'V1 Chuẩn • PvP' or 'C2+ĐT • Tay tung C1 & lướt hoa', _v5aa and -54 or -14, -9, _v5aa and 108 or 178, 15, 9, _v5c2) local _v729, _v72a, _v72b, _v72c if _v5aa then
        local _v72d = _v5c6(_v723, 'FloModeToggle', 26, 0, 42, 26)
        local _v72e
        _v72e, _v729 = _v5e1(_v72d, _v5ba, function ()
          _at.floMode = (_at.floMode == 2) and 1 or 2
          pcall(function ()
            _b.PlayerPrefs.SetInt(_at.floModePref, _at.floMode)
            if _at.syncBeeFloPrefs then
              _at.syncBeeFloPrefs()
            end
            _at.updateFloOrbVisual()
            _b.PlayerPrefs.Save()
          end)
          if _v659 then
            _v659()
          end
        end, _v5b7.pill)
        _v72a = _v5d5(_v72d, 'Lbl', 'V1', 0, 0, 38, 20, 9, _v5c1, _b.TextAnchor.MiddleCenter)
        _v72a.fontStyle = _b.FontStyle.Bold
        local _v72f = _v5c6(_v723, 'FloPveToggle', 74, 0, 44, 26)
        local _v730
        _v730, _v72b = _v5e1(_v72f, _v5ba, function ()
          _at.floPve = (_at.floPve == 0) and 1 or 0
          pcall(function ()
            _b.PlayerPrefs.SetInt(_at.floPvePref, _at.floPve)
            if _at.syncBeeFloPrefs then
              _at.syncBeeFloPrefs()
            end
            _b.PlayerPrefs.Save()
          end)
          if _v659 then
            _v659()
          end
        end, _v5b7.pill)
        _v72c = _v5d5(_v72f, 'Lbl', 'PvE', 0, 0, 40, 20, 9, _v5c1, _b.TextAnchor.MiddleCenter)
        _v72c.fontStyle = _b.FontStyle.Bold
      end local _v731 = _v5c6(_v723, 'FloV1Toggle', _v5aa and 121 or 116, 0, 40, 34) local _v732, _v733 = _v5e1(_v731, _v5ae(0, 0, 0, 0.004), function ()
        _at.floV1 = (_at.floV1 == 0) and 1 or 0
        if _at.floV1 ~= 0 then
          _at.floLive = 1
          pcall(_b.PlayerPrefs.SetInt, _at.floLivePref, 1)
        elseif _at.meoFlo then
          _at.meoFlo.reset()
        end
        _gw()
        if _v659 then
          _v659()
        end
      end, _v5b7.tile) local _v734 = _v5ea(_v731, 0, 0, 22) local _v735 = _v5c6(_v653, 'BugSkillCard', 0, -156, 594, 52) _v5cf(_v735, _v5b9, false, _v5b7.tile) local _v736 = _v5c6(_v735, 'IconBg', -266, 0, 34, 34) local _v737 = _v5cf(_v736, _v5ae(.18, .19, .23, 1), false, _v5b7.circle) local _v738 = _v5d5(_v736, 'I', '⌖', 0, 0, 32, 32, 16, _v5c2, _b.TextAnchor.MiddleCenter) _v738.fontStyle = _b.FontStyle.Bold local _v739 = _v5d5(_v735, 'Title', 'BUG TẦM SKILL — 27 TƯỚNG (+0.3→1.0m)', -58, 9, 360, 18, 12, _v5c1) _v739.fontStyle = _b.FontStyle.Bold local _v73a = _v5d5(_v735, 'Status', '●  Tắt mặc định • Đẩy nhẹ tầm kéo mép ngoài (cân nhắc khi leo rank cao)', -58, -10, 368, 16, 9, _v5c2) local _v73b = _v5c6(_v735, 'BugSkillToggle', 208, 0, 152, 30) local _v73c, _v73d = _v5e1(_v73b, _v5ba, function ()
        _at.bugSkill = (_at.bugSkill == 0) and 1 or 0
        if _at.bugSkill == 0 and _at.meoBugSkill then
          _at.meoBugSkill.reset()
        end
        _gw()
        if _v659 then
          _v659()
        end
      end, _v5b7.tile) local _v73e = _v5d5(_v73b, 'Lbl', 'Bug Skill', -14, 0, 102, 24, 11, _v5c1, _b.TextAnchor.MiddleLeft) _v73e.fontStyle = _b.FontStyle.Bold local _v73f = _v5ea(_v73b, 54, 0, 20) _v5d5(_v653, 'AimFooterLeft', '●  Bấm icon [AIM], [EDR] hoặc [FLO] trên màn hình để bật/tắt nhanh trong combat', -100, -198, 390, 18, 11, _v5c2) local _v740 = _v5c6(_v653, 'AimHideBtn', 226, -198, 136, 24) _v5e1(_v740, _v5bd, _v61a, _v5b7.pill) local _v741 = _v5d5(_v740, 'Txt', 'Thu gọn Menu  ▲', 0, 0, 130, 22, 11, _v5bc, _b.TextAnchor.MiddleCenter) _v741.fontStyle = _b.FontStyle.Bold _v659 = function ()
        pcall(function ()
          local _v742 = (_C.aim ~= 0)
          local _v743 = (_v742 and _C.aimLive ~= 0)
          _v6f7.color = _v743 and _v5bb or _v5ba
          _v6f8.color = _v743 and _v5c1 or (_v742 and _v5bc or _v5c2)
          _v6f8.text = _v743 and 'AIM Tổng' or (_v742 and 'AIM (Tạm)' or 'AIM Tổng')
          _v5f5(_v6f9, _v743, _v742 and not _v743)
          local _v744 = (_C.aimNoSight ~= 0)
          _v6f2.color = _v744 and _v5bb or _v5ba
          _v6f3.color = _v744 and _v5c1 or _v5c2
          _v5f5(_v6f4, _v744, false)
          local _v745 = _cY[_c_] or _cZ
          local _v746, _v747 = _d1()
          local _v748 = _d5()
          local _v749 = (_v708[_v748] and _v708[_v748].name) or 'Khi dùng chiêu'
          _v6ee.text = 'Preset: ' .. _v745.name .. ' • ' .. _v747 .. ' • Đường kẻ: ' .. _v749
          local _v74a = _C.aimTargetMode or 3
          for _v74b, _v74c in pairs(_v6fd) do
            local _v74d = (_v74b == _v74a)
            _v74c.bg.color = _v74d and _v5bc or _v5ba
            _v74c.txt.color = _v74d and _v5c5 or _v5c1
            if _v74d then
              _v6fc.text = _v74c.desc
            end
          end
          for _v74e, _v74f in pairs(_v708) do
            local _v750 = (_v74e == _v748)
            _v74f.bg.color = _v750 and _v5bc or _v5ba
            _v74f.txt.color = _v750 and _v5c5 or _v5c1
          end
          local _v751 = _C.aimLeadMode
          if _v751 ~= 0 and _v751 ~= 1 and _v751 ~= 2 then
            _v751 = 1
          end
          for _v752, _v753 in pairs(_v711) do
            local _v754 = (_v752 == _v751)
            _v753.bg.color = _v754 and _v5bc or _v5ba
            _v753.txt.color = _v754 and _v5c5 or _v5c1
          end
          local _v755 = (_C.edras ~= 0)
          local _v756 = (_v755 and _C.edrasLive ~= 0)
          _v5f5(_v722, _v756, _v755 and not _v756)
          _v71b.color = _v756 and _v5bd or _v5ae(.18, .19, .23, 1)
          _v71c.color = _v756 and _v5bc or _v5c2
          _v71e.text = _v756 and 'Đang bật • Nút nổi [EDR]' or (_v755 and 'Tạm tắt • Bấm [EDR] để bật' or 'Combo vô hạn • C# Core')
          local _v757 = (_at.floV1 ~= 0)
          local _v758 = (_v757 and _at.floLive ~= 0)
          _v5f5(_v734, _v758, _v757 and not _v758)
          _v725.color = _v758 and _v5bd or _v5ae(.18, .19, .23, 1)
          _v726.color = _v758 and _v5bc or _v5c2
          if _v5aa then
            local _v759 = (_at.floMode == 2)
            if _v729 and _v72a then
              _v729.color = _v759 and _v5bc or _v5ba
              _v72a.color = _v759 and _v5c5 or _v5c1
              _v72a.text = _v759 and 'V2' or 'V1'
            end
            if _v72b and _v72c then
              local _v75a = (_at.floPve ~= 0)
              _v72b.color = _v75a and _v5bc or _v5ba
              _v72c.color = _v75a and _v5c5 or _v5c1
              _v72c.text = _v75a and 'PvE+' or 'PvE'
            end
            local _v75b = _v759 and 'V2 Cancel' or 'V1 Chuẩn'
            _v728.text = _v758 and (_v75b .. (_at.floPve ~= 0 and ' • +PvE' or ' • PvP')) or (_v757 and ('Tạm tắt • ' .. _v75b) or ('Chế độ: ' .. _v75b))
          else
            local _v75c = (_at.meoFlo and _at.meoFlo.status) or 'Đang bật • [FLO]'
            _v728.text = _v758 and tostring(_v75c) or (_v757 and 'Tạm tắt • Bấm [FLO]' or 'C2+ĐT • Tay tung C1 & lướt hoa')
          end
          local _v75d = (_at.bugSkill ~= 0)
          _v73d.color = _v75d and _v5bb or _v5ba
          _v73e.color = _v75d and _v5c1 or _v5c2
          _v5f5(_v73f, _v75d, false)
          _v737.color = _v75d and _v5bd or _v5ae(.18, .19, .23, 1)
          _v738.color = _v75d and _v5bc or _v5c2
          local _v75e = (_at.meoBugSkill and _at.meoBugSkill.status) or (_v75d and 'Sẵn sàng (27 tướng)' or 'Đang tắt')
          _v73a.text = '●  ' .. tostring(_v75e) .. ' • Tự khôi phục tầm gốc khi tắt'
        end)
      end
    end) pcall(function ()
      local _v75f = _v5c6(_v654, 'EqTopBar', 0, 102, 594, 42)
      _v5cf(_v75f, _v5b9, false, _v5b7.tile)
      local _v760 = _v5c6(_v75f, 'EqMaster', -216, 0, 148, 30)
      local _v761, _v762 = _v5e1(_v760, _v5ba, function ()
        _C.quickEquip = (_C.quickEquip == 0) and 1 or 0
        if _C.quickEquip ~= 0 then
          _C.bdLive = 1
          pcall(function ()
            _b.PlayerPrefs.SetInt(_a5, 1)
          end)
        end
        _gw()
        if _v65a then
          _v65a()
        end
      end, _v5b7.tile)
      local _v763 = _v5d5(_v760, 'Lbl', 'Bán đồ', -14, 0, 100, 26, 11, _v5c1, _b.TextAnchor.MiddleLeft)
      _v763.fontStyle = _b.FontStyle.Bold
      local _v764 = _v5ea(_v760, 54, 0, 20)
      local _v765 = _v5c6(_v75f, 'EqTurbo', -72, 0, 128, 28)
      local _v766, _v767 = _v5e1(_v765, _v5bc, function ()
        _C.bdTurbo = (_C.bdTurbo == 0) and 1 or 0
        pcall(function ()
          _b.PlayerPrefs.SetInt(_af, _C.bdTurbo)
          _b.PlayerPrefs.Save()
        end)
        if _v65a then
          _v65a()
        end
      end, _v5b7.pill)
      local _v768 = _v5d5(_v765, 'Lbl', '⚡ SIÊU NHANH', 0, 0, 122, 24, 11, _v5c5, _b.TextAnchor.MiddleCenter)
      _v768.fontStyle = _b.FontStyle.Bold
      local _v769 = _v5c6(_v75f, 'EqSelAll', 42, 0, 78, 28)
      _v5e1(_v769, _v5bd, function ()
        _bn(true)
        if _v65a then
          _v65a()
        end
      end, _v5b7.pill)
      local _v76a = _v5d5(_v769, 'Lbl', 'Chọn tất', 0, 0, 74, 24, 10, _v5bc, _b.TextAnchor.MiddleCenter)
      _v76a.fontStyle = _b.FontStyle.Bold
      local _v76b = _v5c6(_v75f, 'EqSelNone', 126, 0, 74, 28)
      _v5e1(_v76b, _v5ba, function ()
        _bn(false)
        if _v65a then
          _v65a()
        end
      end, _v5b7.pill)
      local _v76c = _v5d5(_v76b, 'Lbl', 'Bỏ tất', 0, 0, 70, 24, 10, _v5c2, _b.TextAnchor.MiddleCenter)
      _v76c.fontStyle = _b.FontStyle.Bold
      local _v76d = _v5d5(_v75f, 'EqStatus', '11 món', 230, 0, 124, 26, 10, _v5c2, _b.TextAnchor.MiddleRight)
      _v65b = function ()
        if not _v654 or not _v654.activeInHierarchy then
          return
        end
        local _v76e = #_bl()
        local _v76f = _c6()
        local _v770 = _by()
        local _v771 = (_v76f and type(_v76f.status) == 'string' and _v76f.status ~= '') and _v76f.status or (_v770 and 'Sẵn sàng' or 'Đang tắt')
        _v76d.text = tostring(_v76e) .. '/11 • ' .. _v771
      end
      _v76d.resizeTextForBestFit = true
      _v76d.resizeTextMinSize, _v76d.resizeTextMaxSize = 8, 10
      local _v772 = {}
      local _v773 = {}
      for _v774 = 1, 11 do
        local _v775 = (_v774 - 1) % 2
        local _v776 = math.floor((_v774 - 1) / 2)
        local _v777 = (_v775 == 0) and -152 or 152
        local _v778 = 62 - _v776 * 31
        local _v779 = _v5c6(_v654, 'EqSlot_' .. _v774, _v777, _v778, 290, 27)
        local _v77b, _v77c = _v5e1(_v779, _v5ba, function ()
          local _v77a = _v773[_v774]
          if not _v77a then
            return
          end
          _bm(_v77a, not _bw(_v77a))
          if _v65a then
            _v65a()
          end
        end, _v5b7.tile)
        local _v77d = _v5d5(_v779, 'Rk', '#' .. _v774, -126, 0, 26, 22, 10, _v5bc, _b.TextAnchor.MiddleCenter)
        _v77d.fontStyle = _b.FontStyle.Bold
        local _v77e = _v5d5(_v779, 'Nm', '—', -16, 0, 184, 22, 11, _v5c1, _b.TextAnchor.MiddleLeft)
        _v77e.fontStyle = _b.FontStyle.Bold
        _v77e.resizeTextForBestFit = true
        _v77e.resizeTextMinSize, _v77e.resizeTextMaxSize = 9, 11
        local _v77f = _v5ea(_v779, 92, 0, 20)
        local _v780 = _v5c6(_v779, 'Up', 124, 0, 28, 21)
        local _v782, _v783 = _v5e1(_v780, _v5bd, function ()
          local _v781 = _v773[_v774]
          if not _v781 then
            return
          end
          _cm(_v781)
          if _v65a then
            _v65a()
          end
        end, _v5b7.pill)
        local _v784 = _v5d5(_v780, 'Lbl', '↑', 0, 0, 24, 20, 12, _v5bc, _b.TextAnchor.MiddleCenter)
        _v784.fontStyle = _b.FontStyle.Bold
        _v772[_v774] = {
          bg = _v77c,
          rank = _v77d,
          name = _v77e,
          chk = _v77f,
          upBg = _v783,
          upTxt = _v784
        }
      end
      local _v785 = _v5c6(_v654, 'EqSlot_Tip', 152, 62 - 5 * 31, 290, 27)
      _v5cf(_v785, _v5b9, false, _v5b7.tile)
      _v5d5(_v785, 'Tip', 'Siêu Nhanh: bán Giáp ngay lúc hồi sinh • 60Hz burst', 0, 0, 278, 22, 9, _v5c2, _b.TextAnchor.MiddleCenter)
      local _v786 = _v5c6(_v654, 'EqAutoBar', 0, -148, 594, 56)
      _v5cf(_v786, _v5b9, false, _v5b7.tile)
      local _v787 = {}
      local _v788 = {
        { key = 'orb', title = 'Quả cầu băng sương', x = -148 },
        { key = 'rock', title = 'Thuẫn nham thạch', x = 148 },
      }
      for _v789, _v78a in ipairs(_v788) do
        local _v78b = _v5c6(_v786, 'Auto_' .. _v78a.key, _v78a.x, 0, 286, 44)
        _v5cf(_v78b, _v5ba, false, _v5b7.tile)
        local _v78c = _v5d5(_v78b, 'T', _v78a.title, -54, 10, 166, 18, 11, _v5c1, _b.TextAnchor.MiddleLeft)
        _v78c.fontStyle = _b.FontStyle.Bold
        local _v78d = _v5c6(_v78b, 'Tg', -84, -10, 104, 22)
        local _v78e, _v78f = _v5e1(_v78d, _v5c4, function ()
          _cB(_v78a.key, not _cu(_v78a.key))
          if _v65a then
            _v65a()
          end
        end, _v5b7.tile)
        local _v790 = _v5ea(_v78d, -38, 0, 16)
        local _v791 = _v5d5(_v78d, 'Lbl', 'Tự bật', 12, 0, 68, 18, 10, _v5c2, _b.TextAnchor.MiddleLeft)
        _v791.fontStyle = _b.FontStyle.Bold
        local _v792 = _v5c6(_v78b, 'Minus', 42, 0, 26, 26)
        _v5e1(_v792, _v5bd, function ()
          _cP(_v78a.key, -5)
          if _v65a then
            _v65a()
          end
        end, _v5b7.circle)
        local _v793 = _v5d5(_v792, 'L', '-', 0, 0, 24, 24, 15, _v5bc, _b.TextAnchor.MiddleCenter)
        _v793.fontStyle = _b.FontStyle.Bold
        local _v794 = _v5d5(_v78b, 'Pct', '25%', 82, 0, 48, 24, 12, _v5bc, _b.TextAnchor.MiddleCenter)
        _v794.fontStyle = _b.FontStyle.Bold
        local _v795 = _v5c6(_v78b, 'Plus', 122, 0, 26, 26)
        _v5e1(_v795, _v5bd, function ()
          _cP(_v78a.key, 5)
          if _v65a then
            _v65a()
          end
        end, _v5b7.circle)
        local _v796 = _v5d5(_v795, 'L', '+', 0, 0, 24, 24, 15, _v5bc, _b.TextAnchor.MiddleCenter)
        _v796.fontStyle = _b.FontStyle.Bold
        _v787[_v78a.key] = { tgBg = _v78f, tgTick = _v790, tgTxt = _v791, pct = _v794 }
      end
      _v5d5(_v654, 'EqFooterLeft', '●  Bấm nút tròn [BD] trên màn hình để bật/tắt nhanh Auto Bán Đồ', -100, -198, 390, 18, 11, _v5c2)
      local _v797 = _v5c6(_v654, 'EqHideBtn', 226, -198, 136, 24)
      _v5e1(_v797, _v5bd, _v61a, _v5b7.pill)
      local _v798 = _v5d5(_v797, 'Txt', 'Thu gọn Menu  ▲', 0, 0, 130, 22, 11, _v5bc, _b.TextAnchor.MiddleCenter)
      _v798.fontStyle = _b.FontStyle.Bold
      _v65a = function ()
        pcall(function ()
          local _v799 = (_C.quickEquip ~= 0)
          local _v79a = (_v799 and _C.bdLive ~= 0)
          _v762.color = _v79a and _v5bb or _v5ba
          _v763.color = _v79a and _v5c1 or (_v799 and _v5bc or _v5c2)
          _v763.text = _v79a and 'Bán đồ' or (_v799 and 'Bán đồ (Tạm)' or 'Bán đồ')
          _v5f5(_v764, _v79a, _v799 and not _v79a)
          local _v79b = (_C.bdTurbo ~= 0)
          _v767.color = _v79b and _v5bc or _v5ba
          _v768.color = _v79b and _v5c5 or _v5c2
          _v768.text = _v79b and '⚡ SIÊU NHANH' or 'Chờ hiệu ứng'
          _v773 = _bk()
          local _v79c = 0
          for _v79d = 1, 11 do
            local _v79e = _v773[_v79d]
            local _v79f = _v772[_v79d]
            if _v79e and _v79f then
              local _v7a0 = _bw(_v79e)
              if _v7a0 then
                _v79c = _v79c + 1
              end
              _v79f.bg.color = _v7a0 and _v5ae(.27, .145, .20, 1) or _v5ae(.105, .110, .135, 1)
              _v79f.rank.text = _v7a0 and ('#' .. tostring(_v79c)) or '—'
              _v79f.rank.color = _v7a0 and _v5bc or _v5ae(.46, .48, .54, 1)
              _v79f.name.text = _b6[_v79e] or _v79e
              _v79f.name.color = _v7a0 and _v5c1 or _v5ae(.54, .57, .64, 1)
              _v5f5(_v79f.chk, _v7a0, false)
              _v79f.upBg.color = (_v79d == 1) and _v5ae(.16, .17, .21, .75) or _v5bd
              _v79f.upTxt.color = (_v79d == 1) and _v5c2 or _v5bc
            end
          end
          local _v7a1 = _c6()
          local _v7a2 = (_v7a1 and type(_v7a1.status) == 'string' and _v7a1.status ~= '') and _v7a1.status or (_v79a and 'Sẵn sàng' or 'Đang tắt')
          _v76d.text = tostring(_v79c) .. '/11 • ' .. _v7a2
          for _v7a3, _v7a4 in ipairs(_v788) do
            local _v7a5 = _v787[_v7a4.key]
            local _v7a6 = _cu(_v7a4.key)
            local _v7a7 = _cG(_v7a4.key)
            _v7a5.tgBg.color = _v7a6 and _v5bb or _v5c4
            _v7a5.tgTxt.color = _v7a6 and _v5c1 or _v5c2
            _v5f5(_v7a5.tgTick, _v7a6, false)
            _v7a5.pct.text = tostring(_v7a7) .. '%'
          end
        end)
      end
    end) pcall(function ()
      local _v7a8 = _v5c6(_v655, 'CheckToTopBar', 0, 100, 594, 46)
      _v5cf(_v7a8, _v5b9, false, _v5b7.tile)
      local _v7a9 = _v5d5(_v7a8, 'Title', '⚑  CHECK TỐ CÁO TRỰC TIẾP — LWS2K6', -116, 9, 344, 20, 12, _v5c1)
      _v7a9.fontStyle = _b.FontStyle.Bold
      local _v7aa = _v5d5(_v7a8, 'Sub', 'Bấm Làm mới để đọc lịch sử tố cáo ngay trong game (0% FPS)', -116, -10, 344, 16, 10, _v5bc)
      local _v7ab = _v5c6(_v7a8, 'RefreshBtn', 132, 0, 96, 28)
      _v5e1(_v7ab, _v5bc, function ()
        if _as then
          pcall(_as.refresh)
        end
        if _v65c then
          _v65c()
        end
      end, _v5b7.pill)
      local _v7ac = _v5d5(_v7ab, 'Lbl', 'Làm mới', 0, 0, 90, 24, 11, _v5c5, _b.TextAnchor.MiddleCenter)
      _v7ac.fontStyle = _b.FontStyle.Bold
      local _v7ad = _v5c6(_v7a8, 'ClearBtn', 236, 0, 96, 28)
      _v5e1(_v7ad, _v5ae(.82, .20, .24, .92), function ()
        if _as then
          pcall(_as.clearAll)
        end
        if _v65c then
          _v65c()
        end
      end, _v5b7.pill)
      local _v7ae = _v5d5(_v7ad, 'Lbl', 'Xóa vé', 0, 0, 90, 24, 11, _v5c1, _b.TextAnchor.MiddleCenter)
      _v7ae.fontStyle = _b.FontStyle.Bold
      local _v7af = {}
      for _v7b0 = 1, 4 do
        local _v7b1 = 44 - (_v7b0 - 1) * 59
        local _v7b2 = _v5c6(_v655, 'CtRow_' .. _v7b0, 0, _v7b1, 594, 54)
        _v5cf(_v7b2, _v5b9, false, _v5b7.tile)
        local _v7b3 = _v5c6(_v7b2, 'Bar', -288, 0, 5, 36)
        local _v7b4 = _v5cf(_v7b3, _v5ae(.86, .24, .28, 1), false, _v5b7.pill)
        local _v7b5 = _v5d5(_v7b2, 'Reason', '', -64, 11, 424, 20, 11, _v5c1, _b.TextAnchor.MiddleLeft)
        _v7b5.fontStyle = _b.FontStyle.Bold
        local _v7b6 = _v5d5(_v7b2, 'Time', '', 218, 11, 134, 18, 10, _v5bc, _b.TextAnchor.MiddleRight)
        local _v7b7 = _v5d5(_v7b2, 'Meta', '', 4, -11, 560, 18, 10, _v5c2, _b.TextAnchor.MiddleLeft)
        _v7b2:SetActive(false)
        _v7af[_v7b0] = {
          root = _v7b2,
          bar = _v7b4,
          reason = _v7b5,
          time = _v7b6,
          meta = _v7b7
        }
      end
      local _v7b8 = _v5c6(_v655, 'CtEmptyBox', 0, -44, 594, 110)
      _v5cf(_v7b8, _v5b9, false, _v5b7.tile)
      local _v7b9 = _v5d5(_v7b8, 'Txt', '✓  Chưa ghi nhận vé tố cáo nào trong nhật ký tài khoản.\nVào sảnh hoặc mở hòm thư trong game rồi bấm "Làm mới" để đồng bộ — LWS2K6', 0, 0, 550, 74, 11, _v5c2, _b.TextAnchor.MiddleCenter)
      local _v7ba = _v5c6(_v655, 'PrevBtn', -246, -196, 86, 24)
      local _v7bb, _v7bc = _v5e1(_v7ba, _v5ba, function ()
        if _as and _as.page > 1 then
          _as.page = _as.page - 1
          if _v65c then
            _v65c()
          end
        end
      end, _v5b7.pill)
      local _v7bd = _v5d5(_v7ba, 'Lbl', '◀ Trước', 0, 0, 82, 22, 10, _v5c1, _b.TextAnchor.MiddleCenter)
      _v7bd.fontStyle = _b.FontStyle.Bold
      local _v7be = _v5d5(_v655, 'PageLbl', 'Trang 1/1', -152, -196, 92, 24, 10, _v5c2, _b.TextAnchor.MiddleCenter)
      local _v7bf = _v5c6(_v655, 'NextBtn', -58, -196, 86, 24)
      local _v7c1, _v7c2 = _v5e1(_v7bf, _v5ba, function ()
        if _as then
          local _v7c0 = math.max(1, math.ceil(#_as.tickets / _as.pageSize))
          if _as.page < _v7c0 then
            _as.page = _as.page + 1
            if _v65c then
              _v65c()
            end
          end
        end
      end, _v5b7.pill)
      local _v7c3 = _v5d5(_v7bf, 'Lbl', 'Sau ▶', 0, 0, 82, 22, 10, _v5c1, _b.TextAnchor.MiddleCenter)
      _v7c3.fontStyle = _b.FontStyle.Bold
      local _v7c4 = _v5c6(_v655, 'CtHideBtn', 226, -196, 136, 24)
      _v5e1(_v7c4, _v5bd, _v61a, _v5b7.pill)
      local _v7c5 = _v5d5(_v7c4, 'Txt', 'Thu gọn Menu  ▲', 0, 0, 130, 22, 11, _v5bc, _b.TextAnchor.MiddleCenter)
      _v7c5.fontStyle = _b.FontStyle.Bold
      _v65c = function ()
        pcall(function ()
          if not _as then
            return
          end
          _v7aa.text = _as.lastSummary or 'LWS2K6 Check Tố'
          local _v7c6 = _as.tickets or {}
          local _v7c7 = #_v7c6
          local _v7c8 = _as.pageSize or 4
          local _v7c9 = math.max(1, math.ceil(_v7c7 / _v7c8))
          if _as.page > _v7c9 then
            _as.page = _v7c9
          end
          if _as.page < 1 then
            _as.page = 1
          end
          _v7be.text = 'Trang ' .. tostring(_as.page) .. '/' .. tostring(_v7c9)
          _v7bc.color = (_as.page > 1) and _v5bd or _v5ba
          _v7c2.color = (_as.page < _v7c9) and _v5bd or _v5ba
          if _v7c7 == 0 then
            _v7b8:SetActive(true)
            for _v7ca = 1, 4 do
              _v7af[_v7ca].root:SetActive(false)
            end
            return
          end
          _v7b8:SetActive(false)
          local _v7cb = (_as.page - 1) * _v7c8
          for _v7cc = 1, 4 do
            local _v7cd = _v7af[_v7cc]
            local _v7ce = _v7c6[_v7cb + _v7cc]
            if _v7ce then
              _v7cd.root:SetActive(true)
              _v7cd.reason.text = tostring(_v7cb + _v7cc) .. '. ' .. tostring(_v7ce.reason or '')
              _v7cd.time.text = tostring(_v7ce.timeText or '')
              local _v7cf = (_v7ce.account and _v7ce.account ~= '') and (' • TK: ' .. tostring(_v7ce.account)) or ''
              _v7cd.meta.text = tostring(_v7ce.state or '') .. ' • ' .. tostring(_v7ce.subtitle or '') .. _v7cf
              local _v7d0 = (tostring(_v7ce.state or ''):find('Trừ uy tín', 1, true) ~= nil)
              _v7cd.bar.color = _v7d0 and _v5ae(.88, .20, .24, 1) or _v5bc
            else
              _v7cd.root:SetActive(false)
            end
          end
        end)
      end
      if _as then
        _as.onUpdated = _v65c
      end
    end) local _v7d1 = _v5c6(_v5af, 'LWSScoutPanel', 0, 50, 1040, 396) local _v7d2 = _a_(.45) local _v7d3 = _v5ae(.055, .058, .072, .98) local _v7d4 = _v5ae(.985, .988, .995, 1) local _v7d5 = _v5ae(.66, .70, .76, 1) local _v7d6 = _v5ae(.22, .92, .56, 1) local _v7d7 = _v5ae(.08, .24, .16, 1) local _v7d8 = _v5ae(1.0, .42, .46, 1) local _v7d9 = _v5ae(.28, .09, .11, 1) local _v7da = _v5ae(.14, .15, .19, 1) local _v7db, _v7dc = _v5ae(.36, .74, 1.0, 1), _v5ae(1.0, .40, .44, 1) local _v7dd, _v7de = _v5ae(.085, .115, .165, 1), _v5ae(.160, .090, .105, 1) local _v7df, _v7e0 = _v5ae(.115, .185, .285, 1), _v5ae(.250, .115, .135, 1) local function _v7e1(_v7e2)
      if _v614 then
        _v614:SetActive(_v7e2 == true)
      end
    end local _v7e3 = {
      textMuted = _v7d5,
      winGreen = _v7d6,
      winGreenBg = _v7d7,
      loseRed = _v7d8,
      loseRedBg = _v7d9,
      neutralBg = _v7da,
      allyText = _v7db,
      enemyText = _v7dc,
      allyIdle = _v7dd,
      enemyIdle = _v7de,
      allyReady = _v7df,
      enemyReady = _v7e0,
    } _v5cf(_v7d1, _v7d2, true, _v5b7.card) _ia(_v7d1, _v5ae(0, 0, 0, .23), 0, -5) local _v7e4 = _v5c6(_v7d1, 'Card', 0, 0, 1034, 390) _v5cf(_v7e4, _v7d3, true, _v5b7.card) local _v7e5 = _v5c6(_v7e4, 'Header', 0, 160, 1006, 52) _v5cf(_v7e5, _v5b9, false, _v5b7.tile) local _v7e6 = _v5c6(_v7e5, 'Logo', -465, 0, 38, 38) _v5cf(_v7e6, _v5bd, false, _v5b7.circle) local _v7e7 = _v5d5(_v7e6, 'Diamond', '◈', 0, 0, 36, 36, 20, _v5bc, _b.TextAnchor.MiddleCenter) _v7e7.fontStyle = _b.FontStyle.Bold local _v7e8 = _v5d5(_v7e5, 'Title', 'MÈO V8.5 | @lws2k6 x @ThankUYanYan', -260, 0, 356, 34, 16, _v7d4, _b.TextAnchor.MiddleLeft) _v7e8.fontStyle = _b.FontStyle.Bold _v7e8.resizeTextForBestFit = true _v7e8.resizeTextMinSize, _v7e8.resizeTextMaxSize = 12, 16 local _v7e9 = _v5c6(_v7e5, 'StatusPill', 165, 0, 386, 30) local _v7ea = _v5cf(_v7e9, _v5ae(.09, .16, .28, 1), false, _v5b7.pill) local _v7eb = _v5c6(_v7e9, 'StatusDot', -176, 0, 8, 8) local _v7ec = _v5cf(_v7eb, _v5ae(.36, .76, 1.0, 1), false, _v5b7.circle) local _v7ed = _v5d5(_v7e9, 'Status', 'Đang chờ xác nhận trận', 8, 0, 352, 28, 12, _v5ae(.78, .92, 1.0, 1), _b.TextAnchor.MiddleCenter) _v7ed.fontStyle = _b.FontStyle.Bold local _v7ee = 0 local function _v7ef(_v7f0, _v7f1, _v7f2)
      local _v7f3 = tonumber(_b.Time.realtimeSinceStartup) or 0
      if (_v7f1 == 'confirm' or _v7f1 == 'idle') and _v7f3 < _v7ee then
        return
      end
      if _v7f2 and _v7f2 > 0 then
        _v7ee = _v7f3 + _v7f2
      elseif _v7f1 == 'disconnect' or _v7f1 == 'error' then
        _v7ee = _v7f3 + 3.0
      else
        _v7ee = 0
      end
      _v7ed.text = _v7f0
      if _v7f1 == 'disconnect' then
        _v7ea.color = _v5ae(.08, .24, .16, 1)
        _v7ec.color = _v5ae(.22, .92, .56, 1)
        _v7ed.color = _v5ae(.74, 1.0, .86, 1)
      elseif _v7f1 == 'confirm' then
        _v7ea.color = _v5ae(.09, .16, .28, 1)
        _v7ec.color = _v5ae(.36, .76, 1.0, 1)
        _v7ed.color = _v5ae(.78, .92, 1.0, 1)
      elseif _v7f1 == 'error' then
        _v7ea.color = _v5ae(.28, .09, .11, 1)
        _v7ec.color = _v5ae(1.0, .42, .46, 1)
        _v7ed.color = _v5ae(1.0, .82, .84, 1)
      else
        _v7ea.color = _v5ae(.14, .15, .19, 1)
        _v7ec.color = _v7d5
        _v7ed.color = _v7d5
      end
    end
    local _v7f4 = { [1] = 257, [2] = -257 }
    local _v7f5 = {}
    local _v7f6 = {
      {},
      {}
    }
    for _v7f7 = 1, 2 do
      local _v7f8 = _v7f4[_v7f7]
      local _v7f9 = _v7f7 == 1 and _v7dc or _v7db
      local _v7fa = _v5c6(_v7e4, 'TeamHeader_' .. _v7f7, _v7f8, 108, 494, 42)
      _v5cf(_v7fa, _v7f7 == 1 and _v7de or _v7dd, false, _v5b7.tile)
      local _v7fb = _v5c6(_v7fa, 'Accent', -239, 0, 5, 30)
      _v5cf(_v7fb, _v7f9, false, _v5b7.pill)
      local _v7fc = _v5d5(_v7fa, 'TeamName', _v7f7 == 1 and 'ĐỊCH' or 'ĐỒNG ĐỘI', -168, 0, 128, 34, 15, _v7f9)
      _v7fc.fontStyle = _b.FontStyle.Bold
      local _v7fd = _v5d5(_v7fa, 'ReadyCount', '0/5', -54, 7, 70, 21, 15, _v7f9, _b.TextAnchor.MiddleCenter)
      _v7fd.fontStyle = _b.FontStyle.Bold
      _v5d5(_v7fa, 'ReadyCaption', 'SẴN SÀNG', -54, -10, 70, 13, 9, _v7d5, _b.TextAnchor.MiddleCenter)
      local _v7fe = _v5d5(_v7fa, 'EloAvg', '—', 48, 7, 112, 21, 15, _v7d4, _b.TextAnchor.MiddleCenter)
      _v7fe.fontStyle = _b.FontStyle.Bold
      _v5d5(_v7fa, 'EloCaption', 'ELO TB', 48, -10, 112, 13, 9, _v7d5, _b.TextAnchor.MiddleCenter)
      local _v7ff = _v5d5(_v7fa, 'Average', '—', 176, 7, 128, 21, 15, _v7f9, _b.TextAnchor.MiddleCenter)
      _v7ff.fontStyle = _b.FontStyle.Bold
      _v5d5(_v7fa, 'AverageCaption', 'TB THẮNG', 176, -10, 128, 13, 9, _v7d5, _b.TextAnchor.MiddleCenter)
      local _v800 = _v5c6(_v7e4, 'ProgressTrack_' .. _v7f7, _v7f8, 84, 490, 4)
      _v5cf(_v800, _v5ae(.16, .17, .22, 1), false, _v5b7.pill)
      local _v801 = _v5c6(_v800, 'ProgressFill', -243, 0, 0, 4)
      _v801.transform.pivot = _v5ad(0, .5)
      _v801.transform.anchoredPosition = _v5ad(-243, 0)
      _v5cf(_v801, _v7f9, false, _v5b7.pill)
      _v7f5[_v7f7] = {
        ready = _v7fd,
        elo = _v7fe,
        average = _v7ff,
        progress = _v801.transform
      }
      local _v802 = {
        { '✓', -231, 22 },
        { 'NGƯỜI CHƠI', -156, 118 },
        { 'HẠNG', -47, 88 },
        { 'ELO', 27, 52 },
        { '% THẮNG', 92, 68 },
        { 'GẦN ĐÂY', 186, 112 }
      }
      for _v803, _v804 in ipairs(_v802) do
        local _v805 = _v5d5(_v7e4, 'Column_' .. _v7f7 .. '_' .. _v804[1], _v804[1], _v7f8 + _v804[2], 72, _v804[3], 18, 10, _v7d5, (_v804[1] == 'NGƯỜI CHƠI') and _b.TextAnchor.MiddleLeft or _b.TextAnchor.MiddleCenter)
        _v805.fontStyle = _b.FontStyle.Bold
      end
      for _v806 = 1, 5 do
        local _v807 = 46 - (_v806 - 1) * 33
        local _v808 = _v5c6(_v7e4, 'Row_' .. _v7f7 .. '_' .. _v806, _v7f8, _v807, 494, 29)
        local _v809 = _v5cf(_v808, _v7f7 == 1 and _v7de or _v7dd, false, _v5b7.tile)
        local _v80a = _v5c6(_v808, 'ReadyBadge', -231, 0, 22, 22)
        local _v80b = _v5cf(_v80a, _v5ae(.16, .17, .22, 1), false, _v5b7.circle)
        local _v80c = _v5d5(_v80a, 'Ready', '○', 0, 0, 20, 20, 15, _v7d5, _b.TextAnchor.MiddleCenter)
        local _v80d = _v5d5(_v808, 'Name', 'Đang tải...', -156, 0, 118, 27, 11, _v7f9)
        _v80d.fontStyle = _b.FontStyle.Bold
        _v80d.resizeTextForBestFit = true
        _v80d.resizeTextMinSize, _v80d.resizeTextMaxSize = 9, 11
        local _v80e = _v5c6(_v808, 'RankPill', -47, 0, 88, 22)
        _v5cf(_v80e, _v5ae(.14, .15, .19, 1), false, _v5b7.pill)
        local _v80f = _v5d5(_v80e, 'Rank', '—', 0, 0, 84, 20, 10, _v7d4, _b.TextAnchor.MiddleCenter)
        _v80f.resizeTextForBestFit = true
        _v80f.resizeTextMinSize, _v80f.resizeTextMaxSize = 8, 10
        local _v810 = _v5d5(_v808, 'Elo', '—', 27, 0, 52, 27, 11, _v7d4, _b.TextAnchor.MiddleCenter)
        _v810.fontStyle = _b.FontStyle.Bold
        local _v811 = _v5c6(_v808, 'WinPill', 92, 0, 68, 22)
        local _v812 = _v5cf(_v811, _v5ae(.11, .12, .16, 1), false, _v5b7.pill)
        local _v813 = _v5d5(_v811, 'Win', '—', 0, 0, 64, 21, 11, _v7f9, _b.TextAnchor.MiddleCenter)
        _v813.fontStyle = _b.FontStyle.Bold
        local _v814 = _v5c6(_v808, 'RecentPill', 186, 0, 112, 22)
        local _v815 = _v5cf(_v814, _v7da, false, _v5b7.pill)
        local _v816 = _v5d5(_v814, 'Recent', '—', 0, 0, 108, 20, 10, _v7d5, _b.TextAnchor.MiddleCenter)
        _v816.fontStyle = _b.FontStyle.Bold
        _v816.resizeTextForBestFit = true
        _v816.resizeTextMinSize, _v816.resizeTextMaxSize = 8, 10
        _v7f6[_v7f7][_v806] = {
          bg = _v809,
          markBg = _v80b,
          mark = _v80c,
          name = _v80d,
          rank = _v80f,
          elo = _v810,
          win = _v813,
          winBg = _v812,
          recent = _v816,
          recentBg = _v815
        }
      end
    end
    local _v817, _v818, _v819 = '', nil, nil
    local _v81a, _v81b, _v81c, _v81d = 0, nil, nil, nil
    local _v81e = false
    local _v81f = _v5c6(_v7e4, 'FooterLine', 0, -114, 990, 1)
    _v5cf(_v81f, _v5ae(.20, .22, .27, 1), false)
    _v5d5(_v7e4, 'Legend', '✓ Đã sẵn sàng  •  ELO từ xếp hạng  •  % Thắng ưu tiên 20 trận gần đây (T=Thắng, B=Bại)', 0, -126, 990, 18, 10, _v7d5, _b.TextAnchor.MiddleCenter)
    local _v820 = _v5c6(_v7e4, 'CancelButton', 0, -160, 260, 38)
    _v5e1(_v820, _v5ae(.80, .18, .22, 1), function ()
      if _v81b then
        _v7ef('Đang chờ kết nối lại', 'disconnect')
        return
      end
      if not _v819 then
        _v7ef('Màn xác nhận đã kết thúc', 'idle')
        return
      end
      local _v821, _v822 = _v1a7()
      if not _v821 then
        _v7ef('Không đọc được trận: ' .. tostring(_v822), 'error')
        return
      end
      local _v826, _v827, _v828, _v829 = pcall(function ()
        local _v823 = N.NetworkModule.instance
        local _v824 = _v823 and _v823.lobbySvr
        if not _v824 or _v824.isLogined ~= true then
          return nil
        end
        local _v825 = _v3f2(_v824)
        if not _v825 or not _v823.CloseLobbyServerConnect then
          return nil
        end
        return _v823, _v824, _v825
      end)
      if not _v826 or not _v827 or not _v828 or not _v829 then
        _v7ef('Không tìm được hàm kết nối lại; chưa huỷ trận', 'error')
        return
      end
      local _v82a, _v82b = pcall(_v821.act, 'cancel', _v819)
      if not _v82a or _v82b ~= 'cancel_requested' then
        _v7ef('Màn xác nhận đã đổi; chưa huỷ trận', 'error')
        return
      end
      local _v82c, _v82d = pcall(function ()
        _v828.isEverLogined = false
        _v827:CloseLobbyServerConnect()
      end)
      if not _v82c then
        pcall(function ()
          _v828.isEverLogined = true
        end)
        _v7ef('Không ngắt được kết nối: ' .. tostring(_v82d), 'error')
        return
      end
      _v81c, _v81d = _v829, _v828
      _v81b = _b.Time.realtimeSinceStartup + 10
      _v819 = nil
      _v7ef('Đã ngắt lobby; chờ kết nối lại sau 10 giây', 'disconnect')
    end, _v5b7.pill)
    local _v82e = _v5d5(_v820, 'Text', 'HUỶ / THOÁT TRẬN', 0, 0, 250, 36, 14, _v5ae(1, 1, 1, 1), _b.TextAnchor.MiddleCenter)
    _v82e.fontStyle = _b.FontStyle.Bold
    local _v82f = _v5c6(_v7e5, 'Close', 465, 0, 34, 34)
    _v5e1(_v82f, _v5ae(.16, .17, .22, 1), function ()
      _v818 = _v817
      _v7d1:SetActive(false)
      _v614:SetActive(_v81e)
    end, _v5b7.circle)
    _v5d5(_v82f, 'X', '×', 0, 0, 32, 32, 21, _v5bc, _b.TextAnchor.MiddleCenter)
    _v7d1:SetActive(false)
    _ap = _ij(function ()
      return _c.session ~= nil and _C.hackMap ~= 0
    end, _at.getAimLineCfg)
    _at.syncEsp()
    _aq = _Ux(function ()
      return _c.session ~= nil and _C.bdTurbo ~= 0
    end)
    _ar = _UJ(function ()
      return _c.session ~= nil and _C.edras ~= 0 and _C.edrasLive ~= 0
    end)
    _at.meoFlo = nil
    _at.syncBeeFloPrefs()
    _at.meoBugSkill = _v507(function ()
      return _c.session ~= nil and _at.bugSkill ~= 0
    end, function ()
      return _y and _y.root, _y and _y.canvas
    end)
    rawset(_G, '__LWS_BUGSKILL', _at.meoBugSkill)
    rawset(_G, '__LWS_AIM_V532', {
      presets = _cY,
      getCfg = _at.getAimLineCfg,
      syncSlot = _at.syncAimSlot,
      setHero = function (_v830, _v831)
        _c_ = _v830 or 0
        _at.aimActiveSlot = _v831 or 0
        _dl(_c_, _at.aimActiveSlot)
      end,
    })
    _as = _v11a()
    local function _v832(_v833)
      _eX(_v833)
      if _v81b and _v833 >= _v81b then
        local _v834, _v835 = _v81c, _v81d
        _v81b, _v81c, _v81d = nil, nil, nil
        local _v836, _v837 = pcall(function ()
          _v835.isEverLogined = true
          _v3fb(_v834, _v835)
        end)
        if not _v836 then
          _v7ef('Kết nối lại lỗi: ' .. tostring(_v837), 'error', 4.0)
        else
          _v7ef('Đã gọi kết nối lại; kiểm tra trạng thái trong game', 'disconnect', 4.0)
        end
      end
      if _C.ttsScout == 0 then
        _v819 = nil
        if _v7d1.activeSelf and not _v81b then
          _v7d1:SetActive(false)
          _v7e1(_v81e)
        end
        return
      end
      if _v833 < _v81a then
        return
      end
      local _v838 = CS and CS.Kyrios
      local _v839 = _v838 and _v838.KyriosFramework
      if _v839 and _v839.IsRunning == true then
        if _v7d1.activeSelf and not _v81b then
          _v7d1:SetActive(false)
          _v7e1(_v81e)
        end
        _v81a = _v833 + 1.20
        return
      end
      _v81a = _v833 + 0.06
      local _v83a, _v83b = _v1a7()
      if not _v83a then
        _v7ef('Soi trận lỗi: ' .. tostring(_v83b), 'error')
        return
      end
      local _v83c, _v83d = pcall(_v83a.poll)
      if not _v83c then
        _v7ef('Đọc trận lỗi: ' .. tostring(_v83d), 'error')
        return
      end
      _v83d = tostring(_v83d or '')
      if _v83d:sub(1, 5) ~= 'room\t' then
        _v819 = nil
        if _v7d1.activeSelf and not _v81b then
          _v7d1:SetActive(false)
          _v7e1(_v81e)
        end
        if _v83d == 'idle' then
          _v817, _v818 = '', nil
        end
        return
      end
      local _v83e = _v83d:match('^[^\n]+') or ''
      local _v83f = {}
      for _v840 in (_v83e .. '\t'):gmatch('(.-)\t') do
        _v83f[#_v83f + 1] = _v840
      end
      local _v841 = _v83f[2] or ''
      if _v841 == '' then
        return
      end
      if _v841 ~= _v817 then
        _v818 = nil
      end
      _v817 = _v841
      _v819 = _v83f[5] == '1' and _v841 or nil
      if not _v7d1.activeSelf and _v818 ~= _v841 and not _v81b then
        _v81e = _v614.activeSelf
        _v7e1(false)
        _v7d1:SetActive(true)
      end
      if not _v7d1.activeSelf then
        return
      end
      local _v842 = {
        {},
        {}
      }
      local _v843, _v844, _v845 = { 0, 0 }, { 0, 0 }, { 0, 0 }
      local _v846, _v847 = { 0, 0 }, { 0, 0 }
      for _v848 in _v83d:gmatch('[^\n]+') do
        if _v848:sub(1, 2) == '0\t' or _v848:sub(1, 2) == '1\t' then
          local _v849 = {}
          for _v84a in (_v848 .. '\t'):gmatch('(.-)\t') do
            _v849[#_v849 + 1] = _v84a
          end
          local _v84b = _v849[1] == '0' and 1 or 2
          if #_v842[_v84b] < 5 then
            local _v84c = _v849[2] ~= '' and _v849[2] or 'Đang tải tên'
            local _v84d = _v849[5] ~= '' and _v849[5] or '?'
            local _v84e = tonumber((_v849[7] or ''):match('^%s*(%d+%.?%d*)%s*%%?%s*$'))
            if not _v84e or _v84e < 0 or _v84e > 100 then
              _v84e = nil
            end
            local _v84f = _v849[8] == '1'
            if _v84f then
              _v845[_v84b] = _v845[_v84b] + 1
            end
            local _v850 = tonumber(_v849[9] or '')
            if _v850 and _v850 > 0 then
              _v846[_v84b] = _v846[_v84b] + _v850
              _v847[_v84b] = _v847[_v84b] + 1
            else
              _v850 = nil
            end
            local _v851 = _v850 and string.format('%.0f', _v850) or '—'
            local _v852 = tonumber((_v849[10] or ''):match('^%s*(%d+%.?%d*)%s*%%?%s*$'))
            if not _v852 or _v852 < 0 or _v852 > 100 then
              _v852 = nil
            end
            local _v853 = _v852 or _v84e
            local _v854 = _v852 and string.format('%.0f%%', _v852) or (_v84e and string.format('%.1f%%', _v84e) or (_v849[7] == '—' and '—' or '?'))
            if _v853 then
              _v843[_v84b] = _v843[_v84b] + _v853
              _v844[_v84b] = _v844[_v84b] + 1
            end
            local _v855 = _v849[11] or ''
            local _v856 = _v849[12] or ''
            local _v857 = '—'
            local _v858 = 0
            if _v855 == 'Ẩn' then
              _v857 = 'Ẩn'
            elseif _v855 ~= '' and _v855 ~= '—' then
              _v857 = (_v856 ~= '' and _v856 ~= '—') and (_v855 .. ' • ' .. _v856) or _v855
              local _v859 = _v855:sub(-1)
              local _v85a = _v855:sub(1, 1)
              if _v859 == 'W' or _v85a == 'T' then
                _v858 = 1
              elseif _v859 == 'L' or _v85a == 'B' then
                _v858 = -1
              end
            elseif _v856 ~= '' and _v856 ~= '—' then
              _v857 = _v856
              local _v85b = _v856:sub(1, 1)
              if _v85b == 'T' or _v85b == 'W' then
                _v858 = 1
              elseif _v85b == 'B' or _v85b == 'L' then
                _v858 = -1
              end
            end
            _v842[_v84b][#_v842[_v84b] + 1] = {
              name = _v84c,
              rank = _v84d,
              elo = _v851,
              win = _v854,
              rate = _v853,
              ready = _v84f,
              recent = _v857,
              recentKind = _v858
            }
          end
        end
      end
      for _v85c = 1, 2 do
        _v7f5[_v85c].ready.text = _v845[_v85c] .. '/5'
        _v7f5[_v85c].elo.text = _v847[_v85c] > 0 and string.format('%.0f', _v846[_v85c] / _v847[_v85c]) or '—'
        local _v85d = _v844[_v85c]
        _v7f5[_v85c].average.text = (_v85d > 0 and string.format('%.1f%%', _v843[_v85c] / _v85d) or '—') .. ' (' .. _v85d .. '/5)'
        _v7f5[_v85c].progress.sizeDelta = _v5ad(486 * _v845[_v85c] / 5, 4)
      end
      for _v85e = 1, 2 do
        for _v85f = 1, 5 do
          local _v860 = _v7f6[_v85e][_v85f]
          local _v861 = _v842[_v85e][_v85f]
          local _v862 = _v861 and _v861.ready
          _v860.name.text = _v861 and _v861.name or 'Đang tải...'
          _v860.rank.text = _v861 and _v861.rank or '—'
          _v860.elo.text = _v861 and _v861.elo or '—'
          _v860.win.text = _v861 and _v861.win or '—'
          if _v861 and _v861.rate then
            if _v861.rate >= 55 then
              _v860.win.color = _v7e3.winGreen
            elseif _v861.rate < 45 then
              _v860.win.color = _v7e3.loseRed
            else
              _v860.win.color = _v85e == 1 and _v7e3.enemyText or _v7e3.allyText
            end
          else
            _v860.win.color = _v7e3.textMuted
          end
          _v860.recent.text = _v861 and _v861.recent or '—'
          if _v861 and _v861.recentKind == 1 then
            _v860.recent.color = _v7e3.winGreen
            _v860.recentBg.color = _v7e3.winGreenBg
          elseif _v861 and _v861.recentKind == -1 then
            _v860.recent.color = _v7e3.loseRed
            _v860.recentBg.color = _v7e3.loseRedBg
          else
            _v860.recent.color = _v7e3.textMuted
            _v860.recentBg.color = _v7e3.neutralBg
          end
          _v860.mark.text = _v862 and '✓' or '○'
          _v860.mark.color = _v862 and _v5c5 or _v7e3.textMuted
          _v860.markBg.color = _v862 and (_v85e == 1 and _v7e3.enemyText or _v7e3.allyText) or _v5ae(.16, .17, .22, 1)
          _v860.bg.color = _v862 and (_v85e == 1 and _v7e3.enemyReady or _v7e3.allyReady) or (_v85e == 1 and _v7e3.enemyIdle or _v7e3.allyIdle)
        end
      end
      if not _v81b then
        _v7ef('Xác nhận trận • ' .. tostring(_v83f[4] or '?') .. '/' .. tostring(_v83f[6] or '?') .. ' sẵn sàng', 'confirm')
      end
    end
    local _v863, _v864, _v865, _v866 = 0, 0, 0, -1
    local function _v867()
      local _v868 = _at.perf
      if _v868 and _v868.getTimestamp and _v868.swFreq > 0 then
        local _v869, _v86a = pcall(_v868.getTimestamp)
        if _v869 and _v86a then
          return (tonumber(_v86a) / _v868.swFreq) * 1000.0
        end
      end
      return (tonumber(_b.Time.realtimeSinceStartup) or 0) * 1000.0
    end
    local _v8e9 = function ()
      local _v86b = _b.Time.frameCount
      if _v86b == _v866 then
        return
      end
      _v866 = _v86b
      local _v86c = _b.Time.realtimeSinceStartup
      local _v86d = _at.perf
      local _v86e = (_v86d ~= nil and _v86d.on == true)
      local _v86f = _v86e and _v86d.frames % 5 == 0
      local _v870 = _v86e and _v867() or 0
      if _at._zCommitAt and _v86c >= _at._zCommitAt then
        _at._zCommitAt = nil
        pcall(_gw)
      end
      if _v86c >= _v863 or _v86c < _v863 - 5.0 then
        _v863 = _v86c + 0.40
        if not _fy(_v86c, false) then
          if _c.session ~= nil then
            _c.session = nil
            _fj()
          end
        end
        local _v871 = (_at._vOk ~= false and _c.session ~= nil)
        local _v872 = _v871 and (_C.zoomVal or 1.0) or 1.0
        local _v873 = (_v871 and _v872 > 1.01) and (_v86c + 0.75) or 0
        local _v874 = (_v871 and _C.autoSkill ~= 0) and (_v86c + 0.75) or 0
        local _v875 = (_v871 and _C.quickEquip ~= 0 and _C.bdLive ~= 0) and (_v86c + 0.75) or 0
        pcall(_b.PlayerPrefs.SetFloat, _r, _v86c + 1.8)
        if _v873 > 0 or _at._lCamL ~= 0 then
          _at._lCamL = _v873
          pcall(_b.PlayerPrefs.SetFloat, 'vitvang.CameraR6C1.Lease', _v873)
        end
        if _v874 > 0 or _at._lAutoL ~= 0 then
          _at._lAutoL = _v874
          pcall(_b.PlayerPrefs.SetFloat, 'vitvang.AutoR6A2.Lease', _v874)
        end
        if _v875 > 0 or _at._lQeL ~= 0 then
          _at._lQeL = _v875
          pcall(_b.PlayerPrefs.SetFloat, 'vitvang.FullR6F1.NativeLease', _v875)
        end
        if _ap and _ap.suppressLegacy then
          pcall(_ap.suppressLegacy, _v86c)
        end
        if _v871 then
          pcall(_at.syncSmitePref)
        end
        if _v86c >= (_at._tPrefWatch or 0) or _v86c < (_at._tPrefWatch or 0) - 20.0 then
          _at._tPrefWatch = _v86c + 2.5
          pcall(_at.clearDisabledHeroPrefs, false)
          if _v871 then
            pcall(_at.syncAimPref)
          end
        end
        if _v86c >= (_at._tAllow or 0) or _v86c < (_at._tAllow or 0) - 20.0 then
          _at._tAllow = _v86c + 4.0
          if not _at._mAutoKey then
            local _v876 = ('vitvang.MemoryR6M1.ExtrasAllowed'):sub(1, 19)
            _at._mAutoKey = _v876 .. 'AutoAllowed'
            _at._mEspKey = _v876 .. 'ESPAllowed'
          end
          if _b.PlayerPrefs.GetInt(_at._mAutoKey, 1) ~= 1 then
            pcall(_b.PlayerPrefs.SetInt, _at._mAutoKey, 1)
          end
          if _b.PlayerPrefs.GetInt(_at._mEspKey, 1) ~= 1 then
            pcall(_b.PlayerPrefs.SetInt, _at._mEspKey, 1)
          end
        end
        if rawget(_G, '__LWS_NATIVE_V534') == true then
          pcall(_b.PlayerPrefs.SetFloat, 'LWS2K6.Cam.Lease', _v872 > 1.01 and (_v86c + 0.90) or 0)
          pcall(_b.PlayerPrefs.SetFloat, 'LWS2K6.Auto.NLease', _v874)
          pcall(_b.PlayerPrefs.SetFloat, 'LWS2K6.Full.NLease', _v875)
        elseif _C.unlockSkin ~= 0 and (_v86c >= _v865 or _v86c < _v865 - 5.0) then
          _v865 = _v86c + 1.50
          local _v877 = CS and CS.Kyrios and CS.Kyrios.KyriosFramework
          if not (_v877 and _v877.IsRunning == true) then
            local _v878 = rawget(_G, 'VitduckCheckToR15')
            if type(_v878) == 'table' and type(_v878.skinEffects) == 'table' and type(_v878.skinEffects.pulse) == 'function' then
              pcall(_v878.skinEffects.pulse)
            end
          end
        end
      end
      if _as and _as.syncBg and (_v86c >= (_as.nextBatChk or 0) or _v86c < (_as.nextBatChk or 0) - 30.0) then
        _as.nextBatChk = _v86c + ((CS and CS.Kyrios and CS.Kyrios.KyriosFramework and CS.Kyrios.KyriosFramework.IsRunning == true) and 25.0 or 0.35)
        pcall(_as.syncBg, _v86c, false)
      end
      if _v86c >= _v864 or _v86c < _v864 - 5.0 then
        _v864 = _v86c + 0.25
        if _y and _y.fitScreen then
          local _v879, _v87a = tonumber(_b.Screen.width) or 0, tonumber(_b.Screen.height) or 0
          if _v879 > 0 and _v87a > 0 and (_v879 ~= _at._lastSw or _v87a ~= _at._lastSh) then
            _at._lastSw, _at._lastSh = _v879, _v87a
            pcall(_y.fitScreen)
          end
        end
        local _v87b = tonumber(collectgarbage('count')) or 0
        local _v87c = (_v87b > 48000 and 12) or 4
        collectgarbage('step', _v87c)
        local _v87d = _at.mem
        if not _v87d then
          _v87d = {
            nextChk = 0,
            nextFull = 0,
            nextNat = 0,
            gcTry = 0,
            gcOk = 0,
            lastFp = 0,
            lastCc = 0,
            lastMode = -1,
            via = '-',
            wasBattle = false,
            reflInit = false
          }
          _v87d.initRefl = function (self)
            if self.reflInit then
              return
            end
            self.reflInit = true
            pcall(function ()
              local _v87e = CS.System
              local _v87f = CS.UnityEngine and CS.UnityEngine.Scripting and CS.UnityEngine.Scripting.GarbageCollector
              self.gcCls = _v87f
              local _v880 = nil
              pcall(function ()
                _v880 = _v87e.Type.GetType('UnityEngine.Scripting.GarbageCollector, UnityEngine.CoreModule')
              end)
              if not _v880 and _v87f then
                pcall(function ()
                  _v880 = typeof(_v87f)
                end)
              end
              if _v880 then
                local _v881 = nil
                pcall(function ()
                  _v881 = typeof(_v87e.Reflection.BindingFlags)
                end)
                local _v882 = _v881 and pcall(function ()
                  return _v87e.Enum.ToObject(_v881, 56)
                end) and _v87e.Enum.ToObject(_v881, 56) or nil
                local _v883 = nil
                if _v882 then
                  pcall(function ()
                    _v883 = _v880:GetProperty('GCMode', _v882)
                  end)
                end
                if not _v883 then
                  pcall(function ()
                    _v883 = _v880:GetProperty('GCMode')
                  end)
                end
                self.prop = _v883
                if _v883 then
                  pcall(function ()
                    self.getM = _v883:GetGetMethod(true)
                  end)
                  pcall(function ()
                    self.setM = _v883:GetSetMethod(true)
                  end)
                  local _v884 = nil
                  pcall(function ()
                    _v884 = _v883.PropertyType
                  end)
                  self.modeT = _v884
                  if _v884 then
                    self.eVals = {}
                    pcall(function ()
                      self.eVals[0] = _v87e.Enum.ToObject(_v884, 0)
                    end)
                    pcall(function ()
                      self.eVals[1] = _v87e.Enum.ToObject(_v884, 1)
                    end)
                    pcall(function ()
                      self.eVals[2] = _v87e.Enum.ToObject(_v884, 2)
                    end)
                  end
                end
                if not self.setM then
                  pcall(function ()
                    self.setM = _v882 and _v880:GetMethod('set_GCMode', _v882) or _v880:GetMethod('set_GCMode')
                  end)
                end
                if not self.getM then
                  pcall(function ()
                    self.getM = _v882 and _v880:GetMethod('get_GCMode', _v882) or _v880:GetMethod('get_GCMode')
                  end)
                end
                pcall(function ()
                  self.df = _v881 and _v87e.Enum.Parse(_v881, 'Default') or nil
                end)
                pcall(function ()
                  self.a0 = _v87e.Array.CreateInstance(typeof(_v87e.Object), 0)
                end)
                pcall(function ()
                  self.a1 = _v87e.Array.CreateInstance(typeof(_v87e.Object), 1)
                end)
              end
              pcall(function ()
                local _v885 = typeof(_v87e.GC)
                self.gcColM = _v885 and _v885:GetMethod('Collect', _v87e.Array.CreateInstance(typeof(_v87e.Type), 0)) or nil
              end)
            end)
          end
          _v87d.parseMode = function (_v886)
            if _v886 == nil then
              return -1
            end
            local _v887 = tonumber(_v886)
            if _v887 == 0 or _v887 == 1 or _v887 == 2 then
              return _v887
            end
            local _v888, _v889 = pcall(CS.System.Convert.ToInt32, _v886)
            if _v888 then
              _v889 = tonumber(_v889)
              if _v889 == 0 or _v889 == 1 or _v889 == 2 then
                return _v889
              end
            end
            local _v88a = tostring(_v886)
            if _v88a == '0' or _v88a:find('Disabled', 1, true) then
              return 0
            end
            if _v88a == '2' or _v88a:find('Manual', 1, true) then
              return 2
            end
            if _v88a == '1' or _v88a:find('Enabled', 1, true) then
              return 1
            end
            return -1
          end
          _v87d.readMode = function (self)
            local _v88b = self.gcCls or (CS.UnityEngine and CS.UnityEngine.Scripting and CS.UnityEngine.Scripting.GarbageCollector)
            if _v88b then
              local _v88c, _v88d = pcall(function ()
                return _v88b.GCMode
              end)
              if _v88c and _v88d ~= nil then
                local _v88e = self.parseMode(_v88d)
                if _v88e >= 0 then
                  return _v88e
                end
              end
            end
            if self.getM then
              local _v88f, _v890 = pcall(function ()
                if self.df ~= nil and self.a0 ~= nil then
                  return self.getM:Invoke(nil, self.df, nil, self.a0, nil)
                end
                return self.getM:Invoke(nil, nil)
              end)
              if _v88f and _v890 ~= nil then
                local _v891 = self.parseMode(_v890)
                if _v891 >= 0 then
                  return _v891
                end
              end
            end
            return -1
          end
          _v87d.setModeVia = function (self, _v892, _v893)
            local _v894 = self.gcCls or (CS.UnityEngine and CS.UnityEngine.Scripting and CS.UnityEngine.Scripting.GarbageCollector)
            local _v895 = self.eVals and self.eVals[_v893]
            if _v892 == 'I5' and self.setM and _v895 ~= nil and self.a1 ~= nil and self.df ~= nil then
              return pcall(function ()
                self.a1:SetValue(_v895, 0)
                self.setM:Invoke(nil, self.df, nil, self.a1, nil)
              end)
            elseif _v892 == 'I2' and self.setM and _v895 ~= nil and self.a1 ~= nil then
              return pcall(function ()
                self.a1:SetValue(_v895, 0)
                self.setM:Invoke(nil, self.a1)
              end)
            elseif _v892 == 'P' and self.prop and _v895 ~= nil then
              return pcall(function ()
                self.prop:SetValue(nil, _v895, nil)
              end)
            elseif _v892 == 'D' and _v894 then
              return pcall(function ()
                local _v896 = _v894.Mode
                if not _v896 then
                  error('no Mode')
                end
                _v894.GCMode = (_v893 == 2 and _v896.Manual) or (_v893 == 1 and _v896.Enabled) or _v896.Disabled
              end)
            elseif _v892 == 'C' and _v894 then
              return pcall(function ()
                local _v897 = _v894.Mode
                if not (_v897 and _v897.__CastFrom) then
                  error('no CastFrom')
                end
                _v894.GCMode = _v897.__CastFrom(_v893)
              end)
            end
            return false
          end
          _v87d.setMode = function (self, _v898)
            self:initRefl()
            if self.via and self.via ~= '-' then
              self:setModeVia(self.via, _v898)
              if self:readMode() == _v898 then
                return true
              end
            end
            local _v899 = { 'I5', 'I2', 'P', 'D', 'C' }
            for _v89a = 1, 5 do
              local _v89b = _v899[_v89a]
              if self:setModeVia(_v89b, _v898) and self:readMode() == _v898 then
                self.via = _v89b
                return true
              end
            end
            return false
          end
          _v87d.readFp = function ()
            local _v89c, _v89d = pcall(function ()
              return CS.Utility and CS.Utility.GetFootPrintMemory and tonumber(CS.Utility.GetFootPrintMemory()) or 0
            end)
            local _v89e = (_v89c and tonumber(_v89d)) or 0
            if _v89e <= 0 then
              local _v89f = (rawget(_G, '__LWS_NATIVE_V534') == true)
              local _v8a0, _v8a1 = pcall(_b.PlayerPrefs.GetInt, _v89f and 'LWS2K6.Mem.M11.MB' or 'vitvang.ProcessBudget.M11.MB', 0)
              if _v8a0 and tonumber(_v8a1) and tonumber(_v8a1) > 0 then
                _v89e = tonumber(_v8a1)
              end
            end
            return _v89e
          end
          _v87d.isHostDead = function ()
            local _v8a2 = CS.Kyrios and CS.Kyrios.KyriosFramework and CS.Kyrios.KyriosFramework.hostLogic
            local _v8a3 = _v8a2 and _v8a2.hostPlayer and _v8a2.hostPlayer.CaptainLinker
            local _v8a4 = _v8a3 and _v8a3.HasValue and _v8a3.handle
            local _v8a5 = _v8a4 and _v8a4.ActorControl
            return _v8a5 ~= nil and _v8a5.IsDeadState == true
          end
          _v87d.isSafeMoment = function ()
            local _v8a6, _v8a7 = pcall(_v87d.isHostDead)
            if _v8a6 and _v8a7 == true then
              return true
            end
            local _v8a8 = (_ap and tonumber(_ap.shown)) or 0
            return _v8a8 == 0
          end
          _v87d.runFull = function (self, _v8a9)
            self:initRefl()
            self.gcTry = self.gcTry + 1
            collectgarbage('step', 32)
            local _v8aa, _v8ab = pcall(CS.System.GC.CollectionCount, 0)
            _v8ab = (_v8aa and tonumber(_v8ab)) or -1
            local _v8ac = self:readMode()
            local _v8ad = false
            if _v8ac == 0 then
              if self:setMode(2) then
                _v8ad = true
              elseif self:setMode(1) then
                _v8ad = true
              end
            end
            pcall(CS.System.GC.Collect)
            local _v8ae, _v8af = pcall(CS.System.GC.CollectionCount, 0)
            _v8af = (_v8ae and tonumber(_v8af)) or -1
            if _v8ab >= 0 and _v8af <= _v8ab and self.gcColM then
              pcall(function ()
                if self.df ~= nil and self.a0 ~= nil then
                  self.gcColM:Invoke(nil, self.df, nil, self.a0, nil)
                else
                  self.gcColM:Invoke(nil, nil)
                end
              end)
              local _v8b0, _v8b1 = pcall(CS.System.GC.CollectionCount, 0)
              if _v8b0 and tonumber(_v8b1) then
                _v8af = tonumber(_v8b1)
              end
            end
            if _v8ad then
              self:setMode(_v8ac)
            end
            local _v8b2, _v8b3 = pcall(CS.System.GC.GetTotalMemory, false)
            local _v8b4 = (_v8b2 and tonumber(_v8b3)) and (tonumber(_v8b3) / 1048576.0) or _v8a9
            self.lastCc = _v8af >= 0 and _v8af or self.lastCc
            self.lastMode = self:readMode()
            if (_v8ab >= 0 and _v8af > _v8ab) or (_v8a9 > 0 and _v8b4 < _v8a9 - 12) then
              self.gcOk = self.gcOk + 1
              return true
            end
            return false
          end
          _at.mem = _v87d
        end
        if _v86c >= _v87d.nextChk or _v86c < _v87d.nextChk - 30.0 then
          _v87d.nextChk = _v86c + 6.0
          local _v8b5 = CS and CS.Kyrios and CS.Kyrios.KyriosFramework
          local _v8b6 = (_v8b5 ~= nil and _v8b5.IsRunning == true)
          local _v8b7 = (_v87d.wasBattle == true and not _v8b6)
          _v87d.wasBattle = _v8b6
          if _v8b7 and _at.v7ProfFix then
            _at.v7ProfFix.suppressed = false
          end
          local _v8b8 = (type(_at.lwsQe) == 'table' and (_at.lwsQe.pending ~= nil or _at.lwsQe.recovery ~= nil))
          if not _v8b8 then
            local _v8b9, _v8ba = pcall(CS.System.GC.GetTotalMemory, false)
            local _v8bb = (_v8b9 and tonumber(_v8ba)) and (tonumber(_v8ba) / 1048576.0) or 0
            local _v8bc = (_v8b7 or not _v8b6 or _v8bb >= 1050) and _v87d.readFp() or (_v87d.lastFp or 0)
            _v87d.lastFp = _v8bc
            local _v8bd, _v8be = pcall(CS.System.GC.CollectionCount, 0)
            if _v8bd and tonumber(_v8be) then
              _v87d.lastCc = tonumber(_v8be)
            end
            local _v8bf = false
            if not _v87d.uiPruned then
              _v87d.uiTries = (_v87d.uiTries or 0) + 1
              pcall(function ()
                local _v8c0 = _b.GameObject.Find('__HM_MENU34')
                if _v8c0 and _v8c0.transform then
                  local _v8c1 = _v8c0.transform
                  local _v8c2 = { 'Menu34_Panel', 'Menu34_Open', '__HM271_KEY_PANEL' }
                  for _v8c3 = 1, 3 do
                    local _v8c4 = _v8c1:Find(_v8c2[_v8c3])
                    if _v8c4 and _v8c4.gameObject then
                      _b.Object.Destroy(_v8c4.gameObject)
                      _v8bf = true
                    end
                  end
                  if _v8bf then
                    _v87d.uiPruned = true
                  end
                end
              end)
              if _v87d.uiTries >= 4 then
                _v87d.uiPruned = true
              end
            end
            if _v8b7 then
              if _ap and _ap.clear then
                pcall(_ap.clear)
              end
              if _at.meoHeroAuto and _at.meoHeroAuto.clear then
                pcall(_at.meoHeroAuto.clear)
              end
              if _at.meoFlo and _at.meoFlo.reset then
                pcall(_at.meoFlo.reset)
              end
              if _at.meoBugSkill and _at.meoBugSkill.reset then
                pcall(_at.meoBugSkill.reset)
              end
            end
            local _v8c5 = (not _v8b6) and (_v8bf or _v8bb >= 320 or _v8bc >= 1750) and (_v86c >= _v87d.nextFull or _v86c < _v87d.nextFull - 180.0)
            local _v8c6 = false
            if _v8b6 and (_v8bb >= 850 or _v8bc >= 1800) and (_v86c >= _v87d.nextFull or _v86c < _v87d.nextFull - 240.0) then
              local _v8c7, _v8c8 = pcall(_v87d.isHostDead or _v87d.isSafeMoment)
              _v8c6 = (_v8c7 and _v8c8 == true)
            end
            if _v8b7 or _v8c5 or _v8c6 then
              _v87d.nextFull = _v86c + (_v8b6 and ((_v8bb >= 900 or _v8bc >= 1900) and 60.0 or 120.0) or 90.0)
              local _v8c9 = _v87d:runFull(_v8bb)
              if _v8b7 and _b.Resources and _b.Resources.UnloadUnusedAssets then
                pcall(_b.Resources.UnloadUnusedAssets)
              end
              if (not _v8c9) and (_v86c >= _v87d.nextNat or _v86c < _v87d.nextNat - 120.0) then
                _v87d.nextNat = _v86c + 45.0
                pcall(_b.PlayerPrefs.SetInt, 'vitvang.ProcessBudget.M11.GCRequest', 1)
                if rawget(_G, '__LWS_NATIVE_V534') == true then
                  pcall(_b.PlayerPrefs.SetInt, 'LWS2K6.Mem.M11.GCRequest', 1)
                end
              end
            end
          end
        end
      end
      local _v8ca = _v86f and _v867() or 0
      if _ap and _at._vOk ~= false then
        pcall(_ap.pulse, _v86c, _v86b)
      end
      local _v8cb = _v86f and _v867() or 0
      if _aq and ((_at._vOk ~= false and _C.quickEquip ~= 0) or _aq.lastTurbo == true) then
        pcall(_aq.pulse, _v86c)
      end
      local _v8cc = _v86f and _v867() or 0
      if _at.meoBugSkill and ((_at._vOk ~= false and _at.bugSkill ~= 0) or _at.meoBugSkill.hasPatched or _at.meoBugSkill.visShown) then
        pcall(_at.meoBugSkill.pulse, _v86c)
      end
      if _at.meoHeroAuto and _at._vOk ~= false then
        pcall(_at.meoHeroAuto.pulse, _v86c)
      end
      if not (_at.mem and _at.mem.wasBattle == true) and _C.checkProfile == 0 then
        local _v8cd = _at.v7ProfFix
        if not _v8cd or (_v86c >= (_v8cd.nextProfChk or 0) or _v86c < (_v8cd.nextProfChk or 0) - 30.0) then
          if _v8cd then
            _v8cd.nextProfChk = _v86c + 1.5
          end
          if _b.PlayerPrefs.GetInt('vitduck.Profile.Enabled.R24', 0) ~= 0 then
            _b.PlayerPrefs.SetInt('vitduck.Profile.Enabled.R24', 0)
          end
          if rawget(_G, '__LWS_NATIVE_V534') == true and _b.PlayerPrefs.GetInt('LWS2K6.Profile.Enabled', 0) ~= 0 then
            _b.PlayerPrefs.SetInt('LWS2K6.Profile.Enabled', 0)
          end
        end
        if not _v8cd or (not _v8cd.suppressed and (_v86c >= (_v8cd.nextEnforce or 0) or _v86c < (_v8cd.nextEnforce or 0) - 30.0)) then
          if _v8cd then
            _v8cd.nextEnforce = _v86c + 2.0
          end
          _at.syncCheckProfileHook(false, _v86c)
        end
      end
      if _y and _y.animPulse then
        pcall(_y.animPulse, _v86c)
      end
      if _at.skinFxRetry ~= nil then
        local _v8ce = _at.skinFxRetry
        if _v86c >= (_v8ce.nextAt or 0) or _v86c < (_v8ce.nextAt or 0) - 20.0 then
          _v8ce.nextAt = _v86c + 0.45
          _v8ce.left = (_v8ce.left or 1) - 1
          local _v8cf = false
          pcall(function ()
            local _v8d0 = CS.Kyrios and CS.Kyrios.KyriosFramework and CS.Kyrios.KyriosFramework.hostLogic
            local _v8d1 = _v8d0 and _v8d0.hostPlayer
            if _v8d1 then
              _v8d1.PersonalButtonID = _v8ce.btnId or 0
              _v8d1.broadcastID = _v8ce.bcastId or 0
              _v8d1.GameStartSkin = _v8ce.fullId or 0
              local _v8d2 = _v8d1.CaptainLinker or _v8d1.Captain
              local _v8d3 = _v8d2 and (_v8d2.HasValue == nil or _v8d2.HasValue == true) and (_v8d2.handle or _v8d2) or nil
              local _v8d4 = _v8d3 and _v8d3.TheActorMeta
              local _v8d5 = (_v8d4 and tonumber(_v8d4.SkinID)) or -1
              if _v8d5 == _v8ce.skinIdx or (_v8ce.fullId > 0 and _v8d5 == _v8ce.fullId) then
                if _at.applySkinFx then
                  _at.applySkinFx(_v8ce.btnId, _v8ce.bcastId, _v8ce.fullId, _v8d1, true)
                end
                if _y and _y.refreshSkinTabUI and _y.edge and _y.edge.activeSelf then
                  pcall(_y.refreshSkinTabUI)
                end
                _v8cf = true
              end
            end
          end)
          if _v8cf or (_v8ce.left or 0) <= 0 then
            _at.skinFxRetry = nil
          end
        end
      end
      local _v8d6 = _v86f and _v867() or 0
      local _v8d7 = (_c.session ~= nil and _C.aim ~= 0 and _C.aimLive ~= 0)
      local _v8d8 = (_c.session ~= nil and _at._vOk ~= false and _at.floV1 ~= 0 and _at.floLive ~= 0)
      if _c.session ~= nil then
        pcall(_at.syncAimFreeIndicator, _v8d7, _v86c, _v8d8)
      end
      if _v8d7 or (_at.aim230Hook and _at.aim230Hook.unhooked) then
        pcall(_at.syncAimSlot, _v86c)
      end
      local _v8d9 = _v86f and _v867() or 0
      if _C.ttsScout ~= 0 or _v81b ~= nil or (_v7d1 and _v7d1.activeSelf) then
        local _v8da, _v8db = pcall(_v832, _v86c)
        if not _v8da then
          _v7ef('Soi trận lỗi: ' .. tostring(_v8db), 'error')
        end
      end
      if _C.aim ~= 0 and _C.aimLive ~= 0 then
        pcall(_eX, _v86c)
      end
      if _v86e then
        local _v8dc = _v867()
        local _v8dd = _v8dc - _v870
        _v86d.frames = _v86d.frames + 1
        _v86d.sumTot = _v86d.sumTot + _v8dd
        if _v8dd > _v86d.peakTot then
          _v86d.peakTot = _v8dd
        end
        if _v86d.lastFrameAt then
          _v86d.maxGap = math.max(_v86d.maxGap, _v86c - _v86d.lastFrameAt)
        end
        _v86d.lastFrameAt = _v86c
        if _v86f then
          _v86d.samples = _v86d.samples + 1
          _v86d.sumEsp = _v86d.sumEsp + (_v8cb - _v8ca)
          _v86d.sumQe = _v86d.sumQe + (_v8cc - _v8cb)
          _v86d.sumCb = _v86d.sumCb + (_v8d6 - _v8cc)
          _v86d.sumAim = _v86d.sumAim + (_v8d9 - _v8d6)
          _v86d.sumSc = _v86d.sumSc + (_v8dc - _v8d9)
        end
        if _v86d.winStart == 0 then
          _v86d.winStart = _v86c
        end
        local _v8de = _v86c - _v86d.winStart
        if _v8de >= 0.50 then
          local _v8df = math.max(1, _v86d.samples)
          local _v8e0 = math.floor((_v86d.frames / _v8de) + 0.5)
          pcall(function ()
            _v86d.l1.text = string.format('PERF V8.5.9 | FPS:%d | Gap:%.1fms | Lua:%.2fms (Pk:%.1f) | ESP:%.2f | QE:%.2f | Aim:%.2f | Cb:%.2f | Sc:%.2f', _v8e0, _v86d.maxGap * 1000, _v86d.sumTot / _v86d.frames, _v86d.peakTot, _v86d.sumEsp / _v8df, _v86d.sumQe / _v8df, _v86d.sumAim / _v8df, _v86d.sumCb / _v8df, _v86d.sumSc / _v8df)
            if _v86c < _v86d.nextMemory and _v86c >= _v86d.nextMemory - 2 then
              return
            end
            _v86d.nextMemory = _v86c + 2
            local _v8e1 = tonumber(collectgarbage('count')) or 0
            local _v8e2, _v8e3 = pcall(CS.System.GC.GetTotalMemory, false)
            local _v8e4 = (_v8e2 and tonumber(_v8e3)) and (tonumber(_v8e3) / 1048576.0) or 0
            local _v8e5 = (_ap and type(_ap.targets) == 'table') and #_ap.targets or 0
            local _v8e6 = (_ap and tonumber(_ap.shown)) or 0
            local _v8e7 = _ap
            local _v8e8 = (_v8e7 and _v8e7._xC) or nil
            _v86d.l2.text = string.format('Lua:%.1fMB C#:%.0fMB T:%d V:%d | J:%d/%d/%d r:%d c:%d+%d x:%d[%d,%d,%d,%d,%d,%d,%d,%d] id:%d/%d/%d', _v8e1 / 1024.0, _v8e4, _v8e5, _v8e6, (_v8e7 and _v8e7._jB) or 0, (_v8e7 and _v8e7._jF) or 0, (_v8e7 and _v8e7._jS) or 0, (_v8e7 and _v8e7._jTot) or 0, (_v8e8 and _v8e8[9]) or 0, (_v8e8 and _v8e8[10]) or 0, (_v8e7 and _v8e7._jExcl) or 0, (_v8e8 and _v8e8[1]) or 0, (_v8e8 and _v8e8[2]) or 0, (_v8e8 and _v8e8[3]) or 0, (_v8e8 and _v8e8[4]) or 0, (_v8e8 and _v8e8[5]) or 0, (_v8e8 and _v8e8[6]) or 0, (_v8e8 and _v8e8[7]) or 0, (_v8e8 and _v8e8[8]) or 0, (_v8e7 and _v8e7._xCid) or 0, (_v8e7 and _v8e7._xSt) or 0, (_v8e7 and _v8e7._xMt) or 0)
          end)
          _v86d.frames = 0
          _v86d.winStart = _v86c
          _v86d.sumTot = 0
          _v86d.peakTot = 0
          _v86d.samples = 0
          _v86d.maxGap = 0
          _v86d.sumEsp = 0
          _v86d.sumQe = 0
          _v86d.sumAim = 0
          _v86d.sumCb = 0
          _v86d.sumSc = 0
        end
      end
    end
    _v5b0[#_v5b0 + 1] = _v8e9
    _b.Canvas.willRenderCanvases('+', _v8e9)
    _y = {
      refreshEspTabUI = _v658,
      refreshAimTabUI = _v659,
      refreshEquipUI = _v65a,
      refreshEquipStatus = _v65b,
      refreshCheckToUI = _v65c,
      refreshHeroesTabUI = _at.refreshHeroesTabUI,
      root = _v5af,
      canvas = _v5b2,
      orbNode = _v617,
      edge = _v614,
      togglePanel = _v61a,
      zoomBadgeTxt = _v6ae,
      zoomSliderSync = _v6c3,
      callbacks = _v5b0,
      fitScreen = _v5b1,
      refreshUI = _v68c
    }
    _v68c()
    _d('SHARKAOV VIP menu ready')
  end)
  if not _v8ea then
    pcall(function ()
      _b.Object.Destroy(_v5af)
    end)
    _d('showMenu error: ' .. tostring(_v8eb))
  end
end
local _v8ec = (type(sessionCtx) == 'table' and sessionCtx.hwid) or _gF()
_z = {
  key = (type(sessionCtx) == 'table' and sessionCtx.key) or _t,
  hwid = _v8ec,
  expiresAt = (type(sessionCtx) == 'table' and sessionCtx.expiresAt) or 0,
  licenseExp = (type(sessionCtx) == 'table' and sessionCtx.licenseExp) or 0,
  remainingTxt = (type(sessionCtx) == 'table' and sessionCtx.remainingTxt) or 'VIP',
  tier = 'VIP'
}
_c.session = _z
rawset(_G, _s, _z)
pcall(_b.PlayerPrefs.SetFloat, _r, (tonumber(_b.Time.realtimeSinceStartup) or 0) + 2.5)
_v5ab()
_c.menuActive = (_y ~= nil)
