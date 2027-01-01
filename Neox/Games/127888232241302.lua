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
	HttpService = game:GetService("HttpService")
}
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local LocalPlayer = spilled.Players.LocalPlayer
local v11

do
	local function v12()
		local ok, result = pcall(function()
			return getgenv()
		end)
		local _G_ = ok and type(result) == "table" and result or _G

		return _G_
	end

	v11 = v12()
end

if type(v11.NEOX_APL_Unload) == "function" then
	pcall(v11.NEOX_APL_Unload)
end

local v16

do
	local function v17()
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

	v16 = v17()
end

if not v16 then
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
	paused = false,
	tried = {},
	startClock = os.clock(),
	lastGems = nil,
	stats = {
		gems = 0,
		summons = 0,
		pulls = 0,
		mythics = 0,
		secrets = 0,
		legendaries = 0,
		newUnits = 0,
		stages = 0,
		storyLost = 0,
		raids = 0,
		raidsLost = 0,
		rushes = 0,
		elems = 0,
		bosses = 0,
		gbosses = 0,
		claims = 0,
		dupes = 0,
		awakens = 0,
		scrolls = 0,
		medals = 0,
		mythicCrafts = 0,
		salvaged = 0,
		upgrades = 0,
		breaks = 0,
		reforges = 0,
		crafted = 0,
		equips = 0,
		crests = 0,
		hatched = 0,
		fused = 0,
		petsSold = 0,
		spins = 0,
		revives = 0,
		retries = 0,
		tavern = 0,
		meals = 0,
		donated = 0,
		mails = 0,
		codes = 0,
		teamSwaps = 0,
		locked = 0,
		secretUses = 0,
		rerolls = 0,
		fixes = 0,
		vouchers = 0
	}
}
local t3 = {
	paused = false,
	farmDelay = 1.5,
	unitDelay = 3,
	gemReserve = 0,
	oreReserve = 0,
	prioWB = 1,
	prioGBoss = 2,
	prioElem = 3,
	prioRush = 4,
	prioRaid = 5,
	prioStory = 6,
	restOn = false,
	restLosses = 3,
	restMinutes = 5,
	autoStory = false,
	storyMode = nil,
	storyDiff = nil,
	storyStage = nil,
	storyGate = false,
	storyGatePct = 100,
	autoRaid = false,
	raidBoss = nil,
	raidBosses = {},
	raidDiff = nil,
	raidDiffMode = nil,
	raidMedal = false,
	raidLimit = 0,
	autoRush = false,
	rushContinue = false,
	rushBankAt = 0,
	rushGate = false,
	autoElem = false,
	elemBosses = {},
	elemKeys = false,
	ekeyReserve = 0,
	elemTeam = false,
	elemSlot = 2,
	autoWB = false,
	autoBags = false,
	autoGuildBoss = false,
	autoSecret = false,
	secretGate = false,
	waveReset = false,
	waveAt = 50,
	autoUlt = false,
	setSpeed = false,
	speedPick = nil,
	autoGear = false,
	autoTarget = false,
	targetMode = nil,
	hideFx = false,
	autoRevive = false,
	reviveReserve = 0,
	reviveLimit = 0,
	autoRetry = false,
	autoSummon = false,
	sumBanners = {},
	sumAmount = nil,
	sumTier = nil,
	sumLimit = 0,
	sumStop = {},
	sumStopMythic = false,
	sumStopNew = false,
	autoFree = false,
	skipAnim = false,
	autoBestTeam = false,
	teamMode = nil,
	teamHealer = false,
	teamTank = false,
	teamLocked = {},
	autoDupe = false,
	autoAwaken = false,
	awakenRarities = {},
	autoMedal = false,
	autoScroll = false,
	scrollTarget = nil,
	scrollPick = {},
	scrollSizes = {},
	scrollReserve = 0,
	scrollOrder = nil,
	autoMythic = false,
	mythicPick = {},
	mtokenReserve = 0,
	bondFocus = nil,
	autoBond = false,
	autoEquipGear = false,
	autoUpgradeGear = false,
	gearTarget = 5,
	autoBreak = false,
	autoReforge = false,
	reforgeGrade = nil,
	autoSalvage = false,
	salvageRarities = {},
	salvageGrades = {},
	salvageKeepUpgraded = false,
	salvageKeep = 0,
	autoCraft = false,
	craftRarities = {},
	autoCrest = false,
	crestTarget = nil,
	crestReserve = 0,
	autoEggs = false,
	autoBeast = false,
	eggReserve = 0,
	beastReserve = 0,
	hatchBatch = 10,
	autoPetEquip = false,
	autoPetFuse = false,
	autoPetSell = false,
	petSellRarities = {},
	petKeep = 0,
	autoCapsule = false,
	capsuleReserve = 0,
	autoTavern = false,
	tavernHours = 24,
	autoMeal = false,
	meal = nil,
	gemMeal = false,
	autoCook = false,
	cookMeals = {},
	cookStock = 5,
	autoJoinGuild = false,
	guildId = "",
	autoGuild = false,
	autoGuildQuests = false,
	autoGuildChest = false,
	autoDonate = false,
	donateAmount = nil,
	autoGuildShop = false,
	guildItems = {},
	gtokenReserve = 0,
	autoDaily = false,
	autoOffline = false,
	autoQuests = false,
	autoIndex = false,
	autoGroup = false,
	autoMail = false,
	autoCodes = false,
	autoTutorial = false,
	hideScreen = false,
	lowGraphics = false,
	bgNoRender = false,
	fpsCapOn = false,
	fps = 60,
	webhook = "",
	hookPing = false,
	pingId = "",
	hookRarities = {},
	hookMythic = false,
	hookSecret = false,
	hookNew = false,
	hookAllPulls = false,
	hookStop = false,
	hookGearDrops = false,
	hookPetDrops = false,
	hookRaid = false,
	hookStage = false,
	hookKick = false,
	hookReport = false,
	hookEvery = 30,
	pingHop = false,
	hopPing = 400,
	antiAfk = true,
	prioArena = 7,
	prioSpeed = 8,
	autoPetExtras = false,
	teamUps = false,
	bagGuardGear = false,
	bagGuardPets = false,
	bagFree = 10,
	autoReconnect = false,
	stuckFix = false,
	rejoinOn = false,
	rejoinHours = 3,
	lockGear = false,
	lockGearRarities = nil,
	lockPets = false,
	lockPetRarities = nil,
	lockShiny = false,
	useSecret = false,
	autoBondTeam = false,
	tavernReroll = false,
	hookWB = false,
	sumStartAt = 0
}
local v27

do
	v27 = function(p1)
		return t3[p1] == true
	end
end

local t4 = {}
local t5 = {}

local function v30(p2, p3)
	local connection = p2:Connect(function(...)
		pcall(p3, ...)
	end)

	table.insert(t4, connection)

	return connection
end
local function v32(p4, p5, p6)
	if t5[p4] then
		return
	end

	local t6 = {}

	t5[p4] = t6
	task.spawn(function()
		while t2.alive and t5[p4] == t6 do
			if not t2.paused or p4 == "Watch" or p4 == "AntiAfk" then
				pcall(p6)
			end

			if t5[p4] ~= t6 then
				break
			end

			task.wait(p5 and p5 > 0 and p5 or nil)
		end
	end)
end

local v34

do
	v34 = function(p7)
		t5[p7] = nil
	end
end

local function v35(p8, p9, p10)
	if t3.muteNotes and p10 ~= "Error" then
		return
	end

	pcall(function()
		v16:Notify(p8, p9, p10 or "Info", 4)
	end)
end
local function v36(p11, p12)
	local v37 = t2.tried[p11]

	if v37 then
		if os.clock() < v37 then
			return true
		end
	end

	if p12 then
		t2.tried[p11] = os.clock() + p12
	end

	return false
end

local v38

do
	v38 = function(p13, p14)
		return tonumber(p13) or p14 or 0
	end
end

local v39

do
	v39 = function(p15)
		local v40 = math.max(math.floor(p15), 0)
		local v41 = v40 // 3600
		local v42 = v40 % 3600 // 60
		local v43 = v40 % 60

		if v41 > 0 then
			return string.format("%dh %02dm", v41, v42)
		end

		return string.format("%dm %02ds", v42, v43)
	end
end

