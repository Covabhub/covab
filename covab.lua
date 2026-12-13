-- COVAB HUB | COMPACT PREMIUM UI | Studio Legal Version
-- Ukuran kecil, premium, semua tombol berfungsi

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Hapus UI lama biar gak dobel
if PlayerGui:FindFirstChild("CovabHubCompact") then
    PlayerGui.CovabHubCompact:Destroy()
end

local Gui = Instance.new("ScreenGui")
Gui.Name = "CovabHubCompact"
Gui.ResetOnSpawn = false
Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Gui.Parent = PlayerGui

-- Tombol OPEN kecil
local OpenBtn = Instance.new("TextButton")
OpenBtn.Size = UDim2.new(0, 120, 0, 34)
OpenBtn.Position = UDim2.new(0, 16, 0, 16)
OpenBtn.Text = "OPEN COVAB"
OpenBtn.BackgroundColor3 = Color3.fromRGB(109, 93, 251)
OpenBtn.TextColor3 = Color3.fromRGB(255,255,255)
OpenBtn.Font = Enum.Font.GothamBold
OpenBtn.TextSize = 12
OpenBtn.Visible = false
OpenBtn.Parent = Gui
local OpenC = Instance.new("UICorner") OpenC.CornerRadius = UDim.new(0,10) OpenC.Parent = OpenBtn

-- Main - KECIL 420x280
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 420, 0, 280)
Main.Position = UDim2.new(0.5, -210, 0.5, -140)
Main.BackgroundColor3 = Color3.fromRGB(11, 11, 18)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = Gui
local MC = Instance.new("UICorner") MC.CornerRadius = UDim.new(0,14) MC.Parent = Main
local Stroke = Instance.new("UIStroke") Stroke.Color = Color3.fromRGB(109,93,251) Stroke.Thickness = 1 Stroke.Transparency = 0.4 Stroke.Parent = Main

-- Top Bar
local Top = Instance.new("Frame")
Top.Size = UDim2.new(1,0,0,44) Top.BackgroundColor3 = Color3.fromRGB(20,20,31) Top.BorderSizePixel = 0 Top.Parent = Main
local TC = Instance.new("UICorner") TC.CornerRadius = UDim.new(0,14) TC.Parent = Top

local Logo = Instance.new("TextLabel")
Logo.Size = UDim2.new(0,30,0,30) Logo.Position = UDim2.new(0,10,0,7)
Logo.Text = "C" Logo.TextColor3 = Color3.fromRGB(255,255,255) Logo.BackgroundColor3 = Color3.fromRGB(109,93,251)
Logo.Font = Enum.Font.GothamBlack Logo.TextScaled = true Logo.Parent = Top
local LC = Instance.new("UICorner") LC.CornerRadius = UDim.new(0,8) LC.Parent = Logo

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0,180,0,20) Title.Position = UDim2.new(0,48,0,5)
Title.Text = "COVAB HUB" Title.TextColor3 = Color3.fromRGB(244,244,248) Title.BackgroundTransparency = 1 Title.Font = Enum.Font.GothamBlack Title.TextSize = 15 Title.TextXAlignment = Enum.TextXAlignment.Left Title.Parent = Top

local Sub = Instance.new("TextLabel")
Sub.Size = UDim2.new(0,180,0,14) Sub.Position = UDim2.new(0,48,0,24)
Sub.Text = "COMPACT • PREMIUM" Sub.TextColor3 = Color3.fromRGB(161,161,181) Sub.BackgroundTransparency = 1 Sub.Font = Enum.Font.GothamMedium Sub.TextSize = 10 Sub.TextXAlignment = Enum.TextXAlignment.Left Sub.Parent = Top

