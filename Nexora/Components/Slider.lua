-- Nexora UI V2 component module.
return function(ctx, self, getParent)
    local Nexora = ctx.Nexora
    local T = ctx.T
    local New = ctx.New
    local Corner = ctx.Corner
    local Stroke = ctx.Stroke
    local Pad = ctx.Pad
    local List = ctx.List
    local Tween = ctx.Tween
    local Text = ctx.Text
    local Icon = ctx.Icon
    local Badge = ctx.Badge
    local textWidth = ctx.textWidth
    local attachTip = ctx.attachTip
    local attachBadge = ctx.attachBadge
    local TC = ctx.TC
    local fs = ctx.fs
    local Spinner = ctx.Spinner
    local Keycap = ctx.Keycap
    local lockable = ctx.lockable
    local safe = ctx.safe
    local flashError = ctx.flashError
    local resolveIcon = ctx.resolveIcon
    local isPress = ctx.isPress
    local isMove = ctx.isMove
    local inside = ctx.inside
    local TS = ctx.TS
    local makeDrop = ctx.makeDrop
    local Switch = ctx.Switch
    local Checkbox = ctx.Checkbox
    local Elements = ctx.Elements
    local Players = ctx.Players
    local RunService = ctx.RunService
    local UIS = ctx.UIS
    local TextService = ctx.TextService
    local Scroller = ctx.Scroller
    local bindMatch = ctx.bindMatch
    local connect = ctx.connect
    local head = ctx.head
    local hgt = ctx.hgt
    local index = ctx.index
    local inlineExtras = ctx.inlineExtras
    local keyName = ctx.keyName
    local loadIcon = ctx.loadIcon
    local register = ctx.register
    local right = ctx.right
    local row = ctx.row
    local resolveImage = ctx.resolveImage
    local imageSrc = ctx.imageSrc
    local cacheHttpImage = ctx.cacheHttpImage

