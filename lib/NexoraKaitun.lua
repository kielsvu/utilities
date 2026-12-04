local players = game:GetService("Players")
local runService = game:GetService("RunService")

local player = players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local oldGui = playerGui:FindFirstChild("NexoraHub")
if oldGui then
	oldGui:Destroy()
end

local function rich(text, r, g, b)
	return string.format(
		'<font color="rgb(%d,%d,%d)">%s</font>',
		r, g, b, tostring(text)
	)
end

local function formatTime(seconds)
	seconds = math.max(0, math.floor(seconds))

	local hours = math.floor(seconds / 3600)
	local minutes = math.floor((seconds % 3600) / 60)
	local secs = seconds % 60

	return string.format(
		"%d Hours, %d Minutes, %d Seconds",
		hours, minutes, secs
	)
end

local gui = Instance.new("ScreenGui")
gui.Name = "NexoraHub"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 999999
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local dim = Instance.new("Frame")
dim.Name = "Dim"
dim.Size = UDim2.fromScale(1, 1)
dim.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
dim.BackgroundTransparency = 0.50
dim.BorderSizePixel = 0
dim.Parent = gui

local root = Instance.new("Frame")
root.Name = "Root"
root.Size = UDim2.fromScale(1, 1)
root.BackgroundTransparency = 1
root.Parent = gui

local content = Instance.new("Frame")
content.Name = "Content"
content.AnchorPoint = Vector2.new(0.5, 0.5)
content.Position = UDim2.fromScale(0.5, 0.58)
content.Size = UDim2.fromOffset(1100, 520)
content.BackgroundTransparency = 1
content.Parent = root

local uiScale = Instance.new("UIScale")
uiScale.Parent = content

local function updateScale()
	local camera = workspace.CurrentCamera
	if not camera then
		return
	end

	local viewport = camera.ViewportSize
	local scale = math.min(
		viewport.X / 1400,
		viewport.Y / 800
	)

	uiScale.Scale = math.clamp(scale, 0.48, 1.20)
end

updateScale()

local scaleConnection = runService.RenderStepped:Connect(updateScale)

local function createLabel(name, y, height, textSize)
	local label = Instance.new("TextLabel")

	label.Name = name
	label.AnchorPoint = Vector2.new(0.5, 0)
	label.Position = UDim2.fromScale(0.5, y)
	label.Size = UDim2.fromOffset(1100, height)

	label.BackgroundTransparency = 1
	label.Font = Enum.Font.GothamBlack
	label.TextSize = textSize
	label.TextColor3 = Color3.fromRGB(255, 255, 255)

	label.TextXAlignment = Enum.TextXAlignment.Center
	label.TextYAlignment = Enum.TextYAlignment.Center

	label.TextStrokeTransparency = 0.15
	label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)

	label.RichText = true
	label.TextWrapped = true
	label.ZIndex = 20
	label.Parent = content

	return label
end

local title = createLabel("Title", 0.12, 75, 62)
title.Text = rich("NexoraHub - AutoBounty\n(ALPHA)", 232, 160, 191)

local subtitle = createLabel("Subtitle", 0.29, 55, 28)
subtitle.Text =
	rich("Made by ", 255, 255, 255)
	.. rich("Ykiel (Kielstfu)", 232, 160, 191)

local timer = createLabel("Timer", 0.39, 60, 28)
timer.RichText = false
timer.Text = "0 Hours, 0 Minutes, 0 Seconds"

local discord = createLabel("Discord", 0.49, 55, 24)
discord.Text = rich("discord.gg/rxsAtJtWbF", 232, 160, 191)

local startTime = os.clock()

local timerConnection = runService.RenderStepped:Connect(function()
	if timer.Parent then
		timer.Text = formatTime(os.clock() - startTime)
	end
end)

local hud = {}

function hud:SetTitle(text)
	title.Text = rich(text, 232, 160, 191)
end

function hud:SetSubtitle(text)
	subtitle.Text = rich(text, 255, 255, 255)
end

function hud:SetDiscord(text)
	discord.Text = rich(text, 232, 160, 191)
end

function hud:Destroy()
	if scaleConnection then
		scaleConnection:Disconnect()
		scaleConnection = nil
	end

	if timerConnection then
		timerConnection:Disconnect()
		timerConnection = nil
	end

	if gui then
		gui:Destroy()
	end
end
