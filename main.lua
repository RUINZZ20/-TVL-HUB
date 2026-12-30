
--[[
    TVL HUB v3.0
    GAME AUTOMATION HUB
    BLACK x NEON PURPLE
    ANDROID UI
    CONFIGURATION UI PROTOTYPE
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

local parent
pcall(function()
    parent = gethui()
end)
if not parent then
    parent = player:WaitForChild("PlayerGui")
end

pcall(function()
    local old = parent:FindFirstChild("TVL_HUB")
    if old then old:Destroy() end
end)

local C = {
    bg = Color3.fromRGB(12,10,16),
    panel = Color3.fromRGB(22,18,28),
    card = Color3.fromRGB(32,26,40),
    purple = Color3.fromRGB(155,45,255),
    bright = Color3.fromRGB(190,100,255),
    white = Color3.fromRGB(245,240,255),
    muted = Color3.fromRGB(155,145,165),
    green = Color3.fromRGB(60,220,120),
    orange = Color3.fromRGB(255,110,40)
}

local gui = Instance.new("ScreenGui")
gui.Name = "TVL_HUB"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
gui.Parent = parent

local scale = 0.75

local function create(class, props, parentObj)
    local obj = Instance.new(class)
    for k,v in pairs(props or {}) do
        obj[k] = v
    end
    obj.Parent = parentObj
    return obj
end

local function round(obj, radius)
    create("UICorner", {
        CornerRadius = UDim.new(0,radius or 8)
    },obj)
end

local function stroke(obj, color)
    create("UIStroke", {
        Color = color or C.purple,
        Thickness = 1
    },obj)
end

local function text(parentObj, value, size, position, font, color)
    return create("TextLabel", {
        BackgroundTransparency = 1,
        Size = size,
        Position = position,
        Text = value,
        TextColor3 = color or C.white,
        TextSize = font or 13,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left
    },parentObj)
end

local function makeButton(parentObj, value, size, position)
    local b = create("TextButton", {
        Size = size,
        Position = position,
        BackgroundColor3 = C.card,
        Text = value,
        TextColor3 = C.white,
        TextSize = 12,
        Font = Enum.Font.GothamBold,
        AutoButtonColor = true
    },parentObj)
    round(b,7)
    return b
end

-- MAIN WINDOW
local main = create("Frame", {
    Name = "Main",
    Size = UDim2.new(0,760,0,460),
    Position = UDim2.new(0.5,-380,0.5,-230),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0
},gui)

round(main,12)
stroke(main)

local uiScale = create("UIScale", {
    Scale = scale
},main)

-- HEADER
local header = create("Frame", {
    Size = UDim2.new(1,0,0,48),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
},main)
round(header,10)

text(header,"♛  TVL HUB v3.0",
    UDim2.new(0,240,1,0),
    UDim2.new(0,15,0,0),18,C.bright)

text(header,"GAME AUTOMATION CONTROL PANEL",
    UDim2.new(0,280,1,0),
    UDim2.new(0,250,0,0),10,C.muted)

local minimize = makeButton(header,"—",
    UDim2.new(0,32,0,30),
    UDim2.new(1,-75,0,9))

local close = makeButton(header,"×",
    UDim2.new(0,32,0,30),
    UDim2.new(1,-38,0,9))

-- SIDEBAR
local sidebar = create("Frame", {
    Position = UDim2.new(0,0,0,48),
    Size = UDim2.new(0,175,1,-48),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
},main)

local search = create("TextBox", {
    Position = UDim2.new(0,10,0,12),
    Size = UDim2.new(1,-20,0,36),
    BackgroundColor3 = C.card,
    Text = "",
    PlaceholderText = "⌕  Search feature...",
    PlaceholderColor3 = C.muted,
    TextColor3 = C.white,
    TextSize = 11,
    Font = Enum.Font.Gotham,
    ClearTextOnFocus = false
},sidebar)
round(search,8)

local navScroll = create("ScrollingFrame", {
    Position = UDim2.new(0,5,0,58),
    Size = UDim2.new(1,-10,1,-68),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 2,
    CanvasSize = UDim2.new(0,0,0,0)
},sidebar)

local navLayout = create("UIListLayout", {
    Padding = UDim.new(0,6),
    SortOrder = Enum.SortOrder.LayoutOrder
},navScroll)

-- CONTENT
local content = create("Frame", {
    Position = UDim2.new(0,175,0,48),
    Size = UDim2.new(1,-175,1,-48),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0
},main)

local pageHeader = text(content,"Main",
    UDim2.new(1,-30,0,35),
    UDim2.new(0,18,0,10),19,C.white)

local accent = create("Frame", {
    Position = UDim2.new(0,0,0,12),
    Size = UDim2.new(0,4,0,23),
    BackgroundColor3 = C.orange,
    BorderSizePixel = 0
},content)
round(accent,3)

local pageScroll = create("ScrollingFrame", {
    Position = UDim2.new(0,10,0,50),
    Size = UDim2.new(1,-20,1,-65),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    CanvasSize = UDim2.new(0,0,0,0)
},content)

local pageLayout = create("UIListLayout", {
    Padding = UDim.new(0,8),
    SortOrder = Enum.SortOrder.LayoutOrder
},pageScroll)

pageLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    pageScroll.CanvasSize = UDim2.new(
        0,0,0,pageLayout.AbsoluteContentSize.Y+15
    )
end)

-- FEATURE DATA
local categories = {
    "Main",
    "Favorite",
    "Teleport",
    "Shop",
    "Automation",
    "Event",
    "Trade",
    "Webhook",
    "Skin Features",
    "Settings"
}

local icons = {
    Main = "⌂",
    Favorite = "★",
    Teleport = "✣",
    Shop = "🛒",
    Automation = "▶",
    Event = "♛",
    Trade = "⇄",
    Webhook = "➤",
    ["Skin Features"] = "◈",
    Settings = "⚙"
}

local activePage = "Main"
local favorites = {}
local values = {}

local navButtons = {}

-- CLEAR PAGE
local function clearPage()
    for _,v in ipairs(pageScroll:GetChildren()) do
        if v:IsA("Frame") or v:IsA("TextLabel") then
            v:Destroy()
        end
    end
end

local function addSection(title)
    local section = create("TextLabel", {
        Size = UDim2.new(1,-10,0,32),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = C.bright,
        TextSize = 13,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left
    },pageScroll)
    return section
end

local function addToggle(name, description)
    local card = create("Frame", {
        Size = UDim2.new(1,-8,0,60),
        BackgroundColor3 = C.card,
        BorderSizePixel = 0
    },pageScroll)
    round(card,8)

    text(card,name,
        UDim2.new(0.65,0,0,25),
        UDim2.new(0,12,0,5),12,C.white)

    text(card,description,
        UDim2.new(0.7,0,0,20),
        UDim2.new(0,12,0,32),9,C.muted)

    values[name] = values[name] or false

    local toggle = makeButton(
        card,
        values[name] and "ON" or "OFF",
        UDim2.new(0,55,0,29),
        UDim2.new(1,-68,0.5,-14)
    )

    toggle.BackgroundColor3 =
        values[name] and C.purple or C.panel

    toggle.Activated:Connect(function()
        values[name] = not values[name]
        toggle.Text = values[name] and "ON" or "OFF"
        toggle.BackgroundColor3 =
            values[name] and C.purple or C.panel
    end)

    local fav = makeButton(
        card,
        favorites[name] and "★" or "☆",
        UDim2.new(0,27,0,27),
        UDim2.new(1,-100,0.5,-13)
    )

    fav.Activated:Connect(function()
        favorites[name] = not favorites[name]
        fav.Text = favorites[name] and "★" or "☆"
    end)
end

local function addDropdown(name, options)
    local card = create("Frame", {
        Size = UDim2.new(1,-8,0,55),
        BackgroundColor3 = C.card,
        BorderSizePixel = 0
    },pageScroll)
    round(card,8)

    text(card,name,
        UDim2.new(0.45,0,1,0),
        UDim2.new(0,12,0,0),12,C.white)

    local index = 1

    local select = makeButton(
        card,options[index].."  ▾",
        UDim2.new(0,210,0,35),
        UDim2.new(1,-225,0.5,-17)
    )

    select.Activated:Connect(function()
        index = index % #options + 1
        select.Text = options[index].."  ▾"
        values[name] = options[index]
    end)

    values[name] = options[index]
end

local function addInput(name, default)
    local card = create("Frame", {
        Size = UDim2.new(1,-8,0,55),
        BackgroundColor3 = C.card,
        BorderSizePixel = 0
    },pageScroll)
    round(card,8)

    text(card,name,
        UDim2.new(0.45,0,1,0),
        UDim2.new(0,12,0,0),12,C.white)

    local input = create("TextBox", {
        Size = UDim2.new(0,190,0,34),
        Position = UDim2.new(1,-205,0.5,-17),
        BackgroundColor3 = C.panel,
        Text = tostring(default),
        TextColor3 = C.white,
        TextSize = 12,
        Font = Enum.Font.Gotham,
        ClearTextOnFocus = false
    },card)
    round(input,7)

    values[name] = default

    input.FocusLost:Connect(function()
        local number = tonumber(input.Text)
        if number then
            values[name] = number
        else
            input.Text = tostring(values[name])
        end
    end)
end

-- PAGE BUILDER
local function showPage(page)
    activePage = page
    pageHeader.Text = page
    clearPage()

    if page == "Main" then
        addSection("GENERAL CONFIGURATION")
        addDropdown("Mode",{"Perfect","Normal","Custom"})
        addInput("Complete Delay",0.2)
        addDropdown("Preset",{"Default","Preset A","Preset B"})
        addSection("MAIN CONTROLS")
        addToggle("Instant Mode","Configuration toggle")
        addToggle("Visual Mode","Configuration toggle")
        addToggle("Advanced Mode","Configuration toggle")

    elseif page == "Favorite" then
        addSection("YOUR FAVORITES")
        local found = false
        for name,_ in pairs(favorites) do
            if favorites[name] then
                addToggle(name,"Saved favorite configuration")
                found = true
            end
        end
        if not found then
            addSection("No favorites yet. Tap ☆ on a feature.")
        end

    elseif page == "Teleport" then
        addSection("LOCATION CONFIGURATION")
        addDropdown("Destination",{"Spawn","Area A","Area B","Area C"})
        addToggle("Save Location","Store a test location")
        addToggle("Auto Return","Configuration toggle")

    elseif page == "Shop" then
        addSection("SHOP CONFIGURATION")
        addToggle("Auto Purchase","Configuration toggle")
        addToggle("Purchase Notifications","Configuration toggle")
        addInput("Purchase Delay",1)

    elseif page == "Automation" then
        addSection("AUTOMATION CONFIGURATION")
        addToggle("Auto Start","Configuration toggle")
        addToggle("Auto Collect","Configuration toggle")
        addToggle("Auto Repeat","Configuration toggle")
        addToggle("Auto Reconnect","Configuration toggle")
        addInput("Action Delay",1)

    elseif page == "Event" then
        addSection("EVENT CONFIGURATION")
        addToggle("Event Notifications","Configuration toggle")
        addToggle("Event Reminder","Configuration toggle")
        addDropdown("Event Mode",{"Manual","Scheduled","Custom"})

    elseif page == "Trade" then
        addSection("TRADE CONFIGURATION")
        addToggle("Trade Notifications","Configuration toggle")
        addToggle("Trade Confirmation","Configuration toggle")
        addDropdown("Trade Mode",{"Manual","Confirm First"})

    elseif page == "Webhook" then
        addSection("WEBHOOK CONFIGURATION")
        addInput("Notification Delay",1)
        addToggle("Enable Notifications","Local UI setting")
        addToggle("Event Alerts","Local UI setting")

    elseif page == "Skin Features" then
        addSection("VISUAL CONFIGURATION")
        addToggle("Neon Effects","UI appearance")
        addToggle("Glow Effects","UI appearance")
        addDropdown("Accent Color",{"Purple","Blue","Pink"})

    elseif page == "Settings" then
        addSection("INTERFACE SETTINGS")
        addInput("UI Scale (%)",75)
        addSection("WINDOW SIZE")
        local minus = makeButton(
            pageScroll,"−",
            UDim2.new(0,60,0,40),
            UDim2.new(0,0,0,0)
        )
        local plus = makeButton(
            pageScroll,"+",
            UDim2.new(0,60,0,40),
            UDim2.new(0,0,0,0)
        )
        local reset = makeButton(
            pageScroll,"RESET",
            UDim2.new(0,90,0,40),
            UDim2.new(0,0,0,0)
        )

        minus.Activated:Connect(function()
            scale = math.max(0.5,scale-0.05)
            uiScale.Scale = scale
        end)

        plus.Activated:Connect(function()
            scale = math.min(1.2,scale+0.05)
            uiScale.Scale = scale
        end)

        reset.Activated:Connect(function()
            scale = 0.75
            uiScale.Scale = scale
        end)
    end
end

-- NAVIGATION
for i,name in ipairs(categories) do
    local b = makeButton(
        navScroll,
        (icons[name] or "•").."   "..name,
        UDim2.new(1,-5,0,40),
        UDim2.new(0,0,0,0)
    )

    b.LayoutOrder = i
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.TextSize = 12
    b.BackgroundColor3 = name == "Main" and C.purple or C.card

    navButtons[name] = b

    b.Activated:Connect(function()
        for _,buttonObj in pairs(navButtons) do
            buttonObj.BackgroundColor3 = C.card
        end
        b.BackgroundColor3 = C.purple
        showPage(name)
    end)
end

navScroll.CanvasSize = UDim2.new(0,0,0,#categories*46)

-- SEARCH
search:GetPropertyChangedSignal("Text"):Connect(function()
    local query = string.lower(search.Text)
    for name,b in pairs(navButtons) do
        b.Visible = query == "" or
            string.find(string.lower(name),query,1,true) ~= nil
    end
end)

-- DRAG WINDOW
local dragging = false
local dragStart
local startPos

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position-dragStart
        main.Position = UDim2.new(
            startPos.X.Scale,startPos.X.Offset+delta.X,
            startPos.Y.Scale,startPos.Y.Offset+delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- MINI LOGO
local mini = makeButton(
    gui,"♛",
    UDim2.new(0,60,0,60),
    UDim2.new(0,15,0.5,-30)
)
mini.TextSize = 37
mini.TextColor3 = C.bright
mini.Visible = false
stroke(mini)

minimize.Activated:Connect(function()
    main.Visible = false
    mini.Visible = true
end)

mini.Activated:Connect(function()
    mini.Visible = false
    main.Visible = true
end)

close.Activated:Connect(function()
    gui:Destroy()
end)

-- INITIALIZE
showPage("Main")

print("[TVL HUB v3.0] Automation UI loaded")
