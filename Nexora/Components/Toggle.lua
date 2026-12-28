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

function self:AddToggle(o)
		local h=hgt(o)
		local f=row(h)
		local hasBind=o.Keybind ~= nil or o.Bind == true
		local boxW=o.Style == "Switch" and 34 or 20
		local extraW=(o.Options ~= nil and 28 or 0) + (o.Color ~= nil and 28 or 0)
		local label=head(f,o,boxW + 14 + extraW + (hasBind and 100 or 0),h,true)
		local paintBox
		if o.Style == "Switch" then
			paintBox=Switch(right(f,34,18,{ BackgroundColor3="$Off" }))
		else
			paintBox=Checkbox(right(f,20,20,{ BackgroundColor3="$Card" }))
		end
		local obj,state={},false
		local function paint()
			paintBox(state)
			Tween(label,{ TextColor3=state and T.Text or T.Sub })
		end
		function obj:Set(v,silent)
			state=v and true or false
			paint()
			if o.Flag then Nexora.Flags[o.Flag]=state end
			if not silent then safe(o.Callback,state) end
		end
		function obj:Get() return state end
		New("TextButton",{ Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",Parent=f }).MouseButton1Click:Connect(function()
			obj:Set(not state)
		end)

		if hasBind then
			local key,listening=o.Keybind,false
			local mode=o.KeyMode or "Toggle"
			local cap=Keycap(f,{ Position=UDim2.new(1,-(4 + boxW + 10 + extraW),0,17) })
			local btn=New("TextButton",{
				AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-(4 + boxW + 10 + extraW),0,17),Size=UDim2.fromOffset(92,26),
				BackgroundTransparency=1,Text="",AutoButtonColor=false,ZIndex=2,Parent=f,
			})
			local function paintKey()
				cap.set(listening and "Press a key..." or keyName(key),listening)
			end
			local function setKey(k)
				key,listening=k,false
				Nexora._listening=false
				paintKey()
				if o.Flag then Nexora.Flags[o.Flag .. "_key"]=k end
			end
			function obj:SetKey(k) setKey(k) end
			function obj:GetKey() return key end
			btn.MouseButton1Click:Connect(function() listening=not listening Nexora._listening=listening paintKey() end)
			connect(UIS.InputBegan,function(i,gp)
				if listening then
					local t=i.UserInputType
					if t == Enum.UserInputType.Keyboard then
						setKey(i.KeyCode ~= Enum.KeyCode.Escape and i.KeyCode or nil)
					elseif t == Enum.UserInputType.MouseButton2 or t == Enum.UserInputType.MouseButton3 then
						setKey(t)
					end
					return
				end
				if gp or obj:IsLocked() or not bindMatch(i,key) then return end
				if mode == "Hold" then obj:Set(true) else obj:Set(not state) end
			end)
			connect(UIS.InputEnded,function(i)
				if mode == "Hold" and state and bindMatch(i,key) then obj:Set(false) end
			end)
			Nexora._keybinds=Nexora._keybinds or {}
			table.insert(Nexora._keybinds,{ name=TC(o.Title or o.Name or ""),frame=f,key=function() return key end,mode=function() return mode end,state=function() return state end })
			Nexora:_AddPaint(paintKey,f)
			if o.Flag then
				register(o.Flag .. "_key",{ Set=function(_,k) setKey(k) end,Get=function() return key end },key)
			end
			paintKey()
		end

		Nexora:_AddPaint(paint,f)
		register(o.Flag,obj,false)
		obj:Set(o.Default or false,true)
		if o.Color ~= nil or o.Options ~= nil then inlineExtras(f,o,obj,boxW) end
		lockable(f,o,obj)
		return obj
	end
end
