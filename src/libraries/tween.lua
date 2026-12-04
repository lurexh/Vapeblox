--[[n	Vape Lite Tween Library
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

function tween:Cancel(obj)
	-- TweenService doesn't have a direct cancel, but we can create a new tween to override
end

return tween