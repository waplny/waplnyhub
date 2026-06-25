-- [[ Скрипт: by waplny (Optimized & Fixed) ]] --
if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

local function findParent()
    if gethui then return gethui() end
    local s, core = pcall(function() return game:GetService("CoreGui") end)
    return (s and core) or player:WaitForChild("PlayerGui", 15)
end
local GuiParent = findParent()

pcall(function()
    if GuiParent:FindFirstChild("WaplgyiProGui") then GuiParent.WaplgyiProGui:Destroy() end
    if GuiParent:FindFirstChild("WaplnyFOVAura") then GuiParent.WaplnyFOVAura:Destroy() end
end)

local Localization = {
    RU = {
        TabFly = "Главная", TabCmd = "Команды", TabInfo = "Инфо", PaletteTitle = "Настройка палитры цветов", Placeholder = "Введите команду (например: speed 80)", SubInfo = "Эксклюзивный инпут-мод.\nПолет работает только при векторе вперед (Z < 0).",
        Fly = {"ПОЛЕТ: ВКЛ", "ПОЛЕТ: ВЫКЛ"}, Noclip = {"NOCLIP: ВКЛ", "NOCLIP: ВЫКЛ"}, KillAura = {"КИЛЛ АУРА: ВКЛ", "КИЛЛ АУРА: ВЫКЛ"}, Hitbox = {"ХИТБОКСЫ: ВКЛ", "ХИТБОКСЫ: ВЫКЛ"}, Aimbot = {"АИМБОТ: ВКЛ", "АИМБОТ: ВЫКЛ"}, Speed = "Скорость: ", LangText = "Язык: RU", HitboxScale = "Размер хитбокса: ", Hint = "Команды:\n• esp | unesp\n• fly | unfly\n• noclip | clip\n• killaura | unkillaura\n• hitbox | unhitbox\n• aimbot | unaimbot\n• god | ungod\n• speed [число]"
    },
    EN = {
        TabFly = "Main", TabCmd = "Commands", TabInfo = "Info", PaletteTitle = "Color Palette Settings", Placeholder = "Enter command (e.g., speed 80)", SubInfo = "Exclusive input-mod.\nFly works only with forward vector (Z < 0).",
        Fly = {"FLY: ON", "FLY: OFF"}, Noclip = {"NOCLIP: ON", "NOCLIP: OFF"}, KillAura = {"KILL AURA: ON", "KILL AURA: OFF"}, Hitbox = {"HITBOXES: ON", "HITBOXES: OFF"}, Aimbot = {"AIMBOT: ON", "AIMBOT: OFF"}, Speed = "Speed: ", LangText = "Language: EN", HitboxScale = "Hitbox Size: ", Hint = "Commands:\n• esp | unesp\n• fly | unfly\n• noclip | clip\n• killaura | unkillaura\n• hitbox | unhitbox\n• aimbot | unaimbot\n• god | ungod\n• speed [number]"
    }
}

local ScreenGui = Instance.new("ScreenGui", GuiParent)
ScreenGui.Name = "WaplgyiProGui"; ScreenGui.ResetOnSpawn = false; ScreenGui.DisplayOrder = 999999

local currentLanguage, flying, noclip, killaura, hitboxesEnabled, aimbotEnabled, godEnabled, hitboxScale, speed, auraRadius, fovRadius = "RU", false, false, false, false, false, false, 3, 50, 20, 150
local txtCol, bgCol = Color3.fromRGB(255, 255, 255), Color3.fromRGB(15, 15, 15)
local activeBtnCol = Color3.fromRGB(140, 40, 255) 
_G.HitboxSize, _G.HitboxTransparency = 12, 0.7

local function getHitboxSize(s) return s * 4 end
_G.HitboxSize = getHitboxSize(hitboxScale)

local FOVGui = Instance.new("ScreenGui", GuiParent)
FOVGui.Name = "WaplnyFOVAura"; FOVGui.ResetOnSpawn = false; FOVGui.DisplayOrder = 999998

local FOVCircle = Instance.new("Frame", FOVGui)
FOVCircle.AnchorPoint = Vector2.new(0.5, 0.5); FOVCircle.Position = UDim2.new(0.5, 0, 0.5, 0); FOVCircle.Size = UDim2.new(0, fovRadius * 2, 0, fovRadius * 2)
FOVCircle.BackgroundColor3 = Color3.fromRGB(180, 0, 255); FOVCircle.BackgroundTransparency = 0.85; FOVCircle.Visible = false
Instance.new("UICorner", FOVCircle).CornerRadius = UDim.new(1, 0)

