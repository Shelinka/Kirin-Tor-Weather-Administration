local ADDON_NAME, ns = ...

local UPDATE_INTERVAL = 1
local DEFAULT_POINT = { "CENTER", "UIParent", "CENTER", 0, 0 }

-- TODO: either make a font, which is unrealistic or figure out if this is something i wanna use instead of Blizz's default options
local WIDGET_FONT = "Interface\\AddOns\\" .. ADDON_NAME .. "\\fonts\\PixelDigivolve.ttf" -- https://www.fontspace.com/pixel-digivolve-font-f22012
local WIDGET_LOCATION_FONT_SIZE = 24
local WIDGET_SMALL_FONT_SIZE = 20
ns.WIDGET_FONT = WIDGET_FONT

local WEATHER_NAMES = {
    [0] = "Clear",
    [1] = "Rain",
    [2] = "Snow",
    [3] = "Sandstorm",
    [4] = "Miscellaneous",
}

local widget = CreateFrame("Frame", "KTWAFrame", UIParent)
widget:SetSize(280, 66)
widget:SetFrameStrata("MEDIUM")
widget:SetClampedToScreen(true)
widget:SetMovable(true)
widget:EnableMouse(true)
widget:RegisterForDrag("LeftButton")

local function GetHexColor(hex)
    local color = hex:gsub("#", "")
    return
        tonumber(color:sub(1, 2), 16) / 255,
        tonumber(color:sub(3, 4), 16) / 255,
        tonumber(color:sub(5, 6), 16) / 255
end

local function SetBGHexColor(texture, hex, alpha)
    local red, green, blue = GetHexColor(hex)
    texture:SetColorTexture(red, green, blue, alpha or 1)
end
ns.SetBGHexColor = SetBGHexColor

function ns.SetTextHexColor(fontString, hex, alpha)
    local red, green, blue = GetHexColor(hex)
    fontString:SetTextColor(red, green, blue, alpha or 1)
end

local background = widget:CreateTexture(nil, "BACKGROUND")
background:SetAllPoints(widget)
SetBGHexColor(background, "#000000", 0.1) -- bg color and opacity

local border = ns.CreateWidgetFrame(widget)

ns.AttachCompanion(widget, border)
ns.CreatePortal(widget)
ns.CreateDecorations(widget)
ns.CreateSettings(widget)

local function CreateText(point, relativePoint, x, y, fontSize, justifyH)
    local text = widget:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    text:SetFont(WIDGET_FONT, fontSize, "")
    text:SetPoint(point, widget, relativePoint, x, y)
    text:SetJustifyH(justifyH)
    text:SetWordWrap(false)
    return text
end

local locationText = CreateText("TOPLEFT", "TOPLEFT", 2, -2, WIDGET_LOCATION_FONT_SIZE, "LEFT")
local timeText = CreateText("BOTTOMLEFT", "BOTTOMLEFT", 2, 2, WIDGET_SMALL_FONT_SIZE, "LEFT")
local temperatureText = CreateText("TOPRIGHT", "TOPRIGHT", -2, -2, WIDGET_LOCATION_FONT_SIZE, "RIGHT")
local weatherNameText = CreateText("TOP", "TOP", 0, -2, WIDGET_LOCATION_FONT_SIZE, "CENTER")
local advisoryText = CreateText("BOTTOM", "BOTTOM", 0, 2, WIDGET_SMALL_FONT_SIZE, "CENTER")

locationText:SetWidth(90)
temperatureText:SetWidth(90)
weatherNameText:SetWidth(100)
timeText:SetWidth(90)
advisoryText:SetWidth(100)

local SNOW = 2
local WEATHER_ICON_PATH = "Interface\\AddOns\\" .. ADDON_NAME .. "\\icons\\weather\\"
local SNOWFLAKE_FRAMES = { WEATHER_ICON_PATH .. "snowflake_base", WEATHER_ICON_PATH .. "snowflake_blue" }

local snowflake = widget:CreateTexture(nil, "OVERLAY")
snowflake:SetSize(32, 32)
snowflake:SetPoint("BOTTOMRIGHT", widget, "BOTTOMRIGHT", -2, 2)
snowflake:Hide()

local snowflakeFrame = 1

local function UpdateSnowflake(isSnowing)
    if not isSnowing then
        snowflake:Hide()
        return
    end
    snowflakeFrame = 3 - snowflakeFrame
    snowflake:SetTexture(SNOWFLAKE_FRAMES[snowflakeFrame])
    snowflake:Show()
end

local RAIN = 1
local RAIN_FRAMES = { WEATHER_ICON_PATH .. "rain_1", WEATHER_ICON_PATH .. "rain_2" }

local raindrop = widget:CreateTexture(nil, "OVERLAY")
raindrop:SetSize(32, 32)
raindrop:SetPoint("BOTTOMRIGHT", widget, "BOTTOMRIGHT", -2, 2)
raindrop:Hide()

