-- ============================================
--  RYZEN FE DROPKICK v1.0
--  Универсальный пинок с анимацией
--  Для ROBLOX (любой экзекьютор)
-- ============================================

local player = game.Players.LocalPlayer
local mouse = player:GetMouse()
local gui = Instance.new("ScreenGui")
gui.Name = "RyzenDropkick"
gui.Parent = player:WaitForChild("PlayerGui")
gui.ResetOnSpawn = false

-- ===== ПЕРЕМЕННЫЕ =====
local ggButton = nil
local isLocked = false
local buttonSize = 80
local dragData = {dragging = false, startPos = nil, startMouse = nil}

-- ===== ГЛАВНОЕ МЕНЮ =====
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 300, 0, 200)
mainFrame.Position = UDim2.new(0.5, -150, 0.5, -100)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 30)
mainFrame.BackgroundTransparency = 0.1
mainFrame.BorderSizePixel = 3
mainFrame.BorderColor3 = Color3.fromRGB(255, 50, 50)
mainFrame.Parent = gui

-- Заголовок
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.BackgroundTransparency = 1
title.Text = "🦵 FE DROPKICK"
title.TextColor3 = Color3.fromRGB(255, 50, 50)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

-- Кнопка создания GG
local createBtn = Instance.new("TextButton")
createBtn.Size = UDim2.new(0.8, 0, 0, 45)
createBtn.Position = UDim2.new(0.1, 0, 0.3, 0)
createBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
createBtn.Text = "🔨 СОЗДАТЬ КНОПКУ GG"
createBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
createBtn.TextScaled = true
createBtn.Font = Enum.Font.GothamBold
createBtn.Parent = mainFrame

-- Кнопка удаления GG
local deleteBtn = Instance.new("TextButton")
deleteBtn.Size = UDim2.new(0.8, 0, 0, 35)
deleteBtn.Position = UDim2.new(0.1, 0, 0.55, 0)
deleteBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
deleteBtn.Text = "🗑️ УДАЛИТЬ КНОПКУ GG"
deleteBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
deleteBtn.TextScaled = true
deleteBtn.Font = Enum.Font.GothamBold
deleteBtn.Parent = mainFrame

-- Статус
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 0, 30)
status.Position = UDim2.new(0, 0, 1, -35)
status.BackgroundTransparency = 1
status.Text = "⚡ Готов"
status.TextColor3 = Color3.fromRGB(100, 255, 100)
status.TextScaled = true
status.Font = Enum.Font.Gotham
status.Parent = mainFrame

-- ===== КНОПКА ЗАКРЫТИЯ =====
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 35, 0, 30)
closeBtn.Position = UDim2.new(1, -40, 0, 2)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextScaled = true
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = mainFrame

local showBtn = Instance.new("TextButton")
showBtn.Size = UDim2.new(0, 60, 0, 40)
showBtn.Position = UDim2.new(1, -70, 0, 10)
showBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
showBtn.Text = "🦵"
showBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
showBtn.TextScaled = true
showBtn.Font = Enum.Font.GothamBold
showBtn.Visible = false
showBtn.Parent = gui

closeBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
    showBtn.Visible = true
end)

showBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = true
    showBtn.Visible = false
end)

-- ===== ФУНКЦИЯ ПИНКА (FE) =====
local function dropkick(target)
    if not target or not target.Character then return end
    
    local character = target.Character
    local humanoid = character:FindFirstChild("Humanoid")
    local rootPart = character:FindFirstChild("HumanoidRootPart")
    
    if not humanoid or not rootPart then return end
    
    -- Создаём анимацию пинка
    local animationTrack = nil
    if player.Character and player.Character:FindFirstChild("Humanoid") then
        local animator = player.Character.Humanoid:FindFirstChild("Animator")
        if animator then
            local animation = Instance.new("Animation")
            animation.AnimationId = "rbxassetid://5077709789" -- Анимация удара ногой
            animationTrack = animator:LoadAnimation(animation)
            if animationTrack then
                animationTrack:Play()
            end
        end
    end
    
    -- Создаём удар (для всех игроков)
    local velocity = (rootPart.Position - (player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character.HumanoidRootPart.Position or Vector3.new(0, 0, 0))).Unit * 150
    velocity = velocity + Vector3.new(0, 80, 0)
    
    -- Заставляем лететь
    rootPart.Velocity = velocity
    humanoid.PlatformStand = true
    
    -- Создаём эффект (для всех визуально)
    local effect = Instance.new("Part")
    effect.Size = Vector3.new(1, 1, 1)
    effect.BrickColor = BrickColor.new("Bright red")
    effect.Anchored = true
    effect.CanCollide = false
    effect.Position = rootPart.Position + Vector3.new(0, 2, 0)
    effect.Name = "KickEffect"
    effect.Parent = workspace
    
    -- Удаляем эффект через 2 секунды
    game:GetService("Debris"):AddItem(effect, 2)
    
    -- Возвращаем управление через 5 секунд
    task.wait(5)
    if humanoid then
        humanoid.PlatformStand = false
        if animationTrack then
            animationTrack:Stop()
        end
    end
end

