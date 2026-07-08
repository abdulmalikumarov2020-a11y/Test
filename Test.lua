local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BeautifulCleanMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
local FrameCorner = Instance.new("UICorner")
local Stroke = Instance.new("UIStroke")
local TopBar = Instance.new("Frame")
local TopBarCorner = Instance.new("UICorner")
local Title = Instance.new("TextLabel")
local CloseBtn = Instance.new("TextButton")
local CloseBtnCorner = Instance.new("UICorner")
local ResizeBtn = Instance.new("ImageButton")
local Sidebar = Instance.new("Frame")
local SidebarCorner = Instance.new("UICorner")
local TabBtn = Instance.new("TextButton")
local TabBtnCorner = Instance.new("UICorner")
local ContentFrame = Instance.new("Frame")
local ContentLayout = Instance.new("UIListLayout")

MainFrame.Size = UDim2.new(0, 400, 0, 250)
MainFrame.Position = UDim2.new(0.5, -200, 0.5, -125)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

FrameCorner.CornerRadius = UDim.new(0, 12)
FrameCorner.Parent = MainFrame

Stroke.Color = Color3.fromRGB(85, 85, 110)
Stroke.Thickness = 2
Stroke.Parent = MainFrame

TopBar.Size = UDim2.new(1, 0, 0, 35)
TopBar.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
TopBar.BorderSizePixel = 0
TopBar.Parent = MainFrame

TopBarCorner.CornerRadius = UDim.new(0, 12)
TopBarCorner.Parent = TopBar

Title.Size = UDim2.new(1, -40, 1, 0)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Premium Menu"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 15
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

CloseBtn.Size = UDim2.new(0, 22, 0, 22)
CloseBtn.Position = UDim2.new(1, -28, 0, 6.5)
CloseBtn.BackgroundColor3 = Color3.fromRGB(230, 60, 60)
CloseBtn.Text = "-"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 16
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = TopBar

CloseBtnCorner.CornerRadius = UDim.new(0, 6)
CloseBtnCorner.Parent = CloseBtn

ResizeBtn.Size = UDim2.new(0, 16, 0, 16)
ResizeBtn.Position = UDim2.new(1, -16, 1, -16)
ResizeBtn.BackgroundTransparency = 1
ResizeBtn.Image = "rbxassetid://6031265889"
ResizeBtn.ImageColor3 = Color3.fromRGB(150, 150, 150)
ResizeBtn.ZIndex = 5
ResizeBtn.Parent = MainFrame

local OpenBtn = Instance.new("TextButton")
local OpenCorner = Instance.new("UICorner")
local OpenStroke = Instance.new("UIStroke")

OpenBtn.Size = UDim2.new(0, 55, 0, 55)
OpenBtn.Position = UDim2.new(0, 15, 0.4, 0)
OpenBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
OpenBtn.Text = "Open"
OpenBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
OpenBtn.TextSize = 14
OpenBtn.Font = Enum.Font.GothamBold
OpenBtn.Visible = false
OpenBtn.Parent = ScreenGui

OpenCorner.CornerRadius = UDim.new(0, 50)
OpenCorner.Parent = OpenBtn
OpenStroke.Color = Color3.fromRGB(85, 85, 110)
OpenStroke.Thickness = 2
OpenStroke.Parent = OpenBtn

Sidebar.Size = UDim2.new(0, 100, 1, -35)
Sidebar.Position = UDim2.new(0, 0, 0, 35)
Sidebar.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame

SidebarCorner.CornerRadius = UDim.new(0, 12)
SidebarCorner.Parent = Sidebar

TabBtn.Size = UDim2.new(0, 90, 0, 35)
TabBtn.Position = UDim2.new(0, 5, 0, 10)
TabBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 85)
TabBtn.Text = "Player"
TabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TabBtn.TextSize = 14
TabBtn.Font = Enum.Font.GothamBold
TabBtn.Parent = Sidebar

TabBtnCorner.CornerRadius = UDim.new(0, 8)
TabBtnCorner.Parent = TabBtn

ContentFrame.Size = UDim2.new(1, -115, 1, -45)
ContentFrame.Position = UDim2.new(0, 110, 0, 40)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Parent = MainFrame

