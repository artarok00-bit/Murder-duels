local Player = game.Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local HitboxHotkey = Enum.KeyCode.H
local HitboxScale = 3
local HitboxActive = false
local OriginalSizes = {}

local EspActive = false
local EspColor = Color3.fromRGB(255, 0, 0)
local EspHighlights = {}

local NEON_GREEN = Color3.fromRGB(0, 255, 120)
local PURPLE = Color3.fromRGB(180, 60, 255)
local BG = Color3.fromRGB(10, 10, 12)

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MurderDuelsMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = game:GetService("CoreGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 160, 0, 150)
Main.Position = UDim2.new(0, 50, 0, 50)
Main.BackgroundColor3 = BG
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = NEON_GREEN
MainStroke.Thickness = 1.5
MainStroke.Transparency = 0.2
MainStroke.Parent = Main

local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 22)
TitleBar.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = Main

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 10)
TitleCorner.Parent = TitleBar

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -52, 1, 0)
Title.Position = UDim2.new(0, 8, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "MD HUB"
Title.TextColor3 = NEON_GREEN
Title.Font = Enum.Font.GothamBold
Title.TextSize = 11
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TitleBar

local TitleGrad = Instance.new("UIGradient")
TitleGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0.0, PURPLE),
	ColorSequenceKeypoint.new(0.5, NEON_GREEN),
	ColorSequenceKeypoint.new(1.0, PURPLE),
})
TitleGrad.Parent = Title

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 16, 0, 16)
MinBtn.Position = UDim2.new(1, -38, 0, 3)
MinBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
MinBtn.BorderSizePixel = 0
MinBtn.Text = "—"
MinBtn.TextColor3 = NEON_GREEN
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 11
MinBtn.Parent = TitleBar

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 5)
MinCorner.Parent = MinBtn

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 16, 0, 16)
CloseBtn.Position = UDim2.new(1, -20, 0, 3)
CloseBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
CloseBtn.BorderSizePixel = 0
CloseBtn.Text = "X"
CloseBtn.TextColor3 = PURPLE
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 10
CloseBtn.Parent = TitleBar

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 5)
CloseCorner.Parent = CloseBtn

local Body = Instance.new("Frame")
Body.Size = UDim2.new(1, 0, 1, -22)
Body.Position = UDim2.new(0, 0, 0, 22)
Body.BackgroundTransparency = 1
Body.Parent = Main

local HitboxBtn = Instance.new("TextButton")
HitboxBtn.Size = UDim2.new(1, 0, 0, 30)
HitboxBtn.Position = UDim2.new(0, 0, 0, 0)
HitboxBtn.BackgroundColor3 = Color3.fromRGB(12, 18, 14)
HitboxBtn.BorderSizePixel = 0
HitboxBtn.Text = "HITBOX: OFF"
HitboxBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
HitboxBtn.Font = Enum.Font.GothamBold
HitboxBtn.TextSize = 12
HitboxBtn.Parent = Body

local HitboxCorner = Instance.new("UICorner")
HitboxCorner.CornerRadius = UDim.new(0, 10)
HitboxCorner.Parent = HitboxBtn

local HitboxStroke = Instance.new("UIStroke")
HitboxStroke.Color = NEON_GREEN
HitboxStroke.Thickness = 1.2
HitboxStroke.Transparency = 0.3
HitboxStroke.Parent = HitboxBtn

local HitboxGrad = Instance.new("UIGradient")
HitboxGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0.0, PURPLE),
	ColorSequenceKeypoint.new(0.5, NEON_GREEN),
	ColorSequenceKeypoint.new(1.0, PURPLE),
})
HitboxGrad.Parent = HitboxBtn

local EspBtn = Instance.new("TextButton")
EspBtn.Size = UDim2.new(1, 0, 0, 30)
EspBtn.Position = UDim2.new(0, 0, 0, 30)
EspBtn.BackgroundColor3 = Color3.fromRGB(12, 18, 14)
EspBtn.BorderSizePixel = 0
EspBtn.Text = "ESP: OFF"
EspBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
EspBtn.Font = Enum.Font.GothamBold
EspBtn.TextSize = 12
EspBtn.Parent = Body

local EspCorner = Instance.new("UICorner")
EspCorner.CornerRadius = UDim.new(0, 10)
EspCorner.Parent = EspBtn

local EspStroke = Instance.new("UIStroke")
EspStroke.Color = NEON_GREEN
EspStroke.Thickness = 1.2
EspStroke.Transparency = 0.3
EspStroke.Parent = EspBtn

