--!strict
-- Roblox Studio LocalScript: Hack Showcase Hub (Security Admin Hop + Motion Blur + RightShift Toggle + EN/KR + Detailed UI)
-- Place inside: StarterPlayer -> StarterPlayerScripts

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
	if Workspace.CurrentCamera then
		Camera = Workspace.CurrentCamera
	end
end)

-------------------------------------------------------------------------
-- 1. FULL LOCALIZATION (Default: English -> Instant Switch to 한국어)
-------------------------------------------------------------------------
local LANG: {[string]: {[string]: string}} = {
	["English"] = {
		Title = "Title Here | Hack Showcase Suite",
		TabCombat = "Combat",
		TabVisuals = "Visuals",
		TabMove = "Movement",
		TabSecurity = "Security",
		TabSettings = "Settings",

		-- Sections
		SecAimbot = "FOV Aimbot & Trigger",
		SecHitbox = "Target & Hitbox",
		SecESPMain = "ESP Master & Boxes",
		SecESPExtras = "ESP Indicators & 3D",
		SecCamBlur = "Motion Blur & Camera",
		SecWorld = "World & Overlays",
		SecMoveMain = "Fly / NoClip / Speed",
		SecMoveExtras = "Physics & Mobility",
		SecAdminGuard = "Admin Detection & Hop",
		SecGuardRules = "Detection Filters",
		SecConfig = "Config Presets",
		SecMainUI = "Main & Indicators",
		SecTheme = "Language & Theme",

		-- Combat & Aimbot
		Aimbot = "FOV Aimbot (Head)",
		ShowFOV = "Show FOV Circle",
		FOVRadius = "FOV Circle Radius",
		AimSmoothness = "Aim Smoothness",
		TeamCheck = "Team Check",
		VisibilityCheck = "Visibility Check (Wall)",
		Triggerbot = "Triggerbot (Auto Click)",
		TriggerDelay = "Trigger Click Delay",
		AimKey = "Aim Key Mode",
		TargetDummies = "Include NPC / Dummies",
		HitboxExpander = "Hitbox Expander",
		HitboxSize = "Hitbox Scale",
		HitboxTransp = "Hitbox Transparency",

		-- ESP
		ESPEnabled = "Master ESP",
		ESPBox = "2D Bounding Box",
		ESPCornerBox = "Corner Box",
		ESPName = "Player Name",
		ESPDistance = "Distance (Studs)",
		ESPHealthBar = "Health Bar",
		ESPHeadDot = "Head Dot",
		ESPSkeleton = "Skeleton Center Dot",
		ESPSnaplines = "Snaplines",
		ESPHighlight = "3D Highlight",
		ESPTeamColor = "Team Color Sync",
		ESPMaxDist = "Max ESP Distance",

		-- Motion Blur & Camera / World
		MotionBlur = "Motion Blur",
		BlurIntensity = "Blur Multiplier",
		BlurMaxSize = "Max Blur Size",
		BlurSmooth = "Blur Smoothing",
		CustomFOVEnabled = "Custom Camera FOV",
		CustomFOV = "Camera FOV",
		ShoulderOffset = "Shoulder Camera",
		ShoulderX = "Shoulder Offset X",
		ShoulderY = "Shoulder Offset Y",
		Freecam = "Freecam",
		FreecamSpeed = "Freecam Speed",
		Fullbright = "Fullbright",
		ClearAtmosphere = "Clear Fog / Atmosphere",
		Crosshair = "Center Crosshair",
		StatsOverlay = "FPS & Ping Overlay",
		AccentPulse = "Accent Color Pulse",

		-- Movement & Physics
		Fly = "Fly [F]",
		FlySpeed = "Fly Speed",
		NoClip = "NoClip [N]",
		SpeedEnabled = "Custom WalkSpeed",
		WalkSpeed = "WalkSpeed",
		JumpEnabled = "Custom JumpPower",
		JumpPower = "JumpPower",
		InfiniteJump = "Infinite Jump",
		BunnyHop = "BunnyHop (Auto Jump)",
		AirStrafe = "AirStrafe Boost",
		AntiFallClamp = "Anti-Fall Velocity Clamp",
		ZeroGravity = "Low / Zero Gravity",
		GravityVal = "Gravity Value",
		FreezeChar = "Freeze Character",
		DashPower = "Dash Impulse Power",
		DashBtn = "Dash Forward [G]",
		TpBtn = "Teleport to Cursor [T]",

		-- Security / Admin Hop
		AutoServerHop = "Auto Hop on Admin Join",
		HopDelay = "Hop Delay (Sec)",
		HopNowBtn = "Hop Server Now",
		DetectUserIds = "Detect Admin UserIds",
		DetectGroupRank = "Detect Group Staff/Rank",
		DetectKeywords = "Detect Name Keywords",
		AdminGroupId = "Admin Group ID",
		AdminMinRank = "Min Admin Rank",
		AdminKeywords = "Admin Keywords",
		PanicHideUI = "Hide UI on Admin Alert",

		-- Settings & Config
		Language = "Language",
		ConfigName = "Config Name",
		ConfigDrop = "Saved Config",
		Load = "Load",
		Save = "Save",
		Create = "Create",
		Delete = "Delete",
		OpenClose = "Open / Close [RShift]",
		JoinDiscord = "Join Discord",
		RejoinServer = "Rejoin Server",
		RejoinGame = "Rejoin Game",
		CopyJoinScript = "Copy Join Script",
		ResetPhysBtn = "Reset Physics",
		RespawnBtn = "Respawn Character",
		Unload = "Unload Hub",
		Watermark = "Watermark",
		CustomX = "Custom X",
		CustomY = "Custom Y",
		Keybinds = "Keybinds",
		PosX = "Position X",
		PosY = "Position Y",
		LowPerfMode = "Low-Lag Mode",
		AutoSave = "Auto-Save Config",
		Presets = "Theme Presets",

		-- Messages
		MsgSaved = "Saved config: ",
		MsgLoaded = "Loaded config: ",
		MsgCopied = "Join script copied!",
		MsgLangChanged = "Switched to English",
		MsgAdminDetected = "ADMIN DETECTED! Hopping server...",
		MsgHopping = "Searching another server...",
	},
	["한국어"] = {
		Title = "Title Here | 핵 체험 보안 허브",
		TabCombat = "전투 (Combat)",
		TabVisuals = "시각/블러 (Visuals)",
		TabMove = "이동/물리 (Move)",
		TabSecurity = "보안 (Security)",
		TabSettings = "설정 (Settings)",

		-- 섹션
		SecAimbot = "FOV 에임봇 & 트리거",
		SecHitbox = "타겟 & 히트박스",
		SecESPMain = "ESP 마스터 & 박스",
		SecESPExtras = "ESP 상세 & 3D 외곽선",
		SecCamBlur = "모션블러 & 카메라",
		SecWorld = "월드 & 화면 오버레이",
		SecMoveMain = "플라이 / 벽뚫 / 스피드",
		SecMoveExtras = "물리 & 기동성",
		SecAdminGuard = "관리자 감지 & 서버 이동",
		SecGuardRules = "관리자 판별 조건",
		SecConfig = "설정 프리셋",
		SecMainUI = "메인 & 화면 표시기",
		SecTheme = "언어 & 커스텀 테마",

		-- 전투 & 에임봇
		Aimbot = "FOV 에임봇 (머리 자동 조준)",
		ShowFOV = "FOV 원 표시",
		FOVRadius = "FOV 원 반지름",
		AimSmoothness = "에임 부드러움",
		TeamCheck = "아군 제외 (팀 체크)",
		VisibilityCheck = "벽 가림 판별 (시야 체크)",
		Triggerbot = "트리거봇 (원 안 진입 시 클릭)",
		TriggerDelay = "트리거 클릭 간격",
		AimKey = "에임봇 작동 키",
		TargetDummies = "더미/NPC 타겟 포함",
		HitboxExpander = "히트박스 확장",
		HitboxSize = "히트박스 크기",
		HitboxTransp = "히트박스 투명도",

		-- ESP
		ESPEnabled = "ESP 마스터 스위치",
		ESPBox = "2D 박스 ESP",
		ESPCornerBox = "코너 박스 ESP",
		ESPName = "플레이어 이름",
		ESPDistance = "거리 표시 (Studs)",
		ESPHealthBar = "체력 바 ESP",
		ESPHeadDot = "머리 점 (Head Dot)",
		ESPSkeleton = "관절 중심점 표시",
		ESPSnaplines = "스냅라인 (화면 선)",
		ESPHighlight = "3D 외곽선 하이라이트",
		ESPTeamColor = "팀 색상 동기화",
		ESPMaxDist = "ESP 최대 거리",

		-- 모션블러 & 카메라 / 월드
		MotionBlur = "모션블러 (Motion Blur)",
		BlurIntensity = "블러 강도 배율",
		BlurMaxSize = "최대 블러 크기",
		BlurSmooth = "블러 부드러움",
		CustomFOVEnabled = "카메라 시야각(FOV) 변경",
		CustomFOV = "카메라 FOV",
		ShoulderOffset = "숄더뷰 카메라 오프셋",
		ShoulderX = "숄더뷰 가로 X",
		ShoulderY = "숄더뷰 세로 Y",
		Freecam = "프리캠 (자유 시점)",
		FreecamSpeed = "프리캠 이동 속도",
		Fullbright = "풀브라이트 (전체 밝기)",
		ClearAtmosphere = "안개 / 대기 제거",
		Crosshair = "중앙 크로스헤어",
		StatsOverlay = "FPS & 핑 오버레이",
		AccentPulse = "액센트 컬러 펄스",

		-- 이동 & 물리
		Fly = "플라이 (날기) [F]",
		FlySpeed = "플라이 속도",
		NoClip = "벽뚫기 (노클립) [N]",
		SpeedEnabled = "스피드 핵 적용",
		WalkSpeed = "이동 속도",
		JumpEnabled = "점프력 핵 적용",
		JumpPower = "점프 파워",
		InfiniteJump = "무한 점프",
		BunnyHop = "버니홉 (자동 점프)",
		AirStrafe = "공중 방향 가속",
		AntiFallClamp = "낙하 속도 제한",
		ZeroGravity = "중력 조절 모드",
		GravityVal = "중력 값",
		FreezeChar = "캐릭터 고정 (Freeze)",
		DashPower = "대시 힘",
		DashBtn = "전방 대시 [G]",
		TpBtn = "커서 텔레포트 [T]",

		-- 보안 / 관리자 감지 & 서버 이동
		AutoServerHop = "관리자 접속 시 자동 서버 이동",
		HopDelay = "이동 대기 시간 (초)",
		HopNowBtn = "즉시 다른 서버로 이동",
		DetectUserIds = "관리자 UserId 목록 감지",
		DetectGroupRank = "그룹 관리자/직급 감지",
		DetectKeywords = "닉네임 키워드 감지",
		AdminGroupId = "관리자 그룹 ID",
		AdminMinRank = "최소 관리자 랭크",
		AdminKeywords = "감지 키워드 (쉼표 구분)",
		PanicHideUI = "관리자 감지 시 UI 숨김",

		-- 설정 & 프리셋
		Language = "언어 (Language)",
		ConfigName = "프리셋 이름",
		ConfigDrop = "저장된 프리셋",
		Load = "불러오기",
		Save = "저장",
		Create = "새로 만들기",
		Delete = "삭제",
		OpenClose = "메뉴 열기/닫기 [RShift]",
		JoinDiscord = "디스코드 복사",
		RejoinServer = "현재 서버 재접속",
		RejoinGame = "게임 재접속",
		CopyJoinScript = "접속 코드 복사",
		ResetPhysBtn = "물리 상태 초기화",
		RespawnBtn = "캐릭터 리스폰",
		Unload = "스크립트 종료",
		Watermark = "워터마크 표시",
		CustomX = "가로 위치 X",
		CustomY = "세로 위치 Y",
		Keybinds = "단축키 창 표시",
		PosX = "가로 위치 X",
		PosY = "세로 위치 Y",
		LowPerfMode = "저사양 / 랙 감소 모드",
		AutoSave = "설정 자동 저장",
		Presets = "테마 프리셋",

		-- 알림
		MsgSaved = "프리셋 저장됨: ",
		MsgLoaded = "프리셋 불러옴: ",
		MsgCopied = "접속 코드가 복사되었습니다!",
		MsgLangChanged = "한국어로 변경되었습니다",
		MsgAdminDetected = "관리자 감지! 다른 서버로 이동합니다...",
		MsgHopping = "다른 서버를 찾는 중...",
	},
}

