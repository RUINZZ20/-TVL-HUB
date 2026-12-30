
--[[
    TVL FISHING SYSTEM v1.0
    Fish Configuration
    For your own Roblox experience
]]

local FishConfig = {}

FishConfig.CatchModes = {
    NORMAL = "Normal",
    INSTANT = "Instant"
}

FishConfig.NormalCatchDelay = 4

FishConfig.Fish = {
    {
        Name = "Common Fish",
        Rarity = "Common",
        Chance = 60,
        MinWeight = 0.5,
        MaxWeight = 2.0,
        Reward = 10
    },
    {
        Name = "Blue Fish",
        Rarity = "Rare",
        Chance = 25,
        MinWeight = 1.0,
        MaxWeight = 4.0,
        Reward = 35
    },
    {
        Name = "Golden Fish",
        Rarity = "Epic",
        Chance = 12,
        MinWeight = 2.0,
        MaxWeight = 6.0,
        Reward = 100
    },
    {
        Name = "Crystal Fish",
        Rarity = "Legendary",
        Chance = 3,
        MinWeight = 4.0,
        MaxWeight = 10.0,
        Reward = 500
    }
}

return FishConfig
