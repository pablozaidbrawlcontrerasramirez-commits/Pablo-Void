-- PABLO VOID v1.2 - NEON ORANGE
-- Interfaz móvil y escritorio

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local remote = RS:WaitForChild("PabloVoidEvent")

local orange = Color3.fromRGB(255, 120, 0)
local black = Color3.fromRGB(12, 12, 15)
local gray = Color3.fromRGB(35, 35, 40)

local gui = Instance.new("ScreenGui")
gui.Name = "PABLO_VOID"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(280, 340)
panel.Position = UDim2.new(0.5, -140, 0.5, -170)
panel.BackgroundColor3 = black
panel.BorderSizePixel = 0
panel.Parent = gui

Instance.new("UICorner", panel).CornerRadius =
    UDim.new(0, 12)

local stroke = Instance.new("UIStroke")
stroke.Color = orange
stroke.Thickness = 2
stroke.Parent = panel

local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, 0, 0, 48)
header.BackgroundColor3 = orange
header.Text = "💀 PABLO VOID"
header.TextColor3 = black
header.Font = Enum.Font.GothamBlack
header.TextSize = 19
header.Parent = panel

Instance.new("UICorner", header).CornerRadius =
    UDim.new(0, 10)

-- Botón flotante
local skull = Instance.new("TextButton")
skull.Size = UDim2.fromOffset(55, 55)
skull.Position = UDim2.new(0, 20, 0.55, 0)
skull.BackgroundColor3 = orange
skull.Text = "💀"
skull.TextSize = 29
skull.Visible = false
skull.Parent = gui

Instance.new("UICorner", skull).CornerRadius =
    UDim.new(1, 0)

-- Cerrar
local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(32, 32)
close.Position = UDim2.new(1, -38, 0, 7)
close.BackgroundColor3 = black
close.Text = "X"
close.TextColor3 = orange
close.Font = Enum.Font.GothamBold
close.TextSize = 17
close.Parent = panel

close.Activated:Connect(function()
    panel.Visible = false
    skull.Visible = true
end)

skull.Activated:Connect(function()
    panel.Visible = true
    skull.Visible = false
end)

-- Botones de funciones
local options = {
    {"AUTO FARM", "autofarm"},
    {"AUTO PICKUP", "pickup"},
    {"SMART CART", "cart"},
    {"AUTO DELIVERY", "delivery"},
    {"AUTO DEPOSIT $1000", "deposit"}
}

local states = {}

for i, option in ipairs(options) do
    local name = option[1]
    local key = option[2]
    states[key] = false

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -24, 0, 43)
    button.Position = UDim2.fromOffset(12, 60 + (i - 1) * 51)
    button.BackgroundColor3 = gray
    button.Text = name .. "  [OFF]"
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.Parent = panel

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    button.Activated:Connect(function()
        states[key] = not states[key]

        button.Text = name ..
            (states[key] and "  [ON]" or "  [OFF]")

        button.BackgroundColor3 =
            states[key] and orange or gray

        remote:FireServer(key, states[key])
    end)
end

-- Arrastrar panel con mouse o dedo
local dragging = false
local dragStart
local startPosition
local dragInput

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPosition = panel.Position
        dragInput = input
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart

        panel.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input == dragInput then
        dragging = false
        dragInput = nil
    end
end)

print("PABLO VOID v1.2 cargado")
-- PABLO VOID v1.2 - SERVER
-- Sistema de prueba para tu propio juego

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local remote = Instance.new("RemoteEvent")
remote.Name = "PabloVoidEvent"
remote.Parent = ReplicatedStorage

local boxesFolder = Instance.new("Folder")
boxesFolder.Name = "PV_Boxes"
boxesFolder.Parent = workspace

local shelvesFolder = Instance.new("Folder")
shelvesFolder.Name = "PV_Shelves"
shelvesFolder.Parent = workspace