local UIStroke = Instance.new("UIStroke", FOVCircle)
UIStroke.Color = Color3.fromRGB(200, 0, 255); UIStroke.Thickness = 2.5; UIStroke.Transparency = 0.2

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.BackgroundColor3 = bgCol; MainFrame.Position = UDim2.new(0.5, -160, 0.5, -140); MainFrame.Size = UDim2.new(0, 320, 0, 280); MainFrame.Active = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)

local dragToggle, dragStart, startPos
local Header = Instance.new("Frame", MainFrame)
Header.Size = UDim2.new(1, 0, 0, 30); Header.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 10)

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragToggle, dragStart, startPos = true, input.Position, MainFrame.Position
        input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragToggle = false end end)
    end
end)
UIS.InputChanged:Connect(function(input)
    if dragToggle and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        TS:Create(MainFrame, TweenInfo.new(0.08), {Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)}):Play()
    end
end)

local Title = Instance.new("TextLabel", Header)
Title.Size = UDim2.new(1, -40, 1, 0); Title.Position = UDim2.new(0, 10, 0, 0); Title.BackgroundTransparency = 1; Title.Text = "by waplny panel"; Title.TextColor3 = txtCol; Title.TextSize = 13; Title.Font = Enum.Font.SourceSansBold; Title.TextXAlignment = Enum.TextXAlignment.Left

local MinimizeButton = Instance.new("TextButton", Header)
MinimizeButton.Size = UDim2.new(0, 24, 0, 24); MinimizeButton.Position = UDim2.new(1, -27, 0, 3); MinimizeButton.BackgroundColor3 = Color3.fromRGB(45, 45, 45); MinimizeButton.Text = "_"; MinimizeButton.TextColor3 = txtCol; MinimizeButton.TextSize = 14; MinimizeButton.Font = Enum.Font.SourceSansBold
Instance.new("UICorner", MinimizeButton).CornerRadius = UDim.new(0, 5)

local OpenButton = Instance.new("TextButton", ScreenGui)
OpenButton.Size = UDim2.new(0, 46, 0, 46); OpenButton.Position = UDim2.new(0, 15, 0.4, 0); OpenButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20); OpenButton.Text = "W"; OpenButton.TextColor3 = txtCol; OpenButton.TextSize = 20; OpenButton.Font = Enum.Font.SourceSansBold; OpenButton.Visible = false; OpenButton.Active = true; OpenButton.Draggable = true; OpenButton.ZIndex = 100
Instance.new("UICorner", OpenButton).CornerRadius = UDim.new(1, 0)
Instance.new("UIStroke", OpenButton).Color = Color3.fromRGB(140, 40, 255)

MinimizeButton.MouseButton1Click:Connect(function() MainFrame.Visible = false; OpenButton.Visible = true end)
OpenButton.MouseButton1Click:Connect(function() MainFrame.Visible = true; OpenButton.Visible = false end)

local LeftPanel = Instance.new("Frame", MainFrame)
LeftPanel.Size = UDim2.new(0, 75, 1, -30); LeftPanel.Position = UDim2.new(0, 0, 0, 30); LeftPanel.BackgroundColor3 = Color3.fromRGB(22, 22, 22)

local function createTabBtn(text, pos)
    local btn = Instance.new("TextButton", LeftPanel)
    btn.Size = UDim2.new(0, 67, 0, 28); btn.Position = UDim2.new(0, 4, 0, pos); btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35); btn.Text = text; btn.TextColor3 = Color3.fromRGB(130, 130, 130); btn.TextSize = 12; btn.Font = Enum.Font.SourceSansBold
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
    return btn
end

local TabFlyBtn, TabCmdBtn, TabInfoBtn = createTabBtn("Главная", 8), createTabBtn("Команды", 40), createTabBtn("Инфо", 72)
local SettingsButton = createTabBtn("⚙️", 210)

local Container = Instance.new("Frame", MainFrame)
Container.Size = UDim2.new(1, -75, 1, -30); Container.Position = UDim2.new(0, 75, 0, 30); Container.BackgroundTransparency = 1

local FlyPage = Instance.new("Frame", Container); FlyPage.Size = UDim2.new(1, 0, 1, 0); FlyPage.BackgroundTransparency = 1
local function createMainBtn(text, pos)
    local btn = Instance.new("TextButton", FlyPage)
    btn.Size = UDim2.new(0, 225, 0, 26); btn.Position = UDim2.new(0, 10, 0, pos); btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    btn.Text = text; btn.TextColor3 = txtCol; btn.TextSize = 12; btn.Font = Enum.Font.SourceSansBold
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
    return btn
