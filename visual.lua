
-- INFINITE GEM VISUAL SIMULATOR
-- LocalScript

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "InfiniteGemVisual"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local balance = 0

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(240, 85)
frame.Position = UDim2.new(0, 20, 0, 100)
frame.BackgroundColor3 = Color3.fromRGB(30, 15, 55)
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius =
    UDim.new(0, 12)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(170, 70, 255)
stroke.Thickness = 2
stroke.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.BackgroundTransparency = 1
title.Text = "💎 INFINITE GEMS"
title.TextColor3 = Color3.fromRGB(210, 160, 255)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.Parent = frame

local counter = Instance.new("TextLabel")
counter.Position = UDim2.fromOffset(0, 32)
counter.Size = UDim2.new(1, 0, 0, 40)
counter.BackgroundTransparency = 1
counter.TextColor3 = Color3.new(1, 1, 1)
counter.TextSize = 25
counter.Font = Enum.Font.GothamBold
counter.Parent = frame

local function updateCounter()
    counter.Text = "💎 " .. tostring(balance)
end

updateCounter()

while gui.Parent do
    balance += 100
    updateCounter()
    task.wait(0.5)
end
