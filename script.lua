-- // SERVICES
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")

-- // MOBILE DETECTION
local IsMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

-- // VARIABLES
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera
local PlayerGui = LocalPlayer.PlayerGui
local Mouse = LocalPlayer:GetMouse()

-- // ADVANCED CONFIGURATION
local Config = {
    -- AIMBOT CORE
    Enabled = true,
    AimSpeed = 18,
    FOV = 80,
    Range = 150,
    TeamCheck = false,
    WallCheck = true,
    ShowFOV = true,
    FOVColor = Color3.new(1, 0.4, 0),
    AimbotActive = false,
    SmoothAim = true,
    PredictMovement = false,
    PredictionStrength = 0.5,
    VisibleCheck = true,
    ShowDistance = true,
    
    -- ANTI-CHEAT BYPASS
    AntiCheatMode = 1,
    RandomizeAiming = true,
    AddHumanError = true,
    HumanErrorAmount = 2,
    SpookyMode = false,
    JitterAim = true,
    JitterAmount = 0.1,
    HiddenMode = false,
    ReactionTime = 0.2,
    BlinkRate = 0.3,
    LookAwayChance = 0.1,
    MissChance = 0.05,
    
    -- ADVANCED FEATURES
    ESP = false,
    ESPDistance = true,
    ESPHealth = true,
    ShowStats = true,
}

-- // MAIN GUI
local HitHub = Instance.new("ScreenGui")
HitHub.Name = "HitHub"
HitHub.ResetOnSpawn = false
HitHub.Parent = PlayerGui

-- // MAIN WINDOW (RESPONSIVE FOR MOBILE/DESKTOP)
local MainWindow = Instance.new("Frame")
if IsMobile then
    MainWindow.Size = UDim2.new(1, 0, 0.65, 0)
    MainWindow.Position = UDim2.new(0, 0, 0.35, 0)
else
    MainWindow.Size = UDim2.new(0, 650, 0, 700)
    MainWindow.Position = UDim2.new(0.5, -325, 0.5, -350)
    MainWindow.Draggable = true
end
MainWindow.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainWindow.BorderSizePixel = 0
MainWindow.Active = true
MainWindow.Parent = HitHub

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = MainWindow

-- // TOP BAR
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 50)
TopBar.Position = UDim2.new(0, 0, 0, 0)
TopBar.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
TopBar.BorderSizePixel = 0
TopBar.Parent = MainWindow

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0.5, 0, 1, 0)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "HIT HUB ULTIMATE"
Title.TextColor3 = Color3.new(1, 0.5, 0)
Title.Font = Enum.Font.GothamBold
Title.TextSize = IsMobile and 16 or 20
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

-- // STATUS INDICATOR
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(0.5, -10, 1, 0)
StatusLabel.Position = UDim2.new(0.5, 0, 0, 0)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "● OFFLINE"
StatusLabel.TextColor3 = Color3.new(1, 0, 0)
StatusLabel.Font = Enum.Font.GothamBold
StatusLabel.TextSize = IsMobile and 12 or 14
StatusLabel.TextXAlignment = Enum.TextXAlignment.Right
StatusLabel.TextRtl = false
StatusLabel.Parent = TopBar

-- // BUTTON CONTAINER
local ButtonContainer = Instance.new("Frame")
ButtonContainer.Size = UDim2.new(0, 95, 1, 0)
ButtonContainer.Position = UDim2.new(1, -95, 0, 0)
ButtonContainer.BackgroundTransparency = 1
ButtonContainer.Parent = TopBar

local ButtonLayout = Instance.new("UIListLayout")
ButtonLayout.FillDirection = Enum.FillDirection.Horizontal
ButtonLayout.Padding = UDim.new(0, 2)
ButtonLayout.Parent = ButtonContainer

-- // MINIMIZE BUTTON
local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.new(0, 45, 1, 0)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
MinimizeBtn.Text = "−"
MinimizeBtn.TextColor3 = Color3.new(1,1,1)
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.TextSize = 20
MinimizeBtn.AutoButtonColor = false
MinimizeBtn.Parent = ButtonContainer

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 6)
MinCorner.Parent = MinimizeBtn

-- // CLOSE BUTTON
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 45, 1, 0)
CloseBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.new(1,1,1)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 16
CloseBtn.AutoButtonColor = false
CloseBtn.Parent = ButtonContainer

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseBtn

-- // TABS CONTAINER
local TabsContainer = Instance.new("Frame")
TabsContainer.Size = UDim2.new(1, 0, 0, 45)
TabsContainer.Position = UDim2.new(0, 0, 0, 50)
TabsContainer.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
TabsContainer.BorderSizePixel = 0
TabsContainer.Parent = MainWindow

local TabsScrollFrame = Instance.new("ScrollingFrame")
TabsScrollFrame.Size = U
