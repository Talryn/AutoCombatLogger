local ADDON_NAME, addon = ...

if not addon.Forever then return end

local range = addon.range

addon.newMapApi = false
addon.WatchedEvents = {
    "ZONE_CHANGED_NEW_AREA",
    "PLAYER_ENTERING_WORLD"
}

addon.ZoneMappings = {
    -- Classic Raids
    ["Molten Core"] = { 409 },
    ["Onyxia's Lair"] = { 249 },
    ["Blackwing Lair"] = { 469 },
    ["Zul'Gurub"] = { 309 },
    ["Ahn'Qiraj"] = { 531 },
    ["Ruins of Ahn'Qiraj"] = { 509 },
    ["Naxxramas"] = { 533 },
    ["Scarlet Enclave"] = { 2856 }, -- Season of Discovery

    -- Forever Raids
    ["Hyjal Summit"] = { 2981 },
    ["The Barrow Deeps"] = { 3052 },

    -- Classic Dungeons
    ["Blackfathom Deeps"] = { 48 },
    ["Blackrock Depths"] = { 230 },
    ["Blackrock Spire"] = { 229 },
    ["Dire Maul"] = { 429 },
    ["Gnomeregan"] = { 90 },
    ["Maraudon"] = { 349 },
    ["Ragefire Chasm"] = { 389 },
    ["Razorfen Downs"] = { 129 },
    ["Razorfen Kraul"] = { 47 },
    ["Scarlet Halls"] = { 1001 },
    ["Scarlet Monastery"] = { 189 },
    ["Scholomance"] = { 289 },
    ["Shadowfang Keep"] = { 33 },
    ["Stratholme"] = { 329 },
    ["The Deadmines"] = { 36 },
    ["The Stockade"] = { 34 },
    ["The Temple of Atal'Hakkar"] = { 109 },
    ["Uldaman"] = { 70 },
    ["Wailing Caverns"] = { 43 },
    ["Zul'Farrak"] = { 209 },

    -- Forever Dungeons
    ["Alcaz Prison"] = { 2994 },
    ["Blackmaw Hold"] = { 2974 },
    ["City of Dalaran"] = { 2959 },
    ["Excavation Site: Wetlands"] = { 2998 },
    ["Hall of Thanes"] = { 3065 },
    ["Krol'dok Stronghold"] = { 3039 },
    ["Ruins of Lordaeron"] = { 2999 },
    ["Shaper’s Terrace"] = { 3001 },
    ["The Drowned City"] = { 2970 },

    -- Classic Battlegrounds
    ["Alterac Valley"] = { 30 },
    ["Arathi Basin"] = { 529 },
    ["Warsong Gulch"] = { 489 },
    ["Darkspear Islands"] = { 2997 },
}

addon.InstanceDifficulties = {
    [0] = "None",
    [1] = "5",
    [2] = "5H",
    [3] = "10",
    [4] = "25",
    [5] = "10H",
    [6] = "25H",
    [7] = "LFR25",
    [8] = "Challenge Mode",
    [9] = "40",
    --[10] = "Not used",
    [11] = "Heroic Scenario",
    [12] = "Scenario",
    --[13] = "Not used",
    [14] = "Normal", -- Normal 10-30 Raid
    [15] = "Heroic", -- Heroic 10-30 Raid
    [16] = "Mythic 20",
    [17] = "LFR30",
    [23] = "5M", -- Mythic 5 player
    [24] = "5T", -- Timewalker 5 player
    [148] = "20", -- Classic 20 player raid
    [198] = "10", -- SoD 10 player instance
    [215] = "20", -- SoD 20 player instance
    [226] = "20", -- SoD 20 player raid
}

addon.DifficultyOrder = {
    ["LFR30"] = 1,
    ["10"] = 2,
    ["10H"] = 3,
    ["20"] = 4,
    ["25"] = 5,
    ["25H"] = 6,
    ["Normal"] = 7,
    ["Heroic"] = 8,
    ["Mythic 20"] = 9,
    ["40"] = 10,
}

addon.InstanceMappings = {
    tiers = {
        [1] = {
            ["5"] = "Normal",
            ["10"] = "10",
            ["20"] = "20",
        },
        -- [19] = {
        -- 	["5"] = "Normal",
        -- 	["5H"] = "Heroic",
        -- 	["5M"] = "Mythic",
        -- 	["Challenge Mode"] = "Mythic+",
        -- },
    }
}

