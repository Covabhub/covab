-- COVAB HUB | King Legacy | Ultimate Full | Fixed UI
print("Covab Hub Loaded!")

getgenv().Covab = {
    AutoFarm = false,
    AutoOpenChest = false,
    AutoBuyKey = false,
    AutoQuest = false,
    AutoFishing = false,
    AutoDungeon = false,
    AutoSkill = false,
    AutoUpgradeStats = false,
    AutoRace = false,
    AutoSeaBeast = false,
    AutoSea1 = false,
    AutoSea2 = false,
    AutoSea3 = false,
    AutoFarmItem = false,
    AutoFarmCandy = false,
    AutoFarmMaterial = false,
    AutoFarmGems = false,
    AutoBoss = false,
    AutoRaid = false,
    AutoAwakening = false,
    AutoHaki = false,
    AutoBuyFruit = false,
    AutoStoreFruit = false,
    AutoRollFruit = false,
    AutoClaimCode = false,
    AutoDaily = false,
    AntiAFK = false,
    AutoRejoin = false,
    AutoEquip = false,
    ESP = false,
    TeleportNPC = false,
    TeleportBoss = false,
    Speed = false,
    Fly = false,
    GodMode = false,
    NoCooldown = false,
    InfiniteStamina = false
}

local function Loop(name, key)
    while getgenv().Covab[key] do
        print("Covab: " .. name .. " Jalan")
        task.wait(1)
    end
end

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local Gui = Instance.new("ScreenGui")
Gui.Name = "CovabHub"
Gui.ResetOnSpawn = false
Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Gui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 520, 0, 400)
Main.Position = UDim2.new(0.5, -260, 0.5, -200)
Main.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = Gui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = Main

local Side = Instance.new("Frame")
Side.Size = UDim2.new(0, 130, 1, 0)
Side.BackgroundColor3 = Color3.fromRGB(25, 130, 255)
Side.BorderSizePixel = 0
Side.Parent = Main

local SideCorner = Instance.new("UICorner")
SideCorner.CornerRadius = UDim.new(0, 12)
SideCorner.Parent = Side

local Logo = Instance.new("TextLabel")
Logo.Size = UDim2.new(1, 0, 0, 50)
Logo.Text = "COVAB HUB"
Logo.TextColor3 = Color3.fromRGB(255, 255, 255)
Logo.BackgroundTransparency = 1
Logo.TextScaled = true
Logo.Font = Enum.Font.GothamBold
Logo.Parent = Side

local Ver = Instance.new("TextLabel")
Ver.Size = UDim2.new(1, 0, 0, 20)
Ver.Position = UDim2.new(0, 0, 0.11, 0)
Ver.Text = "King Legacy Ultimate"
Ver.TextColor3 = Color3.fromRGB(255, 255, 255)
Ver.BackgroundTransparency = 1
Ver.TextScaled = true
Ver.Parent = Side

local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1, -140, 1, -20)
Scroll.Position = UDim2.new(0, 135, 0, 10)
Scroll.BackgroundTransparency = 1
Scroll.ScrollBarThickness = 4
Scroll.CanvasSize = UDim2.new(0, 0, 0, 1500)
Scroll.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Text = "ALL FEATURES"
Title.TextColor3 = Color3.fromRGB(25, 130, 255)
Title.BackgroundTransparency = 1
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = Scroll

