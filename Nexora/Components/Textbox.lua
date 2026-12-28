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

function self:AddTextbox(o)
		local h=hgt(o)
		local f=row(h)
		head(f,o,126,h)

		local st=Stroke("Border",0.3)
		local frame=New("Frame",right(f,112,26,{ BackgroundColor3="$Element" }),{ Corner(4),st })
		local box=New("TextBox",{
			Position=UDim2.fromOffset(8,0),Size=UDim2.new(1,-16,1,0),BackgroundTransparency=1,
			Text=o.Default or "",PlaceholderText=o.Placeholder or "Type here",PlaceholderColor3="$Sub",
			TextColor3="$Text",Font=T.Font,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,
			ClearTextOnFocus=false,ClipsDescendants=true,TextWrapped=false,Parent=frame,
		})
		box.Focused:Connect(function() Tween(st,{ Color=T.Accent,Transparency=0 }) end)
		box.FocusLost:Connect(function(enter)
			Tween(st,{ Color=T.Border,Transparency=0.3 })
			if o.Numeric then box.Text=tostring(tonumber(box.Text) or "") end
			if o.Flag then Nexora.Flags[o.Flag]=box.Text end
			if o.Finished == false or enter then safe(o.Callback,box.Text,enter) end
		end)
		local obj={}
		function obj:Set(s,silent) box.Text=s if o.Flag then Nexora.Flags[o.Flag]=s end if not silent then safe(o.Callback,s,false) end end
		function obj:Get() return box.Text end
		register(o.Flag,obj,box.Text)
		lockable(f,o,obj,nil,function(l) box.TextEditable=not l end)
		return obj
	end
	self.AddInput=self.AddTextbox
end
