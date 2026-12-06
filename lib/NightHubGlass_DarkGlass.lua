-- discord.gg/syncrypt

local obj = setmetatable({}, {
	__index = function(p1, p2)
		return game:GetService(p2)
	end
})
local t2 = {}
local UserInputService = obj.UserInputService
local TweenService = obj.TweenService
local CoreGui = game:WaitForChild("CoreGui")

local function v7(p3, p4)
	local v8 = p4 or {}

	for k, v in pairs(p3) do
		if not v8[k] then
			v8[k] = v
		end
	end

	return v8
end
local function v11(p5)
	if typeof(p5) == "string" then
		return { p5 }
	end

	return p5
end
local function v12(p6, p7)
	local u13
	local u14
	local Position
	local Position2

	p6.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			u13 = true
			Position = input.Position
			Position2 = p7.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					u13 = false
				end
			end)
		end
	end)
	p6.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			u14 = input
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if input == u14 and u13 then
			local v17 = input.Position - Position
			local uDim2 = UDim2.new(Position2.X.Scale, Position2.X.Offset + v17.X, Position2.Y.Scale, Position2.Y.Offset + v17.Y)

			TweenService:Create(p7, TweenInfo.new(0.1), {
				Position = uDim2
			}):Play()
		end
	end)
end

local t1 = {
	CreateWindow = function(p8, p9)
		local v19 = v7({
			Title = "Night Hub",
			SubTitle = "BETA v1.0",
			Icon = "rbxassetid://81832031961382",
			Size = UDim2.fromOffset(550, 400)
		}, p9)
		local t3 = {
			TotalTab = 0
		}

		if CoreGui:FindFirstChild("GlassLib") then
			CoreGui:FindFirstChild("GlassLib"):Destroy()
		end

		local ScreenGui = Instance.new("ScreenGui")
		local CanvasGroup = Instance.new("CanvasGroup")
		local Frame = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local UIStroke = Instance.new("UIStroke")
		local UIGradient = Instance.new("UIGradient")
		local Folder = Instance.new("Folder")
		local ImageLabel = Instance.new("ImageLabel")
		local Frame2 = Instance.new("Frame")
		local UICorner2 = Instance.new("UICorner")
		local UIGradient2 = Instance.new("UIGradient")
		local Folder2 = Instance.new("Folder")
		local Frame3 = Instance.new("Frame")
		local ScrollingFrame = Instance.new("ScrollingFrame")
		local UIPadding = Instance.new("UIPadding")
		local UIListLayout = Instance.new("UIListLayout")
		local Frame4 = Instance.new("Frame")
		local Folder3 = Instance.new("Folder")
		local TextLabel = Instance.new("TextLabel")
		local ImageLabel2 = Instance.new("ImageLabel")
		local TextLabel2 = Instance.new("TextLabel")
		local Folder4 = Instance.new("Folder")
		local Frame5 = Instance.new("Frame")
		local UICorner3 = Instance.new("UICorner")
		local UIStroke2 = Instance.new("UIStroke")
		local UIListLayout2 = Instance.new("UIListLayout")
		local UIPadding2 = Instance.new("UIPadding")
		local TextButton = Instance.new("TextButton")
		local ImageLabel3 = Instance.new("ImageLabel")
		local Frame6 = Instance.new("Frame")
		local UICorner4 = Instance.new("UICorner")
		local UIStroke3 = Instance.new("UIStroke")
		local TextButton2 = Instance.new("TextButton")
		local ImageLabel4 = Instance.new("ImageLabel")
		local TextButton3 = Instance.new("TextButton")
		local ImageLabel5 = Instance.new("ImageLabel")
		local Frame7 = Instance.new("Frame")
		local UICorner5 = Instance.new("UICorner")
		local CanvasGroup2 = Instance.new("CanvasGroup")

		ScreenGui.Name = "GlassLib"
		ScreenGui.Parent = CoreGui
		ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		CanvasGroup.Name = "Main"
		CanvasGroup.Parent = ScreenGui
		CanvasGroup.BorderSizePixel = 0
		CanvasGroup.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5)
		CanvasGroup.Size = UDim2.fromOffset(v19.Size.X.Offset - 50, v19.Size.Y.Offset - 50)
		CanvasGroup.Position = UDim2.new(0.5, 0, 0.5, 0)
		CanvasGroup.BorderColor3 = Color3.fromRGB(0, 0, 0)
		CanvasGroup.BackgroundTransparency = 1
		CanvasGroup.GroupTransparency = 1
		Frame.Name = "MainGUI"
		Frame.Parent = CanvasGroup
		Frame.BorderSizePixel = 0
		Frame.BackgroundColor3 = Color3.fromRGB(18, 20, 27)
		Frame.AnchorPoint = Vector2.new(0.5, 0.5)
		Frame.Size = UDim2.new(1, -5, 1, -5)
		Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
		Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame.BackgroundTransparency = 0.24
		UICorner.Parent = Frame
		UICorner.CornerRadius = UDim.new(0, 24)
		UIStroke.Parent = Frame
		UIStroke.Transparency = 0.52
		UIStroke.Color = Color3.fromRGB(255, 255, 255)
		UIGradient.Parent = UIStroke
		UIGradient.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.275),
			NumberSequenceKeypoint.new(0.496, 0),
			NumberSequenceKeypoint.new(1, 0.26875)
		})
		Folder.Name = "Decor"
		Folder.Parent = Frame
		ImageLabel.Name = "Topographics"
		ImageLabel.Parent = Folder
		ImageLabel.BorderSizePixel = 0
		ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ImageLabel.ImageTransparency = 0.93
		ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		ImageLabel.Image = "rbxassetid://75167560806495"
		ImageLabel.Size = UDim2.new(1, 55, 1, 25)
		ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ImageLabel.BackgroundTransparency = 1
		ImageLabel.Position = UDim2.new(0.5, 5, 0.5, -10)
		Frame2.Name = "Gradient"
		Frame2.Parent = Folder
		Frame2.BorderSizePixel = 0
		Frame2.BackgroundColor3 = Color3.fromRGB(10, 12, 18)
		Frame2.Size = UDim2.new(1, 0, 0, 80)
		Frame2.Position = UDim2.new(0, 0, 1, -80)
		Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame2.BackgroundTransparency = 0.45
		UICorner2.Parent = Frame2
		UICorner2.CornerRadius = UDim.new(0, 24)
		UIGradient2.Parent = Frame2
		UIGradient2.Rotation = -90
		UIGradient2.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(1, 1)
		})
		Folder2.Name = "Features"
		Folder2.Parent = Frame
		Frame3.Name = "TabFrame"
		Frame3.Parent = Folder2
		Frame3.BorderSizePixel = 0
		Frame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame3.Size = UDim2.new(0, 145, 1, -70)
		Frame3.Position = UDim2.new(0, 10, 0, 60)
		Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame3.BackgroundTransparency = 1
		ScrollingFrame.Name = "TabScroll"
		ScrollingFrame.Parent = Frame3
		ScrollingFrame.BorderSizePixel = 0
		ScrollingFrame.CanvasSize = UDim2.new(0, 0, 1, 0)
		ScrollingFrame.ScrollBarImageTransparency = 1
		ScrollingFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ScrollingFrame.Selectable = false
		ScrollingFrame.Size = UDim2.new(1, 0, 1, 0)
		ScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ScrollingFrame.ScrollBarThickness = 0
		ScrollingFrame.BackgroundTransparency = 1
		UIPadding.Parent = ScrollingFrame
		UIPadding.PaddingRight = UDim.new(0, 4)
		UIPadding.PaddingLeft = UDim.new(0, 4)
		UIListLayout.Parent = ScrollingFrame
		UIListLayout.Padding = UDim.new(0, 5)
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		Frame4.Name = "Topbar"
		Frame4.Parent = Folder2
		Frame4.BorderSizePixel = 0
		Frame4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame4.Size = UDim2.new(1, 0, 0, 55)
		Frame4.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame4.BackgroundTransparency = 1
		Folder3.Name = "Left"
		Folder3.Parent = Frame4
		TextLabel.Name = "SubTitle"
		TextLabel.Parent = Folder3
		TextLabel.BorderSizePixel = 0
		TextLabel.AutoLocalize = false
		TextLabel.TextSize = 12
		TextLabel.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel.TextTransparency = 0.5
		TextLabel.TextYAlignment = Enum.TextYAlignment.Top
		TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
		TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel.BackgroundTransparency = 1
		TextLabel.Size = UDim2.new(0, 200, 1, -28)
		TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel.Text = v19.SubTitle
		TextLabel.Position = UDim2.new(0, 58, 0, 28)
		ImageLabel2.Name = "LogoScript"
		ImageLabel2.Parent = Folder3
		ImageLabel2.BorderSizePixel = 0
		ImageLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ImageLabel2.AnchorPoint = Vector2.new(0, 0.5)
		ImageLabel2.Image = v19.Icon
		ImageLabel2.Size = UDim2.new(0, 45, 0, 45)
		ImageLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ImageLabel2.BackgroundTransparency = 1
		ImageLabel2.Position = UDim2.new(0, 13, 0.5, 0)
		TextLabel2.Name = "TitleScript"
		TextLabel2.Parent = Folder3
		TextLabel2.BorderSizePixel = 0
		TextLabel2.AutoLocalize = false
		TextLabel2.TextSize = 13
		TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel2.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
		TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Size = UDim2.new(0, 200, 0, 12)
		TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel2.Text = v19.Title
		TextLabel2.Position = UDim2.new(0, 58, 0, 15)
		Folder4.Name = "Right"
		Folder4.Parent = Frame4
		Frame5.Name = "UIController"
		Frame5.Parent = Folder4
		Frame5.BorderSizePixel = 0
		Frame5.BackgroundColor3 = Color3.fromRGB(24, 27, 35)
		Frame5.AnchorPoint = Vector2.new(0, 0.5)
		Frame5.Size = UDim2.new(0, 101, 0, 32)
		Frame5.Position = UDim2.new(1, -110, 0.5, 0)
		Frame5.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame5.BackgroundTransparency = 0.35
		UICorner3.Parent = Frame5
		UICorner3.CornerRadius = UDim.new(0, 15)
		UIStroke2.Parent = Frame5
		UIStroke2.Transparency = 0.7
		UIStroke2.Color = Color3.fromRGB(255, 255, 255)
		UIListLayout2.Parent = Frame5
		UIListLayout2.Padding = UDim.new(0, 7)
		UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout2.FillDirection = Enum.FillDirection.Horizontal
		UIPadding2.Parent = Frame5
		UIPadding2.PaddingTop = UDim.new(0, 2)
		UIPadding2.PaddingRight = UDim.new(0, 2)
		UIPadding2.PaddingLeft = UDim.new(0, 3)
		TextButton.Name = "Minimize"
		TextButton.Parent = Frame5
		TextButton.Active = true
		TextButton.BorderSizePixel = 0
		TextButton.AutoButtonColor = false
		TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextButton.Selectable = false
		TextButton.AnchorPoint = Vector2.new(0, 0.5)
		TextButton.BackgroundTransparency = 1
		TextButton.Size = UDim2.new(0, 27, 0, 27)
		TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextButton.Text = ""
		ImageLabel3.Name = "Icon_Minized"
		ImageLabel3.Parent = TextButton
		ImageLabel3.BorderSizePixel = 0
		ImageLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ImageLabel3.AnchorPoint = Vector2.new(0.5, 0.5)
		ImageLabel3.Image = "rbxassetid://136452605242985"
		ImageLabel3.ImageRectSize = Vector2.new(96, 96)
		ImageLabel3.Size = UDim2.new(0, 20, 0, 20)
		ImageLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ImageLabel3.BackgroundTransparency = 1
		ImageLabel3.ImageRectOffset = Vector2.new(288, 672)
		ImageLabel3.Position = UDim2.new(0.5, 0, 0.5, 0)
		Frame6.Name = "HoverMouseFrame"
		Frame6.Parent = TextButton
		Frame6.BorderSizePixel = 0
		Frame6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame6.Size = UDim2.new(1, 0, 1, 0)
		Frame6.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame6.BackgroundTransparency = 1
		UICorner4.Parent = Frame6
		UICorner4.CornerRadius = UDim.new(0, 13)
		UIStroke3.Parent = Frame6
		UIStroke3.Transparency = 1
		UIStroke3.Color = Color3.fromRGB(255, 255, 255)
		UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		TextButton2.Name = "MaxSize"
		TextButton2.Parent = Frame5
		TextButton2.Active = true
		TextButton2.BorderSizePixel = 0
		TextButton2.AutoButtonColor = false
		TextButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextButton2.Selectable = false
		TextButton2.AnchorPoint = Vector2.new(0, 0.5)
		TextButton2.BackgroundTransparency = 1
		TextButton2.Size = UDim2.new(0, 27, 0, 27)
		TextButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextButton2.Text = ""
		ImageLabel4.Name = "Icon_Close"
		ImageLabel4.Parent = TextButton2
		ImageLabel4.BorderSizePixel = 0
		ImageLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ImageLabel4.ImageTransparency = 0.2
		ImageLabel4.AnchorPoint = Vector2.new(0.5, 0.5)
		ImageLabel4.Image = "rbxassetid://136452605242985"
		ImageLabel4.ImageRectSize = Vector2.new(96, 96)
		ImageLabel4.Size = UDim2.new(0, 18, 0, 18)
		ImageLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ImageLabel4.BackgroundTransparency = 1
		ImageLabel4.ImageRectOffset = Vector2.new(580, 194)
		ImageLabel4.Position = UDim2.new(0.5, 0, 0.5, 0)
		TextButton3.Name = "CloseUI"
		TextButton3.Parent = Frame5
		TextButton3.Active = true
		TextButton3.BorderSizePixel = 0
		TextButton3.AutoButtonColor = false
		TextButton3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextButton3.Selectable = false
		TextButton3.AnchorPoint = Vector2.new(0, 0.5)
		TextButton3.BackgroundTransparency = 1
		TextButton3.Size = UDim2.new(0, 27, 0, 27)
		TextButton3.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextButton3.Text = ""
		ImageLabel5.Name = "Icon_Close"
		ImageLabel5.Parent = TextButton3
		ImageLabel5.BorderSizePixel = 0
		ImageLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ImageLabel5.ImageTransparency = 0.2
		ImageLabel5.AnchorPoint = Vector2.new(0.5, 0.5)
		ImageLabel5.Image = "rbxassetid://105957381820378"
		ImageLabel5.ImageRectSize = Vector2.new(96, 96)
		ImageLabel5.Size = UDim2.new(0, 19, 0, 19)
		ImageLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ImageLabel5.BackgroundTransparency = 1
		ImageLabel5.ImageRectOffset = Vector2.new(480, 0)
		ImageLabel5.Position = UDim2.new(0.5, 0, 0.5, 0)

		local Frame8 = Instance.new("Frame")
		local UICorner6 = Instance.new("UICorner")
		local Frame9 = Instance.new("Frame")
		local Folder5 = Instance.new("Folder")

		Frame8.Name = "LayoutFrame"
		Frame8.Parent = Folder2
		Frame8.BorderSizePixel = 0
		Frame8.BackgroundColor3 = Color3.fromRGB(12, 15, 22)
		Frame8.Size = UDim2.new(1, -175, 1, -70)
		Frame8.Position = UDim2.new(0, 165, 0, 60)
		Frame8.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame8.BackgroundTransparency = 0.38
		UICorner6.Parent = Frame8
		UICorner6.CornerRadius = UDim.new(0, 15)
		Frame9.Name = "RealLayout"
		Frame9.Parent = Frame8
		Frame9.BorderSizePixel = 0
		Frame9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame9.Size = UDim2.new(1, 0, 1, 0)
		Frame9.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame9.BackgroundTransparency = 1
		Frame9.ClipsDescendants = true
		Folder5.Name = "PageList"
		Folder5.Parent = Frame9
		Frame7.Name = "DarkZone"
		Frame7.Parent = CanvasGroup
		Frame7.Visible = false
		Frame7.BorderSizePixel = 0
		Frame7.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		Frame7.AnchorPoint = Vector2.new(0.5, 0.5)
		Frame7.Size = UDim2.new(1, -2, 1, -2)
		Frame7.Position = UDim2.new(0.5, 0, 0.5, 0)
		Frame7.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame7.BackgroundTransparency = 1
		UICorner5.Parent = Frame7
		UICorner5.CornerRadius = UDim.new(0, 24)
		CanvasGroup2.Name = "DropdownLists"
		CanvasGroup2.Parent = ScreenGui
		CanvasGroup2.Visible = false
		CanvasGroup2.GroupTransparency = 1
		CanvasGroup2.BorderSizePixel = 0
		CanvasGroup2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		CanvasGroup2.Size = UDim2.new(1, 0, 1, 0)
		CanvasGroup2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		CanvasGroup2.BackgroundTransparency = 1

		local TextButton4 = Instance.new("TextButton")

		TextButton4.Name = "DropdownClose"
		TextButton4.Parent = CanvasGroup2
		TextButton4.BorderSizePixel = 0
		TextButton4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextButton4.Selectable = false
		TextButton4.BackgroundTransparency = 1
		TextButton4.Size = UDim2.new(1, 0, 1, 0)
		TextButton4.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextButton4.Text = ""
		TextButton4.Activated:Connect(function()
			TweenService:Create(Frame7, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
				BackgroundTransparency = 1
			}):Play()
			TweenService:Create(CanvasGroup2, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
				GroupTransparency = 1
			}):Play()
			task.wait(0.2)
			Frame7.Visible = false
			CanvasGroup2.Visible = false
		end)
		-- Window controls: minimize, maximize/restore, and close.
		local normalSize = UDim2.fromOffset(v19.Size.X.Offset + 5, v19.Size.Y.Offset + 5)
		local normalPosition = CanvasGroup.Position
		local isMaximized = false
		local isMinimized = false
		local isClosed = false

		local RestoreButton = Instance.new("TextButton")
		local RestoreCorner = Instance.new("UICorner")
		local RestoreStroke = Instance.new("UIStroke")
		RestoreButton.Name = "NightHubRestore"
		RestoreButton.Parent = ScreenGui
		RestoreButton.AnchorPoint = Vector2.new(0.5, 0.5)
		RestoreButton.Position = UDim2.new(0.5, 0, 0.08, 0)
		RestoreButton.Size = UDim2.fromOffset(150, 38)
		RestoreButton.BackgroundColor3 = Color3.fromRGB(25, 29, 39)
		RestoreButton.BackgroundTransparency = 0.12
		RestoreButton.BorderSizePixel = 0
		RestoreButton.Text = "NightHub  •  Restore"
		RestoreButton.TextColor3 = Color3.fromRGB(255, 255, 255)
		RestoreButton.TextSize = 13
		RestoreButton.Font = Enum.Font.GothamSemibold
		RestoreButton.Visible = false
		RestoreButton.Active = true
		RestoreButton.AutoButtonColor = false
		RestoreCorner.Parent = RestoreButton
		RestoreCorner.CornerRadius = UDim.new(1, 0)
		RestoreStroke.Parent = RestoreButton
		RestoreStroke.Color = Color3.fromRGB(255, 255, 255)
		RestoreStroke.Transparency = 0.45

		local function closeDropdown()
			CanvasGroup2.Visible = false
			CanvasGroup2.GroupTransparency = 1
			Frame7.Visible = false
			Frame7.BackgroundTransparency = 1
		end

		local function restoreWindow()
			if isClosed then return end
			isMinimized = false
			RestoreButton.Visible = false
			CanvasGroup.Visible = true
			TweenService:Create(CanvasGroup, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Size = isMaximized and CanvasGroup.Size or normalSize,
				GroupTransparency = 0
			}):Play()
		end

		TextButton.Activated:Connect(function()
			if isClosed then return end
			closeDropdown()
			isMinimized = true
			CanvasGroup.Visible = false
			RestoreButton.Visible = true
		end)

		RestoreButton.Activated:Connect(restoreWindow)

		TextButton2.Activated:Connect(function()
			if isClosed or isMinimized then return end
			closeDropdown()
			local camera = workspace.CurrentCamera
			local viewport = camera and camera.ViewportSize or Vector2.new(800, 600)
			if isMaximized then
				isMaximized = false
				TweenService:Create(CanvasGroup, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Size = normalSize,
					Position = normalPosition
				}):Play()
			else
				isMaximized = true
				local margin = 20
				TweenService:Create(CanvasGroup, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Size = UDim2.fromOffset(math.max(280, viewport.X - margin * 2), math.max(220, viewport.Y - margin * 2)),
					Position = UDim2.new(0.5, 0, 0.5, 0)
				}):Play()
			end
		end)

		TextButton3.Activated:Connect(function()
			if isClosed then return end
			isClosed = true
			ScreenGui:Destroy()
		end)

		v12(Frame4, CanvasGroup)
		TweenService:Create(CanvasGroup, TweenInfo.new(0.85, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
			GroupTransparency = 0,
			Size = UDim2.fromOffset(v19.Size.X.Offset + 5, v19.Size.Y.Offset + 5)
		}):Play()

		local function v65()
			ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + 15)
		end

		UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(v65)
		ScrollingFrame.ChildAdded:Connect(v65)
		ScrollingFrame.ChildRemoved:Connect(v65)

		local layoutOrder = 0

		t3.AddTab = function(p10, p11)
			local v67 = v7({
				Title = "Tab " .. tostring(layoutOrder + 1),
				Icon = "rbxassetid://94337606242140"
			}, p11)
			local TextButton5 = Instance.new("TextButton")
			local Frame10 = Instance.new("Frame")
			local UICorner7 = Instance.new("UICorner")
			local UIStroke4 = Instance.new("UIStroke")
			local UIGradient3 = Instance.new("UIGradient")
			local TextLabel3 = Instance.new("TextLabel")
			local ImageLabel6 = Instance.new("ImageLabel")

			TextButton5.Name = "TabActive"
			TextButton5.Parent = ScrollingFrame
			TextButton5.BorderSizePixel = 0
			TextButton5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			TextButton5.Selectable = false
			TextButton5.BackgroundTransparency = 1
			TextButton5.Size = UDim2.new(1, 0, 0, 32)
			TextButton5.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TextButton5.Text = ""
			TextButton5.LayoutOrder = layoutOrder
			UICorner7.Parent = Frame10
			UICorner7.CornerRadius = UDim.new(0, 15)
			UIStroke4.Parent = Frame10
			UIStroke4.Transparency = 0.55
			UIStroke4.Color = Color3.fromRGB(255, 255, 255)
			UIGradient3.Parent = UIStroke4
			UIGradient3.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.5),
				NumberSequenceKeypoint.new(0.488, 0),
				NumberSequenceKeypoint.new(1, 0.50625)
			})
			TextLabel3.Name = "TabName"
			TextLabel3.Parent = TextButton5
			TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd
			TextLabel3.BorderSizePixel = 0
			TextLabel3.AutoLocalize = false
			TextLabel3.TextSize = 13
			TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel3.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
			TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel3.BackgroundTransparency = 1
			TextLabel3.Size = UDim2.new(1, -40, 1, 0)
			TextLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TextLabel3.Text = v67.Title
			TextLabel3.Position = UDim2.new(0, 40, 0, 0)
			TextLabel3.TextTransparency = 0.5
			ImageLabel6.Name = "TabIcon"
			ImageLabel6.Parent = TextButton5
			ImageLabel6.BorderSizePixel = 0
			ImageLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			ImageLabel6.AnchorPoint = Vector2.new(0, 0.5)
			ImageLabel6.Image = v67.Icon
			ImageLabel6.Size = UDim2.new(0, 20, 0, 20)
			ImageLabel6.BorderColor3 = Color3.fromRGB(0, 0, 0)
			ImageLabel6.BackgroundTransparency = 1
			ImageLabel6.Position = UDim2.new(0, 12, 0.5, 0)
			ImageLabel6.ImageTransparency = 0.5

			local CanvasGroup3 = Instance.new("CanvasGroup")
			local ScrollingFrame2 = Instance.new("ScrollingFrame")
			local UIPadding3 = Instance.new("UIPadding")
			local UIListLayout3 = Instance.new("UIListLayout")

			CanvasGroup3.Name = "Page_" .. tostring(v67.Title)
			CanvasGroup3.Parent = Folder5
			CanvasGroup3.BorderSizePixel = 0
			CanvasGroup3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			CanvasGroup3.Size = UDim2.new(1, 0, 1, 0)
			CanvasGroup3.BorderColor3 = Color3.fromRGB(0, 0, 0)
			CanvasGroup3.BackgroundTransparency = 1
			CanvasGroup3.GroupTransparency = 1
			CanvasGroup3.Position = UDim2.new(0, -50, 0, 0)
			CanvasGroup3.Visible = false
			ScrollingFrame2.Name = "ScrollingPage"
			ScrollingFrame2.Parent = CanvasGroup3
			ScrollingFrame2.BorderSizePixel = 0
			ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 1.38, 0)
			ScrollingFrame2.ScrollBarImageTransparency = 1
			ScrollingFrame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			ScrollingFrame2.Selectable = false
			ScrollingFrame2.Size = UDim2.new(1, 0, 1, 0)
			ScrollingFrame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
			ScrollingFrame2.ScrollBarThickness = 0
			ScrollingFrame2.BackgroundTransparency = 1
			UIPadding3.Parent = ScrollingFrame2
			UIPadding3.PaddingTop = UDim.new(0, 7)
			UIPadding3.PaddingRight = UDim.new(0, 7)
			UIPadding3.PaddingLeft = UDim.new(0, 7)
			UIPadding3.PaddingBottom = UDim.new(0, 7)
			UIListLayout3.Parent = ScrollingFrame2
			UIListLayout3.Padding = UDim.new(0, 6)
			UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder

			if layoutOrder == 0 then
				Frame10.Name = "ChooseFrame"
				Frame10.Parent = TextButton5
				Frame10.BorderSizePixel = 0
				Frame10.BackgroundColor3 = Color3.fromRGB(75, 78, 92)
				Frame10.Size = UDim2.new(0, 0, 1, 0)
				Frame10.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame10.BackgroundTransparency = 0.55
				TextLabel3.TextTransparency = 0
				ImageLabel6.ImageTransparency = 0
				CanvasGroup3.GroupTransparency = 0
				CanvasGroup3.Position = UDim2.new(0, 0, 0, 0)
				CanvasGroup3.Visible = true
				TweenService:Create(Frame10, TweenInfo.new(0.75, Enum.EasingStyle.Quad), {
					Size = UDim2.new(1, 0, 1, 0)
				}):Play()
			end

			layoutOrder += 1

			local function v80()
				ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, UIListLayout3.AbsoluteContentSize.Y + 15)
			end

			UIListLayout3:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(v80)
			ScrollingFrame2.ChildAdded:Connect(v80)
			ScrollingFrame2.ChildRemoved:Connect(v80)
			TextButton5.Activated:Connect(function()
				local ChooseFrame

				OldSwichTabs = SwichTabs
				SwichTabs = TextButton5.LayoutOrder

				for _, child in pairs(ScrollingFrame:GetChildren()) do
					if child:FindFirstChild("ChooseFrame") then
						ChooseFrame = child.ChooseFrame

						break
					end
				end

				for _, child in pairs(ScrollingFrame:GetChildren()) do
					if child:IsA("TextButton") then
						TweenService:Create(child.TabName, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
							TextTransparency = 0.5
						}):Play()
						TweenService:Create(child.TabIcon, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
							ImageTransparency = 0.5
						}):Play()
					end
				end

				CanvasGroup3.Visible = true

				for _, child in pairs(Folder5:GetChildren()) do
					if child ~= CanvasGroup3 then
						TweenService:Create(child, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
							GroupTransparency = 1,
							Position = UDim2.new(0, -50, 0, 0)
						}):Play()
						child.Visible = false
					end
				end

				TweenService:Create(CanvasGroup3, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
					GroupTransparency = 0,
					Position = UDim2.new(0, 0, 0, 0)
				}):Play()
				TweenService:Create(TextLabel3, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
					TextTransparency = 0
				}):Play()
				TweenService:Create(ImageLabel6, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
					ImageTransparency = 0
				}):Play()
				TweenService:Create(ChooseFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
					Position = UDim2.fromOffset(0, TextButton5.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y)
				}):Play()
				v80()
			end)

			local t4 = {
				AddToggle = function(p12, p13)
					local v88 = v7({
						Title = "Toggle",
						Default = false,
						Callback = function()
						end
					}, p13)

					v88.Desc = v88.Desc or v88.Description or ""

					local t5 = {
						Value = v88.Default
					}
					local TextButton6 = Instance.new("TextButton")
					local UICorner8 = Instance.new("UICorner")
					local UIStroke5 = Instance.new("UIStroke")
					local ImageLabel7 = Instance.new("ImageLabel")
					local TextLabel4 = Instance.new("TextLabel")
					local TextLabel5 = Instance.new("TextLabel")
					local Frame11 = Instance.new("Frame")
					local UICorner9 = Instance.new("UICorner")
					local UIStroke6 = Instance.new("UIStroke")
					local Frame12 = Instance.new("Frame")
					local UICorner10 = Instance.new("UICorner")
					local UIStroke7 = Instance.new("UIStroke")

					TextButton6.Name = "Toggle"
					TextButton6.Parent = ScrollingFrame2
					TextButton6.BorderSizePixel = 0
					TextButton6.BackgroundColor3 = Color3.fromRGB(29, 32, 41)
					TextButton6.Selectable = false
					TextButton6.BackgroundTransparency = 0.32
					TextButton6.Size = UDim2.new(1, 0, 0, 35)
					TextButton6.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextButton6.Text = ""
					UICorner8.Parent = TextButton6
					UICorner8.CornerRadius = UDim.new(0, 15)
					UIStroke5.Parent = TextButton6
					UIStroke5.Transparency = 0.68
					UIStroke5.Color = Color3.fromRGB(255, 255, 255)
					UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					ImageLabel7.Name = "ToggleIcon"
					ImageLabel7.Parent = TextButton6
					ImageLabel7.BorderSizePixel = 0
					ImageLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					ImageLabel7.AnchorPoint = Vector2.new(0, 0.5)
					ImageLabel7.Image = v67.Icon
					ImageLabel7.Size = UDim2.new(0, 20, 0, 20)
					ImageLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
					ImageLabel7.BackgroundTransparency = 1
					ImageLabel7.Position = UDim2.new(0, 12, 0.5, 0)
					TextLabel4.Name = "ToggleTitle"
					TextLabel4.Parent = TextButton6
					TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
					TextLabel4.BorderSizePixel = 0
					TextLabel4.TextSize = 13
					TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
					TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel4.BackgroundTransparency = 1
					TextLabel4.Size = UDim2.new(0, 250, 0, 8)
					TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextLabel4.Text = v88.Title
					TextLabel4.Position = UDim2.new(0, 45, 0, 12)

					if #v88.Desc > 0 then
						TextLabel5.Name = "ToggleDesc"
						TextLabel5.Parent = TextButton6
						TextLabel5.TextWrapped = true
						TextLabel5.BorderSizePixel = 0
						TextLabel5.TextSize = 12
						TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
						TextLabel5.TextTransparency = 0.5
						TextLabel5.TextYAlignment = Enum.TextYAlignment.Top
						TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
						TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel5.BackgroundTransparency = 1
						TextLabel5.Size = UDim2.new(0, 250, 1, -13)
						TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
						TextLabel5.Text = v88.Desc
						TextLabel5.Position = UDim2.new(0, 45, 0, 23)

						local function v102()
							local v103 = math.max(45, TextLabel5.TextBounds.Y + 28)

							TextButton6.Size = UDim2.new(1, 0, 0, v103)
						end

						TextLabel5:GetPropertyChangedSignal("Text"):Connect(v102)
						TextLabel5:GetPropertyChangedSignal("TextBounds"):Connect(v102)
						v102()
					end

					Frame11.Name = "ToggleFrame"
					Frame11.Parent = TextButton6
					Frame11.BorderSizePixel = 0
					Frame11.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
					Frame11.AnchorPoint = Vector2.new(0, 0.5)
					Frame11.Size = UDim2.new(0, 42, 0, 21)
					Frame11.Position = UDim2.new(1, -55, 0.5, 0)
					Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
					Frame11.BackgroundTransparency = 0.4
					UICorner9.Parent = Frame11
					UICorner9.CornerRadius = UDim.new(1, 0)
					UIStroke6.Parent = Frame11
					UIStroke6.Transparency = 0.68
					UIStroke6.Color = Color3.fromRGB(255, 255, 255)
					Frame12.Name = "ToggleCircle"
					Frame12.Parent = Frame11
					Frame12.BorderSizePixel = 0
					Frame12.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					Frame12.AnchorPoint = Vector2.new(0, 0.5)
					Frame12.Size = UDim2.new(0, 15, 0, 15)
					Frame12.Position = UDim2.new(0, 3, 0.5, 0)
					Frame12.BorderColor3 = Color3.fromRGB(0, 0, 0)
					Frame12.BackgroundTransparency = 0.75
					UICorner10.Parent = Frame12
					UICorner10.CornerRadius = UDim.new(1, 0)
					UIStroke7.Parent = Frame12
					UIStroke7.Transparency = 0.85
					UIStroke7.Color = Color3.fromRGB(255, 255, 255)
					t5.SetBoolean = function(p14, p15)
						if p15 then
							TweenService:Create(Frame12, TweenInfo.new(0.35, Enum.EasingStyle.Quad), {
								Position = UDim2.new(0, 24, 0.5, 0),
								BackgroundTransparency = 0.3
							}):Play()
							TweenService:Create(Frame11, TweenInfo.new(0.35, Enum.EasingStyle.Quad), {
								BackgroundTransparency = 0.55
							}):Play()
						else
							TweenService:Create(Frame12, TweenInfo.new(0.35, Enum.EasingStyle.Quad), {
								Position = UDim2.new(0, 3, 0.5, 0),
								BackgroundTransparency = 0.3
							}):Play()
							TweenService:Create(Frame11, TweenInfo.new(0.35, Enum.EasingStyle.Quad), {
								BackgroundTransparency = 0.75
							}):Play()
						end

						p14.Value = p15
						v88.Callback(p15)
					end
					t5:SetBoolean(t5.Value)
					TextButton6.Activated:Connect(function()
						t5:SetBoolean(not t5.Value)
					end)
					t2[TextButton6] = CanvasGroup3

					return t5
				end,
				AddButton = function(p16, p17)
					local v104 = v7({
						Title = "Button",
						Callback = function()
						end
					}, p17)

					v104.Desc = v104.Desc or v104.Description or ""

					local TextButton6 = Instance.new("TextButton")
					local UICorner8 = Instance.new("UICorner")
					local UIStroke5 = Instance.new("UIStroke")
					local ImageLabel7 = Instance.new("ImageLabel")
					local TextLabel4 = Instance.new("TextLabel")
					local TextLabel5 = Instance.new("TextLabel")
					local ImageLabel8 = Instance.new("ImageLabel")

					TextButton6.Name = "Button"
					TextButton6.Parent = ScrollingFrame2
					TextButton6.BorderSizePixel = 0
					TextButton6.BackgroundColor3 = Color3.fromRGB(29, 32, 41)
					TextButton6.Selectable = false
					TextButton6.BackgroundTransparency = 0.32
					TextButton6.Size = UDim2.new(1, 0, 0, 35)
					TextButton6.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextButton6.Text = ""
					UICorner8.Parent = TextButton6
					UICorner8.CornerRadius = UDim.new(0, 15)
					UIStroke5.Parent = TextButton6
					UIStroke5.Transparency = 0.68
					UIStroke5.Color = Color3.fromRGB(255, 255, 255)
					UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					ImageLabel7.Name = "ButtonIcon"
					ImageLabel7.Parent = TextButton6
					ImageLabel7.BorderSizePixel = 0
					ImageLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					ImageLabel7.AnchorPoint = Vector2.new(0, 0.5)
					ImageLabel7.Image = v67.Icon
					ImageLabel7.Size = UDim2.new(0, 20, 0, 20)
					ImageLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
					ImageLabel7.BackgroundTransparency = 1
					ImageLabel7.Position = UDim2.new(0, 12, 0.5, 0)
					TextLabel4.Name = "ButtonTitle"
					TextLabel4.Parent = TextButton6
					TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
					TextLabel4.BorderSizePixel = 0
					TextLabel4.TextSize = 13
					TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
					TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel4.BackgroundTransparency = 1
					TextLabel4.Size = UDim2.new(0, 250, 0, 8)
					TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextLabel4.Text = v104.Title
					TextLabel4.Position = UDim2.new(0, 45, 0, 12)

					if #v104.Desc > 0 then
						TextLabel5.Name = "ButtonDesc"
						TextLabel5.Parent = TextButton6
						TextLabel5.TextWrapped = true
						TextLabel5.BorderSizePixel = 0
						TextLabel5.TextSize = 12
						TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
						TextLabel5.TextTransparency = 0.5
						TextLabel5.TextYAlignment = Enum.TextYAlignment.Top
						TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
						TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel5.BackgroundTransparency = 1
						TextLabel5.Size = UDim2.new(0, 250, 1, -13)
						TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
						TextLabel5.Text = v104.Desc
						TextLabel5.Position = UDim2.new(0, 45, 0, 23)

						local function v112()
							local v113 = math.max(45, TextLabel5.TextBounds.Y + 28)

							TextButton6.Size = UDim2.new(1, 0, 0, v113)
						end

						TextLabel5:GetPropertyChangedSignal("Text"):Connect(v112)
						TextLabel5:GetPropertyChangedSignal("TextBounds"):Connect(v112)
						v112()
					end

					ImageLabel8.Name = "ButtonClickingIcon"
					ImageLabel8.Parent = TextButton6
					ImageLabel8.BorderSizePixel = 0
					ImageLabel8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					ImageLabel8.AnchorPoint = Vector2.new(0, 0.5)
					ImageLabel8.Image = "rbxassetid://71717005104586"
					ImageLabel8.Size = UDim2.new(0, 25, 0, 25)
					ImageLabel8.BorderColor3 = Color3.fromRGB(0, 0, 0)
					ImageLabel8.BackgroundTransparency = 1
					ImageLabel8.Position = UDim2.new(1, -40, 0.5, 0)
					TextButton6.Activated:Connect(v104.Callback)
					t2[TextButton6] = CanvasGroup3
				end,
				AddDropdown = function(p18, p19)
					local v114 = v7({
						Title = "Dropdown",
						Multi = false,
						Values = {},
						Callback = function()
						end
					}, p19)

					v114.Default = v114.Default or v114.Mutli and {} or ""
					v114.Desc = v114.Desc or v114.Description or ""

					local t6 = {
						Select = v114.Default,
						Lists = v114.Values
					}
					local Frame11 = Instance.new("Frame")
					local UICorner8 = Instance.new("UICorner")
					local UIStroke5 = Instance.new("UIStroke")
					local ImageLabel7 = Instance.new("ImageLabel")
					local TextLabel4 = Instance.new("TextLabel")
					local TextLabel5 = Instance.new("TextLabel")
					local TextButton6 = Instance.new("TextButton")
					local UICorner9 = Instance.new("UICorner")
					local UIStroke6 = Instance.new("UIStroke")
					local TextLabel6 = Instance.new("TextLabel")
					local ImageLabel8 = Instance.new("ImageLabel")

					Frame11.Name = "Dropdown"
					Frame11.Parent = ScrollingFrame2
					Frame11.BorderSizePixel = 0
					Frame11.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
					Frame11.Size = UDim2.new(1, 0, 0, 35)
					Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
					Frame11.BackgroundTransparency = 0.34
					UICorner8.Parent = Frame11
					UICorner8.CornerRadius = UDim.new(0, 15)
					UIStroke5.Parent = Frame11
					UIStroke5.Transparency = 0.68
					UIStroke5.Color = Color3.fromRGB(255, 255, 255)
					UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					ImageLabel7.Name = "DropdownIcon"
					ImageLabel7.Parent = Frame11
					ImageLabel7.BorderSizePixel = 0
					ImageLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					ImageLabel7.AnchorPoint = Vector2.new(0, 0.5)
					ImageLabel7.Image = v67.Icon
					ImageLabel7.Size = UDim2.new(0, 20, 0, 20)
					ImageLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
					ImageLabel7.BackgroundTransparency = 1
					ImageLabel7.Position = UDim2.new(0, 12, 0.5, 0)
					TextLabel4.Name = "DropdownTitle"
					TextLabel4.Parent = Frame11
					TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
					TextLabel4.BorderSizePixel = 0
					TextLabel4.TextSize = 13
					TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
					TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel4.BackgroundTransparency = 1
					TextLabel4.Size = UDim2.new(0, 175, 0, 8)
					TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextLabel4.Text = v114.Title
					TextLabel4.Position = UDim2.new(0, 45, 0, 12)

					if #v114.Desc > 0 then
						TextLabel5.Name = "DropdownDesc"
						TextLabel5.Parent = Frame11
						TextLabel5.TextWrapped = true
						TextLabel5.BorderSizePixel = 0
						TextLabel5.TextSize = 12
						TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
						TextLabel5.TextTransparency = 0.5
						TextLabel5.TextYAlignment = Enum.TextYAlignment.Top
						TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
						TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel5.BackgroundTransparency = 1
						TextLabel5.Size = UDim2.new(0, 175, 1, -13)
						TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
						TextLabel5.Text = v114.Desc
						TextLabel5.Position = UDim2.new(0, 45, 0, 23)

						local function v127()
							local v128 = math.max(45, TextLabel5.TextBounds.Y + 28)

							Frame11.Size = UDim2.new(1, 0, 0, v128)
						end

						TextLabel5:GetPropertyChangedSignal("Text"):Connect(v127)
						TextLabel5:GetPropertyChangedSignal("TextBounds"):Connect(v127)
						v127()
					end

					TextButton6.Name = "DropdownFrame"
					TextButton6.Parent = Frame11
					TextButton6.BorderSizePixel = 0
					TextButton6.BackgroundColor3 = Color3.fromRGB(29, 32, 41)
					TextButton6.Selectable = false
					TextButton6.AnchorPoint = Vector2.new(0, 0.5)
					TextButton6.BackgroundTransparency = 0.4
					TextButton6.Size = UDim2.new(0, 100, 0, 25)
					TextButton6.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextButton6.Text = ""
					TextButton6.Position = UDim2.new(1, -110, 0.5, 0)
					UICorner9.Parent = TextButton6
					UIStroke6.Parent = TextButton6
					UIStroke6.Transparency = 0.68
					UIStroke6.Color = Color3.fromRGB(255, 255, 255)
					UIStroke6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					TextLabel6.Name = "SelectValue"
					TextLabel6.Parent = TextButton6
					TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd
					TextLabel6.BorderSizePixel = 0
					TextLabel6.TextSize = 12
					TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel6.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
					TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel6.BackgroundTransparency = 1
					TextLabel6.Size = UDim2.new(1, -40, 1, 0)
					TextLabel6.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextLabel6.Text = ""
					TextLabel6.Position = UDim2.new(0, 10, 0, 0)
					ImageLabel8.Name = "DropIcon"
					ImageLabel8.Parent = TextButton6
					ImageLabel8.BorderSizePixel = 0
					ImageLabel8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					ImageLabel8.AnchorPoint = Vector2.new(0, 0.5)
					ImageLabel8.Image = "rbxassetid://78894082796291"
					ImageLabel8.Size = UDim2.new(0, 20, 0, 20)
					ImageLabel8.BorderColor3 = Color3.fromRGB(0, 0, 0)
					ImageLabel8.BackgroundTransparency = 1
					ImageLabel8.Position = UDim2.new(1, -25, 0.5, 0)

					local Frame12 = Instance.new("Frame")
					local UICorner10 = Instance.new("UICorner")
					local UIStroke7 = Instance.new("UIStroke")
					local UIGradient4 = Instance.new("UIGradient")
					local ScrollingFrame3 = Instance.new("ScrollingFrame")
					local UIListLayout4 = Instance.new("UIListLayout")
					local UIPadding4 = Instance.new("UIPadding")

					Frame12.Name = "Dropdown_" .. tostring(v114.Title)
					Frame12.Parent = CanvasGroup2
					Frame12.BorderSizePixel = 0
					Frame12.BackgroundColor3 = Color3.fromRGB(25, 29, 39)
					Frame12.ClipsDescendants = true
					Frame12.Position = UDim2.new(0, 632, 0, 375)
					Frame12.BorderColor3 = Color3.fromRGB(0, 0, 0)
					Frame12.BackgroundTransparency = 0.16
					Frame12.Size = UDim2.new(0, 150, 0, 0)
					UICorner10.Parent = Frame12
					UICorner10.CornerRadius = UDim.new(0, 24)
					UIStroke7.Parent = Frame12
					UIStroke7.Transparency = 0.38
					UIStroke7.Color = Color3.fromRGB(255, 255, 255)
					UIGradient4.Parent = UIStroke7
					UIGradient4.Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 0.275),
						NumberSequenceKeypoint.new(0.496, 0),
						NumberSequenceKeypoint.new(1, 0.26875)
					})
					ScrollingFrame3.Name = "Lists"
					ScrollingFrame3.Parent = Frame12
					ScrollingFrame3.BorderSizePixel = 0
					ScrollingFrame3.CanvasSize = UDim2.new(0, 0, 1, 0)
					ScrollingFrame3.ScrollBarImageTransparency = 1
					ScrollingFrame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					ScrollingFrame3.Selectable = false
					ScrollingFrame3.Size = UDim2.new(1, 0, 1, 0)
					ScrollingFrame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
					ScrollingFrame3.ScrollBarThickness = 0
					ScrollingFrame3.BackgroundTransparency = 1
					UIListLayout4.Parent = ScrollingFrame3
					UIListLayout4.Padding = UDim.new(0, 4)
					UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
					UIPadding4.Parent = ScrollingFrame3
					UIPadding4.PaddingTop = UDim.new(0, 5)
					UIPadding4.PaddingRight = UDim.new(0, 7)
					UIPadding4.PaddingLeft = UDim.new(0, 7)
					UIPadding4.PaddingBottom = UDim.new(0, 5)
					TextButton6.Activated:Connect(function()
						for _, child in pairs(CanvasGroup2:GetChildren()) do
							if not child:IsA("TextButton") then
								child.Visible = false
							end
						end

						Frame7.BackgroundTransparency = 1
						Frame7.Visible = true
						Frame12.Visible = true
						Frame12.Size = UDim2.new(0, 150, 0, math.max(10, Frame12.Size.X.Offset - 50))
						CanvasGroup2.Visible = true
						local camera = workspace.CurrentCamera
						local viewport = camera and camera.ViewportSize or Vector2.new(800, 600)
						local popupWidth = 150
						local popupHeight = math.min(350, UIListLayout4.AbsoluteContentSize.Y + 10)
						local anchor = TextButton6.AbsolutePosition
						local anchorSize = TextButton6.AbsoluteSize
						local popupX = math.clamp(anchor.X + anchorSize.X - popupWidth, 8, math.max(8, viewport.X - popupWidth - 8))
						local popupY = anchor.Y + anchorSize.Y + 8
						if popupY + popupHeight > viewport.Y - 8 then
							popupY = math.max(8, anchor.Y - popupHeight - 8)
						end
						Frame12.Position = UDim2.fromOffset(popupX, popupY)
						TweenService:Create(Frame7, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
							BackgroundTransparency = 0.5
						}):Play()
						TweenService:Create(CanvasGroup2, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
							GroupTransparency = 0
						}):Play()
						TweenService:Create(Frame12, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
							Size = UDim2.new(0, 150, 0, math.min(350, UIListLayout4.AbsoluteContentSize.Y + 10))
						}):Play()

						if UIListLayout4.AbsoluteContentSize.Y + 10 > 350 then
							ScrollingFrame3.CanvasSize = UDim2.new(0, 0, 0, UIListLayout4.AbsoluteContentSize.Y + 10)
						else
							ScrollingFrame3.CanvasSize = UDim2.new(0, 0, 0, 0)
						end
					end)
					Frame12.MouseEnter:Connect(function()
						TextButton4.Active = false
					end)
					Frame12.MouseLeave:Connect(function()
						TextButton4.Active = true
					end)
					t6.Set = function(p20, p21)
						p20.Select = p21 or p20.Select

						if typeof(p20.Select) == "string" then
							p20.Select = { p20.Select }
						end

						for _, child in pairs(ScrollingFrame3:GetChildren()) do
							if child:IsA("TextButton") then
								if table.find(p20.Select, child.OptionName.Text) then
									TweenService:Create(child.OptionName, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										TextTransparency = 0
									}):Play()
									TweenService:Create(child.SelectDot, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										BackgroundTransparency = 0
									}):Play()
									TweenService:Create(child, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										BackgroundTransparency = 0.85
									}):Play()
									TweenService:Create(child.UIStroke, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										Transparency = 0.7
									}):Play()
								else
									TweenService:Create(child.OptionName, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										TextTransparency = 0.5
									}):Play()
									TweenService:Create(child.SelectDot, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										BackgroundTransparency = 1
									}):Play()
									TweenService:Create(child, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										BackgroundTransparency = 1
									}):Play()
									TweenService:Create(child.UIStroke, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										Transparency = 0.85
									}):Play()
								end
							end
						end

						local text = table.concat(p20.Select, ",")

						TextLabel6.Text = text

						if v114.Multi then
							v114.Callback(p20.Select)
						else
							v114.Callback(text)
						end
					end
					t6.Add = function(p22, p23)
						local TextButton7 = Instance.new("TextButton")
						local UIStroke8 = Instance.new("UIStroke")
						local UIGradient5 = Instance.new("UIGradient")
						local UICorner11 = Instance.new("UICorner")
						local Frame13 = Instance.new("Frame")
						local UICorner12 = Instance.new("UICorner")
						local TextLabel7 = Instance.new("TextLabel")

						TextButton7.Name = tostring(p23)
						TextButton7.Parent = ScrollingFrame3
						TextButton7.BorderSizePixel = 0
						TextButton7.AutoButtonColor = false
						TextButton7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						TextButton7.Selectable = false
						TextButton7.BackgroundTransparency = 1
						TextButton7.Size = UDim2.new(1, 0, 0, 30)
						TextButton7.BorderColor3 = Color3.fromRGB(0, 0, 0)
						TextButton7.Text = ""
						UIStroke8.Parent = TextButton7
						UIStroke8.Transparency = 0.85
						UIStroke8.Color = Color3.fromRGB(255, 255, 255)
						UIStroke8.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
						UIGradient5.Parent = UIStroke8
						UIGradient5.Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, 0.275),
							NumberSequenceKeypoint.new(0.496, 0),
							NumberSequenceKeypoint.new(1, 0.26875)
						})
						UICorner11.Parent = TextButton7
						UICorner11.CornerRadius = UDim.new(0, 13)
						Frame13.Name = "SelectDot"
						Frame13.Parent = TextButton7
						Frame13.BorderSizePixel = 0
						Frame13.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						Frame13.AnchorPoint = Vector2.new(0, 0.5)
						Frame13.Size = UDim2.new(0, 7, 0, 7)
						Frame13.Position = UDim2.new(0, 8, 0.5, 0)
						Frame13.BorderColor3 = Color3.fromRGB(0, 0, 0)
						Frame13.BackgroundTransparency = 1
						UICorner12.Parent = Frame13
						UICorner12.CornerRadius = UDim.new(0, 13)
						TextLabel7.Name = "OptionName"
						TextLabel7.Parent = TextButton7
						TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd
						TextLabel7.BorderSizePixel = 0
						TextLabel7.TextSize = 13
						TextLabel7.TextXAlignment = Enum.TextXAlignment.Left
						TextLabel7.TextTransparency = 0.5
						TextLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel7.Font = Enum.Font.GothamBold
						TextLabel7.TextColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel7.BackgroundTransparency = 1
						TextLabel7.Size = UDim2.new(1, -35, 1, 0)
						TextLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
						TextLabel7.Text = tostring(p23)
						TextLabel7.Position = UDim2.new(0, 25, 0, 0)
						TextButton7.Activated:Connect(function()
							if v114.Multi then
								if TextButton7.BackgroundTransparency >= 0.999 then
									table.insert(t6.Select, TextLabel7.Text)
								else
									for k, v in pairs(t6.Select) do
										if v == TextLabel7.Text then
											table.remove(t6.Select, k)

											break
										end
									end
								end
							else
								t6.Select = { TextLabel7.Text }
							end

							t6:Set(t6.Select)
						end)
					end
					t6.Clear = function()
						for _, child in pairs(ScrollingFrame3:GetChildren()) do
							if child:IsA("TextButton") then
								child:Remove()
							end
						end

						t6.Lists = {}
						t6.Select = {}
					end
					t6.Refresh = function(p24, p25)
						p24:Clear()

						for _, v in pairs(p25) do
							p24:Add(v)
						end

						t6.Lists = p25
					end
					t6:Refresh(v114.Values)
					t6:Set(v114.Default)

					return t6
				end
			}

			local function addSlider(p26, p27)
				local v155 = v7({
					Title = "Slider",
					Max = 100,
					Min = 1,
					Default = 1,
					Callback = function()
					end
				}, p27)
				local t7 = {
					Value = v155.Default,
					Min = v155.Min,
					Max = v155.Max
				}

				v155.Desc = v155.Desc or v155.Description or ""

				local Frame11 = Instance.new("Frame")
				local UICorner8 = Instance.new("UICorner")
				local UIStroke5 = Instance.new("UIStroke")
				local ImageLabel7 = Instance.new("ImageLabel")
				local TextLabel4 = Instance.new("TextLabel")
				local TextLabel5 = Instance.new("TextLabel")
				local Frame12 = Instance.new("Frame")
				local UICorner9 = Instance.new("UICorner")
				local UIStroke6 = Instance.new("UIStroke")
				local Frame13 = Instance.new("Frame")
				local UICorner10 = Instance.new("UICorner")
				local UIStroke7 = Instance.new("UIStroke")
				local TextLabel6 = Instance.new("TextLabel")
				local UITextSizeConstraint = Instance.new("UITextSizeConstraint")

				Frame11.Name = "Slider"
				Frame11.Parent = ScrollingFrame2
				Frame11.BorderSizePixel = 0
				Frame11.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
				Frame11.Size = UDim2.new(1, 0, 0, 35)
				Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame11.BackgroundTransparency = 0.34
				UICorner8.Parent = Frame11
				UICorner8.CornerRadius = UDim.new(0, 15)
				UIStroke5.Parent = Frame11
				UIStroke5.Transparency = 0.68
				UIStroke5.Color = Color3.fromRGB(255, 255, 255)
				UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				ImageLabel7.Name = "SliderIcon"
				ImageLabel7.Parent = Frame11
				ImageLabel7.BorderSizePixel = 0
				ImageLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				ImageLabel7.AnchorPoint = Vector2.new(0, 0.5)
				ImageLabel7.Image = v67.Icon
				ImageLabel7.Size = UDim2.new(0, 20, 0, 20)
				ImageLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
				ImageLabel7.BackgroundTransparency = 1
				ImageLabel7.Position = UDim2.new(0, 12, 0.5, 0)
				TextLabel4.Name = "SliderTitle"
				TextLabel4.Parent = Frame11
				TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
				TextLabel4.BorderSizePixel = 0
				TextLabel4.TextSize = 13
				TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
				TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.BackgroundTransparency = 1
				TextLabel4.Size = UDim2.new(0, 135, 0, 8)
				TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel4.Text = v155.Title
				TextLabel4.Position = UDim2.new(0, 45, 0, 12)

				if #v155.Desc > 0 then
					TextLabel5.Name = "SliderDesc"
					TextLabel5.Parent = Frame11
					TextLabel5.TextWrapped = true
					TextLabel5.BorderSizePixel = 0
					TextLabel5.TextSize = 12
					TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel5.TextTransparency = 0.5
					TextLabel5.TextYAlignment = Enum.TextYAlignment.Top
					TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
					TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel5.BackgroundTransparency = 1
					TextLabel5.Size = UDim2.new(0, 135, 1, -23)
					TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextLabel5.Text = v155.Desc
					TextLabel5.Position = UDim2.new(0, 45, 0, 23)

					local function v171()
						local v172 = math.max(45, TextLabel5.TextBounds.Y + 28)

						Frame11.Size = UDim2.new(1, 0, 0, v172)
					end

					TextLabel5:GetPropertyChangedSignal("Text"):Connect(v171)
					TextLabel5:GetPropertyChangedSignal("TextBounds"):Connect(v171)
					v171()
				end

				Frame12.Name = "SliderFrame"
				Frame12.Parent = Frame11
				Frame12.BorderSizePixel = 0
				Frame12.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
				Frame12.AnchorPoint = Vector2.new(0, 0.5)
				Frame12.Size = UDim2.new(0, 130, 0, 8)
				Frame12.Position = UDim2.new(1, -170, 0.5, 0)
				Frame12.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame12.BackgroundTransparency = 0.35
				UICorner9.Parent = Frame12
				UICorner9.CornerRadius = UDim.new(0, 15)
				UIStroke6.Parent = Frame12
				UIStroke6.Transparency = 0.68
				UIStroke6.Color = Color3.fromRGB(255, 255, 255)
				UIStroke6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				Frame13.Name = "SliderDraggable"
				Frame13.Parent = Frame12
				Frame13.BorderSizePixel = 0
				Frame13.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				Frame13.Size = UDim2.new(0, 50, 1, 0)
				Frame13.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame13.BackgroundTransparency = 0.65
				UICorner10.Parent = Frame13
				UICorner10.CornerRadius = UDim.new(0, 15)
				UIStroke7.Parent = Frame13
				UIStroke7.Transparency = 0.85
				UIStroke7.Color = Color3.fromRGB(255, 255, 255)
				UIStroke7.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				TextLabel6.Name = "SliderValue"
				TextLabel6.Parent = Frame11
				TextLabel6.AnchorPoint = Vector2.new(0, 0.5)
				TextLabel6.BackgroundColor3 = Color3.new(1, 1, 1)
				TextLabel6.BackgroundTransparency = 1
				TextLabel6.BorderColor3 = Color3.new(0, 0, 0)
				TextLabel6.BorderSizePixel = 0
				TextLabel6.Position = UDim2.new(1, -35, 0.5, -1)
				TextLabel6.Size = UDim2.new(0, 25, 0, 15)
				TextLabel6.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
				TextLabel6.Text = ""
				TextLabel6.TextColor3 = Color3.new(1, 1, 1)
				TextLabel6.TextScaled = true
				TextLabel6.TextSize = 11
				TextLabel6.TextWrapped = true
				UITextSizeConstraint.Parent = TextLabel6
				UITextSizeConstraint.MaxTextSize = 11

				local u173 = false

				local function v174(p28, p29)
					local v175 = math.floor(p28 / p29 + math.sign(p28) * 0.5) * p29

					if v175 < 0 then
						v175 += p29
					end

					return v175
				end

				t7.Set = function(p30, p31)
					local values = math.clamp(v174(p31, 1), v155.Min, v155.Max)

					t7.Values = values
					TextLabel6.Text = tostring(values)
					v155.Callback(t7.Values)
					TweenService:Create(Frame13, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {
						Size = UDim2.fromScale((values - t7.Min) / (t7.Max - t7.Min), 1)
					}):Play()
				end
				Frame12.InputBegan:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
						u173 = true
					end
				end)
				UserInputService.InputEnded:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
						u173 = false
					end
				end)
				UserInputService.InputChanged:Connect(function(input)
					if u173 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
						t7:Set(t7.Min + (t7.Max - t7.Min) * math.clamp((input.Position.X - Frame12.AbsolutePosition.X) / Frame12.AbsoluteSize.X, 0, 1))
					end
				end)
				t7:Set(v155.Default)

				return t7
			end

			t4.AddSlider = addSlider
			t4.AddTextbox = function(p32, p33)
				local v177 = v7({
					Title = "Textbox",
					PlaceHolder = "Enter here...",
					Default = "",
					Callback = function()
					end
				}, p33)

				v177.Desc = v177.Desc or v177.Description or ""

				local Frame11 = Instance.new("Frame")
				local ImageLabel7 = Instance.new("ImageLabel")
				local TextLabel4 = Instance.new("TextLabel")
				local TextLabel5 = Instance.new("TextLabel")
				local Frame12 = Instance.new("Frame")
				local UIStroke5 = Instance.new("UIStroke")
				local UICorner8 = Instance.new("UICorner")
				local TextBox = Instance.new("TextBox")
				local UIStroke6 = Instance.new("UIStroke")
				local UICorner9 = Instance.new("UICorner")

				Frame11.Name = "Textbox"
				Frame11.Parent = ScrollingFrame2
				Frame11.BorderSizePixel = 0
				Frame11.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
				Frame11.Size = UDim2.new(1, 0, 0, 52)
				Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame11.BackgroundTransparency = 0.34
				ImageLabel7.Name = "TexboxIcon"
				ImageLabel7.Parent = Frame11
				ImageLabel7.BorderSizePixel = 0
				ImageLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				ImageLabel7.AnchorPoint = Vector2.new(0, 0.5)
				ImageLabel7.Image = v67.Icon
				ImageLabel7.Size = UDim2.new(0, 20, 0, 20)
				ImageLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
				ImageLabel7.BackgroundTransparency = 1
				ImageLabel7.Position = UDim2.new(0, 12, 0.5, 0)
				TextLabel4.Name = "TextboxTItle"
				TextLabel4.Parent = Frame11
				TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
				TextLabel4.BorderSizePixel = 0
				TextLabel4.TextSize = 13
				TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
				TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.BackgroundTransparency = 1
				TextLabel4.Size = UDim2.new(0, 175, 0, 8)
				TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel4.Text = "Textbox"
				TextLabel4.Position = UDim2.new(0, 45, 0, 12)

				if #v177.Desc > 0 then
					TextLabel5.Name = "TextboxDesc"
					TextLabel5.Parent = Frame11
					TextLabel5.TextWrapped = true
					TextLabel5.BorderSizePixel = 0
					TextLabel5.TextSize = 12
					TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel5.TextTransparency = 0.5
					TextLabel5.TextYAlignment = Enum.TextYAlignment.Top
					TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
					TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel5.BackgroundTransparency = 1
					TextLabel5.Size = UDim2.new(0, 175, 1, -13)
					TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextLabel5.Text = v177.Desc
					TextLabel5.Position = UDim2.new(0, 45, 0, 23)

					local function v189()
						local v190 = math.max(45, TextLabel5.TextBounds.Y + 28)

						Frame11.Size = UDim2.new(1, 0, 0, v190)
					end

					TextLabel5:GetPropertyChangedSignal("Text"):Connect(v189)
					TextLabel5:GetPropertyChangedSignal("TextBounds"):Connect(v189)
					v189()
				end

				Frame12.Name = "TextboxFrame"
				Frame12.Parent = Frame11
				Frame12.BorderSizePixel = 0
				Frame12.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
				Frame12.AnchorPoint = Vector2.new(0, 0.5)
				Frame12.Size = UDim2.new(0, 120, 0, 25)
				Frame12.Position = UDim2.new(1, -130, 0.5, 0)
				Frame12.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame12.BackgroundTransparency = 0.9
				UIStroke5.Parent = Frame12
				UIStroke5.Transparency = 0.9
				UIStroke5.Color = Color3.fromRGB(255, 255, 255)
				UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				UICorner8.Parent = Frame12
				TextBox.Parent = Frame12
				TextBox.TextXAlignment = Enum.TextXAlignment.Left
				TextBox.PlaceholderColor3 = Color3.fromRGB(189, 189, 189)
				TextBox.BorderSizePixel = 0
				TextBox.TextSize = 12
				TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextBox.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
				TextBox.ClipsDescendants = true
				TextBox.PlaceholderText = v177.PlaceHolder
				TextBox.Size = UDim2.new(1, -10, 1, 0)
				TextBox.Position = UDim2.new(0, 10, 0, 0)
				TextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextBox.Text = v177.Default
				TextBox.BackgroundTransparency = 1
				UIStroke6.Parent = Frame11
				UIStroke6.Transparency = 0.68
				UIStroke6.Color = Color3.fromRGB(255, 255, 255)
				UIStroke6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				UICorner9.Parent = Frame11
				UICorner9.CornerRadius = UDim.new(0, 15)

				local function set(p34, p35)
					TextBox.Text = p35
					v177.Callback(TextBox.Text)
				end

				local t8 = {
					Set = set
				}

				TextBox.FocusLost:Connect(function()
					t8:Set(TextBox.Text)
				end)

				return t8
			end
			t4.AddParagraph = function(p36, p37)
				local v192 = v7({
					Title = "Paragraph",
					Content = ""
				}, p37)
				local Frame11 = Instance.new("Frame")
				local ImageLabel7 = Instance.new("ImageLabel")
				local TextLabel4 = Instance.new("TextLabel")
				local TextLabel5 = Instance.new("TextLabel")
				local UIStroke5 = Instance.new("UIStroke")
				local UICorner8 = Instance.new("UICorner")

				Frame11.Name = "Paragraph"
				Frame11.Parent = ScrollingFrame2
				Frame11.BorderSizePixel = 0
				Frame11.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
				Frame11.Size = UDim2.new(1, 0, 0, 52)
				Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame11.BackgroundTransparency = 0.34
				ImageLabel7.Name = "ParagraphIcon"
				ImageLabel7.Parent = Frame11
				ImageLabel7.BorderSizePixel = 0
				ImageLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				ImageLabel7.AnchorPoint = Vector2.new(0, 0.5)
				ImageLabel7.Image = v67.Icon
				ImageLabel7.Size = UDim2.new(0, 20, 0, 20)
				ImageLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
				ImageLabel7.BackgroundTransparency = 1
				ImageLabel7.Position = UDim2.new(0, 12, 0.5, 0)
				TextLabel4.Name = "ParagraphTitle"
				TextLabel4.Parent = Frame11
				TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
				TextLabel4.BorderSizePixel = 0
				TextLabel4.TextSize = 13
				TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
				TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.BackgroundTransparency = 1
				TextLabel4.Size = UDim2.new(1, -65, 0, 8)
				TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel4.Text = v192.Title
				TextLabel4.Position = UDim2.new(0, 45, 0, 12)

				if #v192.Content > 0 then
					TextLabel5.Name = "ParagraphDesc"
					TextLabel5.Parent = Frame11
					TextLabel5.TextWrapped = true
					TextLabel5.BorderSizePixel = 0
					TextLabel5.TextSize = 12
					TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel5.TextTransparency = 0.5
					TextLabel5.TextYAlignment = Enum.TextYAlignment.Top
					TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
					TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel5.BackgroundTransparency = 1
					TextLabel5.Size = UDim2.new(1, -65, 1, -13)
					TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextLabel5.Text = v192.Content
					TextLabel5.Position = UDim2.new(0, 45, 0, 23)

					local function v200()
						local v201 = math.max(45, TextLabel5.TextBounds.Y + 28)

						Frame11.Size = UDim2.new(1, 0, 0, v201)
					end

					TextLabel5:GetPropertyChangedSignal("Text"):Connect(v200)
					TextLabel5:GetPropertyChangedSignal("TextBounds"):Connect(v200)
					v200()
				end

				UIStroke5.Parent = Frame11
				UIStroke5.Transparency = 0.68
				UIStroke5.Color = Color3.fromRGB(255, 255, 255)
				UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				UICorner8.Parent = Frame11
				UICorner8.CornerRadius = UDim.new(0, 15)

				local t9 = {
					SetTitle = function(p38, p39)
						TextLabel4.Text = p39
					end,
					SetDesc = function(p40, p41)
						if #v192.Desc ~= 0 then
							TextLabel5.Text = p41

							return
						end

						warn("⚠ Paragraph didnt have content")
					end
				}

				return t9
			end
			t4.AddLabel = function(p42, p43)
				local v202 = v7({
					Title = "Label"
				}, p43)
				local Frame11 = Instance.new("Frame")
				local ImageLabel7 = Instance.new("ImageLabel")
				local TextLabel4 = Instance.new("TextLabel")
				local UIStroke5 = Instance.new("UIStroke")
				local UICorner8 = Instance.new("UICorner")

				Instance.new("UIStroke")
				Frame11.Name = "Label"
				Frame11.Parent = ScrollingFrame2
				Frame11.BorderSizePixel = 0
				Frame11.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
				Frame11.Size = UDim2.new(1, 0, 0, 35)
				Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame11.BackgroundTransparency = 0.34
				ImageLabel7.Name = "LabelIcon"
				ImageLabel7.Parent = Frame11
				ImageLabel7.BorderSizePixel = 0
				ImageLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				ImageLabel7.AnchorPoint = Vector2.new(0, 0.5)
				ImageLabel7.Image = v67.Icon
				ImageLabel7.Size = UDim2.new(0, 20, 0, 20)
				ImageLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
				ImageLabel7.BackgroundTransparency = 1
				ImageLabel7.Position = UDim2.new(0, 12, 0.5, 0)
				TextLabel4.Name = "LabelTitle"
				TextLabel4.Parent = Frame11
				TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
				TextLabel4.BorderSizePixel = 0
				TextLabel4.TextSize = 13
				TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
				TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.BackgroundTransparency = 1
				TextLabel4.Size = UDim2.new(1, -65, 0, 8)
				TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel4.Text = v202.Title
				TextLabel4.Position = UDim2.new(0, 45, 0, 12)
				UIStroke5.Parent = Frame11
				UIStroke5.Transparency = 0.68
				UIStroke5.Color = Color3.fromRGB(255, 255, 255)
				UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				UICorner8.Parent = Frame11
				UICorner8.CornerRadius = UDim.new(0, 15)

				local t10 = {
					SetTitle = function(p44, p45)
						TextLabel4.Text = p45
					end
				}

				return t10
			end

			return t4
		end

		return t3
	end
}

