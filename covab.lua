-- ============================================
-- COVAB HUB | King Legacy | FULL VERSION
-- Key: Covab-Agrex | UI: Fluent | Version: 1.0
-- ============================================
local CORRECT_KEY = "Covab-Agrex"
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")

local function PrintDebug(msg) print("[COVAB] " .. tostring(msg)) end

-- ===== KEY SYSTEM =====
local keyGui = Instance.new("ScreenGui")
keyGui.Name = "CovabKey"
keyGui.ResetOnSpawn = false
keyGui.IgnoreGuiInset = true
keyGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 400, 0, 280)
mainFrame.Position = UDim2.new(0.5, -200, 0.5, -140)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = keyGui
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 18)

local logoImg = Instance.new("ImageLabel")
logoImg.Size = UDim2.new(0, 60, 0, 60)
logoImg.Position = UDim2.new(0.5, -30, 0, 15)
logoImg.BackgroundTransparency = 1
logoImg.Image = "rbxassetid://4483362458"
logoImg.Parent = mainFrame
Instance.new("UICorner", logoImg).CornerRadius = UDim.new(0, 30)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Position = UDim2.new(0, 0, 0, 78)
title.BackgroundTransparency = 1
title.Text = "COVAB HUB"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 28
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

local sub = Instance.new("TextLabel")
sub.Size = UDim2.new(1, 0, 0, 20)
sub.Position = UDim2.new(0, 0, 0, 115)
sub.BackgroundTransparency = 1
sub.Text = "King Legacy | Enter Key To Continue"
sub.TextColor3 = Color3.fromRGB(150, 150, 150)
sub.TextSize = 13
sub.Font = Enum.Font.Gotham
sub.Parent = mainFrame

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(0, 340, 0, 48)
keyBox.Position = UDim2.new(0.5, -170, 0, 145)
keyBox.BackgroundColor3 = Color3.fromRGB(28, 28, 35)
keyBox.TextColor3 = Color3.fromRGB(255,255,255)
keyBox.PlaceholderText = "Enter Your Key..."
keyBox.PlaceholderColor3 = Color3.fromRGB(100,100,100)
keyBox.Text = ""
keyBox.TextSize = 15
keyBox.Font = Enum.Font.Gotham
keyBox.Parent = mainFrame
Instance.new("UICorner", keyBox).CornerRadius = UDim.new(0, 12)

local checkBtn = Instance.new("TextButton")
checkBtn.Size = UDim2.new(0, 340, 0, 48)
checkBtn.Position = UDim2.new(0.5, -170, 0, 205)
checkBtn.BackgroundColor3 = Color3.fromRGB(90, 60, 255)
checkBtn.Text = "CHECK KEY"
checkBtn.TextColor3 = Color3.fromRGB(255,255,255)
checkBtn.TextSize = 16
checkBtn.Font = Enum.Font.GothamBold
checkBtn.Parent = mainFrame
Instance.new("UICorner", checkBtn).CornerRadius = UDim.new(0, 12)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 0, 20)
status.Position = UDim2.new(0, 0, 0, 258)
status.BackgroundTransparency = 1
status.Text = "Key: Covab-Agrex"
status.TextColor3 = Color3.fromRGB(120, 120, 120)
status.TextSize = 11
status.Font = Enum.Font.Gotham
status.Parent = mainFrame

checkBtn.MouseButton1Click:Connect(function()
    if keyBox.Text == CORRECT_KEY then
        status.Text = "Correct Key - Loading Covab Hub..."
        status.TextColor3 = Color3.fromRGB(0, 255, 120)
        task.wait(0.5)
        keyGui:Destroy()
        LoadHub()
    else
        status.Text = "Wrong Key! Try Again"
        status.TextColor3 = Color3.fromRGB(255, 80, 80)
        keyBox.Text = ""
    end
end)

