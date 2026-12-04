--[[n	Vape Lite Color Library
	Color manipulation utilities for theming
	]]

local color = {}

function color.HSV(h, s, v)
	return Color3.fromHSV(h, s, v)
end

function color.Light(c, amount)
	local h, s, v = c:ToHSV()
	return Color3.fromHSV(h, math.clamp(s - amount, 0, 1), math.clamp(v + amount, 0, 1))
end

function color.Dark(c, amount)
	local h, s, v = c:ToHSV()
	return Color3.fromHSV(h, math.clamp(s + amount, 0, 1), math.clamp(v - amount, 0, 1))
end

function color.Rainbow(offset)
	return Color3.fromHSV((tick() % 5) / 5 + (offset or 0), 1, 1)
end

function color.FromRGB(r, g, b)
	return Color3.fromRGB(r, g, b)
end

return color