end

local FlyButton, NoclipButton, KillAuraButton, HitboxButton, AimbotButton = createMainBtn("", 6), createMainBtn("", 36), createMainBtn("", 66), createMainBtn("", 96), createMainBtn("", 126)

local HitboxSlider = Instance.new("Frame", FlyPage)
HitboxSlider.Size = UDim2.new(0, 225, 0, 16); HitboxSlider.Position = UDim2.new(0, 10, 0, 156); HitboxSlider.BackgroundColor3 = Color3.fromRGB(30, 30, 30); HitboxSlider.Active = true
Instance.new("UICorner", HitboxSlider).CornerRadius = UDim.new(0, 4)

local SliderInner = Instance.new("Frame", HitboxSlider)
SliderInner.Size = UDim2.new((hitboxScale - 1) / 9, 0, 1, 0); SliderInner.BackgroundColor3 = activeBtnCol; SliderInner.BorderSizePixel = 0
Instance.new("UICorner", SliderInner).CornerRadius = UDim.new(0, 4)

local SliderLabel = Instance.new("TextLabel", HitboxSlider)
SliderLabel.Size = UDim2.new(1, 0, 1, 0); SliderLabel.BackgroundTransparency = 1; SliderLabel.TextColor3 = txtCol; SliderLabel.Font = Enum.Font.SourceSansBold; SliderLabel.TextSize = 10

local SpeedFrame = Instance.new("Frame", FlyPage)
SpeedFrame.Size = UDim2.new(0, 225, 0, 26); SpeedFrame.Position = UDim2.new(0, 10, 0, 176); SpeedFrame.BackgroundTransparency = 1

local function createSpeedBtn(text, pos)
    local btn = Instance.new("TextButton", SpeedFrame)
    btn.Size = UDim2.new(0, 26, 1, 0); btn.Position = pos; btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40); btn.Text = text; btn.TextColor3 = txtCol; btn.TextSize = 14; btn.Font = Enum.Font.SourceSansBold
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
    return btn
end
local SpeedDown, SpeedUp = createSpeedBtn("-", UDim2.new(0,0,0,0)), createSpeedBtn("+", UDim2.new(0,199,0,0))

local SpeedLabel = Instance.new("TextLabel", SpeedFrame)
SpeedLabel.Size = UDim2.new(0, 173, 1, 0); SpeedLabel.Position = UDim2.new(0, 26, 0, 0); SpeedLabel.BackgroundTransparency = 1; SpeedLabel.TextColor3 = Color3.fromRGB(220, 220, 220); SpeedLabel.TextSize = 12; SpeedLabel.Font = Enum.Font.SourceSansBold

local CmdPage = Instance.new("Frame", Container); CmdPage.Size = UDim2.new(1, 0, 1, 0); CmdPage.BackgroundTransparency = 1; CmdPage.Visible = false
local CmdInput = Instance.new("TextBox", CmdPage)
CmdInput.Size = UDim2.new(0, 225, 0, 30); CmdInput.Position = UDim2.new(0, 10, 0, 10); CmdInput.BackgroundColor3 = Color3.fromRGB(25, 25, 25); CmdInput.Text = ""; CmdInput.TextColor3 = txtCol; CmdInput.Font = Enum.Font.SourceSans; CmdInput.TextSize = 13; CmdInput.ClearTextOnFocus = true
Instance.new("UICorner", CmdInput).CornerRadius = UDim.new(0, 5)

local ScrollFrame = Instance.new("ScrollingFrame", CmdPage)
ScrollFrame.Size = UDim2.new(0, 225, 0, 160); ScrollFrame.Position = UDim2.new(0, 10, 0, 45); ScrollFrame.BackgroundTransparency = 1; ScrollFrame.BorderSizePixel = 0; ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 280); ScrollFrame.ScrollBarThickness = 3

local CmdHint = Instance.new("TextLabel", ScrollFrame)
CmdHint.Size = UDim2.new(1, 0, 1, 0); CmdHint.BackgroundTransparency = 1; CmdHint.TextColor3 = Color3.fromRGB(160, 160, 160); CmdHint.TextSize = 11; CmdHint.Font = Enum.Font.SourceSans; CmdHint.TextYAlignment = Enum.TextYAlignment.Top; CmdHint.TextXAlignment = Enum.TextXAlignment.Left

