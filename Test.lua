local UIS = game:GetService("UserInputService")
local Players = game:GetService("Players")
local LP = Players.LocalPlayer

local sg = Instance.new("ScreenGui", game.CoreGui)
local f = Instance.new("Frame", sg)
f.Size = UDim2.new(0, 200, 0, 180)
f.Position = UDim2.new(0.4, 0, 0.4, 0)
f.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
f.Active = true
f.Draggable = true

local tog = Instance.new("TextButton", f)
tog.Size = UDim2.new(0.9, 0, 0, 35)
tog.Position = UDim2.new(0.05, 0, 0.05, 0)
tog.Text = "ВЫКЛ"
tog.BackgroundColor3 = Color3.fromRGB(150, 50, 50)
tog.TextColor3 = Color3.fromRGB(255, 255, 255)

local sldB = Instance.new("Frame", f)
sldB.Size = UDim2.new(0.9, 0, 0, 20)
sldB.Position = UDim2.new(0.05, 0, 0.35, 0)
sldB.BackgroundColor3 = Color3.fromRGB(60, 60, 60)

local sldM = Instance.new("TextButton", sldB)
sldM.Size = UDim2.new(0, 20, 1, 0)
sldM.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
sldM.Text = ""

local lbl = Instance.new("TextLabel", f)
lbl.Size = UDim2.new(0.9, 0, 0, 25)
lbl.Position = UDim2.new(0.05, 0, 0.5, 0)
lbl.Text = "Сила: 50"
lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
lbl.BackgroundTransparency = 1

local anim = Instance.new("Animation")
anim.AnimationId = "rbxassetid://257326670"

local active = false
local jp = 50
local track = nil

local function getH()
    return LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
end

tog.MouseButton1Click:Connect(function()
    active = not active
    tog.Text = active and "ВКЛ" or "ВЫКЛ"
    tog.BackgroundColor3 = active and Color3.fromRGB(50, 150, 50) or Color3.fromRGB(150, 50, 50)
    
    local h = getH()
    if h then
        h.UseJumpPower = true
        h.JumpPower = active and jp or 50
    end
end)

local dragging = false
sldM.MouseButton1Down:Connect(function() dragging = true end)
UIS.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end end)

UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local pos = math.clamp((input.Position.X - sldB.AbsolutePosition.X) / sldB.AbsoluteSize.X, 0, 1)
        sldM.Position = UDim2.new(pos, -10, 0, 0)
        jp = math.floor(50 + (pos * 250))
        lbl.Text = "Сила: " .. jp
        local h = getH()
        if h and active then h.JumpPower = jp end
    end
end)

local function setup(c)
    local h = c:WaitForChild("Humanoid", 5)
    if h then
        track = h:WaitForChild("Animator"):LoadAnimation(anim)
        h.Jumping:Connect(function()
            if active and track then track:Play() end
        end)
    end
end

if LP.Character then setup(LP.Character) end
LP.CharacterAdded:Connect(setup)
