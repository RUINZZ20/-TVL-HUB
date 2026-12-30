
--[[
    TVL HUB - FISHING SERVER v3.0
    BLACK x NEON PURPLE
    PERMANENT DATASTORE SYSTEM

    FEATURES:
    - Auto Fishing
    - Instant Catch
    - Auto Sell
    - Adjustable Delay
    - Permanent Coins
    - Permanent Fish Inventory
    - Auto Save
    - Save on Player Leaving
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DataStoreService = game:GetService("DataStoreService")

local FishConfig = require(
    ReplicatedStorage:WaitForChild("FishConfig")
)

local PlayerStore = DataStoreService:GetDataStore("TVL_FishingData_v1")

local EVENT_NAME = "FishingEvent"
local AUTOSAVE_INTERVAL = 60
local DEFAULT_DELAY = 4
local MIN_DELAY = 1
local MAX_DELAY = 30
local MAX_INVENTORY = 500

local FishingEvent = ReplicatedStorage:FindFirstChild(EVENT_NAME)

if not FishingEvent then
    FishingEvent = Instance.new("RemoteEvent")
    FishingEvent.Name = EVENT_NAME
    FishingEvent.Parent = ReplicatedStorage
end

local playerData = {}
local activeTokens = {}

local function defaultData()
    return {
        Coins = 0,
        Inventory = {},
        InstantCatch = false,
        AutoFishing = false,
        AutoSell = false,
        Delay = DEFAULT_DELAY,
        Busy = false,
        Loaded = false,
        LastAction = 0
    }
end

local function getData(player)
    if not playerData[player] then
        playerData[player] = defaultData()
    end

    return playerData[player]
end

local function sanitizeLoadedData(saved)
    local result = {
        Coins = 0,
        Inventory = {}
    }

    if typeof(saved) ~= "table" then
        return result
    end

    result.Coins = math.max(
        0,
        math.floor(tonumber(saved.Coins) or 0)
    )

    if typeof(saved.Inventory) == "table" then
        for _, fish in ipairs(saved.Inventory) do
            if #result.Inventory >= MAX_INVENTORY then
                break
            end

            if typeof(fish) == "table"
                and typeof(fish.Name) == "string"
                and typeof(fish.Rarity) == "string" then

                table.insert(result.Inventory, {
                    Name = string.sub(fish.Name, 1, 50),
                    Rarity = string.sub(fish.Rarity, 1, 30),
                    Weight = math.clamp(
                        tonumber(fish.Weight) or 0,
                        0,
                        1000
                    ),
                    Reward = math.max(
                        0,
                        math.floor(tonumber(fish.Reward) or 0)
                    )
                })
            end
        end
    end

    return result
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

local function loadPlayer(player)
    local data = getData(player)
    local key = "Player_" .. player.UserId

    local success, saved = pcall(function()
        return PlayerStore:GetAsync(key)
    end)

    if not success then
        warn("[TVL HUB] Failed to load data:", player.Name, saved)

        data.Loaded = false
        sendStatus(player, "Data gagal dimuat. Coba masuk kembali.")
        return
    end

    if player.Parent ~= Players then
        return
    end

    local clean = sanitizeLoadedData(saved)

    data.Coins = clean.Coins
    data.Inventory = clean.Inventory
    data.Loaded = true

    sendStatus(player, "Data berhasil dimuat!")
    print("[TVL HUB] Data loaded:", player.Name)
end

local function savePlayer(player)
    local data = playerData[player]

    if not data or not data.Loaded then
        return false
    end

    local key = "Player_" .. player.UserId

    local payload = {
        Coins = data.Coins,
        Inventory = data.Inventory,
        SavedAt = os.time()
    }

    local success, err = pcall(function()
        PlayerStore:UpdateAsync(key, function()
            return payload
        end)
    end)

    if success then
        print("[TVL HUB] Data saved:", player.Name)
        return true
    else
        warn("[TVL HUB] Save failed:", player.Name, err)
        return false
    end
end

local function chooseFish()
    local fishList = FishConfig.Fish
    local totalChance = 0

    for _, fish in ipairs(fishList) do
        totalChance += math.max(0, tonumber(fish.Chance) or 0)
    end

    if totalChance <= 0 then
        return nil
    end

    local roll = math.random() * totalChance
    local current = 0

    for _, fish in ipairs(fishList) do
        current += math.max(0, tonumber(fish.Chance) or 0)

        if roll <= current then
            return fish
        end
    end

    return fishList[#fishList]
end

local function sellInventory(player)
    local data = getData(player)

    if not data.Loaded then
        return
    end

    if #data.Inventory == 0 then
        sendStatus(player, "Inventory kosong.")
        return
    end

    local total = 0

    for _, fish in ipairs(data.Inventory) do
        total += math.max(0, tonumber(fish.Reward) or 0)
    end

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

    if not data.Busy or activeTokens[player] ~= token then
        return
    end

    local fish = chooseFish()

    if not fish then
        data.Busy = false
        sendStatus(player, "Konfigurasi ikan tidak valid.")
        return
    end

    if #data.Inventory >= MAX_INVENTORY then
        data.Busy = false
        data.AutoFishing = false
        sendStatus(player, "Inventory penuh! Jual ikan dahulu.")
        return
    end

    local minWeight = math.floor(fish.MinWeight * 100)
    local maxWeight = math.floor(fish.MaxWeight * 100)

    local weight = math.random(minWeight, maxWeight) / 100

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

    if not data.Loaded or data.Busy then
        return
    end

    local token = {}
    activeTokens[player] = token
    data.Busy = true

    local waitTime = data.InstantCatch and 0 or data.Delay

    FishingEvent:FireClient(player, "Fishing", {
        Delay = waitTime
    })

    task.delay(waitTime, function()
        if player.Parent ~= Players then
            return
        end

        catchFish(player, token)
    end)
end

local function startAutoFishing(player)
    local data = getData(player)

    if not data.Loaded or data.AutoFishing then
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

    if not data.Loaded or typeof(action) ~= "string" then
        return
    end

    local now = os.clock()

    if now - data.LastAction < 0.15 then
        return
    end

    data.LastAction = now

    if action == "InstantCatch" then
        if typeof(value) ~= "boolean" then return end

        data.InstantCatch = value
        sendStatus(player, "Instant Catch diperbarui.")

    elseif action == "AutoFishing" then
        if typeof(value) ~= "boolean" then return end

        if value then
            startAutoFishing(player)
        else
            stopAutoFishing(player)
        end

    elseif action == "AutoSell" then
        if typeof(value) ~= "boolean" then return end

        data.AutoSell = value
        sendStatus(player, "Auto Sell diperbarui.")

    elseif action == "SetDelay" then
        local delayValue = tonumber(value)

        if not delayValue then return end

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
    loadPlayer(player)
end)

Players.PlayerRemoving:Connect(function(player)
    savePlayer(player)

    activeTokens[player] = nil
    playerData[player] = nil
end)

-- Handle players already in server
for _, player in ipairs(Players:GetPlayers()) do
    task.spawn(loadPlayer, player)
end

-- AUTOMATIC SAVE
task.spawn(function()
    while true do
        task.wait(AUTOSAVE_INTERVAL)

        for _, player in ipairs(Players:GetPlayers()) do
            task.spawn(savePlayer, player)
        end
    end
end)

-- SAVE WHEN SERVER CLOSES
game:BindToClose(function()
    local remaining = 0

    for _, player in ipairs(Players:GetPlayers()) do
        remaining += 1

        task.spawn(function()
            savePlayer(player)
            remaining -= 1
        end)
    end

    local timeout = os.clock() + 25

    while remaining > 0 and os.clock() < timeout do
        task.wait(0.1)
    end
end)

print("[TVL HUB] Fishing Server v3.0 Loaded")
