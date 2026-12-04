--[[n	Vape Lite Combat Modules
	Silent Aim, Hitbox Expander, Aimbot
	]]

local runService = game:GetService('RunService')
local playersService = game:GetService('Players')
local lplr = playersService.LocalPlayer
local camera = workspace.CurrentCamera

local combat = {}

-- Silent Aim
local silentAim = {
	Enabled = false,
	HitChance = 100,
	TargetPart = 'Head',
	WallCheck = false
}

function silentAim:Toggle()
	self.Enabled = not self.Enabled
end

-- Hook gun fire functions
local function hookFire()
	-- Hook into remote events for silent aim
	for _, v in pairs(getgc()) do
		if type(v) == 'function' then
			local info = debug.getinfo(v)
			if info.name and (info.name:find('Fire') or info.name:find('Shoot')) then
				hookfunction(v, function(...)
					if silentAim.Enabled and math.random(1, 100) <= silentAim.HitChance then
						local target = getClosestTarget()
						if target then
							-- Spoof shot packet to hit target
							local args = {...}
							-- Modify args to aim at target
						end
					end
					return v(...)
				end)
			end
		end
	end
end

function getClosestTarget()
	local closest, dist = nil, math.huge
	for _, player in pairs(playersService:GetPlayers()) do
		if player ~= lplr and player.Character and player.Character:FindFirstChild('HumanoidRootPart') then
			local mag = (lplr.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
			if mag < dist then
				dist = mag
				closest = player
			end
		end
	end
	return closest
end

-- Hitbox Expander
local hitboxExpander = {
	Enabled = false,
	Size = 5
}

function hitboxExpander:Toggle()
	self.Enabled = not self.Enabled
end

runService.Stepped:Connect(function()
	if hitboxExpander.Enabled then
		for _, player in pairs(playersService:GetPlayers()) do
			if player ~= lplr and player.Character then
				local hrp = player.Character:FindFirstChild('HumanoidRootPart')
				local head = player.Character:FindFirstChild('Head')
				if hrp then
					hrp.Size = Vector3.new(hitboxExpander.Size, hitboxExpander.Size, hitboxExpander.Size)
				end
				if head then
					head.Size = Vector3.new(hitboxExpander.Size, hitboxExpander.Size, hitboxExpander.Size)
				end
			end
		end
	end
end)

-- Aimbot
local aimbot = {
	Enabled = false,
	Smoothness = 0.1,
	TargetPart = 'Head',
	FOV = 100
}

function aimbot:Toggle()
	self.Enabled = not self.Enabled
end

runService.RenderStepped:Connect(function()
	if aimbot.Enabled then
		local target = getClosestTarget()
		if target and target.Character and target.Character:FindFirstChild(aimbot.TargetPart) then
			local targetPos = target.Character[aimbot.TargetPart].Position
			local camPos = camera.CFrame.Position
			local lookAt = CFrame.lookAt(camPos, targetPos)
			local current = camera.CFrame
			camera.CFrame = current:Lerp(lookAt, aimbot.Smoothness)
		end
	end
end)

combat.SilentAim = silentAim
combat.HitboxExpander = hitboxExpander
combat.Aimbot = aimbot

return combat