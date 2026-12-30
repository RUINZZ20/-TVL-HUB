
--[[
    TVL HUB
    ROD CONFIG v2.0
    STARTER TO VOIDSPIRE
    ORIGINAL GAME BALANCING
]]

local RodConfig = {}

RodConfig.DefaultRod = "StarterRod"

RodConfig.Progression = {
    "StarterRod",
    "LuckRod",
    "CarbonRod",
    "ToyRod",
    "GrassRod",
    "DamascusRod",
    "IceRod",
    "LavaRod",
    "LuckyRod",
    "MidnightRod",
    "SteampunkRod",
    "ChromeRod",
    "AstralRod",
    "HazmatRod",
    "AresRod",
    "AnglerRod",
    "GhostfinnRod",
    "BambooRod",
    "ElementRod",
    "DiamondRod",
    "WitheringRod",
    "VoidspireRod"
}

RodConfig.Rods = {
    StarterRod = {
        Name = "Starter Rod",
        Tier = "Common",
        Price = 0,
        Luck = 0,
        Speed = 0,
        MaxWeight = 10,
        Method = "Default"
    },

    LuckRod = {
        Name = "Luck Rod",
        Tier = "Common",
        Price = 250,
        Luck = 50,
        Speed = 2,
        MaxWeight = 15,
        Method = "Shop"
    },

    CarbonRod = {
        Name = "Carbon Rod",
        Tier = "Common",
        Price = 900,
        Luck = 30,
        Speed = 4,
        MaxWeight = 20,
        Method = "Shop"
    },

    ToyRod = {
        Name = "Toy Rod",
        Tier = "Common",
        Price = 0,
        Luck = 30,
        Speed = 3,
        MaxWeight = 18,
        Method = "Special"
    },

    GrassRod = {
        Name = "Grass Rod",
        Tier = "Uncommon",
        Price = 1500,
        Luck = 55,
        Speed = 5,
        MaxWeight = 250,
        Method = "Shop"
    },

    DamascusRod = {
        Name = "Damascus Rod",
        Tier = "Uncommon",
        Price = 3000,
        Luck = 80,
        Speed = 4,
        MaxWeight = 400,
        Method = "Shop"
    },

    IceRod = {
        Name = "Ice Rod",
        Tier = "Uncommon",
        Price = 5000,
        Luck = 60,
        Speed = 7,
        MaxWeight = 750,
        Method = "Shop"
    },

    LavaRod = {
        Name = "Lava Rod",
        Tier = "Rare",
        Price = 0,
        Luck = 30,
        Speed = 2,
        MaxWeight = 100,
        Method = "Quest"
    },

    LuckyRod = {
        Name = "Lucky Rod",
        Tier = "Rare",
        Price = 10000,
        Luck = 130,
        Speed = 7,
        MaxWeight = 5000,
        Method = "Shop"
    },

    MidnightRod = {
        Name = "Midnight Rod",
        Tier = "Rare",
        Price = 50000,
        Luck = 100,
        Speed = 10,
        MaxWeight = 10000,
        Method = "Shop"
    },

    SteampunkRod = {
        Name = "Steampunk Rod",
        Tier = "Epic",
        Price = 215000,
        Luck = 175,
        Speed = 19,
        MaxWeight = 25000,
        Method = "Shop"
    },

    ChromeRod = {
        Name = "Chrome Rod",
        Tier = "Epic",
        Price = 437000,
        Luck = 229,
        Speed = 23,
        MaxWeight = 190000,
        Method = "Shop"
    },

    AstralRod = {
        Name = "Astral Rod",
        Tier = "Legendary",
        Price = 0,
        Luck = 300,
        Speed = 30,
        MaxWeight = 300000,
        Method = "Quest"
    },

    HazmatRod = {
        Name = "Hazmat Rod",
        Tier = "Legendary",
        Price = 1300000,
        Luck = 380,
        Speed = 32,
        MaxWeight = 300000,
        Method = "Merchant"
    },

    AresRod = {
        Name = "Ares Rod",
        Tier = "Legendary",
        Price = 3000000,
        Luck = 455,
        Speed = 40,
        MaxWeight = 400000,
        Method = "Shop"
    },

    AnglerRod = {
        Name = "Angler Rod",
        Tier = "Legendary",
        Price = 8000000,
        Luck = 530,
        Speed = 50,
        MaxWeight = 500000,
        Method = "Shop"
    },

    GhostfinnRod = {
        Name = "Ghostfinn Rod",
        Tier = "Mythic",
        Price = 0,
        Luck = 610,
        Speed = 118,
        MaxWeight = 600000,
        Method = "Quest"
    },

    BambooRod = {
        Name = "Bamboo Rod",
        Tier = "Mythic",
        Price = 12000000,
        Luck = 760,
        Speed = 70,
        MaxWeight = 700000,
        Method = "Shop"
    },

    ElementRod = {
        Name = "Element Rod",
        Tier = "Secret",
        Price = 0,
        Luck = 1111,
        Speed = 130,
        MaxWeight = 900000,
        Method = "Quest"
    },

    DiamondRod = {
        Name = "Diamond Rod",
        Tier = "Secret",
        Price = 0,
        Luck = 1300,
        Speed = 167,
        MaxWeight = 1000000,
        Method = "Quest"
    },

    WitheringRod = {
        Name = "Withering Rod",
        Tier = "Forgotten",
        Price = 0,
        Luck = 1463,
        Speed = 316,
        MaxWeight = 1400000,
        Method = "Craft"
    },

    VoidspireRod = {
        Name = "Voidspire Rod",
        Tier = "Void",
        Price = 0,
        Luck = 2000,
        Speed = 400,
        MaxWeight = 2000000,
        Method = "FinalQuest"
    }
}

function RodConfig.GetRod(rodId)
    return RodConfig.Rods[rodId]
end

function RodConfig.GetNextRod(currentRod)
    for index, rodId in ipairs(RodConfig.Progression) do
        if rodId == currentRod then
            return RodConfig.Progression[index + 1]
        end
    end

    return nil
end

return RodConfig
