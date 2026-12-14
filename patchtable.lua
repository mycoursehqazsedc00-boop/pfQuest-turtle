-- Initialize all static variables
local loc = GetLocale()
local dbs = { "items", "quests", "quests-itemreq", "objects", "units", "zones", "professions", "areatrigger", "refloot" }
local noloc = { "items", "quests", "objects", "units" }

-- Patch databases to merge TurtleWoW data
local function patchtable(base, diff)
  for k, v in pairs(diff) do
    if type(v) == "string" and v == "_" then
      base[k] = nil
    else
      base[k] = v
    end
  end
end

-- Detect a typo from old clients and re-apply the typo to the zones table
-- This is a workaround which is required until all clients are updated
for id, name in pairs({GetMapZones(2)}) do
  if name == "Northwind " then
    pfDB["zones"]["enUS-turtle"][5581] = "Northwind "
  end
end

-- Count TurtleWoW quests before freeing diff tables
local turtleQuestCount = 0
if pfDB["quests"] and pfDB["quests"]["data-turtle"] then
  for _ in pairs(pfDB["quests"]["data-turtle"]) do
    turtleQuestCount = turtleQuestCount + 1
  end
end

local loc_core, loc_update
for _, db in pairs(dbs) do
  if pfDB[db]["data-turtle"] then
    patchtable(pfDB[db]["data"], pfDB[db]["data-turtle"])
    -- Free merged diff table (keep empty sentinel on quests for third-party detection)
    pfDB[db]["data-turtle"] = (db == "quests") and {} or nil
  end

  for locale, _ in pairs(pfDB.locales) do
    local tkey = locale .. "-turtle"
    if pfDB[db][locale] and pfDB[db][tkey] then
      loc_update = pfDB[db][tkey] or pfDB[db]["enUS-turtle"]
      patchtable(pfDB[db][locale], loc_update)
    end
  end
end

loc_core = pfDB["professions"][loc] or pfDB["professions"]["enUS"]
loc_update = pfDB["professions"][loc.."-turtle"] or pfDB["professions"]["enUS-turtle"]
if loc_update then patchtable(loc_core, loc_update) end

-- Free merged locale diff tables to save memory
local turtle_locales = { "enUS", "deDE", "esES", "ptBR", "zhCN", "ruRU" }
for _, db in pairs(dbs) do
  if pfDB[db] then
    for _, lcode in pairs(turtle_locales) do
      pfDB[db][lcode .. "-turtle"] = nil
    end
  end
end

-- ClassicAPI: let pfQuest read live WorldMapArea.dbc sizes via C_Map.GetMapWorldSize
-- instead of overwriting pfDB["minimap"] with static minimap-turtle entries (which also
-- avoids swapped height/width values on 1.18.x maps). Fallback to minimap-turtle if absent.
if pfDB["minimap-turtle"] then
  if not (C_Map and C_Map.GetMapWorldSize) then
    patchtable(pfDB["minimap"], pfDB["minimap-turtle"])
  end
  pfDB["minimap-turtle"] = nil
end
if pfDB["meta-turtle"] then
  patchtable(pfDB["meta"], pfDB["meta-turtle"])
  pfDB["meta-turtle"] = nil
end

-- Detect german client patch and switch some databases
if TURTLE_DE_PATCH then
  pfDB["zones"]["loc"] = pfDB["zones"]["deDE"] or pfDB["zones"]["enUS"]
  pfDB["professions"]["loc"] = pfDB["professions"]["deDE"] or pfDB["professions"]["enUS"]
end

-- Update bitmasks to include custom races
if pfDB.bitraces then
  pfDB.bitraces[256] = "Goblin"
  pfDB.bitraces[512] = "BloodElf"
end

-- Use turtle-wow database url
pfQuest.dburl = "https://database.turtlecraft.gg/?quest="

-- Disable Minimap in custom dungeon maps
function pfMap:HasMinimap(map_id)
  -- disable dungeon minimap
  local has_minimap = not IsInInstance()

  -- enable dungeon minimap if continent is less then 3 (e.g AV)
  if IsInInstance() and GetCurrentMapContinent() < 3 then
    has_minimap = true
  end

  return has_minimap
end

-- Reload all pfQuest internal database shortcuts
pfDatabase:Reload()

