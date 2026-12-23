-- =====================================================================
-- PROJECT PIEHUB | CASSERUS UI LOADER (THEMED + FIXED P TOGGLE)
-- Language : English UI / Comments
-- Tabs     : Home, Games, Universal, Settings
-- BG Asset : 721891673 (auto-resolves Decal/Image ID + rbxthumb fallback)
-- Logo     : 573046865 (auto-resolves Decal/Image ID + rbxthumb fallback)
-- Themes   : Rose Crimson (Default), Obsidian Gold, Velvet Lavender
-- Control  : X / - buttons safely minimize to floating "P" button
-- =====================================================================

local CASSERUS_URL = "https://raw.githubusercontent.com/vaxtalastus-web/Casserus-UI-Library-RBX/refs/heads/main/source.lua"
local BG_ASSET_ID  = "721891673"
local LOGO_ASSET_ID = "573046865"
local WEBSITE_URL  = "https://universalscripthub.github.io/Project-PieHub/"
local DISCORD_URL  = "https://discord.gg/xXXyAjdwYr"

-- =====================================================================
-- COLOR THEMES (Balanced for the artwork + readable eye comfort)
-- =====================================================================
local THEMES = {
	{
		Name          = "Rose Crimson",
		BaseBg        = Color3.fromRGB(16, 12, 20),
		ScrimColor    = Color3.fromRGB(18, 12, 24),
		WindowBorder  = Color3.fromRGB(216, 152, 146),
		BorderAlpha   = 0.25,
		HeaderBg      = Color3.fromRGB(16, 12, 22),
		HeaderAlpha   = 0.36,
		TitleText     = Color3.fromRGB(246, 214, 156),
		Accent        = Color3.fromRGB(178, 56, 82),
		AccentAlpha   = 0.08,
		AccentText    = Color3.fromRGB(255, 248, 246),
		AccentStroke  = Color3.fromRGB(235, 178, 168),
		CardBg        = Color3.fromRGB(24, 18, 30),
		CardAlpha     = 0.28,
		CardStroke    = Color3.fromRGB(220, 175, 168),
		CardStrokeAlp = 0.72,
		TextPrimary   = Color3.fromRGB(246, 241, 244),
		TextShadow    = Color3.fromRGB(10, 6, 14),
		InactiveTrack = Color3.fromRGB(52, 42, 58),
		MinBg         = Color3.fromRGB(40, 30, 44),
		MinText       = Color3.fromRGB(242, 208, 138),
		CloseBg       = Color3.fromRGB(164, 48, 68),
		CloseText     = Color3.fromRGB(255, 248, 248),
		Scrollbar     = Color3.fromRGB(206, 122, 136),
		PFace         = Color3.fromRGB(20, 14, 24),
		PText         = Color3.fromRGB(246, 214, 156),
		PStroke       = Color3.fromRGB(186, 62, 86),
	},
	{
		Name          = "Obsidian Gold",
		BaseBg        = Color3.fromRGB(12, 10, 14),
		ScrimColor    = Color3.fromRGB(12, 10, 14),
		WindowBorder  = Color3.fromRGB(218, 176, 98),
		BorderAlpha   = 0.25,
		HeaderBg      = Color3.fromRGB(14, 12, 16),
		HeaderAlpha   = 0.34,
		TitleText     = Color3.fromRGB(246, 208, 126),
		Accent        = Color3.fromRGB(182, 44, 48),
		AccentAlpha   = 0.08,
		AccentText    = Color3.fromRGB(255, 250, 242),
		AccentStroke  = Color3.fromRGB(232, 192, 114),
		CardBg        = Color3.fromRGB(20, 18, 22),
		CardAlpha     = 0.24,
		CardStroke    = Color3.fromRGB(218, 176, 98),
		CardStrokeAlp = 0.74,
		TextPrimary   = Color3.fromRGB(246, 243, 236),
		TextShadow    = Color3.fromRGB(8, 6, 10),
		InactiveTrack = Color3.fromRGB(48, 44, 50),
		MinBg         = Color3.fromRGB(36, 32, 36),
		MinText       = Color3.fromRGB(242, 202, 118),
		CloseBg       = Color3.fromRGB(168, 42, 46),
		CloseText     = Color3.fromRGB(255, 250, 244),
		Scrollbar     = Color3.fromRGB(218, 176, 98),
		PFace         = Color3.fromRGB(16, 14, 18),
		PText         = Color3.fromRGB(246, 208, 126),
		PStroke       = Color3.fromRGB(186, 46, 48),
	},
	{
		Name          = "Velvet Lavender",
		BaseBg        = Color3.fromRGB(16, 14, 28),
		ScrimColor    = Color3.fromRGB(16, 14, 30),
		WindowBorder  = Color3.fromRGB(180, 158, 226),
		BorderAlpha   = 0.26,
		HeaderBg      = Color3.fromRGB(16, 14, 28),
		HeaderAlpha   = 0.36,
		TitleText     = Color3.fromRGB(230, 218, 255),
		Accent        = Color3.fromRGB(128, 92, 188),
		AccentAlpha   = 0.10,
		AccentText    = Color3.fromRGB(252, 250, 255),
		AccentStroke  = Color3.fromRGB(204, 186, 242),
		CardBg        = Color3.fromRGB(22, 20, 38),
		CardAlpha     = 0.28,
		CardStroke    = Color3.fromRGB(190, 176, 232),
		CardStrokeAlp = 0.72,
		TextPrimary   = Color3.fromRGB(242, 240, 252),
		TextShadow    = Color3.fromRGB(10, 8, 20),
		InactiveTrack = Color3.fromRGB(48, 44, 70),
		MinBg         = Color3.fromRGB(38, 34, 60),
		MinText       = Color3.fromRGB(222, 210, 250),
		CloseBg       = Color3.fromRGB(154, 62, 102),
		CloseText     = Color3.fromRGB(255, 248, 252),
		Scrollbar     = Color3.fromRGB(174, 150, 226),
		PFace         = Color3.fromRGB(20, 18, 34),
		PText         = Color3.fromRGB(230, 218, 255),
		PStroke       = Color3.fromRGB(134, 98, 194),
	},
}

local StarterGui         = game:GetService("StarterGui")
local UserInputService   = game:GetService("UserInputService")
local RunService         = game:GetService("RunService")
local ContentProvider    = game:GetService("ContentProvider")
local MarketplaceService = game:GetService("MarketplaceService")
local CoreGui            = game:GetService("CoreGui")
local Players            = game:GetService("Players")

-- =====================================================================
-- HELPER FUNCTIONS
-- =====================================================================
local function Notify(title, text, duration)
	pcall(function()
		StarterGui:SetCore("SendNotification", {
			Title = title,
			Text = text,
			Duration = duration or 3,
		})
	end)
end

local function CopyText(label, text)
	local fn = setclipboard or toclipboard
	if fn then
		local ok = pcall(fn, text)
		if ok then
			Notify("PieHub", label .. " copied to clipboard.", 3)
			return
		end
	end
	Notify("PieHub", "Clipboard not supported. Link: " .. text, 5)
end

local function Trim(str)
	if type(str) ~= "string" then
		return ""
	end
	return (str:gsub("^%s*(.-)%s*$", "%1"))
end

local function IsCyanColor(c)
	if typeof(c) ~= "Color3" then
		return false
	end
	local h, s, v = c:ToHSV()
	return h >= 0.45 and h <= 0.63 and s >= 0.38 and v >= 0.42
