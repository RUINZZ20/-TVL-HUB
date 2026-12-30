
--[[
    TVL HUB v3.6
    BLACK x NEON PURPLE
    FISHING SYSTEM INTEGRATION
    FOR YOUR OWN ROBLOX EXPERIENCE
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local FishingEvent = ReplicatedStorage:WaitForChild("FishingEvent", 10)

if not FishingEvent then
    warn("[TVL HUB] FishingEvent not found")
end

-- CLEAN OLD UI
local old = playerGui:FindFirstChild("TVL_HUB")
if old then old:Destroy() end

-- SETTINGS
local PURPLE = Color3.fromRGB(155, 70, 255)
local DARK = Color3.fromRGB(13, 12, 18)
local PANEL = Color3.fromRGB(22, 20, 30)
local CARD = Color3.fromRGB(30, 27, 40)
local WHITE = Color3.fromRGB(245, 240, 255)
local MUTED = Color3.fromRGB(155, 145, 170)

local instantCatch = false
local autoFishing = false
local autoSell = false
local fishingDelay = 4

local statusText = "Connecting..."
local fishText = "No fish caught"
local coinText = "0"
local inventoryText = "0"

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "TVL_HUB"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

local scale = Instance.new("UIScale")
scale.Scale = 0.85
scale.Parent = gui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(850, 560)
main.Position = UDim2.new(0.5, -425, 0.5, -280)
main.BackgroundColor3 = DARK
main.BorderSizePixel = 0
main.Parent = gui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 15)
mainCorner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = PURPLE
stroke.Thickness = 1.5
stroke.Transparency = 0.2
stroke.Parent = main

-- HEADER
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 65)
header.BackgroundColor3 = PANEL
header.BorderSizePixel = 0
header.Parent = main

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 15)
headerCorner.Parent = header

local title = Instance.new("TextLabel")
title.Size = UDim2.new(0, 250, 1, 0)
title.Position = UDim2.fromOffset(22, 0)
title.BackgroundTransparency = 1
title.Text = "TVL HUB"
title.TextColor3 = WHITE
title.TextSize = 25
title.Font = Enum.Font.GothamBlack
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local version = Instance.new("TextLabel")
version.Size = UDim2.fromOffset(100, 25)
version.Position = UDim2.fromOffset(140, 22)
version.BackgroundTransparency = 1
version.Text = "v3.6"
version.TextColor3 = PURPLE
version.TextSize = 13
version.Font = Enum.Font.GothamBold
version.Parent = header

local function makeButton(parent, text, position, size)
    local b = Instance.new("TextButton")
    b.Size = size
    b.Position = position
    b.BackgroundColor3 = CARD
    b.Text = text
    b.TextColor3 = WHITE
    b.TextSize = 14
    b.Font = Enum.Font.GothamBold
    b.AutoButtonColor = false
    b.Parent = parent

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = b

    local s = Instance.new("UIStroke")
    s.Color = PURPLE
    s.Transparency = 0.55
    s.Parent = b

    b.MouseEnter:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.15), {
            BackgroundColor3 = Color3.fromRGB(55, 35, 75)
        }):Play()
    end)

    b.MouseLeave:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.15), {
            BackgroundColor3 = CARD
        }):Play()
    end)

    return b
end

local close = makeButton(
    header,
    "×",
    UDim2.new(1, -52, 0, 13),
    UDim2.fromOffset(38, 38)
)

local minimize = makeButton(
    header,
    "—",
    UDim2.new(1, -100, 0, 13),
    UDim2.fromOffset(38, 38)
)

-- SIDEBAR
local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.fromOffset(0, 65)
sidebar.Size = UDim2.new(0, 190, 1, -65)
sidebar.BackgroundColor3 = PANEL
sidebar.BorderSizePixel = 0
sidebar.Parent = main

local navScroll = Instance.new("ScrollingFrame")
navScroll.Position = UDim2.fromOffset(10, 15)
navScroll.Size = UDim2.new(1, -20, 1, -30)
navScroll.BackgroundTransparency = 1
navScroll.BorderSizePixel = 0
navScroll.ScrollBarThickness = 3
navScroll.ScrollBarImageColor3 = PURPLE
navScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
navScroll.CanvasSize = UDim2.new()
navScroll.Parent = sidebar

local navLayout = Instance.new("UIListLayout")
navLayout.Padding = UDim.new(0, 8)
navLayout.SortOrder = Enum.SortOrder.LayoutOrder
navLayout.Parent = navScroll

