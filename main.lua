
--[[
    TVL HUB v2.1
    PREMIUM UI REDESIGN
    BLACK x NEON PURPLE
    ANDROID FRIENDLY
    UI / DEMO ONLY
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

-- CLEAN OLD GUI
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

-- COLORS
local C = {
    bg = Color3.fromRGB(9, 7, 15),
    panel = Color3.fromRGB(19, 15, 28),
    card = Color3.fromRGB(29, 22, 42),
    purple = Color3.fromRGB(157, 45, 255),
    bright = Color3.fromRGB(190, 90, 255),
    white = Color3.fromRGB(245, 240, 255),
    muted = Color3.fromRGB(155, 145, 170),
    green = Color3.fromRGB(65, 235, 120)
}

local gui = Instance.new("ScreenGui")
gui.Name = "TVL_HUB"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999
gui.Parent = parent

-- HELPERS
local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function outline(obj, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness or 1
    s.Parent = obj
end

local function label(parentObj, text, size, position, fontSize, color)
    local t = Instance.new("TextLabel")
    t.BackgroundTransparency = 1
    t.Size = size
    t.Position = position
    t.Text = text
    t.TextSize = fontSize
    t.TextColor3 = color or C.white
    t.Font = Enum.Font.GothamBold
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.Parent = parentObj
    return t
end

local function button(parentObj, text, size, position)
    local b = Instance.new("TextButton")
    b.Size = size
    b.Position = position
    b.BackgroundColor3 = C.card
    b.Text = text
    b.TextColor3 = C.white
    b.TextSize = 13
    b.Font = Enum.Font.GothamBold
    b.AutoButtonColor = true
    b.Parent = parentObj
    corner(b, 8)
    return b
end

-- MAIN WINDOW
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 650, 0, 410)
main.Position = UDim2.new(0.5, -325, 0.5, -205)
main.BackgroundColor3 = C.bg
main.BorderSizePixel = 0
main.Parent = gui
corner(main, 13)
outline(main, C.purple, 2)

-- HEADER
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 53)
header.BackgroundColor3 = C.panel
header.BorderSizePixel = 0
header.Parent = main
corner(header, 12)

local crown = label(
    header, "♛",
    UDim2.new(0, 48, 1, 0),
    UDim2.new(0, 12, 0, 0), 34, C.bright
)
crown.TextXAlignment = Enum.TextXAlignment.Center

label(
    header, "TVL HUB v2.1",
    UDim2.new(0, 200, 0, 30),
    UDim2.new(0, 65, 0, 7), 18, C.white
)

label(
    header, "ZENITH STYLE  •  PREMIUM",
    UDim2.new(0, 220, 0, 18),
    UDim2.new(0, 66, 0, 29), 9, C.muted
)

local minimize = button(
    header, "—",
    UDim2.new(0, 32, 0, 32),
    UDim2.new(1, -78, 0, 10)
)

local close = button(
    header, "×",
    UDim2.new(0, 32, 0, 32),
    UDim2.new(1, -39, 0, 10)
)

-- SIDEBAR
local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.new(0, 0, 0, 53)
sidebar.Size = UDim2.new(0, 145, 1, -53)
sidebar.BackgroundColor3 = C.panel
sidebar.BorderSizePixel = 0
sidebar.Parent = main

local brand = label(
    sidebar, "♛  TVL HUB",
    UDim2.new(1, -18, 0, 40),
    UDim2.new(0, 13, 0, 13), 17, C.bright
)

local navArea = Instance.new("Frame")
navArea.Position = UDim2.new(0, 8, 0, 65)
navArea.Size = UDim2.new(1, -16, 0, 220)
navArea.BackgroundTransparency = 1
navArea.Parent = sidebar

local pages = {
    {"⌂", "Home"},
    {"▣", "Scripts"},
    {"</>", "Editor"},
    {"⚙", "Settings"}
}

local selectedPage = "Home"
local navButtons = {}

-- CONTENT
local content = Instance.new("Frame")
content.Position = UDim2.new(0, 145, 0, 53)
content.Size = UDim2.new(1, -145, 1, -75)
content.BackgroundTransparency = 1
content.Parent = main

local status = label(
    main, "●  STATUS: READY",
    UDim2.new(0, 180, 0, 22),
    UDim2.new(0, 14, 1, -24), 10, C.green
)

label(
    main, "♥ Made with love by TVL Team",
    UDim2.new(0, 190, 0, 22),
    UDim2.new(1, -205, 1, -24), 9, C.muted
)

-- PAGE CONTENT
local function clearContent()
    for _, v in ipairs(content:GetChildren()) do
        v:Destroy()
    end
end

local function makeToggle(parentObj, title, description, y)
    local card = Instance.new("Frame")
    card.Size = UDim2.new(0.47, 0, 0, 57)
    card.Position = UDim2.new(0, 15, 0, y)
    card.BackgroundColor3 = C.card
    card.BorderSizePixel = 0
    card.Parent = parentObj
    corner(card, 9)

    label(
        card, title,
        UDim2.new(1, -65, 0, 22),
        UDim2.new(0, 12, 0, 6), 12, C.white
    )

    label(
        card, description,
        UDim2.new(1, -65, 0, 17),
        UDim2.new(0, 12, 0, 29), 9, C.muted
    )

    local active = false

    local toggle = button(
        card, "OFF",
        UDim2.new(0, 43, 0, 25),
        UDim2.new(1, -53, 0.5, -12)
    )

    toggle.Activated:Connect(function()
        active = not active
        toggle.Text = active and "ON" or "OFF"
        toggle.BackgroundColor3 = active and C.purple or C.panel
    end)
end

local function showPage(page)
    selectedPage = page
    clearContent()

    if page == "Home" then
        label(
            content, "Welcome to",
            UDim2.new(0, 300, 0, 28),
            UDim2.new(0, 18, 0, 12), 19, C.white
        )

        label(
            content, "TVL HUB!",
            UDim2.new(0, 300, 0, 35),
            UDim2.new(0, 18, 0, 38), 26, C.bright
        )

        local banner = Instance.new("Frame")
        banner.Position = UDim2.new(0, 15, 0, 80)
        banner.Size = UDim2.new(1, -30, 0, 90)
        banner.BackgroundColor3 = C.card
        banner.BorderSizePixel = 0
        banner.Parent = content
        corner(banner, 10)
        outline(banner, Color3.fromRGB(70, 35, 105), 1)

        label(
            banner, "♛",
            UDim2.new(0, 90, 1, 0),
            UDim2.new(1, -100, 0, 0), 65, C.purple
        )

        label(
            banner, "BLACK x NEON PURPLE",
            UDim2.new(0, 260, 0, 24),
            UDim2.new(0, 16, 0, 17), 14, C.bright
        )

        label(
            banner, "Your personal script workspace",
            UDim2.new(0, 270, 0, 20),
            UDim2.new(0, 16, 0, 48), 11, C.white
        )

        label(
            content, "QUICK FEATURES",
            UDim2.new(0, 250, 0, 24),
            UDim2.new(0, 17, 0, 184), 14, C.white
        )

        makeToggle(content, "Lua Editor", "Editor interface", 215)
        makeToggle(content, "Dark Theme", "Visual theme", 215)

        local second = Instance.new("Frame")
        second.Size = UDim2.new(1, 0, 0, 1)
        second.BackgroundTransparency = 1
        second.Parent = content

    elseif page == "Scripts" then
        label(
            content, "SCRIPT LIBRARY",
            UDim2.new(1, -30, 0, 35),
            UDim2.new(0, 18, 0, 15), 19, C.bright
        )

        label(
            content, "Your local workspace",
            UDim2.new(1, -30, 0, 25),
            UDim2.new(0, 18, 0, 52), 11, C.muted
        )

        local info = Instance.new("Frame")
        info.Position = UDim2.new(0, 18, 0, 95)
        info.Size = UDim2.new(1, -36, 0, 70)
        info.BackgroundColor3 = C.card
        info.Parent = content
        corner(info, 9)

        label(
            info, "No scripts added yet",
            UDim2.new(1, -20, 0, 28),
            UDim2.new(0, 12, 0, 10), 13, C.white
        )

        label(
            info, "Add your own Lua test files.",
            UDim2.new(1, -20, 0, 20),
            UDim2.new(0, 12, 0, 37), 10, C.muted
        )

    elseif page == "Editor" then
        label(
            content, "LUA EDITOR",
            UDim2.new(1, -30, 0, 35),
            UDim2.new(0, 18, 0, 12), 19, C.bright
        )

        local editor = Instance.new("TextBox")
        editor.Position = UDim2.new(0, 18, 0, 55)
        editor.Size = UDim2.new(1, -36, 0, 220)
        editor.BackgroundColor3 = C.panel
        editor.TextColor3 = C.white
        editor.PlaceholderColor3 = C.muted
        editor.PlaceholderText = "-- Write Lua test code here"
        editor.Text = ""
        editor.TextSize = 13
        editor.Font = Enum.Font.Code
        editor.TextXAlignment = Enum.TextXAlignment.Left
        editor.TextYAlignment = Enum.TextYAlignment.Top
        editor.MultiLine = true
        editor.ClearTextOnFocus = false
        editor.Parent = content
        corner(editor, 9)
        outline(editor, C.purple, 1)

        label(
            content, "Sandbox editor UI • No game exploit execution",
            UDim2.new(1, -30, 0, 25),
            UDim2.new(0, 18, 0, 283), 10, C.muted
        )

    elseif page == "Settings" then
        label(
            content, "SETTINGS",
            UDim2.new(1, -30, 0, 35),
            UDim2.new(0, 18, 0, 15), 20, C.bright
        )

        label(
            content, "TVL HUB v2.1",
            UDim2.new(1, -30, 0, 25),
            UDim2.new(0, 18, 0, 58), 13, C.white
        )

        label(
            content, "Theme: Black x Neon Purple\nBuild: Android UI\nStatus: Ready",
            UDim2.new(1, -30, 0, 100),
            UDim2.new(0, 18, 0, 95), 12, C.muted
        )
    end
end

for i, item in ipairs(pages) do
    local b = button(
        navArea,
        item[1] .. "   " .. item[2],
        UDim2.new(1, 0, 0, 40),
        UDim2.new(0, 0, 0, (i - 1) * 48)
    )

    navButtons[item[2]] = b

    b.Activated:Connect(function()
        for _, nav in pairs(navButtons) do
            nav.BackgroundColor3 = C.card
        end

        b.BackgroundColor3 = C.purple
        showPage(item[2])
    end)
end

-- DRAG MAIN WINDOW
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
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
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
local mini = Instance.new("TextButton")
mini.Name = "MiniLogo"
mini.Size = UDim2.new(0, 65, 0, 65)
mini.Position = UDim2.new(0, 20, 0.5, -32)
mini.BackgroundColor3 = C.panel
mini.Text = "♛"
mini.TextColor3 = C.bright
mini.TextSize = 43
mini.Font = Enum.Font.GothamBold
mini.Visible = false
mini.Parent = gui
corner(mini, 13)
outline(mini, C.purple, 2)

-- MINI DRAG + TAP
local miniStart
local miniPosition
local miniMoved = false

mini.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        miniStart = input.Position
        miniPosition = mini.Position
        miniMoved = false
    end
end)

UIS.InputChanged:Connect(function(input)
    if miniStart and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - miniStart

        if delta.Magnitude > 6 then
            miniMoved = true
            mini.Position = UDim2.new(
                miniPosition.X.Scale,
                miniPosition.X.Offset + delta.X,
                miniPosition.Y.Scale,
                miniPosition.Y.Offset + delta.Y
            )
        end
    end
end)

mini.Activated:Connect(function()
    if not miniMoved then
        mini.Visible = false
        main.Visible = true
    end
    miniStart = nil
end)

minimize.Activated:Connect(function()
    main.Visible = false
    mini.Visible = true
end)

close.Activated:Connect(function()
    gui:Destroy()
end)

-- DEFAULT PAGE
navButtons["Home"].BackgroundColor3 = C.purple
showPage("Home")

print("[TVL HUB v2.1] Premium UI loaded")