end

local function IsDarkNeutral(c)
	if typeof(c) ~= "Color3" then
		return false
	end
	local _, s, v = c:ToHSV()
	return s <= 0.25 and v <= 0.30
end

local function ColorsClose(a, b)
	if typeof(a) ~= "Color3" or typeof(b) ~= "Color3" then
		return false
	end
	return math.abs(a.R - b.R) < 0.01
		and math.abs(a.G - b.G) < 0.01
		and math.abs(a.B - b.B) < 0.01
end

local function GetGuiContainers()
	local containers = {}
	local seen = {}

	local function add(inst)
		if inst and not seen[inst] then
			seen[inst] = true
			table.insert(containers, inst)
		end
	end

	pcall(function()
		if gethui then add(gethui()) end
	end)
	pcall(function() add(CoreGui) end)
	pcall(function()
		local lp = Players.LocalPlayer
		if lp then
			add(lp:FindFirstChildOfClass("PlayerGui") or lp:WaitForChild("PlayerGui", 3))
		end
	end)

	return containers
end

local function SnapshotScreenGuis()
	local snap = {}
	for _, container in ipairs(GetGuiContainers()) do
		pcall(function()
			for _, child in ipairs(container:GetChildren()) do
				if child:IsA("ScreenGui") then
					snap[child] = true
				end
			end
		end)
	end
	return snap
end

local function FindWindowGuis(beforeSnap)
	local found = {}
	local seen = {}

	for _, container in ipairs(GetGuiContainers()) do
		pcall(function()
			for _, child in ipairs(container:GetChildren()) do
				if child:IsA("ScreenGui")
					and not beforeSnap[child]
					and child.Name ~= "PieHubFloatingToggle"
					and not seen[child]
				then
					seen[child] = true
					table.insert(found, child)
				end
			end
		end)
	end

	if #found == 0 then
		for _, container in ipairs(GetGuiContainers()) do
			pcall(function()
				for _, child in ipairs(container:GetChildren()) do
					if child:IsA("ScreenGui") and child.Name ~= "PieHubFloatingToggle" and not seen[child] then
						for _, d in ipairs(child:GetDescendants()) do
							if d:IsA("TextLabel") and string.find(d.Text, "Project PieHub", 1, true) then
								seen[child] = true
								table.insert(found, child)
								break
							end
						end
					end
				end
			end)
		end
	end

	return found
end

-- =====================================================================
-- LOAD CASSERUS UI LIBRARY
-- =====================================================================
local beforeGuis = SnapshotScreenGuis()

local okLib, UILibrary = pcall(function()
	return loadstring(game:HttpGet(CASSERUS_URL))()
end)

if not okLib or type(UILibrary) ~= "table" then
	warn("[PieHub] Failed to load Casserus UI Library:", UILibrary)
	Notify("PieHub Error", "Failed to load Casserus UI. Check F9 console.", 5)
	return
end

local okWin, MyWindow = pcall(function()
	return UILibrary:CreateWindow("Project PieHub | Keyless")
end)

if not okWin or not MyWindow then
	warn("[PieHub] Failed to create Casserus window:", MyWindow)
	Notify("PieHub Error", "CreateWindow failed. Check F9 console.", 5)
	return
end

task.wait(0.15)
local windowGuis = FindWindowGuis(beforeGuis)
for _, g in ipairs(windowGuis) do
	pcall(function()
		g.ResetOnSpawn = false
	end)
end

-- =====================================================================
-- SHARED STATE
-- =====================================================================
local themeIndex = 1
local function CurrentTheme()
	return THEMES[themeIndex]
end

local mainFrameRef = nil
local savedMainSize = nil
local savedMainPos = nil

local bgImageObj = nil
local bgTintObj = nil
local bgEnabled = true
local bgTransparency = 0.08 -- 0 = sharpest, 0.95 = faded
local overlayOpacity = 0.42 -- 0 = clear, 0.90 = deep dark tint

local autoHidePreview = false
local isUnloaded = false
local isStyling = false

local toggleGui = nil
local toggleBtn = nil
local toggleStroke = nil
local lastToggleTick = 0

local watchedConnections = {}
local hookedInstances = {}
local replacedOriginals = {}
local customButtons = {}

-- Classified UI elements for smooth live theme switching
local headerBarFrames = {}
local containerFrames = {}
local tabButtons = {}
local tabActiveMap = {}
local cardElements = {}
local titleLabels = {}
local regularTextLabels = {}
local accentTrackElements = {} -- Active toggle/slider fills
local windowBorderStrokes = {}
local cardBorderStrokes = {}
local scrollingFrames = {}
local headerActionButtons = { min = nil, close = nil }

-- [FIX] Deklarasi maju: dipakai oleh AddTitleLogo, didefinisikan di bawah
local ResolveAssetImageUrl

local function TrackConnection(conn)
	if conn then
		table.insert(watchedConnections, conn)
	end
	return conn
end

local function SetGuard(fn)
	local prev = isStyling
	isStyling = true
	local ok, err = pcall(fn)
	isStyling = prev
	if not ok then
		warn("[PieHub] Style error:", err)
	end
end

-- =====================================================================
-- SHOW / HIDE / UNLOAD CONTROL (RELIABLE WITH X, -, AND P BUTTON)
-- =====================================================================
local function SaveWindowGeometry()
	if not mainFrameRef or not mainFrameRef.Parent then
		return
	end
	local abs = mainFrameRef.AbsoluteSize
	if abs.X >= 120 and abs.Y >= 120 then
		savedMainSize = mainFrameRef.Size
		savedMainPos = mainFrameRef.Position
	end
end

local function EnsureOnScreen()
	if not mainFrameRef or not mainFrameRef.Parent then
		return
	end
	if mainFrameRef.AbsoluteSize.X < 120 or mainFrameRef.AbsoluteSize.Y < 120 then
		if savedMainSize then
			mainFrameRef.Size = savedMainSize
		end
	end
	local cam = workspace.CurrentCamera
	if cam then
		local vp = cam.ViewportSize
		local pos = mainFrameRef.AbsolutePosition
		local sz = mainFrameRef.AbsoluteSize
		if pos.X + sz.X < 40 or pos.X > vp.X - 40 or pos.Y + sz.Y < 40 or pos.Y > vp.Y - 40 then
			if savedMainPos then
				mainFrameRef.Position = savedMainPos
			else
				mainFrameRef.Position = UDim2.new(0.5, -sz.X * 0.5, 0.5, -sz.Y * 0.5)
			end
		end
	end
end

local function IsWindowCurrentlyVisible()
	local hasLiveGui = false
	for _, g in ipairs(windowGuis) do
		if g and g.Parent then
			hasLiveGui = true
			if g.Enabled then
				if mainFrameRef and mainFrameRef.Parent then
					if mainFrameRef.Visible then
						return true
					end
				else
					return true
				end
			end
		end
	end
	return false, hasLiveGui
end

local function SetWindowVisible(visible)
	if isUnloaded then
		return
	end
	local now = os.clock()
	if now - lastToggleTick < 0.08 then
		return
	end
	lastToggleTick = now

	-- Filter live GUIs; attempt rediscovery if empty
	local liveGuis = {}
	for _, g in ipairs(windowGuis) do
		if g and g.Parent then
			table.insert(liveGuis, g)
		end
	end
	if #liveGuis == 0 then
		windowGuis = FindWindowGuis(beforeGuis)
		liveGuis = windowGuis
	end
	if #liveGuis == 0 then
		Notify("PieHub", "Main UI was destroyed externally. Please re-execute.", 4)
		return
	end

	if not visible then
		SaveWindowGeometry()
	end

	for _, g in ipairs(liveGuis) do
		pcall(function()
			g.ResetOnSpawn = false
			g.Enabled = visible
		end)
	end

	if mainFrameRef and mainFrameRef.Parent then
		pcall(function()
			mainFrameRef.Visible = visible
			if visible then
				EnsureOnScreen()
			end
		end)
	end