-- Clean phantom dungeon zone IDs from live C_Map.GetAreas() tables (pfDB["zones"]["loc"]/["revloc"])
-- so GetMapIDByName always resolves to the functional dungeon ID with real NPC/object coords.
do
  local phantom_to_real = {
    [5600] = 5601, -- Dragonmaw Retreat
    [5098] = 5103, -- Hateforge Quarry
    [5550] = 5639, -- Ruins of Grim Batol
    [5132] = 209,  -- Shadowfang Keep
    [5150] = 209,
    [5161] = 209,
    [5169] = 209,
    [5173] = 209,
    [5177] = 209,
    [5138] = 1581, -- The Deadmines
    [5139] = 1583, -- Blackrock Spire
    [5155] = 1583,
    [5164] = 1583,
    [5170] = 1583,
    [5178] = 1583,
    [5140] = 1584, -- Blackrock Depths
  }
  local zloc = pfDB["zones"] and pfDB["zones"]["loc"]
  local zrev = pfDB["zones"] and pfDB["zones"]["revloc"]
  if zloc then
    for pid, realId in pairs(phantom_to_real) do
      local pname = zloc[pid]
      zloc[pid] = nil
      if zrev and pname and zrev[pname] == pid then
        zrev[pname] = realId
      end
    end
  end
end

local function strsplit(delimiter, subject)
  if not subject then return nil end
  local delimiter, fields = delimiter or ":", {}
  local pattern = string.format("([^%s]+)", delimiter)
  string.gsub(subject, pattern, function(c) fields[table.getn(fields)+1] = c end)
  return unpack(fields)
end

-- Complete quest id including all pre quests
local function complete(history, qid)
  -- ignore empty or broken questid
  if not qid or not tonumber(qid) then return end

  -- mark quest as complete
  local time = pfQuest_history[qid] and pfQuest_history[qid][1] or 0
  local level = pfQuest_history[qid] and pfQuest_history[qid][2] or 0
  history[qid] = { time, level }

  -- complete all quests that are closed by the selcted one
  local close = pfDB["quests"]["data"][qid] and pfDB["quests"]["data"][qid]["close"]
  if close then
    for _, qid in pairs(close) do
      if not history[qid] then complete(history, qid) end
    end
  end

  -- make sure all prequests are marked as done aswell
  local prequests = pfDB["quests"]["data"][qid] and pfDB["quests"]["data"][qid]["pre"]
  if prequests then
    for _, qid in pairs(prequests) do
      if not history[qid] then complete(history, qid) end
    end
  end
end

-- Temporary workaround for a faction group translation error

-- Add function to query for quest completion.
-- Prefers ClassicAPI's native Turtle WoW completed-quest API (QueryQuestsCompleted /
-- QUEST_QUERY_COMPLETE / GetQuestsCompleted - works without a guild and returns
-- immediately when the server responds), while preserving pfQuest-turtle's pre/close
-- chain completion logic. Falls back to the legacy .queststatus guild chat query
-- when ClassicAPI's QueryQuestsCompleted is unavailable.
local query = CreateFrame("Frame")
query:Hide()

local function apply_completed_history(history)
  local count = 0
  for qid in pairs(history) do count = count + 1 end
  DEFAULT_CHAT_FRAME:AddMessage("|cff33ffccpf|cffffffffQuest|r: A total of " .. count .. " quests have been marked as completed.")
  pfQuest_history = history
  pfQuest:ResetAll()
end

query:SetScript("OnEvent", function()
  if event == "QUEST_QUERY_COMPLETE" then
    this:UnregisterEvent("QUEST_QUERY_COMPLETE")
    local completed = GetQuestsCompleted and GetQuestsCompleted()
    if type(completed) == "table" then
      local history = {}
      for qid in pairs(completed) do
        complete(history, tonumber(qid))
      end
      apply_completed_history(history)
    end
  elseif event == "CHAT_MSG_ADDON" and arg1 == "TWQUEST" then
    for _, qid in pairs({strsplit(" ", arg2)}) do
      complete(this.history, tonumber(qid))
    end
  end
end)

query:SetScript("OnShow", function()
  this.history = {}
  this.time = GetTime()
  this:RegisterEvent("CHAT_MSG_ADDON")
  SendChatMessage(".queststatus", "GUILD")
end)

