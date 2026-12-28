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

function self:AddTabs(o)
		local names,opts={},{}
		if type(o) == "table" then
			if o.Tabs then names,opts=o.Tabs,o elseif o[1] then names=o else opts=o end
		end
		local ctx=self._ctx
		local holder=New("Frame",{
			Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=getParent(),
		},{ List(8) })
		local bar=New("Frame",{
			Size=UDim2.new(1,0,0,34),BackgroundColor3="$Element",LayoutOrder=1,Parent=holder,
		},{ Corner(6),Stroke("Border",0.3),Pad(3,3,3,3) })
		local slider=New("Frame",{ BackgroundColor3="$Hover",BorderSizePixel=0,ZIndex=1,Parent=bar },{ Corner(4) })
		local buttons=New("Frame",{
			Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=2,Parent=bar,
		},{ New("UIListLayout",{ FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder }) })

		local tabs={ Pages={},_list={},_by={} }
		local current
		local function choose(t,instant)
			if not t then return end
			Nexora._toggleDrop(nil)
			current=t
			for _,x in ipairs(tabs._list) do
				x.page.Visible=x == t
				Tween(x.label,{ TextColor3=x == t and T.Accent or T.Sub })
			end
			Tween(slider,{ Position=UDim2.new((t.index - 1) / #tabs._list,0,0,0) },instant and 0 or 0.18)
		end
		local function relayout()
			local n=#tabs._list
			for _,t in ipairs(tabs._list) do
				t.button.Size=UDim2.new(1 / n,0,1,0)
			end
			slider.Size=UDim2.new(1 / n,0,1,0)
			if current then slider.Position=UDim2.new((current.index - 1) / n,0,0,0) end
		end
		Nexora:_AddPaint(function()
			for _,t in ipairs(tabs._list) do t.label.TextColor3=t == current and T.Accent or T.Sub end
		end,bar)

		function tabs:AddTab(name)
			name=tostring(name)
			local page={}
			local btn=New("TextButton",{
				Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",AutoButtonColor=false,
				LayoutOrder=#tabs._list + 1,Parent=buttons,
			})
			local label=Text(btn,TC(name),{
				Size=UDim2.fromScale(1,1),TextXAlignment=Enum.TextXAlignment.Center,TextSize=12,Font=T.FontBold,
				TextColor3=T.Sub,TextTruncate=Enum.TextTruncate.AtEnd,
			})
			local pf=New("Frame",{
				Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
				Visible=false,LayoutOrder=2,Parent=holder,
			},{ List(6) })
			local t={ button=btn,label=label,page=pf,index=#tabs._list + 1,name=name }
			if ctx then
				page._ctx={
					win=ctx.win,tab=ctx.tab,tabName=ctx.tabName,
					section=(ctx.section and (ctx.section .. " > ") or "") .. name,
					reveal=function()
						local changed=ctx.reveal and ctx.reveal()
						choose(t)
						return changed
					end,
				}
			end
			page.Frame=pf
			Elements(page,function() return pf end)
			table.insert(tabs._list,t)
			tabs._by[name]=t
			tabs.Pages[name]=page
			btn.MouseButton1Click:Connect(function() choose(t) end)
			relayout()
			if not current or opts.Default == name then choose(t,true) end
			return page
		end

		function tabs:Select(x)
			choose(type(x) == "number" and tabs._list[x] or tabs._by[x])
		end
		function tabs:Get() return current and current.name or nil end

		for _,n in ipairs(names) do tabs:AddTab(n) end
		return tabs
	end
end
