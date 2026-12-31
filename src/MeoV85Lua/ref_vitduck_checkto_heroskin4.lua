local c={skinUnlock=true,runtimeSkin=true,evo5=true,customCosmetics=true,frameAvatar=false,personalButton=false,soldierSkin=false,esp=true,showCD=false,box3D=false,monsterMinimap=false,aim=false,aimLines=false,autoSmite=true,autoBP=true,checkProfile=true,camera=true,displayVIP=false,localComplaint=true,rank=true,quickEquip=false,enemySkills=true,ultimate=false,zoom=1.6,targetMode=0,drawMode=1,smiteMode=1}
local aceConfigDigest='e7453f0a87903122149d3e370e9587127b9579dfb39635237d134f604d0ae787'
-- Local receipt ledger and Chap_To server-history monitoring for this account.
local globalKey = 'VitduckCheckToR15'
local existing = rawget(_G, globalKey)
if type(existing) == 'table' and existing.menuStartupBuild=='R6P3' and existing.reportServerFormatBuild=='R6S3' and existing.fpsProtectionBuild=='R6P4' and existing.enemySkillBuild=='R6U10' and existing.menuPreferencesBuild=='R6P2' and existing.matchEndCleanupBuild=='R6M5' and existing.processBudgetBuild=='R6M11' and existing.skinGateBuild=='R6D2' and existing.diagnosticFeedBuild=='R6D1' and existing.continuousCleanupBuild=='R6M10' and existing.espLoadBuild=='R6E6' and existing.heroAutoRemovedBuild=='R6N1' and existing.allocationPoolBuild=='R6M9' and existing.equipmentRulesBuild=='R6M8' and existing.periodicCleanupBuild=='R6M6' and existing.memoryGuardBuild=='R6M2' and existing.reportLanguageBuild=='R6S2' and existing.espSmoothBuild=='R6E5' and existing.fullBuild=='R6F1' and existing.serverDetailsBuild=='R6S1' and existing.rankBuild=='R6R1' and existing.profileBuild=='R6P1' and existing.reportBuild=='R6T1' and existing.espBuild=='R6E1' and existing.cameraBuild=='R6C2' and existing.autoBuild=='R6A3' and existing.keyUiBuild=='R6K1' and existing.slimBuild=='CoreR6' and existing.version == 43 and existing.minimapBuild=='R43M1' and existing.ultimateBuild=='R43U2' and existing.menuBuild=='R45M2' and existing.stabilityBuild=='RuntimeR5' and existing.smiteOptionsBuild=='R14' and existing.lifecycleBuild=='R15' and existing.diagnosticBuild=='R17' and existing.allocationBuild=='R17' and existing.equipmentBuild=='LQ14R1' and existing.networkBuild=='MainProxyLQ14R1' and existing.removalBuild=='RemovedR41' and existing.cosmeticBuild=='LQ14SkinR26' and existing.skinBuild=='C3S4' and existing.restoreBuild=='OriginalSkinR4' and existing.rankSkinBuild=='RankSkinR6' and existing.hayateTraceBuild=='TraceR7' and existing.killScaleBuild=='CanvasR8' and existing.hayateFormBuild=='ViewR9' and existing.skinChoiceBuild=='ChoiceR11' and existing.nativeMatchBuild=='C3CompatR13' and existing.skinEngineBuild=='OriginalC3R13' then
return 'OK'
end
local m = {version=43, records={}, seen={}, pending=0, error='', account=nil,staleMail=setmetatable({},{__mode='k'})} m.minimapBuild='R43M1' m.ultimateBuild='R43U2' m.menuBuild='R45M2' m.stabilityBuild='RuntimeR5' m.smiteOptionsBuild='R14' m.lifecycleBuild='R15' m.diagnosticBuild='R17' m.allocationBuild='R17' m.equipmentBuild='LQ14R1' m.networkBuild='MainProxyLQ14R1' m.resourceTarget='1.64.1.14|1810130'  pcall(function()
local P=CS.UnityEngine.PlayerPrefs P.SetFloat('vitvang.Runtime.LQ14R1.At',-1) P.SetFloat('vitvang.Runtime.LQ14R1.FaultAt',-1) P.SetInt('vitvang.Runtime.LQ14R1.World',-1) P.SetInt('vitvang.Runtime.LQ14R1.Faults',-1) P.SetInt('vitvang.Runtime.LQ14R1.FaultStage',-1) P.SetString('vitvang.Runtime.LQ14R1.Error','')
end) m.removalBuild='RemovedR41' m.cosmeticBuild='LQ14SkinR26' m.skinBuild='C3S4' m.restoreBuild='OriginalSkinR4' m.rankSkinBuild='RankSkinR6' m.hayateTraceBuild='TraceR7' m.killScaleBuild='CanvasR8' m.hayateFormBuild='ViewR9' m.skinChoiceBuild='ChoiceR11' m.nativeMatchBuild='C3CompatR13' m.skinEngineBuild='OriginalC3R13'
local floor = math.floor
local function clean(v)
return tostring(v or ''):gsub('[\t\r\n%z]', ' '):sub(1, 2000)
end
local function number(v)
local n = tonumber(v)
if not n or n ~= n or n < 0 or n > 4294967295 then
return nil
end
return floor(n)
end
local function integer(n)
return string.format('%.0f', n or 0)
end  m.api = { account=function()
local r=N.CRoleInfoManager.instance:GetMasterRoleInfo()
if not r then
return nil
end
local uid=tostring(r.playerUllUID)
local world=number(r.logicWorldID)
if not uid:match('^%d+$') or uid=='0' or not world then
return nil
end
return uid .. '_' .. integer(world)
end, now=function()
return tonumber(N.CRoleInfo.GetCurrentUTCTime())
end, clock=function()
return CS.UnityEngine.Time.unscaledTime
end, root=function()
return CS.UnityEngine.Application.persistentDataPath .. '/vitduck_checkto'
end, exportRoot=function()
return CS.UnityEngine.Application.persistentDataPath
end, read=function(path)
if not CS.System.IO.File.Exists(path) then
return ''
end
return CS.System.IO.File.ReadAllText(path)
end, append=function(path,text) CS.System.IO.File.AppendAllText(path,text)
end, write=function(path,text) CS.System.IO.File.WriteAllText(path,text)
end, mkdir=function(path) CS.System.IO.Directory.CreateDirectory(path)
end, get=function(key,default)
return CS.UnityEngine.PlayerPrefs.GetInt(key,default)
end, set=function(key,value) CS.UnityEngine.PlayerPrefs.SetInt(key,value);CS.UnityEngine.PlayerPrefs.Save()
end, battle=function()
local battle=N.BattleLogic.instance
return battle~=nil and battle.isRuning
end, tip=function(text) N.OLDSYS_CUIManager.GetInstance():OpenTips(text,false,8,nil,nil)
return true
end, mail=function()
return package.loaded['AOV.Mail.MailSys']
end, open=function()
return N.CUICommonSystem.JumpFormLua(127,0,0,0,0)
end, }
local function key(suffix)
return 'vitduck.CheckTo.R15.'..m.account..'.'..suffix
end
local function leap(y)
return y%4==0 and (y%100~=0 or y%400==0)
end
local function calendar(epoch)
local shifted=epoch+25200
local absolute=floor(shifted/86400)
local days=absolute
local y=1970
while days >= (leap(y) and 366 or 365) do
days=days-(leap(y) and 366 or 365);y=y+1
end
local lengths={31,leap(y) and 29 or 28,31,30,31,30,31,31,30,31,30,31}
local month=1
while days>=lengths[month] do
days=days-lengths[month];month=month+1
end
local seconds=shifted%86400
return y,month,days+1,floor(seconds/3600),floor(seconds%3600/60),seconds%60,absolute
end
function m.formatTime(epoch)
local y,mo,d,h,mi,s=calendar(epoch)
return string.format('%04d-%02d-%02d %02d:%02d:%02d +07:00',y,mo,d,h,mi,s)
end
function m.bounds(period,now)
local y,mo,d,h,mi,s,day=calendar(now)
if period=='week' then
day=day-((day+3)%7)
elseif period=='month' then
day=day-d+1
end
return day*86400-25200,now
end
local function fail(err) m.error=clean(err)
end
local function loadLedger(text)
for line in (text or ''):gmatch('([^\n]*)\n') do
local f={}
for value in (line..'\t'):gmatch('(.-)\t') do
f[#f+1]=value
end
if #f==11 and f[1]=='R15' then
local event,received=number(f[3]),number(f[4])
if event and received and not m.seen[f[2]] then
local r={id=f[2],event=event,received=received,basis=f[5],desk=f[6],seq=f[7],reason=f[8],warn=f[9],subject=f[10],source=f[11]} m.records[#m.records+1]=r;m.seen[r.id]=true
end
elseif line~='' then
m.error='Có dòng nhật ký lỗi; dòng đó không được tính.'
end
end
end
local function quarantineOldMailbox()
local ok,list=pcall(function()
local mail=m.api.mail()
return mail and mail.GetMailList and mail.GetMailList(M.COM_MAIL_SYSTEM)
end)
if ok and type(list)=='table' then
for _,r in ipairs(list) do
if type(r)=='table' then
m.staleMail[r]=true
end
end
end
end
function m.refresh()
local account=m.api.account()
if not account then
if m.account then
quarantineOldMailbox()
end m.account=nil;m.records={};m.seen={};m.pending=0;m.enabled=false
return false
end
if account~=m.account then
if m.account then
quarantineOldMailbox()
end m.account=account;m.records={};m.seen={};m.pending=0;m.error='';m.nextMailScan=0;m.wasBattle=nil m.dir=m.api.root()..'/'..account m.api.mkdir(m.dir) m.path=m.dir..'/received_reports.tsv' loadLedger(m.api.read(m.path)) m.pending=m.api.get(key('Pending'),0)
end m.enabled=m.api.get(key('Enabled'),0)==1 m.since=m.api.get(key('Since'),0)
return true
end
function m.observe(mailType,mail,source,scanAccount)
if scanAccount~=nil then
if scanAccount~=m.account then
return false
end
elseif not m.refresh() then
return false
end
if not m.enabled or type(mail)~='table' then
return false
end
if m.staleMail[mail] then
return false
end
local user=mail.userDataExtra
if tonumber(mailType)~=tonumber(M.COM_MAIL_SYSTEM) or tonumber(mail.subType)~=tonumber(M.COM_MAIL_SYSTEM_BECOMPLAINT) then
return false
end
if type(user)~='table' or tonumber(user.UserDataType)~=tonumber(M.COM_MAILUSER_DATA_HISTORY_BECOMPLAINT) then
return false
end
local info=user.UserData and user.UserData.BeComplaintHistory
if type(info)~='table' then
return false
end
local index=number(mail.mailIndex)
if not index then
return false
end
local now=number(m.api.now())
if not now then
error('Chưa đọc được giờ máy chủ.')
end
local sent=number(mail.sendTime)
local basis='server_mail_time'
if not sent or sent==0 or sent>now+300 then
sent=now;basis='first_received_time'
end
local id=integer(index)..':'..integer(sent)..':5'
if m.seen[id] then
return false
end
local r={id=id,event=sent,received=now,basis=basis,desk=integer(number(info.DeskID)),seq=integer(number(info.DeskSeq)), reason=clean(info.ChgCreditType),warn=clean(info.PassiveWarnCnt),subject=clean(mail.subject),source=source or 'mail'}
local line=table.concat({'R15',r.id,integer(r.event),integer(r.received),r.basis,r.desk,r.seq,r.reason,r.warn,r.subject,r.source},'\t')..'\n'   m.api.append(m.path,line) m.records[#m.records+1]=r;m.seen[id]=true
if source~='cached' and now>=m.since and (source~='poll' or sent>=m.since) then
m.pending=m.pending+1;m.api.set(key('Pending'),m.pending)
if not scanAccount then
m.notify()
end
end
return true
end
function m.scan(source)
if not m.refresh() or not m.enabled then
return false
end
local scanAccount=m.account
local mail=m.api.mail()
if type(mail)~='table' or type(mail.GetMailList)~='function' then
return false
end
local list=mail.GetMailList(M.COM_MAIL_SYSTEM)
if type(list)=='table' then
for _,record in ipairs(list) do
m.observe(M.COM_MAIL_SYSTEM,record,source,scanAccount)
end
elseif list~=nil then
local cnt=0 pcall(function() cnt=tonumber(list.Count or list.Length) or 0
end)
for i=0,math.min(cnt,200)-1 do
local okR,rec=pcall(function()
return list[i]
end)
if okR and rec~=nil then
m.observe(M.COM_MAIL_SYSTEM,rec,source,scanAccount)
end
end
end
return true
end
function m.installMail()
local mail=m.api.mail()
if type(mail)~='table' or type(mail.AddMail)~='function' then
return false
end
if mail.AddMail~=m.wrapper then
local original=mail.AddMail m.wrapper=function(mailType,record,...)
local values=table.pack(original(mailType,record,...))
local ok,err=pcall(m.observe,mailType,record,'live')
if not ok then
fail(err)
end
return table.unpack(values,1,values.n)
end mail.AddMail=m.wrapper
end
return true
end
local function display(v)
return clean(v):gsub('<[^>]*>',''):gsub('[<>]','')
end
function m.reportDetails(r)
if not r or r.source~='server_history' then
return nil
end
local name=(r.subject or ''):match('^Bản ghi tố cáo từ (.*) | trận ') name=display(name)
local who=name~='' and name or 'Chưa có tên'
local uid=display(r.seq)
local reason=display(r.reason)
if reason=='' then
reason='Máy chủ chưa cung cấp lý do chi tiết.'
end
return 'Người gửi: '..who..' (UID '..uid..')\nLý do: '..reason
end
function m.sourceCounts()
local reports,mail=0,0
for _,r in ipairs(m.records) do
if r.source=='server_history' then
reports=reports+1
else mail=mail+1
end
end
return reports,mail
end
function m.lastReport()
for i=#m.records,1,-1 do
local r=m.records[i]
local detail=m.reportDetails(r)
if detail then
return 'BẢN GHI TỐ CÁO NHẮM VÀO TÀI KHOẢN CỦA BẠN\n'..detail.. '\nPhát hiện: '..m.formatTime(r.received)..'\nKết quả từ game: '..display(r.warn)
end
end
local reports,mail=m.sourceCounts()
return 'Chưa nhận bản ghi máy chủ xác nhận ai gửi tố cáo và lý do. Thư hệ thống đã lưu: '..integer(mail).. '. Thư không xác nhận danh tính người tố cáo.\nMáy chủ: '..(m.queryStatus or 'Chưa có dữ liệu.')
end
function m.notificationText(count)
local records={}
for i=#m.records,1,-1 do
local r=m.records[i]
if r.source~='cached'and r.basis~='server_game_start_time'then
records[#records+1]=r
end
if #records>=count then
break
end
end
local reports,mail={},0
if #records==0 then
return 'Có '..integer(count)..' mục đang chờ nhưng chưa đọc được chi tiết nguồn. /checkto status để kiểm tra.'
end
for _,r in ipairs(records) do
if r.source=='server_history' then
reports[#reports+1]=r
else mail=mail+1
end
end
local lines={}
if #reports>0 then
lines[1]='PHÁT HIỆN TỐ CÁO NHẮM VÀO BẠN — '..integer(#reports)..' bản ghi mới'
for i=1,math.min(2,#reports) do
lines[#lines+1]=m.reportDetails(reports[i])
end
if #reports>2 then
lines[#lines+1]='Còn '..integer(#reports-2)..' bản ghi; /checkto day để xuất.'
end
if mail>0 then
lines[#lines+1]='Kèm '..integer(mail)..' thư hệ thống; thư không xác nhận người gửi tố cáo.'
end lines[#lines+1]='/checkto last để xem lại chi tiết mới nhất.'
else lines[1]='THƯ HỆ THỐNG — '..integer(count)..' bản ghi mới' lines[2]='Đây là thư game; chưa xác nhận được ai gửi tố cáo và lý do từ thư.' lines[3]='/checkto status để xem tình trạng nhận bản ghi máy chủ.'
end
return table.concat(lines,'\n')
end
function m.notify()
if m.pending<=0 or m.notifying or m.retired then
return
end
local ok,err=pcall(function()
if not m.refresh() or not m.enabled or m.api.battle() then
return
end m.notifying=true
if m.api.tip(m.notificationText(m.pending))~=false then
m.pending=0;m.api.set(key('Pending'),0)
end
end) m.notifying=false
if not ok then
fail(err)
end
end
function m.tick() m.menuTick() m.rankTick()
local observerOK,observerNow=pcall(m.api.clock)
if observerOK and type(observerNow)=='number' and observerNow==observerNow then
local due=m.observerDue or 0
if observerNow<due and observerNow>=due-0.25 then
return
end m.observerDue=observerNow+0.25
end
local ok,err=pcall(function()
if not m.refresh() or not m.enabled then
return
end m.queryPulse()
local now=m.api.clock and m.api.clock() or m.api.now()
local battle=m.api.battle()
if m.wasBattle and not battle then
m.nextMailScan=0
end m.wasBattle=battle
if now>=(m.nextMailScan or 0) then
local mailOK,mailError=pcall(function() m.mailReady=m.installMail() m.nextMailScan=now+(m.scan('poll') and 5 or 1)
end)
if not mailOK then
m.nextMailScan=now+2;m.mailReady=false;fail(mailError)
end
end m.notify()
end)
if not ok then
fail(err)
end
end
function m.list(period,now)
local begin,finish=m.bounds(period,now)
local rows={}
for _,r in ipairs(m.records) do
if r.event>=begin and r.event<=finish then
rows[#rows+1]=r
end
end table.sort(rows,function(a,b)
return a.event==b.event and a.id<b.id or a.event<b.event
end)
return rows
end
local function csv(value)
local s=clean(value)
if s:match('^%s*[=+@-]') then
s="'"..s
end
return '"'..s:gsub('"','""')..'"'
end
local function exportRoot()
if m.api.exportRoot then
return m.api.exportRoot()
end
return (m.api.root():gsub('/vitduck_checkto/?$',''))
end
local function writeVerified(path,text) m.api.write(path,text)
local actual=m.api.read(path)
local expectedContent=(text:gsub('^\239\187\191',''))
local actualContent=(actual:gsub('^\239\187\191',''))
if actualContent~=expectedContent then
error('Không đọc lại được đúng nội dung CSV vừa ghi: '..path)
end
return #actualContent
end
function m.fileStatus()
if not m.refresh() then
return 'Hãy đăng nhập trước khi kiểm tra file.'
end
local own=m.dir..'/latest_day.csv'
local text=m.api.read(own)
if text=='' then
return 'Chưa có bản xuất ngày được xác minh trong R17. Nhập /checkto day để tạo lại.\nThư mục tài khoản: '..m.dir
end
local alias=exportRoot()..'/CheckTo_day.csv'
if m.api.read(alias)==text then
return 'Đã đọc lại CSV ngày: '..integer(#text)..' byte nội dung. File ở thư mục gốc dữ liệu game:\n'..alias
end
return 'Bản CSV của tài khoản đọc được '..integer(#text)..' byte; bản ở thư mục gốc khác hoặc chưa có.\n'..own
end
local function exportAttribution(record)
if m.reportLanguage and record.source=='server_history'then
return m.reportLanguage.attribution(record)end
if record.source~='server_history' then
return 'Chưa được máy chủ cung cấp','','Thư hệ thống; không xác nhận người tố cáo', 'Không có trạng thái bản ghi tố cáo',''
end
local name=display((record.subject or ''):match('^Bản ghi tố cáo từ (.*) | trận ') or '')
local uid=clean(record.seq)
if not uid:match('^%d+$') or uid=='0' then
uid=''
end
local reason=display(record.reason)
local status=display(record.warn)
local code=status:match('%((%-?%d+)%)$') or status:match('^%-?%d+$') or ''
return name~='' and name or 'Chưa được máy chủ cung cấp',uid, reason~='' and reason or 'Máy chủ chưa cung cấp lý do chi tiết', status~='' and status or 'Máy chủ chưa cung cấp trạng thái',code
end
local E={width=1080,maxHeight=3072,pad=48,header=100,fontSize=24,batch=nil} m.exportImage=E
local BODY=E.maxHeight-2*E.pad-E.header-32
local function exportFont()
local U=CS.UnityEngine
for _,name in ipairs({'LegacyRuntime.ttf','Arial.ttf'}) do
local ok,font=pcall(U.Resources.GetBuiltinResource,typeof(U.Font),name)
if ok and font then
return font
end
end error('Chưa tải được font để xuất ảnh')
end
function E.layout()
local U=CS.UnityEngine;local font=exportFont()
local generator=U.TextGenerator()
local settings=U.TextGenerationSettings() settings.font=font;settings.fontSize=E.fontSize;settings.lineSpacing=1.15 settings.richText=false;settings.scaleFactor=1;settings.fontStyle=U.FontStyle.Normal settings.textAnchor=U.TextAnchor.UpperLeft;settings.resizeTextForBestFit=false settings.horizontalOverflow=U.HorizontalWrapMode.Wrap;settings.verticalOverflow=U.VerticalWrapMode.Overflow settings.generationExtents=U.Vector2(E.width-2*E.pad,BODY);settings.pivot=U.Vector2(0,1)
local function measure(text)
local h=tonumber(generator:GetPreferredHeight(text,settings))
if not h or h~=h or h<0 or h>10000000 then
error('Chưa đo được chiều cao nội dung')
end
return h
end
return font,measure,function()
local direct=pcall(function() generator:Dispose()
end)
if not direct then
local method=typeof(CS.System.IDisposable):GetMethod('Dispose') method:Invoke(generator,nil)
end
end
end
local function utf8End(text,n)
while n>0 do
local b=text:byte(n+1)
if not b or b<128 or b>191 then
break
end n=n-1
end
return n
end
function E.paginate(text,measure)
local pages={};local remaining=text
while #remaining>0 do
if #pages>=128 then
error('Danh sách quá dài để xuất ảnh; TXT/CSV vẫn giữ đầy đủ')
end
local lo,hi,best=1,#remaining,0
while lo<=hi do
local mid=math.floor((lo+hi)/2);local n=utf8End(remaining,mid)
if n>0 and measure(remaining:sub(1,n))<=BODY then
best=n;lo=mid+1
else hi=mid-1
end
end
if best<=0 then
error('Không thể xếp nội dung vào ảnh; chưa cắt bớt dữ liệu')
end
if best<#remaining then
local line=remaining:sub(1,best):match('.*()\n')
if line and line>best*0.6 then
best=line
end
end pages[#pages+1]=remaining:sub(1,best);remaining=remaining:sub(best+1)
end
if #pages==0 then
pages[1]='Không có bản ghi đã nhận.'
end
return pages
end
local function object(name,parent)
local U=CS.UnityEngine
local ok,go=pcall(U.GameObject,name,typeof(U.RectTransform))
if not ok then
local types=CS.System.Array.CreateInstance(typeof(CS.System.Type),1) types:SetValue(typeof(U.RectTransform),0);go=U.GameObject(name,types)
end go.layer=31
if parent then
go.transform:SetParent(parent.transform,false)
end
return go
end
local function binarySize(value,label)
if type(value)=='string' then
return #value
end
local ok,n=pcall(function()
return tonumber(value.Length)
end)
if not ok or n==nil then
ok,n=pcall(function()
return tonumber(value:GetLength(0))
end)
end
if not ok or not n or n~=n or n<0 or n==math.huge or n~=math.floor(n) then
error('Chưa đọc được kích thước '..label..' (kiểu '..type(value)..')')
end
return n
end
local function binaryByte(value,index)
if type(value)=='string' then
return value:byte(index+1)
end
local ok,n=pcall(function()
return tonumber(value[index])
end)
if ok and n and n>=0 and n<=255 and n==math.floor(n) then
return n
end
return nil
end
function E.renderPage(path,text,title,font,height)
local U=CS.UnityEngine;local UI=U.UI
local root,cameraGo,camera,rt,texture,hash
local previous=U.RenderTexture.active
local ok,result=pcall(function() root=object('VitvangExportImage',nil) cameraGo=U.GameObject('VitvangExportCamera') camera=cameraGo:AddComponent(typeof(U.Camera));camera.enabled=false camera.orthographic=true;camera.orthographicSize=height/2;camera.aspect=E.width/height camera.nearClipPlane=0.1;camera.farClipPlane=100;camera.cullingMask=-2147483648 camera.clearFlags=U.CameraClearFlags.SolidColor;camera.backgroundColor=U.Color(1,1,1,1) camera.allowHDR=false;camera.allowMSAA=false camera.transform.position=U.Vector3(100000,100000,99990)
local canvas=root:AddComponent(typeof(U.Canvas)) canvas.renderMode=U.RenderMode.WorldSpace;canvas.worldCamera=camera     root.transform.sizeDelta=U.Vector2(E.width,height) root.transform.position=U.Vector3(100000,100000,100000) root.transform.localScale=U.Vector3(1,1,1)
local function label(name,caption,size,top,bottom)
local go=object(name,root);local r=go.transform r.anchorMin=U.Vector2(0,0);r.anchorMax=U.Vector2(1,1) r.offsetMin=U.Vector2(E.pad,bottom);r.offsetMax=U.Vector2(-E.pad,-top)
local t=go:AddComponent(typeof(UI.Text));t.font=font;t.fontSize=size;t.lineSpacing=1.15 t.text=caption;t.color=U.Color(0.03,0.05,0.08,1);t.alignment=U.TextAnchor.UpperLeft t.supportRichText=false;t.resizeTextForBestFit=false;t.raycastTarget=false t.horizontalOverflow=U.HorizontalWrapMode.Wrap;t.verticalOverflow=U.VerticalWrapMode.Overflow
return t
end
local head=label('Heading',title,30,E.pad,height-E.pad-E.header) head.fontStyle=U.FontStyle.Bold label('Body',text,E.fontSize,E.pad+E.header,E.pad+32) rt=U.RenderTexture(E.width,height,0,U.RenderTextureFormat.ARGB32)
if not rt:Create() then
error('Không tạo được vùng vẽ ảnh')
end camera.targetTexture=rt U.Canvas.ForceUpdateCanvases();camera:Render();U.RenderTexture.active=rt texture=U.Texture2D(E.width,height,U.TextureFormat.RGB24,false) texture:ReadPixels(U.Rect(0,0,E.width,height),0,0,false);texture:Apply(false,false)
local bytes=U.ImageConversion.EncodeToPNG(texture)
local size=binarySize(bytes,'PNG')
if size<24 or size>8*1024*1024 then
error('Ảnh xuất không hợp lệ hoặc quá lớn')
end
local signature={137,80,78,71,13,10,26,10}
for i=1,8 do
if binaryByte(bytes,i-1)~=signature[i] then
error('Chưa mã hoá được PNG hợp lệ')
end
end CS.System.IO.File.WriteAllBytes(path,bytes)
local readback=CS.System.IO.File.ReadAllBytes(path)
if binarySize(readback,'PNG đọc lại')~=size then
error('Không đọc lại được ảnh vừa xuất')
end
if type(bytes)=='string' and type(readback)=='string' then
if readback~=bytes then
error('Nội dung PNG ghi ra không khớp')
end
else hash=CS.System.Security.Cryptography.SHA256.Create()
local a,b=hash:ComputeHash(bytes),hash:ComputeHash(readback) hash:Dispose();hash=nil
if binarySize(a,'SHA-256')~=32 or binarySize(b,'SHA-256 đọc lại')~=32 then
error('Mã băm PNG không hợp lệ')
end
for i=0,31 do
local x,y=binaryByte(a,i),binaryByte(b,i)
if x==nil or y==nil or x~=y then
error('Nội dung PNG ghi ra không khớp')
end
end
end
return path
end)   pcall(function() U.RenderTexture.active=previous
end)
if hash then
pcall(function() hash:Dispose()
end)
end
if camera then
pcall(function() camera.targetTexture=nil
end)
end
if root then
pcall(function() root:SetActive(false);U.Object.Destroy(root)
end)
end
if cameraGo then
pcall(U.Object.Destroy,cameraGo)
end
if texture then
pcall(U.Object.Destroy,texture)
end
if rt then
pcall(function() rt:Release();U.Object.Destroy(rt)
end)
end
if not ok then
error(result)
end
return result
end
function E.shareNative(path)
local sdk=CS.GCloud.MSDK;local request=sdk.MSDKFriendReqInfo() request.Type=10002;request.ImagePath=path request.Title='Danh sách tố cáo · ACE CHEAT' sdk.MSDKFriend.Share(request,'System')
return true
end
function E.saveNative(path)
local owner=CS.Assets.Scripts.GameSystem.ShareSys
if not owner.GetInstance() then
error('Chưa khởi tạo được bộ nhận kết quả lưu ảnh')
end owner.SavePhotoToAlbum(path)
end
local function releaseBatch(batch)
if batch.dispose then
pcall(batch.dispose);batch.dispose=nil
end batch.font=nil;batch.measure=nil
end
function E.progress(batch)
local total=integer(#batch.pages)
if batch.cancelled then
return 'Đã dừng xuất ảnh do đổi tài khoản; giữ TXT/CSV và ảnh đã tạo.'
end
if batch.error then
return 'Dừng xuất ảnh: '..batch.error..' Đã xác nhận lưu '..integer(batch.saved)..'/'..total.. ' trang vào Ảnh; đã tạo '..integer(batch.generated)..'/'..total..' PNG trong dữ liệu game.'
end
if not batch.active then
return 'Đã xác nhận lưu đủ '..total..'/'..total..' trang. Mở ứng dụng Ảnh để xem toàn bộ danh sách.'
end
return 'Đang xuất toàn bộ '..total..' trang; đã xác nhận lưu '..integer(batch.saved)..'/'..total.. ' vào Ảnh. Nếu iPhone hỏi quyền, hãy cho phép thêm ảnh. Không cần bấm xuất lại.'
end
local function notifyBatch(batch)
local message=E.progress(batch);m.lastExportImageStatus=message pcall(m.api.tip,message)
end
local function stopBatch(batch,err) batch.error=clean(err);batch.active=false;releaseBatch(batch) m.lastExportShareError=batch.error;notifyBatch(batch)
end
function E.nativeResult(success)
local batch=E.batch
if not batch or not batch.waiting then
return false
end batch.waiting=false
if batch.cancelled or m.retired or m.api.account()~=batch.account then
batch.cancelled=true;batch.active=false;releaseBatch(batch);return true
end
if success~=true then
stopBatch(batch,'iOS báo không lưu được ảnh trang '..integer(batch.next)..'. Kiểm tra quyền Ảnh và dung lượng trống.')
return true
end batch.saved=batch.saved+1;batch.next=batch.next+1
if batch.next>#batch.pages then
batch.active=false;releaseBatch(batch);notifyBatch(batch)
end
return true
end
function E.pulse()
local batch=E.batch
if not batch or not batch.active or batch.busy then
return
end
if m.retired or m.api.account()~=batch.account then
batch.cancelled=true;batch.active=false;releaseBatch(batch);notifyBatch(batch);return
end
local now=m.api.clock and m.api.clock() or m.api.now()
if batch.waiting then
if now-batch.requestedAt>=30 and not batch.warned then
batch.warned=true pcall(m.api.tip,'Đang chờ iOS xác nhận lưu ảnh trang '..integer(batch.next)..'/'..integer(#batch.pages).. '. Kiểm tra hộp thoại quyền Ảnh; chưa xác nhận lưu đủ toàn bộ trang.')
end
return
end
if now<(batch.nextAt or 0) then
return
end batch.busy=true
local ok,err=pcall(function()
if not batch.measure then
batch.font,batch.measure,batch.dispose=E.layout()
end
local page=batch.next
local imagePath=batch.path:gsub('%.txt$','_trang_'..integer(page)..'.png')
local height=math.max(320,math.min(E.maxHeight,math.ceil(batch.measure(batch.pages[page]))+2*E.pad+E.header+32)) E.renderPage(imagePath,batch.pages[page],'ACE CHEAT · TỐ CÁO · Trang '..integer(page)..'/'..integer(#batch.pages),batch.font,height) batch.generated=page;batch.imagePaths[page]=imagePath;m.lastShareImageExport=imagePath   batch.waiting=true;batch.requestedAt=now;batch.nextAt=now+0.25;batch.warned=false E.saveNative(imagePath)
end) batch.busy=false
if not ok then
batch.waiting=false;stopBatch(batch,err)
end
end
local originalTick=m.tick
function m.tick(...) originalTick(...)
local ok,err=pcall(E.pulse)
if not ok and E.batch and E.batch.active then
stopBatch(E.batch,err)
end
end m.exportApi={share=function(path)
if E.batch and (E.batch.active or E.batch.waiting) then
return true,E.progress(E.batch)
end
local plain=m.api.read(path):gsub('^\239\187\191',''):gsub('\r\n','\n')
if plain=='' then
error('Chưa đọc được bản danh sách để xuất ảnh')
end
if not path:match('/CheckTo_(%a+)_') then
error('Tên bản xuất không hợp lệ')
end
local font,measure,dispose=E.layout()
local ok,pages=pcall(E.paginate,plain,measure)
if not ok then
if dispose then
pcall(dispose)
end;error(pages)
end
local batch={account=m.account,path=path,pages=pages,next=1,saved=0,generated=0, active=true,waiting=false,imagePaths={},font=font,measure=measure,dispose=dispose} E.batch=batch E.pulse()
if batch.error then
error(batch.error)
end
local message=E.progress(batch);m.lastExportImageStatus=message
return true,message
end}
function m.export(period)
if not m.refresh() then
return 'Hãy đăng nhập tài khoản trước khi xuất.'
end
if E.batch and (E.batch.active or E.batch.waiting) then
return E.progress(E.batch)
end
local now=number(m.api.now())
if not now then
return 'Chưa đọc được giờ máy chủ.'
end
local label=({day='ngày',week='tuần',month='tháng',last='gần nhất',all='toàn bộ lịch sử đã nhận'})[period]
if not label then
return 'Chọn day, week hoặc month để xuất.'
end
local rows=m.list(period,now)
local start=m.bounds(period,now)
local note='Chỉ gồm thông báo hoặc bản ghi máy chủ đã cung cấp và đã ghi nhận cục bộ; không phải toàn bộ tố cáo trên máy chủ. Thư hệ thống không xác nhận ai tố cáo. Trạng thái được giữ nguyên, không suy đoán kết luận vi phạm.'
local header='\239\187\191"Tài khoản","Thời gian thông báo +07","Lần nhận đầu +07","Cơ sở thời gian","Mã bản ghi","Mã trận hoặc giờ bắt đầu Unix","Chuỗi trận hoặc UID gửi tố cáo","Lý do","Bộ đếm hoặc kết quả từ game","Tiêu đề","Nguồn","Tên người tố cáo","UID người tố cáo","Nội dung tố cáo","Trạng thái máy chủ","Mã trạng thái"' header=header..m.serverDetails.csvHeader()
local lines={header}
local readable={'\239\187\191DANH SÁCH TỐ CÁO · ACE CHEAT', 'Tài khoản: '..m.account,'Khoảng: '..(period=='all'and 'Toàn bộ lịch sử đã nhận của tài khoản'or (m.formatTime(start)..' → '..m.formatTime(now))), 'Số bản ghi đã nhận: '..integer(#rows),'Truy vấn máy chủ hiện tại: '..(m.reportLanguage and m.reportLanguage.query(m.queryStatus)or clean(m.queryStatus or 'Chưa có phản hồi')),'',note,''}
for i,r in ipairs(rows) do
local name,uid,reason,status,code=exportAttribution(r) lines[#lines+1]=table.concat({csv(m.account),csv(m.formatTime(r.event)),csv(m.formatTime(r.received)),csv(m.reportLanguage and m.reportLanguage.timeBasis(r.basis)or r.basis), csv(r.id),csv(r.desk),csv(r.seq),csv(reason),csv(status),csv(r.subject),csv(r.source=='server_history'and 'Bản ghi tố cáo từ máy chủ'or 'Thư hệ thống'), csv(name),csv(uid),csv(reason),csv(status),csv(code)},',')..m.serverDetails.csv(r)
if r.source=='server_history'then
readable[#readable+1]=m.reportServerBlock(r,i)
else readable[#readable+1]=integer(i)..'. '..(r.source=='server_history' and 'BẢN GHI MÁY CHỦ' or 'THƯ HỆ THỐNG') readable[#readable+1]='Người tố cáo: '..name readable[#readable+1]='UID người tố cáo: '..(uid~='' and uid or 'Không được cung cấp') readable[#readable+1]='Tố cáo về: '..reason readable[#readable+1]='Trạng thái máy chủ: '..status readable[#readable+1]='Mã trạng thái: '..(code~='' and code or 'Không được cung cấp') readable[#readable+1]='Ghi nhận lúc: '..m.formatTime(r.received)
if r.source~='server_history' then
readable[#readable+1]='Nội dung thư: '..display(r.subject)
end readable[#readable+1]='Mã bản ghi: '..clean(r.id)
end readable[#readable+1]=''
end lines[#lines+1]=table.concat({csv('Ghi chú'),csv(note),csv('UTC+7; tuần bắt đầu thứ Hai; tháng dương lịch'), csv(m.formatTime(start)),csv(m.formatTime(now)),csv('Tài khoản: '..m.account)},',')
local suffix=m.formatTime(now):sub(1,19):gsub('[-: ]','')
local path=m.dir..'/reports_'..period..'_'..suffix..'.csv'
local text=table.concat(lines,'\r\n')..'\r\n'
local bytes=writeVerified(path,text)
local own=m.dir..'/latest_'..period..'.csv';writeVerified(own,text)
local plain=table.concat(readable,'\r\n')..'\r\n'
local shareBase=m.dir..'/CheckTo_'..period..'_'..m.account..'_'..suffix
local sharePath=shareBase..'.txt'
local attempt=0
while m.api.read(sharePath)~='' do
attempt=attempt+1
if attempt>1000 then
error('Có quá nhiều lần xuất cùng lúc; hãy thử lại sau')
end sharePath=shareBase..'_'..integer(attempt)..'.txt'
end writeVerified(sharePath,plain) writeVerified(m.dir..'/latest_'..period..'.txt',plain)
local alias=exportRoot()..'/CheckTo_'..period..'.csv'
local copied,copyError=pcall(writeVerified,alias,text) pcall(writeVerified,exportRoot()..'/CheckTo_'..period..'.txt',plain) m.lastExport=path;m.lastShareExport=sharePath;m.lastExportShareError=nil
local opened,accepted,detail=pcall(m.exportApi.share,sharePath)
local sharing
if opened and accepted==true then
sharing=detail or 'Đã yêu cầu mở bảng chia sẻ. Chọn Lưu vào Tệp hoặc Lưu hình ảnh.'
else m.lastExportShareError=clean(accepted) sharing='Đã tạo TXT/CSV trong dữ liệu game; chưa xuất được ảnh. '..m.lastExportShareError
end
if not copied then
return 'Đã lưu CSV riêng tài khoản và đọc lại '..integer(bytes)..' byte; chưa tạo được bản ở thư mục gốc.\n'.. own..'\n'..clean(copyError)..'\n'..sharing..'\nBản dễ đọc: '..sharePath
end
return 'Đã xuất '..integer(#rows)..' bản ghi '..label..'; đã đọc lại '..integer(bytes)..' byte.\n'.. alias..'\nBản riêng tài khoản: '..own..'\n'..sharing..'\nBản dễ đọc: '..sharePath
end
function m.status()
if not m.refresh() then
return 'Check tố: chờ đăng nhập.'
end
local now=number(m.api.now())
if not now then
return 'Chưa đọc được giờ máy chủ.'
end
local text='Check tố: '..(m.enabled and 'BẬT' or 'TẮT')..' | ngày='..integer(#m.list('day',now)) text=text..' tuần='..integer(#m.list('week',now))..' tháng='..integer(#m.list('month',now)) text=text..' | '..m.account..'\nChỉ tính thông báo game đã cung cấp và ghi nhận trên máy.'
if not m.mailReady then
text=text..'\nĐang chờ nguồn thư phụ; bộ đọc bản ghi máy chủ hoạt động độc lập.'
end
if m.error~='' then
text=text..'\nLỗi gần nhất: '..m.error
end
local reportCount,mailCount=m.sourceCounts() text=text..'\nR35 | Bản ghi có người gửi: '..integer(reportCount)..' | Thư hệ thống: '..integer(mailCount) text=text..'\nMáy chủ: '..(m.queryStatus or 'Chưa khởi tạo.')
return text
end
function m.command(command)
local ok,result=pcall(function()
if not m.refresh() then
return 'Hãy đăng nhập rồi nhập lại /checkto on.'
end
if command=='/checkto on' then
local now=number(m.api.now())
if not now then
return 'Chưa đọc được giờ máy chủ; chưa bật theo dõi.'
end
if not m.enabled then
m.api.set(key('Since'),now)
end m.api.set(key('Enabled'),1);m.enabled=true;m.since=m.api.get(key('Since'),now)
local mailOK,mailError=pcall(function() m.mailReady=m.installMail();m.scan('cached')
end)
if not mailOK then
m.mailReady=false;fail(mailError)
end
if m.querySetEnabled then
m.querySetEnabled(true)
end m.queryPulse()
local text='Đã bật tự hiện bản ghi tố cáo nhắm vào bạn từ máy chủ; không chờ thư hay xử phạt. Bật trước khi bắt đầu trận. /checkto day, week, month để xuất.'
if not m.mailReady then
text=text..' Nguồn thư phụ chưa sẵn sàng; vẫn kiểm tra bản ghi máy chủ.'
end
return text
elseif command=='/checkto off' then
m.api.set(key('Enabled'),0);m.enabled=false;m.pending=0
if m.querySetEnabled then
m.querySetEnabled(false)
end m.api.set(key('Pending'),0)
return 'Đã tắt theo dõi tố cáo; giữ nhật ký đã ghi.'
elseif command=='/checkto day' or command=='/checkto ngay' or command=='/checkto export day' then
return m.export('day')
elseif command=='/checkto week' or command=='/checkto tuan' or command=='/checkto export week' then
return m.export('week')
elseif command=='/checkto month' or command=='/checkto thang' or command=='/checkto export month' then
return m.export('month')
elseif command=='/checkto last' then
return m.lastReport()
elseif command=='/checkto lastfile' then
return m.export('last')
elseif command=='/checkto file' or command=='/checkto file day' then
return m.fileStatus()
elseif command=='/checkto path' then
return 'Gốc dữ liệu game: '..exportRoot()..'\nBản ngày: CheckTo_day.csv\nThư mục tài khoản: '..m.dir
elseif command=='/checkto' then
m.api.open()
return m.status()
end
return m.status()
end)
if not ok then
fail(result);return 'Check tố chưa thực hiện được: '..m.error
end
return result
end
if type(existing)=='table' then
if existing.lifecycle then
pcall(existing.lifecycle.dispose)
end
if existing.hayateForm then
pcall(existing.hayateForm.cleanup)
end
if existing.hayateTrace then
pcall(existing.hayateTrace.cleanup)
end
if existing.skinEffects then
pcall(existing.skinEffects.cleanup)
end
if existing.ultimate then
pcall(existing.ultimate.cleanup)
end
if existing.minimap then
pcall(existing.minimap.cleanup)
end
if existing.license then
pcall(existing.license.dispose)
end
if existing.menuDispose then
pcall(existing.menuDispose)
end existing.retired=true;existing.observe=function()
return false
end
if existing.stopQuery then
pcall(existing.stopQuery)
end
end
local function attachQueryMonitor(m)
local ComplaintMonitorRuntime, ComplaintMonitorPolling
local function _ctIter(t, lim)
local out={}
if t==nil then
return out
end
if type(t)=='table' then
for _,v in ipairs(t) do
out[#out+1]=v
end
else
local n=tonumber(lim)
if not n then
pcall(function() n=tonumber(t.Length) or tonumber(t.Count)
end)
end n=math.max(0,math.min(math.floor(n or 0),256))
for i=0,n-1 do
local okV,v=pcall(function()
return t[i]
end)
if okV and v~=nil then
out[#out+1]=v
end
end
end
return out
end
local function _ctName(v)
if type(v)=='string' then
return v
end
if v==nil then
return ''
end
local ok,s=pcall(function()
return CS.System.Text.Encoding.UTF8:GetString(v):gsub('%z+$','')
end)
return (ok and type(s)=='string') and s or ''
end
local function installDonor()
local installationSucceeded, installationResult = pcall(function()
local COMPLAINT_RESULT_NAMES = { [0] = 'Succ', [93650] = 'Fail', [93651] = 'CntLimit', [93652] = 'Timeout', [93653] = 'OutOfGame', [93654] = 'NewbieProtect', [93703] = 'FailMarked', }
local COMPLAINT_REASON_NAMES = { [1]='Guaji', [2]='Song', [3]='Xiaoji', [4]='Maren', [5]='Yanyuan', [6]='Gua', [7]='Hangup', [8]='NotLogin', [9]='Unconfirm', [10]='SettleDel', [11]='SettleAdd', [12]='OutGame', [13]='Recovery', [14]='Abuses', [15]='EvilPlayer', [16]='Butuan', [17]='XiaojiSelectHero', [18]='Qita', [19]='NotSelectAsPreselect', [20]='LowLevel', [21]='OutOfBattle', [22]='RecoveryReturnAcnt', [23]='RecoveryNewAcnt', [26]='EmailWarnPunish', [28]='XiaojiWarn', [29]='SystemMessEquip', [30]='MessEquip', [31]='UgcIllegal', [32]='RealtimeViolation', }
local COMPLAINT_REASON_VI = { [1]='Rớt mạng/AFK', [2]='Cố ý bị hạ', [3]='Cố ý không giao tranh tổng', [4]='Chửi bới lăng mạ', [5]='Buff bẩn', [6]='Dùng hack', [7]='Rớt mạng/AFK', [14]='Chửi bới lăng mạ', [19]='Cướp vị trí', [30]='Mua trang bị troll', [31]='Nội dung vi phạm', }
local function readableTranslation(value, key)
if type(value) ~= 'string' or not string.find(value, '%S') then
return nil
end
if string.find(string.lower(value), 'notrans', 1, true) or string.match(value, '^%x+_?##$') or (#value == 16 and string.match(value, '^%x+$')) or value == key then
return nil
end
return string.gsub(value, '[|\r\n]', ' ')
end
local function complaintReasonText(reasonIdentifier)
local rule, translatedTitle pcall(function() rule = N.GameDataMgr.instance.resComplaintRule[reasonIdentifier]
end)
if rule ~= nil then
pcall(function()
local complaintSystem = package.loaded['AOV.Complaint.ComplaintSys']
if complaintSystem and complaintSystem.GetComplaintTitle then
translatedTitle = complaintSystem.GetComplaintTitle({reasonIdentifier}, 1)
end
end)
local text = readableTranslation(translatedTitle, rule.ReportTitle)
if text then
return text
end pcall(function() translatedTitle = T(rule.ReportTitle)
end) text = readableTranslation(translatedTitle, rule.ReportTitle)
if text then
return text
end
end
return COMPLAINT_REASON_VI[reasonIdentifier] or ('Mã lý do ' .. tostring(reasonIdentifier))
end
local function complaintReasonList(record)
local reasonArray = record.ClientReasonArray or {}
local count = tonumber(record.ClientReasonArrayNum) or #reasonArray count = math.max(0, math.min(math.floor(count), #reasonArray))
local rawNames, titles, seen = {}, {}, {}
for index = 1, count do
local reasonIdentifier = tonumber(reasonArray[index])
if reasonIdentifier and reasonIdentifier > 0 and not seen[reasonIdentifier] then
seen[reasonIdentifier] = true
local rawName = COMPLAINT_REASON_NAMES[reasonIdentifier] rawNames[#rawNames + 1] = rawName and (rawName .. '(' .. tostring(reasonIdentifier) .. ')') or tostring(reasonIdentifier) titles[#titles + 1] = complaintReasonText(reasonIdentifier)
end
end
return #rawNames > 0 and table.concat(rawNames, ',') or 'None', #titles > 0 and table.concat(titles, ', ') or 'Máy chủ chưa cung cấp lý do chi tiết'
end
local function rawServerValue(v)
if v==nil then
return ''
end;return tostring(v)
end
local function formatValueName(namesByIdentifier, identifier)
if identifier == nil then
return ''
end
local valueName = namesByIdentifier[identifier]
if valueName then
return valueName .. '(' .. identifier .. ')'
end
return tostring(identifier)
end
if ComplaintMonitorRuntime == nil then
ComplaintMonitorRuntime = { pendingRecords = {}, pendingReporterIdentifier = 0, accountIdentifier = 0, accountWorldIdentifier = 0, sentRequestCount = 0, receivedResponseCount = 0, errorMessage = '', gameReportPauseCount = 0, accountGeneration = 0, }
end
function ComplaintMonitorRuntime.resetForAccount(accountIdentifier, worldIdentifier) ComplaintMonitorRuntime.accountGeneration = (ComplaintMonitorRuntime.accountGeneration or 0) + 1 ComplaintMonitorRuntime.previousAccountIdentifier = ComplaintMonitorRuntime.accountIdentifier ComplaintMonitorRuntime.accountIdentifier = accountIdentifier ComplaintMonitorRuntime.accountWorldIdentifier = worldIdentifier ComplaintMonitorRuntime.pendingRecords = {} ComplaintMonitorRuntime.pendingReporterIdentifier = 0 ComplaintMonitorRuntime.activeReporterIdentifier = 0 ComplaintMonitorRuntime.sentRequestCount = 0 ComplaintMonitorRuntime.receivedResponseCount = 0 ComplaintMonitorRuntime.errorMessage = '' ComplaintMonitorRuntime.gameReportPauseCount = 0 ComplaintMonitorRuntime.pendingRequestPollCount = 0 ComplaintMonitorRuntime.pendingResponsePollCount = 0 ComplaintMonitorRuntime.activeRequest = nil ComplaintMonitorRuntime.transportFault = false ComplaintMonitorRuntime.lastResultCode = nil
end
function ComplaintMonitorRuntime.refreshAccount()
local accountLookupSucceeded, accountIdentifier, worldIdentifier = pcall(function()
local roleInformation = N.CRoleInfoManager.instance:GetMasterRoleInfo()
if roleInformation ~= nil then
return roleInformation.playerUllUID, roleInformation.logicWorldID
end
end)
if not accountLookupSucceeded then
ComplaintMonitorRuntime.errorMessage = 'vai'
end
if not accountLookupSucceeded or accountIdentifier == nil or accountIdentifier == 0 then
return false
end
if ComplaintMonitorRuntime.accountIdentifier == 0 then
ComplaintMonitorRuntime.accountIdentifier = accountIdentifier ComplaintMonitorRuntime.accountWorldIdentifier = worldIdentifier
return true, false, 0, accountIdentifier
end
if not ComplaintMonitorRuntime.identifiersMatch(ComplaintMonitorRuntime.accountIdentifier, accountIdentifier) or ComplaintMonitorRuntime.accountWorldIdentifier ~= worldIdentifier then
local previousAccountIdentifier = ComplaintMonitorRuntime.accountIdentifier ComplaintMonitorRuntime.resetForAccount(accountIdentifier, worldIdentifier)
return true, true, previousAccountIdentifier, accountIdentifier
end ComplaintMonitorRuntime.accountWorldIdentifier = worldIdentifier
return true, false, ComplaintMonitorRuntime.accountIdentifier, accountIdentifier
end
function ComplaintMonitorRuntime.identifierText(identifier)
if type(identifier) == 'number' and math.type and math.type(identifier) == 'float' then
return string.format('%.0f', identifier)
end
return tostring(identifier or 0)
end
function ComplaintMonitorRuntime.identifiersMatch(firstIdentifier, secondIdentifier)
return ComplaintMonitorRuntime.identifierText(firstIdentifier) == ComplaintMonitorRuntime.identifierText(secondIdentifier)
end
function ComplaintMonitorRuntime.collectComplaintRecords(responseMessage, reporterIdentifier, baselineOnly)
local pd = responseMessage.PkgData or responseMessage.stPkgData
local response = pd and (pd.ComplaintRecordRsp or pd.stComplaintRecordRsp)
if response == nil then
return
end
local resultInformation = response.ResultInfo or response.stResultInfo
local rId = resultInformation and (resultInformation.ResultId or resultInformation.iResultId)
if rId ~= nil and rId ~= 0 then
ComplaintMonitorRuntime.lastResultCode = rId ComplaintMonitorRuntime.errorMessage = 'rs' .. tostring(rId)
if ComplaintMonitorPolling then
ComplaintMonitorPolling.cooldownTicks = 40
end
return
end ComplaintMonitorRuntime.lastResultCode = nil
local complaintRecords = response.RecordList or response.astRecordList
if complaintRecords == nil then
return
end
for _, complaintRecord in ipairs(_ctIter(complaintRecords, response.RecordListNum or response.iRecordListNum)) do
local beUid = complaintRecord.BeComplaintUid or complaintRecord.ullBeComplaintUid
if beUid ~= nil and ComplaintMonitorRuntime.identifiersMatch(beUid, ComplaintMonitorRuntime.accountIdentifier) then
if complaintRecord.ClientReasonArray == nil and complaintRecord.ClientReasonArrayNum == nil and complaintRecord.iClientReasonArrayNum ~= nil then
complaintRecord.ClientReasonArrayNum = complaintRecord.iClientReasonArrayNum
end
if type(complaintRecord.ClientReasonArray) == 'userdata' then
complaintRecord.ClientReasonArray = _ctIter(complaintRecord.ClientReasonArray, complaintRecord.ClientReasonArrayNum or complaintRecord.iClientReasonArrayNum)
end
local rawReasonNames, displayReasons = complaintReasonList(complaintRecord)
local gameStartTime = 0
local gbi = complaintRecord.GameBriefInfo or complaintRecord.stGameBriefInfo
if gbi ~= nil and (gbi.GameStartTime or gbi.dwGameStartTime) ~= nil then
gameStartTime = gbi.GameStartTime or gbi.dwGameStartTime
end
local maximumCheatCount, creditChangeType = 0, 0
local hasCheatCount,hasCreditChange=false,false
local complaintTypeDetails={} pcall(function()
local complaintTypeValues = complaintRecord.ComplainTypeValueList or complaintRecord.astComplainTypeValueList
if complaintTypeValues ~= nil then
for valueIndex, complaintTypeValue in ipairs(_ctIter(complaintTypeValues, complaintRecord.ComplainTypeCnt or complaintRecord.iComplainTypeCnt)) do
local cheatCount = complaintTypeValue.BeComplaintCheatCount or 0
if complaintTypeValue.BeComplaintCheatCount~=nil then
hasCheatCount=true
end
if complaintTypeValue.ChgCreditType~=nil then
hasCreditChange=true
end complaintTypeDetails[#complaintTypeDetails+1]=tostring(valueIndex)..':'..rawServerValue(complaintTypeValue.BeComplaintCheatCount)..','..rawServerValue(complaintTypeValue.ChgCreditType)
if cheatCount > maximumCheatCount then
maximumCheatCount = cheatCount
end
local currentCreditChangeType = complaintTypeValue.ChgCreditType or 0
if currentCreditChangeType ~= 0 then
creditChangeType = currentCreditChangeType
end
end
end
end) ComplaintMonitorRuntime.pendingRecords[#ComplaintMonitorRuntime.pendingRecords + 1] = string.format('%s|%s|%s|%s|%s|%s|%s|%s|%s|%s|%s|%s|%s|%s|%s|%s', baselineOnly and 'B' or 'R', ComplaintMonitorRuntime.identifierText(reporterIdentifier), ComplaintMonitorRuntime.identifierText(beUid), ComplaintMonitorRuntime.identifierText(ComplaintMonitorRuntime.accountIdentifier), tostring(gameStartTime), rawReasonNames, rawServerValue(complaintRecord.DelCreditValue or complaintRecord.iDelCreditValue), rawServerValue(complaintRecord.DelBehaviorValue or complaintRecord.iDelBehaviorValue), formatValueName(COMPLAINT_RESULT_NAMES, complaintRecord.Result or complaintRecord.iResult), hasCheatCount and tostring(maximumCheatCount)or '', rawServerValue(complaintRecord.LeftCreditValue or complaintRecord.iLeftCreditValue), rawServerValue(complaintRecord.PassiveEmailWarnCnt or complaintRecord.dwPassiveEmailWarnCnt), hasCreditChange and formatValueName(COMPLAINT_REASON_NAMES, creditChangeType)or '', displayReasons,rawServerValue(rId),table.concat(complaintTypeDetails,';'))
end
end
end
function ComplaintMonitorRuntime.forwardGameResponse(responseMessage, requestMessage) ComplaintMonitorRuntime.trackedGameRequests[requestMessage] = nil
local network = N.NetworkModule.instance
local handler = network.registeredHandlers[M.CSID_CMD_COMPLAINT_RECORD_RSP]
if handler then
return handler(responseMessage, requestMessage)
end
end
function ComplaintMonitorRuntime.ensureNetworkWrapper()
local network = N.NetworkModule.instance
local networkClass = package.loaded['AOV.CSExtension.NetworkModule']
if networkClass == nil or type(networkClass.SendLobbyMsg) ~= 'function' or type(network.pendingReqInfoList) ~= 'table' then
error('network_wrapper_missing')
end
if ComplaintMonitorRuntime.networkQueue ~= network.pendingReqInfoList then
ComplaintMonitorRuntime.networkQueue = network.pendingReqInfoList ComplaintMonitorRuntime.trackedGameRequests = {} ComplaintMonitorRuntime.activeRequest = nil ComplaintMonitorRuntime.pendingReporterIdentifier = 0 ComplaintMonitorRuntime.transportFault = false
end
local sc = rawget(_G, '__lwsMatchProfileNames')
if type(sc)=='table' and sc.status~='idle' then
return network
end
if networkClass.SendLobbyMsg ~= ComplaintMonitorRuntime.sendWrapper then
ComplaintMonitorRuntime.originalSendLobbyMsg = networkClass.SendLobbyMsg ComplaintMonitorRuntime.sendWrapper = function(self, packet, ...)
local showAlert, responseId = ...
local gameQuery = packet and packet.PkgHead and packet.PkgHead.MsgID == M.CSID_CMD_COMPLAINT_RECORD_REQ and responseId == nil
if not gameQuery then
return ComplaintMonitorRuntime.originalSendLobbyMsg(self, packet, ...)
end
local args=table.pack(...) args[2]=M.CSID_CMD_COMPLAINT_RECORD_RSP args[3]=ComplaintMonitorRuntime.forwardGameResponse args.n=math.max(args.n,3)
local results=table.pack(ComplaintMonitorRuntime.originalSendLobbyMsg( self,packet,table.unpack(args,1,args.n)))
if results[1] == true then
ComplaintMonitorRuntime.trackedGameRequests[packet] = true
end
return table.unpack(results,1,results.n)
end networkClass.SendLobbyMsg = ComplaintMonitorRuntime.sendWrapper
end
return network
end
function ComplaintMonitorRuntime.syncPendingRequest(network)
local queue = network.pendingReqInfoList[M.CSID_CMD_COMPLAINT_RECORD_RSP] or {}
local present = {}
for _, info in ipairs(queue) do
present[info.req] = true
end
local active = ComplaintMonitorRuntime.activeRequest
if active ~= nil and not present[active] then
ComplaintMonitorRuntime.activeRequest = nil ComplaintMonitorRuntime.pendingReporterIdentifier = 0 ComplaintMonitorRuntime.transportFault = true ComplaintMonitorRuntime.errorMessage = 'timeout_relogin'
end
for packet in pairs(ComplaintMonitorRuntime.trackedGameRequests) do
if not present[packet] then
ComplaintMonitorRuntime.trackedGameRequests[packet] = nil ComplaintMonitorRuntime.transportFault = true ComplaintMonitorRuntime.errorMessage = 'timeout_relogin'
end
end
return #queue > 0
end
function ComplaintMonitorRuntime.handleComplaintResponse(responseMessage, requestMessage, requestedReporter, baselineOnly)
if requestMessage ~= ComplaintMonitorRuntime.activeRequest then
return
end ComplaintMonitorRuntime.activeRequest = nil ComplaintMonitorRuntime.pendingReporterIdentifier = 0 ComplaintMonitorRuntime.receivedResponseCount = ComplaintMonitorRuntime.receivedResponseCount + 1
if ComplaintMonitorRuntime.transportFault then
return
end
local reporterIdentifier = nil pcall(function() reporterIdentifier = requestMessage.PkgData.ComplaintRecordReq.Uid
end)
if reporterIdentifier == nil then
reporterIdentifier = requestedReporter
end
local recordReadSucceeded, recordReadError = pcall(ComplaintMonitorRuntime.collectComplaintRecords, responseMessage, reporterIdentifier, baselineOnly)
if not recordReadSucceeded then
ComplaintMonitorRuntime.errorMessage = 'doc:' .. tostring(recordReadError)
else
local response = responseMessage.PkgData.ComplaintRecordRsp
local resultInfo = response and response.ResultInfo
if response ~= nil and response.RecordList ~= nil and (resultInfo == nil or resultInfo.ResultId == nil or resultInfo.ResultId == 0) and ComplaintMonitorPolling ~= nil then
for _, candidate in ipairs(ComplaintMonitorPolling.candidates) do
if ComplaintMonitorRuntime.identifiersMatch(candidate.userIdentifier, reporterIdentifier) then
candidate.baselineComplete = true break
end
end
end
end
end
function ComplaintMonitorRuntime.requestComplaintHistory(reporterIdentifier, worldIdentifier, baselineOnly)
local accountReady, accountChanged = ComplaintMonitorRuntime.refreshAccount()
if not accountReady then
return '0'
end
if accountChanged then
return '4'
end
local requestGeneration = ComplaintMonitorRuntime.accountGeneration or 0
local requestSucceeded, requestStatus = pcall(function()
local networkModule = ComplaintMonitorRuntime.ensureNetworkWrapper()
local busy = ComplaintMonitorRuntime.syncPendingRequest(networkModule)
if ComplaintMonitorRuntime.transportFault then
return '5'
end
if busy then
return '3'
end
local requestFields = { ComplaintRecordReq = { Uid = reporterIdentifier, LogicWorldID = worldIdentifier } }
local requestPacket = networkModule:CreateDefaultCSPKG(M.CSID_CMD_COMPLAINT_RECORD_REQ, requestFields) ComplaintMonitorRuntime.pendingReporterIdentifier = reporterIdentifier ComplaintMonitorRuntime.activeReporterIdentifier = reporterIdentifier ComplaintMonitorRuntime.activeRequest = requestPacket
local sent = networkModule:SendLobbyMsg(requestPacket, false, M.CSID_CMD_COMPLAINT_RECORD_RSP, function(responseMessage, requestMessage)
if requestGeneration ~= ComplaintMonitorRuntime.accountGeneration then
return
end ComplaintMonitorRuntime.handleComplaintResponse(responseMessage, requestMessage, reporterIdentifier, baselineOnly)
end)
if sent ~= true then
ComplaintMonitorRuntime.activeRequest = nil ComplaintMonitorRuntime.pendingReporterIdentifier = 0 ComplaintMonitorRuntime.errorMessage = 'send_rejected'
return '0'
end ComplaintMonitorRuntime.sentRequestCount = ComplaintMonitorRuntime.sentRequestCount + 1
return '1'
end)
if not requestSucceeded then
ComplaintMonitorRuntime.activeRequest = nil ComplaintMonitorRuntime.pendingReporterIdentifier = 0 ComplaintMonitorRuntime.errorMessage = 'send:' .. tostring(requestStatus)
return '0'
end
return requestStatus
end
function ComplaintMonitorRuntime.takePendingRecords() pcall(function() ComplaintMonitorRuntime.syncPendingRequest(ComplaintMonitorRuntime.ensureNetworkWrapper())
end)
if #ComplaintMonitorRuntime.pendingRecords == 0 then
local status = string.format('#|%d|%d|%s|%s', ComplaintMonitorRuntime.sentRequestCount, ComplaintMonitorRuntime.receivedResponseCount, tostring(ComplaintMonitorRuntime.pendingReporterIdentifier), ComplaintMonitorRuntime.errorMessage) ComplaintMonitorRuntime.errorMessage = ''
return status
end
local records = table.concat(ComplaintMonitorRuntime.pendingRecords, '\n') ComplaintMonitorRuntime.pendingRecords = {}
return records
end
return 'OK'
end)
if installationSucceeded then
return installationResult
end
return 'E:' .. tostring(installationResult)
end
local function pollDonor()
return (function()
if ComplaintMonitorRuntime == nil or ComplaintMonitorRuntime.requestComplaintHistory == nil or ComplaintMonitorRuntime.takePendingRecords == nil then
return 'E:soito_missing'
end
if ComplaintMonitorPolling == nil then
ComplaintMonitorPolling = { candidates = {}, candidatesByIdentifier = {}, candidateIndex = 1, cooldownTicks = 0, captureError = '', buildingBaseline = true, captureSequence = 0, }
end
local pollingState = ComplaintMonitorPolling
if pollingState.buildingBaseline == nil then
pollingState.buildingBaseline = true
end
if pollingState.captureSequence == nil then
pollingState.captureSequence = 0
end
local MAX_RECENT_PLAYERS = 36
local function sanitizeText(value)
local text = tostring(value or '')
return string.gsub(text, '[|\r\n]', ' ')
end
local function formatUserIdentifier(value)
return ComplaintMonitorRuntime.identifierText(value)
end
local accountReady, accountChanged, previousAccountIdentifier, currentAccountIdentifier = ComplaintMonitorRuntime.refreshAccount()
if not accountReady then
return '#|soito|account_pending'
end
if pollingState.accountGeneration == nil then
pollingState.accountGeneration = ComplaintMonitorRuntime.accountGeneration or 0
end
if accountChanged or pollingState.accountGeneration ~= (ComplaintMonitorRuntime.accountGeneration or 0) then
pollingState.candidates = {} pollingState.candidatesByIdentifier = {} pollingState.candidateIndex = 1 pollingState.cooldownTicks = 0 pollingState.captureError = '' pollingState.buildingBaseline = true pollingState.captureSequence = 0 pollingState.accountGeneration = ComplaintMonitorRuntime.accountGeneration or 0
return '#|soito|account_changed|old=' .. formatUserIdentifier(accountChanged and previousAccountIdentifier or ComplaintMonitorRuntime.previousAccountIdentifier) .. '|new=' .. formatUserIdentifier(currentAccountIdentifier)
end
local function captureCandidates()
local captureSucceeded, captureError = pcall(function()
local playerCenter = CS.Kyrios.KyriosFramework.playerCenter
if playerCenter == nil then
error('player_center')
end
local allPlayers = playerCenter:GetAllPlayers()
if allPlayers == nil then
error('player_list')
end
local playerCount = tonumber(allPlayers.Count)
if playerCount == nil or playerCount < 0 or playerCount > 32 then
error('player_count')
end
local capturedPlayers, capturedByIdentifier = {}, {}
for playerIndex = 0, playerCount - 1 do
local player = allPlayers[playerIndex]
if player ~= nil and not player.Computer then
local userIdentifier = player.PlayerUId
local worldIdentifier = tonumber(player.LogicWrold) or 0
if userIdentifier ~= nil and userIdentifier ~= 0 and worldIdentifier > 0 and not ComplaintMonitorRuntime.identifiersMatch(userIdentifier, currentAccountIdentifier) then
local identifierKey = formatUserIdentifier(userIdentifier)
local captured = capturedByIdentifier[identifierKey]
if captured == nil then
captured = { identifierKey = identifierKey, userIdentifier = userIdentifier } capturedByIdentifier[identifierKey] = captured capturedPlayers[#capturedPlayers + 1] = captured
end captured.playerName = sanitizeText(player.Name) captured.worldIdentifier = worldIdentifier
end
end
end pollingState.captureSequence = pollingState.captureSequence + 1
local currentByIdentifier = {}
for _, captured in ipairs(capturedPlayers) do
local key = captured.identifierKey
local candidate = pollingState.candidatesByIdentifier[key]
if candidate == nil then
candidate = { userIdentifier = captured.userIdentifier, baselineComplete = false } pollingState.candidatesByIdentifier[key] = candidate pollingState.candidates[#pollingState.candidates + 1] = candidate
end candidate.playerName = captured.playerName candidate.worldIdentifier = captured.worldIdentifier candidate.lastSeenCapture = pollingState.captureSequence currentByIdentifier[key] = true
end
local pendingReporter = ComplaintMonitorRuntime.pendingReporterIdentifier or 0
local protectedReporter = pendingReporter ~= 0 and formatUserIdentifier(pendingReporter) or nil
while #pollingState.candidates > MAX_RECENT_PLAYERS do
local oldestIndex, oldestCapture = nil, nil
for index, candidate in ipairs(pollingState.candidates) do
local key = formatUserIdentifier(candidate.userIdentifier)
local seenAt = candidate.lastSeenCapture or 0
if not currentByIdentifier[key] and key ~= protectedReporter and (oldestIndex == nil or seenAt < oldestCapture) then
oldestIndex, oldestCapture = index, seenAt
end
end
if oldestIndex == nil then
break
end
local removed = table.remove(pollingState.candidates, oldestIndex) pollingState.candidatesByIdentifier[formatUserIdentifier(removed.userIdentifier)] = nil
if oldestIndex < pollingState.candidateIndex then
pollingState.candidateIndex = pollingState.candidateIndex - 1
end
end
if pollingState.candidateIndex < 1 or pollingState.candidateIndex > #pollingState.candidates then
pollingState.candidateIndex = 1
end pollingState.captureError = ''
end)
if not captureSucceeded then
pollingState.captureError = sanitizeText(captureError)
end
end
local function splitRecordFields(recordLine)
local recordFields = {}
for fieldValue in string.gmatch(recordLine .. '|', '(.-)|') do
recordFields[#recordFields + 1] = fieldValue
end
return recordFields
end
local function convertRecords(recordText)
local convertedRecords = {}
for recordLine in string.gmatch(recordText .. '\n', '(.-)\n') do
if string.sub(recordLine, 1, 2) == 'R|' or string.sub(recordLine, 1, 2) == 'B|' then
local recordFields = splitRecordFields(recordLine)
local reporterIdentifier = recordFields[2] or '0'
local reporterCandidate = pollingState.candidatesByIdentifier[reporterIdentifier]
local reporterName = reporterCandidate and reporterCandidate.playerName or ('UID ' .. reporterIdentifier)
local targetIdentifier = recordFields[3] or '0'
local currentAccountIdentifier = recordFields[4] or '0'
local gameStartTime = recordFields[5] or '0'
local rawReasons = recordFields[6] or 'Không rõ'
local complaintResult = recordFields[9] or 'Unknown'
local displayReasons = recordFields[14] or ''
local recordKind = string.sub(recordLine, 1, 1) convertedRecords[#convertedRecords + 1] = table.concat({ recordKind, reporterIdentifier, reporterName, targetIdentifier, currentAccountIdentifier, gameStartTime, rawReasons, complaintResult, displayReasons }, '|')
end
end
if #convertedRecords == 0 then
return recordText
end
return table.concat(convertedRecords, '\n')
end
local pendingResponse = ComplaintMonitorRuntime.takePendingRecords()
if pendingResponse ~= nil and (string.sub(pendingResponse, 1, 2) == 'R|' or string.sub(pendingResponse, 1, 2) == 'B|') then
return convertRecords(pendingResponse)
end
if ComplaintMonitorRuntime.transportFault then
return '#|soito|timeout_relogin'
end
if pollingState.buildingBaseline and (ComplaintMonitorRuntime.pendingReporterIdentifier or 0) == 0 and (ComplaintMonitorRuntime.sentRequestCount or 0) > 0 and (ComplaintMonitorRuntime.receivedResponseCount or 0) >= (ComplaintMonitorRuntime.sentRequestCount or 0) then
local allReady = #pollingState.candidates > 0
for _, candidate in ipairs(pollingState.candidates) do
if not candidate.baselineComplete then
allReady = false; break
end
end
if allReady then
pollingState.buildingBaseline = false
end
end captureCandidates() ComplaintMonitorPolling._captureFn = captureCandidates
if #pollingState.candidates == 0 then
local nowClk = tonumber(m.api.clock and m.api.clock() or 0) or 0
if (not pollingState.histLoading) and (nowClk >= (pollingState.nextHistAt or 0) or nowClk < (pollingState.nextHistAt or 0) - 30) then
pollingState.nextHistAt = nowClk + 15.0; pollingState.histLoading = true
local genHist = pollingState.accountGeneration pcall(function()
local net = ComplaintMonitorRuntime.ensureNetworkWrapper()
local reqId = (M and M.CSID_CMD_FIGHTHISTORYLIST_REQ) or 1441
local rspId = (M and (M.SCID_CMD_FIGHTHISTORYLIST_RSP or M.CSID_CMD_FIGHTHISTORYLIST_RSP)) or 1442
local wId = ComplaintMonitorRuntime.accountWorldIdentifier
local pkg = net:CreateDefaultCSPKG(reqId, { FightHistoryListReq = { Uid = currentAccountIdentifier, LogicWorldID = wId } }) pcall(function() pkg.stPkgData.stFightHistoryListReq.ullUid = currentAccountIdentifier; pkg.stPkgData.stFightHistoryListReq.dwLogicWorldID = wId
end)
local okS = net:SendLobbyMsg(pkg, false, rspId, function(rspMsg) pollingState.histLoading = false
if genHist ~= pollingState.accountGeneration then
return
end pcall(function()
local body = rspMsg and (rspMsg.PkgData or rspMsg.stPkgData) or rspMsg
local hrsp = body and (body.FightHistoryListRsp or body.stFightHistoryListRsp)
if not hrsp then
return
end
local rd = hrsp.RecordDetail or hrsp.stRecordDetail or hrsp
local succ = rd.Succ or rd.stSucc or rd.OfSucc or rd
local rl = (succ and (succ.RecordList or succ.stRecordList)) or succ
local recs = _ctIter(rl and (rl.Record or rl.astRecord or rl.RecordList))
for rIdx = 1, math.min(#recs, 6) do
local rec = recs[rIdx]
local pList = rec and (rec.PlayerFightData or rec.astPlayerFightData)
for _, pd in ipairs(_ctIter(pList, rec and (rec.bPlayerCnt or rec.PlayerCnt))) do
local pUid = pd.RealAcntUid or pd.ullRealAcntUid or pd.PlayerUid or pd.ullPlayerUid or pd.Uid
local pW = tonumber(pd.RealAcntLogicWorldID or pd.iRealAcntLogicWorldID or pd.PlayerLogicWorldID or pd.iPlayerLogicWorldID or pd.LogicWorldID) or 0
if pUid ~= nil and pUid ~= 0 and pW > 0 and not ComplaintMonitorRuntime.identifiersMatch(pUid, currentAccountIdentifier) then
local key = formatUserIdentifier(pUid)
if pollingState.candidatesByIdentifier[key] == nil and #pollingState.candidates < MAX_RECENT_PLAYERS then
local nm = sanitizeText(_ctName(pd.szPlayerName or pd.PlayerName))
if nm == '' then
nm = 'UID ' .. key
end
local c = { userIdentifier = pUid, worldIdentifier = pW, playerName = nm, baselineComplete = false, lastSeenCapture = pollingState.captureSequence } pollingState.candidatesByIdentifier[key] = c; pollingState.candidates[#pollingState.candidates + 1] = c
end
end
end
end pollingState.histFetched = true
end)
end)
if okS ~= true then
pollingState.histLoading = false
end
end)
end
return '#|soito|empty|' .. sanitizeText(pollingState.captureError)
end
if pollingState.cooldownTicks > 0 then
pollingState.cooldownTicks = pollingState.cooldownTicks - 1
return '#|soito|cooldown|' .. tostring(#pollingState.candidates) .. '|result=' .. tostring(ComplaintMonitorRuntime.lastResultCode or 0) .. '|'
end
if pollingState.candidateIndex > #pollingState.candidates then
pollingState.candidateIndex = 1
end
local reporterCandidate = pollingState.candidates[pollingState.candidateIndex]
local requestStatus = ComplaintMonitorRuntime.requestComplaintHistory( reporterCandidate.userIdentifier, reporterCandidate.worldIdentifier, not reporterCandidate.baselineComplete)
if requestStatus == '1' then
pollingState.candidateIndex = pollingState.candidateIndex + 1
if pollingState.candidateIndex > #pollingState.candidates then
pollingState.candidateIndex = 1     pollingState.cooldownTicks = 0
end
end
return '#|soito|q=' .. tostring(requestStatus) .. '|uid=' .. formatUserIdentifier(reporterCandidate.userIdentifier) .. '|count=' .. tostring(#pollingState.candidates) .. '|result=' .. tostring(ComplaintMonitorRuntime.lastResultCode or 0) .. '|raw=' .. sanitizeText(pendingResponse)
end)()
end
local ready, nextPoll, queued = false, 0, {}
local wasDisabled=false
local ignoredRequests=setmetatable({},{__mode='k'})
local ignoreResponse=false
local trackingSince=nil
local queryAccount, querySeen = nil, {} m.queryStatus='Chờ lấy danh sách người chơi trong trận.'
local function split(line)
local fields={}
for field in (line..'|'):gmatch('(.-)|') do
fields[#fields+1]=field
end
return fields
end
local function syncLedger()
if queryAccount==m.account then
return
end queryAccount=m.account;querySeen={};queued={} trackingSince=tonumber(m.api.now())
for id in m.api.read(m.dir..'/query_seen.tsv'):gmatch('([^\n]+)\n') do
querySeen[id]=true
end
for _,r in ipairs(m.records) do
if r.source=='server_history' then
querySeen[r.id]=true
end
end
end
local function accept(line)
local f=split(line)
if (#f~=14 and #f~=16) or (f[1]~='B' and f[1]~='R' and f[1]~='I') then
return true
end
local uid,world=m.account:match('^(%d+)_(%d+)$')
if f[3]~=uid or f[4]~=uid then
return true
end
if not f[2]:match('^%d+$') or f[2]=='0' then
return true
end
local gameTime=tonumber(f[5])
local now=tonumber(m.api.now())
if not now or not gameTime or gameTime<=0 or gameTime>now+300 then
m.queryStatus='Máy chủ chưa cung cấp thời gian trận hợp lệ; chưa tính bản ghi.'
return true
end
local candidate=ComplaintMonitorPolling and ComplaintMonitorPolling.candidatesByIdentifier[f[2]]
if not candidate or not candidate.worldIdentifier then
return true
end
local id='query:'..f[2]..':'..tostring(candidate.worldIdentifier)..':'..f[5]
if querySeen[id] and m.seen[id]then
m.serverDetails.capture(id,f,now);return true
end
local freshMatch=trackingSince and gameTime>=trackingSince and now>=m.since
if f[1]=='I'then
m.api.append(m.dir..'/query_seen.tsv',id..'\n');querySeen[id]=true;return true
end
local historyOnly=(f[1]=='B'and not freshMatch)or (querySeen[id]and not m.seen[id])
local name=clean(candidate.playerName or f[2])
local r={id=id,event=historyOnly and gameTime or now,received=now,basis=historyOnly and 'server_game_start_time'or 'first_received_time',desk=f[5],seq=f[2], reason=clean(f[14]),warn=clean(f[9]), subject='Bản ghi tố cáo từ '..name..' | trận '..m.formatTime(gameTime),source='server_history'}
local row=table.concat({'R15',r.id,integer(r.event),integer(r.received),r.basis, r.desk,r.seq,r.reason,r.warn,r.subject,r.source},'\t')..'\n' m.serverDetails.capture(id,f,now,r) m.api.append(m.path,row) m.records[#m.records+1]=r;m.seen[id]=true;querySeen[id]=true
if not historyOnly then
m.pending=m.pending+1;m.api.set(key('Pending'),m.pending)end m.queryStatus=historyOnly and 'Đã lưu bản ghi lịch sử máy chủ trả về.'or 'Đã nhận bản ghi tố cáo mới từ máy chủ.'
return true
end
local function consume()
if not m.refresh() or not m.enabled or m.retired then
if ComplaintMonitorRuntime then
ComplaintMonitorRuntime.pendingRecords={}
end queued={};return
end syncLedger()
local runtime=ComplaintMonitorRuntime
if runtime then
local uid,world=m.account:match('^(%d+)_(%d+)$')
if runtime.identifierText(runtime.accountIdentifier)~=uid or tostring(runtime.accountWorldIdentifier)~=world then
runtime.pendingRecords={};queued={};return
end
for _,line in ipairs(runtime.pendingRecords) do
if ignoreResponse then
line='I'..line:sub(2)
end queued[#queued+1]=line
end runtime.pendingRecords={}
end
while #queued>0 do
accept(queued[1])   table.remove(queued,1)
end m.notify()
end
local nextBatCap = 0
function m.queryPulse()
local ok,err=pcall(function()
if m.retired or not m.enabled then
return
end consume()
local clock=m.api.clock and m.api.clock() or m.api.now()
if m.api.battle() then
if clock>=nextBatCap or clock<nextBatCap-10 then
nextBatCap=clock+5.0 pcall(function()
if ComplaintMonitorRuntime and ComplaintMonitorRuntime.refreshAccount() and ComplaintMonitorPolling and ComplaintMonitorPolling._captureFn then
ComplaintMonitorPolling._captureFn()
end
end)
end m.queryMeta={candidates=ComplaintMonitorPolling and #ComplaintMonitorPolling.candidates or 0,sent=ComplaintMonitorRuntime and ComplaintMonitorRuntime.sentRequestCount or 0,recv=ComplaintMonitorRuntime and ComplaintMonitorRuntime.receivedResponseCount or 0} m.queryStatus='Đang giao tranh: nhận dữ liệu có sẵn, truy vấn mới chờ sau trận.'
return
end
if clock<nextPoll then
return
end nextPoll=clock+0.25
if not ready then
local result=installDonor()
if result~='OK' then
error(result)
end
local original=ComplaintMonitorRuntime.collectComplaintRecords ComplaintMonitorRuntime.collectComplaintRecords=function(...) original(...)     consume()
end
local handle=ComplaintMonitorRuntime.handleComplaintResponse ComplaintMonitorRuntime.handleComplaintResponse=function(response,request,reporter,baselineOnly) ignoreResponse=ignoredRequests[request] and true or false
if ignoreResponse then
baselineOnly=true;ignoredRequests[request]=nil
end
local ok,result=pcall(handle,response,request,reporter,baselineOnly) ignoreResponse=false
if not ok then
error(result)
end
return result
end ready=true
end
local status=pollDonor()
if status:sub(1,2)=='R|' or status:sub(1,2)=='B|' then
error('Unexpected undelivered donor record')
elseif status:find('timeout_relogin',1,true) then
m.queryStatus='Truy vấn hết hạn; cần đăng nhập lại để tránh nhận nhầm phản hồi.'
elseif status:find('account_pending',1,true) then
m.queryStatus='Chờ đăng nhập.'
elseif status:find('empty|',1,true) then
m.queryStatus='Chờ lấy danh sách người chơi trong trận.'
elseif ComplaintMonitorRuntime.lastResultCode~=nil then
m.queryStatus='Máy chủ trả lỗi '..tostring(ComplaintMonitorRuntime.lastResultCode)..'; chưa thể kết luận.'
elseif ComplaintMonitorRuntime.sentRequestCount>0 then
local count=#ComplaintMonitorPolling.candidates m.queryStatus='Đang theo dõi '..integer(count)..' người chơi; gửi='.. integer(ComplaintMonitorRuntime.sentRequestCount)..', nhận='.. integer(ComplaintMonitorRuntime.receivedResponseCount)..'.'
elseif ComplaintMonitorRuntime.errorMessage~='' then
m.queryStatus='Bộ theo dõi máy chủ chưa sẵn sàng: '..clean(ComplaintMonitorRuntime.errorMessage)
else m.queryStatus=m.api.battle() and 'Game đang chặn truy vấn khi giao tranh; sẽ thử lại sau trận.' or 'Chưa gửi được truy vấn tố cáo.'
end m.queryMeta={candidates=ComplaintMonitorPolling and #ComplaintMonitorPolling.candidates or 0,sent=ComplaintMonitorRuntime and ComplaintMonitorRuntime.sentRequestCount or 0,recv=ComplaintMonitorRuntime and ComplaintMonitorRuntime.receivedResponseCount or 0,histFetched=ComplaintMonitorPolling and ComplaintMonitorPolling.histFetched==true}
end)
if not ok then
m.queryStatus='Bộ theo dõi máy chủ chưa sẵn sàng: '..clean(err)
end
end
function m.stopQuery() m.retired=true
local runtime=ComplaintMonitorRuntime
if not runtime then
return
end
local class=package.loaded['AOV.CSExtension.NetworkModule']
if class and class.SendLobbyMsg==runtime.sendWrapper then
class.SendLobbyMsg=runtime.originalSendLobbyMsg
end
end
function m.querySetEnabled(value)
if not value then
wasDisabled=true;queued={}
local active=ComplaintMonitorRuntime and ComplaintMonitorRuntime.activeRequest
if active then
ignoredRequests[active]=true
end
return
end
if wasDisabled and ComplaintMonitorPolling then
for _,candidate in ipairs(ComplaintMonitorPolling.candidates) do
candidate.baselineComplete=false
end ComplaintMonitorPolling.buildingBaseline=true
end
if wasDisabled then
trackingSince=tonumber(m.api.now())
end wasDisabled=false
end
end attachQueryMonitor(m)
local function attachRanks(m)
local r={enabled=false,account=nil,rows={},state='Chờ dữ liệu đối thủ.',error='',nextScan=0} m.rank=r
local function text(v)
return clean(v):gsub('<[^>]*>',''):gsub('[<>|]',''):sub(1,160)
end
local function uint(v,max) v=tonumber(v)
if not v or v~=v or v<0 or v>max or v~=math.floor(v) then
return nil
end
return v
end
local function id(v)
local s=tostring(v or '')
if s:match('^%d+$') and s~='0' then
return s
end
end
local function playerKey(uid,world)
return uid..'_'..integer(world)
end
local function preference()
return 'vitduck.Rank.R19.'..r.account..'.Enabled'
end
local function clear() r.rows={};r.context=nil;r.notified=false;r.known=0;r.stableSince=0
end r.api={ phase=function()
local state=N.GameStateCtrl and N.GameStateCtrl.instance
if state and state.isLoadingState then
return 'loading'
end
if m.api.battle() then
return 'battle'
end
local select=N.CHeroSelectBaseSystem.instance
if select and select.m_isInHeroSelectState then
return 'select'
end
return 'idle'
end, players=function()
local center=CS.Kyrios.KyriosFramework.playerCenter
if not center then
return {}
end
local players=center:GetAllPlayers()
if not players then
return {}
end
local count=uint(players.Count,32)
if not count then
error('Danh sách người chơi chưa sẵn sàng.')
end
local snapshot={}
for i=0,count-1 do
local p=players[i]
if p then
snapshot[#snapshot+1]={ uid=p.PlayerUId,world=p.LogicWrold,camp=CS.System.Convert.ToInt32(p.PlayerCamp),pos=p.CampPos,name=p.Name, computer=p.Computer or p.IsServerAIAgent or p.bServerAI or p.bWarmBattleFakePlayerInfo, mirror=p.mirrorID,grade=p.GradeOfRank,class=p.ClassOfRank,score=p.ScoreOfRank, }
end
end
return snapshot
end, selection=function()
local system=N.CHeroSelectBaseSystem.instance
if not system or not system.m_isInHeroSelectState then
return {}
end
local allowed={}
for camp=1,2 do
for pos=0,5 do
local campEnum=camp==1 and CS.CSProtocol.COM_PLAYERCAMP.COM_PLAYERCAMP_1 or CS.CSProtocol.COM_PLAYERCAMP.COM_PLAYERCAMP_2
local ok,member=pcall(system.GetMemberInfoByPosOfCamp,system,campEnum,pos)
if ok and member then
local uid,world=id(member.ullUid),uint(member.iLogicWorldID,2147483647)
if uid and world and world>0 then
allowed[playerKey(uid,world)]=camp
end
end
end
end
return allowed
end, format=function(grade,class,score)
return CS.Assets.Scripts.GameSystem.CLadderView.GetRankTitle(grade,class,score,nil)
end, }
local function clock()
return m.api.clock and m.api.clock() or m.api.now()
end
local function refreshAccount()
local account=m.api.account()
if not account then
r.account=nil;r.enabled=false;clear();r.state='Chờ đăng nhập.'
return false
end
if account~=r.account then
r.account=account;clear();r.nextScan=0;r.error=''
end r.enabled=m.api.get(preference(),0)==1
return true
end
local function readable(value)
return type(value)=='string' and value:find('%S') and not value:lower():find('notrans',1,true) and not value:match('^%x+_?##$')
end
local function title(p)
local grade,class,score=uint(p.grade,255),uint(p.class,4294967295),uint(p.score,4294967295)
if not grade or grade==0 or not class or not score then
return 'Chưa có dữ liệu rank',false
end
local ok,name=pcall(r.api.format,grade,class,score)
if ok and readable(name) then
return text(name),true
end
return 'Mã rank '..integer(grade)..' / hạng '..integer(class)..' / giá trị '..integer(score),true
end
function r.collect(phase)
if not refreshAccount() then
return false
end phase=phase or r.api.phase()
if phase~='select' and phase~='loading' and phase~='battle' then
clear();r.phase='idle';r.state='Chưa có trận hiện tại. Chờ ban/pick hoặc màn hình tải trận.';return false
end
if r.phase=='battle' and phase=='select' then
clear()
end r.phase=phase
local allowed=phase=='select' and r.api.selection() or nil
local players=r.api.players()
local selfCamp
for _,p in ipairs(players) do
local uid,world=id(p.uid),uint(p.world,2147483647)
if uid and world and playerKey(uid,world)==r.account and (not allowed or allowed[r.account]==tonumber(p.camp)) then
local camp=tonumber(p.camp)
if camp==1 or camp==2 then
selfCamp=camp
end
end
end
if not selfCamp then
clear();r.state='Chờ dữ liệu người chơi của trận hiện tại; chưa xác định được phe đối thủ.';return false
end
local rows,seen,keys={}, {}, {}
local known=0
for _,p in ipairs(players) do
local uid,world=id(p.uid),uint(p.world,2147483647)
local camp=tonumber(p.camp)
if uid and world and world>0 and (camp==1 or camp==2) and camp~=selfCamp and not p.computer and (p.mirror==nil or tostring(p.mirror)=='0') then
local k=playerKey(uid,world)
if not seen[k] and (not allowed or allowed[k]==camp) then
seen[k]=true;keys[#keys+1]=k
local rank,available=title(p) rows[#rows+1]={key=k,name=text(p.name),rank=rank,known=available,pos=uint(p.pos,32) or 32}
if available then
known=known+1
end
end
end
end table.sort(rows,function(a,b)
return a.pos==b.pos and a.key<b.key or a.pos<b.pos
end) table.sort(keys)
local context=r.account..':'..selfCamp..':'..table.concat(keys,',')
if context~=r.context then
r.context=context;r.notified=false;r.stableSince=clock()
end r.rows=rows;r.known=known;r.error='' r.state=#rows>0 and ('Có dữ liệu rank '..integer(known)..'/'..integer(#rows)..' đối thủ.') or 'Máy chủ chưa cung cấp danh tính/rank đối thủ ở giai đoạn này; đang chờ.'
return #rows>0
end
local function scan(phase)
local ok,result=pcall(r.collect,phase)
if not ok then
clear();r.error=text(result);r.state='Dữ liệu rank chưa sẵn sàng: '..r.error
return false
end
return result
end
function r.render()
if #r.rows==0 then
return 'Rank đối thủ: '..r.state
end
local lines={'RANK ĐỐI THỦ ('..integer(r.known)..'/'..integer(#r.rows)..')'..(r.phase=='loading' and ' — ĐANG TẢI TRẬN' or '')}
for i,p in ipairs(r.rows) do
lines[#lines+1]=integer(i)..'. '..(p.name~='' and p.name or 'Người chơi')..': '..p.rank
end
return table.concat(lines,'\n')
end
function m.rankTick()
local ok,err=pcall(function()
if m.retired or not refreshAccount() or not r.enabled then
return
end
local now=clock()
local phase=r.api.phase()
if phase~=r.tickPhase then
r.nextScan=0;r.tickPhase=phase
end
if now<r.nextScan then
return
end r.nextScan=now+(phase=='loading' and 0.25 or 1)
if not scan(phase) or r.known==0 or r.notified or (phase~='loading' and now-r.stableSince<1) then
return
end
if m.api.tip(r.render())~=false then
r.notified=true
end
end)
if not ok then
r.error=text(err)
end
end
function m.rankCommand(command)
local ok,result=pcall(function()
if not refreshAccount() then
return 'Hãy đăng nhập trước khi xem rank.'
end
if command=='/rank on' then
m.api.set(preference(),1);r.enabled=true;r.notified=false;r.nextScan=0 scan()
return 'Đã bật tự xem rank đối thủ. Ở màn hình tải trận sau ban/pick, có dữ liệu sẽ tự thông báo. /rank để xem lại.'
elseif command=='/rank off' then
m.api.set(preference(),0);r.enabled=false
return 'Đã tắt tự thông báo rank. /rank vẫn xem được dữ liệu hiện tại.'
elseif command=='/rank status' then
scan()
return 'Rank tự động: '..(r.enabled and 'BẬT' or 'TẮT')..' | '..r.state
elseif command=='/rank' or command=='/rank list' then
scan();return r.render()
end
return 'Dùng /rank, /rank on, /rank off, /rank status.'
end)
if not ok then
r.error=text(result);return 'Chưa đọc được rank đối thủ: '..r.error
end
return result
end
end attachRanks(m)
local function attachQuickEquip(m)
local q={enabledKey='vitduck.QuickEquip.Enabled.R33',nextPoll=0,status='Đang tắt', used={},cycleUsed={},processedAt={},cooldowns={},procCount={},lastSeq={},blocked={},sells=0,buys=0,casts=0,index=1,loops=0} m.quickEquip=q;m.equipmentRulesBuild='R6M8';m.allocationPoolBuild='R6M9'
local P='vitvang.Equip.R18.'
local AUTO='vitvang.Equip.R21.Auto.'
local autoDefaults={orb=25,rock=35}
local sickleBuffs={911271,9112710,9112713,9112714}
local catalog={ {key='armor',name='Giáp hộ mệnh',id=1337,passive=91337}, {key='orb',name='Quả cầu băng sương',id=1242,hold=2}, {key='sickle',name='Liềm đoạt mệnh',id=11271,alias=1127,passive=911271}, {key='diminisher',name='Thương khung kiếm',id=1149,hold=3}, {key='rock',name='Thuẫn nham thạch',id=1340,hold=3}, {key='hercules',name='Hercules thịnh nộ',id=1327,hold=3}, {key='bow',name='Cung tà ma',id=1145,hold=3}, {key='eclipse',name='Xạ Nhật cung',id=1148,hold=3}, {key='carano',name='Thệ ước Carano',id=1249,passive=91249,hold=3}, {key='stealth',name='Vô ảnh tiễn',id=1161,hold=3}, {key='pain',name='Giáp thống khổ',id=1328,passive=91328,hold=3}, } q.catalog=catalog
local byKey={};for _,v in ipairs(catalog) do
byKey[v.key]=v
end
local function finite(n) n=tonumber(n);return n and n==n and n~=math.huge and n~=-math.huge and n or nil
end
local function get(k,d)
return m.api.get(k,d)
end
local function set(k,v)
return m.api.set(k,v)
end
function q.enabled()
return get(q.enabledKey,0)==1
end
function q.selected(key)
return byKey[key]~=nil and get(P..'Use.'..key,1)==1
end
function q.select(key,value)
if not byKey[key] then
return
end set(P..'Use.'..key,value and 1 or 0);q.config=nil q.nextKind=nil;q.nextFrom=nil
if not value and q.recovery and (q.recovery.fromKind==key or q.recovery.toKind==key) then
q.recovery=nil
end
if not value then
q.used[key]=nil;q.cycleUsed[key]=nil
if key=='sickle' then
q.sickleWatch=nil
end
if q.observed then
q.observed[key]=nil
end
end
end
function q.selectAll(value)
for _,v in ipairs(catalog) do
q.select(v.key,value)
end
end
function q.fullOnly()
return true
end
function q.setFullOnly(v)
end
function q.allOrder()
if q.allConfig then
return q.allConfig
end
local result,seen={},{}
for i=1,#catalog do
local n=get(P..'Order.'..i,i)
if n~=math.floor(n) or not catalog[n] or seen[n] then
result={};for j,v in ipairs(catalog) do
result[j]=v.key
end;q.allConfig=result;return result
end seen[n]=true;result[i]=catalog[n].key
end q.allConfig=result;return result
end
function q.order()
if not q.config then
q.config={};for _,key in ipairs(q.allOrder()) do
if q.selected(key) then
q.config[#q.config+1]=key
end
end
end
return q.config
end
function q.moveUp(key)
local list=q.allOrder()
for i=2,#list do
if list[i]==key then
list[i-1],list[i]=list[i],list[i-1];break
end
end
for i,k in ipairs(list) do
for n,v in ipairs(catalog) do
if v.key==k then
set(P..'Order.'..i,n);break
end
end
end q.config=nil;q.allConfig=nil q.nextKind=nil;q.nextFrom=nil
end
function q.label(i)
local c=byKey[q.allOrder()[i]];return c and c.name or ''
end
function q.threshold()
return math.max(10,math.min(50,get('vitduck.QuickEquip.Hp.R33',25)))
end
function q.setThreshold(v) set('vitduck.QuickEquip.Hp.R33',math.max(10,math.min(50,v)))
end
function q.autoEnabled(key)
return autoDefaults[key]~=nil and get(AUTO..key..'.Enabled',1)==1
end
function q.setAutoEnabled(key,value)
if not autoDefaults[key] then
return
end set(AUTO..key..'.Enabled',value and 1 or 0)
if not value and q.autoPending and q.autoPending.key==key then
q.autoPending=nil
end
end
function q.autoThreshold(key)
local default=autoDefaults[key];if not default then
return nil
end
local value=finite(get(AUTO..key..'.Hp',default)) or default
return math.max(1,math.min(99,math.floor(value)))
end
function q.setAutoThreshold(key,value) value=finite(value)
if not autoDefaults[key] or not value then
return
end set(AUTO..key..'.Hp',math.max(1,math.min(99,math.floor(value))))
end
function q.autoOrb()
return q.autoEnabled('orb')
end
function q.setAutoOrb(value) q.setAutoEnabled('orb',value)
end
function q.enable(value)
local previous=q.enabled() set(q.enabledKey,value and 1 or 0);q.nextPoll=0
if not value then
q.dropSnapshot();q.pending=nil;q.recovery=nil;q.castPending=nil;q.autoPending=nil;q.autoHoldUntil=0;q.current=nil;q.status='Đang tắt'
end
if previous~=value then
q.observed={};q.used={};q.cycleUsed={};q.processedAt={};q.sickleWatch=nil
end
if m.menu then
m.menu.equipOpen=value==true
end
end
local function configuration(id)
local info=CS.Assets.Scripts.GameSystem.CBattleEquipSystem.GetEquipInfo(id)
local c=info and info.m_resEquipInBattle
if not c or tonumber(c.bInvalid or 0)~=0 then
return nil
end
local checked,sickle=pcall(function()
local list=c.astPassiveSkill
if not list then
return nil
end
local size=tonumber(list.Length) or 4
for i=0,math.min(8,size)-1 do
local passive=list[i];local id=passive and tonumber(passive.dwID)
if id==911271 or id==91127 then
return true
end
end
return false
end)
return {id=tonumber(c.wID),buy=tonumber(c.dwBuyPrice),sale=tonumber(c.dwSalePrice), active=tonumber(c.dwActiveSkillID or 0),top=tonumber(c.bIsTopGear or 0)==1, sickle=checked and sickle or nil,passiveChecked=checked and sickle~=nil}
end
local function resolveSickle(shop,inventory)
local candidates=q.sickleCandidates or {};q.sickleCandidates=candidates
for i=#candidates,1,-1 do
candidates[i]=nil
end
for _,id in ipairs({1138,11271,1127}) do
local item=q.itemCache[id]
if item==nil then
local ok,value=pcall(configuration,id);item=ok and value or false;q.itemCache[id]=item
end
if item and (id==1138 and item.sickle==true or id==11271 and (item.sickle==true or not item.passiveChecked) or id==1127) then
candidates[#candidates+1]=item
end
end
local owned
for _,item in ipairs(candidates) do
for _,v in ipairs(inventory) do
if v.id==item.id then
if owned and owned.id~=item.id then
return nil,'Có nhiều loại Liềm trong túi'
end owned=item
end
end
end
if owned then
return owned
end
for _,item in ipairs(candidates) do
if shop:IsEquipAllowBought(item.id)==true then
return item
end
end
return nil,'Game chưa cho mua Liềm ở chế độ này'
end
local function wipe(t)for key in pairs(t)do
t[key]=nil
end;return t
end
function q.dropSnapshot()q.current=nil;q.snapshotPool=nil;q.sickleCandidates=nil
end
local function context()
if not m.api.battle() then
return nil,'outside'
end
local host=CS.Kyrios.KyriosFramework.hostLogic
local player=host and host.hostPlayer;local h=player and player.CaptainLinker
if not h or not h.HasValue then
return nil,'waiting'
end
local actor=h.handle;local battle=CS.Assets.Scripts.GameSystem.CBattleSystem.instance
local shop=battle and battle.TheBattleEquipSystem;local eq=shop and shop.HostEquipComp
if not actor or not eq then
return nil,'waiting'
end
local sh=shop.m_hostCtrlHero
if not sh or not sh.HasValue or sh.handle.ObjID~=actor.ObjID then
return nil,'waiting'
end
local value=actor.ValueComponent
if not value then
return nil,'waiting'
end
local pool=q.snapshotPool
if not pool then
pool={snapshot={},inventory={},inventoryRows={},items={},cds={},activeSlots={},activeReady={},controls={},controlRows={},effect={}} q.snapshotPool=pool
end
local inventory=wipe(pool.inventory);local full=true
for i=0,5 do
local v=eq:GetEquipInfo(i);local id=v and tonumber(v.m_equipID or 0) or 0
if id>0 then
local n=#inventory+1;local row=pool.inventoryRows[n]
if not row then
row={};pool.inventoryRows[n]=row
end row.slot=i;row.id=id;row.amount=tonumber(v.m_amount or 1);inventory[n]=row
local cfg=q.itemCache[id]
if not cfg then
cfg=configuration(id);q.itemCache[id]=cfg
end
if not cfg or not cfg.top then
full=false
end
else full=false
end
end
local items=wipe(pool.items);local cds=wipe(pool.cds);local sickleNotice
local prefs=CS.UnityEngine.PlayerPrefs;local prefix='vitvang.Equip.R18.CD.'
local at=finite(prefs.GetFloat(prefix..'At',-1));local now=finite(q.api.clock())
local passiveFresh=now and at and now>=at and now-at<=0.4 and prefs.GetString(prefix..'Actor','')==tostring(actor.ObjID)
for _,c in ipairs(catalog) do
local item
if c.key=='sickle' then
item,sickleNotice=resolveSickle(shop,inventory)
else item=q.itemCache[c.id]
if not item then
item=configuration(c.id);q.itemCache[c.id]=item
end
end items[c.key]=item
if item then
local success,cd=pcall(function()
if c.passive then
if not passiveFresh then
return nil
end
local key=c.key
if key=='sickle' and item.id==1127 then
key='sickleLegacy'
end
return prefs.GetInt(prefix..key,-1)
end
return eq:GetEquipActiveSkillCD(item.id)
end)
if success then
local value=finite(cd);if value and value>=0 then
cds[c.key]=value
end
end
end
end
local hp,maxHp,gold=finite(value.actorHp),finite(value.actorHpTotal),finite(value.GoldCoinInBattle)
if not hp or not maxHp or maxHp<=0 or not gold then
return nil,'waiting'
end
local timeOK,battleTime=pcall(function()
local manager=CS.Kyrios.KyriosFramework.KdaMgr
local stats=manager and manager.statistics
local value=stats and stats.LogicFrameTick
local tick=finite(value)
if not tick and value then
tick=finite(CS.System.Convert.ToDouble(value))
end
return tick and tick>=0 and tick/1000 or nil
end)
if not timeOK then
battleTime=nil
end
local orb=items.orb;local orbSlot;local activeSlots=wipe(pool.activeSlots);local activeReady=wipe(pool.activeReady);local controls=wipe(pool.controls)
local slots=actor.SkillControl and actor.SkillControl.SkillSlotArray
if slots then
for i=0,math.min(31,tonumber(slots.Length)-1) do
local slot=slots[i]
if slot then
for _,c in ipairs(catalog) do
local item=items[c.key]
if item and item.active>0 and tonumber(slot.CurSkillID)==item.active then
local owned
for _,v in ipairs(inventory) do
if v.id==item.id then
owned=v.slot;break
end
end
if owned~=nil then
local ok,index=pcall(function()
return tonumber(eq:GetEnabledActiveSkillEquipIndexInGrid(slot.SlotType))
end)
if not ok or index==owned then
activeSlots[c.key]=slot activeReady[c.key]=slot.IsCDReady==true and not actor.SkillControl:IsDisableSkillSlot(slot.SlotType)
end
if ok and index==owned then
local okType,slotType=pcall(function()
return tonumber(slot.SlotType) or CS.System.Convert.ToInt32(slot.SlotType)
end)
if okType and slotType then
local n=#controls+1;local row=pool.controlRows[n]
if not row then
row={};pool.controlRows[n]=row
end row.slotType=slotType;row.index=owned;row.itemId=item.id;controls[n]=row
end
end
end
end
end
end
end
end orbSlot=activeSlots.orb
local sickleEffect
local proof=wipe(pool.effect)
local function unknown()proof.known=false;proof.active=false;return proof
end
local sickle=items.sickle;local sickleOwned=false
for _,v in ipairs(inventory) do
if sickle and v.id==sickle.id then
sickleOwned=true;break
end
end
if sickleOwned and q.selected('sickle') then
local success,effect=pcall(function()
local buffs=actor.BuffControl
if not buffs then
return unknown()
end
local result=proof;result.known=true;result.active=false
for _,id in ipairs(sickleBuffs) do
local buff=buffs:FindBuffBySkillCombineId(id)
if buff then
local cfg=buff.cfgData;local duration=cfg and finite(cfg.iDuration)
local unique=finite(buff.UniqueId)
if not cfg or tonumber(cfg.iCfgID)~=id or not duration or duration<=0 or duration>3000 or not unique or unique<=0 then
return unknown()
end
if not result.active or duration>result.durationMs then
result.known=true;result.active=true;result.id=id;result.unique=unique;result.durationMs=duration
end
end
end
return result
end) sickleEffect=success and effect or unknown()
end
local result=pool.snapshot;local id=tostring(actor.ObjID);local account=tostring(m.api.account())
if result.id~=id or pool.account~=account then
result.id=id;pool.account=account;result.session=account..':'..id
end result.hp=hp;result.maxHp=maxHp;result.gold=gold result.dead=hp<=0 or(actor.ActorControl and actor.ActorControl.IsDeadState==true) result.inventory=inventory;result.items=items;result.cds=cds;result.full=full;result.shop=shop;result.actor=actor result.permitted=shop.m_hostCtrlHeroPermitedToBuyEquip==true and eq.IsPermitedToBuyEquip==true result.sickleNotice=sickleNotice;result.sickleEffect=sickleEffect;result.battleTime=battleTime result.activeSlots=activeSlots;result.activeReady=activeReady;result.controls=controls result.orbCd=cds.orb;result.orbSlot=orbSlot;result.orbReady=activeReady.orb==true;result.threat=false
return result
end q.itemCache={}
local markerKinds={'armor','sickle','carano','pain'}
local markerKeys,markerValues={},{}
for _,kind in ipairs(markerKinds) do
local prefix='vitduck.QuickEquip.Proc.'..kind..'.' markerKeys[kind]={seq=prefix..'Seq',actor=prefix..'Actor',at=prefix..'Time',cd=prefix..'CD'} markerValues[kind]={}
end
local useKeys={seq='vitvang.Equip.R25.Used.Seq',actor='vitvang.Equip.R25.Used.Actor', id='vitvang.Equip.R25.Used.Equip',slot='vitvang.Equip.R25.Used.Slot', skill='vitvang.Equip.R25.Used.Skill',at='vitvang.Equip.R25.Used.At'}
local useValue={} q.api={clock=function()
return CS.UnityEngine.Time.unscaledTime
end,snapshot=context, markers=function()
local p=CS.UnityEngine.PlayerPrefs
for _,kind in ipairs(markerKinds) do
local keys,v=markerKeys[kind],markerValues[kind] v.seq=p.GetInt(keys.seq,0);v.actor=p.GetString(keys.actor,'') v.at=p.GetFloat(keys.at,-1);v.cd=p.GetInt(keys.cd,0)
end
return markerValues
end, useEvent=function()
local p=CS.UnityEngine.PlayerPrefs;local v=useValue v.seq=p.GetInt(useKeys.seq,0);v.actor=p.GetString(useKeys.actor,'') v.id=p.GetInt(useKeys.id,0);v.slot=p.GetInt(useKeys.slot,-1) v.skill=p.GetInt(useKeys.skill,0);v.at=p.GetFloat(useKeys.at,-1)
return v
end, allowed=function(s,item)
return s.shop:IsEquipAllowBought(item.id)==true
end, quote=function(s,item)
local p=CS.CEquipBuyPrice();local returned=s.shop:GetEquipBuyPrice(item.id,p)
if returned~=nil then
p=returned
end
local value=p.m_buyPrice
local ok,price=pcall(function()
return value:ToInt()
end);price=ok and finite(price) or nil
if not price then
local success,text=pcall(function()
return value:ToString()
end);price=success and finite(text) or nil
end
if not price and type(value)=='number' then
price=finite(value)
end
local count=finite(p.m_swappedPreEquipInfoCount);local consumed={}
if count and count>0 then
for i=0,math.min(6,count)-1 do
local part=p.m_swappedPreEquipInfos and p.m_swappedPreEquipInfos[i]
if part then
consumed[#consumed+1]=tonumber(part.m_equipID)
end
end
end
return price,count,consumed
end, canBuy=function(s,item)
return s.shop:IsEquipCanBought(item.id,CS.CEquipBuyPrice())==true
end, sell=function(s,slot) s.shop:SendSellEquipFrameCommand(slot);return true
end, buy=function(s,id) s.shop:SendBuyEquipFrameCommand(id,false);return true
end, cast=function(s,key)
if not autoDefaults[key] then
return false
end
local slot=s.activeSlots and s.activeSlots[key] or key=='orb' and s.orbSlot
return slot and slot:RequestUseSkill()==true or false
end, choose=function(s,key,slotType,index)
if not autoDefaults[key] or index<0 or index>5 or index~=math.floor(index) then
return false
end s.shop:SendPlayerChoseEquipSkillCommand(slotType,index);return true
end}
local function find(s,id)
local slot,count count=0;for _,v in ipairs(s.inventory) do
if v.id==id then
slot=v.slot;count=count+math.max(1,v.amount or 1)
end
end
return slot,count
end
function q.release() q.dropSnapshot() q.current=nil;q.pending=nil;q.recovery=nil;q.session=nil;q.castPending=nil;q.itemCache={} q.used={};q.cycleUsed={};q.processedAt={};q.cooldowns={};q.procCount={};q.lastSeq={};q.blocked={};q.lastCD={} q.currentKind=nil;q.index=1;q.loops=0 q.nextKind=nil;q.nextFrom=nil q.autoPending=nil;q.autoHoldUntil=0;q.nextAuto=0 q.cooldownMode=nil;q.cooldownNow=nil;q.cdOwned={};q.lastBattleTime=nil;q.observed={};q.lastUseSeq=nil q.lastHp=nil;q.lastDamage=-math.huge;q.nextPoll=0;q.budget=nil;q.sickleWatch=nil
end
function q.proc(kind,id,cd,at)
if kind=='sickle' then
return false
end
if not q.enabled() or not q.current or tostring(id)~=q.current.id or not byKey[kind] or not byKey[kind].passive then
return false
end
local now=q.api.clock();at=finite(at) or now;cd=finite(cd)
if not cd or cd<=0 or cd>600000 or now<at or now-at>5 then
return false
end
local item=q.current.items[kind];local ownedSlot,count
if item then
ownedSlot,count=find(q.current,item.id)
end
local observed=q.observed and q.observed[kind]
if not q.selected(kind) or ownedSlot==nil or count~=1 or observed and at<observed.since then
return false
end
local previous=q.used[kind]
if previous and previous.acceptedProc and previous.itemId==item.id and previous.slot==ownedSlot and math.abs(previous.at-at)<0.1 then
return false
end
local seenDown=q.current.dead or q.current.hp<=0
local counted=kind~='armor'or seenDown q.used[kind]={at=at,ready=at+cd/1000,seenDown=seenDown, counted=counted,acceptedProc=true,itemId=item.id,slot=ownedSlot} q.cooldowns[kind]=(q.cooldownNow or now)+math.max(0,cd/1000-(now-at))
if counted then
q.procCount[kind]=(q.procCount[kind] or 0)+1
end q.cycleUsed[kind]=at
return true
end
function q.observeSickle(s,now)
local item=s.items.sickle;local slot,count
if item then
slot,count=find(s,item.id)
end
if not q.selected('sickle') or slot==nil or count~=1 then
q.sickleWatch=nil;return
end
local w=q.sickleWatch
if not w or w.id~=item.id or w.slot~=slot then
w={id=item.id,slot=slot,known=false,present=nil};q.sickleWatch=w
end
local proof=s.sickleEffect
if not proof or proof.known~=true then
w.known=false;w.present=nil;return
end
local active=proof.active==true
if active then
local valid=false;for _,id in ipairs(sickleBuffs) do
if proof.id==id then
valid=true;break
end
end
local duration=finite(proof.durationMs);local unique=finite(proof.unique)
if not valid or not unique or unique<=0 or not duration or duration<=0 or duration>3000 then
w.known=false;w.present=nil;return
end
local token=tostring(proof.id)..':'..tostring(unique)
local event=q.used.sickle
if w.known and w.present==false and w.lastProof~=token and not event then
local cd=finite(s.cds and s.cds.sickle) or 0
if cd<=0 then
cd=item.id==1127 and 90000 or 120000
end event={at=now,ready=now+cd/1000,counted=true,acceptedProc=true, sickleEffect=true,itemId=item.id,slot=slot,buffId=proof.id,holdUntil=now+duration/1000} q.used.sickle=event;q.cycleUsed.sickle=now q.cooldowns.sickle=(q.cooldownNow or now)+cd/1000 q.procCount.sickle=(q.procCount.sickle or 0)+1
elseif event and event.sickleEffect and w.lastProof~=token then
event.holdUntil=math.max(event.holdUntil or 0,now+duration/1000)
end w.lastProof=token
end w.known=true;w.present=active
end
local function sickleWaiting(s,now)
local item=s.items.sickle;local slot,count
if item then
slot,count=find(s,item.id)
end
if not q.selected('sickle') or slot==nil or count~=1 then
return false
end
local event=q.used.sickle;local w=q.sickleWatch
if not event or not event.sickleEffect or event.itemId~=item.id or event.slot~=slot then
return true
end
return not w or not w.known or w.present or now<(event.holdUntil or 0)
end
local function sourceReady(s,key,now,expectedSlot)
if not q.enabled()or not q.selected(key)then
return false,'Đã tắt hoặc bỏ món khỏi chuỗi'end
if s.full~=true or #s.inventory~=6 then
return false,'Chờ đủ 6 trang bị hoàn chỉnh'end
if s.dead or s.hp<=0 or not s.permitted then
return false,'Chờ tướng sống / shop cho phép'end
local item=s.items[key];local slot,count
if item then
slot,count=find(s,item.id)end
if not item or slot==nil or count~=1 or slot~=expectedSlot then
return false,'Trang bị ở ô cũ đã thay đổi'end
local event=q.used[key];local usedAt=finite(q.cycleUsed[key])
if not event or not usedAt or usedAt>now or event.at~=usedAt or event.itemId~=item.id or event.slot~=slot or not(event.acceptedProc or event.confirmedUse)then
return false,'Chờ xác nhận đã dùng '..byKey[key].name
end
if key=='armor'and not event.seenDown then
return false,'Chờ xác nhận Giáp hồi sinh rồi tướng sống lại'end
if key=='sickle'and sickleWaiting(s,now)then
return false,'Chờ hết hiệu ứng Liềm'end
if now-usedAt<(byKey[key].hold or 0)then
return false,'Chờ hết hiệu ứng '..byKey[key].name
end
return true
end
function q.confirmUse(event)
local s=q.current;local now=finite(q.api.clock());local at=event and finite(event.at)
if not q.enabled() or not s or not now or not at or at>now or now-at>1.5 or tostring(event.actor)~=s.id then
return false
end
for _,c in ipairs(catalog) do
local item=s.items[c.key]
if not c.passive and q.selected(c.key) and item and item.active>0 and item.id==tonumber(event.id) and item.active==tonumber(event.skill) then
local slot,count=find(s,item.id);local observed=q.observed and q.observed[c.key]
if slot==nil or count~=1 or slot~=tonumber(event.slot) or observed and at<observed.since then
return false
end
local previous=q.used[c.key]
if previous and previous.confirmedUse and previous.at==at then
return false
end
local cd=finite(s.cds and s.cds[c.key]) or 0 q.used[c.key]={at=at,ready=now+math.max(0,cd)/1000,itemId=item.id,slot=slot,confirmedUse=true} q.cycleUsed[c.key]=at;q.confirmedUses=(q.confirmedUses or 0)+1
return true
end
end
return false
end
local function remaining(s,key,now)
local runtime=finite(s.cds and s.cds[key])
if runtime and runtime<0 then
runtime=nil
end
local recorded=q.cooldowns[key]
local clock=q.cooldownMode=='battle' and q.cooldownNow or now
local left=recorded and math.max(0,recorded-clock) or nil
local item=s.items[key];local owned=item and find(s,item.id)~=nil
if not owned then
if left~=nil then
return left>0 and left or (runtime~=nil and 0 or nil)
end
return runtime and runtime/1000 or nil
end
if left and left>0 then
return math.max(left,(runtime or 0)/1000)
end
return runtime and runtime/1000 or nil
end
local function cooldownClock(s,now)
local battle=finite(s.battleTime)
if battle and battle<0 then
battle=nil
end
local progressing=battle and q.lastBattleTime and battle>q.lastBattleTime
if battle and (q.cooldownMode=='battle' or progressing) then
if q.cooldownMode=='wall' or q.cooldownMode=='battle' and battle<(q.cooldownNow or battle) then
local previous=q.cooldownMode=='wall' and now or (q.cooldownNow or now)
local shift=battle-previous
for key,deadline in pairs(q.cooldowns) do
q.cooldowns[key]=deadline+shift
end
end q.cooldownMode='battle';q.cooldownNow=battle
elseif q.cooldownMode~='battle' then
q.cooldownMode='wall';q.cooldownNow=now
end
if battle then
q.lastBattleTime=battle
end
end
local function observeCooldowns(s,now)
local clock=q.cooldownNow or now
for _,c in ipairs(catalog) do
local cd=finite(s.cds and s.cds[c.key]);local old=q.lastCD[c.key]
if cd and cd<0 then
cd=nil
end
local item=s.items[c.key];local ownedSlot,count
if item then
ownedSlot,count=find(s,item.id)
end
local owned=ownedSlot~=nil and count==1
local event=q.used[c.key];local deadline=q.cooldowns[c.key]
local observed=q.observed[c.key]
if owned then
local same=observed and observed.id==item.id and observed.slot==ownedSlot
if not same then
observed={id=item.id,slot=ownedSlot,since=now,ready=false};q.observed[c.key]=observed
if not event or not (event.acceptedProc or event.confirmedUse) or event.itemId~=item.id or event.slot~=ownedSlot or now-event.at>0.25 then
q.used[c.key]=nil;q.cycleUsed[c.key]=nil;event=nil
end
end
if cd==nil then
observed.ready=false
elseif cd==0 then
observed.ready=c.passive~=nil or not s.activeReady or s.activeReady[c.key]==true
else observed.ready=false
end observed.cd=cd
else q.observed[c.key]=nil;q.used[c.key]=nil;q.cycleUsed[c.key]=nil;event=nil
end
if owned then
if cd and cd>0 then
local candidate=clock+cd/1000
local recent=event and event.acceptedProc and now-event.at<=0.25 q.cooldowns[c.key]=recent and deadline and math.max(deadline,candidate) or candidate
if c.key=='armor' and event and event.seenDown and not event.counted then
q.procCount.armor=(q.procCount.armor or 0)+1;event.counted=true
end
elseif cd==0 then
if not c.passive and not (event and event.confirmedUse) and (not event or now-event.at>0.2) then
q.cooldowns[c.key]=clock;q.used[c.key]=nil;event=nil
elseif deadline==nil then
q.cooldowns[c.key]=clock
end
end
elseif cd~=nil then
if deadline==nil or cd>0 and old~=nil and old<=0 and deadline<=clock then
q.cooldowns[c.key]=clock+cd/1000
elseif q.cdOwned[c.key] and cd>0 and deadline>clock then
if not (event and event.acceptedProc and now-event.at<=0.25) then
q.cooldowns[c.key]=math.min(deadline,clock+cd/1000)
end
end
end q.lastCD[c.key]=cd;q.cdOwned[c.key]=owned event=q.used[c.key]
if event and event.at~=q.processedAt[c.key] and owned and event.itemId==item.id and event.slot==ownedSlot and q.selected(c.key) and (event.confirmedUse or event.acceptedProc) then
q.cycleUsed[c.key]=event.at
end
end
end
local function quote(s,item,source)
local price,n,parts=q.api.quote(s,item);price=finite(price);n=finite(n)
if not price or price<0 or not n or n<0 or n~=math.floor(n) then
return nil
end
if n>0 then
if not source or not parts or #parts~=n then
return nil
end
for _,id in ipairs(parts) do
if id~=source.id then
return nil
end
end
local full=finite(item.buy);if not full or full<0 then
return nil
end;price=math.max(price,full)
end
return price
end
local function eligible(s,key,now)
local item=s.items[key];local cd=remaining(s,key,now)
if not q.selected(key) or not item or cd==nil or cd>0 or (q.blocked[key] or 0)>now then
return false
end
if key=='armor' and (q.procCount.armor or 0)>=2 then
return false
end
local slot,count=find(s,item.id)
return slot==nil and count==0 and q.api.allowed(s,item)
end
local function advance(fromKind,toKind,started,alreadyOwned)
local oldIndex,newIndex
for i,key in ipairs(q.order()) do
if key==fromKind then
oldIndex=i
end
if key==toKind then
newIndex=i
end
end
if oldIndex and newIndex and newIndex<=oldIndex then
q.loops=q.loops+1
end q.processedAt[fromKind]=q.cycleUsed[fromKind];q.cycleUsed[fromKind]=nil q.currentKind=toKind;q.index=newIndex or 1 q.nextKind=nil;q.nextFrom=nil
local event=q.used[toKind]
if not alreadyOwned and (not event or event.at<started) then
q.used[toKind]=nil;q.cycleUsed[toKind]=nil
end
end
local function finish(p,now,success) q.pending=nil;q.nextPoll=now+0.12;q.budget=nil
if success then
advance(p.fromKind,p.toKind,p.started) q.recovery=nil;q.status='Đã đổi sang '..byKey[p.toKind].name
else
if p.oldGone then
q.recovery={fromKind=p.fromKind,toKind=p.toKind,fromId=p.fromId,toId=p.toId,slot=p.slot}
end q.blocked[p.toKind]=now+3;q.status='Chưa xác nhận đổi đồ; tạm chờ'
end
end
local function sendSell(s,p,now)
local ready,reason=sourceReady(s,p.fromKind,now,p.slot)
if not ready then
if s.full~=true or #s.inventory~=6 then
q.pending=nil
end q.status=reason;return
end p.last=now;p.sells=p.sells+1;q.sells=q.sells+1 pcall(q.api.sell,s,p.slot);q.status='Đang chờ xác nhận bán'
end
local function sendBuy(s,p,now) p.last=now;p.buys=p.buys+1;p.phase='buy_wait';q.buys=q.buys+1 pcall(q.api.buy,s,p.toId);q.status='Đang chờ xác nhận mua'
end
local function pending(s,now)
local p=q.pending;local to,toCount=find(s,p.toId);local from,fromCount=find(s,p.fromId)
if from==nil then
p.oldGone=true
end
if to~=nil and toCount==1 and from==nil then
finish(p,now,true);return
end
if now-p.started>8 then
finish(p,now,false);return
end
if not q.selected(p.toKind) or not q.selected(p.fromKind) then
q.pending=nil;q.recovery=nil;q.status='Đã bỏ món khỏi danh sách';return
end
if toCount>1 or fromCount>1 then
finish(p,now,false);return
end
if from~=nil then
if p.phase~='sell_wait' or from~=p.slot then
finish(p,now,false);return
end
if now-p.last<0.3 then
return
end
if p.sells>=4 then
finish(p,now,false);return
end
local item=s.items[p.toKind];local source=s.items[p.fromKind]
if not item or not source or item.id~=p.toId or source.id~=p.fromId or not eligible(s,p.toKind,now) then
finish(p,now,false);return
end
local price=quote(s,item,source);local sale=finite(source.sale)
if not price or not sale or s.gold+sale<price then
finish(p,now,false);return
end
if s.dead or not s.permitted then
q.status='Chờ điều kiện bán';return
end sendSell(s,p,now);return
end p.oldGone=true;p.phase=p.phase=='sell_wait' and 'buy_ready' or p.phase
if p.phase=='buy_wait' and now-p.last<0.3 then
return
end
if p.buys>=5 then
finish(p,now,false);return
end
if now-p.started>8 then
finish(p,now,false);return
end
if s.dead or not s.permitted or #s.inventory>=6 then
q.status='Chờ ô trống / điều kiện mua';return
end
local item=s.items[p.toKind]
if not item or item.id~=p.toId or not eligible(s,p.toKind,now) then
finish(p,now,false);return
end
local price=quote(s,item,nil)
if not price or s.gold<price or not q.api.canBuy(s,item) then
q.status='Chờ vàng / giá mua hợp lệ';return
end sendBuy(s,p,now)
end
local function autoReady(s,key)
if s.activeReady then
return s.activeReady[key]==true
end
return key=='orb' and s.orbReady==true
end
local function below(s,key)
local hp,maxHp=finite(s.hp),finite(s.maxHp)
return hp and maxHp and hp>0 and maxHp>0 and hp*100<maxHp*q.autoThreshold(key)
end
local function autoOwn(s,key)
local item=s.items[key]
if not item or not q.selected(key) or not q.autoEnabled(key) then
return nil
end
local slot,count=find(s,item.id)
return count==1 and slot or nil
end
local function autoCast(s,key,now)
local ok,accepted=pcall(q.api.cast,s,key) q.nextAuto=now+0.3
if ok and accepted==true then
q.casts=q.casts+1;q.autoPending={phase='cast',key=key,id=s.items[key].id,at=now} q.status='Chờ xác nhận dùng '..byKey[key].name
else q.autoPending=nil;q.status='Chưa dùng được '..byKey[key].name
end
return true
end
function q.autoPulse(s,now)
if s.dead or not q.enabled() or q.pending or q.recovery then
q.autoPending=nil;return false
end
local waitSickle=sickleWaiting(s,now)
local w=q.sickleWatch;local effect=q.used.sickle
if waitSickle and (w and w.present or effect and effect.sickleEffect) then
q.autoPending=nil;return false
end
if waitSickle and q.autoPending and q.autoPending.key=='orb' then
q.autoPending=nil
end
if now<(q.autoHoldUntil or 0) then
q.status='Chờ hết hiệu ứng trang bị';return true
end
local p=q.autoPending
if p then
local owned=autoOwn(s,p.key);local item=s.items[p.key]
if owned==nil or not item or item.id~=p.id then
q.autoPending=nil;return false
end
local cd=remaining(s,p.key,now)
if cd and cd>0 then
q.autoPending=nil;q.autoHoldUntil=p.phase=='cast' and (p.at+(byKey[p.key].hold or 0)) or 0 q.status='Đã dùng '..byKey[p.key].name
return now<q.autoHoldUntil
end
if p.phase=='cast' then
if now-p.at>1.2 then
q.autoPending=nil;q.nextAuto=now+1;return false
end q.status='Chờ xác nhận dùng '..byKey[p.key].name;return true
end
if not below(s,p.key) then
q.autoPending=nil;return false
end
if autoReady(s,p.key) and cd==0 then
return autoCast(s,p.key,now)
end
local control
for _,v in ipairs(s.controls or {}) do
if v.slotType==p.slotType then
control=v;break
end
end
if not control and now-p.started<0.3 then
return true
end
if not control or control.itemId~=p.fromId or now-p.started>1.2 then
q.autoPending=nil;q.nextAuto=now+1;return false
end
if now-p.at<0.3 then
return true
end
if p.attempts>=3 then
q.autoPending=nil;q.nextAuto=now+1;return false
end p.at=now;p.attempts=p.attempts+1 pcall(q.api.choose,s,p.key,p.slotType,owned);return true
end
if now<(q.nextAuto or 0) then
return false
end
for _,key in ipairs(q.order()) do
if autoDefaults[key] and q.autoEnabled(key) and below(s,key) and not (key=='orb' and waitSickle) then
local owned=autoOwn(s,key);local item=s.items[key];local cd=remaining(s,key,now)
if owned~=nil and item and item.active>0 and cd==0 then
if autoReady(s,key) then
return autoCast(s,key,now)
end
local controls=s.controls or {};local control=controls[1]
if not (s.activeSlots and s.activeSlots[key]) and control and control.index~=owned then
q.autoPending={phase='select',key=key,id=item.id,slotType=control.slotType, fromId=control.itemId,at=now,started=now,attempts=1} q.nextAuto=now+0.3;pcall(q.api.choose,s,key,control.slotType,owned) q.status='Chờ chọn nút '..byKey[key].name;return true
end
end
end
end
return false
end
function q.tick()
if not q.enabled() then
q.status='Đang tắt';return
end
local now=finite(q.api.clock());if not now or now<0 then
return
end
if now<q.nextPoll and now>=q.nextPoll-2 then
return
end q.nextPoll=now+0.05
local ok,s,reason=pcall(q.api.snapshot)
if not ok then
q.dropSnapshot();q.observed={};q.sickleWatch=nil;q.status='Chưa đọc được trang bị';q.nextPoll=now+0.5;return
end
if not s then
q.dropSnapshot();q.observed={};q.sickleWatch=nil
if reason=='outside' then
if q.session then
q.release()
end;q.status='Chờ vào trận'
else q.status='Chờ dữ liệu trang bị'
end
return
end
if q.session~=s.session then
q.release();q.session=s.session;q.nextPoll=now+0.05
for key,e in pairs(q.api.markers()) do
q.lastSeq[key]=e.seq
end
end q.current=s cooldownClock(s,now)
if q.lastHp and s.hp<q.lastHp then
q.lastDamage=now
end;q.lastHp=s.hp
for key,e in pairs(q.api.markers()) do
if q.lastSeq[key]~=e.seq then
q.lastSeq[key]=e.seq;q.proc(key,e.actor,e.cd,e.at)
end
end
local event=q.api.useEvent()
if event and event.seq~=q.lastUseSeq then
q.lastUseSeq=event.seq
if tonumber(event.seq) and tonumber(event.seq)>0 then
q.confirmUse(event)
end
end observeCooldowns(s,now) q.observeSickle(s,now)
local armor=q.used.armor
if armor and(s.dead or s.hp<=0)then
armor.seenDown=true
if not armor.counted then
q.procCount.armor=(q.procCount.armor or 0)+1;armor.counted=true
end
end
if q.pending then
pending(s,now);return
end
if q.autoPulse(s,now) then
return
end
local order=q.order()
if #order<2 then
q.status='Chọn ít nhất 2 trang bị để đổi';return
end
if s.dead or s.hp<=0 or not s.permitted then
q.status='Chờ tướng sống / shop cho phép';return
end
if q.recovery then
local r=q.recovery;local item=s.items[r.toKind]
if not q.selected(r.fromKind) or not q.selected(r.toKind) or find(s,r.fromId)~=nil then
q.recovery=nil
elseif item and find(s,item.id)~=nil then
q.recovery=nil
elseif item and #s.inventory<6 and eligible(s,r.toKind,now) then
local price=quote(s,item,nil)
if price and s.gold>=price and q.api.canBuy(s,item) then
q.pending={phase='buy_ready',fromKind=r.fromKind,toKind=r.toKind,fromId=r.fromId, toId=item.id,slot=r.slot,sells=0,buys=0,started=now,last=now,oldGone=true} sendBuy(s,q.pending,now);return
end q.status='Chờ mua lại '..byKey[r.toKind].name;return
else q.status='Chờ mua lại '..byKey[r.toKind].name;return
end
end
if s.full~=true then
q.status='Chờ đủ 6 trang bị hoàn chỉnh';return
end
local fromKind=q.currentKind;local source=fromKind and s.items[fromKind]
if not fromKind or not q.selected(fromKind) or not source or find(s,source.id)==nil then
fromKind=nil
for i,key in ipairs(order) do
local item=s.items[key]
if item and find(s,item.id)~=nil then
fromKind=key;q.index=i;break
end
end q.currentKind=fromKind;source=fromKind and s.items[fromKind]
end q.budget=nil
if not fromKind then
q.status='Chờ sở hữu một món trong chuỗi';return
end
local slot,count=find(s,source.id)
if count~=1 then
q.status='Có trang bị trùng; chờ kiểm tra';return
end
local ready,reason=sourceReady(s,fromKind,now,slot)
if not ready then
q.status=reason;return
end
local currentIndex=1
for i,key in ipairs(order) do
if key==fromKind then
currentIndex=i;break
end
end
local sale=finite(source.sale)
if not sale or sale<0 then
q.status='Chưa đọc được giá bán '..byKey[fromKind].name;return
end
local toKind,item,price,alreadyOwned
local waitText,waitKey,waitCD,armorExhausted q.nextKind=nil;q.nextFrom=fromKind
for offset=1,#order-1 do
local key=order[(currentIndex+offset-1)%#order+1]
local candidate=s.items[key];local cd=remaining(s,key,now)
if key=='armor' and (q.procCount.armor or 0)>=2 then
armorExhausted=true;waitText=waitText or 'Giáp đã hết 2 lượt hồi sinh'
elseif not candidate then
waitText=waitText or (key=='sickle' and (s.sickleNotice or 'Chưa đọc được Liềm') or ('Chưa đọc được '..byKey[key].name))
else
local owned,amount=find(s,candidate.id)
if amount>1 then
waitText=waitText or 'Có trang bị trùng; chờ kiểm tra'
elseif owned~=nil and ((cd~=nil and cd<=0) or q.cycleUsed[key]~=nil) then
toKind=key;item=candidate;alreadyOwned=true;break
elseif cd==nil then
waitText=waitText or ('Chưa đọc được hồi chiêu '..byKey[key].name)
elseif cd>0 then
if not waitCD or cd<waitCD then
waitCD=cd;waitKey=key
end
elseif (q.blocked[key] or 0)>now then
waitText=waitText or ('Chờ xác nhận '..byKey[key].name)
elseif not eligible(s,key,now) then
waitText=waitText or ('Game chưa cho mua '..byKey[key].name)
else
local amountNeeded=quote(s,candidate,source)
if not amountNeeded then
waitText=waitText or ('Chưa đọc được giá đổi '..byKey[key].name)
elseif s.gold+sale<amountNeeded then
waitText=waitText or ('Chờ đủ vàng mua '..byKey[key].name)
else toKind=key;item=candidate;price=amountNeeded;break
end
end
end
end q.nextKind=toKind or waitKey
if not toKind then
q.status=waitText or (waitKey and ('Chờ '..byKey[waitKey].name..' hồi '..tostring(math.ceil(waitCD))..'s')) or 'Không còn món tiếp theo dùng được'
if armorExhausted and q.status~='Giáp đã hết 2 lượt hồi sinh' then
q.status=q.status..' · Giáp hết 2 lượt'
end
return
end
if alreadyOwned then
advance(fromKind,toKind,now,true);q.status='Món kế đã có: '..byKey[toKind].name;q.nextPoll=now+0.12;return
end q.budget=string.format('Vàng %.0f + bán %.0f / cần %.0f',s.gold,sale,price) q.pending={phase='sell_wait',fromKind=fromKind,toKind=toKind,fromId=source.id,toId=item.id, slot=slot,sells=0,buys=0,started=now,last=now} sendSell(s,q.pending,now)
end
function q.cycleStatus()
local order=q.order();local current=q.currentKind;local index=0
for i,key in ipairs(order) do
if key==current then
index=i;break
end
end
if index==0 then
return 'Vòng '..tostring(q.loops+1)..' | '..tostring(#order)..' món | Chờ bắt đầu'
end
local nextKey=q.pending and q.pending.fromKind==current and q.pending.toKind or q.nextFrom==current and q.selected(q.nextKind) and q.nextKind or order[index%#order+1]
return 'Vòng '..tostring(q.loops+1)..' | '..tostring(index)..'/'..tostring(#order)..' '..byKey[current].name.. ' → '..byKey[nextKey].name
end
function q.cooldownLeft(key)
return q.current and remaining(q.current,key,q.api.clock()) or nil
end
function q.sickleStatus()
local s=q.current;local item=s and s.items.sickle
if not item then
return 'Liềm R27 | '..(s and s.sickleNotice or 'Chờ dữ liệu')
end
local now=finite(q.api.clock()) or 0;local cd=remaining(s,'sickle',now)
local raw=finite(s.cds and s.cds.sickle)
local w=q.sickleWatch;local effect=q.used.sickle
return 'Liềm R27 | Mã: '..tostring(item.id)..' | Nội tại: '.. (cd and (cd>0 and (tostring(math.ceil(cd))..'s') or 'sẵn sàng') or 'chưa đọc được').. ' | Gốc: '..(raw and tostring(raw)..'ms' or '?')..' | Có đồ: '..(find(s,item.id)~=nil and '1' or '0').. ' | Đồng hồ: '..(q.cooldownMode=='battle' and 'trận' or 'thực').. ' | Miễn tử: '..(w and w.known and (w.present and 'đang chạy' or 'không') or 'chưa đọc được').. ' | Đã xác nhận: '..(effect and effect.sickleEffect and '1' or '0')
end
function q.fastTick()
local ok=pcall(q.tick)
if not ok then
q.status='Đổi đồ tạm chờ dữ liệu';local now=finite(q.api.clock());q.nextPoll=(now or 0)+0.5
end
end
end attachQuickEquip(m)
local function attachLicense(m)

local L={authorized=true,leaseUntil=0,status='ACE CHEAT · Local',started=true}
  m.license=L
  L.api={clock=function()
return tonumber(CS.UnityEngine.Time.realtimeSinceStartup) or 0
end,
         cleanup=function()
end}

function L.allow()
return not m.retired and not L.disposed and L.authorized
end

function L.pulse()

if m.retired or L.disposed then
L.authorized=false;L.leaseUntil=0;return
end
    L.leaseUntil=L.api.clock()+3600

end

function L.lock(message) L.authorized=false;L.leaseUntil=0;L.status=message or 'ACE CHEAT đã tạm dừng.'
end

function L.dispose() L.disposed=true;L.authorized=false;L.leaseUntil=0
end

function L.submit()
return false
end

function L.recheck()
return L.status
end

function L.command64()
return 'Chọn chức năng trong ACE CHEAT; không cần key Hero.'
end
  L.pulse()
end attachLicense(m)

local function attachMinimap(m)
local U=CS and CS.UnityEngine
local PREFIX='vitvang.MinimapQuai.R43M1.'
local WANTED='vitvang.MinimapQuai.R45M2.Wanted.'
local w={wanted=false,active=false,nextPulse=0,account=nil,failures=0,status='Minimap Quái: tắt'} m.minimap=w w.api={ clock=function()
return tonumber(U.Time.realtimeSinceStartup)
end, getFault=function()
return U.PlayerPrefs.GetInt(PREFIX..'Fault',0)
end, resetFault=function() U.PlayerPrefs.SetInt(PREFIX..'Fault',0)
end, readWanted=function(account)
return m.api.get(WANTED..account,0)==1
end, writeWanted=function(account,value) m.api.set(WANTED..account,value and 1 or 0)
end, publish=function(active,untilTime) U.PlayerPrefs.SetInt(PREFIX..'Active',0) U.PlayerPrefs.SetFloat(PREFIX..'Lease',untilTime or 0)
if active then
U.PlayerPrefs.SetInt(PREFIX..'Active',1)
end
end, cleanup=function()
local root=U.GameObject.Find('Vitvang.MinimapQuai.R43M1')
if root and not root:Equals(nil) then
root:SetActive(false);U.Object.Destroy(root)
end
end, }
local function finite(n)
return type(n)=='number' and n==n and n>=0 and n<math.huge
end
local function stop() pcall(w.api.publish,false,0)
if w.active then
pcall(w.api.cleanup)
end w.active=false;w.activeSince=nil
end
local function account()
local current=m.api.account()
if not current then
return nil
end
if current~=w.account then
local wanted=w.api.readWanted(current) stop();w.account=current;w.wanted=wanted w.nextPulse=0;w.recovering=false;w.retryAt=nil;w.failures=0
end
return current
end
local function recover(now) stop();w.failures=math.min(w.failures+1,4) w.retryAt=finite(now) and (now+math.min(8,2^(w.failures-1))) or nil w.recovering=true;w.nextPulse=0 w.status='Minimap Quái: đang khôi phục, vẫn BẬT'
end
function w.enabled()
if m.retired then
return false
end pcall(account)
return w.wanted
end
function w.cleanup()   w.wanted=false;stop();pcall(w.api.cleanup)
end
function w.enable(value)
if m.retired or not m.license.allow() then
return 'Cần key hợp lệ để đổi Minimap Quái.'
end
local ok,current=pcall(account)
if not ok or not current then
return 'Hãy đăng nhập trước khi đổi Minimap Quái.'
end
local saved=pcall(w.api.writeWanted,current,value)
if not saved then
return 'Chưa lưu được lựa chọn Minimap Quái.'
end stop();w.wanted=value and true or false;w.nextPulse=0 w.recovering=false;w.retryAt=nil;w.failures=0
if not w.wanted then
w.status='Minimap Quái: tắt';return
end pcall(w.api.resetFault) w.status='Minimap Quái: BẬT, chờ vào trận'
end
function w.pulse()
if m.retired then
w.cleanup();return
end
local now
local ok=pcall(function()
local current=account()
if not w.wanted then
stop();w.status='Minimap Quái: tắt';return
end
if not current or not m.license.allow() then
stop();w.status='Minimap Quái: BẬT, chờ tài khoản/key';return
end now=w.api.clock()
if not finite(now) then
error('invalid clock')
end
if now<w.nextPulse and now>=w.nextPulse-0.25 then
return
end w.nextPulse=now+0.25
if w.recovering then
if w.retryAt and now<w.retryAt and now>=w.retryAt-8 then
return
end w.api.resetFault();w.recovering=false;w.retryAt=nil
end
if w.api.getFault()~=0 then
recover(now);return
end
if m.rank.api.phase()~='battle' then
stop();w.status='Minimap Quái: BẬT, chờ vào trận';return
end w.api.publish(true,now+2) w.activeSince=w.activeSince or now
if now-w.activeSince>=5 then
w.failures=0
end w.active=true;w.status='Minimap Quái: Bùa / Rồng / Tà Thần'
end)
if not ok then
recover(now)
end
end pcall(w.api.publish,false,0);pcall(w.api.resetFault);pcall(w.api.cleanup)
local tick=m.tick
function m.tick(...)   w.pulse()
return tick(...)
end
local lock=m.license.lock
function m.license.lock(...) stop();w.status=w.wanted and 'Minimap Quái: BẬT, chờ key' or 'Minimap Quái: tắt'
return lock(...)
end
end attachMinimap(m)  m.ultimate={status='Đã loại bỏ',enabled=function()return false
end,enable=function()return 'Đã loại bỏ ulti / bổ trợ địch.'end,cleanup=function()end,pulse=function()end}
local function attachSkinEffects(m)
local U=CS and CS.UnityEngine
local prefix='vitvang.SkinEffects.C3S1.'
local w={nextPulse=0,account=nil} m.skinEffects=w w.api={ clock=function()
return tonumber(U.Time.realtimeSinceStartup)
end, selected=function()
return U.PlayerPrefs.GetInt('vitduck.FullSkin.Enabled.R28',0)==1
end, publish=function(active,deadline) U.PlayerPrefs.SetInt(prefix..'Active',0) U.PlayerPrefs.SetFloat(prefix..'Lease',deadline or 0)
if active then
U.PlayerPrefs.SetInt(prefix..'Active',1)
end
end, }
function w.modelStatus()
local ok,state,hero,skin=pcall(function()
return U.PlayerPrefs.GetInt('vitvang.SkinRender.C3S3.State',0), U.PlayerPrefs.GetInt('vitvang.SkinRender.C3S3.Hero',0),U.PlayerPrefs.GetInt('vitvang.SkinRender.C3S3.Skin',0)
end)
if not ok or state==0 then
return 'Model: chưa nhận nhịp khởi tạo'
end
local id=tostring(hero)..'/'..tostring(skin)
if state==1 then
return 'Model '..id..': tài nguyên sẵn sàng'
end
if state==2 then
return 'Model '..id..': chưa đủ tài nguyên, dùng tải tài nguyên trong game'
end
return 'Model: khởi tạo gốc báo lỗi'
end
local transitionPrefix=prefix..'Transition.' w.api.phase=function()
return m.rank.api.phase()
end w.api.authorizationDeadline=function()
return tonumber(m.license.leaseUntil)
end w.api.publishTransition=function(active,start,deadline,limit) U.PlayerPrefs.SetInt(transitionPrefix..'Active',0) U.PlayerPrefs.SetFloat(transitionPrefix..'Started',start or 0) U.PlayerPrefs.SetFloat(transitionPrefix..'Lease',deadline or 0) U.PlayerPrefs.SetFloat(transitionPrefix..'AuthLimit',limit or 0)
if active then
U.PlayerPrefs.SetInt(transitionPrefix..'Active',1)
end
end
local function finite(n)
return type(n)=='number' and n==n and n>=0 and n<math.huge
end
function w.cleanup() w.account=nil;w.nextPulse=0 pcall(w.api.publish,false,0) pcall(w.api.publishTransition,false,0,0,0)
end
function w.pulse()
local ok=pcall(function()
if m.retired or not m.license.allow() or not w.api.selected() then
w.cleanup();return
end
local phaseOK,phase=pcall(w.api.phase)
local account=m.api.account()
if not account then
if phaseOK and phase=='loading' and w.account then
return
end w.cleanup();return
end
if w.account and w.account~=account then
w.cleanup();return
end
local now=w.api.clock()
if not finite(now) then
error('invalid clock')
end
if now<w.nextPulse and now>=w.nextPulse-0.25 and w.phase==phase then
return
end w.account=account;w.phase=phase;w.nextPulse=now+0.25
local limit=w.api.authorizationDeadline()
if finite(limit) and limit<=now then
w.cleanup();return
end w.api.publish(true,finite(limit) and math.min(now+2,limit) or now+2)
if phaseOK and (phase=='select' or phase=='loading') and finite(limit) and limit<=now+330.1 then
w.api.publishTransition(true,now,math.min(now+60,limit),limit)
else w.api.publishTransition(false,0,0,0)
end
end)
if not ok then
w.cleanup()
end
end w.cleanup()
local tick=m.tick
function m.tick(...) w.pulse();return tick(...)
end
local lock=m.license.lock
function m.license.lock(...) w.cleanup();return lock(...)
end
end attachSkinEffects(m)
local function attachMenu(m)
local q={visible=false,page='main',root=nil,account=nil,nextRefresh=0,touchButtons={},inputCount=0,actionCount=0} m.menu=q
local LAUNCHER='vitduck.Menu.Launcher.R25'
local wantedOK,wanted=pcall(m.api.get,LAUNCHER,0) q.launcherWanted=wantedOK and wanted==1
local PROFILE='vitduck.Profile.Enabled.R24'
local AIM='iFix.AIM.Enabled.v1'
local DRAW='iFix.AIM.DrawMode.v1'
local TARGET='iFix.AIM.TargetMode.v1'
local CAMERA='__ifxChatCameraV1'
local SMITE_MODE='iFix.AutoSmite.TargetMode.v1'
local smiteModes={{value=1,label='Trừng trị Rồng / Tà Thần'}, {value=2,label='Trừng trị Bùa'}, {value=0,label='Trừng trị Cả hai'}}
local labels={aim='AIM chiêu 2',line='Đường ngắm',camera='Camera xa',esp='ESP', execute='Tự bộc phá',smite='Tự trừng trị',fullskin='Full skin',profile='Hồ sơ hai đội',rank='Rank đối thủ',checkto='Theo dõi tố cáo',equip='Bán / đổi đồ',minimap='Minimap Quái',skilltext='[ ] Chiêu + bổ trợ',ultimate='Ulti / Bổ trợ địch'}
local order={'aim','line','camera','esp','execute','smite','fullskin','profile','rank','checkto','equip','minimap','skilltext'}
local keys={fullskin='vitduck.FullSkin.Enabled.R28',aim=AIM,line=DRAW,esp='__ifxEnemyEspEnabledV1',execute='iFix.AutoBP.Enabled.v1', smite='iFix.AutoSmite.Enabled.v1',profile=PROFILE,skilltext='vitvang.EnemySkills.R6U1.Enabled'}
local defaults={fullskin=0,aim=0,line=0,esp=0,execute=0,smite=0,profile=1,skilltext=0} q.api={ getFloat=function(k,d)
return CS.UnityEngine.PlayerPrefs.GetFloat(k,d)
end, setFloat=function(k,v) CS.UnityEngine.PlayerPrefs.SetFloat(k,v);CS.UnityEngine.PlayerPrefs.Save()
end, refreshCamera=function()
local camera=CS.CameraSystem.GetInstance()
if not camera then
return false
end camera:OnCameraHeightChanged()
return true
end, }
local function get(k,d)
return m.api.get(k,d)
end
local function set(k,v) m.api.set(k,v)
end
local function ownKey(feature)
local account=m.api.account()
if not account then
return nil
end
return feature=='rank' and ('vitduck.Rank.R19.'..account..'.Enabled') or ('vitduck.CheckTo.R15.'..account..'.Enabled')
end
function q.smiteMode()
local value=get(SMITE_MODE,0)
if value~=0 and value~=1 and value~=2 then
if not m.retired and m.license.allow() then
set(SMITE_MODE,0)
end
return 0
end
return value
end
function q.setSmiteMode(value)
if m.retired or not m.license.allow() then
return 'Cần key hợp lệ để đổi Trừng trị.'
end
if value~=0 and value~=1 and value~=2 then
return 'Lựa chọn Trừng trị không hợp lệ.'
end set(SMITE_MODE,value)
end
function q.zoom()
local v=tonumber(q.api.getFloat(CAMERA,1)) or 1
if v~=v or v==math.huge or v==-math.huge then
v=1
end
return math.max(1,math.min(2.3,v))
end
function q.applyCamera()
if m.retired or not m.license.allow() then
return
end
local ok,ready=pcall(q.api.refreshCamera) q.cameraPending=not (ok and ready~=false) q.cameraError=not ok and clean(ready):sub(1,140) or nil
end
function q.setZoom(value)
if m.retired or not m.license.allow() then
return 'Cần key hợp lệ để chỉnh Cam xa.'
end value=tonumber(value)
if not value or value~=value or value<1 or value>2.3 then
return 'Cam xa dùng mức 1.0–2.3.'
end
local previous=q.zoom() q.api.setFloat(CAMERA,value)
if value>1.01 then
q.api.setFloat('vitduck.Menu.LastZoom.R24',value)
elseif previous>1.01 then
q.api.setFloat('vitduck.Menu.LastZoom.R24',previous)
end q.cameraPending=true;q.nextCameraRefresh=0 q.applyCamera()
end
function q.pollCamera()
if not q.cameraPending or m.retired or not m.license.allow() then
return
end
local ok,now=pcall(function()
return tonumber(m.api.clock and m.api.clock() or m.api.now())
end)
if not ok or not now or now~=now or now<0 or now==math.huge then
return
end
local due=q.nextCameraRefresh or 0
if now<due and now>=due-1 then
return
end q.nextCameraRefresh=now+1 q.applyCamera()
end
function q.state(feature)
if feature=='ultimate' then
return m.ultimate.enabled()
end
if feature=='minimap' then
return m.minimap.enabled()
end
if feature=='equip' then
return m.quickEquip.enabled()
end
if feature=='camera' then
return q.zoom()>1.01
end
if feature=='rank' or feature=='checkto' then
local k=ownKey(feature);return k~=nil and get(k,0)==1
end
return keys[feature] and get(keys[feature],defaults[feature])>0 or false
end
function q.set(feature,value)
if not m.license.allow() then
return 'Cần key hợp lệ để đổi chức năng.'
end
if feature=='ultimate' then
return m.ultimate.enable(value)
end
if feature=='minimap' then
return m.minimap.enable(value)
end
if feature=='equip' then
m.quickEquip.enable(value);return nil
end
if feature=='rank' or feature=='checkto' then
if not ownKey(feature) then
return 'Hãy đăng nhập trước khi bật/tắt mục này.'
end
return feature=='rank' and m.rankCommand('/rank '..(value and 'on' or 'off')) or m.command('/checkto '..(value and 'on' or 'off'))
elseif feature=='camera' then
if value then
local remembered=tonumber(q.api.getFloat('vitduck.Menu.LastZoom.R24',2.1)) or 2.1
if remembered<=1.01 or remembered>2.3 or remembered~=remembered then
remembered=2.1
end
return q.setZoom(remembered)
end
return q.setZoom(1)
elseif feature=='line' then
if value then
local draw=get('vitduck.Menu.LastDraw.R24',1) set(DRAW,(draw==1 or draw==2) and draw or 1)
else
local draw=get(DRAW,0);if draw>0 then
set('vitduck.Menu.LastDraw.R24',draw)
end set(DRAW,0)
end
elseif keys[feature] then
set(keys[feature],value and 1 or 0)
else
return 'Chức năng không hợp lệ.'
end
return nil
end
local function tip(text)
if text and text~='' then
pcall(m.api.tip,text)
end
end
function q.all(value)
if not m.api.account() then
tip('Đăng nhập để bật/tắt tất cả chức năng.');return false
end
for _,feature in ipairs(order) do
q.set(feature,value)
end
return true
end     -- Feature setters above are used by the IPA configuration, without Unity menu objects.
q.launcherWanted=false
q.visible=false
q.equipOpen=false
function q.refresh()
end
function q.refreshEquipment()
end
function m.menuClose() q.visible=false;q.equipOpen=false
end
function m.menuDispose() q.visible=false;q.equipOpen=false;q.root=nil;q.panel=nil;q.launcherGo=nil
end
function m.menuCommand()
return ''
end
function m.menuTick()
if not m.retired then
pcall(q.pollCamera)
end
end
function m.menuTouch()
return 'NONE'
end
end attachMenu(m)
  do
local tick=m.tick
local s={busy=false,tickFaults=0} m.runtimeGuard=s
function m.tick(...)
if s.busy or m.retired then
return
end s.busy=true
local ok=pcall(tick,...) s.busy=false
if not ok then
s.tickFaults=math.min(s.tickFaults+1,1000000)
end
end
end
local function attachHayateTrace(m)
local U=CS and CS.UnityEngine
local P='vitvang.HayateTrace.R7.'
local q={account=nil,nextPulse=0} m.hayateTrace=q q.api={ clock=function()
return tonumber(U.Time.realtimeSinceStartup)
end, get=function(k)
return U.PlayerPrefs.GetInt(P..k,0)
end, put=function(k,v) U.PlayerPrefs.SetInt(P..k,v)
end, publish=function(active,deadline) U.PlayerPrefs.SetInt(P..'Active',0) U.PlayerPrefs.SetFloat(P..'Lease',deadline or 0)
if active then
U.PlayerPrefs.SetInt(P..'Active',1)
end
end, }
function q.reset()
for _,name in ipairs({'S2','BStart','BLoaded','BAttached','VisualSkin','LastKind','Sequence','LastGuid','LastActor'}) do
q.api.put(name,0)
end U.PlayerPrefs.SetFloat(P..'LastStamp',-1)
end
function q.cleanup() q.nextPulse=0;pcall(q.api.publish,false,0)
end
function q.status()
local ok,text=pcall(function()
return 'Hayate R7 | S2: '..q.api.get('S2')..' | B gọi: '..q.api.get('BStart').. ' | B tải: '..q.api.get('BLoaded')..' | B gắn: '..q.api.get('BAttached').. ' | Skin hiển thị: '..q.api.get('VisualSkin')
end)
return ok and text or 'Hayate R7: chưa đọc được bộ đếm.'
end
function q.pulse()
local ok=pcall(function()
if m.retired or not m.license.allow() or not m.menu.state('fullskin') then
q.cleanup();return
end
local account=m.api.account()
if not account then
q.cleanup();return
end
if account~=q.account then
q.cleanup();q.reset();q.account=account
end
local now=q.api.clock()
if not now or now~=now or now<0 or now==math.huge then
q.cleanup();return
end
if now<q.nextPulse and now>=q.nextPulse-0.25 then
return
end q.nextPulse=now+0.25;q.api.publish(true,now+2)
end)
if not ok then
q.cleanup()
end
end q.cleanup();pcall(q.reset)
local tick=m.tick
function m.tick(...) q.pulse();return tick(...)
end
local lock=m.license.lock
function m.license.lock(...) q.cleanup();return lock(...)
end
local command=m.menuCommand
function m.menuCommand(text)
local result=command(text)
if text=='/menu status' then
return q.status()..'\n'..tostring(result or '')
end
return result
end
end attachHayateTrace(m)   do
local q=m.hayateTrace q.api.currentHero=function()
local host=CS.Kyrios.KyriosFramework.hostLogic
local player=host and host.hostPlayer
if not player then
return nil
end
local handle=player.CaptainLinker
if not handle or not handle.HasValue then
return nil
end
local actor=handle.handle
if not actor then
return nil
end
return tonumber(actor.TheActorMeta.ConfigId),tonumber(actor.TheActorMeta.SkinID)
end q.api.captureActive=function()
local now=q.api.clock()
local deadline=tonumber(CS.UnityEngine.PlayerPrefs.GetFloat('vitvang.HayateTrace.R7.Lease',0))
return q.api.get('Active')==1 and now and deadline and deadline>now and deadline<=now+2.1
end
local status=q.status
function q.status()
local result=status()
local enabled,active=pcall(q.api.captureActive)
local ok,hero,skin=pcall(q.api.currentHero)
return result..' | Theo dõi: '..(enabled and active and 'BẬT' or 'TẮT').. ' | Tướng hiện tại: '..(ok and hero and (tostring(hero)..'/'..tostring(skin or '?')) or 'chưa đọc được')
end
end
local function attachHayateForm(m)
local U=CS and CS.UnityEngine
local P='vitvang.HayateForm.R9.'
local q={nextPulse=0,casts=0,status='Chờ Hayate 132/15',current=nil} m.hayateForm=q
local function finite(n)
return type(n)=='number' and n==n and n>=0 and n<math.huge
end
local function live(o)
return o~=nil and not U.Object.op_Equality(o,nil)
end q.api={ clock=function()
return tonumber(U.Time.realtimeSinceStartup)
end, context=function()
local host=CS.Kyrios.KyriosFramework.hostLogic
local player=host and host.hostPlayer
if not player then
return nil
end
local handle=player.CaptainLinker
if not handle or not handle.HasValue then
return nil
end
local actor=handle.handle
if not actor or not live(actor.ActorMesh) then
return nil
end
local meta=actor.TheActorMeta
if tonumber(meta.ActorType)~=0 or tonumber(meta.ConfigId)~=132 or tonumber(meta.SkinID)~=15 or tonumber(meta.PlayerId)~=tonumber(host.HostPlayerId) then
return nil
end
local control=actor.SkillControl
local slot=control and control:GetSkillSlot(CS.SkillSlotType.SLOT_SKILL_2)
if not slot then
return nil
end
local value=slot.CurSkillCD
local cd=tonumber(value:ToInt())
if not finite(cd) or cd>3600000 then
return nil
end
local level=tonumber(slot:GetSkillLevel())
local state=CS.Assets.Scripts.GameLogic.BattleLogic.instance:GetCurLvelContext()
if not state then
return nil
end
return {actor=actor,handle=handle,id=tostring(actor.ObjID),cd=cd,level=level or 0, dead=not actor.ActorControl or actor.ActorControl.IsDeadState, training=state:IsTrainingMode(),account=m.api.account()}
end, same=function(a,b)
return a and b and a.actor==b.actor and a.id==b.id and a.account==b.account
end, meshes=function(c)
return c.actor.ActorMesh,c.actor.OriginalActorMesh
end, alive=live, prepare=function(c)
local pool=CS.CGameObjectPool.GetInstance()
local object=pool:GetGameObject('prefab_skill_effects/hero_skill_effects/132_makeboluo/13216_MaKeBoLuoB',CS.ResCore.enResourceType.ActorInfo,false)
if not object then
error('Chưa tải được model dạng B')
end
local mesh=object.gameObject
local ok,err=pcall(function()
if object.IsInLoading or not live(mesh) then
error('Model dạng B chưa tải xong')
end
local renderers=mesh:GetComponentsInChildren(typeof(U.Renderer),true)
if not renderers or tonumber(renderers.Length)==0 then
error('Model dạng B thiếu bộ phận hiển thị')
end mesh:SetActive(false)
end)
if not ok then
pcall(function() pool:RecycleGameObject(object)
end);error(err)
end
return {mesh=mesh,pooled=object,pool=pool}
end, swap=function(c,mesh,original) CS.Kyrios.Actor.ActorLinker.VisionUtility.ChangeMesh(c.handle,mesh,true,true,true, CS.NucleusDrive.Share.EMeshAnimControlType.KeepTheSame,false)
if c.actor.ActorMesh~=mesh then
error('Game chưa gắn model được yêu cầu')
end     mesh:SetActive(true)
end, hide=function(mesh)
if live(mesh) then
mesh:SetActive(false)
end
end, release=function(c,prepared)
if live(prepared.mesh) and c.actor.ActorMesh~=prepared.mesh then
prepared.pool:RecycleGameObject(prepared.pooled)
end
end, publish=function(active,id,deadline) U.PlayerPrefs.SetInt(P..'Active',0) U.PlayerPrefs.SetString(P..'Actor',id or '') U.PlayerPrefs.SetFloat(P..'Lease',deadline or 0)
if active then
U.PlayerPrefs.SetInt(P..'Active',1)
end
end, }
local function publish(active,c,now) pcall(q.api.publish,active,c and c.id or '',active and now+2 or 0)
end
local function clearRecord()
local r=q.current
if not r then
return
end
local ok,ctx=pcall(q.api.context)
if ok and q.api.same(ctx,r.context) then
local mesh=q.api.meshes(ctx)
if mesh==r.prepared.mesh and q.api.alive(r.base) then
local restored=pcall(q.api.swap,ctx,r.base,r.original)
if restored then
pcall(q.api.hide,r.prepared.mesh)
end
end pcall(q.api.release,ctx,r.prepared)
else     pcall(q.api.release,r.context,r.prepared)
end q.current=nil
end
function q.cleanup() publish(false);clearRecord();q.last=nil;q.lastCD=nil;q.nextPulse=0;q.suspended=false
end
local function enter(c,now)
local base,original=q.api.meshes(c)
if not q.api.alive(base) then
error('Model gốc chưa sẵn sàng')
end
if q.api.alive(original) and original~=base then
q.status='Game đang dùng dạng gốc của trang phục';return
end
local prepared=q.api.prepare(c)
local good,current=pcall(q.api.context)
if not good or not q.api.same(c,current) or current.dead or current.training or not m.license.allow() or not m.menu.state('fullskin') then
pcall(q.api.release,c,prepared);q.status='Đã đổi trạng thái tướng; bỏ qua lượt đổi dạng';return
end
local ok,err=pcall(q.api.swap,c,prepared.mesh,base)
if not ok then
local rolled=pcall(q.api.swap,c,base,original)
if rolled then
pcall(q.api.hide,prepared.mesh);pcall(q.api.release,c,prepared)
else q.current={context=c,base=base,original=original,prepared=prepared} q.suspended=true
end error(err)
end pcall(q.api.hide,base) q.current={context=c,base=base,original=original,prepared=prepared} q.status='Dạng 2';publish(true,c,now)
end
local function leave(c)
local r=q.current
if not r then
return
end q.api.swap(c,r.base,r.original) pcall(q.api.hide,r.prepared.mesh);publish(false) pcall(q.api.release,c,r.prepared);q.current=nil;q.status='Dạng 1'
end
function q.pulse()
if q.busy then
return
end q.busy=true
local ok,err=pcall(function()
if m.retired or not m.license.allow() or not m.menu.state('fullskin') then
q.cleanup();q.status='Đang tắt';return
end
local now=q.api.clock()
if not finite(now) then
publish(false);return
end
if now<q.nextPulse and now>=q.nextPulse-0.2 then
return
end q.nextPulse=now+0.2
local c=q.api.context()
if not c or not c.account then
q.cleanup();q.status='Chờ Hayate 132/15';return
end q.cd=c.cd
if not q.api.same(q.last,c) then
q.cleanup();q.last=c;q.lastCD=c.cd;q.casts=0;q.status='Dạng 1';return
end
if c.training then
clearRecord();publish(false);q.lastCD=c.cd;q.status='Đấu thử: dùng cơ chế gốc';return
end
if c.dead or c.level<1 then
clearRecord();publish(false);q.lastCD=c.cd;q.status=c.dead and 'Chờ hồi sinh' or 'Chờ học chiêu 2';return
end
local previous=q.lastCD;q.lastCD=c.cd;q.cd=c.cd
if q.current then
local mesh=q.api.meshes(c)
if mesh~=q.current.prepared.mesh then
clearRecord();publish(false);q.status='Game đã thay model';return
end
if not q.suspended then
publish(true,c,now)
end
end
if q.suspended then
q.status='Tạm dừng do lỗi phục hồi model';return
end
if previous~=0 or c.cd<=0 then
return
end q.casts=math.min(q.casts+1,1000000)
local changed,err=pcall(function()
if q.current then
leave(c)
else enter(c,now)
end
end)
if not changed then
publish(false);if q.current then
q.suspended=true
end q.status='Chưa đổi được dạng: '..tostring(err):gsub('[\r\n]',' '):sub(1,120)
end
end) q.busy=false
if not ok then
publish(false);q.status='Chưa đọc được chiêu 2: '..tostring(err):gsub('[\r\n]',' '):sub(1,120)
end
end
function q.statusText()
return 'Hayate R9 | S2 xác nhận: '..q.casts..' | '..q.status..' | CD2: '..tostring(q.cd or '?')
end publish(false)
local tick=m.tick
function m.tick(...) q.pulse();return tick(...)
end
local lock=m.license.lock
function m.license.lock(...) q.cleanup();return lock(...)
end
local status=m.hayateTrace.status
function m.hayateTrace.status()
return q.statusText()..'\n'..status()
end
end attachHayateForm(m)  do
local q=m.hayateForm
if q then
pcall(q.cleanup) q.pulse=function()
end q.statusText=function()
return 'Hayate R12 | Dùng cơ chế đổi dạng gốc; tạm dừng ép model'
end
end
end  do
if m.hayateForm then
pcall(m.hayateForm.cleanup);m.hayateForm.pulse=function()
end
end
if m.hayateTrace then
pcall(m.hayateTrace.cleanup);m.hayateTrace.pulse=function()
end m.hayateTrace.status=function()
return 'ACE CHEAT | Skin và hiệu ứng'
end
end
local U=CS and CS.UnityEngine pcall(function() U.PlayerPrefs.SetInt('vitduck.FullSkin.ModelHero.R29',0) U.PlayerPrefs.SetInt('vitduck.FullSkin.ModelSelected.R29',-1)
end)
if m.skinEffects then
m.skinEffects.modelStatus=function()
local ok,hero,skin=pcall(function()
return U.PlayerPrefs.GetInt('vitduck.FullSkin.ModelHero.R29',0), U.PlayerPrefs.GetInt('vitduck.FullSkin.ModelSelected.R29',-1)
end)
if not ok or hero<=0 or skin<0 then
return 'Skin C3: chờ khởi tạo model'
end
return 'Skin C3: model đã yêu cầu '..tostring(hero)..'/'..tostring(skin)
end
end
end   do
local d={paused=false,quitting=false,disposed=false,busy=false,nextPulse=0, inMatch=false,cleanups=0,warnings=0,errors=0,gcPending=0,lastReason='chưa dọn'} m.lifecycle=d d.api={ clock=function()
return tonumber(m.api.clock())
end, phase=function()
return m.rank.api.phase()
end, collectStep=function() collectgarbage('step',64)
end, }
local function finite(n)
return type(n)=='number' and n==n and n>=0 and n<math.huge
end
local function attempt(fn,...)
local ok=pcall(fn,...)
if not ok then
d.errors=math.min(d.errors+1,1000000)
end
return ok
end
local function releaseOverlay(w)
if not w or not w.api then
return
end attempt(w.api.publish,false,0) attempt(w.api.cleanup) w.active=false;w.activeSince=nil;w.waitSince=nil;w.nextPulse=0
end
local function exportResources(reason)
local e=m.exportImage;local b=e and e.batch
if not b or b.busy then
return
end
local function dropLayout()
local dispose=b.dispose b.dispose=nil;b.font=nil;b.measure=nil
if dispose then
attempt(dispose)
end
end
if not b.active and not b.waiting then
dropLayout();b.pages=nil;b.imagePaths=nil;e.batch=nil
elseif reason=='quit' or reason=='retired' then
b.cancelled=true;b.active=false;b.waiting=false dropLayout();b.pages=nil;b.imagePaths=nil;e.batch=nil
elseif reason=='background' then
dropLayout()
end
end
function d.clean(reason)
if d.busy then
return
end d.busy=true
if reason=='low-memory'then
if m.menu then
m.menu.nextRefresh=0
end
if m.menuPrefs then
m.menuPrefs.nextSync=0
end
else attempt(m.menuDispose)end
if reason=='background'then
attempt(m.quickEquip.dropSnapshot)end
if reason=='match-end' or reason=='quit' or reason=='retired' then
attempt(m.quickEquip.release)
end
if reason~='low-memory' then
releaseOverlay(m.minimap);releaseOverlay(m.ultimate)
if m.skinEffects then
attempt(m.skinEffects.cleanup)
end
end attempt(exportResources,reason) d.cleanups=math.min(d.cleanups+1,1000000);d.lastReason=reason d.gcPending=math.max(d.gcPending,2)
local ok,now=pcall(d.api.clock) d.uiReadyAt=ok and finite(now) and now+0.25 or nil d.busy=false
end
function d.notify(event)
if d.disposed then
return
end
if event=='quit' then
if d.quitting then
return
end d.quitting=true;d.clean('quit')
if m.license then
attempt(m.license.dispose)
end attempt(d.api.collectStep)
elseif event=='pause' then
if d.paused or d.quitting then
return
end d.paused=true;d.clean('background');attempt(d.api.collectStep)
elseif event=='resume' then
if d.quitting then
return
end d.paused=false;d.nextPulse=0;d.exitSince=nil
if m.menu then
m.menu.nextRefresh=0
end
elseif event=='low-memory' then
d.warnings=math.min(d.warnings+1,1000000)
local ok,now=pcall(d.api.clock)
if ok and finite(now) then
if d.lastWarning and now>=d.lastWarning and now-d.lastWarning<10 then
return
end d.lastWarning=now
end d.clean('low-memory');attempt(d.api.collectStep)
end
end
function d.pulse()
if d.disposed or d.paused or d.quitting or m.retired then
return
end
local ok,now=pcall(d.api.clock)
if not ok or not finite(now) then
return
end
if now<d.nextPulse and now>=d.nextPulse-0.25 then
return
end d.nextPulse=now+0.25
if d.gcPending>0 then
d.gcPending=d.gcPending-1;attempt(d.api.collectStep)
end
local good,phase=pcall(d.api.phase)
if not good then
d.exitSince=nil;return
end
if phase=='battle' then
d.inMatch=true;d.exitSince=nil
elseif d.inMatch and (phase=='idle' or phase=='select') then
local accountOK,account=pcall(m.api.account)
if not accountOK or not account then
d.exitSince=nil;return
end d.exitSince=d.exitSince or now
if now-d.exitSince>=1 then
d.inMatch=false;d.exitSince=nil;d.clean('match-end')
end
else d.exitSince=nil
end attempt(exportResources,'inactive')
end
function d.dispose()
if d.disposed then
return
end d.clean('retired');d.disposed=true;attempt(d.api.collectStep)
end
function d.status()
return 'Dọn tài nguyên R15 | lượt: '..tostring(d.cleanups)..' | cảnh báo: '.. tostring(d.warnings)..' | gần nhất: '..d.lastReason..' | lỗi dọn: '..tostring(d.errors)
end
local tick,menuTick,touch,command=m.tick,m.menuTick,m.menuTouch,m.menuCommand
function m.tick(...) d.pulse()
if d.paused or d.quitting or d.disposed then
return
end
return tick(...)
end
function m.menuTick(...)
if d.paused or d.quitting or d.disposed then
return
end
if d.uiReadyAt then
local ok,now=pcall(d.api.clock)
if ok and finite(now) and now<d.uiReadyAt and now>=d.uiReadyAt-0.25 then
return
end d.uiReadyAt=nil
end
return menuTick(...)
end
function m.menuTouch(...)
if d.paused or d.quitting or d.disposed then
return 'NONE'
end
return touch(...)
end
function m.menuCommand(text,...)
if text=='/menu status' then
return command(text,...)..'\n'..d.status()
end
if d.paused or d.quitting or d.disposed then
return ''
end
return command(text,...)
end
end  do
local q={started=false,disposed=false,busy=false,nextSample=0,rows={},errors=0, samples=0,pendingEvent='start',period=10,maxRows=36,maxBytes=8192} m.diagnostics=q
local MAGIC='VITVANG_DIAGNOSTIC_R17\n'
local HEADER='epoch,uptime,event,phase,frame,fps_sample,unity_alloc_mb,unity_reserved_mb,unity_managed_mb,lua_kib,feature_mask,smite_mode,cleanup_count,memory_warnings,tick_faults,gc_mode,gc_collections_0,unity_managed_heap_mb,menu_build,game_version,logic_frame,server_frame,end_frame,game_reconnects,game_connects,relay_lag_ms,logic_frame_delta,server_frame_delta,probe_source,scheduler_tick_age,scheduler_world,scheduler_faults,scheduler_fault_stage,scheduler_fault_age,scheduler_error,target_resource_version,runtime_build,memory_guard_active,memory_guard_stage,continuous_gc_steps,continuous_gc_mode,continuous_gc_errors,memory_sample_age,process_footprint_mib,process_sample_age,process_managed_mib,process_gc_mode,managed_gc_result,budget_critical,budget_events,process_source\n'
local featureOrder={'aim','line','camera','esp','execute','smite','fullskin','profile','rank','checkto','equip','minimap','ultimate'} q.api={ clock=function()
return tonumber(m.api.clock and m.api.clock() or m.api.now())
end, epoch=function()
return tonumber(m.api.now())
end, frame=function()
return tonumber(CS.UnityEngine.Time.frameCount)
end, root=function()
return m.api.exportRoot and m.api.exportRoot() or m.api.root()
end, gameVersion=function()
return tostring(CS.UnityEngine.Application.version or 'unknown')
end, scheduler=function()
local U=CS.UnityEngine
local at=tonumber(U.PlayerPrefs.GetFloat('vitvang.Runtime.LQ14R1.At',-1))
local now=tonumber(m.api.clock())
local age=at and at>=0 and now and now>=at and now-at or -1
local faultAt=tonumber(U.PlayerPrefs.GetFloat('vitvang.Runtime.LQ14R1.FaultAt',-1))
local faults=U.PlayerPrefs.GetInt('vitvang.Runtime.LQ14R1.Faults',-1)
local faultAge=faults>0 and faultAt and faultAt>=0 and now and now>=faultAt and now-faultAt or -1
local world=age>=0 and age<=2 and U.PlayerPrefs.GetInt('vitvang.Runtime.LQ14R1.World',-1) or -1
return age,world,faults,U.PlayerPrefs.GetInt('vitvang.Runtime.LQ14R1.FaultStage',-1),faultAge,U.PlayerPrefs.GetString('vitvang.Runtime.LQ14R1.Error','')
end, network=function()
return {localFrame=-1,serverFrame=-1,endFrame=-1,reconnects=-1,connects=-1,relayLag=-1}
end, read=function(path)
return m.api.read(path)
end, write=function(path,text)
return m.api.write(path,text)
end, mkdir=function(path)
return m.api.mkdir(path)
end, metrics=function()
local function mb(method)
local ok,value=pcall(function()
return tonumber(CS.UnityEngine.Profiling.Profiler[method]())
end)
if not ok or not value or value~=value or value<0 or value==math.huge then
return -1
end
return value/1048576
end
local ok,lua=pcall(collectgarbage,'count')
local modeOK,mode=pcall(function()
return tostring(CS.UnityEngine.Scripting.GarbageCollector.GCMode)
end)
local modes={Disabled=0,Enabled=1,Manual=2,['0']=0,['1']=1,['2']=2}
local gcMode=modeOK and modes[mode] or -1
local ccOK,cycles=pcall(function()
return tonumber(CS.System.GC.CollectionCount(0))
end)
return mb('GetTotalAllocatedMemoryLong'),mb('GetTotalReservedMemoryLong'),mb('GetMonoUsedSizeLong'),ok and lua or -1, gcMode,ccOK and cycles or -1,mb('GetMonoHeapSizeLong')
end, copy=function(text) CS.UnityEngine.GUIUtility.systemCopyBuffer=text
end, }
local function finite(n)
return type(n)=='number' and n==n and n>=0 and n<math.huge
end
local function read(fn,default,...)
local ok,value=pcall(fn,...)
if not ok or value==nil then
return default
end
return value
end
local function clean(value)
return tostring(value or '?'):gsub('[^A-Za-z0-9_%.%-]','_'):sub(1,40)
end
local function num(value)
return finite(value) and string.format('%.1f',value) or '-1'
end
local function count(value)
return finite(tonumber(value)) and string.format('%.0f',tonumber(value)) or '-1'
end
local function start()
if q.started then
return
end
local root=q.api.root()
if type(root)~='string' or root=='' then
error('diagnostic path unavailable')
end q.api.mkdir(root) q.path=root..'/vitvang_R17_current.log' q.previousPath=root..'/vitvang_R17_previous.log'
local previous=q.api.read(q.path)
if type(previous)=='string' and previous:sub(1,#MAGIC)==MAGIC then
q.api.write(q.previousPath,previous:sub(1,q.maxBytes))
end q.started=true
end
local function context()
local mask=0
for i,name in ipairs(featureOrder) do
if read(m.menu.state,false,name) then
mask=mask+2^(i-1)
end
end
return {phase=clean(read(m.rank.api.phase,'unknown')),mask=mask, mode=read(m.menu.smiteMode,-1)}
end
function q.sample(event,metrics)
if q.disposed or q.busy then
return false
end
local now=read(q.api.clock,-1)
if not finite(now) then
return false
end   q.nextSample=now+q.period;q.busy=true
local ok=pcall(function() start()
local a,b,c,lua,gcMode,cycles,heap=-1,-1,-1,-1,-1,-1,-1
if metrics then
local good,x,y,z,w,gc,cc,h=pcall(q.api.metrics)
if good then
a,b,c,lua,gcMode,cycles,heap=x,y,z,w,gc,cc,h
end q.cachedContext=context()
end
local net={}
if metrics then
local good,snapshot=pcall(q.api.network)
if good and type(snapshot)=='table' then
net=snapshot
end
end
local logicDelta,serverDelta=-1,-1
if metrics then
local phase=q.cachedContext and q.cachedContext.phase
local continuous=phase=='battle' and q.previousNetworkPhase=='battle'
if continuous and finite(net.localFrame) and finite(q.previousLogicFrame) and net.localFrame>=q.previousLogicFrame then
logicDelta=net.localFrame-q.previousLogicFrame
end
if continuous and finite(net.serverFrame) and finite(q.previousServerFrame) and net.serverFrame>=q.previousServerFrame then
serverDelta=net.serverFrame-q.previousServerFrame
end q.previousLogicFrame=finite(net.localFrame) and net.localFrame or nil q.previousServerFrame=finite(net.serverFrame) and net.serverFrame or nil q.previousNetworkPhase=phase
else   q.previousLogicFrame=nil;q.previousServerFrame=nil;q.previousNetworkPhase=nil
end
local schedulerAge,schedulerWorld,schedulerFaults=-1,-1,-1
local schedulerStage,schedulerFaultAge,schedulerError=-1,-1,'-'
if metrics then
local good,age,world,faults,stage,faultAge,err=pcall(q.api.scheduler)
if good then
schedulerAge=age;schedulerWorld=world;schedulerFaults=faults schedulerStage=stage;schedulerFaultAge=faultAge
if finite(faults) and faults>0 and faults~=q.lastSchedulerFaults then
schedulerError=tostring(err or ''):gsub('[^%w_%.%-]','_'):sub(1,160)
end q.lastSchedulerFaults=faults
end
end
local ctx=q.cachedContext or {phase='unknown',mask=-1,mode=-1}
local frame=read(q.api.frame,-1);local fps=-1
if metrics and finite(frame) then
if q.lastFrame and q.lastClock and now>q.lastClock and frame>=q.lastFrame then
fps=(frame-q.lastFrame)/(now-q.lastClock)
end q.lastFrame=frame;q.lastClock=now
end
local d=m.lifecycle or {};local guard=m.runtimeGuard or {}
local memory=m.memoryGuard or {};local collector=m.continuousCleanup or {}
local budget=m.processBudget or{}
local age=memory.lastSampleAt and now>=memory.lastSampleAt and now-memory.lastSampleAt or -1
local row=table.concat({count(read(q.api.epoch,-1)),num(now),clean(event),ctx.phase,count(frame),num(fps),num(a),num(b),num(c),num(lua), count(ctx.mask),count(ctx.mode),count(d.cleanups),count(d.warnings),count(guard.tickFaults),count(gcMode),count(cycles),num(heap),clean(m.runtimePackageBuild or m.equipmentBuild),clean(read(q.api.gameVersion,'unknown')),count(net.localFrame),count(net.serverFrame),count(net.endFrame),count(net.reconnects),count(net.connects),count(net.relayLag),count(logicDelta),count(serverDelta),'cached_ui_R6D1',num(schedulerAge),count(schedulerWorld),count(schedulerFaults),count(schedulerStage),num(schedulerFaultAge),schedulerError,'1.64.1.14|1810130',clean(m.runtimePackageBuild),memory.active and '1'or '0',count(memory.stage),count(collector.steps),clean(collector.lastMode),count(collector.errors),num(age),num(budget.lastMiB),num(budget.age),num(budget.managedMiB),count(budget.gcMode),count(budget.gcResult),budget.critical and '1'or '0',count(budget.events),clean(budget.source)},',')..'\n' q.rows[#q.rows+1]=row
while #q.rows>q.maxRows do
table.remove(q.rows,1)
end
local data=MAGIC..HEADER..table.concat(q.rows)
while #data>q.maxBytes and #q.rows>1 do
table.remove(q.rows,1);data=MAGIC..HEADER..table.concat(q.rows)
end assert(#data<=q.maxBytes) q.api.write(q.path,data) q.lastLine=row;q.samples=math.min(q.samples+1,1000000);q.lastWrite=now
end) q.busy=false
if not ok then
q.errors=math.min(q.errors+1,1000000)
end
return ok
end
function q.pulse()
if q.disposed or q.busy or m.retired then
return
end
local life=m.lifecycle
if life and (life.paused or life.quitting or life.disposed) then
return
end
local now=read(q.api.clock,-1)
if not finite(now) then
return
end
if now<q.nextSample and now>=q.nextSample-q.period then
return
end
local event=q.pendingEvent or 'sample';q.pendingEvent=nil q.sample(event,true)
end
function q.note(event)
if q.disposed then
return
end
local life=m.lifecycle
if life and ((event=='pause' and life.paused) or (event=='quit' and life.quitting) or (event=='resume' and not life.paused)) then
return
end q.pendingEvent=event
if event=='pause' or event=='quit' then
q.sample(event,false);q.lastFrame=nil;q.lastClock=nil
elseif event=='resume' then
q.nextSample=0
end
end
function q.dispose()
if q.disposed then
return
end q.sample('module-retired',false);q.disposed=true;q.rows={};q.cachedContext=nil
end
function q.status()
return 'Nhật ký R17 | mẫu đã lưu: '..tostring(q.samples)..' | lỗi ghi: '..tostring(q.errors)
end
function q.export(previousOnly)
local root=read(q.api.root,nil)
if type(root)~='string' or root=='' then
return 'Chưa đọc được thư mục nhật ký.'
end
local currentPath=root..'/vitvang_R17_current.log';local previousPath=root..'/vitvang_R17_previous.log'
local current=read(q.api.read,'',currentPath);local previous=read(q.api.read,'',previousPath)
local text=previousOnly and previous or ('=== PREVIOUS SESSION ===\n'..previous:sub(1,q.maxBytes)..'\n=== CURRENT SESSION ===\n'..current:sub(1,q.maxBytes))
if previousOnly and previous=='' or not previousOnly and previous=='' and current=='' then
return 'Chưa có nhật ký. Chỉ ghi được sau khi nạp R16 và menu được chạy.'
end text=text:sub(1,q.maxBytes*2+100)
local ok=pcall(q.api.copy,text)
if ok then
return 'Đã sao chép nhật ký '..(previousOnly and 'phiên trước' or 'hai phiên')..'. Dán vào cuộc trò chuyện để kiểm tra.'
end
return 'Chưa sao chép được. File: '..(previousOnly and previousPath or currentPath)..'\n'..(q.lastLine or '')
end
local tick,notify,dispose,command=m.tick,m.lifecycle.notify,m.lifecycle.dispose,m.menuCommand
function m.tick(...) pcall(q.pulse)
return tick(...)
end
function m.lifecycle.notify(event,...) pcall(q.note,event)
return notify(event,...)
end
function m.lifecycle.dispose(...) pcall(q.dispose)
return dispose(...)
end
function m.menuCommand(text,...)
if text=='/menu log' or text=='/menu log last' then
return q.export(text=='/menu log last')
end
if text=='/menu status' then
return command(text,...)..'\n'..q.status()
end
return command(text,...)
end
end  do
local command=m.menuCommand
function m.menuCommand(text,...)
local result=command(text,...)
if text~='/menu status' then
return result
end
local ok,status=pcall(function()
local U=CS.UnityEngine
local root=U.GameObject.Find('Vitvang.UltiPortrait.R43U2')
if not root or root:Equals(nil) then
return 'Bổ trợ R34 (~ = ước tính) | Ô: 5 | Chưa có khung'
end
local parts={}
for i=1,math.min(5,tonumber(root.transform.childCount)-1) do
local card=root.transform:GetChild(i)
if card.gameObject.activeInHierarchy and tonumber(card.childCount)>=4 then
local icon=card:GetChild(2).gameObject
local label=card:GetChild(3).gameObject:GetComponent(typeof(U.UI.Text))
local image=icon:GetComponent(typeof(U.UI.Image)) parts[#parts+1]=tostring(i)..': ID '..tostring(icon.name)..' / CD '..tostring(label.text).. (image.sprite and ' / có ảnh' or ' / chưa ảnh')
end
end
return 'Bổ trợ R34 (~ = ước tính) | Ô: 5 | '..table.concat(parts,'; ')
end)
return tostring(result or '')..'\n'..(ok and status or 'Bổ trợ R34 (~ = ước tính) | Ô: 5 | Chưa đọc được khung')
end
end  do
local U=CS.UnityEngine
local LEASE='vitvang.SlimR6.ESPLease' m.slimBuild='CoreR6';m.slimMemoryPause=false U.PlayerPrefs.SetFloat(LEASE,0)
if m.menu then
local state=m.menu.state m.menu.state=function(name,...)
if name=='ultimate'then
return false
end
return state(name,...)
end
end
local function revoke()U.PlayerPrefs.SetFloat(LEASE,0)end
function m.tick() revoke()
if m.retired then
return
end m.license.pulse() m.menuTick()
local enabled=(tonumber(m.api.get('__ifxEnemyEspEnabledV1',0))or 0)%2==1
if not enabled then
m.slimMemoryPause=false;return
end
if m.slimMemoryPause or not m.license.allow()then
return
end
local battle=N.BattleLogic.instance
if battle==nil or battle.isFighting~=true then
return
end
local now=tonumber(U.Time.realtimeSinceStartup)
if not now or now~=now or now<0 or now==math.huge then
return
end U.PlayerPrefs.SetFloat(LEASE,now+0.75)
end
local notify=m.lifecycle.notify
function m.lifecycle.notify(event,...)
if event=='low-memory'then
m.slimMemoryPause=true;revoke()
elseif event=='pause'or event=='quit'then
revoke()end
return notify(event,...)
end
local command=m.menuCommand
function m.menuCommand(text,...)
if text=='/menu status'then
return 'CORE R6: AIM2 + ESP / 4Hz | Key '..(m.license.allow()and 'OK'or 'locked').. (m.slimMemoryPause and ' / memory pause'or '')
end
return command(text,...)
end
end  do
local U=CS.UnityEngine
local k={build='R6K1',busy=false,licenseBusy=false,menuBusy=false,licenseDue=0, menuDue=0,errors=0,disposed=false,subscribed=false,lastFrame=nil} m.keyUiBuild=k.build;m.keyUi=k
local function finite(n)return type(n)=='number'and n==n and n>=0 and n<math.huge
end
local function now()
local value=tonumber(U.Time.realtimeSinceStartup)
return finite(value)and value or nil
end
local function due(clock,deadline,window)
return clock>=deadline or clock<deadline-window
end
local function alive(object)
return object~=nil and not U.Object.op_Equality(object,nil)
end
function k.focus(field)
local ok=pcall(function()
local E=U.EventSystems
if not alive(E.EventSystem.current)then
if not alive(k.eventRoot)then
local root=U.GameObject('Vitvang.KeyUI.EventSystem.R6K1');k.eventRoot=root k.eventSystem=root:AddComponent(typeof(E.EventSystem)) root:AddComponent(typeof(E.StandaloneInputModule))
end
end field:Select();field:ActivateInputField()
end)
if not ok then
k.errors=math.min(k.errors+1,1000000)end
end
local function releaseInput()
local root=k.eventRoot;k.eventRoot=nil;k.eventSystem=nil
if root~=nil then
pcall(function()if alive(root)then
U.Object.Destroy(root)end
end)end
end
local submit=m.license.submit
function m.license.submit(value)
local result=submit(value) k.licenseDue=0;k.menuDue=0
if m.menu then
m.menu.nextRefresh=0
end
return result
end
local recheck=m.license.recheck
function m.license.recheck(...) k.licenseDue=0;k.menuDue=0
if m.menu then
m.menu.nextRefresh=0
end
return recheck(...)
end
local licensePulse=m.license.pulse
function m.license.pulse(...)
if k.disposed or m.retired or k.licenseBusy then
return
end
local clock=now();if not clock then
return
end
if not due(clock,k.licenseDue,0.3)then
return
end k.licenseDue=clock+(m.license.request and 0.05 or 0.25) k.licenseBusy=true
local status=m.license.status
local ok=pcall(licensePulse,...) k.licenseBusy=false
if not ok then
k.errors=math.min(k.errors+1,1000000)end
if m.license.request then
k.licenseDue=math.min(k.licenseDue,clock+0.05)end
if m.menu and status~=m.license.status then
m.menu.nextRefresh=0;k.menuDue=0
end
end
local menuTick=m.menuTick
function m.menuTick(...)
if k.disposed or m.retired or k.menuBusy then
return
end
local clock=now();if not clock or not due(clock,k.menuDue,0.3)then
return
end k.menuDue=clock+0.05;k.menuBusy=true
local ok=pcall(menuTick,...) k.menuBusy=false
if not ok then
k.errors=math.min(k.errors+1,1000000)end
end
function k.pulse()
if k.disposed or m.retired or k.busy then
return
end
local frame=tonumber(U.Time.frameCount)
if frame and k.lastFrame==frame then
return
end k.lastFrame=frame;k.busy=true
local ok=pcall(function()
if k.eventSystem and alive(k.eventSystem)then
local current=U.EventSystems.EventSystem.current
if alive(current)and current~=k.eventSystem then
releaseInput()end
end
local touchNow=now()
if m.menuTouch and touchNow and (not k.touchAt or touchNow<k.touchAt or touchNow-k.touchAt>=(1/30-.0002))then
k.touchAt=touchNow;m.menuTouch()
end m.license.pulse() m.menuTick()
end) k.busy=false
if not ok then
k.errors=math.min(k.errors+1,1000000)end
end
local function event(op) U.Canvas.willRenderCanvases(op,k.listener)
end
function k.stop()
if k.disposed then
return
end k.disposed=true
if k.subscribed then
pcall(event,'-');k.subscribed=false
end releaseInput()
end k.listener=function()
if m.retired then
k.stop();return
end
local ok=pcall(k.pulse)
if not ok then
k.errors=math.min(k.errors+1,1000000)end
end k.subscribed=pcall(event,'+')
local dispose=m.lifecycle.dispose
function m.lifecycle.dispose(...)k.stop();return dispose(...)end
local notify=m.lifecycle.notify
function m.lifecycle.notify(name,...)
if name=='quit'then
k.stop()end
return notify(name,...)
end
local command=m.menuCommand
function m.menuCommand(text,...)
if text=='/menu status'then
return command(text,...)..'\nKEY UI R6K1: '..(k.subscribed and 'render loop'or 'event unavailable')
end
return command(text,...)
end
end  do
local U=CS.UnityEngine
local P=U.PlayerPrefs
local LEASE='vitvang.AutoR6A2.Lease'
local due=0
local suspended=false m.autoBuild='R6A3';m.autoMemoryPause=false P.SetFloat(LEASE,0)
local function clock()
local now=tonumber(U.Time.realtimeSinceStartup)
if now and now==now and now>=0 and now<math.huge then
return now
end
end
local function publish() P.SetFloat(LEASE,0)
local execute=(tonumber(m.api.get('iFix.AutoBP.Enabled.v1',0))or 0)~=0
local smite=(tonumber(m.api.get('iFix.AutoSmite.Enabled.v1',0))or 0)~=0
if not execute and not smite then
m.autoMemoryPause=false;return
end
local life=m.lifecycle
if suspended or m.retired or m.autoMemoryPause or (life and (life.paused or life.quitting or life.disposed)) then
return
end
if not m.license.allow() then
return
end
local ok,battle=pcall(m.api.battle)
local now=clock()
if ok and battle and now then
P.SetFloat(LEASE,now+0.75)end
end
local function pulse()
local now=clock()
if not now then
P.SetFloat(LEASE,0);return
end
if now<due and now>=due-0.25 then
return
end due=now+0.25;publish()
end
local set=m.menu.set
function m.menu.set(feature,value,...)
local result=set(feature,value,...)
if result==nil and (feature=='execute'or feature=='smite')then
due=0;publish()
end
return result
end
local tick=m.tick
function m.tick(...) pulse()
return tick(...)
end
if m.keyUi then
local ui=m.keyUi.pulse
function m.keyUi.pulse(...) pulse()
return ui(...)
end
end
local notify=m.lifecycle.notify
function m.lifecycle.notify(event,...)
if event=='low-memory'then
m.autoMemoryPause=true;P.SetFloat(LEASE,0)
elseif event=='pause'or event=='quit'then
suspended=true;P.SetFloat(LEASE,0)
elseif event=='resume'then
suspended=false;due=0
end
return notify(event,...)
end
local dispose=m.lifecycle.dispose
function m.lifecycle.dispose(...) suspended=true;P.SetFloat(LEASE,0)
return dispose(...)
end
local command=m.menuCommand
function m.menuCommand(text,...)
local result=command(text,...)
if text=='/menu status'then
return result..'\nAUTO R6A3: Trung tri + Boc pha / once per frame'..(m.autoMemoryPause and ' / memory pause'or '')
end
return result
end
end  do
local U=CS.UnityEngine
local P=U.PlayerPrefs
local q=m.menu
local ZOOM='__ifxChatCameraV1'
local LEASE='vitvang.CameraR6C1.Lease'
local lastAllowed=false
local nextPulse=0 m.cameraBuild='R6C2' m.cameraSuspended=false   P.SetFloat(LEASE,0)
local function clock()
local now=tonumber(U.Time.realtimeSinceStartup)
if now and now==now and now>=0 and now<math.huge then
return now
end
end
local function publish() P.SetFloat(LEASE,0)
local life=m.lifecycle
if m.retired or m.cameraSuspended or (life and (life.paused or life.quitting or life.disposed)) then
return false
end
if not m.license.allow() or q.zoom()<=1.01 then
return false
end
local ok,running=pcall(m.api.battle)
local now=clock()
if not ok or not running or not now then
return false
end P.SetFloat(LEASE,now+0.75)
return true
end
function q.applyCamera() lastAllowed=publish()
local ok,ready=pcall(q.api.refreshCamera) q.cameraPending=not (ok and ready~=false) q.cameraError=not ok and tostring(ready):sub(1,140) or nil
end
function q.pollCamera()
if not q.cameraPending or m.retired then
return
end
local now=clock()
if not now then
return
end
local due=q.nextCameraRefresh or 0
if now<due and now>=due-1 then
return
end q.nextCameraRefresh=now+1 q.applyCamera()
end q.cameraPending=true;q.nextCameraRefresh=0
local function pulse()
local now=clock()
if not now then
P.SetFloat(LEASE,0);return
end
if now<nextPulse and now>=nextPulse-0.25 then
return
end nextPulse=now+0.25
local allowed=publish()
if allowed~=lastAllowed then
lastAllowed=allowed;q.cameraPending=true;q.nextCameraRefresh=0
end q.pollCamera()
end
local tick=m.tick
function m.tick(...) pulse()
return tick(...)
end
if m.keyUi then
local uiPulse=m.keyUi.pulse
function m.keyUi.pulse(...) pulse()
return uiPulse(...)
end
end
local notify=m.lifecycle.notify
function m.lifecycle.notify(event,...)
if event=='pause' or event=='quit' then
m.cameraSuspended=true;P.SetFloat(LEASE,0) q.cameraPending=true;q.nextCameraRefresh=0;nextPulse=0
elseif event=='resume' then
m.cameraSuspended=false;q.cameraPending=true;q.nextCameraRefresh=0;nextPulse=0
end
return notify(event,...)
end
local dispose=m.lifecycle.dispose
function m.lifecycle.dispose(...) m.cameraSuspended=true;P.SetFloat(LEASE,0) pcall(q.api.refreshCamera)
return dispose(...)
end
local command=m.menuCommand
function m.menuCommand(text,...)
local result=command(text,...)
if text=='/menu status' then
return result..string.format('\nCAM R6C2: %.1fx / %s',q.zoom(),lastAllowed and 'active' or 'native').. (q.cameraError and (' / '..q.cameraError) or '')
end
return result
end
end m.espBuild='R6E1'  do
local r={busy=false,nextObserve=0,nextExport=0,errors=0} m.reportBuild='R6T1';m.reportScheduler=r
local function due(now,deadline,interval)
return now>=deadline or now<deadline-interval
end
function r.pulse()
local life=m.lifecycle
if r.busy or m.retired or (life and (life.paused or life.quitting or life.disposed)) then
return
end
local now=tonumber(m.api.clock and m.api.clock() or m.api.now())
if not now or now~=now or now<0 or now==math.huge then
return
end r.busy=true
local ok,err=pcall(function()
if not m.license.allow() then
return
end
local e=m.exportImage
if e and e.batch and e.batch.active and due(now,r.nextExport,0.25) then
r.nextExport=now+0.25;e.pulse()
end
if not due(now,r.nextObserve,0.25) then
return
end r.nextObserve=now+0.25
if not m.refresh() or not m.enabled then
return
end     m.queryPulse()
local battle=m.api.battle()
if m.wasBattle and not battle then
m.nextMailScan=0
end m.wasBattle=battle
if now>=(m.nextMailScan or 0) then
local mailOK,mailError=pcall(function() m.mailReady=m.installMail() m.nextMailScan=now+(m.scan('poll') and 5 or 1)
end)
if not mailOK then
m.nextMailScan=now+2;m.mailReady=false;m.error=tostring(mailError):sub(1,200)
end
end m.notify()
end) r.busy=false
if not ok then
r.errors=math.min(r.errors+1,1000000);m.error=tostring(err):sub(1,200)
end
end
local tick=m.tick
function m.tick(...)
local result=tick(...);r.pulse();return result
end
if m.keyUi then
local pulse=m.keyUi.pulse
function m.keyUi.pulse(...)
local result=pulse(...);r.pulse();return result
end
end
local command=m.menuCommand
function m.menuCommand(text,...)
local result=command(text,...)
if text=='/menu status' then
return result..'\nCHECK TO R6T1: 4Hz / CSV TXT PNG'
end
return result
end
end  do
local p={rows={},status='Chờ màn hình ban/pick.'} m.profile=p;m.profileBuild='R6P1'
local KEY='vitduck.Profile.Enabled.R24'
local function positiveInt(v) v=tonumber(v)
return v and v==v and v>0 and v<=2147483647 and v==math.floor(v)
end
local function uid(member)
local value=tostring(member.ullUid)
if value:match('^%d+$') and value~='0' then
return value
end
end
function p.enabled()
return not m.retired and m.license.allow() and m.api.get(KEY,1)==1
end p.api={ selection=function()
local system=N.CHeroSelectBaseSystem.instance
if system and system.m_isInHeroSelectState then
return system
end
end, member=function(system,camp,pos)
local enum=CS.CSProtocol.COM_PLAYERCAMP
local team=camp==1 and enum.COM_PLAYERCAMP_1 or enum.COM_PLAYERCAMP_2
return system:GetMemberInfoByPosOfCamp(team,pos)
end, open=function(member)
local system=CS.Assets.Scripts.GameSystem.UISys.CPlayerInfoSystems
if not system then
return false
end   system:ShowPlayerDetailInfo(member.ullUid,member.iLogicWorldID,0,0,0)
return true
end, name=function(member)
for _,key in ipairs({'playerName','strPlayerName','Name','name','strName'}) do
local ok,value=pcall(function()return member[key]end)
if ok and value~=nil and tostring(value)~='' then
return clean(value):gsub('<[^>]*>',''):sub(1,60)
end
end
end, }
local function valid(member)
return member and tonumber(member.RoomMemberType)==1 and tonumber(member.mirrorID)==0 and uid(member) and positiveInt(member.iLogicWorldID)
end
local function roster()
local system=p.api.selection()
if not system then
return nil,'Chỉ xem danh sách trong màn hình ban/pick.'
end
local account=m.api.account()
local own=account and account:match('^(%d+)_')
if not own then
return nil,'Chờ dữ liệu tài khoản của bạn.'
end
local camps={{},{}};local ownCamp;local seen={}
for camp=1,2 do
for pos=0,5 do
local ok,member=pcall(p.api.member,system,camp,pos)
if ok and valid(member) then
local id=uid(member);local identity=id..'_'..tostring(member.iLogicWorldID)
if id==own then
ownCamp=camp
end
if not seen[identity] and #camps[camp]<5 then
seen[identity]=true camps[camp][#camps[camp]+1]={camp=camp,pos=pos,id=id,self=id==own,member=member}
end
end
end
end
if not ownCamp then
return nil,'Chưa xác định được đội của bạn trong danh sách hiện tại.'
end
return {camps=camps,own=ownCamp,account=account}
end
function p.snapshot() p.rows={}
if not p.enabled() then
p.status='Bật Hồ sơ hai đội và dùng key hợp lệ.';return p.rows
end
local ok,data,message=pcall(roster)
if not ok or not data then
p.status=ok and message or 'Chưa đọc được danh sách chọn tướng.';return p.rows
end
for _,camp in ipairs({data.own,3-data.own}) do
for _,row in ipairs(data.camps[camp]) do
local team=camp==data.own and 'Đội mình' or 'Đội địch'
local name=p.api.name(row.member) or ('Ô '..tostring(row.pos+1)..' · UID '..row.id) p.rows[#p.rows+1]={camp=row.camp,pos=row.pos,id=row.id,account=data.account, text=team..' · '..name..(row.self and ' (bạn)' or ''),self=row.self}
end
end p.status='Chạm người chơi để mở hồ sơ. Chỉ hiện danh tính game đã cung cấp.'
return p.rows
end
function p.open(camp,pos,account,expected)
if not p.enabled() then
return 'Cần bật Hồ sơ hai đội và key hợp lệ.'
end
if account~=m.api.account() then
return 'Tài khoản đã đổi; mở lại danh sách.'
end
local ok,result=pcall(function()
local data,message=roster()
if not data then
return message
end
for _,row in ipairs(data.camps[camp]or {}) do
if row.pos==pos then
if row.id~=expected then
return 'Người chơi ở vị trí này đã đổi; làm mới danh sách.'
end
if p.api.open(row.member)~=false then
return ''
end
return 'Game chưa mở được hồ sơ người chơi này.'
end
end
return 'Vị trí chưa có người chơi hợp lệ hoặc danh tính còn ẩn.'
end)
return ok and result or 'Chưa mở được hồ sơ; hãy thử lại sau.'
end
local command=m.menuCommand
function m.menuCommand(text,...)
local result=command(text,...)
if text=='/menu status' then
return result..'\nPROFILE R6P1: hai doi / ban-pick'
end
return result
end
end  do
local r={busy=false,nextPulse=0,errors=0} m.rankBuild='R6R1';m.rankScheduler=r
function r.pulse()
local life=m.lifecycle
if r.busy or m.retired or (life and (life.paused or life.quitting or life.disposed)) then
return
end
local now=tonumber(m.api.clock and m.api.clock() or m.api.now())
if not now or now~=now or now<0 or now==math.huge then
return
end
if now<r.nextPulse and now>=r.nextPulse-0.25 then
return
end r.nextPulse=now+0.25;r.busy=true
local ok=pcall(function()if m.license.allow()then
m.rankTick()end
end) r.busy=false
if not ok then
r.errors=math.min(r.errors+1,1000000)end
end
local tick=m.tick
function m.tick(...)
local result=tick(...);r.pulse();return result
end
if m.keyUi then
local pulse=m.keyUi.pulse
function m.keyUi.pulse(...)
local result=pulse(...);r.pulse();return result
end
end
local command=m.menuCommand
function m.menuCommand(text,...)
local result=command(text,...)
if text=='/menu status' then
return result..'\nRANK R6R1: original rank observer'
end
return result
end
end   do
local d={account=nil,records=nil,latest={},counts={}} m.serverDetails=d;m.serverDetailsBuild='R6S1'
local function value(v)return tostring(v or ''):gsub('[\t\r\n]',' ')end
local function split(text,separator)
local values={}
for field in (text..separator):gmatch('(.-)'..separator)do
values[#values+1]=field
end
return values
end
local function code(text)
return (text or ''):match('%((%-?%d+)%)$') or (text or ''):match('^%-?%d+$') or ''
end
local function fingerprint(fields)
local parts={};for i=2,16 do
parts[#parts+1]=fields[i]or ''end
return table.concat(parts,'\t')
end
local function apply(record,snapshot)
if not record or not snapshot then
return
end record.warn=snapshot.fields[9]~='' and snapshot.fields[9]or 'Máy chủ chưa cung cấp trạng thái'
if snapshot.fields[14]~=''then
record.reason=snapshot.fields[14]end
end
local function parse(line)
local parts=split(line,'\t')
if #parts~=19 or parts[1]~='S1' then
return
end
local received=tonumber(parts[3])
if not received or received~=received or received<0 or received==math.huge then
return
end
local fields={};for i=1,16 do
fields[i]=parts[i+3]end
return {id=parts[2],received=received,fields=fields,fingerprint=fingerprint(fields)}
end
function d.load()
if d.account==m.account and d.records==m.records then
return
end
local path=m.dir..'/server_details_R6S1.tsv'
local contents=m.api.read(path)
local latest,counts={},{}
for line in contents:gmatch('([^\n]+)\n')do
local snapshot=parse(line)
if snapshot then
local id=snapshot.id;counts[id]=(counts[id]or 0)+1 snapshot.revision=counts[id];latest[id]=snapshot
end
end d.account=m.account;d.records=m.records;d.path=path;d.latest=latest;d.counts=counts
for _,record in ipairs(m.records)do
apply(record,d.latest[record.id])end
end
function d.capture(id,fields,received,record)
if fields[1]=='I'then
return false
end
local cleanFields={};for i=1,16 do
cleanFields[i]=value(fields[i])end
local signature=fingerprint(cleanFields);local old=d.latest[id]
if old and old.fingerprint==signature then
apply(record,old);return false
end
local parts={'S1',id,tostring(received)}
for i=1,16 do
parts[#parts+1]=cleanFields[i]end   m.api.append(d.path,table.concat(parts,'\t')..'\n')
local revision=(d.counts[id]or 0)+1
local snapshot={id=id,received=received,fields=cleanFields,fingerprint=signature,revision=revision} d.counts[id]=revision;d.latest[id]=snapshot
if not record then
for i=#m.records,1,-1 do
if m.records[i].id==id then
record=m.records[i];break
end
end
end apply(record,snapshot);return true
end
local refresh=m.refresh
function m.refresh(...)
local ready=refresh(...)
if ready then
d.load()else d.account=nil;d.records=nil;d.latest={};d.counts={}end
return ready
end
function d.lastRecord()
for i=#m.records,1,-1 do
if m.records[i].source=='server_history'then
return m.records[i]end
end
end
local list,bounds=m.list,m.bounds
function m.list(period,now)
if period=='last'then
local record=d.lastRecord();return record and {record}or {}end
return list(period,now)
end
function m.bounds(period,now)
if period=='last'then
local record=d.lastRecord();return record and record.event or now,now
end
return bounds(period,now)
end
local function given(v)
return v and v~='' and v or 'Không được cung cấp / chưa lưu ở bản cũ'
end
function d.describe(record)
local snapshot=d.latest[record.id]
if not snapshot then
return 'Chi tiết phản hồi: bản ghi cũ chưa lưu các trường bổ sung; không suy ra giá trị 0.'
end
local f=snapshot.fields
return table.concat({ 'Trạng thái bản ghi server: '..given(f[9])..' | mã: '..given(code(f[9])), 'Mã phản hồi truy vấn (ResultInfo): '..given(f[15]), 'Thời điểm bắt đầu trận Unix: '..given(f[5]), 'Mã lý do gốc: '..given(f[6]), 'DelCreditValue: '..given(f[7])..' | DelBehaviorValue: '..given(f[8]), 'BeComplaintCheatCount (lớn nhất): '..given(f[10])..' | LeftCreditValue: '..given(f[11]), 'PassiveEmailWarnCnt: '..given(f[12])..' | ChgCreditType: '..given(f[13]), 'ComplainTypeValueList (index:count,type): '..given(f[16]), 'Cập nhật nội dung phản hồi: '..m.formatTime(snapshot.received)..' | phiên bản: '..tostring(snapshot.revision), },'\n')
end
local EXTRA_HEADERS={'Mã lý do gốc','DelCreditValue','DelBehaviorValue','BeComplaintCheatCount_max', 'LeftCreditValue','PassiveEmailWarnCnt','ChgCreditType','ResultInfo_ResultId','Cập nhật phản hồi +07', 'Phiên bản phản hồi','ComplainTypeValueList_index_count_type','Các trường phản hồi đã đọc'}
function d.csvHeader()
local parts={};for _,header in ipairs(EXTRA_HEADERS)do
parts[#parts+1]=csv(header)end
return ','..table.concat(parts,',')
end
function d.csv(record)
local snapshot=d.latest[record.id];local parts={}
if snapshot then
local f=snapshot.fields parts={f[6],f[7],f[8],f[10],f[11],f[12],f[13],f[15],m.formatTime(snapshot.received), tostring(snapshot.revision),f[16],table.concat(f,'|')}
else
for i=1,#EXTRA_HEADERS do
parts[i]=''end
end
for i,v in ipairs(parts)do
parts[i]=csv(v)end
return ','..table.concat(parts,',')
end
local lastReport=m.lastReport
function m.lastReport(...)
if m.refresh()then
for i=#m.records,1,-1 do
local record=m.records[i]
if record.source=='server_history'then
return lastReport(...)..'\n'..d.describe(record)..'\nTruy vấn hiện tại: '..(m.queryStatus or 'Chưa có phản hồi')
end
end
end
return lastReport(...)
end
function d.exportHistory(period,now,path)
local begin,finish=m.bounds(period,now)
local lines={'\239\187\191'..table.concat({csv('Mã bản ghi'),csv('Nhận phản hồi +07'),csv('Unix nhận phản hồi'), csv('Loại'),csv('UID người gửi'),csv('UID bị tố cáo'),csv('UID tài khoản'),csv('Unix bắt đầu trận'), csv('Mã lý do gốc'),csv('DelCreditValue'),csv('DelBehaviorValue'),csv('Result'),csv('BeComplaintCheatCount_max'), csv('LeftCreditValue'),csv('PassiveEmailWarnCnt'),csv('ChgCreditType'),csv('Lý do hiển thị'), csv('ResultInfo_ResultId'),csv('ComplainTypeValueList_index_count_type')},',')}
for line in m.api.read(d.path):gmatch('([^\n]+)\n')do
local snapshot=parse(line)
local latest=period=='last'and d.lastRecord()or nil
if snapshot and m.seen[snapshot.id]and snapshot.received>=begin and snapshot.received<=finish and (period~='last'or (latest and snapshot.id==latest.id))then
local parts={csv(snapshot.id),csv(m.formatTime(snapshot.received)),csv(snapshot.received)}
for i=1,16 do
parts[#parts+1]=csv(snapshot.fields[i])end lines[#lines+1]=table.concat(parts,',')
end
end
local text=table.concat(lines,'\r\n')..'\r\n';writeVerified(path,text) pcall(writeVerified,m.dir..'/latest_'..period..'_server_history.csv',text) pcall(writeVerified,exportRoot()..'/CheckTo_'..period..'_server_history.csv',text)
return path
end
local export=m.export
function m.export(period,...)
if period=='last'and m.license.allow()and m.refresh()and not d.lastRecord()then
return 'Chưa có bản ghi tố cáo từ server để xuất riêng.'
end
local before=m.lastShareExport;local result=export(period,...)
if m.lastShareExport and m.lastShareExport~=before then
local path=m.lastShareExport:gsub('%.txt$','_server_history.csv')
local ok,history=pcall(d.exportHistory,period,tonumber(m.api.now()),path)
if ok then
m.lastServerHistory=history;return result..'\nLịch sử phản hồi server: '..history
end
return result..'\nChưa ghi được CSV lịch sử phản hồi: '..value(history)
end
return result
end
end   do
local U=CS.UnityEngine;local P=U.PlayerPrefs
local LEASE='vitvang.FullR6F1.NativeLease'
local r={busy=false,nextPulse=0,nextCosmetic=0,nextMini=0,memoryPause=false,errors=0} m.fullBuild='R6F1';m.fullScheduler=r P.SetFloat(LEASE,0) P.SetInt('vitvang.UltiPortrait.R43U2.Active',0) P.SetFloat('vitvang.UltiPortrait.R43U2.Lease',0)
local function clock()
local now=tonumber(m.api.clock and m.api.clock()or m.api.now())
return now and now==now and now>=0 and now<math.huge and now or nil
end
local function due(now,deadline,interval)return now>=deadline or now<deadline-interval
end
local originalEquipTick=m.quickEquip.tick
local equipmentDue=0
function m.quickEquip.tick(...)
if r.memoryPause or m.retired or not m.license.allow()then
return
end
local now=tonumber(m.quickEquip.api.clock())
if not now or now~=now or now<0 or now==math.huge or not due(now,equipmentDue,0.05)then
return
end equipmentDue=now+0.05
return originalEquipTick(...)
end
function r.cosmetics()
local life=m.lifecycle
if m.retired or (life and (life.paused or life.quitting or life.disposed))then
return
end
local now=clock();if not now or not due(now,r.nextCosmetic,0.25)then
return
end r.nextCosmetic=now+0.25;P.SetFloat(LEASE,0)
if r.memoryPause or not m.license.allow()then
return
end
local realtime=tonumber(U.Time.realtimeSinceStartup)
if realtime and realtime==realtime and realtime>=0 and realtime<math.huge then
P.SetFloat(LEASE,realtime+0.75)end
if P.GetInt('vitduck.FullSkin.Enabled.R28',0)==1 or m.skinEffects.account then
m.skinEffects.pulse()end
end
function r.pulse()
local life=m.lifecycle
if r.busy or m.retired or (life and (life.paused or life.quitting or life.disposed))then
return
end
local now=clock();if not now or not due(now,r.nextPulse,0.25)then
return
end r.nextPulse=now+0.25;r.busy=true
local ok=pcall(function() r.cosmetics()
if not m.license.allow()then
return
end
if r.memoryPause then
return
end
if due(now,r.nextMini,0.5)then
r.nextMini=now+0.5;m.minimap.enabled();m.minimap.pulse()
end m.lifecycle.pulse()
end) r.busy=false
if not ok then
r.errors=math.min(r.errors+1,1000000)end
end
local set=m.menu.set
function m.menu.set(name,value,...)
if name=='ultimate'then
return 'Mục ulti / bổ trợ địch đã được loại bỏ.'end
local result=set(name,value,...)
if result==nil and (name=='fullskin'or name=='equip'or name=='minimap')then
r.memoryPause=false;r.nextPulse=0;r.nextCosmetic=0;r.nextMini=0;equipmentDue=0
end
return result
end
local tick=m.tick
function m.tick(...)
local result=tick(...);r.pulse();return result
end
if m.keyUi then
local pulse=m.keyUi.pulse
function m.keyUi.pulse(...)
local result=pulse(...);local ok=pcall(r.cosmetics)
if not ok then
r.errors=math.min(r.errors+1,1000000)end
return result
end
end
local notify=m.lifecycle.notify
function m.lifecycle.notify(event,...)
if event=='low-memory'or event=='pause'or event=='quit'then
P.SetFloat(LEASE,0);pcall(m.skinEffects.cleanup)
if event=='low-memory'then
r.memoryPause=true
end
elseif event=='resume'then
r.nextPulse=0;r.nextMini=0
end
return notify(event,...)
end
local command=m.menuCommand
function m.menuCommand(text,...)
local result=command(text,...)
if text=='/menu status'then
return result..'\nFULL R6F1: ESP roster 4Hz / Auto frame / Doi do 4Hz / Minimap 2Hz'..(r.memoryPause and ' / memory pause'or '')
end
return result
end
end m.espSmoothBuild='R6E5'
local oldEspStatus=m.menuCommand
function m.menuCommand(text,...)local result=oldEspStatus(text,...);if text=='/menu status'then
return result..'\nESP R6E6: toa do game / <=15Hz / no prediction'end;return result
end  do
local h={} m.reportLanguage=h;m.reportLanguageBuild='R6S2'
local d=m.serverDetails
local missing='Máy chủ không cung cấp'
local reasons={ [1]='Rớt mạng hoặc treo máy, không điều khiển tướng', [2]='Cố ý để đối phương hạ gục', [3]='Cố ý không tham gia giao tranh tổng', [4]='Chửi bới, lăng mạ người chơi', [5]='Buff bẩn hoặc dàn xếp kết quả trận', [6]='Sử dụng công cụ gian lận', [7]='Rớt mạng hoặc treo máy, không điều khiển tướng', [14]='Chửi bới, lăng mạ người chơi', [19]='Chiếm vị trí đã được người khác chọn trước', [30]='Cố ý mua trang bị không phù hợp để phá trận', [31]='Nội dung do người chơi tạo vi phạm quy định', }
local aliases={guaji=1,song=2,xiaoji=3,maren=4,yanyuan=5,gua=6,hangup=7, abuses=14,notselectaspreselect=19,messequip=30,ugcillegal=31}
local statuses={ [0]='Máy chủ báo xử lý tố cáo thành công. Cần xem số điểm bị trừ bên dưới để biết bản ghi có ghi nhận trừ điểm hay không.', [93650]='Máy chủ báo tố cáo không thành công; mã này chưa cho biết nguyên nhân cụ thể.', [93651]='Máy chủ báo đã chạm giới hạn số lần tố cáo.', [93652]='Máy chủ báo tố cáo quá thời hạn; chưa cung cấp chi tiết thời hạn.', [93653]='Máy chủ báo không thỏa điều kiện trong trận; chưa cung cấp chi tiết.', [93654]='Máy chủ áp dụng cơ chế bảo vệ người chơi mới.', [93703]='Máy chủ đã đánh dấu tố cáo không thành công; chưa cung cấp lý do cụ thể.', }
local function plain(v)return tostring(v or ''):gsub('<[^>]*>',''):gsub('[\r\n\t]',' ')end
local function given(v)return v~=nil and tostring(v)~='' and plain(v)or missing
end
local function split(v,sep)local out={};for s in (tostring(v or '')..sep):gmatch('(.-)'..sep)do
out[#out+1]=s
end;return out
end
local function code(v)return tonumber(tostring(v or ''):match('%((%-?%d+)%)$')or tostring(v or ''):match('^%-?%d+$'))end
local function reason(id)return reasons[id]or ('Loại tố cáo '..tostring(id)..': game chưa cung cấp diễn giải')end
function h.reasons(raw,fallback)
local out,seen={},{}
local function add(id)id=tonumber(id);if id and id>0 and not seen[id]then
seen[id]=true;out[#out+1]=reason(id)end
end
for id in tostring(raw or ''):gmatch('%((%d+)%)')do
add(id)end
if #out==0 then
for part in tostring(raw or ''):gmatch('[^,;]+')do
local token=part:match('^%s*(.-)%s*$');local id=tonumber(token)or aliases[token:lower()]
if id then
add(id)end
end
end
if #out==0 then
for id in tostring(fallback or ''):gmatch('%((%d+)%)')do
add(id)end
if #out==0 then
for part in tostring(fallback or ''):gmatch('[^,;]+')do
local token=part:match('^%s*(.-)%s*$');local id=aliases[token:lower()]
if id then
add(id)end
end
end
end
if #out>0 then
return table.concat(out,'; ')end
local text=plain(fallback)
local unknown=text:match('^Mã lý do (%d+)$')
if unknown then
return reason(tonumber(unknown))end
if text~='' and text~='None'and not text:match('^Mã lý do %d+$')then
local id=aliases[text:lower()];if id then
return reason(id)end
return text
end
return 'Máy chủ chưa cung cấp nội dung tố cáo cụ thể'
end
function h.status(v)
local id=code(v)
if id and statuses[id]then
return statuses[id]..' (Mã '..tostring(id)..')'end
if id then
return 'Máy chủ trả trạng thái '..tostring(id)..' nhưng game chưa có diễn giải; chưa xác định được kết quả xử lý.'end
return 'Máy chủ chưa cung cấp kết quả xử lý tố cáo.'
end
function h.queryResult(v)
local id=tonumber(v)
if id==0 then
return 'Tải lịch sử thành công'end
if not id then
return 'Chưa có mã phản hồi tải lịch sử'end
return 'Không tải được lịch sử: máy chủ trả mã '..tostring(id)..'; chưa có diễn giải cụ thể. Đây là lỗi truy vấn, không phải kết luận vi phạm.'
end
function h.query(v)
local text=plain(v)
local id=text:match('Máy chủ trả lỗi (%d+)')or text:match('rs(%d+)')
if id then
return h.queryResult(id)end
if text:find('send_rejected',1,true)then
return 'Game chưa chấp nhận gửi truy vấn lịch sử; sẽ thử lại khi đủ điều kiện.'end
if text:find('doc:',1,true)then
return 'Chưa đọc được nội dung phản hồi lịch sử từ game.'end
return text~=''and text or 'Chưa có phản hồi tải lịch sử'
end
function h.recordReason(r)
local s=d.latest[r.id]
return h.reasons(s and s.fields[6],s and s.fields[14]or r.reason)
end
function h.timeBasis(v)
if v=='server_game_start_time'then
return 'Thời điểm bắt đầu trận từ máy chủ'end
if v=='server_mail_time'then
return 'Thời điểm gửi thư từ máy chủ'end
return 'Thời điểm nhận bản ghi lần đầu'
end
function h.attribution(r)
local name=plain((r.subject or ''):match('^Bản ghi tố cáo từ (.*) | trận ')or '')
local uid=tostring(r.seq or '')
if not uid:match('^%d+$')or uid=='0'then
uid=''end
return name~=''and name or 'Máy chủ chưa cung cấp tên',uid,h.recordReason(r),h.status(r.warn),tostring(code(r.warn)or '')
end
local originalDetails=m.reportDetails
function m.reportDetails(r)
if not r or r.source~='server_history'then
return originalDetails(r)end
local name,uid,why=h.attribution(r)
return 'Người gửi tố cáo: '..name..' (UID '..(uid~=''and uid or missing)..')\nNội dung người chơi tố cáo: '..why
end
local function gameTime(r)
local s=d.latest[r.id]
return tonumber(s and s.fields[5])or tonumber(r.desk)or r.event or 0
end
function d.lastRecord()
local latest
for _,r in ipairs(m.records)do
if r.source=='server_history'and (not latest or gameTime(r)>gameTime(latest)or (gameTime(r)==gameTime(latest)and r.received>latest.received))then
latest=r
end
end
return latest
end
local function subtypes(raw)
local out={}
for _,part in ipairs(split(raw,';'))do
local index,count,kind=part:match('^(%d+):([^,]*),([^,]*)$')
if index then
out[#out+1]='Nhóm '..index..': '..(tonumber(kind)and reason(tonumber(kind))or missing)..'; bộ đếm '..given(count)end
end
return #out>0 and table.concat(out,' / ')or missing
end
function d.describe(r)
local s=d.latest[r.id]
if not s then
return 'Kết quả xử lý: '..h.status(r.warn)..'\nBản ghi cũ chưa lưu các trường chi tiết. Không xác định được mức trừ điểm từ dữ liệu cũ.'end
local f=s.fields
local lines={ 'Nội dung tố cáo: '..h.reasons(f[6],f[14]), 'Kết quả xử lý: '..h.status(f[9]), 'Điểm uy tín bị trừ: '..given(f[7])..' | Điểm hành vi bị trừ: '..given(f[8]), 'Điểm uy tín còn lại: '..given(f[11]), 'Số lần cảnh báo qua thư: '..given(f[12]), 'Bộ đếm tố cáo gian lận lớn nhất game gửi: '..given(f[10])..' (không phải tổng số tố cáo toàn server)', 'Loại thay đổi điểm: '..(code(f[13])and reason(code(f[13]))or missing), 'Chi tiết bộ đếm theo nhóm: '..subtypes(f[16]), 'Kết quả tải lịch sử: '..h.queryResult(f[15]), }
local start=tonumber(f[5]);if start and start>0 then
lines[#lines+1]='Trận bắt đầu: '..m.formatTime(start)end
if f[7]=='0'and f[8]=='0'then
lines[#lines+1]='Bản ghi này không ghi nhận trừ điểm uy tín hoặc điểm hành vi.'end lines[#lines+1]='Nội dung trên là điều người chơi đã tố cáo; không tự chứng minh tài khoản có hành vi đó.' lines[#lines+1]='Nhận cập nhật: '..m.formatTime(s.received)..' | Lần cập nhật: '..tostring(s.revision)
return table.concat(lines,'\n')
end
function m.lastReport()
if not m.refresh()then
return 'Hãy đăng nhập để xem lịch sử tố cáo.'end
local r=d.lastRecord()
if not r then
return 'Chưa nhận được bản ghi tố cáo nhắm vào tài khoản của bạn. '..h.query(m.queryStatus)end
return 'TỐ CÁO GẦN NHẤT THEO THỜI GIAN TRẬN\n'..m.reportDetails(r)..'\n'..d.describe(r)..'\nTải lịch sử: '..h.query(m.queryStatus)
end
local list,bounds=m.list,m.bounds
function m.list(period,now)
if period~='all'then
return list(period,now)end
local rows={}
for _,r in ipairs(m.records)do
if r.source=='server_history'then
rows[#rows+1]=r
end
end table.sort(rows,function(a,b)return gameTime(a)==gameTime(b)and a.id<b.id or gameTime(a)<gameTime(b)end)
return rows
end
function m.bounds(period,now)if period=='all'then
return 0,now
end;return bounds(period,now)end
local headers={'Nhóm nội dung tố cáo','Điểm uy tín bị trừ','Điểm hành vi bị trừ','Bộ đếm tố cáo gian lận lớn nhất', 'Điểm uy tín còn lại','Số cảnh báo qua thư','Loại thay đổi điểm','Kết quả tải lịch sử','Nhận cập nhật lúc','Lần cập nhật','Chi tiết bộ đếm theo nhóm'}
function d.csvHeader()local out={};for i,v in ipairs(headers)do
out[i]=csv(v)end;return ','..table.concat(out,',')end
function d.csv(r)
local s=d.latest[r.id];local values={}
if s then
local f=s.fields values={h.reasons(f[6],f[14]),given(f[7]),given(f[8]),given(f[10]),given(f[11]),given(f[12]), code(f[13])and reason(code(f[13]))or missing,h.queryResult(f[15]),m.formatTime(s.received),tostring(s.revision),subtypes(f[16])}
else
for i=1,#headers do
values[i]='Bản ghi cũ chưa lưu trường này'end
end
for i,v in ipairs(values)do
values[i]=csv(v)end
return ','..table.concat(values,',')
end
function d.exportHistory(period,now,path)
local begin,finish=m.bounds(period,now)
local labels={'Mã bản ghi','Nhận phản hồi lúc','Thời điểm nhận phản hồi (Unix)','Loại bản ghi','UID người gửi tố cáo','UID bị tố cáo', 'UID tài khoản','Trận bắt đầu (Unix)','Nội dung tố cáo','Điểm uy tín bị trừ','Điểm hành vi bị trừ','Kết quả xử lý', 'Bộ đếm tố cáo gian lận lớn nhất','Điểm uy tín còn lại','Số cảnh báo qua thư','Loại thay đổi điểm','Nội dung hiển thị','Kết quả tải lịch sử','Chi tiết bộ đếm theo nhóm'}
local first={};for i,v in ipairs(labels)do
first[i]=csv(v)end
local lines={'\239\187\191'..table.concat(first,',')}
local latest=period=='last'and d.lastRecord()or nil
for line in m.api.read(d.path):gmatch('([^\n]+)\n')do
local parts=split(line,'\t');local received=tonumber(parts[3])
if #parts==19 and parts[1]=='S1'and received and received>=begin and received<=finish and m.seen[parts[2]]and (period~='last'or (latest and latest.id==parts[2]))then
local f={};for i=1,16 do
f[i]=parts[i+3]end
local values={parts[2],m.formatTime(received),received,f[1]=='B'and 'Lịch sử nhận từ máy chủ'or 'Cập nhật từ máy chủ', f[2],f[3],f[4],f[5],h.reasons(f[6],f[14]),given(f[7]),given(f[8]),(h.rawStatus(f[9])),given(f[10]),given(f[11]),given(f[12]), code(f[13])and reason(code(f[13]))or missing,h.reasons(f[6],f[14]),h.queryResult(f[15]),subtypes(f[16])}
for i,v in ipairs(values)do
values[i]=csv(v)end lines[#lines+1]=table.concat(values,',')
end
end
local text=table.concat(lines,'\r\n')..'\r\n';writeVerified(path,text) pcall(writeVerified,m.dir..'/latest_'..period..'_server_history.csv',text) pcall(writeVerified,exportRoot()..'/CheckTo_'..period..'_server_history.csv',text)
return path
end
local command=m.command
function m.command(text,...)
if text=='/checkto all'or text=='/checkto export all'or text=='/checkto history'then
if not m.license.allow()then
return 'Cần key hợp lệ để xuất lịch sử tố cáo.'end
return m.export('all')
end
return command(text,...)
end
end   do
local U=CS.UnityEngine;local P=U.PlayerPrefs
local prefix='vitvang.MemoryR6M1.'
local groups={'Auto','ESP','Extras','Skin'}
local published={}
local g={active=false,stage=4,dirty=false,busy=false,disposed=false,paused=false, nextPulse=0,nextSample=0,warnings=0,burst=0,errors=0,gcLeft=0, stableSince=nil,lastMemory=nil,lastLua=nil,waitingLobby=false} m.memoryGuard=g;m.memoryGuardBuild='R6M2' g.api={ clock=function()return tonumber(U.Time.realtimeSinceStartup)end, account=function()return m.api.account()end, phase=function()return m.rank.api.phase()end, sample=function()
local ok,bytes=pcall(function()return tonumber(U.Profiling.Profiler.GetTotalAllocatedMemoryLong())end)
local luaOK,kib=pcall(collectgarbage,'count')
return ok and bytes and bytes>0 and bytes<math.huge and bytes/1048576 or nil, luaOK and tonumber(kib)or nil
end, collect=function()collectgarbage('step',32)end, }
local function finite(v)return type(v)=='number'and v==v and v>=0 and v<math.huge
end
local function attempt(fn,...)
if not fn then
return
end
local ok,result=pcall(fn,...)
if not ok then
g.errors=math.min(g.errors+1,1000000)end
return ok,result
end
local function now()local ok,value=pcall(g.api.clock);return ok and finite(value)and value or nil
end
local function phase()local ok,value=pcall(g.api.phase);return ok and value or 'unknown'end
local function allowed(group)
if m.processBudget and m.processBudget.critical and group~='Auto'then
return false
end
return not g.disposed and (not g.active or (group=='Auto'and g.stage>=1)or (group=='ESP'and g.stage>=2)or (group=='Extras'and g.stage>=3)or (group=='Skin'and g.stage>=4))
end
local function permissions()
for _,name in ipairs(groups)do
local value=allowed(name)and 1 or 0
if published[name]~=value then
P.SetInt(prefix..name..'Allowed',value);published[name]=value
end
end
if not allowed('Auto')then
P.SetFloat('vitvang.AutoR6A2.Lease',0);m.autoMemoryPause=true
end
if not allowed('ESP')then
P.SetFloat('vitvang.SlimR6.ESPLease',0);m.slimMemoryPause=true
end
if not allowed('Extras')then
P.SetFloat('vitvang.FullR6F1.NativeLease',0);m.fullScheduler.memoryPause=true
end
if not allowed('Skin')then
P.SetInt('vitvang.SkinEffects.C3S1.Active',0);P.SetFloat('vitvang.SkinEffects.C3S1.Lease',0) P.SetInt('vitvang.SkinEffects.C3S1.Transition.Active',0);P.SetFloat('vitvang.SkinEffects.C3S1.Transition.Lease',0)
end
end g.applyPermissions=permissions
local function dropLayout()
local e=m.exportImage;local b=e and e.batch
if not b or b.busy then
return
end
local dispose=b.dispose;b.dispose=nil;b.font=nil;b.measure=nil attempt(dispose)
if not b.active and not b.waiting then
b.pages=nil;b.imagePaths=nil;e.batch=nil
end
end
local function cleanup() g.dirty=false attempt(m.skinEffects.cleanup)
local w=m.minimap
if w and w.api then
attempt(w.api.publish,false,0);attempt(w.api.cleanup) w.active=false;w.activeSince=nil;w.nextPulse=0
end
local q=m.quickEquip
if q then
q.dropSnapshot();q.itemCache={}
end dropLayout();g.gcLeft=math.max(g.gcLeft,16)
end
local function restoreLauncher()
if not m.menu then
return
end
local ok,wanted=pcall(m.api.get,'vitduck.Menu.Launcher.R25',g.launcherWanted and 1 or 0) m.menu.launcherWanted=ok and wanted==1 or (not ok and g.launcherWanted)
end
local function restore(stage,t) g.stage=stage;g.changedAt=t;g.stableSince=t
if stage>=1 then
m.autoMemoryPause=false
end
if stage>=2 then
m.slimMemoryPause=false
end
if stage>=3 then
local f=m.fullScheduler;f.memoryPause=false;f.nextPulse=0;f.nextMini=0;f.nextCosmetic=0
local w=m.minimap
if w and w.api and w.api.readWanted then
local accountOK,account=pcall(g.api.account)
if accountOK and account then
local ok,wanted=pcall(w.api.readWanted,account)
if ok then
w.account=account;w.wanted=wanted and true or false;w.nextPulse=0
end
end
end restoreLauncher()
end
if stage>=4 then
g.active=false;g.waitingLobby=false
end permissions()
end
function g.warn()
if g.disposed or m.retired then
return
end
local t=now()
if not g.active then
g.account=nil;local ok,account=pcall(g.api.account);if ok then
g.account=account
end g.launcherWanted=m.menu and m.menu.launcherWanted or false
end g.burst=t and g.lastWarning and t>=g.lastWarning and t-g.lastWarning<=120 and g.burst+1 or 1 g.warnings=math.min(g.warnings+1,1000000) g.lastWarning=t;g.changedAt=t;g.stage=0;g.active=true;g.stableSince=nil g.warningMemory=g.lastMemory;g.warningLua=g.lastLua;g.nextSample=0;g.nextPulse=0     g.waitingLobby=true;g.lobbySince=nil
if not g.lastCleanup or not t or t<g.lastCleanup or t-g.lastCleanup>=5 then
g.dirty=true;g.lastCleanup=t
end permissions()
end
function g.pulse()
if g.disposed or m.retired or g.paused or g.busy then
return
end
local t=now();if not t then
return
end
if t<g.nextPulse and t>=g.nextPulse-0.25 then
return
end g.nextPulse=t+0.25;g.busy=true
local ok=pcall(function()   attempt(m.lifecycle.pulse)
if g.dirty then
cleanup()end
if g.gcLeft>0 then
g.gcLeft=g.gcLeft-1;attempt(g.api.collect)end
if t<g.nextSample and t>=g.nextSample-2 then
return
end g.nextSample=t+2
local sampleOK,used,lua=pcall(g.api.sample)
local valid=sampleOK and finite(used)and used>0 and finite(lua)
if not valid then
used=nil;lua=nil
end
local growing=valid and g.lastMemory and (used>g.lastMemory+8 or (g.lastLua and lua>g.lastLua+1024))
if growing or not valid then
g.stableSince=nil
else g.stableSince=g.stableSince or t
end g.lastMemory=used;g.lastLua=lua;g.lastSampleAt=t
if not g.active then
if g.lastWarning and t-g.lastWarning>300 then
g.burst=0
end
return
end permissions()
local life=m.lifecycle
if life and (life.paused or life.quitting or life.disposed)then
return
end
local accountOK,account=pcall(g.api.account)
if not accountOK or not account then
return
end
if account~=g.account then
g.account=account;g.stage=0;g.lastWarning=t;g.changedAt=t;g.stableSince=nil g.waitingLobby=true;g.lobbySince=nil;g.dirty=true;g.launcherWanted=m.menu and m.menu.launcherWanted or false permissions();return
end
if not m.license.allow()then
return
end
if not g.lastWarning or t<g.lastWarning then
g.lastWarning=t;g.stableSince=nil;return
end
local p=phase();local idle=p=='idle'
if not idle then
g.lobbySince=nil
if g.stage>0 then
g.stage=0;g.changedAt=t;g.stableSince=nil;permissions()
end
return
end
if not g.lobbySince or t<g.lobbySince then
g.lobbySince=t
end
if t-g.lobbySince<20 then
return
end
local quiet=t-g.lastWarning;local stable=g.stableSince and t-g.stableSince or 0
local dropped=valid and g.warningMemory and used<=g.warningMemory-math.max(16,g.warningMemory*.02)
local settled=valid and stable>=20 and quiet>=30 and (dropped or quiet>=90)
if not valid then
settled=idle and quiet>=90
end
if not settled or (g.changedAt and t-g.changedAt<10)then
return
end
if g.stage<3 then
restore(g.stage+1,t)
elseif idle then
restore(4,t)
else g.waitingSkinLobby=true
end
end) g.busy=false;if not ok then
g.errors=math.min(g.errors+1,1000000)end
end
local notify=m.lifecycle.notify
function m.lifecycle.notify(event,...)
if event=='low-memory'then
g.warn()
elseif event=='pause'then
g.paused=true
elseif event=='resume'then
g.paused=false;g.nextPulse=0;g.nextSample=0;g.stableSince=nil;g.lobbySince=nil
if g.active then
local t=now();g.changedAt=t;g.lastWarning=t
end
elseif event=='quit'then
g.disposed=true;permissions()end
return notify(event,...)
end
local dispose=m.lifecycle.dispose
function m.lifecycle.dispose(...) g.disposed=true;permissions()
return dispose(...)
end
local tick=m.tick
function m.tick(...) g.pulse()
return tick(...)
end
if m.keyUi then
local pulse=m.keyUi.pulse
function m.keyUi.pulse(...) g.pulse()
return pulse(...)
end
end
local skin=m.skinEffects.pulse
function m.skinEffects.pulse(...)
if not allowed('Skin')then
return
end
return skin(...)
end
local mini=m.minimap.pulse
function m.minimap.pulse(...)
if not allowed('Extras')then
return
end
return mini(...)
end
local reports=m.reportScheduler.pulse
function m.reportScheduler.pulse(...)
if not allowed('Extras')then
return
end
return reports(...)
end
local image=m.exportImage.pulse
function m.exportImage.pulse(...)
if not allowed('Extras')then
return
end
return image(...)
end
local set=m.menu.set
function m.menu.set(name,value,...)
local result=set(name,value,...)
if g.active or(m.processBudget and m.processBudget.critical)then
permissions()end
return result
end
local function status()
if not g.active then
return 'Bộ nhớ R6M2: đang hoạt động bình thường'end
local states={[0]='đã giảm tải, đang dọn và chờ ổn định',[1]='đã khôi phục Auto',[2]='đã khôi phục Auto và ESP',[3]='đã khôi phục tác vụ phụ; skin chờ về sảnh'}
return 'Bộ nhớ R6M2: '..(g.waitingLobby and 'đã giảm tải, chỉ phục hồi khi ổn định ở sảnh'or states[g.stage]).. ' | cảnh báo: '..tostring(g.warnings)..' | lỗi xử lý: '..tostring(g.errors)
end
local command=m.menuCommand
function m.menuCommand(text,...)
local result=command(text,...)
if text=='/menu status'then
return result..'\n'..status()end
return result
end g.status=status;g.allowed=allowed;permissions()
end  do
local p={nextSync=0,busy=false,errors=0} m.menuPrefs=p;m.menuPreferencesBuild='R6P2'
local q=m.menu
local LAUNCHER='vitduck.Menu.Launcher.R25'
local HIDDEN='vitvang.MenuPrefs.R6P2.UserHidden'
local PANEL='vitvang.MenuPrefs.R6P2.PanelWanted'
local function get(k,d)local ok,v=pcall(m.api.get,k,d);return ok and v or d
end
local function set(k,v)if get(k,-1)~=v then
m.api.set(k,v)end
end
if get(HIDDEN,-1)==-1 then
set(HIDDEN,get(LAUNCHER,-1)==0 and 1 or 0)end
if get(PANEL,-1)==-1 then
set(PANEL,1)end
function p.hidden()return get(HIDDEN,0)==1
end
function p.wantsPanel()return not p.hidden()and get(PANEL,1)==1
end set(LAUNCHER,p.hidden()and 0 or 1) q.launcherWanted=not p.hidden()
local open=m.menuCommand
local close=m.menuClose
function m.menuClose(...) set(PANEL,0)
return close(...)
end
function m.menuCommand(text,...)
if text=='/menu hide'then
set(HIDDEN,1);p.nextSync=0
elseif text=='/menu on'or (text=='/menu'and (not q.visible or not m.license.allow()))then
set(HIDDEN,0);set(PANEL,1);p.nextSync=0
end
return open(text,...)
end
function p.sync(force)
if p.busy or m.retired then
return
end
local now=tonumber(CS.UnityEngine.Time.realtimeSinceStartup)
if not now or now~=now or now<0 or now==math.huge then
return
end
local window=(p.failures or 0)>0 and 8 or .25
if not force and now<p.nextSync and now>=p.nextSync-window then
return
end p.nextSync=now+.25;p.busy=true
local ok=pcall(function()
if p.hidden()then
q.launcherWanted=false;return
end
local life=m.lifecycle
if life and (life.paused or life.quitting or life.disposed)then
return
end
local ready=life and life.uiReadyAt
if ready and now<ready and now>=ready-.25 then
return
end
local retry=q.uiRetryAt
if retry and now<retry and now>=retry-8 then
return
end
local memory=m.memoryGuard   q.launcherWanted=true
local account=m.api.account();if not account then
return
end
local phaseOK,phase=pcall(m.rank.api.phase)
if not phaseOK or phase=='loading'then
return
end
local root=q.root
local alive=root~=nil and not root:Equals(nil)
local authMismatch=(q.page=='license')~=not m.license.allow()
if p.wantsPanel()and (not alive or not q.visible or authMismatch or q.account~=account)then
local result=open('/menu on')
if result and result~=''then
p.lastError=tostring(result):sub(1,180);p.failures=math.min((p.failures or 0)+1,4) p.nextSync=now+math.min(8,2^(p.failures-1));q.uiRetryAt=p.nextSync
else p.lastError=nil;p.failures=0
end
end
end) p.busy=false
if not ok then
p.errors=math.min(p.errors+1,1000000);p.failures=math.min((p.failures or 0)+1,4) p.nextSync=now+math.min(8,2^(p.failures-1));q.uiRetryAt=p.nextSync
end
end
local menuTick=m.menuTick
function m.menuTick(...) p.sync()
return menuTick(...)
end
if m.keyUi then
local pulse=m.keyUi.pulse
function m.keyUi.pulse(...) p.sync()
return pulse(...)
end
end
local notify=m.lifecycle.notify
function m.lifecycle.notify(event,...)
if event=='resume'then
p.nextSync=0
end
return notify(event,...)
end
local command=m.menuCommand
function m.menuCommand(text,...)
local result=command(text,...)
if text=='/menu status'then
return result..'\nMENU R6P2: '..(p.hidden()and 'người dùng đã ẩn nút V'or (p.wantsPanel()and 'tự hiện bảng menu'or 'giữ nút V, bảng đã thu gọn'))
end
return result
end
end  do
local U=CS.UnityEngine
local KEY='vitvang.EnemySkills.R6U1.Enabled'
local q={build='R6U10',cards={},targets={},count=0,nextRoster=0,nextSample=0, nextCreate=0,retryAt=0,errors=0,busy=false,disposed=false,samples=0,frames=0, resolverDue=0,shown=0,waitReason='chờ bật chức năng'} m.enemySkills=q;m.enemySkillBuild=q.build
local names={'C1','C2','C3','BT'}
local function finite(v)return type(v)=='number'and v==v and v>-math.huge and v<math.huge
end
local members={};local memberCount=0
local function member(obj,name)
if obj==nil then
return nil
end
local ok,value=pcall(function()return obj[name]end)
if ok and value~=nil then
return value
end
local good,result=pcall(function()
local t=obj:GetType();local key=tostring(t.FullName)..':'..name
local info=members[key]
if info==nil then
local walk=t
for _=1,8 do
if walk==nil then
break
end
local field=walk:GetField(name,52)
if field~=nil then
info={field=field};break
end
local property=walk:GetProperty(name,52)
if property~=nil then
info={property=property};break
end walk=walk.BaseType
end
if memberCount>=32 then
members={};memberCount=0
end members[key]=info or false;memberCount=memberCount+1
end
if info and info.field then
return info.field:GetValue(obj)end
if info and info.property then
return info.property:GetValue(obj,nil)end
end)
if good then
return result
end
return nil
end
local function item(list,index)
local ok,value=pcall(function()return list[index]end)
if ok and value~=nil then
return true,value
end
local good,result=pcall(function()return list:get_Item(index)end)
if good then
return true,result
end
return ok,value
end
local function alive(o)return o~=nil and not o:Equals(nil)end
local function destroy()
local root=q.root;q.root=nil;q.cards={};q.targets={};q.count=0;q.world=nil;q.account=nil q.nextRoster=0;q.nextSample=0;q.logic=nil;q.resolverDue=0;q.shown=0
if root~=nil then
pcall(function()if alive(root)then
root:SetActive(false);U.Object.Destroy(root)end
end)end
end q.cleanup=destroy
function q.cleanupForMatchEnd() destroy();members={};memberCount=0 q.coreField=nil;q.typeArray=nil;q.listPath=nil q.width=nil;q.height=nil;q.scale=nil;q.lastFrame=nil;q.visualAt=nil q.nextCreate=0;q.retryAt=0;q.lastError=nil;q.lastActorError=nil q.waitReason='Trận đã kết thúc; chờ trận mới.'
end
local function skillId(slot)
if slot==nil then
return 0
end
local ok,value=pcall(function()return tonumber(slot:GetCurSkillID())end)
if ok and finite(value)and value>0 then
return value
end value=tonumber(member(slot,'CurSkillID'))
return finite(value)and value>0 and value or 0
end
local function slotAt(control,index)
if control==nil then
return nil
end
local ok,slot=pcall(function()return control:GetSkillSlot(CS.SkillSlotType['SLOT_SKILL_'..index])end)
if ok and slot~=nil and skillId(slot)>0 then
return slot
end
local array=member(control,'SkillSlotArray')
local good,candidate=pcall(function()return array and array[index]end)
if good and candidate~=nil and skillId(candidate)>0 then
local kind=tonumber(member(candidate,'SlotType'))
if kind==nil or kind==index then
return candidate
end
end
return ok and slot or nil
end
local function viewLimit(slot,expectedId)
local skill=member(slot,'SkillObj');local cfg=member(skill,'cfgData')
if cfg==nil then
cfg=member(slot,'InitSkillCfg')end
if tonumber(member(cfg,'iCfgID'))~=expectedId then
return nil
end
local bean=tonumber(member(cfg,'dwSkillBeanID'))
if bean==0 then
return 1
end
local beanCfg=member(slot,'beanCfg')
if bean and bean>0 and tonumber(member(beanCfg,'dwConfigID'))==bean then
return tonumber(member(beanCfg,'dwUpperLimit'))
end
return nil
end
local function slotConfig(slot)
local skill=member(slot,'SkillObj')
if skill==nil then
local ok,value=pcall(function()return slot:GetSkillObj()end)
if ok then
skill=value
end
end
local cfg=member(skill,'cfgData')
if cfg==nil then
cfg=member(slot,'InitSkillCfg')end
if tonumber(member(cfg,'iCfgID'))==skillId(slot)then
return cfg
end
return nil
end
local equippedKinds={[2]=true,[5]=true,[6]=true,[7]=true,[8]=true, [9]=true,[10]=true,[11]=true,[12]=true,[16]=true,[17]=true}
local function assignedSpell(control)
local chosen,chosenId,chosenSlot;local six;local snapshot={}
for index=4,6 do
local slot=slotAt(control,index);local id=skillId(slot)
local cfg=id>0 and slotConfig(slot)or nil
local kind=tonumber(member(cfg,'bSkillType')) snapshot[#snapshot+1]=index..'='..id..(kind and('/'..kind)or '')
if index==6 and (kind==nil or equippedKinds[kind])then
six=slot
end
if id>0 and equippedKinds[kind]then
if chosen and (chosenId~=id or chosenSlot~=index)then
return nil,0,nil,'nhiều ô phép: '..table.concat(snapshot,',')
end chosen=slot;chosenId=id;chosenSlot=index
end
end
if chosen then
return chosen,chosenId,chosenSlot
end
return six,skillId(six),6,'ô 4/5/6: '..table.concat(snapshot,',')
end
local function milliseconds(slot)
local value=member(slot,'CurSkillCD')
local number=tonumber(value)
if number==nil and value~=nil then
local ok,n=pcall(function()return tonumber(value:ToInt())end)
if ok then
number=n
end
end
return finite(number)and number>=0 and number<=3600000 and number or nil
end
local function spellCooldown(slot,limit,isView)
if slot==nil then
return -1,'chưa có slot 6'end
local ready=member(slot,'IsCDReady')
if limit==nil then
local ok,n=pcall(function()return tonumber(slot:GetBeanUpperLimit())end)
if ok then
limit=n
end
end
if not finite(limit)or limit<0 or limit>100 then
return -1,'chưa đọc được số lượt phép'end
if limit>1 then
local amount=tonumber(member(slot,isView and 'SkillBeanAmount'or 'GetSkillBeanAmount'))
if not finite(amount)or amount<0 or amount>limit then
return -1,'chưa đọc được lượt phép còn lại'end
if amount>0 then
return ready==true and 0 or -1,ready==true and 'còn lượt, đã hồi'or 'còn lượt nhưng chưa xác nhận đã hồi'
end
if isView then
return -1,'chưa có đồng hồ nạp lượt ở lớp hiển thị'end
local ok,remaining,total=pcall(function()return slot:GetSkillBeanCD(0,0)end) remaining=tonumber(remaining);total=tonumber(total)
if ok and finite(remaining)and remaining>0 and remaining<=3600000 and finite(total)and total>0 and total<=3600000 and remaining<=total then
return remaining/1000,'đang nạp lượt phép'
end
return -1,'chưa đọc được đồng hồ nạp lượt phép'
end
local ms=milliseconds(slot)
if ms==nil then
return -1,'chưa đọc được hồi chiêu phép'end
if ms>0 then
return ms/1000,'đang hồi'end
return ready==true and 0 or -1,ready==true and 'đã hồi'or 'CD 0, chưa xác nhận đã hồi'
end q.api={ clock=function()return tonumber(U.Time.realtimeSinceStartup)end, frame=function()return tonumber(U.Time.frameCount)end, logic=function(now)
if now<q.resolverDue and now>=q.resolverDue-.5 then
return q.logic
end q.resolverDue=now+.5;q.logic=nil
if not q.coreField then
local t=typeof(CS.NucleusDrive.Logic.LLogicCore) q.coreField=t.BaseType:GetField('s_instance',56)
end
if q.coreField==nil then
q.waitReason='chưa truy cập được lõi trận';return
end
local core=q.coreField:GetValue(nil)
if core==nil then
q.waitReason='đang chờ lõi trận';return
end
local desks=member(core,'instances')
if desks==nil then
q.waitReason='chưa truy cập được danh sách trận';return
end
local backing=member(desks,'Context')
if backing~=nil then
desks=backing;q.listPath='Context'else q.listPath='ListView'end
local raw=member(desks,'Count');local count=tonumber(raw)
if not count and raw~=nil then
local ok,value=pcall(CS.System.Convert.ToInt32,raw);if ok then
count=tonumber(value)end
end
if count~=nil and (not finite(count)or count<0 or count>16 or count~=math.floor(count))then
q.waitReason='số trận đang chuyển đổi hoặc vượt giới hạn';return
end
local found
for i=0,(count or 16)-1 do
local ok,desk=item(desks,i)
if not ok then
if i==0 or count~=nil then
q.waitReason='chưa đọc được phần tử danh sách trận';return
end break
end
local battle=member(desk,'mainBattleLogic')
if battle~=nil then
if found~=nil then
q.waitReason='đang chuyển trận';return
end found=battle
end
end
if count==nil then
local ok,extra=item(desks,16)
if ok and extra~=nil then
q.waitReason='danh sách trận vượt giới hạn';return
end
end
if not found then
q.waitReason='đang chờ dữ liệu trận';return
end q.logic=found;return found
end, timer=function(now)
local ok,t=pcall(function()
local manager=CS.Kyrios.KyriosFramework.KdaMgr
local stats=manager and manager.statistics
local value=stats and stats.LogicFrameTick
return value and (tonumber(value)or tonumber(CS.System.Convert.ToDouble(value)))
end)
if ok and finite(t)and t>=0 then
return t/1000,'battle'end
return now,'realtime'
end, context=function()
if m.rank.api.phase()~='battle'then
q.waitReason='chờ vào trận';return
end
local world=q.api.logic(q.api.clock())
local framework=CS.Kyrios.KyriosFramework
local host,camera=framework.hostLogic,U.Camera.main
if world==nil then
return
end
local manager=member(world,'gameActorMgr')
if host==nil or manager==nil then
q.waitReason='đang chờ danh sách tướng';return
end
if not alive(camera)then
q.waitReason='đang chờ camera trận';return
end
local width,height=tonumber(U.Screen.width),tonumber(U.Screen.height)
if not finite(width)or not finite(height)or width<=0 or height<=0 then
return
end
return world,host,manager,camera,width,height
end, roster=function(manager,camp)return manager:GetCampHeroActors(camp)end, current=function(record)
local handle=record.handle
if handle==nil or not handle.HasValue then
return
end
local actor=handle.handle
if actor==nil or actor.isRecycled or tonumber(actor.ObjID)~=record.id then
return
end
local control,value=actor.ActorControl,actor.ValueComponent
if control==nil or control.IsDeadState or value==nil then
return
end
local hp=tonumber(value.actorHp)
if not finite(hp)or hp<=0 then
return
end
return actor
end, project=function(actor,camera)
local p=actor.location;if p==nil then
return
end
local x,y,z=tonumber(p.x),tonumber(p.y),tonumber(p.z)
if not finite(x)or not finite(y)or not finite(z)then
return
end
return camera:WorldToScreenPoint(U.Vector3(x/1000,y/1000+2.5,z/1000))
end, sample=function(actor,id,values,ids)
for i=1,4 do
values[i]=-1;ids[i]=0
end
local seen=false;local view;local spellReason='chưa có dữ liệu phép' pcall(function()
local handle=CS.Kyrios.Actor.VActorHelper.GetActorLinker(id)
local linker=handle and handle.HasValue and handle.handle seen=linker~=nil and tonumber(linker.ObjID)==id and linker.bVisible==true
if seen then
view=linker
end
end)
local control=actor.SkillControl
for i=1,4 do
local ok,value=pcall(function()
local slot,selectedId,selectedIndex,slotInfo
if i==4 then
slot,selectedId,selectedIndex,slotInfo=assignedSpell(control)
elseif control~=nil then
slot=control:GetSkillSlot(CS.SkillSlotType['SLOT_SKILL_'..i])end
local skill=i==4 and selectedId or(slot and tonumber(slot:GetCurSkillID()))
if i==4 and (not finite(skill)or skill<=0)then
local viewSlot,vid,viewIndex,viewInfo
if seen then
viewSlot,vid,viewIndex,viewInfo=assignedSpell(member(view,'SkillControl'))end vid=vid or 0
if vid>0 then
ids[4]=vid
local limit=viewLimit(viewSlot,vid)
if limit~=nil then
local result,reason=spellCooldown(viewSlot,limit,true) spellReason='hiển thị ô '..viewIndex..' ID '..vid..': '..reason
return result
end spellReason='hiển thị ô '..viewIndex..' ID '..vid..', thiếu cấu hình lượt'
else spellReason=(slotInfo or 'chưa có ID logic')..' | '..(seen and (viewInfo or 'chưa có ID hiển thị')or 'chưa thấy tướng')
end
return -1
end
if not finite(skill)or skill<=0 then
if i==4 then
spellReason='chưa đọc được ID phép'end
return -1
end ids[i]=skill
if not seen then
if i==4 then
spellReason='địch khuất, chưa có quan sát phép'end;return -1
end
if i==4 then
local result,reason=spellCooldown(slot) spellReason=reason
if result>=0 then
return result
end
local limitOK,limit=pcall(function()return tonumber(slot:GetBeanUpperLimit())end)
local viewSlot,viewId,viewIndex=assignedSpell(member(view,'SkillControl'))
if limitOK and viewSlot~=nil and viewId==skill and viewIndex==selectedIndex then
local fallback,why=spellCooldown(viewSlot,limit,true)
if fallback>=0 then
spellReason='dữ liệu hiển thị: '..why;return fallback
end
end
return -1
end
if i<=3 then
local level=tonumber(slot:GetSkillLevel())
if not finite(level)or level<0 or level>20 then
return -1
end
if level==0 and not slot.IsUsableZeroLevel then
return -2
end
end
local cd=slot.CurSkillCD
local ms=tonumber(cd:ToInt())
if not finite(ms)or ms<0 or ms>3600000 then
return -1
end
local limit=tonumber(slot:GetBeanUpperLimit())
if not finite(limit)or limit<0 or limit>100 then
return -1
end
if limit>1 then
local amount=tonumber(slot.GetSkillBeanAmount)
if not finite(amount)or amount<0 or amount>limit then
return -1
end
if amount>0 and slot.IsCDReady==true then
return 0
end
return -1
end
if ms>0 then
return ms/1000
end
return slot.IsCDReady==true and 0 or -1
end) values[i]=ok and value or -1
if i==4 and not ok then
spellReason='lỗi đọc phép: '..tostring(value):gsub('[\r\n]',' '):sub(1,90)end
end
return seen,spellReason
end, }
local function object(name)
if not q.typeArray then
local ok,go=pcall(function()return U.GameObject(name,typeof(U.RectTransform))end)
if ok then
return go
end
local types=CS.System.Array.CreateInstance(typeof(CS.System.Type),1) types:SetValue(typeof(U.RectTransform),0);q.typeArray=types
end
return U.GameObject(name,q.typeArray)
end
local function node(name,parent,w,h)
local go=object(name);go.layer=5
local rt=go.transform;rt:SetParent(parent,false) rt.anchorMin=U.Vector2(0,1);rt.anchorMax=U.Vector2(0,1);rt.pivot=U.Vector2(0,1) rt.sizeDelta=U.Vector2(w,h);return go,rt
end
local function create(width,height,now)
if alive(q.root)then
return true
end
if now<q.nextCreate then
return false
end q.nextCreate=now+1
local root=object('Vitvang.EnemySkills.R6U10');q.root=root;root.layer=5
local canvas=root:AddComponent(typeof(U.Canvas)) canvas.renderMode=U.RenderMode.ScreenSpaceOverlay;canvas.sortingOrder=71
local font
for _,name in ipairs({'LegacyRuntime.ttf','Arial.ttf'})do
local ok,value=pcall(U.Resources.GetBuiltinResource,typeof(U.Font),name)
if ok and alive(value)then
font=value;break
end
end
if not alive(font)then
error('Enemy skill font unavailable')end q.width=width;q.height=height;q.scale=math.max(.5,math.min(2.5,math.min(width/1280,height/720)))
local s=q.scale
for i=1,5 do
local go,rt=node('EnemySkillBox'..i,root.transform,260*s,24*s) rt.anchorMin=U.Vector2(0,0);rt.anchorMax=U.Vector2(0,0);rt.pivot=U.Vector2(.5,1)
local inner,irt=node('Background',rt,258*s,22*s);irt.anchoredPosition=U.Vector2(s,-s)
local card={go=go,rt=rt,inner=irt,texts={},values={-1,-1,-1,-1},raw={},ids={},estimated={},painted={},paintedEstimated={}}
for j=1,4 do
local cell,crt=node(names[j],inner.transform,64.5*s,22*s);crt.anchoredPosition=U.Vector2((j-1)*64.5*s,0)
local text=cell:AddComponent(typeof(U.UI.Text));text.font=font;text.fontSize=math.max(10,math.floor(13*s+.5)) text.alignment=U.TextAnchor.MiddleCenter;text.raycastTarget=false;text.text=''     pcall(function()text.supportRichText=false
end) card.texts[j]=text
end q.cards[i]=card;go:SetActive(false)
end
return true
end
local function paint(card)
local changed=false
for j=1,4 do
local value=card.values[j]
local estimated=card.estimated[j]==true
if card.painted[j]~=value or card.paintedEstimated[j]~=estimated then
local text=card.texts[j]
if estimated then
text.text=names[j]..':~'..(value==0 and 'OK'or(value..'s'))
else text.text=names[j]..(value==0 and ''or(value==-2 and ': -'or(value<0 and ': ?'or(': '..value..'s'))))end text.color=value==0 and not estimated and U.Color(.4,1,.5,1)or ((value>0 or estimated)and U.Color(1,.85,.3,1)or U.Color(.75,.75,.75,1)) card.painted[j]=value;card.paintedEstimated[j]=estimated changed=true
end
end
if changed then
local x=0;local s=q.scale
for j=1,4 do
local text=card.texts[j]
local ok,width=pcall(function()return tonumber(text.preferredWidth)end)
if not ok or not finite(width)or width<=0 then
width=#text.text*text.fontSize*.6
end width=math.min(125*s,math.max(14*s,width+4*s)) text.rectTransform.sizeDelta=U.Vector2(width,22*s) text.rectTransform.anchoredPosition=U.Vector2(x,0);x=x+width
end card.inner.sizeDelta=U.Vector2(x,22*s);card.rt.sizeDelta=U.Vector2(x+2*s,24*s)
end
end
local function observe(actor,record,card,time,mode)
local ok,seen,spellReason=pcall(q.api.sample,actor,record.id,card.raw,card.ids) card.spellReason=spellReason or 'chưa đọc được dữ liệu phép'
if not ok then
for j=1,4 do
card.raw[j]=-1;card.ids[j]=0
end seen=false
end
local observations=record.observations
if not observations then
observations={};record.observations=observations
end
for j=1,4 do
local raw,sid=card.raw[j]or -1,card.ids[j]or 0
local cache=observations[j]
if not cache then
cache={};observations[j]=cache
end
if sid>0 and cache.id~=sid then
cache.valid=false;cache.id=sid
end card.values[j]=-1;card.estimated[j]=false
if seen then
cache.valid=false
if finite(raw)and raw>=0 and raw<=3600 and sid>0 then
cache.left=raw;cache.at=time;cache.mode=mode;cache.valid=true card.values[j]=math.ceil(raw)
elseif raw==-2 then
card.values[j]=-2
end
elseif cache.valid then
local elapsed=time-cache.at
if mode~=cache.mode or not finite(elapsed)or elapsed<0 or elapsed>300 then
cache.valid=false
else card.values[j]=math.ceil(math.max(0,cache.left-elapsed));card.estimated[j]=true
end
end
end paint(card)
if card.estimated[4]then
card.spellReason='ước tính từ lần nhìn thấy cuối'end
end
local function draw(record,card,camera,width,height,sample,timer,mode)
local actor=q.api.current(record);if actor==nil then
return false
end
if sample then
observe(actor,record,card,timer,mode)end
local screen=q.api.project(actor,camera)
if screen==nil or not finite(screen.x)or not finite(screen.y)or not finite(screen.z)or screen.z<=0 or screen.x<0 or screen.x>width or screen.y<0 or screen.y>height then
return false
end card.rt.anchoredPosition=U.Vector2(screen.x,screen.y-8*q.scale)
return true
end
local function update()
local life=m.lifecycle;local memory=m.memoryGuard
if q.disposed or m.retired or (life and(life.paused or life.quitting or life.disposed))or not m.license.allow()or m.api.get(KEY,0)~=1 or (memory and not memory.allowed('Extras'))then
if m.api.get(KEY,0)~=1 then
q.waitReason='chức năng đang tắt'
elseif not m.license.allow()then
q.waitReason='chờ key hợp lệ'
elseif memory and not memory.allowed('Extras')then
q.waitReason='tạm ngừng để bảo vệ bộ nhớ'
else q.waitReason='ứng dụng đang tạm dừng'end
if q.root~=nil or q.count>0 then
destroy()end;return
end
local now=q.api.clock();if not finite(now)or now<0 then
return
end
local frame=q.api.frame();if not finite(frame)or frame==q.lastFrame then
return
end q.lastFrame=frame
if q.visualAt and now>=q.visualAt and now-q.visualAt<(1/30-.0002)then
return
end q.visualAt=now
if now<q.retryAt and now>=q.retryAt-5 then
return
end
local account=m.api.account();if not account then
destroy();return
end
local world,host,manager,camera,width,height=q.api.context()
if world==nil then
if q.root~=nil or q.count>0 then
destroy()end;return
end
if q.world~=world or q.account~=account or q.width~=width or q.height~=height then
destroy()end
if not create(width,height,now)then
return
end q.world=world;q.account=account
local refresh=now>=q.nextRoster or now<q.nextRoster-.5
local sample=refresh or now>=q.nextSample or now<q.nextSample-.25
if refresh then
q.nextRoster=now+.5;q.count=0
local actors=q.api.roster(manager,host.enemyCamp)
local count=actors and tonumber(actors.Count)or 0
if not finite(count)or count<0 then
count=0
end
for i=0,math.min(32,count)-1 do
if q.count>=5 then
break
end pcall(function()
local handle=actors[i];local actor=handle and handle.HasValue and handle.handle
local id=actor and tonumber(actor.ObjID)
if not finite(id)or id<=0 or actor.isRecycled then
return
end
local index=q.count+1;local record=q.targets[index]or{}
local hero=actor.TheActorMeta and tonumber(actor.TheActorMeta.ConfigId)or 0
if record.id~=id or record.hero~=hero then
record.observations=nil
for j=1,4 do
q.cards[index].values[j]=-1;q.cards[index].estimated[j]=false
end
end record.id=id;record.hero=hero;record.handle=handle;q.targets[index]=record;q.count=index
end)
end
for i=q.count+1,5 do
q.targets[i]=nil;q.cards[i].go:SetActive(false);q.cards[i].visible=false
end
end
local timer,mode
if sample then
q.nextSample=now+.25;q.samples=q.samples+1 timer,mode=q.api.timer(now)
if not finite(timer)or timer<0 then
error('Invalid cooldown observation clock')end
end q.shown=0
for i=1,q.count do
local card,record=q.cards[i],q.targets[i]
local ok,show=pcall(draw,record,card,camera,width,height,sample,timer,mode)
if not ok then
q.lastActorError=tostring(show):gsub('[\r\n]',' '):sub(1,120)end
local visible=ok and show==true
if card.visible~=visible then
card.go:SetActive(visible);card.visible=visible
end
if ok and show==true then
q.shown=q.shown+1
end
end q.frames=q.frames+1 q.waitReason=q.count==0 and 'chưa có tướng địch'or(q.shown==0 and 'tướng ngoài màn hình hoặc đã chết'or 'đang hiển thị') q.lastError=nil
end
function q.pulse()
if q.busy then
return
end;q.busy=true
local ok,err=pcall(update);q.busy=false
if not ok then
q.lastError=tostring(err):gsub('[\r\n]',' '):sub(1,160);q.waitReason='chưa đọc được dữ liệu, đang chờ thử lại' q.errors=math.min(q.errors+1,1000000);destroy()
local good,now=pcall(q.api.clock);q.retryAt=good and finite(now)and now+5 or 0
end
end
local set=m.menu.set
function m.menu.set(name,value,...)
local result=set(name,value,...)
if name=='skilltext'and result==nil then
q.nextRoster=0;q.nextSample=0;if not value then
destroy()end
end
return result
end
local tick=m.tick
function m.tick(...)local result=tick(...);q.pulse();return result
end
if m.keyUi then
local pulse=m.keyUi.pulse
function m.keyUi.pulse(...)local result=pulse(...);q.pulse();return result
end
end
local lock=m.license.lock
function m.license.lock(...)destroy();return lock(...)end
local notify=m.lifecycle.notify
function m.lifecycle.notify(event,...)
if event=='low-memory'or event=='pause'or event=='quit'then
destroy()end
return notify(event,...)
end
local dispose=m.lifecycle.dispose
function m.lifecycle.dispose(...)q.disposed=true;destroy();return dispose(...)end
local command=m.menuCommand
function m.menuCommand(text,...)
local result=command(text,...)
if text=='/menu status'then
local hint
if q.lastError then
hint='Lỗi đọc: '..q.lastError
elseif q.lastActorError then
hint='Lỗi vị trí: '..q.lastActorError
else hint='C1/C2/C3/BT | khi khuất: ~ = ước tính | lỗi: '..q.errors
end
if not q.lastError and not q.lastActorError then
for i=1,q.count do
local card=q.cards[i]
if card and card.values[4]==-1 and card.spellReason then
hint='BT tướng '..q.targets[i].id..': '..card.spellReason;break
end
end
if hint:sub(1,3)~='BT 'and q.count>0 and q.shown==0 then
hint='Lia camera tới tướng địch còn sống để thấy khung.'end
end
return 'CHIEU DICH R6U10: '..(m.api.get(KEY,0)==1 and 'bật'or 'tắt').. ' | Key: '..(m.license.allow()and 'OK'or 'chưa hợp lệ').. '\nTướng: '..q.count..' | Khung: '..q.shown..' | '..q.waitReason.. '\n'..hint..'\n'..tostring(result or '')
end
return result
end
end  do
local s={build='R6P3'} m.menuStartup=s;m.menuStartupBuild=s.build
function s.wake()
if m.retired or m.lifecycle.disposed or m.lifecycle.quitting then
return false
end
local k=m.keyUi
if k and not k.disposed and not k.subscribed then
k.subscribed=pcall(function()CS.UnityEngine.Canvas.willRenderCanvases('+',k.listener)end)
end
if m.menuPrefs then
pcall(m.menuPrefs.sync,true)end
return k~=nil and not k.disposed and k.subscribed==true
end
local command=m.menuCommand
function m.menuCommand(text,...)
local result=command(text,...)
if text=='/menu status'then
local first,rest=tostring(result or ''):match('([^\n]*)(.*)')
local hidden=m.menuPrefs and m.menuPrefs.hidden()
return first..' | Menu P3: '..(hidden and 'đã ẩn'or 'tự hiện')..(rest or '')
end
return result
end s.wake()
end   do
local h=m.reportLanguage;local d=m.serverDetails m.reportServerFormatBuild='R6S3'
local missing='Máy chủ không cung cấp'
local function plain(v)return tostring(v or ''):gsub('[\r\n\t]',' ')end
function h.rawStatus(v)
local raw=plain(v)
if raw==''or raw=='Unknown'then
return missing,''end
local code=raw:match('%((%-?%d+)%)$')or raw:match('^%-?%d+$')or ''
return raw,code
end
local attribution=h.attribution
function h.attribution(r)
local name,uid,reason=attribution(r)
local snapshot=d.latest[r.id]
local raw=snapshot and snapshot.fields[9]or r.warn
local status,code=h.rawStatus(raw)
if snapshot then
local from=tostring(snapshot.fields[2]or '')
if from:match('^%d+$')and from~='0'then
uid=from
end
end
return name,uid,reason,status,code
end
function m.reportServerBlock(r,index)
local name,uid,why,status,code=h.attribution(r)
local snapshot=d.latest[r.id]
local received=snapshot and snapshot.received or r.received
local lines={ (index and (tostring(index)..'. ')or '')..'BẢN GHI MÁY CHỦ', 'Người tố cáo: '..name, 'UID người tố cáo: '..(uid~=''and uid or missing), 'Tố cáo về: '..why, 'Trạng thái máy chủ: '..status, 'Mã trạng thái: '..(code~=''and code or missing), 'Ghi nhận lúc: '..(received and m.formatTime(received)or missing), 'Mã bản ghi: '..plain(r.id), }
return table.concat(lines,'\n')
end
function m.lastReport()
if not m.refresh()then
return 'Hãy đăng nhập để xem lịch sử tố cáo.'end
local r=d.lastRecord()
if not r then
return 'Chưa nhận được bản ghi tố cáo nhắm vào tài khoản của bạn. '..h.query(m.queryStatus)end
return m.reportServerBlock(r)
end
end  do
m.fpsProtectionBuild='R6P4'
local command=m.menuCommand
function m.menuCommand(text,...)
local result=command(text,...)
if text=='/menu status'then
local first,rest=tostring(result or ''):match('([^\n]*)(.*)')
return first..' | ESP 15Hz / chữ/chạm ≤~30Hz'..(rest or '')
end
return result
end
end do
local command=m.menuCommand
function m.menuCommand(text,...)
local result=command(text,...)
if text=='/menu status'then
if m.memoryGuard.active then
return m.memoryGuard.status()..'\n'..tostring(result or '')end
local first,rest=tostring(result or ''):match('([^\n]*)(.*)')
return first..' | RAM M2'..(rest or '')
end
return result
end
end  do
local U=CS.UnityEngine;local P=U.PlayerPrefs
local p={interval=300,nextPulse=0,elapsed=0,nextAt=300,active=false,busy=false, cycles=0,errors=0,gcSteps=0,disposed=false,lastResult='chờ vào trận'} m.periodicCleanup=p;m.periodicCleanupBuild='R6M6'
local groups={'Auto','ESP','Extras','Skin'}
local function finite(n)return type(n)=='number'and n==n and n>=0 and n<math.huge
end
local function attempt(fn,...)
if not fn then
return
end
local ok,result=pcall(fn,...);if not ok then
p.errors=p.errors+1
end
return ok,result
end p.api={clock=function()return tonumber(U.Time.realtimeSinceStartup)end, frame=function()return tonumber(U.Time.frameCount)end, account=function()return m.api.account()end, phase=function()return m.rank.api.phase()end, battleTime=function()
local b=N.BattleLogic.instance
local raw=b and b.LogicFrameTick
local n=tonumber(raw)
if n==nil and raw~=nil then
n=tonumber(CS.System.Convert.ToDouble(raw))end
return finite(n)and n/1000 or nil
end, collect=function()collectgarbage('step',64)end, }
local function blocked()
local life=m.lifecycle;local g=m.memoryGuard
return m.retired or p.disposed or(life and(life.paused or life.quitting or life.disposed))or (g and g.active)or not m.license.allow()
end
local function finish(keepSuspended)
if not p.active then
return
end p.active=false
local g=m.memoryGuard
if not keepSuspended and not(g and(g.active or g.disposed))then
m.fullScheduler.nextPulse=0;m.fullScheduler.nextMini=0;m.fullScheduler.nextCosmetic=0
if m.menu then
m.menu.nextRefresh=0
end
if m.menuPrefs then
m.menuPrefs.nextSync=0
end
if m.enemySkills then
m.enemySkills.nextRoster=0;m.enemySkills.nextSample=0
end
if p.hiddenSkillRoot then
attempt(function()if not p.hiddenSkillRoot:Equals(nil)then
p.hiddenSkillRoot:SetActive(true)end
end)end p.lastResult='đã dọn bộ đệm, giữ UI dùng lại'
else p.lastResult='nhường bộ bảo vệ bộ nhớ'end p.hiddenSkillRoot=nil;p.finishedAt=p.api.clock()
end
local function reset() p.elapsed=0;p.nextAt=p.interval;p.lastTime=nil;p.lastBattle=nil;p.clockMode=nil;p.account=nil
end
function p.resetAfterMatch() p.hiddenSkillRoot=nil;finish(false);reset() p.previousAuto=nil;p.previousESP=nil;p.previousExtras=nil p.lastResult='Trận đã kết thúc; lịch dọn tính lại từ trận mới.'
end
local function start(now) p.active=true;p.startedAt=now;p.startedFrame=p.api.frame();p.stepAt=now;p.gcSteps=0 p.previousAuto=m.autoMemoryPause;p.previousESP=m.slimMemoryPause;p.previousExtras=m.fullScheduler.memoryPause p.nextAt=p.elapsed+p.interval;p.lastResult='đang dọn nhẹ bộ đệm mod'
local equip=m.quickEquip
if equip then
equip.dropSnapshot();equip.itemCache={}end p.cycles=p.cycles+1
end
local function update()
local now=p.api.clock();if not finite(now)then
return
end
if now<p.nextPulse and now>=p.nextPulse-.125 then
return
end p.nextPulse=now+.125
if p.active then
if blocked()then
finish(m.memoryGuard and m.memoryGuard.active);return
end
if now<p.startedAt then
finish(false);reset();return
end
if now>=p.stepAt then
p.stepAt=now+.125
if p.gcSteps<4 then
attempt(p.api.collect);p.gcSteps=p.gcSteps+1
end
end
if now-p.startedAt>=.5 and p.gcSteps>=4 and p.api.frame()~=p.startedFrame then
finish(false)end
return
end
local phase=p.api.phase()
if phase=='idle'or phase=='select'then
reset();p.lastResult='chờ vào trận';return
end
if phase~='battle'or blocked()then
p.lastTime=nil;return
end
local account=p.api.account();if not account then
return
end
if p.account and account~=p.account then
reset()end p.account=account
local ok,battle=pcall(p.api.battleTime)
if ok and finite(battle)then
if p.lastBattle and battle<p.lastBattle then
reset();p.account=account
end p.clockMode='battle';p.lastBattle=battle;p.elapsed=battle
else
if p.clockMode=='battle'then
p.lastTime=nil
end p.clockMode='realtime'
if p.lastTime and now>=p.lastTime then
p.elapsed=p.elapsed+math.min(2,now-p.lastTime)end p.lastTime=now
end
if p.elapsed<p.nextAt then
return
end
local equip=m.quickEquip;local batch=m.exportImage and m.exportImage.batch if(equip and(equip.pending or equip.castPending))or(batch and(batch.active or batch.waiting or batch.busy))then
p.lastResult='đến lịch, chờ giao dịch hoặc xuất ảnh xong';return
end start(now)
end
function p.pulse()
if p.busy or p.disposed then
return
end;p.busy=true
local ok=pcall(update);p.busy=false
if not ok then
p.errors=p.errors+1;attempt(finish,m.memoryGuard and m.memoryGuard.active)end
end
local tick=m.tick
function m.tick(...) p.pulse()
if p.active then
m.license.pulse();return
end
return tick(...)
end
if m.keyUi then
local pulse=m.keyUi.pulse
function m.keyUi.pulse(...)p.pulse();return pulse(...)end
end
for _,name in ipairs({'menuTick','menuTouch'})do
local fn=m[name] m[name]=function(...)if p.active then
return
end;return fn(...)end
end
if m.enemySkills then
local pulse=m.enemySkills.pulse
function m.enemySkills.pulse(...)if p.active then
return
end;return pulse(...)end
end
local sync=m.menuPrefs.sync
function m.menuPrefs.sync(...)if p.active then
return
end;return sync(...)end
local notify=m.lifecycle.notify
function m.lifecycle.notify(event,...)
if event=='low-memory'then
finish(true)
elseif event=='pause'then
finish(false);p.lastTime=nil
elseif event=='resume'then
p.lastTime=nil;p.nextPulse=0
elseif event=='quit'then
finish(true);p.disposed=true
end
return notify(event,...)
end
local dispose=m.lifecycle.dispose
function m.lifecycle.dispose(...)finish(true);p.disposed=true;return dispose(...)end
local command=m.menuCommand
function m.menuCommand(text,...)
local result=command(text,...)
if text=='/menu status'then
return result..'\nDọn nhẹ M6: 5 phút/trận | lượt: '..p.cycles..' | '..p.lastResult
end
return result
end
end  do
local e={build='R6M5',cycles=0,errors=0,busy=false} m.matchEndCleanup=e;m.matchEndCleanupBuild=e.build
local function attempt(fn,...)
if not fn then
return
end
local ok=pcall(fn,...)
if not ok then
e.errors=math.min(e.errors+1,1000000)end
end
local clean=m.lifecycle.clean
function m.lifecycle.clean(reason,...)
if reason~='match-end'or e.busy or m.lifecycle.busy then
return clean(reason,...)end e.busy=true
local result=clean(reason,...)     attempt(m.periodicCleanup.resetAfterMatch) attempt(m.enemySkills.cleanupForMatchEnd) attempt(m.hayateTrace and m.hayateTrace.cleanup) attempt(m.hayateForm and m.hayateForm.cleanup) attempt(m.license.api.cleanup)
local profile=m.profile
if profile then
profile.rows={};profile.status='Chờ màn hình ban/pick.'end
local rank=m.rank
if rank then
rank.rows={};rank.context=nil;rank.notified=false;rank.known=0;rank.stableSince=0 rank.phase='idle';rank.tickPhase=nil;rank.nextScan=0;rank.error='' rank.state='Trận đã kết thúc; chờ trận mới.'
end       m.lifecycle.gcPending=math.max(m.lifecycle.gcPending,8) e.cycles=e.cycles+1;e.busy=false
return result
end
local command=m.menuCommand
function m.menuCommand(text,...)
local result=command(text,...)
if text=='/menu status'then
return result..'\nDọn sau trận M5: '..e.cycles..' lượt | lỗi: '..e.errors
end
return result
end
end do
local command=m.menuCommand
function m.menuCommand(text,...)
local result=command(text,...)
if text=='/menu status'then
return result..'\nĐỔI ĐỒ M8: '..m.quickEquip.cycleStatus()..'\n'..m.quickEquip.status
end
return result
end
end  do
m.heroAutoRemovedBuild='R6N1'
local P=CS.UnityEngine.PlayerPrefs
for _,prefix in ipairs({'vitvang.AutoFlo.R6F2.','vitvang.HMFlo.R6F3.','vitvang.HMFlo.R6F4.','vitvang.HMEdras.R6E1.'})do
P.SetInt(prefix..'Enabled',0);P.SetInt(prefix..'Active',0);P.SetFloat(prefix..'Lease',0)
end P.SetInt('vitduck.Flo.Enabled.v1',0)
end m.espLoadBuild='R6E6'  do
local c={build='R6M10',nextPulse=0,nextTrend=0,boostUntil=0,busy=false, disposed=false,steps=0,cycles=0,errors=0,lastMode='chờ vào trận'} m.continuousCleanup=c;m.continuousCleanupBuild=c.build
local function finite(n)return type(n)=='number'and n==n and n>=0 and n<math.huge
end c.api={clock=function()return tonumber(CS.UnityEngine.Time.realtimeSinceStartup)end, phase=function()return m.rank.api.phase()end, collect=function(work)return collectgarbage('step',work)end}
local function reset() c.nextPulse=0;c.nextTrend=0;c.boostUntil=0 c.lastTrendLua=nil;c.lastTrendUnity=nil;c.lastTime=nil;c.lastMode='chờ vào trận'
end
local function update()
if c.disposed or m.retired then
return
end
local t=c.api.clock();if not finite(t)then
return
end
if c.lastTime and t<c.lastTime then
reset()end c.lastTime=t
if t<c.nextPulse then
return
end c.nextPulse=t+1
local life=m.lifecycle
if life and(life.paused or life.quitting or life.disposed)then
c.lastMode='tạm dừng';return
end
if not m.license.allow()or c.api.phase()~='battle'then
c.lastMode='chờ vào trận';return
end
local g=m.memoryGuard
if t>=c.nextTrend then
c.nextTrend=t+4
local lua=g and g.lastLua;local unity=g and g.lastMemory
local rising=(finite(lua)and finite(c.lastTrendLua)and lua>c.lastTrendLua+512)or (finite(unity)and finite(c.lastTrendUnity)and unity>c.lastTrendUnity+32)
if rising then
c.boostUntil=t+10
end c.lastTrendLua=finite(lua)and lua or nil;c.lastTrendUnity=finite(unity)and unity or nil
end
local boosted=t<c.boostUntil c.nextPulse=t+(boosted and .5 or 1) if(g and(g.dirty or g.gcLeft>0))or(life and life.gcPending>0)or (m.periodicCleanup and m.periodicCleanup.active)then
c.lastMode='nhường lượt dọn đang chạy';return
end
local complete=c.api.collect(boosted and 32 or 16) c.steps=c.steps+1
if complete then
c.cycles=c.cycles+1
end c.lastMode=boosted and 'dọn nhẹ tăng nhịp'or 'dọn nhẹ mỗi giây'
end
function c.pulse()
if c.busy or c.disposed or m.retired then
return
end c.busy=true;local ok=pcall(update);c.busy=false
if not ok then
c.errors=math.min(c.errors+1,1000000);c.lastMode='chờ dữ liệu'
local good,t=pcall(c.api.clock)
if good and finite(t)then
c.nextPulse=t+8
end
end
end
local tick=m.tick
function m.tick(...)c.pulse();return tick(...)end
if m.keyUi then
local pulse=m.keyUi.pulse
function m.keyUi.pulse(...)c.pulse();return pulse(...)end
end
local notify=m.lifecycle.notify
function m.lifecycle.notify(event,...)
if event=='low-memory'then
local good,t=pcall(c.api.clock)
if good and finite(t)then
c.boostUntil=t+20;c.nextPulse=0
end
elseif event=='resume'then
c.nextPulse=0;c.lastTime=nil
elseif event=='quit'then
c.disposed=true
end
return notify(event,...)
end
local clean=m.lifecycle.clean
function m.lifecycle.clean(reason,...)
local result=clean(reason,...)
if reason=='match-end'then
reset()end
return result
end
local dispose=m.lifecycle.dispose
function m.lifecycle.dispose(...)c.disposed=true;return dispose(...)end
local command=m.menuCommand
function m.menuCommand(text,...)
local result=command(text,...)
if text=='/menu status'then
local first,rest=tostring(result or ''):match('([^\n]*)(.*)')
return first..' | Dọn nhẹ M10: '..c.lastMode..' ('..c.steps..' lượt)'..(rest or '')
end
return result
end
end   do
local d=m.diagnostics;local g=m.memoryGuard m.diagnosticFeedBuild='R6D1';m.runtimePackageBuild='M11_D3_ESP15';m.skinGateBuild='R6D2'
local function finite(v)return type(v)=='number'and v==v and v>=0 and v<math.huge
end d.api.metrics=function()
local memory=g and g.lastMemory
local lua=g and g.lastLua
if not finite(lua)then
local ok,value=pcall(collectgarbage,'count');lua=ok and value or nil
end
return finite(memory)and memory or -1,-1,-1,finite(lua)and lua or -1,-1,-1,-1
end d.api.scheduler=function()return -1,-1,-1,-1,-1,'native_probe_disabled'end
local pulse=m.keyUi.pulse
function m.keyUi.pulse(...)
local result=pulse(...) pcall(d.pulse)
return result
end
end  do
local P=CS.UnityEngine.PlayerPrefs;local prefix='vitvang.ProcessBudget.M11.'
local c={build='R6M11',nextPulse=0,nextGC=0,critical=false,events=0,errors=0, valid=false,soft=3072,high=3584,low=3072,gcRequests=0,source='unknown'} m.processBudget=c;m.processBudgetBuild=c.build
local function finite(n)return type(n)=='number'and n==n and n>=0 and n<math.huge
end
local function attempt(fn,...)
if not fn then
return false
end
local ok,result=pcall(fn,...);if not ok then
c.errors=math.min(c.errors+1,1000000)end
return ok,result
end
local function int(k,d)local ok,v=pcall(P.GetInt,prefix..k,d);return ok and tonumber(v)or d
end
local function float(k,d)local ok,v=pcall(P.GetFloat,prefix..k,d);return ok and tonumber(v)or d
end c.api={ clock=function()return tonumber(CS.UnityEngine.Time.realtimeSinceStartup)end, snapshot=function(t)
local at=float('At',-1);local used=int('MB',-1)
if finite(at)and t>=at and t-at<=3 and finite(used)and used>=32 and used<=16384 then
return used,float('ManagedMB',-1),int('GCMode',-1),t-at,'native'
end
local ok,raw=pcall(function()return tonumber(CS.Utility.GetFootPrintMemory())end)
if not ok or not finite(raw)or raw<32 or raw>16384 then
return nil
end
local heapOK,bytes=pcall(function()return tonumber(CS.System.GC.GetTotalMemory(false))end)
local modeOK,mode=pcall(function()return tostring(CS.UnityEngine.Scripting.GarbageCollector.GCMode)end)
local modes={Disabled=0,Enabled=1,Manual=2,['0']=0,['1']=1,['2']=2}
return raw,heapOK and finite(bytes)and bytes/1048576 or -1,modeOK and modes[mode]or -1,0,'utility'
end, request=function()P.SetInt(prefix..'GCRequest',1)end, } P.SetInt(prefix..'GCRequest',0);P.SetFloat(prefix..'At',-1) P.SetInt(prefix..'MB',-1);P.SetFloat(prefix..'ManagedMB',-1) P.SetInt(prefix..'GCMode',-1);P.SetInt(prefix..'GCResult',0);P.SetInt(prefix..'GCCount',0)
local function apply()attempt(m.memoryGuard.applyPermissions)end
local function enter(t) c.critical=true;c.enteredAt=t;c.lowSince=nil;c.events=c.events+1 apply()     attempt(m.enemySkills.cleanup);attempt(m.skinEffects.cleanup)
local mini=m.minimap
if mini and mini.api then
attempt(mini.api.publish,false,0);attempt(mini.api.cleanup) mini.active=false;mini.activeSince=nil;mini.nextPulse=0
end attempt(m.quickEquip.dropSnapshot)
if m.menu then
m.menu.equipOpen=false;m.menu.nextRefresh=0
end
if m.menuPrefs then
m.menuPrefs.nextSync=0
end
end
local function recover() c.critical=false;c.lowSince=nil;apply()
if not m.memoryGuard.active then
m.slimMemoryPause=false;m.fullScheduler.memoryPause=false m.fullScheduler.nextPulse=0;m.fullScheduler.nextCosmetic=0;m.fullScheduler.nextMini=0
end m.enemySkills.nextRoster=0;m.enemySkills.nextSample=0
if m.menu then
m.menu.nextRefresh=0
end
if m.menuPrefs then
m.menuPrefs.nextSync=0
end
end
local function update()
local t=c.api.clock();if not finite(t)then
return
end
if c.lastTime and t<c.lastTime then
c.nextPulse=0;c.nextGC=0;c.lowSince=nil
end c.lastTime=t
if t<c.nextPulse then
return
end;c.nextPulse=t+1
local life=m.lifecycle
if m.retired or c.disposed or(life and(life.paused or life.quitting or life.disposed))then
return
end
local used,managed,mode,age,source=c.api.snapshot(t) c.valid=finite(used)and used>=32 and used<=16384
if not c.valid then
c.lastMiB=nil;c.managedMiB=nil;c.gcMode=-1;c.age=nil;c.lowSince=nil;c.source='unknown';return
end c.lastMiB=used;c.managedMiB=managed;c.gcMode=mode;c.age=age;c.source=source c.gcResult=int('GCResult',0);c.gcCount=int('GCCount',0)
if not m.license.allow()then
return
end
if used>=c.soft and finite(managed)and managed>=128 and(mode==0 or mode==1 or mode==2)and t>=c.nextGC then
local q=m.quickEquip;local batch=m.exportImage and m.exportImage.batch
if not(q and(q.pending or q.castPending))and not(batch and(batch.active or batch.waiting or batch.busy))then
c.nextGC=t+90;c.gcRequests=c.gcRequests+1;attempt(c.api.request)
end
end
if used>=c.high then
c.lowSince=nil;if not c.critical then
enter(t)end
elseif c.critical then
if used<=c.low and not m.memoryGuard.active then
c.lowSince=c.lowSince or t
if t-c.lowSince>=20 and t-c.enteredAt>=30 then
recover()end
else c.lowSince=nil
end
end
end
function c.pulse()
if c.busy or c.disposed or m.retired then
return
end;c.busy=true
local ok=pcall(update);c.busy=false
if not ok then
c.errors=math.min(c.errors+1,1000000);c.valid=false;c.lowSince=nil
local good,t=pcall(c.api.clock);if good and finite(t)then
c.nextPulse=t+5
end
end
end
function c.status()
local value=c.valid and string.format('%.2f / 4.00 GiB',c.lastMiB/1024)or 'chưa đo được'
local action=c.critical and(m.memoryGuard.active and ' | tạm ngừng theo cảnh báo bộ nhớ'or ' | giảm ESP/tác vụ phụ, giữ Auto')or ''
return 'RAM tiến trình M11: '..value..action.. ' | dọn C#: '..tostring(c.gcCount or 0)..' | kết quả: '..tostring(c.gcResult or 0)
end
local status=m.memoryGuard.status
function m.memoryGuard.status(...)if c.critical then
return c.status()end;return status(...)end
local tick=m.tick
function m.tick(...)c.pulse();return tick(...)end
local pulse=m.keyUi.pulse
function m.keyUi.pulse(...)c.pulse();return pulse(...)end
local dispose=m.lifecycle.dispose
function m.lifecycle.dispose(...)c.disposed=true;P.SetInt(prefix..'GCRequest',0);return dispose(...)end
local command=m.menuCommand
function m.menuCommand(text,...)
local result=command(text,...)
if text=='/menu status'then
return tostring(result or '')..'\n'..c.status()end
return result
end
end do
local P=CS.UnityEngine.PlayerPrefs

local allowed={fullskin=c.skinUnlock,esp=c.esp,aim=c.aim,line=c.aim and c.aimLines,
    execute=c.autoBP,smite=c.autoSmite,profile=c.checkProfile,rank=c.rank,
    camera=c.camera,minimap=c.monsterMinimap,equip=c.quickEquip,
    skilltext=c.enemySkills,ultimate=c.ultimate,checkto=c.localComplaint}
  m.acePermissions=allowed
  m.aceConfigDigest=aceConfigDigest

local set=m.menu.set

function m.menu.set(feature,value,...)

if value and not allowed[feature] then
return 'Chức năng chưa được bật trong ACE CHEAT.'
end

return set(feature,value,...)

end

local setZoom=m.menu.setZoom

function m.menu.setZoom(value,...)

if tonumber(value) and tonumber(value)>1 and not allowed.camera then
return 'Camera chưa được bật trong ACE CHEAT.'

end

return setZoom(value,...)

end

local account,complete

local function sync()

if m.retired or not m.license.allow() then
return
end

local current=m.api.account()

if not current then
account=nil;complete=false;return
end

if account==current and complete then
return
end
    account=current;complete=false

for _,feature in ipairs({'fullskin','esp','aim','line','execute','smite','profile','rank',
                             'camera','minimap','equip','skilltext','ultimate','checkto'}) do
m.menu.set(feature,allowed[feature]==true)

end
    P.SetInt('iFix.AIM.TargetMode.v1',c.targetMode)
    P.SetInt('iFix.AIM.DrawMode.v1',allowed.line and c.drawMode or 0)
    P.SetInt('iFix.AutoSmite.TargetMode.v1',c.smiteMode)
    m.menu.setZoom(c.camera and c.zoom or 1)
    P.Save();complete=true

end

local tick=m.tick

function m.tick(...) pcall(sync);return tick(...)
end

local menuTick=m.menuTick

function m.menuTick(...) pcall(sync);return menuTick(...)
end
  pcall(sync)
end

do
-- Keep the frame/lifecycle listener: it also renews native feature leases.
  -- Block every automatic, chat and saved-preference entry into the old menu.
  m.aceIpaOnly=true
  m.menu.launcherWanted=false
  m.menu.visible=false
  m.menu.equipOpen=false
  m.menu.root=nil
  m.menuCommand=function()
return ''
end
  m.menuTouch=function()
return 'NONE'
end

if m.menuPrefs then
m.menuPrefs.sync=function()
end
    m.menuPrefs.hidden=function()
return true
end
    m.menuPrefs.wantsPanel=function()
return false
end

end

local P=CS.UnityEngine.PlayerPrefs
  P.SetInt('vitduck.Menu.Launcher.R25',0)
  P.SetInt('vitvang.MenuPrefs.R6P2.UserHidden',1)
  P.SetInt('vitvang.MenuPrefs.R6P2.PanelWanted',0)
  P.Save()
end
 rawset(_G,globalKey,m)
return 'OK'