local InfoPage = Instance.new("Frame", Container); InfoPage.Size = UDim2.new(1, 0, 1, 0); InfoPage.BackgroundTransparency = 1; InfoPage.Visible = false
local TikTokLabel = Instance.new("TextLabel", InfoPage)
TikTokLabel.Size = UDim2.new(1, 0, 0, 30); TikTokLabel.Position = UDim2.new(0, 0, 0, 30); TikTokLabel.BackgroundTransparency = 1; TikTokLabel.Text = "tiktok @waplny"; TikTokLabel.TextColor3 = txtCol; TikTokLabel.TextSize = 18; TikTokLabel.Font = Enum.Font.SourceSansItalic

local SubLabel = Instance.new("TextLabel", InfoPage)
SubLabel.Size = UDim2.new(1, 0, 0, 35); SubLabel.Position = UDim2.new(0, 0, 0, 65); SubLabel.BackgroundTransparency = 1; SubLabel.TextColor3 = Color3.fromRGB(140, 140, 140); SubLabel.TextSize = 12; SubLabel.Font = Enum.Font.SourceSans

local SettingsPage = Instance.new("Frame", Container); SettingsPage.Size = UDim2.new(1, 0, 1, 0); SettingsPage.BackgroundTransparency = 1; SettingsPage.Visible = false
local function createSettBtn(pos)
    local btn = Instance.new("TextButton", SettingsPage)
    btn.Size = UDim2.new(0, 210, 0, 32); btn.Position = UDim2.new(0, 10, 0, pos); btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35); btn.TextColor3 = txtCol; btn.TextSize = 13; btn.Font = Enum.Font.SourceSansBold
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
    return btn
end
local OpenPaletteButton, LangButton = createSettBtn(10), createSettBtn(48)

local PopupPalette = Instance.new("Frame", SettingsPage)
PopupPalette.Size = UDim2.new(0, 225, 0, 140); PopupPalette.Position = UDim2.new(0, 0, 0, 5); PopupPalette.BackgroundColor3 = Color3.fromRGB(25, 25, 25); PopupPalette.BorderSizePixel = 1; PopupPalette.BorderColor3 = Color3.fromRGB(60, 60, 60); PopupPalette.Visible = false; Instance.new("UICorner", PopupPalette).CornerRadius = UDim.new(0, 6)

local function createPalLabel(text, pos)
    local l = Instance.new("TextLabel", PopupPalette)
    l.Size = UDim2.new(1, 0, 0, 15); l.Position = UDim2.new(0, 10, 0, pos); l.BackgroundTransparency = 1; l.Text = text; l.TextColor3 = Color3.fromRGB(200, 200, 200); l.TextSize = 10; l.Font = Enum.Font.SourceSansBold; l.TextXAlignment = Enum.TextXAlignment.Left
end
createPalLabel("Палитра Фона:", 5); createPalLabel("Палитра Текста:", 55)

local colors = {
    Color3.fromRGB(15, 15, 15), Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 235, 40), Color3.fromRGB(40, 220, 40),
    Color3.fromRGB(100, 100, 100), Color3.fromRGB(140, 40, 255), Color3.fromRGB(255, 105, 180), Color3.fromRGB(240, 40, 40)
}

local function setupPaletteRow(isBackground)
    for i, color in ipairs(colors) do
        local row, col = math.floor((i - 1) / 4), (i - 1) % 4
        local btn = Instance.new("TextButton", PopupPalette)
        btn.Size = UDim2.new(0, 42, 0, 14); btn.Position = UDim2.new(0, col * 48 + 14, 0, row * 18 + (isBackground and 22 or 72)); btn.BackgroundColor3 = color; btn.Text = ""; btn.BorderSizePixel = 1; btn.BorderColor3 = Color3.fromRGB(70,70,70)
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 3)
        btn.MouseButton1Click:Connect(function()
            if isBackground then bgCol = color else txtCol = color end
            _G.refreshTheme()
        end)
    end
end
setupPaletteRow(true); setupPaletteRow(false)

local ClosePaletteBtn = Instance.new("TextButton", PopupPalette)
ClosePaletteBtn.Size = UDim2.new(0, 195, 0, 20); ClosePaletteBtn.Position = UDim2.new(0, 15, 0, 112); ClosePaletteBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40); ClosePaletteBtn.Text = "Готово"; ClosePaletteBtn.TextColor3 = txtCol; ClosePaletteBtn.TextSize = 11; ClosePaletteBtn.Font = Enum.Font.SourceSansBold
Instance.new("UICorner", ClosePaletteBtn).CornerRadius = UDim.new(0, 4)
ClosePaletteBtn.MouseButton1Click:Connect(function() PopupPalette.Visible = false end)
OpenPaletteButton.MouseButton1Click:Connect(function() PopupPalette.Visible = not PopupPalette.Visible end)