-------------------------------------------------------------------------
-- 2. THEME & CONFIG STATE
-------------------------------------------------------------------------
local Theme = {
	OptionBackground = Color3.fromRGB(24, 24, 27),
	Border3 = Color3.fromRGB(56, 56, 62),
	Border1 = Color3.fromRGB(40, 40, 45),
	SectionBackground = Color3.fromRGB(20, 20, 23),
	Border = Color3.fromRGB(6, 6, 8),
	OptionText1 = Color3.fromRGB(235, 235, 240),
	UnselectedTabText = Color3.fromRGB(125, 125, 132),
	OptionText3 = Color3.fromRGB(220, 220, 228),
	Background = Color3.fromRGB(16, 16, 18),
	UnselectedTabBackground = Color3.fromRGB(18, 18, 21),
	Accent = Color3.fromRGB(24, 78, 168),
	Risk = Color3.fromRGB(215, 65, 65),
}

local Presets: {[string]: {[string]: Color3}} = {
	["Custom"] = {
		Background = Theme.Background,
		SectionBackground = Theme.SectionBackground,
		OptionBackground = Theme.OptionBackground,
		OptionText1 = Theme.OptionText1,
		Accent = Theme.Accent,
	},
	["Default Dark"] = {
		Background = Color3.fromRGB(16, 16, 18),
		SectionBackground = Color3.fromRGB(20, 20, 23),
		OptionBackground = Color3.fromRGB(24, 24, 27),
		OptionText1 = Color3.fromRGB(235, 235, 240),
		Accent = Color3.fromRGB(24, 78, 168),
	},
	["Cyber Cyan"] = {
		Background = Color3.fromRGB(14, 17, 20),
		SectionBackground = Color3.fromRGB(18, 22, 26),
		OptionBackground = Color3.fromRGB(23, 29, 34),
		OptionText1 = Color3.fromRGB(215, 242, 248),
		Accent = Color3.fromRGB(25, 155, 205),
	},
	["Neon Lime"] = {
		Background = Color3.fromRGB(15, 18, 15),
		SectionBackground = Color3.fromRGB(19, 23, 19),
		OptionBackground = Color3.fromRGB(25, 31, 25),
		OptionText1 = Color3.fromRGB(220, 245, 220),
		Accent = Color3.fromRGB(45, 170, 85),
	},
	["Crimson Red"] = {
		Background = Color3.fromRGB(19, 15, 16),
		SectionBackground = Color3.fromRGB(24, 19, 20),
		OptionBackground = Color3.fromRGB(31, 24, 26),
		OptionText1 = Color3.fromRGB(242, 222, 225),
		Accent = Color3.fromRGB(185, 42, 55),
	},
}

local Config = {
	-- Starts in English; switchable to 한국어 in Settings
	Language = "English",
	MenuOpen = true,
	ToggleKeyMain = Enum.KeyCode.RightShift,
	ToggleKeyAlt = Enum.KeyCode.End,
	AimKeyMode = "Always", -- "Always", "RMB", "V"
	TargetDummies = true,
	AutoSave = false,
	LowPerfMode = false,
	SelectedPreset = "Default Dark",
	ConfigName = "",
	SelectedConfig = "none",

	-- Indicators
	Watermark = false,
	WatermarkX = 6,
	WatermarkY = 1,
	KeybindsOverlay = false,
	KeybindsX = 1,
	KeybindsY = 30,

	-- Combat & Aimbot
	Aimbot = false,
	ShowFOV = true,
	FOVRadius = 145,
	AimSmoothness = 0.28,
	TeamCheck = true,
	VisibilityCheck = true,
	Triggerbot = false,
	TriggerDelay = 0.14,
	HitboxExpander = false,
	HitboxSize = 6,
	HitboxTransp = 0.75,

	-- ESP
	ESPEnabled = true,
	ESPBox = true,
	ESPCornerBox = false,
	ESPName = true,
	ESPDistance = true,
	ESPHealthBar = true,
	ESPHeadDot = true,
	ESPSkeleton = true,
	ESPSnaplines = false,
	ESPHighlight = false,
	ESPTeamColor = true,
	ESPMaxDist = 700,

	-- Motion Blur & Camera / World
	MotionBlur = true,
	BlurIntensity = 1.4,
	BlurMaxSize = 18,
	BlurSmooth = 0.22,
	CustomFOVEnabled = false,
	CustomFOV = 85,
	ShoulderOffset = false,
	ShoulderX = 2.0,
	ShoulderY = 0.5,
	Freecam = false,
	FreecamSpeed = 55,
	Fullbright = false,
	ClearAtmosphere = false,
	Crosshair = true,
	StatsOverlay = true,
	AccentPulse = false,

	-- Movement & Physics
	Fly = false,
	FlySpeed = 70,
	NoClip = false,
	SpeedEnabled = false,
	WalkSpeed = 36,
	JumpEnabled = false,
	JumpPower = 80,
	InfiniteJump = false,
	BunnyHop = false,
	AirStrafe = false,
	AntiFallClamp = false,
	ZeroGravity = false,
	GravityVal = 25,
	FreezeChar = false,
	DashPower = 90,

	-- Security / Admin Hop
	AutoServerHop = true,
	HopDelay = 0.5,
	DetectUserIds = true,
	DetectGroupRank = true,
	DetectKeywords = true,
	AdminUserIds = "1",
	AdminGroupId = "0",
	AdminMinRank = 200,
	AdminKeywords = "admin,mod,moderator,dev,developer,owner,staff",
	PanicHideUI = true,
}

local function tr(key: string): string
	local d = LANG[Config.Language] or LANG["English"]
	return d[key] or LANG["English"][key] or key
end

local SavedConfigs: {[string]: {[string]: any}} = {}

local function cloneCfg(): {[string]: any}
	local out: {[string]: any} = {}
	for k, v in pairs(Config) do out[k] = v end
	return out
end

local function applyCfg(snap: {[string]: any})
	for k, v in pairs(snap) do
		if Config[k] ~= nil and typeof(Config[k]) == typeof(v) then
			Config[k] = v
		end
	end
end

SavedConfigs["rage_demo"] = cloneCfg()
SavedConfigs["rage_demo"].Fly = true
SavedConfigs["rage_demo"].NoClip = true
SavedConfigs["rage_demo"].Aimbot = true
SavedConfigs["rage_demo"].ShowFOV = true
SavedConfigs["rage_demo"].ESPEnabled = true

SavedConfigs["legit_demo"] = cloneCfg()
SavedConfigs["legit_demo"].Fly = false
SavedConfigs["legit_demo"].NoClip = false
SavedConfigs["legit_demo"].Aimbot = true
SavedConfigs["legit_demo"].AimSmoothness = 0.15
SavedConfigs["legit_demo"].FOVRadius = 110

-------------------------------------------------------------------------
-- 3. UI ROOT, POPUP LAYER & OVERLAYS (Declared early for notifications/hop)
-------------------------------------------------------------------------
local pGui = LocalPlayer:WaitForChild("PlayerGui")
local oldGui = pGui:FindFirstChild("HackShowcaseHubUI")
if oldGui then oldGui:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "HackShowcaseHubUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 999
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = pGui

local PopupLayer = Instance.new("Frame")
PopupLayer.Name = "PopupLayer"
PopupLayer.Size = UDim2.fromScale(1, 1)
PopupLayer.BackgroundTransparency = 1
PopupLayer.ZIndex = 120
PopupLayer.Parent = ScreenGui

local FONT = Enum.Font.Code

local function stroke(inst: GuiObject, col: Color3, thick: number?)
	local s = Instance.new("UIStroke")
	s.Color = col
	s.Thickness = thick or 1
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = inst
	return s
end

local function pad(inst: GuiObject, l: number, r: number, t: number, b: number)
	local p = Instance.new("UIPadding")
	p.PaddingLeft = UDim.new(0, l)
	p.PaddingRight = UDim.new(0, r)
	p.PaddingTop = UDim.new(0, t)
	p.PaddingBottom = UDim.new(0, b)
	p.Parent = inst
	return p
end

local Toast = Instance.new("TextLabel")
Toast.Size = UDim2.fromOffset(340, 24)
Toast.Position = UDim2.new(0.5, -170, 0, 14)
Toast.BackgroundColor3 = Theme.Background
Toast.BorderColor3 = Theme.Border1
Toast.Font = FONT
Toast.TextSize = 12
Toast.TextColor3 = Theme.OptionText1
Toast.Visible = false
Toast.ZIndex = 150
Toast.Parent = PopupLayer
stroke(Toast, Theme.Border, 1)

local function notify(msg: string)
	Toast.Text = " " .. msg .. " "
	Toast.Visible = true
	task.delay(2.5, function()
		if Toast and Toast.Parent then Toast.Visible = false end
	end)
end

-------------------------------------------------------------------------
-- 4. SECURITY: ADMIN DETECTION & SERVER HOP
-------------------------------------------------------------------------
local hopInProgress = false
local Win: Frame

local function parseAdminIdSet(): {[number]: boolean}
	local set: {[number]: boolean} = {}
	for token in string.gmatch(Config.AdminUserIds, "[^,%s]+") do
		local n = tonumber(token)
		if n then set[n] = true end
	end
	return set
end

local function parseKeywords(): {string}
	local list: {string} = {}
	for token in string.gmatch(string.lower(Config.AdminKeywords), "[^,]+") do
		local trimmed = string.match(token, "^%s*(.-)%s*$")
		if trimmed and trimmed ~= "" then
			table.insert(list, trimmed)
		end
	end
	return list
end

local function isPlayerAdmin(plr: Player): boolean
	if plr == LocalPlayer then return false end

	if Config.DetectUserIds then
		local idSet = parseAdminIdSet()
		if idSet[plr.UserId] then
			return true
		end
	end

	if Config.DetectGroupRank then
		local gid = tonumber(Config.AdminGroupId) or 0
		if gid > 0 then
			local ok, rank = pcall(function()
				return plr:GetRankInGroup(gid)
			end)
			if ok and typeof(rank) == "number" and rank >= Config.AdminMinRank then
				return true
			end
		end
	end

	if Config.DetectKeywords then
		local lowerName = string.lower(plr.Name)
		local lowerDisp = string.lower(plr.DisplayName)
		for _, kw in ipairs(parseKeywords()) do
			if string.find(lowerName, kw, 1, true) or string.find(lowerDisp, kw, 1, true) then
				return true
			end
		end
	end

	return false
end

local function hopToAnotherServer(forceNow: boolean?)
	if hopInProgress and not forceNow then return end
	hopInProgress = true

	if Config.PanicHideUI and Win then
		Win.Visible = false
	end

	notify(tr("MsgAdminDetected"))
	local waitSec = forceNow and 0.1 or math.max(Config.HopDelay, 0)
	if waitSec > 0 then
		task.wait(waitSec)
	end

	notify(tr("MsgHopping"))
	-- TeleportService:Teleport(game.PlaceId, LocalPlayer) requests a new/different server instance
	local ok, err = pcall(function()
		TeleportService:Teleport(game.PlaceId, LocalPlayer)
	end)
	if not ok then
		warn("[Security Hop] Teleport failed:", err)
		hopInProgress = false
	end
end

local function inspectPlayerForSecurity(plr: Player)
	if isPlayerAdmin(plr) and Config.AutoServerHop then
		hopToAnotherServer(false)
	end
end

Players.PlayerAdded:Connect(inspectPlayerForSecurity)
for _, p in ipairs(Players:GetPlayers()) do
	inspectPlayerForSecurity(p)
end

