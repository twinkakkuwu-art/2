--[[
    🌌 PLINTUS VISUALS PRO (PREMIUM AUTOMATIC EDITION) 🌌
    - Все функции включаются АВТОМАТИЧЕСКИ при старте.
    - Ультра-оптимизация (FPS Boost).
    - Премиум киберпанк дизайн.
--]]

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Удаление старой версии
if PlayerGui:FindFirstChild("PlintusVisualsPro") then
    PlayerGui.PlintusVisualsPro:Destroy()
end

-- ГЛОБАЛЬНЫЕ НАСТРОЙКИ (Все включено по умолчанию)
local Config = {
    ESP = true,
    Tracers = true,
    Sky = true
}

-- СОЗДАНИЕ КРАСИВОГО GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PlintusVisualsPro"
ScreenGui.Parent = PlayerGui
ScreenGui.ResetOnSpawn = false

-- Стильная кнопка Свернуть/Развернуть (Светится неоном)
local ToggleButton = Instance.new("TextButton")
ToggleButton.Name = "ToggleButton"
ToggleButton.Parent = ScreenGui
ToggleButton.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
ToggleButton.Position = UDim2.new(0.82, 0, 0.15, 0)
ToggleButton.Size = UDim2.new(0, 90, 0, 35)
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.Text = "🧬 VISUALS"
ToggleButton.TextColor3 = Color3.fromRGB(0, 255, 200)
ToggleButton.TextSize = 13
ToggleButton.BorderSizePixel = 0
ToggleButton.ZIndex = 10

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 8)
btnCorner.Parent = ToggleButton

local btnStroke = Instance.new("UIStroke")
btnStroke.Color = Color3.fromRGB(0, 255, 200)
btnStroke.Thickness = 1.5
btnStroke.Parent = ToggleButton

-- Главное меню (Стильный полупрозрачный интерфейс)
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
MainFrame.BackgroundTransparency = 0.15
MainFrame.Position = UDim2.new(0.35, 0, 0.3, 0)
MainFrame.Size = UDim2.new(0, 230, 0, 200)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = true
MainFrame.ZIndex = 5

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 14)
mainCorner.Parent = MainFrame

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(255, 0, 130)
mainStroke.Thickness = 2
mainStroke.Parent = MainFrame

-- Заголовок меню
local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(20, 10, 25)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Font = Enum.Font.GothamBold
Title.Text = "PLINTUS VISUALS PRO"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 14
Title.ZIndex = 6

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 14)
titleCorner.Parent = Title

-- Списочный контейнер для индикаторов статуса
local Container = Instance.new("Frame")
Container.Parent = MainFrame
Container.BackgroundTransparency = 1
Container.Position = UDim2.new(0, 15, 0, 55)
Container.Size = UDim2.new(1, -30, 1, -65)
Container.ZIndex = 6

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Parent = Container
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 8)

-- Кнопка сворачивания
string.gsub("toggle", ".*", function()
    ToggleButton.MouseButton1Click:Connect(function()
        MainFrame.Visible = not MainFrame.Visible
        if MainFrame.Visible then
            ToggleButton.TextColor3 = Color3.fromRGB(0, 255, 200)
            btnStroke.Color = Color3.fromRGB(0, 255, 200)
        else
            ToggleButton.TextColor3 = Color3.fromRGB(255, 0, 130)
            btnStroke.Color = Color3.fromRGB(255, 0, 130)
        end
    end)
end)

-- Мобильный Drag (Перетаскивание за заголовок)
local dragging, dragInput, dragStart, startPos
Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true dragStart = input.Position startPos = MainFrame.Position
    end
end)
Title.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
game:GetService("UserInputService").InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
game:GetService("UserInputService").InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
end)

