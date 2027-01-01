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

local spilled = {
	Players = game:GetService("Players"),
	RunService = game:GetService("RunService"),
	ReplicatedStorage = game:GetService("ReplicatedStorage"),
	HttpService = game:GetService("HttpService"),
	TeleportService = game:GetService("TeleportService"),
	Lighting = game:GetService("Lighting"),
	VirtualUser = game:GetService("VirtualUser"),
	CollectionService = game:GetService("CollectionService"),
	UserInputService = game:GetService("UserInputService"),
	GuiService = game:GetService("GuiService")
}

spilled.LocalPlayer = spilled.Players.LocalPlayer

do
	local function v5()
		local ok, result = pcall(function()
			return getgenv()
		end)
		local _G_ = ok and type(result) == "table" and result or _G

		return _G_
	end

	spilled.v8 = v5()
end

if type(spilled.v8.NEOX_ELEONS_Unload) == "function" then
	pcall(spilled.v8.NEOX_ELEONS_Unload)
end

do
	local function v9()
		local t1 = {
			"https://github.com/hassanxzayn-lua/Nucleus-UI/releases/latest/download/NucleusUI.lua",
			"https://github.com/hassanxzayn-lua/Nucleus-UI/releases/download/v4.14.1/NucleusUI.lua"
		}

		for i = 1, 4 do
			local ok, result = pcall(game.HttpGet, game, t1[(i - 1) % #t1 + 1])

			if ok and type(result) == "string" and #result > 1000 then
				local chunk = loadstring(result)

				if chunk then
					local ok2, result2 = pcall(chunk)

					if ok2 and type(result2) == "table" and result2.CreateWindow then
						return result2
					end
				end
			end

			task.wait(1)
		end

		return nil
	end

	spilled.v16 = v9()
end

do
	if not spilled.v16 then
		pcall(function()
			game:GetService("StarterGui"):SetCore("SendNotification", {
				Title = "NEOX HUB",
				Text = "Could not download the UI. Check your internet and run the script again.",
				Duration = 10
			})
		end)

		return
	end
end

spilled.t2 = {
	alive = true,
	tried = {},
	startClock = os.clock(),
	battles = 0,
	wins = 0,
	losses = 0,
	caught = 0,
	shinyCaught = 0,
	shinySeen = 0,
	fled = 0,
	encounters = 0,
	apex = 0,
	quests = 0,
	pedia = 0,
	chests = 0,
	hatched = 0,
	eggsStarted = 0,
	eventEggs = 0,
	capsules = 0,
	heals = 0,
	astralRooms = 0,
	astralFloors = 0,
	astralRewards = 0,
	bought = 0,
	crafted = 0,
	evolved = 0,
	flowers = 0,
	levelSeen = {},
	levelsGained = 0,
	vines = 0,
	recent = {},
	fxHidden = {}
}
spilled.t3 = {
	fullFarm = false,
	autoBattle = false,
	skipAnim = false,
	speedOn = false,
	battleSpeed = 3,
	skipVictory = false,
	skipFade = false,
	autoLearn = false,
	healInBattle = false,
	battleHealAt = 35,
	smartSwap = false,
	catchShiny = false,
	catchNew = false,
	catchNewShiny = false,
	catchAll = false,
	catchRarities = {},
	catchSpecies = {},
	plateMode = nil,
	weakenFirst = false,
	weakenTo = 30,
	encounterDelay = 1.1,
	apexHop = false,
	runOthers = false,
	manualShiny = false,
	autoWild = false,
	grassMode = nil,
	farmRoute = nil,
	autoRoam = false,
	autoApex = false,
	autoHealParty = false,
	healAt = 50,
	autoRevive = false,
	autoHealer = false,
	autoQuests = false,
	autoPedia = false,
	autoMail = false,
	autoGifts = false,
	autoChests = false,
	autoCapsules = false,
	autoIncubator = false,
	eggPick = nil,
	eggCharm = false,
	lobbyForEggs = false,
	autoEventEgg = false,
	keepTokens = 0,
	autoAstral = false,
	astralStart = false,
	astralFloors = 0,
	astralRooms = nil,
	gotoRoute = nil,
	tpSpeed = 150,
	instantTp = false,
	espApex = false,
	espChests = false,
	espRoam = false,
	espGrass = false,
	espPlayers = false,
	espDist = 1500,
	fullBright = false,
	fovOn = false,
	fov = 90,
	antiAfk = false,
	autoReconnect = false,
	wsOn = false,
	ws = 24,
	jpOn = false,
	jp = 60,
	infJump = false,
	noclip = false,
	fly = false,
	flySpeed = 60,
	noParticles = false,
	lowGraphics = false,
	hideOthers = false,
	bgNoRender = false,
	fpsCapOn = false,
	fps = 240,
	pingHop = false,
	hopPing = 400,
	webhook = "",
	hookPing = "",
	hookPingOn = false,
	hookCatch = false,
	hookCatchMin = nil,
	hookShiny = false,
	hookShinySeen = false,
	hookApex = false,
	hookFaint = false,
	hookReport = false,
	hookEvery = 30,
	stopAfterMins = 0,
	autoBuyPlates = false,
	minPlates = 10,
	autoBuyPotions = false,
	minPotions = 5,
	leadMode = nil,
	autoTrain = false,
	trainPlan = nil,
	autoRelease = false,
	releaseRarities = {},
	keepPerSpecies = 1,
	boostItems = {},
	autoVines = false,
	craftItems = {},
	keepCredits = 0,
	battleBuys = {},
	autoXp = false,
	autoEvolve = false,
	autoFlowers = false,
	autoSkipDialog = false,
	maxPerSpecies = 0,
	mergeAnswer = nil,
	heldMode = nil,
	salvageItems = {},
	salvageKeep = 0,
	autoBuyBox = false,
	autoAstralRewards = false,
	stopOnPicked = false,
	stopAtLevel = 0,
	autoSurvivalCards = false,
	survivalOrder = nil,
	autoGymReady = false,
	spRerollMode = nil,
	spTarget = 25,
	spRerollCap = 10,
	spUseLocks = false,
	autoBestMoves = false,
	noCutscenes = false,
	autoStory = false,
	runWhenLosing = false,
	healerAt = 45,
	farmOverlay = false,
	shinySound = false,
	stopOnShiny = false,
	stopAtCatches = 0,
	rejoinEvery = 0,
	espPoi = false,
	xpMaxLevel = 100,
	pediaRoute = false,
	apexAlert = false,
	hookApexWake = false,
	blockInvites = false,
	fastDialogue = false,
	resetStuck = false,
	hookStuck = false,
	keepFarming = false
}

do
	spilled.v17 = function(p1)
		return spilled.t3[p1] == true
	end
end

local t4 = {}
local t5 = {}

local function v19(p2, p3)
	local connection = p2:Connect(function(...)
		pcall(p3, ...)
	end)

	table.insert(t4, connection)

	return connection
end

local t6 = {
	lines = {},
	last = {}
}

do
	t6.add = function(p4, p5)
		local v22 = tostring(p4)

		if t6.last[p5 or "x"] == v22 then
			return
		end

		t6.last[p5 or "x"] = v22
		table.insert(t6.lines, 1, os.date("%H:%M:%S") .. "  " .. v22)

		while #t6.lines > 25 do
			table.remove(t6.lines)
		end
	end
end

t6.text = function()
	return #t6.lines > 0 and table.concat(t6.lines, "\n") or "Nothing yet"
end

local function v23(p6, p7, p8)
	if t5[p6] then
		return
	end

	local t7 = {}

	t5[p6] = t7
	task.spawn(function()
		while spilled.t2.alive do
			if t5[p6] == t7 then
				local ok, result = pcall(p8)

				if not ok then
					t6.add("Error in " .. p6 .. ": " .. tostring(result):gsub("^.-:%d+: ", ""), "err:" .. p6)
				end

				if t5[p6] == t7 then
					task.wait(p7 and p7 > 0 and p7 or nil)

					continue
				end
			end

			break
		end
	end)
end
local function v27(p9)
	t5[p9] = nil
end

local v28

do
	v28 = function(p10, p11, p12)
		pcall(function()
			local r19_1 = spilled.v16
			local Notify = spilled.v16.Notify

			Notify(r19_1, p10, p11, p12 or "Info", 4)
		end)
	end
end

local function v31(p13, p14)
	local v32 = spilled.t2.tried[p13]

	if v32 and os.clock() < v32 then
		return true
	end

	if p14 then
		spilled.t2.tried[p13] = os.clock() + p14
	end

	return false
end

local v33

do
	v33 = function(p15, p16)
		spilled.t2.tried[p15] = os.clock() + p16
	end
end

local v34

do
	v34 = function(p17, p18)
		local v35 = tonumber(p17)

		if v35 ~= nil then
			if v35 == v35 then
				return v35
			end
		end

		return p18 or 0
	end
end

local function v36(p19)
	local v37 = math.max(math.floor(p19), 0)
	local v38 = v37 // 3600
	local v39 = v37 % 3600 // 60
	local v40 = v37 % 60

	if v38 > 0 then
		return string.format("%dh %02dm", v38, v39)
	end

	return string.format("%dm %02ds", v39, v40)
end
local function v41(p20)
	local v42 = tonumber(p20) or 0
	local t8 = {
		"",
		"K",
		"M",
		"B",
		"T",
		"Qa",
		"Qi",
		"Sx",
		"Sp",
		"Oc",
		"No",
		"Dc",
		"Ud",
		"Dd",
		"Td",
		"Qad",
		"Qid",
		"Sxd",
		"Spd",
		"Ocd",
		"Nod",
		"Vg"
	}
	local n1 = 1

	while math.abs(v42) >= 1000 and n1 < #t8 do
		v42 /= 1000
		n1 += 1
	end

	if n1 == 1 then
		return tostring(math.floor(v42 + 0.5))
	end

	return string.format("%.2f", v42):gsub("%.?0+$", "") .. t8[n1]
end

local v45

do
	v45 = function()
		return spilled.LocalPlayer.Character
	end
end

local function v46()
	local Character = spilled.LocalPlayer.Character

	return Character and Character:FindFirstChild("HumanoidRootPart")
end

local v48

do
	v48 = function()
		local v49 = v45()

		return v49 and v49:FindFirstChildOfClass("Humanoid")
	end
end

local function v50()
	local v51 = v48()

	return v51 ~= nil and v51.Health > 0 and v46() ~= nil
end

local v52

do
	v52 = function()
		local ok, result = pcall(function()
			return workspace:GetServerTimeNow()
		end)
		local now = ok and result or os.time()

		return now
	end
end

local v56

do
	v56 = function(p21)
		if type(p21) ~= "string" or p21 == "" then
			return nil
		end

		local ok, result = pcall(spilled.HttpService.JSONDecode, spilled.HttpService, p21)

		return ok and type(result) == "table" and result or nil
	end
end

local function v59(p22)
	local t9 = {}

	if type(p22) == "table" then
		for k, v in pairs(p22) do
			if type(k) == "number" then
				if type(v) == "string" then
					table.insert(t9, v)

					continue
				end
			end

			if type(k) == "string" and v then
				table.insert(t9, k)
			end
		end
	elseif type(p22) == "string" then
		for match in p22:gmatch("[^,]+") do
			table.insert(t9, match)
		end
	end

	return t9
end
local function v64(p23)
	local t10 = {}

	for _, v in ipairs(v59(p23)) do
		t10[v] = true
	end

	return t10
end

local t11 = {}
local t12 = {
	byLabel = {}
}
local t13 = {
	file = "NEOX HUB/Eleons_Resume.json"
}
local t14 = {}
local t15 = {}
local t17 = {}
local t18 = {
	bad = {},
	cache = nil,
	cacheAt = 0
}
local t19 = {
	note = "Off",
	home = nil,
	lobbyAt = 0
}
local t20 = {
	els = {}
}
local t22 = {
	marks = {}
}
local t23 = {
	CBS = "Client/Systems/Battle/Session/ClientBattleSession",
	BOH = "Client/Systems/Battle/Session/BattleOverworldHooks",
	VQ = "Client/Systems/Battle/Session/ViewQuery",
	LCO = "Shared/Modules/Battle/Contracts/LegalChoiceOptions",
	GD = "Shared/GameData",
	UTYPE = "Shared/Utils/EleonUtils/UtilEleonType",
	UIND = "Shared/Utils/EleonUtils/UtilEleonIndividual",
	UITEM = "Shared/Utils/ItemUtils/UtilItem",
	PD = "Shared/PlayerData",
	CD = "Client/Modules/ClientData",
	QS = "Shared/Modules/Quests/QuestState",
	PEDIA = "Shared/Modules/Eleons/Pedia",
	INCR = "Shared/Modules/Incubator/IncubatorRules",
	INCE = "Shared/Modules/Incubator/IncubatorEggs",
	BAGC = "Shared/Modules/Bag/BagItemCounts",
	EVEGG = "Shared/Modules/Shop/EventEggRules",
	MAPS = "Shared/Modules/MapAccess",
	NODES = "Framework/Nodes",
	FD = "Framework/FastData",
	GRASS = "Shared/Modules/Eleons/GrassSpawnData",
	PSTATS = "Shared/Modules/PlayerStats",
	PDATTR = "Framework/PlayerDataManager/PlayerDataAttributes",
	CHESTP = "Shared/Modules/Chest/ChestProgress",
	SHEET = "Framework/SheetData",
	CAPS = "Shared/Modules/Capsules/CapsulesRules"
}
local t24

t24 = {
	mods = {},
	failed = {},
	pending = {},
	find = function(p24)
		local r3 = spilled.ReplicatedStorage

		for match in string.gmatch(p24, "[^/]+") do
			r3 = r3 and r3:FindFirstChild(match)

			if r3 then
				continue
			end

			return nil
		end

		return r3
	end,
	mod = function(p25, p26)
		local v84 = t24.mods[p25]

		if v84 ~= nil then
			return v84
		end

		if t24.pending[p25] then
			return nil
		end

		local v85 = t24.failed[p25]

		if v85 and os.clock() - v85 < 10 then
			return nil
		end

		local v86 = t24.find(p25)

		if v86 then
			if v86:IsA("ModuleScript") then
				local u87

				t24.pending[p25] = true
				task.spawn(function()
					local ok, result = pcall(require, v86)

					t24.pending[p25] = nil

					if not ok or result == nil then
						t24.failed[p25] = os.clock()
					else
						t24.mods[p25] = result
					end

					u87 = true
				end)

				local now = os.clock()

				while not u87 do
					local v91 = os.clock() - now

					if v91 < (p26 or 4) then
						task.wait()

						continue
					end

					break
				end

				return t24.mods[p25]
			end
		end

		t24.failed[p25] = os.clock()

		return nil
	end
}

do
	t24.remote = function(p27)
		local RemoteEvents = t24.find("Framework/Nodes/Network/RemoteEvents")

		return RemoteEvents and RemoteEvents:FindFirstChild("node:request:" .. p27) or nil
	end
end

do
	t24.req = function(p28, p29, ...)
		local v93 = t24.remote(p28)

		if not v93 or not v93:IsA("RemoteFunction") then
			return false, "The game is not ready yet."
		end

		local v94 = table.pack(...)
		local u95

		task.spawn(function()
			u95 = table.pack(pcall(v93.InvokeServer, v93, table.unpack(v94, 1, v94.n)))
		end)

		local now = os.clock()

		while not u95 do
			if os.clock() - now < (p29 or 10) then
				task.wait()

				continue
			end

			break
		end

		if not u95 then
			return false, "No reply"
		end

		if u95[1] then
			return u95[2], u95[3], u95[4], u95[5]
		end

		return false, tostring(u95[2])
	end
end

t24.node = function(p30)
	local v97 = t24.mod(t23.NODES)

	if not v97 then
		return nil
	end

	local ok, result = pcall(function()
		return v97.get(p30)
	end)
	local v100 = ok and result or nil

	return v100
end
t24.listen = function(p31, p32)
	local v101 = t24.node(p31)

	if not v101 then
		return false
	end

	local ok, result = pcall(function()
		local function v104(...)
			pcall(p32, ...)
		end

		return v101:connect(v104)
	end)

	if not ok or not result then
		return false
	end

	table.insert(t4, result)

	return true
end

local t25

t25 = {
	get = function()
		local v106 = t24.mod(t23.PD)

		if not v106 then
			return nil
		end

		local ok, result = pcall(v106.Find)

		return ok and result or nil
	end,
	key = function(p33, p34)
		if p33 == nil then
			return nil
		end

		local ok, result = pcall(function()
			return p33[p34]
		end)

		if not ok then
			return nil
		end

		local kind = type(result)

		if kind == "table" or kind == "userdata" then
			local v112 = t24.mod(t23.FD)
			local v113 = false

			if v112 then
				if type(v112.isSpeculation) == "function" then
					local ok2, result2 = pcall(v112.isSpeculation, result)

					v113 = ok2 and result2 == true
				end
			end

			if v113 then
				local ok2, result2 = pcall(function()
					return result:canResolve()
				end)

				if not ok2 or not result2 then
					task.spawn(pcall, function()
						result:waitForResolution()
					end)

					return nil
				end

				local ok3, result3 = pcall(function()
					return result:resolve()
				end)
				local v120 = ok3 and result3 or nil

				return v120
			end
		end

		return result
	end,
	prime = function()
		local v121 = t25.get()

		if not v121 then
			return false
		end

		for _, v in ipairs({
			"attributes",
			"bagInventory",
			"hatchSlots",
			"chestProgress",
			"eleonPediaUnlockLevels",
			"claimedPediaRewards",
			"itemMail",
			"receivedGifts",
			"currencyInventory"
		}) do
			task.spawn(function()
				pcall(function()
					v121:waitForKeyResolution(v)
				end)
			end)
		end

		return true
	end
}

do
	t25.each = function(p35, p36)
		if p35 == nil then
			return
		end

		pcall(function()
			for k, v in p35, nil, nil do
				p36(k, v)
			end
		end)
	end
end

t25.attr = function(p37)
	local v126 = t25.get()
	local v127 = v126 and t25.key(v126, "attributes")

	return v127 and t25.key(v127, p37) or nil
end
t25.bag = function()
	if t25.bagCache then
		if os.clock() - t25.bagAt < 1 then
			return t25.bagCache
		end
	end

	local v128 = t25.readBag()
	local now = os.clock()

	t25.bagCache = v128
	t25.bagAt = now

	return v128
end

do
	t25.readBag = function()
		local v130 = t25.get()
		local v131 = v130 and t25.key(v130, "bagInventory")
		local v132 = t24.mod(t23.BAGC)

		if not v131 or not v132 then
			return {}
		end

		local t26 = {}

		t25.each(v131, function(p38, p39)
			if type(p39) == "table" or type(p39) == "userdata" then
				t26[p38] = {
					itemId = t25.key(p39, "itemId"),
					quantity = t25.key(p39, "quantity")
				}
			end
		end)

		local ok, result = pcall(v132.fromBagSlots, t26)
		local v136 = ok and result or {}

		return v136
	end
end

t25.currencies = function()
	local v137 = t25.get()
	local v138 = v137 and t25.key(v137, "currencyInventory")
	local t27 = {}

	t25.each(v138, function(p40, p41)
		if type(p40) == "string" then
			if tonumber(p41) then
				t27[p40] = tonumber(p41)
			end
		end
	end)

	return t27
end

do
	t25.map = function()
		local CurrentMapId = spilled.LocalPlayer:FindFirstChild("CurrentMapId")

		return CurrentMapId and CurrentMapId:IsA("StringValue") and CurrentMapId.Value ~= "" and CurrentMapId.Value or nil
	end
end

t25.lobbyName = function()
	local v141 = t24.mod(t23.MAPS)

	return v141 and v141.LOBBY_ROUTE_NAME or "Lobby"
end
t25.inLobby = function()
	return t25.map() == t25.lobbyName()
end
t25.mapLabel = function(p42)
	local v142 = p42 or t25.map()

	if not v142 then
		return "Loading"
	end

	local v143 = t24.mod(t23.GD)

	if v143 then
		local ok, result = pcall(v143.findRoute, v142)

		if ok and type(result) == "table" and type(result.displayName) == "string" and result.displayName ~= "" then
			return result.displayName
		end
	end

	return tostring(v142)
end

local t28 = {
	info = {},
	rarities = nil,
	names = nil,
	RANK = {
		Normal = 1,
		Common = 1,
		Uncommon = 2,
		Rare = 2,
		Epic = 3,
		Legendary = 4,
		Mythical = 5,
		Limited = 5,
		Exclusive = 5,
		Secret = 6
	}
}

t28.find = function(p43)
	if p43 == nil then
		return nil
	end

	local v147 = t28.info[p43]

	if v147 ~= nil then
		return v147 or nil
	end

	local v148 = t24.mod(t23.GD)

	if not v148 then
		return nil
	end

	local ok, result = pcall(v148.findEleon, p43)

	t28.info[p43] = ok and type(result) == "table" and result or false

	return t28.info[p43] or nil
end
t28.name = function(p44)
	local v151 = t28.find(p44)
	local name = v151 and v151.name

	if not name then
		name = tostring(p44 or "?")
	end

	return name
end

do
	t28.rarity = function(p45)
		local v153 = t28.find(p45)

		return v153 and v153.rarity or "Common"
	end
end

t28.rank = function(p46)
	return t28.RANK[p46 or ""] or 1
end
t28.types = function(p47)
	local v154 = t28.find(p47)

	if not v154 then
		return {}
	end

	local t29 = {}

	if type(v154.typeName1) == "string" and v154.typeName1 ~= "" then
		table.insert(t29, v154.typeName1)
	end

	if type(v154.typeName2) == "string" and v154.typeName2 ~= "" then
		table.insert(t29, v154.typeName2)
	end

	return t29
end
t28.allNames = function()
	if t28.names then
		return t28.names
	end

	local v156 = t24.mod(t23.GD)

	if not v156 then
		return {}
	end

	local ok, result = pcall(v156.getEleonIds)

	if not ok or type(result) ~= "table" then
		return {}
	end

	local names = {}
	local t30 = {}
	local t31 = {}

	for _, v in ipairs(result) do
		local v164 = t28.find(v)

		if v164 and type(v164.name) == "string" and not t30[v164.name] then
			t30[v164.name] = true
			table.insert(names, v164.name)

			if type(v164.rarity) == "string" then
				t31[v164.rarity] = true
			end
		end
	end

	table.sort(names)

	local rarities = {}

	for k in pairs(t31) do
		table.insert(rarities, k)
	end

	table.sort(rarities, function(p48, p49)
		local v167 = t28.rank(p48)
		local v168 = t28.rank(p49)

		if v167 == v168 then
			return p48 < p49
		end

		return v167 < v168
	end)
	t28.names = names
	t28.rarities = rarities

	return names
end
t28.allRarities = function()
	t28.allNames()

	if t28.rarities and #t28.rarities > 0 then
		return t28.rarities
	end

	return {
		"Common",
		"Rare",
		"Epic",
		"Legendary",
		"Mythical"
	}
end
t28.owned = function(p50)
	if not t28.ownCache or os.clock() - t28.ownAt > 10 then
		local ownCache = {}
		local v170 = t25.get()

		t25.each(v170 and t25.key(v170, "eleons"), function(p51, p52)
			local v171 = t28.name(t25.key(p52, "Name"))

			ownCache[v171] = (ownCache[v171] or 0) + 1
		end)

		local now = os.clock()

		t28.ownCache = ownCache
		t28.ownAt = now
	end

	local v173 = t28.ownCache[t28.name(p50)] or 0

	return v173
end
t28.captured = function(p53, p54)
	local v174 = t24.mod(t23.PEDIA)
	local v175 = t25.get()
	local v176 = v175 and t25.key(v175, "eleonPediaUnlockLevels")

	if not v174 or not v176 then
		return true
	end

	local v177 = t28.find(p53)
	local u178

	pcall(function()
		u178 = v174.findEntry(v177 and v177.name or p53) or v174.findEntry(p53)
	end)

	if not u178 then
		return true
	end

	local ok, result = pcall(v174.getUnlockLevel, v176, u178, p54 == true)

	if not ok then
		return true
	end

	local Captured = v174.DiscoveryLevel and v174.DiscoveryLevel.Captured or 2
	local v182 = tonumber(result) or 0

	return v182 >= Captured
end

local t32 = {
	client = nil,
	loading = false
}

t32.inv = function()
	if t32.client then
		return t32.client.EleonInventory
	end

	if not t32.loading then
		t32.loading = true
		task.spawn(function()
			local v184 = t24.mod(t23.CD, 10)

			if v184 then
				local ok, client = pcall(v184.WaitFor)

				if ok and client then
					t32.client = client
				end
			end

			t32.loading = false
		end)
	end

	return nil
end
t32.slots = function()
	if t32.cache and os.clock() - t32.cacheAt < 0.5 then
		return t32.cache
	end

	local v187 = t32.read()
	local now = os.clock()

	t32.cache = v187
	t32.cacheAt = now

	return v187
end
t32.read = function()
	local v189 = t32.inv()
	local t33 = {}

	if not v189 then
		return t33
	end

	local v191 = t24.mod(t23.UIND)

	for i = 1, 6 do
		local ok, result = pcall(v189.GetPartySlotEleonData, v189, i)
		local ok2, result2 = pcall(v189.GetPartySlotEleonId, v189, i)

		if ok and result then
			local hp = tonumber(t25.key(result, "Health")) or 0
			local max = 0

			if v191 then
				local ok3, result3 = pcall(v191.getMaxHealth, result)

				max = ok3 and tonumber(result3) or 0
			end

			local v201 = t25.key(result, "Name")
			local insert = table.insert
			local v203 = t33
			local t34 = {
				slot = i,
				id = ok2 and result2 or nil,
				rec = result,
				name = t28.name(v201),
				species = v201
			}

			t34.level = tonumber(t25.key(result, "Level")) or 1
			t34.hp = hp
			t34.max = max
			t34.pct = max > 0 and math.clamp(hp / max * 100, 0, 100) or 100
			t34.fainted = t25.key(result, "Fainted") == true or max > 0 and hp <= 0
			t34.shiny = t25.key(result, "Shiny") == true
			insert(v203, t34)
		end
	end

	return t33
end
t32.allFainted = function()
	local v205 = t32.slots()

	if #v205 == 0 then
		return false
	end

	for _, v in ipairs(v205) do
		if v.fainted then
			continue
		end

		return false
	end

	return true
end

do
	t32.text = function()
		local v208 = t32.slots()

		if #v208 == 0 then
			return "Loading"
		end

		local t35 = {}

		for _, v in ipairs(v208) do
			table.insert(t35, v.name .. " Lv" .. v.level .. (v.fainted and " (Fainted)" or " " .. math.floor(v.pct + 0.5) .. "%"))
		end

		return table.concat(t35, ", ")
	end
end

local t36

t36 = {
	token = 0,
	busy = false,
	trips = 0,
	factor = 1,
	pushbacks = 0,
	stop = function()
		t36.token += 1
		t36.busy = false
	end,
	ghost = function()
		local v213 = v45()

		if not v213 then
			return
		end

		for _, descendant in ipairs(v213:GetDescendants()) do
			if descendant:IsA("BasePart") then
				if descendant.CanCollide then
					descendant.CanCollide = false
				end
			end
		end
	end,
	place = function(p55)
		local v216 = v46()

		if not v216 then
			return false
		end

		local v217 = v216.CFrame - v216.Position

		v216.CFrame = CFrame.new(p55) * v217
		pcall(function()
			v216.AssemblyLinearVelocity = Vector3.zero
			v216.AssemblyAngularVelocity = Vector3.zero
		end)

		return true
	end
}
t36.setFallGuard = function(p56)
	local v218 = v48()

	if not v218 then
		return
	end

	if t36.fallGuard == p56 and t36.fallHum == v218 then
		return
	end

	t36.fallGuard = p56
	t36.fallHum = v218

	local function v219()
		v218:SetStateEnabled(Enum.HumanoidStateType.Freefall, not p56)
		v218:SetStateEnabled(Enum.HumanoidStateType.FallingDown, not p56)

		if p56 and v218:GetState() == Enum.HumanoidStateType.Freefall then
			v218:ChangeState(Enum.HumanoidStateType.Running)
		end
	end

	pcall(v219)
end
t36.blocked = {}
t36.markBlocked = function(p57)
	table.insert(t36.blocked, {
		pos = p57,
		at = os.clock()
	})

	while #t36.blocked > 20 do
		table.remove(t36.blocked, 1)
	end
end
t36.isBlocked = function(p58, p59)
	if typeof(p58) ~= "Vector3" then
		return false
	end

	local now = os.clock()

	for i = #t36.blocked, 1, -1 do
		local v222 = t36.blocked[i]

		if now - v222.at > 300 then
			table.remove(t36.blocked, i)

			continue
		end

		if (v222.pos - p58).Magnitude < (p59 or 40) then
			return true
		end
	end

	return false
end

do
	t36.to = function(p60, p61)
		local v223 = v46()

		if not v223 or typeof(p60) ~= "Vector3" then
			return false
		end

		if p60.Y < -400 or p60.Magnitude > 60000 then
			return false
		end

		local v224 = p61 or 4
		local v225 = p60 + Vector3.new(0, 3, 0)
		local Magnitude = (v223.Position - v225).Magnitude

		if Magnitude <= v224 then
			return true
		end

		t36.token += 1

		local token = t36.token

		t36.trips += 1

		if spilled.v17("instantTp") or Magnitude < 30 then
			t36.place(v225)

			return true
		end

		t36.busy = true
		t36.setFallGuard(true)

		local Position = v223.Position
		local t37 = { v225 }
		local Magnitude2 = Vector3.new(v225.X - Position.X, 0, v225.Z - Position.Z).Magnitude

		if Magnitude2 > 60 then
			local v231 = math.max(Position.Y, v225.Y) + math.clamp(Magnitude2 / 10, 25, 60)
			local t38 = {
				Vector3.new(Position.X, v231, Position.Z),
				Vector3.new(v225.X, v231, v225.Z),
				v225
			}

			t37 = t38
		end

		local v235 = Position

		for _, v in ipairs(t37) do
			local v238 = math.max((v - v235).Magnitude / math.max(v34(spilled.t3.tpSpeed, 150) * t36.factor, 20), 0.05)
			local now = os.clock()

			while spilled.t2.alive and t36.token == token and v46() do
				if t36.inBattle and t36.inBattle() then
					t36.token += 1

					break
				end

				if spilled.LocalPlayer:GetAttribute("ReturnToCheckpoint") == true then
					t36.markBlocked(v225)
					t36.token += 1

					break
				else
					local v240 = math.min((os.clock() - now) / v238, 1)

					t36.ghost()
					t36.place(v235:Lerp(v, v240))

					if not (v240 >= 1) then
						spilled.RunService.Heartbeat:Wait()

						continue
					end
				end

				break
			end

			if t36.token == token then
				v235 = v

				continue
			end

			break
		end

		if not spilled.v17("fly") then
			t36.setFallGuard(false)
		end

		if t36.token == token then
			t36.busy = false
			task.delay(0.35, function()
				local v241 = v46()

				if v241 and t36.token == token and (v241.Position - v225).Magnitude > 40 then
					t36.markBlocked(v225)
					t36.pushbacks += 1
					t36.factor = math.max(t36.factor * 0.7, 0.25)
				elseif v241 and t36.token == token and t36.factor < 1 then
					t36.factor = math.min(t36.factor * 1.05, 1)
				end
			end)
		else
			t36.busy = false
		end

		return t36.token == token
	end
end

do
	t36.text = function()
		return "Teleports: " .. t36.trips .. "  Pushed Back: " .. t36.pushbacks .. "  Speed: " .. math.floor(math.max(v34(spilled.t3.tpSpeed, 150) * t36.factor, 20)) .. (t36.factor < 1 and " (slowed down to stay safe)" or "")
	end
end

do
	t36.near = function(p62, p63)
		local v242 = v46()
		local v243 = v242 ~= nil and typeof(p62) == "Vector3"

		if v243 then
			v243 = (v242.Position - p62).Magnitude <= (p63 or 10)
		end

		return v243
	end
end

t36.posOf = function(p64)
	if typeof(p64) ~= "Instance" then
		return nil
	end

	local ok, result = pcall(function()
		if p64:IsA("BasePart") then
			return p64.Position
		end

		if p64:IsA("Model") then
			return p64:GetPivot().Position
		end

		if p64:IsA("Attachment") then
			return p64.WorldPosition
		end

		local BasePart = p64:FindFirstChildWhichIsA("BasePart", true)

		return BasePart and BasePart.Position or nil
	end)
	local v247 = ok and result or nil

	return v247
end
t36.prompt = function(p65)
	if not p65 or not p65:IsA("ProximityPrompt") then
		return false
	end

	if type(fireproximityprompt) == "function" and pcall(fireproximityprompt, p65) then
		return true
	end

	return (pcall(function()
		p65:InputHoldBegin()
		task.wait((p65.HoldDuration or 0) + 0.1)
		p65:InputHoldEnd()
	end))
end

local t39

t39 = {
	wsSaved = nil,
	jpSaved = nil,
	flyMover = nil,
	step = function()
		local v249 = v48()
		local v250 = v46()

		if v249 then
			local v251

			if spilled.v17("wsOn") then
				t39.wsSaved = t39.wsSaved or v249.WalkSpeed
				v249.WalkSpeed = v34(spilled.t3.ws, 24)

				local v252 = v45()

				pcall(function()
					if v252 then
						v252:SetAttribute("WalkSpeedOverride", v34(spilled.t3.ws, 24))
					end

					spilled.LocalPlayer:SetAttribute("WalkSpeedOverride", v34(spilled.t3.ws, 24))
				end)
				t39.wsAttr = true

				if not spilled.v17("wsOn") and t39.wsAttr then
					t39.wsAttr = false
					v251 = v45()
					pcall(function()
						if v251 then
							v251:SetAttribute("WalkSpeedOverride", nil)
						end

						spilled.LocalPlayer:SetAttribute("WalkSpeedOverride", nil)
					end)

					if not spilled.v17("jpOn") then
						if t39.jpSaved then
							v249.UseJumpPower = t39.jpSaved[1]
							v249.JumpPower = t39.jpSaved[2]
							t39.jpSaved = nil
						end
					elseif t39.jpSaved == nil then
						t39.jpSaved = {
							v249.UseJumpPower,
							v249.JumpPower
						}
						v249.UseJumpPower = true
						v249.JumpPower = v34(spilled.t3.jp, 60)
					else
						v249.UseJumpPower = true
						v249.JumpPower = v34(spilled.t3.jp, 60)
					end
				elseif not spilled.v17("jpOn") then
					if t39.jpSaved then
						v249.UseJumpPower = t39.jpSaved[1]
						v249.JumpPower = t39.jpSaved[2]
						t39.jpSaved = nil
					end
				elseif t39.jpSaved == nil then
					t39.jpSaved = {
						v249.UseJumpPower,
						v249.JumpPower
					}
					v249.UseJumpPower = true
					v249.JumpPower = v34(spilled.t3.jp, 60)
				else
					v249.UseJumpPower = true
					v249.JumpPower = v34(spilled.t3.jp, 60)
				end
			else
				if t39.wsSaved then
					v249.WalkSpeed = t39.wsSaved
					t39.wsSaved = nil
				end

				if not spilled.v17("wsOn") and t39.wsAttr then
					t39.wsAttr = false
					v251 = v45()
					pcall(function()
						if v251 then
							v251:SetAttribute("WalkSpeedOverride", nil)
						end

						spilled.LocalPlayer:SetAttribute("WalkSpeedOverride", nil)
					end)

					if not spilled.v17("jpOn") then
						if t39.jpSaved then
							v249.UseJumpPower = t39.jpSaved[1]
							v249.JumpPower = t39.jpSaved[2]
							t39.jpSaved = nil
						end
					elseif t39.jpSaved == nil then
						t39.jpSaved = {
							v249.UseJumpPower,
							v249.JumpPower
						}
						v249.UseJumpPower = true
						v249.JumpPower = v34(spilled.t3.jp, 60)
					else
						v249.UseJumpPower = true
						v249.JumpPower = v34(spilled.t3.jp, 60)
					end
				elseif not spilled.v17("jpOn") then
					if t39.jpSaved then
						v249.UseJumpPower = t39.jpSaved[1]
						v249.JumpPower = t39.jpSaved[2]
						t39.jpSaved = nil
					end
				elseif t39.jpSaved == nil then
					t39.jpSaved = {
						v249.UseJumpPower,
						v249.JumpPower
					}
					v249.UseJumpPower = true
					v249.JumpPower = v34(spilled.t3.jp, 60)
				else
					v249.UseJumpPower = true
					v249.JumpPower = v34(spilled.t3.jp, 60)
				end
			end
		end

		if spilled.v17("fly") and v250 and v249 then
			local flyMover = t39.flyMover

			if not flyMover or flyMover.Parent ~= v250 then
				local BodyVelocity = Instance.new("BodyVelocity")

				BodyVelocity.Name = "NEOXFly"
				BodyVelocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)
				BodyVelocity.Velocity = Vector3.zero
				BodyVelocity.Parent = v250
				t39.flyMover = BodyVelocity
			end

			v249.PlatformStand = true
		elseif t39.flyMover then
			pcall(function()
				t39.flyMover:Destroy()
			end)
			t39.flyMover = nil

			if v249 then
				v249.PlatformStand = false
			end
		end
	end,
	flyFrame = function()
		if spilled.v17("fly") then
			t36.setFallGuard(true)
		elseif t36.fallGuard then
			if not t36.busy then
				t36.setFallGuard(false)
			end
		end

		local flyMover = t39.flyMover

		if spilled.v17("fly") and flyMover then
			if flyMover.Parent then
				local CurrentCamera = workspace.CurrentCamera
				local v257 = v48()
				local vector3 = Vector3.zero

				if v257 and v257.MoveDirection.Magnitude > 0 then
					local LookVector = CurrentCamera.CFrame.LookVector
					local MoveDirection = v257.MoveDirection
					local vector32 = Vector3.new(LookVector.X, 0, LookVector.Z)

					if vector32.Magnitude > 0 then
						vector3 = MoveDirection + Vector3.new(0, LookVector.Y * MoveDirection:Dot(vector32.Unit), 0)
					else
						vector3 = MoveDirection
					end
				end

				if spilled.UserInputService:IsKeyDown(Enum.KeyCode.Space) then
					vector3 += Vector3.new(0, 1, 0)
				elseif spilled.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
					vector3 -= Vector3.new(0, 1, 0)
				end

				flyMover.Velocity = vector3.Magnitude > 0 and vector3.Unit * v34(spilled.t3.flySpeed, 60) or Vector3.zero

				return
			end
		end
	end,
	noclipFrame = function()
		if spilled.v17("noclip") then
			t36.ghost()
		elseif spilled.v17("fly") then
			t36.ghost()

			return
		end
	end,
	jump = function()
		if spilled.v17("infJump") then
			local v262 = v48()

			if v262 then
				v262:ChangeState(Enum.HumanoidStateType.Jumping)
			end
		end
	end
}

local v263

do
	local t40 = {
		autoBattle = true,
		skipVictory = true,
		skipFade = true,
		autoLearn = true,
		healInBattle = true,
		catchShiny = true,
		catchNew = true,
		autoWild = true,
		autoHealParty = true,
		autoRevive = true,
		autoHealer = true,
		autoQuests = true,
		autoPedia = true,
		autoMail = true,
		autoGifts = true,
		autoChests = true,
		autoIncubator = true,
		autoBuyPlates = true,
		autoBuyPotions = true,
		autoAstral = true,
		autoSkipDialog = true,
		autoAstralRewards = true,
		autoSurvivalCards = true,
		noCutscenes = true,
		runWhenLosing = true,
		farmOverlay = true
	}
	local t41 = {
		skipVictory = true,
		skipFade = true,
		autoSkipDialog = true
	}

	v263 = function(p66)
		if spilled.t3[p66] == true or spilled.t3.fullFarm == true and t40[p66] == true then
			return true
		end

		return t41[p66] == true and (spilled.t3.noCutscenes == true or spilled.t3.fullFarm == true)
	end
end

local t42

t42 = {
	note = "Waiting for a battle",
	lastMove = "None",
	foeText = "None",
	attached = setmetatable({}, {
		__mode = "k"
	}),
	speedFor = setmetatable({}, {
		__mode = "k"
	}),
	windows = {},
	refused = {},
	shinyNoted = {},
	noPlateWarned = {},
	outOfPlates = 0,
	followAt = 0,
	session = function()
		local v267 = t24.mod(t23.CBS)

		if not v267 then
			return nil
		end

		local ok, result = pcall(v267.current)

		return ok and result or nil
	end,
	busy = function()
		if t42.session() then
			return true
		end

		local v270 = t24.mod(t23.BOH)

		if v270 then
			local ok, result = pcall(v270.isInBattle)

			if ok and result then
				return true
			end

			local ok2, result2 = pcall(v270.hasPendingExitUi)

			if ok2 and result2 then
				return true
			end
		end

		return false
	end
}

do
	t42.view = function(p67)
		local ok, result = pcall(p67.LatestView, p67)

		if ok and type(result) == "table" then
			return result
		end

		return rawget(p67, "_liveView") or rawget(p67, "_view")
	end
end

t42.choices = function(p68)
	local ok, result = pcall(function()
		return p68.Choices:Get()
	end)

	if ok then
		if type(result) == "table" then
			return result
		end
	end

	local ok2, result2 = pcall(function()
		return p68._choices:Get()
	end)
	local v281 = ok2 and type(result2) == "table" and result2 or nil

	return v281
end
t42.mySide = function(p69, p70)
	local Seats = p69 and p69.Seats and p69.Seats[p70]

	return Seats and Seats.Side or nil
end
t42.field = function(p71)
	local t43 = {}

	if type(p71) ~= "table" or type(p71.Sides) ~= "table" then
		return t43
	end

	for _, side in pairs(p71.Sides) do
		local pairs_ = pairs
		local FieldSlotIds = side.FieldSlotIds or {}

		for _, FieldSlotId in pairs_(FieldSlotIds) do
			local FieldSlots = p71.FieldSlots and p71.FieldSlots[FieldSlotId]
			local Occupant = FieldSlots and FieldSlots.Occupant

			if Occupant ~= nil and p71.Eleons[Occupant] then
				table.insert(t43, Occupant)
			end
		end
	end

	return t43
end
t42.isShiny = function(p72)
	if type(p72) ~= "table" then
		return false
	end

	if type(p72.Own) == "table" then
		return p72.Own.Shiny == true
	end

	return type(p72.Seen) == "table" and p72.Seen.Shiny == true
end
t42.types = function(p73)
	if type(p73) ~= "table" then
		return {}
	end

	if type(p73.Types) == "table" and #p73.Types > 0 then
		return p73.Types
	end

	local v292 = t24.mod(t23.VQ)

	if v292 then
		local ok, result = pcall(v292.typesOf, p73)

		if ok and type(result) == "table" and #result > 0 then
			return result
		end
	end

	return t28.types(p73.Species)
end

do
	t42.pct = function(p74)
		local v295 = tonumber(p74 and p74.Health)
		local v296 = tonumber(p74 and p74.MaxHealth)

		if v295 and v296 and not (v296 <= 0) then
			return math.clamp(v295 / v296 * 100, 0, 100)
		end

		return 100
	end
end

t42.level = function(p75)
	if type(p75) ~= "table" then
		return nil
	end

	local Own = type(p75.Own) == "table" and p75.Own or p75.Seen

	return type(Own) == "table" and tonumber(Own.Level) or nil
end

do
	t42.down = function(p76)
		if type(p76) ~= "table" then
			return true
		end

		if p76.Fainted == true then
			return true
		end

		local v298 = tonumber(p76.Health)

		return v298 ~= nil and v298 <= 0
	end
end

t42.context = function(p77, p78)
	local v299 = t42.mySide(p78, p77.Seat)
	local t44 = {
		s = p77,
		view = p78,
		mySide = v299,
		foes = {},
		mine = {},
		mode = "fight",
		why = "",
		trainer = false
	}

	for _, v in ipairs(t42.field(p78)) do
		local v303 = p78.Seats[p78.Eleons[v].Seat]

		if v303 and v303.Side == v299 then
			table.insert(t44.mine, v)
		else
			table.insert(t44.foes, v)

			if v303 and (v303.Npc ~= nil or v303.User ~= nil) then
				t44.trainer = true
			end
		end
	end

	local v304
	local v305

	for _, foe in ipairs(t44.foes) do
		local v308 = p78.Eleons[foe]

		if v308 then
			if not t42.down(v308) then
				local v309 = t42.pct(v308)

				if not v305 or v309 < v305 then
					v304 = foe
					v305 = v309
				end
			end
		end
	end

	local v310 = v304 or t44.foes[1]
	local v311 = v310 and p78.Eleons[v310]

	t44.foe = v311
	t44.foeId = v310

	if v311 then
		local v312, v313 = t42.decideMode(v311, p78.Seats[v311.Seat] or {}, t44.trainer)

		t44.mode = v312
		t44.why = v313

		local v314 = t42.isShiny(v311)
		local v315 = t28.name(v311.Species)
		local v316 = t42.level(v311)

		t42.foeText = (v314 and "Shiny " or "") .. v315 .. (v316 and " Lv" .. v316 or "") .. " (" .. t28.rarity(v311.Species) .. ") " .. math.floor(t42.pct(v311) + 0.5) .. "%" .. (t44.trainer and " [Trainer]" or "")

		if v314 and not t42.shinyNoted[tostring(p77.BattleId)] then
			t42.shinyNoted[tostring(p77.BattleId)] = true
			spilled.t2.shinySeen += 1
			t17.ping()
			v28("Shiny Found", "A shiny " .. v315 .. " appeared!", "Success")

			if spilled.v17("hookShinySeen") then
				task.spawn(t11.send, "Shiny Eleon Found", "**Eleon:** " .. v315 .. "\n**Rarity:** " .. t28.rarity(v311.Species) .. "\n**Route:** " .. t25.mapLabel(), 16766282, true)
			end
		end
	end

	return t44
end

do
	t42.decideMode = function(p79, p80, p81)
		if p81 then
			return "fight", "Trainer battle"
		end

		local Species = p79.Species
		local v318 = t28.name(Species)
		local v319 = t28.rarity(Species)
		local v320 = t42.isShiny(p79)
		local v321 = p80.CaptureRefused == true or p80.StorageFull == true
		local s1

		if v263("catchShiny") and v320 then
			s1 = "Shiny"
		elseif v263("catchNewShiny") and v320 and not t28.captured(Species, true) then
			s1 = "New shiny for my Pedia"
		elseif v263("catchNew") and not t28.captured(Species, false) then
			s1 = "New for my Pedia"
		elseif spilled.v17("catchAll") then
			s1 = "Catch everything"
		elseif type(spilled.t3.catchRarities) == "table" and spilled.t3.catchRarities[v319] then
			s1 = v319
		elseif type(spilled.t3.catchSpecies) == "table" and spilled.t3.catchSpecies[v318] then
			s1 = "Wanted Eleon"
		end

		local v323 = v34(spilled.t3.maxPerSpecies, 0)

		if s1 and not v320 and s1 ~= "New for my Pedia" and v323 > 0 then
			if v323 <= t28.owned(Species) then
				s1 = nil
			end
		end

		if s1 and not v321 then
			return "catch", s1
		end

		if v263("runOthers") then
			return "run", v321 and "Can't catch it" or "Not on my list"
		end

		return "fight", v321 and "Can't catch it" or "Not on my list"
	end
end

do
	t42.skill = function(p82)
		local v324 = t24.mod(t23.GD)

		if not v324 then
			return nil
		end

		local ok, result = pcall(v324.findSkill, p82)

		return ok and type(result) == "table" and result or nil
	end
end

do
	t42.effect = function(p83, p84)
		local v327 = t24.mod(t23.UTYPE)

		if not v327 or not p83 then
			return 1
		end

		local ok, result = pcall(v327.getTypeEffectivenessAgainstMany, p83, p84)

		return ok and tonumber(result) or 1
	end
end

t42.skillScore = function(p85, p86, p87)
	local v330 = t42.skill(p87.Skill)

	if not v330 then
		return 5
	end

	local v331 = tonumber(v330.power) or 0

	if v330.categoryName == "Status" or v331 <= 0 then
		return 1
	end

	local v332 = tonumber(v330.accuracy)
	local v333, view, t45, n2, n3, ipairs_, v339, v340, v341

	if v332 then
		v333 = math.clamp(v332 / 100, 0.3, 1) or 1
		view = p85.view
		t45 = {}

		if not (p87.Target ~= nil and view.Eleons[p87.Target]) then
			for _, foe in ipairs(p85.foes) do
				table.insert(t45, view.Eleons[foe])
			end

			n2 = 1

			if #t45 > 0 then
				n2 = 0

				for _, v in ipairs(t45) do
					n2 = math.max(n2, t42.effect(v330.typeName, t42.types(v)))
				end
			end

			n3 = 1
			ipairs_ = ipairs
			v339 = p86 and t42.types(p86) or {}

			for _, v in ipairs_(v339) do
				if v == v330.typeName then
					n3 = 1.5
				end
			end

			v340 = tonumber(v330.priority) or 0

			return v331 * n2 * n3 * v333 * (1 + math.clamp(v340, 0, 3) * 0.05)
		end

		v341 = view.Eleons[p87.Target]

		local v348 = view.Seats[v341.Seat]

		if not v348 or v348.Side ~= p85.mySide then
			table.insert(t45, v341)
			n2 = 1

			if #t45 > 0 then
				n2 = 0

				for _, v in ipairs(t45) do
					n2 = math.max(n2, t42.effect(v330.typeName, t42.types(v)))
				end
			end

			n3 = 1
			ipairs_ = ipairs
			v339 = p86 and t42.types(p86) or {}

			for _, v in ipairs_(v339) do
				if v == v330.typeName then
					n3 = 1.5
				end
			end

			return v331 * n2 * n3 * v333 * (1 + math.clamp(tonumber(v330.priority) or 0, 0, 3) * 0.05)
		end
	else
		v333 = 1
		view = p85.view
		t45 = {}

		if not (p87.Target ~= nil and view.Eleons[p87.Target]) then
			for _, foe in ipairs(p85.foes) do
				table.insert(t45, view.Eleons[foe])
			end

			n2 = 1

			if #t45 > 0 then
				n2 = 0

				for _, v in ipairs(t45) do
					n2 = math.max(n2, t42.effect(v330.typeName, t42.types(v)))
				end
			end

			n3 = 1
			ipairs_ = ipairs
			v339 = p86 and t42.types(p86) or {}

			for _, v in ipairs_(v339) do
				if v == v330.typeName then
					n3 = 1.5
				end
			end

			v340 = tonumber(v330.priority) or 0

			return v331 * n2 * n3 * v333 * (1 + math.clamp(v340, 0, 3) * 0.05)
		end

		v341 = view.Eleons[p87.Target]

		local v359 = view.Seats[v341.Seat]

		if not v359 or v359.Side ~= p85.mySide then
			table.insert(t45, v341)
			n2 = 1

			if #t45 > 0 then
				n2 = 0

				for _, v in ipairs(t45) do
					n2 = math.max(n2, t42.effect(v330.typeName, t42.types(v)))
				end
			end

			n3 = 1
			ipairs_ = ipairs
			v339 = p86 and t42.types(p86) or {}

			for _, v in ipairs_(v339) do
				if v == v330.typeName then
					n3 = 1.5
				end
			end

			v340 = tonumber(v330.priority) or 0

			return v331 * n2 * n3 * v333 * (1 + math.clamp(v340, 0, 3) * 0.05)
		end
	end

	return -1
end
t42.plateValue = function(p88)
	local v364 = t24.mod(t23.UITEM)

	if not v364 then
		return 1
	end

	local ok, result = pcall(v364.isGuaranteedCatch, p88)

	if ok and result then
		return 1000000
	end

	local ok2, result2 = pcall(v364.catchRateOf, p88)

	return ok2 and tonumber(result2) or 1
end
t42.healValue = function(p89, p90)
	local v369 = t24.mod(t23.UITEM)

	if not v369 then
		return 0
	end

	local ok, result = pcall(v369.healFractionOf, p89)
	local ok2, result2 = pcall(v369.healFlatOf, p89)
	local n4 = 0

	if ok and tonumber(result) then
		n4 = math.max(n4, (tonumber(result) > 1 and tonumber(result) / 100 or tonumber(result)) * (p90 or 100))
	end

	if ok2 and tonumber(result2) then
		n4 = math.max(n4, tonumber(result2))
	end

	return n4
end
t42.statOf = function(p91, p92)
	local v375 = t24.mod(t23.UIND)
	local v376, v377, ok, result

	if type(p91.Own) == "table" and v375 then
		local ok2, result2 = pcall(v375.getStat, p91.Own, p92)

		if ok2 and tonumber(result2) then
			return tonumber(result2)
		end

		local v382 = t28.find(p91.Species)

		v376 = v382 and tonumber(v382["base" .. p92])

		if v376 then
			v377 = t42.level(p91)

			if v377 then
				ok, result = pcall(v375.computeStat, v376, 0, 0, v377, nil, p92)

				if ok and tonumber(result) then
					return tonumber(result)
				end

				return v376 * v377 / 50 + 5
			end

			v377 = 10
			ok, result = pcall(v375.computeStat, v376, 0, 0, v377, nil, p92)

			if ok and tonumber(result) then
				return tonumber(result)
			end

			return v376 * v377 / 50 + 5
		end
	else
		local v383 = t28.find(p91.Species)

		v376 = v383 and tonumber(v383["base" .. p92])

		if v376 then
			v377 = t42.level(p91) or 10

			if v375 then
				ok, result = pcall(v375.computeStat, v376, 0, 0, v377, nil, p92)

				if ok and tonumber(result) then
					return tonumber(result)
				end
			end

			return v376 * v377 / 50 + 5
		end
	end

	return nil
end
t42.damage = function(p93, p94, p95, p96)
	local v384 = t42.skill(p96.Skill)

	if not v384 or not p94 or not p95 then
		return nil
	end

	local v385 = tonumber(v384.power) or 0

	if v384.categoryName == "Status" or v385 <= 0 then
		return 0, 0
	end

	local v386 = v384.categoryName == "Special"
	local v387 = t42.statOf(p94, v386 and "MATK" or "ATK")
	local statOf = t42.statOf
	local v389 = p95
	local v390 = statOf(v389, v386 and "MDEF" or "DEF")

	if not v387 or not v390 then
		return nil
	end

	local v391 = t42.effect(v384.typeName, t42.types(p95))

	if v391 <= 0 then
		return 0, 0
	end

	local n5 = 1

	for _, v in ipairs(t42.types(p94)) do
		if v == v384.typeName then
			n5 = 1.5
		end
	end

	local v395 = t42.level(p94) or 10
	local v396 = type(v384.hitTimes) == "table" and tonumber(v384.hitTimes[1]) or 1
	local v397 = ((v395 * 2 / 5 + 2) * v385 * (v387 / math.max(v390, 1)) / 50 + 2) * n5 * v391 * math.max(v396, 1)

	return v397 * 0.85, v397
end
t42.targetOf = function(p97, p98)
	if p98.Target ~= nil then
		if p97.view.Eleons[p98.Target] then
			return p97.view.Eleons[p98.Target]
		end
	end

	return p97.foe
end
t42.pick = function(p99, p100)
	local FieldSlot = p100[1] and p100[1].FieldSlot
	local FieldSlots = FieldSlot and p99.view.FieldSlots and p99.view.FieldSlots[FieldSlot]
	local Occupant = FieldSlots and FieldSlots.Occupant and p99.view.Eleons[FieldSlots.Occupant]
	local t46 = {}
	local t47 = {}
	local t48 = {}
	local t49 = {}
	local v405

	for _, v in ipairs(p100) do
		local v408 = v.Target ~= nil and p99.view.Eleons[v.Target] or nil
		local v409 = v408 and p99.view.Seats[v408.Seat]
		local v410 = v408 ~= nil and t42.down(v408)

		if v410 then
			v410 = not (v409 and v409.Side == p99.mySide)
		end

		if v.Kind == "Skill" and v410 then
			v = nil
		end

		if v ~= nil then
			if v.Kind == "Skill" then
				table.insert(t46, v)
			elseif v.Kind == "Capture" then
				table.insert(t47, v)
			elseif v.Kind == "Item" then
				table.insert(t48, v)
			elseif v.Kind == "Swap" then
				table.insert(t49, v)
			elseif v.Kind == "Run" then
				v405 = v
			end
		end
	end

	local v411 = t42.refused[tostring(p99.s.BattleId) .. ":" .. tostring(p99.window)]

	if v263("runWhenLosing") and p99.mode == "catch" and v405 and Occupant and p99.foe and not p99.trainer and not t42.isShiny(p99.foe) and t28.rank(t28.rarity(p99.foe.Species)) < 4 and (not v411 or not v411.run) then
		local v412 = (t42.level(p99.foe) or 0) - (t42.level(Occupant) or 0)

		if v412 >= 10 then
			local v413
			local n6 = -1

			for _, v in ipairs(t49) do
				local v417 = p99.view.Eleons[v.Incoming]
				local v418 = v417

				v418 = v418 and t42.level(v417) or 0

				if v417 and not t42.down(v417) and t42.pct(v417) > 40 and n6 < v418 then
					if (t42.level(p99.foe) or 0) - v418 < 10 then
						v413 = v
						n6 = v418
					end
				end
			end

			if not v413 then
				p99.label = "Running away (it is " .. v412 .. " levels higher, too strong to catch safely)"

				return v405
			end

			p99.label = "Swapping to my strongest Eleon (Lv" .. n6 .. ") to catch it safely"

			return v413
		end
	end

	if p99.mode == "catch" and #t47 > 0 then
		local foe = p99.foe
		local v420 = foe and (t42.isShiny(foe) or t28.rank(t28.rarity(foe.Species)) >= 4)
		local v421 = spilled.v17("weakenFirst") and not v420 and foe and t42.pct(foe) > v34(spilled.t3.weakenTo, 30)

		if v421 then
			v421 = not (v411 and v411.weaken)
		end

		if v421 then
			local v422 = tonumber(foe.Health) or 0
			local v423
			local v424
			local n7 = -1
			local v426
			local huge = math.huge

			for _, v in ipairs(t46) do
				if tostring(v.Skill):lower() == "hold back" then
					v423 = v
				end

				if t42.targetOf(p99, v) == foe then
					local _, v431 = t42.damage(p99, Occupant, foe, v)

					if v431 and v431 > 0 and v431 < v422 - 1 and n7 < v431 then
						v424 = v
						n7 = v431
					end

					local v432 = t42.skillScore(p99, Occupant, v)

					if v431 == nil and v432 > 1 and v432 < huge then
						v426 = v
						huge = v432
					end
				end
			end

			local v433 = v424 or v423 or t42.pct(foe) > 60 and v426 or nil

			if v433 then
				p99.label = "Weakening it with " .. tostring(v433.Skill) .. " (won't knock it out)"

				return v433
			end
		end

		local v434 = spilled.t3.plateMode == "Cheapest Plate First" and not v420

		table.sort(t47, function(p101, p102)
			local v435 = t42.plateValue(p101.Item)
			local v436 = t42.plateValue(p102.Item)

			if v434 then
				return v435 < v436
			end

			return v435 > v436
		end)
		p99.label = "Throwing " .. tostring(t47[1].Item) .. " (" .. p99.why .. ")"

		return t47[1]
	end

	if p99.mode == "catch" and #t47 == 0 and os.clock() - t42.outOfPlates > 30 then
		t42.outOfPlates = os.clock()
		v28("Catch", "You have no plates that work on this Eleon.", "Warning")
	end

	if p99.mode == "run" and v405 and (not v411 or not v411.run) then
		p99.label = "Running away (" .. p99.why .. ")"

		return v405
	end

	if v263("healInBattle") and Occupant then
		if t42.pct(Occupant) < v34(spilled.t3.battleHealAt, 35) and #t48 > 0 then
			local v437
			local n8 = 0

			for _, v in ipairs(t48) do
				if v.Target == FieldSlots.Occupant then
					local v441 = t42.healValue(v.Item, tonumber(Occupant.MaxHealth))

					if n8 < v441 then
						v437 = v
						n8 = v441
					end
				end
			end

			if v437 then
				p99.label = "Healing with " .. tostring(v437.Item)

				return v437
			end
		end
	end

	if v263("healInBattle") and Occupant and type(Occupant.Marks) == "table" and next(Occupant.Marks) ~= nil and #t48 > 0 then
		local v442 = t24.mod(t23.UITEM)

		for _, v in ipairs(t48) do
			if v.Target == FieldSlots.Occupant and v442 then
				local ok, result = pcall(v442.statusEffectCureListOf, v.Item)

				if not ok or type(result) ~= "table" then
					continue
				end

				for _, v2 in ipairs(result) do
					if Occupant.Marks[v2] ~= nil then
						p99.label = "Curing " .. tostring(v2) .. " with " .. tostring(v.Item)

						return v
					end
				end
			end
		end
	end

	if v263("runWhenLosing") and Occupant and p99.foe and not p99.trainer and p99.mode ~= "catch" and v405 and (not v411 or not v411.run) then
		local v449 = (t42.level(p99.foe) or 0) - (t42.level(Occupant) or 0)
		local v450 = t42.pct(Occupant)
		local v451 = t42.pct(p99.foe)

		if v449 >= 5 or v450 < 25 and v451 > 35 then
			local v452
			local n9 = -1

			for _, v in ipairs(t49) do
				local v456 = p99.view.Eleons[v.Incoming]
				local v457 = v456 and t42.level(v456) or 0

				if v456 and not t42.down(v456) and t42.pct(v456) > 40 then
					if n9 < v457 then
						if (t42.level(p99.foe) or 0) - v457 < 5 then
							v452 = v
							n9 = v457
						end
					end
				end
			end

			if v452 then
				p99.label = "Swapping to my strongest Eleon (Lv" .. n9 .. ")"

				return v452
			end

			p99.label = "Running away (" .. (v449 >= 5 and "it is " .. v449 .. " levels higher" or "my Eleon is about to faint") .. ")"

			return v405
		end
	end

	if v263("runWhenLosing") and Occupant and #t49 > 0 and t42.pct(Occupant) < 20 then
		local v458
		local n10 = 40

		for _, v in ipairs(t49) do
			local v462 = p99.view.Eleons[v.Incoming]

			if v462 and not v462.Fainted and n10 < t42.pct(v462) then
				v458 = v
				n10 = t42.pct(v462)
			end
		end

		if v458 then
			p99.label = "Swapping out my Eleon before it faints"

			return v458
		end
	end

	if v263("autoRevive") and p99.trainer and #t48 > 0 then
		local v463 = t24.mod(t23.UITEM)

		for _, v in ipairs(t48) do
			local v466 = p99.view.Eleons[v.Target]

			if not v463 or not v466 or not v466.Fainted or v466.Seat ~= p99.s.Seat then
				continue
			end

			local ok, result = pcall(v463.isRevival, v.Item)

			if not ok or not result then
				continue
			end

			p99.label = "Reviving my fainted Eleon"

			return v
		end
	end

	local v469
	local v470 = -math.huge

	for _, v in ipairs(t46) do
		local v473 = t42.skillScore(p99, Occupant, v)

		if v470 < v473 then
			v469 = v
			v470 = v473
		end
	end

	if p99.foe and #t46 > 0 then
		local v474
		local n11 = -1
		local v476
		local n12 = -1
		local n13 = 0

		for _, v in ipairs(t46) do
			local v481 = t42.targetOf(p99, v)
			local v482 = v481 and p99.view.Seats[v481.Seat]

			if v481 and (not v482 or v482.Side ~= p99.mySide) then
				local v483, v484 = t42.damage(p99, Occupant, v481, v)

				if v483 then
					n13 += 1

					local v485 = t42.skill(v.Skill) or {}
					local v486 = math.clamp((tonumber(v485.accuracy) or 100) / 100, 0.3, 1)

					if (tonumber(v481.Health) or math.huge) <= v483 then
						if tostring(v.Skill):lower() ~= "hold back" then
							local v487 = v486 * 1000 + (tonumber(v485.priority) or 0) * 50 - v484 / 1000000

							if n11 < v487 then
								v474 = v
								n11 = v487
							end
						end
					end

					local v488 = (v483 + v484) / 2 * v486

					if n12 < v488 then
						v476 = v
						n12 = v488
					end
				end
			end
		end

		if v474 then
			p99.label = "Knocking it out with " .. tostring(v474.Skill)

			return v474
		end

		if v476 and math.ceil(#t46 / 2) <= n13 and n12 > 0 then
			v469 = v476
		end
	end

	if v469 and p99.foe and t42.pct(p99.foe) <= 20 and p99.mode ~= "catch" then
		local v489
		local n14 = -1

		for _, v in ipairs(t46) do
			local v493 = t42.skillScore(p99, Occupant, v)
			local v494 = t42.skill(v.Skill)

			if v493 > 1 and v494 then
				if tostring(v.Skill):lower() ~= "hold back" then
					local v495 = (tonumber(v494.accuracy) or 100) * 10 + (tonumber(v494.priority) or 0) * 100 + math.min(v493, 999) / 1000

					if n14 < v495 then
						v489 = v
						n14 = v495
					end
				end
			end
		end

		v469 = v489 or v469
	end

	local tostring_, Kind

	if not spilled.v17("smartSwap") or not (#t49 > 0) or not p99.foe then
		if v469 then
			p99.label = "Using " .. tostring(v469.Skill)

			return v469
		end

		for _, v in ipairs(p100) do
			if v.Kind ~= "Item" and v.Kind ~= "Capture" and v.Kind ~= "Run" then
				p99.label = "Doing " .. tostring(v.Kind)

				return v
			end
		end

		tostring_ = tostring
		Kind = p100[1] and p100[1].Kind
		p99.label = "Doing " .. tostring_(Kind)

		return p100[1]
	end

	local v500 = v470
	local v501
	local n15 = 0

	for _, v in ipairs(t49) do
		local v505 = p99.view.Eleons[v.Incoming]

		if v505 and not v505.Fainted and t42.pct(v505) > 40 and type(v505.Own) == "table" and type(v505.Own.Skills) == "table" then
			local n16 = 0

			for _, skill in pairs(v505.Own.Skills) do
				local Name = type(skill) == "table" and skill.Name or skill

				if type(Name) == "string" then
					n16 = math.max(n16, t42.skillScore(p99, v505, {
						Skill = Name,
						Target = p99.foeId
					}))
				end
			end

			if n15 < n16 then
				v501 = v
				n15 = n16
			end
		end
	end

	if not v501 then
		if v469 then
			p99.label = "Using " .. tostring(v469.Skill)

			return v469
		end

		for _, v in ipairs(p100) do
			if v.Kind ~= "Item" and v.Kind ~= "Capture" and v.Kind ~= "Run" then
				p99.label = "Doing " .. tostring(v.Kind)

				return v
			end
		end

		tostring_ = tostring
		Kind = p100[1] and p100[1].Kind
		p99.label = "Doing " .. tostring_(Kind)

		return p100[1]
	end

	if not (v500 <= 0) then
		if not p99.trainer or not (v500 * 2 <= n15) then
			if v469 then
				p99.label = "Using " .. tostring(v469.Skill)

				return v469
			end

			for _, v in ipairs(p100) do
				if v.Kind ~= "Item" and v.Kind ~= "Capture" and v.Kind ~= "Run" then
					p99.label = "Doing " .. tostring(v.Kind)

					return v
				end
			end

			tostring_ = tostring
			Kind = p100[1] and p100[1].Kind
			p99.label = "Doing " .. tostring_(Kind)

			return p100[1]
		end

		if not (t42.pct(Occupant or {}) > 30) then
			if v469 then
				p99.label = "Using " .. tostring(v469.Skill)

				return v469
			end

			for _, v in ipairs(p100) do
				if v.Kind ~= "Item" and v.Kind ~= "Capture" and v.Kind ~= "Run" then
					p99.label = "Doing " .. tostring(v.Kind)

					return v
				end
			end

			p99.label = "Doing " .. tostring(p100[1] and p100[1].Kind)

			return p100[1]
		end
	end

	p99.label = "Swapping to a better matchup"

	return v501
end

do
	t42.pickIn = function(p103, p104)
		local v516 = p104[1]
		local n17 = -1

		for _, v in ipairs(p104) do
			local Eleons = p103.Eleons and p103.Eleons[v]

			if Eleons and not Eleons.Fainted then
				local v521 = t42.pct(Eleons) * (t42.level(Eleons) or 1)

				if n17 < v521 then
					v516 = v
					n17 = v521
				end
			end
		end

		return v516
	end
end

do
	t42.learn = function(p105)
		local v522 = t42.skill(p105.Learn)
		local v523 = v522 and (v522.categoryName ~= "Status" and tonumber(v522.power) or 0) or 0
		local v524
		local huge = math.huge

		if v263("autoLearn") then
			local ipairs_ = ipairs
			local Known = p105.Known or {}

			for _, v in ipairs_(Known) do
				local v530 = t42.skill(v)
				local v531 = v530 and (v530.categoryName ~= "Status" and tonumber(v530.power) or 0) or 0

				if v531 < huge then
					v524 = v
					huge = v531
				end
			end

			if not v524 or not (huge < v523) then
				v524 = nil
			end
		end

		return {
			Kind = "SkillLearn",
			Seat = p105.Seat,
			Window = p105.Window,
			Learner = p105.Learner,
			Learn = p105.Learn,
			Forget = v524
		}, v524 and "Learned " .. tostring(p105.Learn) .. " (forgot " .. tostring(v524) .. ")" or "Skipped learning " .. tostring(p105.Learn)
	end
end

t42.decide = function(p106, p107, p108)
	local v532 = t24.mod(t23.LCO)
	local v533 = t42.view(p106)

	if not v532 or not v533 then
		return nil
	end

	if p107.Stop == "selection" and p108 then
		local ok, result = pcall(v532.chooseSelection, p107, function(p109)
			for _, v in ipairs(p109) do
				if v.Kind == "Skill" then
					return v
				end
			end

			for _, v in ipairs(p109) do
				if v.Kind ~= "Item" and v.Kind ~= "Capture" then
					return v
				end
			end

			return p109[1]
		end)

		if ok and result then
			return result, "Picked a safe move after the game refused mine"
		end
	end

	if p107.Stop == "selection" then
		local v540 = t42.context(p106, v533)

		v540.window = p107.Window

		local ok, result = pcall(v532.chooseSelection, p107, function(p110)
			return t42.pick(v540, p110)
		end)

		if not ok or not result then
			local ok2, result2 = pcall(v532.chooseSelection, p107, function(p111)
				for _, v in ipairs(p111) do
					if v.Kind == "Skill" then
						return v
					end
				end

				return p111[1]
			end)

			if not ok2 or not result2 then
				return nil
			end

			return result2, "Picked a safe move", v540
		end

		local v547 = result
		local label = v540.label or "Picked a move"

		return v547, label, v540
	end

	if p107.Stop ~= "replacement" then
		if p107.Stop ~= "skillLearn" then
			return nil
		end

		return t42.learn(p107)
	end

	local ok, result = pcall(v532.fillReplacement, p107, function(p112)
		return t42.pickIn(v533, p112)
	end)
	local v551 = ok and result

	v551 = v551 or nil

	return v551, "Sent out my healthiest Eleon"
end
t42.submit = function(p113, p114, p115, p116)
	local v552 = tostring(p113.BattleId) .. ":" .. tostring(p114.Window)

	if t42.windows[v552] then
		return
	end

	t42.windows[v552] = os.clock()
	t42.lastMove = p115 or "Picked a move"
	t6.add("Battle: " .. t42.lastMove, "move")
	t42.note = "Battling"
	task.spawn(function()
		local ok, result, result2 = pcall(p113.SubmitAsync, p113, p114)

		if ok and result == true then
			return
		end

		local v556 = t42.refused[v552] or {}

		t42.refused[v552] = v556
		v556.count = (v556.count or 0) + 1

		if p114.Kind == "Choices" then
			local ipairs_ = ipairs
			local Choices = p114.Choices or {}

			for _, Choice in ipairs_(Choices) do
				if Choice.Kind == "Run" then
					v556.run = true
				end

				if Choice.Kind == "Skill" and p116 and p116.mode == "catch" then
					v556.weaken = true
				end
			end
		end

		t42.note = "The game refused that move (" .. tostring(result2 or result) .. "), trying again"
		t6.add(t42.note, "refuse")

		if v556.count < 4 then
			task.delay(0.6, function()
				t42.windows[v552] = nil
			end)
		end
	end)
end

do
	t42.ended = function(p117, p118, p119)
		local v561 = type(p119) == "table" and p119 or t42.view(p117)

		if type(v561) ~= "table" then
			return
		end

		local v562 = t42.mySide(v561, p117.Seat)

		if v561.Outcome == "Run" or p118 == "Run" then
			spilled.t2.fled += 1
			t6.add("Ran away from a battle", "end")
		elseif v561.WinningSide ~= nil and v562 ~= nil then
			if v561.WinningSide == v562 then
				spilled.t2.wins += 1
				t6.add("Won a battle", "end")
			else
				spilled.t2.losses += 1
				t6.add("Lost a battle", "end")

				if spilled.v17("hookFaint") then
					task.spawn(t11.send, "Lost A Battle", "My party lost a battle on " .. t25.mapLabel() .. ".", 15026253, true)
				end
			end
		end

		local Captures = v561.Captures or {}

		for _, Capture in pairs(Captures) do
			if type(Capture) == "table" and Capture.Captured == true then
				local Record, v567, v568, v569

				if Capture.Seat == nil then
					Record = type(Capture.Record) == "table" and Capture.Record or {}

					local Species = Capture.Species or Record.Name

					v567 = t28.name(Species)
					v568 = Record.Shiny == true
					v569 = t28.rarity(Species)
					spilled.t2.caught += 1

					if v568 then
						spilled.t2.shinyCaught += 1

						if spilled.v17("stopOnShiny") then
							t17.stopFarm("Caught a shiny, stopping the farm.")
						end
					end

					if spilled.v17("stopOnPicked") and type(spilled.t3.catchSpecies) == "table" and spilled.t3.catchSpecies[v567] then
						t17.stopFarm("Caught " .. v567 .. ", one of your picked Eleons. Stopping the farm.")
					end

					local v571 = v34(spilled.t3.stopAtCatches, 0)

					if v571 > 0 and v571 <= spilled.t2.caught then
						t17.stopFarm("Caught " .. spilled.t2.caught .. " Eleons, stopping the farm.")
					end

					table.insert(spilled.t2.recent, 1, (v568 and "Shiny " or "") .. v567 .. " (" .. v569 .. ")")

					while #spilled.t2.recent > 8 do
						table.remove(spilled.t2.recent)
					end
				else
					if Capture.Seat ~= p117.Seat then
						continue
					end

					Record = type(Capture.Record) == "table" and Capture.Record or {}

					local Species = Capture.Species or Record.Name

					v567 = t28.name(Species)
					v568 = Record.Shiny == true
					v569 = t28.rarity(Species)
					spilled.t2.caught += 1

					if v568 then
						spilled.t2.shinyCaught += 1

						if spilled.v17("stopOnShiny") then
							t17.stopFarm("Caught a shiny, stopping the farm.")
						end
					end

					if spilled.v17("stopOnPicked") and type(spilled.t3.catchSpecies) == "table" and spilled.t3.catchSpecies[v567] then
						t17.stopFarm("Caught " .. v567 .. ", one of your picked Eleons. Stopping the farm.")
					end

					local v573 = v34(spilled.t3.stopAtCatches, 0)

					if v573 > 0 and v573 <= spilled.t2.caught then
						t17.stopFarm("Caught " .. spilled.t2.caught .. " Eleons, stopping the farm.")
					end

					table.insert(spilled.t2.recent, 1, (v568 and "Shiny " or "") .. v567 .. " (" .. v569 .. ")")

					while #spilled.t2.recent > 8 do
						table.remove(spilled.t2.recent)
					end
				end

				v28("Caught", "Caught " .. (v568 and "a shiny " or "") .. v567 .. "!", "Success")
				t6.add("Caught " .. (v568 and "a shiny " or "") .. v567, "catch" .. spilled.t2.caught)

				local hookCatchMin = spilled.t3.hookCatchMin
				local v575 = not hookCatchMin or t28.rank(v569) >= t28.rank(hookCatchMin)

				if spilled.v17("hookCatch") and v575 or v568 and spilled.v17("hookShiny") then
					task.spawn(t11.send, v568 and "Caught A Shiny Eleon" or "Caught An Eleon", "**Eleon:** " .. (v568 and "Shiny " or "") .. v567 .. "\n**Rarity:** " .. v569 .. (Record.Level and "\n**Level:** " .. tostring(Record.Level) or "") .. "\n**Route:** " .. t25.mapLabel() .. "\n**Caught This Session:** " .. spilled.t2.caught, v568 and 16766282 or 9133302, v568)
				end
			end
		end
	end
end

do
	t42.attach = function(p120)
		if type(p120) == "table" then
			if not t42.attached[p120] then
				t42.attached[p120] = true
				spilled.t2.lastBattleAt = os.clock()
				t42.progressAt = os.clock()

				if p120.Seat ~= nil then
					spilled.t2.battles += 1
				end

				pcall(function()
					table.insert(t4, p120.Ended:Connect(function(p121, p122)
						pcall(t42.ended, p120, p121, p122)
					end))
				end)

				return
			end
		end
	end
end

t42.fakeResults = function(p123, p124)
	task.delay(0.25, function()
		pcall(p124)
	end)

	return {
		Close = function()
		end
	}
end
t42.hooks = function()
	local v576 = t24.mod(t23.BOH)

	if v576 then
		local v577 = v263("skipVictory")

		if t42.victoryOn ~= v577 then
			t42.victoryOn = v577
			pcall(v576._setResultsPresenterForTests, v577 and t42.fakeResults or nil)
		end

		local v578 = v263("skipFade")

		if t42.fadeOn ~= v578 then
			t42.fadeOn = v578
			pcall(v576._setScreenCoverForTests, v578 and function()
			end or nil)
		end
	end

	if not t42.joinHooked then
		local v579 = t24.mod(t23.CBS)

		if v579 then
			t42.joinHooked = pcall(function()
				table.insert(t4, v579.Joined:Connect(function(p125)
					pcall(t42.attach, p125)
				end))
			end)
		end
	end
end
t42.unhook = function()
	local v580 = t24.mod(t23.BOH, 0)

	if v580 then
		pcall(v580._setResultsPresenterForTests, nil)
		pcall(v580._setScreenCoverForTests, nil)
	end

	t42.victoryOn = nil
	t42.fadeOn = nil
end
t42.step = function()
	t42.hooks()

	local v581 = t42.session()

	if not v581 then
		t42.note = t42.busy() and "Leaving the battle" or "Waiting for a battle"

		return
	end

	t42.attach(v581)

	if v581.Seat == nil then
		t42.note = "Watching someone else's battle"

		return
	end

	if v263("speedOn") then
		local v582 = v34(spilled.t3.battleSpeed, 3)

		if t42.speedFor[v581] ~= v582 then
			t42.speedFor[v581] = v582
			pcall(v581.SetSpeed, v581, v582)
		end
	elseif t42.speedFor[v581] then
		t42.speedFor[v581] = nil
		pcall(v581.SetSpeed, v581, 1)
	end

	if not v263("autoBattle") then
		t42.note = "In a battle (Auto Battle is off)"

		return
	end

	local v583 = t42.choices(v581)

	if not v583 then
		if v263("skipAnim") and os.clock() - t42.followAt > 0.4 then
			t42.followAt = os.clock()
			pcall(v581.Follow, v581)
		end

		t42.watch(v581)
		t42.note = "Waiting for my turn"

		return
	end

	t42.progressAt = os.clock()

	local v584 = tostring(v581.BattleId) .. ":" .. tostring(v583.Window)

	if t42.windows[v584] then
		return
	end

	if v583.Stop == "selection" then
		local v585 = t42.view(v581)
		local v586 = v585 and t42.context(v581, v585)

		if v586 and v586.foe and not v586.trainer then
			local v587 = t42.isShiny(v586.foe)

			if v587 and spilled.v17("manualShiny") then
				t42.note = "A shiny is here, waiting for you to catch it"

				return
			end

			local v588 = false
			local pairs_ = pairs
			local FieldSlots = v583.FieldSlots or {}

			for _, FieldSlot in pairs_(FieldSlots) do
				if type(FieldSlot.CaptureItems) == "table" and #FieldSlot.CaptureItems > 0 then
					v588 = true
				end
			end

			if v587 and v586.mode == "catch" and not v588 then
				t42.note = "A shiny is here but I have no plates for it. Waiting for you"

				if not t42.noPlateWarned[tostring(v581.BattleId)] then
					t42.noPlateWarned[tostring(v581.BattleId)] = true
					v28("Shiny", "Shiny found but you have no plates that work on it. Auto Battle is waiting for you.", "Warning")

					if spilled.v17("hookShinySeen") then
						task.spawn(t11.send, "Shiny Needs You", "A shiny " .. t28.name(v586.foe.Species) .. " is in battle but there are no plates for it.", 15026253, true)
					elseif spilled.v17("hookShiny") then
						task.spawn(t11.send, "Shiny Needs You", "A shiny " .. t28.name(v586.foe.Species) .. " is in battle but there are no plates for it.", 15026253, true)

						return
					end
				end

				return
			end

			if (v585.Seats[v586.foe.Seat] or {}).StorageFull == true then
				if os.clock() - (t42.fullWarned or 0) > 600 then
					t42.fullWarned = os.clock()
					v28("Storage Full", "Your Eleon storage is full, so nothing can be caught. Turn on Auto Release Extra Eleons or free up space.", "Warning")
				end
			end
		end
	end

	local v593 = t42.refused[v584]
	local decide = t42.decide
	local v595 = v581
	local v596 = v583
	local v597 = v593 ~= nil

	if v597 then
		v597 = (v593.count or 0) >= 2
	end

	local v598, v599, v600 = decide(v595, v596, v597)

	if v598 then
		t42.submit(v581, v598, v599, v600)
	end
end
t42.watch = function(p126)
	local v601 = os.clock() - (t42.progressAt or os.clock())

	if v601 < 40 then
		return
	end

	local v602 = t42.view(p126)

	if type(v602) == "table" and v602.Phase == "ended" then
		if v601 > 65 then
			t42.progressAt = os.clock()
			t42.note = "Leaving a finished battle that got stuck"
			pcall(p126.Leave, p126)
		end

		return
	end

	if v601 > 40 then
		if os.clock() - t42.followAt > 10 then
			t42.followAt = os.clock()
			t42.note = "Battle looked stuck, catching up"
			pcall(p126.Follow, p126)
		end
	end
end
t42.cleanup = function()
	local now = os.clock()

	for k, window in pairs(t42.windows) do
		if now - window > 300 then
			t42.windows[k] = nil
			t42.refused[k] = nil
		end
	end
end

do
	t42.text = function()
		return t42.note
	end
end

local t50

do
	t50 = {
		note = "Idle",
		padAt = 0,
		items = function()
			local v607 = t24.mod(t23.UITEM)
			local t51 = {}
			local t52 = {}

			if not v607 then
				return t51, t52
			end

			for k, v in pairs(t25.bag()) do
				if type(k) == "string" then
					if (tonumber(v) or 0) > 0 then
						local ok, result = pcall(v607.isRevival, k)

						if ok and result then
							table.insert(t52, k)
						elseif t42.healValue(k, 100) > 0 then
							local ok2, result2 = pcall(v607.usableInWorld, k)

							if not ok2 or result2 ~= false then
								table.insert(t51, k)
							end
						end
					end
				end
			end

			return t51, t52
		end
	}
end

do
	t50.use = function(p127, p128)
		local bagUseItem, v617 = t24.req("BAG_USE_ITEM", 8, p127, p128, false)

		if bagUseItem == true then
			spilled.t2.heals += 1

			return true
		end

		t50.note = "Couldn't use " .. tostring(p127) .. (v617 and ": " .. tostring(v617) or "")

		return false
	end
end

t50.step = function()
	if not t42.busy() then
		if v263("autoHealParty") or v263("autoRevive") then
			local v618 = t32.slots()

			if #v618 == 0 then
				return false
			end

			local v619
			local v620

			for _, v in ipairs(v618) do
				if not v.id or v31("heal:" .. tostring(v.id), 0) then
					continue
				end

				if v.fainted and v263("autoRevive") then
					if not v619 then
						v619, v620 = t50.items()
					end

					if not (#v620 > 0) then
						continue
					end

					v31("heal:" .. tostring(v.id), 3)
					t50.note = "Reviving " .. v.name
					t50.use(v620[1], v.id)

					return true
				end

				if v.fainted or not (v.pct < v34(spilled.t3.healAt, 50)) or not v263("autoHealParty") then
					continue
				end

				if not v619 then
					v619, v620 = t50.items()
				end

				if not (#v619 > 0) then
					continue
				end

				local v623 = v.max - v.hp

				table.sort(v619, function(p129, p130)
					local v624 = t42.healValue(p129, v.max)
					local v625 = t42.healValue(p130, v.max)
					local v626 = v624 >= v623

					if v626 ~= (v625 >= v623) then
						return v626
					end

					if v626 then
						return v624 < v625
					end

					return v624 > v625
				end)
				v31("heal:" .. tostring(v.id), 3)
				t50.note = "Healing " .. v.name .. " with " .. v619[1]
				t50.use(v619[1], v.id)

				return true
			end

			if v263("autoHealParty") then
				local v627 = t24.mod(t23.UITEM)

				for _, v in ipairs(v618) do
					local v630 = t25.key(v.rec, "MajorStatus")

					if not v.id or v.fainted or v630 == nil or v630 == "" or not v627 or v31("cure:" .. tostring(v.id), 0) then
						continue
					end

					local v631 = type(v630) == "string" and v630 or t25.key(v630, "Name")

					for k, v2 in pairs(t25.bag()) do
						if not ((tonumber(v2) or 0) > 0) then
							continue
						end

						local ok, result = pcall(v627.statusEffectCureListOf, k)

						if not ok or type(result) ~= "table" then
							continue
						end

						if v631 ~= nil and not table.find(result, v631) then
							continue
						end

						v33("cure:" .. tostring(v.id), 5)
						t50.note = "Curing " .. v.name .. " with " .. k
						t50.use(k, v.id)

						return true
					end

					v33("cure:" .. tostring(v.id), 60)
				end
			end

			return false
		end
	end

	return false
end
t50.spots = function()
	local t53 = {}
	local v637 = t25.map()

	for _, v in ipairs(spilled.CollectionService:GetTagged("RouteHealerPrompt")) do
		if v:IsA("ProximityPrompt") and v:IsDescendantOf(workspace) and v.Enabled then
			local attribute = v:GetAttribute("RouteHealerRoute")

			if attribute == nil or attribute == v637 then
				local v641 = t36.posOf(v.Parent)

				if v641 then
					table.insert(t53, {
						kind = "prompt",
						prompt = v,
						pos = v641
					})
				end
			end
		end
	end

	for _, v in ipairs(spilled.CollectionService:GetTagged("HealingPad")) do
		if v:IsDescendantOf(workspace) then
			local v644 = t36.posOf(v)

			if v644 then
				table.insert(t53, {
					kind = "pad",
					pos = v644
				})
			end
		end
	end

	return t53
end
t50.nearest = function()
	local v645 = v46()

	if not v645 then
		return nil
	end

	local v646
	local huge = math.huge

	for _, v in ipairs(t50.spots()) do
		local Magnitude = (v.pos - v645.Position).Magnitude

		if Magnitude < huge then
			v646 = v
			huge = Magnitude
		end
	end

	return v646
end

do
	t50.goHealer = function()
		local v651 = t50.nearest()

		if not v651 then
			t50.note = "No healer found on this map"

			return false
		end

		t50.note = "Going to a healer"
		t36.to(v651.pos, 5)
		task.wait(0.3)

		if v651.kind == "prompt" then
			t36.prompt(v651.prompt)
		else
			if v46() then
				t36.place(v651.pos + Vector3.new(0, 3, 0))
			end

			task.wait(1.5)
		end

		v33("healer", 25)

		return true
	end
end

t50.mover = function()
	if t50.step() then
		return true
	end

	if v263("autoHealer") and not v31("healer", 0) then
		local v652 = t32.slots()
		local n18 = 0
		local v654

		for _, v in ipairs(v652) do
			if v.fainted then
				n18 += 1
			else
				v654 = v654 or v
			end
		end

		if #v652 > 0 and (v654 == nil or v654.pct < v34(spilled.t3.healerAt, 45) or n18 > 0 and n18 >= math.ceil(#v652 / 2)) then
			return t50.goHealer()
		end
	end

	return false
end

local t54

t54 = {
	note = "Idle",
	patch = nil,
	lastReq = 0,
	wander = 0,
	species = {},
	fails = 0,
	cache = nil,
	cacheAt = 0,
	tuftAt = 0,
	spotAt = 0,
	patches = function()
		if t54.cache and os.clock() - t54.cacheAt < 3 then
			return t54.cache
		end

		local cache = {}

		for _, v in ipairs(spilled.CollectionService:GetTagged("WildEncounter")) do
			local attribute = v:GetAttribute("OpeningWildPatch")

			if v:IsA("Model") and v:IsDescendantOf(workspace) and attribute ~= 1 and attribute ~= 2 then
				local Hitbox = v:FindFirstChild("Hitbox")

				if Hitbox then
					local t55 = {}

					for _, descendant in ipairs(Hitbox:GetDescendants()) do
						if descendant:IsA("BasePart") then
							table.insert(t55, descendant)
						end
					end

					if #t55 > 0 then
						table.insert(cache, {
							model = v,
							parts = t55,
							id = v:GetAttribute("GrassSpawnId")
						})
					end
				end
			end
		end

		local now = os.clock()

		t54.cache = cache
		t54.cacheAt = now

		return cache
	end,
	speciesOf = function(p131)
		if type(p131) ~= "string" or p131 == "" then
			return {}
		end

		local v667 = t54.species[p131]

		if v667 then
			return v667
		end

		local v668 = t24.mod(t23.GRASS)
		local t56 = {}
		local t57 = {}

		if v668 then
			local ok, result = pcall(v668.findGrassSpawn, p131)

			if ok then
				if type(result) == "table" then
					local ipairs_ = ipairs
					local t58 = {
						result.eleonChances or {},
						result.eleonChancesNight or {}
					}

					for _, v in ipairs_(t58) do
						for _, v2 in ipairs(v) do
							local v679 = t28.name(v2.Name)

							if not t57[v679] then
								t57[v679] = true
								table.insert(t56, v679)
							end
						end
					end
				end
			end

			table.sort(t56)
			t54.species[p131] = t56
		else
			table.sort(t56)
			t54.species[p131] = t56
		end

		return t56
	end
}

do
	t54.center = function(p132)
		local vector3 = Vector3.zero

		for _, part in ipairs(p132.parts) do
			vector3 += part.Position
		end

		return vector3 / #p132.parts
	end
end

t54.pick = function()
	local v683 = v46()
	local v684 = t54.patches()

	if not v683 or #v684 == 0 then
		return nil
	end

	local v685 = spilled.t3.grassMode == "Grass With My Wanted Eleons" and type(spilled.t3.catchSpecies) == "table" and next(spilled.t3.catchSpecies) ~= nil
	local pediaRoute = spilled.t3.grassMode == "Grass With Eleons Missing From My Pedia" or spilled.v17("pediaRoute")
	local v687 = (spilled.t3.fullFarm == true or spilled.t3.grassMode == "Best Grass For Leveling") and t54.bestLevel()

	v687 = v687 or 0

	local v688
	local v689 = -math.huge

	for _, v in ipairs(v684) do
		if (not t54.bad or not t54.bad[v.model] or not (os.clock() - t54.bad[v.model] < 300)) and not t36.isBlocked(t54.center(v), 80) then
			local v692 = -(t54.center(v) - v683.Position).Magnitude

			if v685 or pediaRoute then
				local n19 = 0
				local oddsCache = t54.oddsCache and t54.oddsCache[v.model]

				if oddsCache and oddsCache.list then
					for _, v2 in ipairs(oddsCache.list) do
						if v685 and spilled.t3.catchSpecies[v2.name] or pediaRoute and not t28.captured(v2.name, false) then
							n19 += 1 + (v2.pct or 0) / 10
						end
					end
				else
					for _, v2 in ipairs(t54.speciesOf(v.id)) do
						if v685 and spilled.t3.catchSpecies[v2] or pediaRoute and not t28.captured(v2, false) then
							n19 += 1
						end
					end
				end

				v692 += n19 * 100000
			end

			if v687 > 0 then
				local _, v700 = t54.levels(v)

				if v700 then
					if v700 <= v687 + 2 then
						v692 += v700 * 20
					else
						v692 -= (v700 - v687) * 200
					end
				end
			end

			if v689 < v692 then
				v688 = v
				v689 = v692
			end
		end
	end

	return v688
end
t54.levels = function(p133)
	t54.levelCache = t54.levelCache or {}

	local v701 = t54.levelCache[p133.id or ""]

	if v701 then
		return v701[1], v701[2]
	end

	local v702 = t24.mod(t23.GRASS)

	if v702 then
		if p133.id then
			local ok, result = pcall(v702.findGrassSpawn, p133.id)

			if not ok or type(result) ~= "table" or not tonumber(result.maxLevel) then
				return nil
			end

			t54.levelCache[p133.id] = {
				tonumber(result.minLevel),
				tonumber(result.maxLevel)
			}

			return tonumber(result.minLevel), tonumber(result.maxLevel)
		end
	end

	return nil
end
t54.bestLevel = function()
	local n20 = 0

	for _, v in ipairs(t32.slots()) do
		if not v.fainted then
			if n20 < v.level then
				n20 = v.level
			end
		end
	end

	return n20
end
t54.inside = function(p134, p135)
	for _, part in ipairs(p134.parts) do
		if not part.Parent then
			continue
		end

		local v710 = part.CFrame:PointToObjectSpace(p135)
		local v711 = part.Size / 2

		if math.abs(v710.X) <= v711.X + 1 and math.abs(v710.Z) <= v711.Z + 1 and math.abs(v710.Y) <= v711.Y + 7 then
			return true
		end
	end

	return false
end
t54.spot = function(p136)
	local v712 = p136.parts[math.random(1, #p136.parts)]
	local v713 = v712.Size / 2
	local vector3 = Vector3.new((math.random() * 2 - 1) * v713.X * 0.6, 0, (math.random() * 2 - 1) * v713.Z * 0.6)

	return v712.CFrame:PointToWorldSpace(vector3)
end
t54.savedRoute = function()
	local function v715()
		if type(isfile) == "function" and isfile("NEOX HUB/Eleons_LastRoute.txt") then
			return readfile("NEOX HUB/Eleons_LastRoute.txt")
		end

		return nil
	end

	local ok, result = pcall(v715)
	local v718 = ok and type(result) == "string" and result ~= "" and result or nil

	return v718
end
t54.tufts = function(p137)
	if t54.tuftModel == p137.model and os.clock() - t54.tuftAt < 15 then
		return t54.tuftList
	end

	local tuftList = {}
	local Hitbox = p137.model:FindFirstChild("Hitbox")

	if Hitbox then
		for _, descendant in ipairs(Hitbox:GetDescendants()) do
			if descendant:IsA("MeshPart") and descendant.Transparency ~= 1 and descendant.CanQuery and not descendant.CanCollide then
				table.insert(tuftList, descendant)
			end
		end
	end

	local model = p137.model
	local now = os.clock()

	t54.tuftModel = model
	t54.tuftAt = now
	t54.tuftList = tuftList

	return tuftList
end
t54.shaking = function(p138, p139)
	local ShakingGrass = t24.mod("Client/Systems/Eleons/WildEncounters/ShakingGrass", 0)

	if not ShakingGrass then
		return nil
	end

	local RoamingGrass = t24.mod("Client/Systems/Eleons/WildEncounters/RoamingGrass", 0)
	local now = os.clock()
	local v728
	local v729
	local v730

	for _, v in ipairs(t54.tufts(p138)) do
		if v.Parent then
			local ok, result = pcall(ShakingGrass.findBend, v, now)

			if ok and result ~= nil then
				local Position = v.Position

				if RoamingGrass then
					local ok2, result2 = pcall(RoamingGrass.getTuftPosition, v)

					if ok2 and typeof(result2) == "Vector3" then
						Position = result2
					end
				end

				local Magnitude = (Position - p139).Magnitude

				if not v730 or Magnitude < v730 then
					v728 = v
					v729 = Position
					v730 = Magnitude
				end
			end
		end
	end

	if v728 then
		t54.searchSince = nil
	end

	return v728, v729
end
t54.mover = function()
	if not v263("autoWild") then
		t54.note = "Off"

		return false
	end

	if t32.allFainted() then
		t54.note = "My whole party fainted"

		return false
	end

	if t25.inLobby() and not t19.home then
		t54.travelBad = t54.travelBad or {}

		local t59 = {}
		local t60 = {}

		local function v741(p140)
			if type(p140) == "string" and p140 ~= "" and not t60[p140] and p140 ~= t25.map() then
				t60[p140] = true

				if not t54.travelBad[p140] or not (os.clock() - t54.travelBad[p140] < 600) then
					table.insert(t59, p140)
				end
			end
		end

		v741(t54.lobbyTarget and t54.lobbyTarget() or nil)
		v741(t54.lastGrassMap or t54.savedRoute())
		v741(spilled.t3.farmRoute and (t12.byLabel[spilled.t3.farmRoute] or spilled.t3.farmRoute) or nil)
		v741("G1_1_Forest_1")
		v741("G1_2_Forest")
		v741("G1_3_Cave_Boss")

		local v742 = t59[1]

		if v742 then
			if v31("lobbytravel", 30) then
				t54.note = "Travelling to " .. t25.mapLabel(v742) .. "..."

				return true
			end

			t54.note = "Leaving the Lobby for " .. t25.mapLabel(v742) .. " to farm battles"
			t6.add(t54.note, "lobbytravel" .. v742)

			if spilled.v17("keepFarming") or spilled.t3.fullFarm == true then
				t13.save()
			end

			local v743, v744 = t12.to(v742)

			if v743 ~= true then
				t54.travelBad[v742] = os.clock()
				v33("lobbytravel", 2)

				local v745 = t25.mapLabel(v742)
				local tostring_ = tostring
				local v747 = v744

				t54.note = "Can't go to " .. v745 .. " (" .. tostring_(v747 or "locked") .. "), trying another place"
				t6.add(t54.note, "lobbytravelfail" .. v742)
			end

			return true
		end
	end

	local patch = t54.patch
	local ok = not patch or not patch.model.Parent

	if not ok then
		ok = not patch.model:IsDescendantOf(workspace)
	end

	if ok then
		patch = t54.pick()
		t54.patch = patch
	end

	if patch and t25.map() and not t25.inLobby() and t54.lastGrassMap ~= t25.map() then
		t54.lastGrassMap = t25.map()
		pcall(function()
			if not (type(isfolder) ~= "function" or type(makefolder) ~= "function" or isfolder("NEOX HUB")) then
				makefolder("NEOX HUB")
			end

			writefile("NEOX HUB/Eleons_LastRoute.txt", t54.lastGrassMap)
		end)
	end

	if spilled.v17("pediaRoute") then
		if not (t19.home or v31("pediaplan", 0)) then
			v33("pediaplan", 10)

			if #t18.missingHere() == 0 then
				local v750 = t18.best()

				v33("pediaplan", 20)

				if v750 and v750 ~= t25.map() then
					t54.note = "Travelling to " .. t25.mapLabel(v750) .. " for missing Pedia Eleons"

					if t12.to(v750) ~= true then
						t18.bad[v750] = true
					end

					return true
				end
			end
		end
	end

	if not patch then
		local farmRoute = spilled.t3.farmRoute and (t12.byLabel[spilled.t3.farmRoute] or spilled.t3.farmRoute) or nil

		if not farmRoute and spilled.v17("fullFarm") then
			farmRoute = t54.lastGrassMap or t18.best()
		end

		if not farmRoute or t25.map() == farmRoute or t19.home then
			t54.note = "No grass on this map. Pick a Route To Farm or travel to a route with grass."

			return false
		end

		if v31("farmtravel", 45) then
			t54.note = "Waiting to arrive at " .. t25.mapLabel(farmRoute)

			return false
		end

		t54.note = "Travelling to " .. t25.mapLabel(farmRoute)
		t12.to(farmRoute)

		return true
	end

	local v752 = v46()
	local v753 = v48()

	if not v752 or not v753 then
		return false
	end

	if not t54.inside(patch, v752.Position) and t36.isBlocked(t54.center(patch), 80) then
		t54.patch = nil
		t54.bad = t54.bad or {}
		t54.bad[patch.model] = os.clock()
		t54.note = "That grass is behind a locked area, picking another"

		return true
	end

	if not t54.inside(patch, v752.Position) then
		t54.note = "Going to the grass"
		t36.to(t54.spot(patch), 3)

		return true
	end

	local v754, v755 = t54.shaking(patch, v752.Position)

	if not v754 then
		t54.spotTuft = nil
		t54.note = "Looking for shaking grass"

		if t54.wander < os.clock() or v753.MoveDirection.Magnitude < 0.1 then
			t54.wander = os.clock() + 1.5
			pcall(function()
				v753:MoveTo(t54.spot(patch))
			end)
		end

		if t54.searchSince == nil then
			t54.searchSince = os.clock()
		elseif os.clock() - t54.searchSince > 45 then
			t54.searchSince = nil
			t54.patch = nil
			t6.add("No shaking grass here for a while, trying another patch", "wildswap")
		end

		return true
	end

	t54.note = "Walking into shaking grass"

	if t54.spotTuft ~= v754 then
		local now = os.clock()

		t54.spotTuft = v754
		t54.spotAt = now

		local vector3 = Vector3.new(v752.Position.X - v755.X, 0, v752.Position.Z - v755.Z)
		local Unit = vector3.Magnitude > 0.5 and vector3.Unit or Vector3.new(1, 0, 0)

		if (v752.Position - v755).Magnitude > 8 then
			pcall(function()
				v752.CFrame = CFrame.new(v755 + Unit * 5 + Vector3.new(0, 3, 0))
				v752.AssemblyLinearVelocity = Vector3.zero
			end)
		end
	end

	pcall(function()
		local vector3 = Vector3.new(v755.X - v752.Position.X, 0, v755.Z - v752.Position.Z)

		if vector3.Magnitude < 1.5 then
			v753:MoveTo(v755 + Vector3.new(math.random(-3, 3), 0, math.random(-3, 3)))
		else
			v753:MoveTo(v755 + vector3.Unit * 2)
		end
	end)

	if os.clock() - t54.spotAt > 2.5 and os.clock() - t54.lastReq > 5 and not t42.busy() then
		t54.lastReq = os.clock()

		local registerWildEncounter, encounterRefused = t24.req("REGISTER_WILD_ENCOUNTER", 6)

		if registerWildEncounter == true then
			spilled.t2.encounters += 1
			t6.add("Started a wild battle", "wild")
			t54.fails = 0
			t54.spotTuft = nil
		else
			t54.fails += 1
			t54.spotTuft = nil
			t54.lastReq = os.clock() + (type(encounterRefused) == "string" and encounterRefused:lower():find("cooldown") and 4 or 0)

			if type(encounterRefused) == "string" and encounterRefused ~= "" then
				t6.add("Encounter refused: " .. encounterRefused, "wildref")
			end
		end
	end

	return true
end
t54.text = function()
	local patch = t54.patch

	if not patch or not patch.id then
		return t54.note
	end

	local v763 = t54.speciesOf(patch.id)

	return t54.note .. (#v763 > 0 and "\nThis grass has: " .. table.concat(v763, ", ") or "")
end
t18.table = function()
	if t18.cache then
		if os.clock() - t18.cacheAt < 30 then
			return t18.cache
		end
	end

	local v764 = t24.mod(t23.SHEET)
	local GrassSpawns

	pcall(function()
		GrassSpawns = v764.GrassSpawns
	end)

	local cache = {}

	if type(GrassSpawns) == "table" then
		pcall(function()
			for _, GrassSpawn in pairs(GrassSpawns) do
				if type(GrassSpawn) == "table" then
					local t61 = {}
					local ipairs_ = ipairs
					local t62 = {
						GrassSpawn.EleonChances or {},
						GrassSpawn.EleonChancesNight or {}
					}

					for _, v in ipairs_(t62) do
						for k in pairs(v) do
							if type(k) == "string" then
								t61[t28.name(k)] = true
							end
						end
					end

					local RouteName = type(GrassSpawn.RouteName) == "table" and GrassSpawn.RouteName or { GrassSpawn.RouteName }

					for _, v in ipairs(RouteName) do
						if type(v) == "string" and v ~= "" then
							cache[v] = cache[v] or {}

							for k in pairs(t61) do
								cache[v][k] = true
							end
						end
					end
				end
			end
		end)
	end

	local now = os.clock()

	t18.cache = cache
	t18.cacheAt = now

	return cache
end

do
	local function missingOn(p141)
		local t63 = {}
		local v782 = t18.table()[p141 or ""] or {}

		for k in pairs(v782) do
			if not t28.captured(k, false) then
				table.insert(t63, k)
			end
		end

		table.sort(t63)

		return t63
	end

	t18.missingOn = missingOn
end

t18.missingHere = function()
	local t64 = {}
	local t65 = {}

	for _, v in ipairs(t54.patches()) do
		for _, v2 in ipairs(t54.speciesOf(v.id)) do
			if not (t65[v2] or t28.captured(v2, false)) then
				t65[v2] = true
				table.insert(t64, v2)
			end
		end
	end

	if #t54.patches() == 0 then
		return t18.missingOn(t25.map())
	end

	table.sort(t64)

	return t64
end
t18.best = function()
	local v790
	local n21 = 0
	local v792, v793, v794 = pairs(t18.table())
	local v795 = geniter(v792, v793, v794)

	while true do
		local v796 = table.pack(v795())

		if not v796[1] then
			break
		end

		local v797 = v796[2]

		if not t18.bad[v797] then
			local exitTo

			repeat
				local v799 = #t18.missingOn(v797)

				if n21 < v799 then
					v790 = v797
					n21 = v799
				end

				exitTo = nil

				while true do
					local v800 = table.pack(v795())

					if v800[1] then
						v797 = v800[2]

						if not t18.bad[v797] then
							exitTo = 1

							break
						end
					else
						break
					end
				end
			until exitTo ~= 1

			return v790, n21
		end
	end

	return v790, n21
end

do
	t18.text = function()
		local v801 = t18.missingHere()
		local v802, v803 = t18.best()

		return "Missing Here: " .. (#v801 > 0 and table.concat(v801, ", ") or "None") .. "\nBest Route For My Pedia: " .. (v802 and t25.mapLabel(v802) .. " (" .. v803 .. " missing)" or "None")
	end
end

local t66

do
	t66 = {
		note = "Off",
		list = function(p142)
			local t67 = {}

			for _, v in ipairs(spilled.CollectionService:GetTagged("EleonActorModel")) do
				if v:IsA("Model") and v:IsDescendantOf(workspace) and v:GetAttribute("OwnerUser") == nil then
					local v808 = v:GetAttribute("IsApex") == true

					if p142 or not v808 then
						local v809 = t36.posOf(v)

						if v809 then
							table.insert(t67, {
								model = v,
								pos = v809,
								apex = v808,
								id = v:GetAttribute("EntityId"),
								asleep = v:GetAttribute("IsAsleep") == true
							})
						end
					end
				end
			end

			return t67
		end
	}
end

do
	t66.mover = function()
		if not spilled.v17("autoRoam") then
			t66.note = "Off"

			return false
		end

		if t32.allFainted() then
			return false
		end

		local v810 = v46()

		if not v810 then
			return false
		end

		local v811
		local huge = math.huge

		for _, v in ipairs(t66.list(false)) do
			if not v.asleep then
				if not v31("roam:" .. tostring(v.id or v.model), 0) then
					local Magnitude = (v.pos - v810.Position).Magnitude

					if Magnitude < huge and Magnitude < 600 then
						v811 = v
						huge = Magnitude
					end
				end
			end
		end

		if not v811 then
			t66.note = "No roaming Eleons near me"

			return false
		end

		t66.note = "Walking into a roaming " .. v811.model.Name
		t36.to(v811.pos + Vector3.new(2, 0, 2), 4)
		task.wait(1.2)
		v31("roam:" .. tostring(v811.id or v811.model), 12)

		return true
	end
end

local t68 = {
	note = "Off",
	list = function()
		local t69 = {}

		for _, v in ipairs(t66.list(true)) do
			if v.apex and type(v.id) == "string" then
				table.insert(t69, v)
			end
		end

		return t69
	end
}

t68.mover = function()
	if not spilled.v17("autoApex") then
		t68.note = "Off"

		return false
	end

	if t32.allFainted() then
		return false
	end

	local v820 = v46()

	if not v820 then
		return false
	end

	local v821
	local huge = math.huge

	for _, v in ipairs(t68.list()) do
		if not (v.asleep or v31("apex:" .. v.id, 0)) then
			local Magnitude = (v.pos - v820.Position).Magnitude

			if Magnitude < huge then
				v821 = v
				huge = Magnitude
			end
		end
	end

	if v821 then
		t68.idleSince = nil
		t68.note = "Fighting the Apex " .. v821.model.Name
		t36.to(v821.pos + Vector3.new(6, 0, 6), 8)
		task.wait(0.3)
		v31("apex:" .. v821.id, 20)

		local challengeApex, v827 = t24.req("CHALLENGE_APEX", 10, v821.id)

		if challengeApex == true then
			spilled.t2.apex += 1

			if spilled.v17("hookApex") then
				task.spawn(t11.send, "Apex Fight Started", "**Apex:** " .. v821.model.Name .. "\n**Route:** " .. t25.mapLabel(), 16096779, false)
			end
		else
			t68.note = "Apex refused: " .. tostring(v827 or "unknown")
			v33("apex:" .. v821.id, 120)
		end

		return true
	end

	t68.note = #t68.list() > 0 and "Apex bosses are resting" or "No Apex boss on this map"

	if spilled.v17("apexHop") and not t42.busy() then
		t68.idleSince = t68.idleSince or os.clock()

		if os.clock() - t68.idleSince > 20 and not v31("apexhop", 60) then
			t68.note = "Hopping to a server with an awake Apex"

			if spilled.v17("keepFarming") then
				t13.save()
			end

			if t14.go then
				t14.go(false)
			end
		end
	end

	return false
end
t68.sleepSeen = {}

do
	t68.watch = function()
		if not (spilled.v17("apexAlert") or spilled.v17("hookApexWake")) then
			return
		end

		for _, v in ipairs(t68.list()) do
			if not (t68.sleepSeen[v.model] ~= true or v.asleep) then
				v28("Apex Boss", "The Apex " .. v.model.Name .. " just woke up!", "Success")

				if spilled.v17("hookApexWake") then
					task.spawn(t11.send, "Apex Boss Awake", "**Apex:** " .. v.model.Name .. "\n**Route:** " .. t25.mapLabel(), 16096779, true)
				end
			end

			t68.sleepSeen[v.model] = v.asleep
		end
	end
end

local t70

do
	t70 = {
		note = "Off",
		list = function()
			local t71 = {}

			for _, v in ipairs(spilled.CollectionService:GetTagged("Chest")) do
				if v:IsDescendantOf(workspace) then
					local attribute = v:GetAttribute("ChestId") or v:GetAttribute("ChestID")

					if type(attribute) ~= "string" or attribute == "" then
						attribute = v.Name
					end

					local v835 = t36.posOf(v)

					if v835 then
						table.insert(t71, {
							inst = v,
							id = attribute,
							pos = v835
						})
					end
				end
			end

			return t71
		end,
		ready = function(p143)
			local v836 = t25.get()
			local v837 = v836 and t25.key(v836, "chestProgress")
			local v838 = v837 and t25.key(v837, p143)

			if v838 == nil then
				return true
			end

			local v839 = t24.mod(t23.CHESTP)

			if not v839 then
				return true
			end

			local ok, result = pcall(v839.findState, v838)

			if not ok then
				return true
			end

			if result == nil then
				return false
			end

			local v842 = t24.mod(t23.SHEET)
			local v843 = t24.mod(t23.PSTATS)
			local u844

			pcall(function()
				u844 = v842.Chests[p143]
			end)

			local n22 = 0

			pcall(function()
				n22 = tonumber(t25.attr(v843.MINUTES_PLAYED)) or 0
			end)

			local ok2, result2 = pcall(v839.getRefreshCountdownMinutes, result, u844, n22)

			if not ok2 then
				return true
			end

			local v848 = tonumber(result2) or 1

			return v848 <= 0
		end
	}
end

t70.readyList = function()
	local t72 = {}

	for _, v in ipairs(t70.list()) do
		if t70.ready(v.id) then
			table.insert(t72, v)
		end
	end

	return t72
end
t70.mover = function()
	if not v263("autoChests") then
		t70.note = "Off"

		return false
	end

	local v852 = v46()

	if not v852 then
		return false
	end

	local v853
	local huge = math.huge

	for _, v in ipairs(t70.readyList()) do
		if not v31("chest:" .. v.id, 0) then
			local Magnitude = (v.pos - v852.Position).Magnitude

			if Magnitude < huge then
				v853 = v
				huge = Magnitude
			end
		end
	end

	if not v853 then
		t70.note = "No chests ready on this map"

		return false
	end

	t70.note = "Opening a chest"
	v31("chest:" .. v853.id, 90)
	t36.to(v853.pos, 6)
	task.wait(0.35)

	local chestClaim, v859 = t24.req("CHEST_CLAIM", 8, v853.id)

	if chestClaim == true then
		spilled.t2.chests += 1
		t70.note = "Opened a chest"
	else
		t70.note = "Chest refused: " .. tostring(v859 or "unknown")
		v33("chest:" .. v853.id, 300)
	end

	return true
end

local t73

t73 = {
	note = "Idle",
	MOVERS = {},
	last = "None",
	HOLDS = {
		DIALOG = "talking to someone",
		SCENE = "a cutscene is playing",
		EVOLUTION = "an Eleon is evolving",
		HATCHING = "an egg is hatching",
		VICTORY = "the victory screen is open"
	},
	blocked = function()
		if spilled.LocalPlayer:GetAttribute("ReturnToCheckpoint") == true then
			return "going back to a checkpoint"
		end

		if not v50() then
			return "waiting to respawn"
		end

		local GameplayControls = t24.mod("Client/UI/GameplayControls")

		if GameplayControls then
			local ok, result = pcall(GameplayControls.hasNormalGameplay)

			if ok and result == false then
				for k, hold in pairs(t73.HOLDS) do
					local ok2, result2 = pcall(GameplayControls.isHeldFor, GameplayControls[k])

					if ok2 and result2 then
						return hold
					end
				end

				return "the game is busy"
			end
		end

		return nil
	end,
	step = function()
		if spilled.v17("fullFarm") then
			spilled.t2.farmStart = spilled.t2.farmStart or os.clock()

			local v868 = v34(spilled.t3.stopAfterMins, 0)

			if v868 > 0 and v868 * 60 < os.clock() - spilled.t2.farmStart then
				spilled.t3.fullFarm = false
				spilled.t2.farmStart = nil

				local function v869()
					if t20.fullFarm then
						t20.fullFarm:Set(false)
					end
				end

				pcall(v869)
				v28("Full Auto Farm", "Stopped after " .. v868 .. " minutes.", "Info")

				return
			end
		else
			spilled.t2.farmStart = nil
		end

		if t42.busy() then
			t73.note = "Battling: " .. t42.lastMove

			return
		end

		local paused = t73.blocked()

		if paused then
			t73.note = "Paused: " .. paused

			return
		end

		for _, mover in ipairs(t73.MOVERS) do
			local ok, result = pcall(mover[2])

			if not ok then
				t6.add("Error while " .. mover[1]:lower() .. ": " .. tostring(result):gsub("^.-:%d+: ", ""), "err:" .. mover[1])

				continue
			end

			if not result then
				continue
			end

			if t73.note ~= mover[1] then
				t6.add("Farm: " .. mover[1], "farm")
			end

			t73.note = mover[1]

			return
		end

		t73.note = "Nothing to do right now"
	end
}

local t74

t74 = {
	note = "Idle",
	mailAt = 0,
	quests = function()
		if not v263("autoQuests") then
			return
		end

		local v876 = t25.get()
		local v877 = v876 and t25.key(v876, "attributes")
		local v878 = v877 and t25.key(v877, "quests")

		if not v878 then
			return
		end

		local t75 = {}

		t25.each(v878, function(p144, p145)
			if type(p144) == "string" and (type(p145) == "table" or type(p145) == "userdata") and t25.key(p145, "completed") == true and t25.key(p145, "claimed") ~= true and t25.key(p145, "failed") ~= true then
				table.insert(t75, p144)
			end
		end)

		for _, v in ipairs(t75) do
			if not v31("quest:" .. v, 45) then
				if t24.req("QUEST_CLAIM", 10, v) == true then
					spilled.t2.quests += 1
					t74.note = "Claimed a quest"
				end

				task.wait(0.25)
			end
		end
	end
}

do
	t74.pedia = function()
		if not v263("autoPedia") then
			return
		end

		local v882 = t24.mod(t23.PEDIA)
		local v883 = t25.get()

		if v882 then
			if v883 then
				local v884 = t25.key(v883, "eleonPediaUnlockLevels")
				local v885 = t25.key(v883, "claimedPediaRewards")

				if not v884 or not v885 then
					return
				end

				local ok, result = pcall(v882.getCatalog)

				if not ok then
					return
				end

				local Captured = v882.DiscoveryLevel and v882.DiscoveryLevel.Captured or 2

				for _, v in ipairs({
					false,
					true
				}) do
					local ok2, result2 = pcall(v882.countAtLeast, result, v884, v, Captured)
					local ok3, result3 = pcall(v882.getMilestones, v and "shiny" or "normal")

					if ok2 then
						if ok3 and type(result3) == "table" then
							for _, v2 in ipairs(result3) do
								local ok4, result4 = pcall(v882.canClaim, v2, result2, v885)

								if ok4 and result4 and not v31("pedia:" .. tostring(v2.id), 60) and t24.req("PEDIA_CLAIM_REWARD", 10, v2.id) == true then
									spilled.t2.pedia += 1
									t74.note = "Claimed a Pedia reward"
								end
							end
						end
					end
				end

				return
			end
		end
	end
end

do
	t74.mail = function()
		if not v263("autoMail") then
			return
		end

		local v899 = t25.get()

		if not v899 then
			return
		end

		local u900 = false

		t25.each(t25.key(v899, "itemMail"), function(p146, p147)
			if (tonumber(p147) or 0) > 0 then
				u900 = true
			end
		end)

		if u900 and not v31("mail", 30) then
			t24.req("ITEM_MAIL_COLLECT_ALL", 10)
		end
	end
end

do
	t74.gifts = function()
		if not v263("autoGifts") then
			return
		end

		local v901 = t25.get()

		if not v901 then
			return
		end

		t25.each(t25.key(v901, "receivedGifts"), function(p148, p149)
			local v902 = (type(p149) == "table" or type(p149) == "userdata") and t25.key(p149, "Key") or nil
			local v903 = type(v902) == "string" and v902
			local gift = v903 or p148

			if not (type(gift) ~= "string" or v31("gift:" .. gift, 120)) then
				task.spawn(t24.req, "GIFT_CLAIM", 10, gift)
			end
		end)
	end
end

t74.capsules = function()
	if not spilled.v17("autoCapsules") or v31("caps", 0) then
		return
	end

	local capsulesRoll, v906 = t24.req("CAPSULES_ROLL", 10, 1, "Capsule")

	if capsulesRoll == true then
		spilled.t2.capsules += 1
		t74.capsNote = "Opened a capsule"
		v33("caps", 2)
	else
		t74.capsNote = "No capsules to open" .. (type(v906) == "string" and v906 ~= "" and " (" .. v906 .. ")" or "")
		v33("caps", 60)
	end
end
t74.step = function()
	pcall(t74.quests)
	pcall(t74.pedia)
	pcall(t74.mail)
	pcall(t74.gifts)
	pcall(t74.capsules)

	if t74.astral then
		pcall(t74.astral)
	end
end
t19.slots = function()
	local v907 = t25.get()
	local v908 = v907 and t25.key(v907, "hatchSlots")
	local v909 = t24.mod(t23.INCR)
	local v910 = t24.mod(t23.PSTATS)
	local n23 = 0

	local function v912()
		n23 = tonumber(t25.attr(v910.ADDITIONAL_INCUBATOR_SLOTS)) or 0
	end

	pcall(v912)

	local n24 = 1

	if v909 then
		local ok, result = pcall(v909.slotCount, n23)

		n24 = ok and tonumber(result) or 1
	end

	local t76 = {}

	for i = 1, n24 do
		t76[i] = v908 and (t25.key(v908, tostring(i)) or t25.key(v908, i)) or nil
	end

	return t76, n24
end
t19.readyAt = function(p150)
	return tonumber(p150 and t25.key(p150, "readyAt")) or 0
end
t19.eggs = function()
	local v918 = t24.mod(t23.INCE)
	local v919 = t24.mod(t23.UITEM)
	local t77 = {}

	if not v918 then
		return t77
	end

	for k, v in pairs(t25.bag()) do
		if type(k) == "string" then
			if (tonumber(v) or 0) > 0 then
				local ok, result = pcall(v918.isEgg, k)

				if ok and result then
					local n25 = 0

					if v919 then
						local ok2, result2 = pcall(v919.rarityOf, k)
						local v928 = ok2 and tonumber(tostring(result2):match("(%d+)"))

						n25 = v928 or 0
					end

					table.insert(t77, {
						kind = k,
						count = v,
						rank = n25
					})
				end
			end
		end
	end

	table.sort(t77, function(p151, p152)
		if p151.rank == p152.rank then
			return p151.kind < p152.kind
		end

		return p151.rank > p152.rank
	end)

	return t77
end
t19.eggNames = function()
	local t78 = { "Any Egg (Rarest First)" }

	for _, v in ipairs(t19.eggs()) do
		table.insert(t78, v.kind)
	end

	return t78
end
t19.choose = function(p153)
	local v932 = p153 or {}
	local v933 = t19.eggs()
	local eggPick = spilled.t3.eggPick
	local v935 = type(eggPick) == "string"
	local v936 = not (v935 and eggPick ~= "" and eggPick ~= "Any Egg (Rarest First)")

	for _, v in ipairs(v933) do
		if v936 or v.kind == eggPick then
			if (tonumber(v.count) or 0) - (v932[v.kind] or 0) > 0 then
				return v.kind
			end
		end
	end

	return nil
end
t19.charm = function(p154)
	local v939 = p154 or {}

	if not spilled.v17("eggCharm") then
		return ""
	end

	local v940 = t24.mod(t23.INCR)

	if not v940 then
		return ""
	end

	local v941 = t25.bag()
	local s2 = ""
	local n26 = 0
	local ok, result = pcall(v940.charms)
	local v946 = ok and result or {}

	for _, v in ipairs(v946) do
		if v.group == "Shiny" then
			if (v941[v.item] or 0) - (v939[v.item] or 0) > 0 then
				if n26 < (v.shinyMultiplier or 0) then
					s2 = v.item
					n26 = v.shinyMultiplier
				end
			end
		end
	end

	return s2
end
t19.work = function()
	local v949, v950 = t19.slots()
	local v951 = v52()
	local t79 = {}
	local t80 = {}

	for i = 1, v950 do
		local v955 = v949[i]

		if v955 == nil then
			table.insert(t80, i)
		elseif t25.key(v955, "unavailable") ~= true and t19.readyAt(v955) > 0 and t19.readyAt(v955) <= v951 then
			table.insert(t79, i)
		end
	end

	return t79, t80, v950, v949
end
t19.step = function()
	if not v263("autoIncubator") then
		t19.note = "Off"

		return
	end

	local v956, v957 = t19.work()

	if not t25.inLobby() then
		t19.note = (#v956 > 0 and #v956 .. " egg(s) ready. " or "") .. "The incubator only works in the Lobby"

		return
	end

	if #v956 > 0 and not v31("inc:collect", 4) then
		local incubatorCollect, v959 = t24.req("INCUBATOR_COLLECT", 12, v956)

		if incubatorCollect == true then
			spilled.t2.hatched += #v956
			t19.note = "Hatched " .. #v956 .. " egg(s)"
			v28("Incubator", "Hatched " .. #v956 .. " egg(s).", "Success")
		else
			t19.note = "Hatch refused: " .. tostring(v959 or "unknown")
		end

		return
	end

	local t81 = {}

	for _, v in ipairs(v957) do
		local v963 = t19.choose(t81)

		if not v963 then
			if next(t81) == nil then
				t19.note = "No eggs in my bag"
			end

			return
		end

		if not v31("inc:start:" .. v, 6) then
			local v964 = t19.charm(t81)
			local incubatorStart, v966 = t24.req("INCUBATOR_START", 12, v, v963, v964, "")

			t81[v963] = (t81[v963] or 0) + 1

			if v964 ~= "" then
				t81[v964] = (t81[v964] or 0) + 1
			end

			if incubatorStart == true then
				spilled.t2.eggsStarted += 1
				t19.note = "Started " .. v963 .. " in slot " .. v
			else
				t19.note = "Couldn't start an egg: " .. tostring(v966 or "unknown")
			end

			task.wait(0.3)
		end
	end

	if #v957 == 0 and #v956 == 0 then
		t19.note = "All incubator slots are busy"
	end
end
t19.wantsLobby = function()
	local v967, v968 = t19.work()

	return #v967 > 0 or #v968 > 0 and t19.choose() ~= nil
end

do
	local function mover()
		if v263("autoIncubator") then
			if spilled.v17("lobbyForEggs") then
				if not t25.inLobby() then
					t19.lobbyAt = 0

					if t19.wantsLobby() and not v31("eggtrip", 300) then
						t19.home = t25.map()
						t19.note = "Going to the Lobby for my eggs"
						t12.to(t25.lobbyName())

						return true
					end

					return false
				end

				if t19.lobbyAt == 0 then
					t19.lobbyAt = os.clock()
				end

				if not t19.home or not (os.clock() - t19.lobbyAt > 8) or t19.wantsLobby() or v31("eggback", 20) then
					return t19.home ~= nil
				end

				local home = t19.home

				t19.home = nil
				t19.note = "Going back to " .. t25.mapLabel(home)
				t12.to(home)

				return true
			end
		end

		return false
	end

	t19.mover = mover
end

t19.text = function()
	local v971, v972, v973, v974 = t19.work()
	local v975 = v52()
	local huge = math.huge

	for i = 1, v973 do
		local v978 = v974[i]

		if v978 and v975 < t19.readyAt(v978) then
			huge = math.min(huge, t19.readyAt(v978) - v975)
		end
	end

	local eggsInBag = 0

	for _, v in ipairs(t19.eggs()) do
		eggsInBag += tonumber(v.count) or 0
	end

	local v983 = "Status: " .. t19.note
	local v984 = "Slots: " .. v973 .. " (" .. #v971 .. " ready, " .. #v972 .. " empty)"
	local nextEggReadyIn = huge < math.huge and v36(huge)

	nextEggReadyIn = nextEggReadyIn or "None"

	local v986 = "Hatched This Session: " .. spilled.t2.hatched
	local t82 = {
		v983,
		v984,
		"Next Egg Ready In: " .. nextEggReadyIn,
		"Eggs In Bag: " .. eggsInBag,
		v986
	}

	return table.concat(t82, "\n")
end

local t83 = {
	note = "Off",
	event = function()
		local v988 = t24.mod(t23.EVEGG)

		if not v988 then
			return nil
		end

		local ok, result = pcall(v988.findActiveEvent, v52())

		return ok and result or nil
	end
}

do
	t83.step = function()
		if not spilled.v17("autoEventEgg") then
			t83.note = "Off"

			return
		end

		local v991 = t83.event()

		if not v991 then
			t83.note = "No egg event right now"

			return
		end

		local v992 = tonumber(t25.bag()[v991.tokenItem]) or 0
		local v993 = tonumber(v991.tokenCost) or 0

		if not (v993 <= 0) then
			if not (v992 - v993 < v34(spilled.t3.keepTokens, 0)) then
				if v31("evegg", 3) then
					return
				end

				local eventEggBuy, v995 = t24.req("EVENT_EGG_BUY", 10, v991.id, 1)

				if eventEggBuy == true then
					spilled.t2.eventEggs += 1
					t83.note = "Bought a " .. tostring(v991.name) .. " Egg"
				else
					t83.note = "Couldn't buy: " .. tostring(v995 or "unknown")
					v33("evegg", 30)
				end

				return
			end
		end

		t83.note = "Waiting for " .. tostring(v991.tokenDisplayName or v991.tokenItem) .. " (" .. v992 .. " / " .. v993 .. ")"
	end
end

t83.text = function()
	local v996 = t83.event()

	if not v996 then
		return "No egg event right now"
	end

	local v997 = t24.mod(t23.EVEGG)
	local u998

	pcall(function()
		u998 = v997.remainingSeconds(v996, v52())
	end)

	local v999 = tonumber(t25.bag()[v996.tokenItem]) or 0
	local t84 = {
		"Event: " .. tostring(v996.name),
		"Ends In: " .. (u998 and v36(u998) or "Unknown"),
		tostring(v996.tokenDisplayName or v996.tokenItem) .. ": " .. v999 .. " (Egg costs " .. tostring(v996.tokenCost) .. ")",
		"Status: " .. t83.note,
		"Bought This Session: " .. spilled.t2.eventEggs
	}

	return table.concat(t84, "\n")
end

local t85

t85 = {
	snap = nil,
	at = 0,
	note = "Off",
	hooked = false,
	ROOM_ORDERS = {
		["Loot Rooms First"] = {
			Loot = 5,
			Merchant = 4,
			Enemy = 3,
			Challenge = 2,
			Boss = 1
		},
		["Fights First (More XP)"] = {
			Challenge = 5,
			Enemy = 4,
			Loot = 3,
			Merchant = 2,
			Boss = 1
		},
		["Safest (Avoid Elite Fights)"] = {
			Loot = 5,
			Merchant = 4,
			Enemy = 3,
			Boss = 2,
			Challenge = 1
		}
	},
	ROOM_NAMES = {
		"Loot Rooms First",
		"Fights First (More XP)",
		"Safest (Avoid Elite Fights)"
	},
	hook = function()
		if t85.hooked then
			return
		end

		local astralWorldRunState = t24.listen("ASTRAL_WORLD_RUN_STATE", function(p155)
			if type(p155) == "table" then
				local now = os.clock()

				t85.snap = p155
				t85.at = now
			end
		end)
		local astralWorldRunStarted = t24.listen("ASTRAL_WORLD_RUN_STARTED", function(p156)
			if type(p156) == "table" then
				local now = os.clock()

				t85.snap = p156
				t85.at = now
			end
		end)

		t85.hooked = astralWorldRunState or astralWorldRunStarted
	end,
	state = function()
		return spilled.LocalPlayer:GetAttribute("AstralWorldState")
	end,
	step = function()
		if not (spilled.v17("autoAstral") or spilled.v17("astralStart")) then
			t85.note = "Off"

			return
		end

		t85.hook()

		local v1011 = t85.state()

		if v1011 == "Lobby" then
			if spilled.v17("astralStart") then
				t85.note = "Starting a run"

				if not v31("astral:ready", 6) then
					t24.req("ASTRAL_WORLD_SET_READY", 8, true)
					t24.req("ASTRAL_WORLD_START_RUN", 10)
				end

				return
			end
		end

		if v1011 ~= "Run" or not spilled.v17("autoAstral") then
			local v1012 = v1011 == "Hub" and "In the Astral hub, step into a portal"

			t85.note = v1012 or v1011 and "In the Astral " .. tostring(v1011) or "Not in the Astral World"

			return
		end

		local snap = t85.snap

		if type(snap) ~= "table" then
			t85.note = "Waiting for the run"

			return
		end

		local phase = snap.phase
		local v1015 = "astral:" .. tostring(phase) .. ":" .. tostring(snap.floorNumber) .. ":" .. tostring(snap.rowNumber)

		if phase == "MapVote" then
			local lootRoomsFirst = t85.ROOM_ORDERS[spilled.t3.astralRooms or ""] or t85.ROOM_ORDERS["Loot Rooms First"]
			local v1017
			local n27 = -1
			local pairs_ = pairs
			local mapNodes = snap.mapNodes or {}

			for _, mapNode in pairs_(mapNodes) do
				if type(mapNode) == "table" and mapNode.reachable then
					local v1023 = lootRoomsFirst[mapNode.kind] or 0

					if n27 < v1023 then
						v1017 = mapNode
						n27 = v1023
					end
				end
			end

			if v1017 and not v31(v1015, 4) then
				t85.note = "Voting for a " .. tostring(v1017.kind) .. " room"
				t24.req("ASTRAL_WORLD_MAP_VOTE", 8, v1017.id)
			end
		elseif phase ~= "FightReady" then
			if phase ~= "Loot" and phase ~= "Rewards" and phase ~= "Merchant" then
				if phase ~= "FloorDecision" then
					if phase == "Battle" then
						t85.note = "Fighting"
					else
						t85.note = tostring(phase or "Waiting")
					end
				elseif not v31(v1015, 4) then
					local v1024 = v34(spilled.t3.astralFloors, 0)
					local v1025 = tonumber(snap.floorNumber) or 1
					local v1026 = (snap.mayContinue == false or v1024 > 0 and v1025 >= v1024) and "Extract" or "Continue"

					t85.note = v1026 == "Extract" and "Leaving with my loot" or "Going to the next floor"

					if t24.req("ASTRAL_WORLD_FLOOR_CHOICE", 8, v1026) == true then
						spilled.t2.astralFloors += 1
					end
				end
			elseif not v31(v1015, 4) then
				t85.note = "Finishing the " .. tostring(phase) .. " room"

				if t24.req("ASTRAL_WORLD_ROOM_DONE", 8) == true then
					spilled.t2.astralRooms += 1
				end
			end
		elseif not v31(v1015, 4) then
			if type(snap.room) == "table" and snap.room.kind == "Loot" then
				t85.note = "Collecting loot"
				t24.req("ASTRAL_WORLD_ROOM_DONE", 8)
			else
				t85.note = "Ready for the fight"
				t24.req("ASTRAL_WORLD_FIGHT_READY", 8, true)
			end
		end
	end,
	text = function()
		local snap = t85.snap
		local t86 = { "Status: " .. t85.note }

		if type(snap) == "table" and t85.state() == "Run" then
			table.insert(t86, "Floor: " .. tostring(snap.floorNumber or "?") .. "  Row: " .. tostring(snap.rowNumber or "?"))
			table.insert(t86, "Gold: " .. tostring(snap.gold or 0) .. "  Keys: " .. tostring(snap.goldenKeyCount or 0))
		end

		table.insert(t86, "Rooms Done: " .. spilled.t2.astralRooms .. "  Floors: " .. spilled.t2.astralFloors)

		return table.concat(t86, "\n")
	end
}
t12.routes = function()
	local v1029 = t24.mod(t23.GD)
	local t87 = {}

	table.clear(t12.byLabel)

	if not v1029 then
		return t87
	end

	local ok, result = pcall(v1029.getRouteNames)
	local v1033 = ok and type(result) == "table" and result or {}

	for _, v in ipairs(v1033) do
		local v1036 = t25.mapLabel(v)

		if t12.byLabel[v1036] then
			v1036 ..= " (" .. v .. ")"
		end

		t12.byLabel[v1036] = v
		table.insert(t87, v1036)
	end

	table.sort(t87)

	return t87
end

do
	t12.go = function(p157)
		local v1037 = t12.byLabel[p157 or ""] or p157

		if type(v1037) ~= "string" or v1037 == "" then
			v28("Travel", "Pick a place first.", "Warning")

			return
		end

		if t42.busy() then
			v28("Travel", "Finish your battle first.", "Warning")

			return
		end

		local v1038, v1039 = t12.to(v1037)

		if v1038 == true then
			v28("Travel", "Travelling to " .. t25.mapLabel(v1037) .. ".", "Success")
		else
			v28("Travel", "Can't go there: " .. tostring(v1039 or "locked"), "Warning")
		end
	end
end

t12.to = function(p158)
	if spilled.v17("keepFarming") then
		t13.save()
	end

	local travelToMap, v1041 = t24.req("TRAVEL_TO_MAP", 25, p158, true)

	if travelToMap == true then
		return travelToMap, v1041
	end

	local travelToMap2, v1043 = t24.req("TRAVEL_TO_MAP", 25, p158)

	if travelToMap2 == true then
		return travelToMap2, v1043
	end

	return travelToMap2, v1043 or v1041
end
t13.save = function()
	local t88 = {}

	for k, v in pairs(t20.els) do
		if type(v) == "table" and v.Value == true then
			table.insert(t88, k)
		end
	end

	local json = spilled.HttpService:JSONEncode({
		at = os.time(),
		toggles = t88,
		eggHome = t19.home,
		grassMap = t54.lastGrassMap,
		farmRoute = spilled.t3.farmRoute,
		grassMode = spilled.t3.grassMode
	})

	pcall(function()
		if type(isfolder) == "function" then
			if not (type(makefolder) ~= "function" or isfolder("NEOX HUB")) then
				makefolder("NEOX HUB")
			end
		end

		writefile(t13.file, json)
	end)
end

do
	t13.apply = function()
		local ok, result = pcall(function()
			if type(isfile) == "function" then
				if isfile(t13.file) then
					return readfile(t13.file)
				end
			end

			return nil
		end)
		local v1050 = ok and v56(result) or nil

		if v1050 then
			if not (os.time() - (tonumber(v1050.at) or 0) > 900) then
				pcall(function()
					writefile(t13.file, spilled.HttpService:JSONEncode({
						at = 0
					}))
				end)
				spilled.t3.farmRoute = v1050.farmRoute or spilled.t3.farmRoute
				spilled.t3.grassMode = v1050.grassMode or spilled.t3.grassMode
				t19.home = v1050.eggHome
				t54.lastGrassMap = v1050.grassMap or t54.lastGrassMap

				local ipairs_ = ipairs
				local toggles = type(v1050.toggles) == "table" and v1050.toggles or {}

				for _, toggle in ipairs_(toggles) do
					local v1055 = t20.els[toggle]

					if type(v1055) == "table" and v1055.Value ~= true and type(v1055.Set) == "function" then
						pcall(v1055.Set, v1055, true)
					end
				end

				v28("NEOX HUB", "Picked up where you left off.", "Success")

				return true
			end
		end

		return false
	end
end

local t89

t89 = {
	note = "Off",
	offers = nil,
	loadOffers = function()
		if t89.offers then
			return t89.offers
		end

		local v1057 = t24.mod(t23.SHEET)
		local Offers

		pcall(function()
			Offers = v1057.Offers
		end)

		if type(Offers) ~= "table" then
			return {}
		end

		local offers = {}

		pcall(function()
			for k, Offer in pairs(Offers) do
				if type(Offer) == "table" and (Offer.VendorID == "Regular" or Offer.VendorID == "RegularShop") and Offer.Enabled ~= false and not Offer.RobuxProduct then
					local match, v1063 = tostring(Offer.PriceItemIDs or ""):match("^%s*([^%*]+)%*%s*(%d+)")

					if match and v1063 then
						table.insert(offers, {
							id = Offer.OfferID or k,
							award = Offer.Award,
							currency = match:gsub("%s+$", ""),
							cost = tonumber(v1063),
							stock = tonumber(Offer.StockAmount)
						})
					end
				end
			end
		end)
		t89.offers = offers

		return offers
	end,
	find = function(p159)
		for _, v in ipairs(t89.loadOffers()) do
			if v.award == p159 then
				return v
			end
		end

		return nil
	end
}

do
	t89.money = function(p160)
		local v1066 = t25.currencies()[p160]

		if v1066 then
			return v1066
		end

		local v1067 = t25.get()
		local v1068 = v1067 and t25.key(v1067, "inventoryCommodities")
		local v1069 = v1068 and tonumber(t25.key(v1068, p160))

		if v1069 then
			return v1069
		end

		return tonumber(t25.bag()[p160]) or 0
	end
end

t89.vendor = function()
	local v1070 = v46()
	local t90
	local huge = math.huge

	for _, v in ipairs(spilled.CollectionService:GetTagged("ShopVendorPrompt")) do
		if v:IsDescendantOf(workspace) and v:GetAttribute("Enabled") ~= false then
			local attribute = v:GetAttribute("VendorId") or "RegularShop"

			if attribute == "RegularShop" or attribute == "Regular" then
				local v1076 = t36.posOf(v)

				if v1076 then
					local Magnitude = v1070 and (v1076 - v1070.Position).Magnitude or 0

					if Magnitude < huge then
						t90 = {
							id = attribute,
							pos = v1076
						}
						huge = Magnitude
					end
				end
			end
		end
	end

	return t90
end
t89.counts = function()
	local v1078 = t24.mod(t23.UITEM)
	local n28 = 0
	local n29 = 0

	for k, v in pairs(t25.bag()) do
		local v1083 = tonumber(v) or 0

		if type(k) == "string" and v1083 > 0 and v1078 then
			local ok, result = pcall(v1078.isCaptureItem, k)

			if ok and result then
				n28 += v1083
			else
				local ok2, result2 = pcall(v1078.isRevival, k)

				if (not ok2 or not result2) and t42.healValue(k, 100) > 0 then
					n29 += v1083
				end
			end
		end
	end

	return n28, n29
end
t89.needs = function()
	local t91 = {}
	local v1089, v1090 = t89.counts()

	if v263("autoBuyPlates") and v1089 < v34(spilled.t3.minPlates, 10) then
		local Hexaplate = t89.find("Hexaplate")

		if Hexaplate then
			table.insert(t91, {
				offer = Hexaplate,
				qty = v34(spilled.t3.minPlates, 10) - v1089
			})
		end
	end

	if v263("autoBuyPotions") and v1090 < v34(spilled.t3.minPotions, 5) then
		local v1092 = t89.find("Heal Potion")

		if v1092 then
			table.insert(t91, {
				offer = v1092,
				qty = v34(spilled.t3.minPotions, 5) - v1090
			})
		end
	end

	return t91
end
t89.buy = function(p161, p162, p163)
	local exchange, v1094 = t24.req("EXCHANGE", 10, "AcceptOffer", {
		VendorId = p161,
		OfferId = p162.id,
		Quantity = p163
	})

	if exchange == true then
		spilled.t2.bought += p163
		t89.note = "Bought " .. p163 .. " " .. tostring(p162.award)

		return true
	end

	t89.note = "Shop refused: " .. tostring(v1094 or "unknown")

	return false
end
t89.mover = function()
	if not (v263("autoBuyPlates") or v263("autoBuyPotions")) then
		t89.note = "Off"

		return false
	end

	if v31("shop", 0) then
		return false
	end

	local v1095 = t89.needs()

	if #v1095 == 0 then
		t89.note = "Stocked up"

		return false
	end

	local offer = v1095[1].offer

	if t89.money(offer.currency) < offer.cost then
		t89.note = "Not enough " .. tostring(offer.currency) .. " to restock"
		v33("shop", 60)

		return false
	end

	local v1097 = t89.vendor()

	if not v1097 then
		for _, v in ipairs(v1095) do
			if v.offer.award ~= "Hexaplate" then
				continue
			end

			for _, v2 in ipairs(t15.load("Crafting")) do
				if v2.award ~= "Hexaplate" or not t15.has(v2.price, v34(spilled.t3.keepCredits, 0)) or t15.buy("Crafting", v2) ~= true then
					continue
				end

				spilled.t2.crafted += 1
				t89.note = "No shop here, crafted a Hexaplate"
				v33("shop", 1)

				return false
			end
		end

		t89.note = "No shop on this map"
		v33("shop", 30)

		return false
	end

	v33("shop", 25)

	local v1102 = v46()
	local Position = v1102 and v1102.Position

	t89.note = "Going to the shop"
	t36.to(v1097.pos, 7)
	task.wait(0.4)

	for _, v in ipairs(v1095) do
		local v1106 = math.min(v.qty, v.offer.stock or 99, math.floor(t89.money(v.offer.currency) / math.max(v.offer.cost, 1)))

		if v1106 > 0 then
			t89.buy(v1097.id, v.offer, v1106)
			task.wait(0.4)
		end
	end

	if Position then
		t36.to(Position, 4)
	end

	return true
end
t89.text = function()
	local v1107, v1108 = t89.counts()

	return table.concat({
		"Status: " .. t89.note,
		"Plates: " .. v1107 .. "  Healing Items: " .. v1108,
		"Credits: " .. v41(t89.money("Credits")),
		"Bought This Session: " .. spilled.t2.bought
	}, "\n")
end

local t92

t92 = {
	note = "Off",
	MODES = {
		"Strongest Healthy Eleon",
		"Lowest Level Eleon (Train It)"
	},
	step = function()
		local leadMode = spilled.t3.leadMode

		if (type(leadMode) ~= "string" or leadMode == "") and spilled.t3.fullFarm == true then
			leadMode = t92.MODES[1]
		end

		if type(leadMode) ~= "string" or leadMode == "" or t42.busy() or v31("lead", 0) then
			return
		end

		local v1111 = t32.slots()

		if #v1111 < 2 then
			return
		end

		local v1112
		local v1113 = -math.huge

		for _, v in ipairs(v1111) do
			if not v.fainted and v.pct >= 35 then
				local v1116 = leadMode == t92.MODES[2] and -v.level or v.level * 100 + v.pct

				if v1113 < v1116 then
					v1112 = v
					v1113 = v1116
				end
			end
		end

		if not v1112 or v1112.slot == 1 then
			if v1112 then
				t92.note = "Leading with " .. v1112.name
			end
		else
			v33("lead", 6)
			t92.note = t24.req("PC_SWAP_PARTY_SLOTS", 8, 1, v1112.slot) == true and "Leading with " .. v1112.name or "Couldn't change my lead"
		end
	end
}

local t93 = {
	note = "Off",
	PLANS = {
		"Attack And Speed (Best For Farming)",
		"Tank (Health And Defense)",
		"Balanced"
	},
	ORDER = {
		"HP",
		"ATK",
		"DEF",
		"MATK",
		"MDEF",
		"Speed"
	}
}

do
	t93.plan = function(p164)
		local v1118 = t28.find(p164) or {}
		local v1119 = (tonumber(v1118.baseATK) or 0) >= (tonumber(v1118.baseMATK) or 0) and "ATK" or "MATK"
		local v1120 = (tonumber(v1118.baseDEF) or 0) >= (tonumber(v1118.baseMDEF) or 0) and "DEF" or "MDEF"
		local trainPlan = spilled.t3.trainPlan

		if trainPlan == t93.PLANS[2] then
			return {
				"HP",
				"DEF",
				"MDEF",
				v1119,
				"Speed"
			}
		end

		if trainPlan == t93.PLANS[3] then
			return {
				v1119,
				"HP",
				"Speed",
				v1120,
				"DEF" == v1120 and "MDEF" or "DEF"
			}
		end

		return {
			v1119,
			"Speed",
			"HP",
			v1120
		}
	end
end

t93.read = function(p165, p166, p167)
	if p165 == nil then
		return 0
	end

	local v1122 = t25.key(p165, p167)

	if v1122 == nil then
		v1122 = t25.key(p165, p166)
	end

	return tonumber(v1122) or 0
end
t93.step = function()
	if spilled.v17("autoTrain") and not t42.busy() then
		if not v31("train", 0) then
			local EleonUtils = t24.mod("Shared/Utils/EleonUtils")
			local v1124 = EleonUtils and tonumber(EleonUtils.MaxTpPerStat)
			local v1125 = EleonUtils and tonumber(EleonUtils.MaxTpTotal)

			if not v1124 or not v1125 then
				t93.note = "Waiting for the game"

				return
			end

			for _, v in ipairs(t32.slots()) do
				if not v.id then
					continue
				end

				local v1128 = t25.key(v.rec, "TP")
				local n30 = 0

				for i, v2 in ipairs(t93.ORDER) do
					n30 += t93.read(v1128, v2, i)
				end

				if not (n30 < v1125) then
					continue
				end

				for _, v2 in ipairs(t93.plan(v.species)) do
					local v1134 = math.min(v1124 - t93.read(v1128, v2, table.find(t93.ORDER, v2) or 1), v1125 - n30)

					if not (v1134 > 0) then
						continue
					end

					local eleonIncreaseTp, v1136 = t24.req("ELEON_INCREASE_TP", 8, v.id, v2, v1134)

					if eleonIncreaseTp == true then
						t93.note = "Trained " .. v.name .. "'s " .. v2 .. " +" .. v1134
						v33("train", 2)
					else
						t93.note = "Training stopped: " .. tostring(v1136 or "not enough points")
						v33("train", 90)
					end

					return
				end
			end

			t93.note = "My party is fully trained"
			v33("train", 30)

			return
		end
	end
end

local t94 = {
	note = "Off",
	count = 0,
	protected = function(p168)
		local t95 = {}

		local function v1139(p169, p170)
			t25.each(p169, function(p171, p172)
				if type(p172) == "string" then
					t95[p172] = true
				elseif p170 < 4 then
					if type(p172) == "table" then
						v1139(p172, p170 + 1)

						return
					elseif type(p172) == "userdata" then
						v1139(p172, p170 + 1)
					end
				end
			end)
		end

		v1139(t25.key(p168, "eleonTeams"), 0)

		for _, v in ipairs(t32.slots()) do
			if v.id then
				t95[v.id] = true
			end
		end

		return t95
	end
}

do
	t94.step = function()
		if spilled.v17("autoRelease") then
			if not (t42.busy() or v31("release", 0)) then
				v33("release", 30)

				local releaseRarities = type(spilled.t3.releaseRarities) == "table" and spilled.t3.releaseRarities or {}

				if next(releaseRarities) == nil then
					t94.note = "Pick the rarities to release first"

					return
				end

				local v1143 = t25.get()
				local v1144 = v1143 and t25.key(v1143, "eleons")

				if not v1144 then
					return
				end

				local v1145 = math.max(1, v34(spilled.t3.keepPerSpecies, 1))
				local v1146 = t94.protected(v1143)
				local t96 = {}

				t25.each(v1144, function(p173, p174)
					if type(p173) == "string" and (type(p174) == "table" or type(p174) == "userdata") then
						local v1148 = t25.key(p174, "Name")
						local n31 = 0

						t25.each(t25.key(p174, "SP"), function(p175, p176)
							n31 += tonumber(p176) or 0
						end)

						local v1150 = t96[v1148 or "?"] or {}

						t96[v1148 or "?"] = v1150
						table.insert(v1150, {
							id = p173,
							sp = v1148,
							level = tonumber(t25.key(p174, "Level")) or 1,
							stats = n31,
							shiny = t25.key(p174, "Shiny") == true
						})
					end
				end)

				local t97 = {}

				for k, v in pairs(t96) do
					if releaseRarities[t28.rarity(k)] then
						local t98 = {}

						for _, v2 in ipairs(v) do
							if not (v2.shiny or v1146[v2.id]) then
								table.insert(t98, v2)
							end
						end

						table.sort(t98, function(p177, p178)
							if p177.stats == p178.stats then
								return p177.level > p178.level
							end

							return p177.stats > p178.stats
						end)

						for i = v1145 + 1, #t98 do
							if #t97 < 25 then
								table.insert(t97, t98[i].id)
							end
						end
					end
				end

				if #t97 == 0 then
					t94.note = "No extra Eleons to release"

					return
				end

				local pcReleaseEleons, v1159 = t24.req("PC_RELEASE_ELEONS", 10, t97)

				if pcReleaseEleons == true or pcReleaseEleons == nil then
					t94.count += #t97
					t94.note = "Released " .. #t97 .. " extra Eleons"
				else
					t94.note = "Release refused: " .. tostring(v1159 or "unknown")
					v33("release", 120)
				end

				return
			end
		end
	end
end

local t99 = {
	note = "Off",
	owned = function()
		local v1161 = t24.mod(t23.UITEM)
		local t100 = {}

		if not v1161 then
			return t100
		end

		for k, v in pairs(t25.bag()) do
			if type(k) == "string" then
				if (tonumber(v) or 0) > 0 then
					local ok, result = pcall(v1161.findGrantedBoost, k)

					if ok and type(result) == "string" then
						table.insert(t100, k)
					end
				end
			end
		end

		table.sort(t100)

		return t100
	end
}

t99.names = function()
	local v1167 = t99.owned()

	return #v1167 > 0 and v1167 or { "No boosts in my bag" }
end
t99.active = function(p179)
	local v1168 = t24.mod(t23.UITEM)
	local UtilBoost = t24.mod("Shared/Utils/UtilBoost")

	if not v1168 or not UtilBoost then
		return false
	end

	local ok, result = pcall(v1168.findGrantedBoost, p179)

	if not ok or type(result) ~= "string" then
		return true
	end

	local ok2, result2 = pcall(UtilBoost.hasBoost, t25.get(), result)

	return ok2 and result2 == true
end
t99.step = function()
	local boostItems = type(spilled.t3.boostItems) == "table" and spilled.t3.boostItems or {}

	if next(boostItems) == nil or t42.busy() then
		return
	end

	local v1175 = t25.bag()

	for k in pairs(boostItems) do
		if not ((tonumber(v1175[k]) or 0) > 0) or v31("boost:" .. k, 0) or t99.active(k) then
			continue
		end

		local bagUseItem, v1178 = t24.req("BAG_USE_ITEM", 8, k, nil, false)

		if bagUseItem == true then
			t99.note = "Used " .. k
			v33("boost:" .. k, 60)
		else
			t99.note = "Couldn't use " .. k .. ": " .. tostring(v1178 or "unknown")
			v33("boost:" .. k, 300)
		end

		return
	end
end

local t101

t101 = {
	note = "Off",
	mover = function()
		if not spilled.v17("autoVines") then
			return false
		end

		local v1180 = v46()

		if not v1180 then
			return false
		end

		for _, v in ipairs(spilled.CollectionService:GetTagged("ScissorsLearn")) do
			local attribute = v:GetAttribute("LearnId")
			local v1184 = t36.posOf(v)

			if not v:IsDescendantOf(workspace) or type(attribute) ~= "string" or attribute == "" or not v1184 or v31("scissors:" .. attribute, 0) then
				continue
			end

			v33("scissors:" .. attribute, 600)
			t101.note = "Learning Cut from the scissors"
			t36.to(v1184, 6)
			task.wait(0.3)
			t24.req("VINE_CUT_LEARN_SCISSORS", 8, attribute)

			return true
		end

		local t102
		local huge = math.huge

		for _, v in ipairs(spilled.CollectionService:GetTagged("CuttableVine")) do
			if v:IsDescendantOf(workspace) then
				local attribute = v:GetAttribute("VineId")
				local v1190 = t36.posOf(v)

				if type(attribute) == "string" and attribute ~= "" and v1190 then
					if not v31("vine:" .. attribute, 0) then
						local Magnitude = (v1190 - v1180.Position).Magnitude

						if Magnitude < huge then
							t102 = {
								id = attribute,
								pos = v1190
							}
							huge = Magnitude
						end
					end
				end
			end
		end

		if not t102 then
			t101.note = "No vines to cut here"

			return false
		end

		v33("vine:" .. t102.id, 180)
		t101.note = "Cutting vines"
		t36.to(t102.pos, 6)
		task.wait(0.3)

		local vineCutCut, v1193 = t24.req("VINE_CUT_CUT", 8, t102.id)

		if vineCutCut == true then
			spilled.t2.vines += 1
			t101.note = "Cut a vine"
		else
			t101.note = "Can't cut: " .. tostring(v1193 or "unknown")
		end

		return true
	end
}

local t103

t103 = {
	note = "Watching",
	step = function()
		if not spilled.v17("resetStuck") or not v263("autoWild") then
			t103.armed = false

			return
		end

		if not t103.armed then
			t103.armed = true
			spilled.t2.lastBattleAt = os.clock()
		end

		if t42.busy() then
			spilled.t2.lastBattleAt = os.clock()

			return
		end

		if os.clock() - (spilled.t2.lastBattleAt or spilled.t2.startClock) > 240 and not t32.allFainted() then
			spilled.t2.lastBattleAt = os.clock()
			t36.stop()
			t54.patch = nil
			v28("Farm", "No battles for 4 minutes, resetting my character.", "Warning")

			if spilled.v17("hookStuck") then
				task.spawn(t11.send, "Farm Got Stuck", "No battles for 4 minutes on " .. t25.mapLabel() .. ". Reset my character.", 16096779, true)
			end

			local v1195 = v48()

			if v1195 then
				v1195.Health = 0
			end
		end
	end
}

local t104

t104 = {
	["Shiny Hunt"] = {
		"AutoWild",
		"AutoBattle",
		"SkipAnim",
		"SpeedOn",
		"SkipVictory",
		"SkipFade",
		"CatchShiny",
		"CatchNewShiny",
		"RunOthers",
		"AutoHealParty",
		"AutoRevive",
		"AutoHealer",
		"ResetStuck",
		"AntiAfk"
	},
	["Pedia Hunt"] = {
		"AutoWild",
		"AutoBattle",
		"SkipAnim",
		"SpeedOn",
		"SkipVictory",
		"SkipFade",
		"CatchShiny",
		"CatchNew",
		"AutoHealParty",
		"AutoRevive",
		"AutoHealer",
		"AutoPedia",
		"ResetStuck",
		"AntiAfk"
	},
	["Max Speed"] = {
		"AutoBattle",
		"SkipAnim",
		"SpeedOn",
		"SkipVictory",
		"SkipFade",
		"InstantTp",
		"FastDialogue"
	},
	Leveling = {
		"AutoWild",
		"AutoBattle",
		"SkipAnim",
		"SpeedOn",
		"SkipVictory",
		"SkipFade",
		"AutoLearn",
		"HealInBattle",
		"CatchShiny",
		"AutoHealParty",
		"AutoRevive",
		"AutoHealer",
		"AutoTrain",
		"ResetStuck",
		"AntiAfk"
	},
	apply = function(p180)
		local v1197 = t104[p180]

		if type(v1197) ~= "table" then
			return
		end

		for _, v in ipairs(v1197) do
			local v1200 = t20.els[v]

			if type(v1200) == "table" and v1200.Value ~= true and type(v1200.Set) == "function" then
				pcall(v1200.Set, v1200, true)
			else
				spilled.t3[v:sub(1, 1):lower() .. v:sub(2)] = true
			end
		end

		if p180 == "Max Speed" then
			for k, v in pairs({
				BattleSpeed = {
					"battleSpeed",
					20
				},
				TpSpeed = {
					"tpSpeed",
					500
				}
			}) do
				spilled.t3[v[1]] = v[2]

				local sliders = t20.sliders and t20.sliders[k]

				if type(sliders) == "table" then
					if type(sliders.Set) == "function" then
						pcall(sliders.Set, sliders, v[2])
					end
				end
			end
		end

		v28("Setup", p180 .. " setup is on.", "Success")
	end
}
t15.note = "Off"
t15.bnote = "Off"
t15.xnote = "Off"
t15.cache = {}
t15.parse = function(p181)
	local t105 = {}
	local v1205 = p181 or ""

	for match in tostring(v1205):gmatch("[^,]+") do
		local match2, v1208 = match:match("^%s*(.-)%s*%*%s*(%d+)%s*$")

		if not match2 then
			match2 = match:match("^%s*(.-)%s*$")
			v1208 = "1"
		end

		if match2 and match2 ~= "" then
			table.insert(t105, {
				name = match2,
				qty = tonumber(v1208) or 1
			})
		end
	end

	return t105
end
t15.load = function(p182)
	if t15.cache[p182] then
		return t15.cache[p182]
	end

	local v1209 = t24.mod(t23.SHEET)
	local Offers

	pcall(function()
		Offers = v1209.Offers
	end)

	local t106 = {}

	if type(Offers) == "table" then
		pcall(function()
			for k, Offer in pairs(Offers) do
				if type(Offer) == "table" and Offer.VendorID == p182 and Offer.Enabled ~= false and not Offer.RobuxProduct and type(Offer.Award) == "string" then
					table.insert(t106, {
						id = Offer.OfferID or k,
						award = Offer.Award,
						price = t15.parse(Offer.PriceItemIDs)
					})
				end
			end
		end)
		table.sort(t106, function(p183, p184)
			return p183.award < p184.award
		end)
		t15.cache[p182] = t106
	end

	return t106
end
t15.names = function(p185)
	local t107 = {}
	local t108 = {}

	for _, v in ipairs(t15.load(p185)) do
		if not t107[v.award] then
			t107[v.award] = true
			table.insert(t108, v.award)
		end
	end

	return #t108 > 0 and t108 or { "Loading..." }
end
t15.has = function(p186, p187)
	local v1218 = t25.bag()

	for _, v in ipairs(p186) do
		local v1221

		if v.name == "Credits" or v.name == "BattlePoints" then
			v1221 = t89.money(v.name) - (v.name == "Credits" and (p187 or 0) or 0)
		else
			v1221 = tonumber(v1218[v.name]) or 0
		end

		if v1221 < v.qty then
			return false, v.name
		end
	end

	return true
end
t15.buy = function(p188, p189)
	return t24.req("EXCHANGE", 10, "AcceptOffer", {
		VendorId = p188,
		OfferId = p189.id,
		Quantity = 1
	})
end
t15.step = function()
	local craftItems = type(spilled.t3.craftItems) == "table" and spilled.t3.craftItems

	craftItems = craftItems or {}

	if next(craftItems) == nil then
		t15.note = "Off"

		return
	end

	if t42.busy() then
		return
	end

	local note

	for _, v in ipairs(t15.load("Crafting")) do
		if not craftItems[v.award] or v31("craft:" .. v.id, 0) then
			continue
		end

		local v1226, v1227 = t15.has(v.price, v34(spilled.t3.keepCredits, 0))

		if not v1226 then
			note = note or v.award .. " needs more " .. tostring(v1227)

			continue
		end

		local Crafting, v1229 = t15.buy("Crafting", v)

		if Crafting == true then
			spilled.t2.crafted += 1
			t15.note = "Crafted " .. v.award
			v33("craft:" .. v.id, 1)
		else
			t15.note = "Can't craft " .. v.award .. ": " .. tostring(v1229 or "locked")
			v33("craft:" .. v.id, 300)
		end

		return
	end

	t15.note = note or "Waiting for materials"
end
t15.battleShop = function()
	local battleBuys = type(spilled.t3.battleBuys) == "table" and spilled.t3.battleBuys or {}

	if next(battleBuys) == nil or t42.busy() then
		t15.bnote = next(battleBuys) == nil and "Off" or t15.bnote

		return
	end

	for _, v in ipairs(t15.load("Battle")) do
		if not battleBuys[v.award] or v31("bshop:" .. v.id, 0) or not t15.has(v.price, 0) then
			continue
		end

		if t15.buy("Battle", v) == true then
			spilled.t2.bought += 1
			t15.bnote = "Bought " .. v.award
			v33("bshop:" .. v.id, 5)
		else
			t15.bnote = "Not in the shop right now: " .. v.award
			v33("bshop:" .. v.id, 900)
		end

		return
	end

	t15.bnote = "Battle Points: " .. v41(t89.money("BattlePoints"))
end

do
	t15.feedXp = function()
		if spilled.v17("autoXp") then
			if not (t42.busy() or v31("xpfeed", 0)) then
				local v1233 = t24.mod(t23.UITEM)

				if not v1233 then
					return
				end

				local t109 = {}

				for k, v in pairs(t25.bag()) do
					if type(k) == "string" then
						if (tonumber(v) or 0) > 0 then
							local ok, result = pcall(v1233.xpGainOf, k)

							if ok then
								if (tonumber(result) or 0) > 0 then
									table.insert(t109, {
										kind = k,
										xp = tonumber(result)
									})
								end
							end
						end
					end
				end

				if #t109 == 0 then
					t15.xnote = "No experience items in my bag"
					v33("xpfeed", 30)

					return
				end

				table.sort(t109, function(p190, p191)
					return p190.xp < p191.xp
				end)

				local v1239
				local huge = math.huge

				for _, v in ipairs(t32.slots()) do
					if v.id and not v.fainted and v.level < v34(spilled.t3.xpMaxLevel, 100) and v.level < huge then
						huge = v.level
						v1239 = v
					end
				end

				if not v1239 then
					t15.xnote = "My party is at the level cap"
					v33("xpfeed", 30)

					return
				end

				local bagUseItem, v1244 = t24.req("BAG_USE_ITEM", 8, t109[1].kind, v1239.id, false)

				if bagUseItem == true then
					t15.xnote = "Gave " .. t109[1].kind .. " to " .. v1239.name
					v33("xpfeed", 1.5)
				else
					t15.xnote = "Couldn't use " .. t109[1].kind .. ": " .. tostring(v1244 or "unknown")
					v33("xpfeed", 60)
				end

				return
			end
		end
	end
end

local t110 = {
	note = "Off"
}

t110.step = function()
	if spilled.v17("autoEvolve") and not t42.busy() then
		if not v31("evolve", 0) then
			local EvolutionRules = t24.mod("Shared/Modules/Eleons/EvolutionRules")

			if not EvolutionRules then
				t110.note = "Waiting for the game"

				return
			end

			local v1247 = t25.bag()

			for _, v in ipairs(t32.slots()) do
				if not v.id or v.fainted then
					continue
				end

				local v1250 = t28.find(v.species)
				local ok, result = pcall(EvolutionRules.optionsOf, v1250 and v1250.id or v.species)

				if not ok or type(result) ~= "table" then
					continue
				end

				for _, v2 in pairs(result) do
					if type(v2) ~= "table" or type(v2.Item) ~= "string" or v2.Absorbs ~= nil then
						continue
					end

					if not ((tonumber(v1247[v2.Item]) or 0) > 0) or v2.Level ~= nil and not (v2.Level <= v.level) or v2.Gender ~= nil and v2.Gender ~= t25.key(v.rec, "Gender") then
						continue
					end

					if t25.key(v.rec, "HoldsEvolutionBlocker") ~= true then
						v33("evolve", 8)

						local bagUseItem, v1256 = t24.req("BAG_USE_ITEM", 10, v2.Item, v.id, false)

						if bagUseItem == true then
							spilled.t2.evolved += 1
							t110.note = "Evolved " .. v.name .. " into " .. t28.name(v2.Target)
							v28("Evolution", t110.note, "Success")
						else
							t110.note = "Couldn't evolve " .. v.name .. ": " .. tostring(v1256 or "unknown")
							v33("evolve", 120)
						end

						return
					end
				end
			end

			t110.note = "No evolutions ready (needs the right item)"
			v33("evolve", 20)

			return
		end
	end
end
t54.oddsCache = {}

do
	local function odds(p192)
		if not p192 or not p192.model then
			return nil
		end

		local v1258 = t54.oddsCache[p192.model]

		if v1258 and os.clock() - v1258.at < 20 then
			return v1258.list
		end

		t54.oddsCache[p192.model] = {
			at = os.clock(),
			list = v1258 and v1258.list or nil
		}
		task.spawn(function()
			local eleonRadarOdds, v1260 = t24.req("ELEON_RADAR_ODDS", 8, p192.model)

			if eleonRadarOdds == true then
				if type(v1260) == "table" then
					local t111 = {}
					local n32 = 0

					local function v1263(p193, p194)
						local v1264 = tonumber(p194)

						if type(p193) == "string" and v1264 and v1264 > 0 then
							table.insert(t111, {
								name = t28.name(p193),
								chance = v1264
							})
							n32 += v1264
						end
					end

					for k, v in pairs(v1260) do
						if type(v) == "table" then
							v1263(v.Species or v.Name or v.species or v.name or v.Id, v.Chance or v.chance or v.Odds or v.odds or v.Weight or v.weight or v.Percent)
						elseif type(k) == "string" then
							v1263(k, v)
						end
					end

					if n32 > 0 then
						for _, v in ipairs(t111) do
							v.pct = v.chance / n32 * 100
						end

						table.sort(t111, function(p195, p196)
							return p195.pct > p196.pct
						end)
						t54.oddsCache[p192.model] = {
							at = os.clock(),
							list = t111
						}
					end

					return
				end
			end
		end)

		local list = v1258 and v1258.list or nil

		return list
	end

	t54.odds = odds
end

t54.oddsText = function()
	local v1270 = t54.odds(t54.patch or t54.pick())

	if not v1270 or #v1270 == 0 then
		return "Live Odds: Checking..."
	end

	local t112 = {}

	for i = 1, math.min(#v1270, 8) do
		local v1273 = v1270[i]

		table.insert(t112, v1273.name .. " " .. string.format("%.1f", v1273.pct) .. "%" .. (t28.captured(v1273.name, false) and "" or " (New)"))
	end

	return "Live Odds: " .. table.concat(t112, ", ")
end

local t113 = {
	note = "Off"
}

do
	t113.mover = function()
		if not spilled.v17("autoFlowers") then
			return false
		end

		local v1275 = v46()

		if not v1275 then
			return false
		end

		local t114
		local huge = math.huge

		for _, v in ipairs(spilled.CollectionService:GetTagged("AvailableGymPuzzleFlower")) do
			if v:IsDescendantOf(workspace) then
				local attribute = v:GetAttribute("PuzzleId")
				local attribute2 = v:GetAttribute("Slot")
				local v1282 = t36.posOf(v)

				if type(attribute) == "string" and attribute ~= "" and tonumber(attribute2) and v1282 then
					local v1283 = "flower:" .. attribute .. ":" .. tostring(attribute2)

					if not v31(v1283, 0) then
						local Magnitude = (v1282 - v1275.Position).Magnitude

						if Magnitude < huge then
							t114 = {
								pid = attribute,
								slot = tonumber(attribute2),
								pos = v1282,
								key = v1283
							}
							huge = Magnitude
						end
					end
				end
			end
		end

		if not t114 then
			t113.note = "No puzzle flowers here"

			return false
		end

		v33(t114.key, 30)
		t113.note = "Picking a puzzle flower"
		t36.to(t114.pos, 5)
		task.wait(0.3)

		local gymPuzzlePickFlower, v1286 = t24.req("GYM_PUZZLE_PICK_FLOWER", 8, t114.pid, t114.slot)

		if gymPuzzlePickFlower == true then
			spilled.t2.flowers += 1
			t113.note = "Picked a puzzle flower"
		else
			t113.note = "Flower refused: " .. tostring(v1286 or "unknown")
		end

		return true
	end
end

local t16 = {
	KINDS = {
		{
			tag = "ShopVendorPrompt",
			label = "Shop",
			color = Color3.fromRGB(255, 200, 90)
		},
		{
			tag = "RouteHealerPrompt",
			label = "Healer",
			color = Color3.fromRGB(120, 255, 160)
		},
		{
			tag = "HealingPad",
			label = "Healing Pad",
			color = Color3.fromRGB(120, 255, 160)
		},
		{
			tag = "TrainingStation",
			label = "Training Station",
			color = Color3.fromRGB(180, 150, 255)
		},
		{
			tag = "SpRerollStation",
			label = "Stat Reroll Station",
			color = Color3.fromRGB(255, 140, 200)
		},
		{
			tag = "AstralWorldPortal",
			label = "Astral Portal",
			color = Color3.fromRGB(150, 200, 255)
		},
		{
			tag = "MatchmakingPod",
			label = "Survival Pod",
			color = Color3.fromRGB(255, 120, 120)
		},
		{
			tag = "AvailableGymPuzzleFlower",
			label = "Puzzle Flower",
			color = Color3.fromRGB(255, 160, 220)
		},
		{
			tag = "CuttableVine",
			label = "Vines",
			color = Color3.fromRGB(110, 200, 90)
		}
	},
	list = function(p197)
		local t115 = {}

		for _, v in ipairs(spilled.CollectionService:GetTagged(p197)) do
			if v:IsDescendantOf(workspace) then
				local Parent = v:IsA("ProximityPrompt") and v.Parent or v
				local v1291 = t36.posOf(Parent)

				if v1291 then
					table.insert(t115, {
						inst = Parent,
						pos = v1291
					})
				end
			end
		end

		return t115
	end
}

t16.nearest = function(p198)
	local v1292 = v46()
	local v1293
	local huge = math.huge

	for _, v in ipairs(t16.list(p198)) do
		local Magnitude = v1292 and (v.pos - v1292.Position).Magnitude or 0

		if Magnitude < huge then
			v1293 = v
			huge = Magnitude
		end
	end

	return v1293
end
t16.go = function(p199, p200)
	local v1298 = t16.nearest(p199)

	if v1298 then
		t36.to(v1298.pos, 6)
	else
		v28("Teleport", "No " .. p200 .. " on this map.", "Warning")
	end
end

local t116

t116 = {
	note = "Off",
	heldSince = nil,
	advancers = {},
	vim = function()
		if t116.manager == nil then
			local ok, result = pcall(function()
				return game:GetService("VirtualInputManager")
			end)

			t116.manager = ok and result or false
		end

		local manager = t116.manager or nil

		return manager
	end,
	click = function(p201, p202)
		local v1303 = t116.vim()

		if not v1303 then
			return false
		end

		pcall(function()
			v1303:SendMouseButtonEvent(p201, p202, 0, true, game, 0)
			task.wait(0.03)
			v1303:SendMouseButtonEvent(p201, p202, 0, false, game, 0)
		end)

		return true
	end,
	button = function(p203)
		for _, descendant in ipairs(p203:GetDescendants()) do
			if not descendant:IsA("GuiButton") or not descendant.Visible or not (descendant.AbsoluteSize.X > 0) then
				continue
			end

			local Parent = descendant.Parent

			if (descendant.Name .. " " .. (descendant:IsA("TextButton") and descendant.Text or "") .. " " .. (Parent and Parent.Name or "")):lower():find("skip") then
				return descendant
			end
		end

		return nil
	end,
	step = function()
		if not v263("autoSkipDialog") then
			t116.heldSince = nil

			return
		end

		if t116.hookAdvance then
			t116.hookAdvance()
		end

		if t116.hookHosts then
			t116.hookHosts()
			pcall(t116.choices)
		end

		local now = os.clock()
		local v1308 = false

		for k in pairs(t116.advancers) do
			if now - k.at > 0.4 then
				if now - (k.last or 0) > 0.45 then
					k.last = now
					v1308 = true
					pcall(k.fn)
				end
			end
		end

		if v1308 then
			t116.note = "Skipping dialogue"
		end

		local ok = not t42.busy()

		if not ok then
			ok = not tostring(t42.note):find("Waiting for my turn")
		end

		if ok then
			t116.waitSince = nil
		else
			t116.waitSince = t116.waitSince or now

			if now - t116.waitSince > 4 then
				if now - (t116.lastBattleClick or 0) > 2 then
					t116.lastBattleClick = now

					local CurrentCamera = workspace.CurrentCamera
					local ViewportSize = CurrentCamera and CurrentCamera.ViewportSize or Vector2.new(800, 600)

					t116.click(ViewportSize.X * 0.5, ViewportSize.Y * 0.35)
				end
			end
		end

		local PlayerGui = spilled.LocalPlayer:FindFirstChildOfClass("PlayerGui")

		if PlayerGui then
			for _, child in ipairs(PlayerGui:GetChildren()) do
				if not child:IsA("ScreenGui") or not child.Enabled then
					continue
				end

				if not child.Name:lower():find("skip") then
					continue
				end

				local v1316 = t116.button(child)

				if v1316 and t116.press then
					t116.press(v1316)
					t116.note = "Skipped a cutscene"

					return
				end

				if not v1316 then
					continue
				end

				local AbsolutePosition = v1316.AbsolutePosition
				local AbsoluteSize = v1316.AbsoluteSize

				t116.click(AbsolutePosition.X + AbsoluteSize.X / 2, AbsolutePosition.Y + AbsoluteSize.Y / 2 + spilled.GuiService:GetGuiInset().Y)
				t116.note = "Skipped a cutscene"

				return
			end
		end

		local GameplayControls = t24.mod("Client/UI/GameplayControls")
		local v1320 = false

		if GameplayControls then
			local ok2, result = pcall(GameplayControls.isHeldFor, GameplayControls.DIALOG)

			v1320 = ok2 and result == true
		end

		if not v1320 then
			t116.heldSince = nil

			return
		end

		t116.heldSince = t116.heldSince or os.clock()

		if t116.canHook then
			return
		end

		if os.clock() - t116.heldSince > 1 then
			local CurrentCamera = workspace.CurrentCamera
			local ViewportSize = CurrentCamera and CurrentCamera.ViewportSize or Vector2.new(800, 600)

			t116.click(ViewportSize.X * 0.5, ViewportSize.Y * 0.35)
			t116.note = "Skipping dialogue"
		end
	end
}

local t117 = {
	run = function()
		local t118 = {}

		local function v1327(p204, p205, p206)
			table.insert(t118, (p205 and "OK  " or "NO  ") .. p204 .. (p206 and ": " .. p206 or ""))
		end

		v1327("Game remotes", t24.find("Framework/Nodes/Network/RemoteEvents") ~= nil)
		v1327("Battle system", t24.mod(t23.CBS, 2) ~= nil)
		v1327("Battle screens", t24.mod(t23.BOH, 2) ~= nil)
		v1327("Move picker", t24.mod(t23.LCO, 2) ~= nil)
		v1327("Game data", t24.mod(t23.GD, 2) ~= nil)
		v1327("Player data", t25.get() ~= nil)

		local v1328 = t32.slots()

		v1327("Party", #v1328 > 0, #v1328 .. " Eleons")
		v1327("Map", t25.map() ~= nil, t25.mapLabel())

		local v1329 = t54.patches()

		v1327("Grass on this map", #v1329 > 0, #v1329 .. " patches")
		v1327("Healer on this map", t50.nearest() ~= nil)
		v1327("Shop on this map", t89.vendor() ~= nil)

		local v1330, v1331 = t89.counts()

		v1327("Plates", v1330 > 0, tostring(v1330))
		v1327("Healing items", v1331 > 0, tostring(v1331))
		v1327("Credits", t89.money("Credits") > 0, v41(t89.money("Credits")))
		v1327("Teleports", t36.pushbacks < 5, t36.pushbacks .. " pushbacks")
		v1327("Executor clicks (for skipping dialogue)", t116.vim() ~= nil)
		v1327("Executor webhooks", t11.request() ~= nil)
		v1327("Executor files (for Keep Farming)", type(writefile) == "function")

		return table.concat(t118, "\n")
	end
}

t17.ping = function()
	if not spilled.v17("shinySound") then
		return
	end

	pcall(function()
		local Sound = Instance.new("Sound")

		Sound.SoundId = "rbxasset://sounds/electronicpingshort.wav"
		Sound.Volume = 3
		Sound.Parent = workspace.CurrentCamera or workspace

		for i = 1, 4 do
			task.delay((i - 1) * 0.35, function()
				pcall(function()
					Sound:Play()
				end)
			end)
		end

		task.delay(3, function()
			Sound:Destroy()
		end)
	end)
end
t17.stopFarm = function(p207)
	spilled.t3.fullFarm = false
	pcall(function()
		if t20.fullFarm and t20.fullFarm.Value then
			t20.fullFarm:Set(false)
		end
	end)

	for _, v in ipairs({
		"AutoWild",
		"AutoRoam",
		"AutoApex"
	}) do
		local v1336 = t20.els[v]

		if type(v1336) == "table" and v1336.Value == true then
			pcall(v1336.Set, v1336, false)
		end
	end

	spilled.t3.autoWild = false
	spilled.t3.autoRoam = false
	spilled.t3.autoApex = false
	t36.stop()
	v28("Full Auto Farm", p207, "Success")
	t6.add(p207, "stop")

	if spilled.v17("hookReport") or spilled.v17("hookShiny") then
		task.spawn(t11.send, "Farm Stopped", p207, 2278750, true)
	end
end
t17.rejoinStep = function()
	local v1337 = v34(spilled.t3.rejoinEvery, 0)

	if v1337 <= 0 or t42.busy() then
		return
	end

	if v1337 * 60 < os.clock() - spilled.t2.startClock and not v31("rejoin", 120) then
		if spilled.v17("keepFarming") then
			t13.save()
		end

		t6.add("Rejoining to keep the game running smoothly", "rejoin")

		if t14.rejoin then
			t14.rejoin()
		end
	end
end

local t21 = {
	perHour = function(p208)
		local v1338 = (os.clock() - spilled.t2.startClock) / 60

		if v1338 < 1 then
			return "0/h"
		end

		return string.format("%.1f/h", p208 / v1338 * 60)
	end
}

t21.session = function()
	local t119 = {
		"Session: " .. v36(os.clock() - spilled.t2.startClock),
		"Battles: " .. spilled.t2.battles .. "  Wins: " .. spilled.t2.wins .. "  Losses: " .. spilled.t2.losses .. "  Ran: " .. spilled.t2.fled,
		"Caught: " .. spilled.t2.caught .. " (" .. t21.perHour(spilled.t2.caught) .. ")  Shiny Caught: " .. spilled.t2.shinyCaught,
		"Shinies Seen: " .. spilled.t2.shinySeen .. "  Wild Encounters: " .. spilled.t2.encounters .. " (" .. t21.perHour(spilled.t2.encounters) .. ")  Battles: " .. t21.perHour(spilled.t2.battles),
		"Apex Fights: " .. spilled.t2.apex .. "  Chests: " .. spilled.t2.chests,
		"Quests: " .. spilled.t2.quests .. "  Pedia Rewards: " .. spilled.t2.pedia,
		"Eggs Started: " .. spilled.t2.eggsStarted .. "  Hatched: " .. spilled.t2.hatched .. "  Event Eggs: " .. spilled.t2.eventEggs,
		"Items Used: " .. spilled.t2.heals .. "  Capsules: " .. spilled.t2.capsules .. "  Shop Buys: " .. spilled.t2.bought .. "  Crafted: " .. spilled.t2.crafted .. "  Evolved: " .. spilled.t2.evolved .. "  Flowers: " .. spilled.t2.flowers,
		"Levels Gained: " .. t21.levels() .. "  Released: " .. t94.count .. "  Vines Cut: " .. spilled.t2.vines,
		"Astral Rooms: " .. spilled.t2.astralRooms .. "  Floors: " .. spilled.t2.astralFloors
	}

	return table.concat(t119, "\n")
end
t21.levels = function()
	local n33 = 0

	for _, v in ipairs(t32.slots()) do
		local v1353 = spilled.t2.levelSeen[v.id or v.slot]

		if v1353 and v1353 < v.level then
			spilled.t2.levelsGained += v.level - v1353
		end

		spilled.t2.levelSeen[v.id or v.slot] = v.level
		n33 += 1
	end

	return tostring(spilled.t2.levelsGained)
end

do
	t21.recent = function()
		return #spilled.t2.recent > 0 and table.concat(spilled.t2.recent, "\n") or "Nothing caught yet"
	end
end

t21.money = function()
	local t120 = {}

	for k, v in pairs(t25.currencies()) do
		table.insert(t120, k .. ": " .. v41(v))
	end

	table.sort(t120)

	return #t120 > 0 and table.concat(t120, "  ") or "None"
end

do
	t21.server = function()
		local n34 = 0

		pcall(function()
			n34 = math.floor(spilled.LocalPlayer:GetNetworkPing() * 1000 + 0.5)
		end)

		local t121 = {
			"Players: " .. #spilled.Players:GetPlayers() .. " / " .. spilled.Players.MaxPlayers,
			"Ping: " .. n34 .. " ms",
			"Server Age: " .. v36(workspace.DistributedGameTime),
			"Your Session: " .. v36(os.clock() - spilled.t2.startClock),
			"Map: " .. t25.mapLabel()
		}

		return table.concat(t121, "\n")
	end
end

do
	t11.request = function()
		return type(request) == "function" and request or type(http_request) == "function" and http_request or type(syn) == "table" and syn.request or nil
	end
end

do
	t11.send = function(p209, p210, p211, p212)
		local v1359 = tostring(spilled.t3.webhook or "")

		if not v1359:match("^https://") then
			return false, "Paste your Discord webhook link first."
		end

		local v1360 = t11.request()

		if not v1360 then
			return false, "Your executor can't send webhooks."
		end

		local match = tostring(spilled.t3.hookPing or ""):match("^%s*(%d+)%s*$")
		local ok, result = pcall(v1360, {
			Url = v1359,
			Method = "POST",
			Headers = {
				["Content-Type"] = "application/json"
			},
			Body = spilled.HttpService:JSONEncode({
				content = p212 and spilled.v17("hookPingOn") and match and "<@" .. match .. ">" or nil,
				embeds = { {
					title = p209,
					description = p210,
					color = p211 or 9133302,
					footer = {
						text = "NEOX HUB | Eleons"
					},
					timestamp = DateTime.now():ToIsoDate()
				} }
			})
		})

		if ok then
			return true
		end

		return false, tostring(result)
	end
end

do
	t11.progressText = function()
		local v1364 = tostring(spilled.LocalPlayer.DisplayName)
		local v1365 = t25.mapLabel()
		local v1366 = t32.text()

		return "**Player:** " .. v1364 .. "\n**Map:** " .. v1365 .. "\n**Party:** " .. v1366 .. "\n" .. t21.session():gsub("([^\n]+): ", "**%1:** ")
	end
end

local t122 = {
	lastReport = os.clock()
}

t122.step = function()
	if spilled.v17("hookReport") then
		local v1368 = os.clock() - t122.lastReport

		if v34(spilled.t3.hookEvery, 30) * 60 <= v1368 then
			t122.lastReport = os.clock()
			task.spawn(t11.send, "Eleons Progress Report", t11.progressText(), 2278750, false)
		end
	end
end
t22.tick = 0
t22.root = function()
	if t22.folder and t22.folder.Parent then
		return t22.folder
	end

	local Folder = Instance.new("Folder")

	Folder.Name = "NEOXEsp"

	if not pcall(function()
		Folder.Parent = type(gethui) == "function" and gethui() or game:GetService("CoreGui")
	end) or not Folder.Parent then
		Folder.Parent = spilled.LocalPlayer:WaitForChild("PlayerGui")
	end

	t22.folder = Folder

	return Folder
end

do
	t22.adornee = function(p213)
		if p213:IsA("BasePart") then
			return p213
		end

		if p213:IsA("Model") then
			return p213.PrimaryPart or p213:FindFirstChildWhichIsA("BasePart", true)
		end

		return p213:FindFirstChildWhichIsA("BasePart", true)
	end
end

do
	t22.mark = function(p214, p215, p216)
		local v1370 = t22.marks[p214]

		if not v1370 then
			local v1371 = t22.adornee(p214)

			if not v1371 then
				return
			end

			local BillboardGui = Instance.new("BillboardGui")

			BillboardGui.Name = "NEOXMark"
			BillboardGui.AlwaysOnTop = true
			BillboardGui.LightInfluence = 0
			BillboardGui.Size = UDim2.fromOffset(220, 40)
			BillboardGui.StudsOffset = Vector3.new(0, 3, 0)
			BillboardGui.Adornee = v1371

			local TextLabel = Instance.new("TextLabel")

			TextLabel.BackgroundTransparency = 1
			TextLabel.Size = UDim2.fromScale(1, 1)
			TextLabel.Font = Enum.Font.GothamBold
			TextLabel.TextSize = 13
			TextLabel.TextWrapped = true
			TextLabel.TextStrokeTransparency = 0.4
			TextLabel.Parent = BillboardGui
			BillboardGui.Parent = t22.root()
			v1370 = {
				bb = BillboardGui,
				tl = TextLabel
			}
			t22.marks[p214] = v1370
		end

		if v1370.tl.Text ~= p215 then
			v1370.tl.Text = p215
		end

		v1370.tl.TextColor3 = p216
		v1370.seen = t22.tick
	end
end

do
	t22.clear = function()
		for k, mark in pairs(t22.marks) do
			pcall(function()
				mark.bb:Destroy()
			end)
			t22.marks[k] = nil
		end
	end
end

t22.step = function()
	t22.tick += 1

	local v1376 = v46()
	local v1377 = v34(spilled.t3.espDist, 1500)

	local function v1378(p217, p218, p219)
		local v1379 = t36.posOf(p217)

		if not v1379 then
			return
		end

		local Magnitude = v1376 and (v1379 - v1376.Position).Magnitude or 0

		if v1377 < Magnitude then
			return
		end

		t22.mark(p217, p218 .. " [" .. math.floor(Magnitude) .. "m]", p219)
	end

	if spilled.v17("espApex") then
		for _, v in ipairs(t68.list()) do
			v1378(v.model, "Apex " .. v.model.Name .. (v.asleep and " (Resting)" or ""), Color3.fromRGB(255, 150, 40))
		end
	end

	if spilled.v17("espRoam") then
		for _, v in ipairs(t66.list(false)) do
			v1378(v.model, v.model.Name, Color3.fromRGB(120, 200, 255))
		end
	end

	if spilled.v17("espChests") then
		for _, v in ipairs(t70.readyList()) do
			v1378(v.inst, "Chest", Color3.fromRGB(255, 215, 80))
		end
	end

	if spilled.v17("espGrass") then
		for _, v in ipairs(t54.patches()) do
			local v1389 = t54.speciesOf(v.id)

			v1378(v.parts[1], "Grass" .. (#v1389 > 0 and ": " .. table.concat(v1389, ", ") or ""), Color3.fromRGB(120, 230, 120))
		end
	end

	if spilled.v17("espPoi") then
		for _, kind in ipairs(t16.KINDS) do
			for _, v in ipairs(t16.list(kind.tag)) do
				v1378(v.inst, kind.label, kind.color)
			end
		end
	end

	if spilled.v17("espPlayers") then
		for _, player in ipairs(spilled.Players:GetPlayers()) do
			if player ~= spilled.LocalPlayer and player.Character then
				local Head = player.Character:FindFirstChild("Head")

				if Head then
					v1378(Head, player.DisplayName, Color3.fromRGB(235, 235, 255))
				end
			end
		end
	end

	for k, mark in pairs(t22.marks) do
		if not (mark.seen == t22.tick and k.Parent) then
			pcall(function()
				mark.bb:Destroy()
			end)
			t22.marks[k] = nil
		end
	end
end

local t123 = {
	fovSaved = nil
}

do
	t123.fov = function()
		if not workspace.CurrentCamera then
			return
		end

		if spilled.v17("fovOn") then
			t123.fovSaved = t123.fovSaved or workspace.CurrentCamera.FieldOfView
			workspace.CurrentCamera.FieldOfView = v34(spilled.t3.fov, 90)
		elseif t123.fovSaved then
			workspace.CurrentCamera.FieldOfView = t123.fovSaved
			t123.fovSaved = nil
		end
	end
end

t123.bright = function(p220)
	if p220 then
		if not spilled.t2.lightSaved then
			spilled.t2.lightSaved = {
				Brightness = spilled.Lighting.Brightness,
				ClockTime = spilled.Lighting.ClockTime,
				FogEnd = spilled.Lighting.FogEnd,
				GlobalShadows = spilled.Lighting.GlobalShadows,
				Ambient = spilled.Lighting.Ambient,
				OutdoorAmbient = spilled.Lighting.OutdoorAmbient
			}
		end

		spilled.Lighting.Brightness = 2
		spilled.Lighting.ClockTime = 14
		spilled.Lighting.FogEnd = 1000000
		spilled.Lighting.GlobalShadows = false
		spilled.Lighting.Ambient = Color3.fromRGB(178, 178, 178)
		spilled.Lighting.OutdoorAmbient = Color3.fromRGB(178, 178, 178)
	elseif spilled.t2.lightSaved then
		for k, v in pairs(spilled.t2.lightSaved) do
			pcall(function()
				spilled.Lighting[k] = v
			end)
		end

		spilled.t2.lightSaved = nil
	end
end
t123.particles = function(p221)
	if p221 then
		for _, descendant in ipairs(workspace:GetDescendants()) do
			if (descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Beam") or descendant:IsA("Smoke") or descendant:IsA("Fire") or descendant:IsA("Sparkles")) and descendant.Enabled then
				spilled.t2.fxHidden[descendant] = true
				descendant.Enabled = false
			end
		end
	else
		for k in pairs(spilled.t2.fxHidden) do
			if k.Parent then
				pcall(function()
					k.Enabled = true
				end)
			end
		end

		table.clear(spilled.t2.fxHidden)
	end
end
t123.graphics = function(p222)
	if not p222 or spilled.t2.gfxSaved then
		if not p222 and spilled.t2.gfxSaved then
			local gfxSaved = spilled.t2.gfxSaved

			spilled.t2.gfxSaved = nil
			spilled.Lighting.GlobalShadows = gfxSaved.shadows
			pcall(function()
				if gfxSaved.quality then
					settings().Rendering.QualityLevel = gfxSaved.quality
				end
			end)
		end
	else
		spilled.t2.gfxSaved = {
			shadows = spilled.Lighting.GlobalShadows
		}
		pcall(function()
			spilled.t2.gfxSaved.quality = settings().Rendering.QualityLevel
			settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
		end)
		spilled.Lighting.GlobalShadows = false
	end
end

do
	t123.others = function()
		for _, player in ipairs(spilled.Players:GetPlayers()) do
			if player ~= spilled.LocalPlayer and player.Character then
				for _, descendant in ipairs(player.Character:GetDescendants()) do
					if descendant:IsA("BasePart") or descendant:IsA("Decal") then
						pcall(function()
							descendant.LocalTransparencyModifier = spilled.v17("hideOthers") and 1 or 0
						end)
					end
				end
			end
		end
	end
end

local go, rejoin

do
	local function v1412(p223)
		local v1413 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p223)
		local ok, result = pcall(function()
			return game:HttpGet(v1413)
		end)

		if not ok then
			return {}
		end

		local v1416 = v56(result)
		local data = v1416 and type(v1416.data) == "table" and v1416.data or {}

		return data
	end
	local function v1418(p224)
		pcall(function()
			spilled.TeleportService:TeleportToPlaceInstance(game.PlaceId, p224, spilled.LocalPlayer)
		end)
	end

	go = function(p225)
		local t124 = {}
		local v1420 = v1412
		local v1421 = p225 and "Asc" or "Desc"

		for _, v in ipairs(v1420(v1421)) do
			if v.id ~= game.JobId then
				if (v.playing or 0) < (v.maxPlayers or 0) then
					if p225 then
						if not ((v.playing or 0) > 0) then
							continue
						end
					end

					table.insert(t124, v)
				end
			end
		end

		if #t124 == 0 then
			return false
		end

		local v1424 = v1418
		local id = p225 and t124[1].id

		v1424(id or t124[math.random(1, #t124)].id)

		return true
	end
	t14.go = go
	rejoin = function()
		if #spilled.Players:GetPlayers() <= 1 then
			pcall(function()
				spilled.TeleportService:Teleport(game.PlaceId, spilled.LocalPlayer)
			end)
		else
			v1418(game.JobId)
		end
	end
end

t14.rejoin = rejoin

local v1426

do
	v1426 = function(p226)
		if type(setfpscap) ~= "function" then
			return false
		end

		pcall(setfpscap, p226)

		return true
	end
end

local t125

t125 = {
	since = nil,
	step = function()
		if not spilled.v17("pingHop") then
			t125.since = nil

			return
		end

		local n35 = 0

		pcall(function()
			n35 = spilled.LocalPlayer:GetNetworkPing() * 1000
		end)

		if v34(spilled.t3.hopPing, 400) < n35 then
			t125.since = t125.since or os.clock()

			if os.clock() - t125.since > 20 then
				t125.since = nil
				go(true)
			end
		else
			t125.since = nil
		end
	end
}

local t126 = {
	note = "Off",
	pressed = 0
}

local function v1430(p227)
	local exitTo

	while true do
		if not p227 then
			exitTo = 1

			break
		end

		if p227:IsA("LayerCollector") then
			exitTo = 1

			break
		elseif not p227:IsA("GuiObject") or p227.Visible then
			p227 = p227.Parent

			continue
		end

		break
	end

	if exitTo == 1 then
		return p227 == nil or p227.Enabled
	end

	return false
end
local function v1432(p228)
	local Text = p228:IsA("TextButton") and p228.Text or ""

	if Text == "" then
		local TextLabel = p228:FindFirstChildWhichIsA("TextLabel", true)

		Text = TextLabel and TextLabel.Text or ""
	end

	return (Text:gsub("<[^>]->", ""):gsub("^%s+", ""):gsub("%s+$", ""):lower())
end
local function press(p229)
	local v1436 = false

	if type(getconnections) == "function" then
		for _, v in ipairs({
			"Activated",
			"MouseButton1Click",
			"MouseButton1Down"
		}) do
			local ok, result = pcall(getconnections, p229[v])

			if ok and type(result) == "table" then
				for _, v2 in ipairs(result) do
					local ok2 = pcall(function()
						if v2.Fire then
							v2:Fire()
						elseif type(v2.Function) == "function" then
							v2.Function()
						end
					end)

					v1436 = v1436 or ok2
				end
			end

			if not v1436 then
				continue
			end

			return
		end
	end

	if type(firesignal) == "function" then
		if pcall(firesignal, p229.Activated) then
			return
		end
	end

	local AbsolutePosition = p229.AbsolutePosition
	local AbsoluteSize = p229.AbsoluteSize
	local ScreenGui = p229:FindFirstAncestorOfClass("ScreenGui")
	local vector2 = ScreenGui and ScreenGui.IgnoreGuiInset and Vector2.zero or spilled.GuiService:GetGuiInset()

	t116.click(AbsolutePosition.X + AbsoluteSize.X / 2 + vector2.X, AbsolutePosition.Y + AbsoluteSize.Y / 2 + vector2.Y)
end

t116.press = press
t36.inBattle = function()
	return t42.busy()
end

local t127 = {
	note = "Off",
	count = 0,
	since = nil,
	MODES = {
		"Yes, Merge Them",
		"No, Keep Both"
	},
	find = function(p230)
		local PlayerGui = spilled.LocalPlayer:FindFirstChildOfClass("PlayerGui")

		if not PlayerGui then
			return nil
		end

		for _, descendant in ipairs(PlayerGui:GetDescendants()) do
			if not descendant:IsA("GuiButton") or not (descendant.AbsoluteSize.X > 0) or v1432(descendant) ~= p230 then
				continue
			end

			if v1430(descendant) then
				return descendant
			end
		end

		return nil
	end
}

t127.step = function()
	local mergeAnswer = spilled.t3.mergeAnswer

	if mergeAnswer ~= t127.MODES[1] and mergeAnswer ~= t127.MODES[2] then
		if spilled.t3.fullFarm ~= true then
			t127.note = "Off"

			return
		end

		mergeAnswer = t127.MODES[2]
	end

	local GameplayControls = t24.mod("Client/UI/GameplayControls")

	if not GameplayControls then
		return
	end

	local ok, result = pcall(GameplayControls.isHeldFor, GameplayControls.EVOLUTION)

	if not ok or not result then
		t127.since = nil
		t127.note = "Waiting for a merge question"

		return
	end

	t127.since = t127.since or os.clock()

	if os.clock() - t127.since < 0.8 then
		return
	end

	local v1456 = mergeAnswer == t127.MODES[1]
	local v1457 = t127.find(v1456 and "yes" or "no")

	if v1457 then
		press(v1457)
		t127.count += 1
		t127.since = os.clock()
		t127.note = v1456 and "Said yes to a merge" or "Said no to a merge"
		t6.add(t127.note, "merge" .. t127.count)
	elseif os.clock() - t127.since > 1.5 then
		local CurrentCamera = workspace.CurrentCamera
		local ViewportSize = CurrentCamera and CurrentCamera.ViewportSize or Vector2.new(800, 600)

		t116.click(ViewportSize.X * 0.5, ViewportSize.Y * 0.35)
	end
end

local t128 = {
	note = "Off",
	MODES = {
		"My Lead",
		"My Whole Party"
	},
	items = function()
		local v1461 = t24.mod(t23.UITEM)
		local t129 = {}

		if not v1461 then
			return t129
		end

		for k, v in pairs(t25.bag()) do
			if type(k) == "string" then
				if (tonumber(v) or 0) > 0 then
					local ok, result = pcall(v1461.isHoldable, k)

					if ok and result then
						local ok2, result2 = pcall(v1461.boostsXp, k)
						local ok3, result3 = pcall(v1461.sharesXp, k)
						local v1471 = (ok2 and result2 and 2 or 0) + (ok3 and result3 and 1 or 0)

						if v1471 > 0 then
							table.insert(t129, {
								kind = k,
								score = v1471
							})
						end
					end
				end
			end
		end

		table.sort(t129, function(p231, p232)
			if p231.score == p232.score then
				return p231.kind < p232.kind
			end

			return p231.score > p232.score
		end)

		return t129
	end,
	of = function(p233)
		local UtilHeldItem = t24.mod("Shared/Utils/ItemUtils/UtilHeldItem")

		if UtilHeldItem then
			local ok, result = pcall(UtilHeldItem.getHeldItemKind, p233)

			if ok then
				return result
			end
		end

		local v1475 = t25.key(p233, "HeldItem")

		return type(v1475) == "string" and v1475 ~= "" and v1475 or nil
	end
}

do
	t128.step = function()
		local heldMode = spilled.t3.heldMode

		if heldMode ~= t128.MODES[1] and heldMode ~= t128.MODES[2] or t42.busy() then
			t128.note = "Off"

			return
		end

		local v1477 = t128.items()

		if #v1477 == 0 then
			t128.note = "No experience held items in your bag"

			return
		end

		for _, v in ipairs(t32.slots()) do
			if heldMode ~= t128.MODES[2] and v.slot ~= 1 or not v.id or t128.of(v.rec) or v31("held:" .. v.id, 0) then
				continue
			end

			local kind = v1477[1].kind
			local bagEquipHeldItem, v1482 = t24.req("BAG_EQUIP_HELD_ITEM", 8, v.id, kind)

			if bagEquipHeldItem == true then
				t128.note = "Gave " .. kind .. " to " .. v.name
				v33("held:" .. v.id, 20)
				t6.add(t128.note, "held")
				t25.bagCache = nil
			else
				t128.note = "Couldn't give " .. kind .. ": " .. tostring(v1482 or "unknown")
				v33("held:" .. v.id, 300)
			end

			return
		end

		t128.note = "Your Eleons are holding items"
	end
end

local t130 = {
	note = "Off",
	count = 0,
	names = function()
		local v1484 = t24.mod(t23.UITEM)
		local t131 = {}

		if v1484 then
			for k, v in pairs(t25.readBag()) do
				if type(k) == "string" then
					if (tonumber(v) or 0) > 0 then
						local ok, result = pcall(v1484.salvageAwardOf, k)

						if ok and type(result) == "string" and result ~= "" then
							table.insert(t131, k)
						end
					end
				end
			end
		end

		table.sort(t131)

		return t131
	end
}

do
	local function step()
		local salvageItems = type(spilled.t3.salvageItems) == "table" and spilled.t3.salvageItems or {}

		if next(salvageItems) == nil or t42.busy() then
			t130.note = "Off"

			return
		end

		local v1492 = v34(spilled.t3.salvageKeep, 0)
		local v1493 = t25.readBag()

		for k in pairs(salvageItems) do
			local v1495 = tonumber(v1493[k]) or 0

			if not (v1492 < v1495) or v31("salvage:" .. k, 0) then
				continue
			end

			local bagSalvageItem, v1497 = t24.req("BAG_SALVAGE_ITEM", 10, k)

			if bagSalvageItem == true then
				t130.count += 1
				t130.note = "Salvaged " .. k .. " (" .. v1495 - 1 .. " left)"
				t25.bagCache = nil
			else
				t130.note = "Couldn't salvage " .. k .. ": " .. tostring(v1497 or "unknown")
				v33("salvage:" .. k, 300)
			end

			return
		end

		t130.note = "Nothing left to salvage"
	end

	t130.step = step
end

local t132 = {
	note = "Off",
	bought = 0,
	PRICES = {
		[3] = 500,
		[4] = 2000,
		[5] = 4500,
		[6] = 8500
	},
	info = function()
		local v1499 = t25.get()
		local n36 = 0

		t25.each(v1499 and t25.key(v1499, "eleons"), function()
			n36 += 1
		end)

		local n37 = 0

		pcall(function()
			n37 = tonumber(t25.attr(t24.mod(t23.PSTATS).ADDITIONAL_STORAGE_BOXES)) or 0
		end)

		local v1502 = math.clamp(2 + math.floor(n37), 2, 30)

		return n36, v1502, v1502 * 30 + 6
	end
}

t132.price = function(p234)
	local EleonContainerUtil = t24.mod("Shared/Modules/Eleons/EleonContainerUtil")

	if EleonContainerUtil then
		local ok, result = pcall(EleonContainerUtil.findBoxCreditPrice, p234)

		if ok then
			return tonumber(result)
		end
	end

	return t132.PRICES[p234]
end
t132.step = function()
	local v1506, v1507, v1508 = t132.info()

	if v1506 == 0 then
		t132.note = "Checking..."

		return
	end

	t132.note = v1506 .. " of " .. v1508 .. " spots used (" .. v1507 .. " boxes)"

	if not spilled.v17("autoBuyBox") then
		return
	end

	local v1509 = t132.price(v1507 + 1)

	if not v1509 then
		t132.note ..= "\nNo more boxes can be bought with Credits"

		return
	end

	if v1506 < v1508 - 3 then
		return
	end

	if t89.money("Credits") - v34(spilled.t3.keepCredits, 0) < v1509 then
		t132.note ..= "\nNeed " .. v41(v1509) .. " Credits for the next box"

		return
	end

	if v31("buybox", 30) then
		return
	end

	local pcBuyBox, v1511 = t24.req("PC_BUY_BOX", 10, v1507 + 1)

	if pcBuyBox == true then
		t132.bought += 1
		t132.note = "Bought storage box " .. v1507 + 1 .. " for " .. v41(v1509) .. " Credits"
		t6.add(t132.note, "box")
		v28("Storage", t132.note, "Success")
	else
		t132.note ..= "\nCouldn't buy a box: " .. tostring(v1511 or "unknown")
		v33("buybox", 300)
	end
end
t74.astral = function()
	if not v263("autoAstralRewards") then
		return
	end

	local AstralCraftingRules = t24.mod("Shared/Modules/AstralCrafting/AstralCraftingRules")
	local v1513 = t25.get()

	if not AstralCraftingRules or not v1513 or type(AstralCraftingRules.Rewards) ~= "table" then
		return
	end

	local function v1514(p235)
		local t133 = {}

		t25.each(t25.key(v1513, p235), function(p236, p237)
			if type(p236) == "string" and p237 == true then
				t133[p236] = true
			end
		end)

		return t133
	end

	local v1516 = v1514("astralCraftingUnlocks")
	local v1517 = v1514("claimedAstralCraftingRewards")
	local ok, result = pcall(AstralCraftingRules.countUnlocked, v1516)

	if not ok then
		return
	end

	for _, reward in ipairs(AstralCraftingRules.Rewards) do
		if not (type(reward) ~= "table" or not reward.id or v1517[reward.id] or v31("astralreward:" .. tostring(reward.id), 0)) then
			local ok2, result2 = pcall(AstralCraftingRules.rewardProgress, reward, result, false)

			if ok2 and type(result2) == "table" and result2.claimable == true and result2.claimed ~= true then
				v33("astralreward:" .. tostring(reward.id), 60)

				if t24.req("ASTRAL_CLAIM_REWARD", 8, reward.id) == true then
					spilled.t2.astralRewards += 1
					t6.add("Claimed an Astral Form reward", "astralreward" .. tostring(reward.id))
					v28("Astral Forms", "Claimed a reward for unlocking " .. tostring(reward.target) .. " Astral Forms", "Success")
				end
			end
		end
	end
end

local t134

t134 = {
	note = "No goals set",
	step = function()
		local v1525 = v34(spilled.t3.stopAtLevel, 0)

		if v1525 <= 0 then
			t134.note = "No level goal set"

			return
		end

		local v1526 = t32.slots()[1]

		if not v1526 then
			return
		end

		t134.note = v1526.name .. " is level " .. v1526.level .. " of " .. v1525

		if (spilled.t3.fullFarm == true or spilled.v17("autoWild") or spilled.v17("autoRoam") or spilled.v17("autoApex")) and v1525 <= v1526.level and not v31("goal:level:" .. v1525, 600) then
			t17.stopFarm(v1526.name .. " reached level " .. v1526.level .. ", stopping the farm.")
		end
	end
}

local t135

t135 = {
	note = "Off",
	voted = {},
	used = {},
	votes = 0,
	ORDERS = {
		["Shiny Hunting"] = {
			Shiny = 100,
			Mythical = 80,
			Legendary = 70,
			Rare = 60,
			HiddenPassive = 50,
			Material = 30,
			Party = 25,
			Activation = 20,
			Merchant = 5
		},
		["Rare Hunting"] = {
			Mythical = 100,
			Legendary = 90,
			Rare = 80,
			Shiny = 70,
			HiddenPassive = 50,
			Material = 30,
			Party = 25,
			Activation = 20,
			Merchant = 5
		},
		["Materials And Items"] = {
			Material = 100,
			Activation = 70,
			Party = 60,
			Merchant = 50,
			Shiny = 40,
			Mythical = 35,
			Legendary = 30,
			Rare = 25,
			HiddenPassive = 20
		},
		["Stronger Party"] = {
			Party = 100,
			HiddenPassive = 80,
			Activation = 60,
			Shiny = 50,
			Mythical = 45,
			Legendary = 40,
			Rare = 35,
			Material = 30,
			Merchant = 5
		}
	},
	ORDER_NAMES = {
		"Shiny Hunting",
		"Rare Hunting",
		"Materials And Items",
		"Stronger Party"
	},
	hook = function()
		if t135.hooked then
			return
		end

		t135.hooked = t24.listen("ROUTE_RANK_STATE", function(p238)
			local snap = type(p238) == "table" and p238 or nil
			local now = os.clock()

			t135.snap = snap
			t135.at = now
		end)

		if t135.hooked then
			task.spawn(function()
				local routeRankStateRequest, v1531 = t24.req("ROUTE_RANK_STATE_REQUEST", 10)

				if type(routeRankStateRequest) == "table" then
					v1531 = routeRankStateRequest
				end

				if type(v1531) == "table" and t135.snap == nil then
					local now = os.clock()

					t135.snap = v1531
					t135.at = now
				end
			end)
		end
	end,
	cardKey = function(p239)
		if type(p239) ~= "table" then
			return nil
		end

		if type(p239.Card) == "table" then
			p239 = p239.Card
		end

		if p239.Kind == "Boost" then
			return p239.Boost, p239
		end

		return p239.Kind, p239
	end
}

do
	t135.pick = function(p240)
		local shinyHunting = t135.ORDERS[spilled.t3.survivalOrder] or t135.ORDERS["Shiny Hunting"]
		local v1534
		local v1535
		local v1536 = p240 or {}

		for _, v in pairs(v1536) do
			local v1539, v1540 = t135.cardKey(v)

			if v1539 and type(v1540 and (v1540.Id or v1540.CardId)) == "string" and v1540.CanApply ~= false then
				local v1541 = shinyHunting[v1539] or 1

				if not v1535 or v1535 < v1541 then
					v1534 = v1540
					v1535 = v1541
				end
			end
		end

		return v1534
	end
end

t135.step = function()
	if not v263("autoSurvivalCards") then
		t135.note = "Off"

		return
	end

	t135.hook()

	local snap = t135.snap

	if type(snap) ~= "table" or snap.Started ~= true then
		t135.note = "Waiting for a Route Survival run"

		return
	end

	t135.note = "Rank " .. tostring(snap.Rank or 0) .. " (" .. tostring(snap.Points or 0) .. "/" .. tostring(snap.PointsNeeded or "?") .. " points), cards in " .. tostring(snap.RanksUntilCards or "?") .. " ranks"

	local Vote = snap.Vote

	if not (type(Vote) ~= "table" or type(Vote.PullId) ~= "string" or t135.voted[Vote.PullId]) then
		local Votes = type(Vote.Votes) == "table" and Vote.Votes or {}
		local u1545 = Votes[tostring(spilled.LocalPlayer.UserId)]

		if u1545 == nil then
			pcall(function()
				u1545 = Votes[tostring(spilled.LocalPlayer.User)]
			end)
		end

		if u1545 ~= nil then
			t135.voted[Vote.PullId] = true

			return
		end

		local v1546 = t135.pick(Vote.Options)

		if v1546 then
			t135.voted[Vote.PullId] = true

			local routeRankVoteRequest, v1548 = t24.req("ROUTE_RANK_VOTE_REQUEST", 8, {
				PullId = Vote.PullId,
				CardId = v1546.Id or v1546.CardId
			})

			if routeRankVoteRequest == true then
				t135.votes += 1
				t135.last = tostring(v1546.Title or v1546.Boost or v1546.Kind)
				t6.add("Survival card: " .. t135.last, "surv" .. Vote.PullId)
			else
				t135.note = "Couldn't pick a card: " .. tostring(v1548 or "unknown")
				task.delay(5, function()
					t135.voted[Vote.PullId] = nil
				end)
			end

			return
		end
	end

	local PendingActivation = snap.PendingActivation

	if type(PendingActivation) ~= "table" and type(snap.PendingActivations) == "table" then
		PendingActivation = snap.PendingActivations[1]
	end

	if not (type(PendingActivation) ~= "table" or type(PendingActivation.ActivationId) ~= "string" or t135.used[PendingActivation.ActivationId] or t42.busy()) then
		local id

		if PendingActivation.RequiresEleon == true then
			for _, v in ipairs(t32.slots()) do
				if not v.fainted and v.id then
					id = v.id

					break
				end
			end

			if not id then
				return
			end
		end

		t135.used[PendingActivation.ActivationId] = true

		if t24.req("ROUTE_RANK_ACTIVATION_REQUEST", 8, {
			Action = "UseNow",
			ActivationId = PendingActivation.ActivationId,
			EleonId = id
		}) == true then
			t6.add("Used a Survival item card", "survuse" .. PendingActivation.ActivationId)
		end
	end
end

do
	t135.text = function()
		local note = t135.note
		local votes = t135.votes
		local last = t135.last

		return note .. "\nCards Picked: " .. votes .. (last and "\nLast Card: " .. t135.last or "")
	end
end

local t136

t136 = {
	note = "Off",
	readied = 0,
	hook = function()
		if t136.hooked then
			return
		end

		t136.hooked = t24.listen("GYM_VERSUS_START", function(p241)
			if not spilled.v17("autoGymReady") then
				return
			end

			t136.note = "Gym battle found, getting ready"
			task.delay(1.2, function()
				if not spilled.v17("autoGymReady") then
					return
				end

				local gymVersusReady, v1558 = t24.req("GYM_VERSUS_READY", 10)

				if gymVersusReady == true then
					t136.readied += 1
					t136.note = "Ready for the gym battle"
					t6.add("Readied up for a gym battle", "gym" .. tostring(p241) .. t136.readied)
				else
					t136.note = "Couldn't ready up: " .. tostring(v1558 or "unknown")
				end
			end)
		end)
	end
}
t136.step = function()
	if spilled.v17("autoGymReady") then
		t136.hook()

		if t136.note == "Off" then
			t136.note = "Waiting for a gym battle"
		end
	else
		t136.note = "Off"
	end
end

local t137

t137 = {
	note = "Off",
	rolls = 0,
	locks = 0,
	MODES = {
		"My Lead",
		"My Whole Party"
	},
	read = function(p242)
		local v1560 = t25.key(p242.rec, "SP")
		local v1561 = tonumber(t25.key(p242.rec, "SpLockMask")) or 0
		local t138 = {}
		local t139 = {}
		local n38 = 0

		for i, v in ipairs(t93.ORDER) do
			t138[i] = t93.read(v1560, v, i)
			t139[i] = bit32.extract(v1561, i - 1) == 1

			if t139[i] then
				n38 += 1
			end
		end

		return t138, t139, n38, v1561
	end,
	step = function()
		local spRerollMode = spilled.t3.spRerollMode

		if spRerollMode ~= t137.MODES[1] and spRerollMode ~= t137.MODES[2] or t42.busy() then
			t137.note = "Off"

			return
		end

		if v31("spreroll", 0) then
			return
		end

		if v34(spilled.t3.spRerollCap, 10) <= t137.rolls then
			t137.note = "Used " .. t137.rolls .. " rerolls, your limit for this session"

			return
		end

		local v1568 = v34(spilled.t3.spTarget, 25)
		local v1569 = t25.readBag()
		local v1570 = tonumber(v1569["Fortune Stars"]) or 0
		local v1571 = tonumber(v1569["Locked Stars"]) or 0

		for _, v in ipairs(t32.slots()) do
			if spRerollMode ~= t137.MODES[2] and v.slot ~= 1 or not v.id then
				continue
			end

			local v1574, v1575, v1576, v1577 = t137.read(v)

			if spilled.v17("spUseLocks") and v1571 > 0 then
				for i = 1, #t93.ORDER do
					if v1575[i] or not (v1568 <= v1574[i]) or not (v1576 + 1 < #t93.ORDER) then
						continue
					end

					local pcSetEleonSpLock, v1580 = t24.req("PC_SET_ELEON_SP_LOCK", 8, v.id, i, true)

					if pcSetEleonSpLock == true then
						t137.locks += 1
						t137.note = "Locked " .. v.name .. "'s " .. t93.ORDER[i] .. " (" .. v1574[i] .. ")"
						t6.add(t137.note, "splock")
						v33("spreroll", 1.5)
					else
						t137.note = "Couldn't lock a stat: " .. tostring(v1580 or "unknown")
						v33("spreroll", 60)
					end

					return
				end
			end

			local v1581

			for i = 1, #t93.ORDER do
				if not v1575[i] and v1574[i] < v1568 then
					v1581 = v1581 or i
				end
			end

			if not v1581 then
				continue
			end

			if v1570 < 1 then
				t137.note = "Out of Fortune Stars (" .. v.name .. " still has stats under " .. v1568 .. ")"

				return
			end

			local pcRerollEleonSp, v1584 = t24.req("PC_REROLL_ELEON_SP", 10, v.id, v1577)

			if pcRerollEleonSp == true then
				t137.rolls += 1
				t137.note = "Rerolled " .. v.name .. "'s stats (" .. t137.rolls .. " this session)"
				t6.add(t137.note, "sproll" .. t137.rolls)
				v33("spreroll", 1.5)
			else
				t137.note = "Couldn't reroll: " .. tostring(v1584 or "unknown") .. ". You may need to stand at the stat reroll station."
				v33("spreroll", 120)
			end

			return
		end

		t137.note = "Every picked Eleon has all stats at " .. v1568 .. " or higher"
	end,
	text = function()
		local v1585 = t32.slots()[1]
		local s3 = ""

		if v1585 then
			local v1587, v1588 = t137.read(v1585)
			local t140 = {}

			for i, v in ipairs(t93.ORDER) do
				table.insert(t140, v .. " " .. v1587[i] .. (v1588[i] and "*" or ""))
			end

			s3 = "\n" .. v1585.name .. ": " .. table.concat(t140, ", ")
		end

		local v1592 = t25.bag()

		return t137.note .. s3 .. "\nFortune Stars: " .. (tonumber(v1592["Fortune Stars"]) or 0) .. " | Locked Stars: " .. (tonumber(v1592["Locked Stars"]) or 0) .. "\nRerolls: " .. t137.rolls .. " | Locks: " .. t137.locks
	end
}

local t141

do
	t141 = {
		note = "Off",
		swaps = 0,
		score = function(p243, p244)
			local v1594 = t42.skill(p243)

			if not v1594 then
				return 0, nil
			end

			local v1595 = tonumber(v1594.power) or 0

			if v1594.categoryName == "Status" or v1595 <= 0 then
				return 5, v1594.typeName
			end

			local v1596 = v1595 * (math.clamp(tonumber(v1594.accuracy) or 100, 1, 100) / 100) * math.max(1, tonumber(v1594.hitTimes) or 1)
			local v1597 = t28.types(p244)

			if v1594.typeName and table.find(v1597, v1594.typeName) then
				v1596 *= 1.5
			end

			local v1598 = t28.find(p244) or {}
			local v1599 = tonumber(v1598.baseATK) or 0
			local v1600 = tonumber(v1598.baseMATK) or 0

			if v1599 > 0 and v1600 > 0 then
				v1596 *= 0.6 + 0.4 * ((v1594.categoryName == "Special" and v1600 or v1599) / math.max(v1599, v1600))
			end

			if (tonumber(v1594.priority) or 0) > 0 then
				v1596 *= 1.1
			end

			return v1596, v1594.typeName
		end
	}
end

local function plan(p245)
	local t142 = {}
	local t143 = {}

	t25.each(t25.key(p245.rec, "Skills"), function(p246, p247)
		local v1604 = (type(p247) == "table" or type(p247) == "userdata") and t25.key(p247, "Name") or nil

		if type(v1604) == "string" then
			table.insert(t142, {
				name = v1604,
				slot = tonumber(p246)
			})
			t143[v1604] = true
		end
	end)

	local t144 = {}

	for _, v in ipairs(t142) do
		table.insert(t144, v.name)
	end

	t25.each(t25.key(p245.rec, "MemorizedSkillUses"), function(p248)
		if not (type(p248) ~= "string" or t143[p248]) then
			t143[p248] = true
			table.insert(t144, p248)
		end
	end)

	local t145 = {}

	for _, v in ipairs(t144) do
		local v1611, v1612 = t141.score(v, p245.species)

		table.insert(t145, {
			name = v,
			score = v1611,
			type = v1612
		})
	end

	local t146 = {}
	local t147 = {}
	local n39 = 0

	while n39 < 4 and #t145 > 0 do
		n39 += 1

		local v1616
		local v1617

		for i, v in ipairs(t145) do
			local v1620 = v.score * (v.type and t147[v.type] and 0.8 or 1)

			if not v1617 or v1617 < v1620 then
				v1616 = i
				v1617 = v1620
			end
		end

		local v1621 = table.remove(t145, v1616)

		t146[v1621.name] = v1621.score

		if v1621.type then
			t147[v1621.type] = true
		end
	end

	return t142, t146
end

t141.plan = plan

do
	t141.step = function()
		if not spilled.v17("autoBestMoves") or t42.busy() then
			t141.note = "Off"

			return
		end

		if v31("moves", 0) then
			return
		end

		for _, v in ipairs(t32.slots()) do
			if not v.id then
				continue
			end

			local v1624, v1625 = t141.plan(v)
			local v1626
			local v1627

			for k, v2 in pairs(v1625) do
				local v1630 = false

				for _, v3 in ipairs(v1624) do
					if v3.name == k then
						v1630 = true
					end
				end

				if not (v1630 or v31("moves:" .. v.id .. ":" .. k, 0) or not (not v1627 or v1627 < v2)) then
					v1626 = k
					v1627 = v2
				end
			end

			if not v1626 then
				continue
			end

			local s4 = ""
			local v1634
			local slot

			if #v1624 >= 4 then
				for i, v2 in ipairs(v1624) do
					if not v1625[v2.name] then
						local v1638 = t141.score(v2.name, v.species)

						if not v1634 or v1638 < v1634 then
							s4 = v2.name
							slot = v2.slot or i
							v1634 = v1638
						end
					end
				end
			end

			if not (#v1624 < 4) and s4 == "" then
				continue
			end

			v33("moves:" .. v.id .. ":" .. v1626, 60)

			local pcSwapSkill, v1640 = t24.req("PC_SWAP_SKILL", 8, v.id, s4, v1626, slot)

			if pcSwapSkill == true or pcSwapSkill == nil then
				t141.swaps += 1
				t141.note = v.name .. " now uses " .. v1626 .. (s4 ~= "" and " instead of " .. s4 or "")
				t6.add(t141.note, "moves" .. t141.swaps)
				v33("moves", 3)
			else
				t141.note = "Couldn't change moves: " .. tostring(v1640 or "unknown")
				v33("moves", 120)
			end

			return
		end

		t141.note = "Your party is using its best moves"
	end
end

local t148

t148 = {
	note = "Off",
	skipped = 0,
	hooked = {},
	olds = {},
	active = function()
		return spilled.t2.alive and v263("noCutscenes")
	end,
	hook = function(p249, p250, p251)
		local v1642 = p249 .. "." .. p250

		if t148.hooked[v1642] ~= nil then
			return t148.hooked[v1642]
		end

		local hookfunction_ = hookfunction or hookfunc or replaceclosure

		if type(hookfunction_) ~= "function" then
			t148.hooked[v1642] = false

			return false
		end

		local v1644 = t24.mod(p249, 0)

		if not v1644 or type(v1644[p250]) ~= "function" then
			return false
		end

		local u1645
		local ok = pcall(function()
			u1645 = hookfunction_(v1644[p250], p251(function(...)
				return u1645(...)
			end))
		end)

		t148.hooked[v1642] = ok and type(u1645) == "function"

		return t148.hooked[v1642]
	end
}
t116.hookAdvance = function()
	t116.canHook = t148.hook("Client/Systems/Dialogue/DialogueAdvanceInput", "connect", function(p252)
		local function v1647(p253, p254, ...)
			local v1648 = p252(p253, p254, ...)

			if type(p253) ~= "function" then
				return v1648
			end

			local t149 = {
				fn = p253,
				at = os.clock()
			}

			t116.advancers[t149] = true

			local function v1650(...)
				t116.advancers[t149] = nil

				if type(v1648) == "function" then
					return v1648(...)
				end

				return nil
			end

			return v1650
		end

		return v1647
	end)
end
t116.hosts = setmetatable({}, {
	__mode = "k"
})
t116.POS = {
	"accept",
	"yes",
	"sure",
	"ok",
	"okay",
	"let's go",
	"lets go",
	"ready",
	"i'm ready",
	"battle",
	"fight",
	"continue",
	"next",
	"start",
	"of course",
	"alright",
	"got it"
}
t116.EXIT = {
	"close",
	"bye",
	"goodbye",
	"leave",
	"no thanks",
	"not now",
	"nevermind",
	"never mind",
	"later",
	"maybe later",
	"exit"
}
t116.hookHosts = function()
	t116.canHostHook = t148.hook("Client/Systems/Dialogue/DialogueHost", "new", function(p255)
		local function v1651(...)
			local v1652 = p255(...)

			if type(v1652) == "table" then
				t116.hosts[v1652] = {
					at = os.clock()
				}
			end

			return v1652
		end

		return v1651
	end)
end
t116.pickChoice = function(p256)
	local function v1653(p257, p258)
		for _, v in ipairs(p257) do
			if p258 == v or p258:find("^" .. v:gsub("%p", "%%%0")) then
				return true
			end
		end

		return false
	end

	for i, v in ipairs(p256) do
		if not v1653(t116.POS, v) then
			continue
		end

		return i
	end

	if #p256 == 1 then
		return 1
	end

	for i, v in ipairs(p256) do
		if not v1653(t116.EXIT, v) then
			continue
		end

		return i
	end

	return 1
end
t116.choices = function()
	local GameplayControls = t24.mod("Client/UI/GameplayControls")

	if GameplayControls then
		local ok, result = pcall(GameplayControls.isHeldFor, GameplayControls.EVOLUTION)

		if ok and result then
			return
		end
	end

	local Fusion = t24.mod("Framework/Helpers/Utils/UtilFusion/Fusion", 0)

	for k, host in pairs(t116.hosts) do
		if k._destroyed then
			t116.hosts[k] = nil
		else
			local _choiceIds = k._choiceIds

			if type(_choiceIds) == "table" and #_choiceIds > 0 and k._onChoose ~= nil then
				host.seen = host.seen or os.clock()

				if os.clock() - host.seen > 0.8 then
					host.seen = nil

					local v1667

					if Fusion and k._options then
						local ok, result = pcall(Fusion.peek, k._options)

						v1667 = ok and type(result) == "table" and result or nil
					end

					local t150 = {}

					for i, _choiceId in ipairs(_choiceIds) do
						t150[i] = tostring(v1667 and v1667[i] or _choiceId):gsub("<[^>]->", ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
					end

					local v1673 = t116.pickChoice(t150)

					if v1673 then
						pcall(k._choose, k, v1673)
						t6.add("Picked dialogue choice: " .. t150[v1673], "choice" .. tostring(os.clock()))
					end
				end
			else
				host.seen = nil
			end
		end
	end
end

do
	t148.step = function()
		if not v263("noCutscenes") then
			t148.note = "Off"

			return
		end

		local CutsceneSkip = t148.hook("Client/Systems/Dialogue/CutsceneSkip", "mount", function(p259)
			local function v1675(p260, ...)
				local v1676 = p259(p260, ...)

				if t148.active() and type(p260) == "table" and type(p260.onSkip) == "function" then
					task.delay(0.3, function()
						if t148.active() then
							t148.skipped += 1
							t6.add("Skipped a cutscene", "cut" .. t148.skipped)
							pcall(p260.onSkip)
						end
					end)
				end

				return v1676
			end

			return v1675
		end)
		local EncounterCutscene = t148.hook("Client/Systems/Battle/World/EncounterCutscene", "playAsync", function(p261)
			local function v1678(...)
				if not t148.active() then
					return p261(...)
				end

				t148.skipped += 1

				return false
			end

			return v1678
		end)

		if CutsceneSkip or EncounterCutscene then
			t148.note = "Skipping cutscenes instantly"
		elseif t148.hooked["Client/Systems/Dialogue/CutsceneSkip.mount"] == false then
			t148.note = "Your executor can't skip instantly, pressing Skip for you instead"
		else
			t148.note = "Getting ready..."
		end
	end
end

t148.text = function()
	return t148.note .. "\nCutscenes Skipped: " .. t148.skipped
end

local t151

t151 = {
	note = "Off",
	key = nil,
	since = 0,
	done = 0,
	wanted = function()
		return spilled.v17("autoStory") or spilled.t3.fullFarm == true
	end,
	target = function()
		local QuestMarkers = t24.mod("Client/Systems/Quests/QuestMarkers", 0)

		if not QuestMarkers then
			return nil
		end

		local ok, result = pcall(QuestMarkers.listTargets)

		if not ok or type(result) ~= "table" then
			return nil
		end

		local v1683 = v46()
		local Position = v1683 and v1683.Position or Vector3.zero
		local t152
		local v1686

		for _, v in pairs(result) do
			local Adornee = type(v) == "table" and v.Adornee

			if typeof(Adornee) == "Instance" and Adornee.Parent then
				local ok2, result2 = pcall(function()
					return Adornee:GetPivot()
				end)

				if ok2 and result2 then
					local v1692 = type(v.Marker) == "table" and v.Marker.story == true
					local v1693 = (result2.Position - Position).Magnitude - (v1692 and 100000 or 0)

					if not v1686 or v1693 < v1686 then
						local Marker = type(v.Marker) == "table" and v.Marker or {}

						t152 = {
							key = tostring(v.Key),
							label = tostring(v.Label or "Quest"),
							adornee = Adornee,
							pos = result2.Position,
							story = v1692,
							kind = Marker.kind,
							mapName = Marker.kind == "map" and Marker.name or nil,
							npcName = Marker.kind == "npc" and Marker.name or nil
						}
						v1686 = v1693
					end
				end
			end
		end

		return t152
	end,
	talkPart = function(p262)
		local NpcTalkPrompts = workspace:FindFirstChild("NpcTalkPrompts")

		if not NpcTalkPrompts then
			return nil
		end

		local npcName = p262.npcName

		if npcName then
			npcName = tostring(p262.npcName):lower()
		end

		npcName = npcName or nil

		local v1697
		local v1698

		for _, child in ipairs(NpcTalkPrompts:GetChildren()) do
			if not child:IsA("BasePart") then
				continue
			end

			local ProximityPrompt = child:FindFirstChildWhichIsA("ProximityPrompt")

			if not ProximityPrompt or not ProximityPrompt.Enabled then
				continue
			end

			local v1702 = tostring(child:GetAttribute("NPC_ID") or ""):lower()

			if npcName and v1702 == npcName then
				return child, ProximityPrompt
			end

			local Magnitude = (child.Position - p262.pos).Magnitude

			if Magnitude < 40 and (not v1698 or Magnitude < v1698) then
				v1697 = child
				v1698 = Magnitude
			end
		end

		if v1697 then
			return v1697, v1697:FindFirstChildWhichIsA("ProximityPrompt")
		end

		return nil
	end,
	prompt = function(p263)
		local v1704 = v46()

		if not v1704 then
			return false
		end

		local u1705
		local u1706

		local function v1707(p264)
			if p264:IsA("ProximityPrompt") then
				if p264.Enabled then
					local v1708 = t36.posOf(p264.Parent)

					if v1708 then
						local Magnitude = (v1708 - v1704.Position).Magnitude

						if Magnitude < 16 and (not u1706 or Magnitude < u1706) and not v31("storyprompt:" .. p264:GetFullName(), 0) then
							u1705 = p264
							u1706 = Magnitude
						end
					end
				end
			end
		end

		local v1710, v1711 = t151.talkPart(p263)

		if v1710 and v1711 and (v1710.Position - v1704.Position).Magnitude < 14 and not v31("storyprompt:" .. v1711:GetFullName(), 0) then
			v33("storyprompt:" .. v1711:GetFullName(), 4)
			t36.prompt(v1711)

			return true
		end

		for _, descendant in ipairs(p263.adornee:GetDescendants()) do
			v1707(descendant)
		end

		if not u1705 then
			local overlapParams = OverlapParams.new()
			local ok, result = pcall(function()
				return workspace:GetPartBoundsInRadius(v1704.Position, 16, overlapParams)
			end)

			if ok then
				local t153 = {}

				for _, v in ipairs(result) do
					for _, child in ipairs(v:GetChildren()) do
						if not t153[child] then
							t153[child] = true
							v1707(child)
						end
					end
				end
			end
		end

		if not u1705 then
			return false
		end

		v33("storyprompt:" .. u1705:GetFullName(), 4)
		t36.prompt(u1705)

		return true
	end,
	playerLevel = function()
		local v1722 = t24.mod(t23.PSTATS)

		return tonumber(t25.attr(v1722 and v1722.LEVEL or "Level")) or tonumber(t25.attr("Level")) or 0
	end
}
t151.levelGoal = function()
	if t151.sticky and t151.sticky <= t151.playerLevel() then
		t151.sticky = nil
	end

	if t151.goalAt and os.clock() - t151.goalAt < 5 then
		return t151.goal or t151.sticky
	end

	t151.goalAt = os.clock()
	t151.goal = nil

	local PlayerGui = spilled.LocalPlayer:FindFirstChildOfClass("PlayerGui")

	if not PlayerGui then
		return nil
	end

	for _, descendant in ipairs(PlayerGui:GetDescendants()) do
		if descendant:IsA("TextLabel") and descendant.Visible then
			local v1726 = descendant.Text:gsub("<[^>]->", ""):lower()
			local match = v1726:match("reach%s+level%s+(%d+)") or v1726:match("reach%s+lv%.?%s*(%d+)") or v1726:match("reach%s+trainer%s+level%s+(%d+)") or v1726:match("level%s+%d+%s*/%s*(%d+)%s+required") or v1726:match("level%s+(%d+)%s+required")

			if match then
				local LayerCollector = descendant:FindFirstAncestorOfClass("LayerCollector")

				if not LayerCollector or not t20.hubGuis or not t20.hubGuis[LayerCollector] then
					t151.goal = math.max(t151.goal or 0, tonumber(match))
				end
			end
		end
	end

	local v1729 = tonumber(t151.goal)

	if v1729 and t151.playerLevel() < v1729 then
		t151.sticky = math.max(t151.sticky or 0, v1729)
	end

	return t151.goal or t151.sticky
end
t151.noteRefusal = function(p265)
	local match = tostring(p265 or ""):lower():match("level%s*(%d+)")

	if match and t151.playerLevel() < tonumber(match) then
		t151.sticky = math.max(t151.sticky or 0, tonumber(match))
		t6.add("That place needs player level " .. match .. ", farming levels first", "lvlneed" .. match)
	end
end
t54.lobbyTarget = function()
	if not t151.wanted() then
		return nil
	end

	local v1731 = t151.levelGoal()
	local v1732 = t151.playerLevel()

	if v1731 then
		if v1732 > 0 and v1732 < v1731 then
			return nil
		end
	end

	local v1733 = t151.target()

	if v1733 and v1733.mapName and not t36.isBlocked(v1733.pos, 60) then
		return v1733.mapName
	end

	return nil
end
t151.mover = function()
	if not t151.wanted() then
		t151.note = "Off"

		return false
	end

	local v1734 = t151.levelGoal()

	if v1734 then
		local v1735 = t151.playerLevel()

		if v1735 > 0 and v1735 < v1734 then
			t151.note = "Leveling up to player level " .. v1734 .. " (now " .. v1735 .. "), farming battles"

			return false
		end
	end

	local v1736 = t151.target()

	if not v1736 then
		t151.note = "No quest marker right now"

		return false
	end

	if t151.key ~= v1736.key then
		t151.lossBase = spilled.t2.losses
		t151.pauseUntil = nil
		t151.travelClicks = 0

		if t151.key ~= nil then
			t151.done += 1
			t6.add("Story step finished", "story" .. t151.done)
		end

		local key = v1736.key
		local now = os.clock()

		t151.key = key
		t151.since = now
	end

	if (t151.lossBase or spilled.t2.losses) < spilled.t2.losses then
		t151.lossBase = spilled.t2.losses
		t151.pauseUntil = os.clock() + 600
		t6.add("Lost a battle on a story step, leveling up for 10 minutes first", "storypause")
	end

	if t151.pauseUntil and os.clock() < t151.pauseUntil then
		t151.note = "Leveling up before: " .. v1736.label .. " (" .. math.ceil((t151.pauseUntil - os.clock()) / 60) .. " min left)"

		return false
	end

	local v1739 = v46()
	local v1740 = v48()

	if not v1739 or not v1740 then
		return false
	end

	if t36.isBlocked(v1736.pos, 60) then
		t151.note = "The game won't let me reach: " .. v1736.label .. " yet, farming battles instead"

		return false
	end

	if v1736.mapName and t151.travelTo(v1736.mapName) then
		return true
	end

	local v1741 = t151.talkPart(v1736)

	if v1741 then
		v1736.pos = v1741.Position
	end

	local Magnitude = (v1736.pos - v1739.Position).Magnitude

	if Magnitude > 10 then
		t151.note = "Going to: " .. v1736.label .. " (" .. math.floor(Magnitude) .. "m)"
		t36.to(v1736.pos + Vector3.new(0, 3, 0), 6)

		return true
	end

	if t151.action(v1736.label, v1736) then
		return true
	end

	if t151.prompt(v1736) then
		t151.note = "Interacting: " .. v1736.label

		return true
	end

	t151.note = "At: " .. v1736.label .. (os.clock() - t151.since > 30 and " (this step may need a battle or an item)" or "")

	if not v31("storywalk", 1.5) then
		pcall(function()
			v1740:MoveTo(v1736.pos + Vector3.new(math.random(-5, 5), 0, math.random(-5, 5)))
		end)
	end

	if not (os.clock() - t151.since > 30) then
		return true
	end

	return false
end

do
	local function v1743(p266)
		return (tostring(p266 or ""):lower():gsub("[^%w]", ""))
	end

	t151.findOffer = function(p267, p268)
		local v1744 = v1743(p268)

		if v1744 == "" then
			return nil
		end

		local v1745

		for _, v in ipairs(t15.load(p267)) do
			local v1748 = v1743(v.award)

			if v1748 == v1744 then
				return v
			end

			if not v1745 and (v1748:find(v1744, 1, true) or v1744:find(v1748, 1, true)) then
				v1745 = v
			end
		end

		return v1745
	end
	t151.closeButton = function()
		local PlayerGui = spilled.LocalPlayer:FindFirstChildOfClass("PlayerGui")

		if not PlayerGui then
			return nil
		end

		for _, descendant in ipairs(PlayerGui:GetDescendants()) do
			if not descendant:IsA("GuiButton") or not (descendant.AbsoluteSize.X > 0) then
				continue
			end

			local ScreenGui = descendant:FindFirstAncestorOfClass("ScreenGui")
			local v1753 = ScreenGui and ScreenGui.Name:lower() or ""

			if v1753:find("nucleus") or v1753:find("neox") or v1753:find("hub") or ScreenGui and t20.hubGuis and t20.hubGuis[ScreenGui] then
				continue
			end

			local v1754 = v1432(descendant)
			local v1755 = descendant.Name:lower()

			if (v1754 == "exit" or v1754 == "close" or v1755 == "exit" or v1755 == "exitbutton" or v1755 == "close" or v1755 == "closebutton") and v1430(descendant) then
				return descendant
			end
		end

		return nil
	end
	t151.travelTo = function(p269)
		if type(p269) ~= "string" or p269 == "" or p269 == t25.map() or t42.busy() then
			return false
		end

		if os.clock() - (t151.travelFailAt or -100) < 20 then
			return false
		end

		if v31("storytravel", 25) then
			t151.note = "Travelling to " .. t25.mapLabel(p269) .. "..."

			return true
		end

		t151.note = "Travelling to " .. t25.mapLabel(p269) .. " for the story"
		t6.add(t151.note, "storytravel")
		t13.save()

		local v1756, v1757 = t12.to(p269)

		if v1756 == true then
			return true
		end

		local v1758 = t25.mapLabel(p269)

		t151.note = "Couldn't travel to " .. v1758 .. ": " .. tostring(v1757 or "unknown")
		t6.add(t151.note, "storytravelfail")
		t151.travelFailAt = os.clock()
		t151.noteRefusal(v1757)

		return false
	end
	t151.action = function(p270, p271)
		if p271 and p271.mapName and t151.travelTo(p271.mapName) then
			return true
		end

		local v1759 = tostring(p270 or ""):lower()
		local match = v1759:match("craft%s+an?%s+(.+)") or v1759:match("craft%s+(.+)")

		if match and not v31("storycraft", 6) then
			local Crafting = t151.findOffer("Crafting", match)

			if Crafting then
				local v1762, v1763 = t15.has(Crafting.price, 0)

				if not v1762 then
					t151.note = "Need more " .. tostring(v1763) .. " to craft " .. Crafting.award

					return false
				end

				local Crafting2, v1765 = t15.buy("Crafting", Crafting)

				if Crafting2 == true then
					spilled.t2.crafted += 1
					t151.note = "Crafted " .. Crafting.award .. " for the story"
					t6.add(t151.note, "storycraft")
					t25.bagCache = nil
				else
					t151.note = "Couldn't craft " .. Crafting.award .. ": " .. tostring(v1765 or "unknown")
				end

				return true
			end
		end

		local match2 = v1759:match("travel%s+to%s+(.+)") or v1759:match("go%s+to%s+(.+)") or v1759:match("head%s+to%s+(.+)") or v1759:match("return%s+to%s+(.+)")

		if match2 and not t42.busy() then
			local PlayerGui = spilled.LocalPlayer:FindFirstChildOfClass("PlayerGui")

			t151.travelClicks = t151.travelClicks or 0

			if PlayerGui and t151.travelClicks < 2 and not v31("storytravelclick", 6) then
				for _, descendant in ipairs(PlayerGui:GetDescendants()) do
					if not descendant:IsA("GuiButton") or not (descendant.AbsoluteSize.X > 0) then
						continue
					end

					if not v1432(descendant):find("^travel") or not v1430(descendant) then
						continue
					end

					v33("storytravelclick", 6)
					t151.travelClicks += 1
					t13.save()
					press(descendant)
					t151.note = "Pressed Travel for the story"
					t6.add(t151.note, "storytravelclick")

					return true
				end
			end

			t12.routes()

			local v1770 = v1743(match2)
			local v1771

			for k, v in pairs(t12.byLabel) do
				if v1743(k) == v1770 or v1743(t25.mapLabel(v)) == v1770 or v1743(v) == v1770 then
					v1771 = v
				end
			end

			if not v1771 then
				for k, v in pairs(t12.byLabel) do
					local v1776 = v1743(k)

					if #v1770 >= 4 and (v1776:find(v1770, 1, true) or v1770:find(v1776, 1, true)) then
						v1771 = v
					end
				end
			end

			if v1771 and v1771 ~= t25.map() then
				if v31("storytravel", 30) then
					t151.note = "Travelling to " .. t25.mapLabel(v1771) .. "..."

					return true
				end

				t151.note = "Travelling to " .. t25.mapLabel(v1771) .. " for the story"
				t6.add(t151.note, "storytravel")
				t13.save()

				local v1777, v1778 = t12.to(v1771)

				if v1777 ~= true then
					t151.note = "Couldn't travel to " .. t25.mapLabel(v1771) .. ": " .. tostring(v1778 or "unknown")
					t6.add(t151.note, "storytravelfail")
					v33("storytravel", 20)
				end

				return true
			end
		end

		local match3 = v1759:match("buy%s+an?%s+(.+)") or v1759:match("buy%s+(.+)")

		if match3 and not v31("storybuy", 6) then
			local RegularShop = t151.findOffer("RegularShop", match3)

			if RegularShop and t15.has(RegularShop.price, 0) then
				if t15.buy("RegularShop", RegularShop) == true then
					t151.note = "Bought " .. RegularShop.award .. " for the story"
					t6.add(t151.note, "storybuy")
					t25.bagCache = nil
				end

				return true
			end
		end

		return false
	end
end

t151.unstick = function()
	if not (t151.wanted() or spilled.t3.fullFarm == true) then
		t151.busySince = nil

		return
	end

	if t73.blocked() ~= "the game is busy" then
		t151.busySince = nil

		return
	end

	t151.busySince = t151.busySince or os.clock()

	local v1781 = os.clock() - t151.busySince

	if v1781 < 1.5 then
		return
	end

	if t151.wanted() then
		local v1782 = t151.target()

		if v1782 and t151.action(v1782.label, v1782) then
			return
		end
	end

	if t126.press and not v31("popup", 0) and t126.press() then
		return
	end

	if v1781 > 4 then
		if not (tostring(t151.note):find("Travel") or v31("closemenu", 3)) then
			local v1783 = t151.closeButton()

			if v1783 then
				press(v1783)
				t6.add("Closed a menu that was blocking the farm", "closemenu")
			end
		end
	end
end
t126.WORDS = {
	accept = 1,
	claim = 1,
	["claim all"] = 1,
	collect = 1,
	["collect all"] = 1,
	ok = 2,
	okay = 2,
	["continue"] = 2,
	next = 2,
	done = 2,
	["got it"] = 2,
	["tap to continue"] = 2,
	["no thanks"] = 3,
	["no, thanks"] = 3,
	decline = 3,
	["give up"] = 3,
	close = 4
}
t126.find = function()
	local PlayerGui = spilled.LocalPlayer:FindFirstChildOfClass("PlayerGui")

	if not PlayerGui then
		return nil
	end

	local v1785
	local Name
	local v1787

	for _, descendant in ipairs(PlayerGui:GetDescendants()) do
		if descendant:IsA("GuiButton") and descendant.AbsoluteSize.X > 0 then
			local ScreenGui = descendant:FindFirstAncestorOfClass("ScreenGui")

			if ScreenGui and (not t20.hubGuis or not t20.hubGuis[ScreenGui]) and ScreenGui.Enabled then
				local v1791 = v1432(descendant)
				local v1792 = t126.WORDS[v1791] or descendant.Name == "Accept" and 1 or descendant.Name == "Ok" and 2 or nil

				if v1792 and (not v1787 or v1792 < v1787) and v1430(descendant) then
					Name = v1791 ~= "" and v1791 or descendant.Name
					v1785 = descendant
					v1787 = v1792
				end
			end
		end
	end

	return v1785, Name
end
t126.press = function()
	local v1793, v1794 = t126.find()

	if not v1793 then
		return false
	end

	v33("popup", 1.5)
	t126.pressed += 1
	press(v1793)
	t6.add("Pressed " .. tostring(v1794) .. " on a popup", "popup" .. t126.pressed)

	return true
end
t126.step = function()
	if spilled.t3.fullFarm ~= true and not (spilled.v17("autoWild") or spilled.v17("autoStory") or v263("autoSkipDialog")) then
		return
	end

	if v31("popup", 0) then
		return
	end

	t126.press()
end

local t154

do
	t154 = {
		gui = nil,
		label = nil,
		DETAIL = {
			["Wild grass battles"] = function()
				local v1796 = tostring(t54.note)

				if v1796:find("shaking") then
					return v1796 .. " (the ! mark) to start a battle"
				end

				return v1796
			end,
			["Doing the story"] = function()
				return t151.note
			end,
			["Healing my party"] = function()
				return t50.note
			end,
			["Restocking at the shop"] = function()
				return t89.note
			end,
			["Fighting an Apex boss"] = function()
				return t68.note
			end,
			["Opening chests"] = function()
				return t70.note
			end
		},
		text = function()
			local v1797 = tostring(t73.note or "Starting...")

			if t42.busy() then
				return "In battle: " .. tostring(t42.lastMove or "Picking a move") .. (t42.foeText and t42.foeText ~= "None" and "\nVs " .. t42.foeText or "")
			end

			local v1798 = t154.DETAIL[v1797]
			local value = v1798 and select(2, pcall(v1798))

			value = value or nil

			if type(value) ~= "string" or value == "" or value == "Off" or value == v1797 then
				return v1797
			end

			return v1797 .. "\n" .. value
		end,
		make = function()
			local ScreenGui = Instance.new("ScreenGui")

			ScreenGui.Name = spilled.HttpService:GenerateGUID(false)
			ScreenGui.ResetOnSpawn = false
			ScreenGui.IgnoreGuiInset = true
			ScreenGui.DisplayOrder = 999

			local Frame = Instance.new("Frame")

			Frame.AnchorPoint = Vector2.new(0.5, 0)
			Frame.Position = UDim2.new(0.5, 0, 0, 118)
			Frame.Size = UDim2.fromOffset(0, 0)
			Frame.AutomaticSize = Enum.AutomaticSize.XY
			Frame.BackgroundColor3 = Color3.fromRGB(14, 12, 22)
			Frame.BackgroundTransparency = 0.25
			Frame.BorderSizePixel = 0
			Frame.Parent = ScreenGui

			local UICorner = Instance.new("UICorner")

			UICorner.CornerRadius = UDim.new(0, 10)
			UICorner.Parent = Frame

			local UIStroke = Instance.new("UIStroke")

			UIStroke.Color = Color3.fromRGB(139, 92, 246)
			UIStroke.Thickness = 1.5
			UIStroke.Transparency = 0.2
			UIStroke.Parent = Frame

			local UIPadding = Instance.new("UIPadding")
			local uDim = UDim.new(0, 14)
			local uDim2 = UDim.new(0, 14)

			UIPadding.PaddingLeft = uDim
			UIPadding.PaddingRight = uDim2

			local uDim3 = UDim.new(0, 8)
			local uDim4 = UDim.new(0, 8)

			UIPadding.PaddingTop = uDim3
			UIPadding.PaddingBottom = uDim4
			UIPadding.Parent = Frame

			local TextLabel = Instance.new("TextLabel")

			TextLabel.BackgroundTransparency = 1
			TextLabel.AutomaticSize = Enum.AutomaticSize.XY
			TextLabel.Size = UDim2.fromOffset(0, 0)
			TextLabel.Font = Enum.Font.GothamBold
			TextLabel.TextSize = 15
			TextLabel.TextColor3 = Color3.fromRGB(240, 236, 255)
			TextLabel.TextXAlignment = Enum.TextXAlignment.Center
			TextLabel.RichText = false
			TextLabel.Text = "NEOX HUB"
			TextLabel.Parent = Frame

			if not pcall(function()
				ScreenGui.Parent = type(gethui) == "function" and gethui() or game:GetService("CoreGui")
			end) or not ScreenGui.Parent then
				ScreenGui.Parent = spilled.LocalPlayer:FindFirstChildOfClass("PlayerGui")

				if t20.hubGuis then
					t20.hubGuis[ScreenGui] = true
				end
			end

			t154.gui = ScreenGui
			t154.label = TextLabel
		end
	}
end

do
	local function step()
		if not (v263("farmOverlay") and spilled.t3.fullFarm == true or spilled.v17("farmOverlay")) or not spilled.t2.alive then
			if t154.gui then
				t154.gui.Enabled = false
			end

			return
		end

		if not t154.gui or not t154.gui.Parent then
			t154.make()
		end

		t154.gui.Enabled = true

		local ok, result = pcall(t154.text)

		t154.label.Text = "NEOX HUB  |  " .. (ok and tostring(result) or "Working...")
	end

	t154.step = step
end

t154.destroy = function()
	if t154.gui then
		pcall(function()
			t154.gui:Destroy()
		end)
		t154.gui = nil
	end
end

local v1813, v1814, v1815, v1816, t155, v1818, v1819, v1820, v1821

do
	local function v1822(p272, p273)
		pcall(function()
			p272:Set(p273)
		end)
		pcall(function()
			local value = rawget(p272, "_frame")
			local Content = value and value:FindFirstChild("Content", true)

			if Content and Content:IsA("TextLabel") and Content.Text ~= p273 then
				Content.Text = p273
			end
		end)
	end

	local v1825, v1826, v1827, v1828, v1829, v1830, v1831, v1832, v1833, v1834
	local v1835, v1836, v1837, v1838

	do
		local function v1839(p274, p275, p276)
			if type(p274) ~= "table" then
				return
			end

			local v1840 = p276 or 0.5

			for _, v in ipairs(p275) do
				v.value = nil
				v.busy = false
				v.startedAt = 0
			end

			local function v1843()
				local t156 = {}

				for _, v in ipairs(p275) do
					local value = v.value

					if v.busy and os.clock() - v.startedAt > 4 then
						value = "Not responding"
					end

					if value ~= false then
						table.insert(t156, (v.label and v.label .. ": " or "") .. tostring(value or "Checking..."))
					end
				end

				return table.concat(t156, "\n")
			end
			local function v1848(p277)
				if p277.busy then
					if os.clock() - p277.startedAt < 4 then
						return
					end
				end

				local now = os.clock()

				p277.busy = true
				p277.startedAt = now
				task.spawn(function()
					local ok, result = pcall(p277.fn)

					if ok and result == false then
						p277.value = false
					elseif ok then
						p277.value = result ~= nil and tostring(result) or "None"
					else
						p277.value = "Error: " .. tostring(result):gsub("^.-:%d+: ", "")
					end

					p277.busy = false
				end)
			end

			local u1852

			local function v1853()
				if type(p274) ~= "table" then
					return true
				end

				local function v1854()
					local value = rawget(p274, "_frame")

					if typeof(value) ~= "Instance" then
						return true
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
				end

				local ok, result = pcall(v1854)
				local v1859 = not ok or result ~= false

				return v1859
			end
			local function v1860()
				if not spilled.t2.alive or not v1853() then
					return
				end

				for _, v in ipairs(p275) do
					v1848(v)
				end

				local v1863 = v1843()

				if v1863 ~= u1852 then
					u1852 = v1863
					v1822(p274, v1863)
				end
			end

			v1822(p274, v1843())

			local n40 = 0
			local connection

			connection = spilled.RunService.Heartbeat:Connect(function()
				if not spilled.t2.alive then
					connection:Disconnect()

					return
				end

				if v1840 <= os.clock() - n40 then
					n40 = os.clock()
					v1860()
				end
			end)
			table.insert(t4, connection)
			task.spawn(function()
				while spilled.t2.alive do
					task.wait(v1840 * 2)

					if v1840 * 2 <= os.clock() - n40 then
						n40 = os.clock()
						v1860()
					end
				end
			end)
		end

		v1813 = function(p278, p279, p280)
			v1839(p278, { {
				fn = p279
			} }, p280)
		end
		v1814 = function(p281, p282)
			local ok, result = pcall(p282)

			if not ok then
				v28("NEOX HUB", p281 .. " failed to load: " .. tostring(result), "Error")
			end
		end
		v1815 = function(p283, p284)
			local ok, result = pcall(p284)

			if not ok then
				v28("NEOX HUB", p283 .. " section failed: " .. tostring(result), "Error")
			end
		end
		v1816 = function(p285)
			local function v1870(p286)
				if type(p286) == "table" then
					p286 = p286[1]
				end

				spilled.t3[p285] = p286
			end

			return v1870
		end

		local function v1871(p287)
			local function v1872(p288)
				spilled.t3[p287] = v64(p288)
			end

			return v1872
		end

		t155 = {}
		v1825 = function(p289, p290, p291, p292)
			local v1873 = p289:Toggle({
				Title = p290,
				Value = false,
				Flag = p291,
				Callback = function(p293)
					pcall(p292, p293)
				end
			})

			if v1873 then
				if p290:sub(1, 5) == "Auto " or p290:sub(1, 4) == "Full" then
					table.insert(t155, v1873)
				end
			end

			if v1873 then
				t20.els[p291] = v1873
			end

			return v1873
		end

		do
			do
				v1826 = function(p294, p295, p296, p297, p298, p299, p300, p301)
					local v1874 = p294:Slider({
						Title = p295,
						Step = p300 or 1,
						Value = {
							Min = p297,
							Max = p298,
							Default = p299
						},
						Flag = p296,
						Callback = function(p302)
							pcall(p301, p302)
						end
					})

					if v1874 then
						t20.sliders = t20.sliders or {}
						t20.sliders[p296] = v1874
					end

					return v1874
				end

				do
					v1827 = function(p303, p304, p305)
						return p303:Button({
							Title = p304,
							Callback = function()
								task.spawn(pcall, p305)
							end
						})
					end
				end
			end
		end

		v1828 = function(p306, p307, p308)
			return p306:Paragraph({
				Title = p307,
				Content = p308
			})
		end

		local function v1875(p309, p310, p311, p312, p313)
			if type(p311) ~= "table" or #p311 == 0 then
				p311 = { "Loading..." }
			end

			return p309:Dropdown({
				Title = p310,
				Values = p311,
				Multi = true,
				AllowNone = true,
				Flag = p312,
				Callback = v1871(p313)
			})
		end

		v1829 = function(p314, p315, p316, p317, p318)
			if type(p316) ~= "table" or #p316 == 0 then
				p316 = { "Loading..." }
			end

			return p314:Dropdown({
				Title = p315,
				Values = p316,
				AllowNone = true,
				Flag = p317,
				Callback = v1816(p318)
			})
		end
		v1830 = function(p319, p320, p321, p322)
			return v1825(p319, p320, p321, v1816(p322))
		end

		do
			do
				v1818 = function(p323)
					p323:Section("Full Auto Farm")
					v1815("Full Auto Farm", function()
						t20.fullFarm = v1825(p323, "Full Auto Farm", "FullFarm", function(p324)
							spilled.t3.fullFarm = p324 == true

							if not p324 then
								t36.stop()
							end
						end)

						local v1876 = v1839
						local farmStatus = v1828(p323, "Farm Status", "Checking...")
						local t157 = {
							label = "Battle",
							fn = t42.text
						}
						local t158 = {
							label = "Party",
							fn = t32.text
						}

						v1876(farmStatus, {
							{
								label = "Now",
								fn = function()
									return t73.note
								end
							},
							t157,
							{
								label = "Last Move",
								fn = function()
									return t42.lastMove
								end
							},
							{
								label = "Wild Eleon",
								fn = function()
									return t42.foeText
								end
							},
							{
								label = "Story",
								fn = function()
									return t151.note
								end
							},
							{
								label = "Grass",
								fn = function()
									return t54.note
								end
							},
							{
								label = "Player Level",
								fn = function()
									local v1880 = t151.playerLevel()

									return v1880 > 0 and tostring(v1880) or "?"
								end
							},
							t158,
							{
								label = "Map",
								fn = function()
									return t25.mapLabel()
								end
							},
							{
								label = "Caught",
								fn = function()
									return spilled.t2.caught .. " (" .. spilled.t2.shinyCaught .. " shiny)  " .. t21.perHour(spilled.t2.caught)
								end
							},
							{
								label = "Battles Won",
								fn = function()
									return spilled.t2.wins .. " / " .. spilled.t2.battles
								end
							}
						}, 0.5)
						v1826(p323, "Stop The Farm After (Minutes, 0 = Never)", "StopAfterMins", 0, 600, 0, 5, v1816("stopAfterMins"))
						v1826(p323, "Stop The Farm After Catching (0 = Never)", "StopAtCatches", 0, 500, 0, 5, v1816("stopAtCatches"))
						v1826(p323, "Stop The Farm When My Lead Reaches Level (0 = Never)", "StopAtLevel", 0, 100, 0, 1, v1816("stopAtLevel"))
						v1830(p323, "Keep Farming After Travel Or Rejoin (Needs Auto Execute)", "KeepFarming", "keepFarming")
						v1830(p323, "Reset My Character If The Farm Gets Stuck", "ResetStuck", "resetStuck")
						v1830(p323, "Show What The Farm Is Doing On Screen", "FarmOverlay", "farmOverlay")
						v1830(p323, "No Cutscenes (Evolutions, Hatching, Capsules, Story, Victory)", "NoCutscenes", "noCutscenes")
						v1813(v1828(p323, "Cutscene Status", "Checking..."), t148.text, 2)
						v1830(p323, "Auto Skip Dialogue", "AutoSkipDialog", "autoSkipDialog")
					end)
					p323:Section("Story")
					v1815("Story", function()
						v1830(p323, "Auto Story (Follow The Quest Marker)", "AutoStory", "autoStory")
						v1813(v1828(p323, "Story Status", "Checking..."), function()
							return t151.note .. "\nStory Steps Done: " .. t151.done
						end, 1)
					end)
					p323:Section("Quick Setups")
					v1815("Quick Setups", function()
						v1827(p323, "Turn On Shiny Hunt Setup", function()
							t104.apply("Shiny Hunt")
						end)
						v1827(p323, "Turn On Pedia Hunt Setup", function()
							t104.apply("Pedia Hunt")
						end)
						v1827(p323, "Turn On Leveling Setup", function()
							t104.apply("Leveling")
						end)
						v1827(p323, "Turn On Max Speed Setup", function()
							t104.apply("Max Speed")
						end)
					end)
					p323:Section("Wild Battles")
					v1815("Wild Battles", function()
						v1830(p323, "Auto Find Wild Battles In Grass", "AutoWild", "autoWild")
						v1829(p323, "Grass To Farm", {
							"Nearest Grass",
							"Best Grass For Leveling",
							"Grass With My Wanted Eleons",
							"Grass With Eleons Missing From My Pedia"
						}, "GrassMode", "grassMode")
						t20.farmRoute = v1829(p323, "Route To Farm (Travels There When Needed)", t12.routes(), "FarmRoute", "farmRoute")
						v1830(p323, "Auto Travel To Routes With Missing Pedia Eleons", "PediaRoute", "pediaRoute")
						v1830(p323, "Auto Walk Into Roaming Eleons", "AutoRoam", "autoRoam")
						v1813(v1828(p323, "Grass Status", "Checking..."), t54.text, 1)
						v1813(v1828(p323, "Live Grass Odds", "Checking..."), t54.oddsText, 3)
					end)
					p323:Section("Apex Bosses")
					v1815("Apex Bosses", function()
						v1830(p323, "Auto Fight Apex Bosses", "AutoApex", "autoApex")
						v1830(p323, "Alert Me When An Apex Boss Wakes Up", "ApexAlert", "apexAlert")
						v1830(p323, "Server Hop When No Apex Is Awake", "ApexHop", "apexHop")
						v1813(v1828(p323, "Apex Status", "Checking..."), function()
							return t68.note .. "\nApex Bosses On This Map: " .. #t68.list() .. "\nApex Fights This Session: " .. spilled.t2.apex
						end, 1)
					end)
					p323:Section("Healing")
					v1815("Healing", function()
						v1830(p323, "Auto Heal My Party With Items", "AutoHealParty", "autoHealParty")
						v1826(p323, "Heal An Eleon Below (% Health)", "HealAt", 10, 95, 50, 5, v1816("healAt"))
						v1826(p323, "Go To A Healer When My Lead Is Below (% Health)", "HealerAt", 10, 95, 45, 5, v1816("healerAt"))
						v1830(p323, "Auto Revive Fainted Eleons", "AutoRevive", "autoRevive")
						v1830(p323, "Auto Go To A Healer When My Party Is Low", "AutoHealer", "autoHealer")
						v1813(v1828(p323, "Healing Status", "Checking..."), function()
							local v1881, v1882 = t50.items()

							return t50.note .. "\nHealing Items: " .. #v1881 .. " kinds  Revives: " .. #v1882 .. " kinds\nItems Used: " .. spilled.t2.heals
						end, 2)
					end)
				end
			end
		end

		do
			do
				v1831 = function(p325)
					p325:Section("Auto Battle")
					v1815("Auto Battle", function()
						v1830(p325, "Auto Battle (Smart Moves)", "AutoBattle", "autoBattle")
						v1830(p325, "Skip Battle Animations", "SkipAnim", "skipAnim")
						v1830(p325, "Faster Battles", "SpeedOn", "speedOn")
						v1826(p325, "Battle Speed", "BattleSpeed", 1, 20, 3, 0.5, v1816("battleSpeed"))
						v1830(p325, "Skip The Victory Screen", "SkipVictory", "skipVictory")
						v1830(p325, "Skip Black Fade Screens", "SkipFade", "skipFade")

						local v1883 = v1839
						local battleStatus = v1828(p325, "Battle Status", "Checking...")
						local t159 = {
							label = "Party",
							fn = t32.text
						}

						v1883(battleStatus, {
							{
								label = "Now",
								fn = t42.text
							},
							{
								label = "Wild Eleon",
								fn = function()
									return t42.foeText
								end
							},
							{
								label = "Last Move",
								fn = function()
									return t42.lastMove
								end
							},
							t159
						}, 0.4)
					end)
					p325:Section("Smart Choices")
					v1815("Smart Choices", function()
						v1830(p325, "Auto Learn Stronger Skills", "AutoLearn", "autoLearn")
						v1830(p325, "Use Healing Items In Battle", "HealInBattle", "healInBattle")
						v1826(p325, "Heal In Battle Below (% Health)", "BattleHealAt", 10, 80, 35, 5, v1816("battleHealAt"))
						v1830(p325, "Smart Swap To A Better Matchup", "SmartSwap", "smartSwap")
						v1830(p325, "Never Lose (Run From Dangerous Wild Fights, Swap Out Dying Eleons)", "RunWhenLosing", "runWhenLosing")
					end)
				end
			end
		end

		v1819 = function(p326)
			p326:Section("What To Catch")
			v1815("What To Catch", function()
				v1830(p326, "Catch Shiny Eleons", "CatchShiny", "catchShiny")
				v1830(p326, "Catch Eleons Missing From My Pedia", "CatchNew", "catchNew")
				v1830(p326, "Catch Shinies Missing From My Pedia", "CatchNewShiny", "catchNewShiny")
				t20.catchRarities = v1875(p326, "Catch These Rarities", t28.allRarities(), "CatchRarities", "catchRarities")
				t20.catchSpecies = v1875(p326, "Catch These Eleons", t28.allNames(), "CatchSpecies", "catchSpecies")
				v1830(p326, "Catch Everything", "CatchAll", "catchAll")
				v1826(p326, "Stop Catching An Eleon Once I Own This Many (0 = No Limit)", "MaxPerSpecies", 0, 20, 0, 1, v1816("maxPerSpecies"))
			end)
			p326:Section("How To Catch")
			v1815("How To Catch", function()
				v1829(p326, "Plates To Use", {
					"Best Plate First",
					"Cheapest Plate First"
				}, "PlateMode", "plateMode")
				v1830(p326, "Weaken It Before Catching (Never Knocks It Out)", "WeakenFirst", "weakenFirst")
				v1826(p326, "Weaken Until Health Is Below (%)", "WeakenTo", 5, 80, 30, 5, v1816("weakenTo"))
				v1830(p326, "Run From Eleons I Don't Want", "RunOthers", "runOthers")
				v1830(p326, "Pause Auto Battle On Shinies So I Can Catch Them Myself", "ManualShiny", "manualShiny")
			end)
			p326:Section("Shiny Alerts")
			v1815("Shiny Alerts", function()
				v1830(p326, "Play A Sound When A Shiny Appears", "ShinySound", "shinySound")
				v1830(p326, "Stop The Farm When I Catch A Shiny", "StopOnShiny", "stopOnShiny")
				v1830(p326, "Stop The Farm When I Catch One Of My Picked Eleons", "StopOnPicked", "stopOnPicked")
			end)
			p326:Section("Pedia Helper")
			v1815("Pedia Helper", function()
				v1813(v1828(p326, "Pedia Progress", "Checking..."), t18.text, 3)
			end)
			p326:Section("Recent Catches")
			v1815("Recent Catches", function()
				v1813(v1828(p326, "Caught This Session", "Checking..."), t21.recent, 1)
			end)
		end

		do
			do
				v1820 = function(p327)
					p327:Section("Incubator")
					v1815("Incubator", function()
						v1830(p327, "Auto Hatch And Restart Eggs", "AutoIncubator", "autoIncubator")
						t20.eggPick = v1829(p327, "Egg To Use", t19.eggNames(), "EggPick", "eggPick")
						v1827(p327, "Refresh Egg List", function()
							if t20.eggPick then
								t20.eggPick:Refresh(t19.eggNames(), true)
							end
						end)
						v1830(p327, "Use My Best Shiny Charm On Eggs", "EggCharm", "eggCharm")
						v1830(p327, "Visit The Lobby For My Eggs, Then Come Back", "LobbyForEggs", "lobbyForEggs")
						v1813(v1828(p327, "Incubator Status", "Checking..."), t19.text, 1)
					end)
				end
			end
		end

		v1832 = function(p328)
			p328:Section("Lead Eleon")
			v1815("Lead Eleon", function()
				v1829(p328, "Always Lead With", t92.MODES, "LeadMode", "leadMode")
				v1813(v1828(p328, "Party", "Checking..."), function()
					return t92.note .. "\n" .. t32.text()
				end, 1)
			end)
			p328:Section("Training Points")
			v1815("Training Points", function()
				v1830(p328, "Auto Spend Training Points On My Party", "AutoTrain", "autoTrain")
				v1829(p328, "Training Plan", t93.PLANS, "TrainPlan", "trainPlan")
				v1813(v1828(p328, "Training Status", "Checking..."), function()
					return t93.note
				end, 2)
			end)
			p328:Section("Moves")
			v1815("Moves", function()
				v1830(p328, "Auto Use The Best Moves Each Eleon Knows", "AutoBestMoves", "autoBestMoves")
				v1813(v1828(p328, "Moves Status", "Checking..."), function()
					return t141.note .. "\nMoves Changed: " .. t141.swaps
				end, 2)
			end)
			p328:Section("Stat Reroll")
			v1815("Stat Reroll", function()
				v1829(p328, "Auto Reroll Stats For", t137.MODES, "SpRerollMode", "spRerollMode")
				v1826(p328, "Reroll Until Every Stat Is At Least", "SpTarget", 1, 31, 25, 1, v1816("spTarget"))
				v1830(p328, "Lock Stats That Reach The Goal (Uses Locked Stars)", "SpUseLocks", "spUseLocks")
				v1826(p328, "Max Rerolls This Session", "SpRerollCap", 1, 500, 10, 1, v1816("spRerollCap"))
				v1813(v1828(p328, "Reroll Status", "Checking..."), t137.text, 2)
			end)
			p328:Section("Storage")
			v1815("Storage", function()
				v1830(p328, "Auto Release Extra Eleons (Never Shinies Or Party)", "AutoRelease", "autoRelease")
				t20.releaseRarities = v1875(p328, "Release These Rarities", t28.allRarities(), "ReleaseRarities", "releaseRarities")
				v1826(p328, "Keep This Many Of Each Eleon", "KeepPerSpecies", 1, 10, 1, 1, v1816("keepPerSpecies"))
				v1830(p328, "Auto Buy More Storage With Credits When Almost Full", "AutoBuyBox", "autoBuyBox")
				v1813(v1828(p328, "Storage Status", "Checking..."), function()
					return t94.note .. "\nReleased This Session: " .. t94.count .. "\n" .. t132.note
				end, 2)
			end)
			p328:Section("Evolution")
			v1815("Evolution", function()
				v1830(p328, "Auto Evolve With Evolution Items", "AutoEvolve", "autoEvolve")
				v1829(p328, "Auto Answer Merge Questions", t127.MODES, "MergeAnswer", "mergeAnswer")
				v1813(v1828(p328, "Evolution Status", "Checking..."), function()
					return t110.note .. "\nEvolved This Session: " .. spilled.t2.evolved .. "\nMerge Questions: " .. t127.note
				end, 2)
			end)
			p328:Section("Experience")
			v1815("Experience", function()
				v1830(p328, "Auto Use Experience Items On My Lowest Level Eleon", "AutoXp", "autoXp")
				v1826(p328, "Stop At Level", "XpMaxLevel", 5, 100, 100, 1, v1816("xpMaxLevel"))
				v1829(p328, "Auto Give Experience Held Items To", t128.MODES, "HeldMode", "heldMode")
				v1813(v1828(p328, "Experience Status", "Checking..."), function()
					return t15.xnote .. "\nHeld Items: " .. t128.note
				end, 2)
			end)
			p328:Section("Boosts")
			v1815("Boosts", function()
				t20.boostItems = v1875(p328, "Auto Use These Boosts When They Run Out", t99.names(), "BoostItems", "boostItems")
				v1827(p328, "Refresh Boost List", function()
					if t20.boostItems then
						t20.boostItems:Refresh(t99.names(), true)
					end
				end)
				v1813(v1828(p328, "Boost Status", "Checking..."), function()
					return t99.note
				end, 2)
			end)
		end
		v1833 = function(p329)
			p329:Section("Restock")
			v1815("Restock", function()
				v1830(p329, "Auto Buy Plates When I Run Low", "AutoBuyPlates", "autoBuyPlates")
				v1826(p329, "Keep At Least This Many Plates", "MinPlates", 1, 50, 10, 1, v1816("minPlates"))
				v1830(p329, "Auto Buy Heal Potions When I Run Low", "AutoBuyPotions", "autoBuyPotions")
				v1826(p329, "Keep At Least This Many Healing Items", "MinPotions", 1, 30, 5, 1, v1816("minPotions"))
				v1827(p329, "Restock Now", function()
					local autoBuyPlates = spilled.t3.autoBuyPlates
					local autoBuyPotions = spilled.t3.autoBuyPotions

					spilled.t3.autoBuyPlates = true
					spilled.t3.autoBuyPotions = true
					spilled.t2.tried.shop = nil
					t89.mover()
					spilled.t3.autoBuyPlates = autoBuyPlates
					spilled.t3.autoBuyPotions = autoBuyPotions
				end)
				v1813(v1828(p329, "Shop Status", "Checking..."), t89.text, 2)
			end)
			p329:Section("Crafting")
			v1815("Crafting", function()
				t20.craftItems = v1875(p329, "Auto Craft These Items When I Have The Materials", t15.names("Crafting"), "CraftItems", "craftItems")
				v1826(p329, "Keep At Least This Many Credits", "KeepCredits", 0, 100000, 0, 100, v1816("keepCredits"))
				v1813(v1828(p329, "Crafting Status", "Checking..."), function()
					return t15.note .. "\nCrafted This Session: " .. spilled.t2.crafted
				end, 2)
			end)
			p329:Section("Salvage")
			v1815("Salvage", function()
				t20.salvageItems = v1875(p329, "Auto Salvage These Items", t130.names(), "SalvageItems", "salvageItems")
				v1826(p329, "Keep This Many Of Each", "SalvageKeep", 0, 100, 0, 1, v1816("salvageKeep"))
				v1827(p329, "Refresh Salvage List", function()
					if t20.salvageItems then
						t20.salvageItems:Refresh(t130.names(), true)
					end
				end)
				v1813(v1828(p329, "Salvage Status", "Checking..."), function()
					return t130.note .. "\nSalvaged This Session: " .. t130.count
				end, 2)
			end)
			p329:Section("Battle Shop")
			v1815("Battle Shop", function()
				t20.battleBuys = v1875(p329, "Auto Buy These With Battle Points", t15.names("Battle"), "BattleBuys", "battleBuys")
				v1813(v1828(p329, "Battle Shop Status", "Checking..."), function()
					return t15.bnote
				end, 2)
			end)
		end
		v1834 = function(p330)
			p330:Section("Rewards")
			v1815("Rewards", function()
				v1830(p330, "Auto Claim Finished Quests", "AutoQuests", "autoQuests")
				v1830(p330, "Auto Claim Astral Form Rewards", "AutoAstralRewards", "autoAstralRewards")
				v1830(p330, "Auto Claim Pedia Rewards", "AutoPedia", "autoPedia")
				v1830(p330, "Auto Collect Mail", "AutoMail", "autoMail")
				v1830(p330, "Auto Claim Gifts", "AutoGifts", "autoGifts")
				v1827(p330, "Claim Everything Now", function()
					local t160 = {
						spilled.t3.autoQuests,
						spilled.t3.autoPedia,
						spilled.t3.autoMail,
						spilled.t3.autoGifts
					}

					spilled.t3.autoQuests = true
					spilled.t3.autoPedia = true
					spilled.t3.autoMail = true
					spilled.t3.autoGifts = true
					table.clear(spilled.t2.tried)
					t74.step()

					local v1889 = t160[2]
					local v1890 = t160[3]
					local v1891 = t160[4]

					spilled.t3.autoQuests = t160[1]
					spilled.t3.autoPedia = v1889
					spilled.t3.autoMail = v1890
					spilled.t3.autoGifts = v1891
					v28("Rewards", "Claimed everything that was ready.", "Success")
				end)
			end)
			p330:Section("Chests")
			v1815("Chests", function()
				v1830(p330, "Auto Open Chests (Teleports)", "AutoChests", "autoChests")
				v1813(v1828(p330, "Chest Status", "Checking..."), function()
					return t70.note .. "\nReady Chests On This Map: " .. #t70.readyList() .. "\nOpened This Session: " .. spilled.t2.chests
				end, 2)
			end)
			p330:Section("Explore")
			v1815("Explore", function()
				v1830(p330, "Auto Learn Cut And Cut Vines (Teleports)", "AutoVines", "autoVines")
				v1813(v1828(p330, "Vine Status", "Checking..."), function()
					return t101.note .. "\nCut This Session: " .. spilled.t2.vines
				end, 2)
			end)
			p330:Section("Gym Battles")
			v1815("Gym Battles", function()
				v1830(p330, "Auto Ready Up For Gym Battles", "AutoGymReady", "autoGymReady")
				v1813(v1828(p330, "Gym Status", "Checking..."), function()
					return t136.note .. "\nReadied This Session: " .. t136.readied
				end, 2)
			end)
			p330:Section("Gym Puzzles")
			v1815("Gym Puzzles", function()
				v1830(p330, "Auto Pick Gym Puzzle Flowers (Teleports)", "AutoFlowers", "autoFlowers")
				v1813(v1828(p330, "Puzzle Status", "Checking..."), function()
					return t113.note .. "\nPicked This Session: " .. spilled.t2.flowers
				end, 2)
			end)
			p330:Section("Capsules")
			v1815("Capsules", function()
				v1830(p330, "Auto Open Capsules I Own", "AutoCapsules", "autoCapsules")
				v1813(v1828(p330, "Capsule Status", "Checking..."), function()
					return (t74.capsNote or "Off") .. "\nOpened This Session: " .. spilled.t2.capsules
				end, 2)
			end)
		end
		v1835 = function(p331)
			p331:Section("Route Survival")
			v1815("Route Survival", function()
				v1830(p331, "Auto Pick Survival Cards", "AutoSurvivalCards", "autoSurvivalCards")
				v1829(p331, "Which Cards To Pick First", t135.ORDER_NAMES, "SurvivalOrder", "survivalOrder")
				v1813(v1828(p331, "Survival Status", "Checking..."), t135.text, 2)
			end)
			p331:Section("Astral World")
			v1815("Astral World", function()
				v1830(p331, "Auto Play Astral Runs", "AutoAstral", "autoAstral")
				v1830(p331, "Auto Start Runs In The Astral Lobby", "AstralStart", "astralStart")
				v1829(p331, "Room Picks", t85.ROOM_NAMES, "AstralRooms", "astralRooms")
				v1826(p331, "Leave With My Loot After Floor (0 = Never)", "AstralFloors", 0, 20, 0, 1, v1816("astralFloors"))
				v1813(v1828(p331, "Astral Status", "Checking..."), t85.text, 1)
			end)
		end
		v1836 = function(p332)
			p332:Section("Fallen Petal Egg Event")
			v1815("Event", function()
				v1830(p332, "Auto Buy Event Eggs With Tokens", "AutoEventEgg", "autoEventEgg")
				v1826(p332, "Keep This Many Event Tokens", "KeepTokens", 0, 500, 0, 5, v1816("keepTokens"))
				v1813(v1828(p332, "Event Status", "Checking..."), t83.text, 2)
			end)
		end
		v1837 = function(p333)
			p333:Section("Farm Check")
			v1815("Farm Check", function()
				local farmCheck = v1828(p333, "Farm Check", "Press Run Farm Check")

				v1827(p333, "Run Farm Check", function()
					local v1893 = t117.run()

					v1822(farmCheck, v1893)
				end)
			end)
			p333:Section("Farm Log")
			v1815("Farm Log", function()
				v1813(v1828(p333, "What The Farm Did", "Nothing yet"), t6.text, 1)

				local function v1894()
					spilled.v16:Copy(t6.text() .. "\n\n" .. t117.run())
					v28("Farm Log", "Copied the log and farm check. Paste it to report a problem.", "Success")
				end

				v1827(p333, "Copy Farm Log", v1894)
			end)
			p333:Section("Session")
			v1815("Session", function()
				v1813(v1828(p333, "Session Stats", "Checking..."), t21.session, 1)
			end)
			p333:Section("Account")
			v1815("Account", function()
				v1839(v1828(p333, "My Account", "Checking..."), {
					{
						label = "Currency",
						fn = t21.money
					},
					{
						label = "Party",
						fn = t32.text
					},
					{
						label = "Map",
						fn = function()
							return t25.mapLabel()
						end
					}
				}, 2)
				v1813(v1828(p333, "Recent Catches", "Checking..."), t21.recent, 1)
			end)
		end

		do
			v1838 = function(p334)
				p334:Section("Discord Webhook")
				v1815("Discord Webhook", function()
					p334:Input({
						Title = "Webhook Link",
						Placeholder = "https://discord.com/api/webhooks/...",
						Flag = "WebhookUrl",
						Callback = function(p335)
							spilled.t3.webhook = tostring(p335 or "")
						end
					})
					p334:Input({
						Title = "My Discord User ID (For Pings)",
						Placeholder = "123456789012345678",
						Flag = "WebhookPing",
						Callback = function(p336)
							spilled.t3.hookPing = tostring(p336 or "")
						end
					})
					v1830(p334, "Ping Me On Shinies And Problems", "HookPingOn", "hookPingOn")
					v1827(p334, "Send Test Message", function()
						local v1895, v1896 = t11.send("NEOX HUB Connected", t11.progressText(), nil, true)

						v28("Webhook", v1895 and "Test message sent." or v1896, v1895 and "Success" or "Warning")
					end)
				end)
				p334:Section("Catches")
				v1815("Catches", function()
					v1830(p334, "I Catch An Eleon", "HookCatch", "hookCatch")
					v1829(p334, "Lowest Rarity To Send", t28.allRarities(), "HookCatchMin", "hookCatchMin")
					v1830(p334, "I Catch A Shiny", "HookShiny", "hookShiny")
					v1830(p334, "A Shiny Appears In Battle", "HookShinySeen", "hookShinySeen")
				end)
				p334:Section("Battles")
				v1815("Battles", function()
					v1830(p334, "I Start An Apex Fight", "HookApex", "hookApex")
					v1830(p334, "An Apex Boss Wakes Up", "HookApexWake", "hookApexWake")
					v1830(p334, "I Lose A Battle", "HookFaint", "hookFaint")
					v1830(p334, "The Farm Gets Stuck", "HookStuck", "hookStuck")
				end)
				p334:Section("Progress")
				v1815("Progress", function()
					v1825(p334, "Send A Progress Report", "HookReport", function(p337)
						spilled.t3.hookReport = p337
						t122.lastReport = os.clock()
					end)
					v1826(p334, "Send A Report Every (Minutes)", "HookEvery", 5, 120, 30, 5, v1816("hookEvery"))
				end)
			end
		end
	end

	local function v1897(p338)
		p338:Section("Fast Travel")

		local function v1898()
			v1813(v1828(p338, "Where I Am", "Checking..."), function()
				return t25.mapLabel()
			end, 1)
			t20.route = v1829(p338, "Place", t12.routes(), "GotoRoute", "gotoRoute")
			v1827(p338, "Travel There", function()
				t12.go(spilled.t3.gotoRoute)
			end)
			v1827(p338, "Go To The Lobby", function()
				t12.go(t25.lobbyName())
			end)
			v1827(p338, "Refresh Places", function()
				if t20.route then
					t20.route:Refresh(t12.routes(), true)
				end
			end)
		end

		v1815("Fast Travel", v1898)
		p338:Section("Teleports")
		v1815("Teleports", function()
			v1827(p338, "Go To The Nearest Healer", function()
				if not t50.goHealer() then
					v28("Teleport", "No healer found on this map.", "Warning")
				end
			end)
			v1827(p338, "Go To The Nearest Ready Chest", function()
				local v1899 = v46()
				local v1900
				local huge = math.huge

				for _, v in ipairs(t70.readyList()) do
					local Magnitude = v1899 and (v.pos - v1899.Position).Magnitude or 0

					if Magnitude < huge then
						v1900 = v
						huge = Magnitude
					end
				end

				if v1900 then
					t36.to(v1900.pos, 6)
				else
					v28("Teleport", "No ready chest on this map.", "Warning")
				end
			end)
			v1827(p338, "Go To The Nearest Apex Boss", function()
				local v1905 = v46()
				local v1906
				local huge = math.huge

				for _, v in ipairs(t68.list()) do
					local Magnitude = v1905 and (v.pos - v1905.Position).Magnitude or 0

					if Magnitude < huge then
						v1906 = v
						huge = Magnitude
					end
				end

				if v1906 then
					t36.to(v1906.pos + Vector3.new(8, 0, 8), 8)
				else
					v28("Teleport", "No Apex boss on this map.", "Warning")
				end
			end)
			v1827(p338, "Go To The Nearest Shop", function()
				t16.go("ShopVendorPrompt", "shop")
			end)
			v1827(p338, "Go To The Nearest Training Station", function()
				t16.go("TrainingStation", "training station")
			end)
			v1827(p338, "Go To The Nearest Stat Reroll Station", function()
				t16.go("SpRerollStation", "stat reroll station")
			end)
			v1827(p338, "Go To The Nearest Astral Portal", function()
				t16.go("AstralWorldPortal", "Astral portal")
			end)
			v1827(p338, "Go To The Nearest Grass", function()
				local v1911 = t54.pick()

				if v1911 then
					t36.to(t54.spot(v1911), 3)
				else
					v28("Teleport", "No grass on this map.", "Warning")
				end
			end)
		end)
		p338:Section("Teleport Settings")
		v1815("Teleport Settings", function()
			v1813(v1828(p338, "Teleport Status", "Checking..."), t36.text, 1)
			v1826(p338, "Teleport Speed", "TpSpeed", 40, 500, 150, 10, v1816("tpSpeed"))
			v1830(p338, "Instant Teleport (Riskier)", "InstantTp", "instantTp")
		end)
	end
	local function v1912(p339)
		p339:Section("ESP")
		v1815("ESP", function()
			v1830(p339, "Apex Boss ESP", "EspApex", "espApex")
			v1830(p339, "Roaming Eleon ESP", "EspRoam", "espRoam")
			v1830(p339, "Ready Chest ESP", "EspChests", "espChests")
			v1830(p339, "Grass ESP (Shows What Lives There)", "EspGrass", "espGrass")
			v1830(p339, "Shops, Healers And Stations ESP", "EspPoi", "espPoi")
			v1830(p339, "Player ESP", "EspPlayers", "espPlayers")
			v1826(p339, "ESP Max Distance", "EspDist", 100, 5000, 1500, 50, v1816("espDist"))
		end)
		p339:Section("World")
		v1815("World", function()
			v1825(p339, "Full Bright", "FullBright", function(p340)
				spilled.t3.fullBright = p340
				t123.bright(p340)
			end)
		end)
		p339:Section("Camera")
		v1815("Camera", function()
			v1825(p339, "Custom Field Of View", "FovOn", function(p341)
				spilled.t3.fovOn = p341
				t123.fov()
			end)
			v1826(p339, "Field Of View", "Fov", 40, 120, 90, 1, function(p342)
				spilled.t3.fov = p342
				t123.fov()
			end)
		end)
	end
	local function v1913(p343)
		p343:Section("Protection")
		v1815("Protection", function()
			v1830(p343, "Anti AFK", "AntiAfk", "antiAfk")
			v1830(p343, "Auto Reconnect On Kick", "AutoReconnect", "autoReconnect")
			v1825(p343, "Block Duel And Party Invites", "BlockInvites", function(p344)
				spilled.t3.blockInvites = p344

				local v1914 = p344 and "NoOne"

				v1914 = v1914 or "Everyone"
				task.spawn(t24.req, "SETTINGS_DUEL_INVITE", 8, v1914)
				task.spawn(t24.req, "SETTINGS_PARTY_INVITE", 8, v1914)
			end)
			v1825(p343, "Fastest Dialogue", "FastDialogue", function(p345)
				spilled.t3.fastDialogue = p345
				task.spawn(t24.req, "SETTINGS_DIALOGUE_SPEED", 8, p345 and 2 or 1)
			end)
		end)
		p343:Section("Movement")
		v1815("Movement", function()
			v1830(p343, "Custom Walk Speed", "WsOn", "wsOn")
			v1826(p343, "Walk Speed", "Ws", 16, 120, 24, 1, v1816("ws"))
			v1830(p343, "Custom Jump Power", "JpOn", "jpOn")
			v1826(p343, "Jump Power", "Jp", 50, 200, 60, 5, v1816("jp"))
			v1830(p343, "Infinite Jump", "InfJump", "infJump")
			v1830(p343, "Noclip", "Noclip", "noclip")
			v1830(p343, "Fly", "Fly", "fly")
			v1826(p343, "Fly Speed", "FlySpeed", 10, 200, 60, 5, v1816("flySpeed"))
		end)
	end
	local function v1915(p346)
		p346:Section("Performance")
		v1815("Performance", function()
			v1825(p346, "FPS Cap", "FpsCapOn", function(p347)
				spilled.t3.fpsCapOn = p347

				if p347 then
					if not v1426(v34(spilled.t3.fps, 240)) then
						v28("Performance", "Your executor can't change the FPS cap.", "Warning")
					end

					spilled.t2.fpsSet = true
				else
					v1426(0)
				end
			end)
			v1826(p346, "Max FPS", "Fps", 10, 360, 240, 5, function(p348)
				spilled.t3.fps = p348

				if spilled.v17("fpsCapOn") then
					v1426(p348)
				end
			end)
			v1825(p346, "No Rendering", "NoRender", function(p349)
				pcall(function()
					spilled.RunService:Set3dRenderingEnabled(not p349)
				end)
			end)
			v1825(p346, "Hide Particles", "NoParticles", function(p350)
				spilled.t3.noParticles = p350
				t123.particles(p350)
			end)
			v1825(p346, "Low Graphics", "LowGraphics", function(p351)
				spilled.t3.lowGraphics = p351
				t123.graphics(p351)
			end)
			v1830(p346, "Stop Rendering When Roblox Is In The Background", "BgNoRender", "bgNoRender")
			v1825(p346, "Hide Other Players", "HideOthers", function(p352)
				spilled.t3.hideOthers = p352
				t123.others()
			end)
		end)
	end
	local function v1916(p353)
		p353:Section("Overview")
		v1815("Overview", function()
			v1813(v1828(p353, "Server Info", "Checking..."), t21.server, 1)
		end)
		p353:Section("Server")
		v1815("Server", function()
			v1825(p353, "Auto Hop When Ping Is High", "PingHop", function(p354)
				spilled.t3.pingHop = p354
				t125.since = nil
			end)
			v1826(p353, "Max Ping (ms)", "HopPing", 150, 1500, 400, 50, v1816("hopPing"))
			v1826(p353, "Rejoin Every (Minutes, 0 = Never)", "RejoinEvery", 0, 720, 0, 15, v1816("rejoinEvery"))
			v1827(p353, "Rejoin", rejoin)
			v1827(p353, "Server Hop", function()
				if not go(false) then
					v28("Server", "No other server found.", "Warning")
				end
			end)
			v1827(p353, "Join Smallest Server", function()
				if not go(true) then
					v28("Server", "No other server found.", "Warning")
				end
			end)
		end)
		p353:Section("Utility")
		v1815("Utility", function()
			v1827(p353, "Copy Job Id", function()
				spilled.v16:Copy(game.JobId)
			end)
		end)
	end

	do
		local function v1917()
			if not spilled.t2.alive then
				return
			end

			spilled.t2.alive = false
			table.clear(t5)
			pcall(t36.stop)
			pcall(t42.unhook)
			pcall(t22.clear)
			pcall(t154.destroy)
			spilled.t3.wsOn = false
			spilled.t3.jpOn = false
			spilled.t3.noclip = false
			spilled.t3.fly = false
			pcall(t39.step)
			spilled.t3.fovOn = false
			pcall(t123.fov)
			pcall(t123.bright, false)
			pcall(t123.particles, false)

			if spilled.t2.gfxSaved then
				pcall(t123.graphics, false)
			end

			if spilled.t3.hideOthers then
				spilled.t3.hideOthers = false
				pcall(t123.others)
			end

			if spilled.t2.fpsSet then
				v1426(0)
			end

			pcall(function()
				spilled.RunService:Set3dRenderingEnabled(true)
			end)

			for _, v in ipairs(t4) do
				pcall(function()
					v:Disconnect()
				end)
			end

			table.clear(t4)
			spilled.v8.NEOX_ELEONS_Unload = nil
		end

		do
			local t161 = {}

			pcall(function()
				local PlayerGui = spilled.LocalPlayer:FindFirstChildOfClass("PlayerGui")

				for _, child in ipairs(PlayerGui:GetChildren()) do
					t161[child] = true
				end
			end)
			v1821 = spilled.v16:CreateWindow({
				Title = "NEOX HUB",
				Subtitle = "Eleons",
				Keybind = "RightControl",
				Size = UDim2.fromOffset(720, 480),
				ResetOnUnload = true,
				ErrorNotifications = false,
				Loading = {
					Title = "NEOX HUB",
					Text = "Loading Eleons"
				},
				ConfigurationSaving = {
					Enabled = true,
					FolderName = "NEOX HUB",
					FileName = "Eleons",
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
						DiscordLink = "https://discord.gg/uC5e2NWFQX"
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
							Tag = "Dec 23, 2026",
							Changes = {
								"Added Full Auto Farm (battles, catching, healing, chests, quests and eggs together)",
								"Added Auto Find Wild Battles In Grass with Nearest Grass or Grass With My Wanted Eleons",
								"Added Auto Walk Into Roaming Eleons",
								"Added Auto Fight Apex Bosses",
								"Added Auto Heal My Party With Items, Auto Revive and Auto Go To A Healer",
								"Added Auto Battle with smart moves (type matchups, power, accuracy and same-type bonus)",
								"Added Skip Battle Animations, Faster Battles, Skip The Victory Screen and Skip Black Fade Screens",
								"Added Auto Learn Stronger Skills, Use Healing Items In Battle and Smart Swap",
								"Added Catch Shinies, Catch Missing Pedia Eleons, Catch By Rarity, Catch By Eleon and Catch Everything",
								"Added Best or Cheapest Plate, Weaken Before Catching and Run From Unwanted Eleons",
								"Added Auto Hatch And Restart Eggs, Egg Picker, Shiny Charms and Lobby Egg Trips",
								"Added Auto Claim Quests, Pedia Rewards, Mail and Gifts",
								"Added Auto Open Chests and Auto Open Capsules",
								"Added Auto Play Astral Runs with room picks and floor exit",
								"Added Fallen Petal Egg Event auto buy",
								"Added Fast Travel to every route and handy teleports",
								"Added Apex, Roaming Eleon, Chest, Grass and Player ESP",
								"Added Webhook alerts for catches, shinies, Apex fights, losses and progress reports",
								"Added Stats, Player, Performance and Server tabs",
								"Added Quick Setups: Shiny Hunt, Pedia Hunt and Leveling (one click)",
								"Added Reset My Character If The Farm Gets Stuck",
								"Added Party tab with Always Lead With (Strongest Healthy or Lowest Level)",
								"Added Auto Spend Training Points with Training Plans",
								"Added Auto Release Extra Eleons (keeps shinies, party and your best of each)",
								"Added Auto Use Boosts When They Run Out",
								"Added Shop tab with Auto Buy Plates and Heal Potions when you run low",
								"Full Auto Farm now restocks plates and potions",
								"Added Auto Cut Vines",
								"Added webhook alert when the farm gets stuck",
								"Added Levels Gained, Shop Buys, Released and Vines Cut to Stats",
								"Added Auto Travel To Routes With Missing Pedia Eleons",
								"Added Grass With Eleons Missing From My Pedia",
								"Added Pedia Helper (missing Eleons here and the best route for your Pedia)",
								"Added Alert Me When An Apex Boss Wakes Up (and webhook)",
								"Auto Battle now cures status effects with your antidotes",
								"Auto Battle now revives fainted Eleons in trainer battles",
								"Auto Battle now finishes low health foes with its most accurate move",
								"Auto Battle now gets itself unstuck if a battle freezes",
								"Added Block Duel And Party Invites and Fastest Dialogue",
								"Healer now skips healers that are on cooldown",
								"Faster and lighter checks for your bag and party",
								"Auto Battle now uses the real damage formula (your stats, its defense, type, same-type bonus)",
								"Auto Battle now always picks a move that knocks the foe out when it can",
								"Weaken Before Catching now never knocks it out and stops at your chosen health",
								"Added Weaken Until Health Is Below slider",
								"Smart Swap now swaps to a party Eleon with a much better matchup in trainer battles",
								"Added Encounter Speed slider",
								"Battle Speed now goes up to 20x",
								"Added Server Hop When No Apex Is Awake",
								"Added Max Speed Setup (one click)",
								"Added encounters and battles per hour to Stats",
								"Added Auto Craft These Items When I Have The Materials",
								"Added Keep At Least This Many Credits",
								"Added Auto Buy From The Battle Shop With Battle Points",
								"Added Auto Use Experience Items On My Lowest Level Eleon with a level cap",
								"Auto Buy Plates now crafts Hexaplates when there is no shop on the map",
								"Added Crafted to Stats",
								"Added Auto Evolve With Evolution Items",
								"Added Live Grass Odds (the game's own radar, shows new Eleons)",
								"Added Evolved to Stats",
								"Grass picking for wanted or missing Eleons now uses the live odds",
								"Added Pause Auto Battle On Shinies So I Can Catch Them Myself",
								"Auto Battle now switches to a safe move if the game refuses its pick twice",
								"Fixed Walk Speed getting reset by the game's sprint system",
								"Pedia route check runs less often (less lag)",
								"Added Auto Pick Gym Puzzle Flowers",
								"Added Shops, Healers And Stations ESP",
								"Added teleports to the nearest shop, training station, stat reroll station and Astral portal",
								"Added Flowers to Stats",
								"Auto Cut Vines now learns Cut from the scissors first",
								"Full Auto Farm now pauses during dialogue, cutscenes, evolutions, hatching and respawns instead of breaking them",
								"Added Auto Skip Dialogue And Cutscenes (Full Auto Farm does it too)",
								"Full Auto Farm now remembers the last route with grass and goes back there from towns and the Lobby",
								"Full Auto Farm now plays Astral runs when you are in one",
								"Never knocks out a shiny when you have no plates for it, waits and alerts you instead",
								"Warns you when your Eleon storage is full",
								"Teleports now slow down by themselves if the game pushes you back",
								"Added Teleport Status",
								"Auto Heal now also cures status effects outside of battle",
								"Added Farm Check (shows what works on your map and executor)",
								"Added Farm Log (last 25 things the farm did, including any errors)",
								"Added Copy Farm Log button for easy bug reports",
								"Added Stop Catching An Eleon Once I Own This Many",
								"Added Play A Sound When A Shiny Appears",
								"Added Stop The Farm When I Catch A Shiny",
								"Added Stop The Farm After Catching",
								"Added Rejoin Every (works with Keep Farming After Travel)",
								"Added Auto Answer Merge Questions (Full Auto Farm says no so it never gets stuck)",
								"Added Auto Give Experience Held Items (lead or whole party)",
								"Added Auto Salvage with a keep amount",
								"Added Auto Buy More Storage With Credits",
								"Added Auto Claim Astral Form Rewards (part of Full Auto Farm)",
								"Added Stop The Farm When I Catch One Of My Picked Eleons",
								"Added Stop The Farm When My Lead Reaches Level",
								"Added Auto Pick Survival Cards with 4 pick styles (part of Full Auto Farm)",
								"Added auto use for Survival item cards",
								"Added Auto Ready Up For Gym Battles",
								"Added Auto Stat Reroll with a stat goal, stat locking and a reroll limit",
								"Added Auto Use The Best Moves (swaps in stronger remembered moves with type coverage)",
								"Added No Cutscenes (evolutions, egg hatching, capsules, story scenes, encounter scenes, victory screen and fades)",
								"Full Auto Farm now skips every cutscene by itself",
								"Rebuilt grass farming: it now finds the shaking grass and walks into it like a real player, so encounters start instead of getting stuck on cooldown",
								"Story grass patches that never give encounters are skipped",
								"Added Auto Story (follows the quest marker, talks to NPCs and finishes story steps)",
								"Full Auto Farm now does the main story by itself and farms grass whenever a story step needs a stronger team",
								"Dialogue skip now works inside battles too (tutorial lines no longer get stuck)",
								"Auto Story now does craft, buy and travel steps by itself",
								"Buttons are now pressed directly instead of clicking the screen, so nothing else gets clicked by mistake",
								"Auto Story travels straight to the next place when the quest marker points to another map",
								"Added Never Lose: runs from wild Eleons 5+ levels higher or when about to faint, swaps out dying Eleons, skips catching Eleons 10+ levels higher (part of Full Auto Farm)",
								"Added Go To A Healer When My Lead Is Below, heals much earlier now so the party stops fainting",
								"Auto presses OK, Accept, Claim, Collect and Continue on popups (quest offers, rewards, fainted screen) and never closes a popup before accepting it",
								"Story now comes before chests and other side tasks, and talks to quest NPCs properly",
								"Dialogue choices are picked by itself (Accept, Yes, Battle and Continue first, Close to leave shops and chats)",
								"Story steps that need a higher player level (like Reach level 15 or locked gates) now farm battles until you get there, then carry on",
								"Farm Status now shows your player level",
								"In the Lobby the farm now travels to a route to farm (the story route, your last route or Lush Longtrail) instead of walking off and getting teleported back",
								"Fixed double battles: attacks now go to the enemy that is still standing instead of the fainted one, and both of your Eleons focus the weakest enemy",
								"Safer travel: the farm now flies over the map instead of straight through hills and the void, so the game stops pulling you back and fewer trainers and wild Eleons jump you on the way",
								"The farm now learns places the game pulls you back from (locked gates and areas) and stops going there for 5 minutes, farming battles instead",
								"Fixed the teleport back while travelling: the game resets you after 6 seconds of falling, the farm and Fly now stop that from triggering",
								"Full Auto Farm now puts your strongest healthy Eleon first, and swaps to it in battle instead of running when the wild Eleon is too strong for the one out",
								"Added an on-screen farm status bar that shows what the farm is doing right now (shown with Full Auto Farm, or turn it on in Auto Farm)",
								"Fixed getting stuck in the Lobby: it no longer tries locked places, it remembers your last farming route even after rejoining, and tries the next route if one is locked",
								"Level goals now stick until you reach them (even if the quest tracker hides during battles), and locked places that say what level they need are remembered",
								"Added Best Grass For Leveling: Full Auto Farm picks the grass with the highest level Eleons your team can still beat for the most XP",
								"Full Auto Farm closes menus that block it (crafting, shop and others)"
							}
						} }
					} }
				}
			})
			t20.hubGuis = {}
			task.delay(1, function()
				pcall(function()
					local PlayerGui = spilled.LocalPlayer:FindFirstChildOfClass("PlayerGui")

					for _, child in ipairs(PlayerGui:GetChildren()) do
						if not t161[child] then
							t20.hubGuis[child] = true
						end
					end
				end)
			end)
		end

		spilled.v8.NEOX_ELEONS_Unload = function()
			v1917()
			pcall(function()
				spilled.v16:Destroy()
			end)
		end
		pcall(function()
			spilled.v16:OnUnload(v1917)
		end)
	end

	pcall(function()
		v1821:HeaderButton({
			Icon = "discord",
			Tooltip = "Copy Discord invite",
			Callback = function()
				spilled.v16:Copy("https://discord.gg/uC5e2NWFQX")
			end
		})
	end)

	local function v1927(p355, p356)
		local _

		return setmetatable({}, {
			__index = function(p357, p358)
				local v1931 = p355[p358]

				if type(v1931) ~= "function" then
					return v1931
				end

				local function v1932(...)
					local ok, result = pcall(v1931, p355, select(2, ...))

					if ok then
						return result
					end

					v28("NEOX HUB", p356 .. ": " .. tostring(result), "Error")

					return nil
				end

				return v1932
			end
		})
	end
	local function v1935(p359, p360, p361, p362)
		local _

		return p359:Tab({
			Title = p360,
			Icon = p361,
			Build = function(p363)
				v1814(p360, function()
					p362(v1927(p363, p360))
				end)
			end
		})
	end

	local v1939 = v1821:TabSection({
		Title = "Main"
	})

	do
		v1935(v1939, "Auto Farm", "zap", v1818)
		v1935(v1939, "Battle", "swords", v1831)
		v1935(v1939, "Catch", "target", v1819)
		v1935(v1939, "Party", "users", v1832)
		v1935(v1939, "Eggs", "egg", v1820)
		v1935(v1939, "Shop", "shopping-cart", v1833)
		v1935(v1939, "Rewards", "gift", v1834)
		v1935(v1939, "Astral World", "sparkles", v1835)
		v1935(v1939, "Event", "flower", v1836)
		v1935(v1939, "Stats", "trophy", v1837)
		v1935(v1939, "Webhook", "bell", v1838)
	end

	local v1940 = v1821:TabSection({
		Title = "Utility"
	})

	v1935(v1940, "Travel", "map-pin", v1897)
	v1935(v1940, "Visuals", "eye", v1912)
	v1935(v1940, "Player", "user", v1913)
	v1935(v1940, "Performance", "gauge", v1915)
	v1935(v1940, "Server", "server", v1916)
end

do
	local t162 = {
		file = "NEOX HUB/Eleons_AutoLoad.txt"
	}

	t162.get = function()
		local ok, result = pcall(function()
			if type(isfile) == "function" and isfile(t162.file) then
				return readfile(t162.file)
			end

			return nil
		end)
		local v1944 = ok and type(result) == "string" and result:gsub("^%s+", ""):gsub("%s+$", "") or nil
		local v1945 = v1944 ~= "" and v1944 or nil

		return v1945
	end
	t162.set = function(p364)
		pcall(function()
			if not (type(isfolder) ~= "function" or type(makefolder) ~= "function" or isfolder("NEOX HUB")) then
				makefolder("NEOX HUB")
			end

			if not p364 or p364 == "" or p364 == "None" then
				if type(delfile) == "function" and type(isfile) == "function" and isfile(t162.file) then
					delfile(t162.file)
				end
			else
				writefile(t162.file, p364)
			end
		end)
	end
	t162.list = function()
		local t163 = { "None" }
		local ok, result = pcall(function()
			return v1821:ListConfigs()
		end)
		local v1949 = ok and type(result) == "table" and result or {}

		for _, v in ipairs(v1949) do
			table.insert(t163, v)
		end

		return t163
	end

	local t164 = {}

	local function v1953()
		for _, v in ipairs(t155) do
			if type(v) == "table" and v.Value == true and type(v.Set) == "function" then
				pcall(v.Set, v, false)
			end
		end

		for k, v in pairs(spilled.t3) do
			if v == true and (k:sub(1, 4) == "auto" or k == "fullFarm") then
				spilled.t3[k] = false
			end
		end

		t36.stop()
	end

	v1814("Settings", function()
		local v1958 = v1821:SettingsTab({
			Server = false
		})

		v1958:Section("Auto Load")

		local v1959 = t162.get()
		local v1960 = v1958:Dropdown({
			Title = "Auto Load This Config When The Script Starts",
			Values = t162.list(),
			Value = v1959,
			Callback = function(p365)
				if type(p365) == "table" then
					p365 = p365[1]
				end

				t162.set(p365)

				if p365 and p365 ~= "None" then
					v28("Auto Load", "\"" .. tostring(p365) .. "\" will load every time the script starts.", "Success")
				end
			end
		})

		v1958:Button({
			Title = "Refresh Config List",
			Callback = function()
				pcall(function()
					v1960:Refresh(t162.list(), true)
				end)
			end
		})
		v1958:Section("Keybinds")

		local function v1961(p366, p367, p368)
			t164[p367] = {
				element = v1958:Keybind({
					Title = p366,
					Flag = p367,
					Callback = function()
					end
				}),
				run = function()
					if not t20.els[p368] then
						pcall(function()
							v1821:BuildAllTabs()
						end)
					end

					local v1962 = t20.els[p368]

					if v1962 then
						v1962:Set(not v1962.Value)
						v28("NEOX HUB", p366:gsub(" Key$", "") .. (v1962.Value and " on" or " off"), v1962.Value and "Success" or "Info")
					end
				end
			}
		end

		v1961("Full Auto Farm Key", "FullFarmKey", "FullFarm")
		v1961("Auto Battle Key", "AutoBattleKey", "AutoBattle")
		v1961("Auto Find Wild Battles Key", "AutoWildKey", "AutoWild")
		v1961("Skip Battle Animations Key", "SkipAnimKey", "SkipAnim")
		t164.StopAllKey = {
			element = v1958:Keybind({
				Title = "Stop Everything Key",
				Flag = "StopAllKey",
				Callback = function()
				end
			}),
			run = function()
				v1953()
				v28("NEOX HUB", "Stopped every auto feature.", "Warning")
			end
		}
	end)

	local function v1963(p369)
		local element = p369 and p369.element

		if type(element) ~= "table" then
			return nil
		end

		local Value = element.Value

		if Value == nil then
			if type(element.Get) == "function" then
				local ok, result = pcall(element.Get, element)

				Value = ok and result or nil
			end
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
		local v1970 = ok and result or nil

		return v1970
	end

	pcall(function()
		v19(spilled.UserInputService.InputBegan, function(p370)
			if p370.UserInputType == Enum.UserInputType.Keyboard and not spilled.UserInputService:GetFocusedTextBox() then
				local KeyCode = p370.KeyCode

				task.defer(function()
					local u1972 = false

					pcall(function()
						u1972 = v1821._consumedKey == KeyCode or v1821._consumedAt and os.clock() - v1821._consumedAt < 0.3
					end)

					if u1972 then
						return
					end

					for _, v in pairs(t164) do
						local element = v.element

						if (type(element) ~= "table" or not element.Listening) and v1963(v) == KeyCode then
							task.spawn(pcall, v.run)
						end
					end
				end)

				return
			end
		end)
	end)
	task.spawn(function()
		local now = os.clock()

		while spilled.t2.alive and os.clock() - now < 30 and (not t24.mod(t23.GD, 2) or not t25.get()) do
			task.wait(0.5)
		end

		t32.inv()
		pcall(t25.prime)
		task.wait(0.5)

		local t165 = {}

		pcall(function()
			t165 = table.clone(v1821.Tabs or {})
		end)

		for _, v in ipairs(t165) do
			if spilled.t2.alive then
				pcall(function()
					v:Build()
				end)
				task.wait()

				continue
			end

			return
		end

		pcall(function()
			v1821:BuildAllTabs()
		end)
		pcall(function()
			if t20.catchSpecies then
				t20.catchSpecies:Refresh(t28.allNames(), true)
			end

			if t20.catchRarities then
				t20.catchRarities:Refresh(t28.allRarities(), true)
			end

			if t20.route then
				t20.route:Refresh(t12.routes(), true)
			end

			if t20.farmRoute then
				t20.farmRoute:Refresh(t12.routes(), true)
			end

			if t20.eggPick then
				t20.eggPick:Refresh(t19.eggNames(), true)
			end

			if t20.releaseRarities then
				t20.releaseRarities:Refresh(t28.allRarities(), true)
			end

			if t20.boostItems then
				t20.boostItems:Refresh(t99.names(), true)
			end

			if t20.craftItems then
				t20.craftItems:Refresh(t15.names("Crafting"), true)
			end

			if t20.battleBuys then
				t20.battleBuys:Refresh(t15.names("Battle"), true)
			end

			if t20.salvageItems then
				t20.salvageItems:Refresh(t130.names(), true)
			end
		end)

		local v1980 = t162.get()

		if v1980 and spilled.t2.alive then
			local ok, result, result2 = pcall(function()
				return v1821:LoadConfig(v1980)
			end)

			if ok and result then
				v28("Auto Load", "Loaded config \"" .. v1980 .. "\".", "Success")
			else
				v28("Auto Load", "Could not load \"" .. v1980 .. "\": " .. tostring(result2 or result), "Warning")
			end
		end

		task.wait(0.5)
		pcall(t13.apply)
	end)
end

t73.MOVERS = {
	{
		"Healing my party",
		t50.mover
	},
	{
		"Restocking at the shop",
		t89.mover
	},
	{
		"Doing the story",
		t151.mover
	},
	{
		"Fighting an Apex boss",
		t68.mover
	},
	{
		"Opening chests",
		t70.mover
	},
	{
		"Cutting vines",
		t101.mover
	},
	{
		"Picking puzzle flowers",
		t113.mover
	},
	{
		"Egg trip to the Lobby",
		t19.mover
	},
	{
		"Walking into roaming Eleons",
		t66.mover
	},
	{
		"Wild grass battles",
		t54.mover
	}
}
pcall(function()
	v19(spilled.LocalPlayer.CharacterAdded, function()
		t36.stop()
		t39.flyMover = nil

		if spilled.v17("hideOthers") then
			task.wait(1)
			t123.others()
		end
	end)
end)
pcall(function()
	v19(spilled.Players.PlayerAdded, function(p371)
		v19(p371.CharacterAdded, function()
			if spilled.v17("hideOthers") then
				task.wait(1)
				t123.others()
			end
		end)
	end)
end)

do
	pcall(function()
		v19(spilled.UserInputService.WindowFocusReleased, function()
			if spilled.t3.bgNoRender then
				spilled.t2.bgOff = true
				spilled.RunService:Set3dRenderingEnabled(false)
			end
		end)
		v19(spilled.UserInputService.WindowFocused, function()
			if spilled.t2.bgOff then
				spilled.t2.bgOff = false
				spilled.RunService:Set3dRenderingEnabled(true)
			end
		end)
	end)
end

v19(spilled.LocalPlayer.Idled, function()
	if spilled.t3.antiAfk then
		spilled.VirtualUser:CaptureController()
		spilled.VirtualUser:ClickButton2(Vector2.new())
	elseif spilled.t3.fullFarm then
		spilled.VirtualUser:CaptureController()
		spilled.VirtualUser:ClickButton2(Vector2.new())

		return
	end
end)
pcall(function()
	v19(spilled.GuiService.ErrorMessageChanged, function()
		if spilled.t3.autoReconnect then
			task.delay(4, rejoin)
		end
	end)
end)
pcall(function()
	v19(spilled.LocalPlayer.OnTeleport, function(p372)
		if spilled.v17("keepFarming") and p372 == Enum.TeleportState.Started then
			t13.save()
		end
	end)
end)
v19(spilled.UserInputService.JumpRequest, t39.jump)
v19(spilled.RunService.Stepped, t39.noclipFrame)
v19(spilled.RunService.RenderStepped, t39.flyFrame)
v23("Battle", 0.1, t42.step)
v23("Farm", 0.3, t73.step)
v23("Rewards", 5, t74.step)
v23("Eggs", 3, t19.step)
v23("EventEgg", 5, t83.step)
v23("Astral", 1, t85.step)
v23("Watch", 2, t122.step)
v23("Esp", 0.5, t22.step)
v23("AfkPulse", 50, ({
	afkPulse = function()
		if not (spilled.v17("antiAfk") or spilled.v17("fullFarm")) then
			return
		end

		pcall(function()
			spilled.VirtualUser:CaptureController()
			spilled.VirtualUser:ClickButton2(Vector2.new())
		end)
	end
}).afkPulse)
v23("PingHop", 2, t125.step)
v23("Body", 0.25, t39.step)
v23("Fov", 1, t123.fov)
v23("Team", 3, t92.step)
v23("Train", 3, t93.step)
v23("Release", 5, t94.step)
v23("Boost", 10, t99.step)
v23("Guard", 5, t103.step)
v23("Levels", 10, t21.levels)
v23("ApexWatch", 3, t68.watch)
v23("BattleClean", 60, t42.cleanup)
v23("Craft", 4, t15.step)
v23("BattleShop", 8, t15.battleShop)
v23("XpFeed", 3, t15.feedXp)
v23("Evolve", 4, t110.step)
v23("Skip", 0.5, t116.step)
v23("Rejoin", 30, t17.rejoinStep)
v23("Merge", 0.5, t127.step)
v23("Held", 4, t128.step)
v23("Salvage", 1.5, t130.step)
v23("Storage", 10, t132.step)
v23("Goals", 5, t134.step)
v23("Survival", 1, t135.step)
v23("Gym", 3, t136.step)
v23("Reroll", 1, t137.step)
v23("Moves", 3, t141.step)
v23("Cutscene", 1, t148.step)
v23("Unstick", 1, t151.unstick)
v23("Popup", 1, t126.step)
v23("Overlay", 0.3, t154.step)