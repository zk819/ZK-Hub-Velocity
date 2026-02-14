-- ============================================
-- ZK HUB VELOCITY v3.0
-- Design ORIGINAL - CORRIGIDO
-- ============================================

-- Serviços
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

-- ========== CORES DO SEU DESIGN ==========
local Colors = {
    Background = Color3.fromRGB(10, 26, 47),      -- #0A1A2F
    Surface = Color3.fromRGB(17, 34, 64),        -- #112240
    Primary = Color3.fromRGB(0, 168, 255),       -- #00A8FF
    Secondary = Color3.fromRGB(0, 119, 255),     -- #0077FF
    Success = Color3.fromRGB(0, 200, 83),        -- #00C853
    Inactive = Color3.fromRGB(58, 74, 107),      -- #3A4A6B
    Text = Color3.fromRGB(255, 255, 255),
    TextDim = Color3.fromRGB(160, 184, 217),     -- #A0B8D9
    Border = Color3.fromRGB(30, 58, 95),         -- #1E3A5F
    Danger = Color3.fromRGB(211, 47, 47)         -- #D32F2F
}

-- ========== CONFIGURAÇÕES ==========
local Config = {
    SpeedEnabled = false,
    SpeedValue = 250,
    JumpEnabled = false,
    JumpValue = 350,
    Notifications = true
}

-- ========== VARIÁVEIS ==========
local UI = nil
local playerGui = LocalPlayer:WaitForChild("PlayerGui")
local originalSpeed = 16
local originalJump = 50

-- ========== NOTIFICAÇÃO ==========
local function Notify(msg)
    if Config.Notifications then
        pcall(function()
            game:GetService("StarterGui"):SetCore("SendNotification", {
                Title = "ZK HUB VELOCITY",
                Text = msg,
                Duration = 1.5
            })
        end)
    end
end

-- ========== APLICAR CONFIGURAÇÕES ==========
local function ApplyConfig()
    local char = LocalPlayer.Character
    if not char then return end
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end
    
    if Config.SpeedEnabled then
        humanoid.WalkSpeed = Config.SpeedValue
    else
        humanoid.WalkSpeed = originalSpeed
    end
    
    if Config.JumpEnabled then
        humanoid.JumpPower = Config.JumpValue
    else
        humanoid.JumpPower = originalJump
    end
    
    Notify("✅ Configurações aplicadas!")
end

