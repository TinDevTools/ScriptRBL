local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Stats = game:GetService("Stats")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local WIDTH, HEIGHT = 660, 420
local HEADER_H = 46
local SIDEBAR_W = 166
local RADIUS = 16
local TOGGLE_KEY = Enum.KeyCode.F1

local TABS = { "Main", "Aimbot", "ESP", "Visual" }

local oldGui = playerGui:FindFirstChild("PanelGui")
if oldGui then oldGui:Destroy() end
local oldOverlay = playerGui:FindFirstChild("DropzoneVisualOverlay")
if oldOverlay then oldOverlay:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "PanelGui"
gui.ResetOnSpawn = false
gui.DisplayOrder = 10
gui.Parent = playerGui

local panel = Instance.new("CanvasGroup")
panel.Size = UDim2.fromOffset(WIDTH, HEIGHT)
panel.Position = UDim2.new(0.5, -WIDTH / 2, 0.5, -HEIGHT / 2)
panel.BackgroundColor3 = Color3.fromRGB(14, 16, 20)
panel.BackgroundTransparency = 0.18
panel.BorderSizePixel = 0
panel.Active = true
panel.Parent = gui
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, RADIUS)

local panelStroke = Instance.new("UIStroke")
panelStroke.Color = Color3.fromRGB(255, 255, 255)
panelStroke.Transparency = 0.9
panelStroke.Thickness = 1
panelStroke.Parent = panel

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, HEADER_H)
header.BackgroundTransparency = 1
header.Parent = panel

local targetIcon = Instance.new("Frame")
targetIcon.Size = UDim2.fromOffset(22, 22)
targetIcon.Position = UDim2.new(0, 14, 0.5, -11)
targetIcon.BackgroundTransparency = 1
targetIcon.Parent = header

local ringOuter = Instance.new("Frame")
ringOuter.Size = UDim2.fromScale(1, 1)
ringOuter.BackgroundTransparency = 1
ringOuter.Parent = targetIcon
Instance.new("UICorner", ringOuter).CornerRadius = UDim.new(1, 0)
local ringOuterStroke = Instance.new("UIStroke")
ringOuterStroke.Color = Color3.fromRGB(96, 165, 250)
ringOuterStroke.Thickness = 2
ringOuterStroke.Parent = ringOuter

local ringDot = Instance.new("Frame")
ringDot.Size = UDim2.fromOffset(6, 6)
ringDot.AnchorPoint = Vector2.new(0.5, 0.5)
ringDot.Position = UDim2.fromScale(0.5, 0.5)
ringDot.BackgroundColor3 = Color3.fromRGB(96, 165, 250)
ringDot.BorderSizePixel = 0
ringDot.Parent = targetIcon
Instance.new("UICorner", ringDot).CornerRadius = UDim.new(1, 0)

local function makeTick(size, pos)
	local f = Instance.new("Frame")
	f.Size = size
	f.Position = pos
	f.BackgroundColor3 = Color3.fromRGB(96, 165, 250)
	f.BorderSizePixel = 0
	f.Parent = targetIcon
end
makeTick(UDim2.fromOffset(2, 6), UDim2.new(0.5, -1, 0, -2))
makeTick(UDim2.fromOffset(2, 6), UDim2.new(0.5, -1, 1, -4))
makeTick(UDim2.fromOffset(6, 2), UDim2.new(0, -2, 0.5, -1))
makeTick(UDim2.fromOffset(6, 2), UDim2.new(1, -4, 0.5, -1))

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -110, 1, 0)
titleLabel.Position = UDim2.fromOffset(44, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "Dropzone Cheats"
titleLabel.TextColor3 = Color3.fromRGB(244, 244, 246)
titleLabel.TextSize = 15
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = header

local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.fromOffset(32, 28)
closeButton.AnchorPoint = Vector2.new(1, 0.5)
closeButton.Position = UDim2.new(1, -10, 0.5, 0)
closeButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
closeButton.BackgroundTransparency = 1
closeButton.BorderSizePixel = 0
closeButton.AutoButtonColor = false
closeButton.Text = "X"
closeButton.TextColor3 = Color3.fromRGB(220, 224, 230)
closeButton.TextSize = 15
closeButton.Font = Enum.Font.GothamMedium
closeButton.Parent = header
Instance.new("UICorner", closeButton).CornerRadius = UDim.new(0, 8)

closeButton.MouseEnter:Connect(function()
	closeButton.BackgroundTransparency = 0.85
	closeButton.TextColor3 = Color3.fromRGB(255, 110, 110)
end)
closeButton.MouseLeave:Connect(function()
	closeButton.BackgroundTransparency = 1
	closeButton.TextColor3 = Color3.fromRGB(220, 224, 230)
end)

local topDivider = Instance.new("Frame")
topDivider.Size = UDim2.new(1, 0, 0, 1)
topDivider.Position = UDim2.fromOffset(0, HEADER_H)
topDivider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
topDivider.BackgroundTransparency = 0.88
topDivider.BorderSizePixel = 0
topDivider.Parent = panel

local sideDivider = Instance.new("Frame")
sideDivider.Size = UDim2.new(0, 1, 1, -(HEADER_H + 1))
sideDivider.Position = UDim2.fromOffset(SIDEBAR_W, HEADER_H + 1)
sideDivider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
sideDivider.BackgroundTransparency = 0.92
sideDivider.BorderSizePixel = 0
sideDivider.Parent = panel

local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, SIDEBAR_W, 1, -(HEADER_H + 1))
sidebar.Position = UDim2.fromOffset(0, HEADER_H + 1)
sidebar.BackgroundTransparency = 1
sidebar.Parent = panel

local navHolder = Instance.new("Frame")
navHolder.Size = UDim2.new(1, -16, 1, -86)
navHolder.Position = UDim2.fromOffset(8, 10)
navHolder.BackgroundTransparency = 1
navHolder.Parent = sidebar

local navLayout = Instance.new("UIListLayout")
navLayout.Padding = UDim.new(0, 4)
navLayout.Parent = navHolder

local contentArea = Instance.new("Frame")
contentArea.Size = UDim2.new(1, -(SIDEBAR_W + 1), 1, -(HEADER_H + 1))
contentArea.Position = UDim2.fromOffset(SIDEBAR_W + 1, HEADER_H + 1)
contentArea.BackgroundTransparency = 1
contentArea.Parent = panel

local activeTitle = Instance.new("TextLabel")
activeTitle.Size = UDim2.new(1, -24, 0, 32)
activeTitle.Position = UDim2.fromOffset(16, 12)
activeTitle.BackgroundTransparency = 1
activeTitle.Text = "Main"
activeTitle.TextColor3 = Color3.fromRGB(244, 244, 246)
activeTitle.TextSize = 18
activeTitle.Font = Enum.Font.GothamBold
activeTitle.TextXAlignment = Enum.TextXAlignment.Left
activeTitle.Parent = contentArea

local tabFrames = {}
local tabButtons = {}

local function selectTab(name)
	activeTitle.Text = name
	for tabName, frame in pairs(tabFrames) do
		frame.Visible = (tabName == name)
	end
	for tabName, btn in pairs(tabButtons) do
		local selected = (tabName == name)
		btn.BackgroundColor3 = selected and Color3.fromRGB(59, 130, 246) or Color3.fromRGB(255, 255, 255)
		btn.BackgroundTransparency = selected and 0.78 or 1
		btn.TextColor3 = selected and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(165, 172, 184)
	end
end

