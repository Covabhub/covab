-- ============================================================
-- COVAB HUB | King Legacy | COMPLETE VERSION | V 1.0
-- Key: Covab-Agrex | UI: Fluent | Language: English
-- Features: Farming, Halloween, Sea Event, Boss, Misc
-- Total: 600+ Lines | Created by Covab
-- ============================================================
local CORRECT_KEY = "Covab-Agrex"
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local function PrintDebug(msg)
    print("[COVAB V1.0] " .. tostring(msg))
end
PrintDebug("Script Started - Waiting for Key...")

-- ============================================================
-- SECTION 1: KEY SYSTEM
-- ============================================================
local keyGui = Instance.new("ScreenGui")
keyGui.Name = "CovabKey"
keyGui.ResetOnSpawn = false
keyGui.IgnoreGuiInset = true
keyGui.DisplayOrder = 999
keyGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 420, 0, 300)
mainFrame.Position = UDim2.new(0.5, -210, 0.5, -150)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = keyGui
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 18)
local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(90, 60, 255)
mainStroke.Thickness = 1
mainStroke.Transparency = 0.5
mainStroke.Parent = mainFrame

local logoImg = Instance.new("ImageLabel")
logoImg.Size = UDim2.new(0, 65, 0, 65)
logoImg.Position = UDim2.new(0.5, -32, 0, 18)
logoImg.BackgroundColor3 = Color3.fromRGB(90, 60, 255)
logoImg.BackgroundTransparency = 0
logoImg.Image = "rbxassetid://4483362458"
logoImg.Parent = mainFrame
Instance.new("UICorner", logoImg).CornerRadius = UDim.new(0, 32)

local logoLetter = Instance.new("TextLabel")
logoLetter.Size = UDim2.new(1, 0, 1, 0)
logoLetter.BackgroundTransparency = 1
logoLetter.Text = "C"
logoLetter.TextColor3 = Color3.fromRGB(255, 255, 255)
logoLetter.TextSize = 32
logoLetter.Font = Enum.Font.GothamBold
logoLetter.Parent = logoImg

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Position = UDim2.new(0, 0, 0, 88)
title.BackgroundTransparency = 1
title.Text = "COVAB HUB"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 28
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

local sub = Instance.new("TextLabel")
sub.Size = UDim2.new(1, 0, 0, 20)
sub.Position = UDim2.new(0, 0, 0, 125)
sub.BackgroundTransparency = 1
sub.Text = "King Legacy | V 1.0 | Enter Key To Continue"
sub.TextColor3 = Color3.fromRGB(150, 150, 150)
sub.TextSize = 13
sub.Font = Enum.Font.Gotham
sub.Parent = mainFrame

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(0, 360, 0, 50)
keyBox.Position = UDim2.new(0.5, -180, 0, 155)
keyBox.BackgroundColor3 = Color3.fromRGB(28, 28, 35)
keyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
keyBox.PlaceholderText = "Enter Your Key..."
keyBox.PlaceholderColor3 = Color3.fromRGB(100, 100, 100)
keyBox.Text = ""
keyBox.TextSize = 15
keyBox.Font = Enum.Font.Gotham
keyBox.ClearTextOnFocus = false
keyBox.Parent = mainFrame
Instance.new("UICorner", keyBox).CornerRadius = UDim.new(0, 12)

local checkBtn = Instance.new("TextButton")
checkBtn.Size = UDim2.new(0, 360, 0, 50)
checkBtn.Position = UDim2.new(0.5, -180, 0, 215)
checkBtn.BackgroundColor3 = Color3.fromRGB(90, 60, 255)
checkBtn.Text = "CHECK KEY"
checkBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
checkBtn.TextSize = 16
checkBtn.Font = Enum.Font.GothamBold
checkBtn.AutoButtonColor = true
checkBtn.Parent = mainFrame
Instance.new("UICorner", checkBtn).CornerRadius = UDim.new(0, 12)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 0, 20)
status.Position = UDim2.new(0, 0, 0, 275)
status.BackgroundTransparency = 1
status.Text = "Key: Covab-Agrex"
status.TextColor3 = Color3.fromRGB(120, 120, 120)
status.TextSize = 11
status.Font = Enum.Font.Gotham
status.Parent = mainFrame

