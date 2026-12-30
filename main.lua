
--[[
    TVL HUB v3.1
    BLACK x NEON PURPLE
    RESPONSIVE UI ENGINE
    UI / CONFIGURATION PROTOTYPE
    For your own Roblox Studio experience
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Remove previous version
local old = playerGui:FindFirstChild("TVL_HUB")
if old then old:Destroy() end

local C = {
    bg = Color3.fromRGB(12, 10, 16),
    panel = Color3.fromRGB(22, 18, 28),
    card = Color3.fromRGB(34, 28, 42),
    purple = Color3.fromRGB(155, 45, 255),
    bright = Color3.fromRGB(195, 115, 255),
    white = Color3.fromRGB(245, 240, 255),
    muted = Color3.fromRGB(155, 145, 165),
    green = Color3.fromRGB(65, 220, 125)
}

local gui = Instance.new("ScreenGui")
gui.Name = "TVL_HUB"
gui.ResetOnSpawn = false
gui.DisplayOrder = 50
gui.Parent = playerGui

local function create(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props or {}) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function corner(obj, radius)
    create("UICorner", {
        CornerRadius = UDim.new(0, radius or 8)
    }, obj)
end

local function label(parent, value, size, position, fontSize, color)
    return create("TextLabel", {
        BackgroundTransparency = 1,
        Size = size,
        Position = position,
        Text = value,
        TextColor3 = color or C.white,
        TextSize = fontSize or 13,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextWrapped = true
    }, parent)
end

local function button(parent, value, size, position)
    local b = create("TextButton", {
        Size = size,
        Position = position,
        BackgroundColor3 = C.card,
        Text = value,
        TextColor3 = C.white,
        TextSize = 12,
        Font = Enum.Font.GothamBold,
        AutoButtonColor = true
    }, parent)
    corner(b, 7)
    return b
end

-- Main window
local main = create("Frame", {
    Name = "Main",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromScale(0.88, 0.82),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0,
    ClipsDescendants = true
}, gui)
corner(main, 12)

create("UIStroke", {
    Color = C.purple,
    Thickness = 1.5
}, main)

local uiScale = create("UIScale", {
    Scale = 1
}, main)

local function updateScale()
    local camera = workspace.CurrentCamera
    if not camera then return end

    local viewport = camera.ViewportSize
    local fit = math.min(viewport.X / 850, viewport.Y / 570)
    uiScale.Scale = math.clamp(fit, 0.55, 1)
end

updateScale()
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(updateScale)

if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
end

-- Header
local header = create("Frame", {
    Size = UDim2.new(1, 0, 0, 48),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
}, main)

label(header, "TVL HUB v3.1",
    UDim2.new(0.55, 0, 1, 0),
    UDim2.fromOffset(15, 0), 17, C.bright)

label(header, "UI CONTROL PANEL",
    UDim2.new(0.3, 0, 1, 0),
    UDim2.new(0.52, 0, 0, 0), 10, C.muted)

local miniButton = button(header, "_",
    UDim2.fromOffset(34, 30),
    UDim2.new(1, -76, 0, 9))

local closeButton = button(header, "X",
    UDim2.fromOffset(34, 30),
    UDim2.new(1, -39, 0, 9))

-- Sidebar
local sidebar = create("Frame", {
    Position = UDim2.fromOffset(0, 48),
    Size = UDim2.new(0, 175, 1, -48),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
}, main)

local search = create("TextBox", {
    Position = UDim2.fromOffset(9, 10),
    Size = UDim2.new(1, -18, 0, 36),
    BackgroundColor3 = C.card,
    Text = "",
    PlaceholderText = "Search menu...",
    PlaceholderColor3 = C.muted,
    TextColor3 = C.white,
    TextSize = 11,
    Font = Enum.Font.Gotham,
    ClearTextOnFocus = false
}, sidebar)
corner(search, 7)

local navScroll = create("ScrollingFrame", {
    Position = UDim2.fromOffset(5, 55),
    Size = UDim2.new(1, -10, 1, -62),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    CanvasSize = UDim2.new()
}, sidebar)

local navLayout = create("UIListLayout", {
    Padding = UDim.new(0, 6),
    SortOrder = Enum.SortOrder.LayoutOrder
}, navScroll)

navLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    navScroll.CanvasSize = UDim2.fromOffset(0, navLayout.AbsoluteContentSize.Y + 8)
end)

-- Content
local content = create("Frame", {
    Position = UDim2.fromOffset(175, 48),
    Size = UDim2.new(1, -175, 1, -48),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0
}, main)

local pageTitle = label(content, "Main",
    UDim2.new(1, -25, 0, 38),
    UDim2.fromOffset(15, 5), 19, C.white)

local pageScroll = create("ScrollingFrame", {
    Position = UDim2.fromOffset(10, 48),
    Size = UDim2.new(1, -20, 1, -58),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    CanvasSize = UDim2.new()
}, content)

local pageLayout = create("UIListLayout", {
    Padding = UDim.new(0, 8),
    SortOrder = Enum.SortOrder.LayoutOrder
}, pageScroll)

pageLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    pageScroll.CanvasSize = UDim2.fromOffset(0, pageLayout.AbsoluteContentSize.Y + 15)
end)