local EspGrad = Instance.new("UIGradient")
EspGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0.0, PURPLE),
	ColorSequenceKeypoint.new(0.5, NEON_GREEN),
	ColorSequenceKeypoint.new(1.0, PURPLE),
})
EspGrad.Parent = EspBtn

local ColorFrame = Instance.new("Frame")
ColorFrame.Size = UDim2.new(1, 0, 0, 24)
ColorFrame.Position = UDim2.new(0, 0, 0, 60)
ColorFrame.BackgroundTransparency = 1
ColorFrame.Parent = Body

local RedBtn = Instance.new("TextButton")
RedBtn.Size = UDim2.new(0.3, 0, 1, 0)
RedBtn.Position = UDim2.new(0, 0, 0, 0)
RedBtn.Text = ""
RedBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
RedBtn.BorderSizePixel = 0
RedBtn.Parent = ColorFrame

local RedCorner = Instance.new("UICorner")
RedCorner.CornerRadius = UDim.new(0, 5)
RedCorner.Parent = RedBtn

local GreenBtn = Instance.new("TextButton")
GreenBtn.Size = UDim2.new(0.3, 0, 1, 0)
GreenBtn.Position = UDim2.new(0.35, 0, 0, 0)
GreenBtn.Text = ""
GreenBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
GreenBtn.BorderSizePixel = 0
GreenBtn.Parent = ColorFrame

local GreenCorner = Instance.new("UICorner")
GreenCorner.CornerRadius = UDim.new(0, 5)
GreenCorner.Parent = GreenBtn

local BlueBtn = Instance.new("TextButton")
BlueBtn.Size = UDim2.new(0.3, 0, 1, 0)
BlueBtn.Position = UDim2.new(0.7, 0, 0, 0)
BlueBtn.Text = ""
BlueBtn.BackgroundColor3 = Color3.fromRGB(50, 100, 200)
BlueBtn.BorderSizePixel = 0
BlueBtn.Parent = ColorFrame

local BlueCorner = Instance.new("UICorner")
BlueCorner.CornerRadius = UDim.new(0, 5)
BlueCorner.Parent = BlueBtn

local SizeInput = Instance.new("TextBox")
SizeInput.Size = UDim2.new(1, 0, 0, 30)
SizeInput.Position = UDim2.new(0, 0, 0, 88)
SizeInput.Text = "HITBOX: 3"
SizeInput.TextColor3 = Color3.fromRGB(255, 255, 255)
SizeInput.TextSize = 12
SizeInput.BackgroundColor3 = Color3.fromRGB(12, 18, 14)
SizeInput.BorderSizePixel = 0
SizeInput.Font = Enum.Font.GothamBold
SizeInput.Parent = Body

local SizeCorner = Instance.new("UICorner")
SizeCorner.CornerRadius = UDim.new(0, 10)
SizeCorner.Parent = SizeInput

local SizeStroke = Instance.new("UIStroke")
SizeStroke.Color = NEON_GREEN
SizeStroke.Thickness = 1.2
SizeStroke.Transparency = 0.3
SizeStroke.Parent = SizeInput

local offset = 0
RunService.RenderStepped:Connect(function(dt)
	offset = (offset + dt * 0.25) % 1
	TitleGrad.Offset = Vector2.new(offset, 0)
	HitboxGrad.Offset = Vector2.new(offset, 0)
	EspGrad.Offset = Vector2.new(offset, 0)
end)

local minimized = false
local oldSize

MinBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	if minimized then
		oldSize = Main.Size
		Main.Size = UDim2.new(0, 160, 0, 22)
		Body.Visible = false
	else
		Main.Size = oldSize or UDim2.new(0, 160, 0, 150)
		Body.Visible = true
	end
end)

SizeInput.FocusLost:Connect(function()
	local val = tonumber(SizeInput.Text:match("%d+"))
	if val and val >= 1 and val <= 100 then
		HitboxScale = val
		SizeInput.Text = "HITBOX: " .. val
		if HitboxActive then
			DisableHitbox()
			EnableHitbox()
		end
	else
		SizeInput.Text = "HITBOX: " .. HitboxScale
	end
end)