for i, tabName in ipairs(TABS) do
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, 0, 0, 34)
	btn.BackgroundTransparency = 1
	btn.BorderSizePixel = 0
	btn.AutoButtonColor = false
	btn.Text = "  " .. tabName
	btn.TextColor3 = Color3.fromRGB(165, 172, 184)
	btn.TextSize = 14
	btn.Font = Enum.Font.GothamMedium
	btn.TextXAlignment = Enum.TextXAlignment.Left
	btn.Parent = navHolder
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

	local page = Instance.new("Frame")
	page.Size = UDim2.new(1, -32, 1, -60)
	page.Position = UDim2.fromOffset(16, 50)
	page.BackgroundTransparency = 1
	page.Visible = (i == 1)
	page.Parent = contentArea

	btn.Activated:Connect(function()
		selectTab(tabName)
	end)
	btn.MouseEnter:Connect(function()
		if activeTitle.Text ~= tabName then
			btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			btn.BackgroundTransparency = 0.92
		end
	end)
	btn.MouseLeave:Connect(function()
		if activeTitle.Text ~= tabName then
			btn.BackgroundTransparency = 1
		end
	end)

	tabButtons[tabName] = btn
	tabFrames[tabName] = page
end

selectTab("Main")

local sliding = false
local visSliders = {}

local function makeToggle(parent, label, getState, setState)
	local row = Instance.new("TextButton")
	row.Size = UDim2.new(1, -6, 0, 38)
	row.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	row.BackgroundTransparency = 0.94
	row.BorderSizePixel = 0
	row.AutoButtonColor = false
	row.Text = ""
	row.Parent = parent
	Instance.new("UICorner", row).CornerRadius = UDim.new(0, 9)

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -66, 1, 0)
	lbl.Position = UDim2.fromOffset(12, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = label
	lbl.TextColor3 = Color3.fromRGB(228, 232, 240)
	lbl.TextSize = 13
	lbl.Font = Enum.Font.GothamMedium
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Parent = row

	local pill = Instance.new("Frame")
	pill.Size = UDim2.fromOffset(40, 22)
	pill.AnchorPoint = Vector2.new(1, 0.5)
	pill.Position = UDim2.new(1, -10, 0.5, 0)
	pill.BackgroundColor3 = Color3.fromRGB(55, 65, 81)
	pill.BorderSizePixel = 0
	pill.Parent = row
	Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)

	local knob = Instance.new("Frame")
	knob.Size = UDim2.fromOffset(16, 16)
	knob.Position = UDim2.fromOffset(3, 3)
	knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	knob.BorderSizePixel = 0
	knob.Parent = pill
	Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

	local function refresh()
		local on = getState()
		pill.BackgroundColor3 = on and Color3.fromRGB(59, 130, 246) or Color3.fromRGB(55, 65, 81)
		knob.Position = on and UDim2.fromOffset(21, 3) or UDim2.fromOffset(3, 3)
		row.BackgroundTransparency = on and 0.86 or 0.94
	end

	row.Activated:Connect(function()
		setState(not getState())
		refresh()
	end)

	refresh()
	return row
end

local function makeSlider(parent, label, getValue, setValue, minVal, maxVal, suffix, step)
	local card = Instance.new("Frame")
	card.Size = UDim2.new(1, -6, 0, 56)
	card.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	card.BackgroundTransparency = 0.94
	card.BorderSizePixel = 0
	card.Parent = parent
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 9)

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(0.6, 0, 0, 22)
	title.Position = UDim2.fromOffset(12, 6)
	title.BackgroundTransparency = 1
	title.Text = label
	title.TextColor3 = Color3.fromRGB(228, 232, 240)
	title.TextSize = 13
	title.Font = Enum.Font.GothamMedium
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Parent = card

	local valLbl = Instance.new("TextLabel")
	valLbl.Size = UDim2.new(0.4, -12, 0, 22)
	valLbl.Position = UDim2.new(0.6, 0, 0, 6)
	valLbl.BackgroundTransparency = 1
	valLbl.Text = tostring(getValue()) .. suffix
	valLbl.TextColor3 = Color3.fromRGB(96, 165, 250)
	valLbl.TextSize = 12
	valLbl.Font = Enum.Font.GothamBold
	valLbl.TextXAlignment = Enum.TextXAlignment.Right
	valLbl.Parent = card

	local trk = Instance.new("Frame")
	trk.Size = UDim2.new(1, -24, 0, 6)
	trk.Position = UDim2.fromOffset(12, 36)
	trk.BackgroundColor3 = Color3.fromRGB(45, 52, 64)
	trk.BorderSizePixel = 0
	trk.Parent = card
	Instance.new("UICorner", trk).CornerRadius = UDim.new(1, 0)

	local initRel = math.clamp((getValue() - minVal) / (maxVal - minVal), 0, 1)

	local fl = Instance.new("Frame")
	fl.Size = UDim2.new(initRel, 0, 1, 0)
	fl.BackgroundColor3 = Color3.fromRGB(59, 130, 246)
	fl.BorderSizePixel = 0
	fl.Parent = trk
	Instance.new("UICorner", fl).CornerRadius = UDim.new(1, 0)

	local th = Instance.new("Frame")
	th.Size = UDim2.fromOffset(14, 14)
	th.AnchorPoint = Vector2.new(0.5, 0.5)
	th.Position = UDim2.new(initRel, 0, 0.5, 0)
	th.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	th.BorderSizePixel = 0
	th.Parent = trk
	Instance.new("UICorner", th).CornerRadius = UDim.new(1, 0)

	local isDragging = false
	local function updateFromX(absX)
		local rel = math.clamp((absX - trk.AbsolutePosition.X) / math.max(1, trk.AbsoluteSize.X), 0, 1)
		local raw = minVal + rel * (maxVal - minVal)
		local val = step and (math.floor(raw / step + 0.5) * step) or math.floor(raw)
		setValue(val)
		valLbl.Text = tostring(val) .. suffix
		fl.Size = UDim2.new(rel, 0, 1, 0)
		th.Position = UDim2.new(rel, 0, 0.5, 0)
	end

	trk.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			isDragging = true
			sliding = true
			updateFromX(input.Position.X)
		end
	end)

	table.insert(visSliders, {
		isDragging = function() return isDragging end,
		stop = function() isDragging = false end,
		update = updateFromX,
	})

	return card
end

