local ADDON_NAME, ns = ...

local CHECK_INTERVAL = 5
local STABLE_CHECKS = 2 -- the same weather must persist this many checks, so fading transitions don't trigger prompts
local DENSITY_STEPS = 4 -- density is bucketed in 1/DENSITY_STEPS increments -- MAYBE REVISIT LATER, I THINK WE MIGHT WANT TO HAVE AS INNITIAL INFORMATION AS POSSIBLE TO ENABLE PRECISION

local skipped = {} -- keys skipped this session, asked again after a reload/relog
local pendingKey, stableChecks

local function GetStore()
    KTWA = KTWA or {}
    KTWA.observations = KTWA.observations or {}
    return KTWA.observations
end

local PROJECT_NAMES = {
    [1] = "Retail",
    [2] = "Classic Era",
    [5] = "Burning Crusade Classic",
    [11] = "Wrath Classic",
    [14] = "Cataclysm Classic",
    [19] = "Mists Classic",
}

-- check which game it's running on
local function GetClientInfo()
    local version, build, _, tocVersion = GetBuildInfo()
    local projectID = WOW_PROJECT_ID
    return {
        project = PROJECT_NAMES[projectID] or ("Unknown (" .. tostring(projectID) .. ")"),
        projectID = projectID,
        version = version,
        build = build,
        tocVersion = tocVersion,
        season = C_Seasons and C_Seasons.HasActiveSeason and C_Seasons.HasActiveSeason() and C_Seasons.GetActiveSeason() or nil,
    }
end

-- reamlm date
local function ServerTimestamp()
    local t = C_DateAndTime.GetCurrentCalendarTime()
    return ("%04d-%02d-%02d %02d:%02d"):format(t.year, t.month, t.monthDay, t.hour, t.minute)
end

-- find closest report and show the context
local function FindReportedRecord(ctx)
    local store = GetStore()
    local exact = store[ctx.key]
    if exact and #exact.reports > 0 then
        return exact
    end

    local best, bestScore
    for _, record in pairs(store) do
        if record.mapID == ctx.mapID and record.weatherType == ctx.weatherType and #record.reports > 0 then
            local diff = math.abs(record.hour - ctx.hour)
            diff = math.min(diff, 24 - diff)
            if diff <= 1 then
                local score = diff + math.abs((record.density or 0) - ctx.densityBucket)
                if not bestScore or score < bestScore then
                    best, bestScore = record, score
                end
            end
        end
    end
    return best
end

-- ignore the weather in instances etc.
local function GetContext()
    local _, instanceType = IsInInstance()
    if instanceType ~= "none" then
        return nil
    end
    local mapID = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
    if not mapID then
        return nil
    end
    local weatherName, density, weatherType = ns.GetWeather()
    if not weatherType then
        return nil
    end

    local mapInfo = C_Map.GetMapInfo and C_Map.GetMapInfo(mapID)
    local hour, minute = GetGameTime()
    local bucket = math.floor((density or 0) * DENSITY_STEPS + 0.5)
    return {
        key = ("%d:%d:%d:%02d"):format(mapID, weatherType, bucket, hour),
        mapID = mapID,
        zone = mapInfo and mapInfo.name or GetRealZoneText(),
        weatherType = weatherType,
        weatherName = weatherName,
        density = density or 0,
        densityBucket = bucket / DENSITY_STEPS,
        hour = hour,
        minute = minute,
    }
end

local function GetRecord(ctx)
    local store = GetStore()
    local record = store[ctx.key]
    if not record then
        record = {
            mapID = ctx.mapID,
            zone = ctx.zone,
            weatherType = ctx.weatherType,
            weatherName = ctx.weatherName,
            density = ctx.densityBucket,
            hour = ctx.hour,
            reports = {},
        }
        store[ctx.key] = record
    end
    return record
end

-- Report window

local dialog = CreateFrame("Frame", "KTWAObservationFrame", UIParent, "BackdropTemplate")
dialog:SetSize(340, 230)
dialog:SetPoint("CENTER", 0, 120)
dialog:SetFrameStrata("DIALOG")
dialog:SetClampedToScreen(true)
dialog:SetMovable(true)
dialog:EnableMouse(true)
dialog:RegisterForDrag("LeftButton")
dialog:SetBackdrop({
    bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
    edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
    tile = true, tileSize = 32, edgeSize = 32,
    insets = { left = 8, right = 8, top = 8, bottom = 8 },
})
dialog:Hide()
dialog:SetScript("OnDragStart", dialog.StartMoving)
dialog:SetScript("OnDragStop", dialog.StopMovingOrSizing)
tinsert(UISpecialFrames, "KTWAObservationFrame") -- Escape closes the window, which counts as Skip

