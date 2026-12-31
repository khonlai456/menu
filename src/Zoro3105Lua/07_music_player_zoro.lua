-- ============================================================================
-- ZORO 3105 • V2 (No-Auth) — Module 07: Y38PaovMusicPlayer (SoundCloud / Audio)
-- Search, stream, play/pause, volume & favorites persisted via PlayerPrefs.
-- ============================================================================

local ZORO_MUSIC = rawget(_G, 'ZORO_MUSIC') or {
  query         = 'nhac remix',
  status        = 'Sẵn sàng (ZORO 3105 Music)',
  isPlaying     = false,
  isSearching   = false,
  volume        = 0.7,
  tracks        = {},
  favs          = {},
  currentTrack  = nil,
  clientId      = nil,
  searchReq     = nil,
  streamInfoReq = nil,
  audioReq      = nil,
  pendingTrack  = nil,
  audioGo       = nil,
  audioSrc      = nil,
}
rawset(_G, 'ZORO_MUSIC', ZORO_MUSIC)

local VOL_KEY  = 'y38.paov.music.vol.v1'
local FAVS_KEY = 'y38.paov.music.favs.v1'

local function safeUE()
  local ok, ue = pcall(function() return CS and CS.UnityEngine end)
  return ok and ue or nil
end

local function safeUWR()
  local ok, uwr = pcall(function() return CS and CS.UnityEngine and CS.UnityEngine.Networking and CS.UnityEngine.Networking.UnityWebRequest end)
  return ok and uwr or nil
end

local function urlEncode(str)
  str = tostring(str or '')
  str = str:gsub('\n', '\r\n')
  str = str:gsub('([^%w %-%_%.%~])', function(c)
    return string.format('%%%02X', string.byte(c))
  end)
  str = str:gsub(' ', '%%20')
  return str
end

