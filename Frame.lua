local ADDON_NAME, ns = ...

local ENABLE_WIDGET_FRAME = false
local UI_PATH = "Interface\\AddOns\\" .. ADDON_NAME .. "\\ui\\"

function ns.CreateWidgetFrame(widget)
    local frame = widget:CreateTexture(nil, "ARTWORK")
    frame:SetTexture(UI_PATH .. "frame_1")
    frame:SetSize(286, 72)
    frame:SetPoint("CENTER")
    frame:SetShown(ENABLE_WIDGET_FRAME)
    return frame
end