end

local function ToggleWindow()
	local shown = IsWindowCurrentlyVisible()
	SetWindowVisible(not shown)
end

local function UnloadPieHub()
	isUnloaded = true
	for _, conn in ipairs(watchedConnections) do
		pcall(function()
			conn:Disconnect()
		end)
	end
	watchedConnections = {}

	for _, g in ipairs(windowGuis) do
		pcall(function()
			if g and g.Parent then
				g:Destroy()
			end
		end)
	end
	if toggleGui and toggleGui.Parent then
		pcall(function()
			toggleGui:Destroy()
		end)
	end
end

-- =====================================================================
-- BACKGROUND & THEME VISUAL APPLIER
-- =====================================================================
local function FindMainWindowFrame(guis)
	for _, gui in ipairs(guis) do
		for _, obj in ipairs(gui:GetDescendants()) do
			if obj:IsA("TextLabel") and string.find(obj.Text, "Project PieHub", 1, true) then
				local best = nil
				local curr = obj.Parent
				while curr and curr ~= gui do
					if curr:IsA("Frame") or curr:IsA("CanvasGroup") then
						local isFullScreen = (curr.Parent == gui and curr.Size.X.Scale >= 0.95 and curr.Size.Y.Scale >= 0.95)
						if not isFullScreen then
							local w, h = curr.AbsoluteSize.X, curr.AbsoluteSize.Y
							if w >= 250 and h >= 180 then
								best = curr
							end
						end
					end
					curr = curr.Parent
				end
				if best then
					return best
				end
			end
		end
	end

	local bestFrame, bestScore = nil, -1
	for _, gui in ipairs(guis) do
		for _, obj in ipairs(gui:GetDescendants()) do
			if (obj:IsA("Frame") or obj:IsA("CanvasGroup"))
				and obj.Name ~= "PieHubBackground"
				and obj.Name ~= "PieHubBgTint"
			then
				local isFullScreen = (obj.Parent == gui and obj.Size.X.Scale >= 0.95 and obj.Size.Y.Scale >= 0.95)
				local w, h = obj.AbsoluteSize.X, obj.AbsoluteSize.Y
				if not isFullScreen and w >= 250 and h >= 180 then
					local score = w * h
					if obj:FindFirstChildOfClass("UICorner") then score = score * 1.2 end
					if obj:FindFirstChildOfClass("UIStroke") then score = score * 1.2 end
					if obj.Parent == gui then score = score * 1.15 end
					if score > bestScore then
						bestScore = score
						bestFrame = obj
					end
				end
			end
		end
	end
	return bestFrame
end

local function ApplyFloatingButtonTheme()
	local theme = CurrentTheme()
	if toggleBtn and toggleBtn.Parent then
		toggleBtn.BackgroundColor3 = theme.PFace
		toggleBtn.TextColor3 = theme.PText
	end
	if toggleStroke and toggleStroke.Parent then
		toggleStroke.Color = theme.PStroke
	end
end

local function UpdateBackgroundVisual()
	local theme = CurrentTheme()
	if bgImageObj and bgImageObj.Parent then
		bgImageObj.Visible = bgEnabled
		bgImageObj.ImageTransparency = math.clamp(bgTransparency, 0, 0.95)
	end
	if bgTintObj and bgTintObj.Parent then
		bgTintObj.Visible = bgEnabled
		bgTintObj.BackgroundColor3 = theme.ScrimColor
		bgTintObj.BackgroundTransparency = math.clamp(1 - overlayOpacity, 0.08, 1)
	end
	if mainFrameRef and mainFrameRef.Parent then
		mainFrameRef.BackgroundColor3 = theme.BaseBg
		mainFrameRef.BackgroundTransparency = 0
	end
end

local function StyleTextObject(lbl, isTitle, isAccentTab)
	local theme = CurrentTheme()
	if not lbl or not lbl.Parent then
		return
	end
	if isTitle then
		lbl.TextColor3 = theme.TitleText
	elseif isAccentTab then
		lbl.TextColor3 = theme.AccentText
	else
		lbl.TextColor3 = theme.TextPrimary
	end

	-- Remove harsh cyan legacy text stroke
	pcall(function()
		lbl.TextStrokeColor3 = theme.TextShadow
		lbl.TextStrokeTransparency = isTitle and 0.60 or 0.72
	end)

	-- Clean cyan contextual UIStroke halo on text
	for _, child in ipairs(lbl:GetChildren()) do
		if child:IsA("UIStroke") then
			child.Color = theme.TextShadow
			child.Thickness = isTitle and 1.2 or 1
			child.Transparency = isTitle and 0.55 or 0.68
		end
	end
end

local function ApplyThemeColors()
	local theme = CurrentTheme()
	SetGuard(function()
		UpdateBackgroundVisual()
		ApplyFloatingButtonTheme()

		for stroke in pairs(windowBorderStrokes) do
			if stroke and stroke.Parent then
				stroke.Color = theme.WindowBorder
				stroke.Transparency = theme.BorderAlpha
				stroke.Thickness = 1.6
			end
		end

		for frame in pairs(headerBarFrames) do
			if frame and frame.Parent then
				frame.BackgroundColor3 = theme.HeaderBg
				frame.BackgroundTransparency = bgEnabled and theme.HeaderAlpha or 0.08
			end
		end

		for frame in pairs(containerFrames) do
			if frame and frame.Parent then
				frame.BackgroundColor3 = theme.BaseBg
				frame.BackgroundTransparency = bgEnabled and 0.78 or 0.12
			end
		end

		for sf in pairs(scrollingFrames) do
			if sf and sf.Parent then
				sf.ScrollBarImageColor3 = theme.Scrollbar
				sf.ScrollBarImageTransparency = 0.25
			end
		end

		for card in pairs(cardElements) do
			if card and card.Parent then
				card.BackgroundColor3 = theme.CardBg
				card.BackgroundTransparency = bgEnabled and theme.CardAlpha or 0.08
			end
		end

		for stroke in pairs(cardBorderStrokes) do
			if stroke and stroke.Parent then
				stroke.Color = theme.CardStroke
				stroke.Transparency = theme.CardStrokeAlp
				stroke.Thickness = 1
			end
		end

		for btn in pairs(tabButtons) do
			if btn and btn.Parent then
				local active = tabActiveMap[btn] == true
				if active then
					btn.BackgroundColor3 = theme.Accent
					btn.BackgroundTransparency = theme.AccentAlpha
					local st = btn:FindFirstChildOfClass("UIStroke")
					if st and st.ApplyStrokeMode == Enum.ApplyStrokeMode.Border then
						st.Color = theme.AccentStroke
						st.Transparency = 0.35
					end
				else
					btn.BackgroundColor3 = theme.CardBg
					btn.BackgroundTransparency = bgEnabled and theme.CardAlpha or 0.08
					local st = btn:FindFirstChildOfClass("UIStroke")
					if st and st.ApplyStrokeMode == Enum.ApplyStrokeMode.Border then
						st.Color = theme.CardStroke
						st.Transparency = theme.CardStrokeAlp
					end
				end
				StyleTextObject(btn, false, active)
				for _, d in ipairs(btn:GetDescendants()) do
					if d:IsA("TextLabel") then
						StyleTextObject(d, false, active)
					end
				end
			end
		end

		for lbl in pairs(titleLabels) do
			StyleTextObject(lbl, true, false)
		end

		for lbl in pairs(regularTextLabels) do
			if not tabButtons[lbl] and not customButtons[lbl] then
				local parentTab = lbl.Parent and tabButtons[lbl.Parent]
				if not parentTab then
					StyleTextObject(lbl, false, false)
				end
			end
		end

		for elem in pairs(accentTrackElements) do
			if elem and elem.Parent then
				if elem.BackgroundTransparency < 0.95 then
					-- Active toggle ON / slider fill uses accent; inactive track uses muted neutral
					if elem:GetAttribute("PieHubAccentOn") then
						elem.BackgroundColor3 = theme.Accent
					else
						elem.BackgroundColor3 = theme.InactiveTrack
					end
				end
			end
		end

		-- Style custom replacement header buttons (- and X)
		if headerActionButtons.min and headerActionButtons.min.Parent then
			local b = headerActionButtons.min
			b.BackgroundColor3 = theme.MinBg
			b.BackgroundTransparency = 0.14
			b.TextColor3 = theme.MinText
			local st = b:FindFirstChildOfClass("UIStroke")
			if st then
				st.Color = theme.MinText
				st.Transparency = 0.55
			end
		end
		if headerActionButtons.close and headerActionButtons.close.Parent then
			local b = headerActionButtons.close
			b.BackgroundColor3 = theme.CloseBg
			b.BackgroundTransparency = 0.08
			b.TextColor3 = theme.CloseText
			local st = b:FindFirstChildOfClass("UIStroke")
			if st then
				st.Color = theme.AccentStroke
				st.Transparency = 0.65
			end
		end
	end)
