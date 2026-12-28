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

function self:AddConfigManager(o)
		o=o or {}
		local lib=Nexora
		if self.Body then
			local layout=self.Body:FindFirstChildOfClass('UIListLayout')
			if layout then layout.Padding=UDim.new(0,5) end
		end
		local list=self:AddDropdown({Title=o.Title or "Config",Values=lib:ListConfigs()})
		local nameBox=self:AddTextbox({Title="New config",Placeholder="Profile name"})
		local status=self:AddLabel("")
		table.insert(lib._configLists,{list=list,status=status})
		lib:RefreshConfigs(lib:GetAutoload())
		local function result(ok,msg)
			if ok then lib:Success(msg,lib:StorageLabel())
			else lib:Error("Config action failed","Check the file and available storage.") end
		end
		local function action(title,fn)
			self:AddButton({Title=title,Icon=({["Load config"]="folder-open",["Update config"]="refresh-cw",["Set as autoload"]="star",["Delete config"]="x"})[title],Callback=function()
				local name=list:Get()
				if not name then lib:Warning("Select a config","Choose a saved profile first.") return end
				fn(name)
			end})
		end
		self:AddButton({Title="Save config",Icon="save",Callback=function()
			local name=lib:CreateConfig(nameBox:Get())
			if name then nameBox:Set("") end
			result(name,"Saved "..(name or ""))
		end})
		action("Load config",function(name) result(lib:LoadConfig(name),"Loaded "..name) end)
		action("Update config",function(name) result(lib:UpdateConfig(name),"Updated "..name) end)
		action("Set as autoload",function(name) result(lib:SetAutoload(name),"Autoload set to "..name) end)
		self:AddButton({Title="Clear autoload",Icon="minus",Callback=function()
			result(lib:SetAutoload(nil),"Autoload off")
		end})
		action("Delete config",function(name)
			self._ctx.win:Dialog({
				Title="Delete config?",Content="Remove "..name.." and its saved settings?",
				Buttons={{Title="Delete",Primary=true,Callback=function()
					result(lib:DeleteConfig(name),"Deleted "..name)
				end},{Title="Cancel"}},
			})
		end)
		return list
	end
	-- Obsidian controls accept either (flag, options) or an options table.
	if not self._obsidianCompat then
		self._obsidianCompat=true
		self.AddKeyPicker=self.AddKeybind
		local names={"AddToggle","AddSlider","AddDropdown","AddTextbox","AddInput","AddColorPicker","AddKeybind","AddKeyPicker","AddButton","AddLabel","AddTitle","AddParagraph","AddImage"}
		for _,methodName in ipairs(names) do
			local base=self[methodName]
			if base then
				self[methodName]=function(host,key,spec,...)
					local options
					if type(key)=="table" then
						options=table.clone(key)
					elseif type(key)=="string" and type(spec)=="table" then
						options=table.clone(spec)
						options.Flag=options.Flag or key
					elseif type(key)=="string" then
						options={Title=key,Callback=type(spec)=="function" and spec or nil}
					else
						options=type(spec)=="table" and table.clone(spec) or {}
					end
					options.Title=options.Title or options.Text or options.Name
					options.Callback=options.Callback or options.Func
					options.Description=options.Description or options.Tooltip
					if (methodName=="AddKeybind" or methodName=="AddKeyPicker") and type(options.Default)=="string" then
						options.Default=Enum.KeyCode[options.Default] or Enum.UserInputType[options.Default]
					end
					if methodName=="AddImage" then
						options.Title=options.Title or (type(key)=="string" and key)
						if options.Height==nil and typeof(options.Size)=="UDim2" then options.Height=options.Size.Y.Offset end
						if options.Fit==nil and options.ScaleType==Enum.ScaleType.Fit then options.Fit="Fit" end
						if options.Fit==nil and options.ScaleType==Enum.ScaleType.Stretch then options.Fit="Stretch" end
					end
					if methodName=="AddSlider" and options.Increment==nil and type(options.Rounding)=="number" then
						options.Increment=10^(-options.Rounding)
					end
					if methodName=="AddParagraph" and type(key)=="string" and type(spec)=="string" then
						options.Title=key
						options.Content=spec
					end
					local compat=options
					if methodName=="AddLabel" or methodName=="AddTitle" then options=options.Title or "" end
					local result=base(host,options,...)
					if type(result)=="table" then
						if type(compat)=="table" and result.Set and not result.SetValue then
							result.SetValue=function(item,value,silent) return item:Set(value,silent) end
							if result.Get then result.GetValue=function(item) return item:Get() end end
						end
						if methodName=="AddLabel" or methodName=="AddTitle" or methodName=="AddParagraph" then
							if result.Set and not result.SetText then
								result.SetText=function(item,...) return item:Set(...) end
							end
						end
						if methodName=="AddButton" then
							result.AddButton=function(_,buttonSpec,...)
								return host:AddButton(buttonSpec,...)
							end
						end
						if methodName=="AddToggle" or methodName=="AddButton" or methodName=="AddLabel" then
							result.AddKeyPicker=function(item,flag,pickerSpec)
								local pick=type(flag)=="table" and table.clone(flag) or type(pickerSpec)=="table" and table.clone(pickerSpec) or {}
								if type(flag)=="string" then pick.Flag=pick.Flag or flag end
								pick.Title=pick.Title or pick.Text or pick.Name or "Keybind"
								pick.Callback=pick.Callback or pick.Func
								if type(pick.Default)=="string" then pick.Default=Enum.KeyCode[pick.Default] or Enum.UserInputType[pick.Default] end
								if methodName=="AddToggle" and pick.SyncToggleState then
									local callback=pick.Callback
									pick.Callback=function(value,...)
										item:Set(value,true)
										if callback then callback(value,...) end
									end
								end
								if pick.NoUI then
									if pick.Default then Nexora:SetMenuKey(pick.Default) end
									local hidden={Value=pick.Default}
									function hidden:Set(value)
										self.Value=value
										if type(value)=="string" then self.Value=Enum.KeyCode[value] or Enum.UserInputType[value] end
										Nexora:SetMenuKey(self.Value)
									end
									function hidden:Get() return self.Value end
									function hidden:SetValue(value) return self:Set(value) end
									return hidden
								end
								return host:AddKeyPicker(pick.Flag or "Keybind",pick)
							end
						end
						if type(compat)=="table" and result.Set then
							function result:OnChanged(callback)
								local callbackField=(methodName=="AddKeybind" or methodName=="AddKeyPicker") and "ChangedCallback" or "Callback"
								local previous=compat[callbackField]
								compat[callbackField]=function(...)
									if previous then previous(...) end
									if callback then callback(...) end
								end
							end
						end
						if compat.Flag and methodName=="AddToggle" then Nexora.Toggles[compat.Flag]=result end
						local previous=getmetatable(result)
						local previousIndex=previous and previous.__index
						setmetatable(result,{__index=function(item,key)
							if key=="Value" and item.Get then return item:Get() end
							if type(previousIndex)=="function" then return previousIndex(item,key) end
							if type(previousIndex)=="table" then return previousIndex[key] end
						end})
					end
					return result
				end
			end
		end
	end
end
