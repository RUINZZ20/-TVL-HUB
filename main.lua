
--[[
    TVL HUB v2.0
    ZENITH INSPIRED
    BLACK x NEON PURPLE
    ANDROID UI BUILD
    UI ONLY
]]

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer

-- Cleanup previous UI
pcall(function()
    local old = CoreGui:FindFirstChild("TVL_HUB")
    if old then old:Destroy() end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "TVL_HUB"
gui.ResetOnSpawn = false

pcall(function()
    gui.Parent = gethui()
end)

if not gui.Parent then
    gui.Parent = CoreGui
end

-- COLORS
local PURPLE = Color3.fromRGB(145, 35, 255)
local DARK = Color3.fromRGB(12, 10, 18)
local PANEL = Color3.fromRGB(23, 19, 32)
local WHITE = Color3.fromRGB(245, 240, 255)

-- MAIN WINDOW
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 560, 0, 350)
main.Position = UDim2.new(0.5, -280, 0.5, -175)
main.BackgroundColor3 = DARK
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = PURPLE
stroke.Thickness = 2
stroke.Parent = main

-- DRAG FUNCTION
local dragging = false
local dragStart, startPos

main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

-- HEADER
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 48)
header.BackgroundColor3 = PANEL
header.BorderSizePixel = 0
header.Parent = main

local logo = Instance.new("TextLabel")
logo.Size = UDim2.new(0, 45, 1, 0)
logo.BackgroundTransparency = 1
logo.Text = "♛"
logo.TextColor3 = PURPLE
logo.TextSize = 32
logo.Parent = header

local title = Instance.new("TextLabel")
title.Position = UDim2.new(0, 48, 0, 0)
title.Size = UDim2.new(0, 180, 1, 0)
title.BackgroundTransparency = 1
title.Text = "TVL HUB v2.0"
title.TextColor3 = WHITE
title.TextSize = 17
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local function makeButton(parent, text, pos, size)
    local b = Instance.new("TextButton")
    b.Size = size
    b.Position = pos
    b.BackgroundColor3 = PANEL
    b.Text = text
    b.TextColor3 = WHITE
    b.TextSize = 14
    b.Font = Enum.Font.GothamBold
    b.AutoButtonColor = true
    b.Parent = parent

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 7)
    c.Parent = b

    return b
end

-- MINIMIZE BUTTON
local minimize = makeButton(
    header, "—",
    UDim2.new(1, -82, 0, 7),
    UDim2.new(0, 34, 0, 34)
)

-- CLOSE BUTTON
local close = makeButton(
    header, "X",
    UDim2.new(1, -42, 0, 7),
    UDim2.new(0, 34, 0, 34)
)

-- SIDEBAR
local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.new(0, 0, 0, 48)
sidebar.Size = UDim2.new(0, 145, 1, -48)
sidebar.BackgroundColor3 = PANEL
sidebar.BorderSizePixel = 0
sidebar.Parent = main

local content = Instance.new("Frame")
content.Position = UDim2.new(0, 145, 0, 48)
content.Size = UDim2.new(1, -145, 1, -48)
content.BackgroundTransparency = 1
content.Parent = main

local pageTitle = Instance.new("TextLabel")
pageTitle.Position = UDim2.new(0, 18, 0, 15)
pageTitle.Size = UDim2.new(1, -36, 0, 35)
pageTitle.BackgroundTransparency = 1
pageTitle.Text = "WELCOME TO TVL HUB"
pageTitle.TextColor3 = PURPLE
pageTitle.TextSize = 20
pageTitle.Font = Enum.Font.GothamBold
pageTitle.TextXAlignment = Enum.TextXAlignment.Left
pageTitle.Parent = content

local description = Instance.new("TextLabel")
description.Position = UDim2.new(0, 18, 0, 58)
description.Size = UDim2.new(1, -36, 0, 50)
description.BackgroundTransparency = 1
description.Text = "Zenith Style | Black x Neon Purple\nAndroid UI Build v2.0"
description.TextColor3 = WHITE
description.TextSize = 13
description.Font = Enum.Font.Gotham
description.TextXAlignment = Enum.TextXAlignment.Left
description.Parent = content

local editor = Instance.new("TextBox")
editor.Position = UDim2.new(0, 18, 0, 125)
editor.Size = UDim2.new(1, -36, 0, 135)
editor.BackgroundColor3 = PANEL
editor.TextColor3 = WHITE
editor.PlaceholderText = "-- TVL Lua Editor"
editor.Text = ""
editor.TextSize = 13
editor.Font = Enum.Font.Code
editor.TextXAlignment = Enum.TextXAlignment.Left
editor.TextYAlignment = Enum.TextYAlignment.Top
editor.MultiLine = true
editor.ClearTextOnFocus = false
editor.Parent = content

local ec = Instance.new("UICorner")
ec.CornerRadius = UDim.new(0, 8)
ec.Parent = editor

-- MINI LOGO
local mini = Instance.new("TextButton")
mini.Name = "MiniLogo"
mini.Size = UDim2.new(0, 65, 0, 65)
mini.Position = UDim2.new(0, 20, 0.5, -32)
mini.BackgroundColor3 = DARK
mini.Text = "♛"
mini.TextColor3 = PURPLE
mini.TextSize = 42
mini.Font = Enum.Font.GothamBold
mini.Visible = false
mini.Parent = gui

local mc = Instance.new("UICorner")
mc.CornerRadius = UDim.new(0, 12)
mc.Parent = mini

local ms = Instance.new("UIStroke")
ms.Color = PURPLE
ms.Thickness = 2
ms.Parent = mini

-- MINI DRAG
local miniDragging = false
local miniStart, miniPos

mini.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        miniDragging = false
        miniStart = input.Position
        miniPos = mini.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if miniStart and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - miniStart
        if delta.Magnitude > 5 then
            miniDragging = true
            mini.Position = UDim2.new(
                miniPos.X.Scale, miniPos.X.Offset + delta.X,
                miniPos.Y.Scale, miniPos.Y.Offset + delta.Y
            )
        end
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        miniStart = nil
    end
end)

mini.Activated:Connect(function()
    if not miniDragging then
        mini.Visible = false
        main.Visible = true
    end
    miniDragging = false
end)

minimize.Activated:Connect(function()
    main.Visible = false
    mini.Visible = true
end)

close.Activated:Connect(function()
    gui:Destroy()
end)

-- NAVIGATION
local pages = {"HOME", "SCRIPTS", "EDITOR", "SETTINGS"}

for i, name in ipairs(pages) do
    local btn = makeButton(
        sidebar,
        name,
        UDim2.new(0, 10, 0, 15 + (i - 1) * 48),
        UDim2.new(1, -20, 0, 38)
    )

    btn.Activated:Connect(function()
        pageTitle.Text = name
        if name == "EDITOR" then
            description.Text = "Lua editor - sandbox testing only"
        elseif name == "SCRIPTS" then
            description.Text = "Your local script workspace"
        elseif name == "SETTINGS" then
            description.Text = "TVL HUB configuration"
        else
            description.Text = "Zenith Style | Black x Neon Purple"
        end
    end)
end

print("[TVL HUB v2.0] UI loaded successfully")
