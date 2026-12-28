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

function self:AddProgress(o)
		local min,max=o.Min or 0,o.Max or 100
		local base=hgt(o)
		local f=row(base + 20)
		head(f,o,74,base)
		local val=Text(f,"",right(f,66,20,{
			TextSize=11,TextColor3="$Sub",TextXAlignment=Enum.TextXAlignment.Right,
		}))
		local bar=New("Frame",{
			AnchorPoint=Vector2.new(0,0.5),Position=UDim2.fromOffset(4,base + 6),Size=UDim2.new(1,-8,0,8),
			BackgroundColor3="$Off",ClipsDescendants=true,Parent=f,
		},{ Corner(4),Stroke("Border",0.3) })
		local fill=New("Frame",{
			Size=UDim2.fromScale(0,1),BackgroundColor3=o.Color or "$Accent",BorderSizePixel=0,Parent=bar,
		},{ Corner(4) })
		local obj,value={},min
		function obj:Set(v,silent)
			value=math.clamp(tonumber(v) or min,min,max)
			local a=(max == min) and 0 or (value - min) / (max - min)
			Tween(fill,{ Size=UDim2.fromScale(a,1) },o.Smooth == false and 0 or 0.3)
			if o.Suffix then
				val.Text=tostring(math.floor(value * 100 + 0.5) / 100) .. o.Suffix
			else
				val.Text=tostring(math.floor(a * 100 + 0.5)) .. "%"
			end
			if o.Flag then Nexora.Flags[o.Flag]=value end
			if not silent then safe(o.Callback,value) end
		end
		function obj:Get() return value end
		register(o.Flag,obj,min)
		obj:Set(o.Default or o.Value or min,true)
		return obj
	end
end