local function loadPrefs()
  local UE = safeUE()
  if not UE then return end
  pcall(function()
    if UE.PlayerPrefs.HasKey(VOL_KEY) then
      local v = tonumber(UE.PlayerPrefs.GetFloat(VOL_KEY, 0.7))
      if v then
        if v < 0 then v = 0 elseif v > 1 then v = 1 end
        ZORO_MUSIC.volume = v
      end
    end
    if UE.PlayerPrefs.HasKey(FAVS_KEY) then
      local raw = tostring(UE.PlayerPrefs.GetString(FAVS_KEY, ''))
      local list = {}
      for line in raw:gmatch('[^\n]+') do
        local id, title, trans = line:match('^([^\t]+)\t([^\t]+)\t(.*)$')
        if id and title then
          list[#list + 1] = { id = id, title = title, transcoding = trans }
        end
      end
      ZORO_MUSIC.favs = list
    end
  end)
end

local function savePrefs()
  local UE = safeUE()
  if not UE then return end
  pcall(function()
    UE.PlayerPrefs.SetFloat(VOL_KEY, tonumber(ZORO_MUSIC.volume) or 0.7)
    local lines = {}
    for _, f in ipairs(ZORO_MUSIC.favs or {}) do
      lines[#lines + 1] = tostring(f.id or '') .. '\t' .. tostring(f.title or ''):gsub('[\t\r\n]', ' ') .. '\t' .. tostring(f.transcoding or '')
    end
    UE.PlayerPrefs.SetString(FAVS_KEY, table.concat(lines, '\n'))
    UE.PlayerPrefs.Save()
  end)
end

local function ensureAudioSource()
  local UE = safeUE()
  if not UE then return nil end
  pcall(function()
    if ZORO_MUSIC.audioSrc and not ZORO_MUSIC.audioSrc:Equals(nil) then return end
    local go = UE.GameObject.Find('Y38PaovMusicPlayer')
    if not go or go:Equals(nil) then
      go = UE.GameObject('Y38PaovMusicPlayer')
      UE.Object.DontDestroyOnLoad(go)
    end
    local src = go:GetComponent(typeof(UE.AudioSource))
    if not src or src:Equals(nil) then
      src = go:AddComponent(typeof(UE.AudioSource))
    end
    src.playOnAwake = false
    src.loop = false
    src.volume = ZORO_MUSIC.volume
    ZORO_MUSIC.audioGo = go
    ZORO_MUSIC.audioSrc = src
  end)
  return ZORO_MUSIC.audioSrc
end

function ZORO_MUSIC.setVolume(v)
  v = tonumber(v) or 0.7
  if v < 0 then v = 0 elseif v > 1 then v = 1 end
  ZORO_MUSIC.volume = v
  pcall(function()
    local src = ensureAudioSource()
    if src then src.volume = v end
  end)
  savePrefs()
end

function ZORO_MUSIC.stop()
  pcall(function()
    if ZORO_MUSIC.audioSrc and not ZORO_MUSIC.audioSrc:Equals(nil) then
      ZORO_MUSIC.audioSrc:Stop()
    end
  end)
  ZORO_MUSIC.isPlaying = false
  ZORO_MUSIC.status = 'Đã dừng phát'
end

function ZORO_MUSIC.togglePause()
  pcall(function()
    local src = ensureAudioSource()
    if not src then return end
    if src.isPlaying then
      src:Pause()
      ZORO_MUSIC.isPlaying = false
      ZORO_MUSIC.status = 'Tạm dừng'
    elseif src.clip ~= nil then
      src:UnPause()
      ZORO_MUSIC.isPlaying = true
      ZORO_MUSIC.status = 'Đang phát: ' .. tostring(ZORO_MUSIC.currentTrack and ZORO_MUSIC.currentTrack.title or '')
    end
  end)
end

function ZORO_MUSIC.toggleFavorite(track)
  if not track or not track.id then return end
  local found = nil
  for i, f in ipairs(ZORO_MUSIC.favs) do
    if tostring(f.id) == tostring(track.id) then
      found = i
      break
    end
  end
  if found then
    table.remove(ZORO_MUSIC.favs, found)
  else
    table.insert(ZORO_MUSIC.favs, 1, {
      id = tostring(track.id),
      title = tostring(track.title or 'Unknown'),
      transcoding = tostring(track.transcoding or ''),
    })
  end
  savePrefs()
end

function ZORO_MUSIC.isFavorite(trackId)
  for _, f in ipairs(ZORO_MUSIC.favs) do
    if tostring(f.id) == tostring(trackId) then return true end
  end
  return false
end

local function disposeReq(req)
  if req then
    pcall(function() req:Dispose() end)
  end
end

function ZORO_MUSIC.search(query)
  local UWR = safeUWR()
  if not UWR then
    ZORO_MUSIC.status = 'Không khả dụng UnityWebRequest'
    return
  end
  query = tostring(query or ZORO_MUSIC.query or ''):gsub('^%s+', ''):gsub('%s+$', '')
  if query == '' then
    ZORO_MUSIC.status = 'Nhập tên bài hát để tìm'
    return
  end
  ZORO_MUSIC.query = query
  disposeReq(ZORO_MUSIC.searchReq)
  ZORO_MUSIC.searchReq = nil
  ZORO_MUSIC.isSearching = true
  ZORO_MUSIC.status = 'Đang tìm nhạc trên ZORO 3105...'

  pcall(function()
    local cid = ZORO_MUSIC.clientId or 'iZIs9mchVcX5lhVRyQGGAYlNPVldzAoX'
    local url = 'https://api-v2.soundcloud.com/search/tracks?q=' .. urlEncode(query) .. '&client_id=' .. cid .. '&limit=12'
    local req = UWR.Get(url)
    req.timeout = 10
    req:SendWebRequest()
    ZORO_MUSIC.searchReq = req
  end)
end

local function parseSoundCloudTracks(jsonText)
  local tracks = {}
  if type(jsonText) ~= 'string' or jsonText == '' then return tracks end
  -- Extract progressive mp3 transcoding URL + title + id
  for block in jsonText:gmatch('"kind":"track"(.-)"waveform_url"') do
    local tid   = block:match('"id":(%d+)')
    local title = block:match('"title":"(.-)"')
    local prog  = block:match('"url":"(https://api%-v2%.soundcloud%.com/media/soundcloud:tracks:[^"]+/stream/progressive)"')
    local auth  = block:match('"track_authorization":"([^"]*)"')
    if tid and title and prog then
      title = title:gsub('\\u0026', '&'):gsub('\\"', '"'):gsub('\\/', '/')
      tracks[#tracks + 1] = {
        id = tid,
        title = title,
        transcoding = prog,
        auth = auth or '',
      }
      if #tracks >= 10 then break end
    end
  end
  return tracks
end

function ZORO_MUSIC.playTrack(track)
  local UWR = safeUWR()
  if not UWR or not track or not track.transcoding or track.transcoding == '' then
    ZORO_MUSIC.status = 'Bài hát không có luồng phát'
    return
  end
  disposeReq(ZORO_MUSIC.streamInfoReq)
  disposeReq(ZORO_MUSIC.audioReq)
  ZORO_MUSIC.streamInfoReq = nil
  ZORO_MUSIC.audioReq = nil
  ZORO_MUSIC.pendingTrack = track
  ZORO_MUSIC.status = 'Đang tải: ' .. tostring(track.title or '')

  pcall(function()
    local cid = ZORO_MUSIC.clientId or 'iZIs9mchVcX5lhVRyQGGAYlNPVldzAoX'
    local sep = track.transcoding:find('?', 1, true) and '&' or '?'
    local url = track.transcoding .. sep .. 'client_id=' .. cid
    if track.auth and track.auth ~= '' then
      url = url .. '&track_authorization=' .. urlEncode(track.auth)
    end
    local req = UWR.Get(url)
    req.timeout = 10
    req:SendWebRequest()
    ZORO_MUSIC.streamInfoReq = req
  end)
end

function ZORO_MUSIC.tick()
  local UWR = safeUWR()
  local UE  = safeUE()
  if not UWR or not UE then return end

  -- 1. Poll search request
  if ZORO_MUSIC.searchReq then
    local done = false
    pcall(function() done = ZORO_MUSIC.searchReq.isDone end)
    if done then
      local req = ZORO_MUSIC.searchReq
      ZORO_MUSIC.searchReq = nil
      ZORO_MUSIC.isSearching = false
      local ok, err, body = pcall(function()
        return req.error, req.downloadHandler and req.downloadHandler.text or ''
      end)
      disposeReq(req)
      if ok and (not err or err == '') and type(body) == 'string' and body ~= '' then
        local parsed = parseSoundCloudTracks(body)
        ZORO_MUSIC.tracks = parsed
        ZORO_MUSIC.status = (#parsed > 0) and ('Tìm thấy ' .. #parsed .. ' bài') or 'Không tìm thấy bài phù hợp'
      else
        ZORO_MUSIC.status = 'Lỗi tìm nhạc: ' .. tostring(err or 'timeout')
      end
    end
  end

  -- 2. Poll stream URL resolution
  if ZORO_MUSIC.streamInfoReq then
    local done = false
    pcall(function() done = ZORO_MUSIC.streamInfoReq.isDone end)
    if done then
      local req = ZORO_MUSIC.streamInfoReq
      ZORO_MUSIC.streamInfoReq = nil
      local ok, err, body = pcall(function()
        return req.error, req.downloadHandler and req.downloadHandler.text or ''
      end)
      disposeReq(req)
      local mediaUrl = (ok and type(body) == 'string') and body:match('"url":"(https://[^"]+)"') or nil
      if mediaUrl then
        mediaUrl = mediaUrl:gsub('\\u0026', '&'):gsub('\\/', '/')
        pcall(function()
          local areq = CS.UnityEngine.Networking.UnityWebRequestMultimedia.GetAudioClip(mediaUrl, UE.AudioType.MPEG)
          areq.timeout = 15
          areq:SendWebRequest()
          ZORO_MUSIC.audioReq = areq
        end)
      else
        ZORO_MUSIC.status = 'Không lấy được link phát' .. (err and (': ' .. tostring(err)) or '')
      end
    end
  end

  -- 3. Poll AudioClip download
  if ZORO_MUSIC.audioReq then
    local done = false
    pcall(function() done = ZORO_MUSIC.audioReq.isDone end)
    if done then
      local req = ZORO_MUSIC.audioReq
      ZORO_MUSIC.audioReq = nil
      pcall(function()
        local err = req.error
        if not err or err == '' then
          local clip = CS.UnityEngine.Networking.DownloadHandlerAudioClip.GetContent(req)
          local src = ensureAudioSource()
          if src and clip then
            src.clip = clip
            src.volume = ZORO_MUSIC.volume
            src:Play()
            ZORO_MUSIC.currentTrack = ZORO_MUSIC.pendingTrack
            ZORO_MUSIC.isPlaying = true
            ZORO_MUSIC.status = 'Đang phát: ' .. tostring(ZORO_MUSIC.currentTrack and ZORO_MUSIC.currentTrack.title or '')
          else
            ZORO_MUSIC.status = 'Lỗi tạo AudioSource'
          end
        else
          ZORO_MUSIC.status = 'Lỗi tải âm thanh: ' .. tostring(err)
        end
      end)
      disposeReq(req)
    end
  end
end

loadPrefs()
return ZORO_MUSIC
