local UIS = game:GetService("UserInputService")
local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local TweenService = game:GetService("TweenService")

local sg = Instance.new("ScreenGui", game.CoreGui)
sg.Name = "DeltaPremiumMenu"
sg.ResetOnSpawn = false

local main = Instance.new("Frame", sg)
main.Size = UDim2.new(0, 380, 0, 240)
main.Position = UDim2.new(0.35, 0, 0.35, 0)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 22)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true

local corner = Instance.new("UICorner", main)
corner.CornerRadius = UDim.new(0, 8)

local topBar = Instance.new("Frame", main)
topBar.Size = UDim2.new(1, 0, 0, 35)
topBar.BackgroundColor3 = Color3.fromRGB(28, 28, 30)
topBar.BorderSizePixel = 0

local topCorner = Instance.new("UICorner", topBar)
topCorner.CornerRadius = UDim.new(0, 8)

local title = Instance.new("TextLabel", topBar)
title.Size = UDim2.new(0.5, 0, 1, 0)
title.Position = UDim2.new(0.04, 0, 0, 0)
title.Text = "DELTA HUB"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 14
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.BackgroundTransparency = 1

local closeBtn = Instance.new("TextButton", topBar)
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(0.9, 0, 0.08, 0)
closeBtn.Text = "_"
closeBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
closeBtn.TextSize = 18
closeBtn.Font = Enum.Font.GothamBold
closeBtn.BackgroundTransparency = 1

local openBtn = Instance.new("TextButton", sg)
openBtn.Size = UDim2.new(0, 45, 0, 45)
openBtn.Position = UDim2.new(0.02, 0, 0.2, 0)
openBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 30)
openBtn.Text = "D"
openBtn.TextColor3 = Color3.fromRGB(0, 160, 255)
openBtn.TextSize = 20
openBtn.Font = Enum.Font.GothamBold
openBtn.Visible = false
Instance.new("UICorner", openBtn).CornerRadius = UDim.new(0, 10)
Instance.new("UIStroke", openBtn).Color = Color3.fromRGB(0, 160, 255)

local sidebar = Instance.new("Frame", main)
sidebar.Size = UDim2.new(0, 100, 0, 205)
sidebar.Position = UDim2.new(0, 0, 0, 35)
sidebar.BackgroundColor3 = Color3.fromRGB(24, 24, 26)
sidebar.BorderSizePixel = 0

local playerTabBtn = Instance.new("TextButton", sidebar)
playerTabBtn.Size = UDim2.new(0.9, 0, 0, 35)
playerTabBtn.Position = UDim2.new(0.05, 0, 0.05, 0)
playerTabBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 38)
playerTabBtn.Text = "Player"
playerTabBtn.TextColor3 = Color3.fromRGB(0, 160, 255)
playerTabBtn.TextSize = 14
playerTabBtn.Font = Enum.Font.GothamMedium
Instance.new("UICorner", playerTabBtn).CornerRadius = UDim.new(0, 6)

local container = Instance.new("Frame", main)
container.Size = UDim2.new(0, 270, 0, 195)
container.Position = UDim2.new(0, 105, 0, 40)
container.BackgroundTransparency = 1

local function createSlider(name, min, max, default, pos, callback)
    local label = Instance.new("TextLabel", container)
    label.Size = UDim2.new(0.9, 0, 0, 20)
    label.Position = pos
    label.Text = name .. ": " .. default
    label.TextColor3 = Color3.fromRGB(200, 200, 200)
    label.TextSize = 12
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.BackgroundTransparency = 1

    local bg = Instance.new("Frame", container)
    bg.Size = UDim2.new(0.9, 0, 0, 8)
    bg.Position = pos + UDim2.new(0, 0, 0, 22)
    bg.BackgroundColor3 = Color3.fromRGB(45, 45, 48)
    Instance.new("UICorner", bg).CornerRadius = UDim.new(0, 4)

    local fill = Instance.new("Frame", bg)
    fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(0, 160, 255)
    Instance.new("UICorner", fill).CornerRadius = UDim.new(0, 4)

    local trigger = Instance.new("TextButton", bg)
    trigger.Size = UDim2.new(1, 0, 1, 0)
    trigger.BackgroundTransparency = 1
    trigger.Text = ""

    local function update(input)
        local ratio = math.clamp((input.Position.X - bg.AbsolutePosition.X) / bg.AbsoluteSize.X, 0, 1)
        local value = math.floor(min + (ratio * (max - min)))
        fill.Size = UDim2.new(ratio, 0, 1, 0)
        label.Text = name .. ": " .. value
        callback(value)
    end

    local dragging = false
    trigger.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            update(input)
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            update(input)
        end
    end)
end

local function createToggle(name, pos, callback)
    local label = Instance.new("TextLabel", container)
    label.Size = UDim2.new(0.6, 0, 0, 25)
    label.Position = pos
    label.Text = name
    label.TextColor3 = Color3.fromRGB(200, 200, 200)
    label.TextSize = 13
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.BackgroundTransparency = 1

    local btn = Instance.new("TextButton", container)
    btn.Size = UDim2.new(0, 40, 0, 20)
    btn.Position = pos + UDim2.new(0.65, 0, 0, 2)
    btn.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    btn.Text = ""
    local btnCorner = Instance.new("UICorner", btn)
    btnCorner.CornerRadius = UDim.new(0, 10)

    local circle = Instance.new("Frame", btn)
    circle.Size = UDim2.new(0, 16, 0, 16)
    circle.Position = UDim2.new(0, 2, 0, 2)
    circle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Instance.new("UICorner", circle).CornerRadius = UDim.new(0, 8)

    local state = false
    btn.MouseButton1Click:Connect(function()
        state = not state
        local targetPos = state and UDim2.new(0, 22, 0, 2) or UDim2.new(0, 2, 0, 2)
        local targetColor = state and Color3.fromRGB(0, 160, 255) or Color3.fromRGB(50, 50, 55)
        
        TweenService:Create(circle, TweenInfo.new(0.15), {Position = targetPos}):Play()
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = targetColor}):Play()
        
        callback(state)
    end)
end

local cfg = {ws = 16, jp = 50, anim = false}
local animTrack = nil
local animObj = Instance.new("Animation")
animObj.AnimationId = "rbxassetid://257326670"

local function getH()
    return LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
end

local function loop()
    local h = getH()
    if h then
        h.WalkSpeed = cfg.ws
        h.UseJumpPower = true
        h.JumpPower = cfg.jp
    end
end

game:GetService("RunService").Heartbeat:Connect(loop)

local function setupAnim(c)
    local h = c:WaitForChild("Humanoid", 5)
    if h then
        local animator = h:WaitForChild("Animator", 5)
        if animator then
            animTrack = animator:LoadAnimation(animObj)
            h.Jumping:Connect(function()
                if cfg.anim and animTrack then animTrack:Play() end
            end)
        end
    end
end

if LP.Character then setupAnim(LP.Character) end
LP.CharacterAdded:Connect(setupAnim)

createSlider("Скорость бега", 16, 250, 16, UDim2.new(0, 5, 0, 10), function(v) cfg.ws = v end)
createSlider("Высота прыжка", 50, 300, 50, UDim2.new(0, 5, 0, 55), function(v) cfg.jp = v end)
createToggle("Анимация сальто", UDim2.new(0, 5, 0, 110), function(v) cfg.anim = v end)

closeBtn.MouseButton1Click:Connect(function()
    main.Visible = false
    openBtn.Visible = true
end)

openBtn.MouseButton1Click:Connect(function()
    openBtn.Visible = false
    main.Visible = true
end)