function self:AddSlider(o)
		local min,max,inc=o.Min or 0,o.Max or 100,o.Increment or 1
		local h=hgt(o)
		local f=row(h)
		local hasToggle=o.Toggle == true

		local barW=math.max(30,tonumber(o.BarWidth) or (hasToggle and 52 or 96))
		local barX=hasToggle and 48 or 8
		local label=head(f,o,barX + barW + 14 + 44 + 8,h)

		local val=New("TextBox",right(f,44,20,{
			Position=UDim2.new(1,-(barX + barW + 14),0,17),BackgroundTransparency=1,Text="",Font=T.Font,TextSize=12,
			TextColor3="$Text",TextXAlignment=Enum.TextXAlignment.Right,ClearTextOnFocus=false,ClipsDescendants=true,
		}))
		local bar=New("Frame",right(f,barW,5,{ BackgroundColor3="$Off",Position=UDim2.new(1,-barX,0,17) }),{ Corner(3) })
		local fill=New("Frame",{ Size=UDim2.fromScale(0,1),BackgroundColor3="$Accent",BorderSizePixel=0,Parent=bar },{ Corner(4) })
		local thumb=New("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(1,.5),Size=UDim2.fromOffset(12,12),BackgroundColor3="$Text",Parent=fill},{Corner(8)})
		local obj,value,dragging={},min,false
		function obj:Set(v,silent)
			v=math.clamp(math.floor(v / inc + 0.5) * inc,min,max)
			v=math.floor(v * 10000 + 0.5) / 10000
			value=v
			local a=(max == min) and 0 or (v - min) / (max - min)
			Tween(fill,{ Size=UDim2.fromScale(a,1) },0.06)
			val.Text=tostring(v) .. (o.Suffix or "")
			if o.Flag then Nexora.Flags[o.Flag]=v end
			if not silent then safe(o.Callback,v) end
		end
		function obj:Get() return value end

		local toggled=o.ToggleDefault == true
		local paintSw
		local function paintToggle()
			if not hasToggle then return end
			paintSw(toggled)
			Tween(fill,{ BackgroundTransparency=toggled and 0 or 0.65 })
			Tween(val,{ TextTransparency=toggled and 0 or 0.4 })
		end
		local tflag=o.ToggleFlag or (o.Flag and (o.Flag .. "_enabled"))
		function obj:SetToggle(v,silent)
			toggled=v and true or false
			paintToggle()
			if tflag then Nexora.Flags[tflag]=toggled end
			if not silent then safe(o.ToggleCallback,toggled) end
		end
		function obj:GetToggle() return toggled end
		if hasToggle then
			paintSw=Switch(right(f,34,18,{ BackgroundColor3="$Off" }))
			New("TextButton",{
				AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-2,0,17),Size=UDim2.fromOffset(42,28),
				BackgroundTransparency=1,Text="",Parent=f,
			}).MouseButton1Click:Connect(function() obj:SetToggle(not toggled) end)
			Nexora:_AddPaint(paintToggle,f)
			if tflag then
				register(tflag,{ Set=function(_,v,silent) obj:SetToggle(v,silent) end,Get=function() return toggled end },toggled)
			end
		end

		local fineF=o.FineFactor or 0.1
		local fine,anchorX,anchorV=false,0,0
		local function fromMouse(x)
			if UIS:IsKeyDown(Enum.KeyCode.LeftControl) or UIS:IsKeyDown(Enum.KeyCode.RightControl) then
				if not fine then fine,anchorX,anchorV=true,x,value end
				obj:Set(anchorV + (x - anchorX) / bar.AbsoluteSize.X * (max - min) * fineF)
			else
				fine=false
				obj:Set(min + (max - min) * math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X,0,1))
			end
		end
		local resetTo=o.Default or min
		local hit=New("TextButton",{
			AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-(barX - 2),0,17),Size=UDim2.fromOffset(barW + 12,28),
			BackgroundTransparency=1,Text="",Parent=f,
		})
		local preferred=barW
		local function fitBar()
			local width=f.AbsoluteSize.X
			barW=math.max(32,math.min(preferred,width-150-barX))
			bar.Size=UDim2.fromOffset(barW,5)
			hit.Size=UDim2.fromOffset(barW+10,28)
			label.Size=UDim2.new(1,-(barX+barW+60),0,label.Size.Y.Offset)
			val.Position=UDim2.new(1,-(barX+barW+12),0,17)
		end
		f:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitBar)
		fitBar()
		hit.MouseEnter:Connect(function() Tween(thumb,{Size=UDim2.fromOffset(15,15)},.1) end)
		hit.MouseLeave:Connect(function() Tween(thumb,{Size=UDim2.fromOffset(12,12)},.1) end)
		hit.InputBegan:Connect(function(i) if isPress(i) then dragging,fine=true,false fromMouse(i.Position.X) end end)

		hit.MouseButton2Click:Connect(function() obj:Set(resetTo) end)
		val.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton2 then val:ReleaseFocus() obj:Set(resetTo) end
		end)
		val.Focused:Connect(function()
			val.Text=tostring(value)
			Tween(val,{ TextColor3=T.Text },0.1)
			task.defer(function() val.SelectionStart=1 val.CursorPosition=#val.Text + 1 end)
		end)
		val.FocusLost:Connect(function()
			Tween(val,{ TextColor3=T.Sub },0.1)
			local n=tonumber(val.Text:gsub(",","."):match("-?%d+%.?%d*"))
			if n then obj:Set(n) else obj:Set(value,true) end
		end)
		connect(UIS.InputChanged,function(i) if dragging and (i==dragging or i.UserInputType==Enum.UserInputType.MouseMovement and dragging.UserInputType==Enum.UserInputType.MouseButton1) then fromMouse(i.Position.X) end end)
		connect(UIS.InputEnded,function(i) if isPress(i) then dragging=false end end)
		register(o.Flag,obj,min)
		obj:Set(o.Default or min,true)
		obj:SetToggle(toggled,true)
		lockable(f,o,obj,nil,function(l) val.TextEditable=not l end)
		return obj
	end
end
