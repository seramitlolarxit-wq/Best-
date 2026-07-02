-- Создаем основу интерфейса (ScreenGui)
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local LeftPanel = Instance.new("Frame")
local RightPanel = Instance.new("Frame")
local UIListLayout = Instance.new("UIListLayout")

ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ResetOnSpawn = false

-- Главное окно
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.2, 0, 0.2, 0)
MainFrame.Size = UDim2.new(0, 520, 0, 380)
MainFrame.Active = true
MainFrame.Draggable = true 

-- КРЕСТИК ДЛЯ СВЕРТЫВАНИЯ
local CloseIcon = Instance.new("TextButton")
CloseIcon.Name = "MinimizeButton"
CloseIcon.Parent = MainFrame
CloseIcon.BackgroundTransparency = 1
CloseIcon.Position = UDim2.new(1, -30, 0, 5)
CloseIcon.Size = UDim2.new(0, 25, 0, 25)
CloseIcon.Font = Enum.Font.SourceSansBold
CloseIcon.Text = "X"
CloseIcon.TextColor3 = Color3.fromRGB(200, 60, 60)
CloseIcon.TextSize = 20
CloseIcon.ZIndex = 10

-- КНОПКА-КРУГ ДЛЯ РАЗВЕРТЫВАНИЯ
local OpenCircle = Instance.new("TextButton")
OpenCircle.Name = "OpenCircle"
OpenCircle.Parent = ScreenGui
OpenCircle.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
OpenCircle.BackgroundTransparency = 0.4
OpenCircle.Position = UDim2.new(0.05, 0, 0.1, 0)
OpenCircle.Size = UDim2.new(0, 50, 0, 50)
OpenCircle.Text = "⭐"
OpenCircle.TextColor3 = Color3.fromRGB(255, 255, 255)
OpenCircle.TextSize = 24
OpenCircle.Visible = false
OpenCircle.Active = true
OpenCircle.Draggable = true

local UICornerCircle = Instance.new("UICorner")
UICornerCircle.CornerRadius = UDim.new(1, 0)
UICornerCircle.Parent = OpenCircle

CloseIcon.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    OpenCircle.Visible = true
end)

OpenCircle.MouseButton1Click:Connect(function()
    MainFrame.Visible = true
    OpenCircle.Visible = false
end)

-- Левая панель
LeftPanel.Name = "LeftPanel"
LeftPanel.Parent = MainFrame
LeftPanel.BackgroundColor3 = Color3.fromRGB(23, 23, 26)
LeftPanel.BorderSizePixel = 0
LeftPanel.Size = UDim2.new(0, 140, 1, 0)

UIListLayout.Parent = LeftPanel
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 5)

-- Правая панель
RightPanel.Name = "RightPanel"
RightPanel.Parent = MainFrame
RightPanel.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
RightPanel.BorderSizePixel = 0
RightPanel.Position = UDim2.new(0, 140, 0, 0)
RightPanel.Size = UDim2.new(1, -140, 1, 0)

-- Глобальные настройки
local Options = {
    EspColor = Color3.fromRGB(255, 0, 0),
    EspBoxEnabled = false,
    EspNamesEnabled = false,
    EspInfiniteRange = false,
    FovCircleEnabled = false,
    FovRadius = 120,
    AimbotEnabled = false,
    AimSmoothness = 0.15,
    Mm2EspEnabled = false,
    Mm2Autofarm = false,
    Mm2GunEsp = false,
    Mm2AutoPickup = false,
    FlingMurderer = false,
    FlingSheriff = false,
    NoclipEnabled = false,
    AntiKickEnabled = true,
    BabftFarm = false
}

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local Pages = {}

