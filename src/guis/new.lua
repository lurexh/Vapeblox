--[[
	Vape Lite Main GUI
	Entry point that initializes the GUI, watermark, and all modules
	Mobile-compatible (Delta, etc.)
]]

local vape = {}
local runService = game:GetService('RunService')
local playersService = game:GetService('Players')
local inputService = game:GetService('UserInputService')
local lplr = playersService.LocalPlayer

local gui = Instance.new('ScreenGui')
gui.Name = 'VapeLiteGUI'
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = game:GetService('CoreGui')

-- Watermark
local watermark = Instance.new('TextLabel')
watermark.BackgroundTransparency = 1
watermark.Position = UDim2.new(0, 10, 0, 10)
watermark.Size = UDim2.fromOffset(220, 20)
watermark.Font = Enum.Font.GothamBold
watermark.Text = 'Vape Lite | 0 FPS | User'
watermark.TextColor3 = Color3.fromRGB(255, 255, 255)
watermark.TextSize = 14
watermark.TextXAlignment = Enum.TextXAlignment.Left
watermark.Parent = gui

-- FPS counter
local fps = 0
local lastTick = tick()
runService.RenderStepped:Connect(function()
	local now = tick()
	local dt = now - lastTick
	lastTick = now
	fps = math.floor(1 / dt)
	
	local name = lplr and lplr.Name or 'Unknown'
	watermark.Text = string.format('Vape Lite | %d FPS | %s', fps, name)
end)

-- Notification system
local notifications = {}
local notificationY = 50 -- Start below watermark

function vape:CreateNotification(title, text, duration, type)
	duration = duration or 5
	type = type or 'info'
	
	local notif = Instance.new('Frame')
	notif.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
	notif.BorderSizePixel = 0
	notif.Position = UDim2.new(0, 10, 0, notificationY)
	notif.Size = UDim2.fromOffset(260, 60)
	notif.Parent = gui
	notif.ZIndex = 10
	
	local corner = Instance.new('UICorner')
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = notif
	
	local stroke = Instance.new('UIStroke')
	stroke.Color = Color3.fromRGB(60, 60, 70)
	stroke.Transparency = 0.3
	stroke.Parent = notif
	
	local titleLabel = Instance.new('TextLabel')
	titleLabel.BackgroundTransparency = 1
	titleLabel.Font = Enum.Font.GothamBold
	titleLabel.Position = UDim2.fromOffset(8, 4)
	titleLabel.Size = UDim2.fromOffset(244, 16)
	titleLabel.Text = title
	titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	titleLabel.TextSize = 14
	titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	titleLabel.Parent = notif
	
	local textLabel = Instance.new('TextLabel')
	textLabel.BackgroundTransparency = 1
	textLabel.Font = Enum.Font.Gotham
	textLabel.Position = UDim2.fromOffset(8, 20)
	textLabel.Size = UDim2.fromOffset(244, 36)
	textLabel.Text = text or ''
	textLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
	textLabel.TextSize = 12
	textLabel.TextXAlignment = Enum.TextXAlignment.Left
	textLabel.TextWrapped = true
	textLabel.Parent = notif
	
	notificationY = notificationY + 70
	
	table.insert(notifications, {Object = notif, Time = tick(), Duration = duration})
	
	task.delay(duration, function()
		if notif and notif.Parent then
			notif:Destroy()
		end
		-- Reposition remaining notifications
		notificationY = 50
		for _, n in ipairs(notifications) do
			if n.Object and n.Object.Parent then
				n.Object.Position = UDim2.new(0, 10, 0, notificationY)
				notificationY = notificationY + 70
			end
		end
	end)
end

-- GUI container (Main Window)
local mainFrame = Instance.new('Frame')
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Position = UDim2.fromOffset(50, 100)
mainFrame.Size = UDim2.fromOffset(220, 400)
mainFrame.Visible = false
mainFrame.Parent = gui
mainFrame.ZIndex = 5

local mainCorner = Instance.new('UICorner')
mainCorner.CornerRadius = UDim.new(0, 8)
mainCorner.Parent = mainFrame

local mainStroke = Instance.new('UIStroke')
mainStroke.Color = Color3.fromRGB(60, 60, 70)
mainStroke.Transparency = 0.3
mainStroke.Parent = mainFrame

local titleBar = Instance.new('TextLabel')
titleBar.BackgroundTransparency = 1
titleBar.Font = Enum.Font.GothamBold
titleBar.Size = UDim2.new(1, 0, 0, 30)
titleBar.Text = 'Vape Lite'
titleBar.TextColor3 = Color3.fromRGB(255, 255, 255)
titleBar.TextSize = 16
titleBar.TextXAlignment = Enum.TextXAlignment.Left
titleBar.Position = UDim2.fromOffset(10, 5)
titleBar.Parent = mainFrame

