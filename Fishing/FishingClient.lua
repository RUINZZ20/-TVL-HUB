
--[[
    TVL FISHING SYSTEM v1.0
    Fishing Client
    For your own Roblox experience
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local fishingEvent = ReplicatedStorage:WaitForChild("FishingEvent")

local instantCatch = false
local isFishing = false

-- UI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TVLFishingTest"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(260, 190)
frame.Position = UDim2.new(0.5, -130, 0.7, -95)
frame.BackgroundColor3 = Color3.fromRGB(15, 12, 22)
frame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local function createButton(name, text, position, callback)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Size = UDim2.new(1, -24, 0, 38)
    button.Position = position
    button.BackgroundColor3 = Color3.fromRGB(105, 45, 190)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = text
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Parent = frame

    local buttonCorner = Instance.new("UICorner")
    buttonCorner.CornerRadius = UDim.new(0, 8)
    buttonCorner.Parent = button

    button.MouseButton1Click:Connect(callback)
    return button
end

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 28)
title.Position = UDim2.fromOffset(10, 5)
title.BackgroundTransparency = 1
title.Text = "TVL FISHING TEST"
title.TextColor3 = Color3.fromRGB(190, 120, 255)
title.Font = Enum.Font.GothamBlack
title.TextSize = 16
title.Parent = frame

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 24)
status.Position = UDim2.fromOffset(10, 35)
status.BackgroundTransparency = 1
status.Text = "Status: Ready"
status.TextColor3 = Color3.new(1, 1, 1)
status.Font = Enum.Font.Gotham
status.TextSize = 12
status.Parent = frame

local instantButton

instantButton = createButton(
    "InstantCatch",
    "INSTANT CATCH: OFF",
    UDim2.fromOffset(12, 65),
    function()
        instantCatch = not instantCatch

        instantButton.Text = instantCatch
            and "INSTANT CATCH: ON"
            or "INSTANT CATCH: OFF"

        fishingEvent:FireServer("InstantCatch", instantCatch)
    end
)

createButton(
    "Cast",
    "CAST / CATCH",
    UDim2.fromOffset(12, 108),
    function()
        if isFishing then return end
        fishingEvent:FireServer("Cast")
    end
)

createButton(
    "Cancel",
    "CANCEL",
    UDim2.fromOffset(12, 151),
    function()
        fishingEvent:FireServer("Cancel")
    end
)

-- SERVER RESPONSE
fishingEvent.OnClientEvent:Connect(function(action, value, coins)
    if action == "Fishing" then
        isFishing = value
        status.Text = value and "Status: Fishing..." or "Status: Ready"

    elseif action == "Caught" then
        isFishing = false

        status.Text = string.format(
            "Caught: %s | %.2f kg | %d Coins",
            value.Name,
            value.Weight,
            coins
        )

    elseif action == "ModeChanged" then
        instantCatch = value
    end
end)

print("[TVL FISHING] Client loaded successfully")
