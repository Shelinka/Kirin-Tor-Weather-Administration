local _, ns = ...

ns.instances = {
    ["Stratholme - Main Gate"] = {
        instanceID = 317, -- ID inside of the instance
        zone = 1423, -- mapID of where the entrance is
        x = 26,
        y = 11,
        version = camelot, -- different versions will have different IDs so logging we'll have to fetch it accordingly
    },
    ["Stratholme - Service Gate"] = {
        instanceID = 317,
        zone = 1423,
        x = 41,
        y = 18,
        version = camelot,
    },
    ["The Stockade"] = {
        instanceID = 34,
        zone = 1453,
        x = 52,
        y = 70,
        version = camelot,
        proximity = 20, -- realised stormwind is pretty small so ill have to add a value that lowers the portal icon showup logic
    },
    ["Gnomeragan"] = {
        instanceID = 90,
        zone = 1426,
        x = 24,
        y = 39,
        version = camelot,
    },
    ["The Shaper's Terrace"] = {
        instanceID = 3001,
        zone = 1449,
        x = 49,
        y = 6,
        version = camelot,
    },
    ["Krol'dok Stronghold"] = {
        instanceID = 123, -- TODO check ID
        zone = 2548,
        x = 37,
        y = 38,
        version = camelot,
    },
    ["Drowned City"] = {
        instanceID = 2970,
        zone = 1434,
        proximity = 200,
        x = 21,
        y = 27,
        version = camelot,
    },
}