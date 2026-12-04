--[[
	Vape Lite Main GUI
	Entry point that initializes the GUI, watermark, and all modules
]]

local vape = {}

local gui = Instance.new('ScreenGui')
gui.Name = 'VapeLiteGUI'
gui.ResetOnSpawn = false
gui.Parent = game:GetService('CoreGui')

-- Watermark
local watermark = Instance.new('TextLabel')
watermark.BackgroundTransparency = 1
watermark.Position = UDim2.new(0, 10, 0, 10)
watermark.Size = UDim2.fromOffset(200, 20)
watermark.Font = Enum.Font.GothamBold
watermark.Text = 'Vape Lite | 0 FPS | User'
watermark.TextColor3 = Color3.fromRGB(255, 255, 255)
watermark.TextSize = 14
watermark.TextXAlignment = Enum.TextXAlignment.Left
watermark.Parent = gui

-- FPS counter
local fps = 0
local lastTick = tick()
game:GetService('RunService').RenderStepped:Connect(function()
	local now = tick()
	local dt = now - lastTick
	lastTick = now
	fps = math.floor(1 / dt)
	
	local playersService = game:GetService('Players')
	local lplr = playersService.LocalPlayer
	local name = lplr and lplr.Name or 'Unknown'
	
	watermark.Text = string.format('Vape Lite | %d FPS | %s', fps, name)
end)

-- GUI container
local mainFrame = Instance.new('Frame')
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Position = UDim2.fromOffset(100, 100)
mainFrame.Size = UDim2.fromOffset(220, 300)
mainFrame.Visible = false
mainFrame.Parent = gui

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
closeBtn.Parent = mainFrame

closeBtn.MouseButton1Click:Connect(function()
	mainFrame.Visible = false
end)

-- Dragging
local dragging = false
local dragInput, mousePos, framePos
mainFrame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		mousePos = input.Position
		framePos = mainFrame.Position
	end
end)

mainFrame.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.TouchMovement then
		dragInput = input
	end
end)

game:GetService('UserInputService').InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		local delta = input.Position - mousePos
		mainFrame.Position = UDim2.new(framePos.X.Scale, framePos.X.Offset + delta.X, framePos.Y.Scale, framePos.Y.Offset + delta.Y)
	end
end)

game:GetService('UserInputService').InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = false
	end
end)

-- Toggle key (Right Shift)
local inputService = game:GetService('UserInputService')
inputService.InputBegan:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.RightShift then
		mainFrame.Visible = not mainFrame.Visible
	end
end)

-- Module system
vape.Modules = {}
vape.Categories = {}
vape.Settings = {}
vape.Loaded = false
vape.GUIColor = {Hue = 0, Sat = 1, Val = 1, Rainbow = false}
vape.RainbowMode = {Value = 'Gradient'}

function vape:CreateNotification(title, text, duration, type)
	-- Simple notification
	print(string.format('[Vape Lite Notification] %s: %s', title, text or ''))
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

-- Mobile toggle button (floating)
local mobileToggle = Instance.new('TextButton')
mobileToggle.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
mobileToggle.BorderSizePixel = 0
mobileToggle.Position = UDim2.new(0, 10, 0, 40)
mobileToggle.Size = UDim2.fromOffset(50, 30)
mobileToggle.Text = 'Vape'
mobileToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
mobileToggle.TextSize = 14
mobileToggle.Font = Enum.Font.GothamBold
mobileToggle.Visible = inputService.TouchEnabled
mobileToggle.Parent = gui

local mobileCorner = Instance.new('UICorner')
mobileCorner.CornerRadius = UDim.new(0, 8)
mobileCorner.Parent = mobileToggle

mobileToggle.MouseButton1Click:Connect(function()
	mainFrame.Visible = not mainFrame.Visible
end)

-- Return the vape object
return vape