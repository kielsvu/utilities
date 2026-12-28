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

function self:AddNumberInput(o)
		local min,max,inc=o.Min or 0,o.Max or 100,o.Increment or 1
		local h=hgt(o)
		local f=row(h)
		head(f,o,150,h)
		local frame=New("Frame",right(f,132,26,{ BackgroundColor3="$Element" }),{ Corner(4),Stroke("Border",0.3) })
		local function stepper(text,pos)
			local b=New("TextButton",{
				Position=pos,Size=UDim2.fromOffset(26,26),BackgroundTransparency=1,Text=text,
				Font=T.FontBold,TextSize=15,TextColor3="$Sub",AutoButtonColor=false,Parent=frame,
			})
			b.MouseEnter:Connect(function() Tween(b,{ TextColor3=T.Accent },0.1) end)
			b.MouseLeave:Connect(function() Tween(b,{ TextColor3=T.Sub },0.1) end)
			return b
		end
		local minus=stepper("-",UDim2.fromOffset(0,0))
		local plus=stepper("+",UDim2.new(1,-26,0,0))
		local box=New("TextBox",{
			Position=UDim2.fromOffset(26,0),Size=UDim2.new(1,-52,1,0),BackgroundTransparency=1,Text="",
			Font=T.Font,TextSize=11,TextColor3="$Text",ClearTextOnFocus=false,ClipsDescendants=true,Parent=frame,
		})
		local obj,value,gen={},min,0
		function obj:Set(v,silent)
			v=math.clamp(math.floor((tonumber(v) or min) / inc + 0.5) * inc,min,max)
			v=math.floor(v * 10000 + 0.5) / 10000
			value=v
			box.Text=tostring(v) .. (o.Suffix or "")
			if o.Flag then Nexora.Flags[o.Flag]=v end
			if not silent then safe(o.Callback,v) end
		end
		function obj:Get() return value end
		local function stepSize()
			return inc * (UIS:IsKeyDown(Enum.KeyCode.LeftShift) and 10 or 1)
		end
		local function press(dir)
			if obj:IsLocked() then return end
			gen=gen + 1
			local my=gen
			obj:Set(value + dir * stepSize())
			task.spawn(function()
				task.wait(0.4)
				while gen == my and f.Parent do
					obj:Set(value + dir * stepSize())
					task.wait(0.06)
				end
			end)
		end
		minus.InputBegan:Connect(function(i) if isPress(i) then press(-1) end end)
		plus.InputBegan:Connect(function(i) if isPress(i) then press(1) end end)
		connect(UIS.InputEnded,function(i) if isPress(i) then gen=gen + 1 end end)
		box.Focused:Connect(function() box.Text=tostring(value) end)
		box.FocusLost:Connect(function()
			local n=tonumber((box.Text:gsub(",","."):match("-?%d+%.?%d*")))
			if n then obj:Set(n) else obj:Set(value,true) end
		end)
		register(o.Flag,obj,min)
		obj:Set(o.Default or min,true)
		lockable(f,o,obj,nil,function(l) box.TextEditable=not l end)
		return obj
	end
end
