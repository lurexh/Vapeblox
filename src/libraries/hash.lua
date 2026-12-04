--[[n	Vape Lite Hash Library
	Simple hashing utilities for integrity checks
	]]

local hash = {}

function hash.simple(str)
	local h = 0
	for i = 1, #str do
		h = (h * 31 + string.byte(str, i)) % 2^32
	end
	return h
end

return hash