return t1-- discord.gg/syncrypt

local obj = setmetatable({}, {
	__index = function(p1, p2)
		return game:GetService(p2)
	end
})
local t2 = {}
local UserInputService = obj.UserInputService
local TweenService = obj.TweenService
local CoreGui = game:WaitForChild("CoreGui")

local function v7(p3, p4)
	local v8 = p4 or {}

	for k, v in pairs(p3) do
		if not v8[k] then
			v8[k] = v
		end
	end

	return v8
end
local function v11(p5)
	if typeof(p5) == "string" then
		return { p5 }
	end

	return p5
end
local function v12(p6, p7)
	local u13
	local u14
	local Position
	local Position2

	p6.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			u13 = true
			Position = input.Position
			Position2 = p7.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					u13 = false
				end
			end)
		end
	end)
	p6.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			u14 = input
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if input == u14 and u13 then
			local v17 = input.Position - Position
			local uDim2 = UDim2.new(Position2.X.Scale, Position2.X.Offset + v17.X, Position2.Y.Scale, Position2.Y.Offset + v17.Y)

			TweenService:Create(p7, TweenInfo.new(0.1), {
				Position = uDim2
			}):Play()
		end
	end)
end

local t1 = {
	CreateWindow = function(p8, p9)
		local v19 = v7({
			Title = "Night Hub",
			SubTitle = "BETA v1.0",
			Icon = "rbxassetid://81832031961382",
			Size = UDim2.fromOffset(550, 400)
		}, p9)
		local t3 = {
			TotalTab = 0
		}

		if CoreGui:FindFirstChild("GlassLib") then
			CoreGui:FindFirstChild("GlassLib"):Destroy()
		end

		local ScreenGui = Instance.new("ScreenGui")
		local CanvasGroup = Instance.new("CanvasGroup")
		local Frame = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local UIStroke = Instance.new("UIStroke")
		local UIGradient = Instance.new("UIGradient")
		local Folder = Instance.new("Folder")
		local ImageLabel = Instance.new("ImageLabel")
		local Frame2 = Instance.new("Frame")
		local UICorner2 = Instance.new("UICorner")
		local UIGradient2 = Instance.new("UIGradient")
		local Folder2 = Instance.new("Folder")
		local Frame3 = Instance.new("Frame")
		local ScrollingFrame = Instance.new("ScrollingFrame")
		local UIPadding = Instance.new("UIPadding")
		local UIListLayout = Instance.new("UIListLayout")
		local Frame4 = Instance.new("Frame")
		local Folder3 = Instance.new("Folder")
		local TextLabel = Instance.new("TextLabel")
		local ImageLabel2 = Instance.new("ImageLabel")
		local TextLabel2 = Instance.new("TextLabel")
		local Folder4 = Instance.new("Folder")
		local Frame5 = Instance.new("Frame")
		local UICorner3 = Instance.new("UICorner")
		local UIStroke2 = Instance.new("UIStroke")
		local UIListLayout2 = Instance.new("UIListLayout")
		local UIPadding2 = Instance.new("UIPadding")
		local TextButton = Instance.new("TextButton")
		local ImageLabel3 = Instance.new("ImageLabel")
		local Frame6 = Instance.new("Frame")
		local UICorner4 = Instance.new("UICorner")
		local UIStroke3 = Instance.new("UIStroke")
		local TextButton2 = Instance.new("TextButton")
		local ImageLabel4 = Instance.new("ImageLabel")
		local TextButton3 = Instance.new("TextButton")
		local ImageLabel5 = Instance.new("ImageLabel")
		local Frame7 = Instance.new("Frame")
		local UICorner5 = Instance.new("UICorner")
		local CanvasGroup2 = Instance.new("CanvasGroup")

		ScreenGui.Name = "GlassLib"
		ScreenGui.Parent = CoreGui
		ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		CanvasGroup.Name = "Main"
		CanvasGroup.Parent = ScreenGui
		CanvasGroup.BorderSizePixel = 0
		CanvasGroup.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5)
		CanvasGroup.Size = UDim2.fromOffset(v19.Size.X.Offset - 50, v19.Size.Y.Offset - 50)
		CanvasGroup.Position = UDim2.new(0.5, 0, 0.5, 0)
		CanvasGroup.BorderColor3 = Color3.fromRGB(0, 0, 0)
		CanvasGroup.BackgroundTransparency = 1
		CanvasGroup.GroupTransparency = 1
		Frame.Name = "MainGUI"
		Frame.Parent = CanvasGroup
		Frame.BorderSizePixel = 0
		Frame.BackgroundColor3 = Color3.fromRGB(18, 20, 27)
		Frame.AnchorPoint = Vector2.new(0.5, 0.5)
		Frame.Size = UDim2.new(1, -5, 1, -5)
		Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
		Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame.BackgroundTransparency = 0.24
		UICorner.Parent = Frame
		UICorner.CornerRadius = UDim.new(0, 24)
		UIStroke.Parent = Frame
		UIStroke.Transparency = 0.52
		UIStroke.Color = Color3.fromRGB(255, 255, 255)
		UIGradient.Parent = UIStroke
		UIGradient.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.275),
			NumberSequenceKeypoint.new(0.496, 0),
			NumberSequenceKeypoint.new(1, 0.26875)
		})
		Folder.Name = "Decor"
		Folder.Parent = Frame
		ImageLabel.Name = "Topographics"
		ImageLabel.Parent = Folder
		ImageLabel.BorderSizePixel = 0
		ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ImageLabel.ImageTransparency = 0.93
		ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		ImageLabel.Image = "rbxassetid://75167560806495"
		ImageLabel.Size = UDim2.new(1, 55, 1, 25)
		ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ImageLabel.BackgroundTransparency = 1
		ImageLabel.Position = UDim2.new(0.5, 5, 0.5, -10)
		Frame2.Name = "Gradient"
		Frame2.Parent = Folder
		Frame2.BorderSizePixel = 0
		Frame2.BackgroundColor3 = Color3.fromRGB(10, 12, 18)
		Frame2.Size = UDim2.new(1, 0, 0, 80)
		Frame2.Position = UDim2.new(0, 0, 1, -80)
		Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame2.BackgroundTransparency = 0.45
		UICorner2.Parent = Frame2
		UICorner2.CornerRadius = UDim.new(0, 24)
		UIGradient2.Parent = Frame2
		UIGradient2.Rotation = -90
		UIGradient2.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(1, 1)
		})
		Folder2.Name = "Features"
		Folder2.Parent = Frame
		Frame3.Name = "TabFrame"
		Frame3.Parent = Folder2
		Frame3.BorderSizePixel = 0
		Frame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame3.Size = UDim2.new(0, 145, 1, -70)
		Frame3.Position = UDim2.new(0, 10, 0, 60)
		Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame3.BackgroundTransparency = 1
		ScrollingFrame.Name = "TabScroll"
		ScrollingFrame.Parent = Frame3
		ScrollingFrame.BorderSizePixel = 0
		ScrollingFrame.CanvasSize = UDim2.new(0, 0, 1, 0)
		ScrollingFrame.ScrollBarImageTransparency = 1
		ScrollingFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ScrollingFrame.Selectable = false
		ScrollingFrame.Size = UDim2.new(1, 0, 1, 0)
		ScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ScrollingFrame.ScrollBarThickness = 0
		ScrollingFrame.BackgroundTransparency = 1
		UIPadding.Parent = ScrollingFrame
		UIPadding.PaddingRight = UDim.new(0, 4)
		UIPadding.PaddingLeft = UDim.new(0, 4)
		UIListLayout.Parent = ScrollingFrame
		UIListLayout.Padding = UDim.new(0, 5)
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		Frame4.Name = "Topbar"
		Frame4.Parent = Folder2
		Frame4.BorderSizePixel = 0
		Frame4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame4.Size = UDim2.new(1, 0, 0, 55)
		Frame4.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame4.BackgroundTransparency = 1
		Folder3.Name = "Left"
		Folder3.Parent = Frame4
		TextLabel.Name = "SubTitle"
		TextLabel.Parent = Folder3
		TextLabel.BorderSizePixel = 0
		TextLabel.AutoLocalize = false
		TextLabel.TextSize = 12
		TextLabel.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel.TextTransparency = 0.5
		TextLabel.TextYAlignment = Enum.TextYAlignment.Top
		TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
		TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel.BackgroundTransparency = 1
		TextLabel.Size = UDim2.new(0, 200, 1, -28)
		TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel.Text = v19.SubTitle
		TextLabel.Position = UDim2.new(0, 58, 0, 28)
		ImageLabel2.Name = "LogoScript"
		ImageLabel2.Parent = Folder3
		ImageLabel2.BorderSizePixel = 0
		ImageLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ImageLabel2.AnchorPoint = Vector2.new(0, 0.5)
		ImageLabel2.Image = v19.Icon
		ImageLabel2.Size = UDim2.new(0, 45, 0, 45)
		ImageLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ImageLabel2.BackgroundTransparency = 1
		ImageLabel2.Position = UDim2.new(0, 13, 0.5, 0)
		TextLabel2.Name = "TitleScript"
		TextLabel2.Parent = Folder3
		TextLabel2.BorderSizePixel = 0
		TextLabel2.AutoLocalize = false
		TextLabel2.TextSize = 13
		TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel2.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
		TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Size = UDim2.new(0, 200, 0, 12)
		TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel2.Text = v19.Title
		TextLabel2.Position = UDim2.new(0, 58, 0, 15)
		Folder4.Name = "Right"
		Folder4.Parent = Frame4
		Frame5.Name = "UIController"
		Frame5.Parent = Folder4
		Frame5.BorderSizePixel = 0
		Frame5.BackgroundColor3 = Color3.fromRGB(24, 27, 35)
		Frame5.AnchorPoint = Vector2.new(0, 0.5)
		Frame5.Size = UDim2.new(0, 101, 0, 32)
		Frame5.Position = UDim2.new(1, -110, 0.5, 0)
		Frame5.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame5.BackgroundTransparency = 0.35
		UICorner3.Parent = Frame5
		UICorner3.CornerRadius = UDim.new(0, 15)
		UIStroke2.Parent = Frame5
		UIStroke2.Transparency = 0.7
		UIStroke2.Color = Color3.fromRGB(255, 255, 255)
		UIListLayout2.Parent = Frame5
		UIListLayout2.Padding = UDim.new(0, 7)
		UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout2.FillDirection = Enum.FillDirection.Horizontal
		UIPadding2.Parent = Frame5
		UIPadding2.PaddingTop = UDim.new(0, 2)
		UIPadding2.PaddingRight = UDim.new(0, 2)
		UIPadding2.PaddingLeft = UDim.new(0, 3)
		TextButton.Name = "Minimize"
		TextButton.Parent = Frame5
		TextButton.Active = true
		TextButton.BorderSizePixel = 0
		TextButton.AutoButtonColor = false
		TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextButton.Selectable = false
		TextButton.AnchorPoint = Vector2.new(0, 0.5)
		TextButton.BackgroundTransparency = 1
		TextButton.Size = UDim2.new(0, 27, 0, 27)
		TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextButton.Text = ""
		ImageLabel3.Name = "Icon_Minized"
		ImageLabel3.Parent = TextButton
		ImageLabel3.BorderSizePixel = 0
		ImageLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ImageLabel3.AnchorPoint = Vector2.new(0.5, 0.5)
		ImageLabel3.Image = "rbxassetid://136452605242985"
		ImageLabel3.ImageRectSize = Vector2.new(96, 96)
		ImageLabel3.Size = UDim2.new(0, 20, 0, 20)
		ImageLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ImageLabel3.BackgroundTransparency = 1
		ImageLabel3.ImageRectOffset = Vector2.new(288, 672)
		ImageLabel3.Position = UDim2.new(0.5, 0, 0.5, 0)
		Frame6.Name = "HoverMouseFrame"
		Frame6.Parent = TextButton
		Frame6.BorderSizePixel = 0
		Frame6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame6.Size = UDim2.new(1, 0, 1, 0)
		Frame6.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame6.BackgroundTransparency = 1
		UICorner4.Parent = Frame6
		UICorner4.CornerRadius = UDim.new(0, 13)
		UIStroke3.Parent = Frame6
		UIStroke3.Transparency = 1
		UIStroke3.Color = Color3.fromRGB(255, 255, 255)
		UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		TextButton2.Name = "MaxSize"
		TextButton2.Parent = Frame5
		TextButton2.Active = true
		TextButton2.BorderSizePixel = 0
		TextButton2.AutoButtonColor = false
		TextButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextButton2.Selectable = false
		TextButton2.AnchorPoint = Vector2.new(0, 0.5)
		TextButton2.BackgroundTransparency = 1
		TextButton2.Size = UDim2.new(0, 27, 0, 27)
		TextButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextButton2.Text = ""
		ImageLabel4.Name = "Icon_Close"
		ImageLabel4.Parent = TextButton2
		ImageLabel4.BorderSizePixel = 0
		ImageLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ImageLabel4.ImageTransparency = 0.2
		ImageLabel4.AnchorPoint = Vector2.new(0.5, 0.5)
		ImageLabel4.Image = "rbxassetid://136452605242985"
		ImageLabel4.ImageRectSize = Vector2.new(96, 96)
		ImageLabel4.Size = UDim2.new(0, 18, 0, 18)
		ImageLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ImageLabel4.BackgroundTransparency = 1
		ImageLabel4.ImageRectOffset = Vector2.new(580, 194)
		ImageLabel4.Position = UDim2.new(0.5, 0, 0.5, 0)
		TextButton3.Name = "CloseUI"
		TextButton3.Parent = Frame5
		TextButton3.Active = true
		TextButton3.BorderSizePixel = 0
		TextButton3.AutoButtonColor = false
		TextButton3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextButton3.Selectable = false
		TextButton3.AnchorPoint = Vector2.new(0, 0.5)
		TextButton3.BackgroundTransparency = 1
		TextButton3.Size = UDim2.new(0, 27, 0, 27)
		TextButton3.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextButton3.Text = ""
		ImageLabel5.Name = "Icon_Close"
		ImageLabel5.Parent = TextButton3
		ImageLabel5.BorderSizePixel = 0
		ImageLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ImageLabel5.ImageTransparency = 0.2
		ImageLabel5.AnchorPoint = Vector2.new(0.5, 0.5)
		ImageLabel5.Image = "rbxassetid://105957381820378"
		ImageLabel5.ImageRectSize = Vector2.new(96, 96)
		ImageLabel5.Size = UDim2.new(0, 19, 0, 19)
		ImageLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ImageLabel5.BackgroundTransparency = 1
		ImageLabel5.ImageRectOffset = Vector2.new(480, 0)
		ImageLabel5.Position = UDim2.new(0.5, 0, 0.5, 0)

		local Frame8 = Instance.new("Frame")
		local UICorner6 = Instance.new("UICorner")
		local Frame9 = Instance.new("Frame")
		local Folder5 = Instance.new("Folder")

		Frame8.Name = "LayoutFrame"
		Frame8.Parent = Folder2
		Frame8.BorderSizePixel = 0
		Frame8.BackgroundColor3 = Color3.fromRGB(12, 15, 22)
		Frame8.Size = UDim2.new(1, -175, 1, -70)
		Frame8.Position = UDim2.new(0, 165, 0, 60)
		Frame8.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame8.BackgroundTransparency = 0.38
		UICorner6.Parent = Frame8
		UICorner6.CornerRadius = UDim.new(0, 15)
		Frame9.Name = "RealLayout"
		Frame9.Parent = Frame8
		Frame9.BorderSizePixel = 0
		Frame9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame9.Size = UDim2.new(1, 0, 1, 0)
		Frame9.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame9.BackgroundTransparency = 1
		Frame9.ClipsDescendants = true
		Folder5.Name = "PageList"
		Folder5.Parent = Frame9
		Frame7.Name = "DarkZone"
		Frame7.Parent = CanvasGroup
		Frame7.Visible = false
		Frame7.BorderSizePixel = 0
		Frame7.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		Frame7.AnchorPoint = Vector2.new(0.5, 0.5)
		Frame7.Size = UDim2.new(1, -2, 1, -2)
		Frame7.Position = UDim2.new(0.5, 0, 0.5, 0)
		Frame7.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame7.BackgroundTransparency = 1
		UICorner5.Parent = Frame7
		UICorner5.CornerRadius = UDim.new(0, 24)
		CanvasGroup2.Name = "DropdownLists"
		CanvasGroup2.Parent = ScreenGui
		CanvasGroup2.Visible = false
		CanvasGroup2.GroupTransparency = 1
		CanvasGroup2.BorderSizePixel = 0
		CanvasGroup2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		CanvasGroup2.Size = UDim2.new(1, 0, 1, 0)
		CanvasGroup2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		CanvasGroup2.BackgroundTransparency = 1

		local TextButton4 = Instance.new("TextButton")

		TextButton4.Name = "DropdownClose"
		TextButton4.Parent = CanvasGroup2
		TextButton4.BorderSizePixel = 0
		TextButton4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextButton4.Selectable = false
		TextButton4.BackgroundTransparency = 1
		TextButton4.Size = UDim2.new(1, 0, 1, 0)
		TextButton4.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextButton4.Text = ""
		TextButton4.Activated:Connect(function()
			TweenService:Create(Frame7, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
				BackgroundTransparency = 1
			}):Play()
			TweenService:Create(CanvasGroup2, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
				GroupTransparency = 1
			}):Play()
			task.wait(0.2)
			Frame7.Visible = false
			CanvasGroup2.Visible = false
		end)
		-- Window controls: minimize, maximize/restore, and close.
		local normalSize = UDim2.fromOffset(v19.Size.X.Offset + 5, v19.Size.Y.Offset + 5)
		local normalPosition = CanvasGroup.Position
		local isMaximized = false
		local isMinimized = false
		local isClosed = false

		local RestoreButton = Instance.new("TextButton")
		local RestoreCorner = Instance.new("UICorner")
		local RestoreStroke = Instance.new("UIStroke")
		RestoreButton.Name = "NightHubRestore"
		RestoreButton.Parent = ScreenGui
		RestoreButton.AnchorPoint = Vector2.new(0.5, 0.5)
		RestoreButton.Position = UDim2.new(0.5, 0, 0.08, 0)
		RestoreButton.Size = UDim2.fromOffset(150, 38)
		RestoreButton.BackgroundColor3 = Color3.fromRGB(25, 29, 39)
		RestoreButton.BackgroundTransparency = 0.12
		RestoreButton.BorderSizePixel = 0
		RestoreButton.Text = "NightHub  •  Restore"
		RestoreButton.TextColor3 = Color3.fromRGB(255, 255, 255)
		RestoreButton.TextSize = 13
		RestoreButton.Font = Enum.Font.GothamSemibold
		RestoreButton.Visible = false
		RestoreButton.Active = true
		RestoreButton.AutoButtonColor = false
		RestoreCorner.Parent = RestoreButton
		RestoreCorner.CornerRadius = UDim.new(1, 0)
		RestoreStroke.Parent = RestoreButton
		RestoreStroke.Color = Color3.fromRGB(255, 255, 255)
		RestoreStroke.Transparency = 0.45

		local function closeDropdown()
			CanvasGroup2.Visible = false
			CanvasGroup2.GroupTransparency = 1
			Frame7.Visible = false
			Frame7.BackgroundTransparency = 1
		end

		local function restoreWindow()
			if isClosed then return end
			isMinimized = false
			RestoreButton.Visible = false
			CanvasGroup.Visible = true
			TweenService:Create(CanvasGroup, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Size = isMaximized and CanvasGroup.Size or normalSize,
				GroupTransparency = 0
			}):Play()
		end

		TextButton.Activated:Connect(function()
			if isClosed then return end
			closeDropdown()
			isMinimized = true
			CanvasGroup.Visible = false
			RestoreButton.Visible = true
		end)

		RestoreButton.Activated:Connect(restoreWindow)

		TextButton2.Activated:Connect(function()
			if isClosed or isMinimized then return end
			closeDropdown()
			local camera = workspace.CurrentCamera
			local viewport = camera and camera.ViewportSize or Vector2.new(800, 600)
			if isMaximized then
				isMaximized = false
				TweenService:Create(CanvasGroup, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Size = normalSize,
					Position = normalPosition
				}):Play()
			else
				isMaximized = true
				local margin = 20
				TweenService:Create(CanvasGroup, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Size = UDim2.fromOffset(math.max(280, viewport.X - margin * 2), math.max(220, viewport.Y - margin * 2)),
					Position = UDim2.new(0.5, 0, 0.5, 0)
				}):Play()
			end
		end)

		TextButton3.Activated:Connect(function()
			if isClosed then return end
			isClosed = true
			ScreenGui:Destroy()
		end)

		v12(Frame4, CanvasGroup)
		TweenService:Create(CanvasGroup, TweenInfo.new(0.85, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
			GroupTransparency = 0,
			Size = UDim2.fromOffset(v19.Size.X.Offset + 5, v19.Size.Y.Offset + 5)
		}):Play()

		local function v65()
			ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + 15)
		end

		UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(v65)
		ScrollingFrame.ChildAdded:Connect(v65)
		ScrollingFrame.ChildRemoved:Connect(v65)

		local layoutOrder = 0

		t3.AddTab = function(p10, p11)
			local v67 = v7({
				Title = "Tab " .. tostring(layoutOrder + 1),
				Icon = "rbxassetid://94337606242140"
			}, p11)
			local TextButton5 = Instance.new("TextButton")
			local Frame10 = Instance.new("Frame")
			local UICorner7 = Instance.new("UICorner")
			local UIStroke4 = Instance.new("UIStroke")
			local UIGradient3 = Instance.new("UIGradient")
			local TextLabel3 = Instance.new("TextLabel")
			local ImageLabel6 = Instance.new("ImageLabel")

			TextButton5.Name = "TabActive"
			TextButton5.Parent = ScrollingFrame
			TextButton5.BorderSizePixel = 0
			TextButton5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			TextButton5.Selectable = false
			TextButton5.BackgroundTransparency = 1
			TextButton5.Size = UDim2.new(1, 0, 0, 32)
			TextButton5.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TextButton5.Text = ""
			TextButton5.LayoutOrder = layoutOrder
			UICorner7.Parent = Frame10
			UICorner7.CornerRadius = UDim.new(0, 15)
			UIStroke4.Parent = Frame10
			UIStroke4.Transparency = 0.55
			UIStroke4.Color = Color3.fromRGB(255, 255, 255)
			UIGradient3.Parent = UIStroke4
			UIGradient3.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.5),
				NumberSequenceKeypoint.new(0.488, 0),
				NumberSequenceKeypoint.new(1, 0.50625)
			})
			TextLabel3.Name = "TabName"
			TextLabel3.Parent = TextButton5
			TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd
			TextLabel3.BorderSizePixel = 0
			TextLabel3.AutoLocalize = false
			TextLabel3.TextSize = 13
			TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel3.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
			TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel3.BackgroundTransparency = 1
			TextLabel3.Size = UDim2.new(1, -40, 1, 0)
			TextLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TextLabel3.Text = v67.Title
			TextLabel3.Position = UDim2.new(0, 40, 0, 0)
			TextLabel3.TextTransparency = 0.5
			ImageLabel6.Name = "TabIcon"
			ImageLabel6.Parent = TextButton5
			ImageLabel6.BorderSizePixel = 0
			ImageLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			ImageLabel6.AnchorPoint = Vector2.new(0, 0.5)
			ImageLabel6.Image = v67.Icon
			ImageLabel6.Size = UDim2.new(0, 20, 0, 20)
			ImageLabel6.BorderColor3 = Color3.fromRGB(0, 0, 0)
			ImageLabel6.BackgroundTransparency = 1
			ImageLabel6.Position = UDim2.new(0, 12, 0.5, 0)
			ImageLabel6.ImageTransparency = 0.5

			local CanvasGroup3 = Instance.new("CanvasGroup")
			local ScrollingFrame2 = Instance.new("ScrollingFrame")
			local UIPadding3 = Instance.new("UIPadding")
			local UIListLayout3 = Instance.new("UIListLayout")

			CanvasGroup3.Name = "Page_" .. tostring(v67.Title)
			CanvasGroup3.Parent = Folder5
			CanvasGroup3.BorderSizePixel = 0
			CanvasGroup3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			CanvasGroup3.Size = UDim2.new(1, 0, 1, 0)
			CanvasGroup3.BorderColor3 = Color3.fromRGB(0, 0, 0)
			CanvasGroup3.BackgroundTransparency = 1
			CanvasGroup3.GroupTransparency = 1
			CanvasGroup3.Position = UDim2.new(0, -50, 0, 0)
			CanvasGroup3.Visible = false
			ScrollingFrame2.Name = "ScrollingPage"
			ScrollingFrame2.Parent = CanvasGroup3
			ScrollingFrame2.BorderSizePixel = 0
			ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 1.38, 0)
			ScrollingFrame2.ScrollBarImageTransparency = 1
			ScrollingFrame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			ScrollingFrame2.Selectable = false
			ScrollingFrame2.Size = UDim2.new(1, 0, 1, 0)
			ScrollingFrame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
			ScrollingFrame2.ScrollBarThickness = 0
			ScrollingFrame2.BackgroundTransparency = 1
			UIPadding3.Parent = ScrollingFrame2
			UIPadding3.PaddingTop = UDim.new(0, 7)
			UIPadding3.PaddingRight = UDim.new(0, 7)
			UIPadding3.PaddingLeft = UDim.new(0, 7)
			UIPadding3.PaddingBottom = UDim.new(0, 7)
			UIListLayout3.Parent = ScrollingFrame2
			UIListLayout3.Padding = UDim.new(0, 6)
			UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder

			if layoutOrder == 0 then
				Frame10.Name = "ChooseFrame"
				Frame10.Parent = TextButton5
				Frame10.BorderSizePixel = 0
				Frame10.BackgroundColor3 = Color3.fromRGB(75, 78, 92)
				Frame10.Size = UDim2.new(0, 0, 1, 0)
				Frame10.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame10.BackgroundTransparency = 0.55
				TextLabel3.TextTransparency = 0
				ImageLabel6.ImageTransparency = 0
				CanvasGroup3.GroupTransparency = 0
				CanvasGroup3.Position = UDim2.new(0, 0, 0, 0)
				CanvasGroup3.Visible = true
				TweenService:Create(Frame10, TweenInfo.new(0.75, Enum.EasingStyle.Quad), {
					Size = UDim2.new(1, 0, 1, 0)
				}):Play()
			end

			layoutOrder += 1

			local function v80()
				ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, UIListLayout3.AbsoluteContentSize.Y + 15)
			end

			UIListLayout3:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(v80)
			ScrollingFrame2.ChildAdded:Connect(v80)
			ScrollingFrame2.ChildRemoved:Connect(v80)
			TextButton5.Activated:Connect(function()
				local ChooseFrame

				OldSwichTabs = SwichTabs
				SwichTabs = TextButton5.LayoutOrder

				for _, child in pairs(ScrollingFrame:GetChildren()) do
					if child:FindFirstChild("ChooseFrame") then
						ChooseFrame = child.ChooseFrame

						break
					end
				end

				for _, child in pairs(ScrollingFrame:GetChildren()) do
					if child:IsA("TextButton") then
						TweenService:Create(child.TabName, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
							TextTransparency = 0.5
						}):Play()
						TweenService:Create(child.TabIcon, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
							ImageTransparency = 0.5
						}):Play()
					end
				end

				CanvasGroup3.Visible = true

				for _, child in pairs(Folder5:GetChildren()) do
					if child ~= CanvasGroup3 then
						TweenService:Create(child, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
							GroupTransparency = 1,
							Position = UDim2.new(0, -50, 0, 0)
						}):Play()
						child.Visible = false
					end
				end

				TweenService:Create(CanvasGroup3, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
					GroupTransparency = 0,
					Position = UDim2.new(0, 0, 0, 0)
				}):Play()
				TweenService:Create(TextLabel3, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
					TextTransparency = 0
				}):Play()
				TweenService:Create(ImageLabel6, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
					ImageTransparency = 0
				}):Play()
				TweenService:Create(ChooseFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
					Position = UDim2.fromOffset(0, TextButton5.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y)
				}):Play()
				v80()
			end)

			local t4 = {
				AddToggle = function(p12, p13)
					local v88 = v7({
						Title = "Toggle",
						Default = false,
						Callback = function()
						end
					}, p13)

					v88.Desc = v88.Desc or v88.Description or ""

					local t5 = {
						Value = v88.Default
					}
					local TextButton6 = Instance.new("TextButton")
					local UICorner8 = Instance.new("UICorner")
					local UIStroke5 = Instance.new("UIStroke")
					local ImageLabel7 = Instance.new("ImageLabel")
					local TextLabel4 = Instance.new("TextLabel")
					local TextLabel5 = Instance.new("TextLabel")
					local Frame11 = Instance.new("Frame")
					local UICorner9 = Instance.new("UICorner")
					local UIStroke6 = Instance.new("UIStroke")
					local Frame12 = Instance.new("Frame")
					local UICorner10 = Instance.new("UICorner")
					local UIStroke7 = Instance.new("UIStroke")

					TextButton6.Name = "Toggle"
					TextButton6.Parent = ScrollingFrame2
					TextButton6.BorderSizePixel = 0
					TextButton6.BackgroundColor3 = Color3.fromRGB(29, 32, 41)
					TextButton6.Selectable = false
					TextButton6.BackgroundTransparency = 0.32
					TextButton6.Size = UDim2.new(1, 0, 0, 35)
					TextButton6.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextButton6.Text = ""
					UICorner8.Parent = TextButton6
					UICorner8.CornerRadius = UDim.new(0, 15)
					UIStroke5.Parent = TextButton6
					UIStroke5.Transparency = 0.68
					UIStroke5.Color = Color3.fromRGB(255, 255, 255)
					UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					ImageLabel7.Name = "ToggleIcon"
					ImageLabel7.Parent = TextButton6
					ImageLabel7.BorderSizePixel = 0
					ImageLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					ImageLabel7.AnchorPoint = Vector2.new(0, 0.5)
					ImageLabel7.Image = v67.Icon
					ImageLabel7.Size = UDim2.new(0, 20, 0, 20)
					ImageLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
					ImageLabel7.BackgroundTransparency = 1
					ImageLabel7.Position = UDim2.new(0, 12, 0.5, 0)
					TextLabel4.Name = "ToggleTitle"
					TextLabel4.Parent = TextButton6
					TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
					TextLabel4.BorderSizePixel = 0
					TextLabel4.TextSize = 13
					TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
					TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel4.BackgroundTransparency = 1
					TextLabel4.Size = UDim2.new(0, 250, 0, 8)
					TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextLabel4.Text = v88.Title
					TextLabel4.Position = UDim2.new(0, 45, 0, 12)

					if #v88.Desc > 0 then
						TextLabel5.Name = "ToggleDesc"
						TextLabel5.Parent = TextButton6
						TextLabel5.TextWrapped = true
						TextLabel5.BorderSizePixel = 0
						TextLabel5.TextSize = 12
						TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
						TextLabel5.TextTransparency = 0.5
						TextLabel5.TextYAlignment = Enum.TextYAlignment.Top
						TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
						TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel5.BackgroundTransparency = 1
						TextLabel5.Size = UDim2.new(0, 250, 1, -13)
						TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
						TextLabel5.Text = v88.Desc
						TextLabel5.Position = UDim2.new(0, 45, 0, 23)

						local function v102()
							local v103 = math.max(45, TextLabel5.TextBounds.Y + 28)

							TextButton6.Size = UDim2.new(1, 0, 0, v103)
						end

						TextLabel5:GetPropertyChangedSignal("Text"):Connect(v102)
						TextLabel5:GetPropertyChangedSignal("TextBounds"):Connect(v102)
						v102()
					end

					Frame11.Name = "ToggleFrame"
					Frame11.Parent = TextButton6
					Frame11.BorderSizePixel = 0
					Frame11.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
					Frame11.AnchorPoint = Vector2.new(0, 0.5)
					Frame11.Size = UDim2.new(0, 42, 0, 21)
					Frame11.Position = UDim2.new(1, -55, 0.5, 0)
					Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
					Frame11.BackgroundTransparency = 0.4
					UICorner9.Parent = Frame11
					UICorner9.CornerRadius = UDim.new(1, 0)
					UIStroke6.Parent = Frame11
					UIStroke6.Transparency = 0.68
					UIStroke6.Color = Color3.fromRGB(255, 255, 255)
					Frame12.Name = "ToggleCircle"
					Frame12.Parent = Frame11
					Frame12.BorderSizePixel = 0
					Frame12.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					Frame12.AnchorPoint = Vector2.new(0, 0.5)
					Frame12.Size = UDim2.new(0, 15, 0, 15)
					Frame12.Position = UDim2.new(0, 3, 0.5, 0)
					Frame12.BorderColor3 = Color3.fromRGB(0, 0, 0)
					Frame12.BackgroundTransparency = 0.75
					UICorner10.Parent = Frame12
					UICorner10.CornerRadius = UDim.new(1, 0)
					UIStroke7.Parent = Frame12
					UIStroke7.Transparency = 0.85
					UIStroke7.Color = Color3.fromRGB(255, 255, 255)
					t5.SetBoolean = function(p14, p15)
						if p15 then
							TweenService:Create(Frame12, TweenInfo.new(0.35, Enum.EasingStyle.Quad), {
								Position = UDim2.new(0, 24, 0.5, 0),
								BackgroundTransparency = 0.3
							}):Play()
							TweenService:Create(Frame11, TweenInfo.new(0.35, Enum.EasingStyle.Quad), {
								BackgroundTransparency = 0.55
							}):Play()
						else
							TweenService:Create(Frame12, TweenInfo.new(0.35, Enum.EasingStyle.Quad), {
								Position = UDim2.new(0, 3, 0.5, 0),
								BackgroundTransparency = 0.3
							}):Play()
							TweenService:Create(Frame11, TweenInfo.new(0.35, Enum.EasingStyle.Quad), {
								BackgroundTransparency = 0.75
							}):Play()
						end

						p14.Value = p15
						v88.Callback(p15)
					end
					t5:SetBoolean(t5.Value)
					TextButton6.Activated:Connect(function()
						t5:SetBoolean(not t5.Value)
					end)
					t2[TextButton6] = CanvasGroup3

					return t5
				end,
				AddButton = function(p16, p17)
					local v104 = v7({
						Title = "Button",
						Callback = function()
						end
					}, p17)

					v104.Desc = v104.Desc or v104.Description or ""

					local TextButton6 = Instance.new("TextButton")
					local UICorner8 = Instance.new("UICorner")
					local UIStroke5 = Instance.new("UIStroke")
					local ImageLabel7 = Instance.new("ImageLabel")
					local TextLabel4 = Instance.new("TextLabel")
					local TextLabel5 = Instance.new("TextLabel")
					local ImageLabel8 = Instance.new("ImageLabel")

					TextButton6.Name = "Button"
					TextButton6.Parent = ScrollingFrame2
					TextButton6.BorderSizePixel = 0
					TextButton6.BackgroundColor3 = Color3.fromRGB(29, 32, 41)
					TextButton6.Selectable = false
					TextButton6.BackgroundTransparency = 0.32
					TextButton6.Size = UDim2.new(1, 0, 0, 35)
					TextButton6.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextButton6.Text = ""
					UICorner8.Parent = TextButton6
					UICorner8.CornerRadius = UDim.new(0, 15)
					UIStroke5.Parent = TextButton6
					UIStroke5.Transparency = 0.68
					UIStroke5.Color = Color3.fromRGB(255, 255, 255)
					UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					ImageLabel7.Name = "ButtonIcon"
					ImageLabel7.Parent = TextButton6
					ImageLabel7.BorderSizePixel = 0
					ImageLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					ImageLabel7.AnchorPoint = Vector2.new(0, 0.5)
					ImageLabel7.Image = v67.Icon
					ImageLabel7.Size = UDim2.new(0, 20, 0, 20)
					ImageLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
					ImageLabel7.BackgroundTransparency = 1
					ImageLabel7.Position = UDim2.new(0, 12, 0.5, 0)
					TextLabel4.Name = "ButtonTitle"
					TextLabel4.Parent = TextButton6
					TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
					TextLabel4.BorderSizePixel = 0
					TextLabel4.TextSize = 13
					TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
					TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel4.BackgroundTransparency = 1
					TextLabel4.Size = UDim2.new(0, 250, 0, 8)
					TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextLabel4.Text = v104.Title
					TextLabel4.Position = UDim2.new(0, 45, 0, 12)

					if #v104.Desc > 0 then
						TextLabel5.Name = "ButtonDesc"
						TextLabel5.Parent = TextButton6
						TextLabel5.TextWrapped = true
						TextLabel5.BorderSizePixel = 0
						TextLabel5.TextSize = 12
						TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
						TextLabel5.TextTransparency = 0.5
						TextLabel5.TextYAlignment = Enum.TextYAlignment.Top
						TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
						TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel5.BackgroundTransparency = 1
						TextLabel5.Size = UDim2.new(0, 250, 1, -13)
						TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
						TextLabel5.Text = v104.Desc
						TextLabel5.Position = UDim2.new(0, 45, 0, 23)

						local function v112()
							local v113 = math.max(45, TextLabel5.TextBounds.Y + 28)

							TextButton6.Size = UDim2.new(1, 0, 0, v113)
						end

						TextLabel5:GetPropertyChangedSignal("Text"):Connect(v112)
						TextLabel5:GetPropertyChangedSignal("TextBounds"):Connect(v112)
						v112()
					end

					ImageLabel8.Name = "ButtonClickingIcon"
					ImageLabel8.Parent = TextButton6
					ImageLabel8.BorderSizePixel = 0
					ImageLabel8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					ImageLabel8.AnchorPoint = Vector2.new(0, 0.5)
					ImageLabel8.Image = "rbxassetid://71717005104586"
					ImageLabel8.Size = UDim2.new(0, 25, 0, 25)
					ImageLabel8.BorderColor3 = Color3.fromRGB(0, 0, 0)
					ImageLabel8.BackgroundTransparency = 1
					ImageLabel8.Position = UDim2.new(1, -40, 0.5, 0)
					TextButton6.Activated:Connect(v104.Callback)
					t2[TextButton6] = CanvasGroup3
				end,
				AddDropdown = function(p18, p19)
					local v114 = v7({
						Title = "Dropdown",
						Multi = false,
						Values = {},
						Callback = function()
						end
					}, p19)

					v114.Default = v114.Default or v114.Mutli and {} or ""
					v114.Desc = v114.Desc or v114.Description or ""

					local t6 = {
						Select = v114.Default,
						Lists = v114.Values
					}
					local Frame11 = Instance.new("Frame")
					local UICorner8 = Instance.new("UICorner")
					local UIStroke5 = Instance.new("UIStroke")
					local ImageLabel7 = Instance.new("ImageLabel")
					local TextLabel4 = Instance.new("TextLabel")
					local TextLabel5 = Instance.new("TextLabel")
					local TextButton6 = Instance.new("TextButton")
					local UICorner9 = Instance.new("UICorner")
					local UIStroke6 = Instance.new("UIStroke")
					local TextLabel6 = Instance.new("TextLabel")
					local ImageLabel8 = Instance.new("ImageLabel")

					Frame11.Name = "Dropdown"
					Frame11.Parent = ScrollingFrame2
					Frame11.BorderSizePixel = 0
					Frame11.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
					Frame11.Size = UDim2.new(1, 0, 0, 35)
					Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
					Frame11.BackgroundTransparency = 0.34
					UICorner8.Parent = Frame11
					UICorner8.CornerRadius = UDim.new(0, 15)
					UIStroke5.Parent = Frame11
					UIStroke5.Transparency = 0.68
					UIStroke5.Color = Color3.fromRGB(255, 255, 255)
					UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					ImageLabel7.Name = "DropdownIcon"
					ImageLabel7.Parent = Frame11
					ImageLabel7.BorderSizePixel = 0
					ImageLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					ImageLabel7.AnchorPoint = Vector2.new(0, 0.5)
					ImageLabel7.Image = v67.Icon
					ImageLabel7.Size = UDim2.new(0, 20, 0, 20)
					ImageLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
					ImageLabel7.BackgroundTransparency = 1
					ImageLabel7.Position = UDim2.new(0, 12, 0.5, 0)
					TextLabel4.Name = "DropdownTitle"
					TextLabel4.Parent = Frame11
					TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
					TextLabel4.BorderSizePixel = 0
					TextLabel4.TextSize = 13
					TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
					TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel4.BackgroundTransparency = 1
					TextLabel4.Size = UDim2.new(0, 175, 0, 8)
					TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextLabel4.Text = v114.Title
					TextLabel4.Position = UDim2.new(0, 45, 0, 12)

					if #v114.Desc > 0 then
						TextLabel5.Name = "DropdownDesc"
						TextLabel5.Parent = Frame11
						TextLabel5.TextWrapped = true
						TextLabel5.BorderSizePixel = 0
						TextLabel5.TextSize = 12
						TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
						TextLabel5.TextTransparency = 0.5
						TextLabel5.TextYAlignment = Enum.TextYAlignment.Top
						TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
						TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel5.BackgroundTransparency = 1
						TextLabel5.Size = UDim2.new(0, 175, 1, -13)
						TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
						TextLabel5.Text = v114.Desc
						TextLabel5.Position = UDim2.new(0, 45, 0, 23)

						local function v127()
							local v128 = math.max(45, TextLabel5.TextBounds.Y + 28)

							Frame11.Size = UDim2.new(1, 0, 0, v128)
						end

						TextLabel5:GetPropertyChangedSignal("Text"):Connect(v127)
						TextLabel5:GetPropertyChangedSignal("TextBounds"):Connect(v127)
						v127()
					end

					TextButton6.Name = "DropdownFrame"
					TextButton6.Parent = Frame11
					TextButton6.BorderSizePixel = 0
					TextButton6.BackgroundColor3 = Color3.fromRGB(29, 32, 41)
					TextButton6.Selectable = false
					TextButton6.AnchorPoint = Vector2.new(0, 0.5)
					TextButton6.BackgroundTransparency = 0.4
					TextButton6.Size = UDim2.new(0, 100, 0, 25)
					TextButton6.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextButton6.Text = ""
					TextButton6.Position = UDim2.new(1, -110, 0.5, 0)
					UICorner9.Parent = TextButton6
					UIStroke6.Parent = TextButton6
					UIStroke6.Transparency = 0.68
					UIStroke6.Color = Color3.fromRGB(255, 255, 255)
					UIStroke6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					TextLabel6.Name = "SelectValue"
					TextLabel6.Parent = TextButton6
					TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd
					TextLabel6.BorderSizePixel = 0
					TextLabel6.TextSize = 12
					TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel6.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
					TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel6.BackgroundTransparency = 1
					TextLabel6.Size = UDim2.new(1, -40, 1, 0)
					TextLabel6.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextLabel6.Text = ""
					TextLabel6.Position = UDim2.new(0, 10, 0, 0)
					ImageLabel8.Name = "DropIcon"
					ImageLabel8.Parent = TextButton6
					ImageLabel8.BorderSizePixel = 0
					ImageLabel8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					ImageLabel8.AnchorPoint = Vector2.new(0, 0.5)
					ImageLabel8.Image = "rbxassetid://78894082796291"
					ImageLabel8.Size = UDim2.new(0, 20, 0, 20)
					ImageLabel8.BorderColor3 = Color3.fromRGB(0, 0, 0)
					ImageLabel8.BackgroundTransparency = 1
					ImageLabel8.Position = UDim2.new(1, -25, 0.5, 0)

					local Frame12 = Instance.new("Frame")
					local UICorner10 = Instance.new("UICorner")
					local UIStroke7 = Instance.new("UIStroke")
					local UIGradient4 = Instance.new("UIGradient")
					local ScrollingFrame3 = Instance.new("ScrollingFrame")
					local UIListLayout4 = Instance.new("UIListLayout")
					local UIPadding4 = Instance.new("UIPadding")

					Frame12.Name = "Dropdown_" .. tostring(v114.Title)
					Frame12.Parent = CanvasGroup2
					Frame12.BorderSizePixel = 0
					Frame12.BackgroundColor3 = Color3.fromRGB(25, 29, 39)
					Frame12.ClipsDescendants = true
					Frame12.Position = UDim2.new(0, 632, 0, 375)
					Frame12.BorderColor3 = Color3.fromRGB(0, 0, 0)
					Frame12.BackgroundTransparency = 0.16
					Frame12.Size = UDim2.new(0, 150, 0, 0)
					UICorner10.Parent = Frame12
					UICorner10.CornerRadius = UDim.new(0, 24)
					UIStroke7.Parent = Frame12
					UIStroke7.Transparency = 0.38
					UIStroke7.Color = Color3.fromRGB(255, 255, 255)
					UIGradient4.Parent = UIStroke7
					UIGradient4.Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 0.275),
						NumberSequenceKeypoint.new(0.496, 0),
						NumberSequenceKeypoint.new(1, 0.26875)
					})
					ScrollingFrame3.Name = "Lists"
					ScrollingFrame3.Parent = Frame12
					ScrollingFrame3.BorderSizePixel = 0
					ScrollingFrame3.CanvasSize = UDim2.new(0, 0, 1, 0)
					ScrollingFrame3.ScrollBarImageTransparency = 1
					ScrollingFrame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					ScrollingFrame3.Selectable = false
					ScrollingFrame3.Size = UDim2.new(1, 0, 1, 0)
					ScrollingFrame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
					ScrollingFrame3.ScrollBarThickness = 0
					ScrollingFrame3.BackgroundTransparency = 1
					UIListLayout4.Parent = ScrollingFrame3
					UIListLayout4.Padding = UDim.new(0, 4)
					UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
					UIPadding4.Parent = ScrollingFrame3
					UIPadding4.PaddingTop = UDim.new(0, 5)
					UIPadding4.PaddingRight = UDim.new(0, 7)
					UIPadding4.PaddingLeft = UDim.new(0, 7)
					UIPadding4.PaddingBottom = UDim.new(0, 5)
					TextButton6.Activated:Connect(function()
						for _, child in pairs(CanvasGroup2:GetChildren()) do
							if not child:IsA("TextButton") then
								child.Visible = false
							end
						end

						Frame7.BackgroundTransparency = 1
						Frame7.Visible = true
						Frame12.Visible = true
						Frame12.Size = UDim2.new(0, 150, 0, math.max(10, Frame12.Size.X.Offset - 50))
						CanvasGroup2.Visible = true
						local camera = workspace.CurrentCamera
						local viewport = camera and camera.ViewportSize or Vector2.new(800, 600)
						local popupWidth = 150
						local popupHeight = math.min(350, UIListLayout4.AbsoluteContentSize.Y + 10)
						local anchor = TextButton6.AbsolutePosition
						local anchorSize = TextButton6.AbsoluteSize
						local popupX = math.clamp(anchor.X + anchorSize.X - popupWidth, 8, math.max(8, viewport.X - popupWidth - 8))
						local popupY = anchor.Y + anchorSize.Y + 8
						if popupY + popupHeight > viewport.Y - 8 then
							popupY = math.max(8, anchor.Y - popupHeight - 8)
						end
						Frame12.Position = UDim2.fromOffset(popupX, popupY)
						TweenService:Create(Frame7, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
							BackgroundTransparency = 0.5
						}):Play()
						TweenService:Create(CanvasGroup2, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
							GroupTransparency = 0
						}):Play()
						TweenService:Create(Frame12, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
							Size = UDim2.new(0, 150, 0, math.min(350, UIListLayout4.AbsoluteContentSize.Y + 10))
						}):Play()

						if UIListLayout4.AbsoluteContentSize.Y + 10 > 350 then
							ScrollingFrame3.CanvasSize = UDim2.new(0, 0, 0, UIListLayout4.AbsoluteContentSize.Y + 10)
						else
							ScrollingFrame3.CanvasSize = UDim2.new(0, 0, 0, 0)
						end
					end)
					Frame12.MouseEnter:Connect(function()
						TextButton4.Active = false
					end)
					Frame12.MouseLeave:Connect(function()
						TextButton4.Active = true
					end)
					t6.Set = function(p20, p21)
						p20.Select = p21 or p20.Select

						if typeof(p20.Select) == "string" then
							p20.Select = { p20.Select }
						end

						for _, child in pairs(ScrollingFrame3:GetChildren()) do
							if child:IsA("TextButton") then
								if table.find(p20.Select, child.OptionName.Text) then
									TweenService:Create(child.OptionName, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										TextTransparency = 0
									}):Play()
									TweenService:Create(child.SelectDot, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										BackgroundTransparency = 0
									}):Play()
									TweenService:Create(child, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										BackgroundTransparency = 0.85
									}):Play()
									TweenService:Create(child.UIStroke, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										Transparency = 0.7
									}):Play()
								else
									TweenService:Create(child.OptionName, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										TextTransparency = 0.5
									}):Play()
									TweenService:Create(child.SelectDot, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										BackgroundTransparency = 1
									}):Play()
									TweenService:Create(child, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										BackgroundTransparency = 1
									}):Play()
									TweenService:Create(child.UIStroke, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										Transparency = 0.85
									}):Play()
								end
							end
						end

						local text = table.concat(p20.Select, ",")

						TextLabel6.Text = text

						if v114.Multi then
							v114.Callback(p20.Select)
						else
							v114.Callback(text)
						end
					end
					t6.Add = function(p22, p23)
						local TextButton7 = Instance.new("TextButton")
						local UIStroke8 = Instance.new("UIStroke")
						local UIGradient5 = Instance.new("UIGradient")
						local UICorner11 = Instance.new("UICorner")
						local Frame13 = Instance.new("Frame")
						local UICorner12 = Instance.new("UICorner")
						local TextLabel7 = Instance.new("TextLabel")

						TextButton7.Name = tostring(p23)
						TextButton7.Parent = ScrollingFrame3
						TextButton7.BorderSizePixel = 0
						TextButton7.AutoButtonColor = false
						TextButton7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						TextButton7.Selectable = false
						TextButton7.BackgroundTransparency = 1
						TextButton7.Size = UDim2.new(1, 0, 0, 30)
						TextButton7.BorderColor3 = Color3.fromRGB(0, 0, 0)
						TextButton7.Text = ""
						UIStroke8.Parent = TextButton7
						UIStroke8.Transparency = 0.85
						UIStroke8.Color = Color3.fromRGB(255, 255, 255)
						UIStroke8.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
						UIGradient5.Parent = UIStroke8
						UIGradient5.Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, 0.275),
							NumberSequenceKeypoint.new(0.496, 0),
							NumberSequenceKeypoint.new(1, 0.26875)
						})
						UICorner11.Parent = TextButton7
						UICorner11.CornerRadius = UDim.new(0, 13)
						Frame13.Name = "SelectDot"
						Frame13.Parent = TextButton7
						Frame13.BorderSizePixel = 0
						Frame13.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						Frame13.AnchorPoint = Vector2.new(0, 0.5)
						Frame13.Size = UDim2.new(0, 7, 0, 7)
						Frame13.Position = UDim2.new(0, 8, 0.5, 0)
						Frame13.BorderColor3 = Color3.fromRGB(0, 0, 0)
						Frame13.BackgroundTransparency = 1
						UICorner12.Parent = Frame13
						UICorner12.CornerRadius = UDim.new(0, 13)
						TextLabel7.Name = "OptionName"
						TextLabel7.Parent = TextButton7
						TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd
						TextLabel7.BorderSizePixel = 0
						TextLabel7.TextSize = 13
						TextLabel7.TextXAlignment = Enum.TextXAlignment.Left
						TextLabel7.TextTransparency = 0.5
						TextLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel7.Font = Enum.Font.GothamBold
						TextLabel7.TextColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel7.BackgroundTransparency = 1
						TextLabel7.Size = UDim2.new(1, -35, 1, 0)
						TextLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
						TextLabel7.Text = tostring(p23)
						TextLabel7.Position = UDim2.new(0, 25, 0, 0)
						TextButton7.Activated:Connect(function()
							if v114.Multi then
								if TextButton7.BackgroundTransparency >= 0.999 then
									table.insert(t6.Select, TextLabel7.Text)
								else
									for k, v in pairs(t6.Select) do
										if v == TextLabel7.Text then
											table.remove(t6.Select, k)

											break
										end
									end
								end
							else
								t6.Select = { TextLabel7.Text }
							end

							t6:Set(t6.Select)
						end)
					end
					t6.Clear = function()
						for _, child in pairs(ScrollingFrame3:GetChildren()) do
							if child:IsA("TextButton") then
								child:Remove()
							end
						end

						t6.Lists = {}
						t6.Select = {}
					end
					t6.Refresh = function(p24, p25)
						p24:Clear()

						for _, v in pairs(p25) do
							p24:Add(v)
						end

						t6.Lists = p25
					end
					t6:Refresh(v114.Values)
					t6:Set(v114.Default)

					return t6
				end
			}

			local function addSlider(p26, p27)
				local v155 = v7({
					Title = "Slider",
					Max = 100,
					Min = 1,
					Default = 1,
					Callback = function()
					end
				}, p27)
				local t7 = {
					Value = v155.Default,
					Min = v155.Min,
					Max = v155.Max
				}

				v155.Desc = v155.Desc or v155.Description or ""

				local Frame11 = Instance.new("Frame")
				local UICorner8 = Instance.new("UICorner")
				local UIStroke5 = Instance.new("UIStroke")
				local ImageLabel7 = Instance.new("ImageLabel")
				local TextLabel4 = Instance.new("TextLabel")
				local TextLabel5 = Instance.new("TextLabel")
				local Frame12 = Instance.new("Frame")
				local UICorner9 = Instance.new("UICorner")
				local UIStroke6 = Instance.new("UIStroke")
				local Frame13 = Instance.new("Frame")
				local UICorner10 = Instance.new("UICorner")
				local UIStroke7 = Instance.new("UIStroke")
				local TextLabel6 = Instance.new("TextLabel")
				local UITextSizeConstraint = Instance.new("UITextSizeConstraint")

				Frame11.Name = "Slider"
				Frame11.Parent = ScrollingFrame2
				Frame11.BorderSizePixel = 0
				Frame11.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
				Frame11.Size = UDim2.new(1, 0, 0, 35)
				Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame11.BackgroundTransparency = 0.34
				UICorner8.Parent = Frame11
				UICorner8.CornerRadius = UDim.new(0, 15)
				UIStroke5.Parent = Frame11
				UIStroke5.Transparency = 0.68
				UIStroke5.Color = Color3.fromRGB(255, 255, 255)
				UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				ImageLabel7.Name = "SliderIcon"
				ImageLabel7.Parent = Frame11
				ImageLabel7.BorderSizePixel = 0
				ImageLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				ImageLabel7.AnchorPoint = Vector2.new(0, 0.5)
				ImageLabel7.Image = v67.Icon
				ImageLabel7.Size = UDim2.new(0, 20, 0, 20)
				ImageLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
				ImageLabel7.BackgroundTransparency = 1
				ImageLabel7.Position = UDim2.new(0, 12, 0.5, 0)
				TextLabel4.Name = "SliderTitle"
				TextLabel4.Parent = Frame11
				TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
				TextLabel4.BorderSizePixel = 0
				TextLabel4.TextSize = 13
				TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
				TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.BackgroundTransparency = 1
				TextLabel4.Size = UDim2.new(0, 135, 0, 8)
				TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel4.Text = v155.Title
				TextLabel4.Position = UDim2.new(0, 45, 0, 12)

				if #v155.Desc > 0 then
					TextLabel5.Name = "SliderDesc"
					TextLabel5.Parent = Frame11
					TextLabel5.TextWrapped = true
					TextLabel5.BorderSizePixel = 0
					TextLabel5.TextSize = 12
					TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel5.TextTransparency = 0.5
					TextLabel5.TextYAlignment = Enum.TextYAlignment.Top
					TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
					TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel5.BackgroundTransparency = 1
					TextLabel5.Size = UDim2.new(0, 135, 1, -23)
					TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextLabel5.Text = v155.Desc
					TextLabel5.Position = UDim2.new(0, 45, 0, 23)

					local function v171()
						local v172 = math.max(45, TextLabel5.TextBounds.Y + 28)

						Frame11.Size = UDim2.new(1, 0, 0, v172)
					end

					TextLabel5:GetPropertyChangedSignal("Text"):Connect(v171)
					TextLabel5:GetPropertyChangedSignal("TextBounds"):Connect(v171)
					v171()
				end

				Frame12.Name = "SliderFrame"
				Frame12.Parent = Frame11
				Frame12.BorderSizePixel = 0
				Frame12.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
				Frame12.AnchorPoint = Vector2.new(0, 0.5)
				Frame12.Size = UDim2.new(0, 130, 0, 8)
				Frame12.Position = UDim2.new(1, -170, 0.5, 0)
				Frame12.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame12.BackgroundTransparency = 0.35
				UICorner9.Parent = Frame12
				UICorner9.CornerRadius = UDim.new(0, 15)
				UIStroke6.Parent = Frame12
				UIStroke6.Transparency = 0.68
				UIStroke6.Color = Color3.fromRGB(255, 255, 255)
				UIStroke6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				Frame13.Name = "SliderDraggable"
				Frame13.Parent = Frame12
				Frame13.BorderSizePixel = 0
				Frame13.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				Frame13.Size = UDim2.new(0, 50, 1, 0)
				Frame13.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame13.BackgroundTransparency = 0.65
				UICorner10.Parent = Frame13
				UICorner10.CornerRadius = UDim.new(0, 15)
				UIStroke7.Parent = Frame13
				UIStroke7.Transparency = 0.85
				UIStroke7.Color = Color3.fromRGB(255, 255, 255)
				UIStroke7.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				TextLabel6.Name = "SliderValue"
				TextLabel6.Parent = Frame11
				TextLabel6.AnchorPoint = Vector2.new(0, 0.5)
				TextLabel6.BackgroundColor3 = Color3.new(1, 1, 1)
				TextLabel6.BackgroundTransparency = 1
				TextLabel6.BorderColor3 = Color3.new(0, 0, 0)
				TextLabel6.BorderSizePixel = 0
				TextLabel6.Position = UDim2.new(1, -35, 0.5, -1)
				TextLabel6.Size = UDim2.new(0, 25, 0, 15)
				TextLabel6.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
				TextLabel6.Text = ""
				TextLabel6.TextColor3 = Color3.new(1, 1, 1)
				TextLabel6.TextScaled = true
				TextLabel6.TextSize = 11
				TextLabel6.TextWrapped = true
				UITextSizeConstraint.Parent = TextLabel6
				UITextSizeConstraint.MaxTextSize = 11

				local u173 = false

				local function v174(p28, p29)
					local v175 = math.floor(p28 / p29 + math.sign(p28) * 0.5) * p29

					if v175 < 0 then
						v175 += p29
					end

					return v175
				end

				t7.Set = function(p30, p31)
					local values = math.clamp(v174(p31, 1), v155.Min, v155.Max)

					t7.Values = values
					TextLabel6.Text = tostring(values)
					v155.Callback(t7.Values)
					TweenService:Create(Frame13, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {
						Size = UDim2.fromScale((values - t7.Min) / (t7.Max - t7.Min), 1)
					}):Play()
				end
				Frame12.InputBegan:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
						u173 = true
					end
				end)
				UserInputService.InputEnded:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
						u173 = false
					end
				end)
				UserInputService.InputChanged:Connect(function(input)
					if u173 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
						t7:Set(t7.Min + (t7.Max - t7.Min) * math.clamp((input.Position.X - Frame12.AbsolutePosition.X) / Frame12.AbsoluteSize.X, 0, 1))
					end
				end)
				t7:Set(v155.Default)

				return t7
			end

			t4.AddSlider = addSlider
			t4.AddTextbox = function(p32, p33)
				local v177 = v7({
					Title = "Textbox",
					PlaceHolder = "Enter here...",
					Default = "",
					Callback = function()
					end
				}, p33)

				v177.Desc = v177.Desc or v177.Description or ""

				local Frame11 = Instance.new("Frame")
				local ImageLabel7 = Instance.new("ImageLabel")
				local TextLabel4 = Instance.new("TextLabel")
				local TextLabel5 = Instance.new("TextLabel")
				local Frame12 = Instance.new("Frame")
				local UIStroke5 = Instance.new("UIStroke")
				local UICorner8 = Instance.new("UICorner")
				local TextBox = Instance.new("TextBox")
				local UIStroke6 = Instance.new("UIStroke")
				local UICorner9 = Instance.new("UICorner")

				Frame11.Name = "Textbox"
				Frame11.Parent = ScrollingFrame2
				Frame11.BorderSizePixel = 0
				Frame11.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
				Frame11.Size = UDim2.new(1, 0, 0, 52)
				Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame11.BackgroundTransparency = 0.34
				ImageLabel7.Name = "TexboxIcon"
				ImageLabel7.Parent = Frame11
				ImageLabel7.BorderSizePixel = 0
				ImageLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				ImageLabel7.AnchorPoint = Vector2.new(0, 0.5)
				ImageLabel7.Image = v67.Icon
				ImageLabel7.Size = UDim2.new(0, 20, 0, 20)
				ImageLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
				ImageLabel7.BackgroundTransparency = 1
				ImageLabel7.Position = UDim2.new(0, 12, 0.5, 0)
				TextLabel4.Name = "TextboxTItle"
				TextLabel4.Parent = Frame11
				TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
				TextLabel4.BorderSizePixel = 0
				TextLabel4.TextSize = 13
				TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
				TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.BackgroundTransparency = 1
				TextLabel4.Size = UDim2.new(0, 175, 0, 8)
				TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel4.Text = "Textbox"
				TextLabel4.Position = UDim2.new(0, 45, 0, 12)

				if #v177.Desc > 0 then
					TextLabel5.Name = "TextboxDesc"
					TextLabel5.Parent = Frame11
					TextLabel5.TextWrapped = true
					TextLabel5.BorderSizePixel = 0
					TextLabel5.TextSize = 12
					TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel5.TextTransparency = 0.5
					TextLabel5.TextYAlignment = Enum.TextYAlignment.Top
					TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
					TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel5.BackgroundTransparency = 1
					TextLabel5.Size = UDim2.new(0, 175, 1, -13)
					TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextLabel5.Text = v177.Desc
					TextLabel5.Position = UDim2.new(0, 45, 0, 23)

					local function v189()
						local v190 = math.max(45, TextLabel5.TextBounds.Y + 28)

						Frame11.Size = UDim2.new(1, 0, 0, v190)
					end

					TextLabel5:GetPropertyChangedSignal("Text"):Connect(v189)
					TextLabel5:GetPropertyChangedSignal("TextBounds"):Connect(v189)
					v189()
				end

				Frame12.Name = "TextboxFrame"
				Frame12.Parent = Frame11
				Frame12.BorderSizePixel = 0
				Frame12.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
				Frame12.AnchorPoint = Vector2.new(0, 0.5)
				Frame12.Size = UDim2.new(0, 120, 0, 25)
				Frame12.Position = UDim2.new(1, -130, 0.5, 0)
				Frame12.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame12.BackgroundTransparency = 0.9
				UIStroke5.Parent = Frame12
				UIStroke5.Transparency = 0.9
				UIStroke5.Color = Color3.fromRGB(255, 255, 255)
				UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				UICorner8.Parent = Frame12
				TextBox.Parent = Frame12
				TextBox.TextXAlignment = Enum.TextXAlignment.Left
				TextBox.PlaceholderColor3 = Color3.fromRGB(189, 189, 189)
				TextBox.BorderSizePixel = 0
				TextBox.TextSize = 12
				TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextBox.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
				TextBox.ClipsDescendants = true
				TextBox.PlaceholderText = v177.PlaceHolder
				TextBox.Size = UDim2.new(1, -10, 1, 0)
				TextBox.Position = UDim2.new(0, 10, 0, 0)
				TextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextBox.Text = v177.Default
				TextBox.BackgroundTransparency = 1
				UIStroke6.Parent = Frame11
				UIStroke6.Transparency = 0.68
				UIStroke6.Color = Color3.fromRGB(255, 255, 255)
				UIStroke6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				UICorner9.Parent = Frame11
				UICorner9.CornerRadius = UDim.new(0, 15)

				local function set(p34, p35)
					TextBox.Text = p35
					v177.Callback(TextBox.Text)
				end

				local t8 = {
					Set = set
				}

				TextBox.FocusLost:Connect(function()
					t8:Set(TextBox.Text)
				end)

				return t8
			end
			t4.AddParagraph = function(p36, p37)
				local v192 = v7({
					Title = "Paragraph",
					Content = ""
				}, p37)
				local Frame11 = Instance.new("Frame")
				local ImageLabel7 = Instance.new("ImageLabel")
				local TextLabel4 = Instance.new("TextLabel")
				local TextLabel5 = Instance.new("TextLabel")
				local UIStroke5 = Instance.new("UIStroke")
				local UICorner8 = Instance.new("UICorner")

				Frame11.Name = "Paragraph"
				Frame11.Parent = ScrollingFrame2
				Frame11.BorderSizePixel = 0
				Frame11.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
				Frame11.Size = UDim2.new(1, 0, 0, 52)
				Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame11.BackgroundTransparency = 0.34
				ImageLabel7.Name = "ParagraphIcon"
				ImageLabel7.Parent = Frame11
				ImageLabel7.BorderSizePixel = 0
				ImageLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				ImageLabel7.AnchorPoint = Vector2.new(0, 0.5)
				ImageLabel7.Image = v67.Icon
				ImageLabel7.Size = UDim2.new(0, 20, 0, 20)
				ImageLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
				ImageLabel7.BackgroundTransparency = 1
				ImageLabel7.Position = UDim2.new(0, 12, 0.5, 0)
				TextLabel4.Name = "ParagraphTitle"
				TextLabel4.Parent = Frame11
				TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
				TextLabel4.BorderSizePixel = 0
				TextLabel4.TextSize = 13
				TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
				TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.BackgroundTransparency = 1
				TextLabel4.Size = UDim2.new(1, -65, 0, 8)
				TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel4.Text = v192.Title
				TextLabel4.Position = UDim2.new(0, 45, 0, 12)

				if #v192.Content > 0 then
					TextLabel5.Name = "ParagraphDesc"
					TextLabel5.Parent = Frame11
					TextLabel5.TextWrapped = true
					TextLabel5.BorderSizePixel = 0
					TextLabel5.TextSize = 12
					TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel5.TextTransparency = 0.5
					TextLabel5.TextYAlignment = Enum.TextYAlignment.Top
					TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
					TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel5.BackgroundTransparency = 1
					TextLabel5.Size = UDim2.new(1, -65, 1, -13)
					TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextLabel5.Text = v192.Content
					TextLabel5.Position = UDim2.new(0, 45, 0, 23)

					local function v200()
						local v201 = math.max(45, TextLabel5.TextBounds.Y + 28)

						Frame11.Size = UDim2.new(1, 0, 0, v201)
					end

					TextLabel5:GetPropertyChangedSignal("Text"):Connect(v200)
					TextLabel5:GetPropertyChangedSignal("TextBounds"):Connect(v200)
					v200()
				end

				UIStroke5.Parent = Frame11
				UIStroke5.Transparency = 0.68
				UIStroke5.Color = Color3.fromRGB(255, 255, 255)
				UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				UICorner8.Parent = Frame11
				UICorner8.CornerRadius = UDim.new(0, 15)

				local t9 = {
					SetTitle = function(p38, p39)
						TextLabel4.Text = p39
					end,
					SetDesc = function(p40, p41)
						if #v192.Desc ~= 0 then
							TextLabel5.Text = p41

							return
						end

						warn("⚠ Paragraph didnt have content")
					end
				}

				return t9
			end
			t4.AddLabel = function(p42, p43)
				local v202 = v7({
					Title = "Label"
				}, p43)
				local Frame11 = Instance.new("Frame")
				local ImageLabel7 = Instance.new("ImageLabel")
				local TextLabel4 = Instance.new("TextLabel")
				local UIStroke5 = Instance.new("UIStroke")
				local UICorner8 = Instance.new("UICorner")

				Instance.new("UIStroke")
				Frame11.Name = "Label"
				Frame11.Parent = ScrollingFrame2
				Frame11.BorderSizePixel = 0
				Frame11.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
				Frame11.Size = UDim2.new(1, 0, 0, 35)
				Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame11.BackgroundTransparency = 0.34
				ImageLabel7.Name = "LabelIcon"
				ImageLabel7.Parent = Frame11
				ImageLabel7.BorderSizePixel = 0
				ImageLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				ImageLabel7.AnchorPoint = Vector2.new(0, 0.5)
				ImageLabel7.Image = v67.Icon
				ImageLabel7.Size = UDim2.new(0, 20, 0, 20)
				ImageLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
				ImageLabel7.BackgroundTransparency = 1
				ImageLabel7.Position = UDim2.new(0, 12, 0.5, 0)
				TextLabel4.Name = "LabelTitle"
				TextLabel4.Parent = Frame11
				TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
				TextLabel4.BorderSizePixel = 0
				TextLabel4.TextSize = 13
				TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
				TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.BackgroundTransparency = 1
				TextLabel4.Size = UDim2.new(1, -65, 0, 8)
				TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel4.Text = v202.Title
				TextLabel4.Position = UDim2.new(0, 45, 0, 12)
				UIStroke5.Parent = Frame11
				UIStroke5.Transparency = 0.68
				UIStroke5.Color = Color3.fromRGB(255, 255, 255)
				UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				UICorner8.Parent = Frame11
				UICorner8.CornerRadius = UDim.new(0, 15)

				local t10 = {
					SetTitle = function(p44, p45)
						TextLabel4.Text = p45
					end
				}

				return t10
			end

			return t4
		end

		return t3
	end
}

