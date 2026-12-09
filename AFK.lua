local Players = game:GetService("Players")
local player = Players.LocalPlayer

local AFK = false

local GUI = Instance.new("ScreenGui")
GUI.Name = "AFK_SYSTEM"
GUI.ResetOnSpawn = false
GUI.Parent = player:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 200, 0, 130)
Frame.Position = UDim2.new(0.5, -100, 0.5, -65)
Frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
Frame.Active = true
Frame.Draggable = true
Frame.Parent = GUI

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,35)
Title.BackgroundTransparency = 1
Title.Text = "AFK SYSTEM"
Title.TextColor3 = Color3.new(1,1,1)
Title.TextSize = 20
Title.Parent = Frame

local Button = Instance.new("TextButton")
Button.Size = UDim2.new(0,170,0,55)
Button.Position = UDim2.new(0,15,0,55)
Button.BackgroundColor3 = Color3.fromRGB(180,40,40)
Button.Text = "AFK OFF"
Button.TextColor3 = Color3.new(1,1,1)
Button.TextSize = 20
Button.Parent = Frame

Button.MouseButton1Click:Connect(function()
    AFK = not AFK

    if AFK then
        Button.Text = "AFK ON"
        Button.BackgroundColor3 = Color3.fromRGB(30,170,70)
    else
        Button.Text = "AFK OFF"
        Button.BackgroundColor3 = Color3.fromRGB(180,40,40)
    end

    player:SetAttribute("AFK", AFK)
end)