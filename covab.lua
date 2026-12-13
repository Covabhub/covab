-- COVAB HUB | Minimize + X Settings | FIXED
print("Covab Hub Minimize + Settings Loaded!")

getgenv().Covab = getgenv().Covab or {}
local Covab = getgenv().Covab
Covab.AutoFarm = false
Covab.AutoBoss = false
Covab.AutoSeaBeast = false
Covab.AutoFarmItem = false
Covab.AutoQuest = false
Covab.AutoChest = false
Covab.AutoSkill = false
Covab.BringMob = true

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local VirtualUser = game:GetService("VirtualUser")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

local function GetChar() return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait() end
local function GetHRP() local c = GetChar() return c:FindFirstChild("HumanoidRootPart") end
local function GetHumanoid() local c = GetChar() return c:FindFirstChildOfClass("Humanoid") end

LocalPlayer.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new(0,0))
end)

local function Attack()
    pcall(function()
        local tool = GetChar():FindFirstChildOfClass("Tool")
        if tool then tool:Activate() end
        game:GetService("VirtualInputManager"):SendMouseButtonEvent(0,0,0,true,game,0)
        game:GetService("VirtualInputManager"):SendMouseButtonEvent(0,0,0,false,game,0)
    end)
end

local function GetEnemies()
    local list = {}
    for _,v in pairs(Workspace:GetDescendants()) do
        if v:IsA("Model") and v:FindFirstChildOfClass("Humanoid") and v:FindFirstChild("HumanoidRootPart") then
            local hum = v:FindFirstChildOfClass("Humanoid")
            if hum.Health > 0 and Players:GetPlayerFromCharacter(v) == nil then
                table.insert(list, v)
            end
        end
    end
    return list
end

local function GetNearestEnemy()
    local hrp = GetHRP() if not hrp then return nil end
    local best, bestDist = nil, 999999
    for _,e in pairs(GetEnemies()) do
        local eHRP = e:FindFirstChild("HumanoidRootPart")
        if eHRP then local d = (hrp.Position - eHRP.Position).Magnitude if d < bestDist then bestDist = d best = e end end
    end
    return best
end

local function GetBoss()
    local hrp = GetHRP() if not hrp then return nil end
    local best, bestDist = nil, 999999
    local bossNames = {"Boss","King","Sea King","Kraken","Hydra","Dragon","Kaido","Shanks","Mihawk","Blackbeast"}
    for _,e in pairs(GetEnemies()) do
        for _,bn in pairs(bossNames) do
            if string.find(e.Name, bn) then
                local eHRP = e:FindFirstChild("HumanoidRootPart")
                if eHRP then local d = (hrp.Position - eHRP.Position).Magnitude if d < bestDist then bestDist = d best = e end end
            end
        end
    end
    return best
end

local function TeleportTo(pos)
    local hrp = GetHRP() if hrp then hrp.CFrame = CFrame.new(pos + Vector3.new(0, 8, 0)) end
end

local function FarmLoop(mode)
    while true do
        local enabled = false
        if mode == "Farm" then enabled = Covab.AutoFarm end
        if mode == "Boss" then enabled = Covab.AutoBoss end
        if mode == "SeaBeast" then enabled = Covab.AutoSeaBeast end
        if mode == "Item" then enabled = Covab.AutoFarmItem end
        if not enabled then break end
        local target = nil
        if mode == "Boss" or mode == "SeaBeast" then target = GetBoss() else target = GetNearestEnemy() end
        if target and target:FindFirstChildOfClass("Humanoid") and target:FindFirstChildOfClass("Humanoid").Health > 0 then
            local eHRP = target:FindFirstChild("HumanoidRootPart")
            local hrp = GetHRP()
            if eHRP and hrp then
                TeleportTo(eHRP.Position)
                if Covab.BringMob then pcall(function() eHRP.CFrame = hrp.CFrame * CFrame.new(0,0,-3) end) end
                pcall(function()
                    local backpack = LocalPlayer:FindFirstChild("Backpack")
                    if backpack then for _,t in pairs(backpack:GetChildren()) do if t:IsA("Tool") then GetHumanoid():EquipTool(t) break end end end
                end)
                for i=1,20 do
                    if mode == "Farm" and not Covab.AutoFarm then break end
                    if target:FindFirstChildOfClass("Humanoid").Health <= 0 then break end
                    Attack() task.wait(0.15)
                end
            end
        else task.wait(1) end
        task.wait(0.2)
    end
