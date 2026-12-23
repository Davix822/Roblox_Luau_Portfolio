local TweenService = game:GetService("TweenService")

local loadGui = script.Parent
local loadFrame = loadGui:WaitForChild("LoadFrame")
local cartLabel = loadFrame:WaitForChild("CartLabel")
local circleFrame = cartLabel:WaitForChild("CircleFrame")
local circle1 = circleFrame:WaitForChild("Circle1")
local circle2 = circleFrame:WaitForChild("Circle2")
local circle3 = circleFrame:WaitForChild("Circle3")
local skipFrame = cartLabel:WaitForChild("SkipFrame")
local skipButton = skipFrame:WaitForChild("SkipButton")
local goldTextLabel = cartLabel:WaitForChild("GoldTextLabel")

loadFrame.Visible = true
circleFrame.Visible = false
skipFrame.Visible = false

local isClosing = false
local autoCloseThread

local function closeLoading()
	if isClosing then return end
	isClosing = true

	if autoCloseThread then
		task.cancel(autoCloseThread)
	end

	local fadeOverlay = Instance.new("Frame")
	fadeOverlay.Size = UDim2.new(1, 0, 1, 0)
	fadeOverlay.BackgroundColor3 = Color3.new(0, 0, 0)
	fadeOverlay.BackgroundTransparency = 1
	fadeOverlay.BorderSizePixel = 0
	fadeOverlay.ZIndex = 50
	fadeOverlay.Parent = loadGui

	local fadeIn = TweenService:Create(fadeOverlay, TweenInfo.new(0.5), {BackgroundTransparency = 0})
	fadeIn:Play()
	fadeIn.Completed:Wait()

	loadFrame.Visible = false

	local fadeOut = TweenService:Create(fadeOverlay, TweenInfo.new(0.5), {BackgroundTransparency = 1})
	fadeOut:Play()
	fadeOut.Completed:Wait()

	fadeOverlay:Destroy()
	loadGui.Enabled = false
	print("Loaded")
end

autoCloseThread = task.delay(15, closeLoading)

local fullText = "Sell Gold!!!"
goldTextLabel.Text = ""

for i = 1, #fullText do
	if isClosing then break end
	goldTextLabel.Text = string.sub(fullText, 1, i)
	task.wait(0.1)
end

circleFrame.Visible = true
skipFrame.Visible = true
skipButton.Visible = true
skipButton.MouseButton1Click:Connect(closeLoading)

local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, true)
local bounceTween1 = TweenService:Create(circle1:WaitForChild("UIScale"), tweenInfo, {Scale = 1.3})
local bounceTween2 = TweenService:Create(circle2:WaitForChild("UIScale"), tweenInfo, {Scale = 1.3})
local bounceTween3 = TweenService:Create(circle3:WaitForChild("UIScale"), tweenInfo, {Scale = 1.3})

while not isClosing do
	bounceTween1:Play()
	task.wait(0.2)
	bounceTween2:Play()
	task.wait(0.2)
	bounceTween3:Play()
	task.wait(0.4)
end
