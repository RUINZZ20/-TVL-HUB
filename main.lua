
-- =========================================
-- TVL HUB v1.1
-- FISH IT EDITION
-- BLACK x NEON PURPLE
-- GUI FOUNDATION
-- =========================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local C = {
    Background = Color3.fromRGB(12, 11, 17),
    Sidebar = Color3.fromRGB(17, 15, 24),
    Panel = Color3.fromRGB(25, 23, 33),
    Purple = Color3.fromRGB(139, 65, 255),
    PurpleDark = Color3.fromRGB(75, 35, 145),
    White = Color3.fromRGB(245, 245, 250),
    Gray = Color3.fromRGB(155, 150, 170),
    Green = Color3.fromRGB(40, 220, 120)
}

local old = PlayerGui:FindFirstChild("TVL_HUB")
if old then old:Destroy() end

local GUI = Instance.new("ScreenGui")
GUI.Name = "TVL_HUB"
GUI.ResetOnSpawn = false
GUI.DisplayOrder = 999
GUI.Parent = PlayerGui

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function stroke(obj, color, transparency)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Transparency = transparency or 0
    s.Parent = obj
end

local function create(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

-- MAIN WINDOW

local Main = create("Frame", {
    Name = "Main",
    Size = UDim2.fromScale(0.94, 0.82),
    Position = UDim2.fromScale(0.5, 0.5),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = C.Background,
    BorderSizePixel = 0
}, GUI)

corner(Main, 16)
stroke(Main, C.PurpleDark, 0.3)

local Constraint = Instance.new("UISizeConstraint")
Constraint.MinSize = Vector2.new(320, 350)
Constraint.MaxSize = Vector2.new(1150, 750)
Constraint.Parent = Main

local Scale = Instance.new("UIScale")
Scale.Scale = 1
Scale.Parent = Main

-- SIDEBAR

local Sidebar = create("Frame", {
    Size = UDim2.new(0.24, 0, 1, 0),
    BackgroundColor3 = C.Sidebar,
    BorderSizePixel = 0
}, Main)

corner(Sidebar, 16)

create("TextLabel", {
    Size = UDim2.new(1, 0, 0, 75),
    Position = UDim2.fromOffset(0, 12),
    BackgroundTransparency = 1,
    Text = "♛",
    TextColor3 = C.Purple,
    TextSize = 55,
    Font = Enum.Font.GothamBold
}, Sidebar)

create("TextLabel", {
    Size = UDim2.new(1, 0, 0, 35),
    Position = UDim2.fromOffset(0, 82),
    BackgroundTransparency = 1,
    Text = "TVL HUB",
    TextColor3 = C.White,
    TextSize = 25,
    Font = Enum.Font.GothamBold
}, Sidebar)

create("TextLabel", {
    Size = UDim2.new(1, 0, 0, 25),
    Position = UDim2.fromOffset(0, 115),
    BackgroundTransparency = 1,
    Text = "Fish It • Premium Script",
    TextColor3 = C.Gray,
    TextSize = 11,
    Font = Enum.Font.Gotham
}, Sidebar)

local Nav = create("Frame", {
    Size = UDim2.new(1, -18, 0, 260),
    Position = UDim2.fromOffset(9, 160),
    BackgroundTransparency = 1
}, Sidebar)

local NavLayout = create("UIListLayout", {
    Padding = UDim.new(0, 6),
    SortOrder = Enum.SortOrder.LayoutOrder
}, Nav)

-- CONTENT

local Content = create("Frame", {
    Size = UDim2.new(0.76, 0, 1, 0),
    Position = UDim2.new(0.24, 0, 0, 0),
    BackgroundTransparency = 1
}, Main)

local Header = create("Frame", {
    Size = UDim2.new(1, 0, 0, 48),
    BackgroundTransparency = 1
}, Content)

create("TextLabel", {
    Size = UDim2.new(0.8, 0, 1, 0),
    Position = UDim2.fromOffset(20, 0),
    BackgroundTransparency = 1,
    Text = "◈   Roblox    |    Fish It",
    TextColor3 = C.White,
    TextSize = 13,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

local Close = create("TextButton", {
    Size = UDim2.fromOffset(35, 35),
    Position = UDim2.new(1, -45, 0, 6),
    BackgroundColor3 = C.Panel,
    Text = "×",
    TextColor3 = C.White,
    TextSize = 22,
    Font = Enum.Font.Gotham
}, Header)
corner(Close, 8)

Close.MouseButton1Click:Connect(function()
    GUI:Destroy()
end)

local Page = create("ScrollingFrame", {
    Size = UDim2.new(1, -25, 1, -65),
    Position = UDim2.fromOffset(15, 55),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = C.Purple,
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2.new()
}, Content)

local Layout = create("UIListLayout", {
    Padding = UDim.new(0, 10)
}, Page)

local Padding = create("UIPadding", {
    PaddingBottom = UDim.new(0, 12)
}, Page)

local function label(parent, text, size, color, height)
    return create("TextLabel", {
        Size = UDim2.new(1, -10, 0, height or 30),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = color or C.White,
        TextSize = size or 14,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left
    }, parent)
end

local function card(parent, height)
    local f = create("Frame", {
        Size = UDim2.new(1, -5, 0, height or 55),
        BackgroundColor3 = C.Panel,
        BorderSizePixel = 0
    }, parent)
    corner(f, 10)
    stroke(f, C.PurpleDark, 0.8)
    return f
end

local function toggle(parent, title)
    local f = card(parent, 43)

    label(f, title, 12, C.White, 43).Position =
        UDim2.fromOffset(12, 0)

    local button = create("TextButton", {
        Size = UDim2.fromOffset(42, 23),
        Position = UDim2.new(1, -53, 0.5, -11),
        BackgroundColor3 = Color3.fromRGB(53, 50, 63),
        Text = ""
    }, f)

    corner(button, 20)

    local knob = create("Frame", {
        Size = UDim2.fromOffset(17, 17),
        Position = UDim2.fromOffset(3, 3),
        BackgroundColor3 = C.White
    }, button)

    corner(knob, 20)

    local enabled = false

    button.MouseButton1Click:Connect(function()
        enabled = not enabled

        TweenService:Create(button, TweenInfo.new(0.2), {
            BackgroundColor3 = enabled and C.Purple
                or Color3.fromRGB(53, 50, 63)
        }):Play()

        TweenService:Create(knob, TweenInfo.new(0.2), {
            Position = enabled
                and UDim2.fromOffset(22, 3)
                or UDim2.fromOffset(3, 3)
        }):Play()
    end)

    return button
end

local function clearPage()
    for _, child in ipairs(Page:GetChildren()) do
        if child ~= Layout and child ~= Padding then
            child:Destroy()
        end
    end
end

local function createHome()
    clearPage()

    label(Page, "♛   Welcome to TVL HUB", 22, C.White, 35)
    label(Page, "Enjoy your fishing journey! 💜", 12, C.Gray, 25)

    local hero = card(Page, 100)

    label(hero, "🎣   Fish It", 18, C.White, 30).Position =
        UDim2.fromOffset(15, 12)

    label(hero, "Auto Farm • Teleport • More Features", 11, C.Gray, 25).Position =
        UDim2.fromOffset(15, 43)

    label(hero, "TVL HUB  •  VERSION 1.1", 11, C.Purple, 25).Position =
        UDim2.fromOffset(15, 68)

    label(Page, "AUTO FARM", 14, C.Purple, 25)
    toggle(Page, "Auto Cast")
    toggle(Page, "Auto Reel")
    toggle(Page, "Auto Sell")
    toggle(Page, "Auto Equip Best Rod")

    label(Page, "TELEPORT", 14, C.Purple, 25)
    toggle(Page, "Spawn")
    toggle(Page, "Shop")
    toggle(Page, "AFK Area")
    toggle(Page, "The Kraken")

    local footer = card(Page, 45)
    label(footer, "ⓘ   TVL HUB — Fish It", 12, C.White, 22).Position =
        UDim2.fromOffset(12, 2)
    label(footer, "Fish more. Earn more. Have fun!", 10, C.Gray, 18).Position =
        UDim2.fromOffset(12, 23)
end

local function createOther(name)
    clearPage()
    label(Page, name, 20, C.Purple, 35)

    if name == "AUTO FARM" then
        toggle(Page, "Auto Cast Interface")
        toggle(Page, "Auto Reel Interface")
        toggle(Page, "Auto Sell Interface")
        toggle(Page, "Auto Equip Best Rod Interface")
    elseif name == "TELEPORT" then
        card(Page, 55)
        label(Page, "Teleport options coming soon", 12, C.Gray, 55)
    elseif name == "PLAYER" then
        toggle(Page, "Player Information")
    elseif name == "MISC" then
        toggle(Page, "UI Effects")
    elseif name == "SETTINGS" then
        toggle(Page, "Compact Mode")
        toggle(Page, "Animations")
    end
end

-- NAVIGATION

local tabs = {
    {"⌂", "Home"},
    {"♧", "Auto Farm"},
    {"●", "Teleport"},
    {"♙", "Player"},
    {"★", "Misc"},
    {"⚙", "Settings"}
}

for index, data in ipairs(tabs) do
    local icon, name = data[1], data[2]

    local button = create("TextButton", {
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundColor3 = C.Sidebar,
        BackgroundTransparency = 1,
        Text = icon .. "     " .. name,
        TextColor3 = C.Gray,
        TextSize = 12,
        Font = Enum.Font.GothamBold,
        LayoutOrder = index
    }, Nav)

    corner(button, 9)

    button.MouseButton1Click:Connect(function()
        for _, item in ipairs(Nav:GetChildren()) do
            if item:IsA("TextButton") then
                item.BackgroundTransparency = 1
                item.TextColor3 = C.Gray
            end
        end

        button.BackgroundColor3 = C.PurpleDark
        button.BackgroundTransparency = 0
        button.TextColor3 = C.White

        if name == "Home" then
            createHome()
        else
            createOther(string.upper(name))
        end
    end)

    if name == "Home" then
        button.BackgroundColor3 = C.PurpleDark
        button.BackgroundTransparency = 0
        button.TextColor3 = C.White
    end
end

-- STATUS

local Status = card(Sidebar, 65)
Status.Size = UDim2.new(1, -20, 0, 65)
Status.Position = UDim2.new(0, 10, 1, -78)
Status.AnchorPoint = Vector2.new(0, 0)

create("Frame", {
    Size = UDim2.fromOffset(12, 12),
    Position = UDim2.fromOffset(12, 15),
    BackgroundColor3 = C.Green,
    BorderSizePixel = 0
}, Status)

label(Status, "Status", 11, C.Gray, 20).Position =
    UDim2.fromOffset(32, 8)

label(Status, "Ready to use!", 11, C.Purple, 20).Position =
    UDim2.fromOffset(32, 29)

createHome()

print("TVL HUB v1.1 GUI loaded")
