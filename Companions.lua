local ADDON_NAME, ns = ...

function ns.AttachCompanion(frame, border)
    local companion = frame:CreateTexture(nil, "OVERLAY")
    companion:SetTexture("Interface\\AddOns\\" .. ADDON_NAME .. "\\icons\\Finnegan")
    companion:SetSize(64, 64)
    companion:SetPoint("BOTTOMRIGHT", border, "TOPRIGHT", -5, 0)
end