-- CONTENT
local content = Instance.new("ScrollingFrame")
content.Position = UDim2.fromOffset(205, 80)
content.Size = UDim2.new(1, -220, 1, -100)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ScrollBarThickness = 4
content.ScrollBarImageColor3 = PURPLE
content.AutomaticCanvasSize = Enum.AutomaticSize.Y
content.CanvasSize = UDim2.new()
content.Parent = main

local contentLayout = Instance.new("UIListLayout")
contentLayout.Padding = UDim.new(0, 12)
contentLayout.SortOrder = Enum.SortOrder.LayoutOrder
contentLayout.Parent = content

local contentPadding = Instance.new("UIPadding")
contentPadding.PaddingBottom = UDim.new(0, 15)
contentPadding.PaddingRight = UDim.new(0, 10)
contentPadding.Parent = content

local function clearContent()
    for _, child in ipairs(content:GetChildren()) do
        if child:IsA("GuiObject") and child ~= contentLayout
            and child ~= contentPadding then
            child:Destroy()
        end
    end
end

local function addHeading(text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -5, 0, 35)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = WHITE
    label.TextSize = 22
    label.Font = Enum.Font.GothamBlack
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = content
    return label
end

local function addCard(titleText, description)
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, -5, 0, 78)
    card.BackgroundColor3 = CARD
    card.BorderSizePixel = 0
    card.Parent = content

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = card

    local label = Instance.new("TextLabel")
    label.Position = UDim2.fromOffset(15, 9)
    label.Size = UDim2.new(1, -135, 0, 25)
    label.BackgroundTransparency = 1
    label.Text = titleText
    label.TextColor3 = WHITE
    label.TextSize = 14
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = card

    local desc = Instance.new("TextLabel")
    desc.Position = UDim2.fromOffset(15, 37)
    desc.Size = UDim2.new(1, -135, 0, 25)
    desc.BackgroundTransparency = 1
    desc.Text = description
    desc.TextColor3 = MUTED
    desc.TextSize = 11
    desc.Font = Enum.Font.Gotham
    desc.TextXAlignment = Enum.TextXAlignment.Left
    desc.Parent = card

    return card
end

local function addToggle(titleText, description, initial, callback)
    local card = addCard(titleText, description)

    local button = makeButton(
        card,
        initial and "ON" or "OFF",
        UDim2.new(1, -95, 0, 20),
        UDim2.fromOffset(78, 38)
    )

    local state = initial

    local function update(value)
        state = value
        button.Text = state and "ON" or "OFF"
        button.BackgroundColor3 = state
            and Color3.fromRGB(80, 35, 125)
            or CARD
    end

    button.MouseButton1Click:Connect(function()
        update(not state)
        callback(state)
    end)

    update(initial)
    return update
end

local function addAction(titleText, description, buttonText, callback)
    local card = addCard(titleText, description)

    local button = makeButton(
        card,
        buttonText,
        UDim2.new(1, -115, 0, 20),
        UDim2.fromOffset(98, 38)
    )

    button.MouseButton1Click:Connect(callback)
    return button
end

local function addInfo(titleText, value)
    local card = addCard(titleText, value)
    return card:FindFirstChildWhichIsA("TextLabel")
end

local function sendAction(action, value)
    if not FishingEvent then
        statusText = "FishingEvent unavailable"
        return
    end

    FishingEvent:FireServer(action, value)
end

local function buildDashboard()
    clearContent()
    addHeading("DASHBOARD")

    addCard("Welcome to TVL HUB", "Black x Neon Purple Edition")
    addCard("Fishing System", "Manage your own fishing experience")
    addCard("Version", "TVL HUB v3.6")
end