-------------------------------------------------------------------------
-- 5. MOTION BLUR CONTROLLER
-------------------------------------------------------------------------
local MotionBlurEffect: BlurEffect = (Lighting:FindFirstChild("HubMotionBlur") :: BlurEffect?) or Instance.new("BlurEffect")
MotionBlurEffect.Name = "HubMotionBlur"
MotionBlurEffect.Size = 0
MotionBlurEffect.Parent = Lighting

local smoothedBlurSize = 0
local prevCamLook: Vector3? = nil

local function updateMotionBlur(dt: number)
	if not Config.MotionBlur then
		smoothedBlurSize = 0
		MotionBlurEffect.Size = 0
		prevCamLook = Camera.CFrame.LookVector
		return
	end

	local curLook = Camera.CFrame.LookVector
	local angularVel = 0
	if prevCamLook then
		local dot = math.clamp(prevCamLook:Dot(curLook), -1, 1)
		local angleRad = math.acos(dot)
		angularVel = angleRad / math.max(dt, 1e-4)
	end
	prevCamLook = curLook

	local rawSize = math.clamp(angularVel * Config.BlurIntensity * 2.2, 0, Config.BlurMaxSize)
	local alpha = math.clamp(Config.BlurSmooth, 0.05, 1)
	smoothedBlurSize = smoothedBlurSize + (rawSize - smoothedBlurSize) * alpha
	MotionBlurEffect.Size = smoothedBlurSize
end

-------------------------------------------------------------------------
-- 6. TARGETS & PHYSICS HELPERS
-------------------------------------------------------------------------
type TargetEntity = {
	Id: string,
	DisplayName: string,
	Model: Model,
	Humanoid: Humanoid,
	Root: BasePart,
	Head: BasePart?,
	TeamColor: Color3?,
	IsEnemy: boolean,
}

local function collectTargets(): {TargetEntity}
	local list: {TargetEntity} = {}
	local myChar = LocalPlayer.Character

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character then
			local ch = plr.Character
			local hm = ch:FindFirstChildOfClass("Humanoid")
			local rt = ch:FindFirstChild("HumanoidRootPart")
			local hd = ch:FindFirstChild("Head")
			if hm and hm.Health > 0 and rt and rt:IsA("BasePart") then
				local sameTeam = Config.TeamCheck and LocalPlayer.Team and plr.Team and (LocalPlayer.Team == plr.Team)
				table.insert(list, {
					Id = "plr_" .. plr.UserId,
					DisplayName = plr.DisplayName,
					Model = ch,
					Humanoid = hm,
					Root = rt,
					Head = (hd and hd:IsA("BasePart")) and hd or nil,
					TeamColor = (Config.ESPTeamColor and plr.Team) and plr.Team.TeamColor.Color or nil,
					IsEnemy = not sameTeam,
				})
			end
		end
	end

	if Config.TargetDummies then
		for _, obj in ipairs(Workspace:GetChildren()) do
			if obj:IsA("Model") and obj ~= myChar and not Players:GetPlayerFromCharacter(obj) then
				local hm = obj:FindFirstChildOfClass("Humanoid")
				local rt = obj:FindFirstChild("HumanoidRootPart") or obj.PrimaryPart
				local hd = obj:FindFirstChild("Head")
				if hm and hm.Health > 0 and rt and rt:IsA("BasePart") then
					table.insert(list, {
						Id = "npc_" .. obj:GetDebugId(),
						DisplayName = obj.Name,
						Model = obj,
						Humanoid = hm,
						Root = rt,
						Head = (hd and hd:IsA("BasePart")) and hd or nil,
						TeamColor = Color3.fromRGB(255, 185, 55),
						IsEnemy = true,
					})
				end
			end
		end
	end

	return list
end

local cachedCharParts: {[Model]: {BasePart}} = {}
local function getPartsCached(ch: Model): {BasePart}
	local existing = cachedCharParts[ch]
	if existing then return existing end
	local arr: {BasePart} = {}
	for _, d in ipairs(ch:GetDescendants()) do
		if d:IsA("BasePart") then table.insert(arr, d) end
	end
	cachedCharParts[ch] = arr
	ch.DescendantAdded:Connect(function(d)
		if d:IsA("BasePart") then table.insert(arr, d) end
	end)
	return arr
end

local flyBV: BodyVelocity? = nil
local flyBG: BodyGyro? = nil
local freecamCF: CFrame? = nil

local function cleanupFly()
	if flyBV then flyBV:Destroy() flyBV = nil end
	if flyBG then flyBG:Destroy() flyBG = nil end
end

local function ensureFly()
	local ch = LocalPlayer.Character
	local rt = ch and (ch:FindFirstChild("HumanoidRootPart") :: BasePart?)
	if not rt then return end
	if not flyBV or flyBV.Parent ~= rt then
		cleanupFly()
		local bv = Instance.new("BodyVelocity")
		bv.Name = "HubFlyBV"
		bv.MaxForce = Vector3.new(1e6, 1e6, 1e6)
		bv.Velocity = Vector3.zero
		bv.Parent = rt
		flyBV = bv

		local bg = Instance.new("BodyGyro")
		bg.Name = "HubFlyBG"
		bg.MaxTorque = Vector3.new(1e6, 1e6, 1e6)
		bg.P = 9e4
		bg.CFrame = Camera.CFrame
		bg.Parent = rt
		flyBG = bg
	end
end

local function resetPhysics()
	cleanupFly()
	Config.Fly = false
	Config.NoClip = false
	Config.FreezeChar = false
	Config.ZeroGravity = false
	Workspace.Gravity = 196.2
	local ch = LocalPlayer.Character
	if ch then
		for _, p in ipairs(getPartsCached(ch)) do
			p.CanCollide = true
		end
	end
end

local function doDash()
	local ch = LocalPlayer.Character
	local hm = ch and ch:FindFirstChildOfClass("Humanoid")
	local rt = ch and (ch:FindFirstChild("HumanoidRootPart") :: BasePart?)
	if not hm or not rt then return end
	local dir = hm.MoveDirection.Magnitude > 0.05 and hm.MoveDirection.Unit or Camera.CFrame.LookVector
	rt.AssemblyLinearVelocity = Vector3.new(dir.X * Config.DashPower, math.max(rt.AssemblyLinearVelocity.Y, 22), dir.Z * Config.DashPower)
end

local function doTP()
	local ch = LocalPlayer.Character
	local rt = ch and (ch:FindFirstChild("HumanoidRootPart") :: BasePart?)
	if not rt then return end
	local mp = UserInputService:GetMouseLocation()
	local ray = Camera:ViewportPointToRay(mp.X, mp.Y)
	local rp = RaycastParams.new()
	rp.FilterType = Enum.RaycastFilterType.Exclude
	if ch then rp.FilterDescendantsInstances = {ch} end
	local hit = Workspace:Raycast(ray.Origin, ray.Direction * 2000, rp)
	if hit then
		rt.CFrame = CFrame.new(hit.Position + Vector3.new(0, 3.2, 0))
	end
end

-------------------------------------------------------------------------
-- 7. OVERLAYS & MAIN WINDOW (Screenshot Aesthetic + Multi-Tab)
-------------------------------------------------------------------------
local Watermark = Instance.new("TextLabel")
Watermark.BackgroundColor3 = Theme.Background
Watermark.BorderColor3 = Theme.Border1
Watermark.Font = FONT
Watermark.TextSize = 13
Watermark.TextColor3 = Theme.OptionText1
Watermark.TextXAlignment = Enum.TextXAlignment.Left
Watermark.AutomaticSize = Enum.AutomaticSize.XY
Watermark.Position = UDim2.fromScale(Config.WatermarkX / 100, Config.WatermarkY / 100)
Watermark.ZIndex = 20
Watermark.Parent = ScreenGui
stroke(Watermark, Theme.Border, 1)

local KeybindsBox = Instance.new("Frame")
KeybindsBox.BackgroundColor3 = Theme.Background
KeybindsBox.BorderColor3 = Theme.Border1
KeybindsBox.AutomaticSize = Enum.AutomaticSize.Y
KeybindsBox.Size = UDim2.fromOffset(230, 0)
KeybindsBox.Position = UDim2.fromScale(Config.KeybindsX / 100, Config.KeybindsY / 100)
KeybindsBox.ZIndex = 20
KeybindsBox.Parent = ScreenGui
stroke(KeybindsBox, Theme.Border, 1)
pad(KeybindsBox, 6, 6, 4, 5)

local kbLay = Instance.new("UIListLayout")
kbLay.Padding = UDim.new(0, 2)
kbLay.Parent = KeybindsBox

local kbTitle = Instance.new("TextLabel")
kbTitle.Size = UDim2.new(1, 0, 0, 16)
kbTitle.BackgroundTransparency = 1
kbTitle.Font = FONT
kbTitle.TextSize = 12
kbTitle.TextColor3 = Theme.OptionText1
kbTitle.Parent = KeybindsBox

local kbBody = Instance.new("TextLabel")
kbBody.Size = UDim2.new(1, 0, 0, 0)
kbBody.AutomaticSize = Enum.AutomaticSize.Y
kbBody.BackgroundTransparency = 1
kbBody.Font = FONT
kbBody.TextSize = 11
kbBody.TextColor3 = Theme.UnselectedTabText
kbBody.TextXAlignment = Enum.TextXAlignment.Left
kbBody.Parent = KeybindsBox

local StatsLbl = Instance.new("TextLabel")
StatsLbl.BackgroundColor3 = Theme.Background
StatsLbl.BackgroundTransparency = 0.25
StatsLbl.BorderColor3 = Theme.Border1
StatsLbl.Font = FONT
StatsLbl.TextSize = 12
StatsLbl.TextColor3 = Theme.UnselectedTabText
StatsLbl.AutomaticSize = Enum.AutomaticSize.XY
StatsLbl.Position = UDim2.new(1, -185, 0, 10)
StatsLbl.ZIndex = 20
StatsLbl.Parent = ScreenGui
pad(StatsLbl, 6, 6, 3, 3)

local Crosshair = Instance.new("Frame")
Crosshair.AnchorPoint = Vector2.new(0.5, 0.5)
Crosshair.Position = UDim2.fromScale(0.5, 0.5)
Crosshair.Size = UDim2.fromOffset(4, 4)
Crosshair.BackgroundColor3 = Theme.Accent
Crosshair.BorderSizePixel = 1
Crosshair.BorderColor3 = Color3.new(0, 0, 0)
Crosshair.ZIndex = 15
Crosshair.Parent = ScreenGui

local FOVRing = Instance.new("Frame")
FOVRing.Name = "FOVRing"
FOVRing.AnchorPoint = Vector2.new(0.5, 0.5)
FOVRing.Position = UDim2.fromScale(0.5, 0.5)
FOVRing.Size = UDim2.fromOffset(Config.FOVRadius * 2, Config.FOVRadius * 2)
FOVRing.BackgroundTransparency = 1
FOVRing.ZIndex = 14
FOVRing.Parent = ScreenGui

local fovRound = Instance.new("UICorner")
fovRound.CornerRadius = UDim.new(1, 0)
fovRound.Parent = FOVRing

local fovBorder = Instance.new("UIStroke")
fovBorder.Color = Theme.Accent
fovBorder.Thickness = 1.3
fovBorder.Transparency = 0.15
fovBorder.Parent = FOVRing

Win = Instance.new("Frame")
Win.Name = "MainWindow"
Win.Size = UDim2.fromOffset(720, 760)
Win.Position = UDim2.new(0.5, -360, 0.5, -380)
Win.BackgroundColor3 = Theme.Background
Win.BorderColor3 = Theme.Border1
Win.BorderSizePixel = 1
Win.ZIndex = 30
Win.Parent = ScreenGui
stroke(Win, Theme.Border, 2)

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 26)
TopBar.BackgroundColor3 = Theme.Background
TopBar.BorderColor3 = Theme.Border1
TopBar.BorderSizePixel = 1
TopBar.ZIndex = 31
TopBar.Parent = Win

local TopTitle = Instance.new("TextLabel")
TopTitle.Size = UDim2.new(1, -14, 1, 0)
TopTitle.Position = UDim2.fromOffset(8, 0)
TopTitle.BackgroundTransparency = 1
TopTitle.Font = FONT
TopTitle.TextSize = 13
TopTitle.TextColor3 = Theme.OptionText1
TopTitle.TextXAlignment = Enum.TextXAlignment.Left
TopTitle.ZIndex = 32
TopTitle.Parent = TopBar

