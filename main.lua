
--[[
    TVL HUB v3.4
    BLACK x NEON PURPLE
    PREMIUM RESPONSIVE UI
    CUSTOM RESIZE + DRAG + SCROLL
    UI ONLY - ROBLOX STUDIO
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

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

-- HELPERS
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
    return x
end

local function stroke(obj, color, transparency, thickness)
    local x = Instance.new("UIStroke")
    x.Color = color or C.purple
    x.Transparency = transparency or 0.5
    x.Thickness = thickness or 1
    x.Parent = obj
    return x
end

local function gradient(obj, color1, color2, rotation)
    local x = Instance.new("UIGradient")
    x.Color = ColorSequence.new(color1, color2)
    x.Rotation = rotation or 0
    x.Parent = obj
    return x
end

local function tween(obj, duration, props)
    TweenService:Create(
        obj,
        TweenInfo.new(duration or 0.18),
        props
    ):Play()
end

-- SCREEN GUI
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
    Text = "PREMIUM UI  •  v3.4",
    TextColor3 = C.neon,
    TextSize = 9,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, header)

local status = make("TextLabel", {
    Position = UDim2.new(1, -190, 0, 18),
    Size = UDim2.fromOffset(75, 22),
    BackgroundColor3 = Color3.fromRGB(37, 25, 55),
    Text = "● ONLINE",
    TextColor3 = C.green,
    TextSize = 10,
    Font = Enum.Font.GothamBold
}, header)

corner(status, 8)

-- MINIMIZE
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

-- CLOSE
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

-- NAVIGATION SCROLL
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
    Active = true,
    ScrollingEnabled = true
}, sidebar)

local navLayout = make("UIListLayout", {
    Padding = UDim.new(0, 5),
    SortOrder = Enum.SortOrder.LayoutOrder
}, navHolder)

-- CONTENT
local content = make("Frame", {
    Position = UDim2.fromOffset(185, 58),
    Size = UDim2.new(1, -185, 1, -58),
    BackgroundTransparency = 1,
    BorderSizePixel = 0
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

local search = make("TextBox", {
    Position = UDim2.new(1, -205, 0, 16),
    Size = UDim2.fromOffset(180, 31),
    BackgroundColor3 = C.card,
    PlaceholderText = "Search features...",
    PlaceholderColor3 = C.muted,
    Text = "",
    TextColor3 = C.white,
    TextSize = 10,
    Font = Enum.Font.Gotham,
    ClearTextOnFocus = false
}, topbar)

corner(search, 9)
stroke(search, C.purple, 0.7)

-- PAGE SCROLL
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
    Active = true,
    ScrollingEnabled = true
}, content)

local pageLayout = make("UIListLayout", {
    Padding = UDim.new(0, 11),
    SortOrder = Enum.SortOrder.LayoutOrder
}, page)

