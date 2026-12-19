--[[
    ╔══════════════════════════════════════════════════════════════╗
    ║  MELOW LIB  -  UI Library ala Maru Hub (dark glass + tema)    ║
    ╚══════════════════════════════════════════════════════════════╝
    Satu file. Cara pakai (lihat file Example):

        local MelowLib = loadstring(game:HttpGet("LINK_RAW_FILE_INI"))()
        local Lib = MelowLib.new()
        local KS = Lib:CreateKeySystem({ Title = "Authentication", Theme = "Melow Pastel", Webhook = "...", ReportWebhook = "..." })
        KS:CreateButton({ Description = "Verify", Callback = function() if KS:IsKeyValid() then KS:Destroy() ... end end })

    Key valid = diawali "Melow-" (contoh: Melow-A1B2C3D4). Kalau tidak, UI tidak akan terbuka.

    ELEMEN (Tab:...): CreateSection, CreateParagraph, CreateLabel, CreateDivider, CreateToggle, CreateButton, CreateSlider,
        CreateDropdown (single / Multi=true), CreateMultiDropdown, CreateFinder (dropdown + kolom cari), CreateTextbox,
        CreateKeybind, CreateColorPicker
    WINDOW: CreateTab, CreateSeparator, Notify, SetTheme, Toggle, Destroy, SaveConfig, LoadConfig
    Semua ikon pakai Lucide: Icon = "home", "sword", "settings", dll (https://lucide.dev/icons)
]]

local env = (getgenv and getgenv()) or _G
if type(env.__MelowLibCleanup) == "function" then pcall(env.__MelowLibCleanup) end

local function svc(n)
	local s = game:GetService(n)
	if cloneref then local ok, c = pcall(cloneref, s); if ok and c then return c end end
	return s
end
local Players = svc("Players")
local TweenService = svc("TweenService")
local UIS = svc("UserInputService")
local RunService = svc("RunService")
local HttpService = svc("HttpService")
local Stats = svc("Stats")
local LP = Players.LocalPlayer

local V2, UD, C3 = Vector2.new, UDim2.new, Color3.fromRGB
local WHITE = C3(255, 255, 255)
local TEXT = C3(238, 242, 250)
local SUB = C3(160, 172, 194)
local ICON_DEFAULT = "rbxassetid://71806996756637"
local DISCORD_CODE = "qEksRD44Sg"
local DISCORD_URL = "https://discord.gg/" .. DISCORD_CODE
local TIKTOK_URL = "https://www.tiktok.com/@melow.hub"

-- ============================================================ 25 TEMA
local Themes = {}
local function th(name, bg, a, b, c)
	Themes[#Themes + 1] = { name = name, bg = C3(bg[1], bg[2], bg[3]), a = C3(a[1], a[2], a[3]), b = C3(b[1], b[2], b[3]), c = C3(c[1], c[2], c[3]) }
end
th("Melow Pastel", { 17, 17, 30 }, { 140, 212, 255 }, { 196, 160, 255 }, { 255, 166, 218 }) -- bawaan: biru muda, ungu muda, pink muda
th("Maru Teal", { 14, 26, 31 }, { 88, 224, 196 }, { 60, 190, 220 }, { 130, 240, 205 })
th("Ocean", { 10, 20, 34 }, { 70, 170, 255 }, { 90, 120, 255 }, { 120, 220, 255 })
th("Sakura", { 28, 16, 24 }, { 255, 150, 200 }, { 255, 190, 220 }, { 255, 120, 170 })
th("Lavender", { 20, 16, 34 }, { 170, 130, 255 }, { 210, 170, 255 }, { 140, 160, 255 })
th("Aurora", { 12, 24, 28 }, { 100, 240, 200 }, { 170, 130, 255 }, { 90, 200, 255 })
th("Sunset", { 30, 16, 20 }, { 255, 150, 90 }, { 255, 90, 160 }, { 255, 200, 110 })
th("Mint", { 12, 26, 24 }, { 120, 240, 190 }, { 140, 220, 255 }, { 190, 255, 210 })
th("Midnight", { 12, 12, 30 }, { 120, 140, 255 }, { 190, 140, 255 }, { 90, 110, 220 })
th("Crimson", { 28, 12, 14 }, { 255, 80, 100 }, { 255, 130, 110 }, { 220, 50, 80 })
th("Royal Gold", { 26, 22, 12 }, { 255, 210, 100 }, { 255, 160, 90 }, { 255, 235, 150 })
th("Forest", { 12, 24, 16 }, { 130, 230, 130 }, { 200, 240, 120 }, { 90, 190, 110 })
th("Glacier", { 14, 22, 30 }, { 170, 230, 255 }, { 220, 210, 255 }, { 120, 200, 240 })
th("Neon Pink", { 26, 10, 24 }, { 255, 70, 200 }, { 190, 90, 255 }, { 255, 130, 230 })
th("Cyberpunk", { 14, 10, 30 }, { 255, 70, 200 }, { 70, 230, 255 }, { 255, 230, 90 })
th("Lava", { 28, 12, 10 }, { 255, 110, 70 }, { 255, 200, 80 }, { 230, 70, 50 })
th("Candy", { 26, 18, 30 }, { 255, 150, 220 }, { 150, 220, 255 }, { 255, 230, 150 })
th("Slate", { 16, 18, 22 }, { 150, 170, 200 }, { 120, 140, 170 }, { 190, 205, 225 })
th("Rose Gold", { 28, 18, 18 }, { 240, 170, 150 }, { 255, 200, 180 }, { 210, 130, 130 })
th("Emerald", { 10, 24, 18 }, { 60, 220, 140 }, { 100, 240, 180 }, { 40, 180, 110 })
th("Amethyst", { 22, 12, 30 }, { 190, 110, 255 }, { 150, 90, 230 }, { 230, 160, 255 })
th("Peach", { 30, 20, 16 }, { 255, 180, 130 }, { 255, 150, 150 }, { 255, 215, 170 })
th("Sky", { 12, 22, 34 }, { 120, 200, 255 }, { 150, 170, 255 }, { 170, 235, 255 })
th("Ember", { 24, 16, 12 }, { 255, 170, 70 }, { 255, 110, 70 }, { 255, 210, 120 })
th("Mono", { 14, 14, 16 }, { 230, 230, 235 }, { 170, 170, 180 }, { 255, 255, 255 })
local ThemeAlias = { blue = "Ocean", purple = "Amethyst", pink = "Sakura", green = "Forest", red = "Crimson", teal = "Maru Teal", dark = "Mono", gold = "Royal Gold", orange = "Sunset" }

local function tokensOf(t)
	return {
		BG = t.bg, SIDE = t.bg:Lerp(C3(0, 0, 0), 0.3), CARD = t.bg:Lerp(WHITE, 0.075), CARD2 = t.bg:Lerp(WHITE, 0.14),
		STROKE = t.a:Lerp(t.bg, 0.78), ACC = t.a, ACC2 = t.b, ACC3 = t.c,
	}
end
local T = tokensOf(Themes[1])
T.TXT, T.SUBC, T.GOOD, T.BAD, T.WARN = TEXT, SUB, C3(90, 235, 150), C3(255, 100, 120), C3(255, 205, 90)
local ThemeIdx, themeConn, ThemeFns = 1, nil, {}

local function themed(inst, prop, token)
	local alive = true
	inst.Destroying:Connect(function() alive = false end)
	local function f()
		if not alive then return false end
		inst[prop] = T[token]
	end
	f()
	ThemeFns[#ThemeFns + 1] = f
end
local function themedGrad(g, ...)
	local toks = { ... }
	local alive = true
	g.Destroying:Connect(function() alive = false end)
	local function f()
		if not alive then return false end
		local n, ks = #toks, {}
		if n == 1 then
			ks = { ColorSequenceKeypoint.new(0, T[toks[1]]), ColorSequenceKeypoint.new(1, T[toks[1]]) }
		else
			for i, tk in ipairs(toks) do ks[i] = ColorSequenceKeypoint.new((i - 1) / (n - 1), T[tk]) end
		end
		g.Color = ColorSequence.new(ks)
	end
	f()
	ThemeFns[#ThemeFns + 1] = f
end
local function themeIndex(v)
	if type(v) == "number" then return Themes[v] and v or nil end
	if type(v) ~= "string" then return nil end
	local q = v:lower()
	if ThemeAlias[q] then q = ThemeAlias[q]:lower() end
	for i, t in ipairs(Themes) do if t.name:lower() == q then return i end end
end
local function setTheme(v, instant)
	local idx = themeIndex(v)
	if not idx then return false end
	ThemeIdx = idx
	local to = tokensOf(Themes[idx])
	local from = {}
	for k in pairs(to) do from[k] = T[k] end
	if themeConn then themeConn:Disconnect() end
	local t0 = os.clock()
	local function step(a)
		for k, c in pairs(to) do T[k] = from[k]:Lerp(c, a) end
		for i = #ThemeFns, 1, -1 do
			local ok, r = pcall(ThemeFns[i])
			if not ok or r == false then table.remove(ThemeFns, i) end
		end
	end
	if instant then step(1) return true end
	themeConn = RunService.RenderStepped:Connect(function()
		local a = math.min(1, (os.clock() - t0) / 0.6)
		a = a * a * (3 - 2 * a)
		step(a)
		if a >= 1 and themeConn then themeConn:Disconnect(); themeConn = nil end
	end)
	return true
end

-- ============================================================ UTIL
local Conns = {}
local function new(class, props, parent)
	local o = Instance.new(class)
	if props then for k, v in pairs(props) do o[k] = v end end
	if parent then o.Parent = parent end
	return o
end
local function tw(o, t, props, style, dir)
	local x = TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
	x:Play()
	return x
end
local function corner(o, r) return new("UICorner", { CornerRadius = (r == "full") and UDim.new(1, 0) or UDim.new(0, r) }, o) end
local function stroke(o, col, th2, tr)
	return new("UIStroke", { Color = col or WHITE, Thickness = th2 or 1, Transparency = tr or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, o)
end
local function pad(o, l, t, r, b) return new("UIPadding", { PaddingLeft = UDim.new(0, l), PaddingTop = UDim.new(0, t), PaddingRight = UDim.new(0, r), PaddingBottom = UDim.new(0, b) }, o) end
local function list(o, gap, dir, ha, va)
	return new("UIListLayout", {
		Padding = UDim.new(0, gap or 0), FillDirection = dir or Enum.FillDirection.Vertical, SortOrder = Enum.SortOrder.LayoutOrder,
		HorizontalAlignment = ha or Enum.HorizontalAlignment.Left, VerticalAlignment = va or Enum.VerticalAlignment.Top,
	}, o)
end
local function text(parent, p)
	local d = { BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = TEXT, TextXAlignment = Enum.TextXAlignment.Left, BorderSizePixel = 0 }
	for k, v in pairs(p) do d[k] = v end
	return new("TextLabel", d, parent)
end
local function bind(sig, fn)
	local c = sig:Connect(fn)
	Conns[#Conns + 1] = c
	return c
end
local function rndName(n) local s = {}; for i = 1, n do s[i] = string.char(math.random(97, 122)) end; return table.concat(s) end
local function asset(v)
	if v == nil or v == "" then return ICON_DEFAULT end
	if type(v) == "number" or tostring(v):match("^%d+$") then return "rbxassetid://" .. tostring(v) end
	return tostring(v)
end
local function isPress(i) return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch end
local function isMove(i) return i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch end
local function viewport()
	local cam = workspace.CurrentCamera
	return cam and cam.ViewportSize or V2(1280, 720)
end
local function guiParent()
	local ok, p = pcall(function() return (gethui and gethui()) or game:GetService("CoreGui") end)
	if ok and p then return p end
	return LP:WaitForChild("PlayerGui")
end
local function fmt(v, inc)
	if inc >= 1 then return tostring(math.floor(v + 0.5)) end
	local d = math.max(0, -math.floor(math.log(inc, 10) + 1e-9))
	return string.format("%." .. d .. "f", v)
end
local function copy(s) if setclipboard then pcall(setclipboard, s) elseif toclipboard then pcall(toclipboard, s) end end
local function httpReq(t)
	local f = (syn and syn.request) or (http and http.request) or http_request or request
	if f then return f(t) end
end
local function fmtTime(sec)
	sec = math.max(0, math.floor(sec))
	return string.format("%02d:%02d:%02d", math.floor(sec / 3600), math.floor(sec / 60) % 60, sec % 60)
end
local function ensureFolder(p) pcall(function() if makefolder and not (isfolder and isfolder(p)) then makefolder(p) end end) end
local function readJson(path)
	if not (isfile and readfile and isfile(path)) then return nil end
	local ok, d = pcall(function() return HttpService:JSONDecode(readfile(path)) end)
	return ok and type(d) == "table" and d or nil
end
local function writeJson(path, data)
	if not writefile then return false end
	return pcall(function() writefile(path, HttpService:JSONEncode(data)) end)
end
local function makeDrag(handle, target, onTap)
	local dragging, moved, sm, sp = false, false, nil, nil
	handle.InputBegan:Connect(function(i)
		if isPress(i) then dragging, moved, sm, sp = true, false, i.Position, target.Position end
	end)
	bind(UIS.InputChanged, function(i)
		if dragging and isMove(i) then
			local d = i.Position - sm
			if d.Magnitude > 6 then moved = true end
			if moved then target.Position = UD(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y) end
		end
	end)
	bind(UIS.InputEnded, function(i)
		if dragging and isPress(i) then
			dragging = false
			if not moved and onTap then onTap() end
		end
	end)
end

-- ============================================================ IKON LUCIDE
local IconLib, IconTried, PendingIcons = nil, false, {}
local GLYPH = {
	["key-round"] = "🔑", users = "👥", bug = "🐞", palette = "🎨", minus = "–", x = "×", search = "⌕", ["chevron-down"] = "▾",
	["chevron-right"] = "›", check = "✓", settings = "⚙", home = "⌂", save = "💾", user = "👤", sword = "⚔", eye = "👁", zap = "⚡",
	star = "★", shield = "🛡", info = "i", ["circle-check"] = "✓", ["circle-x"] = "✕", ["triangle-alert"] = "⚠", send = "➤", copy = "⧉",
	["toggle-right"] = "◉", ["sliders-horizontal"] = "☰", ["mouse-pointer-click"] = "☝", ["list"] = "≡", ["keyboard"] = "⌨", type = "T",
	["text-cursor-input"] = "I", clock = "◷", refresh = "⟳", ["message-circle"] = "💬", video = "▶", globe = "◍",
}
local function lucideData(name)
	if not IconLib then return nil end
	local tries = {
		function() return IconLib.Icon(name) end,
		function() return IconLib.Icon("lucide:" .. name) end,
		function() return IconLib.Icon(name, "lucide") end,
		function() return IconLib.GetIcon and IconLib.GetIcon(name) end,
	}
	for _, f in ipairs(tries) do
		local ok, r = pcall(f)
		if ok and r then
			if type(r) == "table" then
				local img = r[1] or r.Image or r.Asset or r.assetId or r.AssetId
				local rect = type(r[2]) == "table" and r[2] or r
				local pos = rect.ImageRectPosition or rect.ImageRectOffset or rect.Position
				local sz = rect.ImageRectSize or rect.Size
				if img then return { Image = img, Pos = pos, Size = sz } end
			elseif type(r) == "string" then
				return { Image = r }
			end
		end
	end
end
task.spawn(function()
	local ok, lib = pcall(function() return loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua"))() end)
	if ok and type(lib) == "table" then
		IconLib = lib
		pcall(function() if lib.SetIconsType then lib.SetIconsType("lucide") end end)
	end
	IconTried = true
	local p = PendingIcons
	PendingIcons = {}
	for _, f in ipairs(p) do pcall(f) end
end)
-- color: token string ("ACC", "TXT", "SUBC") atau Color3
local function makeIcon(parent, name, px, color)
	local holder = new("Frame", { Size = UD(0, px, 0, px), BackgroundTransparency = 1 }, parent)
	local raw = tostring(name or "")
	local nm = (raw:gsub("^lucide:", ""))
	local img = new("ImageLabel", { Size = UD(1, 0, 1, 0), BackgroundTransparency = 1, Visible = false }, holder)
	local txt = new("TextLabel", { Size = UD(1, 0, 1, 0), BackgroundTransparency = 1, Text = GLYPH[nm] or "•", Font = Enum.Font.GothamBold, TextSize = math.floor(px * 0.78) }, holder)
	local function setColor(c)
		if type(c) == "string" then c = T[c] end
		img.ImageColor3 = c
		txt.TextColor3 = c
	end
	if type(color) == "string" then
		themed(img, "ImageColor3", color)
		themed(txt, "TextColor3", color)
	else
		setColor(color or TEXT)
	end
	local function try()
		if raw:match("^rbxasset") or raw:match("^%d+$") then
			img.Image = asset(raw); img.Visible = true; txt.Visible = false
			return true
		end
		local d = lucideData(nm)
		if d then
			img.Image = asset(d.Image)
			if d.Pos then img.ImageRectOffset = d.Pos end
			if d.Size then img.ImageRectSize = d.Size end
			img.Visible = true; txt.Visible = false
			return true
		end
		return false
	end
	if raw ~= "" and not try() and not IconTried then PendingIcons[#PendingIcons + 1] = try end
	return holder, setColor
end

-- ============================================================ ROOT / POPUP / NOTIFY
local Root, Overlay, NotifyHolder
local function getRoot()
	if Root and Root.Parent then return Root end
	Root = new("ScreenGui", { Name = rndName(12), ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 999, ZIndexBehavior = Enum.ZIndexBehavior.Sibling })
	pcall(function() if syn and syn.protect_gui then syn.protect_gui(Root) end end)
	Root.Parent = guiParent()
	Overlay = new("Frame", { Name = "o", Size = UD(1, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 50 }, Root)
	NotifyHolder = new("Frame", { Name = "n", AnchorPoint = V2(1, 1), Position = UD(1, -14, 1, -14), Size = UD(0, 270, 1, -28), BackgroundTransparency = 1, ZIndex = 60 }, Root)
	list(NotifyHolder, 8, Enum.FillDirection.Vertical, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Bottom)
	return Root
end
local Popup
local function closePopup()
	if not Popup then return end
	local p = Popup
	Popup = nil
	if p.onClose then pcall(p.onClose) end
	pcall(function() p.blocker:Destroy() end)
	pcall(function() p.menu:Destroy() end)
end
local function showPopup(menu, onClose)
	closePopup()
	getRoot()
	local blocker = new("TextButton", { Size = UD(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false }, Overlay)
	menu.Parent = Overlay
	Popup = { blocker = blocker, menu = menu, onClose = onClose }
	blocker.MouseButton1Down:Connect(closePopup)
	return Popup
end
local function placeMenu(menu, anchor, w, h)
	local vp = viewport()
	local ap, as = anchor.AbsolutePosition, anchor.AbsoluteSize
	local x = math.clamp(ap.X + as.X - w, 6, math.max(6, vp.X - w - 6))
	local y = ap.Y + as.Y + 4
	if y + h > vp.Y - 6 then y = math.max(6, ap.Y - h - 4) end
	menu.Position = UD(0, x, 0, y)
end
local function menuFrame(w, h)
	local m = new("Frame", { Size = UD(0, w, 0, h), BorderSizePixel = 0, ClipsDescendants = true })
	themed(m, "BackgroundColor3", "CARD2")
	corner(m, 12)
	themed(stroke(m, WHITE, 1, 0.3), "Color", "STROKE")
	return m
end

local NList = {}
local function notify(o)
	getRoot()
	o = o or {}
	local dur = o.Duration or 4
	local desc = o.Description or o.Content
	local sig = tostring(o.Title) .. "|" .. tostring(desc)
	for i = #NList, 1, -1 do
		local n = NList[i]
		if n.sig == sig or #NList >= 4 then pcall(function() n.wrap:Destroy() end); table.remove(NList, i) end
	end
	local ty = o.Type
	local colTok = ty == "Error" and "BAD" or (ty == "Warn" and "WARN" or (ty == "Success" and "GOOD" or "ACC"))
	local icn = ty == "Error" and "circle-x" or (ty == "Warn" and "triangle-alert" or (ty == "Success" and "circle-check" or "info"))
	local wrap = new("Frame", { Size = UD(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 }, NotifyHolder)
	local card = new("CanvasGroup", { Size = UD(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Position = UD(0, 290, 0, 0), BorderSizePixel = 0, GroupTransparency = 1 }, wrap)
	themed(card, "BackgroundColor3", "CARD2")
	corner(card, 14)
	themed(stroke(card, WHITE, 1, 0.3), "Color", "STROKE")
	local body = new("Frame", { Size = UD(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 }, card)
	pad(body, 48, 11, 12, 14)
	list(body, 3)
	local ib = new("Frame", { Position = UD(0, 12, 0, 10), Size = UD(0, 26, 0, 26), BackgroundTransparency = 0.82, BorderSizePixel = 0 }, card)
	themed(ib, "BackgroundColor3", colTok)
	corner(ib, 8)
	local ic = makeIcon(ib, icn, 15, colTok)
	ic.Position = UD(0.5, -7, 0.5, -7)
	text(body, { Size = UD(1, 0, 0, 16), Text = tostring(o.Title or "Melow"), Font = Enum.Font.GothamBold, TextSize = 13, LayoutOrder = 1, TextTruncate = Enum.TextTruncate.AtEnd })
	if desc and desc ~= "" then
		text(body, { Size = UD(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Text = tostring(desc), TextColor3 = SUB, TextSize = 11, TextWrapped = true, LayoutOrder = 2 })
	end
	local bar = new("Frame", { AnchorPoint = V2(0, 1), Position = UD(0, 0, 1, 0), Size = UD(1, 0, 0, 2), BackgroundColor3 = WHITE, BorderSizePixel = 0 }, card)
	themedGrad(new("UIGradient", {}, bar), "ACC", "ACC2", "ACC3")
	NList[#NList + 1] = { sig = sig, wrap = wrap }
	tw(card, 0.5, { Position = UD(0, 0, 0, 0), GroupTransparency = 0 }, Enum.EasingStyle.Back)
	tw(bar, dur, { Size = UD(0, 0, 0, 2) }, Enum.EasingStyle.Linear)
	task.delay(dur, function()
		if not card.Parent then return end
		tw(card, 0.3, { Position = UD(0, 290, 0, 0), GroupTransparency = 1 })
		task.wait(0.32)
		pcall(function() wrap:Destroy() end)
		for i, n in ipairs(NList) do if n.wrap == wrap then table.remove(NList, i) break end end
	end)
end

-- ============================================================ UPDATER BERSAMA
local Updaters, Tickers, tickAcc = {}, {}, 0
local FPS, fpsAcc, fpsN = 60, 0, 0
bind(RunService.RenderStepped, function(dt)
	fpsAcc, fpsN = fpsAcc + dt, fpsN + 1
	if fpsAcc >= 0.5 then FPS = math.floor(fpsN / fpsAcc + 0.5); fpsAcc, fpsN = 0, 0 end
	dt = math.min(dt, 0.1)
	for _, f in ipairs(Updaters) do pcall(f, dt) end
	tickAcc = tickAcc + dt
	if tickAcc >= 1 then
		tickAcc = 0
		for _, f in ipairs(Tickers) do pcall(f) end
	end
end)
local function getPing()
	local ok, v = pcall(function() return Stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
	return ok and math.floor(v + 0.5) or 0
end

-- ============================================================ PICKER (dropdown / multi / finder)
local function openPicker(anchor, cfg)
	local values = cfg.values or {}
	local multi = cfg.multi
	local sel = {}
	if multi then
		for _, v in ipairs(cfg.selected or {}) do sel[v] = true end
	elseif cfg.selected ~= nil then
		sel[cfg.selected] = true
	end
	local w = math.max(anchor.AbsoluteSize.X, cfg.minWidth or 180)
	local showSearch = cfg.search or #values > 9
	local rows = math.min(math.max(#values, 1), 6)
	local top = showSearch and 42 or 0
	local bot = multi and 40 or 0
	local h = rows * 30 + 10 + top + bot
	local menu = menuFrame(w, 0)
	placeMenu(menu, anchor, w, h)
	local box
	if showSearch then
		local f = new("Frame", { Position = UD(0, 8, 0, 8), Size = UD(1, -16, 0, 30), BackgroundTransparency = 0.5, BorderSizePixel = 0 }, menu)
		themed(f, "BackgroundColor3", "BG")
		corner(f, 8)
		local si = makeIcon(f, "search", 14, "SUBC")
		si.Position = UD(0, 9, 0.5, -7)
		box = new("TextBox", { Position = UD(0, 30, 0, 0), Size = UD(1, -36, 1, 0), BackgroundTransparency = 1, Text = "", PlaceholderText = "Cari...", PlaceholderColor3 = SUB, TextColor3 = TEXT, Font = Enum.Font.GothamMedium, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false }, f)
	end
	local sc = new("ScrollingFrame", { Position = UD(0, 0, 0, top), Size = UD(1, 0, 1, -(top + bot)), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2, CanvasSize = UD(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y }, menu)
	themed(sc, "ScrollBarImageColor3", "ACC")
	pad(sc, 5, 5, 5, 5)
	list(sc, 0)
	local marks = {}
	local function current()
		local out = {}
		for _, v in ipairs(values) do if sel[v] then out[#out + 1] = v end end
		return out
	end
	local function paint()
		for name, m in pairs(marks) do
			local on = sel[name] and true or false
			m.chk.Visible = on
			m.btn.TextColor3 = on and T.ACC or TEXT
		end
	end
	if #values == 0 then text(sc, { Size = UD(1, 0, 0, 28), Text = "Kosong", TextColor3 = SUB, TextXAlignment = Enum.TextXAlignment.Center }) end
	for i, name in ipairs(values) do
		local it = new("TextButton", { Size = UD(1, 0, 0, 30), BackgroundColor3 = WHITE, BackgroundTransparency = 1, Text = "  " .. tostring(name), Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = TEXT, TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false, LayoutOrder = i, BorderSizePixel = 0 }, sc)
		corner(it, 8)
		local chk = makeIcon(it, "check", 14, "ACC")
		chk.AnchorPoint = V2(1, 0.5)
		chk.Position = UD(1, -8, 0.5, 0)
		chk.Visible = false
		marks[name] = { btn = it, chk = chk, row = it }
		it.MouseEnter:Connect(function() tw(it, 0.12, { BackgroundTransparency = 0.9 }) end)
		it.MouseLeave:Connect(function() tw(it, 0.18, { BackgroundTransparency = 1 }) end)
		it.Activated:Connect(function()
			if multi then
				sel[name] = (not sel[name]) or nil
				paint()
				if cfg.onChange then cfg.onChange(current()) end
			else
				sel = { [name] = true }
				if cfg.onChange then cfg.onChange(name) end
				closePopup()
			end
		end)
	end
	if multi then
		local fr = new("Frame", { AnchorPoint = V2(0, 1), Position = UD(0, 0, 1, 0), Size = UD(1, 0, 0, 40), BackgroundTransparency = 1 }, menu)
		local function mini(label, x, fn)
			local b = new("TextButton", { Position = UD(x, x == 0 and 8 or 4, 0, 6), Size = UD(0.5, -12, 0, 28), BackgroundTransparency = 0.82, Text = label, Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = TEXT, AutoButtonColor = false, BorderSizePixel = 0 }, fr)
			themed(b, "BackgroundColor3", "ACC")
			corner(b, 8)
			b.Activated:Connect(fn)
		end
		mini("Pilih semua", 0, function()
			for _, v in ipairs(values) do sel[v] = true end
			paint()
			if cfg.onChange then cfg.onChange(current()) end
		end)
		mini("Hapus", 0.5, function()
			sel = {}
			paint()
			if cfg.onChange then cfg.onChange(current()) end
		end)
	end
	if box then
		box:GetPropertyChangedSignal("Text"):Connect(function()
			local q = box.Text:lower()
			for name, m in pairs(marks) do m.row.Visible = q == "" or tostring(name):lower():find(q, 1, true) ~= nil end
		end)
	end
	paint()
	showPopup(menu, cfg.onClose)
	tw(menu, 0.28, { Size = UD(0, w, 0, h) }, Enum.EasingStyle.Quint)
end

-- ============================================================ ELEMEN
local Elem = {}
Elem.__index = Elem
function Elem:_apply() if self.Card then self.Card.Visible = (not self.Hidden) and (self._match ~= false) end end
function Elem:_fire(silent)
	if self.Value ~= nil then self.win.Flags[self.Flag] = self.Value end
	for _, f in ipairs(self._sync) do pcall(f, self.Value) end
	if not silent then pcall(self.Callback, self.Value) end
end
function Elem:Get() return self.Value end
function Elem:OnChanged(fn) self._sync[#self._sync + 1] = fn return self end
function Elem:_refreshSearch() self.Search = (tostring(self.Title) .. " " .. tostring(self.Description or "")):lower() end
function Elem:SetTitle(t) self.Title = tostring(t); if self.TitleLbl then self.TitleLbl.Text = self.Title end; self:_refreshSearch() end
function Elem:SetDescription(t)
	self.Description = tostring(t)
	if not self.DescLbl and self.Info then
		self.DescLbl = text(self.Info, { Size = UD(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextColor3 = SUB, TextSize = 11, TextWrapped = true, LayoutOrder = 2 })
	end
	if self.DescLbl then self.DescLbl.Text = self.Description end
	self:_refreshSearch()
end
Elem.SetDesc = Elem.SetDescription
function Elem:SetVisible(v) self.Hidden = not v; self:_apply() end
function Elem:Destroy() self.Destroyed = true; pcall(function() self.Card:Destroy() end) end

local Tab = {}
Tab.__index = Tab

function Tab:_card(kind, o, ctrlW, defIcon)
	o = o or {}
	local win = self.win
	local desc = o.Description or o.Desc
	local el = setmetatable({ Type = kind, Title = tostring(o.Title or o.Name or kind), Description = desc, Flag = o.Flag, Callback = o.Callback or function() end, _sync = {}, win = win, tab = self, _match = true }, Elem)
	self._n = self._n + 1
	local card = new("Frame", { Size = UD(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 0.12, BorderSizePixel = 0, LayoutOrder = self._n }, self.page)
	themed(card, "BackgroundColor3", "CARD")
	corner(card, 12)
	themed(stroke(card, WHITE, 1, 0.35), "Color", "STROKE")
	pad(card, 12, 10, 12, 10)
	list(card, 8)
	card.MouseEnter:Connect(function() tw(card, 0.2, { BackgroundTransparency = 0 }) end)
	card.MouseLeave:Connect(function() tw(card, 0.25, { BackgroundTransparency = 0.12 }) end)
	local row = new("Frame", { Size = UD(1, 0, 0, 38), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 1 }, card)
	local left = 0
	local icoName = o.Icon
	if icoName == nil then icoName = defIcon end
	if icoName and icoName ~= false then
		left = 46
		local box = new("Frame", { AnchorPoint = V2(0, 0.5), Position = UD(0, 0, 0.5, 0), Size = UD(0, 36, 0, 36), BackgroundTransparency = 0.86, BorderSizePixel = 0 }, row)
		themed(box, "BackgroundColor3", "ACC")
		corner(box, 10)
		local ico = makeIcon(box, icoName, 18, "ACC")
		ico.Position = UD(0.5, -9, 0.5, -9)
	end
	local info = new("Frame", { Position = UD(0, left, 0, 0), Size = UD(1, -(left + ctrlW + (ctrlW > 0 and 10 or 0)), 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 }, row)
	list(info, 2)
	if desc then pad(info, 0, 3, 0, 3) end
	el.TitleLbl = text(info, { Size = UD(1, 0, 0, desc and 0 or 36), AutomaticSize = Enum.AutomaticSize.Y, Text = el.Title, Font = Enum.Font.GothamBold, TextSize = 13, TextWrapped = true, TextYAlignment = desc and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center, LayoutOrder = 1 })
	if desc then
		el.DescLbl = text(info, { Size = UD(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Text = tostring(desc), TextColor3 = SUB, TextSize = 11, TextWrapped = true, LayoutOrder = 2 })
	end
	el.Ctrl = new("Frame", { AnchorPoint = V2(1, 0.5), Position = UD(1, 0, 0.5, 0), Size = UD(0, ctrlW, 0, 28), BackgroundTransparency = 1 }, row)
	el.Card, el.Row, el.Info = card, row, info
	el:_refreshSearch()
	win:_register(el, self)
	self.items[#self.items + 1] = el
	return el
end
local function extraRow(el, h) return new("Frame", { Size = UD(1, 0, 0, h), BackgroundTransparency = 1, LayoutOrder = 2 }, el.Card) end
local function hitBtn(el) return new("TextButton", { Size = UD(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", ZIndex = 3 }, el.Row) end
local function pressFx(guiObj)
	local sc = new("UIScale", {}, guiObj)
	return function()
		tw(sc, 0.07, { Scale = 0.97 })
		task.delay(0.08, function() tw(sc, 0.25, { Scale = 1 }, Enum.EasingStyle.Back) end)
	end
end

-- ---- Toggle
function Tab:CreateToggle(o)
	o = o or {}
	local el = self:_card("Toggle", o, 46, "toggle-right")
	local sw = new("Frame", { AnchorPoint = V2(1, 0.5), Position = UD(1, 0, 0.5, 0), Size = UD(0, 44, 0, 24), BackgroundTransparency = 0.82, BorderSizePixel = 0 }, el.Ctrl)
	themed(sw, "BackgroundColor3", "CARD2")
	corner(sw, "full")
	themed(stroke(sw, WHITE, 1, 0.4), "Color", "STROKE")
	local on = new("Frame", { Size = UD(1, 0, 1, 0), BackgroundColor3 = WHITE, BackgroundTransparency = 1, BorderSizePixel = 0 }, sw)
	corner(on, "full")
	themedGrad(new("UIGradient", {}, on), "ACC", "ACC2", "ACC3")
	local knob = new("Frame", { AnchorPoint = V2(0, 0.5), Position = UD(0, 3, 0.5, 0), Size = UD(0, 18, 0, 18), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 2 }, sw)
	corner(knob, "full")
	local function paint(v, instant)
		local pos = v and UD(0, 23, 0.5, 0) or UD(0, 3, 0.5, 0)
		if instant then knob.Position = pos; on.BackgroundTransparency = v and 0 or 1
		else tw(knob, 0.3, { Position = pos }, Enum.EasingStyle.Back); tw(on, 0.25, { BackgroundTransparency = v and 0 or 1 }) end
	end
	function el:Set(v, silent) self.Value = v and true or false; paint(self.Value); self:_fire(silent) end
	hitBtn(el).Activated:Connect(function() el:Set(not el.Value) end)
	el.Value = (o.Default or o.Value) and true or false
	paint(el.Value, true)
	el:_fire(true)
	return el
end

-- ---- Button
function Tab:CreateButton(o)
	o = o or {}
	local label = o.Text or o.ButtonText
	local el = self:_card("Button", o, label and math.max(64, #label * 8 + 26) or 24, "mouse-pointer-click")
	local fx = pressFx(el.Card)
	if label then
		local pill = new("Frame", { Size = UD(1, 0, 1, 0), BackgroundColor3 = WHITE, BorderSizePixel = 0 }, el.Ctrl)
		corner(pill, 9)
		themedGrad(new("UIGradient", {}, pill), "ACC", "ACC2")
		text(pill, { Size = UD(1, 0, 1, 0), Text = label, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = C3(20, 20, 30), TextXAlignment = Enum.TextXAlignment.Center })
	else
		local ch = makeIcon(el.Ctrl, "chevron-right", 18, "SUBC")
		ch.AnchorPoint = V2(1, 0.5)
		ch.Position = UD(1, 0, 0.5, 0)
	end
	hitBtn(el).Activated:Connect(function() fx(); pcall(el.Callback) end)
	function el:Set() end
	return el
end

-- ---- Slider
function Tab:CreateSlider(o)
	o = o or {}
	local el = self:_card("Slider", o, 70, "sliders-horizontal")
	el.Min, el.Max = o.Min or 0, o.Max or 100
	el.Value = o.Default or o.Value or el.Min
	el.Inc = o.Increment or o.Step or 1
	local suffix = o.Suffix or ""
	local valLbl = text(el.Ctrl, { Size = UD(1, 0, 1, 0), TextXAlignment = Enum.TextXAlignment.Right, TextColor3 = SUB, Font = Enum.Font.GothamBold })
	local row = extraRow(el, 16)
	local bar = new("Frame", { AnchorPoint = V2(0, 0.5), Position = UD(0, 0, 0.5, 0), Size = UD(1, 0, 0, 6), BackgroundTransparency = 0.5, BorderSizePixel = 0 }, row)
	themed(bar, "BackgroundColor3", "CARD2")
	corner(bar, 3)
	local fill = new("Frame", { Size = UD(0, 0, 1, 0), BackgroundColor3 = WHITE, BorderSizePixel = 0 }, bar)
	corner(fill, 3)
	themedGrad(new("UIGradient", {}, fill), "ACC", "ACC2", "ACC3")
	local knob = new("Frame", { AnchorPoint = V2(0.5, 0.5), Position = UD(0, 0, 0.5, 0), Size = UD(0, 14, 0, 14), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 2 }, bar)
	corner(knob, "full")
	themed(stroke(knob, WHITE, 2, 0), "Color", "ACC")
	local ks = new("UIScale", {}, knob)
	local hit = new("TextButton", { Position = UD(0, 0, 0.5, -13), Size = UD(1, 0, 0, 26), BackgroundTransparency = 1, Text = "" }, bar)
	local dragging = false
	local function upd(x)
		local a = math.clamp((x - bar.AbsolutePosition.X) / math.max(1, bar.AbsoluteSize.X), 0, 1)
		el:Set(el.Min + (el.Max - el.Min) * a)
	end
	hit.InputBegan:Connect(function(i) if isPress(i) then dragging = true; tw(ks, 0.15, { Scale = 1.25 }, Enum.EasingStyle.Back); upd(i.Position.X) end end)
	bind(UIS.InputChanged, function(i) if dragging and isMove(i) then upd(i.Position.X) end end)
	bind(UIS.InputEnded, function(i) if isPress(i) and dragging then dragging = false; tw(ks, 0.2, { Scale = 1 }) end end)
	function el:Set(val, silent)
		val = tonumber(val) or self.Min
		val = math.clamp(math.floor((val - self.Min) / self.Inc + 0.5) * self.Inc + self.Min, self.Min, self.Max)
		if self.Inc < 1 then val = tonumber(fmt(val, self.Inc)) end
		self.Value = val
		local a = (self.Max > self.Min) and (val - self.Min) / (self.Max - self.Min) or 0
		tw(fill, 0.08, { Size = UD(a, 0, 1, 0) })
		tw(knob, 0.08, { Position = UD(a, 0, 0.5, 0) })
		valLbl.Text = fmt(val, self.Inc) .. suffix
		self:_fire(silent)
	end
	el:Set(el.Value, true)
	return el
end

-- ---- Dropdown / MultiDropdown / Finder
function Tab:_pickEl(o, kind, multi, search)
	o = o or {}
	local el = self:_card(kind, o, 156, search and "search" or "list")
	el.Options = o.Values or o.Options or {}
	local btn = new("TextButton", { Size = UD(1, 0, 1, 0), BackgroundTransparency = 0.3, Text = "", AutoButtonColor = false, BorderSizePixel = 0 }, el.Ctrl)
	themed(btn, "BackgroundColor3", "CARD2")
	corner(btn, 8)
	themed(stroke(btn, WHITE, 1, 0.4), "Color", "STROKE")
	local lbl = text(btn, { Size = UD(1, -28, 1, 0), Position = UD(0, 10, 0, 0), TextSize = 11, TextTruncate = Enum.TextTruncate.AtEnd })
	local arr = makeIcon(btn, "chevron-down", 14, "SUBC")
	arr.AnchorPoint = V2(1, 0.5)
	arr.Position = UD(1, -8, 0.5, 0)
	local function display()
		if multi then
			local n = #el.Value
			lbl.Text = n == 0 and "None" or table.concat(el.Value, ", ")
			lbl.TextColor3 = n == 0 and SUB or TEXT
		else
			lbl.Text = el.Value ~= nil and tostring(el.Value) or "None"
			lbl.TextColor3 = el.Value == nil and SUB or TEXT
		end
	end
	function el:Set(v, silent)
		if multi then
			local set, out = {}, {}
			if type(v) == "table" then for _, x in ipairs(v) do set[x] = true end elseif v ~= nil then set[v] = true end
			for _, name in ipairs(self.Options) do if set[name] then out[#out + 1] = name end end
			self.Value = out
		else
			self.Value = v
		end
		display()
		self:_fire(silent)
	end
	function el:Refresh(list2, keep)
		self.Options = list2 or {}
		if keep then self:Set(self.Value, true) else self:Set(multi and {} or nil, true) end
	end
	el.SetValues = el.Refresh
	btn.Activated:Connect(function()
		tw(arr, 0.2, { Rotation = 180 })
		openPicker(btn, { values = el.Options, multi = multi, search = search, selected = el.Value, minWidth = 190,
			onChange = function(v) el:Set(v) end, onClose = function() tw(arr, 0.2, { Rotation = 0 }) end })
	end)
	if multi then el.Value = {}; el:Set(o.Default or o.Value or {}, true)
	else el.Value = nil; el:Set(o.Default or o.Value, true) end
	return el
end
function Tab:CreateDropdown(o)
	o = o or {}
	local multi = o.Multi or o.Multiple
	return self:_pickEl(o, multi and "MultiDropdown" or "Dropdown", multi, false)
end
function Tab:CreateMultiDropdown(o) o = o or {}; o.Multi = true; return self:_pickEl(o, "MultiDropdown", true, false) end
function Tab:CreateFinder(o)
	o = o or {}
	local multi = o.Multi or o.Multiple
	return self:_pickEl(o, "Finder", multi, true)
end

-- ---- Textbox
function Tab:CreateTextbox(o)
	o = o or {}
	local el = self:_card("Textbox", o, 0, "text-cursor-input")
	local row = extraRow(el, 32)
	local f = new("Frame", { Size = UD(1, 0, 1, 0), BackgroundTransparency = 0.3, BorderSizePixel = 0 }, row)
	themed(f, "BackgroundColor3", "CARD2")
	corner(f, 9)
	local st = stroke(f, WHITE, 1, 0.4)
	themed(st, "Color", "STROKE")
	local box = new("TextBox", { Position = UD(0, 11, 0, 0), Size = UD(1, -22, 1, 0), BackgroundTransparency = 1, Text = "", PlaceholderText = o.Placeholder or "Ketik di sini...", PlaceholderColor3 = SUB, TextColor3 = TEXT, Font = Enum.Font.GothamMedium, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = o.ClearOnFocus == true, TextTruncate = Enum.TextTruncate.AtEnd }, f)
	box.Focused:Connect(function() tw(st, 0.2, { Transparency = 0, Color = T.ACC }) end)
	function el:Set(v, silent)
		v = tostring(v or "")
		if o.Numeric then v = (v:gsub("[^%d%.%-]", "")) end
		self.Value = v
		box.Text = v
		self:_fire(silent)
	end
	box.FocusLost:Connect(function()
		tw(st, 0.25, { Transparency = 0.4, Color = T.STROKE })
		el:Set(box.Text)
	end)
	el.Value = tostring(o.Default or o.Value or "")
	box.Text = el.Value
	el:_fire(true)
	return el
end
Tab.CreateInput = Tab.CreateTextbox

-- ---- Keybind
function Tab:CreateKeybind(o)
	o = o or {}
	local el = self:_card("Keybind", o, 92, "keyboard")
	local b = new("TextButton", { Size = UD(1, 0, 1, 0), BackgroundTransparency = 0.3, Text = "", Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = TEXT, AutoButtonColor = false, BorderSizePixel = 0 }, el.Ctrl)
	themed(b, "BackgroundColor3", "CARD2")
	corner(b, 8)
	themed(stroke(b, WHITE, 1, 0.4), "Color", "STROKE")
	el.Listening = false
	function el:Set(k, silent)
		if type(k) == "string" then k = Enum.KeyCode[k] end
		self.Value = k
		b.Text = k and k.Name or "None"
		self:_fire(true)
		if not silent and self.Bound then pcall(self.Bound, k) end
	end
	el.Bound = o.OnBind
	b.Activated:Connect(function() el.Listening = true; b.Text = "..." end)
	el.Value = nil
	el:Set(o.Default or o.Value, true)
	self.win.keybinds[#self.win.keybinds + 1] = el
	return el
end

-- ---- ColorPicker
function Tab:CreateColorPicker(o)
	o = o or {}
	local el = self:_card("ColorPicker", o, 46, "palette")
	local sw = new("TextButton", { AnchorPoint = V2(1, 0.5), Position = UD(1, 0, 0.5, 0), Size = UD(0, 44, 0, 24), BackgroundColor3 = o.Default or WHITE, Text = "", AutoButtonColor = false, BorderSizePixel = 0 }, el.Ctrl)
	corner(sw, 8)
	stroke(sw, WHITE, 1.5, 0.5)
	function el:Set(c, silent)
		if type(c) == "table" then c = C3(c[1] or 255, c[2] or 255, c[3] or 255) end
		self.Value = c
		sw.BackgroundColor3 = c
		self:_fire(silent)
	end
	sw.Activated:Connect(function()
		local w, h = 196, 160
		local menu = menuFrame(w, h)
		menu.ClipsDescendants = false
		placeMenu(menu, sw, w, h)
		local hh, ss, vv = el.Value:ToHSV()
		local sv = new("Frame", { Position = UD(0, 12, 0, 12), Size = UD(0, 172, 0, 96), BackgroundColor3 = Color3.fromHSV(hh, 1, 1), BorderSizePixel = 0, ClipsDescendants = true }, menu)
		corner(sv, 8)
		local wf = new("Frame", { Size = UD(1, 0, 1, 0), BackgroundColor3 = WHITE, BorderSizePixel = 0 }, sv)
		new("UIGradient", { Transparency = NumberSequence.new(0, 1) }, wf)
		local bf = new("Frame", { Size = UD(1, 0, 1, 0), BackgroundColor3 = C3(0, 0, 0), BorderSizePixel = 0 }, sv)
		new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0) }, bf)
		local cur = new("Frame", { AnchorPoint = V2(0.5, 0.5), Size = UD(0, 12, 0, 12), BackgroundTransparency = 1, BorderSizePixel = 0 }, sv)
		corner(cur, "full")
		stroke(cur, WHITE, 2, 0)
		local hue = new("Frame", { Position = UD(0, 12, 0, 120), Size = UD(0, 172, 0, 10), BackgroundColor3 = WHITE, BorderSizePixel = 0 }, menu)
		corner(hue, 5)
		local keys = {}
		for i = 0, 6 do keys[#keys + 1] = ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6, 1, 1)) end
		new("UIGradient", { Color = ColorSequence.new(keys) }, hue)
		local hk = new("Frame", { AnchorPoint = V2(0.5, 0.5), Size = UD(0, 6, 0, 16), BackgroundColor3 = WHITE, BorderSizePixel = 0 }, hue)
		corner(hk, 3)
		local hex = text(menu, { Position = UD(0, 12, 0, 138), Size = UD(1, -24, 0, 16), TextSize = 10, TextColor3 = SUB, Text = "Geser untuk memilih warna" })
		local mode
		local function upd(pos)
			if mode == "sv" then
				ss = math.clamp((pos.X - sv.AbsolutePosition.X) / sv.AbsoluteSize.X, 0, 1)
				vv = 1 - math.clamp((pos.Y - sv.AbsolutePosition.Y) / sv.AbsoluteSize.Y, 0, 1)
			elseif mode == "h" then
				hh = math.clamp((pos.X - hue.AbsolutePosition.X) / hue.AbsoluteSize.X, 0, 1)
			else return end
			local c = Color3.fromHSV(hh, ss, vv)
			sv.BackgroundColor3 = Color3.fromHSV(hh, 1, 1)
			cur.Position = UD(ss, 0, 1 - vv, 0)
			hk.Position = UD(hh, 0, 0.5, 0)
			hex.Text = string.format("#%02X%02X%02X", math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5))
			el:Set(c)
		end
		local b1 = new("TextButton", { Size = UD(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", ZIndex = 5 }, sv)
		local b2 = new("TextButton", { Size = UD(1, 0, 1, 10), Position = UD(0, 0, 0, -5), BackgroundTransparency = 1, Text = "", ZIndex = 5 }, hue)
		b1.InputBegan:Connect(function(i) if isPress(i) then mode = "sv"; upd(i.Position) end end)
		b2.InputBegan:Connect(function(i) if isPress(i) then mode = "h"; upd(i.Position) end end)
		local c1 = UIS.InputChanged:Connect(function(i) if mode and isMove(i) then upd(i.Position) end end)
		local c2 = UIS.InputEnded:Connect(function(i) if isPress(i) then mode = nil end end)
		showPopup(menu, function() c1:Disconnect(); c2:Disconnect() end)
		cur.Position = UD(ss, 0, 1 - vv, 0)
		hk.Position = UD(hh, 0, 0.5, 0)
	end)
	el.Value = o.Default or WHITE
	sw.BackgroundColor3 = el.Value
	el:_fire(true)
	return el
end
Tab.CreateColorpicker = Tab.CreateColorPicker

-- ---- Paragraph / Label / Section / Divider
function Tab:CreateParagraph(o)
	o = o or {}
	local el = self:_card("Paragraph", o, 0, o.Icon == nil and "info" or o.Icon)
	function el:Set(v) self:SetDescription(v) end
	return el
end
function Tab:CreateLabel(t)
	self._n = self._n + 1
	local txt = type(t) == "table" and (t.Text or t.Title) or t
	local l = text(self.page, { Size = UD(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Text = tostring(txt), TextColor3 = SUB, TextWrapped = true, LayoutOrder = self._n })
	self.extras[#self.extras + 1] = l
	return { Set = function(_, v) l.Text = tostring(v) end, Destroy = function() l:Destroy() end }
end
function Tab:CreateDivider()
	self._n = self._n + 1
	local f = new("Frame", { Size = UD(1, 0, 0, 1), BackgroundTransparency = 0.5, BorderSizePixel = 0, LayoutOrder = self._n }, self.page)
	themed(f, "BackgroundColor3", "STROKE")
	self.extras[#self.extras + 1] = f
	return f
end
function Tab:CreateSection(o)
	o = type(o) == "string" and { Text = o } or (o or {})
	local title = tostring(o.Text or o.Title or "Section")
	self._n = self._n + 1
	local f = new("Frame", { Size = UD(1, 0, 0, 26), BackgroundTransparency = 1, LayoutOrder = self._n }, self.page)
	local lb = text(f, { Size = UD(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = string.upper(title), Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = SUB })
	local ln = new("Frame", { AnchorPoint = V2(1, 0.5), Position = UD(1, 0, 0.5, 0), Size = UD(1, -(#title * 8 + 16), 0, 1), BackgroundTransparency = 0.5, BorderSizePixel = 0 }, f)
	themed(ln, "BackgroundColor3", "STROKE")
	self.extras[#self.extras + 1] = f
	return f
end
function Tab:CreateSeparator(o)
	if o and (o.Text or o.Title) then return self:CreateSection(o) end
	return self:CreateDivider()
end
for _, nm in ipairs({ "Section", "Paragraph", "Label", "Divider", "Toggle", "Button", "Slider", "Dropdown", "MultiDropdown", "Finder", "Textbox", "Input", "Keybind", "ColorPicker", "Colorpicker", "Separator" }) do
	if Tab["Create" .. nm] and not Tab[nm] then Tab[nm] = Tab["Create" .. nm] end
end

-- ============================================================ WEBHOOK
local function sendWebhook(url, payload)
	if not url or url == "" then return false end
	payload.allowed_mentions = { parse = {} }
	return pcall(function()
		httpReq({ Url = url, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = HttpService:JSONEncode(payload) })
	end)
end
local function gameName()
	local ok, n = pcall(function() return svc("MarketplaceService"):GetProductInfo(game.PlaceId).Name end)
	return ok and tostring(n) or "Unknown"
end
local function embed(lib, title, color, extra)
	local exec = "Unknown"
	pcall(function() if identifyexecutor then exec = tostring((identifyexecutor())) end end)
	local fields = {
		{ name = "Username", value = tostring(LP.Name), inline = true },
		{ name = "Display", value = tostring(LP.DisplayName), inline = true },
		{ name = "UserId", value = tostring(LP.UserId), inline = true },
		{ name = "Game", value = gameName() .. " (" .. tostring(game.PlaceId) .. ")", inline = false },
		{ name = "Executor", value = exec, inline = true },
	}
	if lib.KeyInfo then fields[#fields + 1] = { name = "Key berlaku s/d", value = os.date("!%Y-%m-%d %H:%M UTC", lib.KeyInfo.Expires), inline = true } end
	for _, f in ipairs(extra or {}) do fields[#fields + 1] = f end
	return { embeds = { { title = title, color = color or 9133302, fields = fields, timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ") } } }
end

-- ============================================================ HELPER PANEL
local Ord = setmetatable({}, { __mode = "k" })
local function nextOrd(p) Ord[p] = (Ord[p] or 0) + 1; return Ord[p] end
local function pLabel(parent, txt, col, size, bold)
	return text(parent, { Size = UD(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Text = txt, TextColor3 = col or SUB, TextSize = size or 11, TextWrapped = true, Font = bold and Enum.Font.GothamBold or Enum.Font.GothamMedium, LayoutOrder = nextOrd(parent) })
end
local function pButton(parent, label, fn, accent, icon)
	local b = new("TextButton", { Size = UD(1, 0, 0, 34), BackgroundColor3 = WHITE, BackgroundTransparency = accent and 0 or 0.3, Text = "", AutoButtonColor = false, BorderSizePixel = 0, LayoutOrder = nextOrd(parent) }, parent)
	corner(b, 10)
	if accent then themedGrad(new("UIGradient", {}, b), "ACC", "ACC2") else themed(b, "BackgroundColor3", "CARD2"); themed(stroke(b, WHITE, 1, 0.4), "Color", "STROKE") end
	local lb = text(b, { Size = UD(1, 0, 1, 0), Text = label, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = accent and C3(18, 18, 28) or TEXT, TextXAlignment = Enum.TextXAlignment.Center })
	local fx = pressFx(b)
	b.Activated:Connect(function() fx(); if fn then fn(b, lb) end end)
	return b, lb
end
local function pBox(parent, ph, def, h, multi)
	local f = new("Frame", { Size = UD(1, 0, 0, h or 36), BackgroundTransparency = 0.3, BorderSizePixel = 0, LayoutOrder = nextOrd(parent) }, parent)
	themed(f, "BackgroundColor3", "CARD2")
	corner(f, 10)
	local st = stroke(f, WHITE, 1, 0.4)
	themed(st, "Color", "STROKE")
	local b = new("TextBox", { Position = UD(0, 11, 0, multi and 8 or 0), Size = UD(1, -22, 1, multi and -16 or 0), BackgroundTransparency = 1, Text = def or "", PlaceholderText = ph or "", PlaceholderColor3 = SUB, TextColor3 = TEXT, Font = Enum.Font.GothamMedium, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = multi and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center, ClearTextOnFocus = false, MultiLine = multi and true or false, TextWrapped = multi and true or false, TextTruncate = multi and Enum.TextTruncate.None or Enum.TextTruncate.AtEnd }, f)
	b.Focused:Connect(function() tw(st, 0.2, { Transparency = 0, Color = T.ACC }) end)
	b.FocusLost:Connect(function() tw(st, 0.25, { Transparency = 0.4, Color = T.STROKE }) end)
	return b, f
end
local function pRow(parent, h)
	local r = new("Frame", { Size = UD(1, 0, 0, h or 34), BackgroundTransparency = 1, LayoutOrder = nextOrd(parent) }, parent)
	list(r, 6, Enum.FillDirection.Horizontal)
	return r
end
local function pBar(parent)
	local bar = new("Frame", { Size = UD(1, 0, 0, 8), BackgroundTransparency = 0.4, BorderSizePixel = 0, LayoutOrder = nextOrd(parent) }, parent)
	themed(bar, "BackgroundColor3", "CARD2")
	corner(bar, 4)
	local fill = new("Frame", { Size = UD(1, 0, 1, 0), BackgroundColor3 = WHITE, BorderSizePixel = 0 }, bar)
	corner(fill, 4)
	themedGrad(new("UIGradient", {}, fill), "ACC", "ACC2", "ACC3")
	return fill
end

-- ============================================================ DISCORD INVITE (online / offline)
local function fetchInvite(code)
	local url = "https://discord.com/api/v10/invites/" .. code .. "?with_counts=true&with_expiration=true"
	local raw
	pcall(function() local r = httpReq({ Url = url, Method = "GET" }); raw = r and r.Body end)
	if not raw or raw == "" then pcall(function() raw = game:HttpGet(url) end) end
	if not raw then return nil end
	local ok, d = pcall(function() return HttpService:JSONDecode(raw) end)
	if ok and type(d) == "table" and d.approximate_member_count then return d end
end

-- ============================================================ LIB / WINDOW
local Lib = {}
Lib.__index = Lib
local Window = {}
Window.__index = Window
local Libs = {}

function Lib:SetWebhook(url) self.Webhook = url end
function Lib:SetReportWebhook(url) self.ReportWebhook = url end
function Lib:SetTheme(v) return setTheme(v) end
function Lib:Notify(o) notify(o) end
function Lib:GetThemes() local n = {}; for i, t in ipairs(Themes) do n[i] = t.name end; return n end
function Lib:_logUsage()
	if self._logged or not self.Webhook then return end
	self._logged = true
	task.spawn(function() sendWebhook(self.Webhook, embed(self, "Melow Hub dijalankan", 9133302)) end)
end
function Lib:_expiryWatch()
	if self._watch then return end
	self._watch = true
	local handled = false
	Tickers[#Tickers + 1] = function()
		local k = self.KeyInfo
		if k and not handled and os.time() >= k.Expires then
			handled = true
			notify({ Title = "Key habis", Description = "Waktu key kamu sudah berakhir. Jalankan ulang script.", Type = "Error", Duration = 6 })
			pcall(function() if isfile and delfile and isfile(k.Folder .. "/key.json") then delfile(k.Folder .. "/key.json") end end)
			task.delay(3, function() self:Destroy() end)
		end
	end
end
function Lib:Destroy()
	for _, w in ipairs({ table.unpack(self.Windows) }) do pcall(function() w:Destroy() end) end
	if self._ks then pcall(function() self._ks:Destroy() end) end
	closePopup()
	if #Libs <= 1 then pcall(env.__MelowLibCleanup) end
end

function Window:_register(el, tab)
	local base = el.Flag or ((tab and tab.name or "Tab") .. "." .. el.Title)
	local flag, i = base, 1
	while self.Elements[flag] do i = i + 1; flag = base .. "#" .. i end
	el.Flag = flag
	self.Elements[flag] = el
end
function Window:Notify(o) notify(o) end
function Window:SetTheme(v) return setTheme(v) end
function Window:GetFlag(f) return self.Flags[f] end
function Window:SetTitle(t) if self.pageTitle and self.curTab then self.pageTitle.Text = tostring(t) end end

-- ---- paint tab button
local function paintTab(tab, on)
	tw(tab.bg, 0.3, { BackgroundTransparency = on and 0.35 or 1 })
	tw(tab.accent, 0.35, { Size = UD(0, 3, 0, on and 18 or 0) }, Enum.EasingStyle.Back)
	tw(tab.lbl, 0.3, { TextColor3 = on and TEXT or SUB })
	if tab.setIco then tab.setIco(on and T.ACC or SUB) end
end

function Window:CreateTab(o)
	if type(o) == "string" then o = { Title = o } end
	o = o or {}
	local title = tostring(o.Title or o.Name or "Tab")
	local tab = setmetatable({ win = self, name = title, desc = o.Description or o.Desc, items = {}, extras = {}, _n = 0 }, Tab)
	self._ord = self._ord + 1
	local b = new("TextButton", { Size = UD(1, 0, 0, 38), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, LayoutOrder = self._ord }, self.tabList)
	local bg = new("Frame", { Size = UD(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0 }, b)
	themed(bg, "BackgroundColor3", "CARD2")
	corner(bg, 10)
	local accent = new("Frame", { AnchorPoint = V2(0, 0.5), Position = UD(0, 1, 0.5, 0), Size = UD(0, 3, 0, 0), BackgroundColor3 = WHITE, BorderSizePixel = 0 }, bg)
	corner(accent, 2)
	themedGrad(new("UIGradient", { Rotation = 90 }, accent), "ACC", "ACC2")
	local x = 14
	if o.Icon then
		local ico, set = makeIcon(b, o.Icon, 18, SUB)
		ico.Position = UD(0, 14, 0.5, -9)
		tab.setIco = set
		x = 42
	end
	tab.lbl = text(b, { Position = UD(0, x, 0, 0), Size = UD(1, -x - 6, 1, 0), Text = title, TextColor3 = SUB, Font = Enum.Font.GothamBold, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd })
	tab.bg, tab.accent, tab.btn = bg, accent, b
	ThemeFns[#ThemeFns + 1] = function()
		if not b.Parent then return false end
		if tab.sel and tab.setIco then tab.setIco(T.ACC) end
	end
	b.MouseEnter:Connect(function() if not tab.sel then tw(bg, 0.2, { BackgroundTransparency = 0.7 }) end end)
	b.MouseLeave:Connect(function() if not tab.sel then tw(bg, 0.25, { BackgroundTransparency = 1 }) end end)
	b.Activated:Connect(function() self:_select(tab) end)
	local page = new("ScrollingFrame", { Size = UD(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageTransparency = 0.4, CanvasSize = UD(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false }, self.content)
	themed(page, "ScrollBarImageColor3", "ACC")
	pad(page, 14, 12, 14, 14)
	list(page, 8)
	tab.page = page
	self.tabs[#self.tabs + 1] = tab
	if #self.tabs == 1 then self:_select(tab) end
	return tab
end
function Window:CreateSeparator(o)
	o = type(o) == "string" and { Text = o } or (o or {})
	self._ord = self._ord + 1
	local f = new("Frame", { Size = UD(1, 0, 0, 26), BackgroundTransparency = 1, LayoutOrder = self._ord }, self.tabList)
	local t = tostring(o.Text or o.Title or "")
	text(f, { Position = UD(0, 6, 0, 4), Size = UD(0, 0, 1, -4), AutomaticSize = Enum.AutomaticSize.X, Text = string.upper(t), Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = SUB })
	local ln = new("Frame", { AnchorPoint = V2(1, 0.5), Position = UD(1, -4, 0.5, 2), Size = UD(1, -(#t * 7 + 20), 0, 1), BackgroundTransparency = 0.5, BorderSizePixel = 0 }, f)
	themed(ln, "BackgroundColor3", "STROKE")
	self.seps[#self.seps + 1] = f
	return f
end
function Window:_select(tab)
	if self.curTab == tab then return end
	self.curTab = tab
	self.pageTitle.Text = tab.name
	self.pageDesc.Text = tab.desc or ""
	for _, t in ipairs(self.tabs) do
		local on = (t == tab)
		t.sel = on
		paintTab(t, on)
		if on then
			t.page.Visible = true
			t.page.Position = UD(0, 0, 0, 16)
			tw(t.page, 0.4, { Position = UD(0, 0, 0, 0) })
		else
			t.page.Visible = false
		end
	end
end
function Window:_search(q)
	q = tostring(q or ""):lower()
	local first
	for _, tab in ipairs(self.tabs) do
		local tm = q == "" or tab.name:lower():find(q, 1, true) ~= nil
		local any = tm
		for _, el in ipairs(tab.items) do
			local m = q == "" or tm or (el.Search or ""):find(q, 1, true) ~= nil
			el._match = m
			el:_apply()
			if m then any = true end
		end
		for _, e in ipairs(tab.extras) do e.Visible = (q == "") end
		tab.btn.Visible = any
		if any and not first then first = tab end
	end
	for _, s in ipairs(self.seps) do s.Visible = (q == "") end
	if q ~= "" and first and not (self.curTab and self.curTab.btn.Visible) then self:_select(first) end
end

-- ---- show / hide
function Window:Toggle(state)
	if state == nil then state = not self.open end
	if state == self.open then return end
	self.open = state
	self.tok = self.tok + 1
	local my = self.tok
	closePopup()
	if state then
		self.holder.Visible = true
		self.body.GroupTransparency = 1
		self.scale.Scale = 0.86
		tw(self.body, 0.4, { GroupTransparency = 0 })
		tw(self.scale, 0.5, { Scale = 1 }, Enum.EasingStyle.Back)
	else
		tw(self.body, 0.25, { GroupTransparency = 1 })
		tw(self.scale, 0.28, { Scale = 0.86 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		task.delay(0.3, function() if self.tok == my then self.holder.Visible = false end end)
	end
	if self.dot then
		tw(self.dot, 0.3, { BackgroundColor3 = state and T.GOOD or C3(120, 126, 140) })
	end
end
Window.Minimize = function(self) self:Toggle(false) end
function Window:Destroy()
	if self.destroyed then return end
	self.destroyed = true
	self.open = false
	for i, w in ipairs(self.lib.Windows) do if w == self then table.remove(self.lib.Windows, i) break end end
	for _, o in ipairs({ self.holder, self.pill }) do pcall(function() o:Destroy() end) end
end

-- ---- config
function Window:_cfgDir() return self.Folder .. "/configs" end
function Window:SaveConfig(name)
	if not writefile then notify({ Title = "Config", Description = "Executor tidak mendukung writefile.", Type = "Error" }); return false end
	name = (name and name ~= "") and name or "default"
	local data = { __theme = ThemeIdx }
	for flag, el in pairs(self.Elements) do
		local v = el.Value
		if v ~= nil and el.Type ~= "Button" and el.Type ~= "Paragraph" then
			if el.Type == "ColorPicker" then v = { math.floor(v.R * 255 + 0.5), math.floor(v.G * 255 + 0.5), math.floor(v.B * 255 + 0.5) }
			elseif el.Type == "Keybind" then v = v.Name end
			data[flag] = v
		end
	end
	ensureFolder(self.Folder); ensureFolder(self:_cfgDir())
	return writeJson(self:_cfgDir() .. "/" .. name .. ".json", data)
end
function Window:LoadConfig(name)
	name = (name and name ~= "") and name or "default"
	local data = readJson(self:_cfgDir() .. "/" .. name .. ".json")
	if not data then return false end
	for flag, v in pairs(data) do
		local el = self.Elements[flag]
		if el and el.Set then pcall(el.Set, el, v) end
	end
	if data.__theme then setTheme(data.__theme) end
	return true
end
function Window:DeleteConfig(name) pcall(function() if delfile then delfile(self:_cfgDir() .. "/" .. name .. ".json") end end) end
function Window:ListConfigs()
	local out = {}
	pcall(function()
		if listfiles and isfolder and isfolder(self:_cfgDir()) then
			for _, f in ipairs(listfiles(self:_cfgDir())) do
				local n = tostring(f):match("([^/\\]+)%.json$")
				if n then out[#out + 1] = n end
			end
		end
	end)
	table.sort(out)
	return out
end
function Window:AutoLoad()
	local ok, n = pcall(function() return isfile and isfile(self.Folder .. "/autoload.txt") and readfile(self.Folder .. "/autoload.txt") end)
	if ok and n and n ~= "" then return self:LoadConfig(n) end
	return false
end

-- ---- panel modal
function Window:_closePanel()
	local p = self.curPanel
	if not p then return end
	self.curPanel = nil
	tw(p.dim, 0.25, { BackgroundTransparency = 1 })
	tw(p.scale, 0.25, { Scale = 0.92 })
	task.delay(0.26, function() if self.curPanel ~= p then p.dim.Visible = false end end)
end
function Window:_panel(id, title, icon, h, build)
	local p = self.panels[id]
	if p and self.curPanel == p then self:_closePanel() return end
	if not p then
		local dim = new("TextButton", { Size = UD(1, 0, 1, 0), BackgroundColor3 = C3(0, 0, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Visible = false, ZIndex = 30 }, self.body)
		local pw, ph = math.min(430, self.W - 24), math.min(h, self.H - 24)
		local card = new("Frame", { AnchorPoint = V2(0.5, 0.5), Position = UD(0.5, 0, 0.5, 0), Size = UD(0, pw, 0, ph), BorderSizePixel = 0, Active = true }, dim)
		themed(card, "BackgroundColor3", "CARD")
		corner(card, 16)
		themed(stroke(card, WHITE, 1.2, 0.2), "Color", "STROKE")
		local sc = new("UIScale", { Scale = 0.92 }, card)
		local ic = makeIcon(card, icon, 18, "ACC")
		ic.Position = UD(0, 16, 0, 15)
		text(card, { Position = UD(0, 42, 0, 10), Size = UD(1, -90, 0, 26), Text = title, Font = Enum.Font.GothamBold, TextSize = 15 })
		local x = new("TextButton", { AnchorPoint = V2(1, 0), Position = UD(1, -10, 0, 10), Size = UD(0, 26, 0, 26), BackgroundTransparency = 0.3, Text = "", AutoButtonColor = false, BorderSizePixel = 0 }, card)
		themed(x, "BackgroundColor3", "CARD2")
		corner(x, "full")
		local xi = makeIcon(x, "x", 14, "TXT")
		xi.Position = UD(0.5, -7, 0.5, -7)
		x.MouseEnter:Connect(function() tw(x, 0.15, { BackgroundColor3 = T.BAD, BackgroundTransparency = 0.2 }) end)
		x.MouseLeave:Connect(function() tw(x, 0.2, { BackgroundColor3 = T.CARD2, BackgroundTransparency = 0.3 }) end)
		local body = new("ScrollingFrame", { Position = UD(0, 0, 0, 46), Size = UD(1, 0, 1, -46), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageTransparency = 0.4, CanvasSize = UD(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y }, card)
		themed(body, "ScrollBarImageColor3", "ACC")
		pad(body, 16, 2, 16, 16)
		list(body, 8)
		p = { dim = dim, card = card, scale = sc, body = body }
		self.panels[id] = p
		dim.Activated:Connect(function() self:_closePanel() end)
		x.Activated:Connect(function() self:_closePanel() end)
		p.onShow = build(body, p)
	end
	if self.curPanel and self.curPanel ~= p then
		local o = self.curPanel
		self.curPanel = nil
		o.dim.Visible = false
	end
	self.curPanel = p
	p.dim.Visible = true
	p.scale.Scale = 0.9
	tw(p.dim, 0.3, { BackgroundTransparency = 0.45 })
	tw(p.scale, 0.4, { Scale = 1 }, Enum.EasingStyle.Back)
	if p.onShow then pcall(p.onShow) end
end

-- ---- panel: key
function Window:_keyPanel(body, p)
	local k = self.lib.KeyInfo
	if not k then pLabel(body, "Script ini berjalan tanpa key.", SUB, 12); return end
	local function row(a, b)
		local r = new("Frame", { Size = UD(1, 0, 0, 20), BackgroundTransparency = 1, LayoutOrder = nextOrd(body) }, body)
		text(r, { Size = UD(0.4, 0, 1, 0), Text = a, TextColor3 = SUB })
		text(r, { Position = UD(0.4, 0, 0, 0), Size = UD(0.6, 0, 1, 0), Text = b, TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd })
	end
	row("Akun", tostring(k.Name))
	row("Key", tostring(k.Key):sub(1, 9) .. "••••••")
	row("Berlaku sampai", os.date("%d/%m/%Y %H:%M", k.Expires))
	pLabel(body, "SISA WAKTU KEY", SUB, 10, true)
	local big = text(body, { Size = UD(1, 0, 0, 44), Text = "--:--:--", Font = Enum.Font.GothamBold, TextSize = 34, TextXAlignment = Enum.TextXAlignment.Center, LayoutOrder = nextOrd(body) })
	local fill = pBar(body)
	local function upd()
		local left = k.Expires - os.time()
		big.Text = fmtTime(left)
		fill.Size = UD(math.clamp(left / math.max(1, k.Duration or 86400), 0, 1), 0, 1, 0)
		big.TextColor3 = left < 600 and T.BAD or TEXT
	end
	Tickers[#Tickers + 1] = function() if p.dim.Visible then upd() end end
	pButton(body, "Salin link Discord (ambil key baru)", function() copy(DISCORD_URL); notify({ Title = "Discord", Description = "Link disalin.", Type = "Success", Duration = 2 }) end)
	pButton(body, "Logout (hapus key tersimpan)", function()
		pcall(function() if isfile and delfile and isfile(k.Folder .. "/key.json") then delfile(k.Folder .. "/key.json") end end)
		notify({ Title = "Logout", Description = "Key dihapus. Jalankan ulang script.", Duration = 3 })
		task.delay(1, function() self.lib:Destroy() end)
	end)
	return upd
end

-- ---- panel: discord (member online / offline)
function Window:_discordPanel(body, p)
	local code = self.opts.DiscordInvite or DISCORD_CODE
	local nameLbl = text(body, { Size = UD(1, 0, 0, 22), Text = "Memuat server...", Font = Enum.Font.GothamBold, TextSize = 16, LayoutOrder = nextOrd(body) })
	local statRow = pRow(body, 64)
	local function stat(label, tok)
		local f = new("Frame", { Size = UD(1 / 3, -4, 1, 0), BackgroundTransparency = 0.2, BorderSizePixel = 0 }, statRow)
		themed(f, "BackgroundColor3", "CARD2")
		corner(f, 12)
		local d = new("Frame", { Position = UD(0, 10, 0, 12), Size = UD(0, 8, 0, 8), BorderSizePixel = 0 }, f)
		corner(d, "full")
		if tok then themed(d, "BackgroundColor3", tok) else d.BackgroundColor3 = C3(120, 126, 140) end
		text(f, { Position = UD(0, 24, 0, 6), Size = UD(1, -28, 0, 16), Text = label, TextColor3 = SUB, TextSize = 11 })
		return text(f, { Position = UD(0, 10, 0, 26), Size = UD(1, -14, 0, 30), Text = "-", Font = Enum.Font.GothamBold, TextSize = 22 })
	end
	local onL, offL, totL = stat("Online", "GOOD"), stat("Offline", nil), stat("Member", "ACC")
	local fill = pBar(body)
	local info = pLabel(body, "", SUB, 11)
	local last = 0
	local function refresh()
		last = os.clock()
		task.spawn(function()
			local d = fetchInvite(code)
			if not d then
				nameLbl.Text = "Tidak bisa memuat data Discord"
				info.Text = "Executor tidak mendukung request atau server tidak bisa dijangkau."
				return
			end
			local total, on = d.approximate_member_count or 0, d.approximate_presence_count or 0
			nameLbl.Text = d.guild and d.guild.name or "Discord Server"
			onL.Text, offL.Text, totL.Text = tostring(on), tostring(math.max(0, total - on)), tostring(total)
			tw(fill, 0.6, { Size = UD(total > 0 and on / total or 0, 0, 1, 0) })
			info.Text = string.format("%d%% member sedang online  •  diperbarui %s", total > 0 and math.floor(on / total * 100 + 0.5) or 0, os.date("%H:%M:%S"))
		end)
	end
	pButton(body, "Join Discord (salin link)", function()
		copy(DISCORD_URL)
		pcall(function()
			httpReq({ Url = "http://127.0.0.1:6463/rpc?v=1", Method = "POST", Headers = { ["Content-Type"] = "application/json", Origin = "https://discord.com" },
				Body = HttpService:JSONEncode({ cmd = "INVITE_BROWSER", args = { code = code }, nonce = HttpService:GenerateGUID(false) }) })
		end)
		notify({ Title = "Discord", Description = "Link disalin: " .. DISCORD_URL, Type = "Success", Duration = 3 })
	end, true)
	pButton(body, "Refresh", function() refresh() end)
	Tickers[#Tickers + 1] = function() if p.dim.Visible and os.clock() - last > 30 then refresh() end end
	return refresh
end

-- ---- panel: report bug
function Window:_reportPanel(body, p)
	local lib = self.lib
	local hasHook = lib.ReportWebhook and lib.ReportWebhook ~= ""
	pLabel(body, hasHook and "● Report aktif" or "○ Report webhook belum diatur", hasHook and T.GOOD or T.WARN, 13, true)
	pLabel(body, "Pilih 1 fitur yang bermasalah lalu jelaskan bug-nya. Laporan dikirim ke developer.", SUB, 11)
	local selEl
	local _, pickLbl = pButton(body, "Pilih fitur...", nil)
	local pickBtn = pickLbl.Parent
	pickBtn.Activated:Connect(function()
		local labels, map = {}, {}
		for _, tab in ipairs(self.tabs) do
			for _, el in ipairs(tab.items) do
				if el.Type ~= "Paragraph" then
					local lb = tab.name .. " › " .. el.Title
					labels[#labels + 1] = lb
					map[lb] = el
				end
			end
		end
		openPicker(pickBtn, { values = labels, search = true, selected = selEl and (selEl.tab.name .. " › " .. selEl.Title) or nil, minWidth = 260,
			onChange = function(v) selEl = map[v]; pickLbl.Text = v end })
	end)
	local box = pBox(body, "Jelaskan bug-nya (apa yang terjadi, kapan terjadi)", "", 90, true)
	local last = 0
	pButton(body, "Kirim Report", function()
		if not hasHook then notify({ Title = "Report", Description = "Report webhook belum diatur.", Type = "Warn" }); return end
		if not selEl then notify({ Title = "Report", Description = "Pilih fitur dulu.", Type = "Warn" }); return end
		if box.Text:match("^%s*$") then notify({ Title = "Report", Description = "Jelaskan bug-nya dulu.", Type = "Warn" }); return end
		if os.clock() - last < 30 then notify({ Title = "Report", Description = "Tunggu 30 detik antar report.", Type = "Warn" }); return end
		last = os.clock()
		local v = selEl.Value
		if typeof(v) == "Color3" then v = string.format("#%02X%02X%02X", math.floor(v.R * 255 + 0.5), math.floor(v.G * 255 + 0.5), math.floor(v.B * 255 + 0.5))
		elseif typeof(v) == "EnumItem" then v = v.Name
		elseif type(v) == "table" then v = table.concat(v, ", ") end
		local msg = box.Text
		box.Text = ""
		task.spawn(function()
			sendWebhook(lib.ReportWebhook, embed(lib, "🐞 Report Bug", 15548997, {
				{ name = "Fitur", value = selEl.tab.name .. " › " .. selEl.Title, inline = false },
				{ name = "Tipe / Flag", value = tostring(selEl.Type) .. " / " .. tostring(selEl.Flag), inline = true },
				{ name = "Nilai saat ini", value = tostring(v):sub(1, 200), inline = true },
				{ name = "Bug", value = tostring(msg):sub(1, 1000), inline = false },
			}))
		end)
		notify({ Title = "Report terkirim", Description = "Terima kasih, laporan sudah dikirim ke developer.", Type = "Success", Duration = 3 })
	end, true)
end

-- ---- panel: tema
function Window:_themePanel(body, p)
	local cur = pLabel(body, "", TEXT, 12, true)
	pLabel(body, "Pilih 1 dari " .. #Themes .. " tema. Perubahan warna dianimasikan.", SUB, 11)
	local grid = new("Frame", { Size = UD(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = nextOrd(body) }, body)
	new("UIGridLayout", { CellSize = UD(0.5, -4, 0, 52), CellPadding = UD(0, 8, 0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, grid)
	local cells = {}
	local function render()
		cur.Text = "Tema aktif: " .. Themes[ThemeIdx].name
		for i, c in ipairs(cells) do
			c.st.Transparency = (i == ThemeIdx) and 0 or 0.7
			c.chk.Visible = (i == ThemeIdx)
		end
	end
	for i, t in ipairs(Themes) do
		local b = new("TextButton", { BackgroundColor3 = t.bg:Lerp(WHITE, 0.09), Text = "", AutoButtonColor = false, BorderSizePixel = 0, LayoutOrder = i }, grid)
		corner(b, 11)
		local st = stroke(b, t.a, 2, 0.7)
		local bar = new("Frame", { Position = UD(0, 10, 1, -14), Size = UD(1, -20, 0, 5), BackgroundColor3 = WHITE, BorderSizePixel = 0 }, b)
		corner(bar, 3)
		new("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, t.a), ColorSequenceKeypoint.new(0.5, t.b), ColorSequenceKeypoint.new(1, t.c) }) }, bar)
		text(b, { Position = UD(0, 10, 0, 6), Size = UD(1, -34, 0, 20), Text = t.name, Font = Enum.Font.GothamBold, TextSize = 11, TextTruncate = Enum.TextTruncate.AtEnd })
		local chk = makeIcon(b, "check", 14, t.a)
		chk.AnchorPoint = V2(1, 0)
		chk.Position = UD(1, -8, 0, 8)
		chk.Visible = false
		cells[i] = { st = st, chk = chk }
		b.MouseEnter:Connect(function() tw(b, 0.15, { BackgroundColor3 = t.bg:Lerp(WHITE, 0.15) }) end)
		b.MouseLeave:Connect(function() tw(b, 0.2, { BackgroundColor3 = t.bg:Lerp(WHITE, 0.09) }) end)
		b.Activated:Connect(function() setTheme(i); render() end)
	end
	pButton(body, "Tema acak", function() setTheme(math.random(1, #Themes)); render() end).LayoutOrder = 0
	render()
	return render
end

-- ---- panel: config
function Window:_configPanel(body, p)
	local nameBox = pBox(body, "Nama config", "default")
	local r = pRow(body, 34)
	local listBox = new("Frame", { Size = UD(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 100 }, body)
	list(listBox, 4)
	local function refresh()
		for _, c in ipairs(listBox:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
		for i, n in ipairs(self:ListConfigs()) do
			local b = pButton(listBox, n, function() nameBox.Text = n end)
			b.LayoutOrder = i
			b.Size = UD(1, 0, 0, 30)
		end
	end
	local function third(txt, fn, acc)
		local b = pButton(r, txt, fn, acc)
		b.Size = UD(1 / 3, -4, 0, 34)
	end
	third("Save", function()
		local ok = self:SaveConfig(nameBox.Text)
		notify({ Title = "Config", Description = ok and "Config tersimpan." or "Gagal menyimpan.", Type = ok and "Success" or "Error", Duration = 3 })
		refresh()
	end, true)
	third("Load", function()
		local ok = self:LoadConfig(nameBox.Text)
		notify({ Title = "Config", Description = ok and "Config dimuat." or "Config tidak ditemukan.", Type = ok and "Success" or "Error", Duration = 3 })
	end)
	third("Delete", function() self:DeleteConfig(nameBox.Text ~= "" and nameBox.Text or "default"); refresh() end)
	local auto = false
	pcall(function() auto = isfile and isfile(self.Folder .. "/autoload.txt") or false end)
	local _, al = pButton(body, "", function(_, lb)
		auto = not auto
		pcall(function()
			if auto then ensureFolder(self.Folder); writefile(self.Folder .. "/autoload.txt", nameBox.Text ~= "" and nameBox.Text or "default")
			elseif delfile and isfile(self.Folder .. "/autoload.txt") then delfile(self.Folder .. "/autoload.txt") end
		end)
		lb.Text = "Auto Load: " .. (auto and "ON" or "OFF")
	end)
	al.Text = "Auto Load: " .. (auto and "ON" or "OFF")
	pLabel(body, "CONFIG TERSIMPAN", SUB, 10, true).LayoutOrder = 99
	return refresh
end

-- ---- konfirmasi tutup
function Window:_confirmClose()
	if self._conf and self._conf.Parent then return end
	local dim = new("TextButton", { Size = UD(1, 0, 1, 0), BackgroundColor3 = C3(0, 0, 0), BackgroundTransparency = 0.45, Text = "", AutoButtonColor = false, ZIndex = 40 }, self.body)
	self._conf = dim
	local card = new("Frame", { AnchorPoint = V2(0.5, 0.5), Position = UD(0.5, 0, 0.5, 0), Size = UD(0, 280, 0, 150), BorderSizePixel = 0 }, dim)
	themed(card, "BackgroundColor3", "CARD")
	corner(card, 16)
	themed(stroke(card, WHITE, 1.2, 0.2), "Color", "STROKE")
	local sc = new("UIScale", { Scale = 0.9 }, card)
	tw(sc, 0.35, { Scale = 1 }, Enum.EasingStyle.Back)
	text(card, { Position = UD(0, 0, 0, 20), Size = UD(1, 0, 0, 24), Text = "Tutup Hub?", Font = Enum.Font.GothamBold, TextSize = 17, TextXAlignment = Enum.TextXAlignment.Center })
	text(card, { Position = UD(0, 16, 0, 50), Size = UD(1, -32, 0, 32), Text = "UI akan dihapus. Gunakan tombol minimize kalau hanya ingin menyembunyikan.", TextColor3 = SUB, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Center, TextSize = 11 })
	local function btn(label, x, accent, fn)
		local b = new("TextButton", { Position = UD(x, x == 0 and 16 or 6, 0, 98), Size = UD(0.5, -22, 0, 34), BackgroundColor3 = WHITE, BackgroundTransparency = accent and 0 or 0.3, Text = label, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = accent and C3(255, 255, 255) or TEXT, AutoButtonColor = false, BorderSizePixel = 0 }, card)
		corner(b, 10)
		if accent then b.BackgroundColor3 = T.BAD else themed(b, "BackgroundColor3", "CARD2") end
		b.Activated:Connect(fn)
	end
	btn("Batal", 0, false, function() dim:Destroy() end)
	btn("Tutup", 0.5, true, function() dim:Destroy(); self:Destroy() end)
end

-- ---- tombol melayang (pill) untuk buka / tutup
local function buildPill(win, o)
	local root = getRoot()
	local pill = new("Frame", { Name = "pill", AnchorPoint = V2(0.5, 0), Position = UD(0.5, 0, 0, -50), Size = UD(0, 0, 0, 42), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = C3(8, 9, 11), BorderSizePixel = 0, ZIndex = 20 }, root)
	corner(pill, "full")
	stroke(pill, WHITE, 1, 0.88)
	pad(pill, 10, 0, 16, 0)
	list(pill, 10, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)
	local ic = new("ImageLabel", { Size = UD(0, 26, 0, 26), BackgroundTransparency = 1, Image = asset(o.Icon), LayoutOrder = 1, ZIndex = 21 }, pill)
	corner(ic, 8)
	text(pill, { Size = UD(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = tostring(o.Title or "Melow Hub"), Font = Enum.Font.GothamBold, TextSize = 15, LayoutOrder = 2, ZIndex = 21 })
	local dotBox = new("Frame", { Size = UD(0, 16, 0, 16), BackgroundTransparency = 1, LayoutOrder = 3, ZIndex = 21 }, pill)
	local ring = new("Frame", { AnchorPoint = V2(0.5, 0.5), Position = UD(0.5, 0, 0.5, 0), Size = UD(0, 10, 0, 10), BackgroundTransparency = 1, ZIndex = 21 }, dotBox)
	corner(ring, "full")
	local rs = stroke(ring, T.GOOD, 2, 0.4)
	local dot = new("Frame", { AnchorPoint = V2(0.5, 0.5), Position = UD(0.5, 0, 0.5, 0), Size = UD(0, 10, 0, 10), BackgroundColor3 = T.GOOD, BorderSizePixel = 0, ZIndex = 22 }, dotBox)
	corner(dot, "full")
	win.dot = dot
	local ps = new("UIScale", {}, pill)
	pill.MouseEnter:Connect(function() tw(ps, 0.2, { Scale = 1.05 }, Enum.EasingStyle.Back) end)
	pill.MouseLeave:Connect(function() tw(ps, 0.25, { Scale = 1 }) end)
	makeDrag(pill, pill, function()
		tw(ps, 0.08, { Scale = 0.94 })
		task.delay(0.09, function() tw(ps, 0.25, { Scale = 1 }, Enum.EasingStyle.Back) end)
		win:Toggle()
	end)
	local tm = 0
	Updaters[#Updaters + 1] = function(dt)
		if not pill.Parent then return end
		tm = (tm + dt * 0.9) % 1
		ring.Size = UD(0, 10 + 14 * tm, 0, 10 + 14 * tm)
		rs.Transparency = 0.3 + 0.7 * tm
		rs.Color = dot.BackgroundColor3
	end
	tw(pill, 0.7, { Position = UD(0.5, 0, 0, 10) }, Enum.EasingStyle.Back)
	return pill
end

-- ---- judul berwarna (TitleConfig)
local function buildTitle(parent, o, size)
	local cfg = o.TitleConfig
	local box = new("Frame", { Size = UD(1, 0, 0, size + 4), BackgroundTransparency = 1 }, parent)
	list(box, 4, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)
	local words = cfg and cfg.Words
	if type(words) ~= "table" or #words == 0 then words = { tostring(o.Title or "Melow Hub") } end
	local grads = {}
	for i, w in ipairs(words) do
		local txt, cols = w, nil
		if type(w) == "table" then txt, cols = w.Text, w.Colors end
		local l = text(box, { Size = UD(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = tostring(txt), Font = Enum.Font.GothamBold, TextSize = size, TextColor3 = WHITE, LayoutOrder = i })
		if cols and #cols >= 2 then
			local ks = {}
			for j, c in ipairs(cols) do ks[j] = ColorSequenceKeypoint.new((j - 1) / (#cols - 1), c) end
			grads[#grads + 1] = new("UIGradient", { Color = ColorSequence.new(ks) }, l)
		elseif not cfg or cfg.Gradient ~= false then
			local g = new("UIGradient", {}, l)
			themedGrad(g, "ACC", "ACC2", "ACC3")
			grads[#grads + 1] = g
		end
	end
	local t0 = 0
	Updaters[#Updaters + 1] = function(dt)
		if not box.Parent then return end
		t0 = t0 + dt
		for _, g in ipairs(grads) do g.Offset = V2(math.sin(t0 * 0.8) * 0.25, 0) end
	end
	return box
end

-- ============================================================ TOMBOL KEYBOARD
local keyBound = false
local function bindKeys()
	if keyBound then return end
	keyBound = true
	bind(UIS.InputBegan, function(i, gp)
		if i.UserInputType ~= Enum.UserInputType.Keyboard then return end
		for _, lib in ipairs(Libs) do
			for _, win in ipairs(lib.Windows) do
				local consumed = false
				for _, el in ipairs(win.keybinds) do
					if el.Listening then
						el.Listening = false
						consumed = true
						if i.KeyCode == Enum.KeyCode.Escape then el:Set(el.Value, true) else el:Set(i.KeyCode, false) end
					end
				end
				if not consumed and not gp and not UIS:GetFocusedTextBox() then
					if i.KeyCode == win.toggleKey then
						win:Toggle()
					else
						for _, el in ipairs(win.keybinds) do
							if el.Value and i.KeyCode == el.Value then pcall(el.Callback, el.Value) end
						end
					end
				end
			end
		end
	end)
end

-- ============================================================ CREATE WINDOW
function Lib:CreateWindow(o)
	o = o or {}
	if self._ksUsed and not self.KeyInfo then
		notify({ Title = "Akses ditolak", Description = "Key belum valid (harus diawali Melow-). UI tidak dibuka.", Type = "Error", Duration = 5 })
		warn("[Melow] CreateWindow ditolak: key belum diverifikasi")
		return nil
	end
	local root = getRoot()
	if o.Theme then setTheme(o.Theme, true) end
	if o.Webhook then self.Webhook = o.Webhook end
	if o.ReportWebhook then self.ReportWebhook = o.ReportWebhook end
	local vp = viewport()
	local W, H = 560, 420
	local sz = o.Size
	if typeof(sz) == "Vector2" then W, H = sz.X, sz.Y elseif typeof(sz) == "UDim2" then W, H = sz.X.Offset, sz.Y.Offset end
	W, H = math.min(W, vp.X - 20), math.min(H, vp.Y - 20)
	local CP = { Enabled = true, Theme = true, Fps = true, Ping = true, Profile = true, Key = true, Discord = true, Report = true, Config = true }
	if type(o.ConfigPanel) == "table" then for k, v in pairs(o.ConfigPanel) do CP[k] = v end elseif o.ConfigPanel == false then CP.Enabled = false end

	local win = setmetatable({
		lib = self, opts = o, W = W, H = H, Flags = self.Flags, Elements = {}, keybinds = {}, tabs = {}, seps = {}, panels = {}, _ord = 0,
		open = false, tok = 0, Folder = tostring(o.Folder or self.Folder or "MelowHub"), toggleKey = o.ToggleKey or Enum.KeyCode.RightShift, CP = CP,
	}, Window)
	self.Windows[#self.Windows + 1] = win
	bindKeys()

	local holder = new("Frame", { Name = "w", AnchorPoint = V2(0.5, 0.5), Position = UD(0.5, 0, 0.5, 0), Size = UD(0, W, 0, H), BackgroundTransparency = 1, Visible = false, ZIndex = 5 }, root)
	win.holder = holder
	local body = new("CanvasGroup", { Size = UD(1, 0, 1, 0), BackgroundTransparency = 0.04, BorderSizePixel = 0, GroupTransparency = 1 }, holder)
	themed(body, "BackgroundColor3", "BG")
	corner(body, 16)
	themed(stroke(body, WHITE, 1.3, 0.1), "Color", "STROKE")
	win.body = body
	win.scale = new("UIScale", { Scale = 0.86 }, body)
	local glow = new("Frame", { Size = UD(1, 0, 1, 0), BackgroundColor3 = WHITE, BorderSizePixel = 0 }, body)
	themedGrad(new("UIGradient", { Rotation = 35, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.84), NumberSequenceKeypoint.new(0.5, 1), NumberSequenceKeypoint.new(1, 0.92) }) }, glow), "ACC", "ACC2", "ACC3")

	-- sidebar
	local SW = math.floor(math.clamp(W * 0.3, 132, 178))
	local side = new("Frame", { Size = UD(0, SW, 1, 0), BackgroundTransparency = 0.45, BorderSizePixel = 0 }, body)
	themed(side, "BackgroundColor3", "SIDE")
	local sl = new("Frame", { AnchorPoint = V2(1, 0), Position = UD(1, 0, 0, 0), Size = UD(0, 1, 1, 0), BackgroundTransparency = 0.5, BorderSizePixel = 0 }, side)
	themed(sl, "BackgroundColor3", "STROKE")

	local brand = new("Frame", { Position = UD(0, 8, 0, 8), Size = UD(1, -16, 0, 56), BackgroundColor3 = WHITE, BackgroundTransparency = 0.45, BorderSizePixel = 0, Active = true }, side)
	corner(brand, 12)
	themedGrad(new("UIGradient", { Rotation = 20 }, brand), "ACC", "ACC2")
	themed(stroke(brand, WHITE, 1, 0.5), "Color", "ACC")
	local ic = new("ImageLabel", { Position = UD(0, 10, 0.5, -17), Size = UD(0, 34, 0, 34), BackgroundTransparency = 1, Image = asset(o.Icon) }, brand)
	corner(ic, 9)
	local tbox = new("Frame", { Position = UD(0, 52, 0, 9), Size = UD(1, -58, 0, 22), BackgroundTransparency = 1, ClipsDescendants = true }, brand)
	buildTitle(tbox, o, 14)
	text(brand, { Position = UD(0, 52, 0, 31), Size = UD(1, -58, 0, 14), Text = tostring(o.Subtitle or o.Author or ""), TextColor3 = TEXT, TextTransparency = 0.25, TextSize = 10, TextTruncate = Enum.TextTruncate.AtEnd })
	makeDrag(brand, holder)

	local sf = new("Frame", { Position = UD(0, 8, 0, 72), Size = UD(1, -16, 0, 32), BackgroundTransparency = 0.35, BorderSizePixel = 0 }, side)
	themed(sf, "BackgroundColor3", "CARD")
	corner(sf, 10)
	local sst = stroke(sf, WHITE, 1, 0.4)
	themed(sst, "Color", "STROKE")
	local si = makeIcon(sf, "search", 15, "SUBC")
	si.Position = UD(0, 10, 0.5, -7)
	local sbox = new("TextBox", { Position = UD(0, 32, 0, 0), Size = UD(1, -38, 1, 0), BackgroundTransparency = 1, Text = "", PlaceholderText = "Search...", PlaceholderColor3 = SUB, TextColor3 = TEXT, Font = Enum.Font.GothamMedium, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false }, sf)
	sbox.Focused:Connect(function() tw(sst, 0.2, { Transparency = 0, Color = T.ACC }) end)
	sbox.FocusLost:Connect(function() tw(sst, 0.25, { Transparency = 0.4, Color = T.STROKE }) end)
	sbox:GetPropertyChangedSignal("Text"):Connect(function() win:_search(sbox.Text) end)

	local profH = CP.Enabled and CP.Profile and 56 or 0
	win.tabList = new("ScrollingFrame", { Position = UD(0, 8, 0, 112), Size = UD(1, -16, 1, -112 - profH - 8), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0, CanvasSize = UD(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y }, side)
	list(win.tabList, 3)
	if profH > 0 then
		local prof = new("Frame", { AnchorPoint = V2(0, 1), Position = UD(0, 8, 1, -8), Size = UD(1, -16, 0, 48), BackgroundTransparency = 0.35, BorderSizePixel = 0 }, side)
		themed(prof, "BackgroundColor3", "CARD")
		corner(prof, 12)
		themed(stroke(prof, WHITE, 1, 0.4), "Color", "STROKE")
		local av = new("ImageLabel", { Position = UD(0, 8, 0.5, -16), Size = UD(0, 32, 0, 32), BackgroundTransparency = 0.4, BorderSizePixel = 0, Image = "" }, prof)
		themed(av, "BackgroundColor3", "ACC")
		corner(av, "full")
		text(prof, { Position = UD(0, 48, 0, 7), Size = UD(1, -52, 0, 16), Text = tostring(LP.DisplayName), Font = Enum.Font.GothamBold, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd })
		local stat = text(prof, { Position = UD(0, 48, 0, 25), Size = UD(1, -52, 0, 14), Text = "", TextColor3 = SUB, TextSize = 10, TextTruncate = Enum.TextTruncate.AtEnd })
		local function upd()
			local parts = {}
			if CP.Fps then parts[#parts + 1] = FPS .. " FPS" end
			if CP.Ping then parts[#parts + 1] = getPing() .. " ms" end
			stat.Text = #parts > 0 and table.concat(parts, "  ·  ") or "Melow Member"
		end
		upd()
		Tickers[#Tickers + 1] = function() if prof.Parent then upd() end end
		task.spawn(function()
			pcall(function() av.Image = Players:GetUserThumbnailAsync(LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100) end)
		end)
	end

	-- area kanan
	local main = new("Frame", { Position = UD(0, SW, 0, 0), Size = UD(1, -SW, 1, 0), BackgroundTransparency = 1 }, body)
	local header = new("Frame", { Size = UD(1, 0, 0, 58), BackgroundTransparency = 1, Active = true }, main)
	local hl = new("Frame", { AnchorPoint = V2(0, 1), Position = UD(0, 0, 1, 0), Size = UD(1, 0, 0, 1), BackgroundTransparency = 0.5, BorderSizePixel = 0 }, header)
	themed(hl, "BackgroundColor3", "STROKE")
	makeDrag(header, holder)

	local btns = {}
	if CP.Enabled then
		if CP.Key then btns[#btns + 1] = { "key-round", function() win:_panel("key", "Key", "key-round", 340, function(b, p) return win:_keyPanel(b, p) end) end } end
		if CP.Discord then btns[#btns + 1] = { "users", function() win:_panel("discord", "Discord", "users", 360, function(b, p) return win:_discordPanel(b, p) end) end } end
		if CP.Report then btns[#btns + 1] = { "bug", function() win:_panel("report", "Report Bug", "bug", 400, function(b, p) return win:_reportPanel(b, p) end) end, "WARN" } end
		if CP.Config then btns[#btns + 1] = { "save", function() win:_panel("cfg", "Config", "save", 420, function(b, p) return win:_configPanel(b, p) end) end } end
		if CP.Theme then btns[#btns + 1] = { "palette", function() win:_panel("theme", "Tema (" .. #Themes .. ")", "palette", 520, function(b, p) return win:_themePanel(b, p) end) end } end
	end
	btns[#btns + 1] = { "minus", function() win:Toggle(false) end }
	btns[#btns + 1] = { "x", function() win:_confirmClose() end, "BAD" }
	local clusterW = #btns * 28 + (#btns - 1) * 4
	local cluster = new("Frame", { AnchorPoint = V2(1, 0), Position = UD(1, -10, 0, 15), Size = UD(0, clusterW, 0, 28), BackgroundTransparency = 1 }, header)
	list(cluster, 4, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)
	for i, d in ipairs(btns) do
		local b = new("TextButton", { Size = UD(0, 28, 0, 28), BackgroundTransparency = 0.3, Text = "", AutoButtonColor = false, BorderSizePixel = 0, LayoutOrder = i }, cluster)
		themed(b, "BackgroundColor3", "CARD2")
		corner(b, 9)
		local icn = makeIcon(b, d[1], 15, "TXT")
		icn.Position = UD(0.5, -7, 0.5, -7)
		local sc = new("UIScale", {}, b)
		local hov = d[3] and T[d[3]] or T.ACC
		b.MouseEnter:Connect(function() tw(b, 0.18, { BackgroundColor3 = d[3] and T[d[3]] or T.ACC, BackgroundTransparency = 0.45 }); tw(sc, 0.2, { Scale = 1.1 }, Enum.EasingStyle.Back) end)
		b.MouseLeave:Connect(function() tw(b, 0.25, { BackgroundColor3 = T.CARD2, BackgroundTransparency = 0.3 }); tw(sc, 0.2, { Scale = 1 }) end)
		b.Activated:Connect(function()
			tw(sc, 0.07, { Scale = 0.9 })
			task.delay(0.08, function() tw(sc, 0.2, { Scale = 1 }, Enum.EasingStyle.Back) end)
			d[2]()
		end)
	end
	win.pageTitle = text(header, { Position = UD(0, 16, 0, 9), Size = UD(1, -(clusterW + 30), 0, 24), Text = "", Font = Enum.Font.GothamBold, TextSize = 18, TextTruncate = Enum.TextTruncate.AtEnd })
	win.pageDesc = text(header, { Position = UD(0, 16, 0, 33), Size = UD(1, -(clusterW + 30), 0, 16), Text = "", TextColor3 = SUB, TextSize = 11, TextTruncate = Enum.TextTruncate.AtEnd })
	win.content = new("Frame", { Position = UD(0, 0, 0, 59), Size = UD(1, 0, 1, -59), BackgroundTransparency = 1, ClipsDescendants = true }, main)

	if o.FloatingIcon ~= false then win.pill = buildPill(win, o) end
	win:Toggle(true)
	task.delay(1.2, function() self:_logUsage() end)
	return win
end

-- ============================================================ KEY SYSTEM
local function keyOk(k, prefix)
	local s = tostring(k or ""):match("^%s*(.-)%s*$")
	prefix = prefix or "Melow-"
	return #s > #prefix and s:sub(1, #prefix):lower() == prefix:lower()
end
local SOCIAL_ICON = { discord = "message-circle", tiktok = "video", youtube = "youtube", website = "globe", web = "globe", telegram = "send", github = "github", instagram = "instagram", twitter = "twitter", facebook = "facebook" }

function Lib:CreateKeySystem(o)
	o = o or {}
	self._ksUsed = true
	local lib = self
	local root = getRoot()
	if o.Webhook then self.Webhook = o.Webhook end
	if o.ReportWebhook then self.ReportWebhook = o.ReportWebhook end
	if o.Theme then setTheme(o.Theme, true) end
	local folder = tostring(o.Folder or "MelowHub")
	self.Folder = folder
	local duration = o.Duration or 86400
	local prefix = o.KeyPrefix or "Melow-"
	local saved = readJson(folder .. "/key.json")
	local savedOk = saved and tonumber(saved.expires) and saved.expires > os.time() and keyOk(saved.key, prefix)

	local vp = viewport()
	local KW = math.min(400, vp.X - 24)
	local holder = new("Frame", { AnchorPoint = V2(0.5, 0.5), Position = UD(0.5, 0, 0.5, 0), Size = UD(0, KW, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 20 }, root)
	local card = new("CanvasGroup", { Size = UD(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Position = UD(0, 0, 0, 20), BackgroundTransparency = 0.03, BorderSizePixel = 0, GroupTransparency = 1 }, holder)
	themed(card, "BackgroundColor3", "BG")
	corner(card, 20)
	themed(stroke(card, WHITE, 1.4, 0.1), "Color", "STROKE")
	local sc = new("UIScale", { Scale = 0.9 }, card)
	local glow = new("Frame", { Size = UD(1, 0, 1, 0), BackgroundColor3 = WHITE, BorderSizePixel = 0 }, card)
	themedGrad(new("UIGradient", { Rotation = 35, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.82), NumberSequenceKeypoint.new(0.5, 1), NumberSequenceKeypoint.new(1, 0.9) }) }, glow), "ACC", "ACC2", "ACC3")
	local content = new("Frame", { Size = UD(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 }, card)
	pad(content, 26, 26, 26, 22)
	list(content, 10, Enum.FillDirection.Vertical, Enum.HorizontalAlignment.Center)
	tw(card, 0.55, { GroupTransparency = 0, Position = UD(0, 0, 0, 0) })
	tw(sc, 0.6, { Scale = 1 }, Enum.EasingStyle.Back)

	local lo = 0
	local function nord() lo = lo + 1; return lo end
	local logo = new("ImageLabel", { Size = UD(0, 64, 0, 64), BackgroundTransparency = 1, Image = asset(o.Icon), LayoutOrder = nord() }, content)
	corner(logo, 18)
	local tl = text(content, { Size = UD(1, 0, 0, 26), Text = tostring(o.Title or "Authentication"), Font = Enum.Font.GothamBold, TextSize = 21, TextXAlignment = Enum.TextXAlignment.Center, LayoutOrder = nord() })
	themedGrad(new("UIGradient", {}, tl), "ACC", "ACC2", "ACC3")
	tl.TextColor3 = WHITE
	text(content, { Size = UD(1, 0, 0, 16), Text = tostring(o.Subtitle or "Masukkan key untuk melanjutkan"), TextColor3 = SUB, TextXAlignment = Enum.TextXAlignment.Center, LayoutOrder = nord() })
	local kf = new("Frame", { Size = UD(1, 0, 0, 44), BackgroundTransparency = 0.3, BorderSizePixel = 0, LayoutOrder = nord() }, content)
	themed(kf, "BackgroundColor3", "CARD2")
	corner(kf, 12)
	local kst = stroke(kf, WHITE, 1, 0.4)
	themed(kst, "Color", "STROKE")
	local ki = makeIcon(kf, "key-round", 17, "ACC")
	ki.Position = UD(0, 13, 0.5, -8)
	local kb = new("TextBox", { Position = UD(0, 40, 0, 0), Size = UD(1, -50, 1, 0), BackgroundTransparency = 1, Text = "", PlaceholderText = "Melow-XXXXXXXX", PlaceholderColor3 = SUB, TextColor3 = TEXT, Font = Enum.Font.GothamMedium, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false, TextTruncate = Enum.TextTruncate.AtEnd }, kf)
	kb.Focused:Connect(function() tw(kst, 0.2, { Transparency = 0, Color = T.ACC }) end)
	kb.FocusLost:Connect(function() tw(kst, 0.25, { Transparency = 0.4, Color = T.STROKE }) end)
	local status = text(content, { Size = UD(1, 0, 0, 16), Text = "", TextColor3 = SUB, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Center, LayoutOrder = nord() })
	local btnBox = new("Frame", { Size = UD(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = nord() }, content)
	list(btnBox, 8)
	local socBox = new("Frame", { Size = UD(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = nord() }, content)
	list(socBox, 8, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)
	local foot = text(content, { Size = UD(1, 0, 0, 14), Text = "Key aktif " .. fmtTime(duration) .. (self.Webhook and "  •  penggunaan dicatat (username & game)" or ""), TextColor3 = SUB, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Center, LayoutOrder = nord() })
	local x = new("TextButton", { AnchorPoint = V2(1, 0), Position = UD(1, -12, 0, 12), Size = UD(0, 28, 0, 28), BackgroundTransparency = 0.3, Text = "", AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 5 }, card)
	themed(x, "BackgroundColor3", "CARD2")
	corner(x, "full")
	local xi = makeIcon(x, "x", 14, "TXT")
	xi.Position = UD(0.5, -7, 0.5, -7)
	x.MouseEnter:Connect(function() tw(x, 0.15, { BackgroundColor3 = T.BAD, BackgroundTransparency = 0.2 }) end)
	x.MouseLeave:Connect(function() tw(x, 0.2, { BackgroundColor3 = T.CARD2, BackgroundTransparency = 0.3 }) end)
	makeDrag(card, holder)

	local ks = { lib = lib, primary = nil }
	local closed = false
	local function setStatus(t2, col) status.Text = tostring(t2 or ""); status.TextColor3 = col or SUB end
	local function shake()
		for _, dx in ipairs({ 10, -10, 6, -6, 0 }) do
			tw(holder, 0.05, { Position = UD(0.5, dx, 0.5, 0) })
			task.wait(0.05)
		end
	end
	function ks:GetText() return kb.Text end
	function ks:SetText(t2) kb.Text = tostring(t2 or "") end
	function ks:SetStatus(t2, ty) setStatus(t2, ty == "Error" and T.BAD or (ty == "Success" and T.GOOD or SUB)) end
	function ks:Notify(n) notify(n) end
	function ks:IsKeyValid()
		local key = kb.Text
		if keyOk(key, prefix) then
			key = key:match("^%s*(.-)%s*$")
			if not lib.KeyInfo or lib.KeyInfo.Key ~= key then
				local expires = (savedOk and saved.key == key) and saved.expires or (os.time() + duration)
				lib.KeyInfo = { Key = key, Expires = expires, Duration = duration, Name = LP.Name, Folder = folder }
				ensureFolder(folder)
				writeJson(folder .. "/key.json", { key = key, expires = expires, duration = duration })
			end
			lib:_expiryWatch()
			setStatus("Berhasil! Selamat datang, " .. tostring(LP.DisplayName), T.GOOD)
			return true
		end
		setStatus("Key tidak valid. Harus diawali " .. prefix, T.BAD)
		task.spawn(shake)
		return false
	end
	function ks:Destroy()
		if closed then return end
		closed = true
		tw(card, 0.3, { GroupTransparency = 1, Position = UD(0, 0, 0, 16) })
		tw(sc, 0.3, { Scale = 0.92 })
		task.delay(0.4, function() pcall(function() holder:Destroy() end) end)
	end
	x.Activated:Connect(function() ks:Destroy() end)

	local bn = 0
	function ks:CreateButton(b)
		b = b or {}
		bn = bn + 1
		local primary = b.Primary
		if primary == nil then primary = (ks.primary == nil) end
		local label = tostring(b.Description or b.Title or b.Text or "Button")
		local btn = new("TextButton", { Size = UD(1, 0, 0, 42), BackgroundColor3 = WHITE, BackgroundTransparency = primary and 0 or 0.3, Text = "", AutoButtonColor = false, BorderSizePixel = 0, LayoutOrder = b.Order or bn }, btnBox)
		corner(btn, 12)
		if primary then themedGrad(new("UIGradient", {}, btn), "ACC", "ACC2", "ACC3") else themed(btn, "BackgroundColor3", "CARD2"); themed(stroke(btn, WHITE, 1, 0.4), "Color", "STROKE") end
		text(btn, { Size = UD(1, 0, 1, 0), Text = label, Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = primary and C3(18, 18, 28) or TEXT, TextXAlignment = Enum.TextXAlignment.Center })
		local fx = pressFx(btn)
		local cb = b.Callback or function() end
		btn.Activated:Connect(function() fx(); pcall(cb) end)
		if primary and not ks.primary then ks.primary = cb end
		return btn
	end
	local sn = 0
	function ks:CreateSocialButton(s)
		s = s or {}
		sn = sn + 1
		local ty = tostring(s.Type or "Link")
		local link = tostring(s.Link or "")
		local b = new("TextButton", { Size = UD(0, 0, 0, 34), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 0.3, Text = "", AutoButtonColor = false, BorderSizePixel = 0, LayoutOrder = s.Order or sn }, socBox)
		themed(b, "BackgroundColor3", "CARD2")
		corner(b, 10)
		themed(stroke(b, WHITE, 1, 0.4), "Color", "STROKE")
		pad(b, 10, 0, 12, 0)
		list(b, 7, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)
		local ico = makeIcon(b, s.Icon or SOCIAL_ICON[ty:lower()] or "link", 16, "ACC")
		ico.LayoutOrder = 1
		text(b, { Size = UD(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = ty, Font = Enum.Font.GothamBold, TextSize = 12, LayoutOrder = 2 })
		local fx = pressFx(b)
		b.Activated:Connect(function()
			fx()
			copy(link)
			if ty:lower() == "discord" then
				local code = link:match("discord%.gg/(%w+)") or link:match("discord%.com/invite/(%w+)")
				if code then
					pcall(function()
						httpReq({ Url = "http://127.0.0.1:6463/rpc?v=1", Method = "POST", Headers = { ["Content-Type"] = "application/json", Origin = "https://discord.com" },
							Body = HttpService:JSONEncode({ cmd = "INVITE_BROWSER", args = { code = code }, nonce = HttpService:GenerateGUID(false) }) })
					end)
				end
			end
			notify({ Title = ty, Description = "Link disalin: " .. link, Type = "Success", Duration = 3 })
		end)
		return b
	end
	kb.FocusLost:Connect(function(enter) if enter and ks.primary then pcall(ks.primary) end end)
	if o.OnSuccess then
		ks:CreateButton({ Description = "Verify", Callback = function()
			if ks:IsKeyValid() then
				task.wait(0.6)
				ks:Destroy()
				task.spawn(o.OnSuccess, lib.KeyInfo)
			end
		end })
	end
	task.delay(0.7, function()
		if savedOk and o.AutoLogin ~= false and ks.primary and not closed then
			kb.Text = saved.key
			setStatus("Key tersimpan ditemukan, memverifikasi...", SUB)
			task.wait(0.4)
			pcall(ks.primary)
		end
	end)
	self._ks = ks
	return ks
end

-- ============================================================ EXPORT
local MelowLib = { Version = "2.0.0", Themes = Themes }
function MelowLib.new()
	local lib = setmetatable({ Flags = {}, Windows = {}, Folder = "MelowHub" }, Lib)
	Libs[#Libs + 1] = lib
	return lib
end
env.__MelowLibCleanup = function()
	for _, c in ipairs(Conns) do pcall(function() c:Disconnect() end) end
	if themeConn then pcall(function() themeConn:Disconnect() end) end
	pcall(closePopup)
	pcall(function() if Root then Root:Destroy() end end)
	Tickers, Updaters = {}, {}
	Libs = {}
end
return MelowLib
