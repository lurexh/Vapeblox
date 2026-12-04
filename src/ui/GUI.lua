--[[n	Vape Lite GUI Component
	Main window container with draggable support and mobile-friendly design
	]]

local component = {
	Buttons = {},
	Type = 'MainWindow'
}

local inputService = game:GetService('UserInputService')
local playersService = game:GetService('Players')
local lplr = playersService.LocalPlayer

local window = Instance.new('TextButton')
window.AutoButtonColor = false
window.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
window.Name = 'GUICategory'
window.Position = UDim2.fromOffset(6, 60)
window.Size = UDim2.fromOffset(220, 42)
window.Text = ''
window.Visible = false
window.Parent = game:GetService('CoreGui')

local corner = Instance.new('UICorner')
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = window

local stroke = Instance.new('UIStroke')
stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
stroke.Color = Color3.fromRGB(60, 60, 70)
stroke.Transparency = 0.3
stroke.Parent = window

local logo = Instance.new('ImageLabel')
logo.BackgroundTransparency = 1
logo.Name = 'VapeLogo'
logo.Position = UDim2.fromOffset(12, 11)
logo.Size = UDim2.fromOffset(55, 16)
logo.Text = 'Vape Lite'
logo.TextColor3 = Color3.fromRGB(255, 255, 255)
logo.TextSize = 16
logo.Font = Enum.Font.GothamBold
logo.Parent = window

local closeButton = Instance.new('TextButton')
closeButton.BackgroundTransparency = 1
closeButton.Position = UDim2.new(1, -30, 0, 5)
closeButton.Size = UDim2.fromOffset(24, 24)
closeButton.Text = 'X'
closeButton.TextColor3 = Color3.fromRGB(200, 200, 200)
closeButton.TextSize = 14
closeButton.Font = Enum.Font.GothamBold
closeButton.Parent = window

local children = Instance.new('Frame')
children.BackgroundTransparency = 1
children.Position = UDim2.fromOffset(0, 37)
children.Size = UDim2.new(1, 0, 1, -37)
children.Parent = window

local windowlist = Instance.new('UIListLayout')
windowlist.HorizontalAlignment = Enum.HorizontalAlignment.Center
windowlist.SortOrder = Enum.SortOrder.LayoutOrder
windowlist.Parent = children

local settingsButton = Instance.new('TextButton')
settingsButton.BackgroundTransparency = 1
settingsButton.Position = UDim2.new(1, -40, 0, 0)
settingsButton.Size = UDim2.fromOffset(40, 37)
settingsButton.Text = 'S'
settingsButton.TextColor3 = Color3.fromRGB(200, 200, 200)
settingsButton.TextSize = 14
settingsButton.Font = Enum.Font.GothamBold
settingsButton.Parent = window

component.Object = window

-- Dragging logic (mobile-compatible)
local dragging = false
local dragInput, mousePos, framePos

window.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		mousePos = input.Position
		framePos = window.Position

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

window.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.TouchMovement then
		dragInput = input
	end
end)

inputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		local delta = input.Position - mousePos
		window.Position = UDim2.new(framePos.X.Scale, framePos.X.Offset + delta.X, framePos.Y.Scale, framePos.Y.Offset + delta.Y)
	end
end)

closeButton.MouseButton1Click:Connect(function()
	window.Visible = false
end)

settingsButton.MouseButton1Click:Connect(function()
	-- Settings pane would open here
end)

function component:Color(hue, sat, val, isRainbow)
	for _, button in self.Buttons do
		if button.Enabled then
			button.Object.TextColor3 = isRainbow and Color3.fromHSV((tick() % 5) / 5) or Color3.fromHSV(hue, sat, val)
		end
	end
end

function component:Load(data)
	if data.Position then
		window.Position = UDim2.fromOffset(data.Position.X, data.Position.Y)
	end
end

function component:Save(data)
	data.Main = {
		Position = {
			X = window.Position.X.Offset,
			Y = window.Position.Y.Offset
		}
	}
end

-- Component factory
for index, comp in pairs(components or {}) do
	component['Create'..index] = function(_, props)
		return comp(props, children, component)
	end
end

return component