local function updBtn(btn, state, localeData)
    btn.Text = state and localeData[1] or localeData[2]
    btn.BackgroundColor3 = state and activeBtnCol or Color3.fromRGB(32, 32, 32)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
end

function _G.refreshTheme()
    local loc = Localization[currentLanguage]
    MainFrame.BackgroundColor3 = bgCol
    Header.BackgroundColor3 = (bgCol == Color3.fromRGB(0,0,0)) and Color3.fromRGB(25, 25, 25) or Color3.fromRGB(math.max(0, bgCol.R*255 - 20), math.max(0, bgCol.G*255 - 20), math.max(0, bgCol.B*255 - 20))
    LeftPanel.BackgroundColor3 = (bgCol == Color3.fromRGB(0,0,0)) and Color3.fromRGB(15, 15, 15) or Color3.fromRGB(math.max(0, bgCol.R*255 - 10), math.max(0, bgCol.G*255 - 10), math.max(0, bgCol.B*255 - 10))
    
    TabFlyBtn.Text, TabCmdBtn.Text, TabInfoBtn.Text = loc.TabFly, loc.TabCmd, loc.TabInfo
    CmdInput.PlaceholderText, SubLabel.Text, LangButton.Text, OpenPaletteButton.Text, CmdHint.Text = loc.Placeholder, loc.SubInfo, loc.LangText, loc.PaletteTitle, loc.Hint
    SpeedLabel.Text = loc.Speed .. speed
    Title.TextColor3, TikTokLabel.TextColor3, SliderInner.BackgroundColor3 = txtCol, txtCol, activeBtnCol
    
    TabFlyBtn.TextColor3 = FlyPage.Visible and txtCol or Color3.fromRGB(130, 130, 130)
    TabCmdBtn.TextColor3 = CmdPage.Visible and txtCol or Color3.fromRGB(130, 130, 130)
    TabInfoBtn.TextColor3 = InfoPage.Visible and txtCol or Color3.fromRGB(130, 130, 130)
    
    updBtn(FlyButton, flying, loc.Fly)
    updBtn(NoclipButton, noclip, loc.Noclip)
    updBtn(KillAuraButton, killaura, loc.KillAura)
    updBtn(HitboxButton, hitboxesEnabled, loc.Hitbox)
    updBtn(AimbotButton, aimbotEnabled, loc.Aimbot)
    FOVCircle.Visible = killaura
    SliderLabel.Text = loc.HitboxScale .. hitboxScale
end

LangButton.MouseButton1Click:Connect(function() currentLanguage = (currentLanguage == "RU") and "EN" or "RU"; _G.refreshTheme() end)

local function switchTab(p, b)
    PopupPalette.Visible = false
    FlyPage.Visible, CmdPage.Visible, InfoPage.Visible, SettingsPage.Visible = (p == FlyPage), (p == CmdPage), (p == InfoPage), (p == SettingsPage)
    TabFlyBtn.TextColor3, TabCmdBtn.TextColor3, TabInfoBtn.TextColor3 = Color3.fromRGB(130,130,130), Color3.fromRGB(130,130,130), Color3.fromRGB(130,130,130)
    if b then b.TextColor3 = txtCol end
end

TabFlyBtn.MouseButton1Click:Connect(function() switchTab(FlyPage, TabFlyBtn) end)
TabCmdBtn.MouseButton1Click:Connect(function() switchTab(CmdPage, TabCmdBtn) end)
TabInfoBtn.MouseButton1Click:Connect(function() switchTab(InfoPage, TabInfoBtn) end)
SettingsButton.MouseButton1Click:Connect(function() switchTab(SettingsPage.Visible and FlyPage or SettingsPage, SettingsPage.Visible and TabFlyBtn or nil) end)