query:SetScript("OnHide", function()
  this:UnregisterEvent("CHAT_MSG_ADDON")
  if this.history then
    apply_completed_history(this.history)
    this.history = nil
  end
end)

query:SetScript("OnUpdate", function()
  if GetTime() > this.time + 3 then this:Hide() end
end)

function pfDatabase:QueryServer()
  DEFAULT_CHAT_FRAME:AddMessage("|cff33ffccpf|cffffffffQuest|r: Receiving quest data from server...")
  if type(QueryQuestsCompleted) == "function" and type(GetQuestsCompleted) == "function" then
    query:RegisterEvent("QUEST_QUERY_COMPLETE")
    QueryQuestsCompleted()
  else
    query:Show()
  end
end

-- Automatically clear quest cache if new turtle quests have been found
local updatecheck = CreateFrame("Frame")
updatecheck:RegisterEvent("PLAYER_ENTERING_WORLD")
updatecheck:SetScript("OnEvent", function()
  if turtleQuestCount > 0 then
    pfQuest:Debug("TurtleWoW loaded with |cff33ffcc" .. turtleQuestCount .. "|r quests.")

    -- check if the last count differs to the current amount of quests
    if not pfQuest_turtlecount or pfQuest_turtlecount ~= turtleQuestCount then
      -- remove quest cache to force reinitialisation of all quests.
      pfQuest:Debug("New quests found. Reloading |cff33ffccCache|r")
      pfQuest_questcache = {}
    end

    -- write current count to the saved variable
    pfQuest_turtlecount = turtleQuestCount
  end
  this:UnregisterEvent("PLAYER_ENTERING_WORLD")
end)

-- Cached reverse-pre map (preId -> { nextQuestId, ... }) for O(1) chain lookups on hover.
local reversePreMap = nil
local function GetReversePreMap(qdata)
  if reversePreMap then return reversePreMap end
  reversePreMap = {}
  for qid, qd in pairs(qdata) do
    local pre = type(qd) == "table" and qd["pre"]
    if pre then
      for _, preId in pairs(pre) do
        local list = reversePreMap[preId]
        if not list then
          list = {}
          reversePreMap[preId] = list
        end
        table.insert(list, qid)
      end
    end
  end
  return reversePreMap
end

-- Returns the chain position and total length for a quest, or nil if not in a chain.
-- Walks backward via ["pre"] to the root, then forward via cached reversePreMap.
-- Guards against loops with a visited set. Only fires for same-name chains.
local function GetQuestChainInfo(id)
  local qdata = pfDB["quests"]["data"]
  local qloc  = pfDB["quests"]["loc"]
  if not qdata or not qloc then return nil end

  local name = qloc[id] and qloc[id]["T"]
  if not name then return nil end

  -- Walk backward to find the root (quest with no pre, or whose pre has a different name)
  local pos     = 1
  local visited = { [id] = true }
  local current = id
  while true do
    local pre = qdata[current] and qdata[current]["pre"]
    if not pre then break end
    -- use first pre-req only (handles convergent chains gracefully)
    local preId = pre[1]
    if not preId or visited[preId] then break end
    local preName = qloc[preId] and qloc[preId]["T"]
    if preName ~= name then break end  -- chain boundary: different quest name
    visited[preId] = true
    pos     = pos + 1
    current = preId
  end
  local root = current

  -- Walk forward from root using cached O(1) reversePreMap
  local revMap = GetReversePreMap(qdata)
  local chain  = { root }
  local seen   = { [root] = true }
  local tip    = root
  local safety = 0
  while safety < 20 do
    safety = safety + 1
    local found = nil
    local nextList = revMap[tip]
    if nextList then
      for _, qid in ipairs(nextList) do
        if not seen[qid] then
          local qname = qloc[qid] and qloc[qid]["T"]
          if qname == name then
            found = qid
            break
          end
        end
      end
    end
    if not found then break end
    seen[found] = true
    table.insert(chain, found)
    tip = found
  end

  local total = table.getn(chain)
  if total < 2 then return nil end  -- single quest, not a chain worth labelling
  -- find our position in the ordered chain
  for i, qid in ipairs(chain) do
    if qid == id then return i, total end
  end
  return pos, total
end

