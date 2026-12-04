--[[n	Vape Lite Module Component
	Individual module button with toggle state and options container
	]]

local component = {
	Category = '',
	Enabled = false,
	ExtraText = '',
	Index = 0,
	Name = 'Module',
	Options = {},
	Visible = true,
	Dev = false
}

local isHover = false
local button = Instance.new('TextButton')
button.AutoButtonColor = false
button.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
button.BorderSizePixel = 0
button.Font = Enum.Font.Gotham
button.Name = 'ModuleButton'
button.Size = UDim2.new(1, 0, 0, 40)
button.Text = '    Module'
button.TextColor3 = Color3.fromRGB(200, 200, 200)
button.TextSize = 14
button.TextXAlignment = Enum.TextXAlignment.Left

local corner = Instance.new('UICorner')
corner.CornerRadius = UDim.new(0, 6)
corner.Parent = button

local modulechildren = Instance.new('Frame')
modulechildren.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
modulechildren.BorderSizePixel = 0
modulechildren.Name = 'ModuleChildren'
modulechildren.Size = UDim2.new(1, 0, 0, 0)
modulechildren.Visible = false
modulechildren.Parent = button

local windowlist = Instance.new('UIListLayout')
windowlist.HorizontalAlignment = Enum.HorizontalAlignment.Center
windowlist.SortOrder = Enum.SortOrder.LayoutOrder
windowlist.Parent = modulechildren

local dotsButton = Instance.new('TextButton')
dotsButton.BackgroundTransparency = 1
dotsButton.Name = 'Dots'
dotsButton.Position = UDim2.new(1, -25, 0, 0)
dotsButton.Size = UDim2.fromOffset(25, 40)
dotsButton.Text = ''
dotsButton.Parent = button

local dots = Instance.new('ImageLabel')
dots.BackgroundTransparency = 1
dots.Name = 'Dots'
dots.Position = UDim2.fromOffset(4, 12)
dots.Size = UDim2.fromOffset(3, 16)
dots.Parent = dotsButton

local divider = Instance.new('Frame')
divider.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
divider.BackgroundTransparency = 0.5
divider.BorderSizePixel = 0
divider.Name = 'Divider'
divider.Position = UDim2.new(0, 0, 1, -1)
divider.Size = UDim2.new(1, 0, 0, 1)
divider.Visible = false
divider.Parent = button

component.Object = button
component.Children = modulechildren

function component:Color(hue, sat, val, isRainbow)
	if self.Enabled then
		button.BackgroundColor3 = isRainbow and Color3.fromHSV((tick() % 5) / 5) or Color3.fromHSV(hue, sat, val)
		button.TextColor3 = Color3.new(1, 1, 1)
	end
end

function component:Destroy()
end

function component:Load(data)
	if data.Enabled ~= nil then
		self.Enabled = data.Enabled
		button.BackgroundColor3 = self.Enabled and Color3.fromRGB(0, 170, 255) or Color3.fromRGB(35, 35, 40)
	end
end

function component:Save(data)
	data[self.Name] = {
		Enabled = self.Enabled,
		Visible = self.Visible
	}
end

function component:SetVisible(isVisible, isLoad)
	self.Visible = isVisible
	button.Visible = isVisible
end

function component:Toggle()
	self.Enabled = not self.Enabled
	button.BackgroundColor3 = self.Enabled and Color3.fromRGB(0, 170, 255) or Color3.fromRGB(35, 35, 40)
end

button.MouseEnter:Connect(function()
	isHover = true
	if not component.Enabled then
		button.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
	end
end)

button.MouseLeave:Connect(function()
	isHover = false
	if not component.Enabled then
		button.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
	end
end)

button.MouseButton1Click:Connect(function()
	component:Toggle()
end)

return component