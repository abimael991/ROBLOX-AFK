
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local AFK = false
local seconds = 0

local GUI = Instance.new("ScreenGui")
GUI.Name = "AFK_SYSTEM"
GUI.ResetOnSpawn = false
GUI.Parent = player:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.fromOffset(220, 170)
Frame.Position = UDim2.new(0.5, -110, 0.5, -85)
Frame.BackgroundColor3 = Color3.fromRGB(25,25,35)
Frame.Active = true
Frame.Draggable = true
Frame.Parent = GUI

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,35)
Title.BackgroundTransparency = 1
Title.Text = "AFK SYSTEM"
Title.TextColor3 = Color3.new(1,1,1)
Title.TextSize = 22
Title.Parent = Frame

local Status = Instance.new("TextLabel")
Status.Position = UDim2.fromOffset(10,40)
Status.Size = UDim2.new(1,-20,0,25)
Status.BackgroundTransparency = 1
Status.Text = "Estado: ACTIVO"
Status.TextColor3 = Color3.new(1,1,1)
Status.Parent = Frame

local Timer = Instance.new("TextLabel")
Timer.Position = UDim2.fromOffset(10,65)
Timer.Size = UDim2.new(1,-20,0,25)
Timer.BackgroundTransparency = 1
Timer.Text = "Tiempo: 00:00"
Timer.TextColor3 = Color3.new(1,1,1)
Timer.Parent = Frame

local function createButton(name, position, color)
    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(90,40)
    button.Position = position
    button.BackgroundColor3 = color
    button.Text = name
    button.TextColor3 = Color3.new(1,1,1)
    button.Parent = Frame
    return button
end

local On = createButton("AFK ON", UDim2.fromOffset(10,110), Color3.fromRGB(30,170,70))
local Off = createButton("AFK OFF", UDim2.fromOffset(120,110), Color3.fromRGB(180,40,40))

On.MouseButton1Click:Connect(function()
    AFK = true
    seconds = 0
    Status.Text = "Estado: AFK"
end)

Off.MouseButton1Click:Connect(function()
    AFK = false
    Status.Text = "Estado: ACTIVO"
end)

task.spawn(function()
    while GUI.Parent do
        task.wait(1)
        if AFK then
            seconds += 1
            Timer.Text = string.format("Tiempo: %02d:%02d", math.floor(seconds / 60), seconds % 60)
        end
    end
end)
