--[[
Nexora UI | Adapted from NextUI v1.3.5 by Len
MIT License

Copyright (c) 2026 Len

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

Lucide asset references from Fluent
MIT License

Copyright (c) 2023 dawid

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

ISC License

Copyright (c) 2026 Lucide Icons and Contributors

Permission to use, copy, modify, and/or distribute this software for any
purpose with or without fee is hereby granted, provided that the above
copyright notice and this permission notice appear in all copies.

THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES
WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF
MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR
ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN
ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF
OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.

---

The following Lucide icons are derived from the Feather project:

airplay, alert-circle, alert-octagon, alert-triangle, aperture, arrow-down-circle, arrow-down-left, arrow-down-right, arrow-down, arrow-left-circle, arrow-left, arrow-right-circle, arrow-right, arrow-up-circle, arrow-up-left, arrow-up-right, arrow-up, at-sign, calendar, cast, check, chevron-down, chevron-left, chevron-right, chevron-up, chevrons-down, chevrons-left, chevrons-right, chevrons-up, circle, clipboard, clock, code, columns, command, compass, corner-down-left, corner-down-right, corner-left-down, corner-left-up, corner-right-down, corner-right-up, corner-up-left, corner-up-right, crosshair, database, divide-circle, divide-square, dollar-sign, download, external-link, feather, frown, hash, headphones, help-circle, info, italic, key, layout, life-buoy, link-2, link, loader, lock, log-in, log-out, maximize, meh, minimize, minimize-2, minus-circle, minus-square, minus, monitor, moon, more-horizontal, more-vertical, move, music, navigation-2, navigation, octagon, pause-circle, percent, plus-circle, plus-square, plus, power, radio, rss, search, server, share, shopping-bag, sidebar, smartphone, smile, square, table-2, tablet, target, terminal, trash-2, trash, triangle, tv, type, upload, x-circle, x-octagon, x-square, x, zoom-in, zoom-out

The MIT License (MIT) (for the icons listed above)

Copyright (c) 2013-present Cole Bemis

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

]]

local UIS=game:GetService("UserInputService")
local TS=game:GetService("TweenService")
local Players=game:GetService("Players")

local RunService=game:GetService("RunService")
local TextService=game:GetService("TextService")

local function C(r,g,b) return Color3.fromRGB(r,g,b) end

local DEFAULT_LOGO="nexora"

local ThemeEnvironment = (getgenv and getgenv()) or _G
local ThemeData = ThemeEnvironment.__NEXORA_THEME_DATA
local function validThemeData(value)
    return type(value) == "table" and type(value.Themes) == "table" and type(value.Order) == "table"
end

if not validThemeData(ThemeData) and type(loadstring) == "function" then
    local ok, result = pcall(function()
        local source = game:HttpGet("https://raw.githubusercontent.com/Peliy11/Nexora-Ui-Lib/main/legacy/v2/Theme.lua")
        local chunk = loadstring(source)
        assert(type(chunk) == "function", "Theme.lua could not be compiled")
        return chunk()
    end)
    if ok and validThemeData(result) then
        ThemeData = result
        ThemeEnvironment.__NEXORA_THEME_DATA = result
    end
end

if not validThemeData(ThemeData) then
    error("Nexora UI V2: Theme.lua could not be loaded. Load Theme.lua before Library.lua or use Loader.lua.", 0)
end
local Themes = ThemeData.Themes
local ThemeOrder = ThemeData.Order

local MODULE_BASE = "https://raw.githubusercontent.com/Peliy11/Nexora-Ui-Lib/main/legacy/v2/"
local CORE_NAMES = { "Animation", "Connections", "Images", "Input", "Utility", "Window" }
local COMPONENT_NAMES = { "Basic", "Button", "Toggle", "Slider", "NumberInput", "Dropdown", "Textbox", "Keybind", "ColorPicker", "RangeSlider", "MultiSelect", "Progress", "Image", "Tabs", "ConfigManager" }

local function loadModuleSet(folder, names)
    local loaded = {}
    assert(type(loadstring) == "function", "loadstring is required to load Nexora V2 modules")
    for _, name in ipairs(names) do
        local source = game:HttpGet(MODULE_BASE .. folder .. "/" .. name .. ".lua")
        local chunk = loadstring(source)
        assert(type(chunk) == "function", "Unable to compile Nexora module: " .. folder .. "/" .. name)
        loaded[name] = chunk()
    end
    return loaded
end

local function hasModules(loaded, names)
    if type(loaded) ~= "table" then return false end
    for _, name in ipairs(names) do
        if type(loaded[name]) ~= "function" then return false end
    end
    return true
end

local CoreModules = ThemeEnvironment.__NEXORA_CORE
if not hasModules(CoreModules, CORE_NAMES) then
    local ok, result = pcall(loadModuleSet, "Core", CORE_NAMES)
    if ok then
        CoreModules = result
        ThemeEnvironment.__NEXORA_CORE = result
    end
end

local ComponentModules = ThemeEnvironment.__NEXORA_COMPONENTS
if not hasModules(ComponentModules, COMPONENT_NAMES) then
    local ok, result = pcall(loadModuleSet, "Components", COMPONENT_NAMES)
    if ok then
        ComponentModules = result
        ThemeEnvironment.__NEXORA_COMPONENTS = result
    end
end

if not hasModules(CoreModules, CORE_NAMES) then
    error("Nexora UI V2: Core modules failed to load. Use Loader.lua or include the Core folder.", 0)
end
if not hasModules(ComponentModules, COMPONENT_NAMES) then
    error("Nexora UI V2: Component modules failed to load. Use Loader.lua or include the Components folder.", 0)
end

local artwork={}
local pictures={}
for i,name in ipairs({"Alpine","Ember","Lunar","Aurora"}) do
	local item={Title=name,Image="rbxassetid://80379644815216",Offset=Vector2.new((i-1)%2*512+2,math.floor((i-1)/2)*256+2),Size=Vector2.new(508,252),Color=Themes[name].Side}
	artwork[name]=item
	pictures[i]=item
end
local Nexora={
	Version="2.3.1",
	Flags={},
	Options={},
	Toggles={},
	KeybindFrame={Visible=false},
	ThemeName="Dusk",
	ThemeOrder=table.clone(ThemeOrder),
	ToggleKeys={ Enum.KeyCode.Insert,Enum.KeyCode.RightShift },

	Windows={},
	_conns={},_glass={},_glassLayers={},_binds={},_paints={},_drops={},_configLists={},_tips={},_index={},_scrollers={},
	TipLength=16,
	ButtonTipLength=22,
	TitleCase=false,
	TextScale=1.12,
	ThemeSweep=true,
	BlurMode="Screen",
	BlurSize=16,
	_wipes={},
}

-- Obsidian-style percentage scaling used by migrated settings menus.
function Nexora:SetDPIScale(percent)
	local multiplier=math.clamp((tonumber(percent) or 100)/100,0.5,2)
	for _,window in ipairs(self.Windows) do
		if window._scale then window._scale.Scale=multiplier end
	end
	self.DPIScale=math.round(multiplier*100)
	return self.DPIScale
end

local TitleSmall={
	a=true,an=true,the=true,["and"]=true,but=true,["or"]=true,nor=true,["for"]=true,so=true,yet=true,
	as=true,at=true,by=true,["in"]=true,of=true,off=true,on=true,per=true,to=true,up=true,
	via=true,vs=true,["if"]=true,
}
local function TC(s)
	s=tostring(s == nil and "" or s)
	if Nexora.TitleCase == false then return s end
	local total=0
	for _ in s:gmatch("%S+") do total=total + 1 end
	local n,force=0,true
	return (s:gsub("%S+",function(w)
		n=n + 1
		local must=force or n == total
		force=w:find("[:?!]$") ~= nil
		if w:find("://",1,true) or w:find("@",1,true) or w:find("%a%.%a") then return w end
		local idx=0
		local slash=w:find("/",1,true) ~= nil
		return (w:gsub("[^%-/]+",function(part)
			idx=idx + 1
			if part:find("%u") then return part end
			local pre,c,rest=part:match("^(%p*)(%l)(.*)$")
			if not pre then return part end
			local core=part:lower():gsub("[^%a]","")
			if TitleSmall[core] and not (slash or (must and idx == 1)) then return part end
			return pre .. c:upper() .. rest
		end))
	end))
end

local T={ Font=Enum.Font.BuilderSansMedium,FontBold=Enum.Font.BuilderSansBold,FontBlack=Enum.Font.BuilderSansExtraBold }
for k,v in pairs(Themes.Dusk) do T[k]=v end
T.OnAccent=Themes.Dusk.OnAccent
Nexora.Theme=T

local GLASS_KEYS={ Window=true,Side=true,Panel=true,Card=true,Element=true }
local Lighting=game:GetService("Lighting")
local GuiService=game:GetService("GuiService")

local GLASS={ Window=0.16,Side=0.26,Panel=0.34,Card=0.32,Element=0.38,Popup=0.1 }
local glassOn=false

local function glassAlpha(key,base)
	base=base or 0
	local g=T.Glass
	if key == "Hide" then return g and 1 or base end
	if not g or not g[key] then return base end
	return base + (1 - base) * g[key]
end
Nexora.GlassAlpha=glassAlpha

local blurDOF

local function stopBlur()

	local fx=blurDOF
	blurDOF=nil

	if fx then
		local prop=fx:IsA("BlurEffect") and "Size" or "NearIntensity"
		pcall(function() TS:Create(fx,TweenInfo.new(0.2,Enum.EasingStyle.Quad),{ [prop]=0 }):Play() end)
		task.delay(0.25,function() pcall(function() fx:Destroy() end) end)
	end
end

local function startBlur()
	if blurDOF then return end

		local fx=Instance.new("BlurEffect")
		fx.Name="Nexora_Blur"
		fx.Size=0
		pcall(function() fx.Parent=Lighting end)
		blurDOF=fx
		TS:Create(fx,TweenInfo.new(0.25,Enum.EasingStyle.Quad),{ Size=Nexora.BlurSize or 16 }):Play()

end

local function updateBlur()
	local want=false
	if glassOn and Nexora.GlassBlur == true then
		for _,w in ipairs(Nexora.Windows) do
			if w.Visible and w._main and w._main.Parent then want=true break end
		end
	end
	if want then startBlur() else stopBlur() end
end
Nexora.UpdateBlur=updateBlur

function Nexora:SetBlurSize(v)
	self.BlurSize=math.clamp(tonumber(v) or 16,0,56)
	if blurDOF and blurDOF:IsA("BlurEffect") then blurDOF.Size=self.BlurSize end
end

function Nexora:SetGlassBlur(v)
	self.GlassBlur=v and true or false
	updateBlur()
end