do
	local drag = false
	local dStart = Vector2.zero
	local wStart = UDim2.new()
	TopBar.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 then
			drag = true
			dStart = inp.Position
			wStart = Win.Position
		end
	end)
	UserInputService.InputChanged:Connect(function(inp)
		if drag and inp.UserInputType == Enum.UserInputType.MouseMovement then
			local delta = inp.Position - dStart
			Win.Position = UDim2.new(wStart.X.Scale, wStart.X.Offset + delta.X, wStart.Y.Scale, wStart.Y.Offset + delta.Y)
		end
	end)
	UserInputService.InputEnded:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 then drag = false end
	end)
end

local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, -16, 0, 26)
TabBar.Position = UDim2.fromOffset(8, 32)
TabBar.BackgroundTransparency = 1
TabBar.ZIndex = 31
TabBar.Parent = Win

local tabLay = Instance.new("UIListLayout")
tabLay.FillDirection = Enum.FillDirection.Horizontal
tabLay.Padding = UDim.new(0, 2)
tabLay.Parent = TabBar

local BodyFrame = Instance.new("Frame")
BodyFrame.Size = UDim2.new(1, -16, 1, -68)
BodyFrame.Position = UDim2.fromOffset(8, 60)
BodyFrame.BackgroundColor3 = Theme.Background
BodyFrame.BorderColor3 = Theme.Border1
BodyFrame.BorderSizePixel = 1
BodyFrame.ZIndex = 31
BodyFrame.Parent = Win
stroke(BodyFrame, Theme.Border, 1)

local Pages: {[string]: Frame} = {}
local TabButtons: {[string]: TextButton} = {}
local TabNameKeys: {[string]: string} = {}
local activeTab = "TabSettings"

local function createTab(id: string, key: string, w: number): Frame
	local b = Instance.new("TextButton")
	b.Size = UDim2.fromOffset(w, 26)
	b.BackgroundColor3 = Theme.UnselectedTabBackground
	b.BorderColor3 = Theme.Border1
	b.BorderSizePixel = 1
	b.Font = FONT
	b.TextSize = 12
	b.TextColor3 = Theme.UnselectedTabText
	b.ZIndex = 32
	b.Parent = TabBar

	local pg = Instance.new("Frame")
	pg.Size = UDim2.new(1, -14, 1, -14)
	pg.Position = UDim2.fromOffset(7, 7)
	pg.BackgroundTransparency = 1
	pg.Visible = false
	pg.ZIndex = 32
	pg.Parent = BodyFrame

	Pages[id] = pg
	TabButtons[id] = b
	TabNameKeys[id] = key

	b.MouseButton1Click:Connect(function()
		activeTab = id
		for k, p in pairs(Pages) do p.Visible = (k == id) end
		for k, btn in pairs(TabButtons) do
			if k == id then
				btn.BackgroundColor3 = Theme.OptionBackground
				btn.TextColor3 = Theme.OptionText1
			else
				btn.BackgroundColor3 = Theme.UnselectedTabBackground
				btn.TextColor3 = Theme.UnselectedTabText
			end
		end
	end)

	return pg
end

-------------------------------------------------------------------------
-- 8. WIDGET BUILDERS
-------------------------------------------------------------------------
local widgetRefreshers: {() -> ()} = {}
local activePopup: Frame? = nil

local function closePopup()
	if activePopup then
		activePopup.Visible = false
		activePopup = nil
	end
end

local seq = 0
local function nextSeq(): number seq += 1 return seq end

local function makeSec(parent: GuiObject, titleKey: string, pos: UDim2, size: UDim2): ScrollingFrame
	local sec = Instance.new("Frame")
	sec.Position = pos
	sec.Size = size
	sec.BackgroundColor3 = Theme.SectionBackground
	sec.BorderColor3 = Theme.Border1
	sec.BorderSizePixel = 1
	sec.ZIndex = 33
	sec.Parent = parent
	stroke(sec, Theme.Border, 1)

	local hdr = Instance.new("TextLabel")
	hdr.BackgroundColor3 = Theme.Background
	hdr.BorderSizePixel = 0
	hdr.Font = FONT
	hdr.TextSize = 12
	hdr.TextColor3 = Theme.OptionText1
	hdr.AutomaticSize = Enum.AutomaticSize.X
	hdr.Size = UDim2.fromOffset(0, 14)
	hdr.Position = UDim2.fromOffset(10, -7)
	hdr.ZIndex = 35
	hdr.Parent = sec

	local sc = Instance.new("ScrollingFrame")
	sc.Size = UDim2.new(1, -12, 1, -14)
	sc.Position = UDim2.fromOffset(6, 10)
	sc.BackgroundTransparency = 1
	sc.BorderSizePixel = 0
	sc.ScrollBarThickness = 3
	sc.ScrollBarImageColor3 = Theme.Accent
	sc.CanvasSize = UDim2.fromOffset(0, 0)
	sc.AutomaticCanvasSize = Enum.AutomaticSize.Y
	sc.ZIndex = 34
	sc.Parent = sec

	local ly = Instance.new("UIListLayout")
	ly.Padding = UDim.new(0, 5)
	ly.SortOrder = Enum.SortOrder.LayoutOrder
	ly.Parent = sc

	table.insert(widgetRefreshers, function()
		hdr.Text = " " .. tr(titleKey) .. " "
	end)

	return sc
end

local function addInput(parent: ScrollingFrame, labelKey: string, cfgKey: string)
	local wrap = Instance.new("Frame")
	wrap.Size = UDim2.new(1, -4, 0, 38)
	wrap.BackgroundTransparency = 1
	wrap.LayoutOrder = nextSeq()
	wrap.ZIndex = 35
	wrap.Parent = parent

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, 0, 0, 14)
	lbl.BackgroundTransparency = 1
	lbl.Font = FONT
	lbl.TextSize = 12
	lbl.TextColor3 = Theme.OptionText3
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 36
	lbl.Parent = wrap

	local tb = Instance.new("TextBox")
	tb.Size = UDim2.new(1, 0, 0, 20)
	tb.Position = UDim2.fromOffset(0, 16)
	tb.BackgroundColor3 = Theme.OptionBackground
	tb.BorderColor3 = Theme.Border1
	tb.BorderSizePixel = 1
	tb.Font = FONT
	tb.TextSize = 12
	tb.TextColor3 = Theme.OptionText1
	tb.TextXAlignment = Enum.TextXAlignment.Left
	tb.ClearTextOnFocus = false
	tb.ZIndex = 36
	tb.Parent = wrap
	pad(tb, 6, 6, 0, 0)

	tb.FocusLost:Connect(function()
		Config[cfgKey] = tb.Text
	end)

	table.insert(widgetRefreshers, function()
		lbl.Text = tr(labelKey)
		tb.Text = tostring(Config[cfgKey] or "")
	end)
end

local function addDropdown(parent: ScrollingFrame, labelKey: string, cfgKey: string, getOpts: () -> {string}, onChange: ((string) -> ())?)
	local wrap = Instance.new("Frame")
	wrap.Size = UDim2.new(1, -4, 0, 38)
	wrap.BackgroundTransparency = 1
	wrap.LayoutOrder = nextSeq()
	wrap.ZIndex = 35
	wrap.Parent = parent

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, 0, 0, 14)
	lbl.BackgroundTransparency = 1
	lbl.Font = FONT
	lbl.TextSize = 12
	lbl.TextColor3 = Theme.OptionText3
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 36
	lbl.Parent = wrap

	local dropBtn = Instance.new("TextButton")
	dropBtn.Size = UDim2.new(1, 0, 0, 20)
	dropBtn.Position = UDim2.fromOffset(0, 16)
	dropBtn.BackgroundColor3 = Theme.OptionBackground
	dropBtn.BorderColor3 = Theme.Border1
	dropBtn.BorderSizePixel = 1
	dropBtn.Font = FONT
	dropBtn.TextSize = 12
	dropBtn.TextColor3 = Theme.OptionText1
	dropBtn.TextXAlignment = Enum.TextXAlignment.Left
	dropBtn.ZIndex = 36
	dropBtn.Parent = wrap
	pad(dropBtn, 6, 18, 0, 0)

	local plus = Instance.new("TextLabel")
	plus.Size = UDim2.fromOffset(14, 20)
	plus.Position = UDim2.new(1, -14, 0, 0)
	plus.BackgroundTransparency = 1
	plus.Font = FONT
	plus.TextSize = 12
	plus.TextColor3 = Theme.UnselectedTabText
	plus.Text = "+"
	plus.ZIndex = 37
	plus.Parent = dropBtn

	local menu = Instance.new("Frame")
	menu.Size = UDim2.fromOffset(220, 0)
	menu.BackgroundColor3 = Theme.Background
	menu.BorderColor3 = Theme.Border3
	menu.BorderSizePixel = 1
	menu.Visible = false
	menu.AutomaticSize = Enum.AutomaticSize.Y
	menu.ZIndex = 130
	menu.Parent = PopupLayer
	stroke(menu, Theme.Border, 1)

	local mLay = Instance.new("UIListLayout")
	mLay.Parent = menu

	dropBtn.MouseButton1Click:Connect(function()
		if activePopup == menu then
			closePopup()
			return
		end
		closePopup()

		for _, ch in ipairs(menu:GetChildren()) do
			if ch:IsA("TextButton") then ch:Destroy() end
		end

		local absPos = dropBtn.AbsolutePosition
		local absSize = dropBtn.AbsoluteSize
		menu.Size = UDim2.fromOffset(absSize.X, 0)
		menu.Position = UDim2.fromOffset(absPos.X, absPos.Y + absSize.Y)

		for _, opt in ipairs(getOpts()) do
			local item = Instance.new("TextButton")
			item.Size = UDim2.new(1, 0, 0, 20)
			item.BackgroundColor3 = Theme.OptionBackground
			item.BorderSizePixel = 0
			item.Font = FONT
			item.TextSize = 12
			item.TextColor3 = Theme.OptionText1
			item.Text = opt
			item.ZIndex = 131
			item.Parent = menu

			item.MouseButton1Click:Connect(function()
				Config[cfgKey] = opt
				dropBtn.Text = opt
				closePopup()
				if onChange then onChange(opt) end
			end)
		end

		menu.Visible = true
		activePopup = menu
	end)

	table.insert(widgetRefreshers, function()
		lbl.Text = tr(labelKey)
		dropBtn.Text = tostring(Config[cfgKey])
	end)
end

local function addButton(parent: ScrollingFrame, key: string, cb: () -> ())
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, -4, 0, 20)
	b.BackgroundColor3 = Theme.OptionBackground
	b.BorderColor3 = Theme.Border1
	b.BorderSizePixel = 1
	b.Font = FONT
	b.TextSize = 12
	b.TextColor3 = Theme.OptionText1
	b.LayoutOrder = nextSeq()
	b.ZIndex = 36
	b.Parent = parent
	b.MouseButton1Click:Connect(cb)

	table.insert(widgetRefreshers, function()
		b.Text = tr(key)
	end)
end

local function addDualButton(parent: ScrollingFrame, k1: string, cb1: () -> (), k2: string, cb2: () -> ())
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, -4, 0, 20)
	row.BackgroundTransparency = 1
	row.LayoutOrder = nextSeq()
	row.ZIndex = 35
	row.Parent = parent

	local b1 = Instance.new("TextButton")
	b1.Size = UDim2.new(0.49, 0, 1, 0)
	b1.BackgroundColor3 = Theme.OptionBackground
	b1.BorderColor3 = Theme.Border1
	b1.BorderSizePixel = 1
	b1.Font = FONT
	b1.TextSize = 12
	b1.TextColor3 = Theme.OptionText1
	b1.ZIndex = 36
	b1.Parent = row
	b1.MouseButton1Click:Connect(cb1)

	local b2 = Instance.new("TextButton")
	b2.Size = UDim2.new(0.49, 0, 1, 0)
	b2.Position = UDim2.fromScale(0.51, 0)
	b2.BackgroundColor3 = Theme.OptionBackground
	b2.BorderColor3 = Theme.Border1
	b2.BorderSizePixel = 1
	b2.Font = FONT
	b2.TextSize = 12
	b2.TextColor3 = Theme.OptionText1
	b2.ZIndex = 36
	b2.Parent = row
	b2.MouseButton1Click:Connect(cb2)

	table.insert(widgetRefreshers, function()
		b1.Text = tr(k1)
		b2.Text = tr(k2)
	end)
