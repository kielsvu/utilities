-- Handles HTTP image downloads and executor-local caching.
return function(resolveIcon)
local IMAGE_FOLDER = "Nexora Hub/assets"

local function ensureImageFolder()
	if type(makefolder) ~= "function" then return false end
	for _,folder in ipairs({ "Nexora Hub", IMAGE_FOLDER }) do
		local exists = false
		if type(isfolder) == "function" then
			local ok, result = pcall(isfolder, folder)
			exists = ok and result == true
		end
		if not exists then pcall(makefolder, folder) end
	end
	if type(isfolder) == "function" then
		local ok, result = pcall(isfolder, IMAGE_FOLDER)
		return ok and result == true
	end
	return true
end

local function imageExtension(url)
	local path = tostring(url):match("^https?://[^?#]+") or tostring(url)
	local ext = path:match("%.([%w]+)$")
	ext = ext and string.lower(ext) or "png"
	if ext == "jpeg" then ext = "jpg" end
	if ext ~= "png" and ext ~= "jpg" and ext ~= "webp" and ext ~= "gif" then
		ext = "png"
	end
	return ext
end

local function imageCachePath(url)
	local hash = 5381
	for i = 1, #url do
		hash = (hash * 33 + string.byte(url, i)) % 4294967296
	end
	return IMAGE_FOLDER .. "/image_" .. string.format("%.0f", hash) .. "." .. imageExtension(url)
end

local function cacheHttpImage(url)
	if type(url) ~= "string" or not url:match("^https?://") then return nil end
	local writer, exists = writefile, isfile
	local getter = getcustomasset or getsynasset
	if type(writer) ~= "function" or type(getter) ~= "function" or not ensureImageFolder() then
		return nil
	end

	local path = imageCachePath(url)
	local cached = false
	if type(exists) == "function" then
		local ok, result = pcall(exists, path)
		cached = ok and result == true
	end

	if not cached then
		local ok, data = pcall(function() return game:HttpGet(url) end)
		if not ok or type(data) ~= "string" or #data == 0 then
			return nil
		end
		local saved = pcall(writer, path, data)
		if not saved then return nil end
		if type(exists) == "function" then
			local checkOk, result = pcall(exists, path)
			if not checkOk or result ~= true then return nil end
		end
	end

	local ok, asset = pcall(getter, path)
	if ok and type(asset) == "string" and asset ~= "" then return asset end
	return nil
end

local function imageSrc(v)
	if type(v) == "number" then return "rbxassetid://" .. v end
	if type(v) ~= "string" or v == "" then return "" end
	if v:match("^%d+$") then return "rbxassetid://" .. v end
	return v
end

local function resolveImage(v)
	local src = imageSrc(v)
	if src == "" then return "" end
	if src:match("^https?://") then
		return cacheHttpImage(src) or src
	end
	return resolveIcon(src)
end

local function loadIcon(img,id)
	local src
	if type(id) == "string" and id:match("^https?://") then
		src = cacheHttpImage(id) or id
	else
		src = resolveImage(tonumber(id) or id)
	end
	if not src or src == "" then return false end
	img.Image=src
	return true
end

return {
    Folder = IMAGE_FOLDER .. "/",
    Cache = cacheHttpImage,
    Source = imageSrc,
    Resolve = resolveImage,
    Load = loadIcon,
}
end
