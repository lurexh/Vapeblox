--[[
	Vape Lite - Universal Self-Contained Loader
	Zero file system dependencies. Works in Delta mobile.
	Just: loadstring(game:HttpGet('URL', true))()
]]

local playersService = game:GetService('Players')
local runService = game:GetService('RunService')
local inputService = game:GetService('UserInputService')
local lplr = playersService.LocalPlayer

-- ========== NOTIFICATION SYSTEM ==========
local notifications = {}
local notifY = 50

local function notify(title, text, duration)
	duration = duration or 5
	local n = Instance.new('Frame')
	n.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
	n.BorderSizePixel = 0
	n.Position = UDim2.new(0, 10, 0, notifY)
	n.Size = UDim2.fromOffset(260, 60)
	n.Parent = game:GetService('CoreGui')
	n.ZIndex = 10
	Instance.new('UICorner', n).CornerRadius = UDim.new(0, 6)
	local s = Instance.new('UIStroke', n)
	s.Color = Color3.fromRGB(60, 60, 70)
	s.Transparency = 0.3
	local tl = Instance.new('TextLabel')
	tl.BackgroundTransparency = 1
	tl.Font = Enum.Font.GothamBold
	tl.Position = UDim2.fromOffset(8, 4)
	tl.Size = UDim2.fromOffset(244, 16)
	tl.Text = title
	tl.TextColor3 = Color3.new(1, 1, 1)
	tl.TextSize = 14
	tl.TextXAlignment = Enum.TextXAlignment.Left
	tl.Parent = n
	local bl = Instance.new('TextLabel')
	bl.BackgroundTransparency = 1
	bl.Font = Enum.Font.Gotham
	bl.Position = UDim2.fromOffset(8, 20)
	bl.Size = UDim2.fromOffset(244, 36)
	bl.Text = text or ''
	bl.TextColor3 = Color3.fromRGB(200, 200, 200)
	bl.TextSize = 12
	bl.TextXAlignment = Enum.TextXAlignment.Left
	bl.TextWrapped = true
	bl.Parent = n
	notifY = notifY + 70
	table.insert(notifications, n)
	task.delay(duration, function()
		n:Destroy()
		notifY = 50
		for _, v in ipairs(notifications) do
			if v.Parent then
				v.Position = UDim2.new(0, 10, 0, notifY)
				notifY = notifY + 70
			end
		end
		notifications = {}
	end)
end

-- ========== WATERMARK ==========
local wm = Instance.new('TextLabel')
wm.BackgroundTransparency = 1
wm.Position = UDim2.new(0, 10, 0, 10)
wm.Size = UDim2.fromOffset(220, 20)
wm.Font = Enum.Font.GothamBold
wm.Text = 'Vape Lite | 0 FPS | ' .. (lplr and lplr.Name or 'User')
wm.TextColor3 = Color3.new(1, 1, 1)
wm.TextSize = 14
wm.TextXAlignment = Enum.TextXAlignment.Left
wm.Parent = game:GetService('CoreGui')

local fps, lastTick = 0, tick()
runService.RenderStepped:Connect(function()
	local now = tick()
	fps = math.floor(1 / (now - lastTick))
	lastTick = now
	wm.Text = 'Vape Lite | ' .. fps .. ' FPS | ' .. (lplr and lplr.Name or 'User')
end)

-- ========== MAIN MENU WINDOW ==========
local win = Instance.new('Frame')
win.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
win.BorderSizePixel = 0
win.Position = UDim2.new(0, 50, 0, 100)
win.Size = UDim2.fromOffset(220, 400)
win.Visible = false
win.Parent = game:GetService('CoreGui')
win.ZIndex = 5
Instance.new('UICorner', win).CornerRadius = UDim.new(0, 8)
local ws = Instance.new('UIStroke', win)
ws.Color = Color3.fromRGB(60, 60, 70)
ws.Transparency = 0.3

local title = Instance.new('TextLabel')
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.Size = UDim2.new(1, 0, 0, 30)
title.Text = 'Vape Lite'
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 16
title.TextXAlignment = Enum.TextXAlignment.Left
title.Position = UDim2.fromOffset(10, 5)
title.Parent = win

local closeBtn = Instance.new('TextButton')
closeBtn.BackgroundTransparency = 1
closeBtn.Position = UDim2.new(1, -25, 0, 5)
closeBtn.Size = UDim2.fromOffset(20, 20)
closeBtn.Text = 'X'
closeBtn.TextColor3 = Color3.fromRGB(0.8, 0.8, 0.8)
closeBtn.TextSize = 14
closeBtn.ZIndex = 6
closeBtn.Parent = win
closeBtn.MouseButton1Click:Connect(function() win.Visible = false end)

-- Dragging (mouse + touch)
local dragging, startPos, winPos = false, nil, nil
win.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		startPos = i.Position
		winPos = win.Position
	end
end)
win.InputChanged:Connect(function(i)
	if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.TouchMovement) then
		local delta = i.Position - startPos
		win.Position = UDim2.new(winPos.X.Scale, winPos.X.Offset + delta.X, winPos.Y.Scale, winPos.Y.Offset + delta.Y)
	end
end)
inputService.InputEnded:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
		dragging = false
	end
end)

