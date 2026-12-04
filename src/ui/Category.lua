--[[n	Vape Lite Category Component
	Category header for grouping modules
	]]

local component = {
	Name = 'Category',
	Type = 'Category'
}

local categoryLabel = Instance.new('TextLabel')
categoryLabel.BackgroundTransparency = 1
categoryLabel.Font = Enum.Font.GothamBold
categoryLabel.Size = UDim2.new(1, 0, 0, 25)
categoryLabel.Text = 'Category'
categoryLabel.TextColor3 = Color3.fromRGB(0, 170, 255)
categoryLabel.TextSize = 14
categoryLabel.TextXAlignment = Enum.TextXAlignment.Left

component.Object = categoryLabel

function component:Color(hue, sat, val, isRainbow)
	categoryLabel.TextColor3 = isRainbow and Color3.fromHSV((tick() % 5) / 5) or Color3.fromHSV(hue, sat, val)
end

return component