end

local Gui = Instance.new("ScreenGui")
Gui.Name = "CovabHubPremium"
Gui.ResetOnSpawn = false
Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Gui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local OpenBtn = Instance.new("TextButton")
OpenBtn.Size = UDim2.new(0, 140, 0, 36)
OpenBtn.Position = UDim2.new(0, 20, 0, 20)
OpenBtn.Text = "OPEN COVAB"
OpenBtn.BackgroundColor3 = Color3.fromRGB(124, 58, 237)
OpenBtn.TextColor3 = Color3.fromRGB(255,255,255)
OpenBtn.Font = Enum.Font.GothamBold
OpenBtn.TextSize = 13
OpenBtn.Visible = false
OpenBtn.Parent = Gui
local OpenC = Instance.new("UICorner") OpenC.CornerRadius = UDim.new(0,10) OpenC.Parent = OpenBtn

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 580, 0, 420)
Main.Position = UDim2.new(0.5, -290, 0.5, -210)
Main.BackgroundColor3 = Color3.fromRGB(13, 14, 22)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = Gui
local MC = Instance.new("UICorner") MC.CornerRadius = UDim.new(0,16) MC.Parent = Main

local Top = Instance.new("Frame")
Top.Size = UDim2.new(1,0,0,56) Top.BackgroundColor3 = Color3.fromRGB(28, 29, 45) Top.BorderSizePixel = 0 Top.Parent = Main
local TC = Instance.new("UICorner") TC.CornerRadius = UDim.new(0,16) TC.Parent = Top

local LogoIcon = Instance.new("TextLabel")
LogoIcon.Size = UDim2.new(0,38,0,38) LogoIcon.Position = UDim2.new(0,14,0,9)
LogoIcon.Text = "C" LogoIcon.TextColor3 = Color3.fromRGB(255,255,255) LogoIcon.BackgroundColor3 = Color3.fromRGB(124, 58, 237)
LogoIcon.Font = Enum.Font.GothamBlack LogoIcon.TextScaled = true LogoIcon.Parent = Top
local LIC = Instance.new("UICorner") LIC.CornerRadius = UDim.new(0,10) LIC.Parent = LogoIcon

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0,220,0,22) Title.Position = UDim2.new(0,60,0,8)
Title.Text = "COVAB HUB" Title.TextColor3 = Color3.fromRGB(255,255,255) Title.BackgroundTransparency = 1 Title.Font = Enum.Font.GothamBlack Title.TextSize = 20 Title.TextXAlignment = Enum.TextXAlignment.Left Title.Parent = Top

local Sub = Instance.new("TextLabel")
Sub.Size = UDim2.new(0,220,0,16) Sub.Position = UDim2.new(0,60,0,30)
Sub.Text = "KING LEGACY  •  PREMIUM" Sub.TextColor3 = Color3.fromRGB(180, 175, 230) Sub.BackgroundTransparency = 1 Sub.Font = Enum.Font.GothamMedium Sub.TextSize = 11 Sub.TextXAlignment = Enum.TextXAlignment.Left Sub.Parent = Top

-- MINIMIZE BUTTON
local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0,32,0,32) MinBtn.Position = UDim2.new(1,-84,0,12)
MinBtn.Text = "-" MinBtn.TextColor3 = Color3.fromRGB(255,255,255) MinBtn.BackgroundColor3 = Color3.fromRGB(60, 61, 85) MinBtn.Font = Enum.Font.GothamBold MinBtn.TextSize = 18 MinBtn.Parent = Top
local MinC = Instance.new("UICorner") MinC.CornerRadius = UDim.new(0,8) MinC.Parent = MinBtn

-- X BUTTON - Buka Settings, bukan hapus langsung
local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0,32,0,32) Close.Position = UDim2.new(1,-44,0,12)
Close.Text = "X" Close.TextColor3 = Color3.fromRGB(255,255,255) Close.BackgroundColor3 = Color3.fromRGB(220, 50, 70) Close.Font = Enum.Font.GothamBold Close.TextSize = 14 Close.Parent = Top
local CC = Instance.new("UICorner") CC.CornerRadius = UDim.new(0,8) CC.Parent = Close

