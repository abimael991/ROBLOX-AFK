
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local afk = false
local seconds = 0
local secondsSinceJump = 0
local humanoid = nil

-- Crear interfaz
local gui = Instance.new("ScreenGui")
gui.Name = "AFKPanel"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(180, 115)
frame.Position = UDim2.new(0.5, -90, 0.5, -57)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 25)
title.BackgroundTransparency = 1
title.Text = "AFK PANEL"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 18
title.Parent = frame

local status = Instance.new("TextLabel")
status.Position = UDim2.fromOffset(0, 27)
status.Size = UDim2.new(1, 0, 0, 20)
status.BackgroundTransparency = 1
status.Text = "Estado: APAGADO"
status.TextColor3 = Color3.fromRGB(255, 100, 100)
status.TextSize = 13
status.Parent = frame

local timer = Instance.new("TextLabel")
timer.Position = UDim2.fromOffset(0, 47)
timer.Size = UDim2.new(1, 0, 0, 18)
timer.BackgroundTransparency = 1
timer.Text = "Tiempo: 0 s"
timer.TextColor3 = Color3.fromRGB(255, 255, 255)
timer.TextSize = 12
timer.Parent = frame

local onButton = Instance.new("TextButton")
onButton.Position = UDim2.fromOffset(10, 75)
onButton.Size = UDim2.fromOffset(75, 30)
onButton.Text = "AFK ON"
onButton.BackgroundColor3 = Color3.fromRGB(40, 170, 70)
onButton.TextColor3 = Color3.fromRGB(255, 255, 255)
onButton.Parent = frame

local offButton = Instance.new("TextButton")
offButton.Position = UDim2.fromOffset(95, 75)
offButton.Size = UDim2.fromOffset(75, 30)
offButton.Text = "AFK OFF"
offButton.BackgroundColor3 = Color3.fromRGB(190, 50, 50)
offButton.TextColor3 = Color3.fromRGB(255, 255, 255)
offButton.Parent = frame

-- Detectar personaje y respawn
local function setCharacter(character)
    humanoid = character:WaitForChild("Humanoid")
end

player.CharacterAdded:Connect(setCharacter)

if player.Character then
    setCharacter(player.Character)
end

-- Botones
onButton.MouseButton1Click:Connect(function()
    afk = true
    secondsSinceJump = 0
    status.Text = "Estado: ACTIVADO"
    status.TextColor3 = Color3.fromRGB(80, 255, 100)
end)

offButton.MouseButton1Click:Connect(function()
    afk = false
    secondsSinceJump = 0
    status.Text = "Estado: APAGADO"
    status.TextColor3 = Color3.fromRGB(255, 100, 100)
end)

-- Contador y saltos
task.spawn(function()
    while gui.Parent do
        task.wait(1)

        if afk then
            seconds = seconds + 1
            secondsSinceJump = secondsSinceJump + 1

            timer.Text = "Tiempo: " .. seconds .. " s"

            if secondsSinceJump >= 10 then
                secondsSinceJump = 0

                if humanoid and humanoid.Health > 0 then
                    humanoid.Jump = true
                end
            end
        end
    end
end)
