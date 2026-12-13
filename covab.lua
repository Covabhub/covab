-- COVAB HUB | PREMIUM UI | REAL Auto Farm
print("Covab Hub Premium Loaded!")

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
local ReplicatedStorage = game:GetService("ReplicatedStorage")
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
    local bossNames = {"Boss","King","Sea King","Kraken","Hydra","Dragon","Kaido","Shanks","Mihawk","Blackbeard"}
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

-- PREMIUM UI
local Gui = Instance.new("ScreenGui")
Gui.Name = "CovabHubPremium"
Gui.ResetOnSpawn = false
Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Gui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 580, 0, 420)
Main.Position = UDim2.new(0.5, -290, 0.5, -210)
Main.BackgroundColor3 = Color3.fromRGB(13, 14, 22)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = Gui
local MC = Instance.new("UICorner") MC.CornerRadius = UDim.new(0,16) MC.Parent = Main
local Stroke = Instance.new("UIStroke") Stroke.Color = Color3.fromRGB(120, 80, 255) Stroke.Thickness = 1.5 Stroke.Transparency = 0.3 Stroke.Parent = Main

-- Top Bar
local Top = Instance.new("Frame")
Top.Size = UDim2.new(1,0,0,56) Top.BackgroundColor3 = Color3.fromRGB(18, 19, 30) Top.BorderSizePixel = 0 Top.Parent = Main
local TC = Instance.new("UICorner") TC.CornerRadius = UDim.new(0,16) TC.Parent = Top

local LogoIcon = Instance.new("TextLabel")
LogoIcon.Size = UDim2.new(0,38,0,38) LogoIcon.Position = UDim2.new(0,14,0,9)
LogoIcon.Text = "C" Logo.TextColor3 = Color3.fromRGB(255,255,255) LogoIcon.BackgroundColor3 = Color3.fromRGB(124, 58, 237)
LogoIcon.Font = Enum.Font.GothamBlack LogoIcon.TextScaled = true LogoIcon.Parent = Top
local LIC = Instance.new("UICorner") LIC.CornerRadius = UDim.new(0,10) LIC.Parent = LogoIcon
local Grad = Instance.new("UIGradient") Grad.Color = ColorSequence.new{ColorSequenceKeypoint.new(0, Color3.fromRGB(124,58,237)), ColorSequenceKeypoint.new(1, Color3.fromRGB(59,130,246))} Grad.Rotation = 45 Grad.Parent = LogoIcon

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0,200,0,22) Title.Position = UDim2.new(0,60,0,8)
Title.Text = "COVAB HUB" Title.TextColor3 = Color3.fromRGB(255,255,255) Title.BackgroundTransparency = 1 Title.Font = Enum.Font.GothamBlack Title.TextSize = 20 Title.TextXAlignment = Enum.TextXAlignment.Left Title.Parent = Top

local Sub = Instance.new("TextLabel")
Sub.Size = UDim2.new(0,200,0,16) Sub.Position = UDim2.new(0,60,0,30)
Sub.Text = "KING LEGACY  •  PREMIUM" Sub.TextColor3 = Color3.fromRGB(168, 162, 220) Sub.BackgroundTransparency = 1 Sub.Font = Enum.Font.GothamMedium Sub.TextSize = 11 Sub.TextXAlignment = Enum.TextXAlignment.Left Sub.Parent = Top

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(0,90,0,26) Status.Position = UDim2.new(1,-150,0,15)
Status.Text = "● ONLINE" Status.TextColor3 = Color3.fromRGB(74, 222, 128) Status.BackgroundColor3 = Color3.fromRGB(20, 40, 25) Status.Font = Enum.Font.GothamBold Status.TextSize = 11 Status.Parent = Top
local SC1 = Instance.new("UICorner") SC1.CornerRadius = UDim.new(0,20) SC1.Parent = Status

local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0,28,0,28) Close.Position = UDim2.new(1,-40,0,14)
Close.Text = "✕" Close.TextColor3 = Color3.fromRGB(255,255,255) Close.BackgroundColor3 = Color3.fromRGB(40, 20, 30) Close.Font = Enum.Font.GothamBold Close.TextSize = 14 Close.Parent = Top
local CC = Instance.new("UICorner") CC.CornerRadius = UDim.new(0,8) CC.Parent = Close
Close.MouseButton1Click:Connect(function() Main.Visible = false end)

-- Sidebar
local Side = Instance.new("Frame")
Side.Size = UDim2.new(0,150,1,-70) Side.Position = UDim2.new(0,12,0,64)
Side.BackgroundColor3 = Color3.fromRGB(18, 19, 30) Side.BorderSizePixel = 0 Side.Parent = Main
local SC2 = Instance.new("UICorner") SC2.CornerRadius = UDim.new(0,12) SC2.Parent = Side

