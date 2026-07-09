local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local root = character:WaitForChild("HumanoidRootPart")

-- GUI
local gui = Instance.new("ScreenGui")
gui.Parent = player.PlayerGui
gui.ResetOnSpawn = false

-- Кнопка открытия
local Open = Instance.new("TextButton")
Open.Parent = gui
Open.Size = UDim2.new(0,40,0,40)
Open.Position = UDim2.new(0,10,0.5,-20)
Open.BackgroundColor3 = Color3.fromRGB(255,0,0)
Open.Text = "+"
Open.TextColor3 = Color3.new(1,1,1)
Open.TextScaled = true

-- Панель
local Frame = Instance.new("Frame")
Frame.Parent = gui
Frame.Size = UDim2.new(0,150,0,90)
Frame.Position = UDim2.new(0,55,0.5,-45)
Frame.BackgroundColor3 = Color3.fromRGB(40,40,40)
Frame.Visible = false

Open.MouseButton1Click:Connect(function()
	Frame.Visible = not Frame.Visible
end)

-- Invisible
local Invis = Instance.new("TextButton")
Invis.Parent = Frame
Invis.Size = UDim2.new(1,-10,0,35)
Invis.Position = UDim2.new(0,5,0,
