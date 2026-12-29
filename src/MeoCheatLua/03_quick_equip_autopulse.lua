end
if needAutoScan then
local slots = actor.SkillControl and actor.SkillControl.SkillSlotArray
if slots then
local orbItem = wantAutoOrb and items.orb or nil
local rockItem = wantAutoRock and items.rock or nil
for i = 0, math.min(31, tonumber(slots.Length) - 1) do
local slot = slots[i]
if slot then
local curSk = tonumber(slot.CurSkillID)
if curSk and curSk > 0 then
local matchKey, matchItem = nil, nil
if orbItem and curSk == orbItem.active then matchKey, matchItem = 'orb', orbItem
elseif rockItem and curSk == rockItem.active then matchKey, matchItem = 'rock', rockItem end
if matchKey then
local owned = nil
for j = 1, #inventory do if inventory[j].id == matchItem.id then owned = inventory[j].slot; break end end
if owned ~= nil then
local okIdx, idx = pcall(function() return tonumber(eq:GetEnabledActiveSkillEquipIndexInGrid(slot.SlotType)) end)
if not okIdx or idx == owned then
activeSlots[matchKey] = slot
activeReady[matchKey] = slot.IsCDReady == true and not actor.SkillControl:IsDisableSkillSlot(slot.SlotType)
end
end
end
end
end
end
end
end
local sickleEffect
local proof = wipe(pool.effect)
local sickle = items.sickle
local sickleOwned = false
if sickle then
for i = 1, #inventory do if inventory[i].id == sickle.id then sickleOwned = true; break end end
end
if sickleOwned then
local okEf, ef = pcall(function()
local buffs = actor.BuffControl
if not buffs then proof.known = false; proof.active = false; return proof end
proof.known = true; proof.active = false
for _, bid in ipairs(sickleBuffs) do
local buff = buffs:FindBuffBySkillCombineId(bid)
if buff then
local cfg = buff.cfgData
local dur = cfg and finite(cfg.iDuration)
local uniq = finite(buff.UniqueId)
if not cfg or tonumber(cfg.iCfgID) ~= bid or not dur or dur <= 0 or dur > 3000 or not uniq or uniq <= 0 then
proof.known = false; proof.active = false; return proof
end
if not proof.active or dur > (proof.durationMs or 0) then
proof.known = true; proof.active = true; proof.id = bid; proof.unique = uniq; proof.durationMs = dur
end
end
end
return proof
end)
if okEf then sickleEffect = ef else proof.known = false; proof.active = false; sickleEffect = proof end
end
res.id = aid; res.session = (isV534 and 'v534:' or 'v532:') .. aid
res.hp = hp; res.maxHp = maxHp; res.gold = gold
res.dead = hp <= 0 or (actor.ActorControl and actor.ActorControl.IsDeadState == true)
res.inventory = inventory; res.items = items; res.cds = cds; res.full = (#inventory >= 1)
res.shop = shop; res.actor = actor; res.passiveFresh = (passiveFresh == true)
res.hasSelectedOwned = hasSelectedOwned; res.ownedPassive = ownedPassive; res.ownedActive = ownedActive
res.permitted = shop.m_hostCtrlHeroPermitedToBuyEquip == true and eq.IsPermitedToBuyEquip == true
res.sickleNotice = sickleNotice; res.sickleEffect = sickleEffect; res.battleTime = battleTime
res.activeSlots = activeSlots; res.activeReady = activeReady; res.controls = controls
res.orbCd = cds.orb; res.orbSlot = activeSlots.orb; res.orbReady = activeReady.orb == true
return res
end
q.api = {
clock = function() return E.Time.unscaledTime end,
snapshot = context,
markers = function(filterOwned)
local p = E.PlayerPrefs
for _, kind in ipairs(markerKinds) do
local keys, v = markerKeys[kind], markerValues[kind]
if not filterOwned or _z61(kind) then
local seq = p.GetInt(keys.seq, 0)
if seq ~= q.lastSeq[kind] then
v.seq = seq; v.actor = p.GetString(keys.actor, '')
v.at = p.GetFloat(keys.at, -1); v.cd = p.GetInt(keys.cd, 0)
else
v.seq = seq
end
end
end
return markerValues
end,
useEvent = function()
local p = E.PlayerPrefs
local seq = p.GetInt(usedPfx .. 'Seq', 0)
useValue.seq = seq
if seq ~= q.lastUseSeq and seq > 0 then
useValue.actor = p.GetString(usedPfx .. 'Actor', '')
useValue.id = p.GetInt(usedPfx .. 'Equip', 0)
useValue.slot = p.GetInt(usedPfx .. 'Slot', -1)
useValue.skill = p.GetInt(usedPfx .. 'Skill', 0)
useValue.at = p.GetFloat(usedPfx .. 'At', -1)
end
return useValue
end,
allowed = function(s, item) return s.shop:IsEquipAllowBought(item.id) == true end,
quote = function(s, item)
local okQ, price, count, consumed = pcall(function()
local p = CS.CEquipBuyPrice()
local ret = s.shop:GetEquipBuyPrice(item.id, p)
if ret ~= nil then p = ret end
local val = p.m_buyPrice
local ok, pr = pcall(function() return val:ToInt() end)
pr = ok and finite(pr) or nil
if not pr then
local ok2, txt = pcall(function() return val:ToString() end)
pr = ok2 and finite(txt) or nil
end
if not pr and type(val) == 'number' then pr = finite(val) end
local cnt = finite(p.m_swappedPreEquipInfoCount) or 0
local cList = {}
if cnt > 0 then
for i = 0, math.min(6, cnt) - 1 do
local part = p.m_swappedPreEquipInfos and p.m_swappedPreEquipInfos[i]
if part then cList[#cList + 1] = tonumber(part.m_equipID) end
end
end
return pr, cnt, cList
end)
if okQ and price ~= nil then return price, count, consumed end
local fb = finite(item and item.buy)
if fb and fb >= 0 then return fb, 0, {} end
return nil
end,
canBuy = function(s, item)
local ok, res = pcall(function() return s.shop:IsEquipCanBought(item.id, CS.CEquipBuyPrice()) == true end)
if ok then return res end
return true
end,
sell = function(s, slot)
if not _z5f() then q.pending = nil; q.recovery = nil; return false end
local slotKey = _z5e(s, slot)
if not slotKey or not _z61(slotKey) then
q.pending = nil; q.recovery = nil; q.status = 'Chặn bán món chưa chọn'; return false
end
local p = q.pending
if type(p) == 'table' then
if not _z61(p.fromKind) or not _z61(p.toKind) then
q.pending = nil; q.recovery = nil; q.status = 'Chặn đổi món chưa chọn'; return false
end
local toIdKey = _z5d(s, p.toId)
if not toIdKey or not _z61(toIdKey) then
q.pending = nil; q.recovery = nil; q.status = 'Chặn mua món chưa chọn'; return false
end
end
s.shop:SendSellEquipFrameCommand(slot)
return true
end,
buy = function(s, id)
if not _z5f() then q.pending = nil; q.recovery = nil; return false end
local buyKey = _z5d(s, id)
if not buyKey or not _z61(buyKey) then
q.pending = nil; q.recovery = nil; q.status = 'Chặn mua món chưa chọn'; return false
end
s.shop:SendBuyEquipFrameCommand(id, false)
return true
end,
cast = function(s, key)
if not _z5f() or not autoDefaults[key] or not _z61(key) or not _z5a(key) then return false end
local slot = s.activeSlots and s.activeSlots[key]
return slot and slot:RequestUseSkill() == true or false
end,
choose = function(s, key, slotType, index)
if not _z5f() or not autoDefaults[key] or not _z61(key) or index < 0 or index > 5 then return false end
s.shop:SendPlayerChoseEquipSkillCommand(slotType, index); return true
end,
}
function q.release()
q.dropSnapshot()
q.current = nil; q.pending = nil; q.recovery = nil; q.session = nil; q.itemCache = {}
q.used = {}; q.cycleUsed = {}; q.processedAt = {}; q.cooldowns = {}; q.procCount = {}
q.lastSeq = {}; q.blocked = {}; q.lastCD = {}; q.cdOwned = {}; q.observed = {}
q.currentKind = nil; q.index = 1; q.loops = 0; q.nextKind = nil; q.nextFrom = nil
q.autoPending = nil; q.autoHoldUntil = 0; q.nextAuto = 0
q.cooldownMode = nil; q.cooldownNow = nil; q.lastBattleTime = nil; q.lastUseSeq = nil
q.nextPoll = 0; q.sickleWatch = nil; q.passiveStaleSince = nil
end
local function remaining(s, key, now)
local runtime = finite(s.cds and s.cds[key])
if runtime and runtime < 0 then runtime = nil end
local recorded = q.cooldowns[key]
local clk = q.cooldownMode == 'battle' and q.cooldownNow or now
local left = recorded and math.max(0, recorded - clk) or nil
local item = s.items[key]
local owned = item and find(s, item.id) ~= nil
if not owned then
if left ~= nil and left > 0 then return left end
if runtime ~= nil and runtime > 0 then return runtime / 1000 end
return 0
end
if left and left > 0 then return math.max(left, (runtime or 0) / 1000) end
return runtime and runtime / 1000 or nil
end
local function cooldownClock(s, now)
local bt = finite(s.battleTime)
if bt and bt < 0 then bt = nil end
local prog = bt and q.lastBattleTime and bt > q.lastBattleTime
if bt and (q.cooldownMode == 'battle' or prog) then
if q.cooldownMode == 'wall' or (q.cooldownMode == 'battle' and bt < (q.cooldownNow or bt)) then
local prev = q.cooldownMode == 'wall' and now or (q.cooldownNow or now)
local shift = bt - prev
for k, dl in pairs(q.cooldowns) do q.cooldowns[k] = dl + shift end
end
q.cooldownMode = 'battle'; q.cooldownNow = bt
elseif q.cooldownMode ~= 'battle' then
q.cooldownMode = 'wall'; q.cooldownNow = now
end
if bt then q.lastBattleTime = bt end
end
local function observeSickle(s, now)
local item = s.items.sickle
local slot, count
if item then slot, count = find(s, item.id) end
if not _z61('sickle') or slot == nil or count ~= 1 then q.sickleWatch = nil; return end
local w = q.sickleWatch
if not w or w.id ~= item.id or w.slot ~= slot then w = { id = item.id, slot = slot, known = false, present = nil, clearSince = nil }; q.sickleWatch = w end
local proof = s.sickleEffect
if not proof or proof.known ~= true then w.known = false; w.present = nil; w.clearSince = nil; return end
local active = proof.active == true
if active then
w.clearSince = nil
local dur = finite(proof.durationMs); local uniq = finite(proof.unique)
if not uniq or uniq <= 0 or not dur or dur <= 0 or dur > 3000 then w.known = false; w.present = nil; return end
local token = tostring(proof.id) .. ':' .. tostring(uniq)
local ev = q.used.sickle
if w.known and w.present == false and w.lastProof ~= token and not ev then
local cd = finite(s.cds and s.cds.sickle) or 0
if cd <= 0 then cd = (item.id == 1127) and 90000 or 120000 end
q.used.sickle = { at = now, ready = now + cd / 1000, counted = true, acceptedProc = true, sickleEffect = true, itemId = item.id, slot = slot, buffId = proof.id, holdUntil = now + dur / 1000 }
q.cycleUsed.sickle = now
q.cooldowns.sickle = (q.cooldownNow or now) + cd / 1000
q.procCount.sickle = (q.procCount.sickle or 0) + 1
elseif ev and ev.sickleEffect and w.lastProof ~= token then
ev.holdUntil = math.max(ev.holdUntil or 0, now + dur / 1000)
end
w.lastProof = token
else
if not w.clearSince then w.clearSince = now end
local cd = finite(s.cds and s.cds.sickle)
if cd and cd >= 1000 and not q.used.sickle and (now - w.clearSince) >= 0.35 then
q.used.sickle = { at = now, ready = now + cd / 1000, counted = true, acceptedProc = true, sickleEffect = true, itemId = item.id, slot = slot, holdUntil = 0 }
q.cycleUsed.sickle = now
q.cooldowns.sickle = (q.cooldownNow or now) + cd / 1000
end
end
w.known = true; w.present = active
end
local function sickleWaiting(s, now)
local item = s.items.sickle
local slot, count
if item then slot, count = find(s, item.id) end
if not _z61('sickle') or slot == nil or count ~= 1 then return false end
local ev = q.used.sickle; local w = q.sickleWatch
if not ev or not ev.sickleEffect or ev.itemId ~= item.id or ev.slot ~= slot then return true end
return not w or not w.known or w.present or now < (ev.holdUntil or 0)
end
local function sourceReady(s, key, now, expectedSlot)
if not q.enabled() or not _z61(key) then return false, 'Đã tắt hoặc bỏ món khỏi chuỗi' end
if not s.permitted then return false, 'Chờ shop cho phép' end
local turbo = isTurbo()
if key ~= 'armor' and (s.dead or s.hp <= 0) then return false, 'Chờ tướng sống' end
local item = s.items[key]
local slot, count
if item then slot, count = find(s, item.id) end
if not item or slot == nil or count ~= 1 or slot ~= expectedSlot then return false, 'Trang bị ở ô cũ đã thay đổi' end
local ev = q.used[key]; local usedAt = finite(q.cycleUsed[key])
if not ev or not usedAt or usedAt > now or ev.at ~= usedAt or ev.itemId ~= item.id or ev.slot ~= slot or not (ev.acceptedProc or ev.confirmedUse) then
return false, 'Sẵn sàng (chờ dùng ' .. byKey[key].name .. ')'
end
if key == 'armor' then
if not ev.seenDown then
return false, 'Chờ Giáp kích hoạt hồi sinh'
end
if not turbo and (s.dead or s.hp <= 0) then
return false, 'Chờ Giáp hồi sinh xong'
end
elseif key == 'sickle' then
if sickleWaiting(s, now) then return false, 'Chờ hết miễn tử Liềm' end
else
local hold = turbo and 0.05 or (byKey[key].hold or 0)
if now - usedAt < hold then return false, 'Chờ hết hiệu ứng ' .. byKey[key].name end
end
return true
end
local function quote(s, item, source)
local price, n, parts = q.api.quote(s, item)
price = finite(price); n = finite(n) or 0
if not price or price < 0 or n < 0 or n ~= math.floor(n) then return nil end
if n > 0 then
if source and parts and #parts == n then
local allSrc = true
for _, pid in ipairs(parts) do if pid ~= source.id then allSrc = false; break end end
if allSrc then
local full = finite(item.buy)
if full and full >= 0 then price = math.max(price, full) end
end
end
end
return price
end
local function eligible(s, key, now)
local item = s.items[key]; local cd = remaining(s, key, now)
if not _z61(key) or not item or cd == nil or cd > 0 or (q.blocked[key] or 0) > now then return false end
if key == 'armor' and (q.procCount.armor or 0) >= 2 then return false end
local slot, count = find(s, item.id)
return slot == nil and count == 0 and q.api.allowed(s, item)
end
local function finish(p, now, success)
q.pending = nil; q.nextPoll = now + 0.08
if success then
q.processedAt[p.fromKind] = q.cycleUsed[p.fromKind]; q.cycleUsed[p.fromKind] = nil
q.currentKind = p.toKind; q.nextKind = nil; q.nextFrom = nil
local ev = q.used[p.toKind]
if not ev or ev.at < p.started then q.used[p.toKind] = nil; q.cycleUsed[p.toKind] = nil end
q.recovery = nil; q.status = 'Đã đổi sang ' .. byKey[p.toKind].name
else
if p.oldGone then q.recovery = { fromKind = p.fromKind, toKind = p.toKind, fromId = p.fromId, toId = p.toId, slot = p.slot } end
q.blocked[p.toKind] = now + 2.5; q.status = 'Chưa xác nhận đổi đồ; tạm chờ'
end
end
local function sendSell(s, p, now)
local okR, rsn = sourceReady(s, p.fromKind, now, p.slot)
if not okR then q.pending = nil; q.status = rsn; return end
p.last = now; p.sells = p.sells + 1; q.sells = q.sells + 1
local okS = pcall(q.api.sell, s, p.slot)
q.status = okS and ('Đang bán ' .. byKey[p.fromKind].name) or 'Lỗi bán đồ'
end
local function sendBuy(s, p, now)
p.last = now; p.buys = p.buys + 1; p.phase = 'buy_wait'; q.buys = q.buys + 1
local okB = pcall(q.api.buy, s, p.toId)
q.status = okB and ('Đang mua ' .. byKey[p.toKind].name) or 'Lỗi mua đồ'
end
local function runPending(s, now)
local p = q.pending
local to, toCount = find(s, p.toId)
local from, fromCount = find(s, p.fromId)
if from == nil then p.oldGone = true end
if to ~= nil and toCount == 1 and from == nil then finish(p, now, true); return end
if now - p.started > 8 then finish(p, now, false); return end
if not _z61(p.toKind) or not _z61(p.fromKind) then
q.pending = nil; q.recovery = nil; q.status = 'Đã bỏ món khỏi danh sách'; return
end
if toCount > 1 or fromCount > 1 then finish(p, now, false); return end
local retryWait = isTurbo() and 0.10 or 0.25
if from ~= nil then
if p.phase ~= 'sell_wait' or from ~= p.slot then finish(p, now, false); return end
if now - p.last < retryWait then return end
if p.sells >= 5 then finish(p, now, false); return end
local item = s.items[p.toKind]; local source = s.items[p.fromKind]
if not item or not source or item.id ~= p.toId or source.id ~= p.fromId or not eligible(s, p.toKind, now) then finish(p, now, false); return end
local price = quote(s, item, source); local sale = finite(source.sale)
if not price or not sale or s.gold + sale < price then finish(p, now, false); return end
if not s.permitted or (p.fromKind ~= 'armor' and s.dead) then q.status = 'Chờ điều kiện bán'; return end
sendSell(s, p, now); return
end
p.oldGone = true; p.phase = (p.phase == 'sell_wait') and 'buy_ready' or p.phase
if p.phase == 'buy_wait' and now - p.last < retryWait then return end
if p.buys >= 6 then finish(p, now, false); return end
if not s.permitted or #s.inventory >= 6 or (p.fromKind ~= 'armor' and s.dead) then q.status = 'Chờ ô trống / điều kiện mua'; return end
local item = s.items[p.toKind]
if not item or item.id ~= p.toId or not eligible(s, p.toKind, now) then finish(p, now, false); return end
local price = quote(s, item, nil)
if not price or s.gold < price or not q.api.canBuy(s, item) then q.status = 'Chờ đủ vàng mua ' .. byKey[p.toKind].name; return end
sendBuy(s, p, now)
end
local function autoPulse(s, now)
if s.dead or not q.enabled() or q.pending or q.recovery then q.autoPending = nil; return false end
local waitSickle = sickleWaiting(s, now)
local w = q.sickleWatch; local ef = q.used.sickle
if waitSickle and ((w and w.present) or (ef and ef.sickleEffect)) then q.autoPending = nil; return false end
if not isTurbo() and now < (q.autoHoldUntil or 0) then q.status = 'Chờ hết hiệu ứng trang bị'; return true end
if now < (q.nextAuto or 0) then return false end
for _, key in ipairs(qeSelectedOrder()) do
if autoDefaults[key] and _z5a(key) and not (key == 'orb' and waitSickle) then
local hp, maxHp = finite(s.hp), finite(s.maxHp)
if hp and maxHp and hp > 0 and maxHp > 0 and hp * 100 < maxHp * _z5b(key) then
local item = s.items[key]
local owned = item and select(1, find(s, item.id)) or nil
local cd = remaining(s, key, now)
if owned ~= nil and item and item.active > 0 and cd == 0 and s.activeReady and s.activeReady[key] == true then
local okC, acc = pcall(q.api.cast, s, key)
q.nextAuto = now + 0.3
if okC and acc == true then
q.casts = q.casts + 1
q.autoHoldUntil = isTurbo() and 0 or (now + (byKey[key].hold or 0))
q.status = 'Đã tự bật ' .. byKey[key].name
return true
end
end
end
end
end
return false
end
function q.tick()
if not q.enabled() then q.status = 'Đang tắt'; return end
local now = finite(q.api.clock())
if not now or now < 0 then return end
if now < q.nextPoll and now >= q.nextPoll - 2 then return end
local ok, s, reason = pcall(q.api.snapshot)
if not ok then q.dropSnapshot(); q.observed = {}; q.sickleWatch = nil; q.status = 'Chưa đọc được trang bị'; q.nextPoll = now + 0.5; return end
if not s then
q.dropSnapshot(); q.observed = {}; q.sickleWatch = nil
if reason == 'outside' then if q.session then q.release() end; q.status = 'Chờ vào trận'; q.nextPoll = now + 0.5 else q.status = 'Chờ dữ liệu trang bị'; q.nextPoll = now + 0.25 end
return
end
if q.session ~= s.session then
q.release(); q.session = s.session; q.nextPoll = now + 0.10
for k, e in pairs(q.api.markers(false)) do q.lastSeq[k] = e.seq end
end
q.current = s
if s.hasSelectedOwned == false and not q.pending and not q.recovery then
q.status = 'Chờ sở hữu 1 món trong chuỗi'
q.nextPoll = now + 0.35
return
end
local urgent = (q.pending ~= nil or q.recovery ~= nil or s.dead == true or (s.maxHp and s.maxHp > 0 and s.hp * 2 < s.maxHp))
q.nextPoll = now + (urgent and 0.025 or 0.10)
cooldownClock(s, now)
if s.ownedPassive then
for kind, e in pairs(q.api.markers(true)) do
if q.lastSeq[kind] ~= e.seq then
q.lastSeq[kind] = e.seq
if kind ~= 'sickle' and tostring(e.actor) == s.id and _z61(kind) then
local cdv = finite(e.cd); local atv = finite(e.at) or now
local it = s.items[kind]
local os, oc = nil, 0
if it then os, oc = find(s, it.id) end
local obsM = q.observed[kind]
local freshOwn = (not obsM or obsM.id ~= it.id or obsM.slot ~= os or atv >= (obsM.since - 0.05))
if freshOwn and cdv and cdv > 0 and cdv <= 600000 and now >= atv and now - atv <= 5 and os ~= nil and oc == 1 then
local seenDown = s.dead or s.hp <= 0
local counted = (kind ~= 'armor') or seenDown
q.used[kind] = { at = atv, ready = atv + cdv / 1000, seenDown = seenDown, counted = counted, acceptedProc = true, itemId = it.id, slot = os }
q.cooldowns[kind] = (q.cooldownNow or now) + math.max(0, cdv / 1000 - (now - atv))
if counted then q.procCount[kind] = (q.procCount[kind] or 0) + 1 end
q.cycleUsed[kind] = atv
end
end
end
end
end
if s.ownedActive then
local uev = q.api.useEvent()
if uev and uev.seq ~= q.lastUseSeq then
q.lastUseSeq = uev.seq
if tonumber(uev.seq) and tonumber(uev.seq) > 0 and tostring(uev.actor) == s.id then
local atv = finite(uev.at)
if atv and atv <= now and now - atv <= 1.5 then
for _, c in ipairs(catalog) do
local it = s.items[c.key]
if not c.passive and _z61(c.key) and it and it.active > 0 and it.id == tonumber(uev.id) and it.active == tonumber(uev.skill) then
local os, oc = find(s, it.id)
if os ~= nil and oc == 1 and os == tonumber(uev.slot) then
local cdv = finite(s.cds and s.cds[c.key]) or 0
q.used[c.key] = { at = atv, ready = now + math.max(0, cdv) / 1000, itemId = it.id, slot = os, confirmedUse = true }
q.cycleUsed[c.key] = atv
end
end
end
end
end
end
end
local clk = q.cooldownNow or now
for _, c in ipairs(catalog) do
local cd = finite(s.cds and s.cds[c.key])
if cd and cd < 0 then cd = nil end
local oldCd = q.lastCD[c.key]
local it = s.items[c.key]
local os, oc = nil, 0
if it then os, oc = find(s, it.id) end
local owned = (os ~= nil and oc == 1)
if owned then
local obs = q.observed[c.key]
if not obs or obs.id ~= it.id or obs.slot ~= os then
obs = { id = it.id, slot = os, since = now, sawReady = (cd == 0) }
q.observed[c.key] = obs
local ev = q.used[c.key]
if not ev or ev.itemId ~= it.id or ev.slot ~= os or now - ev.at > 0.25 then
q.used[c.key] = nil; q.cycleUsed[c.key] = nil
end
elseif cd == 0 then
obs.sawReady = true
end
if cd and cd > 0 then
q.cooldowns[c.key] = clk + cd / 1000
local ev = q.used[c.key]
if not ev and c.key ~= 'sickle' and _z61(c.key) then
local rising = (oldCd == 0 or obs.sawReady)
local alreadyOnCd = (cd >= 1000 and (now - obs.since) >= 0.15)
if rising or alreadyOnCd then
local usedAt = rising and now or (now - (c.hold or 0))
if c.key == 'armor' then
local down = (s.dead or s.hp <= 0)
q.used.armor = { at = usedAt, ready = now + cd / 1000, seenDown = down, counted = down, acceptedProc = true, itemId = it.id, slot = os }
if down then q.procCount.armor = (q.procCount.armor or 0) + 1 end
else
q.used[c.key] = { at = usedAt, ready = now + cd / 1000, itemId = it.id, slot = os, confirmedUse = true, acceptedProc = true }
end
q.cycleUsed[c.key] = usedAt
ev = q.used[c.key]
end
end
if c.key == 'armor' and ev and ev.seenDown and not ev.counted then
q.procCount.armor = (q.procCount.armor or 0) + 1; ev.counted = true
end
elseif cd == 0 then
local ev = q.used[c.key]
if c.key == 'armor' and ev and not ev.seenDown and (now - ev.at) > 0.35 then
q.cooldowns.armor = clk; q.used.armor = nil; q.cycleUsed.armor = nil
elseif not c.passive and not (ev and ev.confirmedUse) and (not ev or now - ev.at > 0.2) then
q.cooldowns[c.key] = clk; q.used[c.key] = nil; q.cycleUsed[c.key] = nil
elseif q.cooldowns[c.key] == nil then
q.cooldowns[c.key] = clk
end
end
else
q.observed[c.key] = nil; q.used[c.key] = nil; q.cycleUsed[c.key] = nil
if cd ~= nil then
if q.cooldowns[c.key] == nil or (cd > 0 and oldCd ~= nil and oldCd <= 0) then
q.cooldowns[c.key] = clk + cd / 1000
elseif cd == 0 and q.cooldowns[c.key] <= clk then
q.cooldowns[c.key] = clk
end
end
end
q.lastCD[c.key] = cd; q.cdOwned[c.key] = owned
end
observeSickle(s, now)
local armorEv = q.used.armor
if armorEv and (s.dead or s.hp <= 0) then
armorEv.seenDown = true
if not armorEv.counted then q.procCount.armor = (q.procCount.armor or 0) + 1; armorEv.counted = true end
end
if q.pending then runPending(s, now); return end
if autoPulse(s, now) then return end
local order = qeSelectedOrder()
if #order < 2 then q.status = 'Chọn ít nhất 2 món để đổi'; return end
if not s.permitted then q.status = 'Chờ shop cho phép'; return end
if q.recovery then
local r = q.recovery; local it = s.items[r.toKind]
if not _z61(r.fromKind) or not _z61(r.toKind) or find(s, r.fromId) ~= nil then
q.recovery = nil
elseif it and find(s, it.id) ~= nil then
q.recovery = nil
elseif it and #s.inventory < 6 and eligible(s, r.toKind, now) then
local pr = quote(s, it, nil)
if pr and s.gold >= pr and q.api.canBuy(s, it) then
q.pending = { phase = 'buy_ready', fromKind = r.fromKind, toKind = r.toKind, fromId = r.fromId, toId = it.id, slot = r.slot, sells = 0, buys = 0, started = now, last = now, oldGone = true }
sendBuy(s, q.pending, now); return
end
q.status = 'Chờ mua lại ' .. byKey[r.toKind].name; return
else
q.status = 'Chờ mua lại ' .. byKey[r.toKind].name; return
end
end
local fromKind = q.currentKind
local source = fromKind and s.items[fromKind]
if not fromKind or not _z61(fromKind) or not source or find(s, source.id) == nil then
fromKind = nil
for i, key in ipairs(order) do
local it = s.items[key]
if it and find(s, it.id) ~= nil then fromKind = key; q.index = i; break end
end
q.currentKind = fromKind; source = fromKind and s.items[fromKind]
end
if not fromKind then q.status = 'Chờ sở hữu 1 món trong chuỗi'; return end
local slot, count = find(s, source.id)
if count ~= 1 then q.status = 'Có trang bị trùng; chờ kiểm tra'; return end
local okR, rsn = sourceReady(s, fromKind, now, slot)
if not okR then q.status = rsn; return end
local curIdx = 1
for i, key in ipairs(order) do if key == fromKind then curIdx = i; break end end
local sale = finite(source.sale)
if not sale or sale < 0 then q.status = 'Chưa đọc được giá bán ' .. byKey[fromKind].name; return end
local toKind, item, price, alreadyOwned, fallbackOwned, waitText, waitKey, waitCD
for offset = 1, #order - 1 do
local key = order[(curIdx + offset - 1) % #order + 1]
local cand = s.items[key]; local cd = remaining(s, key, now)
if key == 'armor' and (q.procCount.armor or 0) >= 2 then
waitText = waitText or 'Giáp đã hết 2 lượt hồi sinh'
elseif not cand then
waitText = waitText or ('Chưa đọc được ' .. byKey[key].name)
else
local owned, amount = find(s, cand.id)
if amount > 1 then waitText = waitText or 'Có trang bị trùng'
elseif owned ~= nil then
if not fallbackOwned and ((cd ~= nil and cd <= 0) or q.cycleUsed[key] ~= nil) then fallbackOwned = key end
elseif cd == nil then waitText = waitText or ('Chưa đọc được hồi chiêu ' .. byKey[key].name)
elseif cd > 0 then if not waitCD or cd < waitCD then waitCD = cd; waitKey = key end
elseif (q.blocked[key] or 0) > now then waitText = waitText or ('Chờ xác nhận ' .. byKey[key].name)
elseif not eligible(s, key, now) then waitText = waitText or ('Game chưa cho mua ' .. byKey[key].name)
else
local needed = quote(s, cand, source)
if not needed then waitText = waitText or ('Chưa đọc được giá ' .. byKey[key].name)
elseif s.gold + sale < needed then waitText = waitText or ('Thiếu vàng mua ' .. byKey[key].name)
else toKind = key; item = cand; price = needed; break end
end
end
end
if not toKind and fallbackOwned then
toKind = fallbackOwned; alreadyOwned = true
end
if not toKind then
q.status = waitText or (waitKey and ('Chờ ' .. byKey[waitKey].name .. ' hồi ' .. tostring(math.ceil(waitCD)) .. 's')) or 'Không còn món kế tiếp'
return
end
if alreadyOwned then
q.processedAt[fromKind] = q.cycleUsed[fromKind]; q.cycleUsed[fromKind] = nil
q.currentKind = toKind; q.status = 'Món kế đã có: ' .. byKey[toKind].name; q.nextPoll = now + 0.10
return
end
q.pending = { phase = 'sell_wait', fromKind = fromKind, toKind = toKind, fromId = source.id, toId = item.id, slot = slot, sells = 0, buys = 0, started = now, last = now }
sendSell(s, q.pending, now)
end
function q.fastTick()
local ok = pcall(q.tick)
if not ok then
q.status = 'Đổi đồ tạm chờ dữ liệu'
local now = finite(q.api.clock())
q.nextPoll = (now or 0) + 0.5
end
end
return q
end
local function _z02(isTurboFn)
local _qSeed = {981893778,3536449025}
local T = {
_qS = _qSeed,
lastTurbo = false,
nextWatchdog = 0,
nextPump = 0,
nextUiSync = 0,
}
local function pulseInner(nowArg)
local nowT = nowArg or E.Time.realtimeSinceStartup
if not T.silencedDone then
T.silencedDone = true
_z63()
end
if type(lwsExt.lwsQe) ~= 'table' then
lwsExt.lwsQe = _z3c(isTurboFn)
end
local q = lwsExt.lwsQe
local liveOn = _z5f()
T.lastTurbo = liveOn
if not liveOn then
if q.status ~= 'Đang tắt' then q.status = 'Đang tắt' end
return
end
if nowT >= T.nextWatchdog or nowT < T.nextWatchdog - 2.0 then
T.nextWatchdog = nowT + 1.0
_z63()
if E.PlayerPrefs.GetInt(_S[31], 0) ~= 1 then
E.PlayerPrefs.SetInt(_S[31], 1)
end
if rawget(_G, '__LWS_NATIVE_V534') == true and E.PlayerPrefs.GetInt('LWS2K6.Qe.Enabled', 0) ~= 1 then
E.PlayerPrefs.SetInt('LWS2K6.Qe.Enabled', 1)
end
end
local hasActive = (q.pending ~= nil or q.recovery ~= nil)
local pumpStep = hasActive and 0.025 or 0.05
if nowT >= T.nextPump or nowT < T.nextPump - 2.0 then
T.nextPump = nowT + pumpStep
pcall(q.fastTick)
end
if nowT >= T.nextUiSync or nowT < T.nextUiSync - 2.0 then
T.nextUiSync = nowT + 0.35
if menuUi and menuUi.refreshEquipStatus then pcall(menuUi.refreshEquipStatus) end
end
end
function T.pulse(nowArg)
pcall(pulseInner, nowArg)
end
return T
end
local function _z03(isActiveFn)
local _curveLut = {0x5f,0xc7,0x45,0xef,0xfa,0x4a,0x05,0xa8}
local M = {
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
camUx = 1, camUz = 0, camVx = 0, camVz = 1, camDet = 1,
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
local EDRAS_HERO_IDS = { [595] = true, [798] = true }
local EDRAS_GOD_FORM_SKILL_ID = 59542
local HERO_RANGE_SQ = 8.5 * 8.5
local ENGAGE_RANGE_SQ = 8.5 * 8.5
local MOB_RANGE_SQ = 8.5 * 8.5
local AA_RANGE_SQ = 8.5 * 8.5
local MELEE_RANGE_SQ = 3.0 * 3.0
local TAP_BRIDGE_SEC        = 0.650
local ACTIVE_COMBAT_MAX_SEC = 1.500
local RELEASE_MIN_SEC       = 0.040
local S2_CHARGE_CANCEL_SEC  = 0.168
local S2_MAX_TIMEOUT_SEC    = 0.360
local S2_HOLD_MIN_SEC       = 0.145
local S2_HOLD_MAX_SEC       = 0.205
local S2_HOLD_STEP_DOWN     = 0.010
local S2_HOLD_STEP_UP       = 0.015
local BULLET_SKEW_SEC       = 0.031
local CONFIRM_TIMEOUT_SEC   = 0.200
local FAILED_CAST_BACKOFF   = 0.250
local POST_S2_AA_CAP_SEC    = 0.065
local AA_KICK_INTERVAL_SEC  = 0.045
local S3_FAST_S1_WINDOW_SEC = 1.199
local CD_DROP_HIT_MS        = 600
local SIDESTEP_RAD          = 1.0472
local SIDESTEP_WOBBLE_RAD   = 0.05236
local SIDESTEP_C1_TRIG_SEC  = 0.220
local SIDESTEP_C2_TRIG_SEC  = 0.250
local SIDESTEP_MAX_SEC      = 0.080
local AA_HOLD_OTHER_SEC     = 0.120
local AA_HOLD_S2_BASE_SEC   = 0.185
local AA_HOLD_S2_MIN_SEC    = 0.045
local AA_HOLD_S2_MELEE_MIN  = 0.055
local AA_WAIT_FAILSAFE_SEC  = 0.260
local function fast(obj, key)
if obj == nil then return nil end
return obj[key]
end
local function safe(obj, key)
if obj == nil then return nil end
local ok, v = pcall(fast, obj, key)
return ok and v or nil
end
local function safeCall(fn, ...)
if type(fn) ~= 'function' and type(fn) ~= 'userdata' then return nil end
local ok, v = pcall(fn, ...)
return ok and v or nil
end
local function tryTypeof(csObj)
if csObj == nil then return nil end
local ok, t = pcall(typeof, csObj)
if ok and t ~= nil then return t end
return nil
end
local function unwrapHandle(h)
if h == nil then return nil end
local hv = safe(h, 'HasValue')
if hv == false then return nil end
local inner = safe(h, 'handle')
if inner ~= nil then return inner end
return h
end
local function readCrypticInt(v)
if v == nil then return nil end
local n = tonumber(v)
if n ~= nil and n == n then return n end
local ok, ti = pcall(function() return v:ToInt() end)
if ok then
local tn = tonumber(ti)
if tn ~= nil and tn == tn then return tn end
end
local s = tonumber(tostring(v))
if s ~= nil and s == s then return s end
return nil
end
local function slotEnumToInt(slotVal)
if slotVal == nil then return -1 end
if M.slotEnum then
if slotVal == M.slotEnum[0] then return 0 end
if slotVal == M.slotEnum[1] then return 1 end
if slotVal == M.slotEnum[2] then return 2 end
if slotVal == M.slotEnum[13] then return 13 end
if slotVal == M.slotEnum[17] then return 17 end
end
local n = tonumber(slotVal)
if n ~= nil then return n end
local s = tostring(slotVal)
if s:find('SLOT_SKILL_0', 1, true) then return 0 end
if s:find('SLOT_SKILL_EX3', 1, true) then return 13 end
if s:find('SLOT_SKILL_1', 1, true) then return 1 end
if s:find('SLOT_SKILL_2', 1, true) then return 2 end
if s:find('SLOT_SKILL_3', 1, true) then return 3 end
if s:find('SLOT_SKILL_VALID', 1, true) then return 17 end
return -1
end
local function enumFlags(val)
local bf = safe(safe(safe(CS, 'System'), 'Reflection'), 'BindingFlags')
if bf then
local ok, res = pcall(function() return CS.System.Enum.ToObject(typeof(bf), val) end)
if ok and res ~= nil then return res end
end
return val
end
local function findMethod(t, name, paramCount, isStatic)
if not t then return nil end
local mask = isStatic and 56 or 52
local ok, arr = pcall(function() return t:GetMethods(enumFlags(mask)) end)
if not ok or not arr then
ok, arr = pcall(function() return t:GetMethods() end)
end
if not ok or not arr then return nil end
local len = tonumber(safe(arr, 'Length')) or 0
for i = 0, len - 1 do
local m = arr[i]
if m and safe(m, 'Name') == name then
if paramCount == nil then return m end
local okP, ps = pcall(function() return m:GetParameters() end)
local pLen = (okP and ps and tonumber(safe(ps, 'Length'))) or -1
if pLen == paramCount then return m end
end
end
return nil
end
local function findField(t, name, isStatic)
if not t then return nil end
local mask = isStatic and 56 or 52
local ok, f = pcall(function() return t:GetField(name, enumFlags(mask)) end)
if ok and f ~= nil then return f end
ok, f = pcall(function() return t:GetField(name) end)
if ok and f ~= nil then return f end
return nil
end
local function findProp(t, name, isStatic)
if not t then return nil end
local mask = isStatic and 56 or 52
local ok, p = pcall(function() return t:GetProperty(name, enumFlags(mask)) end)
if ok and p ~= nil then return p end
ok, p = pcall(function() return t:GetProperty(name) end)
if ok and p ~= nil then return p end
return nil
end
local function buildSlotEnumMap(t)
return {
[0]  = CS.System.Enum.ToObject(t, 0),
[1]  = CS.System.Enum.ToObject(t, 1),
[2]  = CS.System.Enum.ToObject(t, 2),
[13] = CS.System.Enum.ToObject(t, 13),
[17] = CS.System.Enum.ToObject(t, 17),
}
end
local function ensureSlotEnums()
if M.slotEnum then return M.slotEnum end
local t = nil
local ok1, e = pcall(function() return CS.Assets.Scripts.GameLogic.SkillSlotType end)
if ok1 and e then t = tryTypeof(e) end
if not t then
local ok2, e2 = pcall(function() return CS.NucleusDrive.Logic.SkillSlotType end)
if ok2 and e2 then t = tryTypeof(e2) end
end
if not t then
t = safeCall(function() return CS.System.Type.GetType('Assets.Scripts.GameLogic.SkillSlotType, Assembly-CSharp') end)
or safeCall(function() return CS.System.Type.GetType('NucleusDrive.Logic.SkillSlotType, Assembly-CSharp') end)
end
if not t then return nil end
M.slotEnumType = t
local ok3, map = pcall(buildSlotEnumMap, t)
if ok3 and map then M.slotEnum = map end
return M.slotEnum
end
local function ensureReflection(btnMgr, sampleSlot)
if M.ref and M.ref.ready then return M.ref end
if not btnMgr then return nil end
local ok = pcall(function()
local objType = typeof(CS.System.Object)
local R = {
defaultFlags = enumFlags(0),
args0 = CS.System.Array.CreateInstance(objType, 0),
args1 = CS.System.Array.CreateInstance(objType, 1),
args2 = CS.System.Array.CreateInstance(objType, 2),
args2Start = CS.System.Array.CreateInstance(objType, 2),
}
R.args2Start:SetValue(nil, 0)
local bt = btnMgr:GetType()
R.cancelCharge    = findMethod(bt, 'CancleChargeSkill', 1, false) or findMethod(bt, 'CancelChargeSkill', 1, false)
R.startCharge     = findMethod(bt, 'StartChargeSkill', 2, false)
R.setCharging     = findMethod(bt, 'set_IsCharging', 1, false)
R.sendAttack      = findMethod(bt, 'SendUseCommonAttack', 2, false)
R.curSlotFld      = findField(bt, 'm_currentSkillSlotType', false)
R.chargingSlotFld = findField(bt, 'm_chargingSkillSlot', false)
if not M.slotEnum and R.cancelCharge then
local okP, ps = pcall(function() return R.cancelCharge:GetParameters() end)
if okP and ps and (tonumber(safe(ps, 'Length')) or 0) >= 1 then
local pt = safe(ps[0], 'ParameterType')
if pt then
M.slotEnumType = pt
M.slotEnum = buildSlotEnumMap(pt)
end
end
end
if not M.slotEnum then ensureSlotEnums() end
if sampleSlot then
local st = sampleSlot:GetType()
R.sendUseSkill  = findMethod(st, 'SendRequestUseSkill', 0, false)
R.chargingSkill = findMethod(st, 'ChargingSkill', 1, false)
end
R.ready = (R.cancelCharge ~= nil) and (R.sendUseSkill ~= nil) and (M.slotEnum ~= nil)
M.ref = R
end)
return (ok and M.ref and M.ref.ready) and M.ref or nil
end
local function ensureBulletRef(bWrap)
if M.bulletRef then return M.bulletRef end
if not bWrap then return nil end
local ok, br = pcall(function()
local bt = bWrap:GetType()
if not bt then return nil end
return {
ownerFld = findField(bt, 'm_bulletOwner', false),
skillFld = findField(bt, 'm_bulletSkill', false),
getSkillMeth = findMethod(bt, 'GetBulletSkill', 0, false),
}
end)
if ok and br and (br.ownerFld or br.skillFld or br.getSkillMeth) then
M.bulletRef = br
return br
end
return nil
end
local function ensureLSkillRef(lSkill)
if M.lSkillRef ~= nil then return M.lSkillRef end
if not lSkill then return nil end
local ok, lr = pcall(function()
local lt = lSkill:GetType()
if not lt then return false end
local ctxFld = findField(lt, 'chargeSkillContext', false)
local ct = ctxFld and safe(ctxFld, 'FieldType') or nil
return {
ctxFld = ctxFld,
isChgFld = ct and findField(ct, 'isCharging', false) or nil,
timeFld = ct and findField(ct, 'chargingTime', false) or nil,
slotFld = ct and findField(ct, 'skillSlot', false) or nil,
}
end)
M.lSkillRef = (ok and lr) or false
return M.lSkillRef
end
local function invoke0(m, inst)
local R = M.ref
if not R or not m or inst == nil then return nil end
return m:Invoke(inst, R.defaultFlags, nil, R.args0, nil)
end
local function invoke1(m, inst, a1)
local R = M.ref
if not R or not m or inst == nil then return nil end
R.args1:SetValue(a1, 0)
return m:Invoke(inst, R.defaultFlags, nil, R.args1, nil)
end
local function invoke2(m, inst, a1, a2)
local R = M.ref
if not R or not m or inst == nil then return nil end
R.args2:SetValue(a1, 0)
R.args2:SetValue(a2, 1)
return m:Invoke(inst, R.defaultFlags, nil, R.args2, nil)
end
local function _z48()
local gl = safe(safe(safe(CS, 'Assets'), 'Scripts'), 'GameLogic')
local giCls = gl and safe(gl, 'GameInput') or nil
if giCls and tryTypeof(giCls) then
local inst = safe(giCls, 'instance')
if inst ~= nil then return inst end
local getInst = safe(giCls, 'GetInstance')
if getInst ~= nil then
inst = safeCall(getInst)
if inst ~= nil then return inst end
end
end
local gt = M.giType
if not gt then
gt = (giCls and tryTypeof(giCls))
or safeCall(function() return CS.System.Type.GetType('Assets.Scripts.GameLogic.GameInput, Assembly-CSharp') end)
M.giType = gt
end
if not gt then return nil end
local ok, inst = pcall(function()
local p = findProp(gt, 'instance', true) or findProp(gt, 'Instance', true)
if p then
local v = p:GetValue(nil, nil)
if v ~= nil then return v end
end
local m = findMethod(gt, 'GetInstance', 0, true) or findMethod(gt, 'get_instance', 0, true)
if m then
local v = m:Invoke(nil, nil)
if v ~= nil then return v end
end
return nil
end)
return (ok and inst) or nil
end
local function resolveJoystick()
if M.joyScript ~= nil then return M.joyScript end
local ff = M.fightForm
if not ff then return nil end
local ok, joy = pcall(function() return ff:GetJoystick() end)
if ok and joy ~= nil then M.joyScript = joy; return joy end
if M.ffJoyFld == nil then
local okF, f = pcall(function() return findField(ff:GetType(), '_joystick', false) end)
M.ffJoyFld = (okF and f) or false
end
if M.ffJoyFld then
local okV, jv = pcall(function() return M.ffJoyFld:GetValue(ff) end)
if okV and jv ~= nil then M.joyScript = jv; return jv end
end
return nil
end
local function isPlayerMovingManually(gi)
local joy = resolveJoystick()
if joy ~= nil then
if M.joyRef == nil then
local okJ, jr = pcall(function()
local jt = joy:GetType()
if not jt then return false end
return {
ptrFld = findField(jt, 'm_curPointerId', false),
axisFld = findField(jt, 'm_axis', false),
}
end)
M.joyRef = (okJ and jr) or false
end
local jr = M.joyRef
local okA, ax = pcall(function() return joy:GetAxis() end)
if (not okA or ax == nil) and jr and jr.axisFld then
okA, ax = pcall(function() return jr.axisFld:GetValue(joy) end)
end
if okA and ax ~= nil then
local x = tonumber(safe(ax, 'x')) or 0
local y = tonumber(safe(ax, 'y')) or 0
if (x * x + y * y) > 0.0025 then return true end
end
if jr and jr.ptrFld then
local okP, pv = pcall(function() return jr.ptrFld:GetValue(joy) end)
if okP and pv ~= nil then
if type(pv) == 'number' then return true end
if safe(pv, 'HasValue') == true then return true end
end
end
return false
end
if M.sidestepActive or ((M.lastTickNow or 0) - (M.sidestepStopAt or 0)) < 0.30 then
return false
end
if not gi then return false end
local mv = safe(gi, 'MoveInput')
if mv == nil then return false end
local mx = tonumber(safe(mv, 'x')) or 0
local mz = tonumber(safe(mv, 'z')) or 0
return (mx * mx + mz * mz) > 100
end
local function sendSidestepMove(gi, worldDirX, worldDirZ, pulseIdx, now)
if not gi then return false end
if (now - M.camBasisAt) >= 0.5 or M.camBasisAt <= 0 then
local okB = pcall(function()
local v0 = CS.UnityEngine.Vector2(0, 0)
local vx = CS.UnityEngine.Vector2(1, 0)
local vy = CS.UnityEngine.Vector2(0, 1)
local bx = gi:CalcDirectionByTouchPosition(v0, vx)
local by = gi:CalcDirectionByTouchPosition(v0, vy)
local ux, uz = tonumber(bx.x) or 0, tonumber(bx.z) or 0
local wx, wz = tonumber(by.x) or 0, tonumber(by.z) or 0
local det = ux * wz - uz * wx
if math.abs(det) > 1e-3 then
M.camUx, M.camUz, M.camVx, M.camVz, M.camDet = ux, uz, wx, wz, det
M.camBasisAt = now
end
end)
if not okB and M.camBasisAt <= 0 then return false end
end
local det = M.camDet
if math.abs(det) <= 1e-3 then return false end
local atan2Fn = math.atan2 or math.atan
local wobble = ((pulseIdx % 2) == 1) and SIDESTEP_WOBBLE_RAD or -SIDESTEP_WOBBLE_RAD
local ang = atan2Fn(worldDirZ, worldDirX) + wobble
local rx, rz = math.cos(ang), math.sin(ang)
local sx = (rx * M.camVz - rz * M.camVx) / det
local sy = (M.camUx * rz - M.camUz * rx) / det
local mag = math.sqrt(sx * sx + sy * sy)
if mag < 1e-6 or mag ~= mag then return false end
sx, sy = sx / mag, sy / mag
return pcall(function()
gi:SendMoveDirection(CS.UnityEngine.Vector2(0, 0), CS.UnityEngine.Vector2(sx, sy))
end)
end
local function _z79(gi, manualMove)
if not M.sidestepActive then return end
M.sidestepActive = false
M.sidestepSlot = 0
M.sidestepStopAt = M.lastTickNow or 0
if gi and not manualMove then
pcall(function() gi:SendStopMove(nil, true) end)
end
end
local function _z78(gi, slotId, myX, myZ, tx, tz, now)
if not gi or not myX or not tx then return false end
local dx, dz = tx - myX, tz - myZ
local dist = math.sqrt(dx * dx + dz * dz)
if dist < 0.30 then return false end
local atan2Fn = math.atan2 or math.atan
local baseAng = atan2Fn(dz, dx)
M.sidestepSign = not M.sidestepSign
local ang = baseAng + (M.sidestepSign and SIDESTEP_RAD or -SIDESTEP_RAD)
local wx, wz = math.cos(ang), math.sin(ang)
if sendSidestepMove(gi, wx, wz, 0, now) then
M.sidestepActive = true
M.sidestepDoneForSkill = true
M.sidestepSlot = slotId
M.sidestepStartAt = now
M.sidestepPulse = 1
M.sidestepDirX = wx
M.sidestepDirZ = wz
return true
end
return false
end
local function _z3e(now)
local vd = rawget(_G, _S[30])
local obs = vd and vd.enemySkills
if obs and obs.api and obs.api.logic then
local ok, w = pcall(obs.api.logic, now)
