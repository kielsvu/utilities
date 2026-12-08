--[[
     Fuck ykiel
     Nexora Bounty Farm
--]]
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer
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
	return string.format('<font color="rgb(%d,%d,%d)">%s</font>', r, g, b, tostring(text))
end

local function formatNumber(number)
	local result = tostring(math.floor(tonumber(number) or 0))

	while true do
		local updated, count = result:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
		result = updated

		if count == 0 then
			break
		end
	end

	return result
end

local function formatTime(seconds)
	seconds = math.max(0, math.floor(seconds))

	local hours = math.floor(seconds / 3600)
	local minutes = math.floor(seconds % 3600 / 60)
	local secs = seconds % 60

	return string.format("%d Hours, %d Minutes, %d Seconds", hours, minutes, secs)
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

	uiScale.Scale = math.clamp(math.min(scaleX, scaleY, 1.2), 0.35, 1.2)
end

updateScale()

local scaleConnection = RunService.RenderStepped:Connect(updateScale)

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
title.Text = rich("NexoraHub - Bounty", 232, 160, 191)

local subtitle = createLabel("Subtitle", 0.32, 35, 20)
subtitle.Text = rich("Made by ", 255, 255, 255) .. rich("ykiel (kielstfu)", 232, 160, 191)

local bounty = createLabel("Bounty", 0.40, 30, 18)
bounty.Text = rich("Bounty/Honor: ", 255, 255, 255) .. rich("-", 232, 160, 191)

local timer = createLabel("Timer", 0.47, 30, 18)
timer.RichText = false
timer.Text = "0 Hours, 0 Minutes, 0 Seconds"

local discord = createLabel("Discord", 0.54, 30, 18)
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

		if success and type(data) == "table" and type(data.elapsed) == "number" then
			return math.max(0, data.elapsed)
		end
	end

	return 0
end

local elapsedTime = initializeTimer()
local sessionStart = os.clock()
local lastSave = sessionStart

local function getRuntime()
	return elapsedTime + (os.clock() - sessionStart)
end

local function saveTimer()
	local success, encoded = pcall(function()
		return HttpService:JSONEncode({
			elapsed = getRuntime()
		})
	end)

	if success then
		pcall(function()
			writefile(filePath, encoded)
		end)
	end
end

local timerConnection = RunService.RenderStepped:Connect(function()
	if not timer.Parent then
		return
	end

	timer.Text = formatTime(getRuntime())

	if os.clock() - lastSave >= 10 then
		saveTimer()
		lastSave = os.clock()
	end
end)

local bountyConnection

local function monitorBounty()
	local leaderstats = player:WaitForChild("leaderstats")
	local bountyValue = leaderstats:WaitForChild("Bounty/Honor")

	local function updateBounty()
		bounty.Text = rich("Bounty/Honor: ", 255, 255, 255)
			.. rich(formatNumber(bountyValue.Value), 232, 160, 191)
	end

	updateBounty()

	bountyConnection = bountyValue:GetPropertyChangedSignal("Value"):Connect(updateBounty)
end

task.spawn(monitorBounty)

gui.Destroying:Connect(function()
	if scaleConnection then
		scaleConnection:Disconnect()
		scaleConnection = nil
	end

	if timerConnection then
		timerConnection:Disconnect()
		timerConnection = nil
	end

	if bountyConnection then
		bountyConnection:Disconnect()
		bountyConnection = nil
	end

	saveTimer()
end)
