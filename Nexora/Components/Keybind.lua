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

function self:AddKeybind(o)
		local h=hgt(o)
		local f=row(h)
		head(f,o,108,h)
		local mode=o.Mode or "Press"
		local key,listening,state=o.Default,false,false
		local cap=Keycap(f,{ Position=UDim2.new(1,-4,0,17) })
		local btn=New("TextButton",right(f,100,26,{
			BackgroundTransparency=1,Text="",AutoButtonColor=false,ZIndex=2,
		}))
		local obj={}
		local function paint()
			cap.set(listening and "Press a key..." or keyName(key),listening)
		end

		function obj:Set(k)
			key=k listening=false Nexora._listening=false paint()
			if o.Flag then Nexora.Flags[o.Flag]=k end
			if o.MenuKey then Nexora:SetMenuKey(k) end
		end
		function obj:Get() return key end
		function obj:GetState() return state end
		btn.MouseButton1Click:Connect(function()
			listening=not listening
			Nexora._listening=listening
			paint()
		end)
		connect(UIS.InputBegan,function(i,gp)
			if listening then
				local t=i.UserInputType
				if t == Enum.UserInputType.Keyboard then
					obj:Set(i.KeyCode ~= Enum.KeyCode.Escape and i.KeyCode or nil)
					safe(o.ChangedCallback,key)
				elseif o.MenuKey then

				elseif t == Enum.UserInputType.MouseButton2 or t == Enum.UserInputType.MouseButton3 then
					obj:Set(t)
					safe(o.ChangedCallback,key)
				end
				return
			end
			if gp or o.MenuKey or obj:IsLocked() or not bindMatch(i,key) then return end
			if mode == "Hold" then
				state=true safe(o.Callback,true)
			elseif mode == "Toggle" then
				state=not state safe(o.Callback,state)
			else
				safe(o.Callback,key)
			end
		end)
		connect(UIS.InputEnded,function(i)
			if mode == "Hold" and state and bindMatch(i,key) then state=false safe(o.Callback,false) end
		end)
		Nexora:_AddPaint(paint,f)
		if not o.MenuKey then
			Nexora._keybinds=Nexora._keybinds or {}
			table.insert(Nexora._keybinds,{ name=TC(o.Title or o.Name or ""),frame=f,key=function() return key end,mode=function() return mode end,state=function() return state end })
		end
		register(o.Flag,obj,key)
		paint()
		if o.MenuKey then Nexora:SetMenuKey(key) end
		lockable(f,o,obj)
		return obj
	end
end