local function makeDropdown(parent, label, options, getValue, setValue)
	local card = Instance.new("Frame")
	card.Size = UDim2.new(1, -6, 0, 44)
	card.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	card.BackgroundTransparency = 0.94
	card.BorderSizePixel = 0
	card.Parent = parent
	card.ZIndex = 2
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 9)

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(0.55, 0, 1, 0)
	lbl.Position = UDim2.fromOffset(12, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = label
	lbl.TextColor3 = Color3.fromRGB(228, 232, 240)
	lbl.TextSize = 13
	lbl.Font = Enum.Font.GothamMedium
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Parent = card
	lbl.ZIndex = 2

	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0.4, -12, 0, 28)
	btn.Position = UDim2.new(0.6, 0, 0.5, -14)
	btn.BackgroundColor3 = Color3.fromRGB(45, 52, 64)
	btn.BorderSizePixel = 0
	btn.AutoButtonColor = false
	btn.Text = getValue()
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.TextSize = 12
	btn.Font = Enum.Font.GothamMedium
	btn.Parent = card
	btn.ZIndex = 3
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)

	local optionsFrame = Instance.new("Frame")
	optionsFrame.Size = UDim2.new(0.4, -12, 0, #options * 28)
	optionsFrame.Position = UDim2.new(0.6, 0, 1, 2)
	optionsFrame.BackgroundColor3 = Color3.fromRGB(20, 24, 30)
	optionsFrame.BorderSizePixel = 0
	optionsFrame.Visible = false
	optionsFrame.ZIndex = 50
	optionsFrame.Parent = card
	Instance.new("UICorner", optionsFrame).CornerRadius = UDim.new(0, 7)

	local optLayout = Instance.new("UIListLayout")
	optLayout.Parent = optionsFrame

	for _, opt in ipairs(options) do
		local optBtn = Instance.new("TextButton")
		optBtn.Size = UDim2.new(1, 0, 0, 28)
		optBtn.BackgroundTransparency = 1
		optBtn.BorderSizePixel = 0
		optBtn.AutoButtonColor = false
		optBtn.Text = opt
		optBtn.TextColor3 = Color3.fromRGB(220, 224, 230)
		optBtn.TextSize = 12
		optBtn.Font = Enum.Font.GothamMedium
		optBtn.Parent = optionsFrame
		optBtn.ZIndex = 51

		optBtn.MouseEnter:Connect(function()
			optBtn.BackgroundColor3 = Color3.fromRGB(59, 130, 246)
			optBtn.BackgroundTransparency = 0.2
		end)
		optBtn.MouseLeave:Connect(function()
			optBtn.BackgroundColor3 = Color3.fromRGB(20, 24, 30)
			optBtn.BackgroundTransparency = 1
		end)

		optBtn.Activated:Connect(function()
			btn.Text = opt
			optionsFrame.Visible = false
			setValue(opt)
		end)
	end

	btn.Activated:Connect(function()
		optionsFrame.Visible = not optionsFrame.Visible
	end)

	return card, btn, optionsFrame
end

-- ============ ESP ============
local ESP_CONFIG = {
	Players = false,
	Health = false,
	Names = false,
	Distance = false,
	Box = false,
	MaxDistance = 500,
}

local ESP_ITEMS = {
	{ key = "Players",  label = "ESP Players" },
	{ key = "Health",   label = "ESP Health" },
	{ key = "Names",    label = "ESP Names" },
	{ key = "Distance", label = "Show Distance" },
	{ key = "Box",      label = "Box ESP" },
}

local espPage = tabFrames["ESP"]
espPage:ClearAllChildren()

local toggleCol = Instance.new("ScrollingFrame")
toggleCol.Size = UDim2.new(0.56, -8, 1, -8)
toggleCol.Position = UDim2.fromOffset(0, 4)
toggleCol.BackgroundTransparency = 1
toggleCol.BorderSizePixel = 0
toggleCol.ScrollBarThickness = 3
toggleCol.CanvasSize = UDim2.new(0, 0, 0, 0)
toggleCol.AutomaticCanvasSize = Enum.AutomaticSize.Y
toggleCol.ClipsDescendants = false
toggleCol.Parent = espPage

local toggleLayout = Instance.new("UIListLayout")
toggleLayout.Padding = UDim.new(0, 7)
toggleLayout.Parent = toggleCol

local previewCard = Instance.new("Frame")
previewCard.Size = UDim2.new(0.44, -6, 1, -8)
previewCard.Position = UDim2.new(0.56, 6, 0, 4)
previewCard.BackgroundColor3 = Color3.fromRGB(10, 12, 16)
previewCard.BackgroundTransparency = 0.25
previewCard.BorderSizePixel = 0
previewCard.ClipsDescendants = true
previewCard.Parent = espPage
Instance.new("UICorner", previewCard).CornerRadius = UDim.new(0, 12)

local previewStroke = Instance.new("UIStroke")
previewStroke.Color = Color3.fromRGB(255, 255, 255)
previewStroke.Transparency = 0.88
previewStroke.Thickness = 1
previewStroke.Parent = previewCard

local viewport = Instance.new("ViewportFrame")
viewport.Size = UDim2.fromScale(1, 1)
viewport.BackgroundTransparency = 1
viewport.Ambient = Color3.fromRGB(190, 200, 220)
viewport.LightColor = Color3.fromRGB(255, 255, 255)
viewport.LightDirection = Vector3.new(-1, -1, -1)
viewport.Parent = previewCard

local vpCam = Instance.new("Camera")
vpCam.FieldOfView = 50
vpCam.CFrame = CFrame.lookAt(Vector3.new(0, 0.2, 10.5), Vector3.new(0, 0, 0))
viewport.CurrentCamera = vpCam
vpCam.Parent = viewport

local worldModel = Instance.new("WorldModel")
worldModel.Parent = viewport

local previewChar = nil
local previewCenter = Vector3.new(0, 0, 0)
local previewCamDist = 10

local function refreshUserCharacter()
	if previewChar then
		previewChar:Destroy()
		previewChar = nil
	end

	local char = player.Character
	if not char then return end

	local oldArchivable = char.Archivable
	char.Archivable = true
	local clone = char:Clone()
	char.Archivable = oldArchivable
	if not clone then return end

	clone.Name = "UserPreviewChar"

	for _, child in ipairs(clone:GetChildren()) do
		if child:IsA("Tool") or child:IsA("Accessory") or child:IsA("Model") or child:IsA("Folder") then
			child:Destroy()
		end
	end

	local motors = {}
	for _, desc in ipairs(clone:GetDescendants()) do
		if desc:IsA("BasePart") then
			desc.Anchored = true
			desc.CanCollide = false
			desc.CanTouch = false
			desc.CanQuery = false
		elseif desc:IsA("Motor6D") then
			desc.Transform = CFrame.new()
			table.insert(motors, desc)
		elseif desc:IsA("Script") or desc:IsA("LocalScript") or desc:IsA("ModuleScript") or desc:IsA("Animator") then
			desc:Destroy()
		end
	end

	clone.Parent = worldModel

	local primary = clone:FindFirstChild("HumanoidRootPart") or clone:FindFirstChildWhichIsA("BasePart")
	if primary then
		clone.PrimaryPart = primary
		clone:PivotTo(CFrame.new(0, 0, 0))
	end

	for _ = 1, 3 do
		for _, m in ipairs(motors) do
			if m.Part0 and m.Part1 then
				m.Part1.CFrame = m.Part0.CFrame * m.C0 * m.C1:Inverse()
			end
		end
	end

	previewChar = clone

	local bbCF, bbSize = clone:GetBoundingBox()
	previewCenter = bbCF.Position
	local fovRad = math.rad(vpCam.FieldOfView)
	previewCamDist = (bbSize.Y * 0.5) / math.tan(fovRad * 0.5) / 0.50
	vpCam.CFrame = CFrame.new(previewCenter) * CFrame.new(0, 0, previewCamDist)

	local hl = Instance.new("Highlight")
	hl.Name = "PreviewHighlight"
	hl.FillColor = Color3.fromRGB(96, 165, 250)
	hl.OutlineColor = Color3.fromRGB(191, 219, 254)
	hl.FillTransparency = 0.72
	hl.OutlineTransparency = 0
	hl.Enabled = ESP_CONFIG.Players
	hl.Parent = previewChar
end

task.spawn(refreshUserCharacter)

local BOX_W, BOX_H = 134, 180

local previewBox = Instance.new("Frame")
previewBox.Size = UDim2.fromOffset(BOX_W, BOX_H)
previewBox.AnchorPoint = Vector2.new(0.5, 0.5)
previewBox.Position = UDim2.new(0.5, 0, 0.5, 0)
previewBox.BackgroundTransparency = 1
previewBox.Visible = false
previewBox.ZIndex = 4
previewBox.Parent = previewCard
local boxStroke = Instance.new("UIStroke")
boxStroke.Color = Color3.fromRGB(255, 255, 255)
boxStroke.Thickness = 1.4
boxStroke.Parent = previewBox

local previewName = Instance.new("TextLabel")
previewName.Size = UDim2.new(1, -16, 0, 18)
previewName.AnchorPoint = Vector2.new(0.5, 1)
previewName.Position = UDim2.new(0.5, 0, 0.5, -(BOX_H / 2) - 6)
previewName.BackgroundTransparency = 1
previewName.Text = player.DisplayName
previewName.TextColor3 = Color3.fromRGB(244, 244, 246)
previewName.TextSize = 11
previewName.Font = Enum.Font.GothamBold
previewName.Visible = false
previewName.ZIndex = 5
previewName.Parent = previewCard

local previewDist = Instance.new("TextLabel")
previewDist.Size = UDim2.new(1, -16, 0, 16)
previewDist.AnchorPoint = Vector2.new(0.5, 0)
previewDist.Position = UDim2.new(0.5, 0, 0.5, (BOX_H / 2) + 6)
previewDist.BackgroundTransparency = 1
previewDist.Text = "[142m]"
previewDist.TextColor3 = Color3.fromRGB(147, 197, 253)
previewDist.TextSize = 10
previewDist.Font = Enum.Font.GothamMedium
previewDist.Visible = false
previewDist.ZIndex = 5
previewDist.Parent = previewCard

local hpTrack = Instance.new("Frame")
hpTrack.Size = UDim2.fromOffset(5, BOX_H)
hpTrack.AnchorPoint = Vector2.new(1, 0.5)
hpTrack.Position = UDim2.new(0.5, -(BOX_W / 2) - 6, 0.5, 0)
hpTrack.BackgroundColor3 = Color3.fromRGB(30, 34, 42)
hpTrack.BorderSizePixel = 0
hpTrack.Visible = false
hpTrack.ZIndex = 5
hpTrack.Parent = previewCard

local hpFill = Instance.new("Frame")
hpFill.Size = UDim2.new(1, 0, 1, 0)
hpFill.AnchorPoint = Vector2.new(0, 1)
hpFill.Position = UDim2.fromScale(0, 1)
hpFill.BackgroundColor3 = Color3.fromRGB(34, 197, 94)
hpFill.BorderSizePixel = 0
hpFill.ZIndex = 6
hpFill.Parent = hpTrack

local espCache = {}
local hasDrawing = (typeof(Drawing) == "table" and typeof(Drawing.new) == "function")

local function clearPlayerESP(plr)
	local data = espCache[plr]
	if not data then return end
	if data.highlight then data.highlight:Destroy() end
	if data.billboard then data.billboard:Destroy() end
	if data.box then pcall(function() data.box:Remove() end) end
	if data.boxOutline then pcall(function() data.boxOutline:Remove() end) end
	if data.hpBg then pcall(function() data.hpBg:Remove() end) end
	if data.hpBar then pcall(function() data.hpBar:Remove() end) end
	espCache[plr] = nil
end

function syncPreview()
	if previewChar then
		local hl = previewChar:FindFirstChild("PreviewHighlight")
		if hl then hl.Enabled = ESP_CONFIG.Players end
	end
	previewBox.Visible = ESP_CONFIG.Players and ESP_CONFIG.Box
	previewName.Visible = ESP_CONFIG.Players and ESP_CONFIG.Names
	previewDist.Visible = ESP_CONFIG.Players and ESP_CONFIG.Distance
	hpTrack.Visible = ESP_CONFIG.Players and ESP_CONFIG.Health
end

local charAddedConn = player.CharacterAdded:Connect(function()
	task.wait(0.25)
	if not previewChar then
		refreshUserCharacter()
	end
	syncPreview()
end)

for _, item in ipairs(ESP_ITEMS) do
	makeToggle(toggleCol, item.label,
		function() return ESP_CONFIG[item.key] end,
		function(v)
			ESP_CONFIG[item.key] = v
			syncPreview()
		end)
end

makeSlider(toggleCol, "Distance",
	function() return ESP_CONFIG.MaxDistance end,
	function(v) ESP_CONFIG.MaxDistance = v end,
	100, 2000, "m", 1)

syncPreview()

local profileCard = Instance.new("Frame")
profileCard.Size = UDim2.new(1, -16, 0, 58)
profileCard.AnchorPoint = Vector2.new(0, 1)
profileCard.Position = UDim2.new(0, 8, 1, -10)
profileCard.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
profileCard.BackgroundTransparency = 0.94
profileCard.BorderSizePixel = 0
profileCard.Parent = sidebar
Instance.new("UICorner", profileCard).CornerRadius = UDim.new(0, 12)

local profileStroke = Instance.new("UIStroke")
profileStroke.Color = Color3.fromRGB(255, 255, 255)
profileStroke.Transparency = 0.9
profileStroke.Thickness = 1
profileStroke.Parent = profileCard

local avatarBox = Instance.new("ImageLabel")
avatarBox.Size = UDim2.fromOffset(40, 40)
avatarBox.Position = UDim2.new(0, 9, 0.5, -20)
avatarBox.BackgroundColor3 = Color3.fromRGB(30, 34, 42)
avatarBox.BorderSizePixel = 0
avatarBox.Parent = profileCard
Instance.new("UICorner", avatarBox).CornerRadius = UDim.new(0, 10)

local nameText = Instance.new("TextLabel")
nameText.Size = UDim2.new(1, -60, 0, 22)
nameText.Position = UDim2.fromOffset(56, 10)
nameText.BackgroundTransparency = 1
nameText.Text = player.DisplayName
nameText.TextColor3 = Color3.fromRGB(244, 244, 246)
nameText.TextSize = 13
nameText.Font = Enum.Font.GothamMedium
nameText.TextXAlignment = Enum.TextXAlignment.Left
nameText.TextTruncate = Enum.TextTruncate.AtEnd
nameText.Parent = profileCard

local subText = Instance.new("TextLabel")
subText.Size = UDim2.new(1, -60, 0, 16)
subText.Position = UDim2.fromOffset(56, 30)
subText.BackgroundTransparency = 1
subText.Text = "@" .. player.Name
subText.TextColor3 = Color3.fromRGB(145, 152, 166)
subText.TextSize = 11
subText.Font = Enum.Font.Gotham
subText.TextXAlignment = Enum.TextXAlignment.Left
subText.TextTruncate = Enum.TextTruncate.AtEnd
subText.Parent = profileCard

task.spawn(function()
	local ok, content = pcall(function()
		return Players:GetUserThumbnailAsync(
			player.UserId,
			Enum.ThumbnailType.HeadShot,
			Enum.ThumbnailSize.Size100x100
		)
	end)
	if ok and content and avatarBox.Parent then
		avatarBox.Image = content
	end
end)

local dragInput, dragStart, startPos

panel.InputBegan:Connect(function(input)
	if sliding then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		dragInput, dragStart, startPos = input, input.Position, panel.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End and dragInput == input then
				dragInput = nil
			end
		end)
	end
end)

