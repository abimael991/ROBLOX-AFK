
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local AFK = false
local seconds = 0

local GUI = Instance.new("ScreenGui")
GUI.Name = "AFK_SYSTEM"
GUI.ResetOnSpawn = false
GUI.Parent = player:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.fromOffset(180, 115)
Frame.Position = UDim2.new(0.5, -90, 0.5, -57)
Frame.BackgroundColor3 = Color3.fromRGB(25,25,35)
Frame.Active = true
Frame.Draggable = true
Frame.Parent = GUI

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,25)
Title.BackgroundTransparency = 1
Title.Text = "AFK SYSTEM"
Title.TextColor3 = Color3.new(1,1,1)
Title.TextSize = 17
Title.Parent = Frame

local Timer = Instance.new("TextLabel")
Timer.Position = UDim2.fromOffset(0,25)
Timer.Size = UDim2.new(1,0,0,22)
Timer.BackgroundTransparency = 1
Timer.Text = "00:00"
Timer.TextColor3 = Color3.new(1,1,1)
Timer.Parent = Frame

local On = Instance.new("TextButton")
On.Size = UDim2.fromOffset(75,35)
On.Position = UDim2.fromOffset(10,65)
On.BackgroundColor3 = Color3.fromRGB(30,170,70)
On.Text = "AFK ON"
On.TextColor3 = Color3.new(1,1,1)
On.Parent = Frame

local Off = Instance.new("TextButton")
Off.Size = UDim2.fromOffset(75,35)
Off.Position = UDim2.fromOffset(95,65)
Off.BackgroundColor3 = Color3.fromRGB(180,40,40)
Off.Text = "AFK OFF"
Off.TextColor3 = Color3.new(1,1,1)
Off.Parent = Frame

On.MouseButton1Click:Connect(function()
    AFK = true
    seconds = 0
end)

Off.MouseButton1Click:Connect(function()
    AFK = false
end)

task.spawn(function()
    while GUI.Parent do
        task.wait(1)

        if AFK then
            seconds += 1
            Timer.Text = string.format(
                "%02d:%02d",
                math.floor(seconds / 60),
                seconds % 60
            )
        end
    end
end)
