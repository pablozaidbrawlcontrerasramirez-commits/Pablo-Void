local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local boxesFolder = Instance.new("Folder")
boxesFolder.Name = "Boxes"
boxesFolder.Parent = Workspace

local delivery = Instance.new("Part")
delivery.Name = "DeliveryZone"
delivery.Size = Vector3.new(12, 1, 12)
delivery.Position = Vector3.new(0, 1, 30)
delivery.Anchored = true
delivery.BrickColor = BrickColor.new("Lime green")
delivery.Parent = Workspace

local function createBox(position)
    local box = Instance.new("Part")
    box.Name = "Box"
    box.Size = Vector3.new(3, 3, 3)
    box.Position = position
    box.Anchored = true
    box.BrickColor = BrickColor.new("Bright orange")
    box.Parent = boxesFolder

    local prompt = Instance.new("ProximityPrompt")
    prompt.ActionText = "Recoger caja"
    prompt.ObjectText = "Caja"
    prompt.Parent = box

    prompt.Triggered:Connect(function(player)
        local stats = player:FindFirstChild("leaderstats")
        if not stats then return end

        local carried = player:FindFirstChild("CarriedBoxes")
        if not carried then return end

        carried.Value += 1
        box:Destroy()
    end)
end

Players.PlayerAdded:Connect(function(player)
    local stats = Instance.new("Folder")
    stats.Name = "leaderstats"
    stats.Parent = player

    local money = Instance.new("IntValue")
    money.Name = "Money"
    money.Value = 0
    money.Parent = stats

    local carried = Instance.new("IntValue")
    carried.Name = "CarriedBoxes"
    carried.Value = 0
    carried.Parent = player
end)

for i = 1, 10 do
    createBox(Vector3.new(i * 5, 2, 0))
end

delivery.Touched:Connect(function(hit)
    local character = hit.Parent
    local player = Players:GetPlayerFromCharacter(character)
    if not player then return end

    local carried = player:FindFirstChild("CarriedBoxes")
    local stats = player:FindFirstChild("leaderstats")
    if not carried or not stats or carried.Value == 0 then return end

    stats.Money.Value += carried.Value * 100
    carried.Value = 0
end)
