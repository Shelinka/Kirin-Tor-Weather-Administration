local _, ns = ...

ns.forecast = {
    conditions = {
        clear = {
            name = "Clear",
        },
        partly_cloudy = {
            name = "Partly cloudy",
        },
        cloudy = {
            name = "Cloudy",
        },
        overcast = {
            name = "Overcast",
        },
        fog = {
            name = "Fog",
        },
        mist = {
            name = "Mist",
        },
        drizzle = {
            name = "Drizzle",
        },
        rain = {
            name = "Rain",
            precipitation = "rain",
        },
        heavy_rain = {
            name = "Heavy rain",
        },
        thunderstorms = {
            name = "Thunderstorms",
        },
        sleet = {
            name = "Sleet",
        },
        snow = {
            name = "Snow",
        },
        heavy_snow = {
            name = "Heavy snow",
        },
        hail = {
            name = "Hail",
        },
        blowing_dust = {
            name = "Blowing dust",
        },
        sandstorm = {
            name = "Sandstorm",
        },
        freezing_rain = {
            name = "Freezing rain",
        },
    },

    predictions = {
        ["Alterac Mountains"] = {
            zoneID = 1416,
            forecasts = {
                { hour = 12, temperature = 1, weatherType = 2, density = 0.75, conditions = { "snow", "overcast" } },
                { hour = 15, temperature = 1, weatherType = 2, density = 1, conditions = { "heavy_snow" } },
                { hour = 19, temperature = 0, weatherType = 2, density = 0.75, conditions = { "snow" } },
                { hour = 20, temperature = 11, weatherType = 0, density = 0, conditions = { "partly_cloudy" } },
                { hour = 21, temperature = 2, weatherType = 2, density = 0.75, conditions = { "snow" } },
                { hour = 21, temperature = 2, weatherType = 2, density = 1, conditions = { "snow" } },
            },
        },
        ["Arathi Highlands"] = {
            zoneID = 1417,
            forecasts = {
                { hour = 19, temperature = 7, weatherType = 0, density = 0, conditions = { "partly_cloudy" } },
            },
        },
        ["Ashenvale"] = {
            zoneID = 1440,
            forecasts = {
                { hour = 20, temperature = 18, weatherType = 0, density = 0, conditions = { "mist" } },
                { hour = 23, temperature = 9, weatherType = 0, density = 0, conditions = { "mist" } },
            },
        },
        ["Azshara"] = {
            zoneID = 1447,
            forecasts = {
                { hour = 20, temperature = 10, weatherType = 0, density = 0, conditions = { "partly_cloudy" } },
            },
        },
        ["Darkshore"] = {
            zoneID = 1439,
            forecasts = {
                { hour = 20, temperature = 4, weatherType = 0, density = 0, conditions = { "fog" } },
            },
        },
        ["Desolace"] = {
            zoneID = 1443,
            forecasts = {
                { hour = 15, temperature = 10, weatherType = 1, density = 0.25, conditions = { "fog" } },
            },
        },
        ["Dun Morogh"] = {
            zoneID = 1426,
            forecasts = {
                { hour = 0, temperature = -14, weatherType = 2, density = 0.75, conditions = { "snow" } },
                { hour = 1, temperature = -13, weatherType = 2, density = 0.75, conditions = { "snow" }, deduction = true }, -- deduction means the temp was guessed based on what it should realistically be 
                { hour = 2, temperature = -13, weatherType = 2, density = 0.75, conditions = { "snow" }, deduction = true },
                { hour = 3, temperature = -12, weatherType = 2, density = 0.75, conditions = { "snow" }, deduction = true },
                { hour = 4, temperature = -12, weatherType = 2, density = 0.75, conditions = { "snow" }, deduction = true },
                { hour = 5, temperature = -11, weatherType = 2, density = 0.75, conditions = { "snow" }, deduction = true },
                { hour = 6, temperature = -10, weatherType = 2, density = 0.75, conditions = { "snow" }, deduction = true },
                { hour = 7, temperature = -9, weatherType = 2, density = 0.75, conditions = { "snow" }, deduction = true },
                { hour = 8, temperature = -8, weatherType = 2, density = 0.75, conditions = { "snow" }, deduction = true },
                { hour = 9, temperature = -7, weatherType = 2, density = 0.75, conditions = { "snow" } },
                { hour = 10, temperature = -10, weatherType = 2, density = 1, conditions = { "heavy_snow" } },
                { hour = 11, temperature = -9, weatherType = 2, density = 0.75, conditions = { "snow" }, deduction = true },
                { hour = 12, temperature = -8, weatherType = 2, density = 0.75, conditions = { "snow" }, deduction = true },
                { hour = 13, temperature = -7, weatherType = 2, density = 0.75, conditions = { "snow" }, deduction = true },
                { hour = 14, temperature = -6, weatherType = 2, density = 0.75, conditions = { "snow", "clear" } },
                { hour = 14, temperature = -7, weatherType = 2, density = 1, conditions = { "snow" } },
                { hour = 15, temperature = -8, weatherType = 2, density = 0.75, conditions = { "snow", "mist" } },
                { hour = 16, temperature = -6, weatherType = 2, density = 1, conditions = { "snow", "fog" } },
                { hour = 17, temperature = -5, weatherType = 2, density = 1, conditions = { "snow", "partly_cloudy" } },
                { hour = 18, temperature = -7, weatherType = 2, density = 0.75, conditions = { "snow" }, deduction = true },
                { hour = 18, temperature = -8, weatherType = 0, density = 0, conditions = { "clear" } },
                { hour = 19, temperature = -10, weatherType = 2, density = 0.75, conditions = { "snow" } },
                { hour = 20, temperature = -8, weatherType = 2, density = 1, conditions = { "snow" } },
                { hour = 21, temperature = -9, weatherType = 2, density = 0.75, conditions = { "snow" }, deduction = true },
                { hour = 22, temperature = -11, weatherType = 2, density = 0.75, conditions = { "snow" }, deduction = true },
                { hour = 23, temperature = -11, weatherType = 0, density = 0, conditions = { "clear" } },
                { hour = 23, temperature = -12, weatherType = 2, density = 0.75, conditions = { "snow", "clear" } },
                { hour = 23, temperature = -12, weatherType = 2, density = 1, conditions = { "snow" } },
            },
        },
        ["Duskwood"] = {
            zoneID = 1431,
            forecasts = {
                { hour = 10, temperature = 11, weatherType = 1, density = 0.75, conditions = { "heavy_rain", "fog" } },
                { hour = 11, temperature = 11, weatherType = 1, density = 0.75, conditions = { "heavy_rain", "mist" } },
                { hour = 17, temperature = 5, weatherType = 0, density = 0, conditions = { "fog" } },
                { hour = 18, temperature = 5, weatherType = 0, density = 0, conditions = { "fog" } },
                { hour = 19, temperature = 8, weatherType = 1, density = 0.75, conditions = { "heavy_rain" } },
                { hour = 20, temperature = 4, weatherType = 0, density = 0, conditions = { "fog" } },
            },
        },
        ["Dustwallow Marsh"] = {
            zoneID = 1445,
            forecasts = {
                { hour = 20, temperature = 10, weatherType = 0, density = 0, conditions = { "mist" } },
            },
        },
        ["Eastern Plaguelands"] = {
            zoneID = 1423,
            forecasts = {
                { hour = 12, temperature = 3, weatherType = 0, density = 0, conditions = { "fog" } },
                { hour = 18, temperature = 13, weatherType = 0, density = 0, conditions = { "mist" } },
                { hour = 19, temperature = 5, weatherType = 1, density = 0.75, conditions = { "heavy_rain", "fog" } },
            },
        },
        ["Elwynn Forest"] = {
            zoneID = 1429,
            forecasts = {
                { hour = 14, temperature = 12, weatherType = 0, density = 0, conditions = { "clear" } },
                { hour = 17, temperature = 15, weatherType = 0, density = 0, conditions = { "partly_cloudy" } },
                { hour = 18, temperature = 17, weatherType = 0, density = 0, conditions = { "clear" } },
                { hour = 19, temperature = 14, weatherType = 1, density = 0.5, conditions = { "rain" } },
                { hour = 19, temperature = 10, weatherType = 1, density = 0.75, conditions = { "heavy_rain", "fog" } },
                { hour = 20, temperature = 18, weatherType = 0, density = 0, conditions = { "partly_cloudy" } },
            },
        },
        ["Feralas"] = {
            zoneID = 1444,
            forecasts = {
                { hour = 0, temperature = 14, weatherType = 1, density = 1, conditions = { "thunderstorms", "heavy_rain" } },
                { hour = 12, temperature = 7, weatherType = 1, density = 1, conditions = { "heavy_rain", "fog" } },
                { hour = 18, temperature = 15, weatherType = 1, density = 0.75, conditions = { "thunderstorms", "heavy_rain" } },
                { hour = 23, temperature = 15, weatherType = 1, density = 1, conditions = { "thunderstorms", "heavy_rain" } },
            },
        },
        ["Hillsbrad Foothills"] = {
            zoneID = 1424,
            forecasts = {
                { hour = 9, temperature = 4, weatherType = 0, density = 1, conditions = { "mist", "overcast" } },
                { hour = 12, temperature = 6, weatherType = 0, density = 0, conditions = { "clear" } },
                { hour = 14, temperature = 4, weatherType = 0, density = 0, conditions = { "partly_cloudy" } },
                { hour = 17, temperature = 5, weatherType = 0, density = 0, conditions = { "clear" } },
                { hour = 19, temperature = 7, weatherType = 0, density = 0, conditions = { "partly_cloudy" } },
            },
        },
        ["Loch Modan"] = {
            zoneID = 1432,
            forecasts = {
                { hour = 9, temperature = 4, weatherType = 0, density = 1, conditions = { "fog", "overcast" } },
                { hour = 9, temperature = 3, weatherType = 1, density = 1, conditions = { "rain", "fog" } },
            },
        },
        ["Redridge Mountains"] = {
            zoneID = 1433,
            forecasts = {
                { hour = 12, temperature = 6, weatherType = 1, density = 1, conditions = { "thunderstorms", "heavy_rain" } },
                { hour = 16, temperature = 14, weatherType = 0, density = 1, conditions = { "fog", "overcast" } },
                { hour = 16, temperature = 10, weatherType = 1, density = 0.75, conditions = { "heavy_rain", "fog" } },
                { hour = 18, temperature = 20, weatherType = 0, density = 0, conditions = { "partly_cloudy" } },
                { hour = 19, temperature = 19, weatherType = 0, density = 0, conditions = { "partly_cloudy" } },
            },
        },
        ["Riverglades"] = {
            zoneID = 2548,
            forecasts = {
                { hour = 15, temperature = 20, weatherType = 0, density = 0, conditions = { "partly_cloudy" } },
            },
        },
        ["Silverpine Forest"] = {
            zoneID = 1421,
            forecasts = {
                { hour = 15, temperature = 5, weatherType = 0, density = 1, conditions = { "fog", "overcast" } },
                { hour = 15, temperature = 5, weatherType = 1, density = 0.75, conditions = { "rain", "fog" } },
                { hour = 21, temperature = 3, weatherType = 0, density = 0, conditions = { "clear" } },
            },
        },
        ["Stonetalon Mountains"] = {
            zoneID = 1442,
            forecasts = {
                { hour = 15, temperature = 13, weatherType = 0, density = 0, conditions = { "clear" } },
            },
        },
        ["Stormwind City"] = {
            zoneID = 1453,
            forecasts = {
                { hour = 8, temperature = 7, weatherType = 0, density = 1, conditions = { "clear" } },
                { hour = 8, temperature = 7, weatherType = 1, density = 1, conditions = { "rain", "mist" } },
                { hour = 11, temperature = 17, weatherType = 0, density = 0, conditions = { "partly_cloudy" } },
                { hour = 14, temperature = 10, weatherType = 0, density = 1, conditions = { "overcast", "thunderstorms" } },
                { hour = 14, temperature = 8, weatherType = 1, density = 0.75, conditions = { "rain", "mist" } },
                { hour = 17, temperature = 15, weatherType = 0, density = 0, conditions = { "partly_cloudy" } },
            },
        },
        ["Stranglethorn Vale"] = {
            zoneID = 1434,
            forecasts = {
                { hour = 18, temperature = 15, weatherType = 0, density = 0, conditions = { "clear" } },
                { hour = 18, temperature = 26, weatherType = 0, density = 1, conditions = { "thunderstorms", "fog" } },
                { hour = 18, temperature = 23, weatherType = 1, density = 0.75, conditions = { "rain", "fog" } },
                { hour = 18, temperature = 22, weatherType = 1, density = 1, conditions = { "thunderstorms", "heavy_rain", "mist" } },
                { hour = 19, temperature = 26, weatherType = 0, density = 0, conditions = { "clear" } },
                { hour = 20, temperature = 15, weatherType = 0, density = 0, conditions = { "mist", "partly_cloudy" } },
                { hour = 21, temperature = 14, weatherType = 0, density = 0, conditions = { "mist", "partly_cloudy" } },
                { hour = 23, temperature = 14, weatherType = 0, density = 1, conditions = { "fog" } },
            },
        },
        ["Tanaris"] = {
            zoneID = 1446,
            forecasts = {
                { hour = 14, temperature = 40, weatherType = 3, density = 1, conditions = { "sandstorm" } },
                { hour = 17, temperature = 41, weatherType = 3, density = 0.5, conditions = { "blowing_dust" } },
                { hour = 19, temperature = 24, weatherType = 3, density = 0.5, conditions = { "sandstorm" } },
                { hour = 21, temperature = 21, weatherType = 3, density = 0.5, conditions = { "sandstorm" } },
                { hour = 22, temperature = 18, weatherType = 0, density = 0, conditions = { "clear" } },
                { hour = 22, temperature = 37, weatherType = 3, density = 0.5, conditions = { "sandstorm" } },
            },
        },
        ["The Barrens"] = {
            zoneID = 1413,
            forecasts = {
                { hour = 21, temperature = 15, weatherType = 0, density = 0, conditions = { "partly_cloudy" } },
            },
        },
        ["The Hinterlands"] = {
            zoneID = 1425,
            forecasts = {
                { hour = 11, temperature = 10, weatherType = 0, density = 0, conditions = { "partly_cloudy" } },
                { hour = 12, temperature = 10, weatherType = 0, density = 0, conditions = { "partly_cloudy" } },
            },
        },
        ["Western Plaguelands"] = {
            zoneID = 1422,
            forecasts = {
                { hour = 13, temperature = 3, weatherType = 1, density = 0.25, conditions = { "fog", "mist" } },
            },
        },
        ["Westfall"] = {
            zoneID = 1436,
            forecasts = {
                { hour = 16, temperature = 20, weatherType = 0, density = 0, conditions = { "partly_cloudy" } },
                { hour = 17, temperature = 20, weatherType = 0, density = 0, conditions = { "clear" } },
                { hour = 17, temperature = 15, weatherType = 0, density = 1, conditions = { "clear" } },
                { hour = 17, temperature = 19, weatherType = 1, density = 1, conditions = { "rain" } },
                { hour = 18, temperature = 20, weatherType = 0, density = 0, conditions = { "clear" } },
            },
        },
        ["Wetlands"] = {
            zoneID = 1437,
            forecasts = {
                { hour = 8, temperature = 4, weatherType = 0, density = 0, conditions = { "mist", "clear" } },
                { hour = 8, temperature = 5, weatherType = 1, density = 1, conditions = { "heavy_rain" } },
                { hour = 9, temperature = 4, weatherType = 1, density = 1, conditions = { "heavy_rain", "mist" } },
                { hour = 10, temperature = 5, weatherType = 1, density = 0.25, conditions = { "rain", "fog" } },
                { hour = 10, temperature = 4, weatherType = 1, density = 0.5, conditions = { "rain", "fog" } },
                { hour = 11, temperature = 4, weatherType = 1, density = 0.5, conditions = { "rain", "fog" } },
                { hour = 12, temperature = 5, weatherType = 1, density = 1, conditions = { "heavy_rain", "fog" } },
                { hour = 14, temperature = 4, weatherType = 0, density = 0, conditions = { "mist", "clear" } },
                { hour = 16, temperature = 8, weatherType = 0, density = 0, conditions = { "mist", "clear" } },
                { hour = 18, temperature = 6, weatherType = 1, density = 0.25, conditions = { "rain", "mist" } },
            },
        },
        ["Winterspring"] = {
            zoneID = 1452,
            forecasts = {
                { hour = 13, temperature = -18, weatherType = 2, density = 1, conditions = { "heavy_snow" } },
                { hour = 20, temperature = -20, weatherType = 2, density = 0.75, conditions = { "heavy_snow" } },
                { hour = 20, temperature = -20, weatherType = 2, density = 1, conditions = { "snow" } },
            },
        },
        ["Zephras Isle"] = {
            zoneID = 2521,
            forecasts = {
                { hour = 17, temperature = 10, weatherType = 4, density = 0.5, conditions = { "partly_cloudy" } },
            },
        },
    },
}
