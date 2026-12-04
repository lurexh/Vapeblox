--[[
	Vape Lite Visual Modules
	ESP, Watermark, Tracers
]]

local runService = game:GetService('RunService')
local playersService = game:GetService('Players')
local lplr = playersService.LocalPlayer
local camera = workspace.CurrentCamera

local visual = {}

local espDrawings = {}

-- ESP
local esp = {
	Enabled = false,
	Box = true,
	Name = true,
	Health = true,
	Distance = true,
	Color = Color3.fromRGB(255, 255, 255)
}

function esp:Toggle()
	self.Enabled = not self.Enabled
	if not self.Enabled then
		for player, drawings in pairs(espDrawings) do
			for _, d in pairs(drawings) do
				d:Remove()
			end
			espDrawings[player] = nil
		end
	end
end

function esp:CreateDrawings(player)
	local box = Drawing.new('Square')
	box.Thickness = 2
	box.Color = esp.Color
	box.Filled = false
	box.Visible = false

	local name = Drawing.new('Text')
	name.Size = 14
	name.Color = esp.Color
	name.Center = true
	name.Outline = true
	name.Visible = false

	local health = Drawing.new('Text')
	health.Size = 14
	health.Color = Color3.fromRGB(0, 255, 0)
	health.Center = true
	health.Outline = true
	health.Visible = false

	espDrawings[player] = {Box = box, Name = name, Health = health}
end

playersService.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function()
		if esp.Enabled then
			esp:CreateDrawings(player)
		end
	end)
end)

runService.RenderStepped:Connect(function()
	if not esp.Enabled then return end

	for _, player in pairs(playersService:GetPlayers()) do
		if player ~= lplr and player.Character and player.Character:FindFirstChild('HumanoidRootPart') and player.Character:FindFirstChild('Humanoid') then
			local rootPart = player.Character.HumanoidRootPart
			local humanoid = player.Character.Humanoid
			local position, onScreen = camera:WorldToViewportPoint(rootPart.Position)

			if not espDrawings[player] then
				esp:CreateDrawings(player)
			end

			local d = espDrawings[player]
			if onScreen then
				local size = math.clamp(1 / position.Z, 0.1, 1) * 500
				
				if esp.Box then
					d.Box.Size = Vector2.new(size, size * 1.6)
					d.Box.Position = Vector2.new(position.X - size / 2, position.Y - size / 2)
					d.Box.Visible = true
				else
					d.Box.Visible = false
				end

				if esp.Name then
					d.Name.Text = player.Name
					d.Name.Position = Vector2.new(position.X, position.Y - size / 2 - 20)
					d.Name.Visible = true
				else
					d.Name.Visible = false
				end

				if esp.Health then
					d.Health.Text = math.floor(humanoid.Health)..'/'..math.floor(humanoid.MaxHealth)
					d.Health.Position = Vector2.new(position.X, position.Y + size / 2 + 10)
					d.Health.Visible = true
				else
					d.Health.Visible = false
				end
			else
				d.Box.Visible = false
				d.Name.Visible = false
				d.Health.Visible = false
			end
		end
	end
end)

visual.ESP = esp

-- Watermark is handled in the main GUI

return visual