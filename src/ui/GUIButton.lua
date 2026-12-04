--[[n	Vape Lite GUI Button Component
	Generic button for actions and interactions
	]]

local component = {
	Name = 'Button',
	Type = 'Button'
}

local button = Instance.new('TextButton')
button.AutoButtonColor = false
button.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
button.BorderSizePixel = 0
button.Font = Enum.Font.Gotham
button.Size = UDim2.new(1, 0, 0, 30)
button.Text = 'Button'
button.TextColor3 = Color3.fromRGB(255, 255, 255)
button.TextSize = 14

local corner = Instance.new('UICorner')
corner.CornerRadius = UDim.new(0, 6)
corner.Parent = button

component.Object = button

function component:Color(hue, sat, val, isRainbow)
	button.TextColor3 = isRainbow and Color3.fromHSV((tick() % 5) / 5) or Color3.fromHSV(hue, sat, val)
end

return component