-- ========== MOBILE TOGGLE BUTTON ==========
local mb = Instance.new('TextButton')
mb.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
mb.BorderSizePixel = 0
mb.Position = UDim2.new(0, 10, 0, 35)
mb.Size = UDim2.fromOffset(55, 30)
mb.Text = 'Vape'
mb.TextColor3 = Color3.new(1, 1, 1)
mb.TextSize = 14
mb.Font = Enum.Font.GothamBold
mb.Parent = game:GetService('CoreGui')
mb.ZIndex = 10
Instance.new('UICorner', mb).CornerRadius = UDim.new(0, 8)
mb.MouseButton1Click:Connect(function() win.Visible = not win.Visible end)

-- ========== TOGGLE KEY (RightShift) ==========
inputService.InputBegan:Connect(function(i)
	if i.KeyCode == Enum.KeyCode.RightShift then
		win.Visible = not win.Visible
	end
end)

-- ========== CUSTOM CATEGORY ==========
local cat = Instance.new('TextButton')
cat.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
cat.BorderSizePixel = 0
cat.Font = Enum.Font.Gotham
cat.Position = UDim2.new(0, 10, 0, 40)
cat.Size = UDim2.new(1, -20, 0, 40)
cat.Text = '    Custom'
cat.TextColor3 = Color3.fromRGB(0, 170, 255)
cat.TextSize = 14
cat.TextXAlignment = Enum.TextXAlignment.Left
cat.Visible = false
cat.Parent = win
cat.ZIndex = 5
Instance.new('UICorner', cat).CornerRadius = UDim.new(0, 6)

-- ========== CHEAT DETECTOR (Universal) ==========
local cheatDetector = {
	Enabled = false,
	DetectFlight = true,
	DetectAimbot = true,
	DetectNoclip = true,
	DetectSpeed = true
}

local flagged = {}
local camLook, lastPos = {}

local function detectCheat(player, flag)
	if player == lplr then return end -- Don't flag Vape Lite user
	local key = player.Name .. ':' .. flag
	if flagged[key] then return end
	flagged[key] = true
	notify('Cheat Detected', player.Name .. ' flagged: ' .. flag, 30)
	task.delay(30, function() flagged[key] = nil end)
end

runService.Stepped:Connect(function()
	if not cheatDetector.Enabled then return end
	for _, p in pairs(playersService:GetPlayers()) do
		if p ~= lplr and p.Character then
			local hrp = p.Character:FindFirstChild('HumanoidRootPart')
			local hum = p.Character:FindFirstChild('Humanoid')
			if cheatDetector.DetectFlight and hrp and hum then
				if hrp.AssemblyLinearVelocity.Y > 50 and hum.FloorMaterial == Enum.Material.Air then
					detectCheat(p, 'Flight')
				end
				for _, obj in pairs(hrp:GetChildren()) do
					if obj:IsA('BodyVelocity') or obj:IsA('AlignPosition') or obj:IsA('LinearVelocity') then
						detectCheat(p, 'Flight (BodyMover)')
					end
				end
			end
			if cheatDetector.DetectSpeed and hrp and hum then
				if hum.WalkSpeed > 25 then
					detectCheat(p, 'Speed (WalkSpeed)')
				end
				local lp = lastPos[p]
				if lp then
					local d = (hrp.Position - lp).Magnitude
					if d > 20 and d < 1000 then
						detectCheat(p, 'Speed (Teleport)')
					end
				end
				lastPos[p] = hrp.Position
			end
			if cheatDetector.DetectNoclip then
				for _, part in pairs(p.Character:GetDescendants()) do
					if part:IsA('BasePart') and not part.CanCollide then
						if part.Name == 'HumanoidRootPart' or part.Name == 'Head' or part.Name == 'Torso' then
							detectCheat(p, 'Noclip')
						end
					end
				end
			end
		end
	end
	if cheatDetector.DetectAimbot then
		if lplr.Character then
			local myHRP = lplr.Character:FindFirstChild('HumanoidRootPart')
			if myHRP then
				local camLookVec = workspace.CurrentCamera.CFrame.LookVector
				local camPos = workspace.CurrentCamera.CFrame.Position
				for _, p in pairs(playersService:GetPlayers()) do
					if p ~= lplr and p.Character then
						local tHRP = p.Character:FindFirstChild('HumanoidRootPart')
						if tHRP then
							local toTarget = (tHRP.Position - camPos).Unit
							local dot = camLookVec:Dot(toTarget)
							if dot > 0.98 and (myHRP.Position - tHRP.Position).Magnitude < 100 then
								local last = camLook[p]
								if last and math.abs(last - dot) < 0.001 then
									detectCheat(p, 'Aimbot (Camera lock)')
								end
								camLook[p] = dot
							end
						end
					end
				end
			end
		end
	end
end)

-- ========== CUSTOM TOGGLE ==========
cat.MouseButton1Click:Connect(function()
	cheatDetector.Enabled = not cheatDetector.Enabled
	cat.BackgroundColor3 = cheatDetector.Enabled and Color3.fromRGB(0, 170, 0) or Color3.fromRGB(35, 35, 40)
end)

-- Show custom category
cat.Visible = true

-- ========== DONE ==========
notify('Vape Lite', 'Loaded successfully. Press RightShift or tap Vape button.', 5)