end

-- =====================================================================
-- INTERCEPT CASSERUS HEADER "-" AND "X" BUTTONS SO "P" ALWAYS WORKS
-- =====================================================================
local function ReadButtonLabel(btn)
	if btn:IsA("TextButton") and Trim(btn.Text) ~= "" then
		return Trim(btn.Text)
	end
	for _, d in ipairs(btn:GetChildren()) do
		if d:IsA("TextLabel") and Trim(d.Text) ~= "" then
			return Trim(d.Text)
		end
	end
	return ""
end

local function CreateSafeHeaderButton(origBtn, kind)
	if replacedOriginals[origBtn] then
		return
	end
	replacedOriginals[origBtn] = true

	local parent = origBtn.Parent
	if not parent then
		return
	end

	local isClose = (kind == "close")
	local btnName = isClose and "PieHubCloseBtn" or "PieHubMinBtn"
	local oldCustom = parent:FindFirstChild(btnName)
	if oldCustom then
		oldCustom:Destroy()
	end

	local newBtn = Instance.new("TextButton")
	newBtn.Name = btnName
	newBtn.Size = origBtn.Size
	newBtn.Position = origBtn.Position
	newBtn.AnchorPoint = origBtn.AnchorPoint
	newBtn.LayoutOrder = origBtn.LayoutOrder
	newBtn.ZIndex = origBtn.ZIndex + 3
	newBtn.BorderSizePixel = 0
	newBtn.AutoButtonColor = true
	newBtn.Font = Enum.Font.GothamBold
	newBtn.TextSize = isClose and 14 or 16
	newBtn.Text = isClose and "X" or "-"
	newBtn.Parent = parent

	local origCorner = origBtn:FindFirstChildOfClass("UICorner")
	local corner = Instance.new("UICorner")
	corner.CornerRadius = origCorner and origCorner.CornerRadius or UDim.new(0, 8)
	corner.Parent = newBtn

	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 1
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = newBtn

	-- Hide original button so Casserus's :Destroy() or collapse callback never triggers
	origBtn.Visible = false
	origBtn.Active = false
	if origBtn:IsA("TextButton") then
		origBtn.AutoButtonColor = false
	end

	TrackConnection(origBtn:GetPropertyChangedSignal("Visible"):Connect(function()
		if origBtn.Visible then
			origBtn.Visible = false
		end
	end))

	customButtons[newBtn] = true
	headerActionButtons[kind] = newBtn

	TrackConnection(newBtn.Activated:Connect(function()
		SetWindowVisible(false)
		Notify("PieHub", "Menu hidden. Tap the [P] button to reopen.", 2.5)
	end))
end

local function InterceptHeaderControls(mainFrame)
	local mainPos = mainFrame.AbsolutePosition
	local mainSz = mainFrame.AbsoluteSize
	local candidates = {}

	for _, d in ipairs(mainFrame:GetDescendants()) do
		if d:IsA("GuiButton") and not customButtons[d] and not replacedOriginals[d] then
			local sz = d.AbsoluteSize
			local relX = d.AbsolutePosition.X - mainPos.X
			local relY = d.AbsolutePosition.Y - mainPos.Y
			local isTopRightSmall = (sz.X >= 16 and sz.X <= 64 and sz.Y >= 16 and sz.Y <= 64)
				and (relY >= -4 and relY <= 72)
				and (relX >= mainSz.X * 0.60)
			if isTopRightSmall then
				table.insert(candidates, d)
			end
		end
	end

	-- Pass 1: match by label text
	local matchedClose, matchedMin = nil, nil
	for _, btn in ipairs(candidates) do
		local label = ReadButtonLabel(btn):upper()
		if label == "X" or label == "×" or label == "✕" or label == "CLOSE" then
			matchedClose = btn
		elseif label == "-" or label == "–" or label == "−" or label == "_" then
			matchedMin = btn
		end
	end

	-- Pass 2: fallback by rightmost horizontal position
	if not matchedClose or not matchedMin then
		table.sort(candidates, function(a, b)
			return a.AbsolutePosition.X > b.AbsolutePosition.X
		end)
		if not matchedClose and candidates[1] then
			matchedClose = candidates[1]
		end
		if not matchedMin and candidates[2] and candidates[2] ~= matchedClose then
			matchedMin = candidates[2]
		end
	end

	if matchedClose then
		CreateSafeHeaderButton(matchedClose, "close")
	end
	if matchedMin then
		CreateSafeHeaderButton(matchedMin, "min")
	end

	print(string.format(
		"[PieHub] Header buttons intercepted -> Close: %s | Minimize: %s",
		tostring(matchedClose ~= nil),
		tostring(matchedMin ~= nil)
	))
end

