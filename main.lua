
--[[
    TVL HUB
    Fish It Edition
    Version 1.0
    UI Framework
]]

local TVL = {
    Name = "TVL HUB",
    Version = "1.0",
    Game = "Fish It",
    Theme = "Purple",
    Loaded = false
}

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local Colors = {
    Background = Color3.fromRGB(12, 11, 17),
    Sidebar = Color3.fromRGB(18, 16, 25),
    Panel = Color3.fromRGB(26, 23, 35),
    Purple = Color3.fromRGB(145, 85, 255),
    White = Color3.fromRGB(245, 245, 250),
    Gray = Color3.fromRGB(145, 140, 160)
}

-- Remove previous interface
local previous = PlayerGui:FindFirstChild("TVL_HUB")

if previous then
    previous:Destroy()
end

-- Main GUI
local GUI = Instance.new("ScreenGui")
GUI.Name = "TVL_HUB"
GUI.ResetOnSpawn = false
GUI.DisplayOrder = 999
GUI.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(540, 390)
Main.Position = UDim2.fromScale(0.5, 0.5)
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.BackgroundColor3 = Colors.Background
Main.BorderSizePixel = 0
Main.Parent = GUI

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 14)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Colors.Purple
MainStroke.Transparency = 0.65
MainStroke.Parent = Main

-- Responsive scaling
local Scale = Instance.new("UIScale")
Scale.Scale = math.clamp(
    workspace.CurrentCamera.ViewportSize.X / 650,
    0.65,
    1
)
Scale.Parent = Main

-- Sidebar
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 145, 1, 0)
Sidebar.BackgroundColor3 = Colors.Sidebar
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main

local SideCorner = Instance.new("UICorner")
SideCorner.CornerRadius = UDim.new(0, 14)
SideCorner.Parent = Sidebar

local Logo = Instance.new("TextLabel")
Logo.Size = UDim2.new(1, -15, 0, 45)
Logo.Position = UDim2.fromOffset(10, 15)
Logo.BackgroundTransparency = 1
Logo.Text = "TVL HUB"
Logo.TextColor3 = Colors.Purple
Logo.TextSize = 22
Logo.Font = Enum.Font.GothamBold
Logo.Parent = Sidebar

local SubLogo = Instance.new("TextLabel")
SubLogo.Size = UDim2.new(1, 0, 0, 20)
SubLogo.Position = UDim2.fromOffset(0, 52)
SubLogo.BackgroundTransparency = 1
SubLogo.Text = "FISH IT EDITION"
SubLogo.TextColor3 = Colors.Gray
SubLogo.TextSize = 9
SubLogo.Font = Enum.Font.GothamBold
SubLogo.Parent = Sidebar

-- Navigation
local Navigation = Instance.new("Frame")
Navigation.Size = UDim2.new(1, -14, 1, -100)
Navigation.Position = UDim2.fromOffset(7, 90)
Navigation.BackgroundTransparency = 1
Navigation.Parent = Sidebar

local NavLayout = Instance.new("UIListLayout")
NavLayout.Padding = UDim.new(0, 7)
NavLayout.Parent = Navigation

-- Content
local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -145, 1, 0)
Content.Position = UDim2.fromOffset(145, 0)
Content.BackgroundTransparency = 1
Content.Parent = Main

local Header = Instance.new("TextLabel")
Header.Size = UDim2.new(1, -30, 0, 45)
Header.Position = UDim2.fromOffset(15, 5)
Header.BackgroundTransparency = 1
Header.Text = "FISH IT  /  DASHBOARD"
Header.TextColor3 = Colors.White
Header.TextSize = 14
Header.Font = Enum.Font.GothamBold
Header.TextXAlignment = Enum.TextXAlignment.Left
Header.Parent = Content

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(28, 28)
Close.Position = UDim2.new(1, -38, 0, 12)
Close.BackgroundColor3 = Colors.Panel
Close.Text = "×"
Close.TextColor3 = Colors.White
Close.TextSize = 18
Close.Parent = Content

