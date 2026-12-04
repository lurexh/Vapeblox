--[[n	Vape Lite Movement Modules
	Speed Bypass, Fly, Phase/Noclip
	]]

local runService = game:GetService('RunService')
local playersService = game:GetService('Players')
local lplr = playersService.LocalPlayer

local movement = {}

-- Speed Bypass
local speed = {
	Enabled = false,
	Velocity = 50
}

function speed:Toggle()
	self.Enabled = not self.Enabled
end

runService.Stepped:Connect(function()
	if speed.Enabled and lplr.Character and lplr.Character:FindFirstChild('HumanoidRootPart') then
		local hrp = lplr.Character.HumanoidRootPart
		local moveDir = lplr.Character.Humanoid.MoveDirection
		if moveDir.Magnitude > 0 then
			hrp.CFrame = hrp.CFrame * CFrame.new(moveDir.X * speed.Velocity * 0.05, 0, moveDir.Z * speed.Velocity * 0.05)
		end
	end
end)

-- Fly
local fly = {
	Enabled = false,
	Velocity = 50
}

local bodyVelocity = nil

function fly:Toggle()
	self.Enabled = not self.Enabled
	if self.Enabled and lplr.Character and lplr.Character:FindFirstChild('HumanoidRootPart') then
		bodyVelocity = Instance.new('BodyVelocity')
		bodyVelocity.MaxForce = Vector3.new(4000, 4000, 4000)
		bodyVelocity.Velocity = Vector3.new(0, 0, 0)
		bodyVelocity.Parent = lplr.Character.HumanoidRootPart
	elseif not self.Enabled and bodyVelocity then
		bodyVelocity:Destroy()
		bodyVelocity = nil
	end
end

runService.Stepped:Connect(function()
	if fly.Enabled and bodyVelocity and lplr.Character and lplr.Character:FindFirstChild('HumanoidRootPart') then
		local hrp = lplr.Character.HumanoidRootPart
		local moveDir = lplr.Character.Humanoid.MoveDirection
		local cam = workspace.CurrentCamera
		local vel = (cam.CFrame.LookVector * moveDir.Z + cam.CFrame.RightVector * moveDir.X) * fly.Velocity
		bodyVelocity.Velocity = vel
	end
end)

-- Phase/Noclip
local noclip = {
	Enabled = false
}

function noclip:Toggle()
	self.Enabled = not self.Enabled
end

runService.Stepped:Connect(function()
	if noclip.Enabled and lplr.Character then
		for _, part in pairs(lplr.Character:GetDescendants()) do
			if part:IsA('BasePart') then
				part.CanCollide = false
			end
		end
	end
end)

movement.Speed = speed
movement.Fly = fly
movement.Noclip = noclip

return movement