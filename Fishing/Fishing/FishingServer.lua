
--[[
    TVL FISHING SYSTEM v1.0
    Fishing Server
    For your own Roblox experience
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- CONFIGURATION
local NORMAL_CATCH_DELAY = 4
local MAX_CAST_DISTANCE = 100
local CATCH_COOLDOWN = 1

-- CREATE REMOTE EVENT
local fishingEvent = ReplicatedStorage:FindFirstChild("FishingEvent")

if not fishingEvent then
    fishingEvent = Instance.new("RemoteEvent")
    fishingEvent.Name = "FishingEvent"
    fishingEvent.Parent = ReplicatedStorage
end

-- FISH CONFIGURATION
local FishConfig = {
    {Name = "Common Fish", Rarity = "Common", Chance = 60, MinWeight = 0.5, MaxWeight = 2, Reward = 10},
    {Name = "Blue Fish", Rarity = "Rare", Chance = 25, MinWeight = 1, MaxWeight = 4, Reward = 35},
    {Name = "Golden Fish", Rarity = "Epic", Chance = 12, MinWeight = 2, MaxWeight = 6, Reward = 100},
    {Name = "Crystal Fish", Rarity = "Legendary", Chance = 3, MinWeight = 4, MaxWeight = 10, Reward = 500}
}

-- PLAYER DATA
local playerData = {}
local lastRequest = {}

local function chooseFish()
    local roll = math.random(1, 100)
    local total = 0

    for _, fish in ipairs(FishConfig) do
        total += fish.Chance

        if roll <= total then
            return fish
        end
    end

    return FishConfig[1]
end

local function setupPlayer(player)
    playerData[player] = {
        Coins = 0,
        Inventory = {},
        IsFishing = false,
        InstantCatch = false
    }

    lastRequest[player] = 0
end

local function giveFish(player)
    local data = playerData[player]
    if not data then return end

    local fish = chooseFish()
    local weight = math.random(
        fish.MinWeight * 100,
        fish.MaxWeight * 100
    ) / 100

    local result = {
        Name = fish.Name,
        Rarity = fish.Rarity,
        Weight = weight,
        Reward = fish.Reward
    }

    table.insert(data.Inventory, result)
    data.Coins += fish.Reward

    fishingEvent:FireClient(player, "Caught", result, data.Coins)
end

-- FISHING REQUESTS
fishingEvent.OnServerEvent:Connect(function(player, action, value)
    local data = playerData[player]
    if not data then return end

    local now = os.clock()

    if now - (lastRequest[player] or 0) < CATCH_COOLDOWN then
        return
    end

    lastRequest[player] = now

    if action == "InstantCatch" then
        if typeof(value) ~= "boolean" then return end

        data.InstantCatch = value
        fishingEvent:FireClient(player, "ModeChanged", data.InstantCatch)

    elseif action == "Cast" then
        if data.IsFishing then return end

        data.IsFishing = true
        fishingEvent:FireClient(player, "Fishing", true)

        local delayTime = data.InstantCatch and 0 or NORMAL_CATCH_DELAY

        task.delay(delayTime, function()
            if not player.Parent then return end
            if not playerData[player] then return end
            if not playerData[player].IsFishing then return end

            playerData[player].IsFishing = false
            giveFish(player)
        end)

    elseif action == "Cancel" then
        data.IsFishing = false
        fishingEvent:FireClient(player, "Fishing", false)
    end
end)

Players.PlayerAdded:Connect(setupPlayer)

Players.PlayerRemoving:Connect(function(player)
    playerData[player] = nil
    lastRequest[player] = nil
end)

for _, player in ipairs(Players:GetPlayers()) do
    setupPlayer(player)
end

print("[TVL FISHING] Server loaded successfully")
