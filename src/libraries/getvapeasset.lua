--[[n	Vape Lite Asset Loader
	Handles loading images and assets for the UI
	]]

local getvapeasset = {}

local assets = {}

function getvapeasset:Load(path)
	if assets[path] then
		return assets[path]
	end

	-- For mobile compatibility, return a placeholder or attempt to load
	local success, result = pcall(function()
		return game:GetService('HttpService'):GetAsync('https://raw.githubusercontent.com/lurexh/Vapeblox/main/newvape/assets/'..path)
	end)

	if success then
		assets[path] = result
		return result
	end

	return ''
end

function getvapeasset:GetIcon(name)
	return 'rbxassetid://0' -- Placeholder, replace with actual asset IDs
end

return getvapeasset