-- SETTINGS POPUP
local Settings = Instance.new("Frame")
Settings.Size = UDim2.new(0, 280, 0, 210)
Settings.Position = UDim2.new(0.5, -140, 0.5, -105)
Settings.BackgroundColor3 = Color3.fromRGB(22, 23, 38)
Settings.BorderSizePixel = 0
Settings.Visible = false
Settings.Parent = Gui
local SetC = Instance.new("UICorner") SetC.CornerRadius = UDim.new(0,14) SetC.Parent = Settings
local SetStroke = Instance.new("UIStroke") SetStroke.Color = Color3.fromRGB(124,58,237) SetStroke.Thickness = 1.5 SetStroke.Parent = Settings

local SetTitle = Instance.new("TextLabel")
SetTitle.Size = UDim2.new(1,0,0,36) SetTitle.Position = UDim2.new(0,0,0,8)
SetTitle.Text = "SETTINGS" SetTitle.TextColor3 = Color3.fromRGB(255,255,255) SetTitle.BackgroundTransparency = 1 SetTitle.Font = Enum.Font.GothamBlack SetTitle.TextSize = 16 SetTitle.Parent = Settings

local SetDesc = Instance.new("TextLabel")
SetDesc.Size = UDim2.new(1,-20,0,28) SetDesc.Position = UDim2.new(0,10,0,42)
SetDesc.Text = "Choose what you want to do:" SetDesc.TextColor3 = Color3.fromRGB(170,170,190) SetDesc.BackgroundTransparency = 1 SetDesc.Font = Enum.Font.GothamMedium SetDesc.TextSize = 12 SetDesc.Parent = Settings

local function SetBtn(txt, y, color)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-20,0,36) b.Position = UDim2.new(0,10,0,y) b.Text = txt
    b.BackgroundColor3 = color b.TextColor3 = Color3.fromRGB(255,255,255) b.Font = Enum.Font.GothamBold b.TextSize = 13 b.Parent = Settings
    local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0,10) c.Parent = b
    return b
end
local HideBtn = SetBtn("Hide UI (Minimize)", 78, Color3.fromRGB(124,58,237))
local BackBtn = SetBtn("Back to Hub", 120, Color3.fromRGB(40,41,65))
local DestroyBtn = SetBtn("Destroy Hub", 162, Color3.fromRGB(220,50,70))

MinBtn.MouseButton1Click:Connect(function()
    Main.Visible = false
    OpenBtn.Visible = true
end)
OpenBtn.MouseButton1Click:Connect(function()
    Main.Visible = true
    OpenBtn.Visible = false
end)
Close.MouseButton1Click:Connect(function()
    Settings.Visible = true
end)
HideBtn.MouseButton1Click:Connect(function()
    Settings.Visible = false
    Main.Visible = false
    OpenBtn.Visible = true
end)
BackBtn.MouseButton1Click:Connect(function()
    Settings.Visible = false
end)
DestroyBtn.MouseButton1Click:Connect(function()
    Gui:Destroy()
end)

local Side = Instance.new("Frame")
Side.Size = UDim2.new(0,150,1,-70) Side.Position = UDim2.new(0,12,0,64)
Side.BackgroundColor3 = Color3.fromRGB(22, 23, 38) Side.BorderSizePixel = 0 Side.Parent = Main
local SC2 = Instance.new("UICorner") SC2.CornerRadius = UDim.new(0,12) SC2.Parent = Side

local function SideBtn(txt, y, active)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.88,0,0,36) b.Position = UDim2.new(0.06,0,0,y) b.Text = txt
    b.Font = Enum.Font.GothamBold b.TextSize = 13
    if active then b.BackgroundColor3 = Color3.fromRGB(124,58,237) b.TextColor3 = Color3.fromRGB(255,255,255) else b.BackgroundColor3 = Color3.fromRGB(32,33,50) b.TextColor3 = Color3.fromRGB(190,190,210) end
    b.Parent = Side
    local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0,10) c.Parent = b
    return b
end
SideBtn("Farm", 14, true)
SideBtn("Sea", 56, false)
SideBtn("Fruit", 98, false)
SideBtn("Combat", 140, false)
SideBtn("Misc", 182, false)
SideBtn("Settings", 224, false)

local UserLbl = Instance.new("TextLabel")
UserLbl.Size = UDim2.new(0.88,0,0,30) UserLbl.Position = UDim2.new(0.06,0,1,-38)
UserLbl.Text = "User: " .. LocalPlayer.Name UserLbl.TextColor3 = Color3.fromRGB(150,150,180) UserLbl.BackgroundTransparency = 1 UserLbl.Font = Enum.Font.GothamMedium UserLbl.TextSize = 11 UserLbl.TextXAlignment = Enum.TextXAlignment.Left UserLbl.Parent = Side