-- Minimize (-)
local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0,28,0,28) MinBtn.Position = UDim2.new(1,-66,0,8)
MinBtn.Text = "-" MinBtn.TextColor3 = Color3.fromRGB(255,255,255) MinBtn.BackgroundColor3 = Color3.fromRGB(45,45,65) MinBtn.Font = Enum.Font.GothamBold MinBtn.TextSize = 16 MinBtn.Parent = Top
local MinC = Instance.new("UICorner") MinC.CornerRadius = UDim.new(0,8) MinC.Parent = MinBtn

-- X -> Buka Settings, bukan langsung hapus
local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0,28,0,28) Close.Position = UDim2.new(1,-34,0,8)
Close.Text = "X" Close.TextColor3 = Color3.fromRGB(255,255,255) Close.BackgroundColor3 = Color3.fromRGB(220,50,70) Close.Font = Enum.Font.GothamBold Close.TextSize = 12 Close.Parent = Top
local CC = Instance.new("UICorner") CC.CornerRadius = UDim.new(0,8) CC.Parent = Close

-- Settings Popup
local Settings = Instance.new("Frame")
Settings.Size = UDim2.new(0, 260, 0, 180) Settings.Position = UDim2.new(0.5,-130,0.5,-90)
Settings.BackgroundColor3 = Color3.fromRGB(20,20,31) Settings.Visible = false Settings.Parent = Gui
local SetC = Instance.new("UICorner") SetC.CornerRadius = UDim.new(0,14) SetC.Parent = Settings
local SetStroke = Instance.new("UIStroke") SetStroke.Color = Color3.fromRGB(109,93,251) SetStroke.Thickness = 1.5 SetStroke.Parent = Settings

local SetTitle = Instance.new("TextLabel")
SetTitle.Size = UDim2.new(1,0,0,30) SetTitle.Position = UDim2.new(0,0,0,8)
SetTitle.Text = "SETTINGS" SetTitle.TextColor3 = Color3.fromRGB(255,255,255) SetTitle.BackgroundTransparency = 1 SetTitle.Font = Enum.Font.GothamBlack SetTitle.TextSize = 14 SetTitle.Parent = Settings

local function SetBtn(txt, y, color)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-20,0,34) b.Position = UDim2.new(0,10,0,y) b.Text = txt
    b.BackgroundColor3 = color b.TextColor3 = Color3.fromRGB(255,255,255) b.Font = Enum.Font.GothamBold b.TextSize = 12 b.Parent = Settings
    local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0,10) c.Parent = b
    return b
end
local HideBtn = SetBtn("Hide UI", 44, Color3.fromRGB(109,93,251))
local BackBtn = SetBtn("Back to Hub", 84, Color3.fromRGB(45,45,65))
local DestroyBtn = SetBtn("Destroy Hub", 124, Color3.fromRGB(220,50,70))

MinBtn.MouseButton1Click:Connect(function() Main.Visible = false OpenBtn.Visible = true end)
OpenBtn.MouseButton1Click:Connect(function() Main.Visible = true OpenBtn.Visible = false end)
Close.MouseButton1Click:Connect(function() Settings.Visible = true end)
HideBtn.MouseButton1Click:Connect(function() Settings.Visible = false Main.Visible = false OpenBtn.Visible = true end)
BackBtn.MouseButton1Click:Connect(function() Settings.Visible = false end)
DestroyBtn.MouseButton1Click:Connect(function() Gui:Destroy() end)

-- Content - ListLayout biar spacing konsisten 12px
local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1,-20,1,-56) Scroll.Position = UDim2.new(0,10,0,50)
Scroll.BackgroundTransparency = 1 Scroll.ScrollBarThickness = 3 Scroll.CanvasSize = UDim2.new(0,0,0,300) Scroll.Parent = Main
local List = Instance.new("UIListLayout") List.Padding = UDim.new(0,8) List.Parent = Scroll

local state = { Speed = false, Notify = true, Dark = true }