local flyConn, noclipConn
local function startFly()
    local char = player.Character or player.CharacterAdded:Wait()
    local root = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not root or not hum then return end
    
    if root:FindFirstChild("FlyVelocity") then root.FlyVelocity:Destroy() end
    if root:FindFirstChild("FlyGyro") then root.FlyGyro:Destroy() end
    
    local bv, bg = Instance.new("BodyVelocity", root), Instance.new("BodyGyro", root)
    bv.Name, bv.maxForce, bv.velocity = "FlyVelocity", Vector3.new(math.huge, math.huge, math.huge), Vector3.new(0,0,0)
    bg.Name, bg.maxTorque, bg.cframe = "FlyGyro", Vector3.new(math.huge, math.huge, math.huge), root.CFrame
    hum.PlatformStand = true

    flyConn = RunService.RenderStepped:Connect(function()
        if flying and char and root and hum and bv:IsDescendantOf(root) and bg:IsDescendantOf(root) then
            hum.PlatformStand = true
            local cam = workspace.CurrentCamera
            bg.cframe = cam.CFrame
            if hum.MoveDirection.Magnitude > 0 and cam.CFrame:VectorToObjectSpace(hum.MoveDirection).Z < -0.1 then
                bv.velocity = cam.CFrame.LookVector * speed
            else
                bv.velocity = Vector3.new(0,0,0)
            end
        else
            if flyConn then flyConn:Disconnect() end
        end
    end)
end

local function stopFly()
    flying = false; _G.refreshTheme()
    if flyConn then flyConn:Disconnect() end
    local char = player.Character
    if char then
        local hum, root = char:FindFirstChildOfClass("Humanoid"), char:FindFirstChild("HumanoidRootPart")
        if hum then hum.PlatformStand = false end
        if root then
            if root:FindFirstChild("FlyVelocity") then root.FlyVelocity:Destroy() end
            if root:FindFirstChild("FlyGyro") then root.FlyGyro:Destroy() end
            root.Velocity = Vector3.new(0,0,0)
        end
    end
end

local function startNoclip()
    noclipConn = RunService.Stepped:Connect(function()
        if noclip and player.Character then
            for _, p in pairs(player.Character:GetDescendants()) do
                if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end
            end
        else
            if noclipConn then noclipConn:Disconnect() end
        end
    end)
end

