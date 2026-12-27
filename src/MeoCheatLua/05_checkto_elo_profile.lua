return v ~= nil and tostring(v):gsub("%.0$", "") == matchedUid
end
if eqUid(u1) or eqUid(u2) or eqUid(u3) then
pCamp = number(field(pd, "PlayerCamp", "bPlayerCamp")) or 0
return true
end
return false
end
if pList ~= nil then
if type(pList) == "table" then
for _, pd in ipairs(pList) do
if checkPd(pd) then break end
end
else
local pn = number(field(rec, "bPlayerCnt", "PlayerCnt")) or number(field(pList, "Length")) or 0
if pn <= 0 or pn > 10 then pn = number(field(pList, "Length")) or 0 end
for j = 0, pn - 1 do
if checkPd(field(pList, j)) then break end
end
end
end
if pCamp > 0 and winCamp > 0 then
matches[#matches + 1] = { startTime = startTime, won = (pCamp == winCamp) }
end
end
if recList ~= nil then
if type(recList) == "table" then
for _, rec in ipairs(recList) do processRec(rec) end
else
local n = number(field(recList, "Length")) or 0
for i = 0, n - 1 do processRec(field(recList, i)) end
end
end
if #matches > 0 then
table.sort(matches, function(a, b) return a.startTime > b.startTime end)
local limit = math.min(20, #matches)
local wins = 0
local firstWon = matches[1].won
local streakLen = 0
local streakBroken = false
local formChars = {}
for i = 1, limit do
local w = matches[i].won
if w then wins = wins + 1 end
if not streakBroken then
if w == firstWon then streakLen = streakLen + 1 else streakBroken = true end
end
if i <= 5 then
formChars[#formChars + 1] = w and "T" or "B"
end
end
local wrText = string.format("%.0f%%", math.floor((wins * 100 / limit) + 0.5))
local streakText = tostring(streakLen) .. (firstWon and "W" or "L")
active.history[matchedBase] = {
hidden = false,
recentWr = wrText,
streak = streakText,
form = table.concat(formChars),
count = limit,
}
else
active.history[matchedBase] = { hidden = true, recentWr = "", streak = "Ẩn", form = "" }
end
p.revision = p.revision + 1
return true
end
local function responseWaiter(network)
local first = field(field(field(network,"pendingReqInfoList"),2607),1)
if first == nil then
staleWaiterItem, staleWaiterSince = nil, nil
return false
end
local now = clock()
if first ~= staleWaiterItem then
staleWaiterItem = first
staleWaiterSince = now or 0
return true
end
if now and staleWaiterSince and (now - staleWaiterSince) >= 0.8 then
return false
end
return true
end
local function detachBindings()
local old=hooks
if not old then return end
hooks=nil
if rawget(old.profile,"ResPlyaerDetailInfo")==old.response then
rawset(old.profile,"ResPlyaerDetailInfo",old.rawResponse)
end
if rawget(old.peer,"handleLobbyMsgRecv")==old.receive then
rawset(old.peer,"handleLobbyMsgRecv",old.rawReceive)
end
if rawget(old.peer,"SendLobbyMsg")==old.send then
rawset(old.peer,"SendLobbyMsg",old.rawSend)
end
end
local function restoreIfQuiet()
if active or not hooks then return end
detachBindings()
p.status="idle"
end
local function release()
if active then active.closed=true end
active=nil
histQueue={}
p.records={};p.count=0;p.trackingFull=nil
restoreIfQuiet()
end
local function alive(batch,allowPending)
if active~=batch or batch.closed then return false end
local check=field(batch.owner,"canCheck")
if type(check)=="function" then
local ok,value=pcall(check,batch.key)
if not ok or value==false then release();return false end
if value~=true then
p.status="profile_context_pending"
return allowPending==true
end
end
return true
end
local function pause(reason)
if active then active.paused=reason end
p.status=reason
end
local function observeManual(message)
if message == sendingMessage then return end
if number(field(field(message, "PkgHead"), "MsgID")) ~= 2606 then return end
local request=field(field(message, "PkgData"), "GetAcntDetailInfoReq")
local key=context(field(request,"Uid"),field(request,"LogicWorldId"),
field(request,"MirrorUid"),field(request,"BattleId"))
if not key then return end
local now = clock() or 0
local record=p.records[key]
if record then
record.remaining=record.remaining+1
record.collided=true
record.waiting=true
record.deadline=now+TIMEOUT
elseif p.count < MAX_RECORDS then
p.records[key]={key=key, remaining=1, collided=true, waiting=true, deadline=now+TIMEOUT}
p.count=p.count+1
else
p.trackingFull=true
end
end
local function observeReply(message)
p.replies=p.replies+1
local receivedAt=clock()
expire(receivedAt)
local reply=field(field(message, "PkgData"), "GetAcntDetailInfoRsp")
local result=number(field(field(reply, "ResultInfo"), "ResultId"))
if result ~= 0 or number(field(reply, "SelectType")) ~= 0 then
if pendingCount() > 0 then p.status="unidentified_profile_result" end
return false
end
local detail=field(field(reply, "AcntDetail"), "OfSucc")
local key,base=context(field(detail,"Uid"),field(detail,"LogicWorldId"),
field(detail,"MirrorUid"),field(detail,"BattleId"))
if not key then p.status="profile_reply_context_missing"; return false end
local record=p.records[key]
local value=field(detail, "AcntName")
if not record then
if active and not active.closed and base and active.wanted[base] and not active.loaded[base] and alive(active,true) then
local name=profileName(value)
local games,winRate=profileStatistics(field(detail,"Statistic"),false)
local mmr=extractMmr(detail)
local ok,title=pcall(rankTitle,detail)
if name ~= "" then active.names[base]=name; p.applied=p.applied+1 end
if ok and title ~= "" then active.ranks[base]=title; p.ranked=p.ranked+1 end
if games ~= "" then active.statistics[base]={games=games,winRate=winRate} end
if mmr ~= "" then active.mmrs[base]=mmr end
active.loaded[base]=active.names[base]~=nil and active.names[base]~=""
p.revision=p.revision+1
end
p.status="profile_reply_unmatched"
return false
end
local owner=record.owner
local targetBatch = (owner and owner == active and not owner.closed) and owner
or ((not owner or record.collided) and active and not active.closed and base and active.wanted[base] and active or nil)
local duplicate=record.completed==true or record.processing==true
local rttEligible=not duplicate and not record.collided and owner==active and record.attempts==1 and record.remaining==1
if targetBatch and not duplicate then
record.processing=true
local name=profileName(value)
local games,winRate=profileStatistics(field(detail,"Statistic"),false)
local mmr=extractMmr(detail)
local ok,title=pcall(rankTitle,detail)
if alive(targetBatch,true) then
if name ~= "" then targetBatch.names[base]=name;p.applied=p.applied+1
elseif type(value)=="string" and #value<=64 then p.empty=p.empty+1 end
if ok and title ~= "" then targetBatch.ranks[base]=title;p.ranked=p.ranked+1
else p.rankErrors=p.rankErrors+1 end
if games~="" then targetBatch.statistics[base]={games=games,winRate=winRate} end
if mmr~="" then targetBatch.mmrs[base]=mmr end
targetBatch.loaded[base]=targetBatch.names[base]~=nil and targetBatch.names[base]~=""
record.completed=targetBatch.loaded[base]
p.revision=p.revision+1
if rttEligible then learnRtt(targetBatch,record,receivedAt) end
end
record.processing=false
end
record.waiting=false
record.remaining=math.max(0,record.remaining-1)
local consume=record.owner ~= nil and not record.collided
if record.remaining<=0 and (record.completed or record.collided or not record.owner) then
erase(key,record)
if owner and owner==active and not owner.loaded[base] then owner.attempted[base]=nil end
end
if active then p.status=consume and "received" or "forwarded_collision" end
restoreIfQuiet()
return consume
end
local function install()
if hooks then
local network=field(field(rawget(_G,"N"),"NetworkModule"),"instance")
local profile=field(field(rawget(_G,"package"),"loaded"),"AOV.PlayerInfo.PlayerInfoSys")
if profile ~= hooks.profile or network ~= hooks.network or rawget(hooks.profile,"ResPlyaerDetailInfo") ~= hooks.response
or field(network,"SendLobbyMsg") ~= hooks.send
or field(network,"handleLobbyMsgRecv") ~= hooks.receive then
detachBindings()
pause("profile_binding_changed")
return false
end
if type((field(field(network,"registeredHandlers"),2607))) ~= "function" then
pause("profile_response_route_missing"); return false
end
return true
end
local loaded=field(rawget(_G,"package"), "loaded")
local profile=field(loaded,"AOV.PlayerInfo.PlayerInfoSys")
if type(profile) ~= "table" then
pcall(require, "AOV.PlayerInfo.PlayerInfoSys")
loaded=field(rawget(_G,"package"), "loaded")
profile=field(loaded,"AOV.PlayerInfo.PlayerInfoSys")
end
local network=field(field(rawget(_G,"N"),"NetworkModule"),"instance")
local originalResponse=field(profile,"ResPlyaerDetailInfo")
local originalSend=field(network,"SendLobbyMsg")
local originalReceive=field(network,"handleLobbyMsgRecv")
local create=field(network,"CreateDefaultCSPKG")
if type(profile) ~= "table" or type(originalResponse) ~= "function"
or type(originalSend) ~= "function" or type(originalReceive) ~= "function"
or type(create) ~= "function" then
p.status="profile_bindings_missing"; return false
end
if type((field(field(network,"registeredHandlers"),2607))) ~= "function" then
p.status="profile_response_route_missing"; return false
end
local peer=network
if type(peer) ~= "table" then
local getpeer=field(rawget(_G,"xlua"),"getpeer")
local ok,value=pcall(function() return getpeer(network) end)
peer=ok and value or nil
end
if type(peer) ~= "table" then p.status="network_peer_missing"; return false end
local h={profile=profile,network=network,peer=peer,
rawResponse=rawget(profile,"ResPlyaerDetailInfo"),rawSend=rawget(peer,"SendLobbyMsg"),
rawReceive=rawget(peer,"handleLobbyMsgRecv")}
h.response=function(message,...)
if hooks~=h or not active or active.closed then return originalResponse(message,...) end
p.moduleReplies=p.moduleReplies+1
if forwardingMessages[forwardingKey(message)] then
return originalResponse(message,...)
end
local ok,consume=pcall(observeReply,message)
if not ok then p.errors=p.errors+1; p.status="profile_observe_error" end
if not ok or not consume then
p.forwarded=p.forwarded+1
return originalResponse(message,...)
end
end
h.receive=function(self,id,message,...)
if hooks~=h or not active or active.closed then return originalReceive(self,id,message,...) end
local msgId = number(id)
if msgId == 1442 then
local ok, consume = pcall(observeHistoryReply, message)
if ok and consume then return true end
return originalReceive(self,id,message,...)
end
if msgId ~= 2607 then return originalReceive(self,id,message,...) end
p.ingress=p.ingress+1
local ok,consume=pcall(function()
if responseWaiter(self) then p.ingressPending=p.ingressPending+1 end
return observeReply(message)
end)
if not ok then p.errors=p.errors+1;p.status="profile_observe_error" end
if ok and consume then
p.ingressConsumed=p.ingressConsumed+1
return true
end
p.forwarded=p.forwarded+1
local forwardedKey=forwardingKey(message)
forwardingMessages[forwardedKey]=(forwardingMessages[forwardedKey] or 0)+1
local result=table.pack(pcall(originalReceive,self,id,message,...))
local depth=forwardingMessages[forwardedKey]-1
forwardingMessages[forwardedKey]=depth>0 and depth or nil
if not result[1] then error(result[2],0) end
return table.unpack(result,2,result.n)
end
h.send=function(self,message,...)
if hooks~=h or not active or active.closed then return originalSend(self,message,...) end
local ok=pcall(observeManual,message)
if not ok then p.errors=p.errors+1; pause("profile_send_observe_error") end
return originalSend(self,message,...)
end
rawset(peer,"SendLobbyMsg",h.send)
if field(network,"SendLobbyMsg") ~= h.send then
if rawget(peer,"SendLobbyMsg") == h.send then rawset(peer,"SendLobbyMsg",h.rawSend) end
p.status="network_peer_shadow_failed"; return false
end
rawset(peer,"handleLobbyMsgRecv",h.receive)
if field(network,"handleLobbyMsgRecv") ~= h.receive then
if rawget(peer,"handleLobbyMsgRecv")==h.receive then rawset(peer,"handleLobbyMsgRecv",h.rawReceive) end
if rawget(peer,"SendLobbyMsg")==h.send then rawset(peer,"SendLobbyMsg",h.rawSend) end
p.status="network_receive_shadow_failed";return false
end
rawset(profile,"ResPlyaerDetailInfo",h.response)
hooks=h
p.status="ready"
return true
end
function p.attach(owner)
if attached~=owner then release() end
attached=owner
end
function p.begin(owner,room)
if not active or active.owner~=owner or active.key~=room.key then
release()
p.serial=p.serial+1
local now=clock()
active={owner=owner,key=room.key,id=room.id,seq=room.seq,serial=p.serial,
names={},ranks={},statistics={},mmrs={},history={},histAttempted={},
loaded={},attempted={},wanted={},order={},
started=now,nextSend=now or 0,rttSamples=0,retryTimeout=TIMEOUT}
p.rttSamples=0;p.retryTimeout=TIMEOUT;p.srtt=nil;p.rttvar=nil
end
active.wanted={};active.order={}
end
function p.resolve(owner,item,side,index)
if not active or active.owner ~= owner or active.closed then return "" end
local uid=field(item,"ullUid")
local key,world=identity(uid,field(item,"iLogicWorldID"))
if not key then return "" end
if not active.wanted[key] and #active.order < 10 then
active.wanted[key]={uid=uid,world=world}
active.order[#active.order+1]=key
end
return active.names[key] or ""
end
function p.rank(owner,item)
if not active or active.owner ~= owner or active.closed then return "" end
local key=identity(field(item,"ullUid"),field(item,"iLogicWorldID"))
return key and active.ranks[key] or ""
end
function p.statistics(owner,item)
if not active or active.owner ~= owner or active.closed then return "","" end
local key=identity(field(item,"ullUid"),field(item,"iLogicWorldID"))
local value=key and active.statistics[key]
return value and value.games or "",value and value.winRate or ""
end
function p.mmr(owner,item)
if not active or active.owner ~= owner or active.closed then return "" end
local key=identity(field(item,"ullUid"),field(item,"iLogicWorldID"))
return key and active.mmrs[key] or ""
end
function p.history(owner,item)
if not active or active.owner ~= owner or active.closed then return "","","" end
local key=identity(field(item,"ullUid"),field(item,"iLogicWorldID"))
local value=key and active.history[key]
if not value then return "","","" end
return value.recentWr or "", value.streak or "", value.form or ""
end
function p.batch(owner)
if not active or active.owner~=owner or active.closed then return "unavailable",false end
for _,key in ipairs(active.order) do
if not active.loaded[key] then return "loading",false end
end
return "complete",false
end
local function populateLocalSelf(batch)
if not batch or batch.closed or batch.localSelfRead then return end
pcall(function()
local roleManager=field(field(rawget(_G,"N"),"CRoleInfoManager"),"instance")
local ok,role=pcall(function()return roleManager:GetMasterRoleInfo()end)
local realUid=ok and field(role,"playerUllUID")
local realBase,realWorld=identity(realUid,field(role,"logicWorldID"))
if not realBase or not realWorld or not batch.wanted[realBase] or batch.loaded[realBase] then return end
local name=profileName(field(role,"Name"))
local games,winRate=profileStatistics(field(role,"pvpDetail"),true)
local rankOk,title=pcall(rankTitle,{GradeOfRank=field(role,"m_rankShowGrade"),
CurClassOfRank=field(role,"m_rankClass"),RankInfo={Score=field(role,"m_rankScore")}})
if active~=batch or batch.closed then return end
batch.localSelfRead=true
if name~="" then
batch.names[realBase]=name;p.localApplied=p.localApplied+1
batch.statistics[realBase]={games=games,winRate=winRate}
if rankOk and title~="" then
batch.ranks[realBase]=title;p.localRanked=p.localRanked+1
end
local localMmr = number(field(role,"m_rankMMR","m_mmr","MMR","iMMR"))
if localMmr and localMmr > 0 and localMmr < 100000 then
batch.mmrs[realBase]=string.format("%.0f",localMmr)
batch.loaded[realBase]=true;batch.attempted[realBase]=true
end
p.revision=p.revision+1
end
end)
end
local function stepOne(owner,initial)
local batch=active
if dispatching or not batch or batch.owner~=owner or not alive(batch) or batch.paused then return end
populateLocalSelf(batch)
local now=clock()
if not now then p.status="profile_clock_missing";return end
expire(now)
local currentFrame=frame()
if not initial then
if now<batch.nextSend or (currentFrame and lastSendFrame==currentFrame)
or (lastSendTime and now<lastSendTime+SEND_GAPS[1]) then return end
end
if p.trackingFull then pause("profile_manual_tracking_limit"); return end
local base,target,record
for _,key in ipairs(batch.order) do
if not batch.loaded[key] and not batch.attempted[key] and not p.records[key..":0:0"] then
base=key;target=batch.wanted[key];break
end
end
if not base and not initial then
for _,key in ipairs(batch.order) do
local candidate=p.records[key..":0:0"]
if not batch.loaded[key] and candidate and candidate.owner==batch and not candidate.completed
and not candidate.collided and now>=(candidate.retryAt or math.huge)
and (not record or candidate.attempts<record.attempts or
(candidate.attempts==record.attempts and candidate.retryAt<record.retryAt)) then
base=key;target=batch.wanted[key];record=candidate
end
end
end
if not base then return end
if not record and p.count>=MAX_RECORDS then pause("profile_unresolved_limit"); return end
local ownedKey=base..":0:0"
dispatching=true;batch.dispatching=true
local worked=pcall(function()
if not install() then return end
local network=hooks.network
if responseWaiter(network) then p.status="profile_response_waiter_active";return end
local roleManager=field(field(rawget(_G,"N"),"CRoleInfoManager"),"instance")
local ok,role=pcall(function()return roleManager:GetMasterRoleInfo()end)
local realUid=ok and field(role,"playerUllUID")
local realBase,realWorld=identity(realUid,field(role,"logicWorldID"))
if not realWorld then pause("profile_master_missing"); return end
if active~=batch or batch.closed or batch.paused then return end
populateLocalSelf(batch)
if batch.loaded[base] then return end
if record then
if p.records[ownedKey]~=record or record.completed or record.collided then return end
elseif p.records[ownedKey] or p.count>=MAX_RECORDS then return end
local request={GetAcntDetailInfoReq={Uid=target.uid,LogicWorldId=target.world,
RealAcntUid=realUid,RealAcntLogicWorldID=realWorld,MirrorUid=0,BattleId=0}}
local packed,message=pcall(function()return network:CreateDefaultCSPKG(2606,request)end)
if not packed or not message or number(field(field(message,"PkgHead"),"MsgID"))~=2606 then
p.errors=p.errors+1;batch.paused="profile_pack_error";p.status=batch.paused;return
end
if active~=batch or batch.closed or batch.paused or not install() then return end
local sendNow=clock()
local sendFrame=frame()
if not alive(batch) or batch.paused or not sendNow then return end
if not initial then
if sendNow<batch.nextSend or (lastSendTime and sendNow<lastSendTime+SEND_GAPS[1]) then return end
if sendFrame and lastSendFrame==sendFrame then return end
end
if responseWaiter(network) then p.status="profile_response_waiter_active";return end
if record then
if p.records[ownedKey]~=record or record.completed or record.collided then return end
else
if p.records[ownedKey] or p.count>=MAX_RECORDS then return end
record={key=ownedKey,owner=batch,remaining=0,attempts=0}
p.records[ownedKey]=record;p.count=p.count+1
end
if record.attempts==0 then record.retryTimeout=batch.retryTimeout
else record.retryTimeout=math.min(TIMEOUT,math.max(record.retryTimeout or TIMEOUT,batch.retryTimeout)*2) end
record.attempts=record.attempts+1;record.remaining=record.remaining+1
record.firstSent=record.firstSent or sendNow;record.lastSent=sendNow;record.lastFrame=sendFrame
record.waiting=true;record.deadline=sendNow+record.retryTimeout;record.retryAt=record.deadline
batch.attempted[base]=true
batch.nextSend=sendNow+SEND_GAPS[math.min(record.attempts,#SEND_GAPS)]
lastSendFrame=sendFrame;lastSendTime=sendNow
if record.attempts>1 then p.retries=p.retries+1 end
sendingMessage=message
local called,accepted=pcall(function()return network:SendLobbyMsg(message,false)end)
sendingMessage=nil;p.sent=p.sent+1
if not called or accepted~=true then
p.errors=p.errors+1;record.waiting=false;record.timedOut=true
p.status="profile_send_error"
else
p.enqueued=p.enqueued+1;
if active==batch and not batch.closed and not batch.paused then p.status="waiting" end
end
end)
sendingMessage=nil;batch.dispatching=false;dispatching=false
if not worked then
p.errors=p.errors+1;batch.paused="profile_dispatch_error";p.status=batch.paused
end
restoreIfQuiet()
return worked and active==batch and not batch.closed and batch.attempted[base]==true
end
local function stepHistory(owner)
local batch = active
if dispatching or not batch or batch.owner ~= owner or not alive(batch) then return end
local now = clock()
if not now then return end
for i = #histQueue, 1, -1 do
local entry = histQueue[i]
if entry.owner ~= batch or now >= entry.deadline then
if entry.owner == batch and entry.base and not batch.history[entry.base] then
batch.history[entry.base] = { hidden = true, recentWr = "", streak = "Ẩn", form = "" }
end
table.remove(histQueue, i)
end
end
if #histQueue >= 2 then return end
if lastHistSendTime and now < lastHistSendTime + 0.03 then return end
if not install() then return end
local network = hooks.network
if not network then return end
local reqId = field(rawget(_G, "M"), "CSID_CMD_FIGHTHISTORYLIST_REQ") or 1441
local rspId = field(rawget(_G, "M"), "SCID_CMD_FIGHTHISTORYLIST_RSP")
or field(rawget(_G, "M"), "CSID_CMD_FIGHTHISTORYLIST_RSP") or 1442
while #histQueue < 2 do
local base, target
for _, key in ipairs(batch.order) do
if not batch.history[key] and not batch.histAttempted[key] then
base = key; target = batch.wanted[key]; break
end
end
if not base or not target then break end
local packed, msg = pcall(function()
local pkg = network:CreateDefaultCSPKG(reqId, {
FightHistoryListReq = {
Uid = target.uid,
LogicWorldID = target.world,
}
})
pcall(function()
pkg.stPkgData.stFightHistoryListReq.ullUid = target.uid
pkg.stPkgData.stFightHistoryListReq.dwLogicWorldID = target.world
end)
return pkg
end)
batch.histAttempted[base] = true
if packed and msg then
local entry = {
owner = batch,
base = base,
uidText = tostring(target.uid):gsub("%.0$", ""),
deadline = now + 0.85,
}
histQueue[#histQueue + 1] = entry
lastHistSendTime = now
local okSend = pcall(function()
network:SendLobbyMsg(msg, false, rspId, function(rsp)
pcall(observeHistoryReply, rsp)
end)
end)
if not okSend then
table.remove(histQueue)
break
end
end
end
end
function p.step(owner)
local batch=active
if dispatching or not batch or batch.owner~=owner or not alive(batch) then return end
batch.paused=nil
populateLocalSelf(batch)
local sentThisHook = 0
for _,key in ipairs(batch.order) do
if not batch.loaded[key] and not batch.attempted[key] and not p.records[key..":0:0"] then
local now = clock()
if sentThisHook == 0 and (not lastSendTime or (now and now >= lastSendTime + SEND_GAPS[1])) then
for _=1,4 do
if not stepOne(owner,true) then break end
sentThisHook = sentThisHook + 1
if active~=batch or batch.closed then return end
end
end
pcall(stepHistory, owner)
return
end
end
stepOne(owner,false)
pcall(stepHistory, owner)
end
function p.maintain()
if active and alive(active) then expire(clock()) end
end
function p.endRoom(owner)
if active and active.owner==owner then release() end
end
function p.stop(owner)
if attached==owner then attached=nil end
if active and active.owner==owner then release() else restoreIfQuiet() end
end
rawset(_G,registryKey,p)
return p
end
local session
local profileNames, profileOwner
local function field(object, ...)
if object == nil then return nil end
for i = 1, select("#", ...) do
local key = select(i, ...)
local ok, value = pcall(function() return object[key] end)
if ok and value ~= nil then return value end
end
end
local function number(value)
return tonumber(value) or tonumber(field(value, "value__"))
end
local function clean(value)
return (tostring(value or ""):gsub("[%c]", " "))
end
local function countdown(view)
local timer = field(view, "CoundownTime")
if timer and timer:IsRunning() then return timer end
if not view then return nil end
local ok, child = pcall(function()
return view:GetComponentInChildren(typeof(
CS.Assets.Scripts.GameSystem.MatchingConfirmBoxHolidayBGView))
end)
timer = ok and field(child, "CoundownTime")
if timer and timer:IsRunning() then return timer end
end
local masterKey, masterStartAt = nil, nil
local function findMasterConfirmForm()
local uiMgrCls = field(field(field(field(CS, "Assets"), "Scripts"), "UI"), "CUIManager")
local uiMgr = uiMgrCls and (field(uiMgrCls, "instance") or (type(field(uiMgrCls, "GetInstance")) == "function" and select(2, pcall(uiMgrCls.GetInstance)) or nil))
if not uiMgr then return nil end
local paths = {}
local p1 = field(N.CMatchingSystem, "PATH_MASTER_MATCHING_CONFIRMBOX")
if type(p1) == "string" and p1 ~= "" then paths[#paths + 1] = p1 end
paths[#paths + 1] = "UGUI/Form/System/PvP/Matching/Form_MasterMatchingConfirmBox.prefab"
for i = 1, #paths do
local okF, f = pcall(function() return uiMgr:GetForm(paths[i]) end)
if okF and f ~= nil then return f end
end
return nil
end
local function readTimerSeconds(timer)
if not timer then return nil end
local okC, current = pcall(function() return number(timer:GetCurrentTime()) end)
if not okC or not current then return nil end
local mode = field(timer, "m_timerType")
if number(mode) == 1 or tostring(mode) == "CountDown" then
return current
elseif number(field(timer, "m_totalTime")) then
return number(field(timer, "m_totalTime")) - current
end
return nil
end
local function state()
local matching = field(N.CMatchingSystem, "instance")
local found=field(matching,"IsMatchSucess")
if found==false then masterKey, masterStartAt = nil, nil; return nil,"closed" end
if found~=true then return nil,"pending" end
local room = field(field(N.CRoomSystem, "instance"), "roomInfo")
local id = number(field(room, "dwRoomID"))
local seq = number(field(room, "dwRoomSeq"))
if not id or id==0 or not seq then return nil,"pending" end
local me = room:GetSelfMemberInfo()
if not me then return nil,"pending" end
local keyStr = tostring(id).."/"..tostring(seq)
local seconds
local isMaster = false
local ok, info = pcall(function()
return N.CMatchingSystem.GetMatchingConfirmBoxHolidayView(false)
end)
local holidayShown = (ok and info ~= nil) and field(field(info,"gameObject"),"activeInHierarchy") or nil
if holidayShown == true then
seconds = readTimerSeconds(countdown(info))
else
local okM, mm = pcall(function() return room:IsMasterMatchingMode() == true end)
local mForm = findMasterConfirmForm()
local mShown = (mForm ~= nil) and field(field(mForm, "gameObject"), "activeInHierarchy") or nil
if mShown == true or (okM and mm == true and mShown ~= false) then
isMaster = true
if mForm ~= nil then
local mTimer = field(mForm, "CoundownTime")
if not (mTimer and mTimer:IsRunning()) then
local okT, ct = pcall(function()
local tCls = CS.Assets.Scripts.UI.CUITimerScript
return tCls and mForm:GetComponentInChildren(typeof(tCls)) or nil
end)
if okT and ct and ct:IsRunning() then mTimer = ct end
end
seconds = readTimerSeconds(mTimer)
end
if not seconds then
local nowT = number(field(field(CS.UnityEngine, "Time"), "realtimeSinceStartup")) or 0
if masterKey ~= keyStr then masterKey, masterStartAt = keyStr, nowT end
seconds = math.max(0, 20 - (nowT - (masterStartAt or nowT)))
if seconds <= 0 then return nil, "closed" end
end
else
if holidayShown == false or mShown == false then return nil,"closed" end
return nil,"pending"
end
end
return {
key=keyStr, id=id, seq=seq, isMaster=isMaster,
matching=matching, room=room, me=me, seconds=seconds,
total=number(field(matching, "currentMapPlayerNum")),
selfConfirmed=field(me, "HaveConfirm") == true,
}
end
local function profileCall(method,...)
local fn=field(profileNames,method)
if type(fn)~="function" then return false end
return pcall(fn,profileOwner,...)
end
local function nameText(value)
if type(value)~="string" or #value>2048 then return "" end
value=clean(value:gsub("%z+$",""))
local length=field(rawget(_G,"utf8"),"len")
if type(length)=="function" then
local ok,count=pcall(length,value)
if not ok or not count then return "" end
end
return value:find("%S") and value or ""
end
local function uidText(value)
if value==nil then return "" end
local ok,text=pcall(tostring,value)
if not ok then return "" end
text=text:gsub("%.0$","")
return text:match("^%d+$") and text or ""
end
local function laneValue(value)
local lane=number(value)
return lane and lane==math.floor(lane) and lane>=1 and lane<=6 and lane or nil
end
local function laneFromFlags(value)
local flags=number(value)
if not flags or flags~=math.floor(flags) or flags<0 or flags>4294967295 then return nil end
if flags==62 then return 6 end
for lane=1,5 do if math.floor(flags/2^lane)%2==1 then return lane end end
end
local function ownerParts(owner)
if type(owner)~="string" then return end
local kind,uid,world=owner:match("^([un]):(%d+):(-?%d+)$")
if uid then return uid,tonumber(world),kind=="n" and 2 or 1 end
end
local function ownerMatches(owner,uid,world,kind)
local other,otherWorld,otherKind=ownerParts(owner)
if not other or (kind and kind~=0 and kind~=otherKind) then return false end
if otherKind==2 and kind==2 and (other=="0" or
(uid~="" and uid==other and world==0)) then return true end
if uid~="" and uid~=other then return false end
return world==nil or otherWorld==world
end
local nativeRoom
local function setNativeNames(id,seq,values)
local room=field(field(N.CRoomSystem,"instance"),"roomInfo")
if type(values)~="table" or number(field(room,"dwRoomID"))~=id
or number(field(room,"dwRoomSeq"))~=seq then return "names_stale" end
local current=nativeRoom and nativeRoom.id==id and nativeRoom.seq==seq and nativeRoom
or {id=id,seq=seq,values={}}
local merged={}
for key,value in pairs(current.values)do merged[key]=value end
local retired={}
for key,value in pairs(values)do
if type(key)=="string" and type(value)=="string" and value~="" then
local prefix,slot=key:match("^([oa]):(.+)$")
if prefix and merged[key]~=value then
retired[merged[key] or ""]=true
merged[(prefix=="o" and "p:" or "c:")..slot]=nil
merged[(prefix=="o" and "l:" or "b:")..slot]=nil
end
if prefix then merged[key]=clean(value) end
end
end
for owner in pairs(retired)do
local stillOwned=false
for key,value in pairs(merged)do
if key:match("^[oa]:") and value==owner then stillOwned=true;break end
end
local uid,world=ownerParts(owner)
if uid and not stillOwned then merged["u:"..uid..":"..string.format("%.0f",world)]=nil end
end
for key,value in pairs(values)do
if type(key)=="string" and type(value)=="string" and value~="" then
if key:match("^[pcu]:") then
local name=nameText(value)
if name~="" then merged[key]=name end
elseif key:match("^[lb]:") then
local lane=laneValue(value)
if lane then merged[key]=tostring(lane) end
elseif key:match("^[oa]:") then merged[key]=clean(value) end
end
end
nativeRoom={id=id,seq=seq,values=merged}
return "names_ok"
end
local function nativeBasics(active,camp,side,pos,uid,world,kind)
if not nativeRoom or nativeRoom.id~=active.id or nativeRoom.seq~=active.seq then return "",nil end
local values=nativeRoom.values
local campSlot=tostring(camp)..":"..tostring(pos)
local sideSlot=tostring(side)..":"..tostring(pos)
local name,lane="",nil
local contradicted=false
local globalAllowed=kind~=2
for _,keys in ipairs({{"a:","c:","b:",campSlot},{"o:","p:","l:",sideSlot}})do
local owner=values[keys[1]..keys[4]]
if owner then
if ownerMatches(owner,uid,world,kind) then
local _,_,ownerKind=ownerParts(owner)
if ownerKind==2 then globalAllowed=false end
if name=="" then name=nameText(values[keys[2]..keys[4]]) end
lane=lane or laneValue(values[keys[3]..keys[4]])
else contradicted=true end
end
end
if name=="" and globalAllowed and not contradicted and uid~="" and uid~="0" then
if world~=nil then name=nameText(values["u:"..uid..":"..string.format("%.0f",world)])
else
local found,ambiguous="",false
for key,value in pairs(values)do
if key:match("^u:"..uid..":%-?%d+$") then
local candidate=nameText(value)
if candidate~="" then
if found~="" then ambiguous=true;break end
found=candidate
end
end
end
if not ambiguous then name=found end
end
end
return name,lane
end
local function sameBasicOwner(old,item,uid,world,kind)
if not old then return false end
if old.uid~="" and uid~="" and old.uid~=uid then return false end
if old.world~=nil and world~=nil and old.world~=world then return false end
if old.kind and old.kind~=0 and kind and kind~=0 and old.kind~=kind then return false end
if uid=="" or uid=="0" or old.uid=="" or old.uid=="0" then return old.item==item end
return true
end
local function readMember(active,item,camp,side,index)
local uid=uidText(field(item,"ullUid"))
local world=number(field(item,"iLogicWorldID"))
local kind=number(field(item,"RoomMemberType"))
local pos=number(field(item,"dwPosOfCamp")) or index
local slot=tostring(side)..":"..tostring(pos)
local values=nativeRoom and nativeRoom.id==active.id and nativeRoom.seq==active.seq and nativeRoom.values
local nativeOwner=values and (values["a:"..camp..":"..pos] or values["o:"..side..":"..pos])
local old=session.basic[slot]
if not sameBasicOwner(old,item,uid,world,kind) or
(old and nativeOwner and old.nativeOwner and nativeOwner~=old.nativeOwner) or
(old and nativeOwner and not ownerMatches(nativeOwner,old.uid,old.world,old.kind)) then old=nil end
local nativeName,nativeLane=nativeBasics(active,camp,side,pos,uid,world,kind)
local direct=nameText(field(item,"MemberName"))
local name=nativeName~="" and nativeName or direct
if name=="" and old then name=old.name end
local lane=laneFromFlags(field(item,"dwSvrAllocLaneFlag")) or nativeLane or (old and old.lane)
local rank,games,winRate,mmr,recentWr,streak,form="","","","","","",""
if active.profilesReady then
local ok,recovered=profileCall("resolve",item,side,index)
if name=="" and ok then name=nameText(recovered) end
local ok,value=profileCall("rank",item)
if ok and type(value)=="string" then rank=clean(value) end
local ok,total,rate=profileCall("statistics",item)
if ok then
if type(total)=="string" then games=clean(total) end
if type(rate)=="string" then winRate=clean(rate) end
end
local ok,eloVal=profileCall("mmr",item)
if ok and type(eloVal)=="string" then mmr=clean(eloVal) end
local ok,rWr,rSt,rFm=profileCall("history",item)
if ok then
if type(rWr)=="string" then recentWr=clean(rWr) end
if type(rSt)=="string" then streak=clean(rSt) end
if type(rFm)=="string" then form=clean(rFm) end
end
end
if kind == 2 and (uid == "" or uid == "0") then
if name == "" then name = "Máy" end
if rank == "" then rank = "—" end
if games == "" then games = "—" end
if winRate == "" then winRate = "—" end
if mmr == "" then mmr = "—" end
if streak == "" then streak = "—" end
end
session.basic[slot]={item=item,uid=uid,world=world,kind=kind,name=name,lane=lane,nativeOwner=nativeOwner}
local myUid=uidText(field(active.me,"ullUid"))
return {side=side,name=name,lane=lane,rank=rank,games=games,winRate=winRate,
mmr=mmr,recentWr=recentWr,streak=streak,form=form,
item=item,uid=uid,world=world,kind=kind,camp=camp,pos=pos,
token=slot..":"..uid..":"..tostring(world),
mine=item==active.me or (uid~="" and uid~="0" and uid==myUid),
ready=field(item,"HaveConfirm")==true}
end
local function fallbackMember(active,camp,side,pos,old)
local values=nativeRoom and nativeRoom.id==active.id and nativeRoom.seq==active.seq and nativeRoom.values
local owner=values and (values["a:"..camp..":"..pos] or values["o:"..side..":"..pos])
if old and (not owner or ownerMatches(owner,old.uid,old.world,old.kind)) then return old end
local uid,world,kind=ownerParts(owner)
if not uid then return end
local name,lane=nativeBasics(active,camp,side,pos,uid,world,kind)
return {side=side,name=name,lane=lane,rank="",games="",winRate="",uid=uid,world=world,
kind=kind,camp=camp,pos=pos,token=tostring(side)..":"..pos..":"..owner,
mine=uid~="0" and uid==uidText(field(active.me,"ullUid")),ready=false}
end
local function readCamp(active,camp,side,rows)
local ok,list=pcall(function()return active.room:GetMemberInfos(camp)end)
local count=ok and number(field(list,"Count"))
if count then count=math.max(0,math.min(5,math.floor(count))) end
local previous=session.rows[side] or {}
local current={}
for index=0,4 do
local item
if count and index<count then
item=field(list,index)
if not item and type(field(list,"get_Item"))=="function" then
local ok,value=pcall(function()return list:get_Item(index)end)
if ok then item=value end
end
end
local row
if item then row=readMember(active,item,camp,side,index)
else
local missing=not count or count==0 or index<count
local old=missing and previous[index] or nil
row=fallbackMember(active,camp,side,index,old)
if missing or row then active.basicPending=true end
end
if row then
current[index]=row;rows[#rows+1]=row
if row.name~="" then session.names.named=session.names.named+1 end
if row.rank~="" then session.names.ranked=session.names.ranked+1 end
end
end
session.rows[side]=current
end
local function publishRows(active,rows)
local expected=math.max(#rows,active.total or 0)
local ok,batch=profileCall("batch")
if #rows<expected or active.basicPending or not ok or batch=="loading" then return "loading" end
local rankMissing=false
for _,row in ipairs(rows) do
if row.name=="" then return "loading" end
if row.rank=="" then rankMissing=true end
end
return rankMissing and "partial" or "ready"
end
local function poll(collect)
local active,availability = state()
if not active and availability=="pending" then return "pending" end
if not active then
profileCall("endRoom")
session = nil
return "idle"
end
if not session or session.key ~= active.key then
session = {key=active.key,basic={},rows={},camps={}}
end
if session.acted or active.selfConfirmed or (active.seconds and active.seconds <= 0) then
profileCall("endRoom")
return "idle"
end
active.profilesReady=profileCall("begin",active)
session.names = {named=0, ranked=0}
local rows = {}
local ok,camp=pcall(function()return active.room:GetSelfCamp()end)
camp=ok and number(camp) or session.camps.self
local ok,enemy=pcall(function()return active.room:GetEnemyCamp(camp)end)
enemy=ok and number(enemy) or session.camps.enemy
if not camp or not enemy or camp<=0 or enemy<=0 or camp==enemy then return "pending" end
session.camps={self=camp,enemy=enemy}
readCamp(active,enemy,0,rows)
readCamp(active,camp,1,rows)
local revision=field(profileNames,"revision")
if collect~=false and active.profilesReady then profileCall("step") end
if not session or session.acted then return "idle" end
local current,availability=state()
if not current and availability=="pending" then return "pending" end
if not current or current.key~=active.key or current.selfConfirmed
or (current.seconds and current.seconds<=0) then
profileCall("endRoom")
return "idle"
end
if revision ~= field(profileNames,"revision") then
active.profilesReady=profileCall("begin",active)
session.names={named=0,ranked=0}
rows={}
readCamp(active,enemy,0,rows)
readCamp(active,camp,1,rows)
end
local presentation=publishRows(active,rows)
local ready = 0
local rowText = {}
for _, row in ipairs(rows) do
if row.ready then ready = ready + 1 end
rowText[#rowText+1] = table.concat({
tostring(row.side), row.name, row.lane and tostring(row.lane) or "",
row.mine and "1" or "0", row.rank, row.games, row.winRate,
row.ready and "1" or "0", row.mmr or "", row.recentWr or "",
row.streak or "", row.form or "",
}, "\t")
end
local live = active.seconds and active.seconds > 0
local header = table.concat({
"room", active.key, live and tostring(math.ceil(active.seconds)) or "",
tostring(ready), live and "1" or "0", tostring(math.max(#rows, active.total or 0)), presentation,
tostring(session.names.named).."/"..tostring(math.max(#rows,active.total or 0)),
}, "\t")
return header.."\n"..table.concat(rowText, "\n")
end
local function act(action, key)
if action ~= "confirm" and action ~= "cancel" and action ~= "close" then return "stale" end
local active = state()
if not active or not session or active.key ~= key or session.key ~= key
or session.acted or active.selfConfirmed then
return "stale"
end
session.acted = true
profileCall("endRoom")
if action == "close" then return "idle" end
if not active.seconds or active.seconds <= 0 then return "stale" end
if action == "cancel" then return "cancel_requested" end
if action == "confirm" then
pcall(function() active.matching:ConfirmGame() end)
if active.isMaster and field(active.me, "HaveConfirm") ~= true then
pcall(function() N.CMatchingSystem.SendMatchingConfirm() end)
end
return "confirmed"
end
return "stale"
end
local profileOK,profile = pcall(matchProfileNameManager,field,number,clean)
profileNames = profileOK and profile or nil
profileOwner = {canCheck=function(key)
if not session or session.acted or session.key~=key then return false end
local current,availability=state()
if not current and availability=="pending" then return nil end
return current~=nil and current.key==key and not current.selfConfirmed
and (not current.seconds or current.seconds>0)
end}
profileCall("attach")
rawset(_G, "__lwsMatchTrial", {
poll=poll,
nativeNames=setNativeNames,
act=act,
stop=function()
profileCall("stop")
session = nil
nativeRoom = nil
end,
})
return "ok"
end
local ok, result = pcall(_z65)
if not ok then return nil, tostring(result) end
local runtime = rawget(_G, '__lwsMatchTrial')
if type(runtime) ~= 'table' or type(runtime.poll) ~= 'function' or type(runtime.act) ~= 'function' then
return nil, 'Thiếu bộ đọc trận LWS2K6'
end
scoutRuntime = runtime
return runtime
end
local function lwsReconnectMethod(connector)
local system = CS.System
local flags = system.Enum.Parse(typeof(system.Reflection.BindingFlags),
'DeclaredOnly, Public, NonPublic, Instance')
local typ = connector:GetType()
for _ = 1, 16 do
if not typ then break end
local methods = typ:GetMethods(flags)
for index = 0, methods.Length - 1 do
local method = methods[index]
if tostring(method.Name) == '_CustomReconnect'
and not method.IsStatic and method:GetParameters().Length == 0 then return method end
end
typ = typ.BaseType
end
end
local function lwsInvokeReconnect(method, connector)
local system = CS.System
local defaults = system.Enum.Parse(typeof(system.Reflection.BindingFlags), 'Default')
local args = system.Array.CreateInstance(typeof(system.Object), 0)
return method:Invoke(connector, defaults, nil, args, nil)
end
function lwsExt.createFloV1Combo(isActiveFn)
local M = {
heroId = 0,
nextHeroScan = 0,
nextTick = 0,
ref = nil,
bsType = nil,
giType = nil,
fightForm = nil,
joyScript = nil,
ffJoyFld = nil,
joyRef = nil,
worldType = nil,
camBasisAt = 0,
camUx = 1, camUz = 0, camVx = 0, camVz = 1, camDet = 1,
autoMoving = false,
lastS1At = 0,
lastS2At = 0,
lastS3At = 0,
lastLungeAt = 0,
pendingS2 = false,
aaSent = false,
prevTargetId = 0,
prevTx = nil,
prevTz = nil,
prevTt = 0,
velX = 0,
velZ = 0,
knownFlowerIds = {},
knownFlowerCount = 0,
s1WatchUntil = 0,
s1TargetX = nil,
s1TargetZ = nil,
seenPreCast = {},
status = 'Đang tắt',
}
local FLO_HERO_ID = 521
local SEARCH_RANGE2 = 7.7 * 7.7
local S1_RANGE2 = 7.5 * 7.5
local S3_RANGE2 = 7.2 * 7.2
local LUNGE_RANGE2 = 5.5 * 5.5
local S2_RANGE2 = 4.9 * 4.9
local FLOWER_RANGE2 = 7.5 * 7.5
local S1_SPEED = 19.2
local S1_DELAY = 0.033
-- FILL/VERIFY in-game nếu bản 1.64.1 dùng ConfigId riêng cho hoa Florentino
local FLOWER_CFG_IDS = {
[52110] = true, [52111] = true, [52112] = true, [52113] = true,
[52120] = true, [52121] = true, [52190] = true, [52191] = true,
}
local function safe(o, k)
if o == nil then return nil end
local ok, v = pcall(function() return o[k] end)
return ok and v or nil
end
local function safeCall(fn)
local ok, a, b = pcall(fn)
if ok then return a, b end
return nil
end
local function tryTypeof(x)
if x == nil then return nil end
local ok, t = pcall(typeof, x)
return ok and t or nil
end
local function readCrypticInt(v)
if v == nil then return nil end
local n = tonumber(v)
if n ~= nil and n == n then return n end
local s = tonumber(tostring(v))
if s ~= nil and s == s then return s end
local nv = safe(v, 'nValue')
if nv ~= nil then
local nn = tonumber(nv)
if nn ~= nil and nn == nn then return nn end
end
return nil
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
if not ok or not arr then ok, arr = pcall(function() return t:GetMethods() end) end
if not ok or not arr then return nil end
local len = tonumber(safe(arr, 'Length')) or 0
for i = 0, len - 1 do
local m = arr[i]
if m and safe(m, 'Name') == name then
if paramCount == nil then return m end
local okP, ps = pcall(function() return m:GetParameters() end)
if okP and ps and (tonumber(safe(ps, 'Length')) or -1) == paramCount then return m end
end
end
return nil
end
local function findField(t, name, isStatic)
if not t then return nil end
local mask = isStatic and 56 or 52
local ok, f = pcall(function() return t:GetField(name, enumFlags(mask)) end)
if ok and f then return f end
return nil
end
local function findProp(t, name, isStatic)
if not t then return nil end
local mask = isStatic and 56 or 52
local ok, p = pcall(function() return t:GetProperty(name, enumFlags(mask)) end)
if ok and p then return p end
return nil
end
local function unwrapHandle(h)
if h == nil then return nil end
if safe(h, 'HasValue') == false then return nil end
return safe(h, 'handle') or h
end
local function readPosXYZ(actor)
local tf = safe(actor, 'myTransform')
local p = tf and safe(tf, 'position') or nil
if p then
local x, y, z = tonumber(safe(p, 'x')), tonumber(safe(p, 'y')) or 0, tonumber(safe(p, 'z'))
if x and z and x == x and z == z then return x, y, z end
end
local loc = safe(actor, 'location')
if loc then
local x, y, z = tonumber(safe(loc, 'x')), tonumber(safe(loc, 'y')) or 0, tonumber(safe(loc, 'z'))
if x and z and x == x and z == z then return x * 0.001, y * 0.001, z * 0.001 end
end
return nil
end
local function readPosXZ(actor)
local x, _, z = readPosXYZ(actor)
if x and z then return x, z end
return nil
end
local function resolveBattleSystem()
local gs = safe(safe(safe(CS, 'Assets'), 'Scripts'), 'GameSystem')
local bsCls = gs and safe(gs, 'CBattleSystem') or nil
if bsCls and tryTypeof(bsCls) then
local inst = safe(bsCls, 'instance')
if inst ~= nil then return inst end
local getInst = safe(bsCls, 'GetInstance')
if getInst ~= nil then
inst = safeCall(getInst)
if inst ~= nil then return inst end
end
end
local bt = M.bsType
if not bt then
bt = (bsCls and tryTypeof(bsCls))
or safeCall(function() return CS.System.Type.GetType('Assets.Scripts.GameSystem.CBattleSystem, Assembly-CSharp') end)
M.bsType = bt
end
if not bt then return nil end
local ok, inst = pcall(function()
local p = findProp(bt, 'instance', true) or findProp(bt, 'Instance', true)
if p then local v = p:GetValue(nil, nil); if v ~= nil then return v end end
local m = findMethod(bt, 'GetInstance', 0, true) or findMethod(bt, 'get_instance', 0, true)
if m then local v = m:Invoke(nil, nil); if v ~= nil then return v end end
local f = findField(bt, 's_instance', true)
if f then return f:GetValue(nil) end
return nil
end)
return (ok and inst) or nil
end
local function _z70(bs)
if not bs then M.fightForm = nil; return nil end
local ff = safe(bs, 'FightForm')
if not ff then
local ok, v = pcall(function()
local bt = bs:GetType()
local m = findMethod(bt, 'get_FightForm', 0, false)
if m then return m:Invoke(bs, nil) end
local f = findField(bt, '_battleForm', false)
if f then return f:GetValue(bs) end
return nil
end)
if ok then ff = v end
end
if not ff then M.fightForm = nil; return nil end
if M.fightForm ~= ff then
M.fightForm = ff
M.joyScript = nil
M.ffJoyFld = nil
M.joyRef = nil
end
local btnMgr = safe(ff, 'm_skillButtonManager')
if not btnMgr then
local ok, v = pcall(function()
local ft = ff:GetType()
local m = findMethod(ft, 'get_m_skillButtonManager', 0, false)
if m then return m:Invoke(ff, nil) end
local f = findField(ft, '<m_skillButtonManager>k__BackingField', false)
if f then return f:GetValue(ff) end
return nil
end)
if ok then btnMgr = v end
end
return btnMgr
end
local function resolveGameInput()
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
if p then local v = p:GetValue(nil, nil); if v ~= nil then return v end end
local m = findMethod(gt, 'GetInstance', 0, true) or findMethod(gt, 'get_instance', 0, true)
if m then local v = m:Invoke(nil, nil); if v ~= nil then return v end end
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
if type(pv) == 'number' then return pv >= 0 end
if safe(pv, 'HasValue') == true then
local v = tonumber(safe(pv, 'Value'))
if v ~= nil then return v >= 0 end
return true
end
end
end
return false
end
if not gi then return false end
local mv = safe(gi, 'MoveInput')
if mv == nil then return false end
local mx = tonumber(safe(mv, 'x')) or 0
local mz = tonumber(safe(mv, 'z')) or 0
return (mx * mx + mz * mz) > 100
end
local function sendMoveToward(gi, worldDirX, worldDirZ, now)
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
local sx = (worldDirX * M.camVz - worldDirZ * M.camVx) / det
local sy = (M.camUx * worldDirZ - M.camUz * worldDirX) / det
local mag = math.sqrt(sx * sx + sy * sy)
if mag < 1e-6 or mag ~= mag then return false end
sx, sy = sx / mag, sy / mag
return pcall(function()
gi:SendMoveDirection(CS.UnityEngine.Vector2(0, 0), CS.UnityEngine.Vector2(sx, sy))
end)
end
local function stopAutoMove(gi, manualMove)
if not M.autoMoving then return end
M.autoMoving = false
if gi and not manualMove then
pcall(function() gi:SendStopMove(nil, true) end)
end
end
local function resolveWorld()
local ok, w = pcall(function()
local bl = CS.Assets.Scripts.GameLogic.BattleLogic
if bl and bl.instance then return bl.instance:GetCurWorld() end
return nil
end)
if ok and w then return w end
local ok2, w2 = pcall(function() return CS.NucleusDrive.Logic.LLogicCore.instance:GetWorld() end)
return (ok2 and w2) or nil
end
local function isFlowerActor(a)
local meta = safe(a, 'TheActorMeta')
local cid = tonumber(safe(meta, 'ConfigId')) or tonumber(safe(a, 'ConfigId')) or 0
if cid > 0 and FLOWER_CFG_IDS[cid] then return true end
local nm = safe(a, 'Name') or safe(safe(a, 'gameObject'), 'name')
if type(nm) == 'string' then
local lo = nm:lower()
if (lo:find('521', 1, true) or lo:find('flo', 1, true)) and (lo:find('hoa', 1, true) or lo:find('flower', 1, true) or lo:find('rose', 1, true) or lo:find('petal', 1, true)) then
return true
end
end
return false
end
local function snapshotActorsNear(am, gmgr, host)
M.seenPreCast = {}
local function mark(list)
if not list then return end
local cnt = tonumber(safe(list, 'Count')) or 0
for i = 0, math.min(cnt, 64) - 1 do
local a = unwrapHandle(list[i])
if a and a ~= host then
local id = tonumber(safe(a, 'ObjID')) or 0
if id > 0 then M.seenPreCast[id] = true end
end
end
end
if am then mark(safe(am, 'MonsterActors')); mark(safe(am, 'SpecialActors')) end
if gmgr then mark(safe(gmgr, 'BulletActors')) end
end
local function findNearestFlower(am, gmgr, host, myX, myZ, now)
local bestX, bestZ, bestD2 = nil, nil, FLOWER_RANGE2
if M.knownFlowerCount > 48 then M.knownFlowerIds = {}; M.knownFlowerCount = 0 end
local watching = (now <= M.s1WatchUntil) and M.s1TargetX ~= nil
local function scanList(list, isBullet)
if not list then return end
local cnt = tonumber(safe(list, 'Count')) or 0
for i = 0, math.min(cnt, 64) - 1 do
local a = unwrapHandle(list[i])
if a and a ~= host and safe(a, 'isRecycled') ~= true then
local aid = tonumber(safe(a, 'ObjID')) or 0
local matched = (aid > 0 and M.knownFlowerIds[aid]) or isFlowerActor(a)
local ax, az = readPosXZ(a)
if ax and az then
if (not matched) and watching and aid > 0 and not M.seenPreCast[aid] then
local dtx, dtz = ax - M.s1TargetX, az - M.s1TargetZ
if (dtx * dtx + dtz * dtz) <= 25.0 then
local ctrl = safe(a, 'ActorControl')
local isDead = ctrl and (safe(ctrl, 'IsDeadState') == true or safe(ctrl, 'IsFakeDead') == true)
if not isDead then
matched = true
M.knownFlowerIds[aid] = true
M.knownFlowerCount = M.knownFlowerCount + 1
end
end
end
if matched then
local dx, dz = ax - myX, az - myZ
local d2 = dx * dx + dz * dz
if d2 > 0.25 and d2 < bestD2 then
bestD2 = d2; bestX = ax; bestZ = az
end
end
end
end
end
end
if am then
scanList(safe(am, 'MonsterActors'), false)
scanList(safe(am, 'SpecialActors'), false)
end
if gmgr then
scanList(safe(gmgr, 'BulletActors'), true)
end
return bestX, bestZ, bestD2
end
local function _z1c(hl, am)
local hp = hl and safe(hl, 'hostPlayer') or nil
if hp then
local host = unwrapHandle(safe(hp, 'CaptainLinker'))
if host and safe(host, 'TheActorMeta') ~= nil then return host end
host = unwrapHandle(safe(hp, 'Captain'))
if host and safe(host, 'TheActorMeta') ~= nil then return host end
end
local hList = am and safe(am, 'HeroActors') or nil
if hList then
local cnt = tonumber(safe(hList, 'Count')) or 0
for i = 0, math.min(cnt, 20) - 1 do
local a = unwrapHandle(hList[i])
if a then
local okH, isHost = pcall(function() return a:IsHostPlayer() end)
if okH and isHost == true then return a end
end
end
end
return nil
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
local ok3, map = pcall(function()
return {
[0] = CS.System.Enum.ToObject(t, 0),
[1] = CS.System.Enum.ToObject(t, 1),
[2] = CS.System.Enum.ToObject(t, 2),
[3] = CS.System.Enum.ToObject(t, 3),
}
end)
if ok3 and map then M.slotEnum = map end
return M.slotEnum
end
local function ensureRef(btnMgr, sampleSlot, skillCtrl)
if M.ref and M.ref.ready then return M.ref end
if not btnMgr or not sampleSlot then return nil end
pcall(function()
local objType = typeof(CS.System.Object)
local R = M.ref or {
defaultFlags = enumFlags(0),
args0 = CS.System.Array.CreateInstance(objType, 0),
args1 = CS.System.Array.CreateInstance(objType, 1),
args2 = CS.System.Array.CreateInstance(objType, 2),
}
local bt = btnMgr:GetType()
if not R.sendAttack then R.sendAttack = findMethod(bt, 'SendUseCommonAttack', 2, false) end
if not R.reqUseSlot then R.reqUseSlot = findMethod(bt, 'RequestUseSkillSlot', 1, false) end
if not R.readyUseSlot then R.readyUseSlot = findMethod(bt, 'ReadyUseSkillSlot', 1, false) end
if not M.slotEnum and R.reqUseSlot then
local okP, ps = pcall(function() return R.reqUseSlot:GetParameters() end)
if okP and ps and (tonumber(safe(ps, 'Length')) or 0) >= 1 then
local pt = safe(ps[0], 'ParameterType')
if pt then
local okM, map = pcall(function()
return {
[0] = CS.System.Enum.ToObject(pt, 0),
[1] = CS.System.Enum.ToObject(pt, 1),
[2] = CS.System.Enum.ToObject(pt, 2),
[3] = CS.System.Enum.ToObject(pt, 3),
}
end)
if okM and map then M.slotEnum = map end
end
end
end
if not M.slotEnum then ensureSlotEnums() end
local st = sampleSlot:GetType()
if not R.sendUseSkill then R.sendUseSkill = findMethod(st, 'SendRequestUseSkill', 0, false) end
if not R.sendUseSkillDir then R.sendUseSkillDir = findMethod(st, 'SendRequestUseSkillDir', 0, false) end
if not R.reqUseSkill then R.reqUseSkill = findMethod(st, 'RequestUseSkill', 0, false) end
if skillCtrl and not R.ctrlReqSlot then
local sct = skillCtrl:GetType()
R.ctrlReqSlot = findMethod(sct, 'RequestUseSkillSlot', 1, false)
end
R.ready = (R.sendUseSkill ~= nil or R.reqUseSlot ~= nil or R.reqUseSkill ~= nil)
M.ref = R
end)
return (M.ref and M.ref.ready) and M.ref or nil
end
local function sendCommonAttack(btnMgr, startVal, targetId)
local tid = targetId or 0
local ok = pcall(function() btnMgr:SendUseCommonAttack(startVal, tid) end)
if ok then return true end
local R = M.ref
if R and R.sendAttack then
return pcall(function()
R.args2:SetValue(CS.System.Convert.ToSByte(startVal), 0)
R.args2:SetValue(CS.System.Convert.ToUInt32(tid), 1)
R.sendAttack:Invoke(btnMgr, R.defaultFlags, nil, R.args2, nil)
end)
end
return false
end
local function getSlot(skillCtrl, idx)
local arr = safe(skillCtrl, 'SkillSlotArray')
if arr then
local ok, s = pcall(function() return arr[idx] end)
if ok and s ~= nil then return s end
end
return nil
end
local function slotReady(slot)
if not slot then return false end
local okL, lvl = pcall(function() return slot:GetSkillLevel() end)
if okL and tonumber(lvl) and tonumber(lvl) <= 0 then return false end
local okEn, en = pcall(function() return slot:IsEnableSkillSlot() end)
if okEn and en == false then return false end
local eng = safe(slot, 'IsEnergyEnough')
if eng == false then return false end
local cdReady = safe(slot, 'IsCDReady')
if cdReady == false then return false end
local cd = readCrypticInt(safe(slot, 'CurSkillCD'))
if cd ~= nil then return cd <= 0 end
return cdReady == true
end
local function readSlotRealSkillID(slot)
if not slot then return 0 end
local rObj = safe(slot, 'RealSkillObj') or safe(slot, 'NextSkillObj')
if rObj then
local sid = readCrypticInt(safe(rObj, 'SkillID'))
if sid and sid > 0 then return sid end
end
return 0
end
local function _z75(slot)
if not slot then return 0 end
local rSid = readSlotRealSkillID(slot)
if rSid > 0 then return rSid end
local ok, v = pcall(function() return slot:GetCurSkillID() end)
local n = ok and readCrypticInt(v) or nil
if n and n > 0 then return n end
n = readCrypticInt(safe(slot, 'CurSkillID'))
if n and n > 0 then return n end
local sObj = safe(slot, 'SkillObj')
if sObj then
local sid = readCrypticInt(safe(sObj, 'SkillID'))
if sid and sid > 0 then return sid end
end
return 0
end
local function isSameCamp(a)
if not a then return true end
local okM, res = pcall(function() return a:IsHostCamp() end)
if okM and type(res) == 'boolean' then return res end
local prop = safe(a, 'IsHostCamp')
if type(prop) == 'boolean' then return prop end
return false
end
local function _z42(btnMgr, skillCtrl, slot, enumId, myX, myY, myZ, tx, ty, tz, targetActor)
local R = M.ref
if not slot or not R then return false end
local ind = safe(slot, 'skillIndicator')
local savedDir = ind and safe(ind, 'useSkillDirection') or nil
local savedPos = ind and safe(ind, 'useSkillPosition') or nil
if ind and tx and tz then
local dx, dz = tx - myX, tz - myZ
local d = math.sqrt(dx * dx + dz * dz)
if d > 0.15 then
local dirV = CS.UnityEngine.Vector3(dx / d, 0, dz / d)
pcall(function() ind.useSkillDirection = dirV end)
end
pcall(function() ind.useSkillPosition = CS.UnityEngine.Vector3(tx, ty or myY or 0, tz) end)
end
local ok = false
if M.aaSent and enumId ~= 1 then M.aaSent = false; sendCommonAttack(btnMgr, 0, 0) end
if R.sendUseSkill then
ok = pcall(function() R.sendUseSkill:Invoke(slot, R.defaultFlags, nil, R.args0, nil) end)
end
if (not ok) and R.sendUseSkillDir then
ok = pcall(function() R.sendUseSkillDir:Invoke(slot, R.defaultFlags, nil, R.args0, nil) end)
end
local se = M.slotEnum and M.slotEnum[enumId] or nil
if (not ok) and R.reqUseSlot and se then
ok = pcall(function()
R.args1:SetValue(se, 0)
R.reqUseSlot:Invoke(btnMgr, R.defaultFlags, nil, R.args1, nil)
end)
end
if (not ok) and R.reqUseSkill then
ok = pcall(function() R.reqUseSkill:Invoke(slot, R.defaultFlags, nil, R.args0, nil) end)
end
if (not ok) and R.ctrlReqSlot and skillCtrl and se then
ok = pcall(function()
R.args1:SetValue(se, 0)
R.ctrlReqSlot:Invoke(skillCtrl, R.defaultFlags, nil, R.args1, nil)
end)
end
if ind and savedDir ~= nil then pcall(function() ind.useSkillDirection = savedDir end) end
if ind and savedPos ~= nil then pcall(function() ind.useSkillPosition = savedPos end) end
return ok
end
local function findTarget(am, hl, host, hostId, myX, myZ)
local enemyCamp = hl and safe(hl, 'enemyCamp') or nil
local okH, hlist = pcall(function()
if enemyCamp ~= nil and am.GetCampHeroActors then
return am:GetCampHeroActors(enemyCamp)
end
return am.HeroActors
end)
if not okH then hlist = safe(am, 'HeroActors') end
local best, bestD2, bestX, bestZ, bestId = nil, SEARCH_RANGE2, nil, nil, 0
if hlist then
local cnt = tonumber(safe(hlist, 'Count')) or 0
for i = 0, math.min(cnt, 20) - 1 do
local a = unwrapHandle(hlist[i])
if a and a ~= host and safe(a, 'isRecycled') ~= true and not isSameCamp(a) and safe(a, 'bVisible') ~= false then
local aid = tonumber(safe(a, 'ObjID')) or 0
if aid ~= hostId then
local ctrl = safe(a, 'ActorControl')
local dead = ctrl and (safe(ctrl, 'IsDeadState') == true or safe(ctrl, 'IsFakeDead') == true)
if not dead then
local vc = safe(a, 'ValueComponent')
local hp = vc and readCrypticInt(safe(vc, 'actorHp')) or 1
if hp and hp > 0 then
local ax, az = readPosXZ(a)
if ax and az then
local dx, dz = ax - myX, az - myZ
local d2 = dx * dx + dz * dz
if d2 < bestD2 and d2 > 0.0001 then
bestD2 = d2; best = a; bestX = ax; bestZ = az; bestId = aid
end
end
end
end
end
end
end
end
if best then return best, bestD2, bestX, bestZ, bestId, true end
local mlist = safe(am, 'MonsterActors')
if mlist then
local cnt = tonumber(safe(mlist, 'Count')) or 0
bestD2 = LUNGE_RANGE2
for i = 0, math.min(cnt, 40) - 1 do
local a = unwrapHandle(mlist[i])
if a and a ~= host and safe(a, 'isRecycled') ~= true and not isSameCamp(a) and safe(a, 'bVisible') ~= false then
local ctrl = safe(a, 'ActorControl')
local dead = ctrl and (safe(ctrl, 'IsDeadState') == true or safe(ctrl, 'IsFakeDead') == true)
if not dead then
local vc = safe(a, 'ValueComponent')
local hp = vc and readCrypticInt(safe(vc, 'actorHp')) or 1
if hp and hp > 0 then
local ax, az = readPosXZ(a)
if ax and az then
local dx, dz = ax - myX, az - myZ
local d2 = dx * dx + dz * dz
if d2 < bestD2 and d2 > 0.0001 then
bestD2 = d2; best = a; bestX = ax; bestZ = az; bestId = tonumber(safe(a, 'ObjID')) or 0
end
end
end
end
end
end
end
if best then return best, bestD2, bestX, bestZ, bestId, false end
return nil
end
function M.reset()
M.heroId = 0; M.nextHeroScan = 0; M.pendingS2 = false
M.prevTargetId = 0; M.prevTx = nil; M.prevTz = nil; M.velX = 0; M.velZ = 0
M.s1WatchUntil = 0; M.knownFlowerIds = {}; M.knownFlowerCount = 0; M.seenPreCast = {}
if M.autoMoving then
local gi = resolveGameInput()
stopAutoMove(gi, false)
end
if M.aaSent then
M.aaSent = false
local bs = resolveBattleSystem()
local bm = _z70(bs)
if bm then sendCommonAttack(bm, 0, 0) end
end
M.status = 'Đang tắt'
end
function M.pulse(now)
if not isActiveFn or isActiveFn() ~= true then
if M.aaSent or M.pendingS2 then M.reset() end
M.status = 'Đang tắt'
return
end
if not now then return end
if M.heroId ~= 0 and M.heroId ~= FLO_HERO_ID then
if now < M.nextHeroScan and now >= M.nextHeroScan - 3.0 then return end
M.heroId = 0
end
if now < M.nextTick and now >= M.nextTick - 1.0 then return end
M.nextTick = now + 0.04
local ky = safe(CS, 'Kyrios')
local fw = ky and safe(ky, 'KyriosFramework')
local hl = fw and safe(fw, 'hostLogic')
local am = fw and safe(fw, 'actorManager')
local host = (am and _z1c(hl, am)) or nil
if not host or safe(host, 'isRecycled') == true then
if M.heroId ~= 0 then M.reset() end
M.status = 'Chờ vào trận'
M.nextTick = now + 0.45
return
end
if M.heroId == 0 or now >= M.nextHeroScan then
M.nextHeroScan = now + 2.0
local meta = safe(host, 'TheActorMeta')
local cfgId = tonumber(safe(meta, 'ConfigId')) or tonumber(safe(host, 'ConfigId')) or 0
M.heroId = cfgId
if cfgId ~= FLO_HERO_ID then
M.status = 'Chờ Flo (đang #' .. tostring(cfgId) .. ')'
M.nextTick = now + 1.0
return
end
end
local hCtrl = safe(host, 'ActorControl')
if hCtrl and (safe(hCtrl, 'IsDeadState') == true or safe(hCtrl, 'IsFakeDead') == true) then
M.pendingS2 = false
M.status = 'Chờ hồi sinh'
return
end
local bs = resolveBattleSystem()
local btnMgr = _z70(bs)
local sc = safe(host, 'SkillControl')
if not btnMgr or not sc then return end
local s0, s1, s2, s3 = getSlot(sc, 0), getSlot(sc, 1), getSlot(sc, 2), getSlot(sc, 3)
if not s2 then return end
if not ensureRef(btnMgr, s2, sc) then return end
local myX, myY, myZ = readPosXYZ(host)
if not myX or not myZ then return end
local gi = resolveGameInput()
local manualMove = isPlayerMovingManually(gi)
local hostId = tonumber(safe(host, 'ObjID')) or 0
local tgt, d2, tx, tz, tid = findTarget(am, hl, host, hostId, myX, myZ)
if not tgt then
M.pendingS2 = false
M.prevTargetId = 0; M.prevTx = nil; M.prevTz = nil; M.velX = 0; M.velZ = 0
stopAutoMove(gi, manualMove)
if M.aaSent then M.aaSent = false; sendCommonAttack(btnMgr, 0, 0) end
M.status = 'Sẵn sàng • Chờ địch <7.7m'
return
end
if tid ~= M.prevTargetId or M.prevTx == nil or (now - M.prevTt) > 0.35 then
M.prevTargetId = tid; M.prevTx = tx; M.prevTz = tz; M.prevTt = now
M.velX = 0; M.velZ = 0
else
local dt = now - M.prevTt
if dt >= 0.02 then
local ivx = (tx - M.prevTx) / dt
local ivz = (tz - M.prevTz) / dt
if (ivx * ivx + ivz * ivz) <= 225.0 then
M.velX = M.velX * 0.45 + ivx * 0.55
M.velZ = M.velZ * 0.45 + ivz * 0.55
end
M.prevTx = tx; M.prevTz = tz; M.prevTt = now
end
end
if M.aaSent and (now - M.lastLungeAt) >= 0.08 then
M.aaSent = false
sendCommonAttack(btnMgr, 0, 0)
end
local s0Id = _z75(s0)
local lungeReady = (s0Id >= 52101 and s0Id <= 52199)
local s1Ready = s1 and slotReady(s1) or false
local s2Ready = slotReady(s2)
local s3Ready = s3 and slotReady(s3) or false
if M.pendingS2 then
local dtL = now - M.lastLungeAt
if dtL > 0.48 then
M.pendingS2 = false
elseif dtL >= 0.13 and s2Ready and d2 <= S2_RANGE2 then
stopAutoMove(gi, manualMove)
if _z42(btnMgr, sc, s2, 2, myX, myY, myZ, tx, myY, tz, tgt) then
M.pendingS2 = false
M.lastS2At = now
M.status = 'Lướt → Chém C2!'
return
end
end
end
if lungeReady and d2 <= LUNGE_RANGE2 and (now - M.lastLungeAt) >= 0.22 then
stopAutoMove(gi, manualMove)
sendCommonAttack(btnMgr, 1, tid)
M.aaSent = true
M.lastLungeAt = now
M.pendingS2 = true
M.status = 'Đột kích → C2'
return
end
if s2Ready and d2 <= S2_RANGE2 and (now - M.lastS2At) >= 0.22 and (now - M.lastLungeAt) >= 0.13 then
stopAutoMove(gi, manualMove)
if _z42(btnMgr, sc, s2, 2, myX, myY, myZ, tx, myY, tz, tgt) then
M.lastS2At = now
M.status = 'Chém C2!'
return
end
end
local world = resolveWorld()
local gmgr = world and safe(world, 'gameActorMgr') or nil
local fx, fz = findNearestFlower(am, gmgr, host, myX, myZ, now)
if fx and fz then
if (not manualMove) and gi then
if sendMoveToward(gi, fx - myX, fz - myZ, now) then
M.autoMoving = true
M.status = 'Đang nhặt hoa...'
return
end
end
else
stopAutoMove(gi, manualMove)
end
if s3Ready and d2 <= S3_RANGE2 and (now - M.lastS3At) >= 0.40 and (now - M.lastLungeAt) >= 0.14 then
local dist = math.sqrt(d2)
local leadT = math.min(0.40, S1_DELAY + dist / S1_SPEED)
local px = tx + M.velX * leadT
local pz = tz + M.velZ * leadT
stopAutoMove(gi, manualMove)
snapshotActorsNear(am, gmgr, host)
if _z42(btnMgr, sc, s3, 3, myX, myY, myZ, px, myY, pz, tgt) then
M.lastS3At = now
M.s1TargetX = px
M.s1TargetZ = pz
M.s1WatchUntil = now + 0.70
M.status = 'Phóng C3 (aim địch)!'
return
end
end
if s1Ready and d2 <= S1_RANGE2 and (now - M.lastS1At) >= 0.35 and (now - M.lastLungeAt) >= 0.14 then
local dist = math.sqrt(d2)
local leadT = math.min(0.45, S1_DELAY + dist / S1_SPEED)
local px = tx + M.velX * leadT
local pz = tz + M.velZ * leadT
stopAutoMove(gi, manualMove)
snapshotActorsNear(am, gmgr, host)
if _z42(btnMgr, sc, s1, 1, myX, myY, myZ, px, myY, pz, tgt) then
M.lastS1At = now
M.s1TargetX = px
M.s1TargetZ = pz
M.s1WatchUntil = now + 0.70
M.status = 'Phóng C1 (aim địch)!'
return
end
end
M.status = string.format('Sẵn sàng • Đang combo (AA#%d)', s0Id)
end
return M
end
local function _z3b(isActiveFn, getOverlayRootFn)
local E = CS.UnityEngine
local U = E.UI
local M = {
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
local HERO_CFG = {
[107] = { name = 'Zephys',      slot = 3, rBase = 6.400,  rExt = 7.000  },
[118] = { name = 'Alice',       slot = 1, rBase = 8.980,  rExt = 9.880  },
[123] = { name = 'Maloch',      slot = 3, rBase = 11.900, rExt = 12.500 },
[124] = { name = 'Ignis',       slot = 2, rBase = 7.980,  rExt = 8.420  },
[137] = { name = 'Paine',       slot = 3, rBase = 19.900, rExt = 20.700 },
[146] = { name = 'Zill',        slot = 2, rBase = 6.900,  rExt = 7.500  },
[148] = { name = 'Preyta',      slot = 2, rBase = 7.980,  rExt = 8.340  },
[149] = { name = 'Xeniel',      slot = 2, rBase = 5.900,  rExt = 6.400  },
[150] = { name = 'Nakroth',     slot = 1, rBase = 5.400,  rExt = 6.000  },
[152] = { name = 'Điêu Thuyền', slot = 1, rBase = 7.980,  rExt = 8.440  },
[156] = { name = 'Aleister',    slot = 2, rBase = 7.980,  rExt = 8.680  },
[162] = { name = 'Kriknak',     slot = 3, rBase = 6.900,  rExt = 7.500  },
[169] = { name = 'Slimz',       slot = 2, rBase = 5.900,  rExt = 6.300  },
[171] = { name = 'Cresht',      slot = 2, rBase = 6.480,  rExt = 6.890  },
[173] = { name = 'Fennik',      slot = 3, rBase = 8.980,  rExt = 9.500  },
[177] = { name = 'Lindis',      slot = 2, rBase = 10.980, rExt = 12.070 },
[187] = { name = 'Arum',        slot = 2, rBase = 6.980,  rExt = 7.680  },
[191] = { name = 'Rouie',       slot = 2, rBase = 9.980,  rExt = 10.460 },
[510] = { name = 'Liliana',     slot = 1, rBase = 7.980,  rExt = 8.400  },
[519] = { name = 'Annette',     slot = 1, rBase = 8.980,  rExt = 9.580  },
[523] = { name = "D'Arcy",      slot = 2, rBase = 8.980,  rExt = 9.600  },
[531] = { name = 'Keera',       slot = 1, rBase = 4.900,  rExt = 5.400  },
[534] = { name = 'Dextra',      slot = 2, rBase = 6.480,  rExt = 6.900  },
[536] = { name = 'Aoi',         slot = 1, rBase = 5.400,  rExt = 6.100  },
[539] = { name = 'Lorion',      slot = 1, rBase = 8.980,  rExt = 9.560  },
[541] = { name = 'Bonnie',      slot = 1, rBase = 9.480,  rExt = 9.770  },
[596] = { name = 'Goverra',     slot = 2, rBase = 7.900,  rExt = 8.780  },
}
local function fast(obj, k)
if obj == nil then return nil end
return obj[k]
end
local function safe(obj, k)
if obj == nil then return nil end
local ok, v = pcall(fast, obj, k)
return ok and v or nil
end
local function unwrap(h)
if h == nil then return nil end
local hv = safe(h, 'HasValue')
if hv == false then return nil end
local inner = safe(h, 'handle')
return (inner ~= nil) and inner or h
end
local function enumFlags(val)
local bf = safe(safe(safe(CS, 'System'), 'Reflection'), 'BindingFlags')
if bf then
local ok, r = pcall(function() return CS.System.Enum.ToObject(typeof(bf), val) end)
if ok and r ~= nil then return r end
end
