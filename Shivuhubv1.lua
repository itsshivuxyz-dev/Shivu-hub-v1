local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")

-- GUI
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
local Main = Instance.new("Frame", ScreenGui)
local TopBar = Instance.new("Frame", Main)
local Title = Instance.new("TextLabel", TopBar)
local AutoBlockBtn = Instance.new("TextButton", Main)

Main.Size = UDim2.new(0, 0, 0, 0)
Main.Position = UDim2.new(0.5, 0, 0.5, 0)
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.BackgroundColor3 = Color3.fromRGB(10,10,10)
Main.Active = true
Main.Draggable = true
Instance.new("UICorner", Main)

TopBar.Size = UDim2.new(1,0,0,40)
TopBar.BackgroundColor3 = Color3.fromRGB(20,20,20)
Instance.new("UICorner", TopBar)

Title.Size = UDim2.new(1,0,1,0)
Title.BackgroundTransparency = 1
Title.Text = "Shivu Hub"
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18

AutoBlockBtn.Size = UDim2.new(0,200,0,40)
AutoBlockBtn.Position = UDim2.new(0.5,-100,0.5,-20)
AutoBlockBtn.BackgroundColor3 = Color3.fromRGB(25,25,25)
AutoBlockBtn.Text = "Auto Block: OFF"
AutoBlockBtn.TextColor3 = Color3.fromRGB(255,255,255)
AutoBlockBtn.Font = Enum.Font.Gotham
AutoBlockBtn.TextSize = 16
Instance.new("UICorner", AutoBlockBtn)

TweenService:Create(Main, TweenInfo.new(0.4, Enum.EasingStyle.Back), {
    Size = UDim2.new(0, 350, 0, 220)
}):Play()

-- AUTOBLOCK SYSTEM
local enabled = false

local function AutoBlock()
    while enabled do
        task.wait()

        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                
                local enemy = player.Character
                local myChar = LocalPlayer.Character
                
                if myChar and myChar:FindFirstChild("HumanoidRootPart") then
                    local distance = (enemy.HumanoidRootPart.Position - myChar.HumanoidRootPart.Position).Magnitude
                    
                    if distance < 15 then
                        -- Simulate Block Key (F)
                        game:GetService("VirtualInputManager"):SendKeyEvent(true, "F", false, game)
                        task.wait(0.1)
                        game:GetService("VirtualInputManager"):SendKeyEvent(false, "F", false, game)
                    end
                end
            end
        end
    end
end

AutoBlockBtn.MouseButton1Click:Connect(function()
    enabled = not enabled
    
    if enabled then
        AutoBlockBtn.Text = "Auto Block: ON"
        spawn(AutoBlock)
    else
        AutoBlockBtn.Text = "Auto Block: OFF"
    end
end)
