-- PABLO VOID | HOODSIDE V0.2
-- Floating Skull + Mobile UI

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "PabloVoidHoodside"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local purple = Color3.fromRGB(155, 65, 255)
local dark = Color3.fromRGB(17, 17, 22)

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function outline(obj)
    local s = Instance.new("UIStroke")
    s.Color = purple
    s.Thickness = 2
    s.Parent = obj
end

-- MAIN WINDOW
local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(285, 355)
main.Position = UDim2.new(0.5, -142, 0.5, -177)
main.BackgroundColor3 = dark
main.BorderSizePixel = 0
main.Active = true
main.Parent = gui

corner(main, 13)
outline(main)

-- TITLE
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 48)
title.BackgroundColor3 = Color3.fromRGB(35, 18, 52)
title.Text = "PABLO VOID | HOODSIDE"
title.TextColor3 = Color3.fromRGB(205, 155, 255)
title.TextSize = 16
title.Font = Enum.Font.GothamBold
title.Parent = main

corner(title, 10)

-- STATUS
local status = Instance.new("TextLabel")
status.Position = UDim2.fromOffset(10, 53)
status.Size = UDim2.new(1, -20, 0, 25)
status.BackgroundTransparency = 1
status.Text = "INTERFAZ DE PRUEBA"
status.TextColor3 = purple
status.Font = Enum.Font.GothamBold
status.TextSize = 12
status.Parent = main

-- BUTTON CONTAINER
local container = Instance.new("Frame")
container.Position = UDim2.fromOffset(12, 85)
container.Size = UDim2.new(1, -24, 1, -97)
container.BackgroundTransparency = 1
container.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 8)
layout.Parent = container

local states = {}

local function createToggle(name)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 42)
    button.BackgroundColor3 = Color3.fromRGB(38, 32, 48)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 13
    button.Font = Enum.Font.GothamBold
    button.Parent = container

    corner(button, 8)

    states[name] = false

    local function refresh()
        button.Text = name .. "  [" ..
            (states[name] and "ON" or "OFF") .. "]"

        button.BackgroundColor3 = states[name]
            and Color3.fromRGB(105, 40, 170)
            or Color3.fromRGB(38, 32, 48)
    end

    button.Activated:Connect(function()
        states[name] = not states[name]
        refresh()
        status.Text = name .. ": " ..
            (states[name] and "ACTIVADO" or "DESACTIVADO")
    end)

    refresh()
end

createToggle("AUTO FARM")
createToggle("AUTO PICKUP")
createToggle("SMART CART")
createToggle("AUTO DELIVERY")
createToggle("AUTO DEPOSIT $1000")

-- CLOSE BUTTON
local close = Instance.new("TextButton")
close.Size = UDim2.new(1, 0, 0, 38)
close.BackgroundColor3 = Color3.fromRGB(85, 30, 125)
close.Text = "CERRAR / MINIMIZAR"
close.TextColor3 = Color3.new(1, 1, 1)
close.TextSize = 13
close.Font = Enum.Font.GothamBold
close.Parent = container

corner(close, 8)

-- FLOATING SKULL BUTTON
local skull = Instance.new("TextButton")
skull.Size = UDim2.fromOffset(58, 58)
skull.Position = UDim2.new(0, 25, 0.5, -29)
skull.BackgroundColor3 = Color3.fromRGB(35, 15, 55)
skull.Text = "💀"
skull.TextSize = 29
skull.Visible = false
skull.Active = true
skull.Parent = gui

corner(skull, 100)
outline(skull)

-- MOBILE DRAG FUNCTION
local function makeDraggable(object)
    local dragging = false
    local dragInput
    local startPos
    local objectStart

    object.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then

            dragging = true
            dragInput = input
            startPos = input.Position
            objectStart = object.Position
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging and (
            input == dragInput or
            input.UserInputType == Enum.UserInputType.Touch or
            input.UserInputType == Enum.UserInputType.MouseMovement
        ) then
            local delta = input.Position - startPos

            object.Position = UDim2.new(
                objectStart.X.Scale,
                objectStart.X.Offset + delta.X,
                objectStart.Y.Scale,
                objectStart.Y.Offset + delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input == dragInput then
            dragging = false
            dragInput = nil
        end
    end)
end

makeDraggable(main)
makeDraggable(skull)

-- HIDE WITHOUT DESTROYING
close.Activated:Connect(function()
    main.Visible = false
    skull.Visible = true
end)

-- RESTORE MENU
skull.Activated:Connect(function()
    main.Visible = true
    skull.Visible = false
end)

print("PABLO VOID V0.2 LOADED")