-- =====================================================================
-- CLASSIFY ELEMENTS & WATCH FOR DYNAMIC CYAN TWEENS (TAB SWITCHES)
-- =====================================================================
local function EnsureHooked(inst, role)
	if hookedInstances[inst] then
		return
	end
	hookedInstances[inst] = true

	if role == "tab" then
		TrackConnection(inst:GetPropertyChangedSignal("BackgroundColor3"):Connect(function()
			if isStyling or not inst.Parent then return end
			local c = inst.BackgroundColor3
			local theme = CurrentTheme()
			if IsCyanColor(c) then
				tabActiveMap[inst] = true
				SetGuard(function()
					inst.BackgroundColor3 = theme.Accent
					inst.BackgroundTransparency = theme.AccentAlpha
					StyleTextObject(inst, false, true)
					for _, d in ipairs(inst:GetDescendants()) do
						if d:IsA("TextLabel") then StyleTextObject(d, false, true) end
					end
				end)
			elseif IsDarkNeutral(c) then
				tabActiveMap[inst] = false
				SetGuard(function()
					inst.BackgroundColor3 = theme.CardBg
					inst.BackgroundTransparency = bgEnabled and theme.CardAlpha or 0.08
					StyleTextObject(inst, false, false)
					for _, d in ipairs(inst:GetDescendants()) do
						if d:IsA("TextLabel") then StyleTextObject(d, false, false) end
					end
				end)
			end
		end))
	elseif role == "accentTrack" then
		TrackConnection(inst:GetPropertyChangedSignal("BackgroundColor3"):Connect(function()
			if isStyling or not inst.Parent then return end
			local c = inst.BackgroundColor3
			local theme = CurrentTheme()
			if ColorsClose(c, theme.Accent) or ColorsClose(c, theme.InactiveTrack) then
				return
			end
			if IsCyanColor(c) then
				inst:SetAttribute("PieHubAccentOn", true)
				SetGuard(function()
					inst.BackgroundColor3 = theme.Accent
				end)
			elseif IsDarkNeutral(c) then
				inst:SetAttribute("PieHubAccentOn", false)
				SetGuard(function()
					inst.BackgroundColor3 = theme.InactiveTrack
				end)
			end
		end))
	elseif role == "text" then
		TrackConnection(inst:GetPropertyChangedSignal("TextColor3"):Connect(function()
			if isStyling or not inst.Parent then return end
			if IsCyanColor(inst.TextColor3) then
				SetGuard(function()
					StyleTextObject(inst, titleLabels[inst] == true, false)
				end)
			end
		end))
		TrackConnection(inst:GetPropertyChangedSignal("TextStrokeColor3"):Connect(function()
			if isStyling or not inst.Parent then return end
			if IsCyanColor(inst.TextStrokeColor3) then
				SetGuard(function()
					inst.TextStrokeColor3 = CurrentTheme().TextShadow
					inst.TextStrokeTransparency = 0.72
				end)
			end
		end))
	elseif role == "stroke" then
		TrackConnection(inst:GetPropertyChangedSignal("Color"):Connect(function()
			if isStyling or not inst.Parent then return end
			if IsCyanColor(inst.Color) then
				SetGuard(function()
					if windowBorderStrokes[inst] then
						inst.Color = CurrentTheme().WindowBorder
					else
						inst.Color = CurrentTheme().CardStroke
					end
				end)
			end
		end))
	end
end

local function ClassifyMainFrame(mainFrame)
	headerBarFrames = {}
	containerFrames = {}
	tabButtons = {}
	cardElements = {}
	titleLabels = {}
	regularTextLabels = {}
	accentTrackElements = {}
	windowBorderStrokes = {}
	cardBorderStrokes = {}
	scrollingFrames = {}

	local mainPos = mainFrame.AbsolutePosition
	local mainW = mainFrame.AbsoluteSize.X
	local mainH = mainFrame.AbsoluteSize.Y

	-- Outer window border strokes
	for _, s in ipairs(mainFrame:GetChildren()) do
		if s:IsA("UIStroke") then
			windowBorderStrokes[s] = true
			EnsureHooked(s, "stroke")
		end
	end

	local function classifyObj(d)
		if d.Name == "PieHubBackground" or d.Name == "PieHubBgTint" or customButtons[d] or replacedOriginals[d] then
			return
		end
		if d.Name == "PieHubLogo" or d.Name == "PieHubTabSpacer" then
			return
		end
		if d:IsDescendantOf(mainFrame) == false then
			return
		end

		if d:IsA("ScrollingFrame") then
			scrollingFrames[d] = true
			if d.BackgroundTransparency < 0.95 then
				containerFrames[d] = true
			end
			return
		end

		if d:IsA("UIStroke") then
			local p = d.Parent
			if p and not customButtons[p] then
				if IsCyanColor(d.Color) then
					if p:IsA("TextLabel") or p:IsA("TextButton") then
						EnsureHooked(d, "stroke")
					elseif p == mainFrame then
						windowBorderStrokes[d] = true
						EnsureHooked(d, "stroke")
					else
						cardBorderStrokes[d] = true
						EnsureHooked(d, "stroke")
					end
				elseif p:IsA("Frame") and d.ApplyStrokeMode == Enum.ApplyStrokeMode.Border and p == mainFrame then
					windowBorderStrokes[d] = true
					EnsureHooked(d, "stroke")
				end
			end
			return
		end

		if d:IsA("TextLabel") or d:IsA("TextButton") then
			if d:IsA("TextLabel") and string.find(d.Text, "Project PieHub", 1, true) then
				titleLabels[d] = true
				EnsureHooked(d, "text")
				return
			end

			local sz = d.AbsoluteSize
			local relX = d.AbsolutePosition.X - mainPos.X
			local relY = d.AbsolutePosition.Y - mainPos.Y

			-- Detect left sidebar tab buttons (Home, Games, Universal, Settings)
			if d:IsA("TextButton")
				and relY >= 36
				and relX <= mainW * 0.34
				and sz.X >= 60 and sz.X <= mainW * 0.34
				and sz.Y >= 24 and sz.Y <= 58
			then
				tabButtons[d] = true
				if tabActiveMap[d] == nil then
					tabActiveMap[d] = IsCyanColor(d.BackgroundColor3)
				end
				EnsureHooked(d, "tab")
				return
			end

			-- Detect right-side full-width buttons (Games / Universal / Settings buttons)
			if d:IsA("TextButton")
				and sz.X >= mainW * 0.36
				and sz.Y >= 24 and sz.Y <= 66
			then
				cardElements[d] = true
				if not d:FindFirstChildOfClass("UIStroke") then
					local st = Instance.new("UIStroke")
					st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					st.Parent = d
					cardBorderStrokes[st] = true
				end
				regularTextLabels[d] = true
				EnsureHooked(d, "text")
				return
			end

			-- Regular text labels (inside cards, toggles, sliders)
			regularTextLabels[d] = true
			EnsureHooked(d, "text")
			return
		end

		if d:IsA("Frame") or d:IsA("CanvasGroup") then
			local sz = d.AbsoluteSize
			local relY = d.AbsolutePosition.Y - mainPos.Y

			local isTopHeader = (sz.X >= mainW * 0.80 and sz.Y >= 26 and sz.Y <= 80 and relY <= 24)
			local isLargePanel = (sz.X >= 100 and sz.Y >= mainH * 0.45)
			local isWideCard = (not isTopHeader and not isLargePanel)
				and (sz.X >= mainW * 0.36 and sz.Y >= 28 and sz.Y <= 66)
				and d:FindFirstChildOfClass("TextLabel") ~= nil
			local isTogglePill = (sz.X >= 34 and sz.X <= 74 and sz.Y >= 16 and sz.Y <= 34)
			local isSliderBar = (sz.X >= 4 and sz.Y >= 4 and sz.Y <= 20 and relY > 40)

			if isTopHeader then
				headerBarFrames[d] = true
			elseif isLargePanel then
				if d.BackgroundTransparency < 0.95 then
					containerFrames[d] = true
				end
			elseif isWideCard then
				cardElements[d] = true
				local st = d:FindFirstChildOfClass("UIStroke")
				if not st then
					st = Instance.new("UIStroke")
					st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					st.Parent = d
				end
				cardBorderStrokes[st] = true
			elseif (isTogglePill or isSliderBar) and d.BackgroundTransparency < 0.95 then
				if IsCyanColor(d.BackgroundColor3) then
					d:SetAttribute("PieHubAccentOn", true)
					accentTrackElements[d] = true
					EnsureHooked(d, "accentTrack")
				elseif d.Parent and (cardElements[d.Parent] or (isTogglePill and d.Parent:FindFirstChildOfClass("TextLabel"))) then
					-- Avoid recoloring tiny white circular knobs inside toggles
					local _, s, v = d.BackgroundColor3:ToHSV()
					if not (s < 0.15 and v > 0.85) then
						d:SetAttribute("PieHubAccentOn", false)
						accentTrackElements[d] = true
						EnsureHooked(d, "accentTrack")
					end
				end
			end
		end
	end

	for _, d in ipairs(mainFrame:GetDescendants()) do
		classifyObj(d)
	end

	-- Watch future descendants (lazy UI creation)
	if not hookedInstances[mainFrame] then
		hookedInstances[mainFrame] = true
		TrackConnection(mainFrame.DescendantAdded:Connect(function(d)
			if isUnloaded then return end
			task.defer(function()
				if not isUnloaded and d and d.Parent then
					classifyObj(d)
					ApplyThemeColors()
				end
			end)
		end))
	end
