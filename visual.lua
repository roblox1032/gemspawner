
-- UNLIMITED GEMS VISUAL GUI
-- Visual simulation only

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "UnlimitedGemsGUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local enabled = false

-- Main panel
local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(320, 190)
panel.Position = UDim2.new(0.5, -160, 0.5, -95)
panel.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
panel.BorderSizePixel = 0
panel.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 20)
corner.Parent = panel

local outline = Instance.new("UIStroke")
outline.Color = Color3.fromRGB(65, 65, 65)
outline.Thickness = 2
outline.Parent = panel

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 65)
title.Position = UDim2.fromOffset(0, 5)
title.BackgroundTransparency = 1
title.Text = "💎 Unlimited Gems ✨"
title.TextColor3 = Color3.fromRGB(220, 235, 255)
title.TextSize = 25
title.Font = Enum.Font.GothamBold
title.Parent = panel

-- Toggle button
local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(1, -40, 0, 85)
toggle.Position = UDim2.fromOffset(20, 75)
toggle.BackgroundColor3 = Color3.fromRGB(0, 170, 105)
toggle.Text = "🟢 ON"
toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
toggle.TextSize = 26
toggle.Font = Enum.Font.GothamBold
toggle.AutoButtonColor = false
toggle.Parent = panel

local buttonCorner = Instance.new("UICorner")
buttonCorner.CornerRadius = UDim.new(0, 15)
buttonCorner.Parent = toggle

-- Credit
local credit = Instance.new("TextLabel")
credit.Size = UDim2.new(1, 0, 0, 25)
credit.Position = UDim2.new(0, 0, 1, -27)
credit.BackgroundTransparency = 1
credit.Text = "made by Dark Clan"
credit.TextColor3 = Color3.fromRGB(130, 130, 130)
credit.TextSize = 14
credit.Font = Enum.Font.Gotham
credit.Parent = panel

-- Toggle animation
toggle.MouseButton1Click:Connect(function()
    enabled = not enabled

    if enabled then
        toggle.Text = "🟢 ON"
        TweenService:Create(
            toggle,
            TweenInfo.new(0.2),
            {BackgroundColor3 = Color3.fromRGB(0, 170, 105)}
        ):Play()
    else
        toggle.Text = "🔴 OFF"
        TweenService:Create(
            toggle,
            TweenInfo.new(0.2),
            {BackgroundColor3 = Color3.fromRGB(180, 45, 45)}
        ):Play()
    end
end)
