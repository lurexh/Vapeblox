-- Vape Lite Loader Bootstrap
-- Handles file downloads and auto-updates
-- Compatible with Delta and other mobile executors

local isfile = isfile or function(file)
	local suc, res = pcall(function()
		return readfile(file)
	end)
	return suc and res ~= nil and res ~= ''
end
local delfile = delfile or function(file)
	pcall(function()
		writefile(file, '')
	end)
end

local function downloadFile(path, func)
	if not isfile(path) then
		local suc, res = pcall(function()
			return game:HttpGet('https://raw.githubusercontent.com/lurexh/Vapeblox/main/'..select(1, path:gsub('newvape/', '')), true)
		end)
		if not suc or res:sub(1, 1) == '<' or res == '' then
			warn('Vape Lite: Failed to download '..path)
			return nil
		end
		if path:find('.lua') then
			res = '--This watermark is used to delete the file if its cached, remove it to make the file persist after vape updates.\n'..res
		end
		pcall(function()
			writefile(path, res)
		end)
		return res
	end
	return (func or readfile)(path)
end

local function wipeFolder(path)
	if not isfolder(path) then return end
	for _, file in pcall(function() return listfiles(path) end) or {} do
		if file:find('loader') then continue end
		if isfile(file) then
			local content = pcall(function() return readfile(file) end) or ''
			if select(1, content:find('--This watermark is used to delete the file if its cached, remove it to make the file persist after vape updates.')) == 1 then
				delfile(file)
			end
		end
	end
end

for _, folder in {'newvape', 'newvape/games', 'newvape/profiles', 'newvape/assets', 'newvape/libraries', 'newvape/guis'} do
	pcall(function()
		if not isfolder(folder) then
			makefolder(folder)
		end
	end)
end

if not shared.VapeDeveloper then
	local success, hash = pcall(function()
		return game:HttpGet('https://raw.githubusercontent.com/lurexh/Vapeblox/main/commit.txt')
	end)

	local assetVer = '1'
	local commit = success and hash or 'main'

	local storedCommit = pcall(function() return readfile('newvape/profiles/commit.txt') end) or ''
	if commit == 'main' or storedCommit ~= commit then
		wipeFolder('newvape')
		wipeFolder('newvape/games')
		wipeFolder('newvape/guis')
		wipeFolder('newvape/libraries')
	end

	local storedAsset = pcall(function() return readfile('newvape/profiles/asset.txt') end) or ''
	if storedAsset ~= assetVer then
		wipeFolder('newvape/assets')
	end

	pcall(function()
		writefile('newvape/profiles/asset.txt', assetVer)
		writefile('newvape/profiles/commit.txt', commit)
	end)
end

local mainContent = downloadFile('newvape/main.lua', readfile)
if mainContent then
	return loadstring(mainContent, 'main')()
else
	-- Fallback: try loading main directly
	local suc, res = pcall(function()
		return game:HttpGet('https://raw.githubusercontent.com/lurexh/Vapeblox/main/src/main.lua', true)
	end)
	if suc and res and res:sub(1, 1) ~= '<' then
		return loadstring(res, 'main')()
	end
	error('Vape Lite: Failed to load')
end