end

-- =====================================================================
-- JARAK ANTARA HEADER / TITLE BAR DAN DAFTAR TAB
-- =====================================================================
local function AddTabSpacing(mainFrame)
	if not mainFrame then
		return
	end

	local sampleTab = nil
	for btn in pairs(tabButtons) do
		if btn and btn.Parent then
			sampleTab = btn
			break
		end
	end
	if not sampleTab then
		return
	end

	local parent = sampleTab.Parent
	if not parent or parent == mainFrame then
		return
	end
	if parent:GetAttribute("PieHubTabGap") then
		return
	end
	parent:SetAttribute("PieHubTabGap", true)

	-- 1) Kalau ada UIPadding, tambah padding atas supaya tidak menempel header
	local padding = parent:FindFirstChildOfClass("UIPadding")
	if padding then
		pcall(function()
			padding.PaddingTop = padding.PaddingTop + UDim.new(0, 12)
		end)
	else
		-- 2) Kalau tidak ada padding, geser kontainer tab ke bawah
		pcall(function()
			parent.Position = parent.Position + UDim2.fromOffset(0, 12)
			parent.Size = parent.Size - UDim2.fromOffset(0, 12)
		end)
	end

	-- 3) Beri jarak antar tab juga supaya rapi
	local layout = parent:FindFirstChildOfClass("UIListLayout")
	if layout and layout.Padding.Offset < 6 then
		pcall(function()
			layout.Padding = UDim.new(0, 10)
		end)
	end

	-- 4) Kalau tidak ada layout, sisipkan spacer transparan sebagai anak pertama
	if not layout and not padding then
		local spacer = Instance.new("Frame")
		spacer.Name = "PieHubTabSpacer"
		spacer.BackgroundTransparency = 1
		spacer.BorderSizePixel = 0
		spacer.Size = UDim2.new(1, 0, 0, 2)
		spacer.Parent = parent
	end
end

-- =====================================================================
-- LOGO DI DEPAN JUDUL (ID 573046865)
-- =====================================================================
local function AddTitleLogo(mainFrame)
	if not mainFrame then
		return
	end

	local titleLbl = nil
	for _, d in ipairs(mainFrame:GetDescendants()) do
		if d:IsA("TextLabel") and string.find(d.Text, "Project PieHub", 1, true) then
			titleLbl = d
			break
		end
	end
	if not titleLbl or not titleLbl.Parent then
		warn("[PieHub] Title label not found, logo skipped.")
		return
	end

	local parent = titleLbl.Parent
	local oldLogo = parent:FindFirstChild("PieHubLogo")
	if oldLogo then
		oldLogo:Destroy()
	end

	local logoSize = math.clamp(titleLbl.AbsoluteSize.Y, 16, 32)

	local logo = Instance.new("ImageLabel")
	logo.Name = "PieHubLogo"
	logo.BackgroundTransparency = 1
	logo.BorderSizePixel = 0
	logo.ScaleType = Enum.ScaleType.Fit
	logo.Size = UDim2.fromOffset(logoSize, logoSize)
	logo.ZIndex = titleLbl.ZIndex + 1
	logo.Parent = parent

	local logoCorner = Instance.new("UICorner")
	logoCorner.CornerRadius = UDim.new(0, 6)
	logoCorner.Parent = logo

	local layout = parent:FindFirstChildOfClass("UIListLayout")
	if layout and layout.FillDirection == Enum.FillDirection.Horizontal then
		logo.LayoutOrder = (titleLbl.LayoutOrder or 0) - 1
		logo.Position = UDim2.fromOffset(0, 0)
		if layout.Padding.Offset < 4 then
			pcall(function()
				layout.Padding = UDim.new(0, 8)
			end)
		end
	else
		local absPos = titleLbl.AbsolutePosition
		local parentAbs = parent.AbsolutePosition
		local relX = absPos.X - parentAbs.X
		local relY = absPos.Y - parentAbs.Y
		local gap = 8
		local logoX = relX - logoSize - gap
		local shift = 0
		if logoX < 4 then
			shift = 4 - logoX
			logoX = 4
		end
		logo.Position = UDim2.fromOffset(logoX, relY + (titleLbl.AbsoluteSize.Y - logoSize) / 2)
		pcall(function()
			titleLbl.Position = titleLbl.Position + UDim2.fromOffset(logoSize + gap + shift, 0)
		end)
	end

	ResolveAssetImageUrl(LOGO_ASSET_ID, logo)
	print("[PieHub] Logo inserted before title.")
end

-- =====================================================================
-- RESOLVE & ATTACH BACKGROUND IMAGE + DARK TINT OVERLAY
-- =====================================================================
local function AddUniqueCandidate(list, seen, value)
	if type(value) == "string" and value ~= "" and not seen[value] then
		seen[value] = true
		table.insert(list, value)
	end
end

-- Resolver generik: coba Decal/Image asli, lalu asset id mentah, lalu rbxthumb
function ResolveAssetImageUrl(assetId, target)
	task.spawn(function()
		local candidates = {}
		local seen = {}

		local okObj, objects = pcall(function()
			return game:GetObjects("rbxassetid://" .. assetId)
		end)
		if okObj and type(objects) == "table" then
			for _, obj in ipairs(objects) do
				local function inspect(inst)
					if inst:IsA("Decal") or inst:IsA("Texture") then
						AddUniqueCandidate(candidates, seen, inst.Texture)
					elseif inst:IsA("ImageLabel") or inst:IsA("ImageButton") then
						AddUniqueCandidate(candidates, seen, inst.Image)
					end
				end
				inspect(obj)
				for _, d in ipairs(obj:GetDescendants()) do
					inspect(d)
				end
				pcall(function() obj:Destroy() end)
			end
		end

		AddUniqueCandidate(candidates, seen, "rbxassetid://" .. assetId)
		AddUniqueCandidate(candidates, seen, "rbxthumb://type=Asset&id=" .. assetId .. "&w=420&h=420")

		for _, url in ipairs(candidates) do
			if isUnloaded or not target or not target.Parent then
				return
			end
			target.Image = url
			pcall(function() ContentProvider:PreloadAsync({ target }) end)

			local deadline = os.clock() + 2.5
			while target and target.Parent and not target.IsLoaded and os.clock() < deadline do
				task.wait(0.1)
			end
			if target and target.Parent and target.IsLoaded then
				print("[PieHub] Asset loaded:", assetId, url)
				return
			end
		end
		warn("[PieHub] Asset failed to load for ID:", assetId)
	end)