local title = dialog:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
title:SetPoint("TOP", 0, -16)
title:SetText("New weather observation")

local summary = dialog:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
summary:SetPoint("TOP", title, "BOTTOM", 0, -6)
summary:SetWidth(300)

local function CreateLabel(text)
    local label = dialog:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    label:SetText(text)
    return label
end

local function CreateEditBox(anchor, maxLetters)
    local box = CreateFrame("EditBox", nil, dialog, "InputBoxTemplate")
    box:SetSize(280, 20)
    box:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 6, -2)
    box:SetAutoFocus(false)
    box:SetMaxLetters(maxLetters)
    box:SetScript("OnEscapePressed", function()
        dialog:Hide()
    end)
    box:SetScript("OnEnterPressed", box.ClearFocus)
    return box
end

local temperatureLabel = CreateLabel("What is the estimate temperature:")
temperatureLabel:SetPoint("TOPLEFT", dialog, "TOPLEFT", 20, -70)
local temperatureBox = CreateEditBox(temperatureLabel, 20)

local looksLabel = CreateLabel("What does the weather look like:")
looksLabel:SetPoint("TOPLEFT", temperatureBox, "BOTTOMLEFT", -6, -10)
local looksBox = CreateEditBox(looksLabel, 100)

local notesLabel = CreateLabel("Any additional info:")
notesLabel:SetPoint("TOPLEFT", looksBox, "BOTTOMLEFT", -6, -10)
local notesBox = CreateEditBox(notesLabel, 250)

local function Submit()
    local temperature = tonumber(strtrim(temperatureBox:GetText()):match("^(-?%d+%.?%d*)"))
    if not temperature then
        print("|cff66ccffKTWA:|r please enter the estimated temperature as a number, or press Skip.")
        return
    end

    local ctx = dialog.context
    table.insert(GetRecord(ctx).reports, {
        weatherType = ctx.weatherType,
        weatherName = ctx.weatherName,
        density = ctx.density,
        temperature = temperature,
        unit = KTWA.unit,
        looks = strtrim(looksBox:GetText()),
        notes = strtrim(notesBox:GetText()),
        serverTime = ServerTimestamp(),
        locale = GetLocale(),
        client = GetClientInfo().project,
    })
    dialog.submitted = true
    dialog:Hide()
    print(("|cff66ccffKTWA:|r saved %s observation for %s (%02d:00)."):format(ctx.weatherName, ctx.zone or "?", ctx.hour))
end

local submitButton = CreateFrame("Button", nil, dialog, "UIPanelButtonTemplate")
submitButton:SetSize(100, 24)
submitButton:SetPoint("BOTTOMRIGHT", dialog, "BOTTOM", -6, 18)
submitButton:SetText("Submit")
submitButton:SetScript("OnClick", Submit)

local skipButton = CreateFrame("Button", nil, dialog, "UIPanelButtonTemplate")
skipButton:SetSize(100, 24)
skipButton:SetPoint("BOTTOMLEFT", dialog, "BOTTOM", 6, 18)
skipButton:SetText("Skip")
skipButton:SetScript("OnClick", function()
    dialog:Hide()
end)

dialog:SetScript("OnHide", function(self)
    -- if skip is pressed don't write report
    if not self.submitted and self.context then
        skipped[self.context.key] = true
    end
    self.submitted = false
end)

local function ShowDialog(ctx)
    dialog.context = ctx
    dialog.submitted = false
    summary:SetText(("%s - %s, density %.2f, %02d:00 server time"):format(ctx.zone or "?", ctx.weatherName, ctx.density, ctx.hour))
    temperatureLabel:SetText(("What is the estimate temperature (°%s):"):format(KTWA.unit))
    temperatureBox:SetText("")
    looksBox:SetText("")
    notesBox:SetText("")
    dialog:Show()
end

-- Temperature unit prompt

local unitDialog = CreateFrame("Frame", "KTWAUnitFrame", UIParent, "BackdropTemplate")
unitDialog:SetSize(320, 110)
unitDialog:SetPoint("CENTER", 0, 120)
unitDialog:SetFrameStrata("DIALOG")
unitDialog:SetClampedToScreen(true)
unitDialog:SetMovable(true)
unitDialog:EnableMouse(true)
unitDialog:RegisterForDrag("LeftButton")
unitDialog:SetBackdrop(dialog:GetBackdrop())
unitDialog:Hide()
unitDialog:SetScript("OnDragStart", unitDialog.StartMoving)
unitDialog:SetScript("OnDragStop", unitDialog.StopMovingOrSizing)