-- ===== MAIN HUB =====
function LoadHub()
local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local Window = Fluent:CreateWindow({
    Title = "COVAB HUB",
    SubTitle = "King Legacy | V 1.0",
    TabWidth = 160,
    Size = UDim2.fromOffset(600, 480),
    Acrylic = true,
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.K
})

-- ===== MINIMIZE LOGO =====
local logoGui = Instance.new("ScreenGui")
logoGui.Name = "CovabLogo"
logoGui.ResetOnSpawn = false
logoGui.Enabled = false
logoGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local logoBtn = Instance.new("ImageButton")
logoBtn.Size = UDim2.new(0, 55, 0, 55)
logoBtn.Position = UDim2.new(0, 20, 0.5, -27)
logoBtn.BackgroundColor3 = Color3.fromRGB(90, 60, 255)
logoBtn.Image = "rbxassetid://4483362458"
logoBtn.Draggable = true
logoBtn.Visible = false
logoBtn.Parent = logoGui
Instance.new("UICorner", logoBtn).CornerRadius = UDim.new(0, 50)
local logoText = Instance.new("TextLabel")
logoText.Size = UDim2.new(1, 0, 1, 0)
logoText.BackgroundTransparency = 1
logoText.Text = "C"
logoText.TextColor3 = Color3.fromRGB(255,255,255)
logoText.TextSize = 26
logoText.Font = Enum.Font.GothamBold
logoText.Parent = logoBtn

task.spawn(function()
    while true do
        task.wait(0.5)
        local playerGui = LocalPlayer:WaitForChild("PlayerGui")
        local fluentGui = playerGui:FindFirstChild("Fluent")
        if fluentGui then
            local isVisible = false
            for _, v in pairs(fluentGui:GetDescendants()) do
                if v.Name == "Main" and v:IsA("Frame") then isVisible = v.Visible end
            end
            if not isVisible and not logoBtn.Visible then
                logoBtn.Visible = true logoGui.Enabled = true
            elseif isVisible and logoBtn.Visible then
                logoBtn.Visible = false logoGui.Enabled = false
            end
        end
    end
end)
logoBtn.MouseButton1Click:Connect(function()
    logoBtn.Visible = false logoGui.Enabled = false
    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.K, false, game)
    task.wait(0.1)
    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.K, false, game)
end)

local Tabs = {
    Farm = Window:AddTab({ Title = "Farming", Icon = "swords" }),
    Event = Window:AddTab({ Title = "Halloween", Icon = "candy" }),
    Sea = Window:AddTab({ Title = "Sea Event", Icon = "waves" }),
    Boss = Window:AddTab({ Title = "Boss", Icon = "skull" }),
    Misc = Window:AddTab({ Title = "Misc", Icon = "settings" }),
}

local function GetChar() return LocalPlayer.Character end
local function GetHRP() local c = GetChar() return c and c:FindFirstChild("HumanoidRootPart") end
local function GetHumanoid() local c = GetChar() return c and c:FindFirstChild("Humanoid") end
local function GetTool() local c = GetChar() return c and c:FindFirstChildOfClass("Tool") end

local function GetNearestMob(folderNames)
    local hrp = GetHRP() if not hrp then return nil end
    local nearest, dist = nil, math.huge
    local searchIn = {}
    for _, name in pairs(folderNames) do
        local f = workspace:FindFirstChild(name)
        if f then table.insert(searchIn, f) end
    end
    if #searchIn == 0 then searchIn = {workspace} end
    for _, folder in pairs(searchIn) do
        for _, mob in pairs(folder:GetDescendants()) do
            if mob:IsA("Model") then
                local mh = mob:FindFirstChild("Humanoid")
                local mhrp = mob:FindFirstChild("HumanoidRootPart")
                if mh and mh.Health > 0 and mhrp and mob.Name ~= LocalPlayer.Name then
                    local d = (mhrp.Position - hrp.Position).Magnitude
                    if d < dist then dist = d nearest = mob end
                end
            end
        end
    end
    return nearest