local moveConnection = UserInputService.InputChanged:Connect(function(input)
	if sliding or not dragInput then return end
	local isMouse = dragInput.UserInputType == Enum.UserInputType.MouseButton1
		and input.UserInputType == Enum.UserInputType.MouseMovement
	if isMouse or input == dragInput then
		local d = input.Position - dragStart
		panel.Position = UDim2.new(
			startPos.X.Scale, startPos.X.Offset + d.X,
			startPos.Y.Scale, startPos.Y.Offset + d.Y
		)
	end
end)

local isOpen = false
local oldBehavior, oldIcon

local function freeMouse()
	UserInputService.MouseBehavior = Enum.MouseBehavior.Default
	UserInputService.MouseIconEnabled = true
end

local function setOpen(open)
	if open == isOpen then return end
	isOpen = open
	gui.Enabled = open
	dragInput = nil

	if open then
		oldBehavior = UserInputService.MouseBehavior
		oldIcon = UserInputService.MouseIconEnabled
		RunService:BindToRenderStep("FreeMouse", Enum.RenderPriority.Last.Value + 1, freeMouse)
	else
		RunService:UnbindFromRenderStep("FreeMouse")
		UserInputService.MouseBehavior = oldBehavior
		UserInputService.MouseIconEnabled = oldIcon
		closeButton.BackgroundTransparency = 1
		closeButton.TextColor3 = Color3.fromRGB(220, 224, 230)
	end
