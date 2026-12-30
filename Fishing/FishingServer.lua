
--[[
    TVL FISHING SYSTEM v1.1
    SERVER INTEGRATION
    For your own Roblox experience
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local FishConfig = require(
    ReplicatedStorage:WaitForChild("FishConfig")
)

local NORMAL_CATCH_DELAY = 4
local REQUEST_COOLDOWN = 0.25

local fishingEvent = ReplicatedStorage:FindFirstChild("FishingEvent")

if not fishingEvent then
    fishingEvent = Instance.new("RemoteEvent")
    fishingEvent.Name = "FishingEvent"
    fishingEvent.Parent = ReplicatedStorage
end

local playerData = {}
local lastRequest = {}

local function chooseFish()
    local roll = math.random(1, 100)
    local total = 0

    for _, fish in ipairs(FishConfig.Fish) do
        total += fish.Chance

        if roll <= total then
            return fish
        end
    end

    return FishConfig.Fish[1]
end

local function setupPlayer(player)
    playerData[player] = {
        Coins = 0,
        Inventory = {},
        IsFishing = false,
        InstantCatch = false,
        FishingToken = 0
    }

    lastRequest[player] = {}
end

local function giveFish(player)
    local data = playerData[player]
    if not data then return end

    local fish = chooseFish()

    local weight = math.random(
        math.floor(fish.MinWeight * 100),
        math.floor(fish.MaxWeight * 100)
    ) / 100

    local result = {
        Name = fish.Name,
        Rarity = fish.Rarity,
        Weight = weight,
        Reward = fish.Reward
    }

    table.insert(data.Inventory, result)
    data.Coins += fish.Reward

    fishingEvent:FireClient(
        player,
        "Caught",
        result,
        data.Coins
    )
end

local function canRequest(player, action)
    local now = os.clock()
    local requests = lastRequest[player]

    if not requests then return false end

    local previous = requests[action] or 0

    if now - previous < REQUEST_COOLDOWN then
        return false
    end

    requests[action] = now
    return true
end

local function startFishing(player)
    local data = playerData[player]
    if not data or data.IsFishing then return end

    data.IsFishing = true
    data.FishingToken += 1

    local token = data.FishingToken

    fishingEvent:FireClient(player, "Fishing", true)

    local delayTime = data.InstantCatch
        and 0
        or NORMAL_CATCH_DELAY

    task.delay(delayTime, function()
        local current = playerData[player]

        if not current then return end
        if not player.Parent then return end
        if not current.IsFishing then return end
        if current.FishingToken ~= token then return end

        current.IsFishing = false

        giveFish(player)
        fishingEvent:FireClient(player, "Fishing", false)
    end)
end

fishingEvent.OnServerEvent:Connect(function(player, action, value)
    if typeof(action) ~= "string" then return end
    if not playerData[player] then return end
    if not canRequest(player, action) then return end

    local data = playerData[player]

    if action == "InstantCatch" then
        if typeof(value) ~= "boolean" then return end

        data.InstantCatch = value

        fishingEvent:FireClient(
            player,
            "ModeChanged",
            data.InstantCatch
        )

    elseif action == "Cast" then
        startFishing(player)

    elseif action == "Cancel" then
        if not data.IsFishing then return end

        data.IsFishing = false
        data.FishingToken += 1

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

print("[TVL FISHING v1.1] Server ready")