local function CreatePage(name)
    local Page = Instance.new("Frame")
    Page.Name = name .. "Page"
    Page.Parent = RightPanel
    Page.BackgroundTransparency = 1
    Page.Size = UDim2.new(1, 0, 1, 0)
    Page.Visible = false
    
    local PageList = Instance.new("UIListLayout")
    PageList.Parent = Page
    PageList.SortOrder = Enum.SortOrder.LayoutOrder
    PageList.Padding = UDim.new(0, 10)
    
    local Padding = Instance.new("UIPadding")
    Padding.Parent = Page
    Padding.PaddingTop = UDim.new(0, 15)
    Padding.PaddingLeft = UDim.new(0, 15)
    
    Pages[name] = Page
    return Page
end

local function CreateTab(name, displayName, order)
    local TabButton = Instance.new("TextButton")
    TabButton.Name = name .. "Tab"
    TabButton.Parent = LeftPanel
    TabButton.BackgroundColor3 = Color3.fromRGB(23, 23, 26)
    TabButton.BorderSizePixel = 0
    TabButton.Size = UDim2.new(1, 0, 0, 40)
    TabButton.Font = Enum.Font.SourceSansBold
    TabButton.Text = displayName
    TabButton.TextColor3 = Color3.fromRGB(200, 200, 200)
    TabButton.TextSize = 13
    TabButton.LayoutOrder = order

    TabButton.MouseButton1Click:Connect(function()
        for _, page in pairs(Pages) do page.Visible = false end
        for _, btn in pairs(LeftPanel:GetChildren()) do
            if btn:IsA("TextButton") then
                btn.BackgroundColor3 = Color3.fromRGB(23, 23, 26)
                btn.TextColor3 = Color3.fromRGB(200, 200, 200)
            end
        end
        Pages[name].Visible = true
        TabButton.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
        TabButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    end)
end

local function CreateToggle(parent, text, default, callback)
    local Button = Instance.new("TextButton")
    Button.Parent = parent
    Button.Size = UDim2.new(0, 220, 0, 35)
    Button.Font = Enum.Font.SourceSans
    Button.TextSize = 16
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    
    local state = default
    local function updateVisual()
        if state then
            Button.Text = text .. " [ВКЛ]"
            Button.BackgroundColor3 = Color3.fromRGB(46, 117, 89)
        else
            Button.Text = text .. " [ВЫКЛ]"
            Button.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
        end
    end
    
    Button.MouseButton1Click:Connect(function()
        state = not state
        updateVisual()
        callback(state)
    end)
    
    updateVisual()
    return Button
end

local HumanPage = CreatePage("Human")
local SpeedPage = CreatePage("Speed")
local MM2Page = CreatePage("MM2")
local BABFTPage = CreatePage("BABFT")
local SettingsPage = CreatePage("Settings")

CreateTab("Human", "👤 Человек", 1)
CreateTab("Speed", "⚡ Speed", 2)
CreateTab("MM2", "🔪 Мардер Мистери", 3)
CreateTab("BABFT", "⛵ Построй Корабль", 4)
CreateTab("Settings", "⚙️ Настройки", 5)

Pages["Human"].Visible = true