local function buildFishing()
    clearContent()
    addHeading("FISHING CONTROL")

    addCard("Fishing Status", statusText)
    addCard("Latest Catch", fishText)
    addCard("Coins", coinText)
    addCard("Inventory", inventoryText)

    addHeading("AUTOMATION")

    addToggle(
        "Auto Fishing",
        "Automatically cast and catch fish",
        autoFishing,
        function(value)
            autoFishing = value
            sendAction("AutoFishing", value)
        end
    )

    addToggle(
        "Instant Catch",
        "Skip the normal fishing wait",
        instantCatch,
        function(value)
            instantCatch = value
            sendAction("InstantCatch", value)
        end
    )

    addToggle(
        "Auto Sell",
        "Sell caught fish automatically",
        autoSell,
        function(value)
            autoSell = value
            sendAction("AutoSell", value)
        end
    )

    addHeading("MANUAL CONTROL")

    addAction(
        "Cast Fishing",
        "Cast your fishing rod once",
        "CAST",
        function()
            sendAction("Cast")
        end
    )

    addAction(
        "Sell Inventory",
        "Sell all caught fish",
        "SELL",
        function()
            sendAction("Sell")
        end
    )

    addAction(
        "Stop Fishing",
        "Stop automatic fishing",
        "STOP",
        function()
            autoFishing = false
            sendAction("Cancel")
            selectCategory("Fishing")
        end
    )

    addHeading("DELAY SETTINGS")

    local delayCard = addCard(
        "Fishing Delay",
        "Current delay: " .. fishingDelay .. " seconds"
    )

    local minus = makeButton(
        delayCard,
        "-",
        UDim2.new(1, -135, 0, 20),
        UDim2.fromOffset(38, 38)
    )

    local plus = makeButton(
        delayCard,
        "+",
        UDim2.new(1, -48, 0, 20),
        UDim2.fromOffset(38, 38)
    )

    local valueLabel = Instance.new("TextLabel")
    valueLabel.Position = UDim2.new(1, -95, 0, 20)
    valueLabel.Size = UDim2.fromOffset(45, 38)
    valueLabel.BackgroundTransparency = 1
    valueLabel.Text = tostring(fishingDelay) .. "s"
    valueLabel.TextColor3 = WHITE
    valueLabel.TextSize = 14
    valueLabel.Font = Enum.Font.GothamBold
    valueLabel.Parent = delayCard

    local function updateDelay()
        valueLabel.Text = tostring(fishingDelay) .. "s"
        delayCard:FindFirstChildWhichIsA("TextLabel").Text =
            "Current delay: " .. fishingDelay .. " seconds"

        sendAction("SetDelay", fishingDelay)
    end

    minus.MouseButton1Click:Connect(function()
        fishingDelay = math.max(1, fishingDelay - 1)
        updateDelay()
    end)

    plus.MouseButton1Click:Connect(function()
        fishingDelay = math.min(30, fishingDelay + 1)
        updateDelay()
    end)
end

local currentCategory = "Dashboard"

function selectCategory(category)
    currentCategory = category

    if category == "Fishing" then
        buildFishing()
    else
        buildDashboard()
    end
end

local categories = {
    "Dashboard",
    "Fishing"
}

for index, category in ipairs(categories) do
    local button = makeButton(
        navScroll,
        category,
        UDim2.new(),
        UDim2.new(1, 0, 0, 43)
    )

    button.LayoutOrder = index

    button.MouseButton1Click:Connect(function()
        selectCategory(category)
    end)
end

-- SERVER RESPONSE
if FishingEvent then
    FishingEvent.OnClientEvent:Connect(function(action, data)
        if typeof(data) ~= "table" then
            data = {}
        end

        if action == "Status" then
            statusText = data.Message or statusText
            coinText = tostring(data.Coins or 0)
            inventoryText = tostring(data.InventoryCount or 0)

            autoFishing = data.AutoFishing == true
            autoSell = data.AutoSell == true
            instantCatch = data.InstantCatch == true
            fishingDelay = data.Delay or fishingDelay

        elseif action == "Caught" then
            local fish = data.Fish or {}
            fishText = (fish.Name or "Unknown")
                .. " | "
                .. tostring(fish.Weight or 0)
                .. " kg"

            inventoryText = tostring(data.InventoryCount or 0)

        elseif action == "Sold" then
            statusText = "Sold for " .. tostring(data.Amount or 0)
            coinText = tostring(data.Coins or 0)

        elseif action == "Fishing" then
            statusText = "Fishing..."
        end

        if currentCategory == "Fishing" then
            buildFishing()
        end
    end)
end

-- DRAG WINDOW
local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart

        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- MINIMIZE / RESTORE
local minimized = false

minimize.MouseButton1Click:Connect(function()
    minimized = not minimized

    sidebar.Visible = not minimized
    content.Visible = not minimized

    main.Size = minimized
        and UDim2.fromOffset(220, 65)
        or UDim2.fromOffset(850, 560)

    minimize.Text = minimized and "+" or "—"
end)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- RESPONSIVE SCALE
local camera = workspace.CurrentCamera

local function updateScale()
    if not camera then return end

    local viewport = camera.ViewportSize

    local ratio = math.min(
        viewport.X / 900,
        viewport.Y / 620
    )

    scale.Scale = math.clamp(ratio, 0.55, 0.9)
end

if camera then
    camera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
    updateScale()
end

selectCategory("Dashboard")

print("[TVL HUB] v3.6 Loaded")
