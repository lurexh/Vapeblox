--[[n	Vape Lite Prediction Library
	Handles target prediction for silent aim and aimbot
	]]

local prediction = {}

local runService = game:GetService('RunService')

function prediction.predictPosition(position, velocity, ping)
	if not velocity or not ping then
		return position
	end

	local time = ping / 1000
	return position + (velocity * time)
end

function prediction.getPing()
	local stats = game:GetService('Stats')
	local ping = stats.Network.ServerStatsItem['Data Ping']:GetValue()
	return math.floor(ping)
end

function prediction.getVelocity(character)
	local rootPart = character:FindFirstChild('HumanoidRootPart')
	if rootPart then
		return rootPart.AssemblyLinearVelocity
	end
	return Vector3.new(0, 0, 0)
end

return prediction