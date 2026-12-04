--[[
	Vape Lite Text GUI Overlay
	Displays text notifications and info
]]

local overlay = {}

local textGUI = Instance.new('TextLabel')
textGUI.BackgroundTransparency = 1
textGUI.Position = UDim2.new(0, 10, 0, 10)
textGUI.Size = UDim2.fromOffset(300, 20)
textGUI.Font = Enum.Font.Gotham
textGUI.Text = 'Vape Lite'
textGUI.TextColor3 = Color3.fromRGB(255, 255, 255)
textGUI.TextSize = 14
textGUI.TextXAlignment = Enum.TextXAlignment.Left
textGUI.Visible = false
textGUI.Parent = game:GetService('CoreGui')

overlay.TextGUI = textGUI

function overlay:Show(text, duration)
	textGUI.Text = text
	textGUI.Visible = true
	task.delay(duration or 3, function()
		textGUI.Visible = false
	end)
end

return overlay