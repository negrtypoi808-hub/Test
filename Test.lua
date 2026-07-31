-- WallHack Teleport (для GMod / Roblox / Minecraft-эмуляторов)
-- Активация: нажать F1 для прохода сквозь стены вперёд

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")

game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.F1 then
        local direction = hrp.CFrame.LookVector * 5
        hrp.CFrame = hrp.CFrame + direction
        hrp.Velocity = Vector3.new(0,0,0)
    end
end)

-- Отключение столкновений (для симуляции "сквозь стены")
game:GetService("RunService").Stepped:Connect(function()
    if hrp then
        hrp.CanCollide = false
        for _, part in pairs(char:GetChildren()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)
