-- Infinite Stamina + ESP for Codename: Redux
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Infinite Stamina
local mt = getrawmetatable(game)
setreadonly(mt, false)
local old = mt.__namecall

mt.__namecall = newcclosure(function(self, ...)
    local args = {...}
    if getnamecallmethod() == "FireServer" and tostring(self):find("Stamina") then
        return -- block stamina drain
    end
    return old(self, ...)
end)

-- ESP Player
for _, player in pairs(Players:GetPlayers()) do
    if player ~= LocalPlayer then
        local box = Drawing.new("Square")
        box.Thickness = 2
        box.Color = Color3.fromRGB(255, 0, 0)
        box.Filled = false
        
        game:GetService("RunService").RenderStepped:Connect(function()
            if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                local pos, onScreen = workspace.CurrentCamera:WorldToViewportPoint(player.Character.HumanoidRootPart.Position)
                if onScreen then
                    box.Visible = true
                    box.Size = Vector2.new(50, 70)
                    box.Position = Vector2.new(pos.X - 25, pos.Y - 35)
                else
                    box.Visible = false
                end
            end
        end)
    end
end
