local ADDON_NAME, ns = ...

local PROXIMITY_YARDS = 100
local PROXIMITY_UPDATE_INTERVAL = 1
local FRAME_DURATION = 0.5
local PORTAL_PATH = "Interface\\AddOns\\" .. ADDON_NAME .. "\\icons\\misc\\portal"
local PORTAL_FRAMES = { PORTAL_PATH .. "1", PORTAL_PATH .. "2" }

local portal
local portalFrame = 1
local frameElapsed = 0
local proximityElapsed = 0
local isNearby = false

local function GetNearbyInstance()
    local _, instanceType = GetInstanceInfo()
    if instanceType and instanceType ~= "none" then
        return nil
    end

    if not C_Map
        or not C_Map.GetBestMapForUnit
        or not C_Map.GetPlayerMapPosition
        or not C_Map.GetMapWorldSize
    then
        return nil
    end

    local mapID = C_Map.GetBestMapForUnit("player")
    local playerPosition = mapID and C_Map.GetPlayerMapPosition(mapID, "player")
    if not playerPosition or not playerPosition.GetXY then
        return nil
    end

    local mapWidth, mapHeight = C_Map.GetMapWorldSize(mapID)
    if not mapWidth or not mapHeight or mapWidth <= 0 or mapHeight <= 0 then
        return nil
    end

-- conversion of coords to xx yy instea dof default blizzard values    
    local playerX, playerY = playerPosition:GetXY()
    for name, instance in pairs(ns.instances or {}) do
        if instance.zone == mapID then
            local deltaX = (playerX - instance.x / 100) * mapWidth
            local deltaY = (playerY - instance.y / 100) * mapHeight
            local proximityYards = instance.proximity or PROXIMITY_YARDS
            if deltaX * deltaX + deltaY * deltaY <= proximityYards * proximityYards then
                return name, instance
            end
        end
    end
end

function ns.CreatePortal(widget)
    portal = widget:CreateTexture(nil, "OVERLAY")
    portal:SetSize(64, 64)
    portal:SetPoint("BOTTOMLEFT", widget, "TOPLEFT", 0, 4)
    portal:SetTexture(PORTAL_FRAMES[portalFrame])
    portal:Hide()
end

function ns.RefreshPortal()
    if not portal then
        return
    end

    local _, instance = GetNearbyInstance()
    isNearby = instance ~= nil
    portal:SetShown(isNearby)
    if not isNearby then
        frameElapsed = 0
        portalFrame = 1
        portal:SetTexture(PORTAL_FRAMES[portalFrame])
    end
end

function ns.UpdatePortal(elapsed)
    if not portal then
        return
    end

    proximityElapsed = proximityElapsed + elapsed
    if proximityElapsed >= PROXIMITY_UPDATE_INTERVAL then
        proximityElapsed = 0
        ns.RefreshPortal()
    end

    if not isNearby then
        return
    end

    frameElapsed = frameElapsed + elapsed
    if frameElapsed < FRAME_DURATION then
        return
    end

    frameElapsed = frameElapsed - FRAME_DURATION
    portalFrame = 3 - portalFrame
    portal:SetTexture(PORTAL_FRAMES[portalFrame])
end