ContentLayout.Padding = UDim.new(0, 12)
ContentLayout.SortOrder = Enum.SortOrder.LayoutOrder
ContentLayout.Parent = ContentFrame

local function CreateUIPreviewSlider(name, min, max, startVal)
    local SliderFrame = Instance.new("Frame")
    local SliderTitle = Instance.new("TextLabel")
    local SliderBar = Instance.new("Frame")
    local SliderInner = Instance.new("Frame")
    local SliderValue = Instance.new("TextLabel")
    local SliderCorner = Instance.new("UICorner")
    local InnerCorner = Instance.new("UICorner")

    SliderFrame.Size = UDim2.new(1, 0, 0, 45)
    SliderFrame.BackgroundTransparency = 1
    SliderFrame.Parent = ContentFrame

    SliderTitle.Size = UDim2.new(0, 120, 0, 20)
    SliderTitle.BackgroundTransparency = 1
    SliderTitle.Text = name
    SliderTitle.TextColor3 = Color3.fromRGB(215, 215, 215)
    SliderTitle.TextSize = 14
    SliderTitle.Font = Enum.Font.Gotham
    SliderTitle.TextXAlignment = Enum.TextXAlignment.Left
    SliderTitle.Parent = SliderFrame

    SliderValue.Size = UDim2.new(1, -125, 0, 20)
    SliderValue.Position = UDim2.new(0, 125, 0, 0)
    SliderValue.BackgroundTransparency = 1
    SliderValue.Text = tostring(startVal)
    SliderValue.TextColor3 = Color3.fromRGB(255, 255, 255)
    SliderValue.TextSize = 14
    SliderValue.Font = Enum.Font.GothamBold
    SliderValue.TextXAlignment = Enum.TextXAlignment.Right
    SliderValue.Parent = SliderFrame

    SliderBar.Size = UDim2.new(1, 0, 0, 6)
    SliderBar.Position = UDim2.new(0, 0, 0, 26)
    SliderBar.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
    SliderBar.BorderSizePixel = 0
    SliderBar.Parent = SliderFrame

    SliderCorner.CornerRadius = UDim.new(0, 4)
    SliderCorner.Parent = SliderBar

    SliderInner.Size = UDim2.new((startVal - min) / (max - min), 0, 1, 0)
    SliderInner.BackgroundColor3 = Color3.fromRGB(90, 90, 230)
    SliderInner.BorderSizePixel = 0
    SliderInner.Parent = SliderBar

    InnerCorner.CornerRadius = UDim.new(0, 4)
    InnerCorner.Parent = SliderInner

    local isDragging = false

    local function updateSlider(input)
        local pct = math.clamp((input.Position.X - SliderBar.AbsolutePosition.X) / SliderBar.AbsoluteSize.X, 0, 1)
        local val = math.floor(min + (max - min) * pct)
        SliderValue.Text = tostring(val)
        TweenService:Create(SliderInner, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(pct, 0, 1, 0)}):Play()
    end

    SliderBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            isDragging = true
            updateSlider(input)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if isDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            updateSlider(input)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            isDragging = false
        end
    end)
end

CreateUIPreviewSlider("Speed Config", 16, 150, 16)
CreateUIPreviewSlider("Jump Config", 50, 300, 50)

CloseBtn.MouseButton1Click:Connect(function()
    MainFrame:TweenSize(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.25, true, function()
        MainFrame.Visible = false
        OpenBtn.Visible = true
    end)
end)

OpenBtn.MouseButton1Click:Connect(function()
    OpenBtn.Visible = false
    MainFrame.Visible = true
    MainFrame:TweenSize(UDim2.new(0, 400, 0, 250), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.25, true)
end)

local resizegoing = false
ResizeBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        resizegoing = true
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if resizegoing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local mousePos = input.Position
        local newWidth = math.clamp(mousePos.X - MainFrame.AbsolutePosition.X, 280, 550)
        local newHeight = math.clamp(mousePos.Y - MainFrame.AbsolutePosition.Y, 180, 450)
        MainFrame.Size = UDim2.new(0, newWidth, 0, newHeight)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        resizegoing = false
    end
end)

OpenBtn.Draggable = true
