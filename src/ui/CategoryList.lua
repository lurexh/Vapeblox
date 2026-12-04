--[[n	Vape Lite Category List Component
	Manages the list of categories and modules
	]]

local component = {
	Categories = {},
	Modules = {}
}

local categoryList = Instance.new('Frame')
categoryList.BackgroundTransparency = 1
categoryList.Size = UDim2.new(1, 0, 1, 0)
categoryList.Parent = nil -- Set by parent

local listLayout = Instance.new('UIListLayout')
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Padding = UDim.new(0, 2)
listLayout.Parent = categoryList

component.Object = categoryList

function component:AddCategory(name)
	local cat = Instance.new('TextLabel')
	cat.BackgroundTransparency = 1
	cat.Font = Enum.Font.GothamBold
	cat.Size = UDim2.new(1, 0, 0, 25)
	cat.Text = name
	cat.TextColor3 = Color3.fromRGB(0, 170, 255)
	cat.TextSize = 14
	cat.TextXAlignment = Enum.TextXAlignment.Left
	cat.Parent = categoryList
	table.insert(self.Categories, cat)
	return cat
end

function component:AddModule(moduleObj)
	moduleObj.Object.Parent = categoryList
	table.insert(self.Modules, moduleObj)
end

return component