end

local function addToggle(parent: ScrollingFrame, labelKey: string, cfgKey: string, cb: ((boolean) -> ())?)
	local row = Instance.new("TextButton")
	row.Size = UDim2.new(1, -4, 0, 18)
	row.BackgroundTransparency = 1
	row.Text = ""
	row.LayoutOrder = nextSeq()
	row.ZIndex = 35
	row.Parent = parent

	local box = Instance.new("Frame")
	box.Size = UDim2.fromOffset(13, 13)
	box.Position = UDim2.fromOffset(0, 2)
	box.BackgroundColor3 = Theme.OptionBackground
	box.BorderColor3 = Theme.Border3
	box.BorderSizePixel = 1
	box.ZIndex = 36
	box.Parent = row

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -20, 1, 0)
	lbl.Position = UDim2.fromOffset(20, 0)
	lbl.BackgroundTransparency = 1
	lbl.Font = FONT
	lbl.TextSize = 12
	lbl.TextColor3 = Theme.OptionText1
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 36
	lbl.Parent = row

	local function refresh()
		local active = Config[cfgKey] == true
		box.BackgroundColor3 = active and Theme.Accent or Theme.OptionBackground
		lbl.TextColor3 = active and Theme.OptionText1 or Theme.UnselectedTabText
		lbl.Text = tr(labelKey)
	end

	row.MouseButton1Click:Connect(function()
		Config[cfgKey] = not (Config[cfgKey] == true)
		refresh()
		if cb then cb(Config[cfgKey]) end
	end)

	table.insert(widgetRefreshers, refresh)
end

local function addSlider(parent: ScrollingFrame, labelKey: string, cfgKey: string, minV: number, maxV: number, step: number, suffix: string?)
	local wrap = Instance.new("Frame")
	wrap.Size = UDim2.new(1, -4, 0, 31)
	wrap.BackgroundTransparency = 1
	wrap.LayoutOrder = nextSeq()
	wrap.ZIndex = 35
	wrap.Parent = parent

	local top = Instance.new("TextLabel")
	top.Size = UDim2.new(1, -34, 0, 14)
	top.BackgroundTransparency = 1
	top.Font = FONT
	top.TextSize = 12
	top.TextColor3 = Theme.UnselectedTabText
	top.TextXAlignment = Enum.TextXAlignment.Left
	top.ZIndex = 36
	top.Parent = wrap

	local pBtn = Instance.new("TextButton")
	pBtn.Size = UDim2.fromOffset(14, 14)
	pBtn.Position = UDim2.new(1, -30, 0, 0)
	pBtn.BackgroundTransparency = 1
	pBtn.Font = FONT
	pBtn.TextSize = 12
	pBtn.TextColor3 = Theme.OptionText1
	pBtn.Text = "+"
	pBtn.ZIndex = 36
	pBtn.Parent = wrap

	local mBtn = Instance.new("TextButton")
	mBtn.Size = UDim2.fromOffset(14, 14)
	mBtn.Position = UDim2.new(1, -14, 0, 0)
	mBtn.BackgroundTransparency = 1
	mBtn.Font = FONT
	mBtn.TextSize = 12
	mBtn.TextColor3 = Theme.OptionText1
	mBtn.Text = "-"
	mBtn.ZIndex = 36
	mBtn.Parent = wrap

	local bar = Instance.new("Frame")
	bar.Size = UDim2.new(1, 0, 0, 11)
	bar.Position = UDim2.fromOffset(0, 17)
	bar.BackgroundColor3 = Theme.OptionBackground
	bar.BorderColor3 = Theme.Border1
	bar.BorderSizePixel = 1
	bar.ZIndex = 36
	bar.Parent = wrap

	local fill = Instance.new("Frame")
	fill.Size = UDim2.fromScale(0.1, 1)
	fill.BackgroundColor3 = Theme.Accent
	fill.BorderSizePixel = 0
	fill.ZIndex = 37
	fill.Parent = bar

	local function snapVal(v: number): number
		local c = math.clamp(v, minV, maxV)
		local s = math.floor((c - minV) / step + 0.5) * step + minV
		return math.clamp(math.floor(s * 100 + 0.5) / 100, minV, maxV)
	end

	local function refresh()
		local val: number = Config[cfgKey]
		local pct = math.clamp((val - minV) / math.max(maxV - minV, 1e-6), 0, 1)
		fill.Size = UDim2.fromScale(pct, 1)
		fill.BackgroundColor3 = Theme.Accent
		top.Text = string.format("%s: %s%s", tr(labelKey), tostring(val), suffix or "")
	end

	local sliding = false
	local function applyPos(x: number)
		local rel = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
		Config[cfgKey] = snapVal(minV + rel * (maxV - minV))
		refresh()
	end

	bar.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 then sliding = true applyPos(inp.Position.X) end
	end)
	UserInputService.InputChanged:Connect(function(inp)
		if sliding and inp.UserInputType == Enum.UserInputType.MouseMovement then applyPos(inp.Position.X) end
	end)
	UserInputService.InputEnded:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 then sliding = false end
	end)

	pBtn.MouseButton1Click:Connect(function() Config[cfgKey] = snapVal(Config[cfgKey] + step) refresh() end)
	mBtn.MouseButton1Click:Connect(function() Config[cfgKey] = snapVal(Config[cfgKey] - step) refresh() end)

	table.insert(widgetRefreshers, refresh)
end

-------------------------------------------------------------------------
-- 9. COLOR PICKER POPUP
-------------------------------------------------------------------------
local Picker = Instance.new("Frame")
Picker.Size = UDim2.fromOffset(224, 244)
Picker.Position = UDim2.new(0.62, 0, 0.51, 0)
Picker.BackgroundColor3 = Theme.Background
Picker.BorderColor3 = Theme.Border1
Picker.BorderSizePixel = 1
Picker.Visible = false
Picker.ZIndex = 140
Picker.Parent = PopupLayer
stroke(Picker, Theme.Border, 1)

local pTitle = Instance.new("TextLabel")
pTitle.Size = UDim2.new(1, -24, 0, 20)
pTitle.Position = UDim2.fromOffset(6, 0)
pTitle.BackgroundTransparency = 1
pTitle.Font = FONT
pTitle.TextSize = 12
pTitle.TextColor3 = Theme.OptionText1
pTitle.TextXAlignment = Enum.TextXAlignment.Left
pTitle.Text = "Accent"
pTitle.ZIndex = 141
pTitle.Parent = Picker

local pClose = Instance.new("TextButton")
pClose.Size = UDim2.fromOffset(20, 20)
pClose.Position = UDim2.new(1, -20, 0, 0)
pClose.BackgroundTransparency = 1
pClose.Font = FONT
pClose.TextSize = 12
pClose.TextColor3 = Theme.UnselectedTabText
pClose.Text = "x"
pClose.ZIndex = 141
pClose.Parent = Picker
pClose.MouseButton1Click:Connect(function() Picker.Visible = false end)

local svBox = Instance.new("ImageLabel")
svBox.Size = UDim2.fromOffset(180, 180)
svBox.Position = UDim2.fromOffset(8, 22)
svBox.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
svBox.BorderColor3 = Theme.Border1
svBox.BorderSizePixel = 1
svBox.ZIndex = 141
svBox.Parent = Picker

local satG = Instance.new("UIGradient")
satG.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.new(1, 1, 1))
satG.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1)})
satG.Parent = svBox

local valMask = Instance.new("Frame")
valMask.Size = UDim2.fromScale(1, 1)
valMask.BackgroundColor3 = Color3.new(0, 0, 0)
valMask.BorderSizePixel = 0
valMask.ZIndex = 142
valMask.Parent = svBox

local valG = Instance.new("UIGradient")
valG.Rotation = 90
valG.Color = ColorSequence.new(Color3.new(0, 0, 0), Color3.new(0, 0, 0))
valG.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0)})
valG.Parent = valMask

local svDot = Instance.new("Frame")
svDot.Size = UDim2.fromOffset(6, 6)
svDot.AnchorPoint = Vector2.new(0.5, 0.5)
svDot.Position = UDim2.fromScale(0.3, 0.5)
svDot.BackgroundColor3 = Color3.new(1, 1, 1)
svDot.BorderColor3 = Color3.new(0, 0, 0)
svDot.BorderSizePixel = 1
svDot.ZIndex = 144
svDot.Parent = svBox

local hueBar = Instance.new("Frame")
hueBar.Size = UDim2.fromOffset(16, 180)
hueBar.Position = UDim2.fromOffset(198, 22)
hueBar.BorderColor3 = Theme.Border1
hueBar.BorderSizePixel = 1
hueBar.ZIndex = 141
hueBar.Parent = Picker

local hueG = Instance.new("UIGradient")
hueG.Rotation = 90
hueG.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
	ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
	ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
	ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
	ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
	ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
	ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0)),
})
hueG.Parent = hueBar

local hV, sV, vV = 0.6, 0.85, 0.7
local onColorPicked: ((Color3) -> ())? = nil

local function pushPickerColor()
	svBox.BackgroundColor3 = Color3.fromHSV(hV, 1, 1)
	svDot.Position = UDim2.fromScale(sV, 1 - vV)
	if onColorPicked then onColorPicked(Color3.fromHSV(hV, sV, vV)) end
end

do
	local dSV, dH = false, false
	local function uSV(pos: Vector2)
		sV = math.clamp((pos.X - svBox.AbsolutePosition.X) / math.max(svBox.AbsoluteSize.X, 1), 0, 1)
		vV = 1 - math.clamp((pos.Y - svBox.AbsolutePosition.Y) / math.max(svBox.AbsoluteSize.Y, 1), 0, 1)
		pushPickerColor()
	end
	local function uH(pos: Vector2)
		hV = math.clamp((pos.Y - hueBar.AbsolutePosition.Y) / math.max(hueBar.AbsoluteSize.Y, 1), 0, 1)
		pushPickerColor()
	end
	svBox.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dSV = true uSV(i.Position) end end)
	hueBar.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dH = true uH(i.Position) end end)
	UserInputService.InputChanged:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseMovement then
			if dSV then uSV(i.Position) end
			if dH then uH(i.Position) end
		end
	end)
	UserInputService.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 then dSV = false dH = false end
	end)
end

for idx, ch in ipairs({"R", "G", "B"}) do
	local b = Instance.new("TextButton")
	b.Size = UDim2.fromOffset(66, 20)
	b.Position = UDim2.fromOffset(8 + (idx - 1) * 71, 210)
	b.BackgroundColor3 = Theme.OptionBackground
	b.BorderColor3 = Theme.Border1
	b.BorderSizePixel = 1
	b.Font = FONT
	b.TextSize = 11
	b.TextColor3 = Theme.OptionText1
	b.Text = ch
	b.ZIndex = 142
	b.Parent = Picker
	b.MouseButton1Click:Connect(function()
		if ch == "R" then hV = 0.0 sV = 0.85 vV = 0.85
		elseif ch == "G" then hV = 0.33 sV = 0.85 vV = 0.80
		elseif ch == "B" then hV = 0.60 sV = 0.85 vV = 0.85 end
		pushPickerColor()
	end)
end