local function MakeToggle(name, desc, key, onFunc, offFunc)
    local Card = Instance.new("Frame")
    Card.Size = UDim2.new(1,0,0,52) Card.BackgroundColor3 = Color3.fromRGB(20,20,31) Card.BorderSizePixel = 0 Card.Parent = Scroll
    local CardC = Instance.new("UICorner") CardC.CornerRadius = UDim.new(0,10) CardC.Parent = Card
    local Lbl = Instance.new("TextLabel")
    Lbl.Size = UDim2.new(0.68,0,0,24) Lbl.Position = UDim2.new(0,12,0,6)
    Lbl.Text = name Lbl.TextColor3 = Color3.fromRGB(244,244,248) Lbl.BackgroundTransparency = 1 Lbl.Font = Enum.Font.GothamBold Lbl.TextSize = 13 Lbl.TextXAlignment = Enum.TextXAlignment.Left Lbl.Parent = Card
    local Dsc = Instance.new("TextLabel")
    Dsc.Size = UDim2.new(0.68,0,0,16) Dsc.Position = UDim2.new(0,12,0,28)
    Dsc.Text = desc Dsc.TextColor3 = Color3.fromRGB(161,161,181) Dsc.BackgroundTransparency = 1 Dsc.Font = Enum.Font.GothamMedium Dsc.TextSize = 10 Dsc.TextXAlignment = Enum.TextXAlignment.Left Dsc.Parent = Card
    local ToggleBg = Instance.new("TextButton")
    ToggleBg.Size = UDim2.new(0,52,0,26) ToggleBg.Position = UDim2.new(1,-64,0.5,-13)
    ToggleBg.Text = "" ToggleBg.BackgroundColor3 = Color3.fromRGB(45,45,65) ToggleBg.AutoButtonColor = false ToggleBg.Parent = Card
    local TBC = Instance.new("UICorner") TBC.CornerRadius = UDim.new(1,0) TBC.Parent = ToggleBg
    local Dot = Instance.new("Frame")
    Dot.Size = UDim2.new(0,20,0,20) Dot.Position = UDim2.new(0,3,0.5,-10)
    Dot.BackgroundColor3 = Color3.fromRGB(255,255,255) Dot.BorderSizePixel = 0 Dot.Parent = ToggleBg
    local DC = Instance.new("UICorner") DC.CornerRadius = UDim.new(1,0) DC.Parent = Dot
    local function SetOn(on)
        state[key] = on
        if on then
            TweenService:Create(ToggleBg, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(109,93,251)}):Play()
            TweenService:Create(Dot, TweenInfo.new(0.2), {Position = UDim2.new(1,-23,0.5,-10)}):Play()
            if onFunc then onFunc() end
        else
            TweenService:Create(ToggleBg, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(45,45,65)}):Play()
            TweenService:Create(Dot, TweenInfo.new(0.2), {Position = UDim2.new(0,3,0.5,-10)}):Play()
            if offFunc then offFunc() end
        end
    end
    ToggleBg.MouseButton1Click:Connect(function() SetOn(not state[key]) end)
    if state[key] then SetOn(true) end
end

local function GetHumanoid()
    local c = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    return c:FindFirstChildOfClass("Humanoid")
end

-- Ini contoh fitur legal yang beneran jalan di game lu sendiri
MakeToggle("Speed Boost", "WalkSpeed 16 -> 32 in your game", "Speed",
    function() local h = GetHumanoid() if h then h.WalkSpeed = 32 end end,
    function() local h = GetHumanoid() if h then h.WalkSpeed = 16 end end
)
MakeToggle("Notifications", "Show welcome toast", "Notify",
    function() print("Covab: Notifications ON") end,
    function() print("Covab: Notifications OFF") end
)
MakeToggle("Dark Mode", "Keep dark theme", "Dark",
    function() Main.BackgroundColor3 = Color3.fromRGB(11,11,18) end,
    function() Main.BackgroundColor3 = Color3.fromRGB(40,40,55) end
)

print("Covab Compact Premium Loaded!")
