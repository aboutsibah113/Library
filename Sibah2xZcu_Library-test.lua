local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local TextService = game:GetService("TextService")
local GuiService = game:GetService("GuiService")

local M3 = {}
M3.CurrentTheme = "Dark"
M3.Listeners = {}

M3.Icons = {
	home        = "rbxassetid://10723408395",
	settings    = "rbxassetid://6031068420",
	search      = "rbxassetid://6031074162",
	info        = "rbxassetid://10709785798",
	star        = "rbxassetid://6765686283",
	heart       = "rbxassetid://6765686283",
	check       = "rbxassetid://6031068008",
	close       = "rbxassetid://6031068016",
	plus        = "rbxassetid://6031071053",
	trash       = "rbxassetid://6031068022",
	lock        = "rbxassetid://6031070784",
	unlock      = "rbxassetid://6031070784",
	user        = "rbxassetid://6031072459",
	bell        = "rbxassetid://6031068022",
	flag        = "rbxassetid://6031068022",
	bookmark    = "rbxassetid://6031068022",
	shield      = "rbxassetid://10709992936",
	sword       = "rbxassetid://6031068022",
	coin        = "rbxassetid://6765686283",
	lightning   = "rbxassetid://6031068022",
	target      = "rbxassetid://6031068022",
	power       = "rbxassetid://6031070891",
	edit        = "rbxassetid://6031068008",
	refresh     = "rbxassetid://6031068022",
	eye         = "rbxassetid://6031070784",
	map         = "rbxassetid://10709992936",
	car         = "rbxassetid://10709992936",
	vehicle     = "rbxassetid://10709992936",
	farm        = "rbxassetid://10723408395",
	teleport    = "rbxassetid://10709992936",
	shop        = "rbxassetid://6765686283",
	misc        = "rbxassetid://6031068022",
	alert       = "rbxassetid://6031068008",
	players     = "rbxassetid://6031072459",
	chat        = "rbxassetid://6031068022",
	tool        = "rbxassetid://6031068022",
	kill        = "rbxassetid://6031068022",
	esp         = "rbxassetid://6031070784",
	fly         = "rbxassetid://10709992936",
	speed       = "rbxassetid://10709992936",
	jump        = "rbxassetid://10709992936",
	noclip      = "rbxassetid://10709992936",
	walkspeed   = "rbxassetid://10709992936",
	auto        = "rbxassetid://6031068008",
}

local function DerivePrimaryPalette(seedColor, isDark)
	local h, s, v = Color3.toHSV(seedColor)
	if isDark then
		local primary = Color3.fromHSV(h, math.clamp(s * 0.85, 0.35, 0.85), math.clamp(math.max(v, 0.88), 0.78, 0.98))
		local primaryContainer = Color3.fromHSV(h, math.clamp(s * 0.65, 0.25, 0.65), 0.34)
		local onPrimaryContainer = Color3.fromHSV(h, math.clamp(s * 0.22, 0.08, 0.28), 0.96)
		local accentGlow = Color3.fromHSV((h + 0.06) % 1, math.clamp(s * 0.92, 0.55, 0.95), 0.95)
		return primary, Color3.fromRGB(255, 255, 255), primaryContainer, onPrimaryContainer, accentGlow
	else
		local primary = Color3.fromHSV(h, math.clamp(s * 0.92, 0.45, 0.92), math.clamp(math.min(v, 0.82), 0.48, 0.82))
		local primaryContainer = Color3.fromHSV(h, math.clamp(s * 0.22, 0.10, 0.26), 0.96)
		local onPrimaryContainer = Color3.fromHSV(h, math.clamp(s * 0.78, 0.40, 0.80), 0.32)
		local accentGlow = primary
		return primary, Color3.fromRGB(255, 255, 255), primaryContainer, onPrimaryContainer, accentGlow
	end
end

M3.Themes = {
	Dark = {
		Surface                 = Color3.fromRGB(17, 20, 29),
		SurfaceDim              = Color3.fromRGB(12, 14, 22),
		SurfaceContainerLowest  = Color3.fromRGB(10, 12, 18),
		SurfaceContainerLow     = Color3.fromRGB(22, 26, 38),
		SurfaceContainer        = Color3.fromRGB(28, 33, 48),
		SurfaceContainerHigh    = Color3.fromRGB(36, 42, 60),
		SurfaceContainerHighest = Color3.fromRGB(50, 58, 80),
		Primary                 = Color3.fromRGB(118, 102, 245),
		OnPrimary               = Color3.fromRGB(255, 255, 255),
		PrimaryContainer        = Color3.fromRGB(52, 46, 104),
		OnPrimaryContainer      = Color3.fromRGB(229, 224, 255),
		SecondaryContainer      = Color3.fromRGB(43, 51, 72),
		OnSecondaryContainer    = Color3.fromRGB(236, 240, 252),
		OnSurface               = Color3.fromRGB(238, 241, 249),
		OnSurfaceVariant        = Color3.fromRGB(152, 161, 184),
		Outline                 = Color3.fromRGB(76, 85, 112),
		OutlineVariant          = Color3.fromRGB(40, 46, 65),
		Error                   = Color3.fromRGB(242, 107, 107),
		OnError                 = Color3.fromRGB(255, 255, 255),
		ErrorContainer          = Color3.fromRGB(84, 28, 36),
		OnErrorContainer        = Color3.fromRGB(255, 214, 218),
		Success                 = Color3.fromRGB(72, 208, 132),
		AccentGlow              = Color3.fromRGB(228, 62, 148),
		Scrim                   = Color3.fromRGB(4, 6, 12),
		SwitchOffThumb          = Color3.fromRGB(165, 174, 198),
		SwitchOnThumb           = Color3.fromRGB(255, 255, 255),
	},
	Light = {
		Surface                 = Color3.fromRGB(255, 255, 255),
		SurfaceDim              = Color3.fromRGB(244, 246, 251),
		SurfaceContainerLowest  = Color3.fromRGB(255, 255, 255),
		SurfaceContainerLow     = Color3.fromRGB(247, 248, 252),
		SurfaceContainer        = Color3.fromRGB(238, 241, 248),
		SurfaceContainerHigh    = Color3.fromRGB(229, 234, 244),
		SurfaceContainerHighest = Color3.fromRGB(212, 219, 232),
		Primary                 = Color3.fromRGB(98, 84, 232),
		OnPrimary               = Color3.fromRGB(255, 255, 255),
		PrimaryContainer        = Color3.fromRGB(234, 229, 255),
		OnPrimaryContainer      = Color3.fromRGB(44, 34, 108),
		SecondaryContainer      = Color3.fromRGB(225, 231, 245),
		OnSecondaryContainer    = Color3.fromRGB(24, 30, 48),
		OnSurface               = Color3.fromRGB(22, 26, 38),
		OnSurfaceVariant        = Color3.fromRGB(100, 109, 130),
		Outline                 = Color3.fromRGB(178, 186, 204),
		OutlineVariant          = Color3.fromRGB(225, 230, 240),
		Error                   = Color3.fromRGB(186, 26, 26),
		OnError                 = Color3.fromRGB(255, 255, 255),
		ErrorContainer          = Color3.fromRGB(255, 218, 214),
		OnErrorContainer        = Color3.fromRGB(95, 16, 16),
		Success                 = Color3.fromRGB(26, 158, 86),
		AccentGlow              = Color3.fromRGB(98, 84, 232),
		Scrim                   = Color3.fromRGB(15, 20, 35),
		SwitchOffThumb          = Color3.fromRGB(122, 130, 150),
		SwitchOnThumb           = Color3.fromRGB(255, 255, 255),
	},
}

function M3:GetPalette()
	return M3.Themes[M3.CurrentTheme] or M3.Themes.Dark
end

function M3:Color(role)
	local p = M3:GetPalette()
	return p[role] or p.Primary
end

local ThemeBindings = {}

function M3:Bind(inst, prop, roleOrFn)
	local entry = { Instance = inst, Property = prop, Role = roleOrFn }
	table.insert(ThemeBindings, entry)
	local val = type(roleOrFn) == "function" and roleOrFn(M3:GetPalette()) or M3:Color(roleOrFn)
	if val ~= nil then
		inst[prop] = val
	end
	return inst
end

function M3:OnThemeChange(fn)
	table.insert(M3.Listeners, fn)
end

function M3:ApplyTheme(animate)
	local palette = M3:GetPalette()
	local ti = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	local alive = {}
	for _, entry in ipairs(ThemeBindings) do
		if entry.Instance and entry.Instance.Parent ~= nil then
			table.insert(alive, entry)
			local targetVal = type(entry.Role) == "function" and entry.Role(palette) or palette[entry.Role]
			if targetVal ~= nil then
				if animate and typeof(targetVal) == "Color3" then
					pcall(function()
						TweenService:Create(entry.Instance, ti, { [entry.Property] = targetVal }):Play()
					end)
				else
					pcall(function()
						entry.Instance[entry.Property] = targetVal
					end)
				end
			end
		end
	end
	ThemeBindings = alive
	for _, fn in ipairs(M3.Listeners) do
		task.spawn(pcall, fn, palette, M3.CurrentTheme)
	end
end

function M3:SetTheme(themeName, animate)
	if themeName ~= "Dark" and themeName ~= "Light" then return end
	M3.CurrentTheme = themeName
	M3:ApplyTheme(animate ~= false)
end

function M3:SetSeedColor(seedColor, animate)
	if typeof(seedColor) ~= "Color3" then return end
	local dp, dop, dpc, dopc, dag = DerivePrimaryPalette(seedColor, true)
	M3.Themes.Dark.Primary = dp
	M3.Themes.Dark.OnPrimary = dop
	M3.Themes.Dark.PrimaryContainer = dpc
	M3.Themes.Dark.OnPrimaryContainer = dopc
	M3.Themes.Dark.AccentGlow = dag

	local lp, lop, lpc, lopc, lag = DerivePrimaryPalette(seedColor, false)
	M3.Themes.Light.Primary = lp
	M3.Themes.Light.OnPrimary = lop
	M3.Themes.Light.PrimaryContainer = lpc
	M3.Themes.Light.OnPrimaryContainer = lopc
	M3.Themes.Light.AccentGlow = lag

	M3:ApplyTheme(animate ~= false)
end

local Custom = {} do
	Custom.ColorRGB = M3:Color("Primary")
	Custom.DefaultIcon = "rbxthumb://type=Asset&id=132281476392315&w=420&h=420"

	function Custom:Create(Name, Properties, Parent)
		local inst = Instance.new(Name)
		for k, v in pairs(Properties) do
			inst[k] = v
		end
		if Parent then inst.Parent = Parent end
		return inst
	end

	function Custom:EnabledAFK()
	end

	function Custom:AddGradient(inst, Rotation)
		local p = M3:GetPalette()
		return Custom:Create("UIGradient", {
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, p.Primary),
				ColorSequenceKeypoint.new(1, p.AccentGlow),
			}),
			Rotation = Rotation or 0,
		}, inst)
	end

	function Custom:ResolveIcon(Icon)
		if Icon == nil or Icon == "" or Icon == "rbxassetid://" then
			return Custom.DefaultIcon
		end
		if type(Icon) == "string" and M3.Icons[Icon] then
			return M3.Icons[Icon]
		end
		if type(Icon) == "number" or (type(Icon) == "string" and tonumber(Icon)) then
			return "rbxassetid://" .. tostring(Icon)
		end
		return Icon
	end

	function Custom:MeasureText(Text, TextSize, Font, MaxWidth)
		if not Text or Text == "" then return Vector2.new(0, 0) end
		MaxWidth = math.max(MaxWidth or 200, 40)
		return TextService:GetTextSize(Text, TextSize, Font, Vector2.new(MaxWidth, 10000))
	end
end
Custom:EnabledAFK()

local function RippleClick(Button, X, Y, CustomColor)
	task.spawn(function()
		if not Button or not Button.Parent then return end
		local prevClips = Button.ClipsDescendants
		Button.ClipsDescendants = true
		local palette = M3:GetPalette()
		local Ripple = Custom:Create("Frame", {
			Name = "M3Ripple",
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = CustomColor or palette.Primary,
			BackgroundTransparency = 0.78,
			BorderSizePixel = 0,
			ZIndex = math.max(Button.ZIndex + 2, 10),
			Size = UDim2.new(0, 0, 0, 0),
		}, Button)
		Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Ripple)

		local relX = (X and (X - Button.AbsolutePosition.X)) or (Button.AbsoluteSize.X * 0.5)
		local relY = (Y and (Y - Button.AbsolutePosition.Y)) or (Button.AbsoluteSize.Y * 0.5)
		Ripple.Position = UDim2.new(0, relX, 0, relY)

		local diameter = math.max(Button.AbsoluteSize.X, Button.AbsoluteSize.Y) * 2.1
		local expand = TweenService:Create(Ripple, TweenInfo.new(0.42, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Size = UDim2.new(0, diameter, 0, diameter),
			BackgroundTransparency = 1,
		})
		expand:Play()
		expand.Completed:Wait()
		if Ripple and Ripple.Parent then Ripple:Destroy() end
		if Button and Button.Parent then Button.ClipsDescendants = prevClips end
	end)
end

local function MakeDraggable(handle, target)
	local dragging = false
	local dragStart, startPos = nil, nil

	handle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = target.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - dragStart
			target.Position = UDim2.new(
				startPos.X.Scale, startPos.X.Offset + delta.X,
				startPos.Y.Scale, startPos.Y.Offset + delta.Y
			)
		end
	end)
end

local _OpenCloseImageId = nil
local Open_Close = nil

local function SetOpenCloseImage(id)
	if id and id ~= "" and Open_Close then
		local img = Open_Close:FindFirstChild("FabIcon")
		if img then
			img.Image = "rbxassetid://" .. tostring(id)
		end
	end
end

local function CreateOpenCloseFab()
	local ScreenGui = Custom:Create("ScreenGui", {
		Name = "SibahM3_FAB",
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		ResetOnSpawn = false,
		DisplayOrder = 998,
	}, Player.PlayerGui)

	local resolvedImage = (_OpenCloseImageId and _OpenCloseImageId ~= "")
		and ("rbxassetid://" .. tostring(_OpenCloseImageId))
		or Custom.DefaultIcon

	local Fab = Custom:Create("TextButton", {
		Name = "OpenCloseFAB",
		Text = "",
		AutoButtonColor = false,
		BackgroundColor3 = M3:Color("PrimaryContainer"),
		BorderSizePixel = 0,
		Position = UDim2.new(0.06, 0, 0.12, 0),
		Size = UDim2.new(0, 48, 0, 48),
		Visible = false,
		ClipsDescendants = true,
	}, ScreenGui)
	M3:Bind(Fab, "BackgroundColor3", "PrimaryContainer")
	Custom:Create("UICorner", { CornerRadius = UDim.new(0, 16) }, Fab)
	local FabStroke = Custom:Create("UIStroke", {
		Color = M3:Color("Primary"),
		Thickness = 1.5,
		Transparency = 0.25,
	}, Fab)
	M3:Bind(FabStroke, "Color", "Primary")

	local FabIcon = Custom:Create("ImageLabel", {
		Name = "FabIcon",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 28, 0, 28),
		BackgroundTransparency = 1,
		Image = resolvedImage,
		ScaleType = Enum.ScaleType.Fit,
	}, Fab)
	Custom:Create("UICorner", { CornerRadius = UDim.new(0, 8) }, FabIcon)

	MakeDraggable(Fab, Fab)
	return Fab
end

Open_Close = CreateOpenCloseFab()

local Sibah2xZcu_Library = {}
Sibah2xZcu_Library.Unloaded = false
Sibah2xZcu_Library.Theme = M3

local NotifGui, NotifContainer
local NotifCounter = 0
local NOTIF_WIDTH = 285

