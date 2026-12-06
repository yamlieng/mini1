-- w7w7 UI Demo - Roblox Studio LocalScript
-- Place this script in StarterPlayer > StarterPlayerScripts.
-- This is a UI-only demo: buttons only change their visual state.
-- It does not teleport players, interfere with other players, or manipulate projectiles.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("Skyxxxxx_UI")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "Skyxxxxx_UI"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(300, 220)
main.Position = UDim2.new(0.5, -150, 0.4, 0)
main.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
main.BorderSizePixel = 0
main.Active = true
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(145, 20, 35)
stroke.Thickness = 1.5
stroke.Parent = main

local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 4)
top.BackgroundColor3 = Color3.fromRGB(220, 25, 45)
top.BorderSizePixel = 0
top.Parent = main

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 12)
topCorner.Parent = top

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -48, 0, 42)
title.Position = UDim2.fromOffset(14, 8)
title.BackgroundTransparency = 1
title.Text = "Skyxxxxx  |  CONTROL PANEL"
title.TextColor3 = Color3.fromRGB(245, 245, 248)
title.Font = Enum.Font.GothamBold
title.TextSize = 15
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(30, 30)
close.Position = UDim2.new(1, -40, 0, 10)
close.BackgroundColor3 = Color3.fromRGB(125, 24, 38)
close.Text = "×"
close.TextColor3 = Color3.new(1, 1, 1)
close.Font = Enum.Font.GothamBold
close.TextSize = 22
close.AutoButtonColor = true
close.Parent = main

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = close
close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

local function makeToggle(label, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -28, 0, 38)
    button.Position = UDim2.fromOffset(14, y)
    button.BackgroundColor3 = Color3.fromRGB(38, 38, 45)
    button.Text = ""
    button.AutoButtonColor = false
    button.Parent = main

    local buttonCorner = Instance.new("UICorner")
    buttonCorner.CornerRadius = UDim.new(0, 8)
    buttonCorner.Parent = button

    local name = Instance.new("TextLabel")
    name.Size = UDim2.new(1, -65, 1, 0)
    name.Position = UDim2.fromOffset(12, 0)
    name.BackgroundTransparency = 1
    name.Text = label
    name.TextColor3 = Color3.fromRGB(235, 235, 240)
    name.Font = Enum.Font.GothamSemibold
    name.TextSize = 14
    name.TextXAlignment = Enum.TextXAlignment.Left
    name.Parent = button

    local state = Instance.new("TextLabel")
    state.Size = UDim2.fromOffset(48, 24)
    state.Position = UDim2.new(1, -58, 0.5, -12)
    state.BackgroundColor3 = Color3.fromRGB(85, 30, 38)
    state.Text = "OFF"
    state.TextColor3 = Color3.fromRGB(255, 220, 225)
    state.Font = Enum.Font.GothamBold
    state.TextSize = 11
    state.Parent = button

    local stateCorner = Instance.new("UICorner")
    stateCorner.CornerRadius = UDim.new(0, 6)
    stateCorner.Parent = state

    local enabled = false
    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        state.Text = enabled and "ON" or "OFF"
        state.BackgroundColor3 = enabled
            and Color3.fromRGB(165, 25, 45)
            or Color3.fromRGB(85, 30, 38)
        TweenService:Create(button, TweenInfo.new(0.12), {
            BackgroundColor3 = enabled
                and Color3.fromRGB(52, 35, 42)
                or Color3.fromRGB(38, 38, 45)
        }):Play()
    end)
end

makeToggle("TP  |  UI Demo", 62)
makeToggle("KICK  |  UI Demo", 108)
makeToggle("VOID  |  UI Demo", 154)

-- Drag the window by holding the title area.
local dragging = false
local dragStart, startPosition

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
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
