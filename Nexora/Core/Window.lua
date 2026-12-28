-- Window creation and rendering for Nexora UI V2.
return function(ctx)
    local Badge = ctx.Badge
    local BrandIcon = ctx.BrandIcon
    local Checkbox = ctx.Checkbox
    local Corner = ctx.Corner
    local DEFAULT_LOGO = ctx.DEFAULT_LOGO
    local Elements = ctx.Elements
    local GetGlass = ctx.GetGlass
    local GlassLayer = ctx.GlassLayer
    local Icon = ctx.Icon
    local IconAssets = ctx.IconAssets
    local List = ctx.List
    local New = ctx.New
    local Nexora = ctx.Nexora
    local Pad = ctx.Pad
    local Players = ctx.Players
    local RunService = ctx.RunService
    local Scroller = ctx.Scroller
    local SetGlass = ctx.SetGlass
    local SetTheme = ctx.SetTheme
    local Stroke = ctx.Stroke
    local Switch = ctx.Switch
    local T = ctx.T
    local TC = ctx.TC
    local TS = ctx.TS
    local Text = ctx.Text
    local ThemeOrder = ctx.ThemeOrder
    local Themes = ctx.Themes
    local Tween = ctx.Tween
    local UIS = ctx.UIS
    local _AddPaint = ctx._AddPaint
    local _Prune = ctx._Prune
    local _toggleDrop = ctx._toggleDrop
    local artwork = ctx.artwork
    local attachBadge = ctx.attachBadge
    local attachTip = ctx.attachTip
    local cacheHttpImage = ctx.cacheHttpImage
    local connect = ctx.connect
    local fs = ctx.fs
    local gallery = ctx.gallery
    local glassOn = ctx.glassOn
    local homePage = ctx.homePage
    local imageSrc = ctx.imageSrc
    local isMove = ctx.isMove
    local isPress = ctx.isPress
    local pictures = ctx.pictures
    local resolveIcon = ctx.resolveIcon
    local resolveImage = ctx.resolveImage
    local runLoading = ctx.runLoading
    local safe = ctx.safe
    local setupTooltip = ctx.setupTooltip
    local textWidth = ctx.textWidth
    local updateBlur = ctx.updateBlur

