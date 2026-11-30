local ADDON_NAME, ns = ...

local UI_PATH = "Interface\\AddOns\\" .. ADDON_NAME .. "\\ui\\"
local ICON_PATH = "Interface\\AddOns\\" .. ADDON_NAME .. "\\icons\\"
local COMPANION_BUTTON_SIZE = 48
local COMPANION_BUTTON_GAP = 12

local companionButtons = {}

function ns.RefreshSettings()
    for _, button in ipairs(companionButtons) do
        button.selected:SetShown(button.companionName == KTWA.companion)
    end
end

function ns.CreateSettings(widget)
    local settings = CreateFrame("Frame", nil, widget)
    settings:SetSize(280, 66)
    settings:SetPoint("TOP", widget, "BOTTOM", 0, -10)
    settings:Hide()

    local background = settings:CreateTexture(nil, "BACKGROUND")
    background:SetAllPoints(settings)
    ns.SetBGHexColor(background, "#000000", 0.75)

    local border = settings:CreateTexture(nil, "ARTWORK")
    border:SetTexture(UI_PATH .. "frame_1")
    border:SetSize(286, 72)
    border:SetPoint("CENTER")

    local buttonsWidth = #ns.companions * COMPANION_BUTTON_SIZE + (#ns.companions - 1) * COMPANION_BUTTON_GAP
    for index, entry in ipairs(ns.companions) do
        local button = CreateFrame("Button", nil, settings)
        button.companionName = entry.name
        button:SetSize(COMPANION_BUTTON_SIZE, COMPANION_BUTTON_SIZE)
        button:SetPoint("LEFT", settings, "CENTER",
            -buttonsWidth / 2 + (index - 1) * (COMPANION_BUTTON_SIZE + COMPANION_BUTTON_GAP), 0)
        button:SetNormalTexture(entry.icon)
        button:SetHighlightTexture(entry.icon, "ADD")

        button.selected = button:CreateTexture(nil, "BACKGROUND")
        button.selected:SetAllPoints(button)
        ns.SetBGHexColor(button.selected, "#ffffff", 0.2)
        button.selected:Hide()

        button:SetScript("OnClick", function()
            if ns.SelectCompanion(entry.name) then
                ns.RefreshSettings()
            end
        end)
        button:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            GameTooltip:SetText(entry.name)
            GameTooltip:Show()
        end)
        button:SetScript("OnLeave", function()
            GameTooltip:Hide()
        end)
        companionButtons[index] = button
    end

    local gear = CreateFrame("Button", nil, widget)
    gear:SetSize(8, 8)
    gear:SetPoint("BOTTOMRIGHT", widget, "BOTTOMRIGHT", -2, -1)
    gear:SetNormalTexture(ICON_PATH .. "lc-s")
    gear:Hide()
    gear:SetScript("OnClick", function()
        settings:SetShown(not settings:IsShown())
    end)
    gear:SetScript("OnLeave", function()
        if not widget:IsMouseOver() then
            gear:Hide()
        end
    end)

    widget:HookScript("OnEnter", function()
        gear:Show()
    end)
    widget:HookScript("OnLeave", function()
        if not gear:IsMouseOver() then
            gear:Hide()
        end
    end)
    widget:HookScript("OnHide", function()
        gear:Hide()
        settings:Hide()
    end)
end
