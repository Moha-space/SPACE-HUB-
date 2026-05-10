local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local Player = Players.LocalPlayer
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "EggGui"
ScreenGui.Parent = game.CoreGui
local Main = Instance.new("Frame")
Main.Parent = ScreenGui
Main.Size = UDim2.new(0, 140, 0, 55)
Main.Position = UDim2.new(0.5, -70, 0.5, -27)
Main.BackgroundColor3 = Color3.fromRGB(20,20,20)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
local UICorner = Instance.new("UICorner", Main)
UICorner.CornerRadius = UDim.new(0,10)
local Toggle = Instance.new("TextButton")
Toggle.Parent = Main
Toggle.Size = UDim2.new(0, 120, 0, 35)
Toggle.Position = UDim2.new(0.5, -60, 0.5, -17)
Toggle.BackgroundColor3 = Color3.fromRGB(35,35,35)
Toggle.TextColor3 = Color3.new(1,1,1)
Toggle.TextScaled = true
Toggle.Font = Enum.Font.GothamBold
Toggle.Text = "AUTO EGG : OFF"
Toggle.BorderSizePixel = 0
local ToggleCorner = Instance.new("UICorner", Toggle)
ToggleCorner.CornerRadius = UDim.new(0,8)
local function useOneEgg()
    game:GetService("ReplicatedStorage").rEvents.openProteinEggRemote:InvokeServer("open1")
    return true
end
local function checkEggTimer()
    local boostFolder = Player:FindFirstChild("boostTimersFolder")
    if not boostFolder then
        return false
    end

    local eggTimer = boostFolder:FindFirstChild("Protein Egg")

    if not eggTimer then
        return useOneEgg()
    end

    if tonumber(eggTimer.Value) <= 25 then
        return useOneEgg()
    end

    return true
end

_G.AutoEgg = false
Toggle.MouseButton1Click:Connect(function()
    _G.AutoEgg = not _G.AutoEgg

    if _G.AutoEgg then
        Toggle.Text = "AUTO EGG : ON"
        Toggle.BackgroundColor3 = Color3.fromRGB(0,170,0)

        task.spawn(function()
            while _G.AutoEgg do
                checkEggTimer()
                task.wait(1)
            end
        end)
    else
        Toggle.Text = "AUTO EGG : OFF"
        Toggle.BackgroundColor3 = Color3.fromRGB(35,35,35)
    end
end)
