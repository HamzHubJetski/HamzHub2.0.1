-- Grok Custom Blatant Fishing + Teleport Script for Fish It! Roblox
-- By Grok (based on common hubs like Trash/LS/Comppfun)
-- Features: Blatant (x3-x6 notif, adjustable delay), Auto Sell Spam, Teleport all spots lu kasih
-- Executor: Fluxus/Delta/Krnl/Synapse. Test private server dulu!
-- Risky ban Talon AC, pake ALT ACC BRO! Update game sering patch.

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer

local Remotes = RS:WaitForChild("Remotes")
local CastRod = Remotes:WaitForChild("CastRod")
local ReelIn = Remotes:WaitForChild("ReelIn")
local SellFish = Remotes:WaitForChild("SellFish")  -- Auto sell all

-- Settings Blatant (tweak di UI)
getgenv().BlatantEnabled = false
getgenv().ReelDelay = 0.40  -- 0.35-0.49 (rendah = lebih blatant/risky)
getgenv().FishDelay = 0.45  -- 0.32-0.49
getgenv().MultiNotif = 4    -- 3-6x notif (blatant speed)
getgenv().AutoSellEnabled = false

-- Teleport CFrames lu kasih
local TPs = {
    ["Ancient Jungle"] = CFrame.new(1482.88, 5.94, -339.56),
    ["Ancient Ruin"] = CFrame.new(6010.29, -585.93, 4641.64),
    ["Coral Reef"] = CFrame.new(-3074.15, 3.63, 2356.52),
    ["Creator Island"] = CFrame.new(1025.22, 14.13, 5088.76),
    ["Crystal Depth"] = CFrame.new(5721.09, -907.93, 15328.36),
    ["Esoteric Depth"] = CFrame.new(3298.39, -1302.86, 1369.86),
    ["Kohana Volcano"] = CFrame.new(-647.53, 40.99, 148.43),
    ["Secret Temple"] = CFrame.new(1488.65, -30.11, -694.77),
    ["Pirate Island"] = CFrame.new(3431, 4.06, 3431),
    ["Sysyphus Statue"] = CFrame.new(-3738.77, -135.08, -1009.51),
    ["Treasure Room"] = CFrame.new(-3594.6, -283.83, -1649.68),
    ["Tropical Grove"] = CFrame.new(-2073.76, 5.96, 3821.63)
}

-- Function TP
local function Teleport(cf)
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        player.Character.HumanoidRootPart.CFrame = cf * CFrame.new(0, 5, 0)  -- Offset biar gak stuck
        print("Teleported to " .. cf)
    else
        player.CharacterAdded:Wait()
        wait(1)
        Teleport(cf)
    end
end

-- Blatant Loop
spawn(function()
    while true do
        task.wait()
        if getgenv().BlatantEnabled then
            pcall(function()
                CastRod:FireServer()  -- Cast
                task.wait(0.2)  -- Cast delay
                for i = 1, getgenv().MultiNotif do
                    ReelIn:FireServer()  -- Spam reel (perfect auto)
                    task.wait(getgenv().ReelDelay)
                end
                task.wait(getgenv().FishDelay)  -- Fish delay
            end)
        end
    end
end)

-- Auto Sell Loop
spawn(function()
    while true do
        task.wait(10)  -- Sell every 10s
        if getgenv().AutoSellEnabled then
            pcall(function()
                SellFish:FireServer()  -- Sell all
            end)
        end
    end
end)

-- Rayfield UI (gacor, mobile support)
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
    Name = "Grok Blatant Hub v1 - Fish It!",
    LoadingTitle = "Loading Grok Script...",
    LoadingSubtitle = "by xAI",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "GrokFishIt",
        FileName = "settings"
    },
    Discord = {
        Enabled = false,
    },
    KeySystem = false
})

-- Tab Blatant
local BlatantTab = Window:CreateTab("🎣 Blatant Fishing", 4483362458)
local BlatantSection = BlatantTab:CreateSection("Blatant Settings (V2 Frozen Karampus Work)")

BlatantTab:CreateToggle({
    Name = "Enable Blatant (x" .. getgenv().MultiNotif .. ")",
    CurrentValue = false,
    Flag = "BlatantToggle",
    Callback = function(Value)
        getgenv().BlatantEnabled = Value
    end,
})

BlatantTab:CreateSlider({
    Name = "Reel Delay (0.35-0.49)",
    Range = {0.35, 0.60},
    Increment = 0.01,
    CurrentValue = 0.40,
    Flag = "ReelSlider",
    Callback = function(Value)
        getgenv().ReelDelay = Value
    end,
})

BlatantTab:CreateSlider({
    Name = "Fish Delay (0.32-0.49)",
    Range = {0.32, 0.60},
    Increment = 0.01,
    CurrentValue = 0.45,
    Flag = "FishSlider",
    Callback = function(Value)
        getgenv().FishDelay = Value
    end,
})

BlatantTab:CreateSlider({
    Name = "Multi Notif (3-6x Speed)",
    Range = {3, 6},
    Increment = 1,
    CurrentValue = 4,
    Flag = "MultiSlider",
    Callback = function(Value)
        getgenv().MultiNotif = Value
    end,
})

BlatantTab:CreateToggle({
    Name = "Auto Sell All (every 10s)",
    CurrentValue = false,
    Flag = "AutoSellToggle",
    Callback = function(Value)
        getgenv().AutoSellEnabled = Value
    end,
})

-- Tab Teleport
local TeleportTab = Window:CreateTab("📍 Teleport", 4483362458)
local TeleportSection = TeleportTab:CreateSection("Best Spots for Secret/Mythic")

for name, cf in pairs(TPs) do
    TeleportTab:CreateButton({
        Name = name,
        Callback = function()
            Teleport(cf)
        end,
    })
end

-- Tab Player
local PlayerTab = Window:CreateTab("👤 Player", 4483362458)
PlayerTab:CreateButton({
    Name = "Rejoin Server",
    Callback = function()
        game:GetService("TeleportService"):Teleport(game.PlaceId, player)
    end,
})

PlayerTab:CreateButton({
    Name = "Copy Discord Grok (Report Bug)",
    Callback = function()
        setclipboard("discord.gg/grok")  -- Ganti kalo ada
    end,
})

print("Grok Script Loaded! Blatant V2 Ready. Setting: Reel " .. getgenv().ReelDelay .. " Fish " .. getgenv().FishDelay .. " Multi x" .. getgenv().MultiNotif)
Rayfield:Notify({
    Title = "Grok Hub Loaded!",
    Content = "Blatant + TP Ready. Test delay di private server bro! 🚀",
    Duration = 5,
    Image = 4483362458,
})
