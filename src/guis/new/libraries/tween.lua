--[[
	Vape Lite Tween Library
	Smooth animation utilities for UI transitions
]]

local tween = {}
local TweenService = game:GetService('TweenService')

function tween:Tween(obj, info, props)
	local tweenInfo = TweenInfo.new(
		info.Time or 0.2,
		info.EasingStyle or Enum.EasingStyle.Quad,
		info.EasingDirection or Enum.EasingDirection.Out
	)
	local t = TweenService:Create(obj, tweenInfo, props)
	t:Play()
	return t
end

function tween:Cancel(obj, index)
	index = self[index or 'tweens']
	if index[obj] then
		index[obj]:Cancel()
		index[obj] = nil
	end
end

return tween