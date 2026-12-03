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
}