end

local keyConnection = UserInputService.InputBegan:Connect(function(input)
	if input.KeyCode == TOGGLE_KEY then
		setOpen(not isOpen)
	end
end)

local function getCharacterScreenBox(char, cam)
	local cf, size = char:GetBoundingBox()
	local hx, hy, hz = size.X * 0.5, size.Y * 0.5, size.Z * 0.5

	local corners = {
		cf * Vector3.new(-hx, -hy, -hz),
		cf * Vector3.new(-hx, -hy,  hz),
		cf * Vector3.new(-hx,  hy, -hz),
		cf * Vector3.new(-hx,  hy,  hz),
		cf * Vector3.new( hx, -hy, -hz),
		cf * Vector3.new( hx, -hy,  hz),
		cf * Vector3.new( hx,  hy, -hz),
		cf * Vector3.new( hx,  hy,  hz),
	}

	local minX, minY = math.huge, math.huge
	local maxX, maxY = -math.huge, -math.huge
	local anyInFront = false

	for _, corner in ipairs(corners) do
		local p = cam:WorldToViewportPoint(corner)
		if p.Z > 0 then
			anyInFront = true
			if p.X < minX then minX = p.X end
			if p.Y < minY then minY = p.Y end
			if p.X > maxX then maxX = p.X end
			if p.Y > maxY then maxY = p.Y end
		end
	end

	if not anyInFront or maxX <= minX or maxY <= minY then
		return nil
	end

	local padX = math.max(3, (maxX - minX) * 0.08)
	local padY = math.max(5, (maxY - minY) * 0.05)
	return minX - padX, minY - padY, maxX + padX, maxY + padY
end

local previewRot = 0
local aimPreviewRot = 0
local espConn = RunService.RenderStepped:Connect(function(dt)
	if not gui.Parent then return end

	if gui.Enabled and activeTitle.Text == "ESP" then
		previewRot = (previewRot + dt * 0.65) % (math.pi * 2)
		if previewChar and previewChar.Parent then
			vpCam.CFrame = CFrame.new(previewCenter) * CFrame.Angles(0, previewRot, 0) * CFrame.new(0, 0, previewCamDist)
		end
	end

	if gui.Enabled and activeTitle.Text == "Aimbot" then
		aimPreviewRot = (aimPreviewRot + dt * 0.65) % (math.pi * 2)
		if aimPreviewChar and aimPreviewChar.Parent then
			aimCam.CFrame = CFrame.new(aimPreviewCenter) * CFrame.Angles(0, aimPreviewRot, 0) * CFrame.new(0, 0, aimPreviewDist)
		end
	end

	local anyEsp = ESP_CONFIG.Players or ESP_CONFIG.Health or ESP_CONFIG.Names or ESP_CONFIG.Distance or ESP_CONFIG.Box
	local myChar = player.Character
	local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
	local cam = workspace.CurrentCamera
	local maxDist = ESP_CONFIG.MaxDistance

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr == player then continue end
		local char = plr.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		local hum = char and char:FindFirstChildOfClass("Humanoid")

		if not char or not root or not hum or hum.Health <= 0 then
			clearPlayerESP(plr)
			continue
		end

		local dist = myRoot and (root.Position - myRoot.Position).Magnitude or 0

		if not anyEsp or dist > maxDist then
			clearPlayerESP(plr)
			continue
		end

		local entry = espCache[plr]
		if not entry then
			entry = {}
			espCache[plr] = entry
		end

		if ESP_CONFIG.Players then
			if not entry.highlight then
				local h = Instance.new("Highlight")
				h.FillColor = Color3.fromRGB(96, 165, 250)
				h.OutlineColor = Color3.fromRGB(255, 255, 255)
				h.FillTransparency = 0.72
				h.Parent = char
				entry.highlight = h
			end
		elseif entry.highlight then
			entry.highlight:Destroy()
			entry.highlight = nil
		end

		if ESP_CONFIG.Players then
			if ESP_CONFIG.Names or ESP_CONFIG.Distance then
				if not entry.billboard then
					local bb = Instance.new("BillboardGui")
					bb.Size = UDim2.fromOffset(160, 44)
					bb.StudsOffset = Vector3.new(0, 4.2, 0)
					bb.AlwaysOnTop = true
					bb.Parent = root

					local txt = Instance.new("TextLabel")
					txt.Name = "Info"
					txt.Size = UDim2.fromScale(1, 1)
					txt.BackgroundTransparency = 1
					txt.TextColor3 = Color3.new(1, 1, 1)
					txt.TextStrokeTransparency = 0.3
					txt.TextSize = 12
					txt.Font = Enum.Font.GothamMedium
					txt.Parent = bb
					entry.billboard = bb
				end
				local parts = {}
				if ESP_CONFIG.Names then table.insert(parts, plr.DisplayName) end
				if ESP_CONFIG.Distance then table.insert(parts, math.floor(dist) .. "m") end
				entry.billboard.Info.Text = table.concat(parts, " • ")
			elseif entry.billboard then
				entry.billboard:Destroy()
				entry.billboard = nil
			end

			if (ESP_CONFIG.Box or ESP_CONFIG.Health) and hasDrawing and cam then
				local minX, minY, maxX, maxY = getCharacterScreenBox(char, cam)
				if minX then
					local boxW = maxX - minX
					local boxH = maxY - minY

					if ESP_CONFIG.Box then
						if not entry.boxOutline then
							local o = Drawing.new("Square")
							o.Thickness = 3
							o.Filled = false
							o.Color = Color3.fromRGB(0, 0, 0)
							o.Transparency = 0.55
							entry.boxOutline = o
						end
						if not entry.box then
							local sq = Drawing.new("Square")
							sq.Thickness = 1.6
							sq.Filled = false
							sq.Color = Color3.fromRGB(255, 255, 255)
							entry.box = sq
						end
						entry.boxOutline.Position = Vector2.new(minX, minY)
						entry.boxOutline.Size = Vector2.new(boxW, boxH)
						entry.boxOutline.Visible = true

						entry.box.Position = Vector2.new(minX, minY)
						entry.box.Size = Vector2.new(boxW, boxH)
						entry.box.Visible = true
					else
						if entry.box then entry.box.Visible = false end
						if entry.boxOutline then entry.boxOutline.Visible = false end
					end

					if ESP_CONFIG.Health then
						local ratio = math.clamp(hum.Health / math.max(1, hum.MaxHealth), 0, 1)
						local barW = 5
						local barX = minX - barW - 4
						local fillH = boxH * ratio
						local fillY = maxY - fillH

						if not entry.hpBg then
							local bg = Drawing.new("Square")
							bg.Filled = true
							bg.Color = Color3.fromRGB(15, 18, 22)
							bg.Transparency = 0.75
							entry.hpBg = bg
						end
						if not entry.hpBar then
							local bar = Drawing.new("Square")
							bar.Filled = true
							bar.Color = Color3.fromRGB(34, 197, 94)
							entry.hpBar = bar
						end

						entry.hpBg.Position = Vector2.new(barX - 1, minY - 1)
						entry.hpBg.Size = Vector2.new(barW + 2, boxH + 2)
						entry.hpBg.Visible = true

						entry.hpBar.Position = Vector2.new(barX, fillY)
						entry.hpBar.Size = Vector2.new(barW, fillH)
						entry.hpBar.Visible = true
					else
						if entry.hpBg then entry.hpBg.Visible = false end
						if entry.hpBar then entry.hpBar.Visible = false end
					end
				else
					if entry.box then entry.box.Visible = false end
					if entry.boxOutline then entry.boxOutline.Visible = false end
					if entry.hpBg then entry.hpBg.Visible = false end
					if entry.hpBar then entry.hpBar.Visible = false end
				end
			else
				if entry.box then entry.box.Visible = false end
				if entry.boxOutline then entry.boxOutline.Visible = false end
				if entry.hpBg then entry.hpBg.Visible = false end
				if entry.hpBar then entry.hpBar.Visible = false end
			end
		else
			if entry.billboard then
				entry.billboard:Destroy()
				entry.billboard = nil
			end
			if entry.box then entry.box.Visible = false end
			if entry.boxOutline then entry.boxOutline.Visible = false end
			if entry.hpBg then entry.hpBg.Visible = false end
			if entry.hpBar then entry.hpBar.Visible = false end
		end
	end
end)

