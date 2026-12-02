-- PABLO VOID v1.3
-- INSTALADOR UNICO PARA ROBLOX STUDIO
-- Ejecutar desde la Command Bar

local ServerScriptService = game:GetService("ServerScriptService")
local StarterPlayer = game:GetService("StarterPlayer")
local StarterPlayerScripts =
    StarterPlayer:WaitForChild("StarterPlayerScripts")

local serverSource = [==[
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")

local remote = RS:FindFirstChild("PabloVoidEvent")
if not remote then
    remote = Instance.new("RemoteEvent")
    remote.Name = "PabloVoidEvent"
    remote.Parent = RS
end

local boxes = workspace:FindFirstChild("PV_Boxes")
if not boxes then
    boxes = Instance.new("Folder")
    boxes.Name = "PV_Boxes"
    boxes.Parent = workspace
end

local shelves = workspace:FindFirstChild("PV_Shelves")
if not shelves then
    shelves = Instance.new("Folder")
    shelves.Name = "PV_Shelves"
    shelves.Parent = workspace
end

local function part(parent, name, size, pos, color)
    local p = Instance.new("Part")
    p.Name = name
    p.Size = size
    p.Position = pos
    p.Anchored = true
    p.Color = color
    p.Parent = parent
    return p
end

if #shelves:GetChildren() == 0 then
    for i = 1, 5 do
        part(shelves, "Shelf", Vector3.new(8,6,2),
            Vector3.new(20,3,i*7),
            Color3.fromRGB(65,65,70))
    end
end

local function spawnBox(pos)
    part(boxes, "ProductBox", Vector3.new(3,3,3),
        pos, Color3.fromRGB(255,145,0))
end

if #boxes:GetChildren() == 0 then
    for i = 1, 8 do
        spawnBox(Vector3.new(i*4,2,0))
    end
end

local modes = {}

local function setup(player)
    if modes[player] then return end

    local stats = Instance.new("Folder")
    stats.Name = "leaderstats"
    stats.Parent = player

    local money = Instance.new("IntValue")
    money.Name = "Money"
    money.Parent = stats

    local bank = Instance.new("IntValue")
    bank.Name = "Bank"
    bank.Parent = stats

    local products = Instance.new("IntValue")
    products.Name = "Products"
    products.Parent = player

    modes[player] = {}
end

Players.PlayerAdded:Connect(setup)
Players.PlayerRemoving:Connect(function(p)
    modes[p] = nil
end)

for _, p in ipairs(Players:GetPlayers()) do
    setup(p)
end

local allowed = {
    autofarm=true, pickup=true, cart=true,
    delivery=true, deposit=true
}

remote.OnServerEvent:Connect(function(player, key, value)
    if typeof(key) ~= "string"
        or typeof(value) ~= "boolean"
        or not allowed[key]
        or not modes[player] then return end

    modes[player][key] = value
end)

local function getRoot(player)
    local char = player.Character
    return char and char:FindFirstChild("HumanoidRootPart")
end

while true do
    task.wait(1)

    for player, mode in pairs(modes) do
        local root = getRoot(player)
        local products = player:FindFirstChild("Products")
        local stats = player:FindFirstChild("leaderstats")

        if root and products and stats then
            local pickup = mode.pickup or mode.autofarm
            local delivery = mode.delivery or mode.autofarm
            local capacity = mode.cart and 10 or 2

            if pickup and products.Value < capacity then
                for _, box in ipairs(boxes:GetChildren()) do
                    if (root.Position-box.Position).Magnitude <= 12 then
                        products.Value += 1
                        box:Destroy()

                        task.delay(10, function()
                            if boxes.Parent then
                                spawnBox(Vector3.new(
                                    math.random(-15,25),2,
                                    math.random(-15,15)))
                            end
                        end)
                        break
                    end
                end
            end

            if delivery and products.Value > 0 then
                for _, shelf in ipairs(shelves:GetChildren()) do
                    if (root.Position-shelf.Position).Magnitude <= 12 then
                        products.Value -= 1
                        stats.Money.Value += 100
                        break
                    end
                end
            end

            if mode.deposit and stats.Money.Value >= 1000 then
                stats.Bank.Value += stats.Money.Value
                stats.Money.Value = 0
            end
        end
    end
end
]==]