addon.InstanceDifficultyOrder = {
    ["5"] = 1,
    ["5H"] = 2,
    ["5M"] = 3,
    ["Challenge Mode"] = 4,
    ["10"] = 5,
    ["20"] = 6,
}

addon.Instances = {
    -- Classic Dungeons
    ["Blackfathom Deeps"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
            ["10"] = true, -- Season of Discovery
        },
    },
    ["Blackrock Depths"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
        },
    },
    ["Blackrock Spire"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
            ["10"] = true,
        },
    },
    ["Dire Maul"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
        },
    },
    ["Gnomeregan"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
            ["10"] = true, -- Season of Discovery
        },
    },
    ["Maraudon"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
        },
    },
    ["Ragefire Chasm"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
        },
    },
    ["Razorfen Downs"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
        },
    },
    ["Razorfen Kraul"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
        },
    },
    ["Scarlet Halls"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
        },
    },
    ["Scarlet Monastery"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
        },
    },
    ["Scholomance"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
        },
    },
    ["Shadowfang Keep"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
        },
    },
    ["Stratholme"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
        },
    },
    ["The Deadmines"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
        },
    },
    ["The Stockade"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
        },
    },
    ["The Temple of Atal'Hakkar"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
            ["20"] = true, -- Season of Discovery
        },
    },
    ["Uldaman"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
        },
    },
    ["Wailing Caverns"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
        },
    },
    ["Zul'Farrak"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
        },
    },
    -- Forever
    ["Alcaz Prison"] = {
       tier = 1,
       difficulties = {
           ["5"] = true,
       },
    },
    ["Blackmaw Hold"] = {
       tier = 1,
       difficulties = {
           ["5"] = true,
       },
    },
    ["City of Dalaran"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
        },
    },
    ["Excavation Site: Wetlands"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
        },
    },
    ["Krol'dok Stronghold"] = {
       tier = 1,
       difficulties = {
           ["5"] = true,
       },
    },
    ["Hall of Thanes"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
        },
    },
    ["Ruins of Lordaeron"] = {
        tier = 1,
        difficulties = {
            ["5"] = true,
        },
    },
    ["Shaper’s Terrace"] = {
       tier = 1,
       difficulties = {
           ["5"] = true,
       },
    },
    ["The Drowned City"] = {
       tier = 1,
       difficulties = {
           ["5"] = true,
       },
    },
}

-- Raids to track and the possible raid sizes.
addon.Raids = {
    -- Forever Raids
    ["Hyjal Summit"] = {
        tier = 1,
        difficulties = {
            ["20"] = true,
        },
    },
    ["The Barrow Deeps"] = {
        tier = 1,
        difficulties = {
            ["10"] = true,
        },
    },
    ["Onyxia's Lair"] = {
        tier = 1,
        difficulties = {
            ["40"] = true,
        },
    },

    -- Classic Raids
    -- ["Molten Core"] = {
    --     tier = 1,
    --     difficulties = {
    --         ["20"] = true,
    --         ["40"] = true,
    --     },
    -- },
    -- ["Blackwing Lair"] = {
    --     tier = 2,
    --     difficulties = {
    --         ["40"] = true,
    --     },
    -- },
    -- ["Zul'Gurub"] = {
    --     tier = 2.1,
    --     difficulties = {
    --         ["20"] = true,
    --     },
    -- },
    -- ["Ahn'Qiraj"] = {
    --     tier = 2.5,
    --     difficulties = {
    --         ["40"] = true,
    --     },
    -- },
    -- ["Ruins of Ahn'Qiraj"] = {
    --     tier = 2.5,
    --     difficulties = {
    --         ["20"] = true,
    --     },
    -- },
    -- ["Naxxramas"] = {
    --     tier = 3,
    --     difficulties = {
    --         ["40"] = true,
    --     },
    -- },
    -- Season of Discovery
    -- ["Scarlet Enclave"] = {
    --     tier = 3.5,
    --     difficulties = {
    --         ["40"] = true,
    --     },
    -- },
}

addon.Battlegrounds = {
    "Alterac Valley", "Arathi Basin", "Warsong Gulch", "Darkspears Island"
}

addon.Arenas = {

}