-- ============ VISUAL ============
local VISUAL_CONFIG = {
	FOV = 70,
	NoFog = false,
	TimeOfDay = Lighting.ClockTime,
	LockTime = false,
	Watermark = false,
}

local ORIG_LIGHTING = {
	ClockTime = Lighting.ClockTime,
	FogEnd = Lighting.FogEnd,
}

local visualPage = tabFrames["Visual"]
visualPage:ClearAllChildren()

local visScroll = Instance.new("ScrollingFrame")
visScroll.Size = UDim2.new(1, 0, 1, -8)
visScroll.Position = UDim2.fromOffset(0, 4)
visScroll.BackgroundTransparency = 1
visScroll.BorderSizePixel = 0
visScroll.ScrollBarThickness = 3
visScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
visScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
visScroll.ClipsDescendants = false
visScroll.Parent = visualPage

local visLayout = Instance.new("UIListLayout")
visLayout.Padding = UDim.new(0, 7)
visLayout.Parent = visScroll

makeSlider(visScroll, "Camera FOV",
	function() return VISUAL_CONFIG.FOV end,
	function(v)
		VISUAL_CONFIG.FOV = v
		local cam = workspace.CurrentCamera
		if cam and not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
			cam.FieldOfView = v
		end
	end,
	70, 120, "°", 1)

makeToggle(visScroll, "No Fog",
	function() return VISUAL_CONFIG.NoFog end,
	function(v)
		VISUAL_CONFIG.NoFog = v
		if not v then
			Lighting.FogEnd = ORIG_LIGHTING.FogEnd
		end
	end)

makeSlider(visScroll, "Time of Day",
	function() return VISUAL_CONFIG.TimeOfDay end,
	function(v)
		VISUAL_CONFIG.TimeOfDay = v
		VISUAL_CONFIG.LockTime = true
		Lighting.ClockTime = v
	end,
	0, 24, "h", 1)

-- ============ OVERLAY + FOV CIRCLE ============
local overlayGui = Instance.new("ScreenGui")
overlayGui.Name = "DropzoneVisualOverlay"
overlayGui.ResetOnSpawn = false
overlayGui.IgnoreGuiInset = true
overlayGui.DisplayOrder = 5
overlayGui.Parent = playerGui

local fovCircle = Instance.new("Frame")
fovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
fovCircle.Position = UDim2.fromScale(0.5, 0.5)
fovCircle.BackgroundTransparency = 1
fovCircle.Visible = false
fovCircle.Parent = overlayGui
Instance.new("UICorner", fovCircle).CornerRadius = UDim.new(1, 0)

local fovStroke = Instance.new("UIStroke")
fovStroke.Color = Color3.fromRGB(96, 165, 250)
fovStroke.Thickness = 1.5
fovStroke.Transparency = 0.25
fovStroke.Parent = fovCircle

local wmFrame = Instance.new("Frame")
wmFrame.Size = UDim2.fromOffset(230, 30)
wmFrame.Position = UDim2.new(0.5, -115, 0, 14)
wmFrame.BackgroundColor3 = Color3.fromRGB(14, 16, 20)
wmFrame.BackgroundTransparency = 0.2
wmFrame.BorderSizePixel = 0
wmFrame.Visible = false
wmFrame.Parent = overlayGui
Instance.new("UICorner", wmFrame).CornerRadius = UDim.new(0, 8)
local wmStroke = Instance.new("UIStroke")
wmStroke.Color = Color3.fromRGB(96, 165, 250)
wmStroke.Transparency = 0.5
wmStroke.Thickness = 1
wmStroke.Parent = wmFrame

local wmText = Instance.new("TextLabel")
wmText.Size = UDim2.fromScale(1, 1)
wmText.BackgroundTransparency = 1
wmText.Text = "Dropzone  |  60 FPS  |  0 ms"
wmText.TextColor3 = Color3.fromRGB(240, 244, 248)
wmText.TextSize = 12
wmText.Font = Enum.Font.GothamMedium
wmText.Parent = wmFrame

makeToggle(visScroll, "Stats HUD (FPS / Ping)",
	function() return VISUAL_CONFIG.Watermark end,
	function(v)
		VISUAL_CONFIG.Watermark = v
		wmFrame.Visible = v
	end)

-- ============ AIMBOT ============
local AIM_CONFIG = {
	CombatMode = "Off",
	AimPart = "Head",
	FOV = 120,
}

local aimPage = tabFrames["Aimbot"]
aimPage:ClearAllChildren()

local aimScroll = Instance.new("ScrollingFrame")
aimScroll.Size = UDim2.new(0.56, -8, 1, -8)
aimScroll.Position = UDim2.fromOffset(0, 4)
aimScroll.BackgroundTransparency = 1
aimScroll.BorderSizePixel = 0
aimScroll.ScrollBarThickness = 3
aimScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
aimScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
aimScroll.ClipsDescendants = false
aimScroll.ZIndex = 5
aimScroll.Parent = aimPage

local aimLayout = Instance.new("UIListLayout")
aimLayout.Padding = UDim.new(0, 7)
aimLayout.Parent = aimScroll

