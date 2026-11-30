local ADDON_NAME, ns = ...

function ns.SetupFinnegan(companion)
    companion:SetTexture("Interface\\AddOns\\" .. ADDON_NAME .. "\\icons\\Finnegan")
    companion:SetSize(64, 64)
end
