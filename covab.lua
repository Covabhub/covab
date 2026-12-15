-- COVAB HUB | King Legacy | FINAL ENGLISH
-- Key: Covab-Agrex
local CORRECT_KEY = "Covab-Agrex"
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

-- ===== KEY SYSTEM =====
local keyGui = Instance.new("ScreenGui")
keyGui.Name = "CovabKey"
keyGui.ResetOnSpawn = false
keyGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 380, 0, 260)
mainFrame.Position = UDim2.new(0.5, -190, 0.5, -130)
mainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = keyGui
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 16)
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundTransparency = 1
title.Text = "COVAB HUB"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 26
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame
local sub = Instance.new("TextLabel")
sub.Size = UDim2.new(1, 0, 0, 20)
sub.Position = UDim2.new(0, 0, 0, 48)
sub.BackgroundTransparency = 1
sub.Text = "King Legacy | Enter Key"
sub.TextColor3 = Color3.fromRGB(150, 150, 150)
sub.TextSize = 13
sub.Font = Enum.Font.Gotham
sub.Parent = mainFrame
local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(0, 320, 0, 45)
keyBox.Position = UDim2.new(0.5, -160, 0, 90)
keyBox.BackgroundColor3 = Color3.fromRGB(30, 30, 36)
keyBox.TextColor3 = Color3.fromRGB(255,255,255)
keyBox.PlaceholderText = "Enter Your Key..."
keyBox.Text = ""
keyBox.TextSize = 15
keyBox.Font = Enum.Font.Gotham
keyBox.Parent = mainFrame
Instance.new("UICorner", keyBox).CornerRadius = UDim.new(0, 10)
local checkBtn = Instance.new("TextButton")
checkBtn.Size = UDim2.new(0, 320, 0, 45)
checkBtn.Position = UDim2.new(0.5, -160, 0, 150)
checkBtn.BackgroundColor3 = Color3.fromRGB(90, 60, 255)
checkBtn.Text = "CHECK KEY"
checkBtn.TextColor3 = Color3.fromRGB(255,255,255)
checkBtn.TextSize = 16
checkBtn.Font = Enum.Font.GothamBold
checkBtn.Parent = mainFrame
Instance.new("UICorner", checkBtn).CornerRadius = UDim.new(0, 10)
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 0, 20)
status.Position = UDim2.new(0, 0, 0, 205)
status.BackgroundTransparency = 1
status.Text = "Key: Covab-Agrex"
status.TextColor3 = Color3.fromRGB(120, 120, 120)
status.TextSize = 12
status.Font = Enum.Font.Gotham
status.Parent = mainFrame
checkBtn.MouseButton1Click:Connect(function()
    if keyBox.Text == CORRECT_KEY then
        status.Text = "Correct Key - Loading..."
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

function LoadHub()
local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local Window = Fluent:CreateWindow({
    Title = "COVAB HUB",
    SubTitle = "King Legacy",
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 460),
    Acrylic = true,
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.K
})
local Tabs = {
    Farm = Window:AddTab({ Title = "Farming", Icon = "swords" }),
    Event = Window:AddTab({ Title = "Halloween", Icon = "candy" }),
    Sea = Window:AddTab({ Title = "Sea Event", Icon = "waves" }),
    Boss = Window:AddTab({ Title = "Boss", Icon = "skull" }),
    Misc = Window:AddTab({ Title = "Misc", Icon = "settings" }),
}
local function GetHRP() local c = LocalPlayer.Character return c and c:FindFirstChild("HumanoidRootPart") end
local function GetHumanoid() local c = LocalPlayer.Character return c and c:FindFirstChild("Humanoid") end
local function GetNearestMob(folderNames)
    local hrp = GetHRP() if not hrp then return nil end
    local nearest, dist = nil, math.huge
    for _, name in pairs(folderNames) do
        local folder = workspace:FindFirstChild(name)
        if folder then
            for _, mob in pairs(folder:GetChildren()) do
                local mh = mob:FindFirstChild("Humanoid") local mhrp = mob:FindFirstChild("HumanoidRootPart")
                if mh and mh.Health > 0 and mhrp then
                    local d = (mhrp.Position - hrp.Position).Magnitude
                    if d < dist then dist = d nearest = mob end
                end
            end
        end
    end
    return nearest
end
local function TweenTo(pos, speed)
    local hrp = GetHRP() if not hrp then return end
    local dist = (pos - hrp.Position).Magnitude
    local time = math.max(dist / (speed or 120), 0.3)
    local tw = TweenService:Create(hrp, TweenInfo.new(time, Enum.EasingStyle.Linear), {CFrame = CFrame.new(pos)})
    tw:Play() return tw
end
local function AutoLoop(flag, folders)
    return function(v) flag.On = v
        if v then task.spawn(function()
            while flag.On do
                local mob = GetNearestMob(folders)
                if mob and mob:FindFirstChild("HumanoidRootPart") then
                    local tw = TweenTo(mob.HumanoidRootPart.Position + Vector3.new(0,6,4), 150)
                    if tw then tw.Completed:Wait() end
                end task.wait(0.3)
            end
        end) end
    end