end

local function ResolveAndLoadImage(bg, assetId)
	task.spawn(function()
		local okInfo, info = pcall(function()
			return MarketplaceService:GetProductInfo(tonumber(assetId))
		end)
		if okInfo and type(info) == "table" then
			print(string.format("[PieHub] Asset %s -> %s (Type %s)", assetId, tostring(info.Name), tostring(info.AssetTypeId)))
		end
	end)
	ResolveAssetImageUrl(assetId, bg)
end

local function ApplyBackgroundAndTheme()
	windowGuis = FindWindowGuis(beforeGuis)
	for _, g in ipairs(windowGuis) do
		pcall(function() g.ResetOnSpawn = false end)
	end
	if #windowGuis == 0 then
		warn("[PieHub] Casserus ScreenGui not found.")
		return
	end

	local mainFrame = FindMainWindowFrame(windowGuis)
	if not mainFrame then
		warn("[PieHub] Main window frame not detected.")
		return
	end

	mainFrameRef = mainFrame
	SaveWindowGeometry()

	local oldBg = mainFrame:FindFirstChild("PieHubBackground")
	if oldBg then oldBg:Destroy() end
	local oldTint = mainFrame:FindFirstChild("PieHubBgTint")
	if oldTint then oldTint:Destroy() end

	local parentGui = mainFrame:FindFirstAncestorOfClass("ScreenGui")
	local isGlobalZ = parentGui and parentGui.ZIndexBehavior == Enum.ZIndexBehavior.Global

	-- Layering: mainFrame base -> PieHubBackground -> PieHubBgTint -> all UI controls
	local targetBgZ = isGlobalZ and (mainFrame.ZIndex + 1) or 1
	local minChildZ = math.huge
	for _, d in ipairs(mainFrame:GetDescendants()) do
		if d:IsA("GuiObject") and d.ZIndex < minChildZ then
			minChildZ = d.ZIndex
		end
	end
	if minChildZ < math.huge and minChildZ <= targetBgZ + 1 then
		local shift = (targetBgZ + 2) - minChildZ
		for _, d in ipairs(mainFrame:GetDescendants()) do
			if d:IsA("GuiObject") then
				d.ZIndex = d.ZIndex + shift
			end
		end
	end

	mainFrame.ClipsDescendants = true
	local frameCorner = mainFrame:FindFirstChildOfClass("UICorner")

	local bg = Instance.new("ImageLabel")
	bg.Name = "PieHubBackground"
	bg.Size = UDim2.fromScale(1, 1)
	bg.Position = UDim2.fromScale(0, 0)
	bg.BackgroundTransparency = 1
	bg.BorderSizePixel = 0
	bg.ScaleType = Enum.ScaleType.Crop
	bg.Active = false
	bg.Selectable = false
	bg.ZIndex = targetBgZ
	bg.Parent = mainFrame

	if frameCorner then
		local bgCorner = Instance.new("UICorner")
		bgCorner.CornerRadius = frameCorner.CornerRadius
		bgCorner.Parent = bg
	end

	local tint = Instance.new("Frame")
	tint.Name = "PieHubBgTint"
	tint.Size = UDim2.fromScale(1, 1)
	tint.Position = UDim2.fromScale(0, 0)
	tint.BorderSizePixel = 0
	tint.Active = false
	tint.Selectable = false
	tint.ZIndex = targetBgZ + 1
	tint.Parent = mainFrame

	if frameCorner then
		local tintCorner = Instance.new("UICorner")
		tintCorner.CornerRadius = frameCorner.CornerRadius
		tintCorner.Parent = tint
	end

	bgImageObj = bg
	bgTintObj = tint

	-- [FIX] Urutan: tema & background dulu, logo terakhir + dibungkus pcall
	InterceptHeaderControls(mainFrame)
	ClassifyMainFrame(mainFrame)
	AddTabSpacing(mainFrame)
	ApplyThemeColors()
	ResolveAndLoadImage(bg, BG_ASSET_ID)
	pcall(AddTitleLogo, mainFrame)

	print("[PieHub] Styled successfully with theme:", CurrentTheme().Name)
end

-- =====================================================================
-- RUNNER SCRIPT (GAMES + UNIVERSAL)
-- =====================================================================
local function RunScript(name, url, raw)
	Notify("PieHub", "Loading " .. name .. "...", 3)
	task.spawn(function()
		local ok, err = pcall(function()
			local src = game:HttpGet(url, raw == true)
			local fn = loadstring(src)
			if type(fn) ~= "function" then
				error("loadstring returned nil (script gagal di-compile)")
			end
			fn()
		end)
		if ok then
			Notify("PieHub", name .. " berhasil dijalankan.", 3)
		else
			warn(string.format("[PieHub] %s failed: %s", name, tostring(err)))
			Notify("PieHub Error", name .. " gagal. Cek F9.", 4)
		end
	end)
end

-- =====================================================================
-- TAB 1: HOME
-- =====================================================================
local homeTab = MyWindow:CreateTab("Home")

homeTab:CreateButton("Info: Project PieHub (Keyless)", function()
	Notify("Project PieHub", "Theme: " .. CurrentTheme().Name .. " | Home / Games / Universal / Settings.", 4)
end)

homeTab:CreateButton("Copy Website URL", function()
	CopyText("Project PieHub Website", WEBSITE_URL)
end)

homeTab:CreateButton("Copy Discord Invite", function()
	CopyText("PieHub Discord", DISCORD_URL)
end)

homeTab:CreateButton("Test Notification", function()
	Notify("PieHub", "UI and notifications are working smoothly!", 3)
end)

-- =====================================================================
-- TAB 2: GAMES (URUT ALFABET)
-- =====================================================================
local gamesTab = MyWindow:CreateTab("Games")

local gameList = {
	{ Name = "8 Ball Duel",        URL = "https://raw.githubusercontent.com/carvxz/Cpioa/refs/heads/main/Cpioa.md", Raw = true },
	{ Name = "Adopt Me",           URL = "https://raw.githubusercontent.com/projectRverse/MainADM/refs/heads/main/MainguiAdoptMe" },
	{ Name = "Blade Ball",         URL = "https://raw.githubusercontent.com/projectRverse/BladeBallProject/refs/heads/main/BladeBallProject.lua" },
	{ Name = "Crazy 8 Ball",       URL = "https://gist.githubusercontent.com/David566734/f57e7529de918c262a94ed814d51242e/raw/" },
	{ Name = "Criminality",        URL = "https://api.jnkie.com/api/v1/luascripts/public/ee5bbd3f9f5bd55cbb35364acc0e69619c6c8e9b2e1d72897620ad206cae87f1/download" },
	{ Name = "Fisch",              URL = "https://raw.githubusercontent.com/projectRverse/ProjectFischLoader/refs/heads/main/KeylessLoader" },
	{ Name = "Locked in Fishing",  URL = "https://raw.githubusercontent.com/UniversalScriptHub/lockedfishing/refs/heads/main/piehub" },
	{ Name = "Murder Mystery 2",   URL = "https://raw.githubusercontent.com/projectRverse/ProjectMM2/refs/heads/main/ProjectMM2Keyless.lua" },
	{ Name = "Sniper Arena",       URL = "https://cloverhub.app/clover.lua" },
	{ Name = "Steal a Brainrot",   URL = "https://raw.githubusercontent.com/UniversalScriptHub/PieScriptV2/refs/heads/main/PieV2LoaderSAB" },
	{ Name = "Toilet Tower Defence", URL = "https://raw.githubusercontent.com/projectRverse/ProjectTTD/refs/heads/main/TTDProject.Lua" },
	{ Name = "Zone Stalker",       URL = "https://riftscripts.up.railway.app/api/v1/hub" },
}