local function EnsureNotifGui()
	if NotifGui and NotifGui.Parent then return end
	NotifGui = Custom:Create("ScreenGui", {
		Name = "SibahM3_Notifications",
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		ResetOnSpawn = false,
		DisplayOrder = 1000,
	}, Player.PlayerGui)
	NotifContainer = Custom:Create("Frame", {
		AnchorPoint = Vector2.new(1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.new(1, -16, 0, 16),
		Size = UDim2.new(0, NOTIF_WIDTH, 1, -32),
		Name = "NotifContainer",
	}, NotifGui)
	Custom:Create("UIListLayout", {
		SortOrder = Enum.SortOrder.LayoutOrder,
		VerticalAlignment = Enum.VerticalAlignment.Top,
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
		Padding = UDim.new(0, 10),
	}, NotifContainer)
end

function Sibah2xZcu_Library:SetNotification(Config)
	EnsureNotifGui()
	Config = type(Config) == "table" and Config or { Content = tostring(Config or "") }
	local TitleText = Config.Title or nil
	local Text      = Config.Content or Config[1] or ""
	local Delay     = tonumber(Config.Delay or Config[6]) or 3
	local AnimT     = tonumber(Config.Time or Config[5]) or 0.25

	NotifCounter += 1
	local Closed = false
	local BarTween = nil
	local NotifFuncs = {}

	local bodySize = Custom:MeasureText(Text, 12, Enum.Font.GothamMedium, NOTIF_WIDTH - 42)
	local titleH = TitleText and 18 or 0
	local CardH = math.max(bodySize.Y + titleH + 26, 46)

	local Slot = Custom:Create("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		LayoutOrder = NotifCounter,
		Size = UDim2.new(1, 0, 0, CardH),
		Name = "NotifSlot",
	}, NotifContainer)

	local Card = Custom:Create("Frame", {
		BackgroundColor3 = M3:Color("SurfaceContainerHigh"),
		BackgroundTransparency = 0.02,
		BorderSizePixel = 0,
		Position = UDim2.new(1, NOTIF_WIDTH + 24, 0, 0),
		Size = UDim2.new(1, 0, 1, 0),
		Name = "Card",
	}, Slot)
	M3:Bind(Card, "BackgroundColor3", "SurfaceContainerHigh")
	Custom:Create("UICorner", { CornerRadius = UDim.new(0, 14) }, Card)
	local CardStroke = Custom:Create("UIStroke", {
		Color = M3:Color("OutlineVariant"),
		Thickness = 1,
	}, Card)
	M3:Bind(CardStroke, "Color", "OutlineVariant")

	local AccentDot = Custom:Create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundColor3 = M3:Color("Primary"),
		BorderSizePixel = 0,
		Position = UDim2.new(0, 10, 0.5, -2),
		Size = UDim2.new(0, 4, 0, math.max(CardH - 22, 16)),
		Name = "AccentBar",
	}, Card)
	M3:Bind(AccentDot, "BackgroundColor3", "Primary")
	Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, AccentDot)

	if TitleText then
		local TitleLbl = Custom:Create("TextLabel", {
			Font = Enum.Font.GothamBold,
			Text = TitleText,
			TextColor3 = M3:Color("OnSurface"),
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			BackgroundTransparency = 1,
			Position = UDim2.new(0, 22, 0, 8),
			Size = UDim2.new(1, -32, 0, 16),
			Name = "TitleLabel",
		}, Card)
		M3:Bind(TitleLbl, "TextColor3", "OnSurface")
	end

	local BodyLbl = Custom:Create("TextLabel", {
		Font = Enum.Font.GothamMedium,
		Text = Text,
		TextColor3 = TitleText and M3:Color("OnSurfaceVariant") or M3:Color("OnSurface"),
		TextSize = 12,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = TitleText and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center,
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 22, 0, TitleText and 25 or 0),
		Size = UDim2.new(1, -32, 1, TitleText and -33 or -10),
		Name = "Label",
	}, Card)
	M3:Bind(BodyLbl, "TextColor3", TitleText and "OnSurfaceVariant" or "OnSurface")

	local BarTrack = Custom:Create("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		BackgroundColor3 = M3:Color("SurfaceContainerHighest"),
		BorderSizePixel = 0,
		Position = UDim2.new(0, 12, 1, -5),
		Size = UDim2.new(1, -24, 0, 3),
		Name = "BarTrack",
	}, Card)
	M3:Bind(BarTrack, "BackgroundColor3", "SurfaceContainerHighest")
	Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, BarTrack)

	local Bar = Custom:Create("Frame", {
		BackgroundColor3 = M3:Color("Primary"),
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 1, 0),
		Name = "Bar",
	}, BarTrack)
	M3:Bind(Bar, "BackgroundColor3", "Primary")
	Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Bar)

	TweenService:Create(Card, TweenInfo.new(AnimT, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		Position = UDim2.new(0, 0, 0, 0),
	}):Play()

	task.spawn(function()
		BarTween = TweenService:Create(Bar, TweenInfo.new(Delay, Enum.EasingStyle.Linear), {
			Size = UDim2.new(0, 0, 1, 0),
		})
		BarTween:Play()
		BarTween.Completed:Connect(function(State)
			if State == Enum.PlaybackState.Completed and not Closed then
				NotifFuncs:Close()
			end
		end)
	end)

	local function DoClose()
		if Closed then return end
		Closed = true
		if BarTween then pcall(function() BarTween:Cancel() end) end
		local Out = TweenService:Create(Card, TweenInfo.new(AnimT, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
			Position = UDim2.new(1, NOTIF_WIDTH + 24, 0, 0),
		})
		Out:Play()
		Out.Completed:Wait()
		if Slot and Slot.Parent then Slot:Destroy() end
	end

	function NotifFuncs:Close()
		task.spawn(DoClose)
	end

	return NotifFuncs
end

