-- Nexora UI V2.3.1 | Loads the theme, core services, and components before Library.lua.
local repo = "https://raw.githubusercontent.com/kielsvu/utilities/refs/heads/main/Nexora/"
local environment = (getgenv and getgenv()) or _G

local function loadModuleSet(folder, names)
    local modules = {}
    for _, name in ipairs(names) do
        local source = game:HttpGet(repo .. folder .. "/" .. name .. ".lua")
        local chunk = assert(loadstring(source), "Nexora: failed to compile " .. folder .. "/" .. name .. ".lua")
        modules[name] = chunk()
    end
    return modules
end

environment.__NEXORA_THEME_DATA = assert(loadstring(game:HttpGet(repo .. "Theme.lua")))()
environment.__NEXORA_CORE = loadModuleSet("Core", { 'Animation', 'Connections', 'Images', 'Input', 'Utility', 'Window' })
environment.__NEXORA_COMPONENTS = loadModuleSet("Components", { 'Basic', 'Button', 'Toggle', 'Slider', 'NumberInput', 'Dropdown', 'Textbox', 'Keybind', 'ColorPicker', 'RangeSlider', 'MultiSelect', 'Progress', 'Image', 'Tabs', 'ConfigManager' })
local ui = assert(loadstring(game:HttpGet(repo .. "Library.lua")))()

-- Edit this list to match the names you support.
local supportedExecutors = {
    "Roblox Studio",
    -- "Your client name",
}
-- LOADING SCREEN  |  Edit this block. Enabled=false hides the screen and skips display delays.
local loading = {
    Enabled = false,
    Title = "Nexora Studio",
    Subtitle = "by Peliy11",
    GameName = game.Name=="Game" and "Roblox" or game.Name, -- set your game title here
    PlaceId = game.PlaceId, -- 0 for an unpublished place
    ShowPlaceId = true,
    -- Details = "Any custom line of text", -- replaces game and ID
    Icon = "nexora",
    Cover = "theme",
    ShowSidebar = true,
    SidebarTitle = "Startup steps",
    FinishedText = "Ready",
    StepTime = .8, -- minimum seconds per visible step
    Steps = {
        {Title="Prepare interface", Run=function()
            if not game:IsLoaded() then game.Loaded:Wait() end
        end},
        {Title="Load interface icons", Run=function()
            local icons={}
            for _,item in ui.Gui:GetDescendants() do
                if item:IsA("ImageLabel") and item.Image~="" then table.insert(icons,item) end
            end
            game:GetService("ContentProvider"):PreloadAsync(icons)
        end},
        "Apply theme",
    },
}
local window=ui:CreateWindow({
    ConfigKey="NexoraUI_"..tostring(game.PlaceId), Loading=loading, Title="Nexora", ThemeStatus=true,
    Theme="Lunar", Glass=true, Size=Vector2.new(900,548), TabWidth=192, SearchWidth=211, Stars=false,
    MobileButton=game:GetService("UserInputService").TouchEnabled,
})
-- Add your tabs here. The library creates none by default.
local home = window:AddTab("Home", "layout-dashboard")
window:AddCategory("Customization")
local style=window:AddTab("Appearance","palette")
local colors=window:AddTab("Colors","droplet")
window:AddCategory("Preferences")
local profiles=window:AddTab("Profiles","folder-open")
home:AddHome({
    SupportedExecutors = supportedExecutors,
    Shortcuts = {
        {Title="Appearance", Description="Themes and effects", Icon="palette", Callback=function() style:Select() end},
        {Title="Profiles", Description="Saved configs", Icon="folder-open", Callback=function() profiles:Select() end},
    },
})
style:AddAppearance()
colors:AddThemeGrid(true)
profiles:AddSection({Title="Saved configs",Icon="save",Side="Full"}):AddConfigManager()

return window, ui