end

local function TweenTo(pos, speed)
    local hrp = GetHRP() if not hrp then return nil end
    local dist = (pos - hrp.Position).Magnitude
    if dist < 8 then return nil end
    local time = math.max(dist / (speed or 180), 0.2)
    local tw = TweenService:Create(hrp, TweenInfo.new(time, Enum.EasingStyle.Linear), {CFrame = CFrame.new(pos)})
    tw:Play()
    return tw
end

local function Attack()
    pcall(function()
        VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
        task.wait(0.05)
        VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
        local tool = GetTool()
        if tool then tool:Activate() end
    end)
end

local function BringMob(mob)
    pcall(function()
        local mhrp = mob:FindFirstChild("HumanoidRootPart")
        local hrp = GetHRP()
        if mhrp and hrp then
            mhrp.CFrame = hrp.CFrame + Vector3.new(0, 0, 3)
            mhrp.Velocity = Vector3.new(0,0,0)
        end
    end)
end

local function AutoLoop(flag, folders, doAttack)
    return function(v)
        flag.On = v
        PrintDebug("AutoLoop " .. tostring(v))
        if v then task.spawn(function()
            while flag.On do
                local ok, err = pcall(function()
                    local mob = GetNearestMob(folders)
                    if mob and mob:FindFirstChild("HumanoidRootPart") and mob:FindFirstChild("Humanoid") then
                        if mob.Humanoid.Health > 0 then
                            local targetPos = mob.HumanoidRootPart.Position + Vector3.new(0, 7, 4)
                            local tw = TweenTo(targetPos, 200)
                            if tw then tw.Completed:Wait() end
                            BringMob(mob)
                            if doAttack then
                                for i=1,3 do Attack() task.wait(0.15) end
                            end
                        end
                    end
                end)
                if not ok then PrintDebug("Error: " .. tostring(err)) end
                task.wait(0.25)
            end
        end) end
    end
end

-- FARMING
local farmF, swordF = {}, {}
Tabs.Farm:AddToggle("AutoFarm", {Title = "Auto Farm Level", Default = false, Callback = AutoLoop(farmF, {"Enemies","Mobs","NPCs","Workspace"}, true)})
Tabs.Farm:AddToggle("AutoSword", {Title = "Auto Sword Farm [BETA]", Default = false, Callback = AutoLoop(swordF, {"Enemies","Mobs"}, true)})
Tabs.Farm:AddToggle("AutoDungeon", {Title = "Auto Dungeon [BETA]", Default = false, Callback = function(v) if v then Fluent:Notify({Title="COVAB HUB", Content="Auto Dungeon [BETA] - Under Development", Duration=3}) end end})
Tabs.Farm:AddSlider("FarmSpeed", {Title = "Farm Speed", Default = 200, Min = 80, Max = 300, Rounding = 0, Callback = function(v) PrintDebug("Farm Speed: "..v) end})

-- HALLOWEEN
local candyF, skullF, jackF = {}, {}, {}
Tabs.Event:AddToggle("AutoCandy", {Title = "Auto Candy", Default = false, Callback = AutoLoop(candyF, {"Enemies","Mobs","Candy","Halloween","Workspace"}, true)})
Tabs.Event:AddToggle("AutoSkull", {Title = "Auto Skull King [BETA]", Default = false, Callback = AutoLoop(skullF, {"Enemies","Mobs","Bosses","Workspace"}, true)})
Tabs.Event:AddToggle("AutoJack", {Title = "Auto Jack O' Lantern [BETA]", Default = false, Callback = AutoLoop(jackF, {"Enemies","Mobs","Bosses","Workspace"}, true)})

