--[[n	Vape Lite Toggle Component
	Checkbox-style toggle switch for enabling/disabling features
	]]

local component = {
	Enabled = false,
	Index = 0,
	Name = 'Toggle',
	Type = 'Toggle'
}

local isHover = false
local toggle = Instance.new('TextButton')
toggle.AutoButtonColor = false
toggle.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
toggle.BorderSizePixel = 0
toggle.Font = Enum.Font.Gotham
toggle.Size = UDim2.new(1, 0, 0, 30)
toggle.Text = '    Toggle'
toggle.TextColor3 = Color3.fromRGB(200, 200, 200)
toggle.TextSize = 14
toggle.TextXAlignment = Enum.TextXAlignment.Left

local corner = Instance.new('UICorner')
corner.CornerRadius = UDim.new(0, 6)
corner.Parent = toggle

local holder = Instance.new('Frame')
holder.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
holder.Name = 'Holder'
holder.Position = UDim2.new(1, -32, 0, 9)
holder.Size = UDim2.fromOffset(24, 12)
holder.Parent = toggle

local holderCorner = Instance.new('UICorner')
holderCorner.CornerRadius = UDim.new(1, 0)
holderCorner.Parent = holder

local knob = Instance.new('Frame')
knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
knob.Position = UDim2.fromOffset(2, 2)
knob.Size = UDim2.fromOffset(8, 8)
knob.Parent = holder

local knobCorner = Instance.new('UICorner')
knobCorner.CornerRadius = UDim.new(1, 0)
knobCorner.Parent = knob

component.Object = toggle

function component:Color(hue, sat, val, isRainbow)
	if self.Enabled then
		holder.BackgroundColor3 = isRainbow and Color3.fromHSV((tick() % 5) / 5) or Color3.fromHSV(hue, sat, val)
	end
end

function component:Load(data)
	if self.Enabled ~= data.Enabled then
		self:Toggle()
	end
end

function component:Save(data)
	data[self.Name] = {
		Enabled = self.Enabled
	}
end

function component:Toggle()
	self.Enabled = not self.Enabled
	holder.BackgroundColor3 = self.Enabled and Color3.fromRGB(0, 170, 255) or Color3.fromRGB(60, 60, 70)
	knob.Position = UDim2.fromOffset(self.Enabled and 14 or 2, 2)
end

toggle.MouseEnter:Connect(function()
	isHover = true
	if not component.Enabled then
		holder.BackgroundColor3 = Color3.fromRGB(80, 80, 90)
	end
end)

toggle.MouseLeave:Connect(function()
	isHover = false
	if not component.Enabled then
		holder.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
	end
end)

toggle.MouseButton1Click:Connect(function()
	component:Toggle()
end)

return component