
-- UNLIMITED GEMS GUI
-- VISUAL SIMULATOR ONLY

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "UnlimitedGems"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local enabled = false
local gems = 0

-- Main window
local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(330, 195)
panel.Position = UDim2.new(0.5, -165, 0.5, -97)
panel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
panel.BorderSizePixel = 0
panel.Parent = gui

Instance.new("UICorner", panel).CornerRadius =
    UDim.new(0, 22)

local outline = Instance.new("UIStroke")
outline.Color = Color3.fromRGB(70, 70, 70)
outline.Thickness = 3
outline.Parent = panel

-- Draggable window
panel.Active = true
panel.Draggable = true

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -10, 0, 65)
title.Position = UDim2.fromOffset(5, 5)
title.BackgroundTransparency = 1
title.Text = "💎 Unlimited Gems ✨"
title.TextColor3 = Color3.fromRGB(210, 230, 255)
title.TextSize = 24
title.Font = Enum.Font.GothamBold
title.Parent = panel

-- Toggle
local button = Instance.new("TextButton")
button.Size = UDim2.new(1, -40, 0, 85)
button.Position = UDim2.fromOffset(20, 75)
button.BackgroundColor3 = Color3.fromRGB(0, 170, 105)
button.Text = "🟢 ON"
button.TextColor3 = Color3.new(1, 1, 1)
button.TextSize = 27
button.Font = Enum.Font.GothamBold
button.Parent = panel

Instance.new("UICorner", button).CornerRadius =
    UDim.new(0, 16)

-- Credit
local credit = Instance.new("TextLabel")
credit.Size = UDim2.new(1, 0, 0, 25)
credit.Position = UDim2.new(0, 0, 1, -27)
credit.BackgroundTransparency = 1
credit.Text = "made by Dark Clan"
credit.TextColor3 = Color3.fromRGB(125, 125, 125)
credit.TextSize = 14
credit.Font = Enum.Font.Gotham
credit.Parent = panel

-- Simulated counter
local counter = Instance.new("TextLabel")
counter.Size = UDim2.fromOffset(220, 45)
counter.Position = UDim2.new(0.5, -110, 0, 210)
counter.BackgroundColor3 = Color3.fromRGB(30, 25, 65)
counter.TextColor3 = Color3.new(1, 1, 1)
counter.TextSize = 22
counter.Font = Enum.Font.GothamBold
counter.Text = "💎 0"
counter.Parent = gui

Instance.new("UICorner", counter).CornerRadius =
    UDim.new(0, 10)

-- Toggle animation
button.MouseButton1Click:Connect(function()
    enabled = not enabled

    if enabled then
        button.Text = "🟢 ON"
        button.BackgroundColor3 =
            Color3.fromRGB(0, 170, 105)
    else
        button.Text = "🔴 OFF"
        button.BackgroundColor3 =
            Color3.fromRGB(180, 45, 45)
    end
end)

-- Infinite visual counter
task.spawn(function()
    while gui.Parent do
        if enabled then
            gems += 100
            counter.Text = "💎 " .. string.format("%d", gems)
        end
        task.wait(0.5)
    end
end)
