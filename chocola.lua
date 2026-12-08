-- 1. Creamos la UI de prueba
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TestGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game:GetService("CoreGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 200, 0, 100)
Frame.Position = UDim2.new(0.5, -100, 0.5, -50)
Frame.BackgroundColor3 = Color3.fromRGB(0, 255, 255)
Frame.Parent = ScreenGui

local TextLabel = Instance.new("TextLabel")
TextLabel.Size = UDim2.new(1, 0, 1, 0)
TextLabel.BackgroundTransparency = 1
TextLabel.Text = "TEST LOADER\nACTIVO"
TextLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
TextLabel.Font = Enum.Font.GothamBold
TextLabel.TextScaled = true
TextLabel.Parent = Frame

-- 2. Programamos el Teleport Queue (el script se vuelve a cargar si te teleports)
local queueTeleport = queue_on_teleport or queueonteleport or queueteleport
if queueTeleport then
    -- En lugar de cargar un link de internet, le decimos que cargue este mismo script
    -- (Usamos un link de pastebin temporal para la prueba, o simplemente le pasamos un print)
    queueTeleport([[
        local ScreenGui = Instance.new("ScreenGui")
        ScreenGui.Name = "TestGui_Teleport"
        ScreenGui.ResetOnSpawn = false
        ScreenGui.Parent = game:GetService("CoreGui")
        local Frame = Instance.new("Frame")
        Frame.Size = UDim2.new(0, 200, 0, 100)
        Frame.Position = UDim2.new(0.5, -100, 0.5, -50)
        Frame.BackgroundColor3 = Color3.fromRGB(255, 0, 255)
        Frame.Parent = ScreenGui
        local TextLabel = Instance.new("TextLabel")
        TextLabel.Size = UDim2.new(1, 0, 1, 0)
        TextLabel.BackgroundTransparency = 1
        TextLabel.Text = "UI POR TELEPORT!"
        TextLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
        TextLabel.Font = Enum.Font.GothamBold
        TextLabel.TextScaled = true
        TextLabel.Parent = Frame
    ]])
    print("[TEST] Queue on teleport programado.")
else
    print("[TEST] Tu executor NO soporta queue_on_teleport.")
end

local SCRIPT_URL = "https://raw.githubusercontent.com/chocolascript-glitch/auto-execute/refs/heads/main/chocola.lua"

-- Queue execution after teleport
local queueTeleport =
    queue_on_teleport
    or queueonteleport
    or queueteleport

if queueTeleport then
    queueTeleport(
        ('loadstring(game:HttpGet(%q))()'):format(SCRIPT_URL)
    )
end

-- Initial execution
loadstring(game:HttpGet(SCRIPT_URL))()
