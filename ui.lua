
local UI = {}

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer

function UI.Create(Config, OnToggle)
    local Theme = Config.Theme

    local Gui = Instance.new("ScreenGui")
    Gui.Name = "TVL_EXPLOIT_LAB"
    Gui.ResetOnSpawn = false
    Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    local Main = Instance.new("Frame")
    Main.Size = UDim2.fromOffset(720, 450)
    Main.Position = UDim2.new(0.5, -360, 0.5, -225)
    Main.BackgroundColor3 = Theme.Background
    Main.BorderSizePixel = 0
    Main.Parent = Gui

    Instance.new("UICorner", Main).CornerRadius =
        UDim.new(0, 12)

    local Stroke = Instance.new("UIStroke")
    Stroke.Color = Theme.Purple
    Stroke.Thickness = 1.5
    Stroke.Parent = Main

    local Header = Instance.new("Frame")
    Header.Size = UDim2.new(1, 0, 0, 55)
    Header.BackgroundColor3 = Theme.Panel
    Header.BorderSizePixel = 0
    Header.Parent = Main

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(0.7, 0, 1, 0)
    Title.Position = UDim2.fromOffset(18, 0)
    Title.BackgroundTransparency = 1
    Title.Text = "TVL  /  EXPLOIT LAB"
    Title.TextColor3 = Theme.Neon
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 19
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = Header

    local Close = Instance.new("TextButton")
    Close.Size = UDim2.fromOffset(35, 35)
    Close.Position = UDim2.new(1, -45, 0, 10)
    Close.Text = "×"
    Close.TextSize = 25
    Close.TextColor3 = Theme.Text
    Close.BackgroundColor3 = Theme.Secondary
    Close.Parent = Header

    Instance.new("UICorner", Close).CornerRadius =
        UDim.new(0, 8)

    local Sidebar = Instance.new("Frame")
    Sidebar.Size = UDim2.new(0, 175, 1, -65)
    Sidebar.Position = UDim2.fromOffset(10, 60)
    Sidebar.BackgroundColor3 = Theme.Panel
    Sidebar.BorderSizePixel = 0
    Sidebar.Parent = Main

    Instance.new("UICorner", Sidebar).CornerRadius =
        UDim.new(0, 8)

    local SideLayout = Instance.new("UIListLayout")
    SideLayout.Padding = UDim.new(0, 7)
    SideLayout.Parent = Sidebar

    local SidePadding = Instance.new("UIPadding")
    SidePadding.PaddingTop = UDim.new(0, 12)
    SidePadding.PaddingLeft = UDim.new(0, 9)
    SidePadding.PaddingRight = UDim.new(0, 9)
    SidePadding.Parent = Sidebar

    local Content = Instance.new("ScrollingFrame")
    Content.Size = UDim2.new(1, -205, 1, -75)
    Content.Position = UDim2.fromOffset(195, 65)
    Content.BackgroundTransparency = 1
    Content.BorderSizePixel = 0
    Content.ScrollBarThickness = 3
    Content.ScrollBarImageColor3 = Theme.Purple
    Content.CanvasSize = UDim2.new(0, 0, 0, 0)
    Content.Parent = Main

    local ContentLayout = Instance.new("UIListLayout")
    ContentLayout.Padding = UDim.new(0, 10)
    ContentLayout.Parent = Content

    local Padding = Instance.new("UIPadding")
    Padding.PaddingTop = UDim.new(0, 8)
    Padding.PaddingLeft = UDim.new(0, 8)
    Padding.PaddingRight = UDim.new(0, 8)
    Padding.Parent = Content

    local Categories = {
        ["Main"] = {
            "Welcome to TVL EXPLOIT LAB",
            "Testing environment ready"
        },

        ["Speed Test"] = {
            "Movement speed validation"
        },

        ["Jump Test"] = {
            "Jump height validation"
        },

        ["Teleport Test"] = {
            "Teleport boundary validation"
        },

        ["Auto Farm Simulation"] = {
            "Reward request simulation"
        },

        ["Anti-Cheat Test"] = {
            "Movement anomaly detection"
        },

        ["Settings"] = {
            "TVL interface settings"
        }
    }

    local ActiveCategory = "Main"
    local Toggles = {}

    local function ClearContent()
        for _, Object in ipairs(Content:GetChildren()) do
            if Object:IsA("Frame") or
               Object:IsA("TextLabel") then
                Object:Destroy()
            end
        end
    end

    local function AddLabel(Text)
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(1, -10, 0, 42)
        Label.BackgroundColor3 = Theme.Panel
        Label.TextColor3 = Theme.Text
        Label.Text = "   " .. Text
        Label.Font = Enum.Font.Gotham
        Label.TextSize = 13
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.Parent = Content

        Instance.new("UICorner", Label).CornerRadius =
            UDim.new(0, 7)
    end

    local function AddToggle(Name)
        local Row = Instance.new("Frame")
        Row.Size = UDim2.new(1, -10, 0, 48)
        Row.BackgroundColor3 = Theme.Panel
        Row.BorderSizePixel = 0
        Row.Parent = Content

        Instance.new("UICorner", Row).CornerRadius =
            UDim.new(0, 7)

        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(0.7, 0, 1, 0)
        Label.Position = UDim2.fromOffset(12, 0)
        Label.BackgroundTransparency = 1
        Label.Text = Name
        Label.TextColor3 = Theme.Text
        Label.Font = Enum.Font.Gotham
        Label.TextSize = 13
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.Parent = Row

        local Button = Instance.new("TextButton")
        Button.Size = UDim2.fromOffset(65, 29)
        Button.Position = UDim2.new(1, -77, 0.5, -14)
        Button.BackgroundColor3 = Theme.Secondary
        Button.Text = "OFF"
        Button.TextColor3 = Theme.Muted
        Button.Font = Enum.Font.GothamBold
        Button.TextSize = 11
        Button.Parent = Row

        Instance.new("UICorner", Button).CornerRadius =
            UDim.new(0, 6)

        Toggles[Name] = false

        Button.MouseButton1Click:Connect(function()
            Toggles[Name] = not Toggles[Name]

            Button.Text = Toggles[Name] and "ON" or "OFF"
            Button.BackgroundColor3 =
                Toggles[Name] and Theme.Purple or Theme.Secondary

            Button.TextColor3 = Theme.Text

            if OnToggle then
                OnToggle(Name, Toggles[Name])
            end
        end)
    end

    local function Render()
        ClearContent()

        local Items = Categories[ActiveCategory] or {}

        for _, Item in ipairs(Items) do
            if ActiveCategory == "Main" then
                AddLabel(Item)
            else
                AddToggle(Item)
            end
        end

        Content.CanvasSize = UDim2.new(
            0, 0, 0, ContentLayout.AbsoluteContentSize.Y + 20
        )
    end

    for _, Category in ipairs(Config.Modules) do
        local Button = Instance.new("TextButton")
        Button.Size = UDim2.new(1, 0, 0, 36)
        Button.BackgroundColor3 = Theme.Secondary
        Button.Text = Category
        Button.TextColor3 = Theme.Text
        Button.Font = Enum.Font.Gotham
        Button.TextSize = 11
        Button.Parent = Sidebar

        Instance.new("UICorner", Button).CornerRadius =
            UDim.new(0, 6)

        Button.MouseButton1Click:Connect(function()
            ActiveCategory = Category
            Render()
        end)
    end

    Close.MouseButton1Click:Connect(function()
        Gui:Destroy()
    end)

    -- Drag window
    local Dragging = false
    local DragStart
    local StartPosition

    Header.InputBegan:Connect(function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1
            or Input.UserInputType == Enum.UserInputType.Touch then

            Dragging = true
            DragStart = Input.Position
            StartPosition = Main.Position
        end
    end)

    UIS.InputChanged:Connect(function(Input)
        if Dragging and (
            Input.UserInputType == Enum.UserInputType.MouseMovement
            or Input.UserInputType == Enum.UserInputType.Touch
        ) then
            local Delta = Input.Position - DragStart

            Main.Position = UDim2.new(
                StartPosition.X.Scale,
                StartPosition.X.Offset + Delta.X,
                StartPosition.Y.Scale,
                StartPosition.Y.Offset + Delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1
            or Input.UserInputType == Enum.UserInputType.Touch then
            Dragging = false
        end
    end)

    Render()

    Gui.Parent = Player:WaitForChild("PlayerGui")

    return Gui
end

return UI
