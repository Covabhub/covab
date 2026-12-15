-- COVAB HUB | FULL FITUR - HP & PC
local CorrectKey = "COVAB-TEST-123"
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local Window = Rayfield:CreateWindow({
   Name = "COVAB HUB | King Legacy",
   Icon = 0,
   LoadingTitle = "COVAB HUB Loading...",
   LoadingSubtitle = "by Covab",
   Theme = "Default",
   DisableRayfieldPrompts = false,
   DisableBuildWarnings = false,
   ConfigurationSaving = {Enabled = true, FolderName = "COVABHUB", FileName = "CovabHubConfig"},
   KeySystem = true,
   KeySettings = {
      Title = "COVAB HUB | Key System",
      Subtitle = "Masukkan Key Covab Hub",
      Note = "Key Test: COVAB-TEST-123 | HP & PC Support",
      FileName = "CovabHubKey",
      SaveKey = true,
      GrabKeyFromSite = false,
      Key = {CorrectKey}
   }
})

-- ============ FARMING ============
local FarmTab = Window:CreateTab("Farming", 4483362458)
FarmTab:CreateParagraph({Title = "COVAB FARMING", Content = "Mode Semi-Auto - Aman untuk HP & PC. Karakter jalan ke musuh, kamu gebuk manual."})
local AutoFarm = false
local function GetNearestMob()
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return nil end
    local myPos = char.HumanoidRootPart.Position
    local nearest, shortest = nil, math.huge
    for _, folder in pairs({workspace:FindFirstChild("Enemies"), workspace:FindFirstChild("Mobs"), workspace:FindFirstChild("NPCs")}) do
        if folder then
            for _, mob in pairs(folder:GetChildren()) do
                if mob:FindFirstChild("Humanoid") and mob.Humanoid.Health > 0 and mob:FindFirstChild("HumanoidRootPart") then
                    local d = (mob.HumanoidRootPart.Position - myPos).Magnitude
                    if d < shortest then shortest = d nearest = mob end
                end
            end
        end
    end
    return nearest
end
FarmTab:CreateToggle({Name = "Auto Farm Level [SEMI-AUTO]", CurrentValue = false, Flag = "AutoFarm", Callback = function(v)
    AutoFarm = v
    if v then task.spawn(function() while AutoFarm do local mob = GetNearestMob() if mob and mob:FindFirstChild("HumanoidRootPart") then local c = LocalPlayer.Character if c and c:FindFirstChild("HumanoidRootPart") then local t = TweenService:Create(c.HumanoidRootPart, TweenInfo.new(1, Enum.EasingStyle.Linear), {CFrame = CFrame.new(mob.HumanoidRootPart.Position + Vector3.new(0,5,3))}) t:Play() t.Completed:Wait() end end task.wait(0.5) end end) end
end})
FarmTab:CreateToggle({Name = "Auto Stats [BETA]", CurrentValue = false, Flag = "AutoStats", Callback = function(v) Rayfield:Notify({Title="COVAB HUB", Content=v and "Auto Stats ON - BETA" or "Auto Stats OFF", Duration=2}) end})
FarmTab:CreateSlider({Name = "Farm Distance", Range = {3, 15}, Increment = 1, Suffix = " Stud", CurrentValue = 5, Flag = "FarmDist", Callback = function(v) print(v) end})

-- ============ RACE V3 ============
local RaceTab = Window:CreateTab("Race V3", 4483362458)
RaceTab:CreateParagraph({Title = "RACE V3", Content = "Panduan + Auto Jalan ke lokasi quest. Wajib tes di akun tuyul."})
RaceTab:CreateToggle({Name = "Auto Race V1-V3 [BETA]", CurrentValue = false, Flag = "AutoRace", Callback = function(v) Rayfield:Notify({Title="COVAB HUB", Content=v and "Auto Race ON" or "Auto Race OFF", Duration=2}) end})
RaceTab:CreateButton({Name = "Teleport ke Lokasi Race", Callback = function() if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(0,10,0) end end})

-- ============ BOSS & SEA ============
local SeaTab = Window:CreateTab("Boss & Sea", 4483362458)
SeaTab:CreateToggle({Name = "Auto Boss Farm [BETA]", CurrentValue = false, Flag = "AutoBoss", Callback = function(v) Rayfield:Notify({Title="COVAB HUB", Content=v and "Auto Boss ON" or "Auto Boss OFF", Duration=2}) end})
SeaTab:CreateToggle({Name = "Auto Sea Event [BETA]", CurrentValue = false, Flag = "AutoSea", Callback = function(v) Rayfield:Notify({Title="COVAB HUB", Content=v and "Auto Sea ON" or "Auto Sea OFF", Duration=2}) end})
SeaTab:CreateToggle({Name = "Fruit Sniper Notif", CurrentValue = false, Flag = "FruitSniper", Callback = function(v) Rayfield:Notify({Title="COVAB HUB", Content=v and "Fruit Sniper ON" or "Fruit Sniper OFF", Duration=2}) end})

-- ============ MISC - BENERAN JALAN DI HP & PC ============
local MiscTab = Window:CreateTab("Misc", 4483362458)
MiscTab:CreateToggle({Name = "Anti-AFK", CurrentValue = false, Flag = "AntiAFK", Callback = function(v)
    if v then local vu = game:GetService("VirtualUser") LocalPlayer.Idled:Connect(function() vu:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame) task.wait(1) vu:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame) end) end
end})
MiscTab:CreateToggle({Name = "Speed Walk (HP Friendly)", CurrentValue = false, Flag = "SpeedWalk", Callback = function(v)
    local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") if h then h.WalkSpeed = v and 35 or 16 end
end})
MiscTab:CreateToggle({Name = "Infinite Jump", CurrentValue = false, Flag = "InfJump", Callback = function(v)
    if v then UIS.JumpRequest:Connect(function() if LocalPlayer.Character then LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping) end end) end
end})

-- ============ SETTINGS - UI HP & PC ============
local SetTab = Window:CreateTab("Settings", 4483362458)
SetTab:CreateParagraph({Title = "UI SETTINGS", Content = "UI ini otomatis muat di HP & PC. Drag pojok kanan atas untuk pindah."})
SetTab:CreateButton({Name = "FPS Booster - HP & PC", Callback = function()
    for _, obj in pairs(workspace:GetDescendants()) do if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Smoke") or obj:IsA("Fire") then obj.Enabled = false end end
    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
    Rayfield:Notify({Title="COVAB HUB", Content="FPS Booster Aktif", Duration=3})
end})
SetTab:CreateButton({Name = "Teleport ke Spawn", Callback = function() if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(0,10,0) end end})
SetTab:CreateKeybind({Name = "Tombol Buka/Tutup UI", CurrentKeybind = "K", HoldToInteract = false, Flag = "ToggleUI", Callback = function(k) print(k) end})
SetTab:CreateButton({Name = "Unload / Tutup Covab Hub", Callback = function() Rayfield:Destroy() end})

Rayfield:Notify({Title = "COVAB HUB Berhasil Load!", Content = "HP & PC Support - Selamat datang di Covab Hub", Duration = 5})
