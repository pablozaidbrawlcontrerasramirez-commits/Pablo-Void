local ServerScriptService = game:GetService("ServerScriptService")
local StarterPlayer = game:GetService("StarterPlayer")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Crear RemoteEvent
local event = ReplicatedStorage:FindFirstChild("PabloVoidTest")
if not event then
    event = Instance.new("RemoteEvent")
    event.Name = "PabloVoidTest"
    event.Parent = ReplicatedStorage
end

-- Código del servidor
local serverCode = [==[
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local event = ReplicatedStorage:WaitForChild("PabloVoidTest")

local allowed = {
    Autofarm = true,
    AutoPickup = true,
    SmartCart = true,
    AutoDelivery = true,
    AutoDeposit = true
}

local states = {}

Players.PlayerAdded:Connect(function(player)
    states[player.UserId] = {}
end)

Players.PlayerRemoving:Connect(function(player)
    states[player.UserId] = nil
end)

event.OnServerEvent:Connect(function(player, action, enabled)
    if not allowed[action] then
        warn("[ANTI-CHEAT TEST] Acción desconocida:", player.Name)
        return
    end

    if typeof(enabled) ~= "boolean" then
        warn("[ANTI-CHEAT TEST] Valor inválido:", player.Name)
        return
    end

    states[player.UserId][action] = enabled

    warn("[ANTI-CHEAT TEST]", player.Name, action,
        enabled and "ACTIVADO" or "DESACTIVADO")
end)
]==]

-- Código del cliente
local clientCode = [==[
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local event = ReplicatedStorage:WaitForChild("PabloVoidTest")

local gui = Instance.new("ScreenGui")
gui.Name = "PABLO_VOID"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local orange = Color3.fromRGB(255, 110, 0)
local black = Color3.fromRGB(15, 15, 15)

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(270, 330)
frame.Position = UDim2.new(0.5, -135, 0.5, -165)
frame.BackgroundColor3 = black
frame.BorderSizePixel = 0
frame.Active = true
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local stroke = Instance.new("UIStroke")
stroke.Color = orange
stroke.Thickness = 2
stroke.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -45, 0, 45)
title.Position = UDim2.fromOffset(12, 0)
title.BackgroundTransparency = 1
title.Text = "PABLO VOID"
title.TextColor3 = orange
title.Font = Enum.Font.GothamBold
title.TextSize = 22
title.Parent = frame

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 35)
close.Position = UDim2.new(1, -40, 0, 5)
close.Text = "X"
close.TextColor3 = Color3.new(1, 1, 1)
close.BackgroundColor3 = Color3.fromRGB(90, 25, 0)
close.Parent = frame

local options = {
    "Autofarm",
    "AutoPickup",
    "SmartCart",
    "AutoDelivery",
    "AutoDeposit"
}

local states = {}

for i, name in ipairs(options) do
    states[name] = false

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -30, 0, 42)
    button.Position = UDim2.fromOffset(15, 55 + (i - 1) * 50)
    button.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    button.Text = name .. " [OFF]"
    button.Parent = frame

    local buttonCorner = Instance.new("UICorner")
    buttonCorner.CornerRadius = UDim.new(0, 8)
    buttonCorner.Parent = button

    button.MouseButton1Click:Connect(function()
        states[name] = not states[name]
        button.Text = name .. (states[name] and " [ON]" or " [OFF]")
        event:FireServer(name, states[name])
    end)
end

local skull = Instance.new("TextButton")
skull.Size = UDim2.fromOffset(48, 48)
skull.Position = UDim2.new(0, 15, 0.5, -24)
skull.BackgroundColor3 = black
skull.Text = "💀"
skull.TextSize = 25
skull.Visible = false
skull.Parent = gui

close.MouseButton1Click:Connect(function()
    frame.Visible = false
    skull.Visible = true
end)

skull.MouseButton1Click:Connect(function()
    frame.Visible = true
    skull.Visible = false
end)

local dragging = false
local dragStart
local startPosition

frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = frame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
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
]==]

-- Reemplazar scripts anteriores
local oldServer = ServerScriptService:FindFirstChild("PabloVoidServer")
if oldServer then oldServer:Destroy() end

local oldClient = StarterPlayer.StarterPlayerScripts:FindFirstChild("PabloVoidClient")
if oldClient then oldClient:Destroy() end

-- Instalar ambos scripts
local server = Instance.new("Script")
server.Name = "PabloVoidServer"
server.Source = serverCode
server.Parent = ServerScriptService

local client = Instance.new("LocalScript")
client.Name = "PabloVoidClient"
client.Source = clientCode
client.Parent = StarterPlayer.StarterPlayerScripts

print("PABLO VOID instalado correctamente")