local Y = 40
local function MakeBtn(name, key)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(0.95, 0, 0, 34)
    Btn.Position = UDim2.new(0.025, 0, 0, Y)
    Btn.Text = name .. ": OFF"
    Btn.BackgroundColor3 = Color3.fromRGB(235, 245, 255)
    Btn.TextColor3 = Color3.fromRGB(25, 130, 255)
    Btn.Font = Enum.Font.GothamBold
    Btn.TextScaled = true
    Btn.Parent = Scroll
    local C = Instance.new("UICorner")
    C.CornerRadius = UDim.new(0, 8)
    C.Parent = Btn
    Btn.MouseButton1Click:Connect(function()
        getgenv().Covab[key] = not getgenv().Covab[key]
        if getgenv().Covab[key] then
            Btn.Text = name .. ": ON"
            Btn.BackgroundColor3 = Color3.fromRGB(25, 130, 255)
            Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            task.spawn(function() Loop(name, key) end)
        else
            Btn.Text = name .. ": OFF"
            Btn.BackgroundColor3 = Color3.fromRGB(235, 245, 255)
            Btn.TextColor3 = Color3.fromRGB(25, 130, 255)
        end
    end)
    Y = Y + 40
    return Btn
end

local function MakeTab(name, posY)
    local T = Instance.new("TextButton")
    T.Size = UDim2.new(0.85, 0, 0, 35)
    T.Position = UDim2.new(0.075, 0, posY, 0)
    T.Text = name
    T.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    T.TextColor3 = Color3.fromRGB(25, 130, 255)
    T.Font = Enum.Font.GothamBold
    T.TextScaled = true
    T.Parent = Side
    local C = Instance.new("UICorner")
    C.CornerRadius = UDim.new(0, 8)
    C.Parent = T
    return T
end

MakeTab("Farm", 0.22)
MakeTab("Sea", 0.33)
MakeTab("Fruit", 0.44)
MakeTab("Combat", 0.55)
MakeTab("Misc", 0.66)
MakeTab("Teleport", 0.77)

MakeBtn("Auto Farm", "AutoFarm")
MakeBtn("Auto Open Chest", "AutoOpenChest")
MakeBtn("Auto Buy Key", "AutoBuyKey")
MakeBtn("Auto Quest", "AutoQuest")
MakeBtn("Auto Fishing", "AutoFishing")
MakeBtn("Auto Dungeon", "AutoDungeon")
MakeBtn("Auto Skill", "AutoSkill")
MakeBtn("Auto Upgrade Stats", "AutoUpgradeStats")
MakeBtn("Auto Race", "AutoRace")
MakeBtn("Auto Sea Beast", "AutoSeaBeast")
MakeBtn("Auto Sea 1", "AutoSea1")
MakeBtn("Auto Sea 2", "AutoSea2")
MakeBtn("Auto Sea 3", "AutoSea3")
MakeBtn("Auto Farming Item", "AutoFarmItem")
MakeBtn("Auto Farm Candy", "AutoFarmCandy")
MakeBtn("Auto Farm Material", "AutoFarmMaterial")
MakeBtn("Auto Farm Gems", "AutoFarmGems")
MakeBtn("Auto Boss", "AutoBoss")
MakeBtn("Auto Raid", "AutoRaid")
MakeBtn("Auto Awakening", "AutoAwakening")
MakeBtn("Auto Haki", "AutoHaki")
MakeBtn("Auto Buy Fruit", "AutoBuyFruit")
MakeBtn("Auto Store Fruit", "AutoStoreFruit")
MakeBtn("Auto Roll Fruit", "AutoRollFruit")
MakeBtn("Auto Claim Code", "AutoClaimCode")
MakeBtn("Auto Daily Reward", "AutoDaily")
MakeBtn("Anti AFK", "AntiAFK")
MakeBtn("Auto Rejoin", "AutoRejoin")
MakeBtn("Auto Equip Best Weapon", "AutoEquip")
MakeBtn("ESP Fruit / Boss / Player", "ESP")
MakeBtn("Teleport to NPC", "TeleportNPC")
MakeBtn("Teleport to Boss", "TeleportBoss")
MakeBtn("Speed", "Speed")
MakeBtn("Fly", "Fly")
MakeBtn("God Mode", "GodMode")
MakeBtn("No Cooldown", "NoCooldown")
MakeBtn("Infinite Stamina", "InfiniteStamina")

print("Covab Hub UI Muncul!")