local aimPreviewCard = Instance.new("Frame")
aimPreviewCard.Size = UDim2.new(0.44, -6, 1, -8)
aimPreviewCard.Position = UDim2.new(0.56, 6, 0, 4)
aimPreviewCard.BackgroundColor3 = Color3.fromRGB(10, 12, 16)
aimPreviewCard.BackgroundTransparency = 0.25
aimPreviewCard.BorderSizePixel = 0
aimPreviewCard.ClipsDescendants = true
aimPreviewCard.Parent = aimPage
Instance.new("UICorner", aimPreviewCard).CornerRadius = UDim.new(0, 12)

local aimPreviewStroke = Instance.new("UIStroke")
aimPreviewStroke.Color = Color3.fromRGB(255, 255, 255)
aimPreviewStroke.Transparency = 0.88
aimPreviewStroke.Thickness = 1
aimPreviewStroke.Parent = aimPreviewCard

local aimViewport = Instance.new("ViewportFrame")
aimViewport.Size = UDim2.fromScale(1, 1)
aimViewport.BackgroundTransparency = 1
aimViewport.Ambient = Color3.fromRGB(190, 200, 220)
aimViewport.LightColor = Color3.fromRGB(255, 255, 255)
aimViewport.LightDirection = Vector3.new(-1, -1, -1)
aimViewport.Parent = aimPreviewCard

local aimCam = Instance.new("Camera")
aimCam.FieldOfView = 50
aimCam.CFrame = CFrame.lookAt(Vector3.new(0, 0.2, 10.5), Vector3.new(0, 0, 0))
aimViewport.CurrentCamera = aimCam
aimCam.Parent = aimViewport

local aimWorld = Instance.new("WorldModel")
aimWorld.Parent = aimViewport

local aimPreviewChar = nil
local aimPreviewCenter = Vector3.new(0, 0, 0)
local aimPreviewDist = 10
local aimOrigProps = {}

local function refreshAimPreview()
	if aimPreviewChar then
		aimPreviewChar:Destroy()
		aimPreviewChar = nil
	end
	aimOrigProps = {}

	local char = player.Character
	if not char then return end

	local oldArchivable = char.Archivable
	char.Archivable = true
	local clone = char:Clone()
	char.Archivable = oldArchivable
	if not clone then return end

	clone.Name = "AimPreviewChar"

	for _, child in ipairs(clone:GetChildren()) do
		if child:IsA("Tool") or child:IsA("Accessory") or child:IsA("Model") or child:IsA("Folder") then
			child:Destroy()
		end
	end

	local motors = {}
	for _, desc in ipairs(clone:GetDescendants()) do
		if desc:IsA("BasePart") then
			desc.Anchored = true
			desc.CanCollide = false
			desc.CanTouch = false
			desc.CanQuery = false
		elseif desc:IsA("Motor6D") then
			desc.Transform = CFrame.new()
			table.insert(motors, desc)
		elseif desc:IsA("Script") or desc:IsA("LocalScript") or desc:IsA("ModuleScript") or desc:IsA("Animator") then
			desc:Destroy()
		end
	end

	clone.Parent = aimWorld

	local primary = clone:FindFirstChild("HumanoidRootPart") or clone:FindFirstChildWhichIsA("BasePart")
	if primary then
		clone.PrimaryPart = primary
		clone:PivotTo(CFrame.new(0, 0, 0))
	end

	for _ = 1, 3 do
		for _, m in ipairs(motors) do
			if m.Part0 and m.Part1 then
				m.Part1.CFrame = m.Part0.CFrame * m.C0 * m.C1:Inverse()
			end
		end
	end

	aimPreviewChar = clone

	local bbCF, bbSize = clone:GetBoundingBox()
	aimPreviewCenter = bbCF.Position
	local fovRad = math.rad(aimCam.FieldOfView)
	aimPreviewDist = (bbSize.Y * 0.5) / math.tan(fovRad * 0.5) / 0.50
	aimCam.CFrame = CFrame.new(aimPreviewCenter) * CFrame.new(0, 0, aimPreviewDist)

	for _, d in ipairs(aimPreviewChar:GetDescendants()) do
		if d:IsA("BasePart") then
			aimOrigProps[d] = { Color = d.Color, Material = d.Material }
		end
	end
end

local function resetAimPreviewColors()
	if not aimPreviewChar then return end
	for part, props in pairs(aimOrigProps) do
		if part and part.Parent then
			part.Color = props.Color
			part.Material = props.Material
		end
	end
end

local function updateAimHighlight()
	if not aimPreviewChar then return end

	local old = aimPreviewChar:FindFirstChild("AimPartHighlight")
	if old then old:Destroy() end

	resetAimPreviewColors()

	local partNames = {}
	if AIM_CONFIG.AimPart == "Head" then
		partNames = { "Head" }
	elseif AIM_CONFIG.AimPart == "Torso" then
		partNames = { "UpperTorso", "Torso", "LowerTorso" }
	elseif AIM_CONFIG.AimPart == "Arms" then
		partNames = { "LeftUpperArm", "RightUpperArm", "LeftLowerArm", "RightLowerArm", "Left Arm", "Right Arm" }
	elseif AIM_CONFIG.AimPart == "Legs" then
		partNames = { "LeftUpperLeg", "RightUpperLeg", "LeftLowerLeg", "RightLowerLeg", "Left Leg", "Right Leg" }
	end

	for _, name in ipairs(partNames) do
		local p = aimPreviewChar:FindFirstChild(name)
		if p and p:IsA("BasePart") then
			p.Color = Color3.fromRGB(255, 60, 60)
			p.Material = Enum.Material.Neon
		end
	end
end

task.spawn(function()
	refreshAimPreview()
	updateAimHighlight()
end)

local charAddedAimConn = player.CharacterAdded:Connect(function()
	task.wait(0.3)
	refreshAimPreview()
	updateAimHighlight()
end)

local function updateFovCircle()
	local r = AIM_CONFIG.FOV
	local d = r * 2
	fovCircle.Size = UDim2.fromOffset(d, d)
	fovCircle.Visible = (AIM_CONFIG.CombatMode ~= "Off")
	fovStroke.Color = Color3.fromRGB(96, 165, 250)
end

makeDropdown(aimScroll, "Combat Mode", { "Off", "Legic", "Aim" },
	function() return AIM_CONFIG.CombatMode end,
	function(v)
		AIM_CONFIG.CombatMode = v
		updateFovCircle()
	end)

makeDropdown(aimScroll, "Aim Part", { "Head", "Torso", "Arms", "Legs" },
	function() return AIM_CONFIG.AimPart end,
	function(v)
		AIM_CONFIG.AimPart = v
		updateAimHighlight()
	end)

makeSlider(aimScroll, "Aimbot FOV",
	function() return AIM_CONFIG.FOV end,
	function(v)
		AIM_CONFIG.FOV = v
		updateFovCircle()
	end,
	30, 400, "px", 1)

updateFovCircle()

-- ============ TARGETING (PLAYERS + BOTS/NPC, BỎ ĐỒNG ĐỘI) ============
local function getAimPartPositionFromModel(model, partName)
	local root = model:FindFirstChild("HumanoidRootPart")
	if not root then return nil end

	local mapping = {
		Head = { "Head" },
		Torso = { "UpperTorso", "Torso", "LowerTorso" },
		Arms = { "LeftUpperArm", "RightUpperArm", "LeftLowerArm", "RightLowerArm", "Left Arm", "Right Arm" },
		Legs = { "LeftUpperLeg", "RightUpperLeg", "LeftLowerLeg", "RightLowerLeg", "Left Leg", "Right Leg" },
	}

	local parts = mapping[partName] or { "Head" }
	for _, name in ipairs(parts) do
		local p = model:FindFirstChild(name)
		if p and p:IsA("BasePart") then
			return p
		end
	end
	return root
