
--[[
    TVL HUB - FISHING SERVER v2.0
    FOR YOUR OWN ROBLOX EXPERIENCE
    SERVER AUTHORITATIVE FISHING SYSTEM

    Features:
    - Auto Cast
    - Auto Catch
    - Instant Catch
    - Adjustable Fishing Delay
    - Auto Sell
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local FishConfig = require(
    ReplicatedStorage:WaitForChild("FishConfig")
)

local EVENT_NAME = "FishingEvent"

local FishingEvent = ReplicatedStorage:FindFirstChild(EVENT_NAME)

if not FishingEvent then
    FishingEvent = Instance.new("RemoteEvent")
    FishingEvent.Name = EVENT_NAME
    FishingEvent.Parent = ReplicatedStorage
end

local DEFAULT_DELAY = 4
local MIN_DELAY = 1
local MAX_DELAY = 30
local SELL_REWARD_MULTIPLIER = 1

local playerData = {}
local activeTokens = {}

local function getData(player)
    if not playerData[player] then
        playerData[player] = {
            Coins = 0,
            Inventory = {},
            InstantCatch = false,
            AutoFishing = false,
            AutoSell = false,
            Delay = DEFAULT_DELAY,
            Busy = false,
            LastAction = 0
        }
    end

    return playerData[player]
end

local function sendStatus(player, message)
    local data = getData(player)

    FishingEvent:FireClient(player, "Status", {
        Message = message,
        Coins = data.Coins,
        InventoryCount = #data.Inventory,
        AutoFishing = data.AutoFishing,
        AutoSell = data.AutoSell,
        InstantCatch = data.InstantCatch,
        Delay = data.Delay
    })
end

local function chooseFish()
    local fishList = FishConfig.Fish
    local totalChance = 0

    for _, fish in ipairs(fishList) do
        totalChance += fish.Chance
    end

    if totalChance <= 0 then
        return nil
    end

    local roll = math.random() * totalChance
    local current = 0

    for _, fish in ipairs(fishList) do
        current += fish.Chance

        if roll <= current then
            return fish
        end
    end

    return fishList[#fishList]
end

local function sellInventory(player)
    local data = getData(player)

    if #data.Inventory == 0 then
        sendStatus(player, "Inventory kosong.")
        return
    end

    local total = 0

    for _, fish in ipairs(data.Inventory) do
        total += fish.Reward
    end

    total *= SELL_REWARD_MULTIPLIER

    data.Coins += total
    data.Inventory = {}

    FishingEvent:FireClient(player, "Sold", {
        Amount = total,
        Coins = data.Coins
    })

    sendStatus(player, "Semua ikan berhasil dijual!")
end

local function catchFish(player, token)
    local data = getData(player)

    if not data.Busy then
        return
    end

    if activeTokens[player] ~= token then
        return
    end

    local fish = chooseFish()

    if not fish then
        data.Busy = false
        sendStatus(player, "Konfigurasi ikan tidak valid.")
        return
    end

    local weight = math.random(
        math.floor(fish.MinWeight * 100),
        math.floor(fish.MaxWeight * 100)
    ) / 100

    local caught = {
        Name = fish.Name,
        Rarity = fish.Rarity,
        Weight = weight,
        Reward = fish.Reward
    }

    table.insert(data.Inventory, caught)

    data.Busy = false

    FishingEvent:FireClient(player, "Caught", {
        Fish = caught,
        Coins = data.Coins,
        InventoryCount = #data.Inventory
    })

    sendStatus(player, "Berhasil menangkap " .. fish.Name)

    if data.AutoSell then
        sellInventory(player)
    end
end

local function castFishing(player)
    local data = getData(player)

    if data.Busy then
        return
    end

    local token = {}
    activeTokens[player] = token
    data.Busy = true

    FishingEvent:FireClient(player, "Fishing", {
        Delay = data.InstantCatch and 0 or data.Delay
    })

    local waitTime = data.InstantCatch and 0 or data.Delay

    task.delay(waitTime, function()
        if player.Parent ~= Players then
            return
        end

        catchFish(player, token)
    end)
end

local function startAutoFishing(player)
    local data = getData(player)

    if data.AutoFishing then
        return
    end

    data.AutoFishing = true

    task.spawn(function()
        while player.Parent == Players and data.AutoFishing do
            if not data.Busy then
                castFishing(player)
            end

            task.wait(data.InstantCatch and 1 or data.Delay + 0.5)
        end
    end)

    sendStatus(player, "Auto Fishing aktif.")
end

local function stopAutoFishing(player)
    local data = getData(player)

    data.AutoFishing = false
    data.Busy = false
    activeTokens[player] = nil

    sendStatus(player, "Auto Fishing dimatikan.")
end

FishingEvent.OnServerEvent:Connect(function(player, action, value)
    local data = getData(player)

    if typeof(action) ~= "string" then
        return
    end

    local now = os.clock()

    if now - data.LastAction < 0.15 then
        return
    end

    data.LastAction = now

    if action == "InstantCatch" then
        if typeof(value) ~= "boolean" then
            return
        end

        data.InstantCatch = value
        sendStatus(player, "Instant Catch diperbarui.")

    elseif action == "AutoFishing" then
        if typeof(value) ~= "boolean" then
            return
        end

        if value then
            startAutoFishing(player)
        else
            stopAutoFishing(player)
        end

    elseif action == "AutoSell" then
        if typeof(value) ~= "boolean" then
            return
        end

        data.AutoSell = value
        sendStatus(player, "Auto Sell diperbarui.")

    elseif action == "SetDelay" then
        local delayValue = tonumber(value)

        if not delayValue then
            return
        end

        data.Delay = math.clamp(
            delayValue,
            MIN_DELAY,
            MAX_DELAY
        )

        sendStatus(player, "Delay diperbarui.")

    elseif action == "Cast" then
        castFishing(player)

    elseif action == "Cancel" then
        stopAutoFishing(player)

    elseif action == "Sell" then
        sellInventory(player)
    end
end)

Players.PlayerAdded:Connect(function(player)
    getData(player)
    sendStatus(player, "Fishing system siap.")
end)

Players.PlayerRemoving:Connect(function(player)
    activeTokens[player] = nil
    playerData[player] = nil
end)

print("[TVL HUB] Fishing Server v2.0 Loaded")
