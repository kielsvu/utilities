local players = game:GetService("Players")
local runService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")

local player = players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local oldGui = playerGui:FindFirstChild("NexoraHub")
if oldGui then
	oldGui:Destroy()
end

local oldBlur = Lighting:FindFirstChild("NexoraHubBlur")
if oldBlur then
	oldBlur:Destroy()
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

local blur = Instance.new("BlurEffect")
blur.Name = "NexoraHubBlur"
blur.Size = 10
blur.Parent = Lighting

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

	local scaleX = viewport.X / 1100
	local scaleY = viewport.Y / 520

	uiScale.Scale = math.clamp(
		math.min(scaleX, scaleY, 1.2),
		0.35,
		1.2
	)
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

local title = createLabel("Title", 0.22, 45, 32)
title.Text = rich("NexoraHub - Bounty(ALPHA)", 232, 160, 191)

local subtitle = createLabel("Subtitle", 0.32, 35, 20)
subtitle.Text =
	rich("Made by ", 255, 255, 255)
	.. rich("Ykiel (Kielstfu)", 232, 160, 191)

local bounty = createLabel("Bounty", 0.40, 30, 17)
bounty.Text = "Bounty: -"

local timer = createLabel("Timer", 0.47, 30, 17)
timer.RichText = false
timer.Text = "0 Hours, 0 Minutes, 0 Seconds"

local discord = createLabel("Discord", 0.54, 30, 17)
discord.Text = rich("discord.gg/rxsAtJtWbF", 232, 160, 191)

local folderPath = "NexoraHub"
local filePath = folderPath .. "/timer.json"

local function initializeTimer()
	if not isfolder(folderPath) then
		makefolder(folderPath)
	end

	if isfile(filePath) then
		local success, data = pcall(function()
			return HttpService:JSONDecode(readfile(filePath))
		end)

		if success and type(data) == "table"
			and type(data.startedAt) == "number" then
			return data.startedAt
		end
	end

	local timestamp = os.time()

	local success, encoded = pcall(function()
		return HttpService:JSONEncode({
			startedAt = timestamp
		})
	end)

	if success then
		writefile(filePath, encoded)
	end

	return timestamp
end

local startTime = initializeTimer()

local timerConnection = runService.RenderStepped:Connect(function()
	if timer.Parent then
		timer.Text = formatTime(os.time() - startTime)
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

function hud:SetBounty(amount)
	bounty.Text = "Bounty: " .. tostring(amount)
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

	if blur then
		blur:Destroy()
	end

	if gui then
		gui:Destroy()
	end
end

return hud