local function addColorRow(parent: ScrollingFrame, label: string, getC: () -> Color3, setC: (Color3) -> ())
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, -4, 0, 17)
	row.BackgroundTransparency = 1
	row.LayoutOrder = nextSeq()
	row.ZIndex = 35
	row.Parent = parent

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -28, 1, 0)
	lbl.BackgroundTransparency = 1
	lbl.Font = FONT
	lbl.TextSize = 12
	lbl.TextColor3 = Theme.OptionText1
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Text = label
	lbl.ZIndex = 36
	lbl.Parent = row

	local sw = Instance.new("TextButton")
	sw.Size = UDim2.fromOffset(20, 13)
	sw.Position = UDim2.new(1, -20, 0, 2)
	sw.BorderColor3 = Theme.Border3
	sw.BorderSizePixel = 1
	sw.Text = ""
	sw.ZIndex = 36
	sw.Parent = row

	local function refresh()
		sw.BackgroundColor3 = getC()
	end

	sw.MouseButton1Click:Connect(function()
		pTitle.Text = label
		local h, s, v = getC():ToHSV()
		hV, sV, vV = h, s, v
		onColorPicked = function(c)
			setC(c)
			refresh()
		end
		svBox.BackgroundColor3 = Color3.fromHSV(hV, 1, 1)
		svDot.Position = UDim2.fromScale(sV, 1 - vV)
		Picker.Visible = true
	end)

	table.insert(widgetRefreshers, refresh)
end

-------------------------------------------------------------------------
-- 10. TABS & SECTIONS (Combat / Visuals / Movement / Security / Settings)
-------------------------------------------------------------------------
local pCombat = createTab("TabCombat", "TabCombat", 118)
local pVisuals = createTab("TabVisuals", "TabVisuals", 142)
local pMove = createTab("TabMove", "TabMove", 136)
local pSecurity = createTab("TabSecurity", "TabSecurity", 132)
local pSettings = createTab("TabSettings", "TabSettings", 146)

local function refreshAll()
	TopTitle.Text = tr("Title")
	Watermark.Text = " " .. tr("Title") .. " "
	kbTitle.Text = tr("Keybinds")
	kbBody.Text = "[RShift] " .. tr("OpenClose") .. "\n[F]      " .. tr("Fly") .. "\n[N]      " .. tr("NoClip") .. "\n[V]      " .. tr("Aimbot") .. "\n[G]      " .. tr("DashBtn") .. "\n[T]      " .. tr("TpBtn")
	for k, b in pairs(TabButtons) do
		b.Text = tr(TabNameKeys[k])
	end
	for _, fn in ipairs(widgetRefreshers) do
		fn()
	end
end

-- [Combat Tab]
local sAim = makeSec(pCombat, "SecAimbot", UDim2.fromScale(0, 0), UDim2.new(0.49, 0, 1, 0))
addToggle(sAim, "Aimbot", "Aimbot")
addToggle(sAim, "ShowFOV", "ShowFOV")
addSlider(sAim, "FOVRadius", "FOVRadius", 30, 480, 5, "px")
addSlider(sAim, "AimSmoothness", "AimSmoothness", 0.05, 1.0, 0.05, "")
addToggle(sAim, "TeamCheck", "TeamCheck")
addToggle(sAim, "VisibilityCheck", "VisibilityCheck")
addToggle(sAim, "Triggerbot", "Triggerbot")
addSlider(sAim, "TriggerDelay", "TriggerDelay", 0.04, 0.6, 0.02, "s")
addDropdown(sAim, "AimKey", "AimKeyMode", function() return {"Always", "RMB", "V"} end)

local sHit = makeSec(pCombat, "SecHitbox", UDim2.fromScale(0.51, 0), UDim2.new(0.49, 0, 1, 0))
addToggle(sHit, "TargetDummies", "TargetDummies")
addToggle(sHit, "HitboxExpander", "HitboxExpander")
addSlider(sHit, "HitboxSize", "HitboxSize", 2, 18, 0.5, "")
addSlider(sHit, "HitboxTransp", "HitboxTransp", 0, 1, 0.05, "")

-- [Visuals Tab]
local sEspA = makeSec(pVisuals, "SecESPMain", UDim2.fromScale(0, 0), UDim2.new(0.49, 0, 0.52, 0))
addToggle(sEspA, "ESPEnabled", "ESPEnabled")
addToggle(sEspA, "ESPBox", "ESPBox")
addToggle(sEspA, "ESPCornerBox", "ESPCornerBox")
addToggle(sEspA, "ESPName", "ESPName")
addToggle(sEspA, "ESPDistance", "ESPDistance")
addToggle(sEspA, "ESPHealthBar", "ESPHealthBar")

local sEspB = makeSec(pVisuals, "SecESPExtras", UDim2.fromScale(0, 0.54), UDim2.new(0.49, 0, 0.46, 0))
addToggle(sEspB, "ESPHeadDot", "ESPHeadDot")
addToggle(sEspB, "ESPSkeleton", "ESPSkeleton")
addToggle(sEspB, "ESPSnaplines", "ESPSnaplines")
addToggle(sEspB, "ESPHighlight", "ESPHighlight")
addToggle(sEspB, "ESPTeamColor", "ESPTeamColor")
addSlider(sEspB, "ESPMaxDist", "ESPMaxDist", 100, 2500, 50, "m")

local sBlur = makeSec(pVisuals, "SecCamBlur", UDim2.fromScale(0.51, 0), UDim2.new(0.49, 0, 0.55, 0))
addToggle(sBlur, "MotionBlur", "MotionBlur")
addSlider(sBlur, "BlurIntensity", "BlurIntensity", 0.2, 4.0, 0.1, "x")
addSlider(sBlur, "BlurMaxSize", "BlurMaxSize", 4, 36, 1, "px")
addSlider(sBlur, "BlurSmooth", "BlurSmooth", 0.05, 1.0, 0.05, "")
addToggle(sBlur, "CustomFOVEnabled", "CustomFOVEnabled")
addSlider(sBlur, "CustomFOV", "CustomFOV", 50, 120, 1, "")
addToggle(sBlur, "ShoulderOffset", "ShoulderOffset")
addSlider(sBlur, "ShoulderX", "ShoulderX", -6, 6, 0.2, "")
addSlider(sBlur, "ShoulderY", "ShoulderY", -3, 4, 0.2, "")

local sWorld = makeSec(pVisuals, "SecWorld", UDim2.fromScale(0.51, 0.57), UDim2.new(0.49, 0, 0.43, 0))
addToggle(sWorld, "Freecam", "Freecam", function(on)
	if on then
		freecamCF = Camera.CFrame
		Camera.CameraType = Enum.CameraType.Scriptable
	else
		freecamCF = nil
		Camera.CameraType = Enum.CameraType.Custom
	end
end)
addSlider(sWorld, "FreecamSpeed", "FreecamSpeed", 15, 220, 5, "")
addToggle(sWorld, "Fullbright", "Fullbright")
addToggle(sWorld, "ClearAtmosphere", "ClearAtmosphere")
addToggle(sWorld, "Crosshair", "Crosshair")
addToggle(sWorld, "StatsOverlay", "StatsOverlay")
addToggle(sWorld, "AccentPulse", "AccentPulse")

-- [Movement Tab]
local sMoveA = makeSec(pMove, "SecMoveMain", UDim2.fromScale(0, 0), UDim2.new(0.49, 0, 1, 0))
addToggle(sMoveA, "Fly", "Fly", function(on) if not on then cleanupFly() end end)
addSlider(sMoveA, "FlySpeed", "FlySpeed", 15, 250, 5, "")
addToggle(sMoveA, "NoClip", "NoClip")
addToggle(sMoveA, "SpeedEnabled", "SpeedEnabled")
addSlider(sMoveA, "WalkSpeed", "WalkSpeed", 16, 180, 2, "")
addToggle(sMoveA, "JumpEnabled", "JumpEnabled")
addSlider(sMoveA, "JumpPower", "JumpPower", 35, 240, 5, "")
addButton(sMoveA, "DashBtn", doDash)
addSlider(sMoveA, "DashPower", "DashPower", 30, 220, 5, "")
addButton(sMoveA, "TpBtn", doTP)

local sMoveB = makeSec(pMove, "SecMoveExtras", UDim2.fromScale(0.51, 0), UDim2.new(0.49, 0, 1, 0))
addToggle(sMoveB, "InfiniteJump", "InfiniteJump")
addToggle(sMoveB, "BunnyHop", "BunnyHop")
addToggle(sMoveB, "AirStrafe", "AirStrafe")
addToggle(sMoveB, "AntiFallClamp", "AntiFallClamp")
addToggle(sMoveB, "ZeroGravity", "ZeroGravity", function(on)
	Workspace.Gravity = on and Config.GravityVal or 196.2
end)
addSlider(sMoveB, "GravityVal", "GravityVal", 0, 196.2, 5, "")
addToggle(sMoveB, "FreezeChar", "FreezeChar")
addButton(sMoveB, "ResetPhysBtn", function() resetPhysics() refreshAll() end)

-- [Security Tab]
local sSecA = makeSec(pSecurity, "SecAdminGuard", UDim2.fromScale(0, 0), UDim2.new(0.49, 0, 1, 0))
addToggle(sSecA, "AutoServerHop", "AutoServerHop")
addSlider(sSecA, "HopDelay", "HopDelay", 0, 5, 0.1, "s")
addToggle(sSecA, "PanicHideUI", "PanicHideUI")
addButton(sSecA, "HopNowBtn", function() hopToAnotherServer(true) end)

local sSecB = makeSec(pSecurity, "SecGuardRules", UDim2.fromScale(0.51, 0), UDim2.new(0.49, 0, 1, 0))
addToggle(sSecB, "DetectUserIds", "DetectUserIds")
addInput(sSecB, "AdminUserIds", "AdminUserIds")
addToggle(sSecB, "DetectGroupRank", "DetectGroupRank")
addInput(sSecB, "AdminGroupId", "AdminGroupId")
addSlider(sSecB, "AdminMinRank", "AdminMinRank", 1, 255, 1, "")
addToggle(sSecB, "DetectKeywords", "DetectKeywords")
addInput(sSecB, "AdminKeywords", "AdminKeywords")

-- [Settings Tab]
local sCfg = makeSec(pSettings, "SecConfig", UDim2.fromScale(0, 0), UDim2.new(0.49, 0, 0.31, 0))
addInput(sCfg, "ConfigName", "ConfigName")
addDropdown(sCfg, "ConfigDrop", "SelectedConfig", function()
	local arr = {}
	for k in pairs(SavedConfigs) do table.insert(arr, k) end
	table.sort(arr)
	return arr
end, function(pick)
	Config.ConfigName = pick
end)

addDualButton(sCfg, "Load", function()
	local sn = SavedConfigs[Config.SelectedConfig]
	if sn then
		applyCfg(sn)
		refreshAll()
		notify(tr("MsgLoaded") .. Config.SelectedConfig)
	end
end, "Save", function()
	local nm = Config.ConfigName ~= "" and Config.ConfigName or Config.SelectedConfig
	if nm == "" or nm == "none" then nm = "config_1" end
	SavedConfigs[nm] = cloneCfg()
	Config.SelectedConfig = nm
	Config.ConfigName = nm
	notify(tr("MsgSaved") .. nm)
end)

addDualButton(sCfg, "Create", function()
	local n = 1
	while SavedConfigs["preset_" .. n] do n += 1 end
	local nm = "preset_" .. n
	SavedConfigs[nm] = cloneCfg()
	Config.SelectedConfig = nm
	Config.ConfigName = nm
end, "Delete", function()
	if SavedConfigs[Config.SelectedConfig] then
		SavedConfigs[Config.SelectedConfig] = nil
		Config.SelectedConfig = "none"
	end
end)

local sMain = makeSec(pSettings, "SecMainUI", UDim2.fromScale(0, 0.325), UDim2.new(0.49, 0, 0.675, 0))
addButton(sMain, "OpenClose", function()
	closePopup()
	Config.MenuOpen = not Config.MenuOpen
	Win.Visible = Config.MenuOpen
end)
addButton(sMain, "JoinDiscord", function() notify("discord.gg/showcase-hub") end)
addButton(sMain, "RejoinServer", function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer) end)
addButton(sMain, "RejoinGame", function() TeleportService:Teleport(game.PlaceId, LocalPlayer) end)
addButton(sMain, "CopyJoinScript", function() notify(tr("MsgCopied")) end)
addButton(sMain, "RespawnBtn", function()
	local hm = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if hm then hm.Health = 0 end
end)
addButton(sMain, "Unload", function()
	closePopup()
	resetPhysics()
	MotionBlurEffect.Size = 0
	Camera.CameraType = Enum.CameraType.Custom
	ScreenGui:Destroy()
end)