local function ApplyHitboxToPlayer(op)
	if op == Player then return end
	local char = op.Character
	if not char or char == Player.Character then return end
	for _, part in ipairs(char:GetChildren()) do
		if part:IsA("BasePart") then
			if not OriginalSizes[part] then
				OriginalSizes[part] = {Size = part.Size}
				part.Size = part.Size * HitboxScale
			elseif part.Size ~= OriginalSizes[part].Size * HitboxScale then
				part.Size = OriginalSizes[part].Size * HitboxScale
			end
		end
	end
end

local function EnableHitbox()
	HitboxActive = true
	OriginalSizes = {}
	HitboxBtn.Text = "HITBOX: ON"
	HitboxStroke.Color = PURPLE
	for _, op in ipairs(game.Players:GetPlayers()) do ApplyHitboxToPlayer(op) end
end

local function DisableHitbox()
	HitboxActive = false
	HitboxBtn.Text = "HITBOX: OFF"
	HitboxStroke.Color = NEON_GREEN
	for part, data in pairs(OriginalSizes) do
		if part and part.Parent then part.Size = data.Size end
	end
	OriginalSizes = {}
end

local function ApplyEspToPlayer(op)
	if op == Player then return end
	local char = op.Character
	if not char or char == Player.Character then return end
	local hum = char:FindFirstChild("Humanoid")
	if not hum or hum.Health <= 0 then return end
	if not char:FindFirstChild("ArtarioESP") then
		local hl = Instance.new("Highlight")
		hl.Name = "ArtarioESP"
		hl.FillColor = EspColor
		hl.FillTransparency = 0.7
		hl.OutlineColor = EspColor
		hl.OutlineTransparency = 0
		hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		hl.Parent = char
		EspHighlights[op] = hl
	end
end

local function EnableEsp()
	EspActive = true
	EspHighlights = {}
	EspBtn.Text = "ESP: ON"
	EspStroke.Color = PURPLE
	for _, op in ipairs(game.Players:GetPlayers()) do ApplyEspToPlayer(op) end
end

local function DisableEsp()
	EspActive = false
	EspBtn.Text = "ESP: OFF"
	EspStroke.Color = NEON_GREEN
	for _, hl in pairs(EspHighlights) do
		if hl and hl.Parent then hl:Destroy() end
	end
	EspHighlights = {}
	for _, p in ipairs(game.Players:GetPlayers()) do
		if p.Character then
			local h = p.Character:FindFirstChild("ArtarioESP")
			if h then h:Destroy() end
		end
	end
end

RedBtn.MouseButton1Click:Connect(function()
	EspColor = Color3.fromRGB(255, 0, 0)
	for _, hl in pairs(EspHighlights) do
		if hl and hl.Parent then
			hl.FillColor = EspColor
			hl.OutlineColor = EspColor
		end
	end
end)

GreenBtn.MouseButton1Click:Connect(function()
	EspColor = Color3.fromRGB(0, 255, 0)
	for _, hl in pairs(EspHighlights) do
		if hl and hl.Parent then
			hl.FillColor = EspColor
			hl.OutlineColor = EspColor
		end
	end
end)

BlueBtn.MouseButton1Click:Connect(function()
	EspColor = Color3.fromRGB(0, 100, 255)
	for _, hl in pairs(EspHighlights) do
		if hl and hl.Parent then
			hl.FillColor = EspColor
			hl.OutlineColor = EspColor
		end
	end
end)

HitboxBtn.MouseButton1Click:Connect(function()
	if HitboxActive then DisableHitbox() else EnableHitbox() end
end)

EspBtn.MouseButton1Click:Connect(function()
	if EspActive then DisableEsp() else EnableEsp() end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == HitboxHotkey then
		if HitboxActive then DisableHitbox() else EnableHitbox() end
	end
end)

task.spawn(function()
	while ScreenGui.Parent do
		task.wait(0.1)
		if EspActive then
			for _, p in ipairs(game.Players:GetPlayers()) do ApplyEspToPlayer(p) end
		end
		if HitboxActive then
			for _, p in ipairs(game.Players:GetPlayers()) do ApplyHitboxToPlayer(p) end
		end
	end
end)

game.Players.PlayerAdded:Connect(function(p)
	p.CharacterAdded:Connect(function()
		task.wait(1)
		if EspActive then ApplyEspToPlayer(p) end
		if HitboxActive then ApplyHitboxToPlayer(p) end
	end)
end)

CloseBtn.MouseButton1Click:Connect(function()
	if HitboxActive then DisableHitbox() end
	if EspActive then DisableEsp() end
	ScreenGui:Destroy()
end)
