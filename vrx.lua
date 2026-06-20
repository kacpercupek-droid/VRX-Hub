local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = game.Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "VRX_Hub"
gui.Parent = player.PlayerGui
gui.ResetOnSpawn = false

local frame = Instance.new("Frame")

frame.Parent = gui
frame.Size = UDim2.new(0,230,0,240)
frame.Position = UDim2.new(0.5,-115,0.5,-120)

frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
frame.BorderSizePixel = 0

local frameCorner = Instance.new("UICorner")
frameCorner.Parent = frame
frameCorner.CornerRadius = UDim.new(0,12)

local top = Instance.new("Frame")

top.Parent = frame
top.Size = UDim2.new(1,0,0,35)

top.BackgroundColor3 = Color3.fromRGB(35,35,35)
top.BorderSizePixel = 0

local topCorner = Instance.new("UICorner")
topCorner.Parent = top
topCorner.CornerRadius = UDim.new(0,12)

local title = Instance.new("TextLabel")

title.Parent = top
title.Size = UDim2.new(1,-50,1,0)
title.Position = UDim2.new(0,15,0,0)

title.BackgroundTransparency = 1
title.Text = "VRX Hub"

title.TextColor3 = Color3.fromRGB(255,255,255)
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextXAlignment = Enum.TextXAlignment.Left

local minimize = Instance.new("TextButton")

minimize.Parent = top
minimize.Size = UDim2.new(0,40,1,0)
minimize.Position = UDim2.new(1,-45,0,0)

minimize.BackgroundTransparency = 1
minimize.Text = "—"

minimize.TextColor3 = Color3.fromRGB(255,255,255)
minimize.Font = Enum.Font.GothamBold
minimize.TextSize = 20

local function createButton(text,y)

	local button = Instance.new("TextButton")

	button.Parent = frame
	button.Size = UDim2.new(0,130,0,40)
	button.Position = UDim2.new(0.5,-65,0,y)

	button.BackgroundColor3 = Color3.fromRGB(45,45,45)

	button.Text = text
	button.TextColor3 = Color3.fromRGB(255,255,255)

	button.Font = Enum.Font.GothamBold
	button.TextSize = 15

	button.BorderSizePixel = 0

	local corner = Instance.new("UICorner")

	corner.Parent = button
	corner.CornerRadius = UDim.new(0,10)

	return button

end


local esp = createButton("ESP PP",55)

local noclip = createButton("NOCLIP",105)

local desolate = createButton("DESOLATE",155)


local dragging = false
local dragStart
local startPos


top.InputBegan:Connect(function(input)

	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then

		dragging = true

		dragStart = input.Position

		startPos = frame.Position


		input.Changed:Connect(function()

			if input.UserInputState == Enum.UserInputState.End then

				dragging = false

			end

		end)

	end

end)


UserInputService.InputChanged:Connect(function(input)

	if dragging then

		if input.UserInputType == Enum.UserInputType.MouseMovement
			or input.UserInputType == Enum.UserInputType.Touch then

			local delta = input.Position - dragStart

			frame.Position = UDim2.new(

				startPos.X.Scale,
				startPos.X.Offset + delta.X,

				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y

			)

		end

	end

end)


local minimized = false

local openSize = UDim2.new(0,230,0,240)

local closeSize = UDim2.new(0,230,0,35)


minimize.MouseButton1Click:Connect(function()

	minimized = not minimized

	TweenService:Create(

		frame,

		TweenInfo.new(
			0.35,
			Enum.EasingStyle.Quart,
			Enum.EasingDirection.Out
		),

		{
			Size = minimized and closeSize or openSize
		}

	):Play()


	esp.Visible = not minimized
	noclip.Visible = not minimized
	desolate.Visible = not minimized


	if minimized then

		minimize.Text = "+"

	else

		minimize.Text = "—"

	end

end)


local espEnabled = false

local highlights = {}


local function addHighlight(prompt)

	local parent = prompt.Parent

	if not parent then
		return
	end


	local target


	if parent:IsA("BasePart") then

		target = parent

	elseif parent:IsA("Model") then

		target = parent

	end


	if target and not highlights[target] then

		local hl = Instance.new("Highlight")

		hl.FillColor = Color3.fromRGB(255,80,80)

		hl.FillTransparency = 0.45

		hl.Adornee = target

		hl.Parent = gui


		highlights[target] = hl

	end

end


esp.MouseButton1Click:Connect(function()

	espEnabled = not espEnabled


	if espEnabled then

		esp.Text = "ESP ON"


		for _,v in pairs(workspace:GetDescendants()) do

			if v:IsA("ProximityPrompt") then

				addHighlight(v)

			end

		end

	else

		esp.Text = "ESP PP"


		for _,v in pairs(highlights) do

			v:Destroy()

		end


		table.clear(highlights)

	end

end)


local noclipEnabled = false


local function setNoclip(state)

	local char = player.Character


	if char then

		for _,v in pairs(char:GetDescendants()) do

			if v:IsA("BasePart") then

				v.CanCollide = not state

			end

		end

	end

end


noclip.MouseButton1Click:Connect(function()

	noclipEnabled = not noclipEnabled

	noclip.Text = noclipEnabled and "NOCLIP ON" or "NOCLIP"

	setNoclip(noclipEnabled)

end)


RunService.Stepped:Connect(function()

	if noclipEnabled then

		setNoclip(true)

	end

end)


desolate.MouseButton1Click:Connect(function()

	local char = player.Character


	if char and char:FindFirstChild("HumanoidRootPart") then

		char.HumanoidRootPart.CFrame = CFrame.new(
			-1650,
			130,
			-2400
		)

	end

end)
