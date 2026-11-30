local ADDON_NAME, ns = ...

local ICON_PATH = "Interface\\AddOns\\" .. ADDON_NAME .. "\\icons\\companions\\"

ns.companions = {
    { name = "Finnegan", icon = ICON_PATH .. "Finnegan", setup = function(companion) ns.SetupFinnegan(companion) end },
    { name = "Schnuckiputzie", icon = ICON_PATH .. "Schnuckiputzie", setup = function(companion) ns.SetupSchnuckiputzie(companion) end },
    { name = "Nova", icon = ICON_PATH .. "Nova", setup = function(companion) ns.SetupNova(companion) end },
}

local companion

function ns.AttachCompanion(widget, border)
    companion = widget:CreateTexture(nil, "OVERLAY")
    companion:SetPoint("BOTTOMRIGHT", border, "TOPRIGHT", -5, 0)
end

function ns.SelectCompanion(name)
    for _, entry in ipairs(ns.companions) do
        if entry.name == name then
            entry.setup(companion)
            KTWA.companion = name
            return true
        end
    end
    print("|cff66ccffKTWA:|r unknown companion: " .. tostring(name))
    return false
end