return t1-- discord.gg/syncrypt

local obj = setmetatable({}, {
	__index = function(p1, p2)
		return game:GetService(p2)
	end
})
local t2 = {}
local UserInputService = obj.UserInputService
local TweenService = obj.TweenService
local CoreGui = game:WaitForChild("CoreGui")

local function v7(p3, p4)
	local v8 = p4 or {}

	for k, v in pairs(p3) do
		if not v8[k] then
			v8[k] = v
		end
	end

	return v8
end
local function v11(p5)
	if typeof(p5) == "string" then
		return { p5 }
	end

	return p5
end
local function v12(p6, p7)
	local u13
	local u14
	local Position
	local Position2

	p6.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			u13 = true
			Position = input.Position
			Position2 = p7.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					u13 = false
				end
			end)
		end
	end)
	p6.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			u14 = input
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if input == u14 and u13 then
			local v17 = input.Position - Position
			local uDim2 = UDim2.new(Position2.X.Scale, Position2.X.Offset + v17.X, Position2.Y.Scale, Position2.Y.Offset + v17.Y)

			TweenService:Create(p7, TweenInfo.new(0.1), {
				Position = uDim2
			}):Play()
		end
	end)
end

local t1 = {
	CreateWindow = function(p8, p9)
		local v19 = v7({
			Title = "Night Hub",
			SubTitle = "BETA v1.0",
			Icon = "rbxassetid://81832031961382",
			Size = UDim2.fromOffset(550, 400)
		}, p9)
		local t3 = {
			TotalTab = 0
		}

		if CoreGui:FindFirstChild("GlassLib") then
			CoreGui:FindFirstChild("GlassLib"):Destroy()
		end

		local ScreenGui = Instance.new("ScreenGui")
		local CanvasGroup = Instance.new("CanvasGroup")
		local Frame = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local UIStroke = Instance.new("UIStroke")
		local UIGradient = Instance.new("UIGradient")
		local Folder = Instance.new("Folder")
		local ImageLabel = Instance.new("ImageLabel")
		local Frame2 = Instance.new("Frame")
		local UICorner2 = Instance.new("UICorner")
		local UIGradient2 = Instance.new("UIGradient")
		local Folder2 = Instance.new("Folder")
		local Frame3 = Instance.new("Frame")
		local ScrollingFrame = Instance.new("ScrollingFrame")
		local UIPadding = Instance.new("UIPadding")
		local UIListLayout = Instance.new("UIListLayout")
		local Frame4 = Instance.new("Frame")
		local Folder3 = Instance.new("Folder")
		local TextLabel = Instance.new("TextLabel")
		local ImageLabel2 = Instance.new("ImageLabel")
		local TextLabel2 = Instance.new("TextLabel")
		local Folder4 = Instance.new("Folder")
		local Frame5 = Instance.new("Frame")
		local UICorner3 = Instance.new("UICorner")
		local UIStroke2 = Instance.new("UIStroke")
		local UIListLayout2 = Instance.new("UIListLayout")
		local UIPadding2 = Instance.new("UIPadding")
		local TextButton = Instance.new("TextButton")
		local ImageLabel3 = Instance.new("ImageLabel")
		local Frame6 = Instance.new("Frame")
		local UICorner4 = Instance.new("UICorner")
		local UIStroke3 = Instance.new("UIStroke")
		local TextButton2 = Instance.new("TextButton")
		local ImageLabel4 = Instance.new("ImageLabel")
		local TextButton3 = Instance.new("TextButton")
		local ImageLabel5 = Instance.new("ImageLabel")
		local Frame7 = Instance.new("Frame")
		local UICorner5 = Instance.new("UICorner")
		local CanvasGroup2 = Instance.new("CanvasGroup")

		ScreenGui.Name = "GlassLib"
		ScreenGui.Parent = CoreGui
		ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		CanvasGroup.Name = "Main"
		CanvasGroup.Parent = ScreenGui
		CanvasGroup.BorderSizePixel = 0
		CanvasGroup.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5)
		CanvasGroup.Size = UDim2.fromOffset(v19.Size.X.Offset - 50, v19.Size.Y.Offset - 50)
		CanvasGroup.Position = UDim2.new(0.5, 0, 0.5, 0)
		CanvasGroup.BorderColor3 = Color3.fromRGB(0, 0, 0)
		CanvasGroup.BackgroundTransparency = 1
		CanvasGroup.GroupTransparency = 1
		Frame.Name = "MainGUI"
		Frame.Parent = CanvasGroup
		Frame.BorderSizePixel = 0
		Frame.BackgroundColor3 = Color3.fromRGB(18, 20, 27)
		Frame.AnchorPoint = Vector2.new(0.5, 0.5)
		Frame.Size = UDim2.new(1, -5, 1, -5)
		Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
		Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame.BackgroundTransparency = 0.24
		UICorner.Parent = Frame
		UICorner.CornerRadius = UDim.new(0, 24)
		UIStroke.Parent = Frame
		UIStroke.Transparency = 0.52
		UIStroke.Color = Color3.fromRGB(255, 255, 255)
		UIGradient.Parent = UIStroke
		UIGradient.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.275),
			NumberSequenceKeypoint.new(0.496, 0),
			NumberSequenceKeypoint.new(1, 0.26875)
		})
		Folder.Name = "Decor"
		Folder.Parent = Frame
		ImageLabel.Name = "Topographics"
		ImageLabel.Parent = Folder
		ImageLabel.BorderSizePixel = 0
		ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ImageLabel.ImageTransparency = 0.93
		ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		ImageLabel.Image = "rbxassetid://75167560806495"
		ImageLabel.Size = UDim2.new(1, 55, 1, 25)
		ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ImageLabel.BackgroundTransparency = 1
		ImageLabel.Position = UDim2.new(0.5, 5, 0.5, -10)
		Frame2.Name = "Gradient"
		Frame2.Parent = Folder
		Frame2.BorderSizePixel = 0
		Frame2.BackgroundColor3 = Color3.fromRGB(10, 12, 18)
		Frame2.Size = UDim2.new(1, 0, 0, 80)
		Frame2.Position = UDim2.new(0, 0, 1, -80)
		Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame2.BackgroundTransparency = 0.45
		UICorner2.Parent = Frame2
		UICorner2.CornerRadius = UDim.new(0, 24)
		UIGradient2.Parent = Frame2
		UIGradient2.Rotation = -90
		UIGradient2.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(1, 1)
		})
		Folder2.Name = "Features"
		Folder2.Parent = Frame
		Frame3.Name = "TabFrame"
		Frame3.Parent = Folder2
		Frame3.BorderSizePixel = 0
		Frame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame3.Size = UDim2.new(0, 145, 1, -70)
		Frame3.Position = UDim2.new(0, 10, 0, 60)
		Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame3.BackgroundTransparency = 1
		ScrollingFrame.Name = "TabScroll"
		ScrollingFrame.Parent = Frame3
		ScrollingFrame.BorderSizePixel = 0
		ScrollingFrame.CanvasSize = UDim2.new(0, 0, 1, 0)
		ScrollingFrame.ScrollBarImageTransparency = 1
		ScrollingFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ScrollingFrame.Selectable = false
		ScrollingFrame.Size = UDim2.new(1, 0, 1, 0)
		ScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ScrollingFrame.ScrollBarThickness = 0
		ScrollingFrame.BackgroundTransparency = 1
		UIPadding.Parent = ScrollingFrame
		UIPadding.PaddingRight = UDim.new(0, 4)
		UIPadding.PaddingLeft = UDim.new(0, 4)
		UIListLayout.Parent = ScrollingFrame
		UIListLayout.Padding = UDim.new(0, 5)
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		Frame4.Name = "Topbar"
		Frame4.Parent = Folder2
		Frame4.BorderSizePixel = 0
		Frame4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame4.Size = UDim2.new(1, 0, 0, 55)
		Frame4.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame4.BackgroundTransparency = 1
		Folder3.Name = "Left"
		Folder3.Parent = Frame4
		TextLabel.Name = "SubTitle"
		TextLabel.Parent = Folder3
		TextLabel.BorderSizePixel = 0
		TextLabel.AutoLocalize = false
		TextLabel.TextSize = 12
		TextLabel.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel.TextTransparency = 0.5
		TextLabel.TextYAlignment = Enum.TextYAlignment.Top
		TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
		TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel.BackgroundTransparency = 1
		TextLabel.Size = UDim2.new(0, 200, 1, -28)
		TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel.Text = v19.SubTitle
		TextLabel.Position = UDim2.new(0, 58, 0, 28)
		ImageLabel2.Name = "LogoScript"
		ImageLabel2.Parent = Folder3
		ImageLabel2.BorderSizePixel = 0
		ImageLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ImageLabel2.AnchorPoint = Vector2.new(0, 0.5)
		ImageLabel2.Image = v19.Icon
		ImageLabel2.Size = UDim2.new(0, 45, 0, 45)
		ImageLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ImageLabel2.BackgroundTransparency = 1
		ImageLabel2.Position = UDim2.new(0, 13, 0.5, 0)
		TextLabel2.Name = "TitleScript"
		TextLabel2.Parent = Folder3
		TextLabel2.BorderSizePixel = 0
		TextLabel2.AutoLocalize = false
		TextLabel2.TextSize = 13
		TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel2.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
		TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Size = UDim2.new(0, 200, 0, 12)
		TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel2.Text = v19.Title
		TextLabel2.Position = UDim2.new(0, 58, 0, 15)
		Folder4.Name = "Right"
		Folder4.Parent = Frame4
		Frame5.Name = "UIController"
		Frame5.Parent = Folder4
		Frame5.BorderSizePixel = 0
		Frame5.BackgroundColor3 = Color3.fromRGB(24, 27, 35)
		Frame5.AnchorPoint = Vector2.new(0, 0.5)
		Frame5.Size = UDim2.new(0, 101, 0, 32)
		Frame5.Position = UDim2.new(1, -110, 0.5, 0)
		Frame5.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame5.BackgroundTransparency = 0.35
		UICorner3.Parent = Frame5
		UICorner3.CornerRadius = UDim.new(0, 15)
		UIStroke2.Parent = Frame5
		UIStroke2.Transparency = 0.7
		UIStroke2.Color = Color3.fromRGB(255, 255, 255)
		UIListLayout2.Parent = Frame5
		UIListLayout2.Padding = UDim.new(0, 7)
		UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout2.FillDirection = Enum.FillDirection.Horizontal
		UIPadding2.Parent = Frame5
		UIPadding2.PaddingTop = UDim.new(0, 2)
		UIPadding2.PaddingRight = UDim.new(0, 2)
		UIPadding2.PaddingLeft = UDim.new(0, 3)
		TextButton.Name = "Minimize"
		TextButton.Parent = Frame5
		TextButton.Active = true
		TextButton.BorderSizePixel = 0
		TextButton.AutoButtonColor = false
		TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextButton.Selectable = false
		TextButton.AnchorPoint = Vector2.new(0, 0.5)
		TextButton.BackgroundTransparency = 1
		TextButton.Size = UDim2.new(0, 27, 0, 27)
		TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextButton.Text = ""
		ImageLabel3.Name = "Icon_Minized"
		ImageLabel3.Parent = TextButton
		ImageLabel3.BorderSizePixel = 0
		ImageLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ImageLabel3.AnchorPoint = Vector2.new(0.5, 0.5)
		ImageLabel3.Image = "rbxassetid://136452605242985"
		ImageLabel3.ImageRectSize = Vector2.new(96, 96)
		ImageLabel3.Size = UDim2.new(0, 20, 0, 20)
		ImageLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ImageLabel3.BackgroundTransparency = 1
		ImageLabel3.ImageRectOffset = Vector2.new(288, 672)
		ImageLabel3.Position = UDim2.new(0.5, 0, 0.5, 0)
		Frame6.Name = "HoverMouseFrame"
		Frame6.Parent = TextButton
		Frame6.BorderSizePixel = 0
		Frame6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame6.Size = UDim2.new(1, 0, 1, 0)
		Frame6.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame6.BackgroundTransparency = 1
		UICorner4.Parent = Frame6
		UICorner4.CornerRadius = UDim.new(0, 13)
		UIStroke3.Parent = Frame6
		UIStroke3.Transparency = 1
		UIStroke3.Color = Color3.fromRGB(255, 255, 255)
		UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		TextButton2.Name = "MaxSize"
		TextButton2.Parent = Frame5
		TextButton2.Active = true
		TextButton2.BorderSizePixel = 0
		TextButton2.AutoButtonColor = false
		TextButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextButton2.Selectable = false
		TextButton2.AnchorPoint = Vector2.new(0, 0.5)
		TextButton2.BackgroundTransparency = 1
		TextButton2.Size = UDim2.new(0, 27, 0, 27)
		TextButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextButton2.Text = ""
		ImageLabel4.Name = "Icon_Close"
		ImageLabel4.Parent = TextButton2
		ImageLabel4.BorderSizePixel = 0
		ImageLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ImageLabel4.ImageTransparency = 0.2
		ImageLabel4.AnchorPoint = Vector2.new(0.5, 0.5)
		ImageLabel4.Image = "rbxassetid://136452605242985"
		ImageLabel4.ImageRectSize = Vector2.new(96, 96)
		ImageLabel4.Size = UDim2.new(0, 18, 0, 18)
		ImageLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ImageLabel4.BackgroundTransparency = 1
		ImageLabel4.ImageRectOffset = Vector2.new(580, 194)
		ImageLabel4.Position = UDim2.new(0.5, 0, 0.5, 0)
		TextButton3.Name = "CloseUI"
		TextButton3.Parent = Frame5
		TextButton3.Active = true
		TextButton3.BorderSizePixel = 0
		TextButton3.AutoButtonColor = false
		TextButton3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextButton3.Selectable = false
		TextButton3.AnchorPoint = Vector2.new(0, 0.5)
		TextButton3.BackgroundTransparency = 1
		TextButton3.Size = UDim2.new(0, 27, 0, 27)
		TextButton3.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextButton3.Text = ""
		ImageLabel5.Name = "Icon_Close"
		ImageLabel5.Parent = TextButton3
		ImageLabel5.BorderSizePixel = 0
		ImageLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ImageLabel5.ImageTransparency = 0.2
		ImageLabel5.AnchorPoint = Vector2.new(0.5, 0.5)
		ImageLabel5.Image = "rbxassetid://105957381820378"
		ImageLabel5.ImageRectSize = Vector2.new(96, 96)
		ImageLabel5.Size = UDim2.new(0, 19, 0, 19)
		ImageLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ImageLabel5.BackgroundTransparency = 1
		ImageLabel5.ImageRectOffset = Vector2.new(480, 0)
		ImageLabel5.Position = UDim2.new(0.5, 0, 0.5, 0)

		local Frame8 = Instance.new("Frame")
		local UICorner6 = Instance.new("UICorner")
		local Frame9 = Instance.new("Frame")
		local Folder5 = Instance.new("Folder")

		Frame8.Name = "LayoutFrame"
		Frame8.Parent = Folder2
		Frame8.BorderSizePixel = 0
		Frame8.BackgroundColor3 = Color3.fromRGB(12, 15, 22)
		Frame8.Size = UDim2.new(1, -175, 1, -70)
		Frame8.Position = UDim2.new(0, 165, 0, 60)
		Frame8.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame8.BackgroundTransparency = 0.38
		UICorner6.Parent = Frame8
		UICorner6.CornerRadius = UDim.new(0, 15)
		Frame9.Name = "RealLayout"
		Frame9.Parent = Frame8
		Frame9.BorderSizePixel = 0
		Frame9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame9.Size = UDim2.new(1, 0, 1, 0)
		Frame9.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame9.BackgroundTransparency = 1
		Frame9.ClipsDescendants = true
		Folder5.Name = "PageList"
		Folder5.Parent = Frame9
		Frame7.Name = "DarkZone"
		Frame7.Parent = CanvasGroup
		Frame7.Visible = false
		Frame7.BorderSizePixel = 0
		Frame7.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		Frame7.AnchorPoint = Vector2.new(0.5, 0.5)
		Frame7.Size = UDim2.new(1, -2, 1, -2)
		Frame7.Position = UDim2.new(0.5, 0, 0.5, 0)
		Frame7.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame7.BackgroundTransparency = 1
		UICorner5.Parent = Frame7
		UICorner5.CornerRadius = UDim.new(0, 24)
		CanvasGroup2.Name = "DropdownLists"
		CanvasGroup2.Parent = ScreenGui
		CanvasGroup2.Visible = false
		CanvasGroup2.GroupTransparency = 1
		CanvasGroup2.BorderSizePixel = 0
		CanvasGroup2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		CanvasGroup2.Size = UDim2.new(1, 0, 1, 0)
		CanvasGroup2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		CanvasGroup2.BackgroundTransparency = 1

		local TextButton4 = Instance.new("TextButton")

		TextButton4.Name = "DropdownClose"
		TextButton4.Parent = CanvasGroup2
		TextButton4.BorderSizePixel = 0
		TextButton4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextButton4.Selectable = false
		TextButton4.BackgroundTransparency = 1
		TextButton4.Size = UDim2.new(1, 0, 1, 0)
		TextButton4.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextButton4.Text = ""
		TextButton4.Activated:Connect(function()
			TweenService:Create(Frame7, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
				BackgroundTransparency = 1
			}):Play()
			TweenService:Create(CanvasGroup2, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
				GroupTransparency = 1
			}):Play()
			task.wait(0.2)
			Frame7.Visible = false
			CanvasGroup2.Visible = false
		end)
		-- Window controls: minimize, maximize/restore, and close.
		local normalSize = UDim2.fromOffset(v19.Size.X.Offset + 5, v19.Size.Y.Offset + 5)
		local normalPosition = CanvasGroup.Position
		local isMaximized = false
		local isMinimized = false
		local isClosed = false

		local RestoreButton = Instance.new("TextButton")
		local RestoreCorner = Instance.new("UICorner")
		local RestoreStroke = Instance.new("UIStroke")
		RestoreButton.Name = "NightHubRestore"
		RestoreButton.Parent = ScreenGui
		RestoreButton.AnchorPoint = Vector2.new(0.5, 0.5)
		RestoreButton.Position = UDim2.new(0.5, 0, 0.08, 0)
		RestoreButton.Size = UDim2.fromOffset(150, 38)
		RestoreButton.BackgroundColor3 = Color3.fromRGB(25, 29, 39)
		RestoreButton.BackgroundTransparency = 0.12
		RestoreButton.BorderSizePixel = 0
		RestoreButton.Text = "NightHub  •  Restore"
		RestoreButton.TextColor3 = Color3.fromRGB(255, 255, 255)
		RestoreButton.TextSize = 13
		RestoreButton.Font = Enum.Font.GothamSemibold
		RestoreButton.Visible = false
		RestoreButton.Active = true
		RestoreButton.AutoButtonColor = false
		RestoreCorner.Parent = RestoreButton
		RestoreCorner.CornerRadius = UDim.new(1, 0)
		RestoreStroke.Parent = RestoreButton
		RestoreStroke.Color = Color3.fromRGB(255, 255, 255)
		RestoreStroke.Transparency = 0.45

		local function closeDropdown()
			CanvasGroup2.Visible = false
			CanvasGroup2.GroupTransparency = 1
			Frame7.Visible = false
			Frame7.BackgroundTransparency = 1
		end

		local function restoreWindow()
			if isClosed then return end
			isMinimized = false
			RestoreButton.Visible = false
			CanvasGroup.Visible = true
			TweenService:Create(CanvasGroup, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Size = isMaximized and CanvasGroup.Size or normalSize,
				GroupTransparency = 0
			}):Play()
		end

		TextButton.Activated:Connect(function()
			if isClosed then return end
			closeDropdown()
			isMinimized = true
			CanvasGroup.Visible = false
			RestoreButton.Visible = true
		end)

		RestoreButton.Activated:Connect(restoreWindow)

		TextButton2.Activated:Connect(function()
			if isClosed or isMinimized then return end
			closeDropdown()
			local camera = workspace.CurrentCamera
			local viewport = camera and camera.ViewportSize or Vector2.new(800, 600)
			if isMaximized then
				isMaximized = false
				TweenService:Create(CanvasGroup, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Size = normalSize,
					Position = normalPosition
				}):Play()
			else
				isMaximized = true
				local margin = 20
				TweenService:Create(CanvasGroup, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Size = UDim2.fromOffset(math.max(280, viewport.X - margin * 2), math.max(220, viewport.Y - margin * 2)),
					Position = UDim2.new(0.5, 0, 0.5, 0)
				}):Play()
			end
		end)

		TextButton3.Activated:Connect(function()
			if isClosed then return end
			isClosed = true
			ScreenGui:Destroy()
		end)

		v12(Frame4, CanvasGroup)
		TweenService:Create(CanvasGroup, TweenInfo.new(0.85, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
			GroupTransparency = 0,
			Size = UDim2.fromOffset(v19.Size.X.Offset + 5, v19.Size.Y.Offset + 5)
		}):Play()

		local function v65()
			ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + 15)
		end

		UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(v65)
		ScrollingFrame.ChildAdded:Connect(v65)
		ScrollingFrame.ChildRemoved:Connect(v65)

		local layoutOrder = 0

		t3.AddTab = function(p10, p11)
			local v67 = v7({
				Title = "Tab " .. tostring(layoutOrder + 1),
				Icon = "rbxassetid://94337606242140"
			}, p11)
			local TextButton5 = Instance.new("TextButton")
			local Frame10 = Instance.new("Frame")
			local UICorner7 = Instance.new("UICorner")
			local UIStroke4 = Instance.new("UIStroke")
			local UIGradient3 = Instance.new("UIGradient")
			local TextLabel3 = Instance.new("TextLabel")
			local ImageLabel6 = Instance.new("ImageLabel")

			TextButton5.Name = "TabActive"
			TextButton5.Parent = ScrollingFrame
			TextButton5.BorderSizePixel = 0
			TextButton5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			TextButton5.Selectable = false
			TextButton5.BackgroundTransparency = 1
			TextButton5.Size = UDim2.new(1, 0, 0, 32)
			TextButton5.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TextButton5.Text = ""
			TextButton5.LayoutOrder = layoutOrder
			UICorner7.Parent = Frame10
			UICorner7.CornerRadius = UDim.new(0, 15)
			UIStroke4.Parent = Frame10
			UIStroke4.Transparency = 0.55
			UIStroke4.Color = Color3.fromRGB(255, 255, 255)
			UIGradient3.Parent = UIStroke4
			UIGradient3.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.5),
				NumberSequenceKeypoint.new(0.488, 0),
				NumberSequenceKeypoint.new(1, 0.50625)
			})
			TextLabel3.Name = "TabName"
			TextLabel3.Parent = TextButton5
			TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd
			TextLabel3.BorderSizePixel = 0
			TextLabel3.AutoLocalize = false
			TextLabel3.TextSize = 13
			TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel3.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
			TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel3.BackgroundTransparency = 1
			TextLabel3.Size = UDim2.new(1, -40, 1, 0)
			TextLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TextLabel3.Text = v67.Title
			TextLabel3.Position = UDim2.new(0, 40, 0, 0)
			TextLabel3.TextTransparency = 0.5
			ImageLabel6.Name = "TabIcon"
			ImageLabel6.Parent = TextButton5
			ImageLabel6.BorderSizePixel = 0
			ImageLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			ImageLabel6.AnchorPoint = Vector2.new(0, 0.5)
			ImageLabel6.Image = v67.Icon
			ImageLabel6.Size = UDim2.new(0, 20, 0, 20)
			ImageLabel6.BorderColor3 = Color3.fromRGB(0, 0, 0)
			ImageLabel6.BackgroundTransparency = 1
			ImageLabel6.Position = UDim2.new(0, 12, 0.5, 0)
			ImageLabel6.ImageTransparency = 0.5

			local CanvasGroup3 = Instance.new("CanvasGroup")
			local ScrollingFrame2 = Instance.new("ScrollingFrame")
			local UIPadding3 = Instance.new("UIPadding")
			local UIListLayout3 = Instance.new("UIListLayout")

			CanvasGroup3.Name = "Page_" .. tostring(v67.Title)
			CanvasGroup3.Parent = Folder5
			CanvasGroup3.BorderSizePixel = 0
			CanvasGroup3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			CanvasGroup3.Size = UDim2.new(1, 0, 1, 0)
			CanvasGroup3.BorderColor3 = Color3.fromRGB(0, 0, 0)
			CanvasGroup3.BackgroundTransparency = 1
			CanvasGroup3.GroupTransparency = 1
			CanvasGroup3.Position = UDim2.new(0, -50, 0, 0)
			CanvasGroup3.Visible = false
			ScrollingFrame2.Name = "ScrollingPage"
			ScrollingFrame2.Parent = CanvasGroup3
			ScrollingFrame2.BorderSizePixel = 0
			ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 1.38, 0)
			ScrollingFrame2.ScrollBarImageTransparency = 1
			ScrollingFrame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			ScrollingFrame2.Selectable = false
			ScrollingFrame2.Size = UDim2.new(1, 0, 1, 0)
			ScrollingFrame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
			ScrollingFrame2.ScrollBarThickness = 0
			ScrollingFrame2.BackgroundTransparency = 1
			UIPadding3.Parent = ScrollingFrame2
			UIPadding3.PaddingTop = UDim.new(0, 7)
			UIPadding3.PaddingRight = UDim.new(0, 7)
			UIPadding3.PaddingLeft = UDim.new(0, 7)
			UIPadding3.PaddingBottom = UDim.new(0, 7)
			UIListLayout3.Parent = ScrollingFrame2
			UIListLayout3.Padding = UDim.new(0, 6)
			UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder

			if layoutOrder == 0 then
				Frame10.Name = "ChooseFrame"
				Frame10.Parent = TextButton5
				Frame10.BorderSizePixel = 0
				Frame10.BackgroundColor3 = Color3.fromRGB(75, 78, 92)
				Frame10.Size = UDim2.new(0, 0, 1, 0)
				Frame10.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame10.BackgroundTransparency = 0.55
				TextLabel3.TextTransparency = 0
				ImageLabel6.ImageTransparency = 0
				CanvasGroup3.GroupTransparency = 0
				CanvasGroup3.Position = UDim2.new(0, 0, 0, 0)
				CanvasGroup3.Visible = true
				TweenService:Create(Frame10, TweenInfo.new(0.75, Enum.EasingStyle.Quad), {
					Size = UDim2.new(1, 0, 1, 0)
				}):Play()
			end

			layoutOrder += 1

			local function v80()
				ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, UIListLayout3.AbsoluteContentSize.Y + 15)
			end

			UIListLayout3:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(v80)
			ScrollingFrame2.ChildAdded:Connect(v80)
			ScrollingFrame2.ChildRemoved:Connect(v80)
			TextButton5.Activated:Connect(function()
				local ChooseFrame

				OldSwichTabs = SwichTabs
				SwichTabs = TextButton5.LayoutOrder

				for _, child in pairs(ScrollingFrame:GetChildren()) do
					if child:FindFirstChild("ChooseFrame") then
						ChooseFrame = child.ChooseFrame

						break
					end
				end

				for _, child in pairs(ScrollingFrame:GetChildren()) do
					if child:IsA("TextButton") then
						TweenService:Create(child.TabName, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
							TextTransparency = 0.5
						}):Play()
						TweenService:Create(child.TabIcon, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
							ImageTransparency = 0.5
						}):Play()
					end
				end

				CanvasGroup3.Visible = true

				for _, child in pairs(Folder5:GetChildren()) do
					if child ~= CanvasGroup3 then
						TweenService:Create(child, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
							GroupTransparency = 1,
							Position = UDim2.new(0, -50, 0, 0)
						}):Play()
						child.Visible = false
					end
				end

				TweenService:Create(CanvasGroup3, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
					GroupTransparency = 0,
					Position = UDim2.new(0, 0, 0, 0)
				}):Play()
				TweenService:Create(TextLabel3, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
					TextTransparency = 0
				}):Play()
				TweenService:Create(ImageLabel6, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
					ImageTransparency = 0
				}):Play()
				TweenService:Create(ChooseFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
					Position = UDim2.fromOffset(0, TextButton5.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y)
				}):Play()
				v80()
			end)

			local t4 = {
				AddToggle = function(p12, p13)
					local v88 = v7({
						Title = "Toggle",
						Default = false,
						Callback = function()
						end
					}, p13)

					v88.Desc = v88.Desc or v88.Description or ""

					local t5 = {
						Value = v88.Default
					}
					local TextButton6 = Instance.new("TextButton")
					local UICorner8 = Instance.new("UICorner")
					local UIStroke5 = Instance.new("UIStroke")
					local ImageLabel7 = Instance.new("ImageLabel")
					local TextLabel4 = Instance.new("TextLabel")
					local TextLabel5 = Instance.new("TextLabel")
					local Frame11 = Instance.new("Frame")
					local UICorner9 = Instance.new("UICorner")
					local UIStroke6 = Instance.new("UIStroke")
					local Frame12 = Instance.new("Frame")
					local UICorner10 = Instance.new("UICorner")
					local UIStroke7 = Instance.new("UIStroke")

					TextButton6.Name = "Toggle"
					TextButton6.Parent = ScrollingFrame2
					TextButton6.BorderSizePixel = 0
					TextButton6.BackgroundColor3 = Color3.fromRGB(29, 32, 41)
					TextButton6.Selectable = false
					TextButton6.BackgroundTransparency = 0.32
					TextButton6.Size = UDim2.new(1, 0, 0, 35)
					TextButton6.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextButton6.Text = ""
					UICorner8.Parent = TextButton6
					UICorner8.CornerRadius = UDim.new(0, 15)
					UIStroke5.Parent = TextButton6
					UIStroke5.Transparency = 0.68
					UIStroke5.Color = Color3.fromRGB(255, 255, 255)
					UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					ImageLabel7.Name = "ToggleIcon"
					ImageLabel7.Parent = TextButton6
					ImageLabel7.BorderSizePixel = 0
					ImageLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					ImageLabel7.AnchorPoint = Vector2.new(0, 0.5)
					ImageLabel7.Image = v67.Icon
					ImageLabel7.Size = UDim2.new(0, 20, 0, 20)
					ImageLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
					ImageLabel7.BackgroundTransparency = 1
					ImageLabel7.Position = UDim2.new(0, 12, 0.5, 0)
					TextLabel4.Name = "ToggleTitle"
					TextLabel4.Parent = TextButton6
					TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
					TextLabel4.BorderSizePixel = 0
					TextLabel4.TextSize = 13
					TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
					TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel4.BackgroundTransparency = 1
					TextLabel4.Size = UDim2.new(0, 250, 0, 8)
					TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextLabel4.Text = v88.Title
					TextLabel4.Position = UDim2.new(0, 45, 0, 12)

					if #v88.Desc > 0 then
						TextLabel5.Name = "ToggleDesc"
						TextLabel5.Parent = TextButton6
						TextLabel5.TextWrapped = true
						TextLabel5.BorderSizePixel = 0
						TextLabel5.TextSize = 12
						TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
						TextLabel5.TextTransparency = 0.5
						TextLabel5.TextYAlignment = Enum.TextYAlignment.Top
						TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
						TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel5.BackgroundTransparency = 1
						TextLabel5.Size = UDim2.new(0, 250, 1, -13)
						TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
						TextLabel5.Text = v88.Desc
						TextLabel5.Position = UDim2.new(0, 45, 0, 23)

						local function v102()
							local v103 = math.max(45, TextLabel5.TextBounds.Y + 28)

							TextButton6.Size = UDim2.new(1, 0, 0, v103)
						end

						TextLabel5:GetPropertyChangedSignal("Text"):Connect(v102)
						TextLabel5:GetPropertyChangedSignal("TextBounds"):Connect(v102)
						v102()
					end

					Frame11.Name = "ToggleFrame"
					Frame11.Parent = TextButton6
					Frame11.BorderSizePixel = 0
					Frame11.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
					Frame11.AnchorPoint = Vector2.new(0, 0.5)
					Frame11.Size = UDim2.new(0, 42, 0, 21)
					Frame11.Position = UDim2.new(1, -55, 0.5, 0)
					Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
					Frame11.BackgroundTransparency = 0.4
					UICorner9.Parent = Frame11
					UICorner9.CornerRadius = UDim.new(1, 0)
					UIStroke6.Parent = Frame11
					UIStroke6.Transparency = 0.68
					UIStroke6.Color = Color3.fromRGB(255, 255, 255)
					Frame12.Name = "ToggleCircle"
					Frame12.Parent = Frame11
					Frame12.BorderSizePixel = 0
					Frame12.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					Frame12.AnchorPoint = Vector2.new(0, 0.5)
					Frame12.Size = UDim2.new(0, 15, 0, 15)
					Frame12.Position = UDim2.new(0, 3, 0.5, 0)
					Frame12.BorderColor3 = Color3.fromRGB(0, 0, 0)
					Frame12.BackgroundTransparency = 0.75
					UICorner10.Parent = Frame12
					UICorner10.CornerRadius = UDim.new(1, 0)
					UIStroke7.Parent = Frame12
					UIStroke7.Transparency = 0.85
					UIStroke7.Color = Color3.fromRGB(255, 255, 255)
					t5.SetBoolean = function(p14, p15)
						if p15 then
							TweenService:Create(Frame12, TweenInfo.new(0.35, Enum.EasingStyle.Quad), {
								Position = UDim2.new(0, 24, 0.5, 0),
								BackgroundTransparency = 0.3
							}):Play()
							TweenService:Create(Frame11, TweenInfo.new(0.35, Enum.EasingStyle.Quad), {
								BackgroundTransparency = 0.55
							}):Play()
						else
							TweenService:Create(Frame12, TweenInfo.new(0.35, Enum.EasingStyle.Quad), {
								Position = UDim2.new(0, 3, 0.5, 0),
								BackgroundTransparency = 0.3
							}):Play()
							TweenService:Create(Frame11, TweenInfo.new(0.35, Enum.EasingStyle.Quad), {
								BackgroundTransparency = 0.75
							}):Play()
						end

						p14.Value = p15
						v88.Callback(p15)
					end
					t5:SetBoolean(t5.Value)
					TextButton6.Activated:Connect(function()
						t5:SetBoolean(not t5.Value)
					end)
					t2[TextButton6] = CanvasGroup3

					return t5
				end,
				AddButton = function(p16, p17)
					local v104 = v7({
						Title = "Button",
						Callback = function()
						end
					}, p17)

					v104.Desc = v104.Desc or v104.Description or ""

					local TextButton6 = Instance.new("TextButton")
					local UICorner8 = Instance.new("UICorner")
					local UIStroke5 = Instance.new("UIStroke")
					local ImageLabel7 = Instance.new("ImageLabel")
					local TextLabel4 = Instance.new("TextLabel")
					local TextLabel5 = Instance.new("TextLabel")
					local ImageLabel8 = Instance.new("ImageLabel")

					TextButton6.Name = "Button"
					TextButton6.Parent = ScrollingFrame2
					TextButton6.BorderSizePixel = 0
					TextButton6.BackgroundColor3 = Color3.fromRGB(29, 32, 41)
					TextButton6.Selectable = false
					TextButton6.BackgroundTransparency = 0.32
					TextButton6.Size = UDim2.new(1, 0, 0, 35)
					TextButton6.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextButton6.Text = ""
					UICorner8.Parent = TextButton6
					UICorner8.CornerRadius = UDim.new(0, 15)
					UIStroke5.Parent = TextButton6
					UIStroke5.Transparency = 0.68
					UIStroke5.Color = Color3.fromRGB(255, 255, 255)
					UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					ImageLabel7.Name = "ButtonIcon"
					ImageLabel7.Parent = TextButton6
					ImageLabel7.BorderSizePixel = 0
					ImageLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					ImageLabel7.AnchorPoint = Vector2.new(0, 0.5)
					ImageLabel7.Image = v67.Icon
					ImageLabel7.Size = UDim2.new(0, 20, 0, 20)
					ImageLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
					ImageLabel7.BackgroundTransparency = 1
					ImageLabel7.Position = UDim2.new(0, 12, 0.5, 0)
					TextLabel4.Name = "ButtonTitle"
					TextLabel4.Parent = TextButton6
					TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
					TextLabel4.BorderSizePixel = 0
					TextLabel4.TextSize = 13
					TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
					TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel4.BackgroundTransparency = 1
					TextLabel4.Size = UDim2.new(0, 250, 0, 8)
					TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextLabel4.Text = v104.Title
					TextLabel4.Position = UDim2.new(0, 45, 0, 12)

					if #v104.Desc > 0 then
						TextLabel5.Name = "ButtonDesc"
						TextLabel5.Parent = TextButton6
						TextLabel5.TextWrapped = true
						TextLabel5.BorderSizePixel = 0
						TextLabel5.TextSize = 12
						TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
						TextLabel5.TextTransparency = 0.5
						TextLabel5.TextYAlignment = Enum.TextYAlignment.Top
						TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
						TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel5.BackgroundTransparency = 1
						TextLabel5.Size = UDim2.new(0, 250, 1, -13)
						TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
						TextLabel5.Text = v104.Desc
						TextLabel5.Position = UDim2.new(0, 45, 0, 23)

						local function v112()
							local v113 = math.max(45, TextLabel5.TextBounds.Y + 28)

							TextButton6.Size = UDim2.new(1, 0, 0, v113)
						end

						TextLabel5:GetPropertyChangedSignal("Text"):Connect(v112)
						TextLabel5:GetPropertyChangedSignal("TextBounds"):Connect(v112)
						v112()
					end

					ImageLabel8.Name = "ButtonClickingIcon"
					ImageLabel8.Parent = TextButton6
					ImageLabel8.BorderSizePixel = 0
					ImageLabel8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					ImageLabel8.AnchorPoint = Vector2.new(0, 0.5)
					ImageLabel8.Image = "rbxassetid://71717005104586"
					ImageLabel8.Size = UDim2.new(0, 25, 0, 25)
					ImageLabel8.BorderColor3 = Color3.fromRGB(0, 0, 0)
					ImageLabel8.BackgroundTransparency = 1
					ImageLabel8.Position = UDim2.new(1, -40, 0.5, 0)
					TextButton6.Activated:Connect(v104.Callback)
					t2[TextButton6] = CanvasGroup3
				end,
				AddDropdown = function(p18, p19)
					local v114 = v7({
						Title = "Dropdown",
						Multi = false,
						Values = {},
						Callback = function()
						end
					}, p19)

					v114.Default = v114.Default or v114.Mutli and {} or ""
					v114.Desc = v114.Desc or v114.Description or ""

					local t6 = {
						Select = v114.Default,
						Lists = v114.Values
					}
					local Frame11 = Instance.new("Frame")
					local UICorner8 = Instance.new("UICorner")
					local UIStroke5 = Instance.new("UIStroke")
					local ImageLabel7 = Instance.new("ImageLabel")
					local TextLabel4 = Instance.new("TextLabel")
					local TextLabel5 = Instance.new("TextLabel")
					local TextButton6 = Instance.new("TextButton")
					local UICorner9 = Instance.new("UICorner")
					local UIStroke6 = Instance.new("UIStroke")
					local TextLabel6 = Instance.new("TextLabel")
					local ImageLabel8 = Instance.new("ImageLabel")

					Frame11.Name = "Dropdown"
					Frame11.Parent = ScrollingFrame2
					Frame11.BorderSizePixel = 0
					Frame11.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
					Frame11.Size = UDim2.new(1, 0, 0, 35)
					Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
					Frame11.BackgroundTransparency = 0.34
					UICorner8.Parent = Frame11
					UICorner8.CornerRadius = UDim.new(0, 15)
					UIStroke5.Parent = Frame11
					UIStroke5.Transparency = 0.68
					UIStroke5.Color = Color3.fromRGB(255, 255, 255)
					UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					ImageLabel7.Name = "DropdownIcon"
					ImageLabel7.Parent = Frame11
					ImageLabel7.BorderSizePixel = 0
					ImageLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					ImageLabel7.AnchorPoint = Vector2.new(0, 0.5)
					ImageLabel7.Image = v67.Icon
					ImageLabel7.Size = UDim2.new(0, 20, 0, 20)
					ImageLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
					ImageLabel7.BackgroundTransparency = 1
					ImageLabel7.Position = UDim2.new(0, 12, 0.5, 0)
					TextLabel4.Name = "DropdownTitle"
					TextLabel4.Parent = Frame11
					TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
					TextLabel4.BorderSizePixel = 0
					TextLabel4.TextSize = 13
					TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
					TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel4.BackgroundTransparency = 1
					TextLabel4.Size = UDim2.new(0, 175, 0, 8)
					TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextLabel4.Text = v114.Title
					TextLabel4.Position = UDim2.new(0, 45, 0, 12)

					if #v114.Desc > 0 then
						TextLabel5.Name = "DropdownDesc"
						TextLabel5.Parent = Frame11
						TextLabel5.TextWrapped = true
						TextLabel5.BorderSizePixel = 0
						TextLabel5.TextSize = 12
						TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
						TextLabel5.TextTransparency = 0.5
						TextLabel5.TextYAlignment = Enum.TextYAlignment.Top
						TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
						TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel5.BackgroundTransparency = 1
						TextLabel5.Size = UDim2.new(0, 175, 1, -13)
						TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
						TextLabel5.Text = v114.Desc
						TextLabel5.Position = UDim2.new(0, 45, 0, 23)

						local function v127()
							local v128 = math.max(45, TextLabel5.TextBounds.Y + 28)

							Frame11.Size = UDim2.new(1, 0, 0, v128)
						end

						TextLabel5:GetPropertyChangedSignal("Text"):Connect(v127)
						TextLabel5:GetPropertyChangedSignal("TextBounds"):Connect(v127)
						v127()
					end

					TextButton6.Name = "DropdownFrame"
					TextButton6.Parent = Frame11
					TextButton6.BorderSizePixel = 0
					TextButton6.BackgroundColor3 = Color3.fromRGB(29, 32, 41)
					TextButton6.Selectable = false
					TextButton6.AnchorPoint = Vector2.new(0, 0.5)
					TextButton6.BackgroundTransparency = 0.4
					TextButton6.Size = UDim2.new(0, 100, 0, 25)
					TextButton6.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextButton6.Text = ""
					TextButton6.Position = UDim2.new(1, -110, 0.5, 0)
					UICorner9.Parent = TextButton6
					UIStroke6.Parent = TextButton6
					UIStroke6.Transparency = 0.68
					UIStroke6.Color = Color3.fromRGB(255, 255, 255)
					UIStroke6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					TextLabel6.Name = "SelectValue"
					TextLabel6.Parent = TextButton6
					TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd
					TextLabel6.BorderSizePixel = 0
					TextLabel6.TextSize = 12
					TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel6.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
					TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel6.BackgroundTransparency = 1
					TextLabel6.Size = UDim2.new(1, -40, 1, 0)
					TextLabel6.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextLabel6.Text = ""
					TextLabel6.Position = UDim2.new(0, 10, 0, 0)
					ImageLabel8.Name = "DropIcon"
					ImageLabel8.Parent = TextButton6
					ImageLabel8.BorderSizePixel = 0
					ImageLabel8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					ImageLabel8.AnchorPoint = Vector2.new(0, 0.5)
					ImageLabel8.Image = "rbxassetid://78894082796291"
					ImageLabel8.Size = UDim2.new(0, 20, 0, 20)
					ImageLabel8.BorderColor3 = Color3.fromRGB(0, 0, 0)
					ImageLabel8.BackgroundTransparency = 1
					ImageLabel8.Position = UDim2.new(1, -25, 0.5, 0)

					local Frame12 = Instance.new("Frame")
					local UICorner10 = Instance.new("UICorner")
					local UIStroke7 = Instance.new("UIStroke")
					local UIGradient4 = Instance.new("UIGradient")
					local ScrollingFrame3 = Instance.new("ScrollingFrame")
					local UIListLayout4 = Instance.new("UIListLayout")
					local UIPadding4 = Instance.new("UIPadding")

					Frame12.Name = "Dropdown_" .. tostring(v114.Title)
					Frame12.Parent = CanvasGroup2
					Frame12.BorderSizePixel = 0
					Frame12.BackgroundColor3 = Color3.fromRGB(25, 29, 39)
					Frame12.ClipsDescendants = true
					Frame12.Position = UDim2.new(0, 632, 0, 375)
					Frame12.BorderColor3 = Color3.fromRGB(0, 0, 0)
					Frame12.BackgroundTransparency = 0.16
					Frame12.Size = UDim2.new(0, 150, 0, 0)
					UICorner10.Parent = Frame12
					UICorner10.CornerRadius = UDim.new(0, 24)
					UIStroke7.Parent = Frame12
					UIStroke7.Transparency = 0.38
					UIStroke7.Color = Color3.fromRGB(255, 255, 255)
					UIGradient4.Parent = UIStroke7
					UIGradient4.Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 0.275),
						NumberSequenceKeypoint.new(0.496, 0),
						NumberSequenceKeypoint.new(1, 0.26875)
					})
					ScrollingFrame3.Name = "Lists"
					ScrollingFrame3.Parent = Frame12
					ScrollingFrame3.BorderSizePixel = 0
					ScrollingFrame3.CanvasSize = UDim2.new(0, 0, 1, 0)
					ScrollingFrame3.ScrollBarImageTransparency = 1
					ScrollingFrame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					ScrollingFrame3.Selectable = false
					ScrollingFrame3.Size = UDim2.new(1, 0, 1, 0)
					ScrollingFrame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
					ScrollingFrame3.ScrollBarThickness = 0
					ScrollingFrame3.BackgroundTransparency = 1
					UIListLayout4.Parent = ScrollingFrame3
					UIListLayout4.Padding = UDim.new(0, 4)
					UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
					UIPadding4.Parent = ScrollingFrame3
					UIPadding4.PaddingTop = UDim.new(0, 5)
					UIPadding4.PaddingRight = UDim.new(0, 7)
					UIPadding4.PaddingLeft = UDim.new(0, 7)
					UIPadding4.PaddingBottom = UDim.new(0, 5)
					TextButton6.Activated:Connect(function()
						for _, child in pairs(CanvasGroup2:GetChildren()) do
							if not child:IsA("TextButton") then
								child.Visible = false
							end
						end

						Frame7.BackgroundTransparency = 1
						Frame7.Visible = true
						Frame12.Visible = true
						Frame12.Size = UDim2.new(0, 150, 0, math.max(10, Frame12.Size.X.Offset - 50))
						CanvasGroup2.Visible = true
						local camera = workspace.CurrentCamera
						local viewport = camera and camera.ViewportSize or Vector2.new(800, 600)
						local popupWidth = 150
						local popupHeight = math.min(350, UIListLayout4.AbsoluteContentSize.Y + 10)
						local anchor = TextButton6.AbsolutePosition
						local anchorSize = TextButton6.AbsoluteSize
						local popupX = math.clamp(anchor.X + anchorSize.X - popupWidth, 8, math.max(8, viewport.X - popupWidth - 8))
						local popupY = anchor.Y + anchorSize.Y + 8
						if popupY + popupHeight > viewport.Y - 8 then
							popupY = math.max(8, anchor.Y - popupHeight - 8)
						end
						Frame12.Position = UDim2.fromOffset(popupX, popupY)
						TweenService:Create(Frame7, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
							BackgroundTransparency = 0.5
						}):Play()
						TweenService:Create(CanvasGroup2, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
							GroupTransparency = 0
						}):Play()
						TweenService:Create(Frame12, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
							Size = UDim2.new(0, 150, 0, math.min(350, UIListLayout4.AbsoluteContentSize.Y + 10))
						}):Play()

						if UIListLayout4.AbsoluteContentSize.Y + 10 > 350 then
							ScrollingFrame3.CanvasSize = UDim2.new(0, 0, 0, UIListLayout4.AbsoluteContentSize.Y + 10)
						else
							ScrollingFrame3.CanvasSize = UDim2.new(0, 0, 0, 0)
						end
					end)
					Frame12.MouseEnter:Connect(function()
						TextButton4.Active = false
					end)
					Frame12.MouseLeave:Connect(function()
						TextButton4.Active = true
					end)
					t6.Set = function(p20, p21)
						p20.Select = p21 or p20.Select

						if typeof(p20.Select) == "string" then
							p20.Select = { p20.Select }
						end

						for _, child in pairs(ScrollingFrame3:GetChildren()) do
							if child:IsA("TextButton") then
								if table.find(p20.Select, child.OptionName.Text) then
									TweenService:Create(child.OptionName, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										TextTransparency = 0
									}):Play()
									TweenService:Create(child.SelectDot, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										BackgroundTransparency = 0
									}):Play()
									TweenService:Create(child, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										BackgroundTransparency = 0.85
									}):Play()
									TweenService:Create(child.UIStroke, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										Transparency = 0.7
									}):Play()
								else
									TweenService:Create(child.OptionName, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										TextTransparency = 0.5
									}):Play()
									TweenService:Create(child.SelectDot, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										BackgroundTransparency = 1
									}):Play()
									TweenService:Create(child, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										BackgroundTransparency = 1
									}):Play()
									TweenService:Create(child.UIStroke, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
										Transparency = 0.85
									}):Play()
								end
							end
						end

						local text = table.concat(p20.Select, ",")

						TextLabel6.Text = text

						if v114.Multi then
							v114.Callback(p20.Select)
						else
							v114.Callback(text)
						end
					end
					t6.Add = function(p22, p23)
						local TextButton7 = Instance.new("TextButton")
						local UIStroke8 = Instance.new("UIStroke")
						local UIGradient5 = Instance.new("UIGradient")
						local UICorner11 = Instance.new("UICorner")
						local Frame13 = Instance.new("Frame")
						local UICorner12 = Instance.new("UICorner")
						local TextLabel7 = Instance.new("TextLabel")

						TextButton7.Name = tostring(p23)
						TextButton7.Parent = ScrollingFrame3
						TextButton7.BorderSizePixel = 0
						TextButton7.AutoButtonColor = false
						TextButton7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						TextButton7.Selectable = false
						TextButton7.BackgroundTransparency = 1
						TextButton7.Size = UDim2.new(1, 0, 0, 30)
						TextButton7.BorderColor3 = Color3.fromRGB(0, 0, 0)
						TextButton7.Text = ""
						UIStroke8.Parent = TextButton7
						UIStroke8.Transparency = 0.85
						UIStroke8.Color = Color3.fromRGB(255, 255, 255)
						UIStroke8.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
						UIGradient5.Parent = UIStroke8
						UIGradient5.Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, 0.275),
							NumberSequenceKeypoint.new(0.496, 0),
							NumberSequenceKeypoint.new(1, 0.26875)
						})
						UICorner11.Parent = TextButton7
						UICorner11.CornerRadius = UDim.new(0, 13)
						Frame13.Name = "SelectDot"
						Frame13.Parent = TextButton7
						Frame13.BorderSizePixel = 0
						Frame13.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						Frame13.AnchorPoint = Vector2.new(0, 0.5)
						Frame13.Size = UDim2.new(0, 7, 0, 7)
						Frame13.Position = UDim2.new(0, 8, 0.5, 0)
						Frame13.BorderColor3 = Color3.fromRGB(0, 0, 0)
						Frame13.BackgroundTransparency = 1
						UICorner12.Parent = Frame13
						UICorner12.CornerRadius = UDim.new(0, 13)
						TextLabel7.Name = "OptionName"
						TextLabel7.Parent = TextButton7
						TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd
						TextLabel7.BorderSizePixel = 0
						TextLabel7.TextSize = 13
						TextLabel7.TextXAlignment = Enum.TextXAlignment.Left
						TextLabel7.TextTransparency = 0.5
						TextLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel7.Font = Enum.Font.GothamBold
						TextLabel7.TextColor3 = Color3.fromRGB(255, 255, 255)
						TextLabel7.BackgroundTransparency = 1
						TextLabel7.Size = UDim2.new(1, -35, 1, 0)
						TextLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
						TextLabel7.Text = tostring(p23)
						TextLabel7.Position = UDim2.new(0, 25, 0, 0)
						TextButton7.Activated:Connect(function()
							if v114.Multi then
								if TextButton7.BackgroundTransparency >= 0.999 then
									table.insert(t6.Select, TextLabel7.Text)
								else
									for k, v in pairs(t6.Select) do
										if v == TextLabel7.Text then
											table.remove(t6.Select, k)

											break
										end
									end
								end
							else
								t6.Select = { TextLabel7.Text }
							end

							t6:Set(t6.Select)
						end)
					end
					t6.Clear = function()
						for _, child in pairs(ScrollingFrame3:GetChildren()) do
							if child:IsA("TextButton") then
								child:Remove()
							end
						end

						t6.Lists = {}
						t6.Select = {}
					end
					t6.Refresh = function(p24, p25)
						p24:Clear()

						for _, v in pairs(p25) do
							p24:Add(v)
						end

						t6.Lists = p25
					end
					t6:Refresh(v114.Values)
					t6:Set(v114.Default)

					return t6
				end
			}

			local function addSlider(p26, p27)
				local v155 = v7({
					Title = "Slider",
					Max = 100,
					Min = 1,
					Default = 1,
					Callback = function()
					end
				}, p27)
				local t7 = {
					Value = v155.Default,
					Min = v155.Min,
					Max = v155.Max
				}

				v155.Desc = v155.Desc or v155.Description or ""

				local Frame11 = Instance.new("Frame")
				local UICorner8 = Instance.new("UICorner")
				local UIStroke5 = Instance.new("UIStroke")
				local ImageLabel7 = Instance.new("ImageLabel")
				local TextLabel4 = Instance.new("TextLabel")
				local TextLabel5 = Instance.new("TextLabel")
				local Frame12 = Instance.new("Frame")
				local UICorner9 = Instance.new("UICorner")
				local UIStroke6 = Instance.new("UIStroke")
				local Frame13 = Instance.new("Frame")
				local UICorner10 = Instance.new("UICorner")
				local UIStroke7 = Instance.new("UIStroke")
				local TextLabel6 = Instance.new("TextLabel")
				local UITextSizeConstraint = Instance.new("UITextSizeConstraint")

				Frame11.Name = "Slider"
				Frame11.Parent = ScrollingFrame2
				Frame11.BorderSizePixel = 0
				Frame11.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
				Frame11.Size = UDim2.new(1, 0, 0, 35)
				Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame11.BackgroundTransparency = 0.34
				UICorner8.Parent = Frame11
				UICorner8.CornerRadius = UDim.new(0, 15)
				UIStroke5.Parent = Frame11
				UIStroke5.Transparency = 0.68
				UIStroke5.Color = Color3.fromRGB(255, 255, 255)
				UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				ImageLabel7.Name = "SliderIcon"
				ImageLabel7.Parent = Frame11
				ImageLabel7.BorderSizePixel = 0
				ImageLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				ImageLabel7.AnchorPoint = Vector2.new(0, 0.5)
				ImageLabel7.Image = v67.Icon
				ImageLabel7.Size = UDim2.new(0, 20, 0, 20)
				ImageLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
				ImageLabel7.BackgroundTransparency = 1
				ImageLabel7.Position = UDim2.new(0, 12, 0.5, 0)
				TextLabel4.Name = "SliderTitle"
				TextLabel4.Parent = Frame11
				TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
				TextLabel4.BorderSizePixel = 0
				TextLabel4.TextSize = 13
				TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
				TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.BackgroundTransparency = 1
				TextLabel4.Size = UDim2.new(0, 135, 0, 8)
				TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel4.Text = v155.Title
				TextLabel4.Position = UDim2.new(0, 45, 0, 12)

				if #v155.Desc > 0 then
					TextLabel5.Name = "SliderDesc"
					TextLabel5.Parent = Frame11
					TextLabel5.TextWrapped = true
					TextLabel5.BorderSizePixel = 0
					TextLabel5.TextSize = 12
					TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel5.TextTransparency = 0.5
					TextLabel5.TextYAlignment = Enum.TextYAlignment.Top
					TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
					TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel5.BackgroundTransparency = 1
					TextLabel5.Size = UDim2.new(0, 135, 1, -23)
					TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextLabel5.Text = v155.Desc
					TextLabel5.Position = UDim2.new(0, 45, 0, 23)

					local function v171()
						local v172 = math.max(45, TextLabel5.TextBounds.Y + 28)

						Frame11.Size = UDim2.new(1, 0, 0, v172)
					end

					TextLabel5:GetPropertyChangedSignal("Text"):Connect(v171)
					TextLabel5:GetPropertyChangedSignal("TextBounds"):Connect(v171)
					v171()
				end

				Frame12.Name = "SliderFrame"
				Frame12.Parent = Frame11
				Frame12.BorderSizePixel = 0
				Frame12.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
				Frame12.AnchorPoint = Vector2.new(0, 0.5)
				Frame12.Size = UDim2.new(0, 130, 0, 8)
				Frame12.Position = UDim2.new(1, -170, 0.5, 0)
				Frame12.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame12.BackgroundTransparency = 0.35
				UICorner9.Parent = Frame12
				UICorner9.CornerRadius = UDim.new(0, 15)
				UIStroke6.Parent = Frame12
				UIStroke6.Transparency = 0.68
				UIStroke6.Color = Color3.fromRGB(255, 255, 255)
				UIStroke6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				Frame13.Name = "SliderDraggable"
				Frame13.Parent = Frame12
				Frame13.BorderSizePixel = 0
				Frame13.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				Frame13.Size = UDim2.new(0, 50, 1, 0)
				Frame13.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame13.BackgroundTransparency = 0.65
				UICorner10.Parent = Frame13
				UICorner10.CornerRadius = UDim.new(0, 15)
				UIStroke7.Parent = Frame13
				UIStroke7.Transparency = 0.85
				UIStroke7.Color = Color3.fromRGB(255, 255, 255)
				UIStroke7.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				TextLabel6.Name = "SliderValue"
				TextLabel6.Parent = Frame11
				TextLabel6.AnchorPoint = Vector2.new(0, 0.5)
				TextLabel6.BackgroundColor3 = Color3.new(1, 1, 1)
				TextLabel6.BackgroundTransparency = 1
				TextLabel6.BorderColor3 = Color3.new(0, 0, 0)
				TextLabel6.BorderSizePixel = 0
				TextLabel6.Position = UDim2.new(1, -35, 0.5, -1)
				TextLabel6.Size = UDim2.new(0, 25, 0, 15)
				TextLabel6.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
				TextLabel6.Text = ""
				TextLabel6.TextColor3 = Color3.new(1, 1, 1)
				TextLabel6.TextScaled = true
				TextLabel6.TextSize = 11
				TextLabel6.TextWrapped = true
				UITextSizeConstraint.Parent = TextLabel6
				UITextSizeConstraint.MaxTextSize = 11

				local u173 = false

				local function v174(p28, p29)
					local v175 = math.floor(p28 / p29 + math.sign(p28) * 0.5) * p29

					if v175 < 0 then
						v175 += p29
					end

					return v175
				end

				t7.Set = function(p30, p31)
					local values = math.clamp(v174(p31, 1), v155.Min, v155.Max)

					t7.Values = values
					TextLabel6.Text = tostring(values)
					v155.Callback(t7.Values)
					TweenService:Create(Frame13, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {
						Size = UDim2.fromScale((values - t7.Min) / (t7.Max - t7.Min), 1)
					}):Play()
				end
				Frame12.InputBegan:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
						u173 = true
					end
				end)
				UserInputService.InputEnded:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
						u173 = false
					end
				end)
				UserInputService.InputChanged:Connect(function(input)
					if u173 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
						t7:Set(t7.Min + (t7.Max - t7.Min) * math.clamp((input.Position.X - Frame12.AbsolutePosition.X) / Frame12.AbsoluteSize.X, 0, 1))
					end
				end)
				t7:Set(v155.Default)

				return t7
			end

			t4.AddSlider = addSlider
			t4.AddTextbox = function(p32, p33)
				local v177 = v7({
					Title = "Textbox",
					PlaceHolder = "Enter here...",
					Default = "",
					Callback = function()
					end
				}, p33)

				v177.Desc = v177.Desc or v177.Description or ""

				local Frame11 = Instance.new("Frame")
				local ImageLabel7 = Instance.new("ImageLabel")
				local TextLabel4 = Instance.new("TextLabel")
				local TextLabel5 = Instance.new("TextLabel")
				local Frame12 = Instance.new("Frame")
				local UIStroke5 = Instance.new("UIStroke")
				local UICorner8 = Instance.new("UICorner")
				local TextBox = Instance.new("TextBox")
				local UIStroke6 = Instance.new("UIStroke")
				local UICorner9 = Instance.new("UICorner")

				Frame11.Name = "Textbox"
				Frame11.Parent = ScrollingFrame2
				Frame11.BorderSizePixel = 0
				Frame11.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
				Frame11.Size = UDim2.new(1, 0, 0, 52)
				Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame11.BackgroundTransparency = 0.34
				ImageLabel7.Name = "TexboxIcon"
				ImageLabel7.Parent = Frame11
				ImageLabel7.BorderSizePixel = 0
				ImageLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				ImageLabel7.AnchorPoint = Vector2.new(0, 0.5)
				ImageLabel7.Image = v67.Icon
				ImageLabel7.Size = UDim2.new(0, 20, 0, 20)
				ImageLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
				ImageLabel7.BackgroundTransparency = 1
				ImageLabel7.Position = UDim2.new(0, 12, 0.5, 0)
				TextLabel4.Name = "TextboxTItle"
				TextLabel4.Parent = Frame11
				TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
				TextLabel4.BorderSizePixel = 0
				TextLabel4.TextSize = 13
				TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
				TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.BackgroundTransparency = 1
				TextLabel4.Size = UDim2.new(0, 175, 0, 8)
				TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel4.Text = "Textbox"
				TextLabel4.Position = UDim2.new(0, 45, 0, 12)

				if #v177.Desc > 0 then
					TextLabel5.Name = "TextboxDesc"
					TextLabel5.Parent = Frame11
					TextLabel5.TextWrapped = true
					TextLabel5.BorderSizePixel = 0
					TextLabel5.TextSize = 12
					TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel5.TextTransparency = 0.5
					TextLabel5.TextYAlignment = Enum.TextYAlignment.Top
					TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
					TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel5.BackgroundTransparency = 1
					TextLabel5.Size = UDim2.new(0, 175, 1, -13)
					TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextLabel5.Text = v177.Desc
					TextLabel5.Position = UDim2.new(0, 45, 0, 23)

					local function v189()
						local v190 = math.max(45, TextLabel5.TextBounds.Y + 28)

						Frame11.Size = UDim2.new(1, 0, 0, v190)
					end

					TextLabel5:GetPropertyChangedSignal("Text"):Connect(v189)
					TextLabel5:GetPropertyChangedSignal("TextBounds"):Connect(v189)
					v189()
				end

				Frame12.Name = "TextboxFrame"
				Frame12.Parent = Frame11
				Frame12.BorderSizePixel = 0
				Frame12.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
				Frame12.AnchorPoint = Vector2.new(0, 0.5)
				Frame12.Size = UDim2.new(0, 120, 0, 25)
				Frame12.Position = UDim2.new(1, -130, 0.5, 0)
				Frame12.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame12.BackgroundTransparency = 0.9
				UIStroke5.Parent = Frame12
				UIStroke5.Transparency = 0.9
				UIStroke5.Color = Color3.fromRGB(255, 255, 255)
				UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				UICorner8.Parent = Frame12
				TextBox.Parent = Frame12
				TextBox.TextXAlignment = Enum.TextXAlignment.Left
				TextBox.PlaceholderColor3 = Color3.fromRGB(189, 189, 189)
				TextBox.BorderSizePixel = 0
				TextBox.TextSize = 12
				TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextBox.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
				TextBox.ClipsDescendants = true
				TextBox.PlaceholderText = v177.PlaceHolder
				TextBox.Size = UDim2.new(1, -10, 1, 0)
				TextBox.Position = UDim2.new(0, 10, 0, 0)
				TextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextBox.Text = v177.Default
				TextBox.BackgroundTransparency = 1
				UIStroke6.Parent = Frame11
				UIStroke6.Transparency = 0.68
				UIStroke6.Color = Color3.fromRGB(255, 255, 255)
				UIStroke6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				UICorner9.Parent = Frame11
				UICorner9.CornerRadius = UDim.new(0, 15)

				local function set(p34, p35)
					TextBox.Text = p35
					v177.Callback(TextBox.Text)
				end

				local t8 = {
					Set = set
				}

				TextBox.FocusLost:Connect(function()
					t8:Set(TextBox.Text)
				end)

				return t8
			end
			t4.AddParagraph = function(p36, p37)
				local v192 = v7({
					Title = "Paragraph",
					Content = ""
				}, p37)
				local Frame11 = Instance.new("Frame")
				local ImageLabel7 = Instance.new("ImageLabel")
				local TextLabel4 = Instance.new("TextLabel")
				local TextLabel5 = Instance.new("TextLabel")
				local UIStroke5 = Instance.new("UIStroke")
				local UICorner8 = Instance.new("UICorner")

				Frame11.Name = "Paragraph"
				Frame11.Parent = ScrollingFrame2
				Frame11.BorderSizePixel = 0
				Frame11.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
				Frame11.Size = UDim2.new(1, 0, 0, 52)
				Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame11.BackgroundTransparency = 0.34
				ImageLabel7.Name = "ParagraphIcon"
				ImageLabel7.Parent = Frame11
				ImageLabel7.BorderSizePixel = 0
				ImageLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				ImageLabel7.AnchorPoint = Vector2.new(0, 0.5)
				ImageLabel7.Image = v67.Icon
				ImageLabel7.Size = UDim2.new(0, 20, 0, 20)
				ImageLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
				ImageLabel7.BackgroundTransparency = 1
				ImageLabel7.Position = UDim2.new(0, 12, 0.5, 0)
				TextLabel4.Name = "ParagraphTitle"
				TextLabel4.Parent = Frame11
				TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
				TextLabel4.BorderSizePixel = 0
				TextLabel4.TextSize = 13
				TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
				TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.BackgroundTransparency = 1
				TextLabel4.Size = UDim2.new(1, -65, 0, 8)
				TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel4.Text = v192.Title
				TextLabel4.Position = UDim2.new(0, 45, 0, 12)

				if #v192.Content > 0 then
					TextLabel5.Name = "ParagraphDesc"
					TextLabel5.Parent = Frame11
					TextLabel5.TextWrapped = true
					TextLabel5.BorderSizePixel = 0
					TextLabel5.TextSize = 12
					TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel5.TextTransparency = 0.5
					TextLabel5.TextYAlignment = Enum.TextYAlignment.Top
					TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
					TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextLabel5.BackgroundTransparency = 1
					TextLabel5.Size = UDim2.new(1, -65, 1, -13)
					TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
					TextLabel5.Text = v192.Content
					TextLabel5.Position = UDim2.new(0, 45, 0, 23)

					local function v200()
						local v201 = math.max(45, TextLabel5.TextBounds.Y + 28)

						Frame11.Size = UDim2.new(1, 0, 0, v201)
					end

					TextLabel5:GetPropertyChangedSignal("Text"):Connect(v200)
					TextLabel5:GetPropertyChangedSignal("TextBounds"):Connect(v200)
					v200()
				end

				UIStroke5.Parent = Frame11
				UIStroke5.Transparency = 0.68
				UIStroke5.Color = Color3.fromRGB(255, 255, 255)
				UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				UICorner8.Parent = Frame11
				UICorner8.CornerRadius = UDim.new(0, 15)

				local t9 = {
					SetTitle = function(p38, p39)
						TextLabel4.Text = p39
					end,
					SetDesc = function(p40, p41)
						if #v192.Desc ~= 0 then
							TextLabel5.Text = p41

							return
						end

						warn("⚠ Paragraph didnt have content")
					end
				}

				return t9
			end
			t4.AddLabel = function(p42, p43)
				local v202 = v7({
					Title = "Label"
				}, p43)
				local Frame11 = Instance.new("Frame")
				local ImageLabel7 = Instance.new("ImageLabel")
				local TextLabel4 = Instance.new("TextLabel")
				local UIStroke5 = Instance.new("UIStroke")
				local UICorner8 = Instance.new("UICorner")

				Instance.new("UIStroke")
				Frame11.Name = "Label"
				Frame11.Parent = ScrollingFrame2
				Frame11.BorderSizePixel = 0
				Frame11.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
				Frame11.Size = UDim2.new(1, 0, 0, 35)
				Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Frame11.BackgroundTransparency = 0.34
				ImageLabel7.Name = "LabelIcon"
				ImageLabel7.Parent = Frame11
				ImageLabel7.BorderSizePixel = 0
				ImageLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				ImageLabel7.AnchorPoint = Vector2.new(0, 0.5)
				ImageLabel7.Image = v67.Icon
				ImageLabel7.Size = UDim2.new(0, 20, 0, 20)
				ImageLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
				ImageLabel7.BackgroundTransparency = 1
				ImageLabel7.Position = UDim2.new(0, 12, 0.5, 0)
				TextLabel4.Name = "LabelTitle"
				TextLabel4.Parent = Frame11
				TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
				TextLabel4.BorderSizePixel = 0
				TextLabel4.TextSize = 13
				TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
				TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel4.BackgroundTransparency = 1
				TextLabel4.Size = UDim2.new(1, -65, 0, 8)
				TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel4.Text = v202.Title
				TextLabel4.Position = UDim2.new(0, 45, 0, 12)
				UIStroke5.Parent = Frame11
				UIStroke5.Transparency = 0.68
				UIStroke5.Color = Color3.fromRGB(255, 255, 255)
				UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				UICorner8.Parent = Frame11
				UICorner8.CornerRadius = UDim.new(0, 15)

				local t10 = {
					SetTitle = function(p44, p45)
						TextLabel4.Text = p45
					end
				}

				return t10
			end

			return t4
		end

		return t3
	end
}

return t1