local raindropFrame = 1

local function UpdateRaindrop(isRaining)
    if not isRaining then
        raindrop:Hide()
        return
    end
    raindropFrame = 3 - raindropFrame
    raindrop:SetTexture(RAIN_FRAMES[raindropFrame])
    raindrop:Show()
end

local CLEAR = 0
local CLEAR_FRAMES_DAY = { WEATHER_ICON_PATH .. "sun_shine", WEATHER_ICON_PATH .. "sun_shine_more" }
local CLEAR_FRAMES_NIGHT = { WEATHER_ICON_PATH .. "moon_shine", WEATHER_ICON_PATH .. "moon_shine_more" }

-- Oh, moons! Did I overdo that? 
local function IsNight()
    local hour = GetGameTime()
    return hour >= 20 or hour < 6
end

local clearframe = widget:CreateTexture(nil, "OVERLAY")
clearframe:SetSize(32, 32)
clearframe:SetPoint("BOTTOMRIGHT", widget, "BOTTOMRIGHT", -2, 2)
clearframe:Hide()

local clearframeFrame = 1

local function UpdateClearframe(isClear)
    if not isClear then
        clearframe:Hide()
        return
    end
    clearframeFrame = 3 - clearframeFrame
    local frames = IsNight() and CLEAR_FRAMES_NIGHT or CLEAR_FRAMES_DAY
    clearframe:SetTexture(frames[clearframeFrame])
    clearframe:Show()
end



local function GetWeather()
    local weatherType, intensity
    if C_Weather and C_Weather.GetCurrentWeather then
        local ok, info = pcall(C_Weather.GetCurrentWeather)
        if ok and type(info) == "table" then
            weatherType = info.type or 0
            intensity = info.intensity or 0
        end
    end
    if not weatherType then
        intensity = tonumber(GetCVar("weatherDensity"))
    end
    return WEATHER_NAMES[weatherType] or "Unknown", intensity, weatherType
end

ns.GetWeather = GetWeather

local function GetLocation()
    local instanceName, instanceType, _, _, _, _, _, instanceID = GetInstanceInfo()
    if instanceType and instanceType ~= "none" and instanceName and instanceName ~= "" then
        return instanceName, instanceID
    end
    local zone = GetRealZoneText()
    if not zone or zone == "" then
        zone = GetZoneText()
    end
    local mapID = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
    return zone, mapID or instanceID
end

local function Refresh()
    timeText:SetText(("%02d:%02d"):format(GetGameTime()))

    local weather, density, weatherType = GetWeather()
    weatherNameText:SetText(weather)
    UpdateSnowflake(weatherType == SNOW)
    UpdateRaindrop(weatherType == RAIN)
    UpdateClearframe(weatherType == CLEAR)

    local name, id = GetLocation()
    locationText:SetText(name or "?")
    ns.RefreshDecorations(id)

    temperatureText:SetText(ns.GetReportedTemperature and ns.GetReportedTemperature() or "No data")
    advisoryText:SetText(ns.GetSignificantInfo and ns.GetSignificantInfo() or "")
    ns.RefreshPortal()
end


local elapsed = 0
widget:SetScript("OnUpdate", function(_, dt)
    ns.UpdatePortal(dt)
    elapsed = elapsed + dt
    if elapsed >= UPDATE_INTERVAL then
        elapsed = 0
        Refresh()
    end
end)

widget:SetScript("OnDragStart", function(self)
    self:StartMoving()
end)

widget:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
    local point, _, relativePoint, x, y = self:GetPoint()
    KTWA.position = { point, "UIParent", relativePoint, x, y }
end)

widget:RegisterEvent("ADDON_LOADED")
widget:SetScript("OnEvent", function(self, event, addon)
    if addon ~= ADDON_NAME then
        return
    end
    self:UnregisterEvent(event)
    KTWA = KTWA or {}
    local p = KTWA.position or DEFAULT_POINT
    self:ClearAllPoints()
    self:SetPoint(p[1], p[2], p[3], p[4], p[5])
    if not ns.SelectCompanion(KTWA.companion or "Finnegan2") then
        ns.SelectCompanion("Finnegan2")
    end
    ns.RefreshSettings()
    Refresh()
end)

SlashCmdList["KTWA"] = function(msg)
    msg = strtrim(msg or ""):lower()
    if msg == "reset" then
        KTWA.position = nil
        widget:ClearAllPoints()
        widget:SetPoint(unpack(DEFAULT_POINT))
    elseif msg == "report" then
        ns.ShowReport()
    elseif msg == "unit" then
        ns.ChooseUnit()
    else
        widget:SetShown(not widget:IsShown())
    end
end
SLASH_KTWA1 = "/ktwa"