local function stopNoclip()
    if noclipConn then noclipConn:Disconnect() end
    if player.Character then
        for _, p in pairs(player.Character:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = true end end
    end
end

local oldRaycast
oldRaycast = hookmetamethod(game, "__namecall", function(self, ...)
    local method = getnamecallmethod()
    local args = {...}
    
    if killaura and self == workspace and method == "Raycast" then
        local params = args[3]
        if params and typeof(params) == "RaycastParams" then
            params.FilterType = Enum.RaycastFilterType.Include
            local targetList = {}
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= player and p.Character then table.insert(targetList, p.Character) end
            end
            params.FilterDescendantsInstances = targetList
        end
    end
    return oldRaycast(self, unpack(args))
end)

-- ОПТИМИЗИРОВАННАЯ КИЛЛ-АУРА (Интервал увеличен до 0.2с для снижения нагрузки)
task.spawn(function()
    while true do
        task.wait(0.2)
        if killaura and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local myRoot = player.Character.HumanoidRootPart
            local tool = player.Character:FindFirstChildOfClass("Tool")
            local blade = tool and tool:FindFirstChildOfClass("Part")
            if blade and blade:FindFirstChildOfClass("TouchTransmitter") then
                local allPlayers = Players:GetPlayers()
                local myTeam = player.Team
                for i = 1, #allPlayers do
                    local p = allPlayers[i]
                    if p ~= player and (myTeam == nil or p.Team ~= myTeam) and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                        local eroot = p.Character.HumanoidRootPart
                        local ehum = p.Character:FindFirstChildOfClass("Humanoid")
                        if ehum and ehum.Health > 0 and (myRoot.Position - eroot.Position).Magnitude <= auraRadius then
                            firetouchinterest(eroot, blade, 0); firetouchinterest(eroot, blade, 1)
                        end
                    end
                end
            end
        end
    end
end)

local function getClosestPlayerToCursor()
    local closestPlayer = nil
    local shortestDistance = math.huge
    local mousePos = UIS:GetMouseLocation()
    local allPlayers = Players:GetPlayers()
    local myTeam = player.Team

    for i = 1, #allPlayers do
        local p = allPlayers[i]
        if p ~= player and (myTeam == nil or p.Team ~= myTeam) and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChildOfClass("Humanoid") then
            if p.Character:FindFirstChildOfClass("Humanoid").Health > 0 then
                local pos, onScreen = camera:WorldToViewportPoint(p.Character.HumanoidRootPart.Position)
                if onScreen then
                    local distance = (Vector2.new(pos.X, pos.Y) - mousePos).Magnitude
                    if distance < shortestDistance then
                        closestPlayer = p
                        shortestDistance = distance
                    end
                end
            end
        end
    end
    return closestPlayer
end

RunService.RenderStepped:Connect(function()
    if aimbotEnabled and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local target = getClosestPlayerToCursor()
        if target and target.Character and target.Character:FindFirstChild("Head") then
            camera.CFrame = CFrame.new(camera.CFrame.Position, target.Character.Head.Position)
        end
    end
end)

local espActive, espFolder = false, GuiParent:FindFirstChild("by_waplnyESP") or Instance.new("Folder", GuiParent)
espFolder.Name = "by_waplnyESP"

local function createESP(p)
    if p == player then return end
    local function addHighlight(char)
        if not char then return end
        if espFolder:FindFirstChild(p.Name) then espFolder[p.Name]:Destroy() end
        if espFolder:FindFirstChild(p.Name .. "_Outline") then espFolder[p.Name .. "_Outline"]:Destroy() end
        local root, head = char:WaitForChild("HumanoidRootPart", 5), char:WaitForChild("Head", 5)
        if not root or not head then return end
        
        local col = (player.Team == p.Team and player.Team ~= nil) and Color3.fromRGB(255, 40, 40) or Color3.fromRGB(40, 255, 40)
        local hl = Instance.new("Highlight", espFolder)
        hl.Name, hl.Adornee, hl.FillColor, hl.FillTransparency, hl.OutlineTransparency, hl.DepthMode = p.Name.."_Outline", char, col, 0.65, 0.1, Enum.HighlightDepthMode.AlwaysOnTop
        
        local bgui = Instance.new("BillboardGui", espFolder)
        bgui.Name, bgui.AlwaysOnTop, bgui.Size, bgui.StudsOffset, bgui.Adornee = p.Name, true, UDim2.new(0, 200, 0, 50), Vector3.new(0, 3, 0), head
        local l = Instance.new("TextLabel", bgui)
        l.Size, l.BackgroundTransparency, l.TextColor3, l.TextSize, l.Font, l.TextStrokeTransparency = UDim2.new(1,0,1,0), 1, col, 13, Enum.Font.SourceSansBold, 0.2
        
        local function updateVisuals()
            if not root or not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") then return end
            local c = (player.Team == p.Team and player.Team ~= nil) and Color3.fromRGB(255, 40, 40) or Color3.fromRGB(40, 255, 40)
            hl.FillColor, l.TextColor3 = c, c
            l.Text = string.format("%s\n[%sm]", p.DisplayName, math.floor((root.Position - player.Character.HumanoidRootPart.Position).Magnitude))
        end

        local t1 = player:GetPropertyChangedSignal("Team"):Connect(updateVisuals)
        local t2 = p:GetPropertyChangedSignal("Team"):Connect(updateVisuals)

        task.spawn(function()
            while espActive and char:IsDescendantOf(workspace) and player.Character and player.Character:FindFirstChild("HumanoidRootPart") do
                updateVisuals()
                task.wait(0.3)
            end
            t1:Disconnect(); t2:Disconnect()
            bgui:Destroy(); hl:Destroy()
        end)
    end
    if p.Character then addHighlight(p.Character) end
    p.CharacterAdded:Connect(addHighlight)
end

local function startESP() espActive = true; for _, p in pairs(Players:GetPlayers()) do createESP(p) end end
local function stopESP() espActive = false; espFolder:ClearAllChildren() end

local function resetHitboxes()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local r = p.Character.HumanoidRootPart
            local originalSize = r:GetAttribute("OriginalSize") or Vector3.new(2, 2, 1)
            r.Size = originalSize; r.Transparency = 1; r.CanCollide = true
        end
    end
end

local function forceUpdateHitboxes()
    if not hitboxesEnabled then return end
    _G.HitboxSize = getHitboxSize(hitboxScale)
    local allPlayers = Players:GetPlayers()
    for i = 1, #allPlayers do
        local p = allPlayers[i]
        if p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local r = p.Character.HumanoidRootPart
            local h = p.Character:FindFirstChildOfClass("Humanoid")
            if h and h.Health > 0 then
                if not r:GetAttribute("OriginalSize") then r:SetAttribute("OriginalSize", r.Size) end
                r.Size = Vector3.new(_G.HitboxSize, _G.HitboxSize, _G.HitboxSize)
                r.Transparency = _G.HitboxTransparency
                r.Color = Color3.fromRGB(255, 0, 0); r.Material = Enum.Material.Neon; r.CanCollide = false
            end
        end
    end
end

-- ОПТИМИЗИРОВАННЫЙ ЦИКЛ ХИТБОКСОВ (Изменен интервал с 0.5 до 0.8)
task.spawn(function()
    while true do
        task.wait(0.8)
        if hitboxesEnabled then forceUpdateHitboxes() end
    end
end)

-- ОПТИМИЗИРОВАННЫЙ ГОДМОД
task.spawn(function()
    while true do
        task.wait(0.5)
        if godEnabled and player.Character then
            local char = player.Character
            local h = char:FindFirstChildOfClass("Humanoid")
            if h then h.MaxHealth = 999999; h.Health = 999999 end
            local scr = char:FindFirstChild("Health") or char:FindFirstChild("HealthScript")
            if scr then scr:Destroy() end
        end
    end
end)

local sDragging = false
local function updateSlider(input)
    hitboxScale = math.round(1 + (math.clamp((input.Position.X - HitboxSlider.AbsolutePosition.X) / HitboxSlider.AbsoluteSize.X, 0, 1) * 9))
    SliderInner.Size = UDim2.new((hitboxScale - 1) / 9, 0, 1, 0)
    SliderLabel.Text = Localization[currentLanguage].HitboxScale .. hitboxScale
    if hitboxesEnabled then forceUpdateHitboxes() end
end

HitboxSlider.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then sDragging = true; updateSlider(i) end end)
UIS.InputChanged:Connect(function(i) if sDragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then updateSlider(i) end end)
UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then sDragging = false end end)

