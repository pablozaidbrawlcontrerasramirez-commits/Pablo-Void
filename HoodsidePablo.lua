
-- PABLO VOID | HOODSIDE
-- Version 0.1 - UI TEST

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "PabloVoidHoodside"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 280, 0, 340)
main.Position = UDim2.new(0.5, -140, 0.5, -170)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 19)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(145, 45, 255)
stroke.Thickness = 2
stroke.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 48)
title.BackgroundColor3 = Color3.fromRGB(30, 15, 45)
title.Text = "PABLO VOID  |  HOODSIDE"
title.TextColor3 = Color3.fromRGB(190, 110, 255)
title.TextSize = 17
title.Font = Enum.Font.GothamBold
title.Parent = main

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 12)
titleCorner.Parent = title

local container = Instance.new("Frame")
container.Position = UDim2.new(0, 12, 0, 60)
container.Size = UDim2.new(1, -24, 1, -72)
container.BackgroundTransparency = 1
container.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 9)
layout.Parent = container

local states = {}

local function createToggle(name)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 42)
    button.BackgroundColor3 = Color3.fromRGB(35, 30, 43)
    button.TextColor3 = Color3.fromRGB(240, 240, 240)
    button.TextSize = 13
    button.Font = Enum.Font.GothamBold
    button.AutoButtonColor = true
    button.Parent = container

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = button

    states[name] = false

    local function update()
        button.Text = name .. "  ["
            .. (states[name] and "ON" or "OFF") .. "]"

        button.BackgroundColor3 = states[name]
            and Color3.fromRGB(105, 35, 165)
            or Color3.fromRGB(35, 30, 43)
    end

    button.MouseButton1Click:Connect(function()
        states[name] = not states[name]
        update()
    end)

    update()
end

createToggle("AUTO FARM")
createToggle("AUTO PICKUP")
createToggle("SMART CART")
createToggle("AUTO DELIVERY")
createToggle("AUTO DEPOSIT $1000")

local close = Instance.new("TextButton")
close.Size = UDim2.new(1, 0, 0, 35)
close.BackgroundColor3 = Color3.fromRGB(80, 25, 110)
close.Text = "CERRAR MENU"
close.TextColor3 = Color3.new(1, 1, 1)
close.Font = Enum.Font.GothamBold
close.TextSize = 13
close.Parent = container

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = close

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

print("PABLO VOID HOODSIDE - UI TEST LOADED")
