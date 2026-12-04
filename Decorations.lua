local ADDON_NAME, ns = ...

local DECORATION_PATH = "Interface\\AddOns\\" .. ADDON_NAME .. "\\icons\\zones\\"

local leftDecoration
local rightDecoration
local currentDecoration

function ns.CreateDecorations(widget)
    leftDecoration = widget:CreateTexture(nil, "ARTWORK")
    leftDecoration:SetPoint("RIGHT", widget, "LEFT", 0, 0)
    leftDecoration:SetSize(30, 66)
    leftDecoration:Hide()

    rightDecoration = widget:CreateTexture(nil, "ARTWORK")
    rightDecoration:SetPoint("LEFT", widget, "RIGHT", 0, 0)
    rightDecoration:SetSize(30, 66)
    rightDecoration:SetTexCoord(1, 0, 0, 1)
    rightDecoration:Hide()
end

function ns.RefreshDecorations(zoneID)
    if not leftDecoration or not rightDecoration then
        return
    end

    local decoration
    for _, entry in pairs(ns.decorations or {}) do
        if entry.zone == zoneID then
            decoration = entry
            break
        end
    end

    if not decoration then
        currentDecoration = nil
        leftDecoration:Hide()
        rightDecoration:Hide()
        return
    end

    if currentDecoration ~= decoration.file then
        local texture = DECORATION_PATH .. decoration.file
        leftDecoration:SetTexture(texture)
        rightDecoration:SetTexture(texture)
        currentDecoration = decoration.file
    end

    leftDecoration:Show()
    rightDecoration:Show()
end