addToggle(sMain, "Watermark", "Watermark")
addSlider(sMain, "CustomX", "WatermarkX", 0, 90, 1, "%")
addSlider(sMain, "CustomY", "WatermarkY", 0, 95, 1, "%")
addToggle(sMain, "Keybinds", "KeybindsOverlay")
addSlider(sMain, "PosX", "KeybindsX", 0, 90, 0.5, "")
addSlider(sMain, "PosY", "KeybindsY", 0, 90, 1, "")

local sThm = makeSec(pSettings, "SecTheme", UDim2.fromScale(0.51, 0), UDim2.new(0.49, 0, 1, 0))
addDropdown(sThm, "Language", "Language", function()
	return {"English", "한국어"}
end, function()
	refreshAll()
	notify(tr("MsgLangChanged"))
end)
addToggle(sThm, "LowPerfMode", "LowPerfMode")
addToggle(sThm, "AutoSave", "AutoSave")
addDropdown(sThm, "Presets", "SelectedPreset", function()
	local arr = {}
	for k in pairs(Presets) do table.insert(arr, k) end
	table.sort(arr)
	return arr
end, function(pName)
	local pr = Presets[pName]
	if pr then
		Theme.Background = pr.Background
		Theme.SectionBackground = pr.SectionBackground
		Theme.OptionBackground = pr.OptionBackground
		Theme.OptionText1 = pr.OptionText1
		Theme.Accent = pr.Accent
		Win.BackgroundColor3 = Theme.Background
		BodyFrame.BackgroundColor3 = Theme.Background
		TopBar.BackgroundColor3 = Theme.Background
		fovBorder.Color = Theme.Accent
		Crosshair.BackgroundColor3 = Theme.Accent
		refreshAll()
	end
end)

addColorRow(sThm, "Option Background", function() return Theme.OptionBackground end, function(c) Theme.OptionBackground = c end)
addColorRow(sThm, "Border 3", function() return Theme.Border3 end, function(c) Theme.Border3 = c end)
addColorRow(sThm, "Border 1", function() return Theme.Border1 end, function(c) Theme.Border1 = c end)
addColorRow(sThm, "Section Background", function() return Theme.SectionBackground end, function(c) Theme.SectionBackground = c end)
addColorRow(sThm, "Border", function() return Theme.Border end, function(c) Theme.Border = c end)
addColorRow(sThm, "Option Text 1", function() return Theme.OptionText1 end, function(c) Theme.OptionText1 = c end)
addColorRow(sThm, "Unselected Tab Text", function() return Theme.UnselectedTabText end, function(c) Theme.UnselectedTabText = c end)
addColorRow(sThm, "Option Text 3", function() return Theme.OptionText3 end, function(c) Theme.OptionText3 = c end)
addColorRow(sThm, "Background", function() return Theme.Background end, function(c)
	Theme.Background = c
	Win.BackgroundColor3 = c
	BodyFrame.BackgroundColor3 = c
	TopBar.BackgroundColor3 = c
end)
addColorRow(sThm, "Unselected Tab Background", function() return Theme.UnselectedTabBackground end, function(c) Theme.UnselectedTabBackground = c end)
addColorRow(sThm, "Accent", function() return Theme.Accent end, function(c)
	Theme.Accent = c
	fovBorder.Color = c
	Crosshair.BackgroundColor3 = c
	refreshAll()
end)

for k, p in pairs(Pages) do p.Visible = (k == activeTab) end
for k, b in pairs(TabButtons) do
	if k == activeTab then
		b.BackgroundColor3 = Theme.OptionBackground
		b.TextColor3 = Theme.OptionText1
	end
end
refreshAll()

-------------------------------------------------------------------------
-- 11. ESP & AIMBOT LOOP
-------------------------------------------------------------------------
local espLayer = Instance.new("Frame")
espLayer.Name = "ESPLayer"
espLayer.Size = UDim2.fromScale(1, 1)
espLayer.BackgroundTransparency = 1
espLayer.ZIndex = 10
espLayer.Parent = ScreenGui

type ESPVisuals = {
	Box: Frame,
	BoxStroke: UIStroke,
	CornerTL_H: Frame,
	CornerTL_V: Frame,
	CornerBR_H: Frame,
	CornerBR_V: Frame,
	NameLbl: TextLabel,
	DistLbl: TextLabel,
	HpBack: Frame,
	HpFill: Frame,
	HeadDot: Frame,
	SkeletonDot: Frame,
	SnapLine: Frame,
	Highlight: Highlight?,
}

local visualsMap: {[string]: ESPVisuals} = {}

local function ensureVisuals(id: string): ESPVisuals
	if visualsMap[id] then return visualsMap[id] end

	local box = Instance.new("Frame")
	box.BackgroundTransparency = 1
	box.Visible = false
	box.ZIndex = 11
	box.Parent = espLayer
	local bs = Instance.new("UIStroke")
	bs.Thickness = 1.3
	bs.Parent = box

	local function makeBar(z: number): Frame
		local f = Instance.new("Frame")
		f.BorderSizePixel = 0
		f.Visible = false
		f.ZIndex = z
		f.Parent = espLayer
		return f
	end

	local tlH = makeBar(12)
	local tlV = makeBar(12)
	local brH = makeBar(12)
	local brV = makeBar(12)

	local nm = Instance.new("TextLabel")
	nm.BackgroundTransparency = 1
	nm.Font = FONT
	nm.TextSize = 12
	nm.TextStrokeTransparency = 0.25
	nm.Visible = false
	nm.ZIndex = 12
	nm.Parent = espLayer

	local ds = Instance.new("TextLabel")
	ds.BackgroundTransparency = 1
	ds.Font = FONT
	ds.TextSize = 11
	ds.TextColor3 = Theme.UnselectedTabText
	ds.TextStrokeTransparency = 0.35
	ds.Visible = false
	ds.ZIndex = 12
	ds.Parent = espLayer

	local hpB = Instance.new("Frame")
	hpB.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
	hpB.BorderSizePixel = 1
	hpB.BorderColor3 = Color3.new(0, 0, 0)
	hpB.Visible = false
	hpB.ZIndex = 11
	hpB.Parent = espLayer

	local hpF = Instance.new("Frame")
	hpF.Size = UDim2.fromScale(1, 1)
	hpF.BorderSizePixel = 0
	hpF.ZIndex = 12
	hpF.Parent = hpB

	local hd = Instance.new("Frame")
	hd.AnchorPoint = Vector2.new(0.5, 0.5)
	hd.Size = UDim2.fromOffset(6, 6)
	hd.BorderSizePixel = 0
	hd.Visible = false
	hd.ZIndex = 12
	hd.Parent = espLayer
	local hc = Instance.new("UICorner")
	hc.CornerRadius = UDim.new(1, 0)
	hc.Parent = hd

	local skDot = Instance.new("Frame")
	skDot.AnchorPoint = Vector2.new(0.5, 0.5)
	skDot.Size = UDim2.fromOffset(5, 5)
	skDot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	skDot.BorderSizePixel = 0
	skDot.Visible = false
	skDot.ZIndex = 12
	skDot.Parent = espLayer
	local sc = Instance.new("UICorner")
	sc.CornerRadius = UDim.new(1, 0)
	sc.Parent = skDot

	local snap = Instance.new("Frame")
	snap.AnchorPoint = Vector2.new(0.5, 0.5)
	snap.BorderSizePixel = 0
	snap.Visible = false
	snap.ZIndex = 10
	snap.Parent = espLayer

	local rec: ESPVisuals = {
		Box = box,
		BoxStroke = bs,
		CornerTL_H = tlH,
		CornerTL_V = tlV,
		CornerBR_H = brH,
		CornerBR_V = brV,
		NameLbl = nm,
		DistLbl = ds,
		HpBack = hpB,
		HpFill = hpF,
		HeadDot = hd,
		SkeletonDot = skDot,
		SnapLine = snap,
		Highlight = nil,
	}
	visualsMap[id] = rec
	return rec
end

local function hideVisuals(v: ESPVisuals)
	v.Box.Visible = false
	v.CornerTL_H.Visible = false
	v.CornerTL_V.Visible = false
	v.CornerBR_H.Visible = false
	v.CornerBR_V.Visible = false
	v.NameLbl.Visible = false
	v.DistLbl.Visible = false
	v.HpBack.Visible = false
	v.HeadDot.Visible = false
	v.SkeletonDot.Visible = false
	v.SnapLine.Visible = false
	if v.Highlight then v.Highlight.Enabled = false end
end

local function aimKeyReady(): boolean
	if Config.AimKeyMode == "Always" then return true end
	if Config.AimKeyMode == "RMB" then return UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) end
	if Config.AimKeyMode == "V" then return UserInputService:IsKeyDown(Enum.KeyCode.V) end
	return true
end

local visMemo: {[string]: {ok: boolean, ts: number}} = {}

local function isHeadVisible(ent: TargetEntity, headPart: BasePart): boolean
	if not Config.VisibilityCheck then return true end
	local now = os.clock()
	local cached = visMemo[ent.Id]
	local dtLimit = Config.LowPerfMode and 0.08 or 0.03
	if cached and (now - cached.ts) < dtLimit then
		return cached.ok
	end
	local rp = RaycastParams.new()
	rp.FilterType = Enum.RaycastFilterType.Exclude
	if LocalPlayer.Character then rp.FilterDescendantsInstances = {LocalPlayer.Character} end
	local res = Workspace:Raycast(Camera.CFrame.Position, headPart.Position - Camera.CFrame.Position, rp)
	local ok = (not res) or res.Instance:IsDescendantOf(ent.Model)
	visMemo[ent.Id] = {ok = ok, ts = now}
	return ok
end

local function pickHeadInsideFOV(targets: {TargetEntity}): (BasePart?, Vector2?)
	local center = Vector2.new(Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y * 0.5)
	local bestHead: BasePart? = nil
	local bestPt: Vector2? = nil
	local closestDist = Config.FOVRadius

	for _, ent in ipairs(targets) do
		if ent.IsEnemy and ent.Head then
			local vp, onScreen = Camera:WorldToViewportPoint(ent.Head.Position)
			if onScreen and vp.Z > 0 then
				local pt = Vector2.new(vp.X, vp.Y)
				local distFromCenter = (pt - center).Magnitude
				if distFromCenter <= closestDist and isHeadVisible(ent, ent.Head) then
					closestDist = distFromCenter
					bestHead = ent.Head
					bestPt = pt
				end
			end
		end
	end

	return bestHead, bestPt
end

UserInputService.InputBegan:Connect(function(inp, gp)
	if inp.KeyCode == Config.ToggleKeyMain or inp.KeyCode == Config.ToggleKeyAlt then
		closePopup()
		Config.MenuOpen = not Config.MenuOpen
		Win.Visible = Config.MenuOpen
		if not Config.MenuOpen then Picker.Visible = false end
		return
	end
	if gp then return end

	if inp.KeyCode == Enum.KeyCode.F then
		Config.Fly = not Config.Fly
		if not Config.Fly then cleanupFly() end
		refreshAll()
	elseif inp.KeyCode == Enum.KeyCode.N then
		Config.NoClip = not Config.NoClip
		refreshAll()
	elseif inp.KeyCode == Enum.KeyCode.V then
		Config.Aimbot = not Config.Aimbot
		refreshAll()
	elseif inp.KeyCode == Enum.KeyCode.G then
		doDash()
	elseif inp.KeyCode == Enum.KeyCode.T then
		doTP()
	elseif inp.KeyCode == Enum.KeyCode.Space and Config.InfiniteJump then
		local hm = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
		if hm then hm:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
end)

local lastClickTime = 0
local espClock = 0

