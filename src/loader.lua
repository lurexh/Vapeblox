-- Vape Lite Loader
-- Simple, universal: just HttpGet

local suc, res = pcall(function()
    return game:HttpGet('https://raw.githubusercontent.com/lurexh/Vapeblox/main/src/guis/new.lua', true)
end)

if not suc or res:sub(1, 1) == '<' then
    error('Vape Lite: Failed to load')
end

return loadstring(res, 'guis')()