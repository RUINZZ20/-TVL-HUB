
--[[
    TVL HUB v1.2
    BLACK x NEON PURPLE
    GUI TEST BUILD
    UI ONLY - NO GAMEPLAY EXPLOITS
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local Player = Players.LocalPlayer

-- CLEAN OLD GUI
pcall(function()
    local old = CoreGui:FindFirstChild("TVL_HUB_V12")
    if old then old:Destroy() end
end)

local GUI = Instance.new("ScreenGui")
GUI.Name = "TVL_HUB_V12"
GUI.ResetOnSpawn = false
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local success = pcall(function()
    GUI.Parent = CoreGui
end)

if not success or not GUI.Parent then
    GUI.Parent = Player:WaitForChild("PlayerGui")
end

-- COLORS
local C = {
    Background = Color3.fromRGB(10, 9, 14),
    Sidebar = Color3.fromRGB(15, 13, 21),
    Card = Color3.fromRGB(23, 19, 32),
    CardHover = Color3.fromRGB(37, 27, 52),
    Purple = Color3.fromRGB(174, 92, 255),
    PurpleDark = Color3.fromRGB(105, 48, 165),
    White = Color3.fromRGB(245, 240, 255),
    Gray = Color3.fromRGB(145, 137, 158),
    Green = Color3.fromRGB(80, 220, 145),
}

local function Create(class, properties, parent)
    local object = Instance.new(class)

    for key, value in pairs(properties) do
        object[key] = value
    end

    object.Parent = parent
    return object
end

local function Round(object, radius)
    Create("UICorner", {
        CornerRadius = UDim.new(0, radius)
    }, object)
end

local function Outline(object, color, transparency)
    Create("UIStroke", {
        Color = color or C.Purple,
        Transparency = transparency or 0.5,
        Thickness = 1
    }, object)
end

local function Animate(object, properties, duration)
    TweenService:Create(
        object,
        TweenInfo.new(duration or 0.18, Enum.EasingStyle.Quad),
        properties
    ):Play()
end

-- MAIN WINDOW
local Main = Create("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(760, 470),
    Position = UDim2.new(0.5, -380, 0.5, -235),
    BackgroundColor3 = C.Background,
    BorderSizePixel = 0,
    ClipsDescendants = true
}, GUI)

Round(Main, 14)
Outline(Main, C.Purple, 0.25)

-- RESPONSIVE SCALE
local Scale = Create("UIScale", {
    Scale = 1
}, Main)

local function UpdateScale()
    local camera = workspace.CurrentCamera
    if not camera then return end

    local viewport = camera.ViewportSize
    Scale.Scale = math.min(
        1,
        viewport.X / 790,
        viewport.Y / 500
    )
end

UpdateScale()

if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(UpdateScale)
end

-- SIDEBAR
local Sidebar = Create("Frame", {
    Size = UDim2.new(0, 175, 1, 0),
    BackgroundColor3 = C.Sidebar,
    BorderSizePixel = 0
}, Main)

local Logo = Create("TextLabel", {
    Size = UDim2.new(1, -20, 0, 42),
    Position = UDim2.fromOffset(12, 12),
    BackgroundTransparency = 1,
    Text = "TVL HUB",
    TextColor3 = C.Purple,
    Font = Enum.Font.GothamBlack,
    TextSize = 25,
    TextXAlignment = Enum.TextXAlignment.Left
}, Sidebar)

local Version = Create("TextLabel", {
    Size = UDim2.new(1, -20, 0, 18),
    Position = UDim2.fromOffset(13, 49),
    BackgroundTransparency = 1,
    Text = "FISH IT EDITION  •  V1.2",
    TextColor3 = C.Gray,
    Font = Enum.Font.Gotham,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left
}, Sidebar)

Create("Frame", {
    Size = UDim2.new(1, -24, 0, 1),
    Position = UDim2.fromOffset(12, 77),
    BackgroundColor3 = C.PurpleDark,
    BackgroundTransparency = 0.4,
    BorderSizePixel = 0
}, Sidebar)

-- CONTENT
local Content = Create("Frame", {
    Position = UDim2.fromOffset(175, 0),
    Size = UDim2.new(1, -175, 1, 0),
    BackgroundTransparency = 1
}, Main)

local Header = Create("Frame", {
    Size = UDim2.new(1, 0, 0, 65),
    BackgroundTransparency = 1
}, Content)

local Heading = Create("TextLabel", {
    Position = UDim2.fromOffset(20, 13),
    Size = UDim2.new(1, -120, 0, 27),
    BackgroundTransparency = 1,
    Text = "Welcome to TVL HUB",
    TextColor3 = C.White,
    Font = Enum.Font.GothamBold,
    TextSize = 20,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

local SubHeading = Create("TextLabel", {
    Position = UDim2.fromOffset(21, 40),
    Size = UDim2.new(1, -120, 0, 16),
    BackgroundTransparency = 1,
    Text = "BLACK x NEON PURPLE",
    TextColor3 = C.Gray,
    Font = Enum.Font.Gotham,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

local Minimize = Create("TextButton", {
    Size = UDim2.fromOffset(30, 28),
    Position = UDim2.new(1, -72, 0, 18),
    BackgroundColor3 = C.Card,
    Text = "—",
    TextColor3 = C.White,
    Font = Enum.Font.GothamBold,
    TextSize = 16,
    AutoButtonColor = false
}, Header)
Round(Minimize, 7)

local Close = Create("TextButton", {
    Size = UDim2.fromOffset(30, 28),
    Position = UDim2.new(1, -36, 0, 18),
    BackgroundColor3 = Color3.fromRGB(75, 30, 50),
    Text = "×",
    TextColor3 = C.White,
    Font = Enum.Font.GothamBold,
    TextSize = 17,
    AutoButtonColor = false
}, Header)
Round(Close, 7)

-- SEARCH
local Search = Create("TextBox", {
    Position = UDim2.fromOffset(20, 70),
    Size = UDim2.new(1, -40, 0, 36),
    BackgroundColor3 = C.Card,
    PlaceholderText = "Search options...",
    PlaceholderColor3 = C.Gray,
    Text = "",
    TextColor3 = C.White,
    Font = Enum.Font.Gotham,
    TextSize = 12,
    ClearTextOnFocus = false
}, Content)
Round(Search, 8)
Outline(Search, C.PurpleDark, 0.7)

-- OPTION LIST
local List = Create("ScrollingFrame", {
    Position = UDim2.fromOffset(20, 118),
    Size = UDim2.new(1, -40, 1, -145),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = C.Purple,
    CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y
}, Content)

local ListLayout = Create("UIListLayout", {
    Padding = UDim.new(0, 9),
    SortOrder = Enum.SortOrder.LayoutOrder
}, List)

-- CATEGORY DATA
local Categories = {
    Main = {
        "Dashboard",
        "Welcome Panel",
        "Interface Status"
    },

    Favorite = {
        "Favorite Option 1",
        "Favorite Option 2"
    },

    Automation = {
        "Auto Cast UI",
        "Auto Reel UI",
        "Auto Sell UI",
        "Auto Equip UI"
    },

    Teleport = {
        "Location Selector UI",
        "Position Display UI"
    },

    Event = {
        "Event Information",
        "Event Tracker UI"
    },

    Trade = {
        "Trade Panel UI",
        "Trade Notification UI"
    },

    Webhook = {
        "Webhook Settings UI",
        "Notification Preview"
    },

    Settings = {
        "Interface Animation",
        "Compact Mode",
        "Show Notifications"
    }
}

local NavButtons = {}
local ToggleStates = {}
local ActiveCategory = "Main"

local function ClearList()
    for _, child in ipairs(List:GetChildren()) do
        if child:IsA("Frame") or child:IsA("TextLabel") then
            child:Destroy()
        end
    end
end

local function CreateOption(name)
    local Card = Create("Frame", {
        Size = UDim2.new(1, -8, 0, 58),
        BackgroundColor3 = C.Card,
        BorderSizePixel = 0
    }, List)

    Round(Card, 9)

    local Accent = Create("Frame", {
        Size = UDim2.new(0, 3, 0, 28),
        Position = UDim2.fromOffset(0, 15),
        BackgroundColor3 = C.Purple,
        BorderSizePixel = 0
    }, Card)
    Round(Accent, 3)

    Create("TextLabel", {
        Position = UDim2.fromOffset(15, 0),
        Size = UDim2.new(1, -110, 1, 0),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = C.White,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left
    }, Card)

    local Button = Create("TextButton", {
        Size = UDim2.fromOffset(62, 28),
        Position = UDim2.new(1, -76, 0.5, -14),
        BackgroundColor3 = C.CardHover,
        Text = "OFF",
        TextColor3 = C.White,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        AutoButtonColor = false
    }, Card)
    Round(Button, 8)

    local function Refresh()
        local state = ToggleStates[name] == true

        Button.Text = state and "ON" or "OFF"
        Button.BackgroundColor3 = state and C.Purple or C.CardHover
    end

    Refresh()

    Button.MouseButton1Click:Connect(function()
        ToggleStates[name] = not ToggleStates[name]
        Refresh()
    end)

    Card.MouseEnter:Connect(function()
        Animate(Card, {BackgroundColor3 = C.CardHover})
    end)

    Card.MouseLeave:Connect(function()
        Animate(Card, {BackgroundColor3 = C.Card})
    end)
end

local function Render()
    ClearList()

    local count = 0
    local query = string.lower(Search.Text)

    for _, name in ipairs(Categories[ActiveCategory] or {}) do
        if query == "" or string.find(string.lower(name), query, 1, true) then
            CreateOption(name)
            count += 1
        end
    end

    if count == 0 then
        Create("TextLabel", {
            Size = UDim2.new(1, -8, 0, 50),
            BackgroundTransparency = 1,
            Text = "No options found",
            TextColor3 = C.Gray,
            Font = Enum.Font.Gotham,
            TextSize = 13
        }, List)
    end
end

-- NAVIGATION
local function CreateNavigation(name, index)
    local Button = Create("TextButton", {
        Size = UDim2.new(1, -20, 0, 35),
        Position = UDim2.fromOffset(10, 91 + ((index - 1) * 41)),
        BackgroundColor3 = name == ActiveCategory and C.PurpleDark or C.Sidebar,
        Text = "   " .. name,
        TextColor3 = name == ActiveCategory and C.White or C.Gray,
        Font = Enum.Font.GothamMedium,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false
    }, Sidebar)

    Round(Button, 7)
    NavButtons[name] = Button

    Button.MouseButton1Click:Connect(function()
        ActiveCategory = name
        Heading.Text = name
        Search.Text = ""

        for category, nav in pairs(NavButtons) do
            local selected = category == name
            Animate(nav, {
                BackgroundColor3 = selected and C.PurpleDark or C.Sidebar,
                TextColor3 = selected and C.White or C.Gray
            })
        end

        Render()
    end)
end

local navOrder = {
    "Main",
    "Favorite",
    "Automation",
    "Teleport",
    "Event",
    "Trade",
    "Webhook",
    "Settings"
}

for index, name in ipairs(navOrder) do
    CreateNavigation(name, index)
end

Search:GetPropertyChangedSignal("Text"):Connect(Render)

-- DRAG WINDOW
local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart

        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- MINIMIZE
local minimized = false

Minimize.MouseButton1Click:Connect(function()
    minimized = not minimized

    if minimized then
        Animate(Main, {Size = UDim2.fromOffset(760, 65)}, 0.2)
    else
        Animate(Main, {Size = UDim2.fromOffset(760, 470)}, 0.2)
    end
end)

-- CLOSE
Close.MouseButton1Click:Connect(function()
    GUI:Destroy()
end)

-- INITIALIZE
Render()

print("TVL HUB v1.2 loaded successfully")

