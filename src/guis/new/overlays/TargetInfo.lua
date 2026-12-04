--[[
	Vape Lite Target Info Overlay
	Displays information about the current target
]]

local overlay = {}

local playersService = game:GetService('Players')
local lplr = playersService.LocalPlayer
local camera = workspace.CurrentCamera

local targetInfo = Instance.new('TextLabel')
targetInfo.BackgroundTransparency = 1
targetInfo.Position = UDim2.new(0.5, 0, 0, 50)
targetInfo.Size = UDim2.fromOffset(200, 30)
targetInfo.Font = Enum.Font.GothamBold
targetInfo.Text = 'Target: None'
targetInfo.TextColor3 = Color3.fromRGB(255, 255, 255)
targetInfo.TextSize = 18
targetInfo.TextStrokeTransparency = 0.5
targetInfo.Visible = false
targetInfo.Parent = game:GetService('CoreGui')

overlay.TargetInfo = targetInfo

function overlay:Update(target)
	if target then
		targetInfo.Text = 'Target: ' .. target.Name
		targetInfo.Visible = true
	else
		targetInfo.Visible = false
	end
end

return overlay