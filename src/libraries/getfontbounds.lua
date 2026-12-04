--[[n	Vape Lite Font Bounds
	Text measurement utilities for UI layout
	]]

local getfontbounds = {}

local textService = game:GetService('TextService')

function getfontbounds:Get(text, font, size, maxWidth)
	local bounds = textService:GetTextSize(text, size, font, Vector2.new(maxWidth or math.huge, math.huge))
	return bounds
end

return getfontbounds