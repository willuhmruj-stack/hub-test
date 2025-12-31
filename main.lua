local RedzLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/REDZHUB/RedzLibV2/main/source.lua"))()

local Window = RedzLib:MakeWindow({
  Name = "WILLUHM HUB",
  SubTitle = "Modern Experience",
  SaveConfig = true,
  ConfigFolder = "WilluhmConfig"
})

Window:AddTab({ Name = "Home", Icon = "rbxassetid://4483362458" })

Window:AddSection("Player Settings")

Window:AddSlider({
  Name = "Walk Speed",
  Min = 16, Max = 250, Default = 16,
  Callback = function(Value)
      game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
  end
})

Window:AddToggle({
  Name = "Infinite Jump",
  Default = false,
  Callback = function(Value)
      _G.InfJump = Value
  end
})

-- ระบบ Infinite Jump แยกออกมาเพื่อให้ทำงานลื่นไหล
game:GetService("UserInputService").JumpRequest:Connect(function()
    if _G.InfJump then
        game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
    end
end)