function Sibah2xZcu_Library:CreateWindow(Config)
	Config = Config or {}
	local Title            = Config[1] or Config.Title            or "Sibah M3"
	local Description      = Config[2] or Config.Description      or ""
	local RawTabWidth      = Config[3] or Config["Tab Width"]     or 156
	local TabWidth         = math.max(RawTabWidth, 132)
	local SizeUi           = Config[4] or Config.SizeUi           or UDim2.fromOffset(600, 390)
	local Keybind          = Config[5] or Config.Keybind          or Enum.KeyCode.RightControl
	local Icon             = Config[6] or Config.Icon             or Custom.DefaultIcon
	local IsVerified       = Config.isVerified                    or false
	local OpenCloseImageId = Config.OpenCloseImage                or nil

	if Config.Theme == "Light" or Config.Theme == "Dark" then
		M3:SetTheme(Config.Theme, false)
	end
	if typeof(Config.AccentColor) == "Color3" then
		M3:SetSeedColor(Config.AccentColor, false)
		Custom.ColorRGB = M3:Color("Primary")
	end
	if OpenCloseImageId then
		SetOpenCloseImage(OpenCloseImageId)
	end

	local KeyConfig = Config.KeySystem
	if KeyConfig and KeyConfig.Enabled then
		local KS_Title       = KeyConfig.Title       or Title or "Key Verification"
		local KS_Desc        = KeyConfig.Description or "Enter your access key to continue."
		local KS_GetKeyLink  = KeyConfig.GetKeyLink  or nil
		local KS_Keys        = KeyConfig.Key         or {}
		local KS_ValidateUrl = KeyConfig.ValidateUrl or nil
		local KS_Accent      = KeyConfig.AccentColor or M3:Color("Primary")
		if type(KS_Keys) == "string" then KS_Keys = { KS_Keys } end

		local KS_W = 380
		local KS_H = 228

		local KeyGui = Custom:Create("ScreenGui", {
			Name = "SibahM3_KeySystem",
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
			ResetOnSpawn = false,
			DisplayOrder = 999,
			IgnoreGuiInset = true,
		}, Player.PlayerGui)

		local KS_Scrim = Custom:Create("Frame", {
			BackgroundColor3 = M3:Color("Scrim"),
			BackgroundTransparency = 0.45,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 1, 0),
			ZIndex = 1,
		}, KeyGui)

		local KS_Dialog = Custom:Create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = UDim2.new(0, KS_W, 0, KS_H),
			BackgroundColor3 = M3:Color("SurfaceContainerLow"),
			BorderSizePixel = 0,
			ClipsDescendants = true,
			ZIndex = 3,
			Name = "KS_Dialog",
		}, KeyGui)
		Custom:Create("UICorner", { CornerRadius = UDim.new(0, 24) }, KS_Dialog)
		Custom:Create("UIStroke", { Color = M3:Color("OutlineVariant"), Thickness = 1 }, KS_Dialog)

		local KS_Header = Custom:Create("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 56),
			ZIndex = 4,
			Name = "KS_Header",
		}, KS_Dialog)

		local iconOff = 20
		if Icon and Icon ~= "" then
			local KS_Icon = Custom:Create("ImageLabel", {
				Image = Icon,
				AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 20, 0.5, 2),
				Size = UDim2.new(0, 28, 0, 28),
				BackgroundTransparency = 1,
				ScaleType = Enum.ScaleType.Fit,
				ZIndex = 5,
			}, KS_Header)
			Custom:Create("UICorner", { CornerRadius = UDim.new(0, 8) }, KS_Icon)
			iconOff = 56
		end

		Custom:Create("TextLabel", {
			Font = Enum.Font.GothamBold,
			Text = KS_Title,
			TextColor3 = M3:Color("OnSurface"),
			TextSize = 16,
			TextXAlignment = Enum.TextXAlignment.Left,
			BackgroundTransparency = 1,
			Position = UDim2.new(0, iconOff, 0, 14),
			Size = UDim2.new(1, -(iconOff + 96), 0, 18),
			ZIndex = 5,
		}, KS_Header)

		local KS_Chip = Custom:Create("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -20, 0.5, 2),
			Size = UDim2.new(0, 82, 0, 22),
			BackgroundColor3 = M3:Color("PrimaryContainer"),
			BorderSizePixel = 0,
			ZIndex = 5,
		}, KS_Header)
		Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, KS_Chip)
		Custom:Create("TextLabel", {
			Font = Enum.Font.GothamBold,
			Text = "Key Gate",
			TextColor3 = M3:Color("OnPrimaryContainer"),
			TextSize = 10,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 1, 0),
			ZIndex = 6,
		}, KS_Chip)

		Custom:Create("TextLabel", {
			Font = Enum.Font.Gotham,
			Text = KS_Desc,
			TextColor3 = M3:Color("OnSurfaceVariant"),
			TextSize = 12,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			BackgroundTransparency = 1,
			Position = UDim2.new(0, 20, 0, 52),
			Size = UDim2.new(1, -40, 0, 32),
			ZIndex = 4,
		}, KS_Dialog)

		local KS_InputBox = Custom:Create("Frame", {
			BackgroundColor3 = M3:Color("SurfaceContainer"),
			BorderSizePixel = 0,
			Position = UDim2.new(0, 20, 0, 94),
			Size = UDim2.new(1, -40, 0, 40),
			ZIndex = 4,
		}, KS_Dialog)
		Custom:Create("UICorner", { CornerRadius = UDim.new(0, 12) }, KS_InputBox)
		local KS_InputStroke = Custom:Create("UIStroke", {
			Color = M3:Color("Outline"),
			Thickness = 1,
		}, KS_InputBox)

		local KS_Input = Custom:Create("TextBox", {
			Font = Enum.Font.GothamMedium,
			PlaceholderText = "Enter your key...",
			PlaceholderColor3 = M3:Color("OnSurfaceVariant"),
			Text = "",
			TextColor3 = M3:Color("OnSurface"),
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			ClearTextOnFocus = false,
			BackgroundTransparency = 1,
			Position = UDim2.new(0, 14, 0, 0),
			Size = UDim2.new(1, -28, 1, 0),
			ZIndex = 5,
		}, KS_InputBox)

		KS_Input.Focused:Connect(function()
			TweenService:Create(KS_InputStroke, TweenInfo.new(0.15), { Color = KS_Accent, Thickness = 1.8 }):Play()
		end)
		KS_Input.FocusLost:Connect(function()
			TweenService:Create(KS_InputStroke, TweenInfo.new(0.15), { Color = M3:Color("Outline"), Thickness = 1 }):Play()
		end)

		local KS_Status = Custom:Create("TextLabel", {
			Font = Enum.Font.GothamMedium,
			Text = "",
			TextColor3 = M3:Color("Error"),
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			BackgroundTransparency = 1,
			Position = UDim2.new(0, 22, 0, 140),
			Size = UDim2.new(1, -44, 0, 16),
			ZIndex = 4,
		}, KS_Dialog)

		local KS_Validating = false
		local function ShakeInput()
			local orig = KS_InputBox.Position
			local ox = orig.X.Offset
			task.spawn(function()
				for i = 1, 6 do
					KS_InputBox.Position = UDim2.new(orig.X.Scale, ox + (i % 2 == 0 and 6 or -6), orig.Y.Scale, orig.Y.Offset)
					task.wait(0.04)
				end
				KS_InputBox.Position = orig
			end)
		end

		local KS_Submit
		local function ValidateKey(InputKey)
			if KS_Validating then return end
			InputKey = InputKey:match("^%s*(.-)%s*$")
			if InputKey == "" then
				KS_Status.TextColor3 = M3:Color("Error")
				KS_Status.Text = "Key cannot be empty."
				ShakeInput()
				return
			end
			for _, k in ipairs(KS_Keys) do
				if InputKey == k then
					KS_Status.TextColor3 = M3:Color("Success")
					KS_Status.Text = "Key verified! Loading..."
					task.wait(0.55)
					if KeyGui and KeyGui.Parent then KeyGui:Destroy() end
					return
				end
			end
			if KS_ValidateUrl then
				KS_Validating = true
				KS_Status.TextColor3 = M3:Color("OnSurfaceVariant")
				KS_Status.Text = "Validating key..."
				if KS_Submit then KS_Submit.Text = "Checking..." end
				task.spawn(function()
					local ok, result = pcall(function() return game:HttpGet(KS_ValidateUrl) end)
					KS_Validating = false
					if KS_Submit then KS_Submit.Text = "Verify Key" end
					if ok and result then
						for line in result:gmatch("[^\r\n]+") do
							line = line:match("^%s*(.-)%s*$")
							if line ~= "" and InputKey == line then
								KS_Status.TextColor3 = M3:Color("Success")
								KS_Status.Text = "Key verified! Loading..."
								task.wait(0.55)
								if KeyGui and KeyGui.Parent then KeyGui:Destroy() end
								return
							end
						end
					end
					KS_Status.TextColor3 = M3:Color("Error")
					KS_Status.Text = "Invalid key. Please try again."
					ShakeInput()
				end)
				return
			end
			KS_Status.TextColor3 = M3:Color("Error")
			KS_Status.Text = "Invalid key. Please try again."
			ShakeInput()
		end

		local btnY = 168
		local btnH = 38

		if KS_GetKeyLink then
			local KS_GetKey = Custom:Create("TextButton", {
				Font = Enum.Font.GothamBold,
				Text = "Get Key",
				TextColor3 = M3:Color("OnPrimaryContainer"),
				TextSize = 12,
				BackgroundColor3 = M3:Color("PrimaryContainer"),
				BorderSizePixel = 0,
				Position = UDim2.new(0, 20, 0, btnY),
				Size = UDim2.new(0.5, -26, 0, btnH),
				AutoButtonColor = false,
				ZIndex = 4,
			}, KS_Dialog)
			Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, KS_GetKey)
			KS_GetKey.Activated:Connect(function()
				RippleClick(KS_GetKey, Player:GetMouse().X, Player:GetMouse().Y)
				pcall(function() if setclipboard then setclipboard(KS_GetKeyLink) end end)
				pcall(function() GuiService:OpenBrowserWindow(KS_GetKeyLink) end)
				KS_Status.TextColor3 = KS_Accent
				KS_Status.Text = "Key link copied to clipboard!"
			end)
		end

		KS_Submit = Custom:Create("TextButton", {
			Font = Enum.Font.GothamBold,
			Text = "Verify Key",
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextSize = 12,
			BackgroundColor3 = KS_Accent,
			BorderSizePixel = 0,
			Position = KS_GetKeyLink and UDim2.new(0.5, 6, 0, btnY) or UDim2.new(0, 20, 0, btnY),
			Size = KS_GetKeyLink and UDim2.new(0.5, -26, 0, btnH) or UDim2.new(1, -40, 0, btnH),
			AutoButtonColor = false,
			ZIndex = 4,
		}, KS_Dialog)
		Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, KS_Submit)

		KS_Submit.Activated:Connect(function()
			RippleClick(KS_Submit, Player:GetMouse().X, Player:GetMouse().Y, Color3.fromRGB(255, 255, 255))
			ValidateKey(KS_Input.Text)
		end)
		KS_Input.FocusLost:Connect(function(enter)
			if enter then ValidateKey(KS_Input.Text) end
		end)

		MakeDraggable(KS_Header, KS_Dialog)
		repeat task.wait(0.1) until not KeyGui or not KeyGui.Parent
		if KeyGui and KeyGui.Parent then KeyGui:Destroy() end
	end

	local Funcs = {}
	local SearchRegistry = {}
	local _TopIconRef = nil

	local SibahGui = Custom:Create("ScreenGui", {
		Name = "SibahM3_Window",
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		ResetOnSpawn = false,
	}, Player.PlayerGui)

	local WindowW = math.max(SizeUi.X.Offset, 480)
	local WindowH = math.max(SizeUi.Y.Offset, 300)

	local DropShadowHolder = Custom:Create("Frame", {
		Name = "DropShadowHolder",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.fromOffset(WindowW, WindowH),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 1,
	}, SibahGui)

	local ElevationBack = Custom:Create("Frame", {
		Name = "ElevationBack",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 4),
		Size = UDim2.new(1, 14, 1, 14),
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 0.78,
		BorderSizePixel = 0,
		ZIndex = 0,
	}, DropShadowHolder)
	Custom:Create("UICorner", { CornerRadius = UDim.new(0, 26) }, ElevationBack)

	local Main = Custom:Create("Frame", {
		Name = "Main",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = M3:Color("Surface"),
		BorderSizePixel = 0,
		ClipsDescendants = true,
		ZIndex = 2,
	}, DropShadowHolder)
	M3:Bind(Main, "BackgroundColor3", "Surface")
	Custom:Create("UICorner", { CornerRadius = UDim.new(0, 20) }, Main)
	local MainStroke = Custom:Create("UIStroke", {
		Color = M3:Color("OutlineVariant"),
		Thickness = 1.2,
	}, Main)
	M3:Bind(MainStroke, "Color", "OutlineVariant")

	local Sidebar = Custom:Create("Frame", {
		Name = "LayersTab",
		BackgroundColor3 = M3:Color("SurfaceDim"),
		BorderSizePixel = 0,
		Position = UDim2.new(0, 0, 0, 0),
		Size = UDim2.new(0, TabWidth, 1, 0),
		ZIndex = 3,
	}, Main)
	M3:Bind(Sidebar, "BackgroundColor3", "SurfaceDim")
	Custom:Create("UICorner", { CornerRadius = UDim.new(0, 20) }, Sidebar)

	local SidebarRightFill = Custom:Create("Frame", {
		Name = "SidebarRightFill",
		AnchorPoint = Vector2.new(1, 0.5),
		BackgroundColor3 = M3:Color("SurfaceDim"),
		BorderSizePixel = 0,
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.new(0, 21, 1, 0),
		ZIndex = 2,
	}, Sidebar)
	M3:Bind(SidebarRightFill, "BackgroundColor3", "SurfaceDim")

	local DrawerDivider = Custom:Create("Frame", {
		Name = "DrawerDivider",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, 0, 0, 0),
		Size = UDim2.new(0, 1, 1, 0),
		BackgroundColor3 = M3:Color("OutlineVariant"),
		BorderSizePixel = 0,
		ZIndex = 4,
	}, Sidebar)
	M3:Bind(DrawerDivider, "BackgroundColor3", "OutlineVariant")

	local DrawerHeader = Custom:Create("Frame", {
		Name = "DrawerHeader",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.new(0, 0, 0, 0),
		Size = UDim2.new(1, 0, 0, Description ~= "" and 56 or 48),
		ZIndex = 4,
	}, Sidebar)

	local IconOffset = 14
	local resolvedTopIcon = (Icon and Icon ~= "") and Custom:ResolveIcon(Icon) or nil
	if resolvedTopIcon then
		IconOffset = 44
		_TopIconRef = Custom:Create("ImageLabel", {
			Name = "Icon",
			Image = resolvedTopIcon,
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 12, 0.5, 0),
			Size = UDim2.new(0, 24, 0, 24),
			BackgroundTransparency = 1,
			ScaleType = Enum.ScaleType.Fit,
			ZIndex = 5,
		}, DrawerHeader)
		Custom:Create("UICorner", { CornerRadius = UDim.new(0, 6) }, _TopIconRef)
	end

	local TitleLabel = Custom:Create("TextLabel", {
		Name = "WindowTitle",
		Font = Enum.Font.GothamBold,
		Text = Title,
		TextColor3 = M3:Color("OnSurface"),
		TextSize = 14,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		BackgroundTransparency = 1,
		Position = UDim2.new(0, IconOffset, 0, Description ~= "" and 11 or 15),
		Size = UDim2.new(1, -(IconOffset + (IsVerified and 28 or 12)), 0, 18),
		ZIndex = 5,
	}, DrawerHeader)
	M3:Bind(TitleLabel, "TextColor3", "OnSurface")

	local VerifiedBadge = nil
	if IsVerified then
		VerifiedBadge = Custom:Create("TextLabel", {
			Name = "VerifiedBadge",
			Font = Enum.Font.GothamBold,
			Text = "✓",
			TextColor3 = M3:Color("OnPrimary"),
			TextSize = 10,
			AnchorPoint = Vector2.new(1, 0.5),
			BackgroundColor3 = M3:Color("Primary"),
			BorderSizePixel = 0,
			Position = UDim2.new(1, -10, 0, Description ~= "" and 20 or 24),
			Size = UDim2.new(0, 16, 0, 16),
			ZIndex = 5,
		}, DrawerHeader)
		M3:Bind(VerifiedBadge, "BackgroundColor3", "Primary")
		M3:Bind(VerifiedBadge, "TextColor3", "OnPrimary")
		Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, VerifiedBadge)
	end

	local DescLabel = Custom:Create("TextLabel", {
		Name = "WindowDescription",
		Font = Enum.Font.Gotham,
		Text = Description,
		TextColor3 = M3:Color("OnSurfaceVariant"),
		TextSize = 10,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		BackgroundTransparency = 1,
		Position = UDim2.new(0, IconOffset, 0, 30),
		Size = UDim2.new(1, -(IconOffset + 12), 0, 14),
		Visible = Description ~= "",
		ZIndex = 5,
	}, DrawerHeader)
	M3:Bind(DescLabel, "TextColor3", "OnSurfaceVariant")

	local ScrollTab = Custom:Create("ScrollingFrame", {
		Name = "ScrollTab",
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 0,
		Active = true,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.new(0, 0, 0, Description ~= "" and 58 or 50),
		Size = UDim2.new(1, 0, 1, -(Description ~= "" and 116 or 108)),
		ZIndex = 4,
	}, Sidebar)
	Custom:Create("UIPadding", {
		PaddingLeft = UDim.new(0, 8),
		PaddingRight = UDim.new(0, 8),
		PaddingTop = UDim.new(0, 4),
		PaddingBottom = UDim.new(0, 6),
	}, ScrollTab)
	Custom:Create("UIListLayout", {
		Padding = UDim.new(0, 4),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, ScrollTab)

	local AvatarFooter = Custom:Create("Frame", {
		Name = "AvatarFooter",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 8, 1, -8),
		Size = UDim2.new(1, -16, 0, 44),
		BackgroundColor3 = M3:Color("SurfaceContainerLow"),
		BorderSizePixel = 0,
		ZIndex = 4,
	}, Sidebar)
	M3:Bind(AvatarFooter, "BackgroundColor3", "SurfaceContainerLow")
	Custom:Create("UICorner", { CornerRadius = UDim.new(0, 14) }, AvatarFooter)
	local AvatarStroke = Custom:Create("UIStroke", {
		Color = M3:Color("OutlineVariant"),
		Thickness = 1,
	}, AvatarFooter)
	M3:Bind(AvatarStroke, "Color", "OutlineVariant")

	local AvatarImage = Custom:Create("ImageLabel", {
		Name = "AvatarImage",
		Image = "rbxasset://textures/ui/GuiImagePlaceholder.png",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 7, 0.5, 0),
		Size = UDim2.new(0, 28, 0, 28),
		BackgroundColor3 = M3:Color("SurfaceContainerHigh"),
		BorderSizePixel = 0,
		ZIndex = 5,
	}, AvatarFooter)
	M3:Bind(AvatarImage, "BackgroundColor3", "SurfaceContainerHigh")
	Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, AvatarImage)
	local AvatarRing = Custom:Create("UIStroke", {
		Color = M3:Color("Primary"),
		Thickness = 1.4,
	}, AvatarImage)
	M3:Bind(AvatarRing, "Color", "Primary")

	local WelcomeLabel = Custom:Create("TextLabel", {
		Name = "WelcomeLabel",
		Font = Enum.Font.GothamBold,
		Text = Player.DisplayName or Player.Name,
		TextColor3 = M3:Color("OnSurface"),
		TextSize = 11,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 42, 0, 8),
		Size = UDim2.new(1, -48, 0, 14),
		ZIndex = 5,
	}, AvatarFooter)
	M3:Bind(WelcomeLabel, "TextColor3", "OnSurface")

	local SubUserLabel = Custom:Create("TextLabel", {
		Name = "SubUserLabel",
		Font = Enum.Font.Gotham,
		Text = "@" .. Player.Name,
		TextColor3 = M3:Color("OnSurfaceVariant"),
		TextSize = 10,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 42, 0, 22),
		Size = UDim2.new(1, -48, 0, 12),
		ZIndex = 5,
	}, AvatarFooter)
	M3:Bind(SubUserLabel, "TextColor3", "OnSurfaceVariant")

	task.spawn(function()
		for _ = 1, 5 do
			local ok, thumb = pcall(function()
				return Players:GetUserThumbnailAsync(
					Player.UserId,
					Enum.ThumbnailType.HeadShot,
					Enum.ThumbnailSize.Size100x100
				)
			end)
			if ok and thumb and thumb ~= "" then
				AvatarImage.Image = thumb
				break
			end
			task.wait(1)
		end
	end)

	local ContentPane = Custom:Create("Frame", {
		Name = "Layers",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.new(0, TabWidth, 0, 0),
		Size = UDim2.new(1, -TabWidth, 1, 0),
		ZIndex = 3,
	}, Main)

	local Top = Custom:Create("Frame", {
		Name = "Top",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.new(0, 0, 0, 0),
		Size = UDim2.new(1, 0, 0, 50),
		ZIndex = 5,
	}, ContentPane)

	local TopDivider = Custom:Create("Frame", {
		Name = "TopDivider",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 0, 1, 0),
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = M3:Color("OutlineVariant"),
		BorderSizePixel = 0,
		ZIndex = 5,
	}, Top)
	M3:Bind(TopDivider, "BackgroundColor3", "OutlineVariant")

	local SearchBoxContainer = Custom:Create("Frame", {
		Name = "SearchBoxContainer",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 14, 0.5, 0),
		Size = UDim2.new(1, -124, 0, 32),
		BackgroundColor3 = M3:Color("SurfaceContainer"),
		BorderSizePixel = 0,
		ZIndex = 6,
	}, Top)
	M3:Bind(SearchBoxContainer, "BackgroundColor3", "SurfaceContainer")
	Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, SearchBoxContainer)
	local SearchStroke = Custom:Create("UIStroke", {
		Color = M3:Color("OutlineVariant"),
		Thickness = 1,
		Transparency = 0.2,
	}, SearchBoxContainer)
	M3:Bind(SearchStroke, "Color", "OutlineVariant")

	local SearchIcon = Custom:Create("Frame", {
		Name = "SearchIcon",
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 11, 0.5, 0),
		Size = UDim2.new(0, 12, 0, 12),
		ZIndex = 7,
	}, SearchBoxContainer)
	local SearchLens = Custom:Create("Frame", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 0, 0, 0),
		Size = UDim2.new(0, 8, 0, 8),
		ZIndex = 7,
	}, SearchIcon)
	Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, SearchLens)
	local LensStroke = Custom:Create("UIStroke", {
		Color = M3:Color("OnSurfaceVariant"),
		Thickness = 1.5,
	}, SearchLens)
	M3:Bind(LensStroke, "Color", "OnSurfaceVariant")
	local SearchHandle = Custom:Create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = M3:Color("OnSurfaceVariant"),
		BorderSizePixel = 0,
		Rotation = -45,
		Position = UDim2.new(0, 9.5, 0, 9.5),
		Size = UDim2.new(0, 1.8, 0, 5),
		ZIndex = 7,
	}, SearchIcon)
	M3:Bind(SearchHandle, "BackgroundColor3", "OnSurfaceVariant")
	Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, SearchHandle)

	local SearchBox = Custom:Create("TextBox", {
		Name = "SearchBox",
		Font = Enum.Font.GothamMedium,
		PlaceholderText = "Search settings, toggles...",
		PlaceholderColor3 = M3:Color("OnSurfaceVariant"),
		Text = "",
		TextColor3 = M3:Color("OnSurface"),
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 30, 0, 0),
		Size = UDim2.new(1, -38, 1, 0),
		ZIndex = 7,
	}, SearchBoxContainer)
	M3:Bind(SearchBox, "TextColor3", "OnSurface")
	M3:Bind(SearchBox, "PlaceholderColor3", "OnSurfaceVariant")

	SearchBox.Focused:Connect(function()
		TweenService:Create(SearchStroke, TweenInfo.new(0.15), { Color = M3:Color("Primary"), Thickness = 1.6, Transparency = 0 }):Play()
		TweenService:Create(LensStroke, TweenInfo.new(0.15), { Color = M3:Color("Primary") }):Play()
		TweenService:Create(SearchHandle, TweenInfo.new(0.15), { BackgroundColor3 = M3:Color("Primary") }):Play()
	end)
	SearchBox.FocusLost:Connect(function()
		TweenService:Create(SearchStroke, TweenInfo.new(0.15), { Color = M3:Color("OutlineVariant"), Thickness = 1, Transparency = 0.2 }):Play()
		TweenService:Create(LensStroke, TweenInfo.new(0.15), { Color = M3:Color("OnSurfaceVariant") }):Play()
		TweenService:Create(SearchHandle, TweenInfo.new(0.15), { BackgroundColor3 = M3:Color("OnSurfaceVariant") }):Play()
	end)

	local function MakeTopIconBtn(name, glyph, textSize, rightOffset, hoverRole)
		local btn = Custom:Create("TextButton", {
			Name = name,
			Font = Enum.Font.GothamBold,
			Text = glyph,
			TextColor3 = M3:Color("OnSurfaceVariant"),
			TextSize = textSize,
			AutoButtonColor = false,
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, rightOffset, 0.5, 0),
			Size = UDim2.new(0, 28, 0, 28),
			BackgroundColor3 = M3:Color("SurfaceContainer"),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 6,
		}, Top)
		M3:Bind(btn, "TextColor3", "OnSurfaceVariant")
		M3:Bind(btn, "BackgroundColor3", hoverRole or "SurfaceContainerHigh")
		Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, btn)
		btn.MouseEnter:Connect(function()
			TweenService:Create(btn, TweenInfo.new(0.14), {
				BackgroundTransparency = 0,
				TextColor3 = hoverRole == "ErrorContainer" and M3:Color("Error") or M3:Color("OnSurface"),
			}):Play()
		end)
		btn.MouseLeave:Connect(function()
			TweenService:Create(btn, TweenInfo.new(0.14), {
				BackgroundTransparency = 1,
				TextColor3 = M3:Color("OnSurfaceVariant"),
			}):Play()
		end)
		return btn
	end

	local ThemeBtn = MakeTopIconBtn("ThemeToggle", "◐", 15, -76, "SurfaceContainerHigh")
	ThemeBtn.Activated:Connect(function()
		RippleClick(ThemeBtn, Player:GetMouse().X, Player:GetMouse().Y)
		M3:SetTheme(M3.CurrentTheme == "Dark" and "Light" or "Dark", true)
	end)

	local Min = MakeTopIconBtn("Min", "−", 16, -44, "SurfaceContainerHigh")
	local Close = MakeTopIconBtn("WisnuClose", "×", 17, -12, "ErrorContainer")

	local NameTab = Custom:Create("TextLabel", {
		Name = "NameTab",
		Font = Enum.Font.GothamBold,
		Text = "",
		TextColor3 = M3:Color("OnSurface"),
		TextSize = 19,
		TextXAlignment = Enum.TextXAlignment.Left,
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 16, 0, 58),
		Size = UDim2.new(1, -32, 0, 26),
		ZIndex = 4,
	}, ContentPane)
	M3:Bind(NameTab, "TextColor3", "OnSurface")

	local TagsBar = Custom:Create("Frame", {
		Name = "TagsBar",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.new(0, 16, 0, 88),
		Size = UDim2.new(1, -32, 0, 0),
		ClipsDescendants = true,
		Visible = false,
		ZIndex = 4,
	}, ContentPane)
	Custom:Create("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		Padding = UDim.new(0, 6),
		SortOrder = Enum.SortOrder.LayoutOrder,
		VerticalAlignment = Enum.VerticalAlignment.Center,
	}, TagsBar)

	local LayersReal = Custom:Create("Frame", {
		Name = "LayersReal",
		AnchorPoint = Vector2.new(0, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Position = UDim2.new(0, 0, 1, 0),
		Size = UDim2.new(1, 0, 1, -90),
		ZIndex = 4,
	}, ContentPane)

	local LayersFolder = Custom:Create("Folder", { Name = "LayersFolder" }, LayersReal)
	local LayersPageLayout = Custom:Create("UIPageLayout", {
		SortOrder = Enum.SortOrder.LayoutOrder,
		Name = "LayersPageLayout",
		TweenTime = 0.35,
		EasingDirection = Enum.EasingDirection.Out,
		EasingStyle = Enum.EasingStyle.Quint,
		GamepadInputEnabled = false,
		ScrollWheelInputEnabled = false,
		TouchInputEnabled = false,
	}, LayersFolder)

	local TagsFuncs = {}
	local TagList = {}
	local MAX_TAGS = 4

	local function RelayoutTags()
		local hasTags = #TagList > 0
		TagsBar.Visible = hasTags
		TagsBar.Size = UDim2.new(1, -32, 0, hasTags and 24 or 0)
		LayersReal.Size = UDim2.new(1, 0, 1, hasTags and -118 or -90)
	end

	function TagsFuncs:Add(Text)
		if #TagList >= MAX_TAGS then
			return { Frame = nil, Set = function() end, Remove = function() end }
		end
		Text = Text or "Tag"
		local TagFrame = Custom:Create("Frame", {
			Name = "Tag",
			BackgroundColor3 = M3:Color("SurfaceContainerHigh"),
			BorderSizePixel = 0,
			Size = UDim2.new(0, 48, 0, 22),
			LayoutOrder = #TagList + 1,
			ZIndex = 5,
		}, TagsBar)
		M3:Bind(TagFrame, "BackgroundColor3", "SurfaceContainerHigh")
		Custom:Create("UICorner", { CornerRadius = UDim.new(0, 8) }, TagFrame)
		local TagStroke = Custom:Create("UIStroke", {
			Color = M3:Color("OutlineVariant"),
			Thickness = 1,
		}, TagFrame)
		M3:Bind(TagStroke, "Color", "OutlineVariant")

		local TagLabel = Custom:Create("TextLabel", {
			Name = "TagLabel",
			Font = Enum.Font.GothamMedium,
			Text = Text,
			TextColor3 = M3:Color("OnSurface"),
			TextSize = 11,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 1, 0),
			ZIndex = 6,
		}, TagFrame)
		M3:Bind(TagLabel, "TextColor3", "OnSurface")

		local TagEntry = { Frame = TagFrame, Label = TagLabel }
		table.insert(TagList, TagEntry)
		local TagItemFuncs = { Frame = TagFrame }

		function TagItemFuncs:Set(NewText)
			TagLabel.Text = NewText
			local sz = Custom:MeasureText(NewText, 11, Enum.Font.GothamMedium, 200)
			TagFrame.Size = UDim2.new(0, sz.X + 18, 0, 22)
			RelayoutTags()
		end
		function TagItemFuncs:Remove()
			for i, v in ipairs(TagList) do
				if v == TagEntry then table.remove(TagList, i); break end
			end
			if TagFrame and TagFrame.Parent then TagFrame:Destroy() end
			RelayoutTags()
		end

		TagItemFuncs:Set(Text)
		return TagItemFuncs
	end

	function TagsFuncs:AddDynamic(Label, ValueFn, RefreshInterval)
		Label = Label or ""
		ValueFn = ValueFn or function() return "" end
		local function ComputeText()
			local Ok, Value = pcall(ValueFn)
			Value = (Ok and Value ~= nil and tostring(Value)) or "Unknown"
			return (Label ~= "" and (Label .. ": " .. Value)) or Value
		end
		local TagItemFuncs = TagsFuncs:Add("✓ " .. ComputeText())
		if RefreshInterval then
			task.spawn(function()
				while TagItemFuncs.Frame and TagItemFuncs.Frame.Parent do
					task.wait(RefreshInterval)
					if not (TagItemFuncs.Frame and TagItemFuncs.Frame.Parent) then break end
					TagItemFuncs:Set("✓ " .. ComputeText())
				end
			end)
		end
		return TagItemFuncs
	end

	function TagsFuncs:AddExecutorTag(RefreshInterval)
		return TagsFuncs:AddDynamic("Executor", function()
			if identifyexecutor then
				local ok, name = pcall(identifyexecutor)
				if ok and name then return name end
			end
			return "Unknown"
		end, RefreshInterval)
	end

	Funcs.Tags = TagsFuncs

	if Config.Tags or Config[7] then
		for _, TagText in ipairs(Config.Tags or Config[7]) do
			TagsFuncs:Add(TagText)
		end
	end

	function Funcs:SetTitle(NewTitle)
		TitleLabel.Text = NewTitle or ""
	end

	function Funcs:SetDescription(NewDescription)
		DescLabel.Text = NewDescription or ""
		DescLabel.Visible = DescLabel.Text ~= ""
	end

	function Funcs:SetColor(NewColor)
		if typeof(NewColor) ~= "Color3" then return end
		Custom.ColorRGB = NewColor
		M3:SetSeedColor(NewColor, true)
	end

	function Funcs:SetTheme(ThemeName)
		M3:SetTheme(ThemeName, true)
	end

	function Funcs:Notify(Text, Delay)
		Sibah2xZcu_Library:SetNotification({
			Content = Text,
			Delay   = Delay or 3,
		})
	end

	function Funcs:SetIcon(NewId)
		if _TopIconRef then
			_TopIconRef.Image = Custom:ResolveIcon(tostring(NewId))
		end
	end

	local SearchPopup = Custom:Create("Frame", {
		Name = "SearchPopup",
		BackgroundColor3 = M3:Color("SurfaceContainerHigh"),
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Position = UDim2.new(0, 14, 0, 48),
		Size = UDim2.new(1, -28, 0, 0),
		Visible = false,
		ZIndex = 30,
	}, ContentPane)
	M3:Bind(SearchPopup, "BackgroundColor3", "SurfaceContainerHigh")
	Custom:Create("UICorner", { CornerRadius = UDim.new(0, 14) }, SearchPopup)
	local SearchPopStroke = Custom:Create("UIStroke", {
		Color = M3:Color("OutlineVariant"),
		Thickness = 1,
	}, SearchPopup)
	M3:Bind(SearchPopStroke, "Color", "OutlineVariant")
	Custom:Create("UIPadding", {
		PaddingTop = UDim.new(0, 4),
		PaddingBottom = UDim.new(0, 4),
	}, SearchPopup)
	Custom:Create("UIListLayout", {
		Padding = UDim.new(0, 2),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, SearchPopup)

	function Custom:Highlight(Frame)
		if not Frame or not Frame.Parent then return end
		local Ring = Custom:Create("UIStroke", {
			Color = M3:Color("Primary"),
			Thickness = 2,
			Transparency = 0,
			Parent = Frame,
		})
		task.spawn(function()
			task.wait(0.9)
			local ft = TweenService:Create(Ring, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Transparency = 1 })
			ft:Play()
			ft.Completed:Wait()
			if Ring and Ring.Parent then Ring:Destroy() end
		end)
	end

	local function ScrollIntoView(SF, TF)
		task.wait(0.12)
		if not (SF and SF.Parent and TF and TF.Parent) then return end
		local ry = (TF.AbsolutePosition.Y - SF.AbsolutePosition.Y) + SF.CanvasPosition.Y
		TweenService:Create(SF, TweenInfo.new(0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
			CanvasPosition = Vector2.new(0, math.max(ry - 16, 0)),
		}):Play()
	end

	local function RegisterSearch(ItemTitle, TargetFrame, Subtitle, SelectTabFn, EnsureOpenFn, ScrollFrameRef)
		if not ItemTitle or ItemTitle == "" then return end
		table.insert(SearchRegistry, {
			Title = ItemTitle,
			Subtitle = Subtitle or "",
			TargetFrame = TargetFrame,
			SelectTab = SelectTabFn,
			EnsureOpen = EnsureOpenFn,
			ScrollFrame = ScrollFrameRef,
		})
	end

	local function ClearSearchPopup()
		for _, v in pairs(SearchPopup:GetChildren()) do
			if v.Name == "ResultRow" then v:Destroy() end
		end
	end

	local function HideSearchPopup()
		SearchPopup.Visible = false
		SearchPopup.Size = UDim2.new(1, -28, 0, 0)
		ClearSearchPopup()
	end

	local function RunSearch(Query)
		Query = string.lower(Query or "")
		HideSearchPopup()
		if Query == "" then return end
		local Matches = {}
		for _, e in ipairs(SearchRegistry) do
			if string.find(string.lower(e.Title), Query, 1, true)
				or string.find(string.lower(e.Subtitle), Query, 1, true) then
				table.insert(Matches, e)
				if #Matches >= 6 then break end
			end
		end
		if #Matches == 0 then return end

		for i, Entry in ipairs(Matches) do
			local Row = Custom:Create("TextButton", {
				Name = "ResultRow",
				Text = "",
				AutoButtonColor = false,
				BackgroundColor3 = M3:Color("SurfaceContainerHighest"),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				LayoutOrder = i,
				Size = UDim2.new(1, 0, 0, 40),
				ZIndex = 31,
			}, SearchPopup)
			M3:Bind(Row, "BackgroundColor3", "SurfaceContainerHighest")

			local Dot = Custom:Create("Frame", {
				AnchorPoint = Vector2.new(0, 0.5),
				BackgroundColor3 = M3:Color("Primary"),
				BorderSizePixel = 0,
				Position = UDim2.new(0, 12, 0.5, 0),
				Size = UDim2.new(0, 4, 0, 18),
				ZIndex = 32,
			}, Row)
			M3:Bind(Dot, "BackgroundColor3", "Primary")
			Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Dot)

			local RTitle = Custom:Create("TextLabel", {
				Font = Enum.Font.GothamBold,
				Text = Entry.Title,
				TextColor3 = M3:Color("OnSurface"),
				TextSize = 12,
				TextXAlignment = Enum.TextXAlignment.Left,
				BackgroundTransparency = 1,
				Position = UDim2.new(0, 24, 0, 6),
				Size = UDim2.new(1, -34, 0, 15),
				ZIndex = 32,
			}, Row)
			M3:Bind(RTitle, "TextColor3", "OnSurface")

			local RSub = Custom:Create("TextLabel", {
				Font = Enum.Font.Gotham,
				Text = Entry.Subtitle,
				TextColor3 = M3:Color("OnSurfaceVariant"),
				TextSize = 10,
				TextXAlignment = Enum.TextXAlignment.Left,
				BackgroundTransparency = 1,
				Position = UDim2.new(0, 24, 0, 22),
				Size = UDim2.new(1, -34, 0, 12),
				ZIndex = 32,
			}, Row)
			M3:Bind(RSub, "TextColor3", "OnSurfaceVariant")

			Row.MouseEnter:Connect(function()
				TweenService:Create(Row, TweenInfo.new(0.1), { BackgroundTransparency = 0.3 }):Play()
			end)
			Row.MouseLeave:Connect(function()
				TweenService:Create(Row, TweenInfo.new(0.1), { BackgroundTransparency = 1 }):Play()
			end)
			Row.Activated:Connect(function()
				SearchBox.Text = ""
				HideSearchPopup()
				if Entry.SelectTab then Entry.SelectTab() end
				task.spawn(function()
					task.wait(0.08)
					if Entry.EnsureOpen then Entry.EnsureOpen() end
					if Entry.ScrollFrame and Entry.TargetFrame then
						ScrollIntoView(Entry.ScrollFrame, Entry.TargetFrame)
					end
					task.wait(0.25)
					if Entry.TargetFrame then Custom:Highlight(Entry.TargetFrame) end
				end)
			end)
		end

		SearchPopup.Size = UDim2.new(1, -28, 0, math.min(#Matches * 42 + 8, 250))
		SearchPopup.Visible = true
	end

	SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
		RunSearch(SearchBox.Text)
	end)

	Min.Activated:Connect(function()
		RippleClick(Min, Player:GetMouse().X, Player:GetMouse().Y)
		DropShadowHolder.Visible = false
		Open_Close.Visible = true
	end)

	Open_Close.Activated:Connect(function()
		RippleClick(Open_Close, Player:GetMouse().X, Player:GetMouse().Y)
		DropShadowHolder.Visible = true
		Open_Close.Visible = false
	end)

	UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if gameProcessed then return end
		if input.KeyCode == Keybind then
			DropShadowHolder.Visible = not DropShadowHolder.Visible
			Open_Close.Visible = not DropShadowHolder.Visible
		end
	end)

	MakeDraggable(Top, DropShadowHolder)
	MakeDraggable(DrawerHeader, DropShadowHolder)

	local ExitBackdrop = Custom:Create("Frame", {
		Name = "ExitBackdrop",
		BackgroundColor3 = M3:Color("Scrim"),
		BackgroundTransparency = 0.45,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 1, 0),
		Visible = false,
		ZIndex = 49,
	}, Main)
	M3:Bind(ExitBackdrop, "BackgroundColor3", "Scrim")

	local ExitConfirm = Custom:Create("Frame", {
		Name = "ExitConfirm",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 290, 0, 146),
		BackgroundColor3 = M3:Color("SurfaceContainerHigh"),
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Visible = false,
		ZIndex = 50,
	}, Main)
	M3:Bind(ExitConfirm, "BackgroundColor3", "SurfaceContainerHigh")
	Custom:Create("UICorner", { CornerRadius = UDim.new(0, 24) }, ExitConfirm)
	local ExitStroke = Custom:Create("UIStroke", {
		Color = M3:Color("OutlineVariant"),
		Thickness = 1,
	}, ExitConfirm)
	M3:Bind(ExitStroke, "Color", "OutlineVariant")

	local ExitTitle = Custom:Create("TextLabel", {
		Name = "ExitTitle",
		Font = Enum.Font.GothamBold,
		Text = "Close Window?",
		TextColor3 = M3:Color("OnSurface"),
		TextSize = 16,
		TextXAlignment = Enum.TextXAlignment.Left,
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 22, 0, 20),
		Size = UDim2.new(1, -44, 0, 20),
		ZIndex = 51,
	}, ExitConfirm)
	M3:Bind(ExitTitle, "TextColor3", "OnSurface")

	local ExitDesc = Custom:Create("TextLabel", {
		Name = "ExitDesc",
		Font = Enum.Font.Gotham,
		Text = "This will unload the interface and close the script window.",
		TextColor3 = M3:Color("OnSurfaceVariant"),
		TextSize = 12,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 22, 0, 46),
		Size = UDim2.new(1, -44, 0, 36),
		ZIndex = 51,
	}, ExitConfirm)
	M3:Bind(ExitDesc, "TextColor3", "OnSurfaceVariant")

	local CancelButton = Custom:Create("TextButton", {
		Name = "CancelButton",
		Font = Enum.Font.GothamBold,
		Text = "Cancel",
		TextColor3 = M3:Color("OnSecondaryContainer"),
		TextSize = 12,
		AutoButtonColor = false,
		BackgroundColor3 = M3:Color("SecondaryContainer"),
		BorderSizePixel = 0,
		Position = UDim2.new(0, 20, 1, -48),
		Size = UDim2.new(0.5, -26, 0, 34),
		ZIndex = 51,
	}, ExitConfirm)
	M3:Bind(CancelButton, "BackgroundColor3", "SecondaryContainer")
	M3:Bind(CancelButton, "TextColor3", "OnSecondaryContainer")
	Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, CancelButton)

	local ExitButton = Custom:Create("TextButton", {
		Name = "ExitButton",
		Font = Enum.Font.GothamBold,
		Text = "Close",
		TextColor3 = M3:Color("OnError"),
		TextSize = 12,
		AutoButtonColor = false,
		BackgroundColor3 = M3:Color("Error"),
		BorderSizePixel = 0,
		Position = UDim2.new(0.5, 6, 1, -48),
		Size = UDim2.new(0.5, -26, 0, 34),
		ZIndex = 51,
	}, ExitConfirm)
	M3:Bind(ExitButton, "BackgroundColor3", "Error")
	M3:Bind(ExitButton, "TextColor3", "OnError")
	Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, ExitButton)

	local function ShowExitConfirm()
		ExitBackdrop.Visible = true
		ExitConfirm.Visible = true
		ExitBackdrop.BackgroundTransparency = 1
		ExitConfirm.Size = UDim2.new(0, 240, 0, 118)
		TweenService:Create(ExitBackdrop, TweenInfo.new(0.18), { BackgroundTransparency = 0.45 }):Play()
		TweenService:Create(ExitConfirm, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
			Size = UDim2.new(0, 290, 0, 146),
		}):Play()
	end

	local function HideExitConfirm()
		TweenService:Create(ExitBackdrop, TweenInfo.new(0.15), { BackgroundTransparency = 1 }):Play()
		local shrink = TweenService:Create(ExitConfirm, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
			Size = UDim2.new(0, 230, 0, 110),
		})
		shrink:Play()
		shrink.Completed:Wait()
		ExitConfirm.Visible = false
		ExitBackdrop.Visible = false
	end

	CancelButton.Activated:Connect(function()
		RippleClick(CancelButton, Player:GetMouse().X, Player:GetMouse().Y)
		task.spawn(HideExitConfirm)
	end)

	ExitButton.Activated:Connect(function()
		RippleClick(ExitButton, Player:GetMouse().X, Player:GetMouse().Y, Color3.fromRGB(255, 255, 255))
		task.spawn(function()
			HideExitConfirm()
			if SibahGui then SibahGui:Destroy() end
			if Open_Close and Open_Close.Parent then Open_Close.Parent:Destroy() end
			Sibah2xZcu_Library.Unloaded = true
		end)
	end)

	Close.Activated:Connect(function()
		RippleClick(Close, Player:GetMouse().X, Player:GetMouse().Y)
		ShowExitConfirm()
	end)

	local MoreBlur = Custom:Create("Frame", {
		Name = "MoreBlur",
		BackgroundColor3 = M3:Color("Scrim"),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Position = UDim2.new(0, 0, 0, 0),
		Size = UDim2.new(1, 0, 1, 0),
		Visible = false,
		ZIndex = 40,
	}, Main)
	M3:Bind(MoreBlur, "BackgroundColor3", "Scrim")

	local ConnectButton = Custom:Create("TextButton", {
		Name = "ConnectButton",
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 1, 0),
		ZIndex = 40,
	}, MoreBlur)

	local DropdownSelect = Custom:Create("Frame", {
		Name = "DropdownSelect",
		AnchorPoint = Vector2.new(1, 0.5),
		BackgroundColor3 = M3:Color("SurfaceContainerHigh"),
		BorderSizePixel = 0,
		Position = UDim2.new(1, 220, 0.5, 0),
		Size = UDim2.new(0, 206, 1, -24),
		ClipsDescendants = true,
		ZIndex = 41,
	}, MoreBlur)
	M3:Bind(DropdownSelect, "BackgroundColor3", "SurfaceContainerHigh")
	Custom:Create("UICorner", { CornerRadius = UDim.new(0, 16) }, DropdownSelect)
	local DropStroke = Custom:Create("UIStroke", {
		Color = M3:Color("OutlineVariant"),
		Thickness = 1,
	}, DropdownSelect)
	M3:Bind(DropStroke, "Color", "OutlineVariant")

	local function CloseDropdownSheet()
		if MoreBlur.Visible then
			local ti = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			TweenService:Create(MoreBlur, ti, { BackgroundTransparency = 1 }):Play()
			TweenService:Create(DropdownSelect, ti, { Position = UDim2.new(1, 220, 0.5, 0) }):Play()
			task.delay(0.2, function()
				if MoreBlur then MoreBlur.Visible = false end
			end)
		end
	end

	ConnectButton.Activated:Connect(CloseDropdownSheet)

	local DropdownSelectReal = Custom:Create("Frame", {
		Name = "DropdownSelectReal",
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1,
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(1, -16, 1, -16),
		ZIndex = 42,
	}, DropdownSelect)

	local DropdownFolder = Custom:Create("Folder", { Name = "DropdownFolder" }, DropdownSelectReal)
	local DropPageLayout = Custom:Create("UIPageLayout", {
		Name = "DropPageLayout",
		EasingDirection = Enum.EasingDirection.Out,
		EasingStyle = Enum.EasingStyle.Quad,
		TweenTime = 0.01,
		SortOrder = Enum.SortOrder.LayoutOrder,
		GamepadInputEnabled = false,
		ScrollWheelInputEnabled = false,
		TouchInputEnabled = false,
	}, DropdownFolder)

	local Tabs = {}
	local TabEntries = {}
	local ActiveTabIdx = 0
	local CountTab = 0
	local CountDropdown = 0

	M3:OnThemeChange(function(palette)
		for _, entry in ipairs(TabEntries) do
			local isSelected = (entry.Index == ActiveTabIdx)
			entry.Frame.BackgroundColor3 = palette.SecondaryContainer
			entry.Frame.BackgroundTransparency = isSelected and 0 or 1
			entry.Label.TextColor3 = isSelected and palette.OnSecondaryContainer or palette.OnSurfaceVariant
			if entry.Icon then
				entry.Icon.ImageColor3 = isSelected and palette.Primary or palette.OnSurfaceVariant
			end
			if entry.GlowBar then
				entry.GlowBar.BackgroundColor3 = palette.AccentGlow
			end
			if entry.GlowFill then
				entry.GlowFill.BackgroundColor3 = palette.AccentGlow
			end
		end
	end)

	function Tabs:CreateTab(Config)
		Config = Config or {}
		local _Name = Config[1] or Config.Name or "Tab"
		local RawIcon = Config[2] or Config.Icon
		local TabBadge = Config.Badge or nil
		local TabIdx = CountTab

		local ScrolLayers = Custom:Create("ScrollingFrame", {
			Name = "ScrolLayers",
			ScrollBarImageColor3 = M3:Color("Outline"),
			ScrollBarImageTransparency = 0.5,
			ScrollBarThickness = 3,
			Active = true,
			LayoutOrder = TabIdx,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 1, 0),
			CanvasSize = UDim2.new(0, 0, 0, 0),
			ZIndex = 4,
		}, LayersFolder)
		M3:Bind(ScrolLayers, "ScrollBarImageColor3", "Outline")
		Custom:Create("UIPadding", {
			PaddingLeft = UDim.new(0, 14),
			PaddingRight = UDim.new(0, 14),
			PaddingTop = UDim.new(0, 4),
			PaddingBottom = UDim.new(0, 14),
		}, ScrolLayers)
		local PageListLayout = Custom:Create("UIListLayout", {
			Padding = UDim.new(0, 8),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}, ScrolLayers)

		local function UpdateSizeScroll()
			ScrolLayers.CanvasSize = UDim2.new(0, 0, 0, PageListLayout.AbsoluteContentSize.Y + 20)
		end
		PageListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateSizeScroll)

		local isFirst = (TabIdx == 0)
		local Tab = Custom:Create("Frame", {
			Name = "Tab",
			BackgroundColor3 = M3:Color("SecondaryContainer"),
			BackgroundTransparency = isFirst and 0 or 1,
			BorderSizePixel = 0,
			LayoutOrder = TabIdx,
			Size = UDim2.new(1, 0, 0, 34),
			ClipsDescendants = true,
			ZIndex = 5,
		}, ScrollTab)
		Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Tab)

		local GlowFill = Custom:Create("Frame", {
			Name = "GlowFill",
			BackgroundColor3 = M3:Color("AccentGlow"),
			BackgroundTransparency = isFirst and 0.82 or 1,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 1, 0),
			ZIndex = 5,
		}, Tab)
		Custom:Create("UIGradient", {
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.55, 0.92),
				NumberSequenceKeypoint.new(1, 0.35),
			}),
		}, GlowFill)

		local GlowBar = Custom:Create("Frame", {
			Name = "GlowBar",
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -2, 0.5, 0),
			Size = isFirst and UDim2.new(0, 3, 0, 16) or UDim2.new(0, 3, 0, 0),
			BackgroundColor3 = M3:Color("AccentGlow"),
			BackgroundTransparency = isFirst and 0 or 1,
			BorderSizePixel = 0,
			ZIndex = 7,
		}, Tab)
		Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, GlowBar)

		local TabButton = Custom:Create("TextButton", {
			Name = "TabButton",
			Text = "",
			AutoButtonColor = false,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 1, 0),
			ZIndex = 8,
		}, Tab)

		local resolvedTabIcon = (RawIcon ~= nil and RawIcon ~= "" and RawIcon ~= "rbxassetid://") and Custom:ResolveIcon(RawIcon) or nil
		local hasIcon = resolvedTabIcon ~= nil
		local TabIconImg = nil
		if hasIcon then
			TabIconImg = Custom:Create("ImageLabel", {
				Name = "FeatureImg",
				Image = resolvedTabIcon,
				ImageColor3 = isFirst and M3:Color("Primary") or M3:Color("OnSurfaceVariant"),
				BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 11, 0.5, 0),
				Size = UDim2.new(0, 16, 0, 16),
				ScaleType = Enum.ScaleType.Fit,
				ZIndex = 6,
			}, Tab)
		end

		local TabNameLbl = Custom:Create("TextLabel", {
			Name = "TabName",
			Font = Enum.Font.GothamBold,
			Text = _Name,
			TextColor3 = isFirst and M3:Color("OnSecondaryContainer") or M3:Color("OnSurfaceVariant"),
			TextSize = 12,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextXAlignment = Enum.TextXAlignment.Left,
			BackgroundTransparency = 1,
			Position = UDim2.new(0, hasIcon and 33 or 13, 0, 0),
			Size = UDim2.new(1, -(hasIcon and 46 or 26) - (TabBadge and 34 or 0), 1, 0),
			ZIndex = 6,
		}, Tab)

		if TabBadge then
			local BadgePill = Custom:Create("Frame", {
				Name = "TabBadge",
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -10, 0.5, 0),
				Size = UDim2.new(0, 32, 0, 16),
				BackgroundColor3 = M3:Color("Primary"),
				BorderSizePixel = 0,
				ZIndex = 6,
			}, Tab)
			M3:Bind(BadgePill, "BackgroundColor3", "Primary")
			Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, BadgePill)
			local BadgeLbl = Custom:Create("TextLabel", {
				Font = Enum.Font.GothamBold,
				Text = tostring(TabBadge),
				TextColor3 = M3:Color("OnPrimary"),
				TextSize = 9,
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 1, 0),
				ZIndex = 7,
			}, BadgePill)
			M3:Bind(BadgeLbl, "TextColor3", "OnPrimary")
		end

		local tabEntry = {
			Index = TabIdx,
			Frame = Tab,
			Label = TabNameLbl,
			Icon = TabIconImg,
			GlowBar = GlowBar,
			GlowFill = GlowFill,
		}
		table.insert(TabEntries, tabEntry)

		local function SelectTab()
			if ActiveTabIdx == TabIdx then return end
			ActiveTabIdx = TabIdx
			local palette = M3:GetPalette()
			local ti = TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

			for _, entry in ipairs(TabEntries) do
				local sel = (entry.Index == TabIdx)
				TweenService:Create(entry.Frame, ti, {
					BackgroundColor3 = palette.SecondaryContainer,
					BackgroundTransparency = sel and 0 or 1,
				}):Play()
				TweenService:Create(entry.Label, ti, {
					TextColor3 = sel and palette.OnSecondaryContainer or palette.OnSurfaceVariant,
				}):Play()
				if entry.Icon then
					TweenService:Create(entry.Icon, ti, {
						ImageColor3 = sel and palette.Primary or palette.OnSurfaceVariant,
					}):Play()
				end
				TweenService:Create(entry.GlowFill, ti, {
					BackgroundTransparency = sel and 0.82 or 1,
				}):Play()
				TweenService:Create(entry.GlowBar, ti, {
					Size = sel and UDim2.new(0, 3, 0, 16) or UDim2.new(0, 3, 0, 0),
					BackgroundTransparency = sel and 0 or 1,
				}):Play()
			end

			LayersPageLayout:JumpToIndex(TabIdx)
			NameTab.Text = _Name
		end

		if isFirst then
			LayersPageLayout:JumpToIndex(0)
			NameTab.Text = _Name
		end

		TabButton.MouseEnter:Connect(function()
			if ActiveTabIdx ~= TabIdx then
				TweenService:Create(Tab, TweenInfo.new(0.14), { BackgroundTransparency = 0.55 }):Play()
			end
		end)
		TabButton.MouseLeave:Connect(function()
			if ActiveTabIdx ~= TabIdx then
				TweenService:Create(Tab, TweenInfo.new(0.14), { BackgroundTransparency = 1 }):Play()
			end
		end)
		TabButton.Activated:Connect(function()
			RippleClick(Tab, Player:GetMouse().X, Player:GetMouse().Y)
			SelectTab()
		end)

		local Sections, CountSection = {}, 0

		function Sections:AddSection(SectionTitle, OpenSection)
			SectionTitle = SectionTitle or "Section"
			OpenSection = OpenSection or false
			local SearchSubtitle = _Name .. " • " .. SectionTitle

			local Section = Custom:Create("Frame", {
				Name = "Section",
				BackgroundColor3 = M3:Color("SurfaceContainerLow"),
				BorderSizePixel = 0,
				ClipsDescendants = true,
				LayoutOrder = CountSection,
				Size = UDim2.new(1, 0, 0, 38),
				ZIndex = 4,
			}, ScrolLayers)
			M3:Bind(Section, "BackgroundColor3", "SurfaceContainerLow")
			Custom:Create("UICorner", { CornerRadius = UDim.new(0, 14) }, Section)
			local SecStroke = Custom:Create("UIStroke", {
				Color = M3:Color("OutlineVariant"),
				Thickness = 1,
			}, Section)
			M3:Bind(SecStroke, "Color", "OutlineVariant")

			local SectionHeader = Custom:Create("Frame", {
				Name = "SectionReal",
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 0, 38),
				ZIndex = 5,
			}, Section)

			local SectionButton = Custom:Create("TextButton", {
				Name = "SectionButton",
				Text = "",
				AutoButtonColor = false,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 1, 0),
				ZIndex = 6,
			}, SectionHeader)

			local SectionTitleLbl = Custom:Create("TextLabel", {
				Name = "SectionTitle",
				Font = Enum.Font.GothamBold,
				Text = SectionTitle,
				TextColor3 = M3:Color("OnSurface"),
				TextSize = 13,
				TextXAlignment = Enum.TextXAlignment.Left,
				BackgroundTransparency = 1,
				Position = UDim2.new(0, 14, 0, 0),
				Size = UDim2.new(1, -46, 1, 0),
				ZIndex = 5,
			}, SectionHeader)
			M3:Bind(SectionTitleLbl, "TextColor3", "OnSurface")

			local Chevron = Custom:Create("TextLabel", {
				Name = "FeatureImg",
				Font = Enum.Font.GothamBold,
				Text = "›",
				TextColor3 = M3:Color("OnSurfaceVariant"),
				TextSize = 16,
				AnchorPoint = Vector2.new(1, 0.5),
				BackgroundTransparency = 1,
				Position = UDim2.new(1, -12, 0.5, 0),
				Size = UDim2.new(0, 20, 0, 20),
				Rotation = OpenSection and 90 or 0,
				ZIndex = 5,
			}, SectionHeader)
			M3:Bind(Chevron, "TextColor3", "OnSurfaceVariant")

			local SectionDivider = Custom:Create("Frame", {
				Name = "SectionDivider",
				BackgroundColor3 = M3:Color("OutlineVariant"),
				BackgroundTransparency = OpenSection and 0 or 1,
				BorderSizePixel = 0,
				Position = UDim2.new(0, 12, 0, 38),
				Size = UDim2.new(1, -24, 0, 1),
				ZIndex = 5,
			}, Section)
			M3:Bind(SectionDivider, "BackgroundColor3", "OutlineVariant")

			local SectionAdd = Custom:Create("Frame", {
				Name = "SectionAdd",
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Position = UDim2.new(0, 0, 0, 40),
				Size = UDim2.new(1, 0, 0, 0),
				ZIndex = 5,
			}, Section)
			Custom:Create("UIPadding", {
				PaddingLeft = UDim.new(0, 8),
				PaddingRight = UDim.new(0, 8),
				PaddingTop = UDim.new(0, 6),
				PaddingBottom = UDim.new(0, 8),
			}, SectionAdd)
			local SecListLayout = Custom:Create("UIListLayout", {
				Padding = UDim.new(0, 6),
				SortOrder = Enum.SortOrder.LayoutOrder,
			}, SectionAdd)

			local function UpdateSizeSection(instant)
				local contentH = SecListLayout.AbsoluteContentSize.Y + 14
				local targetH = OpenSection and (40 + contentH) or 38
				local ti = TweenInfo.new(instant and 0 or 0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
				SectionAdd.Size = UDim2.new(1, 0, 0, contentH)
				if instant then
					Section.Size = UDim2.new(1, 0, 0, targetH)
					Chevron.Rotation = OpenSection and 90 or 0
					SectionDivider.BackgroundTransparency = OpenSection and 0 or 1
				else
					TweenService:Create(Section, ti, { Size = UDim2.new(1, 0, 0, targetH) }):Play()
					TweenService:Create(Chevron, ti, { Rotation = OpenSection and 90 or 0 }):Play()
					TweenService:Create(SectionDivider, ti, { BackgroundTransparency = OpenSection and 0 or 1 }):Play()
				end
				task.defer(UpdateSizeScroll)
			end

			SecListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
				if OpenSection then UpdateSizeSection(false) end
			end)

			SectionButton.Activated:Connect(function()
				RippleClick(SectionHeader, Player:GetMouse().X, Player:GetMouse().Y)
				OpenSection = not OpenSection
				UpdateSizeSection(false)
			end)

			local function EnsureSectionOpen()
				if not OpenSection then
					OpenSection = true
					UpdateSizeSection(false)
				end
			end

			local function CreateItemCard(name, layoutOrder, height)
				local card = Custom:Create("Frame", {
					Name = name,
					BackgroundColor3 = M3:Color("Surface"),
					BorderSizePixel = 0,
					LayoutOrder = layoutOrder,
					Size = UDim2.new(1, 0, 0, height or 44),
					ZIndex = 5,
				}, SectionAdd)
				M3:Bind(card, "BackgroundColor3", "Surface")
				Custom:Create("UICorner", { CornerRadius = UDim.new(0, 12) }, card)
				local st = Custom:Create("UIStroke", {
					Color = M3:Color("OutlineVariant"),
					Thickness = 1,
					Transparency = 0.35,
				}, card)
				M3:Bind(st, "Color", "OutlineVariant")
				return card, st
			end

			local Item, ItemCount = {}, 0

			function Item:AddParagraph(Cfg)
				local PTitle   = Cfg[1] or Cfg.Title   or ""
				local PContent = Cfg[2] or Cfg.Content or ""
				local SF = {}

				local P = CreateItemCard("Paragraph", ItemCount, 48)
				local PT = Custom:Create("TextLabel", {
					Name = "ParagraphTitle",
					Font = Enum.Font.GothamBold,
					Text = PTitle,
					TextColor3 = M3:Color("OnSurface"),
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 12, 0, 10),
					Size = UDim2.new(1, -24, 0, 16),
					ZIndex = 6,
				}, P)
				M3:Bind(PT, "TextColor3", "OnSurface")

				local PC = Custom:Create("TextLabel", {
					Name = "ParagraphContent",
					Font = Enum.Font.Gotham,
					Text = PContent,
					TextColor3 = M3:Color("OnSurfaceVariant"),
					TextSize = 11,
					TextWrapped = true,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextYAlignment = Enum.TextYAlignment.Top,
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 12, 0, 28),
					Size = UDim2.new(1, -24, 0, 14),
					ZIndex = 6,
				}, P)
				M3:Bind(PC, "TextColor3", "OnSurfaceVariant")

				local function UpdateP()
					local w = math.max(P.AbsoluteSize.X - 24, 180)
					local sz = Custom:MeasureText(PC.Text, 11, Enum.Font.Gotham, w)
					local h = math.max(sz.Y, 14)
					PC.Size = UDim2.new(1, -24, 0, h)
					P.Size = UDim2.new(1, 0, 0, h + 38)
				end
				UpdateP()
				P:GetPropertyChangedSignal("AbsoluteSize"):Connect(UpdateP)
				RegisterSearch(PTitle, P, SearchSubtitle, SelectTab, EnsureSectionOpen, ScrolLayers)

				function SF:Set(NewCfg)
					PT.Text = NewCfg[1] or NewCfg.Title or ""
					PC.Text = NewCfg[2] or NewCfg.Content or ""
					UpdateP()
				end
				ItemCount += 1
				return SF
			end

			function Item:AddSeperator(Cfg)
				local STitle = Cfg[1] or Cfg.Title or ""
				local SF = {}
				local S = Custom:Create("Frame", {
					Name = "Seperator",
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					LayoutOrder = ItemCount,
					Size = UDim2.new(1, 0, 0, 24),
					ZIndex = 5,
				}, SectionAdd)
				local SL = Custom:Create("TextLabel", {
					Name = "SeperatorTitle",
					Font = Enum.Font.GothamBold,
					Text = STitle,
					TextColor3 = M3:Color("Primary"),
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 4, 0, 0),
					Size = UDim2.new(1, -8, 1, 0),
					ZIndex = 6,
				}, S)
				M3:Bind(SL, "TextColor3", "Primary")

				function SF:Set(NewCfg)
					SL.Text = NewCfg[1] or NewCfg.Title or ""
				end
				ItemCount += 1
				return SF
			end

			function Item:AddLine()
				local Wrap = Custom:Create("Frame", {
					Name = "Line",
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					LayoutOrder = ItemCount,
					Size = UDim2.new(1, 0, 0, 9),
					ZIndex = 5,
				}, SectionAdd)
				local L = Custom:Create("Frame", {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(0.5, 0, 0.5, 0),
					Size = UDim2.new(1, -8, 0, 1),
					BackgroundColor3 = M3:Color("OutlineVariant"),
					BorderSizePixel = 0,
					ZIndex = 5,
				}, Wrap)
				M3:Bind(L, "BackgroundColor3", "OutlineVariant")
				ItemCount += 1
				return {}
			end

			function Item:AddButton(Cfg)
				local BTitle   = Cfg[1] or Cfg.Title    or "Button"
				local BContent = Cfg[2] or Cfg.Content  or ""
				local RawIcon  = Cfg[3] or Cfg.Icon
				local BIcon    = (RawIcon and RawIcon ~= "" and RawIcon ~= "rbxassetid://") and Custom:ResolveIcon(RawIcon) or ""
				local Callback = Cfg[4] or Cfg.Callback or function() end
				local Style    = Cfg.Style or "Default"
				local SF = {}

				local hasDesc = BContent ~= ""
				local isCompactM3 = (Style == "Filled" or Style == "Tonal" or Style == "Elevated" or Style == "Outlined" or Style == "Text") and not hasDesc

				local function GetStyleRoles(p)
					if Style == "Filled" then
						return p.Primary, p.OnPrimary, p.Primary, 1, true
					elseif Style == "Tonal" then
						return p.PrimaryContainer, p.OnPrimaryContainer, p.PrimaryContainer, 1, true
					elseif Style == "Elevated" then
						return p.SurfaceContainerHigh, p.Primary, p.OutlineVariant, 0.25, true
					elseif Style == "Outlined" then
						return p.Surface, p.Primary, p.Outline, 0, true
					elseif Style == "Text" then
						return p.Surface, p.Primary, p.Surface, 1, true
					elseif Style == "Danger" then
						return p.ErrorContainer, p.OnErrorContainer, p.Error, 0.35, false
					else
						return p.Surface, p.OnSurface, p.OutlineVariant, 0.35, false
					end
				end

				local bg, fg, stCol, stTrans, isPill = GetStyleRoles(M3:GetPalette())
				local baseCorner = isCompactM3 and UDim.new(1, 0) or UDim.new(0, 12)

				local B = Custom:Create("Frame", {
					Name = "Button",
					BackgroundColor3 = bg,
					BackgroundTransparency = (Style == "Text") and 1 or 0,
					BorderSizePixel = 0,
					LayoutOrder = ItemCount,
					Size = UDim2.new(1, 0, 0, isCompactM3 and 38 or (hasDesc and 52 or 40)),
					ClipsDescendants = true,
					ZIndex = 5,
				}, SectionAdd)
				local BCorner = Custom:Create("UICorner", { CornerRadius = baseCorner }, B)
				local BStroke = Custom:Create("UIStroke", {
					Color = stCol,
					Thickness = 1,
					Transparency = stTrans,
				}, B)

				local BTitleLbl = Custom:Create("TextLabel", {
					Name = "ButtonTitle",
					Font = Enum.Font.GothamBold,
					Text = BTitle,
					TextColor3 = fg,
					TextSize = 13,
					TextXAlignment = isCompactM3 and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left,
					BackgroundTransparency = 1,
					Position = isCompactM3 and UDim2.new(0, 14, 0, 0) or UDim2.new(0, 12, 0, hasDesc and 9 or 0),
					Size = isCompactM3 and UDim2.new(1, -28, 1, 0) or UDim2.new(1, -56, 0, hasDesc and 16 or 40),
					ZIndex = 6,
				}, B)

				local BC = nil
				if hasDesc then
					BC = Custom:Create("TextLabel", {
						Name = "ButtonContent",
						Font = Enum.Font.Gotham,
						Text = BContent,
						TextColor3 = (Style == "Filled") and M3:Color("OnPrimary") or M3:Color("OnSurfaceVariant"),
						TextTransparency = (Style == "Filled") and 0.15 or 0,
						TextSize = 11,
						TextWrapped = true,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextYAlignment = Enum.TextYAlignment.Top,
						BackgroundTransparency = 1,
						Position = UDim2.new(0, 12, 0, 27),
						Size = UDim2.new(1, -56, 0, 14),
						ZIndex = 6,
					}, B)
					local function UpdateB()
						local w = math.max(B.AbsoluteSize.X - 56, 150)
						local sz = Custom:MeasureText(BC.Text, 11, Enum.Font.Gotham, w)
						local h = math.max(sz.Y, 14)
						BC.Size = UDim2.new(1, -56, 0, h)
						B.Size = UDim2.new(1, 0, 0, h + 36)
					end
					UpdateB()
					B:GetPropertyChangedSignal("AbsoluteSize"):Connect(UpdateB)
				end

				if BIcon ~= "" then
					Custom:Create("ImageLabel", {
						Name = "FeatureImg",
						Image = BIcon,
						AnchorPoint = Vector2.new(1, 0.5),
						Position = UDim2.new(1, -12, 0.5, 0),
						Size = UDim2.new(0, 20, 0, 20),
						BackgroundTransparency = 1,
						ScaleType = Enum.ScaleType.Fit,
						ZIndex = 6,
					}, B)
				elseif not isCompactM3 then
					local Arrow = Custom:Create("TextLabel", {
						Name = "FeatureArrow",
						Font = Enum.Font.GothamBold,
						Text = "›",
						TextColor3 = fg,
						TextTransparency = 0.35,
						TextSize = 18,
						AnchorPoint = Vector2.new(1, 0.5),
						Position = UDim2.new(1, -12, 0.5, -1),
						Size = UDim2.new(0, 18, 0, 20),
						BackgroundTransparency = 1,
						ZIndex = 6,
					}, B)
					M3:OnThemeChange(function(p)
						local _, nfg = GetStyleRoles(p)
						if Arrow and Arrow.Parent then Arrow.TextColor3 = nfg end
					end)
				end

				M3:OnThemeChange(function(p)
					if not (B and B.Parent) then return end
					local nbg, nfg, nst, ntr = GetStyleRoles(p)
					B.BackgroundColor3 = nbg
					BTitleLbl.TextColor3 = nfg
					BStroke.Color = nst
					BStroke.Transparency = ntr
					if BC then
						BC.TextColor3 = (Style == "Filled") and p.OnPrimary or p.OnSurfaceVariant
					end
				end)

				local BB = Custom:Create("TextButton", {
					Name = "ButtonButton",
					Text = "",
					AutoButtonColor = false,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Size = UDim2.new(1, 0, 1, 0),
					ZIndex = 7,
				}, B)

				BB.MouseButton1Down:Connect(function()
					if isCompactM3 then
						TweenService:Create(BCorner, TweenInfo.new(0.12), { CornerRadius = UDim.new(0, 10) }):Play()
					end
				end)
				BB.MouseButton1Up:Connect(function()
					if isCompactM3 then
						TweenService:Create(BCorner, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { CornerRadius = baseCorner }):Play()
					end
				end)
				BB.Activated:Connect(function()
					local rippleCol = (Style == "Filled") and Color3.fromRGB(255, 255, 255) or M3:Color("Primary")
					RippleClick(B, Player:GetMouse().X, Player:GetMouse().Y, rippleCol)
					Callback()
				end)

				RegisterSearch(BTitle, B, SearchSubtitle, SelectTab, EnsureSectionOpen, ScrolLayers)
				ItemCount += 1
				return SF
			end

			function Item:AddToggle(Cfg)
				local TTitle   = Cfg[1] or Cfg.Title    or "Toggle"
				local TContent = Cfg[2] or Cfg.Content  or ""
				local Default  = Cfg[3] or Cfg.Default  or false
				local Callback = Cfg[4] or Cfg.Callback or function() end
				local FT = { Value = Default }
				local hasDesc = TContent ~= ""

				local T = CreateItemCard("Toggle", ItemCount, hasDesc and 52 or 44)
				local TT = Custom:Create("TextLabel", {
					Name = "ToggleTitle",
					Font = Enum.Font.GothamBold,
					Text = TTitle,
					TextColor3 = M3:Color("OnSurface"),
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 12, 0, hasDesc and 9 or 0),
					Size = UDim2.new(1, -72, 0, hasDesc and 16 or 44),
					ZIndex = 6,
				}, T)
				M3:Bind(TT, "TextColor3", "OnSurface")

				if hasDesc then
					local TC = Custom:Create("TextLabel", {
						Name = "ToggleContent",
						Font = Enum.Font.Gotham,
						Text = TContent,
						TextColor3 = M3:Color("OnSurfaceVariant"),
						TextSize = 11,
						TextWrapped = true,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextYAlignment = Enum.TextYAlignment.Top,
						BackgroundTransparency = 1,
						Position = UDim2.new(0, 12, 0, 27),
						Size = UDim2.new(1, -72, 0, 14),
						ZIndex = 6,
					}, T)
					M3:Bind(TC, "TextColor3", "OnSurfaceVariant")
					local function UpdateT()
						local w = math.max(T.AbsoluteSize.X - 72, 140)
						local sz = Custom:MeasureText(TC.Text, 11, Enum.Font.Gotham, w)
						local h = math.max(sz.Y, 14)
						TC.Size = UDim2.new(1, -72, 0, h)
						T.Size = UDim2.new(1, 0, 0, h + 36)
					end
					UpdateT()
					T:GetPropertyChangedSignal("AbsoluteSize"):Connect(UpdateT)
				end

				local Track = Custom:Create("Frame", {
					Name = "FeatureFrame2",
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -12, 0.5, 0),
					Size = UDim2.new(0, 44, 0, 24),
					BackgroundColor3 = M3:Color("SurfaceContainerHighest"),
					BorderSizePixel = 0,
					ClipsDescendants = true,
					ZIndex = 6,
				}, T)
				Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Track)
				local TrackStroke = Custom:Create("UIStroke", {
					Color = M3:Color("Outline"),
					Thickness = 1.4,
				}, Track)

				local Thumb = Custom:Create("Frame", {
					Name = "ToggleCircle",
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(0, 12, 0.5, 0),
					Size = UDim2.new(0, 14, 0, 14),
					BackgroundColor3 = M3:Color("SwitchOffThumb"),
					BorderSizePixel = 0,
					ZIndex = 7,
				}, Track)
				Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Thumb)

				local function ToggleAnim(on, instant)
					local p = M3:GetPalette()
					local ti = TweenInfo.new(instant and 0 or 0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
					local trackCol = on and p.Primary or p.SurfaceContainerHighest
					local strokeCol = on and p.Primary or p.Outline
					local thumbCol = on and p.SwitchOnThumb or p.SwitchOffThumb
					local thumbPos = on and UDim2.new(0, 32, 0.5, 0) or UDim2.new(0, 12, 0.5, 0)
					local thumbSz  = on and UDim2.new(0, 18, 0, 18) or UDim2.new(0, 14, 0, 14)
					if instant then
						Track.BackgroundColor3 = trackCol
						TrackStroke.Color = strokeCol
						Thumb.BackgroundColor3 = thumbCol
						Thumb.Position = thumbPos
						Thumb.Size = thumbSz
					else
						TweenService:Create(Track, ti, { BackgroundColor3 = trackCol }):Play()
						TweenService:Create(TrackStroke, ti, { Color = strokeCol }):Play()
						TweenService:Create(Thumb, ti, {
							BackgroundColor3 = thumbCol,
							Position = thumbPos,
							Size = thumbSz,
						}):Play()
					end
				end

				M3:OnThemeChange(function()
					if Track and Track.Parent then ToggleAnim(FT.Value, true) end
				end)

				local TB = Custom:Create("TextButton", {
					Name = "ToggleButton",
					Text = "",
					AutoButtonColor = false,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Size = UDim2.new(1, 0, 1, 0),
					ZIndex = 8,
				}, T)

				TB.Activated:Connect(function()
					RippleClick(T, Player:GetMouse().X, Player:GetMouse().Y)
					FT.Value = not FT.Value
					FT:Set(FT.Value)
				end)

				function FT:Set(Value)
					FT.Value = Value
					ToggleAnim(Value, false)
					Callback(Value)
				end

				ToggleAnim(FT.Value, true)
				RegisterSearch(TTitle, T, SearchSubtitle, SelectTab, EnsureSectionOpen, ScrolLayers)
				ItemCount += 1
				return FT
			end

			function Item:AddSlider(Cfg)
				local STitle    = Cfg[1] or Cfg.Title     or "Slider"
				local SContent  = Cfg[2] or Cfg.Content   or ""
				local Increment = Cfg[3] or Cfg.Increment or 1
				local MinVal    = Cfg[4] or Cfg.Min       or 0
				local MaxVal    = Cfg[5] or Cfg.Max       or 100
				local Default   = Cfg[6] or Cfg.Default   or 50
				local Callback  = Cfg[7] or Cfg.Callback  or function() end
				local FS = { Value = Default }
				local hasDesc = SContent ~= ""

				local S = CreateItemCard("Slider", ItemCount, hasDesc and 70 or 58)

				local ST = Custom:Create("TextLabel", {
					Name = "SliderTitle",
					Font = Enum.Font.GothamBold,
					Text = STitle,
					TextColor3 = M3:Color("OnSurface"),
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 12, 0, 9),
					Size = UDim2.new(1, -78, 0, 16),
					ZIndex = 6,
				}, S)
				M3:Bind(ST, "TextColor3", "OnSurface")

				if hasDesc then
					local SC = Custom:Create("TextLabel", {
						Name = "SliderContent",
						Font = Enum.Font.Gotham,
						Text = SContent,
						TextColor3 = M3:Color("OnSurfaceVariant"),
						TextSize = 11,
						TextTruncate = Enum.TextTruncate.AtEnd,
						TextXAlignment = Enum.TextXAlignment.Left,
						BackgroundTransparency = 1,
						Position = UDim2.new(0, 12, 0, 26),
						Size = UDim2.new(1, -78, 0, 14),
						ZIndex = 6,
					}, S)
					M3:Bind(SC, "TextColor3", "OnSurfaceVariant")
				end

				local SI = Custom:Create("Frame", {
					Name = "SliderInput",
					AnchorPoint = Vector2.new(1, 0),
					BackgroundColor3 = M3:Color("PrimaryContainer"),
					BorderSizePixel = 0,
					Position = UDim2.new(1, -12, 0, 8),
					Size = UDim2.new(0, 48, 0, 22),
					ZIndex = 6,
				}, S)
				M3:Bind(SI, "BackgroundColor3", "PrimaryContainer")
				Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, SI)

				local TB = Custom:Create("TextBox", {
					Font = Enum.Font.GothamBold,
					Text = tostring(Default),
					TextColor3 = M3:Color("OnPrimaryContainer"),
					TextSize = 11,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Size = UDim2.new(1, -6, 1, 0),
					Position = UDim2.new(0, 3, 0, 0),
					ZIndex = 7,
				}, SI)
				M3:Bind(TB, "TextColor3", "OnPrimaryContainer")

				local TrackHitbox = Custom:Create("Frame", {
					Name = "SliderHitbox",
					BackgroundTransparency = 1,
					AnchorPoint = Vector2.new(0, 1),
					Position = UDim2.new(0, 12, 1, -8),
					Size = UDim2.new(1, -24, 0, 18),
					ZIndex = 6,
				}, S)

				local TrackBg = Custom:Create("Frame", {
					Name = "SliderFrame",
					AnchorPoint = Vector2.new(0, 0.5),
					BackgroundColor3 = M3:Color("SurfaceContainerHighest"),
					BorderSizePixel = 0,
					Position = UDim2.new(0, 0, 0.5, 0),
					Size = UDim2.new(1, 0, 0, 4),
					ZIndex = 6,
				}, TrackHitbox)
				M3:Bind(TrackBg, "BackgroundColor3", "SurfaceContainerHighest")
				Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, TrackBg)

				local ActiveFill = Custom:Create("Frame", {
					Name = "SliderDraggable",
					AnchorPoint = Vector2.new(0, 0.5),
					BackgroundColor3 = M3:Color("Primary"),
					BorderSizePixel = 0,
					Position = UDim2.new(0, 0, 0.5, 0),
					Size = UDim2.new(0.5, 0, 1, 0),
					ZIndex = 7,
				}, TrackBg)
				M3:Bind(ActiveFill, "BackgroundColor3", "Primary")
				Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, ActiveFill)

				local Knob = Custom:Create("Frame", {
					Name = "SliderCircle",
					AnchorPoint = Vector2.new(0.5, 0.5),
					BackgroundColor3 = M3:Color("Primary"),
					BorderSizePixel = 0,
					Position = UDim2.new(1, 0, 0.5, 0),
					Size = UDim2.new(0, 14, 0, 14),
					ZIndex = 8,
				}, ActiveFill)
				M3:Bind(Knob, "BackgroundColor3", "Primary")
				Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Knob)
				local KnobRing = Custom:Create("UIStroke", {
					Color = M3:Color("Surface"),
					Thickness = 2,
				}, Knob)
				M3:Bind(KnobRing, "Color", "Surface")

				local Dragging = false
				local function Round(n, f)
					if f <= 0 then return n end
					return math.floor(n / f + 0.5) * f
				end
				local function FormatValue(v)
					if Increment >= 1 then return tostring(math.floor(v + 0.5)) end
					local incStr = tostring(Increment)
					local dotPos = incStr:find("%.")
					local decimals = dotPos and math.max(#incStr - dotPos, 1) or 1
					return string.format("%." .. decimals .. "f", v)
				end

				function FS:Set(Value, Animate)
					Value = math.clamp(Round(tonumber(Value) or MinVal, Increment), MinVal, MaxVal)
					FS.Value = Value
					local display = FormatValue(Value)
					if TB.Text ~= display then TB.Text = display end
					local ratio = (MaxVal > MinVal) and ((Value - MinVal) / (MaxVal - MinVal)) or 0
					local targetSz = UDim2.fromScale(math.clamp(ratio, 0, 1), 1)
					if Animate then
						TweenService:Create(ActiveFill, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = targetSz }):Play()
					else
						ActiveFill.Size = targetSz
					end
				end

				local function UpdateFromX(x)
					if TrackBg.AbsoluteSize.X <= 0 then return end
					local sc = math.clamp((x - TrackBg.AbsolutePosition.X) / TrackBg.AbsoluteSize.X, 0, 1)
					FS:Set(MinVal + ((MaxVal - MinVal) * sc), false)
				end

				TrackHitbox.InputBegan:Connect(function(i)
					if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
						Dragging = true
						TweenService:Create(Knob, TweenInfo.new(0.12), { Size = UDim2.new(0, 17, 0, 17) }):Play()
						UpdateFromX(i.Position.X)
					end
				end)
				UserInputService.InputEnded:Connect(function(i)
					if Dragging and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
						Dragging = false
						TweenService:Create(Knob, TweenInfo.new(0.12), { Size = UDim2.new(0, 14, 0, 14) }):Play()
						Callback(FS.Value)
					end
				end)
				UserInputService.InputChanged:Connect(function(i)
					if Dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
						UpdateFromX(i.Position.X)
					end
				end)

				TB.FocusLost:Connect(function()
					FS:Set(tonumber(TB.Text) or MinVal, true)
					Callback(FS.Value)
				end)

				FS:Set(tonumber(Default) or MinVal, false)
				RegisterSearch(STitle, S, SearchSubtitle, SelectTab, EnsureSectionOpen, ScrolLayers)
				ItemCount += 1
				return FS
			end

			function Item:AddInput(Cfg)
				local ITitle   = Cfg[1] or Cfg.Title    or "Input"
				local IContent = Cfg[2] or Cfg.Content  or ""
				local Default  = Cfg[3] or Cfg.Default  or ""
				local Callback = Cfg[4] or Cfg.Callback or function() end
				local FI = { Value = Default }
				local hasDesc = IContent ~= ""

				local I = CreateItemCard("Input", ItemCount, hasDesc and 54 or 46)
				local IT = Custom:Create("TextLabel", {
					Name = "InputTitle",
					Font = Enum.Font.GothamBold,
					Text = ITitle,
					TextColor3 = M3:Color("OnSurface"),
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 12, 0, hasDesc and 9 or 0),
					Size = UDim2.new(1, -172, 0, hasDesc and 16 or 46),
					ZIndex = 6,
				}, I)
				M3:Bind(IT, "TextColor3", "OnSurface")

				if hasDesc then
					local IC = Custom:Create("TextLabel", {
						Name = "InputContent",
						Font = Enum.Font.Gotham,
						Text = IContent,
						TextColor3 = M3:Color("OnSurfaceVariant"),
						TextSize = 11,
						TextWrapped = true,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextYAlignment = Enum.TextYAlignment.Top,
						BackgroundTransparency = 1,
						Position = UDim2.new(0, 12, 0, 27),
						Size = UDim2.new(1, -172, 0, 14),
						ZIndex = 6,
					}, I)
					M3:Bind(IC, "TextColor3", "OnSurfaceVariant")
					local function UpdateI()
						local w = math.max(I.AbsoluteSize.X - 172, 100)
						local sz = Custom:MeasureText(IC.Text, 11, Enum.Font.Gotham, w)
						local h = math.max(sz.Y, 14)
						IC.Size = UDim2.new(1, -172, 0, h)
						I.Size = UDim2.new(1, 0, 0, math.max(h + 36, 48))
					end
					UpdateI()
					I:GetPropertyChangedSignal("AbsoluteSize"):Connect(UpdateI)
				end

				local IF2 = Custom:Create("Frame", {
					Name = "InputFrame",
					AnchorPoint = Vector2.new(1, 0.5),
					BackgroundColor3 = M3:Color("SurfaceContainer"),
					BorderSizePixel = 0,
					ClipsDescendants = true,
					Position = UDim2.new(1, -10, 0.5, 0),
					Size = UDim2.new(0, 148, 0, 30),
					ZIndex = 6,
				}, I)
				M3:Bind(IF2, "BackgroundColor3", "SurfaceContainer")
				Custom:Create("UICorner", { CornerRadius = UDim.new(0, 10) }, IF2)
				local IFStroke = Custom:Create("UIStroke", {
					Color = M3:Color("Outline"),
					Thickness = 1,
					Transparency = 0.25,
				}, IF2)
				M3:Bind(IFStroke, "Color", "Outline")

				local ITB = Custom:Create("TextBox", {
					Name = "InputTextBox",
					Font = Enum.Font.GothamMedium,
					PlaceholderColor3 = M3:Color("OnSurfaceVariant"),
					PlaceholderText = "Type here...",
					Text = tostring(Default),
					TextColor3 = M3:Color("OnSurface"),
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					ClearTextOnFocus = false,
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 10, 0, 0),
					Size = UDim2.new(1, -20, 1, 0),
					ZIndex = 7,
				}, IF2)
				M3:Bind(ITB, "TextColor3", "OnSurface")
				M3:Bind(ITB, "PlaceholderColor3", "OnSurfaceVariant")

				ITB.Focused:Connect(function()
					TweenService:Create(IFStroke, TweenInfo.new(0.15), { Color = M3:Color("Primary"), Thickness = 1.6, Transparency = 0 }):Play()
				end)
				ITB.FocusLost:Connect(function()
					TweenService:Create(IFStroke, TweenInfo.new(0.15), { Color = M3:Color("Outline"), Thickness = 1, Transparency = 0.25 }):Play()
					FI:Set(ITB.Text)
				end)

				function FI:Set(Value)
					ITB.Text = tostring(Value or "")
					FI.Value = ITB.Text
					Callback(FI.Value)
				end

				RegisterSearch(ITitle, I, SearchSubtitle, SelectTab, EnsureSectionOpen, ScrolLayers)
				ItemCount += 1
				return FI
			end

			function Item:AddDropdown(Cfg)
				local DTitle   = Cfg[1] or Cfg.Title    or "Dropdown"
				local DContent = Cfg[2] or Cfg.Content  or ""
				local Multi    = Cfg[3] or Cfg.Multi    or false
				local Options  = Cfg[4] or Cfg.Options  or Cfg.List or {}
				local Default  = Cfg[5] or Cfg.Default  or {}
				local Callback = Cfg[6] or Cfg.Callback or function() end
				if type(Default) == "string" then Default = { Default }
				elseif type(Default) ~= "table" then Default = {} end
				if type(Options) ~= "table" then Options = {} end

				local FD = { Value = Default, Options = Options }
				local DropIdx = CountDropdown
				local hasDesc = DContent ~= ""

				local D = CreateItemCard("Dropdown", ItemCount, hasDesc and 54 or 46)
				local DT = Custom:Create("TextLabel", {
					Name = "DropdownTitle",
					Font = Enum.Font.GothamBold,
					Text = DTitle,
					TextColor3 = M3:Color("OnSurface"),
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 12, 0, hasDesc and 9 or 0),
					Size = UDim2.new(1, -158, 0, hasDesc and 16 or 46),
					ZIndex = 6,
				}, D)
				M3:Bind(DT, "TextColor3", "OnSurface")

				if hasDesc then
					local DC = Custom:Create("TextLabel", {
						Name = "DropdownContent",
						Font = Enum.Font.Gotham,
						Text = DContent,
						TextColor3 = M3:Color("OnSurfaceVariant"),
						TextSize = 11,
						TextWrapped = true,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextYAlignment = Enum.TextYAlignment.Top,
						BackgroundTransparency = 1,
						Position = UDim2.new(0, 12, 0, 27),
						Size = UDim2.new(1, -158, 0, 14),
						ZIndex = 6,
					}, D)
					M3:Bind(DC, "TextColor3", "OnSurfaceVariant")
					local function UpdateD()
						local w = math.max(D.AbsoluteSize.X - 158, 100)
						local sz = Custom:MeasureText(DC.Text, 11, Enum.Font.Gotham, w)
						local h = math.max(sz.Y, 14)
						DC.Size = UDim2.new(1, -158, 0, h)
						D.Size = UDim2.new(1, 0, 0, math.max(h + 36, 48))
					end
					UpdateD()
					D:GetPropertyChangedSignal("AbsoluteSize"):Connect(UpdateD)
				end

				local SOF = Custom:Create("Frame", {
					Name = "SelectOptionsFrame",
					AnchorPoint = Vector2.new(1, 0.5),
					BackgroundColor3 = M3:Color("SurfaceContainer"),
					BorderSizePixel = 0,
					Position = UDim2.new(1, -10, 0.5, 0),
					Size = UDim2.new(0, 134, 0, 28),
					LayoutOrder = DropIdx,
					ZIndex = 6,
				}, D)
				M3:Bind(SOF, "BackgroundColor3", "SurfaceContainer")
				Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, SOF)
				local SOFStroke = Custom:Create("UIStroke", {
					Color = M3:Color("Outline"),
					Thickness = 1,
					Transparency = 0.25,
				}, SOF)
				M3:Bind(SOFStroke, "Color", "Outline")

				local OS = Custom:Create("TextLabel", {
					Name = "OptionSelecting",
					Font = Enum.Font.GothamMedium,
					Text = "Select...",
					TextColor3 = M3:Color("OnSurface"),
					TextSize = 11,
					TextTruncate = Enum.TextTruncate.AtEnd,
					TextXAlignment = Enum.TextXAlignment.Left,
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 12, 0, 0),
					Size = UDim2.new(1, -30, 1, 0),
					ZIndex = 7,
				}, SOF)
				M3:Bind(OS, "TextColor3", "OnSurface")

				local Caret = Custom:Create("TextLabel", {
					Font = Enum.Font.GothamBold,
					Text = "›",
					TextColor3 = M3:Color("OnSurfaceVariant"),
					TextSize = 14,
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -8, 0.5, 0),
					Size = UDim2.new(0, 14, 0, 14),
					BackgroundTransparency = 1,
					Rotation = 90,
					ZIndex = 7,
				}, SOF)
				M3:Bind(Caret, "TextColor3", "OnSurfaceVariant")

				local DB = Custom:Create("TextButton", {
					Name = "ToggleButton",
					Text = "",
					AutoButtonColor = false,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Size = UDim2.new(1, 0, 1, 0),
					ZIndex = 8,
				}, D)

				local SheetPage = Custom:Create("Frame", {
					Name = "ScrollSelectPage",
					BackgroundTransparency = 1,
					LayoutOrder = DropIdx,
					Size = UDim2.new(1, 0, 1, 0),
					ZIndex = 42,
				}, DropdownFolder)

				local SheetTitle = Custom:Create("TextLabel", {
					Font = Enum.Font.GothamBold,
					Text = DTitle,
					TextColor3 = M3:Color("OnSurface"),
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 2, 0, 0),
					Size = UDim2.new(1, -24, 0, 22),
					ZIndex = 43,
				}, SheetPage)
				M3:Bind(SheetTitle, "TextColor3", "OnSurface")

				local SheetClose = Custom:Create("TextButton", {
					Font = Enum.Font.GothamBold,
					Text = "×",
					TextColor3 = M3:Color("OnSurfaceVariant"),
					TextSize = 16,
					AutoButtonColor = false,
					BackgroundTransparency = 1,
					AnchorPoint = Vector2.new(1, 0),
					Position = UDim2.new(1, 0, 0, 0),
					Size = UDim2.new(0, 22, 0, 22),
					ZIndex = 43,
				}, SheetPage)
				M3:Bind(SheetClose, "TextColor3", "OnSurfaceVariant")
				SheetClose.Activated:Connect(CloseDropdownSheet)

				local SBWrap = Custom:Create("Frame", {
					BackgroundColor3 = M3:Color("SurfaceContainer"),
					BorderSizePixel = 0,
					Position = UDim2.new(0, 0, 0, 28),
					Size = UDim2.new(1, 0, 0, 28),
					ZIndex = 43,
				}, SheetPage)
				M3:Bind(SBWrap, "BackgroundColor3", "SurfaceContainer")
				Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, SBWrap)

				local SB = Custom:Create("TextBox", {
					Name = "SearchBar",
					Font = Enum.Font.GothamMedium,
					PlaceholderText = "Search options...",
					PlaceholderColor3 = M3:Color("OnSurfaceVariant"),
					Text = "",
					TextColor3 = M3:Color("OnSurface"),
					TextSize = 11,
					TextXAlignment = Enum.TextXAlignment.Left,
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 12, 0, 0),
					Size = UDim2.new(1, -24, 1, 0),
					ZIndex = 44,
				}, SBWrap)
				M3:Bind(SB, "TextColor3", "OnSurface")
				M3:Bind(SB, "PlaceholderColor3", "OnSurfaceVariant")

				local SS = Custom:Create("ScrollingFrame", {
					Name = "ScrollSelect",
					CanvasSize = UDim2.new(0, 0, 0, 0),
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					ScrollBarThickness = 2,
					ScrollBarImageColor3 = M3:Color("Outline"),
					Active = true,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Position = UDim2.new(0, 0, 0, 62),
					Size = UDim2.new(1, 0, 1, -62),
					ZIndex = 43,
				}, SheetPage)
				M3:Bind(SS, "ScrollBarImageColor3", "Outline")
				Custom:Create("UIListLayout", {
					Padding = UDim.new(0, 4),
					SortOrder = Enum.SortOrder.LayoutOrder,
				}, SS)

				DB.Activated:Connect(function()
					RippleClick(D, Player:GetMouse().X, Player:GetMouse().Y)
					if not MoreBlur.Visible then
						MoreBlur.Visible = true
						DropPageLayout:JumpToIndex(DropIdx)
						local ti = TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
						TweenService:Create(MoreBlur, ti, { BackgroundTransparency = 0.48 }):Play()
						TweenService:Create(DropdownSelect, ti, { Position = UDim2.new(1, -12, 0.5, 0) }):Play()
					end
				end)

				SB:GetPropertyChangedSignal("Text"):Connect(function()
					local q = string.lower(SB.Text)
					for _, v in pairs(SS:GetChildren()) do
						if v:IsA("Frame") and v.Name == "Option" then
							local ot = v:FindFirstChild("OptionText")
							if ot then
								v.Visible = (q == "") or (string.find(string.lower(ot.Text), q, 1, true) ~= nil)
							end
						end
					end
				end)

				local DropCount = 0
				local OptionRefs = {}

				local function StyleOptionRow(row, selected)
					local p = M3:GetPalette()
					row.Frame.BackgroundColor3 = p.SecondaryContainer
					row.Frame.BackgroundTransparency = selected and 0 or 1
					row.Label.TextColor3 = selected and p.OnSecondaryContainer or p.OnSurface
					row.RadioStroke.Color = selected and p.Primary or p.Outline
					row.RadioDot.Visible = selected
					row.RadioDot.BackgroundColor3 = p.Primary
				end

				M3:OnThemeChange(function()
					for _, row in ipairs(OptionRefs) do
						if row.Frame and row.Frame.Parent then
							local sel = table.find(FD.Value, row.Name) ~= nil
							StyleOptionRow(row, sel)
						end
					end
				end)

				function FD:Clear()
					for _, f in pairs(SS:GetChildren()) do
						if f.Name == "Option" then f:Destroy() end
					end
					OptionRefs = {}
					FD.Value = {}
					FD.Options = {}
					OS.Text = "Select..."
					DropCount = 0
				end

				function FD:Set(Value, SkipCallback)
					Value = Value or FD.Value
					if type(Value) == "string" then Value = { Value }
					elseif type(Value) ~= "table" then Value = {} end
					FD.Value = Value

					for _, row in ipairs(OptionRefs) do
						if row.Frame and row.Frame.Parent then
							local found = table.find(FD.Value, row.Name) ~= nil
							StyleOptionRow(row, found)
						end
					end
					local dv = table.concat(FD.Value, ", ")
					OS.Text = dv ~= "" and dv or "Select..."
					if not SkipCallback then Callback(FD.Value) end
				end

				function FD:AddOption(OptionName)
					OptionName = tostring(OptionName or "Option")
					local O = Custom:Create("Frame", {
						Name = "Option",
						BackgroundColor3 = M3:Color("SecondaryContainer"),
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						LayoutOrder = DropCount,
						Size = UDim2.new(1, 0, 0, 32),
						ClipsDescendants = true,
						ZIndex = 44,
					}, SS)
					Custom:Create("UICorner", { CornerRadius = UDim.new(0, 10) }, O)

					local RadioOuter = Custom:Create("Frame", {
						AnchorPoint = Vector2.new(0, 0.5),
						Position = UDim2.new(0, 10, 0.5, 0),
						Size = UDim2.new(0, 14, 0, 14),
						BackgroundTransparency = 1,
						ZIndex = 45,
					}, O)
					Custom:Create("UICorner", { CornerRadius = Multi and UDim.new(0, 4) or UDim.new(1, 0) }, RadioOuter)
					local RadioStroke = Custom:Create("UIStroke", {
						Color = M3:Color("Outline"),
						Thickness = 1.5,
					}, RadioOuter)

					local RadioDot = Custom:Create("Frame", {
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.new(0.5, 0, 0.5, 0),
						Size = UDim2.new(0, 8, 0, 8),
						BackgroundColor3 = M3:Color("Primary"),
						BorderSizePixel = 0,
						Visible = false,
						ZIndex = 46,
					}, RadioOuter)
					Custom:Create("UICorner", { CornerRadius = Multi and UDim.new(0, 2) or UDim.new(1, 0) }, RadioDot)

					local OLabel = Custom:Create("TextLabel", {
						Name = "OptionText",
						Font = Enum.Font.GothamMedium,
						Text = OptionName,
						TextColor3 = M3:Color("OnSurface"),
						TextSize = 12,
						TextTruncate = Enum.TextTruncate.AtEnd,
						TextXAlignment = Enum.TextXAlignment.Left,
						BackgroundTransparency = 1,
						Position = UDim2.new(0, 32, 0, 0),
						Size = UDim2.new(1, -40, 1, 0),
						ZIndex = 45,
					}, O)

					local OB = Custom:Create("TextButton", {
						Name = "OptionButton",
						Text = "",
						AutoButtonColor = false,
						BackgroundTransparency = 1,
						Size = UDim2.new(1, 0, 1, 0),
						ZIndex = 46,
					}, O)

					local rowRef = {
						Name = OptionName,
						Frame = O,
						Label = OLabel,
						RadioStroke = RadioStroke,
						RadioDot = RadioDot,
					}
					table.insert(OptionRefs, rowRef)

					OB.Activated:Connect(function()
						RippleClick(O, Player:GetMouse().X, Player:GetMouse().Y)
						local currentlySelected = table.find(FD.Value, OptionName) ~= nil
						if Multi then
							if currentlySelected then
								for i, v in ipairs(FD.Value) do
									if v == OptionName then table.remove(FD.Value, i); break end
								end
							else
								table.insert(FD.Value, OptionName)
							end
						else
							FD.Value = currentlySelected and {} or { OptionName }
						end
						FD:Set(FD.Value)
					end)

					DropCount += 1
				end

				function FD:Refresh(List, Sel, SkipCallback)
					List = type(List) == "table" and List or {}
					Sel = Sel or {}
					FD:Clear()
					for _, v in ipairs(List) do FD:AddOption(v) end
					FD.Options = List
					FD:Set(Sel, SkipCallback)
				end

				FD:Refresh(FD.Options, FD.Value, true)
				RegisterSearch(DTitle, D, SearchSubtitle, SelectTab, EnsureSectionOpen, ScrolLayers)
				ItemCount += 1
				CountDropdown += 1
				return FD
			end

			function Item:AddColorPicker(Cfg)
				local CTitle   = Cfg[1] or Cfg.Title    or "Color"
				local Default  = Cfg[2] or Cfg.Default  or M3:Color("Primary")
				local Callback = Cfg[3] or Cfg.Callback or function() end
				local FCP = { Value = Default }

				local COLLAPSED_H = 44
				local EXPANDED_H = 98
				local Expanded = false

				local CP = CreateItemCard("ColorPicker", ItemCount, COLLAPSED_H)
				CP.ClipsDescendants = true

				local CPT = Custom:Create("TextLabel", {
					Name = "CPTitle",
					Font = Enum.Font.GothamBold,
					Text = CTitle,
					TextColor3 = M3:Color("OnSurface"),
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 12, 0, 0),
					Size = UDim2.new(1, -60, 0, COLLAPSED_H),
					ZIndex = 6,
				}, CP)
				M3:Bind(CPT, "TextColor3", "OnSurface")

				local Preview = Custom:Create("Frame", {
					Name = "ColorPreview",
					AnchorPoint = Vector2.new(1, 0.5),
					BackgroundColor3 = Default,
					BorderSizePixel = 0,
					Position = UDim2.new(1, -12, 0, COLLAPSED_H * 0.5),
					Size = UDim2.new(0, 24, 0, 24),
					ZIndex = 6,
				}, CP)
				Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Preview)
				local PrevStroke = Custom:Create("UIStroke", {
					Color = M3:Color("Outline"),
					Thickness = 1.4,
				}, Preview)
				M3:Bind(PrevStroke, "Color", "Outline")

				local SliderH = Custom:Create("Frame", {
					Name = "CPSliders",
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 0, 0, COLLAPSED_H),
					Size = UDim2.new(1, 0, 0, EXPANDED_H),
					ZIndex = 6,
				}, CP)

				local function MakeHSVSlider(label, posY, defaultVal, fillColor)
					local lbl = Custom:Create("TextLabel", {
						Font = Enum.Font.GothamBold,
						Text = label,
						TextColor3 = M3:Color("OnSurfaceVariant"),
						TextSize = 10,
						BackgroundTransparency = 1,
						Position = UDim2.new(0, 12, 0, posY - 4),
						Size = UDim2.new(0, 14, 0, 14),
						ZIndex = 7,
					}, SliderH)
					M3:Bind(lbl, "TextColor3", "OnSurfaceVariant")

					local Track = Custom:Create("Frame", {
						Name = label .. "Track",
						BackgroundColor3 = M3:Color("SurfaceContainerHighest"),
						BorderSizePixel = 0,
						Position = UDim2.new(0, 30, 0, posY),
						Size = UDim2.new(1, -44, 0, 6),
						ZIndex = 7,
					}, SliderH)
					M3:Bind(Track, "BackgroundColor3", "SurfaceContainerHighest")
					Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Track)

					local Fill = Custom:Create("Frame", {
						Name = label .. "Fill",
						BackgroundColor3 = fillColor,
						BorderSizePixel = 0,
						Size = UDim2.new(defaultVal, 0, 1, 0),
						ZIndex = 8,
					}, Track)
					Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Fill)

					local Knob = Custom:Create("Frame", {
						Name = label .. "Knob",
						AnchorPoint = Vector2.new(0.5, 0.5),
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						BorderSizePixel = 0,
						Position = UDim2.new(defaultVal, 0, 0.5, 0),
						Size = UDim2.new(0, 12, 0, 12),
						ZIndex = 9,
					}, Track)
					Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Knob)
					Custom:Create("UIStroke", { Color = M3:Color("Outline"), Thickness = 1 }, Knob)
					return { Track = Track, Fill = Fill, Knob = Knob, Value = defaultVal }
				end

				local h0, s0, v0 = Color3.toHSV(Default)
				local SH = MakeHSVSlider("H", 16, h0, Color3.fromHSV(h0, 1, 1))
				local SS2 = MakeHSVSlider("S", 44, s0, M3:Color("Primary"))
				local SV2 = MakeHSVSlider("V", 72, v0, M3:Color("OnSurface"))

				local function UpdateColor(skipCb)
					local c = Color3.fromHSV(SH.Value, SS2.Value, SV2.Value)
					FCP.Value = c
					Preview.BackgroundColor3 = c
					SH.Fill.BackgroundColor3 = Color3.fromHSV(SH.Value, 1, 1)
					if not skipCb then Callback(c) end
				end

				local function BindSlider(sData)
					local dragging = false
					local function SetFromX(x)
						if sData.Track.AbsoluteSize.X <= 0 then return end
						local sc = math.clamp((x - sData.Track.AbsolutePosition.X) / sData.Track.AbsoluteSize.X, 0, 1)
						sData.Value = sc
						sData.Fill.Size = UDim2.new(sc, 0, 1, 0)
						sData.Knob.Position = UDim2.new(sc, 0, 0.5, 0)
						UpdateColor(false)
					end
					sData.Track.InputBegan:Connect(function(i)
						if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
							dragging = true
							SetFromX(i.Position.X)
						end
					end)
					UserInputService.InputEnded:Connect(function(i)
						if dragging and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
							dragging = false
						end
					end)
					UserInputService.InputChanged:Connect(function(i)
						if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
							SetFromX(i.Position.X)
						end
					end)
				end

				BindSlider(SH)
				BindSlider(SS2)
				BindSlider(SV2)

				local CPBtn = Custom:Create("TextButton", {
					Name = "CPBtn",
					Text = "",
					AutoButtonColor = false,
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, COLLAPSED_H),
					ZIndex = 7,
				}, CP)

				CPBtn.Activated:Connect(function()
					RippleClick(CP, Player:GetMouse().X, Player:GetMouse().Y)
					Expanded = not Expanded
					local targetH = Expanded and (COLLAPSED_H + EXPANDED_H) or COLLAPSED_H
					TweenService:Create(CP, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
						Size = UDim2.new(1, 0, 0, targetH),
					}):Play()
				end)

				function FCP:Set(NewColor)
					FCP.Value = NewColor
					Preview.BackgroundColor3 = NewColor
					local nh, ns, nv = Color3.toHSV(NewColor)
					SH.Value = nh; SS2.Value = ns; SV2.Value = nv
					SH.Fill.Size = UDim2.new(nh, 0, 1, 0); SH.Knob.Position = UDim2.new(nh, 0, 0.5, 0)
					SS2.Fill.Size = UDim2.new(ns, 0, 1, 0); SS2.Knob.Position = UDim2.new(ns, 0, 0.5, 0)
					SV2.Fill.Size = UDim2.new(nv, 0, 1, 0); SV2.Knob.Position = UDim2.new(nv, 0, 0.5, 0)
					Callback(NewColor)
				end

				UpdateColor(true)
				RegisterSearch(CTitle, CP, SearchSubtitle, SelectTab, EnsureSectionOpen, ScrolLayers)
				ItemCount += 1
				return FCP
			end

			function Item:AddKeybind(Cfg)
				local KTitle   = Cfg[1] or Cfg.Title    or "Keybind"
				local KContent = Cfg[2] or Cfg.Content  or ""
				local Default  = Cfg[3] or Cfg.Default  or Enum.KeyCode.Unknown
				local Callback = Cfg[4] or Cfg.Callback or function() end
				local FK = { Value = Default }
				local hasDesc = KContent ~= ""

				local K = CreateItemCard("Keybind", ItemCount, hasDesc and 52 or 44)
				local KT = Custom:Create("TextLabel", {
					Name = "KeybindTitle",
					Font = Enum.Font.GothamBold,
					Text = KTitle,
					TextColor3 = M3:Color("OnSurface"),
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 12, 0, hasDesc and 9 or 0),
					Size = UDim2.new(1, -104, 0, hasDesc and 16 or 44),
					ZIndex = 6,
				}, K)
				M3:Bind(KT, "TextColor3", "OnSurface")

				if hasDesc then
					local KC = Custom:Create("TextLabel", {
						Name = "KeybindContent",
						Font = Enum.Font.Gotham,
						Text = KContent,
						TextColor3 = M3:Color("OnSurfaceVariant"),
						TextSize = 11,
						TextTruncate = Enum.TextTruncate.AtEnd,
						TextXAlignment = Enum.TextXAlignment.Left,
						BackgroundTransparency = 1,
						Position = UDim2.new(0, 12, 0, 27),
						Size = UDim2.new(1, -104, 0, 14),
						ZIndex = 6,
					}, K)
					M3:Bind(KC, "TextColor3", "OnSurfaceVariant")
				end

				local KB = Custom:Create("TextButton", {
					Name = "KeybindButton",
					Font = Enum.Font.GothamBold,
					Text = (Default and Default ~= Enum.KeyCode.Unknown) and Default.Name or "None",
					TextColor3 = M3:Color("OnPrimaryContainer"),
					TextSize = 11,
					AutoButtonColor = false,
					AnchorPoint = Vector2.new(1, 0.5),
					BackgroundColor3 = M3:Color("PrimaryContainer"),
					BorderSizePixel = 0,
					Position = UDim2.new(1, -10, 0.5, 0),
					Size = UDim2.new(0, 78, 0, 26),
					ZIndex = 7,
				}, K)
				M3:Bind(KB, "BackgroundColor3", "PrimaryContainer")
				M3:Bind(KB, "TextColor3", "OnPrimaryContainer")
				Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, KB)
				local KBStroke = Custom:Create("UIStroke", {
					Color = M3:Color("Primary"),
					Thickness = 1,
					Transparency = 0.65,
				}, KB)
				M3:Bind(KBStroke, "Color", "Primary")

				local Listening = false
				function FK:Set(NewKey)
					FK.Value = NewKey
					KB.Text = (NewKey and NewKey ~= Enum.KeyCode.Unknown) and NewKey.Name or "None"
				end

				KB.Activated:Connect(function()
					RippleClick(KB, Player:GetMouse().X, Player:GetMouse().Y)
					Listening = true
					KB.Text = "Press key..."
					TweenService:Create(KBStroke, TweenInfo.new(0.15), { Transparency = 0 }):Play()
				end)

				UserInputService.InputBegan:Connect(function(Input, GP)
					if Listening then
						if Input.UserInputType == Enum.UserInputType.Keyboard then
							Listening = false
							TweenService:Create(KBStroke, TweenInfo.new(0.15), { Transparency = 0.65 }):Play()
							FK:Set(Input.KeyCode)
						end
					elseif not GP and Input.UserInputType == Enum.UserInputType.Keyboard then
						if FK.Value and FK.Value ~= Enum.KeyCode.Unknown and Input.KeyCode == FK.Value then
							Callback(FK.Value)
						end
					end
				end)

				FK:Set(Default)
				RegisterSearch(KTitle, K, SearchSubtitle, SelectTab, EnsureSectionOpen, ScrolLayers)
				ItemCount += 1
				return FK
			end

			function Item:AddSocial(Cfg)
				local PlatformIcon = Cfg[1] or Cfg.Icon  or ""
				local STitle       = Cfg[2] or Cfg.Title or "Social"
				local Code         = Cfg[3] or Cfg.Code  or ""
				local FS = {}

				local S = CreateItemCard("Social", ItemCount, 44)
				local iconGap = 0
				if PlatformIcon ~= "" then
					iconGap = 28
					Custom:Create("ImageLabel", {
						Name = "PlatformIcon",
						Image = PlatformIcon,
						BackgroundTransparency = 1,
						AnchorPoint = Vector2.new(0, 0.5),
						Position = UDim2.new(0, 12, 0.5, 0),
						Size = UDim2.new(0, 20, 0, 20),
						ScaleType = Enum.ScaleType.Fit,
						ZIndex = 6,
					}, S)
				end

				local ST = Custom:Create("TextLabel", {
					Name = "SocialTitle",
					Font = Enum.Font.GothamBold,
					Text = STitle,
					TextColor3 = M3:Color("OnSurface"),
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					BackgroundTransparency = 1,
					AnchorPoint = Vector2.new(0, 0.5),
					Position = UDim2.new(0, 12 + iconGap, 0.5, 0),
					Size = UDim2.new(1, -(110 + iconGap), 0, 18),
					ZIndex = 6,
				}, S)
				M3:Bind(ST, "TextColor3", "OnSurface")

				local CB2 = Custom:Create("TextButton", {
					Name = "CopyButton",
					Font = Enum.Font.GothamBold,
					Text = "Copy",
					TextColor3 = M3:Color("OnPrimaryContainer"),
					TextSize = 11,
					AutoButtonColor = false,
					BackgroundColor3 = M3:Color("PrimaryContainer"),
					BorderSizePixel = 0,
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -10, 0.5, 0),
					Size = UDim2.new(0, 82, 0, 28),
					ZIndex = 7,
				}, S)
				M3:Bind(CB2, "BackgroundColor3", "PrimaryContainer")
				M3:Bind(CB2, "TextColor3", "OnPrimaryContainer")
				Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, CB2)

				local CG = 0
				CB2.Activated:Connect(function()
					RippleClick(CB2, Player:GetMouse().X, Player:GetMouse().Y)
					pcall(function() if setclipboard then setclipboard(Code) end end)
					CG += 1
					local TG = CG
					CB2.Text = "Copied ✓"
					task.delay(2.2, function()
						if TG == CG and CB2 and CB2.Parent then
							CB2.Text = "Copy"
						end
					end)
				end)

				function FS:SetCode(c) Code = c end
				RegisterSearch(STitle, S, SearchSubtitle, SelectTab, EnsureSectionOpen, ScrolLayers)
				ItemCount += 1
				return FS
			end

			function Item:AddReadMe(Cfg)
				local RTitle   = Cfg[1] or Cfg.Title   or "README"
				local RContent = Cfg[2] or Cfg.Content or ""
				local Style    = Cfg[3] or Cfg.Style   or "Accordion"
				local RF = {}

				if Style == "Badge" then
					local Badge = Custom:Create("Frame", {
						Name = "ReadMeBadge",
						BackgroundColor3 = M3:Color("PrimaryContainer"),
						BorderSizePixel = 0,
						LayoutOrder = ItemCount,
						Size = UDim2.new(1, 0, 0, 30),
						ZIndex = 5,
					}, SectionAdd)
					M3:Bind(Badge, "BackgroundColor3", "PrimaryContainer")
					Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, Badge)

					local BI = Custom:Create("Frame", {
						AnchorPoint = Vector2.new(0, 0.5),
						BackgroundColor3 = M3:Color("Primary"),
						BorderSizePixel = 0,
						Position = UDim2.new(0, 12, 0.5, 0),
						Size = UDim2.new(0, 6, 0, 6),
						ZIndex = 6,
					}, Badge)
					M3:Bind(BI, "BackgroundColor3", "Primary")
					Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, BI)

					local BL = Custom:Create("TextLabel", {
						Font = Enum.Font.GothamBold,
						Text = RTitle .. (RContent ~= "" and ("  •  " .. RContent) or ""),
						TextColor3 = M3:Color("OnPrimaryContainer"),
						TextSize = 11,
						TextXAlignment = Enum.TextXAlignment.Left,
						BackgroundTransparency = 1,
						Position = UDim2.new(0, 24, 0, 0),
						Size = UDim2.new(1, -34, 1, 0),
						ZIndex = 6,
					}, Badge)
					M3:Bind(BL, "TextColor3", "OnPrimaryContainer")

					function RF:Set(nc) RContent = nc; BL.Text = RTitle .. (nc ~= "" and ("  •  " .. nc) or "") end
					function RF:SetTitle(nt) RTitle = nt; BL.Text = nt .. (RContent ~= "" and ("  •  " .. RContent) or "") end
					RegisterSearch(RTitle, Badge, SearchSubtitle, SelectTab, EnsureSectionOpen, ScrolLayers)
					ItemCount += 1
					return RF
				end

				local IsAcc = (Style ~= "Plain")
				local Expanded = IsAcc and (Cfg.Open or false) or true
				local HeaderH = 36

				local RM = CreateItemCard("ReadMe", ItemCount, HeaderH)
				RM.ClipsDescendants = true

				local HB = Custom:Create("TextButton", {
					Name = "HeaderButton",
					Text = "",
					AutoButtonColor = false,
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, HeaderH),
					Visible = IsAcc,
					ZIndex = 7,
				}, RM)

				local RMT = Custom:Create("TextLabel", {
					Font = Enum.Font.GothamBold,
					Text = RTitle,
					TextColor3 = M3:Color("Primary"),
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 12, 0, 0),
					Size = UDim2.new(1, -40, 0, HeaderH),
					ZIndex = 6,
				}, RM)
				M3:Bind(RMT, "TextColor3", "Primary")

				local Chev = nil
				if IsAcc then
					Chev = Custom:Create("TextLabel", {
						Name = "Chevron",
						Font = Enum.Font.GothamBold,
						Text = "›",
						TextColor3 = M3:Color("Primary"),
						TextSize = 16,
						AnchorPoint = Vector2.new(1, 0.5),
						BackgroundTransparency = 1,
						Position = UDim2.new(1, -12, 0, HeaderH * 0.5),
						Rotation = Expanded and 90 or 0,
						Size = UDim2.new(0, 16, 0, 16),
						ZIndex = 6,
					}, RM)
					M3:Bind(Chev, "TextColor3", "Primary")
				end

				local RMC = Custom:Create("TextLabel", {
					Font = Enum.Font.Gotham,
					Text = RContent,
					TextColor3 = M3:Color("OnSurfaceVariant"),
					TextSize = 11,
					TextWrapped = true,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextYAlignment = Enum.TextYAlignment.Top,
					BackgroundTransparency = 1,
					Position = UDim2.new(0, 12, 0, HeaderH),
					Size = UDim2.new(1, -24, 0, 14),
					ZIndex = 6,
				}, RM)
				M3:Bind(RMC, "TextColor3", "OnSurfaceVariant")

				local function UpdateRM(animate)
					local w = math.max(RM.AbsoluteSize.X - 24, 180)
					local sz = Custom:MeasureText(RMC.Text, 11, Enum.Font.Gotham, w)
					local contentH = math.max(sz.Y, 14)
					RMC.Size = UDim2.new(1, -24, 0, contentH)
					local targetH = Expanded and (HeaderH + contentH + 12) or HeaderH
					if animate then
						TweenService:Create(RM, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
							Size = UDim2.new(1, 0, 0, targetH),
						}):Play()
					else
						RM.Size = UDim2.new(1, 0, 0, targetH)
					end
				end

				UpdateRM(false)
				RM:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
					local w = math.max(RM.AbsoluteSize.X - 24, 180)
					local sz = Custom:MeasureText(RMC.Text, 11, Enum.Font.Gotham, w)
					RMC.Size = UDim2.new(1, -24, 0, math.max(sz.Y, 14))
				end)

				if IsAcc then
					HB.Activated:Connect(function()
						RippleClick(RM, Player:GetMouse().X, Player:GetMouse().Y)
						Expanded = not Expanded
						if Chev then
							TweenService:Create(Chev, TweenInfo.new(0.2), { Rotation = Expanded and 90 or 0 }):Play()
						end
						UpdateRM(true)
					end)
				end

				function RF:Set(nc) RContent = nc; RMC.Text = nc; UpdateRM(false) end
				function RF:SetTitle(nt) RTitle = nt; RMT.Text = nt end
				function RF:SetOpen(io)
					if IsAcc and Expanded ~= io then
						Expanded = io
						if Chev then TweenService:Create(Chev, TweenInfo.new(0.2), { Rotation = io and 90 or 0 }):Play() end
						UpdateRM(true)
					end
				end

				RegisterSearch(RTitle, RM, SearchSubtitle, SelectTab, EnsureSectionOpen, ScrolLayers)
				ItemCount += 1
				return RF
			end

			function Item:AddCopyGroup(Cfg)
				local Layout = Cfg.Layout or Cfg[1] or { "Copy1", "Copy2" }
				local FC = {}
				local Rows = {}
				for _, entry in ipairs(Layout) do
					if type(entry) == "table" then
						table.insert(Rows, entry)
					else
						table.insert(Rows, { entry })
					end
				end

				local rowH = 34
				local rowPad = 6
				local totalH = (#Rows * rowH) + (math.max(#Rows - 1, 0) * rowPad)

				local CG = Custom:Create("Frame", {
					Name = "CopyGroup",
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					LayoutOrder = ItemCount,
					Size = UDim2.new(1, 0, 0, totalH),
					ZIndex = 5,
				}, SectionAdd)
				Custom:Create("UIListLayout", {
					Padding = UDim.new(0, rowPad),
					SortOrder = Enum.SortOrder.LayoutOrder,
				}, CG)

				local ButtonRefs = {}
				for rowIdx, rowItems in ipairs(Rows) do
					local RowFrame = Custom:Create("Frame", {
						Name = "CopyRow",
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						LayoutOrder = rowIdx,
						Size = UDim2.new(1, 0, 0, rowH),
						ZIndex = 5,
					}, CG)
					Custom:Create("UIListLayout", {
						Padding = UDim.new(0, 6),
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center,
					}, RowFrame)

					local colCount = math.max(#rowItems, 1)
					local totalPad = (colCount - 1) * 6
					local widthOffset = -(totalPad / colCount)

					for colIdx, item in ipairs(rowItems) do
						local Label, Code
						if type(item) == "table" then
							Label = item.Label or item[1] or ("Copy " .. colIdx)
							Code  = item.Code  or item[2] or ""
						else
							Label = tostring(item)
							Code  = ""
						end

						local BtnFrame = Custom:Create("TextButton", {
							Name = "CopyBtn",
							Font = Enum.Font.GothamBold,
							Text = Label,
							TextColor3 = M3:Color("OnPrimaryContainer"),
							TextSize = 11,
							AutoButtonColor = false,
							BackgroundColor3 = M3:Color("PrimaryContainer"),
							BorderSizePixel = 0,
							LayoutOrder = colIdx,
							Size = UDim2.new(1 / colCount, widthOffset, 1, 0),
							ClipsDescendants = true,
							ZIndex = 6,
						}, RowFrame)
						M3:Bind(BtnFrame, "BackgroundColor3", "PrimaryContainer")
						M3:Bind(BtnFrame, "TextColor3", "OnPrimaryContainer")
						Custom:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, BtnFrame)

						local BtnGen = 0
						BtnFrame.Activated:Connect(function()
							RippleClick(BtnFrame, Player:GetMouse().X, Player:GetMouse().Y)
							pcall(function() if setclipboard then setclipboard(Code) end end)
							BtnGen += 1
							local TG = BtnGen
							BtnFrame.Text = "Copied ✓"
							task.delay(2, function()
								if TG == BtnGen and BtnFrame and BtnFrame.Parent then
									BtnFrame.Text = Label
								end
							end)
						end)

						table.insert(ButtonRefs, {
							Frame = BtnFrame,
							SetCode = function(c) Code = c end,
						})
					end
				end

				function FC:SetCode(Index, NewCode)
					if ButtonRefs[Index] then ButtonRefs[Index].SetCode(NewCode) end
				end

				RegisterSearch("Copy Group", CG, SearchSubtitle, SelectTab, EnsureSectionOpen, ScrolLayers)
				ItemCount += 1
				return FC
			end

			if OpenSection then
				task.defer(function() UpdateSizeSection(true) end)
			end

			CountSection += 1
			return Item
		end

		CountTab += 1
		return Sections
	end

	Funcs.CreateTab = Tabs.CreateTab
	return Funcs
end

return Sibah2xZcu_Library
