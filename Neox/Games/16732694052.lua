local function geniter(f, s, c)
	if type(f) ~= "function" then
		local mt = getmetatable(f)

		if type(mt) == "table" and mt.__iter then
			f, s, c = mt.__iter(f)
		elseif type(f) == "table" then
			f, s, c = next, f, nil
		end
	end

	return function()
		local r = table.pack(f(s, c))

		if r[1] == nil then
			return false
		end

		c = r[1]

		return true, table.unpack(r, 1, r.n)
	end
end

if not game:IsLoaded() then
	game.Loaded:Wait()
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local CollectionService = game:GetService("CollectionService")
local LocalPlayer = Players.LocalPlayer
local v15

do
	local function v16()
		local ok, result = pcall(function()
			return game:GetService("VirtualInputManager")
		end)
		local v19 = ok and result or nil

		return v19
	end

	v15 = v16()
end

local function v20()
	local ok, result = pcall(function()
		return getgenv()
	end)
	local _G_ = ok and type(result) == "table" and result or _G

	return _G_
end

local v24 = v20()

if type(v24.NEOX_FISCH_Unload) == "function" then
	pcall(v24.NEOX_FISCH_Unload)
end

local function v25()
	local t1 = {
		"https://github.com/hassanxzayn-lua/Nucleus-UI/releases/latest/download/NucleusUI.lua",
		"https://github.com/hassanxzayn-lua/Nucleus-UI/releases/download/v4.14.1/NucleusUI.lua"
	}

	for i = 1, 4 do
		local ok, result = pcall(game.HttpGet, game, t1[(i - 1) % #t1 + 1])

		if ok and type(result) == "string" then
			if #result > 1000 then
				local chunk = loadstring(result)

				if chunk then
					local ok2, result2 = pcall(chunk)

					if ok2 and type(result2) == "table" and result2.CreateWindow then
						return result2
					end
				end
			end
		end

		task.wait(1)
	end

	return nil
end

local v33 = v25()

if not v33 then
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = "NEOX HUB",
			Text = "Could not download the UI. Check your internet and run the script again.",
			Duration = 10
		})
	end)

	return
end

local t2 = {
	alive = true,
	tried = {},
	startClock = os.clock(),
	coinsStart = nil,
	casts = 0,
	shakes = 0,
	reels = 0,
	caught = 0,
	sells = 0,
	favourites = 0,
	totems = 0,
	chests = 0,
	released = 0,
	streak = 0,
	lostOnPurpose = 0,
	crabs = 0,
	items = 0,
	modeSwaps = 0,
	minigames = 0,
	rarity = {},
	best = nil,
	lastCatch = nil,
	fxHidden = setmetatable({}, {
		__mode = "k"
	}),
	history = {}
}
local t3 = {
	autoFish = false,
	autoShake = false,
	autoReel = false,
	method = nil,
	instantCast = false,
	instantReel = false,
	shakeGap = 0.15,
	perfectCast = false,
	catchAlerts = false,
	imperfect = 0,
	safeMode = false,
	streakBreaker = false,
	hardStreak = false,
	fishPos = nil,
	reelMethod = nil,
	reelStyle = nil,
	noFail = false,
	barBoost = 0,
	progBoost = 0,
	reelSpeed = 1,
	stallOn = false,
	roamDist = 2000,
	autoRodGames = false,
	autoModes = false,
	modePicks = {},
	modeMins = 10,
	autoCrab = false,
	autoEnchant = false,
	enchantTargets = {},
	enchantRelic = nil,
	enchantSundial = false,
	enchantBuy = false,
	autoKeeper = false,
	keeperMin = 50,
	keeperRelic = nil,
	merlinAmount = 5,
	merlinKeep = 0,
	merlinBack = false,
	autoMerlinLuck = false,
	merlinLuckMins = 15,
	appraiseNpc = false,
	autoSpawns = false,
	autoFreeItems = false,
	autoGifts = false,
	autoChallenges = false,
	autoGroup = false,
	autoPilgrim = false,
	autoPlaceCages = false,
	cagePick = nil,
	cageMax = 10,
	blockDamage = false,
	blockDrown = false,
	stayActive = false,
	staffAlert = false,
	staffLeave = false,
	clickTp = false,
	autoQuestItems = false,
	declineTrades = false,
	instantPrompts = false,
	longPrompts = false,
	timeLook = nil,
	streamer = false,
	skipCutscenes = false,
	skipNames = "",
	skipRarities = {},
	skipOn = false,
	skipBloop = false,
	hopUntil = false,
	hopEvents = {},
	hopWeathers = {},
	hopLuck = false,
	hopWait = 10,
	autoRepClaim = false,
	autoRepAccept = false,
	autoTalk = false,
	talkNpc = nil,
	talkWords = "",
	talkMins = 10,
	autoFruitcake = false,
	fruitcakeBuy = false,
	autoBookworm = false,
	autoShells = false,
	shellPicks = {},
	shellMins = 30,
	autoCollectShells = false,
	autoOfferShells = false,
	shellFishing = false,
	shellSpot = nil,
	autoFireflies = false,
	fireflyBack = false,
	autoStarfall = false,
	starfallMins = 10,
	autoHusky = false,
	autoMaps = false,
	autoPresents = false,
	autoStory = false,
	ornamentEsp = false,
	autoItemQuest = false,
	autoQuest = false,
	questAll = false,
	questRod = nil,
	questPick = nil,
	questSkip = {},
	autoMasteryRod = false,
	masteryRod = nil,
	boatSpeed = false,
	boatMult = 2,
	boatStop = false,
	boatFly = false,
	boatFlySpeed = 80,
	noLava = false,
	surviveGuard = false,
	noSink = false,
	healthEscape = false,
	catchIndicator = false,
	lowMem = false,
	itemNames = "",
	hudOn = false,
	hudFields = {},
	hookHourly = false,
	hookQuests = false,
	hookQuestMins = 10,
	huntBait = false,
	huntFish = "",
	stopFish = 0,
	stopMins = 0,
	stopAction = nil,
	crowdHop = false,
	crowdMax = 8,
	staffPause = false,
	blatantSpeed = nil,
	favShiny = false,
	normalShake = false,
	luckAlert = false,
	catchSound = false,
	baitA = nil,
	baitB = nil,
	guideEnchant = nil,
	guideWeather = nil,
	guideTotem = nil,
	guideIsland = nil,
	moneyPilot = false,
	pilotMins = 20,
	rapKind = nil,
	ariaNotes = false,
	castQuality = nil,
	appraiseGap = 1,
	appraiseMuts = {},
	cageGap = 1,
	questSkipMins = 10,
	pilotGoal = nil,
	autoDripstone = false,
	autoOre = false,
	mineSecs = 8,
	mineBack = false,
	keeperMax = false,
	swapOnce = false,
	buyStopFail = false,
	appraiseBudget = 0,
	hookHusky = false,
	mutFilterOn = false,
	mutFilter = {},
	mutFilterFish = "",
	safeLock = false,
	autoSmooth = false,
	finderGui = false,
	finderAlert = false,
	finderAutoJoin = false,
	factoryOn = false,
	factoryMin = 0,
	factoryTries = 30,
	xpRush = false,
	autoBooth = false,
	weatherKeep = false,
	keepWeathers = nil,
	sniperOn = false,
	sniperRarities = nil,
	sniperSecs = 30,
	hopMutLuck = false,
	hopShinyLuck = false,
	dayNightRods = false,
	dayRod = nil,
	nightRod = nil,
	schedOn = false,
	schedStart = 22,
	schedEnd = 8,
	projHours = 8,
	autoStore = false,
	storeValue = 0,
	spoofOn = false,
	spoofName = "",
	spoofLevel = "",
	spoofCoins = "",
	spoofTitle = "",
	kaitoAuto = false,
	kaitoWant = "",
	pTracers = false,
	pBoxes = false,
	wTracers = false,
	tracerFrom = "Bottom",
	sellShady = false,
	bmAuto = false,
	bmWant = "",
	autoAdvent = false,
	autoSeal = false,
	hookSummary = false,
	appraiseWeight = 0,
	baitCycle = nil,
	baitCycleOn = false,
	baitWarn = false,
	gravityOn = false,
	gravity = 196,
	hipOn = false,
	hip = 2,
	noAnims = false,
	espBoats = false,
	espOres = false,
	luckStack = false,
	luckItems = nil,
	luckMins = 15,
	boostAlerts = false,
	boostHook = false,
	hookValue = 0,
	favMuts = nil,
	questTracked = false,
	autoRush = false,
	autoPets = false,
	petEsp = false,
	valueFilterOn = false,
	valueMin = 0,
	keepSpecial = false,
	keepNew = false,
	guardOn = false,
	guardValue = 0,
	appraiseWorth = 0,
	sellWorth = 0,
	coinReserve = 0,
	autoBuyRods = false,
	worldPanel = false,
	sessionSummary = false,
	overlayScale = 1,
	catchFeed = false,
	feedRarities = nil,
	feedSecs = 8,
	feedMax = 5,
	rareBanner = false,
	bannerRarities = nil,
	fishBar = false,
	favValue = 0,
	hideChat = false,
	pauseOnMove = false,
	pauseSecs = 6,
	muteGame = false,
	stopLevel = 0,
	joinJobId = "",
	eventSource = nil,
	autoEventSell = false,
	eventSellMins = 5,
	autoItems = false,
	itemDist = 1500,
	autoTotemClaim = false,
	autoAquarium = false,
	autoDevGift = false,
	autoStocking = false,
	autoMastery = false,
	seaAlerts = false,
	hookSea = false,
	weatherAlerts = false,
	weatherPicks = {},
	autoMeteor = false,
	fullSpeedFishing = false,
	zoomOut = false,
	hideGameUi = false,
	autoAppraise = false,
	appraiseFor = "Mutation",
	appraiseKeep = 0,
	keepTime = nil,
	craftTotem = nil,
	autoCraftTotem = false,
	autoShop = false,
	shopWant = "",
	sellRarities = {},
	sellWalk = false,
	walkRange = 300,
	codesExtra = "",
	autoCodes = false,
	autoBoostBuy = false,
	autoBoostUse = false,
	boostName = "Fish Chow",
	autoCrates = false,
	cratePicks = {},
	islandHop = false,
	hopSecs = 60,
	rodSwap = false,
	swapRodA = nil,
	swapMinsA = 30,
	swapRodB = nil,
	swapMinsB = 30,
	afkSpot = false,
	afkPlace = nil,
	afkRecovery = false,
	autoHunt = false,
	huntPicks = {},
	huntUses = 1,
	huntRod = nil,
	anyEvent = false,
	eventNotify = false,
	eventWords = {},
	espChests = false,
	autoBuyItems = false,
	buyPicks = {},
	keepCount = 5,
	bestBait = false,
	hopEvery = 0,
	autoProgress = false,
	hideLoading = false,
	autoOllie = false,
	filterOn = false,
	keepNames = "",
	keepRarities = {},
	autoHarpoon = false,
	autoSpear = false,
	espRoaming = false,
	roamHide = {},
	roamAlerts = false,
	roamAlertRarities = {},
	autoBestiary = false,
	zoneMins = 20,
	alertRarities = {},
	autoChests = false,
	bestRod = false,
	castPower = 100,
	reelDelay = 1,
	stuckSecs = 40,
	freeze = false,
	useSpot = false,
	autoEquipRod = false,
	rodPick = nil,
	autoBait = false,
	baitPick = nil,
	autoSell = false,
	sellEvery = 50,
	sellMins = 0,
	sellAnywhere = false,
	autoFav = false,
	favRarities = {},
	favMutated = false,
	favWeight = 0,
	autoTotems = false,
	totemPicks = {},
	totemMins = 15,
	auroraNight = false,
	autoDaily = false,
	autoJournal = false,
	eventPools = false,
	poolPicks = {},
	walkWater = false,
	tpMode = "Instant",
	tpSpeed = 120,
	espPlayers = false,
	espBosses = false,
	espDist = 3000,
	bright = false,
	noFog = false,
	fovOn = false,
	fov = 80,
	wsOn = false,
	ws = 30,
	jpOn = false,
	jp = 60,
	infJump = false,
	noclip = false,
	fly = false,
	flySpeed = 80,
	antiAfk = false,
	hideParticles = false,
	lowGfx = false,
	hideOthers = false,
	fpsOn = false,
	fpsCap = 60,
	autoReconnect = false,
	pingHop = false,
	hopPing = 400,
	rejoinEvery = 0,
	webhook = "",
	hookPing = "",
	hookPingOn = false,
	hookCatch = false,
	hookRarities = {},
	hookMutated = false,
	hookSell = false,
	hookReport = false,
	hookEvery = 30
}
local t4 = {}
local t5 = {
	els = {},
	prem = false,
	PREMIUM = {
		DoctorOn = "doctorOn",
		ResumeOn = "resumeOn",
		NightOn = "nightOn",
		AutoProgress = "autoProgress",
		AutoBestiary = "autoBestiary",
		AutoEnchant = "autoEnchant",
		AutoQuest = "autoQuest",
		QuestAll = "questAll",
		MoneyPilot = "moneyPilot",
		HopUntilOn = "hopUntilOn",
		ValueFilterOn = "valueFilterOn",
		GuardOn = "guardOn",
		AutoPets = "autoPets",
		AutoRush = "autoRush",
		QuestTracked = "questTracked",
		LuckStack = "luckStack",
		BmAuto = "bmAuto",
		KaitoAuto = "kaitoAuto",
		WeatherKeep = "weatherKeep",
		SniperOn = "sniperOn",
		FactoryOn = "factoryOn",
		XpRush = "xpRush"
	},
	PREMIUM_KEYS = {}
}

for _, v in pairs(t5.PREMIUM) do
	t5.PREMIUM_KEYS[v] = true
end

t5.lockEls = {}

do
	local function v40()
		if NEOX and NEOX.premium then
			return true
		end

		local genv = getgenv and getgenv() or _G
		local NEOX_KEY_TYPE = genv.NEOX_KEY_TYPE

		if genv.NEOX_KEY_IS_LIFETIME == true or NEOX_KEY_TYPE == "lifetime" or NEOX_KEY_TYPE == "creator" then
			return true
		end

		if NEOX_KEY_TYPE == "1month" then
			return (tonumber(genv.NEOX_KEY_EXPIRY) or 0) > os.time()
		end

		return false
	end

	t5.premium = function()
		return v40()
	end
	t5.premiumText = function()
		if not v40() then
			return "Free"
		end

		local genv = getgenv and getgenv() or _G
		local NEOX_KEY_TYPE = genv.NEOX_KEY_TYPE

		if NEOX and NEOX.lifetime == true or genv.NEOX_KEY_IS_LIFETIME == true or NEOX_KEY_TYPE == "lifetime" or NEOX_KEY_TYPE == "creator" then
			return "Lifetime"
		end

		local v45 = tonumber(genv.NEOX_KEY_EXPIRY)
		local ok = v45

		if not ok then
			v45 = NEOX
			ok = not v45
		end

		if ok then
			v45 = v45 or 0
		else
			v45 = tonumber(NEOX.expires) or 0
		end

		if v45 > 0 then
			return "Premium (expires " .. os.date("%b %d, %Y %H:%M", v45) .. ")"
		end

		return "Premium"
	end
end

do
	t5.lockSync = function()
		local prem = t5.prem

		t5.prem = t5.premium() == true

		if prem and not t5.prem then
			pcall(function()
				v33:Notify("Premium", "Your Premium has run out, Premium features are locked again. Renew at neoxsoftworks.eu/getneox", "Warning", 6)
			end)
		end

		for k, lockEl in pairs(t5.lockEls) do
			if type(lockEl) == "table" and type(lockEl.SetLocked) == "function" then
				local v50 = not t5.prem

				if lockEl.Locked ~= v50 then
					pcall(lockEl.SetLocked, lockEl, v50, "Premium Only")
				end

				if v50 and lockEl.Value == true and type(lockEl.Set) == "function" then
					pcall(lockEl.Set, lockEl, false)
				end
			end

			if not t5.prem then
				local v51 = t5.PREMIUM[k]

				if v51 and t3[v51] == true then
					t3[v51] = false
				end
			end
		end
	end
end

local function v52(p1)
	if t3[p1] ~= true then
		return false
	end

	if not t5.PREMIUM_KEYS[p1] or t5.prem then
		return true
	end

	return false
end

local t6 = {}
local t7 = {}

local function v55(p2, p3)
	local connection = p2:Connect(function(...)
		pcall(p3, ...)
	end)

	table.insert(t6, connection)

	return connection
end

local t8

t8 = {
	lines = {},
	last = {},
	add = function(p4, p5)
		local v58 = tostring(p4)

		if t8.last[p5 or "x"] == v58 then
			return
		end

		t8.last[p5 or "x"] = v58
		table.insert(t8.lines, 1, os.date("%H:%M:%S") .. "  " .. v58)

		while #t8.lines > 30 do
			table.remove(t8.lines)
		end
	end
}

do
	t8.text = function()
		return #t8.lines > 0 and table.concat(t8.lines, "\n") or "Nothing yet"
	end
end

local function v59(p6, p7, p8)
	if t7[p6] then
		return
	end

	local t9 = {}

	t7[p6] = t9
	t2.loopMeta = t2.loopMeta or {}

	local t10 = {
		fn = p8,
		delay = p7,
		beat = os.clock()
	}

	t2.loopMeta[p6] = t10
	task.spawn(function()
		while t2.alive and t7[p6] == t9 do
			t10.beat = os.clock()

			local ok, result = pcall(p8)

			t10.beat = os.clock()

			if not ok then
				t8.add("Error in " .. p6 .. ": " .. tostring(result):gsub("^.-:%d+: ", ""), "err:" .. p6)
			end

			if t7[p6] ~= t9 then
				break
			end

			task.wait(p7 and p7 > 0 and p7 or nil)
		end
	end)
end
local function v64(p9, p10, p11)
	pcall(function()
		v33:Notify(p9, p10, p11 or "Info", 4)
	end)
end

do
	t5.premiumNote = function(p12)
		v64("Premium Only", tostring(p12) .. " is for Premium users. Get Premium at neoxsoftworks.eu/getneox", "Warning")
	end
end

local function v65(p13, p14)
	local v66 = t2.tried[p13]

	if v66 then
		if os.clock() < v66 then
			return true
		end
	end

	if p14 then
		t2.tried[p13] = os.clock() + p14
	end

	return false
end

local v67

do
	v67 = function(p15, p16)
		t2.tried[p15] = os.clock() + p16
	end
end

local function v68(p17, p18)
	local v69 = tonumber(p17)

	if v69 == nil or v69 ~= v69 then
		return p18 or 0
	end

	return v69
end

local v70

do
	v70 = function(p19)
		local v71 = tonumber(p19) or 0

		if v71 ~= v71 or math.huge <= v71 then
			return "?"
		end

		local v72 = math.max(math.floor(v71), 0)
		local v73 = v72 // 3600
		local v74 = v72 % 3600 // 60
		local v75 = v72 % 60

		if v73 > 0 then
			return string.format("%dh %02dm", v73, v74)
		end

		return string.format("%dm %02ds", v74, v75)
	end
end

local function v76(p20)
	local v77 = tonumber(p20)
	local v78 = v77 or 0
	local t11 = {
		"",
		"K",
		"M",
		"B",
		"T",
		"Qa",
		"Qi"
	}
	local n1 = 1

	while math.abs(v78) >= 1000 and n1 < #t11 do
		v78 /= 1000
		n1 += 1
	end

	if n1 == 1 then
		return tostring(math.floor(v78 + 0.5))
	end

	return string.format("%.2f", v78):gsub("%.?0+$", "") .. t11[n1]
end
local function v81()
	return LocalPlayer.Character
end
local function v82()
	local Character = LocalPlayer.Character

	return Character and Character:FindFirstChild("HumanoidRootPart")
end
local function v84()
	local v85 = v81()

	return v85 and v85:FindFirstChildOfClass("Humanoid")
end

local v86

do
	v86 = function()
		local v87 = v84()

		return v87 ~= nil and v87.Health > 0 and v82() ~= nil
	end
end

local function v88(p21)
	if type(p21) == "string" then
		if p21 ~= "" then
			local ok, result = pcall(HttpService.JSONDecode, HttpService, p21)

			return ok and type(result) == "table" and result or nil
		end
	end

	return nil
end

local v91

do
	v91 = function(p22)
		local t12 = {}

		if type(p22) == "table" then
			for k, v in pairs(p22) do
				if type(k) == "number" and type(v) == "string" then
					table.insert(t12, v)
				elseif type(k) == "string" and v then
					table.insert(t12, k)
				end
			end
		elseif type(p22) == "string" then
			for match in p22:gmatch("[^,]+") do
				table.insert(t12, match)
			end
		end

		return t12
	end
end

local function v96(p23)
	local t13 = {}

	for _, v in ipairs(v91(p23)) do
		t13[v] = true
	end

	return t13
end
local function v100(p24)
	table.sort(p24, function(p25, p26)
		return tostring(p25):lower() < tostring(p26):lower()
	end)

	return p24
end

local t14 = {
	mods = {},
	failed = {},
	net = function(p27)
		local packages = ReplicatedStorage:FindFirstChild("packages")
		local Net = packages and packages:FindFirstChild("Net")

		return Net and Net:FindFirstChild(p27) or nil
	end,
	ev = function(p28)
		local events = ReplicatedStorage:FindFirstChild("events")

		return events and events:FindFirstChild(p28) or nil
	end
}

do
	t14.fire = function(p29, ...)
		if type(p29) == "string" then
			p29 = t14.net(p29) or t14.ev(p29)
		end

		if p29 and (p29:IsA("RemoteEvent") or p29:IsA("UnreliableRemoteEvent")) then
			return (pcall(p29.FireServer, p29, ...))
		end

		return false
	end
end

t14.invoke = function(p30, p31, ...)
	if type(p30) == "string" then
		p30 = t14.net(p30) or t14.ev(p30)
	end

	if not p30 or not p30:IsA("RemoteFunction") then
		return false, "missing"
	end

	local v105 = table.pack(...)
	local u106 = false
	local u107

	task.spawn(function()
		u107 = table.pack(pcall(p30.InvokeServer, p30, table.unpack(v105, 1, v105.n)))
		u106 = true
	end)

	local now = os.clock()

	while not u106 do
		if os.clock() - now < (p31 or 10) then
			task.wait(0.05)

			continue
		end

		break
	end

	if not u106 then
		return false, "timeout"
	end

	if u107[1] then
		return true, table.unpack(u107, 2, u107.n)
	end

	return false, tostring(u107[2])
end
t14.require = function(p32, p33)
	if t14.mods[p33] ~= nil then
		local v109 = t14.mods[p33] or nil

		return v109
	end

	if t14.failed[p33] and os.clock() - t14.failed[p33] < 10 then
		return nil
	end

	if not p32 or not p32:IsA("ModuleScript") then
		t14.failed[p33] = os.clock()

		return nil
	end

	local u110 = false
	local u111 = false
	local u112

	task.spawn(function()
		local ok, result = pcall(require, p32)

		u111 = ok
		u112 = result
		u110 = true
	end)

	local now = os.clock()

	while not u110 do
		if os.clock() - now < 5 then
			task.wait(0.05)

			continue
		end

		break
	end

	if not u110 or not u111 or u112 == nil then
		t14.failed[p33] = os.clock()

		return nil
	end

	t14.mods[p33] = u112

	return u112
end
t14.ctrl = function(p34)
	local client = ReplicatedStorage:FindFirstChild("client")
	local legacyControllers = client and client:FindFirstChild("legacyControllers")

	return t14.require(legacyControllers and legacyControllers:FindFirstChild(p34), "ctrl:" .. p34)
end

do
	t14.lib = function(p35)
		local shared = ReplicatedStorage:FindFirstChild("shared")
		local modules = shared and shared:FindFirstChild("modules")
		local library = modules and modules:FindFirstChild("library")

		return t14.require(library and library:FindFirstChild(p35), "lib:" .. p35)
	end
end

local t15 = {}

do
	t15.stats = function()
		if t15.statsF then
			if t15.statsF.Parent then
				return t15.statsF
			end
		end

		local PlayerStats = workspace:FindFirstChild("PlayerStats")
		local v123 = PlayerStats
		local LocalPlayerName

		if v123 then
			local LocalPlayerName2 = PlayerStats:FindFirstChild(LocalPlayer.Name)
			local v126 = LocalPlayerName2

			if v126 then
				local T = LocalPlayerName2:FindFirstChild("T")

				LocalPlayerName = T and T:FindFirstChild(LocalPlayer.Name)
			else
				LocalPlayerName = v126
			end
		else
			LocalPlayerName = v123
		end

		t15.statsF = LocalPlayerName and LocalPlayerName:FindFirstChild("Stats") or nil

		return t15.statsF
	end
end

t15.folder = function(p36)
	local v128 = t15.stats()
	local Parent = v128 and v128.Parent

	return Parent and Parent:FindFirstChild(p36) or nil
end
t15.stat = function(p37)
	local v130 = t15.stats()
	local v131 = v130 and v130:FindFirstChild(p37)

	return v131 and v131:IsA("ValueBase") and v131.Value or nil
end

do
	t15.coins = function()
		return v68(t15.stat("coins"), 0)
	end
end

do
	t15.level = function()
		return v68(t15.stat("level"), 0)
	end
end

t15.rodName = function()
	return tostring(t15.stat("rod") or "")
end

do
	t15.baitName = function()
		return tostring(t15.stat("bait") or "None")
	end
end

do
	t15.data = function()
		local DataController = t14.ctrl("DataController")
		local PlayerDataReplicator = DataController and DataController.PlayerDataReplicator

		return PlayerDataReplicator and type(PlayerDataReplicator.Data) == "table" and PlayerDataReplicator.Data or nil
	end
end

t15.inventory = function()
	local DataController = t14.ctrl("DataController")
	local InventoryReplicator = DataController and DataController.InventoryReplicator
	local Data = InventoryReplicator and InventoryReplicator.Data

	return type(Data) == "table" and type(Data.Inventory) == "table" and Data.Inventory or {}
end

do
	t15.ownedRods = function()
		local v137 = t15.data()

		return v100(v91(v137 and v137.Rods))
	end
end

t15.ownedBaits = function()
	local v138 = t15.stats()
	local bait = v138 and v138:FindFirstChild("bait")
	local t16 = {}
	local v141, v142, v143 = ipairs(bait and bait:GetChildren() or {})
	local v144 = geniter(v141, v142, v143)
	local v145 = table.pack(v144())

	if v145[1] then
		local v146 = v145[3]

		while true do
			local match = v146.Name:match("^bait_(.+)$")

			if not match then
				local v148 = table.pack(v144())

				if v148[1] then
					v146 = v148[3]

					continue
				end

				break
			end

			if v146:IsA("ValueBase") and v68(v146.Value, 0) > 0 then
				table.insert(t16, match)

				local v149 = table.pack(v144())

				if v149[1] then
					v146 = v149[3]

					continue
				end
			else
				local v150 = table.pack(v144())

				if v150[1] then
					v146 = v150[3]

					continue
				end
			end

			break
		end
	end

	return v100(t16)
end

local t17

t17 = {
	rarities = nil,
	lib = function()
		return t14.lib("fish") or {}
	end,
	info = function(p38)
		local v152 = t17.lib()[p38]

		return type(v152) == "table" and v152 or nil
	end,
	rarity = function(p39)
		local v153 = t17.info(p39)
		local v154 = v153

		if v154 then
			v154 = tostring(v153.Rarity or "?")
		end

		return v154 or "?"
	end,
	isFish = function(p40)
		local v155 = t17.info(p40)

		return v155 ~= nil and not v155.NonFish and not v155.IsCrate
	end,
	rarityList = function()
		if t17.rarities and #t17.rarities > 0 then
			return t17.rarities
		end

		local t18 = {}
		local rarities = {}

		for _, v in pairs(t17.lib()) do
			if not (type(v) ~= "table" or type(v.Rarity) ~= "string" or t18[v.Rarity]) then
				t18[v.Rarity] = true
				table.insert(rarities, v.Rarity)
			end
		end

		local t19 = {
			Trash = 0,
			Seed = 1,
			Common = 2,
			Uncommon = 3,
			Unusual = 4,
			Rare = 5,
			Legendary = 6,
			Mythical = 7,
			Exotic = 8,
			Secret = 9,
			["Divine Secret"] = 10,
			Apex = 11,
			Extinct = 12,
			Special = 13,
			Limited = 14,
			["Limited+"] = 15,
			Relic = 16,
			Fragment = 17,
			Gemstone = 18
		}

		table.sort(rarities, function(p41, p42)
			local v161 = t19[p41] or 50
			local v162 = t19[p42] or 50

			if v161 == v162 then
				return p41 < p42
			end

			return v161 < v162
		end)
		t17.rarities = rarities

		return rarities
	end,
	rank = function(p43)
		for i, v in ipairs(t17.rarityList()) do
			if v == p43 then
				return i
			end
		end

		return 0
	end
}

local t20

t20 = {
	isRod = function(p44)
		return p44 and p44:IsA("Tool") and p44:FindFirstChild("values") ~= nil and p44.values:FindFirstChild("state") ~= nil
	end,
	tool = function()
		local v166 = v81()

		if v166 then
			for _, child in ipairs(v166:GetChildren()) do
				if t20.isRod(child) then
					return child, true
				end
			end
		end

		local Backpack = LocalPlayer:FindFirstChildOfClass("Backpack")

		if not Backpack then
			return nil, false
		end

		local v170 = t15.rodName()
		local v171

		for _, child in ipairs(Backpack:GetChildren()) do
			if not t20.isRod(child) then
				continue
			end

			if child.Name == v170 then
				return child, false
			end

			v171 = v171 or child
		end

		return v171, false
	end
}

do
	t20.equip = function()
		local v174, v175 = t20.tool()

		if v175 then
			return v174
		end

		local v176 = v84()

		if not v174 or not v176 then
			return nil
		end

		pcall(v176.EquipTool, v176, v174)
		task.wait(0.3)

		local v177, v178 = t20.tool()

		return v178 and v177 or nil
	end
end

do
	t20.state = function()
		local v179, v180 = t20.tool()

		if not v179 or not v180 then
			return -1
		end

		local state = v179.values:FindFirstChild("state")

		return state and v68(state.Value, -1) or -1
	end
end

t20.bobber = function()
	local v182, v183 = t20.tool()

	return v182 and v183 and v182:FindFirstChild("bobber") ~= nil
end

do
	t20.reeling = function()
		local v184 = v81()

		if not v184 or v184:GetAttribute("ReelActive") == nil then
			if LocalPlayer.PlayerGui:FindFirstChild("reel") == nil then
				local ReelController = t14.ctrl("ReelController")

				return type(ReelController) == "table" and type(ReelController.ActiveReel) == "table" and not ReelController.ActiveReel.mock
			end
		end

		return true
	end
end

t20.shaking = function()
	return LocalPlayer.PlayerGui:FindFirstChild("shakeui") ~= nil
end

local t21

t21 = {
	busyWith = nil,
	posOf = function(p45)
		if typeof(p45) ~= "Instance" then
			return nil
		end

		local ok, result = pcall(function()
			if p45:IsA("BasePart") then
				return p45.Position
			end

			if p45:IsA("Model") then
				return p45:GetPivot().Position
			end

			local BasePart = p45:FindFirstChildWhichIsA("BasePart", true)

			return BasePart and BasePart.Position or nil
		end)
		local v190 = ok and result or nil

		return v190
	end,
	place = function(p46)
		local v191 = v82()

		if not v191 then
			return false
		end

		local v192 = v191.CFrame - v191.Position

		v191.CFrame = CFrame.new(p46) * v192
		pcall(function()
			v191.AssemblyLinearVelocity = Vector3.zero
			v191.AssemblyAngularVelocity = Vector3.zero
		end)

		return true
	end,
	history = {},
	tp = function(p47, p48)
		local v193 = v82()

		if not v193 or typeof(p47) ~= "Vector3" then
			return false
		end

		if not (p48 or t21.busyWith or not ((p47 - v193.Position).Magnitude > 40)) then
			table.insert(t21.history, 1, v193.Position)

			while #t21.history > 10 do
				table.remove(t21.history)
			end
		end

		local Anchored = v193.Anchored

		v193.Anchored = false

		if t3.tpMode == "Smooth" then
			local Position = v193.Position
			local v196 = (p47 - Position).Magnitude / math.max(v68(t3.tpSpeed, 120), 20)
			local now = os.clock()

			while t2.alive do
				local v198 = math.min((os.clock() - now) / math.max(v196, 0.01), 1)

				t21.place(Position:Lerp(p47, v198))

				if not (v198 >= 1) and v82() then
					RunService.Heartbeat:Wait()

					continue
				end

				break
			end
		else
			t21.place(p47)
		end

		pcall(function()
			LocalPlayer:RequestStreamAroundAsync(p47, 3)
		end)

		if Anchored then
			v193.Anchored = true
		end

		return true
	end,
	back = function()
		local v199 = table.remove(t21.history, 1)

		if v199 then
			return t21.tp(v199, true)
		end

		return false
	end
}

do
	t21.ground = function(p49, p50)
		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude

		local filterDescendantsInstances = {}

		if v81() then
			table.insert(filterDescendantsInstances, v81())
		end

		local zones = workspace:FindFirstChild("zones")

		if zones then
			table.insert(filterDescendantsInstances, zones)
		end

		raycastParams.FilterDescendantsInstances = filterDescendantsInstances
		raycastParams.IgnoreWater = false

		local v203 = p49 + Vector3.new(0, p50 or 60, 0)
		local hit = workspace:Raycast(v203, Vector3.new(0, -((p50 or 60) + 400), 0), raycastParams)

		if hit then
			return hit.Position + Vector3.new(0, 4, 0), hit.Material == Enum.Material.Water
		end

		return p49, false
	end
end

local t22

t22 = {
	pos = nil,
	save = function()
		local v206 = v82()

		if v206 then
			t22.pos = v206.CFrame

			return true
		end

		return false
	end,
	back = function()
		if not t22.pos then
			return false
		end

		local v207 = v82()

		if v207 then
			if (v207.Position - t22.pos.Position).Magnitude > 6 then
				t21.tp(t22.pos.Position)
				pcall(function()
					v82().CFrame = t22.pos
				end)
				task.wait(0.4)
			end
		end

		return true
	end
}

local t23

t23 = {
	cache = nil,
	cacheAt = 0,
	zones = function()
		if t23.cache and os.clock() - t23.cacheAt < 30 then
			return t23.cache
		end

		local cache = {}
		local t24 = {}
		local zones = workspace:FindFirstChild("zones")
		local player = zones and zones:FindFirstChild("player")
		local children = player and player:GetChildren() or {}

		for _, child in ipairs(children) do
			if child:IsA("BasePart") and child.Name ~= "The Deep" and child.Name ~= "Outer Deep" and child.Name ~= "Lower Deep" then
				local v216 = child.Size.X * child.Size.Y * child.Size.Z

				if not t24[child.Name] or t24[child.Name].vol < v216 then
					t24[child.Name] = {
						part = child,
						vol = v216
					}
				end
			end
		end

		for k, v in pairs(t24) do
			cache[k] = v.part
		end

		local now = os.clock()

		t23.cache = cache
		t23.cacheAt = now

		return cache
	end
}

do
	t23.names = function()
		local t25 = {}

		for k in pairs(t23.zones()) do
			table.insert(t25, k)
		end

		return v100(t25)
	end
end

t23.fixFile = "NEOX HUB/Fisch_FixedSpots.json"

do
	t23.fixes = function()
		if t23.fixed then
			return t23.fixed
		end

		t23.fixed = {
			island = {},
			npc = {}
		}
		pcall(function()
			if type(isfile) == "function" and isfile(t23.fixFile) then
				local v222 = v88(readfile(t23.fixFile))
				local pairs_ = pairs
				local v224 = v222 or {}

				for k, v in pairs_(v224) do
					if type(v) == "table" and t23.fixed[k] then
						for k2, v2 in pairs(v) do
							if type(v2) == "table" and #v2 == 3 then
								t23.fixed[k][k2] = Vector3.new(v2[1], v2[2], v2[3])
							end
						end
					end
				end
			end
		end)

		return t23.fixed
	end
end

do
	t23.saveFixes = function()
		pcall(function()
			if type(writefile) ~= "function" then
				return
			end

			if not (type(isfolder) ~= "function" or type(makefolder) ~= "function" or isfolder("NEOX HUB")) then
				makefolder("NEOX HUB")
			end

			local t26 = {
				island = {},
				npc = {}
			}

			for k, v in pairs(t23.fixes()) do
				for k2, v2 in pairs(v) do
					t26[k][k2] = {
						v2.X,
						v2.Y,
						v2.Z
					}
				end
			end

			writefile(t23.fixFile, HttpService:JSONEncode(t26))
		end)
	end
end

do
	t23.norm = function(p51)
		return tostring(p51):lower():gsub("[^%w]", "")
	end
end

t23.safe = function(p52)
	local world = workspace:FindFirstChild("world")
	local spawns = world and world:FindFirstChild("spawns")

	if not spawns then
		return nil
	end

	local v236 = t23.norm(p52)

	if v236 == "" then
		return nil
	end

	local v237
	local v238

	for _, child in ipairs(spawns:GetChildren()) do
		local v241 = t23.norm(child.Name)
		local v242 = v241 == v236 and 3 or #v241 >= 4 and v236:find(v241, 1, true) and 2 or #v236 >= 4 and v241:find(v236, 1, true) and 1 or 0

		if v242 > 0 and (not v238 or v238 < v242) then
			local isBasePart = child:IsA("BasePart") and child or child:FindFirstChildWhichIsA("BasePart", true)

			if isBasePart then
				v237 = isBasePart.Position + Vector3.new(0, 4, 0)
				v238 = v242
			end
		end
	end

	return v237
end
t23.inside = function(p53)
	local raycastParams = RaycastParams.new()

	raycastParams.FilterType = Enum.RaycastFilterType.Exclude

	local filterDescendantsInstances = { workspace:FindFirstChild("zones") }
	local v246 = v81()

	if v246 then
		table.insert(filterDescendantsInstances, v246)
	end

	raycastParams.FilterDescendantsInstances = filterDescendantsInstances
	raycastParams.IgnoreWater = false

	local Position = p53.Position

	if not workspace:Raycast(Position, Vector3.new(0, p53.Size.Y / 2 + 5, 0), raycastParams) then
		return nil
	end

	local hit = workspace:Raycast(Position, Vector3.new(0, -(p53.Size.Y / 2 + 20), 0), raycastParams)

	if not hit then
		return nil
	end

	local v249 = hit.Position + Vector3.new(0, 3.5, 0)

	if workspace:Raycast(v249, Vector3.new(0, 5, 0), raycastParams) then
		return nil
	end

	return v249
end
t23.go = function(p54)
	local v250 = t23.fixes().island[p54]

	if v250 then
		return t21.tp(v250)
	end

	local v251 = t23.safe(p54)

	if v251 then
		return t21.tp(v251)
	end

	local v252 = t23.zones()[p54]

	if not v252 then
		return false
	end

	local v253 = t23.inside(v252)

	if v253 then
		return t21.tp(v253)
	end

	local v254 = t21.ground(v252.Position + Vector3.new(0, v252.Size.Y / 2, 0), 10)

	return t21.tp(v254)
end

do
	t23.npc = function(p55, p56)
		local npcs = workspace:FindFirstChild("world") and workspace.world:FindFirstChild("npcs")

		if not npcs then
			return nil
		end

		local v256 = v82()
		local u257
		local u258

		local function v259(p57)
			if p57:IsA("Model") then
				local ok = not p56

				if not ok then
					ok = p57.Name:find(p56, 1, true)
				end

				if ok then
					local v261 = t21.posOf(p57:FindFirstChild("HumanoidRootPart") or p57)

					if v261 then
						local Magnitude = v256 and (v261 - v256.Position).Magnitude or 0

						if not u258 or Magnitude < u258 then
							u257 = p57
							u258 = Magnitude
						end
					end
				end
			end
		end

		if p55 then
			local v263 = npcs:FindFirstChild(p55)
			local ipairs_ = ipairs
			local children = v263 and v263:GetChildren() or {}

			for _, child in ipairs_(children) do
				v259(child)
			end
		else
			for _, descendant in ipairs(npcs:GetDescendants()) do
				if descendant:IsA("Model") and descendant:FindFirstChildOfClass("Humanoid") then
					v259(descendant)
				end
			end
		end

		return u257
	end
end

do
	t23.goNpc = function(p58)
		if not p58 then
			return false
		end

		local HumanoidRootPart = p58:FindFirstChild("HumanoidRootPart") or p58
		local v271 = t21.posOf(HumanoidRootPart)

		if not v271 then
			return false
		end

		local v272 = t21.posOf(HumanoidRootPart)

		t21.tp(((HumanoidRootPart:IsA("BasePart") and HumanoidRootPart.CFrame or CFrame.new(v271)) * CFrame.new(0, 0, -5)).Position)
		pcall(function()
			local v273 = v82()

			v273.CFrame = CFrame.lookAt(v273.Position, Vector3.new(v272.X, v273.Position.Y, v272.Z))
		end)

		return true
	end
end

do
	t23.pools = function()
		local t27 = {}
		local zones = workspace:FindFirstChild("zones")
		local fishing = zones and zones:FindFirstChild("fishing")
		local children = fishing and fishing:GetChildren() or {}

		for _, child in ipairs(children) do
			if child:IsA("BasePart") then
				table.insert(t27, child)
			end
		end

		return t27
	end
end

t23.poolNames = function()
	local t28 = {}
	local t29 = {}

	for _, v in ipairs(t23.pools()) do
		if not t28[v.Name] then
			t28[v.Name] = true
			table.insert(t29, v.Name)
		end
	end

	return v100(t29)
end
t23.pool = function(p59)
	local v284 = v82()
	local v285
	local v286

	for _, v in ipairs(t23.pools()) do
		if v.Name == p59 then
			local Magnitude = v284 and (v.Position - v284.Position).Magnitude or 0

			if not v286 or Magnitude < v286 then
				v285 = v
				v286 = Magnitude
			end
		end
	end

	return v285
end

local t30 = {
	wsSaved = nil,
	jpSaved = nil,
	flyMover = nil
}

do
	t30.step = function()
		local v291 = v84()
		local v292 = v82()

		if v291 then
			if v52("wsOn") then
				t30.wsSaved = t30.wsSaved or v291.WalkSpeed
				v291.WalkSpeed = v68(t3.ws, 30)
			elseif t30.wsSaved then
				v291.WalkSpeed = t30.wsSaved
				t30.wsSaved = nil
			end

			if v52("jpOn") then
				if t30.jpSaved == nil then
					t30.jpSaved = {
						v291.UseJumpPower,
						v291.JumpPower
					}
				end

				v291.UseJumpPower = true
				v291.JumpPower = v68(t3.jp, 60)
			elseif t30.jpSaved then
				v291.UseJumpPower = t30.jpSaved[1]
				v291.JumpPower = t30.jpSaved[2]
				t30.jpSaved = nil
			end
		end

		if v52("fly") and v292 and v291 then
			local flyMover = t30.flyMover

			if not flyMover or flyMover.Parent ~= v292 then
				local BodyVelocity = Instance.new("BodyVelocity")

				BodyVelocity.Name = "NEOXFly"
				BodyVelocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)
				BodyVelocity.Velocity = Vector3.zero
				BodyVelocity.Parent = v292
				t30.flyMover = BodyVelocity
			end

			v291.PlatformStand = true
		elseif t30.flyMover then
			pcall(function()
				t30.flyMover:Destroy()
			end)
			t30.flyMover = nil

			if v291 then
				v291.PlatformStand = false
			end
		end
	end
end

do
	local function flyFrame()
		local flyMover = t30.flyMover

		if v52("fly") and flyMover then
			if flyMover.Parent then
				local CurrentCamera = workspace.CurrentCamera
				local v298 = v84()
				local vector3 = Vector3.zero

				if v298 and v298.MoveDirection.Magnitude > 0 then
					local LookVector = CurrentCamera.CFrame.LookVector
					local MoveDirection = v298.MoveDirection
					local vector32 = Vector3.new(LookVector.X, 0, LookVector.Z)

					if vector32.Magnitude > 0 then
						vector3 = MoveDirection + Vector3.new(0, LookVector.Y * MoveDirection:Dot(vector32.Unit), 0)
					else
						vector3 = MoveDirection
					end
				end

				if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
					vector3 += Vector3.new(0, 1, 0)
				elseif UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
					vector3 -= Vector3.new(0, 1, 0)
				end

				flyMover.Velocity = vector3.Magnitude > 0 and vector3.Unit * v68(t3.flySpeed, 80) or Vector3.zero

				return
			end
		end
	end

	t30.flyFrame = flyFrame
end

do
	t30.noclipFrame = function()
		if v52("noclip") or v52("fly") then
			local v303 = v81()

			if v303 then
				local now, ncParts

				if t30.ncChar == v303 then
					if os.clock() - (t30.ncAt or 0) > 1 then
						now = os.clock()
						t30.ncChar = v303
						t30.ncAt = now
						ncParts = {}

						for _, descendant in ipairs(v303:GetDescendants()) do
							if descendant:IsA("BasePart") then
								table.insert(ncParts, descendant)
							end
						end

						t30.ncParts = ncParts
					end
				else
					now = os.clock()
					t30.ncChar = v303
					t30.ncAt = now
					ncParts = {}

					for _, descendant in ipairs(v303:GetDescendants()) do
						if descendant:IsA("BasePart") then
							table.insert(ncParts, descendant)
						end
					end

					t30.ncParts = ncParts
				end

				local ipairs_ = ipairs
				local ncParts2 = t30.ncParts or {}

				for _, v in ipairs_(ncParts2) do
					if v.CanCollide then
						v.CanCollide = false
					end
				end
			end
		end
	end
end

t30.jump = function()
	if v52("infJump") then
		local v314 = v84()

		if v314 then
			v314:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end
end

local t31

t31 = {
	part = nil,
	step = function()
		if not (v52("walkWater") or v52("noSink")) then
			if t31.part then
				pcall(function()
					t31.part:Destroy()
				end)
				t31.part = nil
			end

			return
		end

		local v316 = v82()

		if not v316 then
			return
		end

		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude

		local filterDescendantsInstances = { v81() }

		if t31.part then
			table.insert(filterDescendantsInstances, t31.part)
		end

		raycastParams.FilterDescendantsInstances = filterDescendantsInstances
		raycastParams.IgnoreWater = false

		local hit = workspace:Raycast(v316.Position + Vector3.new(0, 2, 0), Vector3.new(0, -14, 0), raycastParams)

		if hit and hit.Material == Enum.Material.Water then
			if not t31.part or not t31.part.Parent then
				local Part = Instance.new("Part")

				Part.Name = "NEOXWaterFloor"
				Part.Anchored = true
				Part.CanCollide = true
				Part.CanQuery = false
				Part.CanTouch = false
				Part.Transparency = 1
				Part.Size = Vector3.new(14, 1, 14)
				Part.Parent = workspace.CurrentCamera
				t31.part = Part
			end

			t31.part.CFrame = CFrame.new(v316.Position.X, hit.Position.Y - 0.5, v316.Position.Z)
		elseif t31.part then
			t31.part.CFrame = CFrame.new(0, -5000, 0)
		end
	end
}

local t32 = {}
local t33 = {}

local function v323(p60)
	return v52(p60)
end

local t34 = {}
local t35 = {}
local t36 = {}
local t37 = {
	note = "Off",
	castAt = nil,
	sinceSell = 0,
	cur = nil,
	METHODS = {
		"Legit",
		"Perfect",
		"Blatant",
		"Custom"
	},
	SPEEDS = {
		Fast = {
			shake = 0,
			reel = 0.3,
			cast = 0.2
		},
		Faster = {
			shake = 0,
			reel = 0.2,
			cast = 0.1
		},
		Max = {
			shake = 0,
			reel = 0.1,
			cast = 0.05
		}
	}
}

do
	t37.cfg = function()
		local method = t3.method
		local t38

		if method == "Legit" then
			t38 = {
				remote = false,
				power = math.random(72, 96),
				shakeGap = 0.3 + math.random() * 0.4,
				reelDelay = 2.5 + math.random() * 2.5,
				perfectCatch = math.random() < 0.6,
				pause = 0.6 + math.random() * 1.2
			}
		elseif method == "Perfect" then
			t38 = {
				instant = true,
				blatant = true,
				power = 97,
				shakeGap = 0,
				reelDelay = 0.35,
				perfectCatch = true,
				pause = 0,
				castGap = 0.2
			}
		elseif method == "Blatant" and t3.safeLock then
			t38 = {
				instant = true,
				blatant = true,
				power = 97,
				shakeGap = 0,
				reelDelay = 0.35,
				perfectCatch = true,
				pause = 0,
				castGap = 0.2
			}
		elseif method == "Blatant" then
			local blatantSpeed = t3.blatantSpeed or "Fast"

			if blatantSpeed == "Max" then
				if not t5.prem then
					blatantSpeed = "Faster"
				end
			end

			local Fast = t37.SPEEDS[blatantSpeed] or t37.SPEEDS.Fast

			t38 = {
				instant = true,
				blatant = true,
				power = 99,
				shakeGap = 0,
				spam = Fast.shake,
				reelDelay = Fast.reel,
				perfectCatch = true,
				pause = 0,
				castGap = Fast.cast
			}
		else
			t38 = {
				remote = false,
				power = math.clamp(v68(t3.castPower, 100), 5, 99),
				shakeGap = math.max(v68(t3.shakeGap, 0.15), 0.05),
				reelDelay = v68(t3.reelDelay, 1),
				perfectCatch = true,
				pause = 0
			}
		end

		if v52("instantCast") then
			t38.instant = true
		end

		if v52("perfectCast") then
			t38.power = 97
		end

		local castQuality = t3.castQuality

		if castQuality == "Perfect" then
			t38.power = 98
		elseif castQuality == "Amazing" then
			t38.power = math.random(86, 92)
		elseif castQuality == "Great" then
			t38.power = math.random(72, 82)
		elseif castQuality == "Good" then
			t38.power = math.random(55, 68)
		elseif castQuality == "Random" then
			t38.power = math.random(50, 99)
		end

		if v52("instantReel") then
			t38.reelDelay = math.min(t38.reelDelay, t38.blatant and t38.reelDelay or 0.3)
		end

		t38.castGap = t38.castGap or 1.2

		if v52("safeMode") then
			t38.blatant = false
			t38.castGap = math.max(t38.castGap, 1.2)
			t38.reelDelay = math.max(t38.reelDelay, 1.5 + math.random() * 1.5)
			t38.shakeGap = math.max(t38.shakeGap, 0.25 + math.random() * 0.15)
			t38.pause = math.max(t38.pause, 0.5 + math.random())
		end

		return t38
	end
end

t37.methodText = function()
	local method = t3.method or "Custom"
	local t39 = {}

	if v52("instantCast") then
		table.insert(t39, "Instant Cast")
	end

	if v52("instantReel") then
		table.insert(t39, "Instant Reel")
	end

	return method .. (#t39 > 0 and " + " .. table.concat(t39, " + ") or "")
end

do
	t37.powerBar = function()
		local v335 = v82()
		local power = v335
		local bar

		if power then
			power = v335:FindFirstChild("power") or v335:FindFirstChild("thunderpower")

			local powerbar = power and power:FindFirstChild("powerbar")

			bar = powerbar and powerbar:FindFirstChild("bar")
		else
			bar = power
		end

		if power and power.Name == "thunderpower" then
			return 100
		end

		return bar and bar.Size.Y.Scale * 100 or nil
	end
end

t37.casted = function()
	local v339 = t20.state()

	return t20.bobber() or v339 >= 4 and v339 <= 8 or t20.shaking() or t20.reeling()
end
t37.clickSpot = function()
	local ViewportSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize

	ViewportSize = ViewportSize or Vector2.new(800, 600)

	local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

	for _, v in ipairs({
		{
			0.5,
			0.15
		},
		{
			0.8,
			0.2
		},
		{
			0.2,
			0.2
		},
		{
			0.5,
			0.6
		}
	}) do
		local v344 = ViewportSize.X * v[1]
		local v345 = ViewportSize.Y * v[2]
		local v346 = false

		if PlayerGui then
			local ok, result = pcall(PlayerGui.GetGuiObjectsAtPosition, PlayerGui, v344, v345)
			local ipairs_ = ipairs
			local v350 = ok and result or {}

			for _, v2 in ipairs_(v350) do
				if v2.Active or v2:IsA("GuiButton") or v2:IsA("TextBox") then
					v346 = true

					break
				end
			end
		end

		if v346 then
			continue
		end

		return v344, v345
	end

	return ViewportSize.X * 0.5, ViewportSize.Y * 0.15
end

do
	t37.fromRod = function(p61, p62)
		if type(p61) ~= "function" then
			return false
		end

		local ok, result = pcall(getfenv, p61)
		local value = ok and type(result) == "table" and rawget(result, "script")

		value = value or nil

		if typeof(value) == "Instance" then
			return p62 == nil or value:IsDescendantOf(p62)
		end

		local ok2, result2 = pcall(debug.info, p61, "s")

		return ok2 and type(result2) == "string" and result2:find("rodClient", 1, true) ~= nil and (p62 == nil or result2:find(p62.Name, 1, true) ~= nil)
	end
end

t37.conns = function(p63, p64)
	local t40 = {}

	if type(getconnections) == "function" then
		if p63 then
			local ok, result = pcall(getconnections, p63)
			local ipairs_ = ipairs
			local v362 = ok and type(result) == "table" and result or {}

			for _, v in ipairs_(v362) do
				local Function = v.Function

				if t37.fromRod(Function, p64) then
					table.insert(t40, Function)
				end
			end

			return t40
		end
	end

	return t40
end

do
	local function mobileButton()
		local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
		local FishButtonMobile = PlayerGui and PlayerGui:FindFirstChild("FishButtonMobile")
		local Frame = FishButtonMobile and FishButtonMobile:FindFirstChild("Frame")

		return Frame and Frame:FindFirstChild("button") or nil
	end

	t37.mobileButton = mobileButton
end

t37.waitBar = function(p65)
	local now = os.clock()
	local v371 = false

	while os.clock() - now < 4 and t2.alive do
		task.wait()

		local v372 = t37.powerBar()

		if v372 then
			v371 = true

			if not (p65 <= v372) then
				continue
			end
		elseif not (os.clock() - now > 1) or v371 then
			continue
		end

		break
	end

	return v371
end
t37.waitCast = function()
	local now = os.clock()

	while true do
		if not (os.clock() - now < 3) then
			return false
		end

		if not t37.casted() then
			task.wait()

			continue
		end

		break
	end

	return true
end
t37.castState = function(p66)
	if type(debug) == "table" then
		if type(debug.getupvalues) == "function" then
			local v374, v375, v376 = ipairs(p66)
			local v377 = geniter(v374, v375, v376)
			local v378 = table.pack(v377())

			if not v378[1] then
				return nil
			end

			local v379 = v378[3]

			while true do
				local ok, result = pcall(debug.getupvalues, v379)
				local pairs_ = pairs
				local v383 = ok and type(result) == "table" and result or {}

				for _, v in pairs_(v383) do
					if type(v) ~= "table" or rawget(v, "power") == nil or rawget(v, "mb1down") == nil then
						continue
					end

					return v
				end

				local v386 = table.pack(v377())

				if not v386[1] then
					return nil
				end

				v379 = v386[3]
			end
		end
	end

	return nil
end
t37.castByGame = function(p67, p68)
	local v387 = t20.tool()
	local v388 = t37.conns(UserInputService.InputBegan, v387)

	if #v388 == 0 then
		return nil
	end

	local v389 = t37.conns(UserInputService.InputEnded, v387)
	local v390 = t37.mobileButton()

	if v390 then
		for _, v in ipairs(t37.conns(v390.InputEnded, v387)) do
			table.insert(v389, v)
		end
	end

	local t41 = {
		UserInputType = Enum.UserInputType.MouseButton1,
		UserInputState = Enum.UserInputState.Begin,
		KeyCode = Enum.KeyCode.Unknown,
		Position = Vector3.zero
	}

	for _, v in ipairs(v388) do
		task.spawn(pcall, v, t41, false, true)
	end

	local v396 = p68 and t37.castState(v388) or nil
	local v397

	if v396 then
		local now = os.clock()

		while os.clock() - now < 1.5 and not t37.powerBar() do
			task.wait()
		end

		v397 = t37.powerBar() ~= nil
		pcall(function()
			v396.power = math.clamp(p67 - 1, 0, 99)
		end)
		task.wait()
	else
		v397 = t37.waitBar(p67)
	end

	t41.UserInputState = Enum.UserInputState.End

	for _, v in ipairs(v389) do
		task.spawn(pcall, v, t41, false)
	end

	if v397 then
		return t37.waitCast()
	end

	return false
end
t37.castByHand = function(p69)
	if not v15 then
		return false
	end

	local v401, v402 = t37.clickSpot()
	local v403 = t37.mobileButton()
	local ScreenGui = v403 and v403:FindFirstAncestorWhichIsA("ScreenGui")

	if v403 and ScreenGui and ScreenGui.Enabled then
		if v403.Visible then
			local guiInset = GuiService:GetGuiInset()

			v401 = v403.AbsolutePosition.X + v403.AbsoluteSize.X / 2
			v402 = v403.AbsolutePosition.Y + v403.AbsoluteSize.Y / 2 + (ScreenGui.IgnoreGuiInset and 0 or guiInset.Y)
		end
	end

	if not pcall(v15.SendMouseButtonEvent, v15, v401, v402, 0, true, game, 1) then
		return false
	end

	local now = os.clock()
	local v407 = false

	while os.clock() - now < 4 and t2.alive do
		task.wait()

		local v408 = t37.powerBar()

		if v408 then
			v407 = true

			if not (p69 <= v408) then
				continue
			end
		elseif not (os.clock() - now > 0.8) or v407 then
			continue
		end

		break
	end

	pcall(v15.SendMouseButtonEvent, v15, v401, v402, 0, false, game, 1)

	if v407 then
		return t37.waitCast()
	end

	return false
end
t37.castByRemote = function(p70, p71)
	local Cast, v410 = t14.invoke("RF/FishingRod/Cast", 8, p70, p71)

	if not Cast or not v410 then
		return false
	end

	local now = os.clock()

	while true do
		if not (os.clock() - now < 2) then
			return t37.casted()
		end

		if not t37.casted() then
			task.wait(0.1)

			continue
		end

		break
	end

	return true
end

do
	t37.fast = function()
		return (t3.method == "Blatant" or t3.method == "Perfect") and not v52("safeMode")
	end
end

t37.step = function()
	if t37.running then
		return
	end

	t37.running = true

	local ok, result = pcall(t37.stepInner)

	t37.running = false

	if not ok then
		error(result, 0)
	end
end
t37.stepInner = function()
	if not v323("autoFish") then
		t37.note = "Off"
		t37.castAt = nil

		return
	end

	if t2.staffHere and v52("staffPause") then
		t37.note = "Paused, staff is in the server"

		return
	end

	if t21.busyWith then
		t37.note = "Paused while " .. t21.busyWith

		return
	end

	if t4.Hands.paused() then
		t37.note = "Paused while you move, starts again when you stop"

		return
	end

	if not v86() then
		t37.note = "Waiting to respawn"

		return
	end

	local Hold = t4.Hold and t4.Hold.blocked()

	if Hold then
		t37.note = "Paused while you use your " .. Hold

		return
	end

	if v52("useSpot") and t22.pos and not t20.reeling() and not t20.shaking() and (not t4.Away or not t4.Away.active()) then
		local v415 = v82()

		if v415 and (v415.Position - t22.pos.Position).Magnitude > 12 then
			t37.note = "Going back to your fishing spot"
			t14.fire("RE/FishingRod/Reset")
			t22.back()
			t37.castAt = nil

			return
		end
	end

	local v416, v417 = t20.tool()

	if not v417 then
		if v65("equipwait", 2.5) then
			t37.note = "Waiting for your rod"

			return
		end

		if not v416 then
			t37.note = "No fishing rod in your backpack"

			return
		end

		t20.equip()
		v67("cast", 1.2)
		t37.note = "Equipping your rod"

		return
	end

	if t20.reeling() then
		t37.note = "Reeling in a fish"
		t37.castAt = nil

		return
	end

	if t20.shaking() then
		t37.note = "Shaking the rod"
		t37.castAt = os.clock()

		return
	end

	if t37.casted() then
		t37.note = "Waiting for a bite"
		t37.castAt = t37.castAt or os.clock()

		local v418 = os.clock() - t37.castAt

		if (v52("stallOn") and v68(t3.stuckSecs, 40) or 120) < v418 then
			t37.castAt = nil
			t14.fire("RE/FishingRod/Reset")
			t8.add("Nothing bit for a while, casting again", "recast" .. t2.casts)
			v67("cast", 1.5)
		end

		return
	end

	if t37.lastCast and not t37.done and os.clock() - t37.lastCast < 3 then
		t37.note = "Waiting for the cast to land"

		return
	end

	if t20.state() == 9 then
		t37.done = true
		t37.nineAt = t37.nineAt or os.clock()

		if os.clock() - t37.nineAt < 3 then
			t37.note = "Catch finishing"

			return
		end
	else
		t37.nineAt = nil
	end

	local v419 = t37.cfg()

	if v65("cast", v419.castGap) then
		return
	end

	t37.cur = v419
	t37.note = "Casting (" .. t37.methodText() .. ")"

	if t34.ensure then
		t34.ensure()
	end

	local v420 = math.min(v419.power, 99)
	local v421 = t37.castByGame(v420, v419.instant)

	if v421 == nil and not t37.casted() then
		v421 = t37.castByHand(v420)
	end

	if not (v421 or t37.casted()) then
		v421 = t37.castByRemote(v420, v420 >= 93)
	end

	if v421 then
		t2.casts += 1
		t37.castAt = os.clock()
		t37.lastCast = os.clock()
		t37.done = false
		t37.note = "Casted"
	else
		t37.note = "Cast didn't go through, trying again"
		v67("cast", 2)
	end
end

local t42

t42 = {
	last = 0,
	spamming = false,
	stopAt = 0,
	handler = function(p72)
		if not t2.alive or not v323("autoShake") or not t37.fast() or t42.noHijack or v52("normalShake") then
			local LureShakeController = t14.ctrl("LureShakeController")

			if type(LureShakeController) == "table" and type(LureShakeController.StartMinigame) == "function" then
				return LureShakeController:StartMinigame(p72)
			end

			return nil
		end

		task.spawn(t42.spam, p72)
	end
}

do
	t42.hijack = function()
		if t42.hijacked then
			return
		end

		local Start = t14.net("RF/LureShake/Start")
		local Stop = t14.net("RE/LureShake/Stop")

		if Start and Stop then
			if t14.ctrl("LureShakeController") then
				t42.hijacked = true
				v55(Stop.OnClientEvent, function()
					t42.stopAt = os.clock()
				end)
				pcall(function()
					Start.OnClientInvoke = t42.handler
				end)

				return
			end
		end
	end
end

do
	t42.release = function()
		if not t42.hijacked then
			return
		end

		local Start = t14.net("RF/LureShake/Start")
		local LureShakeController = t14.ctrl("LureShakeController")

		if Start and type(LureShakeController) == "table" then
			pcall(function()
				Start.OnClientInvoke = function(p73)
					return LureShakeController:StartMinigame(p73)
				end
			end)
		end
	end
end

t42.spam = function(p74)
	local now = os.clock()

	t42.spamming = true

	local v429 = 0.25 / math.max(type(p74) == "table" and v68(p74.ShakeScale, 1) or 1, 0.1) + 0.04

	task.wait(v429 + 0.05)

	while t2.alive and v323("autoShake") and os.clock() - now < 25 and not (now <= t42.stopAt) and not t20.reeling() do
		t14.fire("RE/LureShake/Shake")
		t2.shakes += 1
		task.wait(v429 + math.random() * 0.03)
	end

	t42.spamming = false

	local now2 = os.clock()

	while os.clock() - now2 < 2 and not t20.reeling() do
		task.wait(0.1)
	end

	if t20.reeling() then
		t42.fails = 0

		return
	end

	if t20.state() <= 3 then
		t42.fails = (t42.fails or 0) + 1

		if t42.fails >= 2 then
			t42.noHijack = true
			t8.add("Quick shake didn't work here, using the normal shake buttons instead", "shakefallback")
		end
	end
end
t42.step = function()
	t42.hijack()

	if v323("autoShake") then
		if t20.shaking() then
			if t42.spamming then
				return
			end

			local cur = t37.cur or t37.cfg()

			if os.clock() - t42.last < cur.shakeGap then
				return
			end

			t42.last = os.clock()

			local v432 = false
			local shakeui = LocalPlayer.PlayerGui:FindFirstChild("shakeui")
			local safezone = shakeui and shakeui:FindFirstChild("safezone")

			if safezone and type(getconnections) == "function" then
				for _, descendant in ipairs(safezone:GetDescendants()) do
					if not descendant:IsA("GuiButton") then
						continue
					end

					local ok, result = pcall(getconnections, descendant.Activated)
					local ipairs_ = ipairs
					local v440 = ok and type(result) == "table" and result or {}

					for _, v in ipairs_(v440) do
						if type(v.Function) == "function" then
							task.spawn(pcall, v.Function)
							v432 = true
						end
					end

					if v432 then
						break
					end
				end
			end

			if not (v432 or cur.blatant or not v15) then
				if not UserInputService:GetFocusedTextBox() then
					v432 = pcall(function()
						v15:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
						task.wait(0.02)
						v15:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
					end)
				end
			end

			local v443 = cur.blatant and 0.05 or 0.27

			if not v432 or cur.blatant then
				if v443 <= os.clock() - (t42.remoteAt or 0) then
					t42.remoteAt = os.clock()
					t14.fire("RE/LureShake/Shake")
				end
			end

			t2.shakes += 1

			return
		end
	end
end

local t43

do
	local t44 = {
		names = function()
			local t45 = {}
			local keepNames = t3.keepNames or ""

			for match in tostring(keepNames):gmatch("[^,]+") do
				local v449 = match:gsub("^%s+", ""):gsub("%s+$", ""):lower()

				if v449 ~= "" then
					t45[v449] = true
				end
			end

			return t45
		end
	}

	t44.keep = function(p75)
		local v450 = t44.names()
		local keepRarities = type(t3.keepRarities) == "table" and t3.keepRarities

		keepRarities = keepRarities or {}

		if next(v450) == nil and next(keepRarities) == nil then
			return true
		end

		if v450[tostring(p75):lower()] then
			return true
		end

		return keepRarities[t17.rarity(p75)] == true
	end
	t44.skip = function(p76)
		local v452 = tostring(p76):lower()

		if v52("skipBloop") and v452:find("bloop", 1, true) then
			return true
		end

		if not v52("skipOn") then
			return false
		end

		local skipNames = t3.skipNames or ""

		for match in tostring(skipNames):gmatch("[^,]+") do
			local v455 = match:gsub("^%s+", ""):gsub("%s+$", ""):lower()

			if v455 == "" or not v452:find(v455, 1, true) then
				continue
			end

			return true
		end

		return (type(t3.skipRarities) == "table" and t3.skipRarities or {})[t17.rarity(p76)] == true
	end
	t43 = {
		cur = nil,
		seenAt = 0,
		done = false,
		fbSeen = nil,
		preview = function(p77)
			if type(p77) ~= "table" then
				return nil
			end

			if t43.pvFor == p77 and t43.pv and t43.pv.known then
				return t43.pv
			end

			local fish = p77.fish

			local function v457(p78)
				local attribute

				pcall(function()
					attribute = fish[p78]
				end)

				if attribute == nil and typeof(fish) == "Instance" then
					pcall(function()
						attribute = fish:GetAttribute(p78)
					end)
				end

				return attribute
			end

			local Name = v457("Name")

			if type(Name) ~= "string" then
				return nil
			end

			local Mutation = v457("Mutation")

			if Mutation == nil and type(p77.data) == "table" then
				Mutation = p77.data.Mutation or p77.data.mutation
			end

			local v461 = tonumber(v457("Weight"))
			local t46 = {
				name = Name,
				sub = {
					Weight = v461,
					Shiny = v457("Shiny") == true,
					Sparkling = v457("Sparkling") == true,
					Alpha = v457("Alpha") == true,
					Mutation = Mutation
				}
			}
			local pv = {
				it = t46,
				worth = t4.Value.of(t46),
				rarity = t17.rarity(Name),
				special = t46.sub.Shiny or t46.sub.Sparkling or t46.sub.Alpha,
				known = v461 ~= nil
			}

			t43.pv = pv
			t43.pvFor = p77

			return pv
		end,
		label = function(p79)
			local sub = p79.sub or {}
			local t47 = {}

			for _, v in ipairs({
				"Shiny",
				"Sparkling",
				"Alpha"
			}) do
				if sub[v] then
					table.insert(t47, v)
				end
			end

			if sub.Mutation then
				table.insert(t47, tostring(sub.Mutation))
			end

			table.insert(t47, tostring(p79.name))

			return table.concat(t47, " ")
		end
	}
	t43.isGuarded = function(p80)
		local v468

		if not v52("autoQuest") or not t4.QuestAuto.wantAt or not (os.clock() - t4.QuestAuto.wantAt < 60) then
			if not v52("guardOn") then
				return false
			end

			v468 = v68(t3.guardValue, 0)

			if v468 > 0 then
				return p80.worth >= v468
			end

			local v469 = p80.special == true or p80.it.sub.Mutation ~= nil

			return v469
		end

		if not t4.QuestAuto.perfect then
			if not t4.QuestAuto.fishWant or not t4.QuestAuto.fishWant[p80.it.name] then
				if not v52("guardOn") then
					return false
				end

				v468 = v68(t3.guardValue, 0)

				if v468 > 0 then
					return p80.worth >= v468
				end

				return p80.special == true or p80.it.sub.Mutation ~= nil
			end
		end

		return true
	end
	t43.valueOk = function(p81)
		if v52("keepSpecial") and p81.special then
			return true
		end

		if v52("keepNew") and t35.caught()[p81.it.name] == nil then
			return true
		end

		local v470 = v68(t3.valueMin, 0)

		return v470 <= 0 or p81.worth >= v470
	end
	t43.mutOk = function(p82, p83)
		local mutFilter = type(t3.mutFilter) == "table" and t3.mutFilter or {}

		if next(mutFilter) == nil then
			return true
		end

		local v472 = tostring(t3.mutFilterFish or "")

		if v472 ~= "" then
			local v473 = tostring(p83):lower()
			local v474 = false

			for match in v472:gmatch("[^,]+") do
				local v476 = match:gsub("^%s+", ""):gsub("%s+$", ""):lower()

				if v476 ~= "" and v473:find(v476, 1, true) then
					v474 = true
				end
			end

			if not v474 then
				return true
			end
		end

		local fish = p82.fish
		local Mutation

		if type(fish) == "table" then
			Mutation = fish.Mutation or type(fish.sub) == "table" and fish.sub.Mutation
		elseif typeof(fish) == "Instance" then
			Mutation = fish:GetAttribute("Mutation")
		end

		if Mutation == nil and type(p82.data) == "table" then
			Mutation = p82.data.Mutation or p82.data.mutation
		end

		return Mutation ~= nil and mutFilter[tostring(Mutation)] == true
	end
	t43.notes = function()
		local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
		local reel = PlayerGui and PlayerGui:FindFirstChild("reel")

		return reel and reel:FindFirstChild("noteContainer", true) or nil
	end
	t43.ariaRod = function()
		local v481 = t15.rodName()

		return v481 == "Pinion's Aria" or v481:find("Aria", 1, true) ~= nil
	end
	t43.method = function()
		if v52("ariaNotes") and t43.ariaRod() then
			return "play"
		end

		return t3.reelMethod == "Play The Minigame" and "play" or "instant"
	end
	t43.boost = function(p84)
		local v482 = v52("safeMode")
		local v483 = math.max(v68(t3.barBoost, 0), 0)
		local v484 = math.max(v68(t3.progBoost, 0), 0)
		local v485 = math.max(v68(t3.reelSpeed, 1), 1)

		if v482 then
			v483 = math.min(v483, 30)
			v484 = math.min(v484, 50)
			v485 = math.min(v485, 2)
		end

		pcall(function()
			if v483 > 0 then
				p84:AddModifier("barSize", "multiply", 1 + v483 / 100)
			end

			local v486 = (1 + v484 / 100) * v485

			if v486 > 1 then
				p84:AddModifier("progressefficiency", "multiply", v486)
			end

			if v52("noFail") then
				p84:AddModifier("progressLossMultiplier", "multiply", 0)

				if type(p84.core) == "table" then
					if type(p84.core.minigame) == "table" then
						p84.core.minigame.NoFail = true
					end
				end
			end
		end)
	end
	t43.streakCheck = function()
		t43.streakAt = t43.streakAt or math.random(5, 10)
		t43.hardAt = t43.hardAt or math.random(15, 25)

		local v487 = false
		local v488 = false

		if v52("streakBreaker") and t43.streakAt <= t2.streak then
			v487 = true
		end

		if v52("hardStreak") and t43.sinceLose and t43.hardAt <= t43.sinceLose then
			v488 = true
		end

		return v487, v488
	end
	t43.after = function(p85, p86)
		t37.done = true

		if p86 then
			t43.sinceLose = 0
			t43.hardAt = math.random(15, 25)
			t2.lostOnPurpose += 1
			t2.streak = 0

			return
		end

		t43.sinceLose = (t43.sinceLose or 0) + 1

		if p85 then
			t2.streak += 1
		else
			t2.streak = 0
			t43.streakAt = math.random(5, 10)
		end
	end
	t43.frame = function()
		local cur = t43.cur

		if not v323("autoReel") or t43.method() ~= "play" or type(cur) ~= "table" or not cur.active or t43.done then
			return
		end

		local v490 = v68(cur.fishPosition, 0.5)
		local now

		if t43.ncFor == cur then
			if os.clock() - (t43.ncAt or 0) > 0.5 then
				now = os.clock()
				t43.ncFor = cur
				t43.ncAt = now
				t43.nc = t43.notes()
			end
		else
			now = os.clock()
			t43.ncFor = cur
			t43.ncAt = now
			t43.nc = t43.notes()
		end

		local nc = t43.nc

		if nc and not nc.Parent then
			t43.nc = nil
			nc = nil
		end

		if nc then
			local v493
			local v494

			for _, child in ipairs(nc:GetChildren()) do
				if child:IsA("GuiObject") then
					local Scale = child.Position.Y.Scale

					if not v494 or v494 < Scale then
						v493 = child
						v494 = Scale
					end
				end
			end

			if not v493 then
				cur.barPosition = v490

				return
			end

			cur.barPosition = math.clamp(v493.Position.X.Scale, 0, 1)

			return
		end

		if t3.reelStyle == "Lock Bar On Fish" then
			cur.barPosition = v490

			return
		end

		local rod = type(cur.core) == "table" and cur.core.rod or nil

		if type(rod) ~= "table" then
			cur.barPosition = v490

			return
		end

		local v499 = v68(cur.barPosition, 0.5)
		local lastFish = t43.lastFish or v490

		t43.lastFish = v490

		local v501 = v490 + (v490 - lastFish) * 6 > v499 + v68(cur.barSize, 0.2) * 0.05

		if not v501 or rod.CurrentInputDirection == 1 then
			if not (v501 or rod.CurrentInputDirection == -1) then
				pcall(rod.InputEnded, rod)
			end
		else
			pcall(rod.InputBegan, rod)
		end
	end
	t43.step = function()
		if not v323("autoReel") then
			return
		end

		local ReelController = t14.ctrl("ReelController")
		local ActiveReel = ReelController and ReelController.ActiveReel

		if type(ActiveReel) ~= "table" or ActiveReel.mock then
			if t20.reeling() then
				t43.fbSeen = t43.fbSeen or os.clock()

				local v504 = os.clock() - t43.fbSeen

				if (t37.cur or t37.cfg()).reelDelay <= v504 then
					if not v65("reelfb", t37.fast() and 0.8 or 2.5) then
						t14.fire("RE/Reel/Finish", {
							e = 100,
							p = true,
							l = {},
							d = {}
						})
						t2.reels += 1
					end
				end
			else
				t43.fbSeen = nil
			end

			return
		end

		if t43.cur ~= ActiveReel then
			if t43.cur and t43.method() == "play" and not t43.done then
				t43.after(t43.cur.perfect == true, false)
			end

			local now = os.clock()

			t43.cur = ActiveReel
			t43.seenAt = now
			t43.done = false
			t43.ollie = false
			t43.boosted = false
			t43.guardChecked = false
			t43.guarded = false
		end

		if t43.done then
			return
		end

		if v52("autoOllie") and not t43.ollie and type(ActiveReel.data) == "table" and ActiveReel.data.OllieTreasure then
			t43.ollie = true
			task.delay(0.6, function()
				t14.fire("RE/Companion/OllieOtter/ClaimTreasure")
				t14.fire("RE/Companion/RequestMoodPhase", "Grab")
				t8.add("Grabbed Ollie Otter's treasure", "ollie" .. tostring(os.clock()))
			end)
		end

		local Name = typeof(ActiveReel.fish) == "Instance" and ActiveReel.fish.Name or type(ActiveReel.fish) == "table" and ActiveReel.fish.Name or nil
		local v507 = t43.preview(ActiveReel)

		if v507 and not t43.guardChecked and (v507.known or os.clock() - t43.seenAt > 1.2) then
			t43.guardChecked = true
			t43.guarded = t43.isGuarded(v507)

			if t43.guarded then
				t8.add("Hooked " .. t43.label(v507.it) .. " worth about " .. v76(v507.worth) .. ", making sure it gets caught", "guard" .. tostring(os.clock()))
				pcall(t4.Banner.show, v507.it, v507.rarity, v507.worth, true, "HOOKED")
			end
		end

		if t43.guarded then
			t43.lose = false
			t43.imperfect = false
		end

		if not t43.guarded and v52("valueFilterOn") and v507 and ActiveReel.active and (v507.known or os.clock() - t43.seenAt > 1.2) and not t43.valueOk(v507) then
			t43.done = true
			pcall(ActiveReel.EndMinigame, ActiveReel, false)
			t2.released += 1
			t37.done = true
			t8.add("Let a " .. t43.label(v507.it) .. " go (worth about " .. v76(v507.worth) .. ")", "valskip" .. t2.released)
			v67("cast", 0.6)

			return
		end

		if t43.guarded then
			Name = nil
		end

		if v52("mutFilterOn") and Name and ActiveReel.active and not t43.mutOk(ActiveReel, Name) then
			t43.done = true
			pcall(ActiveReel.EndMinigame, ActiveReel, false)
			t2.released += 1
			t37.done = true
			t8.add("Let a " .. tostring(Name) .. " go (wrong mutation)", "mutskip" .. t2.released)
			v67("cast", 0.6)

			return
		end

		if v52("filterOn") and Name and ActiveReel.active and not t44.keep(Name) then
			t43.done = true
			pcall(ActiveReel.EndMinigame, ActiveReel, false)
			t2.released += 1
			t8.add("Let a " .. tostring(Name) .. " go (not on your keep list)", "release" .. t2.released)
			t37.done = true
			v67("cast", 0.6)

			return
		end

		if Name and ActiveReel.active and t44.skip(Name) then
			t43.done = true
			pcall(ActiveReel.EndMinigame, ActiveReel, false)
			t2.released += 1
			t8.add("Skipped a " .. tostring(Name), "skip" .. t2.released)
			v67("cast", 0.6)

			return
		end

		if not ActiveReel.active and os.clock() - t43.seenAt < 6 then
			return
		end

		if not t43.startAt or t43.startFor ~= ActiveReel then
			t43.startAt = os.clock()
			t43.startFor = ActiveReel
			t43.c = t37.cfg()

			local v508, v509 = t43.streakCheck()

			t43.imperfect = v508
			t43.lose = v509

			if t43.guarded then
				t43.imperfect = false
				t43.lose = false
			end
		end

		if t43.lose and os.clock() - t43.startAt > 1.5 then
			t43.done = true
			pcall(ActiveReel.EndMinigame, ActiveReel, false)
			t43.after(false, true)
			t8.add("Let one fish get away on purpose so it looks human", "lose" .. t2.lostOnPurpose)
			v67("cast", 1)

			return
		end

		if t43.method() == "play" then
			if not t43.boosted then
				t43.boosted = true
				t43.boost(ActiveReel)

				if not t43.guarded and (t43.imperfect or math.random() * 100 < v68(t3.imperfect, 0)) then
					ActiveReel.perfect = false
				end
			end

			if os.clock() - t43.startAt > 90 then
				t43.done = true
				pcall(ActiveReel.EndMinigame, ActiveReel, true)
			end

			return
		end

		if os.clock() - t43.startAt < t43.c.reelDelay then
			return
		end

		t43.done = true

		local perfect = t43.c.perfectCatch and not t43.imperfect

		if perfect then
			perfect = t43.guarded

			if not perfect then
				perfect = math.random() * 100 >= v68(t3.imperfect, v52("safeMode") and 10 or 0)
			end
		end

		pcall(function()
			ActiveReel.perfect = perfect
			ActiveReel.progress = 100
		end)

		if t43.c.pause > 0 then
			v67("cast", t43.c.pause + 0.3)
		elseif t43.c.blatant then
			t2.tried.cast = nil
		end

		if not pcall(ActiveReel.EndMinigame, ActiveReel, true) then
			t14.fire("RE/Reel/Finish", {
				e = 100,
				p = perfect,
				l = {},
				d = {}
			})
		end

		t43.after(perfect, false)
		t2.reels += 1
	end
end

local t48

t48 = {
	anchored = false,
	step = function()
		local v512 = v82()
		local v513 = v323("freeze") and v323("autoFish") and not t21.busyWith and v512 ~= nil and not t4.Hands.paused()

		if not v513 or t48.anchored then
			if not v513 and t48.anchored then
				if v512 then
					v512.Anchored = false
				end

				t48.anchored = false
			end
		else
			v512.Anchored = true
			t48.anchored = true
		end
	end
}

local t49

t49 = {
	known = nil,
	weight = function(p87)
		return v68(type(p87.sub) == "table" and p87.sub.Weight, 0)
	end,
	mutation = function(p88)
		return type(p88.sub) == "table" and p88.sub.Mutation or nil
	end,
	label = function(p89)
		local v515 = t49.mutation(p89)
		local v516 = t49.weight(p89)

		return (v515 and tostring(v515) .. " " or "") .. tostring(p89.name) .. (v516 > 0 and " (" .. math.floor(v516 * 10) / 10 .. "kg)" or "")
	end
}

do
	t49.add = function(p90, p91)
		local v517 = tostring(p91.name)
		local v518 = t17.rarity(v517)

		t2.caught += 1
		t37.sinceSell += 1
		t2.rarity[v518] = (t2.rarity[v518] or 0) + 1

		local v519 = t4.Value.of(p91)

		t2.valueCaught = (t2.valueCaught or 0) + v519
		t2.lastCatch = t49.label(p91) .. " - " .. v518 .. (v519 > 0 and " (" .. v76(v519) .. " coins)" or "")
		t2.recent = t2.recent or {}
		table.insert(t2.recent, 1, os.date("%H:%M") .. "  " .. t2.lastCatch)
		table.insert(t2.history, 1, os.date("%H:%M:%S") .. "  " .. t2.lastCatch)

		while #t2.history > 300 do
			table.remove(t2.history)
		end

		while #t2.recent > 15 do
			table.remove(t2.recent)
		end

		t2.spots = t2.spots or {}
		pcall(function()
			local v520 = t36.zone()

			v520 = v520 or "Unknown"

			local v521 = t2.spots[v520] or {
				n = 0,
				value = 0,
				first = os.clock()
			}
			local v522 = t17.info(v517)

			v521.n += 1
			v521.value += v68(type(v522) == "table" and v522.Price, 0) * math.max(t49.weight(p91) / math.max(v68(type(v522) == "table" and v522.WeightPool and v522.WeightPool[1], 1), 1), 1)
			v521.last = os.clock()
			t2.spots[v520] = v521
		end)

		if t4.Goals then
			pcall(t4.Goals.check, p91, v518)
		end

		t2.lastCatchAt = os.clock()
		t2.mutations = t2.mutations or {}

		local v523 = t49.mutation(p91)

		if v523 then
			t2.mutations[tostring(v523)] = (t2.mutations[tostring(v523)] or 0) + 1
		end

		if type(p91.sub) == "table" then
			if p91.sub.Shiny then
				t2.shinies = (t2.shinies or 0) + 1
			end

			if p91.sub.Sparkling then
				t2.sparkles = (t2.sparkles or 0) + 1
			end
		end

		local v524 = t17.rank(v518)

		if not t2.best or t2.best.rank < v524 or v524 == t2.best.rank and t2.best.weight < t49.weight(p91) then
			t2.best = {
				rank = v524,
				weight = t49.weight(p91),
				text = t2.lastCatch
			}
		end

		t8.add("Caught " .. t2.lastCatch, "catch" .. t2.caught)
		pcall(t4.Feed.push, p91, v518, v519)
		pcall(t4.Summary.add, p91, v518, v519)
		pcall(t4.Banner.show, p91, v518, v519)

		if v52("catchAlerts") then
			local alertRarities = type(t3.alertRarities) == "table" and t3.alertRarities or {}

			if alertRarities[v518] or next(alertRarities) == nil and t49.mutation(p91) then
				v64("Nice Catch!", t49.label(p91) .. " (" .. v518 .. ")", "Success")

				if v52("catchSound") and t4.Bag then
					t4.Bag.ding()
				end
			end
		end

		if v52("hookCatch") then
			local hookRarities = type(t3.hookRarities) == "table" and t3.hookRarities or {}
			local v527 = t49.mutation(p91) ~= nil
			local v528 = v68(t3.hookValue, 0)

			if hookRarities[v518] or v52("hookMutated") and v527 or v528 > 0 and v528 <= t4.Value.of(p91) then
				task.spawn(t32.send, "Caught A " .. v518 .. " Fish", "**Fish:** " .. t49.label(p91) .. "\n**Rarity:** " .. v518 .. "\n**Worth:** " .. v76(t4.Value.of(p91)) .. " coins\n**Total Caught:** " .. t2.caught, 3718648, true)
			end
		end
	end
end

t49.step = function()
	local v529 = t15.inventory()

	if not t49.known then
		if next(v529) == nil then
			return
		end

		t49.known = {}

		for k, v in pairs(v529) do
			t49.known[k] = type(v) == "table" and type(v.sub) == "table" and v68(v.sub.Stack, 1) or 1
		end

		return
	end

	for k, v in pairs(v529) do
		if type(v) == "table" and v.name then
			local v534 = type(v.sub) == "table" and v68(v.sub.Stack, 1) or 1
			local v535 = t49.known[k]

			if v535 == nil or v535 < v534 then
				if t17.isFish(v.name) then
					local n2 = 1
					local min = math.min
					local v538 = v535 or 0

					for i = n2, min(v534 - v538, 5) do
						t49.add(k, v)
					end
				end
			end

			t49.known[k] = v534
		end
	end

	for k in pairs(t49.known) do
		if v529[k] == nil then
			t49.known[k] = nil
		end
	end
end

local t50

do
	t50 = {
		note = "Off",
		match = function(p92)
			if type(p92) ~= "table" or not p92.name or not t17.isFish(p92.name) then
				return false
			end

			if (type(t3.favRarities) == "table" and t3.favRarities or {})[t17.rarity(p92.name)] then
				return true
			end

			if v52("favMutated") and t49.mutation(p92) then
				return true
			end

			if v52("favShiny") and type(p92.sub) == "table" and (p92.sub.Shiny or p92.sub.Sparkling) then
				return true
			end

			local favMuts = type(t3.favMuts) == "table" and t3.favMuts or {}
			local v543 = t49.mutation(p92)

			if v543 and favMuts[tostring(v543)] then
				return true
			end

			local v544 = v68(t3.favValue, 0)

			if v544 > 0 and v544 <= t4.Value.of(p92) then
				return true
			end

			local v545 = v68(t3.favWeight, 0)

			return v545 > 0 and t49.weight(p92) >= v545
		end,
		step = function()
			if not v323("autoFav") then
				t50.note = "Off"

				return
			end

			for k, v in pairs(t15.inventory()) do
				if type(v) ~= "table" or type(v.sub) ~= "table" or v.sub.Favourited or not t50.match(v) or v65("fav:" .. tostring(k), 30) then
					continue
				end

				if t14.fire("RE/Backpack/Favourite", k, true) then
					t2.favourites += 1
					t50.note = "Favourited " .. t49.label(v)
					t8.add(t50.note, "fav" .. t2.favourites)
				end

				return
			end

			t50.note = "Watching your catches (" .. t2.favourites .. " favourited)"
		end
	}
end

local t51 = {
	note = "Off",
	lastAt = os.clock()
}

do
	t51.fishCount = function()
		local n3 = 0

		for _, v in pairs(t15.inventory()) do
			if type(v) == "table" and v.name and t17.isFish(v.name) and (type(v.sub) ~= "table" or not v.sub.Favourited) then
				if t51.allowed(v.name) then
					n3 += type(v.sub) == "table" and v68(v.sub.Stack, 1) or 1
				end
			end
		end

		return n3
	end
end

t51.allowed = function(p93)
	local sellRarities = type(t3.sellRarities) == "table" and t3.sellRarities or {}

	return next(sellRarities) == nil or sellRarities[t17.rarity(p93)] == true
end
t51.protect = function()
	local sellRarities = type(t3.sellRarities) == "table" and t3.sellRarities or {}
	local t52 = {}

	if next(sellRarities) == nil then
		return t52
	end

	for k, v in pairs(t15.inventory()) do
		if type(v) == "table" and v.name then
			if type(v.sub) == "table" and not v.sub.Favourited and t17.isFish(v.name) and not sellRarities[t17.rarity(v.name)] and t14.fire("RE/Backpack/Favourite", k, true) then
				table.insert(t52, k)
			end
		end
	end

	if #t52 > 0 then
		task.wait(0.6)
	end

	return t52
end

do
	t51.unprotect = function(p94)
		local v557, v558, v559 = ipairs(p94)
		local v560 = geniter(v557, v558, v559)
		local v561 = table.pack(v560())

		if v561[1] then
			local v562 = v561[3]

			while true do
				t14.fire("RE/Backpack/Favourite", v562, false)
				task.wait(0.03)

				local v563 = table.pack(v560())

				if not v563[1] then
					break
				end

				v562 = v563[3]
			end
		end
	end
end

do
	t51.walkTo = function(p95)
		local HumanoidRootPart = p95 and (p95:FindFirstChild("HumanoidRootPart") or p95)
		local v565 = HumanoidRootPart and t21.posOf(HumanoidRootPart)
		local v566 = v82()
		local v567 = v84()

		if not v565 or not v566 or not v567 then
			return false
		end

		local Magnitude = (v565 - v566.Position).Magnitude

		if v68(t3.walkRange, 300) < Magnitude then
			return false
		end

		v567:MoveTo(v565)

		local now = os.clock()

		while os.clock() - now < 15 and (v82().Position - v565).Magnitude > 8 do
			task.wait(0.2)
		end

		return (v82().Position - v565).Magnitude <= 10
	end
end

t51.now = function(p96)
	if t21.busyWith then
		return false, "busy"
	end

	t21.busyWith = "selling"

	local ok, result = pcall(t51.protect)

	if not ok then
		result = {}
	end

	local v572 = t15.coins()
	local u573 = false

	pcall(function()
		local v574 = v82()
		local CFrame_ = v574 and v574.CFrame

		t14.fire("RE/FishingRod/Reset")

		if v52("sellAnywhere") then
			local selleverything, v577 = t14.invoke("selleverything", 15)

			u573 = selleverything and v577 ~= false and v577 ~= nil
		end

		if not u573 and v52("sellShady") then
			local v578 = t23.npc(nil, "Shady")

			if v578 then
				t23.goNpc(v578)
				task.wait(0.8)
				u573 = t14.invoke("ShadySellAll", 15)
				task.wait(0.4)

				if t22.pos and v52("useSpot") then
					t22.back()
				elseif CFrame_ then
					t21.tp(CFrame_.Position)
				end
			end
		end

		if not u573 then
			local Merchants = t23.npc("Merchants") or t23.npc(nil, "Merchant")

			if Merchants then
				if not v52("sellWalk") or not t51.walkTo(Merchants) then
					t23.goNpc(Merchants)
				end

				task.wait(0.8)
				u573 = t14.invoke("SellAll", 15)
				task.wait(0.4)

				if t22.pos and v52("useSpot") then
					t22.back()
				elseif CFrame_ then
					t21.tp(CFrame_.Position)
					pcall(function()
						v82().CFrame = CFrame_
					end)
				end
			end
		end
	end)
	pcall(t51.unprotect, result)
	t21.busyWith = nil
	t51.lastAt = os.clock()
	t37.sinceSell = 0
	task.wait(0.6)

	local v580 = t15.coins() - v572

	if u573 then
		t2.sells += 1
		pcall(t4.SellLog.add, v580)
		t51.note = "Sold your fish" .. (v580 > 0 and " for " .. v76(v580) .. " coins" or "")
		t8.add(t51.note, "sell" .. t2.sells)

		if v52("hookSell") then
			task.spawn(t32.send, "Sold Fish", "**Earned:** " .. v76(v580) .. " coins\n**Coins Now:** " .. v76(t15.coins()), 2278750, false)
		end
	else
		t51.note = "Couldn't reach a merchant"
	end

	if p96 then
		v64("Sell", t51.note, u573 and "Success" or "Warning")
	end

	return u573
end

do
	t51.step = function()
		if not v323("autoSell") then
			t51.note = "Off"

			return
		end

		local v581 = v68(t3.sellEvery, 50)
		local v582 = v68(t3.sellMins, 0)
		local v583 = v68(t3.sellWorth, 0)
		local v584 = t51.fishCount()
		local v585 = v581 > 0 and v584 >= v581 or v582 > 0 and os.clock() - t51.lastAt >= v582 * 60

		if v585 or v583 > 0 and v584 > 0 and t4.Value.sellable() >= v583 then
			if t20.reeling() or t20.shaking() or v65("autosell", 20) then
				return
			end

			t51.now(false)

			return
		end

		local t53 = {}

		if v581 > 0 then
			table.insert(t53, v584 .. "/" .. v581 .. " fish")
		end

		if v582 > 0 then
			table.insert(t53, "in " .. v70(math.max(v582 * 60 - (os.clock() - t51.lastAt), 0)))
		end

		if v583 > 0 then
			table.insert(t53, v76(t4.Value.sellable()) .. "/" .. v76(v583) .. " coins")
		end

		t51.note = #t53 > 0 and "Next sell: " .. table.concat(t53, " | ") or "Set when to sell below"
	end
end

local t54

do
	t54 = {
		note = "Off",
		best = function()
			local rods = t14.lib("rods") or {}
			local v589
			local v590
			local v591, v592, v593 = ipairs(t15.ownedRods())
			local v594 = geniter(v591, v592, v593)
			local v595 = table.pack(v594())

			if v595[1] then
				local v596 = v595[3]

				while true do
					local v597 = rods[v596]

					if type(v597) ~= "table" then
						local v598 = table.pack(v594())

						if not v598[1] then
							break
						end

						v596 = v598[3]

						continue
					end

					local v599 = v68(v597.Luck, 0) + v68(v597.LureSpeed, 0) * 0.5 + v68(v597.Resilience, 0) * 0.2

					if not v590 or v590 < v599 then
						v589 = v596
						v590 = v599
					end

					local v600 = table.pack(v594())

					if not v600[1] then
						break
					end

					v596 = v600[3]
				end
			end

			return v589
		end,
		step = function()
			if not t20.reeling() then
				if not (t20.shaking() or t21.busyWith) then
					local rodPick
					local DayNight = t4.DayNight and t4.DayNight.rod()

					if DayNight then
						rodPick = DayNight
					elseif v52("bestRod") then
						rodPick = t54.best()
					elseif v52("autoEquipRod") and type(t3.rodPick) == "string" and t3.rodPick ~= "" then
						rodPick = t3.rodPick
					end

					if rodPick and t15.rodName() ~= rodPick and not v65("equiprod", 8) then
						t14.fire("RE/FishingRod/Reset")

						if t14.invoke("RF/Rod/Equip", 10, rodPick) then
							t8.add("Equipped " .. rodPick, "rod" .. rodPick)
						end
					end

					if v52("autoBait") and type(t3.baitPick) == "string" and t3.baitPick ~= "" and t15.baitName() ~= t3.baitPick and not v65("equipbait", 8) and t14.fire("RE/Bait/Equip", t3.baitPick) then
						t8.add("Equipped " .. t3.baitPick .. " bait", "bait" .. t3.baitPick)
					end

					return
				end
			end
		end
	}
end

local t55

t55 = {
	note = "Off",
	owned = function()
		local t56 = {}
		local t57 = {}

		for _, v in pairs(t15.inventory()) do
			if type(v) == "table" and type(v.name) == "string" then
				if v.name:find("Totem") and not t56[v.name] then
					t56[v.name] = true
					table.insert(t57, v.name)
				end
			end
		end

		local Backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
		local children = Backpack and Backpack:GetChildren() or {}

		for _, child in ipairs(children) do
			if child:IsA("Tool") then
				if child.Name:find("Totem") and not t56[child.Name] then
					t56[child.Name] = true
					table.insert(t57, child.Name)
				end
			end
		end

		return v100(t57)
	end,
	night = function()
		local ClockTime = Lighting.ClockTime

		return ClockTime >= 18 or ClockTime < 6
	end,
	use = function(p97)
		if not (t21.busyWith or t20.reeling()) then
			if not t20.shaking() then
				t21.busyWith = "using a totem"

				local v613 = false

				local function v614()
					local v615 = v81()
					local v616 = v615 and v615:FindFirstChild(p97)

					return v616 and v616:IsA("Tool") and v616 or nil
				end

				t14.fire("RE/FishingRod/Reset")

				local Backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
				local v618 = Backpack and Backpack:FindFirstChild(p97)
				local v619 = v84()

				if v618 and v618:IsA("Tool") and v619 then
					pcall(v619.EquipTool, v619, v618)
				else
					for k, v in pairs(t15.inventory()) do
						if type(v) == "table" and v.name == p97 then
							t14.fire("RE/Backpack/Equip", k)

							break
						end
					end
				end

				local now = os.clock()

				while os.clock() - now < 3 and not v614() do
					task.wait(0.1)
				end

				local v623 = v614()

				if v623 then
					pcall(v623.Activate, v623)
					v613 = true
					task.wait(1.5)
				end

				if v619 then
					pcall(v619.UnequipTools, v619)
				end

				t21.busyWith = nil

				if v613 then
					t2.totems += 1
					t55.note = "Used " .. p97
					t8.add(t55.note, "totem" .. t2.totems)
				end

				return v613
			end
		end

		return false
	end
}

do
	t55.keepTime = function()
		local keepTime = t3.keepTime

		if keepTime ~= "Day" and keepTime ~= "Night" then
			return false
		end

		local world = ReplicatedStorage:FindFirstChild("world")
		local cycle = world and world:FindFirstChild("cycle")
		local Value = cycle and cycle:IsA("ValueBase") and cycle.Value
		local v628 = tostring(Value or "")

		if v628 == "" or v628 == keepTime or v65("sundial", 90) then
			return false
		end

		for _, v in ipairs(t55.owned()) do
			if not v:find("Sundial") then
				continue
			end

			if not t55.use(v) then
				continue
			end

			t8.add("Used a Sundial Totem to make it " .. keepTime, "sundial" .. tostring(os.clock()))

			return true
		end

		return false
	end
end

do
	local function step()
		if t55.keepTime() then
			return
		end

		if not v52("autoTotems") then
			t55.note = "Off"

			return
		end

		local totemPicks = type(t3.totemPicks) == "table" and t3.totemPicks or {}
		local v633 = v96(t55.owned())

		for k in pairs(totemPicks) do
			if not v633[k] or k:find("Aurora") ~= nil and v52("auroraNight") and not t55.night() or v65("totem:" .. k) then
				continue
			end

			if t55.use(k) then
				v67("totem:" .. k, math.max(v68(t3.totemMins, 15), 1) * 60)
			else
				v67("totem:" .. k, 30)
			end

			return
		end

		t55.note = next(totemPicks) and "Waiting for the next totem" or "Pick your totems"
	end

	t55.step = step
end

local t58

do
	t58 = {
		note = "Off",
		list = function()
			local t59 = {}
			local world = workspace:FindFirstChild("world")

			for _, v in ipairs({
				"chests",
				"ActiveChestsFolder"
			}) do
				local v640 = world and world:FindFirstChild(v)
				local ipairs_ = ipairs
				local descendants = v640 and v640:GetDescendants() or {}

				for _, descendant in ipairs_(descendants) do
					if (descendant:IsA("Model") or descendant:IsA("BasePart")) and descendant:GetAttribute("id") ~= nil then
						table.insert(t59, descendant)
					end
				end
			end

			return t59
		end,
		step = function()
			if not v52("autoChests") then
				t58.note = "Off"

				return
			end

			if t21.busyWith or t20.reeling() or t20.shaking() or v65("chest", 3) then
				return
			end

			local v645 = t58.list()[1]

			if not v645 then
				t58.note = "Looking for treasure chests (" .. t2.chests .. " opened)"

				return
			end

			local v646 = t21.posOf(v645)

			if not v646 then
				return
			end

			local attribute = v645:GetAttribute("id")

			if v65("chestid:" .. tostring(attribute), 60) then
				return
			end

			t21.busyWith = "opening a chest"

			local v648 = v82()
			local CFrame_ = v648 and v648.CFrame

			t14.fire("RE/FishingRod/Reset")
			t21.tp(v646 + Vector3.new(0, 4, 0))
			task.wait(0.5)

			local ProximityPrompt = v645:FindFirstChildWhichIsA("ProximityPrompt", true)

			if ProximityPrompt then
				if type(fireproximityprompt) == "function" then
					pcall(fireproximityprompt, ProximityPrompt)
				end
			end

			t14.fire("open_treasure", attribute)
			task.wait(0.6)

			if t22.pos and v52("useSpot") then
				t22.back()
			elseif CFrame_ then
				t21.tp(CFrame_.Position)
			end

			t21.busyWith = nil
			t2.chests += 1
			t58.note = "Opened a treasure chest (" .. t2.chests .. " total)"
			t8.add(t58.note, "chest" .. t2.chests)
		end
	}
end

local t60, t61, t62

do
	local t63 = {
		cache = {}
	}

	t63.module = function(p98)
		if t63.cache[p98] ~= nil then
			return t63.cache[p98] or nil
		end

		local v655, v656, v657 = ipairs(ReplicatedStorage:GetDescendants())
		local v658 = geniter(v655, v656, v657)
		local v659 = table.pack(v658())

		if v659[1] then
			local v660 = v659[3]

			while not v660:IsA("ModuleScript") or v660.Name ~= p98 do
				local v661 = table.pack(v658())

				if not v661[1] then
					t63.cache[p98] = false

					return nil
				end

				v660 = v661[3]
			end

			t63.cache[p98] = v660

			return v660
		else
			t63.cache[p98] = false
		end

		return nil
	end
	t60 = {
		pressed = setmetatable({}, {
			__mode = "k"
		})
	}
	t60.step = function()
		if not v52("autoRodGames") or type(getconnections) ~= "function" then
			return
		end

		local reel = LocalPlayer.PlayerGui:FindFirstChild("reel")

		if not reel then
			return
		end

		for _, descendant in ipairs(reel:GetDescendants()) do
			if descendant:IsA("GuiButton") and descendant.Visible then
				if t60.pressed[descendant] then
					if os.clock() - t60.pressed[descendant] < 0.3 then
						continue
					end
				end

				local v665 = true
				local Parent = descendant.Parent

				while Parent and Parent ~= reel do
					if not Parent:IsA("GuiObject") or Parent.Visible then
						Parent = Parent.Parent
					else
						v665 = false

						break
					end
				end

				if v665 then
					t60.pressed[descendant] = os.clock()

					local v667, v668, v669 = ipairs({
						descendant.Activated,
						descendant.MouseButton1Click,
						descendant.MouseButton1Down
					})
					local v670 = geniter(v667, v668, v669)
					local v671 = table.pack(v670())

					if v671[1] then
						local v672 = v671[3]

						while true do
							local ok, result = pcall(getconnections, v672)
							local ipairs_ = ipairs
							local v676 = ok

							v676 = v676 and type(result) == "table" and result or {}

							for _, v in ipairs_(v676) do
								if type(v.Function) == "function" then
									task.spawn(pcall, v.Function)
								end
							end

							local v679 = table.pack(v670())

							if not v679[1] then
								break
							end

							v672 = v679[3]
						end
					end
				end
			end
		end
	end
	t61 = {
		idx = 0,
		note = "Off",
		list = function()
			local v680 = (t14.lib("rods") or {})[t15.rodName()]
			local t64 = {}

			if type(v680) == "table" and type(v680.Modes) == "table" then
				for k in pairs(v680.Modes) do
					table.insert(t64, tostring(k))
				end
			end

			return v100(t64)
		end,
		current = function()
			local v683 = t15.data()
			local v684 = v683 and type(v683.Rods) == "table" and v683.Rods[t15.rodName()]

			return type(v684) == "table" and v684.mode or nil
		end,
		set = function(p99)
			if not p99 then
				return false
			end

			local ChangeMode, v686 = t14.invoke("RF/Rod/ChangeMode", 10, t15.rodName(), p99)

			if not ChangeMode or v686 == false then
				return false
			end

			t2.modeSwaps += 1
			t8.add("Rod mode set to " .. p99, "mode" .. t2.modeSwaps)

			return true
		end,
		step = function()
			if not v52("autoModes") then
				t61.note = "Off"

				return
			end

			local modePicks = type(t3.modePicks) == "table" and t3.modePicks or {}
			local t65 = {}

			for _, v in ipairs(t61.list()) do
				if modePicks[v] then
					table.insert(t65, v)
				end
			end

			if #t65 == 0 then
				t61.note = "Pick the modes to rotate (your rod has " .. #t61.list() .. " modes)"

				return
			end

			if t20.reeling() or v65("modeswap") then
				t61.note = "Using " .. tostring(t61.current() or "?") .. " mode"

				return
			end

			t61.idx = t61.idx % #t65 + 1

			local v691 = t65[t61.idx]

			if v691 == t61.current() and #t65 > 1 then
				t61.idx = t61.idx % #t65 + 1
				v691 = t65[t61.idx]
			end

			t61.set(v691)
			v67("modeswap", math.max(v68(t3.modeMins, 10), 1) * 60)
			t61.note = "Switched to " .. v691 .. " mode"
		end
	}
	t62 = {
		list = function()
			local v692 = t15.data()
			local RodSkins = v692 and v692.RodSkins or {}
			local RodSkinUtils = t63.module("RodSkinUtils")
			local v695 = RodSkinUtils and t14.require(RodSkinUtils, "RodSkinUtils")

			if type(v695) == "table" and type(v695.getUnlockedSkinsForRod) == "function" then
				local ok, result = pcall(v695.getUnlockedSkinsForRod, RodSkins, t15.rodName())

				if ok and type(result) == "table" then
					local v698 = v91(result)

					if #v698 > 0 then
						return v100(v698)
					end
				end
			end

			return v100(v91(RodSkins))
		end
	}
end

local t66 = {
	list = function()
		local t67 = {}
		local t68 = {}
		local Boats = t15.folder("Boats")
		local children = Boats and Boats:GetChildren() or {}

		for _, child in ipairs(children) do
			if not (child.Name == "Random Boat" or t68[child.Name]) then
				t68[child.Name] = true
				table.insert(t67, child.Name)
			end
		end

		if #t67 > 0 then
			return v100(t67)
		end

		local v706 = t15.data()
		local Boats2 = v706 and (v706.Boats or v706.Vessels or v706.OwnedBoats)

		if type(Boats2) == "table" then
			for k, v in pairs(Boats2) do
				if type(k) == "string" and v then
					table.insert(t67, k)
				elseif type(v) == "string" then
					table.insert(t67, v)
				end
			end
		end

		return v100(t67)
	end
}
local t69 = {
	note = "Off"
}

do
	t69.step = function()
		if not v52("autoCrab") then
			t69.note = "Off"

			return
		end

		if v65("crab", 4) then
			return
		end

		local v711 = t15.data()
		local CrabCages = v711 and v711.CrabCages
		local n4 = 0
		local n5 = 0
		local v715 = type(CrabCages) == "table" and CrabCages or {}

		for k, v in pairs(v715) do
			if type(v) == "table" then
				if v.s == 2 then
					n5 += 1

					if not v65("crabid:" .. tostring(k), 15) then
						local Claim, v719 = t14.invoke("RF/CrabCage/Claim", 10, k)

						if Claim and v719 then
							t2.crabs += 1
							t8.add("Claimed a crab cage", "crab" .. t2.crabs)
						end

						break
					end
				else
					n4 += 1
				end
			end
		end

		t69.note = "Cages Waiting: " .. n4 .. " | Ready: " .. n5 .. " | Claimed: " .. t2.crabs
	end
end

local t70

t70 = {
	prompts = setmetatable({}, {
		__mode = "k"
	}),
	note = "Off",
	scanned = false,
	WORDS = {
		"collect",
		"pick up",
		"pickup",
		"take",
		"grab",
		"loot",
		"claim",
		"gather"
	},
	track = function(p100)
		if p100:IsA("ProximityPrompt") then
			local v721 = tostring(p100.ActionText):lower()

			for _, word in ipairs(t70.WORDS) do
				local v724 = tostring(p100.ObjectText):lower()

				if not v721:find(word, 1, true) or v721:find("buy", 1, true) or v721:find("$", 1, true) or v721:find("robux", 1, true) or v724:find("robux", 1, true) or v724:find("r$", 1, true) then
					continue
				end

				t70.prompts[p100] = true

				return
			end
		end
	end
}

do
	t70.scan = function()
		if t70.scanned then
			return
		end

		t70.scanned = true
		task.spawn(function()
			local descendants = workspace:GetDescendants()

			for i, descendant in ipairs(descendants) do
				t70.track(descendant)

				if i % 1500 == 0 then
					task.wait()
				end
			end
		end)
		v55(workspace.DescendantAdded, t70.track)
	end
end

t70.step = function()
	if not v52("autoItems") then
		t70.note = "Off"

		return
	end

	t70.scan()

	if t21.busyWith or t20.reeling() or t20.shaking() or v65("itemgrab", 2) then
		return
	end

	local v728 = v82()

	if not v728 then
		return
	end

	local v729
	local v730
	local v731
	local v732 = v68(t3.itemDist, 1500)

	for k in pairs(t70.prompts) do
		if k.Parent then
			if k.Enabled and t70.wanted(k) and not v65("item:" .. k:GetFullName()) then
				local v734 = t21.posOf(k.Parent)

				if v734 then
					local Magnitude = (v734 - v728.Position).Magnitude

					if Magnitude <= v732 and (not v730 or Magnitude < v730) then
						v729 = k
						v730 = Magnitude
						v731 = v734
					end
				end
			end
		end
	end

	if not v729 then
		t70.note = "Looking for items to pick up (" .. t2.items .. " so far)"

		return
	end

	v67("item:" .. v729:GetFullName(), 45)
	t21.busyWith = "picking up an item"

	local CFrame_ = v728.CFrame

	t14.fire("RE/FishingRod/Reset")
	t21.tp(v731 + Vector3.new(0, 3, 0))
	task.wait(0.35)

	if type(fireproximityprompt) == "function" then
		pcall(fireproximityprompt, v729)
	else
		pcall(function()
			v729:InputHoldBegin()
			task.wait((v729.HoldDuration or 0) + 0.1)
			v729:InputHoldEnd()
		end)
	end

	task.wait(0.4)

	if t22.pos and v52("useSpot") then
		t22.back()
	else
		t21.tp(CFrame_.Position)
	end

	t21.busyWith = nil
	t2.items += 1
	t70.note = "Picked up " .. tostring(v729.ObjectText ~= "" and v729.ObjectText or v729.ActionText) .. " (" .. t2.items .. " so far)"
	t8.add(t70.note, "item" .. t2.items)
end

local t71 = {
	cache = nil,
	at = 0
}

do
	t71.all = function()
		if t71.cache and os.clock() - t71.at < 20 then
			return t71.cache
		end

		local cache = {}

		local function v739(p101)
			if p101:IsA("Model") then
				if p101:FindFirstChildOfClass("Humanoid") and p101 ~= v81() and not Players:GetPlayerFromCharacter(p101) then
					local v740 = cache[p101.Name] or {}

					table.insert(v740, p101)
					cache[p101.Name] = v740
				end
			end
		end

		local world = workspace:FindFirstChild("world")
		local ipairs_, descendants

		if world then
			local npcs = world:FindFirstChild("npcs")

			ipairs_ = ipairs

			local ok = not npcs

			if not ok then
				descendants = npcs:GetDescendants()
				ok = not descendants
			end

			if ok then
				descendants = {}
			end
		else
			ipairs_ = ipairs
			descendants = {}
		end

		for _, descendant in ipairs_(descendants) do
			v739(descendant)
		end

		for _, v in ipairs(game:GetService("CollectionService"):GetTagged("NewNpc")) do
			if v:IsDescendantOf(workspace) then
				v739(v)
			end
		end

		local now = os.clock()

		t71.cache = cache
		t71.at = now

		return cache
	end
end

t71.names = function()
	local t72 = {}

	for k in pairs(t71.all()) do
		table.insert(t72, k)
	end

	return v100(t72)
end
t71.go = function(p102)
	local v753 = t23.fixes().npc[p102]

	if v753 then
		return t21.tp(v753)
	end

	local v754 = t71.all()[p102]

	if not v754 then
		return false
	end

	local v755 = v82()
	local v756
	local v757

	for _, v in ipairs(v754) do
		if v.Parent then
			local v760 = t21.posOf(v:FindFirstChild("HumanoidRootPart") or v)
			local Magnitude = v760 and v755 and (v760 - v755.Position).Magnitude or 0

			if v760 and (not v757 or Magnitude < v757) then
				v756 = v
				v757 = Magnitude
			end
		end
	end

	return t23.goNpc(v756)
end

local t73

t73 = {
	file = "NEOX HUB/Fisch_Spots.json",
	spots = nil,
	load = function()
		if t73.spots then
			return t73.spots
		end

		t73.spots = {}
		pcall(function()
			if type(isfile) == "function" and isfile(t73.file) then
				local v763 = v88(readfile(t73.file))
				local pairs_ = pairs
				local v765 = v763 or {}

				for k, v in pairs_(v765) do
					if type(v) == "table" and #v == 3 then
						t73.spots[k] = Vector3.new(v[1], v[2], v[3])
					end
				end
			end
		end)

		return t73.spots
	end,
	write = function()
		pcall(function()
			if type(writefile) ~= "function" then
				return
			end

			if type(isfolder) == "function" and type(makefolder) == "function" then
				if not isfolder("NEOX HUB") then
					makefolder("NEOX HUB")
				end
			end

			local t74 = {}

			for k, v in pairs(t73.load()) do
				t74[k] = {
					v.X,
					v.Y,
					v.Z
				}
			end

			writefile(t73.file, HttpService:JSONEncode(t74))
		end)
	end
}

do
	t73.names = function()
		local t75 = {}

		for k in pairs(t73.load()) do
			table.insert(t75, k)
		end

		return v100(t75)
	end
end

local t76

t76 = {
	val = function(p103)
		local world = ReplicatedStorage:FindFirstChild("world")
		local v775 = world and world:FindFirstChild(p103)

		return v775 and v775:IsA("ValueBase") and v775.Value or nil
	end,
	text = function()
		local function v776(p104)
			local v777 = v68(t76.val(p104), 1)

			return v777 ~= 1 and "x" .. v777 or "Normal"
		end

		local v779 = tostring(t76.val("weather") or "?")
		local v780 = tostring(t76.val("cycle") or "?")
		local season = t76.val("season")
		local v782 = "Weather: " .. v779 .. " | Time: " .. v780 .. " | Season: " .. tostring(season or "?")
		local v783 = "Server Event: " .. tostring(t76.val("event") or "None") .. " | Admin Event: " .. tostring(t76.val("admin_event") or "None")
		local v784 = "Server Luck: " .. v776("luck_Server") .. " | Mutation Luck: " .. v776("luck_Mutation") .. " | Shiny Luck: " .. v776("luck_Shiny")
		local v785 = v776("multiple_XP")
		local v786 = v68(t76.val("totemInUse"), 0) > 0 and "Yes" or "No"
		local v787 = t76.val("meteor_active") == true and "Yes" or "No"
		local t77 = {
			v782,
			v783,
			v784,
			"XP Boost: " .. v785 .. " | Totem Active: " .. v786 .. " | Meteor Shower: " .. v787
		}

		return table.concat(t77, "\n")
	end
}

do
	t76.weathers = function()
		return {
			"Clear",
			"Rain",
			"Windy",
			"Foggy",
			"Eclipse",
			"Aurora Borealis",
			"Blizzard",
			"Snow",
			"Hail",
			"Starfall",
			"Fog",
			"Storm"
		}
	end
end

local t78 = {
	known = nil,
	last = "None yet",
	weather = nil,
	event = nil
}

do
	t78.alert = function(p105, p106)
		t78.last = p106

		if v52("seaAlerts") then
			v64(p105, p106, "Warning")
		end

		if v52("hookSea") then
			task.spawn(t32.send, p105, p106, 16347926, true)
		end

		t8.add(p106, "sea" .. p106)
	end
end

do
	t78.isEventPool = function(p107)
		return t78.baseline ~= nil and not t78.baseline[p107]
	end
end

t78.step = function()
	if not t78.baseline then
		t78.baseline = {}

		for _, v in ipairs(t23.pools()) do
			t78.baseline[v.Name] = true
		end
	end

	local known = {}

	for _, v in ipairs(t23.pools()) do
		known[v.Name] = true
	end

	if t78.known then
		for k in pairs(known) do
			if not t78.known[k] then
				t78.alert("Sea Event", k .. " just showed up!")
			end
		end

		t78.known = known
	else
		t78.known = known
	end

	local event = tostring(t76.val("event") or "None")

	if t78.event and event ~= t78.event and event ~= "None" then
		t78.alert("Server Event", event .. " started!")
	end

	t78.event = event

	local weather = tostring(t76.val("weather") or "")

	if t78.weather and weather ~= t78.weather and v52("weatherAlerts") then
		local weatherPicks = type(t3.weatherPicks) == "table" and t3.weatherPicks or {}

		if next(weatherPicks) == nil or weatherPicks[weather] then
			v64("Weather", "Weather changed to " .. weather, "Info")
		end
	end

	t78.weather = weather
end

local t79 = {
	note = "Off",
	landing = nil,
	hooked = false
}

do
	t79.hook = function()
		if t79.hooked then
			return
		end

		local Spawn = t14.net("RE/Meteor/Spawn")

		if not Spawn then
			return
		end

		t79.hooked = true
		v55(Spawn.OnClientEvent, function(p108, p109)
			if typeof(p108) == "Vector3" then
				t79.landing = {
					pos = p108,
					at = tonumber(p109) or workspace:GetServerTimeNow(),
					seen = os.clock()
				}

				if v52("autoMeteor") then
					t8.add("A meteor is falling, going to grab it when it lands", "meteorfall" .. tostring(os.clock()))
				end
			end
		end)
	end
end

t79.list = function()
	local t80 = {}

	for _, v in ipairs(game:GetService("CollectionService"):GetTagged("MeteorItem")) do
		table.insert(t80, v)
	end

	local active = workspace:FindFirstChild("active")
	local meteorItems = active and active:FindFirstChild("meteorItems")
	local children = meteorItems and meteorItems:GetChildren() or {}

	for _, child in ipairs(children) do
		table.insert(t80, child)
	end

	return t80
end
t79.step = function()
	t79.hook()

	if not v52("autoMeteor") then
		t79.note = "Off"

		return
	end

	if not t21.busyWith then
		if not (t20.reeling() or t20.shaking() or v65("meteor", 2)) then
			local landing = t79.landing

			if landing and os.clock() - landing.seen > 120 then
				t79.landing = nil
				landing = nil
			end

			local v809 = t79.list()

			if #v809 == 0 and landing then
				if landing.at + 3 <= workspace:GetServerTimeNow() and not v65("meteorgo", 20) then
					local v810 = v82()

					if v810 then
						if (v810.Position - landing.pos).Magnitude > 60 then
							t21.busyWith = "checking a meteor crater"
							t14.fire("RE/FishingRod/Reset")

							local CFrame_ = v810.CFrame

							t21.tp(landing.pos + Vector3.new(0, 6, 0))
							task.wait(1.5)
							v809 = t79.list()

							if #v809 == 0 then
								t21.tp(CFrame_.Position)
							end

							t21.busyWith = nil
						end
					end
				end
			end

			for _, v in ipairs(v809) do
				local ProximityPrompt = v:FindFirstChildWhichIsA("ProximityPrompt", true)
				local v815 = t21.posOf(v)

				if not ProximityPrompt or not ProximityPrompt.Enabled or not v815 then
					continue
				end

				if v65("meteor:" .. v:GetDebugId(), 20) then
					continue
				end

				t21.busyWith = "grabbing a meteor"

				local v816 = v82()
				local CFrame_ = v816 and v816.CFrame

				t14.fire("RE/FishingRod/Reset")
				t21.tp(v815 + Vector3.new(0, 3, 0))
				task.wait(0.35)

				if type(fireproximityprompt) == "function" then
					pcall(fireproximityprompt, ProximityPrompt)
				end

				task.wait(0.4)

				if t22.pos and v52("useSpot") then
					t22.back()
				elseif CFrame_ then
					t21.tp(CFrame_.Position)
				end

				t21.busyWith = nil
				t79.note = "Grabbed a meteor item"
				t8.add(t79.note, "meteor" .. tostring(os.clock()))

				return
			end

			t79.landing = nil
			t79.note = t76.val("meteor_active") == true and "Meteor shower is on, looking for meteors" or "Waiting for a meteor to fall (it goes there by itself)"

			return
		end
	end
end

local t81

t81 = {
	folder = function()
		local v819 = t15.stats()
		local Parent = v819 and v819.Parent

		return Parent and Parent:FindFirstChild("Quests") or nil
	end,
	text = function()
		local v821 = t81.folder()
		local t82 = {}
		local children = v821 and v821:GetChildren() or {}

		for _, child in ipairs(children) do
			local t83 = {}

			for _, child2 in ipairs(child:GetChildren()) do
				if child2:IsA("ValueBase") then
					local attribute = child2:GetAttribute("Goal") or child2:GetAttribute("Max") or child2:GetAttribute("Required") or child2:GetAttribute("Amount")

					table.insert(t83, child2.Name .. " " .. tostring(child2.Value) .. (attribute and "/" .. tostring(attribute) or ""))
				end
			end

			table.insert(t82, child.Name .. (#t83 > 0 and ": " .. table.concat(t83, ", ") or ""))

			if #t82 >= 12 then
				break
			end
		end

		return #t82 > 0 and table.concat(t82, "\n") or "No active quests"
	end
}

local t84

t84 = {
	list = {},
	need = {},
	hooked = false,
	hook = function()
		if t84.hooked then
			return
		end

		t84.hooked = true

		local SendData = t14.net("RE/Angler/SendData")

		if SendData then
			v55(SendData.OnClientEvent, function(p110)
				if type(p110) == "table" then
					t84.list = {}

					for _, v in pairs(p110) do
						if type(v) == "table" and v.UID then
							table.insert(t84.list, {
								name = tostring(v.npcName or "Angler"),
								uid = v.UID
							})
						end
					end
				end
			end)
		end
	end
}

do
	t84.npcs = function()
		local t85 = {}
		local t86 = {}

		for _, v in ipairs(t84.list) do
			t86[v.uid] = true
			table.insert(t85, v)
		end

		for _, v in ipairs(game:GetService("CollectionService"):GetTagged("NewNpc")) do
			if v:GetAttribute("NpcType") == "Angler" and v:GetAttribute("UID") and not t86[v:GetAttribute("UID")] then
				t86[v:GetAttribute("UID")] = true
				table.insert(t85, {
					name = v.Name,
					uid = v:GetAttribute("UID"),
					model = v
				})
			end
		end

		return t85
	end
end

t84.text = function()
	t84.hook()

	local t87 = {}

	for _, v in pairs(t15.inventory()) do
		if type(v) == "table" and v.name then
			t87[v.name] = true
		end
	end

	local t88 = {}

	for _, v in ipairs(t84.npcs()) do
		local v846 = t84.need[v.uid]

		if not v846 or os.clock() - v846.at > 60 then
			v846 = {
				at = os.clock(),
				fish = v846 and v846.fish or nil
			}
			t84.need[v.uid] = v846
			task.spawn(function()
				local GetNeeded, v848 = t14.invoke("RF/Angler/GetNeeded", 8, v.uid)

				if GetNeeded and type(v848) == "string" then
					v846.fish = v848

					return
				end
			end)
		end

		local fish = v846.fish
		local insert = table.insert
		local v851 = t88
		local name = v.name
		local v853 = fish

		if v853 then
			v853 = fish .. " (" .. t17.rarity(fish) .. ")" .. (t87[fish] and " - You have it!" or "")
		end

		insert(v851, name .. ": " .. (v853 or "Checking..."))
	end

	local v854 = #t88 > 0 and table.concat(t88, "\n") or "No anglers nearby right now"

	return v854
end

local t89 = {
	owned = function(p111)
		local v856 = t15.data()
		local v857 = v856 and v856[p111]
		local t90 = {}
		local t91 = {}

		local function v860(p112)
			if type(p112) == "string" then
				if not (p112 == "" or t91[p112]) then
					t91[p112] = true
					table.insert(t90, p112)
				end
			end
		end

		if type(v857) == "table" then
			for k, v in pairs(v857) do
				if type(k) == "string" and v ~= false and v ~= nil then
					v860(k)
				elseif type(v) == "string" then
					v860(v)
				elseif type(v) == "table" and type(v.Name) == "string" then
					v860(v.Name)
				end
			end
		end

		local v863 = t15.folder(p111)
		local children = v863 and v863:GetChildren() or {}

		for _, child in ipairs(children) do
			v860(child.Name)
		end

		return v100(t90)
	end,
	libNames = function(p113)
		local v867 = t14.lib(p113)
		local t92 = {}

		if type(v867) == "table" then
			for k, v in pairs(v867) do
				if type(k) == "string" and type(v) == "table" then
					table.insert(t92, k)
				end
			end
		end

		return v100(t92)
	end
}
local t93 = {
	value = nil,
	at = 0
}

do
	t93.get = function()
		if os.clock() - t93.at > 15 then
			t93.at = os.clock()
			task.spawn(function()
				local PreviewSellAll, v873 = t14.invoke("PreviewSellAll", 10, false)

				if PreviewSellAll and tonumber(v873) then
					t93.value = tonumber(v873)
				end
			end)
		end

		return t93.value
	end
end

do
	t93.text = function()
		local v874 = t93.get()

		return v874 and v76(v874) .. " coins" or "Checking..."
	end
end

local t94 = {
	note = "Off",
	held = function()
		local InventoryController = t14.ctrl("InventoryController")
		local EquippedItemId = InventoryController and InventoryController.EquippedItemId

		if not EquippedItemId then
			return nil
		end

		local v878 = t15.inventory()[EquippedItemId]

		return type(v878) == "table" and v878 or nil, EquippedItemId
	end,
	done = function(p114)
		if type(p114) ~= "table" or type(p114.sub) ~= "table" then
			return false
		end

		local v879 = v68(t3.appraiseWorth, 0)

		if v879 > 0 and v879 <= t4.Value.of(p114) then
			return true
		end

		local v880 = v68(t3.appraiseWeight, 0)

		if v880 > 0 and v880 <= t49.weight(p114) then
			return true
		end

		local appraiseMuts = type(t3.appraiseMuts) == "table" and t3.appraiseMuts or {}

		if next(appraiseMuts) then
			return p114.sub.Mutation ~= nil and appraiseMuts[tostring(p114.sub.Mutation)] == true
		end

		local appraiseFor = t3.appraiseFor or "Mutation"

		if appraiseFor == "Shiny" then
			return p114.sub.Shiny == true
		end

		if appraiseFor == "Sparkling" then
			return p114.sub.Sparkling == true
		end

		if appraiseFor == "Shiny Or Sparkling" then
			return p114.sub.Shiny == true or p114.sub.Sparkling == true
		end

		return p114.sub.Mutation ~= nil
	end
}

do
	t94.step = function()
		if not v52("autoAppraise") then
			t94.note = "Off"
			t94.startCoins = nil

			return
		end

		if v65("appraise", math.max(v68(t3.appraiseGap, 1), 0.3)) then
			return
		end

		if v68(t3.appraiseKeep, 0) > 0 and t15.coins() < v68(t3.appraiseKeep, 0) then
			t94.note = "Stopped, you're below your coin limit"

			return
		end

		t94.startCoins = t94.startCoins or t15.coins()

		local v883 = v68(t3.appraiseBudget, 0)

		if v883 > 0 then
			if v883 <= t94.startCoins - t15.coins() then
				t94.note = "Stopped, you spent your budget of " .. v76(v883)
				t3.autoAppraise = false
				t94.startCoins = nil
				pcall(function()
					t5.els.AutoAppraise:Set(false)
				end)

				return
			end
		end

		local v884 = t94.held()

		if not v884 then
			t94.note = "Hold the fish you want to appraise"

			return
		end

		if t94.done(v884) then
			t94.note = "Done! " .. t49.label(v884)
			t3.autoAppraise = false
			pcall(function()
				t5.els.AutoAppraise:Set(false)
			end)
			v64("Appraise", "Got it: " .. t49.label(v884), "Success")

			return
		end

		t94.note = t94.once() and "Appraising " .. tostring(v884.name) .. "..." or "Appraise didn't go through (needs the Appraise Anywhere pass and coins)"
	end
end

local t95

t95 = {
	savedZoom = nil,
	hud = {},
	step = function()
		if not (v52("fullSpeedFishing") or v52("zoomOut") or v52("hideGameUi") or t95.savedZoom or next(t95.hud) ~= nil) then
			return
		end

		local v886 = v81()

		if v52("fullSpeedFishing") and v886 then
			if v886:GetAttribute("FishingWalkSpeed") ~= nil then
				v886:SetAttribute("FishingWalkSpeed", nil)
			end

			if v886:GetAttribute("FishingJumpPower") ~= nil then
				v886:SetAttribute("FishingJumpPower", nil)
			end
		end

		if v52("zoomOut") then
			t95.savedZoom = t95.savedZoom or LocalPlayer.CameraMaxZoomDistance
			LocalPlayer.CameraMaxZoomDistance = 2000
		elseif t95.savedZoom then
			LocalPlayer.CameraMaxZoomDistance = t95.savedZoom
			t95.savedZoom = nil
		end

		local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

		for _, v in ipairs({
			"hud",
			"backpack"
		}) do
			local v890 = PlayerGui and PlayerGui:FindFirstChild(v)

			if v890 then
				if v890:IsA("ScreenGui") then
					if v52("hideGameUi") then
						if t95.hud[v890] == nil then
							t95.hud[v890] = v890.Enabled
						end

						v890.Enabled = false
					elseif t95.hud[v890] ~= nil then
						v890.Enabled = t95.hud[v890]
						t95.hud[v890] = nil
					end
				end
			end
		end
	end
}

local t96 = {
	target = nil
}

do
	t96.set = function(p115)
		local v892 = p115 and Players:FindFirstChild(p115)
		local Humanoid = v892 and v892.Character and v892.Character:FindFirstChildOfClass("Humanoid")

		if Humanoid then
			workspace.CurrentCamera.CameraSubject = Humanoid
			t96.target = p115

			return true
		end

		local v894 = v84()

		if v894 then
			workspace.CurrentCamera.CameraSubject = v894
		end

		t96.target = nil

		return false
	end
end

local t97

t97 = {
	list = {},
	refresh = function()
		local GetServerList, v897 = t14.invoke("RF/ServerBrowser/GetServerList", 15)

		if GetServerList and type(v897) == "table" then
			local list = {}

			for _, v in pairs(v897) do
				if type(v) == "table" and v.j and v.j ~= game.JobId then
					table.insert(list, v)
				end
			end

			table.sort(list, function(p116, p117)
				return v68(p116.c, 0) > v68(p117.c, 0)
			end)
			t97.list = list
		end

		return t97.list
	end
}

do
	t97.label = function(p118)
		local t = p118.t and v70(os.time() - v68(p118.t, os.time())) or "?"

		return tostring(p118.r or "?") .. " | " .. tostring(p118.c or "?") .. "/" .. tostring(p118.m or "?") .. " players | " .. t .. " old | " .. tostring(p118.j):sub(1, 6)
	end
end

do
	t97.labels = function()
		local t98 = {}

		for _, v in ipairs(t97.list) do
			table.insert(t98, t97.label(v))
		end

		return t98
	end
end

t97.join = function(p119)
	for _, v in ipairs(t97.list) do
		if t97.label(v) == p119 then
			return t14.invoke("RF/ServerBrowser/JoinServer", 15, v.j)
		end
	end

	return false
end
t97.pick = function(p120)
	local v907

	for _, v in ipairs(t97.list) do
		local v910 = v68(v.c, 0)

		if v910 < v68(v.m, 0) then
			if not v907 then
				v907 = v
			elseif p120 == "most" and v68(v907.c, 0) < v910 then
				v907 = v
			elseif p120 == "least" and v910 < v68(v907.c, 0) and v910 > 0 then
				v907 = v
			end
		end
	end

	if v907 then
		return t14.invoke("RF/ServerBrowser/JoinServer", 15, v907.j)
	end

	return false
end

local t99

t99 = {
	note = "Off",
	totems = function()
		local totemcrafting = t14.lib("totemcrafting")

		totemcrafting = totemcrafting or {}

		local t100 = {}

		for k in pairs(totemcrafting) do
			if type(k) == "string" then
				table.insert(t100, k)
			end
		end

		return v100(t100)
	end,
	step = function()
		if not v52("autoCraftTotem") then
			t99.note = "Off"

			return
		end

		if type(t3.craftTotem) ~= "string" or t3.craftTotem == "" then
			t99.note = "Pick a totem to craft"

			return
		end

		if v65("crafttotem", 30) then
			return
		end

		t14.fire("RE/TotemCrafting/ClaimCraft")
		task.wait(0.5)
		t14.fire("RE/TotemCrafting/StartCraft", t3.craftTotem)
		t99.note = "Crafting " .. t3.craftTotem .. " (claims it when it's done)"
	end
}

local t101

do
	t101 = {
		items = {},
		bought = {},
		note = "Open the Daily Shop once so the script can see today's items",
		hooked = false,
		name = function(p121, p122)
			if type(p122) == "table" then
				return tostring(p122.Name or p122.name or p122.Item or p122.item or p122.Id or p121)
			end

			return tostring(p122 or p121)
		end,
		hook = function()
			if t101.hooked then
				return
			end

			t101.hooked = true

			local ReplicateItems = t14.net("RE/DailyShop/ReplicateItems")

			if ReplicateItems then
				v55(ReplicateItems.OnClientEvent, function(p123)
					if type(p123) == "table" then
						t101.items = p123
						t101.note = "Got today's items"
					end
				end)
			end
		end,
		text = function()
			t101.hook()

			local t102 = { t101.note }

			for k, item in pairs(t101.items) do
				local Price = type(item) == "table" and (item.Price or item.price or item.Cost) or nil

				table.insert(t102, t101.name(k, item) .. (Price and " - " .. v76(Price) or ""))
			end

			return table.concat(t102, "\n")
		end,
		step = function()
			t101.hook()

			if not v52("autoShop") or v65("shopbuy", 3) then
				return
			end

			local t103 = {}
			local shopWant = t3.shopWant or ""

			for match in tostring(shopWant):gmatch("[^,]+") do
				local v924 = match:gsub("^%s+", ""):gsub("%s+$", ""):lower()

				if v924 ~= "" then
					t103[v924] = true
				end
			end

			if next(t103) == nil then
				return
			end

			for k, item in pairs(t101.items) do
				local v927 = type(item) == "table"

				if v927 then
					v927 = item.ProductId or item.Robux

					if not v927 then
						v927 = tostring(item.Currency or ""):lower() == "robux"
					end
				end

				local v928 = t101.name(k, item)

				if v927 or not t103[v928:lower()] or t101.bought[k] then
					continue
				end

				t101.bought[k] = true
				t14.fire("RE/DailyShop/Purchase", k)
				t8.add("Bought " .. v928 .. " from the Daily Shop", "shop" .. tostring(k))

				return
			end
		end
	}
end

local t104

t104 = {
	lines = {},
	hooked = false,
	EVENTS = {
		"Megalodon",
		"Kraken",
		"Scylla",
		"Pliosaur",
		"Great White",
		"Whale Shark",
		"Orca",
		"Leviathan",
		"Mosslurker",
		"Phantom",
		"Bloop",
		"Aurora",
		"Meteor",
		"Starfall",
		"Migration",
		"Hunt",
		"Soul Scourge",
		"Sunken Chest",
		"Abaia"
	},
	add = function(p124)
		if type(p124) == "string" then
			if p124 ~= "" then
				local v930 = p124:gsub("<[^>]+>", "")

				if t104.lines[1] then
					if t104.lines[1]:sub(8) == v930 then
						return
					end
				end

				table.insert(t104.lines, 1, os.date("%H:%M") .. "  " .. v930)

				local eventWords, v932

				if not v52("fishWatchOn") then
					while #t104.lines > 10 do
						table.remove(t104.lines)
					end

					if v52("eventNotify") then
						eventWords = type(t3.eventWords) == "table" and t3.eventWords or {}
						v932 = v930:lower()

						for k in pairs(eventWords) do
							if v932:find(k:lower(), 1, true) then
								v64("Sea Event", v930, "Warning")

								if v52("hookSea") then
									task.spawn(t32.send, "Sea Event", v930, 16347926, true)
								end

								break
							end
						end
					end
				elseif tostring(t3.fishWatch or "") == "" then
					while #t104.lines > 10 do
						table.remove(t104.lines)
					end

					if v52("eventNotify") then
						eventWords = type(t3.eventWords) == "table" and t3.eventWords or {}
						v932 = v930:lower()

						for k in pairs(eventWords) do
							if v932:find(k:lower(), 1, true) then
								v64("Sea Event", v930, "Warning")

								if v52("hookSea") then
									task.spawn(t32.send, "Sea Event", v930, 16347926, true)
								end

								break
							end
						end
					end
				else
					local v935 = v930:lower()

					for match in tostring(t3.fishWatch):gmatch("[^,]+") do
						local v937 = match:gsub("^%s+", ""):gsub("%s+$", ""):lower()

						if v937 ~= "" and v935:find(v937, 1, true) then
							v64("Fish Watch", v930, "Warning")

							if v52("hookSea") then
								task.spawn(t32.send, "Fish Watch", v930, 16096779, true)
							end

							break
						end
					end

					while #t104.lines > 10 do
						table.remove(t104.lines)
					end

					if v52("eventNotify") then
						eventWords = type(t3.eventWords) == "table" and t3.eventWords or {}
						v932 = v930:lower()

						for k in pairs(eventWords) do
							if v932:find(k:lower(), 1, true) then
								v64("Sea Event", v930, "Warning")

								if v52("hookSea") then
									task.spawn(t32.send, "Sea Event", v930, 16347926, true)
								end

								break
							end
						end
					end
				end

				return
			end
		end
	end,
	hook = function()
		if t104.hooked then
			return
		end

		t104.hooked = true

		local function v939(...)
			for _, v in ipairs({ ... }) do
				if type(v) == "string" and #v > 3 then
					t104.add(v)

					return
				end

				if type(v) ~= "table" then
					continue
				end

				local text = v.text or v.Text or v.message or v.Message

				if type(text) ~= "string" then
					continue
				end

				t104.add(text)

				return
			end
		end

		for _, v in ipairs({
			"anno_serverEvent",
			"anno_server_chat",
			"anno_thought_big",
			"notification",
			"anno_top",
			"anno_persistent"
		}) do
			local v945 = t14.ev(v)

			if v945 and v945:IsA("RemoteEvent") then
				v55(v945.OnClientEvent, v939)
			end
		end

		for _, v in ipairs({
			"RE/Notification",
			"RE/FancyNotification"
		}) do
			local v948 = t14.net(v)

			if v948 then
				v55(v948.OnClientEvent, v939)
			end
		end
	end
}

do
	t104.text = function()
		t104.hook()

		return #t104.lines > 0 and table.concat(t104.lines, "\n") or "Waiting for the game to announce something..."
	end
end

local t105

t105 = {
	armed = nil,
	note = "Ready",
	hooked = false,
	items = function()
		if t105.cache and os.clock() - t105.cacheAt < 2 then
			return t105.cache
		end

		local cache = {}
		local world = workspace:FindFirstChild("world")
		local interactables = world and world:FindFirstChild("interactables")
		local descendants = interactables and interactables:GetDescendants() or {}

		for _, descendant in ipairs(descendants) do
			if descendant:IsA("ProximityPrompt") then
				if tostring(descendant.ActionText):find("^View") then
					local ObjectText = descendant.ObjectText ~= "" and descendant.ObjectText or descendant.Parent and descendant.Parent.Name or "?"

					cache[ObjectText] = {
						name = ObjectText,
						price = tonumber((tostring(descendant.ActionText):match("%[([%d,]+)") or ""):gsub(",", ""), 10),
						prompt = descendant
					}
				end
			end
		end

		local now = os.clock()

		t105.cache = cache
		t105.cacheAt = now

		return cache
	end
}

do
	t105.names = function(p125)
		local t106 = {}
		local rods = t14.lib("rods") or {}

		for k in pairs(t105.items()) do
			local v961 = rods[k] ~= nil

			if p125 == nil or p125 == "rod" and v961 or p125 == "item" and not v961 then
				table.insert(t106, k)
			end
		end

		return v100(t106)
	end
end

t105.hook = function()
	if t105.hooked then
		return
	end

	t105.hooked = true

	local prompt = t14.ev("prompt")

	if prompt then
		v55(prompt.OnClientEvent, function(p126, p127, p128, p129)
			local armed = t105.armed

			if not armed or tostring(p126) ~= armed.name then
				return
			end

			t105.armed = nil
			task.wait(0.15)

			if p126 == "Aurora Totem" then
				t14.invoke("RF/AuroraTotem/Purchase", 10, armed.amount)
			else
				t14.fire("purchase", p126, p128, p129, armed.amount)
			end

			armed.done = true
			task.delay(0.3, function()
				local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
				local over = PlayerGui and PlayerGui:FindFirstChild("over")
				local prompt2 = over and over:FindFirstChild("prompt")

				if prompt2 then
					prompt2:Destroy()
				end

				for _, v in ipairs({
					"hud",
					"backpack"
				}) do
					local v969 = PlayerGui and PlayerGui:FindFirstChild(v)

					if v969 and v969:IsA("ScreenGui") then
						v969.Enabled = true
					end
				end
			end)
		end)

		return
	end
end
t105.go = function(p130, p131)
	t105.hook()

	local v970 = t105.items()[p130]

	if not v970 then
		return false, "That item isn't loaded, go closer to its shop"
	end

	local v971 = math.max(math.floor(v68(p131, 1)), 1)

	if v970.price and v970.price > 0 then
		local v972 = math.floor((t15.coins() - math.max(v68(t3.coinReserve, 0), 0)) / v970.price)

		if v972 < 1 then
			local v973 = false
			local v974 = v68(t3.coinReserve, 0) > 0 and "That would take you under your Coin Reserve" or "Not enough coins"

			return v973, v974
		end

		v971 = math.min(v971, v972)
	end

	if t21.busyWith then
		return false, "Busy"
	end

	t21.busyWith = "buying " .. p130

	local v975 = v82()
	local CFrame_ = v975 and v975.CFrame
	local v977 = t21.posOf(v970.prompt.Parent)

	if v977 then
		t21.tp(v977 + Vector3.new(0, 3, 0))
		task.wait(0.4)
	end

	local v978 = t105.count(p130)
	local v979 = t15.coins()
	local armed = {
		name = p130,
		amount = math.max(math.floor(v68(v971, 1)), 1)
	}

	t105.armed = armed

	if type(fireproximityprompt) == "function" then
		pcall(fireproximityprompt, v970.prompt)

		local now = os.clock()

		while not armed.done and os.clock() - now < 4 do
			task.wait(0.1)
		end
	else
		pcall(function()
			v970.prompt:InputHoldBegin()
			task.wait((v970.prompt.HoldDuration or 0) + 0.1)
			v970.prompt:InputHoldEnd()
		end)

		local now = os.clock()

		while not armed.done and os.clock() - now < 4 do
			task.wait(0.1)
		end
	end

	t105.armed = nil
	task.wait(0.4)

	if CFrame_ then
		t21.tp(CFrame_.Position)
	end

	t21.busyWith = nil

	if not armed.done then
		return false, "The shop didn't answer"
	end

	task.wait(0.6)

	if not (t105.count(p130) <= v978) or not (v979 <= t15.coins()) then
		t8.add("Bought " .. armed.amount .. "x " .. p130, "buy" .. p130 .. tostring(os.clock()))
		t105.note = "Bought " .. armed.amount .. "x " .. p130

		return true
	end

	t105.note = "Buying " .. p130 .. " didn't go through"

	return false, "The buy didn't go through"
end

do
	t105.count = function(p132)
		local n6 = 0

		for _, v in pairs(t15.inventory()) do
			if type(v) == "table" and v.name == p132 then
				n6 += type(v.sub) == "table" and v68(v.sub.Stack, 1) or 1
			end
		end

		return n6
	end
end

t105.allRods = function()
	local v986 = v96(t15.ownedRods())
	local t107 = {}

	for k, v in pairs(t105.items()) do
		if (t14.lib("rods") or {})[k] and not v986[k] and v.price and v.price <= t15.coins() then
			table.insert(t107, v)
		end
	end

	table.sort(t107, function(p133, p134)
		return p133.price < p134.price
	end)

	local n7 = 0

	for _, v in ipairs(t107) do
		if v.price <= t15.coins() and t105.go(v.name, 1) then
			n7 += 1
			task.wait(1)
		end
	end

	return n7
end
t105.step = function()
	t105.hook()

	if not v52("autoBuyItems") or t21.busyWith or t20.reeling() or t20.shaking() or v65("autobuyitem", 6) then
		return
	end

	local v993 = math.max(math.floor(v68(t3.keepCount, 5)), 1)
	local buyPicks = type(t3.buyPicks) == "table" and t3.buyPicks or {}

	for k in pairs(buyPicks) do
		local v996 = t105.count(k)

		if v996 < v993 and not v65("buyfail:" .. k) then
			local v997, v998 = t105.go(k, v993 - v996)

			if not v997 then
				v67("buyfail:" .. k, 120)

				if v52("buyStopFail") and v998 ~= "Busy" then
					t3.autoBuyItems = false
					pcall(function()
						t5.els.AutoBuyItems:Set(false)
					end)
					v64("Auto Buy", "Stopped: couldn't buy " .. k .. " (" .. tostring(v998) .. ")", "Warning")
				end
			end

			return
		end
	end
end

local t108

t108 = {
	results = {},
	default = {
		"CARBON",
		"MerryFischmas3",
		"ImFreezing",
		"MerryChristmas"
	},
	list = function()
		local t109 = {}
		local t110 = {}

		local function v1002(p135)
			local v1003 = p135:gsub("^%s+", ""):gsub("%s+$", "")

			if not (v1003 == "" or t110[v1003:lower()]) then
				t110[v1003:lower()] = true
				table.insert(t109, v1003)
			end
		end

		local v1004, v1005, v1006 = ipairs(t108.default)

		for _, v in v1004, v1005, v1006 do
			v1002(v)
		end

		local v1009, v1010, v1011 = tostring(t3.codesExtra or ""):gmatch("[^,]+")
		local v1012 = geniter(v1009, v1010, v1011)
		local v1013 = table.pack(v1012())

		if v1013[1] then
			local v1014 = v1013[2]

			while true do
				v1002(v1014)

				local v1015 = table.pack(v1012())

				if not v1015[1] then
					break
				end

				v1014 = v1015[2]
			end
		end

		return t109
	end,
	redeemAll = function()
		local runcode = t14.ev("runcode")

		if not runcode then
			return 0
		end

		local n8 = 0

		for _, v in ipairs(t108.list()) do
			local v1020 = #t104.lines

			pcall(runcode.FireServer, runcode, v)
			n8 += 1
			task.wait(1.2)
			t108.results[v] = v1020 < #t104.lines and t104.lines[1]:sub(8) or "Sent"
		end

		return n8
	end
}

do
	t108.text = function()
		local t111 = {}
		local v1022, v1023, v1024 = ipairs(t108.list())
		local v1025 = geniter(v1022, v1023, v1024)
		local v1026 = table.pack(v1025())

		if v1026[1] then
			local v1027 = v1026[3]

			while true do
				table.insert(t111, v1027 .. ": " .. tostring(t108.results[v1027] or "Not tried yet"))

				local v1028 = table.pack(v1025())

				if not v1028[1] then
					break
				end

				v1027 = v1028[3]
			end
		end

		return table.concat(t111, "\n")
	end
end

local t112

t112 = {
	note = "Off",
	owned = function()
		local t113 = {}
		local t114 = {}

		for _, v in pairs(t15.inventory()) do
			if type(v) == "table" and v.name and not t113[v.name] then
				local v1034 = t17.info(v.name)

				if v1034 and v1034.IsCrate then
					t113[v.name] = true
					table.insert(t114, v.name)
				end
			end
		end

		return v100(t114)
	end,
	confirm = function()
		if type(getconnections) ~= "function" then
			return false
		end

		local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
		local over = PlayerGui and PlayerGui:FindFirstChild("over")
		local prompt = over and over:FindFirstChild("prompt")

		if not prompt or not prompt:FindFirstChild("confirm") then
			return false
		end

		local title = prompt:FindFirstChild("title")

		if title then
			if tostring(title.Text):find("Crate") then
				local amount = prompt:FindFirstChild("amount")

				if amount and amount:IsA("TextBox") then
					amount.Text = "1000"
				end

				task.wait(0.1)

				local ok, result = pcall(getconnections, prompt.confirm.Activated)
				local ipairs_ = ipairs
				local v1043 = ok and type(result) == "table" and result or {}

				for _, v in ipairs_(v1043) do
					if type(v.Function) == "function" then
						pcall(v.Function)
					end
				end

				return true
			end
		end

		return false
	end,
	step = function()
		if not v52("autoCrates") then
			t112.note = "Off"

			return
		end

		if t112.confirm() then
			t112.note = "Opening crates"

			return
		end

		if t21.busyWith or t20.reeling() or t20.shaking() or v65("crate", 4) then
			return
		end

		local cratePicks = type(t3.cratePicks) == "table" and t3.cratePicks or {}

		for k, v in pairs(t15.inventory()) do
			if type(v) ~= "table" or not cratePicks[v.name] or type(v.sub) == "table" and v.sub.Favourited then
				continue
			end

			t14.fire("RE/FishingRod/Reset")
			t14.fire("RE/Backpack/Equip", k)
			task.wait(0.6)

			local v1049 = v81()
			local VName = v1049 and v1049:FindFirstChild(v.name)

			if VName and VName:IsA("Tool") then
				pcall(VName.Activate, VName)
			end

			task.wait(0.8)
			t112.confirm()
			t112.note = "Opened " .. v.name

			return
		end

		t112.note = "No picked crates in your inventory"
	end
}

local t115

t115 = {
	idx = 0,
	at = 0,
	note = "Off",
	next = function()
		local v1052 = t23.names()

		if #v1052 == 0 then
			return false
		end

		t115.idx = t115.idx % #v1052 + 1
		t115.at = os.clock()
		t115.note = "At " .. v1052[t115.idx] .. " (" .. t115.idx .. "/" .. #v1052 .. ")"

		return t23.go(v1052[t115.idx])
	end,
	step = function()
		if not v52("islandHop") then
			t115.note = "Off"

			return
		end

		if t21.busyWith or t20.reeling() then
			return
		end

		local v1053 = os.clock() - t115.at

		if math.max(v68(t3.hopSecs, 60), 5) <= v1053 then
			t115.next()
		end
	end
}

local t116

t116 = {
	side = "A",
	at = 0,
	note = "Off",
	step = function()
		if not v52("rodSwap") then
			t116.note = "Off"

			return
		end

		local swapRodA = t3.swapRodA
		local swapRodB = t3.swapRodB

		if type(swapRodA) ~= "string" or type(swapRodB) ~= "string" then
			t116.note = "Pick both rods"

			return
		end

		if t20.reeling() or t20.shaking() then
			return
		end

		local v1057 = t116.side == "A" and swapRodA or swapRodB
		local v1058 = t116.side == "A" and v68(t3.swapMinsA, 30) or v68(t3.swapMinsB, 30)

		if not (t15.rodName() == v1057 or v65("swapequip", 8)) then
			t14.fire("RE/FishingRod/Reset")
			t14.invoke("RF/Rod/Equip", 10, v1057)
			t116.at = t116.at > 0 and t116.at or os.clock()
		end

		if t116.at == 0 then
			t116.at = os.clock()
		end

		local v1059 = v1058 * 60 - (os.clock() - t116.at)

		if v1059 <= 0 then
			if t116.side == "B" and v52("swapOnce") then
				t116.note = "Staying on " .. v1057

				return
			end
		end

		if v1059 <= 0 then
			t116.side = t116.side == "A" and "B" or "A"
			t116.at = os.clock()
			v67("swapequip", 0)
			t2.tried.swapequip = nil
			v1059 = 0
		end

		t116.note = "Using " .. v1057 .. " for " .. v70(math.max(v1059, 0)) .. " more"
	end
}

local t117

t117 = {
	note = "Off",
	placeSet = nil,
	setup = function(p136)
		if not t23.go(p136) then
			return false
		end

		task.wait(1.2)

		local v1061 = v82()

		if not v1061 then
			return false
		end

		local v1062 = t35.findWater(v1061.Position)

		if v1062 then
			t35.platform(v1062)
			t21.tp(v1062 + Vector3.new(0, 1, 0))
		end

		t22.save()
		t3.useSpot = true

		return true
	end,
	step = function()
		if not v52("afkSpot") then
			t117.note = "Off"
			t117.placeSet = nil

			return
		end

		local afkPlace = t3.afkPlace

		if type(afkPlace) ~= "string" or afkPlace == "" then
			t117.note = "Pick a place"

			return
		end

		if t21.busyWith or t20.reeling() or t4.Hands.paused() then
			return
		end

		if t117.placeSet == afkPlace then
			if v52("afkRecovery") then
				if not v86() then
					t117.placeSet = nil
				end
			end

			t117.note = "Fishing at " .. afkPlace

			return
		end

		t21.busyWith = "going to your AFK spot"

		local v1064 = t117.setup(afkPlace)

		t21.busyWith = nil
		t117.placeSet = v1064 and afkPlace or nil
		t117.note = v1064 and "Fishing at " .. afkPlace or "Couldn't set up at " .. afkPlace

		if not v1064 then
			v67("afkretry", 30)
		end
	end
}

local t118

t118 = {
	note = "Off",
	used = {},
	step = function()
		if not v52("autoHunt") then
			t118.note = "Off"

			return
		end

		if not t21.busyWith then
			if not (t20.reeling() or t20.shaking() or v65("hunttotem", 20)) then
				local v1066 = tostring(t76.val("event") or "None")

				if v1066 ~= "None" and v1066 ~= "" then
					t118.note = v1066 .. " is running"

					return
				end

				local v1067 = v96(t55.owned())
				local v1068 = math.max(math.floor(v68(t3.huntUses, 1)), 1)
				local pairs_ = pairs
				local huntPicks = type(t3.huntPicks) == "table" and t3.huntPicks or {}

				for k in pairs_(huntPicks) do
					if not v1067[k] then
						continue
					end

					if (t118.used[k] or 0) < v1068 then
						if type(t3.huntRod) == "string" and t3.huntRod ~= "" and t15.rodName() ~= t3.huntRod then
							t14.invoke("RF/Rod/Equip", 10, t3.huntRod)
							task.wait(0.8)
						end

						local v1072 = t4.HuntGo.snapshot()

						if t55.use(k) then
							task.spawn(t4.HuntGo.watch, v1072, k)
							t118.used[k] = (t118.used[k] or 0) + 1
							t118.note = "Used " .. k .. " (" .. t118.used[k] .. "/" .. v1068 .. ")"
							v67("hunttotem", 120)
						end

						return
					end
				end

				t118.note = "Waiting (or all uses done)"

				return
			end
		end
	end
}

local t119 = {
	best = function()
		local bait = t14.lib("bait")

		bait = bait or {}

		local v1075
		local v1076

		for _, v in ipairs(t15.ownedBaits()) do
			local v1079 = bait[v]
			local v1080 = type(v1079) == "table" and v68(v1079.Luck, 0) + v68(v1079.PreferredLuck, 0) * 0.5 + v68(v1079.Lure, 0) * 0.2 or 0

			if not v1076 or v1076 < v1080 then
				v1075 = v
				v1076 = v1080
			end
		end

		return v1075
	end
}

do
	t119.step = function()
		if not v52("bestBait") or t20.reeling() or v65("bestbait", 15) then
			return
		end

		local equippedYourBestBait = t119.best()

		if equippedYourBestBait and t15.baitName() ~= equippedYourBestBait then
			t14.fire("RE/Bait/Equip", equippedYourBestBait)
			t8.add("Equipped your best bait: " .. equippedYourBestBait, "bait" .. equippedYourBestBait)
		end
	end
end

local t120

t120 = {
	route = {},
	note = "Off",
	step = function()
		if not v52("autoProgress") then
			t120.note = "Off"

			return
		end

		if t21.busyWith or t20.reeling() or t20.shaking() or v65("progress", 10) then
			return
		end

		local v1083 = v96(t15.ownedRods())

		for _, v in ipairs(t120.route) do
			if v1083[v.rod] then
				continue
			end

			local v1086 = t105.items()[v.rod]
			local price = v1086 and v1086.price or nil

			if price and price <= t15.coins() then
				t120.note = "Buying " .. v.rod

				if t105.go(v.rod, 1) then
					task.wait(1)
					t14.invoke("RF/Rod/Equip", 10, v.rod)

					if v.zone then
						t117.setup(v.zone)
					end
				end
			else
				t120.note = "Saving for " .. v.rod .. (price and " (" .. v76(price) .. " coins)" or " (go near its shop so the price loads)")
			end

			return
		end

		t120.note = "Route finished"
	end
}

local t121 = {}

do
	t121.finish = function(p137, p138, p139, p140)
		if not v52(p139) then
			return
		end

		local v1089 = t14.ctrl(p137)
		local v1090 = v1089 and v1089[p138]

		if type(v1090) ~= "table" or v1090.mock then
			t121[p140] = nil

			return
		end

		if t121[p140] ~= v1090 then
			t121[p140] = v1090
			t121[p140 .. "At"] = os.clock()
			t121[p140 .. "Done"] = false
		end

		if t121[p140 .. "Done"] then
			return
		end

		if not v1090.active and os.clock() - t121[p140 .. "At"] < 6 then
			return
		end

		if not (os.clock() - t121[p140 .. "At"] < 0.6) then
			t121[p140 .. "Done"] = true
			pcall(function()
				v1090.perfect = true
				v1090.progress = 100
			end)

			if pcall(v1090.EndMinigame, v1090, true) then
				t2.minigames += 1
			end

			return
		end
	end
end

t121.step = function()
	t121.finish("HarpoonMinigameController", "ActiveMinigame", "autoHarpoon", "harpoon")
	t121.finish("StabController", "ActiveReel", "autoSpear", "spear")
end

local t122

t122 = {
	seen = setmetatable({}, {
		__mode = "k"
	}),
	last = "None yet",
	list = function()
		local t123 = {}
		local active = workspace:FindFirstChild("active")
		local roamingFish = active and active:FindFirstChild("roamingFish")
		local children = roamingFish and roamingFish:GetChildren() or {}

		for _, child in ipairs(children) do
			for _, child2 in ipairs(child:GetChildren()) do
				table.insert(t123, {
					inst = child2,
					rarity = child.Name,
					name = child2:GetAttribute("FishName") or child2:GetAttribute("Fish") or child2.Name
				})
			end
		end

		return t123
	end,
	step = function()
		local roamAlertRarities = type(t3.roamAlertRarities) == "table" and t3.roamAlertRarities or {}

		for _, v in ipairs(t122.list()) do
			if not t122.seen[v.inst] then
				t122.seen[v.inst] = true

				if t122.ready and v52("roamAlerts") and roamAlertRarities[v.rarity] then
					t122.last = tostring(v.name) .. " (" .. v.rarity .. ")"
					v64("Roaming Fish", t122.last .. " just showed up!", "Success")
					pcall(function()
						local Sound = Instance.new("Sound")

						Sound.SoundId = "rbxasset://sounds/electronicpingshort.wav"
						Sound.Volume = 2
						Sound.Parent = workspace.CurrentCamera
						Sound:Play()
						task.delay(2, function()
							Sound:Destroy()
						end)
					end)
				end
			end
		end

		t122.ready = true
	end
}
t35.note = "Off"
t35.since = 0
t35.bad = {}

do
	t35.caught = function()
		local DataController = t14.ctrl("DataController")
		local BestiaryReplicator = DataController and DataController.BestiaryReplicator
		local Data = BestiaryReplicator and BestiaryReplicator.Data

		return type(Data) == "table" and type(Data.Bestiary) == "table" and Data.Bestiary or {}
	end
end

t35.counts = function()
	local v1107 = t35.caught()
	local v1108 = t23.zones()
	local t124 = {}
	local n9 = 0
	local n10 = 0

	for k, v in pairs(t17.lib()) do
		if not (type(v) ~= "table" or v.NonFish or v.IsCrate or v.IsLimitedBestiary or v.FromLimited or type(v.From) ~= "string") then
			n9 += 1

			if v1107[k] then
				n10 += 1
			elseif v1108[v.From] then
				t124[v.From] = (t124[v.From] or 0) + 1
			end
		end
	end

	return t124, n10, n9
end
t35.zoneList = function()
	local v1114 = t35.counts()
	local t125 = {}

	for k, v in pairs(v1114) do
		table.insert(t125, {
			zone = k,
			n = v
		})
	end

	table.sort(t125, function(p141, p142)
		return p141.n > p142.n
	end)

	return t125
end
t35.text = function()
	local _, v1119, v1120 = t35.counts()
	local t126 = {
		"Bestiary: " .. v1119 .. " / " .. v1120 .. " fish caught",
		"Now: " .. t35.note
	}

	for i, v in ipairs(t35.zoneList()) do
		if i > 6 then
			break
		end

		table.insert(t126, v.zone .. ": " .. v.n .. " fish left")
	end

	return table.concat(t126, "\n")
end

do
	t35.findWater = function(p143)
		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude

		local filterDescendantsInstances = { v81() }
		local zones = workspace:FindFirstChild("zones")

		if zones then
			table.insert(filterDescendantsInstances, zones)
		end

		raycastParams.FilterDescendantsInstances = filterDescendantsInstances
		raycastParams.IgnoreWater = false

		for i = 0, 260, 26 do
			local n11 = 0
			local v1129 = i == 0 and 0 or 11

			for i2 = n11, v1129 do
				local v1131 = i2 / 12 * math.pi * 2
				local hit = workspace:Raycast(p143 + Vector3.new(math.cos(v1131) * i, 0, math.sin(v1131) * i) + Vector3.new(0, 200, 0), Vector3.new(0, -600, 0), raycastParams)

				if hit and hit.Material == Enum.Material.Water then
					return hit.Position
				end
			end
		end

		return nil
	end
end

t35.platform = function(p144)
	if not t35.floor or not t35.floor.Parent then
		local Part = Instance.new("Part")

		Part.Name = "NEOXBestiaryFloor"
		Part.Anchored = true
		Part.CanCollide = true
		Part.CanQuery = false
		Part.CanTouch = false
		Part.Transparency = 1
		Part.Size = Vector3.new(16, 1, 16)
		Part.Parent = workspace.CurrentCamera
		t35.floor = Part
	end

	t35.floor.CFrame = CFrame.new(p144 - Vector3.new(0, 3.5, 0))
end
t35.clear = function()
	if t35.floor then
		pcall(function()
			t35.floor:Destroy()
		end)
		t35.floor = nil
	end
end
t35.go = function(p145)
	local v1134 = t23.zones()[p145]

	if not v1134 then
		return false
	end

	t14.fire("RE/FishingRod/Reset")
	t21.tp(v1134.Position + Vector3.new(0, v1134.Size.Y / 2 + 10, 0))
	task.wait(1.2)

	local v1135 = t35.findWater(v1134.Position)

	if not v1135 then
		return false
	end

	t35.platform(v1135)
	t21.tp(v1135 + Vector3.new(0, 1, 0))

	return true
end

do
	t35.step = function()
		if not v52("autoBestiary") then
			if t35.zone then
				t35.zone = nil
				t35.clear()
			end

			t35.note = "Off"

			return
		end

		if not (t21.busyWith or t20.reeling()) then
			if not t20.shaking() then
				local v1136 = t35.counts()
				local v1137 = t35.zone and os.clock() - t35.since > v68(t3.zoneMins, 20) * 60

				if t35.zone and not v1137 then
					if (v1136[t35.zone] or 0) > 0 then
						t35.note = "Fishing at " .. t35.zone .. " (" .. (v1136[t35.zone] or 0) .. " new fish here, " .. v70(v68(t3.zoneMins, 20) * 60 - (os.clock() - t35.since)) .. " left)"

						local v1138 = v82()

						if v1138 and t35.floor then
							t35.platform(Vector3.new(v1138.Position.X, t35.floor.Position.Y + 3.5, v1138.Position.Z))
						end

						return
					end
				end

				if v1137 and t35.zone then
					t35.bad[t35.zone] = os.clock() + 1800
				end

				for _, v in ipairs(t35.zoneList()) do
					if not t35.bad[v.zone] or not (os.clock() < t35.bad[v.zone]) then
						t21.busyWith = "going to " .. v.zone

						local v1141 = t35.go(v.zone)

						t21.busyWith = nil

						if v1141 then
							local zone = v.zone
							local now = os.clock()

							t35.zone = zone
							t35.since = now
							t22.save()
							t8.add("Bestiary: fishing at " .. v.zone .. " for " .. v.n .. " new fish", "best" .. v.zone)
						else
							t35.bad[v.zone] = os.clock() + 1800
						end

						return
					end
				end

				t35.note = "No more zones with new fish to try right now"

				return
			end
		end
	end
end

local t127 = {
	note = "Off",
	target = nil,
	floor = nil
}

do
	t127.goTo = function(p146)
		local v1145 = t23.pool(p146)

		if not v1145 then
			return false
		end

		local v1146 = t21.ground(Vector3.new(v1145.Position.X, v1145.Position.Y + v1145.Size.Y / 2, v1145.Position.Z), 5)

		t14.fire("RE/FishingRod/Reset")
		t127.platform(v1146)
		t21.tp(v1146)

		return true
	end
end

t34.floor = nil
t34.mode = function()
	return t3.fishPos or "Normal"
end
t34.clear = function()
	if t34.floor then
		pcall(function()
			t34.floor:Destroy()
		end)
		t34.floor = nil
	end

	t34.water = nil
end

do
	local function place(p147)
		local v1148 = v82()

		if not v1148 then
			return
		end

		if not t34.floor or not t34.floor.Parent then
			local Part = Instance.new("Part")

			Part.Name = "NEOXFishFloor"
			Part.Anchored = true
			Part.CanCollide = true
			Part.CanQuery = false
			Part.CanTouch = false
			Part.Transparency = 1
			Part.Size = Vector3.new(14, 1, 14)
			Part.Parent = workspace.CurrentCamera
			t34.floor = Part
		end

		t34.floor.CFrame = CFrame.new(v1148.Position.X, p147 - 0.5, v1148.Position.Z)
	end

	t34.place = place
end

t34.ensure = function()
	local v1150 = t34.mode()

	if v1150 == "Normal" or t127.target or t35.zone then
		return
	end

	local v1151 = v82()

	if not v1151 then
		return
	end

	if not t34.water or (Vector3.new(v1151.Position.X, 0, v1151.Position.Z) - Vector3.new(t34.water.X, 0, t34.water.Z)).Magnitude > 30 then
		local v1152 = t35.findWater(v1151.Position)

		if not v1152 then
			return
		end

		t34.water = v1152

		local v1153 = v1150 == "Floating Above Water" and 8 or 0

		t34.place(v1152.Y + v1153)
		t21.tp(v1152 + Vector3.new(0, v1153 + 3.5, 0))
	end
end
t34.step = function()
	local v1154 = t34.mode()

	if v1154 ~= "Normal" then
		if v323("autoFish") then
			if t34.water and t34.floor then
				t34.place(t34.water.Y + (v1154 == "Floating Above Water" and 8 or 0))
			end

			return
		end
	end

	if t34.floor then
		t34.clear()
	end
end
t127.platform = function(p148)
	if not t127.floor or not t127.floor.Parent then
		local Part = Instance.new("Part")

		Part.Name = "NEOXPoolFloor"
		Part.Anchored = true
		Part.CanCollide = true
		Part.CanQuery = false
		Part.CanTouch = false
		Part.Transparency = 1
		Part.Size = Vector3.new(16, 1, 16)
		Part.Parent = workspace.CurrentCamera
		t127.floor = Part
	end

	t127.floor.CFrame = CFrame.new(p148 - Vector3.new(0, 3.5, 0))
end
t127.clear = function()
	if t127.floor then
		pcall(function()
			t127.floor:Destroy()
		end)
		t127.floor = nil
	end
end
t127.step = function()
	if not v52("eventPools") then
		if t127.target then
			t127.target = nil
			t127.clear()
		end

		t127.note = "Off"

		return
	end

	local poolPicks = type(t3.poolPicks) == "table" and t3.poolPicks or {}

	if next(poolPicks) == nil and not v52("anyEvent") then
		t127.note = "Pick the pools you want"

		return
	end

	if t20.reeling() or t20.shaking() or t21.busyWith then
		return
	end

	local v1157
	local v1158, v1159, v1160 = pairs(poolPicks)
	local v1161 = geniter(v1158, v1159, v1160)

	repeat
		local v1162 = table.pack(v1161())

		if not v1162[1] then
			break
		end

		v1157 = t23.pool(v1162[2])
	until v1157

	if not v1157 and v52("anyEvent") then
		local v1163, v1164, v1165 = ipairs(t23.pools())

		for _, v in v1163, v1164, v1165 do
			if t4.World.isEventPool(v.Name) then
				v1157 = v

				break
			end
		end
	end

	if not v1157 then
		if t127.target then
			t127.target = nil
			t127.clear()
			t8.add("Event pool is gone, back to normal fishing", "poolgone")

			if t22.pos then
				t22.back()
			end
		end

		t127.note = "Waiting for one of your pools to show up"

		return
	end

	local v1168 = v82()
	local Position = v1157.Position
	local v1170 = t21.ground(Vector3.new(Position.X, Position.Y + v1157.Size.Y / 2, Position.Z), 5)
	local Magnitude = v1168 and Vector3.new(v1168.Position.X - v1170.X, 0, v1168.Position.Z - v1170.Z).Magnitude or math.huge

	if t127.target == v1157 and not (math.max(math.min(v1157.Size.X, v1157.Size.Z) / 2, 10) < Magnitude) then
		t127.platform(Vector3.new(v1168.Position.X, v1170.Y, v1168.Position.Z))
	else
		t127.target = v1157
		t14.fire("RE/FishingRod/Reset")
		t127.platform(v1170)
		t21.tp(v1170)
		t8.add("Went to the " .. v1157.Name .. " pool", "pool" .. v1157.Name)
	end

	t127.note = "Fishing at " .. v1157.Name
end

local t128

do
	t128 = {
		perHour = function(p149)
			local v1173 = (os.clock() - t2.startClock) / 3600

			return v1173 > 0.01 and v76(p149 / v1173) or "0"
		end,
		rarityText = function()
			local t129 = {}

			for _, v in ipairs(t17.rarityList()) do
				if t2.rarity[v] then
					table.insert(t129, v .. " " .. t2.rarity[v])
				end
			end

			return #t129 > 0 and table.concat(t129, " | ") or "None yet"
		end,
		text = function()
			local v1177 = t2.coinsStart and t15.coins() - t2.coinsStart

			v1177 = v1177 or 0

			local v1179 = "Session: " .. v70(os.clock() - t2.startClock)
			local v1180 = "Fish Caught: " .. t2.caught .. " (" .. t128.perHour(t2.caught) .. "/h)"
			local v1181 = "Coins: " .. v76(t15.coins()) .. " (+" .. v76(v1177) .. ", " .. t128.perHour(v1177) .. "/h)"
			local v1182 = "Casts: " .. t2.casts .. " | Shakes: " .. t2.shakes .. " | Reels: " .. t2.reels
			local v1183 = "Sells: " .. t2.sells .. " | Favourited: " .. t2.favourites .. " | Totems Used: " .. t2.totems .. " | Chests: " .. t2.chests
			local v1184 = "Let Go By Filter: " .. t2.released .. " | Lost On Purpose: " .. t2.lostOnPurpose .. " | Perfect Streak: " .. t2.streak
			local v1185 = "Harpoon And Spear Wins: " .. t2.minigames .. " | Crab Cages: " .. t2.crabs .. " | Items Picked Up: " .. t2.items
			local v1186 = v76
			local v1187 = "Value Of Fish Caught: " .. v1186(t2.valueCaught or 0) .. " coins (" .. t128.perHour(t2.valueCaught or 0) .. "/h)"
			local v1188 = "Inventory Worth: " .. t93.text() .. " | All Time Fish Caught: " .. tostring(t15.stat("tracker_fishcaught") or "?")
			local v1189 = "By Rarity: " .. t128.rarityText()
			local v1190 = "Best Catch: " .. (t2.best and t2.best.text or "None yet")
			local lastCatch = t2.lastCatch or "None yet"
			local t130 = {
				v1179,
				v1180,
				v1181,
				v1182,
				v1183,
				v1184,
				v1185,
				v1187,
				v1188,
				v1189,
				v1190,
				"Last Catch: " .. lastCatch
			}

			return table.concat(t130, "\n")
		end,
		gear = function()
			return "Level " .. t15.level() .. " | Rod: " .. t15.rodName() .. " | Bait: " .. t15.baitName()
		end
	}
end

do
	t32.request = function()
		return type(request) == "function" and request or type(http_request) == "function" and http_request or type(syn) == "table" and syn.request or nil
	end
end

t32.queue = {}
t32.lastAt = 0
t32.holdUntil = 0
t32.sent = 0

do
	t32.send = function(p150, p151, p152, p153)
		if not tostring(t3.webhook or ""):match("^https://") then
			return false, "Paste your Discord webhook link first."
		end

		if not t32.request() then
			return false, "Your executor can't send webhooks."
		end

		local t131 = {
			tostring(p150 or ""):sub(1, 250),
			tostring(p151 or ""):sub(1, 4000),
			p152,
			p153
		}

		if #t32.queue == 0 and os.clock() - t32.lastAt >= 2 and t32.holdUntil <= os.clock() then
			return t32.post(t131)
		end

		table.insert(t32.queue, t131)

		while #t32.queue > 25 do
			table.remove(t32.queue, 1)
		end

		return true, "Queued"
	end
end

t32.flush = function()
	if #t32.queue == 0 or os.clock() - t32.lastAt < 2 or os.clock() < t32.holdUntil then
		return
	end

	t32.post(table.remove(t32.queue, 1))
end

do
	t32.status = function()
		local sent = t32.sent
		local v1196 = #t32.queue > 0 and " | Waiting to send: " .. #t32.queue

		return "Sent " .. sent .. (v1196 or "")
	end
end

t32.post = function(p154)
	local v1197 = p154[1]
	local v1198 = p154[2]
	local v1199 = p154[3]
	local v1200 = p154[4]
	local v1201 = tostring(t3.webhook or "")
	local v1202 = t32.request()

	if not v1202 or not v1201:match("^https://") then
		return false, "Paste your Discord webhook link first."
	end

	t32.lastAt = os.clock()

	local match = tostring(t3.hookPing or ""):match("^%s*(%d+)%s*$")
	local v1204 = HttpService
	local JSONEncode = HttpService.JSONEncode
	local t132 = {
		content = v1200 and v52("hookPingOn") and match and "<@" .. match .. ">" or nil
	}
	local t133 = {
		title = v1197,
		description = v1198,
		color = v1199 or 9133302
	}

	t133.footer = {
		text = "NEOX HUB | Fisch"
	}
	t133.timestamp = DateTime.now():ToIsoDate()

	local embeds = { t133 }

	t132.embeds = embeds

	local ok, result = pcall(v1202, {
		Url = v1201,
		Method = "POST",
		Headers = {
			["Content-Type"] = "application/json"
		},
		Body = JSONEncode(v1204, t132)
	})

	if not ok then
		return false, tostring(result)
	end

	local v1211 = type(result) == "table" and tonumber(result.StatusCode) or nil

	if v1211 ~= 429 then
		if v1211 and v1211 >= 400 then
			return false, "Discord didn't accept it (error " .. v1211 .. "). Check your webhook link."
		end

		t32.sent += 1

		return true
	end

	t32.holdUntil = os.clock() + 5
	table.insert(t32.queue, 1, p154)

	return true, "Queued"
end

local t134 = {
	lastReport = os.clock()
}

do
	t134.step = function()
		if t2.coinsStart == nil and t15.stat("coins") ~= nil then
			t2.coinsStart = t15.coins()
		end

		if v52("hookReport") then
			local v1213 = os.clock() - t134.lastReport

			if v68(t3.hookEvery, 30) * 60 <= v1213 then
				t134.lastReport = os.clock()
				task.spawn(t32.send, "Fisch Progress Report", "**Player:** " .. tostring(LocalPlayer.DisplayName) .. "\n" .. t128.text():gsub("([^\n|]+): ", "**%1:** "), 2278750, false)
			end
		end
	end
end

local t135

t135 = {
	marks = {},
	tick = 0,
	root = function()
		if t135.folder and t135.folder.Parent then
			return t135.folder
		end

		local Folder = Instance.new("Folder")

		Folder.Name = HttpService:GenerateGUID(false)

		if not pcall(function()
			Folder.Parent = type(gethui) == "function" and gethui() or game:GetService("CoreGui")
		end) or not Folder.Parent then
			Folder.Parent = LocalPlayer:WaitForChild("PlayerGui")
		end

		t135.folder = Folder

		return Folder
	end,
	mark = function(p155, p156, p157)
		local v1216 = t135.marks[p155]

		if not v1216 then
			local isBasePart = p155:IsA("BasePart") and p155 or p155:IsA("Model") and (p155.PrimaryPart or p155:FindFirstChild("HumanoidRootPart") or p155:FindFirstChildWhichIsA("BasePart", true))

			if not isBasePart then
				return
			end

			local BillboardGui = Instance.new("BillboardGui")

			BillboardGui.AlwaysOnTop = true
			BillboardGui.LightInfluence = 0
			BillboardGui.Size = UDim2.fromOffset(220, 36)
			BillboardGui.StudsOffset = Vector3.new(0, 3, 0)
			BillboardGui.Adornee = isBasePart

			local TextLabel = Instance.new("TextLabel")

			TextLabel.BackgroundTransparency = 1
			TextLabel.Size = UDim2.fromScale(1, 1)
			TextLabel.Font = Enum.Font.GothamBold
			TextLabel.TextSize = 13
			TextLabel.TextStrokeTransparency = 0.35
			TextLabel.Parent = BillboardGui
			BillboardGui.Parent = t135.root()
			v1216 = {
				bb = BillboardGui,
				tl = TextLabel
			}
			t135.marks[p155] = v1216
		end

		if v1216.tl.Text ~= p156 then
			v1216.tl.Text = p156
		end

		if v1216.color ~= p157 then
			v1216.color = p157
			v1216.tl.TextColor3 = p157
		end

		v1216.seen = t135.tick
	end
}

do
	t135.clear = function()
		for k, mark in pairs(t135.marks) do
			pcall(function()
				mark.bb:Destroy()
			end)
			t135.marks[k] = nil
		end
	end
end

t135.MAX = 180

do
	t135.step = function()
		t135.tick += 1
		t135.count = 0

		local v1222 = v82()
		local v1223 = v68(t3.espDist, 3000)

		local function v1224(p158, p159, p160)
			if t135.MAX <= t135.count and not t135.marks[p158] then
				return
			end

			local v1225 = t21.posOf(p158)

			if not v1225 then
				return
			end

			local Magnitude = v1222 and (v1225 - v1222.Position).Magnitude or 0

			if v1223 < Magnitude then
				return
			end

			t135.count += 1
			t135.mark(p158, p159 .. " [" .. math.floor(Magnitude / 5) * 5 .. "]", p160)
		end

		if v52("espPlayers") then
			for _, player in ipairs(Players:GetPlayers()) do
				if player ~= LocalPlayer and player.Character then
					v1224(player.Character, player.DisplayName, Color3.fromRGB(120, 200, 255))
				end
			end
		end

		if v52("espRoaming") then
			local roamHide = type(t3.roamHide) == "table" and t3.roamHide or {}
			local v1230 = v68(t3.roamDist, 2000)

			for _, v in ipairs(t122.list()) do
				local v1233 = t21.posOf(v.inst)

				if not roamHide[v.rarity] and v1233 then
					if (not v1222 or (v1233 - v1222.Position).Magnitude <= v1230) and (t135.count < t135.MAX or t135.marks[v.inst]) then
						t135.count += 1
						t135.mark(v.inst, tostring(v.name) .. " (" .. v.rarity .. ") [" .. math.floor((v1222 and (v1233 - v1222.Position).Magnitude or 0) / 5) * 5 .. "]", Color3.fromRGB(120, 255, 170))
					end
				end
			end
		end

		if v52("espChests") then
			for _, v in ipairs(t58.list()) do
				v1224(v, "Sunken Chest", Color3.fromRGB(255, 215, 90))
			end
		end

		if v52("espBoats") then
			local active = workspace:FindFirstChild("active")
			local boats = active and active:FindFirstChild("boats")
			local ipairs_ = ipairs
			local children = boats and boats:GetChildren() or {}

			for _, child in ipairs_(children) do
				if child.Name ~= LocalPlayer.Name then
					local isModel = child:IsA("Model") and child or child:FindFirstChildOfClass("Model")

					if isModel then
						v1224(isModel, child.Name .. "'s " .. isModel.Name, Color3.fromRGB(90, 200, 255))
					end
				end
			end
		end

		if v52("espOres") then
			local n12 = 0

			for _, v in ipairs({
				"Ore",
				"Mineable"
			}) do
				for _, v2 in ipairs(CollectionService:GetTagged(v)) do
					n12 += 1

					if n12 > 60 then
						break
					end

					v1224(v2, tostring(v2:GetAttribute("OreName") or v2:GetAttribute("Ore") or v2.Name), Color3.fromRGB(220, 170, 90))
				end
			end
		end

		if v52("espBosses") then
			local active = workspace:FindFirstChild("active")
			local bosses = active and active:FindFirstChild("bosses")
			local ipairs_ = ipairs
			local children = bosses and bosses:GetChildren() or {}

			for _, child in ipairs_(children) do
				v1224(child, child.Name, Color3.fromRGB(255, 90, 90))
			end

			for _, v in ipairs(t23.pools()) do
				if t4.World.isEventPool(v.Name) then
					v1224(v, t4.World.label(v.Name), Color3.fromRGB(255, 200, 80))
				end
			end
		end

		if v52("espNpcs") then
			local npcs = workspace:FindFirstChild("world") and workspace.world:FindFirstChild("npcs")
			local ipairs_ = ipairs
			local children = npcs and npcs:GetChildren() or {}

			for _, child in ipairs_(children) do
				if child:IsA("Model") then
					v1224(child, child.Name, Color3.fromRGB(200, 160, 255))
				else
					for _, child2 in ipairs(child:GetChildren()) do
						if child2:IsA("Model") and child2:FindFirstChildOfClass("Humanoid") then
							v1224(child2, child2.Name, Color3.fromRGB(200, 160, 255))
						end
					end
				end
			end
		end

		if v52("espItems") then
			local n13 = 0

			for k in pairs(t70.prompts) do
				if not k.Parent or not k.Enabled then
					continue
				end

				local v1265 = t21.posOf(k.Parent)

				if not v1265 or not v1222 or not ((v1265 - v1222.Position).Magnitude <= v1223) then
					continue
				end

				n13 += 1

				if not (n13 > 60) then
					v1224(k.Parent, tostring(k.ObjectText ~= "" and k.ObjectText or k.ActionText), Color3.fromRGB(255, 255, 255))

					continue
				end

				break
			end

			t70.scan()
		end

		for k, mark in pairs(t135.marks) do
			if not (mark.seen == t135.tick and k.Parent) then
				pcall(function()
					mark.bb:Destroy()
				end)
				t135.marks[k] = nil
			end
		end
	end
end

local t136

t136 = {
	fovSaved = nil,
	fov = function()
		if not workspace.CurrentCamera then
			return
		end

		if v52("fovOn") then
			t136.fovSaved = t136.fovSaved or workspace.CurrentCamera.FieldOfView
			workspace.CurrentCamera.FieldOfView = v68(t3.fov, 80)
		elseif t136.fovSaved then
			workspace.CurrentCamera.FieldOfView = t136.fovSaved
			t136.fovSaved = nil
		end
	end,
	light = function()
		local v1269 = v52("bright")
		local v1270 = v52("noFog")

		if (v1269 or v1270) and not t2.lightSaved then
			t2.lightSaved = {
				Brightness = Lighting.Brightness,
				ClockTime = Lighting.ClockTime,
				FogEnd = Lighting.FogEnd,
				FogStart = Lighting.FogStart,
				GlobalShadows = Lighting.GlobalShadows,
				Ambient = Lighting.Ambient,
				OutdoorAmbient = Lighting.OutdoorAmbient
			}
			t2.atmos = {}

			for _, child in ipairs(Lighting:GetChildren()) do
				if child:IsA("Atmosphere") then
					t2.atmos[child] = {
						child.Density,
						child.Haze
					}
				end
			end
		end

		if v1269 then
			Lighting.Brightness = 2.5
			Lighting.GlobalShadows = false
			Lighting.Ambient = Color3.fromRGB(190, 190, 190)
			Lighting.OutdoorAmbient = Color3.fromRGB(190, 190, 190)
		end

		if v1270 then
			Lighting.FogEnd = 1000000
			Lighting.FogStart = 1000000

			local pairs_ = pairs
			local atmos = t2.atmos or {}

			for k in pairs_(atmos) do
				if k.Parent then
					k.Density = 0
					k.Haze = 0
				end
			end
		end

		if not (v1269 or v1270 or not t2.lightSaved) then
			for k, v in pairs(t2.lightSaved) do
				if k ~= "ClockTime" then
					pcall(function()
						Lighting[k] = v
					end)
				end
			end

			local pairs_ = pairs
			local atmos = t2.atmos or {}

			for k, atmo in pairs_(atmos) do
				pcall(function()
					local v1282 = atmo[2]

					k.Density = atmo[1]
					k.Haze = v1282
				end)
			end

			t2.lightSaved = nil
			t2.atmos = nil
		end
	end
}

do
	t136.particles = function(p161)
		t2.noParticles = p161

		if p161 and not t2.particleHook then
			t2.particleHook = true
			v55(workspace.DescendantAdded, function(p162)
				if t2.noParticles and (p162:IsA("ParticleEmitter") or p162:IsA("Trail") or p162:IsA("Smoke") or p162:IsA("Fire") or p162:IsA("Sparkles")) then
					task.defer(function()
						if p162.Parent and p162.Enabled then
							t2.fxHidden[p162] = true
							p162.Enabled = false
						end
					end)
				end
			end)
		end

		if p161 then
			task.spawn(function()
				for i, descendant in ipairs(workspace:GetDescendants()) do
					if t2.noParticles and (descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Smoke") or descendant:IsA("Fire") or descendant:IsA("Sparkles")) and descendant.Enabled then
						t2.fxHidden[descendant] = true
						descendant.Enabled = false
					end

					if i % 1500 == 0 then
						task.wait()
					end
				end
			end)
		else
			for k in pairs(t2.fxHidden) do
				if k.Parent then
					pcall(function()
						k.Enabled = true
					end)
				end
			end

			table.clear(t2.fxHidden)
		end
	end
end

do
	t136.graphics = function(p163)
		if not p163 or t2.gfxSaved then
			if not p163 and t2.gfxSaved then
				local gfxSaved = t2.gfxSaved

				t2.gfxSaved = nil
				Lighting.GlobalShadows = gfxSaved.shadows
				pcall(function()
					if gfxSaved.quality then
						settings().Rendering.QualityLevel = gfxSaved.quality
					end
				end)
			end
		else
			t2.gfxSaved = {
				shadows = Lighting.GlobalShadows
			}
			pcall(function()
				t2.gfxSaved.quality = settings().Rendering.QualityLevel
				settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
			end)
			Lighting.GlobalShadows = false
		end
	end
end

do
	t136.others = function()
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer and player.Character then
				for _, descendant in ipairs(player.Character:GetDescendants()) do
					if descendant:IsA("BasePart") or descendant:IsA("Decal") then
						pcall(function()
							descendant.LocalTransparencyModifier = v52("hideOthers") and 1 or 0
						end)
					end
				end
			end
		end
	end
end

do
	local function v1291(p164)
		local v1292 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p164)
		local ok, result = pcall(function()
			return game:HttpGet(v1292)
		end)

		if not ok then
			return {}
		end

		local v1295 = v88(result)
		local data = v1295 and type(v1295.data) == "table" and v1295.data or {}

		return data
	end

	t33.failed = {}
	t33.lastTry = 0
	t33.tries = 0
	t33.failedTp = function(p165, p166)
		if p165 ~= LocalPlayer or os.clock() - t33.lastTry > 60 then
			return
		end

		if t33.lastId then
			t33.failed[t33.lastId] = true
		end

		t33.tries += 1

		if t33.tries > 5 then
			t33.tries = 0
			v64("Server", "Couldn't join a server after 5 tries, staying here.", "Warning")

			return
		end

		t8.add("Joining a server failed (" .. tostring(p166) .. "), trying another one", "tpfail" .. t33.tries)
		task.delay(3, function()
			pcall(t33.go, t33.lastSmall)
		end)
	end
	t33.to = function(p167)
		local now = os.clock()

		t33.lastId = p167
		t33.lastTry = now
		pcall(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, p167, LocalPlayer)
		end)
	end
	t33.go = function(p168)
		local t137 = {}
		local v1299 = v1291
		local v1300 = p168 and "Asc" or "Desc"

		for _, v in ipairs(v1299(v1300)) do
			if not (v.id == game.JobId or t33.failed[v.id]) then
				if (v.playing or 0) < (v.maxPlayers or 0) - 1 then
					if p168 then
						if not ((v.playing or 0) > 0) then
							continue
						end
					end

					table.insert(t137, v)
				end
			end
		end

		t33.lastSmall = p168

		if #t137 == 0 then
			local now = os.clock()

			t33.lastId = nil
			t33.lastTry = now

			return (pcall(function()
				TeleportService:Teleport(game.PlaceId, LocalPlayer)
			end))
		end

		t33.to(p168 and t137[1].id or t137[math.random(1, #t137)].id)

		return true
	end
end

t33.rejoin = function()
	if #Players:GetPlayers() <= 1 then
		pcall(function()
			TeleportService:Teleport(game.PlaceId, LocalPlayer)
		end)
	else
		t33.to(game.JobId)
	end
end

do
	t33.step = function()
		if v52("pingHop") then
			local n14 = 0

			pcall(function()
				n14 = LocalPlayer:GetNetworkPing() * 1000
			end)

			if v68(t3.hopPing, 400) < n14 then
				t33.since = t33.since or os.clock()

				if os.clock() - t33.since > 20 and not v65("pinghop", 60) then
					t33.since = nil
					v64("Server", "Ping is high, finding a better server.", "Info")
					t33.go(false)
				end
			else
				t33.since = nil
			end
		end

		local v1305 = v68(t3.hopEvery, 0)

		if v1305 > 0 and v1305 * 60 < os.clock() - t2.startClock and not (t20.reeling() or v65("hopevery", 120)) then
			t33.go(false)
		end

		local v1306 = v68(t3.rejoinEvery, 0)

		if v1306 > 0 and v1306 * 60 < os.clock() - t2.startClock and not (t20.reeling() or v65("rejoin", 120)) then
			t33.rejoin()
		end
	end
end

t33.onError = function()
	if v323("autoReconnect") and not v65("reconnect", 20) then
		task.delay(4, t33.rejoin)
	end
end

local v1307

do
	v1307 = function(p169)
		if type(setfpscap) ~= "function" then
			return false
		end

		pcall(setfpscap, p169)

		return true
	end
end

local function v1308(p170)
	local ok, result = pcall(function()
		return CollectionService:GetTagged(p170)
	end)
	local v1311 = ok and type(result) == "table" and result or {}

	return v1311
end

local t138

t138 = {
	idOf = function(p171)
		for k, v in pairs(t15.inventory()) do
			if type(v) == "table" and v.name == p171 then
				return k, v
			end
		end

		return nil
	end,
	count = function(p172)
		local n15 = 0

		for _, v in pairs(t15.inventory()) do
			if type(v) == "table" and v.name == p172 then
				n15 += type(v.sub) == "table" and tonumber(v.sub.Stack) or nil or 1
			end
		end

		return n15
	end,
	hold = function(p173)
		local v1318 = t138.idOf(p173)

		if not v1318 then
			return false
		end

		t14.fire("RE/FishingRod/Reset")
		t14.fire("RE/Backpack/Equip", v1318)
		task.wait(0.6)

		return true
	end
}

local t139 = {
	note = "Ready"
}
local t140 = {}
local t141

do
	t141 = {
		note = "Off",
		knote = "Off",
		dsa = false,
		rolls = 0,
		relics = function()
			local t142 = {}
			local t143 = {}

			for _, v in pairs(t15.inventory()) do
				if type(v) == "table" and v.name and not t142[v.name] then
					local v1326 = t17.info(v.name)

					if type(v1326) == "table" and v1326.RelicGroup then
						t142[v.name] = true
						table.insert(t143, v.name)
					end
				end
			end

			return v100(t143)
		end,
		allRelics = function()
			local t144 = {}
			local v1328 = t17.lib() or {}

			for k, v in pairs(v1328) do
				if type(k) == "string" and type(v) == "table" and v.RelicGroup and k ~= "Admin Relic" then
					table.insert(t144, k)
				end
			end

			return v100(t144)
		end,
		charge = function(p174)
			local v1331 = t17.info(p174)

			return type(v1331) == "table" and v68(v1331.RelicKeeperCharge, 0) or 0
		end,
		enchantLib = function()
			local shared = ReplicatedStorage:FindFirstChild("shared")
			local modules = shared and shared:FindFirstChild("modules")
			local library = modules and modules:FindFirstChild("library")
			local rods = library and library:FindFirstChild("rods")

			return t14.require(rods and rods:FindFirstChild("enchants"), "lib:enchants")
		end
	}
end

do
	t141.enchantNames = function()
		local v1336 = t141.enchantLib()
		local Enchants = type(v1336) == "table" and (type(v1336.Enchants) == "table" and v1336.Enchants or v1336) or {}
		local t145 = {}

		for k, Enchant in pairs(Enchants) do
			if not (type(k) ~= "string" or type(Enchant) ~= "table" or Enchant.Keeperbound or Enchant.KeeperboundAffix) then
				table.insert(t145, k)
			end
		end

		return v100(t145)
	end
end

t141.record = function()
	local v1341 = t15.data()
	local Rods = v1341 and v1341.Rods
	local v1343 = type(Rods) == "table" and Rods[t15.rodName()] or nil

	return type(v1343) == "table" and v1343 or nil
end

do
	t141.current = function()
		local v1344 = t141.record()

		if not v1344 then
			return "Waiting for your rod data"
		end

		local v1345 = v1344.enchant and v1344.enchant ~= "none" and tostring(v1344.enchant) or "None"
		local v1346 = v1344.secondaryEnchant and v1344.secondaryEnchant ~= "none" and tostring(v1344.secondaryEnchant) or "None"
		local v1347 = "Rod: " .. t15.rodName() .. "\nEnchant: " .. v1345 .. "\nSecond Enchant: " .. v1346

		if v1344.keeperboundActive then
			v1347 ..= "\nKeeperbound: " .. tostring(v1344.keeperboundEnchant or "Yes") .. "\nPower: " .. math.floor(v68(v1344.power, 0)) .. "%"
		end

		return v1347 .. "\nTime: " .. (t141.night() and "Night (altar is active)" or "Day (altar only works at night)")
	end
end

do
	t141.part = function()
		for _, v in ipairs(v1308("EnchantAltar")) do
			local Core = v:FindFirstChild("Core")

			if Core and Core:IsA("BasePart") then
				return Core
			end
		end

		return nil
	end
end

do
	t141.night = function()
		local world = ReplicatedStorage:FindFirstChild("world")
		local cycle = world and world:FindFirstChild("cycle")

		return cycle ~= nil and cycle.Value == "Night"
	end
end

t141.go = function()
	local v1353 = t141.part()

	if not v1353 then
		t23.go("Keepers Altar")
		task.wait(2.5)
		v1353 = t141.part()
	end

	if not v1353 then
		return false
	end

	t21.tp((v1353.CFrame * CFrame.new(0, 0, -6)).Position)
	task.wait(0.4)

	return true
end
t141.use = function(p175)
	if not t138.idOf(p175) then
		return false, "You have no " .. p175
	end

	t21.busyWith = "using the Keepers Altar"

	if not t141.go() then
		t21.busyWith = nil

		return false, "Couldn't find the Keepers Altar"
	end

	if not t141.dsa then
		t141.dsa = true
		t14.fire("RE/EnchantAltar/DontShowAgain")
	end

	t138.hold(p175)

	local Interact, v1355, v1356 = t14.invoke("RF/EnchantAltar/Interact", 15, p175)

	t21.busyWith = nil

	if not Interact then
		return false, tostring(v1355)
	end

	if v1355 == false then
		return false, tostring(v1356 or "The altar refused")
	end

	return true, v1356
end
t141.hit = function()
	local v1357 = t141.record()
	local enchantTargets = type(t3.enchantTargets) == "table" and t3.enchantTargets or {}

	if v1357 then
		return enchantTargets[tostring(v1357.enchant)] == true or enchantTargets[tostring(v1357.secondaryEnchant)] == true
	end

	return false
end
t141.needNight = function()
	if t141.night() then
		return false
	end

	if v52("enchantSundial") and not v65("altarsundial", 90) then
		for _, v in ipairs(t55.owned()) do
			if v:find("Sundial", 1, true) then
				t55.use(v)

				break
			end
		end
	end

	return true
end
t141.step = function()
	if not v52("autoEnchant") then
		t141.note = "Off"

		return
	end

	if t21.busyWith or t20.reeling() or t20.shaking() or v65("enchant", 6) then
		return
	end

	if not next(type(t3.enchantTargets) == "table" and t3.enchantTargets or {}) then
		t141.note = "Pick the enchants you want first"

		return
	end

	if t141.hit() then
		local v1361 = t141.record()

		t141.note = "Done! Got " .. tostring(v1361 and v1361.enchant) .. " after " .. t141.rolls .. " tries"
		t3.autoEnchant = false
		pcall(function()
			t5.els.AutoEnchant:Set(false)
		end)
		v64("Enchant", t141.note, "Success")
		task.spawn(t32.send, "Enchant", t141.note, 11032055, true)

		return
	end

	local enchantRelic = type(t3.enchantRelic) == "string" and t3.enchantRelic or "Enchant Relic"

	if t138.count(enchantRelic) <= 0 then
		if not v52("enchantBuy") or enchantRelic ~= "Enchant Relic" then
			t141.note = "Out of " .. enchantRelic .. " (tried " .. t141.rolls .. " times)"

			return
		end

		t141.note = "Out of relics, buying more from Merlin"
		t139.buy("power", math.max(math.floor(v68(t3.merlinAmount, 5)), 1))

		return
	end

	if t141.needNight() then
		t141.note = "Waiting for night, the altar only works at night"

		return
	end

	local v1363, v1364 = t141.use(enchantRelic)

	if v1363 then
		t141.rolls += 1
		t141.note = "Rolled " .. t141.rolls .. " times, " .. t138.count(enchantRelic) .. " relics left"
		task.wait(1.5)
	else
		t141.note = tostring(v1364)
	end
end

do
	t141.keeperRelic = function()
		local keeperRelic = t3.keeperRelic

		if type(keeperRelic) == "string" and t138.idOf(keeperRelic) and t141.charge(keeperRelic) > 0 then
			return keeperRelic
		end

		local v1366
		local v1367

		for _, v in ipairs(t141.relics()) do
			local v1370 = t141.charge(v)

			if v1370 > 0 and v ~= "Sovereign Relic" and (not v1367 or v1370 < v1367) then
				v1366 = v
				v1367 = v1370
			end
		end

		return v1366
	end
end

t141.keeperStep = function()
	if not v52("autoKeeper") then
		t141.knote = "Off"

		return
	end

	if t21.busyWith or t20.reeling() or t20.shaking() or v65("keeper", 8) then
		return
	end

	local v1371 = t141.record()

	if not v1371 or not v1371.keeperboundActive then
		t141.knote = "Your equipped rod isn't Keeperbound"

		return
	end

	local v1372 = v68(v1371.power, 100)

	if v68(t3.keeperMin, 50) <= v1372 then
		t141.knote = "Power " .. math.floor(v1372) .. "%, no refill needed yet"

		return
	end

	local v1373 = t141.keeperRelic()

	if not v1373 then
		t141.knote = "Power " .. math.floor(v1372) .. "%, but you have no relics that recharge it"

		return
	end

	if t141.needNight() then
		t141.knote = "Power " .. math.floor(v1372) .. "%, waiting for night to refill"

		return
	end

	local CFrame_ = v82() and v82().CFrame
	local n16 = 0

	for i = 1, 10 do
		local v1377, v1378 = t141.use(v1373)

		if not v1377 then
			t141.knote = tostring(v1378)

			break
		end

		n16 += 1
		task.wait(1.5)

		local v1379 = t141.record()

		if v1379 and v52("keeperMax") and not (v68(v1379.power, 100) >= 99) then
			v1373 = t141.keeperRelic()

			if v1373 then
				continue
			end
		end

		break
	end

	if n16 > 0 then
		t141.knote = "Refilled power " .. n16 .. " time(s), still watching it"
		t8.add("Refilled Keeperbound power " .. n16 .. " time(s)", "keeper" .. os.time())
	end

	local v1380 = v82()

	if v1380 and CFrame_ and (v1380.Position - CFrame_.Position).Magnitude > 15 then
		if t22.pos and v52("useSpot") then
			t22.back()
		else
			t21.tp(CFrame_.Position)
		end
	end
end
t139.npc = function()
	return t23.npc(nil, "Merlin")
end

do
	t139.remote = function(p176)
		local v1381 = t139.npc()

		if not v1381 then
			return nil, nil
		end

		for _, descendant in ipairs(v1381:GetDescendants()) do
			if descendant:IsA("RemoteFunction") or descendant:IsA("RemoteEvent") then
				if descendant.Name:lower() == p176 then
					return descendant, v1381
				end
			end
		end

		return nil, v1381
	end
end

t139.buy = function(p177, p178)
	local v1384 = v82()
	local CFrame_ = v1384 and v1384.CFrame
	local _, v1387 = t139.remote(p177)

	if not v1387 then
		t23.go("Merlins Hut")
		task.wait(2.5)

		local _, v1389 = t139.remote(p177)

		v1387 = v1389
	end

	if not v1387 then
		t139.note = "Couldn't find Merlin (he's at Merlins Hut, needs level 30)"

		return 0
	end

	t21.busyWith = "shopping at Merlin"
	t23.goNpc(v1387)
	task.wait(0.6)

	local v1390 = t139.remote(p177)

	if not v1390 then
		t21.busyWith = nil

		local v1391 = p177 == "power" and {
			"relic",
			"enchant",
			"power"
		} or { "luck" }
		local n17 = 0
		local n18 = 1
		local max = math.max
		local v1395 = p178 or 1

		for i = n18, max(v1395, 1) do
			if (not (v68(t3.merlinKeep, 0) > 0) or not (t15.coins() < v68(t3.merlinKeep, 0))) and t140.say("Merlin", v1391) then
				n17 += 1

				continue
			end

			break
		end

		t139.note = n17 > 0 and "Bought " .. n17 .. " from Merlin" or "Merlin: " .. t140.note

		return n17
	end

	local n19 = 0
	local n20 = 1
	local v1399 = p178 or 1

	for i = n20, math.max(v1399, 1) do
		if v68(t3.merlinKeep, 0) > 0 and t15.coins() < v68(t3.merlinKeep, 0) then
			t139.note = "Stopped, you're below your coin limit"

			break
		end

		local v1401

		if v1390:IsA("RemoteFunction") then
			v1401 = t14.invoke(v1390, 10)
		else
			v1401 = t14.fire(v1390)
		end

		if v1401 then
			n19 += 1
		end

		task.wait(0.5)
	end

	t21.busyWith = nil

	if v52("merlinBack") and CFrame_ then
		if t22.pos and v52("useSpot") then
			t22.back()
		else
			t21.tp(CFrame_.Position)
		end
	end

	t139.note = "Bought " .. n19 .. " from Merlin (" .. (p177 == "power" and "Enchant Relic" or "Luck") .. ")"
	t8.add(t139.note, "merlin" .. os.time())

	return n19
end

do
	t139.step = function()
		if not (not v52("autoMerlinLuck") or t21.busyWith or t20.reeling()) then
			if not t20.shaking() then
				if v65("merlinluck", math.max(v68(t3.merlinLuckMins, 15), 1) * 60) then
					return
				end

				t139.buy("luck", 1)

				return
			end
		end
	end
end

do
	t94.npcRemote = function()
		local v1402 = t23.npc(nil, "Appraiser")

		if not v1402 then
			return nil, nil
		end

		for _, descendant in ipairs(v1402:GetDescendants()) do
			if not descendant:IsA("RemoteFunction") then
				continue
			end

			if descendant.Name:lower():find("appraise", 1, true) then
				return descendant, v1402
			end
		end

		return nil, v1402
	end
end

do
	t94.once = function()
		if not v52("appraiseNpc") then
			return t14.invoke("RF/AppraiseAnywhere/Fire", 10)
		end

		local v1405, v1406 = t94.npcRemote()

		if not v1406 then
			t23.go("Moosewood")
			task.wait(2.5)
			v1405, v1406 = t94.npcRemote()
		end

		if not v1406 then
			return false
		end

		local v1407 = v82()
		local v1408 = t21.posOf(v1406:FindFirstChild("HumanoidRootPart") or v1406)

		if v1407 and v1408 and (v1408 - v1407.Position).Magnitude > 15 then
			t23.goNpc(v1406)
			task.wait(0.5)
			v1405 = t94.npcRemote()
		end

		if v1405 then
			return t14.invoke(v1405, 10)
		end

		return t140.say(v1406.Name, {
			"appraise",
			"yes"
		})
	end
end

t4.Spawns = {
	note = "Off",
	got = 0
}

do
	t4.Spawns.visit = function(p179, p180, p181, p182)
		local v1409 = v82()
		local Root = p179:FindFirstChild("Root")
		local Prompt = Root and Root:FindFirstChild("Prompt")

		if not v1409 or not Prompt or not Prompt:IsA("ProximityPrompt") or not Prompt.Enabled then
			return false
		end

		local v1412 = t21.posOf(Root)

		if v1412 then
			local Magnitude = (v1412 - v1409.Position).Magnitude

			if not ((p182 or v68(t3.itemDist, 1500)) < Magnitude) then
				if v65("spawn:" .. p179:GetFullName(), 60) then
					return false
				end

				t21.busyWith = "collecting " .. tostring(p181)

				local CFrame_ = v1409.CFrame

				t14.fire("RE/FishingRod/Reset")
				t21.tp(v1412 + Vector3.new(0, 3, 0))
				task.wait(0.4)

				local v1415, v1416 = t14.invoke(p180, 10, p181)

				if not v1415 or v1416 ~= true then
					if type(fireproximityprompt) == "function" then
						pcall(fireproximityprompt, Prompt)
					end
				end

				task.wait(0.3)

				if t22.pos and v52("useSpot") then
					t22.back()
				else
					t21.tp(CFrame_.Position)
				end

				t21.busyWith = nil

				local Spawns = t4.Spawns

				Spawns.got += 1
				t4.Spawns.note = "Collected " .. tostring(p181) .. " (" .. t4.Spawns.got .. " so far)"
				t8.add(t4.Spawns.note, "spawn" .. t4.Spawns.got)

				return true
			end
		end

		return false
	end
end

do
	t4.Spawns.step = function()
		if not (v52("autoSpawns") or v52("autoFreeItems") or v52("autoGifts")) then
			t4.Spawns.note = "Off"

			return
		end

		if t21.busyWith or t20.reeling() or t20.shaking() or v65("spawns", 3) then
			return
		end

		if v52("autoGifts") then
			for _, v in ipairs(v1308("GiftRodGift")) do
				if not (not v.Parent or v:GetAttribute("CollectedLocal") or v65("gift:" .. tostring(v), 20)) then
					local CollectGift, v1421 = t14.invoke("RF/GiftRod/CollectGift", 8, v)

					if CollectGift and v1421 then
						local Spawns = t4.Spawns

						Spawns.got += 1
						t4.Spawns.note = "Collected a rod gift (" .. t4.Spawns.got .. " so far)"
					end
				end
			end
		end

		if v52("autoSpawns") then
			for _, v in ipairs(v1308("ItemSpawn")) do
				if t4.Spawns.visit(v, "RF/ItemSpawnCollect", v.Name) then
					return
				end
			end
		end

		if v52("autoFreeItems") then
			for _, v in ipairs(v1308("ItemCollector")) do
				local attribute = v:GetAttribute("ItemName")

				if attribute and t4.Spawns.visit(v, "RF/ItemCollectorCollect", attribute) then
					return
				end
			end
		end

		t4.Spawns.note = "Nothing to collect right now (" .. t4.Spawns.got .. " so far)"
	end
end

t4.Extra = {}
t4.Extra.claims = function()
	if v52("autoChallenges") and not v65("challenges", 90) then
		local v1428 = t15.data()
		local Challenges = v1428 and v1428.Challenges
		local pairs_ = pairs
		local v1431 = type(Challenges) == "table" and Challenges or {}

		for k in pairs_(v1431) do
			task.spawn(t14.invoke, "RF/Challenges/Claim", 10, k)
			task.wait(0.3)
		end
	end

	if v52("autoGroup") and not v65("groupreward", 3600) then
		t14.fire("claimGroupReward")
	end

	if v52("autoPilgrim") and not v65("pilgrim", 120) then
		task.spawn(t14.invoke, "RF/PilgrimTracker/Spin", 10)
	end

	if v52("autoOllie") and not v65("ollieextra", 60) then
		t14.fire("RE/Companion/OllieOtter/ClaimTreasure")
	end
end
t4.CagePlace = {
	note = "Off",
	placed = 0
}

do
	t4.CagePlace.lib = function()
		local crabcages = t14.lib("crabcages")

		return type(crabcages) == "table" and type(crabcages.byName) == "table" and crabcages.byName or nil
	end
end

t4.CagePlace.owned = function()
	local v1434 = t4.CagePlace.lib()

	v1434 = v1434 or {}

	local t146 = {}
	local t147 = {}

	for _, v in pairs(t15.inventory()) do
		if type(v) == "table" and v.name and v1434[v.name] and not t146[v.name] then
			t146[v.name] = true
			table.insert(t147, v.name)
		end
	end

	return v100(t147)
end

do
	t4.CagePlace.step = function()
		if not v52("autoPlaceCages") then
			t4.CagePlace.note = "Off"

			return
		end

		if t21.busyWith or t20.reeling() or t20.shaking() or v65("cageplace", math.max(v68(t3.cageGap, 1), 0.2)) then
			return
		end

		local v1439 = t4.CagePlace.lib()
		local CrabCageController = t14.ctrl("CrabCageController")

		if not v1439 or type(CrabCageController) ~= "table" or type(CrabCageController.Place) ~= "function" then
			t4.CagePlace.note = "Crab cages aren't ready yet"

			return
		end

		local cagePick = type(t3.cagePick) == "string" and t3.cagePick or t4.CagePlace.owned()[1]

		if not cagePick or not v1439[cagePick] or not t138.idOf(cagePick) then
			t4.CagePlace.note = "No crab cages in your backpack"

			return
		end

		local v1442 = t15.data()
		local n21 = 0
		local CrabCages = type(v1442 and v1442.CrabCages) == "table" and v1442.CrabCages or {}

		for _ in pairs(CrabCages) do
			n21 += 1
		end

		if v68(t3.cageMax, 10) <= n21 then
			t4.CagePlace.note = n21 .. " cages out (your limit), waiting for them to fill"

			return
		end

		local v1446 = v82()

		if not v1446 then
			return
		end

		local shared = ReplicatedStorage:FindFirstChild("shared")
		local modules = shared and shared:FindFirstChild("modules")
		local v1449 = t14.require(modules and modules:FindFirstChild("SharedCrabCage"), "mod:SharedCrabCage")
		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		raycastParams.FilterDescendantsInstances = { v81() }
		raycastParams.IgnoreWater = false

		local Id = v1439[cagePick].Id

		for i = 1, 20 do
			local v1453 = math.random() * math.pi * 2
			local v1454 = math.random(6, 30)
			local hit = workspace:Raycast(v1446.Position + Vector3.new(math.cos(v1453) * v1454, 40, math.sin(v1453) * v1454), Vector3.new(0, -140, 0), raycastParams)

			if not hit or hit.Material ~= Enum.Material.Water then
				continue
			end

			local v1456 = CFrame.new(hit.Position) * CFrame.Angles(0, math.random() * math.pi * 2, 0)
			local v1457 = true

			if type(v1449) == "table" and type(v1449.FindZone) == "function" then
				local ok, result = pcall(v1449.FindZone, v1449, v1456, Id)

				v1457 = ok and result and true or false
			end

			if not v1457 then
				continue
			end

			t21.busyWith = "placing a crab cage"
			t14.fire("RE/FishingRod/Reset")
			t138.hold(cagePick)
			task.wait(0.35)

			local ok = pcall(CrabCageController.Place, CrabCageController, cagePick, v1456)

			task.wait(0.4)
			t21.busyWith = nil

			if ok then
				local CagePlace = t4.CagePlace

				CagePlace.placed += 1
				t4.CagePlace.note = "Placed " .. t4.CagePlace.placed .. " cages (" .. n21 + 1 .. " out now)"
			end

			return
		end

		t4.CagePlace.note = "No crab cage water close by, stand next to crab water"
	end
end

t4.Shield = {
	hooked = false,
	blocked = 0
}
t4.Shield.need = function()
	return v52("blockDamage") or v52("blockDrown") or v52("stayActive")
end
t4.Shield.hook = function()
	if t4.Shield.hooked or not t4.Shield.need() then
		return
	end

	if type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then
		return
	end

	t4.Shield.hooked = true

	local newcclosure_ = type(newcclosure) == "function" and newcclosure or function(p183)
		return p183
	end
	local v1463

	v1463 = hookmetamethod(game, "__namecall", newcclosure_(function(p184, ...)
		if t2.alive and typeof(p184) == "Instance" and getnamecallmethod() == "FireServer" then
			local Name = p184.Name

			if Name == "clientTakeDamage" and t3.blockDamage == true then
				local Shield = t4.Shield

				Shield.blocked += 1

				return nil
			end

			if Name == "drown" and t3.blockDrown == true then
				local Shield = t4.Shield

				Shield.blocked += 1

				return nil
			end

			if Name == "idleReport" and t3.antiAfk == true then
				return nil
			end

			if Name == "afk" and t3.stayActive == true and ... == true then
				return nil
			end
		end

		return v1463(p184, ...)
	end))
end
t4.Shield.step = function()
	t4.Shield.hook()

	if v52("stayActive") and not v65("stayactive", 60) then
		t14.fire("afk", false)
	end
end

do
	t4.Shield.text = function()
		if type(hookmetamethod) == "function" then
			return t4.Shield.hooked and "Active, blocked " .. t4.Shield.blocked .. " hits so far" or "Turn one on to start"
		end

		return "Your executor can't block these (needs hookmetamethod)"
	end
end

t4.Staff = {
	note = "Checking...",
	seen = setmetatable({}, {
		__mode = "k"
	})
}
t4.Staff.WORDS = {
	"mod",
	"admin",
	"dev",
	"owner",
	"staff",
	"manager",
	"contributor",
	"tester",
	"intern"
}

do
	t4.Staff.rank = function(p185)
		local ok, result = pcall(function()
			return p185:GetRoleInGroup(7381705)
		end)

		if not ok or type(result) ~= "string" then
			return nil
		end

		local v1469 = result:lower()

		for _, word in ipairs(t4.Staff.WORDS) do
			if not v1469:find(word, 1, true) then
				continue
			end

			return result
		end

		return nil
	end
end

t4.Staff.check = function(p186)
	if p186 ~= LocalPlayer then
		if t4.Staff.seen[p186] == nil then
			t4.Staff.seen[p186] = false
			task.spawn(function()
				local v1472 = t4.Staff.rank(p186)

				t4.Staff.seen[p186] = v1472 or false

				if v1472 then
					if v52("staffAlert") then
						v64("Staff Joined", p186.Name .. " (" .. v1472 .. ") is in your server!", "Warning")
						task.spawn(t32.send, "Staff Joined", p186.Name .. " (" .. v1472 .. ") joined the server", 15680580, true)
					end

					if v52("staffLeave") then
						task.wait(0.5)

						if not t33.go(true) then
							LocalPlayer:Kick("NEOX HUB: staff joined (" .. p186.Name .. ")")
						end
					end
				end
			end)

			return
		end
	end
end
t4.Staff.step = function()
	local t148 = {}

	for _, player in ipairs(Players:GetPlayers()) do
		t4.Staff.check(player)

		if t4.Staff.seen[player] then
			table.insert(t148, player.Name .. " (" .. t4.Staff.seen[player] .. ")")
		end
	end

	t2.staffHere = #t148 > 0
	t4.Staff.note = #t148 > 0 and "Staff here: " .. table.concat(t148, ", ") or "No staff in this server"
end
t4.ClickTp = {
	hooked = false
}
t4.ClickTp.hook = function()
	if t4.ClickTp.hooked then
		return
	end

	t4.ClickTp.hooked = true

	local mouse = LocalPlayer:GetMouse()

	v55(UserInputService.InputBegan, function(p187, p188)
		if p188 or not v52("clickTp") then
			return
		end

		if p187.UserInputType == Enum.UserInputType.MouseButton1 and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
			local Hit = mouse.Hit

			if Hit then
				t21.tp(Hit.Position + Vector3.new(0, 3, 0))
			end
		end
	end)
end
t4.QuestItems = {
	note = "Off",
	got = 0
}

do
	t4.QuestItems.list = function()
		local t149 = {}
		local LocalQuestProps = workspace:FindFirstChild("LocalQuestProps")
		local children = LocalQuestProps and LocalQuestProps:GetChildren() or {}

		for _, child in ipairs(children) do
			for _, descendant in ipairs(child:GetDescendants()) do
				if descendant:IsA("ProximityPrompt") and descendant.Name == "QuestPropPrompt" and descendant.Enabled then
					table.insert(t149, {
						prompt = descendant,
						set = child.Name
					})
				end
			end
		end

		return t149
	end
end

do
	t4.QuestItems.step = function()
		if not v52("autoQuestItems") then
			t4.QuestItems.note = "Off"

			return
		end

		if t21.busyWith or t20.reeling() or t20.shaking() or v65("questitems", 2) then
			return
		end

		local v1485 = v82()

		if not v1485 then
			return
		end

		for _, v in ipairs(t4.QuestItems.list()) do
			local Parent = v.prompt.Parent
			local Parent2 = Parent

			while Parent2 and Parent2.Parent and Parent2.Parent.Name ~= v.set do
				Parent2 = Parent2.Parent
			end

			local attribute = Parent2 and Parent2:GetAttribute("PropId") or Parent and Parent:GetAttribute("PropId")
			local v1491 = Parent and t21.posOf(Parent)

			if not v1491 or v65("qprop:" .. v.set .. tostring(attribute), 20) then
				continue
			end

			t21.busyWith = "collecting a quest item"

			local CFrame_ = v1485.CFrame

			t14.fire("RE/FishingRod/Reset")
			t21.tp(v1491 + Vector3.new(0, 3, 0))
			task.wait(0.4)

			if type(fireproximityprompt) == "function" then
				pcall(fireproximityprompt, v.prompt)
			end

			if attribute then
				t14.fire("RE/QuestProps/Interact", v.set, attribute)
			end

			task.wait(0.4)

			if t22.pos and v52("useSpot") then
				t22.back()
			else
				t21.tp(CFrame_.Position)
			end

			t21.busyWith = nil

			local QuestItems = t4.QuestItems

			QuestItems.got += 1
			t4.QuestItems.note = "Collected " .. t4.QuestItems.got .. " quest items"
			t8.add(t4.QuestItems.note, "qitem" .. t4.QuestItems.got)

			return
		end

		t4.QuestItems.note = "No quest items to collect right now (" .. t4.QuestItems.got .. " so far)"
	end
end

t4.Trades = {
	hooked = false,
	declined = 0
}
t4.Trades.hook = function()
	if t4.Trades.hooked then
		return
	end

	local TradeStarted = t14.net("RE/Trade/TradeStarted")

	if not TradeStarted then
		return
	end

	t4.Trades.hooked = true
	v55(TradeStarted.OnClientEvent, function()
		if v52("declineTrades") then
			task.wait(0.3)
			t14.fire("RE/Trade/CancelTrade")
			t14.fire("RE/Trade/CancelRequest")

			local Trades = t4.Trades

			Trades.declined += 1
			v64("Trades", "Declined a trade.", "Info")
		end
	end)
end
t4.Prompts = {
	saved = setmetatable({}, {
		__mode = "k"
	}),
	hooked = false
}
t4.Prompts.apply = function(p189)
	if not p189:IsA("ProximityPrompt") then
		return
	end

	if not t4.Prompts.saved[p189] then
		t4.Prompts.saved[p189] = {
			p189.HoldDuration,
			p189.MaxActivationDistance
		}
	end

	local v1496 = t4.Prompts.saved[p189]

	p189.HoldDuration = v52("instantPrompts") and 0 or v1496[1]
	p189.MaxActivationDistance = v52("longPrompts") and math.max(v1496[2] * 2, 20) or v1496[2]
end

do
	local function refresh()
		if not t4.Prompts.hooked and (v52("instantPrompts") or v52("longPrompts")) then
			t4.Prompts.hooked = true
			v55(workspace.DescendantAdded, function(p190)
				if p190:IsA("ProximityPrompt") and (v52("instantPrompts") or v52("longPrompts")) then
					task.defer(t4.Prompts.apply, p190)
				end
			end)
		end

		task.spawn(function()
			local descendants = workspace:GetDescendants()

			for i, descendant in ipairs(descendants) do
				if descendant:IsA("ProximityPrompt") and (t4.Prompts.saved[descendant] or v52("instantPrompts") or v52("longPrompts")) then
					pcall(t4.Prompts.apply, descendant)
				end

				if i % 1500 == 0 then
					task.wait()
				end
			end
		end)
	end

	t4.Prompts.refresh = refresh
end

t4.Look = {
	hooked = false,
	tags = setmetatable({}, {
		__mode = "k"
	})
}
t4.Look.frame = function()
	local timeLook = t3.timeLook

	if timeLook == "Always Day" then
		Lighting.ClockTime = 14
	elseif timeLook == "Always Night" then
		Lighting.ClockTime = 0
	elseif timeLook == "Sunset" then
		Lighting.ClockTime = 18
	end
end

do
	t4.Look.streamer = function()
		if not (v52("streamer") or next(t4.Look.tags) ~= nil) then
			return
		end

		local v1502 = v81()

		if not v1502 then
			return
		end

		for _, descendant in ipairs(v1502:GetDescendants()) do
			if descendant:IsA("BillboardGui") then
				if v52("streamer") then
					if t4.Look.tags[descendant] == nil then
						t4.Look.tags[descendant] = descendant.Enabled
					end

					descendant.Enabled = false
				elseif t4.Look.tags[descendant] ~= nil then
					descendant.Enabled = t4.Look.tags[descendant]
					t4.Look.tags[descendant] = nil
				end
			end
		end
	end
end

t4.Cutscenes = {
	wrapped = false,
	skipped = 0
}
t4.Cutscenes.wrap = function()
	if t4.Cutscenes.wrapped or not v52("skipCutscenes") then
		return
	end

	local CutsceneController = t14.ctrl("CutsceneController")

	if type(CutsceneController) ~= "table" or type(CutsceneController.StartCutscene) ~= "function" then
		return
	end

	t4.Cutscenes.wrapped = true

	local StartCutscene = CutsceneController.StartCutscene

	CutsceneController.StartCutscene = function(p191, p192, ...)
		if t2.alive and t3.skipCutscenes == true then
			if tostring(p192):lower() ~= "death" then
				local Cutscenes = t4.Cutscenes

				Cutscenes.skipped += 1

				return
			end
		end

		return StartCutscene(p191, p192, ...)
	end
end
t4.Bag = {}

do
	t4.Bag.summary = function()
		local t150 = {}
		local n22 = 0
		local n23 = 0
		local n24 = 0
		local v1512

		for _, v in pairs(t15.inventory()) do
			if type(v) == "table" and v.name and t17.isFish(v.name) then
				n22 += 1

				local v1515 = t17.rarity(v.name) or "Unknown"

				t150[v1515] = (t150[v1515] or 0) + 1

				if t49.mutation(v) then
					n23 += 1
				end

				if type(v.sub) == "table" and v.sub.Favourited then
					n24 += 1
				end

				if v1512 then
					local v1516 = t49.weight(v)

					if not (t49.weight(v1512) < v1516) then
						continue
					end
				end

				v1512 = v
			end
		end

		local t151 = {}

		for _, v in ipairs(t17.rarityList()) do
			if t150[v] then
				table.insert(t151, v .. " " .. t150[v])
			end
		end

		local v1521 = "Fish In Backpack: " .. n22 .. " | Mutated: " .. n23 .. " | Favourited: " .. n24
		local v1522 = "By Rarity: " .. (#t151 > 0 and table.concat(t151, " | ") or "None")
		local heaviest = v1512 and t49.label(v1512) or "None"
		local v1524 = "Worth: " .. t93.text()
		local t152 = {
			v1521,
			v1522,
			"Heaviest: " .. heaviest,
			v1524
		}

		return table.concat(t152, "\n")
	end
end

do
	t4.Bag.favAll = function(p193)
		local n25 = 0

		for k, v in pairs(t15.inventory()) do
			if type(v) == "table" and type(v.sub) == "table" and v.name and t17.isFish(v.name) then
				if (p193 == false or t50.match(v)) and v.sub.Favourited == true ~= p193 then
					if t14.fire("RE/Backpack/Favourite", k, p193) then
						n25 += 1
					end

					if n25 % 10 == 0 then
						task.wait(0.1)
					end
				end
			end
		end

		return n25
	end
end

t4.RodInfo = {}
t4.RodInfo.stats = function(p194)
	local v1528 = (t14.lib("rods") or {})[p194]

	if type(v1528) == "table" then
		return v1528
	end

	return nil
end
t4.RodInfo.text = function()
	local rod = t15.rodName()
	local v1530 = t4.RodInfo.stats(rod)

	if not v1530 then
		return "Equip a rod to see its stats"
	end

	local function v1531(p195)
		local v1532 = tonumber(p195)

		if not v1532 then
			return "?"
		end

		if v1532 == math.huge then
			return "Infinite"
		end

		return tostring(math.floor(v1532 * 100) / 100)
	end

	local t153 = {
		"Rod: " .. rod,
		"Luck: " .. v1531(v1530.Luck) .. "% | Lure Speed: " .. v1531(v1530.LureSpeed) .. "%",
		"Strength: " .. v1531(v1530.Strength) .. " | Resilience: " .. v1531(v1530.Resilience) .. "% | Control: " .. v1531(v1530.Control),
		"Line Distance: " .. v1531(v1530.LineDistance)
	}

	return table.concat(t153, "\n")
end
t4.RodInfo.best = function(p196)
	local v1534
	local v1535

	for _, v in ipairs(t15.ownedRods()) do
		local v1538 = t4.RodInfo.stats(v)
		local v1539 = v1538 and tonumber(v1538[p196])

		if v1539 and v1539 ~= math.huge and (not v1535 or v1535 < v1539) then
			v1534 = v
			v1535 = v1539
		end
	end

	return v1534, v1535
end

do
	local function bestText()
		local t154 = {}

		for _, v in ipairs({
			{
				"Luck",
				"Most Luck"
			},
			{
				"LureSpeed",
				"Fastest Lure"
			},
			{
				"Strength",
				"Strongest"
			},
			{
				"Control",
				"Most Control"
			},
			{
				"Resilience",
				"Most Resilience"
			}
		}) do
			local v1544, v1545 = t4.RodInfo.best(v[1])

			table.insert(t154, v[2] .. ": " .. (v1544 and v1544 .. " (" .. math.floor(v1545 * 100) / 100 .. ")" or "?"))
		end

		return table.concat(t154, "\n")
	end

	t4.RodInfo.bestText = bestText
end

t4.Extra2 = {}
t4.Extra2.step = function()
	t4.Trades.hook()
	t4.Cutscenes.wrap()
	t4.Look.streamer()
end

do
	t4.RodInfo.nextText = function()
		local rods = t14.lib("rods") or {}
		local v1547 = v96(t15.ownedRods())
		local v1548 = t4.RodInfo.stats(t15.rodName())
		local v1549 = v1548 and tonumber(v1548.Luck) or 0
		local t155 = {}

		for k, rod in pairs(rods) do
			if not (type(k) ~= "string" or type(rod) ~= "table" or v1547[k] or rod.Unpurchasable) then
				local v1553 = tonumber(rod.Price)

				if v1553 and v1553 > 0 and v1553 ~= math.huge then
					if v1549 < (tonumber(rod.Luck) or 0) then
						table.insert(t155, {
							name = k,
							price = v1553,
							luck = tonumber(rod.Luck) or 0
						})
					end
				end
			end
		end

		table.sort(t155, function(p197, p198)
			return p197.price < p198.price
		end)

		if #t155 == 0 then
			return "No better rods to buy with coins"
		end

		local t156 = {}

		for i = 1, math.min(#t155, 6) do
			local v1556 = t155[i]
			local v1557 = t15.coins() >= v1556.price and " (you can afford it)" or ""

			table.insert(t156, v1556.name .. ": " .. v76(v1556.price) .. " coins, " .. v1556.luck .. "% luck" .. v1557)
		end

		return table.concat(t156, "\n")
	end
end

t76.allWeathers = function()
	local weathers = t14.lib("weathers")
	local t157 = {}
	local v1560 = type(weathers) == "table" and weathers or {}

	for k, v in pairs(v1560) do
		if type(k) == "string" and type(v) == "table" then
			table.insert(t157, k)
		end
	end

	if #t157 == 0 then
		return t76.weathers()
	end

	return v100(t157)
end

do
	t76.huntNames = function()
		local shared = ReplicatedStorage:FindFirstChild("shared")
		local modules = shared and shared:FindFirstChild("modules")
		local library = modules and modules:FindFirstChild("library")
		local fish = library and library:FindFirstChild("fish")
		local v1567 = t14.require(fish and fish:FindFirstChild("zones"), "lib:fishzones")
		local t158 = {}
		local t159 = {}
		local v1570 = type(v1567) == "table" and v1567 or {}

		for k, v in pairs(v1570) do
			if type(k) == "string" and type(v) == "table" and v.IsHunt then
				local DisplayName = type(v.DisplayName) == "string" and v.DisplayName or k

				if not t158[DisplayName] then
					t158[DisplayName] = true
					table.insert(t159, DisplayName)
				end
			end
		end

		for _, event in ipairs(t104.EVENTS) do
			if not t158[event] then
				t158[event] = true
				table.insert(t159, event)
			end
		end

		return v100(t159)
	end
end

do
	t76.activeWeathers = function()
		local t160 = {}
		local world = ReplicatedStorage:FindFirstChild("world")
		local weather = world and world:FindFirstChild("weather")

		if weather and weather:IsA("ValueBase") then
			table.insert(t160, tostring(weather.Value))

			for _, child in ipairs(weather:GetChildren()) do
				if child:IsA("ValueBase") then
					table.insert(t160, tostring(child.Value))
				end
			end
		end

		return t160
	end
end

t4.HopUntil = {
	file = "NEOX HUB/Fisch_HopUntil.json",
	note = "Off",
	started = os.clock(),
	done = false
}
t4.HopUntil.read = function()
	local ok, result = pcall(function()
		if type(isfile) == "function" and isfile(t4.HopUntil.file) then
			return v88(readfile(t4.HopUntil.file))
		end

		return nil
	end)
	local v1583 = ok and type(result) == "table" and result or nil

	return v1583
end

do
	t4.HopUntil.write = function(p199)
		pcall(function()
			if type(writefile) ~= "function" then
				return
			end

			if not (type(isfolder) ~= "function" or type(makefolder) ~= "function" or isfolder("NEOX HUB")) then
				makefolder("NEOX HUB")
			end

			writefile(t4.HopUntil.file, HttpService:JSONEncode(p199))
		end)
	end
end

t4.HopUntil.found = function(p200)
	local events = p200.events or {}
	local weathers = p200.weathers or {}
	local t161 = {}
	local v1587 = tostring(t76.val("event") or "")
	local adminEvent = t76.val("admin_event") or ""

	do
		local values = table.pack(v1587, tostring(adminEvent))

		table.move(values, 1, values.n, 1, t161)
	end

	local zones = workspace:FindFirstChild("zones")
	local fishing = zones and zones:FindFirstChild("fishing")
	local children = fishing and fishing:GetChildren() or {}

	for _, child in ipairs(children) do
		table.insert(t161, child.Name)
	end

	for _, line in ipairs(t104.lines) do
		table.insert(t161, line)
	end

	for _, event in ipairs(events) do
		local v1599 = tostring(event):lower()

		for _, v in ipairs(t161) do
			if v == "" then
				continue
			end

			if v:lower():find(v1599, 1, true) then
				return "Found " .. event
			end
		end
	end

	local v1602 = t76.activeWeathers()

	for _, weather in ipairs(weathers) do
		for _, v in ipairs(v1602) do
			if v == weather then
				return "Found " .. weather .. " weather"
			end
		end
	end

	if p200.luck and v68(t76.val("luck_Server"), 1) > 1 then
		return "Found a server luck boost"
	end

	if p200.mutLuck and v68(t76.val("luck_Mutation"), 1) > 1 then
		return "Found a mutation luck boost"
	end

	if p200.shinyLuck and v68(t76.val("luck_Shiny"), 1) > 1 then
		return "Found a shiny luck boost"
	end

	return nil
end

do
	t4.HopUntil.start = function()
		local t162 = {}
		local t163 = {}
		local hopEvents = type(t3.hopEvents) == "table" and t3.hopEvents or {}

		for k in pairs(hopEvents) do
			table.insert(t162, k)
		end

		local hopWeathers = type(t3.hopWeathers) == "table" and t3.hopWeathers or {}

		for k in pairs(hopWeathers) do
			table.insert(t163, k)
		end

		if not (#t162 ~= 0 or #t163 ~= 0 or v52("hopLuck") or v52("hopMutLuck") or v52("hopShinyLuck")) then
			v64("Hop Until", "Pick at least one event, weather or boost.", "Warning")

			return false
		end

		t4.HopUntil.write({
			active = true,
			events = t162,
			weathers = t163,
			luck = v52("hopLuck"),
			mutLuck = v52("hopMutLuck"),
			shinyLuck = v52("hopShinyLuck"),
			wait = v68(t3.hopWait, 10),
			hops = 0
		})
		t4.HopUntil.started = os.clock()
		t4.HopUntil.done = false

		return true
	end
end

t4.HopUntil.stop = function()
	local v1613 = t4.HopUntil.read() or {}

	v1613.active = false
	t4.HopUntil.write(v1613)
	t4.HopUntil.note = "Off"
end

do
	t4.HopUntil.step = function()
		if t4.HopUntil.done then
			return
		end

		local v1614 = t4.HopUntil.read()

		if not v1614 or not v1614.active then
			t4.HopUntil.note = "Off"

			return
		end

		if not t5.prem and os.clock() - t2.startClock > 15 then
			t4.HopUntil.stop()
			t4.HopUntil.note = "Off"

			return
		end

		local v1615 = t4.HopUntil.found(v1614)

		if v1615 then
			t4.HopUntil.done = true
			v1614.active = false
			t4.HopUntil.write(v1614)
			t4.HopUntil.note = v1615 .. " after " .. v68(v1614.hops, 0) .. " hops!"
			v64("Hop Until", t4.HopUntil.note, "Success")
			task.spawn(t32.send, "Hop Until", t4.HopUntil.note, 2278750, true)
			pcall(function()
				t5.els.HopUntilOn:Set(false)
			end)

			return
		end

		local v1616 = math.ceil(v68(v1614.wait, 10) - (os.clock() - t4.HopUntil.started))

		if v1616 > 0 then
			t4.HopUntil.note = "Not here, hopping in " .. v1616 .. "s (hop " .. v68(v1614.hops, 0) + 1 .. ")"

			return
		end

		if v65("hopuntil", 15) then
			return
		end

		v1614.hops = v68(v1614.hops, 0) + 1
		t4.HopUntil.write(v1614)
		t4.HopUntil.note = "Hopping (hop " .. v1614.hops .. ")..."

		if not t33.go(false) then
			t4.HopUntil.note = "No other server found, trying again"
		end
	end
end

t4.Rep = {
	note = "Off",
	claimed = 0
}

do
	t4.Rep.folder = function()
		local client = ReplicatedStorage:FindFirstChild("client")
		local modules = client and client:FindFirstChild("modules")
		local v1619 = t14.require(modules and modules:FindFirstChild("legacyLocalPlayerData"), "mod:lpd")

		if type(v1619) ~= "table" or type(v1619.fetch) ~= "function" then
			return nil
		end

		local ok, result = pcall(v1619.fetch)

		return ok and typeof(result) == "Instance" and result or nil
	end
end

do
	t4.Rep.step = function()
		if not (v52("autoRepClaim") or v52("autoRepAccept")) then
			t4.Rep.note = "Off"

			return
		end

		if v65("rep", 10) then
			return
		end

		local v1622 = t4.Rep.folder()
		local ReputationQuests = v1622 and v1622:FindFirstChild("ReputationQuests")

		if not ReputationQuests then
			t4.Rep.note = "Faction quests aren't loaded yet"

			return
		end

		local QuestController = t14.ctrl("QuestController")
		local Completed = type(QuestController) == "table" and type(QuestController.Completed) == "table" and QuestController.Completed or {}
		local QuestFinished = v1622:FindFirstChild("QuestFinished")
		local QuestActive = v1622:FindFirstChild("QuestActive")
		local n26 = 0
		local n27 = 0

		for _, child in ipairs(ReputationQuests:GetChildren()) do
			for _, child2 in ipairs(child:GetChildren()) do
				if not (QuestFinished and QuestFinished:FindFirstChild(child2.Name)) then
					if Completed[child2.Name] then
						n27 += 1

						if v52("autoRepClaim") then
							t14.fire("RE/ReputationQuests/ClaimQuest", child.Name, child2.Name)

							local Rep = t4.Rep

							Rep.claimed += 1
							t8.add("Claimed faction quest " .. child2.Name, "rep" .. child2.Name)
							task.wait(0.3)
						end
					elseif QuestActive and QuestActive:FindFirstChild(child2.Name) then
						n26 += 1
					elseif v52("autoRepAccept") then
						t14.fire("RE/ReputationQuests/SelectQuest", child.Name, child2.Name)
						task.wait(0.3)
					end
				end
			end

			if v52("autoRepAccept") and not v65("repref:" .. child.Name, 300) then
				t14.fire("RE/ReputationQuests/AskToRefreshQuests", child.Name)
			end
		end

		t4.Rep.note = "In Progress: " .. n26 .. " | Ready: " .. n27 .. " | Claimed: " .. t4.Rep.claimed
	end
end

t140.last = nil
t140.hooked = false
t140.note = "Ready"

do
	t140.hook = function()
		if t140.hooked then
			return
		end

		local dialogstart = t14.ev("dialogstart")

		if not dialogstart then
			return
		end

		t140.hooked = true
		v55(dialogstart.OnClientEvent, function(p201, p202, p203)
			t140.last = {
				a = p201,
				b = p202,
				c = p203,
				at = os.clock()
			}
		end)
	end
end

t140.npcNames = function()
	local npcs = workspace:FindFirstChild("world") and workspace.world:FindFirstChild("npcs")
	local t164 = {}
	local t165 = {}
	local descendants = npcs and npcs:GetDescendants() or {}

	for _, descendant in ipairs(descendants) do
		if descendant:IsA("Model") and descendant:FindFirstChildOfClass("Humanoid") and not t164[descendant.Name] then
			t164[descendant.Name] = true
			table.insert(t165, descendant.Name)
		end
	end

	return v100(t165)
end
t140.find = function(p204)
	local npcs = workspace:FindFirstChild("world") and workspace.world:FindFirstChild("npcs")
	local descendants = npcs and npcs:GetDescendants() or {}

	for _, descendant in ipairs(descendants) do
		if descendant:IsA("Model") and descendant.Name == p204 and descendant:FindFirstChildOfClass("Humanoid") then
			return descendant
		end
	end

	return t23.npc(nil, p204)
end

do
	t140.open = function(p205)
		t140.hook()

		if not p205 then
			return nil, "Couldn't find that NPC"
		end

		t23.goNpc(p205)
		task.wait(0.6)

		local dialogprompt = p205:FindFirstChild("dialogprompt", true)

		if not dialogprompt or not dialogprompt:IsA("ProximityPrompt") then
			dialogprompt = p205:FindFirstChildWhichIsA("ProximityPrompt", true)
		end

		if not dialogprompt then
			return nil, "That NPC has nothing to talk about"
		end

		t140.last = nil

		local now = os.clock()

		if type(fireproximityprompt) == "function" then
			pcall(fireproximityprompt, dialogprompt)
		else
			pcall(function()
				dialogprompt:InputHoldBegin()
				task.wait((dialogprompt.HoldDuration or 0) + 0.1)
				dialogprompt:InputHoldEnd()
			end)
		end

		while not t140.last and os.clock() - now < 5 do
			task.wait(0.1)
		end

		if t140.last then
			return t140.last
		end

		return nil, "The NPC didn't answer"
	end
end

t140.options = function(p206)
	local t166 = {}
	local dialog = type(p206) == "table" and type(p206.c) == "table" and p206.c.dialog or {}
	local v1650 = type(dialog) == "table" and dialog or {}

	for _, v in pairs(v1650) do
		if type(v) == "table" and type(v.choices) == "table" then
			for k, choice in pairs(v.choices) do
				if type(choice) == "table" and (typeof(choice.run) == "Instance" or choice.callback) then
					table.insert(t166, {
						text = tostring(choice.text or "?"),
						choice = choice,
						index = k,
						line = v
					})
				end
			end
		end
	end

	return t166
end

do
	local function pick(p207, p208)
		if typeof(p208.choice.run) == "Instance" then
			return t14.invoke(p208.choice.run, 10, p207.a)
		end

		return t14.invoke("RF/DialogInteract", 10, p208.line.nodeIndex, p208.index)
	end

	t140.pick = pick
end

do
	t140.say = function(p209, p210, p211)
		local v1656 = v82()
		local CFrame_ = v1656 and v1656.CFrame

		t21.busyWith = "talking to " .. tostring(p209)

		local v1658, v1659 = t140.open(p211 or t140.find(p209))
		local v1660 = false
		local v1661
		local text

		if v1658 then
			for _, v in ipairs(t140.options(v1658)) do
				local v1665 = v.text:lower()

				for _, v2 in ipairs(p210) do
					if v2 ~= "" and v1665:find(v2:lower(), 1, true) then
						text = v.text
						v1660, v1661 = t140.pick(v1658, v)

						break
					end
				end

				if text then
					break
				end
			end

			if not text then
				v1659 = "No option matched"
			end
		end

		task.wait(0.3)
		t140.close()

		if CFrame_ then
			if t22.pos and v52("useSpot") then
				t22.back()
			else
				t21.tp(CFrame_.Position)
			end
		end

		t21.busyWith = nil

		if text then
			t140.note = "Picked \"" .. text .. "\" with " .. tostring(p209) .. (v1660 and "" or " (it didn't go through)")
		else
			t140.note = tostring(v1659)
		end

		return v1660 and v1661 ~= false, t140.note
	end
end

t140.list = function(p212)
	local v1668 = v82()
	local CFrame_ = v1668 and v1668.CFrame
	local v1670, v1671 = t140.open(t140.find(p212))

	task.wait(0.2)
	t140.close()

	if CFrame_ then
		t21.tp(CFrame_.Position)
	end

	if not v1670 then
		return tostring(v1671)
	end

	local t167 = {}

	for _, v in ipairs(t140.options(v1670)) do
		table.insert(t167, v.text)
	end

	return #t167 > 0 and table.concat(t167, "\n") or "No options with actions"
end

do
	t140.step = function()
		if not v52("autoTalk") or t21.busyWith or t20.reeling() or t20.shaking() then
			return
		end

		if type(t3.talkNpc) == "string" then
			if tostring(t3.talkWords or "") ~= "" then
				if v65("autotalk", math.max(v68(t3.talkMins, 10), 1) * 60) then
					return
				end

				local t168 = {}

				for match in tostring(t3.talkWords):gmatch("[^,]+") do
					local insert = table.insert
					local v1678 = match:gsub("^%s+", ""):gsub("%s+$", "")

					insert(t168, v1678)
				end

				t140.say(t3.talkNpc, t168)

				return
			end
		end
	end
end

t4.Status = {}

do
	t4.Status.list = function()
		local StatusEffectsController = t14.ctrl("StatusEffectsController")
		local _replicator = type(StatusEffectsController) == "table" and StatusEffectsController._replicator
		local Data = type(_replicator) == "table" and _replicator.Data

		return type(Data) == "table" and Data or {}
	end
end

t4.Status.has = function(p213)
	for _, v in pairs(t4.Status.list()) do
		if type(v) == "table" and v.Id == p213 then
			return true
		end
	end

	return false
end
t4.Status.text = function()
	local t169 = {}

	for _, v in pairs(t4.Status.list()) do
		if type(v) == "table" and v.Id then
			table.insert(t169, tostring(v.Id))
		end
	end

	return #t169 > 0 and table.concat(v100(t169), ", ") or "No active boosts"
end
t4.Use = {}

do
	t4.Use.item = function(p214)
		if not t138.idOf(p214) then
			return false
		end

		t138.hold(p214)

		local v1687 = v81()
		local v1688 = v1687 and v1687:FindFirstChild(p214)

		if not v1688 or not v1688:IsA("Tool") then
			return false
		end

		pcall(v1688.Activate, v1688)
		task.wait(0.8)

		return true
	end
end

t4.Buffs = {
	note = "Off"
}
t4.Buffs.step = function()
	if t21.busyWith or t20.reeling() or t20.shaking() then
		return
	end

	if not (not v52("autoFruitcake") or v65("fruitcake", 30) or t4.Status.has("Fruitcake Frenzy")) then
		if t4.Use.item("Fruitcake") then
			t4.Buffs.note = "Ate a Fruitcake"
			t8.add(t4.Buffs.note, "fc" .. os.time())
		elseif not v52("fruitcakeBuy") or v65("fruitcakebuy", 300) then
			t4.Buffs.note = "No Fruitcake in your backpack"
		else
			t140.say("Northern Baker", {
				"fruitcake",
				"cake",
				"buy",
				"yes"
			})
			t4.Buffs.note = t140.note
		end

		return
	end

	if v52("autoBookworm") and not v65("bookworm", 120) then
		if not t4.Status.has("Bookworm Wisdom") then
			t140.say("Northern Librarian", {
				"wisdom",
				"read",
				"book",
				"study",
				"learn",
				"yes"
			})
			t4.Buffs.note = t140.note

			return
		end
	end

	if v52("autoShells") and not v65("buffshells", 20) then
		local shellPicks = type(t3.shellPicks) == "table" and t3.shellPicks or {}
		local v1690 = math.max(v68(t3.shellMins, 30), 1) * 60

		for k in pairs(shellPicks) do
			if v65("shelluse:" .. k, v1690) then
				continue
			end

			if not t4.Use.item(k) then
				t2.tried["shelluse:" .. k] = nil

				continue
			end

			t4.Buffs.note = "Used " .. k
			t8.add(t4.Buffs.note, "shell" .. k .. os.time())

			return
		end
	end
end

do
	t4.Buffs.shellNames = function()
		local items = t14.lib("items")
		local t170 = {}
		local v1694 = type(items) == "table" and items or {}

		for k, v in pairs(v1694) do
			if type(k) == "string" and type(v) == "table" and v.Consumable and k:find("Shell", 1, true) then
				table.insert(t170, k)
			end
		end

		if #t170 == 0 then
			t170 = {
				"Shell of Fortune",
				"Shell of Swiftness",
				"Shell of Depth",
				"Shell of Endurance",
				"Shell of Wrath",
				"Corrupt Shell"
			}
		end

		return v100(t170)
	end
end

t4.Shells = {
	note = "Off",
	got = 0,
	hooked = false
}

do
	t4.Shells.altar = function()
		local v1697 = v1308("ShellAltar")[1]

		return v1697, v1697 and v1697:FindFirstChildWhichIsA("ProximityPrompt", true)
	end
end

t4.Shells.hook = function()
	if t4.Shells.hooked then
		return
	end

	local AltarStart = t14.net("RE/MermaidCove/AltarStart")

	if not AltarStart then
		return
	end

	t4.Shells.hooked = true
	v55(AltarStart.OnClientEvent, function(p215)
		if v52("autoOfferShells") then
			task.wait(1.2)
			t14.fire("RE/MermaidCove/AltarClaim")
			t4.Shells.note = "The altar gave you " .. tostring(p215)
			t8.add(t4.Shells.note, "altar" .. os.time())
		end
	end)
end

do
	t4.Shells.useAltar = function()
		local v1699, v1700 = t4.Shells.altar()

		if not v1699 then
			t23.go("Mermaid Cove")
			task.wait(2.5)
			v1699, v1700 = t4.Shells.altar()
		end

		if not v1699 or not v1700 then
			return false, "Couldn't find the shell altar"
		end

		local v1701 = t21.posOf(v1699)

		if v1701 then
			t21.tp(v1701 + Vector3.new(0, 3, 4))
			task.wait(0.4)
		end

		if type(fireproximityprompt) == "function" then
			pcall(fireproximityprompt, v1700)
		end

		return true
	end
end

do
	t4.Shells.step = function()
		t4.Shells.hook()

		if not (v52("autoCollectShells") or v52("autoOfferShells") or v52("shellFishing")) then
			t4.Shells.note = "Off"

			return
		end

		if t21.busyWith or t20.reeling() or t20.shaking() then
			return
		end

		if v52("autoCollectShells") and not v65("shellcollect", 2) then
			local v1702 = v82()

			for _, v in ipairs(v1308("ItemSpawn")) do
				if not tostring(v:GetAttribute("ItemName") or v.Name):lower():find("shell", 1, true) or not t4.Spawns.visit(v, "RF/ItemSpawnCollect", v.Name, math.huge) then
					continue
				end

				local Shells = t4.Shells

				Shells.got += 1
				t4.Shells.note = "Collected " .. t4.Shells.got .. " shells"

				return
			end

			for k in pairs(t70.prompts) do
				if not k.Parent or not k.Enabled then
					continue
				end

				if not tostring(k.ObjectText):lower():find("shell", 1, true) or not v1702 or v65("shellp:" .. k:GetFullName(), 30) then
					continue
				end

				local v1707 = t21.posOf(k.Parent)

				if not v1707 then
					continue
				end

				t21.busyWith = "collecting a shell"

				local CFrame_ = v1702.CFrame

				t21.tp(v1707 + Vector3.new(0, 3, 0))
				task.wait(0.3)

				if type(fireproximityprompt) == "function" then
					pcall(fireproximityprompt, k)
				end

				task.wait(0.3)
				t21.tp(CFrame_.Position)
				t21.busyWith = nil

				local Shells = t4.Shells

				Shells.got += 1
				t4.Shells.note = "Collected " .. t4.Shells.got .. " shells"

				return
			end

			t70.scan()
			t4.Shells.note = "No shells ready right now. Shells respawn on a timer, it grabs them the moment they're back (" .. t4.Shells.got .. " so far)"
		end

		if v52("autoOfferShells") and not v65("shelloffer", 15) then
			local name

			for _, v in pairs(t15.inventory()) do
				if type(v) == "table" and v.name then
					if v.name:lower():find("shell", 1, true) then
						if not (t17.info(v.name) or {}).IsCrate then
							local v1713 = false

							for _, v2 in ipairs(t4.Buffs.shellNames()) do
								if v2 == v.name then
									v1713 = true
								end
							end

							if not v1713 then
								name = v.name

								break
							end
						end
					end
				end
			end

			if name then
				t21.busyWith = "offering a shell"

				local v1716 = v82()
				local CFrame_ = v1716 and v1716.CFrame

				t138.hold(name)

				local v1718, v1719 = t4.Shells.useAltar()

				task.wait(2.5)

				if CFrame_ then
					t21.tp(CFrame_.Position)
				end

				t21.busyWith = nil
				t4.Shells.note = v1718 and "Offered " .. name or tostring(v1719)

				return
			end

			t4.Shells.note = "No shells to offer"
		end

		if v52("shellFishing") and type(t3.shellSpot) == "string" and not v65("shellfish", 20) then
			local v1720 = t23.zones()[t3.shellSpot]
			local v1721 = v82()

			if v1720 then
				if v1721 then
					local Magnitude = (v1720.Position - v1721.Position).Magnitude

					if math.max(v1720.Size.X, v1720.Size.Z) < Magnitude then
						t23.go(t3.shellSpot)
						t4.Shells.note = "Going to " .. t3.shellSpot .. " to fish shells"
					end
				end
			end
		end
	end
end

t4.Fireflies = {
	note = "Off",
	got = 0
}
t4.Fireflies.step = function()
	if not v52("autoFireflies") then
		t4.Fireflies.note = "Off"

		return
	end

	if t21.busyWith or t20.reeling() or t20.shaking() or v65("fireflies", 1) then
		return
	end

	local SkycrestFireflies = workspace:FindFirstChild("SkycrestFireflies")

	if not SkycrestFireflies or #SkycrestFireflies:GetChildren() == 0 then
		t4.Fireflies.note = "No fireflies here (they live on Skycrest)"

		return
	end

	for _, child in ipairs(SkycrestFireflies:GetChildren()) do
		local ProximityPrompt = child:FindFirstChildWhichIsA("ProximityPrompt")
		local firefly = tonumber(child.Name:match("(%d+)$"))

		if not ProximityPrompt or not ProximityPrompt.Enabled or not firefly or not child:IsA("BasePart") or v65("firefly:" .. firefly, 3) then
			continue
		end

		t21.busyWith = "catching a firefly"

		local v1728 = v82()
		local CFrame_ = v1728 and v1728.CFrame

		t21.tp(child.Position + Vector3.new(0, 1, 0))
		task.wait(0.15)
		t14.fire("RE/Skycrest/CatchFirefly", firefly)

		if type(fireproximityprompt) == "function" then
			pcall(fireproximityprompt, ProximityPrompt)
		end

		task.wait(0.2)

		if v52("fireflyBack") and CFrame_ then
			t21.tp(CFrame_.Position)
		end

		t21.busyWith = nil

		local Fireflies = t4.Fireflies

		Fireflies.got += 1
		t4.Fireflies.note = "Caught " .. t4.Fireflies.got .. " fireflies"

		return
	end

	t4.Fireflies.note = "Waiting for fireflies (" .. t4.Fireflies.got .. " caught)"
end
t4.Starfall = {
	note = "Off"
}
t4.Starfall.step = function()
	if not v52("autoStarfall") or t21.busyWith or t20.reeling() or t20.shaking() then
		return
	end

	if v65("starfall", math.max(v68(t3.starfallMins, 10), 1) * 60) then
		return
	end

	if t76.val("meteor_active") == true then
		t4.Starfall.note = "A meteor shower is already on"

		return
	end

	for _, v in ipairs(t55.owned()) do
		if v ~= "Starfall Totem" then
			continue
		end

		if t55.use(v) then
			t4.Starfall.note = "Used a Starfall Totem"
			t8.add(t4.Starfall.note, "starfall" .. os.time())
		end

		return
	end

	t4.Starfall.note = "No Starfall Totems"
end
t4.Husky = {
	hooked = false,
	got = 0
}
t4.Husky.hook = function()
	if t4.Husky.hooked then
		return
	end

	local DigItem = t14.net("RE/HailHusky/DigItem")

	if not DigItem then
		return
	end

	t4.Husky.hooked = true
	v55(DigItem.OnClientEvent, function(p216, p217, p218)
		if not v52("autoHusky") then
			return
		end

		task.wait(0.5)

		local v1734 = v82()

		if not v1734 then
			return
		end

		local CFrame_ = v1734.CFrame

		if typeof(p218) == "Vector3" or type(p218) == "vector" then
			t21.tp(Vector3.new(p218.X, p218.Y + 2, p218.Z))
			task.wait(0.2)
		end

		t14.fire("RE/HailHusky/ClaimItem", p216)
		task.wait(0.2)

		if (v1734.Position - CFrame_.Position).Magnitude > 2 then
			t21.tp(CFrame_.Position)
		end

		local Husky = t4.Husky

		Husky.got += 1
		t8.add("Grabbed a Husky drop: " .. tostring(p217), "husky" .. t4.Husky.got)

		if v52("hookHusky") then
			task.spawn(t32.send, "Husky Drop", "Your Hail Husky dug up **" .. tostring(p217) .. "**", 6333946, false)
		end
	end)
end
t4.Maps = {
	note = "Off"
}
t4.Maps.list = function()
	local t171 = {}

	for k, v in pairs(t15.inventory()) do
		if type(v) == "table" and v.name == "Treasure Map" then
			table.insert(t171, {
				id = k,
				sub = type(v.sub) == "table" and v.sub or {}
			})
		end
	end

	return t171
end
t4.Maps.repair = function(p219)
	t14.fire("RE/FishingRod/Reset")
	t14.fire("RE/Backpack/Equip", p219)
	task.wait(0.6)

	local v1740 = t140.find("Jack Marrow")

	if v1740 then
		for _, descendant in ipairs(v1740:GetDescendants()) do
			if not descendant:IsA("RemoteFunction") then
				continue
			end

			if not descendant.Name:lower():find("repair", 1, true) then
				continue
			end

			t23.goNpc(v1740)
			task.wait(0.5)

			return t14.invoke(descendant, 10)
		end
	end

	return t140.say("Jack Marrow", {
		"repair",
		"fix",
		"map",
		"yes"
	})
end

do
	t4.Maps.open = function(p220, p221)
		local vector3 = Vector3.new(v68(p221.x, 0), v68(p221.y, 0), v68(p221.z, 0))

		t21.busyWith = "opening a treasure chest"

		local v1744 = v82()
		local CFrame_ = v1744 and v1744.CFrame

		t14.fire("RE/FishingRod/Reset")
		t21.tp(vector3 + Vector3.new(0, 4, 0))
		task.wait(0.8)

		for _, v in ipairs(t58.list()) do
			if v:GetAttribute("id") == p220 then
				local ProximityPrompt = v:FindFirstChildWhichIsA("ProximityPrompt", true)

				if ProximityPrompt and type(fireproximityprompt) == "function" then
					pcall(fireproximityprompt, ProximityPrompt)
				end
			end
		end

		t14.fire("open_treasure", p220)
		task.wait(0.8)

		if CFrame_ then
			if t22.pos and v52("useSpot") then
				t22.back()
			else
				t21.tp(CFrame_.Position)
			end
		end

		t21.busyWith = nil
		t2.chests += 1
	end
end

do
	t4.Maps.step = function()
		if not v52("autoMaps") then
			t4.Maps.note = "Off"

			return
		end

		if t21.busyWith or t20.reeling() or t20.shaking() or v65("maps", 5) then
			return
		end

		local v1749 = t4.Maps.list()

		if #v1749 == 0 then
			t4.Maps.note = "No treasure maps in your backpack"

			return
		end

		for _, v in ipairs(v1749) do
			if not v.sub.Repaired then
				continue
			end

			t4.Maps.note = "Opening a treasure chest"
			t4.Maps.open(v.id, v.sub)

			return
		end

		local v1752 = v1749[1]

		if not v65("maprepair:" .. tostring(v1752.id), 60) then
			t4.Maps.note = "Getting a map fixed at Jack Marrow"
			t4.Maps.repair(v1752.id)
		end
	end
end

t4.Ornaments = {
	note = "Off",
	got = 0,
	marks = setmetatable({}, {
		__mode = "k"
	})
}
t4.Ornaments.fire = function(p222, p223)
	local v1753 = t21.posOf(p222)

	if not v1753 then
		return false
	end

	t21.busyWith = "opening a present"
	t14.fire("RE/FishingRod/Reset")

	local v1754 = v82()
	local CFrame_ = v1754 and v1754.CFrame

	t21.tp(v1753 + Vector3.new(0, 3, 0))
	task.wait(0.3)

	if type(fireproximityprompt) == "function" then
		pcall(fireproximityprompt, p223)
		task.wait(0.4)

		if CFrame_ then
			if t22.pos and v52("useSpot") then
				t22.back()
			else
				t21.tp(CFrame_.Position)
			end
		end
	else
		pcall(function()
			p223:InputHoldBegin()
			task.wait((p223.HoldDuration or 0) + 0.1)
			p223:InputHoldEnd()
		end)
		task.wait(0.4)

		if CFrame_ then
			if t22.pos and v52("useSpot") then
				t22.back()
			else
				t21.tp(CFrame_.Position)
			end
		end
	end

	t21.busyWith = nil

	return true
end
t4.Ornaments.step = function()
	if not (v52("autoPresents") or v52("autoStory")) then
		t4.Ornaments.note = "Off"

		return
	end

	if t21.busyWith or t20.reeling() or t20.shaking() or v65("ornaments", 1.5) then
		return
	end

	if v52("autoPresents") then
		for _, v in ipairs(v1308("OrnamentRushPresent")) do
			if v:GetAttribute("Owner") == LocalPlayer.UserId and not v:GetAttribute("Opened") then
				local ProximityPrompt = v:FindFirstChildWhichIsA("ProximityPrompt", true)

				if not ProximityPrompt or not ProximityPrompt.Enabled or v65("present:" .. v:GetDebugId(), 8) then
					continue
				end

				if t4.Ornaments.fire(v, ProximityPrompt) then
					local Ornaments = t4.Ornaments

					Ornaments.got += 1
					t4.Ornaments.note = "Opened " .. t4.Ornaments.got .. " presents"
				end

				return
			end
		end
	end

	if v52("autoStory") then
		for _, v in ipairs({
			"Fischmas26StoryPrompt",
			"Fischmas26SnowmanPart",
			"Fischmas26SerpentDive",
			"Fischmas26HousePresent"
		}) do
			for _, v2 in ipairs(v1308(v)) do
				local ProximityPrompt = v2:FindFirstChildWhichIsA("ProximityPrompt", true)

				if not ProximityPrompt or not ProximityPrompt.Enabled or v65("story:" .. v2:GetDebugId(), 10) then
					continue
				end

				if t4.Ornaments.fire(v2, ProximityPrompt) then
					local Ornaments = t4.Ornaments

					Ornaments.got += 1
					t4.Ornaments.note = "Did a Fischmas step (" .. t4.Ornaments.got .. " so far)"
				end

				return
			end
		end
	end

	t4.Ornaments.note = "Nothing to do right now (" .. t4.Ornaments.got .. " done)"
end
t4.Ornaments.esp = function()
	local t172 = {}

	if v52("ornamentEsp") then
		for _, v in ipairs({
			"Fischmas26StoryPrompt",
			"OrnamentRushPresent",
			"Fischmas26SnowmanPart"
		}) do
			for _, v2 in ipairs(v1308(v)) do
				local ProximityPrompt = v2:FindFirstChildWhichIsA("ProximityPrompt", true)
				local v1772 = v ~= "OrnamentRushPresent" or v2:GetAttribute("Owner") == LocalPlayer.UserId

				if ProximityPrompt and ProximityPrompt.Enabled and v1772 then
					t172[v2] = true

					if not t4.Ornaments.marks[v2] or not t4.Ornaments.marks[v2].Parent then
						local Highlight = Instance.new("Highlight")

						Highlight.Name = "NEOXOrnament"
						Highlight.FillColor = Color3.fromRGB(255, 70, 90)
						Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
						Highlight.FillTransparency = 0.5
						Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
						Highlight.Adornee = v2
						Highlight.Parent = workspace.CurrentCamera
						t4.Ornaments.marks[v2] = Highlight
					end
				end
			end
		end
	end

	for k, mark in pairs(t4.Ornaments.marks) do
		if not t172[k] then
			pcall(function()
				mark:Destroy()
			end)
			t4.Ornaments.marks[k] = nil
		end
	end
end
t4.Submit = {
	note = "Off",
	done = 0
}
t4.Submit.names = function(p224)
	local attribute = p224:GetAttribute("RequiredName")

	if type(attribute) == "string" then
		return attribute:split(";;")
	end

	return {}
end

do
	t4.Submit.step = function()
		if not v52("autoItemQuest") then
			t4.Submit.note = "Off"

			return
		end

		if t21.busyWith or t20.reeling() or t20.shaking() or v65("submit", 4) then
			return
		end

		for _, v in ipairs(v1308("ItemSubmit")) do
			local attribute = v:GetAttribute("UID")
			local ProximityPrompt = v:FindFirstChildWhichIsA("ProximityPrompt", true)

			if not attribute or not ProximityPrompt or not ProximityPrompt.Enabled or v65("submit:" .. tostring(attribute), 30) then
				continue
			end

			for _, v2 in ipairs(t4.Submit.names(v)) do
				if not t138.idOf(v2) then
					continue
				end

				local v1783 = t21.posOf(v)

				if not v1783 then
					continue
				end

				t21.busyWith = "handing in " .. v2

				local v1784 = v82()
				local CFrame_ = v1784 and v1784.CFrame

				t138.hold(v2)
				t21.tp(v1783 + Vector3.new(0, 3, 3))
				task.wait(0.4)

				local RequestSubmit, v1787 = t14.invoke("RF/ItemSubmit/RequestSubmit", 10, attribute)

				task.wait(0.3)

				if CFrame_ then
					t21.tp(CFrame_.Position)
				end

				t21.busyWith = nil

				if RequestSubmit and v1787 ~= false then
					local Submit = t4.Submit

					Submit.done += 1
				end

				t4.Submit.note = "Handed in " .. v2 .. " (" .. t4.Submit.done .. " total)"
				t8.add(t4.Submit.note, "submit" .. t4.Submit.done)

				return
			end
		end

		t4.Submit.note = "Nothing to hand in right now (" .. t4.Submit.done .. " total)"
	end
end

t4.QuestAuto = {
	note = "Off",
	target = nil,
	goneTo = nil
}

do
	t4.QuestAuto.qs = function()
		local shared = ReplicatedStorage:FindFirstChild("shared")
		local modules = shared and shared:FindFirstChild("modules")

		return t14.require(modules and modules:FindFirstChild("QuestShared"), "mod:QuestShared")
	end
end

t4.QuestAuto.all = function()
	local shared = ReplicatedStorage:FindFirstChild("shared")
	local modules = shared and shared:FindFirstChild("modules")

	return t14.require(modules and modules:FindFirstChild("Quests"), "mod:Quests")
end

do
	t4.timed = function(p225, p226, ...)
		local v1793 = table.pack(...)
		local u1794 = false
		local u1795

		task.spawn(function()
			u1795 = table.pack(pcall(p226, table.unpack(v1793, 1, v1793.n)))
			u1794 = true
		end)

		local now = os.clock()

		while not u1794 and os.clock() - now < p225 do
			task.wait()
		end

		if not u1794 or not u1795[1] then
			return false
		end

		return true, table.unpack(u1795, 2, u1795.n)
	end
end

t4.QuestAuto.active = function()
	local QuestAuto = t4.QuestAuto

	if QuestAuto.cacheList then
		if os.clock() - (QuestAuto.cacheAt or 0) < 2 then
			return QuestAuto.cacheList
		end
	end

	local v1798 = QuestAuto.qs()

	if type(v1798) ~= "table" or type(v1798.GetActiveQuests) ~= "function" then
		return {}
	end

	local v1799, v1800 = t4.timed(2, v1798.GetActiveQuests, v1798, LocalPlayer)

	QuestAuto.cacheList = v1799 and type(v1800) == "table" and v1800 or QuestAuto.cacheList or {}
	QuestAuto.cacheAt = os.clock()

	return QuestAuto.cacheList
end

do
	t4.QuestAuto.objectives = function(p227)
		local v1801 = t4.QuestAuto.qs()
		local t173 = {}

		if type(v1801) ~= "table" or type(p227) ~= "table" or not p227.Id then
			return t173
		end

		local v1803, v1804 = t4.timed(1.5, v1801.GetActiveObjectives, v1801, LocalPlayer, p227.Id)
		local v1805 = v1803 and type(v1804) == "table" and v1804 or {}

		for _, v in ipairs(v1805) do
			local v1808 = type(p227.List) == "table" and p227.List[v]

			if type(v1808) == "table" then
				local v1809, v1810 = t4.timed(1, v1801.GetObjectiveValue, v1801, LocalPlayer, p227.Id, v)

				table.insert(t173, {
					i = v,
					o = v1808,
					value = v1809 and v1810 or nil
				})
			end
		end

		return t173
	end
end

t4.QuestAuto.describe = function(p228, p229)
	local v1811 = tostring(p228[1])

	if v1811 ~= "CatchFish" then
		local v1812 = p228[4] or p228[3] or p228[2]

		return v1811 .. (type(v1812) == "string" and ": " .. v1812 or "")
	end

	local v1813 = type(p228[3]) == "table" and table.concat(p228[3], "/") or type(p228[4]) == "table" and table.concat(p228[4], "/") .. " fish" or "any fish"
	local s1 = ""

	if type(p228[5]) == "table" then
		local Zones = p228[5].Zones or p228[5].Locations

		if type(Zones) == "table" then
			s1 = " at " .. table.concat(Zones, "/")
		end
	end

	return "Catch " .. v1813 .. s1 .. " (" .. tostring(p229 or 0) .. "/" .. tostring(p228[2] or 1) .. ")"
end
t4.QuestAuto.rodQuests = function(p230)
	local v1816 = t4.QuestAuto.all()
	local t174 = {}
	local v1818 = type(v1816) == "table" and v1816 or {}

	for k, v in pairs(v1818) do
		if type(v) == "table" and type(v.Rewards) == "table" then
			for _, reward in ipairs(v.Rewards) do
				if type(reward) == "table" and reward[1] == "Rod" and reward[2] == p230 then
					table.insert(t174, {
						id = k,
						q = v
					})
				end
			end
		end
	end

	return t174
end
t4.QuestAuto.rodNames = function()
	local v1823 = t4.QuestAuto.all()
	local t175 = {}
	local t176 = {}
	local v1826 = type(v1823) == "table" and v1823 or {}

	for _, v in pairs(v1826) do
		if type(v) == "table" and type(v.Rewards) == "table" then
			for _, reward in ipairs(v.Rewards) do
				if not (type(reward) ~= "table" or reward[1] ~= "Rod" or type(reward[2]) ~= "string" or t175[reward[2]]) then
					t175[reward[2]] = true
					table.insert(t176, reward[2])
				end
			end
		end
	end

	return v100(t176)
end
t4.QuestAuto.questNames = function()
	local t177 = {}

	for _, v in ipairs(t4.QuestAuto.active()) do
		if v.Id then
			table.insert(t177, tostring(v.DisplayName or v.Id))
		end
	end

	return v100(t177)
end

do
	t4.QuestAuto.wanted = function(p231)
		local questSkip = type(t3.questSkip) == "table" and t3.questSkip or {}
		local v1835 = tostring(p231.DisplayName or p231.Id)

		if questSkip[v1835] then
			return false
		end

		if v52("questTracked") then
			return t4.QuestAuto.trackedIds()[p231.Id] == true
		end

		if v52("questAll") then
			return true
		end

		if type(t3.questRod) == "string" then
			for _, v in ipairs(t4.QuestAuto.rodQuests(t3.questRod)) do
				if v.id == p231.Id then
					return true
				end
			end
		end

		return type(t3.questPick) == "string" and t3.questPick == v1835
	end
end

do
	t4.QuestAuto.text = function()
		local t178 = {}

		for _, v in ipairs(t4.QuestAuto.active()) do
			if t4.QuestAuto.wanted(v) or not v52("autoQuest") then
				table.insert(t178, tostring(v.DisplayName or v.Id) .. ":")

				local v1841 = t4.QuestAuto.objectives(v)

				for _, v2 in ipairs(v1841) do
					table.insert(t178, "  " .. t4.QuestAuto.describe(v2.o, v2.value))
				end

				if #v1841 == 0 then
					table.insert(t178, "  Done, go claim it")
				end
			end

			if #t178 > 14 then
				break
			end
		end

		if type(t3.questRod) == "string" then
			table.insert(t178, t3.questRod .. " quest chain: " .. #t4.QuestAuto.rodQuests(t3.questRod) .. " quests")
		end

		return t4.QuestAuto.note .. "\n" .. (#t178 > 0 and table.concat(t178, "\n") or "No active quests")
	end
end

t4.QuestAuto.doCatch = function(p232, p233)
	local _
	local state = 1
	local v1869, v1870, o, questskip, QuestAuto, prog, v1875, v1876, add, tostring_, DisplayName, v1880, forIter, forState, forControl, v1884, v1885, forIter2, forState2, forControl2, v1889, QuestAuto2, fishWant, v1892, v1893, QuestAuto3, perfect, v1896, goneTo, v1898, v1899, v1900, QuestAuto4, fishWant2, v1903, v1904, QuestAuto5, perfect2, v1907, QuestAuto6, fishWant3, v1910, v1911, QuestAuto7, perfect3, v1914, forIter3, forState3, forControl3, v1918, forIter4, forState4, forControl4, v1922, forIter5, forState5, forControl5, v1926, forIter6, forState6, forControl6, v1930, QuestAuto8, tostring_2, DisplayName2

	while true do
		if state <= 3 then
			if state == 1 then
				v1869 = p232
				v1870 = p233
				o = v1870.o
				questskip = tostring(v1869.Id) .. ":" .. tostring(v1870.i)
				QuestAuto = t4.QuestAuto
				prog = t4.QuestAuto.prog

				if prog then
					state = 3
				else
					state = 2
				end
			elseif state == 2 then
				prog = {}
				state = 3
			elseif state == 3 then
				QuestAuto.prog = prog
				v1875 = t4.QuestAuto.prog[questskip]
				v1876 = v68(v1870.value, 0)

				if v1875 and v1875.v == v1876 then
					state = 4
				else
					state = 9
				end
			end
		elseif state <= 6 then
			if state == 4 then
				local v1934 = os.clock() - v1875.at

				if math.max(v68(t3.questSkipMins, 10), 2) * 60 < v1934 then
					state = 5
				else
					state = 10
				end
			elseif state == 5 then
				v67("questskip:" .. questskip, 1800)
				v1875.at = os.clock() + 1800
				add = t8.add
				tostring_ = tostring
				DisplayName = v1869.DisplayName

				if DisplayName then
					state = 8
				else
					state = 6
				end
			elseif state == 6 then
				DisplayName = v1869.Id
				state = 7
			end
		elseif state <= 9 then
			if state == 7 then
				add("Auto Quest: no progress on " .. tostring_(DisplayName) .. ", skipping it for 30 minutes", "qskip" .. questskip)

				return false
			end

			if state == 8 then
				add("Auto Quest: no progress on " .. tostring_(DisplayName) .. ", skipping it for 30 minutes", "qskip" .. questskip)

				return false
			elseif state == 9 then
				t4.QuestAuto.prog[questskip] = {
					v = v1876,
					at = os.clock()
				}
				state = 10
			end
		elseif state <= 12 then
			if state == 10 then
				if t2.tried["questskip:" .. questskip] and os.clock() < t2.tried["questskip:" .. questskip] then
					state = 11
				else
					state = 12
				end
			elseif state == 11 then
				return false
			elseif state == 12 then
				if type(o[6]) == "table" and o[6][1] then
					state = 13
				else
					state = 21
				end
			end
		elseif state <= 15 then
			if state == 13 then
				if table.find(o[6], t15.rodName()) then
					state = 20
				else
					state = 14
				end
			elseif state == 14 then
				v1880 = v96(t15.ownedRods())
				state = 15
			elseif state == 15 then
				forIter, forState, forControl = ipairs(o[6])

				if type(forIter) == 'table' then
					local forMeta = getmetatable(forIter)

					if type(forMeta) == 'table' and forMeta['__iter'] then
						forIter, forState, forControl = (forMeta['__iter'](forIter))
					else
						forIter, forState, forControl = next, forIter, nil
					end
				end

				state = 16
			end
		elseif state <= 18 then
			if state == 16 then
				local v1936

				v1936, v1884 = (forIter(forState, forControl))

				if v1936 == nil then
					state = 19
				else
					forControl = v1936
					state = 17
				end
			elseif state == 17 then
				if v1880[v1884] then
					state = 18
				else
					state = 16
				end
			elseif state == 18 then
				t14.invoke("RF/Rod/Equip", 10, v1884)
				task.wait(0.6)
				state = 19
			end
		elseif state <= 21 then
			if state == 19 then
				if type(o[7]) == "table" and o[7][1] then
					state = 22
				else
					state = 28
				end
			elseif state == 20 then
				if type(o[7]) == "table" and o[7][1] then
					state = 22
				else
					state = 55
				end
			elseif state == 21 then
				if type(o[7]) == "table" and o[7][1] then
					state = 22
				else
					state = 81
				end
			end
		elseif state <= 24 then
			if state == 22 then
				if table.find(o[7], t15.baitName()) then
					state = 55
				else
					state = 23
				end
			elseif state == 23 then
				v1885 = v96(t15.ownedBaits())
				state = 24
			elseif state == 24 then
				forIter2, forState2, forControl2 = ipairs(o[7])

				if type(forIter2) == 'table' then
					local forMeta2 = getmetatable(forIter2)

					if type(forMeta2) == 'table' and forMeta2['__iter'] then
						forIter2, forState2, forControl2 = (forMeta2['__iter'](forIter2))
					else
						forIter2, forState2, forControl2 = next, forIter2, nil
					end
				end

				state = 25
			end
		elseif state <= 27 then
			if state == 25 then
				local v1938

				v1938, v1889 = (forIter2(forState2, forControl2))

				if v1938 == nil then
					state = 28
				else
					forControl2 = v1938
					state = 26
				end
			elseif state == 26 then
				if v1885[v1889] then
					state = 27
				else
					state = 25
				end
			elseif state == 27 then
				t14.fire("RE/Bait/Equip", v1889)
				state = 28
			end
		elseif state <= 30 then
			if state == 28 then
				QuestAuto2 = t4.QuestAuto
				fishWant = type(o[3]) == "table"

				if fishWant then
					state = 29
				else
					state = 30
				end
			elseif state == 29 then
				fishWant = v96(o[3])
				state = 30
			elseif state == 30 then
				if fishWant then
					state = 32
				else
					state = 31
				end
			end
		elseif state <= 33 then
			if state == 31 then
				fishWant = nil
				state = 32
			elseif state == 32 then
				QuestAuto2.fishWant = fishWant

				if v52("huntBait") and (type(o[7]) ~= "table" or not o[7][1]) and type(o[3]) == "table" and o[3][1] then
					state = 33
				else
					state = 37
				end
			elseif state == 33 then
				v1892 = t17.info(o[3][1])
				v1893 = type(v1892) == "table"

				if v1893 then
					state = 34
				else
					state = 35
				end
			end
		elseif state <= 36 then
			if state == 34 then
				v1893 = v1892.FavouriteBait
				state = 35
			elseif state == 35 then
				if type(v1893) ~= "string" or v1893 == "None" or t15.baitName() == v1893 or not table.find(t15.ownedBaits(), v1893) then
					state = 37
				else
					state = 36
				end
			elseif state == 36 then
				t14.fire("RE/Bait/Equip", v1893)
				state = 37
			end
		elseif state <= 39 then
			if state == 37 then
				QuestAuto3 = t4.QuestAuto
				perfect = type(o[5]) == "table"

				if perfect then
					state = 38
				else
					state = 39
				end
			elseif state == 38 then
				perfect = o[5].Perfect == true
				state = 39
			elseif state == 39 then
				if perfect then
					state = 41
				else
					state = 40
				end
			end
		elseif state <= 42 then
			if state == 40 then
				perfect = false
				state = 41
			elseif state == 41 then
				QuestAuto3.perfect = perfect
				t4.QuestAuto.wantAt = os.clock()
				v1896 = type(o[5]) == "table"

				if v1896 then
					state = 42
				else
					state = 43
				end
			elseif state == 42 then
				v1896 = o[5]
				state = 43
			end
		elseif state <= 45 then
			if state == 43 then
				if v1896 then
					state = 45
				else
					state = 44
				end
			elseif state == 44 then
				v1896 = {}
				state = 45
			elseif state == 45 then
				goneTo = tostring(v1869.Id) .. ":" .. v1870.i

				if t4.QuestAuto.goneTo == goneTo then
					state = 143
				else
					state = 46
				end
			end
		elseif state <= 48 then
			if state == 46 then
				v1898 = type(v1896.Zones) == "table"

				if v1898 then
					state = 47
				else
					state = 48
				end
			elseif state == 47 then
				v1898 = v1896.Zones
				state = 48
			elseif state == 48 then
				if v1898 then
					state = 50
				else
					state = 49
				end
			end
		elseif state <= 51 then
			if state == 49 then
				v1898 = nil
				state = 50
			elseif state == 50 then
				v1899 = type(v1896.Locations) == "table"

				if v1899 then
					state = 51
				else
					state = 52
				end
			elseif state == 51 then
				v1899 = v1896.Locations
				state = 52
			end
		elseif state <= 54 then
			if state == 52 then
				if v1899 then
					state = 54
				else
					state = 53
				end
			elseif state == 53 then
				v1899 = nil
				state = 54
			elseif state == 54 then
				v1900 = false

				if v1898 then
					state = 109
				else
					state = 117
				end
			end
		elseif state <= 57 then
			if state == 55 then
				QuestAuto4 = t4.QuestAuto
				fishWant2 = type(o[3]) == "table"

				if fishWant2 then
					state = 56
				else
					state = 57
				end
			elseif state == 56 then
				fishWant2 = v96(o[3])
				state = 57
			elseif state == 57 then
				if fishWant2 then
					state = 59
				else
					state = 58
				end
			end
		elseif state <= 60 then
			if state == 58 then
				fishWant2 = nil
				state = 59
			elseif state == 59 then
				QuestAuto4.fishWant = fishWant2

				if v52("huntBait") and (type(o[7]) ~= "table" or not o[7][1]) and type(o[3]) == "table" and o[3][1] then
					state = 60
				else
					state = 64
				end
			elseif state == 60 then
				v1903 = t17.info(o[3][1])
				v1904 = type(v1903) == "table"

				if v1904 then
					state = 61
				else
					state = 62
				end
			end
		elseif state <= 63 then
			if state == 61 then
				v1904 = v1903.FavouriteBait
				state = 62
			elseif state == 62 then
				if type(v1904) ~= "string" or v1904 == "None" or t15.baitName() == v1904 or not table.find(t15.ownedBaits(), v1904) then
					state = 64
				else
					state = 63
				end
			elseif state == 63 then
				t14.fire("RE/Bait/Equip", v1904)
				state = 64
			end
		elseif state <= 66 then
			if state == 64 then
				QuestAuto5 = t4.QuestAuto
				perfect2 = type(o[5]) == "table"

				if perfect2 then
					state = 65
				else
					state = 66
				end
			elseif state == 65 then
				perfect2 = o[5].Perfect == true
				state = 66
			elseif state == 66 then
				if perfect2 then
					state = 68
				else
					state = 67
				end
			end
		elseif state <= 69 then
			if state == 67 then
				perfect2 = false
				state = 68
			elseif state == 68 then
				QuestAuto5.perfect = perfect2
				t4.QuestAuto.wantAt = os.clock()
				v1907 = type(o[5]) == "table"

				if v1907 then
					state = 69
				else
					state = 70
				end
			elseif state == 69 then
				v1907 = o[5]
				state = 70
			end
		elseif state <= 72 then
			if state == 70 then
				if v1907 then
					state = 72
				else
					state = 71
				end
			elseif state == 71 then
				v1907 = {}
				state = 72
			elseif state == 72 then
				goneTo = tostring(v1869.Id) .. ":" .. v1870.i

				if t4.QuestAuto.goneTo == goneTo then
					state = 143
				else
					state = 73
				end
			end
		elseif state <= 75 then
			if state == 73 then
				v1898 = type(v1907.Zones) == "table"

				if v1898 then
					state = 74
				else
					state = 75
				end
			elseif state == 74 then
				v1898 = v1907.Zones
				state = 75
			elseif state == 75 then
				if v1898 then
					state = 77
				else
					state = 76
				end
			end
		elseif state <= 78 then
			if state == 76 then
				v1898 = nil
				state = 77
			elseif state == 77 then
				v1899 = type(v1907.Locations) == "table"

				if v1899 then
					state = 78
				else
					state = 79
				end
			elseif state == 78 then
				v1899 = v1907.Locations
				state = 79
			end
		elseif state <= 81 then
			if state == 79 then
				if v1899 then
					state = 108
				else
					state = 80
				end
			elseif state == 80 then
				v1899 = nil
				state = 108
			elseif state == 81 then
				QuestAuto6 = t4.QuestAuto
				fishWant3 = type(o[3]) == "table"

				if fishWant3 then
					state = 82
				else
					state = 83
				end
			end
		elseif state <= 84 then
			if state == 82 then
				fishWant3 = v96(o[3])
				state = 83
			elseif state == 83 then
				if fishWant3 then
					state = 85
				else
					state = 84
				end
			elseif state == 84 then
				fishWant3 = nil
				state = 85
			end
		elseif state <= 87 then
			if state == 85 then
				QuestAuto6.fishWant = fishWant3

				if v52("huntBait") and (type(o[7]) ~= "table" or not o[7][1]) and type(o[3]) == "table" and o[3][1] then
					state = 86
				else
					state = 90
				end
			elseif state == 86 then
				v1910 = t17.info(o[3][1])
				v1911 = type(v1910) == "table"

				if v1911 then
					state = 87
				else
					state = 88
				end
			elseif state == 87 then
				v1911 = v1910.FavouriteBait
				state = 88
			end
		elseif state <= 90 then
			if state == 88 then
				if type(v1911) ~= "string" or v1911 == "None" or t15.baitName() == v1911 or not table.find(t15.ownedBaits(), v1911) then
					state = 90
				else
					state = 89
				end
			elseif state == 89 then
				t14.fire("RE/Bait/Equip", v1911)
				state = 90
			elseif state == 90 then
				QuestAuto7 = t4.QuestAuto
				perfect3 = type(o[5]) == "table"

				if perfect3 then
					state = 91
				else
					state = 92
				end
			end
		elseif state <= 93 then
			if state == 91 then
				perfect3 = o[5].Perfect == true
				state = 92
			elseif state == 92 then
				if perfect3 then
					state = 94
				else
					state = 93
				end
			elseif state == 93 then
				perfect3 = false
				state = 94
			end
		elseif state <= 96 then
			if state == 94 then
				QuestAuto7.perfect = perfect3
				t4.QuestAuto.wantAt = os.clock()
				v1914 = type(o[5]) == "table"

				if v1914 then
					state = 95
				else
					state = 96
				end
			elseif state == 95 then
				v1914 = o[5]
				state = 96
			elseif state == 96 then
				if v1914 then
					state = 98
				else
					state = 97
				end
			end
		elseif state <= 99 then
			if state == 97 then
				v1914 = {}
				state = 98
			elseif state == 98 then
				goneTo = tostring(v1869.Id) .. ":" .. v1870.i

				if t4.QuestAuto.goneTo == goneTo then
					state = 143
				else
					state = 99
				end
			elseif state == 99 then
				v1898 = type(v1914.Zones) == "table"

				if v1898 then
					state = 100
				else
					state = 101
				end
			end
		elseif state <= 102 then
			if state == 100 then
				v1898 = v1914.Zones
				state = 101
			elseif state == 101 then
				if v1898 then
					state = 103
				else
					state = 102
				end
			elseif state == 102 then
				v1898 = nil
				state = 103
			end
		elseif state <= 105 then
			if state == 103 then
				v1899 = type(v1914.Locations) == "table"

				if v1899 then
					state = 104
				else
					state = 105
				end
			elseif state == 104 then
				v1899 = v1914.Locations
				state = 105
			elseif state == 105 then
				if v1899 then
					state = 107
				else
					state = 106
				end
			end
		elseif state <= 108 then
			if state == 106 then
				v1899 = nil
				state = 107
			elseif state == 107 then
				state = 108
			elseif state == 108 then
				v1900 = false

				if v1898 then
					state = 109
				else
					state = 118
				end
			end
		elseif state <= 111 then
			if state == 109 then
				state = 110
			elseif state == 110 then
				forIter3, forState3, forControl3 = ipairs(v1898)

				if type(forIter3) == 'table' then
					local forMeta3 = getmetatable(forIter3)

					if type(forMeta3) == 'table' and forMeta3['__iter'] then
						forIter3, forState3, forControl3 = (forMeta3['__iter'](forIter3))
					else
						forIter3, forState3, forControl3 = next, forIter3, nil
					end
				end

				state = 111
			elseif state == 111 then
				local v1940

				v1940, v1918 = (forIter3(forState3, forControl3))

				if v1940 == nil then
					state = 117
				else
					forControl3 = v1940
					state = 112
				end
			end
		elseif state <= 114 then
			if state == 112 then
				if t23.pool(v1918) then
					state = 113
				else
					state = 114
				end
			elseif state == 113 then
				v1900 = t127.goTo(v1918)
				state = 116
			elseif state == 114 then
				if t23.zones()[v1918] then
					state = 115
				else
					state = 116
				end
			end
		elseif state <= 117 then
			if state == 115 then
				v1900 = t23.go(v1918)
				state = 116
			elseif state == 116 then
				if v1900 then
					state = 117
				else
					state = 111
				end
			elseif state == 117 then
				if v1900 or v1898 or v1899 or type(o[3]) ~= "table" then
					state = 124
				else
					state = 119
				end
			end
		elseif state <= 120 then
			if state == 118 then
				if v1899 or type(o[3]) ~= "table" then
					state = 125
				else
					state = 119
				end
			elseif state == 119 then
				state = 120
			elseif state == 120 then
				forIter4, forState4, forControl4 = ipairs(o[3])

				if type(forIter4) == 'table' then
					local forMeta4 = getmetatable(forIter4)

					if type(forMeta4) == 'table' and forMeta4['__iter'] then
						forIter4, forState4, forControl4 = (forMeta4['__iter'](forIter4))
					else
						forIter4, forState4, forControl4 = next, forIter4, nil
					end
				end

				state = 121
			end
		elseif state <= 123 then
			if state == 121 then
				local v1942

				v1942, v1922 = (forIter4(forState4, forControl4))

				if v1942 == nil then
					state = 124
				else
					forControl4 = v1942
					state = 122
				end
			elseif state == 122 then
				if t4.FishHunt.go(v1922) then
					state = 123
				else
					state = 121
				end
			elseif state == 123 then
				v1900 = true
				state = 124
			end
		elseif state <= 126 then
			if state == 124 then
				if v1900 or not v1899 then
					state = 131
				else
					state = 126
				end
			elseif state == 125 then
				if v1899 then
					state = 126
				else
					state = 132
				end
			elseif state == 126 then
				state = 127
			end
		elseif state <= 129 then
			if state == 127 then
				forIter5, forState5, forControl5 = ipairs(v1899)

				if type(forIter5) == 'table' then
					local forMeta5 = getmetatable(forIter5)

					if type(forMeta5) == 'table' and forMeta5['__iter'] then
						forIter5, forState5, forControl5 = (forMeta5['__iter'](forIter5))
					else
						forIter5, forState5, forControl5 = next, forIter5, nil
					end
				end

				state = 128
			elseif state == 128 then
				local v1944

				v1944, v1926 = (forIter5(forState5, forControl5))

				if v1944 == nil then
					state = 131
				else
					forControl5 = v1944
					state = 129
				end
			elseif state == 129 then
				if t23.go(v1926) then
					state = 130
				else
					state = 128
				end
			end
		elseif state <= 132 then
			if state == 130 then
				v1900 = true
				state = 131
			elseif state == 131 then
				if v1900 or type(o[3]) ~= "table" then
					state = 138
				else
					state = 133
				end
			elseif state == 132 then
				if type(o[3]) == "table" then
					state = 133
				else
					state = 142
				end
			end
		elseif state <= 135 then
			if state == 133 then
				state = 134
			elseif state == 134 then
				forIter6, forState6, forControl6 = ipairs(o[3])

				if type(forIter6) == 'table' then
					local forMeta6 = getmetatable(forIter6)

					if type(forMeta6) == 'table' and forMeta6['__iter'] then
						forIter6, forState6, forControl6 = (forMeta6['__iter'](forIter6))
					else
						forIter6, forState6, forControl6 = next, forIter6, nil
					end
				end

				state = 135
			elseif state == 135 then
				local v1946

				v1946, v1930 = (forIter6(forState6, forControl6))

				if v1946 == nil then
					state = 138
				else
					forControl6 = v1946
					state = 136
				end
			end
		elseif state <= 138 then
			if state == 136 then
				if t4.FishHunt.go(v1930) then
					state = 137
				else
					state = 135
				end
			elseif state == 137 then
				v1900 = true
				state = 138
			elseif state == 138 then
				if v1900 then
					state = 140
				else
					state = 139
				end
			end
		elseif state <= 141 then
			if state == 139 then
				t8.add("Auto Quest: couldn't find where to fish for " .. t4.QuestAuto.describe(o, v1870.value) .. ", fishing where you are", "qnowhere" .. goneTo)
				state = 140
			elseif state == 140 then
				t4.QuestAuto.goneTo = goneTo

				if v1900 then
					state = 141
				else
					state = 143
				end
			elseif state == 141 then
				task.wait(1)
				t22.save()
				state = 143
			end
		elseif state <= 144 then
			if state == 142 then
				t8.add("Auto Quest: couldn't find where to fish for " .. t4.QuestAuto.describe(o, v1870.value) .. ", fishing where you are", "qnowhere" .. goneTo)
				t4.QuestAuto.goneTo = goneTo
				state = 143
			elseif state == 143 then
				if v52("autoFish") then
					state = 145
				else
					state = 144
				end
			elseif state == 144 then
				t3.autoFish = true
				t3.autoShake = true
				t3.autoReel = true
				pcall(function()
					t5.els.AutoFish:Set(true)
				end)
				state = 145
			end
		elseif state <= 147 then
			if state == 145 then
				QuestAuto8 = t4.QuestAuto
				tostring_2 = tostring
				DisplayName2 = v1869.DisplayName

				if DisplayName2 then
					state = 148
				else
					state = 146
				end
			elseif state == 146 then
				DisplayName2 = v1869.Id
				state = 147
			elseif state == 147 then
				QuestAuto8.note = "Working on " .. tostring_2(DisplayName2) .. ": " .. t4.QuestAuto.describe(o, v1870.value)

				return true
			end
		elseif state == 148 then
			QuestAuto8.note = "Working on " .. tostring_2(DisplayName2) .. ": " .. t4.QuestAuto.describe(o, v1870.value)

			return true
		end
	end
end
t4.QuestAuto.step = function()
	if not v52("autoQuest") then
		t4.QuestAuto.note = "Off"

		return
	end

	if t21.busyWith or t20.reeling() or t20.shaking() or v65("questauto", 5) then
		return
	end

	for _, v in ipairs(t4.QuestAuto.active()) do
		if not t4.QuestAuto.wanted(v) then
			continue
		end

		for _, v2 in ipairs(t4.QuestAuto.objectives(v)) do
			if v2.o[1] == "CatchFish" and t4.QuestAuto.doCatch(v, v2) then
				return
			end
		end
	end

	t4.QuestAuto.note = "No fishing objectives left in your picked quests (talk to the NPC for the rest)"
end
t4.Mastery = {
	note = "Off"
}

do
	t4.Mastery.step = function()
		if not v52("autoMasteryRod") or type(t3.masteryRod) ~= "string" then
			t4.Mastery.note = "Off"

			return
		end

		if t20.reeling() or v65("masteryrod", 10) then
			return
		end

		if t15.rodName() ~= t3.masteryRod and v96(t15.ownedRods())[t3.masteryRod] then
			t14.invoke("RF/Rod/Equip", 10, t3.masteryRod)
		end

		if not v65("masteryclaim", 120) then
			for i = 1, 12 do
				t14.fire("RE/Mastery/ClaimQuest", t3.masteryRod, i)
			end
		end

		t4.Mastery.note = "Leveling " .. t3.masteryRod .. " and claiming its rewards"
	end
end

t4.Boat = {
	fly = nil
}
t4.Boat.seat = function()
	local v1952 = v84()

	return v1952 and v1952.SeatPart
end

do
	t4.Boat.root = function(p234)
		local Model = p234 and p234:FindFirstAncestorOfClass("Model")

		while Model and Model.Parent do
			if not Model.Parent:IsA("Model") or Model.Parent == workspace then
				break
			end

			Model = Model.Parent
		end

		return Model, Model and (Model.PrimaryPart or p234.AssemblyRootPart or p234)
	end
end

do
	t4.Boat.frame = function(p235)
		if not (t3.boatSpeed or t3.boatStop or t3.boatFly or t4.Boat.fly) then
			return
		end

		local v1954 = t4.Boat.seat()

		if not v1954 then
			if t4.Boat.fly then
				pcall(function()
					t4.Boat.fly:Destroy()
				end)
				t4.Boat.fly = nil
			end

			return
		end

		local _, v1956 = t4.Boat.root(v1954)

		if not v1956 then
			return
		end

		local ThrottleFloat = v1954:IsA("VehicleSeat") and v1954.ThrottleFloat or 0
		local v1958 = v84()

		if ThrottleFloat == 0 and v1958 and v1958.MoveDirection.Magnitude > 0 then
			ThrottleFloat = 1
		end

		if not v52("boatFly") then
			if t4.Boat.fly then
				pcall(function()
					t4.Boat.fly:Destroy()
				end)
				t4.Boat.fly = nil
			end

			local AssemblyLinearVelocity = v1956.AssemblyLinearVelocity
			local vector3 = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z)

			if v52("boatSpeed") and ThrottleFloat ~= 0 and vector3.Magnitude > 2 then
				local v1961 = vector3.Unit * math.min(vector3.Magnitude * (1 + (v68(t3.boatMult, 2) - 1) * math.min(p235 * 4, 1)), 600)

				v1956.AssemblyLinearVelocity = Vector3.new(v1961.X, AssemblyLinearVelocity.Y, v1961.Z)
			elseif v52("boatStop") and ThrottleFloat == 0 and vector3.Magnitude > 1 then
				v1956.AssemblyLinearVelocity = Vector3.new(AssemblyLinearVelocity.X * 0.8, AssemblyLinearVelocity.Y, AssemblyLinearVelocity.Z * 0.8)
			end

			return
		end

		if not t4.Boat.fly or t4.Boat.fly.Parent ~= v1956 then
			if t4.Boat.fly then
				pcall(function()
					t4.Boat.fly:Destroy()
				end)
			end

			local BodyVelocity = Instance.new("BodyVelocity")

			BodyVelocity.Name = "NEOXBoatFly"
			BodyVelocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)
			BodyVelocity.Velocity = Vector3.zero
			BodyVelocity.Parent = v1956
			t4.Boat.fly = BodyVelocity
		end

		local vector3 = Vector3.zero

		if v1958 and v1958.MoveDirection.Magnitude > 0 then
			vector3 = workspace.CurrentCamera.CFrame.LookVector * (v1958.MoveDirection:Dot(Vector3.new(workspace.CurrentCamera.CFrame.LookVector.X, 0, workspace.CurrentCamera.CFrame.LookVector.Z).Unit) >= 0 and 1 or -1)
		end

		if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
			vector3 += Vector3.new(0, 1, 0)
		elseif UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
			vector3 -= Vector3.new(0, 1, 0)
		end

		t4.Boat.fly.Velocity = vector3.Magnitude > 0 and vector3.Unit * v68(t3.boatFlySpeed, 80) or Vector3.zero
	end
end

t4.Survive = {
	note = "Off",
	back = nil,
	lava = setmetatable({}, {
		__mode = "k"
	}),
	lavaScanned = false
}

do
	t4.Survive.resource = function(p236)
		local EnvironmentResourceController = t14.ctrl("EnvironmentResourceController")
		local v1965 = type(EnvironmentResourceController) == "table" and type(EnvironmentResourceController.ResourceData) == "table" and EnvironmentResourceController.ResourceData[p236]

		return type(v1965) == "table" and v1965 or nil
	end
end

t4.Survive.NAMES = {
	"Oxygen",
	"OxygenPeaks",
	"Cold",
	"Heat",
	"ToxicFumes",
	"Pressure",
	"Decay"
}
t4.Survive.level = function(p237)
	local v1966 = t4.Survive.resource(p237)

	if not v1966 or not v1966.Enabled or not v1966.Max or not v1966.Min then
		return nil
	end

	local v1967 = (v68(v1966.Value, 0) - v1966.Min) / math.max(v1966.Max - v1966.Min, 1)

	if v1966.InverseDirection then
		v1967 = 1 - v1967
	end

	return math.clamp(v1967, 0, 1)
end
t4.Survive.worst = function()
	local v1968
	local v1969

	for _, name in ipairs(t4.Survive.NAMES) do
		local v1972 = t4.Survive.level(name)

		if v1972 and (not v1969 or v1972 < v1969) then
			v1968 = name
			v1969 = v1972
		end
	end

	return v1968, v1969
end
t4.Survive.danger = function()
	local v1973, v1974 = t4.Survive.worst()

	if v1973 and v1974 < 0.4 then
		return v1973, v1974
	end

	return nil
end
t4.Survive.safeSpot = function(p238)
	local v1975 = v82()

	if not v1975 then
		return nil
	end

	if p238 == "Cold" then
		local v1976
		local v1977

		for _, v in ipairs(v1308("WarmSpot")) do
			local v1980 = t21.posOf(v)

			if v1980 then
				local Magnitude = (v1980 - v1975.Position).Magnitude

				if not v1977 or Magnitude < v1977 then
					v1976 = v1980
					v1977 = Magnitude
				end
			end
		end

		if v1976 then
			return v1976 + Vector3.new(0, 3, 0)
		end
	end

	if p238 == "Oxygen" then
		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		raycastParams.FilterDescendantsInstances = { v81() }
		raycastParams.IgnoreWater = false

		local hit = workspace:Raycast(v1975.Position + Vector3.new(0, 400, 0), Vector3.new(0, -800, 0), raycastParams)

		if hit then
			return hit.Position + Vector3.new(0, 4, 0)
		end
	end

	local v1984
	local v1985

	for _, v in pairs(t23.zones()) do
		local Magnitude = (v.Position - v1975.Position).Magnitude

		if Magnitude > 300 and (not v1985 or Magnitude < v1985) then
			v1984 = v
			v1985 = Magnitude
		end
	end

	return v1984 and t21.ground(v1984.Position + Vector3.new(0, v1984.Size.Y / 2, 0), 10) or nil
end

do
	t4.Survive.lavaParts = function(p239)
		if p239:IsA("BasePart") then
			local ok = p239.Material == Enum.Material.CrackedLava

			if not ok then
				ok = p239.Name:lower():find("lava", 1, true) or p239:HasTag("KillPart") or p239:HasTag("VolcanicLava") or p239:HasTag("FreezingWater") or p239:HasTag("ToxicWater")
			end

			if ok then
				if t4.Survive.lava[p239] == nil then
					t4.Survive.lava[p239] = p239.CanTouch
				end

				p239.CanTouch = not v52("noLava") and t4.Survive.lava[p239] or false
			end
		end
	end
end

do
	t4.Survive.step = function()
		if not v52("noLava") or t4.Survive.lavaScanned then
			if not v52("noLava") and next(t4.Survive.lava) then
				for k, v in pairs(t4.Survive.lava) do
					pcall(function()
						k.CanTouch = v
					end)
				end

				table.clear(t4.Survive.lava)
				t4.Survive.lavaScanned = false
			end
		else
			t4.Survive.lavaScanned = true
			task.spawn(function()
				for i, descendant in ipairs(workspace:GetDescendants()) do
					t4.Survive.lavaParts(descendant)

					if i % 1500 == 0 then
						task.wait()
					end
				end
			end)
			v55(workspace.DescendantAdded, function(p240)
				if v52("noLava") then
					t4.Survive.lavaParts(p240)
				end
			end)
		end

		if not v52("surviveGuard") then
			if t4.Survive.back then
				t4.Survive.back = nil

				if t21.busyWith == "recovering" then
					t21.busyWith = nil
				end
			end

			t4.Survive.note = v52("noLava") and "Lava can't hurt you" or "Off"

			return
		end

		local v1994 = v84()
		local v1995 = v82()

		if not v1994 or not v1995 or v1994.Health <= 0 then
			return
		end

		local v1996, v1997 = t4.Survive.worst()
		local v1998 = v1994.Health / math.max(v1994.MaxHealth, 1)

		if not t4.Survive.back then
			local v1999

			if v1996 and v1997 < 0.4 then
				v1999 = v1996
			elseif v52("healthEscape") and v1998 < 0.35 then
				v1999 = "Health"
			end

			if not v1999 or t21.busyWith then
				t4.Survive.note = v1996 and string.format("Safe. Lowest bar: %s %d%%", v1996, math.floor(v1997 * 100)) or "Safe. Nothing is draining right now"

				return
			end

			local v2000 = t4.Survive.safeSpot(v1999)

			if v2000 then
				t4.Survive.back = v1995.CFrame
				t4.Survive.leftAt = os.clock()
				t14.fire("RE/FishingRod/Reset")
				t21.tp(v2000)
				t21.busyWith = "recovering"
				t4.Survive.note = "Low " .. v1999 .. ", recovering somewhere safe"
				t8.add(t4.Survive.note, "survive" .. os.time())
			end

			return
		end

		if (not v1996 or v1997 >= 0.9) and v1998 >= 0.8 then
			t21.tp(t4.Survive.back.Position)
			pcall(function()
				v82().CFrame = t4.Survive.back
			end)
			t4.Survive.back = nil

			if t21.busyWith == "recovering" then
				t21.busyWith = nil
			end

			t4.Survive.note = "Recovered, went back"
		elseif os.clock() - (t4.Survive.leftAt or 0) > 90 then
			t21.tp(t4.Survive.back.Position)
			pcall(function()
				v82().CFrame = t4.Survive.back
			end)
			t4.Survive.back = nil

			if t21.busyWith == "recovering" then
				t21.busyWith = nil
			end

			t4.Survive.note = "Recovered, went back"
		else
			t4.Survive.note = "Recovering (" .. (v1996 and v1996 .. " " .. math.floor(v1997 * 100) .. "%, " or "") .. "health " .. math.floor(v1998 * 100) .. "%)"
		end
	end
end

t4.Indicator = {
	gui = nil
}
t4.Indicator.step = function()
	local v2001 = v81()
	local Head = v2001 and v2001:FindFirstChild("Head")

	if not v52("catchIndicator") or not Head then
		if t4.Indicator.gui then
			pcall(function()
				t4.Indicator.gui:Destroy()
			end)
			t4.Indicator.gui = nil
		end

		return
	end

	if not t4.Indicator.gui or t4.Indicator.gui.Parent ~= Head then
		if t4.Indicator.gui then
			pcall(function()
				t4.Indicator.gui:Destroy()
			end)
		end

		local BillboardGui = Instance.new("BillboardGui")

		BillboardGui.Name = "NEOXCatch"
		BillboardGui.Size = UDim2.fromOffset(160, 34)
		BillboardGui.StudsOffset = Vector3.new(0, 3.2, 0)
		BillboardGui.AlwaysOnTop = true

		local TextLabel = Instance.new("TextLabel")

		TextLabel.Name = "L"
		TextLabel.Size = UDim2.fromScale(1, 1)
		TextLabel.BackgroundTransparency = 1
		TextLabel.Font = Enum.Font.GothamBold
		TextLabel.TextSize = 18
		TextLabel.TextStrokeTransparency = 0.4
		TextLabel.TextColor3 = Color3.new(1, 1, 1)
		TextLabel.Parent = BillboardGui
		BillboardGui.Parent = Head
		t4.Indicator.gui = BillboardGui
	end

	local v2005 = t20.state()
	local text = ""
	local color3 = Color3.new(1, 1, 1)

	if v2005 == 4 then
		text = "Casting"
	elseif v2005 == 5 then
		text = "Waiting..."
		color3 = Color3.fromRGB(190, 200, 220)
	elseif v2005 == 6 or v2005 == 7 or t20.shaking() then
		text = "BITE!"
		color3 = Color3.fromRGB(255, 210, 60)
	elseif v2005 == 8 or t20.reeling() then
		text = "Reeling"
		color3 = Color3.fromRGB(90, 220, 120)
	end

	t4.Indicator.gui.L.Text = text
	t4.Indicator.gui.L.TextColor3 = color3
end
t4.LowMem = {
	saved = setmetatable({}, {
		__mode = "k"
	}),
	on = false
}
t4.LowMem.apply = function(p241)
	if p241 == t4.LowMem.on then
		return
	end

	t4.LowMem.on = p241
	task.spawn(function()
		for i, descendant in ipairs(workspace:GetDescendants()) do
			if descendant:IsA("Decal") or descendant:IsA("Texture") then
				if p241 then
					if t4.LowMem.saved[descendant] == nil then
						t4.LowMem.saved[descendant] = descendant.Transparency
					end

					descendant.Transparency = 1
				elseif t4.LowMem.saved[descendant] ~= nil then
					descendant.Transparency = t4.LowMem.saved[descendant]
				end
			end

			if i % 1500 == 0 then
				task.wait()
			end
		end

		pcall(function()
			workspace.Terrain.Decoration = not p241
		end)

		if p241 then
			pcall(function()
				if type(collectgarbage) == "function" then
					collectgarbage("collect")
				end
			end)
		end
	end)
end
t4.Finder = {}

do
	t4.Finder.go = function(p242)
		if type(p242) ~= "string" or p242 == "" then
			return false
		end

		local v2010 = p242:lower()
		local v2011 = v82()
		local v2012
		local v2013
		local v2014 = v81()

		for _, descendant in ipairs(workspace:GetDescendants()) do
			if descendant:IsA("Model") or descendant:IsA("BasePart") then
				if descendant.Name:lower():find(v2010, 1, true) and (not v2014 or not descendant:IsDescendantOf(v2014)) then
					local v2017 = t21.posOf(descendant)

					if v2017 and v2011 then
						local Magnitude = (v2017 - v2011.Position).Magnitude

						if not v2013 or Magnitude < v2013 then
							v2012 = v2017
							v2013 = Magnitude
						end
					end
				end
			end
		end

		if not v2012 then
			return false
		end

		t21.tp(v2012 + Vector3.new(0, 4, 0))

		return true
	end
end

do
	t4.Finder.companions = function()
		local companions = t14.lib("companions")
		local t179 = {}
		local v2021 = type(companions) == "table" and companions or {}

		for k, v in pairs(v2021) do
			if type(k) == "string" and type(v) == "table" then
				table.insert(t179, k)
			end
		end

		return v100(t179)
	end
end

t4.Hud = {
	gui = nil,
	xpStart = nil,
	lvlStart = nil,
	coinsStart = nil,
	at = os.clock()
}
t4.Hud.FIELDS = {
	"Coins",
	"Coins Per Hour",
	"Auto Sell",
	"Last Catch",
	"Fish Caught",
	"Fish Per Hour",
	"Level",
	"XP Per Hour",
	"Rod",
	"Bait",
	"Backpack Worth",
	"Session Time",
	"Server Players",
	"FPS",
	"Ping",
	"Where Am I",
	"Position"
}
t4.Hud.ensure = function()
	if t4.Hud.gui and t4.Hud.gui.Parent then
		return t4.Hud.gui
	end

	local ScreenGui = Instance.new("ScreenGui")

	ScreenGui.Name = "NEOXInfo"
	ScreenGui.ResetOnSpawn = false
	ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

	local Frame = Instance.new("Frame")

	Frame.Name = "Panel"
	Frame.AnchorPoint = Vector2.new(1, 0)
	Frame.Position = UDim2.new(1, -16, 0, 60)
	Frame.Size = UDim2.fromOffset(220, 0)
	Frame.AutomaticSize = Enum.AutomaticSize.Y
	Frame.BackgroundColor3 = Color3.fromRGB(18, 20, 26)
	Frame.BackgroundTransparency = 0.15
	Frame.Active = true
	Frame.Draggable = true
	Frame.Parent = ScreenGui

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(0, 8)
	UICorner.Parent = Frame

	local UIStroke = Instance.new("UIStroke")

	UIStroke.Color = Color3.fromRGB(60, 64, 78)
	UIStroke.Thickness = 1
	UIStroke.Parent = Frame

	local UIPadding = Instance.new("UIPadding")

	UIPadding.PaddingTop = UDim.new(0, 8)
	UIPadding.PaddingBottom = UDim.new(0, 8)
	UIPadding.PaddingLeft = UDim.new(0, 10)
	UIPadding.PaddingRight = UDim.new(0, 10)
	UIPadding.Parent = Frame

	local TextLabel = Instance.new("TextLabel")

	TextLabel.Name = "Title"
	TextLabel.BackgroundTransparency = 1
	TextLabel.Size = UDim2.new(1, 0, 0, 16)
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.TextSize = 12
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel.TextColor3 = Color3.fromRGB(160, 140, 255)
	TextLabel.Text = "NEOX HUB"
	TextLabel.Parent = Frame

	local TextLabel2 = Instance.new("TextLabel")

	TextLabel2.Name = "Body"
	TextLabel2.BackgroundTransparency = 1
	TextLabel2.Position = UDim2.fromOffset(0, 20)
	TextLabel2.Size = UDim2.new(1, 0, 0, 0)
	TextLabel2.AutomaticSize = Enum.AutomaticSize.Y
	TextLabel2.Font = Enum.Font.Gotham
	TextLabel2.TextSize = 13
	TextLabel2.LineHeight = 1.15
	TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel2.TextYAlignment = Enum.TextYAlignment.Top
	TextLabel2.TextColor3 = Color3.fromRGB(230, 232, 240)
	TextLabel2.TextWrapped = true
	TextLabel2.Parent = Frame

	local hui

	pcall(function()
		hui = type(gethui) == "function" and gethui() or game:GetService("CoreGui")
	end)

	if not pcall(function()
		ScreenGui.Parent = hui
	end) or not ScreenGui.Parent then
		ScreenGui.Parent = LocalPlayer:FindFirstChildOfClass("PlayerGui")
	end

	t4.Hud.gui = ScreenGui

	return ScreenGui
end
t4.Hud.xp = function()
	return v68(t15.stat("xp") or t15.stat("XP") or t15.stat("exp"), 0)
end

do
	t4.Hud.LINES = {
		Coins = function()
			return "Coins: " .. v76(t15.coins())
		end,
		["Coins Per Hour"] = function(p243)
			return "Coins Per Hour: " .. v76((t2.coinsStart and t15.coins() - t2.coinsStart or 0) / p243)
		end,
		["Auto Sell"] = function()
			return "Auto Sell: " .. (v52("autoSell") and "On" or "Off")
		end,
		["Last Catch"] = function()
			return "Last Catch: " .. (t2.lastCatch or "None yet")
		end,
		["Fish Caught"] = function()
			return "Fish Caught: " .. t2.caught
		end,
		["Fish Per Hour"] = function(p244)
			return "Fish Per Hour: " .. math.floor(t2.caught / p244)
		end,
		Level = function()
			return "Level: " .. t15.level()
		end,
		["XP Per Hour"] = function(p245)
			t4.Hud.xpStart = t4.Hud.xpStart or t4.Hud.xp()
			t4.Hud.lvlStart = t4.Hud.lvlStart or t15.level()

			if t15.level() == t4.Hud.lvlStart then
				return "XP Per Hour: " .. v76(math.max(t4.Hud.xp() - t4.Hud.xpStart, 0) / p245)
			end

			return "Levels Gained: " .. t15.level() - t4.Hud.lvlStart
		end,
		Rod = function()
			return "Rod: " .. t15.rodName()
		end,
		Bait = function()
			return "Bait: " .. t15.baitName()
		end,
		["Backpack Worth"] = function()
			return "Backpack Worth: " .. t93.text()
		end,
		["Session Time"] = function()
			return "Session: " .. v70(os.clock() - t2.startClock)
		end,
		FPS = function()
			return "FPS: " .. math.floor(workspace:GetRealPhysicsFPS())
		end,
		["Where Am I"] = function()
			return "Area: " .. tostring(t36 and t36.zone and t36.zone() or "?")
		end,
		Position = function()
			local v2032 = v82()

			if not v2032 then
				return "Position: ?"
			end

			local Position = v2032.Position

			return string.format("Position: %d, %d, %d", math.floor(Position.X), math.floor(Position.Y), math.floor(Position.Z))
		end,
		Ping = function()
			local n28 = 0

			pcall(function()
				n28 = math.floor(LocalPlayer:GetNetworkPing() * 1000)
			end)

			return "Ping: " .. n28 .. " ms"
		end,
		["Server Players"] = function()
			return "Players: " .. #Players:GetPlayers() .. "/" .. Players.MaxPlayers
		end
	}
end

do
	t4.Hud.line = function(p246)
		local v2035 = t4.Hud.LINES[p246]

		if v2035 then
			return v2035(math.max((os.clock() - t2.startClock) / 3600, 0.01))
		end

		return nil
	end
end

do
	t4.Hud.step = function()
		local hudFields = type(t3.hudFields) == "table" and t3.hudFields or {}

		if not v52("hudOn") or not next(hudFields) then
			if t4.Hud.gui then
				pcall(function()
					t4.Hud.gui:Destroy()
				end)
				t4.Hud.gui = nil
			end

			return
		end

		local v2037 = t4.Hud.ensure()
		local t180 = {}

		for _, field in ipairs(t4.Hud.FIELDS) do
			if hudFields[field] then
				local v2041 = t4.Hud.line(field)

				if v2041 then
					table.insert(t180, v2041)
				end
			end
		end

		v2037.Panel.Body.Text = table.concat(t180, "\n")
	end
end

t4.Reports = {}
t4.Reports.step = function()
	if v52("hookHourly") and not v65("hourlyreport", 3600) and os.clock() - t2.startClock > 60 then
		task.spawn(t32.send, "Hourly Report", t128.text() .. "\n\n" .. t4.Bag.summary(), 9133302, false)
	end

	if v52("hookQuests") and not v65("questreport", math.max(v68(t3.hookQuestMins, 10), 1) * 60) and os.clock() - t2.startClock > 60 then
		task.spawn(t32.send, "Quest Status", t4.QuestAuto.text(), 959977, false)
	end
end

do
	t70.wanted = function(p247)
		local v2042 = tostring(t3.itemNames or "")

		if v2042 == "" then
			return true
		end

		local v2043 = (tostring(p247.ObjectText) .. " " .. (p247.Parent and p247.Parent.Name or "")):lower()

		for match in v2042:gmatch("[^,]+") do
			local v2045 = match:gsub("^%s+", ""):gsub("%s+$", ""):lower()

			if v2045 == "" or not v2043:find(v2045, 1, true) then
				continue
			end

			return true
		end

		return false
	end
end

t4.Extra3 = {}
t4.Extra3.step = function()
	t4.Husky.hook()
	t4.Ornaments.esp()
	t4.LowMem.apply(v52("lowMem"))
end
t140.close = function()
	local v2046 = v81()
	local dialoglink = v2046 and v2046:FindFirstChild("dialoglink")
	local v2048 = v82()

	if not dialoglink or not v2048 then
		return
	end

	local CFrame_ = v2048.CFrame

	v2048.CFrame = CFrame_ + Vector3.new(0, 80, 0)
	task.wait(0.3)
	v2048.CFrame = CFrame_
end
t4.FishHunt = {
	note = "Type a fish name"
}
t4.FishHunt.zones = function()
	local shared = ReplicatedStorage:FindFirstChild("shared")
	local modules = shared and shared:FindFirstChild("modules")
	local library = modules and modules:FindFirstChild("library")
	local fish = library and library:FindFirstChild("fish")
	local v2054 = t14.require(fish and fish:FindFirstChild("zones"), "lib:fishzones")

	return type(v2054) == "table" and v2054 or {}
end

do
	t4.FishHunt.find = function(p248)
		local v2055 = tostring(p248 or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")

		if v2055 == "" then
			return nil
		end

		local v2056 = t17.lib() or {}

		if v2056[p248] then
			return p248
		end

		local v2057

		for k in pairs(v2056) do
			if type(k) ~= "string" then
				continue
			end

			local v2059 = k:lower()

			if v2059 == v2055 then
				return k
			end

			if v2059:find(v2055, 1, true) and (not v2057 or #k < #v2057) then
				v2057 = k
			end
		end

		return v2057
	end
end

do
	t4.FishHunt.where = function(p249)
		local t181 = {}

		for k, v in pairs(t4.FishHunt.zones()) do
			if type(k) == "string" and type(v) == "table" and type(v.Pool) == "table" then
				for _, v2 in ipairs(v.Pool) do
					if v2 == p249 then
						table.insert(t181, k)

						break
					end
				end
			end
		end

		local v2065 = t17.info(p249)

		if #t181 == 0 and type(v2065) == "table" and type(v2065.From) == "string" then
			table.insert(t181, v2065.From)
		end

		return v100(t181)
	end
end

t4.FishHunt.info = function(p250)
	local v2066 = t17.info(p250)

	if type(v2066) ~= "table" then
		return "Couldn't find that fish"
	end

	local inYourBestiary = t35.caught()[p250] and "Yes" or "No"
	local t182 = {
		p250 .. " (" .. tostring(v2066.Rarity or "?") .. ")",
		"In Your Bestiary: " .. inYourBestiary,
		"Lives At: " .. table.concat(t4.FishHunt.where(p250), ", ")
	}

	if v2066.FavouriteBait and v2066.FavouriteBait ~= "None" then
		table.insert(t182, "Favourite Bait: " .. tostring(v2066.FavouriteBait))
	end

	if v2066.FavouriteTime then
		table.insert(t182, "Best Time: " .. tostring(v2066.FavouriteTime))
	end

	if type(v2066.Seasons) == "table" and #v2066.Seasons > 0 then
		table.insert(t182, "Seasons: " .. table.concat(v2066.Seasons, ", "))
	end

	if type(v2066.Weather) == "table" and #v2066.Weather > 0 then
		table.insert(t182, "Weather: " .. table.concat(v2066.Weather, ", "))
	end

	return table.concat(t182, "\n")
end

do
	t4.FishHunt.go = function(p251)
		for _, v in ipairs(t4.FishHunt.where(p251)) do
			if t23.pool(v) then
				if t127.goTo(v) then
					return true, v
				end

				continue
			end

			if not t23.zones()[v] then
				continue
			end

			if t23.go(v) then
				return true, v
			end
		end

		return false
	end
end

do
	t4.FishHunt.start = function(p252)
		local v2073 = t4.FishHunt.find(p252)

		if not v2073 then
			t4.FishHunt.note = "Couldn't find a fish called " .. tostring(p252)

			return false
		end

		local v2074 = t17.info(v2073)

		if v52("huntBait") and type(v2074) == "table" and v2074.FavouriteBait and v2074.FavouriteBait ~= "None" then
			t14.fire("RE/Bait/Equip", v2074.FavouriteBait)
		end

		local v2075, v2076 = t4.FishHunt.go(v2073)

		if v2075 then
			task.wait(1)
			t22.save()
			t3.useSpot = true
			pcall(function()
				t5.els.UseSpot:Set(true)
			end)
			t4.FishHunt.note = "Fishing for " .. v2073 .. " at " .. v2076
		else
			t4.FishHunt.note = v2073 .. " lives at " .. table.concat(t4.FishHunt.where(v2073), ", ") .. " but that place isn't loaded or the pool isn't up right now"
		end

		return v2075
	end
end

t4.EventFish = {}
t4.EventFish.sources = function()
	local t183 = {}
	local t184 = {}
	local v2079 = t17.lib() or {}

	for _, v in pairs(v2079) do
		if type(v) == "table" and (v.IsLimitedBestiary or v.FromLimited) and type(v.From) == "string" and not t183[v.From] then
			t183[v.From] = true
			table.insert(t184, v.From)
		end
	end

	return v100(t184)
end

do
	t4.EventFish.missing = function(p253)
		local v2082 = t35.caught()
		local t185 = {}
		local n29 = 0
		local n30 = 0
		local v2086 = t17.lib() or {}

		for k, v in pairs(v2086) do
			if type(k) == "string" and type(v) == "table" and v.From == p253 and not v.NonFish and not v.IsCrate then
				n30 += 1

				if v2082[k] then
					n29 += 1
				else
					table.insert(t185, k)
				end
			end
		end

		return v100(t185), n29, n30
	end
end

t4.EventFish.text = function()
	local eventSource = t3.eventSource

	if type(eventSource) ~= "string" then
		return "Pick an event"
	end

	local v2090, v2091, v2092 = t4.EventFish.missing(eventSource)

	return eventSource .. ": " .. v2091 .. "/" .. v2092 .. " caught\nStill Need: " .. (#v2090 > 0 and table.concat(v2090, ", ") or "Nothing, all done!")
end
t4.EventSell = {
	note = "Off"
}

do
	t4.EventSell.merchant = function()
		local npcs = workspace:FindFirstChild("world") and workspace.world:FindFirstChild("npcs")
		local descendants = npcs and npcs:GetDescendants() or {}

		for _, descendant in ipairs(descendants) do
			if descendant:IsA("RemoteFunction") and descendant.Name == "FischmasSellAll" then
				return descendant:FindFirstAncestorOfClass("Model")
			end
		end

		local descendants2 = npcs and npcs:GetDescendants() or {}

		for _, v in ipairs(descendants2) do
			if not v:IsA("Model") or not v:FindFirstChildOfClass("Humanoid") then
				continue
			end

			local v2100 = v.Name:lower()

			if v2100:find("fischmas", 1, true) then
				return v
			end

			if not v2100:find("merchant", 1, true) then
				continue
			end

			if v2100:find("north", 1, true) then
				return v
			end

			if v2100:find("elf", 1, true) or v2100:find("santa", 1, true) then
				return v
			end
		end

		return nil
	end
end

do
	t4.EventSell.now = function()
		local FischmasSellAll, v2102 = t14.invoke("FischmasSellAll", 10)

		if FischmasSellAll and v2102 ~= false and v2102 ~= nil then
			return true
		end

		local v2103 = t4.EventSell.merchant()

		if not v2103 then
			return false, "Couldn't find the Fischmas merchant (go near it once)"
		end

		local v2104 = v82()
		local CFrame_ = v2104 and v2104.CFrame

		t21.busyWith = "selling to the Fischmas merchant"
		t23.goNpc(v2103)
		task.wait(0.6)

		local FischmasSellAll2, v2107 = t14.invoke("FischmasSellAll", 10)

		if CFrame_ then
			if t22.pos and v52("useSpot") then
				t22.back()
			else
				t21.tp(CFrame_.Position)
			end
		end

		t21.busyWith = nil

		return FischmasSellAll2 and v2107 ~= false, FischmasSellAll2 and "" or tostring(v2107)
	end
end

t4.EventSell.step = function()
	if not v52("autoEventSell") then
		t4.EventSell.note = "Off"

		return
	end

	if t21.busyWith or t20.reeling() or t20.shaking() then
		return
	end

	if v65("eventsell", math.max(v68(t3.eventSellMins, 5), 1) * 60) then
		return
	end

	local v2108, v2109 = t4.EventSell.now()

	t4.EventSell.note = v2108 and "Sold to the Fischmas merchant at " .. os.date("%H:%M") or tostring(v2109)
end
t37.ffAt = 0
t37.fastFrame = function()
	if not t37.fast() then
		return
	end

	local now = os.clock()

	if now - t37.ffAt < 0.03 then
		return
	end

	t37.ffAt = now

	if v323("autoShake") and t20.shaking() then
		task.spawn(pcall, t42.step)
	end

	if v323("autoReel") and not t43.busy then
		t43.busy = true
		task.spawn(function()
			pcall(t43.step)
			t43.busy = false
		end)
	end

	if v323("autoFish") then
		if not (t37.running or t20.reeling() or t20.shaking()) then
			task.spawn(pcall, t37.step)
		end
	end
end
t4.Limits = {
	note = "Off",
	startCaught = nil,
	startAt = nil,
	fired = false
}
t4.Limits.step = function()
	local v2111 = v68(t3.stopFish, 0)
	local v2112 = v68(t3.stopMins, 0)
	local v2113 = v68(t3.stopLevel, 0)

	if v2111 <= 0 and v2112 <= 0 and v68(t3.stopCoins, 0) <= 0 and v2113 <= 0 then
		t4.Limits.note = "Off"

		local Limits = t4.Limits
		local Limits2 = t4.Limits

		t4.Limits.startCaught = nil
		Limits.startAt = nil
		Limits2.fired = false

		return
	end

	if not v323("autoFish") then
		local Limits = t4.Limits
		local Limits2 = t4.Limits

		t4.Limits.startCaught = nil
		Limits.startAt = nil
		Limits2.startCoins = nil
		t4.Limits.note = "Starts counting when Auto Fish is on"

		return
	end

	t4.Limits.startCaught = t4.Limits.startCaught or t2.caught
	t4.Limits.startAt = t4.Limits.startAt or os.clock()

	local v2118 = t2.caught - t4.Limits.startCaught
	local v2119 = (os.clock() - t4.Limits.startAt) / 60
	local v2120 = v68(t3.stopCoins, 0)
	local v2121 = v2111 > 0 and v2118 >= v2111 or v2112 > 0 and v2119 >= v2112 or v2120 > 0 and t15.coins() >= v2120 or v2113 > 0 and t15.level() >= v2113

	t4.Limits.note = "Caught " .. v2118 .. (v2111 > 0 and "/" .. v2111 or "") .. " | " .. math.floor(v2119) .. (v2112 > 0 and "/" .. v2112 or "") .. " min"

	if v2111 > 0 and v2118 > 0 and v2119 > 1 then
		local Limits = t4.Limits

		Limits.note ..= "\nFish goal in about " .. v70((v2111 - v2118) / (v2118 / v2119) * 60)
	end

	t4.Limits.startCoins = t4.Limits.startCoins or t15.coins()

	local v2123 = t15.coins() - t4.Limits.startCoins

	if v2120 > 0 and v2123 > 0 and v2119 > 1 then
		local Limits = t4.Limits

		Limits.note ..= "\nCoin goal in about " .. v70(math.max(v2120 - t15.coins(), 0) / (v2123 / v2119) * 60)
	end

	if v2113 > 0 then
		local Limits = t4.Limits

		Limits.note ..= "\nLevel " .. t15.level() .. " / " .. v2113
	end

	if v2121 and not t4.Limits.fired then
		t4.Limits.fired = true
		t3.autoFish = false
		pcall(function()
			t5.els.AutoFish:Set(false)
		end)
		v64("Auto Fish", "Limit reached, stopped fishing.", "Success")
		task.spawn(t32.send, "Farm Limit Reached", t128.text(), 2278750, true)

		local stopAction = t3.stopAction

		if stopAction == "Leave The Game" then
			task.wait(2)
			LocalPlayer:Kick("NEOX HUB: farm limit reached")
		elseif stopAction == "Server Hop" then
			task.wait(2)
			t33.go(false)
		end
	end
end
t4.Crowd = {
	note = "Off"
}
t4.Crowd.step = function()
	local v2127 = v68(t3.crowdMax, 0)

	if not v52("crowdHop") or v2127 <= 0 then
		t4.Crowd.note = "Off"

		return
	end

	local v2128 = #Players:GetPlayers()

	if v2127 < v2128 and not v65("crowdhop", 60) then
		t4.Crowd.note = v2128 .. " players here, hopping to a smaller server"
		t33.go(true)
	else
		t4.Crowd.note = v2128 .. " players here (max " .. v2127 .. ")"
	end
end
t4.Staff.here = function()
	for _, v in pairs(t4.Staff.seen) do
		if v then
			return true
		end
	end

	return false
end
t4.Smooth = {}

do
	t4.Smooth.apply = function()
		t136.graphics(true)
		t136.particles(true)
		t3.lowMem = true
		t4.LowMem.apply(true)

		if type(setfpscap) == "function" then
			pcall(setfpscap, 240)
		end

		for _, v in ipairs({
			"LowGraphics",
			"NoParticles",
			"LowMem"
		}) do
			pcall(function()
				if t5.els[v] and not t5.els[v].Value then
					t5.els[v]:Set(true)
				end
			end)
		end
	end
end

t4.LuckWatch = {
	last = 1
}
t4.LuckWatch.step = function()
	local v2133 = v68(t76.val("luck_Server"), 1)

	if v52("luckAlert") and v2133 > 1 and t4.LuckWatch.last <= 1 then
		v64("Server Luck", "Server luck is now x" .. v2133 .. "! Great time to fish.", "Success")

		if v52("hookSea") then
			task.spawn(t32.send, "Server Luck Boost", "Server luck is now x" .. v2133, 2278750, true)
		end
	end

	t4.LuckWatch.last = v2133
end
t4.Guide = {}

do
	t4.Guide.allRods = function()
		local rods = t14.lib("rods") or {}
		local t186 = {}

		for k, rod in pairs(rods) do
			if type(k) == "string" and type(rod) == "table" and (rod.Luck or rod.LureSpeed) then
				table.insert(t186, k)
			end
		end

		return v100(t186)
	end
end

do
	t4.Guide.n = function(p254)
		local v2138 = tonumber(p254)

		if not v2138 then
			return "?"
		end

		if v2138 == math.huge then
			return "Infinite"
		end

		return tostring(math.floor(v2138 * 100) / 100)
	end
end

t4.Guide.rodLine = function(p255)
	local v2139 = t4.RodInfo.stats(p255)

	if not v2139 then
		return p255 .. ": unknown rod"
	end

	local v2140 = v96(t15.ownedRods())[p255] and "Yes" or "No"
	local v2141 = tonumber(v2139.Price)
	local v2142 = v2141 and v2141 > 0 and v2141 ~= math.huge and not v2139.Unpurchasable and v76(v2141) .. " coins" or "Can't buy with coins"

	return table.concat({
		p255 .. " (Owned: " .. v2140 .. ")",
		"Luck " .. t4.Guide.n(v2139.Luck) .. "% | Lure " .. t4.Guide.n(v2139.LureSpeed) .. "%",
		"Strength " .. t4.Guide.n(v2139.Strength) .. " | Resilience " .. t4.Guide.n(v2139.Resilience) .. "% | Control " .. t4.Guide.n(v2139.Control),
		"Line " .. t4.Guide.n(v2139.LineDistance) .. " | Price: " .. v2142
	}, "\n")
end

do
	t4.Guide.compare = function()
		local rodA = t3.rodA
		local rodB = t3.rodB

		if type(rodA) ~= "string" and type(rodB) ~= "string" then
			return "Pick two rods to compare"
		end

		local t187 = {}
		local v2146, v2147, result, v2149, v2150, v2151

		if type(rodA) == "string" then
			table.insert(t187, t4.Guide.rodLine(rodA))

			if type(rodB) == "string" then
				table.insert(t187, t4.Guide.rodLine(rodB))

				if type(rodA) == "string" and type(rodB) == "string" then
					v2150 = t4.RodInfo.stats(rodA)
					v2151 = t4.RodInfo.stats(rodB)

					if v2150 and v2151 then
						v2146 = v68(v2150.Luck, 0)
						v2147 = v68(v2151.Luck, 0)
						result = v2146 == v2147

						if result then
							result = "Same luck"

							if not result then
								result = (v2146 > v2147 and rodA or rodB) .. " has more luck"
							end

							table.insert(t187, "Result: " .. result)
						else
							v2149 = v2146 > v2147 and rodA or rodB
							result = v2149 .. " has more luck"
							table.insert(t187, "Result: " .. result)
						end
					end
				end
			elseif type(rodA) == "string" and type(rodB) == "string" then
				v2150 = t4.RodInfo.stats(rodA)
				v2151 = t4.RodInfo.stats(rodB)

				if v2150 and v2151 then
					v2146 = v68(v2150.Luck, 0)
					v2147 = v68(v2151.Luck, 0)
					result = v2146 == v2147

					if result then
						result = "Same luck"

						if not result then
							v2149 = v2146 > v2147 and rodA or rodB
							result = v2149 .. " has more luck"
						end

						table.insert(t187, "Result: " .. result)
					else
						v2149 = v2146 > v2147 and rodA or rodB
						result = v2149 .. " has more luck"
						table.insert(t187, "Result: " .. result)
					end
				end
			end
		elseif type(rodB) == "string" then
			table.insert(t187, t4.Guide.rodLine(rodB))

			if type(rodA) == "string" and type(rodB) == "string" then
				v2150 = t4.RodInfo.stats(rodA)
				v2151 = t4.RodInfo.stats(rodB)

				if v2150 and v2151 then
					v2146 = v68(v2150.Luck, 0)
					v2147 = v68(v2151.Luck, 0)
					result = v2146 == v2147

					if result then
						result = "Same luck"

						if not result then
							v2149 = v2146 > v2147 and rodA or rodB
							result = v2149 .. " has more luck"
						end

						table.insert(t187, "Result: " .. result)
					else
						v2149 = v2146 > v2147 and rodA or rodB
						result = v2149 .. " has more luck"
						table.insert(t187, "Result: " .. result)
					end
				end
			end
		elseif type(rodA) == "string" and type(rodB) == "string" then
			local v2152 = t4.RodInfo.stats(rodA)
			local v2153 = t4.RodInfo.stats(rodB)

			if v2152 and v2153 then
				v2146 = v68(v2152.Luck, 0)
				v2147 = v68(v2153.Luck, 0)
				result = v2146 == v2147 and "Same luck"

				if not result then
					v2149 = v2146 > v2147 and rodA or rodB
					result = v2149 .. " has more luck"
				end

				table.insert(t187, "Result: " .. result)
			end
		end

		return table.concat(t187, "\n\n")
	end
end

do
	t4.Guide.baitText = function()
		local bait = t14.lib("bait") or {}
		local t188 = {}

		for _, v in ipairs(t15.ownedBaits()) do
			local v2158 = bait[v]

			if type(v2158) == "table" then
				table.insert(t188, {
					name = v,
					b = v2158
				})
			end
		end

		table.sort(t188, function(p256, p257)
			return v68(p256.b.Luck, 0) > v68(p257.b.Luck, 0)
		end)

		if #t188 == 0 then
			return "You don't have any bait"
		end

		local t189 = {}

		for i, v in ipairs(t188) do
			if i > 12 then
				break
			end

			local t190 = {}

			for _, v2 in ipairs({
				"Luck",
				"PreferredLuck",
				"Lure",
				"Resilience",
				"Strength",
				"Control",
				"Weight"
			}) do
				if tonumber(v.b[v2]) and tonumber(v.b[v2]) ~= 0 then
					table.insert(t190, v2 .. " " .. t4.Guide.n(v.b[v2]))
				end
			end

			table.insert(t189, v.name .. ": " .. (#t190 > 0 and table.concat(t190, ", ") or "no bonus"))
		end

		return table.concat(t189, "\n")
	end
end

t4.Guide.luckText = function()
	local v2165 = t4.RodInfo.stats(t15.rodName())
	local v2166 = (t14.lib("bait") or {})[t15.baitName()]
	local v2168 = "Rod Luck: " .. (v2165 and t4.Guide.n(v2165.Luck) or "?") .. "% (" .. t15.rodName() .. ")"
	local v2169 = type(v2166) == "table"

	if v2169 then
		v2169 = t4.Guide.n(v2166.Luck or 0)
	end

	local v2170 = "Bait Luck: " .. (v2169 or "0") .. "% (" .. t15.baitName() .. ")"
	local v2171 = "Server Luck: x" .. t4.Guide.n(t76.val("luck_Server") or 1) .. " | Luck Boost: x" .. t4.Guide.n(t76.val("luck_Luck") or 1)
	local v2172 = "Mutation Boost: x" .. t4.Guide.n(t76.val("luck_Mutation") or 1) .. " | Shiny: x" .. t4.Guide.n(t76.val("luck_Shiny") or 1) .. " | Sparkling: x" .. t4.Guide.n(t76.val("luck_Sparkling") or 1)
	local v2173 = "Weather: " .. tostring(t76.val("weather") or "?") .. " | Time: " .. tostring(t76.val("cycle") or "?")
	local v2174 = "Your Boosts: " .. t4.Status.text()
	local t191 = {
		v2168,
		v2170,
		v2171,
		v2172,
		v2173,
		v2174
	}

	return table.concat(t191, "\n")
end

do
	t4.Guide.catchText = function()
		local t192 = {}
		local mutations = t2.mutations or {}

		for k, mutation in pairs(mutations) do
			table.insert(t192, k .. " " .. mutation)
		end

		table.sort(t192)

		return "Shiny: " .. (t2.shinies or 0) .. " | Sparkling: " .. (t2.sparkles or 0) .. "\nMutations: " .. (#t192 > 0 and table.concat(t192, ", ") or "None yet") .. "\nBy Rarity: " .. t128.rarityText()
	end
end

t4.BestiaryTab = {}
t4.BestiaryTab.islands = function()
	local t193 = {}

	for _, v in ipairs(t35.zoneList()) do
		table.insert(t193, v.zone)
	end

	return t193
end
t4.BestiaryTab.missing = function(p258)
	local v2182 = t35.caught()
	local t194 = {}
	local v2184 = t17.lib() or {}

	for k, v in pairs(v2184) do
		if not (type(k) ~= "string" or type(v) ~= "table" or not (v.From == p258 and not (v.NonFish or v.IsCrate or v2182[k]))) then
			table.insert(t194, k .. " (" .. tostring(v.Rarity or "?") .. ")")
		end
	end

	return v100(t194)
end
t4.BestiaryTab.text = function()
	local bestiaryIsland = t3.bestiaryIsland

	if type(bestiaryIsland) ~= "string" then
		return "Pick an island to see the fish you still need there"
	end

	local v2188 = t4.BestiaryTab.missing(bestiaryIsland)

	return bestiaryIsland .. ": " .. #v2188 .. " fish left\n" .. (#v2188 > 0 and table.concat(v2188, "\n") or "You caught them all here!")
end
t4.PlayerList = {}
t4.PlayerList.text = function()
	local t195 = {}
	local PlayerStats = workspace:FindFirstChild("PlayerStats")

	for _, player in ipairs(Players:GetPlayers()) do
		local PlayerName = PlayerStats and PlayerStats:FindFirstChild(player.Name)
		local T = PlayerName and PlayerName:FindFirstChild("T")
		local PlayerName2 = T and T:FindFirstChild(player.Name)
		local Stats = PlayerName2 and PlayerName2:FindFirstChild("Stats")
		local level = Stats and Stats:FindFirstChild("level")
		local rod = Stats and Stats:FindFirstChild("rod")

		table.insert(t195, player.DisplayName .. " (@" .. player.Name .. ")  Level " .. tostring(level and level.Value or "?") .. "  Rod: " .. tostring(rod and rod.Value or "?"))
	end

	return table.concat(t195, "\n")
end
t36.zones = function()
	return t4.FishHunt.zones()
end
t36.zone = function()
	local v2199 = v82()

	if not v2199 then
		return nil
	end

	local Position = v2199.Position
	local v2201 = t20.tool()
	local bobber = v2201 and v2201:FindFirstChild("bobber")

	if bobber and bobber:IsA("BasePart") then
		Position = bobber.Position
	end

	local zones = workspace:FindFirstChild("zones")
	local fishing = zones and zones:FindFirstChild("fishing")
	local v2205 = t36.zones()
	local Name
	local v2207
	local children = fishing and fishing:GetChildren() or {}

	for _, child in ipairs(children) do
		if child:IsA("BasePart") then
			local v2211 = child.CFrame:PointToObjectSpace(Position)
			local v2212 = child.Size / 2

			if math.abs(v2211.X) <= v2212.X and math.abs(v2211.Z) <= v2212.Z and math.abs(v2211.Y) <= v2212.Y + 60 then
				local v2213 = v2205[child.Name]
				local v2214 = type(v2213) == "table" and v68(v2213.Priority, 0) or 0

				if not v2207 or v2207 < v2214 then
					Name = child.Name
					v2207 = v2214
				end
			end
		end
	end

	if Name then
		return Name
	end

	local v2215 = v81()
	local zone = v2215 and v2215:FindFirstChild("zone")
	local Value = zone and zone.Value

	if typeof(Value) == "Instance" then
		return Value.Name
	end

	return nil
end
t36.fishText = function()
	local v2218 = t36.zone()

	if not v2218 then
		return "Stand near water to see what you can catch"
	end

	local v2219 = t36.zones()[v2218]
	local Pool = type(v2219) == "table" and type(v2219.Pool) == "table" and v2219.Pool or {}

	if #Pool == 0 then
		return "Zone: " .. v2218 .. "\nNo fish list for this spot"
	end

	local v2221 = t35.caught()
	local v2222 = tostring(t76.val("cycle") or "")
	local t196 = {}

	for _, v in ipairs(Pool) do
		local v2226 = t17.info(v)

		if not (type(v2226) ~= "table" or v2226.NonFish) then
			table.insert(t196, {
				name = v,
				f = v2226,
				rank = t17.rank(v2226.Rarity) or 0
			})
		end
	end

	table.sort(t196, function(p259, p260)
		return p259.rank > p260.rank
	end)

	local t197 = { "Zone: " .. v2218 .. " (" .. #t196 .. " fish)" }

	for i, v in ipairs(t196) do
		if i > 18 then
			table.insert(t197, "...and " .. #t196 - 18 .. " more")

			break
		end

		local t198 = {}

		if not v2221[v.name] then
			table.insert(t198, "NEW")
		end

		if v.f.FavouriteTime and tostring(v.f.FavouriteTime) == v2222 then
			table.insert(t198, "best time now")
		end

		table.insert(t197, v.name .. " (" .. tostring(v.f.Rarity or "?") .. ")" .. (#t198 > 0 and "  [" .. table.concat(t198, ", ") .. "]" or ""))
	end

	return table.concat(t197, "\n")
end
t4.Money = {}

do
	t4.Money.rank = function()
		local v2231 = t36.zones()
		local v2232 = t23.zones()
		local t199 = {}

		for k, v in pairs(v2231) do
			if not (type(k) ~= "string" or type(v) ~= "table" or type(v.Pool) ~= "table" or v.IsHunt) then
				if v2232[k] ~= nil or t23.pool(k) ~= nil then
					local n31 = 0
					local n32 = 0

					for _, v2 in ipairs(v.Pool) do
						local v2240 = t17.info(v2)

						if not (type(v2240) ~= "table" or v2240.NonFish) then
							local v2241 = math.max(v68(v2240.Chance, 0), 0)

							n31 += v2241
							n32 += v2241 * v68(v2240.Price, 0)
						end
					end

					if n31 > 0 and n32 > 0 then
						table.insert(t199, {
							zone = k,
							value = n32 / n31
						})
					end
				end
			end
		end

		table.sort(t199, function(p261, p262)
			return p261.value > p262.value
		end)

		return t199
	end
end

t4.Money.text = function()
	local v2242 = t4.Money.rank()

	if #v2242 == 0 then
		return "No spots loaded yet. Walk around a bit and refresh."
	end

	local t200 = {}

	for i, v in ipairs(v2242) do
		if not (i > 8) then
			table.insert(t200, i .. ". " .. v.zone .. ": about " .. v76(v.value) .. " coins per fish")

			continue
		end

		break
	end

	return table.concat(t200, "\n")
end

do
	t4.Money.goBest = function()
		for _, v in ipairs(t4.Money.rank()) do
			local v2248

			if t23.pool(v.zone) then
				v2248 = t127.goTo(v.zone)
			else
				v2248 = t23.go(v.zone)
			end

			if not v2248 then
				continue
			end

			task.wait(1)
			t22.save()
			t3.useSpot = true
			pcall(function()
				t5.els.UseSpot:Set(true)
			end)

			return true, v.zone
		end

		return false
	end
end

do
	t4.Money.mySpots = function()
		local t201 = {}
		local spots = t2.spots or {}

		for k, spot in pairs(spots) do
			local v2253 = math.max(((spot.last or os.clock()) - spot.first) / 60, 1)

			table.insert(t201, {
				zone = k,
				per = spot.value / math.max(spot.n, 1),
				n = spot.n,
				rate = spot.n / v2253 * 60
			})
		end

		table.sort(t201, function(p263, p264)
			return p263.per * p263.rate > p264.per * p264.rate
		end)

		if #t201 == 0 then
			return "Fish for a bit and your best spots show up here"
		end

		local t202 = {}

		for i, v in ipairs(t201) do
			if not (i > 8) then
				table.insert(t202, v.zone .. ": " .. v.n .. " fish, about " .. v76(v.per) .. " coins each, " .. math.floor(v.rate) .. " fish per hour")

				continue
			end

			break
		end

		return table.concat(t202, "\n")
	end
end

t4.Checklist = {}
t4.Checklist.text = function()
	local v2257 = t15.data() or {}
	local n33 = 0
	local n34 = 0
	local CrabCages = type(v2257.CrabCages) == "table" and v2257.CrabCages or {}

	for _, CrabCage in pairs(CrabCages) do
		if type(CrabCage) == "table" then
			if CrabCage.s == 2 then
				n33 += 1
			else
				n34 += 1
			end
		end
	end

	local n35 = 0
	local n36 = 0

	for _, v in ipairs(t4.Maps.list()) do
		n35 += 1

		if v.sub.Repaired then
			n36 += 1
		end
	end

	local t203 = {
		"Crab Cages Ready: " .. n33 .. " (" .. n34 .. " still filling)",
		"Treasure Maps: " .. n35 .. " (" .. n36 .. " fixed and ready to open)",
		"Crate Types In Backpack: " .. #t112.owned(),
		"Relics In Backpack: " .. #t141.relics(),
		"Boosts Active: " .. t4.Status.text()
	}

	return table.concat(t203, "\n")
end
t4.Checklist.claimAll = function()
	local n37 = 0

	local function v2272(p265, ...)
		if t14.fire(p265, ...) then
			n37 += 1
		end
	end

	v2272("RE/DailyReward/Claim")
	v2272("RE/RodJournal/ClaimAllRodRewards")
	v2272("RE/TotemCrafting/ClaimCraft")
	v2272("RE/PersonalAquarium/ClaimRewards")
	v2272("RE/Fischmas26/StockingVisit")
	v2272("claimGroupReward")
	task.spawn(t14.invoke, "RF/DevGift/Claim", 10)
	task.spawn(t14.invoke, "RF/Fischmas26/StockingClaim", 10)
	task.spawn(t14.invoke, "RF/PilgrimTracker/Spin", 10)

	local v2273 = t15.rodName()

	for i = 1, 12 do
		t14.fire("RE/Mastery/ClaimQuest", v2273, i)
	end

	local v2275 = t15.data() or {}
	local Challenges = type(v2275.Challenges) == "table" and v2275.Challenges or {}

	for k in pairs(Challenges) do
		task.spawn(t14.invoke, "RF/Challenges/Claim", 10, k)
	end

	local CrabCages = type(v2275.CrabCages) == "table" and v2275.CrabCages or {}

	for k, CrabCage in pairs(CrabCages) do
		if type(CrabCage) == "table" and CrabCage.s == 2 then
			task.spawn(t14.invoke, "RF/CrabCage/Claim", 10, k)
			n37 += 1
		end
	end

	return n37
end
t4.Radar = {
	gui = nil,
	dots = {}
}
t4.Radar.ensure = function()
	if t4.Radar.gui and t4.Radar.gui.Parent then
		return t4.Radar.gui
	end

	local ScreenGui = Instance.new("ScreenGui")

	ScreenGui.Name = "NEOXRadar"
	ScreenGui.ResetOnSpawn = false

	local Frame = Instance.new("Frame")

	Frame.Name = "Disc"
	Frame.AnchorPoint = Vector2.new(0, 1)
	Frame.Position = UDim2.new(0, 16, 1, -16)
	Frame.Size = UDim2.fromOffset(170, 170)
	Frame.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
	Frame.BackgroundTransparency = 0.25
	Frame.Active = true
	Frame.Draggable = true
	Frame.Parent = ScreenGui

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(1, 0)
	UICorner.Parent = Frame

	local UIStroke = Instance.new("UIStroke")

	UIStroke.Color = Color3.fromRGB(70, 74, 90)
	UIStroke.Parent = Frame

	local Frame2 = Instance.new("Frame")

	Frame2.Name = "Me"
	Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
	Frame2.Position = UDim2.fromScale(0.5, 0.5)
	Frame2.Size = UDim2.fromOffset(6, 6)
	Frame2.BackgroundColor3 = Color3.new(1, 1, 1)
	Frame2.Parent = Frame

	local UICorner2 = Instance.new("UICorner")

	UICorner2.CornerRadius = UDim.new(1, 0)
	UICorner2.Parent = Frame2

	local hui

	pcall(function()
		hui = type(gethui) == "function" and gethui() or game:GetService("CoreGui")
	end)

	if not pcall(function()
		ScreenGui.Parent = hui
	end) or not ScreenGui.Parent then
		ScreenGui.Parent = LocalPlayer:FindFirstChildOfClass("PlayerGui")
	end

	t4.Radar.gui = ScreenGui

	return ScreenGui
end

do
	t4.Radar.step = function()
		if not v52("radarOn") then
			if t4.Radar.gui then
				pcall(function()
					t4.Radar.gui:Destroy()
				end)
				t4.Radar.gui = nil
				t4.Radar.dots = {}
			end

			return
		end

		local v2288 = v82()

		if not v2288 or not workspace.CurrentCamera then
			return
		end

		local Disc = t4.Radar.ensure().Disc
		local v2290 = math.max(v68(t3.radarRange, 500), 50)
		local LookVector = workspace.CurrentCamera.CFrame.LookVector
		local v2292 = math.atan2(-LookVector.X, -LookVector.Z)
		local t204 = {}

		for _, player in ipairs(Players:GetPlayers()) do
			local HumanoidRootPart = player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart")

			if HumanoidRootPart then
				table.insert(t204, {
					HumanoidRootPart.Position,
					Color3.fromRGB(110, 190, 255)
				})
			end
		end

		local fixed

		if not t4.Radar.fixed then
			t4.Radar.fixedAt = os.clock()
			fixed = {}

			for _, v in ipairs(t122.list()) do
				table.insert(fixed, {
					v.inst,
					Color3.fromRGB(110, 255, 160)
				})
			end

			for _, v in ipairs(t58.list()) do
				table.insert(fixed, {
					v,
					Color3.fromRGB(255, 215, 90)
				})
			end

			for _, v in ipairs(t23.pools()) do
				if t4.World.isEventPool(v.Name) then
					table.insert(fixed, {
						v,
						Color3.fromRGB(255, 140, 70)
					})
				end
			end

			t4.Radar.fixed = fixed
		elseif os.clock() - (t4.Radar.fixedAt or 0) > 2 then
			t4.Radar.fixedAt = os.clock()
			fixed = {}

			for _, v in ipairs(t122.list()) do
				table.insert(fixed, {
					v.inst,
					Color3.fromRGB(110, 255, 160)
				})
			end

			for _, v in ipairs(t58.list()) do
				table.insert(fixed, {
					v,
					Color3.fromRGB(255, 215, 90)
				})
			end

			for _, v in ipairs(t23.pools()) do
				if t4.World.isEventPool(v.Name) then
					table.insert(fixed, {
						v,
						Color3.fromRGB(255, 140, 70)
					})
				end
			end

			t4.Radar.fixed = fixed
		end

		for _, v in ipairs(t4.Radar.fixed) do
			local Parent = v[1].Parent and t21.posOf(v[1])

			if Parent then
				table.insert(t204, {
					Parent,
					v[2]
				})
			end
		end

		local n38 = 0

		for _, v in ipairs(t204) do
			local v2316 = v[1] - v2288.Position
			local vector2 = Vector2.new(v2316.X, v2316.Z)

			if vector2.Magnitude <= v2290 then
				local v2318 = math.cos(v2292)
				local v2319 = math.sin(v2292)
				local v2320 = vector2.X * v2318 - vector2.Y * v2319
				local v2321 = vector2.X * v2319 + vector2.Y * v2318

				n38 += 1

				local Frame = t4.Radar.dots[n38]

				if not Frame then
					Frame = Instance.new("Frame")
					Frame.AnchorPoint = Vector2.new(0.5, 0.5)
					Frame.Size = UDim2.fromOffset(6, 6)
					Frame.BorderSizePixel = 0

					local UICorner = Instance.new("UICorner")

					UICorner.CornerRadius = UDim.new(1, 0)
					UICorner.Parent = Frame
					Frame.Parent = Disc
					t4.Radar.dots[n38] = Frame
				end

				Frame.Visible = true
				Frame.BackgroundColor3 = v[2]
				Frame.Position = UDim2.fromScale(0.5 + v2320 / v2290 * 0.48, 0.5 + v2321 / v2290 * 0.48)
			end
		end

		for i = n38 + 1, #t4.Radar.dots do
			t4.Radar.dots[i].Visible = false
		end
	end
end

t4.Presets = {}
t4.Presets.LIST = {
	["Money Farm"] = {
		method = "Blatant",
		on = {
			"StartFishing",
			"AutoSell",
			"FavMutated",
			"FavShiny",
			"AutoFav",
			"AntiAfk"
		}
	},
	["AFK All Night"] = {
		method = "Perfect",
		on = {
			"StartFishing",
			"AutoSell",
			"FavMutated",
			"FavShiny",
			"AutoFav",
			"AntiAfk",
			"AutoReconnect",
			"AfkRecovery",
			"StaffPause",
			"LowMem"
		},
		smooth = true
	},
	["Bestiary Hunter"] = {
		method = "Perfect",
		on = {
			"StartFishing",
			"AutoBestiary",
			"AutoSell",
			"AntiAfk"
		}
	},
	["Event Grinder"] = {
		method = "Blatant",
		on = {
			"StartFishing",
			"EventPools",
			"AnyEvent",
			"AutoMeteor",
			"AutoPresents",
			"AutoStory",
			"AutoSell",
			"AntiAfk"
		}
	},
	Collector = {
		on = {
			"AutoItems",
			"AutoChests",
			"AutoSpawns",
			"AutoFreeItems",
			"AutoGifts",
			"AutoCrab",
			"AutoMaps",
			"AutoQuestItems",
			"AutoHusky"
		}
	},
	["Free Rewards"] = {
		on = {
			"AutoDaily",
			"AutoJournal",
			"AutoMastery",
			"AutoTotemClaim",
			"AutoDevGift",
			"AutoChallenges",
			"AutoAquarium",
			"AutoStocking",
			"AutoCodes"
		}
	}
}
t4.Presets.LIST["Ultimate AFK"] = {
	premium = true,
	method = "Perfect",
	on = {
		"StartFishing",
		"AutoSell",
		"FavMutated",
		"FavShiny",
		"AutoFav",
		"AntiAfk",
		"AutoReconnect",
		"AfkRecovery",
		"StaffPause",
		"DoctorOn",
		"ResumeOn",
		"NightOn",
		"GuardOn",
		"BoostAlerts",
		"LuckStack",
		"EventPools",
		"AnyEvent",
		"AutoMeteor",
		"AutoSmooth",
		"LowMem"
	},
	smooth = true
}
t4.Presets.NAMES = {
	"Ultimate AFK",
	"Money Farm",
	"AFK All Night",
	"Bestiary Hunter",
	"Event Grinder",
	"Collector",
	"Free Rewards"
}
t4.Presets.INFO = {
	["Ultimate AFK"] = "Premium. Everything for days of AFK: perfect fishing, auto sell, guards big catches, stacks luck in boosts, fishes events, fixes and resumes itself, reconnects and stays light.",
	["Money Farm"] = "Blatant fishing, auto sell, keeps your best fish and anti AFK.",
	["AFK All Night"] = "Perfect fishing, auto sell, reconnects if kicked, pauses when staff join and makes the game light.",
	["Bestiary Hunter"] = "Goes island to island catching fish you haven't caught yet.",
	["Event Grinder"] = "Fishes at sea event pools, grabs meteors and does Fischmas presents and story steps.",
	Collector = "Picks up chests, items, map spawns, free rods, gifts, crab cages, treasure maps and Husky drops.",
	["Free Rewards"] = "Claims every free reward and code the game has."
}

do
	t4.Presets.apply = function(p266)
		local v2325 = t4.Presets.LIST[p266]

		if not v2325 then
			return false
		end

		if v2325.premium and not t5.prem then
			t5.premiumNote(p266)

			return false
		end

		if type(t5.buildAll) == "function" then
			t5.buildAll()
		end

		if v2325.method then
			t3.method = v2325.method
			pcall(function()
				local Method = t5.els.Method

				if Method then
					if type(Method.Select) == "function" then
						Method:Select(v2325.method)
					elseif type(Method.Set) == "function" then
						Method:Set(v2325.method)
					end
				end
			end)
		end

		for _, v in ipairs(v2325.on) do
			local v2329 = t5.els[v]

			if v2329 and type(v2329.Set) == "function" then
				pcall(function()
					if not v2329.Value then
						v2329:Set(true)
					end
				end)
			else
				t3[v:sub(1, 1):lower() .. v:sub(2)] = true
			end
		end

		if v2325.smooth then
			t4.Smooth.apply()
		end

		return true
	end
end

t4.Panic = {}

do
	t4.Panic.go = function()
		if type(t5.stopAll) == "function" then
			pcall(t5.stopAll)
		end

		for _, v in ipairs({
			"fly",
			"noclip",
			"wsOn",
			"jpOn",
			"infJump",
			"boatFly",
			"boatSpeed",
			"clickTp",
			"radarOn",
			"hudOn"
		}) do
			t3[v] = false
		end

		for _, v in ipairs({
			"Fly",
			"Noclip",
			"WsOn",
			"JpOn",
			"InfJump",
			"BoatFly",
			"BoatSpeed",
			"ClickTp",
			"RadarOn",
			"HudOn"
		}) do
			pcall(function()
				if t5.els[v] and t5.els[v].Value then
					t5.els[v]:Set(false)
				end
			end)
		end

		pcall(function()
			v84():UnequipTools()
		end)

		if v52("panicLeave") then
			LocalPlayer:Kick("NEOX HUB: panic button")
		end
	end
end

t4.Doctor = {
	note = "Off",
	level = 0,
	since = nil
}

do
	t4.Doctor.step = function()
		local Doctor = t4.Doctor

		if not v52("doctorOn") or not v323("autoFish") then
			Doctor.note = v52("doctorOn") and "Waiting for fishing to be on" or "Off"
			Doctor.since = nil
			Doctor.level = 0

			return
		end

		local v2335 = math.max(t2.lastCatchAt or 0, Doctor.since or 0)

		if v2335 == 0 then
			Doctor.since = os.clock()

			return
		end

		local v2336 = math.max(v68(t3.doctorMins, 5), 1) * 60
		local v2337 = os.clock() - v2335

		if v2337 < v2336 then
			Doctor.note = "All good, last catch " .. math.floor(v2337) .. "s ago"

			if t2.lastCatchAt then
				if (Doctor.fixedAt or 0) < t2.lastCatchAt then
					Doctor.level = 0
				end
			end

			return
		end

		Doctor.level += 1
		Doctor.since = os.clock()
		Doctor.fixedAt = os.clock()

		if Doctor.level == 1 then
			Doctor.note = "No catch for a while, resetting the rod"
			t14.fire("RE/FishingRod/Reset")
			pcall(function()
				v84():UnequipTools()
			end)
			task.wait(1)
			t20.equip()
		elseif Doctor.level == 2 then
			Doctor.note = "Still stuck, going back to the fishing spot"
			t14.fire("RE/FishingRod/Reset")

			if t22.pos then
				t22.back()
			else
				t14.fire("RE/ReturnToLastIsland")
			end

			t2.tried.cast = nil
		elseif v52("doctorRejoin") then
			Doctor.note = "Still stuck, rejoining the server"
			task.spawn(t32.send, "Farm Doctor", "The farm was stuck, rejoining.", 16096779, true)
			task.wait(1)
			t33.rejoin()
		else
			Doctor.note = "Still stuck, resetting again"
			t14.fire("RE/FishingRod/Reset")
			Doctor.level = 0
		end

		t8.add("Farm Doctor: " .. Doctor.note, "doctor" .. os.time())
	end
end

t4.Chance = {
	list = {},
	last = {},
	note = "Off"
}

do
	t4.Chance.fits = function(p267)
		local v2338 = tostring(t76.val("cycle") or "")
		local v2339 = tostring(t76.val("season") or "")
		local t205 = {}

		for _, v in ipairs(t76.activeWeathers()) do
			t205[v] = true
		end

		local v2343 = false

		if p267.FavouriteTime and p267.FavouriteTime ~= "" then
			if tostring(p267.FavouriteTime) ~= v2338 then
				return false
			end

			v2343 = true
		end

		local Weather = type(p267.Weather) == "table" and p267.Weather or type(p267.Weathers) == "table" and p267.Weathers or nil

		if Weather and #Weather > 0 then
			local v2345 = false

			for _, v in ipairs(Weather) do
				if t205[v] then
					v2345 = true
				end
			end

			if not v2345 then
				return false
			end

			v2343 = true
		end

		if type(p267.Seasons) == "table" and #p267.Seasons > 0 then
			local v2348 = false

			for _, season in ipairs(p267.Seasons) do
				if season == v2339 then
					v2348 = true
				end
			end

			if not v2348 then
				return false
			end

			v2343 = true
		end

		return v2343
	end
end

t4.Chance.scan = function()
	local v2351 = t35.caught()
	local v2352 = t23.zones()
	local t206 = {}
	local v2354 = t17.lib() or {}

	for k, v in pairs(v2354) do
		if not (type(k) ~= "string" or type(v) ~= "table" or v.NonFish or v.IsCrate or v.IsLimitedBestiary or v2351[k] or not t4.Chance.fits(v)) then
			local v2357 = t4.FishHunt.where(k)
			local v2358 = false

			for _, v2 in ipairs(v2357) do
				if v2352[v2] or t23.pool(v2) then
					v2358 = true
				end
			end

			if v2358 then
				table.insert(t206, {
					name = k,
					rarity = tostring(v.Rarity or "?"),
					rank = t17.rank(v.Rarity) or 0
				})
			end
		end
	end

	table.sort(t206, function(p268, p269)
		return p268.rank > p269.rank
	end)

	return t206
end

do
	t4.Chance.step = function()
		local Chance = t4.Chance

		if not v52("chanceAlerts") then
			if os.clock() - (Chance.textAt or 0) > 40 then
				return
			end
		end

		Chance.list = Chance.scan()

		local t207 = {}
		local last = {}

		for _, v in ipairs(Chance.list) do
			last[v.name] = true

			if not Chance.last[v.name] then
				table.insert(t207, v.name .. " (" .. v.rarity .. ")")
			end
		end

		Chance.last = last

		if v52("chanceAlerts") and #t207 > 0 and #t207 <= 12 then
			v64("Rare Fish Chance", "Right now is a good time to catch: " .. table.concat(t207, ", "), "Success")

			if v52("hookSea") then
				task.spawn(t32.send, "Rare Fish Chance", "Good time to catch: " .. table.concat(t207, ", "), 2278750, false)
			end
		end
	end
end

do
	t4.Chance.text = function()
		local Chance = t4.Chance

		if os.clock() - (Chance.textAt or 0) > 40 then
			Chance.textAt = os.clock()
			task.spawn(t4.Chance.step)
		end

		Chance.textAt = os.clock()

		if #Chance.list == 0 then
			return "No missing fish have special conditions right now. Check back when the time, weather or season changes."
		end

		local t208 = {}

		for i, v in ipairs(Chance.list) do
			if i > 12 then
				table.insert(t208, "...and " .. #Chance.list - 12 .. " more")

				break
			end

			table.insert(t208, v.name .. " (" .. v.rarity .. ")")
		end

		return table.concat(t208, "\n")
	end
end

t4.Goals = {
	hits = 0,
	note = "No goals hit yet"
}
t4.Goals.mutations = function()
	local shared = ReplicatedStorage:FindFirstChild("shared")
	local modules = shared and shared:FindFirstChild("modules")
	local fishing = modules and modules:FindFirstChild("fishing")
	local v2373 = t14.require(fishing and fishing:FindFirstChild("mutations"), "mod:mutations")
	local Mutations = type(v2373) == "table" and (type(v2373.Mutations) == "table" and v2373.Mutations or v2373) or {}
	local t209 = {}

	for k, Mutation in pairs(Mutations) do
		if type(k) == "string" and type(Mutation) == "table" then
			table.insert(t209, k)
		end
	end

	return v100(t209)
end
t4.Goals.check = function(p270, p271)
	local s2
	local v2379 = tostring(p270.name)
	local v2380 = v2379:lower()
	local goalNames = t3.goalNames or ""

	for match in tostring(goalNames):gmatch("[^,]+") do
		local v2383 = match:gsub("^%s+", ""):gsub("%s+$", ""):lower()

		if v2383 ~= "" and v2380:find(v2383, 1, true) then
			s2 = "a fish on your list"
		end
	end

	local v2384 = t49.mutation(p270)
	local goalMuts = type(t3.goalMuts) == "table" and t3.goalMuts or {}

	if v2384 and goalMuts[tostring(v2384)] then
		s2 = tostring(v2384) .. " mutation"
	end

	if (type(t3.goalRarities) == "table" and t3.goalRarities or {})[p271] then
		s2 = p271 .. " rarity"
	end

	if v52("goalShiny") and type(p270.sub) == "table" and (p270.sub.Shiny or p270.sub.Sparkling) then
		s2 = "shiny or sparkling"
	end

	if not s2 then
		return
	end

	local Goals = t4.Goals

	Goals.hits += 1
	t4.Goals.note = "Got " .. t49.label(p270) .. " (" .. s2 .. ") at " .. os.date("%H:%M")
	v64("Catch Goal!", t4.Goals.note, "Success")
	task.spawn(t32.send, "Catch Goal Reached", "**" .. t49.label(p270) .. "**\n" .. p271 .. " | matched " .. s2, 16436245, true)

	if v52("goalStop") then
		t3.autoFish = false
		t3.autoShake = false
		t3.autoReel = false

		for _, v in ipairs({
			"StartFishing",
			"AutoFish",
			"AutoShake",
			"AutoReel"
		}) do
			pcall(function()
				if t5.els[v] and t5.els[v].Value then
					t5.els[v]:Set(false)
				end
			end)
		end
	end
end
t4.AfkScreen = {
	gui = nil
}
t4.AfkScreen.step = function()
	local AfkScreen = t4.AfkScreen

	if not v52("afkScreen") then
		if AfkScreen.gui then
			pcall(function()
				AfkScreen.gui:Destroy()
			end)
			AfkScreen.gui = nil
			pcall(function()
				RunService:Set3dRenderingEnabled(true)
			end)
		end

		return
	end

	if not AfkScreen.gui or not AfkScreen.gui.Parent then
		local ScreenGui = Instance.new("ScreenGui")

		ScreenGui.Name = "NEOXAfk"
		ScreenGui.IgnoreGuiInset = true
		ScreenGui.ResetOnSpawn = false
		ScreenGui.DisplayOrder = 5

		local Frame = Instance.new("Frame")

		Frame.Name = "Bg"
		Frame.Size = UDim2.fromScale(1, 1)
		Frame.BackgroundColor3 = Color3.fromRGB(10, 11, 15)
		Frame.Parent = ScreenGui

		local TextLabel = Instance.new("TextLabel")

		TextLabel.BackgroundTransparency = 1
		TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		TextLabel.Position = UDim2.fromScale(0.5, 0.32)
		TextLabel.Size = UDim2.fromOffset(600, 40)
		TextLabel.Font = Enum.Font.GothamBold
		TextLabel.TextSize = 28
		TextLabel.TextColor3 = Color3.fromRGB(160, 140, 255)
		TextLabel.Text = "NEOX HUB  |  AFK Mode"
		TextLabel.Parent = Frame

		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.Name = "Body"
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.AnchorPoint = Vector2.new(0.5, 0)
		TextLabel2.Position = UDim2.fromScale(0.5, 0.38)
		TextLabel2.Size = UDim2.fromOffset(600, 300)
		TextLabel2.Font = Enum.Font.Gotham
		TextLabel2.TextSize = 18
		TextLabel2.LineHeight = 1.3
		TextLabel2.TextYAlignment = Enum.TextYAlignment.Top
		TextLabel2.TextColor3 = Color3.fromRGB(225, 228, 238)
		TextLabel2.Parent = Frame

		local TextLabel3 = Instance.new("TextLabel")

		TextLabel3.BackgroundTransparency = 1
		TextLabel3.AnchorPoint = Vector2.new(0.5, 1)
		TextLabel3.Position = UDim2.new(0.5, 0, 1, -30)
		TextLabel3.Size = UDim2.fromOffset(600, 20)
		TextLabel3.Font = Enum.Font.Gotham
		TextLabel3.TextSize = 13
		TextLabel3.TextColor3 = Color3.fromRGB(120, 124, 140)
		TextLabel3.Text = "The game is paused on screen to save your PC. Turn AFK Screen off in the Smart tab to come back."
		TextLabel3.Parent = Frame

		local hui

		pcall(function()
			hui = type(gethui) == "function" and gethui() or game:GetService("CoreGui")
		end)

		if not pcall(function()
			ScreenGui.Parent = hui
		end) or not ScreenGui.Parent then
			ScreenGui.Parent = LocalPlayer:FindFirstChildOfClass("PlayerGui")
		end

		AfkScreen.gui = ScreenGui
		pcall(function()
			RunService:Set3dRenderingEnabled(false)
		end)
	end

	local v2396 = t2.coinsStart and t15.coins() - t2.coinsStart or 0
	local Body = AfkScreen.gui.Bg.Body
	local v2399 = "Time: " .. v70(os.clock() - t2.startClock)
	local v2400 = "Fishing: " .. tostring(t37.note)
	local v2401 = "Fish Caught: " .. t2.caught .. "  (" .. t128.perHour(t2.caught) .. " per hour)"
	local v2402 = "Coins: " .. v76(t15.coins()) .. "  (+" .. v76(v2396) .. ")"
	local lastCatch = t2.lastCatch or "None yet"
	local v2404 = "Farm Doctor: " .. t4.Doctor.note
	local t210 = {
		v2399,
		v2400,
		v2401,
		v2402,
		"Last Catch: " .. lastCatch,
		v2404
	}

	Body.Text = table.concat(t210, "\n")
end
t4.Resume = {
	file = "NEOX HUB/Fisch_Resume.json",
	booted = false
}
t4.Resume.save = function()
	if not v52("resumeOn") or not t22.pos then
		return
	end

	local Position = t22.pos.Position

	pcall(function()
		if type(writefile) ~= "function" then
			return
		end

		if not (type(isfolder) ~= "function" or type(makefolder) ~= "function" or isfolder("NEOX HUB")) then
			makefolder("NEOX HUB")
		end

		writefile(t4.Resume.file, HttpService:JSONEncode({
			on = true,
			x = Position.X,
			y = Position.Y,
			z = Position.Z,
			method = t3.method,
			place = game.PlaceId
		}))
	end)
end

do
	t4.Resume.clear = function()
		pcall(function()
			if type(writefile) == "function" then
				writefile(t4.Resume.file, HttpService:JSONEncode({
					on = false
				}))
			end
		end)
	end
end

do
	t4.Resume.boot = function()
		if t4.Resume.booted then
			return
		end

		t4.Resume.booted = true

		local u2406

		pcall(function()
			if type(isfile) == "function" and isfile(t4.Resume.file) then
				u2406 = v88(readfile(t4.Resume.file))
			end
		end)

		if type(u2406) ~= "table" or not u2406.on or not (u2406.place == game.PlaceId and tonumber(u2406.x)) then
			return
		end

		task.wait(3)
		t5.lockSync()

		if not t5.prem then
			return
		end

		task.wait(6)
		t21.tp(Vector3.new(u2406.x, u2406.y, u2406.z), true)
		task.wait(1)
		t22.save()
		t3.useSpot = true

		if type(u2406.method) == "string" then
			t3.method = u2406.method
		end

		t3.resumeOn = true
		pcall(function()
			if t5.els.ResumeOn and not t5.els.ResumeOn.Value then
				t5.els.ResumeOn:Set(true)
			end
		end)
		t3.autoFish = true
		t3.autoShake = true
		t3.autoReel = true
		pcall(function()
			if t5.els.StartFishing and not t5.els.StartFishing.Value then
				t5.els.StartFishing:Set(true)
			end
		end)
		v64("Resume", "Picked up where you left off.", "Success")
	end
end

t4.AnglerAuto = {
	note = "Off"
}
t4.AnglerAuto.step = function()
	local AnglerAuto = t4.AnglerAuto

	if not (v52("autoAngler") or v52("anglerFish")) then
		AnglerAuto.note = "Off"

		return
	end

	if t21.busyWith or t20.reeling() or t20.shaking() or v65("angler", 8) then
		return
	end

	t84.text()

	for _, v in ipairs(t84.npcs()) do
		local fish = t84.need[v.uid] and t84.need[v.uid].fish

		if not fish then
			continue
		end

		if not t138.idOf(fish) then
			if not v52("anglerFish") or v65("anglerhunt:" .. fish, 900) or not t4.FishHunt.start(fish) then
				continue
			end

			AnglerAuto.note = "Going to catch " .. fish .. " for " .. v.name

			return
		end

		if not v52("autoAngler") or v65("anglergive:" .. tostring(v.uid), 90) then
			continue
		end

		local model = v.model or t140.find(v.name)

		t138.hold(fish)

		local v2412, v2413 = t140.say(v.name, {
			"give",
			"here",
			"deliver",
			"turn",
			"yes",
			"take"
		}, model)

		AnglerAuto.note = v2412 and "Gave " .. fish .. " to " .. v.name or "Tried to give " .. fish .. ": " .. tostring(v2413)
		t8.add(AnglerAuto.note, "angler" .. tostring(v.uid))

		return
	end

	if AnglerAuto.note == "Off" then
		AnglerAuto.note = "Checking what the anglers want"
	end
end
t4.Stable = {
	saved = nil
}
t4.Stable.STATES = {
	Enum.HumanoidStateType.Ragdoll,
	Enum.HumanoidStateType.FallingDown,
	Enum.HumanoidStateType.Physics
}

do
	t4.Stable.step = function()
		local v2414 = v84()

		if not v2414 then
			return
		end

		local v2415 = v52("noRagdoll")

		if v2415 and t4.Stable.saved == v2414 then
			return
		end

		if v2415 or t4.Stable.saved == v2414 then
			for _, state in ipairs(t4.Stable.STATES) do
				pcall(v2414.SetStateEnabled, v2414, state, not v2415)
			end

			t4.Stable.saved = v2415 and v2414 or nil
		end
	end
end

t4.OldServer = {
	note = "Off"
}
t4.OldServer.step = function()
	local v2418 = v68(t3.oldHours, 0)

	if not v52("oldHop") or v2418 <= 0 then
		t4.OldServer.note = "Off"

		return
	end

	local v2419 = v68(t76.val("uptime"), 0)

	if v2418 * 3600 < v2419 and not v65("oldhop", 120) then
		t4.OldServer.note = "Server is " .. v70(v2419) .. " old, hopping to a newer one"
		t33.go(false)
	else
		t4.OldServer.note = "Server is " .. v70(v2419) .. " old (hops after " .. v2418 .. "h)"
	end
end
t4.UseAny = {
	note = "Off"
}
t4.UseAny.names = function()
	local t211 = {}
	local t212 = {}

	for _, v in pairs(t15.inventory()) do
		if not (type(v) ~= "table" or not v.name or t211[v.name] or t17.isFish(v.name)) then
			t211[v.name] = true
			table.insert(t212, v.name)
		end
	end

	return v100(t212)
end
t4.UseAny.step = function()
	if not v52("autoUseItem") or type(t3.useItem) ~= "string" then
		t4.UseAny.note = "Off"

		return
	end

	if t21.busyWith or t20.reeling() or t20.shaking() then
		return
	end

	if v65("useany", math.max(v68(t3.useItemMins, 10), 1) * 60) then
		return
	end

	if t4.Use.item(t3.useItem) then
		t4.UseAny.note = "Used " .. t3.useItem .. " at " .. os.date("%H:%M")
	else
		t4.UseAny.note = "You don't have " .. t3.useItem
		t2.tried.useany = os.clock() + 30
	end
end
t4.nearestPool = function()
	local v2424 = v82()
	local v2425
	local v2426

	for _, v in ipairs(t23.pools()) do
		if t4.World.isEventPool(v.Name) then
			local Magnitude = v2424 and (v.Position - v2424.Position).Magnitude or 0

			if not v2426 or Magnitude < v2426 then
				v2425 = v
				v2426 = Magnitude
			end
		end
	end

	return v2425
end
t4.Night = {
	note = "Off",
	level = nil,
	savedCaught = 0,
	savedCoins = nil,
	savedAt = os.clock(),
	diaryAt = 0,
	cleanAt = os.clock()
}
t4.Night.FILE_ALL = "NEOX HUB/Fisch_AllTime.json"
t4.Night.FILE_DIARY = "NEOX HUB/Fisch_Diary.txt"
t4.Night.folder = function()
	pcall(function()
		if type(isfolder) == "function" then
			if not (type(makefolder) ~= "function" or isfolder("NEOX HUB")) then
				makefolder("NEOX HUB")
			end
		end
	end)
end
t4.Night.allTime = function()
	local u2430

	pcall(function()
		if type(isfile) == "function" and isfile(t4.Night.FILE_ALL) then
			u2430 = v88(readfile(t4.Night.FILE_ALL))
		end
	end)

	if type(u2430) ~= "table" then
		u2430 = {
			fish = 0,
			coins = 0,
			hours = 0,
			sessions = 0
		}
	end

	return u2430
end
t4.Night.saveAllTime = function()
	if type(writefile) ~= "function" then
		return
	end

	local v2431 = t4.Night.allTime()

	if not t4.Night.counted then
		t4.Night.counted = true
		v2431.sessions = v68(v2431.sessions, 0) + 1
	end

	local v2432 = t15.coins()

	t4.Night.savedCoins = t4.Night.savedCoins or v2432

	local v2433 = t2.caught - t4.Night.savedCaught
	local v2434 = math.max(v2432 - t4.Night.savedCoins, 0)
	local v2435 = (os.clock() - t4.Night.savedAt) / 3600

	v2431.fish = v68(v2431.fish, 0) + math.max(v2433, 0)
	v2431.coins = v68(v2431.coins, 0) + v2434
	v2431.hours = v68(v2431.hours, 0) + v2435

	local Night = t4.Night
	local Night2 = t4.Night
	local Night3 = t4.Night
	local caught = t2.caught
	local now = os.clock()

	Night.savedCaught = caught
	Night2.savedCoins = v2432
	Night3.savedAt = now
	t4.Night.folder()
	pcall(writefile, t4.Night.FILE_ALL, HttpService:JSONEncode(v2431))
end
t4.Night.allTimeText = function()
	local v2441 = t4.Night.allTime()
	local v2442 = v68(v2441.hours, 0)
	local v2444 = "Fish Caught: " .. v76(v68(v2441.fish, 0))
	local v2445 = "Coins Earned: " .. v76(v68(v2441.coins, 0))
	local v2446 = "Time Farmed: " .. v70(v2442 * 3600)
	local v2447 = "Sessions: " .. v68(v2441.sessions, 0)
	local average = v2442 > 0.05

	if average then
		local v2449 = v76

		average = v76(v68(v2441.fish, 0) / v2442) .. " fish and " .. v2449(v68(v2441.coins, 0) / v2442) .. " coins per hour"
	end

	average = average or "farm a bit longer to see this"

	local t213 = {
		v2444,
		v2445,
		v2446,
		v2447,
		"Average: " .. average
	}

	return table.concat(t213, "\n")
end
t4.Night.diary = function()
	if type(writefile) ~= "function" then
		return
	end

	t4.Night.folder()

	local v2450 = os.date("%Y-%m-%d %H:%M") .. "  |  Fish " .. t2.caught .. "  |  Coins " .. v76(t15.coins()) .. "  |  Level " .. t15.level() .. "  |  " .. tostring(t37.note) .. "  |  Last: " .. tostring(t2.lastCatch or "none")
	local s3 = ""

	pcall(function()
		if type(isfile) == "function" and isfile(t4.Night.FILE_DIARY) then
			s3 = readfile(t4.Night.FILE_DIARY)
		end
	end)

	local t214 = {}

	for match in tostring(s3):gmatch("[^\n]+") do
		table.insert(t214, match)
	end

	table.insert(t214, v2450)

	while #t214 > 500 do
		table.remove(t214, 1)
	end

	pcall(writefile, t4.Night.FILE_DIARY, table.concat(t214, "\n"))
end
t4.Night.clean = function()
	local active = workspace:FindFirstChild("active")
	local debrisfx = active and active:FindFirstChild("debrisfx")
	local n39 = 0
	local children = debrisfx and debrisfx:GetChildren() or {}

	for _, child in ipairs(children) do
		pcall(function()
			child:Destroy()
		end)
		n39 += 1
	end

	for k in pairs(t70.prompts) do
		if not k.Parent then
			t70.prompts[k] = nil
		end
	end

	for k, v in pairs(t2.tried) do
		if type(v) == "number" and v < os.clock() - 600 then
			t2.tried[k] = nil
		end
	end

	return n39
end
t4.Night.step = function()
	local Night = t4.Night

	if not (not v52("bagSellOn") or t21.busyWith or t20.reeling()) then
		local v2464 = t51.fishCount()

		if v68(t3.bagSellAt, 150) <= v2464 and not v65("bagsell", 60) then
			task.spawn(t51.now)
			t8.add("Backpack was full, sold your fish", "bagsell" .. os.time())
		end
	end

	local v2465 = t15.level()

	if Night.level and Night.level < v2465 and v52("hookLevel") then
		task.spawn(t32.send, "Level Up!", "You are now level " .. v2465, 2278750, false)
	end

	if v2465 > 0 then
		Night.level = v2465
	end

	if v52("allTimeOn") and not v65("alltime", 60) then
		Night.saveAllTime()
	end

	if v52("diaryOn") and not v65("diary", 600) then
		Night.diary()
	end

	if v52("memClean") then
		local v2466 = os.clock() - Night.cleanAt

		if math.max(v68(t3.memCleanMins, 30), 5) * 60 < v2466 then
			Night.cleanAt = os.clock()
			Night.clean()
		end
	end
end

do
	t4.Night.onError = function(p272)
		if v52("hookKick") and not v65("kickhook", 30) then
			local u2467 = tostring(p272 or "")

			if u2467 == "" then
				pcall(function()
					u2467 = GuiService:GetErrorMessage()
				end)
			end

			if u2467 == "" then
				u2467 = "No message"
			end

			t32.post({
				"Disconnected",
				"**Reason:** " .. u2467 .. "\n\n" .. t128.text(),
				15680580,
				true
			})
		end
	end
end

t4.Night.LIST = {
	"AntiAfk",
	"AutoReconnect",
	"DoctorOn",
	"DoctorRejoin",
	"ResumeOn",
	"StaffPause",
	"AfkRecovery",
	"HookHourly",
	"HookKick",
	"HookLevel",
	"BagSellOn",
	"MemClean",
	"DiaryOn",
	"AllTimeOn",
	"LowMem",
	"AutoDaily",
	"AutoJournal"
}
t4.Night.apply = function(p273)
	if type(t5.buildAll) == "function" then
		t5.buildAll()
	end

	if p273 then
		for _, v in ipairs(t4.Night.LIST) do
			local v2470 = t5.els[v]

			if v2470 and type(v2470.Set) == "function" then
				pcall(function()
					if not v2470.Value then
						v2470:Set(true)
					end
				end)
			else
				t3[v:sub(1, 1):lower() .. v:sub(2)] = true
			end
		end

		if not t22.pos then
			t22.save()
		end

		v1307(v68(t3.nightFps, 15))
		t136.graphics(true)
		t136.particles(true)
	else
		v1307(999)
	end
end
t4.Survive.sink = function()
	if not v52("noSink") then
		return
	end

	local v2471 = v84()
	local v2472 = v82()

	if not v2471 or not v2472 or v2471:GetState() ~= Enum.HumanoidStateType.Swimming then
		return
	end

	local raycastParams = RaycastParams.new()

	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.FilterDescendantsInstances = { v81() }
	raycastParams.IgnoreWater = false

	local hit = workspace:Raycast(v2472.Position + Vector3.new(0, 80, 0), Vector3.new(0, -160, 0), raycastParams)

	if hit and hit.Material == Enum.Material.Water and v2472.Position.Y - 4 < hit.Position.Y then
		v2472.CFrame = CFrame.new(v2472.Position.X, hit.Position.Y + 4, v2472.Position.Z) * (v2472.CFrame - v2472.CFrame.Position)
		v2472.AssemblyLinearVelocity = Vector3.zero
	end
end

do
	t4.Bag.items = function(p274)
		local v2475 = tostring(p274 or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
		local t215 = {}

		for k, v in pairs(t15.inventory()) do
			if type(v) == "table" and v.name and t17.isFish(v.name) then
				if v2475 ~= "" then
					if not tostring(v.name):lower():find(v2475, 1, true) then
						continue
					end
				end

				table.insert(t215, {
					id = k,
					it = v
				})
			end
		end

		table.sort(t215, function(p275, p276)
			return t49.weight(p275.it) > t49.weight(p276.it)
		end)

		return t215
	end
end

do
	t4.Bag.search = function(p277)
		if tostring(p277 or "") == "" then
			return "Type a fish name below"
		end

		local v2479 = t4.Bag.items(p277)

		if #v2479 == 0 then
			return "You don't have any fish like that"
		end

		local n40 = 0
		local t216 = {}

		for i, v in ipairs(v2479) do
			local v2484 = type(v.it.sub) == "table" and v68(v.it.sub.Stack, 1) or 1

			n40 += v2484

			if i <= 15 then
				local v2485 = type(v.it.sub) == "table" and v.it.sub.Favourited and " (favourite)" or ""

				table.insert(t216, t49.label(v.it) .. (v2484 > 1 and " x" .. v2484 or "") .. v2485)
			end
		end

		if #v2479 > 15 then
			table.insert(t216, "...and " .. #v2479 - 15 .. " more")
		end

		return "You have " .. n40 .. ":\n" .. table.concat(t216, "\n")
	end
end

t4.Bag.favName = function(p278, p279)
	if tostring(p278 or "") == "" then
		return 0
	end

	local n41 = 0

	for _, v in ipairs(t4.Bag.items(p278)) do
		if (type(v.it.sub) == "table" and v.it.sub.Favourited == true) ~= p279 and t14.fire("RE/Backpack/Favourite", v.id, p279) then
			n41 += 1

			if n41 % 10 == 0 then
				task.wait(0.1)
			end
		end
	end

	return n41
end
t4.Bag.list = function()
	local t217 = {}
	local t218 = {}

	for _, v in ipairs(t4.Bag.items("")) do
		local v2493 = t49.label(v.it)

		if not t217[v2493] then
			t217[v2493] = 0
			table.insert(t218, v2493)
		end

		t217[v2493] += type(v.it.sub) == "table" and v68(v.it.sub.Stack, 1) or 1
	end

	local t219 = {}

	for _, v in ipairs(t218) do
		table.insert(t219, v .. (t217[v] > 1 and " x" .. t217[v] or ""))
	end

	return table.concat(t219, "\n")
end
t4.Bag.ding = function()
	pcall(function()
		local v2497
		local resources = ReplicatedStorage:FindFirstChild("resources")
		local Sound

		if resources then
			local sfx = resources:FindFirstChild("sounds") and resources.sounds:FindFirstChild("sfx")

			if sfx then
				local v2501, v2502, v2503 = ipairs({
					"success",
					"levelup",
					"unlock",
					"popclick",
					"bigsplash"
				})
				local v2504 = geniter(v2501, v2502, v2503)
				local exitTo
				local exitTo3
				local exitTo2, v2508

				repeat
					local v2509 = table.pack(v2504())

					if not v2509[1] then
						exitTo3 = 1

						break
					end

					local v2510 = v2509[3]

					exitTo2 = nil

					while true do
						v2508 = sfx:FindFirstChild(v2510, true)

						if not v2508 then
							exitTo2 = 1

							break
						end

						if v2508:IsA("Sound") then
							exitTo2 = 2

							break
						else
							local v2511 = table.pack(v2504())

							if v2511[1] then
								v2510 = v2511[3]

								continue
							end
						end

						break
					end
				until exitTo2 ~= 1

				if exitTo3 == 1 then
					exitTo = 1
				elseif exitTo2 == 2 then
					exitTo = 2
				end

				if exitTo == 1 then
					Sound = Instance.new("Sound")
				else
					if exitTo == 2 then
						v2497 = v2508
					end

					local ok = not v2497

					if not ok then
						Sound = v2497:Clone()
						ok = not Sound
					end

					if ok then
						Sound = Instance.new("Sound")
					end
				end
			else
				Sound = Instance.new("Sound")
			end
		else
			Sound = Instance.new("Sound")
		end

		if not v2497 then
			Sound.SoundId = "rbxasset://sounds/electronicpingshort.wav"
		end

		Sound.Volume = 1
		Sound.Parent = workspace.CurrentCamera
		Sound:Play()
		task.delay(4, function()
			Sound:Destroy()
		end)
	end)
end
t4.Guide2 = {}
t4.Guide2.modules = function()
	local shared = ReplicatedStorage:FindFirstChild("shared")

	return shared and shared:FindFirstChild("modules")
end
t4.Guide2.lib = function(p280, p281)
	local v2514 = t4.Guide2.modules()

	for match in p280:gmatch("[^%.]+") do
		v2514 = v2514 and v2514:FindFirstChild(match)
	end

	return t14.require(v2514, p281)
end

do
	t4.Guide2.n = function(p282)
		return t4.Guide.n(p282)
	end
end

t4.Guide2.baits = function()
	local bait = t14.lib("bait")

	bait = bait or {}

	local t220 = {}

	for k, v in pairs(bait) do
		if type(k) == "string" and type(v) == "table" then
			table.insert(t220, k)
		end
	end

	return v100(t220)
end

do
	t4.Guide2.baitLine = function(p283)
		local v2520 = (t14.lib("bait") or {})[p283]

		if type(v2520) ~= "table" then
			return p283 .. ": unknown bait"
		end

		local v2521 = v96(t15.ownedBaits())[p283] and "Yes" or "No"
		local t221 = { p283 .. " (" .. tostring(v2520.Rarity or "?") .. ", Owned: " .. v2521 .. ")" }

		table.insert(t221, "Luck " .. t4.Guide2.n(v2520.Luck or 0) .. "% | Lure " .. t4.Guide2.n(v2520.Lure or 0) .. "% | Resilience " .. t4.Guide2.n(v2520.Resilience or 0) .. "%")

		local t222 = {}

		if tonumber(v2520.PreferredLuck) then
			table.insert(t222, "Bonus luck on its favourite fish " .. t4.Guide2.n(v2520.PreferredLuck) .. "%")
		end

		if tonumber(v2520.WeightBoost) then
			table.insert(t222, "Bigger fish " .. t4.Guide2.n(v2520.WeightBoost) .. "%")
		end

		if type(v2520.FixedChanceFish) == "table" then
			for k, v in pairs(v2520.FixedChanceFish) do
				table.insert(t222, v .. "% chance of " .. tostring(k))
			end
		end

		if #t222 > 0 then
			table.insert(t221, table.concat(t222, " | "))
		end

		return table.concat(t221, "\n")
	end
end

do
	t4.Guide2.compareBaits = function()
		local baitA = t3.baitA
		local baitB = t3.baitB
		local t223 = {}

		if type(baitA) == "string" then
			table.insert(t223, t4.Guide2.baitLine(baitA))
		end

		if type(baitB) == "string" then
			table.insert(t223, t4.Guide2.baitLine(baitB))
		end

		if #t223 == 0 then
			return "Pick two baits to compare"
		end

		local bait = t14.lib("bait") or {}

		if type(baitA) == "string" and type(baitB) == "string" and type(bait[baitA]) == "table" and type(bait[baitB]) == "table" then
			local v2530 = v68(bait[baitA].Luck, 0)
			local v2531 = v68(bait[baitB].Luck, 0)
			local insert = table.insert
			local v2533 = t223
			local result = v2530 == v2531 and "Same luck"

			if not result then
				result = (v2530 > v2531 and baitA or baitB) .. " has more luck"
			end

			insert(v2533, "Result: " .. result)
		end

		return table.concat(t223, "\n\n")
	end
end

t4.Guide2.fill = function(p284, p285)
	local v2535 = tostring(p284 or ""):gsub("<%$([%w%._]+)%$>", function(p286)
		local v2536 = p285

		for match in p286:gmatch("[^%.]+") do
			if type(v2536) ~= "table" then
				return "?"
			end

			v2536 = v2536[tonumber(match) or match]
		end

		return tostring(v2536)
	end)

	return (v2535:gsub("<[^>]+>", ""))
end
t4.Guide2.enchantText = function()
	local guideEnchant = t3.guideEnchant

	if type(guideEnchant) ~= "string" then
		return "Pick an enchant to see what it does"
	end

	local v2539 = t141.enchantLib()
	local v2540 = (type(v2539) == "table" and (type(v2539.Enchants) == "table" and v2539.Enchants or v2539) or {})[guideEnchant]

	if type(v2540) ~= "table" then
		return "Unknown enchant"
	end

	local t224 = { tostring(v2540.Display or guideEnchant) .. (v2540.Secondary and " (Second Slot Enchant)" or "") }

	table.insert(t224, t4.Guide2.fill(v2540.Description, v2540))

	if v2540.RelicGroup then
		table.insert(t224, "Comes from: " .. tostring(v2540.RelicGroup) .. " Relic")
	end

	return table.concat(t224, "\n")
end

do
	t4.Guide2.mutationList = function()
		local mutations = t4.Guide2.lib("fishing.mutations", "mod:mutations")
		local Mutations = type(mutations) == "table" and (type(mutations.Mutations) == "table" and mutations.Mutations or mutations) or {}
		local t225 = {}

		for k, Mutation in pairs(Mutations) do
			if type(k) == "string" and type(Mutation) == "table" and Mutation.Obtainable ~= false then
				table.insert(t225, {
					name = k,
					mult = v68(Mutation.PriceMultiply, 1),
					v = Mutation
				})
			end
		end

		table.sort(t225, function(p287, p288)
			return p287.mult > p288.mult
		end)

		return t225
	end
end

t4.Guide2.mutationText = function()
	local v2547 = t4.Guide2.mutationList()

	if #v2547 == 0 then
		return "Mutation list isn't loaded yet"
	end

	local t226 = { "Price boost each mutation gives (best first):" }

	for i, v in ipairs(v2547) do
		if i > 25 then
			table.insert(t226, "...and " .. #v2547 - 25 .. " more")

			break
		end

		local t227 = {}

		if v.v.ObtainableRods then
			table.insert(t227, "rods")
		end

		if v.v.ObtainableCages then
			table.insert(t227, "crab cages")
		end

		if v.v.ObtainableSpears then
			table.insert(t227, "spears")
		end

		table.insert(t226, v.name .. ": x" .. t4.Guide2.n(v.mult) .. (v.v.Limited and " (limited)" or "") .. (#t227 > 0 and " from " .. table.concat(t227, ", ") or ""))
	end

	return table.concat(t226, "\n")
end

do
	t4.Guide2.weathers = function()
		local weathers = t14.lib("weathers") or {}
		local t228 = {}

		for k, weather in pairs(weathers) do
			if type(k) == "string" and type(weather) == "table" then
				table.insert(t228, k)
			end
		end

		return v100(t228)
	end
end

do
	t4.Guide2.weatherText = function()
		local guideWeather = t3.guideWeather

		if type(guideWeather) ~= "string" then
			return "Pick a weather to learn about it"
		end

		local v2557 = (t14.lib("weathers") or {})[guideWeather]

		if type(v2557) ~= "table" then
			return "Unknown weather"
		end

		local v2559 = tostring(v2557.DisplayName or guideWeather)
		local v2560 = "How Often: " .. (v68(v2557.Chance, 0) > 0 and t4.Guide2.n(v2557.Chance) .. " chance weight" or "only from totems or events")
		local timeOfDay = tostring(v2557.TimeOfDay) == "Both" and "day and night"

		if not timeOfDay then
			timeOfDay = tostring(v2557.TimeOfDay or "?")
		end

		local t229 = {
			v2559,
			v2560,
			"Time Of Day: " .. timeOfDay
		}
		local t230 = {}
		local v2563 = t17.lib() or {}

		for k, v in pairs(v2563) do
			local Weather = type(v) == "table" and (type(v.Weather) == "table" and v.Weather or type(v.Weathers) == "table" and v.Weathers)

			Weather = Weather or nil

			if Weather then
				for _, v2 in ipairs(Weather) do
					if v2 == guideWeather then
						table.insert(t230, k)

						break
					end
				end
			end
		end

		table.sort(t230)
		table.insert(t229, "Fish That Need It: " .. (#t230 > 0 and table.concat(t230, ", ") or "none"))

		local v2569 = false

		for _, v in ipairs(t76.activeWeathers()) do
			if v == guideWeather then
				v2569 = true
			end
		end

		table.insert(t229, v2569 and "It's happening right now!" or "Not happening right now")

		return table.concat(t229, "\n")
	end
end

t4.Guide2.totems = function()
	local totemcrafting = t14.lib("totemcrafting") or {}
	local t231 = {}

	for k, v in pairs(totemcrafting) do
		if type(k) == "string" and type(v) == "table" then
			table.insert(t231, k)
		end
	end

	return v100(t231)
end
t4.Guide2.totemText = function()
	local guideTotem = t3.guideTotem

	if type(guideTotem) ~= "string" then
		return "Pick a totem to see its recipe"
	end

	local v2577 = (t14.lib("totemcrafting") or {})[guideTotem]

	if type(v2577) ~= "table" then
		return "Unknown totem"
	end

	local v2579 = guideTotem
	local v2580 = v70(v68(v2577.TimeToCraft, 0))
	local v2581 = v2577.ChanceForDouble and " | " .. v2577.ChanceForDouble .. "% chance to get 2" or ""
	local t232 = {
		v2579,
		"Craft Time: " .. v2580 .. v2581
	}
	local v2582 = true
	local Recipe = type(v2577.Recipe) == "table" and v2577.Recipe or {}

	for _, v in ipairs(Recipe) do
		if type(v) == "table" and v.Component then
			local v2586 = v68(v.Amount, 1)
			local v2587 = t138.count(v.Component)

			if v2587 < v2586 then
				v2582 = false
			end

			local s4 = ""

			if type(v.RequiredSubvalues) == "table" then
				local t233 = {}

				for k, requiredSubvalue in pairs(v.RequiredSubvalues) do
					table.insert(t233, tostring(k) .. " " .. tostring(requiredSubvalue))
				end

				s4 = " (" .. table.concat(t233, ", ") .. ")"
			end

			table.insert(t232, "  " .. v2586 .. "x " .. tostring(v.Component) .. s4 .. "  [you have " .. v2587 .. "]")
		end
	end

	table.insert(t232, v2582 and "You have everything to craft it!" or "You're missing some items")

	return table.concat(t232, "\n")
end

do
	t4.Guide2.islands = function()
		local locations = t4.Guide2.lib("library.locations", "lib:locations") or {}
		local t234 = {}

		for k, location in pairs(locations) do
			if type(k) == "string" and type(location) == "table" and k ~= "All" and k ~= "Limited" then
				table.insert(t234, k)
			end
		end

		return v100(t234)
	end
end

do
	t4.Guide2.islandText = function()
		local guideIsland = t3.guideIsland

		if type(guideIsland) ~= "string" then
			return "Pick an island to learn about it"
		end

		local v2597 = (t4.Guide2.lib("library.locations", "lib:locations") or {})[guideIsland]

		if type(v2597) ~= "table" then
			return "Unknown island"
		end

		local v2598 = t35.caught()
		local n42 = 0
		local n43 = 0
		local v2601 = t17.lib() or {}

		for k, v in pairs(v2601) do
			if type(v) == "table" and v.From == guideIsland and not v.NonFish and not v.IsCrate then
				n42 += 1

				if v2598[k] then
					n43 += 1
				end
			end
		end

		local t235 = {}
		local Name = v2597.Name or guideIsland

		do
			local values = table.pack(tostring(Name))

			table.move(values, 1, values.n, 1, t235)
		end

		if v2597.Hint then
			table.insert(t235, tostring(v2597.Hint))
		end

		if type(v2597.Rewards) == "table" then
			table.insert(t235, "Discover Reward: " .. v76(v68(v2597.Rewards.Coins, 0)) .. " coins and " .. v76(v68(v2597.Rewards.Xp, 0)) .. " XP")
		end

		if type(v2597.Worlds) == "table" then
			table.insert(t235, "Sea: " .. table.concat(v2597.Worlds, ", "))
		end

		table.insert(t235, "Bestiary Here: " .. n43 .. "/" .. n42 .. " fish caught")

		return table.concat(t235, "\n")
	end
end

t4.Guide2.levelText = function()
	local level = t4.Guide2.lib("character.level", "mod:level")
	local LevelRewards = type(level) == "table" and type(level.LevelRewards) == "table" and level.LevelRewards or {}
	local v2609 = t15.stats()
	local realLevel = v2609 and v2609:FindFirstChild("realLevel")
	local level2 = realLevel and v68(realLevel.Value, t15.level()) or t15.level()
	local v2612 = v68(t15.stat("xp"), 0)
	local v2613 = level2 * (level2 <= 1000 and 190 or 2 ^ (math.floor((level2 - 1001) / 500) + 1) * 190)
	local t236 = {
		"Level: " .. level2,
		"XP: " .. v76(v2612) .. " / " .. v76(v2613) .. " (" .. math.floor(math.clamp(v2612 / math.max(v2613, 1), 0, 1) * 100) .. "%)"
	}
	local t237 = {}

	for k in pairs(LevelRewards) do
		if type(k) == "number" and level2 < k then
			table.insert(t237, k)
		end
	end

	table.sort(t237)
	table.insert(t236, "Coming Up:")

	for i, v in ipairs(t237) do
		if i > 6 then
			break
		end

		local v2620 = LevelRewards[v]

		table.insert(t236, "  Level " .. v .. ": " .. tostring(type(v2620) == "table" and (v2620.Text or v2620.Title and "Title: " .. v2620.Title) or "a reward"))
	end

	if #t237 == 0 then
		table.insert(t236, "  Nothing left, you got every level reward!")
	end

	return table.concat(t236, "\n")
end
t4.Pilot = {
	note = "Off",
	at = 0,
	current = nil
}
t4.Pilot.pick = function()
	local t238 = {}
	local n44 = 0

	if t3.pilotGoal == "XP" then
		local v2623 = t4.Money.xpRank()[1]
		local zone = v2623 and v2623.zone or nil

		return zone, "fish XP"
	end

	local spots = t2.spots or {}

	for k, spot in pairs(spots) do
		if spot.n >= 15 then
			n44 += 1

			local v2628 = math.max(((spot.last or os.clock()) - spot.first) / 60, 1)

			table.insert(t238, {
				zone = k,
				score = spot.value / math.max(spot.n, 1) * (spot.n / v2628)
			})
		end
	end

	if n44 >= 2 then
		table.sort(t238, function(p289, p290)
			return p289.score > p290.score
		end)

		return t238[1].zone, "your own catches"
	end

	if t3.pilotGoal ~= "XP" then
		local v2629 = t4.Money.rank()[1]
		local zone = v2629 and v2629.zone or nil

		return zone, "fish prices"
	end

	local v2631 = t4.Money.xpRank()[1]
	local zone = v2631 and v2631.zone or nil

	return zone, "fish XP"
end
t4.Pilot.step = function()
	local Pilot = t4.Pilot

	if not v52("moneyPilot") then
		Pilot.note = "Off"

		return
	end

	if t21.busyWith or t20.reeling() or t20.shaking() then
		return
	end

	if not v323("autoFish") then
		t3.autoFish = true
		t3.autoShake = true
		t3.autoReel = true
		pcall(function()
			if t5.els.StartFishing then
				if not t5.els.StartFishing.Value then
					t5.els.StartFishing:Set(true)
				end
			end
		end)
	end

	if not (v52("autoSell") or v52("bagSellOn")) then
		t3.bagSellOn = true
	end

	local v2634 = math.max(v68(t3.pilotMins, 20), 5) * 60

	if os.clock() - Pilot.at < v2634 and Pilot.current then
		Pilot.note = "Fishing at " .. Pilot.current .. ", checking again in " .. math.ceil((v2634 - (os.clock() - Pilot.at)) / 60) .. " min"

		return
	end

	Pilot.at = os.clock()

	local stillTheBestSpot, v2636 = Pilot.pick()

	if not stillTheBestSpot then
		Pilot.note = "No money spots loaded yet"

		return
	end

	if stillTheBestSpot == Pilot.current then
		Pilot.note = "Still the best spot: " .. stillTheBestSpot

		return
	end

	local v2637

	if t23.pool(stillTheBestSpot) then
		v2637 = t127.goTo(stillTheBestSpot)
	else
		v2637 = t23.go(stillTheBestSpot)
	end

	if v2637 then
		task.wait(1)
		t22.save()
		t3.useSpot = true
		Pilot.current = stillTheBestSpot
		Pilot.note = "Moved to " .. stillTheBestSpot .. " (best by " .. v2636 .. ")"
		t8.add("Money Autopilot: " .. Pilot.note, "pilot" .. os.time())
	else
		Pilot.note = "Couldn't reach " .. stillTheBestSpot .. ", trying again later"
	end
end
t4.Rap = {
	cache = {}
}
t4.Rap.KINDS = {
	["Rod Skins"] = {
		"RodSkins",
		"RodSkins"
	},
	Halos = {
		"Halo",
		"Halos"
	},
	Bobbers = {
		"Bobber",
		"Bobbers"
	},
	Boats = {
		"Boat",
		"Boats"
	}
}
t4.Rap.get = function(p291, p292)
	local v2638 = p291 .. "/" .. p292
	local v2639 = t4.Rap.cache[v2638]

	if v2639 and os.clock() - v2639.at < 300 then
		return v2639.v
	end

	local v2640
	local RAPController = t14.ctrl("RAPController")

	if type(RAPController) == "table" and type(RAPController.GetRAP) == "function" then
		local ok, result = pcall(RAPController.GetRAP, RAPController, p291, p292)

		if ok then
			v2640 = tonumber(result)
		end
	end

	if not v2640 then
		local GetItemRAP, v2645 = t14.invoke("RF/RAPService/GetItemRAP", 8, p291, p292)

		if GetItemRAP then
			v2640 = tonumber(v2645)
		end
	end

	t4.Rap.cache[v2638] = {
		v = v2640,
		at = os.clock()
	}

	return v2640
end
t4.Rap.owned = function(p293)
	local v2646 = t4.Rap.KINDS[p293]

	if not v2646 then
		return {}
	end

	local v2647 = (t15.data() or {})[v2646[2]]
	local t239 = {}

	if type(v2647) == "table" then
		for k, v in pairs(v2647) do
			if type(k) == "string" then
				table.insert(t239, k)
			elseif type(v) == "string" then
				table.insert(t239, v)
			end
		end
	end

	return v100(t239)
end
t4.Rap.text = function()
	local rapKind = t3.rapKind

	if type(rapKind) ~= "string" or not t4.Rap.KINDS[rapKind] then
		return "Pick what to check"
	end

	local v2652 = t4.Rap.KINDS[rapKind][1]
	local v2653 = t4.Rap.owned(rapKind)

	if #v2653 == 0 then
		return "You don't own any " .. rapKind:lower()
	end

	local t240 = {}
	local n45 = 0
	local n46 = 0

	for _, v in ipairs(v2653) do
		local v2659 = t4.Rap.get(v2652, v)

		if v2659 and v2659 > 0 then
			n45 += v2659
			n46 += 1
			table.insert(t240, {
				name = v,
				v = v2659
			})
		end
	end

	table.sort(t240, function(p294, p295)
		return p294.v > p295.v
	end)

	local t241 = {
		"Owned: " .. #v2653 .. " | Tradeable With A Price: " .. n46,
		"Total Value: " .. v76(n45)
	}

	for i, v in ipairs(t240) do
		if i > 12 then
			table.insert(t241, "...and " .. #t240 - 12 .. " more")

			break
		end

		table.insert(t241, v.name .. ": " .. v76(v.v))
	end

	return table.concat(t241, "\n")
end
t4.Friends = {
	list = {}
}
t4.Friends.refresh = function()
	local list = {}
	local ok, result = pcall(function()
		return LocalPlayer:GetFriendsOnline(200)
	end)

	if ok and type(result) == "table" then
		for _, v in ipairs(result) do
			if v.PlaceId == game.PlaceId and v.GameId and v.GameId ~= game.JobId then
				table.insert(list, {
					name = tostring(v.DisplayName or v.UserName),
					job = v.GameId,
					place = v.PlaceId
				})
			end
		end
	end

	t4.Friends.list = list

	return list
end
t4.Friends.names = function()
	local t242 = {}

	for _, v in ipairs(t4.Friends.refresh()) do
		table.insert(t242, v.name)
	end

	return t242
end

do
	t4.Friends.join = function(p296)
		for _, v in ipairs(t4.Friends.list) do
			if v.name == p296 then
				pcall(function()
					TeleportService:TeleportToPlaceInstance(v.place, v.job, LocalPlayer)
				end)

				return true
			end
		end

		return false
	end
end

t4.Money.xpRank = function()
	local v2673 = t36.zones()
	local v2674 = t23.zones()
	local t243 = {}

	for k, v in pairs(v2673) do
		if type(k) == "string" and type(v) == "table" and type(v.Pool) == "table" and not v.IsHunt and (v2674[k] or t23.pool(k)) then
			local n47 = 0
			local n48 = 0

			for _, v2 in ipairs(v.Pool) do
				local v2682 = t17.info(v2)

				if not (type(v2682) ~= "table" or v2682.NonFish) then
					local v2683 = math.max(v68(v2682.Chance, 0), 0)

					n47 += v2683
					n48 += v2683 * v68(v2682.XP, 0)
				end
			end

			if n47 > 0 and n48 > 0 then
				table.insert(t243, {
					zone = k,
					value = n48 / n47
				})
			end
		end
	end

	table.sort(t243, function(p297, p298)
		return p297.value > p298.value
	end)

	return t243
end
t4.Money.xpText = function()
	local v2684 = t4.Money.xpRank()

	if #v2684 == 0 then
		return "No spots loaded yet"
	end

	local t244 = {}

	for i, v in ipairs(v2684) do
		if not (i > 8) then
			table.insert(t244, i .. ". " .. v.zone .. ": about " .. v76(v.value) .. " XP per fish")

			continue
		end

		break
	end

	return table.concat(t244, "\n")
end
t4.Money.goBestXp = function()
	for _, v in ipairs(t4.Money.xpRank()) do
		local v2690

		if t23.pool(v.zone) then
			v2690 = t127.goTo(v.zone)
		else
			v2690 = t23.go(v.zone)
		end

		if not v2690 then
			continue
		end

		task.wait(1)
		t22.save()
		t3.useSpot = true

		return true, v.zone
	end

	return false
end
t4.Mine = {
	note = "Off",
	drops = {},
	hooked = false
}
t4.Mine.hook = function()
	if t4.Mine.hooked then
		return
	end

	local DripstoneDrop = t14.net("RE/Tidefall/DripstoneDrop")

	if not DripstoneDrop then
		return
	end

	t4.Mine.hooked = true
	v55(DripstoneDrop.OnClientEvent, function(p299, p300, p301, p302)
		if typeof(p302) == "Vector3" or type(p302) == "vector" then
			table.insert(t4.Mine.drops, {
				id = p300,
				at = os.clock() + v68(p301, 2),
				pos = Vector3.new(p302.X, p302.Y, p302.Z)
			})
		end
	end)

	local DripstoneReset = t14.net("RE/Tidefall/DripstoneReset")

	if DripstoneReset then
		v55(DripstoneReset.OnClientEvent, function()
			table.clear(t4.Mine.drops)
		end)
	end
end

do
	t4.Mine.pickaxe = function()
		for _, v in pairs(t15.inventory()) do
			if type(v) ~= "table" or type(v.name) ~= "string" then
				continue
			end

			if v.name:lower():find("pickaxe", 1, true) then
				return v.name
			end
		end

		return nil
	end
end

t4.Mine.swing = function(p303, p304)
	local v2695 = t4.Mine.pickaxe()

	if not v2695 then
		t4.Mine.note = "You need a pickaxe in your backpack"

		return false
	end

	t21.busyWith = "mining"

	local v2696 = v82()
	local CFrame_ = v2696 and v2696.CFrame

	t14.fire("RE/FishingRod/Reset")
	t138.hold(v2695)
	t21.tp(p303 + Vector3.new(3, 3, 0))
	pcall(function()
		local v2698 = v82()

		v2698.CFrame = CFrame.lookAt(v2698.Position, Vector3.new(p303.X, v2698.Position.Y, p303.Z))
	end)

	local now = os.clock()

	while os.clock() - now < p304 and t2.alive do
		local v2700 = v81()
		local v2701 = v2700 and v2700:FindFirstChild(v2695)

		if v2701 then
			if not v2701:IsA("Tool") then
				t138.hold(v2695)
				task.wait(0.25)

				continue
			end

			pcall(v2701.Activate, v2701)
		else
			t138.hold(v2695)
		end

		task.wait(0.25)
	end

	if v52("mineBack") and CFrame_ then
		t21.tp(CFrame_.Position)
	end

	t21.busyWith = nil

	return true
end

do
	t4.Mine.step = function()
		local Mine = t4.Mine

		Mine.hook()

		if not (v52("autoDripstone") or v52("autoOre")) then
			Mine.note = "Off"

			return
		end

		if t21.busyWith or t20.reeling() or t20.shaking() then
			return
		end

		if v52("autoDripstone") then
			for i, drop in ipairs(Mine.drops) do
				if not (drop.at <= os.clock()) then
					continue
				end

				table.remove(Mine.drops, i)
				Mine.note = "Mining a fallen dripstone"
				Mine.swing(drop.pos, v68(t3.mineSecs, 8))
				Mine.note = "Mined a dripstone"
				t8.add(Mine.note, "drip" .. os.time())

				return
			end
		end

		if v52("autoOre") and not v65("oremine", 3) then
			local v2705 = v82()
			local v2706
			local v2707

			for _, v in ipairs({
				"Ore",
				"Mineable"
			}) do
				for _, v2 in ipairs(v1308(v)) do
					local v2712 = t21.posOf(v2)

					if v2712 and v2705 and not v65("ore:" .. v2:GetDebugId(), 25) then
						local Magnitude = (v2712 - v2705.Position).Magnitude

						if Magnitude < v68(t3.itemDist, 1500) and (not v2707 or Magnitude < v2707) then
							v2706 = v2
							v2707 = Magnitude
						end
					end
				end
			end

			if v2706 then
				v67("ore:" .. v2706:GetDebugId(), 25)
				Mine.note = "Mining " .. v2706.Name
				Mine.swing(t21.posOf(v2706), v68(t3.mineSecs, 8))

				return
			end
		end

		local note = #Mine.drops > 0 and "Waiting for " .. #Mine.drops .. " dripstone(s) to land"

		Mine.note = note or "Waiting for something to mine"
	end
end

do
	t4.goShop = function(p305)
		local v2715 = t105.items()[p305]

		if not v2715 then
			for k, v in pairs(t105.items()) do
				if k:lower():find(tostring(p305):lower(), 1, true) then
					v2715 = v

					break
				end
			end
		end

		local v2718 = v2715 and t21.posOf(v2715.prompt.Parent)

		if not v2718 then
			return false
		end

		t21.tp(v2718 + Vector3.new(0, 3, 4))

		return true
	end
end

t4.chestTrip = function()
	local v2719 = t58.list()[1]

	if not v2719 then
		return false
	end

	local v2720 = t21.posOf(v2719)

	if not v2720 then
		return false
	end

	local v2721 = v82()
	local CFrame_ = v2721 and v2721.CFrame

	t14.fire("RE/FishingRod/Reset")
	t21.tp(v2720 + Vector3.new(0, 4, 0))
	task.wait(0.5)

	local ProximityPrompt = v2719:FindFirstChildWhichIsA("ProximityPrompt", true)

	if ProximityPrompt and type(fireproximityprompt) == "function" then
		pcall(fireproximityprompt, ProximityPrompt)
	end

	t14.fire("open_treasure", v2719:GetAttribute("id"))
	task.wait(0.8)

	if CFrame_ then
		t21.tp(CFrame_.Position)
	end

	return true
end
t4.Report = {}
t4.Report.text = function()
	local rods = t14.lib("rods") or {}
	local v2725 = v96(t15.ownedRods())
	local n49 = 0
	local n50 = 0
	local t245 = {}
	local t246 = {}
	local v2730, v2731, v2732 = pairs(rods)

	for k, v in v2730, v2731, v2732 do
		if type(k) == "string" and type(v) == "table" and (v.Luck or v.LureSpeed) then
			n49 += 1

			if v2725[k] then
				n50 += 1
			else
				local v2735 = tonumber(v.Price)

				if not v2735 or not (v2735 > 0) or v2735 == math.huge or v.Unpurchasable then
					table.insert(t246, k)
				else
					table.insert(t245, {
						name = k,
						price = v2735
					})
				end
			end
		end
	end

	table.sort(t245, function(p306, p307)
		return p306.price < p307.price
	end)
	table.sort(t246)

	local _, v2737, v2738 = t35.counts()
	local t247 = {
		"Level: " .. t15.level(),
		"Rods: " .. n50 .. "/" .. n49 .. " owned",
		"Bestiary: " .. v2737 .. "/" .. v2738 .. " fish",
		"",
		"Rods You Can Buy (cheapest first):"
	}
	local v2740, v2741, v2742 = ipairs(t245)
	local v2743 = geniter(v2740, v2741, v2742)

	while true do
		local v2744 = table.pack(v2743())

		if not v2744[1] then
			break
		end

		local v2745 = v2744[3]

		if v2744[2] > 10 then
			table.insert(t247, "  ...and " .. #t245 - 10 .. " more")

			break
		end

		table.insert(t247, "  " .. v2745.name .. ": " .. v76(v2745.price) .. (t15.coins() >= v2745.price and " (you can afford it)" or ""))
	end

	table.insert(t247, "")
	table.insert(t247, "Rods From Quests, Events Or Crafting: " .. #t246)

	local v2746, v2747, v2748 = ipairs(t246)

	for k, v in v2746, v2747, v2748 do
		if k > 15 then
			table.insert(t247, "  ...and " .. #t246 - 15 .. " more")

			break
		end

		table.insert(t247, "  " .. v)
	end

	return table.concat(t247, "\n")
end
t4.SafeLock = {}
t4.SafeLock.BLOCK = {
	Fly = true,
	Noclip = true,
	WsOn = true,
	JpOn = true,
	InfJump = true,
	ClickTp = true,
	BoatFly = true,
	BoatSpeed = true,
	InstantPrompts = true,
	LongPrompts = true,
	BlockDamage = true,
	BlockDrown = true
}
t4.Keeper = {
	busyVal = nil,
	busySince = 0,
	lowSince = nil,
	smoothed = false
}
t4.Keeper.step = function()
	local Keeper = t4.Keeper
	local busyWith = t21.busyWith

	if busyWith ~= Keeper.busyVal then
		local now = os.clock()

		Keeper.busyVal = busyWith
		Keeper.busySince = now
	elseif busyWith then
		if (busyWith == "recovering" and 150 or 90) < os.clock() - Keeper.busySince then
			t8.add("Something got stuck while " .. tostring(busyWith) .. ", unstuck it", "unstuck" .. os.time())
			t21.busyWith = nil
			Keeper.busyVal = nil
		end
	end

	if not v65("prunetried", 300) then
		local now = os.clock()

		for k, v in pairs(t2.tried) do
			if type(v) == "number" and v < now - 120 then
				t2.tried[k] = nil
			end
		end

		if t4.Mine and t4.Mine.drops then
			for i = #t4.Mine.drops, 1, -1 do
				if now - t4.Mine.drops[i].at > 60 then
					table.remove(t4.Mine.drops, i)
				end
			end
		end
	end

	if not v65("loopcheck", 30) then
		Keeper.checkLoops()
	end

	Keeper.reelCheck()

	if v52("autoSmooth") and not Keeper.smoothed then
		if workspace:GetRealPhysicsFPS() < 25 then
			Keeper.lowSince = Keeper.lowSince or os.clock()

			if os.clock() - Keeper.lowSince > 20 then
				Keeper.smoothed = true
				t4.Smooth.apply()
				v64("Performance", "The game was lagging, turned on Make It Smooth for you.", "Info")
			end
		else
			Keeper.lowSince = nil
		end
	end
end

do
	t4.Keeper.reelCheck = function()
		local Keeper = t4.Keeper
		local v2759 = v81()
		local ReelController = t14.ctrl("ReelController")
		local ActiveReel = type(ReelController) == "table" and ReelController.ActiveReel or nil
		local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

		if not v2759 or v2759:GetAttribute("ReelActive") == nil or type(ActiveReel) == "table" or PlayerGui and PlayerGui:FindFirstChild("reel") then
			Keeper.ghostSince = nil
		else
			Keeper.ghostSince = Keeper.ghostSince or os.clock()

			if os.clock() - Keeper.ghostSince > 8 then
				Keeper.ghostSince = nil
				pcall(function()
					v2759:SetAttribute("ReelActive", nil)
				end)
				t14.fire("RE/FishingRod/Reset")
				t37.done = true
				t37.running = false
				t8.add("The catch got stuck (no reel on screen), reset it", "ghostreel" .. os.time())
			end
		end

		if type(ActiveReel) ~= "table" or ActiveReel.mock then
			Keeper.reelFor = nil
		else
			local reelProg = tonumber(ActiveReel.progress)

			reelProg = reelProg or -1

			if Keeper.reelFor == ActiveReel and Keeper.reelProg == reelProg then
				if v323("autoReel") and os.clock() - Keeper.reelSince > 60 and (typeof(ActiveReel.reel_progress) ~= "Instance" or ActiveReel.reel_progress.Visible) then
					Keeper.reelSince = os.clock()
					pcall(ActiveReel.EndMinigame, ActiveReel, false)
					t14.fire("RE/FishingRod/Reset")
					t37.done = true
					t37.running = false
					t8.add("A catch made no progress for a minute, reset it so fishing carries on", "stuckreel" .. os.time())
				end
			else
				local now = os.clock()

				Keeper.reelFor = ActiveReel
				Keeper.reelProg = reelProg
				Keeper.reelSince = now
			end
		end
	end
end

do
	t4.Keeper.checkLoops = function()
		local now = os.clock()
		local loopMeta = t2.loopMeta or {}

		for k, v in pairs(loopMeta) do
			if t7[k] then
				local v2769 = now - v.beat

				if math.max(300, (v.delay or 0) * 30) < v2769 then
					t7[k] = nil
					t8.add("A background task (" .. k .. ") froze, restarted it", "loopfix" .. k)
					v59(k, v.delay, v.fn)
				end
			end
		end
	end
end

t4.Keeper.unstuck = function()
	t21.busyWith = nil
	t4.Keeper.busyVal = nil
	t37.running = false
	t37.lastCast = nil
	t37.done = true
	t2.tried.cast = nil
	t14.fire("RE/FishingRod/Reset")

	if t4.Survive then
		t4.Survive.back = nil
	end

	task.wait(0.3)

	if t22.pos then
		t22.back()
	end

	t20.equip()
end
t4.Hands = {
	at = 0,
	note = "Off"
}

do
	t4.Hands.paused = function()
		return v52("pauseOnMove") and os.clock() - t4.Hands.at < math.max(v68(t3.pauseSecs, 6), 1)
	end
end

do
	t4.Hands.step = function()
		if not v52("pauseOnMove") then
			t4.Hands.note = "Off"

			return
		end

		local v2770 = v84()

		if v2770 then
			if not t21.busyWith and not t30.flyMover and (v2770.MoveDirection.Magnitude > 0.1 or v2770.Jump) then
				t4.Hands.at = os.clock()
			end
		end

		t4.Hands.note = t4.Hands.paused() and "You're moving, farm paused" or "Farm running, move to pause it"
	end
end

t4.Mute = {
	old = nil
}

do
	t4.Mute.step = function()
		local UserGameSettings = UserSettings():GetService("UserGameSettings")

		if v52("muteGame") then
			if t4.Mute.old == nil then
				t4.Mute.old = UserGameSettings.MasterVolume
			end

			if UserGameSettings.MasterVolume ~= 0 then
				UserGameSettings.MasterVolume = 0
			end
		elseif t4.Mute.old ~= nil then
			UserGameSettings.MasterVolume = t4.Mute.old
			t4.Mute.old = nil
		end
	end
end

t4.joinJob = function(p308)
	local v2772 = tostring(p308 or ""):gsub("%s", "")

	if #v2772 < 30 then
		v64("Server", "That doesn't look like a Job Id. Copy one with Copy Job Id first.", "Warning")

		return
	end

	if v2772 == game.JobId then
		v64("Server", "You're already in that server.", "Info")

		return
	end

	v64("Server", "Joining that server...", "Info")

	if not pcall(function()
		TeleportService:TeleportToPlaceInstance(game.PlaceId, v2772, LocalPlayer)
	end) then
		v64("Server", "Couldn't join. The server may be full or closed.", "Error")
	end
end
t4.Chat = {
	saved = nil
}
t4.Chat.step = function()
	local TextChatService = game:GetService("TextChatService")
	local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
	local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

	if not ChatWindowConfiguration or not ChatInputBarConfiguration then
		return
	end

	if v52("hideChat") then
		if t4.Chat.saved == nil then
			t4.Chat.saved = {
				ChatWindowConfiguration.Enabled,
				ChatInputBarConfiguration.Enabled
			}
		end

		ChatWindowConfiguration.Enabled = false
		ChatInputBarConfiguration.Enabled = false
	elseif t4.Chat.saved then
		local v2776 = t4.Chat.saved[2]

		ChatWindowConfiguration.Enabled = t4.Chat.saved[1]
		ChatInputBarConfiguration.Enabled = v2776
		t4.Chat.saved = nil
	end
end
t4.Value = {
	muts = nil,
	attrs = nil
}

do
	t4.Value.tables = function()
		if not t4.Value.muts then
			local mutations = t4.Guide2.lib("fishing.mutations", "mod:mutations")

			t4.Value.muts = type(mutations) == "table" and (type(mutations.Mutations) == "table" and mutations.Mutations or mutations) or nil
		end

		if not t4.Value.attrs then
			local attributes = t14.lib("attributes")

			t4.Value.attrs = type(attributes) == "table" and type(attributes.byName) == "table" and attributes.byName or nil
		end

		return t4.Value.muts or {}, t4.Value.attrs or {}
	end
end

t4.Value.of = function(p309)
	if type(p309) ~= "table" or not p309.name then
		return 0
	end

	local v2779 = t17.info(p309.name)

	if type(v2779) ~= "table" then
		return 0
	end

	local v2780 = v68(v2779.Price, 0)
	local WeightPool = type(v2779.WeightPool) == "table" and v2779.WeightPool or {
		10,
		10
	}
	local v2782 = v68(WeightPool[2], 10) / 10

	if v2782 <= 0 then
		v2782 = 1
	end

	local sub = type(p309.sub) == "table" and p309.sub or {}
	local v2784 = math.ceil(v68(sub.Weight, v68(WeightPool[1], 10) / 10) / v2782 * v2780)
	local v2785, v2786 = t4.Value.tables()

	if sub.Shiny then
		v2784 *= 1.85
	end

	if sub.Sparkling then
		v2784 *= 1.85
	end

	if sub.Alpha then
		v2784 *= v68(type(v2786.Alpha) == "table" and v2786.Alpha.PriceMultiply, 1)
	end

	if sub.Glitched then
		v2784 = 0
	end

	if sub.Possessed then
		v2784 *= v68(type(v2786.Possessed) == "table" and v2786.Possessed.PriceMultiply, 1)
	end

	local Mutation = sub.Mutation

	if Mutation then
		if Mutation == "Seasonal" then
			local Value = type(sub.Season) == "table" and sub.Season.Value or nil

			v2784 *= Value == "Spring" and 4.5 or Value == "Winter" and 2.5 or Value == "Autumn" and 4 or 1
		else
			local v2789 = v2785[Mutation]

			v2784 *= v68(type(v2789) == "table" and v2789.PriceMultiply, 1)
		end
	end

	return math.ceil(v2784)
end
t4.Value.topCache = {
	at = 0,
	text = "Checking..."
}

do
	t4.Value.topText = function()
		local topCache = t4.Value.topCache

		if os.clock() - topCache.at < 8 then
			return topCache.text
		end

		topCache.at = os.clock()

		local t248 = {}
		local n51 = 0

		for _, v in pairs(t15.inventory()) do
			if type(v) == "table" and v.name and t17.isFish(v.name) then
				local v2795 = t4.Value.of(v)
				local v2796 = type(v.sub) == "table" and v68(v.sub.Stack, 1) or 1

				n51 += v2795 * v2796
				table.insert(t248, {
					v = v2795,
					n = v2796,
					it = v
				})
			end
		end

		table.sort(t248, function(p310, p311)
			return p310.v > p311.v
		end)

		local t249 = { "All fish together: about " .. v76(n51) .. " coins" }

		for i = 1, math.min(10, #t248) do
			local v2799 = t248[i]
			local v2800 = type(v2799.it.sub) == "table" and v2799.it.sub.Favourited and " [Fav]" or ""

			table.insert(t249, i .. ". " .. t49.label(v2799.it) .. (v2799.n > 1 and " x" .. v2799.n or "") .. "  " .. v76(v2799.v) .. " coins" .. v2800)
		end

		if #t248 == 0 then
			table.insert(t249, "No fish in your backpack")
		end

		topCache.text = table.concat(t249, "\n")

		return topCache.text
	end
end

t4.Overlay = {
	TS = game:GetService("TweenService")
}
t4.Overlay.COLORS = {
	Trash = Color3.fromRGB(145, 145, 145),
	Common = Color3.fromRGB(142, 187, 191),
	Uncommon = Color3.fromRGB(161, 255, 169),
	Unusual = Color3.fromRGB(190, 240, 120),
	Rare = Color3.fromRGB(140, 128, 220),
	Legendary = Color3.fromRGB(240, 181, 109),
	Mythical = Color3.fromRGB(255, 62, 120),
	Exotic = Color3.fromRGB(255, 255, 255),
	Secret = Color3.fromRGB(70, 215, 255),
	["Divine Secret"] = Color3.fromRGB(255, 215, 90),
	Apex = Color3.fromRGB(255, 120, 60),
	Extinct = Color3.fromRGB(190, 160, 120),
	Limited = Color3.fromRGB(110, 200, 255),
	["Limited+"] = Color3.fromRGB(110, 200, 255),
	Relic = Color3.fromRGB(255, 170, 60)
}
t4.Overlay.color = function(p312)
	return t4.Overlay.COLORS[p312] or Color3.fromRGB(200, 205, 215)
end
t4.Overlay.mount = function(p313)
	local hui

	pcall(function()
		hui = type(gethui) == "function" and gethui() or game:GetService("CoreGui")
	end)

	if not pcall(function()
		p313.Parent = hui
	end) or not p313.Parent then
		p313.Parent = LocalPlayer:FindFirstChildOfClass("PlayerGui")
	end
end

do
	t4.Overlay.screen = function(p314, p315)
		local ScreenGui = Instance.new("ScreenGui")

		ScreenGui.Name = p314
		ScreenGui.ResetOnSpawn = false
		ScreenGui.IgnoreGuiInset = false
		ScreenGui.DisplayOrder = p315 or 5
		ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

		local UIScale = Instance.new("UIScale")

		UIScale.Name = "NEOXScale"
		UIScale.Scale = math.clamp(v68(t3.overlayScale, 1), 0.5, 2)
		UIScale.Parent = ScreenGui
		t4.Overlay.mount(ScreenGui)
		t4.Overlay.guis[ScreenGui] = true

		return ScreenGui
	end
end

t4.Overlay.guis = setmetatable({}, {
	__mode = "k"
})
t4.Overlay.scaleStep = function()
	local scale = math.clamp(v68(t3.overlayScale, 1), 0.5, 2)

	for k in pairs(t4.Overlay.guis) do
		local NEOXScale = k.Parent and k:FindFirstChild("NEOXScale")

		if NEOXScale and NEOXScale.Scale ~= scale then
			NEOXScale.Scale = scale
		end
	end
end
t4.Overlay.resetSpots = function()
	for k in pairs(t4.Overlay.guis) do
		pcall(function()
			local Bar = k:FindFirstChild("Bar")

			if Bar then
				Bar.Position = UDim2.new(0.5, 0, 1, -118)
			end

			local Panel = k:FindFirstChild("Panel")

			if Panel then
				Panel.Position = UDim2.new(1, -16, 0, 70)
			end
		end)
	end
end
t4.Overlay.round = function(p316, p317, p318)
	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(0, p317)
	UICorner.Parent = p316

	if p318 then
		local UIStroke = Instance.new("UIStroke")

		UIStroke.Color = Color3.fromRGB(60, 64, 78)
		UIStroke.Thickness = 1
		UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		UIStroke.Parent = p316
	end
end

do
	t4.Overlay.text = function(p319, p320, p321, p322, p323)
		local TextLabel = Instance.new("TextLabel")

		TextLabel.BackgroundTransparency = 1
		TextLabel.Font = p320
		TextLabel.TextSize = p321
		TextLabel.TextColor3 = p322
		TextLabel.TextXAlignment = p323 or Enum.TextXAlignment.Left
		TextLabel.TextTruncate = Enum.TextTruncate.AtEnd
		TextLabel.Parent = p319

		return TextLabel
	end
end

do
	local function tween(p324, p325, p326)
		local tween2 = t4.Overlay.TS:Create(p324, TweenInfo.new(p325, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), p326)

		tween2:Play()

		return tween2
	end

	t4.Overlay.tween = tween
end

t4.Overlay.kill = function(p327)
	if p327.gui then
		pcall(function()
			p327.gui:Destroy()
		end)
		p327.gui = nil
	end
end
t4.Feed = {
	gui = nil,
	list = nil,
	cards = {},
	n = 0
}
t4.Feed.ensure = function()
	if t4.Feed.gui and t4.Feed.gui.Parent then
		return t4.Feed.list
	end

	local NEOXCatchFeed = t4.Overlay.screen("NEOXCatchFeed", 6)
	local Frame = Instance.new("Frame")

	Frame.Name = "List"
	Frame.BackgroundTransparency = 1
	Frame.AnchorPoint = Vector2.new(0, 1)
	Frame.Position = UDim2.new(0, 16, 1, -140)
	Frame.Size = UDim2.fromOffset(270, 320)
	Frame.Parent = NEOXCatchFeed

	local UIListLayout = Instance.new("UIListLayout")

	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
	UIListLayout.Padding = UDim.new(0, 6)
	UIListLayout.Parent = Frame

	local Feed = t4.Feed
	local Feed2 = t4.Feed

	t4.Feed.gui = NEOXCatchFeed
	Feed.list = Frame
	Feed2.cards = {}

	return Frame
end
t4.Feed.remove = function(p328)
	for i, card in ipairs(t4.Feed.cards) do
		if card == p328 then
			table.remove(t4.Feed.cards, i)

			break
		end
	end

	pcall(function()
		p328:Destroy()
	end)
end

do
	local function push(p329, p330, p331)
		if not v52("catchFeed") then
			return
		end

		local feedRarities = type(t3.feedRarities) == "table" and t3.feedRarities or {}

		if not (next(feedRarities) == nil or feedRarities[p330]) then
			return
		end

		local v2824 = t4.Feed.ensure()
		local v2825 = t4.Overlay.color(p330)
		local Feed = t4.Feed

		Feed.n += 1

		local CanvasGroup = Instance.new("CanvasGroup")

		CanvasGroup.Name = "Catch"
		CanvasGroup.LayoutOrder = t4.Feed.n
		CanvasGroup.Size = UDim2.new(1, 0, 0, 48)
		CanvasGroup.BackgroundColor3 = Color3.fromRGB(18, 20, 26)
		CanvasGroup.BackgroundTransparency = 0.12
		CanvasGroup.GroupTransparency = 1
		t4.Overlay.round(CanvasGroup, 7, true)

		local Frame = Instance.new("Frame")

		Frame.BorderSizePixel = 0
		Frame.BackgroundColor3 = v2825
		Frame.Position = UDim2.fromOffset(8, 8)
		Frame.Size = UDim2.new(0, 3, 1, -16)
		t4.Overlay.round(Frame, 2, false)
		Frame.Parent = CanvasGroup

		local v2829 = t4.Overlay.text(CanvasGroup, Enum.Font.GothamBold, 13, Color3.fromRGB(236, 238, 245))

		v2829.Position = UDim2.fromOffset(20, 8)
		v2829.Size = UDim2.new(1, -30, 0, 16)
		v2829.Text = t49.label(p329)

		local v2830 = t4.Overlay.text(CanvasGroup, Enum.Font.GothamMedium, 12, v2825)

		v2830.Position = UDim2.fromOffset(20, 26)
		v2830.Size = UDim2.new(1, -90, 0, 14)
		v2830.Text = p330

		local v2831 = t4.Overlay.text(CanvasGroup, Enum.Font.GothamMedium, 12, Color3.fromRGB(150, 155, 170), Enum.TextXAlignment.Right)

		v2831.Position = UDim2.new(1, -110, 0, 26)
		v2831.Size = UDim2.fromOffset(100, 14)
		v2831.Text = p331 > 0 and v76(p331) .. " coins" or ""
		CanvasGroup.Parent = v2824
		table.insert(t4.Feed.cards, CanvasGroup)
		t4.Overlay.tween(CanvasGroup, 0.3, {
			GroupTransparency = 0
		})

		local v2832 = math.max(v68(t3.feedMax, 5), 1)

		while v2832 < #t4.Feed.cards do
			t4.Feed.remove(t4.Feed.cards[1])
		end

		task.delay(math.max(v68(t3.feedSecs, 8), 2), function()
			if CanvasGroup.Parent then
				t4.Overlay.tween(CanvasGroup, 0.4, {
					GroupTransparency = 1
				})
				task.wait(0.45)
				t4.Feed.remove(CanvasGroup)
			end
		end)
	end

	t4.Feed.push = push
end

do
	t4.Feed.step = function()
		if not v52("catchFeed") and t4.Feed.gui then
			t4.Overlay.kill(t4.Feed)
			t4.Feed.cards = {}
		end
	end
end

t4.Feed.test = function()
	local t250 = {
		"Glacial Megalodon",
		"Golden Seahorse",
		"Ancient Eel",
		"Moon Jellyfish"
	}
	local v2834 = math.random(1, #t250)
	local catchFeed = t3.catchFeed

	t3.catchFeed = true
	pcall(t4.Feed.push, {
		name = t250[v2834],
		sub = {
			Weight = math.random(20, 900)
		}
	}, ({
		"Mythical",
		"Legendary",
		"Exotic",
		"Rare"
	})[v2834], math.random(2000, 900000))
	t3.catchFeed = catchFeed
end
t4.Banner = {
	gui = nil,
	card = nil
}
t4.Banner.DEFAULT = {
	Mythical = true,
	Exotic = true,
	Secret = true,
	["Divine Secret"] = true,
	Apex = true,
	Extinct = true,
	Special = true,
	Limited = true,
	["Limited+"] = true
}

do
	t4.Banner.wanted = function(p332, p333)
		if not v52("rareBanner") then
			return false
		end

		local bannerRarities = type(t3.bannerRarities) == "table" and t3.bannerRarities or {}

		if next(bannerRarities) == nil then
			return t4.Banner.DEFAULT[p333] == true
		end

		return bannerRarities[p333] == true
	end
end

do
	t4.Banner.show = function(p334, p335, p336, p337, p338)
		if not (p337 or t4.Banner.wanted(p334, p335)) then
			return
		end

		if not t4.Banner.gui or not t4.Banner.gui.Parent then
			t4.Banner.gui = t4.Overlay.screen("NEOXRareBanner", 8)
		end

		if t4.Banner.card then
			pcall(function()
				t4.Banner.card:Destroy()
			end)
		end

		local v2837 = t4.Overlay.color(p335)
		local CanvasGroup = Instance.new("CanvasGroup")

		CanvasGroup.AnchorPoint = Vector2.new(0.5, 0)
		CanvasGroup.Position = UDim2.new(0.5, 0, 0, 60)
		CanvasGroup.Size = UDim2.fromOffset(380, 82)
		CanvasGroup.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
		CanvasGroup.BackgroundTransparency = 0.06
		CanvasGroup.GroupTransparency = 1
		t4.Overlay.round(CanvasGroup, 10, true)

		local v2839 = t4.Overlay.text(CanvasGroup, Enum.Font.GothamBold, 11, v2837, Enum.TextXAlignment.Center)

		v2839.Position = UDim2.fromOffset(0, 10)
		v2839.Size = UDim2.new(1, 0, 0, 14)
		v2839.Text = p338 and p338 .. "  " .. string.upper(p335) or string.upper(p335) .. " CATCH"

		local v2840 = t4.Overlay.text(CanvasGroup, Enum.Font.GothamBold, 21, Color3.fromRGB(245, 246, 250), Enum.TextXAlignment.Center)

		v2840.Position = UDim2.fromOffset(12, 28)
		v2840.Size = UDim2.new(1, -24, 0, 24)
		v2840.Text = t49.label(p334)

		local v2841 = t4.Overlay.text(CanvasGroup, Enum.Font.GothamMedium, 13, Color3.fromRGB(160, 165, 180), Enum.TextXAlignment.Center)

		v2841.Position = UDim2.fromOffset(0, 54)
		v2841.Size = UDim2.new(1, 0, 0, 16)
		v2841.Text = (p336 > 0 and "Worth about " .. v76(p336) .. " coins" or "") .. "   Fish #" .. t2.caught .. " this session"

		local Frame = Instance.new("Frame")

		Frame.BorderSizePixel = 0
		Frame.BackgroundColor3 = v2837
		Frame.AnchorPoint = Vector2.new(0.5, 1)
		Frame.Position = UDim2.new(0.5, 0, 1, 0)
		Frame.Size = UDim2.new(0, 0, 0, 3)
		Frame.Parent = CanvasGroup
		CanvasGroup.Parent = t4.Banner.gui
		t4.Banner.card = CanvasGroup
		t4.Overlay.tween(CanvasGroup, 0.45, {
			GroupTransparency = 0,
			Position = UDim2.new(0.5, 0, 0, 90)
		})
		t4.Overlay.tween(Frame, 0.8, {
			Size = UDim2.new(1, 0, 0, 3)
		})
		task.delay(4.5, function()
			if CanvasGroup.Parent then
				t4.Overlay.tween(CanvasGroup, 0.5, {
					GroupTransparency = 1,
					Position = UDim2.new(0.5, 0, 0, 70)
				})
				task.wait(0.55)
				pcall(function()
					CanvasGroup:Destroy()
				end)
			end
		end)
	end
end

do
	t4.Banner.test = function()
		t4.Banner.show({
			name = "Glacial Megalodon",
			sub = {
				Weight = 4210,
				Mutation = "Aurora"
			}
		}, "Mythical", 1250000, true)
	end
end

t4.FishBar = {
	gui = nil,
	fill = 0
}

do
	t4.FishBar.ensure = function()
		if t4.FishBar.gui and t4.FishBar.gui.Parent then
			return t4.FishBar.gui
		end

		local NEOXFishingBar = t4.Overlay.screen("NEOXFishingBar", 6)
		local Frame = Instance.new("Frame")

		Frame.Name = "Bar"
		Frame.AnchorPoint = Vector2.new(0.5, 1)
		Frame.Position = UDim2.new(0.5, 0, 1, -118)
		Frame.Size = UDim2.fromOffset(380, 46)
		Frame.BackgroundColor3 = Color3.fromRGB(18, 20, 26)
		Frame.BackgroundTransparency = 0.12
		Frame.Active = true
		Frame.Draggable = true
		t4.Overlay.round(Frame, 8, true)
		Frame.Parent = NEOXFishingBar

		local v2845 = t4.Overlay.text(Frame, Enum.Font.GothamBold, 13, Color3.fromRGB(236, 238, 245))

		v2845.Name = "Status"
		v2845.Position = UDim2.fromOffset(12, 7)
		v2845.Size = UDim2.new(0.62, -12, 0, 16)

		local v2846 = t4.Overlay.text(Frame, Enum.Font.GothamMedium, 12, Color3.fromRGB(150, 155, 170), Enum.TextXAlignment.Right)

		v2846.Name = "Right"
		v2846.Position = UDim2.new(0.62, 0, 0, 8)
		v2846.Size = UDim2.new(0.38, -12, 0, 14)

		local Frame2 = Instance.new("Frame")

		Frame2.Name = "Track"
		Frame2.BorderSizePixel = 0
		Frame2.BackgroundColor3 = Color3.fromRGB(42, 46, 58)
		Frame2.Position = UDim2.new(0, 12, 1, -15)
		Frame2.Size = UDim2.new(1, -24, 0, 5)
		t4.Overlay.round(Frame2, 3, false)
		Frame2.Parent = Frame

		local Frame3 = Instance.new("Frame")

		Frame3.Name = "Fill"
		Frame3.BorderSizePixel = 0
		Frame3.Size = UDim2.new(0, 0, 1, 0)
		t4.Overlay.round(Frame3, 3, false)
		Frame3.Parent = Frame2
		t4.FishBar.gui = NEOXFishingBar

		return NEOXFishingBar
	end
end

t4.FishBar.GREY = Color3.fromRGB(150, 155, 170)

do
	t4.FishBar.reelInfo = function()
		local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
		local ReelController = t14.ctrl("ReelController")
		local ActiveReel = ReelController and ReelController.ActiveReel
		local reel = PlayerGui and PlayerGui:FindFirstChild("reel")

		if not (reel or type(ActiveReel) ~= "table" or typeof(ActiveReel.reel) ~= "Instance") then
			reel = ActiveReel.reel
		end

		local Scale
		local reel_progress = type(ActiveReel) == "table" and typeof(ActiveReel.reel_progress) == "Instance" and ActiveReel.reel_progress or nil

		if not reel_progress then
			local bar = reel and reel:FindFirstChild("bar")

			reel_progress = bar and bar:FindFirstChild("progress")
		end

		local bar = reel_progress and reel_progress:FindFirstChild("bar")

		if bar and bar:IsA("GuiObject") then
			Scale = bar.Size.X.Scale
		end

		local Name

		if type(ActiveReel) == "table" then
			if not Scale and tonumber(ActiveReel.progress) then
				Scale = tonumber(ActiveReel.progress) / 100
			end

			local fish = ActiveReel.fish

			if typeof(fish) == "Instance" or type(fish) == "table" then
				pcall(function()
					Name = fish.Name
				end)
			end
		end

		return reel ~= nil, Scale, Name
	end
end

do
	t4.FishBar.phase = function()
		local FishBar = t4.FishBar
		local v2860 = t20.state()
		local v2861, v2862, v2863 = t4.FishBar.reelInfo()
		local v2864 = t37.powerBar()
		local key

		if t21.busyWith then
			key = "busy"
		elseif v2861 or v2860 == 8 then
			key = "reel"
		elseif t20.shaking() or v2860 == 6 then
			key = "shake"
		elseif v2860 == 7 then
			key = "bite"
		elseif v2860 == 9 then
			key = "caught"
		elseif v2860 == 5 then
			key = "wait"
		elseif v2860 == 4 then
			key = "cast"
		elseif v2860 == -1 then
			key = "norod"
		elseif v2864 then
			key = "charge"
		else
			key = "ready"
		end

		if key ~= FishBar.key then
			local now = os.clock()

			FishBar.key = key
			FishBar.since = now
			FishBar.snap = true
		end

		local v2867 = string.format("%.1fs", os.clock() - (FishBar.since or os.clock()))

		if key == "busy" then
			return "Busy: " .. t21.busyWith, 0, FishBar.GREY
		end

		if key ~= "reel" then
			if key == "shake" then
				return "Shaking  " .. v2867, 0, Color3.fromRGB(240, 200, 90)
			end

			if key == "bite" then
				return "Fish Bit! Starting The Reel", 0, Color3.fromRGB(110, 220, 150)
			end

			if key == "caught" then
				return "Caught " .. (t2.lastCatch or "a fish"), 1, Color3.fromRGB(110, 220, 150)
			end

			if key == "wait" then
				return "Waiting For A Bite  " .. v2867, 0, Color3.fromRGB(110, 170, 255)
			end

			if key == "cast" then
				return "Casting", 0, Color3.fromRGB(160, 140, 255)
			end

			if key == "charge" then
				local v2868 = math.clamp(v68(v2864, 0) / 100, 0, 1)

				return "Charging Cast  " .. math.floor(v2868 * 100 + 0.5) .. "%", v2868, Color3.fromRGB(160, 140, 255)
			end

			if key == "norod" then
				return v323("autoFish") and "Getting Your Rod Out" or "Rod Not Equipped", 0, FishBar.GREY
			end

			return v323("autoFish") and "Ready To Cast" or "Rod Out, Not Fishing", 0, FishBar.GREY
		end

		local v2869 = math.clamp(v2862 or 0, 0, 1)
		local ReelController = t14.ctrl("ReelController")
		local v2871 = ReelController and t43.preview(ReelController.ActiveReel)
		local v2872 = v2863 or ""
		local s5 = ""

		if v2871 then
			local t251 = {}

			for _, v in ipairs({
				"Shiny",
				"Sparkling",
				"Alpha"
			}) do
				if v2871.it.sub[v] then
					table.insert(t251, v)
				end
			end

			if v2871.it.sub.Mutation then
				table.insert(t251, tostring(v2871.it.sub.Mutation))
			end

			v2872 = (#t251 > 0 and table.concat(t251, " ") .. " " or "") .. v2871.it.name
			s5 = v2871.worth > 0 and "  ~" .. v76(v2871.worth) or ""
		end

		return "Reeling " .. v2872 .. s5 .. "  " .. math.floor(v2869 * 100 + 0.5) .. "%", v2869, Color3.fromRGB(110, 220, 150)
	end
end

do
	t4.FishBar.step = function()
		if not v52("fishBar") then
			if t4.FishBar.gui then
				t4.Overlay.kill(t4.FishBar)
			end

			return
		end

		local Bar = t4.FishBar.ensure():FindFirstChild("Bar")

		if not Bar then
			return
		end

		local v2878, v2879, v2880 = t4.FishBar.phase()

		if Bar.Status.Text ~= v2878 then
			Bar.Status.Text = v2878
		end

		local text = t2.caught .. " fish  |  " .. t128.perHour(t2.caught) .. "/h"

		if Bar.Right.Text ~= text then
			Bar.Right.Text = text
		end

		if t4.FishBar.snap then
			t4.FishBar.snap = false
			t4.FishBar.fill = v2879
		else
			local FishBar = t4.FishBar

			FishBar.fill += (v2879 - t4.FishBar.fill) * 0.6
		end

		local Fill = Bar.Track.Fill

		Fill.Size = UDim2.new(math.clamp(t4.FishBar.fill, 0, 1), 0, 1, 0)
		Fill.BackgroundColor3 = v2880
	end
end

t4.World = {
	gui = nil,
	huntKeys = nil,
	cache = nil,
	cacheAt = 0
}

do
	t4.World.hunts = function()
		if not t4.World.huntKeys then
			local huntKeys = {}
			local shared = ReplicatedStorage:FindFirstChild("shared")
			local modules = shared and shared:FindFirstChild("modules")
			local library = modules and modules:FindFirstChild("library")
			local fish = library and library:FindFirstChild("fish")
			local v2889 = t14.require(fish and fish:FindFirstChild("zones"), "lib:fishzones")
			local pairs_ = pairs
			local v2891 = type(v2889) == "table" and v2889 or {}

			for k, v in pairs_(v2891) do
				if type(k) == "string" and type(v) == "table" and v.IsHunt then
					huntKeys[k] = type(v.DisplayName) == "string" and v.DisplayName or k
				end
			end

			t4.World.huntKeys = huntKeys
		end

		local t252 = {}
		local t253 = {}

		for _, v in ipairs(t23.pools()) do
			local v2898 = t4.World.huntKeys[v.Name]

			if v2898 and not t253[v2898] then
				t253[v2898] = true
				table.insert(t252, v2898)
			end
		end

		return v100(t252)
	end
end

do
	t4.World.rows = function()
		local World = t4.World

		if World.cache and os.clock() - World.cacheAt < 1 then
			return World.cache
		end

		local function v2900(p339, p340)
			local v2901 = v68(t76.val(p339), 1)

			return v2901 ~= 1 and p340 .. " x" .. v2901 or nil
		end

		local t254 = {}

		for _, v in ipairs({
			{
				"luck_Server",
				"Luck"
			},
			{
				"luck_Mutation",
				"Mutation"
			},
			{
				"luck_Shiny",
				"Shiny"
			},
			{
				"multiple_XP",
				"XP"
			}
		}) do
			local v2905 = v2900(v[1], v[2])

			if v2905 then
				table.insert(t254, v2905)
			end
		end

		local v2906 = World.hunts()
		local event = t76.val("event")
		local t255 = {
			"Weather",
			table.concat(t76.activeWeathers(), ", ")
		}
		local t256 = {}
		local s6 = "Time"
		local cycle = t76.val("cycle") or "?"

		do
			local values = table.pack(s6, tostring(cycle))

			table.move(values, 1, values.n, 1, t256)
		end

		local t257 = {}
		local s7 = "Season"
		local season = t76.val("season") or "?"

		do
			local values = table.pack(s7, tostring(season))

			table.move(values, 1, values.n, 1, t257)
		end

		local t258 = {
			"Boosts",
			#t254 > 0 and table.concat(t254, "  ") or "None"
		}
		local t259 = {
			"Hunts",
			#v2906 > 0 and table.concat(v2906, ", ") or "None right now"
		}
		local cache = {
			t255,
			t256,
			t257,
			t258,
			t259
		}

		if event and tostring(event) ~= "" and tostring(event) ~= "None" then
			table.insert(cache, 4, {
				"Event",
				tostring(event)
			})
		end

		if t76.val("meteor_active") == true then
			table.insert(cache, {
				"Meteors",
				"Falling now"
			})
		end

		local now = os.clock()

		World.cache = cache
		World.cacheAt = now

		return cache
	end
end

do
	t4.World.step = function()
		if not v52("worldPanel") then
			if t4.World.gui then
				t4.Overlay.kill(t4.World)
			end

			return
		end

		if not t4.World.gui or not t4.World.gui.Parent then
			local NEOXWorldPanel = t4.Overlay.screen("NEOXWorldPanel", 5)
			local Frame = Instance.new("Frame")

			Frame.Name = "Panel"
			Frame.AnchorPoint = Vector2.new(1, 0)
			Frame.Position = UDim2.new(1, -16, 0, 70)
			Frame.Size = UDim2.fromOffset(250, 40)
			Frame.AutomaticSize = Enum.AutomaticSize.Y
			Frame.BackgroundColor3 = Color3.fromRGB(18, 20, 26)
			Frame.BackgroundTransparency = 0.12
			Frame.Active = true
			Frame.Draggable = true
			t4.Overlay.round(Frame, 8, true)

			local UIPadding = Instance.new("UIPadding")
			local uDim = UDim.new(0, 10)
			local uDim2 = UDim.new(0, 10)

			UIPadding.PaddingTop = uDim
			UIPadding.PaddingBottom = uDim2

			local uDim3 = UDim.new(0, 12)
			local uDim4 = UDim.new(0, 12)

			UIPadding.PaddingLeft = uDim3
			UIPadding.PaddingRight = uDim4
			UIPadding.Parent = Frame

			local UIListLayout = Instance.new("UIListLayout")

			UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout.Padding = UDim.new(0, 4)
			UIListLayout.Parent = Frame

			local v2929 = t4.Overlay.text(Frame, Enum.Font.GothamBold, 12, Color3.fromRGB(160, 140, 255))

			v2929.Size = UDim2.new(1, 0, 0, 16)
			v2929.Text = "THIS SERVER"
			v2929.LayoutOrder = 0
			Frame.Parent = NEOXWorldPanel
			t4.World.gui = NEOXWorldPanel
		end

		local Panel = t4.World.gui:FindFirstChild("Panel")

		if not Panel then
			return
		end

		local v2931 = t4.World.rows()

		for i = 1, 8 do
			local Frame = Panel:FindFirstChild("Row" .. i)
			local v2934 = v2931[i]

			if v2934 and not Frame then
				Frame = Instance.new("Frame")
				Frame.Name = "Row" .. i
				Frame.BackgroundTransparency = 1
				Frame.Size = UDim2.new(1, 0, 0, 16)
				Frame.AutomaticSize = Enum.AutomaticSize.Y
				Frame.LayoutOrder = i

				local v2935 = t4.Overlay.text(Frame, Enum.Font.GothamMedium, 12, Color3.fromRGB(150, 155, 170))

				v2935.Name = "K"
				v2935.Size = UDim2.fromOffset(62, 16)

				local v2936 = t4.Overlay.text(Frame, Enum.Font.GothamBold, 12, Color3.fromRGB(236, 238, 245))

				v2936.Name = "V"
				v2936.Position = UDim2.fromOffset(66, 0)
				v2936.Size = UDim2.new(1, -66, 0, 16)
				v2936.AutomaticSize = Enum.AutomaticSize.Y
				v2936.TextWrapped = true
				v2936.TextTruncate = Enum.TextTruncate.None
				Frame.Parent = Panel
			end

			if Frame then
				Frame.Visible = v2934 ~= nil

				if v2934 then
					if Frame.K.Text ~= v2934[1] then
						Frame.K.Text = v2934[1]
					end

					if Frame.V.Text ~= v2934[2] then
						Frame.V.Text = v2934[2]
					end
				end
			end
		end
	end
end

t4.Summary = {
	cur = nil,
	gui = nil,
	wasOn = false,
	last = nil
}

do
	t4.Summary.begin = function()
		t4.Summary.cur = {
			at = os.clock(),
			caught = t2.caught,
			value = t2.valueCaught or 0,
			coins = t15.coins(),
			level = t15.level(),
			best = nil,
			bestWorth = -1,
			counts = {}
		}
	end
end

t4.Summary.add = function(p341, p342, p343)
	local cur = t4.Summary.cur

	if not cur then
		return
	end

	cur.counts[p342] = (cur.counts[p342] or 0) + 1

	if cur.bestWorth < p343 then
		cur.bestWorth = p343
		cur.best = t49.label(p341) .. " (" .. p342 .. ")"
	end
end
t4.Summary.finish = function()
	local cur = t4.Summary.cur

	t4.Summary.cur = nil

	if not cur then
		return
	end

	local v2939 = t2.caught - cur.caught

	if v2939 <= 0 then
		return
	end

	local t260 = {}

	for k, count in pairs(cur.counts) do
		table.insert(t260, {
			r = k,
			n = count
		})
	end

	table.sort(t260, function(p344, p345)
		return t17.rank(p344.r) > t17.rank(p345.r)
	end)

	local t261 = {}

	for i = 1, math.min(4, #t260) do
		table.insert(t261, t260[i].r .. " " .. t260[i].n)
	end

	local v2945 = os.clock() - cur.at
	local Summary = t4.Summary
	local t262 = {
		"Time",
		v70(v2945)
	}
	local t263 = {
		"Fish Caught",
		tostring(v2939) .. "  (" .. math.floor(v2939 / math.max(v2945 / 3600, 0.01)) .. "/h)"
	}
	local t264 = {
		"Fish Value",
		v76((t2.valueCaught or 0) - cur.value) .. " coins"
	}
	local t265 = {
		"Coins Earned",
		v76(math.max(t15.coins() - cur.coins, 0))
	}
	local t266 = {
		"Levels Gained",
		tostring(math.max(t15.level() - cur.level, 0))
	}
	local t267 = {
		"Best Catch",
		cur.best or "None"
	}
	local t268 = {
		"Top Rarities",
		#t261 > 0 and table.concat(t261, "   ") or "None"
	}
	local last = {
		t262,
		t263,
		t264,
		t265,
		t266,
		t267,
		t268
	}

	Summary.last = last

	if v52("sessionSummary") then
		t4.Summary.show()
	end

	if v52("hookSummary") then
		local t269 = {}

		for _, v in ipairs(t4.Summary.last) do
			table.insert(t269, "**" .. v[1] .. ":** " .. v[2])
		end

		task.spawn(t32.send, "Fishing Session Summary", table.concat(t269, "\n"), 9133302, false)
	end
end
t4.Summary.step = function()
	local v2961 = v323("autoFish")

	if not v2961 or t4.Summary.wasOn then
		if not v2961 and t4.Summary.wasOn then
			t4.Summary.finish()
		end
	else
		t4.Summary.begin()
	end

	t4.Summary.wasOn = v2961
end
t4.Summary.show = function()
	local last = t4.Summary.last

	if not last then
		v64("Session Summary", "Fish for a bit first, then stop fishing to see a summary.", "Info")

		return
	end

	t4.Overlay.kill(t4.Summary)

	local NEOXSessionSummary = t4.Overlay.screen("NEOXSessionSummary", 9)

	t4.Summary.gui = NEOXSessionSummary

	local CanvasGroup = Instance.new("CanvasGroup")

	CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5)
	CanvasGroup.Position = UDim2.fromScale(0.5, 0.47)
	CanvasGroup.Size = UDim2.fromOffset(360, 60 + #last * 22 + 16)
	CanvasGroup.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
	CanvasGroup.BackgroundTransparency = 0.04
	CanvasGroup.GroupTransparency = 1
	t4.Overlay.round(CanvasGroup, 10, true)

	local v2965 = t4.Overlay.text(CanvasGroup, Enum.Font.GothamBold, 16, Color3.fromRGB(245, 246, 250))

	v2965.Position = UDim2.fromOffset(16, 14)
	v2965.Size = UDim2.new(1, -60, 0, 20)
	v2965.Text = "Fishing Session"

	local v2966 = t4.Overlay.text(CanvasGroup, Enum.Font.GothamMedium, 11, Color3.fromRGB(160, 140, 255))

	v2966.Position = UDim2.fromOffset(16, 34)
	v2966.Size = UDim2.new(1, -60, 0, 14)
	v2966.Text = "NEOX HUB"

	local TextButton = Instance.new("TextButton")

	TextButton.AnchorPoint = Vector2.new(1, 0)
	TextButton.Position = UDim2.new(1, -12, 0, 12)
	TextButton.Size = UDim2.fromOffset(26, 26)
	TextButton.BackgroundColor3 = Color3.fromRGB(34, 37, 47)
	TextButton.Text = "X"
	TextButton.Font = Enum.Font.GothamBold
	TextButton.TextSize = 12
	TextButton.TextColor3 = Color3.fromRGB(200, 205, 215)
	TextButton.AutoButtonColor = true
	t4.Overlay.round(TextButton, 6, false)
	TextButton.Parent = CanvasGroup
	TextButton.MouseButton1Click:Connect(function()
		t4.Overlay.kill(t4.Summary)
	end)

	for i, v in ipairs(last) do
		local v2970 = 56 + (i - 1) * 22
		local v2971 = t4.Overlay.text(CanvasGroup, Enum.Font.GothamMedium, 13, Color3.fromRGB(150, 155, 170))

		v2971.Position = UDim2.fromOffset(16, v2970)
		v2971.Size = UDim2.fromOffset(110, 18)
		v2971.Text = v[1]

		local v2972 = t4.Overlay.text(CanvasGroup, Enum.Font.GothamBold, 13, Color3.fromRGB(236, 238, 245), Enum.TextXAlignment.Right)

		v2972.Position = UDim2.fromOffset(126, v2970)
		v2972.Size = UDim2.new(1, -142, 0, 18)
		v2972.Text = v[2]
	end

	CanvasGroup.Parent = NEOXSessionSummary
	t4.Overlay.tween(CanvasGroup, 0.35, {
		GroupTransparency = 0
	})
	task.delay(25, function()
		if t4.Summary.gui == NEOXSessionSummary then
			t4.Overlay.kill(t4.Summary)
		end
	end)
end
t4.SellLog = {
	list = {},
	total = 0
}

do
	t4.SellLog.add = function(p346)
		local v2973 = math.max(v68(p346, 0), 0)
		local SellLog = t4.SellLog

		SellLog.total += v2973
		table.insert(t4.SellLog.list, 1, os.date("%H:%M") .. "  +" .. v76(v2973) .. " coins")

		while #t4.SellLog.list > 8 do
			table.remove(t4.SellLog.list)
		end
	end
end

t4.SellLog.text = function()
	if #t4.SellLog.list == 0 then
		return "No sells yet this session"
	end

	return "Total sold this session: " .. v76(t4.SellLog.total) .. " coins\n" .. table.concat(t4.SellLog.list, "\n")
end
t4.Value.sellCache = {
	at = 0,
	v = 0,
	n = 0
}

do
	t4.Value.sellable = function()
		local sellCache = t4.Value.sellCache

		if os.clock() - sellCache.at < 5 then
			return sellCache.v, sellCache.n
		end

		local n52 = 0
		local n53 = 0

		for _, v in pairs(t15.inventory()) do
			if type(v) == "table" and v.name and t17.isFish(v.name) and (type(v.sub) ~= "table" or not v.sub.Favourited) and t51.allowed(v.name) then
				local v2980 = type(v.sub) == "table" and v68(v.sub.Stack, 1) or 1

				n52 += t4.Value.of(v) * v2980
				n53 += v2980
			end
		end

		sellCache.at = os.clock()
		sellCache.v = n52
		sellCache.n = n53

		return n52, n53
	end
end

t4.Value.sellText = function()
	local v2981, v2982 = t4.Value.sellable()
	local n54 = 0

	for _, v in pairs(t15.inventory()) do
		if type(v) == "table" and v.name and t17.isFish(v.name) and (type(v.sub) == "table" and v.sub.Favourited or not t51.allowed(v.name)) then
			n54 += type(v.sub) == "table" and v68(v.sub.Stack, 1) or 1
		end
	end

	return "If you sell now: about " .. v76(v2981) .. " coins for " .. v2982 .. " fish\nKept safe (favourites and rarities you don't sell): " .. n54 .. " fish"
end

do
	t105.priceText = function()
		local t270 = {}

		for _, v in pairs(t105.items()) do
			table.insert(t270, v)
		end

		if #t270 == 0 then
			return "No shops loaded. Go near a shop and this list fills in by itself."
		end

		table.sort(t270, function(p347, p348)
			return v68(p347.price, math.huge) < v68(p348.price, math.huge)
		end)

		local v2989 = t15.coins() - math.max(v68(t3.coinReserve, 0), 0)
		local rods = t14.lib("rods") or {}
		local t271 = {}

		for i = 1, math.min(#t270, 25) do
			local v2993 = t270[i]
			local v2994 = v68(v2993.price, 0)
			local v2995 = v2994 > 0 and math.floor(math.max(v2989, 0) / v2994) or 0
			local v2996 = rods[v2993.name] and " [Rod]" or ""
			local v2997 = rods[v2993.name] and table.find(t15.ownedRods(), v2993.name) and "  (Owned)" or ""
			local insert = table.insert
			local v2999 = t271
			local name = v2993.name
			local v3001 = v2994 > 0 and v76(v2994) .. " coins" or "?"
			local v3002 = v2997 ~= "" and v2997

			if not v3002 then
				v3002 = v2995 > 0

				if v3002 then
					v3002 = "  (can buy " .. (v2995 > 999 and "999+" or v2995) .. ")"
				end

				v3002 = v3002 or "  (can't afford)"
			end

			insert(v2999, name .. v2996 .. "  " .. v3001 .. v3002)
		end

		if #t270 > 25 then
			table.insert(t271, "...and " .. #t270 - 25 .. " more")
		end

		return table.concat(t271, "\n")
	end
end

t105.autoRodsStep = function()
	if v52("autoBuyRods") then
		if not (t21.busyWith or t20.reeling() or t20.shaking()) then
			if v65("autobuyrods", 60) then
				return
			end

			local v3003 = t105.allRods()

			if v3003 > 0 then
				v64("Shop", "Bought " .. v3003 .. " new rod(s).", "Success")
			end

			return
		end
	end
end
t4.World.isEventPool = function(p349)
	t4.World.hunts()

	if t4.World.huntKeys and t4.World.huntKeys[p349] then
		return true
	end

	return t78.isEventPool ~= nil and t78.isEventPool(p349) == true
end

do
	t4.World.label = function(p350)
		t4.World.hunts()

		return t4.World.huntKeys and t4.World.huntKeys[p350] or p350
	end
end

t4.HuntGo = {
	pool = nil,
	note = "Off"
}
t4.HuntGo.snapshot = function()
	local t272 = {}

	for _, v in ipairs(t23.pools()) do
		if t4.World.isEventPool(v.Name) then
			t272[v] = true
		end
	end

	return t272
end

do
	t4.HuntGo.watch = function(p351, p352)
		local now = os.clock()
		local v3008

		while true do
			if not (os.clock() - now < 12) or not t2.alive then
				return
			end

			local v3009 = v82()

			v3008 = nil

			local v3010

			for _, v in ipairs(t23.pools()) do
				if not p351[v] and t4.World.isEventPool(v.Name) then
					local Magnitude = v3009 and (v.Position - v3009.Position).Magnitude or 0

					if not v3010 or Magnitude < v3010 then
						v3008 = v
						v3010 = Magnitude
					end
				end
			end

			if not v3008 then
				task.wait(0.5)

				continue
			end

			break
		end

		t4.HuntGo.pool = v3008
		t4.HuntGo.note = "Fishing in the " .. t4.World.label(v3008.Name) .. " from your " .. tostring(p352)
		t8.add(t4.HuntGo.note, "huntgo" .. tostring(os.clock()))
		t4.HuntGo.step()
	end
end

t4.HuntGo.step = function()
	local pool = t4.HuntGo.pool

	if not pool then
		return
	end

	if not pool.Parent then
		t4.HuntGo.pool = nil
		t4.HuntGo.note = "The hunt ended"
		t127.clear()

		if t22.pos and v52("useSpot") then
			t22.back()
		end

		return
	end

	if t21.busyWith or t20.reeling() or t20.shaking() then
		return
	end

	local v3015 = v82()
	local v3016 = t21.ground(Vector3.new(pool.Position.X, pool.Position.Y + pool.Size.Y / 2, pool.Position.Z), 5)
	local Magnitude = v3015 and Vector3.new(v3015.Position.X - v3016.X, 0, v3015.Position.Z - v3016.Z).Magnitude or math.huge

	if math.max(math.min(pool.Size.X, pool.Size.Z) / 2, 10) < Magnitude then
		t14.fire("RE/FishingRod/Reset")
		t127.platform(v3016)
		t21.tp(v3016)
	end
end
t4.Away = {}
t4.Away.active = function()
	if t127.target and t127.target.Parent then
		return true
	end

	if t35.zone then
		return true
	end

	return t4.HuntGo.pool ~= nil and t4.HuntGo.pool.Parent ~= nil
end
t4.Hold = {
	names = nil
}
t4.Hold.seen = setmetatable({}, {
	__mode = "k"
})
t4.Hold.blocked = function()
	if t4.Factory and t4.Factory.cur then
		return "Mutation Factory"
	end

	for _, v in ipairs({
		{
			"HarpoonMinigameController",
			"ActiveMinigame"
		},
		{
			"StabController",
			"ActiveReel"
		}
	}) do
		local v3020 = t14.ctrl(v[1])
		local v3021 = type(v3020) == "table" and v3020[v[2]] or nil

		if type(v3021) ~= "table" or v3021.mock or v3021.active == false then
			continue
		end

		t4.Hold.seen[v3021] = t4.Hold.seen[v3021] or os.clock()

		if os.clock() - t4.Hold.seen[v3021] < 90 then
			return "harpoon or spear"
		end
	end

	local v3022 = v81()

	if not v3022 then
		return nil
	end

	if not t4.Hold.names then
		local names = {}

		for _, v in ipairs({
			"harpoonGuns",
			"spears"
		}) do
			for _, v2 in ipairs(t89.libNames(v)) do
				names[v2] = true
			end
		end

		t4.Hold.names = names
	end

	for _, child in ipairs(v3022:GetChildren()) do
		if not child:IsA("Tool") or t20.isRod(child) then
			continue
		end

		if t4.Hold.names[child.Name] then
			return child.Name
		end

		if child.Name:lower():find("harpoon", 1, true) then
			return child.Name
		end

		if child.Name:lower():find("spear", 1, true) then
			return child.Name
		end
	end

	return nil
end

do
	t4.QuestAuto.trackedIds = function()
		local QuestAuto = t4.QuestAuto

		if QuestAuto.trackCache then
			if os.clock() - (QuestAuto.trackAt or 0) < 5 then
				return QuestAuto.trackCache
			end
		end

		local trackCache = {}
		local v3032 = QuestAuto.qs()

		if type(v3032) == "table" and type(v3032.GetTrackedQuests) == "function" then
			local v3033, v3034 = t4.timed(2, v3032.GetTrackedQuests, v3032, LocalPlayer)
			local ipairs_ = ipairs
			local v3036 = v3033 and type(v3034) == "table" and v3034 or {}

			for _, v in ipairs_(v3036) do
				if type(v) == "table" and v.Id then
					trackCache[v.Id] = true
				end
			end
		end

		local now = os.clock()

		QuestAuto.trackCache = trackCache
		QuestAuto.trackAt = now

		return trackCache
	end
end

t4.Rush = {
	note = "Off",
	id = "Fischmas26_OrnamentRush"
}
t4.Rush.state = function()
	local v3040 = t4.QuestAuto.qs()

	if type(v3040) ~= "table" then
		return "unknown"
	end

	local v3041, v3042 = t4.timed(1.5, v3040.GetQuestInstance, v3040, LocalPlayer, t4.Rush.id)

	if not v3041 or not v3042 then
		return "none"
	end

	local v3043, v3044 = t4.timed(1.5, v3040.GetActiveObjectives, v3040, LocalPlayer, t4.Rush.id)

	if v3043 and type(v3044) == "table" and #v3044 == 0 then
		return "done"
	end

	return "active"
end

do
	local function santa()
		local v3046 = v1308("OrnamentRushSanta")[1]

		return v3046, v3046 and v3046:FindFirstChildWhichIsA("ProximityPrompt", true)
	end

	t4.Rush.santa = santa
end

do
	local function step()
		if not v52("autoRush") then
			t4.Rush.note = "Off"

			return
		end

		if t21.busyWith or t20.reeling() or t20.shaking() or v65("rush", 4) then
			return
		end

		local v3048 = t4.Rush.state()
		local v3049, v3050 = t4.Rush.santa()

		if v3048 == "none" or v3048 == "done" then
			if not v3049 or not v3050 or not v3050.Enabled then
				t4.Rush.note = v3049 and "Waiting for Santa to have a rush for you" or "Santa's sleigh isn't here right now, it shows up during the Fischmas event"

				return
			end

			t4.Ornaments.fire(v3049, v3050)
			t4.Rush.note = v3048 == "done" and "Gave Santa his ornaments" or "Took an Ornament Rush from Santa"
			t8.add(t4.Rush.note, "rush" .. os.time())

			return
		end

		t4.Rush.note = "Fishing up Santa's ornaments (" .. t138.count("Santa's Ornament") .. " found). Keep Start Fishing on."

		local v3051 = v1308("OrnamentRushSleigh")[1]
		local attribute = v3051 and v3051:GetAttribute("Landing")

		if not (typeof(attribute) ~= "CFrame" or v65("rushgo", 60)) then
			local v3053 = v82()

			if v3053 and (v3053.Position - attribute.Position).Magnitude > 150 then
				local v3054 = t35.findWater(attribute.Position)

				if v3054 then
					t21.tp(v3054 + Vector3.new(0, 3.5, 0))
					t22.save()
				end
			end
		end

		if not v52("autoFish") then
			t3.autoFish = true
			t3.autoShake = true
			t3.autoReel = true
			pcall(function()
				t5.els.AutoFish:Set(true)
			end)
		end
	end

	t4.Rush.step = step
end

t4.Pets = {
	note = "Off",
	marks = setmetatable({}, {
		__mode = "k"
	})
}
t4.Pets.isOwned = function(p353)
	for _, player in ipairs(Players:GetPlayers()) do
		local Character = player.Character
		local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

		if Character and p353:IsDescendantOf(Character) then
			return true
		end

		local v3059 = t21.posOf(p353)

		if HumanoidRootPart and v3059 and (HumanoidRootPart.Position - v3059).Magnitude < 14 then
			return true
		end
	end

	return false
end

do
	t4.Pets.wild = function(p354)
		local companions = t14.lib("companions") or {}
		local t273 = {}

		for _, v in ipairs(v1308("CompanionInteractionPrompt")) do
			local Model = v:FindFirstAncestorOfClass("Model")

			while Model and Model.Parent do
				if Model.Parent:IsA("Model") and not companions[Model.Name] then
					Model = Model.Parent

					continue
				end

				break
			end

			if Model and companions[Model.Name] and (not p354 or Model.Name == p354) and not t4.Pets.isOwned(Model) then
				table.insert(t273, {
					model = Model,
					prompt = v
				})
			end
		end

		if #t273 == 0 then
			for k in pairs(companions) do
				if type(k) == "string" and (not p354 or k == p354) then
					for _, child in ipairs(workspace:GetChildren()) do
						if child.Name == k and child:IsA("Model") and not t4.Pets.isOwned(child) then
							table.insert(t273, {
								model = child,
								prompt = child:FindFirstChildWhichIsA("ProximityPrompt", true)
							})
						end
					end
				end
			end
		end

		return t273
	end
end

do
	t4.Pets.hint = function(p355)
		local companions = t14.lib("companions") or {}
		local v3069 = type(p355) == "string" and companions[p355]

		if type(v3069) ~= "table" then
			return "Pick a companion to see where to find it."
		end

		local v3070 = table.find(t89.owned("Companions"), p355) and "You already own this one." or "You don't own this one yet."

		return tostring(v3069.Hint or "No hint from the game.") .. "\nFrom: " .. tostring(v3069.From or "?") .. "\n" .. v3070
	end
end

t4.Pets.grab = function(p356)
	local v3071 = t21.posOf(p356.model)

	if not v3071 then
		return false
	end

	t21.busyWith = "going to a companion"
	t14.fire("RE/FishingRod/Reset")
	pcall(function()
		v84():UnequipTools()
	end)
	t21.tp(v3071 + Vector3.new(0, 4, 3))
	task.wait(0.6)

	local prompt = p356.prompt

	if prompt and prompt.Parent and type(fireproximityprompt) == "function" then
		for i = 1, 3 do
			pcall(fireproximityprompt, prompt)
			task.wait(0.4)
		end
	end

	t21.busyWith = nil

	return true
end
t4.Pets.step = function()
	if not v52("autoPets") then
		t4.Pets.note = "Off"

		return
	end

	if t21.busyWith or t20.reeling() or t20.shaking() or v65("pets", 4) then
		return
	end

	local petPick = type(t3.petPick) == "string" and t3.petPick ~= "" and t3.petPick or nil

	for _, v in ipairs(t4.Pets.wild(petPick)) do
		if v65("pet:" .. v.model:GetDebugId(), 30) then
			continue
		end

		t4.Pets.grab(v)
		t4.Pets.note = "Went to a wild " .. v.model.Name .. " and interacted with it"
		t8.add(t4.Pets.note, "pet" .. tostring(os.clock()))

		return
	end

	t4.Pets.note = "No wild companions loaded nearby. Go to where the hint says, it grabs them when they show up."
end

do
	t4.Pets.espStep = function()
		local t274 = {}

		if v52("petEsp") then
			for _, v in ipairs(t4.Pets.wild(nil)) do
				t274[v.model] = true

				if not t4.Pets.marks[v.model] or not t4.Pets.marks[v.model].Parent then
					local Highlight = Instance.new("Highlight")

					Highlight.Name = "NEOXPet"
					Highlight.FillColor = Color3.fromRGB(120, 230, 160)
					Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
					Highlight.FillTransparency = 0.5
					Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					Highlight.Adornee = v.model
					Highlight.Parent = v.model
					t4.Pets.marks[v.model] = Highlight
				end
			end
		end

		for k, mark in pairs(t4.Pets.marks) do
			if not t274[k] then
				pcall(function()
					mark:Destroy()
				end)
				t4.Pets.marks[k] = nil
			end
		end
	end
end

t4.Boosts = {
	last = nil,
	note = "Off"
}

do
	t4.Boosts.snapshot = function()
		local t275 = {}

		for _, v in ipairs({
			{
				"luck_Server",
				"Server Luck"
			},
			{
				"luck_Mutation",
				"Mutation Luck"
			},
			{
				"luck_Shiny",
				"Shiny Luck"
			},
			{
				"multiple_XP",
				"XP"
			}
		}) do
			local v3086 = v68(t76.val(v[1]), 1)

			if v3086 ~= 1 then
				t275[v[2]] = v3086
			end
		end

		for _, v in ipairs(t4.World.hunts()) do
			t275["Hunt: " .. v] = true
		end

		return t275
	end
end

do
	t4.Boosts.active = function()
		local v3089 = t4.Boosts.snapshot()

		return next(v3089) ~= nil, v3089
	end
end

do
	t4.Boosts.step = function()
		local v3090 = t4.Boosts.snapshot()
		local last = t4.Boosts.last

		t4.Boosts.last = v3090

		if not last or not v52("boostAlerts") then
			t4.Boosts.note = v52("boostAlerts") and "Watching for boosts and hunts" or "Off"

			return
		end

		for k, v in pairs(v3090) do
			if last[k] == nil then
				local v3094 = type(v) == "number" and k .. " x" .. v .. " just started" or k:gsub("^Hunt: ", "") .. " hunt just showed up"

				v64("Boost Alert", v3094, "Success")
				t8.add(v3094, "boostalert" .. tostring(os.clock()))
				t4.Boosts.note = v3094 .. " (" .. os.date("%H:%M") .. ")"

				if v52("boostHook") then
					task.spawn(t32.send, "Boost Alert", v3094 .. "\nServer: " .. game.JobId, 16096779, true)
				end
			end
		end
	end
end

t4.Luck = {
	note = "Off"
}

do
	t4.Luck.step = function()
		if not v52("luckStack") then
			t4.Luck.note = "Off"

			return
		end

		local luckItems = type(t3.luckItems) == "table" and t3.luckItems or {}

		if next(luckItems) == nil then
			t4.Luck.note = "Pick the items to use first"

			return
		end

		local v3096, v3097 = t4.Boosts.active()

		if not v3096 then
			t4.Luck.note = "Waiting for a server boost or a hunt"

			return
		end

		if t21.busyWith or t20.reeling() or t20.shaking() or v65("luckstack", 5) then
			return
		end

		local v3098 = math.max(v68(t3.luckMins, 15), 1) * 60

		for k in pairs(luckItems) do
			if v65("luck:" .. k, v3098) then
				continue
			end

			if not t4.Use.item(k) then
				t2.tried["luck:" .. k] = os.clock() - v3098 + 60

				continue
			end

			local key = next(v3097)

			t4.Luck.note = "Used " .. k .. " during " .. tostring(key) .. " (" .. os.date("%H:%M") .. ")"
			t8.add(t4.Luck.note, "luckuse" .. k .. os.time())

			return
		end

		t4.Luck.note = "Boost is on, your items are used (they're used again every " .. math.floor(v3098 / 60) .. " minutes)"
	end
end

t4.Sell2 = {}
t4.Sell2.at = function(p357, p358, p359)
	if t21.busyWith then
		return false, "Busy"
	end

	if not p357 then
		return false, "Couldn't find the " .. p359 .. ", go closer to it"
	end

	t21.busyWith = "selling"

	local v3101 = v82()
	local CFrame_ = v3101 and v3101.CFrame
	local v3103 = t15.coins()

	t14.fire("RE/FishingRod/Reset")
	t23.goNpc(p357)
	task.wait(0.8)

	local v3104, v3105 = t14.invoke(p358, 15)

	task.wait(0.5)

	if CFrame_ then
		t21.tp(CFrame_.Position)
	end

	t21.busyWith = nil

	local v3106 = t15.coins() - v3103

	return v3104 and v3105 ~= false, v3106 > 0 and "Earned " .. v76(v3106) .. " coins" or "Done"
end
t4.Sell2.held = function()
	return t4.Sell2.at(t23.npc("Merchants") or t23.npc(nil, "Merchant"), "Sell", "merchant")
end
t4.Sell2.storage = function()
	return t4.Sell2.at(t23.npc("Merchants") or t23.npc(nil, "Merchant"), "SellAllStorage", "merchant")
end

do
	t4.Sell2.shady = function()
		return t4.Sell2.at(t23.npc(nil, "Shady"), "ShadySellAll", "Shady merchant")
	end
end

t4.BM = {
	items = nil,
	hooked = false,
	note = "Open the Black Market once so the hub can see what it sells",
	bought = 0
}

do
	t4.BM.hook = function()
		if t4.BM.hooked then
			return
		end

		local ReplicateItems = t14.net("RE/BlackMarket/ReplicateItems")

		if not ReplicateItems then
			return
		end

		t4.BM.hooked = true
		v55(ReplicateItems.OnClientEvent, function(p360, p361)
			if type(p361) == "table" then
				t4.BM.items = p361
				t4.BM.note = "Black Market loaded at " .. os.date("%H:%M")
			end
		end)
	end
end

t4.BM.list = function()
	local t276 = {}
	local items = type(t4.BM.items) == "table" and t4.BM.items or {}

	for k, item in pairs(items) do
		if type(item) == "table" then
			for k2, v in pairs(item) do
				if type(v) == "table" then
					table.insert(t276, {
						slot = k,
						name = tostring(v.displayName or k2),
						price = v68(v.price, 0),
						amount = v68(v.amount, 1),
						locked = v.locked == true,
						expired = v.expired == true
					})
				end
			end
		end
	end

	table.sort(t276, function(p362, p363)
		return p362.price < p363.price
	end)

	return t276
end
t4.BM.text = function()
	t4.BM.hook()

	local v3114 = t4.BM.list()

	if #v3114 == 0 then
		return t4.BM.note
	end

	local t277 = {}

	for _, v in ipairs(v3114) do
		table.insert(t277, v.name .. "  " .. (v.locked and "coming soon" or v.expired and "ended" or v.amount <= 0 and "sold out" or v76(v.price) .. " coins"))
	end

	return table.concat(t277, "\n")
end
t4.BM.step = function()
	t4.BM.hook()

	if not v52("bmAuto") then
		return
	end

	if v65("bmbuy", 3) then
		return
	end

	local t278 = {}
	local bmWant = t3.bmWant or ""

	for match in tostring(bmWant):gmatch("[^,]+") do
		local v3121 = match:gsub("^%s+", ""):gsub("%s+$", ""):lower()

		if v3121 ~= "" then
			table.insert(t278, v3121)
		end
	end

	if #t278 == 0 then
		t4.BM.note = "Type the items you want first"

		return
	end

	local v3122 = t15.coins() - math.max(v68(t3.coinReserve, 0), 0)

	for _, v in ipairs(t4.BM.list()) do
		if v.locked or v.expired or not (v.amount > 0) or not (v.price > 0) or not (v.price <= v3122) or v65("bm:" .. tostring(v.slot), 10) then
			continue
		end

		local v3125 = v.name:lower()

		for _, v2 in ipairs(t278) do
			if not v3125:find(v2, 1, true) then
				continue
			end

			t14.fire("RE/BlackMarket/Purchase", v.slot)

			local BM = t4.BM

			BM.bought += 1
			t4.BM.note = "Bought " .. v.name .. " for " .. v76(v.price) .. " (" .. t4.BM.bought .. " this session)"
			t8.add(t4.BM.note, "bm" .. tostring(os.clock()))

			return
		end
	end
end
t4.Daily2 = {}

do
	t4.Daily2.step = function()
		if v52("autoAdvent") then
			if not v65("advent", 1800) then
				for i = 1, 25 do
					t14.fire("RE/AdventCalendar/SelectDay", i)
				end

				t8.add("Tried to claim the Advent Calendar", "advent" .. os.date("%d%H"))
			end
		end

		if v52("autoSeal") and not v65("sealfeed", 45) then
			t14.fire("RE/Companion/SillySeal/Feed")
		end
	end
end

t4.BaitX = {
	last = nil,
	note = "Off"
}

do
	t4.BaitX.step = function()
		local v3130 = t15.baitName()
		local v3131 = v3130 == "None" or v3130 == "" or not table.find(t15.ownedBaits(), v3130)

		if v52("baitWarn") and v3131 and t4.BaitX.last and t4.BaitX.last ~= "None" and t4.BaitX.last ~= v3130 then
			v64("Bait", "You ran out of " .. t4.BaitX.last .. ".", "Warning")
			t8.add("Ran out of " .. t4.BaitX.last, "baitout" .. os.time())

			if v52("hookCatch") or v52("hookSell") then
				task.spawn(t32.send, "Out Of Bait", "You ran out of **" .. t4.BaitX.last .. "**", 15680580, false)
			end
		end

		t4.BaitX.last = v3130

		if not v52("baitCycleOn") then
			t4.BaitX.note = "Off"

			return
		end

		local baitCycle = type(t3.baitCycle) == "table" and t3.baitCycle or {}

		if not v3131 and baitCycle[v3130] then
			t4.BaitX.note = "Using " .. v3130

			return
		end

		if not t20.reeling() then
			if not v65("baitcycle", 4) then
				local v3133 = v96(t15.ownedBaits())

				local function v3134()
					local t279 = {}

					for k in pairs(baitCycle) do
						table.insert(t279, k)
					end

					return t279
				end

				for _, v in ipairs(v100(v3134())) do
					if not v3133[v] then
						continue
					end

					t14.fire("RE/Bait/Equip", v)
					t4.BaitX.note = "Switched to " .. v
					t8.add(t4.BaitX.note, "baitcyc" .. v .. os.time())

					return
				end

				t4.BaitX.note = "None of your picked baits are left"

				return
			end
		end
	end
end

t4.Phys = {
	grav = nil,
	hip = nil,
	anims = nil
}
t4.Phys.step = function()
	if v52("gravityOn") then
		t4.Phys.grav = t4.Phys.grav or workspace.Gravity
		workspace.Gravity = math.clamp(v68(t3.gravity, 196), 5, 400)
	elseif t4.Phys.grav then
		workspace.Gravity = t4.Phys.grav
		t4.Phys.grav = nil
	end

	local v3139 = v84()

	if v3139 then
		if v52("hipOn") then
			t4.Phys.hip = t4.Phys.hip or v3139.HipHeight
			v3139.HipHeight = math.clamp(v68(t3.hip, 2), 0, 50)
		elseif t4.Phys.hip then
			v3139.HipHeight = t4.Phys.hip
			t4.Phys.hip = nil
		end
	end

	local v3140 = v81()
	local Animate = v3140 and v3140:FindFirstChild("Animate")

	if Animate and Animate:IsA("LocalScript") then
		if v52("noAnims") then
			if t4.Phys.anims == nil then
				t4.Phys.anims = Animate.Disabled
			end

			Animate.Disabled = true

			if v3139 and not v65("stopanims", 2) then
				for _, v in ipairs(v3139:GetPlayingAnimationTracks()) do
					pcall(v.Stop, v, 0)
				end
			end
		elseif t4.Phys.anims ~= nil then
			Animate.Disabled = t4.Phys.anims
			t4.Phys.anims = nil
		end
	end
end
t4.Menus = {}
t4.Menus.LIST = {
	{
		"Daily Shop",
		"ui",
		"DailyShop",
		"Toggle",
		true
	},
	{
		"Black Market",
		"ui",
		"BlackMarketController",
		"Toggle",
		true
	},
	{
		"Kaito's Shop",
		"ctrl",
		"KaitosShopController",
		"Toggle",
		true
	},
	{
		"Storage",
		"ui",
		"Storage",
		"open",
		false
	},
	{
		"Totem Crafting",
		"ui",
		"TotemCrafting",
		"toggle",
		false,
		true
	},
	{
		"Event Appraise",
		"ui",
		"EventAppraise",
		"Toggle",
		true
	},
	{
		"Charms",
		"ui",
		"CharmMenu",
		"open",
		false
	},
	{
		"Rod Journal",
		"ui",
		"FischersJournal",
		"open",
		false
	}
}

do
	t4.Menus.open = function(p364)
		local client = ReplicatedStorage:FindFirstChild("client")
		local ui

		if p364[2] == "ui" then
			local modules = client and client:FindFirstChild("modules")

			ui = modules and modules:FindFirstChild("ui")
		else
			ui = client and client:FindFirstChild("legacyControllers")
		end

		local v3147 = t14.require(ui and ui:FindFirstChild(p364[3]), "menu:" .. p364[3])

		if type(v3147) ~= "table" or type(v3147[p364[4]]) ~= "function" then
			return false
		end

		local ok

		if p364[5] then
			ok = pcall(v3147[p364[4]], v3147, true)
		elseif p364[6] then
			ok = pcall(v3147[p364[4]], true)
		else
			ok = pcall(v3147[p364[4]])
		end

		return ok
	end
end

t4.Kaito = {
	state = nil,
	at = 0,
	note = "Off",
	bought = 0
}
t4.Kaito.fetch = function(p365)
	local Kaito = t4.Kaito

	if not p365 and Kaito.state and os.clock() - Kaito.at < 20 then
		return Kaito.state
	end

	local GetState, v3151 = t14.invoke("RF/KaitosShop/GetState", 6)

	if GetState and type(v3151) == "table" then
		local now = os.clock()

		Kaito.state = v3151
		Kaito.at = now
	end

	return Kaito.state
end

do
	t4.Kaito.list = function()
		local v3153 = t4.Kaito.fetch()
		local t280 = {}
		local Items = type(v3153) == "table" and type(v3153.Items) == "table" and v3153.Items or {}

		for k, Item in pairs(Items) do
			if type(Item) == "table" then
				table.insert(t280, {
					id = k,
					name = tostring(Item.displayName or Item.name or k),
					price = v68(Item.price, 0),
					left = v68(Item.remaining, 0)
				})
			end
		end

		table.sort(t280, function(p366, p367)
			return p366.price < p367.price
		end)

		return t280
	end
end

do
	t4.Kaito.text = function()
		local v3158 = t4.Kaito.list()

		if #v3158 == 0 then
			return "Couldn't load Kaito's Shop yet. It's at Skycrest, it loads by itself once the game lets it."
		end

		local t281 = {}

		for _, v in ipairs(v3158) do
			table.insert(t281, v.name .. "  " .. v76(v.price) .. " C$  " .. (v.left > 0 and "x" .. v.left .. " left" or "sold out"))
		end

		local state = t4.Kaito.state

		if type(state) == "table" then
			if tonumber(state.ExpiresAt) then
				table.insert(t281, "Restocks in " .. v70(math.max(tonumber(state.ExpiresAt) - DateTime.now().UnixTimestamp, 0)))
			end
		end

		return table.concat(t281, "\n")
	end
end

do
	t4.Kaito.step = function()
		if not v52("kaitoAuto") then
			t4.Kaito.note = "Off"

			return
		end

		if v65("kaito", 8) then
			return
		end

		local t282 = {}
		local kaitoWant = t3.kaitoWant or ""

		for match in tostring(kaitoWant):gmatch("[^,]+") do
			local v3166 = match:gsub("^%s+", ""):gsub("%s+$", ""):lower()

			if v3166 ~= "" then
				table.insert(t282, v3166)
			end
		end

		if #t282 == 0 then
			t4.Kaito.note = "Type the items you want first"

			return
		end

		local v3167 = t15.coins() - math.max(v68(t3.coinReserve, 0), 0)

		for _, v in ipairs(t4.Kaito.list()) do
			if v.left > 0 and v.price > 0 and v.price <= v3167 then
				local v3170 = v.name:lower()

				for _, v2 in ipairs(t282) do
					if not v3170:find(v2, 1, true) then
						continue
					end

					local v3173 = math.max(math.min(v.left, math.floor(v3167 / v.price)), 1)
					local Purchase, v3175 = t14.invoke("RF/KaitosShop/Purchase", 10, v.id, v3173)

					if Purchase and type(v3175) == "table" then
						local Kaito = t4.Kaito
						local Kaito2 = t4.Kaito
						local now = os.clock()

						Kaito.state = v3175
						Kaito2.at = now

						local Kaito3 = t4.Kaito

						Kaito3.bought += v3173
						t4.Kaito.note = "Bought " .. v3173 .. "x " .. v.name .. " (" .. t4.Kaito.bought .. " this session)"
						t8.add(t4.Kaito.note, "kaito" .. tostring(os.clock()))
					else
						t4.Kaito.note = "Kaito didn't sell it, you may need to be at Skycrest"
					end

					return
				end
			end
		end

		t4.Kaito.note = "Watching Kaito's Shop for your items"
	end
end

t4.Spoof = {
	orig = setmetatable({}, {
		__mode = "k"
	}),
	last = setmetatable({}, {
		__mode = "k"
	}),
	labels = {},
	labelsAt = 0
}
t4.Spoof.collect = function()
	local Spoof = t4.Spoof

	if os.clock() - Spoof.labelsAt < 4 then
		return Spoof.labels
	end

	Spoof.labelsAt = os.clock()

	local labels = {}
	local v3182 = v81()
	local descendants = v3182 and v3182:GetDescendants() or {}

	for _, descendant in ipairs(descendants) do
		if descendant:IsA("TextLabel") then
			table.insert(labels, descendant)
		end
	end

	local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
	local hud = PlayerGui and PlayerGui:FindFirstChild("hud")
	local descendants2 = hud and hud:GetDescendants() or {}

	for _, v in ipairs(descendants2) do
		if v:IsA("TextLabel") then
			table.insert(labels, v)
		end
	end

	Spoof.labels = labels

	return labels
end
t4.Spoof.esc = function(p368)
	return (tostring(p368):gsub("[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0"))
end

do
	t4.Spoof.commas = function(p369)
		return (tostring(math.floor(p369)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
	end
end

do
	t4.Spoof.transform = function(p370)
		local v3191 = p370
		local v3192 = tostring(t3.spoofName or "")

		if v3192 ~= "" then
			local gsub = v3191.gsub
			local v3194 = t4.Spoof.esc(LocalPlayer.DisplayName)
			local v3195 = v3192:gsub("%%", "%%%%")

			v3191 = gsub(v3191, v3194, v3195)

			if LocalPlayer.Name ~= LocalPlayer.DisplayName then
				local gsub2 = v3191.gsub
				local v3197 = t4.Spoof.esc(LocalPlayer.Name)
				local v3198 = v3192:gsub("%%", "%%%%")

				v3191 = gsub2(v3191, v3197, v3198)
			end
		end

		local v3199 = tostring(t3.spoofLevel or ""):gsub("[^%d]", "")

		if v3199 ~= "" then
			v3191 = v3191:gsub("([Ll][Vv][Ll]%.?%s*)[%d,]+", "%1" .. v3199):gsub("([Ll][Ee][Vv][Ee][Ll]%s*:?%s*)[%d,]+", "%1" .. v3199)
		end

		local v3200 = tostring(t3.spoofTitle or "")
		local v3201 = tostring(t15.stat("title") or "")

		if v3200 ~= "" and v3201 ~= "" and v3201 ~= "None" then
			local gsub = v3191.gsub
			local v3203 = t4.Spoof.esc(v3201)
			local v3204 = v3200:gsub("%%", "%%%%")

			v3191 = gsub(v3191, v3203, v3204)
		end

		local v3205 = tostring(t3.spoofCoins or ""):gsub("[^%d]", "")

		if v3205 ~= "" then
			local v3206 = tostring(math.floor(t15.coins()))
			local v3207 = p370:gsub("[^%d]", "")

			if #v3206 >= 2 and v3207 == v3206 then
				local v3208 = tonumber(v3205) or 0

				v3191 = v3191:gsub("%d[%d,]*", p370:find(",", 1, true) and t4.Spoof.commas(v3208) or tostring(v3208), 1)
			end
		end

		return v3191
	end
end

do
	t4.Spoof.step = function()
		local Spoof = t4.Spoof

		if not v52("spoofOn") then
			if next(Spoof.orig) then
				for k, v in pairs(Spoof.orig) do
					pcall(function()
						if k.Parent then
							if k.Text == Spoof.last[k] then
								k.Text = v
							end
						end
					end)
				end

				table.clear(Spoof.orig)
				table.clear(Spoof.last)
			end

			return
		end

		for _, v in ipairs(t4.Spoof.collect()) do
			if v.Parent then
				local Text = v.Text
				local v3215 = Spoof.last[v] ~= nil and Text == Spoof.last[v] and Spoof.orig[v] or Text
				local v3216 = t4.Spoof.transform(v3215)

				if v3216 ~= v3215 then
					Spoof.orig[v] = v3215
					Spoof.last[v] = v3216

					if Text ~= v3216 then
						v.Text = v3216
					end
				end
			end
		end
	end
end

t4.Draw = {
	ok = nil,
	players = {},
	world = {}
}

do
	t4.Draw.can = function()
		if t4.Draw.ok == nil then
			t4.Draw.ok = pcall(function()
				Drawing.new("Line"):Remove()
			end)
		end

		return t4.Draw.ok
	end
end

t4.Draw.get = function(p371, p372, p373)
	local v3217 = p371[p372]

	if not v3217 then
		v3217 = {}
		p371[p372] = v3217
	end

	if not v3217[p373] then
		local v3218 = Drawing.new(p373 == "box" and "Square" or "Line")

		v3218.Thickness = 1.5
		v3218.Transparency = 1

		if p373 == "box" then
			v3218.Filled = false
		end

		v3217[p373] = v3218
	end

	v3217.seen = true

	return v3217[p373]
end
t4.Draw.hideAll = function(p374, p375)
	for k, v in pairs(p374) do
		if p375 and v.seen then
			v.seen = false
		else
			for k2, v2 in pairs(v) do
				if k2 ~= "seen" then
					pcall(function()
						v2:Remove()
					end)
				end
			end

			p374[k] = nil
		end
	end
end
t4.Draw.origin = function(p376)
	local ViewportSize = p376.ViewportSize
	local tracerFrom = t3.tracerFrom

	if tracerFrom == "Center" then
		return Vector2.new(ViewportSize.X / 2, ViewportSize.Y / 2)
	end

	if tracerFrom == "Top" then
		return Vector2.new(ViewportSize.X / 2, 0)
	end

	if tracerFrom ~= "Mouse" then
		return Vector2.new(ViewportSize.X / 2, ViewportSize.Y)
	end

	local mouseLocation = UserInputService:GetMouseLocation()

	return Vector2.new(mouseLocation.X, mouseLocation.Y)
end

do
	t4.Draw.frame = function()
		local v3226 = v52("pTracers") or v52("pBoxes")
		local v3227 = v52("wTracers")

		if not (v3226 or v3227) then
			if next(t4.Draw.players) or next(t4.Draw.world) then
				t4.Draw.hideAll(t4.Draw.players)
				t4.Draw.hideAll(t4.Draw.world)
			end

			return
		end

		if not t4.Draw.can() then
			return
		end

		local v3228 = t4.Draw.origin(workspace.CurrentCamera)
		local v3229 = v82()
		local v3230 = v68(t3.espDist, 3000)

		if v3226 then
			for _, player in ipairs(Players:GetPlayers()) do
				local Character = player ~= LocalPlayer and player.Character
				local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

				if HumanoidRootPart and (not v3229 or (HumanoidRootPart.Position - v3229.Position).Magnitude <= v3230) then
					local v3235, v3236 = workspace.CurrentCamera:WorldToViewportPoint(HumanoidRootPart.Position)
					local color3 = Color3.fromRGB(120, 200, 255)
					local v3238 = t4.Draw.players[player]

					if v3238 then
						if v3238.line then
							if not v52("pTracers") then
								v3238.line.Visible = false
							end
						end

						if v3238.box and not v52("pBoxes") then
							v3238.box.Visible = false
						end
					end

					if v52("pTracers") then
						local v3239 = t4.Draw.get(t4.Draw.players, player, "line")

						v3239.Visible = v3236

						if v3236 then
							local vector2 = Vector2.new(v3235.X, v3235.Y)

							v3239.From = v3228
							v3239.To = vector2
							v3239.Color = color3
						end
					end

					if v52("pBoxes") then
						local v3241 = workspace.CurrentCamera:WorldToViewportPoint(HumanoidRootPart.Position + Vector3.new(0, 3, 0))
						local v3242 = math.abs(workspace.CurrentCamera:WorldToViewportPoint(HumanoidRootPart.Position - Vector3.new(0, 3.5, 0)).Y - v3241.Y)
						local v3243 = t4.Draw.get(t4.Draw.players, player, "box")

						v3243.Visible = v3236

						if v3236 then
							v3243.Size = Vector2.new(v3242 * 0.6, v3242)
							v3243.Position = Vector2.new(v3235.X - v3242 * 0.3, v3241.Y)
							v3243.Color = color3
						end
					end
				end
			end
		end

		t4.Draw.hideAll(t4.Draw.players, true)

		if v3227 then
			for k, mark in pairs(t135.marks) do
				local Parent = k.Parent and t21.posOf(k)

				if Parent then
					local v3247, v3248 = workspace.CurrentCamera:WorldToViewportPoint(Parent)
					local v3249 = t4.Draw.get(t4.Draw.world, k, "line")

					v3249.Visible = v3248

					if v3248 then
						local vector2 = Vector2.new(v3247.X, v3247.Y)

						v3249.From = v3228
						v3249.To = vector2
						v3249.Color = mark.color or Color3.fromRGB(255, 220, 120)
					end
				end
			end
		end

		t4.Draw.hideAll(t4.Draw.world, true)
	end
end

t4.DayNight = {}

do
	t4.DayNight.rod = function()
		if not v52("dayNightRods") then
			return nil
		end

		local nightRod = t55.night() and t3.nightRod or t3.dayRod

		if type(nightRod) == "string" and nightRod ~= "" and table.find(t15.ownedRods(), nightRod) then
			return nightRod
		end

		return nil
	end
end

t4.DayNight.text = function()
	if v52("dayNightRods") then
		return "It's " .. (t55.night() and "night" or "day") .. ", using " .. tostring(t4.DayNight.rod() or "your current rod")
	end

	return "Off"
end
t4.Sched = {
	note = "Off",
	started = false
}
t4.Sched.inside = function()
	local v3252 = tonumber(os.date("%H")) + tonumber(os.date("%M")) / 60
	local v3253 = v68(t3.schedStart, 22)
	local v3254 = v68(t3.schedEnd, 8)

	if v3253 == v3254 then
		return true
	end

	if v3253 < v3254 then
		return v3252 >= v3253 and v3252 < v3254
	end

	return v3252 >= v3253 or v3252 < v3254
end

do
	t4.Sched.set = function(p377)
		t3.autoFish = p377
		t3.autoShake = p377
		t3.autoReel = p377

		for _, v in ipairs({
			"StartFishing",
			"AutoFish",
			"AutoShake",
			"AutoReel"
		}) do
			pcall(function()
				if t5.els[v] then
					if t5.els[v].Value ~= p377 then
						t5.els[v]:Set(p377)
					end
				end
			end)
		end
	end
end

t4.Sched.step = function()
	if not v52("schedOn") then
		t4.Sched.note = "Off"
		t4.Sched.started = false

		return
	end

	local v3257 = t4.Sched.inside()

	local function v3258(p378)
		return string.format("%02d:00", math.floor(v68(p378, 0)) % 24)
	end

	if not v3257 or v52("autoFish") then
		if not v3257 and t4.Sched.started and v52("autoFish") then
			t4.Sched.set(false)
			t4.Sched.started = false
			t8.add("Farm Schedule: stopped fishing", "schedoff" .. os.date("%d%H"))
		end
	else
		t4.Sched.set(true)
		t4.Sched.started = true
		t8.add("Farm Schedule: started fishing", "sched" .. os.date("%d%H"))
	end

	t4.Sched.note = (v3257 and "Fishing now" or "Waiting") .. " (fishes from " .. v3258(t3.schedStart) .. " to " .. v3258(t3.schedEnd) .. " your time, it's " .. os.date("%H:%M") .. ")"
end

do
	t4.Sched.projection = function()
		local v3259 = math.max(v68(t3.projHours, 8), 1)
		local v3260 = math.max((os.clock() - t2.startClock) / 3600, 0.01)

		if v3260 < 0.05 then
			return "Farm for a few minutes first so there's something to go on."
		end

		local v3261 = t2.coinsStart and t15.coins() - t2.coinsStart or 0
		local caught = t2.caught
		local valueCaught = t2.valueCaught or 0

		return table.concat({
			"If you keep farming like this for " .. v3259 .. " hours:",
			"Fish: about " .. v76(caught / v3260 * v3259),
			"Fish value: about " .. v76(valueCaught / v3260 * v3259) .. " coins",
			"Coins earned: about " .. v76(math.max(v3261, 0) / v3260 * v3259)
		}, "\n")
	end
end

t4.Store = {
	note = "Off",
	moved = 0
}
t4.Store.step = function()
	if not v52("autoStore") then
		t4.Store.note = "Off"

		return
	end

	local v3264 = v68(t3.storeValue, 0)

	if v3264 <= 0 then
		t4.Store.note = "Set how much a fish must be worth first"

		return
	end

	if t21.busyWith or t20.reeling() or v65("store", 3) then
		return
	end

	for k, v in pairs(t15.inventory()) do
		if type(v) ~= "table" or not v.name or not t17.isFish(v.name) or v65("store:" .. tostring(k), 120) or not (v3264 <= t4.Value.of(v)) then
			continue
		end

		local v3267 = t49.label(v)

		if t14.fire("RE/Storage/RequestAddToStorage", k) then
			task.delay(1.5, function()
				if t15.inventory()[k] == nil then
					local Store = t4.Store

					Store.moved += 1
					t4.Store.note = "Moved " .. v3267 .. " to storage (" .. t4.Store.moved .. " so far)"
					t8.add(t4.Store.note, "store" .. tostring(k))
				else
					t2.tried["store:" .. tostring(k)] = os.clock() + 1800
					t4.Store.note = "Storage didn't take " .. v3267 .. ". Open your storage once, then it works"
				end
			end)
		end

		return
	end

	t4.Store.note = "Nothing worth storing right now (" .. t4.Store.moved .. " moved)"
end
t4.Weather = {
	note = "Off",
	map = nil,
	mapAt = 0
}

do
	t4.Weather.totemFor = function()
		local Weather = t4.Weather

		if Weather.map and os.clock() - Weather.mapAt < 60 then
			return Weather.map
		end

		local items = t14.lib("items") or {}
		local map = {}

		for k, item in pairs(items) do
			if type(k) == "string" and k:find("Totem") and type(item) == "table" and type(item.EquippedHint) == "string" then
				local match = item.EquippedHint:gsub("<[^>]+>", ""):match("[Ss]ummon an? (.+)$")

				if match then
					local v3275 = match:gsub("%s+$", ""):gsub("[%.!]$", "")

					map[v3275] = map[v3275] or {}
					table.insert(map[v3275], k)
				end
			end
		end

		local now = os.clock()

		Weather.map = map
		Weather.mapAt = now

		return map
	end
end

do
	t4.Weather.step = function()
		if not v52("weatherKeep") then
			t4.Weather.note = "Off"

			return
		end

		local keepWeathers = type(t3.keepWeathers) == "table" and t3.keepWeathers or {}

		if next(keepWeathers) == nil then
			t4.Weather.note = "Pick the weathers to keep first"

			return
		end

		local v3278 = t76.activeWeathers()

		for _, v in ipairs(v3278) do
			if not keepWeathers[v] then
				continue
			end

			t4.Weather.note = v .. " is up, keeping it"

			return
		end

		if t21.busyWith or t20.reeling() or t20.shaking() or v65("weatherkeep", 45) then
			return
		end

		local v3281 = v96(t55.owned())
		local v3282 = t4.Weather.totemFor()

		for k in pairs(keepWeathers) do
			local ipairs_ = ipairs
			local v3285 = v3282[k] or {}

			for _, v in ipairs_(v3285) do
				if not v3281[v] then
					continue
				end

				if t55.use(v) then
					t4.Weather.note = "Used " .. v .. " to bring back " .. k
					t8.add(t4.Weather.note, "weatherkeep" .. os.time())
					t2.tried.weatherkeep = os.clock() + 180
				end

				return
			end
		end

		t4.Weather.note = "None of your weathers are up and you have no totem that makes them"
	end
end

do
	t4.Weather.options = function()
		local t283 = {}

		for k in pairs(t4.Weather.totemFor()) do
			table.insert(t283, k)
		end

		for _, v in ipairs(t76.allWeathers()) do
			if not table.find(t283, v) then
				table.insert(t283, v)
			end
		end

		return v100(t283)
	end
end

t4.Sniper = {
	note = "Off",
	target = nil,
	until_ = 0,
	back = nil
}
t4.Sniper.step = function()
	local Sniper = t4.Sniper

	if not v52("sniperOn") then
		if Sniper.target then
			Sniper.target = nil

			if t21.busyWith == "sniping a rare fish" then
				t21.busyWith = nil
			end
		end

		Sniper.note = "Off"

		return
	end

	local sniperRarities = type(t3.sniperRarities) == "table" and t3.sniperRarities or {}

	if next(sniperRarities) == nil then
		Sniper.note = "Pick the rarities to snipe first"

		return
	end

	if Sniper.target then
		local Parent = Sniper.target.inst.Parent and t21.posOf(Sniper.target.inst)

		if Parent and os.clock() < Sniper.until_ then
			local v3295 = v82()

			if v3295 and (v3295.Position - Parent).Magnitude > 25 then
				t21.tp(Parent + Vector3.new(0, 8, 0))
			end

			Sniper.note = "Next to " .. tostring(Sniper.target.name) .. " (" .. Sniper.target.rarity .. "), " .. math.ceil(Sniper.until_ - os.clock()) .. "s left"

			return
		end

		Sniper.target = nil

		if t21.busyWith == "sniping a rare fish" then
			t21.busyWith = nil
		end

		if Sniper.back then
			t21.tp(Sniper.back)
			Sniper.back = nil
		end

		if t22.pos and v52("useSpot") then
			t22.back()
		end

		Sniper.note = "Back to fishing, watching for rare fish"

		return
	end

	if t21.busyWith or t20.reeling() or t20.shaking() then
		return
	end

	for _, v in ipairs(t122.list()) do
		if not sniperRarities[v.rarity] then
			continue
		end

		if v65("snipe:" .. v.inst:GetDebugId(), 600) then
			continue
		end

		local v3298 = t21.posOf(v.inst)
		local v3299 = v82()

		if not v3298 or not v3299 then
			continue
		end

		Sniper.target = v
		Sniper.until_ = os.clock() + math.max(v68(t3.sniperSecs, 30), 5)
		Sniper.back = v3299.Position
		t21.busyWith = "sniping a rare fish"
		t14.fire("RE/FishingRod/Reset")
		t21.tp(v3298 + Vector3.new(0, 8, 0))
		v64("Rare Fish Sniper", "Went to " .. tostring(v.name) .. " (" .. v.rarity .. ")", "Success")
		t8.add("Sniped a roaming " .. tostring(v.name) .. " (" .. v.rarity .. ")", "snipe" .. tostring(os.clock()))

		return
	end

	Sniper.note = "Watching for rare roaming fish"
end
t4.Factory = {
	note = "Off",
	cur = nil,
	tries = {},
	done = {},
	spent = 0,
	startCoins = nil,
	made = 0
}
t4.Factory.stop = function(p379)
	local Factory = t4.Factory

	Factory.cur = nil
	Factory.note = p379
	t3.factoryOn = false
	pcall(function()
		t5.els.FactoryOn:Set(false)
	end)
	v64("Mutation Factory", p379, "Info")
end
t4.Factory.pick = function()
	local Factory = t4.Factory
	local v3302 = v68(t3.factoryMin, 0)
	local v3303
	local v3304

	for k, v in pairs(t15.inventory()) do
		if type(v) == "table" and v.name and t17.isFish(v.name) and not Factory.done[k] and not t94.done(v) then
			local v3307 = t17.info(v.name)

			if type(v3307) ~= "table" or v3307.Appraisable ~= false then
				local v3308 = t4.Value.of(v)

				if v3302 <= v3308 and (not v3304 or v3304 < v3308) then
					v3303 = k
					v3304 = v3308
				end
			end
		end
	end

	return v3303
end
t4.Factory.step = function()
	local Factory = t4.Factory

	if not v52("factoryOn") then
		if Factory.cur or Factory.startCoins then
			Factory.cur = nil
			Factory.startCoins = nil
		end

		Factory.note = "Off"

		return
	end

	if v52("autoAppraise") then
		Factory.cur = nil
		Factory.note = "Turn off Auto Appraise Held Fish, the factory does the appraising itself"

		return
	end

	if t21.busyWith or t20.reeling() or t20.shaking() then
		return
	end

	if v65("factory", math.max(v68(t3.appraiseGap, 1), 0.3)) then
		return
	end

	Factory.startCoins = Factory.startCoins or t15.coins()

	local v3310 = v68(t3.appraiseBudget, 0)

	if v3310 > 0 and v3310 <= Factory.startCoins - t15.coins() then
		t4.Factory.stop("Stopped, you spent your appraise budget of " .. v76(v3310) .. " (" .. Factory.made .. " fish finished)")

		return
	end

	if v68(t3.appraiseKeep, 0) > 0 and t15.coins() < v68(t3.appraiseKeep, 0) then
		t4.Factory.stop("Stopped, you're below your appraise coin limit (" .. Factory.made .. " fish finished)")

		return
	end

	local v3311 = t15.inventory()

	if Factory.cur and type(v3311[Factory.cur]) ~= "table" then
		Factory.cur = nil
	end

	if Factory.cur then
		local v3312 = v3311[Factory.cur]

		if t94.done(v3312) then
			Factory.done[Factory.cur] = true
			Factory.made += 1
			t8.add("Mutation Factory finished " .. t49.label(v3312), "factory" .. tostring(Factory.cur))

			if v52("hookCatch") then
				task.spawn(t32.send, "Mutation Factory", "Got **" .. t49.label(v3312) .. "** worth about " .. v76(t4.Value.of(v3312)) .. " coins", 11032055, false)
			end

			Factory.cur = nil

			return
		end

		local v3313 = Factory.tries[Factory.cur] or 0

		if math.max(v68(t3.factoryTries, 30), 1) <= v3313 then
			Factory.done[Factory.cur] = true
			Factory.cur = nil

			return
		end
	end

	if not Factory.cur then
		Factory.cur = t4.Factory.pick()

		if not Factory.cur then
			Factory.note = "No more fish to work on (" .. Factory.made .. " finished this session)"

			return
		end

		Factory.tries[Factory.cur] = Factory.tries[Factory.cur] or 0
	end

	local _, v3315 = t94.held()

	if v3315 ~= Factory.cur then
		t14.fire("RE/FishingRod/Reset")
		t14.fire("RE/Backpack/Equip", Factory.cur)

		return
	end

	local v3316 = v3311[Factory.cur]
	local v3317 = t94.once()
	local tries = Factory.tries
	local cur = Factory.cur

	tries[cur] += 1
	Factory.note = "Working on " .. t49.label(v3316) .. " (try " .. Factory.tries[Factory.cur] .. "), " .. Factory.made .. " finished"

	if not v3317 then
		Factory.note = "Appraise didn't go through (needs the Appraise Anywhere pass and coins, or turn on Use The Appraiser NPC)"
	end
end
t4.XpRush = {
	note = "Off",
	active = false,
	saved = nil,
	savedUse = nil
}

do
	t4.XpRush.step = function()
		local XpRush = t4.XpRush

		if not v52("xpRush") then
			XpRush.note = "Off"

			return
		end

		local v3321 = v68(t76.val("multiple_XP"), 1)

		if v3321 > 1 and not XpRush.active then
			if t21.busyWith or t20.reeling() or t20.shaking() or v65("xprush", 60) then
				return
			end

			local useSpot = t3.useSpot

			XpRush.saved = t22.pos
			XpRush.savedUse = useSpot

			local v3323, v3324 = t4.Money.goBestXp()

			if v3323 then
				XpRush.active = true
				XpRush.note = "XP x" .. v3321 .. " is on, farming at " .. tostring(v3324)
				t8.add(XpRush.note, "xprush" .. os.time())

				if not v52("autoFish") then
					t4.Sched.set(true)
				end
			end
		elseif v3321 <= 1 and XpRush.active then
			XpRush.active = false

			local savedUse = XpRush.savedUse

			t22.pos = XpRush.saved
			t3.useSpot = savedUse

			if t22.pos then
				t22.back()
			end

			XpRush.note = "XP boost ended, back to your spot"
			t8.add(XpRush.note, "xprushend" .. os.time())
		elseif not XpRush.active then
			XpRush.note = "Waiting for an XP boost"
		end
	end
end

do
	t4.XpRush.booth = function()
		if v52("autoBooth") and not v65("booth", 120) then
			t14.fire("RE/SalesBoothService/Claim")
		end
	end
end

t4.LiveFinder = {
	URL = "https://neoxsoftworks.eu/api/fischfinder",
	list = {},
	at = 0,
	busy = false,
	note = "Loading servers...",
	sent = 0,
	joined = setmetatable({}, {
		__mode = "k"
	}),
	tried = {}
}
t4.LiveFinder.BOOSTS = {
	"Server Luck Boost",
	"Mutation Luck Boost",
	"Shiny Luck Boost",
	"XP Boost",
	"Meteor Shower"
}

do
	t4.LiveFinder.http = function(p380, p381, p382)
		local v3326 = t32.request()

		if not v3326 then
			return nil
		end

		local ok, result = pcall(v3326, {
			Url = t4.LiveFinder.URL .. p381,
			Method = p380,
			Headers = {
				["Content-Type"] = "application/json"
			},
			Body = p382 and HttpService:JSONEncode(p382) or nil
		})

		if not ok or type(result) ~= "table" then
			return nil
		end

		local v3329 = tonumber(result.StatusCode) or 0

		if v3329 < 200 or v3329 >= 300 then
			return nil
		end

		local ok2, result2 = pcall(HttpService.JSONDecode, HttpService, tostring(result.Body or ""))

		return ok2 and type(result2) == "table" and result2 or nil
	end
end

do
	t4.LiveFinder.snapshot = function()
		local t284 = {
			jobId = game.JobId,
			placeId = game.PlaceId,
			players = #Players:GetPlayers(),
			maxPlayers = Players.MaxPlayers,
			hunts = t4.World.hunts(),
			weathers = t76.activeWeathers(),
			event = tostring(t76.val("event") or ""),
			season = tostring(t76.val("season") or ""),
			cycle = tostring(t76.val("cycle") or ""),
			meteor = t76.val("meteor_active") == true,
			uptime = v68(t76.val("uptime"), 0)
		}

		t284.boosts = {
			luck = v68(t76.val("luck_Server"), 1),
			mutation = v68(t76.val("luck_Mutation"), 1),
			shiny = v68(t76.val("luck_Shiny"), 1),
			xp = v68(t76.val("multiple_XP"), 1)
		}

		return t284
	end
end

do
	t4.LiveFinder.reportStep = function()
		if game.JobId == "" or v65("ffreport", 45) then
			return
		end

		local post = t4.LiveFinder.http("POST", "/report", t4.LiveFinder.snapshot())

		if post and post.success then
			local LiveFinder = t4.LiveFinder

			LiveFinder.sent += 1
		end
	end
end

t4.LiveFinder.decode = function(p383)
	if type(p383) == "string" then
		if p383 ~= "" then
			local ok, result = pcall(HttpService.JSONDecode, HttpService, p383)

			return ok and type(result) == "table" and type(result.servers) == "table" and result or nil
		end
	end

	return nil
end

do
	t4.LiveFinder.fetch = function()
		local LiveFinder = t4.LiveFinder

		if LiveFinder.busy then
			if os.clock() - (LiveFinder.busyAt or 0) < 15 then
				return
			end
		end

		if os.clock() - (LiveFinder.triedAt or 0) < 8 then
			return
		end

		local token = {}
		local now = os.clock()
		local now2 = os.clock()

		LiveFinder.busy = true
		LiveFinder.busyAt = now
		LiveFinder.triedAt = now2
		LiveFinder.token = token

		local function v3341()
			if not LiveFinder.okAt or not (os.clock() - LiveFinder.okAt < 30) then
				LiveFinder.online = false
				LiveFinder.note = "Can't reach the NEOX server. Trying again soon."
				LiveFinder.renderKey = nil
			end
		end

		task.spawn(function()
			local v3342 = "/servers?place=" .. tostring(game.PlaceId) .. "&t=" .. tostring(math.floor(os.time()))
			local ok, result = pcall(function()
				return game:HttpGet(LiveFinder.URL .. v3342, true)
			end)
			local v3345 = ok and LiveFinder.decode(result) or nil

			if v3345 or LiveFinder.token ~= token then
				if LiveFinder.token == token then
					if v3345 then
						LiveFinder.list = v3345.servers
						LiveFinder.note = nil
						LiveFinder.online = true
						LiveFinder.okAt = os.clock()
						LiveFinder.at = os.clock()
						LiveFinder.renderKey = nil
					else
						v3341()
					end

					LiveFinder.busy = false

					return
				end
			else
				local ok2, result2 = pcall(LiveFinder.http, "GET", v3342)

				v3345 = ok2 and type(result2) == "table" and type(result2.servers) == "table" and result2 or nil

				if LiveFinder.token == token then
					if not v3345 then
						v3341()
						LiveFinder.busy = false

						return
					end

					LiveFinder.list = v3345.servers
					LiveFinder.note = nil
					LiveFinder.online = true
					LiveFinder.okAt = os.clock()
					LiveFinder.at = os.clock()
					LiveFinder.renderKey = nil
					LiveFinder.busy = false

					return
				end
			end
		end)
		task.delay(15, function()
			if LiveFinder.token == token and LiveFinder.busy then
				LiveFinder.busy = false
				LiveFinder.token = nil
				v3341()
			end
		end)
	end
end

t4.LiveFinder.q = ""
t4.LiveFinder.sort = 1
t4.LiveFinder.page = 1
t4.LiveFinder.PER = 5
t4.LiveFinder.show = {}
t4.LiveFinder.pick = {
	hunt = {},
	weather = {},
	boost = {}
}
t4.LiveFinder.expanded = {}
t4.LiveFinder.seen = {}
t4.LiveFinder.SORTS = {
	"Best Match",
	"Newest",
	"Most Boosted",
	"Most Hunts",
	"Fewest Players",
	"Most Players",
	"Fresh Server",
	"Oldest Server"
}
t4.LiveFinder.BOOST_KEYS = {
	{
		"luck",
		"Server Luck",
		"Luck"
	},
	{
		"mutation",
		"Mutation Luck",
		"Mutation"
	},
	{
		"shiny",
		"Shiny Luck",
		"Shiny"
	},
	{
		"xp",
		"XP Boost",
		"XP"
	}
}
t4.LiveFinder.COLORS = {
	hunt = Color3.fromRGB(248, 113, 113),
	boost = Color3.fromRGB(74, 222, 128),
	meteor = Color3.fromRGB(250, 204, 21),
	weather = Color3.fromRGB(96, 165, 250),
	event = Color3.fromRGB(192, 132, 252),
	none = Color3.fromRGB(139, 147, 165)
}
t4.LiveFinder.SHOWS = {
	{
		"open",
		"Not Full"
	},
	{
		"fresh",
		"Seen Under 30s"
	},
	{
		"day",
		"Day Only"
	},
	{
		"night",
		"Night Only"
	}
}

do
	t4.LiveFinder.arr = function(p384)
		return type(p384) == "table" and p384 or {}
	end
end

t4.LiveFinder.mult = function(p385)
	local v3348 = v68(p385, 1)

	if v3348 == math.floor(v3348) then
		return tostring(math.floor(v3348))
	end

	return string.format("%.1f", v3348)
end

do
	t4.LiveFinder.tags = function(p386)
		local LiveFinder = t4.LiveFinder
		local t285 = {}

		for _, v in ipairs(LiveFinder.arr(p386.hunts)) do
			table.insert(t285, {
				label = tostring(v),
				name = tostring(v),
				kind = "hunt",
				color = LiveFinder.COLORS.hunt
			})
		end

		local v3353 = LiveFinder.arr(p386.boosts)

		for _, boostKey in ipairs(LiveFinder.BOOST_KEYS) do
			if v68(v3353[boostKey[1]], 1) > 1 then
				table.insert(t285, {
					label = boostKey[3] .. " x" .. LiveFinder.mult(v3353[boostKey[1]]),
					name = boostKey[2],
					kind = "boost",
					color = LiveFinder.COLORS.boost
				})
			end
		end

		if p386.meteor == true then
			table.insert(t285, {
				label = "Meteors",
				name = "Meteor Shower",
				kind = "boost",
				color = LiveFinder.COLORS.meteor
			})
		end

		for _, v in ipairs(LiveFinder.arr(p386.weathers)) do
			if v ~= "Clear" and v ~= "" and v ~= "None" then
				table.insert(t285, {
					label = tostring(v),
					name = tostring(v),
					kind = "weather",
					color = LiveFinder.COLORS.weather
				})
			end
		end

		local v3358 = tostring(p386.event or "")

		if v3358 ~= "" and v3358 ~= "None" and v3358 ~= "nil" then
			table.insert(t285, {
				label = v3358,
				name = v3358,
				kind = "event",
				color = LiveFinder.COLORS.event
			})
		end

		return t285
	end
end

do
	t4.LiveFinder.names = function(p387)
		local t286 = {}

		for _, v in ipairs(t4.LiveFinder.tags(p387)) do
			t286[v.name] = true
		end

		return t286
	end
end

t4.LiveFinder.boostSum = function(p388)
	local v3362 = t4.LiveFinder.arr(p388.boosts)
	local n55 = 0

	for _, boostKey in ipairs(t4.LiveFinder.BOOST_KEYS) do
		n55 += math.max(v68(v3362[boostKey[1]], 1) - 1, 0)
	end

	return n55 + (p388.meteor == true and 1 or 0)
end
t4.LiveFinder.hits = function(p389)
	local v3366 = t4.LiveFinder.names(p389)
	local n56 = 0

	for _, v in pairs(t4.LiveFinder.pick) do
		for k in pairs(v) do
			if v3366[k] then
				n56 += 1
			end
		end
	end

	return n56
end

do
	t4.LiveFinder.hasFilter = function()
		local LiveFinder = t4.LiveFinder

		if tostring(LiveFinder.q or "") == "" and next(LiveFinder.show) == nil then
			if (LiveFinder.view or "all") == "all" then
				for _, v in pairs(LiveFinder.pick) do
					if next(v) == nil then
						continue
					end

					return true
				end

				return false
			end
		end

		return true
	end
end

do
	t4.LiveFinder.passes = function(p390, p391)
		local LiveFinder = t4.LiveFinder
		local show = LiveFinder.show
		local view = LiveFinder.view or "all"

		if view == "hunt" and #LiveFinder.arr(p390.hunts) == 0 then
			return false
		end

		if view == "boost" and LiveFinder.boostSum(p390) <= 0 then
			return false
		end

		if view == "meteor" and p390.meteor ~= true then
			return false
		end

		if show.hunt and #LiveFinder.arr(p390.hunts) == 0 then
			return false
		end

		if show.boost and LiveFinder.boostSum(p390) <= 0 then
			return false
		end

		if show.open then
			local v3377 = v68(p390.players, 0)

			if v68(p390.maxPlayers, 20) - 1 <= v3377 then
				return false
			end
		end

		if show.fresh and v68(p390.age, 0) + p391 >= 30 then
			return false
		end

		local v3378 = tostring(p390.cycle or ""):lower()

		if show.day and v3378 ~= "day" then
			return false
		end

		if show.night and v3378 ~= "night" then
			return false
		end

		local v3379 = LiveFinder.names(p390)

		for _, v in ipairs({
			"hunt",
			"weather",
			"boost"
		}) do
			local v3382 = LiveFinder.pick[v]

			if next(v3382) == nil then
				continue
			end

			local v3383 = false

			for k in pairs(v3382) do
				if v3379[k] then
					v3383 = true

					break
				end
			end

			if v3383 then
				continue
			end

			return false
		end

		local v3385 = tostring(LiveFinder.q or ""):lower()

		if v3385 ~= "" then
			local t287 = {}
			local v3387 = tostring(p390.cycle or "")
			local v3388 = tostring(p390.season or "")
			local tostring_ = tostring
			local event = p390.event or ""

			do
				local values = table.pack(v3387, v3388, tostring_(event))

				table.move(values, 1, values.n, 1, t287)
			end

			for _, v in ipairs(LiveFinder.tags(p390)) do
				table.insert(t287, v.label)
				table.insert(t287, v.name)
			end

			if not table.concat(t287, " "):lower():find(v3385, 1, true) then
				return false
			end
		end

		return true
	end
end

t4.LiveFinder.rows = function()
	local LiveFinder = t4.LiveFinder
	local v3395 = os.clock() - LiveFinder.at
	local t288 = {}
	local t289 = {}

	for _, v in ipairs(LiveFinder.list) do
		if not (type(v) ~= "table" or type(v.jobId) ~= "string" or v.jobId == game.JobId or t33.failed[v.jobId]) then
			table.insert(t288, v)

			if LiveFinder.passes(v, v3395) then
				table.insert(t289, v)
			end
		end
	end

	local v3400 = LiveFinder.SORTS[LiveFinder.sort] or "Best Match"
	local t290 = {}

	local function v3402(p392)
		local v3403 = t290[p392]

		if not v3403 then
			local v3404 = v68(p392.uptime, 0)

			v3403 = {
				hits = LiveFinder.hits(p392),
				boost = LiveFinder.boostSum(p392),
				hunts = #LiveFinder.arr(p392.hunts),
				players = v68(p392.players, 0),
				up = v3404 > 0 and v3404 or math.huge,
				age = v68(p392.age, 0)
			}
			t290[p392] = v3403
		end

		return v3403
	end

	table.sort(t289, function(p393, p394)
		local v3405 = v3402(p393)
		local v3406 = v3402(p394)

		if v3400 == "Best Match" then
			if v3405.hits ~= v3406.hits then
				return v3405.hits > v3406.hits
			end

			if v3405.boost ~= v3406.boost then
				return v3405.boost > v3406.boost
			end

			if v3405.hunts ~= v3406.hunts then
				return v3405.hunts > v3406.hunts
			end
		elseif v3400 ~= "Most Boosted" then
			if v3400 ~= "Most Hunts" then
				if v3400 ~= "Fewest Players" then
					if v3400 ~= "Most Players" then
						if v3400 ~= "Fresh Server" then
							if v3400 == "Oldest Server" then
								local up = v3405.up == math.huge and 0 or v3405.up
								local up2 = v3406.up == math.huge and 0 or v3406.up

								if up ~= up2 then
									return up > up2
								end
							end
						elseif v3405.up ~= v3406.up then
							return v3405.up < v3406.up
						end
					elseif v3405.players ~= v3406.players then
						return v3405.players > v3406.players
					end
				elseif v3405.players ~= v3406.players then
					return v3405.players < v3406.players
				end
			elseif v3405.hunts ~= v3406.hunts then
				return v3405.hunts > v3406.hunts
			end
		elseif v3405.boost ~= v3406.boost then
			return v3405.boost > v3406.boost
		end

		if v3405.age == v3406.age then
			return tostring(p393.jobId) < tostring(p394.jobId)
		end

		return v3405.age < v3406.age
	end)

	return t289, t288
end
t4.LiveFinder.title = function(p395)
	local v3409 = t4.LiveFinder.tags(p395)

	for _, v in ipairs({
		"hunt",
		"boost",
		"weather",
		"event"
	}) do
		for _, v2 in ipairs(v3409) do
			if v2.kind == v then
				return v2.label, v2
			end
		end
	end

	return "Normal Server", nil
end

do
	t4.LiveFinder.dur = function(p396)
		local v3414 = math.max(math.floor(v68(p396, 0)), 0)

		if v3414 < 60 then
			return v3414 .. "s"
		end

		if v3414 < 3600 then
			return math.floor(v3414 / 60) .. "m"
		end

		return math.floor(v3414 / 3600) .. "h " .. math.floor(v3414 % 3600 / 60) .. "m"
	end
end

t4.LiveFinder.ago = function(p397)
	local v3415 = math.floor(v68(p397, 0))

	if v3415 <= 5 then
		return "just now"
	end

	return t4.LiveFinder.dur(v3415) .. " ago"
end
t4.LiveFinder.sig = function(p398)
	local t291 = {}

	for _, v in ipairs(t4.LiveFinder.tags(p398)) do
		table.insert(t291, v.label)
	end

	table.sort(t291)

	return table.concat(t291, ",")
end

do
	t4.LiveFinder.icons = function()
		local LiveFinder = t4.LiveFinder

		if LiveFinder.iconMap then
			if os.clock() - (LiveFinder.iconAt or 0) < 120 then
				return LiveFinder.iconMap
			end
		end

		local iconMap = {
			hunt = {},
			weather = {}
		}

		pcall(function()
			local shared = ReplicatedStorage:FindFirstChild("shared")
			local modules = shared and shared:FindFirstChild("modules")
			local library = modules and modules:FindFirstChild("library")
			local fish = library and library:FindFirstChild("fish")
			local v3425 = t14.require(fish and fish:FindFirstChild("zones"), "lib:fishzones")
			local v3426 = type(v3425) == "table" and v3425 or {}

			for k, v in pairs(v3426) do
				if type(k) == "string" and type(v) == "table" and v.IsHunt then
					local DisplayName = type(v.DisplayName) == "string" and v.DisplayName or k
					local v3430 = DisplayName:gsub(" Hunt$", ""):gsub(" Migration$", "")
					local v3431 = t17.info(v3430)
					local Icon = v3431 and type(v3431.Icon) == "string" and v3431.Icon or nil

					if not Icon then
						local Chance
						local ipairs_ = ipairs
						local Pool = type(v.Pool) == "table" and v.Pool or {}

						for _, v2 in ipairs_(Pool) do
							local v3438 = t17.info(tostring(v2))

							if v3438 and type(v3438.Icon) == "string" and type(v3438.Chance) == "number" and (not Chance or v3438.Chance < Chance) then
								Chance = v3438.Chance
								Icon = v3438.Icon
							end
						end
					end

					if Icon then
						iconMap.hunt[k] = iconMap.hunt[k] or Icon

						if v3431 or not iconMap.hunt[DisplayName] then
							iconMap.hunt[DisplayName] = Icon
						end
					end
				end
			end
		end)
		pcall(function()
			local weathers = t14.lib("weathers") or {}

			for k, weather in pairs(weathers) do
				if type(k) == "string" and type(weather) == "table" and type(weather.Icon) == "string" then
					iconMap.weather[k] = weather.Icon

					if type(weather.DisplayName) == "string" then
						iconMap.weather[weather.DisplayName] = weather.Icon
					end
				end
			end
		end)

		local now = os.clock()

		LiveFinder.iconMap = iconMap
		LiveFinder.iconAt = now

		return iconMap
	end
end

t4.LiveFinder.icon = function(p399, p400)
	if type(p400) ~= "string" then
		return nil
	end

	local v3443 = t4.LiveFinder.icons()

	if p399 ~= "hunt" then
		if p399 == "weather" then
			return v3443.weather[p400]
		end

		return nil
	end

	local Icon = v3443.hunt[p400]

	if not Icon then
		local info = t17.info
		local v3446 = p400:gsub(" Hunt$", "")
		local v3447 = info(v3446)

		Icon = v3447 and type(v3447.Icon) == "string" and v3447.Icon or nil
	end

	return Icon
end
t4.LiveFinder.cardImage = function(p401, p402)
	local LiveFinder = t4.LiveFinder

	if p402 and (p402.kind == "hunt" or p402.kind == "weather") then
		local v3449 = LiveFinder.icon(p402.kind, p402.name)

		if v3449 then
			return v3449
		end
	end

	for _, v in ipairs(LiveFinder.arr(p401.weathers)) do
		if v == "Clear" or v == "None" then
			continue
		end

		local weather = LiveFinder.icon("weather", v)

		if weather then
			return weather
		end
	end

	return LiveFinder.icon("weather", "Clear")
end
t4.LiveFinder.join = function(p403)
	local LiveFinder = t4.LiveFinder

	if p403 and type(p403.jobId) == "string" then
		if p403.jobId:match("^%x+%-%x+%-%x+%-%x+%-%x+$") and p403.jobId ~= game.JobId then
			LiveFinder.tried[p403.jobId] = os.clock()
			v64("NEOX Server Finder", "Joining a server with " .. LiveFinder.title(p403) .. " (" .. v68(p403.players, 0) .. "/" .. v68(p403.maxPlayers, 20) .. " players)", "Info")
			t8.add("Server Finder joining " .. p403.jobId, "ffjoin" .. p403.jobId)
			t33.to(p403.jobId)

			return true
		end
	end

	return false
end

do
	t4.LiveFinder.watch = function(p404)
		local LiveFinder = t4.LiveFinder
		local v3455 = LiveFinder.hasFilter()
		local v3456 = v3455 and LiveFinder.passes(LiveFinder.snapshot(), 0)

		if LiveFinder.matchLabel then
			local matchLabel = LiveFinder.matchLabel
			local text = v3455

			if text then
				text = #p404 .. " match" .. (#p404 == 1 and "" or "es") .. (v3456 and ", yours too" or "")
			end

			matchLabel.Text = text or ""
		end

		if not v3455 then
			LiveFinder.seeded = false
			LiveFinder.seen = {}

			return
		end

		if v52("finderAlert") then
			local t292 = {}

			for _, v in ipairs(p404) do
				local v3462 = v.jobId .. "|" .. LiveFinder.sig(v)

				if not LiveFinder.seen[v3462] then
					LiveFinder.seen[v3462] = true

					if LiveFinder.seeded then
						table.insert(t292, v)
					end
				end
			end

			LiveFinder.seeded = true

			if #t292 > 0 and not v65("ffalert", 6) then
				local v3463 = t292[1]
				local v3464 = v64
				local s9 = "NEOX Server Finder"

				v3464(s9, "New match: " .. LiveFinder.title(v3463) .. " (" .. v68(v3463.players, 0) .. "/" .. v68(v3463.maxPlayers, 20) .. " players)" .. (#t292 > 1 and " and " .. #t292 - 1 .. " more" or ""), "Success")
			end
		end

		if not (not v52("finderAutoJoin") or LiveFinder.joining or v3456 or t20.reeling()) then
			local v3466 = os.clock() - LiveFinder.at

			for _, v in ipairs(p404) do
				local v3469 = LiveFinder.tried[v.jobId]

				if v68(v.players, 0) < v68(v.maxPlayers, 20) - 1 and v68(v.age, 0) + v3466 < 90 and (not v3469 or not (os.clock() - v3469 < 600)) then
					LiveFinder.joining = true
					LiveFinder.tried[v.jobId] = os.clock()
					v64("NEOX Server Finder", "Joining a server with " .. LiveFinder.title(v) .. " in 5 seconds. Turn Auto Join off to cancel.", "Warning")
					task.delay(5, function()
						if v52("finderAutoJoin") and v52("finderGui") then
							LiveFinder.join(v)
							task.delay(20, function()
								LiveFinder.joining = false
							end)
						else
							LiveFinder.joining = false
						end
					end)

					return
				end
			end
		end
	end
end

t4.FUI = {
	bg = Color3.fromRGB(15, 16, 19),
	panel = Color3.fromRGB(21, 22, 26),
	card = Color3.fromRGB(15, 16, 19),
	hl = Color3.fromRGB(26, 28, 33),
	line = Color3.fromRGB(37, 39, 46),
	text = Color3.fromRGB(234, 235, 238),
	dim = Color3.fromRGB(150, 154, 164),
	faint = Color3.fromRGB(98, 102, 112),
	accent = Color3.fromRGB(96, 165, 250),
	red = Color3.fromRGB(248, 113, 113),
	green = Color3.fromRGB(74, 222, 128),
	yellow = Color3.fromRGB(250, 204, 21)
}

do
	t4.FUI.font = function(p405)
		local ok, result = pcall(function()
			return Font.new("rbxasset://fonts/families/BuilderSans.json", p405 or Enum.FontWeight.Regular)
		end)
		local v3472 = ok and result or nil

		return v3472
	end
end

do
	t4.FUI.new = function(p406, p407, p408)
		local instance = Instance.new(p406)
		local v3474 = p407 or {}

		for k, v in pairs(v3474) do
			if k == "Weight" then
				local v3477 = t4.FUI.font(v)

				if v3477 then
					pcall(function()
						instance.FontFace = v3477
					end)
				end
			else
				instance[k] = v
			end
		end

		if p408 then
			instance.Parent = p408
		end

		return instance
	end
end

do
	t4.FUI.round = function(p409, p410)
		local new = t4.FUI.new
		local s10 = "UICorner"

		return new(s10, {
			CornerRadius = UDim.new(0, p410 or 10)
		}, p409)
	end
end

do
	t4.FUI.stroke = function(p411, p412, p413)
		local new = t4.FUI.new
		local s11 = "UIStroke"

		return new(s11, {
			Color = p412 or t4.FUI.line,
			Thickness = p413 or 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		}, p411)
	end
end

t4.FUI.hover = function(p414, p415, p416)
	local TweenService = game:GetService("TweenService")
	local tweenInfo = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

	p414.MouseEnter:Connect(function()
		TweenService:Create(p414, tweenInfo, {
			BackgroundColor3 = p416
		}):Play()
	end)
	p414.MouseLeave:Connect(function()
		TweenService:Create(p414, tweenInfo, {
			BackgroundColor3 = p415
		}):Play()
	end)
end

do
	t4.FUI.button = function(p417, p418, p419, p420, p421, p422, p423)
		local FUI = t4.FUI
		local TextButton = FUI.new("TextButton", {
			Size = p419,
			Position = p420,
			BackgroundColor3 = p421,
			AutoButtonColor = false,
			Text = p418,
			TextColor3 = p423 or FUI.text,
			TextSize = 12,
			Font = Enum.Font.GothamBold,
			Weight = Enum.FontWeight.Bold
		}, p417)

		FUI.round(TextButton, 10)
		FUI.hover(TextButton, p421, p422)

		return TextButton
	end
end

t4.FUI.dot = function(p424, p425, p426)
	local Frame = t4.FUI.new("Frame", {
		Size = UDim2.fromOffset(p426 or 8, p426 or 8),
		BackgroundColor3 = p425,
		BorderSizePixel = 0
	}, p424)

	t4.FUI.round(Frame, 99)

	return Frame
end
t4.FUI.bar = function(p427, p428, p429, p430, p431, p432, p433)
	local new = t4.FUI.new
	local s12 = "Frame"
	local v3489 = new(s12, {
		Size = UDim2.fromOffset(p428, p429),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, p430, 0.5, p431),
		Rotation = p432 or 0,
		BackgroundColor3 = p433,
		BorderSizePixel = 0
	}, p427)

	t4.FUI.round(v3489, 99)

	return v3489
end
t4.FUI.iconX = function(p434, p435, p436)
	local v3490 = p436 or 12

	t4.FUI.bar(p434, v3490, 2, 0, 0, 45, p435)
	t4.FUI.bar(p434, v3490, 2, 0, 0, -45, p435)
end

do
	t4.FUI.iconRefresh = function(p437, p438)
		local FUI = t4.FUI
		local Frame = FUI.new("Frame", {
			Size = UDim2.fromOffset(14, 14),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			BackgroundTransparency = 1
		}, p437)
		local Frame2 = FUI.new("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1
		}, Frame)

		FUI.round(Frame2, 99)

		local UIStroke = FUI.new("UIStroke", {
			Color = p438,
			Thickness = 2
		}, Frame2)

		FUI.new("UIGradient", {
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0),
				NumberSequenceKeypoint.new(0.72, 0),
				NumberSequenceKeypoint.new(0.73, 1),
				NumberSequenceKeypoint.new(1, 1)
			})
		}, UIStroke)
		FUI.new("Frame", {
			Size = UDim2.fromOffset(5, 5),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(1, -1, 0, 3),
			Rotation = 45,
			BackgroundColor3 = p438,
			BorderSizePixel = 0
		}, Frame).ZIndex = Frame2.ZIndex + 1

		return Frame2
	end
end

t4.FUI.iconSort = function(p439, p440)
	t4.FUI.bar(p439, 14, 2, 0, -4, 0, p440)
	t4.FUI.bar(p439, 10, 2, -2, 0, 0, p440)
	t4.FUI.bar(p439, 6, 2, -4, 4, 0, p440)
end

do
	t4.FUI.iconFilter = function(p441, p442)
		t4.FUI.bar(p441, 14, 2, 0, -4, 0, p442)
		t4.FUI.bar(p441, 9, 2, 0, 0, 0, p442)
		t4.FUI.bar(p441, 4, 2, 0, 4, 0, p442)
	end
end

t4.FUI.CHEV = {
	right = {
		{
			0,
			-2,
			45
		},
		{
			0,
			2,
			-45
		}
	},
	left = {
		{
			0,
			-2,
			-45
		},
		{
			0,
			2,
			45
		}
	},
	down = {
		{
			-2,
			0,
			45
		},
		{
			2,
			0,
			-45
		}
	},
	up = {
		{
			-2,
			0,
			-45
		},
		{
			2,
			0,
			45
		}
	}
}
t4.FUI.setChevron = function(p443, p444)
	local right = t4.FUI.CHEV[p444] or t4.FUI.CHEV.right

	for i, child in ipairs(p443:GetChildren()) do
		local v3498 = right[i]

		if v3498 then
			child.Position = UDim2.new(0.5, v3498[1], 0.5, v3498[2])
			child.Rotation = v3498[3]
		end
	end
end

do
	t4.FUI.iconChevron = function(p445, p446, p447)
		local Frame = t4.FUI.new("Frame", {
			Size = UDim2.fromOffset(12, 12),
			BackgroundTransparency = 1
		}, p445)

		t4.FUI.bar(Frame, 6, 2, 0, 0, 0, p446)
		t4.FUI.bar(Frame, 6, 2, 0, 0, 0, p446)
		t4.FUI.setChevron(Frame, p447)

		return Frame
	end
end

t4.FUI.iconCheck = function(p448, p449)
	local Frame = t4.FUI.new("Frame", {
		Size = UDim2.fromOffset(12, 12),
		BackgroundTransparency = 1
	}, p448)

	t4.FUI.bar(Frame, 5, 2, -3, 1, 45, p449)
	t4.FUI.bar(Frame, 9, 2, 1, -1, -45, p449)

	return Frame
end
t4.FUI.iconText = function(p450, p451, p452, p453, p454, p455, p456, p457)
	local FUI = t4.FUI
	local TextButton = FUI.new("TextButton", {
		Size = p452,
		Position = p453,
		BackgroundColor3 = p454,
		AutoButtonColor = false,
		Text = ""
	}, p450)

	FUI.round(TextButton, 8)
	FUI.hover(TextButton, p454, p455)
	FUI.new("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		Padding = UDim.new(0, 6),
		SortOrder = Enum.SortOrder.LayoutOrder
	}, TextButton)

	local Frame = FUI.new("Frame", {
		Size = UDim2.fromOffset(14, 14),
		BackgroundTransparency = 1,
		LayoutOrder = 1
	}, TextButton)
	local v3504 = p457 and p457(Frame)

	return TextButton, FUI.new("TextLabel", {
		LayoutOrder = 2,
		BackgroundTransparency = 1,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromOffset(0, 14),
		Text = p451,
		TextColor3 = p456 or FUI.text,
		TextSize = 12,
		Font = Enum.Font.GothamMedium,
		Weight = Enum.FontWeight.SemiBold
	}, TextButton), v3504, Frame
end
t4.FUI.iconUser = function(p458, p459, p460)
	local FUI = t4.FUI
	local Frame = FUI.new("Frame", {
		Size = UDim2.fromOffset(10, 11),
		Position = UDim2.fromOffset(p460 or 0, 1),
		BackgroundTransparency = 1
	}, p458)

	FUI.round(FUI.new("Frame", {
		Size = UDim2.fromOffset(5, 5),
		Position = UDim2.fromOffset(2, 0),
		BackgroundColor3 = p459,
		BorderSizePixel = 0
	}, Frame), 99)
	FUI.round(FUI.new("Frame", {
		Size = UDim2.fromOffset(9, 4),
		Position = UDim2.fromOffset(0, 6),
		BackgroundColor3 = p459,
		BorderSizePixel = 0
	}, Frame), 3)

	return Frame
end
t4.FUI.iconButton = function(p461, p462, p463, p464, p465)
	local TextButton = t4.FUI.new("TextButton", {
		Size = p462,
		Position = p463,
		BackgroundColor3 = p464,
		AutoButtonColor = false,
		Text = ""
	}, p461)

	t4.FUI.round(TextButton, 8)
	t4.FUI.hover(TextButton, p464, p465)

	return TextButton
end

do
	t4.FUI.z = function(p466, p467)
		if p466:IsA("GuiObject") then
			p466.ZIndex = p467
		end

		for _, descendant in ipairs(p466:GetDescendants()) do
			if descendant:IsA("GuiObject") then
				descendant.ZIndex = p467
			end
		end
	end
end

t4.LiveFinder.close = function()
	local LiveFinder = t4.LiveFinder
	local gui = LiveFinder.gui
	local conns = LiveFinder.conns or {}

	for _, conn in ipairs(conns) do
		pcall(function()
			conn:Disconnect()
		end)
	end

	LiveFinder.conns = {}
	LiveFinder.gui = nil
	LiveFinder.box = nil
	LiveFinder.sub = nil
	LiveFinder.status = nil
	LiveFinder.statusDot = nil
	LiveFinder.rowRefs = nil
	LiveFinder.renderKey = nil
	LiveFinder.matchLabel = nil
	LiveFinder.fdrop = nil
	LiveFinder.chips = nil
	LiveFinder.tabRefs = nil
	LiveFinder.paintTabs = nil
	LiveFinder.badge = nil
	LiveFinder.countLabel = nil
	LiveFinder.searchBox = nil
	LiveFinder.syncClear = nil
	LiveFinder.closeDrops = nil
	LiveFinder.paintPager = nil

	if gui then
		local Window = gui:FindFirstChild("Window")
		local UIScale = Window and Window:FindFirstChildWhichIsA("UIScale")

		if UIScale then
			pcall(function()
				game:GetService("TweenService"):Create(UIScale, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
					Scale = 0.94
				}):Play()
			end)
			task.delay(0.12, function()
				pcall(function()
					gui:Destroy()
				end)
			end)
		else
			pcall(function()
				gui:Destroy()
			end)
		end
	end
end
t4.LiveFinder.VIEWS = {
	{
		"all",
		"All"
	},
	{
		"hunt",
		"Hunts"
	},
	{
		"boost",
		"Boosts"
	},
	{
		"meteor",
		"Meteors"
	}
}
t4.LiveFinder.view = "all"
t4.LiveFinder.W = 420
t4.LiveFinder.COLS = {
	join = 56,
	seen = 44,
	players = 50,
	gap = 12,
	pad = 16
}

do
	t4.LiveFinder.colX = function()
		local LiveFinder = t4.LiveFinder
		local COLS = LiveFinder.COLS
		local v3519 = LiveFinder.W - COLS.pad - COLS.join
		local v3520 = v3519 - COLS.gap - COLS.seen

		return v3520 - COLS.gap - COLS.players, v3520, v3519
	end
end

do
	t4.LiveFinder.paintChips = function()
		local LiveFinder = t4.LiveFinder

		if LiveFinder.paintTabs then
			pcall(LiveFinder.paintTabs)
		end
	end
end

do
	t4.LiveFinder.clearAll = function()
		local LiveFinder = t4.LiveFinder

		LiveFinder.q = ""
		LiveFinder.show = {}
		LiveFinder.pick = {
			hunt = {},
			weather = {},
			boost = {}
		}
		LiveFinder.view = "all"

		if LiveFinder.searchBox and LiveFinder.searchBox.Parent then
			LiveFinder.searchBox.Text = ""
		end

		LiveFinder.applyFilter()

		if LiveFinder.fdrop and LiveFinder.fdrop.Visible then
			LiveFinder.buildFilterDrop()
		end
	end
end

t4.LiveFinder.applyFilter = function()
	local LiveFinder = t4.LiveFinder

	LiveFinder.seeded = false
	LiveFinder.seen = {}
	LiveFinder.renderKey = nil
	LiveFinder.page = 1

	if LiveFinder.syncClear then
		LiveFinder.syncClear()
	end

	LiveFinder.paintChips()
	LiveFinder.refresh()
end

do
	t4.LiveFinder.build = function()
		local LiveFinder = t4.LiveFinder
		local FUI = t4.FUI

		if LiveFinder.gui and LiveFinder.gui.Parent then
			return
		end

		local TweenService = game:GetService("TweenService")

		LiveFinder.conns = {}

		local NEOXServerFinder = t4.Overlay.screen("NEOXServerFinder", 60)

		LiveFinder.gui = NEOXServerFinder

		local n57 = 720

		pcall(function()
			n57 = workspace.CurrentCamera.ViewportSize.Y
		end)

		local W = LiveFinder.W
		local h = math.clamp(n57 - 60, 380, 560)

		LiveFinder.H = h

		local COLS = LiveFinder.COLS
		local v3532, v3533 = LiveFinder.colX()
		local Frame = FUI.new("Frame", {
			Name = "Window",
			Size = UDim2.fromOffset(W, h),
			Position = UDim2.new(0, 24, 0.5, -h / 2),
			BackgroundColor3 = FUI.bg,
			BorderSizePixel = 0,
			Active = true,
			ClipsDescendants = true
		}, NEOXServerFinder)

		FUI.round(Frame, 8)
		FUI.stroke(Frame, FUI.line)
		TweenService:Create(FUI.new("UIScale", {
			Scale = 0.96
		}, Frame), TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Scale = 1
		}):Play()

		local function v3535(p468)
			return FUI.new("Frame", {
				Size = UDim2.new(1, 0, 0, 1),
				Position = UDim2.fromOffset(0, p468),
				BackgroundColor3 = FUI.line,
				BorderSizePixel = 0
			}, Frame)
		end

		local Frame2 = FUI.new("Frame", {
			Size = UDim2.new(1, 0, 0, 48),
			BackgroundTransparency = 1,
			Active = true
		}, Frame)

		FUI.new("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(16, 0),
			Size = UDim2.new(1, -120, 1, 0),
			Text = "Server Finder",
			TextColor3 = FUI.text,
			TextSize = 15,
			TextXAlignment = Enum.TextXAlignment.Left,
			Font = Enum.Font.GothamBold,
			Weight = Enum.FontWeight.Bold
		}, Frame2)

		local v3537 = FUI.iconButton(Frame2, UDim2.fromOffset(28, 28), UDim2.new(1, -44, 0, 10), FUI.bg, FUI.hl)

		FUI.iconX(v3537, FUI.dim, 11)
		v3537.MouseButton1Click:Connect(function()
			t3.finderGui = false

			local FinderGui = t5.els.FinderGui

			if type(FinderGui) == "table" and FinderGui.Value == true and type(FinderGui.Set) == "function" then
				pcall(FinderGui.Set, FinderGui, false)
			end

			LiveFinder.close()
		end)

		local v3539 = FUI.iconButton(Frame2, UDim2.fromOffset(28, 28), UDim2.new(1, -76, 0, 10), FUI.bg, FUI.hl)
		local v3540 = FUI.iconRefresh(v3539, FUI.dim)

		v3539.MouseButton1Click:Connect(function()
			v3540.Rotation = 0
			TweenService:Create(v3540, TweenInfo.new(0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
				Rotation = 360
			}):Play()
			LiveFinder.triedAt = 0
			LiveFinder.fetch()
		end)
		v3535(48)

		local Frame3 = FUI.new("Frame", {
			Size = UDim2.new(1, -72, 0, 32),
			Position = UDim2.fromOffset(16, 60),
			BackgroundColor3 = FUI.panel,
			BorderSizePixel = 0
		}, Frame)

		FUI.round(Frame3, 6)

		local v3542 = FUI.stroke(Frame3, FUI.line)
		local Frame4 = FUI.new("Frame", {
			Size = UDim2.fromOffset(10, 10),
			Position = UDim2.fromOffset(12, 10),
			BackgroundTransparency = 1
		}, Frame3)

		FUI.round(Frame4, 99)
		FUI.stroke(Frame4, FUI.faint, 1.6)
		FUI.new("Frame", {
			Size = UDim2.fromOffset(4, 2),
			Position = UDim2.fromOffset(20, 21),
			Rotation = 45,
			BackgroundColor3 = FUI.faint,
			BorderSizePixel = 0
		}, Frame3)

		local TextBox = FUI.new("TextBox", {
			Size = UDim2.new(1, -64, 1, 0),
			Position = UDim2.fromOffset(32, 0),
			BackgroundTransparency = 1,
			Text = LiveFinder.q,
			PlaceholderText = "Search hunts, weather or boosts",
			PlaceholderColor3 = FUI.faint,
			TextColor3 = FUI.text,
			TextSize = 12,
			ClearTextOnFocus = false,
			TextXAlignment = Enum.TextXAlignment.Left,
			Font = Enum.Font.Gotham,
			Weight = Enum.FontWeight.Medium
		}, Frame3)

		LiveFinder.searchBox = TextBox

		local v3545 = FUI.iconButton(Frame3, UDim2.fromOffset(22, 22), UDim2.new(1, -27, 0.5, -11), FUI.panel, FUI.hl)

		FUI.iconX(v3545, FUI.faint, 9)
		LiveFinder.syncClear = function()
			v3545.Visible = tostring(LiveFinder.q or "") ~= ""
		end
		LiveFinder.syncClear()
		v3545.MouseButton1Click:Connect(function()
			TextBox.Text = ""
		end)
		TextBox.Focused:Connect(function()
			TweenService:Create(v3542, TweenInfo.new(0.15), {
				Color = FUI.accent
			}):Play()
		end)
		TextBox.FocusLost:Connect(function()
			TweenService:Create(v3542, TweenInfo.new(0.15), {
				Color = FUI.line
			}):Play()
		end)
		TextBox:GetPropertyChangedSignal("Text"):Connect(function()
			if LiveFinder.q ~= TextBox.Text then
				LiveFinder.q = TextBox.Text
				LiveFinder.applyFilter()
			end
		end)

		local v3546 = FUI.iconButton(Frame, UDim2.fromOffset(32, 32), UDim2.new(1, -48, 0, 60), FUI.panel, FUI.hl)

		v3546:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(0, 6)

		local v3547 = FUI.stroke(v3546, FUI.line)

		FUI.iconFilter(FUI.new("Frame", {
			Size = UDim2.fromOffset(14, 14),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			BackgroundTransparency = 1
		}, v3546), FUI.dim)

		local TextLabel = FUI.new("TextLabel", {
			Size = UDim2.fromOffset(16, 16),
			Position = UDim2.new(1, -9, 0, -7),
			BackgroundColor3 = FUI.accent,
			Text = "",
			TextColor3 = Color3.fromRGB(10, 14, 20),
			TextSize = 10,
			Font = Enum.Font.GothamBold,
			Weight = Enum.FontWeight.Bold,
			Visible = false,
			ZIndex = 3
		}, v3546)

		FUI.round(TextLabel, 8)
		LiveFinder.badge = TextLabel

		local Frame5 = FUI.new("Frame", {
			Size = UDim2.new(1, -170, 0, 32),
			Position = UDim2.fromOffset(16, 100),
			BackgroundTransparency = 1
		}, Frame)

		FUI.new("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, 18),
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder
		}, Frame5)
		LiveFinder.tabRefs = {}

		for i, view in ipairs(LiveFinder.VIEWS) do
			local TextButton = FUI.new("TextButton", {
				LayoutOrder = i,
				AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.fromOffset(0, 32),
				BackgroundTransparency = 1,
				AutoButtonColor = false,
				Text = view[2],
				TextColor3 = FUI.dim,
				TextSize = 12,
				Font = Enum.Font.GothamMedium,
				Weight = Enum.FontWeight.SemiBold
			}, Frame5)
			local Frame6 = FUI.new("Frame", {
				Size = UDim2.new(1, 0, 0, 2),
				Position = UDim2.new(0, 0, 1, -2),
				BackgroundColor3 = FUI.accent,
				BorderSizePixel = 0,
				Visible = false
			}, TextButton)

			FUI.round(Frame6, 1)
			TextButton.MouseButton1Click:Connect(function()
				LiveFinder.view = view[1]
				LiveFinder.applyFilter()
			end)
			LiveFinder.tabRefs[view[1]] = {
				b = TextButton,
				ul = Frame6
			}
		end

		LiveFinder.paintTabs = function()
			local tabRefs = LiveFinder.tabRefs or {}

			for k, tabRef in pairs(tabRefs) do
				local visible = (LiveFinder.view or "all") == k

				tabRef.b.TextColor3 = visible and FUI.text or FUI.dim
				tabRef.ul.Visible = visible
			end
		end
		LiveFinder.paintTabs()

		local TextButton = FUI.new("TextButton", {
			Size = UDim2.fromOffset(140, 32),
			Position = UDim2.new(1, -156, 0, 100),
			BackgroundTransparency = 1,
			AutoButtonColor = false,
			Text = ""
		}, Frame)

		FUI.new("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 4),
			SortOrder = Enum.SortOrder.LayoutOrder
		}, TextButton)

		local TextLabel2 = FUI.new("TextLabel", {
			LayoutOrder = 1,
			BackgroundTransparency = 1,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromOffset(0, 32),
			Text = LiveFinder.SORTS[LiveFinder.sort],
			TextColor3 = FUI.dim,
			TextSize = 12,
			Font = Enum.Font.GothamMedium,
			Weight = Enum.FontWeight.Medium
		}, TextButton)
		local v3560 = FUI.iconChevron(TextButton, FUI.faint, "down")

		v3560.LayoutOrder = 2
		v3535(132)

		local Frame6 = FUI.new("Frame", {
			Size = UDim2.new(1, 0, 0, 26),
			Position = UDim2.fromOffset(0, 133),
			BackgroundTransparency = 1
		}, Frame)

		local function v3562(p469, p470, p471, p472)
			return FUI.new("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(p470, 0),
				Size = UDim2.fromOffset(p471, 26),
				Text = p469,
				TextColor3 = FUI.faint,
				TextSize = 10,
				TextXAlignment = p472,
				Font = Enum.Font.GothamBold,
				Weight = Enum.FontWeight.SemiBold
			}, Frame6)
		end

		LiveFinder.countLabel = v3562("SERVERS", COLS.pad, v3532 - COLS.pad - COLS.gap, Enum.TextXAlignment.Left)
		v3562("PLAYERS", v3532, COLS.players, Enum.TextXAlignment.Right)
		v3562("SEEN", v3533, COLS.seen, Enum.TextXAlignment.Right)
		v3535(159)

		local ScrollingFrame = FUI.new("ScrollingFrame", {
			Size = UDim2.new(1, 0, 1, -244),
			Position = UDim2.fromOffset(0, 160),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = FUI.line,
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.new(),
			ScrollingDirection = Enum.ScrollingDirection.Y
		}, Frame)

		FUI.new("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder
		}, ScrollingFrame)

		local Frame7 = FUI.new("Frame", {
			Size = UDim2.new(1, 0, 0, 40),
			Position = UDim2.new(0, 0, 1, -84),
			BackgroundTransparency = 1
		}, Frame)

		FUI.new("Frame", {
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundColor3 = FUI.line,
			BorderSizePixel = 0
		}, Frame7)

		local function v3565(p473, p474, p475)
			local v3566, v3567, _, v3569 = FUI.iconText(Frame7, p473, UDim2.fromOffset(76, 28), p474, FUI.panel, FUI.hl, FUI.text, function(p476)
				local v3570 = FUI.iconChevron(p476, FUI.dim, p475)

				v3570.Position = UDim2.fromOffset(1, 1)

				return v3570
			end)

			v3566:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(0, 6)
			FUI.stroke(v3566, FUI.line)

			if p475 == "right" then
				v3569.LayoutOrder = 3
			end

			return v3566, v3567, v3569
		end

		local Prev, v3572, v3573 = v3565("Prev", UDim2.fromOffset(16, 7), "left")
		local Next, v3575, v3576 = v3565("Next", UDim2.new(1, -92, 0, 7), "right")
		local TextLabel3 = FUI.new("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(100, 1),
			Size = UDim2.new(1, -200, 1, -1),
			Text = "Page 1 of 1",
			TextColor3 = FUI.dim,
			TextSize = 12,
			Font = Enum.Font.GothamMedium,
			Weight = Enum.FontWeight.Medium
		}, Frame7)

		Prev.MouseButton1Click:Connect(function()
			if LiveFinder.page > 1 then
				LiveFinder.page -= 1
				LiveFinder.renderKey = nil
				LiveFinder.refresh()
			end
		end)
		Next.MouseButton1Click:Connect(function()
			if LiveFinder.page < (LiveFinder.pages or 1) then
				LiveFinder.page += 1
				LiveFinder.renderKey = nil
				LiveFinder.refresh()
			end
		end)
		LiveFinder.paintPager = function()
			local v3578 = LiveFinder.page > 1
			local v3579 = LiveFinder.page < (LiveFinder.pages or 1)

			TextLabel3.Text = "Page " .. LiveFinder.page .. " of " .. (LiveFinder.pages or 1)
			v3572.TextColor3 = v3578 and FUI.text or FUI.faint
			v3575.TextColor3 = v3579 and FUI.text or FUI.faint

			for _, descendant in ipairs(v3573:GetDescendants()) do
				if descendant:IsA("Frame") and descendant.BackgroundTransparency < 1 then
					descendant.BackgroundColor3 = v3578 and FUI.dim or FUI.line
				end
			end

			for _, descendant in ipairs(v3576:GetDescendants()) do
				if descendant:IsA("Frame") and descendant.BackgroundTransparency < 1 then
					descendant.BackgroundColor3 = v3579 and FUI.dim or FUI.line
				end
			end
		end

		local Frame8 = FUI.new("Frame", {
			Size = UDim2.new(1, 0, 0, 44),
			Position = UDim2.new(0, 0, 1, -44),
			BackgroundColor3 = FUI.panel,
			BorderSizePixel = 0
		}, Frame)

		FUI.new("Frame", {
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundColor3 = FUI.line,
			BorderSizePixel = 0
		}, Frame8)

		local Frame9 = FUI.new("Frame", {
			Size = UDim2.new(0.62, -16, 1, 0),
			Position = UDim2.fromOffset(16, 0),
			BackgroundTransparency = 1
		}, Frame8)

		FUI.new("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, 16),
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder
		}, Frame9)

		local function v3586(p477, p478, p479, p480)
			local TextButton2 = FUI.new("TextButton", {
				LayoutOrder = p477,
				AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.fromOffset(0, 44),
				BackgroundTransparency = 1,
				AutoButtonColor = false,
				Text = ""
			}, Frame9)

			FUI.new("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				Padding = UDim.new(0, 7),
				VerticalAlignment = Enum.VerticalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder
			}, TextButton2)

			local Frame10 = FUI.new("Frame", {
				LayoutOrder = 1,
				Size = UDim2.fromOffset(14, 14),
				BackgroundColor3 = FUI.bg,
				BorderSizePixel = 0
			}, TextButton2)

			FUI.round(Frame10, 4)

			local v3589 = FUI.stroke(Frame10, FUI.faint)
			local v3590 = FUI.iconCheck(Frame10, Color3.fromRGB(10, 14, 20))

			v3590.Position = UDim2.fromOffset(1, 1)
			FUI.new("TextLabel", {
				LayoutOrder = 2,
				BackgroundTransparency = 1,
				AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.fromOffset(0, 44),
				Text = p478,
				TextColor3 = FUI.dim,
				TextSize = 12,
				Font = Enum.Font.GothamMedium,
				Weight = Enum.FontWeight.Medium
			}, TextButton2)

			local function v3591()
				local visible = t3[p479] == true

				Frame10.BackgroundColor3 = visible and FUI.accent or FUI.bg
				v3589.Color = visible and FUI.accent or FUI.faint
				v3590.Visible = visible
			end

			v3591()
			TextButton2.MouseButton1Click:Connect(function()
				t3[p479] = not t3[p479]
				v3591()

				if p480 then
					p480(t3[p479])
				end
			end)
		end

		v3586(1, "Auto Join Best", "finderAutoJoin", function(p481)
			LiveFinder.joining = false

			if p481 and not LiveFinder.hasFilter() then
				v64("NEOX Server Finder", "Pick a filter or search first so it knows what to join.", "Warning")
			end
		end)
		v3586(2, "Notify Me", "finderAlert", function(p482)
			LiveFinder.seeded = false
			LiveFinder.seen = {}

			if p482 and not LiveFinder.hasFilter() then
				v64("NEOX Server Finder", "Pick a filter or search first so it knows what to look for.", "Warning")
			end
		end)

		local Frame10 = FUI.new("Frame", {
			Size = UDim2.new(0.38, -16, 1, 0),
			Position = UDim2.new(0.62, 0, 0, 0),
			BackgroundTransparency = 1
		}, Frame8)

		FUI.new("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 6),
			SortOrder = Enum.SortOrder.LayoutOrder
		}, Frame10)

		local v3594 = FUI.dot(Frame10, FUI.yellow, 6)

		v3594.LayoutOrder = 1

		local TextLabel4 = FUI.new("TextLabel", {
			LayoutOrder = 2,
			BackgroundTransparency = 1,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromOffset(0, 44),
			Text = "Connecting",
			TextColor3 = FUI.faint,
			TextSize = 11,
			Font = Enum.Font.GothamMedium,
			Weight = Enum.FontWeight.Medium
		}, Frame10)
		local Frame11 = FUI.new("Frame", {
			Size = UDim2.fromOffset(200, #LiveFinder.SORTS * 30 + 8),
			Position = UDim2.new(1, -216, 0, 130),
			BackgroundColor3 = FUI.panel,
			BorderSizePixel = 0,
			Visible = false,
			ZIndex = 20
		}, Frame)

		FUI.round(Frame11, 6)
		FUI.stroke(Frame11, FUI.line)
		FUI.new("UIPadding", {
			PaddingTop = UDim.new(0, 4),
			PaddingBottom = UDim.new(0, 4),
			PaddingLeft = UDim.new(0, 4),
			PaddingRight = UDim.new(0, 4)
		}, Frame11)
		FUI.new("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder
		}, Frame11)

		local function v3597()
			for _, child in ipairs(Frame11:GetChildren()) do
				if child:IsA("TextButton") then
					child:Destroy()
				end
			end

			for i, sort in ipairs(LiveFinder.SORTS) do
				local TextButton2 = FUI.new("TextButton", {
					LayoutOrder = i,
					Size = UDim2.new(1, 0, 0, 30),
					BackgroundColor3 = FUI.panel,
					AutoButtonColor = false,
					Text = "",
					ZIndex = 21
				}, Frame11)

				FUI.round(TextButton2, 4)
				FUI.hover(TextButton2, FUI.panel, FUI.hl)
				FUI.new("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(10, 0),
					Size = UDim2.new(1, -36, 1, 0),
					Text = sort,
					TextColor3 = i == LiveFinder.sort and FUI.text or FUI.dim,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					Font = Enum.Font.GothamMedium,
					Weight = i == LiveFinder.sort and Enum.FontWeight.SemiBold or Enum.FontWeight.Medium,
					ZIndex = 22
				}, TextButton2)

				if i == LiveFinder.sort then
					local v3603 = FUI.iconCheck(TextButton2, FUI.accent)

					v3603.Position = UDim2.new(1, -22, 0.5, -6)
					FUI.z(v3603, 22)
				end

				TextButton2.MouseButton1Click:Connect(function()
					LiveFinder.sort = i
					LiveFinder.page = 1
					TextLabel2.Text = sort
					Frame11.Visible = false
					FUI.setChevron(v3560, "down")
					LiveFinder.renderKey = nil
					LiveFinder.refresh()
				end)
			end
		end

		local ScrollingFrame2 = FUI.new("ScrollingFrame", {
			Size = UDim2.fromOffset(300, 120),
			Position = UDim2.new(1, -316, 0, 96),
			BackgroundColor3 = FUI.panel,
			BorderSizePixel = 0,
			Visible = false,
			ZIndex = 20,
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = FUI.line,
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.new(),
			ScrollingDirection = Enum.ScrollingDirection.Y
		}, Frame)

		FUI.round(ScrollingFrame2, 6)
		FUI.stroke(ScrollingFrame2, FUI.line)
		FUI.new("UIPadding", {
			PaddingTop = UDim.new(0, 12),
			PaddingBottom = UDim.new(0, 12),
			PaddingLeft = UDim.new(0, 12),
			PaddingRight = UDim.new(0, 12)
		}, ScrollingFrame2)

		local UIListLayout = FUI.new("UIListLayout", {
			Padding = UDim.new(0, 6),
			SortOrder = Enum.SortOrder.LayoutOrder
		}, ScrollingFrame2)

		UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
			ScrollingFrame2.Size = UDim2.fromOffset(300, math.min(UIListLayout.AbsoluteContentSize.Y + 26, math.max(h - 140, 120)))
		end)
		LiveFinder.fdrop = ScrollingFrame2
		LiveFinder.closeDrops = function()
			Frame11.Visible = false
			ScrollingFrame2.Visible = false
			v3547.Color = FUI.line
			FUI.setChevron(v3560, "down")
		end
		v3546.MouseButton1Click:Connect(function()
			local visible = not ScrollingFrame2.Visible

			LiveFinder.closeDrops()
			ScrollingFrame2.Visible = visible
			v3547.Color = visible and FUI.accent or FUI.line

			if visible then
				LiveFinder.buildFilterDrop()
			end
		end)
		TextButton.MouseButton1Click:Connect(function()
			local visible = not Frame11.Visible

			LiveFinder.closeDrops()
			Frame11.Visible = visible

			if visible then
				v3597()
			end

			FUI.setChevron(v3560, visible and "up" or "down")
		end)

		local u3608
		local u3609
		local u3610

		Frame2.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				local Position = input.Position
				local Position2 = Frame.Position

				u3608 = true
				u3609 = Position
				u3610 = Position2
			end
		end)
		table.insert(LiveFinder.conns, UserInputService.InputChanged:Connect(function(input)
			if u3608 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				local v3613 = input.Position - u3609

				Frame.Position = UDim2.new(u3610.X.Scale, u3610.X.Offset + v3613.X, u3610.Y.Scale, u3610.Y.Offset + v3613.Y)
			end
		end))
		table.insert(LiveFinder.conns, UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				u3608 = false
			end
		end))
		LiveFinder.gui = NEOXServerFinder
		LiveFinder.box = ScrollingFrame
		LiveFinder.status = TextLabel4
		LiveFinder.statusDot = v3594
		LiveFinder.renderKey = nil
		LiveFinder.fetch()
		LiveFinder.refresh()
	end
end

do
	t4.LiveFinder.empty = function(p483, p484, p485)
		local FUI = t4.FUI
		local Frame = FUI.new("Frame", {
			Size = UDim2.new(1, 0, 0, 140),
			BackgroundTransparency = 1,
			LayoutOrder = 1
		}, p483)

		FUI.new("TextLabel", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 18),
			Position = UDim2.fromOffset(0, 46),
			Text = p484,
			TextColor3 = FUI.text,
			TextSize = 13,
			Font = Enum.Font.GothamBold,
			Weight = Enum.FontWeight.SemiBold
		}, Frame)
		FUI.new("TextLabel", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, -64, 0, 32),
			Position = UDim2.fromOffset(32, 68),
			Text = p485,
			TextWrapped = true,
			TextColor3 = FUI.faint,
			TextSize = 11,
			Font = Enum.Font.Gotham,
			Weight = Enum.FontWeight.Medium
		}, Frame)
	end
end

t4.LiveFinder.filterChoices = function(p486)
	local LiveFinder = t4.LiveFinder
	local t293 = {
		hunt = {},
		weather = {},
		boost = {}
	}

	for _, v in ipairs(p486) do
		for _, v2 in ipairs(LiveFinder.tags(v)) do
			local v3622 = t293[v2.kind]

			if v3622 then
				v3622[v2.name] = (v3622[v2.name] or 0) + 1
			end
		end
	end

	local t294 = {}

	local function v3624(p487, p488)
		local t295 = {}
		local t296 = {}

		local function v3627(p489)
			if not (type(p489) ~= "string" or p489 == "" or p489 == "Clear" or p489 == "None" or t295[p489]) then
				t295[p489] = true
				table.insert(t296, p489)
			end
		end

		for k in pairs(t293[p487]) do
			v3627(k)
		end

		for k in pairs(LiveFinder.pick[p487]) do
			v3627(k)
		end

		for _, v in ipairs(p488) do
			v3627(v)
		end

		table.sort(t296, function(p490, p491)
			local v3632 = t293[p487][p490] or 0
			local v3633 = t293[p487][p491] or 0

			if v3632 == v3633 then
				return p490 < p491
			end

			return v3632 > v3633
		end)
		t294[p487] = t296
	end

	local t297 = {}
	local t298 = {}

	pcall(function()
		t297 = t76.huntNames()
	end)
	pcall(function()
		t298 = t76.allWeathers()
	end)

	local t299 = {}

	for _, boostKey in ipairs(LiveFinder.BOOST_KEYS) do
		table.insert(t299, boostKey[2])
	end

	table.insert(t299, "Meteor Shower")
	v3624("boost", t299)
	v3624("hunt", t297)
	v3624("weather", t298)
	table.sort(t294.boost, function(p492, p493)
		return (table.find(t299, p492) or 99) < (table.find(t299, p493) or 99)
	end)

	return t294, t293
end
t4.LiveFinder.buildFilterDrop = function()
	local LiveFinder = t4.LiveFinder
	local FUI = t4.FUI
	local fdrop = LiveFinder.fdrop

	if not fdrop or not fdrop.Parent then
		return
	end

	local CanvasPosition = fdrop.CanvasPosition

	for _, child in ipairs(fdrop:GetChildren()) do
		if child:IsA("GuiObject") then
			child:Destroy()
		end
	end

	local _, v3646 = LiveFinder.rows()
	local v3647, v3648 = LiveFinder.filterChoices(v3646)
	local n58 = 1
	local Frame = FUI.new("Frame", {
		LayoutOrder = 1,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 22),
		ZIndex = 21
	}, fdrop)

	FUI.new("TextLabel", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, -80, 1, 0),
		Text = "Filters",
		TextColor3 = FUI.text,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		Font = Enum.Font.GothamBold,
		Weight = Enum.FontWeight.SemiBold,
		ZIndex = 22
	}, Frame)
	FUI.new("TextButton", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		Size = UDim2.fromOffset(70, 22),
		BackgroundTransparency = 1,
		AutoButtonColor = false,
		Text = "Clear all",
		TextColor3 = FUI.accent,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Right,
		Font = Enum.Font.GothamMedium,
		Weight = Enum.FontWeight.SemiBold,
		ZIndex = 22
	}, Frame).MouseButton1Click:Connect(LiveFinder.clearAll)

	local function v3651(p494)
		n58 += 1
		FUI.new("TextLabel", {
			LayoutOrder = n58,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 14),
			Text = p494,
			TextColor3 = FUI.faint,
			TextSize = 10,
			TextXAlignment = Enum.TextXAlignment.Left,
			Font = Enum.Font.GothamBold,
			Weight = Enum.FontWeight.Bold,
			ZIndex = 21
		}, fdrop)
	end
	local function v3652(p495)
		n58 += 1

		local Frame2 = FUI.new("Frame", {
			LayoutOrder = n58,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			ZIndex = 21
		}, fdrop)

		FUI.new("UIGridLayout", {
			CellSize = p495 and UDim2.new(1, 0, 0, 26) or UDim2.new(0.5, -3, 0, 26),
			CellPadding = UDim2.fromOffset(6, 2),
			SortOrder = Enum.SortOrder.LayoutOrder
		}, Frame2)

		return Frame2
	end
	local function v3654(p496, p497, p498, p499, p500, p501, p502)
		local TextButton = FUI.new("TextButton", {
			LayoutOrder = p497,
			BackgroundColor3 = FUI.panel,
			AutoButtonColor = false,
			Text = "",
			ZIndex = 22
		}, p496)

		FUI.round(TextButton, 6)
		FUI.hover(TextButton, FUI.panel, FUI.hl)

		local Frame2 = FUI.new("Frame", {
			Size = UDim2.fromOffset(12, 12),
			Position = UDim2.new(0, 6, 0.5, -6),
			BackgroundColor3 = p500 and FUI.accent or FUI.panel,
			BorderSizePixel = 0,
			ZIndex = 23
		}, TextButton)

		FUI.round(Frame2, 3)
		FUI.stroke(Frame2, p500 and FUI.accent or FUI.faint).Thickness = 1.2

		if p500 then
			local v3657 = FUI.iconCheck(Frame2, Color3.fromRGB(8, 20, 30))

			v3657.Position = UDim2.fromOffset(0, 0)
			FUI.z(v3657, 24)
		end

		local n59 = 24

		if type(p501) == "string" then
			FUI.new("ImageLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.new(0, 23, 0.5, -7),
				Size = UDim2.fromOffset(14, 14),
				Image = p501,
				ScaleType = Enum.ScaleType.Fit,
				ZIndex = 23
			}, TextButton)
			n59 = 41
		end

		FUI.new("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(n59, 0),
			Size = UDim2.new(1, -n59 - 24, 1, 0),
			Text = p498,
			TextColor3 = (p499 == nil or p499 > 0) and FUI.text or FUI.faint,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Font = Enum.Font.GothamMedium,
			Weight = Enum.FontWeight.Medium,
			ZIndex = 23
		}, TextButton)

		if p499 then
			FUI.new("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.new(1, -26, 0, 0),
				Size = UDim2.fromOffset(20, 26),
				Text = tostring(p499),
				TextColor3 = FUI.faint,
				TextSize = 10,
				TextXAlignment = Enum.TextXAlignment.Right,
				Font = Enum.Font.Gotham,
				Weight = Enum.FontWeight.Medium,
				ZIndex = 23
			}, TextButton)
		end

		TextButton.MouseButton1Click:Connect(p502)
	end
	local function v3659()
		LiveFinder.applyFilter()
		LiveFinder.buildFilterDrop()
	end

	v3651("SHOW")

	local v3660 = v3652()
	local v3661 = os.clock() - LiveFinder.at
	local handlers = {
		hunt = function(p503)
			return #LiveFinder.arr(p503.hunts) > 0
		end,
		boost = function(p504)
			return LiveFinder.boostSum(p504) > 0
		end,
		open = function(p505)
			return v68(p505.players, 0) < v68(p505.maxPlayers, 20) - 1
		end,
		fresh = function(p506)
			return v68(p506.age, 0) + v3661 < 30
		end,
		day = function(p507)
			return tostring(p507.cycle or ""):lower() == "day"
		end,
		night = function(p508)
			return tostring(p508.cycle or ""):lower() == "night"
		end
	}

	for i, show in ipairs(LiveFinder.SHOWS) do
		local v3665 = show[1]
		local v3666 = show[2]
		local n60 = 0

		for _, v in ipairs(v3646) do
			if handlers[v3665](v) then
				n60 += 1
			end
		end

		v3654(v3660, i, v3666, n60, LiveFinder.show[v3665] == true, nil, function()
			if LiveFinder.show[v3665] then
				LiveFinder.show[v3665] = nil
			else
				LiveFinder.show[v3665] = true

				if v3665 == "day" then
					LiveFinder.show.night = nil
				elseif v3665 == "night" then
					LiveFinder.show.day = nil
				end
			end

			v3659()
		end)
	end

	for _, v in ipairs({
		{
			"boost",
			"BOOSTS"
		},
		{
			"hunt",
			"HUNTS"
		},
		{
			"weather",
			"WEATHER"
		}
	}) do
		local v3672 = v[1]

		if #v3647[v3672] > 0 then
			v3651(v[2])

			local v3673 = v3652(true)

			for i, v2 in ipairs(v3647[v3672]) do
				v3654(v3673, i, v2, v3648[v3672][v2] or 0, LiveFinder.pick[v3672][v2] == true, LiveFinder.icon(v3672, v2), function()
					LiveFinder.pick[v3672][v2] = not LiveFinder.pick[v3672][v2] or nil
					v3659()
				end)
			end
		end
	end

	task.defer(function()
		pcall(function()
			fdrop.CanvasPosition = CanvasPosition
		end)
	end)
end

do
	t4.LiveFinder.subText = function(p509, p510)
		if p509 == p510 then
			return p510 .. " SERVER" .. (p510 == 1 and "" or "S")
		end

		return p509 .. " OF " .. p510 .. " SERVERS"
	end
end

t4.LiveFinder.tick = function()
	local LiveFinder = t4.LiveFinder
	local FUI = t4.FUI
	local v3678 = os.clock() - LiveFinder.at
	local rowRefs = LiveFinder.rowRefs or {}

	for _, rowRef in ipairs(rowRefs) do
		local v3682 = v68(rowRef.e.age, 0) + v3678

		if rowRef.timer then
			rowRef.timer.Text = v3682 <= 5 and "now" or LiveFinder.dur(v3682)
		end
	end

	if LiveFinder.status then
		if LiveFinder.online then
			LiveFinder.statusDot.BackgroundColor3 = FUI.green
			LiveFinder.status.Text = "Updated " .. LiveFinder.ago(v3678)
		elseif LiveFinder.online == false then
			LiveFinder.statusDot.BackgroundColor3 = FUI.red
			LiveFinder.status.Text = "Offline, retrying"
		else
			LiveFinder.statusDot.BackgroundColor3 = FUI.yellow
			LiveFinder.status.Text = "Connecting"
		end
	end

	if LiveFinder.badge then
		local n61 = 0

		for _ in pairs(LiveFinder.show) do
			n61 += 1
		end

		for _, v in pairs(LiveFinder.pick) do
			for _ in pairs(v) do
				n61 += 1
			end
		end

		LiveFinder.badge.Visible = n61 > 0
		LiveFinder.badge.Text = tostring(n61)
	end
end
t4.LiveFinder.refresh = function()
	local LiveFinder = t4.LiveFinder
	local FUI = t4.FUI
	local box = LiveFinder.gui and LiveFinder.box

	if not box or not box.Parent then
		return
	end

	local v3691, v3692 = LiveFinder.rows()

	pcall(LiveFinder.watch, v3691)

	if LiveFinder.countLabel then
		LiveFinder.countLabel.Text = LiveFinder.subText(#v3691, #v3692)
	end

	LiveFinder.paintChips()

	local v3693 = math.max(math.floor((v68(LiveFinder.H, 560) - 244) / 52), 1)

	LiveFinder.pages = math.max(math.ceil(#v3691 / v3693), 1)
	LiveFinder.page = math.clamp(v68(LiveFinder.page, 1), 1, LiveFinder.pages)

	local v3694 = (LiveFinder.page - 1) * v3693 + 1
	local t300 = {}

	for i = v3694, math.min(v3694 + v3693 - 1, #v3691) do
		table.insert(t300, v3691[i])
	end

	if LiveFinder.paintPager then
		pcall(LiveFinder.paintPager)
	end

	local t301 = {}

	for i, v in ipairs(t300) do
		t301[i] = v.jobId .. LiveFinder.sig(v) .. v68(v.players, 0)
	end

	local renderKey = table.concat(t301, ";") .. "|" .. #v3692 .. "|" .. tostring(LiveFinder.online) .. "|" .. LiveFinder.sort .. "|" .. LiveFinder.page .. "|" .. LiveFinder.pages

	if LiveFinder.renderKey == renderKey and LiveFinder.rowRefs then
		LiveFinder.tick()

		return
	end

	LiveFinder.renderKey = renderKey

	if LiveFinder.lastPage ~= LiveFinder.page then
		LiveFinder.lastPage = LiveFinder.page
		box.CanvasPosition = Vector2.new(0, 0)
	end

	for _, child in ipairs(box:GetChildren()) do
		if not (child:IsA("UIListLayout") or child:IsA("UIPadding")) then
			child:Destroy()
		end
	end

	if LiveFinder.fdrop and LiveFinder.fdrop.Visible then
		pcall(LiveFinder.buildFilterDrop)
	end

	local COLS = LiveFinder.COLS
	local v3704, v3705, v3706 = LiveFinder.colX()
	local rowRefs = {}

	for i, v in ipairs(t300) do
		pcall(function()
			local v3710, v3711 = LiveFinder.title(v)
			local Frame = FUI.new("Frame", {
				LayoutOrder = i,
				Size = UDim2.new(1, 0, 0, 52),
				BackgroundColor3 = FUI.bg,
				BorderSizePixel = 0,
				ClipsDescendants = true
			}, box)

			FUI.hover(Frame, FUI.bg, FUI.hl)
			FUI.new("Frame", {
				AnchorPoint = Vector2.new(0, 1),
				Position = UDim2.new(0, COLS.pad, 1, 0),
				Size = UDim2.new(1, -COLS.pad * 2, 0, 1),
				BackgroundColor3 = FUI.line,
				BackgroundTransparency = 0.35,
				BorderSizePixel = 0
			}, Frame)

			local v3713 = LiveFinder.cardImage(v, v3711)

			if v3713 then
				FUI.new("ImageLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(COLS.pad, 10),
					Size = UDim2.fromOffset(32, 32),
					Image = v3713,
					ScaleType = Enum.ScaleType.Fit
				}, Frame)
			else
				local Frame2 = FUI.new("Frame", {
					Position = UDim2.fromOffset(COLS.pad, 10),
					Size = UDim2.fromOffset(32, 32),
					BackgroundColor3 = FUI.panel,
					BorderSizePixel = 0
				}, Frame)

				FUI.round(Frame2, 6)
				FUI.new("TextLabel", {
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 1),
					Text = string.upper(v3710:sub(1, 1)),
					TextColor3 = FUI.dim,
					TextSize = 13,
					Font = Enum.Font.GothamBold,
					Weight = Enum.FontWeight.Bold
				}, Frame2)
			end

			local v3715 = COLS.pad + 32 + 10
			local v3716 = v3704 - v3715 - COLS.gap

			FUI.new("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(v3715, 9),
				Size = UDim2.fromOffset(v3716, 16),
				Text = v3710,
				TextColor3 = FUI.text,
				TextSize = 13,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Font = Enum.Font.GothamBold,
				Weight = Enum.FontWeight.SemiBold
			}, Frame)

			local t302 = {}

			for _, v2 in ipairs(LiveFinder.tags(v)) do
				if not v3711 or v2.label ~= v3711.label then
					table.insert(t302, v2.label)
				end
			end

			local v3720 = tostring(v.cycle or "")

			if v3720 ~= "" and v3720 ~= "nil" and v3720 ~= "None" then
				table.insert(t302, v3720)
			end

			FUI.new("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(v3715, 27),
				Size = UDim2.fromOffset(v3716, 14),
				Text = #t302 > 0 and table.concat(t302, ", ") or "Clear",
				TextColor3 = FUI.faint,
				TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Font = Enum.Font.Gotham,
				Weight = Enum.FontWeight.Medium
			}, Frame)

			local v3721 = v68(v.players, 0) >= v68(v.maxPlayers, 20) - 1

			FUI.new("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(v3704, 0),
				Size = UDim2.fromOffset(COLS.players, 52),
				Text = v68(v.players, 0) .. "/" .. v68(v.maxPlayers, 20),
				TextColor3 = v3721 and FUI.red or FUI.text,
				TextSize = 12,
				TextXAlignment = Enum.TextXAlignment.Right,
				Font = Enum.Font.GothamMedium,
				Weight = Enum.FontWeight.Medium
			}, Frame)

			local TextLabel = FUI.new("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(v3705, 0),
				Size = UDim2.fromOffset(COLS.seen, 52),
				Text = "",
				TextColor3 = FUI.faint,
				TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Right,
				Font = Enum.Font.GothamMedium,
				Weight = Enum.FontWeight.Medium
			}, Frame)
			local TextButton = FUI.new("TextButton", {
				Position = UDim2.fromOffset(v3706, 13),
				Size = UDim2.fromOffset(COLS.join, 26),
				BackgroundColor3 = FUI.bg,
				AutoButtonColor = false,
				Text = "Join",
				TextColor3 = FUI.accent,
				TextSize = 12,
				Font = Enum.Font.GothamBold,
				Weight = Enum.FontWeight.SemiBold
			}, Frame)

			FUI.round(TextButton, 6)
			FUI.stroke(TextButton, FUI.accent).Transparency = 0.45
			FUI.hover(TextButton, FUI.bg, FUI.accent:Lerp(FUI.bg, 0.82))

			local t303 = {}

			local function v3725(p511, p512)
				if p512 and p512 ~= "" then
					table.insert(t303, {
						p511,
						p512
					})
				end
			end
			local function v3726(p513)
				local t304 = {}

				for _, v2 in ipairs(LiveFinder.tags(v)) do
					if v2.kind == p513 then
						table.insert(t304, v2.label)
					end
				end

				return table.concat(t304, ", ")
			end

			v3725("Hunts", v3726("hunt"))
			v3725("Boosts", v3726("boost"))

			local v3730 = v3726("weather")

			v3725("Weather", v3730 ~= "" and v3730 or "Clear")
			v3725("Event", v3726("event"))

			local t305 = {}

			for _, v2 in ipairs({
				v.cycle,
				v.season
			}) do
				local v3734 = tostring(v2 or "")

				if v3734 ~= "" and v3734 ~= "nil" and v3734 ~= "None" then
					table.insert(t305, v3734)
				end
			end

			v3725("Time", table.concat(t305, ", "))

			if v68(v.uptime, 0) > 0 then
				v3725("Uptime", LiveFinder.dur(v.uptime))
			end

			v3725("Server ID", tostring(v.jobId):sub(1, 8))

			local Frame2 = FUI.new("Frame", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(v3715, 50),
				Size = UDim2.new(1, -v3715 - COLS.pad, 0, #t303 * 18),
				Visible = false
			}, Frame)

			for i2, v2 in ipairs(t303) do
				FUI.new("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(0, (i2 - 1) * 18),
					Size = UDim2.fromOffset(72, 18),
					Text = v2[1],
					TextColor3 = FUI.faint,
					TextSize = 11,
					TextXAlignment = Enum.TextXAlignment.Left,
					Font = Enum.Font.Gotham,
					Weight = Enum.FontWeight.Medium
				}, Frame2)
				FUI.new("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(80, (i2 - 1) * 18),
					Size = UDim2.new(1, -80, 0, 18),
					Text = v2[2],
					TextColor3 = FUI.dim,
					TextSize = 11,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					Font = Enum.Font.GothamMedium,
					Weight = Enum.FontWeight.Medium
				}, Frame2)
			end

			local TextButton2 = FUI.new("TextButton", {
				BackgroundTransparency = 1,
				Text = "",
				Size = UDim2.new(0, v3706 - COLS.gap, 0, 52),
				AutoButtonColor = false
			}, Frame)
			local jobId = v.jobId

			local function v3740()
				local visible = LiveFinder.expanded[jobId] == true

				Frame2.Visible = visible
				Frame.Size = UDim2.new(1, 0, 0, visible and 60 + #t303 * 18 or 52)
			end

			TextButton2.MouseButton1Click:Connect(function()
				LiveFinder.expanded[jobId] = not LiveFinder.expanded[jobId] or nil
				v3740()
			end)
			v3740()
			TextButton.MouseButton1Click:Connect(function()
				if jobId == game.JobId then
					return
				end

				TextButton.Text = "..."
				LiveFinder.join(v)
				task.delay(8, function()
					if TextButton.Parent then
						TextButton.Text = "Join"
					end
				end)
			end)
			table.insert(rowRefs, {
				e = v,
				row = Frame,
				timer = TextLabel
			})
		end)
	end

	LiveFinder.rowRefs = rowRefs

	if #v3691 == 0 then
		if LiveFinder.online == false then
			LiveFinder.empty(box, "Offline", LiveFinder.note or "Can't reach the NEOX server. Trying again soon.")
		elseif LiveFinder.online then
			LiveFinder.empty(box, #v3692 > 0 and "Nothing matches" or "No servers yet", #v3692 > 0 and "Try another search or filter." or #LiveFinder.list > 0 and "Only your server is live right now. Others show up here as more NEOX HUB players join." or "Servers show up here as NEOX HUB players share them.")
		else
			LiveFinder.empty(box, "Connecting", "Getting live servers from the NEOX server.")
		end
	end

	LiveFinder.tick()
end
t4.LiveFinder.guiStep = function()
	local LiveFinder = t4.LiveFinder

	if v52("finderGui") then
		if not LiveFinder.gui or not LiveFinder.gui.Parent or not LiveFinder.box or not LiveFinder.status then
			if os.clock() - (LiveFinder.builtAt or 0) < 5 then
				return
			end

			LiveFinder.builtAt = os.clock()
			LiveFinder.close()

			if not pcall(LiveFinder.build) then
				LiveFinder.close()

				return
			end
		end

		LiveFinder.fetch()
		pcall(LiveFinder.refresh)
		pcall(LiveFinder.tick)
	elseif LiveFinder.gui then
		LiveFinder.close()
	end
end

local v3743, t306, v3745, t307

do
	local t308 = {
		list = {},
		started = false
	}

	t308.start = function()
		if t308.started then
			return
		end

		t308.started = true
		task.spawn(function()
			local n62 = 0
			local n63 = 1

			while t2.alive do
				local now = os.clock()

				if now - n62 > 3 then
					n62 = now

					local realPhysicsFPS = workspace:GetRealPhysicsFPS()

					n63 = realPhysicsFPS < 25 and 3 or realPhysicsFPS < 40 and 2 or 1
				end

				local n64 = 0

				for _, v in ipairs(t308.list) do
					if v.rate * n63 <= now - v.last then
						v.last = now
						pcall(v.tick)
						n64 += 1

						if n64 >= 8 then
							task.wait()
							n64 = 0
							now = os.clock()
						end
					end
				end

				task.wait(0.1)
			end
		end)
	end

	local function v3755(p514, p515)
		pcall(function()
			p514:Set(p515)
		end)
		pcall(function()
			local value = rawget(p514, "_frame")
			local Content = value and value:FindFirstChild("Content", true)

			if Content and Content:IsA("TextLabel") and Content.Text ~= p515 then
				Content.Text = p515
			end
		end)
	end
	local function v3758(p516, p517, p518)
		if type(p516) ~= "table" then
			return
		end

		local v3759 = p518 or 0.5

		for _, v in ipairs(p517) do
			v.value = nil
			v.busy = false
			v.startedAt = 0
		end

		local function v3762()
			local t309 = {}

			for _, v in ipairs(p517) do
				local value = v.value

				if v.busy and os.clock() - v.startedAt > 4 then
					value = "Not responding"
				end

				if value ~= false then
					table.insert(t309, (v.label and v.label .. ": " or "") .. tostring(value or "Checking..."))
				end
			end

			return table.concat(t309, "\n")
		end
		local function v3767(p519)
			if p519.busy and os.clock() - p519.startedAt < 4 then
				return
			end

			local now = os.clock()

			p519.busy = true
			p519.startedAt = now
			task.spawn(function()
				local ok, result = pcall(p519.fn)

				if ok and result == false then
					p519.value = false
				elseif ok then
					p519.value = result ~= nil and tostring(result) or "None"
				else
					p519.value = "Error: " .. tostring(result):gsub("^.-:%d+: ", "")
				end

				p519.busy = false
			end)
		end

		local u3771

		local function v3772()
			if type(p516) ~= "table" then
				return true
			end

			local ok, result = pcall(function()
				local value = rawget(p516, "_frame")

				if typeof(value) ~= "Instance" then
					return true
				end

				local LayerCollector = value:FindFirstAncestorWhichIsA("LayerCollector")

				if LayerCollector and LayerCollector:IsA("ScreenGui") and not LayerCollector.Enabled then
					return false
				end

				local Parent = value

				while true do
					if not Parent or not Parent:IsA("GuiObject") then
						return true
					end

					if Parent.Visible then
						Parent = Parent.Parent

						continue
					end

					break
				end

				return false
			end)
			local v3778 = not ok or result ~= false

			return v3778
		end
		local function v3779()
			if not t2.alive or not v3772() then
				return
			end

			for _, v in ipairs(p517) do
				v3767(v)
			end

			local v3782 = v3762()

			if v3782 ~= u3771 then
				u3771 = v3782
				v3755(p516, v3782)
			end
		end

		v3755(p516, v3762())
		table.insert(t308.list, {
			rate = v3759,
			last = os.clock() - math.random() * v3759,
			tick = v3779
		})
		t308.start()
	end

	v3743 = function(p520, p521, p522)
		v3758(p520, { {
			fn = p521
		} }, p522)
	end
	t306 = {}
	v3745 = function(p523, p524)
		local ok, result = pcall(p524)

		if not ok then
			v64("NEOX HUB", p523 .. " failed to load: " .. tostring(result), "Error")
		end
	end

	local function v3785(p525, p526)
		local ok, result = pcall(p526)

		if not ok then
			v64("NEOX HUB", p525 .. " section failed: " .. tostring(result), "Error")
		end
	end

	t5.PLACEHOLDER = {
		["Loading..."] = true,
		["None Found Yet"] = true
	}

	local function v3788(p527)
		local function v3789(p528)
			if type(p528) == "table" then
				p528 = p528[1]
			end

			if type(p528) == "string" and t5.PLACEHOLDER[p528] then
				p528 = nil
			end

			t3[p527] = p528
		end

		return v3789
	end
	local function v3790(p529)
		local function v3791(p530)
			local v3792 = v96(p530)

			for k in pairs(t5.PLACEHOLDER) do
				v3792[k] = nil
			end

			t3[p529] = v3792
		end

		return v3791
	end

	t307 = {}

	local function v3794(p531, p532, p533, p534, p535)
		local v3795
		local v3796 = t5.PREMIUM[p533] ~= nil

		v3795 = p531:Toggle({
			Title = p532,
			Value = p535 == true,
			Flag = p533,
			Callback = function(p536)
				if p536 and t3.safeLock and t4.SafeLock and t4.SafeLock.BLOCK[p533] then
					v64("Safe Lock", p532 .. " is blocked while Safe Lock is on.", "Warning")
					task.defer(function()
						pcall(function()
							if v3795 and v3795.Value then
								v3795:Set(false)
							end
						end)
					end)

					return
				end

				if not v3796 or not p536 or t5.prem then
					pcall(p534, p536)

					return
				end

				t5.premiumNote(p532)
				task.defer(function()
					pcall(function()
						if v3795 and v3795.Value then
							v3795:Set(false)
						end
					end)
					t5.lockSync()
				end)
			end
		})

		if v3796 and v3795 then
			t5.lockEls[p533] = v3795

			if not (t5.prem or type(v3795.SetLocked) ~= "function") then
				pcall(v3795.SetLocked, v3795, true, "Premium Only")
			end
		end

		if v3795 and p532:sub(1, 5) == "Auto " then
			table.insert(t307, v3795)
		end

		if v3795 then
			t5.els[p533] = v3795
		end

		return v3795
	end
	local function v3797(p537, p538, p539, p540, p541, p542, p543, p544)
		local v3798 = p537
		local Slider = p537.Slider
		local t310 = {
			Title = p538,
			Step = p543 or 1,
			Value = {
				Min = p540,
				Max = p541,
				Default = p542
			},
			Flag = p539,
			Callback = function(p545)
				pcall(p544, p545)
			end
		}

		return Slider(v3798, t310)
	end
	local function v3801(p546, p547, p548)
		local _

		return p546:Button({
			Title = p547,
			Callback = function()
				task.spawn(pcall, p548)
			end
		})
	end
	local function v3805(p549, p550, p551)
		return p549:Paragraph({
			Title = p550,
			Content = p551
		})
	end

	t5.fills = {}

	local function v3806(p552)
		if type(p552) ~= "function" then
			return type(p552) == "table" and p552 or {}
		end

		local ok, result = pcall(p552)

		return ok and type(result) == "table" and result or {}
	end
	local function v3809(p553)
		local t311 = {}

		for i, v in ipairs(p553) do
			t311[i] = tostring(v)
		end

		return table.concat(t311, "|")
	end
	local function v3813(p554, p555, p556, p557)
		if type(p554) ~= "table" or type(p555) ~= "function" then
			return p554
		end

		local v3814 = p557 or v3806(p555)

		table.insert(t5.fills, {
			el = p554,
			src = p555,
			none = p556 or "None Found Yet",
			placeholder = #v3814 == 0,
			last = #v3814 > 0 and v3809(v3814) or nil,
			at = os.clock()
		})

		return p554
	end

	t5.fillStep = function()
		local now = os.clock()
		local v3816 = now - t2.startClock < 180

		for _, fill in ipairs(t5.fills) do
			if fill.placeholder and (v3816 or now - fill.at > 10) or now - fill.at > 60 then
				fill.at = now

				local v3819, v3820 = t4.timed(2, fill.src)

				if v3819 and type(v3820) == "table" then
					if #v3820 > 0 then
						local v3821 = v3809(v3820)

						if v3821 ~= fill.last then
							fill.last = v3821
							fill.placeholder = false
							pcall(function()
								fill.el:Refresh(v3820, true)
							end)
						end
					elseif not fill.marked and (not fill.placeholder or now - t2.startClock > 45) then
						fill.marked = true
						fill.placeholder = true
						fill.last = nil
						pcall(function()
							fill.el:Refresh({ fill.none }, true)
						end)
					end

					if #v3820 > 0 then
						fill.marked = false
					end
				end

				task.wait()
			end
		end
	end

	local function v3822(p558, p559, p560, p561, p562)
		local v3823 = type(p560) == "function" and p560 or nil

		if v3823 then
			p560 = v3806(v3823)
		end

		local v3824 = p560

		if type(p560) ~= "table" or #p560 == 0 then
			p560 = { "Loading..." }
		end

		local v3825 = p558:Dropdown({
			Title = p559,
			Values = p560,
			Multi = true,
			AllowNone = true,
			Flag = p561,
			Callback = v3790(p562)
		})

		if v3823 then
			v3813(v3825, v3823, nil, type(v3824) == "table" and v3824 or {})
		end

		return v3825
	end
	local function v3826(p563, p564, p565, p566, p567)
		local v3827 = type(p565) == "function" and p565 or nil

		if v3827 then
			p565 = v3806(v3827)
		end

		local v3828 = p565

		if type(p565) ~= "table" or #p565 == 0 then
			p565 = { "Loading..." }
		end

		local v3829 = p563:Dropdown({
			Title = p564,
			Values = p565,
			AllowNone = true,
			Flag = p566,
			Callback = v3788(p567)
		})

		if v3827 then
			v3813(v3829, v3827, nil, type(v3828) == "table" and v3828 or {})
		end

		if v3829 and p566 and t5.els[p566] == nil then
			t5.els[p566] = v3829
		end

		return v3829
	end
	local function v3830(p568, p569)
		if type(p569) ~= "table" or #p569 == 0 then
			return false
		end

		pcall(function()
			p568:Refresh(p569, true)
		end)

		return true
	end
	local function v3831(p570, p571, p572, p573)
		local u3832
		local v3833 = type(p572) == "function" and p572 or nil

		if v3833 then
			p572 = v3806(v3833)
		end

		local v3834 = type(p572) == "table" and p572 or {}
		local v3835 = p570
		local Dropdown = p570.Dropdown
		local t312 = {
			Title = p571
		}
		local values = type(p572) == "table" and #p572 > 0 and p572

		if not values then
			values = { p573 or "Loading..." }
		end

		t312.Values = values
		t312.AllowNone = true
		t312.Callback = function(p574)
			if type(p574) == "table" then
				p574 = p574[1]
			end

			u3832 = p574
		end

		local v3839 = Dropdown(v3835, t312)

		if v3833 then
			v3813(v3839, v3833, p573, v3834)
		end

		local function v3840()
			return u3832
		end

		return v3839, v3840
	end
	local function v3841(p575, p576, p577, p578, p579)
		return v3794(p575, p576, p577, v3788(p578), p579)
	end

	t306.buildFarm = function(p580)
		p580:Section("How To Fish")
		v3785("How To Fish", function()
			v3805(p580, "Quick Start", [[1. Pick a Fishing Method.
2. Turn on Start Fishing.
That's all you need.

Legit: slow and looks human.
Perfect: fast, and every catch is perfect.
Blatant: the fastest.
Custom: uses the Custom Settings section below.]])
		end)
		p580:Section("Start Fishing")
		v3785("Start Fishing", function()
			v3826(p580, "Fishing Method", t37.METHODS, "Method", "method")
			v3826(p580, "Blatant Speed (Only For Blatant, Max Is Premium)", {
				"Fast",
				"Faster",
				"Max"
			}, "BlatantSpeed", "blatantSpeed")
			v3805(p580, "Tip", "Blatant Speed changes how fast it catches and casts again. Shakes always go at the game's own speed limit so the catch does not break. If catches start failing, pick Fast.")

			local v3842 = v3794(p580, "Start Fishing (Casts, Shakes And Catches For You)", "StartFishing", function(p581)
				t3.autoFish = p581
				t3.autoShake = p581
				t3.autoReel = p581

				for _, v in ipairs({
					"AutoFish",
					"AutoShake",
					"AutoReel"
				}) do
					pcall(function()
						if t5.els[v] and t5.els[v].Value ~= p581 then
							t5.els[v]:Set(p581)
						end
					end)
				end
			end)

			if v3842 then
				table.insert(t307, v3842)
			end

			v3841(p580, "Safe Mode (Slower, Human Timings)", "SafeMode", "safeMode")
			v3826(p580, "Where To Stand While Fishing", {
				"Normal",
				"On The Water",
				"Floating Above Water"
			}, "FishPos", "fishPos")
		end)
		p580:Section("Status")
		v3785("Status", function()
			v3805(p580, "Tip", "Shows what the farm is doing right now. If it is waiting or paused, it says why.")

			local v3845 = v3758
			local farmStatus = v3805(p580, "Farm Status", "Checking...")
			local t313 = {
				label = "Method",
				fn = t37.methodText
			}
			local t314 = {
				label = "Gear",
				fn = t128.gear
			}

			v3845(farmStatus, {
				{
					label = "Fishing",
					fn = function()
						return t37.note
					end
				},
				t313,
				{
					label = "Selling",
					fn = function()
						return t51.note
					end
				},
				{
					label = "Last Catch",
					fn = function()
						return t2.lastCatch or "None yet"
					end
				},
				{
					label = "Caught",
					fn = function()
						return t2.caught .. " fish (" .. t128.perHour(t2.caught) .. "/h) | Perfect Streak: " .. t2.streak
					end
				},
				{
					label = "Wallet",
					fn = function()
						return v76(t15.coins()) .. " coins"
					end
				},
				t314
			}, 0.5)
		end)
		p580:Section("Pick Parts Yourself")
		v3785("Pick Parts Yourself", function()
			v3805(p580, "Tip", "Start Fishing turns these three on together. Use them one by one only if you want to do a part by hand.")
			v3841(p580, "Auto Cast", "AutoFish", "autoFish")
			v3841(p580, "Auto Shake", "AutoShake", "autoShake")
			v3841(p580, "Auto Catch (Reel)", "AutoReel", "autoReel")
		end)
		p580:Section("Extras (Work With Any Method)")
		v3785("Extras", function()
			v3805(p580, "Tip", "These add on top of the method you picked. Blatant and Perfect already cast and catch instantly. If Blatant or Perfect keeps pulling the line back, turn on Use Normal Shake Buttons.")
			v3826(p580, "Cast Quality (Empty = Method Decides)", {
				"Perfect",
				"Amazing",
				"Great",
				"Good",
				"Random"
			}, "CastQuality", "castQuality")
			v3841(p580, "Instant Cast (No Charging)", "InstantCast", "instantCast")
			v3841(p580, "Perfect Cast", "PerfectCast", "perfectCast")
			v3841(p580, "Instant Catch (No Waiting To Reel)", "InstantReel", "instantReel")
			v3841(p580, "Never Lose A Fish", "NoFail", "noFail")
			v3841(p580, "Auto Rod Ability Buttons (During Reels)", "AutoRodGames", "autoRodGames")
			v3841(p580, "Use Normal Shake Buttons (Turn On If Catches Keep Failing)", "NormalShake", "normalShake")
		end)
		p580:Section("Custom Settings (Only For Custom Method)")
		v3785("Custom Settings", function()
			v3797(p580, "Cast Power (%)", "CastPower", 10, 100, 100, 1, v3788("castPower"))
			v3797(p580, "Time Between Shakes (Seconds)", "ShakeGap", 0.05, 1, 0.15, 0.05, v3788("shakeGap"))
			v3797(p580, "Wait Before Catching (Seconds)", "ReelDelay", 0, 6, 1, 0.5, v3788("reelDelay"))
		end)
		p580:Section("Minigame Mode (Play The Reel For Real)")
		v3785("Minigame Mode", function()
			v3805(p580, "Tip", "Leave Catch Style empty for instant catches. Pick Play The Minigame to have the script play the reel bar like a player.")
			v3826(p580, "Catch Style", {
				"Instant",
				"Play The Minigame"
			}, "ReelMethod", "reelMethod")
			v3841(p580, "Pinion's Aria: Hit Every Note (More XP)", "AriaNotes", "ariaNotes")
			v3805(p580, "Tip", "With Pinion's Aria on, the script plays the reel itself and moves the bar under every falling note, so you hit them all for the most XP. Only used while you hold Pinion's Aria.")
			v3826(p580, "How It Plays", {
				"Follow Fish",
				"Lock Bar On Fish"
			}, "ReelStyle", "reelStyle")
			v3797(p580, "Bigger Reel Bar (+%)", "BarBoost", 0, 300, 0, 5, v3788("barBoost"))
			v3797(p580, "Faster Progress (+%)", "ProgBoost", 0, 500, 0, 10, v3788("progBoost"))
			v3797(p580, "Progress Multiplier (x)", "ReelSpeed", 1, 50, 1, 1, v3788("reelSpeed"))
		end)
		p580:Section("Fish Filter")
		v3785("Fish Filter", function()
			v3805(p580, "Tip", "Fish To Keep: only these fish get caught, the rest are let go right away (needs Snap Other Fish on). Fish To Skip: these fish are always let go. Leave everything empty to keep every fish.")
			p580:Input({
				Title = "Fish To Keep",
				Placeholder = "Names, comma separated",
				Flag = "KeepNames",
				Callback = function(p582)
					t3.keepNames = tostring(p582 or "")
				end
			})
			v3822(p580, "Rarities To Keep", function()
				return t17.rarityList()
			end, "KeepRarities", "keepRarities")
			v3841(p580, "Snap Other Fish (Let Them Go Instantly)", "FilterOn", "filterOn")
			p580:Input({
				Title = "Fish To Skip",
				Placeholder = "Names, comma separated",
				Flag = "SkipNames",
				Callback = function(p583)
					t3.skipNames = tostring(p583 or "")
				end
			})
			v3822(p580, "Rarities To Skip", function()
				return t17.rarityList()
			end, "SkipRarities", "skipRarities")
			v3841(p580, "Skip These Fish (Let Them Go Instantly)", "SkipOn", "skipOn")
			v3841(p580, "Skip Bloop Fish", "SkipBloop", "skipBloop")
			v3822(p580, "Alert Me On These Rarities", function()
				return t17.rarityList()
			end, "AlertRarities", "alertRarities")
			v3841(p580, "Catch Alerts", "CatchAlerts", "catchAlerts")
			v3841(p580, "Play A Sound With Catch Alerts", "CatchSound", "catchSound")
		end)
		p580:Section("Mutation Filter")
		v3785("Mutation Filter", function()
			v3805(p580, "Tip", "Only keep fish with the mutations you pick, the rest are let go right away. Type fish names to only filter those fish (for example Wyvern), or leave it empty to filter every fish.")

			local keepOnlyTheseMutations = v3822(p580, "Keep Only These Mutations", function()
				return t4.Goals.mutations()
			end, "MutFilter", "mutFilter")

			v3801(p580, "Refresh Mutations", function()
				v3830(keepOnlyTheseMutations, t4.Goals.mutations())
			end)
			p580:Input({
				Title = "Only For These Fish (Empty = All)",
				Placeholder = "Names, comma separated",
				Flag = "MutFilterFish",
				Callback = function(p584)
					t3.mutFilterFish = tostring(p584 or "")
				end
			})
			v3841(p580, "Mutation Filter", "MutFilterOn", "mutFilterOn")
		end)
		p580:Section("Value Filter")
		v3785("Value Filter", function()
			v3805(p580, "Tip", "The hub works out what the hooked fish is worth (weight, shiny, sparkling, mutation) before you catch it. Fish worth less than your number are let go straight away, so your backpack only fills with money fish.")
			p580:Input({
				Title = "Let Fish Go If Worth Less Than (Coins)",
				Placeholder = "Example: 5000",
				Flag = "ValueMin",
				Callback = function(p585)
					local v3850 = tostring(p585 or ""):gsub("[^%d]", "")

					t3.valueMin = tonumber(v3850) or 0
				end
			})
			v3841(p580, "Always Keep Shiny, Sparkling And Alpha", "KeepSpecial", "keepSpecial")
			v3841(p580, "Always Keep Fish Missing From My Bestiary", "KeepNew", "keepNew")
			v3841(p580, "Value Filter", "ValueFilterOn", "valueFilterOn")
		end)
		p580:Section("Guard Big Catches")
		v3785("Guard Big Catches", function()
			v3805(p580, "Tip", "When the hooked fish is worth more than your number (or is Shiny, Sparkling, Alpha or mutated if you leave it at 0), the hub makes sure it gets caught. Streak Breaker and every filter skip that fish, and a HOOKED banner shows what's on the line.")
			p580:Input({
				Title = "Guard Fish Worth More Than (Coins, 0 = Any Special Fish)",
				Placeholder = "Example: 250000",
				Flag = "GuardValue",
				Callback = function(p586)
					local v3851 = tostring(p586 or ""):gsub("[^%d]", "")

					t3.guardValue = tonumber(v3851) or 0
				end
			})
			v3841(p580, "Guard Big Catches", "GuardOn", "guardOn")
		end)
		p580:Section("Streak Breaker")
		v3785("Streak Breaker", function()
			v3805(p580, "Tip", "Makes your catches look a bit less perfect so you look like a real player. You only need this if you worry about getting reported.")
			v3841(p580, "Streak Breaker (Makes A Non Perfect Catch Every Few Fish)", "StreakBreaker", "streakBreaker")
			v3841(p580, "Blatant Streak Breaker (Lets One Fish Go Every 15 To 25)", "HardStreak", "hardStreak")
			v3797(p580, "Imperfect Catches (%)", "Imperfect", 0, 100, 0, 5, v3788("imperfect"))
		end)
		p580:Section("Rod")
		v3785("Rod", function()
			v3805(p580, "Tip", "Pick the rod and bait you want to use, or let the script equip your best one.")
			v3841(p580, "Auto Equip Best Rod (Most Luck)", "BestRod", "bestRod")

			local rodToUse = v3826(p580, "Rod To Use", function()
				return t15.ownedRods()
			end, "RodPick", "rodPick")

			v3841(p580, "Auto Equip Rod", "AutoEquipRod", "autoEquipRod")
			v3826(p580, "Day Rod", function()
				return t15.ownedRods()
			end, "DayRod", "dayRod")
			v3826(p580, "Night Rod", function()
				return t15.ownedRods()
			end, "NightRod", "nightRod")
			v3841(p580, "Swap Rods For Day And Night", "DayNightRods", "dayNightRods")
			v3743(v3805(p580, "Day And Night Rods", "Off"), function()
				return t4.DayNight.text()
			end, 3)
			v3801(p580, "Refresh My Rods", function()
				if not v3830(rodToUse, t15.ownedRods()) then
					v64("Rods", "Your rods haven't loaded yet, try again in a moment.", "Warning")
				end
			end)
			v3841(p580, "Auto Grab Ollie Otter Treasure", "AutoOllie", "autoOllie")
		end)
		p580:Section("Rod Modes")
		v3785("Rod Modes", function()
			v3805(p580, "Tip", "Some rods have more than one mode. Pick the modes you want and it switches between them on a timer.")

			local u3853
			local v3854 = p580:Dropdown({
				Title = "Switch Rod Mode To",
				Values = #t61.list() > 0 and t61.list() or { "Your Rod Has No Modes" },
				AllowNone = true,
				Callback = function(p587)
					if type(p587) == "table" then
						p587 = p587[1]
					end

					u3853 = p587
				end
			})

			v3813(v3854, t61.list, "Your Rod Has No Modes")
			v3801(p580, "Switch Mode", function()
				if not u3853 or not table.find(t61.list(), u3853) then
					v64("Rod Modes", "Pick one of your rod's modes first.", "Warning")

					return
				end

				v64("Rod Modes", t61.set(u3853) and "Switched to " .. u3853 .. "." or "The game didn't accept that mode.", "Info")
			end)

			local modesToRotate = v3822(p580, "Modes To Rotate", function()
				return t61.list()
			end, "ModePicks", "modePicks")

			v3797(p580, "Switch Mode Every (Minutes)", "ModeMins", 1, 120, 10, 1, v3788("modeMins"))
			v3841(p580, "Auto Change Rod Modes", "AutoModes", "autoModes")
			v3801(p580, "Refresh Modes For My Rod", function()
				local v3856 = t61.list()

				if not v3830(v3854, v3856) then
					v64("Rod Modes", "Your current rod has no modes.", "Warning")

					return
				end

				v3830(modesToRotate, v3856)
			end)
			v3743(v3805(p580, "Rod Mode Status", "Checking..."), function()
				return "Current Mode: " .. tostring(t61.current() or "None") .. "\n" .. t61.note
			end, 2)
		end)
		p580:Section("Rod Skin")
		v3785("Rod Skin", function()
			v3805(p580, "Tip", "Changes how your rod looks. Only the look changes, not the stats.")

			local u3857
			local v3858 = p580:Dropdown({
				Title = "Rod Skin",
				Values = #t62.list() > 0 and t62.list() or { "No Skins For This Rod" },
				AllowNone = true,
				Callback = function(p588)
					if type(p588) == "table" then
						p588 = p588[1]
					end

					u3857 = p588
				end
			})

			v3813(v3858, t62.list, "No Skins For This Rod")
			v3801(p580, "Apply Skin", function()
				if not u3857 or not table.find(t62.list(), u3857) then
					v64("Rod Skin", "Pick a skin you own first.", "Warning")

					return
				end

				local ChangeRodSkin, v3860 = t14.invoke("RF/ChangeRodSkin", 10, t15.rodName(), u3857)

				v64("Rod Skin", ChangeRodSkin and v3860 ~= false and "Now using " .. u3857 .. "." or "The game didn't accept that skin.", "Info")
			end)
			v3801(p580, "Refresh My Skins", function()
				if not v3830(v3858, t62.list()) then
					v64("Rod Skin", "No skins found for your rod.", "Warning")
				end
			end)
		end)
		p580:Section("Fish Hunter")
		v3785("Fish Hunter", function()
			v3805(p580, "Tip", "Type a fish name to see where it lives. Go Fish For It takes you there and keeps fishing there.")

			local fishInfo = v3805(p580, "Fish Info", "Type a fish name below")

			p580:Input({
				Title = "Fish To Hunt",
				Placeholder = "Any fish name, even part of it",
				Flag = "HuntFish",
				Callback = function(p589)
					t3.huntFish = tostring(p589 or "")

					local v3862 = t4.FishHunt.find(t3.huntFish)
					local v3863 = v3862 and t4.FishHunt.info(v3862) or "Couldn't find that fish"

					if not pcall(function()
						fishInfo:SetDesc(v3863)
					end) then
						pcall(function()
							fishInfo:Set({
								Title = "Fish Info",
								Content = v3863
							})
						end)
					end
				end
			})
			v3841(p580, "Use Its Favourite Bait", "HuntBait", "huntBait")
			v3801(p580, "Go Fish For It", function()
				local v3864 = t4.FishHunt.start(t3.huntFish)

				v64("Fish Hunter", t4.FishHunt.note, v3864 and "Success" or "Warning")
			end)
			v3743(v3805(p580, "Fish Hunter Status", "Checking..."), function()
				return t4.FishHunt.note
			end, 2)
		end)
		p580:Section("Auto Bestiary")
		v3785("Auto Bestiary", function()
			v3805(p580, "Tip", "Goes from island to island and fishes at each one so you catch the fish missing from your bestiary.")
			v3743(v3805(p580, "Bestiary", "Checking..."), t35.text, 3)
			v3797(p580, "Zone Time (Minutes)", "ZoneMins", 5, 90, 20, 5, v3788("zoneMins"))
			v3841(p580, "Auto Bestiary", "AutoBestiary", "autoBestiary")
		end)
		p580:Section("Roaming Fish")
		v3785("Roaming Fish", function()
			v3805(p580, "Tip", "Some rare fish swim around the map. This shows where they are and can alert you.")
			v3841(p580, "Roaming Fish ESP", "EspRoaming", "espRoaming")
			v3797(p580, "Fish ESP Distance (Studs)", "RoamDist", 100, 20000, 2000, 100, v3788("roamDist"))
			v3822(p580, "Hide Rarities In ESP", function()
				return t17.rarityList()
			end, "RoamHide", "roamHide")
			v3822(p580, "Rare Fish Sound For These Rarities", function()
				return t17.rarityList()
			end, "RoamAlertRarities", "roamAlertRarities")
			v3841(p580, "Rare Fish Sound", "RoamAlerts", "roamAlerts")
		end)
		p580:Section("Rare Fish Sniper")
		v3785("Rare Fish Sniper", function()
			v3805(p580, "Tip", "The moment a roaming fish of the rarities you pick shows up, it takes you right next to it and follows it for the seconds below so you can harpoon it. Auto Harpoon Minigame finishes the catch. Then it brings you back to fishing.")
			v3822(p580, "Snipe These Rarities", function()
				return t17.rarityList()
			end, "SniperRarities", "sniperRarities")
			v3797(p580, "Stay With It For (Seconds)", "SniperSecs", 5, 80, 30, 5, v3788("sniperSecs"))
			v3841(p580, "Rare Fish Sniper", "SniperOn", "sniperOn")
			v3743(v3805(p580, "Sniper Status", "Off"), function()
				return t4.Sniper.note
			end, 1)
		end)
		p580:Section("Harpoon And Spear")
		v3785("Harpoon And Spear", function()
			v3805(p580, "Tip", "Wins the harpoon and spear fishing minigames for you.")
			v3841(p580, "Auto Harpoon Minigame", "AutoHarpoon", "autoHarpoon")
			v3841(p580, "Auto Spear Minigame", "AutoSpear", "autoSpear")
		end)
		p580:Section("Safety And Recovery")
		v3785("Safety And Recovery", function()
			v3805(p580, "Tip", "Fixes the farm if it gets stuck, for example when nothing bites for too long.")
			v3841(p580, "Stall Recovery (Recast If Nothing Bites)", "StallOn", "stallOn")
			v3797(p580, "Recast After (Seconds)", "StuckSecs", 15, 120, 40, 5, v3788("stuckSecs"))
			v3841(p580, "Anti Fling While Fishing", "Freeze", "freeze")
			v3801(p580, "Save This As My Fishing Spot", function()
				if t22.save() then
					v64("Fishing Spot", "Saved. Turn on Stay At My Fishing Spot to always fish here.", "Success")
				end
			end)
			v3841(p580, "Stay At My Fishing Spot", "UseSpot", "useSpot")
			v3801(p580, "Go To My Fishing Spot", function()
				if not t22.back() then
					v64("Fishing Spot", "Save a fishing spot first.", "Warning")
				end
			end)
		end)
	end
	t306.buildSell = function(p590)
		p590:Section("Selling")
		v3785("Selling", function()
			v3805(p590, "Tip", "Sells your fish for you. Favourited fish are never sold. Pick rarities if you only want to sell those.")
			v3743(v3805(p590, "Sell Status", "Checking..."), function()
				return t51.note .. "\nFish You Can Sell: " .. t51.fishCount() .. "\nInventory Worth: " .. t93.text() .. "\nSold " .. t2.sells .. " times this session"
			end, 1)
			v3841(p590, "Auto Sell Fish", "AutoSell", "autoSell")
			v3797(p590, "Sell When I Have This Many Fish (0 = Off)", "SellEvery", 0, 500, 50, 5, v3788("sellEvery"))
			v3797(p590, "Also Sell Every (Minutes, 0 = Off)", "SellMins", 0, 120, 0, 5, v3788("sellMins"))
			p590:Input({
				Title = "Also Sell When My Fish Are Worth (Coins, 0 = Off)",
				Placeholder = "Example: 500000",
				Flag = "SellWorth",
				Callback = function(p591)
					local v3865 = tostring(p591 or ""):gsub("[^%d]", "")

					t3.sellWorth = tonumber(v3865) or 0
				end
			})
			v3841(p590, "Sell From Anywhere (Needs The Sell Anywhere Pass)", "SellAnywhere", "sellAnywhere")
			v3822(p590, "Only Sell These Rarities (None = All)", function()
				return t17.rarityList()
			end, "SellRarities", "sellRarities")
			v3841(p590, "Walk To The Merchant When Close", "SellWalk", "sellWalk")
			v3797(p590, "Walk Range (Studs)", "WalkRange", 50, 1000, 300, 25, v3788("walkRange"))
			v3801(p590, "Sell All Fish Now", function()
				t51.now(true)
			end)
			v3801(p590, "Sell The Fish In My Hand", function()
				local v3866, v3867 = t4.Sell2.held()
				local v3868 = v64
				local s13 = "Sell"
				local v3870 = v3866 and v3867

				if not v3870 then
					v3870 = tostring(v3867 or "The merchant didn't take it")
				end

				v3868(s13, v3870, v3866 and "Success" or "Warning")
			end)
			v3801(p590, "Sell Everything In My Storage", function()
				local v3871, v3872 = t4.Sell2.storage()
				local v3873 = v64
				local s14 = "Sell"
				local v3875 = v3871 and v3872

				if not v3875 then
					v3875 = tostring(v3872 or "The merchant didn't take it")
				end

				v3873(s14, v3875, v3871 and "Success" or "Warning")
			end)
		end)
		p590:Section("Shady Merchant")
		v3785("Shady Merchant", function()
			v3805(p590, "Tip", "The Shady merchant pays in S$ instead of coins. Turn on the toggle to make Auto Sell sell to him instead of the normal merchant. If he isn't loaded, it sells to the normal merchant.")
			v3841(p590, "Auto Sell To The Shady Merchant (Gives S$)", "SellShady", "sellShady")
			v3801(p590, "Sell Everything To The Shady Merchant Now", function()
				local v3876, v3877 = t4.Sell2.shady()
				local v3878 = v64
				local s15 = "Shady Merchant"
				local v3880 = v3876 and v3877

				if not v3880 then
					v3880 = tostring(v3877 or "He didn't take it")
				end

				v3878(s15, v3880, v3876 and "Success" or "Warning")
			end)
		end)
		p590:Section("Sell Preview")
		v3785("Sell Preview", function()
			v3805(p590, "Tip", "Shows what you would get if you sold right now, and your last sells this session.")
			v3743(v3805(p590, "If I Sell Now", "Checking..."), t4.Value.sellText, 5)
			v3743(v3805(p590, "Sell History", "No sells yet this session"), t4.SellLog.text, 2)
		end)
		p590:Section("Storage")
		v3785("Storage", function()
			v3805(p590, "Tip", "Moves fish worth more than your number into your storage, so they can't be sold by accident and your backpack stays free.")
			p590:Input({
				Title = "Store Fish Worth More Than (Coins)",
				Placeholder = "Example: 200000",
				Flag = "StoreValue",
				Callback = function(p592)
					local v3881 = tostring(p592 or ""):gsub("[^%d]", "")

					t3.storeValue = tonumber(v3881) or 0
				end
			})
			v3841(p590, "Auto Store Valuable Fish", "AutoStore", "autoStore")
			v3743(v3805(p590, "Storage Status", "Off"), function()
				return t4.Store.note
			end, 3)
		end)
		p590:Section("My Most Valuable Fish")
		v3785("My Most Valuable Fish", function()
			v3805(p590, "Tip", "Your 10 most valuable fish right now, worked out the same way the game prices them (weight, shiny, sparkling and mutation). Use Favourite Fish Worth More Than to protect the expensive ones from selling.")
			v3743(v3805(p590, "Top 10 By Value", "Checking..."), t4.Value.topText, 8)
		end)
		p590:Section("Protect My Best Fish")
		v3785("Protect My Best Fish", function()
			v3805(p590, "Tip", "Favourites your best fish so they never get sold.")
			v3822(p590, "Favourite These Rarities", function()
				return t17.rarityList()
			end, "FavRarities", "favRarities")
			v3841(p590, "Favourite Every Mutated Fish", "FavMutated", "favMutated")
			v3822(p590, "Or Only Favourite These Mutations", function()
				return t4.Goals.mutations()
			end, "FavMuts", "favMuts")
			v3841(p590, "Favourite Shiny And Sparkling Fish", "FavShiny", "favShiny")
			v3797(p590, "Favourite Fish Heavier Than (kg, 0 = Off)", "FavWeight", 0, 5000, 0, 10, v3788("favWeight"))
			p590:Input({
				Title = "Favourite Fish Worth More Than (Coins, 0 = Off)",
				Placeholder = "Example: 50000",
				Flag = "FavValue",
				Callback = function(p593)
					local v3882 = tostring(p593 or ""):gsub("[^%d]", "")

					t3.favValue = tonumber(v3882) or 0
				end
			})
			v3841(p590, "Auto Favourite Fish (Selling Skips Them)", "AutoFav", "autoFav")
			v3743(v3805(p590, "Favourite Status", "Checking..."), function()
				return t50.note
			end, 2)
			v3801(p590, "Favourite Matching Fish Now", function()
				v64("Favourite", "Favourited " .. t4.Bag.favAll(true) .. " fish.", "Success")
			end)
			v3801(p590, "Unfavourite Every Fish", function()
				v64("Favourite", "Unfavourited " .. t4.Bag.favAll(false) .. " fish.", "Info")
			end)
		end)
		p590:Section("Mutation Factory")
		v3785("Mutation Factory", function()
			v3805(p590, "Tip", "Goes through your backpack by itself: picks your most valuable fish, holds it and appraises it until it gets what you set in Appraise below (mutation, shiny, worth or weight), then moves on to the next one. It uses the same coin limit, budget and speed as Appraise. Fishing pauses while it works.")
			p590:Input({
				Title = "Only Fish Worth At Least (Coins, 0 = Any)",
				Placeholder = "Example: 50000",
				Flag = "FactoryMin",
				Callback = function(p594)
					local v3883 = tostring(p594 or ""):gsub("[^%d]", "")

					t3.factoryMin = tonumber(v3883) or 0
				end
			})
			v3797(p590, "Give Up On A Fish After (Tries)", "FactoryTries", 1, 200, 30, 1, v3788("factoryTries"))
			v3841(p590, "Mutation Factory", "FactoryOn", "factoryOn")
			v3743(v3805(p590, "Factory Status", "Off"), function()
				return t4.Factory.note
			end, 1)
		end)
		p590:Section("Appraise")
		v3785("Appraise", function()
			v3805(p590, "Tip", "Appraising re-rolls a fish to try for a mutation. Every try costs coins, so set a coin limit.")
			v3826(p590, "Appraise Until It Gets", {
				"Mutation",
				"Shiny",
				"Sparkling",
				"Shiny Or Sparkling"
			}, "AppraiseFor", "appraiseFor")
			v3797(p590, "Or Stop When It Weighs At Least (kg, 0 = Off)", "AppraiseWeight", 0, 5000, 0, 5, v3788("appraiseWeight"))

			local v3884 = v3822(p590, "Or Stop Only On These Mutations (Like Petrified)", function()
				return t4.Goals.mutations()
			end, "AppraiseMuts", "appraiseMuts")

			v3801(p590, "Refresh Mutations", function()
				v3830(v3884, t4.Goals.mutations())
			end)
			p590:Input({
				Title = "Or Stop When It's Worth At Least (Coins, 0 = Off)",
				Placeholder = "Example: 1000000",
				Flag = "AppraiseWorth",
				Callback = function(p595)
					local v3885 = tostring(p595 or ""):gsub("[^%d]", "")

					t3.appraiseWorth = tonumber(v3885) or 0
				end
			})
			v3797(p590, "Time Between Appraises (Seconds)", "AppraiseGap", 0.3, 5, 1, 0.1, v3788("appraiseGap"))
			v3797(p590, "Stop If My Coins Drop Below", "AppraiseKeep", 0, 1000000, 0, 1000, v3788("appraiseKeep"))
			v3797(p590, "Spend At Most (Coins, 0 = No Limit)", "AppraiseBudget", 0, 10000000, 0, 5000, v3788("appraiseBudget"))
			v3841(p590, "Use The Appraiser NPC Instead (No Pass Needed)", "AppraiseNpc", "appraiseNpc")
			v3841(p590, "Auto Appraise Held Fish", "AutoAppraise", "autoAppraise")
			v3801(p590, "Appraise Held Fish Once", function()
				local v3886 = t94.once()

				v64("Appraise", v3886 and "Appraised!" or "Needs the Appraise Anywhere pass, coins and a fish in your hand.", v3886 and "Success" or "Warning")
			end)
			v3743(v3805(p590, "Appraise Status", "Checking..."), function()
				local v3887 = t94.held()

				return t94.note .. "\nHolding: " .. (v3887 and t49.label(v3887) or "Nothing")
			end, 1)
		end)
		p590:Section("Backpack")
		v3785("Backpack", function()
			v3805(p590, "Tip", "A quick look at what is in your backpack.")
			v3743(v3805(p590, "Backpack Summary", "Checking..."), t4.Bag.summary, 5)
			v3801(p590, "Copy My Backpack List", function()
				v33:Copy(t4.Bag.list())
				v64("Backpack", "Copied your fish list.", "Success")
			end)
		end)
		p590:Section("Backpack Search")
		v3785("Backpack Search", function()
			v3805(p590, "Tip", "Type a fish name (or part of it) to see how many you have, their weights and mutations. You can favourite or unfavourite all of them at once.")

			local results = v3805(p590, "Results", "Type a fish name below")

			p590:Input({
				Title = "Search My Backpack",
				Placeholder = "Fish name",
				Flag = "BagSearch",
				Callback = function(p596)
					t3.bagSearch = tostring(p596 or "")

					local v3889 = t4.Bag.search(t3.bagSearch)

					if not pcall(function()
						results:SetDesc(v3889)
					end) then
						pcall(function()
							results:Set({
								Title = "Results",
								Content = v3889
							})
						end)
					end
				end
			})
			v3801(p590, "Favourite All Of These", function()
				v64("Backpack", "Favourited " .. t4.Bag.favName(t3.bagSearch, true) .. " fish.", "Success")
			end)
			v3801(p590, "Unfavourite All Of These", function()
				v64("Backpack", "Unfavourited " .. t4.Bag.favName(t3.bagSearch, false) .. " fish.", "Info")
			end)
		end)
		p590:Section("Aquarium")
		v3785("Aquarium", function()
			v3805(p590, "Tip", "Claims your aquarium rewards and keeps its boost going.")
			v3841(p590, "Auto Claim Aquarium", "AutoAquarium", "autoAquarium")
			p590:Input({
				Title = "Aquarium Boost",
				Placeholder = "Fish Chow",
				Flag = "BoostName",
				Callback = function(p597)
					t3.boostName = tostring(p597 or "") ~= "" and tostring(p597) or "Fish Chow"
				end
			})
			v3841(p590, "Auto Buy Boost", "AutoBoostBuy", "autoBoostBuy")
			v3841(p590, "Auto Use Boost", "AutoBoostUse", "autoBoostUse")
		end)
	end
	t306.buildShop = function(p598)
		p598:Section("Coin Safety")
		v3785("Coin Safety", function()
			v3805(p598, "Tip", "Set a number of coins the hub will never go under when buying. Every buy in the hub (Shop, Auto Buy, rods) stops before your coins drop below this.")
			p598:Input({
				Title = "Never Spend Below (Coins, 0 = Off)",
				Placeholder = "Example: 100000",
				Flag = "CoinReserve",
				Callback = function(p599)
					local v3890 = tostring(p599 or ""):gsub("[^%d]", "")

					t3.coinReserve = tonumber(v3890) or 0
				end
			})
		end)
		p598:Section("Shop")
		v3785("Shop", function()
			v3805(p598, "Tip", "Buys items and rods from the shops with coins. Nothing here ever spends Robux. Shops have to be loaded, so go near one if a list is empty.")

			local item, v3892 = v3831(p598, "Item", function()
				return t105.names("item")
			end, "Go Near A Shop And Refresh")
			local n65 = 1

			v3797(p598, "Buy Amount", "BuyAmount", 1, 100, 1, 1, function(p600)
				n65 = p600
			end)
			v3801(p598, "Buy Now", function()
				local v3894, v3895 = t105.go(v3892(), n65)
				local v3896 = v64
				local s16 = "Shop"
				local note = v3894 and t105.note

				if not note then
					note = tostring(v3895 or "Pick an item first.")
				end

				v3896(s16, note, v3894 and "Success" or "Warning")
			end)
			v3801(p598, "Buy As Many As I Can Afford", function()
				local v3899 = v3892() and t105.items()[v3892()]

				if not v3899 or not v3899.price or not (v3899.price > 0) then
					v64("Shop", "Pick an item first.", "Warning")

					return
				end

				local v3900 = math.max(math.floor(t15.coins() / v3899.price), 0)

				if v3900 < 1 then
					v64("Shop", "Not enough coins.", "Warning")

					return
				end

				local v3901, v3902 = t105.go(v3899.name, math.min(v3900, 1000))

				v64("Shop", v3901 and t105.note or tostring(v3902), v3901 and "Success" or "Warning")
			end)

			local rod, v3904 = v3831(p598, "Rod", function()
				return t105.names("rod")
			end, "Go Near A Rod Shop And Refresh")

			v3801(p598, "Buy Rod", function()
				local v3905, v3906 = t105.go(v3904(), 1)
				local v3907 = v64
				local s17 = "Shop"
				local note = v3905 and t105.note

				if not note then
					note = tostring(v3906 or "Pick a rod first.")
				end

				v3907(s17, note, v3905 and "Success" or "Warning")
			end)
			v3801(p598, "Buy Every Rod I Can Afford", function()
				local v3910 = t105.allRods()

				v64("Shop", v3910 > 0 and "Bought " .. v3910 .. " rod(s)." or "No new rods you can afford nearby.", "Info")
			end)
			v3801(p598, "Buy One Aurora Totem", function()
				local v3911, v3912 = t105.go("Aurora Totem", 1)

				v64("Shop", v3911 and t105.note or tostring(v3912), v3911 and "Success" or "Warning")
			end)
			v3801(p598, "Refresh Shop Items", function()
				v3830(item, t105.names("item"))
				v3830(rod, t105.names("rod"))
			end)
			v3822(p598, "Keep These Items In Stock", function()
				return t105.names("item")
			end, "BuyPicks", "buyPicks")
			v3797(p598, "Keep In Backpack", "KeepCount", 1, 50, 5, 1, v3788("keepCount"))
			v3841(p598, "Stop Auto Buy If A Buy Fails", "BuyStopFail", "buyStopFail")
			v3841(p598, "Auto Buy To Keep Them In Stock", "AutoBuyItems", "autoBuyItems")
		end)
		p598:Section("Price List")
		v3785("Price List", function()
			v3805(p598, "Tip", "Everything the loaded shops sell, cheapest first, with how many you can afford after your Coin Reserve. Rods you already own are marked.")
			v3743(v3805(p598, "Shop Prices", "Checking..."), t105.priceText, 3)
		end)
		p598:Section("New Rods")
		v3785("New Rods", function()
			v3805(p598, "Tip", "Checks the loaded rod shops every minute and buys any rod you don't own yet that you can afford, cheapest first. It respects your Coin Reserve.")
			v3841(p598, "Auto Buy New Rods I Can Afford", "AutoBuyRods", "autoBuyRods")
		end)
		p598:Section("Kaito's Shop")
		v3785("Kaito's Shop", function()
			v3805(p598, "Tip", "Kaito sells rods and items at Skycrest for coins. Type what you want and it buys them as soon as they're in stock, keeping your Coin Reserve. It only buys with coins and never uses the Robux refresh.")
			p598:Input({
				Title = "Items To Buy From Kaito",
				Placeholder = "Names, comma separated",
				Flag = "KaitoWant",
				Callback = function(p601)
					t3.kaitoWant = tostring(p601 or "")
				end
			})
			v3841(p598, "Auto Buy From Kaito", "KaitoAuto", "kaitoAuto")
			v3743(v3805(p598, "Kaito Status", "Off"), function()
				return t4.Kaito.note
			end, 2)
			v3743(v3805(p598, "Kaito's Shop Right Now", "Checking..."), t4.Kaito.text, 10)
		end)
		p598:Section("Open Shop Menus")
		v3785("Open Shop Menus", function()
			v3805(p598, "Tip", "Opens the game's own shop and menu screens from anywhere. Some shops only show their items after you've visited them once.")

			for _, v in ipairs(t4.Menus.LIST) do
				v3801(p598, "Open " .. v[1], function()
					if not t4.Menus.open(v) then
						v64("Menus", "Couldn't open " .. v[1] .. " right now.", "Warning")
					end
				end)
			end
		end)
		p598:Section("Black Market")
		v3785("Black Market", function()
			v3805(p598, "Tip", "Open the Black Market once so the hub can see what it sells. Type the items you want and it buys them with coins the moment they're in stock, keeping your Coin Reserve. Nothing here ever spends Robux.")
			p598:Input({
				Title = "Items To Buy From The Black Market",
				Placeholder = "Names, comma separated",
				Flag = "BmWant",
				Callback = function(p602)
					t3.bmWant = tostring(p602 or "")
				end
			})
			v3841(p598, "Auto Buy From The Black Market", "BmAuto", "bmAuto")
			v3743(v3805(p598, "Black Market Right Now", "Checking..."), t4.BM.text, 3)
		end)
		p598:Section("Daily Shop")
		v3785("Daily Shop", function()
			v3805(p598, "Tip", "Buys the items you type from the Daily Shop when they show up. Robux items are skipped.")
			p598:Input({
				Title = "Items To Buy",
				Placeholder = "Names, comma separated",
				Flag = "ShopWant",
				Callback = function(p603)
					t3.shopWant = tostring(p603 or "")
				end
			})
			v3841(p598, "Auto Buy These From The Daily Shop", "AutoShop", "autoShop")
			v3743(v3805(p598, "Daily Shop Today", "Checking..."), t101.text, 3)
		end)
		p598:Section("Codes")
		v3785("Codes", function()
			v3805(p598, "Tip", "Redeems game codes for free rewards. When new codes come out, type them in Extra Codes.")
			p598:Input({
				Title = "Extra Codes",
				Placeholder = "NEWCODE1, NEWCODE2",
				Flag = "CodesExtra",
				Callback = function(p604)
					t3.codesExtra = tostring(p604 or "")
				end
			})
			v3801(p598, "Redeem All Codes", function()
				v64("Codes", "Tried " .. t108.redeemAll() .. " code(s). Check the results below.", "Info")
			end)
			v3841(p598, "Auto Redeem Codes", "AutoCodes", "autoCodes")
			v3743(v3805(p598, "Code Results", "Checking..."), t108.text, 2)
		end)
	end
	t306.buildGear = function(p605)
		p605:Section("Use Any Item")
		v3785("Use Any Item", function()
			v3805(p605, "Tip", "Pick any item from your backpack (potions, totems, consumables) to use it now, or use it again and again on a timer.")

			local item = v3826(p605, "Item", function()
				return t4.UseAny.names()
			end, "UseItem", "useItem")

			v3801(p605, "Refresh Items", function()
				v3830(item, t4.UseAny.names())
			end)
			v3801(p605, "Use It Now", function()
				if type(t3.useItem) ~= "string" or not t4.Use.item(t3.useItem) then
					v64("Use Item", "Pick an item you have first.", "Warning")
				end
			end)
			v3797(p605, "Use Every (Minutes)", "UseItemMins", 1, 120, 10, 1, v3788("useItemMins"))
			v3841(p605, "Auto Use This Item", "AutoUseItem", "autoUseItem")
			v3743(v3805(p605, "Use Item Status", "Checking..."), function()
				return t4.UseAny.note
			end, 3)
		end)
		p605:Section("XP Rush")
		v3785("XP Rush", function()
			v3805(p605, "Tip", "The moment the server gets an XP boost, it goes to the best XP spot you can reach and fishes there for the whole boost, then brings you back to your own spot. Levels fly.")
			v3841(p605, "XP Rush", "XpRush", "xpRush")
			v3743(v3805(p605, "XP Rush Status", "Off"), function()
				return t4.XpRush.note
			end, 3)
		end)
		p605:Section("Weather Keeper")
		v3785("Weather Keeper", function()
			v3805(p605, "Tip", "Keeps the weather you want up all the time. When none of your weathers are active, it uses one of your totems that makes them, for example an Aurora Totem for Aurora Borealis. It only uses totems you already own.")
			v3822(p605, "Weathers To Keep", function()
				return t4.Weather.options()
			end, "KeepWeathers", "keepWeathers")
			v3841(p605, "Weather Keeper", "WeatherKeep", "weatherKeep")
			v3743(v3805(p605, "Weather Keeper Status", "Off"), function()
				return t4.Weather.note
			end, 3)
		end)
		p605:Section("Luck Stacker")
		v3785("Luck Stacker", function()
			v3805(p605, "Tip", "Saves your luck items for the best moments. When the server gets a luck, mutation, shiny or XP boost, or a hunt shows up, it uses the items you pick so the boosts stack. Each item is used again after the minutes below while the boost lasts.")
			v3822(p605, "Items To Use During Boosts", function()
				return t4.UseAny.names()
			end, "LuckItems", "luckItems")
			v3797(p605, "Use Each Item Again After (Minutes)", "LuckMins", 1, 60, 15, 1, v3788("luckMins"))
			v3841(p605, "Luck Stacker", "LuckStack", "luckStack")
			v3743(v3805(p605, "Luck Stacker Status", "Off"), function()
				return t4.Luck.note
			end, 2)
		end)
		p605:Section("Bait")
		v3785("Bait", function()
			v3805(p605, "Tip", "Bait changes which fish you catch and how lucky you are. Best Bait picks the best one you own.")

			local baitToUse = v3826(p605, "Bait To Use", function()
				return t15.ownedBaits()
			end, "BaitPick", "baitPick")

			v3841(p605, "Auto Equip This Bait", "AutoBait", "autoBait")
			v3841(p605, "Auto Equip My Best Bait", "BestBait", "bestBait")
			v3822(p605, "Bait Cycle (Uses The Next One When One Runs Out)", function()
				return t15.ownedBaits()
			end, "BaitCycle", "baitCycle")
			v3841(p605, "Bait Cycle", "BaitCycleOn", "baitCycleOn")
			v3841(p605, "Tell Me When My Bait Runs Out", "BaitWarn", "baitWarn")
			v3801(p605, "Refresh My Baits", function()
				if not v3830(baitToUse, t15.ownedBaits()) then
					v64("Bait", "No bait found yet, try again in a moment.", "Warning")
				end
			end)
		end)
		p605:Section("Totems")
		v3785("Totems", function()
			v3805(p605, "Tip", "Totems change the weather or the time of day. Pick which ones to use and how often.")

			local totemsToUse = v3822(p605, "Totems To Use", function()
				return t55.owned()
			end, "TotemPicks", "totemPicks")

			v3841(p605, "Auto Use Totems", "AutoTotems", "autoTotems")
			v3797(p605, "Use Each Totem Every (Minutes)", "TotemMins", 1, 60, 15, 1, v3788("totemMins"))
			v3841(p605, "Only Use Aurora Totems At Night", "AuroraNight", "auroraNight")
			v3826(p605, "Keep It Day Or Night (Uses Sundial Totems)", {
				"Off",
				"Day",
				"Night"
			}, "KeepTime", "keepTime")
			v3801(p605, "Refresh My Totems", function()
				if not v3830(totemsToUse, t55.owned()) then
					v64("Totems", "You don't have any totems.", "Warning")
				end
			end)
			v3743(v3805(p605, "Totem Status", "Checking..."), function()
				return t55.note .. "\nTime: " .. (t55.night() and "Night" or "Day")
			end, 2)
		end)
		p605:Section("Hunt Totems")
		v3785("Hunt Totems", function()
			v3805(p605, "Tip", "Hunt totems summon a big hunt fish. They are only used when no other event is running.")

			local huntTotemsToUse = v3822(p605, "Hunt Totems To Use", function()
				return t55.owned()
			end, "HuntPicks", "huntPicks")

			v3797(p605, "Uses Per Totem", "HuntUses", 1, 20, 1, 1, v3788("huntUses"))
			v3826(p605, "Hunt Rod", function()
				return t15.ownedRods()
			end, "HuntRod", "huntRod")
			v3841(p605, "Auto Hunt Totem (Only When No Event Is Running)", "AutoHunt", "autoHunt")
			v3801(p605, "Refresh Totems", function()
				v3830(huntTotemsToUse, t55.owned())
			end)
			v3743(v3805(p605, "Hunt Status", "Checking..."), function()
				return t118.note
			end, 2)
		end)
		p605:Section("Crates")
		v3785("Crates", function()
			v3805(p605, "Tip", "Opens the crates you pick from your backpack.")

			local cratesToOpen = v3822(p605, "Crates To Open", function()
				return t112.owned()
			end, "CratePicks", "cratePicks")

			v3841(p605, "Auto Open Crates", "AutoCrates", "autoCrates")
			v3801(p605, "Refresh My Crates", function()
				if not v3830(cratesToOpen, t112.owned()) then
					v64("Crates", "You don't have any crates.", "Warning")
				end
			end)
			v3743(v3805(p605, "Crate Status", "Checking..."), function()
				return t112.note
			end, 2)
		end)
		p605:Section("Equipment")
		v3785("Equipment", function()
			v3805(p605, "Tip", "Equip companions, charms, halos, bobbers and titles you already own.")

			local function v3920(p606, p607, p608, p609, p610)
				local u3921
				local v3922 = v3806(p607)
				local v3923 = p605:Dropdown({
					Title = p606,
					Values = #v3922 > 0 and v3922 or { p608 },
					AllowNone = true,
					Callback = function(p611)
						if type(p611) == "table" then
							p611 = p611[1]
						end

						u3921 = p611
					end
				})

				v3801(p605, "Equip " .. p606, function()
					if not u3921 or u3921 == p608 then
						v64(p606, "Pick one first.", "Warning")

						return
					end

					local v3924, v3925 = p609(u3921)

					v64(p606, v3924 and v3925 ~= false and "Equipped " .. u3921 .. "." or "The game didn't accept that.", "Info")
				end)

				if p610 then
					v3801(p605, "Remove " .. p606, function()
						p610()
					end)
				end

				v3813(v3923, p607, p608, v3922)

				return v3923
			end

			v3920("Companion", function()
				return t89.owned("Companions")
			end, "No Companions", function(p612)
				return t14.invoke("RF/Companion/Equip", 10, p612)
			end)
			v3920("Charm", function()
				return t89.owned("Charms")
			end, "No Charms", function(p613)
				return t14.invoke("RF/Charms/Equip", 10, p613)
			end, function()
				t14.invoke("RF/Charms/Unequip", 10)
			end)
			v3920("Halo", function()
				return t89.owned("Halos")
			end, "No Halos", function(p614)
				return t14.invoke("RF/Halos/SetEquipped", 10, p614)
			end, function()
				t14.invoke("RF/Halos/SetEquipped", 10, nil)
			end)
			v3920("Bobber", function()
				return t89.owned("Bobbers")
			end, "No Bobbers", function(p615)
				return t14.fire("RE/Bobber/Equip", p615), true
			end, function()
				t14.fire("RE/Bobber/Equip", "Stock")
			end)

			local s18 = ""

			p605:Input({
				Title = "Title To Wear",
				Placeholder = "Type the exact title name",
				Callback = function(p616)
					s18 = tostring(p616 or "")
				end
			})
			v3801(p605, "Wear Title", function()
				if s18 ~= "" then
					t14.fire("RE/Titles/Equip", s18)
					v64("Title", "Asked the game to wear \"" .. s18 .. "\".", "Info")
				end
			end)
		end)
		p605:Section("Boats")
		v3785("Boats", function()
			v3805(p605, "Tip", "Spawns or removes your boats.")

			local u3927
			local v3928 = p605:Dropdown({
				Title = "Boat",
				Values = #t66.list() > 0 and t66.list() or { "No Boats Found Yet" },
				AllowNone = true,
				Callback = function(p617)
					if type(p617) == "table" then
						p617 = p617[1]
					end

					u3927 = p617
				end
			})

			v3813(v3928, t66.list, "No Boats Found Yet")
			v3801(p605, "Spawn Boat", function()
				if not u3927 or not table.find(t66.list(), u3927) then
					v64("Boats", "Pick a boat you own first.", "Warning")

					return
				end

				if LocalPlayer:GetAttribute("LastDock") ~= nil and LocalPlayer:GetAttribute("LastDock") ~= "None" then
					t14.fire("RE/Boats/Close")

					local now = os.clock()

					while os.clock() - now < 3 and LocalPlayer:GetAttribute("LastDock") ~= "None" do
						task.wait(0.1)
					end
				end

				local Spawn, v3931 = t14.invoke("RF/Boats/Spawn", 10, u3927)

				v64("Boats", Spawn and v3931 ~= false and "Spawned your " .. u3927 .. "." or "Go to a shipwright or the water to spawn a boat.", "Info")
			end)
			v3801(p605, "Despawn Boat", function()
				t14.fire("RE/Boats/Despawn")
			end)
			v3801(p605, "Refresh My Boats", function()
				v3830(v3928, t66.list())
			end)
		end)
		p605:Section("Crafting")
		v3785("Crafting", function()
			v3805(p605, "Tip", "Crafts totems, spears and harpoons when you have the materials.")
			v3826(p605, "Totem To Craft", function()
				return t99.totems()
			end, "CraftTotem", "craftTotem")
			v3801(p605, "Start Crafting This Totem", function()
				if type(t3.craftTotem) == "string" and t3.craftTotem ~= "" then
					t14.fire("RE/TotemCrafting/StartCraft", t3.craftTotem)
					v64("Crafting", "Asked to craft " .. t3.craftTotem .. ". You need the materials.", "Info")
				end
			end)
			v3801(p605, "Claim Crafted Totem", function()
				t14.fire("RE/TotemCrafting/ClaimCraft")
			end)
			v3841(p605, "Auto Craft And Claim This Totem", "AutoCraftTotem", "autoCraftTotem")

			local u3932

			v3813(p605:Dropdown({
				Title = "Spear To Craft",
				Values = #t89.libNames("spears") > 0 and t89.libNames("spears") or { "Loading..." },
				AllowNone = true,
				Callback = function(p618)
					if type(p618) == "table" then
						p618 = p618[1]
					end

					u3932 = p618
				end
			}), function()
				return t89.libNames("spears")
			end)
			v3801(p605, "Craft Spear", function()
				local AttemptCraft, v3934 = t14.invoke("RF/Spear/AttemptCraft", 10, u3932)

				v64("Crafting", AttemptCraft and v3934 and "Crafted " .. tostring(u3932) .. "!" or "Couldn't craft it (missing materials?).", "Info")
			end)

			local u3935
			local v3936 = p605:Dropdown({
				Title = "Harpoon Gun To Craft",
				Values = #t89.libNames("harpoonGuns") > 0 and t89.libNames("harpoonGuns") or { "Loading..." },
				AllowNone = true,
				Callback = function(p619)
					if type(p619) == "table" then
						p619 = p619[1]
					end

					u3935 = p619
				end
			})

			v3813(v3936, function()
				return t89.libNames("harpoonGuns")
			end)
			v3801(p605, "Craft Harpoon Gun", function()
				local AttemptCraft, v3938 = t14.invoke("RF/Harpoon/AttemptCraft", 10, u3935)

				v64("Crafting", AttemptCraft and v3938 and "Crafted " .. tostring(u3935) .. "!" or "Couldn't craft it (missing materials?).", "Info")
			end)
		end)
	end
	t306.buildTeleport = function(p620)
		p620:Section("Travel Settings")
		v3785("Travel Settings", function()
			v3805(p620, "Tip", "Instant teleports you right away. Smooth flies you there, which looks more normal to other players.")
			v3826(p620, "Travel Method", {
				"Instant",
				"Smooth"
			}, "TpMode", "tpMode")
			v3797(p620, "Smooth Travel Speed", "TpSpeed", 40, 400, 120, 10, v3788("tpSpeed"))
		end)
		p620:Section("Islands")
		v3785("Islands", function()
			v3805(p620, "Tip", "Pick an island and go there.")

			local islandOrArea, v3940 = v3831(p620, "Island Or Area", function()
				return t23.names()
			end)

			v3801(p620, "Travel To Island", function()
				if not v3940() or not t23.go(v3940()) then
					v64("Travel", "Pick a place first.", "Warning")
				end
			end)
			v3801(p620, "Refresh Islands", function()
				t23.cache = nil
				v3830(islandOrArea, t23.names())
			end)
		end)
		p620:Section("NPCs")
		v3785("NPCs", function()
			v3805(p620, "Tip", "Pick an NPC and go to them.")

			local npc, v3942 = v3831(p620, "NPC", function()
				return t71.names()
			end)

			v3801(p620, "Travel To NPC", function()
				if not v3942() or not t71.go(v3942()) then
					v64("Travel", "Pick an NPC first (or it isn't loaded, get closer and refresh).", "Warning")
				end
			end)
			v3801(p620, "Refresh NPCs", function()
				t71.cache = nil
				v3830(npc, t71.names())
			end)
			v3801(p620, "Travel To The Merchant", function()
				if not t23.goNpc(t23.npc("Merchants") or t23.npc(nil, "Merchant")) then
					v64("Travel", "No merchant found nearby.", "Warning")
				end
			end)
			v3801(p620, "Travel To The Appraiser", function()
				if not t23.goNpc(t23.npc(nil, "Appraiser")) then
					v64("Travel", "No appraiser found nearby.", "Warning")
				end
			end)
			v3801(p620, "Travel To The Shipwright", function()
				if not t23.goNpc(t23.npc("Shipwrights") or t23.npc(nil, "Shipwright")) then
					v64("Travel", "No shipwright found nearby.", "Warning")
				end
			end)
			v3801(p620, "Travel To The Nearest Angler", function()
				if not t23.goNpc(t23.npc(nil, "Angler")) then
					v64("Travel", "No angler found nearby.", "Warning")
				end
			end)
			v3801(p620, "Travel To The Daily Shopkeeper", function()
				if not t23.goNpc(t23.npc(nil, "Daily Shopkeeper")) then
					v64("Travel", "Daily Shopkeeper isn't loaded.", "Warning")
				end
			end)
		end)
		p620:Section("Quick Travel")
		v3785("Quick Travel", function()
			v3801(p620, "Go To The Aurora Totem Shop", function()
				if not t4.goShop("Aurora Totem") then
					v64("Travel", "Couldn't find the Aurora Totem shop. Walk near Sunstone and try again.", "Warning")
				end
			end)
			v3801(p620, "Open A Sunken Chest And Come Back", function()
				if not t4.chestTrip() then
					v64("Travel", "No sunken chests right now.", "Info")
				end
			end)
			v3801(p620, "Go To The Nearest Event Pool", function()
				local v3943 = t4.nearestPool()

				if not v3943 or not t127.goTo(v3943.Name) then
					v64("Travel", "No event pools are up right now.", "Info")
				end
			end)
			v3801(p620, "Go Back (Undo My Last Teleport)", function()
				if not t21.back() then
					v64("Travel", "No teleport to undo yet.", "Info")
				end
			end)
			v3805(p620, "Tip", "Handy buttons for common trips.")
			v3801(p620, "Fly Above The Clouds (Skycrest)", function()
				for k in pairs(t23.zones()) do
					if not k:find("Skycrest", 1, true) then
						continue
					end

					t23.go(k)

					return
				end

				local v3945 = v82()

				if v3945 then
					t21.tp(v3945.Position + Vector3.new(0, 900, 0))
				end
			end)
			v3801(p620, "Return To Last Island", function()
				t14.fire("RE/ReturnToLastIsland")
			end)
			v3801(p620, "Go Up To The Surface", function()
				local v3946 = v82()

				if v3946 then
					local raycastParams = RaycastParams.new()

					raycastParams.FilterType = Enum.RaycastFilterType.Exclude
					raycastParams.FilterDescendantsInstances = { v81() }
					raycastParams.IgnoreWater = false

					local hit = workspace:Raycast(v3946.Position + Vector3.new(0, 600, 0), Vector3.new(0, -600, 0), raycastParams)

					t21.tp(hit and hit.Position + Vector3.new(0, 4, 0) or v3946.Position + Vector3.new(0, 150, 0))
				end
			end)
			v3801(p620, "Go To My Fishing Spot", function()
				if not t22.back() then
					v64("Travel", "Save a fishing spot in the Fishing tab first.", "Warning")
				end
			end)
		end)
		p620:Section("Saved Spots")
		v3785("Saved Spots", function()
			v3805(p620, "Tip", "Save the spot you are standing on so you can come back any time. Saved spots stay after you leave the game.")

			local s19 = ""

			p620:Input({
				Title = "Spot Name",
				Placeholder = "Like My Best Spot",
				Callback = function(p621)
					s19 = tostring(p621 or "")
				end
			})

			local savedSpot, v3951 = v3831(p620, "Saved Spot", function()
				return t73.names()
			end, "No Saved Spots")

			v3801(p620, "Save Where I Am", function()
				local v3952 = v82()
				local v3953 = s19:gsub("^%s+", ""):gsub("%s+$", "")

				if v3953 == "" then
					v3953 = "Spot " .. #t73.names() + 1
				end

				if v3952 then
					t73.load()[v3953] = v3952.Position
					t73.write()
					v3830(savedSpot, t73.names())
					v64("Saved Spots", "Saved \"" .. v3953 .. "\".", "Success")
				end
			end)
			v3801(p620, "Travel To Saved Spot", function()
				local v3954 = v3951() and t73.load()[v3951()]

				if v3954 then
					t21.tp(v3954)
				else
					v64("Saved Spots", "Pick a saved spot first.", "Warning")
				end
			end)
			v3801(p620, "Delete Saved Spot", function()
				if v3951() and t73.load()[v3951()] then
					t73.load()[v3951()] = nil
					t73.write()
					v3830(savedSpot, #t73.names() > 0 and t73.names() or { "No Saved Spots" })
				end
			end)
		end)
		p620:Section("Fix A Teleport")
		v3785("Fix A Teleport", function()
			v3805(p620, "Tip", "If a teleport drops you in a bad place, stand where it should take you and save it here. That teleport uses your spot from then on.")

			local _, v3956 = v3831(p620, "Island To Fix", function()
				return t23.names()
			end)

			v3801(p620, "Save Where I Stand For This Island", function()
				local v3957 = v82()

				if v3956() and v3957 then
					t23.fixes().island[v3956()] = v3957.Position
					t23.saveFixes()
					v64("Fix A Teleport", v3956() .. " will land here from now on.", "Success")
				end
			end)

			local _, v3959 = v3831(p620, "NPC To Fix", function()
				return t71.names()
			end)

			v3801(p620, "Save Where I Stand For This NPC", function()
				local v3960 = v82()

				if v3959() and v3960 then
					t23.fixes().npc[v3959()] = v3960.Position
					t23.saveFixes()
					v64("Fix A Teleport", v3959() .. " will land here from now on.", "Success")
				end
			end)
			v3801(p620, "Reset All Fixed Spots", function()
				t23.fixed = {
					island = {},
					npc = {}
				}
				t23.saveFixes()
				v64("Fix A Teleport", "All fixed spots cleared.", "Info")
			end)
			v3841(p620, "Hide Loading Screens", "HideLoading", "hideLoading")
		end)
		p620:Section("Coordinates")
		v3785("Coordinates", function()
			v3805(p620, "Tip", "Go to exact x, y, z numbers, or copy your own.")

			local s20 = ""

			p620:Input({
				Title = "Coordinates",
				Placeholder = "x, y, z",
				Callback = function(p622)
					s20 = tostring(p622 or "")
				end
			})
			v3801(p620, "Travel To Coordinates", function()
				local match, v3963, v3964 = s20:match("(%-?[%d%.]+)[,%s]+(%-?[%d%.]+)[,%s]+(%-?[%d%.]+)")

				if match then
					t21.tp(Vector3.new(tonumber(match), tonumber(v3963), tonumber(v3964)))
				else
					v64("Coordinates", "Type them like 100, 150, -200", "Warning")
				end
			end)
			v3801(p620, "Copy My Coordinates", function()
				local v3965 = v82()

				if v3965 then
					local Position = v3965.Position

					v33:Copy(string.format("%.1f, %.1f, %.1f", Position.X, Position.Y, Position.Z))
					v64("Coordinates", "Copied.", "Success")
				end
			end)
		end)
		p620:Section("Roaming Fish")
		v3785("Roaming Fish", function()
			v3805(p620, "Tip", "Go to a roaming fish that is swimming around.")

			local function v3967()
				local t315 = {}

				for _, v in ipairs(t122.list()) do
					table.insert(t315, tostring(v.name) .. " (" .. v.rarity .. ")")
				end

				return t315
			end

			local roamingFish, v3972 = v3831(p620, "Roaming Fish", function()
				return v3967()
			end, "No Roaming Fish Nearby")

			v3801(p620, "Travel To Fish", function()
				for _, v in ipairs(t122.list()) do
					if tostring(v.name) .. " (" .. v.rarity .. ")" == v3972() then
						local v3975 = t21.posOf(v.inst)

						if not v3975 then
							continue
						end

						t21.tp(v3975 + Vector3.new(0, 6, 0))

						return
					end
				end

				v64("Travel", "That fish is gone, refresh the list.", "Warning")
			end)
			v3801(p620, "Refresh Fish", function()
				v3830(roamingFish, v3967())
			end)
		end)
		p620:Section("Players")
		v3785("Players", function()
			v3805(p620, "Tip", "Go to another player in your server.")

			local function v3976()
				local t316 = {}

				for _, player in ipairs(Players:GetPlayers()) do
					if player ~= LocalPlayer then
						table.insert(t316, player.Name)
					end
				end

				return v100(t316)
			end

			local player, v3981 = v3831(p620, "Player", function()
				return v3976()
			end, "Nobody Here")

			v3801(p620, "Travel To Player", function()
				if v3981() then
					local v3982 = Players:FindFirstChild(v3981())

					if not (v3982 and v3982.Character) then
						v64("Travel", "Pick a player first.", "Warning")

						return
					end

					local HumanoidRootPart = v3982.Character:FindFirstChild("HumanoidRootPart")

					if not HumanoidRootPart then
						v64("Travel", "Pick a player first.", "Warning")

						return
					end

					t21.tp(HumanoidRootPart.Position + Vector3.new(0, 3, 0))
				else
					v64("Travel", "Pick a player first.", "Warning")
				end
			end)
			v3801(p620, "Refresh Players", function()
				v3830(player, v3976())
			end)
		end)
	end
	t306.buildEvents = function(p623)
		p623:Section("World Info")
		v3785("World Info", function()
			v3805(p623, "Tip", "Weather, time, season and luck boosts in this server right now.")
			v3743(v3805(p623, "Right Now", "Checking..."), t76.text, 2)
		end)
		p623:Section("Announcements")
		v3785("Announcements", function()
			v3805(p623, "Tip", "The latest big things the game announced, like hunts and storms.")
			v3743(v3805(p623, "What The Game Announced", "Checking..."), t104.text, 1)
			v3822(p623, "Events To Watch For", t104.EVENTS, "EventWords", "eventWords")
			v3841(p623, "Notify On Event", "EventNotify", "eventNotify")
		end)
		p623:Section("Fish Watch")
		v3785("Fish Watch", function()
			v3805(p623, "Tip", "Type fish names. When the game announces that someone caught one of them, you get a message.")
			p623:Input({
				Title = "Fish To Watch For",
				Placeholder = "Names, comma separated",
				Flag = "FishWatch",
				Callback = function(p624)
					t3.fishWatch = tostring(p624 or "")
				end
			})
			v3841(p623, "Alert Me When Someone Catches Them", "FishWatchOn", "fishWatchOn")
		end)
		p623:Section("Sea Event Alerts")
		v3785("Sea Event Alerts", function()
			v3805(p623, "Tip", "Shows a message (and sends your webhook) when a sea event or weather you care about starts.")
			v3841(p623, "Alert Me When A Sea Event Or Server Event Starts", "SeaAlerts", "seaAlerts")
			v3841(p623, "Send Sea Events To My Webhook", "HookSea", "hookSea")
			v3822(p623, "Weather To Alert On (None = All)", function()
				return t76.weathers()
			end, "WeatherPicks", "weatherPicks")
			v3841(p623, "Weather Change Alerts", "WeatherAlerts", "weatherAlerts")
			v3743(v3805(p623, "Last Alert", "Checking..."), function()
				return t78.last
			end, 2)
		end)
		p623:Section("Event Pools")
		v3785("Event Pools", function()
			v3805(p623, "Tip", "Sea events create special fishing pools. Pick pools and the farm goes fishing there when they show up.")

			local poolsToFishIn = v3822(p623, "Pools To Fish In", function()
				return t23.poolNames()
			end, "PoolPicks", "poolPicks")

			v3841(p623, "Auto Fish At My Pools When They Show Up", "EventPools", "eventPools")
			v3841(p623, "Any Event (Fish At Any New Sea Event Pool)", "AnyEvent", "anyEvent")

			local travelToPool, v3986 = v3831(p623, "Travel To Pool", function()
				return t23.poolNames()
			end, "No Pools Right Now")

			v3801(p623, "Travel To That Pool", function()
				if not v3986() or not t127.goTo(v3986()) then
					v64("Event Pools", "That pool isn't around right now.", "Warning")
				end
			end)
			v3801(p623, "Refresh Pools", function()
				v3830(poolsToFishIn, t23.poolNames())
				v3830(travelToPool, t23.poolNames())
			end)
			v3743(v3805(p623, "Pool Status", "Checking..."), function()
				local v3987 = t23.poolNames()

				return t127.note .. "\nPools Right Now: " .. (#v3987 > 0 and table.concat(v3987, ", ") or "None")
			end, 2)
		end)
		p623:Section("Event ESP")
		v3785("Event ESP", function()
			v3805(p623, "Tip", "Shows where hunt pools and sunken chests are, even when they are far away.")
			v3841(p623, "Hunt And Event Pool ESP", "EspBossesSea", "espBosses")
			v3841(p623, "Sunken Chest ESP", "EspChests", "espChests")
			v3797(p623, "Event ESP Distance (Studs)", "EventEspDist", 100, 20000, 3000, 100, v3788("espDist"))
		end)
	end
	t306.buildCollect = function(p625)
		p625:Section("Treasure")
		v3785("Treasure", function()
			v3805(p625, "Tip", "Opens treasure chests near you. Treasure Maps get fixed at Jack Marrow first, then the chest is opened.")
			v3841(p625, "Auto Open Treasure Chests", "AutoChests", "autoChests")
			v3743(v3805(p625, "Chest Status", "Checking..."), function()
				return t58.note
			end, 2)
			v3841(p625, "Auto Treasure Maps (Fixes Them At Jack Marrow And Opens The Chest)", "AutoMaps", "autoMaps")
			v3801(p625, "Open Treasure Map Chest", function()
				for _, v in ipairs(t4.Maps.list()) do
					if not v.sub.Repaired then
						continue
					end

					t4.Maps.open(v.id, v.sub)

					return
				end

				v64("Treasure", "You don't have a fixed treasure map.", "Warning")
			end)
			v3743(v3805(p625, "Treasure Map Status", "Checking..."), function()
				return t4.Maps.note
			end, 2)
		end)
		p625:Section("World Items")
		v3785("World Items", function()
			v3805(p625, "Tip", "Picks up items lying around the map. Type names if you only want certain items.")
			p625:Input({
				Title = "Only Pick Up Items Named",
				Placeholder = "Empty = everything, comma separated",
				Flag = "ItemNames",
				Callback = function(p626)
					t3.itemNames = tostring(p626 or "")
				end
			})
			v3841(p625, "Auto Pick Up World Items", "AutoItems", "autoItems")
			v3841(p625, "Auto Grab Husky Drops", "AutoHusky", "autoHusky")
			v3841(p625, "Send Husky Drops To My Webhook", "HookHusky", "hookHusky")
			v3797(p625, "Pick Up Items Within (Studs)", "ItemDist", 100, 5000, 1500, 100, v3788("itemDist"))
			v3743(v3805(p625, "Item Status", "Checking..."), function()
				return t70.note
			end, 2)
		end)
		p625:Section("Mining")
		v3785("Mining", function()
			v3805(p625, "Tip", "Needs a pickaxe in your backpack. Auto Mine Falling Dripstones waits for dripstones to fall in Tidefall, goes to each one and mines it for essences. Auto Mine Ores mines ores and rocks near you.")
			v3841(p625, "Auto Mine Falling Dripstones", "AutoDripstone", "autoDripstone")
			v3841(p625, "Auto Mine Ores And Rocks", "AutoOre", "autoOre")
			v3797(p625, "Mine Each One For (Seconds)", "MineSecs", 2, 30, 8, 1, v3788("mineSecs"))
			v3841(p625, "Go Back After Mining", "MineBack", "mineBack")
			v3743(v3805(p625, "Mining Status", "Checking..."), function()
				return t4.Mine.note
			end, 2)
		end)
		p625:Section("Map Collectibles")
		v3785("Map Collectibles", function()
			v3805(p625, "Tip", "Grabs things that spawn on the map, free rods lying around and rod gifts.")
			v3841(p625, "Auto Collect Map Spawns (Ores, Plants And Event Items)", "AutoSpawns", "autoSpawns")
			v3841(p625, "Auto Collect Free Rods And Items Around The Map", "AutoFreeItems", "autoFreeItems")
			v3841(p625, "Auto Collect Rod Gifts", "AutoGifts", "autoGifts")
			v3743(v3805(p625, "Collect Status", "Checking..."), function()
				return t4.Spawns.note
			end, 2)
		end)
		p625:Section("Crab Cages")
		v3785("Crab Cages", function()
			v3805(p625, "Tip", "Places crab cages in crab water and claims them when they are full. Stand near crab water to place cages.")
			v3841(p625, "Auto Claim Crab Cages", "AutoCrab", "autoCrab")
			v3743(v3805(p625, "Crab Cage Status", "Checking..."), function()
				return t69.note
			end, 2)

			local cageToPlace = v3826(p625, "Cage To Place", function()
				return t4.CagePlace.owned()
			end, "CagePick", "cagePick")

			v3801(p625, "Refresh Cages", function()
				v3830(cageToPlace, t4.CagePlace.owned())
			end)
			v3797(p625, "Max Cages Out At Once", "CageMax", 1, 50, 10, 1, v3788("cageMax"))
			v3797(p625, "Time Between Placing Cages (Seconds)", "CageGap", 0.2, 5, 1, 0.1, v3788("cageGap"))
			v3841(p625, "Auto Place Crab Cages (Stand Near Crab Water)", "AutoPlaceCages", "autoPlaceCages")
			v3743(v3805(p625, "Cage Placing Status", "Checking..."), function()
				return t4.CagePlace.note
			end, 2)
		end)
		p625:Section("Shells")
		v3785("Shells", function()
			v3805(p625, "Tip", "Collects every shell the game has loaded, however far away, and grabs them again as soon as they respawn. Shells respawn on a timer for each player, so stand near the beaches with shells to keep them loaded. Also fishes at a shell spot and offers shells at the altar.")
			v3841(p625, "Auto Collect Shells", "AutoCollectShells", "autoCollectShells")
			v3826(p625, "Shell Fishing Spot", function()
				return t23.names()
			end, "ShellSpot", "shellSpot")
			v3841(p625, "Shell Fishing (Stays At The Spot)", "ShellFishing", "shellFishing")
			v3801(p625, "Unlock The Shell Altar (3,500 C$)", function()
				local v3991, v3992 = t4.Shells.useAltar()

				v64("Shells", v3991 and "Opened the altar. Accept the unlock if it asks." or tostring(v3992), v3991 and "Info" or "Warning")
			end)
			v3841(p625, "Auto Offer Shells At The Altar", "AutoOfferShells", "autoOfferShells")
			v3743(v3805(p625, "Shell Status", "Checking..."), function()
				return t4.Shells.note
			end, 2)
		end)
		p625:Section("Buff Shells")
		v3785("Buff Shells", function()
			v3805(p625, "Tip", "Buff shells give you a boost for a while. Pick which ones to use and how often.")
			v3822(p625, "Buff Shells To Use", function()
				return t4.Buffs.shellNames()
			end, "ShellPicks", "shellPicks")
			v3797(p625, "Use Each Every (Minutes)", "ShellMins", 1, 120, 30, 1, v3788("shellMins"))
			v3841(p625, "Auto Use Buff Shells", "AutoShells", "autoShells")
		end)
		p625:Section("Fireflies")
		v3785("Fireflies", function()
			v3805(p625, "Tip", "Catches the fireflies on Skycrest for you.")
			v3841(p625, "Auto Catch Fireflies", "AutoFireflies", "autoFireflies")
			v3841(p625, "Go Back After Each Catch", "FireflyBack", "fireflyBack")
			v3743(v3805(p625, "Firefly Status", "Checking..."), function()
				return t4.Fireflies.note
			end, 2)
		end)
	end
	t306.buildRewards = function(p627)
		p627:Section("Auto Quest")
		v3785("Auto Quest", function()
			v3805(p627, "Tip", "Pick a quest, track one in the game and turn on Only Do My Tracked Quest, or turn on Do Every Active Quest. The script goes where the quest fish are, keeps your rod if the quest allows it, and fishes. Quest fish are never let go by your filters. Steps where you must talk to an NPC still need you.")

			local questToDo = v3826(p627, "Quest To Do", {}, "QuestPick", "questPick")
			local rodQuest = v3826(p627, "Rod Quest", {}, "QuestRod", "questRod")
			local skipQuests = v3822(p627, "Skip Quests", {}, "QuestSkip", "questSkip")

			local function v3996()
				v3830(questToDo, t4.QuestAuto.questNames())
				v3830(rodQuest, t4.QuestAuto.rodNames())
				v3830(skipQuests, t4.QuestAuto.questNames())
			end

			task.spawn(v3996)
			v3813(questToDo, t4.QuestAuto.questNames, "No Active Quests", {})
			v3813(rodQuest, t4.QuestAuto.rodNames, "No Rod Quests", {})
			v3813(skipQuests, t4.QuestAuto.questNames, "No Active Quests", {})
			v3801(p627, "Refresh Quest Lists", v3996)
			v3841(p627, "Only Do My Tracked Quest", "QuestTracked", "questTracked")
			v3841(p627, "Do Every Active Quest", "QuestAll", "questAll")
			v3797(p627, "Skip A Step If No Progress For (Minutes)", "QuestSkipMins", 2, 60, 10, 1, v3788("questSkipMins"))
			v3841(p627, "Auto Quest (Goes Where The Quest Fish Are And Fishes)", "AutoQuest", "autoQuest")
			v3743(v3805(p627, "Quest Status", "Checking..."), t4.QuestAuto.text, 3)
		end)
		p627:Section("My Quests")
		v3785("My Quests", function()
			v3805(p627, "Tip", "Your active quests and how far along they are.")
			v3743(v3805(p627, "Active Quests", "Checking..."), t81.text, 3)
		end)
		p627:Section("Faction Quests")
		v3785("Faction Quests", function()
			v3805(p627, "Tip", "Takes and finishes faction (reputation) quests for you.")
			v3841(p627, "Auto Accept Faction Quests", "AutoRepAccept", "autoRepAccept")
			v3841(p627, "Auto Claim Faction Quests", "AutoRepClaim", "autoRepClaim")
			v3743(v3805(p627, "Faction Quest Status", "Checking..."), function()
				return t4.Rep.note
			end, 3)
		end)
		p627:Section("Angler Quests")
		v3785("Angler Quests", function()
			v3841(p627, "Auto Angler Quest (Gives Them The Fish When You Have It)", "AutoAngler", "autoAngler")
			v3841(p627, "Go Catch The Fish Anglers Want", "AnglerFish", "anglerFish")
			v3743(v3805(p627, "Angler Status", "Checking..."), function()
				return t4.AnglerAuto.note
			end, 3)
			v3805(p627, "Tip", "Shows which fish each angler wants.")
			v3743(v3805(p627, "What Each Angler Wants", "Checking..."), t84.text, 5)
			v3801(p627, "Travel To The Nearest Angler", function()
				if not t23.goNpc(t23.npc(nil, "Angler")) then
					v64("Angler", "No angler found nearby.", "Warning")
				end
			end)
		end)
		p627:Section("Rod Mastery")
		v3785("Rod Mastery", function()
			v3805(p627, "Tip", "Uses the rod you pick so it levels up, and claims its mastery rewards.")
			v3826(p627, "Rod To Master", function()
				return t15.ownedRods()
			end, "MasteryRod", "masteryRod")
			v3841(p627, "Auto Mastery (Uses That Rod And Claims Rewards)", "AutoMasteryRod", "autoMasteryRod")
			v3743(v3805(p627, "Mastery Status", "Checking..."), function()
				return t4.Mastery.note
			end, 3)
		end)
		p627:Section("Hand In Items")
		v3785("Hand In Items", function()
			v3805(p627, "Tip", "Some places in the world ask for an item. This hands it in when you have it.")
			v3841(p627, "Auto Item Quest (Hands In Items The World Asks For)", "AutoItemQuest", "autoItemQuest")
			v3743(v3805(p627, "Hand In Status", "Checking..."), function()
				return t4.Submit.note
			end, 2)
		end)
		p627:Section("Quest Items")
		v3785("Quest Items", function()
			v3805(p627, "Tip", "Picks up quest items around the map.")
			v3841(p627, "Auto Collect Quest Items", "AutoQuestItems", "autoQuestItems")
			v3743(v3805(p627, "Quest Item Status", "Checking..."), function()
				return t4.QuestItems.note
			end, 2)
		end)
		p627:Section("Companion Find")
		v3785("Companion Find", function()
			v3805(p627, "Tip", "Pick a companion to see where the game says it shows up. Wild companions are only the ones roaming on their own, not other players' pets. Auto Grab goes to them, puts your rod away so the prompt works, and interacts with them.")

			local _, v3998 = v3831(p627, "Companion", function()
				return t4.Finder.companions()
			end)

			v3743(v3805(p627, "Where To Find It", "Pick a companion to see where to find it."), function()
				return t4.Pets.hint(v3998())
			end, 2)
			v3801(p627, "Go To This Companion If It's Out", function()
				local v3999 = t4.Pets.wild(v3998())

				if #v3999 ~= 0 then
					t4.Pets.grab(v3999[1])

					return
				end

				v64("Companion", "None of those are roaming near you right now. Go to where the hint says.", "Warning")
			end)
			v3801(p627, "Hunt This Companion (Auto Grab Only This One)", function()
				t3.petPick = v3998()
				t3.autoPets = true
				pcall(function()
					t5.els.AutoPets:Set(true)
				end)
				v64("Companion", "Looking for " .. tostring(v3998() or "any companion") .. ".", "Info")
			end)
			v3841(p627, "Auto Grab Wild Companions", "AutoPets", "autoPets")
			v3841(p627, "Wild Companion ESP", "PetEsp", "petEsp")
			v3841(p627, "Auto Feed My Silly Seal", "AutoSeal", "autoSeal")
			v3743(v3805(p627, "Companion Status", "Off"), function()
				return t4.Pets.note
			end, 2)
			p627:Input({
				Title = "Find Anything By Name",
				Placeholder = "Part of a name",
				Callback = function(p628)
					if not (tostring(p628 or "") == "" or t4.Finder.go(tostring(p628))) then
						v64("Find", "Nothing with that name nearby.", "Warning")
					end
				end
			})
		end)
		p627:Section("Talk To NPCs")
		v3785("Talk To NPCs", function()
			v3805(p627, "Tip", "Pick an NPC and press Show Their Options. Then type words from the option you want and press Talk And Pick Now. Turn on Auto to repeat it, for example to buy something every few minutes.")

			local npc = v3826(p627, "NPC", function()
				return t140.npcNames()
			end, "TalkNpc", "talkNpc")

			v3801(p627, "Refresh NPCs", function()
				v3830(npc, t140.npcNames())
			end)

			local theirOptions = v3805(p627, "Their Options", "Press Show Their Options")

			v3801(p627, "Show Their Options", function()
				if type(t3.talkNpc) ~= "string" then
					v64("Talk", "Pick an NPC first.", "Warning")

					return
				end

				local v4002 = t140.list(t3.talkNpc)

				if not pcall(function()
					theirOptions:SetDesc(v4002)
				end) then
					pcall(function()
						theirOptions:Set({
							Title = "Their Options",
							Content = v4002
						})
					end)
				end

				v64("Talk", v4002, "Info")
			end)
			p627:Input({
				Title = "Pick The Option That Says",
				Placeholder = "Words, comma separated",
				Flag = "TalkWords",
				Callback = function(p629)
					t3.talkWords = tostring(p629 or "")
				end
			})
			v3801(p627, "Talk And Pick Now", function()
				local t317 = {}
				local talkWords = t3.talkWords or ""

				for match in tostring(talkWords):gmatch("[^,]+") do
					local insert = table.insert
					local v4007 = match:gsub("^%s+", ""):gsub("%s+$", "")

					insert(t317, v4007)
				end

				local v4008, v4009 = t140.say(t3.talkNpc, t317)

				v64("Talk", v4009, v4008 and "Success" or "Warning")
			end)
			v3797(p627, "Repeat Every (Minutes)", "TalkMins", 1, 120, 10, 1, v3788("talkMins"))
			v3841(p627, "Auto Talk And Pick", "AutoTalk", "autoTalk")
			v3743(v3805(p627, "Talk Status", "Checking..."), function()
				return t140.note
			end, 2)
		end)
		p627:Section("Auto Claim")
		v3785("Auto Claim", function()
			v3805(p627, "Tip", "Claims free rewards for you.")
			v3841(p627, "Auto Claim Daily Reward", "AutoDaily", "autoDaily")
			v3841(p627, "Auto Claim Rod Journal Rewards", "AutoJournal", "autoJournal")
			v3841(p627, "Auto Claim Rod Mastery Rewards", "AutoMastery", "autoMastery")
			v3841(p627, "Auto Claim Crafted Totems", "AutoTotemClaim", "autoTotemClaim")
			v3841(p627, "Auto Claim Dev Gifts", "AutoDevGift", "autoDevGift")
			v3841(p627, "Auto Claim Challenges", "AutoChallenges", "autoChallenges")
			v3841(p627, "Auto Claim Group Reward (Join The Fisch Group)", "AutoGroup", "autoGroup")
		end)
	end
	t306.buildEnchant = function(p630)
		p630:Section("My Rod")
		v3785("My Rod", function()
			v3805(p630, "Tip", "Shows the enchants on the rod you are holding. The Keepers Altar only works at night.")
			v3743(v3805(p630, "Rod Enchants", "Checking..."), t141.current, 2)
			v3801(p630, "Travel To The Keepers Altar", function()
				if not t141.go() then
					v64("Enchant", "Couldn't find the Keepers Altar.", "Warning")
				end
			end)
		end)
		p630:Section("Auto Enchant")
		v3785("Auto Enchant", function()
			v3805(p630, "Tip", "Pick the enchants you want and the relic to use. It keeps enchanting until your rod gets one of them, then stops by itself.")

			local stopWhenMyRodGets = v3822(p630, "Stop When My Rod Gets", function()
				return t141.enchantNames()
			end, "EnchantTargets", "enchantTargets")
			local relicToUse = v3826(p630, "Relic To Use", function()
				return t141.allRelics()
			end, "EnchantRelic", "enchantRelic")

			v3801(p630, "Refresh Lists", function()
				v3830(stopWhenMyRodGets, t141.enchantNames())
				v3830(relicToUse, t141.allRelics())
			end)
			v3841(p630, "Use A Sundial Totem When It's Day", "EnchantSundial", "enchantSundial")
			v3841(p630, "Buy Enchant Relics From Merlin When I Run Out", "EnchantBuy", "enchantBuy")
			v3841(p630, "Auto Enchant Until I Get One", "AutoEnchant", "autoEnchant")
			v3801(p630, "Enchant Once With The Picked Relic", function()
				local enchantRelic = type(t3.enchantRelic) == "string" and t3.enchantRelic or "Enchant Relic"
				local v4013, v4014 = t141.use(enchantRelic)

				v64("Enchant", v4013 and "Used " .. enchantRelic or tostring(v4014), v4013 and "Success" or "Warning")
			end)
			v3743(v3805(p630, "Enchant Status", "Checking..."), function()
				return t141.note
			end, 2)
		end)
		p630:Section("Keeper Power")
		v3785("Keeper Power", function()
			v3805(p630, "Tip", "Only for Keeperbound rods. Refills the rod's power when it gets low.")
			v3797(p630, "Refill When Power Drops Below (%)", "KeeperMin", 5, 95, 50, 5, v3788("keeperMin"))
			v3826(p630, "Relic To Refill With (Empty = Cheapest)", function()
				return t141.allRelics()
			end, "KeeperRelic", "keeperRelic")
			v3841(p630, "Fill It All The Way To 100%", "KeeperMax", "keeperMax")
			v3841(p630, "Auto Refill Keeper Power", "AutoKeeper", "autoKeeper")
			v3743(v3805(p630, "Keeper Status", "Checking..."), function()
				return t141.knote
			end, 2)
		end)
		p630:Section("Merlin")
		v3785("Merlin", function()
			v3805(p630, "Tip", "Buy relics and luck from Merlin. Set a coin limit so you don't spend too much.")
			v3797(p630, "Relics To Buy", "MerlinAmount", 1, 100, 5, 1, v3788("merlinAmount"))
			v3797(p630, "Stop If My Coins Drop Below", "MerlinKeep", 0, 5000000, 0, 10000, v3788("merlinKeep"))
			v3841(p630, "Go Back After Buying", "MerlinBack", "merlinBack")
			v3801(p630, "Buy Enchant Relics From Merlin", function()
				t139.buy("power", math.max(math.floor(v68(t3.merlinAmount, 5)), 1))
			end)
			v3801(p630, "Buy Luck From Merlin", function()
				t139.buy("luck", 1)
			end)
			v3797(p630, "Buy Luck Every (Minutes)", "MerlinLuckMins", 1, 120, 15, 1, v3788("merlinLuckMins"))
			v3841(p630, "Auto Buy Luck From Merlin", "AutoMerlinLuck", "autoMerlinLuck")
			v3743(v3805(p630, "Merlin Status", "Checking..."), function()
				return t139.note
			end, 2)
		end)
	end
	t306.buildEventTab = function(p631)
		p631:Section("Right Now")
		v3785("Right Now", function()
			v3805(p631, "Tip", "What is happening in this server right now.")
			v3743(v3805(p631, "Server Event Info", "Checking..."), function()
				local v4015 = tostring(t76.val("event") or "None")
				local v4016 = tostring(t76.val("admin_event") or "None")
				local v4017 = t23.poolNames()

				return "Event: " .. v4015 .. " | Admin Event: " .. v4016 .. "\n" .. t76.text() .. "\nEvent Pools: " .. (#v4017 > 0 and table.concat(v4017, ", ") or "None")
			end, 3)
			v3841(p631, "Alert Me When Server Luck Goes Up", "LuckAlert", "luckAlert")
		end)
		p631:Section("Fischmas 2026")
		v3785("Fischmas 2026", function()
			v3805(p631, "Tip", "Does the Fischmas event for you: presents, story steps, stocking and boosts.")
			v3841(p631, "Auto Claim Fischmas Stocking", "AutoStocking", "autoStocking")
			v3841(p631, "Auto Open Ornament Presents", "AutoPresents", "autoPresents")
			v3841(p631, "Auto Claim Advent Calendar", "AutoAdvent", "autoAdvent")
			v3841(p631, "Auto Fischmas Story Steps (Snowman, Chimneys, Ornaments)", "AutoStory", "autoStory")
			v3841(p631, "Ornament And Story Spot ESP", "OrnamentEsp", "ornamentEsp")
			v3805(p631, "Ornament Rush", "Takes an Ornament Rush from Santa, fishes near his sleigh until you've found his ornaments, then hands them back. Keep Auto Open Ornament Presents on to open the presents he throws.")
			v3841(p631, "Auto Ornament Rush", "AutoRush", "autoRush")
			v3743(v3805(p631, "Ornament Rush Status", "Off"), function()
				return t4.Rush.note
			end, 2)
			v3743(v3805(p631, "Fischmas Status", "Checking..."), function()
				return t4.Ornaments.note
			end, 2)
			v3841(p631, "Auto Eat Fruitcake (Keeps Fruitcake Frenzy Up)", "AutoFruitcake", "autoFruitcake")
			v3841(p631, "Buy Fruitcake From The Northern Baker When Out", "FruitcakeBuy", "fruitcakeBuy")
			v3841(p631, "Auto Bookworm Wisdom (Northern Librarian)", "AutoBookworm", "autoBookworm")
			v3743(v3805(p631, "Boost Status", "Checking..."), function()
				return t4.Buffs.note .. "\nActive Boosts: " .. t4.Status.text()
			end, 3)
		end)
		p631:Section("Fischmas Merchant")
		v3785("Fischmas Merchant", function()
			v3805(p631, "Tip", "Sells your fish to the Fischmas merchant.")
			v3801(p631, "Sell Everything To The Fischmas Merchant", function()
				local v4018, v4019 = t4.EventSell.now()

				v64("Fischmas Merchant", v4018 and "Sold!" or tostring(v4019), v4018 and "Success" or "Warning")
			end)
			v3797(p631, "Sell Every (Minutes)", "EventSellMins", 1, 60, 5, 1, v3788("eventSellMins"))
			v3841(p631, "Auto Sell To The Fischmas Merchant", "AutoEventSell", "autoEventSell")
			v3743(v3805(p631, "Merchant Status", "Checking..."), function()
				return t4.EventSell.note
			end, 3)
		end)
		p631:Section("Event Fish Tracker")
		v3785("Event Fish Tracker", function()
			v3805(p631, "Tip", "Pick an event to see which of its fish you still need, then go fish for them.")

			local event = v3826(p631, "Event", function()
				return t4.EventFish.sources()
			end, "EventSource", "eventSource")

			v3801(p631, "Refresh Events", function()
				v3830(event, t4.EventFish.sources())
			end)
			v3743(v3805(p631, "Event Fish", "Checking..."), t4.EventFish.text, 5)
			v3801(p631, "Go Fish For The Next Missing One", function()
				if type(t3.eventSource) ~= "string" then
					v64("Event Fish", "Pick an event first.", "Warning")

					return
				end

				local v4021 = t4.EventFish.missing(t3.eventSource)

				for _, v in ipairs(v4021) do
					if not t4.FishHunt.start(v) then
						continue
					end

					v64("Event Fish", t4.FishHunt.note, "Success")

					return
				end

				v64("Event Fish", #v4021 == 0 and "You have them all!" or "None of the missing fish have a place you can reach right now.", "Info")
			end)
		end)
		p631:Section("Meteors And Starfall")
		v3785("Meteors And Starfall", function()
			v3805(p631, "Tip", "When a meteor falls anywhere, it goes to the crater after it lands and grabs the meteor item, then comes back. A Starfall Totem makes meteors fall.")
			v3841(p631, "Auto Grab Meteor Items", "AutoMeteor", "autoMeteor")
			v3743(v3805(p631, "Meteor Status", "Checking..."), function()
				return t79.note
			end, 2)
			v3797(p631, "Starfall Check Every (Minutes)", "StarfallMins", 1, 60, 10, 1, v3788("starfallMins"))
			v3841(p631, "Auto Starfall Totem (When No Meteor Shower)", "AutoStarfall", "autoStarfall")
			v3743(v3805(p631, "Starfall Status", "Checking..."), function()
				return t4.Starfall.note
			end, 3)
		end)
		p631:Section("Other Events")
		v3785("Other Events", function()
			v3805(p631, "Tip", "Older or smaller events.")
			v3841(p631, "Auto Spin Pilgrim Tracker", "AutoPilgrim", "autoPilgrim")
		end)
	end
	t306.buildSmart = function(p632)
		p632:Section("Quick Setups")
		v3785("Quick Setups", function()
			v3805(p632, "Tip", "New here? Pick what you want to do and press the button. It turns on everything you need for it. You can still change anything after.")

			for _, name in ipairs(t4.Presets.NAMES) do
				v3801(p632, name .. ": " .. t4.Presets.INFO[name], function()
					if t4.Presets.apply(name) then
						v64("Quick Setup", name .. " is on.", "Success")
					end
				end)
			end

			v3801(p632, "Turn Everything Off", function()
				t4.Panic.go()
				v64("Quick Setup", "Everything is off.", "Info")
			end)
		end)
		p632:Section("Farm Doctor")
		v3785("Farm Doctor", function()
			v3805(p632, "Tip", "Watches your farm. If nothing gets caught for a while, it fixes it by itself: first it resets the rod, then it goes back to your spot, then it can rejoin the server.")
			v3797(p632, "Fix It After No Catch For (Minutes)", "DoctorMins", 1, 30, 5, 1, v3788("doctorMins"))
			v3841(p632, "Rejoin If It's Still Stuck", "DoctorRejoin", "doctorRejoin")
			v3841(p632, "Farm Doctor", "DoctorOn", "doctorOn")
			v3743(v3805(p632, "Doctor Status", "Checking..."), function()
				return t4.Doctor.note
			end, 2)
		end)
		p632:Section("Catch Goals")
		v3785("Catch Goals", function()
			v3805(p632, "Tip", "Tell it what you're hunting. When you catch it you get a pop up and a webhook ping, and it can stop fishing so you don't miss it.")
			p632:Input({
				Title = "Fish Names",
				Placeholder = "Names, comma separated",
				Flag = "GoalNames",
				Callback = function(p633)
					t3.goalNames = tostring(p633 or "")
				end
			})

			local mutations = v3822(p632, "Mutations", function()
				return t4.Goals.mutations()
			end, "GoalMuts", "goalMuts")

			v3801(p632, "Refresh Mutations", function()
				v3830(mutations, t4.Goals.mutations())
			end)
			v3822(p632, "Rarities", function()
				return t17.rarityList()
			end, "GoalRarities", "goalRarities")
			v3841(p632, "Any Shiny Or Sparkling Fish", "GoalShiny", "goalShiny")
			v3841(p632, "Stop Fishing When I Get One", "GoalStop", "goalStop")
			v3743(v3805(p632, "Goal Status", "Checking..."), function()
				return t4.Goals.note .. "\nGoals Hit: " .. t4.Goals.hits
			end, 2)
		end)
		p632:Section("Rare Fish Chances")
		v3785("Rare Fish Chances", function()
			v3805(p632, "Tip", "Fish you still need that only show up at certain times, weathers or seasons, and that conditions are right for RIGHT NOW. Catch them before it changes.")
			v3743(v3805(p632, "Good Time To Catch", "Checking..."), t4.Chance.text, 10)
			v3841(p632, "Alert Me When New Chances Open Up", "ChanceAlerts", "chanceAlerts")
			v3801(p632, "Go Catch The Rarest One", function()
				for _, v in ipairs(t4.Chance.list) do
					if not t4.FishHunt.start(v.name) then
						continue
					end

					v64("Rare Fish Chance", t4.FishHunt.note .. ". Turn on Start Fishing if it's off.", "Success")

					return
				end

				v64("Rare Fish Chance", "None of them can be reached right now.", "Info")
			end)
		end)
		p632:Section("What Can I Catch Here")
		v3785("What Can I Catch Here", function()
			v3805(p632, "Tip", "Every fish you can catch where you are fishing right now, rarest first. NEW means it's not in your bestiary yet.")
			v3743(v3805(p632, "Fish Here", "Checking..."), t36.fishText, 3)
		end)
		p632:Section("Best Money Spots")
		v3785("Best Money Spots", function()
			v3805(p632, "Tip", "Works out which fishing spots pay the most per fish from the game's own fish prices and catch chances. Press the button to go fish at the best one.")
			v3743(v3805(p632, "Best Spots", "Checking..."), t4.Money.text, 15)
			v3801(p632, "Go Fish At The Best Money Spot", function()
				local v4029, v4030 = t4.Money.goBest()

				v64("Money", v4029 and "Fishing at " .. v4030 .. ". Turn on Start Fishing if it's off." or "None of the top spots are loaded right now.", v4029 and "Success" or "Warning")
			end)
		end)
		p632:Section("Money Autopilot")
		v3785("Money Autopilot", function()
			v3805(p632, "Tip", "Leave it running and it chases the most coins for you: it fishes, sells when your backpack is full, and every few minutes moves to whichever spot is paying the most. At first it uses fish prices, then it switches to what your own catches earned.")
			v3826(p632, "Go For (Empty = Coins)", {
				"Coins",
				"XP"
			}, "PilotGoal", "pilotGoal")
			v3797(p632, "Check For A Better Spot Every (Minutes)", "PilotMins", 5, 120, 20, 5, v3788("pilotMins"))
			v3841(p632, "Money Autopilot", "MoneyPilot", "moneyPilot")
			v3743(v3805(p632, "Autopilot Status", "Checking..."), function()
				return t4.Pilot.note
			end, 3)
		end)
		p632:Section("Best XP Spots")
		v3785("Best XP Spots", function()
			v3805(p632, "Tip", "Like Best Money Spots, but for XP. Fish here to level up (and level rods like Pinion's Aria) fastest.")
			v3743(v3805(p632, "Best XP Spots", "Checking..."), t4.Money.xpText, 15)
			v3801(p632, "Go Fish At The Best XP Spot", function()
				local v4031, v4032 = t4.Money.goBestXp()

				v64("XP", v4031 and "Fishing at " .. v4032 .. ". Turn on Start Fishing if it's off." or "None of the top spots are loaded right now.", v4031 and "Success" or "Warning")
			end)
		end)
		p632:Section("My Best Spots")
		v3785("My Best Spots", function()
			v3805(p632, "Tip", "Learns from your own catches. The spots that made you the most coins per hour this session show at the top.")
			v3743(v3805(p632, "Your Spots", "Checking..."), t4.Money.mySpots, 5)
		end)
		p632:Section("Daily Checklist")
		v3785("Daily Checklist", function()
			v3805(p632, "Tip", "Things waiting for you. Claim Everything Now grabs every free reward in one press.")
			v3743(v3805(p632, "Waiting For You", "Checking..."), t4.Checklist.text, 5)
			v3801(p632, "Claim Everything Now", function()
				t4.Checklist.claimAll()
				v64("Checklist", "Claimed everything that was ready.", "Success")
			end)
		end)
		p632:Section("Radar")
		v3785("Radar", function()
			v3805(p632, "Tip", "A small round map in the corner. Blue = players, green = roaming fish, yellow = chests, orange = event pools. You can drag it.")
			v3797(p632, "Radar Range (Studs)", "RadarRange", 100, 3000, 500, 50, v3788("radarRange"))
			v3841(p632, "Show Radar", "RadarOn", "radarOn")
		end)
		p632:Section("AFK Screen")
		v3785("AFK Screen", function()
			v3805(p632, "Tip", "Covers the game with a dark screen that shows your farm stats, and stops drawing the 3D world so your PC stays cool. The farm keeps running.")
			v3841(p632, "AFK Screen", "AfkScreen", "afkScreen")
		end)
		p632:Section("Resume After Rejoin")
		v3785("Resume After Rejoin", function()
			v3805(p632, "Tip", "Remembers your fishing spot and method. When you rejoin (or get reconnected) with the script on auto execute, it goes back to your spot and starts fishing again by itself.")
			v3794(p632, "Resume After Rejoin", "ResumeOn", function(p634)
				t3.resumeOn = p634

				if p634 then
					if not t22.pos then
						t22.save()
					end

					t4.Resume.save()
				else
					t4.Resume.clear()
				end
			end)
		end)
		p632:Section("Safe Lock")
		v3785("Safe Lock", function()
			v3805(p632, "Tip", "Blocks the risky stuff so you can't turn it on by accident: fly, noclip, speed, jump, click teleport, boat fly and speed, instant interact and damage blocking. Blatant fishing becomes Perfect speed. Turn it off to use them again.")
			v3794(p632, "Safe Lock", "SafeLock", function(p635)
				t3.safeLock = p635

				if p635 then
					for k in pairs(t4.SafeLock.BLOCK) do
						pcall(function()
							if t5.els[k] and t5.els[k].Value then
								t5.els[k]:Set(false)
							end
						end)
					end
				end
			end)
		end)
		p632:Section("Panic Button")
		v3785("Panic Button", function()
			v3805(p632, "Tip", "Stops every feature at once, turns off fly and speed and puts your rod away. Set a Panic Key in Settings to use it instantly.")
			v3841(p632, "Also Leave The Game", "PanicLeave", "panicLeave")
			v3801(p632, "Panic Now", t4.Panic.go)
		end)
	end
	t306.buildGuide = function(p636)
		p636:Section("My Luck Right Now")
		v3785("My Luck Right Now", function()
			v3805(p636, "Tip", "Everything that changes your luck right now: your rod, bait, server boosts, weather and your own boosts.")
			v3743(v3805(p636, "Luck", "Checking..."), t4.Guide.luckText, 3)
		end)
		p636:Section("Compare Rods")
		v3785("Compare Rods", function()
			v3805(p636, "Tip", "Pick any two rods, even ones you don't own, to see which is better and what they cost.")
			v3826(p636, "First Rod", function()
				return t4.Guide.allRods()
			end, "RodA", "rodA")
			v3826(p636, "Second Rod", function()
				return t4.Guide.allRods()
			end, "RodB", "rodB")
			v3743(v3805(p636, "Comparison", "Pick two rods"), t4.Guide.compare, 1)
		end)
		p636:Section("Compare Baits")
		v3785("Compare Baits", function()
			v3805(p636, "Tip", "Pick any two baits, even ones you don't have, to see their luck, lure speed and special bonuses side by side.")
			v3826(p636, "First Bait", function()
				return t4.Guide2.baits()
			end, "BaitA", "baitA")
			v3826(p636, "Second Bait", function()
				return t4.Guide2.baits()
			end, "BaitB", "baitB")
			v3743(v3805(p636, "Bait Comparison", "Pick two baits"), t4.Guide2.compareBaits, 1)
		end)
		p636:Section("My Bait")
		v3785("My Bait", function()
			v3805(p636, "Tip", "Your bait, best luck first. Equip the one at the top for the most luck.")
			v3743(v3805(p636, "Bait", "Checking..."), t4.Guide.baitText, 5)
		end)
		p636:Section("Cosmetic Value Checker")
		v3785("Cosmetic Value Checker", function()
			v3805(p636, "Tip", "Shows what your tradeable cosmetics are worth using the game's own average trade price (RAP), so you don't get scammed in trades.")
			v3826(p636, "Check My", {
				"Rod Skins",
				"Halos",
				"Bobbers",
				"Boats"
			}, "RapKind", "rapKind")
			v3743(v3805(p636, "Values", "Pick what to check"), t4.Rap.text, 10)
		end)
		p636:Section("Level Guide")
		v3785("Level Guide", function()
			v3805(p636, "Tip", "How close you are to your next level and what you unlock at the next levels (titles, NPCs and more).")
			v3743(v3805(p636, "Levels", "Checking..."), t4.Guide2.levelText, 5)
		end)
		p636:Section("Enchant Guide")
		v3785("Enchant Guide", function()
			v3805(p636, "Tip", "Pick an enchant to see exactly what it does in plain numbers and which relic gives it. Great for deciding what to roll for in the Enchant tab.")
			v3826(p636, "Enchant", function()
				return t141.enchantNames()
			end, "GuideEnchant", "guideEnchant")
			v3743(v3805(p636, "What It Does", "Pick an enchant"), t4.Guide2.enchantText, 1)
		end)
		p636:Section("Mutation Guide")
		v3785("Mutation Guide", function()
			v3805(p636, "Tip", "Every mutation and how much it multiplies a fish's sell price. The higher, the more that fish is worth.")
			v3743(v3805(p636, "Mutations", "Checking..."), t4.Guide2.mutationText, 30)
		end)
		p636:Section("Weather Guide")
		v3785("Weather Guide", function()
			v3805(p636, "Tip", "Pick a weather to see how often it happens, when, which fish only bite in it, and if it's happening now.")
			v3826(p636, "Weather", function()
				return t4.Guide2.weathers()
			end, "GuideWeather", "guideWeather")
			v3743(v3805(p636, "About This Weather", "Pick a weather"), t4.Guide2.weatherText, 2)
		end)
		p636:Section("Totem Recipes")
		v3785("Totem Recipes", function()
			v3805(p636, "Tip", "Pick a totem to see what you need to craft it, how many of each you already have, and how long it takes.")
			v3826(p636, "Totem", function()
				return t4.Guide2.totems()
			end, "GuideTotem", "guideTotem")
			v3743(v3805(p636, "Recipe", "Pick a totem"), t4.Guide2.totemText, 3)
		end)
		p636:Section("Island Guide")
		v3785("Island Guide", function()
			v3805(p636, "Tip", "Pick an island to read about it, see its discover reward and how much of its bestiary you've filled.")
			v3826(p636, "Island", function()
				return t4.Guide2.islands()
			end, "GuideIsland", "guideIsland")
			v3743(v3805(p636, "About This Island", "Pick an island"), t4.Guide2.islandText, 3)
		end)
		p636:Section("My Collection Report")
		v3785("My Collection Report", function()
			v3805(p636, "Tip", "Everything you've collected and what's left: rods owned, rods you can still buy (and can afford), rods that come from quests or events, and your bestiary.")
			v3743(v3805(p636, "Report", "Checking..."), t4.Report.text, 10)
		end)
		p636:Section("This Session's Catches")
		v3785("This Session's Catches", function()
			v3805(p636, "Tip", "How many shiny, sparkling and mutated fish you caught since you ran the script.")
			v3743(v3805(p636, "Catches", "Checking..."), t4.Guide.catchText, 3)
		end)
	end
	t306.buildBestiary = function(p637)
		p637:Section("Progress")
		v3785("Progress", function()
			v3805(p637, "Tip", "How much of the bestiary you have filled and which islands still have fish you need. To fish for them automatically, use Auto Bestiary in the Fishing tab.")
			v3743(v3805(p637, "Bestiary", "Checking..."), t35.text, 5)
		end)
		p637:Section("Missing Fish By Island")
		v3785("Missing Fish By Island", function()
			v3805(p637, "Tip", "Pick an island to see every fish you still need from it, then press Fish There.")

			local island = v3826(p637, "Island", function()
				return t4.BestiaryTab.islands()
			end, "BestiaryIsland", "bestiaryIsland")

			v3801(p637, "Refresh Islands", function()
				v3830(island, t4.BestiaryTab.islands())
			end)
			v3743(v3805(p637, "Still Need", "Checking..."), t4.BestiaryTab.text, 5)
			v3801(p637, "Fish There", function()
				local bestiaryIsland = t3.bestiaryIsland

				if type(bestiaryIsland) ~= "string" then
					v64("Bestiary", "Pick an island first.", "Warning")

					return
				end

				if t35.go(bestiaryIsland) then
					t22.save()
					t3.useSpot = true
					pcall(function()
						t5.els.UseSpot:Set(true)
					end)
					v64("Bestiary", "Fishing at " .. bestiaryIsland .. ". Turn on Start Fishing if it's off.", "Success")
				else
					v64("Bestiary", "Couldn't get to " .. bestiaryIsland .. ".", "Warning")
				end
			end)
			v3801(p637, "Go To The Island With The Most Missing Fish", function()
				local v4036 = t35.zoneList()[1]

				if v4036 and t35.go(v4036.zone) then
					t22.save()
					v64("Bestiary", "Went to " .. v4036.zone .. " (" .. v4036.n .. " fish left).", "Success")
				else
					v64("Bestiary", "Nothing left to find, or the island isn't loaded.", "Info")
				end
			end)
		end)
	end
	t306.buildAfk = function(p638)
		p638:Section("Overnight Mode")
		v3785("Overnight Mode", function()
			v3805(p638, "Tip", "Going to sleep or leaving your PC for hours or days? Set your fishing method, stand where you want to fish, then turn this on. It turns on everything that keeps a farm alive: anti AFK, reconnect, Farm Doctor, resume after rejoin, staff pause, auto sell when your backpack is full, memory cleaning, a farm diary, alerts and low FPS to keep your PC cool.")
			v3797(p638, "FPS While Overnight (Lower = Cooler PC)", "NightFps", 5, 60, 15, 1, v3788("nightFps"))
			v3794(p638, "Overnight Mode", "NightOn", function(p639)
				t3.nightOn = p639
				t4.Night.apply(p639)

				if p639 then
					v64("Overnight Mode", "Everything for long AFK is on. Turn on Start Fishing if it's off.", "Success")
				end
			end)
			v3805(p638, "Tip", "Turning Overnight Mode off only brings your FPS back. Everything it turned on stays on so you can choose what to keep.")
		end)
		p638:Section("Backpack Full")
		v3785("Backpack Full", function()
			v3805(p638, "Tip", "Sells your fish when your backpack gets this full, so the farm never stops because it can't hold more. Favourited fish are never sold.")
			v3797(p638, "Sell When I Have This Many Fish", "BagSellAt", 20, 1000, 150, 10, v3788("bagSellAt"))
			v3841(p638, "Auto Sell When Backpack Is Full", "BagSellOn", "bagSellOn")
		end)
		p638:Section("Alerts While You're Away")
		v3785("Alerts While You're Away", function()
			v3805(p638, "Tip", "Sends a Discord message when something happens. Put your webhook link in the Webhook tab first.")
			v3841(p638, "Ping Me If I Get Kicked Or Disconnected", "HookKick", "hookKick")
			v3841(p638, "Send Level Ups", "HookLevel", "hookLevel")
		end)
		p638:Section("Farm Diary")
		v3785("Farm Diary", function()
			v3805(p638, "Tip", "Every 10 minutes it writes a line to the file Fisch_Diary.txt in your executor's NEOX HUB folder: time, fish, coins, level and what the farm was doing. Check it when you come back, even after a crash.")
			v3841(p638, "Write A Farm Diary", "DiaryOn", "diaryOn")
			v3801(p638, "Write A Line Now", function()
				t4.Night.diary()
				v64("Farm Diary", "Saved.", "Success")
			end)
		end)
		p638:Section("All Time Stats")
		v3785("All Time Stats", function()
			v3805(p638, "Tip", "Adds up your fish, coins and hours across every session, even after you leave and come back. Saved in your executor's NEOX HUB folder.")
			v3841(p638, "Track All Time Stats", "AllTimeOn", "allTimeOn")
			v3743(v3805(p638, "All Time", "Checking..."), t4.Night.allTimeText, 10)
		end)
		p638:Section("Memory Cleaner")
		v3785("Memory Cleaner", function()
			v3805(p638, "Tip", "Long sessions slowly fill up memory with leftover effects. This clears them every few minutes so the game doesn't slow down or crash after hours.")
			v3797(p638, "Clean Every (Minutes)", "MemCleanMins", 5, 120, 30, 5, v3788("memCleanMins"))
			v3841(p638, "Auto Clean Memory", "MemClean", "memClean")
			v3801(p638, "Clean Now", function()
				v64("Memory Cleaner", "Cleared " .. t4.Night.clean() .. " leftover effects.", "Success")
			end)
		end)
		p638:Section("AFK Spot")
		v3785("AFK Spot", function()
			v3805(p638, "Tip", "Pick a place and it keeps fishing there. If you die, it goes back.")
			v3826(p638, "Place", function()
				return t23.names()
			end, "AfkPlace", "afkPlace")
			v3841(p638, "AFK Spot Fishing (Goes To The Water There And Fishes)", "AfkSpot", "afkSpot")
			v3801(p638, "Fish From Where I Stand", function()
				if t22.save() then
					t3.useSpot = true
					pcall(function()
						t5.els.UseSpot:Set(true)
					end)
					v64("AFK Spot", "Saved. The farm will always come back here.", "Success")
				end
			end)
			v3801(p638, "Forget My Spot", function()
				t22.pos = nil
				t3.useSpot = false
				pcall(function()
					t5.els.UseSpot:Set(false)
				end)
				t35.clear()
				v64("AFK Spot", "Spot forgotten.", "Info")
			end)
			v3841(p638, "AFK Recovery (Goes Back After Dying)", "AfkRecovery", "afkRecovery")
			v3743(v3805(p638, "AFK Status", "Checking..."), function()
				return t117.note
			end, 2)
		end)
		p638:Section("Island Hop")
		v3785("Island Hop", function()
			v3805(p638, "Tip", "Visits a new island every few seconds for quick XP.")
			v3797(p638, "Seconds Per Island", "HopSecs", 10, 600, 60, 5, v3788("hopSecs"))
			v3841(p638, "Auto Hop Islands (Quick XP From Discovering Places)", "IslandHop", "islandHop")
			v3801(p638, "Next Island", function()
				t115.next()
			end)
			v3743(v3805(p638, "Island Hop Status", "Checking..."), function()
				return t115.note
			end, 2)
		end)
		p638:Section("Auto Swap Rods")
		v3785("Auto Swap Rods", function()
			v3805(p638, "Tip", "Switches between two rods on a timer.")
			v3826(p638, "First Rod", function()
				return t15.ownedRods()
			end, "SwapRodA", "swapRodA")
			v3797(p638, "First Rod Time (Minutes)", "SwapMinsA", 1, 240, 30, 1, v3788("swapMinsA"))
			v3826(p638, "Second Rod", function()
				return t15.ownedRods()
			end, "SwapRodB", "swapRodB")
			v3797(p638, "Second Rod Time (Minutes)", "SwapMinsB", 1, 240, 30, 1, v3788("swapMinsB"))
			v3841(p638, "Stay On The Second Rod (Swap Only Once)", "SwapOnce", "swapOnce")
			v3841(p638, "Auto Swap Rods", "RodSwap", "rodSwap")
			v3743(v3805(p638, "Rod Swap Status", "Checking..."), function()
				return t116.note
			end, 2)
		end)
		p638:Section("Auto Progression")
		v3785("Auto Progression", function()
			v3805(p638, "Tip", "Add rods in the order you want them. It saves coins, buys the next rod and moves to that rod's fishing spot.")

			local nextRod, v4038 = v3831(p638, "Next Rod", function()
				return t105.names("rod")
			end, "Go Near A Rod Shop And Refresh")
			local farmAt, v4040 = v3831(p638, "Farm At", function()
				return t23.names()
			end)

			v3801(p638, "Add To Route", function()
				if not v4038() then
					v64("Progression", "Pick a rod first.", "Warning")

					return
				end

				table.insert(t120.route, {
					rod = v4038(),
					zone = v4040()
				})
				v64("Progression", "Added " .. v4038() .. (v4040() and " then farm at " .. v4040() or "") .. ".", "Success")
			end)
			v3801(p638, "Remove Last", function()
				table.remove(t120.route)
			end)
			v3801(p638, "Refresh Lists", function()
				v3830(nextRod, t105.names("rod"))
				v3830(farmAt, t23.names())
			end)
			v3841(p638, "Auto Progression (Buys Each Rod When You Can Afford It)", "AutoProgress", "autoProgress")
			v3743(v3805(p638, "Route", "Checking..."), function()
				local t318 = { t120.note }

				for i, v in ipairs(t120.route) do
					table.insert(t318, i .. ". " .. v.rod .. (v.zone and " then farm at " .. v.zone or ""))
				end

				if #t120.route == 0 then
					table.insert(t318, "Add rods in the order you want them")
				end

				return table.concat(t318, "\n")
			end, 2)
		end)
		p638:Section("Farm Schedule")
		v3785("Farm Schedule", function()
			v3805(p638, "Tip", "Fishes only between the hours you pick, using your computer's clock. Start 22 and End 8 fishes all night and stops in the morning. It only turns fishing off if the schedule turned it on.")
			v3797(p638, "Start At (Hour)", "SchedStart", 0, 23, 22, 1, v3788("schedStart"))
			v3797(p638, "Stop At (Hour)", "SchedEnd", 0, 23, 8, 1, v3788("schedEnd"))
			v3841(p638, "Farm Schedule", "SchedOn", "schedOn")
			v3743(v3805(p638, "Schedule Status", "Off"), function()
				return t4.Sched.note
			end, 5)
		end)
		p638:Section("Stop After")
		v3785("Stop After", function()
			v3805(p638, "Tip", "Stops fishing after a number of fish, minutes, coins or a level. The first one reached stops it.")
			v3797(p638, "Stop Fishing After This Many Fish (0 = Never)", "StopFish", 0, 5000, 0, 10, v3788("stopFish"))
			v3797(p638, "Stop Fishing After (Minutes, 0 = Never)", "StopMins", 0, 1440, 0, 5, v3788("stopMins"))
			v3797(p638, "Stop When I Have This Many Coins (0 = Never)", "StopCoins", 0, 100000000, 0, 50000, v3788("stopCoins"))
			v3797(p638, "Stop When I Reach Level (0 = Never)", "StopLevel", 0, 1000, 0, 1, v3788("stopLevel"))
			v3826(p638, "When It Stops", {
				"Just Stop",
				"Server Hop",
				"Leave The Game"
			}, "StopAction", "stopAction")
			v3743(v3805(p638, "Limit Status", "Checking..."), function()
				return t4.Limits.note
			end, 2)
		end)
		p638:Section("Session")
		v3785("Session", function()
			v3805(p638, "Tip", "Info about this server and how long you have been here.")
			v3743(v3805(p638, "Session", "Checking..."), function()
				local v4044 = v68(t76.val("uptime"), 0)

				return "Players: " .. #Players:GetPlayers() .. " / " .. Players.MaxPlayers .. "\nServer Age: " .. v70(v4044) .. "\nHere For: " .. v70(os.clock() - t2.startClock)
			end, 2)
			v3797(p638, "Auto Server Hop Every (Minutes, 0 = Off)", "HopEvery", 0, 480, 0, 5, v3788("hopEvery"))
			v3801(p638, "Server Hop", function()
				if not t33.go(false) then
					v64("Server", "No other server found.", "Warning")
				end
			end)
			v3801(p638, "Rejoin Server", t33.rejoin)
		end)
	end
	t306.buildStats = function(p640)
		p640:Section("On Screen Info")
		v3785("On Screen Info", function()
			v3805(p640, "Tip", "A small info box on your screen. Pick what it shows, then turn it on. You can drag it anywhere.")
			v3822(p640, "Show On Screen", t4.Hud.FIELDS, "HudFields", "hudFields")
			v3841(p640, "On Screen Info Panel", "HudOn", "hudOn")
		end)
		p640:Section("Catch Feed")
		v3785("Catch Feed", function()
			v3805(p640, "Tip", "Shows each fish you catch as a small card in the bottom left, coloured by rarity with its value. Cards fade away by themselves. Pick rarities to only show those, or leave it empty to show every catch.")
			v3822(p640, "Only Show These Rarities (None = All)", function()
				return t17.rarityList()
			end, "FeedRarities", "feedRarities")
			v3797(p640, "Show Each Catch For (Seconds)", "FeedSecs", 2, 30, 8, 1, v3788("feedSecs"))
			v3797(p640, "Cards On Screen At Once", "FeedMax", 1, 10, 5, 1, v3788("feedMax"))
			v3841(p640, "Catch Feed", "CatchFeed", "catchFeed")
			v3801(p640, "Show A Test Card", t4.Feed.test)
		end)
		p640:Section("Rare Catch Banner")
		v3785("Rare Catch Banner", function()
			v3805(p640, "Tip", "A big banner at the top of your screen when you catch something rare, so you never miss it. With no rarities picked it shows for Mythical and better.")
			v3822(p640, "Banner Rarities (None = Mythical And Better)", function()
				return t17.rarityList()
			end, "BannerRarities", "bannerRarities")
			v3841(p640, "Rare Catch Banner", "RareBanner", "rareBanner")
			v3801(p640, "Show A Test Banner", t4.Banner.test)
		end)
		p640:Section("Fishing Bar")
		v3785("Fishing Bar", function()
			v3805(p640, "Tip", "A small bar above your hotbar that shows what your rod is doing right now: casting, waiting for a bite, shaking, or reeling with how far along the catch is. It also shows fish caught and fish per hour. You can drag it anywhere.")
			v3841(p640, "Fishing Bar", "FishBar", "fishBar")
		end)
		p640:Section("Boost Alerts")
		v3785("Boost Alerts", function()
			v3805(p640, "Tip", "Tells you the moment this server gets a luck, mutation, shiny or XP boost, or a hunt shows up, so you never fish through a boost without knowing.")
			v3841(p640, "Boost And Hunt Alerts", "BoostAlerts", "boostAlerts")
			v3841(p640, "Also Send Them To My Webhook", "BoostHook", "boostHook")
			v3743(v3805(p640, "Last Alert", "Off"), function()
				return t4.Boosts.note
			end, 2)
		end)
		p640:Section("Server Panel")
		v3785("Server Panel", function()
			v3805(p640, "Tip", "A small panel in the top right with this server's weather, time of day, season, server event, active boosts and which hunts are up right now. Updates every second. You can drag it.")
			v3841(p640, "Server Panel", "WorldPanel", "worldPanel")
		end)
		p640:Section("Session Summary")
		v3785("Session Summary", function()
			v3805(p640, "Tip", "When you turn fishing off, a card pops up with how long you fished, fish caught, their value, coins earned, levels gained, your best catch and top rarities. It closes by itself after 25 seconds.")
			v3841(p640, "Show A Summary When Fishing Stops", "SessionSummary", "sessionSummary")
			v3801(p640, "Show My Last Summary", t4.Summary.show)
			v3841(p640, "Also Send It To My Webhook", "HookSummary", "hookSummary")
		end)
		p640:Section("On Screen Size")
		v3785("On Screen Size", function()
			v3805(p640, "Tip", "Makes the Catch Feed, Banner, Fishing Bar, Server Panel and Summary bigger or smaller. Use a smaller size on phones.")
			v3797(p640, "On Screen Size", "OverlayScale", 0.5, 2, 1, 0.05, v3788("overlayScale"))
			v3801(p640, "Put Everything Back In Place", function()
				t4.Overlay.resetSpots()
				v64("On Screen", "Moved the Fishing Bar and Server Panel back to their spots.", "Success")
			end)
		end)
		p640:Section("Session")
		v3785("Session", function()
			v3805(p640, "Tip", "Everything the farm did this session.")
			v3743(v3805(p640, "This Session", "Checking..."), t128.text, 1)
			v3797(p640, "Guess My Earnings For (Hours)", "ProjHours", 1, 48, 8, 1, v3788("projHours"))
			v3841(p640, "Auto Claim My Sales Booth Earnings", "AutoBooth", "autoBooth")
			v3743(v3805(p640, "If I Keep Farming", "Checking..."), t4.Sched.projection, 5)
		end)
		p640:Section("My Rod")
		v3785("My Rod", function()
			v3805(p640, "Tip", "Your rod's stats, your best rods and better rods you can buy.")
			v3743(v3805(p640, "Equipped Rod Stats", "Checking..."), t4.RodInfo.text, 3)
			v3743(v3805(p640, "Best Rods I Own", "Checking..."), t4.RodInfo.bestText, 10)
			v3743(v3805(p640, "Better Rods You Can Buy (Cheapest First)", "Checking..."), t4.RodInfo.nextText, 10)
		end)
		p640:Section("Recent Catches")
		v3785("Recent Catches", function()
			v3805(p640, "Tip", "Your last 15 catches, newest first.")
			v3743(v3805(p640, "Last 15 Catches", "Nothing yet"), function()
				return t2.recent and #t2.recent > 0 and table.concat(t2.recent, "\n") or "Nothing yet"
			end, 2)
		end)
		p640:Section("Farm Log")
		v3785("Farm Log", function()
			v3805(p640, "Tip", "A list of what the farm did. Copy it if you need to report a problem.")
			v3743(v3805(p640, "What The Farm Did", "Nothing yet"), t8.text, 1)
			v3801(p640, "Copy Farm Log", function()
				v33:Copy(t8.text() .. "\n\n" .. t128.text())
				v64("Farm Log", "Copied. Paste it to report a problem.", "Success")
			end)
			v3801(p640, "Copy My Catch History (Last 300)", function()
				if #t2.history ~= 0 then
					v33:Copy(table.concat(t2.history, "\n"))
					v64("Catch History", "Copied " .. #t2.history .. " catches.", "Success")

					return
				end

				v64("Catch History", "Nothing caught yet this session.", "Info")
			end)
		end)
	end
	t306.buildWebhook = function(p641)
		p641:Section("Discord Webhook")
		v3785("Discord Webhook", function()
			v3805(p641, "Tip", "Paste a Discord webhook link to get messages in your Discord. Add your user ID if you want to be pinged.")
			p641:Input({
				Title = "Webhook Link",
				Placeholder = "https://discord.com/api/webhooks/...",
				Flag = "WebhookUrl",
				Callback = function(p642)
					t3.webhook = tostring(p642 or "")
				end
			})
			p641:Input({
				Title = "My Discord User ID (For Pings)",
				Placeholder = "123456789012345678",
				Flag = "WebhookPing",
				Callback = function(p643)
					t3.hookPing = tostring(p643 or "")
				end
			})
			v3841(p641, "Ping Me On Rare Catches", "HookPingOn", "hookPingOn")
			v3801(p641, "Send Test Message", function()
				local v4045, v4046 = t32.send("NEOX HUB Connected", t128.text(), nil, true)

				v64("Webhook", v4045 and (v4046 == "Queued" and "Test message is waiting its turn, it sends in a few seconds." or "Test message sent.") or v4046, v4045 and "Success" or "Warning")
			end)
			v3743(v3805(p641, "Webhook Status", "Sent 0"), t32.status, 2)
			v3841(p641, "Hourly Report", "HookHourly", "hookHourly")
			v3841(p641, "Send Quest Status", "HookQuests", "hookQuests")
			v3797(p641, "Quest Status Every (Minutes)", "HookQuestMins", 5, 120, 10, 5, v3788("hookQuestMins"))
			v3801(p641, "Send My Backpack Summary", function()
				local v4047, v4048 = t32.send("Backpack Summary", t4.Bag.summary() .. "\n\n" .. t4.RodInfo.text(), 2278750, false)

				v64("Webhook", v4047 and "Sent." or v4048, v4047 and "Success" or "Warning")
			end)
		end)
		p641:Section("Catches")
		v3785("Catches", function()
			v3805(p641, "Tip", "Sends a message when you catch fish of the rarities you pick.")
			v3822(p641, "Send Catches Of These Rarities", function()
				return t17.rarityList()
			end, "HookRarities", "hookRarities")
			v3841(p641, "Also Send Every Mutated Catch", "HookMutated", "hookMutated")
			p641:Input({
				Title = "Also Send Catches Worth More Than (Coins, 0 = Off)",
				Placeholder = "Example: 100000",
				Flag = "HookValue",
				Callback = function(p644)
					local v4049 = tostring(p644 or ""):gsub("[^%d]", "")

					t3.hookValue = tonumber(v4049) or 0
				end
			})
			v3841(p641, "Send Catches", "HookCatch", "hookCatch")
			v3841(p641, "Send When I Sell", "HookSell", "hookSell")
		end)
		p641:Section("Progress")
		v3785("Progress", function()
			v3805(p641, "Tip", "Sends updates every few minutes.")
			v3794(p641, "Send A Progress Report", "HookReport", function(p645)
				t3.hookReport = p645
				t134.lastReport = os.clock()
			end)
			v3797(p641, "Send A Report Every (Minutes)", "HookEvery", 5, 240, 30, 5, v3788("hookEvery"))
		end)
	end
	t306.buildVisuals = function(p646)
		p646:Section("ESP")
		v3785("ESP", function()
			v3805(p646, "Tip", "Shows players and other things through walls.")
			v3841(p646, "NPC ESP (Find Any NPC)", "EspNpcs", "espNpcs")
			v3841(p646, "Item ESP (Things You Can Pick Up)", "EspItems", "espItems")
			v3841(p646, "Player ESP", "EspPlayers", "espPlayers")
			v3841(p646, "Boss And Event Pool ESP", "EspBosses", "espBosses")
			v3841(p646, "Other Players' Boats ESP", "EspBoats", "espBoats")
			v3841(p646, "Ore And Rock ESP", "EspOres", "espOres")
			v3805(p646, "Tracers And Boxes", "Lines and boxes drawn on your screen. They need an executor with the Drawing library (most PC executors have it).")
			v3841(p646, "Player Tracers", "PTracers", "pTracers")
			v3841(p646, "Player Boxes", "PBoxes", "pBoxes")
			v3841(p646, "Tracers To Everything With ESP", "WTracers", "wTracers")
			v3826(p646, "Tracers Start From", {
				"Bottom",
				"Center",
				"Top",
				"Mouse"
			}, "TracerFrom", "tracerFrom")
			v3797(p646, "ESP Max Distance", "EspDist", 100, 20000, 3000, 100, v3788("espDist"))
		end)
		p646:Section("Spoofer")
		v3785("Spoofer", function()
			v3805(p646, "Tip", "Changes your name, level, title and coins on your own screen, for videos and screenshots. Only you see it, nothing real changes and other players still see the real ones. Leave a box empty to keep the real value.")
			p646:Input({
				Title = "Fake Name",
				Placeholder = "Name to show",
				Flag = "SpoofName",
				Callback = function(p647)
					t3.spoofName = tostring(p647 or "")
				end
			})
			p646:Input({
				Title = "Fake Level",
				Placeholder = "Example: 999",
				Flag = "SpoofLevel",
				Callback = function(p648)
					t3.spoofLevel = tostring(p648 or "")
				end
			})
			p646:Input({
				Title = "Fake Title",
				Placeholder = "Title to show",
				Flag = "SpoofTitle",
				Callback = function(p649)
					t3.spoofTitle = tostring(p649 or "")
				end
			})
			p646:Input({
				Title = "Fake Coins",
				Placeholder = "Example: 999999999",
				Flag = "SpoofCoins",
				Callback = function(p650)
					t3.spoofCoins = tostring(p650 or "")
				end
			})
			v3841(p646, "Spoofer", "SpoofOn", "spoofOn")
		end)
		p646:Section("World")
		v3785("World", function()
			v3805(p646, "Tip", "Changes how the game looks. Only you see it.")
			v3794(p646, "Full Bright", "Bright", function(p651)
				t3.bright = p651
				t136.light()
			end)
			v3794(p646, "No Fog", "NoFog", function(p652)
				t3.noFog = p652
				t136.light()
			end)
			v3841(p646, "Custom Field Of View", "FovOn", "fovOn")
			v3797(p646, "Field Of View", "Fov", 50, 120, 80, 1, v3788("fov"))
			v3826(p646, "Time Of Day Look (Only You See It)", {
				"Always Day",
				"Sunset",
				"Always Night"
			}, "TimeLook", "timeLook")
			v3841(p646, "Streamer Mode (Hide My Name Tag)", "Streamer", "streamer")
			v3841(p646, "Hide Chat", "HideChat", "hideChat")
		end)
	end
	t306.buildPlayer = function(p653)
		p653:Section("Movement")
		v3785("Movement", function()
			v3805(p653, "Tip", "Walk faster, jump higher, fly or walk through walls.")
			v3841(p653, "Custom Walk Speed", "WsOn", "wsOn")
			v3797(p653, "Walk Speed", "Ws", 16, 200, 30, 1, v3788("ws"))
			v3841(p653, "Custom Jump Power", "JpOn", "jpOn")
			v3797(p653, "Jump Power", "Jp", 20, 250, 60, 1, v3788("jp"))
			v3841(p653, "Infinite Jump", "InfJump", "infJump")
			v3841(p653, "Custom Gravity", "GravityOn", "gravityOn")
			v3797(p653, "Gravity (Normal Is 196)", "Gravity", 5, 400, 196, 1, v3788("gravity"))
			v3841(p653, "Custom Hip Height", "HipOn", "hipOn")
			v3797(p653, "Hip Height", "Hip", 0, 50, 2, 0.5, v3788("hip"))
			v3841(p653, "No Animations", "NoAnims", "noAnims")
			v3841(p653, "Noclip", "Noclip", "noclip")
			v3841(p653, "Fly", "Fly", "fly")
			v3797(p653, "Fly Speed", "FlySpeed", 10, 300, 80, 5, v3788("flySpeed"))
			v3794(p653, "Click Teleport (Hold Left Ctrl And Click)", "ClickTp", function(p654)
				t3.clickTp = p654
				t4.ClickTp.hook()
			end)
		end)
		p653:Section("Protection")
		v3785("Protection", function()
			v3805(p653, "Tip", "Keeps you from getting kicked, hurt or bothered.")
			v3841(p653, "Anti AFK", "AntiAfk", "antiAfk")
			v3841(p653, "Walk On Water", "WalkWater", "walkWater")
			v3841(p653, "Walk At Full Speed While Fishing", "FullSpeedFishing", "fullSpeedFishing")
			v3841(p653, "Block Boss And Trap Damage", "BlockDamage", "blockDamage")
			v3841(p653, "No Ragdoll Or Knockback", "NoRagdoll", "noRagdoll")
			v3841(p653, "Block Scripted Deaths (Drowning, Traps, Sharks)", "BlockDrown", "blockDrown")
			v3841(p653, "Stay Active When Tabbed Out", "StayActive", "stayActive")
			v3743(v3805(p653, "Protection Status", "Checking..."), t4.Shield.text, 2)
			v3841(p653, "Catch Indicator (Shows When A Fish Bites)", "CatchIndicator", "catchIndicator")
			v3841(p653, "Decline All Trades", "DeclineTrades", "declineTrades")
			v3841(p653, "Skip Cutscenes", "SkipCutscenes", "skipCutscenes")
		end)
		p653:Section("Play While Farming")
		v3785("Play While Farming", function()
			v3805(p653, "Tip", "Turn this on if you want to walk around yourself sometimes. When you move or jump, fishing, Freeze and AFK Spot pause. When you stand still for the seconds below, everything carries on by itself.")
			v3841(p653, "Pause The Farm While I Move", "PauseOnMove", "pauseOnMove")
			v3797(p653, "Start Again After Standing Still (Seconds)", "PauseSecs", 1, 60, 6, 1, v3788("pauseSecs"))
			v3743(v3805(p653, "Status", "Off"), function()
				return t4.Hands.note
			end, 1)
		end)
		p653:Section("Fix Problems")
		v3785("Fix Problems", function()
			v3805(p653, "Tip", "If the farm ever looks stuck or your character is bugged, press Unstuck first. If that doesn't help, reset your character.")
			v3801(p653, "Unstuck (Fix A Stuck Farm)", function()
				t4.Keeper.unstuck()
				v64("Unstuck", "Cleared anything stuck and went back to your spot.", "Success")
			end)
			v3801(p653, "Reset My Character", function()
				pcall(function()
					v84().Health = 0
				end)
			end)
		end)
		p653:Section("Survival")
		v3785("Survival", function()
			v3805(p653, "Tip", "Oxygen, cold, heat and thin air are counted by the game's server, not by your PC, so no script can freeze them. What works: Never Sink keeps you above water so oxygen never drains, and No Lava And Kill Parts stops lava and deadly water from touching you. Neither of these moves you anywhere. Turn on what you want.")
			v3841(p653, "No Lava And Kill Parts (Lava, Deadly And Freezing Water)", "NoLava", "noLava")
			v3841(p653, "Survival Guard (Moves You To Safety Before A Bar Runs Out)", "SurviveGuard", "surviveGuard")
			v3841(p653, "Never Sink Underwater (Keeps You On Top Of The Water)", "NoSink", "noSink")
			v3841(p653, "Escape When My Health Is Low (Moves You)", "HealthEscape", "healthEscape")
			v3805(p653, "Tip", "Want to swim or dive on purpose? Turn off Never Sink Underwater first.")
			v3743(v3805(p653, "Survival Status", "Checking..."), function()
				return t4.Survive.note
			end, 2)
		end)
		p653:Section("Boat")
		v3785("Boat", function()
			v3805(p653, "Tip", "Makes your boat faster or lets it fly. You must be driving the boat.")
			v3841(p653, "Boat Speed", "BoatSpeed", "boatSpeed")
			v3797(p653, "Speed Multiplier", "BoatMult", 1, 6, 2, 0.1, v3788("boatMult"))
			v3841(p653, "Fast Stop", "BoatStop", "boatStop")
			v3841(p653, "Boat Fly", "BoatFly", "boatFly")
			v3797(p653, "Boat Fly Speed", "BoatFlySpeed", 20, 400, 80, 5, v3788("boatFlySpeed"))
		end)
		p653:Section("Interact")
		v3785("Interact", function()
			v3805(p653, "Tip", "Makes pressing E on things instant and work from further away.")
			v3794(p653, "Instant Interact (No Holding Prompts)", "InstantPrompts", function(p655)
				t3.instantPrompts = p655
				t4.Prompts.refresh()
			end)
			v3794(p653, "Longer Interact Range", "LongPrompts", function(p656)
				t3.longPrompts = p656
				t4.Prompts.refresh()
			end)
		end)
		p653:Section("Camera")
		v3785("Camera", function()
			v3805(p653, "Tip", "Zoom out further, hide the game UI or watch other players.")
			v3841(p653, "Unlock Camera Zoom", "ZoomOut", "zoomOut")
			v3841(p653, "Hide Game UI", "HideGameUi", "hideGameUi")

			local function v4050()
				local t319 = {}

				for _, player in ipairs(Players:GetPlayers()) do
					if player ~= LocalPlayer then
						table.insert(t319, player.Name)
					end
				end

				return v100(t319)
			end

			local u4054
			local v4055 = p653:Dropdown({
				Title = "Spectate Player",
				Values = #v4050() > 0 and v4050() or { "Nobody Here" },
				AllowNone = true,
				Callback = function(p657)
					if type(p657) == "table" then
						p657 = p657[1]
					end

					u4054 = p657
				end
			})

			v3813(v4055, v4050, "Nobody Here")
			v3801(p653, "Start Spectating", function()
				if not t96.set(u4054) then
					v64("Spectate", "Pick a player first.", "Warning")
				end
			end)
			v3801(p653, "Stop Spectating", function()
				t96.set(nil)
			end)
			v3801(p653, "Refresh Players", function()
				v3830(v4055, v4050())
			end)
		end)
	end
	t306.buildPerformance = function(p658)
		p658:Section("Performance")
		v3785("Performance", function()
			v3805(p658, "Tip", "Makes the game lighter so it runs better on slow PCs and while AFK. Not sure what to pick? Press Make It Smooth.")
			v3801(p658, "Make It Smooth (One Click)", function()
				t4.Smooth.apply()
				v64("Performance", "Low graphics, no particles and low memory are on, and FPS is unlocked.", "Success")
			end)
			v3841(p658, "Auto Smooth When The Game Lags", "AutoSmooth", "autoSmooth")
			v3841(p658, "Mute Game Sounds", "MuteGame", "muteGame")
			v3801(p658, "Unlock FPS", function()
				if not v1307(999) then
					v64("Performance", "Your executor can't change the FPS cap.", "Warning")
				end
			end)
			v3794(p658, "FPS Cap", "FpsCapOn", function(p659)
				t3.fpsOn = p659

				if p659 then
					if not v1307(v68(t3.fpsCap, 60)) then
						v64("Performance", "Your executor can't change the FPS cap.", "Warning")
					end

					t2.fpsSet = true
				else
					v1307(0)
				end
			end)
			v3797(p658, "Max FPS", "FpsCap", 10, 360, 60, 5, function(p660)
				t3.fpsCap = p660

				if v52("fpsOn") then
					v1307(p660)
				end
			end)
			v3841(p658, "Low Memory Mode", "LowMem", "lowMem")
			v3794(p658, "No Rendering (Saves A Lot Of CPU)", "NoRender", function(p661)
				pcall(function()
					RunService:Set3dRenderingEnabled(not p661)
				end)
			end)
			v3794(p658, "Hide Particles", "NoParticles", function(p662)
				t136.particles(p662)
			end)
			v3794(p658, "Low Graphics", "LowGraphics", function(p663)
				t136.graphics(p663)
			end)
			v3794(p658, "Hide Other Players", "HideOthers", function(p664)
				t3.hideOthers = p664
				t136.others()
			end)
		end)
	end
	t306.buildFinder = function(p665)
		p665:Section("Live Server Finder")
		v3785("Live Server Finder", function()
			v3794(p665, "Show NEOX Server Finder (Hunts, Boosts And Weather In Other Servers)", "FinderGui", function(p666)
				t3.finderGui = p666

				if p666 then
					task.spawn(t4.LiveFinder.build)
				else
					t4.LiveFinder.close()
				end
			end)
		end)
	end
	t306.buildServer = function(p667)
		p667:Section("Server")
		v3785("Server", function()
			v3805(p667, "Tip", "Rejoin, server hop and reconnect if you get kicked.")
			v3841(p667, "Auto Reconnect On Kick", "AutoReconnect", "autoReconnect")
			v3841(p667, "Auto Hop When Ping Is High", "PingHop", "pingHop")
			v3797(p667, "Max Ping (ms)", "HopPing", 150, 1500, 400, 50, v3788("hopPing"))
			v3797(p667, "Rejoin Every (Minutes, 0 = Never)", "RejoinEvery", 0, 720, 0, 15, v3788("rejoinEvery"))
			v3801(p667, "Rejoin", t33.rejoin)
			v3801(p667, "Server Hop", function()
				if not t33.go(false) then
					v64("Server", "No other server found.", "Warning")
				end
			end)
			v3801(p667, "Join Smallest Server", function()
				if not t33.go(true) then
					v64("Server", "No other server found.", "Warning")
				end
			end)
		end)
		p667:Section("Join A Friend")
		v3785("Join A Friend", function()
			v3805(p667, "Tip", "Shows your friends who are playing Fisch right now. Pick one and join their server.")

			local _, v4057 = v3831(p667, "Friend", t4.Friends.names(), "No friends in Fisch right now")

			v3801(p667, "Join Their Server", function()
				local v4058 = v4057()

				if not v4058 or not t4.Friends.join(v4058) then
					v64("Friends", "Pick a friend who is playing Fisch.", "Warning")
				end
			end)
		end)
		p667:Section("Small Servers")
		v3785("Small Servers", function()
			v3805(p667, "Tip", "Keeps you in small servers with fewer players.")
			v3797(p667, "Max Players I Want Around", "CrowdMax", 1, 30, 8, 1, v3788("crowdMax"))
			v3841(p667, "Hop When The Server Gets Too Full", "CrowdHop", "crowdHop")
			v3797(p667, "Hop When The Server Is Older Than (Hours)", "OldHours", 1, 48, 12, 1, v3788("oldHours"))
			v3841(p667, "Hop Old Laggy Servers", "OldHop", "oldHop")
			v3743(v3805(p667, "Crowd Status", "Checking..."), function()
				return t4.Crowd.note
			end, 3)
		end)
		p667:Section("Players Here")
		v3785("Players Here", function()
			v3805(p667, "Tip", "Everyone in your server with their level and rod.")
			v3743(v3805(p667, "Players", "Checking..."), t4.PlayerList.text, 5)
		end)
		p667:Section("Staff Detector")
		v3785("Staff Detector", function()
			v3805(p667, "Tip", "Warns you when game staff join, and can leave or pause fishing.")
			v3841(p667, "Alert When Staff Joins", "StaffAlert", "staffAlert")
			v3841(p667, "Leave When Staff Joins", "StaffLeave", "staffLeave")
			v3841(p667, "Pause Fishing While Staff Is Here", "StaffPause", "staffPause")
			v3743(v3805(p667, "Staff", "Checking..."), function()
				return t4.Staff.note
			end, 3)
		end)
		p667:Section("Hop Until")
		v3785("Hop Until", function()
			v3805(p667, "Tip", "Keeps hopping servers until it finds the event or weather you pick. Put the script in your executor's auto execute folder for this to work.")

			local hopUntilOneOfTheseEvents = v3822(p667, "Hop Until One Of These Events", function()
				return t76.huntNames()
			end, "HopEvents", "hopEvents")
			local orOneOfTheseWeathers = v3822(p667, "Or One Of These Weathers", function()
				return t76.allWeathers()
			end, "HopWeathers", "hopWeathers")

			v3801(p667, "Refresh Lists", function()
				v3830(hopUntilOneOfTheseEvents, t76.huntNames())
				v3830(orOneOfTheseWeathers, t76.allWeathers())
			end)
			v3841(p667, "Or A Server Luck Boost", "HopLuck", "hopLuck")
			v3841(p667, "Or A Mutation Luck Boost", "HopMutLuck", "hopMutLuck")
			v3841(p667, "Or A Shiny Luck Boost", "HopShinyLuck", "hopShinyLuck")
			v3797(p667, "Look Around For (Seconds) Before Hopping", "HopWait", 5, 120, 10, 1, v3788("hopWait"))
			v3794(p667, "Server Hop Until Found (Needs Auto Execute)", "HopUntilOn", function(p668)
				if not p668 then
					t4.HopUntil.stop()
				elseif not t4.HopUntil.start() then
					pcall(function()
						t5.els.HopUntilOn:Set(false)
					end)
				end
			end)
			v3743(v3805(p667, "Hop Until Status", "Checking..."), function()
				return t4.HopUntil.note
			end, 1)
		end)
		p667:Section("Game Server Browser")
		v3785("Game Server Browser", function()
			v3805(p667, "Tip", "The game's own server list. Pick a server to join it.")

			local u4061
			local v4062 = p667:Dropdown({
				Title = "Server",
				Values = { "Press Refresh Servers" },
				AllowNone = true,
				Callback = function(p669)
					if type(p669) == "table" then
						p669 = p669[1]
					end

					u4061 = p669
				end
			})

			v3801(p667, "Refresh Servers", function()
				t97.refresh()

				if not v3830(v4062, t97.labels()) then
					v64("Servers", "The game didn't send a server list, try again.", "Warning")
				end
			end)
			v3801(p667, "Join This Server", function()
				if not u4061 or not t97.join(u4061) then
					v64("Servers", "Refresh and pick a server first.", "Warning")
				end
			end)
			v3801(p667, "Join The Fullest Server", function()
				t97.refresh()

				if not t97.pick("most") then
					v64("Servers", "No server found.", "Warning")
				end
			end)
			v3801(p667, "Join The Emptiest Server", function()
				t97.refresh()

				if not t97.pick("least") then
					v64("Servers", "No server found.", "Warning")
				end
			end)
			v3801(p667, "Join A Random Server", function()
				t14.invoke("RF/ServerBrowser/JoinRandom", 15, "All")
			end)
		end)
		p667:Section("Server Info")
		v3785("Server Info", function()
			v3805(p667, "Tip", "Info about this server.")
			v3743(v3805(p667, "This Server", "Checking..."), function()
				local v4063 = v68(t76.val("uptime"), 0)

				return "Players: " .. #Players:GetPlayers() .. " / " .. Players.MaxPlayers .. "\nRegion: " .. tostring(t76.val("region_city") or "?") .. ", " .. tostring(t76.val("region_country") or "?") .. "\nServer Age: " .. v70(v4063) .. "\nGame Version: " .. tostring(t76.val("version") or "?")
			end, 3)
		end)
		p667:Section("Utility")
		v3785("Utility", function()
			v3805(p667, "Tip", "Extra tools.")
			v3801(p667, "Copy Job Id", function()
				v33:Copy(game.JobId)
				v64("Server", "Job Id copied.", "Success")
			end)
			v3805(p667, "Tip", "To join a friend's server: they press Copy Job Id and send it to you, you paste it below and press Join That Server.")
			p667:Input({
				Title = "Job Id To Join",
				Placeholder = "Paste a Job Id here",
				Flag = "JoinJobId",
				Callback = function(p670)
					t3.joinJobId = tostring(p670 or "")
				end
			})
			v3801(p667, "Join That Server", function()
				t4.joinJob(t3.joinJobId)
			end)
		end)
	end
end

do
	local function v4064()
		if not t2.alive then
			return
		end

		t2.alive = false
		table.clear(t7)
		pcall(t135.clear)
		pcall(t42.release)
		t3.radarOn = false
		t3.afkScreen = false
		pcall(t4.AfkScreen.step)
		pcall(t4.Radar.step)
		t3.hudOn = false
		t3.catchIndicator = false
		t3.ornamentEsp = false
		t3.boatFly = false
		t3.streamer = false
		pcall(t4.Hud.step)
		t3.catchFeed = false
		t3.fishBar = false
		t3.rareBanner = false
		t3.muteGame = false
		t3.hideChat = false
		t3.pauseOnMove = false
		pcall(t4.FishBar.step)
		pcall(t4.Feed.step)
		pcall(t4.Mute.step)
		pcall(t4.Chat.step)
		pcall(t4.Overlay.kill, t4.Banner)
		t3.worldPanel = false
		pcall(t4.World.step)
		pcall(t4.Overlay.kill, t4.Summary)
		t3.finderGui = false
		t3.finderAutoJoin = false
		t3.finderAlert = false
		pcall(t4.LiveFinder.close)
		t3.gravityOn = false
		t3.hipOn = false
		t3.noAnims = false
		pcall(t4.Phys.step)
		t3.spoofOn = false
		t3.pTracers = false
		t3.pBoxes = false
		t3.wTracers = false
		pcall(t4.Spoof.step)
		pcall(t4.Draw.frame)
		pcall(t4.Indicator.step)
		pcall(t4.Ornaments.esp)
		pcall(t4.Look.streamer)
		pcall(function()
			if t4.Boat.fly then
				t4.Boat.fly:Destroy()
			end
		end)
		pcall(t127.clear)
		pcall(t35.clear)
		pcall(t34.clear)
		t3.zoomOut = false
		t3.hideGameUi = false
		pcall(t95.step)
		pcall(t96.set, nil)
		t3.walkWater = false
		pcall(t31.step)
		t3.freeze = false
		t3.autoFish = false
		pcall(t48.step)
		t3.wsOn = false
		t3.jpOn = false
		t3.noclip = false
		t3.fly = false
		pcall(t30.step)
		t3.fovOn = false
		pcall(t136.fov)
		t3.bright = false
		t3.noFog = false
		pcall(t136.light)
		pcall(t136.particles, false)

		if t2.gfxSaved then
			pcall(t136.graphics, false)
		end

		if t3.hideOthers then
			t3.hideOthers = false
			pcall(t136.others)
		end

		if t2.fpsSet then
			v1307(0)
		end

		pcall(function()
			RunService:Set3dRenderingEnabled(true)
		end)

		for _, v in ipairs(t6) do
			pcall(function()
				v:Disconnect()
			end)
		end

		table.clear(t6)
		v24.NEOX_FISCH_Unload = nil
	end

	local t320 = {}

	pcall(function()
		local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

		for _, child in ipairs(PlayerGui:GetChildren()) do
			t320[child] = true
		end
	end)

	local v4071 = v33:CreateWindow({
		Title = "NEOX HUB",
		Subtitle = "Fisch",
		Keybind = "RightControl",
		Size = UDim2.fromOffset(720, 480),
		ResetOnUnload = true,
		ErrorNotifications = false,
		Loading = {
			Title = "NEOX HUB",
			Text = "Loading Fisch"
		},
		ConfigurationSaving = {
			Enabled = true,
			FolderName = "NEOX HUB",
			FileName = "Fisch",
			AutoLoad = false,
			AutoSave = false,
			PerGame = true
		},
		Premium = {
			Link = "https://www.neoxsoftworks.eu/getneox",
			Perks = {
				"No key system, no checkpoints",
				"Instant access every time you play",
				"Priority support on Discord"
			},
			PopupDelay = 600
		},
		Socials = {
			Title = "Community",
			Links = {
				{
					Title = "Discord",
					Link = "https://discord.gg/uC5e2NWFQX"
				},
				{
					Title = "Website",
					Link = "https://www.neoxsoftworks.eu"
				}
			}
		},
		Home = {
			Key = {
				Title = "Membership",
				TotalTime = 36000,
				TypeNames = {
					lifetime = "Lifetime",
					["1month"] = "Monthly",
					monthly = "Monthly",
					default = "Standard 10H",
					weekly = "Weekly",
					free = "Free"
				},
				PremiumLink = "https://www.neoxsoftworks.eu/getneox",
				DiscordLink = "https://discord.gg/uC5e2NWFQX",
				Activate = function(p671)
					local HttpService2 = game:GetService("HttpService")
					local request_ = request or http_request or syn and syn.request

					if not request_ then
						return false, "Your executor can't send requests."
					end

					local clientId = game:GetService("RbxAnalyticsService"):GetClientId()
					local ok, result = pcall(request_, {
						Url = "https://neoxsoftworks.eu/api/keyless-activate",
						Method = "POST",
						Headers = {
							["Content-Type"] = "application/json"
						},
						Body = HttpService2:JSONEncode({
							key = p671,
							hwid = clientId,
							roblox_username = game.Players.LocalPlayer.Name
						})
					})

					if not ok or not result or not result.Body then
						return false, "Couldn't reach the server. Try again."
					end

					local ok2, result2 = pcall(HttpService2.JSONDecode, HttpService2, result.Body)

					if not ok2 or type(result2) ~= "table" then
						return false, "Server error. Try again."
					end

					if not result2.success then
						local v4079 = false
						local message = result2.message or "That key could not be activated."

						return v4079, message
					end

					pcall(function()
						if writefile then
							writefile("neoxkey.txt", p671)
						end
					end)

					local genv = getgenv()

					genv.NEOX_ACTIVE_KEY = p671
					genv.NEOX_ACTIVE_HWID = clientId
					genv.NEOX_KEY_TYPE = result2.key_type
					genv.NEOX_KEY_EXPIRY = result2.expiry
					genv.NEOX_KEY_IS_LIFETIME = result2.is_lifetime == true

					return true, "Premium activated. Re-execute the script to load every Premium feature."
				end
			},
			Stats = {
				"FPS",
				"Ping",
				"Executor",
				"Game",
				"Region",
				"Time",
				"Players",
				"Uptime"
			},
			Pages = { {
				Name = "Update Log",
				Icon = "scroll-text",
				Entries = { {
					Title = "Release",
					Tag = "Dec 29, 2026",
					Changes = { "Release" }
				} }
			} }
		}
	})

	t5.hubGuis = {}
	task.delay(1, function()
		pcall(function()
			local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

			for _, child in ipairs(PlayerGui:GetChildren()) do
				if not t320[child] then
					t5.hubGuis[child] = true
				end
			end
		end)
	end)
	v24.NEOX_FISCH_Unload = function()
		v4064()
		pcall(function()
			v33:Destroy()
		end)
	end
	pcall(function()
		v33:OnUnload(v4064)
	end)
	pcall(function()
		v4071:HeaderButton({
			Icon = "discord",
			Tooltip = "Copy Discord invite",
			Callback = function()
				v33:Copy("https://discord.gg/uC5e2NWFQX")
			end
		})
	end)

	local function v4085(p672, p673)
		return setmetatable({}, {
			__index = function(p674, p675)
				local v4086 = p672[p675]

				if type(v4086) ~= "function" then
					return v4086
				end

				local function v4087(...)
					local ok, result = pcall(v4086, p672, select(2, ...))

					if ok then
						return result
					end

					v64("NEOX HUB", p673 .. ": " .. tostring(result), "Error")

					return nil
				end

				return v4087
			end
		})
	end
	local function v4090(p676, p677, p678, p679)
		local _

		return p676:Tab({
			Title = p677,
			Icon = p678,
			Build = function(p680)
				v3745(p677, function()
					p679(v4085(p680, p677))
				end)
			end
		})
	end

	local v4095 = v4071:TabSection({
		Title = "Main"
	})

	pcall(t5.lockSync)
	v4090(v4095, "Smart", "brain", t306.buildSmart)
	v4090(v4095, "Fishing", "fish", t306.buildFarm)
	v4090(v4095, "AFK", "moon", t306.buildAfk)
	v4090(v4095, "Sell", "coins", t306.buildSell)
	v4090(v4095, "Shop", "shopping-cart", t306.buildShop)
	v4090(v4095, "Items", "package", t306.buildGear)
	v4090(v4095, "Enchant", "sparkles", t306.buildEnchant)

	local v4096 = v4071:TabSection({
		Title = "World"
	})

	v4090(v4096, "Travel", "map-pin", t306.buildTeleport)
	v4090(v4096, "Collecting", "hand", t306.buildCollect)
	v4090(v4096, "Quests", "scroll", t306.buildRewards)
	v4090(v4096, "Events", "party-popper", t306.buildEventTab)
	v4090(v4096, "Sea Events", "waves", t306.buildEvents)
	v4090(v4096, "Server Finder", "radar", t306.buildFinder)

	local v4097 = v4071:TabSection({
		Title = "Info"
	})

	v4090(v4097, "Stats", "trophy", t306.buildStats)
	v4090(v4097, "Bestiary", "book-open", t306.buildBestiary)
	v4090(v4097, "Guides", "book", t306.buildGuide)
	v4090(v4097, "Webhook", "bell", t306.buildWebhook)

	local v4098 = v4071:TabSection({
		Title = "Utility"
	})

	v4090(v4098, "Visuals", "eye", t306.buildVisuals)
	v4090(v4098, "Player", "user", t306.buildPlayer)
	v4090(v4098, "Performance", "gauge", t306.buildPerformance)
	v4090(v4098, "Server", "server", t306.buildServer)

	local t321 = {
		file = "NEOX HUB/Fisch_AutoLoad.txt"
	}

	t321.get = function()
		local ok, result = pcall(function()
			if type(isfile) == "function" and isfile(t321.file) then
				return readfile(t321.file)
			end

			return nil
		end)
		local v4102 = ok and type(result) == "string" and result:gsub("^%s+", ""):gsub("%s+$", "") or nil
		local v4103 = v4102 ~= "" and v4102 or nil

		return v4103
	end
	t321.set = function(p681)
		pcall(function()
			if not (type(isfolder) ~= "function" or type(makefolder) ~= "function" or isfolder("NEOX HUB")) then
				makefolder("NEOX HUB")
			end

			if not p681 or p681 == "" or p681 == "None" then
				if type(delfile) == "function" and type(isfile) == "function" and isfile(t321.file) then
					delfile(t321.file)
				end
			else
				writefile(t321.file, p681)
			end
		end)
	end
	t321.list = function()
		local t322 = { "None" }
		local ok, result = pcall(function()
			return v4071:ListConfigs()
		end)
		local v4107 = ok and type(result) == "table" and result or {}

		for _, v in ipairs(v4107) do
			table.insert(t322, v)
		end

		return t322
	end

	local t323 = {}

	t5.buildAll = function()
		pcall(function()
			v4071:BuildAllTabs()
		end)
	end

	local function stopAll()
		for _, v in ipairs(t307) do
			if type(v) == "table" and v.Value == true and type(v.Set) == "function" then
				pcall(v.Set, v, false)
			end
		end

		for k, v in pairs(t3) do
			if v == true and k:sub(1, 4) == "auto" then
				t3[k] = false
			end
		end

		t14.fire("RE/FishingRod/Reset")
	end

	t5.stopAll = stopAll
	v3745("Settings", function()
		local v4116 = v4071:SettingsTab({
			Server = false
		})

		v4116:Section("Premium")
		pcall(function()
			v3743(v4116:Paragraph({
				Title = "Premium Status",
				Content = t5.premiumText()
			}), t5.premiumText, 5)
		end)
		v4116:Button({
			Title = "Get Premium",
			Callback = function()
				pcall(function()
					v33:Copy("https://neoxsoftworks.eu/getneox")
				end)
				v64("Premium", "Link copied: neoxsoftworks.eu/getneox", "Info")
			end
		})
		v4116:Section("Auto Load")

		local v4117 = t321.get()
		local v4118 = v4116:Dropdown({
			Title = "Auto Load This Config When The Script Starts",
			Values = t321.list(),
			Value = v4117,
			Callback = function(p682)
				if type(p682) == "table" then
					p682 = p682[1]
				end

				t321.set(p682)

				if p682 and p682 ~= "None" then
					v64("Auto Load", "\"" .. tostring(p682) .. "\" will load every time the script starts.", "Success")
				end
			end
		})

		v4116:Button({
			Title = "Refresh Config List",
			Callback = function()
				pcall(function()
					v4118:Refresh(t321.list(), true)
				end)
			end
		})
		v4116:Section("Keybinds")

		local function v4119(p683, p684, p685)
			t323[p684] = {
				element = v4116:Keybind({
					Title = p683,
					Flag = p684,
					Callback = function()
					end
				}),
				run = function()
					if t5.PREMIUM[p685] and not t5.prem then
						local premiumNote = t5.premiumNote
						local v4121 = p683:gsub(" Key$", "")

						premiumNote(v4121)

						return
					end

					if not t5.els[p685] then
						pcall(function()
							v4071:BuildAllTabs()
						end)
					end

					local v4122 = t5.els[p685]

					if v4122 then
						v4122:Set(not v4122.Value)
						v64("NEOX HUB", p683:gsub(" Key$", "") .. (v4122.Value and " on" or " off"), v4122.Value and "Success" or "Info")
					end
				end
			}
		end

		v4119("Auto Cast Key", "AutoFishKey", "AutoFish")
		v4119("Auto Sell Key", "AutoSellKey", "AutoSell")
		v4119("Start Fishing Key", "StartFishingKey", "StartFishing")
		v4119("Fly Key", "FlyKey", "Fly")
		v4119("Noclip Key", "NoclipKey", "Noclip")
		v4119("Boat Fly Key", "BoatFlyKey", "BoatFly")
		t323.PanicKey = {
			element = v4116:Keybind({
				Title = "Panic Key",
				Flag = "PanicKey",
				Callback = function()
				end
			}),
			run = function()
				t4.Panic.go()
				v64("NEOX HUB", "Panic! Everything is off.", "Warning")
			end
		}
		t323.UnstuckKey = {
			element = v4116:Keybind({
				Title = "Unstuck Key",
				Flag = "UnstuckKey",
				Callback = function()
				end
			}),
			run = function()
				task.spawn(pcall, t4.Keeper.unstuck)
				v64("Unstuck", "Cleared anything stuck and went back to your spot.", "Success")
			end
		}
		t323.SellKey = {
			element = v4116:Keybind({
				Title = "Sell All Fish Key",
				Flag = "SellKey",
				Callback = function()
				end
			}),
			run = function()
				task.spawn(pcall, t51.now, true)
			end
		}
		t323.HopKey = {
			element = v4116:Keybind({
				Title = "Server Hop Key",
				Flag = "HopKey",
				Callback = function()
				end
			}),
			run = function()
				v64("Server", "Hopping to another server...", "Info")
				task.spawn(pcall, t33.go, false)
			end
		}
		t323.SpotKey = {
			element = v4116:Keybind({
				Title = "Save Fishing Spot Key",
				Flag = "SpotKey",
				Callback = function()
				end
			}),
			run = function()
				if t22.save() then
					v64("Fishing Spot", "Saved this spot.", "Success")
				end
			end
		}
		t323.StopAllKey = {
			element = v4116:Keybind({
				Title = "Stop Everything Key",
				Flag = "StopAllKey",
				Callback = function()
				end
			}),
			run = function()
				stopAll()
				v64("NEOX HUB", "Stopped every auto feature.", "Warning")
			end
		}
	end)

	local function v4123(p686)
		local element = p686 and p686.element

		if type(element) ~= "table" then
			return nil
		end

		local Value = element.Value

		if Value == nil and type(element.Get) == "function" then
			local ok, result = pcall(element.Get, element)

			Value = ok and result or nil
		end

		if typeof(Value) == "EnumItem" then
			return Value
		end

		if type(Value) ~= "string" or Value == "" then
			return nil
		end

		local ok, result = pcall(function()
			return Enum.KeyCode[Value]
		end)
		local v4130 = ok and result or nil

		return v4130
	end

	pcall(function()
		v55(UserInputService.InputBegan, function(p687)
			if p687.UserInputType ~= Enum.UserInputType.Keyboard or UserInputService:GetFocusedTextBox() then
				return
			end

			local KeyCode = p687.KeyCode

			task.defer(function()
				local u4132 = false

				pcall(function()
					u4132 = v4071._consumedKey == KeyCode or v4071._consumedAt and os.clock() - v4071._consumedAt < 0.3
				end)

				if u4132 then
					return
				end

				for _, v in pairs(t323) do
					local element = v.element

					if (type(element) ~= "table" or not element.Listening) and v4123(v) == KeyCode then
						task.spawn(pcall, v.run)
					end
				end
			end)
		end)
	end)
	task.spawn(function()
		task.wait(1)

		local t324 = {}

		pcall(function()
			t324 = table.clone(v4071.Tabs or {})
		end)

		for _, v in ipairs(t324) do
			if t2.alive then
				pcall(function()
					v:Build()
				end)
				task.wait()

				continue
			end

			return
		end

		pcall(function()
			v4071:BuildAllTabs()
		end)

		local v4139 = t321.get()

		if v4139 and t2.alive then
			local ok, result, result2 = pcall(function()
				return v4071:LoadConfig(v4139)
			end)

			if ok and result then
				v64("Auto Load", "Loaded config \"" .. v4139 .. "\".", "Success")
			else
				v64("Auto Load", "Could not load \"" .. v4139 .. "\": " .. tostring(result2 or result), "Warning")
			end
		end
	end)
end

do
	pcall(function()
		v55(LocalPlayer.CharacterAdded, function()
			t30.flyMover = nil
			t48.anchored = false

			if v52("hideOthers") then
				task.wait(1)
				t136.others()
			end
		end)
	end)
end

do
	v55(LocalPlayer.Idled, function()
		if v323("antiAfk") then
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end
	end)
end

pcall(function()
	v55(GuiService.ErrorMessageChanged, t4.Night.onError)
	v55(GuiService.ErrorMessageChanged, t33.onError)
end)
v55(UserInputService.JumpRequest, t30.jump)
v55(RunService.Stepped, t30.noclipFrame)
v55(RunService.RenderStepped, t30.flyFrame)
v55(RunService.RenderStepped, t4.Look.frame)
v55(RunService.Heartbeat, t4.Boat.frame)
v59("Fish", 0.2, t37.step)
v59("Shake", 0.05, t42.step)
v59("Reel", 0.1, t43.step)
v59("Freeze", 0.3, t48.step)
v59("Catch", 1, t49.step)
v59("Fav", 1.5, t50.step)
v59("Sell", 2, t51.step)
v59("Gear", 3, t54.step)
v59("Totem", 5, t55.step)
v59("Claims", 10, ({
	step = function()
		if v323("autoDaily") and not v65("daily", 600) then
			t14.fire("RE/DailyReward/Claim")
		end

		if v323("autoJournal") and not v65("journal", 300) then
			t14.fire("RE/RodJournal/ClaimAllRodRewards")
		end

		if v52("autoTotemClaim") and not v65("totemclaim", 60) then
			t14.fire("RE/TotemCrafting/ClaimCraft")
		end

		if v52("autoAquarium") and not v65("aquarium", 300) then
			t14.fire("RE/PersonalAquarium/ClaimRewards")
		end

		if v52("autoDevGift") and not v65("devgift", 600) then
			task.spawn(t14.invoke, "RF/DevGift/Claim", 10)
		end

		if v52("autoMastery") and not v65("mastery", 600) then
			local v4143 = t15.rodName()

			task.spawn(function()
				for i = 1, 12 do
					t14.fire("RE/Mastery/ClaimQuest", v4143, i)
					task.wait(0.2)
				end
			end)
		end

		if v52("autoStocking") and not v65("stocking", 600) then
			t14.fire("RE/Fischmas26/StockingVisit")
			task.spawn(t14.invoke, "RF/Fischmas26/StockingClaim", 10)
		end
	end
}).step)
v59("Chests", 2, t58.step)
v59("Mini", 0.2, t121.step)
v59("Roam", 1, t122.step)
v59("Bestiary", 3, t35.step)
v59("Position", 0.2, t34.step)
v59("RodGames", 0.2, t60.step)
v59("Modes", 3, t61.step)
v59("Crab", 2, t69.step)
v59("Items", 1, t70.step)
v59("Sea", 2, t78.step)
v59("Meteor", 2, t79.step)
v59("Appraise", 0.2, t94.step)
v59("Comfort", 0.3, t95.step)
v59("Craft", 5, t99.step)
v59("Shop", 2, t101.step)
v59("Buy", 3, t105.step)
v59("Boost", 10, ({
	step = function()
		local v4145 = tostring(t3.boostName or "Fish Chow")

		if v52("autoBoostBuy") and not v65("boostbuy", 600) then
			t14.fire("RE/PersonalAquarium/PurchaseFishFood", v4145)
		end

		if v52("autoBoostUse") and not v65("boostuse", 600) then
			t14.fire("RE/PersonalAquarium/ActivateFishFood", v4145)
		end
	end
}).step)
v59("Crates", 1, t112.step)
v59("Hopper", 1, t115.step)
v59("Swap", 2, t116.step)
v59("AfkSpot", 2, t117.step)
v59("HuntTotem", 5, t118.step)
v59("BestBait", 5, t119.step)
v59("Progress", 5, t120.step)
v59("Loading", 0.5, ({
	step = function()
		if not v52("hideLoading") then
			return
		end

		local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
		local children = PlayerGui and PlayerGui:GetChildren() or {}

		for _, child in ipairs(children) do
			if child:IsA("ScreenGui") and child.Enabled then
				local v4150 = child.Name:lower()

				if v4150:find("loading") or v4150:find("teleportscreen") or v4150:find("fadegui") then
					child.Enabled = false
				end
			end
		end
	end
}).step)
v59("Codes", 30, function()
	if v52("autoCodes") and not v65("autocodes", 1800) then
		t108.redeemAll()
	end
end)
v59("Enchant", 1, t141.step)
v59("Keeper", 2, t141.keeperStep)
v59("Merlin", 10, t139.step)
v59("Spawns", 1, t4.Spawns.step)
v59("ExtraClaims", 5, t4.Extra.claims)
v59("CagePlace", 1, t4.CagePlace.step)
v59("Shield", 1, t4.Shield.step)
v59("Staff", 5, t4.Staff.step)
v59("QuestItems", 1, t4.QuestItems.step)
v59("Extra2", 1, t4.Extra2.step)
v59("HopUntil", 1, t4.HopUntil.step)
v59("Rep", 2, t4.Rep.step)
v59("Talk", 5, t140.step)
v59("Buffs", 3, t4.Buffs.step)
v59("Shells", 1, t4.Shells.step)
v59("Fireflies", 0.3, t4.Fireflies.step)
v59("Starfall", 10, t4.Starfall.step)
v59("Maps", 2, t4.Maps.step)
v59("Ornaments", 1, t4.Ornaments.step)
v59("Submit", 2, t4.Submit.step)
v59("QuestAuto", 2, t4.QuestAuto.step)
v59("Mastery", 5, t4.Mastery.step)
v59("Survive", 0.5, t4.Survive.step)
v59("Indicator", 0.2, t4.Indicator.step)
v59("Hud", 1, t4.Hud.step)
v59("Reports", 30, t4.Reports.step)
v59("Extra3", 2, t4.Extra3.step)
v59("EventSell", 10, t4.EventSell.step)
v59("Limits", 1, t4.Limits.step)
v59("Crowd", 10, t4.Crowd.step)
v59("LuckWatch", 5, t4.LuckWatch.step)
v59("Radar", 0.1, t4.Radar.step)
v59("Doctor", 5, t4.Doctor.step)
v59("AnglerAuto", 3, t4.AnglerAuto.step)
v59("Stable", 0.5, t4.Stable.step)
v59("OldServer", 60, t4.OldServer.step)
v59("UseAny", 5, t4.UseAny.step)
v59("Night", 10, t4.Night.step)
v59("Premium", 10, t5.lockSync)
v59("Pilot", 10, t4.Pilot.step)
v59("Mine", 1, t4.Mine.step)
v59("Watchdog", 2, t4.Keeper.step)
v59("Hands", 0.2, t4.Hands.step)
v59("Mute", 2, t4.Mute.step)
v59("HookQueue", 1, t32.flush)
v59("Chat", 2, t4.Chat.step)
v59("FishBar", 0.05, t4.FishBar.step)
v59("Feed", 1, t4.Feed.step)
v59("AutoFill", 3, t5.fillStep)
v59("AutoRods", 5, t105.autoRodsStep)
v59("HuntGo", 2, t4.HuntGo.step)
v59("Rush", 2, t4.Rush.step)
v59("Pets", 2, t4.Pets.step)
v59("PetEsp", 2, t4.Pets.espStep)
v59("Boosts", 3, t4.Boosts.step)
v59("LuckStack", 2, t4.Luck.step)
v59("BlackMarket", 2, t4.BM.step)
v59("Daily2", 5, t4.Daily2.step)
v59("BaitX", 3, t4.BaitX.step)
v59("Phys", 0.5, t4.Phys.step)
v59("Kaito", 2, t4.Kaito.step)
v59("Spoof", 0.5, t4.Spoof.step)
v59("Sched", 20, t4.Sched.step)
v59("Store", 2, t4.Store.step)
v59("WeatherKeep", 5, t4.Weather.step)
v59("Sniper", 0.5, t4.Sniper.step)
v59("Factory", 0.3, t4.Factory.step)
v59("XpRush", 5, t4.XpRush.step)
v59("Booth", 10, t4.XpRush.booth)
v59("FinderReport", 15, t4.LiveFinder.reportStep)
v59("FinderGui", 1, t4.LiveFinder.guiStep)
v55(RunService.RenderStepped, t4.Draw.frame)
v59("WorldPanel", 1, t4.World.step)
v59("Summary", 1, t4.Summary.step)
v59("OverlayScale", 1, t4.Overlay.scaleStep)
v55(TeleportService.TeleportInitFailed, t33.failedTp)
v59("Sink", 0.25, t4.Survive.sink)
v59("Chance", 30, t4.Chance.step)
v59("AfkScreen", 1, t4.AfkScreen.step)
v59("ResumeSave", 30, t4.Resume.save)
task.spawn(t4.Resume.boot)
task.spawn(t104.hook)
task.spawn(t105.hook)
task.spawn(t84.hook)
v55(RunService.Heartbeat, t43.frame)
v55(RunService.Heartbeat, t37.fastFrame)
v59("Pools", 2, t127.step)
v59("Water", 0.1, t31.step)
v59("Watch", 5, t134.step)
v59("Esp", 0.5, t135.step)
v59("AfkPulse", 50, ({
	afkPulse = function()
		if not v323("antiAfk") then
			return
		end

		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end)
	end
}).afkPulse)
v59("Hop", 3, t33.step)
v59("Body", 0.25, t30.step)
v59("Fov", 1, t136.fov)
v59("Light", 2, t136.light)