-- Extend ShowExtendedTooltip to append chain position and "Introduced in: X".
-- Uses ClassicAPI's hooksecurefunc when available, with manual wrap fallback.
local function OnShowExtendedTooltip(self, id, tooltip)
  local tt = tooltip or GameTooltip

  local part, total = GetQuestChainInfo(id)
  if part then
    tt:AddLine("|cffaaaaaa" .. "Part " .. part .. " of " .. total .. "|r")
  end

  local patch = pfDB["quests"]["patch"] and pfDB["quests"]["patch"][id]
  if patch then
    if not part then tt:AddLine(" ") end
    tt:AddLine("|cffaaaaaa" .. "Introduced in: " .. patch .. "|r")
  end

  if part or patch then tt:Show() end
end

if type(hooksecurefunc) == "function" then
  hooksecurefunc(pfDatabase, "ShowExtendedTooltip", OnShowExtendedTooltip)
else
  local _ShowExtendedTooltip = pfDatabase.ShowExtendedTooltip
  function pfDatabase:ShowExtendedTooltip(id, tooltip, parent, anchor, offx, offy)
    _ShowExtendedTooltip(self, id, tooltip, parent, anchor, offx, offy)
    OnShowExtendedTooltip(self, id, tooltip)
  end
end

-- Wraps GameTooltip:SetText to append " +" to the NPC name for elite/rare-elite.
-- Guarded to only fire when hovering a pfQuest units result button.
local _GameTooltipSetText = GameTooltip.SetText
function GameTooltip:SetText(text, r, g, b, a, wordWrap)
  local focus = GetMouseFocus()
  if focus and focus.pfResultButton and focus.btype == "units" and focus.id then
    local rnk = pfDB["units"]["data"][focus.id] and pfDB["units"]["data"][focus.id]["rnk"]
    -- rnk "1" = elite, "2" = rare elite; both get a + on the name
    if (rnk == "1" or rnk == "2") and text == focus.name then
      text = text .. " +"
    end
  end
  _GameTooltipSetText(self, text, r, g, b, a, wordWrap)
end

-- Extend the NPC tooltip in the browser to append rank, coords (single-zone only)
-- and "Introduced in: X". Guarded against re-entrancy when hooksecurefunc calls Show.
local tooltipHookBusy = false
local function EnhanceUnitTooltip(self)
  if tooltipHookBusy then return end
  local focus = GetMouseFocus()
  if focus and focus.pfResultButton and focus.btype == "units" and focus.id then
    local id       = focus.id
    local unitData = pfDB["units"]["data"][id]
    local rnk      = unitData and unitData["rnk"]
    local added    = false

    -- "Rare" label: rnk "2" = rare elite, "4" = rare
    if rnk == "2" or rnk == "4" then
      self:AddLine("|cffc0c0c0Rare|r")
      added = true
    end

    -- Coords: only show when all spawn points are in exactly one zone
    if unitData and unitData["coords"] then
      local zoneId     = nil
      local singleZone = true
      local sumX, sumY, count = 0, 0, 0

      for _, c in pairs(unitData["coords"]) do
        local czone = c[3]
        if zoneId == nil then
          zoneId = czone
        elseif czone ~= zoneId then
          singleZone = false
          break
        end
        sumX  = sumX  + c[1]
        sumY  = sumY  + c[2]
        count = count + 1
      end

      if singleZone and count > 0 then
        local avgX = math.floor((sumX / count) * 10 + 0.5) / 10
        local avgY = math.floor((sumY / count) * 10 + 0.5) / 10
        self:AddLine("|cffaaaaaa" .. avgX .. ", " .. avgY .. "|r")
        added = true
      end
    end

    -- "Introduced in:" patch tag
    local patch = pfDB["units"]["patch"] and pfDB["units"]["patch"][id]
    if patch then
      self:AddLine(" ")
      self:AddLine("|cffaaaaaa" .. "Introduced in: " .. patch .. "|r")
      added = true
    end

    return added
  end
  return false
end

if type(hooksecurefunc) == "function" then
  hooksecurefunc(GameTooltip, "Show", function(self)
    if EnhanceUnitTooltip(self) then
      tooltipHookBusy = true
      self:Show()
      tooltipHookBusy = false
    end
  end)
else
  local _GameTooltipShow = GameTooltip.Show
  function GameTooltip:Show()
    EnhanceUnitTooltip(self)
    _GameTooltipShow(self)
  end
end
