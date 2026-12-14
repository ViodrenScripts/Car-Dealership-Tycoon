-- =========================================
-- SNOWMAN TELEPORT
-- Painel básico | ViodrenScripts
-- =========================================

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- GUI principal
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SnowmanTeleport"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = playerGui

-- Janela
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 300, 0, 190)
Main.Position = UDim2.new(0.5, -150, 0.5, -95)
Main.BackgroundColor3 = Color3.fromRGB(18, 12, 28)
Main.BorderSizePixel = 0
Main.Active = true
Main.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = Main

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(145, 65, 255)
Stroke.Thickness = 2
Stroke.Parent = Main

-- Título
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -20, 0, 45)
Title.Position = UDim2.new(0, 10, 0, 5)
Title.BackgroundTransparency = 1
Title.Text = "❄ SNOWMAN TELEPORT"
Title.TextColor3 = Color3.fromRGB(200, 150, 255)
Title.TextSize = 19
Title.Font = Enum.Font.GothamBold
Title.Parent = Main

-- Subtítulo
local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(1, -20, 0, 25)
Subtitle.Position = UDim2.new(0, 10, 0, 48)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "ViodrenScripts"
Subtitle.TextColor3 = Color3.fromRGB(160, 150, 175)
Subtitle.TextSize = 12
Subtitle.Font = Enum.Font.Gotham
Subtitle.Parent = Main

-- Botão teleportar
local TeleportButton = Instance.new("TextButton")
TeleportButton.Size = UDim2.new(1, -40, 0, 48)
TeleportButton.Position = UDim2.new(0, 20, 0, 95)
TeleportButton.BackgroundColor3 = Color3.fromRGB(105, 45, 180)
TeleportButton.BorderSizePixel = 0
TeleportButton.Text = "TELEPORTAR"
TeleportButton.TextColor3 = Color3.fromRGB(255, 255, 255)
TeleportButton.TextSize = 15
TeleportButton.Font = Enum.Font.GothamBold
TeleportButton.Parent = Main

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 8)
ButtonCorner.Parent = TeleportButton

-- Estado
local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -20, 0, 25)
Status.Position = UDim2.new(0, 10, 0, 150)
Status.BackgroundTransparency = 1
Status.Text = "Estado: À espera"
Status.TextColor3 = Color3.fromRGB(180, 180, 190)
Status.TextSize = 11
Status.Font = Enum.Font.Gotham
Status.Parent = Main

-- Botão minimizar
local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.new(0, 30, 0, 30)
Minimize.Position = UDim2.new(1, -38, 0, 10)
Minimize.BackgroundColor3 = Color3.fromRGB(55, 35, 75)
Minimize.Text = "-"
Minimize.TextColor3 = Color3.fromRGB(255, 255, 255)
Minimize.TextSize = 20
Minimize.Font = Enum.Font.GothamBold
Minimize.Parent = Main

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 6)
MinCorner.Parent = Minimize

-- Minimizar / restaurar
local minimized = false

Minimize.MouseButton1Click:Connect(function()
    minimized = not minimized

    Title.Visible = true
    Subtitle.Visible = not minimized
    TeleportButton.Visible = not minimized
    Status.Visible = not minimized

    Main.Size = minimized
        and UDim2.new(0, 300, 0, 55)
        or UDim2.new(0, 300, 0, 190)

    Minimize.Text = minimized and "+" or "-"
end)

-- Arrastar painel
local dragging = false
local dragStart
local startPosition

Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPosition = Main.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart

        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

-- Botão
TeleportButton.MouseButton1Click:Connect(function()
    Status.Text = "Estado: Botão pressionado!"
    Status.TextColor3 = Color3.fromRGB(190, 130, 255)

    print("Botão TELEPORTAR pressionado")
end)

print("Snowman Teleport carregado!")