local ContentBg = Instance.new("Frame")
ContentBg.Size = UDim2.new(1,-182,1,-86) ContentBg.Position = UDim2.new(0,172,0,74)
ContentBg.BackgroundColor3 = Color3.fromRGB(18, 19, 32) ContentBg.BorderSizePixel = 0 ContentBg.Parent = Main
local CBGC = Instance.new("UICorner") CBGC.CornerRadius = UDim.new(0,12) CBGC.Parent = ContentBg

local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1,-16,1,-16) Scroll.Position = UDim2.new(0,8,0,8)
Scroll.BackgroundTransparency = 1 Scroll.ScrollBarThickness = 4 Scroll.CanvasSize = UDim2.new(0,0,0,600) Scroll.Parent = ContentBg

local Y = 0
local function MakeToggle(name, key, callback)
    local Card = Instance.new("Frame")
    Card.Size = UDim2.new(1,0,0,52) Card.Position = UDim2.new(0,0,0,Y)
    Card.BackgroundColor3 = Color3.fromRGB(30, 31, 48) Card.BorderSizePixel = 0 Card.Parent = Scroll
    local CardC = Instance.new("UICorner") CardC.CornerRadius = UDim.new(0,10) CardC.Parent = Card
    local Lbl = Instance.new("TextLabel")
    Lbl.Size = UDim2.new(0.68,0,1,0) Lbl.Position = UDim2.new(0,14,0,0)
    Lbl.Text = name Lbl.TextColor3 = Color3.fromRGB(255,255,255) Lbl.BackgroundTransparency = 1 Lbl.Font = Enum.Font.GothamBold Lbl.TextSize = 14 Lbl.TextXAlignment = Enum.TextXAlignment.Left Lbl.Parent = Card
    local ToggleBg = Instance.new("TextButton")
    ToggleBg.Size = UDim2.new(0,56,0,28) ToggleBg.Position = UDim2.new(1,-68,0.5,-14)
    ToggleBg.Text = "" ToggleBg.BackgroundColor3 = Color3.fromRGB(60,61,85) ToggleBg.AutoButtonColor = false ToggleBg.Parent = Card
    local TBC = Instance.new("UICorner") TBC.CornerRadius = UDim.new(1,0) TBC.Parent = ToggleBg
    local Dot = Instance.new("Frame")
    Dot.Size = UDim2.new(0,22,0,22) Dot.Position = UDim2.new(0,3,0.5,-11)
    Dot.BackgroundColor3 = Color3.fromRGB(255,255,255) Dot.BorderSizePixel = 0 Dot.Parent = ToggleBg
    local DC = Instance.new("UICorner") DC.CornerRadius = UDim.new(1,0) DC.Parent = Dot
    ToggleBg.MouseButton1Click:Connect(function()
        Covab[key] = not Covab[key]
        if Covab[key] then
            TweenService:Create(ToggleBg, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(124,58,237)}):Play()
            TweenService:Create(Dot, TweenInfo.new(0.2), {Position = UDim2.new(1,-25,0.5,-11)}):Play()
            if callback then task.spawn(callback) end
        else
            TweenService:Create(ToggleBg, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60,61,85)}):Play()
            TweenService:Create(Dot, TweenInfo.new(0.2), {Position = UDim2.new(0,3,0.5,-11)}):Play()
        end
    end)
    Y = Y + 60
    return Card
end

MakeToggle("Auto Farm Level", "AutoFarm", function() FarmLoop("Farm") end)
MakeToggle("Auto Boss", "AutoBoss", function() FarmLoop("Boss") end)
MakeToggle("Auto Sea Beast", "AutoSeaBeast", function() FarmLoop("SeaBeast") end)
MakeToggle("Auto Farm Item", "AutoFarmItem", function() FarmLoop("Item") end)
MakeToggle("Auto Quest", "AutoQuest", function() while Covab.AutoQuest do task.wait(3) end end)
MakeToggle("Auto Chest", "AutoChest", function() while Covab.AutoChest do task.wait(2) end end)
MakeToggle("Auto Skill", "AutoSkill", function() while Covab.AutoSkill do Attack() task.wait(0.5) end end)
MakeToggle("Bring Mob", "BringMob", function() end)

print("Covab Minimize + Settings Loaded!")
