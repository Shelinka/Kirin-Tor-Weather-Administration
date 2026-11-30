local ADDON_NAME, ns = ...

function ns.SetupNova(companion)
    companion:SetTexture("Interface\\AddOns\\" .. ADDON_NAME .. "\\icons\\companions\\Nova")
    companion:SetSize(64, 64)
end
