
--[[
    TVL HUB v3.5
    BLACK x NEON PURPLE
    FISHING INTEGRATION
    RESPONSIVE UI + DRAG + RESIZE + SCROLL
    FOR YOUR OWN ROBLOX EXPERIENCE
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- FISHING REMOTE
local FishingEvent = ReplicatedStorage:WaitForChild("FishingEvent", 10)

-- CLEAN OLD UI
local old = playerGui:FindFirstChild("TVL_HUB")
if old then old:Destroy() end

-- COLORS
local C = {
    bg = Color3.fromRGB(10, 9, 16),
    panel = Color3.fromRGB(17, 15, 27),
    card = Color3.fromRGB(25, 21, 39),
    card2 = Color3.fromRGB(31, 25, 48),
    purple = Color3.fromRGB(155, 70, 255),
    neon = Color3.fromRGB(190, 110, 255),
    light = Color3.fromRGB(220, 190, 255),
    white = Color3.fromRGB(245, 240, 255),
    muted = Color3.fromRGB(135, 125, 155),
    green = Color3.fromRGB(90, 220, 155),
    red = Color3.fromRGB(255, 90, 120)
}

local function make(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props or {}) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function corner(obj, radius)
    local x = Instance.new("UICorner")
    x.CornerRadius = UDim.new(0, radius or 10)
    x.Parent = obj
end

local function stroke(obj, color, transparency, thickness)
    local x = Instance.new("UIStroke")
    x.Color = color or C.purple
    x.Transparency = transparency or 0.5
    x.Thickness = thickness or 1
    x.Parent = obj
end

local function gradient(obj, color1, color2, rotation)
    local x = Instance.new("UIGradient")
    x.Color = ColorSequence.new(color1, color2)
    x.Rotation = rotation or 0
    x.Parent = obj
end

local function tween(obj, duration, props)
    TweenService:Create(
        obj,
        TweenInfo.new(duration or 0.18),
        props
    ):Play()
end

-- STATE
local instantCatch = false
local isFishing = false
local currentCoins = 0
local lastCatch = "No catch yet"
local enabled = {}

-- GUI
local gui = make("ScreenGui", {
    Name = "TVL_HUB",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, playerGui)

-- MAIN WINDOW
local main = make("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(850, 560),
    Position = UDim2.new(0.5, -425, 0.5, -280),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0,
    ClipsDescendants = true
}, gui)

corner(main, 16)
stroke(main, C.purple, 0.25, 1.5)
gradient(main, C.bg, Color3.fromRGB(20, 12, 34), 45)

-- RESPONSIVE SCALE
local uiScale = make("UIScale", {
    Scale = 0.85
}, main)

local function updateScale()
    local camera = workspace.CurrentCamera
    if not camera then return end

    local viewport = camera.ViewportSize

    uiScale.Scale = math.clamp(
        math.min(viewport.X / 900, viewport.Y / 610, 1),
        0.48,
        1
    )
end

updateScale()

local cameraConnection

local function bindCamera()
    if cameraConnection then
        cameraConnection:Disconnect()
    end

    local camera = workspace.CurrentCamera
    if camera then
        cameraConnection = camera:GetPropertyChangedSignal(
            "ViewportSize"
        ):Connect(updateScale)
        updateScale()
    end
end

workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(bindCamera)

-- HEADER
local header = make("Frame", {
    Size = UDim2.new(1, 0, 0, 58),
    BackgroundColor3 = Color3.fromRGB(20, 15, 32),
    BorderSizePixel = 0,
    Active = true
}, main)

gradient(header, Color3.fromRGB(37, 17, 60), C.panel, 0)

local logo = make("Frame", {
    Size = UDim2.fromOffset(36, 36),
    Position = UDim2.fromOffset(15, 11),
    BackgroundColor3 = C.purple,
    BorderSizePixel = 0
}, header)

corner(logo, 11)
gradient(logo, C.neon, Color3.fromRGB(90, 35, 170), 45)

make("TextLabel", {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Text = "TVL",
    TextColor3 = C.white,
    TextSize = 16,
    Font = Enum.Font.GothamBlack
}, logo)

make("TextLabel", {
    Position = UDim2.fromOffset(62, 8),
    Size = UDim2.fromOffset(190, 23),
    BackgroundTransparency = 1,
    Text = "TVL HUB",
    TextColor3 = C.white,
    TextSize = 17,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, header)

make("TextLabel", {
    Position = UDim2.fromOffset(63, 30),
    Size = UDim2.fromOffset(200, 16),
    BackgroundTransparency = 1,
    Text = "FISHING SYSTEM  •  v3.5",
    TextColor3 = C.neon,
    TextSize = 9,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, header)

local online = make("TextLabel", {
    Position = UDim2.new(1, -190, 0, 18),
    Size = UDim2.fromOffset(75, 22),
    BackgroundColor3 = Color3.fromRGB(37, 25, 55),
    Text = "● ONLINE",
    TextColor3 = C.green,
    TextSize = 10,
    Font = Enum.Font.GothamBold
}, header)
corner(online, 8)

local miniButton = make("TextButton", {
    Position = UDim2.new(1, -100, 0, 12),
    Size = UDim2.fromOffset(32, 32),
    BackgroundColor3 = C.card2,
    Text = "—",
    TextColor3 = C.light,
    TextSize = 19,
    Font = Enum.Font.GothamBold,
    AutoButtonColor = false
}, header)
corner(miniButton, 9)
stroke(miniButton, C.purple, 0.45)

local closeButton = make("TextButton", {
    Position = UDim2.new(1, -58, 0, 12),
    Size = UDim2.fromOffset(32, 32),
    BackgroundColor3 = Color3.fromRGB(65, 25, 45),
    Text = "X",
    TextColor3 = C.red,
    TextSize = 15,
    Font = Enum.Font.GothamBold,
    AutoButtonColor = false
}, header)
corner(closeButton, 9)
stroke(closeButton, C.red, 0.4)

-- SIDEBAR
local sidebar = make("Frame", {
    Position = UDim2.fromOffset(0, 58),
    Size = UDim2.new(0, 185, 1, -58),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
}, main)

make("TextLabel", {
    Position = UDim2.fromOffset(17, 15),
    Size = UDim2.new(1, -30, 0, 18),
    BackgroundTransparency = 1,
    Text = "NAVIGATION",
    TextColor3 = C.muted,
    TextSize = 10,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, sidebar)

local navHolder = make("ScrollingFrame", {
    Position = UDim2.fromOffset(9, 42),
    Size = UDim2.new(1, -18, 1, -52),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = C.purple,
    CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
    Active = true
}, sidebar)

make("UIListLayout", {
    Padding = UDim.new(0, 5),
    SortOrder = Enum.SortOrder.LayoutOrder
}, navHolder)

-- CONTENT
local content = make("Frame", {
    Position = UDim2.fromOffset(185, 58),
    Size = UDim2.new(1, -185, 1, -58),
    BackgroundTransparency = 1
}, main)

local topbar = make("Frame", {
    Size = UDim2.new(1, 0, 0, 62),
    BackgroundTransparency = 1
}, content)

local pageTitle = make("TextLabel", {
    Position = UDim2.fromOffset(22, 12),
    Size = UDim2.new(1, -44, 0, 25),
    BackgroundTransparency = 1,
    Text = "Dashboard",
    TextColor3 = C.white,
    TextSize = 20,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, topbar)

local pageSubtitle = make("TextLabel", {
    Position = UDim2.fromOffset(23, 37),
    Size = UDim2.new(1, -44, 0, 17),
    BackgroundTransparency = 1,
    Text = "Welcome to TVL HUB",
    TextColor3 = C.muted,
    TextSize = 10,
    Font = Enum.Font.Gotham,
    TextXAlignment = Enum.TextXAlignment.Left
}, topbar)

local page = make("ScrollingFrame", {
    Position = UDim2.fromOffset(15, 65),
    Size = UDim2.new(1, -30, 1, -78),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 4,
    ScrollBarImageColor3 = C.neon,
    CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
    Active = true
}, content)

local pageLayout = make("UIListLayout", {
    Padding = UDim.new(0, 11),
    SortOrder = Enum.SortOrder.LayoutOrder
}, page)

-- UI HELPERS
local controls = {}
local navButtons = {}
local favorites = {}

local function clearPage()
    for _, child in ipairs(page:GetChildren()) do
        if child ~= pageLayout then
            child:Destroy()
        end
    end
    controls = {}
    page.CanvasPosition = Vector2.zero
end

local function addSection(name)
    make("TextLabel", {
        Size = UDim2.new(1, -5, 0, 25),
        BackgroundTransparency = 1,
        Text = string.upper(name),
        TextColor3 = C.neon,
        TextSize = 11,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left
    }, page)
end

local function addCard(name, description)
    local card = make("Frame", {
        Size = UDim2.new(1, -5, 0, 69),
        BackgroundColor3 = C.card,
        BorderSizePixel = 0
    }, page)

    corner(card, 11)
    stroke(card, C.purple, 0.82)

    make("TextLabel", {
        Position = UDim2.fromOffset(15, 12),
        Size = UDim2.new(1, -30, 0, 21),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = C.white,
        TextSize = 12,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left
    }, card)

    make("TextLabel", {
        Position = UDim2.fromOffset(15, 35),
        Size = UDim2.new(1, -30, 0, 19),
        BackgroundTransparency = 1,
        Text = description,
        TextColor3 = C.muted,
        TextSize = 9,
        Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left
    }, card)

    table.insert(controls, {name = name, card = card})
    return card
end

local function addToggle(name, description, initial, callback)
    local card = addCard(name, description)

    local toggle = make("TextButton", {
        Position = UDim2.new(1, -65, 0.5, -12),
        Size = UDim2.fromOffset(48, 24),
        BackgroundColor3 = initial and C.purple or Color3.fromRGB(55, 48, 67),
        Text = "",
        AutoButtonColor = false
    }, card)
    corner(toggle, 20)

    local knob = make("Frame", {
        Position = initial and UDim2.new(1, -21, 0, 3) or UDim2.fromOffset(3, 3),
        Size = UDim2.fromOffset(18, 18),
        BackgroundColor3 = C.white,
        BorderSizePixel = 0
    }, toggle)
    corner(knob, 20)

    enabled[name] = initial

    toggle.MouseButton1Click:Connect(function()
        enabled[name] = not enabled[name]

        tween(toggle, 0.18, {
            BackgroundColor3 = enabled[name] and C.purple
                or Color3.fromRGB(55, 48, 67)
        })

        tween(knob, 0.18, {
            Position = enabled[name]
                and UDim2.new(1, -21, 0, 3)
                or UDim2.fromOffset(3, 3)
        })

        if callback then
            callback(enabled[name])
        end
    end)

    return toggle
end

local function addButton(name, description, buttonText, callback)
    local card = addCard(name, description)

    local button = make("TextButton", {
        Position = UDim2.new(1, -115, 0.5, -15),
        Size = UDim2.fromOffset(100, 30),
        BackgroundColor3 = C.purple,
        Text = buttonText,
        TextColor3 = C.white,
        TextSize = 10,
        Font = Enum.Font.GothamBold,
        AutoButtonColor = false
    }, card)

    corner(button, 8)
    gradient(button, C.purple, Color3.fromRGB(90, 40, 160), 0)

    button.MouseButton1Click:Connect(function()
        if callback then callback() end
    end)

    return button
end

local function addInfo(name, description)
    addCard(name, description)
end

-- FISHING PAGE
local function buildFishing()
    addSection("Fishing Controls")

    addToggle(
        "Instant Catch",
        "Instantly finish a valid catch on your own game server",
        instantCatch,
        function(value)
            instantCatch = value

            if FishingEvent then
                FishingEvent:FireServer("InstantCatch", value)
            else
                online.Text = "● OFFLINE"
                online.TextColor3 = C.red
            end
        end
    )

    addButton(
        "Cast Fishing Rod",
        "Start one fishing attempt",
        "CAST",
        function()
            if not FishingEvent then
                online.Text = "● OFFLINE"
                online.TextColor3 = C.red
                return
            end

            if isFishing then return end
            FishingEvent:FireServer("Cast")
        end
    )

    addButton(
        "Cancel Fishing",
        "Cancel the current fishing attempt",
        "CANCEL",
        function()
            if FishingEvent then
                FishingEvent:FireServer("Cancel")
            end
        end
    )

    addSection("Fishing Information")

    local statusCard = addCard(
        "Fishing Status",
        isFishing and "Fishing..." or "Ready"
    )

    local resultCard = addCard(
        "Last Catch",
        lastCatch
    )

    local coinsCard = addCard(
        "Total Coins",
        tostring(currentCoins)
    )

    local function refreshInfo()
        for _, item in ipairs(controls) do
            if item.name == "Fishing Status" then
                local label = item.card:FindFirstChildWhichIsA("TextLabel", true)
                if label then
                    label.Text = isFishing and "Fishing..." or "Ready"
                end
            elseif item.name == "Last Catch" then
                local labels = item.card:GetChildren()
                for _, child in ipairs(labels) do
                    if child:IsA("TextLabel") and child.Text == lastCatch then
                        child.Text = lastCatch
                    end
                end
            end
        end
    end
end

-- DASHBOARD
local function dashboard()
    addSection("Overview")

    local welcome = addCard(
        "WELCOME TO TVL HUB",
        "Your personal control center"
    )

    welcome.Size = UDim2.new(1, -5, 0, 90)

    addSection("Quick Access")

    addButton("Fishing System", "Open fishing controls", "OPEN", function()
        selectCategory("Fishing")
    end)

    addInfo("TVL HUB Version", "v3.5")
    addInfo("Build", "Fishing Integration")
end

-- CATEGORIES
local categories = {
    {"Main", "◆"},
    {"Fishing", "🎣"},
    {"Favorite", "★"},
    {"Teleport", "⌖"},
    {"Shop", "◇"},
    {"Automation", "⚙"},
    {"Event", "✦"},
    {"Trade", "⇄"},
    {"Webhook", "⌁"},
    {"Skin Features", "◈"},
    {"Settings", "☷"}
}

local selected = "Main"

function selectCategory(category)
    selected = category
    clearPage()

    pageTitle.Text = category == "Main" and "Dashboard" or category
    pageSubtitle.Text = "TVL HUB  /  " .. string.upper(category)

    if category == "Main" then
        dashboard()

    elseif category == "Fishing" then
        buildFishing()

    elseif category == "Favorite" then
        addSection("Favorites")
        addInfo("Favorites", "Favorite system will be expanded next.")

    elseif category == "Teleport" then
        addSection("Teleport")
        addInfo("Teleport", "Game-owned destination system")

    elseif category == "Shop" then
        addSection("Shop")
        addInfo("Shop", "Shop interface")

    elseif category == "Automation" then
        addSection("Automation")
        addInfo("Automation", "Game-owned automation settings")

    elseif category == "Event" then
        addSection("Event")
        addInfo("Event", "Event information")

    elseif category == "Trade" then
        addSection("Trade")
        addInfo("Trade", "Trade interface")

    elseif category == "Webhook" then
        addSection("Webhook")
        addInfo("Webhook", "Webhook configuration")

    elseif category == "Skin Features" then
        addSection("Skin Features")
        addInfo("Skin", "Skin preview")

    elseif category == "Settings" then
        addSection("Appearance")

        addButton("Increase UI Size", "Enlarge interface", "+", function()
            uiScale.Scale = math.clamp(uiScale.Scale + 0.05, 0.48, 1.3)
        end)

        addButton("Decrease UI Size", "Shrink interface", "-", function()
            uiScale.Scale = math.clamp(uiScale.Scale - 0.05, 0.48, 1.3)
        end)

        addButton("Reset UI Scale", "Automatic screen scale", "RESET", function()
            updateScale()
        end)
    end

    for name, button in pairs(navButtons) do
        local active = name == category
        tween(button, 0.15, {
            BackgroundColor3 = active
                and Color3.fromRGB(54, 29, 82)
                or C.panel
        })

        local label = button:FindFirstChild("NavText")
        if label then
            label.TextColor3 = active and C.white or C.muted
        end

        local bar = button:FindFirstChild("ActiveBar")
        if bar then
            bar.BackgroundTransparency = active and 0 or 1
        end
    end
end

-- NAVIGATION BUTTONS
for index, data in ipairs(categories) do
    local name = data[1]
    local symbol = data[2]

    local button = make("TextButton", {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = C.panel,
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = index
    }, navHolder)

    corner(button, 9)

    local bar = make("Frame", {
        Name = "ActiveBar",
        Size = UDim2.fromOffset(3, 21),
        Position = UDim2.fromOffset(0, 8),
        BackgroundColor3 = C.neon,
        BackgroundTransparency = 1,
        BorderSizePixel = 0
    }, button)
    corner(bar, 3)

    make("TextLabel", {
        Position = UDim2.fromOffset(12, 0),
        Size = UDim2.fromOffset(25, 38),
        BackgroundTransparency = 1,
        Text = symbol,
        TextColor3 = C.neon,
        TextSize = 15,
        Font = Enum.Font.GothamBold
    }, button)

    make("TextLabel", {
        Name = "NavText",
        Position = UDim2.fromOffset(39, 0),
        Size = UDim2.new(1, -45, 1, 0),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = C.muted,
        TextSize = 11,
        Font = Enum.Font.GothamSemibold,
        TextXAlignment = Enum.TextXAlignment.Left
    }, button)

    navButtons[name] = button

    button.MouseButton1Click:Connect(function()
        selectCategory(name)
    end)
end

-- SERVER RESPONSES
if FishingEvent then
    FishingEvent.OnClientEvent:Connect(function(action, value, coins)
        if action == "Fishing" then
            isFishing = value == true

        elseif action == "Caught" then
            isFishing = false

            if typeof(value) == "table" then
                lastCatch = string.format(
                    "%s | %s | %.2f kg",
                    tostring(value.Name),
                    tostring(value.Rarity),
                    tonumber(value.Weight) or 0
                )
            end

            currentCoins = tonumber(coins) or currentCoins

        elseif action == "ModeChanged" then
            instantCatch = value == true
        end

        if selected == "Fishing" then
            selectCategory("Fishing")
        end
    end)
else
    online.Text = "● OFFLINE"
    online.TextColor3 = C.red
end

-- DRAG MAIN WINDOW
local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType ~= Enum.UserInputType.MouseButton1
        and input.UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    local relativeX = input.Position.X - header.AbsolutePosition.X
    if relativeX > header.AbsoluteSize.X - 145 then return end

    dragging = true
    dragStart = input.Position
    startPosition = main.Position
end)

-- RESIZE
local resizeHandle = make("TextButton", {
    Name = "ResizeHandle",
    Size = UDim2.fromOffset(27, 27),
    Position = UDim2.new(1, -27, 1, -27),
    BackgroundColor3 = C.card2,
    Text = "◢",
    TextColor3 = C.neon,
    TextSize = 17,
    Font = Enum.Font.GothamBold,
    AutoButtonColor = false,
    ZIndex = 10
}, main)

corner(resizeHandle, 7)
stroke(resizeHandle, C.purple, 0.3)

local resizing = false
local resizeStart
local originalWidth
local originalHeight

resizeHandle.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        resizing = true
        resizeStart = input.Position
        originalWidth = main.Size.X.Offset
        originalHeight = main.Size.Y.Offset
        dragging = false
    end
end)

-- MINI LOGO
local miniLogo = make("TextButton", {
    Name = "MiniTVL",
    Size = UDim2.fromOffset(55, 55),
    Position = UDim2.new(0, 20, 0.5, -27),
    BackgroundColor3 = C.purple,
    Text = "TVL",
    TextColor3 = C.white,
    TextSize = 16,
    Font = Enum.Font.GothamBlack,
    Visible = false,
    AutoButtonColor = false
}, gui)

corner(miniLogo, 16)
stroke(miniLogo, C.neon, 0.15, 2)
gradient(miniLogo, C.purple, Color3.fromRGB(65, 25, 115), 45)

-- MINI LOGO DRAG
local miniDragging = false
local miniMoved = false
local miniStart
local miniOriginalPosition

miniLogo.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        miniDragging = true
        miniMoved = false
        miniStart = input.Position
        miniOriginalPosition = miniLogo.Position
    end
end)

-- INPUT MOVEMENT
UIS.InputChanged:Connect(function(input)
    if input.UserInputType ~= Enum.UserInputType.MouseMovement
        and input.UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    if dragging then
        local delta = input.Position - dragStart

        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end

    if resizing then
        local delta = input.Position - resizeStart
        local scale = math.max(uiScale.Scale, 0.1)

        main.Size = UDim2.fromOffset(
            math.clamp(originalWidth + delta.X / scale, 550, 1200),
            math.clamp(originalHeight + delta.Y / scale, 400, 850)
        )
    end

    if miniDragging then
        local delta = input.Position - miniStart

        if math.abs(delta.X) > 5 or math.abs(delta.Y) > 5 then
            miniMoved = true
        end

        miniLogo.Position = UDim2.new(
            miniOriginalPosition.X.Scale,
            miniOriginalPosition.X.Offset + delta.X,
            miniOriginalPosition.Y.Scale,
            miniOriginalPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
        resizing = false
        miniDragging = false
    end
end)

-- MINIMIZE / RESTORE / CLOSE
miniButton.MouseButton1Click:Connect(function()
    main.Visible = false
    miniLogo.Visible = true
end)

miniLogo.MouseButton1Click:Connect(function()
    if miniMoved then
        miniMoved = false
        return
    end

    main.Visible = true
    miniLogo.Visible = false
end)

closeButton.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- START
selectCategory("Main")

print("[TVL HUB v3.5] Fishing integration loaded")