table.sort(gameList, function(a, b)
	return a.Name:lower() < b.Name:lower()
end)

for _, entry in ipairs(gameList) do
	gamesTab:CreateButton(entry.Name, function()
		if entry.URL then
			RunScript(entry.Name, entry.URL, entry.Raw)
		else
			Notify("PieHub", entry.Name .. " — loader belum tersedia.", 3)
		end
		print("[PieHub] Game selected:", entry.Name)
		if autoHidePreview then
			SetWindowVisible(false)
			Notify("PieHub", "Menu hidden. Tap the [P] button to reopen.", 3)
		end
	end)
end

gamesTab:CreateToggle("Auto Hide After Click (Preview)", function(state)
	autoHidePreview = state
end)

-- =====================================================================
-- TAB 3: UNIVERSAL
-- =====================================================================
local universalTab = MyWindow:CreateTab("Universal")

universalTab:CreateButton("Free Emote + UGC Animation", function()
	RunScript("Free Emote + UGC Animation", "https://raw.githubusercontent.com/7yd7/Hub/refs/heads/Branch/GUIS/Emotes.lua")
end)

universalTab:CreateButton("Infinity Yield", function()
	RunScript("Infinity Yield", "https://scriptblox.com/raw/Universal-Script-Infinity-Yield-230522")
end)

universalTab:CreateButton("M7 Hub", function()
	RunScript("M7 Hub", "https://mois7.xyz/loader")
end)

universalTab:CreateButton("Universal Rail Hub (FPS)", function()
	RunScript("Universal Rail Hub", "https://scriptblox.com/raw/Universal-Script-Universal-Rail-Hub-V-4-239956")
end)

universalTab:CreateToggle("Auto Hide After Click (Preview)", function(state)
	autoHidePreview = state
end)

-- =====================================================================
-- TAB 4: SETTINGS
-- =====================================================================
local settingsTab = MyWindow:CreateTab("Settings")

settingsTab:CreateButton("Cycle Color Theme (3 Presets)", function()
	themeIndex = (themeIndex % #THEMES) + 1
	ApplyThemeColors()
	Notify("PieHub Theme", "Switched to: " .. CurrentTheme().Name, 3)
end)

settingsTab:CreateToggle("Hide Background", function(state)
	bgEnabled = not state
	ApplyThemeColors()
end)

settingsTab:CreateSlider("Background Transparency (%)", 0, 95, 8, function(value)
	bgTransparency = math.clamp(value, 0, 95) / 100
	UpdateBackgroundVisual()
end)

settingsTab:CreateSlider("Dark Overlay Tint (%)", 0, 90, 42, function(value)
	overlayOpacity = math.clamp(value, 0, 90) / 100
	UpdateBackgroundVisual()
end)

settingsTab:CreateButton("Re-apply Theme & Background", function()
	ApplyBackgroundAndTheme()
	Notify("PieHub", "Theme & background re-applied (" .. CurrentTheme().Name .. ").", 3)
end)

settingsTab:CreateToggle("Hide Floating P Button", function(state)
	if toggleBtn then
		toggleBtn.Visible = not state
	end
end)

settingsTab:CreateSlider("Floating P Button Size", 36, 72, 48, function(size)
	if toggleBtn then
		toggleBtn.Size = UDim2.fromOffset(size, size)
		toggleBtn.TextSize = math.floor(size * 0.45)
	end
end)

settingsTab:CreateButton("Reset P Button Position", function()
	if toggleBtn then
		toggleBtn.Position = UDim2.new(0, 20, 0.5, -24)
		Notify("PieHub", "Floating P button reset to middle-left.", 2)
	end
end)

settingsTab:CreateButton("Hide Menu", function()
	SetWindowVisible(false)
	Notify("PieHub", "Menu hidden. Tap the [P] button to reopen.", 2.5)
end)

settingsTab:CreateButton("Unload / Destroy UI", function()
	UnloadPieHub()
end)

-- =====================================================================
-- FLOATING DRAGGABLE "P" BUTTON
-- =====================================================================
local guiParent = GetGuiContainers()[1]
if guiParent then
	local oldToggle = guiParent:FindFirstChild("PieHubFloatingToggle")
	if oldToggle then
		oldToggle:Destroy()
	end

	toggleGui = Instance.new("ScreenGui")
	toggleGui.Name = "PieHubFloatingToggle"
	toggleGui.ResetOnSpawn = false
	toggleGui.DisplayOrder = 999999
	toggleGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	toggleGui.Parent = guiParent

	toggleBtn = Instance.new("TextButton")
	toggleBtn.Name = "PieHubBtn"
	toggleBtn.Size = UDim2.fromOffset(48, 48)
	toggleBtn.Position = UDim2.new(0, 20, 0.5, -24)
	toggleBtn.BorderSizePixel = 0
	toggleBtn.Text = "P"
	toggleBtn.Font = Enum.Font.GothamBlack
	toggleBtn.TextSize = 22
	toggleBtn.Active = true
	toggleBtn.AutoButtonColor = true
	toggleBtn.Parent = toggleGui

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(1, 0)
	corner.Parent = toggleBtn

	toggleStroke = Instance.new("UIStroke")
	toggleStroke.Thickness = 2
	toggleStroke.Parent = toggleBtn

	ApplyFloatingButtonTheme()

	-- Clean single-pointer drag/tap tracker (PC mouse + mobile touch)
	local activeInput = nil
	local moved = false
	local dragStart = nil
	local startPos = nil

	TrackConnection(toggleBtn.InputBegan:Connect(function(input)
		if activeInput ~= nil then
			return
		end
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			activeInput = input
			moved = false
			dragStart = input.Position
			startPos = toggleBtn.Position
		end
	end))

	TrackConnection(UserInputService.InputChanged:Connect(function(input)
		if not activeInput then
			return
		end
		local isMatchingPointer = (input == activeInput)
			or (activeInput.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement)
		if isMatchingPointer then
			local delta = input.Position - dragStart
			if delta.Magnitude > 8 then
				moved = true
				toggleBtn.Position = UDim2.new(
					startPos.X.Scale,
					startPos.X.Offset + delta.X,
					startPos.Y.Scale,
					startPos.Y.Offset + delta.Y
				)
			end
		end
	end))

	TrackConnection(UserInputService.InputEnded:Connect(function(input)
		if input == activeInput then
			local wasTap = not moved
			activeInput = nil
			moved = false
			if wasTap then
				ToggleWindow()
			end
		end
	end))
end

-- Wait for layout pass to finalize AbsoluteSize/AbsolutePosition across elements
task.wait(0.15)
RunService.Heartbeat:Wait()
pcall(ApplyBackgroundAndTheme)

Notify("PieHub Loaded", "Theme: " .. CurrentTheme().Name .. " | Logo + spacing + Universal tab added!", 4)