-- SEA
local serpF, deepF = {}, {}
Tabs.Sea:AddToggle("AutoSerpent", {Title = "Auto Sea - Serpent", Default = false, Callback = AutoLoop(serpF, {"Enemies","Sea","Serpent","Workspace"}, true)})
Tabs.Sea:AddToggle("AutoDeepKing", {Title = "Auto Sea - Deep King [BETA]", Default = false, Callback = AutoLoop(deepF, {"Enemies","Sea","Bosses","Workspace"}, true)})

-- BOSS
local bossF = {}
Tabs.Boss:AddToggle("AutoBoss", {Title = "Auto Boss", Default = false, Callback = AutoLoop(bossF, {"Enemies","Bosses","Mobs","Workspace"}, true)})
Tabs.Boss:AddToggle("AutoRaceReroll", {Title = "Auto Race Reroll [BETA]", Default = false, Callback = function(v) if v then Fluent:Notify({Title="COVAB HUB", Content="Race Reroll [BETA] - Under Development", Duration=3}) end end})
Tabs.Boss:AddButton({Title = "Reset Stat [BETA]", Description = "Under Development", Callback = function() Fluent:Notify({Title="COVAB HUB", Content="Reset Stat [BETA] - Under Development", Duration=3}) end})

-- MISC
local SpeedOn = false
Tabs.Misc:AddToggle("SpeedWalk", {Title = "Speed Walk", Default = false, Callback = function(v)
    SpeedOn = v
    task.spawn(function()
        while SpeedOn do
            local h = GetHumanoid()
            if h then pcall(function() h.WalkSpeed = 42 end) end
            task.wait(0.3)
        end
        local h = GetHumanoid() if h then h.WalkSpeed = 16 end
    end)
end})

local WaterOn = false
local waterPart = nil
Tabs.Misc:AddToggle("WaterWalk", {Title = "Water Walk", Default = false, Callback = function(v)
    WaterOn = v
    if v then
        if not waterPart then
            waterPart = Instance.new("Part")
            waterPart.Size = Vector3.new(12, 1, 12)
            waterPart.Transparency = 1
            waterPart.Anchored = true
            waterPart.CanCollide = true
            waterPart.Parent = workspace
        end
        task.spawn(function()
            while WaterOn do
                local hrp = GetHRP()
                if hrp and waterPart then
                    waterPart.CFrame = CFrame.new(hrp.Position.X, 2, hrp.Position.Z)
                end
                task.wait(0.05)
            end
        end)
    else
        if waterPart then waterPart:Destroy() waterPart = nil end
    end
end})

local JumpConn = nil
Tabs.Misc:AddToggle("InfJump", {Title = "Infinite Jump", Default = false, Callback = function(v)
    if v and not JumpConn then
        JumpConn = UIS.JumpRequest:Connect(function()
            local h = GetHumanoid()
            if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
        end)
    elseif not v and JumpConn then JumpConn:Disconnect() JumpConn = nil end
end})

Tabs.Misc:AddToggle("AntiAFK", {Title = "Anti-AFK", Default = false, Callback = function(v)
    if v then
        LocalPlayer.Idled:Connect(function()
            VirtualUser:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
            task.wait(1)
            VirtualUser:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
        end)
    end
end})

Tabs.Misc:AddButton({Title = "FPS Booster", Description = "Disable heavy effects", Callback = function()
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Smoke") or obj:IsA("Fire") then pcall(function() obj.Enabled = false end) end
        if obj:IsA("Decal") then pcall(function() obj.Transparency = 1 end) end
    end
    Fluent:Notify({Title="COVAB HUB", Content="FPS Booster Enabled", Duration=3})
end})

Tabs.Misc:AddButton({Title = "Teleport Spawn", Description = "Back to spawn", Callback = function()
    local hrp = GetHRP() if hrp then hrp.CFrame = CFrame.new(0, 30, 0) end
end})

Window:SelectTab(1)
Fluent:Notify({Title="COVAB HUB", Content="Welcome - Key Accepted | V 1.0", Duration=4})
PrintDebug("Covab Hub Loaded - V 1.0")
end
