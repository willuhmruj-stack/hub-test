local RedzLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/REDZHUB/RedzLibV2/main/source.lua"))()

local Window = RedzLib:MakeWindow({
  Name = "WILLUHM HUB",
  SubTitle = "Modern & Sleek",
  SaveConfig = true,
  ConfigFolder = "WilluhmConfig"
})

Window:AddTab({
  Name = "Home",
  Icon = "rbxassetid://4483362458"
})

Window:AddSection("Main Farm")

Window:AddToggle({
  Name = "Auto Farm Level",
  Default = false,
  Callback = function(Value)
      _G.AutoFarm = Value
      print("Farm Status:", Value)
  end
})

Window:AddSlider({
  Name = "Walk Speed",
  Min = 16,
  Max = 250,
  Default = 16,
  Color = Color3.fromRGB(255, 255, 255),
  Increment = 1,
  ValueName = "Speed",
  Callback = function(Value)
      game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
  end
})

RedzLib:SetTheme("Dark") -- หรือเปลี่ยนเป็น "Purple", "Blue" ตามชอบ

