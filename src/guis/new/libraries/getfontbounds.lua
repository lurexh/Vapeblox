--[[
	Vape Lite Font Bounds
	Text measurement utilities for UI layout
]]

local getfontbounds = {}

local textService = game:GetService('TextService')
local fontsize = Instance.new('TextLabel')
fontsize.Parent = nil

function getfontbounds:Get(text, size, font)
	fontsize.Text = text
	fontsize.Size = size
	if typeof(font) == 'Font' then
		fontsize.Font = font
	end

	return textService:GetTextBoundsAsync(fontsize)
end

return getfontbounds