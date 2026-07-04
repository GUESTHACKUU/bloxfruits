-- =================================================================
-- QUANTUM HUB - SIFIRDAN ÖZEL NEON MAVİ UI TASARIMI
-- =================================================================

-- Eğer menü zaten açıksa, eskisini kapat (Çakışmayı önler)
if game.CoreGui:FindFirstChild("QuantumHubUI") then
    game.CoreGui.QuantumHubUI:Destroy()
end

-- ANA ARAYÜZ ELEMENTLERİ
local QuantumHubUI = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local TitleBar = Instance.new("Frame")
local TitleText = Instance.new("TextLabel")
local CloseButton = Instance.new("TextButton")
local Sidebar = Instance.new("Frame")
local Container = Instance.new("Frame")

-- UI Ayarları (CoreGui içine atıyoruz)
QuantumHubUI.Name = "QuantumHubUI"
QuantumHubUI.Parent = game:GetService("CoreGui")
QuantumHubUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Ana Panel (Gövde)
MainFrame.Name = "MainFrame"
MainFrame.Parent = QuantumHubUI
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 12, 22) -- Çok koyu lacivert/siyah arka plan
MainFrame.Position = UDim2.new(0.3, 0, 0.25, 0)
MainFrame.Size = UDim2.new(0, 550, 0, 350)
MainFrame.Active = true
MainFrame.Draggable = true -- Sürüklenebilir

-- Çerçeve Yuvarlama ve Parlayan Mavi Çizgi (Border)
local Corner = Instance.new("UICorner", MainFrame)
Corner.CornerRadius = UDim.new(0, 10)

local Stroke = Instance.new("UIStroke", MainFrame)
Stroke.Color = Color3.fromRGB(0, 170, 255) -- Parlak Siber Mavi Kontur
Stroke.Thickness = 2

-- Başlık Çubuğu (Title Bar)
TitleBar.Name = "TitleBar"
TitleBar.Parent = MainFrame
TitleBar.BackgroundColor3 = Color3.fromRGB(16, 20, 36)
TitleBar.Size = UDim2.new(1, 0, 0, 40)

local TitleCorner = Instance.new("UICorner", TitleBar)
TitleCorner.CornerRadius = UDim.new(0, 10)

TitleText.Parent = TitleBar
TitleText.BackgroundTransparency = 1
TitleText.Position = UDim2.new(0, 15, 0, 0)
TitleText.Size = UDim2.new(0, 250, 1, 0)
TitleText.Font = Enum.Font.GothamBold
TitleText.Text = "🌌 QUANTUM HUB | Mavi Sürüm"
TitleText.TextColor3 = Color3.fromRGB(0, 213, 255) -- Elektrik Mavisi Yazı
TitleText.TextSize = 16
TitleText.TextXAlignment = Enum.TextXAlignment.Left

-- Kapatma Butonu
CloseButton.Parent = TitleBar
CloseButton.BackgroundTransparency = 1
CloseButton.Position = UDim2.new(1, -40, 0, 0)
CloseButton.Size = UDim2.new(0, 40, 1, 0)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 75, 75)
CloseButton.TextSize = 18

CloseButton.MouseButton1Click:Connect(function()
    QuantumHubUI:Destroy()
end)

-- Sol Menü / Süsleme Paneli (Sidebar)
Sidebar.Name = "Sidebar"
Sidebar.Parent = MainFrame
Sidebar.BackgroundColor3 = Color3.fromRGB(14, 17, 30)
Sidebar.Position = UDim2.new(0, 0, 0, 40)
Sidebar.Size = UDim2.new(0, 140, 1, -40)

local SidebarStroke = Instance.new("UIStroke", Sidebar)
SidebarStroke.Color = Color3.fromRGB(0, 70, 150) -- Çizgi rengi
SidebarStroke.Thickness = 1

-- İçerik Alanı
Container.Name = "Container"
Container.Parent = MainFrame
Container.BackgroundTransparency = 1
Container.Position = UDim2.new(0, 155, 0, 50)
Container.Size = UDim2.new(1, -165, 1, -60)

-- BUTON OLUŞTURMA FONKSİYONU
local function CreateQuantumButton(text, position, callback)
    local Button = Instance.new("TextButton")
    local btnCorner = Instance.new("UICorner", Button)
    local btnStroke = Instance.new("UIStroke", Button)
    
    Button.Parent = Container
    Button.BackgroundColor3 = Color3.fromRGB(18, 24, 44)
    Button.Position = position
    Button.Size = UDim2.new(1, 0, 0, 40)
    Button.Font = Enum.Font.GothamSemibold
    Button.Text = text
    Button.TextColor3 = Color3.fromRGB(200, 240, 255)
    Button.TextSize = 14
    
    btnCorner.CornerRadius = UDim.new(0, 6)
    
    btnStroke.Color = Color3.fromRGB(0, 100, 200)
    btnStroke.Thickness = 1
    
    -- Mavi Neon Efektleri (Üzerine gelince parlar)
    Button.MouseEnter:Connect(function()
        Button.BackgroundColor3 = Color3.fromRGB(0, 130, 255)
        Button.TextColor3 = Color3.fromRGB(255, 255, 255)
        btnStroke.Color = Color3.fromRGB(0, 255, 255)
    end)
    Button.MouseLeave:Connect(function()
        Button.BackgroundColor3 = Color3.fromRGB(18, 24, 44)
        Button.TextColor3 = Color3.fromRGB(200, 240, 255)
        btnStroke.Color = Color3.fromRGB(0, 100, 200)
    end)
    
    Button.MouseButton1Click:Connect(callback)
    return Button
end

-- ==================== ÖZEL MAVİ BUTONLAR ====================

-- 1. Hız Butonu
CreateQuantumButton("⚡ Işık Hızı (WalkSpeed: 80)", UDim2.new(0, 0, 0, 0), function()
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 80
end)

-- 2. Teleport 1. Deniz
CreateQuantumButton("🌊 1. Deniz (First Sea)", UDim2.new(0, 0, 0, 50), function()
    print("1. Denize ışınlanılıyor...")
end)

-- 3. Teleport 2. Deniz
CreateQuantumButton("🌋 2. Deniz (Second Sea)", UDim2.new(0, 0, 0, 100), function()
    print("2. Denize ışınlanılıyor...")
end)

-- 4. Teleport 3. Deniz
CreateQuantumButton("🏰 3. Deniz (Third Sea)", UDim2.new(0, 0, 0, 150), function()
    print("3. Denize ışınlanılıyor...")
end)

-- Sol taraftaki GUESTHACKUU İmzası
local CreditText = Instance.new("TextLabel", Sidebar)
CreditText.BackgroundTransparency = 1
CreditText.Position = UDim2.new(0, 0, 1, -30)
CreditText.Size = UDim2.new(1, 0, 0, 20)
CreditText.Font = Enum.Font.GothamBold
CreditText.Text = "by GUESTHACKUU"
CreditText.TextColor3 = Color3.fromRGB(0, 170, 255) -- Mavi yapımcı adı
CreditText.TextSize = 12