RunService.RenderStepped:Connect(function(dt: number)
	updateMotionBlur(dt)

	if Config.AccentPulse then
		Theme.Accent = Color3.fromHSV((os.clock() * 0.12) % 1, 0.85, 0.78)
		fovBorder.Color = Theme.Accent
		Crosshair.BackgroundColor3 = Theme.Accent
	end

	Watermark.Visible = Config.Watermark
	Watermark.Position = UDim2.fromScale(Config.WatermarkX / 100, Config.WatermarkY / 100)

	KeybindsBox.Visible = Config.KeybindsOverlay
	KeybindsBox.Position = UDim2.fromScale(Config.KeybindsX / 100, Config.KeybindsY / 100)

	FOVRing.Visible = Config.ShowFOV
	FOVRing.Size = UDim2.fromOffset(Config.FOVRadius * 2, Config.FOVRadius * 2)
	Crosshair.Visible = Config.Crosshair

	StatsLbl.Visible = Config.StatsOverlay
	if Config.StatsOverlay then
		local fps = math.floor(1 / math.max(dt, 1e-4) + 0.5)
		local ping = math.floor(LocalPlayer:GetNetworkPing() * 2000 + 0.5)
		StatsLbl.Text = string.format("FPS: %d | PING: %dms", fps, ping)
	end

	if Config.Fullbright then
		Lighting.Brightness = 2.2
		Lighting.GlobalShadows = false
		Lighting.Ambient = Color3.fromRGB(190, 190, 190)
	end
	if Config.ClearAtmosphere then
		Lighting.FogEnd = 1e6
	end

	local myChar = LocalPlayer.Character
	local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
	local myRoot = myChar and (myChar:FindFirstChild("HumanoidRootPart") :: BasePart?)

	if myHum then
		if Config.SpeedEnabled then myHum.WalkSpeed = Config.WalkSpeed end
		if Config.JumpEnabled then myHum.UseJumpPower = true myHum.JumpPower = Config.JumpPower end
		if Config.BunnyHop and myHum.FloorMaterial ~= Enum.Material.Air and myHum.MoveDirection.Magnitude > 0.05 then
			myHum:ChangeState(Enum.HumanoidStateType.Jumping)
		end
		if Config.AirStrafe and myHum.FloorMaterial == Enum.Material.Air and myRoot and myHum.MoveDirection.Magnitude > 0.05 then
			local hz = Vector3.new(myRoot.AssemblyLinearVelocity.X, 0, myRoot.AssemblyLinearVelocity.Z)
			local spd = math.max(hz.Magnitude, myHum.WalkSpeed)
			local dir = myHum.MoveDirection.Unit * spd
			myRoot.AssemblyLinearVelocity = Vector3.new(dir.X, myRoot.AssemblyLinearVelocity.Y, dir.Z)
		end
		myHum.CameraOffset = Config.ShoulderOffset and Vector3.new(Config.ShoulderX, Config.ShoulderY, 0) or Vector3.zero
	end

	if Config.CustomFOVEnabled then Camera.FieldOfView = Config.CustomFOV end

	if myRoot then
		if Config.FreezeChar then myRoot.Anchored = true elseif myRoot.Anchored then myRoot.Anchored = false end
		if Config.AntiFallClamp and myRoot.AssemblyLinearVelocity.Y < -65 then
			myRoot.AssemblyLinearVelocity = Vector3.new(myRoot.AssemblyLinearVelocity.X, -65, myRoot.AssemblyLinearVelocity.Z)
		end
		if Config.NoClip and myChar then
			for _, p in ipairs(getPartsCached(myChar)) do
				p.CanCollide = false
			end
		end
		if Config.Fly then
			ensureFly()
			local mv = Vector3.zero
			if UserInputService:IsKeyDown(Enum.KeyCode.W) then mv += Camera.CFrame.LookVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.S) then mv -= Camera.CFrame.LookVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.D) then mv += Camera.CFrame.RightVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.A) then mv -= Camera.CFrame.RightVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.Space) or UserInputService:IsKeyDown(Enum.KeyCode.E) then mv += Vector3.new(0, 1, 0) end
			if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.Q) then mv -= Vector3.new(0, 1, 0) end
			if flyBV then flyBV.Velocity = mv.Magnitude > 0 and (mv.Unit * Config.FlySpeed) or Vector3.zero end
			if flyBG then flyBG.CFrame = Camera.CFrame end
		end
	end

	if Config.Freecam and freecamCF then
		local md = UserInputService:GetMouseDelta()
		local _, curY, _ = freecamCF:ToEulerAnglesYXZ()
		local rot = CFrame.fromOrientation(0, curY - md.X * 0.003, 0) * CFrame.fromOrientation(-md.Y * 0.003, 0, 0)
		local dir = Vector3.zero
		if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += rot.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= rot.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += rot.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= rot.RightVector end
		freecamCF = CFrame.new(freecamCF.Position + (dir.Magnitude > 0 and dir.Unit * Config.FreecamSpeed * dt or Vector3.zero)) * rot
		Camera.CFrame = freecamCF
	end

	local targets = collectTargets()
	local lockedHead, lockedPt = pickHeadInsideFOV(targets)

	if Config.Aimbot and aimKeyReady() and lockedHead then
		local desired = CFrame.lookAt(Camera.CFrame.Position, lockedHead.Position)
		Camera.CFrame = Camera.CFrame:Lerp(desired, math.clamp(Config.AimSmoothness, 0.05, 1))

		if Config.Triggerbot and lockedPt then
			local ctr = Vector2.new(Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y * 0.5)
			if (lockedPt - ctr).Magnitude <= 16 then
				Crosshair.Size = UDim2.fromOffset(8, 8)
				local now = os.clock()
				if (now - lastClickTime) > Config.TriggerDelay and not Config.MenuOpen then
					lastClickTime = now
					pcall(function()
						VirtualInputManager:SendMouseButtonEvent(ctr.X, ctr.Y, 0, true, game, 0)
						VirtualInputManager:SendMouseButtonEvent(ctr.X, ctr.Y, 0, false, game, 0)
					end)
				end
			else
				Crosshair.Size = UDim2.fromOffset(4, 4)
			end
		end
	else
		Crosshair.Size = UDim2.fromOffset(4, 4)
	end

	local espInterval = Config.LowPerfMode and 0.033 or 0
	espClock += dt
	if espClock < espInterval then return end
	espClock = 0

	local activeIds: {[string]: boolean} = {}
	local origin = myRoot and myRoot.Position or Camera.CFrame.Position
	local screenBotCenter = Vector2.new(Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y)

	for _, ent in ipairs(targets) do
		activeIds[ent.Id] = true
		local v = ensureVisuals(ent.Id)
		local dist = (ent.Root.Position - origin).Magnitude
		local vp, onScreen = Camera:WorldToViewportPoint(ent.Root.Position)

		if Config.ESPEnabled and dist <= Config.ESPMaxDist and onScreen and vp.Z > 0 then
			local topP = Camera:WorldToViewportPoint(ent.Root.Position + Vector3.new(0, 3.2, 0))
			local botP = Camera:WorldToViewportPoint(ent.Root.Position - Vector3.new(0, 3.6, 0))
			local h = math.max(math.abs(botP.Y - topP.Y), 12)
			local w = h * 0.58
			local leftX = vp.X - w * 0.5
			local topY = math.min(topP.Y, botP.Y)

			local col = (Config.ESPTeamColor and ent.TeamColor) and ent.TeamColor or Theme.Accent
			if ent.Head == lockedHead then col = Theme.Risk end

			v.Box.Visible = Config.ESPBox
			v.Box.Position = UDim2.fromOffset(leftX, topY)
			v.Box.Size = UDim2.fromOffset(w, h)
			v.BoxStroke.Color = col

			local cLen = math.clamp(w * 0.28, 5, 16)
			v.CornerTL_H.Visible = Config.ESPCornerBox
			v.CornerTL_H.Position = UDim2.fromOffset(leftX, topY)
			v.CornerTL_H.Size = UDim2.fromOffset(cLen, 2)
			v.CornerTL_H.BackgroundColor3 = col

			v.CornerTL_V.Visible = Config.ESPCornerBox
			v.CornerTL_V.Position = UDim2.fromOffset(leftX, topY)
			v.CornerTL_V.Size = UDim2.fromOffset(2, cLen)
			v.CornerTL_V.BackgroundColor3 = col

			v.CornerBR_H.Visible = Config.ESPCornerBox
			v.CornerBR_H.Position = UDim2.fromOffset(leftX + w - cLen, topY + h - 2)
			v.CornerBR_H.Size = UDim2.fromOffset(cLen, 2)
			v.CornerBR_H.BackgroundColor3 = col

			v.CornerBR_V.Visible = Config.ESPCornerBox
			v.CornerBR_V.Position = UDim2.fromOffset(leftX + w - 2, topY + h - cLen)
			v.CornerBR_V.Size = UDim2.fromOffset(2, cLen)
			v.CornerBR_V.BackgroundColor3 = col

			v.NameLbl.Visible = Config.ESPName
			v.NameLbl.Text = ent.DisplayName
			v.NameLbl.TextColor3 = col
			v.NameLbl.Size = UDim2.fromOffset(w + 46, 14)
			v.NameLbl.Position = UDim2.fromOffset(vp.X - (w + 46) * 0.5, topY - 15)

			v.DistLbl.Visible = Config.ESPDistance
			v.DistLbl.Text = string.format("[%dm]", math.floor(dist + 0.5))
			v.DistLbl.Size = UDim2.fromOffset(w + 24, 13)
			v.DistLbl.Position = UDim2.fromOffset(vp.X - (w + 24) * 0.5, topY + h + 1)

			v.HpBack.Visible = Config.ESPHealthBar
			v.HpBack.Size = UDim2.fromOffset(4, h)
			v.HpBack.Position = UDim2.fromOffset(leftX - 7, topY)
			local hpPct = math.clamp(ent.Humanoid.Health / math.max(ent.Humanoid.MaxHealth, 1), 0, 1)
			v.HpFill.Size = UDim2.fromScale(1, hpPct)
			v.HpFill.Position = UDim2.fromScale(0, 1 - hpPct)
			v.HpFill.BackgroundColor3 = Color3.fromRGB(255 * (1 - hpPct), 220 * hpPct, 80)

			if ent.Head and Config.ESPHeadDot then
				local hvp, hon = Camera:WorldToViewportPoint(ent.Head.Position)
				v.HeadDot.Visible = hon and hvp.Z > 0
				v.HeadDot.Position = UDim2.fromOffset(hvp.X, hvp.Y)
				v.HeadDot.BackgroundColor3 = col
			else
				v.HeadDot.Visible = false
			end

			v.SkeletonDot.Visible = Config.ESPSkeleton
			v.SkeletonDot.Position = UDim2.fromOffset(vp.X, vp.Y)
			v.SkeletonDot.BackgroundColor3 = col

			if Config.ESPSnaplines then
				local endPt = Vector2.new(vp.X, topY + h)
				local delta = endPt - screenBotCenter
				local len = delta.Magnitude
				local ang = math.deg(math.atan2(delta.Y, delta.X))
				v.SnapLine.Visible = true
				v.SnapLine.Size = UDim2.fromOffset(len, 1.5)
				v.SnapLine.Position = UDim2.fromOffset((screenBotCenter.X + endPt.X) * 0.5, (screenBotCenter.Y + endPt.Y) * 0.5)
				v.SnapLine.Rotation = ang
				v.SnapLine.BackgroundColor3 = col
			else
				v.SnapLine.Visible = false
			end

			if Config.ESPHighlight and not Config.LowPerfMode then
				if not v.Highlight then
					local hl = Instance.new("Highlight")
					hl.FillTransparency = 0.78
					hl.Parent = ScreenGui
					v.Highlight = hl
				end
				v.Highlight.Adornee = ent.Model
				v.Highlight.OutlineColor = col
				v.Highlight.Enabled = true
			elseif v.Highlight then
				v.Highlight.Enabled = false
			end

			if Config.HitboxExpander then
				ent.Root.Size = Vector3.new(Config.HitboxSize, Config.HitboxSize, Config.HitboxSize)
				ent.Root.Transparency = Config.HitboxTransp
			end
		else
			hideVisuals(v)
		end
	end

	for id, v in pairs(visualsMap) do
		if not activeIds[id] then
			hideVisuals(v)
		end
	end
end)