-- Функция создания красивой плашки статуса
local function CreateStatusLabel(text)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, 0, 0, 35)
    Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    Frame.BackgroundTransparency = 0.3
    Frame.Parent = Container
    Frame.ZIndex = 7
    
    local lblCorner = Instance.new("UICorner")
    lblCorner.CornerRadius = UDim.new(0, 6)
    lblCorner.Parent = Frame
    
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -10, 1, 0)
    Label.Position = UDim2.new(0, 10, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Font = Enum.Font.GothamSemibold
    Label.Text = text .. "  [ ACTIVE ]"
    Label.TextColor3 = Color3.fromRGB(0, 255, 150)
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.TextSize = 12
    Label.Parent = Frame
    Label.ZIndex = 8
end

CreateStatusLabel("✨ Chams ESP")
CreateStatusLabel("⚡ Laser Tracers")
CreateStatusLabel("🌌 Cosmic Sky")


-- ==========================================================
-- 🔥 УЛЬТРА-ОПТИМИЗИРОВАННАЯ КИБЕР-ЛОГИКА (ВСЕ ВКЛЮЧЕНО) 🔥
-- ==========================================================

-- 1. ЭФФЕКТ: НЕОНОВАЯ ПОДСВЕТКА (CHAMS)
local function applyChams(player)
    if player == LocalPlayer then return end
    local function addHighlight(char)
        if char:FindFirstChild("PlintusHighlight") then return end
        local hl = Instance.new("Highlight")
        hl.Name = "PlintusHighlight"
        hl.FillColor = Color3.fromRGB(255, 0, 130) -- Розовый Киберпанк
        hl.OutlineColor = Color3.fromRGB(0, 255, 250) -- Неоновый Голубой контур
        hl.FillTransparency = 0.35
        hl.OutlineTransparency = 0.1
        hl.Adornee = char
        hl.Parent = char
    end
    if player.Character then addHighlight(player.Character) end
    player.CharacterAdded:Connect(addHighlight)
end
for _, p in ipairs(Players:GetPlayers()) do applyChams(p) end
Players.PlayerAdded:Connect(applyChams)


-- 2. ЭФФЕКТ: СКОРОСТНЫЕ ЛАЗЕРНЫЕ ЛИНИИ (ОПТИМИЗИРОВАНО)
local TracersFolder = Instance.new("Folder", ScreenGui)
local linePool = {} -- Кэш фреймов для предотвращения лагов на телефоне

RunService.RenderStepped:Connect(function()
    local playersList = Players:GetPlayers()
    local poolIndex = 1
    local camX = Camera.ViewportSize.X / 2
    local camY = Camera.ViewportSize.Y

    for i = 1, #playersList do
        local player = playersList[i]
        if player ~= LocalPlayer and player.Character then
            local hrp = player.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                local vector, onScreen = Camera:WorldToViewportPoint(hrp.Position)
                if onScreen then
                    local line = linePool[poolIndex]
                    if not line then
                        line = Instance.new("Frame")
                        line.BorderSizePixel = 0
                        line.ZIndex = 1
                        line.Parent = TracersFolder
                        linePool[poolIndex] = line
                    end
                    
                    -- Красивый градиентный цвет линии в зависимости от расстояния
                    line.BackgroundColor3 = Color3.fromRGB(0, 210, 255)
                    
                    local startX, startY = camX, camY
                    local endX, endY = vector.X, vector.Y
                    
                    local distance = math.sqrt((endX - startX)^2 + (endY - startY)^2)
                    line.Size = UDim2.new(0, distance, 0, 1.5)
                    line.Position = UDim2.new(0, (startX + endX)/2 - distance/2, 0, (startY + endY)/2)
                    line.Rotation = math.deg(math.atan2(endY - startY, endX - startX))
                    line.Visible = true
                    
                    poolIndex = poolIndex + 1
                end
            end
        end
    end
    
    -- Прячем неиспользуемые линии из кэша
    for i = poolIndex, #linePool do
        linePool[i].Visible = false
    end
end)


-- 3. ЭФФЕКТ: КОСМИЧЕСКОЕ НЕБО И СТИЛЬНОЕ ОСВЕЩЕНИЕ
task.spawn(function()
    for _, obj in ipairs(Lighting:GetChildren()) do
        if obj:IsA("Sky") then obj:Destroy() end
    end
    
    local customSky = Instance.new("Sky", Lighting)
    customSky.SkyboxBk = "rbxassetid://6008304462"
    customSky.SkyboxDn = "rbxassetid://6008304462"
    customSky.SkyboxFt = "rbxassetid://6008304462"
    customSky.SkyboxLf = "rbxassetid://6008304462"
    customSky.SkyboxRt = "rbxassetid://6008304462"
    customSky.SkyboxUp = "rbxassetid://6008304462"
    
    -- Коррекция атмосферы для сочной картинки
    Lighting.TimeOfDay = "00:00:00"
    Lighting.Brightness = 2
    Lighting.OutdoorAmbient = Color3.fromRGB(40, 30, 50)
end)