local function SideBtn(txt, y, active)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.88,0,0,36) b.Position = UDim2.new(0.06,0,0,y) b.Text = txt
    b.Font = Enum.Font.GothamBold b.TextSize = 13
    if active then b.BackgroundColor3 = Color3.fromRGB(124,58,237) b.TextColor3 = Color3.fromRGB(255,255,255) else b.BackgroundColor3 = Color3.fromRGB(25,26,40) b.TextColor3 = Color3.fromRGB(180,180,200) end
    b.Parent = Side
    local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0,10) c.Parent = b
    return b
end
SideBtn("⚔️  Farm", 14, true)
SideBtn("🌊  Sea", 56, false)
SideBtn("🍎  Fruit", 98, false)
SideBtn("⚡  Combat", 140, false)
SideBtn("⚙️  Misc", 182, false)
SideBtn("📍  Teleport", 224, false)

local UserLbl = Instance.new("TextLabel")
UserLbl.Size = UDim2.new(0.88,0,0,30) UserLbl.Position = UDim2.new(0.06,0,1,-38)
UserLbl.Text = "👤 " .. LocalPlayer.Name UserLbl.TextColor3 = Color3.fromRGB(140,140,170) UserLbl.BackgroundTransparency = 1 UserLbl.Font = Enum.Font.GothamMedium UserLbl.TextSize = 11 UserLbl.TextXAlignment = Enum.TextXAlignment.Left UserLbl.Parent = Side

-- Content
local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1,-182,1,-86) Scroll.Position = UDim2.new(0,172,0,74)
Scroll.BackgroundTransparency = 1 Scroll.ScrollBarThickness = 3 Scroll.CanvasSize = UDim2.new(0,0,0,650) Scroll.Parent = Main

local Y = 0
local function MakeToggle(name, key, callback)
    local Card = Instance.new("Frame")
    Card.Size = UDim2.new(1,0,0,48) Card.Position = UDim2.new(0,0,0,Y)
    Card.BackgroundColor3 = Color3.fromRGB(22, 23, 36) Card.BorderSizePixel = 0 Card.Parent = Scroll
    local CardC = Instance.new("UICorner") CardC.CornerRadius = UDim.new(0,12) CardC.Parent = Card
    local Lbl = Instance.new("TextLabel")
    Lbl.Size = UDim2.new(0.7,0,1,0) Lbl.Position = UDim2.new(0,14,0,0)
    Lbl.Text = name Lbl.TextColor3 = Color3.fromRGB(255,255,255) Lbl.BackgroundTransparency = 1 Lbl.Font = Enum.Font.GothamBold Lbl.TextSize = 13 Lbl.TextXAlignment = Enum.TextXAlignment.Left Lbl.Parent = Card
    local ToggleBg = Instance.new("TextButton")
    ToggleBg.Size = UDim2.new(0,52,0,26) ToggleBg.Position = UDim2.new(1,-64,0.5,-13)
    ToggleBg.Text = "" ToggleBg.BackgroundColor3 = Color3.fromRGB(45,46,65) ToggleBg.AutoButtonColor = false ToggleBg.Parent = Card
    local TBC = Instance.new("UICorner") TBC.CornerRadius = UDim.new(1,0) TBC.Parent = ToggleBg
    local Dot = Instance.new("Frame")
    Dot.Size = UDim2.new(0,20,0,20) Dot.Position = UDim2.new(0,3,0.5,-10)
    Dot.BackgroundColor3 = Color3.fromRGB(255,255,255) Dot.BorderSizePixel = 0 Dot.Parent = ToggleBg
    local DC = Instance.new("UICorner") DC.CornerRadius = UDim.new(1,0) DC.Parent = Dot

    ToggleBg.MouseButton1Click:Connect(function()
        Covab[key] = not Covab[key]
        if Covab[key] then
            TweenService:Create(ToggleBg, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(124,58,237)}):Play()
            TweenService:Create(Dot, TweenInfo.new(0.2), {Position = UDim2.new(1,-23,0.5,-10)}):Play()
            if callback then task.spawn(callback) end
        else
            TweenService:Create(ToggleBg, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(45,46,65)}):Play()
            TweenService:Create(Dot, TweenInfo.new(0.2), {Position = UDim2.new(0,3,0.5,-10)}):Play()
        end
    end)
    Y = Y + 56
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

print("Covab Premium UI Muncul!")