------------------------------------------------------------------------
-- АВТОФАРМ BABFT С ОПТИМАЛЬНОЙ СКОРОСТЬЮ
------------------------------------------------------------------------
task.spawn(function()
    while true do
        if Options.BabftFarm and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = LocalPlayer.Character.HumanoidRootPart
            Options.NoclipEnabled = true
            
            -- Полет через ворота стадий на умеренной безопасной скорости 160
            for i = 1, 10 do
                if not Options.BabftFarm then break end
                local stage = workspace:FindFirstChild("BoatStages") and workspace.BoatStages:FindFirstChild("NormalStages") and workspace.BoatStages.NormalStages:FindFirstChild("CaveStage" .. i)
                if stage and stage:FindFirstChild("DarknessPart") then
                    local targetPos = stage.DarknessPart.Position + Vector3.new(0, 80, 0)
                    while (hrp.Position - targetPos).Magnitude > 25 and Options.BabftFarm do
                        hrp.Velocity = (targetPos - hrp.Position).Unit * 160 -- Скорость снижена для стабильности
                        hrp.CFrame = CFrame.new(hrp.Position, targetPos)
                        task.wait()
                    end
                end
            end
            
            -- Последняя стадия: пикируем вниз прямо к сундуку
            local theEnd = workspace:FindFirstChild("BoatStages") and workspace.BoatStages:FindFirstChild("NormalStages") and workspace.BoatStages.NormalStages:FindFirstChild("TheEnd")
            local chest = theEnd and theEnd:FindFirstChild("GoldenChest") and theEnd.GoldenChest:FindFirstChild("ToTouch")
            
            if chest and Options.BabftFarm then
                while (hrp.Position - chest.Position).Magnitude > 5 and Options.BabftFarm do
                    hrp.Velocity = (chest.Position - hrp.Position).Unit * 120 -- Аккуратный спуск к сундуку
                    hrp.CFrame = CFrame.new(hrp.Position, chest.Position)
                    task.wait()
                end
                task.wait(5) -- Ожидаем респавн после взятия золота
            end
        end
        task.wait(1)
    end
end)

------------------------------------------------------------------------
-- СИСТЕМА КОПИРОВАНИЯ ИЗ ТВОИХ СОБСТВЕННЫХ БЛОКОВ
------------------------------------------------------------------------
local targetPlayerIndex = 1
local CopySelectBtn = Instance.new("TextButton")
CopySelectBtn.Parent = BABFTPage
CopySelectBtn.Size = UDim2.new(0, 220, 0, 35)
CopySelectBtn.BackgroundColor3 = Color3.fromRGB(55, 75, 110)
CopySelectBtn.Font = Enum.Font.SourceSansBold
CopySelectBtn.Text = "Выбрать игрока: [Кликни]"
CopySelectBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CopySelectBtn.TextSize = 14

local function GetAvailablePlayers()
    local list = {}
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Team then table.insert(list, p) end
    end
    return list
end

CopySelectBtn.MouseButton1Click:Connect(function()
    local plrs = GetAvailablePlayers()
    if #plrs == 0 then
        CopySelectBtn.Text = "Игроков не нашли"
        return
    end
    targetPlayerIndex = targetPlayerIndex + 1
    if targetPlayerIndex > #plrs then targetPlayerIndex = 1 end
    CopySelectBtn.Text = "Игрок: " .. plrs[targetPlayerIndex].Name
end)

local CopyExecuteBtn = Instance.new("TextButton")
CopyExecuteBtn.Parent = BABFTPage
CopyExecuteBtn.Size = UDim2.new(0, 220, 0, 35)
CopyExecuteBtn.BackgroundColor3 = Color3.fromRGB(46, 117, 89)
CopyExecuteBtn.Font = Enum.Font.SourceSansBold
CopyExecuteBtn.Text = "Построить копию из своих блоков"
CopyExecuteBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CopyExecuteBtn.TextSize = 14

CopyExecuteBtn.MouseButton1Click:Connect(function()
    local plrs = GetAvailablePlayers()
    local targetPlr = plrs[targetPlayerIndex]
    
    local myPlot = workspace:FindFirstChild("Plots") and workspace.Plots:FindFirstChild(LocalPlayer.Team.Name)
    local targetPlot = targetPlr and workspace:FindFirstChild("Plots") and workspace.Plots:FindFirstChild(targetPlr.Team.Name)
    
    if targetPlot and myPlot then
        CopyExecuteBtn.Text = "Строительство..."
        local offset = myPlot.OriginPoint.Position - targetPlot.OriginPoint.Position
        
        for _, block in pairs(targetPlot:GetChildren()) do
            if block:IsA("BasePart") and block.Name ~= "OriginPoint" and block.Name ~= "Frame" then
                local targetCFrame = block.CFrame + offset
                pcall(function()
                    workspace.ItemSpawn:InvokeServer(block.Name, targetCFrame, 0, nil, false)
                end)
                task.wait(0.02)
            end
        end
        CopyExecuteBtn.Text = "Готово!"
        task.wait(2)
        CopyExecuteBtn.Text = "Построить копию из своих блоков"
    else
        CopyExecuteBtn.Text = "Ошибка: выбери цель"
    end
end)