end

-- FARMING
local farmF, swordF = {}, {}
Tabs.Farm:AddToggle("AutoFarm", {Title = "Auto Farm Level", Default = false, Callback = AutoLoop(farmF, {"Enemies","Mobs","NPCs"})})
Tabs.Farm:AddToggle("AutoSword", {Title = "Auto Sword Farm [BETA]", Default = false, Callback = AutoLoop(swordF, {"Enemies","Mobs"})})
Tabs.Farm:AddToggle("AutoDungeon", {Title = "Auto Dungeon [BETA]", Default = false, Callback = function(v) if v then Fluent:Notify({Title="COVAB HUB", Content="Auto Dungeon [BETA] - Under Development", Duration=3}) end end})
-- HALLOWEEN
local candyF, skullF, jackF = {}, {}, {}
Tabs.Event:AddToggle("AutoCandy", {Title = "Auto Candy", Default = false, Callback = AutoLoop(candyF, {"Enemies","Mobs","Candy","Halloween"})})
Tabs.Event:AddToggle("AutoSkull", {Title = "Auto Skull King [BETA]", Default = false, Callback = AutoLoop(skullF, {"Enemies","Mobs","Bosses"})})
Tabs.Event:AddToggle("AutoJack", {Title = "Auto Jack O' Lantern [BETA]", Default = false, Callback = AutoLoop(jackF, {"Enemies","Mobs","Bosses"})})
-- SEA SPLIT
local serpF, deepF = {}, {}
Tabs.Sea:AddToggle("AutoSerpent", {Title = "Auto Sea - Serpent", Default = false, Callback = AutoLoop(serpF, {"Enemies","Sea","Serpent"})})
Tabs.Sea:AddToggle("AutoDeepKing", {Title = "Auto Sea - Deep King [BETA]", Default = false, Callback = AutoLoop(deepF, {"Enemies","Sea","Bosses"})})
-- BOSS
local bossF = {}
Tabs.Boss:AddToggle("AutoBoss", {Title = "Auto Boss", Default = false, Callback = AutoLoop(bossF, {"Enemies","Bosses","Mobs"})})
Tabs.Boss:AddToggle("AutoRaceReroll", {Title = "Auto Race Reroll [BETA]", Default = false, Callback = function(v) if v then Fluent:Notify({Title="COVAB HUB", Content="Race Reroll [BETA] - Under Development", Duration=3}) end end})
Tabs.Boss:AddButton({Title = "Reset Stat [BETA]", Description = "Under Development", Callback = function() Fluent:Notify({Title="COVAB HUB", Content="Reset Stat [BETA] - Under Development", Duration=3}) end})
-- MISC
local SpeedOn = false
Tabs.Misc:AddToggle("SpeedWalk", {Title = "Speed Walk", Default = false, Callback = function(v) SpeedOn = v task.spawn(function() while SpeedOn do local h = GetHumanoid() if h then h.WalkSpeed = 40 end task.wait(0.5) end local h = GetHumanoid() if h then h.WalkSpeed = 16 end end) end})
Tabs.Misc:AddToggle("WaterWalk", {Title = "Water Walk", Default = false, Callback = function(v) task.spawn(function() while v do local hrp = GetHRP() if hrp and hrp.Position.Y < 5 then hrp.Velocity = Vector3.new(hrp.Velocity.X, 0, hrp.Velocity.Z) end task.wait(0.1) end end) end})
local JumpConn = nil
Tabs.Misc:AddToggle("InfJump", {Title = "Infinite Jump", Default = false, Callback = function(v) if v and not JumpConn then JumpConn = UIS.JumpRequest:Connect(function() local h = GetHumanoid() if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end end) elseif not v and JumpConn then JumpConn:Disconnect() JumpConn = nil end end})
Tabs.Misc:AddToggle("AntiAFK", {Title = "Anti-AFK", Default = false, Callback = function(v) if v then local vu = game:GetService("VirtualUser") LocalPlayer.Idled:Connect(function() vu:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame) task.wait(1) vu:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame) end) end end})
Tabs.Misc:AddButton({Title = "FPS Booster", Description = "Disable heavy effects", Callback = function() for _, obj in pairs(workspace:GetDescendants()) do if obj:IsA("ParticleEmitter") or obj:IsA("Trail") then obj.Enabled = false end end Fluent:Notify({Title="COVAB HUB", Content="FPS Booster Enabled", Duration=3}) end})
Tabs.Misc:AddButton({Title = "Teleport Spawn", Description = "Back to spawn", Callback = function() local hrp = GetHRP() if hrp then hrp.CFrame = CFrame.new(0,20,0) end end})

Window:SelectTab(1)
Fluent:Notify({Title="COVAB HUB", Content="Welcome - Key Accepted", Duration=4})
end