-- ========== HUB - DESIGN ORIGINAL ==========
local function CreateUI()
    pcall(function()
        local old = playerGui:FindFirstChild("ZkHubVelocity")
        if old then old:Destroy() end
    end)
    
    UI = Instance.new("ScreenGui")
    UI.Name = "ZkHubVelocity"
    UI.Parent = playerGui
    UI.ResetOnSpawn = false
    UI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    UI.DisplayOrder = 1000
    
    -- ===== HEADER MINIMALISTA (zk hub + x) =====
    local headerButton = Instance.new("TextButton", UI)
    headerButton.Name = "HeaderButton"
    headerButton.Size = UDim2.new(0, 120, 0, 30)
    headerButton.Position = UDim2.new(0, 10, 0, 10)
    headerButton.BackgroundColor3 = Colors.Surface
    headerButton.Text = "  zk hub          +  x"
    headerButton.TextColor3 = Colors.Text
    headerButton.TextSize = 14
    headerButton.Font = Enum.Font.GothamBold
    headerButton.BorderSizePixel = 0
    headerButton.AutoButtonColor = false
    headerButton.Visible = true
    headerButton.TextXAlignment = Enum.TextXAlignment.Left
    
    local headerCorner = Instance.new("UICorner", headerButton)
    headerCorner.CornerRadius = UDim.new(0, 6)
    
    local headerStroke = Instance.new("UIStroke", headerButton)
    headerStroke.Color = Colors.Border
    headerStroke.Thickness = 1
    
    -- ===== FRAME PRINCIPAL =====
    local mainFrame = Instance.new("Frame", UI)
    mainFrame.Name = "MainFrame"
    mainFrame.Size = UDim2.new(0, 480, 0, 500)
    mainFrame.Position = UDim2.new(0.5, -240, 0.5, -250)
    mainFrame.BackgroundColor3 = Colors.Background
    mainFrame.Active = true
    mainFrame.Draggable = true
    mainFrame.Visible = false
    
    local frameCorner = Instance.new("UICorner", mainFrame)
    frameCorner.CornerRadius = UDim.new(0, 20)
    
    -- Sombra suave
    local frameStroke = Instance.new("UIStroke", mainFrame)
    frameStroke.Color = Colors.Border
    frameStroke.Thickness = 1
    frameStroke.Transparency = 0.7
    
    -- ===== CABEÇALHO =====
    local header = Instance.new("Frame", mainFrame)
    header.Size = UDim2.new(1, 0, 0, 80)
    header.BackgroundColor3 = Colors.Surface
    header.BorderSizePixel = 0
    
    local headerCorner2 = Instance.new("UICorner", header)
    headerCorner2.CornerRadius = UDim.new(0, 20)
    
    -- Título principal
    local title = Instance.new("TextLabel", header)
    title.Size = UDim2.new(1, -20, 0.6, 0)
    title.Position = UDim2.new(0, 15, 0, 5)
    title.BackgroundTransparency = 1
    title.Text = "💨 ZK HUB VELOCITY v3.0"
    title.TextColor3 = Colors.Text
    title.TextSize = 26
    title.Font = Enum.Font.GothamBlack
    title.TextXAlignment = Enum.TextXAlignment.Left
    
    -- Nome do jogador
    local playerName = Instance.new("TextLabel", header)
    playerName.Size = UDim2.new(1, -20, 0.4, 0)
    playerName.Position = UDim2.new(0, 15, 0, 45)
    playerName.BackgroundTransparency = 1
    playerName.Text = "Jogador: " .. LocalPlayer.Name
    playerName.TextColor3 = Colors.TextDim
    playerName.TextSize = 18
    playerName.Font = Enum.Font.Gotham
    playerName.TextXAlignment = Enum.TextXAlignment.Left
    
    -- ===== BOTÃO FECHAR (X) =====
    local closeBtn = Instance.new("TextButton", header)
    closeBtn.Size = UDim2.new(0, 40, 0, 40)
    closeBtn.Position = UDim2.new(1, -50, 0.5, -20)
    closeBtn.BackgroundColor3 = Colors.Danger
    closeBtn.Text = "✕"
    closeBtn.TextColor3 = Colors.Text
    closeBtn.TextSize = 24
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.BorderSizePixel = 0
    closeBtn.AutoButtonColor = false
    
    local closeCorner = Instance.new("UICorner", closeBtn)
    closeCorner.CornerRadius = UDim.new(1, 0)
    
    -- ===== ÁREA DE CONTEÚDO =====
    local contentFrame = Instance.new("ScrollingFrame", mainFrame)
    contentFrame.Size = UDim2.new(1, -30, 1, -150)
    contentFrame.Position = UDim2.new(0, 15, 0, 95)
    contentFrame.BackgroundTransparency = 1
    contentFrame.ScrollBarThickness = 4
    contentFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    contentFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    
    -- ===== FUNÇÕES AUXILIARES =====
    local function createToggle(parent, y, text, var, default)
        Config[var] = default
        
        local frame = Instance.new("Frame", parent)
        frame.Size = UDim2.new(1, 0, 0, 50)
        frame.Position = UDim2.new(0, 0, 0, y)
        frame.BackgroundTransparency = 1
        frame.Name = "ToggleFrame_" .. var
        
        local lbl = Instance.new("TextLabel", frame)
        lbl.Text = text
        lbl.Size = UDim2.new(0.7, 0, 1, 0)
        lbl.Position = UDim2.new(0, 0, 0, 0)
        lbl.BackgroundTransparency = 1
        lbl.TextColor3 = Colors.Text
        lbl.TextSize = 18
        lbl.Font = Enum.Font.GothamBold
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        
        local btn = Instance.new("TextButton", frame)
        btn.Size = UDim2.new(0, 70, 0, 35)
        btn.Position = UDim2.new(1, -70, 0.5, -17.5)
        btn.BackgroundColor3 = Config[var] and Colors.Success or Colors.Inactive
        btn.Text = Config[var] and "ON" or "OFF"
        btn.TextColor3 = Colors.Text
        btn.TextSize = 18
        btn.Font = Enum.Font.GothamBold
        btn.BorderSizePixel = 0
        btn.AutoButtonColor = false
        btn.Name = "ToggleBtn_" .. var
        
        local btnCorner = Instance.new("UICorner", btn)
        btnCorner.CornerRadius = UDim.new(0, 10)
        
        btn.MouseButton1Click:Connect(function()
            Config[var] = not Config[var]
            btn.BackgroundColor3 = Config[var] and Colors.Success or Colors.Inactive
            btn.Text = Config[var] and "ON" or "OFF"
        end)
        
        -- Suporte para touch
        if UserInputService.TouchEnabled then
            btn.TouchTap:Connect(function()
                Config[var] = not Config[var]
                btn.BackgroundColor3 = Config[var] and Colors.Success or Colors.Inactive
                btn.Text = Config[var] and "ON" or "OFF"
            end)
        end
        
        return 55
    end
    
    local function createSlider(parent, y, text, var, min, max, default, suffix)
        Config[var] = default
        
        local frame = Instance.new("Frame", parent)
        frame.Size = UDim2.new(1, 0, 0, 80)
        frame.Position = UDim2.new(0, 0, 0, y)
        frame.BackgroundTransparency = 1
        frame.Name = "SliderFrame_" .. var
        
        -- Título
        local lbl = Instance.new("TextLabel", frame)
        lbl.Text = text
        lbl.Size = UDim2.new(1, 0, 0, 25)
        lbl.Position = UDim2.new(0, 0, 0, 0)
        lbl.BackgroundTransparency = 1
        lbl.TextColor3 = Colors.Text
        lbl.TextSize = 18
        lbl.Font = Enum.Font.GothamBold
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        
        -- Valor atual
        local valLbl = Instance.new("TextLabel", frame)
        valLbl.Size = UDim2.new(1, 0, 0, 25)
        valLbl.Position = UDim2.new(0, 0, 0, 0)
        valLbl.BackgroundTransparency = 1
        valLbl.Text = "Valor atual: " .. tostring(default)
        valLbl.TextColor3 = Colors.Primary
        valLbl.TextSize = 16
        valLbl.Font = Enum.Font.GothamBold
        valLbl.TextXAlignment = Enum.TextXAlignment.Right
        
        -- Fundo do slider
        local bg = Instance.new("Frame", frame)
        bg.Size = UDim2.new(1, 0, 0, 15)
        bg.Position = UDim2.new(0, 0, 0, 30)
        bg.BackgroundColor3 = Colors.Inactive
        bg.BorderSizePixel = 0
        
        local bgCorner = Instance.new("UICorner", bg)
        bgCorner.CornerRadius = UDim.new(0, 10)
        
        -- Preenchimento do slider
        local fill = Instance.new("Frame", bg)
        fill.Size = UDim2.new((default-min)/(max-min), 0, 1, 0)
        fill.BackgroundColor3 = Colors.Primary
        fill.BorderSizePixel = 0
        
        local fillCorner = Instance.new("UICorner", fill)
        fillCorner.CornerRadius = UDim.new(0, 10)
        
        -- Botão invisível do slider
        local sliderBtn = Instance.new("TextButton", bg)
        sliderBtn.Size = UDim2.new(1, 0, 1, 0)
        sliderBtn.BackgroundTransparency = 1
        sliderBtn.Text = ""
        sliderBtn.Name = "SliderBtn_" .. var
        
        -- Marcadores (10, 250, 500)
        local markerFrame = Instance.new("Frame", frame)
        markerFrame.Size = UDim2.new(1, 0, 0, 20)
        markerFrame.Position = UDim2.new(0, 0, 0, 50)
        markerFrame.BackgroundTransparency = 1
        
        local minLbl = Instance.new("TextLabel", markerFrame)
        minLbl.Size = UDim2.new(0, 40, 1, 0)
        minLbl.Position = UDim2.new(0, 0, 0, 0)
        minLbl.BackgroundTransparency = 1
        minLbl.Text = tostring(min)
        minLbl.TextColor3 = Colors.TextDim
        minLbl.TextSize = 14
        minLbl.Font = Enum.Font.Gotham
        minLbl.TextXAlignment = Enum.TextXAlignment.Left
        
        local midLbl = Instance.new("TextLabel", markerFrame)
        midLbl.Size = UDim2.new(0, 40, 1, 0)
        midLbl.Position = UDim2.new(0.5, -20, 0, 0)
        midLbl.BackgroundTransparency = 1
        midLbl.Text = tostring(math.floor((min+max)/2))
        midLbl.TextColor3 = Colors.TextDim
        midLbl.TextSize = 14
        midLbl.Font = Enum.Font.Gotham
        
        local maxLbl = Instance.new("TextLabel", markerFrame)
        maxLbl.Size = UDim2.new(0, 40, 1, 0)
        maxLbl.Position = UDim2.new(1, -40, 0, 0)
        maxLbl.BackgroundTransparency = 1
        maxLbl.Text = tostring(max)
        maxLbl.TextColor3 = Colors.TextDim
        maxLbl.TextSize = 14
        maxLbl.Font = Enum.Font.Gotham
        maxLbl.TextXAlignment = Enum.TextXAlignment.Right
        
        -- Lógica do slider
        local dragging = false
        local function update(input)
            local pos = input.Position
            local absPos = bg.AbsolutePosition
            local absSize = bg.AbsoluteSize.X
            local rel = math.clamp(pos.X - absPos.X, 0, absSize)
            local percent = rel / absSize
            local value = math.floor(min + (max - min) * percent)
            Config[var] = value
            valLbl.Text = "Valor atual: " .. tostring(value)
            fill.Size = UDim2.new(percent, 0, 1, 0)
        end
        
        sliderBtn.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                update(input)
            end
        end)
        
        sliderBtn.InputChanged:Connect(function(input)
            if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                update(input)
            end
        end)
        
        sliderBtn.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = false
            end
        end)
        
        return 85
    end
    
    -- ===== CONTEÚDO DO HUB =====
    local y = 0
    
    -- Título SUPER PULO (negrito)
    local superPuloTitle = Instance.new("TextLabel", contentFrame)
    superPuloTitle.Size = UDim2.new(1, 0, 0, 40)
    superPuloTitle.Position = UDim2.new(0, 0, 0, y)
    superPuloTitle.BackgroundTransparency = 1
    superPuloTitle.Text = "🦘 SUPER PULO"
    superPuloTitle.TextColor3 = Colors.Text
    superPuloTitle.TextSize = 24
    superPuloTitle.Font = Enum.Font.GothamBlack
    superPuloTitle.TextXAlignment = Enum.TextXAlignment.Left
    y = y + 45
    
    -- Toggle do Super Pulo
    y = y + createToggle(contentFrame, y, "Ativar Super Pulo", "JumpEnabled", false)
    
    -- Slider do Super Pulo
    y = y + createSlider(contentFrame, y, "Força do Pulo", "JumpValue", 10, 500, 350, "")
    y = y + 15
    
    -- Linha separadora
    local line1 = Instance.new("Frame", contentFrame)
    line1.Size = UDim2.new(1, 0, 0, 2)
    line1.Position = UDim2.new(0, 0, 0, y)
    line1.BackgroundColor3 = Colors.Border
    line1.BorderSizePixel = 0
    y = y + 20
    
    -- Título VELOCIDADE
    local speedTitle = Instance.new("TextLabel", contentFrame)
    speedTitle.Size = UDim2.new(1, 0, 0, 40)
    speedTitle.Position = UDim2.new(0, 0, 0, y)
    speedTitle.BackgroundTransparency = 1
    speedTitle.Text = "⚡ VELOCIDADE"
    speedTitle.TextColor3 = Colors.Text
    speedTitle.TextSize = 24
    speedTitle.Font = Enum.Font.GothamBlack
    speedTitle.TextXAlignment = Enum.TextXAlignment.Left
    y = y + 45
    
    -- Toggle da Velocidade
    y = y + createToggle(contentFrame, y, "Ativar Velocidade", "SpeedEnabled", false)
    
    -- Slider da Velocidade
    y = y + createSlider(contentFrame, y, "Velocidade", "SpeedValue", 10, 500, 250, "")
    y = y + 20
    
    -- Linha separadora
    local line2 = Instance.new("Frame", contentFrame)
    line2.Size = UDim2.new(1, 0, 0, 2)
    line2.Position = UDim2.new(0, 0, 0, y)
    line2.BackgroundColor3 = Colors.Border
    line2.BorderSizePixel = 0
    y = y + 20
    
    -- Título AJUSTES
    local ajustesTitle = Instance.new("TextLabel", contentFrame)
    ajustesTitle.Size = UDim2.new(1, 0, 0, 40)
    ajustesTitle.Position = UDim2.new(0, 0, 0, y)
    ajustesTitle.BackgroundTransparency = 1
    ajustesTitle.Text = "⚙️ AJUSTES"
    ajustesTitle.TextColor3 = Colors.Text
    ajustesTitle.TextSize = 24
    ajustesTitle.Font = Enum.Font.GothamBlack
    ajustesTitle.TextXAlignment = Enum.TextXAlignment.Left
    y = y + 45
    
    -- Notificações toggle
    y = y + createToggle(contentFrame, y, "Notificações", "Notifications", true)
    y = y + 20
    
    contentFrame.CanvasSize = UDim2.new(0, 0, 0, y + 20)
    
    -- ===== BOTÃO APLICAR CONFIGURAÇÕES =====
    local applyBtn = Instance.new("TextButton", mainFrame)
    applyBtn.Size = UDim2.new(0, 300, 0, 50)
    applyBtn.Position = UDim2.new(0.5, -150, 1, -70)
    applyBtn.BackgroundColor3 = Colors.Primary
    applyBtn.Text = "💾 APLICAR CONFIGURAÇÕES"
    applyBtn.TextColor3 = Colors.Text
    applyBtn.TextSize = 20
    applyBtn.Font = Enum.Font.GothamBold
    applyBtn.BorderSizePixel = 0
    applyBtn.AutoButtonColor = false
    
    local applyCorner = Instance.new("UICorner", applyBtn)
    applyCorner.CornerRadius = UDim.new(0, 12)
    
    -- Efeito gradiente
    local applyGradient = Instance.new("UIGradient", applyBtn)
    applyGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Colors.Primary),
        ColorSequenceKeypoint.new(1, Colors.Secondary)
    })
    
    applyBtn.MouseButton1Click:Connect(ApplyConfig)
    if UserInputService.TouchEnabled then
        applyBtn.TouchTap:Connect(ApplyConfig)
    end
    
    -- ===== BOTÃO FECHAR (inferior) =====
    local closeBottomBtn = Instance.new("TextButton", mainFrame)
    closeBottomBtn.Size = UDim2.new(0, 100, 0, 40)
    closeBottomBtn.Position = UDim2.new(0.5, -50, 1, -120)
    closeBottomBtn.BackgroundColor3 = Colors.Danger
    closeBottomBtn.Text = "FECHAR"
    closeBottomBtn.TextColor3 = Colors.Text
    closeBottomBtn.TextSize = 16
    closeBottomBtn.Font = Enum.Font.GothamBold
    closeBottomBtn.BorderSizePixel = 0
    closeBottomBtn.AutoButtonColor = false
    
    local closeBottomCorner = Instance.new("UICorner", closeBottomBtn)
    closeBottomCorner.CornerRadius = UDim.new(0, 8)
    
    closeBottomBtn.MouseButton1Click:Connect(function()
        mainFrame.Visible = false
        headerButton.Visible = true
    end)
    if UserInputService.TouchEnabled then
        closeBottomBtn.TouchTap:Connect(function()
            mainFrame.Visible = false
            headerButton.Visible = true
        end)
    end
    
    -- Também o X do cabeçalho faz a mesma coisa
    closeBtn.MouseButton1Click:Connect(function()
        mainFrame.Visible = false
        headerButton.Visible = true
    end)
    if UserInputService.TouchEnabled then
        closeBtn.TouchTap:Connect(function()
            mainFrame.Visible = false
            headerButton.Visible = true
        end)
    end
    
    -- Header button abre o hub (CORRIGIDO)
    headerButton.MouseButton1Click:Connect(function()
        mainFrame.Visible = true
        headerButton.Visible = true  -- Header continua visível
        print("Hub aberto!")  -- Debug
    end)
    if UserInputService.TouchEnabled then
        headerButton.TouchTap:Connect(function()
            mainFrame.Visible = true
            headerButton.Visible = true  -- Header continua visível
            print("Hub aberto!")  -- Debug
        end)
    end
    
    -- Garantir que o header esteja sempre visível
    headerButton.Visible = true
    
    Notify("💨 ZK HUB VELOCITY carregado!")
end

-- Iniciar
pcall(CreateUI)

-- Loop para manter velocidade/pulo aplicados (caso o jogo tente resetar)
RunService.Heartbeat:Connect(function()
    if Config.SpeedEnabled or Config.JumpEnabled then
        local char = LocalPlayer.Character
        if char then
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            if humanoid then
                if Config.SpeedEnabled then
                    humanoid.WalkSpeed = Config.SpeedValue
                end
                if Config.JumpEnabled then
                    humanoid.JumpPower = Config.JumpValue
                end
            end
        end
    end
end)

print("ZK HUB VELOCITY v3.0 - Design ORIGINAL carregado!")