Instance.new("UICorner", Close).CornerRadius = UDim.new(0, 7)

Close.MouseButton1Click:Connect(function()
    GUI:Destroy()
end)

local Page = Instance.new("ScrollingFrame")
Page.Size = UDim2.new(1, -30, 1, -65)
Page.Position = UDim2.fromOffset(15, 55)
Page.BackgroundTransparency = 1
Page.BorderSizePixel = 0
Page.ScrollBarThickness = 2
Page.ScrollBarImageColor3 = Colors.Purple
Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
Page.CanvasSize = UDim2.new()
Page.Parent = Content

local PageLayout = Instance.new("UIListLayout")
PageLayout.Padding = UDim.new(0, 10)
PageLayout.Parent = Page

local function CreateLabel(text, size, color)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -5, 0, size)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = color or Colors.White
    label.TextSize = 14
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = Page
    return label
end

local function CreateCard(text)
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, -5, 0, 60)
    card.BackgroundColor3 = Colors.Panel
    card.BorderSizePixel = 0
    card.Parent = Page

    Instance.new("UICorner", card).CornerRadius =
        UDim.new(0, 9)

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -20, 1, 0)
    title.Position = UDim2.fromOffset(12, 0)
    title.BackgroundTransparency = 1
    title.Text = text
    title.TextColor3 = Colors.White
    title.TextSize = 13
    title.Font = Enum.Font.GothamMedium
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = card

    return card
end

local function CreateToggle(text)
    local card = CreateCard(text)

    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(43, 23)
    button.Position = UDim2.new(1, -55, 0.5, -11)
    button.BackgroundColor3 = Colors.Gray
    button.Text = ""
    button.Parent = card

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(1, 0)

    local enabled = false

    button.MouseButton1Click:Connect(function()
        enabled = not enabled

        TweenService:Create(button, TweenInfo.new(0.2), {
            BackgroundColor3 = enabled and Colors.Purple
                or Colors.Gray
        }):Play()
    end)
end

local Pages = {
    HOME = function()
        CreateLabel("Welcome to TVL HUB", 35, Colors.Purple)
        CreateCard("Fish It Edition")
        CreateCard("Version 1.0")
        CreateCard("Interface successfully loaded")
    end,

    FISHING = function()
        CreateLabel("FISHING SETTINGS", 35)
        CreateToggle("Fishing Interface")
        CreateToggle("Show Fishing Status")
    end,

    ["AUTO FARM"] = function()
        CreateLabel("AUTOMATION", 35)
        CreateToggle("Auto Farm Interface")
        CreateToggle("Auto Sell Interface")
    end,

    TELEPORT = function()
        CreateLabel("TELEPORT", 35)
        CreateCard("Teleport module - Coming Soon")
    end,

    PLAYER = function()
        CreateLabel("PLAYER SETTINGS", 35)
        CreateToggle("Player Information")
    end,

    SETTINGS = function()
        CreateLabel("SETTINGS", 35)
        CreateToggle("UI Effects")
        CreateCard("TVL HUB | Fish It")
    end
}

local function OpenPage(name)
    for _, child in ipairs(Page:GetChildren()) do
        if child ~= PageLayout then
            child:Destroy()
        end
    end

    Header.Text = "FISH IT  /  " .. name

    if Pages[name] then
        Pages[name]()
    end
end

for name in pairs(Pages) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 35)
    button.BackgroundColor3 = Colors.Panel
    button.BackgroundTransparency = 1
    button.Text = name
    button.TextColor3 = Colors.Gray
    button.TextSize = 11
    button.Font = Enum.Font.GothamBold
    button.Parent = Navigation

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 7)

    button.MouseButton1Click:Connect(function()
        OpenPage(name)
    end)
end

OpenPage("HOME")

TVL.Loaded = true

print("TVL HUB v1.0 loaded successfully")
