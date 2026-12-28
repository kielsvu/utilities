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

function self:AddTitle(text)
		local l=Text(getParent(),TC(text),{ Size=UDim2.new(1,0,0,26),Font=T.FontBold,TextSize=15 })
		return { Set=function(_,s) l.Text=TC(s) end }
	end

function self:AddDivider()
		New("Frame",{ Size=UDim2.new(1,0,0,1),BackgroundColor3="$Border",BackgroundTransparency=0.3,BorderSizePixel=0,Parent=getParent() })
	end

function self:AddLabel(text)
		local l=Text(getParent(),text,{ Size=UDim2.new(1,0,0,20),TextColor3="$Sub",TextSize=12 })
		return { Set=function(_,s) l.Text=s end }
	end

function self:AddParagraph(o)
		local f=New("Frame",{
			Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3="$Element",Parent=getParent(),
		},{ Corner(5),Stroke("Border",0.3),Pad(12,10,12,12),List(4) })
		local title=Text(f,TC(o.Title or ""),{ Size=UDim2.new(1,0,0,18),Font=T.FontBold })
		local body=Text(f,o.Content or "",{
			Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,TextWrapped=true,
			TextColor3="$Sub",TextSize=12,TextYAlignment=Enum.TextYAlignment.Top,
		})
		return { Set=function(_,t,c) title.Text=t and TC(t) or title.Text body.Text=c or body.Text end }
	end
end
