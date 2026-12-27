bugIconTxt.fontStyle = E.FontStyle.Bold
local bugTitle = label(bugCard, 'Title', 'BUG TẦM SKILL — 27 TƯỚNG (+0.3→1.0m)', -58, 9, 360, 18, 12, pearl)
bugTitle.fontStyle = E.FontStyle.Bold
local bugStatusLbl = label(bugCard, 'Status', '●  Tắt mặc định • Đẩy nhẹ tầm kéo mép ngoài (cân nhắc khi leo rank cao)', -58, -10, 368, 16, 9, silver)
local bugToggleBtn = node(bugCard, 'BugSkillToggle', 208, 0, 152, 30)
local _, bugToggleBg = button(bugToggleBtn, tileOff, function()
lwsExt.bugSkill = (lwsExt.bugSkill == 0) and 1 or 0
if lwsExt.bugSkill == 0 and lwsExt.meoBugSkill then
lwsExt.meoBugSkill.reset()
end
_z0e()
if refreshAimTabUI then refreshAimTabUI() end
end, sp.pill)
local bugToggleTxt = label(bugToggleBtn, 'Lbl', 'BUG SKILL: TẮT', 0, 0, 146, 24, 11, pearl, E.TextAnchor.MiddleCenter)
bugToggleTxt.fontStyle = E.FontStyle.Bold
label(tabAim, 'AimFooterLeft', '●  Bấm icon [AIM], [EDR] hoặc [FLO] trên màn hình để bật/tắt nhanh trong combat', -100, -198, 390, 18, 11, silver)
local aimHideBtn = node(tabAim, 'AimHideBtn', 226, -198, 136, 24)
button(aimHideBtn, goldSoft, togglePanel, sp.pill)
local aimHideTxt = label(aimHideBtn, 'Txt', 'Thu gọn Menu  ▲', 0, 0, 130, 22, 11, gold, E.TextAnchor.MiddleCenter)
aimHideTxt.fontStyle = E.FontStyle.Bold
refreshAimTabUI = function()
pcall(function()
local aimMaster = (featState.aim ~= 0)
local aimOn = (aimMaster and featState.aimLive ~= 0)
aimMasterBg.color = aimOn and gold or (aimMaster and C(.14, .64, .92, .42) or tileOff)
aimMasterTxt.color = aimOn and darkInk or pearl
aimMasterTxt.text = aimOn and 'AIM: ĐANG BẬT' or (aimMaster and 'AIM: TẠM TẮT' or 'AIM: TẮT')
local nsOn = (featState.aimNoSight ~= 0)
aimNoSightBg.color = nsOn and gold or tileOff
aimNoSightTxt.color = nsOn and darkInk or pearl
aimNoSightTxt.text = nsOn and 'Aim Bụi: BẬT' or 'Aim Bụi: TẮT'
local p = AIM_HERO_PRESETS[lastAimHeroId] or AIM_DEFAULT_PRESET
local _, leadName = _z20()
local dmVal = _z21()
local drawName = (aimDrawBtns[dmVal] and aimDrawBtns[dmVal].name) or 'Khi dùng chiêu'
aimHeroBadge.text = 'Preset: ' .. p.name .. ' • ' .. leadName .. ' • Đường kẻ: ' .. drawName
local curMode = featState.aimTargetMode or 3
for id, btn in pairs(aimModeBtns) do
local act = (id == curMode)
btn.bg.color = act and gold or tileOff
btn.txt.color = act and darkInk or pearl
if act then modeDescLbl.text = btn.desc end
end
for id, btn in pairs(aimDrawBtns) do
local act = (id == dmVal)
btn.bg.color = act and gold or tileOff
btn.txt.color = act and darkInk or pearl
end
local curLead = featState.aimLeadMode
if curLead ~= 0 and curLead ~= 1 and curLead ~= 2 then curLead = 1 end
for id, btn in pairs(aimLeadBtns) do
local act = (id == curLead)
btn.bg.color = act and gold or tileOff
btn.txt.color = act and darkInk or pearl
end
local edrMaster = (featState.edras ~= 0)
local edrOn = (edrMaster and featState.edrasLive ~= 0)
edrToggleBg.color = edrOn and gold or (edrMaster and C(.66, .26, .92, .42) or tileOff)
edrToggleTxt.color = edrOn and darkInk or pearl
edrToggleTxt.text = edrOn and 'BẬT' or (edrMaster and 'TẠM TẮT' or 'TẮT')
edrIconImg.color = edrOn and goldSoft or C(.18, .19, .23, 1)
edrIconTxt.color = edrOn and gold or silver
edrStatusLbl.text = edrOn and 'Đang bật • Nút nổi [EDR]' or 'Combo hủy chiêu (0% FPS)'
local floMaster = (lwsExt.floV1 ~= 0)
local floOn = (floMaster and lwsExt.floLive ~= 0)
floToggleBg.color = floOn and gold or (floMaster and C(.94, .26, .48, .42) or tileOff)
floToggleTxt.color = floOn and darkInk or pearl
floToggleTxt.text = floOn and 'BẬT' or (floMaster and 'TẠM TẮT' or 'TẮT')
floIconImg.color = floOn and goldSoft or C(.18, .19, .23, 1)
floIconTxt.color = floOn and gold or silver
local floSt = (lwsExt.meoFlo and lwsExt.meoFlo.status) or 'Đang bật • [FLO]'
floStatusLbl.text = floOn and tostring(floSt) or 'C2+ĐT • Tay tung C1 & lướt hoa'
local bugOn = (lwsExt.bugSkill ~= 0)
bugToggleBg.color = bugOn and gold or tileOff
bugToggleTxt.color = bugOn and darkInk or pearl
bugToggleTxt.text = bugOn and 'BUG SKILL: BẬT' or 'BUG SKILL: TẮT'
bugIconImg.color = bugOn and goldSoft or C(.18, .19, .23, 1)
bugIconTxt.color = bugOn and gold or silver
local bst = (lwsExt.meoBugSkill and lwsExt.meoBugSkill.status) or (bugOn and 'Sẵn sàng (27 tướng)' or 'Đang tắt')
bugStatusLbl.text = '●  ' .. tostring(bst) .. ' • Tự khôi phục tầm gốc khi tắt'
end)
end
end)
pcall(function()
local eqTop = node(tabEquip, 'EqTopBar', 0, 102, 594, 42)
image(eqTop, velvetCard, false, sp.tile)
local eqMasterBtn = node(eqTop, 'EqMaster', -216, 0, 148, 30)
local _, eqMasterBg = button(eqMasterBtn, tileOff, function()
featState.quickEquip = (featState.quickEquip == 0) and 1 or 0
if featState.quickEquip ~= 0 then
featState.bdLive = 1
pcall(function() E.PlayerPrefs.SetInt(bdLivePref, 1) end)
end
_z0e()
if refreshEquipUI then refreshEquipUI() end
end, sp.pill)
local eqMasterTxt = label(eqMasterBtn, 'Lbl', 'BÁN ĐỒ: TẮT', 0, 0, 142, 26, 11, pearl, E.TextAnchor.MiddleCenter)
eqMasterTxt.fontStyle = E.FontStyle.Bold
local eqTurboBtn = node(eqTop, 'EqTurbo', -72, 0, 128, 28)
local _, eqTurboBg = button(eqTurboBtn, gold, function()
featState.bdTurbo = (featState.bdTurbo == 0) and 1 or 0
pcall(function()
E.PlayerPrefs.SetInt(bdTurboPref, featState.bdTurbo)
E.PlayerPrefs.Save()
end)
if refreshEquipUI then refreshEquipUI() end
end, sp.pill)
local eqTurboTxt = label(eqTurboBtn, 'Lbl', '⚡ SIÊU NHANH', 0, 0, 122, 24, 11, darkInk, E.TextAnchor.MiddleCenter)
eqTurboTxt.fontStyle = E.FontStyle.Bold
local eqAllBtn = node(eqTop, 'EqSelAll', 42, 0, 78, 28)
button(eqAllBtn, goldSoft, function()
qeSelectAll(true)
if refreshEquipUI then refreshEquipUI() end
end, sp.pill)
local eqAllTxt = label(eqAllBtn, 'Lbl', 'Chọn tất', 0, 0, 74, 24, 10, gold, E.TextAnchor.MiddleCenter)
eqAllTxt.fontStyle = E.FontStyle.Bold
local eqNoneBtn = node(eqTop, 'EqSelNone', 126, 0, 74, 28)
button(eqNoneBtn, tileOff, function()
qeSelectAll(false)
if refreshEquipUI then refreshEquipUI() end
end, sp.pill)
local eqNoneTxt = label(eqNoneBtn, 'Lbl', 'Bỏ tất', 0, 0, 70, 24, 10, silver, E.TextAnchor.MiddleCenter)
eqNoneTxt.fontStyle = E.FontStyle.Bold
local eqStatusTxt = label(eqTop, 'EqStatus', '11 món', 230, 0, 124, 26, 10, silver, E.TextAnchor.MiddleRight)
refreshEquipStatus = function()
if not tabEquip or not tabEquip.activeInHierarchy then return end
local selC = #qeSelectedOrder()
local q = _z29()
local liveOn = _z5f()
local qSt = (q and type(q.status) == 'string' and q.status ~= '') and q.status or (liveOn and 'Sẵn sàng' or 'Đang tắt')
eqStatusTxt.text = tostring(selC) .. '/11 • ' .. qSt
end
eqStatusTxt.resizeTextForBestFit = true
eqStatusTxt.resizeTextMinSize, eqStatusTxt.resizeTextMaxSize = 8, 10
local eqSlots = {}
local eqCurrentOrder = {}
for slotIdx = 1, 11 do
local col = (slotIdx - 1) % 2
local row = math.floor((slotIdx - 1) / 2)
local cx = (col == 0) and -152 or 152
local cy = 62 - row * 31
local rowNode = node(tabEquip, 'EqSlot_' .. slotIdx, cx, cy, 290, 27)
local _, rowBg = button(rowNode, tileOff, function()
local k = eqCurrentOrder[slotIdx]
if not k then return end
_z28(k, not _z61(k))
if refreshEquipUI then refreshEquipUI() end
end, sp.tile)
local rankLbl = label(rowNode, 'Rk', '#' .. slotIdx, -126, 0, 26, 22, 10, gold, E.TextAnchor.MiddleCenter)
rankLbl.fontStyle = E.FontStyle.Bold
local nameLbl = label(rowNode, 'Nm', '—', -16, 0, 184, 22, 11, pearl, E.TextAnchor.MiddleLeft)
nameLbl.fontStyle = E.FontStyle.Bold
nameLbl.resizeTextForBestFit = true
nameLbl.resizeTextMinSize, nameLbl.resizeTextMaxSize = 9, 11
local chkLbl = label(rowNode, 'Ck', '✓', 92, 0, 24, 22, 12, gold, E.TextAnchor.MiddleCenter)
chkLbl.fontStyle = E.FontStyle.Bold
local upBtn = node(rowNode, 'Up', 124, 0, 28, 21)
local _, upBg = button(upBtn, goldSoft, function()
local k = eqCurrentOrder[slotIdx]
if not k then return end
_z60(k)
if refreshEquipUI then refreshEquipUI() end
end, sp.pill)
local upTxt = label(upBtn, 'Lbl', '↑', 0, 0, 24, 20, 12, gold, E.TextAnchor.MiddleCenter)
upTxt.fontStyle = E.FontStyle.Bold
eqSlots[slotIdx] = { bg = rowBg, rank = rankLbl, name = nameLbl, chk = chkLbl, upBg = upBg, upTxt = upTxt }
end
local eqTipSlot = node(tabEquip, 'EqSlot_Tip', 152, 62 - 5 * 31, 290, 27)
image(eqTipSlot, velvetCard, false, sp.tile)
label(eqTipSlot, 'Tip', 'Siêu Nhanh: bán Giáp ngay lúc hồi sinh • 60Hz burst', 0, 0, 278, 22, 9, silver, E.TextAnchor.MiddleCenter)
local eqAutoBar = node(tabEquip, 'EqAutoBar', 0, -148, 594, 56)
image(eqAutoBar, velvetCard, false, sp.tile)
local autoWidgets = {}
local autoDefs = {
{ key = 'orb',  title = 'Quả cầu băng sương', x = -148 },
{ key = 'rock', title = 'Thuẫn nham thạch',   x =  148 },
}
for _, ad in ipairs(autoDefs) do
local box = node(eqAutoBar, 'Auto_' .. ad.key, ad.x, 0, 286, 44)
image(box, tileOff, false, sp.tile)
local tLbl = label(box, 'T', ad.title, -54, 10, 166, 18, 11, pearl, E.TextAnchor.MiddleLeft)
tLbl.fontStyle = E.FontStyle.Bold
local tgBtn = node(box, 'Tg', -88, -10, 96, 20)
local _, tgBg = button(tgBtn, switchOffTrk, function()
_z62(ad.key, not _z5a(ad.key))
if refreshEquipUI then refreshEquipUI() end
end, sp.pill)
local tgTxt = label(tgBtn, 'Lbl', 'Tự bật: OFF', 0, 0, 92, 18, 10, silver, E.TextAnchor.MiddleCenter)
tgTxt.fontStyle = E.FontStyle.Bold
local mBtn = node(box, 'Minus', 42, 0, 26, 26)
button(mBtn, goldSoft, function()
_z64(ad.key, -5)
if refreshEquipUI then refreshEquipUI() end
end, sp.circle)
local mTxt = label(mBtn, 'L', '-', 0, 0, 24, 24, 15, gold, E.TextAnchor.MiddleCenter)
mTxt.fontStyle = E.FontStyle.Bold
local pctLbl = label(box, 'Pct', '25%', 82, 0, 48, 24, 12, gold, E.TextAnchor.MiddleCenter)
pctLbl.fontStyle = E.FontStyle.Bold
local pBtn = node(box, 'Plus', 122, 0, 26, 26)
button(pBtn, goldSoft, function()
_z64(ad.key, 5)
if refreshEquipUI then refreshEquipUI() end
end, sp.circle)
local pTxt = label(pBtn, 'L', '+', 0, 0, 24, 24, 15, gold, E.TextAnchor.MiddleCenter)
pTxt.fontStyle = E.FontStyle.Bold
autoWidgets[ad.key] = { tgBg = tgBg, tgTxt = tgTxt, pct = pctLbl }
end
label(tabEquip, 'EqFooterLeft', '●  Bấm nút tròn [BD] trên màn hình để bật/tắt nhanh Auto Bán Đồ', -100, -198, 390, 18, 11, silver)
local eqHideBtn = node(tabEquip, 'EqHideBtn', 226, -198, 136, 24)
button(eqHideBtn, goldSoft, togglePanel, sp.pill)
local eqHideTxt = label(eqHideBtn, 'Txt', 'Thu gọn Menu  ▲', 0, 0, 130, 22, 11, gold, E.TextAnchor.MiddleCenter)
eqHideTxt.fontStyle = E.FontStyle.Bold
refreshEquipUI = function()
pcall(function()
local masterOn = (featState.quickEquip ~= 0)
local liveOn = (masterOn and featState.bdLive ~= 0)
eqMasterBg.color = liveOn and gold or (masterOn and C(.76, .58, .18, .45) or tileOff)
eqMasterTxt.color = liveOn and darkInk or pearl
eqMasterTxt.text = liveOn and 'BÁN ĐỒ: BẬT' or (masterOn and 'BÁN ĐỒ: TẠM TẮT' or 'BÁN ĐỒ: TẮT')
local turboOn = (featState.bdTurbo ~= 0)
eqTurboBg.color = turboOn and gold or tileOff
eqTurboTxt.color = turboOn and darkInk or silver
eqTurboTxt.text = turboOn and '⚡ SIÊU NHANH' or 'Chờ hiệu ứng'
eqCurrentOrder = qeAllOrder()
local selCount = 0
for i = 1, 11 do
local k = eqCurrentOrder[i]
local sl = eqSlots[i]
if k and sl then
local on = _z61(k)
if on then selCount = selCount + 1 end
sl.bg.color = on and C(.27, .22, .11, 1) or C(.105, .110, .135, 1)
sl.rank.text = on and ('#' .. tostring(selCount)) or '—'
sl.rank.color = on and gold or C(.46, .48, .54, 1)
sl.name.text = QE_NAMES[k] or k
sl.name.color = on and pearl or C(.54, .57, .64, 1)
sl.chk.text = on and '✓' or '○'
sl.chk.color = on and gold or C(.46, .48, .54, 1)
sl.upBg.color = (i == 1) and C(.16, .17, .21, .75) or goldSoft
sl.upTxt.color = (i == 1) and silver or gold
end
end
local q = _z29()
local qSt = (q and type(q.status) == 'string' and q.status ~= '') and q.status or (liveOn and 'Sẵn sàng' or 'Đang tắt')
eqStatusTxt.text = tostring(selCount) .. '/11 • ' .. qSt
for _, ad in ipairs(autoDefs) do
local aw = autoWidgets[ad.key]
local aOn = _z5a(ad.key)
local thr = _z5b(ad.key)
aw.tgBg.color = aOn and gold or switchOffTrk
aw.tgTxt.color = aOn and darkInk or silver
aw.tgTxt.text = aOn and 'Tự bật: ON' or 'Tự bật: OFF'
aw.pct.text = tostring(thr) .. '%'
end
end)
end
end)
pcall(function()
local ctTop = node(tabCheckTo, 'CheckToTopBar', 0, 100, 594, 46)
image(ctTop, velvetCard, false, sp.tile)
local ctTitle = label(ctTop, 'Title', '⚑  CHECK TỐ CÁO TRỰC TIẾP — LWS2K6', -116, 9, 344, 20, 12, pearl)
ctTitle.fontStyle = E.FontStyle.Bold
local ctSub = label(ctTop, 'Sub', 'Bấm Làm mới để đọc lịch sử tố cáo ngay trong game (0% FPS)', -116, -10, 344, 16, 10, gold)
local ctRefreshBtn = node(ctTop, 'RefreshBtn', 132, 0, 96, 28)
button(ctRefreshBtn, gold, function()
if meoCheckTo then pcall(meoCheckTo.refresh) end
if refreshCheckToUI then refreshCheckToUI() end
end, sp.pill)
local ctRefTxt = label(ctRefreshBtn, 'Lbl', 'Làm mới', 0, 0, 90, 24, 11, darkInk, E.TextAnchor.MiddleCenter)
ctRefTxt.fontStyle = E.FontStyle.Bold
local ctClearBtn = node(ctTop, 'ClearBtn', 236, 0, 96, 28)
button(ctClearBtn, C(.82, .20, .24, .92), function()
if meoCheckTo then pcall(meoCheckTo.clearAll) end
if refreshCheckToUI then refreshCheckToUI() end
end, sp.pill)
local ctClrTxt = label(ctClearBtn, 'Lbl', 'Xóa vé', 0, 0, 90, 24, 11, pearl, E.TextAnchor.MiddleCenter)
ctClrTxt.fontStyle = E.FontStyle.Bold
local ctRows = {}
for i = 1, 4 do
local ry = 44 - (i - 1) * 59
local rNode = node(tabCheckTo, 'CtRow_' .. i, 0, ry, 594, 54)
image(rNode, velvetCard, false, sp.tile)
local bar = node(rNode, 'Bar', -288, 0, 5, 36)
local barImg = image(bar, C(.86, .24, .28, 1), false, sp.pill)
local rReason = label(rNode, 'Reason', '', -64, 11, 424, 20, 11, pearl, E.TextAnchor.MiddleLeft)
rReason.fontStyle = E.FontStyle.Bold
local rTime = label(rNode, 'Time', '', 218, 11, 134, 18, 10, gold, E.TextAnchor.MiddleRight)
local rMeta = label(rNode, 'Meta', '', 4, -11, 560, 18, 10, silver, E.TextAnchor.MiddleLeft)
rNode:SetActive(false)
ctRows[i] = { root = rNode, bar = barImg, reason = rReason, time = rTime, meta = rMeta }
end
local ctEmptyBox = node(tabCheckTo, 'CtEmptyBox', 0, -44, 594, 110)
image(ctEmptyBox, velvetCard, false, sp.tile)
local ctEmptyTxt = label(ctEmptyBox, 'Txt', '✓  Chưa ghi nhận vé tố cáo nào trong nhật ký tài khoản.\nVào sảnh hoặc mở hòm thư trong game rồi bấm "Làm mới" để đồng bộ — LWS2K6', 0, 0, 550, 74, 11, silver, E.TextAnchor.MiddleCenter)
local ctPrevBtn = node(tabCheckTo, 'PrevBtn', -246, -196, 86, 24)
local _, ctPrevBg = button(ctPrevBtn, tileOff, function()
if meoCheckTo and meoCheckTo.page > 1 then
meoCheckTo.page = meoCheckTo.page - 1
if refreshCheckToUI then refreshCheckToUI() end
end
end, sp.pill)
local ctPrevTxt = label(ctPrevBtn, 'Lbl', '◀ Trước', 0, 0, 82, 22, 10, pearl, E.TextAnchor.MiddleCenter)
ctPrevTxt.fontStyle = E.FontStyle.Bold
local ctPageLbl = label(tabCheckTo, 'PageLbl', 'Trang 1/1', -152, -196, 92, 24, 10, silver, E.TextAnchor.MiddleCenter)
local ctNextBtn = node(tabCheckTo, 'NextBtn', -58, -196, 86, 24)
local _, ctNextBg = button(ctNextBtn, tileOff, function()
if meoCheckTo then
local maxP = math.max(1, math.ceil(#meoCheckTo.tickets / meoCheckTo.pageSize))
if meoCheckTo.page < maxP then
meoCheckTo.page = meoCheckTo.page + 1
if refreshCheckToUI then refreshCheckToUI() end
end
end
end, sp.pill)
local ctNextTxt = label(ctNextBtn, 'Lbl', 'Sau ▶', 0, 0, 82, 22, 10, pearl, E.TextAnchor.MiddleCenter)
ctNextTxt.fontStyle = E.FontStyle.Bold
local ctHideBtn = node(tabCheckTo, 'CtHideBtn', 226, -196, 136, 24)
button(ctHideBtn, goldSoft, togglePanel, sp.pill)
local ctHideTxt = label(ctHideBtn, 'Txt', 'Thu gọn Menu  ▲', 0, 0, 130, 22, 11, gold, E.TextAnchor.MiddleCenter)
ctHideTxt.fontStyle = E.FontStyle.Bold
refreshCheckToUI = function()
pcall(function()
if not meoCheckTo then return end
ctSub.text = meoCheckTo.lastSummary or 'LWS2K6 Check Tố'
local list = meoCheckTo.tickets or {}
local total = #list
local ps = meoCheckTo.pageSize or 4
local maxP = math.max(1, math.ceil(total / ps))
if meoCheckTo.page > maxP then meoCheckTo.page = maxP end
if meoCheckTo.page < 1 then meoCheckTo.page = 1 end
ctPageLbl.text = 'Trang ' .. tostring(meoCheckTo.page) .. '/' .. tostring(maxP)
ctPrevBg.color = (meoCheckTo.page > 1) and goldSoft or tileOff
ctNextBg.color = (meoCheckTo.page < maxP) and goldSoft or tileOff
if total == 0 then
ctEmptyBox:SetActive(true)
for i = 1, 4 do ctRows[i].root:SetActive(false) end
return
end
ctEmptyBox:SetActive(false)
local startIdx = (meoCheckTo.page - 1) * ps
for i = 1, 4 do
local row = ctRows[i]
local t = list[startIdx + i]
if t then
row.root:SetActive(true)
row.reason.text = tostring(startIdx + i) .. '. ' .. tostring(t.reason or '')
row.time.text = tostring(t.timeText or '')
local accTag = (t.account and t.account ~= '') and (' • TK: ' .. tostring(t.account)) or ''
row.meta.text = tostring(t.state or '') .. ' • ' .. tostring(t.subtitle or '') .. accTag
local isSevere = (tostring(t.state or ''):find('Trừ uy tín', 1, true) ~= nil)
row.bar.color = isSevere and C(.88, .20, .24, 1) or gold
else
row.root:SetActive(false)
end
end
end)
end
end)
local scoutPanel = node(root, 'LWSScoutPanel', 0, 50, 1040, 396)
local border = C(.98, .82, .28, .45)
local surface = C(.055, .058, .072, .98)
local textLight = C(.985, .988, .995, 1)
local textMuted = C(.66, .70, .76, 1)
local winGreen = C(.22, .92, .56, 1)
local winGreenBg = C(.08, .24, .16, 1)
local loseRed = C(1.0, .42, .46, 1)
local loseRedBg = C(.28, .09, .11, 1)
local neutralBg = C(.14, .15, .19, 1)
local allyText, enemyText = C(.36, .74, 1.0, 1), C(1.0, .40, .44, 1)
local allyIdle, enemyIdle = C(.085, .115, .165, 1), C(.160, .090, .105, 1)
local allyReady, enemyReady = C(.115, .185, .285, 1), C(.250, .115, .135, 1)
image(scoutPanel, border, true, sp.card)
addShadow(scoutPanel, C(0, 0, 0, .23), 0, -5)
local scoutCard = node(scoutPanel, 'Card', 0, 0, 1034, 390)
image(scoutCard, surface, true, sp.card)
local header = node(scoutCard, 'Header', 0, 160, 1006, 52)
image(header, velvetCard, false, sp.tile)
local logo = node(header, 'Logo', -465, 0, 38, 38)
image(logo, goldSoft, false, sp.circle)
local logoText = label(logo, 'Diamond', '◈', 0, 0, 36, 36, 20,
gold, E.TextAnchor.MiddleCenter)
logoText.fontStyle = E.FontStyle.Bold
local title = label(header, 'Title', 'Mèo @lws2k6 x @ThankUYanYan', -260, 0, 356, 34, 16,
textLight, E.TextAnchor.MiddleLeft)
title.fontStyle = E.FontStyle.Bold
title.resizeTextForBestFit = true
title.resizeTextMinSize, title.resizeTextMaxSize = 12, 16
local statusPill = node(header, 'StatusPill', 165, 0, 386, 30)
local statusBg = image(statusPill, C(.09, .16, .28, 1), false, sp.pill)
local statusDot = node(statusPill, 'StatusDot', -176, 0, 8, 8)
local statusDotImg = image(statusDot, C(.36, .76, 1.0, 1), false, sp.circle)
local status = label(statusPill, 'Status', 'Đang chờ xác nhận trận', 8, 0, 352, 28, 12,
C(.78, .92, 1.0, 1), E.TextAnchor.MiddleCenter)
status.fontStyle = E.FontStyle.Bold
local function _z2c(msg, kind)
status.text = msg
if kind == 'disconnect' then
statusBg.color = C(.08, .24, .16, 1)
statusDotImg.color = C(.22, .92, .56, 1)
status.color = C(.74, 1.0, .86, 1)
elseif kind == 'confirm' then
statusBg.color = C(.09, .16, .28, 1)
statusDotImg.color = C(.36, .76, 1.0, 1)
status.color = C(.78, .92, 1.0, 1)
elseif kind == 'error' then
statusBg.color = C(.28, .09, .11, 1)
statusDotImg.color = C(1.0, .42, .46, 1)
status.color = C(1.0, .82, .84, 1)
else
statusBg.color = C(.14, .15, .19, 1)
statusDotImg.color = textMuted
status.color = textMuted
end
end
local teamX = {[1] = 257, [2] = -257}
local teamCards = {}
local rows = {{}, {}}
for side = 1, 2 do
local x = teamX[side]
local accent = side == 1 and enemyText or allyText
local headBox = node(scoutCard, 'TeamHeader_'..side, x, 108, 494, 42)
image(headBox, side == 1 and enemyIdle or allyIdle, false, sp.tile)
local stripe = node(headBox, 'Accent', -239, 0, 5, 30)
image(stripe, accent, false, sp.pill)
local teamName = label(headBox, 'TeamName', side == 1 and 'ĐỊCH' or 'ĐỒNG ĐỘI',
-168, 0, 128, 34, 15, accent)
teamName.fontStyle = E.FontStyle.Bold
local ready = label(headBox, 'ReadyCount', '0/5', -54, 7, 70, 21, 15,
accent, E.TextAnchor.MiddleCenter)
ready.fontStyle = E.FontStyle.Bold
label(headBox, 'ReadyCaption', 'SẴN SÀNG', -54, -10, 70, 13, 9,
textMuted, E.TextAnchor.MiddleCenter)
local eloAvg = label(headBox, 'EloAvg', '—', 48, 7, 112, 21, 15,
textLight, E.TextAnchor.MiddleCenter)
eloAvg.fontStyle = E.FontStyle.Bold
label(headBox, 'EloCaption', 'ELO TB', 48, -10, 112, 13, 9,
textMuted, E.TextAnchor.MiddleCenter)
local average = label(headBox, 'Average', '—', 176, 7, 128, 21, 15,
accent, E.TextAnchor.MiddleCenter)
average.fontStyle = E.FontStyle.Bold
label(headBox, 'AverageCaption', 'TB THẮNG', 176, -10, 128, 13, 9,
textMuted, E.TextAnchor.MiddleCenter)
local track = node(scoutCard, 'ProgressTrack_'..side, x, 84, 490, 4)
image(track, C(.16, .17, .22, 1), false, sp.pill)
local fill = node(track, 'ProgressFill', -243, 0, 0, 4)
fill.transform.pivot = V(0, .5)
fill.transform.anchoredPosition = V(-243, 0)
image(fill, accent, false, sp.pill)
teamCards[side] = {ready=ready, elo=eloAvg, average=average, progress=fill.transform}
local columns = {
{'✓', -231, 22}, {'NGƯỜI CHƠI', -156, 118}, {'HẠNG', -47, 88},
{'ELO', 27, 52}, {'% THẮNG', 92, 68}, {'GẦN ĐÂY', 186, 112}
}
for _, column in ipairs(columns) do
local heading = label(scoutCard, 'Column_'..side..'_'..column[1], column[1],
x + column[2], 72, column[3], 18, 10, textMuted,
(column[1] == 'NGƯỜI CHƠI')
and E.TextAnchor.MiddleLeft or E.TextAnchor.MiddleCenter)
heading.fontStyle = E.FontStyle.Bold
end
for index = 1, 5 do
local y = 46 - (index - 1) * 33
local cell = node(scoutCard, 'Row_'..side..'_'..index, x, y, 494, 29)
local bg = image(cell, side == 1 and enemyIdle or allyIdle, false, sp.tile)
local markNode = node(cell, 'ReadyBadge', -231, 0, 22, 22)
local markBg = image(markNode, C(.16, .17, .22, 1), false, sp.circle)
local mark = label(markNode, 'Ready', '○', 0, 0, 20, 20, 15,
textMuted, E.TextAnchor.MiddleCenter)
local name = label(cell, 'Name', 'Đang tải...', -156, 0, 118, 27, 11, accent)
name.fontStyle = E.FontStyle.Bold
name.resizeTextForBestFit = true
name.resizeTextMinSize, name.resizeTextMaxSize = 9, 11
local rankBox = node(cell, 'RankPill', -47, 0, 88, 22)
image(rankBox, C(.14, .15, .19, 1), false, sp.pill)
local rank = label(rankBox, 'Rank', '—', 0, 0, 84, 20, 10,
textLight, E.TextAnchor.MiddleCenter)
rank.resizeTextForBestFit = true
rank.resizeTextMinSize, rank.resizeTextMaxSize = 8, 10
local elo = label(cell, 'Elo', '—', 27, 0, 52, 27, 11,
textLight, E.TextAnchor.MiddleCenter)
elo.fontStyle = E.FontStyle.Bold
local winBox = node(cell, 'WinPill', 92, 0, 68, 22)
local winBg = image(winBox, C(.11, .12, .16, 1), false, sp.pill)
local win = label(winBox, 'Win', '—', 0, 0, 64, 21, 11,
accent, E.TextAnchor.MiddleCenter)
win.fontStyle = E.FontStyle.Bold
local recentBox = node(cell, 'RecentPill', 186, 0, 112, 22)
local recentBg = image(recentBox, neutralBg, false, sp.pill)
local recent = label(recentBox, 'Recent', '—', 0, 0, 108, 20, 10,
textMuted, E.TextAnchor.MiddleCenter)
recent.fontStyle = E.FontStyle.Bold
recent.resizeTextForBestFit = true
recent.resizeTextMinSize, recent.resizeTextMaxSize = 8, 10
rows[side][index] = {
bg=bg, markBg=markBg, mark=mark, name=name, rank=rank,
elo=elo, win=win, winBg=winBg, recent=recent, recentBg=recentBg
}
end
end
local lastKey, closedKey, liveKey = '', nil, nil
local nextPoll, reconnectAt, reconnectMethod, reconnectTarget = 0, nil, nil, nil
local menuWasVisible = false
local footerLine = node(scoutCard, 'FooterLine', 0, -114, 990, 1)
image(footerLine, C(.20, .22, .27, 1), false)
label(scoutCard, 'Legend', '✓ Đã sẵn sàng  •  ELO từ xếp hạng  •  % Thắng ưu tiên 20 trận gần đây (T=Thắng, B=Bại)',
0, -126, 990, 18, 10, textMuted, E.TextAnchor.MiddleCenter)
local cancelButton = node(scoutCard, 'CancelButton', 0, -160, 260, 38)
button(cancelButton, C(.80, .18, .22, 1), function()
if reconnectAt then _z2c('Đang chờ kết nối lại', 'disconnect'); return end
if not liveKey then _z2c('Màn xác nhận đã kết thúc', 'idle'); return end
local runtime, why = _z05()
if not runtime then _z2c('Không đọc được trận: '..tostring(why), 'error'); return end
local prepared, network, connector, method = pcall(function()
local net = N.NetworkModule.instance
local conn = net and net.lobbySvr
if not conn or conn.isLogined ~= true then return nil end
local reconnect = lwsReconnectMethod(conn)
if not reconnect or not net.CloseLobbyServerConnect then return nil end
return net, conn, reconnect
end)
if not prepared or not network or not connector or not method then
_z2c('Không tìm được hàm kết nối lại; chưa huỷ trận', 'error')
return
end
local acted, outcome = pcall(runtime.act, 'cancel', liveKey)
if not acted or outcome ~= 'cancel_requested' then
_z2c('Màn xác nhận đã đổi; chưa huỷ trận', 'error')
return
end
local closed, reason = pcall(function()
connector.isEverLogined = false
network:CloseLobbyServerConnect()
end)
if not closed then
pcall(function() connector.isEverLogined = true end)
_z2c('Không ngắt được kết nối: '..tostring(reason), 'error')
return
end
reconnectMethod, reconnectTarget = method, connector
reconnectAt = E.Time.realtimeSinceStartup + 10
liveKey = nil
_z2c('Đã ngắt lobby; chờ kết nối lại sau 10 giây', 'disconnect')
end, sp.pill)
local cTxt = label(cancelButton, 'Text', 'HUỶ / THOÁT TRẬN', 0, 0, 250, 36, 14,
C(1, 1, 1, 1), E.TextAnchor.MiddleCenter)
cTxt.fontStyle = E.FontStyle.Bold
local closeButton = node(header, 'Close', 465, 0, 34, 34)
button(closeButton, C(.16, .17, .22, 1), function()
closedKey = lastKey
scoutPanel:SetActive(false)
menuOuter:SetActive(menuWasVisible)
end, sp.circle)
label(closeButton, 'X', '×', 0, 0, 32, 32, 21, gold, E.TextAnchor.MiddleCenter)
scoutPanel:SetActive(false)
meoEspBoxes = _z01(function()
return state.session ~= nil and featState.hackMap ~= 0
end, lwsExt.getAimLineCfg)
lwsExt.syncEsp()
meoQeTurbo = _z02(function()
return state.session ~= nil and featState.bdTurbo ~= 0
end)
meoEdras = _z03(function()
return state.session ~= nil and featState.edras ~= 0 and featState.edrasLive ~= 0
end)
lwsExt.meoFlo = lwsExt.createFloV1Combo(function()
return state.session ~= nil and lwsExt.floV1 ~= 0 and lwsExt.floLive ~= 0
end)
lwsExt.meoBugSkill = _z3b(function()
return state.session ~= nil and lwsExt.bugSkill ~= 0
end, function()
return menuUi and menuUi.root, menuUi and menuUi.canvas
end)
rawset(_G, '__LWS_BUGSKILL', lwsExt.meoBugSkill)
rawset(_G, '__LWS_AIM_V532', {
presets = AIM_HERO_PRESETS,
getCfg = lwsExt.getAimLineCfg,
syncSlot = lwsExt.syncAimSlot,
setHero = function(h, s)
lastAimHeroId = h or 0
lwsExt.aimActiveSlot = s or 0
_z7d(lastAimHeroId, lwsExt.aimActiveSlot)
end,
})
meoCheckTo = _z04()
local function _z2b(now)
_z1e(now)
if reconnectAt and now >= reconnectAt then
local method, connector = reconnectMethod, reconnectTarget
reconnectAt, reconnectMethod, reconnectTarget = nil, nil, nil
local ok, reason = pcall(function()
connector.isEverLogined = true
lwsInvokeReconnect(method, connector)
end)
if not ok then _z2c('Kết nối lại lỗi: '..tostring(reason), 'error')
else _z2c('Đã gọi kết nối lại; kiểm tra trạng thái trong game', 'disconnect') end
end
if featState.ttsScout == 0 then
liveKey = nil
if scoutPanel.activeSelf and not reconnectAt then
scoutPanel:SetActive(false)
menuOuter:SetActive(menuWasVisible)
end
return
end
if now < nextPoll then return end
local kyS = CS and CS.Kyrios
local fwS = kyS and kyS.KyriosFramework
if fwS and fwS.IsRunning == true then
if scoutPanel.activeSelf and not reconnectAt then scoutPanel:SetActive(false) end
nextPoll = now + 1.20
return
end
nextPoll = now + 0.06
local runtime, why = _z05()
if not runtime then _z2c('Soi trận lỗi: '..tostring(why), 'error'); return end
local ok, snapshot = pcall(runtime.poll)
if not ok then _z2c('Đọc trận lỗi: '..tostring(snapshot), 'error'); return end
snapshot = tostring(snapshot or '')
if snapshot:sub(1, 5) ~= 'room\t' then
liveKey = nil
if scoutPanel.activeSelf and not reconnectAt then
scoutPanel:SetActive(false)
menuOuter:SetActive(menuWasVisible)
end
if snapshot == 'idle' then lastKey, closedKey = '', nil end
return
end
local header = snapshot:match('^[^\n]+') or ''
local parts = {}
for value in (header..'\t'):gmatch('(.-)\t') do parts[#parts + 1] = value end
local key = parts[2] or ''
if key == '' then return end
if key ~= lastKey then closedKey = nil end
lastKey = key
liveKey = parts[5] == '1' and key or nil
if not scoutPanel.activeSelf and closedKey ~= key and not reconnectAt then
menuWasVisible = menuOuter.activeSelf
menuOuter:SetActive(false)
scoutPanel:SetActive(true)
end
if not scoutPanel.activeSelf then return end
local teams = {{}, {}}
local winSum, winCount, readyCount = {0, 0}, {0, 0}, {0, 0}
local eloSum, eloCount = {0, 0}, {0, 0}
for line in snapshot:gmatch('[^\n]+') do
if line:sub(1, 2) == '0\t' or line:sub(1, 2) == '1\t' then
local p = {}
for value in (line..'\t'):gmatch('(.-)\t') do p[#p + 1] = value end
local side = p[1] == '0' and 1 or 2
if #teams[side] < 5 then
local name = p[2] ~= '' and p[2] or 'Đang tải tên'
local rank = p[5] ~= '' and p[5] or '?'
local profileRate = tonumber((p[7] or ''):match('^%s*(%d+%.?%d*)%s*%%?%s*$'))
if not profileRate or profileRate < 0 or profileRate > 100 then profileRate = nil end
local ready = p[8] == '1'
if ready then readyCount[side] = readyCount[side] + 1 end
local eloNum = tonumber(p[9] or '')
if eloNum and eloNum > 0 then
eloSum[side] = eloSum[side] + eloNum
eloCount[side] = eloCount[side] + 1
else
eloNum = nil
end
local eloTxt = eloNum and string.format('%.0f', eloNum) or '—'
local recentRate = tonumber((p[10] or ''):match('^%s*(%d+%.?%d*)%s*%%?%s*$'))
if not recentRate or recentRate < 0 or recentRate > 100 then recentRate = nil end
local shownRate = recentRate or profileRate
local winTxt = recentRate and string.format('%.0f%%', recentRate)
or (profileRate and string.format('%.1f%%', profileRate) or (p[7] == '—' and '—' or '?'))
if shownRate then
winSum[side] = winSum[side] + shownRate
winCount[side] = winCount[side] + 1
end
local streak = p[11] or ''
local recentTxt = '—'
local recentKind = 0
if streak == 'Ẩn' then
recentTxt = 'Ẩn'
elseif streak ~= '' and streak ~= '—' then
recentTxt = streak
local tail = streak:sub(-1)
local head = streak:sub(1, 1)
if tail == 'W' or head == 'T' then recentKind = 1
elseif tail == 'L' or head == 'B' then recentKind = -1 end
end
teams[side][#teams[side] + 1] = {
name = name, rank = rank, elo = eloTxt, win = winTxt, rate = shownRate,
ready = ready, recent = recentTxt, recentKind = recentKind
}
end
end
end
for side = 1, 2 do
teamCards[side].ready.text = readyCount[side]..'/5'
teamCards[side].elo.text = eloCount[side] > 0
and string.format('%.0f', eloSum[side] / eloCount[side]) or '—'
local wCnt = winCount[side]
teamCards[side].average.text = (wCnt > 0 and string.format('%.1f%%', winSum[side] / wCnt) or '—')
..' ('..wCnt..'/5)'
teamCards[side].progress.sizeDelta = V(486 * readyCount[side] / 5, 4)
end
for side = 1, 2 do
for index = 1, 5 do
local cell = rows[side][index]
local player = teams[side][index]
local ready = player and player.ready
cell.name.text = player and player.name or 'Đang tải...'
cell.rank.text = player and player.rank or '—'
cell.elo.text = player and player.elo or '—'
cell.win.text = player and player.win or '—'
if player and player.rate then
if player.rate >= 55 then cell.win.color = winGreen
elseif player.rate < 45 then cell.win.color = loseRed
else cell.win.color = side == 1 and enemyText or allyText end
else
cell.win.color = textMuted
end
cell.recent.text = player and player.recent or '—'
if player and player.recentKind == 1 then
cell.recent.color = winGreen
cell.recentBg.color = winGreenBg
elseif player and player.recentKind == -1 then
cell.recent.color = loseRed
cell.recentBg.color = loseRedBg
else
cell.recent.color = textMuted
cell.recentBg.color = neutralBg
end
cell.mark.text = ready and '✓' or '○'
cell.mark.color = ready and darkInk or textMuted
cell.markBg.color = ready and (side == 1 and enemyText or allyText)
or C(.16, .17, .22, 1)
cell.bg.color = ready and (side == 1 and enemyReady or allyReady)
or (side == 1 and enemyIdle or allyIdle)
end
end
if not reconnectAt then
_z2c('Xác nhận trận • '..tostring(parts[4] or '?')..'/'..tostring(parts[6] or '?')..' sẵn sàng', 'confirm')
end
end
local _tL0, _tGc, _tSkinFx, _lastFc = 0, 0, 0, -1
local function _perfTs()
local pf = lwsExt.perf
if pf and pf.swFreq > 0 then
local ok, ts = pcall(CS.System.Diagnostics.Stopwatch.GetTimestamp)
if ok and ts then return (tonumber(ts) / pf.swFreq) * 1000.0 end
end
return (tonumber(E.Time.realtimeSinceStartup) or 0) * 1000.0
end
local _z2a = function()
local fc = E.Time.frameCount
if fc == _lastFc then return end
_lastFc = fc
local now = E.Time.realtimeSinceStartup
local pf = lwsExt.perf
local pOn = (pf ~= nil and pf.on == true)
local t0 = pOn and _perfTs() or 0
if now >= _tL0 or now < _tL0 - 5.0 then
_tL0 = now + 0.40
if not _z38(now, false) then
if state.session ~= nil then state.session = nil; _z0f() end
end
local _vOn = (lwsExt._vOk ~= false and state.session ~= nil)
local zv = _vOn and (featState.zoomVal or 1.0) or 1.0
local camL = (_vOn and zv > 1.01) and (now + 0.75) or 0
local autoL = (_vOn and featState.autoSkill ~= 0) and (now + 0.75) or 0
local qeL = (_vOn and featState.quickEquip ~= 0 and featState.bdLive ~= 0) and (now + 0.75) or 0
pcall(E.PlayerPrefs.SetFloat, _k0, now + 1.8)
pcall(E.PlayerPrefs.SetFloat, _S[13], camL)
pcall(E.PlayerPrefs.SetFloat, _S[45], autoL)
pcall(E.PlayerPrefs.SetFloat, _S[46], qeL)
local _mP = _S[35]:sub(1, 19)
if E.PlayerPrefs.GetInt(_mP .. 'AutoAllowed', 1) ~= 1 then pcall(E.PlayerPrefs.SetInt, _mP .. 'AutoAllowed', 1) end
if E.PlayerPrefs.GetInt(_mP .. 'ESPAllowed', 1) ~= 1 then pcall(E.PlayerPrefs.SetInt, _mP .. 'ESPAllowed', 1) end
if rawget(_G, '__LWS_NATIVE_V534') == true then
pcall(E.PlayerPrefs.SetFloat, 'LWS2K6.Cam.Lease', zv > 1.01 and (now + 0.90) or 0)
pcall(E.PlayerPrefs.SetFloat, 'LWS2K6.Auto.NLease', autoL)
pcall(E.PlayerPrefs.SetFloat, 'LWS2K6.Full.NLease', qeL)
elseif featState.unlockSkin ~= 0 and (now >= _tSkinFx or now < _tSkinFx - 5.0) then
_tSkinFx = now + 1.50
local kyF = CS and CS.Kyrios and CS.Kyrios.KyriosFramework
if not (kyF and kyF.IsRunning == true) then
local vdS = rawget(_G, _S[30])
if type(vdS) == 'table' and type(vdS.skinEffects) == 'table' and type(vdS.skinEffects.pulse) == 'function' then
pcall(vdS.skinEffects.pulse)
end
end
end
end
if meoCheckTo and meoCheckTo.syncBg then pcall(meoCheckTo.syncBg, now, false) end
if now >= _tGc or now < _tGc - 5.0 then
_tGc = now + 0.25
local lKb = tonumber(collectgarbage('count')) or 0
local stp = (lKb > 48000 and 14) or 6
collectgarbage('step', stp)
local mm = lwsExt.mem
if not mm then
mm = { nextChk = 0, nextFull = 0, nextNat = 0, gcTry = 0, gcOk = 0, lastFp = 0, lastCc = 0, lastMode = -1, via = '-', wasBattle = false, reflInit = false }
mm.initRefl = function(self)
if self.reflInit then return end
self.reflInit = true
pcall(function()
local sys = CS.System
local gcCls = CS.UnityEngine and CS.UnityEngine.Scripting and CS.UnityEngine.Scripting.GarbageCollector
self.gcCls = gcCls
local gcT = nil
pcall(function() gcT = sys.Type.GetType('UnityEngine.Scripting.GarbageCollector, UnityEngine.CoreModule') end)
if not gcT and gcCls then pcall(function() gcT = typeof(gcCls) end) end
if gcT then
local bfT = nil
pcall(function() bfT = typeof(sys.Reflection.BindingFlags) end)
local bfStatic = bfT and pcall(function() return sys.Enum.ToObject(bfT, 56) end) and sys.Enum.ToObject(bfT, 56) or nil
local prop = nil
if bfStatic then pcall(function() prop = gcT:GetProperty('GCMode', bfStatic) end) end
if not prop then pcall(function() prop = gcT:GetProperty('GCMode') end) end
self.prop = prop
if prop then
pcall(function() self.getM = prop:GetGetMethod(true) end)
pcall(function() self.setM = prop:GetSetMethod(true) end)
local mt = nil
pcall(function() mt = prop.PropertyType end)
self.modeT = mt
if mt then
self.eVals = {}
pcall(function() self.eVals[0] = sys.Enum.ToObject(mt, 0) end)
pcall(function() self.eVals[1] = sys.Enum.ToObject(mt, 1) end)
pcall(function() self.eVals[2] = sys.Enum.ToObject(mt, 2) end)
end
end
if not self.setM then
pcall(function() self.setM = bfStatic and gcT:GetMethod('set_GCMode', bfStatic) or gcT:GetMethod('set_GCMode') end)
end
if not self.getM then
pcall(function() self.getM = bfStatic and gcT:GetMethod('get_GCMode', bfStatic) or gcT:GetMethod('get_GCMode') end)
end
pcall(function() self.df = bfT and sys.Enum.Parse(bfT, 'Default') or nil end)
pcall(function() self.a0 = sys.Array.CreateInstance(typeof(sys.Object), 0) end)
pcall(function() self.a1 = sys.Array.CreateInstance(typeof(sys.Object), 1) end)
end
pcall(function()
local gT = typeof(sys.GC)
self.gcColM = gT and gT:GetMethod('Collect', sys.Array.CreateInstance(typeof(sys.Type), 0)) or nil
end)
end)
end
mm.parseMode = function(v)
if v == nil then return -1 end
local n = tonumber(v)
if n == 0 or n == 1 or n == 2 then return n end
local okI, iv = pcall(CS.System.Convert.ToInt32, v)
if okI then
iv = tonumber(iv)
if iv == 0 or iv == 1 or iv == 2 then return iv end
end
local s = tostring(v)
if s == '0' or s:find('Disabled', 1, true) then return 0 end
if s == '2' or s:find('Manual', 1, true) then return 2 end
if s == '1' or s:find('Enabled', 1, true) then return 1 end
return -1
end
mm.readMode = function(self)
local gcCls = self.gcCls or (CS.UnityEngine and CS.UnityEngine.Scripting and CS.UnityEngine.Scripting.GarbageCollector)
if gcCls then
local ok, v = pcall(function() return gcCls.GCMode end)
if ok and v ~= nil then
local m = self.parseMode(v)
if m >= 0 then return m end
end
end
if self.getM then
local ok, v = pcall(function()
if self.df ~= nil and self.a0 ~= nil then return self.getM:Invoke(nil, self.df, nil, self.a0, nil) end
return self.getM:Invoke(nil, nil)
end)
if ok and v ~= nil then
local m = self.parseMode(v)
if m >= 0 then return m end
end
end
return -1
end
mm.setModeVia = function(self, via, target)
local gcCls = self.gcCls or (CS.UnityEngine and CS.UnityEngine.Scripting and CS.UnityEngine.Scripting.GarbageCollector)
local ev = self.eVals and self.eVals[target]
if via == 'I5' and self.setM and ev ~= nil and self.a1 ~= nil and self.df ~= nil then
return pcall(function() self.a1:SetValue(ev, 0); self.setM:Invoke(nil, self.df, nil, self.a1, nil) end)
elseif via == 'I2' and self.setM and ev ~= nil and self.a1 ~= nil then
return pcall(function() self.a1:SetValue(ev, 0); self.setM:Invoke(nil, self.a1) end)
elseif via == 'P' and self.prop and ev ~= nil then
return pcall(function() self.prop:SetValue(nil, ev, nil) end)
elseif via == 'D' and gcCls then
return pcall(function()
local md = gcCls.Mode
if not md then error('no Mode') end
gcCls.GCMode = (target == 2 and md.Manual) or (target == 1 and md.Enabled) or md.Disabled
end)
elseif via == 'C' and gcCls then
return pcall(function()
local md = gcCls.Mode
if not (md and md.__CastFrom) then error('no CastFrom') end
gcCls.GCMode = md.__CastFrom(target)
end)
end
return false
end
mm.setMode = function(self, target)
self:initRefl()
if self.via and self.via ~= '-' then
self:setModeVia(self.via, target)
if self:readMode() == target then return true end
end
local order = { 'I5', 'I2', 'P', 'D', 'C' }
for i = 1, 5 do
local v = order[i]
if self:setModeVia(v, target) and self:readMode() == target then
self.via = v
return true
end
end
return false
end
mm.readFp = function()
local okF, fpRaw = pcall(function() return CS.Utility and CS.Utility.GetFootPrintMemory and tonumber(CS.Utility.GetFootPrintMemory()) or 0 end)
local fp = (okF and tonumber(fpRaw)) or 0
if fp <= 0 then
local is534 = (rawget(_G, '__LWS_NATIVE_V534') == true)
local okP, pVal = pcall(E.PlayerPrefs.GetInt, is534 and 'LWS2K6.Mem.M11.MB' or _S[47], 0)
if okP and tonumber(pVal) and tonumber(pVal) > 0 then fp = tonumber(pVal) end
end
return fp
end
mm.isSafeMoment = function()
local okD, dead = pcall(function()
local hl = CS.Kyrios and CS.Kyrios.KyriosFramework and CS.Kyrios.KyriosFramework.hostLogic
local cap = hl and hl.hostPlayer and hl.hostPlayer.CaptainLinker
local act = cap and cap.HasValue and cap.handle
local ctrl = act and act.ActorControl
return ctrl ~= nil and ctrl.IsDeadState == true
end)
if okD and dead == true then return true end
local vis = (meoEspBoxes and tonumber(meoEspBoxes.shown)) or 0
return vis == 0
end
mm.runFull = function(self, csMb)
self:initRefl()
self.gcTry = self.gcTry + 1
collectgarbage('step', 32)
local okC0, cc0 = pcall(CS.System.GC.CollectionCount, 0)
cc0 = (okC0 and tonumber(cc0)) or -1
local prev = self:readMode()
local switched = false
if prev == 0 then
if self:setMode(2) then switched = true
elseif self:setMode(1) then switched = true end
end
pcall(CS.System.GC.Collect)
local okC1, cc1 = pcall(CS.System.GC.CollectionCount, 0)
cc1 = (okC1 and tonumber(cc1)) or -1
if cc0 >= 0 and cc1 <= cc0 and self.gcColM then
pcall(function()
if self.df ~= nil and self.a0 ~= nil then self.gcColM:Invoke(nil, self.df, nil, self.a0, nil)
else self.gcColM:Invoke(nil, nil) end
end)
local okC2, cc2 = pcall(CS.System.GC.CollectionCount, 0)
if okC2 and tonumber(cc2) then cc1 = tonumber(cc2) end
end
if switched then
self:setMode(prev)
end
local okH2, h2 = pcall(CS.System.GC.GetTotalMemory, false)
local mb2 = (okH2 and tonumber(h2)) and (tonumber(h2) / 1048576.0) or csMb
self.lastCc = cc1 >= 0 and cc1 or self.lastCc
self.lastMode = self:readMode()
if (cc0 >= 0 and cc1 > cc0) or (csMb > 0 and mb2 < csMb - 12) then
self.gcOk = self.gcOk + 1
return true
end
return false
end
lwsExt.mem = mm
end
if now >= mm.nextChk or now < mm.nextChk - 30.0 then
mm.nextChk = now + 6.0
local kyM = CS and CS.Kyrios and CS.Kyrios.KyriosFramework
local inBat = (kyM ~= nil and kyM.IsRunning == true)
local exitedBattle = (mm.wasBattle == true and not inBat)
mm.wasBattle = inBat
local qeBusy = (type(lwsExt.lwsQe) == 'table' and (lwsExt.lwsQe.pending ~= nil or lwsExt.lwsQe.recovery ~= nil))
if not qeBusy then
local okH, hBytes = pcall(CS.System.GC.GetTotalMemory, false)
local csMb = (okH and tonumber(hBytes)) and (tonumber(hBytes) / 1048576.0) or 0
local fpMb = (exitedBattle or not inBat or csMb >= 1300) and mm.readFp() or (mm.lastFp or 0)
mm.lastFp = fpMb
local okCc, ccNow = pcall(CS.System.GC.CollectionCount, 0)
if okCc and tonumber(ccNow) then mm.lastCc = tonumber(ccNow) end
local lobbyDue = (not inBat) and (csMb >= 950) and (now >= mm.nextFull or now < mm.nextFull - 180.0)
local emergDue = false
if inBat and (csMb >= 1450 or fpMb >= 2950) and (now >= mm.nextFull or now < mm.nextFull - 240.0) then
local okD, isDead = pcall(function()
local hl = kyM.hostLogic; local cap = hl and hl.hostPlayer and hl.hostPlayer.CaptainLinker
local act = cap and cap.HasValue and cap.handle; local ctrl = act and act.ActorControl
return ctrl ~= nil and ctrl.IsDeadState == true
end)
emergDue = (okD and isDead == true)
end
if exitedBattle or lobbyDue or emergDue then
mm.nextFull = now + (inBat and 180.0 or 90.0)
local okRun = mm:runFull(csMb)
if (not okRun) and (now >= mm.nextNat or now < mm.nextNat - 120.0) then
mm.nextNat = now + 45.0
pcall(E.PlayerPrefs.SetInt, _S[48], 1)
if rawget(_G, '__LWS_NATIVE_V534') == true then
pcall(E.PlayerPrefs.SetInt, 'LWS2K6.Mem.M11.GCRequest', 1)
end
end
end
end
end
end
local t1 = pOn and _perfTs() or 0
if meoEspBoxes and lwsExt._vOk ~= false then pcall(meoEspBoxes.pulse, now) end
local t2 = pOn and _perfTs() or 0
if meoQeTurbo and (featState.quickEquip ~= 0 or meoQeTurbo.lastTurbo == true) then pcall(meoQeTurbo.pulse, now) end
local t3 = pOn and _perfTs() or 0
if meoEdras and lwsExt._vOk ~= false and ((featState.edras ~= 0 and featState.edrasLive ~= 0) or meoEdras.status ~= 'Đang tắt') then pcall(meoEdras.pulse, now) end
if lwsExt.meoFlo and ((lwsExt.floV1 ~= 0 and lwsExt.floLive ~= 0) or lwsExt.meoFlo.aaSent or lwsExt.meoFlo.pendingS2) then pcall(lwsExt.meoFlo.pulse, now) end
if lwsExt.meoBugSkill and (lwsExt.bugSkill ~= 0 or lwsExt.meoBugSkill.hasPatched or lwsExt.meoBugSkill.visShown) then pcall(lwsExt.meoBugSkill.pulse, now) end
local t4 = pOn and _perfTs() or 0
if (featState.aim ~= 0 and featState.aimLive ~= 0) or not (lwsExt.aim230Hook and lwsExt.aim230Hook.unhooked) then pcall(lwsExt.syncAimSlot, now) end
local t5 = pOn and _perfTs() or 0
if featState.ttsScout ~= 0 or reconnectAt ~= nil or (scoutPanel and scoutPanel.activeSelf) then
local ok, why = pcall(_z2b, now)
if not ok then _z2c('Soi trận lỗi: '..tostring(why), 'error') end
elseif featState.aim ~= 0 and featState.aimLive ~= 0 then
pcall(_z1e, now)
end
if pOn then
local t6 = _perfTs()
local dtTot = t6 - t0
pf.frames = pf.frames + 1
pf.sumTot = pf.sumTot + dtTot
if dtTot > pf.peakTot then pf.peakTot = dtTot end
pf.sumEsp = pf.sumEsp + (t2 - t1)
pf.sumQe = pf.sumQe + (t3 - t2)
pf.sumCb = pf.sumCb + (t4 - t3)
pf.sumAim = pf.sumAim + (t5 - t4)
pf.sumSc = pf.sumSc + (t6 - t5)
if pf.winStart == 0 then pf.winStart = now end
local winDt = now - pf.winStart
if winDt >= 0.50 then
local n = math.max(1, pf.frames)
local fps = math.floor((pf.frames / winDt) + 0.5)
local luaKb = tonumber(collectgarbage('count')) or 0
local kbRate = (luaKb - (pf.lastLuaKb or luaKb)) / winDt
pf.lastLuaKb = luaKb
local okGc, csBytes = pcall(CS.System.GC.GetTotalMemory, false)
local csMb = (okGc and tonumber(csBytes)) and (tonumber(csBytes) / 1048576.0) or 0
local vdP = rawget(_G, _S[30])
local legOn = (type(vdP) == 'table' and type(vdP.keyUi) == 'table' and vdP.keyUi.subscribed == true)
local nTgt = (meoEspBoxes and type(meoEspBoxes.targets) == 'table') and #meoEspBoxes.targets or 0
local nShw = (meoEspBoxes and tonumber(meoEspBoxes.shown)) or 0
local nSk = (meoEspBoxes and tonumber(meoEspBoxes.skillsShown)) or 0
local nDot = (meoEspBoxes and tonumber(meoEspBoxes.mmDotsShown)) or 0
pcall(function()
local mmP = lwsExt.mem
local fpVal = (mmP and mmP.readFp and mmP.readFp()) or (mmP and mmP.lastFp) or 0
local gcOk = (mmP and mmP.gcOk) or 0
local gcTry = (mmP and mmP.gcTry) or 0
local ccVal = (mmP and mmP.lastCc) or 0
local mVal = (mmP and mmP.lastMode) or -1
local viaVal = (mmP and mmP.via) or '-'
pf.l1.text = string.format('PERF 28.17 | FPS:%d | Lua:%.2fms (Pk:%.1f) | ESP:%.2f | QE:%.2f | Aim:%.2f | Cb:%.2f | Sc:%.2f', fps, pf.sumTot / n, pf.peakTot, pf.sumEsp / n, pf.sumQe / n, pf.sumAim / n, pf.sumCb / n, pf.sumSc / n)
pf.l2.text = string.format('Lua:%.1fMB | C#:%.0fMB | FP:%.0fMB | GC:%d/%d cc:%d m:%d/%s | T:%d V:%d', luaKb / 1024.0, csMb, fpVal, gcOk, gcTry, ccVal, mVal, viaVal, nTgt, nShw)
end)
pf.frames = 0; pf.winStart = now; pf.sumTot = 0; pf.peakTot = 0
pf.sumEsp = 0; pf.sumQe = 0; pf.sumAim = 0; pf.sumCb = 0; pf.sumSc = 0
end
end
end
callbacks[#callbacks + 1] = _z2a
E.Canvas.willRenderCanvases('+', _z2a)
menuUi = {
refreshEspTabUI = refreshEspTabUI,
refreshAimTabUI = refreshAimTabUI,
refreshEquipUI = refreshEquipUI,
refreshEquipStatus = refreshEquipStatus,
refreshCheckToUI = refreshCheckToUI,
root = root,
canvas = canvas,
orbNode = orbNode,
edge = menuOuter,
togglePanel = togglePanel,
zoomBadgeTxt = zBadgeTxt, zoomSliderSync = syncZoomSliderUI,
callbacks = callbacks,
fitScreen = fitScreen,
refreshUI = refreshUI
}
refreshUI()
diag(_S[49])
end)
if not created then
pcall(function() E.Object.Destroy(root) end)
diag('showMenu error: ' .. tostring(why))
end
end
local devId = (type(sessionCtx) == 'table' and sessionCtx.hwid) or _z35()
_z36 = {
key = (type(sessionCtx) == 'table' and sessionCtx.key) or _k2,
hwid = devId,
expiresAt = (type(sessionCtx) == 'table' and sessionCtx.expiresAt) or 0,
licenseExp = (type(sessionCtx) == 'table' and sessionCtx.licenseExp) or 0,
remainingTxt = (type(sessionCtx) == 'table' and sessionCtx.remainingTxt) or 'VIP',
tier = 'VIP'
}
state.session = _z36
rawset(_G, _k1, _z36)
pcall(E.PlayerPrefs.SetFloat, _k0, (tonumber(E.Time.realtimeSinceStartup) or 0) + 2.5)
_z0a()
_z0d()
_z0e()
showMenu()
state.menuActive = true
end

]======]

  local started = E.Time.realtimeSinceStartup
  local nextCheck = started
  local eventTarget, eventName, tick

  local function stop()
    pcall(function() eventTarget[eventName]('-', tick) end)
  end

  tick = function()
    if state.finished then return end
    local now = E.Time.realtimeSinceStartup
    if now < nextCheck then return end
    nextCheck = now + 0.15

    local ok, done = pcall(function()
      if (not rawget(_G, 'VitduckCheckToR15')) and (now - started < 2.2) then
        return false
      end
      local src = OFFLINE_PAYLOAD_SRC
      if not src then return true end
      local bootFn, lerr = load(src, '@lws_ram', 't', _ENV)
      OFFLINE_PAYLOAD_SRC = nil
      if not bootFn then
        diag('offline load err: ' .. tostring(lerr))
        return true
      end
      local sess = {
        state = state,
        key = 'LWS3-OFFLINE',
        hwid = getGameDeviceId(),
        wmId = '059d1fb5a0105ff2',
        version = '6.0',
        expiresAt = 4102444800,
        licenseExp = 4102444800,
        remainingTxt = 'LifeTime',
        tier = 'VIP'
      }
      pcall(function() E.PlayerPrefs.SetFloat(LEASE_PREF, E.Time.realtimeSinceStartup + 2.5) end)
      local modFactory = bootFn()
      if type(modFactory) == 'function' then
        modFactory(sess)
      end
      return true
    end)

    if ok and done then
      state.finished = true
      stop()
    elseif not ok then
      state.error = tostring(done)
      diag('offline loader error: ' .. state.error)
      state.finished = true
      stop()
    end
  end

  eventTarget, eventName = E.Canvas, 'willRenderCanvases'
  local ok = pcall(function() eventTarget[eventName]('+', tick) end)
  if not ok then
    eventTarget, eventName = E.Application, 'onBeforeRender'
    eventTarget[eventName]('+', tick)
  end
end

local function finished(...)
  diag('original module returned')
  local ok, err = pcall(scheduleFix104)
  if not ok then diag('startup error: ' .. tostring(err)) end
  return ...
end
return finished(original(...))
--
