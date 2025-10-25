return function(title)
	local awesomehub = Instance.new("ScreenGui")
	local draggable = Instance.new("TextLabel")
	local wholeui = Instance.new("Frame")
	local scarylist = Instance.new("ScrollingFrame")
	local checkframe = Instance.new("Frame")
	local checktitle = Instance.new("TextLabel")
	local checkinfo = Instance.new("TextButton")
	local checkbutton = Instance.new("TextButton")
	local UIListLayout = Instance.new("UIListLayout")

	awesomehub.Name = "awesomehub"
	awesomehub.Parent = game:GetService("CoreGui")
	awesomehub.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	awesomehub.DisplayOrder = 543151435
	awesomehub.ResetOnSpawn = false

	draggable.Name = "draggable"
	draggable.Parent = awesomehub
	draggable.BackgroundColor3 = Color3.fromRGB(53, 53, 53)
	draggable.BorderColor3 = Color3.fromRGB(0, 0, 0)
	draggable.Position = UDim2.new(0.359363705, 0, 0.234811172, 0)
	draggable.Size = UDim2.new(0, 389, 0, 45)
	draggable.Font = Enum.Font.SourceSans
	draggable.Text = title
	draggable.TextColor3 = Color3.fromRGB(255, 255, 255)
	draggable.TextScaled = true
	draggable.TextSize = 14.000
	draggable.TextStrokeTransparency = 0.000
	draggable.TextWrapped = true
	draggable.Active = true
	local dragToggle = false
	local dragStart = nil
	local startPos = nil
	local function updateInput(input)
		local delta = input.Position - dragStart
		local position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		draggable.Position = position
	end
	draggable.InputBegan:Connect(function(input)
		if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then 
			dragToggle = true
			dragStart = input.Position
			startPos = draggable.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragToggle = false
				end
			end)
		end
	end)
	game:GetService('UserInputService').InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			if dragToggle then
				updateInput(input)
			end
		end
	end)

	wholeui.Name = "wholeui"
	wholeui.Parent = draggable
	wholeui.BackgroundColor3 = Color3.fromRGB(81, 81, 81)
	wholeui.BorderColor3 = Color3.fromRGB(0, 0, 0)
	wholeui.Position = UDim2.new(0, 0, 1, 0)
	wholeui.Size = UDim2.new(0, 389, 0, 275)

	scarylist.Name = "scarylist"
	scarylist.Parent = wholeui
	scarylist.Active = true
	scarylist.BackgroundColor3 = Color3.fromRGB(66, 66, 66)
	scarylist.BorderColor3 = Color3.fromRGB(0, 0, 0)
	scarylist.BorderSizePixel = 0
	scarylist.Position = UDim2.new(0.0411311053, 0, 0.0545454547, 0)
	scarylist.Size = UDim2.new(0, 360, 0, 250)

	checkframe.Name = "checkframe"
	checkframe.BackgroundColor3 = Color3.fromRGB(175, 175, 175)
	checkframe.BorderColor3 = Color3.fromRGB(0, 0, 0)
	checkframe.Size = UDim2.new(0.963999987, 0, 0.0710000023, 0)

	checktitle.Name = "checktitle"
	checktitle.Parent = checkframe
	checktitle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	checktitle.BackgroundTransparency = 0.800
	checktitle.BorderColor3 = Color3.fromRGB(0, 0, 0)
	checktitle.Size = UDim2.new(0.68599999, 0, 1, 0)
	checktitle.Font = Enum.Font.SourceSans
	checktitle.Text = "epic fake sleep"
	checktitle.TextColor3 = Color3.fromRGB(0, 0, 0)
	checktitle.TextScaled = true
	checktitle.TextSize = 14.000
	checktitle.TextWrapped = true

	checkinfo.Name = "checkinfo"
	checkinfo.Parent = checkframe
	checkinfo.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	checkinfo.BorderColor3 = Color3.fromRGB(0, 0, 0)
	checkinfo.Position = UDim2.new(0.731904089, 0, 0, 0)
	checkinfo.Size = UDim2.new(0, 43, 0, 39)
	checkinfo.Font = Enum.Font.SourceSans
	checkinfo.Text = "INFO"
	checkinfo.TextColor3 = Color3.fromRGB(0, 0, 0)
	checkinfo.TextScaled = true
	checkinfo.TextSize = 14.000
	checkinfo.TextWrapped = true

	checkbutton.Name = "checkbutton"
	checkbutton.Parent = checkframe
	checkbutton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
	checkbutton.BorderColor3 = Color3.fromRGB(0, 0, 0)
	checkbutton.Position = UDim2.new(0.855809093, 0, 0, 0)
	checkbutton.Size = UDim2.new(0, 43, 0, 39)
	checkbutton.Font = Enum.Font.SourceSans
	checkbutton.Text = "OFF"
	checkbutton.TextColor3 = Color3.fromRGB(0, 0, 0)
	checkbutton.TextScaled = true
	checkbutton.TextSize = 14.000
	checkbutton.TextWrapped = true

	UIListLayout.Parent = scarylist
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Padding = UDim.new(0, 4)

	return function(title,info,func)
		local checkthingies = checkframe:Clone()
		checkthingies.Parent = scarylist
		checkthingies.checktitle.Text = title
		checkthingies.checkinfo.MouseButton1Click:Connect(function()
			local title2 = title
			local notification = Instance.new("Frame")
			local title = Instance.new("TextLabel")
			local description = Instance.new("TextLabel")
			local okaybro = Instance.new("TextButton")
			notification.Parent = awesomehub
			notification.Name = "notification"
			notification.AnchorPoint = Vector2.new(0.5, 0.5)
			notification.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			notification.BackgroundTransparency = 1.000
			notification.BorderColor3 = Color3.fromRGB(0, 0, 0)
			notification.BorderSizePixel = 2
			notification.Position = UDim2.new(0.5, 0, 0.5, 0)
			notification.Size = UDim2.new(0.200000003, 0, 0.200000003, 0)
			notification.ZIndex = 25
			title.Name = "title"
			title.Parent = notification
			title.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			title.BackgroundTransparency = 0.500
			title.BorderColor3 = Color3.fromRGB(0, 0, 0)
			title.Size = UDim2.new(1, 0, 0.238000005, 0)
			title.Font = Enum.Font.SourceSans
			title.TextColor3 = Color3.fromRGB(0, 0, 0)
			title.TextScaled = true
			title.TextSize = 14.000
			title.TextWrapped = true
			title.Text = title2
			description.Name = "description"
			description.Parent = notification
			description.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			description.BackgroundTransparency = 0.500
			description.BorderColor3 = Color3.fromRGB(0, 0, 0)
			description.Position = UDim2.new(0, 0, 0.23800002, 0)
			description.Size = UDim2.new(0.999999881, 0, 0.574712634, 0)
			description.Font = Enum.Font.SourceSans
			description.TextColor3 = Color3.fromRGB(0, 0, 0)
			description.TextScaled = true
			description.TextSize = 14.000
			description.TextWrapped = true
			description.Text = info
			okaybro.Name = "okaybro"
			okaybro.Parent = notification
			okaybro.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			okaybro.BackgroundTransparency = 0.500
			okaybro.BorderColor3 = Color3.fromRGB(0, 0, 0)
			okaybro.Position = UDim2.new(-6.61986519e-07, 0, 0.812712669, 0)
			okaybro.Size = UDim2.new(1, 0, 0.180356249, 0)
			okaybro.Font = Enum.Font.SourceSans
			okaybro.Text = "Ok"
			okaybro.TextColor3 = Color3.fromRGB(0, 0, 0)
			okaybro.TextScaled = true
			okaybro.TextSize = 14.000
			okaybro.TextWrapped = true
			okaybro.MouseButton1Click:Once(function()
				notification:Destroy()
			end)
		end)
		local disabled = true
		checkthingies.checkbutton.MouseButton1Click:Connect(function()
			disabled = not disabled
			checkthingies.checkbutton.BackgroundColor3 = disabled and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(0, 255, 0)
			checkthingies.checkbutton.Text = disabled and "OFF" or "ON"
			func(disabled)
		end)
	end
end