-- Feature data
local categories = {
    "Main", "Favorite", "Teleport", "Shop",
    "Automation", "Event", "Trade",
    "Webhook", "Skin Features", "Settings"
}

local icons = {
    Main = "[M]",
    Favorite = "[F]",
    Teleport = "[T]",
    Shop = "[S]",
    Automation = "[A]",
    Event = "[E]",
    Trade = "[TR]",
    Webhook = "[W]",
    ["Skin Features"] = "[SK]",
    Settings = "[SET]"
}

local values = {}
local favorites = {}
local navButtons = {}
local activePage = "Main"

local function clearPage()
    for _, child in ipairs(pageScroll:GetChildren()) do
        if child ~= pageLayout and not child:IsA("UIPadding") then
            child:Destroy()
        end
    end
end

local function section(title)
    label(pageScroll, title,
        UDim2.new(1, -10, 0, 30),
        UDim2.new(), 12, C.bright)
end

local function addToggle(name, description)
    local card = create("Frame", {
        Size = UDim2.new(1, -8, 0, 62),
        BackgroundColor3 = C.card,
        BorderSizePixel = 0
    }, pageScroll)
    corner(card, 8)

    label(card, name,
        UDim2.new(0.65, -5, 0, 26),
        UDim2.fromOffset(12, 4), 12, C.white)

    label(card, description or "Local configuration",
        UDim2.new(0.65, -5, 0, 22),
        UDim2.fromOffset(12, 32), 9, C.muted)

    values[name] = values[name] or false

    local toggle = button(card,
        values[name] and "ON" or "OFF",
        UDim2.fromOffset(52, 29),
        UDim2.new(1, -63, 0.5, -14))

    toggle.BackgroundColor3 = values[name] and C.purple or C.panel

    toggle.Activated:Connect(function()
        values[name] = not values[name]
        toggle.Text = values[name] and "ON" or "OFF"
        toggle.BackgroundColor3 = values[name] and C.purple or C.panel
    end)

    local fav = button(card,
        favorites[name] and "*" or "+",
        UDim2.fromOffset(24, 25),
        UDim2.new(1, -91, 0.5, -12))

    fav.Activated:Connect(function()
        favorites[name] = not favorites[name]
        fav.Text = favorites[name] and "*" or "+"
    end)
end

local function addDropdown(name, options)
    local card = create("Frame", {
        Size = UDim2.new(1, -8, 0, 55),
        BackgroundColor3 = C.card,
        BorderSizePixel = 0
    }, pageScroll)
    corner(card, 8)

    label(card, name,
        UDim2.new(0.42, 0, 1, 0),
        UDim2.fromOffset(12, 0), 12, C.white)

    local index = 1
    values[name] = values[name] or options[1]

    for i, option in ipairs(options) do
        if option == values[name] then
            index = i
        end
    end

    local select = button(card, tostring(values[name]) .. "  >",
        UDim2.new(0.48, -8, 0, 34),
        UDim2.new(0.50, 0, 0.5, -17))

    select.Activated:Connect(function()
        index = index % #options + 1
        values[name] = options[index]
        select.Text = tostring(options[index]) .. "  >"
    end)
end

local function addInput(name, default)
    local card = create("Frame", {
        Size = UDim2.new(1, -8, 0, 55),
        BackgroundColor3 = C.card,
        BorderSizePixel = 0
    }, pageScroll)
    corner(card, 8)

    label(card, name,
        UDim2.new(0.45, -5, 1, 0),
        UDim2.fromOffset(12, 0), 12, C.white)

    values[name] = values[name] or default

    local input = create("TextBox", {
        Size = UDim2.new(0.45, -8, 0, 34),
        Position = UDim2.new(0.52, 0, 0.5, -17),
        BackgroundColor3 = C.panel,
        Text = tostring(values[name]),
        TextColor3 = C.white,
        PlaceholderText = "Enter value",
        TextSize = 12,
        Font = Enum.Font.Gotham,
        ClearTextOnFocus = false
    }, card)
    corner(input, 7)

    input.FocusLost:Connect(function()
        local number = tonumber(input.Text)
        if number then
            values[name] = number
        else
            input.Text = tostring(values[name])
        end
    end)