local clientSource = [==[
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local remote = RS:WaitForChild("PabloVoidEvent")

local orange = Color3.fromRGB(255,120,0)
local black = Color3.fromRGB(12,12,15)
local gray = Color3.fromRGB(35,35,40)

local gui = Instance.new("ScreenGui")
gui.Name = "PABLO_VOID"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(280,340)
panel.Position = UDim2.new(0.5,-140,0.5,-170)
panel.BackgroundColor3 = black
panel.Parent = gui

Instance.new("UICorner",panel).CornerRadius = UDim.new(0,12)

local stroke = Instance.new("UIStroke")
stroke.Color = orange
stroke.Thickness = 2
stroke.Parent = panel

local header = Instance.new("TextLabel")
header.Size = UDim2.new(1,0,0,48)
header.BackgroundColor3 = orange
header.Text = "PABLO VOID v1.3"
header.TextColor3 = black
header.Font = Enum.Font.GothamBlack
header.TextSize = 18
header.Parent = panel

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(32,32)
close.Position = UDim2.new(1,-38,0,7)
close.Text = "X"
close.BackgroundColor3 = black
close.TextColor3 = orange
close.Parent = panel

local skull = Instance.new("TextButton")
skull.Size = UDim2.fromOffset(55,55)
skull.Position = UDim2.new(0,20,0.55,0)
skull.Text = "💀"
skull.TextSize = 29
skull.BackgroundColor3 = orange
skull.Visible = false
skull.Parent = gui

Instance.new("UICorner",skull).CornerRadius = UDim.new(1,0)

close.Activated:Connect(function()
    panel.Visible = false
    skull.Visible = true
end)

skull.Activated:Connect(function()
    panel.Visible = true
    skull.Visible = false
end)

local options = {
    {"AUTO FARM","autofarm"},
    {"AUTO PICKUP","pickup"},
    {"SMART CART","cart"},
    {"AUTO DELIVERY","delivery"},
    {"AUTO DEPOSIT $1000","deposit"}
}

for i, option in ipairs(options) do
    local name, key = option[1], option[2]
    local enabled = false

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1,-24,0,43)
    button.Position = UDim2.fromOffset(12,60+(i-1)*51)
    button.BackgroundColor3 = Color3.fromRGB(35,35,40)
    button.TextColor3 = Color3.new(1,1,1)
    button.Text = name.." [OFF]"
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.Parent = panel

    Instance.new("UICorner",button).CornerRadius =
        UDim.new(0,8)

    button.Activated:Connect(function()
        enabled = not enabled
        button.Text = name..(enabled and " [ON]" or " [OFF]")
        button.BackgroundColor3 = enabled and orange or gray
        remote:FireServer(key,enabled)
    end)
end

-- Arrastrar panel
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
        local delta = input.Position-dragStart
        panel.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset+delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset+delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input == dragInput then
        dragging = false
        dragInput = nil
    end
end)

print("PABLO VOID v1.3 cargado")
]==]

-- Crear o reemplazar scripts
local oldServer = ServerScriptService:FindFirstChild("PabloVoidServer")
if oldServer then oldServer:Destroy() end

local oldClient = StarterPlayerScripts:FindFirstChild("PabloVoidClient")
if oldClient then oldClient:Destroy() end

local server = Instance.new("Script")
server.Name = "PabloVoidServer"
server.Source = serverSource
server.Parent = ServerScriptService

local client = Instance.new("LocalScript")
client.Name = "PabloVoidClient"
client.Source = clientSource
client.Parent = StarterPlayerScripts

print("PABLO VOID instalado correctamente.")
print("Ahora pulsa PLAY para probarlo.")