local closeBtn = Instance.new('TextButton')
closeBtn.BackgroundTransparency = 1
closeBtn.Position = UDim2.new(1, -25, 0, 5)
closeBtn.Size = UDim2.fromOffset(20, 20)
closeBtn.Text = 'X'
closeBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
closeBtn.TextSize = 14
closeBtn.ZIndex = 6
closeBtn.Parent = mainFrame

closeBtn.MouseButton1Click:Connect(function()
	mainFrame.Visible = false
end)

-- Dragging (mobile-compatible with Touch input)
local dragging = false
local dragInput, mousePos, framePos
mainFrame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		mousePos = input.Position
		framePos = mainFrame.Position
		
		local conn
		conn = input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
				if conn then conn:Disconnect() end
			end
		end)
	end
end)

mainFrame.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.TouchMovement then
		dragInput = input
	end
end)

inputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		local delta = input.Position - mousePos
		mainFrame.Position = UDim2.new(framePos.X.Scale, framePos.X.Offset + delta.X, framePos.Y.Scale, framePos.Y.Offset + delta.Y)
	end
end)

-- Toggle key (Right Shift) - PC
inputService.InputBegan:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.RightShift then
		mainFrame.Visible = not mainFrame.Visible
	end
end)

-- Custom Category UI
local customCategory = Instance.new('TextButton')
customCategory.AutoButtonColor = false
customCategory.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
customCategory.BorderSizePixel = 0
customCategory.Font = Enum.Font.Gotham
customCategory.Name = 'CustomCategory'
customCategory.Position = UDim2.fromOffset(10, 40)
customCategory.Size = UDim2.new(1, -20, 0, 40)
customCategory.Text = '    Custom'
customCategory.TextColor3 = Color3.fromRGB(0, 170, 255)
customCategory.TextSize = 14
customCategory.TextXAlignment = Enum.TextXAlignment.Left
customCategory.Visible = false
customCategory.Parent = mainFrame
customCategory.ZIndex = 5

local customCorner = Instance.new('UICorner')
customCorner.CornerRadius = UDim.new(0, 6)
customCorner.Parent = customCategory

customCategory.MouseEnter:Connect(function()
	customCategory.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
end)

customCategory.MouseLeave:Connect(function()
	customCategory.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
end)

-- Module system
vape.Modules = {}
vape.Categories = {}
vape.Settings = {}
vape.Loaded = false
vape.GUIColor = {Hue = 0, Sat = 1, Val = 1, Rainbow = false}
vape.RainbowMode = {Value = 'Gradient'}

-- Register Custom category
vape.Categories.Custom = {
	Name = 'Custom',
	Object = customCategory,
	Modules = {}
}

function vape:RegisterModule(categoryName, moduleName, moduleObj)
	if not self.Categories[categoryName] then
		self.Categories[categoryName] = {
			Name = categoryName,
			Modules = {}
		}
	end
	self.Categories[categoryName].Modules[moduleName] = moduleObj
	self.Modules[moduleName] = moduleObj
	
	-- Show category button if Custom
	if categoryName == 'Custom' then
		customCategory.Visible = true
	end
end

function vape:Load()
	self.Loaded = true
	-- Load all modules
end

function vape:Save()
	-- Save settings
end

function vape:Clean(connection)
	-- Store connection for cleanup
end

function vape:Uninject()
	gui:Destroy()
end

function vape:Remove(name)
	-- Remove module
end

function vape:LoadOptions(module, data)
	-- Load options for module
end

function vape:SaveOptions(module)
	return {}
end

function vape:TextColor(hue, sat, val)
	return Color3.fromHSV(hue, sat, val)
end

function vape:Color()
	return 0
end

-- Mobile toggle button (floating) - positioned below watermark
local mobileToggle = Instance.new('TextButton')
mobileToggle.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
mobileToggle.BorderSizePixel = 0
mobileToggle.Position = UDim2.new(0, 10, 0, 35)
mobileToggle.Size = UDim2.fromOffset(55, 30)
mobileToggle.Text = 'Vape'
mobileToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
mobileToggle.TextSize = 14
mobileToggle.Font = Enum.Font.GothamBold
mobileToggle.Parent = gui
mobileToggle.ZIndex = 10

local mobileCorner = Instance.new('UICorner')
mobileCorner.CornerRadius = UDim.new(0, 8)
mobileCorner.Parent = mobileToggle

mobileToggle.MouseButton1Click:Connect(function()
	mainFrame.Visible = not mainFrame.Visible
end)

-- Set shared.vape before loading modules so they can reference it
shared.vape = vape

-- Load Custom modules (CheatDetector)
local suc, err = pcall(function()
	local cheatDetector = loadstring(game:HttpGet('https://raw.githubusercontent.com/lurexh/Vapeblox/main/src/modules/Custom/CheatDetector.lua', true), 'CheatDetector')()
	if cheatDetector then
		vape:RegisterModule('Custom', 'CheatDetector', cheatDetector)
	end
end)

if not suc then
	warn('Vape Lite: Failed to load CheatDetector: '..tostring(err))
end

-- Return the vape object
return vape