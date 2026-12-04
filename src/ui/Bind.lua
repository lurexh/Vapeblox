--[[n	Vape Lite Bind Component
	Keybind input for module activation
	]]

local component = {
	Key = Enum.KeyCode.RightShift,
	Type = 'Bind'
}

local inputService = game:GetService('UserInputService')

local bindButton = Instance.new('TextButton')
bindButton.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
bindButton.BorderSizePixel = 0
bindButton.Font = Enum.Font.Gotham
bindButton.Size = UDim2.fromOffset(60, 24)
bindButton.Text = 'RightShift'
bindButton.TextColor3 = Color3.fromRGB(200, 200, 200)
bindButton.TextSize = 12

local bindCorner = Instance.new('UICorner')
bindCorner.CornerRadius = UDim.new(0, 4)
bindCorner.Parent = bindButton

component.Object = bindButton

function component:Load(data)
	if data.Key then
		self.Key = data.Key
		bindButton.Text = self.Key.Name
	end
end

function component:Save(data)
	data[self.Name] = {
		Key = self.Key
	}
end

function component:SetKey(key)
	self.Key = key
	bindButton.Text = key.Name
end

bindButton.MouseButton1Click:Connect(function()
	bindButton.Text = '...'
	local conn
	conn = inputService.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Keyboard then
			component:SetKey(input.KeyCode)
			conn:Disconnect()
		end
	end)
end)

return component