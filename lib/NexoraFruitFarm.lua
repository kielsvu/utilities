--[[
    Fuck ykiel
    NexoraHub Fruit Farm UI (kaitun)
--]]
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

pcall(function()
    local old = playerGui:FindFirstChild("NexoraHub")
    if old then old:Destroy() end
    local oldBlur = Lighting:FindFirstChild("NexoraHubBlur")
    if oldBlur then oldBlur:Destroy() end
end)

local function rich(text, r, g, b)
    return string.format('<font color="rgb(%d,%d,%d)">%s</font>', r, g, b, tostring(text))
end

local function formatTime(seconds)
    seconds = math.max(0, math.floor(seconds))
    local h = math.floor(seconds / 3600)
    local m = math.floor(seconds % 3600 / 60)
    local s = seconds % 60
    return string.format("%d Hours, %d Minutes, %d Seconds", h, m, s)
end

local rarityColors = {
    Mythical = {238, 47, 50},
    Legendary = {213, 43, 228},
    Rare = {140, 82, 255},
    rare = {140, 82, 255},
    Uncommon = {92, 140, 211},
    uncommon = {92, 140, 211},
    Common = {179, 179, 179},
    common = {179, 179, 179},
    unknown = {200, 200, 200},
}

local gui = Instance.new("ScreenGui")
gui.Name = "NexoraHub"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 999999
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() gui.Parent = gethui() end)
if not gui.Parent then pcall(function() gui.Parent = game:GetService("CoreGui") end) end
if not gui.Parent then gui.Parent = playerGui end
pcall(function()
    if syn and syn.protect_gui then syn.protect_gui(gui) end
end)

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
content.Position = UDim2.fromScale(0.5, 0.55)
content.Size = UDim2.fromOffset(1100, 660)
content.BackgroundTransparency = 1
content.Parent = root

local uiScale = Instance.new("UIScale")
uiScale.Parent = content

local function updateScale()
    local cam = workspace.CurrentCamera
    if not cam then return end
    local vp = cam.ViewportSize
    uiScale.Scale = math.clamp(math.min(vp.X / 1100, vp.Y / 660, 1.2), 0.35, 1.2)
end
updateScale()

local scaleConn = RunService.RenderStepped:Connect(updateScale)

local function createLabel(name, y, height, textSize)
    local lbl = Instance.new("TextLabel")
    lbl.Name = name
    lbl.AnchorPoint = Vector2.new(0.5, 0)
    lbl.Position = UDim2.fromScale(0.5, y)
    lbl.Size = UDim2.fromOffset(1100, height)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamBlack
    lbl.TextSize = textSize
    lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    lbl.TextXAlignment = Enum.TextXAlignment.Center
    lbl.TextYAlignment = Enum.TextYAlignment.Center
    lbl.TextStrokeTransparency = 0.15
    lbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    lbl.RichText = true
    lbl.TextWrapped = true
    lbl.ZIndex = 20
    lbl.Parent = content
    return lbl
end

local title = createLabel("Title", 0.13, 45, 32)
title.Text = rich("NexoraHub - Fruit Farm", 232, 160, 191)

local subtitle = createLabel("Subtitle", 0.21, 30, 18)
subtitle.Text = rich("Made by ", 255, 255, 255) .. rich("ykiel (kielstfu)", 232, 160, 191)

local timer = createLabel("Timer", 0.29, 34, 22)
timer.RichText = false
timer.Text = "0 Hours, 0 Minutes, 0 Seconds"

local status = createLabel("Status", 0.38, 30, 18)
status.Text = rich("Status: ", 150, 150, 150) .. rich("loading...", 255, 150, 55)

local fruitLine = createLabel("FruitLine", 0.44, 26, 16)
fruitLine.Text = rich("Fruits: ", 150, 150, 150) .. rich("none", 150, 150, 150)

local roundLine = createLabel("RoundLine", 0.50, 26, 16)
roundLine.Text = rich("Round: ", 150, 150, 150) .. rich("0 / 0", 255, 255, 255)

local sessionLine = createLabel("SessionLine", 0.55, 26, 16)
sessionLine.Text = rich("Session: ", 150, 150, 150) .. rich("0 fruits", 255, 255, 255)

local lastLine = createLabel("LastLine", 0.60, 26, 16)
lastLine.Text = rich("Last: ", 150, 150, 150) .. rich("-", 150, 150, 150)