CreateToggle(BABFTPage, "Автофарм 105 Золота (Полет по воротам)", false, function(state) Options.BabftFarm = state end)

------------------------------------------------------------------------
-- ЛОГИКА МАРДЕР МИСТЕРИ (ФЛИНГ ТАРАН И МГНОВЕННЫЙ ВОЗВРАТ)
------------------------------------------------------------------------
local function GetMM2Role(player)
    if not player then return nil end
    local backpack = player:FindFirstChild("Backpack")
    local char = player.Character
    if (backpack and backpack:FindFirstChild("Knife")) or (char and char:FindFirstChild("Knife")) then return "Murderer"
    elseif (backpack and backpack:FindFirstChild("Gun")) or (char and char:FindFirstChild("Gun")) then return "Sheriff" end
    return "Innocent"
end

task.spawn(function()
    while true do
        if (Options.FlingMurderer or Options.FlingSheriff) and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = LocalPlayer.Character.HumanoidRootPart
            
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    local role = GetMM2Role(player)
                    local targetHrp = player.Character.HumanoidRootPart
                    
                    if (Options.FlingMurderer and role == "Murderer") or (Options.FlingSheriff and role == "Sheriff") then
                        local oldCFrame = hrp.CFrame
                        local oldNoclip = Options.NoclipEnabled
                        
                        Options.NoclipEnabled = true
                        hrp.CFrame = targetHrp.CFrame + Vector3.new(0, 0.2, 0)
                        task.wait(0.04)
                        Options.NoclipEnabled = false 
                        
                        for i = 1, 15 do
                            if targetHrp and hrp then
                                hrp.AssemblyLinearVelocity = Vector3.new(99999, 99999, 99999)
                                hrp.CFrame = targetHrp.CFrame * CFrame.new(0, 0, 0.1)
                                task.wait(0.01)
                            end
                        end
                        
                        if hrp then
                            hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                            hrp.CFrame = oldCFrame
                        end
                        Options.NoclipEnabled = oldNoclip
                        Options.FlingMurderer = false
                        Options.FlingSheriff = false
                        break
                    end
                end
            end
        end
        task.wait(0.2)
    end
end)

CreateToggle(MM2Page, "Флинг Убийцы (Выбить Мардера)", false, function(state) Options.FlingMurderer = state end)
CreateToggle(MM2Page, "Флинг Шерифа (Выбить Шерифа)", false, function(state) Options.FlingSheriff = state end)

------------------------------------------------------------------------
-- ДОПОЛНИТЕЛЬНЫЕ СИСТЕМЫ И NOCLIP
------------------------------------------------------------------------
game:GetService("RunService").Stepped:Connect(function()
    if Options.NoclipEnabled and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end
end)

CreateToggle(SpeedPage, "Включить Ноклип (Сквозь стены)", false, function(state) Options.NoclipEnabled = state end)
CreateToggle(HumanPage, "ESP Боксы игроков", false, function(state) Options.EspBoxEnabled = state end)
CreateToggle(SettingsPage, "Анти-Кик защита", true, function(state) Options.AntiKickEnabled = state end)

local CloseButton = Instance.new("TextButton")
CloseButton.Parent = SettingsPage
CloseButton.Size = UDim2.new(0, 220, 0, 35)
CloseButton.BackgroundColor3 = Color3.fromRGB(120, 40, 40)
CloseButton.Text = "Удалить чит полностью"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.Font = Enum.Font.SourceSansBold
CloseButton.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)