local IconAssets={
	["nexora"]="rbxassetid://116061967761553",
	["activity"]="rbxassetid://10709752035",
	["align-justify"]="rbxassetid://10709759610",
	["aperture"]="rbxassetid://10709761813",
	["bell"]="rbxassetid://10709775704",
	["bookmark"]="rbxassetid://10709782154",
	["box"]="rbxassetid://10709782497",
	["camera"]="rbxassetid://10709789686",
	["check"]="rbxassetid://10709790644",
	["check-circle"]="rbxassetid://10709790387",
	["chevron-down"]="rbxassetid://10709790948",
	["chevron-right"]="rbxassetid://10709791437",
	["circle"]="rbxassetid://10709798174",
	["circle-dot"]="rbxassetid://10709797837",
	["clock"]="rbxassetid://10709805144",
	["cloud"]="rbxassetid://10709806740",
	["cloud-sun"]="rbxassetid://10709806631",
	["code"]="rbxassetid://10709810463",
	["compass"]="rbxassetid://10709811445",
	["contrast"]="rbxassetid://10709811939",
	["crosshair"]="rbxassetid://10709818534",
	["droplet"]="rbxassetid://10723344432",
	["eye"]="rbxassetid://10723346959",
	["film"]="rbxassetid://10723374981",
	["fingerprint"]="rbxassetid://10723375250",
	["focus"]="rbxassetid://10723377537",
	["folder-open"]="rbxassetid://10723386277",
	["grid"]="rbxassetid://10723404936",
	["headphones"]="rbxassetid://10723406165",
	["image"]="rbxassetid://10723415040",
	["info"]="rbxassetid://10723415903",
	["keyboard"]="rbxassetid://10723416765",
	["layers"]="rbxassetid://10723424505",
	["layout-dashboard"]="rbxassetid://10723424646",
	["link"]="rbxassetid://10723426722",
	["menu"]="rbxassetid://10734887784",
	["message-square"]="rbxassetid://10734888228",
	["minus"]="rbxassetid://10734896206",
	["monitor"]="rbxassetid://10734896881",
	["moon"]="rbxassetid://10734897102",
	["move"]="rbxassetid://10734900011",
	["music"]="rbxassetid://10734905958",
	["palette"]="rbxassetid://10734910430",
	["pen-tool"]="rbxassetid://10734919503",
	["play"]="rbxassetid://10734923549",
	["refresh-cw"]="rbxassetid://10734933222",
	["rotate-ccw"]="rbxassetid://10734940376",
	["save"]="rbxassetid://10734941499",
	["search"]="rbxassetid://10734943674",
	["settings"]="rbxassetid://10734950309",
	["sidebar"]="rbxassetid://10734954301",
	["sliders"]="rbxassetid://10734963400",
	["sliders-horizontal"]="rbxassetid://10734963191",
	["star"]="rbxassetid://10734966248",
	["sun"]="rbxassetid://10734974297",
	["sun-moon"]="rbxassetid://10734973999",
	["table"]="rbxassetid://10734976230",
	["user"]="rbxassetid://10747373176",
	["volume-2"]="rbxassetid://10747375679",
	["wand-2"]="rbxassetid://10747376349",
	["wind"]="rbxassetid://10747382750",
	["x"]="rbxassetid://10747384394",
	-- Expanded Lucide asset IDs from https://github.com/Snxdfer/Roblox-UI-Libraries/blob/main/rbxassetidIcons.lua
	["accessibility"]="rbxassetid://10709751939",
	["air-vent"]="rbxassetid://10709752131",
	["bell-ring"]="rbxassetid://10709775560",
	["bot"]="rbxassetid://10709782230",
	["building-2"]="rbxassetid://10709782939",
	["calendar"]="rbxassetid://10709789505",
	["calendar-check"]="rbxassetid://10709783474",
	["calendar-clock"]="rbxassetid://10709783577",
	["calendar-days"]="rbxassetid://10709783673",
	["car"]="rbxassetid://10709789810",
	["clipboard-check"]="rbxassetid://10709798443",
	["clipboard-list"]="rbxassetid://10709798792",
	["clock-3"]="rbxassetid://10709803989",
	["code-2"]="rbxassetid://10709807111",
	["copy"]="rbxassetid://10709812159",
	["database"]="rbxassetid://10709818996",
	["download"]="rbxassetid://10723344270",
	["file-check-2"]="rbxassetid://10723356100",
	["file-cog"]="rbxassetid://10723356830",
	["file-plus-2"]="rbxassetid://10723365766",
	["filter"]="rbxassetid://10723375128",
	["flag"]="rbxassetid://10723375890",
	["folder-cog"]="rbxassetid://10723385213",
	["gamepad-2"]="rbxassetid://10723395215",
	["gauge"]="rbxassetid://10723395708",
	["globe"]="rbxassetid://10723404337",
	["globe-2"]="rbxassetid://10723398002",
	["home"]="rbxassetid://10723407389",
	["image-plus"]="rbxassetid://10723414827",
	["landmark"]="rbxassetid://10723417608",
	["list-checks"]="rbxassetid://10734884548",
	["map-pin"]="rbxassetid://10734886004",
	["message-circle"]="rbxassetid://10734888000",
	["mouse-pointer-2"]="rbxassetid://10734898194",
	["network"]="rbxassetid://10734906975",
	["paintbrush"]="rbxassetid://10734910187",
	["rocket"]="rbxassetid://10734934585",
	["scan"]="rbxassetid://10734942565",
	["swords"]="rbxassetid://10734975692",
	["settings-2"]="rbxassetid://10734950020",
	["shield-check"]="rbxassetid://10734951367",
	["tag"]="rbxassetid://10734976528",
	["timer"]="rbxassetid://10734984606",
	["trash-2"]="rbxassetid://10747362241",
	["upload"]="rbxassetid://10747366434",
	["user-check"]="rbxassetid://10747371901",
	["user-cog"]="rbxassetid://10747372167",
	["users"]="rbxassetid://10747373426",
	["wifi"]="rbxassetid://10747382504",
	["wrench"]="rbxassetid://10747383470",
}
Nexora.Icons=IconAssets
function Nexora:RegisterIcon(name,asset)
	if type(name)~="string" or name=="" then return false end
	local key=string.lower(name):gsub("^lucide%-",""):gsub("_","-")
	if type(asset)=="number" then asset="rbxassetid://"..tostring(math.floor(asset)) end
	if type(asset)~="string" then return false end
	local valid=asset:match("^rbxassetid://%d+$") or asset:match("^rbxthumb://") or asset:match("^rbxasset://")
	if not valid then return false end
	IconAssets[key]=asset
	return true
end
local function resolveIcon(name)
	if type(name)=="number" then return "rbxassetid://"..name end
	if type(name)~="string" then return end
	if name:match("^rbxasset") or name:match("^rbxthumb:") then return name end
	return IconAssets[name:gsub("^lucide%-","")] or IconAssets["circle"]
end
function Nexora:GetIcon(name) return resolveIcon(name) end

local function fs(n) return math.floor(n * (Nexora.TextScale or 1) + 0.5) end

local function New(class,props,kids)
	local o=Instance.new(class)
	local raw=props and props.RawSize
	for k,v in pairs(props or {}) do
		if k == "RawSize" or k == "GlassKey" then
		elseif k == "TextSize" and type(v) == "number" and not raw then
			o[k]=fs(v)
		elseif type(v) == "string" and v:sub(1,1) == "$" and k:find("Color") then
			local key=v:sub(2)
			o[k]=T[key]
			table.insert(Nexora._binds,{ o,k,key })
		else
			o[k]=v
		end
	end
	for _,c in ipairs(kids or {}) do c.Parent=o end
	local bg=props and props.BackgroundColor3
	if type(bg) == "string" and bg:sub(1,1) == "$" and o:IsA("GuiObject") and o.BackgroundTransparency < 1 then
		local key=props.GlassKey or bg:sub(2)
		if GLASS_KEYS[key] or key == "Popup" or key == "Hide" then
			local base=o.BackgroundTransparency
			table.insert(Nexora._glass,{ o,base,key })
			if T.Glass then o.BackgroundTransparency=glassAlpha(key,base) end
		end
	end
	return o
end

local function Corner(r) return New("UICorner",{ CornerRadius=UDim.new(0,r <= 2 and r or math.floor(r * 1.5 + 0.5)) }) end
local function Stroke(key,t)
	return New("UIStroke",{ Color="$" .. (key or "Border"),Transparency=t or 0,ApplyStrokeMode=Enum.ApplyStrokeMode.Border })
end

local function GlassLayer(parent,key,patches)
	local group=New("CanvasGroup",{
		Name="GlassLayer",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,
		ZIndex=0,Visible=T.Glass ~= nil,GroupTransparency=T.Glass and T.Glass[key] or 1,Parent=parent,
	})
	New("Frame",{
		Size=UDim2.fromScale(1,1),BackgroundColor3="$" .. key,GlassKey="Solid",BorderSizePixel=0,Parent=group,
	},{ Corner(8) })
	for _,p in ipairs(patches) do
		p.BackgroundColor3,p.GlassKey,p.BorderSizePixel,p.Parent="$" .. key,"Solid",0,group
		New("Frame",p)
	end
	table.insert(Nexora._glassLayers,{ group,key })
	return group
end

local function List(pad)
	return New("UIListLayout",{ Padding=UDim.new(0,pad or 0),SortOrder=Enum.SortOrder.LayoutOrder })
end
local function Pad(l,t,r,b)
	return New("UIPadding",{ PaddingLeft=UDim.new(0,l),PaddingTop=UDim.new(0,t),PaddingRight=UDim.new(0,r),PaddingBottom=UDim.new(0,b) })
end

local Tween = CoreModules.Animation(TS,Nexora)

local function Text(parent,text,props)
	local p={
		BackgroundTransparency=1,Text=text,Font=T.Font,TextSize=13,
		TextColor3="$Text",TextXAlignment=Enum.TextXAlignment.Left,Parent=parent,
	}
	for k,v in pairs(props or {}) do p[k]=v end
	return New("TextLabel",p)
end

local function Icon(parent,name,size,colorKey,props)
	local img=resolveIcon(name)
	local p={
		BackgroundTransparency=1,Size=UDim2.fromOffset(size,size),Image=img or "",
		ImageColor3="$" .. (colorKey or "Text"),Visible=img ~= nil,Parent=parent,
	}
	for k,v in pairs(props or {}) do p[k]=v end
	return New("ImageLabel",p)
end

local BadgeColors={
	BETA=Color3.fromRGB(255,184,76),
	HOT=Color3.fromRGB(255,92,92),
	FIXED=Color3.fromRGB(96,214,140),
}