local unitText = unitDialog:CreateFontString(nil, "OVERLAY", "GameFontNormal")
unitText:SetPoint("TOP", 0, -22)
unitText:SetWidth(280)
unitText:SetText("Which temperature unit do you want to use for weather reports?")

local function CreateUnitButton(unit, label, point, offsetX)
    local button = CreateFrame("Button", nil, unitDialog, "UIPanelButtonTemplate")
    button:SetSize(120, 24)
    button:SetPoint(point, unitDialog, "BOTTOM", offsetX, 18)
    button:SetText(label)
    button:SetScript("OnClick", function()
        KTWA.unit = unit
        unitDialog:Hide()
    end)
end
CreateUnitButton("C", "Celsius (°C)", "BOTTOMRIGHT", -6)
CreateUnitButton("F", "Fahrenheit (°F)", "BOTTOMLEFT", 6)

-- Observation loop

local function Check()
    if unitDialog:IsShown() or dialog:IsShown() or InCombatLockdown() then
        return
    end
    if not KTWA.unit then
        unitDialog:Show()
        return
    end

    local ctx = GetContext()
    if not ctx then
        pendingKey, stableChecks = nil, 0
        return
    end

    if ctx.key ~= pendingKey then
        pendingKey, stableChecks = ctx.key, 1
        return
    end
    stableChecks = stableChecks + 1
    if stableChecks < STABLE_CHECKS then
        return
    end

    local record = GetStore()[ctx.key]
    if not (record and #record.reports > 0) and not skipped[ctx.key] then
        ShowDialog(ctx)
    end
end

-- on demand report with /KTWA report
function ns.ChooseUnit()
    unitDialog:Show()
end

function ns.ShowReport()
    if not KTWA.unit then
        unitDialog:Show()
        return
    end
    local ctx = GetContext()
    if not ctx then
        print("|cff66ccffKTWA:|r can't report here - reports need the open world with a known map and weather.")
        return
    end
    ShowDialog(ctx)
end

-- show the "feels like" temperature and details
function ns.GetFeelsLike()
    local ctx = GetContext()
    local record = ctx and FindReportedRecord(ctx)
    if not record then
        return "no data"
    end
    local report = record.reports[#record.reports]
    local temperature = report.unit and ("%s°%s"):format(report.temperature, report.unit) or tostring(report.temperature)
    local details = {}
    for _, text in ipairs({ report.looks or "", report.notes or "" }) do
        if text ~= "" then
            details[#details + 1] = text
        end
    end
    if #details == 0 then
        return temperature
    end
    return temperature .. " | " .. table.concat(details, ", ")
end

-- temporary temperature reading from collected observations, will eventually fetch our collected data
-- displaed in top right corner of the widget
-- let' see if it works kek

function ns.GetReportedTemperature()
    local ctx = GetContext()
    local record = ctx and FindReportedRecord(ctx)
    if not record then
        return "No data"
    end

    local report = record.reports[#record.reports]
    if report.unit then
        return ("%s°%s"):format(report.temperature, report.unit)
    end
    return tostring(report.temperature)
end

function ns.GetSignificantInfo()
    local ctx = GetContext()
    local record = ctx and FindReportedRecord(ctx)
    if not record then
        return ""
    end

    local report = record.reports[#record.reports]
    local details = {}
    for _, text in ipairs({ report.looks or "", report.notes or "" }) do
        if text ~= "" then
            details[#details + 1] = text
        end
    end
    return table.concat(details, ", ")
end

-- logging of all visited zones to know their map IDs and name, some zones will likely have different IDs between retail and forever
-- this way we can keep track of which zones we still need data from etc.
local function LogZone()
    local mapID = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
    if not mapID then
        return
    end
    local mapInfo = C_Map.GetMapInfo and C_Map.GetMapInfo(mapID)
    local name = mapInfo and mapInfo.name
    if not name or name == "" then
        return
    end

    KTWA.zones = KTWA.zones or {}
    local zone = KTWA.zones[mapID]
    if not zone then
        zone = { name = name, firstVisited = ServerTimestamp() }
        KTWA.zones[mapID] = zone
    end
    zone.name = name
    if select(2, IsInInstance()) ~= "none" then
        zone.instance = true
    end
end

local events = CreateFrame("Frame")
events:RegisterEvent("PLAYER_LOGIN")
events:SetScript("OnEvent", function()
    GetStore()
    KTWA.locale = GetLocale() -- so we know what lang set the client uses
    KTWA.client = GetClientInfo()
    C_Timer.NewTicker(CHECK_INTERVAL, function()
        LogZone()
        Check()
    end)
end)
