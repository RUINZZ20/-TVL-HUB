
--[[
    TVL HUB
    FISHING CLIENT v2.0
    CLIENT CONTROLLER
    NO EXTRA GUI
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local FishingEvent = ReplicatedStorage:WaitForChild("FishingEvent")

local FishingClient = {}

FishingClient.State = {
    Connected = false,
    AutoFishing = false,
    InstantCatch = false,
    AutoSell = false,
    Delay = 4,
    Coins = 0,
    InventoryCount = 0,
    Status = "Connecting...",
    LastCatch = nil
}

FishingClient.OnUpdate = Instance.new("BindableEvent")

local function updateState(values)
    for key, value in pairs(values) do
        FishingClient.State[key] = value
    end

    FishingClient.OnUpdate:Fire(FishingClient.State)
end

function FishingClient.SetAutoFishing(enabled)
    if typeof(enabled) ~= "boolean" then return end
    FishingEvent:FireServer("AutoFishing", enabled)
end

function FishingClient.SetInstantCatch(enabled)
    if typeof(enabled) ~= "boolean" then return end
    FishingEvent:FireServer("InstantCatch", enabled)
end

function FishingClient.SetAutoSell(enabled)
    if typeof(enabled) ~= "boolean" then return end
    FishingEvent:FireServer("AutoSell", enabled)
end

function FishingClient.SetDelay(seconds)
    if typeof(seconds) ~= "number" then return end

    seconds = math.clamp(seconds, 1, 30)
    FishingEvent:FireServer("SetDelay", seconds)
end

function FishingClient.Cast()
    FishingEvent:FireServer("Cast")
end

function FishingClient.Cancel()
    FishingEvent:FireServer("Cancel")
end

function FishingClient.Sell()
    FishingEvent:FireServer("Sell")
end

FishingEvent.OnClientEvent:Connect(function(action, data)
    if typeof(data) ~= "table" then
        data = {}
    end

    if action == "Status" then
        updateState({
            Connected = true,
            Status = data.Message or "Ready",
            Coins = data.Coins or 0,
            InventoryCount = data.InventoryCount or 0,
            AutoFishing = data.AutoFishing == true,
            InstantCatch = data.InstantCatch == true,
            AutoSell = data.AutoSell == true,
            Delay = data.Delay or 4
        })

    elseif action == "Caught" then
        updateState({
            LastCatch = data.Fish,
            InventoryCount = data.InventoryCount or 0,
            Coins = data.Coins or 0,
            Status = "Fish caught!"
        })

    elseif action == "Fishing" then
        updateState({
            Status = "Fishing..."
        })

    elseif action == "Sold" then
        updateState({
            Coins = data.Coins or 0,
            InventoryCount = 0,
            Status = "Inventory sold!"
        })
    end
end)

updateState({
    Connected = true,
    Status = "Fishing client ready"
})

print("[TVL HUB] Fishing Client v2.0 Loaded")

return FishingClient