local function textWidth(s,size,font)
	local ok,v=pcall(function()
		return TextService:GetTextSize(tostring(s),size,font,Vector2.new(1000,100)).X
	end)
	return ok and v or (#tostring(s) * size * 0.56)
end

local function Badge(parent,spec,solid)
	if not spec or spec == "" then return nil end
	local text,col=spec,nil
	if type(spec) == "table" then text,col=spec.Text or spec.Title or "",spec.Color end
	text=TC(string.lower(tostring(text)))
	if text == "" then return nil end
	col=col or BadgeColors[text:upper()]
	local w=math.ceil(textWidth(text,fs(9),T.FontBold)) + 12
	w=w + w % 2
	local frame=New("Frame",{
		AnchorPoint=Vector2.new(0,8 / 15),Size=UDim2.fromOffset(w,15),
		BackgroundColor3=solid and Color3.new(0,0,0) or (col or "$Accent"),
		BackgroundTransparency=solid and 0.35 or 0.86,Parent=parent,
	},{
		Corner(4),
		New("UIStroke",{ Color=col or "$Accent",Transparency=0.55,ApplyStrokeMode=Enum.ApplyStrokeMode.Border }),
	})
	Text(frame,text,{
		Position=UDim2.fromOffset(0,-1),Size=UDim2.fromScale(1,1),Font=T.FontBold,TextSize=9,TextColor3=col or "$Accent",
		TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.Center,
	})
	return frame,w
end

local function attachBadge(label,badge,x0,cy)
	if not badge then return end
	local function place()
		local tw=textWidth(label.Text,label.TextSize,label.Font)
		badge.Position=UDim2.fromOffset(x0 + math.min(tw,label.AbsoluteSize.X) + 6,cy)
	end
	label:GetPropertyChangedSignal("AbsoluteSize"):Connect(place)
	place()
end

local ImageCore = CoreModules.Images(resolveIcon)
Nexora.ImageFolder = ImageCore.Folder
local cacheHttpImage = ImageCore.Cache
local imageSrc = ImageCore.Source
local resolveImage = ImageCore.Resolve
local loadIcon = ImageCore.Load

local ConnectionManager = CoreModules.Connections(Nexora)
local function connect(signal,fn) return ConnectionManager:Connect(signal,fn) end

local InputHelpers = CoreModules.Input()
local isPress,isMove = InputHelpers.IsPress,InputHelpers.IsMove

local function cutText(s,max)
	s=tostring(s or "")
	max=max or Nexora.TipLength or 16
	local len=utf8.len(s)
	if not len or len <= max then return s,false end
	return s:sub(1,utf8.offset(s,max + 1) - 1) .. "...",true
end

local function attachTip(label,full,noCut,max)
	local text=tostring(full or "")
	label.Text=text
	if label.TextTruncate == Enum.TextTruncate.None then
		label.TextTruncate=Enum.TextTruncate.AtEnd
	end

	table.insert(Nexora._tips,{ label=label,text=text,cut=false })
end

local function inside(o,p)
	local a,s=o.AbsolutePosition,o.AbsoluteSize
	return p.X >= a.X and p.X <= a.X + s.X and p.Y >= a.Y and p.Y <= a.Y + s.Y
end

local function hoverable(label,p,ignoreCovered)
	if not inside(label,p) then return false end
	local o=label.Parent
	while o do
		if o:IsA("GuiObject") then
			if not o.Visible or (not ignoreCovered and o:GetAttribute("Covered")) then return false end
			if (o.ClipsDescendants or o:IsA("ScrollingFrame")) and not inside(o,p) then return false end
		elseif o:IsA("ScreenGui") and not o.Enabled then
			return false
		end
		o=o.Parent
	end
	return true
end

local function setupTooltip(gui)
	local tip=New("Frame",{
		Name="Tooltip",Visible=false,ZIndex=1000,AutomaticSize=Enum.AutomaticSize.XY,
		Size=UDim2.fromOffset(0,0),BackgroundColor3="$Element",GlassKey="Popup",BorderSizePixel=0,Parent=gui,
	},{ Corner(5),Stroke("Border",0.1),Pad(8,4,8,4) })
	local txt=Text(tip,"",{
		ZIndex=1001,AutomaticSize=Enum.AutomaticSize.XY,Size=UDim2.fromOffset(0,0),
		TextSize=12,TextWrapped=false,
	})

	local function place(pos)
		local vp=gui.AbsoluteSize
		local s=tip.AbsoluteSize
		local x=math.floor(math.min(pos.X + 14,vp.X - s.X - 4) + 0.5)
		local y=math.floor(pos.Y + 18 + 0.5)
		if y + s.Y > vp.Y - 4 then y=math.floor(pos.Y - s.Y - 8 + 0.5) end
		tip.Position=UDim2.fromOffset(math.max(x,4),math.max(y,4))
	end

	local lastPos=Vector2.zero
	local function update(pos)
		lastPos=pos
		local found
		for i=#Nexora._tips,1,-1 do
			local t=Nexora._tips[i]
			if not t.label.Parent then
				table.remove(Nexora._tips,i)
			elseif not found and t.text ~= "" and (not t.needVisible or t.label.Visible) and hoverable(t.label,pos) and (t.cut or not t.label.TextFits) then
				found=t
			end
		end
		if found then
			if txt.Text ~= found.text then txt.Text=found.text end
			tip.Visible=true
			place(pos)
		else
			tip.Visible=false
		end
	end

	connect(UIS.InputChanged,function(i)
		if i.UserInputType == Enum.UserInputType.MouseMovement then
			lastPos=Vector2.new(i.Position.X,i.Position.Y)
			local now=os.clock()
			if now - (Nexora._tipMove or 0) >= 0.03 then
				Nexora._tipMove=now
				update(lastPos)
			end
		end
	end)

	connect(RunService.RenderStepped,function()
		if tip.Visible then
			local now=os.clock()
			if now - (Nexora._tipLast or 0) >= 0.08 then
				Nexora._tipLast=now
				update(lastPos)
			end
		end
	end)
end

local safe = CoreModules.Utility()

local ERROR_RED=Color3.fromRGB(255,92,92)
local function flashError(frame,rest)
	if not frame or not frame.Parent then return end
	frame.BackgroundColor3=ERROR_RED
	Tween(frame,{ BackgroundColor3=rest() },0.5)
end

local function keyName(k)
	if not k then return "None" end
	if k.EnumType == Enum.UserInputType then
		local n=k.Name:match("MouseButton(%d)")
		return n and ("Mouse " .. n) or k.Name
	end
	return k.Name
end

local function bindMatch(i,key)
	if not key then return false end
	if key.EnumType == Enum.KeyCode then return i.KeyCode == key end
	return i.UserInputType == key
end

function Nexora:SetMenuKey(k)
	local keys={ Enum.KeyCode.Insert }
	if typeof(k) == "EnumItem" and k.EnumType == Enum.KeyCode and k ~= Enum.KeyCode.Insert then
		table.insert(keys,k)
	end
	self.ToggleKeys=keys
end

local THEME_TWEEN=TweenInfo.new(0.25,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)

local function isShown(inst,cache)
	local c=cache[inst]
	if c ~= nil then return c end
	local r
	if inst == game then
		r=true
	elseif not inst.Parent then
		r=false
	elseif inst:IsA("ScreenGui") then
		r=inst.Enabled
	elseif inst:IsA("GuiObject") and not inst.Visible then
		r=false
	else
		r=isShown(inst.Parent,cache)
	end
	cache[inst]=r
	return r
end

function Nexora:_ApplyGlass()
	T.Glass=glassOn and GLASS or nil

	local gl,gw=self._glass,0
	for i=1,#gl do
		local g=gl[i]
		if g[1]:IsDescendantOf(game) then
			gw=gw + 1
			gl[gw]=g
			local to=glassAlpha(g[3],g[2])
			if g[1].BackgroundTransparency ~= to then
				TS:Create(g[1],THEME_TWEEN,{ BackgroundTransparency=to }):Play()
			end
		end
	end
	for i=#gl,gw + 1,-1 do gl[i]=nil end

	local ly,lw=self._glassLayers,0
	for i=1,#ly do
		local l=ly[i]
		if l[1]:IsDescendantOf(game) then
			lw=lw + 1
			ly[lw]=l
			l[1].Visible=glassOn
			if glassOn then TS:Create(l[1],THEME_TWEEN,{ GroupTransparency=GLASS[l[2]] }):Play() end
		end
	end
	for i=#ly,lw + 1,-1 do ly[i]=nil end

	updateBlur()
	local gt=self.Options._uiGlass or self.Options.glass
	if gt and gt.Set and gt.Get and gt:Get() ~= glassOn then pcall(gt.Set,gt,glassOn,true) end
	if self._glassPaint then pcall(self._glassPaint) end
end

function Nexora:SetGlass(v)
	glassOn=v and true or false
	if self.OnGlassChanged then pcall(self.OnGlassChanged,glassOn) end
	self:_ApplyGlass()
	return glassOn
end

function Nexora:GetGlass() return glassOn end

local THEME_SWEEP=0.9
local THEME_SNAP=0.14
local THEME_STEPS=120
local WHITE=Color3.new(1,1,1)

local function guiAnchor(inst)
	local g=inst
	while g and not g:IsA("GuiBase2d") do g=g.Parent end
	return g
end

local function sweepTime(f)
	f=math.clamp(f,0,1)
	return THEME_SWEEP * math.acos(1 - 2 * f) / math.pi
end

local function wipeable(inst,prop,wd)
	if wd < 16 or inst:FindFirstChildOfClass("UIGradient") then return false end
	if prop == "BackgroundColor3" then
		if not inst:IsA("GuiObject") or inst.BackgroundTransparency >= 0.99 then return false end
		if inst:IsA("ImageLabel") or inst:IsA("ImageButton") or inst:IsA("ViewportFrame") or inst:IsA("CanvasGroup") or inst:IsA("ScrollingFrame") or inst:IsA("TextBox") then return false end
		if (inst:IsA("TextLabel") or inst:IsA("TextButton")) and inst.Text ~= "" then return false end
		return true
	end
	return prop == "Color" and inst:IsA("UIStroke")
end

function Nexora:_CancelWipes()
	local wipes=self._wipes
	for grad,w in pairs(wipes) do
		wipes[grad]=nil
		if grad.Parent then
			grad:Destroy()
			if w[1].Parent then w[1][w[2]]=w[3] end
		end
	end
end

function Nexora:_RunSweep(gen,list,minX,span)
	if #list == 0 then return end
	local t0=os.clock()
	local conn
	conn=RunService.Heartbeat:Connect(function()
		if Nexora._themeGen ~= gen then
			conn:Disconnect()
			return
		end
		local t=os.clock() - t0
		local f=t >= THEME_SWEEP and 1 or (1 - math.cos(math.pi * t / THEME_SWEEP)) / 2
		local bx=minX + span * f
		local pending=0
		for i=1,#list do
			local w=list[i]
			if not w.done then
				local inst=w.inst
				if not inst.Parent then
					w.done=true
				elseif bx >= w.x or f >= 1 then
					if not w.grad then
						local from=inst[w.prop]
						local grad=Instance.new("UIGradient")
						grad.Color=ColorSequence.new({
							ColorSequenceKeypoint.new(0,w.to),
							ColorSequenceKeypoint.new(0.499,w.to),
							ColorSequenceKeypoint.new(0.501,from),
							ColorSequenceKeypoint.new(1,from),
						})
						grad.Offset=Vector2.new(-0.5,0)
						inst[w.prop]=WHITE
						grad.Parent=inst
						w.grad=grad
						Nexora._wipes[grad]={ inst,w.prop,from }
					end
					local o=math.clamp((bx - w.x) / w.wd,0,1)
					if o >= 1 or f >= 1 then
						Nexora._wipes[w.grad]=nil
						w.grad:Destroy()
						inst[w.prop]=w.to
						w.done=true
					else
						w.grad.Offset=Vector2.new(o - 0.5,0)
						pending=pending + 1
					end
				else
					pending=pending + 1
				end
			end
		end
		if pending == 0 then conn:Disconnect() end
	end)
end

local function spawnBand(win)
	local main=win._main
	if win._band then win._band:Destroy() win._band=nil end
	local group=New("CanvasGroup",{
		Name="ThemeBand",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,
		GroupTransparency=1,ZIndex=500,Parent=main,
	},{ New("UICorner",{ CornerRadius=UDim.new(0,12) }) })
	local glow=New("Frame",{
		AnchorPoint=Vector2.new(0.5,0),Position=UDim2.fromScale(0,0),Size=UDim2.new(0,200,1,0),
		BackgroundColor3=T.Accent,BackgroundTransparency=0,BorderSizePixel=0,Parent=group,
	},{
		New("UIGradient",{
			Transparency=NumberSequence.new({
				NumberSequenceKeypoint.new(0,1),
				NumberSequenceKeypoint.new(0.3,0.94),
				NumberSequenceKeypoint.new(0.5,0.78),
				NumberSequenceKeypoint.new(0.7,0.97),
				NumberSequenceKeypoint.new(1,1),
			}),
		}),
	})
	New("Frame",{
		AnchorPoint=Vector2.new(0.5,0),Position=UDim2.fromScale(0.5,0),Size=UDim2.new(0,2,1,0),
		BackgroundColor3=T.Accent,BackgroundTransparency=0,BorderSizePixel=0,Parent=glow,
	},{
		New("UIGradient",{
			Rotation=90,
			Transparency=NumberSequence.new({
				NumberSequenceKeypoint.new(0,1),
				NumberSequenceKeypoint.new(0.5,0.15),
				NumberSequenceKeypoint.new(1,1),
			}),
		}),
	})
	win._band=group
	TS:Create(group,TweenInfo.new(0.15,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{ GroupTransparency=0 }):Play()
	TS:Create(glow,TweenInfo.new(THEME_SWEEP,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{ Position=UDim2.fromScale(1,0) }):Play()
	task.delay(math.max(0,THEME_SWEEP - 0.1),function()
		if group.Parent then
			TS:Create(group,TweenInfo.new(0.3,Enum.EasingStyle.Sine,Enum.EasingDirection.In),{ GroupTransparency=1 }):Play()
		end
	end)
	task.delay(THEME_SWEEP + 0.45,function()
		if win._band == group then win._band=nil end
		if group.Parent then group:Destroy() end
	end)
end

function Nexora:_AddPaint(fn,inst)
	table.insert(self._paints,{ fn,inst })
end

function Nexora:SetTheme(name,instant)
	local th=type(name) == "string" and Themes[name]
	if not th then return false end
	self.ThemeName=name
	for _,w in ipairs(self.Windows) do
		if w._wall then w:_wall(name) end
	end
	for k,v in pairs(th) do T[k]=v end
	T.OnAccent=th.OnAccent or Color3.new(1,1,1)
	self:_ApplyGlass()

	self._themeGen=(self._themeGen or 0) + 1
	local gen=self._themeGen
	self._wipes=self._wipes or {}
	self:_CancelWipes()
	local animate=not instant and self.ThemeSweep ~= false and not self.ReducedMotion

	local minX,maxX,fixed=math.huge,-math.huge,false
	if animate then
		for _,win in ipairs(self.Windows) do
			local m=win._main
			if win.Visible and m and m.Parent and m.Visible then
				minX,maxX,fixed=m.AbsolutePosition.X,m.AbsolutePosition.X + m.AbsoluteSize.X,true
				break
			end
		end
	end

	local binds,cache,w=self._binds,{},0
	local jobs,paintJobs={},{}

	local function place(inst)
		local g=guiAnchor(inst)
		if not g then return nil,0 end
		local x,wd=g.AbsolutePosition.X,g.AbsoluteSize.X
		if not fixed then
			if x < minX then minX=x end
			if x + wd > maxX then maxX=x + wd end
		end
		return x,wd
	end

	for i=1,#binds do
		local b=binds[i]
		local inst=b[1]
		if inst:IsDescendantOf(game) then
			w=w + 1
			binds[w]=b
			local prop,to=b[2],T[b[3]]
			if inst[prop] ~= to then
				if animate and isShown(inst,cache) then
					local x,wd=place(inst)
					jobs[#jobs + 1]={ inst,prop,to,x,wd }
				elseif isShown(inst,cache) then
					TS:Create(inst,THEME_TWEEN,{ [prop]=to }):Play()
				else
					inst[prop]=to
				end
			end
		end
	end
	for i=#binds,w + 1,-1 do binds[i]=nil end

	local paints,pw=self._paints,0
	for i=1,#paints do
		local p=paints[i]
		if not p[2] or p[2]:IsDescendantOf(game) then
			pw=pw + 1
			paints[pw]=p
			if animate and p[2] and isShown(p[2],cache) then
				local x,wd=place(p[2])
				paintJobs[#paintJobs + 1]={ p[1],(x or 0) + wd * 0.5 }
			else
				pcall(p[1])
			end
		end
	end
	for i=#paints,pw + 1,-1 do paints[i]=nil end

	if animate and (#jobs > 0 or #paintJobs > 0) then
		local span=maxX - minX
		if span < 1 then span=1 end
		local buckets,order={},{}

		local function frac(x)
			if not x or x ~= x then return 0 end
			return math.clamp((x - minX) / span,0,1)
		end

		local function bucket(f)
			local step=math.floor(f * THEME_STEPS + 0.5)
			local bk=buckets[step]
			if not bk then
				bk={ jobs={},paints={} }
				buckets[step]=bk
				order[#order + 1]=step
			end
			return bk
		end

		local wipeList={}
		for i=1,#jobs do
			local j=jobs[i]
			local x,wd=j[4],j[5]
			local wiped=false
			if x and wipeable(j[1],j[2],wd) and sweepTime(frac(x + wd)) - sweepTime(frac(x)) >= 0.06 then
				wiped=true
				wipeList[#wipeList + 1]={ inst=j[1],prop=j[2],to=j[3],x=x,wd=wd }
			end
			if not wiped then
				local bk=bucket(frac((x or minX) + wd * 0.5))
				bk.jobs[#bk.jobs + 1]=j
			end
		end
		for i=1,#paintJobs do
			local bk=bucket(frac(paintJobs[i][2]))
			bk.paints[#bk.paints + 1]=paintJobs[i][1]
		end

		local snap=TweenInfo.new(THEME_SNAP,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
		for _,step in ipairs(order) do
			local bk=buckets[step]
			local function run()
				if Nexora._themeGen ~= gen then return end
				for _,j in ipairs(bk.jobs) do
					if j[1].Parent then
						TS:Create(j[1],snap,{ [j[2]]=j[3] }):Play()
					end
				end
				for _,fn in ipairs(bk.paints) do pcall(fn) end
			end
			if step <= 0 then run() else task.delay(sweepTime(step / THEME_STEPS),run) end
		end

		self:_RunSweep(gen,wipeList,minX,span)

		for _,win in ipairs(self.Windows) do
			if win.Visible and win._main and win._main.Parent and win._main.Visible then
				pcall(spawnBand,win)
			end
		end
	end

	local dd=self.Options.theme
	if dd and dd.Set then pcall(dd.Set,dd,name,true) end
	return true
end

do
	local KEYS={ "Window","Side","Panel","Card","Element","Hover","Accent","Text","Sub","Off" }
	Nexora.CustomOrder={}

	function Nexora:AddTheme(name,def)
		if type(name) ~= "string" or name == "" or type(def) ~= "table" then return false end
		local order=self.CustomOrder
		local known=table.find(order,name) ~= nil
		if Themes[name] and not known then
			warn("[Nexora] \"" .. name .. "\" is a built-in theme, pick another name.")
			return false
		end
		if not known and #order >= 7 then
			warn("[Nexora] You can add a maximum of 7 custom themes. \"" .. name .. "\" was skipped.")
			return false
		end
		local th={}
		for _,k in ipairs(KEYS) do
			local v=def[k]
			th[k]=typeof(v) == "Color3" and v or Themes.Dark[k]
		end
		if typeof(def.OnAccent) == "Color3" then th.OnAccent=def.OnAccent end
		if typeof(def.Border) == "Color3" then
			th.Border=def.Border
		else
			local lum=0.299 * th.Card.R + 0.587 * th.Card.G + 0.114 * th.Card.B
			th.Border=th.Card:Lerp(th.Text,lum > 0.5 and 0.3 or 0.38)
		end
		Themes[name]=th
		if not known then order[#order + 1]=name end
		if not table.find(self.ThemeOrder,name) then table.insert(self.ThemeOrder,name) end
		if self.ThemeName == name or self._wantTheme == name then self:SetTheme(name,true) end
		return true
	end

	function Nexora:AddThemes(map)
		if type(map) ~= "table" then return end
		local names={}
		for n in pairs(map) do names[#names + 1]=tostring(n) end
		table.sort(names)
		for _,n in ipairs(names) do self:AddTheme(n,map[n]) end
	end

	function Nexora:_CustomPanel(ov,closeFn,items)
		local order=self.CustomOrder
		if #order == 0 then return end
		local panel=New("Frame",{
			Name="CustomPopup",AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-372,0,58),Size=UDim2.fromOffset(200,0),
			AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3="$Card",GlassKey="Popup",ZIndex=31,Parent=ov,
		},{ Corner(8),Stroke("Border",0),Pad(6,6,6,6),List(2) })
		local sc=New("UIScale",{ Scale=0.9,Parent=panel })
		Tween(sc,{ Scale=1 },0.14)
		local title=Text(panel,"Custom",{ Size=UDim2.new(1,0,0,24),Font=T.FontBold,TextSize=12,TextColor3="$Sub",ZIndex=32 })
		Pad(8,0,0,0).Parent=title
		for i,name in ipairs(order) do
			local th=Themes[name]
			if th then
				local active=Nexora.ThemeName == name
				local item=New("TextButton",{
					Size=UDim2.new(1,0,0,34),BackgroundColor3="$Hover",BackgroundTransparency=active and 0.35 or 1,
					AutoButtonColor=false,Text="",ZIndex=32,LayoutOrder=i,Parent=panel,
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
				Text(item,name,{ Position=UDim2.fromOffset(58,0),Size=UDim2.new(1,-80,1,0),ZIndex=33 })
				local check=Icon(item,"check",14,"Accent",{
					AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),ZIndex=33,
					ImageTransparency=active and 0 or 1,
				})
				if items then items[name]={ btn=item,check=check } end
				item.MouseEnter:Connect(function() if Nexora.ThemeName ~= name then Tween(item,{ BackgroundTransparency=0.6 }) end end)
				item.MouseLeave:Connect(function() if Nexora.ThemeName ~= name then Tween(item,{ BackgroundTransparency=1 }) end end)
				item.MouseButton1Click:Connect(function()
					Nexora:SetTheme(name)
					if closeFn then closeFn() end
				end)
			end
		end
	end
end

function Nexora:Notify(o,duration)
	if not self.Gui or self._dead then return end
	if type(o)=="string" and type(duration)=="string" then o={Title=o,Content=duration,Duration=3}
	elseif type(o)=="string" then o={Title="Nexora",Content=o,Duration=duration}
	else o=table.clone(o or {}) o.Content=o.Content or o.Description o.Duration=o.Duration or o.Time end
	if self._toast then self._toast:Destroy() end
	local w=math.min(322,self.Gui.AbsoluteSize.X-28)
	local f=New("Frame",{Name="Toast",AnchorPoint=Vector2.new(1,1),Size=UDim2.fromOffset(w,76),Position=UDim2.new(1,-16,1,90),
		ZIndex=200,BackgroundColor3=T.Card,ClipsDescendants=true,Parent=self.Gui},{Corner(8),Stroke("Border",0)})
	self._toast=f
	local accent=({Success=Color3.fromRGB(77,213,175),Error=Color3.fromRGB(255,114,136),Warning=Color3.fromRGB(244,175,68)})[o.Kind] or T.Accent
	local dot=New("Frame",{Position=UDim2.fromOffset(12,12),Size=UDim2.fromOffset(30,30),BackgroundColor3=accent,BackgroundTransparency=.86,Parent=f},{Corner(8)})
	Icon(dot,o.Kind=="Success" and "check" or "bell",17,"Accent",{Position=UDim2.fromOffset(6,6),ImageColor3=accent})
	local titleLabel=Text(f,o.Title or "Nexora",{Font=T.FontBold,Position=UDim2.fromOffset(52,8),Size=UDim2.new(1,-84,0,23),TextTruncate=Enum.TextTruncate.AtEnd})
	local contentLabel=Text(f,o.Content or "",{TextColor3=T.Sub,TextSize=12,TextWrapped=true,Position=UDim2.fromOffset(52,30),Size=UDim2.new(1,-62,0,34),TextYAlignment=Enum.TextYAlignment.Top})
	local x=New("TextButton",{Text="×",TextSize=20,BackgroundTransparency=1,TextColor3=T.Sub,Size=UDim2.fromOffset(28,30),Position=UDim2.new(1,-31,0,3),Parent=f})
	local progress=New("Frame",{Size=UDim2.new(1,0,0,2),Position=UDim2.new(0,0,1,-2),BackgroundColor3=accent,BorderSizePixel=0,Parent=f})
	local duration=math.max(.25,o.Duration or 3)
	Tween(f,{Position=UDim2.new(1,-16,1,-18)},.2)
	TS:Create(progress,TweenInfo.new(duration,Enum.EasingStyle.Linear),{Size=UDim2.fromOffset(0,2)}):Play()
	local function close()
		if not f.Parent then return end
		Tween(f,{Position=UDim2.new(1,-16,1,90)},.18)
		task.delay(.2,function() f:Destroy() end)
	end
	x.Activated:Connect(close)
	task.delay(duration,close)
	return {Destroy=close,ChangeTitle=function(_,v) titleLabel.Text=tostring(v) end,ChangeDescription=function(_,v) contentLabel.Text=tostring(v) end}
end
for _,method in {"Success","Info","Warning","Error"} do
	Nexora[method]=function(self,title,content,duration)
		self:Notify({Title=title,Content=content,Duration=duration,Kind=method})
	end
end

local function uiScaleOf(o)
	local s=1
	while o do
		local u=o:FindFirstChildOfClass("UIScale")
		if u then s=s * u.Scale end
		o=o.Parent
	end
	return s
end

local function ensureScrollHook()
	if Nexora._scrollHooked then return end
	Nexora._scrollHooked=true
	connect(UIS.InputChanged,function(i)
		if not isMove(i) then return end
		local d=Nexora._scrollDrag
		if d then
			d.dragTo(i.Position.Y)
			return
		end
		if i.UserInputType ~= Enum.UserInputType.MouseMovement then return end
		local pos=Vector2.new(i.Position.X,i.Position.Y)
		for idx=#Nexora._scrollers,1,-1 do
			local s=Nexora._scrollers[idx]
			if not s.holder.Parent then
				table.remove(Nexora._scrollers,idx)
			else
				local over=s.thumb.Visible and hoverable(s.sf,pos,s.ignoreCovered) or false
				if over ~= s.hover then
					s.hover=over
					s.refresh()
				end
			end
		end
	end)
	connect(UIS.InputEnded,function(i)
		local d=Nexora._scrollDrag
		if d and isPress(i) then
			Nexora._scrollDrag=nil
			d.drag=false
			d.refresh()
		end
	end)
end

local function Scroller(sf,ignoreCovered)
	sf.ScrollBarThickness=0
	local z=sf.ZIndex + 5
	local holder=New("Frame",{
		Name="Scroller",BackgroundTransparency=1,BorderSizePixel=0,
		AnchorPoint=sf.AnchorPoint,Position=sf.Position,Size=sf.Size,Visible=sf.Visible,
		ZIndex=z,Parent=sf.Parent,
	})
	local thumb=New("TextButton",{
		AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-3,0,0),Size=UDim2.new(0,4,0.2,0),
		BackgroundColor3="$Accent",BackgroundTransparency=1,Text="",AutoButtonColor=false,
		BorderSizePixel=0,Visible=false,ZIndex=z,Parent=holder,
	},{ Corner(2) })
	local s={
		sf=sf,holder=holder,thumb=thumb,hover=false,thumbHover=false,drag=false,
		last=0,token=0,cur=1,ignoreCovered=ignoreCovered,
	}

	local function metrics()
		local k=uiScaleOf(sf)
		return sf.AbsoluteWindowSize.Y / k,sf.AbsoluteCanvasSize.Y / k
	end

	function s.refresh()
		local win,canvas=metrics()
		local can=win > 0 and canvas > win + 1
		thumb.Visible=can
		if not can then return end
		local ratio=math.clamp(win / canvas,0.08,1)
		local frac=math.clamp(sf.CanvasPosition.Y / (canvas - win),0,1)
		thumb.Size=UDim2.new(0,4,ratio,0)
		thumb.Position=UDim2.new(1,-3,frac * (1 - ratio),0)
		local shown=s.hover or s.drag or s.thumbHover or (os.clock() - s.last) < 0.9
		local target=1
		if shown then target=(s.drag or s.thumbHover) and 0.1 or 0.45 end
		if s.cur ~= target then
			s.cur=target
			Tween(thumb,{ BackgroundTransparency=target },0.15)
		end
	end

	function s.dragTo(y)
		local win,canvas=metrics()
		local ratio=math.clamp(win / canvas,0.08,1)
		local free=holder.AbsoluteSize.Y * (1 - ratio)
		if free <= 0 or canvas <= win then return end
		local v=s.startPos + (y - s.startY) / free * (canvas - win)
		sf.CanvasPosition=Vector2.new(sf.CanvasPosition.X,math.clamp(v,0,canvas - win))
	end

	thumb.InputBegan:Connect(function(i)
		if isPress(i) then
			s.drag,s.startY,s.startPos=true,i.Position.Y,sf.CanvasPosition.Y
			Nexora._scrollDrag=s
			s.refresh()
		end
	end)
	thumb.MouseEnter:Connect(function() s.thumbHover=true s.refresh() end)
	thumb.MouseLeave:Connect(function() s.thumbHover=false s.refresh() end)

	sf:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
		s.last=os.clock()
		s.token=s.token + 1
		local mine=s.token
		s.refresh()
		task.delay(1,function() if s.token == mine then s.refresh() end end)
	end)
	sf:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(s.refresh)
	sf:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(s.refresh)
	for _,prop in ipairs({ "Position","Size","AnchorPoint","Visible" }) do
		sf:GetPropertyChangedSignal(prop):Connect(function() holder[prop]=sf[prop] end)
	end

	table.insert(Nexora._scrollers,s)
	ensureScrollHook()
	task.defer(s.refresh)
	return s
end

local function Spinner(parent,size,props)
	local ring=New("Frame",{
		AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(size,size),BackgroundTransparency=1,
		Visible=false,Parent=parent,
	},{ Corner(math.ceil(size / 2)) })
	for k,v in pairs(props or {}) do ring[k]=v end
	local st=New("UIStroke",{ Color="$Accent",Thickness=2,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Parent=ring })
	local grad=New("UIGradient",{
		Transparency=NumberSequence.new({
			NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.5,0.4),NumberSequenceKeypoint.new(1,1),
		}),
		Parent=st,
	})
	local conn
	local function spin(on)
		ring.Visible=on and true or false
		if on and not conn then
			conn=RunService.RenderStepped:Connect(function(dt) grad.Rotation=(grad.Rotation + 420 * dt) % 360 end)
			table.insert(Nexora._conns,conn)
		elseif not on and conn then
			conn:Disconnect()
			conn=nil
		end
	end
	return ring,spin
end

local function Keycap(parent,props)
	local st=Stroke("Border",0.2)
	local frame=New("Frame",{
		AnchorPoint=Vector2.new(1,0.5),Size=UDim2.fromOffset(28,22),BackgroundColor3="$Element",Parent=parent,
	},{ Corner(5),st })
	for k,v in pairs(props or {}) do frame[k]=v end
	local label=Text(frame,"",{
		Size=UDim2.fromScale(1,1),Font=T.FontBold,TextSize=11,TextColor3="$Sub",
		TextXAlignment=Enum.TextXAlignment.Center,
	})
	local pulse=0
	local api={ Frame=frame }
	function api.set(text,listening)
		pulse=pulse + 1
		local mine=pulse
		label.Text=text
		local w=math.max(28,math.ceil(textWidth(text,fs(11),T.FontBold)) + 18)
		Tween(frame,{ Size=UDim2.fromOffset(w,22) },0.12)
		Tween(st,{ Color=listening and T.Accent or T.Border,Transparency=listening and 0 or 0.2 })
		Tween(label,{ TextColor3=listening and T.Accent or T.Sub,TextTransparency=0 },0.1)
		if listening then
			task.spawn(function()
				local dim=true
				while pulse == mine and frame.Parent do
					Tween(label,{ TextTransparency=dim and 0.6 or 0 },0.5)
					dim=not dim
					task.wait(0.5)
				end
			end)
		end
	end
	return api
end

local function lockable(host,o,obj,dropKey,onChange)
	local locked=false
	local shield=New("TextButton",{
		Name="Locked",Size=UDim2.fromScale(1,1),BackgroundColor3="$Card",BackgroundTransparency=1,
		Text="",AutoButtonColor=false,Active=true,Visible=false,ZIndex=9,Parent=host,
	},{ Corner(5) })

	local reason={ label=shield,text=tostring(o.LockedReason or ""),cut=true,needVisible=true }
	table.insert(Nexora._tips,reason)
	function obj:SetLockedReason(text) reason.text=text ~= nil and tostring(text) or "" end

	function obj:SetLocked(v,why)
		if why ~= nil then reason.text=tostring(why) end
		locked=v and true or false
		if locked then
			local d=Nexora._drops[dropKey or host]
			if d then pcall(d,false) end
			shield.Visible=true
			Tween(shield,{ BackgroundTransparency=0.45 },0.15)
		else
			shield.Visible=false
			shield.BackgroundTransparency=1
		end
		if onChange then onChange(locked) end
	end
	function obj:IsLocked() return locked end
	if o.Locked == true then obj:SetLocked(true) end
end

function Nexora._toggleDrop(frame)
	for f,fn in pairs(Nexora._drops) do
		if f == frame then fn() else fn(false) end
	end
end

local function makeDrop(f,h,bodyH)
	local open=false
	local function set(force)
		if force == nil then open=not open else open=force end
		Tween(f,{ Size=UDim2.new(1,0,0,open and (h + bodyH()) or h) },0.18)
		return open
	end
	Nexora._drops[f]=set
	return set
end

local function Switch(props)
	props.BackgroundColor3=T.Off
	local st=Stroke("Border",0.4)
	local sw=New("Frame",props,{ Corner(10),st })
	local knob=New("Frame",{
		AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,3,0.5,0),Size=UDim2.fromOffset(14,14),
		BackgroundColor3=Color3.new(1,1,1),Parent=sw,
	},{ Corner(7) })
	return function(on)
		Tween(sw,{ BackgroundColor3=on and T.Accent or T.Off })
		Tween(knob,{ BackgroundColor3=on and T.OnAccent or Color3.new(1,1,1) })
		Tween(st,{ Color=on and T.Accent or T.Border })
		Tween(knob,{ Position=on and UDim2.new(1,-17,0.5,0) or UDim2.new(0,3,0.5,0) })
	end
end

local function Checkbox(props)
	if props.BackgroundColor3=="$Off" then props.BackgroundColor3=T.Off end
	local st=Stroke("Sub",0.5)
	local box=New("Frame",props,{ Corner(4),st })
	local mark=New("ImageLabel",{
		AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(14,14),
		BackgroundTransparency=1,Image=resolveIcon("check") or "",ImageColor3="$OnAccent",
		ImageTransparency=1,Parent=box,
	})
	return function(on)
		Tween(box,{ BackgroundColor3=on and T.Accent or T.Card })
		Tween(st,{ Transparency=on and 1 or 0.5 })
		Tween(mark,{ ImageTransparency=on and 0 or 1 })
	end
end

local function Elements(self,getParent)
	local function hgt(o) return (o.Description and o.Description ~= "") and 58 or 34 end

	local function row(h)
		return New("Frame",{
			Size=UDim2.new(1,0,0,h),BackgroundTransparency=1,ClipsDescendants=true,Parent=getParent(),
		})
	end

	local function index(title,desc,frame)
		local ctx=self._ctx
		if ctx and title and title ~= "" then
			table.insert(Nexora._index,{ title=TC(title),desc=desc,frame=frame,ctx=ctx })
		end
	end

	local function head(f,o,rpad,h,static)
		local d=h > 40
		local badge,bw=Badge(f,o.Badge)
		local label=Text(f,TC(o.Title or o.Name or ""),{
			Position=UDim2.fromOffset(0,d and 6 or 0),Size=UDim2.new(1,-(rpad + (bw and (bw + 6) or 0)),0,d and 28 or 34),
			TextColor3=static and T.Sub or "$Sub",TextTruncate=Enum.TextTruncate.AtEnd,
		})
		attachTip(label,TC(o.Title or o.Name or ""))
		attachBadge(label,badge,0,20)
		index(o.Title or o.Name,o.Description,f)
		if d then
			attachTip(Text(f,o.Description,{
				Position=UDim2.fromOffset(0,36),Size=UDim2.new(1,-rpad,0,14),TextSize=11,
				TextColor3="$Sub",TextTransparency=0.05,TextTruncate=Enum.TextTruncate.AtEnd,
			}),o.Description,true)
		end
		return label
	end

	local function right(f,w,ht,props)
		local p={ AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-1,0,17),Size=UDim2.fromOffset(w,ht),Parent=f }
		for k,v in pairs(props or {}) do p[k]=v end
		return p
	end

	local function register(flag,obj,value)
		if flag then
			Nexora.Flags[flag]=value
			Nexora.Options[flag]=obj
		end
	end

	local function inlinePopup(f,width)
		local api={ open=false }
		local menu={}
		local holder=New("Frame",{
			Name="InlinePopup",Size=UDim2.fromOffset(width,0),AutomaticSize=Enum.AutomaticSize.Y,
			BackgroundColor3="$Card",GlassKey="Popup",Visible=false,Active=true,ZIndex=31,Parent=f,
		},{ Corner(6),Stroke("Border",0),Pad(8,8,8,8),List(6) })
		local pscale=New("UIScale",{ Scale=1,Parent=holder })
		menu._inline=true
		Elements(menu,function() return holder end)
		api.Menu,api.Holder=menu,holder

		local conns,catcher={},nil
		local function close()
			if not api.open then return end
			api.open=false
			for _,c in ipairs(conns) do c:Disconnect() end
			conns={}
			Nexora._toggleDrop(nil)
			if catcher then catcher:Destroy() catcher=nil end
			Tween(pscale,{ Scale=0.96 },0.1)
			task.delay(0.1,function()
				if not api.open then
					holder.Visible=false
					holder.Parent=f
				end
			end)
			if api.onToggle then api.onToggle(false) end
		end
		api.close=close

		function api.toggle(anchor)
			if api.open then close() return end
			local root=f
			while root.Parent and not root.Parent:IsA("ScreenGui") do root=root.Parent end
			local sc=root:FindFirstChildOfClass("UIScale")
			if not (root.Parent and sc) then return end
			Nexora._toggleDrop(nil)
			api.open=true
			holder.Parent=root
			pscale.Scale=0.96
			holder.Visible=true
			catcher=New("TextButton",{
				Name="InlineCatcher",Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),
				BackgroundTransparency=1,BorderSizePixel=0,Text="",AutoButtonColor=false,ZIndex=30,Parent=root,
			})
			Tween(catcher,{ BackgroundTransparency=0.4 },0.15)
			catcher.InputBegan:Connect(function(i)
				if not isPress(i) then return end
				if inside(holder,Vector2.new(i.Position.X,i.Position.Y)) then return end
				close()
			end)

			local function place()
				if not api.open then return end
				holder.AnchorPoint=Vector2.new(0.5,0.5)
				holder.Position=UDim2.fromScale(0.5,0.5)
			end
			table.insert(conns,root:GetPropertyChangedSignal("Visible"):Connect(function()
				if not root.Visible then close() end
			end))
			place()
			task.defer(place)
			Tween(pscale,{ Scale=1 },0.14)
			if api.onToggle then api.onToggle(true) end
		end
		return api
	end

	local function inlineExtras(f,o,obj,boxW)
		local slot=0
		local function button(bg)
			local rightX=4 + boxW + 8 + slot * 28
			slot=slot + 1
			return New("TextButton",{
				AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-rightX,0,17),Size=UDim2.fromOffset(22,22),
				BackgroundColor3=bg or "$Element",Text="",AutoButtonColor=false,ZIndex=2,Parent=f,
			},{ Corner(5),Stroke("Border",0.3) })
		end

		if o.Options ~= nil then
			local pop=inlinePopup(f,tonumber(o.OptionsWidth) or 340)
			Text(pop.Holder,TC(o.OptionsTitle or ((o.Title or o.Name or "Options") .. " Options")),{
				Size=UDim2.new(1,0,0,20),Font=T.FontBold,TextSize=12,TextColor3="$Sub",
				TextTruncate=Enum.TextTruncate.AtEnd,
			})
			if type(o.Options) == "function" then
				safe(o.Options,pop.Menu)
			elseif type(o.Options) == "table" then
				for _,e in ipairs(o.Options) do
					local kind=e.Type or "Toggle"
					local fn=pop.Menu["Add" .. kind]
					if fn then fn(pop.Menu,e) else warn("[Nexora] Unknown options element type \"" .. tostring(kind) .. "\"") end
				end
			end

			local b=button()
			local mark=Icon(b,"settings",14,"Sub",{ AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=3 })
			if not mark.Visible then
				mark:Destroy()
				mark=Text(b,"...",{
					Size=UDim2.fromScale(1,1),TextXAlignment=Enum.TextXAlignment.Center,Font=T.FontBold,
					TextColor3="$Sub",ZIndex=3,
				})
			end
			local prop=mark:IsA("ImageLabel") and "ImageColor3" or "TextColor3"
			local isOpen,hover=false,false
			local function paint()
				Tween(b,{ BackgroundColor3=(hover or isOpen) and T.Hover or T.Element },0.1)
				Tween(mark,{ [prop]=isOpen and T.Accent or (hover and T.Text or T.Sub) },0.1)
			end
			b.MouseEnter:Connect(function() hover=true paint() end)
			b.MouseLeave:Connect(function() hover=false paint() end)
			pop.onToggle=function(v) isOpen=v hover=false paint() end
			b.MouseButton1Click:Connect(function() pop.toggle(b) end)
			Nexora:_AddPaint(paint,f)
			obj.Menu=pop.Menu
		end

		if o.Color ~= nil then
			local cs=type(o.Color) == "table" and o.Color or { Default=typeof(o.Color) == "Color3" and o.Color or nil }
			local pop=inlinePopup(f,tonumber(cs.Width) or 260)
			local sw=button(cs.Default or T.Accent)
			local picker=pop.Menu:AddColorPicker({
				Title=cs.Title or "Color",Flag=cs.Flag,Default=cs.Default,DefaultAlpha=cs.DefaultAlpha,Popup=false,
				Rainbow=cs.Rainbow,RainbowSpeed=cs.RainbowSpeed,RainbowCallback=cs.RainbowCallback,
				Callback=function(c,a)
					sw.BackgroundColor3=c
					safe(cs.Callback,c,a)
				end,
			})
			sw.BackgroundColor3=picker:Get()
			sw.MouseButton1Click:Connect(function()
				pop.toggle(sw)
				if pop.open then picker:Expand(true) end
			end)
			obj.ColorPicker=picker
		end
	end


	local context = {
		Nexora = Nexora,
		T = T,
		New = New,
		Corner = Corner,
		Stroke = Stroke,
		Pad = Pad,
		List = List,
		Tween = Tween,
		Text = Text,
		Icon = Icon,
		Badge = Badge,
		textWidth = textWidth,
		attachTip = attachTip,
		attachBadge = attachBadge,
		TC = TC,
		fs = fs,
		Spinner = Spinner,
		Keycap = Keycap,
		lockable = lockable,
		safe = safe,
		flashError = flashError,
		resolveIcon = resolveIcon,
		isPress = isPress,
		isMove = isMove,
		inside = inside,
		TS = TS,
		makeDrop = makeDrop,
		Switch = Switch,
		Checkbox = Checkbox,
		Elements = Elements,
		Players = Players,
		RunService = RunService,
		UIS = UIS,
		TextService = TextService,
		Scroller = Scroller,
		bindMatch = bindMatch,
		connect = connect,
		head = head,
		hgt = hgt,
		index = index,
		inlineExtras = inlineExtras,
		keyName = keyName,
		loadIcon = loadIcon,
		register = register,
		right = right,
		row = row,
		resolveImage = resolveImage,
		imageSrc = imageSrc,
		cacheHttpImage = cacheHttpImage,
	}
	local installOrder = { "Basic", "Button", "Toggle", "Slider", "NumberInput", "Dropdown", "Textbox", "Keybind", "ColorPicker", "RangeSlider", "MultiSelect", "Progress", "Image", "Tabs", "ConfigManager" }
	for _, name in ipairs(installOrder) do
		local installer = ComponentModules[name]
		if type(installer) ~= "function" then
			error("Nexora UI V2: missing component module " .. name, 0)
		end
		installer(context, self, getParent)
	end
end

function Nexora:_Prune()
	local function keep(list,get)
		local w=0
		for i=1,#list do
			local e=list[i]
			local inst=get(e)
			if inst and inst:IsDescendantOf(game) then
				w=w + 1
				list[w]=e
			end
		end
		for i=#list,w + 1,-1 do list[i]=nil end
	end
	keep(self._binds,function(e) return e[1] end)
	keep(self._glass,function(e) return e[1] end)
	keep(self._glassLayers,function(e) return e[1] end)
	keep(self._tips,function(e) return e.label end)
	keep(self._index,function(e) return e.frame end)
	keep(self._scrollers,function(e) return e.holder end)
	local ps,pw=self._paints,0
	for i=1,#ps do
		local p=ps[i]
		if not p[2] or p[2]:IsDescendantOf(game) then
			pw=pw + 1
			ps[pw]=p
		end
	end
	for i=#ps,pw + 1,-1 do ps[i]=nil end
end

-- Optional startup flow. Preview uses the same labels without executing callbacks.
-- The K's upper flourish sits between two diagonal gaps in the transparent
-- artwork. Tint that region independently of the two overlapping body masks.
local function BrandIcon(parent,mark,size,props)
	if mark~=DEFAULT_LOGO then return Icon(parent,mark,size,"Accent",props) end
	-- Compensate for the lavender pixels in the source so Dusk isn't tinted twice.
	local function accent()
		local c=T.Accent
		return Color3.new(c.R*1.57,c.G*1.79,c.B*1.02)
	end
	props.ImageColor3=accent()
	local root=Icon(parent,mark,size,"Accent",props)
	Nexora:_AddPaint(function() root.ImageColor3=accent() end,root)
	local function body(angle,offset)
		local part=Icon(root,mark,size,"Text",{Size=UDim2.fromScale(1,1),ScaleType=Enum.ScaleType.Fit})
		New("UIGradient",{
			Rotation=angle,Offset=offset,Parent=part,
			Transparency=NumberSequence.new({
				NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(.497,0),
				NumberSequenceKeypoint.new(.503,1),NumberSequenceKeypoint.new(1,1),
			}),
		})
	end
	body(28.81,Vector2.new(-.126,0))
	body(-112.78,Vector2.new(0,-.111))
	return root
end

local function runLoading(gui,title,cfg,preview,logo)
	cfg=type(cfg)=="table" and cfg or {Enabled=cfg==true}
	if cfg.Cover=="theme" then
		local art=artwork[Nexora.ThemeName]
		cfg=table.clone(cfg)
		cfg.Cover=art and art.Image
		cfg.CoverSize=art and art.Size
		cfg.CoverOffset=art and art.Offset
	end
	local shown=preview or cfg.Enabled~=false
	local steps=cfg.Steps or {}
	if #steps==0 then steps={"Preparing interface"} end
	local minimum=shown and math.max(0,tonumber(cfg.StepTime) or .55) or 0
	local layer,spin,rows,count,fill,status,scroll
	local px,u=UDim2.fromOffset,UDim2.new
	local function nameOf(step)
		return tostring(type(step)=="table" and (step.Title or step.Name or "Loading") or step)
	end
	if shown then
		layer=New("Frame",{Name="Loading",Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(6,7,12),
			BackgroundTransparency=.57,BorderSizePixel=0,ZIndex=150,Parent=gui})
		local function box(p,x,y,w,h,c,r)
			return New("Frame",{Position=px(x,y),Size=px(w,h),BackgroundColor3=c or T.Card,
				BackgroundTransparency=c and 0 or 1,BorderSizePixel=0,Parent=p},r and {Corner(r)} or nil)
		end
		local function caption(p,str,x,y,w,h,size,color,center,bold)
			return Text(p,tostring(str),{Position=px(x,y),Size=px(w,h),TextSize=size,TextColor3=color,
				TextXAlignment=center and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left,
				Font=bold and T.FontBold or T.Font,TextTruncate=Enum.TextTruncate.AtEnd})
		end
		local sideOn=cfg.ShowSidebar~=false
		local root=box(layer,0,0,1,1)
		root.AnchorPoint=Vector2.new(.5,.5)
		root.Position=UDim2.fromScale(.5,.5)
		local scale=New("UIScale",{Parent=root})
		local left=box(root,0,0,304,244,T.Side,9)
		local right=box(root,316,0,304,244,T.Card,9)
		right.Visible=sideOn
		for _,p in {left,right} do
			New("UIStroke",{Color=T.Border,Parent=p})
		end
		local function fit()
			local v=gui.AbsoluteSize
			local stack=sideOn and v.X<v.Y
			local w=if stack or not sideOn then 304 else 620
			local h=if stack then 500 else 244
			root.Size=px(w,h)
			right.Position=stack and px(0,256) or px(316,0)
			scale.Scale=math.clamp(math.min((v.X-24)/w,(v.Y-24)/h),.1,1)
		end
		layer:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
		fit()
		New("UIGradient",{Rotation=78,Color=ColorSequence.new(T.Side:Lerp(T.Accent,.21),T.Side),Parent=left})
		left.BackgroundColor3=Color3.new(1,1,1)
		if cfg.Cover then
			local cover=New("ImageLabel",{Name="Cover",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,
				Image=resolveIcon(cfg.Cover),ImageRectOffset=cfg.CoverOffset or Vector2.zero,
				ImageRectSize=cfg.CoverSize or Vector2.zero,ScaleType=Enum.ScaleType.Crop,Parent=left},{Corner(9)})
			New("UIGradient",{Rotation=90,Transparency=NumberSequence.new({
				NumberSequenceKeypoint.new(0,.26),NumberSequenceKeypoint.new(.36,.73),
				NumberSequenceKeypoint.new(.78,.94),NumberSequenceKeypoint.new(1,1)}),Parent=cover})
		end
		local mark=cfg.Icon or logo or DEFAULT_LOGO
		BrandIcon(left,mark,64,{Position=px(120,4),ScaleType=Enum.ScaleType.Fit})
		caption(left,cfg.Title or title,12,62,280,36,24,T.Text,true,true)
		caption(left,cfg.Subtitle or "",12,100,280,22,13,T.Text,true,false)
		local details=cfg.Details
		if details==nil then
			local gameTitle=cfg.GameName or game.Name
			local place=cfg.PlaceId or game.PlaceId
			details=gameTitle..(cfg.ShowPlaceId==false and "" or "   ·   Place ID "..tostring(place))
		end
		caption(left,details,10,124,284,20,11,T.Sub,true,false)
		local ring
		ring,spin=Spinner(left,26,{Position=px(152,177)})
		spin(true)
		status=caption(left,"",14,202,276,22,12,T.Accent,true,true)
		caption(right,cfg.SidebarTitle or "Startup",20,13,205,28,15,T.Text,false,true)
		count=caption(right,"",227,13,56,28,12,T.Accent,false,true)
		count.TextXAlignment=Enum.TextXAlignment.Right
		local track=box(right,20,49,264,4,T.Off,2)
		fill=box(track,0,0,0,4,T.Accent,2)
		scroll=New("ScrollingFrame",{Name="Steps",Size=px(272,164),Position=px(16,66),CanvasSize=px(0,#steps*40),
			ScrollingDirection=Enum.ScrollingDirection.Y,BackgroundTransparency=1,BorderSizePixel=0,
			ScrollBarThickness=2,ScrollBarImageColor3=T.Accent,Parent=right})
		rows={}
		for i,step in ipairs(steps) do
			local row=box(scroll,0,(i-1)*40,266,36,T.Accent,5)
			row.BackgroundTransparency=1
			local num=caption(row,string.format("%02d",i),6,0,31,36,11,T.Sub,true,true)
			local check=Icon(row,"check",16,"Accent",{Position=px(13,10),Visible=false})
			local name=caption(row,nameOf(step),43,0,214,36,13,T.Sub,false,false)
			rows[i]=function(done)
				row.BackgroundTransparency=done and 1 or .88
				num.Visible=not done
				check.Visible=done
				num.TextColor3=T.Accent
				name.TextColor3=done and T.Sub or T.Text
			end
		end
	end
	for i,step in ipairs(steps) do
		if not gui.Parent then return end
		if shown then
			rows[i](false)
			status.Text=nameOf(step)
			count.Text=i.." / "..#steps
			scroll.CanvasPosition=Vector2.new(0,math.max(0,i*40-164))
		end
		local started=os.clock()
		local ok,err=true,nil
		if not preview and type(step)=="table" and step.Run then
			ok,err=pcall(step.Run,i,#steps)
		end
		if not gui.Parent then return end
		if not ok then
			warn("Startup step failed: "..nameOf(step),err)
			if shown then
				spin(false)
				status.Text="Failed: "..nameOf(step)
				status.TextColor3=Color3.fromRGB(255,132,141)
				task.wait(2)
				layer:Destroy()
			end
			return false
		end
		local remaining=minimum-(os.clock()-started)
		if remaining>0 then task.wait(remaining) end
		if not gui.Parent then return end
		if shown then
			rows[i](true)
			Tween(fill,{Size=u(i/#steps,0,1,0)},.15)
		end
	end
	if shown then
		spin(false)
		status.Text=cfg.FinishedText or "Ready"
		Icon(status.Parent,"check",24,"Accent",{Position=px(140,165)})
		task.wait(.33)
		if not gui.Parent then return end
		Tween(layer,{BackgroundTransparency=1},.18)
		for _,part in layer:GetDescendants() do
			if part:IsA("TextLabel") then Tween(part,{TextTransparency=1},.18)
			elseif part:IsA("ImageLabel") then Tween(part,{ImageTransparency=1},.18)
			elseif part:IsA("UIStroke") then Tween(part,{Transparency=1},.18) end
			if part:IsA("GuiObject") and part.BackgroundTransparency<1 then
				Tween(part,{BackgroundTransparency=1},.18)
			end
		end
		task.wait(.21)
		layer:Destroy()
	end
	return true
end

-- Illustrated preset switcher. A gallery can use full images or atlas regions.
-- Optional Home dashboard. Reported names are for display only.
local function homePage(tab,parent,opts)
	local player=Players.LocalPlayer
	local function clean(v)
		return type(v)=="string" and v:match("^%s*(.-)%s*$") or ""
	end
	local name=""
	if RunService:IsStudio() then
		name="Roblox Studio"
	else
		local report=identifyexecutor or getexecutorname
		if type(report)=="function" then
			local ok,result=pcall(report)
			if ok then name=clean(result) end
		end
	end
	local known=name~=""
	local pass=false
	for _,entry in ipairs(opts.SupportedExecutors or {}) do
		if known and clean(entry):lower()==name:lower() then pass=true break end
	end
	local status=not known and "Unknown" or pass and "Supported" or "Unsupported"
	local tone=Color3.fromHex(not known and "ffcf76" or pass and "61edbc" or "ff899b")
	local dark=Color3.fromHex("171923")
	local white=Color3.new(1,1,1)
	local dim=UDim2.new
	local px=UDim2.fromOffset
	local root=New("Frame",{Name="Home",BackgroundTransparency=1,Size=dim(1,0,0,310),Parent=parent})
	local function card(id,button)
		local f=New(button and "TextButton" or "Frame",{Name=id,BackgroundColor3=id=="Compatibility" and dark or "$Card",GlassKey="Solid",Parent=root},{Corner(8),Stroke("Border",.1)})
		if button then f.Text="" f.AutoButtonColor=false end
		return f
	end
	local function tint(f,color)
		New("Frame",{Size=dim(1,0,1,0),BackgroundColor3=color,BorderSizePixel=0,Parent=f},{Corner(8),
			New("UIGradient",{Rotation=25,Transparency=NumberSequence.new(.77,1)})})
	end
	local function label(f,x,y,width,str,size,color,bold)
		return Text(f,str,{Position=px(x,y),Size=dim(1,-width,0,26),TextSize=size,TextColor3=color or "$Text",Font=bold and T.FontBold or T.Font,TextTruncate=Enum.TextTruncate.AtEnd})
	end
	local hero=card("Profile")
	local art=New("ImageLabel",{Size=dim(1,0,1,0),BackgroundColor3=dark,ScaleType=Enum.ScaleType.Crop,Parent=hero},{Corner(8)})
	local function paint()
		local pic=artwork[Nexora.ThemeName] or artwork.Lunar
		art.Image=pic.Image art.ImageRectOffset=pic.Offset art.ImageRectSize=pic.Size
	end
	paint()
	Nexora:_AddPaint(paint,art)
	New("Frame",{Size=dim(1,0,1,0),BackgroundColor3=dark,Parent=hero},{Corner(8),New("UIGradient",{Transparency=NumberSequence.new({
		NumberSequenceKeypoint.new(0,.02),NumberSequenceKeypoint.new(.47,.13),NumberSequenceKeypoint.new(1,.9)})})})
	local avatar=New("ImageLabel",{Name="Headshot",BackgroundColor3=dark,Image="rbxthumb://type=AvatarHeadShot&id="..player.UserId.."&w=150&h=150",Parent=hero},{Corner(11),Stroke("Accent",.15)})
	local greet=label(hero,0,0,0,"Hello, "..player.DisplayName,22,white,true)
	local handle=label(hero,0,0,0,"@"..player.Name,13,Color3.fromHex("d9dbea"))
	local server=card("Server")
	tint(server,"$Accent")
	local function title(f,icon,str)
		Icon(f,icon,17,"Accent",{Position=px(18,18)})
		label(f,44,13,55,str,14,nil,true)
	end
	title(server,"monitor","Server")
	local count=label(server,18,50,30,"",13)
	local fill=New("Frame",{BackgroundColor3="$Accent",Parent=New("Frame",{Position=px(18,83),Size=dim(1,-36,0,5),BackgroundColor3="$Off",Parent=server},{Corner(3)})},{Corner(3)})
	local function metric(x,icon,caption)
		Icon(server,icon,15,"Sub",{Position=dim(x,17,0,105)})
		local title=label(server,0,0,0,caption,11,"$Sub")
		title.Position=dim(x,38,0,99) title.Size=dim(.5,-40,0,26)
		local v=label(server,0,0,0,"",12,nil,true)
		v.Position=dim(x,18,0,121) v.Size=dim(.5,-22,0,26)
		return v
	end
	local ping,elapsed=metric(0,"activity","Ping"),metric(.5,"clock","Session")
	local start=os.clock()
	local function tickStats()
		local n,m=#Players:GetPlayers(),Players.MaxPlayers
		count.Text="Players    "..n.." / "..m
		fill.Size=dim(math.clamp(n/math.max(m,1),0,1),0,1,0)
		local secs=math.floor(os.clock()-start)
		elapsed.Text=string.format("%02d:%02d:%02d",secs//3600,secs//60%60,secs%60)
		local ok,v=pcall(player.GetNetworkPing,player)
		ping.Text=ok and v>0 and math.round(v*1000).." ms" or "Local"
	end
	tickStats()
	task.spawn(function()
		while root:IsDescendantOf(game) and not Nexora._dead do
			task.wait(1)
			if root:IsDescendantOf(game) and tab._page.Visible and tab._ctx.win.Visible then tickStats() end
		end
	end)
	local client=card("Compatibility")
	tint(client,tone)
	Icon(client,"box",17,"Text",{Position=px(18,18),ImageColor3=tone})
	label(client,44,13,55,"Compatibility",14,white,true)
	label(client,18,54,34,known and name or "Unidentified client",19,white,true).Name="ClientName"
	local badge=New("Frame",{Position=px(18,105),Size=px(textWidth(status,fs(12),T.FontBold)+49,31),BackgroundColor3=tone,BackgroundTransparency=.84,Parent=client},{Corner(11)})
	Icon(badge,not known and "info" or pass and "check-circle" or "x",15,"Text",{Position=px(11,8),ImageColor3=tone})
	label(badge,32,2,35,status,12,tone,true).Name="Status"
	local links={}
	for i,opt in ipairs(opts.Shortcuts or {}) do
		local btn=card("Shortcut",true)
		local icon=New("Frame",{Position=px(15,17),Size=px(40,40),BackgroundColor3="$Accent",BackgroundTransparency=.84,Parent=btn},{Corner(7)})
		Icon(icon,opt.Icon or "grid",20,"Accent",{Position=px(10,10)})
		label(btn,68,11,98,opt.Title,14,nil,true)
		label(btn,68,35,98,opt.Description or "",11,"$Sub")
		Icon(btn,"chevron-right",16,"Sub",{Position=dim(1,-30,0,29)})
		btn.MouseEnter:Connect(function() Tween(icon,{BackgroundTransparency=.6}) end)
		btn.MouseLeave:Connect(function() Tween(icon,{BackgroundTransparency=.84}) end)
		btn.Activated:Connect(function() safe(opt.Callback) end)
		links[i]=btn
	end
	local function layout()
		local width=root.AbsoluteSize.X
		local narrow=width<535
		local small=width<380
		local pad=small and 15 or 23
		local side=small and 57 or 82
		local x=pad+side+pad
		hero.Size=dim(1,0,0,side+pad*2)
		avatar.Position=px(pad,pad) avatar.Size=px(side,side)
		greet.TextSize=fs(small and 16 or 22)
		greet.Position=px(x,pad+side/2-27) handle.Position=px(x,pad+side/2+2)
		greet.Size=dim(1,-x-12,0,29) handle.Size=greet.Size
		local y=side+pad*2+14
		local function place(f,i,h,one)
			local col=one and 0 or (i-1)%2
			f.Position=dim(col*.5,7*col,0,y+(narrow and i-1 or (i-1)//2)*(h+14))
			f.Size=dim(one and 1 or .5,one and 0 or -7,0,h)
		end
		place(server,narrow and 2 or 1,160,narrow)
		place(client,narrow and 1 or 2,160,narrow)
		y+=narrow and 348 or 174
		for i,btn in ipairs(links) do place(btn,i,74,narrow or i==#links and i%2==1) end
		root.Size=dim(1,0,0,y-14+88*math.ceil(#links/(narrow and 1 or 2)))
	end
	root:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout)
	layout()
	return {Name=name,Status=status,Supported=pass,Frame=root,Artwork=art}
end

local function gallery(tab,parent,spec)
	local options=spec.Items
	assert(type(options)=="table" and #options>0,"AddGallery requires Items")
	local holder=New("Frame",{Name="Gallery",Size=UDim2.new(1,0,0,86),BackgroundTransparency=1,Parent=parent})
	local buttons,selected={},nil
	local picker={}
	function picker:Get() return selected end
	function picker:Set(value,silent)
		if value~=nil and not buttons[value] then return false end
		selected=value
		for key,b in buttons do
			local on=value==key
			b.check.Visible=on
			b.stroke.Thickness=on and 2 or 1
			Tween(b.stroke,{Transparency=on and 0 or .87},.12)
		end
		if spec.Flag then Nexora.Flags[spec.Flag]=value end
		if not silent then safe(spec.Callback,value) end
		return true
	end
	local function flow()
		local cols=math.max(1,math.min(#options,math.floor((holder.AbsoluteSize.X+12)/129)))
		if cols==3 and #options==4 then cols=2 end
		local height=cols<3 and 70 or (holder.AbsoluteSize.X<625 and 76 or 86)
		holder.Size=UDim2.new(1,0,0,math.ceil(#options/cols)*(height+10)-10)
		for i,item in ipairs(options) do
			local tile=buttons[item.Title].tile
			local j=(i-1)%cols
			tile.Size=UDim2.new(1/cols,-12+12/cols,0,height)
			tile.Position=UDim2.new(j/cols,j*12/cols,0,math.floor((i-1)/cols)*(height+10))
		end
	end
	for _,item in ipairs(options) do
		local title=item.Title
		assert(title and not buttons[title],"Gallery titles must be unique")
		local tile=New("ImageButton",{
			Name=title,BackgroundColor3=item.Color or T.Element,AutoButtonColor=false,BorderSizePixel=0,
			Image=resolveIcon(item.Image) or "",ImageRectOffset=item.Offset or Vector2.zero,
			ImageRectSize=item.Size or Vector2.zero,ScaleType=Enum.ScaleType.Crop,Parent=holder,
		},{Corner(7)})
		local edge=New("UIStroke",{Color="$Accent",Transparency=.87,Parent=tile})
		local shade=New("Frame",{BackgroundColor3=Color3.fromRGB(7,8,17),BorderSizePixel=0,
			Size=UDim2.fromScale(1,1),Parent=tile},{Corner(7),New("UIGradient",{Rotation=90,Transparency=NumberSequence.new({
			NumberSequenceKeypoint.new(0,.99),NumberSequenceKeypoint.new(.42,.86),NumberSequenceKeypoint.new(1,.12)})})})
		Text(tile,title,{Font=T.FontBold,TextSize=14,TextColor3=Color3.new(1,1,1),TextTruncate=Enum.TextTruncate.AtEnd,
			Position=UDim2.new(0,12,1,-32),Size=UDim2.new(1,-20,0,23)})
		local check=New("Frame",{Position=UDim2.new(1,-31,0,9),Size=UDim2.fromOffset(21,21),
			BackgroundColor3="$Accent",Visible=false,Parent=tile},{Corner(10)})
		Icon(check,"check",15,"OnAccent",{Position=UDim2.fromOffset(3,3)})
		buttons[title]={tile=tile,stroke=edge,check=check}
		tile.MouseEnter:Connect(function()
			if selected~=title then Tween(edge,{Transparency=.27}) end
			Tween(shade,{BackgroundTransparency=.17})
		end)
		tile.MouseLeave:Connect(function()
			if selected~=title then Tween(edge,{Transparency=.87}) end
			Tween(shade,{BackgroundTransparency=0})
		end)
		tile.Activated:Connect(function() picker:Set(title) end)
		table.insert(Nexora._index,{title=title,desc=spec.Title or "Preset",frame=tile,ctx=tab._ctx})
	end
	holder:GetPropertyChangedSignal("AbsoluteSize"):Connect(flow)
	flow()
	if spec.Flag then Nexora.Options[spec.Flag]=picker end
	picker:Set(spec.Default,true)
	return picker
end

local WindowContext = {
    Badge = Badge,
    BrandIcon = BrandIcon,
    Checkbox = Checkbox,
    Corner = Corner,
    DEFAULT_LOGO = DEFAULT_LOGO,
    Elements = Elements,
    GetGlass = Nexora.GetGlass,
    GlassLayer = GlassLayer,
    Icon = Icon,
    IconAssets = IconAssets,
    List = List,
    New = New,
    Nexora = Nexora,
    Pad = Pad,
    Players = Players,
    RunService = RunService,
    Scroller = Scroller,
    SetGlass = Nexora.SetGlass,
    SetTheme = Nexora.SetTheme,
    Stroke = Stroke,
    Switch = Switch,
    T = T,
    TC = TC,
    TS = TS,
    Text = Text,
    ThemeOrder = ThemeOrder,
    Themes = Themes,
    Tween = Tween,
    UIS = UIS,
    _AddPaint = Nexora._AddPaint,
    _Prune = Nexora._Prune,
    _toggleDrop = Nexora._toggleDrop,
    artwork = artwork,
    attachBadge = attachBadge,
    attachTip = attachTip,
    cacheHttpImage = cacheHttpImage,
    connect = connect,
    fs = fs,
    gallery = gallery,
    glassOn = glassOn,
    homePage = homePage,
    imageSrc = imageSrc,
    isMove = isMove,
    isPress = isPress,
    pictures = pictures,
    resolveIcon = resolveIcon,
    resolveImage = resolveImage,
    runLoading = runLoading,
    safe = safe,
    setupTooltip = setupTooltip,
    textWidth = textWidth,
    updateBlur = updateBlur,
}
CoreModules.Window(WindowContext)

local json=game:GetService("HttpService")
local store={version=1,profiles={}}
local file,blocked
local function encode(v)
	local kind=typeof(v)
	if kind=="Color3" then return {color=v:ToHex()} end
	if kind=="EnumItem" then return {enum=v.EnumType==Enum.KeyCode and "Enum.KeyCode" or "Enum.UserInputType",name=v.Name} end
	if kind=="nil" then return {unset=true} end
	if kind=="table" then return table.clone(v) end
	return v
end

local function decode(v)
	if type(v)~="table" then return v end
	if v.unset then return nil end
	if v.color then return Color3.fromHex(v.color) end
	if v.enum=="Enum.KeyCode" then return Enum.KeyCode[v.name] end
	if v.enum=="Enum.UserInputType" then return Enum.UserInputType[v.name] end
	return table.clone(v)
end

function Nexora:_OpenConfigs(key)
	if file or blocked or type(key)~="string" then return end
	if type(readfile)~="function" or type(writefile)~="function" or type(isfile)~="function" then return end
	if not key:match("^[%w_%-]+$") or #key>64 then
		warn("Invalid ConfigKey. Using session storage.")
		return
	end
	file="Nexora_"..key..".json"
	local ok,err=pcall(function()
		if not isfile(file) then return end
		local data=json:JSONDecode(readfile(file))
		assert(type(data)=="table" and data.version==1 and type(data.profiles)=="table")
		for name,profile in data.profiles do
			assert(type(name)=="string" and type(profile)=="table" and type(profile.values)=="table")
		end
		if data.autoload and not data.profiles[data.autoload] then data.autoload=nil end
		store=data
	end)
	if not ok then
		blocked=true
		warn("Config file unreadable. Original left untouched.",err)
	end
end

local function commit(profiles,autoload)
	local nextStore={version=1,profiles=profiles,autoload=autoload}
	if blocked then return false end
	if file then
		local ok,err=pcall(function()
			local data=json:JSONEncode(nextStore)
			writefile(file,data)
			assert(readfile(file)==data,"Config verification failed")
		end)
		if not ok then warn("Config save failed",err) return false end
	end
	store=nextStore
	return true
end
function Nexora:ListConfigs()
	local names={}
	for k in store.profiles do table.insert(names,k) end
	table.sort(names)
	return names
end
function Nexora:RefreshConfigs(name)
	for _,manager in self._configLists do
		local list=manager.list
		local selected=name or list:Get()
		list:Refresh(self:ListConfigs())
		if selected and store.profiles[selected] then list:Set(selected,true) end
		manager.status:Set("Autoload  ·  "..(store.autoload or "Off").."     /     "..self:StorageLabel())
	end
end
function Nexora:StorageLabel()
	if blocked then return "Unreadable file · writes disabled" end
	return file or "Session only"
end
function Nexora:SetAutoload(name)
	if name~=nil and not store.profiles[name] then return false end
	if not commit(store.profiles,name) then return false end
	self:RefreshConfigs(name)
	return true
end
function Nexora:GetAutoload() return store.autoload end

function Nexora:UpdateConfig(name)
	if type(name)~="string" or name=="" then return false end
	local values={}
	for k,opt in self.Options do
		if type(k)=="string" and not k:match("^_config") and not opt.SkipConfig then
			values[k]=encode(self.Flags[k])
		end
	end
	local profiles=table.clone(store.profiles)
	profiles[name]={values=values,theme=self.ThemeName,glass=glassOn}
	if not commit(profiles,store.autoload) then return false end
	self:RefreshConfigs(name)
	return true
end
function Nexora:CreateConfig(name)
	local base=string.match(name or "","^%s*(.-)%s*$")
	if base=="" then base="Profile" end
	local pos=utf8.offset(base,33)
	if pos then base=base:sub(1,pos-1) end
	name=base
	local i=1
	while store.profiles[name] do name=base.." ("..i..")" i+=1 end
	if self:UpdateConfig(name) then return name end
end
function Nexora:LoadConfig(name)
	local saved=store.profiles[name]
	if not saved then return false end
	self.LoadingProfile=true
	local ok,err=pcall(function()
		for key,v in saved.values do
			local opt=self.Options[key]
			if opt and not opt.SkipConfig and not key:match("^_config") then
				local value=decode(v)
				local old=self.Flags[key]
				assert(value==nil or old==nil or typeof(old)==typeof(value),"Invalid value for "..key)
				opt:Set(value)
			end
		end
		self:SetTheme(saved.theme,true)
		self:SetGlass(saved.glass==true)
		if self.AfterLoad then self.AfterLoad() end
	end)
	self.LoadingProfile=false
	if not ok then warn("Unable to restore config",err) end
	return ok
end
function Nexora:DeleteConfig(name)
	if not store.profiles[name] then return false end
	local profiles=table.clone(store.profiles)
	profiles[name]=nil
	local auto=store.autoload
	if auto==name then auto=nil end
	if not commit(profiles,auto) then return false end
	self:RefreshConfigs()
	return true
end
function Nexora:Destroy()
	if self._dead then return end
	self._dead=true
	if self.OnClose then pcall(self.OnClose) end
	self:_CancelWipes()
	stopBlur()
	ConnectionManager:DisconnectAll()
	for _,w in self.Windows do if w.Gui.Parent then w.Gui:Destroy() end end
	for _,t in {self._conns,self.Windows,self._index,self._configLists,self._binds,self._paints,self._glass,self._glassLayers,self._tips,self._scrollers,self._drops,self.Options,self.Flags,self._keybinds or {}} do table.clear(t) end
end
return Nexora
