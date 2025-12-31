local Lucid = loadstring(game:HttpGet("https://raw.githubusercontent.com/Viper-Script/Lucid-Lib/main/source.lua"))()

local Window = Lucid:CreateWindow({
    Name = "WILLUHM HUB",
    Subtitle = "Minimal Experience",
    Color = Color3.fromRGB(45, 125, 255)
})

local MainTab = Window:CreateTab("Home")

MainTab:CreateSection("Main Farm")

MainTab:CreateToggle({
    Name = "Auto Farm Level",
    Description = "ฟาร์มเลเวลแบบนิ่งๆ",
    CurrentValue = false,
    Callback = function(Value)
        _G.AutoFarm = Value
        print("Farm Status:", Value)
    end
})

MainTab:CreateSlider({
    Name = "Walk Speed",
    Range = {16, 200},
    Increment = 1,
    CurrentValue = 16,
    Callback = function(Value)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
    end
})

Lucid:Notify({
    Title = "Script Loaded",
    Content = "ยินดีต้อนรับสู่สคริปต์ของคุณ!",
    Duration = 5
})