function Nexora:CreateWindow(o)
	o=o or {}
	local normalDisplayOrder=o.DisplayOrder or 2147483647
	-- Accept the most-used Obsidian/Linoria window options without changing
	-- Nexora's native configuration format.
	o.SubTitle=o.SubTitle or o.Footer
	o.ToggleKey=o.ToggleKey or o.ToggleKeybind
	if typeof(o.Size)=="UDim2" then
		o.Size=Vector2.new(o.Size.X.Offset,o.Size.Y.Offset)
	end
	if o.AlwaysOnTop then o.DisplayOrder=2147483647 end
	self:_OpenConfigs(o.ConfigKey)
	if o.ToggleKey then self.ToggleKeys={ o.ToggleKey } end
	if o.ToggleKeys then self.ToggleKeys=o.ToggleKeys end
	if type(o.Themes) == "table" then self:AddThemes(o.Themes) end
	if o.Theme then
		self._wantTheme=o.Theme
		self:SetTheme(o.Theme)
	end
	if o.Glass ~= nil then self:SetGlass(o.Glass) end

	local parent=Players.LocalPlayer:WaitForChild("PlayerGui")
	local gui=New("ScreenGui",{
		Name="Nexora",ResetOnSpawn=false,DisplayOrder=o.DisplayOrder or 2147483647,
		ZIndexBehavior=Enum.ZIndexBehavior.Sibling,IgnoreGuiInset=true,
	})

	gui.Parent=parent
	self.Gui=gui
	gui.Destroying:Connect(function() if not self._dead then self:Destroy() end end)
	task.spawn(function()
		while gui.Parent do
			task.wait(6)
			pcall(Nexora._Prune,Nexora)
		end
	end)
	setupTooltip(gui)

	local size=o.Size or Vector2.new(900,632)
	local tabW=o.TabWidth or 192
	local fullW,miniW=tabW,o.CollapsedWidth or 60
	local collapsed=false
	local collapseHooks={}
	local setCollapsed
	local main=New("Frame",{
		Size=UDim2.fromOffset(size.X,size.Y),Position=UDim2.new(0.5,-size.X / 2,0.5,-size.Y / 2),
		BackgroundColor3="$Window",ClipsDescendants=false,Parent=gui,
	},{ Corner(10),Stroke("Border",0.1) })
	local scale=New("UIScale",{ Parent=main })
	local function maxFit()
		local vp=gui.AbsoluteSize
		if vp.X <= 0 or vp.Y <= 0 then
			local cam=workspace.CurrentCamera
			vp=cam and cam.ViewportSize or Vector2.new(1280,720)
		end
		return Vector2.new(math.clamp(vp.X - 24,300,math.max(300,size.X)),math.clamp(vp.Y - 24,240,math.max(240,size.Y)))
	end
	if not game:IsLoaded() then game.Loaded:Wait() end
	local startFit=maxFit()
	main.Size=UDim2.fromOffset(startFit.X,startFit.Y)
	main.AnchorPoint=Vector2.new(.5,.5)
	main.Position=UDim2.fromScale(.5,.5)
	local manualSize=false
	local function bound(pos)
		if not o.KeepOnScreen then return pos end
		local cap=(gui.AbsoluteSize-Vector2.new(main.Size.X.Offset,main.Size.Y.Offset))/2
		local dx,dy=math.max(0,cap.X),math.max(0,cap.Y)
		return UDim2.new(.5,math.clamp(pos.X.Offset,-dx,dx),.5,math.clamp(pos.Y.Offset,-dy,dy))
	end
	local function fit()
		if not gui.Parent then return end
		local m=maxFit()
		local cur=main.Size
		if manualSize then
			main.Size=UDim2.fromOffset(math.min(cur.X.Offset,m.X),math.min(cur.Y.Offset,m.Y))
		else
			main.Size=UDim2.fromOffset(m.X,m.Y)
		end
		main.Position=bound(main.Position)
		if setCollapsed and o.Collapsible~=false then
			setCollapsed(o.Collapsed==true or main.Size.X.Offset<755,true)
		end
	end
	connect(gui:GetPropertyChangedSignal("AbsoluteSize"),fit)
	local function snapMain()
		if scale.Scale ~= 1 then return end
		local a=main.AbsolutePosition
		local dx,dy=math.floor(a.X + 0.5) - a.X,math.floor(a.Y + 0.5) - a.Y
		if math.abs(dx) < 0.01 and math.abs(dy) < 0.01 then return end
		local p=main.Position
		main.Position=UDim2.new(p.X.Scale,p.X.Offset + dx,p.Y.Scale,p.Y.Offset + dy)
	end

	local sidebar=New("Frame",{
		Size=UDim2.new(0,tabW,1,0),BackgroundColor3="$Side",GlassKey="Hide",BorderSizePixel=0,Parent=main,
	},{ Corner(10) })
	GlassLayer(sidebar,"Side",{
		{ AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,0),Size=UDim2.new(0,12,1,0) },

	})
	New("Frame",{
		AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,0),Size=UDim2.new(0,12,1,0),
		BackgroundColor3="$Side",GlassKey="Hide",BorderSizePixel=0,Parent=sidebar,
	})

	New("Frame",{
		AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,0),Size=UDim2.new(0,1,1,0),
		BackgroundColor3="$Border",BorderSizePixel=0,Parent=sidebar,
	})
	local logoClip=New("Frame",{
		Size=UDim2.new(1,0,0,64),BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true,Parent=sidebar,
	})
	local logo=New("Frame",{
		Size=UDim2.new(1,12,1,0),BackgroundColor3="$Accent",BorderSizePixel=0,Parent=logoClip,
	},{
		Corner(8),
		New("UIGradient",{
			Rotation=90,
			Transparency=NumberSequence.new({ NumberSequenceKeypoint.new(0,0.95),NumberSequenceKeypoint.new(1,1) }),
		}),
	})
	local logoText=Text(logoClip,TC(o.Title or o.Name or "Nexora"),{
		Position=UDim2.fromOffset(18,0),Size=UDim2.new(1,-18,1,0),Font=o.LogoFont or T.FontBold,
		TextSize=22,TextColor3="$Text",
	})
	local logoFull=TC(o.Title or o.Name or "Nexora")
	local mark=o.Logo or DEFAULT_LOGO
	local brand=BrandIcon(logoClip,mark,46,{
		Name="Brand",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(31,32),ScaleType=Enum.ScaleType.Fit,
	})
	local function applyLogo()
		brand.Position=collapsed and UDim2.fromScale(.5,.5) or UDim2.fromOffset(31,32)
		brand.Size=collapsed and UDim2.fromOffset(48,48) or UDim2.fromOffset(46,46)
		logoText.Visible=not collapsed
	end

	local profileH=o.Profile ~= false and 74 or 0
	local profileInfo
	local side=New("ScrollingFrame",{
		Position=UDim2.fromOffset(0,64),Size=UDim2.new(1,0,1,-(64 + profileH)),BackgroundTransparency=1,BorderSizePixel=0,
		ScrollBarThickness=0,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),Parent=sidebar,
	},{ List(4),Pad(12,6,12,12) })
	if profileH > 0 then
		local lp=Players.LocalPlayer
		local pf=New("Frame",{
			AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,profileH),
			BackgroundTransparency=1,Parent=sidebar,
		})
		New("Frame",{
			Position=UDim2.fromOffset(12,0),Size=UDim2.new(1,-24,0,1),BackgroundColor3="$Border",
			BackgroundTransparency=0.3,BorderSizePixel=0,Parent=pf,
		})
		local av=New("ImageLabel",{
			AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,16,0.5,0),Size=UDim2.fromOffset(36,36),
			BackgroundColor3="$Element",Image="",Parent=pf,
		},{ Corner(16),Stroke("Border",0.3) })
		if lp then av.Image="rbxthumb://type=AvatarHeadShot&id=" .. lp.UserId .. "&w=150&h=150" end
		profileInfo=New("Frame",{
			Position=UDim2.fromOffset(62,0),Size=UDim2.new(1,-62,1,0),BackgroundTransparency=1,
			ClipsDescendants=true,Parent=pf,
		})
		local nameL=Text(profileInfo,lp and lp.DisplayName or "Player",{
			Position=UDim2.fromOffset(0,18),Size=UDim2.new(1,0,0,18),Font=T.FontBold,TextSize=13,
			TextTruncate=Enum.TextTruncate.AtEnd,
		})
		local handleL=Text(profileInfo,"@" .. (lp and lp.Name or "player"),{
			Position=UDim2.fromOffset(0,39),Size=UDim2.new(1,0,0,16),TextSize=11,TextColor3="$Sub",
			TextTruncate=Enum.TextTruncate.AtEnd,
		})
		attachTip(nameL,lp and lp.DisplayName or "Player",true)
		attachTip(handleL,"@" .. (lp and lp.Name or "player"),true)
	end

	local header=New("Frame",{
		Position=UDim2.fromOffset(tabW + 1,0),Size=UDim2.new(1,-(tabW + 1),0,60),
		BackgroundColor3="$Side",GlassKey="Hide",BorderSizePixel=0,Parent=main,
	},{ Corner(8) })
	GlassLayer(header,"Side",{
		{ Size=UDim2.new(0,12,1,0) },
		{ AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,12) },
	})
	New("Frame",{
		Size=UDim2.new(0,12,1,0),BackgroundColor3="$Side",GlassKey="Hide",BorderSizePixel=0,Parent=header,
	})
	New("Frame",{
		AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,12),
		BackgroundColor3="$Side",GlassKey="Hide",BorderSizePixel=0,Parent=header,
	})
	New("Frame",{
		AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,1),
		BackgroundColor3="$Border",BorderSizePixel=0,Parent=header,
	})
	local searchW=o.Search ~= false and (o.SearchWidth or 211) or 0
	local headerTitle=Text(header,"",{
		Position=UDim2.fromOffset(69,0),Size=UDim2.new(1,-(195+searchW),1,0),TextColor3="$Text",TextSize=16,Font=T.FontBold,
		RichText=true,TextTruncate=Enum.TextTruncate.AtEnd,
	})
	if o.Collapsible ~= false then
		New("Frame",{Position=UDim2.fromOffset(53,20),Size=UDim2.fromOffset(1,20),BackgroundColor3="$Border",BorderSizePixel=0,Parent=header})
		local cbtn=New("TextButton",{
			AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,14,0.5,0),Size=UDim2.fromOffset(28,28),
			BackgroundColor3="$Hover",BackgroundTransparency=1,Text="",AutoButtonColor=false,Parent=header,
		},{ Corner(6) })
		local cname
		for _,n in ipairs({ "panel-left","sidebar","menu","align-justify" }) do
			if IconAssets["lucide-" .. n] or IconAssets[n] then
				cname=n
				break
			end
		end
		local cic
		if cname then
			cic=Icon(cbtn,cname,16,"Sub",{ AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5) })
		else
			cic=Text(cbtn,"=",{
				Size=UDim2.fromScale(1,1),TextXAlignment=Enum.TextXAlignment.Center,Font=T.FontBold,
				TextSize=18,TextColor3="$Sub",
			})
		end
		local prop=cic:IsA("ImageLabel") and "ImageColor3" or "TextColor3"
		cbtn.MouseEnter:Connect(function() Tween(cbtn,{ BackgroundTransparency=0 }) Tween(cic,{ [prop]=T.Text }) end)
		cbtn.MouseLeave:Connect(function() Tween(cbtn,{ BackgroundTransparency=1 }) Tween(cic,{ [prop]=T.Sub }) end)
		cbtn.MouseButton1Click:Connect(function() setCollapsed(not collapsed) end)
		table.insert(Nexora._tips,{ label=cbtn,text="Collapse Sidebar",cut=true })
	end

	local content=New("Frame",{
		Position=UDim2.fromOffset(tabW + 1,60),Size=UDim2.new(1,-(tabW + 1),1,-92),
		BackgroundColor3="$Panel",BorderSizePixel=0,ClipsDescendants=true,Parent=main,
	})

	local paper=New("ImageLabel",{Name="Wallpaper",Size=UDim2.fromScale(1,1),ScaleType=Enum.ScaleType.Crop,BackgroundTransparency=1,Parent=content})
	local starsOn=o.Stars==true
	local starLayer=New("Frame",{
		Name="Stars",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,
		ClipsDescendants=true,Active=false,Visible=starsOn,Parent=content,
	})
	local stars={}
	for i=1,math.max(1,math.floor(o.StarCount or 3)) do
		local f=New("Frame",{
			AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(80,2),BackgroundColor3=o.StarColor or "$Accent",
			BorderSizePixel=0,BackgroundTransparency=1,Visible=false,Parent=starLayer,
		},{
			Corner(1),
			New("UIGradient",{
				Transparency=NumberSequence.new({ NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0) }),
			}),
		})
		stars[i]={ frame=f,wait=2 + math.random() * 4 + i,active=false }
	end

	local function spawnStar(st)
		local sc=scale.Scale
		local w,h=content.AbsoluteSize.X / sc,content.AbsoluteSize.Y / sc
		if w < 10 or h < 10 then
			st.wait=0.5
			return
		end
		local ang=math.rad(math.random(22,52))
		local len=math.random(70,130)
		local x,y
		if math.random() < 0.7 then
			x,y=math.random() * w * 1.1 - w * 0.1,-len * 0.5
		else
			x,y=-len * 0.5,math.random() * h * 0.6
		end
		st.dx,st.dy=math.cos(ang),math.sin(ang)
		st.x,st.y,st.dist,st.speed=x,y,0,math.random(420,700)
		st.total=math.min((w + len - x) / st.dx,(h + len - y) / st.dy)
		st.frame.Size=UDim2.fromOffset(len,2)
		st.frame.Rotation=math.deg(ang)
		st.frame.BackgroundTransparency=1
		st.frame.Position=UDim2.fromOffset(x,y)
		st.frame.Visible=true
		st.active=true
	end

	connect(RunService.RenderStepped,function(dt)
		if not starsOn or Nexora.ReducedMotion or not main.Visible then return end
		dt=math.min(dt,0.05)
		for _,st in ipairs(stars) do
			if st.active then
				st.dist=st.dist + st.speed * dt
				local p=st.dist / st.total
				if p >= 1 then
					st.active=false
					st.frame.Visible=false
					st.wait=4 + math.random() * 7
				else
					st.frame.Position=UDim2.fromOffset(st.x + st.dx * st.dist,st.y + st.dy * st.dist)
					st.frame.BackgroundTransparency=1 - math.min(1,p * 8,(1 - p) * 5) * 0.9
				end
			else
				st.wait=st.wait - dt
				if st.wait <= 0 then spawnStar(st) end
			end
		end
	end)

	local footer=New("Frame",{Name="Status",AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,tabW,1,0),
		Size=UDim2.new(1,-tabW,0,32),BackgroundColor3="$Side",Parent=main},{Corner(8)})
	New("Frame",{Size=UDim2.new(1,0,0,12),BackgroundColor3="$Side",BorderSizePixel=0,Parent=footer})
	New("Frame",{Size=UDim2.new(1,0,0,1),BackgroundColor3="$Border",BorderSizePixel=0,Parent=footer})
	New("Frame",{Position=UDim2.fromOffset(18,13),Size=UDim2.fromOffset(6,6),BackgroundColor3=Color3.fromRGB(99,230,191),Parent=footer},{Corner(3)})
	local status=Text(footer,o.Status or "Ready",{Position=UDim2.fromOffset(32,0),Size=UDim2.new(1,-206,1,0),TextColor3="$Sub",TextTruncate=Enum.TextTruncate.AtEnd,TextSize=11})
	local hintKey=Icon(footer,"keyboard",16,"Sub",{Position=UDim2.new(1,-162,0,8)})
	local subtitle=Text(footer,o.SubTitle or (UIS.TouchEnabled and "Tap − to hide" or "Insert to minimize"),{Position=UDim2.new(1,-139,0,0),Size=UDim2.new(0,116,1,0),TextSize=11,TextColor3="$Sub",TextTruncate=Enum.TextTruncate.AtEnd})
	footer:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		local wide=footer.AbsoluteSize.X>340
		hintKey.Visible=wide
		subtitle.Visible=wide
		status.Size=UDim2.new(1,wide and -206 or -54,1,0)
	end)

	local back=New("TextButton",{Text="",Active=true,Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(),BackgroundTransparency=.46,ZIndex=17,Visible=false,Parent=main},{Corner(9)})
	back.Activated:Connect(function() setCollapsed(true) end)
	setCollapsed=function(v,instant)
		collapsed=v and true or false
		local drawer=main.Size.X.Offset<510
		local w=(collapsed or drawer) and miniW or fullW
		sidebar.ZIndex=drawer and 18 or 1
		back.Visible=drawer and not collapsed
		local t=instant and 0 or 0.2
		Tween(sidebar,{ Size=UDim2.new(0,collapsed and miniW or fullW,1,0) },t)
		Tween(footer,{Position=UDim2.new(0,w,1,0),Size=UDim2.new(1,-w,0,32)},t)
		Tween(header,{ Position=UDim2.fromOffset(w + 1,0),Size=UDim2.new(1,-(w + 1),0,60) },t)
		Tween(content,{ Position=UDim2.fromOffset(w + 1,60),Size=UDim2.new(1,-(w + 1),1,-92) },t)
		if collapsed then
			logoText.Text=logoFull:match("^" .. utf8.charpattern) or "N"
			logoText.TextXAlignment=Enum.TextXAlignment.Center
			logoText.Position=UDim2.fromOffset(0,0)
			logoText.Size=UDim2.fromScale(1,1)
		else
			logoText.Text=logoFull
			logoText.TextXAlignment=Enum.TextXAlignment.Left
			logoText.Position=UDim2.fromOffset(60,0)
			logoText.Size=UDim2.new(1,-62,1,0)
		end
		applyLogo()
		if profileInfo then profileInfo.Visible=not collapsed end
		for _,fn in ipairs(collapseHooks) do fn(collapsed) end
	end
	setCollapsed(o.Collapsed == true or startFit.X<755,true)
	task.defer(fit)

	if o.Resizable ~= false then
		local baseMin=o.MinSize or Vector2.new(math.max(520,math.floor(size.X * 0.72)),math.max(340,math.floor(size.Y * 0.72)))
		local grip=New("TextButton",{
			AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-3,1,-3),Size=UDim2.fromOffset(18,18),
			BackgroundTransparency=1,Text="",AutoButtonColor=false,ZIndex=25,Parent=main,
		})
		local dots={}
		for _,p in ipairs({ { 12,4 },{ 8,8 },{ 12,8 },{ 4,12 },{ 8,12 },{ 12,12 } }) do
			table.insert(dots,New("Frame",{
				Position=UDim2.fromOffset(p[1],p[2]),Size=UDim2.fromOffset(2,2),BackgroundColor3="$Sub",
				BorderSizePixel=0,ZIndex=26,Parent=grip,
			},{ Corner(1) }))
		end
		local resizing,startMouse,startSize,startPos=false,Vector2.zero,size,main.Position
		local function dotsColor(c) for _,d in ipairs(dots) do Tween(d,{ BackgroundColor3=c }) end end
		grip.MouseEnter:Connect(function() dotsColor(T.Accent) end)
		grip.MouseLeave:Connect(function() if not resizing then dotsColor(T.Sub) end end)
		grip.InputBegan:Connect(function(i)
			if isPress(i) then
				manualSize=true
				resizing=true
				startPos=main.Position
				startMouse=Vector2.new(i.Position.X,i.Position.Y)
				startSize=Vector2.new(main.Size.X.Offset,main.Size.Y.Offset)
			end
		end)
		connect(UIS.InputChanged,function(i)
			if resizing and isMove(i) then
				local d=(Vector2.new(i.Position.X,i.Position.Y) - startMouse) / scale.Scale
				local maxSize=maxFit()
				local minSize=Vector2.new(math.min(baseMin.X,maxSize.X),math.min(baseMin.Y,maxSize.Y))
				main.Size=UDim2.fromOffset(
					math.clamp(startSize.X + d.X,minSize.X,maxSize.X),
					math.clamp(startSize.Y + d.Y,minSize.Y,maxSize.Y)
				)
				main.Position=startPos+UDim2.fromOffset((main.Size.X.Offset-startSize.X)/2,(main.Size.Y.Offset-startSize.Y)/2)
			end
		end)
		connect(UIS.InputEnded,function(i)
			if resizing and isPress(i) then
				resizing=false
				main.Position=bound(main.Position)
				dotsColor(T.Sub)
			end
		end)
	end

	local dragging,dragStart,startPos
	local reset=New("TextButton",{
		Name="Recenter",Text="Recenter",TextSize=13,Font=T.FontBold,TextColor3="$OnAccent",
		BackgroundColor3="$Accent",Size=UDim2.fromOffset(116,40),Position=UDim2.new(.5,-58,1,-64),
		ZIndex=110,Visible=false,Parent=gui,
	},{Corner(12),Stroke("Border",.2)})
	local function checkEdges()
		local p=main.AbsolutePosition-gui.AbsolutePosition
		local w=main.AbsoluteSize.X
		local v=gui.AbsoluteSize
		reset.Visible=main.Visible and not dragging and not o.KeepOnScreen and
			(p.Y<0 or p.Y>v.Y-42 or p.X+w<math.min(w,300) or p.X>v.X-120)
	end
	local function center()
		dragging=nil
		main.Position=UDim2.fromScale(.5,.5)
		reset.Visible=false
	end
	reset.Activated:Connect(center)
	main:GetPropertyChangedSignal("Visible"):Connect(checkEdges)
	gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() task.defer(checkEdges) end)
	local function dragZone(frame)
		frame.InputBegan:Connect(function(i)
			if isPress(i) and scale.Scale==1 and not dragging then
				dragging,dragStart,startPos=i,i.Position,main.Position
				reset.Visible=false
			end
		end)
	end
	dragZone(header)
	dragZone(logo)
	connect(UIS.InputChanged,function(i)
		if dragging and isMove(i) then
			local d=(i.Position - dragStart) / scale.Scale
			main.Position=bound(UDim2.new(.5,startPos.X.Offset + d.X,.5,startPos.Y.Offset+d.Y))
		end
	end)
	connect(UIS.InputEnded,function(i)
		if dragging and (dragging==i or i.UserInputType==Enum.UserInputType.MouseButton1) then
			dragging=nil
			snapMain()
			checkEdges()
		end
	end)

	local win={ Tabs={},Visible=true,Gui=gui }
	function win:Center() center() end
	function win:SetStatus(value) status.Text=tostring(value) end
	function win:GetStatus() return status.Text end
	function win:SetFooter(value) self:SetStatus(value) end
	function win:ChangeTitle(value) headerTitle.Text=TC(value) end
	function win:SetBackgroundImage(value) self:SetBackground(value) end
	function win:SetAlwaysOnTop(value)
		self.Gui.DisplayOrder=value and 2147483647 or normalDisplayOrder
	end
	function win:ShowTabInfo(name,description)
		self:SetStatus(tostring(name or "") .. (description and ("  /  " .. tostring(description)) or ""))
	end
	function win:HideTabInfo() self:SetStatus(o.Status or "Ready") end
	win._main,win._scale=main,scale
	local opacity=math.clamp(o.BackgroundOpacity or .48,0,1)
	local override=o.Background
	local wallVersion=0
	function win:_wall(name)
		local pic=artwork[name]
		wallVersion += 1
		local request=wallVersion
		local source=override and imageSrc(override) or nil
		paper.ImageRectOffset=not override and pic and pic.Offset or Vector2.zero
		paper.ImageRectSize=not override and pic and pic.Size or Vector2.zero
		paper.ImageTransparency=1-opacity
		if source and source:match("^https?://") then
			paper.Image=""
			task.spawn(function()
				local cached=cacheHttpImage(source)
				if request ~= wallVersion or not paper.Parent then return end
				paper.Image=cached or source
				if not cached then warn("[Nexora] Background image could not be cached: " .. source) end
			end)
		elseif source then
			paper.Image=resolveImage(source) or ""
		else
			paper.Image=pic and pic.Image or ""
		end
		if self._gallery then self._gallery:Set(pic and name or nil,true) end
		if o.ThemeStatus then self:SetStatus(name) end
	end
	function win:SetBackground(image)
		override=image
		self:_wall(Nexora.ThemeName)
	end
	function win:SetBackgroundOpacity(n)
		opacity=math.clamp(n,0,1)
		paper.ImageTransparency=1-opacity
	end
	win:_wall(self.ThemeName)
	table.insert(self.Windows,win)
	main.Visible=false
	win.Visible=false
	win._intro=true

	local function control(iconName,x,cb)
		local b=New("TextButton",{
			AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,x,0.5,0),Size=UDim2.fromOffset(28,28),
			BackgroundColor3="$Hover",BackgroundTransparency=1,Text="",AutoButtonColor=false,Parent=header,
		},{ Corner(6) })
		local ic=Icon(b,iconName,16,"Sub",{ AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5) })
		b.MouseEnter:Connect(function() Tween(b,{ BackgroundTransparency=0 }) Tween(ic,{ ImageColor3=T.Text }) end)
		b.MouseLeave:Connect(function() Tween(b,{ BackgroundTransparency=1 }) Tween(ic,{ ImageColor3=T.Sub }) end)
		b.MouseButton1Click:Connect(cb)
	end
	local pickerOverlay
	local function closePicker()
		local ov=pickerOverlay
		if not ov then return end
		pickerOverlay=nil
		Nexora._glassPaint=nil
		local pop=ov:FindFirstChild("Popup")
		local sc=pop and pop:FindFirstChildOfClass("UIScale")
		if sc then Tween(sc,{ Scale=0.9 },0.1) end
		task.delay(0.1,function() ov:Destroy() end)
	end

	local function openPicker()
		if pickerOverlay then
			closePicker()
			return
		end
		local ov=New("TextButton",{
			Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",AutoButtonColor=false,ZIndex=30,Parent=main,
		})
		pickerOverlay=ov
		ov.MouseButton1Click:Connect(closePicker)
		local pop=New("Frame",{
			Name="Popup",AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-14,0,58),Size=UDim2.fromOffset(math.min(350,main.Size.X.Offset-28),0),
			AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3="$Card",GlassKey="Popup",ZIndex=31,Parent=ov,
		},{ Corner(8),Stroke("Border",0),Pad(6,6,6,6),List(2) })
		local factor=math.clamp((main.Size.Y.Offset-68)/399,.42,1)
		local sc=New("UIScale",{Scale=factor*.93,Parent=pop})
		Tween(sc,{Scale=factor},.14)
		local title=Text(pop,"Theme",{ Size=UDim2.new(1,0,0,24),Font=T.FontBold,TextSize=12,TextColor3="$Sub",ZIndex=32 })
		Pad(8,0,0,0).Parent=title
		local grid=New("Frame",{
			Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=1,ZIndex=32,Parent=pop,
		},{
			New("UIGridLayout",{ CellSize=UDim2.new(0.5,-2,0,34),CellPadding=UDim2.fromOffset(4,4),SortOrder=Enum.SortOrder.LayoutOrder }),
		})
		local slot=0
		for _,name in ipairs(ThemeOrder) do
			local th=Themes[name]
			if th then
				local active=Nexora.ThemeName == name
				slot=slot + 1
				local item=New("TextButton",{
					BackgroundColor3="$Hover",BackgroundTransparency=active and 0.35 or 1,
					AutoButtonColor=false,Text="",ZIndex=32,LayoutOrder=slot,Parent=grid,
				},{ Corner(6) })
				local chips=New("Frame",{
					AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,10,0.5,0),Size=UDim2.fromOffset(36,16),
					BackgroundTransparency=1,ZIndex=33,Parent=item,
				},{
					New("UIListLayout",{ FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,2),SortOrder=Enum.SortOrder.LayoutOrder }),
				})
				for _,c in ipairs({ th.Window,th.Hover,th.Accent }) do
					New("Frame",{
						Size=UDim2.fromOffset(10,16),BackgroundColor3=c,BorderSizePixel=0,ZIndex=33,Parent=chips,
					},{ Corner(3),New("UIStroke",{ Color=th.Border,Thickness=1 }) })
				end
				Text(item,name,{ Position=UDim2.fromOffset(58,0),Size=UDim2.new(1,-86,1,0),ZIndex=33 })
				if active then
					Icon(item,"check",14,"Accent",{ AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),ZIndex=33 })
				end
				item.MouseEnter:Connect(function() if not active then Tween(item,{ BackgroundTransparency=0.6 }) end end)
				item.MouseLeave:Connect(function() if not active then Tween(item,{ BackgroundTransparency=1 }) end end)
				item.MouseButton1Click:Connect(function()
					Nexora:SetTheme(name)
					closePicker()
				end)
			end
		end

		Nexora:_CustomPanel(ov,closePicker,{})

		local glassRow=New("TextButton",{
			Size=UDim2.new(1,0,0,34),BackgroundColor3="$Hover",BackgroundTransparency=0.6,
			AutoButtonColor=false,Text="",ZIndex=32,LayoutOrder=2,Parent=pop,
		},{ Corner(6) })
		Icon(glassRow,"layers",14,"Accent",{ AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,12,0.5,0),ZIndex=33 })
		Text(glassRow,"Glass",{ Position=UDim2.fromOffset(36,0),Size=UDim2.new(1,-90,1,0),ZIndex=33 })
		local gTrack=New("Frame",{
			AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),Size=UDim2.fromOffset(34,18),
			BackgroundColor3=glassOn and T.Accent or T.Off,BorderSizePixel=0,ZIndex=33,Parent=glassRow,
		},{ Corner(9) })
		local gKnob=New("Frame",{
			AnchorPoint=Vector2.new(0,0.5),Position=glassOn and UDim2.new(1,-16,0.5,0) or UDim2.new(0,2,0.5,0),
			Size=UDim2.fromOffset(14,14),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=34,Parent=gTrack,
		},{ Corner(7) })
		Nexora._glassPaint=function()
			if not gTrack.Parent then return end
			Tween(gTrack,{ BackgroundColor3=glassOn and T.Accent or T.Off })
			Tween(gKnob,{ Position=glassOn and UDim2.new(1,-16,0.5,0) or UDim2.new(0,2,0.5,0) })
		end
		glassRow.MouseButton1Click:Connect(function() Nexora:SetGlass(not glassOn) end)
	end

	local nextX=-78
	if o.ThemePicker ~= false then
		control("palette",nextX,openPicker)
		nextX=nextX - 32
	end
	local unusedSettings=nil
	nextX=nextX - 32
	local unused=nil
	control("minus",-46,function() win:Toggle(false) end)
	control("x",-14,function()

		win:Dialog({
			Title="Quit?",
			Content="Do you really want to close the UI?",

			Buttons={
				{ Title="Quit",Primary=true,Callback=function(skip)

					Nexora:Destroy()
				end },
				{ Title="Cancel" },
			},
		})
	end)

	local motion,revision=nil,0
	function win:Toggle(state)
		if self._intro then
			if state~=nil then self._queued=state end
			return
		end
		if state==nil then state=not self.Visible end
		if state==self.Visible then if self.MobileButton then self.MobileButton.Visible=not state end return end
		self.Visible=state
		if self.MobileButton then self.MobileButton.Visible=not state end
		updateBlur()
		revision+=1
		local id=revision
		if motion then motion:Cancel() end
		if not state then
			Nexora._toggleDrop(nil)
			closePicker()
		end
		local function finish()
			if id~=revision or not main.Parent then return end
			main.Visible=state
			scale.Scale=1
			snapMain()
			checkEdges()
		end
		if o.Animations==false or Nexora.ReducedMotion then finish() return end
		if not main.Visible then scale.Scale=.12 end
		main.Visible=true
		local function animate(to,seconds,style,direction,done)
			motion=TS:Create(scale,TweenInfo.new(seconds,style,direction),{Scale=to})
			motion.Completed:Once(function(playback)
				if playback==Enum.PlaybackState.Completed and revision==id and main.Parent then done() end
			end)
			motion:Play()
		end
		if state then
			animate(1,.34,Enum.EasingStyle.Back,Enum.EasingDirection.Out,finish)
		else
			animate(1.045,.105,Enum.EasingStyle.Quad,Enum.EasingDirection.Out,function()
				animate(.035,.17,Enum.EasingStyle.Quart,Enum.EasingDirection.In,finish)
			end)
		end
	end
	function win:SetStars(v)
		starsOn=v and true or false
		starLayer.Visible=starsOn
		if not starsOn then
			for _,st in ipairs(stars) do
				st.active=false
				st.frame.Visible=false
				st.wait=0.5 + math.random() * 2
			end
		end
	end

	function win:GetStars() return starsOn end

	function win:SelectTab(i)
		if self.Tabs[i] then self.Tabs[i]:Select() end
	end

	function win:Dialog(d)
		local ov=New("TextButton",{
			Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=1,
			Text="",AutoButtonColor=false,ZIndex=50,Parent=main,
		})
		Tween(ov,{ BackgroundTransparency=0.4 },0.15)
		local card=New("Frame",{
			AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(340,0),
			AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3="$Card",GlassKey="Popup",Parent=ov,
		},{ Corner(6),Stroke("Border",0),Pad(18,16,18,16),List(10) })
		Text(card,TC(d.Title or "Dialog"),{ Size=UDim2.new(1,0,0,22),Font=T.FontBold,TextSize=16 })
		Text(card,d.Content or "",{
			Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,TextWrapped=true,
			TextColor3="$Sub",TextYAlignment=Enum.TextYAlignment.Top,
		})
		local checked=false
		if d.Check then
			checked=d.Check.Value and true or false
			local crow=New("Frame",{ Size=UDim2.new(1,0,0,22),BackgroundTransparency=1,Parent=card })
			local paintCheck=Checkbox({
				AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0.5,0),Size=UDim2.fromOffset(18,18),
				BackgroundColor3="$Card",Parent=crow,
			})
			Text(crow,TC(d.Check.Title or "Don't ask again"),{
				Position=UDim2.fromOffset(28,0),Size=UDim2.new(1,-28,1,0),TextColor3="$Sub",
			})
			paintCheck(checked)
			New("TextButton",{ Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",Parent=crow }).MouseButton1Click:Connect(function()
				checked=not checked
				paintCheck(checked)
			end)
		end
		local btns=New("Frame",{ Size=UDim2.new(1,0,0,32),BackgroundTransparency=1,Parent=card },{
			New("UIListLayout",{
				FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,
				Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder,
			}),
		})
		local closed=false
		local function close()
			if closed then return end
			closed=true
			Tween(ov,{ BackgroundTransparency=1 },0.12)
			task.delay(0.12,function() ov:Destroy() end)
		end
		local handle={}
		function handle:Dismiss() close() end
		for _,b in ipairs(d.Buttons or { { Title="OK",Primary=true } }) do
			local btn=New("TextButton",{
				Size=UDim2.fromOffset(92,32),BackgroundColor3=b.Primary and "$Accent" or "$Element",AutoButtonColor=false,
				Text=TC(b.Title or "OK"),Font=T.FontBold,TextSize=12,
				TextColor3=b.Primary and "$OnAccent" or "$Text",Parent=btns,
			},{ Corner(5),Stroke("Border",b.Primary and 1 or 0.3) })
			btn.MouseButton1Click:Connect(function() close() safe(b.Callback,checked) end)
		end
		return handle
	end

	-- Obsidian/Linoria dialog adapter used by existing executor scripts.
	function win:AddDialog(name,d)
		if type(name)=="table" then d=name end
		d=d or {}
		local buttons={}
		for key,b in pairs(d.FooterButtons or {}) do
			if type(b)=="table" then
				table.insert(buttons,{
					Title=b.Title or tostring(key),
					Primary=b.Variant=="Primary" or b.Variant=="Destructive",
					Callback=b.Callback,
					_order=tonumber(b.Order) or 99,
				})
			end
		end
		table.sort(buttons,function(a,b) return a._order<b._order end)
		for _,button in ipairs(buttons) do button._order=nil end
		if #buttons==0 then buttons={{Title="OK",Primary=true}} end
		return self:Dialog({Title=d.Title or tostring(name or "Dialog"),Content=d.Description or d.Content or "",Buttons=buttons})
	end

	local searchBox
	if o.Search ~= false then
		local boxStroke=Stroke("Border",0.3)
		local collapsedW=32
		local expanded,hovering=false,false
		local box=New("Frame",{
			AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,o.ThemePicker ~= false and -114 or -82,0.5,0),
			Size=UDim2.fromOffset(collapsedW,32),BackgroundColor3="$Element",ClipsDescendants=true,Parent=header,
		},{ Corner(6),boxStroke })
		Icon(box,"search",16,"Sub",{ AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,8,0.5,0) })
		searchBox=New("TextBox",{
			Position=UDim2.fromOffset(30,0),Size=UDim2.new(1,-58,1,0),BackgroundTransparency=1,Text="",
			PlaceholderText="Search...",PlaceholderColor3="$Sub",Font=T.Font,TextSize=12,TextColor3="$Text",
			TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,ClipsDescendants=true,Parent=box,
		})
		local clear=New("TextButton",{
			AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-6,0.5,0),Size=UDim2.fromOffset(20,20),
			BackgroundColor3="$Hover",BackgroundTransparency=1,Text="",AutoButtonColor=false,Visible=false,
			ZIndex=2,Parent=box,
		},{ Corner(5) })
		local clearIc=Icon(clear,"x",12,"Sub",{ AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=3 })
		if not clearIc.Visible then
			Text(clear,"x",{ Size=UDim2.fromScale(1,1),TextXAlignment=Enum.TextXAlignment.Center,TextColor3="$Sub",ZIndex=3 })
		end
		clear.MouseEnter:Connect(function() Tween(clear,{ BackgroundTransparency=0 }) end)
		clear.MouseLeave:Connect(function() Tween(clear,{ BackgroundTransparency=1 }) end)
		local hint=New("Frame",{
			AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-8,0.5,0),Size=UDim2.fromOffset(38,20),
			BackgroundColor3="$Card",ZIndex=2,Parent=box,
		},{ Corner(4),Stroke("Border",0.2) })
		Text(hint,"Ctrl K",{
			Size=UDim2.fromScale(1,1),TextXAlignment=Enum.TextXAlignment.Center,TextSize=11,TextColor3="$Sub",
			Font=T.FontBold,ZIndex=3,
		})
		local function updateAux()
			local room=header.AbsoluteSize.X>480
			local focus=searchBox:IsFocused() or searchBox.Text~=""
			expanded=room or focus or hovering
			local w=expanded and math.min(searchW,math.max(88,header.AbsoluteSize.X-176)) or collapsedW
			box.Size=UDim2.fromOffset(w,32)
			searchBox.PlaceholderText=expanded and "Search settings" or ""
			headerTitle.Visible=header.AbsoluteSize.X>w+232
			headerTitle.Size=UDim2.new(1,-(204+w),1,0)
			clear.Visible=expanded and searchBox.Text~=""
			hint.Visible=w>180 and not focus
			searchBox.Size=UDim2.new(1,hint.Visible and -84 or -56,1,0)
		end
		box.MouseEnter:Connect(function() hovering=true updateAux() end)
		box.MouseLeave:Connect(function() hovering=false updateAux() end)
		box.InputBegan:Connect(function(i) if isPress(i) then searchBox:CaptureFocus() end end)
		header:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateAux)
		searchBox.Focused:Connect(updateAux)
		updateAux()

		local results=New("ScrollingFrame",{
			Name="SearchResults",Size=UDim2.fromScale(1,1),BackgroundColor3="$Panel",GlassKey="Popup",BorderSizePixel=0,
			Visible=false,ZIndex=10,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),Parent=content,
		},{ List(6),Pad(16,14,16,14) })
		Scroller(results,true)

		local function flash(frame)
			local fl=New("Frame",{
				Size=UDim2.fromScale(1,1),BackgroundColor3="$Accent",BackgroundTransparency=0.7,
				BorderSizePixel=0,ZIndex=3,Parent=frame,
			},{ Corner(5) })
			Tween(fl,{ BackgroundTransparency=1 },0.9)
			task.delay(0.95,function() fl:Destroy() end)
		end

		local function jump(e)
			local page=e.ctx.tab._page
			if not page or not e.frame.Parent then return end
			local y=(e.frame.AbsolutePosition.Y - page.AbsolutePosition.Y) / scale.Scale + page.CanvasPosition.Y - 24
			page.CanvasPosition=Vector2.new(0,math.max(0,y))
			flash(e.frame)
		end

		local function esc(s) return (s:gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;"):gsub('"',"&quot;")) end
		local function hl(text,q)
			text=tostring(text)
			local low,out,pos=text:lower(),{},1
			local col="#" .. T.Accent:ToHex()
			while true do
				local a,b=low:find(q,pos,true)
				if not a then break end
				table.insert(out,esc(text:sub(pos,a - 1)))
				table.insert(out,'<font color="' .. col .. '"><b>' .. esc(text:sub(a,b)) .. "</b></font>")
				pos=b + 1
			end
			table.insert(out,esc(text:sub(pos)))
			return table.concat(out)
		end

		local rows,selIdx={},0
		local function setSel(i,scrollTo)
			selIdx=i
			for n,r in ipairs(rows) do
				local on=n == i
				Tween(r.btn,{ BackgroundColor3=on and T.Hover or T.Element },0.08)
				Tween(r.bar,{ BackgroundTransparency=on and 0 or 0.6 },0.08)
			end
			if scrollTo and rows[i] then
				local k=scale.Scale
				local top=(rows[i].btn.AbsolutePosition.Y - results.AbsolutePosition.Y) / k
				local vh=results.AbsoluteWindowSize.Y / k
				if top < 8 then
					results.CanvasPosition=Vector2.new(0,math.max(0,results.CanvasPosition.Y + top - 8))
				elseif top + 46 > vh - 8 then
					results.CanvasPosition=Vector2.new(0,results.CanvasPosition.Y + top + 46 - vh + 8)
				end
			end
		end

		local function go(e)
			searchBox:ReleaseFocus()
			searchBox.Text=""
			e.ctx.tab:Select()
			local changed=e.ctx.reveal and e.ctx.reveal()
			task.delay(changed and 0.28 or 0.08,function() jump(e) end)
		end

		local function refresh()
			for _,c in ipairs(results:GetChildren()) do
				if c:IsA("GuiObject") then c:Destroy() end
			end
			rows,selIdx={},0
			local raw=searchBox.Text or ""
			local q=raw:lower():match("^%s*(.-)%s*$")
			results.Visible=q ~= ""
			content:SetAttribute("Covered",results.Visible)
			if q == "" then return end
			Nexora._toggleDrop(nil)
			local n=0
			for _,e in ipairs(Nexora._index) do
				if e.ctx.win == win and e.frame.Parent then
					local hay=(e.title .. " " .. tostring(e.desc or "")):lower()
					if hay:find(q,1,true) then
						n=n + 1
						local idx=n
						local b=New("TextButton",{
							Size=UDim2.new(1,0,0,46),BackgroundColor3="$Element",AutoButtonColor=false,Text="",
							LayoutOrder=n,Parent=results,
						},{ Corner(5),Stroke("Border",0.3) })
						local bar=New("Frame",{
							AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0.5,0),Size=UDim2.fromOffset(3,24),
							BackgroundColor3="$Accent",BackgroundTransparency=0.6,BorderSizePixel=0,Parent=b,
						},{ Corner(2) })
						Text(b,hl(e.title,q),{
							Position=UDim2.fromOffset(14,5),Size=UDim2.new(1,-28,0,18),TextTruncate=Enum.TextTruncate.AtEnd,
							RichText=true,
						})
						local path=TC(e.ctx.tabName) .. (e.ctx.section and (" > " .. TC(e.ctx.section)) or "")
						local descHit=e.desc and tostring(e.desc):lower():find(q,1,true)
						Text(b,esc(path) .. (descHit and ("  -  " .. hl(e.desc,q)) or ""),{
							Position=UDim2.fromOffset(14,25),Size=UDim2.new(1,-28,0,14),TextSize=11,
							TextColor3="$Sub",TextTruncate=Enum.TextTruncate.AtEnd,RichText=true,
						})
						rows[n]={ btn=b,bar=bar,entry=e }
						b.MouseEnter:Connect(function() setSel(idx) end)
						b.MouseButton1Click:Connect(function() go(e) end)
						if n >= 50 then break end
					end
				end
			end
			if n == 0 then
				Text(results,"No results for \"" .. raw .. "\"",{
					Size=UDim2.new(1,0,0,30),TextColor3="$Sub",TextTruncate=Enum.TextTruncate.AtEnd,
				})
			else
				setSel(1)
			end
		end

		local swallowUntil=0
		searchBox:GetPropertyChangedSignal("Text"):Connect(function()
			if os.clock() < swallowUntil and searchBox.Text == "/" then
				swallowUntil=0
				searchBox.Text=""
				return
			end
			updateAux()
			refresh()
		end)
		searchBox.Focused:Connect(function()
			Tween(boxStroke,{ Color=T.Accent,Transparency=0 })
			updateAux()
		end)
		searchBox.FocusLost:Connect(function(enter,input)
			Tween(boxStroke,{ Color=T.Border,Transparency=0.3 })
			updateAux()
			if enter then
				if results.Visible and rows[selIdx] then go(rows[selIdx].entry) end
			elseif input and input.KeyCode == Enum.KeyCode.Escape then
				searchBox.Text=""
			end
		end)
		clear.MouseButton1Click:Connect(function()
			searchBox.Text=""
			searchBox:CaptureFocus()
		end)

		connect(UIS.InputBegan,function(i,gp)
			if not win.Visible or win._intro then return end
			if searchBox:IsFocused() then
				if #rows > 0 then
					if i.KeyCode == Enum.KeyCode.Down then
						setSel(math.min(#rows,selIdx + 1),true)
					elseif i.KeyCode == Enum.KeyCode.Up then
						setSel(math.max(1,selIdx - 1),true)
					end
				end
				return
			end
			if (i.KeyCode==Enum.KeyCode.Slash or (i.KeyCode==Enum.KeyCode.K and (UIS:IsKeyDown(Enum.KeyCode.LeftControl) or UIS:IsKeyDown(Enum.KeyCode.RightControl)))) and not gp and not UIS:GetFocusedTextBox() and not Nexora._listening then
				swallowUntil=os.clock() + 0.25
				searchBox:CaptureFocus()
			end
		end)
		win._clearSearch=function() if searchBox.Text ~= "" then searchBox.Text="" end end
		win.FocusSearch=function() searchBox:CaptureFocus() end
	end

	local order=0
	local function nextOrder()
		order=order + 1
		return order
	end

	local function richEsc(x) return (tostring(x):gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;")) end
	local crumbTab,crumbSec="",nil
	local function renderCrumb()
		if crumbSec then
			local sub,txt="#" .. T.Sub:ToHex(),"#" .. T.Text:ToHex()
			headerTitle.Text=string.format('<font color="%s">%s  &gt;</font>  <font color="%s">%s</font>',sub,richEsc(TC(crumbTab)),txt,richEsc(TC(crumbSec)))
		else
			headerTitle.Text=richEsc(TC(crumbTab))
		end
	end
	Nexora:_AddPaint(renderCrumb,headerTitle)
	local function setCrumb(tabName,secName)
		crumbTab,crumbSec=tabName,secName
		renderCrumb()
	end
	local function updateCrumb(tab)
		if win._current ~= tab or not tab._sections then return end
		local top=tab._page.AbsolutePosition.Y + 6 * scale.Scale
		local best,bestY
		for _,sct in ipairs(tab._sections) do
			local fr=sct.frame
			if fr.Parent then
				local y=fr.AbsolutePosition.Y
				if y <= top and y + fr.AbsoluteSize.Y > top and (not bestY or y > bestY) then
					best,bestY=sct,y
				end
			end
		end
		local name=best and best.title or nil
		if name ~= crumbSec then setCrumb(crumbTab,name) end
	end

	function win:SetSidebar(v) setCollapsed(v) end
	function win:ToggleSidebar() setCollapsed(not collapsed) end

	function win:IsSidebarCollapsed() return collapsed end

	function win:AddCategory(name)
		local holder=New("Frame",{ Size=UDim2.new(1,0,0,32),BackgroundTransparency=1,LayoutOrder=nextOrder(),Parent=side })
		local lbl=Text(holder,string.upper(name),{
			Size=UDim2.fromScale(1,1),Font=T.FontBold,TextSize=10,TextColor3="$Sub",
			TextTransparency=0.09,TextTruncate=Enum.TextTruncate.AtEnd,
		})
		Pad(6,0,0,0).Parent=lbl
		local line=New("Frame",{
			AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.6),Size=UDim2.fromOffset(18,2),
			BackgroundColor3="$Border",BorderSizePixel=0,Visible=false,Parent=holder,
		},{ Corner(1) })
		local function apply(c)
			lbl.Visible=not c
			holder.Size=UDim2.new(1,0,0,c and 8 or 32)
			line.Visible=c
		end
		table.insert(collapseHooks,apply)
		apply(collapsed)
	end

	function win:AddTab(a,icon,parent)
		local description
		if type(parent)~="table" then description=parent parent=nil end
		local name=type(a) == "table" and (a.Title or a.Name) or a
		if type(a) == "table" then icon=a.Icon end
		local tab={}
		tab._name,tab._icon,tab._parent=name,icon,parent
		tab.Description=description or (type(a)=="table" and a.Description)
		tab._badge=type(a) == "table" and a.Badge or nil
		tab._ctx={ win=win,tab=tab,tabName=parent and (tostring(parent._name) .. " > " .. tostring(name)) or name }
		local btn=New("TextButton",{
			Size=UDim2.new(1,0,0,40),BackgroundColor3="$Element",BackgroundTransparency=1,
			Text="",AutoButtonColor=false,LayoutOrder=nextOrder(),Visible=parent == nil,Parent=side,
		},{ Corner(5) })
		tab._btn=btn
		local pill=New("Frame",{
			AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0.5,0),Size=UDim2.fromOffset(3,0),
			BackgroundColor3="$Accent",BorderSizePixel=0,Parent=btn,
		},{ Corner(2) })
		local label=Text(btn,TC(name),{
			Position=UDim2.fromOffset(icon and 44 or 16,0),Size=UDim2.new(1,icon and -52 or -24,1,0),
			Font=T.FontBold,TextColor3=T.Sub,TextTruncate=Enum.TextTruncate.AtEnd,
		})
		attachTip(label,TC(name))
		local img
		if icon then
			img=Icon(btn,icon,18,"Sub",{ AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,16,0.5,0) })
		end
		local tabBadge,tabBw=Badge(btn,type(a) == "table" and a.Badge or nil)
		if tabBadge then
			tabBadge.AnchorPoint=Vector2.new(1,8 / 15)
			tabBadge.Position=UDim2.new(1,-10,0.5,0)
			label.Size=UDim2.new(1,(icon and -52 or -24) - (tabBw + 6),1,0)
		end

		local expandedPos,expandedSize=label.Position,label.Size
		local tipEntry={ label=btn,text=TC(name),cut=false }
		tab._tipEntry=tipEntry
		table.insert(Nexora._tips,tipEntry)
		local plainText=label.Text
		local firstChar=(TC(name):match("^" .. utf8.charpattern) or "?"):upper()
		local function applyCollapse(c)
			tipEntry.cut=c
			if tabBadge then tabBadge.Visible=not c end
			if icon then
				label.Visible=not c
				Tween(img,{ Position=UDim2.new(0,c and 9 or 16,0.5,0) },0.2)
			else
				label.Text=c and firstChar or plainText
				label.TextXAlignment=c and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
				label.Position=c and UDim2.fromOffset(0,0) or expandedPos
				label.Size=c and UDim2.fromScale(1,1) or expandedSize
			end
		end
		table.insert(collapseHooks,applyCollapse)
		applyCollapse(collapsed)

		local page=New("ScrollingFrame",{
			Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,Visible=false,
			ScrollBarThickness=2,ScrollBarImageColor3="$Accent",AutomaticCanvasSize=Enum.AutomaticSize.Y,
			CanvasSize=UDim2.new(),Parent=content,
		},{ List(14),Pad(18,16,18,16) })
		tab._page=page
		tab._setPage=function(v) page.Visible=v end
		local SUBH=42
		if parent then
			page.Position=UDim2.fromOffset(0,SUBH)
			page.Size=UDim2.new(1,0,1,-SUBH)
		end
		tab._sections={}
		Scroller(page)
		page:GetPropertyChangedSignal("CanvasPosition"):Connect(function() updateCrumb(tab) end)
		page:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(function() updateCrumb(tab) end)
		local full=New("Frame",{
			Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
			Visible=false,LayoutOrder=1,Parent=page,
		},{ List(14) })
		local cols=New("Frame",{
			Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
			LayoutOrder=2,Parent=page,
		},{
			New("UIListLayout",{
				FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,14),SortOrder=Enum.SortOrder.LayoutOrder,
				VerticalAlignment=Enum.VerticalAlignment.Top,
			}),
		})
		local function column(idx)
			return New("Frame",{
				Size=UDim2.new(0.5,-7,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
				LayoutOrder=idx,Parent=cols,
			},{ List(14) })
		end
		local colL,colR=column(1),column(2)
		local layout=cols:FindFirstChildOfClass("UIListLayout")
		local function reflow()
			local narrow=page.AbsoluteSize.X < 540
			layout.FillDirection=narrow and Enum.FillDirection.Vertical or Enum.FillDirection.Horizontal
			local dim=narrow and UDim2.new(1,0,0,0) or UDim2.new(.5,-7,0,0)
			colL.Size,colR.Size=dim,dim
		end
		page:GetPropertyChangedSignal("AbsoluteSize"):Connect(reflow)
		reflow()

		local selected=false
		local function paint()
			Tween(btn,{BackgroundColor3=T.Side:Lerp(T.Accent,.16),BackgroundTransparency=selected and 0 or 1})
			Tween(pill,{ Size=UDim2.fromOffset(3,selected and 22 or 0) })
			Tween(label,{ TextColor3=selected and T.Accent or T.Sub })
			if img then Tween(img,{ ImageColor3=selected and T.Accent or T.Sub }) end
		end
		btn.MouseEnter:Connect(function() if not selected then Tween(btn,{BackgroundTransparency=.55}) end end)
		btn.MouseLeave:Connect(function() if not selected then Tween(btn,{BackgroundTransparency=1}) end end)
		local subs,bar,strip,barItems={},nil,nil,{}
		local noMain=type(a) == "table" and a.MainTab == false
		tab._subs=subs

		local function paintBar()
			for _,it in ipairs(barItems) do
				local on=it.view == tab._view
				Tween(it.label,{ TextColor3=on and T.Text or T.Sub })
				if it.icon then Tween(it.icon,{ ImageColor3=on and T.Accent or T.Sub }) end
				Tween(it.line,{ BackgroundTransparency=on and 0 or 1 })
			end
		end

		local function showView(view)
			if view ~= tab and not (view and view._parent == tab) then view=nil end
			view=view or tab._view or tab
			if view == tab and noMain and subs[1] then view=subs[1] end
			tab._view=view
			page.Visible=view == tab
			for _,s in ipairs(subs) do s._setPage(s == view) end
			win._current=view
			setCrumb(view == tab and name or (tostring(name) .. " > " .. tostring(view._name)),nil)
			task.defer(function() updateCrumb(view) end)
			paintBar()
		end

		if not parent then
			local function addBarItem(view,text,iconName,badge)
				local tw=math.ceil(textWidth(TC(text),fs(13),T.FontBold))
				local b=New("TextButton",{
					Size=UDim2.fromOffset(tw + 30,SUBH - 1),BackgroundTransparency=1,Text="",AutoButtonColor=false,
					LayoutOrder=#barItems + 1,Parent=strip,
				})
				local ic
				if iconName then
					ic=Icon(b,iconName,16,"Sub",{ AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,14,0.5,0) })
					if not ic.Visible then ic:Destroy() ic=nil end
				end
				local x0=ic and 38 or 14
				local bd,bw=Badge(b,badge)
				if bd then bd.Position=UDim2.fromOffset(x0 + tw + 6,(SUBH - 1) / 2) end
				b.Size=UDim2.fromOffset(x0 + tw + 16 + (bw and (bw + 6) or 0),SUBH - 1)
				local lbl=Text(b,TC(text),{
					Position=UDim2.fromOffset(x0,0),Size=UDim2.new(0,tw + 8,1,0),
					Font=T.FontBold,TextSize=13,TextColor3=T.Sub,
				})
				local line=New("Frame",{
					AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,8,1,0),Size=UDim2.new(1,-16,0,2),
					BackgroundColor3="$Accent",BackgroundTransparency=1,BorderSizePixel=0,Parent=b,
				},{ Corner(1) })
				b.MouseEnter:Connect(function() if tab._view ~= view then Tween(lbl,{ TextColor3=T.Text },0.1) end end)
				b.MouseLeave:Connect(function() if tab._view ~= view then Tween(lbl,{ TextColor3=T.Sub },0.1) end end)
				b.MouseButton1Click:Connect(function()
					Nexora._toggleDrop(nil)
					tab:Select(view)
				end)
				table.insert(barItems,{ view=view,btn=b,label=lbl,icon=ic,line=line })
			end

			function tab:AddSubTab(sa,sicon)
				if not bar then
					bar=New("Frame",{
						Name="SubTabs",Size=UDim2.new(1,0,0,SUBH),BackgroundTransparency=1,BorderSizePixel=0,
						Visible=selected,ZIndex=2,Parent=content,
					})
					New("Frame",{
						AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.new(1,0,0,1),
						BackgroundColor3="$Border",BackgroundTransparency=0.3,BorderSizePixel=0,Parent=bar,
					})
					strip=New("ScrollingFrame",{
						Size=UDim2.new(1,0,1,-1),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,
						ScrollingDirection=Enum.ScrollingDirection.X,AutomaticCanvasSize=Enum.AutomaticSize.X,
						CanvasSize=UDim2.new(),Parent=bar,
					},{
						New("UIListLayout",{ FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,2),SortOrder=Enum.SortOrder.LayoutOrder }),
						Pad(12,0,12,0),
					})
					page.Position=UDim2.fromOffset(0,SUBH)
					page.Size=UDim2.new(1,0,1,-SUBH)
					Nexora:_AddPaint(paintBar,bar)
					if not noMain then
						addBarItem(tab,(type(a) == "table" and a.MainName) or "Main",type(a) == "table" and a.MainIcon or nil)
					end
				end
				local sub=win:AddTab(sa,sicon,tab)
				table.insert(subs,sub)
				addBarItem(sub,sub._name,sub._icon,sub._badge)
				if selected then showView(tab._view) else paintBar() end
				return sub
			end

			function tab:Select(view)
				if win._clearSearch then win._clearSearch() end
				for _,t in ipairs(win.Tabs) do
					if t ~= tab then t._set(false) end
				end
				selected=true
				if bar then bar.Visible=true end
				showView(view)
				paint()
			end
			function tab:SelectMain() tab:Select(tab) end
			tab._set=function(v)
				selected=v and true or false
				if bar then bar.Visible=selected end
				if not selected then
					page.Visible=false
					for _,s in ipairs(subs) do s._setPage(false) end
				end
				paint()
			end
		else
			function tab:Select() parent:Select(tab) end
			tab._set=function() end
		end

		btn.MouseButton1Click:Connect(function()
			Nexora._toggleDrop(nil)
			tab:Select()
			if back.Visible then setCollapsed(true) end
		end)
		Nexora:_AddPaint(paint,btn)

		local counter=0
		local function createCard(co)
			local target
			if co.Side == "Full" then
				target=full
				full.Visible=true
			elseif co.Side == "Left" then
				target=colL
			elseif co.Side == "Right" then
				target=colR
			else
				counter=counter + 1
				target=counter % 2 == 1 and colL or colR
			end
			local card=New("Frame",{
				Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3="$Card",Parent=target,
			},{ Corner(6),Stroke("Border",0),List(0) })
			local sec={}
			sec._ctx={ win=win,tab=tab,tabName=tab._ctx.tabName,section=co.Title }
			if co.Title then table.insert(tab._sections,{ frame=card,title=co.Title }) end
			local header2,divider,descriptionLabel
			local collapsible=(co.Title and co.Collapsible) and true or false
			local collapseKey=collapsible and (co.CollapseFlag or ("section:" .. tostring(tab._ctx.tabName) .. ":" .. tostring(co.Title))) or nil
			local arrow,setCollapsed
			if co.Title then
				header2=New("Frame",{ Size=UDim2.new(1,0,0,40),BackgroundTransparency=1,LayoutOrder=1,Parent=card })
				local hasIcon=resolveIcon(co.Icon) ~= nil
				if hasIcon then
					Icon(header2,co.Icon,16,"Accent",{ AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,14,0.5,0) })
				end
				local secBadge,secBw=Badge(header2,co.Badge)
				local secLabel=Text(header2,TC(co.Title),{
					Position=UDim2.fromOffset(hasIcon and 40 or 14,0),
					Size=UDim2.new(1,-((hasIcon and 100 or 76) + (collapsible and 26 or 0) + (secBw and (secBw + 6) or 0)),1,0),
					Font=T.FontBold,TextSize=14,TextTruncate=Enum.TextTruncate.AtEnd,
				})
				attachBadge(secLabel,secBadge,hasIcon and 40 or 14,20)
				divider=New("Frame",{
					Size=UDim2.new(1,0,0,1),BackgroundColor3="$Border",BackgroundTransparency=0.2,
					BorderSizePixel=0,LayoutOrder=2,Parent=card,
				})
				if co.Description and co.Description~="" then
					descriptionLabel=Text(card,TC(co.Description),{
						Size=UDim2.new(1,-28,0,0),AutomaticSize=Enum.AutomaticSize.Y,TextWrapped=true,
						TextYAlignment=Enum.TextYAlignment.Top,TextSize=11,TextColor3="$Sub",LayoutOrder=2,
					})
					divider.LayoutOrder=3
				end
				if collapsible then
					arrow=Icon(header2,"chevron-down",14,"Sub",{
						AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,co.Toggle and -66 or -14,0.5,0),ZIndex=2,
					})
					local hit=New("TextButton",{
						Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",AutoButtonColor=false,Parent=header2,
					})
					hit.MouseEnter:Connect(function() Tween(arrow,{ ImageColor3=T.Text }) end)
					hit.MouseLeave:Connect(function() Tween(arrow,{ ImageColor3=T.Sub }) end)
					hit.MouseButton1Click:Connect(function() setCollapsed(not Nexora.Flags[collapseKey]) end)
				end
			end
			local collapsed=false
			local wrap=New("Frame",{
				Size=UDim2.new(1,0,0,0),BackgroundTransparency=1,ClipsDescendants=collapsible,LayoutOrder=descriptionLabel and 4 or 3,Parent=card,
			})
			local body=New("Frame",{
				Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=wrap,
			},{ List(1),Pad(14,4,14,6) })
			local function sync() wrap.Size=UDim2.new(1,0,0,collapsed and 0 or body.AbsoluteSize.Y) end
			body:GetPropertyChangedSignal("AbsoluteSize"):Connect(sync)
			sync()
			local overlay=New("Frame",{
				Size=UDim2.fromScale(1,1),BackgroundColor3="$Card",BackgroundTransparency=0.4,
				BorderSizePixel=0,Active=true,Visible=false,ZIndex=5,Parent=wrap,
			})
			sec.Body=body
			function sec:SetVisible(value) card.Visible=value and true or false end
			function sec:Show() self:SetVisible(true) end
			function sec:Hide() self:SetVisible(false) end
			function sec:SetDescription(value)
				if value==nil or value=="" then
					if descriptionLabel then descriptionLabel.Visible=false end
					return
				end
				if not descriptionLabel then
					descriptionLabel=Text(card,"",{
						Size=UDim2.new(1,-28,0,0),AutomaticSize=Enum.AutomaticSize.Y,TextWrapped=true,
						TextYAlignment=Enum.TextYAlignment.Top,TextSize=11,TextColor3="$Sub",LayoutOrder=2,
					})
					if divider then divider.LayoutOrder=3 end
					wrap.LayoutOrder=4
				end
				descriptionLabel.Visible=true
				descriptionLabel.Text=TC(value)
			end
			function sec:AddTabbox(spec) return tab:AddTabbox(spec) end
			-- Keep legacy pop-out calls alive by mapping them to an in-column section.
			function sec:SetPopOutWidth(value)
				self._compatPopOutWidth=math.clamp(tonumber(value) or 180,100,500)
				return self._compatPopOutWidth
			end
			function sec:TogglePoppedOut()
				self._compatPoppedOut=not self._compatPoppedOut
				if self.ToggleCollapsed then self:SetCollapsed(self._compatPoppedOut) end
				return self._compatPoppedOut
			end
			if collapsible then
				function setCollapsed(v,instant)
					v=v and true or false
					local changed=v ~= collapsed
					collapsed=v
					Nexora.Flags[collapseKey]=v
					local h=v and 0 or body.AbsoluteSize.Y
					local rot=v and -90 or 0
					if instant then
						wrap.Size=UDim2.new(1,0,0,h)
						arrow.Rotation=rot
						divider.Visible=not v
					else
						if not v then divider.Visible=true end
						Tween(wrap,{ Size=UDim2.new(1,0,0,h) },0.2)
						Tween(arrow,{ Rotation=rot },0.2)
						if v then
							task.delay(0.2,function()
								if collapsed then divider.Visible=false end
							end)
						end
						if changed then safe(co.OnCollapse,v) end
					end
					return changed
				end
				function sec:SetCollapsed(v) setCollapsed(v) end
				function sec:Collapse() setCollapsed(true) end
				function sec:Expand() setCollapsed(false) end
				function sec:ToggleCollapsed() setCollapsed(not collapsed) end
				function sec:IsCollapsed() return collapsed end
				Nexora.Options[collapseKey]={
					Set=function(_,v) setCollapsed(v) end,
					Get=function() return collapsed end,
				}
				sec._ctx.reveal=function()
					if collapsed then
						setCollapsed(false)
						return true
					end
				end
				setCollapsed(co.Collapsed == true,true)
			end
			if co.Title and co.Toggle then
				local paintSw=Switch({
					AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-14,0.5,0),Size=UDim2.fromOffset(38,20),
					BackgroundColor3="$Off",Parent=header2,
				})
				local state=false
				local function paint2()
					paintSw(state)
					overlay.Visible=co.Dim == true and not state
				end
				function sec:Set(v,silent)
					state=v and true or false
					paint2()
					if co.Flag then Nexora.Flags[co.Flag]=state end
					if not silent then safe(co.Callback,state) end
				end
				function sec:Get() return state end
				New("TextButton",{
					AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,0,0.5,0),Size=UDim2.fromOffset(collapsible and 58 or 70,46),
					BackgroundTransparency=1,Text="",ZIndex=3,Parent=header2,
				}).MouseButton1Click:Connect(function() sec:Set(not state) end)
				Nexora:_AddPaint(paint2,header2)
				if co.Flag then
					Nexora.Flags[co.Flag]=false
					Nexora.Options[co.Flag]=sec
				end
				sec:Set(co.Default or false,true)
			end
			Elements(sec,function() return body end)
			return sec
		end

		local default
		Elements(tab,function()
			if not default then default=createCard({ Side="Full" }) end
			return default.Body
		end)

		function tab:AddSection(a2,ic)
			local co=type(a2) == "table" and a2 or { Title=a2,Icon=ic }
			return createCard(co)
		end
		-- Obsidian/Linoria groupbox names map onto native Nexora sections.
		function tab:AddGroupbox(spec,description)
			spec=type(spec)=="table" and table.clone(spec) or {Name=tostring(spec or "Group"),Description=description}
			spec.Title=spec.Title or spec.Name or "Group"
			spec.Icon=spec.Icon or spec.IconName
			if spec.Side==1 then spec.Side="Left" elseif spec.Side==2 then spec.Side="Right"
			elseif type(spec.Side)=="string" then
				local side=spec.Side:lower()
				if side=="left" then spec.Side="Left" elseif side=="right" then spec.Side="Right" end
			end
			if spec.Collapsible==nil then spec.Collapsible=spec.DisableCollapsing~=true end
			local group=self:AddSection(spec)
			if spec.Visible==false then group:SetVisible(false) end
			return group
		end
		function tab:AddLeftGroupbox(spec,description)
			if type(spec)=="string" then spec={Name=spec,Description=description} else spec=table.clone(spec or {}) end
			spec.Side="Left"
			return self:AddGroupbox(spec)
		end
		function tab:AddRightGroupbox(spec,description)
			if type(spec)=="string" then spec={Name=spec,Description=description} else spec=table.clone(spec or {}) end
			spec.Side="Right"
			return self:AddGroupbox(spec)
		end
		function tab:AddTabbox(spec)
			spec=type(spec)=="table" and spec or {Name=spec}
			local box={_tab=self,_name=spec.Name}
			function box:AddTab(name,icon)
				local sub=self._tab:AddSubTab(name,icon)
				sub._tabbox=self
				return sub
			end
			return box
		end
		function tab:AddLeftTabbox(name) return self:AddTabbox({Name=name,Side="Left"}) end
		function tab:AddRightTabbox(name) return self:AddTabbox({Name=name,Side="Right"}) end
		function tab:Show() return self:Select() end
		function tab:Hide() return self._set(false) end
		function tab:SetVisible(value) self._btn.Visible=value and true or false end
		function tab:SetTooltip(value)
			self._tooltip=value
			if self._tipEntry then self._tipEntry.text=TC(value or self._name) end
		end
		function tab:AddHome(options)
			full.Visible=true
			return homePage(self,full,options or {})
		end
		function tab:AddAppearance()
			local ui,window,style=Nexora,win,self
			local gallery=style:AddThemeGallery()
		local function section(tab,title,icon,side)
		    return tab:AddSection({Title=title,Icon=icon,Side=side,Collapsible=true})
		end
		local bg=section(style,"Background","image","Left")
		bg:AddSlider({Title="Image opacity",Min=0,Max=100,Default=math.round(opacity*100),Suffix="%",Flag="_uiOpacity",Callback=function(v) window:SetBackgroundOpacity(v/100) end})
		bg:AddToggle({Title="Glass panels",Style="Switch",Flag="_uiGlass",Default=ui:GetGlass(),Callback=function(v) ui:SetGlass(v) end})
		bg:AddToggle({Title="Shooting stars",Flag="_uiStars",Default=window:GetStars(),Style="Switch",Callback=function(v) window:SetStars(v) end})
		local motion=section(style,"Motion","wind","Right")
		motion:AddToggle({Title="Theme animation",Flag="_uiMotion",Style="Switch",Default=true,Callback=function(v) ui.ThemeSweep=v end})
		motion:AddToggle({Title="Reduce motion",Style="Switch",Flag="_uiReduced",Callback=function(v) ui.ReducedMotion=v end})
		motion:AddButton({Title="Preview loading screen",Icon="play",Callback=function() window:PreviewLoading() end})
		local keys=section(style,"Shortcuts","keyboard","Left")
		keys:AddKeybind({Title="Hide panel",Flag="_uiKey",Default=o.ToggleKey or Enum.KeyCode.RightShift,MenuKey=true})
		keys:AddButton({Title="Minimize window",Icon="minus",Callback=function() window:Toggle(false) end})
		local tools=section(style,"Interface","sliders-horizontal","Right")
		tools:AddButton({Title="Test notification",Icon="bell",Callback=function() ui:Success("Nexora","Using the "..ui.ThemeName.." theme.") end})
		tools:AddButton({Title="Reset appearance",Icon="rotate-ccw",Callback=function()
			window:SetBackground(nil)
			ui.Options._uiOpacity:Set(math.round((o.BackgroundOpacity or .48)*100))
			ui.Options._uiGlass:Set(o.Glass==true)
			ui.Options._uiStars:Set(o.Stars==true)
			ui.Options._uiMotion:Set(true)
			ui.Options._uiReduced:Set(false)
			ui:SetTheme(o.Theme or "Dusk")
		end})
		
			return gallery
		end
		function tab:AddThemeGallery()
			local g=self:AddGallery({Title="Theme",Items=pictures,Callback=function(name)
				if name then win:SetBackground(nil) Nexora:SetTheme(name) end
			end})
			win._gallery=g
			win:_wall(Nexora.ThemeName)
			return g
		end
		function tab:AddThemeGrid(solidOnly)
			full.Visible=true
			local grid=New("Frame",{Name="Themes",Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=full})
			local layout=New("UIGridLayout",{CellPadding=UDim2.fromOffset(8,8),SortOrder=Enum.SortOrder.LayoutOrder,Parent=grid})
			local function update()
				local cols=math.clamp(math.floor(grid.AbsoluteSize.X/124),1,4)
				layout.CellSize=UDim2.new(1/cols,8/cols-8,0,38)
			end
			grid:GetPropertyChangedSignal("AbsoluteSize"):Connect(update)
			update()
			for i,name in ipairs(Nexora.ThemeOrder) do
				if solidOnly and artwork[name] then continue end
				local t=Themes[name]
				local ring=New("UIStroke",{Color=T.Border,ApplyStrokeMode=Enum.ApplyStrokeMode.Border})
				local btn=New("TextButton",{LayoutOrder=i,Text="",BackgroundColor3=t.Card,Parent=grid},{Corner(6),ring})
				New("Frame",{Size=UDim2.fromOffset(15,15),Position=UDim2.new(0,12,.5,-7),BackgroundColor3=t.Accent,Parent=btn},{Corner(8)})
				Text(btn,name,{TextSize=12,TextColor3=t.Text,Position=UDim2.fromOffset(35,0),Size=UDim2.new(1,-60,1,0),TextTruncate=Enum.TextTruncate.AtEnd})
				local check=Icon(btn,"check",15,"Accent",{Position=UDim2.new(1,-24,.5,-7),ImageColor3=t.Accent})
				local function paint()
					local on=Nexora.ThemeName==name
					ring.Thickness=on and 2 or 1
					ring.Color=on and t.Accent or T.Border
					check.Visible=on
				end
				paint()
				Nexora:_AddPaint(paint,btn)
				btn.Activated:Connect(function() Nexora:SetTheme(name) end)
			end
			return grid
		end
		function tab:AddGallery(spec) full.Visible=true return gallery(tab,full,spec) end

		if parent then return tab end
		table.insert(win.Tabs,tab)
		if #win.Tabs == 1 then tab:Select() end
		return tab
	end

	connect(UIS.InputBegan,function(i)
		if Nexora._listening or UIS:GetFocusedTextBox() then return end
		for _,k in ipairs(Nexora.ToggleKeys) do
			if i.KeyCode == k then
				win:Toggle()
				return
			end
		end
	end)

	do
		local mb=o.MobileButton
		if mb==nil then mb='Auto' end
		local want=mb == true or type(mb) == "table"
		if mb == "Auto" then want=UIS.TouchEnabled and not UIS.KeyboardEnabled end
		if want then
			local cfg=type(mb) == "table" and mb or {}
			local bsize=cfg.Size or 48
			local half=bsize / 2
			local draggable=cfg.Draggable ~= false
			local mbtn=New("TextButton",{
				Name="MobileButton",AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(bsize,bsize),
				Position=cfg.Position or UDim2.new(1,-(half + 14),0.35,0),
				BackgroundColor3="$Accent",BackgroundTransparency=0.05,Text="",AutoButtonColor=false,
				Active=true,Visible=false,ZIndex=100,Parent=gui,
			},{ New("UICorner",{ CornerRadius=UDim.new(1,0) }),Stroke("Border",0.3) })
			local mic=Icon(mbtn,cfg.Icon or "menu",math.floor(bsize * 0.5),"OnAccent",{
				AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=101,
			})
			if not mic.Visible then
				mic:Destroy()
				mbtn.Text,mbtn.Font,mbtn.TextSize,mbtn.TextColor3="UI",T.FontBold,fs(14),T.OnAccent
			end
			win.MobileButton=mbtn

			local pressing,dragged,pressPos,startPos=false,false,nil,nil
			mbtn.InputBegan:Connect(function(i)
				if not isPress(i) then return end
				pressing,dragged=true,false
				pressPos=i.Position
				startPos=Vector2.new(mbtn.AbsolutePosition.X + half,mbtn.AbsolutePosition.Y + half)
				Tween(mbtn,{ BackgroundTransparency=0.3 },0.08)
			end)
			connect(UIS.InputChanged,function(i)
				if not (pressing and draggable and isMove(i)) then return end
				local d=i.Position - pressPos
				if dragged or d.Magnitude > 8 then
					dragged=true
					local s=gui.AbsoluteSize
					mbtn.Position=UDim2.fromOffset(
						math.clamp(startPos.X + d.X,half,math.max(half,s.X - half)),
						math.clamp(startPos.Y + d.Y,half,math.max(half,s.Y - half))
					)
				end
			end)
			connect(UIS.InputEnded,function(i)
				if not (pressing and isPress(i)) then return end
				pressing=false
				Tween(mbtn,{ BackgroundTransparency=0.05 },0.12)
				if not dragged then win:Toggle() end
			end)
		end
	end

	local function startup(preview)
		local ok,result=pcall(runLoading,gui,o.Title or o.Name or "Nexora",o.Loading,preview,o.Logo)
		if not gui.Parent then return end
		if not ok then warn("Loading screen error",result) end
		if not ok or result==false then Nexora:Destroy() return end
		if not preview and o.Autoload~=false then
			local name=Nexora:GetAutoload()
			if name and not Nexora:LoadConfig(name) then Nexora:Warning("Autoload failed",name) end
		end
		win._intro=nil
		
		local q=win._queued
		win._queued=nil
		win:Toggle(q==nil and (o.AutoShow~=false) or q)
	end
	function win:PreviewLoading()
		if self._intro or not gui.Parent then return end
		self._intro=true
		self.Visible=false
		main.Visible=false
		updateBlur()
		if self.MobileButton then self.MobileButton.Visible=false end
		task.spawn(startup,true)
	end
	task.defer(startup,false)
	return win
end

-- Profiles are versioned JSON data. Only registered options can be restored.
end