-- CATEGORY DATA
local categories = {
    {"Main", "◆"},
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
local favorites = {}
local enabled = {}
local controls = {}
local navButtons = {}

-- CLEAR PAGE
local function clearPage()
    for _, child in ipairs(page:GetChildren()) do
        if child ~= pageLayout then
            child:Destroy()
        end
    end

    controls = {}
    page.CanvasPosition = Vector2.zero
end

-- SECTION
local function addSection(name)
    return make("TextLabel", {
        Size = UDim2.new(1, -5, 0, 25),
        BackgroundTransparency = 1,
        Text = string.upper(name),
        TextColor3 = C.neon,
        TextSize = 11,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left
    }, page)
end

-- FEATURE CARD
local function addCard(name, description, callback)
    local card = make("Frame", {
        Size = UDim2.new(1, -5, 0, 69),
        BackgroundColor3 = C.card,
        BorderSizePixel = 0
    }, page)

    corner(card, 11)
    stroke(card, C.purple, 0.82)

    local accent = make("Frame", {
        Position = UDim2.fromOffset(0, 13),
        Size = UDim2.fromOffset(3, 42),
        BackgroundColor3 = C.purple,
        BorderSizePixel = 0
    }, card)

    corner(accent, 3)

    make("TextLabel", {
        Position = UDim2.fromOffset(15, 12),
        Size = UDim2.new(1, -155, 0, 21),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = C.white,
        TextSize = 12,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left
    }, card)

    make("TextLabel", {
        Position = UDim2.fromOffset(15, 35),
        Size = UDim2.new(1, -155, 0, 19),
        BackgroundTransparency = 1,
        Text = description,
        TextColor3 = C.muted,
        TextSize = 9,
        Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left
    }, card)

    local fav = make("TextButton", {
        Position = UDim2.new(1, -105, 0.5, -14),
        Size = UDim2.fromOffset(27, 27),
        BackgroundColor3 = C.card2,
        Text = favorites[name] and "★" or "☆",
        TextColor3 = C.neon,
        TextSize = 16,
        Font = Enum.Font.GothamBold,
        AutoButtonColor = false
    }, card)

    corner(fav, 8)

    fav.MouseButton1Click:Connect(function()
        favorites[name] = not favorites[name]
        fav.Text = favorites[name] and "★" or "☆"
    end)

    local toggle = make("TextButton", {
        Position = UDim2.new(1, -65, 0.5, -12),
        Size = UDim2.fromOffset(48, 24),
        BackgroundColor3 = enabled[name] and C.purple or Color3.fromRGB(55, 48, 67),
        Text = "",
        AutoButtonColor = false
    }, card)

    corner(toggle, 20)

    local knob = make("Frame", {
        Position = enabled[name] and UDim2.new(1, -21, 0, 3) or UDim2.fromOffset(3, 3),
        Size = UDim2.fromOffset(18, 18),
        BackgroundColor3 = C.white,
        BorderSizePixel = 0
    }, toggle)

    corner(knob, 20)

    toggle.MouseButton1Click:Connect(function()
        enabled[name] = not enabled[name]

        tween(toggle, 0.18, {
            BackgroundColor3 = enabled[name] and C.purple or Color3.fromRGB(55, 48, 67)
        })

        tween(knob, 0.18, {
            Position = enabled[name] and UDim2.new(1, -21, 0, 3) or UDim2.fromOffset(3, 3)
        })

        if callback then
            callback(enabled[name])
        end
    end)

    table.insert(controls, {
        name = name,
        card = card
    })
end

-- INPUT CARD
local function addInput(name, description, placeholder)
    local card = make("Frame", {
        Size = UDim2.new(1, -5, 0, 77),
        BackgroundColor3 = C.card,
        BorderSizePixel = 0
    }, page)

    corner(card, 11)
    stroke(card, C.purple, 0.82)

    make("TextLabel", {
        Position = UDim2.fromOffset(15, 9),
        Size = UDim2.new(1, -20, 0, 20),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = C.white,
        TextSize = 11,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left
    }, card)

    make("TextLabel", {
        Position = UDim2.fromOffset(15, 29),
        Size = UDim2.new(1, -20, 0, 15),
        BackgroundTransparency = 1,
        Text = description,
        TextColor3 = C.muted,
        TextSize = 9,
        Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left
    }, card)

    local box = make("TextBox", {
        Position = UDim2.new(1, -155, 0, 20),
        Size = UDim2.fromOffset(135, 35),
        BackgroundColor3 = C.card2,
        PlaceholderText = placeholder or "Enter value...",
        PlaceholderColor3 = C.muted,
        Text = "",
        TextColor3 = C.white,
        TextSize = 10,
        Font = Enum.Font.Gotham,
        ClearTextOnFocus = false
    }, card)

    corner(box, 8)
    stroke(box, C.purple, 0.7)
end

-- BUTTON CARD
local function addButton(name, description, buttonText, callback)
    local card = make("Frame", {
        Size = UDim2.new(1, -5, 0, 69),
        BackgroundColor3 = C.card,
        BorderSizePixel = 0
    }, page)

    corner(card, 11)
    stroke(card, C.purple, 0.82)

    make("TextLabel", {
        Position = UDim2.fromOffset(15, 12),
        Size = UDim2.new(1, -145, 0, 20),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = C.white,
        TextSize = 12,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left
    }, card)

    make("TextLabel", {
        Position = UDim2.fromOffset(15, 35),
        Size = UDim2.new(1, -145, 0, 17),
        BackgroundTransparency = 1,
        Text = description,
        TextColor3 = C.muted,
        TextSize = 9,
        Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left
    }, card)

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
end

-- DASHBOARD
local function dashboard()
    addSection("Overview")

    local welcome = make("Frame", {
        Size = UDim2.new(1, -5, 0, 112),
        BackgroundColor3 = C.card2,
        BorderSizePixel = 0
    }, page)

    corner(welcome, 13)
    stroke(welcome, C.purple, 0.3, 1.3)
    gradient(welcome, Color3.fromRGB(54, 24, 86), Color3.fromRGB(24, 17, 38), 0)

    make("TextLabel", {
        Position = UDim2.fromOffset(18, 17),
        Size = UDim2.new(1, -35, 0, 28),
        BackgroundTransparency = 1,
        Text = "WELCOME TO TVL HUB",
        TextColor3 = C.white,
        TextSize = 18,
        Font = Enum.Font.GothamBlack,
        TextXAlignment = Enum.TextXAlignment.Left
    }, welcome)

    make("TextLabel", {
        Position = UDim2.fromOffset(19, 49),
        Size = UDim2.new(1, -35, 0, 35),
        BackgroundTransparency = 1,
        Text = "Your personal control center. Choose a category to explore the interface.",
        TextColor3 = C.light,
        TextSize = 10,
        Font = Enum.Font.Gotham,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left
    }, welcome)

    addSection("Quick access")

    local stats = make("Frame", {
        Size = UDim2.new(1, -5, 0, 83),
        BackgroundTransparency = 1
    }, page)

    local data = {
        {"10", "CATEGORIES"},
        {"v3.4", "VERSION"},
        {"UI", "BUILD"}
    }

    for i, item in ipairs(data) do
        local box = make("Frame", {
            Position = UDim2.new((i - 1) / 3, 4, 0, 0),
            Size = UDim2.new(1 / 3, -9, 1, 0),
            BackgroundColor3 = C.card,
            BorderSizePixel = 0
        }, stats)

        corner(box, 11)
        stroke(box, C.purple, 0.75)

        make("TextLabel", {
            Position = UDim2.fromOffset(0, 12),
            Size = UDim2.new(1, 0, 0, 26),
            BackgroundTransparency = 1,
            Text = item[1],
            TextColor3 = C.neon,
            TextSize = 19,
            Font = Enum.Font.GothamBlack
        }, box)

        make("TextLabel", {
            Position = UDim2.fromOffset(0, 43),
            Size = UDim2.new(1, 0, 0, 16),
            BackgroundTransparency = 1,
            Text = item[2],
            TextColor3 = C.muted,
            TextSize = 9,
            Font = Enum.Font.GothamBold
        }, box)
    end

    addSection("Interface options")
    addCard("Quick Menu", "Example interface toggle")
    addCard("Visual Preview", "Example visual toggle")
    addCard("Notification Preview", "Example notification toggle")
    addCard("Compact Layout", "Example layout toggle")
    addCard("Theme Preview", "Example theme toggle")
end

-- BUILD CATEGORY
local function buildPage(category)
    clearPage()

    pageTitle.Text = category == "Main" and "Dashboard" or category
    pageSubtitle.Text = "TVL HUB  /  " .. string.upper(category)

    if category == "Main" then
        dashboard()

    elseif category == "Favorite" then
        addSection("Saved features")

        local count = 0

        for name in pairs(favorites) do
            if favorites[name] then
                addCard(name, "Saved favorite feature")
                count += 1
            end
        end

        if count == 0 then
            addSection("No favorites yet")
            addButton(
                "Your favorites are empty",
                "Press the star on a feature to save it.",
                "OK"
            )
        end

    elseif category == "Teleport" then
        addSection("Teleport controls")
        addButton("Location Selector", "Example location interface", "SELECT")
        addInput("Position X", "Example coordinate input", "0")
        addInput("Position Y", "Example coordinate input", "0")
        addInput("Position Z", "Example coordinate input", "0")

    elseif category == "Shop" then
        addSection("Shop interface")
        addCard("Shop Interface", "Example shop option")
        addCard("Item Preview", "Example item preview option")
        addButton("Refresh Shop", "Example interface button", "REFRESH")

    elseif category == "Automation" then
        addSection("Automation interface")
        addCard("Automation Panel", "Example automation toggle")
        addCard("Auto Mode Preview", "Example mode toggle")
        addInput("Interval", "Example interval setting", "5")

    elseif category == "Event" then
        addSection("Event interface")
        addCard("Event Tracker", "Example event toggle")
        addCard("Event Notifications", "Example notification toggle")
        addButton("Refresh Events", "Example event button", "REFRESH")

    elseif category == "Trade" then
        addSection("Trade interface")
        addCard("Trade Notifications", "Example notification toggle")
        addCard("Trade Preview", "Example preview toggle")
        addInput("Player Name", "Example text input", "Username")

    elseif category == "Webhook" then
        addSection("Webhook configuration")
        addInput("Webhook URL", "Example URL field", "https://")
        addCard("Webhook Notifications", "Example notification toggle")
        addButton("Test Webhook UI", "Visual placeholder only", "TEST")

    elseif category == "Skin Features" then
        addSection("Skin interface")
        addCard("Skin Preview", "Example skin toggle")
        addCard("Color Preview", "Example color toggle")
        addInput("Custom Color", "Example color setting", "#A34DFF")

    elseif category == "Settings" then
        addSection("Appearance")

        addButton("Increase UI Size", "Make interface larger", "+", function()
            uiScale.Scale = math.clamp(uiScale.Scale + 0.05, 0.48, 1.3)
        end)

        addButton("Decrease UI Size", "Make interface smaller", "-", function()
            uiScale.Scale = math.clamp(uiScale.Scale - 0.05, 0.48, 1.3)
        end)

        addButton("Reset UI Scale", "Restore automatic screen scale", "RESET", function()
            updateScale()
        end)

        addSection("Configuration")

        addButton("Reset Toggles", "Turn off example toggles", "RESET", function()
            table.clear(enabled)
            buildPage("Settings")
        end)

        addButton("UI Information", "TVL HUB version 3.4", "INFO")
    end
end

-- NAVIGATION
local function selectCategory(category)
    selected = category
    search.Text = ""

    buildPage(category)

    for name, button in pairs(navButtons) do
        local active = name == category

        tween(button, 0.15, {
            BackgroundColor3 = active and Color3.fromRGB(54, 29, 82) or C.panel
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

-- SEARCH
search:GetPropertyChangedSignal("Text"):Connect(function()
    local query = string.lower(search.Text)

    for _, item in ipairs(controls) do
        item.card.Visible =
            query == "" or string.find(
                string.lower(item.name),
                query,
                1,
                true
            ) ~= nil
    end
end)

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

    if relativeX > header.AbsoluteSize.X - 145 then
        return
    end

    dragging = true
    dragStart = input.Position
    startPosition = main.Position
end)

-- CUSTOM RESIZE HANDLE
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

        local newWidth = math.clamp(
            originalWidth + delta.X / scale,
            550,
            1200
        )

        local newHeight = math.clamp(
            originalHeight + delta.Y / scale,
            400,
            850
        )

        main.Size = UDim2.fromOffset(newWidth, newHeight)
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

-- INPUT END
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = false
        resizing = false
        miniDragging = false
    end
end)

-- MINIMIZE
miniButton.MouseButton1Click:Connect(function()
    main.Visible = false
    miniLogo.Visible = true
end)

-- RESTORE
miniLogo.MouseButton1Click:Connect(function()
    if miniMoved then
        miniMoved = false
        return
    end

    main.Visible = true
    miniLogo.Visible = false
end)

-- CLOSE
closeButton.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- START
selectCategory("Main")

print("[TVL HUB v3.4] Premium UI loaded successfully")
