-- PABLO VOID v1.0
-- Interfaz para tu propio juego Roblox

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "PABLO_VOID"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local purple = Color3.fromRGB(145, 65, 255)
local dark = Color3.fromRGB(20, 20, 25)

local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(260, 310)
panel.Position = UDim2.new(0.5, -130, 0.5, -155)
panel.BackgroundColor3 = dark
panel.BorderSizePixel = 0
panel.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = panel

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundColor3 = purple
title.Text = "💀 PABLO VOID v1.0"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBold
title.TextSize = 17
title.Parent = panel

local function createButton(name, y, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -24, 0, 38)
    button.Position = UDim2.fromOffset(12, y)
    button.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = name .. " : OFF"
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.Parent = panel

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

    local enabled = false

    button.Activated:Connect(function()
        enabled = not enabled
        button.Text = name .. (enabled and " : ON" or " : OFF")
        button.BackgroundColor3 = enabled
            and purple
            or Color3.fromRGB(40, 40, 48)

        callback(enabled)
    end)
end

local settings = {
    ["AUTO FARM"] = false,
    ["AUTO PICKUP"] = false,
    ["SMART CART"] = false,
    ["AUTO DELIVERY"] = false,
    ["AUTO DEPOSIT $1000"] = false
}

local function toggle(name, enabled)
    settings[name] = enabled
    print(name, enabled and "ACTIVADO" or "DESACTIVADO")
end

createButton("AUTO FARM", 60, function(v)
    toggle("AUTO FARM", v)
end)

createButton("AUTO PICKUP", 105, function(v)
    toggle("AUTO PICKUP", v)
end)

createButton("SMART CART", 150, function(v)
    toggle("SMART CART", v)
end)

createButton("AUTO DELIVERY", 195, function(v)
    toggle("AUTO DELIVERY", v)
end)

createButton("AUTO DEPOSIT $1000", 240, function(v)
    toggle("AUTO DEPOSIT $1000", v)
end)

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(28, 28)
close.Position = UDim2.new(1, -33, 0, 8)
close.Text = "X"
close.BackgroundColor3 = Color3.fromRGB(70, 30, 90)
close.TextColor3 = Color3.new(1, 1, 1)
close.Parent = panel

local skull = Instance.new("TextButton")
skull.Size = UDim2.fromOffset(55, 55)
skull.Position = UDim2.new(0, 20, 0.5, 0)
skull.Text = "💀"
skull.TextSize = 28
skull.BackgroundColor3 = purple
skull.Visible = false
skull.Parent = gui

Instance.new("UICorner", skull).CornerRadius = UDim.new(1, 0)

close.Activated:Connect(function()
    panel.Visible = false
    skull.Visible = true
end)

skull.Activated:Connect(function()
    panel.Visible = true
    skull.Visible = false
end)

print("PABLO VOID v1.0 cargado")
