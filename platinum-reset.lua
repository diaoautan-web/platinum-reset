local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
while not player do
	task.wait(0.05)
	player = Players.LocalPlayer
end

local function resolveUiParent()
	if typeof(gethui) == "function" then
		local ok, hui = pcall(gethui)
		if ok and hui then
			return hui
		end
	end
	local pg = player:FindFirstChildOfClass("PlayerGui") or player:WaitForChild("PlayerGui", 5)
	if pg then
		return pg
	end
	return CoreGui
end

local uiParent = resolveUiParent()
local DISCORD_LINK = "https://discord.gg/hPPCSqk3s"

-- Clean up previous GUI if respawning/re-running
for _, container in ipairs({ uiParent, player:FindFirstChildOfClass("PlayerGui"), CoreGui }) do
	if container then
		local existing = container:FindFirstChild("PlatinumResetGui")
		if existing then
			pcall(function()
				existing:Destroy()
			end)
		end
	end
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "PlatinumResetGui"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = uiParent

-- Top-center Discord banner
local topBanner = Instance.new("Frame")
topBanner.Name = "DiscordBanner"
topBanner.Size = UDim2.new(0, 232, 0, 24)
topBanner.Position = UDim2.new(0.5, -116, 0, 6)
topBanner.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
topBanner.BorderSizePixel = 0
topBanner.Parent = screenGui

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 6)
topCorner.Parent = topBanner

local topStroke = Instance.new("UIStroke")
topStroke.Color = Color3.fromRGB(145, 175, 255)
topStroke.Thickness = 1
topStroke.Parent = topBanner

-- Selectable TextBox so players can manually highlight and copy in standard Roblox
local linkBox = Instance.new("TextBox")
linkBox.Name = "LinkBox"
linkBox.Size = UDim2.new(1, -54, 1, 0)
linkBox.Position = UDim2.new(0, 8, 0, 0)
linkBox.BackgroundTransparency = 1
linkBox.Text = DISCORD_LINK
linkBox.TextColor3 = Color3.fromRGB(220, 232, 255)
linkBox.Font = Enum.Font.GothamMedium
linkBox.TextSize = 10
linkBox.TextXAlignment = Enum.TextXAlignment.Left
linkBox.ClearTextOnFocus = false
linkBox.TextEditable = false
linkBox.Parent = topBanner

-- Copy button
local copyBtn = Instance.new("TextButton")
copyBtn.Name = "CopyButton"
copyBtn.Size = UDim2.new(0, 42, 0, 18)
copyBtn.Position = UDim2.new(1, -45, 0, 3)
copyBtn.BackgroundColor3 = Color3.fromRGB(70, 105, 210)
copyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
copyBtn.Text = "Copy"
copyBtn.Font = Enum.Font.GothamBold
copyBtn.TextSize = 10
copyBtn.Parent = topBanner

local copyCorner = Instance.new("UICorner")
copyCorner.CornerRadius = UDim.new(0, 4)
copyCorner.Parent = copyBtn

copyBtn.MouseButton1Click:Connect(function()
	local setClipboardFn = setclipboard or toclipboard
	if typeof(setClipboardFn) == "function" then
		setClipboardFn(DISCORD_LINK)
		copyBtn.Text = "Copied!"
	else
		linkBox:CaptureFocus()
		linkBox.SelectionStart = 1
		linkBox.CursorPosition = #DISCORD_LINK + 1
		copyBtn.Text = "Ctrl+C"
	end

	task.delay(1.5, function()
		if copyBtn and copyBtn.Parent then
			copyBtn.Text = "Copy"
		end
	end)
end)

-- Tiny reopen pill (shown when main panel is closed)
local reopenBtn = Instance.new("TextButton")
reopenBtn.Name = "ReopenButton"
reopenBtn.Size = UDim2.new(0, 74, 0, 22)
reopenBtn.Position = UDim2.new(0, 10, 0.5, -11)
reopenBtn.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
reopenBtn.TextColor3 = Color3.fromRGB(225, 235, 255)
reopenBtn.Text = "Platinum"
reopenBtn.Font = Enum.Font.GothamBold
reopenBtn.TextSize = 11
reopenBtn.Visible = false
reopenBtn.Parent = screenGui

local reopenCorner = Instance.new("UICorner")
reopenCorner.CornerRadius = UDim.new(0, 6)
reopenCorner.Parent = reopenBtn

local reopenStroke = Instance.new("UIStroke")
reopenStroke.Color = Color3.fromRGB(145, 175, 255)
reopenStroke.Thickness = 1
reopenStroke.Parent = reopenBtn

-- Tiny main frame
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 128, 0, 52)
mainFrame.Position = UDim2.new(0, 10, 0.5, -26)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 8)
mainCorner.Parent = mainFrame

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(145, 175, 255)
mainStroke.Thickness = 1
mainStroke.Parent = mainFrame

-- Header bar
local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "Title"
titleLabel.Size = UDim2.new(1, -24, 0, 18)
titleLabel.Position = UDim2.new(0, 6, 0, 2)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "Platinum Reset"
titleLabel.TextColor3 = Color3.fromRGB(215, 228, 255)
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 10
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = mainFrame

-- Close ("x") button
local closeBtn = Instance.new("TextButton")
closeBtn.Name = "CloseButton"
closeBtn.Size = UDim2.new(0, 16, 0, 16)
closeBtn.Position = UDim2.new(1, -19, 0, 3)
closeBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
closeBtn.TextColor3 = Color3.fromRGB(240, 240, 245)
closeBtn.Text = "x"
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 11
closeBtn.Parent = mainFrame

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 4)
closeCorner.Parent = closeBtn

-- Instant Reset button
local resetBtn = Instance.new("TextButton")
resetBtn.Name = "ResetButton"
resetBtn.Size = UDim2.new(1, -12, 0, 24)
resetBtn.Position = UDim2.new(0, 6, 0, 22)
resetBtn.BackgroundColor3 = Color3.fromRGB(70, 105, 210)
resetBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
resetBtn.Text = "Instant Reset"
resetBtn.Font = Enum.Font.GothamBold
resetBtn.TextSize = 11
resetBtn.Parent = mainFrame

local resetCorner = Instance.new("UICorner")
resetCorner.CornerRadius = UDim.new(0, 6)
resetCorner.Parent = resetBtn

local function setGuiOpen(isOpen)
	mainFrame.Visible = isOpen
	reopenBtn.Visible = not isOpen
end

local function instantReset()
	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if humanoid and humanoid.Health > 0 then
		humanoid.Health = 0
	end
end

closeBtn.MouseButton1Click:Connect(function()
	setGuiOpen(false)
end)

reopenBtn.MouseButton1Click:Connect(function()
	setGuiOpen(true)
end)

resetBtn.MouseButton1Click:Connect(instantReset)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then
		return
	end
	if input.KeyCode == Enum.KeyCode.RightShift then
		setGuiOpen(not mainFrame.Visible)
	end
end)