local hopLine = createLabel("HopLine", 0.65, 26, 16)
hopLine.Visible = false

local discord = createLabel("Discord", 0.76, 30, 18)
discord.Text = rich("discord.gg/rxsAtJtWbF", 232, 160, 191)

local folderPath = "NexoraHub"
local filePath = folderPath .. "/FruitTimer.json"

local function initTimer()
    pcall(function()
        if typeof(isfolder) == "function" and typeof(makefolder) == "function" and not isfolder(folderPath) then
            makefolder(folderPath)
        end
    end)
    if typeof(isfile) == "function" and typeof(readfile) == "function" and isfile(filePath) then
        local ok2, data = pcall(function() return HttpService:JSONDecode(readfile(filePath)) end)
        if ok2 and type(data) == "table" and type(data.elapsed) == "number" then
            return math.max(0, data.elapsed)
        end
    end
    return 0
end

local elapsed = initTimer()
local sessionStart = os.clock()
local lastSave = sessionStart

local function runtime()
    return elapsed + (os.clock() - sessionStart)
end

local function saveTimer()
    local ok2, encoded = pcall(function()
        return HttpService:JSONEncode({ elapsed = runtime() })
    end)
    if ok2 then
        pcall(function()
            if typeof(writefile) == "function" then writefile(filePath, encoded) end
        end)
    end
end

local timerConn = RunService.RenderStepped:Connect(function()
    if not timer.Parent then return end
    local txt = formatTime(runtime())
    if timer.Text ~= txt then timer.Text = txt end
    if os.clock() - lastSave >= 10 then
        saveTimer()
        lastSave = os.clock()
    end
end)

gui.Destroying:Connect(function()
    if scaleConn then scaleConn:Disconnect(); scaleConn = nil end
    if timerConn then timerConn:Disconnect(); timerConn = nil end
    saveTimer()
end)

-- public interface for FruitFarm.lua
_G.NexoraFruitUI = {
    setStatus = function(text, color)
        if not status.Parent then return end
        local c = color or {255, 150, 55}
        status.Text = rich("Status: ", 150, 150, 150) .. rich(text, c[1], c[2], c[3])
    end,
    setCurrentFruits = function(list)
        if not fruitLine.Parent then return end
        if type(list) ~= "table" or #list == 0 then
            fruitLine.Text = rich("Fruits: ", 150, 150, 150) .. rich("none", 150, 150, 150)
            return
        end
        local maxShow = 4
        local parts = {}
        for i = 1, math.min(#list, maxShow) do
            local f = list[i]
            local col = rarityColors[f.rarity or "unknown"] or rarityColors.unknown
            local short = tostring(f.name or "?"):gsub(" Fruit$", "")
            table.insert(parts, rich(short, col[1], col[2], col[3]))
        end
        local text = table.concat(parts, ", ")
        if #list > maxShow then
            text = text .. rich(" +" .. (#list - maxShow) .. " more", 200, 200, 200)
        end
        fruitLine.Text = rich("Fruits: ", 150, 150, 150) .. text
    end,
    setRound = function(collected, total)
        if not roundLine.Parent then return end
        roundLine.Text = rich("Round: ", 150, 150, 150) .. rich(tostring(collected) .. " / " .. tostring(total), 255, 255, 255)
    end,
    setSession = function(count)
        if not sessionLine.Parent then return end
        sessionLine.Text = rich("Session: ", 150, 150, 150) .. rich(tostring(count) .. " fruits", 255, 255, 255)
    end,
    setLastFruit = function(name, rarity)
        if not lastLine.Parent then return end
        if not name then
            lastLine.Text = rich("Last: ", 150, 150, 150) .. rich("-", 150, 150, 150)
            return
        end
        local col = rarityColors[rarity or "unknown"] or rarityColors.unknown
        local short = tostring(name):gsub(" Fruit$", "")
        lastLine.Text = rich("Last: ", 150, 150, 150) .. rich(short, col[1], col[2], col[3])
    end,
    setHopCountdown = function(seconds)
        if not hopLine.Parent then return end
        if seconds == nil or seconds <= 0 then
            hopLine.Visible = false
            return
        end
        hopLine.Visible = true
        hopLine.Text = rich("Hopping in: ", 150, 150, 150) .. rich(tostring(math.floor(seconds)) .. "s", 255, 100, 100)
    end,
    destroy = function() gui:Destroy() end,
}