end

local function isTeammate(plr)
	if not plr then return false end
	if plr == player then return false end
	if plr.Team ~= nil and player.Team ~= nil and plr.Team == player.Team then
		return true
	end
	return false
end

local function collectAllTargets()
	local list = {}
	local seen = {}

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr == player then continue end
		if isTeammate(plr) then continue end
		local char = plr.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not char or not hum or hum.Health <= 0 then continue end
		local root = char:FindFirstChild("HumanoidRootPart")
		if not root then continue end
		seen[char] = true
		table.insert(list, {
			model = char,
			player = plr,
			root = root,
			hum = hum,
		})
	end

	for _, desc in ipairs(workspace:GetDescendants()) do
		if desc:IsA("Model") and not seen[desc] then
			local hum = desc:FindFirstChildOfClass("Humanoid")
			if hum and hum.Health > 0 then
				local root = desc:FindFirstChild("HumanoidRootPart")
				if root then
					seen[desc] = true
					table.insert(list, {
						model = desc,
						player = Players:GetPlayerFromCharacter(desc),
						root = root,
						hum = hum,
					})
				end
			end
		end
	end

	return list
end

local function isPartOfModel(part, model)
	if not part or not model then return false end
	local cur = part
	while cur do
		if cur == model then return true end
		cur = cur.Parent
	end
	return false
end

-- Kiểm tra có vật cản giữa camera và mục tiêu không
local function hasObstacle(cam, targetModel, targetPart)
	if not cam or not targetPart then return false end
	local origin = cam.CFrame.Position
	local dir = targetPart.Position - origin
	local dist = dir.Magnitude
	if dist < 0.5 then return false end

	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	local myChar = player.Character
	local myParts = {}
	if myChar then
		table.insert(myParts, myChar)
	end
	params.FilterDescendantsInstances = myParts
	params.IgnoreWater = true

	local result = workspace:Raycast(origin, dir, params)
	if not result then
		return false
	end
	if isPartOfModel(result.Instance, targetModel) then
		return false
	end
	return true
end

local function getClosestTarget(cam, fovPx)
	local candidates = {}
	local myChar = player.Character
	local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
	local myPos = myRoot and myRoot.Position or Vector3.zero

	local vp = cam.ViewportSize
	local centerX, centerY = vp.X / 2, vp.Y / 2

	for _, t in ipairs(collectAllTargets()) do
		local part = getAimPartPositionFromModel(t.model, AIM_CONFIG.AimPart)
		if not part then continue end

		local screenPos, onScreen = cam:WorldToViewportPoint(part.Position)
		if not onScreen then continue end

		local dx, dy = screenPos.X - centerX, screenPos.Y - centerY
		local distPx = math.sqrt(dx * dx + dy * dy)

		if distPx > fovPx then continue end

		if hasObstacle(cam, t.model, part) then continue end

		local worldDist = (t.root.Position - myPos).Magnitude

		table.insert(candidates, {
			target = t,
			part = part,
			distPx = distPx,
			worldDist = worldDist,
		})
	end

	if #candidates == 0 then return nil, nil end

	table.sort(candidates, function(a, b)
		if math.abs(a.worldDist - b.worldDist) > 2 then
			return a.worldDist < b.worldDist
		end
		return a.distPx < b.distPx
	end)

	return candidates[1].target, candidates[1].part
end

-- ============ AIM LOOP ============
local hasMouseMove = (type(mousemoverel) == "function")

local aimConn = RunService.RenderStepped:Connect(function()
	if AIM_CONFIG.CombatMode == "Off" or isOpen then return end

	local cam = workspace.CurrentCamera
	if not cam then return end
	local myChar = player.Character
	local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
	if not myRoot then return end

	local target, part = getClosestTarget(cam, AIM_CONFIG.FOV)
	if not target or not part then return end

	local targetPos = part.Position

	if hasMouseMove then
		local screenPos, onScreen = cam:WorldToViewportPoint(targetPos)
		if onScreen then
			local vp = cam.ViewportSize
			local dx = screenPos.X - (vp.X * 0.5)
			local dy = screenPos.Y - (vp.Y * 0.5)

			local mult = 0.15
			if AIM_CONFIG.CombatMode == "Aim" then
				mult = 0.5
			elseif AIM_CONFIG.CombatMode == "Legic" then
				local distPx = math.sqrt(dx * dx + dy * dy)
				local legicRadius = math.min(AIM_CONFIG.FOV, 90)
				mult = (distPx <= legicRadius) and 0.06 or 0
			end

			if mult > 0 then
				mousemoverel(dx * mult, dy * mult)
			end
		end
	else
		local camPos = cam.CFrame.Position
		local dir = (targetPos - camPos).Unit
		local alpha = (AIM_CONFIG.CombatMode == "Aim") and 0.5 or 0.08
		local newDir = cam.CFrame.LookVector:Lerp(dir, alpha)
		if newDir.Magnitude > 0.0001 then
			cam.CFrame = CFrame.lookAt(camPos, camPos + newDir.Unit)
		end
	end
end)

-- ============ MAIN LOOP ============
local fpsAccum, fpsFrames, fpsValue = 0, 0, 60
local visualConn = RunService.RenderStepped:Connect(function(dt)
	local cam = workspace.CurrentCamera
	if cam then
		local scoping = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
		if VISUAL_CONFIG.FOV ~= 70 then
			if not scoping then
				if math.abs(cam.FieldOfView - VISUAL_CONFIG.FOV) > 0.01 then
					cam.FieldOfView = VISUAL_CONFIG.FOV
				end
			end
		else
			if not scoping and cam.FieldOfView < 70 and cam.FieldOfView > 69.5 then
				cam.FieldOfView = 70
			end
		end
	end

	if VISUAL_CONFIG.NoFog then
		Lighting.FogEnd = 1e6
	end

	if VISUAL_CONFIG.LockTime then
		Lighting.ClockTime = VISUAL_CONFIG.TimeOfDay
	end

	if VISUAL_CONFIG.Watermark then
		fpsAccum += dt
		fpsFrames += 1
		if fpsAccum >= 0.4 then
			fpsValue = math.floor(fpsFrames / fpsAccum + 0.5)
			fpsAccum, fpsFrames = 0, 0
			local ping = 0
			pcall(function()
				ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
			end)
			wmText.Text = string.format("Dropzone  |  %d FPS  |  %d ms", fpsValue, ping)
		end
	end
end)

local plrRemovingConn = Players.PlayerRemoving:Connect(clearPlayerESP)

gui.Destroying:Connect(function()
	setOpen(false)
	keyConnection:Disconnect()
	moveConnection:Disconnect()
	espConn:Disconnect()
	plrRemovingConn:Disconnect()
	visualConn:Disconnect()
	if aimConn then aimConn:Disconnect() end
	if charAddedConn then charAddedConn:Disconnect() end
	if charAddedAimConn then charAddedAimConn:Disconnect() end
	if overlayGui then overlayGui:Destroy() end
	Lighting.ClockTime = ORIG_LIGHTING.ClockTime
	Lighting.FogEnd = ORIG_LIGHTING.FogEnd
	if workspace.CurrentCamera then workspace.CurrentCamera.FieldOfView = 70 end
	for plr in pairs(espCache) do
		clearPlayerESP(plr)
	end
end)

closeButton.Activated:Connect(function()
	gui:Destroy()
end)

setOpen(true)
