--[[
	Vape Lite Custom Modules
	CheatDetector - Universal cheat detection for all games
	Detects: Flight, Aimbot, Noclip, Speed
	Shows 30s notification with player name and flag
	Does NOT flag Vape Lite user
]]

local runService = game:GetService('RunService')
local playersService = game:GetService('Players')
local lplr = playersService.LocalPlayer
local camera = workspace.CurrentCamera

local cheatDetector = {
	Enabled = false,
	DetectFlight = true,
	DetectAimbot = true,
	DetectNoclip = true,
	DetectSpeed = true,
	NotificationDuration = 30
}

local flaggedPlayers = {}
local lastCameraLook = {}
local lastPosition = {}
local lastHumanoidState = {}

-- Check if player is the Vape Lite user (local player)
local function isVapeUser(player)
	return player == lplr
end

-- Send notification for 30 seconds
local function notifyCheat(player, flag)
	if isVapeUser(player) then
		return -- Don't flag ourselves
	end

	local flagKey = player.Name .. ':' .. flag
	if flaggedPlayers[flagKey] then
		return -- Already flagged this player for this reason
	end

	flaggedPlayers[flagKey] = true

	-- Send notification via vape system if available
	if vape and vape.CreateNotification then
		vape:CreateNotification('Cheat Detected', player.Name .. ' flagged for: ' .. flag, 30, 'alert')
	else
		print('[Vape Lite CheatDetector] ' .. player.Name .. ' flagged for: ' .. flag)
	end

	-- Auto-clear flag after notification duration
	task.delay(30, function()
		flaggedPlayers[flagKey] = nil
	end)
end

-- Detect Flight (BodyVelocity, AlignPosition, excessive Y velocity without jump)
local function checkFlight(player)
	if not player.Character then return end
	local hrp = player.Character:FindFirstChild('HumanoidRootPart')
	local humanoid = player.Character:FindFirstChild('Humanoid')
	if not hrp or not humanoid then return end

	-- Check for BodyVelocity or AlignPosition (fly exploits)
	for _, obj in pairs(hrp:GetChildren()) do
		if obj:IsA('BodyVelocity') or obj:IsA('AlignPosition') or obj:IsA('LinearVelocity') then
			notifyCheat(player, 'Flight (BodyMover detected)')
			return
		end
	end

	-- Check for excessive vertical velocity without jumping
	if hrp.AssemblyLinearVelocity.Y > 50 and humanoid.FloorMaterial == Enum.Material.Air then
		notifyCheat(player, 'Flight (Air velocity)')
		return
	end
end

-- Detect Aimbot (camera snapping to players)
local function checkAimbot()
	if not lplr.Character then return end
	local myHRP = lplr.Character:FindFirstChild('HumanoidRootPart')
	if not myHRP then return end

	local camLook = camera.CFrame.LookVector
	local camPos = camera.CFrame.Position

	for _, player in pairs(playersService:GetPlayers()) do
		if player ~= lplr and player.Character then
			local targetHRP = player.Character:FindFirstChild('HumanoidRootPart')
			if targetHRP then
				local toTarget = (targetHRP.Position - camPos).Unit
				local dot = camLook:Dot(toTarget)

				-- If camera is looking almost directly at player (>0.98) and they're close
				if dot > 0.98 and (myHRP.Position - targetHRP.Position).Magnitude < 100 then
					local lastLook = lastCameraLook[player]
					if lastLook and math.abs(lastLook - dot) < 0.001 then
						-- Camera is locked on target
						notifyCheat(player, 'Aimbot (Camera lock)')
					end
					lastCameraLook[player] = dot
				end
			end
		end
	end
end

-- Detect Noclip (CanCollide = false on other players' parts)
local function checkNoclip()
	for _, player in pairs(playersService:GetPlayers()) do
		if player ~= lplr and player.Character then
			for _, part in pairs(player.Character:GetDescendants()) do
				if part:IsA('BasePart') and part.CanCollide == false then
					-- Only flag if it's normally collidable (HRP, Head, etc.)
					if part.Name == 'HumanoidRootPart' or part.Name == 'Head' or part.Name == 'Torso' then
						notifyCheat(player, 'Noclip (CanCollide disabled)')
						return
					end
				end
			end
		end
	end
end

-- Detect Speed (CFrame manipulation, WalkSpeed modification)
local function checkSpeed()
	for _, player in pairs(playersService:GetPlayers()) do
		if player ~= lplr and player.Character then
			local hrp = player.Character:FindFirstChild('HumanoidRootPart')
			local humanoid = player.Character:FindFirstChild('Humanoid')
			if hrp and humanoid then
				-- Check WalkSpeed modification
				if humanoid.WalkSpeed > 25 then
					notifyCheat(player, 'Speed (WalkSpeed modified)')
					return
				end

				-- Check CFrame teleporting (large position jumps)
				local lastPos = lastPosition[player]
				if lastPos then
					local dist = (hrp.Position - lastPos).Magnitude
					if dist > 20 and dist < 1000 then -- Reasonable teleport range
						notifyCheat(player, 'Speed (CFrame teleport)')
					end
				end
				lastPosition[player] = hrp.Position
			end
		end
	end
end

-- Main detection loop
runService.Stepped:Connect(function()
	if not cheatDetector.Enabled then return end

	if cheatDetector.DetectFlight then
		for _, player in pairs(playersService:GetPlayers()) do
			checkFlight(player)
		end
	end

	if cheatDetector.DetectAimbot then
		checkAimbot()
	end

	if cheatDetector.DetectNoclip then
		checkNoclip()
	end

	if cheatDetector.DetectSpeed then
		checkSpeed()
	end
end)

-- Clean up tracking when players leave
playersService.PlayerRemoving:Connect(function(player)
	flaggedPlayers[player.Name .. ':Flight'] = nil
	flaggedPlayers[player.Name .. ':Aimbot'] = nil
	flaggedPlayers[player.Name .. ':Noclip'] = nil
	flaggedPlayers[player.Name .. ':Speed'] = nil
	lastCameraLook[player] = nil
	lastPosition[player] = nil
	lastHumanoidState[player] = nil
end)

function cheatDetector:Toggle()
	self.Enabled = not self.Enabled
end

return cheatDetector