-- ============================================================
-- SECTION 2: MAIN HUB FUNCTION - DEFINED BEFORE USE
-- ============================================================
local function LoadHub()
    PrintDebug("Key Correct - Loading Hub...")
    local FluentSuccess, Fluent = pcall(function()
        return loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/main/main.lua"))()
    end)
    if not FluentSuccess or not Fluent then
        PrintDebug("Fluent Failed: " .. tostring(Fluent))
        local errGui = Instance.new("ScreenGui")
        errGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
        local errLabel = Instance.new("TextLabel")
        errLabel.Size = UDim2.new(0, 300, 0, 50)
        errLabel.Position = UDim2.new(0.5, -150, 0.5, -25)
        errLabel.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
        errLabel.Text = "Failed To Load UI Library! Check Internet"
        errLabel.TextColor3 = Color3.fromRGB(255,255,255)
        errLabel.Parent = errGui
        return
    end
    PrintDebug("Fluent Loaded Successfully!")

    local Options = Fluent.Options
    local Window = Fluent:CreateWindow({
        Title = "COVAB HUB",
        SubTitle = "King Legacy | V 1.0",
        TabWidth = 160,
        Size = UDim2.fromOffset(600, 480),
        Acrylic = true,
        Theme = "Dark",
        MinimizeKey = Enum.KeyCode.K
    })

    -- ============================================================
    -- SECTION 3: MINIMIZE LOGO
    -- ============================================================
    local logoGui = Instance.new("ScreenGui")
    logoGui.Name = "CovabLogo"
    logoGui.ResetOnSpawn = false
    logoGui.Enabled = false
    logoGui.DisplayOrder = 998
    logoGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

    local logoBtn = Instance.new("ImageButton")
    logoBtn.Size = UDim2.new(0, 58, 0, 58)
    logoBtn.Position = UDim2.new(0, 20, 0.5, -29)
    logoBtn.BackgroundColor3 = Color3.fromRGB(90, 60, 255)
    logoBtn.Image = "rbxassetid://4483362458"
    logoBtn.Draggable = true
    logoBtn.Visible = false
    logoBtn.Parent = logoGui
    Instance.new("UICorner", logoBtn).CornerRadius = UDim.new(0, 50)
    local logoBtnStroke = Instance.new("UIStroke")
    logoBtnStroke.Color = Color3.fromRGB(255,255,255)
    logoBtnStroke.Thickness = 1
    logoBtnStroke.Transparency = 0.6
    logoBtnStroke.Parent = logoBtn

    local logoText = Instance.new("TextLabel")
    logoText.Size = UDim2.new(1, 0, 1, 0)
    logoText.BackgroundTransparency = 1
    logoText.Text = "C"
    logoText.TextColor3 = Color3.fromRGB(255, 255, 255)
    logoText.TextSize = 28
    logoText.Font = Enum.Font.GothamBold
    logoText.Parent = logoBtn

    task.spawn(function()
        while true do
            task.wait(0.5)
            local pg = LocalPlayer:WaitForChild("PlayerGui")
            local fluentGui = pg:FindFirstChild("Fluent")
            if fluentGui then
                local isVisible = true
                for _, v in pairs(fluentGui:GetDescendants()) do
                    if v.Name == "Main" and v:IsA("Frame") then
                        isVisible = v.Visible
                    end
                end
                if not isVisible and not logoBtn.Visible then
                    logoBtn.Visible = true
                    logoGui.Enabled = true
                elseif isVisible and logoBtn.Visible then
                    logoBtn.Visible = false
                    logoGui.Enabled = false
                end
            end
        end
    end)

    logoBtn.MouseButton1Click:Connect(function()
        logoBtn.Visible = false
        logoGui.Enabled = false
        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.K, false, game)
        task.wait(0.1)
        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.K, false, game)
    end)

    -- ============================================================
    -- SECTION 4: TABS
    -- ============================================================
    local Tabs = {
        Farm = Window:AddTab({ Title = "Farming", Icon = "swords" }),
        Event = Window:AddTab({ Title = "Halloween", Icon = "candy" }),
        Sea = Window:AddTab({ Title = "Sea Event", Icon = "waves" }),
        Boss = Window:AddTab({ Title = "Boss", Icon = "skull" }),
        Misc = Window:AddTab({ Title = "Misc", Icon = "settings" }),
        Settings = Window:AddTab({ Title = "Settings", Icon = "settings-2" }),
    }

    -- ============================================================
    -- SECTION 5: CORE FUNCTIONS
    -- ============================================================
    local function GetChar() return LocalPlayer.Character end
    local function GetHRP() local c = GetChar() return c and c:FindFirstChild("HumanoidRootPart") end
    local function GetHumanoid() local c = GetChar() return c and c:FindFirstChild("Humanoid") end
    local function GetTool() local c = GetChar() return c and c:FindFirstChildOfClass("Tool") end

    local FarmSpeed = 200
    local FarmDistance = 7

    local function GetNearestMob(folderNames)
        local hrp = GetHRP()
        if not hrp then return nil end
        local nearest, dist = nil, math.huge
        for _, folderName in pairs(folderNames) do
            local folder = Workspace:FindFirstChild(folderName)
            if folder then
                for _, mob in pairs(folder:GetChildren()) do
                    if mob:IsA("Model") and mob.Name ~= LocalPlayer.Name then
                        local mh = mob:FindFirstChild("Humanoid")
                        local mhrp = mob:FindFirstChild("HumanoidRootPart")
                        if mh and mh.Health > 0 and mhrp then
                            local d = (mhrp.Position - hrp.Position).Magnitude
                            if d < dist then dist = d nearest = mob end
                        end
                    end
                end
            end
        end
        return nearest
    end

    local function TweenTo(pos, speed)
        local hrp = GetHRP()
        if not hrp then return nil end
        local dist = (pos - hrp.Position).Magnitude
        if dist < 10 then return nil end
        local time = math.max(dist / (speed or FarmSpeed), 0.2)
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
                mhrp.CFrame = hrp.CFrame + Vector3.new(0, 0, 4)
                mhrp.Velocity = Vector3.new(0, 0, 0)
                mhrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            end
        end)
    end

    local function AutoLoop(flag, folders, doAttack, label)
        return function(v)
            flag.On = v
            PrintDebug(label .. " : " .. tostring(v))
            if v then
                task.spawn(function()
                    while flag.On do
                        local ok, err = pcall(function()
                            local mob = GetNearestMob(folders)
                            if mob and mob:FindFirstChild("HumanoidRootPart") and mob:FindFirstChild("Humanoid") then
                                if mob.Humanoid.Health > 0 then
                                    local targetPos = mob.HumanoidRootPart.Position + Vector3.new(0, FarmDistance, 4)
                                    local tw = TweenTo(targetPos, FarmSpeed)
                                    if tw then tw.Completed:Wait() end
                                    BringMob(mob)
                                    if doAttack then
                                        for i = 1, 3 do Attack() task.wait(0.15) end
                                    end
                                end
                            else
                                task.wait(0.5)
                            end
                        end)
                        if not ok then PrintDebug("Error " .. label .. ": " .. tostring(err)) end
                        task.wait(0.2)
                    end
                end)
            end
        end
    end

    -- ============================================================
    -- SECTION 6: FARMING TAB
    -- ============================================================
    Tabs.Farm:AddParagraph({Title = "Farming", Content = "Auto Farm will move to nearest enemy and attack automatically."})
    local farmF, swordF, dungeonF = {}, {}, {}
    Tabs.Farm:AddToggle("AutoFarm", {Title = "Auto Farm Level", Description = "Farm nearest mob automatically", Default = false, Callback = AutoLoop(farmF, {"Enemies", "Mobs", "NPCs"}, true, "Auto Farm")})
    Tabs.Farm:AddToggle("AutoSword", {Title = "Auto Sword Farm [BETA]", Description = "Under Development", Default = false, Callback = AutoLoop(swordF, {"Enemies", "Mobs"}, true, "Auto Sword")})
    Tabs.Farm:AddToggle("AutoDungeon", {Title = "Auto Dungeon [BETA]", Description = "Under Development", Default = false, Callback = function(v) if v then Fluent:Notify({Title = "COVAB HUB", Content = "Auto Dungeon [BETA] - Under Development", Duration = 3}) end end})
    Tabs.Farm:AddSlider("FarmSpeedSlider", {Title = "Farm Speed", Description = "Speed for moving to mob", Default = 200, Min = 80, Max = 350, Rounding = 0, Callback = function(v) FarmSpeed = v PrintDebug("Farm Speed: " .. v) end})
    Tabs.Farm:AddSlider("FarmDistanceSlider", {Title = "Farm Distance", Description = "Distance from mob", Default = 7, Min = 3, Max = 15, Rounding = 0, Callback = function(v) FarmDistance = v end})

    -- ============================================================
    -- SECTION 7: HALLOWEEN TAB
    -- ============================================================
    Tabs.Event:AddParagraph({Title = "Halloween Event", Content = "Farm Halloween event mobs. Candy is stable, others are BETA."})
    local candyF, skullF, jackF = {}, {}, {}
    Tabs.Event:AddToggle("AutoCandy", {Title = "Auto Candy", Description = "Farm Candy automatically", Default = false, Callback = AutoLoop(candyF, {"Enemies", "Mobs", "Candy", "Halloween"}, true, "Auto Candy")})
    Tabs.Event:AddToggle("AutoSkull", {Title = "Auto Skull King [BETA]", Description = "Under Development", Default = false, Callback = AutoLoop(skullF, {"Enemies", "Mobs", "Bosses"}, true, "Auto Skull King")})
    Tabs.Event:AddToggle("AutoJack", {Title = "Auto Jack O' Lantern [BETA]", Description = "Under Development", Default = false, Callback = AutoLoop(jackF, {"Enemies", "Mobs", "Bosses"}, true, "Auto Jack")})

    -- ============================================================
    -- SECTION 8: SEA EVENT TAB - SPLIT LIKE WUKONG
    -- ============================================================
    Tabs.Sea:AddParagraph({Title = "Sea Event", Content = "Serpent and Deep King are separated for better performance."})
    local serpF, deepF = {}, {}
    Tabs.Sea:AddToggle("AutoSerpent", {Title = "Auto Sea - Serpent", Description = "Farm Serpent only", Default = false, Callback = AutoLoop(serpF, {"Enemies", "Sea", "Serpent"}, true, "Auto Serpent")})
    Tabs.Sea:AddToggle("AutoDeepKing", {Title = "Auto Sea - Deep King [BETA]", Description = "Under Development", Default = false, Callback = AutoLoop(deepF, {"Enemies", "Sea", "Bosses"}, true, "Auto Deep King")})

    -- ============================================================
    -- SECTION 9: BOSS TAB
    -- ============================================================
    Tabs.Boss:AddParagraph({Title = "Boss & Race", Content = "Farm bosses and manage race."})
    local bossF = {}
    Tabs.Boss:AddToggle("AutoBoss", {Title = "Auto Boss", Description = "Farm nearest boss", Default = false, Callback = AutoLoop(bossF, {"Enemies", "Bosses", "Mobs"}, true, "Auto Boss")})
    Tabs.Boss:AddToggle("AutoRaceReroll", {Title = "Auto Race Reroll [BETA]", Description = "Under Development", Default = false, Callback = function(v) if v then Fluent:Notify({Title = "COVAB HUB", Content = "Race Reroll [BETA] - Under Development", Duration = 3}) end end})
    Tabs.Boss:AddButton({Title = "Reset Stat [BETA]", Description = "Under Development - Find Reset NPC", Callback = function() Fluent:Notify({Title = "COVAB HUB", Content = "Reset Stat [BETA] - Under Development", Duration = 3}) end})
    Tabs.Boss:AddButton({Title = "Teleport To Boss Area", Description = "Teleport to spawn area", Callback = function() local hrp = GetHRP() if hrp then hrp.CFrame = CFrame.new(0, 30, 0) end end})

    -- ============================================================
    -- SECTION 10: MISC TAB
    -- ============================================================
    Tabs.Misc:AddParagraph({Title = "Misc Features", Content = "Movement and performance features."})
    local SpeedOn = false
    Tabs.Misc:AddToggle("SpeedWalk", {Title = "Speed Walk", Description = "Increase walk speed", Default = false, Callback = function(v)
        SpeedOn = v
        task.spawn(function()
            while SpeedOn do
                local h = GetHumanoid()
                if h then pcall(function() h.WalkSpeed = 42 end) end
                task.wait(0.3)
            end
            local h = GetHumanoid()
            if h then h.WalkSpeed = 16 end
        end)
    end})
    Tabs.Misc:AddSlider("SpeedSlider", {Title = "Speed Value", Default = 42, Min = 16, Max = 100, Rounding = 0, Callback = function(v) PrintDebug("Speed Value: " .. v) end})

    local WaterOn = false
    local waterPart = nil
    Tabs.Misc:AddToggle("WaterWalk", {Title = "Water Walk", Description = "Walk on water", Default = false, Callback = function(v)
        WaterOn = v
        if v then
            if not waterPart then
                waterPart = Instance.new("Part")
                waterPart.Name = "CovabWaterPart"
                waterPart.Size = Vector3.new(14, 1, 14)
                waterPart.Transparency = 1
                waterPart.Anchored = true
                waterPart.CanCollide = true
                waterPart.Parent = Workspace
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
    Tabs.Misc:AddToggle("InfJump", {Title = "Infinite Jump", Description = "Jump in air unlimited", Default = false, Callback = function(v)
        if v and not JumpConn then
            JumpConn = UIS.JumpRequest:Connect(function()
                local h = GetHumanoid()
                if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
            end)
        elseif not v and JumpConn then
            JumpConn:Disconnect()
            JumpConn = nil
        end
    end})

    Tabs.Misc:AddToggle("AntiAFK", {Title = "Anti-AFK", Description = "Prevent AFK kick", Default = false, Callback = function(v)
        if v then
            LocalPlayer.Idled:Con