end

local function showPage(page)
    activePage = page
    pageTitle.Text = page
    clearPage()

    if page == "Main" then
        section("GENERAL CONFIGURATION")
        addDropdown("Mode", {"Perfect", "Normal", "Custom"})
        addInput("Complete Delay", 0.2)
        addDropdown("Preset", {"Default", "Preset A", "Preset B"})
        section("MAIN CONTROLS")
        addToggle("Instant Mode", "Local UI setting")
        addToggle("Visual Mode", "Local UI setting")
        addToggle("Advanced Mode", "Local UI setting")

    elseif page == "Favorite" then
        section("YOUR FAVORITES")
        local found = false
        for name, enabled in pairs(favorites) do
            if enabled then
                addToggle(name, "Favorite configuration")
                found = true
            end
        end
        if not found then
            section("No favorites saved yet.")
        end

    elseif page == "Teleport" then
        section("LOCATION CONFIGURATION")
        addDropdown("Destination", {"Spawn", "Area A", "Area B"})
        addToggle("Save Location")
        addToggle("Auto Return")

    elseif page == "Shop" then
        section("SHOP CONFIGURATION")
        addToggle("Auto Purchase")
        addToggle("Purchase Notifications")
        addInput("Purchase Delay", 1)

    elseif page == "Automation" then
        section("AUTOMATION CONFIGURATION")
        addToggle("Auto Start")
        addToggle("Auto Collect")
        addToggle("Auto Repeat")
        addToggle("Auto Reconnect")
        addInput("Action Delay", 1)

    elseif page == "Event" then
        section("EVENT CONFIGURATION")
        addToggle("Event Notifications")
        addToggle("Event Reminder")
        addDropdown("Event Mode", {"Manual", "Scheduled", "Custom"})

    elseif page == "Trade" then
        section("TRADE CONFIGURATION")
        addToggle("Trade Notifications")
        addToggle("Trade Confirmation")
        addDropdown("Trade Mode", {"Manual", "Confirm First"})

    elseif page == "Webhook" then
        section("WEBHOOK CONFIGURATION")
        addToggle("Enable Notifications")
        addInput("Notification Delay", 1)

    elseif page == "Skin Features" then
        section("APPEARANCE")
        addDropdown("Theme", {"Neon Purple", "Dark", "Light"})
        addToggle("Animations")

    elseif page == "Settings" then
        section("INTERFACE SETTINGS")
        addInput("UI Scale (%)", 100)

        local reset = button(pageScroll, "RESET CONFIGURATION",
            UDim2.new(1, -8, 0, 42), UDim2.new())

        reset.Activated:Connect(function()
            values = {}
            favorites = {}
            showPage("Settings")
        end)
    end
end

-- Navigation
for i, name in ipairs(categories) do
    local nav = button(navScroll,
        icons[name] .. "   " .. name,
        UDim2.new(1, -4, 0, 43),
        UDim2.new())

    nav.LayoutOrder = i
    nav.TextXAlignment = Enum.TextXAlignment.Left
    nav.TextSize = 11
    navButtons[name] = nav

    nav.Activated:Connect(function()
        showPage(name)
        for pageName, btn in pairs(navButtons) do
            btn.BackgroundColor3 = pageName == name and C.purple or C.card
        end
    end)
end

search:GetPropertyChangedSignal("Text"):Connect(function()
    local query = string.lower(search.Text)
    for name, nav in pairs(navButtons) do
        nav.Visible = query == "" or string.find(string.lower(name), query, 1, true) ~= nil
    end
end)

-- Minimize / restore
local mini = create("TextButton", {
    Name = "TVL_Mini",
    Size = UDim2.fromOffset(48, 48),
    Position = UDim2.new(0, 15, 0.5, -24),
    BackgroundColor3 = C.panel,
    Text = "TVL",
    TextColor3 = C.bright,
    TextSize = 13,
    Font = Enum.Font.GothamBold,
    Visible = false
}, gui)
corner(mini, 12)

mini.Activated:Connect(function()
    main.Visible = true
    mini.Visible = false
end)

miniButton.Activated:Connect(function()
    main.Visible = false
    mini.Visible = true
end)

closeButton.Activated:Connect(function()
    gui:Destroy()
end)

-- Drag window on touch or mouse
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

showPage("Main")
navButtons.Main.BackgroundColor3 = C.purple

print("[TVL HUB v3.1] UI Engine loaded")
