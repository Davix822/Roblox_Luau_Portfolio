local Players = game:GetService("Players")
local SoundService = game:GetService("SoundService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local settingsGui = script.Parent
local settingsButton = settingsGui:WaitForChild("SettingsButton")
local settingsFrame = settingsGui:WaitForChild("SettingsFrame")
local onOff1 = settingsFrame:WaitForChild("OnOff1")
local onOff2 = settingsFrame:WaitForChild("OnOff2")
local codeBox = settingsFrame:WaitForChild("CodeBox")
local sendButton = settingsFrame:WaitForChild("SendButton")

local backgroundMusic = SoundService:WaitForChild("BackgroundMusic")

local function onClicked()
	settingsFrame.Visible = not settingsFrame.Visible
end

local function toggleMusic()
	if onOff1.Text == "ON" then
		onOff1.Text = "OFF"
		onOff1.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
		backgroundMusic.Volume = 0
		print("Music OFF")
	else
		onOff1.Text = "ON"
		onOff1.BackgroundColor3 = Color3.fromRGB(0, 220, 60)
		backgroundMusic.Volume = 0.5
		print("Music ON")
	end
end

local function toggleUI()
	local isTurningOff = (onOff2.Text == "ON")

	if isTurningOff then
		onOff2.Text = "OFF"
		onOff2.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
		print("UI OFF")
	else
		onOff2.Text = "ON"
		onOff2.BackgroundColor3 = Color3.fromRGB(0, 220, 60)
		print("UI ON")
	end

	for _, gui in playerGui:GetChildren() do
		if gui:IsA("ScreenGui") and gui ~= settingsGui and gui.Name ~= "LoadGui" then
			gui.Enabled = not isTurningOff
		end
	end
end

settingsButton.MouseButton1Click:Connect(onClicked)
onOff1.MouseButton1Click:Connect(toggleMusic)
onOff2.MouseButton1Click:Connect(toggleUI)
