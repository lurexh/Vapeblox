--[[
	Vape Lite Slider Component
	Horizontal slider for numeric value adjustment
]]

local component = {
	Index = 0,
	Max = 100,
	Type = 'Slider',
	Value = 50
}

local slider = Instance.new('TextButton')
slider.AutoButtonColor = false
slider.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
slider.BorderSizePixel = 0
slider.Size = UDim2.new(1, 0, 0, 50)
slider.Text = ''
slider.Parent = nil -- Set by parent

local corner = Instance.new('UICorner')
corner.CornerRadius = UDim.new(0, 6)
corner.Parent = slider

local title = Instance.new('TextLabel')
title.BackgroundTransparency = 1
title.Font = Enum.Font.Gotham
title.Position = UDim2.fromOffset(10, 2)
title.Size = UDim2.fromOffset(60, 30)
title.Text = 'Slider'
title.TextColor3 = Color3.fromRGB(200, 200, 200)
title.TextSize = 11
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = slider

local valuelabel = Instance.new('TextButton')
valuelabel.BackgroundTransparency = 1
valuelabel.Font = Enum.Font.Gotham
valuelabel.Position = UDim2.new(1, -69, 0, 9)
valuelabel.Size = UDim2.fromOffset(60, 15)
valuelabel.Text = '50'
valuelabel.TextColor3 = Color3.fromRGB(200, 200, 200)
valuelabel.TextSize = 11
valuelabel.TextXAlignment = Enum.TextXAlignment.Right
valuelabel.Parent = slider

local holder = Instance.new('Frame')
holder.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
holder.BorderSizePixel = 0
holder.Position = UDim2.fromOffset(10, 37)
holder.Size = UDim2.new(1, -20, 0, 2)
holder.Parent = slider

local fill = Instance.new('Frame')
fill.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
fill.BorderSizePixel = 0
fill.Size = UDim2.fromScale(0.5, 1)
fill.Parent = holder

local knobholder = Instance.new('Frame')
knobholder.AnchorPoint = Vector2.new(0.5, 0.5)
knobholder.BackgroundColor3 = slider.BackgroundColor3
knobholder.BorderSizePixel = 0
knobholder.Position = UDim2.fromScale(1, 0.5)
knobholder.Size = UDim2.fromOffset(24, 4)
knobholder.Parent = fill

local knob = Instance.new('Frame')
knob.AnchorPoint = Vector2.new(0.5, 0.5)
knob.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
knob.Position = UDim2.fromScale(0.5, 0.5)
knob.Size = UDim2.fromOffset(14, 14)
knob.Parent = knobholder

local knobCorner = Instance.new('UICorner')
knobCorner.CornerRadius = UDim.new(1, 0)
knobCorner.Parent = knob

component.Object = slider

function component:Color(hue, sat, val, isRainbow)
	fill.BackgroundColor3 = isRainbow and Color3.fromHSV((tick() % 5) / 5) or Color3.fromHSV(hue, sat, val)
	knob.BackgroundColor3 = fill.BackgroundColor3
end

function component:Load(data)
	if data.Value then
		self:SetValue(data.Value, nil, true)
	end
end

function component:Save(data)
	data[self.Name] = {
		Value = self.Value,
		Max = self.Max
	}
end

function component:SetValue(value, position, wasReleased)
	if not value then return end
	value = math.clamp(value, 0, self.Max)
	
	local scale = value / self.Max
	tweenFill(scale)
	
	self.Value = value
	valuelabel.Text = tostring(math.floor(value))
end

local function tweenFill(scale)
	fill.Size = UDim2.fromScale(math.clamp(scale, 0.04, 0.96), 1)
	knobholder.Position = UDim2.fromScale(math.clamp(scale, 0, 1), 0.5)
end

slider.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		local newPosition = math.clamp((input.Position.X - holder.AbsolutePosition.X) / holder.AbsoluteSize.X, 0, 1)
		component:SetValue(component.Max * newPosition, newPosition)
	end
end)

return component