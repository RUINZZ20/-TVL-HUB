
--[[
    TVL HUB - FISHING SERVER v4.0
    ROD & EQUIPMENT SYSTEM
    STARTER TO VOIDSPIRE

    FEATURES:
    - Permanent Coins
    - Permanent Fish Inventory
    - Permanent Owned Rods
    - Buy Rod
    - Equip Rod
    - Luck Bonus
    - Fishing Speed Bonus
    - Maximum Fish Weight
    - Auto Fishing
    - Instant Catch
    - Auto Sell
    - DataStore Autosave
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DataStoreService = game:GetService("DataStoreService")

local FishConfig = require(
    ReplicatedStorage:WaitForChild("FishConfig")
)

local RodConfig = require(
    ReplicatedStorage:WaitForChild("RodConfig")
)

local PlayerStore = DataStoreService:GetDataStore(
    "TVL_FishingData_v2"
)

local FishingEvent = ReplicatedStorage:FindFirstChild("FishingEvent")

if not FishingEvent then
    FishingEvent = Instance.new("RemoteEvent")
    FishingEvent.Name = "FishingEvent"
    FishingEvent.Parent = ReplicatedStorage
end

-- SETTINGS

local DEFAULT_DELAY = 4
local MIN_DELAY = 1
local MAX_DELAY = 30

local AUTOSAVE_INTERVAL = 60
local MAX_INVENTORY = 500

local playerData = {}
local activeTokens = {}
local saving = {}

-- DEFAULT DATA

local function defaultData()
    return {
        Coins = 0,
        Inventory = {},

        OwnedRods = {
            StarterRod = true
        },

        EquippedRod = RodConfig.DefaultRod,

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
    return playerData[player]
end

-- ROD INFORMATION

local function getEquippedRod(data)
    local rod = RodConfig.GetRod(data.EquippedRod)

    if not rod then
        return RodConfig.GetRod(RodConfig.DefaultRod)
    end

    return rod
end

local function getEffectiveDelay(data)
    local rod = getEquippedRod(data)

    local speed = rod.Speed or 0

    local effective = data.Delay / (1 + speed / 100)

    return math.max(0.25, effective)
end

local function sendRodData(player)
    local data = getData(player)

    if not data or not data.Loaded then
        return
    end

    local owned = {}

    for rodId, isOwned in pairs(data.OwnedRods) do
        if isOwned then
            table.insert(owned, rodId)
        end
    end

    FishingEvent:FireClient(player, "RodData", {
        Coins = data.Coins,
        OwnedRods = owned,
        EquippedRod = data.EquippedRod,
        Rods = RodConfig.Rods
    })
end

local function sendStatus(player, message)
    local data = getData(player)

    if not data then return end

    local rod = getEquippedRod(data)

    FishingEvent:FireClient(player, "Status", {
        Message = message,

        Coins = data.Coins,
        InventoryCount = #data.Inventory,

        AutoFishing = data.AutoFishing,
        AutoSell = data.AutoSell,
        InstantCatch = data.InstantCatch,

        Delay = data.Delay,

        EquippedRod = data.EquippedRod,
        RodName = rod.Name,
        Luck = rod.Luck,
        Speed = rod.Speed,
        MaxWeight = rod.MaxWeight
    })
end

-- DATA CLEANUP

local function sanitizeData(saved)
    local result = defaultData()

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
                and typeof(fish.Name) == "string" then

                table.insert(result.Inventory, {
                    Name = string.sub(fish.Name, 1, 50),
                    Rarity = string.sub(
                        tostring(fish.Rarity or "Common"),
                        1,
                        30
                    ),
                    Weight = math.clamp(
                        tonumber(fish.Weight) or 0,
                        0,
                        10000000
                    ),
                    Reward = math.max(
                        0,
                        math.floor(tonumber(fish.Reward) or 0)
                    )
                })
            end
        end
    end

    -- OWNED RODS

    if typeof(saved.OwnedRods) == "table" then
        for rodId, owned in pairs(saved.OwnedRods) do
            if typeof(rodId) == "string"
                and RodConfig.GetRod(rodId)
                and owned == true then

                result.OwnedRods[rodId] = true
            end
        end
    end

    result.OwnedRods.StarterRod = true

    -- EQUIPPED ROD

    local equipped = saved.EquippedRod

    if typeof(equipped) == "string"
        and RodConfig.GetRod(equipped)
        and result.OwnedRods[equipped] then

        result.EquippedRod = equipped
    end

    return result
end

-- LOAD DATA

local function loadPlayer(player)
    local data = defaultData()
    playerData[player] = data

    local key = "Player_" .. player.UserId

    local success, saved = pcall(function()
        return PlayerStore:GetAsync(key)
    end)

    if not success then
        warn("[TVL HUB] Data load failed:", player.Name, saved)

        sendStatus(player, "Data gagal dimuat. Silakan masuk kembali.")
        return
    end

    if player.Parent ~= Players then
        return
    end

    local clean = sanitizeData(saved)

    data.Coins = clean.Coins
    data.Inventory = clean.Inventory
    data.OwnedRods = clean.OwnedRods
    data.EquippedRod = clean.EquippedRod

    data.Loaded = true

    sendStatus(player, "Fishing data loaded!")
    sendRodData(player)

    print("[TVL HUB] Loaded:", player.Name)
end

-- SAVE DATA

local function savePlayer(player)
    local data = getData(player)

    if not data or not data.Loaded then
        return false
    end

    if saving[player] then
        return false
    end

    saving[player] = true

    local key = "Player_" .. player.UserId

    local inventoryCopy = {}

    for _, fish in ipairs(data.Inventory) do
        table.insert(inventoryCopy, {
            Name = fish.Name,
            Rarity = fish.Rarity,
            Weight = fish.Weight,
            Reward = fish.Reward
        })
    end

    local ownedCopy = {}

    for rodId, owned in pairs(data.OwnedRods) do
        if owned then
            ownedCopy[rodId] = true
        end
    end

    local payload = {
        Coins = data.Coins,
        Inventory = inventoryCopy,
        OwnedRods = ownedCopy,
        EquippedRod = data.EquippedRod,
        SavedAt = os.time()
    }

    local success, err = pcall(function()
        PlayerStore:UpdateAsync(key, function()
            return payload
        end)
    end)

    saving[player] = nil

    if success then
        print("[TVL HUB] Saved:", player.Name)
        return true
    end

    warn("[TVL HUB] Save failed:", player.Name, err)

    return false
end

-- FISH SELECTION WITH LUCK

local rarityBonus = {
    Common = 0.1,
    Uncommon = 0.25,
    Rare = 0.5,
    Epic = 0.8,
    Legendary = 1.2,
    Mythic = 1.8,
    Secret = 2.5,
    Void = 3
}

local function chooseFish(data)
    local rod = getEquippedRod(data)

    local totalChance = 0
    local weightedFish = {}

    for _, fish in ipairs(FishConfig.Fish) do
        local baseChance = math.max(
            0,
            tonumber(fish.Chance) or 0
        )

        local bonus = rarityBonus[fish.Rarity] or 0

        local luckMultiplier =
            1 + ((rod.Luck or 0) / 100) * bonus

        local weight = baseChance * luckMultiplier

        if weight > 0 then
            totalChance += weight

            table.insert(weightedFish, {
                Fish = fish,
                Weight = weight
            })
        end
    end

    if totalChance <= 0 then
        return nil
    end

    local roll = math.random() * totalChance
    local current = 0

    for _, entry in ipairs(weightedFish) do
        current += entry.Weight

        if roll <= current then
            return entry.Fish
        end
    end

    return weightedFish[#weightedFish].Fish
end

-- SELL INVENTORY

local function sellInventory(player)
    local data = getData(player)

    if not data or not data.Loaded then
        return
    end

    if #data.Inventory == 0 then
        sendStatus(player, "Inventory kosong.")
        return
    end

    local total = 0

    for _, fish in ipairs(data.Inventory) do
        total += math.max(
            0,
            tonumber(fish.Reward) or 0
        )
    end

    data.Coins += total
    data.Inventory = {}

    FishingEvent:FireClient(player, "Sold", {
        Amount = total,
        Coins = data.Coins
    })

    sendStatus(player, "Fish sold successfully!")
end

-- CATCH FISH

local function catchFish(player, token)
    local data = getData(player)

    if not data
        or not data.Busy
        or activeTokens[player] ~= token then
        return
    end

    local fish = chooseFish(data)

    if not fish then
        data.Busy = false
        sendStatus(player, "Fish configuration invalid.")
        return
    end

    if #data.Inventory >= MAX_INVENTORY then
        data.Busy = false
        data.AutoFishing = false

        sendStatus(player, "Inventory full!")
        return
    end

    local rod = getEquippedRod(data)

    local minimum = math.floor(fish.MinWeight * 100)
    local maximum = math.floor(fish.MaxWeight * 100)

    maximum = math.min(
        maximum,
        math.floor((rod.MaxWeight or maximum) * 100)
    )

    if maximum < minimum then
        data.Busy = false
        sendStatus(player, "Rod cannot catch this fish.")
        return
    end

    local weight = math.random(minimum, maximum) / 100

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

    sendStatus(player, "Caught " .. fish.Name)

    if data.AutoSell then
        sellInventory(player)
    end
end

-- CAST

local function castFishing(player)
    local data = getData(player)

    if not data or not data.Loaded or data.Busy then
        return
    end

    local token = {}
    activeTokens[player] = token

    data.Busy = true

    local waitTime = data.InstantCatch
        and 0
        or getEffectiveDelay(data)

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

-- AUTO FISHING

local function startAutoFishing(player)
    local data = getData(player)

    if not data or not data.Loaded or data.AutoFishing then
        return
    end

    data.AutoFishing = true

    task.spawn(function()
        while player.Parent == Players and data.AutoFishing do
            if not data.Busy then
                castFishing(player)
            end

            task.wait(
                data.InstantCatch
                and 1
                or getEffectiveDelay(data) + 0.5
            )
        end
    end)

    sendStatus(player, "Auto Fishing enabled.")
end

local function stopAutoFishing(player)
    local data = getData(player)

    if not data then return end

    data.AutoFishing = false
    data.Busy = false

    activeTokens[player] = nil

    sendStatus(player, "Auto Fishing stopped.")
end

-- BUY ROD

local function buyRod(player, rodId)
    local data = getData(player)

    if not data or not data.Loaded then return end
    if typeof(rodId) ~= "string" then return end

    local rod = RodConfig.GetRod(rodId)

    if not rod then
        sendStatus(player, "Rod tidak ditemukan.")
        return
    end

    if data.OwnedRods[rodId] then
        sendStatus(player, "Rod sudah dimiliki.")
        return
    end

    -- Only shop and merchant rods can be purchased.
    -- Quest and craft rods need their own unlock systems.

    if rod.Method ~= "Shop" and rod.Method ~= "Merchant" then
        sendStatus(player, "Rod ini harus dibuka melalui quest/craft.")
        return
    end

    local price = math.max(0, tonumber(rod.Price) or 0)

    if data.Coins < price then
        sendStatus(player, "Coins tidak cukup.")
        return
    end

    data.Coins -= price
    data.OwnedRods[rodId] = true

    sendRodData(player)
    sendStatus(player, "Berhasil membeli " .. rod.Name)
end

-- EQUIP ROD

local function equipRod(player, rodId)
    local data = getData(player)

    if not data or not data.Loaded then return end
    if typeof(rodId) ~= "string" then return end

    local rod = RodConfig.GetRod(rodId)

    if not rod then
        sendStatus(player, "Rod tidak ditemukan.")
        return
    end

    if not data.OwnedRods[rodId] then
        sendStatus(player, "Kamu belum memiliki rod ini.")
        return
    end

    if data.Busy then
        sendStatus(player, "Tunggu fishing selesai dahulu.")
        return
    end

    data.EquippedRod = rodId

    sendRodData(player)
    sendStatus(player, "Equipped " .. rod.Name)
end

-- REMOTE EVENT

FishingEvent.OnServerEvent:Connect(function(player, action, value)
    local data = getData(player)

    if not data or not data.Loaded then
        return
    end

    if typeof(action) ~= "string" then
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
        sendStatus(player, "Instant Catch updated.")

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
        sendStatus(player, "Auto Sell updated.")

    elseif action == "SetDelay" then
        local delayValue = tonumber(value)

        if not delayValue then return end

        data.Delay = math.clamp(
            delayValue,
            MIN_DELAY,
            MAX_DELAY
        )

        sendStatus(player, "Delay updated.")

    elseif action == "Cast" then
        castFishing(player)

    elseif action == "Cancel" then
        stopAutoFishing(player)

    elseif action == "Sell" then
        sellInventory(player)

    elseif action == "BuyRod" then
        buyRod(player, value)

    elseif action == "EquipRod" then
        equipRod(player, value)

    elseif action == "GetRods" then
        sendRodData(player)
    end
end)

-- PLAYER JOIN

Players.PlayerAdded:Connect(function(player)
    loadPlayer(player)
end)

-- PLAYER LEAVE

Players.PlayerRemoving:Connect(function(player)
    stopAutoFishing(player)
    savePlayer(player)

    activeTokens[player] = nil
    playerData[player] = nil
    saving[player] = nil
end)

-- EXISTING PLAYERS

for _, player in ipairs(Players:GetPlayers()) do
    task.spawn(loadPlayer, player)
end

-- AUTO SAVE

task.spawn(function()
    while true do
        task.wait(AUTOSAVE_INTERVAL)

        for _, player in ipairs(Players:GetPlayers()) do
            task.spawn(savePlayer, player)
        end
    end
end)

-- SERVER SHUTDOWN

game:BindToClose(function()
    local remaining = 0

    for _, player in ipairs(Players:GetPlayers()) do
        remaining += 1

        task.spawn(function()
            savePlayer(player)
            remaining -= 1
        end)
    end

    local deadline = os.clock() + 25

    while remaining > 0 and os.clock() < deadline do
        task.wait(0.1)
    end
end)

print("[TVL HUB] Fishing Server v4.0 Loaded")