local function v44(p16)
	local v45 = math.floor(v38(p16, 0))
	local v46 = tostring(math.abs(v45)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")

	return (v45 < 0 and "-" or "") .. v46
end
local function v47()
	local ok, result = pcall(function()
		return workspace:GetServerTimeNow()
	end)
	local now = ok and result or os.time()

	return now
end

local t7 = {
	saved = nil
}

do
	t7.apply = function(p17)
		if p17 and not t7.saved then
			t7.saved = {
				shadows = Lighting.GlobalShadows
			}
			pcall(function()
				t7.saved.quality = settings().Rendering.QualityLevel
				settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
			end)
			Lighting.GlobalShadows = false
		elseif not p17 and t7.saved then
			local saved = t7.saved

			t7.saved = nil
			Lighting.GlobalShadows = saved.shadows
			pcall(function()
				if saved.quality then
					settings().Rendering.QualityLevel = saved.quality
				end
			end)
		end
	end
end

local v53, v54

do
	local function v55(p18)
		local v56 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p18)
		local ok, result = pcall(function()
			return game:HttpGet(v56)
		end)

		if not ok then
			return {}
		end

		local ok2, result2 = pcall(function()
			return spilled.HttpService:JSONDecode(result)
		end)

		if ok2 and type(result2) == "table" and type(result2.data) == "table" then
			return result2.data
		end

		return {}
	end
	local function v61(p19)
		pcall(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, p19, LocalPlayer)
		end)
	end

	v53 = function(p20)
		local t8 = {}
		local v63 = v55
		local v64 = p20 and "Asc" or "Desc"

		for _, v in ipairs(v63(v64)) do
			if v.id ~= game.JobId then
				if (v.playing or 0) < (v.maxPlayers or 0) then
					if p20 then
						if not ((v.playing or 0) > 0) then
							continue
						end
					end

					table.insert(t8, v)
				end
			end
		end

		if #t8 == 0 then
			return false
		end

		v61(p20 and t8[1].id or t8[math.random(1, #t8)].id)

		return true
	end
	v54 = function()
		if #spilled.Players:GetPlayers() <= 1 then
			pcall(function()
				TeleportService:Teleport(game.PlaceId, LocalPlayer)
			end)
		else
			v61(game.JobId)
		end
	end
end

local function v67(p21)
	if type(setfpscap) == "function" then
		pcall(setfpscap, p21)

		return true
	end

	return false
end

local v68

do
	local function v69(p22, p23)
		pcall(function()
			p22:Set(p23)
		end)
		pcall(function()
			local value = rawget(p22, "_frame")
			local Content = value and value:FindFirstChild("Content", true)

			if Content and Content:IsA("TextLabel") and Content.Text ~= p23 then
				Content.Text = p23
			end
		end)
	end
	local function v72(p24, p25, p26)
		local v73 = p26 or 0.5

		for _, v in ipairs(p25) do
			v.value = nil
			v.busy = false
			v.startedAt = 0
		end

		local function v76()
			local t9 = {}

			for _, v in ipairs(p25) do
				local value = v.value

				if v.busy then
					if os.clock() - v.startedAt > 4 then
						value = "Not responding"
					end
				end

				if value ~= false then
					table.insert(t9, (v.label and v.label .. ": " or "") .. tostring(value or "Checking..."))
				end
			end

			return table.concat(t9, "\n")
		end
		local function v81(p27)
			if p27.busy then
				if os.clock() - p27.startedAt < 4 then
					return
				end
			end

			local now = os.clock()

			p27.busy = true
			p27.startedAt = now
			task.spawn(function()
				local ok, result = pcall(p27.fn)

				if ok and result == false then
					p27.value = false
				elseif ok then
					p27.value = result ~= nil and tostring(result) or "None"
				else
					p27.value = "Error: " .. tostring(result):gsub("^.-:%d+: ", "")
				end

				p27.busy = false
			end)
		end

		if type(p24) ~= "table" then
			return
		end

		local u85

		local function v86()
			local ok, result = pcall(function()
				local value = rawget(p24, "_frame")

				if typeof(value) ~= "Instance" then
					return true
				end

				local Parent = value

				while Parent and Parent:IsA("GuiObject") do
					if not Parent.Visible then
						return false
					end

					Parent = Parent.Parent
				end

				return true
			end)
			local v91 = not ok or result ~= false

			return v91
		end
		local function v92()
			if not t2.alive or not v86() then
				return
			end

			for _, v in ipairs(p25) do
				v81(v)
			end

			local v95 = v76()

			if v95 ~= u85 then
				u85 = v95
				v69(p24, v95)
			end
		end

		v69(p24, v76())

		local n1 = 0
		local connection

		connection = spilled.RunService.Heartbeat:Connect(function()
			if not t2.alive then
				connection:Disconnect()

				return
			end

			if v73 <= os.clock() - n1 then
				n1 = os.clock()
				v92()
			end
		end)
		table.insert(t4, connection)
		task.spawn(function()
			while t2.alive do
				task.wait(v73 * 2)

				if v73 * 2 <= os.clock() - n1 then
					n1 = os.clock()
					v92()
				end
			end
		end)
	end

	v68 = function(p28, p29, p30)
		v72(p28, { {
			fn = p29
		} }, p30)
	end
end

local function v98(p31)
	local function v99(p32)
		if type(p32) == "table" then
			p32 = p32[1]
		end

		t3[p31] = p32
	end

	return v99
end

local t10 = {}

local function v101(p33, p34, p35, p36)
	local v102 = p33:Toggle({
		Title = p34,
		Value = false,
		Flag = p35,
		Callback = function(p37)
			pcall(p36, p37)
		end
	})

	if v102 then
		if p34:sub(1, 5) == "Auto " then
			table.insert(t10, v102)
		end
	end

	return v102
end
local function v103(p38, p39, p40, p41, p42, p43)
	local function v104(p44)
		if p43 then
			pcall(p43, p44)
		end

		if p44 then
			v32(p40, p41, p42)
		else
			v34(p40)
		end
	end

	return v101(p38, p39, p40, v104)
end

local v105

do
	v105 = function(p45, p46, p47, p48, p49, p50, p51, p52)
		local v106 = p45
		local Slider = p45.Slider
		local t11 = {
			Title = p46,
			Step = p51 or 1,
			Value = {
				Min = p48,
				Max = p49,
				Default = p50
			},
			Flag = p47,
			Callback = function(p53)
				pcall(p52, p53)
			end
		}

		return Slider(v106, t11)
	end
end

local function v109(p54, p55, p56)
	local _

	return p54:Button({
		Title = p55,
		Callback = function()
			task.spawn(pcall, p56)
		end
	})
end
local function v112(p57, p58, p59)
	return p57:Paragraph({
		Title = p58,
		Content = p59
	})
end

local t12 = {}
local t13 = {
	since = nil
}

t13.step = function()
	local n2 = 0

	pcall(function()
		n2 = LocalPlayer:GetNetworkPing() * 1000
	end)

	if v38(t3.hopPing, 400) < n2 then
		t13.since = t13.since or os.clock()

		if os.clock() - t13.since > 20 and not v36("pingHop", 60) then
			v35("Server", "Ping is too high, finding a better server...", "Warning")

			if not v53(false) then
				v35("Server", "No other server found.", "Warning")
			end
		end
	else
		t13.since = nil
	end
end

local t14
local t15
local t16
local t17
local t18
local t19 = {
	remote = function(p60)
		local Remotes = spilled.ReplicatedStorage:FindFirstChild("Remotes")

		return Remotes and Remotes:FindFirstChild(p60) or nil
	end
}

t19.fire = function(p61, ...)
	local v123 = t19.remote(p61)

	if v123 then
		if v123:IsA("RemoteEvent") then
			return pcall(v123.FireServer, v123, ...)
		end
	end

	return false
end
t19.invoke = function(p62, p63, ...)
	local v124 = t19.remote(p62)

	if v124 then
		if v124:IsA("RemoteFunction") then
			local v125 = table.pack(...)
			local u126

			task.spawn(function()
				u126 = table.pack(pcall(v124.InvokeServer, v124, table.unpack(v125, 1, v125.n)))
			end)

			local now = os.clock()

			while true do
				if not u126 then
					if os.clock() - now < (p63 or 10) then
						task.wait(0.05)

						continue
					end

					break
				end

				break
			end

			if u126 and u126[1] then
				return u126[2]
			end

			return nil
		end
	end

	return nil
end
t19.ok = function(p64)
	return type(p64) == "table" and p64.ok == true
end
t19.why = function(p65)
	if type(p65) ~= "table" then
		return "No answer from the server"
	end

	local msg = p65.msg or p65.key or p65.reason

	if type(msg) ~= "string" or msg == "" then
		return "Not available right now"
	end

	return (msg:gsub("_", " "):lower():gsub("^%l", string.upper))
end

local t20

t20 = {
	cache = {},
	loading = {},
	get = function(p66)
		local v130 = t20.cache[p66]

		if v130 ~= nil then
			local v131 = v130 or nil

			return v131
		end

		if t20.loading[p66] then
			return nil
		end

		local Shared = spilled.ReplicatedStorage:FindFirstChild("Shared")
		local v133 = Shared and Shared:FindFirstChild(p66)

		if not v133 or not v133:IsA("ModuleScript") then
			return nil
		end

		t20.loading[p66] = true

		local t21

		task.spawn(function()
			local ok, result = pcall(require, v133)

			t21 = {
				ok = ok,
				res = result
			}

			local cache = t20.cache
			local v138 = p66
			local v139

			if ok then
				v139 = type(result) == "table" and result or false
			else
				v139 = false
			end

			cache[v138] = v139
			t20.loading[p66] = nil
		end)

		local now = os.clock()

		while not t21 and os.clock() - now < 4 do
			task.wait(0.05)
		end

		local v141 = t21 and t21.ok and type(t21.res) == "table"

		v141 = v141 and t21.res or nil

		return v141
	end
}
t20.call = function(p67, p68, ...)
	local v142 = t20.get(p67)
	local v143 = v142 and v142[p68]

	if type(v143) ~= "function" then
		return nil
	end

	local v144 = table.pack(pcall(v143, ...))

	if v144[1] then
		return table.unpack(v144, 2, v144.n)
	end

	return nil
end

local function v145(p69)
	local v146 = tostring(p69 or ""):lower()

	return (v146:gsub("(%a)([%w']*)", function(p70, p71)
		return p70:upper() .. p71
	end))
end

local t22 = {
	data = nil,
	dataAt = 0,
	mode = "infinite",
	modeAt = os.clock(),
	endAt = 0,
	lastKind = nil,
	beat = os.clock(),
	wave = 0,
	note = "Idle",
	wbEpoch = nil,
	lossStreak = 0,
	restUntil = 0,
	STATE_KEYS = {
		{
			"dg",
			"dungeon"
		},
		{
			"erush",
			"elem"
		},
		{
			"raid",
			"raid"
		},
		{
			"duel",
			"duel"
		},
		{
			"gboss",
			"gboss"
		},
		{
			"arena",
			"arena"
		},
		{
			"rush",
			"rush"
		},
		{
			"story",
			"story"
		}
	},
	ENDS = {
		storyend = "story",
		rushend = "rush",
		raidend = "raid",
		erushend = "elem",
		arenaend = "arena",
		dgend = "dungeon",
		gbossend = "gboss",
		duelend = "duel"
	},
	LEAVE = {
		story = "Story",
		rush = "Rush",
		raid = "Raid",
		elem = "Elem",
		arena = "Arena"
	},
	NAMES = {
		infinite = "Infinite Waves",
		story = "Story",
		raid = "Raid",
		rush = "Boss Rush",
		elem = "Elemental Rush",
		dungeon = "Dungeon",
		arena = "Arena",
		duel = "Duel",
		gboss = "Guild Boss",
		wb = "World Boss"
	}
}
local t23 = {
	gems = function()
		local data = t22.data

		return data and math.max(0, v38(data.gems, 0) - v38(t3.gemReserve, 0)) or 0
	end,
	ore = function()
		local data = t22.data

		return data and math.max(0, v38(data.ore, 0) - v38(t3.oreReserve, 0)) or 0
	end
}

t22.setMode = function(p72)
	if type(p72) ~= "table" then
		return
	end

	local mode = "infinite"

	for _, stateKey in ipairs(t22.STATE_KEYS) do
		if p72[stateKey[1]] then
			mode = stateKey[2]

			break
		end
	end

	if mode == "infinite" and t22.mode == "wb" and os.clock() - t22.modeAt < 20 then
		return
	end

	t22.mode = mode
	t22.modeAt = os.clock()

	if tonumber(p72.wave) then
		t22.wave = tonumber(p72.wave)
	end
end
t22.isResult = function()
	return string.sub(t22.mode, 1, 7) == "result:"
end

do
	t22.kind = function()
		if t22.isResult() then
			return string.sub(t22.mode, 8)
		end

		return t22.mode
	end
end

t22.onEnd = function(p73, p74)
	local v154 = type(p74) == "table" and p74 or {}
	local lastWin = v154.win == true or v154.result == "win"

	t22.mode = "result:" .. p73
	t22.modeAt = os.clock()
	t22.endAt = os.clock()
	t22.lastKind = p73
	t22.lastWin = lastWin

	local stats = t2.stats

	if p73 == "story" or p73 == "raid" or p73 == "elem" then
		if lastWin then
			t22.lossStreak = 0
		else
			t22.lossStreak += 1

			if v27("restOn") then
				local lossStreak = t22.lossStreak

				if v38(t3.restLosses, 3) <= lossStreak then
					t22.lossStreak = 0
					t22.restUntil = os.clock() + v38(t3.restMinutes, 5) * 60
				end
			end
		end
	end

	if p73 == "story" then
		if lastWin then
			stats.stages += 1
		else
			stats.storyLost += 1
		end

		if v27("hookStage") then
			if lastWin then
				task.spawn(t14.send, "Stage Cleared", "**" .. LocalPlayer.DisplayName .. "** cleared stage " .. t15.label(v154.stage, tonumber(v154.diff) or 1) .. ".", 2278750)
			end
		end
	elseif p73 == "raid" then
		if lastWin then
			stats.raids += 1
		else
			stats.raidsLost += 1
		end

		t18.runs += 1

		if v27("hookRaid") then
			local spawn = task.spawn
			local send = t14.send
			local v160 = lastWin and "Raid Cleared"

			spawn(send, v160 or "Raid Failed", "**" .. LocalPlayer.DisplayName .. "** " .. (lastWin and "cleared" or "failed") .. " a raid.", lastWin and 2278750 or 15680580)
		end
	elseif p73 == "rush" then
		stats.rushes += 1
	elseif p73 == "elem" and lastWin then
		stats.elems += 1
	elseif p73 == "gboss" then
		stats.gbosses += 1
		task.delay(2, function()
			t19.invoke("Guild", 8, "bossclaim")
		end)
	end
end

do
	t22.busy = function()
		if os.clock() - t22.beat > 60 then
			return false
		end

		if t22.mode == "infinite" then
			return false
		end

		if t22.isResult() then
			return os.clock() - t22.endAt < 1.5
		end

		if t22.mode == "wb" then
			return os.clock() - t22.modeAt < 300
		end

		return true
	end
end

t22.leaveResult = function(p75)
	if not t22.isResult() then
		return
	end

	local v161 = t22.kind()

	if v161 == p75 and v161 == "story" then
		return
	end

	local v162 = t22.LEAVE[v161]

	if v162 then
		t19.invoke(v162, 6, "leave")
		task.wait(0.6)
	end
end

do
	t22.statusText = function()
		local data = t22.data
		local v164 = t22.kind()
		local v166 = "Now: " .. (t22.NAMES[v164] or v164) .. (t22.isResult() and " (Result)" or "") .. (v164 == "infinite" and t22.wave > 0 and "  -  Wave " .. t22.wave or "")
		local paused = t2.paused

		paused = paused and "PAUSED" or os.clock() < t22.restUntil and "Resting " .. v39(t22.restUntil - os.clock()) or t22.note

		local t24 = {
			v166,
			"Farm: " .. paused
		}

		if data then
			table.insert(t24, "Gems: " .. v44(data.gems) .. "   Best Wave: " .. v44(data.best) .. "   Power: " .. v44(t17.power(data)))
		else
			table.insert(t24, "Waiting for your game data...")
		end

		return table.concat(t24, "\n")
	end
end

t17 = {
	power = function(p76, p77)
		if p76 then
			return v38(t20.call("Meta", "TeamPower", p77 and setmetatable({
				team = p77
			}, {
				__index = p76
			}) or p76), 0)
		end

		return 0
	end
}

do
	t17.names = function()
		local Defs = t20.get("Defs")
		local data = t22.data
		local t25 = {}

		t17.keyByName = t17.keyByName or {}

		if Defs and type(Defs.Chars) == "table" then
			for k, char in pairs(Defs.Chars) do
				if type(char) == "table" and char.name then
					t17.keyByName[char.name] = k

					if not data or not data.owned or data.owned[k] ~= nil then
						table.insert(t25, char.name)
					end
				end
			end
		end

		table.sort(t25)

		return t25
	end
end

do
	t17.keysFrom = function(p78)
		local t26 = {}

		if type(p78) ~= "table" then
			return t26
		end

		if not t17.keyByName then
			t17.names()
		end

		for k in pairs(p78) do
			local keyByName = t17.keyByName and t17.keyByName[k]

			if keyByName then
				t26[keyByName] = true
			end
		end

		return t26
	end
end

t17.class = function(p79)
	local Defs = t20.get("Defs")
	local Chars = Defs and Defs.Chars and Defs.Chars[p79]

	return Chars and Chars.class or nil
end
t17.score = function(p80, p81, p82)
	local Defs = t20.get("Defs")
	local Chars = Defs and Defs.Chars and Defs.Chars[p81]

	if not Chars then
		return 0
	end

	local v180 = v38(t20.call("Defs", "LevelOf", p80, p81), 0)
	local v181 = v38(p80.owned and p80.owned[p81], 0)

	if p82 == "Rarity" then
		return (Chars.rarity or 0) * 1000000 + v181 * 1000 + v180
	end

	if p82 == "Stars" then
		return v181 * 1000000 + (Chars.rarity or 0) * 1000 + v180
	end

	if p82 == "Level" then
		return v180 * 1000000 + (Chars.rarity or 0) * 1000 + v181
	end

	return t17.power(p80, { p81 })
end
t17.build = function(p83, p84, p85, p86)
	local v182 = p86 or {}
	local mode = v182.mode
	local t27 = {}

	for _, v in ipairs(p84) do
		table.insert(t27, {
			k = v,
			s = t17.score(p83, v, mode)
		})
	end

	table.sort(t27, function(p87, p88)
		return p87.s > p88.s
	end)

	local t28 = {}
	local locked = v182.locked or {}

	for _, v in ipairs(locked) do
		if p85 > #t28 then
			table.insert(t28, v)
		end
	end

	local function v191(p89, p90)
		return table.find(p89, p90) ~= nil
	end
	local function v192(p91, p92)
		for _, v in ipairs(p91) do
			if t17.class(v) == p92 then
				return false
			end
		end

		return true
	end

	local t29 = {
		v182.healer and "healer" or false,
		v182.tank and "tank" or false
	}

	for _, v in ipairs(t29) do
		if v and v192(t28, v) and p85 > #t28 then
			for _, v2 in ipairs(t27) do
				if t17.class(v2.k) == v and not v191(t28, v2.k) then
					table.insert(t28, v2.k)

					break
				end
			end
		end
	end

	local t30 = {}

	for _, v in ipairs(t27) do
		if not v191(t28, v.k) then
			table.insert(t30, v.k)
		end

		if #t30 >= 10 then
			break
		end
	end

	local v203 = p85 - #t28

	if v203 <= 0 then
		return t28
	end

	if (not mode or mode == "Power") and v27("teamUps") then
		t17.addPartners(p84, t28, t30, 14)
	end

	if mode and mode ~= "Power" then
		local v204 = table.clone(t28)

		for i = 1, math.min(v203, #t30) do
			table.insert(v204, t30[i])
		end

		return v204
	end

	local u206
	local n3 = -1
	local t31 = {}
	local v209 = math.min(v203, #t30)

	local function v210(p93)
		if #t31 == v209 then
			local v211 = table.clone(t28)

			for _, v in ipairs(t31) do
				table.insert(v211, v)
			end

			local v214 = t17.power(p83, v211)

			if n3 < v214 then
				u206 = v211
				n3 = v214
			end

			return
		end

		for i = p93, #t30 do
			table.insert(t31, t30[i])
			v210(i + 1)
			table.remove(t31)
		end
	end

	v210(1)

	local v216 = u206 or t28

	return v216
end
t17.ups = function()
	local Passives = t20.get("Passives")

	return Passives and type(Passives.TeamUps) == "table" and Passives.TeamUps or {}
end
t17.addPartners = function(p94, p95, p96, p97)
	local t32 = {}
	local t33 = {}

	for _, v in ipairs(p94) do
		t32[v] = true
	end

	for _, v in ipairs(p95) do
		t33[v] = true
	end

	for _, v in ipairs(p96) do
		t33[v] = true
	end

	for _, v in ipairs(t17.ups()) do
		if p97 <= #p96 then
			break
		end

		if type(v) == "table" and type(v.keys) == "table" then
			local v228 = true
			local v229 = false

			for _, key in ipairs(v.keys) do
				v228 = v228 and t32[key] == true
				v229 = v229 or t33[key] == true
			end

			if v228 and v229 then
				for _, key in ipairs(v.keys) do
					if not t33[key] and p97 > #p96 then
						table.insert(p96, key)
						t33[key] = true
					end
				end
			end
		end
	end
end

do
	t17.charName = function(p98)
		local Defs = t20.get("Defs")
		local Chars = Defs and Defs.Chars and Defs.Chars[p98]

		return Chars and Chars.name or tostring(p98)
	end
end

t17.upsText = function()
	local data = t22.data

	if not data or type(data.owned) ~= "table" then
		return "Waiting for your game data..."
	end

	local Passives = t20.get("Passives")
	local t34 = {}
	local t35 = {}
	local t36 = {}
	local team = type(data.team) == "table" and data.team or {}

	for _, v in ipairs(team) do
		t34[v] = true
		table.insert(t36, {
			key = v,
			evo = type(data.evo) == "table" and data.evo[v] ~= nil and data.evo[v] ~= false or nil
		})
	end

	if Passives and type(Passives.ActiveTeamUps) == "function" then
		local ok, result = pcall(Passives.ActiveTeamUps, t36)

		if ok and type(result) == "table" then
			for _, v in ipairs(result) do
				if type(v.def) == "table" and v.def.id then
					t35[v.def.id] = true
				end
			end
		end
	end

	local t37 = {}
	local t38 = {}

	for _, v in ipairs(t17.ups()) do
		if type(v) == "table" and type(v.keys) == "table" then
			local v252 = true

			for _, key in ipairs(v.keys) do
				v252 = v252 and data.owned[key] ~= nil
			end

			if v252 then
				local t39 = {}

				for _, key in ipairs(v.keys) do
					table.insert(t39, t17.charName(key))
				end

				local v258 = tostring(v.name or v.id) .. " (" .. table.concat(t39, " + ") .. ")"

				if t35[v.id] then
					table.insert(t37, v258)
				else
					table.insert(t38, v258)
				end
			end
		end
	end

	local t40 = { "Active On My Team: " .. (#t37 > 0 and "" or "None") }

	for _, v in ipairs(t37) do
		table.insert(t40, "  " .. v)
	end

	table.insert(t40, "I Own Both, Not On My Team: " .. (#t38 > 0 and "" or "None"))

	for i, v in ipairs(t38) do
		if i > 6 then
			table.insert(t40, "  +" .. #t38 - 6 .. " more")

			break
		end

		table.insert(t40, "  " .. v)
	end

	return table.concat(t40, "\n")
end
t17.same = function(p99, p100)
	if type(p99) == "table" then
		if type(p100) == "table" and #p99 == #p100 then
			for _, v in ipairs(p99) do
				if not table.find(p100, v) then
					return false
				end
			end

			return true
		end
	end

	return false
end
t17.best = function(p101)
	local t41 = {}

	for k in pairs(p101.owned) do
		table.insert(t41, k)
	end

	local t42 = {}

	for k in pairs(t17.keysFrom(t3.teamLocked)) do
		if p101.owned[k] ~= nil then
			table.insert(t42, k)
		end
	end

	local v270 = v38

	return t17.build(p101, t41, v270(t20.get("Defs") and t20.get("Defs").TeamSize, 4), {
		mode = t3.teamMode,
		healer = v27("teamHealer"),
		tank = v27("teamTank"),
		locked = t42
	})
end

do
	t17.apply = function(p102)
		local data = t22.data

		if not data or type(data.owned) ~= "table" then
			return false, "Waiting for your game data."
		end

		local v272 = t17.best(data)

		if not v272 or #v272 == 0 then
			return false, "No fighters found."
		end

		if t17.same(v272, data.team) then
			return false, "Your team is already the best."
		end

		local v273 = t17.power(data)
		local v274 = t17.power(data, v272)

		if not p102 and (t3.teamMode == nil or t3.teamMode == "Power") then
			if v274 <= v273 * 1.01 then
				return false, "No stronger team found."
			end

			t19.fire("SetTeam", v272)
			data.team = v272

			local stats = t2.stats

			stats.teamSwaps += 1
		else
			t19.fire("SetTeam", v272)
			data.team = v272

			local stats = t2.stats

			stats.teamSwaps += 1
		end

		t22.note = "Swapped in a stronger team (" .. v44(v274) .. " power)"

		return true
	end
end

t17.step = function()
	if v27("autoBestTeam") then
		if t22.mode == "infinite" and not v36("bestTeam", 90) then
			t17.apply(false)

			return
		end
	end
end
t15 = {
	MODES = {
		"Push Next Stage",
		"Earn 3 Stars On Every Stage",
		"Farm The Stage I Pick",
		"Replay My Best Cleared Stage",
		"Fast Gem Farm (Easiest Stage On My Top Difficulty)",
		"Ore Farm (Most Ore Per Clear)"
	},
	mod = function()
		return t20.get("Story")
	end,
	count = function()
		local v277 = t15.mod()

		return v277 and v277.Count or 65
	end
}

local function diffs()
	local v279 = t15.mod()
	local t43 = {}

	if v279 then
		if type(v279.Diffs) == "table" then
			for _, diff in ipairs(v279.Diffs) do
				table.insert(t43, v145(diff.name))
			end
		end
	end

	if #t43 == 0 then
		t43 = {
			"Normal",
			"Hard",
			"Nightmare",
			"Abyss"
		}
	end

	return t43
end

t15.diffs = diffs
t15.diffIndex = function()
	local storyDiff = t3.storyDiff

	for i, v in ipairs(t15.diffs()) do
		if v == storyDiff then
			return i
		end
	end

	return nil
end
t15.label = function(p103, p104)
	local v286 = t15.mod()
	local Stages = v286 and v286.Stages

	if Stages then
		Stages = v286.Stages[tonumber(p103) or 0]
	end

	local code = Stages and Stages.code

	code = code or tostring(p103)

	local v289 = t15.diffs()[p104 or 1] or ""

	return (p104 and p104 > 1 and v289 .. " " or "") .. code
end
t15.stages = function()
	local _
	local state = 1
	local v306, t44, forIndex, forLimit, forStep, v311, forIndex2, forLimit2, forStep2, v315, v316, v317, Chapters, insert, v320, code, v322, v323, forIndex3, forLimit3, forStep3, v327, n4, forIndex4, forLimit4, forStep4, forIndex5, forLimit5, forStep5

	while true do
		if state == 1 then
			v306 = t15.mod()
			t44 = {}

			if v306 then
				state = 2
			else
				state = 3
			end
		elseif state == 2 then
			if type(v306.Stages) == "table" then
				state = 12
			else
				state = 3
			end
		elseif state == 3 then
			if #t44 == 0 then
				state = 5
			else
				state = 4
			end
		else
			if state == 4 then
				return t44
			end

			if state == 5 then
				state = 6
			elseif state == 6 then
				forIndex, forLimit, forStep = 1, 13, 1

				if forStep > 0 and forIndex <= forLimit or forStep <= 0 and forIndex >= forLimit then
					v311 = forIndex
					state = 8
				else
					state = 35
				end
			elseif state == 7 then
				forIndex += forStep

				if forStep > 0 and forIndex <= forLimit or forStep <= 0 and forIndex >= forLimit then
					v311 = forIndex
					state = 8
				else
					state = 35
				end
			elseif state == 8 then
				state = 9
			elseif state == 9 then
				forIndex2, forLimit2, forStep2 = 1, 5, 1

				if forStep2 > 0 and forIndex2 <= forLimit2 or forStep2 <= 0 and forIndex2 >= forLimit2 then
					v315 = forIndex2
					state = 11
				else
					state = 7
				end
			elseif state == 10 then
				forIndex2 += forStep2

				if forStep2 > 0 and forIndex2 <= forLimit2 or forStep2 <= 0 and forIndex2 >= forLimit2 then
					v315 = forIndex2
					state = 11
				else
					state = 7
				end
			elseif state == 11 then
				table.insert(t44, v311 .. "-" .. v315)
				state = 10
			elseif state == 12 then
				local v335, v336, v337 = ipairs(v306.Stages)

				v316 = geniter(v335, v336, v337)

				local v338 = table.pack(v316())

				if v338[1] then
					state = 16
				else
					state = 13
				end
			elseif state == 13 then
				if #t44 == 0 then
					state = 15
				else
					state = 14
				end
			else
				if state == 14 then
					return t44
				end

				if state == 15 then
					state = 33
				elseif state == 16 then
					v317 = t12_67_1[3]
					state = 17
				elseif state == 17 then
					Chapters = v306.Chapters

					if Chapters then
						state = 18
					else
						state = 19
					end
				elseif state == 18 then
					Chapters = v306.Chapters[v317.chapter]
					state = 19
				elseif state == 19 then
					insert = table.insert
					v320 = t44
					code = v317.code
					v322 = v145(v317.name)
					v323 = Chapters

					if v323 then
						state = 20
					else
						state = 21
					end
				elseif state == 20 then
					v323 = "  (" .. v145(Chapters.name) .. ")"
					state = 21
				elseif state == 21 then
					if v323 then
						state = 23
					else
						state = 22
					end
				elseif state == 22 then
					v323 = ""
					state = 23
				elseif state == 23 then
					insert(v320, code .. "  " .. v322 .. v323)

					local v339 = table.pack(v316())

					if v339[1] then
						state = 38
					else
						state = 24
					end
				elseif state == 24 then
					if #t44 == 0 then
						state = 26
					else
						state = 25
					end
				else
					if state == 25 then
						return t44
					end

					if state == 26 then
						state = 27
					elseif state == 27 then
						forIndex3, forLimit3, forStep3 = 1, 13, 1

						if forStep3 > 0 and forIndex3 <= forLimit3 or forStep3 <= 0 and forIndex3 >= forLimit3 then
							v327 = forIndex3
							state = 29
						else
							state = 35
						end
					elseif state == 28 then
						forIndex3 += forStep3

						if forStep3 > 0 and forIndex3 <= forLimit3 or forStep3 <= 0 and forIndex3 >= forLimit3 then
							v327 = forIndex3
							state = 29
						else
							state = 35
						end
					elseif state == 29 then
						n4 = 1
						state = 30
					elseif state == 30 then
						table.insert(t44, v327 .. "-" .. n4)
						state = 31
					elseif state == 31 then
						forIndex4, forLimit4, forStep4 = 1, 5, 1

						if forStep4 > 0 and forIndex4 <= forLimit4 or forStep4 <= 0 and forIndex4 >= forLimit4 then
							n4 = forIndex4
							state = 30
						else
							state = 33
						end
					elseif state == 32 then
						forIndex4 += forStep4

						if forStep4 > 0 and forIndex4 <= forLimit4 or forStep4 <= 0 and forIndex4 >= forLimit4 then
							n4 = forIndex4
							state = 30
						else
							state = 33
						end
					elseif state == 33 then
						forIndex5, forLimit5, forStep5 = 1, 13, 1

						if forStep5 > 0 and forIndex5 <= forLimit5 or forStep5 <= 0 and forIndex5 >= forLimit5 then
							v327 = forIndex5
							state = 37
						else
							state = 35
						end
					elseif state == 34 then
						forIndex5 += forStep5

						if forStep5 > 0 and forIndex5 <= forLimit5 or forStep5 <= 0 and forIndex5 >= forLimit5 then
							v327 = forIndex5
							state = 37
						else
							state = 35
						end
					elseif state == 35 then
						state = 36
					elseif state == 36 then
						return t44
					elseif state == 37 then
						state = 31
					elseif state == 38 then
						v317 = t12_117_1[3]
						state = 17
					end
				end
			end
		end
	end
end
t15.chosen = function()
	local storyStage = t3.storyStage

	for i, v in ipairs(t15.stages()) do
		if v == storyStage then
			return i
		end
	end

	return nil
end
t15.prog = function(p105, p106)
	return t20.call("Story", "Prog", p105, p106) or {}
end
t15.unlocked = function(p107, p108)
	return t20.call("Story", "Unlocked", p107, p108) == true
end

do
	t15.bestCleared = function(p109, p110)
		local v343 = t15.prog(p109, p110)

		for i = t15.count(), 1, -1 do
			if v38(v343[i], 0) > 0 then
				return i
			end
		end

		return nil
	end
end

t15.easiestCleared = function(p111, p112)
	local v345 = t15.prog(p111, p112)

	for i = 1, t15.count() do
		if v38(v345[i], 0) > 0 then
			return i
		end
	end

	return nil
end
t15.gemTarget = function(p113)
	local v347 = t15.diffIndex()

	for i = #t15.diffs(), 1, -1 do
		if v347 then
			if v347 ~= i then
				continue
			end
		end

		local v349 = t15.easiestCleared(p113, i)

		if v349 then
			return v349, i
		end
	end

	return nil, nil
end
t15.oreTarget = function(p114)
	local v350 = t15.diffIndex()
	local v351
	local v352
	local n5 = -1

	for i = 1, #t15.diffs() do
		if not v350 or v350 == i then
			local v355 = t15.prog(p114, i)

			for i2 = 1, t15.count() do
				if v38(v355[i2], 0) > 0 and t15.gateOk(p114, i2, i) then
					local v357 = v38(t20.call("Story", "OreFor", i2, i), 0)

					if n5 < v357 then
						v351 = i2
						v352 = i
						n5 = v357
					end
				end
			end
		end
	end

	return v351, v352
end
t15.yield = function(p115, p116)
	if not p115 or not p116 then
		return "?"
	end

	local v358 = v38(t20.call("Story", "ReplayGems", p115, p116), 0)
	local v359 = v38(t20.call("Story", "OreFor", p115, p116), 0)

	return t15.label(p115, p116) .. ": " .. v44(v358) .. " gems and " .. v44(v359) .. " ore per replay"
end

do
	t15.firstUnder3 = function(p117, p118)
		local v360 = t15.prog(p117, p118)

		for i = 1, t15.count() do
			if t15.unlocked(v360, i) and v38(v360[i], 0) < 3 then
				return i
			end
		end

		return nil
	end
end

do
	t15["continue"] = function(p119)
		local Story, v363 = t20.call("Story", "Continue", p119)

		if tonumber(Story) and tonumber(v363) then
			return tonumber(v363), tonumber(Story)
		end

		return nil, nil
	end
end

t15.gateOk = function(p120, p121, p122)
	if not v27("storyGate") then
		return true
	end

	local v364 = v38(t20.call("Story", "RecPower", p121, p122), 0)

	return v364 <= 0 or t17.power(p120) >= v364 * v38(t3.storyGatePct, 100) / 100
end
t15.target = function()
	local data = t22.data
	local storyMode = t3.storyMode or t15.MODES[1]

	if storyMode == "Farm The Stage I Pick" then
		local v367 = t15.chosen()

		if v367 then
			return v367, t15.diffIndex() or 1
		end
	end

	if not data then
		return nil, nil
	end

	local v368, v369

	if storyMode == "Earn 3 Stars On Every Stage" then
		v368 = t15.diffIndex() or 1
		v369 = t15.firstUnder3(data, v368)

		if not v369 then
			v369, v368 = t15["continue"](data)
		end
	else
		if storyMode == "Fast Gem Farm (Easiest Stage On My Top Difficulty)" then
			local v370, v371 = t15.gemTarget(data)

			if not v370 then
				v370, v371 = t15["continue"](data)
			end

			return v370, v371
		end

		if storyMode == "Ore Farm (Most Ore Per Clear)" then
			local v372, v373 = t15.oreTarget(data)

			if not v372 then
				v372, v373 = t15["continue"](data)
			end

			return v372, v373
		end

		if storyMode == "Replay My Best Cleared Stage" then
			local _, v375 = t15["continue"](data)

			v368 = t15.diffIndex() or v375 or 1
			v369 = t15.bestCleared(data, v368) or 1
		else
			v369, v368 = t15["continue"](data)

			if t15.diffIndex() then
				v368 = t15.diffIndex()
				v369 = t20.call("Story", "Next", t15.prog(data, v368)) or v369
			end
		end
	end

	if not v369 or not v368 or t15.gateOk(data, v369, v368) then
		return v369, v368
	end

	local v376 = t15.bestCleared(data, v368)

	if v376 and v376 ~= v369 then
		return v376, v368, true
	end

	return nil, nil, true
end
t15.start = function()
	local v377, v378, v379 = t15.target()

	if not v377 then
		t22.note = v379 and "Story: your team is under the power gate" or "Story: waiting for your game data"

		return false
	end

	local Story = t19.invoke("Story", 8, "start", v377, v378)

	if not t19.ok(Story) then
		t22.note = "Story: " .. t19.why(Story)

		return false
	end

	local now = os.clock()

	t22.mode = "story"
	t22.modeAt = now
	t22.note = "Story " .. t15.label(v377, v378) .. (v379 and " (power gate fallback)" or "")

	return true
end
t18 = {
	runs = 0,
	turn = 0,
	FALLBACK = {
		{
			key = "raid_gun",
			name = "Gun Devil"
		},
		{
			key = "rb_golem",
			name = "Siege Golem"
		},
		{
			key = "rb_twin",
			name = "Twin Devils"
		}
	},
	DIFF_MODES = {
		"The One I Pick",
		"Highest My Power Can Beat",
		"Highest",
		"Lowest"
	}
}

local function bosses()
	local Raid = t20.get("Raid")
	local Defs = t20.get("Defs")
	local t45 = {}

	if Raid and type(Raid.List) == "table" then
		for _, v in ipairs(Raid.List) do
			local Bosses = Defs and Defs.Bosses

			Bosses = Bosses and Defs.Bosses[v]
			table.insert(t45, {
				key = v,
				name = Bosses and Bosses.name or v
			})
		end
	end

	return #t45 > 0 and t45 or t18.FALLBACK
end

t18.bosses = bosses

do
	t18.names = function()
		local t46 = {}

		for _, v in ipairs(t18.bosses()) do
			table.insert(t46, v.name)
		end

		return t46
	end
end

do
	t18.diffs = function()
		local Raid = t20.get("Raid")
		local t47 = {}

		if Raid and type(Raid.Diffs) == "table" then
			for _, diff in ipairs(Raid.Diffs) do
				table.insert(t47, v145(diff.name))
			end
		end

		return #t47 > 0 and t47 or {
			"Normal",
			"Nightmare",
			"Abyss"
		}
	end
end

t18.medalTarget = function()
	local data = t22.data

	if not v27("raidMedal") or not data or type(data.owned) ~= "table" then
		return nil
	end

	for k in pairs(data.owned) do
		if data.evo and data.evo[k] then
			continue
		end

		local Defs = t20.call("Defs", "AwakenReq", k)

		if type(Defs) == "table" and Defs.medal then
			if not (v38(data.medals and data.medals[k], 0) < v38(Defs.medal, 0)) or t20.call("Defs", "MedalCraftCost", k) then
				continue
			end

			local Raid = t20.call("Raid", "MedalBoss", k)

			if Raid then
				return Raid, k
			end
		end
	end

	return nil
end

do
	t18.pick = function()
		local v400 = t18.bosses()
		local key = v400[1].key
		local v402, v403 = t18.medalTarget()

		if v402 then
			key = v402
		else
			local t48 = {}

			for _, v in ipairs(v400) do
				if type(t3.raidBosses) == "table" and t3.raidBosses[v.name] then
					table.insert(t48, v.key)
				end
			end

			if #t48 > 0 then
				local v407 = math.max(1, math.floor(v38(t3.raidPerBoss, 1)))

				t18.sub = (t18.sub or 0) + 1

				if t18.turn == 0 or v407 < t18.sub then
					t18.sub = 1
					t18.turn = t18.turn % #t48 + 1
				end

				t18.turn = math.clamp(t18.turn, 1, #t48)
				key = t48[t18.turn]
			else
				for _, v in ipairs(v400) do
					if v.name == t3.raidBoss then
						key = v.key
					end
				end
			end
		end

		local v410 = t18.diffs()
		local n6 = 1
		local raidDiffMode = t3.raidDiffMode or t18.DIFF_MODES[1]

		if raidDiffMode == "Highest" then
			n6 = #v410
		elseif raidDiffMode ~= "Lowest" then
			if raidDiffMode == "Highest My Power Can Beat" then
				local Raid = t20.get("Raid")
				local v414 = t17.power(t22.data)
				local ipairs_ = ipairs
				local Diffs = Raid and Raid.Diffs or {}

				for k, Diff in ipairs_(Diffs) do
					if v38(Diff.rec, 0) <= v414 then
						n6 = k
					end
				end
			else
				for i, v in ipairs(v410) do
					if v == t3.raidDiff then
						n6 = i
					end
				end
			end
		end

		return key, n6, v403
	end
end

t18.limitHit = function()
	local v421 = v38(t3.raidLimit, 0)

	return v421 > 0 and t18.runs >= v421
end

do
	t18.start = function()
		if t18.limitHit() then
			t22.note = "Raid: run limit reached"

			return false
		end

		local v422, v423, v424 = t18.pick()
		local Raid = t19.invoke("Raid", 8, "create", v423, v422)

		if not t19.ok(Raid) then
			t19.invoke("Raid", 5, "leave")
			task.wait(0.3)
			Raid = t19.invoke("Raid", 8, "create", v423, v422)
		end

		if not t19.ok(Raid) then
			t22.note = "Raid: " .. t19.why(Raid)

			return false
		end

		task.wait(0.4)

		local Raid2 = t19.invoke("Raid", 8, "start")

		if not t19.ok(Raid2) then
			t22.note = "Raid: " .. t19.why(Raid2)

			return false
		end

		local now = os.clock()

		t22.mode = "raid"
		t22.modeAt = now

		local name = v422

		for _, v in ipairs(t18.bosses()) do
			if v.key == v422 then
				name = v.name
			end
		end

		t22.note = "Raid " .. name .. " (" .. (t18.diffs()[v423] or v423) .. ")" .. (v424 and " - medal hunt" or "")

		return true
	end
end

local t49

t49 = {
	def = function()
		local BossRush = t20.get("BossRush")

		return BossRush and BossRush.Rushes and BossRush.Rushes[1] or nil
	end,
	id = function()
		local v433 = t49.def()
		local id = v433 and v433.id

		return id or "bijuu"
	end,
	restLeft = function()
		local data = t22.data

		if data then
			return v38(t20.call("BossRush", "RestLeft", data.rushClearAt, v47()), 0)
		end

		return 0
	end
}

do
	t49.ready = function()
		return t49.restLeft() <= 0
	end
end

t49.start = function()
	local Rush = t19.invoke("Rush", 8, "start", t49.id())

	if t19.ok(Rush) then
		local now = os.clock()

		t22.mode = "rush"
		t22.modeAt = now
		t22.note = "Boss Rush"

		return true
	end

	t22.note = "Boss Rush: " .. t19.why(Rush)

	return false
end
t49.onWin = function(p123)
	if v27("autoRush") then
		if not t2.paused and type(p123) == "table" then
			local v438 = v38(p123.idx, 0)
			local v439 = v38(t3.rushBankAt, 0) > 0 and v438 >= v38(t3.rushBankAt, 0)

			if not v439 and v27("rushGate") then
				local v440 = t49.def()
				local v441 = v440 and v38(t20.call("BossRush", "RecPower", v440, v438 + 1), 0) or 0

				if v441 > 0 and t17.power(t22.data) < v441 then
					v439 = true
				end
			end

			task.delay(1, function()
				if v439 then
					t19.invoke("Rush", 6, "quit")
					t22.note = "Boss Rush: banked after beast " .. v438
				elseif v27("rushContinue") then
					t19.invoke("Rush", 6, "continue")
				end
			end)

			return
		end
	end
end

local t50 = {
	FALLBACK = {
		{
			key = "er_puck",
			name = "Puck"
		},
		{
			key = "er_ifrit",
			name = "Ifrit"
		},
		{
			key = "er_adam",
			name = "Adam"
		},
		{
			key = "er_guanyin",
			name = "Guanyin"
		},
		{
			key = "er_statue",
			name = "Statue of God"
		}
	}
}

do
	t50.bosses = function()
		local ElemRush = t20.get("ElemRush")
		local Defs = t20.get("Defs")
		local t51 = {}

		if ElemRush and type(ElemRush.List) == "table" then
			for _, v in ipairs(ElemRush.List) do
				local Bosses = Defs and Defs.Bosses and Defs.Bosses[v]

				table.insert(t51, {
					key = v,
					name = Bosses and Bosses.name or v
				})
			end
		end

		return #t51 > 0 and t51 or t50.FALLBACK
	end
end

t50.names = function()
	local t52 = {}

	for _, v in ipairs(t50.bosses()) do
		table.insert(t52, v.name)
	end

	return t52
end
t50.keys = function()
	local data = t22.data

	return data and v38(t20.call("Pets", "Eggs", data, "ekey"), 0) or 0
end

local function buildTeam(p124, p125)
	if v27("elemTeam") and p124 then
		if type(p124.owned) == "table" then
			local v454 = math.floor(v38(t3.elemSlot, 2))

			if v454 == v38(p124.teamSlot, 1) then
				return
			end

			local Elements = t20.get("Elements")

			if not Elements then
				return
			end

			local t53 = {}

			for k in pairs(p124.owned) do
				if t20.call("ElemRush", "Allowed", p125, k, Elements) == true then
					table.insert(t53, k)
				end
			end

			if #t53 == 0 then
				return
			end

			local v458 = t17.build(p124, t53, v38(t20.get("ElemRush") and t20.get("ElemRush").TeamSize, 4), {})

			if v458 then
				if #v458 > 0 then
					t19.fire("TeamSave", v454, v458)
					p124.teams = type(p124.teams) == "table" and p124.teams or {}
					p124.teams[v454] = v458
					t19.invoke("Elem", 6, "slot", p125, v454)
					p124.erTeams = type(p124.erTeams) == "table" and p124.erTeams or {}
					p124.erTeams[p125] = v454
					task.wait(0.3)
				end
			end

			return
		end
	end
end

t50.buildTeam = buildTeam

do
	t50.next = function()
		local data = t22.data
		local elemBosses = t3.elemBosses
		local v461 = type(elemBosses) ~= "table" or next(elemBosses) == nil
		local Elements = t20.get("Elements")

		for _, v in ipairs(t50.bosses()) do
			if not v461 and not elemBosses[v.name] or v36("elem:" .. v.key) then
				continue
			end

			local ElemRush = data and t20.call("ElemRush", "WinsLeft", data, v.key, data.day) or 1
			local v466 = v38(ElemRush, 1) <= 0 and v27("elemKeys") and t50.keys() > v38(t3.ekeyReserve, 0)
			local v467 = true

			if data and Elements and not v27("elemTeam") then
				local ElemRush2 = t20.call("ElemRush", "TeamOf", data, v.key)

				v467 = t20.call("ElemRush", "TeamOk", data, v.key, Elements, ElemRush2) ~= false
			end

			if (v38(ElemRush, 1) > 0 or v466) and v467 then
				return v
			end
		end

		return nil
	end
end

t50.start = function()
	local v469 = t50.next()

	if not v469 then
		return false
	end

	t50.buildTeam(t22.data, v469.key)

	local Elem = t19.invoke("Elem", 8, "start", v469.key)

	if t19.ok(Elem) then
		local now = os.clock()

		t22.mode = "elem"
		t22.modeAt = now
		t22.note = "Elemental Rush: " .. v469.name

		return true
	end

	v36("elem:" .. v469.key, 300)
	t22.note = "Elemental Rush: " .. t19.why(Elem)

	return false
end

local t54

t54 = {
	tries = 0,
	up = function()
		local WorldBoss = t20.call("WorldBoss", "Up", v47())

		if WorldBoss == nil then
			return true
		end

		return WorldBoss == true
	end,
	epoch = function()
		return t20.call("WorldBoss", "Epoch", v47()) or math.floor(v47() / 21600)
	end,
	nextText = function()
		if not t54.up() then
			local WorldBoss = t20.call("WorldBoss", "NextIn", v47())

			return WorldBoss and "Next in " .. v39(WorldBoss) or "Unknown"
		end

		local WorldBoss = t20.call("WorldBoss", "LeavesIn", v47())
		local v476 = WorldBoss

		return "Up now" .. (v476 and " (leaves in " .. v39(WorldBoss) .. ")" or "")
	end,
	start = function()
		local WorldBoss = t19.invoke("WorldBoss", 10, "fight")
		local v478 = t54.epoch()

		if t22.wbEpoch ~= v478 then
			t54.tries = 0
		end

		t54.tries = (t54.tries or 0) + 1
		t22.wbEpoch = v478

		if not t19.ok(WorldBoss) then
			t22.note = "World Boss: " .. t19.why(WorldBoss)

			return false
		end

		local stats = t2.stats

		stats.bosses += 1

		local now = os.clock()

		t22.mode = "wb"
		t22.modeAt = now
		t22.note = "World Boss"

		return true
	end
}

local t55

do
	local t56 = {
		key = "elem",
		flag = "autoElem",
		prio = "prioElem",
		ready = function()
			return t50.next() ~= nil
		end,
		start = t50.start
	}
	local t57 = {
		key = "rush",
		flag = "autoRush",
		prio = "prioRush",
		ready = t49.ready,
		start = t49.start
	}
	local t58 = {
		key = "raid",
		flag = "autoRaid",
		prio = "prioRaid",
		ready = function()
			return not t18.limitHit()
		end,
		start = t18.start
	}
	local t59 = {
		key = "story",
		flag = "autoStory",
		prio = "prioStory",
		ready = function()
			return true
		end,
		start = t15.start
	}

	t55 = {
		JOBS = {
			{
				key = "wb",
				flag = "autoWB",
				prio = "prioWB",
				ready = function()
					if not t54.up() then
						return false
					end

					if t22.wbEpoch == t54.epoch() then
						return v27("wbRetry") and t54.tries < math.max(1, v38(t3.wbTries, 3))
					end

					return true
				end,
				start = t54.start
			},
			{
				key = "gboss",
				flag = "autoGuildBoss",
				prio = "prioGBoss",
				ready = function()
					return t16.inGuild()
				end,
				start = function()
					return t16.bossStart()
				end
			},
			t56,
			t57,
			t58,
			t59
		},
		anyOn = function()
			for _, job in ipairs(t55.JOBS) do
				if v27(job.flag) then
					return true
				end
			end

			return false
		end,
		ordered = function()
			local v488 = table.clone(t55.JOBS)
			local t60 = {}

			for i, job in ipairs(t55.JOBS) do
				t60[job] = i
			end

			table.sort(v488, function(p126, p127)
				local v492 = v38(t3[p126.prio], 9)
				local v493 = v38(t3[p127.prio], 9)

				if v492 == v493 then
					return t60[p126] < t60[p127]
				end

				return v492 < v493
			end)

			return v488
		end,
		step = function()
			if not t55.anyOn() then
				return
			end

			if os.clock() < t22.restUntil then
				return
			end

			if t22.busy() then
				return
			end

			for _, v in ipairs(t55.ordered()) do
				if v27(v.flag) then
					if v36("job:" .. v.key) then
						continue
					end

					local ok, result = pcall(v.ready)

					if not ok or not result then
						continue
					end

					t22.leaveResult(v.key)

					local ok2, result2 = pcall(v.start)

					if ok2 and result2 == true then
						return
					end

					v36("job:" .. v.key, v.key == "wb" and 300 or v.key == "gboss" and 600 or 25)
				end
			end

			if t22.isResult() and os.clock() - t22.endAt > 3 then
				t22.leaveResult("infinite")

				local now = os.clock()

				t22.mode = "infinite"
				t22.modeAt = now
			end

			if t22.mode == "infinite" then
				t22.note = "Farming infinite waves"
			end
		end
	}
end

do
	t55.loop = function()
		v34("Farm")

		if t55.anyOn() then
			t19.fire("Setting", "storyAuto", false)
			t19.fire("Setting", "raidAuto", false)
			task.defer(v32, "Farm", math.max(0.5, v38(t3.farmDelay, 1.5)), t55.step)
		else
			t22.note = "Idle"
		end
	end
end

local t61

t61 = {
	gearAt = {},
	foes = {},
	targetAt = 0,
	target = nil,
	revivesUsed = 0,
	SPEEDS = {
		["1x"] = 1,
		["2x"] = 2,
		["3x"] = 3
	},
	TARGETS = {
		"Bosses And Elites",
		"Lowest HP",
		"Highest HP"
	},
	apply = function()
		local data = t22.data

		if v27("autoUlt") and (not data or data.auto == false) then
			if not v36("setAuto", 8) then
				t19.fire("Setting", "auto", true)
			end
		end

		if v27("setSpeed") and not v36("setSpeed", 8) then
			local v503 = v38(data and t20.call("Defs", "MaxSpeed", data), 2)
			local v504 = math.min(t61.SPEEDS[t3.speedPick or ""] or v503, v503)

			if not data or v38(data.speed, 1) ~= v504 then
				t19.fire("Setting", "speed", v504)
			end
		end

		if v27("hideFx") and data and type(data.opts) == "table" then
			if not (data.opts.fx == 1 or v36("setFx", 8)) then
				t19.fire("Setting", "opt", {
					"fx",
					1
				})
			end
		end

		if v27("waveReset") and data then
			if type(data.opts) == "table" and not (v38(data.opts.waveReset, 0) == v38(t3.waveAt, 50) or v36("setWave", 8)) then
				t19.fire("Setting", "opt", {
					"waveReset",
					math.floor(v38(t3.waveAt, 50))
				})
			end
		end

		if v27("autoSecret") and data then
			if type(data.opts) == "table" and not v36("setSecret", 8) then
				local v505 = true

				if v27("secretGate") then
					local v506, v507 = t15["continue"](data)
					local v508 = v38(t20.call("Raid", "SecretRec", v506 and v38(t20.call("Story", "RecPower", v506, v507), 0) or 0), 0)

					v505 = v508 <= 0 or t17.power(data) >= v508
				end

				if data.opts.sbAuto == true ~= v505 or data.opts.sbIgnore == true then
					t19.fire("Setting", "opt", {
						"sbAuto",
						v505
					})
					t19.fire("Setting", "opt", {
						"sbIgnore",
						false
					})
				end
			end
		end

		if v27("skipAnim") then
			if data and type(data.opts) == "table" and not (data.opts.skipSummon == true and data.opts.hideSummon == true or v36("setSkip", 8)) then
				t19.fire("Setting", "opt", {
					"skipSummon",
					true
				})
				t19.fire("Setting", "opt", {
					"hideSummon",
					true
				})
			end
		end
	end,
	restoreDefaults = function()
		t19.fire("Setting", "auto", true)
		t19.fire("Setting", "speed", 1)
		t19.fire("Setting", "opt", {
			"fx",
			2
		})
		t19.fire("Setting", "opt", {
			"waveReset",
			0
		})
		t19.fire("Setting", "opt", {
			"sbAuto",
			false
		})
		t19.fire("Setting", "opt", {
			"skipSummon",
			false
		})
		t19.fire("Setting", "opt", {
			"hideSummon",
			false
		})
		t19.fire("Setting", "storyAuto", false)
		t19.fire("Setting", "raidAuto", false)
	end
}

do
	t61.gear = function(p128)
		if t2.paused or not v27("autoGear") or type(p128) ~= "table" or not p128.on or p128.id == nil or p128.item == nil then
			return
		end

		local v509 = tostring(p128.id) .. ":" .. tostring(p128.item)

		if os.clock() - (t61.gearAt[v509] or 0) < 0.6 then
			return
		end

		t61.gearAt[v509] = os.clock()
		t19.fire("GearAbility", p128.id, p128.item)
	end
end

t61.setFoes = function(p129)
	if type(p129) ~= "table" then
		return
	end

	table.clear(t61.foes)

	for _, v in ipairs(p129) do
		if type(v) == "table" then
			if v.id ~= nil then
				t61.foes[v.id] = {
					hp = v38(v.hp, v38(v.maxHp, 1)),
					max = v38(v.maxHp, v38(v.hp, 1)),
					boss = v.boss == true,
					elite = v.elite == true,
					minion = v.minion == true
				}
			end
		end
	end

	t61.target = nil
	t61.retarget(true)
end
t61.retarget = function(p130)
	if not t2.paused then
		if v27("autoTarget") then
			if not p130 and os.clock() - t61.targetAt < 0.8 then
				return
			end

			t61.targetAt = os.clock()

			local targetMode = t3.targetMode or t61.TARGETS[1]
			local v513
			local v514

			for k, foe in pairs(t61.foes) do
				if foe.hp > 0 and not foe.minion then
					local v517

					if targetMode == "Lowest HP" then
						v517 = -foe.hp
					elseif targetMode == "Highest HP" then
						v517 = foe.hp
					else
						v517 = (foe.boss and 2 or foe.elite and 1 or 0) * 1e18 + foe.max
					end

					if v514 == nil or v514 < v517 then
						v513 = k
						v514 = v517
					end
				end
			end

			if targetMode == "Bosses And Elites" and v513 ~= nil and not t61.foes[v513].boss and not t61.foes[v513].elite then
				v513 = nil
			end

			if v513 ~= nil and v513 ~= t61.target then
				t61.target = v513
				task.delay(0.2, function()
					t19.fire("Target", v513)
				end)
			end

			return
		end
	end
end

do
	t61.hit = function(p131)
		if type(p131) ~= "table" or p131.dst == nil then
			return
		end

		local v518 = t61.foes[p131.dst]

		if v518 then
			if tonumber(p131.hp) then
				v518.hp = tonumber(p131.hp)
			else
				v518.hp -= v38(p131.dmg, 0)
			end

			if t3.targetMode == "Lowest HP" or t3.targetMode == "Highest HP" then
				t61.retarget(false)
			end
		end
	end
end

t61.die = function(p132)
	local id = type(p132) == "table" and p132.id or p132

	if id ~= nil and t61.foes[id] then
		t61.foes[id].hp = 0

		if t61.target == id then
			t61.target = nil
		end

		t61.retarget(true)
	end
end
t61.revive = function(p133)
	if t2.paused or type(p133) ~= "table" or p133.op ~= "offer" then
		return
	end

	task.delay(0.5, function()
		local data = t22.data
		local v521 = v38(data and data.reviveTokens, 0)
		local v522 = v38(t3.reviveLimit, 0)
		local Revive, stats

		if not v27("autoRevive") or not (v38(t3.reviveReserve, 0) < v521) then
			if v27("autoRetry") then
				Revive = t19.invoke("Revive", 6, "again")

				if t19.ok(Revive) then
					stats = t2.stats
					stats.retries += 1
				end
			end

			return
		end

		local Revive2, stats2

		if v522 <= 0 then
			Revive2 = t19.invoke("Revive", 6, "token")

			if t19.ok(Revive2) then
				t61.revivesUsed += 1
				stats2 = t2.stats
				stats2.revives += 1

				return
			end

			if v27("autoRetry") then
				Revive = t19.invoke("Revive", 6, "again")

				if t19.ok(Revive) then
					stats = t2.stats
					stats.retries += 1
				end
			end

			return
		end

		if not (t61.revivesUsed < v522) then
			if v27("autoRetry") then
				Revive = t19.invoke("Revive", 6, "again")

				if t19.ok(Revive) then
					stats = t2.stats
					stats.retries += 1
				end
			end

			return
		end

		Revive2 = t19.invoke("Revive", 6, "token")

		if t19.ok(Revive2) then
			t61.revivesUsed += 1
			stats2 = t2.stats
			stats2.revives += 1

			return
		end

		if v27("autoRetry") then
			Revive = t19.invoke("Revive", 6, "again")

			if t19.ok(Revive) then
				stats = t2.stats
				stats.retries += 1
			end
		end
	end)
end

local t62

t62 = {
	note = "Idle",
	last = nil,
	turn = 0,
	sessionPulls = 0,
	AMOUNTS = {
		x1 = 1,
		x10 = 10,
		x50 = 50
	},
	TIERS = {
		Normal = "normal",
		Gold = "gold",
		Diamond = "diamond"
	},
	STANDARD = "Standard Banner",
	banners = function()
		local Defs = t20.get("Defs")
		local t63 = { t62.STANDARD }

		t62.byName = {}

		if Defs and type(Defs.Banners) == "table" then
			for _, banner in ipairs(Defs.Banners) do
				local v532 = true

				if type(Defs.BannerLive) == "function" then
					local ok, result = pcall(Defs.BannerLive, banner, v47())

					v532 = not ok or result ~= false
				end

				if v532 and banner.id then
					local v535 = v145(banner.name or banner.id)

					t62.byName[v535] = banner.id
					table.insert(t63, v535)
				end
			end
		end

		return t63
	end,
	featured = function()
		local attribute = spilled.ReplicatedStorage:GetAttribute("FeaturedMythic")
		local Defs = t20.get("Defs")

		if type(attribute) == "string" and (not Defs or Defs.Chars and Defs.Chars[attribute]) then
			return attribute
		end

		return Defs and Defs.FeaturedPool and Defs.FeaturedPool.keys and Defs.FeaturedPool.keys[1] or nil
	end,
	amount = function()
		return t62.AMOUNTS[t3.sumAmount or "x10"] or 10
	end
}

do
	t62.tier = function()
		return t62.TIERS[t3.sumTier or "Normal"] or "normal"
	end
end

t62.cost = function(p134, p135)
	local Defs = t20.get("Defs")
	local v539 = Defs and type(Defs.Tier) == "function"
	local Defs2 = t20.call("Defs", "SummonCost", t22.data, p134, nil, v539 and Defs.Tier(p135) or nil)

	if Defs2 then
		return v38(Defs2, 0)
	end

	return p134 == 50 and 5000 or p134 == 10 and 1000 or 100
end
t62.wait = function(p136)
	return v38(t20.call("Defs", "SummonWait", p136), p136 >= 50 and 2 or 1)
end
t62.rarityOf = function(p137)
	local Defs = t20.get("Defs")

	if not Defs then
		return 0, "?"
	end

	if type(Defs.IsSecret) == "function" then
		local ok, result = pcall(Defs.IsSecret, p137)

		if ok and result then
			return 5, "Secret"
		end
	end

	local Chars = Defs.Chars and Defs.Chars[p137]
	local rarity = Chars and Chars.rarity or 0
	local Rarities = Defs.Rarities and Defs.Rarities[rarity]

	return rarity, Rarities and Rarities.name or "?"
end
t62.nameOf = function(p138)
	local Defs = t20.get("Defs")
	local Chars = Defs and Defs.Chars and Defs.Chars[p138]

	return Chars and Chars.name or tostring(p138)
end
t62.charNames = function()
	local Defs = t20.get("Defs")
	local t64 = {}

	if Defs and type(Defs.Chars) == "table" then
		for _, char in pairs(Defs.Chars) do
			if type(char) == "table" and char.name then
				if (char.rarity or 0) >= 3 then
					table.insert(t64, char.name)
				end
			end
		end
	end

	table.sort(t64)

	return t64
end
t62.mythicNames = function()
	local t65 = {}
	local Defs = t20.call("Defs", "MythicList") or {}

	for _, Def in ipairs(Defs) do
		table.insert(t65, t62.nameOf(Def))
	end

	t17.names()
	table.sort(t65)

	return t65
end

do
	t62.pickBanner = function()
		local sumBanners = t3.sumBanners
		local t66 = {}

		if type(sumBanners) == "table" then
			for _, v in ipairs(t62.banners()) do
				if sumBanners[v] then
					table.insert(t66, v)
				end
			end
		end

		if #t66 == 0 then
			return nil
		end

		t62.turn = t62.turn % #t66 + 1

		local v561 = t66[t62.turn]

		if v561 == t62.STANDARD then
			return nil
		end

		return t62.byName and t62.byName[v561] or nil
	end
end

t62.results = function(p139, p140, p141)
	local t67 = {}
	local v563 = false
	local hookRarities = t3.hookRarities
	local results = type(p139.results) == "table" and p139.results or {}

	for _, result in ipairs(results) do
		local key = type(result) == "table" and result.key or result
		local v569, v570 = t62.rarityOf(key)
		local v571 = t62.nameOf(key)
		local v572 = p141 ~= nil and p141[key] == nil
		local stats = t2.stats

		stats.pulls += 1
		t62.sessionPulls += 1

		if v572 then
			local stats2 = t2.stats

			stats2.newUnits += 1
			p141[key] = 0
		end

		if v569 >= 5 then
			local stats2 = t2.stats

			stats2.secrets += 1
		elseif v569 == 4 then
			local stats2 = t2.stats

			stats2.mythics += 1
		elseif v569 == 3 then
			local stats2 = t2.stats

			stats2.legendaries += 1
		end

		if v569 >= 4 then
			table.insert(t67, "**" .. v571 .. "** (" .. v570 .. ")")

			if v27("sumStopMythic") then
				v563 = true
			end
		end

		if v572 and v27("sumStopNew") then
			v563 = true
			table.insert(t67, "**" .. v571 .. "** (new)")
		end

		if type(t3.sumStop) == "table" and t3.sumStop[v571] then
			v563 = true
			table.insert(t67, "**" .. v571 .. "** (wanted)")
		end

		if v569 >= 5 and v27("hookSecret") or v569 == 4 and v27("hookMythic") or type(hookRarities) == "table" and hookRarities[v570] or v572 and v27("hookNew") then
			local spawn = task.spawn
			local send = t14.send
			local v580 = v569 >= 5 and "SECRET PULL!"

			if not v580 then
				v580 = v569 == 4 and "Mythic Pull!" or v572 and "New Fighter!" or "Summon Alert"
			end

			spawn(send, v580, "**" .. LocalPlayer.DisplayName .. "** summoned **" .. v571 .. "** (" .. v570 .. ")" .. (v572 and " - NEW" or "") .. (p140 and " from a free summon" or "") .. ".", v569 >= 5 and 12883711 or v569 == 4 and 16729712 or 16096779, {
				ping = v569 >= 4
			})
		end
	end

	local stats = t2.stats

	stats.summons += 1

	if v27("hookAllPulls") then
		local t68 = {}
		local ipairs_ = ipairs
		local results2 = type(p139.results) == "table" and p139.results or {}

		for _, v in ipairs_(results2) do
			table.insert(t68, t62.nameOf(type(v) == "table" and v.key or v))
		end

		task.spawn(t14.send, "Summon Results", table.concat(t68, ", "), 9133302)
	end

	t62.last = #t67 > 0 and table.concat(t67, ", ") or nil

	return v563
end
t62.once = function()
	local data = t22.data
	local v588 = v38(t3.sumLimit, 0)

	if v588 > 0 and v588 <= t62.sessionPulls then
		t62.note = "Pull limit reached (" .. v588 .. ")"

		return false, "limit"
	end

	local v589 = t62.amount()
	local v590 = t62.tier()
	local v591 = t62.cost(v589, v590)

	if data and t23.gems() < v591 then
		t62.note = "Not enough gems (need " .. v44(v591 + v38(t3.gemReserve, 0)) .. ")"

		return false
	end

	local v592 = t62.pickBanner()
	local v593 = data and type(data.owned) == "table" and table.clone(data.owned) or nil
	local invoke = t19.invoke
	local s1 = "Roll"
	local n7 = 10
	local v597 = v589
	local v598 = v592
	local v599
	local v600 = v592 == nil and t62.featured()
	local v601 = invoke(s1, n7, v597, v598, v599, v600 or nil, v590)

	if not t19.ok(v601) then
		t62.note = t19.why(v601)

		return false
	end

	local v602 = t62.results(v601, false, v593)

	t62.note = "Summoned x" .. v589 .. (t62.last and " - got " .. t62.last:gsub("%*", "") or "")

	if v602 then
		return true, "stop"
	end

	return true
end
t62.step = function()
	if not v27("autoSummon") then
		return
	end

	local v603 = v38(t3.sumStartAt, 0)

	if v603 > 0 and not t62.spending then
		if not t22.data or v38(t22.data.gems, 0) < v603 then
			t62.note = "Saving up - starts at " .. v44(v603) .. " gems"
			task.wait(3)

			return
		end

		t62.spending = true
	end

	local v604, v605 = t62.once()

	if not v604 and v605 == nil then
		t62.spending = false
	end

	if v605 ~= "stop" and v605 ~= "limit" then
		task.wait(v604 and t62.wait(t62.amount()) or 4)

		return
	end

	if t12.autoSummon then
		t12.autoSummon:Set(false)
	end

	t3.autoSummon = false

	local v606 = v605 == "limit" and "Reached your pull limit."

	if not v606 then
		v606 = "Stopped - you got " .. tostring(t62.last or "what you wanted"):gsub("%*", "")
	end

	v35("Auto Summon", v606, "Success")

	if v27("hookStop") then
		task.spawn(t14.send, "Auto Summon Stopped", "**" .. LocalPlayer.DisplayName .. "**: " .. v606, 2278750, {
			ping = true
		})
	end
end
t62.freeLeft = function()
	local data = t22.data

	if data then
		return t20.call("Defs", "FreeLeft", data, v47())
	end

	return nil
end
t62.freeStep = function()
	if not v27("autoFree") then
		return
	end

	local v608 = t62.freeLeft()

	if v608 and v608 > 0 then
		return
	end

	if v36("freeRoll", 30) then
		return
	end

	local data = t22.data
	local v610 = data and type(data.owned) == "table"

	v610 = v610 and table.clone(data.owned) or nil

	local Roll = t19.invoke("Roll", 10, 10, nil, "free", t62.featured(), nil)

	if t19.ok(Roll) then
		t62.results(Roll, true, v610)
		t62.note = "Used your free summon"
	end
end
t62.bar = function(p142, p143)
	local v612 = p143 or 20
	local v613 = math.floor(math.clamp(p142, 0, 1) * v612 + 0.5)

	return "[" .. string.rep("#", v613) .. string.rep("-", v612 - v613) .. "]"
end

do
	t62.pityText = function(p144)
		local Defs = t20.get("Defs")

		if p144 then
			if Defs and type(Defs.PityOf) == "function" then
				local ok, result = pcall(Defs.PityOf, p144)
				local v617 = v38(Defs.StandardPity, 0)

				if not ok then
					return "?"
				end

				local v618 = v38(result, 0)

				if v617 <= 0 then
					return v44(v618) .. " pulls"
				end

				return t62.bar(math.clamp(v618 / v617, 0, 1)) .. " " .. v44(v618) .. " / " .. v44(v617) .. " (" .. v44(math.max(0, v617 - v618)) .. " pulls to a guaranteed Mythic)"
			end
		end

		return "?"
	end
end

t62.statusText = function()
	local data = t22.data
	local v620 = t62.freeLeft()
	local v621 = v38
	local v622 = v621(t20.get("Defs") and t20.get("Defs").FreeEvery, 86400)
	local v623 = t62.cost(t62.amount(), t62.tier())
	local v624 = t23.gems()
	local v625 = v38(t3.sumLimit, 0)
	local v627 = "Gems: " .. (data and v44(data.gems) or "?") .. "   Usable (after reserve): " .. v44(v624)
	local v628 = "Next x" .. t62.amount() .. ": " .. t62.bar(v623 > 0 and v624 / v623 or 1) .. " " .. v44(math.min(v624, v623)) .. " / " .. v44(v623)
	local v629 = v620 == nil and "?"
	local v630 = "Free Summon: " .. (v629 or v620 <= 0 and "Ready!" or t62.bar(1 - v620 / v622) .. " in " .. v39(v620))
	local v631 = "Mythic Pity: " .. t62.pityText(data)
	local v632 = "This Session: " .. t62.sessionPulls .. (v625 > 0 and " / " .. v625 or "") .. " pulls   New " .. t2.stats.newUnits .. "   Mythic " .. t2.stats.mythics .. "   Secret " .. t2.stats.secrets
	local v633 = "Now: " .. t62.note
	local t69 = {
		v627,
		v628,
		v630,
		v631,
		v632,
		v633
	}

	return table.concat(t69, "\n")
end

local t70 = {
	note = "Idle",
	SIZES = {
		Small = "s",
		Medium = "m",
		Large = "l"
	},
	TARGETS = {
		"My Team",
		"All Owned Fighters",
		"Fighters I Pick"
	}
}

t70.trainList = function(p145)
	local scrollTarget = t3.scrollTarget or t70.TARGETS[1]
	local t71 = {}

	if scrollTarget == "All Owned Fighters" then
		for k in pairs(p145.owned) do
			table.insert(t71, k)
		end
	elseif scrollTarget == "Fighters I Pick" then
		for k in pairs(t17.keysFrom(t3.scrollPick)) do
			if p145.owned[k] ~= nil then
				table.insert(t71, k)
			end
		end
	else
		local ipairs_ = ipairs
		local team = type(p145.team) == "table" and p145.team or {}

		for _, v in ipairs_(team) do
			table.insert(t71, v)
		end
	end

	local v643 = t3.scrollOrder == "Highest Level First"
	local t72 = {}

	for _, v in ipairs(t71) do
		t72[v] = v38(t20.call("Defs", "LevelOf", p145, v), 0)
	end

	table.sort(t71, function(p146, p147)
		if v643 then
			return t72[p146] > t72[p147]
		end

		return t72[p146] < t72[p147]
	end)

	return t71
end
t70.sizes = function()
	local scrollSizes = t3.scrollSizes
	local t73 = {}

	for _, v in ipairs({
		"Large",
		"Medium",
		"Small"
	}) do
		if type(scrollSizes) == "table" and next(scrollSizes) ~= nil and not scrollSizes[v] then
			continue
		end

		table.insert(t73, t70.SIZES[v])
	end

	return t73
end
t70.rarityOk = function(p148)
	local awakenRarities = t3.awakenRarities

	if type(awakenRarities) == "table" then
		if next(awakenRarities) ~= nil then
			local _, v653 = t62.rarityOf(p148)

			return awakenRarities[v653] == true
		end
	end

	return true
end
t70.secretStep = function(p149)
	local Pets = t20.get("Pets")
	local Defs = t20.get("Defs")

	if not Pets or not Defs or type(Defs.CharKeys) ~= "table" then
		return false
	end

	local v656 = v38(Defs.MaxStars, 5)

	for _, charKey in ipairs(Defs.CharKeys) do
		if not v36("secretUse:" .. charKey) then
			local v659 = type(Pets.SecretStack) == "function" and Pets.SecretStack(charKey) or type(Pets.LimitedStacks) == "table" and Pets.LimitedStacks[charKey] or nil

			if type(v659) ~= "table" or not v659.key or not (v38(t20.call("Pets", "Eggs", p149, v659.key), 0) >= 1) or p149.owned[charKey] ~= nil and not (v38(p149.owned[charKey], 0) < v656) then
				continue
			end

			local Level = t19.invoke("Level", 8, "secret", charKey)

			if not t19.ok(Level) then
				v36("secretUse:" .. charKey, 300)

				continue
			end

			local stats = t2.stats

			stats.secretUses += 1
			t70.note = (Level.new and "Unlocked " or "+1 grade on ") .. t62.nameOf(charKey)

			return true
		end
	end

	return false
end

do
	t70.bondTeam = function(p150)
		if type(p150.team) ~= "table" or #p150.team == 0 then
			return
		end

		local Bond = t20.call("Bond", "Focus", p150, p150.team)

		if Bond and Bond ~= p150.bondOn then
			local Bond2 = t19.invoke("Bond", 8, "focus", Bond)

			if t19.ok(Bond2) then
				p150.bondOn = Bond
				t70.note = "Bond focus moved to " .. t62.nameOf(Bond)
			end
		end
	end
end

t70.step = function()
	local data = t22.data

	if not data or type(data.owned) ~= "table" then
		return
	end

	if v27("useSecret") and not v36("secretScan", 10) and t70.secretStep(data) then
		return
	end

	if v27("autoBondTeam") and not v36("bondTeam", 60) then
		t70.bondTeam(data)
	end

	if v27("autoDupe") then
		if type(data.dupes) == "table" then
			local v665 = v38(t20.get("Defs") and t20.get("Defs").MaxStars, 5)

			for k, dupe in pairs(data.dupes) do
				if v38(dupe, 0) > 0 and v38(data.owned[k], 0) < v665 and not v36("dupe:" .. tostring(k)) then
					local Level = t19.invoke("Level", 8, "dupe", k)

					if not t19.ok(Level) then
						v36("dupe:" .. tostring(k), 120)

						continue
					end

					local stats = t2.stats

					stats.dupes += 1
					data.owned[k] = Level.stars or data.owned[k]
					data.dupes[k] = v38(Level.left, 0) > 0 and Level.left or nil
					t70.note = "+1 grade on " .. t62.nameOf(k)

					return
				end
			end
		end
	end

	if v27("autoAwaken") then
		for k in pairs(data.owned) do
			if t70.rarityOk(k) and not v36("awaken:" .. tostring(k)) then
				local Defs = t20.call("Defs", "CanAwaken", data, k)
				local Defs2 = t20.call("Defs", "AwakenReq", k)
				local medal = type(Defs2) ~= "table" or Defs2.medal or t23.gems() >= v38(Defs2.gems, 0)

				if Defs ~= true then
					continue
				end

				if not medal then
					continue
				end

				local Evolve = t19.invoke("Evolve", 8, k)

				if not t19.ok(Evolve) then
					v36("awaken:" .. tostring(k), 300)

					continue
				end

				local stats = t2.stats

				stats.awakens += 1
				t70.note = "Awakened " .. t62.nameOf(k)

				return
			end
		end
	end

	if v27("autoMedal") then
		for k in pairs(data.owned) do
			if data.evo and data.evo[k] or v36("medal:" .. tostring(k)) then
				continue
			end

			local Defs = t20.call("Defs", "MedalCraftCost", k)
			local Defs2 = t20.call("Defs", "AwakenReq", k)

			if Defs and type(Defs2) == "table" and Defs2.medal then
				if not (v38(data.medals and data.medals[k], 0) < v38(Defs2.medal, 0)) then
					continue
				end

				local v679 = t23.ore()

				if not (v38(Defs, 0) <= v679) then
					continue
				end

				local v680 = v38(t20.call("Defs", "LevelOf", data, k), 0)

				if not (v38(Defs2.level, 0) <= v680) then
					continue
				end

				local Evolve = t19.invoke("Evolve", 8, k, "craftmedal")

				if not t19.ok(Evolve) then
					v36("medal:" .. tostring(k), 300)

					continue
				end

				local stats = t2.stats

				stats.medals += 1
				t70.note = "Crafted a medal for " .. t62.nameOf(k)

				return
			end
		end
	end

	if v27("autoMythic") and not v36("mythicCraft", 20) then
		local Defs = t20.get("Defs")
		local v684 = v38(Defs and Defs.MythicCraftCost, 10)
		local v685 = v38(data.mythicTokens, 0) - v684

		if v38(t3.mtokenReserve, 0) <= v685 then
			local v686 = t17.keysFrom(t3.mythicPick)
			local v687 = v38(Defs and Defs.MaxStars, 5)
			local ipairs_ = ipairs
			local Defs2 = t20.call("Defs", "MythicList") or {}

			for _, v in ipairs_(Defs2) do
				if next(v686) == nil or v686[v] then
					if not (v38(data.owned[v], 0) + v38(data.dupes and data.dupes[v], 0) < v687) then
						continue
					end

					local Gear = t19.invoke("Gear", 8, "mythic", v)

					if not t19.ok(Gear) then
						continue
					end

					local stats = t2.stats

					stats.mythicCrafts += 1
					data.mythicTokens = v38(data.mythicTokens, 0) - v684
					t70.note = "Crafted " .. t62.nameOf(v)

					return
				end
			end
		end
	end

	if v27("autoScroll") and type(data.scrolls) == "table" then
		local v694 = t70.sizes()
		local v695, v696

		for _, v in ipairs(t70.trainList(data)) do
			if type(v) == "string" and not v36("scroll:" .. v) then
				local exitTo

				for _, v2 in ipairs(v694) do
					v695 = v38(data.scrolls[v2], 0) - v38(t3.scrollReserve, 0)

					if v695 > 0 then
						v696 = v2
						exitTo = 1

						break
					end
				end

				if exitTo ~= 1 then
					continue
				end

				local v702 = math.min(v695, 25)
				local Level = t19.invoke("Level", 8, "scroll", v, v696, v702)

				if not t19.ok(Level) then
					v36("scroll:" .. v, 180)

					continue
				end

				local stats = t2.stats

				stats.scrolls += v702
				data.scrolls[v696] = v38(data.scrolls[v696], 0) - v702
				t70.note = "Used XP scrolls on " .. t62.nameOf(v)

				return
			end
		end
	end

	if v27("autoBond") and t3.bondFocus and not v36("bond", 600) then
		local key = next(t17.keysFrom({
			[t3.bondFocus] = true
		}))

		if key then
			local Bond = t19.invoke("Bond", 8, "focus", key)

			if t19.ok(Bond) then
				t70.note = "Bond focus set on " .. t3.bondFocus
			end
		end
	end
end

local t74 = {
	note = "Idle",
	rarities = function()
		local Meta = t20.get("Meta")
		local t75 = {}

		if Meta and type(Meta.GearRarities) == "table" then
			for _, gearRarity in ipairs(Meta.GearRarities) do
				table.insert(t75, gearRarity.name)
			end
		end

		return #t75 > 0 and t75 or {
			"Common",
			"Rare",
			"Epic",
			"Legendary",
			"Mythic",
			"Limited",
			"Secret",
			"Divine"
		}
	end,
	grades = function()
		local Equip = t20.get("Equip")
		local t76 = {}

		if Equip and type(Equip.Grades) == "table" then
			for _, grade in ipairs(Equip.Grades) do
				table.insert(t76, tostring(grade.id))
			end
		end

		return #t76 > 0 and t76 or {
			"X",
			"S",
			"A",
			"B",
			"C",
			"D"
		}
	end,
	rarityName = function(p151)
		local Meta = t20.get("Meta")
		local GearRarities = Meta and Meta.GearRarities

		GearRarities = GearRarities and Meta.GearRarities[p151]

		return GearRarities and GearRarities.name or tostring(p151)
	end,
	gradeOf = function(p152)
		local Equip = t20.call("Equip", "Grade", p152)
		local v719 = type(Equip) == "table" and tostring(Equip.id)

		return v719 or nil
	end
}

t74.gradeRank = function(p153)
	local v720 = t74.grades()

	for i, v in ipairs(v720) do
		if v == p153 then
			return #v720 - i + 1
		end
	end

	return 0
end

do
	t74.score = function(p154)
		local Equip = t20.get("Equip")
		local RarityMult = Equip and Equip.RarityMult

		RarityMult = RarityMult and v38(Equip.RarityMult[p154.r], v38(p154.r, 1)) or v38(p154.r, 1)

		local v725 = v38(t20.call("Equip", "Quality", p154), 0.5)
		local v726 = Equip and v38(Equip.LevelBonus, 0.1)

		return RarityMult * (1 + (v726 or 0.1) * v38(p154.l, 0)) * (0.5 + v725)
	end
end

t74.worn = function(p155, p156)
	local Meta = t20.call("Meta", "Wearer", p155, p156)

	return Meta ~= nil and Meta ~= false
end
t74.pending = function(p157, p158)
	return type(p157.smithPending) == "table" and p157.smithPending.id == p158
end
t74.salvageList = function()
	local data = t22.data
	local t77 = {}
	local salvageRarities = t3.salvageRarities

	if not data or type(data.gear) ~= "table" or type(salvageRarities) ~= "table" or next(salvageRarities) == nil then
		return t77
	end

	local salvageGrades = t3.salvageGrades
	local v732 = type(salvageGrades) ~= "table" or next(salvageGrades) == nil
	local v733 = v38(t3.salvageKeep, 0)
	local t78 = {}

	if v733 > 0 then
		local t79 = {}

		for k, v in pairs(data.gear) do
			if type(v) == "table" and v.t then
				t79[v.t] = t79[v.t] or {}
				table.insert(t79[v.t], {
					id = k,
					s = t74.score(v)
				})
			end
		end

		for _, v in pairs(t79) do
			table.sort(v, function(p159, p160)
				return p159.s > p160.s
			end)

			for i = 1, math.min(v733, #v) do
				t78[v[i].id] = true
			end
		end
	end

	for k, v in pairs(data.gear) do
		if type(v) == "table" and not v.lk and salvageRarities[t74.rarityName(v.r)] and not t74.worn(data, k) and not t74.pending(data, k) and not t78[k] then
			local v743 = v732

			if not v743 then
				v743 = salvageGrades[t74.gradeOf(v) or ""] == true
			end

			local v744 = not v27("salvageKeepUpgraded") or v38(v.l, 0) == 0

			if v743 and v744 then
				table.insert(t77, k)
			end
		end
	end

	return t77
end
t74.bags = function(p161)
	local n8 = 0
	local gear = type(p161.gear) == "table" and p161.gear or {}

	for _ in pairs(gear) do
		n8 += 1
	end

	return n8, v38(t20.call("Meta", "BagCap", p161), 100), v38(t20.call("Pets", "Count", p161), 0), (v38(t20.call("Pets", "Cap", p161), 100))
end
t74.guardGear = function(p162)
	local v748, v749 = t74.bags(p162)
	local v750 = v748 - (v749 - math.floor(v38(t3.bagFree, 10)))

	if v750 <= 0 then
		return false
	end

	local t80 = {}

	for k, v in pairs(p162.gear) do
		if type(v) == "table" and not v.lk and v38(v.r, 1) <= 3 and v38(v.l, 0) == 0 and not t74.worn(p162, k) and not t74.pending(p162, k) then
			table.insert(t80, {
				id = k,
				s = t74.score(v)
			})
		end
	end

	if #t80 == 0 then
		t74.note = "Gear bag is almost full, but nothing is safe to salvage"

		return false
	end

	table.sort(t80, function(p163, p164)
		return p163.s < p164.s
	end)

	local t81 = {}

	for i = 1, math.min(v750, #t80) do
		table.insert(t81, t80[i].id)
	end

	local Gear = t19.invoke("Gear", 10, "salvagemany", t81)

	if not t19.ok(Gear) then
		return false
	end

	local stats = t2.stats

	stats.salvaged += #t81
	t74.note = "Bag guard: salvaged " .. #t81 .. " weakest gear to make room"

	return true
end
t74.guardPets = function(p165)
	local _, _, v760, v761 = t74.bags(p165)
	local v762 = v760 - (v761 - math.floor(v38(t3.bagFree, 10)))

	if v762 <= 0 then
		return false
	end

	if not v27("autoPetFuse") and t74.sellExtras() then
		return true
	end

	local t82 = {}
	local petBag = type(p165.petBag) == "table" and p165.petBag or {}

	for k, v in pairs(petBag) do
		if type(v) == "table" and not v.lk and k ~= p165.petId and v.sh == nil and v38(v.st, 0) == 0 and t74.petRarity(v) <= 2 then
			table.insert(t82, {
				id = k,
				s = t74.petScore(v)
			})
		end
	end

	if #t82 == 0 then
		t74.note = "Pet storage is almost full, but nothing is safe to sell"

		return false
	end

	table.sort(t82, function(p166, p167)
		return p166.s < p167.s
	end)

	local t83 = {}

	for i = 1, math.min(v762, #t82) do
		table.insert(t83, t82[i].id)
	end

	local Pet = t19.invoke("Pet", 10, "sellmany", t83)

	if not t19.ok(Pet) then
		return false
	end

	local stats = t2.stats

	stats.petsSold += #t83
	t74.note = "Bag guard: sold " .. #t83 .. " weakest pet" .. (#t83 == 1 and "" or "s") .. " to make room"

	return true
end
t74.bagText = function()
	local data = t22.data

	if not data then
		return "Waiting for your game data..."
	end

	local v772, v773, v774, v775 = t74.bags(data)

	local function v776(p168, p169, p170)
		local v777 = p170 > 0

		v777 = v777 and p169 / p170 or 0

		return p168 .. ": " .. v44(p169) .. " / " .. v44(p170) .. (v777 >= 1 and "  FULL" or v777 >= 0.9 and "  Almost full" or "")
	end

	local t84 = {
		v776("Gear Bag", v772, v773),
		v776("Pet Storage", v774, v775),
		"Now: " .. t74.note
	}

	return table.concat(t84, "\n")
end

do
	t74.salvage = function()
		local v779 = t74.salvageList()

		if #v779 == 0 then
			return false, "Nothing to salvage"
		end

		local Gear = t19.invoke("Gear", 10, "salvagemany", v779)

		if not t19.ok(Gear) then
			return false, t19.why(Gear)
		end

		local stats = t2.stats

		stats.salvaged += #v779
		t74.note = "Salvaged " .. #v779 .. " gear"

		return true
	end
end

do
	t74.equipBest = function()
		local data = t22.data

		if not data or type(data.gear) ~= "table" or type(data.team) ~= "table" then
			return
		end

		local Meta = t20.get("Meta")
		local v784 = v38(Meta and Meta.GearSlots, 2)
		local t85 = {}

		for k, v in pairs(data.gear) do
			if type(v) == "table" and v.t then
				table.insert(t85, {
					id = k,
					g = v,
					s = t74.score(v)
				})
			end
		end

		table.sort(t85, function(p171, p172)
			return p171.s > p172.s
		end)

		local t86 = {}
		local v789

		for _, v in ipairs(data.team) do
			local v792 = type(data.equip) == "table" and data.equip[v] or {}
			local t87 = {}

			for i = 1, v784 do
				local v795
				local v796, v797, v798 = ipairs(t85)
				local v799 = geniter(v796, v797, v798)
				local exitTo3

				while true do
					local v801 = table.pack(v799())

					if not v801[1] then
						break
					end

					v789 = v801[3]

					if not t86[v789.id] then
						local exitTo

						while not t87[v789.g.t] do
							local Meta2 = t20.call("Meta", "Wearer", data, v789.id)

							if Meta2 == nil or Meta2 == v or not table.find(data.team, Meta2) then
								exitTo = 1

								break
							end

							local exitTo2

							while true do
								local v805 = table.pack(v799())

								if v805[1] then
									v789 = v805[3]

									if not t86[v789.id] then
										break
									end
								else
									exitTo2 = 1

									break
								end
							end

							if exitTo2 == 1 then
								exitTo = 2

								break
							end
						end

						if exitTo == 1 then
							exitTo3 = 1

							break
						elseif exitTo == 2 then
							exitTo3 = 2

							break
						end
					end
				end

				if exitTo3 == 1 then
					v795 = v789
				elseif exitTo3 ~= 2 then
					continue
				end

				if v795 then
					t86[v795.id] = true
					t87[v795.g.t] = true

					local v806 = v792[i]

					if v806 == v795.id or v36("eq:" .. v .. i) then
						continue
					end

					local v807 = v806 and v806 ~= "" and data.gear[v806]

					if v807 and not (t74.score(v807) < v795.s) then
						continue
					end

					local Gear = t19.invoke("Gear", 8, "equip", v, i, v795.id)

					v36("eq:" .. v .. i, 60)

					if not t19.ok(Gear) then
						continue
					end

					local stats = t2.stats

					stats.equips += 1
					t74.note = "Equipped better gear on " .. t62.nameOf(v)

					return
				end
			end
		end
	end
end

t74.upgradeStep = function()
	local data = t22.data

	if data then
		if type(data.gear) == "table" then
			local v811 = math.floor(v38(t3.gearTarget, 5))

			for k, v in pairs(data.gear) do
				if type(v) == "table" and v38(v.l, 0) < v811 and t74.worn(data, k) and not v36("up:" .. tostring(k)) then
					local Meta = t20.call("Meta", "UpgradeCost", v)

					if Meta then
						local v815 = t23.ore()

						if not (v38(Meta, 0) <= v815) then
							continue
						end
					end

					local Gear = t19.invoke("Gear", 8, "upgrade", k)

					if not t19.ok(Gear) then
						v36("up:" .. tostring(k), 120)

						continue
					end

					local stats = t2.stats

					stats.upgrades += 1
					t74.note = "Upgraded a " .. t74.rarityName(v.r) .. " gear"

					return
				end
			end

			return
		end
	end
end
t74.breakStep = function()
	local data = t22.data

	if not data or type(data.gear) ~= "table" then
		return
	end

	for k, v in pairs(data.gear) do
		if type(v) == "table" and t74.worn(data, k) then
			if not t20.call("Meta", "BreakNeed", v) or v36("brk:" .. tostring(k)) then
				continue
			end

			local Meta = t20.call("Meta", "BreakDupes", data, k)
			local v822 = v38(t20.call("Meta", "BreakCost", v), 0)

			if type(Meta) == "table" and #Meta > 0 and v822 <= t23.gems() then
				local Gear = t19.invoke("Gear", 8, "limit", k, { type(Meta[1]) == "table" and Meta[1].id or Meta[1] })

				if t19.ok(Gear) then
					local stats = t2.stats

					stats.breaks += 1
					t74.note = "Limit broke a gear"

					return
				end
			end

			v36("brk:" .. tostring(k), 180)
		end
	end
end

do
	t74.reforgeStep = function()
		local data = t22.data

		if not data or type(data.gear) ~= "table" or not t3.reforgeGrade then
			return
		end

		local v826 = t74.gradeRank(t3.reforgeGrade)

		for k, v in pairs(data.gear) do
			if type(v) == "table" and t74.worn(data, k) then
				if not (t74.gradeRank(t74.gradeOf(v) or "") < v826) then
					continue
				end

				if v36("rf:" .. tostring(k)) then
					continue
				end

				local Meta = t20.call("Meta", "ReforgeCostOf", v)
				local v830 = type(Meta) == "table" and v38(Meta.ore, 0) or 0

				for i = 1, 20 do
					if v27("autoReforge") and not t2.paused and not (t23.ore() < v830) then
						local Gear = t19.invoke("Gear", 8, "autoreforge", {
							k,
							t3.reforgeGrade
						})
						local extra = t19.ok(Gear) and Gear.extra or nil

						if type(extra) == "table" then
							local stats = t2.stats

							stats.reforges += 1
							data.ore = v38(data.ore, 0) - v38(extra.ore, v830)

							if extra.better then
								t74.note = "Reforged a better roll (tier " .. tostring(extra.grade) .. ")"
							end

							if not extra.hit and not extra.out then
								task.wait(0.25)

								continue
							end
						else
							break
						end
					end

					break
				end

				v36("rf:" .. tostring(k), 60)

				return
			end
		end
	end
end

t74.craftStep = function()
	local data = t22.data
	local Equip = t20.get("Equip")
	local craftRarities = t3.craftRarities

	if not data or not Equip or type(Equip.Order) ~= "table" or type(craftRarities) ~= "table" or not next(craftRarities) then
		return
	end

	local t88 = {}
	local gear = type(data.gear) == "table" and data.gear or {}

	for _, v in pairs(gear) do
		if type(v) == "table" and v.t then
			t88[v.t] = true
		end
	end

	for _, v in ipairs(Equip.Order) do
		local v844 = Equip.Defs[v]

		if v844 and not t88[v] and craftRarities[t74.rarityName(v844.r)] and not v36("craft:" .. v) then
			if t20.call("Meta", "CraftCostOf", v) then
				local Gear = t19.invoke("Gear", 8, "craft", v)

				if t19.ok(Gear) then
					local stats = t2.stats

					stats.crafted += 1
					t74.note = "Crafted " .. v145(v844.name)

					return
				end
			end

			v36("craft:" .. v, 600)
		end
	end
end
t74.petRarity = function(p173)
	local Pets = t20.get("Pets")
	local v848 = Pets and type(Pets.Def) == "function" and p173 and Pets.Def(p173.k) or nil
	local rarity = v848 and v848.rarity or 1
	local Rarities = Pets and Pets.Rarities and Pets.Rarities[rarity]

	return rarity, Rarities and Rarities.name or tostring(rarity)
end
t74.petRarities = function()
	local Pets = t20.get("Pets")
	local t89 = {}

	if Pets and type(Pets.Rarities) == "table" then
		for _, rarity in ipairs(Pets.Rarities) do
			table.insert(t89, rarity.name)
		end
	end

	local v855 = #t89 > 0 and t89

	return v855 or {
		"Rare",
		"Epic",
		"Legendary",
		"Mythic",
		"Secret",
		"Divine"
	}
end
t74.petScore = function(p174)
	return t74.petRarity(p174) * 10000 + (p174.sh ~= nil and 1000 or 0) + v38(p174.st, 0) * 10 + v38(t20.call("Pets", "Quality", p174.k, p174.s), 0)
end
t74.sellPets = function()
	local data = t22.data
	local petSellRarities = t3.petSellRarities

	if not data or type(data.petBag) ~= "table" or type(petSellRarities) ~= "table" or next(petSellRarities) == nil then
		return false, "Pick which pet rarities to sell first."
	end

	local v858 = v38(t3.petKeep, 0)
	local t90 = {}

	for k, v in pairs(data.petBag) do
		if type(v) == "table" and v.k then
			t90[v.k] = t90[v.k] or {}
			table.insert(t90[v.k], {
				id = k,
				s = t74.petScore(v)
			})
		end
	end

	local t91 = {}

	for _, v in pairs(t90) do
		table.sort(v, function(p175, p176)
			return p175.s > p176.s
		end)

		for i = 1, math.min(v858, #v) do
			t91[v[i].id] = true
		end
	end

	local t92 = {}

	for k, v in pairs(data.petBag) do
		if type(v) == "table" and not v.lk then
			if k ~= data.petId and v.sh == nil and v38(v.st, 0) == 0 and not t91[k] then
				local _, v870 = t74.petRarity(v)

				if petSellRarities[v870] then
					table.insert(t92, k)
				end
			end
		end
	end

	if #t92 == 0 then
		return false, "No pets to sell."
	end

	local Pet = t19.invoke("Pet", 10, "sellmany", t92)

	if not t19.ok(Pet) then
		return false, t19.why(Pet)
	end

	local stats = t2.stats

	stats.petsSold += #t92
	t74.note = "Sold " .. #t92 .. " pet" .. (#t92 == 1 and "" or "s")

	return true
end
t74.keepRows = function()
	local Meta = t20.get("Meta")
	local v874 = Meta and type(Meta.AutoSellRows) == "table"

	return v874 and Meta.AutoSellRows or {}, Meta and type(Meta.AutoSellTiers) == "table" and Meta.AutoSellTiers or {
		"S",
		"A",
		"B",
		"C",
		"D"
	}
end

do
	t74.keepRarities = function()
		local t93 = {}
		local v876 = t74.keepRows()

		for _, v in ipairs(v876) do
			if type(v) == "table" and type(v.key) == "string" then
				table.insert(t93, v145(v.key))
			end
		end

		if #t93 == 0 then
			t93 = {
				"Common",
				"Epic",
				"Legendary",
				"Mythic"
			}
		end

		return t93
	end
end

t74.saveAutoKeep = function(p177)
	local v879 = p177 and {}

	v879 = v879 or t3.asRarities or {}

	if not p177 and next(v879) == nil then
		return false, "Pick which rarities the game should salvage first."
	end

	local asKeep = t3.asKeep or {}
	local v881, v882 = t74.keepRows()

	if #v881 == 0 then
		return false, "Still loading the game's gear data."
	end

	local v883 = table.concat(v882)
	local t94 = {}

	for _, v in ipairs(v881) do
		if v879[v145(v.key)] then
			local s2 = ""

			for _, v2 in ipairs(v882) do
				if asKeep[v2] then
					s2 ..= v2
				end
			end

			t94[v.key] = s2
		else
			t94[v.key] = v883
		end
	end

	local Gear = t19.invoke("Gear", 8, "autokeep", t94)

	if not t19.ok(Gear) then
		return false, t19.why(Gear)
	end

	t74.note = p177 and "The game's auto salvage is off" or "Saved auto salvage to the game"

	return true
end
t74.autoKeepText = function()
	local data = t22.data
	local autoKeep = data and data.autoKeep

	if type(autoKeep) ~= "table" or next(autoKeep) == nil then
		return "Off: the game keeps every new piece of gear"
	end

	local t95 = {}
	local v894 = t74.keepRows()

	for _, v in ipairs(v894) do
		local v897 = autoKeep[v.key]

		if type(v897) == "string" then
			local t96 = {}

			for match in v897:gmatch(".") do
				table.insert(t96, match)
			end

			table.insert(t95, v145(v.key) .. ": " .. (#t96 == 0 and "Salvage every drop" or "Keep grade " .. table.concat(t96, ", ") .. ", salvage the rest"))
		end
	end

	return #t95 > 0 and table.concat(t95, "\n") or "Off: the game keeps every new piece of gear"
end

do
	t74.sellExtras = function()
		local data = t22.data

		if not data then
			return false, "Still loading your data."
		end

		local Pets = t20.get("Pets")
		local v902
		local n9 = 0

		if Pets and type(Pets.Extras) == "function" then
			local ok, result, result2 = pcall(Pets.Extras, data)

			if ok then
				v902 = result
				n9 = v38(result2, 0)
			end
		end

		if type(v902) ~= "table" or #v902 == 0 then
			return false, "No spare pets. Your best copy of each pet always stays."
		end

		local Pet = t19.invoke("Pet", 10, "extras")

		if not t19.ok(Pet) and Pet ~= true then
			return false, t19.why(Pet)
		end

		local stats = t2.stats

		stats.petsSold += #v902
		t74.note = "Sold " .. #v902 .. " spare pet" .. (#v902 == 1 and "" or "s") .. (n9 > 0 and " for " .. v44(n9) .. " gems" or "")

		return true
	end
end

t74.fuseStep = function()
	local data = t22.data

	if not data or type(data.petBag) ~= "table" then
		return
	end

	local Pets = t20.get("Pets")
	local v911 = v38(Pets and Pets.MaxStars, 5)
	local t97 = {}

	for k, v in pairs(data.petBag) do
		if type(v) == "table" and v.k then
			t97[v.k] = t97[v.k] or {}
			table.insert(t97[v.k], {
				id = k,
				it = v,
				s = t74.petScore(v) + (k == data.petId and 1000000 or 0)
			})
		end
	end

	for k, v in pairs(t97) do
		if not (#v >= 2) or v36("fuse:" .. k) then
			continue
		end

		table.sort(v, function(p178, p179)
			return p178.s > p179.s
		end)

		local v917 = v[1]

		if v38(v917.it.st, 0) < v911 then
			local Pets2 = t20.call("Pets", "Fodder", data, v917.id)

			if Pets2 and Pets2 ~= v917.id then
				local Pet = t19.invoke("Pet", 8, "fuse", v917.id, Pets2)

				if t19.ok(Pet) then
					local stats = t2.stats

					stats.fused += 1
					data.petBag[Pets2] = nil
					t74.note = "Fused a pet"

					return
				end
			end
		end

		v36("fuse:" .. k, 300)
	end
end

do
	t74.bestPet = function()
		local data = t22.data

		if not data or type(data.petBag) ~= "table" then
			return nil
		end

		local v922
		local n10 = -1

		for k, v in pairs(data.petBag) do
			if type(v) == "table" then
				local v926 = t74.petScore(v)

				if n10 < v926 then
					v922 = k
					n10 = v926
				end
			end
		end

		return v922
	end
end

do
	t74.petAlert = function(p180)
		local data = t22.data

		if not v27("hookPetDrops") or not data or type(data.petBag) ~= "table" or not p180 then
			return
		end

		for k, v in pairs(data.petBag) do
			if not p180[k] and type(v) == "table" then
				local v930, v931 = t74.petRarity(v)

				if v930 >= 4 then
					local Pets = t20.get("Pets")
					local Def = Pets and Pets.Def and Pets.Def(v.k)
					local spawn = task.spawn
					local send = t14.send
					local s3 = "Rare Pet!"
					local DisplayName = LocalPlayer.DisplayName
					local v938 = v145(Def and Def.name or v.k)
					local v939 = v.sh and " SHINY"

					spawn(send, s3, "**" .. DisplayName .. "** got a **" .. v938 .. "** (" .. v931 .. ")" .. (v939 or "") .. ".", 16729712, {
						ping = true
					})
				end
			end
		end
	end
end

do
	t74.crestRarities = function()
		local Crests = t20.get("Crests")
		local t98 = {}

		if Crests and type(Crests.Rarities) == "table" then
			for _, rarity in ipairs(Crests.Rarities) do
				table.insert(t98, rarity.name)
			end
		end

		return #t98 > 0 and t98 or {
			"Common",
			"Epic",
			"Legendary",
			"Mythic",
			"Secret"
		}
	end
end

t74.crestStep = function()
	local data = t22.data
	local Crests = t20.get("Crests")

	if data then
		if Crests and t3.crestTarget and type(data.team) == "table" then
			local n11 = 0

			for i, v in ipairs(t74.crestRarities()) do
				if v == t3.crestTarget then
					n11 = i
				end
			end

			if n11 == 0 then
				return
			end

			local v949 = v38(Crests.RollCost, 1)

			for _, v in ipairs(data.team) do
				if not v36("crest:" .. v) then
					local Crests2 = t20.call("Crests", "Of", data, v)
					local Defs = Crests2 and Crests.Defs and Crests.Defs[Crests2]

					if not ((Defs and v38(Defs.r, 0) or 0) < n11) then
						continue
					end

					for i = 1, 30 do
						if v27("autoCrest") and not t2.paused and not (v38(data.crestTokens, 0) - v949 < v38(t3.crestReserve, 0)) then
							local Crest = t19.invoke("Crest", 8, "auto", {
								v,
								n11
							})
							local res = t19.ok(Crest) and Crest.res or nil

							if type(res) == "table" then
								local stats = t2.stats

								stats.crests += 1
								data.crestTokens = v38(data.crestTokens, 0) - v949

								if not res.hit and not res.out then
									task.wait(0.2)

									continue
								end

								if res.hit then
									t74.note = "Rolled a " .. t3.crestTarget .. " crest on " .. t62.nameOf(v)
								end

								break
							end
						end

						break
					end

					v36("crest:" .. v, 30)

					return
				end
			end

			return
		end
	end
end
t74.lockStep = function()
	local data = t22.data

	if not data then
		return
	end

	local lockGearRarities = t3.lockGearRarities

	if v27("lockGear") then
		if type(lockGearRarities) == "table" and next(lockGearRarities) and type(data.gear) == "table" then
			for k, v in pairs(data.gear) do
				if type(v) == "table" and not v.lk and lockGearRarities[t74.rarityName(v.r)] and not v36("lockg:" .. tostring(k)) then
					local Gear = t19.invoke("Gear", 8, "lock", k, true)

					if not t19.ok(Gear) then
						v36("lockg:" .. tostring(k), 600)

						continue
					end

					v.lk = true

					local stats = t2.stats

					stats.locked += 1
					t74.note = "Locked a " .. t74.rarityName(v.r) .. " gear"

					return
				end
			end
		end
	end

	local lockPetRarities = t3.lockPetRarities

	if (v27("lockPets") or v27("lockShiny")) and type(data.petBag) == "table" then
		for k, v in pairs(data.petBag) do
			if type(v) == "table" then
				if v.lk or v36("lockp:" .. tostring(k)) then
					continue
				end

				local _, v968 = t74.petRarity(v)

				if not (v27("lockPets") and type(lockPetRarities) == "table" and lockPetRarities[v968] or v27("lockShiny") and v.sh ~= nil) then
					continue
				end

				local Pet = t19.invoke("Pet", 8, "lock", k, true)

				if not t19.ok(Pet) then
					v36("lockp:" .. tostring(k), 600)

					continue
				end

				v.lk = true

				local stats = t2.stats

				stats.locked += 1
				t74.note = "Locked a " .. v968 .. " pet"

				return
			end
		end
	end
end
t74.step = function()
	local data = t22.data

	if not data then
		return
	end

	if (v27("lockGear") or v27("lockPets") or v27("lockShiny")) and not v36("lockScan", 4) then
		t74.lockStep()
	end

	if v27("bagGuardGear") and not v36("bagGuardGear", 15) then
		t74.guardGear(data)
	end

	if v27("bagGuardPets") and not v36("bagGuardPets", 15) then
		t74.guardPets(data)
	end

	if v27("autoEquipGear") and not v36("eqBest", 20) then
		t74.equipBest()
	end

	if v27("autoUpgradeGear") then
		t74.upgradeStep()
	end

	if v27("autoBreak") then
		t74.breakStep()
	end

	if v27("autoReforge") then
		t74.reforgeStep()
	end

	if v27("autoCraft") and not v36("craftScan", 30) then
		t74.craftStep()
	end

	if v27("autoSalvage") and not v36("salvage", 15) then
		t74.salvage()
	end

	if v27("autoPetFuse") then
		if not v36("fuseScan", 10) then
			t74.fuseStep()
		end
	end

	if v27("autoPetSell") and not v36("petSell", 20) then
		t74.sellPets()
	end

	if v27("autoPetExtras") and not v27("autoPetFuse") and not v36("petExtras", 30) then
		t74.sellExtras()
	end

	if v27("autoPetEquip") and not v36("petEquip", 15) then
		local v972 = t74.bestPet()

		if v972 and v972 ~= data.petId then
			local Pet = t19.invoke("Pet", 8, "equip", v972)

			if t19.ok(Pet) then
				data.petId = v972
				t74.note = "Equipped your best pet"
			end
		end
	end

	for _, v in ipairs({
		{
			flag = "autoEggs",
			key = "egg",
			act = "hatch",
			res = "eggReserve"
		},
		{
			flag = "autoBeast",
			key = "beast",
			act = "beast",
			res = "beastReserve"
		}
	}) do
		if v27(v.flag) and not v36("hatch:" .. v.key) then
			local v976 = math.min(v38(t20.call("Pets", "Eggs", data, v.key), 0) - v38(t3[v.res], 0), v38(t20.call("Pets", "Room", data), 10), math.clamp(math.floor(v38(t3.hatchBatch, 10)), 1, 10))

			if v976 > 0 then
				local v977 = type(data.petBag) == "table" and table.clone(data.petBag) or nil
				local Pet = t19.invoke("Pet", 10, v.act, v976)

				if t19.ok(Pet) then
					local stats = t2.stats

					stats.hatched += v976
					t74.note = "Hatched " .. v976 .. " egg" .. (v976 == 1 and "" or "s")
					task.delay(2, t74.petAlert, v977)
				else
					v36("hatch:" .. v.key, 60)
				end
			else
				v36("hatch:" .. v.key, 30)
			end
		end
	end

	if v27("autoCapsule") and not v36("capsule", 8) then
		local Pets = t20.get("Pets")
		local Capsules = Pets and Pets.Capsules or {}
		local v982 = v38(data.capSpins, 0) - v38(t3.capsuleReserve, 0)

		if v982 >= 1 and #Capsules > 0 then
			local v983 = math.min(v982, 10)
			local Pet = t19.invoke("Pet", 8, "capsule", 1, v983)

			if t19.ok(Pet) then
				local stats = t2.stats

				stats.spins += v983
				t74.note = "Spun " .. v983 .. " pet capsule" .. (v983 == 1 and "" or "s")
			end
		end
	end

	if v27("autoCrest") then
		t74.crestStep()
	end
end

local t99 = {
	note = "Idle",
	CODES = {
		"310KCCU",
		"20KCCU",
		"MAINT",
		"SORRYRESET!",
		"JUSTICEFORCRYUX!",
		"THANKYOUCCU!",
		"THANKYOU",
		"THANK YOU",
		"RELEASE",
		"SORRY4BUGS",
		"QOLUPDATE",
		"PIXELLEGENDS",
		"UPDATE3!",
		"UPDATE2",
		"THANKYOU1",
		"THANKS1K",
		"Sorryreset!"
	}
}

do
	t99.claim = function(p181, ...)
		local Claim = t19.invoke("Claim", 8, p181, ...)

		if t19.ok(Claim) then
			local stats = t2.stats

			stats.claims += 1
			t99.note = "Claimed " .. p181

			return true
		end

		return false, t19.why(Claim)
	end
end

t99.readyMilestones = function()
	local data = t22.data
	local Meta = t20.get("Meta")
	local t100 = {}

	if not data or not Meta then
		return t100
	end

	local t101 = {
		Meta.IndexRewards or {},
		Meta.Achievements or {}
	}

	for _, v in ipairs(t101) do
		for _, v2 in ipairs(v) do
			if type(v2) == "table" and v2.id and (not data.ms or not data.ms[v2.id]) then
				local v997 = v38(t20.call("Meta", "MilestoneProgress", data, v2), 0)

				if v38(v2.goal, math.huge) <= v997 then
					table.insert(t100, v2.id)
				end
			end
		end
	end

	return t100
end
t99.indexReady = function()
	return #t99.readyMilestones()
end
t99.milestones = function()
	local data = t22.data
	local n12 = 0

	for _, v in ipairs(t99.readyMilestones()) do
		if not v36("ms:" .. tostring(v)) then
			if t99.claim("milestone", v) then
				n12 += 1
				data.ms = data.ms or {}
				data.ms[v] = true
			else
				v36("ms:" .. tostring(v), 300)
			end
		end
	end

	return n12
end

local function mail()
	local data = t22.data
	local Mail = data and t20.call("Mail", "List", data) or {}
	local n13 = 0
	local v1006 = type(Mail) == "table" and Mail or {}

	for _, v in ipairs(v1006) do
		if v.id and not v36("mail:" .. v.id) then
			local Auction = t19.invoke("Auction", 8, "claim", v.id)

			if t19.ok(Auction) then
				n13 += 1

				local stats = t2.stats

				stats.mails += 1
			else
				v36("mail:" .. v.id, 600)
			end
		end
	end

	return n13
end

t99.mail = mail
t99.tutorialDone = function()
	local data = t22.data

	return data ~= nil and v38(data.tut, 2) >= 2
end
t99.finishTutorial = function()
	local Tutorial = t19.invoke("Tutorial", 8, "done")

	return t19.ok(Tutorial), t19.why(Tutorial)
end
t99.code = function(p182)
	local v1013 = tostring(p182 or ""):gsub("^%s+", ""):gsub("%s+$", "")

	if v1013 == "" then
		return false, "Type a code first."
	end

	local Code = t19.invoke("Code", 8, v1013)

	if not t19.ok(Code) then
		return false, t19.why(Code)
	end

	local stats = t2.stats

	stats.codes += 1

	return true
end

do
	t99.allCodes = function()
		local t102 = {}
		local t103 = {}

		for _, code in ipairs(t99.CODES) do
			if not t103[code] then
				t103[code] = true
				table.insert(t102, code)
			end
		end

		local extraCodes = t3.extraCodes or ""

		for match in string.gmatch(tostring(extraCodes), "[^,;%s]+") do
			if not t103[match] then
				t103[match] = true
				table.insert(t102, match)
			end
		end

		return t102
	end
end

t99.codes = function()
	local n14 = 0
	local v1023, v1024, v1025 = ipairs(t99.allCodes())
	local v1026 = geniter(v1023, v1024, v1025)
	local v1027 = table.pack(v1026())
	local ok = not v1027[1]
	local v1029

	if not ok then
		v1029 = v1027[3]
		ok = not t2.alive
	end

	local note

	if ok then
		note = n14 > 0

		if note then
			local v1031 = n14 == 1 and "" or "s"

			note = "Redeemed " .. n14 .. " code" .. v1031
		end
	else
		while true do
			if t99.code(v1029) then
				n14 += 1
			end

			task.wait(0.4)

			local v1032 = table.pack(v1026())

			if v1032[1] then
				v1029 = v1032[3]

				if t2.alive then
					continue
				end
			end

			break
		end

		note = n14 > 0

		if note then
			note = "Redeemed " .. n14 .. " code" .. (n14 == 1 and "" or "s")
		end
	end

	t99.note = note or "No new codes"

	return n14
end
t99.step = function()
	local data = t22.data

	if v27("autoDaily") and not v36("claimDaily", 300) then
		t99.claim("daily")
	end

	if v27("autoOffline") and (not data or data.offline) and not v36("claimOffline", 120) then
		t99.claim("offline")
	end

	if v27("autoQuests") and not v36("claimQuests", 30) then
		local Meta = data and t20.call("Meta", "Claimable", data)

		if type(Meta) ~= "table" or Meta.missions or Meta.milestones then
			t99.claim("all")
		end

		if not v36("claimBonus", 300) then
			t99.claim("bonus")
		end
	end

	if v27("autoIndex") and data and not v36("claimIndex", 20) then
		t99.milestones()
	end

	if v27("autoGroup") and not v36("claimGroup", 1800) then
		t99.claim("group")
	end

	if v27("autoMail") and not v36("claimMail", 60) then
		t99.mail()
	end

	if v27("autoBags") and not v36("wbBags", 120) then
		if t19.ok(t19.invoke("WorldBoss", 8, "openbag")) then
			t99.note = "Opened world boss bags"
		end

		if t16.inGuild() and t19.ok(t19.invoke("Guild", 8, "openbag")) then
			t99.note = "Opened guild loot bags"
		end

		if v27("autoTutorial") and data and not t99.tutorialDone() and not v36("tut", 120) then
			t99.finishTutorial()
		end

		if v27("autoCodes") and not v36("codesAuto", 1800) then
			t99.codes()
		end
	else
		if v27("autoTutorial") and data and not t99.tutorialDone() and not v36("tut", 120) then
			t99.finishTutorial()
		end

		if v27("autoCodes") and not v36("codesAuto", 1800) then
			t99.codes()
		end
	end
end
t99.allNow = function()
	local n15 = 0

	for _, v in ipairs({
		"daily",
		"offline",
		"all",
		"bonus",
		"group"
	}) do
		if t99.claim(v) then
			n15 += 1
		end
	end

	if t19.ok(t19.invoke("WorldBoss", 8, "openbag")) then
		n15 += 1
	end

	local v1038 = n15 + t99.milestones() + t99.mail()

	if t16.inGuild() then
		if t19.ok(t19.invoke("Guild", 8, "checkin")) then
			v1038 += 1
		end

		if t19.ok(t19.invoke("Guild", 8, "openbag")) then
			v1038 += 1
		end

		v1038 += t16.claimAll()
	end

	return v1038
end

local t104 = {
	gui = function()
		local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

		return PlayerGui and PlayerGui:FindFirstChild("RollBrawl") or nil
	end
}

t104.apply = function(p183)
	local v1041 = t104.gui()

	if v1041 then
		if v1041:IsA("ScreenGui") then
			v1041.Enabled = not p183
		end
	end
end

local t105

do
	t105 = {
		note = "Idle",
		mod = function()
			return t20.get("Tavern")
		end,
		party = function(p184, p185, p186, p187)
			local v1043 = t105.mod()
			local Defs = t20.get("Defs")

			if not v1043 or not Defs or type(p185) ~= "table" or type(p185.reqs) ~= "table" then
				return nil
			end

			local t106 = {}
			local owned = p184.owned or {}

			for k in pairs(owned) do
				if not p186[k] and not p187[k] and Defs.Chars[k] then
					table.insert(t106, k)
				end
			end

			table.sort(t106, function(p188, p189)
				return (Defs.Chars[p188].rarity or 0) < (Defs.Chars[p189].rarity or 0)
			end)

			local t107 = {}
			local t108 = {}

			for _, req in ipairs(p185.reqs) do
				local n16 = 0

				for _, v in ipairs(t107) do
					if v1043.Fits(req, v) then
						n16 += 1
					end
				end

				for _, v in ipairs(t106) do
					if v38(req.n, 1) <= n16 then
						break
					end

					if not t108[v] then
						if v1043.Fits(req, v) then
							t108[v] = true
							table.insert(t107, v)
							n16 += 1
						end
					end
				end

				if not (n16 < v38(req.n, 1)) then
					continue
				end

				return nil
			end

			for _, v in ipairs(t106) do
				if v38(p185.size, 0) <= #t107 then
					break
				end

				if not t108[v] then
					t108[v] = true
					table.insert(t107, v)
				end
			end

			if #t107 ~= v38(p185.size, -1) then
				return nil
			end

			local v1059 = v1043.Met(p184, p185, t107)

			if type(v1059) == "table" then
				if v1059.all and v1059.full then
					return t107
				end
			end

			return nil
		end
	}
end

do
	t105.step = function()
		local data = t22.data
		local v1061 = t105.mod()

		if not data or not v1061 then
			return
		end

		local v1062 = math.floor(v47())
		local v1063 = v1061.Runs(data, v1062)

		for _, v in ipairs(v1063) do
			if not (v.left <= 0) or v36("tavc:" .. v.slot, 30) then
				continue
			end

			local Tavern = t19.invoke("Tavern", 8, "collect", v.slot)

			if t19.ok(Tavern) then
				local stats = t2.stats

				stats.tavern += 1
				t105.note = "Collected a tavern mission"

				return
			end
		end

		local v1068 = v1061.SlotCount(data)
		local t109 = {}

		for _, v in ipairs(v1063) do
			if v.i <= v1061.SlotCount(data) then
				v1068 -= 1
			end

			if v.left > 0 then
				local ipairs_ = ipairs
				local f = type(v.run.f) == "table" and v.run.f or {}

				for _, v2 in ipairs_(f) do
					t109[v2] = true
				end
			end
		end

		if v1068 <= 0 then
			t105.note = "All tavern slots are busy"

			return
		end

		local t110 = {}
		local team = type(data.team) == "table" and data.team or {}

		for _, v in ipairs(team) do
			t110[v] = true
		end

		local v1080, v1081, v1082 = v1061.Today(data, v1062)
		local v1083 = v1061.Board(LocalPlayer.UserId, v1080, v1081)
		local t111 = {}

		for i = 1, v1061.Count(data) do
			if v1083[i] then
				table.insert(t111, v1083[i])
			end
		end

		table.sort(t111, function(p190, p191)
			return v38(p190.hours, 0) < v38(p191.hours, 0)
		end)

		for _, v in ipairs(t111) do
			local idx = v.idx

			if v38(v.hours, 0) <= v38(t3.tavernHours, 24) and type(v1082) == "table" and not v1082[tostring(idx)] and not v36("tavs:" .. idx) then
				local v1089 = t105.party(data, v, t109, t110)

				if v1089 then
					local Tavern = t19.invoke("Tavern", 8, "send", idx, v1089)

					if t19.ok(Tavern) then
						t105.note = "Sent a party on " .. v145(v.name)

						return
					end

					t105.note = "Tavern: " .. t19.why(Tavern)
				else
					t105.note = "No free fighters fit " .. v145(v.name)
				end

				v36("tavs:" .. idx, 300)
			end
		end

		if v27("tavernReroll") and v38(v1081, 0) < v38(v1061.FreeRerolls, 1) and not v36("tavReroll", 300) then
			local Tavern = t19.invoke("Tavern", 8, "reroll")

			if t19.ok(Tavern) then
				local stats = t2.stats

				stats.rerolls += 1
				t105.note = "Used the free reroll for a new board"

				for k in pairs(t2.tried) do
					if string.sub(k, 1, 5) == "tavs:" then
						t2.tried[k] = nil
					end
				end
			end
		end
	end
end

t105.text = function()
	local data = t22.data
	local v1095 = t105.mod()

	if not data or not v1095 then
		return "Waiting for your game data..."
	end

	local v1096 = v1095.Runs(data, math.floor(v47()))
	local t112 = {}

	for _, v in ipairs(v1096) do
		table.insert(t112, "Slot " .. v.i .. ": " .. (v.left <= 0 and "Done - ready to collect" or "back in " .. v39(v.left)))
	end

	if #t112 == 0 then
		table.insert(t112, "No parties out")
	end

	table.insert(t112, "Now: " .. t105.note)

	return table.concat(t112, "\n")
end

local t113

t113 = {
	note = "Idle",
	meals = function()
		local Ramen = t20.get("Ramen")
		local t114 = {}

		t113.byName = {}

		if Ramen and type(Ramen.Meals) == "table" then
			for _, meal in ipairs(Ramen.Meals) do
				local v1105 = v145(meal.name) .. (meal.text and "  (" .. meal.text .. ")" or "")

				t113.byName[v1105] = meal.id
				table.insert(t114, v1105)
			end
		end

		return t114
	end,
	gemMeal = function(p192)
		local Ramen = t20.get("Ramen")
		local id
		local n17 = 0
		local Meals = Ramen and Ramen.Meals or {}

		for _, Meal in ipairs(Meals) do
			local v1112 = v38(Meal.gems, 0)

			if n17 < v1112 and (v38(t20.call("Ramen", "Food", p192, Meal.id), 0) >= 1 or v38(t20.call("Ramen", "MaxCook", p192, Meal.id), 0) >= 1) then
				id = Meal.id
				n17 = v1112
			end
		end

		return id
	end,
	cookStep = function()
		local data = t22.data
		local cookMeals = t3.cookMeals

		if not data or type(cookMeals) ~= "table" or not t113.byName then
			return
		end

		for k in pairs(cookMeals) do
			local cookStock = t113.byName[k]

			if cookStock and not v36("cookStock:" .. cookStock) then
				local v1117 = v38(t20.call("Ramen", "Food", data, cookStock), 0)
				local v1118 = v38(t3.cookStock, 5) - v1117
				local v1119 = v38(t20.call("Ramen", "MaxCook", data, cookStock), 0)
				local v1120 = math.min(v1118, v1119)

				if v1120 >= 1 then
					local Ramen = t19.invoke("Ramen", 8, "cook", cookStock, v1120)

					if t19.ok(Ramen) then
						local stats = t2.stats

						stats.meals += v1120
						t113.note = "Cooked " .. v1120 .. "x " .. k:gsub("  %(.*$", "")

						return
					end
				end

				v36("cookStock:" .. cookStock, 60)
			end
		end
	end
}

do
	t113.step = function()
		local data = t22.data
		local Ramen = t20.get("Ramen")

		if data then
			if Ramen then
				if v27("autoCook") then
					t113.cookStep()
				end

				if not v27("autoMeal") and not v27("gemMeal") then
					return
				end

				local byName = v27("gemMeal") and t113.gemMeal(data) or t3.meal and t113.byName and t113.byName[t3.meal]

				if not byName then
					t113.note = v27("gemMeal") and "No gem meal ingredients" or "Pick a meal"

					return
				end

				local Ramen2, v1127 = t20.call("Ramen", "Meal", data, math.floor(v47()))

				if Ramen2 and v38(v1127, 0) > 5 then
					t113.note = "Eating " .. v145(Ramen2.name or "a meal") .. " (" .. v39(v1127) .. " left)"

					return
				end

				if v38(t20.call("Ramen", "Food", data, byName), 0) >= 1 then
					if v36("eat", 10) then
						return
					end

					local Ramen3 = t19.invoke("Ramen", 8, "eat", byName, Ramen2 ~= nil)

					t113.note = t19.ok(Ramen3) and "Ate a meal" or "Eat: " .. t19.why(Ramen3)

					return
				end

				local v1129 = v38(t20.call("Ramen", "MaxCook", data, byName), 0)

				if not (v1129 >= 1) or v36("cook", 10) then
					t113.note = "Not enough ingredients for this meal"

					return
				end

				local v1130 = math.min(v1129, 5)
				local Ramen3 = t19.invoke("Ramen", 8, "cook", byName, v1130)

				if t19.ok(Ramen3) then
					local stats = t2.stats

					stats.meals += v1130
				end

				t113.note = t19.ok(Ramen3) and "Cooked meals" or "Cook: " .. t19.why(Ramen3)

				return
			end
		end
	end
end

do
	t16 = {
		note = "Idle",
		FILE = "NEOX HUB/AnimePixelLegends_Donate.txt",
		AMOUNTS = {
			"1,000",
			"10,000",
			"100,000"
		},
		inGuild = function()
			local attribute = LocalPlayer:GetAttribute("Guild")

			return type(attribute) == "string" and attribute ~= ""
		end,
		bossStart = function()
			local Guild = t19.invoke("Guild", 8, "bossstart")

			if not t19.ok(Guild) then
				t22.note = "Guild Boss: " .. t19.why(Guild)

				return false
			end

			local now = os.clock()

			t22.mode = "gboss"
			t22.modeAt = now
			t22.note = "Guild Boss"

			return true
		end,
		claimAll = function()
			local Guild = t20.get("Guild")
			local n18 = 0

			if Guild then
				local ipairs_ = ipairs
				local t115 = {
					{
						"quest",
						Guild.Quests or {}
					},
					{
						"milestone",
						Guild.Milestones or {}
					}
				}
				local v1142

				for _, v in ipairs_(t115) do
					local v1145, v1146, v1147 = ipairs(v[2])
					local v1148 = geniter(v1145, v1146, v1147)
					local exitTo

					while true do
						local v1150 = table.pack(v1148())

						if v1150[1] then
							v1142 = v1150[3]

							if v1142.id then
								exitTo = 1

								break
							end
						else
							break
						end
					end

					if exitTo == 1 then
						local exitTo2

						repeat
							if not v36("g" .. v[1] .. ":" .. tostring(v1142.id)) then
								if t19.ok(t19.invoke("Guild", 8, v[1], v1142.id)) then
									n18 += 1
								else
									v36("g" .. v[1] .. ":" .. tostring(v1142.id), 600)
								end
							end

							exitTo2 = nil

							while true do
								local v1152 = table.pack(v1148())

								if v1152[1] then
									v1142 = v1152[3]

									if v1142.id then
										exitTo2 = 1

										break
									end
								else
									break
								end
							end
						until exitTo2 ~= 1
					end
				end
			end

			if t19.ok(t19.invoke("Guild", 8, "bossclaim")) then
				n18 += 1
			end

			local stats = t2.stats

			stats.claims += n18

			return n18
		end,
		tokens = function()
			local data = t22.data

			return data and v38(t20.call("TokenShop", "Coins", data, "guild"), 0) or 0
		end
	}
end

t16.shopItems = function()
	local TokenShop = t20.get("TokenShop")
	local t118 = {}

	t16.items = {}

	local items = TokenShop and TokenShop.Shops and TokenShop.Shops.guild and TokenShop.Shops.guild.items or {}

	for _, item in ipairs(items) do
		local v1160 = v145(item.name) .. "  (" .. tostring(item.price) .. " Tokens)"

		t16.items[v1160] = item
		table.insert(t118, v1160)
	end

	return t118
end
t16.buy = function()
	local guildItems = t3.guildItems

	if not (type(guildItems) == "table" and t16.items) then
		return 0
	end

	local n19 = 0

	for k in pairs(guildItems) do
		local v1164 = t16.items[k]

		if v1164 and not v36("gbuy:" .. v1164.id) then
			local v1165 = t16.tokens() - v38(v1164.price, 0)

			if v38(t3.gtokenReserve, 0) <= v1165 then
				local TokenShop = t19.invoke("TokenShop", 8, "buy", "guild", v1164.id)

				if t19.ok(TokenShop) then
					n19 += 1
					t16.note = "Bought " .. k:gsub("  %(.*$", "")
				else
					v36("gbuy:" .. v1164.id, 300)
				end
			end
		end
	end

	return n19
end
t16.join = function()
	local Guild = t19.invoke("Guild", 10, "browse")
	local list = t19.ok(Guild) and type(Guild.list) == "table" and Guild.list or {}
	local v1169 = tostring(t3.guildId or ""):gsub("^%s+", ""):gsub("%s+$", "")
	local v1170

	if v1169 == "" then
		for _, v in ipairs(list) do
			if type(v) == "table" and v.id ~= nil and v.full ~= true and (v.mode == nil or v.mode == "open" or v.mode == 1) then
				v1170 = v

				break
			end
		end
	else
		for _, v in ipairs(list) do
			if type(v) == "table" then
				if tostring(v.id) == v1169 then
					v1170 = v

					break
				elseif tostring(v.name):lower() == v1169:lower() then
					v1170 = v

					break
				end
			end
		end

		if not v1170 then
			local Guild2 = t19.invoke("Guild", 10, "browse", v1169)

			if t19.ok(Guild2) and type(Guild2.list) == "table" then
				v1170 = Guild2.list[1]
			end
		end

		if not v1170 then
			for _, v in ipairs(list) do
				if type(v) == "table" and v.id ~= nil and v.full ~= true and (v.mode == nil or v.mode == "open" or v.mode == 1) then
					v1170 = v

					break
				end
			end
		end
	end

	if not v1170 then
		return false, "No open guild found."
	end

	local Guild2 = t19.invoke("Guild", 8, "join", v1170.id)

	if t19.ok(Guild2) then
		t16.note = "Joined " .. tostring(v1170.name)

		return true
	end

	return false, t19.why(Guild2)
end
t16.donatedToday = function()
	local ok, result = pcall(function()
		return type(isfile) == "function" and isfile(t16.FILE) and readfile(t16.FILE) or ""
	end)
	local v1181 = ok and tostring(result) == tostring(math.floor(v47() / 86400))

	return v1181
end
t16.markDonated = function()
	pcall(function()
		if type(isfolder) == "function" and not isfolder("NEOX HUB") then
			makefolder("NEOX HUB")
		end

		writefile(t16.FILE, tostring(math.floor(v47() / 86400)))
	end)
end
t16.donate = function()
	local v1182 = v38
	local v1183 = v1182(tostring(t3.donateAmount or "1,000"):gsub("%D", ""), 1000)

	if t23.gems() < v1183 then
		return false, "Not enough gems above your reserve."
	end

	local Guild = t19.invoke("Guild", 8, "donate", v1183)

	if t19.ok(Guild) then
		local stats = t2.stats

		stats.donated += v1183
		t16.markDonated()
		t16.note = "Donated " .. v44(v1183) .. " gems"

		return true
	end

	return false, t19.why(Guild)
end
t16.step = function()
	if not t16.inGuild() then
		t16.note = "You are not in a guild"

		if v27("autoJoinGuild") and not v36("guildJoin", 120) then
			t16.join()
		end

		return
	end

	if v27("autoGuild") and not v36("guildCheck", 1800) and t19.ok(t19.invoke("Guild", 8, "checkin")) then
		t16.note = "Checked in"

		if v27("autoGuildQuests") and not v36("guildQuests", 120) then
			local v1186 = t16.claimAll()

			if v1186 > 0 then
				local note = "Claimed " .. v1186 .. " guild reward" .. (v1186 == 1 and "" or "s")

				t16.note = note
			end
		end
	elseif v27("autoGuildQuests") and not v36("guildQuests", 120) then
		local v1188 = t16.claimAll()

		if v1188 > 0 then
			t16.note = "Claimed " .. v1188 .. " guild reward" .. (v1188 == 1 and "" or "s")
		end
	end

	if v27("autoGuildChest") and not v36("guildChest", 1800) and t19.ok(t19.invoke("Guild", 8, "claim")) then
		t16.note = "Opened the guild chest"

		if v27("autoDonate") and not t16.donatedToday() and not v36("donate", 600) then
			t16.donate()
		end

		if v27("autoGuildShop") and not v36("guildShop", 60) then
			t16.buy()
		end
	else
		if v27("autoDonate") and not t16.donatedToday() and not v36("donate", 600) then
			t16.donate()
		end

		if v27("autoGuildShop") and not v36("guildShop", 60) then
			t16.buy()
		end
	end
end

do
	t16.text = function()
		local t119 = {
			"Guild: " .. (t16.inGuild() and tostring(LocalPlayer:GetAttribute("Guild")) or "None"),
			"Guild Tokens: " .. v44(t16.tokens()) .. "   Donated Today: " .. (t16.donatedToday() and "Yes" or "No"),
			"Now: " .. t16.note
		}

		return table.concat(t119, "\n")
	end
end

local t120

do
	t120 = {
		track = function()
			local data = t22.data

			if not data then
				return
			end

			local v1195 = v38(data.gems, 0)

			if t2.lastGems and t2.lastGems < v1195 then
				local stats = t2.stats

				stats.gems += v1195 - t2.lastGems
			end

			t2.lastGems = v1195
		end,
		account = function()
			local data = t22.data

			if not data then
				return "Waiting for your game data..."
			end

			local n20 = 0
			local owned = type(data.owned) == "table" and data.owned or {}

			for _ in pairs(owned) do
				n20 += 1
			end

			local scrolls = type(data.scrolls) == "table" and data.scrolls

			scrolls = scrolls or {}

			local v1203 = "Level: " .. v44(data.level) .. "   Team Power: " .. v44(t17.power(data))
			local v1204 = "Gems: " .. v44(data.gems) .. "   Paid Gems: " .. v44(data.paidGems or 0) .. "   Ore: " .. v44(data.ore or 0)
			local v1205 = "Best Wave: " .. v44(data.best) .. "   Fighters Owned: " .. n20 .. "   Mythic Tokens: " .. v44(data.mythicTokens or 0)
			local v1206 = "Crest Tokens: " .. v44(data.crestTokens or 0) .. "   Revive Tokens: " .. v44(data.reviveTokens or 0) .. "   Capsule Tokens: " .. v44(data.capSpins or 0)
			local v1207 = "XP Scrolls: S " .. v44(scrolls.s or 0) .. " / M " .. v44(scrolls.m or 0) .. " / L " .. v44(scrolls.l or 0)
			local v1208 = "Boss Rush: " .. (t49.ready() and "Ready" or "ready in " .. v39(t49.restLeft())) .. "   World Boss: " .. t54.nextText()
			local v1209 = "Guild Tokens: " .. v44(t16.tokens()) .. "   Claimable Index/Achievements: " .. t99.indexReady()
			local tutorial = t99.tutorialDone() and "Done" or "Not finished"
			local t121 = {
				v1203,
				v1204,
				v1205,
				v1206,
				v1207,
				v1208,
				v1209,
				"Tutorial: " .. tutorial
			}

			return table.concat(t121, "\n")
		end,
		session = function()
			local stats = t2.stats
			local t122 = {
				"Time: " .. v39(os.clock() - t2.startClock) .. "   Gems Earned: " .. v44(stats.gems) .. "   Gems/Hour: " .. v44(math.floor(stats.gems / math.max((os.clock() - t2.startClock) / 3600, 0.016666666666666666))),
				"Stages Won: " .. stats.stages .. "   Lost: " .. stats.storyLost .. "   Loss Streak: " .. t22.lossStreak,
				"Raids Won: " .. stats.raids .. "   Lost: " .. stats.raidsLost .. "   Boss Rushes: " .. stats.rushes,
				"Elemental Wins: " .. stats.elems .. "   World Boss: " .. stats.bosses .. "   Guild Boss: " .. stats.gbosses,
				"Summons: " .. stats.summons .. "   Pulls: " .. stats.pulls .. "   New: " .. stats.newUnits .. "   Legendary: " .. stats.legendaries .. "   Mythic: " .. stats.mythics .. "   Secret: " .. stats.secrets,
				"Grades: " .. stats.dupes .. "   Awakened: " .. stats.awakens .. "   Medals: " .. stats.medals .. "   Mythic Crafts: " .. stats.mythicCrafts .. "   Team Swaps: " .. stats.teamSwaps,
				"Gear: Equipped " .. stats.equips .. "  Upgraded " .. stats.upgrades .. "  Broke " .. stats.breaks .. "  Reforged " .. stats.reforges .. "  Crafted " .. stats.crafted .. "  Salvaged " .. stats.salvaged,
				"Pets: Hatched " .. stats.hatched .. "  Fused " .. stats.fused .. "  Sold " .. stats.petsSold .. "  Spins " .. stats.spins .. "   Crest Rolls: " .. stats.crests,
				"Revives: " .. stats.revives .. "   Retries: " .. stats.retries .. "   Tavern: " .. stats.tavern .. "   Meals: " .. stats.meals .. "   Donated: " .. v44(stats.donated),
				"Rewards: " .. stats.claims .. "   Mail: " .. stats.mails .. "   Codes: " .. stats.codes .. "   Copies Used: " .. stats.secretUses,
				"Locked: " .. stats.locked .. "   Tavern Rerolls: " .. stats.rerolls .. "   Stuck Fixes: " .. stats.fixes
			}

			return table.concat(t122, "\n")
		end,
		server = function()
			local n21 = 0

			pcall(function()
				n21 = math.floor(LocalPlayer:GetNetworkPing() * 1000)
			end)

			local v1226 = "Players: " .. #spilled.Players:GetPlayers() .. " / " .. spilled.Players.MaxPlayers
			local v1227 = "Ping: " .. n21 .. " ms"
			local v1228 = "Server Age: " .. v39(workspace.DistributedGameTime)
			local v1229 = string.sub(game.JobId, 1, 18)
			local v1230 = #game.JobId > 18 and "..." or ""
			local t123 = {
				v1226,
				v1227,
				v1228,
				"Job Id: " .. v1229 .. v1230
			}

			return table.concat(t123, "\n")
		end
	}
end

t14 = {
	request = function()
		local request_ = type(request) == "function" and request

		return request_ or type(http_request) == "function" and http_request or type(syn) == "table" and syn.request or nil
	end,
	send = function(p193, p194, p195, p196)
		local v1232 = p196 or {}
		local v1233 = tostring(t3.webhook or "")

		if not v1233:match("^https://") then
			return false, "Paste your Discord webhook link first."
		end

		local v1234 = t14.request()

		if not v1234 then
			return false, "Your executor can't send webhooks."
		end

		local t124 = {
			embeds = { {
				title = p193,
				description = p194,
				color = p195 or 9133302,
				author = {
					name = LocalPlayer.DisplayName .. " (@" .. LocalPlayer.Name .. ")"
				},
				thumbnail = {
					url = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. LocalPlayer.UserId .. "&width=150&height=150&format=png"
				},
				footer = {
					text = "NEOX HUB | Anime Pixel Legends"
				},
				timestamp = DateTime.now():ToIsoDate()
			} }
		}
		local v1236 = tostring(t3.pingId or ""):gsub("%D", "")

		if v1232.ping and v27("hookPing") and #v1236 > 5 then
			t124.content = "<@" .. v1236 .. ">"
		end

		local ok, result = pcall(v1234, {
			Url = v1233,
			Method = "POST",
			Headers = {
				["Content-Type"] = "application/json"
			},
			Body = spilled.HttpService:JSONEncode(t124)
		})

		if ok then
			return true
		end

		return false, tostring(result)
	end,
	progressText = function()
		return t120.account() .. "\n\n" .. t120.session()
	end
}

do
	t14.gearDrop = function(p197)
		if not v27("hookGearDrops") or type(p197) ~= "table" or type(p197.item) ~= "table" then
			return
		end

		local item = p197.item

		if v38(item.r, 0) >= 5 then
			local Equip = t20.get("Equip")
			local Defs = Equip and Equip.Defs and Equip.Defs[item.t]
			local v1242 = t74.gradeOf(item)

			task.spawn(t14.send, "Rare Gear Drop!", "**" .. LocalPlayer.DisplayName .. "** got **" .. v145(Defs and Defs.name or item.t) .. "** (" .. t74.rarityName(item.r) .. ")" .. (v1242 and " tier " .. v1242 or "") .. ".", 16729712, {
				ping = true
			})
		end
	end
end

local t125

t125 = {
	lastReport = os.clock(),
	bootAt = os.clock(),
	wbUp = nil,
	health = function()
		if v27("stuckFix") then
			if not t2.paused and t55.anyOn() then
				local v1244 = os.clock() - t22.beat

				if v1244 > 300 and not v36("stuckRejoin", 600) then
					local stats = t2.stats

					stats.fixes += 1
					v54()
				elseif v1244 > 90 and not v36("stuckResync", 60) then
					local stats = t2.stats

					stats.fixes += 1
					t19.fire("Resync")
					t22.note = "Farm looked stuck - resyncing"
				end
			end
		end

		if v27("rejoinOn") then
			local v1247 = os.clock() - t125.bootAt

			if v38(t3.rejoinHours, 3) * 3600 < v1247 and not v36("timedRejoin", 600) then
				v54()
			end
		end

		if v27("hookWB") then
			local v1248 = t54.up()

			if v1248 and t125.wbUp == false then
				task.spawn(t14.send, "World Boss Is Up!", "The world boss just spawned. " .. t54.nextText() .. ".", 16096779, {
					ping = true
				})
			end

			t125.wbUp = v1248
		end
	end,
	step = function()
		t120.track()
		pcall(t125.health)

		if not t2.paused then
			t61.apply()
			pcall(t17.step)
		end

		if v27("hookReport") then
			local v1249 = os.clock() - t125.lastReport

			if v38(t3.hookEvery, 30) * 60 <= v1249 then
				t125.lastReport = os.clock()
				task.spawn(t14.send, "Progress Report", t14.progressText(), 9133302)
			end
		end

		if v27("hideScreen") then
			t104.apply(true)
		end
	end
}

local t126 = {
	WATCH = {
		hit = true,
		die = true,
		drop = true,
		rvoffer = true,
		state = true,
		wave = true,
		gearready = true,
		rushwin = true,
		storyend = true,
		rushend = true,
		raidend = true,
		erushend = true,
		arenaend = true,
		dgend = true,
		gbossend = true,
		duelend = true
	}
}

do
	t126.battle = function(p198, p199)
		t22.beat = os.clock()

		if not t126.WATCH[p198] then
			return
		end

		if p198 == "hit" then
			if v27("autoTarget") then
				t61.hit(p199)
			end
		elseif p198 == "die" then
			if v27("autoTarget") then
				t61.die(p199)
			end
		elseif p198 == "state" then
			t22.setMode(p199)

			if type(p199) == "table" and type(p199.foes) == "table" then
				t61.setFoes(p199.foes)
			end
		elseif p198 == "wave" then
			if type(p199) == "table" then
				if tonumber(p199.wave) then
					t22.wave = tonumber(p199.wave)
				end

				t61.setFoes(p199.foes)
			end
		elseif p198 == "gearready" then
			t61.gear(p199)
		elseif p198 == "rushwin" then
			t49.onWin(p199)
		elseif p198 == "rvoffer" then
			t61.revive(p199)
		elseif p198 == "drop" then
			t14.gearDrop(p199)
		elseif t22.ENDS[p198] then
			t22.onEnd(t22.ENDS[p198], p199)
		end
	end
end

do
	t22.loadPd = function()
		if t22.pdTried then
			return t22.pd
		end

		t22.pdTried = true

		local Client = spilled.ReplicatedStorage:FindFirstChild("Client")
		local PlayerData = Client and Client:FindFirstChild("PlayerData")

		if not PlayerData or not PlayerData:IsA("ModuleScript") then
			return nil
		end

		local t127

		task.spawn(function()
			local ok, result = pcall(require, PlayerData)

			t127 = {
				ok = ok,
				res = result
			}
		end)

		local now = os.clock()

		while not t127 and os.clock() - now < 6 do
			task.wait(0.05)
		end

		if t127 and t127.ok and type(t127.res) == "table" then
			if type(t127.res.Get) == "function" then
				t22.pd = t127.res

				if type(t22.pd.Changed) == "function" then
					pcall(t22.pd.Changed, function()
						t22.dataAt = os.clock()
					end)
				end
			end
		end

		return t22.pd
	end
end

t22.looksLikeData = function(p200)
	return type(p200) == "table" and type(rawget(p200, "owned")) == "table" and rawget(p200, "gems") ~= nil and rawget(p200, "team") ~= nil
end
t22.pull = function()
	local v1257 = t22.loadPd()

	if v1257 then
		local ok, result = pcall(v1257.IsLoaded)

		if ok and result then
			local ok2, data = pcall(v1257.Get)

			if ok2 and t22.looksLikeData(data) then
				if t22.data ~= data then
					t22.data = data
					t22.dataAt = os.clock()
				end

				t22.fromGc = false

				return true
			end
		end
	end

	if t22.data and not t22.fromGc then
		return true
	end

	if type(getgc) == "function" and not v36("dataScan", 15) then
		local v1262

		for _, v in ipairs(getgc(true)) do
			if t22.looksLikeData(v) and not table.isfrozen(v) then
				v1262 = v

				if rawget(v, "opts") == nil then
					continue
				end
			else
				continue
			end

			break
		end

		if v1262 then
			t22.data = v1262
			t22.dataAt = os.clock()
			t22.fromGc = true

			return true
		end
	end

	return t22.data ~= nil
end
t126.start = function()
	local Battle = t19.remote("Battle")

	if Battle then
		v30(Battle.OnClientEvent, t126.battle)
	end

	task.spawn(function()
		t22.pull()
		task.wait(1)
		t19.fire("Resync")

		while t2.alive do
			pcall(t22.pull)
			task.wait(1)
		end
	end)
end

local t128
local t129

t129 = {
	note = "Idle",
	left = nil,
	rating = nil,
	emptyUntil = 0,
	wins = 0,
	closed = function()
		local Arena = t20.get("Arena")

		return Arena ~= nil and Arena.Closed == true
	end,
	ready = function()
		if t129.closed() then
			t129.note = "The arena is closed in the game right now"

			return false
		end

		if os.clock() < t129.emptyUntil then
			t129.note = "No arena fights left today"

			return false
		end

		return true
	end
}
t129.pvpTeam = function()
	local data = t22.data
	local v1270 = v38(t20.get("Defs") and t20.get("Defs").PvpSlot, 5)

	if not data or type(data.team) ~= "table" or #data.team == 0 then
		return
	end

	local v1271 = type(data.teams) == "table" and data.teams[v1270] or nil

	if v27("arenaSyncTeam") or type(v1271) ~= "table" or #v1271 == 0 then
		t19.fire("TeamSave", v1270, table.clone(data.team))
		data.teams = type(data.teams) == "table" and data.teams or {}
		data.teams[v1270] = table.clone(data.team)
	end
end
t129.pick = function(p201)
	local v1272 = v38(p201.rating, 1000)
	local v1273 = v38(t3.arenaMaxUp, 0)
	local v1274
	local huge = math.huge
	local list = type(p201.list) == "table" and p201.list or {}

	for _, v in ipairs(list) do
		if v.userId ~= nil then
			local v1279 = v38(v.rating, 1000)

			if not (v1273 <= 0) and not (v1279 <= v1272 + v1273) then
				continue
			end

			local v1280 = v1279 - (v27("arenaBots") and v.bot and 1000000 or 0)

			if v1280 < huge then
				v1274 = v
				huge = v1280
			end
		end
	end

	return v1274
end
t129.start = function()
	if not t129.ready() then
		t22.note = "Arena: " .. t129.note

		return false
	end

	t129.pvpTeam()

	local Arena = t19.invoke("Arena", 8, "find")

	if not t19.ok(Arena) then
		task.wait(0.5)
		Arena = t19.invoke("Arena", 8, "refresh")
	end

	if not t19.ok(Arena) then
		t129.note = t19.why(Arena)
		t22.note = "Arena: " .. t129.note

		return false
	end

	t129.left = tonumber(Arena.left)
	t129.rating = tonumber(Arena.rating)

	if t129.left and t129.left <= 0 then
		t129.emptyUntil = os.clock() + 1800
		t129.note = "No arena fights left today"
		t22.note = "Arena: " .. t129.note

		return false
	end

	local v1282 = t129.pick(Arena)

	if not v1282 then
		t129.note = "No opponent inside your rating limit"
		t22.note = "Arena: " .. t129.note

		return false
	end

	local Arena2 = t19.invoke("Arena", 8, "fight", v1282.userId)

	if not t19.ok(Arena2) then
		t129.note = t19.why(Arena2)
		t22.note = "Arena: " .. t129.note

		return false
	end

	local now = os.clock()

	t22.mode = "arena"
	t22.modeAt = now
	t129.note = "Fighting " .. tostring(v1282.name or "an opponent") .. " (" .. v44(v1282.rating or 0) .. ")" .. (v1282.bot and " [Bot]" or "")
	t128.add("Arena: " .. t129.note)
	t22.note = "Arena: " .. t129.note
	t2.stats.arenaFights = (t2.stats.arenaFights or 0) + 1

	return true
end
t129.text = function()
	local t130 = {}

	if t129.closed() then
		table.insert(t130, "Arena: Closed in the game right now")
	else
		table.insert(t130, "Rating: " .. (t129.rating and v44(t129.rating) or "?") .. "   Fights Left Today: " .. (t129.left and tostring(t129.left) or "?"))
	end

	table.insert(t130, "Fights This Session: " .. v38(t2.stats.arenaFights, 0) .. "   Wins: " .. t129.wins)
	table.insert(t130, "Now: " .. t129.note)

	return table.concat(t130, "\n")
end

local t131 = {
	note = "Idle",
	items = nil,
	tokens = function()
		local data = t22.data

		return data and v38(t20.call("TokenShop", "Coins", data, "arena"), 0) or 0
	end
}

do
	t131.list = function()
		local TokenShop = t20.get("TokenShop")
		local t132 = {}

		t131.items = {}

		local items = TokenShop and TokenShop.Shops and TokenShop.Shops.arena and TokenShop.Shops.arena.items or {}

		for _, item in ipairs(items) do
			local v1293 = v145(item.name) .. "  (" .. tostring(item.price) .. " Tokens)"

			t131.items[v1293] = item
			table.insert(t132, v1293)
		end

		return t132
	end
end

t131.buy = function()
	local arenaItems = t3.arenaItems

	if type(arenaItems) ~= "table" then
		return 0
	end

	if not t131.items then
		t131.list()
	end

	local n22 = 0

	for k in pairs(arenaItems) do
		local v1297 = t131.items[k]

		if v1297 and not v36("abuy:" .. tostring(v1297.id)) then
			local v1298 = t131.tokens() - v38(v1297.price, 0)

			if v38(t3.atokReserve, 0) <= v1298 then
				local TokenShop = t19.invoke("TokenShop", 8, "buy", "arena", v1297.id)

				if t19.ok(TokenShop) then
					n22 += 1
					t131.note = "Bought " .. k:gsub("  %(.*$", "")
				else
					v36("abuy:" .. tostring(v1297.id), 300)
				end
			end
		end
	end

	return n22
end

local t133

t133 = {
	note = "Idle",
	spent = 0,
	MODES = {
		"Balanced",
		"Branch 1 First",
		"Branch 2 First",
		"Branch 3 First"
	},
	enabled = function()
		local SkillTree = t20.get("SkillTree")

		return SkillTree ~= nil and SkillTree.Enabled == true
	end,
	branchCount = function(p202, p203, p204, p205)
		local SkillTree = t20.call("SkillTree", "Counts", p203, p204)

		if type(SkillTree) == "table" then
			local v1303 = SkillTree[p205] or SkillTree[tostring(p205)]

			if tonumber(v1303) then
				return tonumber(v1303)
			end
		end

		return v38(t20.call("SkillTree", "Spent", p203, p204, p205), 0)
	end,
	pickBranch = function(p206, p207, p208, p209)
		local skillMode = t3.skillMode or "Balanced"
		local t134 = {}

		for i, v in ipairs(p209) do
			local v1308 = type(v) == "table" and type(v.nodes) == "table" and #v.nodes or v38(p206.PerBranch, 8)
			local v1309 = t133.branchCount(p206, p207, p208, i, p209)

			if v1309 < v1308 then
				table.insert(t134, {
					b = i,
					c = v1309,
					total = v1308
				})
			end
		end

		if #t134 == 0 then
			return nil
		end

		local v1310 = tonumber(skillMode:match("^Branch (%d)"))

		if v1310 then
			for _, v in ipairs(t134) do
				if v.b == v1310 then
					return v
				end
			end
		end

		table.sort(t134, function(p210, p211)
			if p210.c == p211.c then
				return p210.b < p211.b
			end

			return p210.c < p211.c
		end)

		return t134[1]
	end
}

do
	t133.step = function()
		if not t133.enabled() then
			t133.note = "The skill tree isn't open in the game yet"

			return 0
		end

		local data = t22.data
		local SkillTree = t20.get("SkillTree")

		if not data or not SkillTree then
			return 0
		end

		local t135 = {}

		if v27("skillAll") and type(data.owned) == "table" then
			local v1316, v1317, v1318 = pairs(data.owned)

			for k in v1316, v1317, v1318 do
				table.insert(t135, k)
			end
		else
			local v1320, v1321, v1322 = ipairs(type(data.team) == "table" and data.team or {})
			local v1323 = geniter(v1320, v1321, v1322)
			local v1324 = table.pack(v1323())

			if v1324[1] then
				local v1325 = v1324[3]

				while true do
					table.insert(t135, v1325)

					local v1326 = table.pack(v1323())

					if v1326[1] then
						v1325 = v1326[3]
					else
						break
					end
				end
			end
		end

		local n23 = 0
		local v1328, v1329, v1330 = ipairs(t135)

		for _, v in v1328, v1329, v1330 do
			local SkillTree2 = t20.call("SkillTree", "Unlocked", data, v)
			local v1334 = v38(t20.call("SkillTree", "Free", data, v), 0)
			local SkillTree3 = t20.call("SkillTree", "TreeOf", v)

			if SkillTree2 and v1334 >= 1 and type(SkillTree3) == "table" and not v36("skill:" .. tostring(v)) then
				local v1336 = t133.pickBranch(SkillTree, data, v, SkillTree3)

				if v1336 then
					local Skill = t19.invoke("Skill", 8, "spend", v, v1336.b, {
						b = v1336.b,
						i = math.min(v1336.c + 1, v1336.total)
					})

					if t19.ok(Skill) then
						n23 += 1
						t133.spent += 1
						t133.note = "Spent a point on " .. t62.nameOf(v)
					else
						v36("skill:" .. tostring(v), 60)
						t133.note = t19.why(Skill)
					end

					task.wait(0.4)
				end
			end
		end

		return n23
	end
end

local t136

t136 = {
	note = "Idle",
	runs = 0,
	chapters = function()
		local v1339 = t15.mod()
		local v1340 = v38(v1339 and v1339.PerChapter, 5)
		local t137 = {}

		for i = 1, math.max(1, math.ceil(t15.count() / v1340)) do
			table.insert(t137, "Chapter " .. i)
		end

		return t137
	end,
	start = function()
		local v1343 = t15.mod()
		local v1344 = v38(v1343 and v1343.PerChapter, 5)
		local v1345 = tonumber(tostring(t3.speedChapter or ""):match("(%d+)")) or 1
		local n24 = 1

		for i, v in ipairs(t15.diffs()) do
			if v == t3.speedDiff then
				n24 = i
			end
		end

		local Story = t19.invoke("Story", 8, "run", (v1345 - 1) * v1344 + 1, n24)

		if not t19.ok(Story) then
			t136.note = t19.why(Story)
			t22.note = "Speed Run: " .. t136.note

			return false
		end

		local now = os.clock()

		t22.mode = "story"
		t22.modeAt = now
		t136.runs += 1
		t136.note = "Speed run: Chapter " .. v1345 .. " (" .. tostring(t15.diffs()[n24] or n24) .. ")"
		t22.note = t136.note

		return true
	end
}
table.insert(t55.JOBS, {
	key = "arena",
	flag = "autoArena",
	prio = "prioArena",
	ready = t129.ready,
	start = t129.start
})
table.insert(t55.JOBS, {
	key = "speed",
	flag = "autoSpeed",
	prio = "prioSpeed",
	ready = function()
		return true
	end,
	start = t136.start
})

local t138

t138 = {
	note = "Idle",
	bids = 0,
	spent = 0,
	CATS = {
		Gear = "gear",
		Pets = "pet",
		["Eggs & Bags"] = "item"
	},
	info = function(p212)
		local Auction = t20.call("Auction", "Kind", p212) or type(p212) == "table" and p212.k or "gear"

		if Auction ~= "pet" then
			if Auction == "stack" or Auction == "item" then
				return "stack", nil
			end

			return "gear", p212 and p212.r and t74.rarityName(p212.r) or nil
		end

		local Pets = t20.get("Pets")
		local v1354 = Pets and type(Pets.Def) == "function" and (Pets.Def(p212.t) or Pets.Def(p212.key) or Pets.Def(p212.id)) or nil
		local rarity = v1354 and v1354.rarity or nil
		local Rarities = rarity and Pets.Rarities and Pets.Rarities[rarity]

		return Auction, Rarities and Rarities.name or nil
	end,
	stackNames = function()
		local Pets = t20.get("Pets")
		local t139 = {}
		local Stack = Pets and type(Pets.Stack) == "table" and Pets.Stack or {}

		for _, v in pairs(Stack) do
			if type(v) == "table" and v.name then
				table.insert(t139, v145(v.name))
			end
		end

		table.sort(t139)

		local v1362 = #t139 > 0 and t139

		return v1362 or {
			"Pet Egg",
			"Beast Egg",
			"Loot Bag"
		}
	end,
	text = function()
		return "Bids Placed: " .. t138.bids .. "   Gems Bid: " .. v44(t138.spent) .. "\nNow: " .. t138.note
	end
}
t138.wanted = function(p213, p214, p215)
	if p213 == "gear" then
		local v1363 = next(t3.aucGearRar or {}) ~= nil

		if v1363 then
			v1363 = (t3.aucGearRar or {})[p214 or ""] == true
		end

		return v1363
	end

	if p213 == "pet" then
		local v1364 = next(t3.aucPetRar or {}) ~= nil

		if v1364 then
			v1364 = (t3.aucPetRar or {})[p214 or ""] == true
		end

		return v1364
	end

	local aucStacks = t3.aucStacks or {}

	if next(aucStacks) == nil then
		return false
	end

	local v1366 = tostring(t20.call("Auction", "Name", p215) or ""):lower()

	for k in pairs(aucStacks) do
		if v1366:find(k:lower(), 1, true) then
			return true
		end
	end

	return false
end

do
	t138.step = function()
		if t2.paused then
			return 0
		end

		local v1368 = v38(t3.aucMax, 0)

		if v1368 <= 0 then
			t138.note = "Set the most gems per bid first"

			return 0
		end

		local n25 = 0

		for _, v in ipairs({
			"gear",
			"pet",
			"item"
		}) do
			if not t2.alive then
				break
			end

			local Auction = t19.invoke("Auction", 10, "browse", {
				cat = v,
				sort = "low",
				page = 1,
				q = "",
				buy = false
			}, nil)

			if t19.ok(Auction) then
				local ipairs_ = ipairs
				local list = type(Auction.list) == "table" and Auction.list or {}

				for _, v2 in ipairs_(list) do
					local id = v2.id

					if id and v2.u ~= LocalPlayer.UserId and not v2.mine and not v2.have and not v36("bid:" .. tostring(id)) then
						local v1378, v1379 = t138.info(v2.g)

						if t138.wanted(v1378, v1379, v2.g) then
							local v1380 = tonumber(t20.call("Auction", "BidAt", v2, 1))

							if v1380 and v1380 <= v1368 and v1380 <= t23.gems() then
								local Auction2 = t19.invoke("Auction", 8, "bid", id, v1380)

								v36("bid:" .. tostring(id), 900)

								if t19.ok(Auction2) then
									n25 += 1
									t138.bids += 1
									t138.spent += v1380
									t138.note = "Bid " .. v44(v1380) .. " gems on " .. tostring(t20.call("Auction", "Name", v2.g) or v1378)
									t128.add(t138.note)
								end

								task.wait(1.1)
							end
						end
					end
				end
			end

			task.wait(0.5)
		end

		if n25 == 0 and t138.note == "Idle" then
			t138.note = "Nothing matching your picks right now"
		end

		return n25
	end
end

local t140

t140 = {
	slots = function()
		local Defs = t20.get("Defs")
		local t141 = {}
		local n26 = 1
		local v1386 = v38
		local TeamSlots = Defs and Defs.TeamSlots

		for i = n26, v1386(TeamSlots, 5) do
			table.insert(t141, "Slot " .. i)
		end

		return t141
	end,
	save = function(p216)
		local data = t22.data

		if not data or type(data.team) ~= "table" or not (#data.team > 0) then
			return false, "No team to save yet"
		end

		t19.fire("TeamSave", p216, table.clone(data.team))
		data.teams = type(data.teams) == "table" and data.teams or {}
		data.teams[p216] = table.clone(data.team)

		return true
	end,
	load = function(p217)
		local data = t22.data
		local v1391 = data and type(data.teams) == "table" and data.teams[p217]

		if type(v1391) ~= "table" or #v1391 == 0 then
			return false, "That slot is empty"
		end

		t19.fire("SetTeam", table.clone(v1391))
		data.team = table.clone(v1391)

		return true
	end,
	text = function()
		local data = t22.data
		local t142 = {}

		for i = 1, #t140.slots() do
			local v1395 = data and type(data.teams) == "table" and data.teams[i]
			local t143 = {}
			local ipairs_ = ipairs
			local v1398 = type(v1395) == "table" and v1395 or {}

			for _, v in ipairs_(v1398) do
				table.insert(t143, t62.nameOf(v))
			end

			table.insert(t142, "Slot " .. i .. ": " .. (#t143 > 0 and table.concat(t143, ", ") or "Empty"))
		end

		return table.concat(t142, "\n")
	end
}

local t144

t144 = {
	duels = 0,
	trades = 0,
	onBattle = function(p218, p219)
		if p218 ~= "duelask" or type(p219) ~= "table" then
			return
		end

		if v27("blockDuels") and p219.fromId then
			task.delay(0.3, function()
				t19.invoke("Social", 6, "answer", p219.fromId, false)
			end)
			t144.duels += 1
		end
	end,
	onTrade = function(p220, p221)
		if type(p220) ~= "string" then
			return
		end

		local v1402 = type(p221) == "table" and p221 or {}
		local v1403 = tostring(v1402.name or v1402.fromName or v1402.from or "someone")

		if p220 == "request" then
			t144.trades += 1

			if v27("hookTrade") then
				task.spawn(t14.send, "Trade Request", "**" .. LocalPlayer.DisplayName .. "** got a trade request from **" .. v1403 .. "**.", 3900150)
			end
		elseif p220 == "done" and v27("hookTrade") then
			task.spawn(t14.send, "Trade Finished", "**" .. LocalPlayer.DisplayName .. "** finished a trade.", 2278750)
		end
	end
}
t144.start = function()
	local Battle = t19.remote("Battle")

	if Battle then
		v30(Battle.OnClientEvent, function(p222, p223)
			t144.onBattle(p222, p223)

			if p222 == "arenaend" and type(p223) == "table" and (p223.win == true or p223.result == "win") then
				t129.wins += 1
			end
		end)
	end

	local TradeEv = t19.remote("TradeEv")

	if TradeEv then
		v30(TradeEv.OnClientEvent, t144.onTrade)
	end
end

local t145

do
	t145 = {
		queue = function()
			local v1407 = tostring(t3.loaderLink or "")

			if not v27("reexec") or not v1407:match("^https?://") then
				return false
			end

			local queue_on_teleport_ = type(queue_on_teleport) == "function" and queue_on_teleport or type(syn) == "table" and syn.queue_on_teleport or type(fluxus) == "table" and fluxus.queue_on_teleport or nil

			if not queue_on_teleport_ then
				return false
			end

			pcall(queue_on_teleport_, "loadstring(game:HttpGet(" .. string.format("%q", v1407) .. "))()")

			return true
		end,
		start = function()
			pcall(function()
				v30(LocalPlayer.OnTeleport, function(p224)
					if p224 == Enum.TeleportState.Started or p224 == Enum.TeleportState.InProgress then
						t145.queue()
					end
				end)
			end)
		end
	}
end

local t146

t146 = {
	note = "Idle",
	bought = 0,
	spent = 0,
	seen = {},
	watched = 0,
	step = function()
		if t2.paused then
			return 0
		end

		local v1410 = v38(t3.aucBuyMax, 0)
		local n27 = 0

		for _, v in ipairs({
			"gear",
			"pet",
			"item"
		}) do
			if not t2.alive then
				break
			end

			local Auction = t19.invoke("Auction", 10, "browse", {
				cat = v,
				sort = "low",
				page = 1,
				q = "",
				buy = true
			}, nil)

			if t19.ok(Auction) then
				local ipairs_ = ipairs
				local list = type(Auction.list) == "table" and Auction.list or {}

				for _, v2 in ipairs_(list) do
					local v1419 = tonumber(v2.bo)

					if v2.id and v1419 and v1419 > 0 and not (v2.u == LocalPlayer.UserId or v2.mine) then
						local v1420, v1421 = t138.info(v2.g)

						if t138.wanted(v1420, v1421, v2.g) then
							local v1422 = tostring(t20.call("Auction", "Name", v2.g) or v1420)

							if v27("aucWatch") and not t146.seen[v2.id] and (v1410 <= 0 or v1419 <= v1410 * 2) then
								t146.seen[v2.id] = true
								t146.watched += 1

								local v1423 = v35
								local s4 = "Auction Watch"
								local v1425 = v1421 and " [" .. v1421 .. "]"

								v1423(s4, v1422 .. (v1425 or "") .. " - Buy Now " .. v44(v1419) .. " gems", "Info")

								if v27("hookAuction") then
									task.spawn(t14.send, "Auction Watch", "**" .. v1422 .. "**" .. (v1421 and " (" .. v1421 .. ")" or "") .. " is listed with Buy Now for **" .. v44(v1419) .. " gems**.", 16096779)
								end
							end

							if v27("autoSnipe") and v1410 > 0 and v1419 <= v1410 and v1419 <= t23.gems() and not v36("snipe:" .. tostring(v2.id), 600) then
								local Auction2 = t19.invoke("Auction", 8, "buynow", v2.id, v1419)

								if t19.ok(Auction2) then
									n27 += 1
									t146.bought += 1
									t146.spent += v1419
									t146.note = "Bought " .. v1422 .. " for " .. v44(v1419) .. " gems"
									t128.add(t146.note)

									if v27("hookAuction") then
										task.spawn(t14.send, "Auction Sniped", "**" .. LocalPlayer.DisplayName .. "** bought **" .. v1422 .. "** for **" .. v44(v1419) .. " gems**.", 2278750)
									end
								else
									t146.note = t19.why(Auction2)
								end

								task.wait(1.1)
							end
						end
					end
				end
			end

			task.wait(0.5)
		end

		return n27
	end,
	text = function()
		return "Bought: " .. t146.bought .. "   Gems Spent: " .. v44(t146.spent) .. "   Listings Spotted: " .. t146.watched .. "\nNow: " .. t146.note
	end
}
t128 = {
	lines = {},
	add = function(p225)
		table.insert(t128.lines, 1, os.date("%H:%M") .. "  " .. tostring(p225))

		while #t128.lines > 14 do
			table.remove(t128.lines)
		end
	end,
	text = function()
		return #t128.lines > 0 and table.concat(t128.lines, "\n") or "Nothing yet"
	end
}

local t147 = {
	kills = 0,
	deaths = 0,
	drops = 0,
	waves = 0,
	fights = 0,
	wins = 0,
	losses = 0,
	lastWave = 0,
	NAMES = {
		storyend = "Story",
		rushend = "Boss Rush",
		raidend = "Raid",
		erushend = "Elemental Rush",
		arenaend = "Arena",
		gbossend = "Guild Boss",
		duelend = "Duel",
		secretend = "Secret Boss",
		dgend = "Dungeon"
	}
}

t147.onBattle = function(p226, p227)
	if p226 == "die" and type(p227) == "table" then
		if t61.foes[p227.id] == nil then
			t147.deaths += 1
		else
			t147.kills += 1
		end
	elseif p226 == "wave" and type(p227) == "table" and tonumber(p227.wave) then
		if tonumber(p227.wave) ~= t147.lastWave then
			t147.lastWave = tonumber(p227.wave)
			t147.waves += 1
		end
	elseif p226 == "drop" then
		t147.drops += 1
	elseif t147.NAMES[p226] then
		t147.fights += 1

		local v1428 = type(p227) == "table" and (p227.win == true or p227.result == "win")

		if v1428 then
			t147.wins += 1
		else
			t147.losses += 1
		end

		local add = t128.add
		local v1430 = t147.NAMES[p226]

		add(v1430 .. (v1428 and " won" or " lost"))
	end
end
t147.text = function()
	local v1431 = math.max((os.clock() - t2.startClock) / 60, 0.016666666666666666)
	local v1433 = "Mode: " .. (t22.NAMES[t22.kind()] or t22.kind()) .. (t22.wave > 0 and "  -  Wave " .. t22.wave or "")
	local v1434 = "Kills: " .. v44(t147.kills) .. "  (" .. v44(math.floor(t147.kills / v1431)) .. "/min)   Fighter Deaths: " .. v44(t147.deaths)
	local v1435 = "Waves Cleared: " .. v44(t147.waves) .. "   Drops: " .. v44(t147.drops)
	local fights = t147.fights
	local wins = t147.wins
	local losses = t147.losses
	local v1439 = t147.fights > 0 and "  (" .. math.floor(t147.wins / t147.fights * 100) .. "% win rate)" or ""
	local t148 = {
		v1433,
		v1434,
		v1435,
		"Fights: " .. fights .. "   Won: " .. wins .. "   Lost: " .. losses .. v1439
	}

	return table.concat(t148, "\n")
end
t147.start = function()
	local Battle = t19.remote("Battle")

	if Battle then
		v30(Battle.OnClientEvent, function(p228, p229)
			pcall(t147.onBattle, p228, p229)
		end)
	end
end

local v1441, v1442, v1443, v1444, v1445, v1446, v1447, v1448, v1449, v1450
local v1451, v1452, v1453, v1454, v1455, v1456, v1457

do
	local function v1458(p230)
		local t149 = {}

		if type(p230) == "table" then
			for k, v in pairs(p230) do
				if type(k) == "number" then
					t149[tostring(v)] = true
				elseif v then
					t149[tostring(k)] = true
				end
			end
		elseif type(p230) == "string" and p230 ~= "" then
			t149[p230] = true
		end

		return t149
	end
	local function v1462()
		if not t2.alive then
			return
		end

		t2.alive = false
		table.clear(t5)
		pcall(t104.apply, false)
		pcall(t7.apply, false)

		if t2.fpsSet then
			v67(0)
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
		v11.NEOX_APL_Unload = nil
	end

	v1441 = v16:CreateWindow({
		Title = "NEOX HUB",
		Subtitle = "Anime Pixel Legends",
		Keybind = "RightControl",
		Size = UDim2.fromOffset(720, 480),
		ResetOnUnload = true,
		ErrorNotifications = false,
		Loading = {
			Title = "NEOX HUB",
			Text = "Loading Anime Pixel Legends"
		},
		ConfigurationSaving = {
			Enabled = true,
			FolderName = "NEOX HUB",
			FileName = "AnimePixelLegends",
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
			}
		}
	})

	local v1465, v1466, v1467, v1468, v1469, v1470

	do
		do
			v11.NEOX_APL_Unload = function()
				v1462()
				pcall(function()
					v16:Destroy()
				end)
			end
		end

		do
			pcall(function()
				v16:OnUnload(v1462)
			end)
		end

		pcall(function()
			v1441:HeaderButton({
				Icon = "discord",
				Tooltip = "Copy Discord invite",
				Callback = function()
					v16:Copy("https://discord.gg/uC5e2NWFQX")
				end
			})
		end)

		do
			v1442 = function(p231, p232)
				task.spawn(function()
					local ok, result = pcall(p232)

					if not ok then
						v35("NEOX HUB", p231 .. " failed to load: " .. tostring(result), "Error")
					end
				end)
			end
		end

		do
			v1443 = function(p233, p234)
				task.spawn(function()
					local ok, result = pcall(p234)

					if not ok then
						v35("NEOX HUB", p233 .. " section failed: " .. tostring(result), "Error")
					end
				end)
			end
		end

		do
			v1444 = function(p235)
				if type(p235) == "table" then
					return p235[1]
				end

				return p235
			end
		end

		do
			v1445 = function(p236, p237, p238, p239)
				local v1475 = v35
				local v1476 = p236
				local v1477 = p237 and (p239 or "Done.")

				if not v1477 then
					v1477 = tostring(p238 or "Something went wrong.")
				end

				v1475(v1476, v1477, p237 and "Success" or "Warning")
			end
		end

		v1446 = function()
			for _, v in ipairs(t10) do
				if type(v) == "table" and v.Value == true and type(v.Set) == "function" then
					pcall(v.Set, v, false)
				end
			end

			t22.note = "Idle"
		end

		do
			local function v1480(p240)
				local function v1481(p241)
					t3[p240] = p241

					if p240 == "autoRaid" and p241 then
						t18.runs = 0
					end

					t55.loop()
				end

				return v1481
			end

			v1447 = function()
				v34("Units")

				if v27("autoDupe") or v27("autoAwaken") or v27("autoScroll") or v27("autoMedal") or v27("autoMythic") or v27("autoBond") or v27("useSecret") or v27("autoBondTeam") then
					task.defer(v32, "Units", math.max(1, v38(t3.unitDelay, 3)), t70.step)
				end
			end
			v1448 = function()
				v34("Gear")

				if v27("autoEquipGear") or v27("autoUpgradeGear") or v27("autoBreak") or v27("autoReforge") or v27("autoCraft") or v27("autoSalvage") or v27("autoCrest") or v27("autoEggs") or v27("autoBeast") or v27("autoPetEquip") or v27("autoPetFuse") or v27("autoPetSell") or v27("autoPetExtras") or v27("autoCapsule") or v27("lockGear") or v27("lockPets") or v27("lockShiny") or v27("bagGuardGear") or v27("bagGuardPets") then
					task.defer(v32, "Gear", math.max(1, v38(t3.unitDelay, 3)), t74.step)
				end
			end
			v1449 = function()
				if v27("autoDaily") or v27("autoOffline") or v27("autoQuests") or v27("autoIndex") or v27("autoGroup") or v27("autoMail") or v27("autoBags") or v27("autoCodes") or v27("autoTutorial") then
					v32("Rewards", 5, t99.step)
				else
					v34("Rewards")
				end
			end
			v1465 = function()
				if v27("autoJoinGuild") or v27("autoGuild") or v27("autoGuildQuests") then
					v32("Guild", 5, t16.step)

					return
				elseif v27("autoGuildChest") or v27("autoDonate") or v27("autoGuildShop") then
					v32("Guild", 5, t16.step)
				else
					v34("Guild")
				end
			end
			v1466 = function()
				if v27("autoTavern") then
					v32("Tavern", 10, t105.step)
				else
					v34("Tavern")
				end
			end
			v1467 = function()
				if v27("autoMeal") then
					v32("Kitchen", 10, t113.step)

					return
				elseif v27("gemMeal") or v27("autoCook") then
					v32("Kitchen", 10, t113.step)
				else
					v34("Kitchen")
				end
			end
			v1468 = function(p242, p243)
				local function v1482(p244)
					t3[p242] = p244
					p243()
				end

				return v1482
			end
			v1450 = function(p245, p246, p247, p248, p249)
				local _

				return p245:Dropdown({
					Title = p246,
					Values = p247,
					Multi = true,
					AllowNone = true,
					Flag = p248,
					Callback = function(p250)
						t3[p249] = v1458(p250)
					end
				})
			end
			v1469 = function(p251, p252, p253, p254, p255, p256)
				return p251:Dropdown({
					Title = p252,
					Values = p253,
					AllowNone = true,
					Flag = p254,
					Callback = function(p257)
						t3[p255] = v1444(p257)

						if p256 then
							pcall(p256)
						end
					end
				})
			end
			v1470 = function(p258, p259, p260, p261, p262)
				local v1485 = p258
				local Input = p258.Input
				local t150 = {
					Title = p259,
					Placeholder = p262 or "0",
					Numeric = true,
					Flag = p260,
					Callback = function(p263)
						t3[p261] = math.max(0, math.floor(v38(p263, 0)))
					end
				}

				return Input(v1485, t150)
			end
			v1451 = function(p264)
				p264:Section("Farm Status")
				v1443("Farm Status", function()
					v68(v112(p264, "Status", "Checking..."), t22.statusText, 0.5)
				end)
				p264:Section("Story")
				v1443("Story", function()
					t12.autoStory = v101(p264, "Auto Story", "AutoStory", v1480("autoStory"))
					v1469(p264, "Story Mode (Empty = Push Next Stage)", t15.MODES, "StoryMode", "storyMode")
					v1469(p264, "Stage To Farm", t15.stages(), "StoryStage", "storyStage")
					v1469(p264, "Difficulty (Empty = Furthest Unlocked)", t15.diffs(), "StoryDiff", "storyDiff")
					v101(p264, "Replay My Best Stage When I'm Too Weak For The Next", "StoryGate", v98("storyGate"))
					v105(p264, "Too Weak = Below This % Of Recommended Power", "StoryGatePct", 50, 150, 100, 5, v98("storyGatePct"))
					v109(p264, "Play My Next Stage Now", function()
						v1445("Story", t15.start(), t22.note, "Started " .. t22.note)
					end)
					v68(v112(p264, "Story Target", "Checking..."), function()
						local v1488, v1489 = t15.target()

						return "Next: " .. t15.yield(v1488, v1489)
					end, 3)
				end)
				p264:Section("Speed Runs")
				v1443("Speed Runs", function()
					v68(v112(p264, "Speed Run", "Checking..."), function()
						return "Runs This Session: " .. t136.runs .. "\nNow: " .. t136.note
					end, 2)
					t12.autoSpeed = v101(p264, "Auto Speed Run", "AutoSpeed", v1480("autoSpeed"))
					v1469(p264, "Speed Run Chapter", t136.chapters(), "SpeedChapter", "speedChapter")
					v1469(p264, "Speed Run Difficulty", t15.diffs(), "SpeedDiff", "speedDiff")
				end)
				p264:Section("Infinite Waves")
				v1443("Infinite Waves", function()
					v101(p264, "Restart Infinite Waves At A Set Wave", "WaveReset", function(p265)
						t3.waveReset = p265
						t2.tried.setWave = nil

						if p265 then
							t61.apply()
						else
							t19.fire("Setting", "opt", {
								"waveReset",
								0
							})
						end
					end)
					p264:Input({
						Title = "Restart At Wave",
						Placeholder = "50",
						Numeric = true,
						Flag = "WaveAt",
						Callback = function(p266)
							local waveAt = math.floor(v38(p266, 0))

							if waveAt >= 1 then
								t3.waveAt = waveAt
								t2.tried.setWave = nil
							end
						end
					})
					v109(p264, "Leave This Fight And Go Back To Infinite Waves", function()
						local v1491 = t22.LEAVE[t22.kind()]

						if not v1491 then
							v1445("Infinite", false, "You are already in infinite waves.")

							return
						end

						local v1492 = t19.invoke(v1491, 8, "leave")

						v1445("Infinite", t19.ok(v1492), t19.why(v1492), "Back to infinite waves.")
					end)
				end)
			end
			v1452 = function(p267)
				p267:Section("Raid")
				v1443("Raid", function()
					t12.autoRaid = v101(p267, "Auto Raid", "AutoRaid", v1480("autoRaid"))
					v1469(p267, "Raid Boss", t18.names(), "RaidBoss", "raidBoss")
					v1450(p267, "Rotate Between These Bosses (Overrides Raid Boss)", t18.names(), "RaidBosses", "raidBosses")
					v1469(p267, "Raid Difficulty Mode (Empty = Use Raid Difficulty Below)", t18.DIFF_MODES, "RaidDiffMode", "raidDiffMode")
					v1469(p267, "Raid Difficulty", t18.diffs(), "RaidDiff", "raidDiff")
					v101(p267, "Medal Hunt (Farm The Raid That Drops Medals I Need)", "RaidMedal", v98("raidMedal"))
					v105(p267, "Stop After This Many Raids (0 = Never)", "RaidLimit", 0, 500, 0, 5, v98("raidLimit"))
					v105(p267, "Runs Per Boss When Rotating", "RaidPerBoss", 1, 20, 1, 1, v98("raidPerBoss"))
				end)
				p267:Section("Boss Rush")
				v1443("Boss Rush", function()
					t12.autoRush = v101(p267, "Auto Boss Rush", "AutoRush", v1480("autoRush"))
					v101(p267, "Keep Fighting The Next Beast After Each Win", "RushContinue", v98("rushContinue"))
					v105(p267, "Cash Out My Rewards After Beast Number (0 = Go All The Way)", "RushBankAt", 0, 10, 0, 1, v98("rushBankAt"))
					v101(p267, "Stop And Keep My Rewards When The Next Beast Is Too Strong", "RushGate", v98("rushGate"))
				end)
				p267:Section("Elemental Rush")
				v1443("Elemental Rush", function()
					t12.autoElem = v101(p267, "Auto Elemental Rush", "AutoElem", v1480("autoElem"))
					v1450(p267, "Elemental Bosses (Empty = All)", t50.names(), "ElemBosses", "elemBosses")
					v101(p267, "Use Elemental Keys After Daily Wins Run Out", "ElemKeys", v98("elemKeys"))
					v105(p267, "Always Keep This Many Elemental Keys", "EkeyReserve", 0, 50, 0, 1, v98("ekeyReserve"))
					v101(p267, "Auto Build A Team With The Right Elements", "ElemTeam", v98("elemTeam"))
					v105(p267, "Team Slot To Save The Element Team In", "ElemSlot", 2, 5, 2, 1, v98("elemSlot"))
				end)
				p267:Section("Guild Boss")
				v1443("Guild Boss", function()
					t12.autoGuildBoss = v101(p267, "Auto Fight The Guild Boss", "AutoGuildBoss", v1480("autoGuildBoss"))
				end)
				p267:Section("World Boss")

				local function v1493()
					v68(v112(p267, "World Boss", "Checking..."), function()
						return "World Boss: " .. t54.nextText()
					end, 1)
					t12.autoWB = v101(p267, "Auto Fight The World Boss", "AutoWB", v1480("autoWB"))
					v101(p267, "Fight Again While It's Up (Fight Back On Loss)", "WbRetry", v98("wbRetry"))
					v105(p267, "Max Fights Per World Boss", "WbTries", 1, 10, 3, 1, v98("wbTries"))
					v101(p267, "Auto Open World And Guild Loot Bags", "AutoBags", v1468("autoBags", v1449))
					v109(p267, "Fight The World Boss Now", function()
						v1445("World Boss", t54.start(), t22.note, "Fighting the world boss!")
					end)
				end

				v1443("World Boss", v1493)
				p267:Section("Arena")
				v1443("Arena", function()
					v68(v112(p267, "Arena", "Checking..."), t129.text, 2)
					t12.autoArena = v101(p267, "Auto Arena", "AutoArena", v1480("autoArena"))
					v101(p267, "Fight Bots First", "ArenaBots", v98("arenaBots"))
					v105(p267, "Max Opponent Rating Above Mine (0 = Any)", "ArenaMaxUp", 0, 500, 0, 25, v98("arenaMaxUp"))
					v101(p267, "Copy My Main Team To The Arena Team", "ArenaSyncTeam", v98("arenaSyncTeam"))
					v109(p267, "Fight An Arena Match Now", function()
						v1445("Arena", t129.start(), t129.note, t129.note .. ".")
					end)
				end)
				p267:Section("Arena Shop")
				v1443("Arena Shop", function()
					v68(v112(p267, "Arena Tokens", "Checking..."), function()
						return "Arena Tokens: " .. v44(t131.tokens()) .. "\nNow: " .. t131.note
					end, 2)
					v1450(p267, "Arena Shop Items To Buy", t131.list(), "ArenaItems", "arenaItems")
					v105(p267, "Always Keep This Many Arena Tokens", "AtokReserve", 0, 5000, 0, 10, v98("atokReserve"))
					v103(p267, "Auto Buy From The Arena Shop", "AutoArenaShop", 30, t131.buy, v98("autoArenaShop"))
					v109(p267, "Buy Picked Arena Items Now", function()
						local v1494 = t131.buy()

						v1445("Arena Shop", v1494 > 0, "Nothing bought (not enough tokens or nothing picked).", "Bought " .. v1494 .. " item" .. (v1494 == 1 and "" or "s") .. ".")
					end)
				end)
				p267:Section("Secret Boss")
				v1443("Secret Boss", function()
					v101(p267, "Auto Fight Secret Bosses", "AutoSecret", function(p268)
						t3.autoSecret = p268
						t2.tried.setSecret = nil

						if p268 then
							t61.apply()
						else
							t19.fire("Setting", "opt", {
								"sbAuto",
								false
							})
						end
					end)
					v101(p267, "Only Fight Them When My Team Is Strong Enough", "SecretGate", function(p269)
						t3.secretGate = p269
						t2.tried.setSecret = nil
					end)
					v109(p267, "Ignore Secret Bosses (Stop Them Showing Up)", function()
						t3.autoSecret = false
						t19.fire("Setting", "opt", {
							"sbAuto",
							false
						})
						t19.fire("Setting", "opt", {
							"sbIgnore",
							true
						})
						v35("Secret Boss", "Secret bosses won't show up anymore.", "Success")
					end)
				end)
			end
		end

		do
			v1453 = function(p270)
				p270:Section("Battle")
				v1443("Battle", function()
					v101(p270, "Auto Use Specials And Ultimates In Battle", "AutoUlt", function(p271)
						t3.autoUlt = p271
						t2.tried.setAuto = nil

						if p271 then
							t61.apply()
						end
					end)
					v101(p270, "Set Battle Speed", "SetSpeed", function(p272)
						t3.setSpeed = p272
						t2.tried.setSpeed = nil

						if p272 then
							t61.apply()
						end
					end)
					v1469(p270, "Battle Speed (Empty = Fastest My Account Allows)", {
						"1x",
						"2x",
						"3x"
					}, "SpeedPick", "speedPick", function()
						t2.tried.setSpeed = nil
					end)
					v101(p270, "Auto Use Gear Abilities", "AutoGear", v98("autoGear"))
					v101(p270, "Auto Target", "AutoTarget", v98("autoTarget"))
					v1469(p270, "Attack First (Empty = Bosses And Elites)", t61.TARGETS, "TargetMode", "targetMode")
				end)
				p270:Section("Revives")
				v1443("Revives", function()
					v101(p270, "Auto Use Revive Tokens", "AutoRevive", v98("autoRevive"))
					v105(p270, "Always Keep This Many Revive Tokens", "ReviveReserve", 0, 50, 0, 1, v98("reviveReserve"))
					v105(p270, "Max Revives This Session (0 = No Limit)", "ReviveLimit", 0, 100, 0, 1, v98("reviveLimit"))
					v101(p270, "Auto Retry The Fight When I Lose", "AutoRetry", v98("autoRetry"))
				end)
				p270:Section("Smoother Battles")
				v1443("Smoother Battles", function()
					v101(p270, "Reduce Battle Effects", "HideFx", function(p273)
						t3.hideFx = p273
						t2.tried.setFx = nil
						t19.fire("Setting", "opt", {
							"fx",
							p273 and 1 or 2
						})
					end)
				end)
			end
		end

		v1454 = function(p274)
			p274:Section("Summon Status")
			v1443("Summon Status", function()
				v68(v112(p274, "Summon", "Checking..."), t62.statusText, 0.5)
			end)
			p274:Section("Auto Summon")
			v1443("Auto Summon", function()
				t12.autoSummon = v103(p274, "Auto Summon", "AutoSummon", 0.2, t62.step, v98("autoSummon"))
				v1450(p274, "Banners To Summon On (Empty = Standard, Pick Several To Rotate)", t62.banners(), "SumBanners", "sumBanners")
				v1469(p274, "Summon Amount (Empty = x10)", {
					"x1",
					"x10",
					"x50"
				}, "SumAmount", "sumAmount")
				v1469(p274, "Summon Tier (Empty = Normal)", {
					"Normal",
					"Gold",
					"Diamond"
				}, "SumTier", "sumTier")
				v105(p274, "Stop After This Many Pulls (0 = No Limit)", "SumLimit", 0, 5000, 0, 10, v98("sumLimit"))
				v1470(p274, "Only Start Summoning Once I Have This Many Gems", "SumStartAt", "sumStartAt", "0 = Start Right Away")
				v109(p274, "Summon Once Now", function()
					v1445("Summon", t62.once(), t62.note, t62.note)
				end)
				v109(p274, "Reset Pull Counter", function()
					t62.sessionPulls = 0
					v35("Summon", "Pull count reset.", "Success")
				end)
			end)
			p274:Section("Stop Summoning When")
			v1443("Stop Summoning When", function()
				v101(p274, "I Pull A Mythic Or Better", "SumStopMythic", v98("sumStopMythic"))
				v101(p274, "I Pull A Fighter I Didn't Have", "SumStopNew", v98("sumStopNew"))
				v1450(p274, "I Pull One Of These Fighters", t62.charNames(), "SumStop", "sumStop")
			end)
			p274:Section("Free Summons")
			v1443("Free Summons", function()
				v103(p274, "Auto Use My Free Daily Summon", "AutoFree", 10, t62.freeStep, v98("autoFree"))
				v101(p274, "Skip Summon Animations", "SkipAnim", function(p275)
					t3.skipAnim = p275
					t2.tried.setSkip = nil
					t19.fire("Setting", "opt", {
						"skipSummon",
						p275
					})
					t19.fire("Setting", "opt", {
						"hideSummon",
						p275
					})
				end)
			end)
		end
		v1455 = function(p276)
			p276:Section("Fighters")
			v1443("Fighters", function()
				v68(v112(p276, "Fighters", "Checking..."), function()
					return "Team Power: " .. v44(t17.power(t22.data)) .. "\nNow: " .. t70.note
				end, 1)
			end)
			p276:Section("Best Team")
			v1443("Best Team", function()
				v101(p276, "Auto Best Team", "AutoBestTeam", v98("autoBestTeam"))
				v1469(p276, "Pick Fighters By (Empty = Best Power With Team Bonuses)", {
					"Power",
					"Rarity",
					"Stars",
					"Level"
				}, "TeamMode", "teamMode")
				v101(p276, "Always Include A Healer", "TeamHealer", v98("teamHealer"))
				v101(p276, "Always Include A Tank", "TeamTank", v98("teamTank"))
				v101(p276, "Hunt For Team-Up Bonuses (Pairs That Boost Each Other)", "TeamUps", v98("teamUps"))
				v1450(p276, "Always Keep These Fighters In My Team", t17.names(), "TeamLocked", "teamLocked")
				v109(p276, "Build My Best Team Now", function()
					local v1495, v1496 = t17.apply(true)

					v1445("Best Team", v1495, v1496, t22.note)
				end)
			end)
			p276:Section("Team-Ups")
			v1443("Team-Ups", function()
				v68(v112(p276, "Team-Ups", "Checking..."), t17.upsText, 3)
			end)
			p276:Section("Training")
			v1443("Training", function()
				v101(p276, "Auto Level Fighters With XP Scrolls", "AutoScroll", v1468("autoScroll", v1447))
				v1469(p276, "Who To Level (Empty = My Team)", t70.TARGETS, "ScrollTarget", "scrollTarget")
				v1450(p276, "Fighters To Level", t17.names(), "ScrollPick", "scrollPick")
				v1450(p276, "Scroll Sizes To Use (Empty = All)", {
					"Large",
					"Medium",
					"Small"
				}, "ScrollSizes", "scrollSizes")
				v105(p276, "Always Keep This Many Of Each Scroll", "ScrollReserve", 0, 500, 0, 5, v98("scrollReserve"))
				v1469(p276, "Level Order (Empty = Lowest Level First)", {
					"Lowest Level First",
					"Highest Level First"
				}, "ScrollOrder", "scrollOrder")
			end)
			p276:Section("Grow Fighters")
			v1443("Grow Fighters", function()
				v101(p276, "Auto Apply Duplicates (+1 Grade)", "AutoDupe", v1468("autoDupe", v1447))
				v101(p276, "Auto Awaken", "AutoAwaken", v1468("autoAwaken", v1447))
				v1450(p276, "Awaken These Rarities (Empty = All)", {
					"Rare",
					"Epic",
					"Legendary",
					"Mythic"
				}, "AwakenRarities", "awakenRarities")
				v101(p276, "Auto Craft Awakening Medals", "AutoMedal", v1468("autoMedal", v1447))
				v101(p276, "Auto Use Secret And Limited Fighter Copies (Unlock Or +1 Grade)", "UseSecret", v1468("useSecret", v1447))
			end)
			p276:Section("Mythic Crafting")
			v1443("Mythic Crafting", function()
				v101(p276, "Auto Craft Mythic Fighters With Mythic Tokens", "AutoMythic", v1468("autoMythic", v1447))
				v1450(p276, "Mythics To Craft (Empty = Any)", t62.mythicNames(), "MythicPick", "mythicPick")
				v105(p276, "Always Keep This Many Mythic Tokens", "MtokenReserve", 0, 100, 0, 1, v98("mtokenReserve"))
			end)
			p276:Section("Bond")
			v1443("Bond", function()
				v101(p276, "Auto Set Bond Focus", "AutoBond", v1468("autoBond", v1447))
				v1469(p276, "Bond Focus Fighter", t17.names(), "BondFocus", "bondFocus", function()
					t2.tried.bond = nil
				end)
				v101(p276, "Auto Bond My Whole Team One By One", "AutoBondTeam", v1468("autoBondTeam", v1447))
			end)
		end

		do
			v1456 = function(p277)
				p277:Section("Skill Tree")
				v1443("Skill Tree", function()
					v68(v112(p277, "Skill Tree", "Checking..."), function()
						return "Points Spent This Session: " .. t133.spent .. "\nNow: " .. t133.note
					end, 2)
					v103(p277, "Auto Spend Skill Points", "AutoSkill", 10, t133.step, v98("autoSkill"))
					v1469(p277, "Skill Point Order", t133.MODES, "SkillMode", "skillMode")
					v101(p277, "Spend On All My Fighters (Not Just My Team)", "SkillAll", v98("skillAll"))
				end)
				p277:Section("Team Presets")
				v1443("Team Presets", function()
					v68(v112(p277, "My Team Slots", "Checking..."), t140.text, 3)

					local n28 = 1

					p277:Dropdown({
						Title = "Team Slot",
						Values = t140.slots(),
						AllowNone = true,
						Callback = function(p278)
							n28 = tonumber(tostring(v1444(p278) or ""):match("(%d+)")) or 1
						end
					})
					v109(p277, "Save My Current Team To This Slot", function()
						local v1498, v1499 = t140.save(n28)

						v1445("Team Presets", v1498, v1499, "Saved your team to slot " .. n28 .. ".")
					end)
					v109(p277, "Use The Team From This Slot", function()
						local v1500, v1501 = t140.load(n28)

						v1445("Team Presets", v1500, v1501, "Now using the team from slot " .. n28 .. ".")
					end)
				end)
			end
		end

		do
			local function v1502()
				if v27("autoSnipe") or v27("aucWatch") then
					v32("Snipe", 30, t146.step)
				else
					v34("Snipe")
				end
			end

			v1457 = function(p279)
				p279:Section("What To Look For")
				v1443("What To Look For", function()
					v1450(p279, "Gear Of These Rarities", t74.rarities(), "AucGearRar", "aucGearRar")
					v1450(p279, "Pets Of These Rarities", t74.petRarities(), "AucPetRar", "aucPetRar")
					v1450(p279, "These Items (Eggs, Bags, Vouchers, Skins)", t138.stackNames(), "AucStacks", "aucStacks")
				end)
				p279:Section("Auto Bid")
				v1443("Auto Bid", function()
					v68(v112(p279, "Auto Bid", "Checking..."), t138.text, 2)
					p279:Input({
						Title = "Most Gems Per Bid",
						Placeholder = "e.g. 50000",
						Flag = "AucMax",
						Callback = function(p280)
							local v1503 = tostring(p280 or ""):gsub("[,%s]", "")

							t3.aucMax = tonumber(v1503) or 0
						end
					})
					v103(p279, "Auto Bid", "AutoBid", 45, t138.step, v98("autoBid"))
					v109(p279, "Check Listings And Bid Now", function()
						local v1504 = t138.step()

						v1445("Auction", v1504 > 0, t138.note, "Placed " .. v1504 .. " bid" .. (v1504 == 1 and "" or "s") .. ".")
					end)
				end)
				p279:Section("Buy Now Sniper")
				v1443("Buy Now Sniper", function()
					v68(v112(p279, "Sniper", "Checking..."), t146.text, 2)
					p279:Input({
						Title = "Most Gems For A Buy Now",
						Placeholder = "e.g. 100000",
						Flag = "AucBuyMax",
						Callback = function(p281)
							local v1505 = tostring(p281 or ""):gsub("[,%s]", "")

							t3.aucBuyMax = tonumber(v1505) or 0
						end
					})
					v101(p279, "Auto Buy Now Cheap Listings", "AutoSnipe", v1468("autoSnipe", v1502))
					v101(p279, "Watchlist Alerts (Notify Me When One Is Listed)", "AucWatch", v1468("aucWatch", v1502))
					v109(p279, "Scan Buy Now Listings Now", function()
						local v1506 = t146.step()

						v1445("Auction", v1506 > 0, t146.note, "Bought " .. v1506 .. " listing" .. (v1506 == 1 and "" or "s") .. ".")
					end)
				end)
			end
		end
	end

	local function v1507(p282)
		p282:Section("Gear")
		v1443("Gear", function()
			v68(v112(p282, "Gear And Crests", "Checking..."), function()
				local data = t22.data
				local n29 = 0
				local gear = data and type(data.gear) == "table" and data.gear or {}

				for _ in pairs(gear) do
					n29 += 1
				end

				return "Gear In Bag: " .. n29 .. "   Ore: " .. v44(data and data.ore or 0) .. "   Crest Tokens: " .. v44(data and data.crestTokens or 0) .. "\nNow: " .. t74.note
			end, 1)
			v101(p282, "Auto Equip Best Gear On My Team", "AutoEquipGear", v1468("autoEquipGear", v1448))
			v101(p282, "Auto Upgrade Gear", "AutoUpgradeGear", v1468("autoUpgradeGear", v1448))
			v105(p282, "Upgrade Gear Up To Level", "GearTarget", 1, 5, 5, 1, v98("gearTarget"))
			v101(p282, "Auto Limit Break Gear", "AutoBreak", v1468("autoBreak", v1448))
			v101(p282, "Auto Reforge Gear", "AutoReforge", v1468("autoReforge", v1448))
			v1469(p282, "Reforge Until This Grade", t74.grades(), "ReforgeGrade", "reforgeGrade")
		end)
		p282:Section("Gear Protection")
		v1443("Gear Protection", function()
			v101(p282, "Auto Lock Gear", "LockGear", v1468("lockGear", v1448))
			v1450(p282, "Lock These Gear Rarities", t74.rarities(), "LockGearRarities", "lockGearRarities")
		end)
		p282:Section("Bag Space")
		v1443("Bag Space", function()
			v68(v112(p282, "Bags", "Checking..."), t74.bagText, 2)
			v101(p282, "Auto Free Up Gear Bag Space (Salvages Weakest Common, Rare, Epic)", "BagGuardGear", v1468("bagGuardGear", v1448))
			v101(p282, "Auto Free Up Pet Storage (Sells Spares, Then Weakest Rare, Epic)", "BagGuardPets", v1468("bagGuardPets", v1448))
			v105(p282, "Always Keep This Many Slots Free", "BagFree", 1, 50, 10, 1, v98("bagFree"))
		end)
		p282:Section("Salvage")
		v1443("Salvage", function()
			v101(p282, "Auto Salvage Gear", "AutoSalvage", v1468("autoSalvage", v1448))
			v1450(p282, "Salvage These Rarities", t74.rarities(), "SalvageRarities", "salvageRarities")
			v1450(p282, "Only Salvage These Grades (Empty = Any)", t74.grades(), "SalvageGrades", "salvageGrades")
			v101(p282, "Keep Upgraded Gear", "SalvageKeepUpgraded", v98("salvageKeepUpgraded"))
			v105(p282, "Keep This Many Copies Of Each Item", "SalvageKeep", 0, 10, 0, 1, v98("salvageKeep"))
			v109(p282, "Salvage Now", function()
				local v1512, v1513 = t74.salvage()

				v1445("Gear", v1512, v1513, t74.note)
			end)
		end)
		p282:Section("Game Auto Salvage")
		v1443("Game Auto Salvage", function()
			v68(v112(p282, "Saved In The Game", "Checking..."), t74.autoKeepText, 3)
			v1450(p282, "Game Auto Salvage: These Rarities", t74.keepRarities(), "AsRarities", "asRarities")
			v1450(p282, "Game Auto Salvage: Keep These Grades", {
				"S",
				"A",
				"B",
				"C",
				"D"
			}, "AsKeep", "asKeep")
			v109(p282, "Apply These Auto Salvage Settings In Game", function()
				local v1514, v1515 = t74.saveAutoKeep(false)

				v1445("Gear", v1514, v1515, "Saved. The game now salvages those drops for you, even with the script off.")
			end)
			v109(p282, "Turn Off The Game's Auto Salvage", function()
				local v1516, v1517 = t74.saveAutoKeep(true)

				v1445("Gear", v1516, v1517, "The game's auto salvage is off. All new gear is kept.")
			end)
		end)
		p282:Section("Crafting")
		v1443("Crafting", function()
			v101(p282, "Auto Craft Gear I Don't Own", "AutoCraft", v1468("autoCraft", v1448))
			v1450(p282, "Craft These Rarities", t74.rarities(), "CraftRarities", "craftRarities")
		end)
		p282:Section("Crests")
		v1443("Crests", function()
			v101(p282, "Auto Roll Crests On My Team", "AutoCrest", v1468("autoCrest", v1448))
			v1469(p282, "Roll Until This Rarity", t74.crestRarities(), "CrestTarget", "crestTarget")
			v105(p282, "Always Keep This Many Crest Tokens", "CrestReserve", 0, 5000, 0, 10, v98("crestReserve"))
		end)
	end
	local function v1518(p283)
		p283:Section("Eggs")
		v1443("Eggs", function()
			v101(p283, "Auto Hatch Pet Eggs", "AutoEggs", v1468("autoEggs", v1448))
			v101(p283, "Auto Hatch Beast Eggs", "AutoBeast", v1468("autoBeast", v1448))
			v105(p283, "Always Keep This Many Pet Eggs", "EggReserve", 0, 100, 0, 1, v98("eggReserve"))
			v105(p283, "Always Keep This Many Beast Eggs", "BeastReserve", 0, 50, 0, 1, v98("beastReserve"))
			v105(p283, "Eggs Per Hatch", "HatchBatch", 1, 10, 10, 1, v98("hatchBatch"))
		end)
		p283:Section("Pets")
		v1443("Pets", function()
			v101(p283, "Auto Equip My Best Pet", "AutoPetEquip", v1468("autoPetEquip", v1448))
			v101(p283, "Auto Fuse Pets", "AutoPetFuse", v1468("autoPetFuse", v1448))
			v101(p283, "Auto Sell Pets", "AutoPetSell", v1468("autoPetSell", v1448))
			v1450(p283, "Sell These Pet Rarities", t74.petRarities(), "PetSellRarities", "petSellRarities")
			v105(p283, "Keep This Many Copies Of Each Pet", "PetKeep", 0, 10, 0, 1, v98("petKeep"))
			v109(p283, "Sell Pets Now", function()
				local v1519, v1520 = t74.sellPets()

				v1445("Pets", v1519, v1520, t74.note)
			end)
			v101(p283, "Auto Sell Spare Pets (Keeps Your Best Copy Of Each)", "PetExtras", v1468("autoPetExtras", v1448))
			v109(p283, "Sell All Spare Pets Now", function()
				local v1521, v1522 = t74.sellExtras()

				v1445("Pets", v1521, v1522, t74.note)
			end)
		end)
		p283:Section("Pet Protection")
		v1443("Pet Protection", function()
			v101(p283, "Auto Lock Pets", "LockPets", v1468("lockPets", v1448))
			v1450(p283, "Lock These Pet Rarities", t74.petRarities(), "LockPetRarities", "lockPetRarities")
			v101(p283, "Auto Lock Shiny Pets", "LockShiny", v1468("lockShiny", v1448))
		end)
		p283:Section("Pet Capsules")
		v1443("Pet Capsules", function()
			v101(p283, "Auto Spin Pet Capsules", "AutoCapsule", v1468("autoCapsule", v1448))
			v105(p283, "Always Keep This Many Capsule Tokens", "CapsuleReserve", 0, 100, 0, 1, v98("capsuleReserve"))
		end)
	end

	local v1523, v1524, v1525, v1526, v1527, v1528, v1529

	do
		do
			v1523 = function(p284)
				p284:Section("Tavern Missions")
				v1443("Tavern Missions", function()
					v68(v112(p284, "Tavern", "Checking..."), t105.text, 1)
					v101(p284, "Auto Tavern Missions", "AutoTavern", v1468("autoTavern", v1466))
					v105(p284, "Only Send Missions Up To (Hours)", "TavernHours", 1, 24, 24, 1, v98("tavernHours"))
					v101(p284, "Use The Free Daily Mission Board Reroll", "TavernReroll", v98("tavernReroll"))
					v109(p284, "Collect And Send Missions Now", function()
						for k in pairs(t2.tried) do
							if string.sub(k, 1, 3) == "tav" then
								t2.tried[k] = nil
							end
						end

						t105.step()
						v35("Tavern", t105.note, "Info")
					end)
				end)
				p284:Section("Kitchen")
				v1443("Kitchen", function()
					v68(v112(p284, "Kitchen", "Checking..."), function()
						return "Now: " .. t113.note
					end, 1)
					v101(p284, "Auto Eat A Meal", "AutoMeal", v1468("autoMeal", v1467))
					v1469(p284, "Meal To Eat", t113.meals(), "Meal", "meal", function()
						t2.tried.eat = nil
						t2.tried.cook = nil
					end)
					v101(p284, "Always Eat The Best Gem Meal", "GemMeal", v1468("gemMeal", v1467))
					v101(p284, "Auto Cook Meals", "AutoCook", v1468("autoCook", v1467))
					v1450(p284, "Meals To Cook", t113.meals(), "CookMeals", "cookMeals")
					v105(p284, "Keep This Many Of Each Meal Cooked", "CookStock", 1, 50, 5, 1, v98("cookStock"))
				end)
			end
		end

		v1524 = function(p285)
			p285:Section("My Guild")
			v1443("My Guild", function()
				v68(v112(p285, "Guild", "Checking..."), t16.text, 1)
				v101(p285, "Auto Join A Guild", "AutoJoinGuild", v1468("autoJoinGuild", v1465))
				p285:Input({
					Title = "Preferred Guild ID Or Name",
					Placeholder = "Leave empty for any open guild",
					Flag = "GuildId",
					Callback = function(p286)
						t3.guildId = tostring(p286 or "")
					end
				})
				v101(p285, "Auto Guild Check-In", "AutoGuild", v1468("autoGuild", v1465))
				v101(p285, "Auto Claim Guild Quests And Milestones", "AutoGuildQuests", v1468("autoGuildQuests", v1465))
				v101(p285, "Auto Open The Guild Chest", "AutoGuildChest", v1468("autoGuildChest", v1465))
				v109(p285, "Claim All Guild Rewards Now", function()
					local v1531 = t16.claimAll()

					v1445("Guild", v1531 > 0, "Nothing to claim right now.", "Claimed " .. v1531 .. " guild reward" .. (v1531 == 1 and "" or "s") .. ".")
				end)
			end)
			p285:Section("Donations")
			v1443("Donations", function()
				v101(p285, "Auto Donate Once A Day", "AutoDonate", v1468("autoDonate", v1465))
				v1469(p285, "Donation Amount (Empty = 1,000)", t16.AMOUNTS, "DonateAmount", "donateAmount")
				v109(p285, "Donate Now", function()
					local v1532, v1533 = t16.donate()

					v1445("Guild", v1532, v1533, t16.note)
				end)
			end)
			p285:Section("Guild Shop")
			v1443("Guild Shop", function()
				v101(p285, "Auto Buy From The Guild Shop", "AutoGuildShop", v1468("autoGuildShop", v1465))
				v1450(p285, "Guild Shop Items To Buy", t16.shopItems(), "GuildItems", "guildItems")
				v105(p285, "Always Keep This Many Guild Tokens", "GtokenReserve", 0, 500, 0, 5, v98("gtokenReserve"))
				v109(p285, "Buy Picked Guild Items Now", function()
					for k in pairs(t2.tried) do
						if string.sub(k, 1, 5) == "gbuy:" then
							t2.tried[k] = nil
						end
					end

					local v1535 = t16.buy()

					v1445("Guild Shop", v1535 > 0, "Couldn't buy anything (not enough tokens or sold out).", "Bought " .. v1535 .. " item" .. (v1535 == 1 and "" or "s") .. ".")
				end)
			end)
		end

		do
			v1525 = function(p287)
				p287:Section("Auto Claim")
				v1443("Auto Claim", function()
					v68(v112(p287, "Rewards", "Checking..."), function()
						return "Now: " .. t99.note .. "\nClaimable Index And Achievements: " .. t99.indexReady() .. "\nClaimed This Session: " .. t2.stats.claims
					end, 1)
					v101(p287, "Auto Claim Daily Rewards", "AutoDaily", v1468("autoDaily", v1449))
					v101(p287, "Auto Claim Offline Loot", "AutoOffline", v1468("autoOffline", v1449))
					v101(p287, "Auto Claim Missions And Quests", "AutoQuests", v1468("autoQuests", v1449))
					v101(p287, "Auto Claim Index And Achievement Rewards", "AutoIndex", v1468("autoIndex", v1449))
					v101(p287, "Auto Claim Group Reward", "AutoGroup", v1468("autoGroup", v1449))
					v101(p287, "Auto Claim Mail", "AutoMail", v1468("autoMail", v1449))
					v101(p287, "Auto Finish The Tutorial", "AutoTutorial", v1468("autoTutorial", v1449))
					v109(p287, "Claim Everything Now", function()
						local v1536 = t99.allNow()

						v1445("Rewards", v1536 > 0, "Nothing to claim right now.", "Claimed " .. v1536 .. " reward" .. (v1536 == 1 and "" or "s") .. ".")
					end)
				end)
				p287:Section("Codes")
				v1443("Codes", function()
					v101(p287, "Auto Redeem All Known Codes", "AutoCodes", v1468("autoCodes", v1449))
					v109(p287, "Redeem All Known Codes Now", function()
						v35("Codes", "Trying " .. #t99.allCodes() .. " codes...", "Info")

						local v1537 = t99.codes()

						v1445("Codes", v1537 > 0, "No new codes worked.", "Redeemed " .. v1537 .. " code" .. (v1537 == 1 and "" or "s") .. "!")
					end)
					p287:Input({
						Title = "Extra Codes (Comma Separated)",
						Placeholder = "CODE1, CODE2",
						Flag = "ExtraCodes",
						Callback = function(p288)
							t3.extraCodes = tostring(p288 or "")
						end
					})

					local s5 = ""

					p287:Input({
						Title = "Code",
						Placeholder = "Type a code",
						Callback = function(p289)
							s5 = tostring(p289 or "")
						end
					})
					v109(p287, "Redeem This Code", function()
						local v1539, v1540 = t99.code(s5)

						v1445("Codes", v1539, v1540, "Code redeemed!")
					end)
				end)
			end
		end

		do
			v1526 = function(p290)
				p290:Section("Battle Monitor")
				v1443("Battle Monitor", function()
					v68(v112(p290, "Live Combat", "Checking..."), t147.text, 1)
				end)
				p290:Section("Session Log")
				v1443("Session Log", function()
					v68(v112(p290, "Recent Events", "Checking..."), t128.text, 2)
				end)
			end
		end

		v1527 = function(p291)
			p291:Section("My Account")
			v1443("My Account", function()
				v68(v112(p291, "Account", "Checking..."), t120.account, 1)
			end)
			p291:Section("This Session")
			v1443("This Session", function()
				v68(v112(p291, "Session", "Checking..."), t120.session, 1)
				v109(p291, "Reset Session Stats", function()
					for k in pairs(t2.stats) do
						t2.stats[k] = 0
					end

					t2.startClock = os.clock()
					v35("Stats", "Session stats reset.", "Success")
				end)
			end)
		end
		v1528 = function(p292)
			p292:Section("Automation")
			v1443("Automation", function()
				t12.paused = v101(p292, "Pause All Automation", "Paused", function(p293)
					t2.paused = p293
					t3.paused = p293
					v35("NEOX HUB", p293 and "Everything is paused." or "Everything is running again.", p293 and "Warning" or "Success")
				end)
				v109(p292, "Stop Everything", function()
					v1446()
					v35("NEOX HUB", "Stopped every auto feature.", "Warning")
				end)
				v109(p292, "Reset The Game's Battle Settings To Normal", function()
					t61.restoreDefaults()
					v35("NEOX HUB", "Game settings put back to default.", "Success")
				end)
			end)
			p292:Section("Notifications")
			v1443("Notifications", function()
				v101(p292, "Mute Hub Notifications", "MuteNotes", v98("muteNotes"))
			end)
			p292:Section("Mode Priority (1 = Runs First)")
			v1443("Mode Priority", function()
				v105(p292, "World Boss Priority", "PrioWB", 1, 8, 1, 1, v98("prioWB"))
				v105(p292, "Guild Boss Priority", "PrioGBoss", 1, 8, 2, 1, v98("prioGBoss"))
				v105(p292, "Elemental Rush Priority", "PrioElem", 1, 8, 3, 1, v98("prioElem"))
				v105(p292, "Boss Rush Priority", "PrioRush", 1, 8, 4, 1, v98("prioRush"))
				v105(p292, "Raid Priority", "PrioRaid", 1, 8, 5, 1, v98("prioRaid"))
				v105(p292, "Story Priority", "PrioStory", 1, 8, 6, 1, v98("prioStory"))
				v105(p292, "Arena Priority", "PrioArena", 1, 8, 7, 1, v98("prioArena"))
				v105(p292, "Speed Run Priority", "PrioSpeed", 1, 8, 8, 1, v98("prioSpeed"))
			end)
			p292:Section("Rest After Losses")
			v1443("Rest After Losses", function()
				v101(p292, "Rest After Losing In A Row", "RestOn", v98("restOn"))
				v105(p292, "Losses In A Row", "RestLosses", 1, 10, 3, 1, v98("restLosses"))
				v105(p292, "Rest For (Minutes)", "RestMinutes", 1, 60, 5, 1, v98("restMinutes"))
			end)
			p292:Section("Reserves")
			v1443("Reserves", function()
				v1470(p292, "Always Keep This Many Gems", "GemReserve", "gemReserve")
				v1470(p292, "Always Keep This Much Ore", "OreReserve", "oreReserve")
			end)
			p292:Section("Delays")
			v1443("Delays", function()
				v105(p292, "How Often The Farm Checks (Seconds)", "FarmDelay", 0.5, 10, 1.5, 0.5, function(p294)
					t3.farmDelay = p294
					t55.loop()
				end)
				v105(p292, "How Often Upgrades And Pets Run (Seconds)", "UnitDelay", 1, 30, 3, 1, function(p295)
					t3.unitDelay = p295
					v1447()
					v1448()
				end)
			end)
		end

		do
			v1529 = function(p296)
				p296:Section("Performance")
				v1443("Performance", function()
					t12.hideScreen = v101(p296, "Hide Game Screen (Huge FPS Boost)", "HideScreen", function(p297)
						t3.hideScreen = p297
						t104.apply(p297)
					end)
					v109(p296, "Uncap FPS", function()
						local v1542 = v67(999)

						t2.fpsSet = v1542 or t2.fpsSet
						v1445("FPS", v1542, "Your executor doesn't support changing the FPS cap.", "FPS uncapped.")
					end)
					v101(p296, "FPS Cap", "FpsCapOn", function(p298)
						t3.fpsCapOn = p298

						local v1543 = v67(p298 and (tonumber(t3.fps) or 60) or 0)

						t2.fpsSet = v1543 and p298 or t2.fpsSet

						if p298 and not v1543 then
							v35("Performance", "Your executor does not support FPS cap.", "Warning")
						end
					end)
					v105(p296, "Max FPS", "FpsValue", 5, 360, 60, 1, function(p299)
						t3.fps = p299

						if t3.fpsCapOn then
							v67(p299)
						end
					end)
					v101(p296, "Low Graphics", "LowGraphics", function(p300)
						t3.lowGraphics = p300
						t7.apply(p300)
					end)
					v101(p296, "Stop Rendering When Roblox Is In The Background", "BgNoRender", function(p301)
						t3.bgNoRender = p301

						if not p301 and t2.bgOff then
							t2.bgOff = false
							spilled.RunService:Set3dRenderingEnabled(true)
							t104.apply(v27("hideScreen"))
						end
					end)
				end)
			end
		end
	end

	local function v1544(p302)
		p302:Section("Discord Webhook")
		v1443("Discord Webhook", function()
			p302:Input({
				Title = "Webhook Link",
				Placeholder = "https://discord.com/api/webhooks/...",
				Flag = "WebhookUrl",
				Callback = function(p303)
					t3.webhook = tostring(p303 or "")
				end
			})
			v109(p302, "Send Test Message", function()
				local v1545, v1546 = t14.send("NEOX HUB Connected", t14.progressText())

				v35("Webhook", v1545 and "Test message sent." or v1546, v1545 and "Success" or "Warning")
			end)
		end)
		p302:Section("Summon Alerts")
		v1443("Summon Alerts", function()
			v1450(p302, "Alert Me For These Summon Rarities", {
				"Rare",
				"Epic",
				"Legendary",
				"Mythic",
				"Secret"
			}, "HookRarities", "hookRarities")
			v101(p302, "Alert Me For Mythic Pulls", "HookMythic", v98("hookMythic"))
			v101(p302, "Alert Me For Secret Pulls", "HookSecret", v98("hookSecret"))
			v101(p302, "Alert Me For New Fighters", "HookNew", v98("hookNew"))
			v101(p302, "Send Every Summon", "HookAllPulls", v98("hookAllPulls"))
			v101(p302, "Auto Summon Stops (Target Pulled)", "HookStop", v98("hookStop"))
		end)
		p302:Section("Drop Alerts")
		v1443("Drop Alerts", function()
			v101(p302, "Mythic Or Better Gear Drops", "HookGearDrops", v98("hookGearDrops"))
			v101(p302, "Mythic Or Better Pets", "HookPetDrops", v98("hookPetDrops"))
		end)
		p302:Section("Ping")
		v1443("Ping", function()
			v101(p302, "Ping Me On Big Alerts", "HookPing", v98("hookPing"))
			p302:Input({
				Title = "My Discord User ID",
				Placeholder = "123456789012345678",
				Numeric = true,
				Flag = "PingId",
				Callback = function(p304)
					t3.pingId = tostring(p304 or "")
				end
			})
		end)
		p302:Section("Trade And Auction Alerts")
		v1443("Trade And Auction Alerts", function()
			v101(p302, "Trade Requests And Finished Trades", "HookTrade", v98("hookTrade"))
			v101(p302, "Auction Watch And Snipes", "HookAuction", v98("hookAuction"))
		end)
		p302:Section("Farm Alerts")
		v1443("Farm Alerts", function()
			v101(p302, "I Clear A Story Stage", "HookStage", v98("hookStage"))
			v101(p302, "I Clear Or Fail A Raid", "HookRaid", v98("hookRaid"))
			v101(p302, "I Get Kicked Or Disconnected", "HookKick", v98("hookKick"))
			v101(p302, "The World Boss Spawns", "HookWB", function(p305)
				t3.hookWB = p305
				t125.wbUp = nil
			end)
		end)
		p302:Section("Session Report")
		v1443("Session Report", function()
			v101(p302, "Send Session Reports", "HookReport", function(p306)
				t3.hookReport = p306
				t125.lastReport = os.clock()
			end)
			v105(p302, "Report Every (Minutes)", "HookEvery", 5, 120, 30, 5, v98("hookEvery"))
			v109(p302, "Send A Report Now", function()
				local v1547, v1548 = t14.send("Session Report", t14.progressText(), 9133302)

				v35("Webhook", v1547 and "Report sent." or v1548, v1547 and "Success" or "Warning")
			end)
		end)
	end
	local function v1549(p307)
		p307:Section("Overview")
		v1443("Overview", function()
			v68(v112(p307, "Server Info", "Checking..."), t120.server, 1)
		end)
		p307:Section("Server")
		v1443("Server", function()
			v103(p307, "Auto Hop When Ping Is High", "PingHop", 5, t13.step, function(p308)
				t3.pingHop = p308
				t13.since = nil
			end)
			v105(p307, "Max Ping (ms)", "HopPing", 150, 1500, 400, 50, v98("hopPing"))
			v109(p307, "Rejoin", v54)
			v109(p307, "Server Hop", function()
				if not v53(false) then
					v35("Server", "No other server found.", "Warning")
				end
			end)
			v109(p307, "Join Smallest Server", function()
				if not v53(true) then
					v35("Server", "No other server found.", "Warning")
				end
			end)
		end)
		p307:Section("Protection")
		v1443("Protection", function()
			t12.antiAfk = p307:Toggle({
				Title = "Anti AFK",
				Value = t3.antiAfk == true,
				Flag = "AntiAfk",
				Callback = function(p309)
					t3.antiAfk = p309
				end
			})
			v101(p307, "Block Duel Requests", "BlockDuels", v98("blockDuels"))
			v101(p307, "Auto Reconnect On Kick", "AutoReconnect", v98("autoReconnect"))
			v101(p307, "Auto Fix Stuck Farm (Resync, Then Rejoin)", "StuckFix", v98("stuckFix"))
			v101(p307, "Auto Rejoin Every Few Hours", "RejoinOn", function(p310)
				t3.rejoinOn = p310
				t125.bootAt = os.clock()
			end)
			v105(p307, "Rejoin Every (Hours)", "RejoinHours", 1, 12, 3, 1, v98("rejoinHours"))
		end)
		p307:Section("Utility")
		v1443("Utility", function()
			v109(p307, "Copy Job Id", function()
				v16:Copy(game.JobId)
			end)

			local s6 = ""

			p307:Input({
				Title = "Server Job Id",
				Placeholder = "Paste a Job Id",
				Callback = function(p311)
					s6 = tostring(p311 or ""):gsub("%s", "")
				end
			})
			v109(p307, "Join This Server", function()
				if s6 == "" then
					v35("Server", "Paste a Job Id first.", "Warning")

					return
				end

				pcall(function()
					TeleportService:TeleportToPlaceInstance(game.PlaceId, s6, LocalPlayer)
				end)
			end)
		end)
		p307:Section("Re-Execute")
		v1443("Re-Execute", function()
			p307:Input({
				Title = "Loader Link",
				Placeholder = "https://...",
				Flag = "LoaderLink",
				Callback = function(p312)
					t3.loaderLink = tostring(p312 or ""):gsub("%s", "")
				end
			})
			v101(p307, "Re-Execute After Teleport Or Rejoin", "Reexec", v98("reexec"))
		end)
	end
	local function v1551(p313, p314)
		local _

		return setmetatable({}, {
			__index = function(p315, p316)
				local v1555 = p313[p316]

				if type(v1555) ~= "function" then
					return v1555
				end

				local function v1556(...)
					local ok, result = pcall(v1555, p313, select(2, ...))

					if ok then
						return result
					end

					v35("NEOX HUB", p314 .. ": " .. tostring(result), "Error")

					return nil
				end

				return v1556
			end
		})
	end
	local function v1559(p317, p318, p319, p320)
		local _

		return p317:Tab({
			Title = p318,
			Icon = p319,
			Build = function(p321)
				v1442(p318, function()
					p320(v1551(p321, p318))
				end)
			end
		})
	end

	local v1563 = v1441:TabSection({
		Title = "Main"
	})

	do
		v1559(v1563, "Auto Farm", "swords", v1451)
		v1559(v1563, "Raids & Bosses", "skull", v1452)
		v1559(v1563, "Battle", "zap", v1453)
		v1559(v1563, "Summon", "sparkles", v1454)
		v1559(v1563, "Fighters", "users", v1455)
		v1559(v1563, "Skills & Teams", "brain-circuit", v1456)
		v1559(v1563, "Gear & Crests", "shield", v1507)
		v1559(v1563, "Pets", "paw-print", v1518)
		v1559(v1563, "Tavern & Kitchen", "utensils", v1523)
		v1559(v1563, "Guild", "castle", v1524)
		v1559(v1563, "Auction", "gavel", v1457)
		v1559(v1563, "Rewards", "gift", v1525)
		v1559(v1563, "Stats", "trophy", v1527)
		v1559(v1563, "Monitor", "activity", v1526)
	end

	local v1564 = v1441:TabSection({
		Title = "Utility"
	})

	v1559(v1564, "Control", "sliders-horizontal", v1528)
	v1559(v1564, "Performance", "gauge", v1529)
	v1559(v1564, "Webhook", "bell", v1544)
	v1559(v1564, "Server", "server", v1549)
end

do
	local t151

	t151 = {
		file = "NEOX HUB/AnimePixelLegends_AutoLoad.txt",
		get = function()
			local ok, result = pcall(function()
				if type(isfile) == "function" and isfile(t151.file) then
					return readfile(t151.file)
				end

				return nil
			end)
			local v1568 = ok and type(result) == "string" and result:gsub("^%s+", ""):gsub("%s+$", "") or nil
			local v1569 = v1568 ~= "" and v1568 or nil

			return v1569
		end
	}
	t151.set = function(p322)
		pcall(function()
			if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder("NEOX HUB") then
				makefolder("NEOX HUB")
			end

			if p322 and p322 ~= "" and p322 ~= "None" then
				writefile(t151.file, p322)
			elseif type(delfile) == "function" and type(isfile) == "function" and isfile(t151.file) then
				delfile(t151.file)
			end
		end)
	end
	t151.list = function()
		local t152 = { "None" }
		local ok, result = pcall(function()
			return v1441:ListConfigs()
		end)
		local v1573 = ok and type(result) == "table" and result or {}

		for _, v in ipairs(v1573) do
			table.insert(t152, v)
		end

		return t152
	end

	local t153 = {}

	v1442("Settings", function()
		local v1577 = v1441:SettingsTab({
			Server = false
		})

		v1577:Section("Auto Load")

		local v1578 = v1577:Dropdown({
			Title = "Auto Load This Config When The Script Starts",
			Values = t151.list(),
			Value = t151.get(),
			Callback = function(p323)
				local v1579 = v1444(p323)

				t151.set(v1579)

				if v1579 and v1579 ~= "None" then
					v35("Auto Load", "\"" .. tostring(v1579) .. "\" will load every time the script starts.", "Success")
				end
			end
		})

		v1577:Button({
			Title = "Refresh Config List",
			Callback = function()
				pcall(function()
					v1578:Refresh(t151.list(), true)
				end)
			end
		})
		v1577:Section("Keybinds")

		local function v1580(p324, p325, p326)
			t153[p325] = {
				element = v1577:Keybind({
					Title = p324,
					Flag = p325,
					Callback = function()
					end
				}),
				run = function()
					if not t12[p326] then
						pcall(function()
							v1441:BuildAllTabs()
						end)
					end

					local v1581 = t12[p326]

					if v1581 then
						v1581:Set(not v1581.Value)
						v35("NEOX HUB", p324:gsub(" Key$", "") .. (v1581.Value and " on" or " off"), v1581.Value and "Success" or "Info")
					end
				end
			}
		end
		local function v1582(p327, p328, p329)
			t153[p328] = {
				element = v1577:Keybind({
					Title = p327,
					Flag = p328,
					Callback = function()
					end
				}),
				run = p329
			}
		end

		v1580("Auto Story Key", "AutoStoryKey", "autoStory")
		v1580("Auto Raid Key", "AutoRaidKey", "autoRaid")
		v1580("Auto Boss Rush Key", "AutoRushKey", "autoRush")
		v1580("Auto Summon Key", "AutoSummonKey", "autoSummon")
		v1580("Hide Game Screen Key", "HideScreenKey", "hideScreen")
		t153.PauseKey = {
			element = v1577:Keybind({
				Title = "Pause All Automation Key",
				Flag = "PauseKey",
				Default = "F6",
				Callback = function()
				end
			}),
			run = function()
				if not t12.paused then
					pcall(function()
						v1441:BuildAllTabs()
					end)
				end

				local paused = t12.paused

				if paused then
					paused:Set(not paused.Value)
					v35("NEOX HUB", "Pause All Automation" .. (paused.Value and " on" or " off"), paused.Value and "Success" or "Info")
				end
			end
		}
		v1580("Auto Arena Key", "AutoArenaKey", "autoArena")
		v1580("Auto Elemental Rush Key", "AutoElemKey", "autoElem")
		v1580("Auto World Boss Key", "AutoWBKey", "autoWB")
		v1582("Summon Once Key", "SummonOnceKey", function()
			local v1584 = t62.once()

			v35("Summon", t62.note, v1584 and "Success" or "Warning")
		end)
		v1582("Claim Everything Key", "ClaimAllKey", function()
			local v1585 = t99.allNow()

			v35("Rewards", "Claimed " .. v1585 .. " reward" .. (v1585 == 1 and "" or "s") .. ".", v1585 > 0 and "Success" or "Info")
		end)
		v1582("Stop Everything Key", "StopAllKey", function()
			v1446()
			v35("NEOX HUB", "Stopped every auto feature.", "Warning")
		end)
	end)

	local function v1586(p330)
		local element = p330 and p330.element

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
		local v1593 = ok and result or nil

		return v1593
	end

	pcall(function()
		v30(UserInputService.InputBegan, function(p331)
			if p331.UserInputType ~= Enum.UserInputType.Keyboard or UserInputService:GetFocusedTextBox() then
				return
			end

			local KeyCode = p331.KeyCode

			task.defer(function()
				local u1595 = false

				pcall(function()
					u1595 = v1441._consumedKey == KeyCode or v1441._consumedAt and os.clock() - v1441._consumedAt < 0.3
				end)

				if u1595 then
					return
				end

				for _, v in pairs(t153) do
					local element = v.element

					if not (type(element) == "table" and element.Listening or v1586(v) ~= KeyCode) then
						task.spawn(pcall, v.run)
					end
				end
			end)
		end)
	end)
	pcall(function()
		v30(UserInputService.WindowFocusReleased, function()
			if t3.bgNoRender then
				t2.bgOff = true
				spilled.RunService:Set3dRenderingEnabled(false)
				t104.apply(true)
			end
		end)
		v30(UserInputService.WindowFocused, function()
			if t2.bgOff then
				t2.bgOff = false
				spilled.RunService:Set3dRenderingEnabled(true)
				t104.apply(v27("hideScreen"))
			end
		end)
	end)

	local function v1599()
		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end)
		pcall(function()
			local VirtualInputManager = game:GetService("VirtualInputManager")
			local mouseLocation = UserInputService:GetMouseLocation()

			VirtualInputManager:SendMouseMoveEvent(mouseLocation.X + 1, mouseLocation.Y, game)
			task.wait(0.05)
			VirtualInputManager:SendMouseMoveEvent(mouseLocation.X, mouseLocation.Y, game)
		end)
	end

	v30(LocalPlayer.Idled, function()
		if t3.antiAfk then
			v1599()
		end
	end)
	v32("AntiAfk", 240, function()
		if t3.antiAfk then
			v1599()
		end
	end)
	pcall(function()
		v30(GuiService.ErrorMessageChanged, function()
			if t3.hookKick then
				task.spawn(t14.send, "Disconnected", "**" .. LocalPlayer.DisplayName .. "** got kicked or disconnected." .. (t3.autoReconnect and " Rejoining..." or ""), 15680580, {
					ping = true
				})
			end

			if t3.autoReconnect then
				task.delay(4, v54)
			end
		end)
	end)
	t126.start()
	t144.start()
	t147.start()
	t145.start()
	task.spawn(function()
		for _, v in ipairs({
			"Defs",
			"Story",
			"Meta",
			"Raid",
			"BossRush",
			"ElemRush",
			"WorldBoss",
			"Pets",
			"Elements",
			"Tavern",
			"Ramen",
			"Guild",
			"TokenShop",
			"Equip",
			"Crests",
			"Mail"
		}) do
			if not t2.alive then
				return
			end

			t20.get(v)
		end
	end)
	task.spawn(function()
		task.wait(1.5)

		local t154 = {}

		pcall(function()
			t154 = table.clone(v1441.Tabs or {})
		end)

		for _, v in ipairs(t154) do
			if t2.alive then
				task.spawn(pcall, function()
					v:Build()
				end)
				task.wait()

				continue
			end

			return
		end

		local v1607 = t151.get()

		if v1607 and t2.alive then
			local ok, result, result2 = pcall(function()
				return v1441:LoadConfig(v1607)
			end)

			if ok and result then
				v35("Auto Load", "Loaded config \"" .. v1607 .. "\".", "Success")
			else
				v35("Auto Load", "Could not load \"" .. v1607 .. "\": " .. tostring(result2 or result), "Warning")
			end
		end
	end)
end

v32("Watch", 1, t125.step)