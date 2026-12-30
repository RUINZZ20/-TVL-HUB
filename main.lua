
--[[
    TVL HUB v4.1
    AUTO INSTANT CATCH TEST
    BLACK x NEON PURPLE
    OWN-GAME TEST HARNESS
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("TVL_HUB")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "TVL_HUB"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(320, 390)
main.Position = UDim2.new(0.5, -160, 0.5, -195)
main.BackgroundColor3 = Color3.fromRGB(13, 12, 19)
main.BorderSizePixel = 0
main.Active = true
main.Parent = gui

local corner = Instance.new("UICorner", main)
corner.CornerRadius = UDim.new(0, 12)

local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(165, 65, 255)
stroke.Thickness = 2

local function label(parent, text, size, pos, color)
    local obj = Instance.new("TextLabel")
    obj.Size = size
    obj.Position = pos
    obj.BackgroundTransparency = 1
    obj.Text = text
    obj.TextColor3 = color or Color3.new(1,1,1)
    obj.TextSize = 14
    obj.Font = Enum.Font.GothamBold
    obj.Parent = parent
    return obj
end

label(main, "TVL HUB  |  REEL TEST", UDim2.new(1,-60,0,42),
    UDim2.fromOffset(12,5), Color3.fromRGB(205,140,255))

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(32,30)
close.Position = UDim2.new(1,-42,0,8)
close.Text = "×"
close.TextSize = 22
close.TextColor3 = Color3.new(1,1,1)
close.BackgroundColor3 = Color3.fromRGB(75,25,100)
close.Parent = main
Instance.new("UICorner",close).CornerRadius = UDim.new(0,7)
close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

local status = label(main,"STATUS: READY",UDim2.new(1,-24,0,25),
    UDim2.fromOffset(12,55),Color3.fromRGB(190,140,255))

local count = label(main,"CATCHES: 0 / 3",UDim2.new(1,-24,0,25),
    UDim2.fromOffset(12,90))

local timer = label(main,"LAST CATCH: -- ms",UDim2.new(1,-24,0,25),
    UDim2.fromOffset(12,120))

local total = label(main,"TOTAL: -- ms",UDim2.new(1,-24,0,25),
    UDim2.fromOffset(12,150))

local log = Instance.new("TextLabel")
log.Size = UDim2.new(1,-24,0,105)
log.Position = UDim2.fromOffset(12,185)
log.BackgroundColor3 = Color3.fromRGB(25,20,35)
log.TextColor3 = Color3.fromRGB(210,190,255)
log.TextSize = 12
log.Font = Enum.Font.Code
log.TextXAlignment = Enum.TextXAlignment.Left
log.TextYAlignment = Enum.TextYAlignment.Top
log.Text = "TEST LOG\nWaiting..."
log.Parent = main
Instance.new("UICorner",log).CornerRadius = UDim.new(0,8)

local function button(text,y,color)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-24,0,34)
    b.Position = UDim2.fromOffset(12,y)
    b.BackgroundColor3 = color
    b.TextColor3 = Color3.new(1,1,1)
    b.Text = text
    b.TextSize = 13
    b.Font = Enum.Font.GothamBold
    b.Parent = main
    Instance.new("UICorner",b).CornerRadius = UDim.new(0,7)
    return b
end

local start = button("START TEST (OWN GAME)",300,
    Color3.fromRGB(115,35,180))
local reset = button("RESET",340,
    Color3.fromRGB(45,40,60))

local running = false
local catches = 0
local startedAt = 0
local times = {}

local function updateLog(text)
    log.Text = "TEST LOG\n"..text
end

start.MouseButton1Click:Connect(function()
    if running then return end

    running = true
    catches = 0
    times = {}
    startedAt = os.clock()

    status.Text = "STATUS: TEST RUNNING"
    updateLog("Waiting for own-game catch events...")
    
    -- Connect this test harness to your own game's
    -- server-authorized fishing result event.
    -- No remote firing, server bypass, or fake catches.
    local event = game:GetService("ReplicatedStorage"):FindFirstChild("FishingEvent")

    if not event or not event:IsA("RemoteEvent") then
        running = false
        status.Text = "STATUS: FISHING EVENT NOT FOUND"
        updateLog("Create FishingEvent in ReplicatedStorage\nfor your own game.")
        return
    end

    local connection
    connection = event.OnClientEvent:Connect(function(action, data)
        if not running then return end
        if action ~= "Caught" then return end

        catches += 1
        local elapsed = (os.clock() - startedAt) * 1000
        table.insert(times, elapsed)

        count.Text = "CATCHES: "..catches.." / 3"
        timer.Text = string.format("LAST CATCH: %.2f ms", elapsed)
        total.Text = string.format("TOTAL: %.2f ms", elapsed)

        updateLog("Catch "..catches.." received\nElapsed: "
            ..string.format("%.2f ms",elapsed))

        if catches >= 3 then
            running = false
            status.Text = "STATUS: TEST COMPLETE"
            connection:Disconnect()
        end
    end)
end)

reset.MouseButton1Click:Connect(function()
    running = false
    catches = 0
    times = {}
    count.Text = "CATCHES: 0 / 3"
    timer.Text = "LAST CATCH: -- ms"
    total.Text = "TOTAL: -- ms"
    status.Text = "STATUS: READY"
    updateLog("Waiting...")
end)

-- Drag window
local dragging = false
local dragStart, startPos

main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale,startPos.X.Offset+delta.X,
            startPos.Y.Scale,startPos.Y.Offset+delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)