FlyButton.MouseButton1Click:Connect(function() flying = not flying; if flying then startFly() else stopFly() end; _G.refreshTheme() end)
NoclipButton.MouseButton1Click:Connect(function() noclip = not noclip; if noclip then startNoclip() else stopNoclip() end; _G.refreshTheme() end)
KillAuraButton.MouseButton1Click:Connect(function() killaura = not killaura; _G.refreshTheme() end)
HitboxButton.MouseButton1Click:Connect(function() hitboxesEnabled = not hitboxesEnabled; if hitboxesEnabled then forceUpdateHitboxes() else resetHitboxes() end; _G.refreshTheme() end)
AimbotButton.MouseButton1Click:Connect(function() aimbotEnabled = not aimbotEnabled; _G.refreshTheme() end)

local function changeSpeed(v)
    speed = math.clamp(speed + v, 10, 500)
    SpeedLabel.Text = Localization[currentLanguage].Speed .. speed
    local h = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
    if h then h.WalkSpeed = speed end
end
SpeedUp.MouseButton1Click:Connect(function() changeSpeed(10) end)
SpeedDown.MouseButton1Click:Connect(function() changeSpeed(-10) end)

CmdInput.FocusLost:Connect(function(enter)
    if not enter or CmdInput.Text == "" then return end
    local args = string.split(CmdInput.Text, " ")
    local cmd = string.lower(args[1] or "")
    CmdInput.Text = ""
    
    if cmd == "esp" then startESP() elseif cmd == "unesp" then stopESP()
    elseif cmd == "fly" then flying = true; startFly(); _G.refreshTheme() elseif cmd == "unfly" then stopFly()
    elseif cmd == "noclip" then noclip = true; startNoclip(); _G.refreshTheme() elseif cmd == "clip" then noclip = false; stopNoclip(); _G.refreshTheme()
    elseif cmd == "killaura" then killaura = true; _G.refreshTheme() elseif cmd == "unkillaura" then killaura = false; _G.refreshTheme()
    elseif cmd == "hitbox" then hitboxesEnabled = true; forceUpdateHitboxes(); _G.refreshTheme() elseif cmd == "unhitbox" then hitboxesEnabled = false; resetHitboxes(); _G.refreshTheme()
    elseif cmd == "aimbot" then aimbotEnabled = true; _G.refreshTheme() elseif cmd == "unaimbot" then aimbotEnabled = false; _G.refreshTheme()
    elseif cmd == "god" then godEnabled = true
    elseif cmd == "ungod" then 
        godEnabled = false
        if player.Character and player.Character:FindFirstChildOfClass("Humanoid") then
            player.Character:FindFirstChildOfClass("Humanoid").MaxHealth = 100; player.Character:FindFirstChildOfClass("Humanoid").Health = 100
        end
    elseif cmd == "speed" and tonumber(args[2]) then speed = tonumber(args[2]); SpeedLabel.Text = Localization[currentLanguage].Speed .. speed; local h = player.Character and player.Character:FindFirstChildOfClass("Humanoid") if h then h.WalkSpeed = speed end end
end)

Players.PlayerAdded:Connect(function(p) if espActive then createESP(p) end end)
_G.refreshTheme()
TabFlyBtn.TextColor3 = txtCol