-- ===== СОЗДАНИЕ КНОПКИ GG =====
local function createGGButton()
    if ggButton then
        ggButton:Destroy()
        ggButton = nil
    end
    
    ggButton = Instance.new("TextButton")
    ggButton.Size = UDim2.new(0, buttonSize, 0, buttonSize)
    ggButton.Position = UDim2.new(0.5, -buttonSize/2, 0.5, -buttonSize/2)
    ggButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    ggButton.Text = "GG"
    ggButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    ggButton.TextScaled = true
    ggButton.Font = Enum.Font.GothamBold
    ggButton.Parent = gui
    
    -- Круглая кнопка
    ggButton.BackgroundTransparency = 0.2
    ggButton.BorderSizePixel = 3
    ggButton.BorderColor3 = Color3.fromRGB(255, 200, 0)
    
    -- БЛОКИРОВКА КНОПКИ
    local lockBtn = Instance.new("TextButton")
    lockBtn.Size = UDim2.new(0, 25, 0, 25)
    lockBtn.Position = UDim2.new(1, -30, 0, 2)
    lockBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
    lockBtn.Text = "🔒"
    lockBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    lockBtn.TextScaled = true
    lockBtn.Font = Enum.Font.GothamBold
    lockBtn.Parent = ggButton
    
    lockBtn.MouseButton1Click:Connect(function()
        isLocked = not isLocked
        if isLocked then
            lockBtn.Text = "🔓"
            lockBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
            status.Text = "🔓 Кнопка разблокирована"
        else
            lockBtn.Text = "🔒"
            lockBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
            status.Text = "🔒 Кнопка заблокирована"
        end
    end)
    
    -- УВЕЛИЧЕНИЕ КНОПКИ
    local incBtn = Instance.new("TextButton")
    incBtn.Size = UDim2.new(0, 20, 0, 20)
    incBtn.Position = UDim2.new(0, 2, 0, 2)
    incBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
    incBtn.Text = "+"
    incBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    incBtn.TextScaled = true
    incBtn.Font = Enum.Font.GothamBold
    incBtn.Parent = ggButton
    
    incBtn.MouseButton1Click:Connect(function()
        if buttonSize < 300 then
            buttonSize = buttonSize + 10
            ggButton.Size = UDim2.new(0, buttonSize, 0, buttonSize)
            ggButton.Position = UDim2.new(0.5, -buttonSize/2, 0.5, -buttonSize/2)
            status.Text = "📏 Размер: " .. buttonSize
        end
    end)
    
    -- УМЕНЬШЕНИЕ КНОПКИ
    local decBtn = Instance.new("TextButton")
    decBtn.Size = UDim2.new(0, 20, 0, 20)
    decBtn.Position = UDim2.new(0, 2, 0, 25)
    decBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    decBtn.Text = "-"
    decBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    decBtn.TextScaled = true
    decBtn.Font = Enum.Font.GothamBold
    decBtn.Parent = ggButton
    
    decBtn.MouseButton1Click:Connect(function()
        if buttonSize > 40 then
            buttonSize = buttonSize - 10
            ggButton.Size = UDim2.new(0, buttonSize, 0, buttonSize)
            ggButton.Position = UDim2.new(0.5, -buttonSize/2, 0.5, -buttonSize/2)
            status.Text = "📏 Размер: " .. buttonSize
        end
    end)
    
    -- ПЕРЕТАСКИВАНИЕ КНОПКИ
    local function startDrag(input)
        if isLocked then return end
        dragData.dragging = true
        dragData.startMouse = Vector2.new(input.Position.X, input.Position.Y)
        dragData.startPos = ggButton.Position
    end
    
    local function endDrag()
        dragData.dragging = false
    end
    
    local function updateDrag(input)
        if not dragData.dragging or isLocked then return end
        local delta = Vector2.new(input.Position.X, input.Position.Y) - dragData.startMouse
        local newPos = UDim2.new(
            dragData.startPos.X.Scale,
            dragData.startPos.X.Offset + delta.X,
            dragData.startPos.Y.Scale,
            dragData.startPos.Y.Offset + delta.Y
        )
        ggButton.Position = newPos
    end
    
    ggButton.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            startDrag(input)
        end
    end)
    
    ggButton.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            endDrag()
        end
    end)
    
    ggButton.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            updateDrag(input)
        end
    end)
    
    -- ОСНОВНАЯ ФУНКЦИЯ ПИНКА
    ggButton.MouseButton1Click:Connect(function()
        if isLocked then 
            status.Text = "⛔ Кнопка заблокирована!"
            return 
        end
        
        -- Проверяем, в кого смотрит игрок
        local target = nil
        local ray = Ray.new(
            player.Character.HumanoidRootPart.Position,
            mouse.Hit.LookVector * 50
        )
        
        local hit, position = workspace:FindPartOnRay(ray, player.Character)
        if hit and hit.Parent and hit.Parent:FindFirstChild("Humanoid") then
            local humanoid = hit.Parent:FindFirstChild("Humanoid")
            if humanoid then
                target = hit.Parent
            end
        end
        
        if target then
            status.Text = "🦵 ПИНОК! " .. target.Name
            dropkick(target)
        else
            status.Text = "❌ Никого нет рядом"
        end
    end)
    
    status.Text = "✅ Кнопка GG создана!"
end

-- ===== НАЗНАЧЕНИЕ КНОПОК МЕНЮ =====
createBtn.MouseButton1Click:Connect(createGGButton)

deleteBtn.MouseButton1Click:Connect(function()
    if ggButton then
        ggButton:Destroy()
        ggButton = nil
        status.Text = "🗑️ Кнопка GG удалена"
    else
        status.Text = "❌ Кнопка GG не найдена"
    end
end)

-- Перетаскивание главного меню
local dragMain = false
mainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragMain = true
    end
end)
mainFrame.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragMain = false
    end
end)
mainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement and dragMain then
        mainFrame.Position = UDim2.new(mainFrame.Position.X.Scale, mainFrame.Position.X.Offset + input.Delta.X, mainFrame.Position.Y.Scale, mainFrame.Position.Y.Offset + input.Delta.Y)
    end
end)

print("🦵 Ryzen FE Dropkick загружен!")
print("📌 Создай кнопку GG и давай пинки всем!")