local function makePart(parent, name, size, position, color)
    local part = Instance.new("Part")
    part.Name = name
    part.Size = size
    part.Position = position
    part.Anchored = true
    part.Color = color
    part.Parent = parent
    return part
end

-- Crear cajas de productos
local function createBox(position)
    local box = makePart(
        boxesFolder,
        "ProductBox",
        Vector3.new(3, 3, 3),
        position,
        Color3.fromRGB(255, 145, 0)
    )

    box:SetAttribute("Available", true)
end

-- Crear estanterías
for i = 1, 5 do
    makePart(
        shelvesFolder,
        "Shelf",
        Vector3.new(8, 6, 2),
        Vector3.new(20, 3, i * 7),
        Color3.fromRGB(65, 65, 70)
    )
end

for i = 1, 8 do
    createBox(Vector3.new(i * 4, 2, 0))
end

-- Datos de cada jugador
local modes = {}

Players.PlayerAdded:Connect(function(player)
    local stats = Instance.new("Folder")
    stats.Name = "leaderstats"
    stats.Parent = player

    local money = Instance.new("IntValue")
    money.Name = "Money"
    money.Value = 0
    money.Parent = stats

    local bank = Instance.new("IntValue")
    bank.Name = "Bank"
    bank.Value = 0
    bank.Parent = stats

    local carried = Instance.new("IntValue")
    carried.Name = "Products"
    carried.Value = 0
    carried.Parent = player

    modes[player] = {
        autofarm = false,
        pickup = false,
        cart = false,
        delivery = false,
        deposit = false
    }
end)

Players.PlayerRemoving:Connect(function(player)
    modes[player] = nil
end)

remote.OnServerEvent:Connect(function(player, mode, enabled)
    if typeof(mode) ~= "string"
        or typeof(enabled) ~= "boolean" then
        return
    end

    local allowed = {
        autofarm = true,
        pickup = true,
        cart = true,
        delivery = true,
        deposit = true
    }

    if not allowed[mode] or not modes[player] then
        return
    end

    modes[player][mode] = enabled
end)

local function getRoot(player)
    local character = player.Character
    return character and character:FindFirstChild("HumanoidRootPart")
end

local function nearestBox(root)
    local nearest, distance = nil, 12

    for _, box in ipairs(boxesFolder:GetChildren()) do
        if box:GetAttribute("Available") then
            local d = (root.Position - box.Position).Magnitude
            if d < distance then
                nearest = box
                distance = d
            end
        end
    end

    return nearest
end

local function nearShelf(root)
    for _, shelf in ipairs(shelvesFolder:GetChildren()) do
        if (root.Position - shelf.Position).Magnitude <= 12 then
            return true
        end
    end
    return false
end

while true do
    task.wait(1)

    for player, settings in pairs(modes) do
        local root = getRoot(player)
        local carried = player:FindFirstChild("Products")
        local stats = player:FindFirstChild("leaderstats")

        if root and carried and stats then
            local pickup = settings.pickup or settings.autofarm
            local delivery = settings.delivery or settings.autofarm

            local capacity = settings.cart and 10 or 2

            -- Recoger productos cercanos
            if pickup and carried.Value < capacity then
                local box = nearestBox(root)

                if box then
                    box:SetAttribute("Available", false)
                    carried.Value += 1
                    box:Destroy()

                    task.delay(10, function()
                        if boxesFolder.Parent then
                            createBox(Vector3.new(
                                math.random(-15, 25),
                                2,
                                math.random(-15, 15)
                            ))
                        end
                    end)
                end
            end

            -- Reponer estanterías
            if delivery and carried.Value > 0 and nearShelf(root) then
                carried.Value -= 1
                stats.Money.Value += 100
            end

            -- Depositar automáticamente
            if settings.deposit and stats.Money.Value >= 1000 then
                stats.Bank.Value += stats.Money.Value
                stats.Money.Value = 0
            end
        end
    end
end
