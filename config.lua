
local Config = {}

Config.Name = "TVL EXPLOIT LAB"
Config.Version = "1.0"

Config.Theme = {
    Background = Color3.fromRGB(9, 8, 13),
    Panel = Color3.fromRGB(18, 14, 25),
    Secondary = Color3.fromRGB(29, 20, 40),
    Purple = Color3.fromRGB(160, 60, 255),
    Neon = Color3.fromRGB(195, 100, 255),
    Text = Color3.fromRGB(245, 240, 255),
    Muted = Color3.fromRGB(145, 130, 160),
    Green = Color3.fromRGB(90, 230, 150),
    Red = Color3.fromRGB(255, 90, 110)
}

Config.Modules = {
    "Main",
    "Speed Test",
    "Jump Test",
    "Teleport Test",
    "Auto Farm Simulation",
    "Anti-Cheat Test",
    "Settings"
}

Config.Tests = {
    Speed = false,
    Jump = false,
    Teleport = false,
    AutoFarm = false,
    AntiCheat = false
}

return Config
