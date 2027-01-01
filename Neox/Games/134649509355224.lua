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
local CollectionService = game:GetService("CollectionService")
local PathfindingService = game:GetService("PathfindingService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local LocalPlayer = Players.LocalPlayer

local function v16()
	local ok, result = pcall(function()
		return getgenv()
	end)
	local _G_ = ok and type(result) == "table" and result or _G

	return _G_
end

local v20 = v16()

if type(v20.NEOX_SFA_Unload) == "function" then
	pcall(v20.NEOX_SFA_Unload)
end

local function v21()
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

local v29 = v21()

do
	if not v29 then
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

local t2 = {
	alive = true,
	fxHidden = {},
	tried = {},
	startClock = os.clock(),
	start = {},
	catches = 0,
	shots = 0,
	mutated = 0,
	best = nil,
	sold = 0,
	passClaims = 0,
	hats = 0,
	afkTaps = 0,
	caneBuys = 0,
	goneFixes = 0,
	soldMoney = 0,
	upgrades = 0,
	gunsBought = 0,
	eggsPlaced = 0,
	claims = 0,
	recent = {},
	byTier = {},
	moths = 0,
	frozen = 0,
	freezeTries = 0,
	frostClaims = 0,
	globeShots = 0,
	blockedWaits = 0,
	camFixes = 0
}
local t3 = {
	frostMoths = false,
	autoFreeze = false,
	frostStep = nil,
	frostOrder = nil,
	freezePenOnly = false,
	autoFrostClaim = false,
	autoGlobe = false,
	hookFreeze = false,
	autoSnipe = false,
	hideShotTimer = false,
	snipeMode = nil,
	snipeTiers = {},
	snipeNames = {},
	minCash = 0,
	skipCutscene = false,
	retarget = false,
	mysteryFirst = false,
	missingFirst = false,
	missingAlways = false,
	stickTarget = false,
	shotDelay = 0.36,
	hopNoAnimals = false,
	hopAfter = 90,
	afkIdle = false,
	goldenOnly = false,
	equipAfterCatch = false,
	sellWhenFull = false,
	betterThanPen = false,
	questFirst = false,
	giveUpShots = 4,
	stopAtCatches = 0,
	stopAfterMins = 0,
	alertMissing = false,
	hookMissing = false,
	hideMeter = false,
	stopAtMoney = 0,
	sellDupes = false,
	equipBestGun = false,
	goalAfk = false,
	bgNoRender = false,
	fallbackAny = false,
	fallbackAfter = 5,
	espSize = 13,
	espNoDistance = false,
	espNoOutline = false,
	animalAlerts = false,
	alertTiers = {},
	hookAlert = false,
	sellWorse = false,
	hookNew = false,
	hookWeather = false,
	hookRift = false,
	riftNotify = false,
	takeBreaks = false,
	autoMine = false,
	mineHome = false,
	autoGoblin = false,
	goblinNotify = false,
	sleighNotify = false,
	hookSleigh = false,
	hookGoblin = false,
	hookFull = false,
	luckyAuto = false,
	luckyTiers = {},
	autoEquipBest = false,
	autoPlaceEggs = false,
	autoSell = false,
	sellTiers = {},
	keepMuts = {},
	keepSize = 0,
	keepTop = 0,
	sellWhenAbove = 0,
	autoUpgradeFarm = false,
	autoBuyGuns = false,
	autoUpgradeAfk = false,
	keepMoney = 0,
	autoAfk = false,
	afkBoost = false,
	autoPass = false,
	autoHats = false,
	autoCaneShop = false,
	caneItems = {},
	keepCanes = 0,
	autoFixGone = false,
	autoOffline = false,
	autoChest = false,
	autoTrails = false,
	animalEsp = false,
	onlyWantedEsp = false,
	fullBright = false,
	overlay = false,
	fovOn = false,
	fov = 90,
	noParticles = false,
	lowGraphics = false,
	webhook = "",
	hookReport = false,
	hookPing = "",
	hookPingOn = false,
	hookStuck = false,
	hookGone = false,
	hookStop = false,
	hookPass = false,
	hookEvery = 30,
	hookCatch = false,
	hookCatchMin = nil,
	hookMutated = false,
	hookBig = false,
	pingHop = false,
	hopPing = 400,
	antiAfk = false,
	autoReconnect = false,
	resetStuck = false,
	fpsCapOn = false,
	fps = 240
}

local function v32(p1)
	return t3[p1] == true
end

local t4 = {}
local t5 = {}
local v35

do
	v35 = function(p2, p3)
		local connection = p2:Connect(function(...)
			pcall(p3, ...)
		end)

		table.insert(t4, connection)

		return connection
	end
end

local function v37(p4, p5, p6)
	if t5[p4] then
		return
	end

	local t6 = {}

	t5[p4] = t6
	task.spawn(function()
		while t2.alive do
			if t5[p4] ~= t6 then
				break
			end

			pcall(p6)

			if t5[p4] == t6 then
				task.wait(p5 and p5 > 0 and p5 or nil)

				continue
			end

			break
		end
	end)
end

local v39

do
	v39 = function(p7)
		t5[p7] = nil
	end
end

local function v40(p8, p9, p10)
	pcall(function()
		v29:Notify(p8, p9, p10 or "Info", 4)
	end)
end
local function v41(p11, p12)
	local v42 = t2.tried[p11]

	if v42 and os.clock() < v42 then
		return true
	end

	if p12 then
		t2.tried[p11] = os.clock() + p12
	end

	return false
end

local v43

do
	v43 = function(p13)
		return LocalPlayer:GetAttribute(p13)
	end
end

local function v44(p14, p15)
	return tonumber(p14) or p15 or 0
end
local function v45(p16)
	return (tostring(p16 or ""):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2"):gsub("_", " "))
end
local function v46(p17)
	local v47 = math.max(math.floor(p17), 0)
	local v48 = v47 // 3600
	local v49 = v47 % 3600 // 60
	local v50 = v47 % 60

	if v48 > 0 then
		return string.format("%dh %02dm", v48, v49)
	end

	return string.format("%dm %02ds", v49, v50)
end
local function v51()
	local Character = LocalPlayer.Character

	return Character and Character:FindFirstChild("HumanoidRootPart")
end
local function v53(p18)
	local v54 = tonumber(p18) or 0
	local t7 = {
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
		"Dc"
	}
	local n1 = 1

	while math.abs(v54) >= 1000 and n1 < #t7 do
		v54 /= 1000
		n1 += 1
	end

	if n1 == 1 then
		return tostring(math.floor(v54 + 0.5))
	end

	return string.format("%.2f", v54):gsub("%.?0+$", "") .. t7[n1]
end

local v57

do
	v57 = function()
		return LocalPlayer.Character
	end
end

local v58

do
	v58 = function()
		local v59 = v57()

		return v59 and v59:FindFirstChildOfClass("Humanoid")
	end
end

local v60

do
	v60 = function(p19)
		return Vector3.new(p19.X, 0, p19.Z)
	end
end

local VirtualInputManager

do
	pcall(function()
		VirtualInputManager = game:GetService("VirtualInputManager")
	end)
end

local t8 = {
	"Common",
	"Uncommon",
	"Rare",
	"Epic",
	"Legendary",
	"Mythic",
	"Humanoid",
	"Secret",
	"Ancient",
	"Divine",
	"Ethereal",
	"Cosmic",
	"Eternal",
	"Infinite",
	"Mystery",
	"Event"
}
local t9 = {
	"Silver",
	"Gold",
	"Ruby",
	"Rainbow",
	"Frost"
}
local t10 = {
	"2x",
	"3x",
	"5x",
	"10x",
	"20x",
	"30x"
}
local t11 = {
	cache = {},
	failedAt = {}
}

local function v66(p20, p21)
	if t11.cache[p20] then
		return t11.cache[p20]
	end

	if t11.failedAt[p20] and os.clock() - t11.failedAt[p20] < 5 then
		return nil
	end

	if not p21 or not p21:IsA("ModuleScript") then
		t11.failedAt[p20] = os.clock()

		return nil
	end

	local ok, result = pcall(require, p21)

	if ok then
		if result ~= nil then
			t11.cache[p20] = result

			return result
		end
	end

	t11.failedAt[p20] = os.clock()

	return nil
end

t11.shared = function(p22)
	local Shared = ReplicatedStorage:FindFirstChild("Shared")

	return v66("s:" .. p22, Shared and Shared:FindFirstChild(p22))
end
t11.client = function(p23)
	local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
	local Client = PlayerScripts and PlayerScripts:FindFirstChild("Client")

	return v66("c:" .. p23, Client and Client:FindFirstChild(p23))
end

local function v72(p24)
	local Remotes = ReplicatedStorage:FindFirstChild("Remotes")

	return Remotes and Remotes:FindFirstChild(p24)
end
local function v74(p25, ...)
	local v75 = v72(p25)

	if v75 and v75:IsA("RemoteEvent") then
		v75:FireServer(...)

		return true
	end

	return false
end
local function v76(p26, ...)
	if type(p26) ~= "function" then
		return nil
	end

	local ok, result = pcall(p26, ...)

	if ok then
		return result
	end

	return nil
end

local t12

do
	t12 = {
		money = function()
			return v44(v43("Money"), 0)
		end,
		farmLevel = function()
			return v44(v43("FarmLevel"), 1)
		end,
		gunId = function()
			return v44(v43("GunId"), 1)
		end,
		points = function()
			return v44(v43("ScopePoints"), 0)
		end,
		zoom = function()
			return v44(v43("ScopeZoom"), 1)
		end,
		afk = function()
			return v43("AfkTraining") == true
		end,
		heldPet = function()
			return v43("HeldPet")
		end,
		heldEgg = function()
			return v43("HeldEgg")
		end,
		reachStage = function()
			return v43("ReachStage")
		end,
		alive = function()
			local v80 = v58()

			return v80 ~= nil and v80.Health > 0 and v51() ~= nil
		end
	}
end

local t13

do
	local t14 = {
		1,
		6.4,
		41,
		260,
		1700,
		11000,
		69000,
		440000,
		2800000,
		18000000,
		120000000,
		740000000,
		4.8e9,
		3e10,
		1.9e11,
		1.2e12,
		8e12,
		5.1e13
	}
	local t15 = {
		1,
		1.5,
		2.5,
		4,
		6,
		10,
		15,
		25
	}

	local function v84(p27)
		if t14[p27] then
			return t14[p27]
		end

		local v85 = #t14

		return t14[v85] * (t14[v85] / t14[v85 - 1]) ^ (p27 - v85)
	end
	local function v86(p28, p29)
		return t15[math.round((p28 - 1) * (#t15 - 1) / math.max(p29 - 1, 1) + 1)]
	end

	t13 = {
		cache = {},
		table = nil,
		dataFolder = function()
			local Shared = ReplicatedStorage:FindFirstChild("Shared")
			local Creatures = Shared and Shared:FindFirstChild("Creatures")

			return Creatures and Creatures:FindFirstChild("Data")
		end,
		names = function()
			if t13.nameCache and #t13.nameCache > 0 then
				return t13.nameCache
			end

			local nameCache = {}
			local v90 = t13.dataFolder()
			local children = v90 and v90:GetChildren() or {}

			for _, child in ipairs(children) do
				if child:IsA("ModuleScript") and child.Name ~= "Index" then
					table.insert(nameCache, child.Name)
				end
			end

			table.sort(nameCache)
			t13.nameCache = nameCache

			return nameCache
		end,
		rawIndex = function()
			local Creatures = t11.shared("Creatures")
			local v95 = Creatures and v76(Creatures.index)

			if type(v95) == "table" then
				if #v95 > 0 and type(v95[1]) == "table" and v95[1].tier ~= "" then
					return v95
				end
			end

			local v96 = t13.dataFolder()
			local Index = v96 and v96:FindFirstChild("Index")

			if Index then
				local ok, result = pcall(require, Index)

				if ok then
					if type(result) == "table" and #result > 0 then
						return result
					end
				end
			end

			return nil
		end,
		build = function()
			local v100 = t13.rawIndex()

			if type(v100) ~= "table" then
				return nil
			end

			local t16 = {
				Hidden = true,
				Candy = true,
				Space = true,
				Subzero = true
			}
			local AnimalIndex = t11.shared("AnimalIndex")

			for _, v in ipairs({
				"HiddenStages",
				"DevStages"
			}) do
				if AnimalIndex and type(AnimalIndex[v]) == "table" then
					for k, v2 in pairs(AnimalIndex[v]) do
						if v2 == true then
							t16[k] = true
						end
					end
				end
			end

			local t17 = {}
			local stageOrder = {}
			local t18 = {}
			local t19 = {}
			local t20 = {}

			for i, v in ipairs(v100) do
				if type(v) == "table" and v.name then
					if not (v.tier == "Scaled" or t16[v.stage]) then
						if v.stage ~= "Event" then
							local v114 = table.find(stageOrder, v.stage)

							if not v114 then
								table.insert(stageOrder, v.stage)
								v114 = #stageOrder
								t18[v114] = {}
								t19[v114] = {}
							end

							table.insert(v.tier == "Mystery" and t19[v114] or t18[v114], {
								e = v,
								i = i
							})

							continue
						end
					end

					table.insert(t20, v)
				end
			end

			t13.stageOrder = stageOrder

			local t21 = {}
			local n2 = 0

			for k, v in pairs(t18) do
				table.sort(v, function(p30, p31)
					local v119 = table.find(t8, p30.e.tier) or 0
					local v120 = table.find(t8, p31.e.tier) or 0

					if v119 == v120 then
						return p30.i < p31.i
					end

					return v119 < v120
				end)

				local v121 = v84(k)

				for i, v2 in ipairs(v) do
					local v124 = v121 * v86(i, #v)

					t17[v2.e.name] = {
						tier = v2.e.tier,
						stage = v2.e.stage,
						cash = v124,
						shown = v2.e.shown
					}
					t21[v2.e.tier] = math.max(t21[v2.e.tier] or 0, v124)
					n2 = math.max(n2, v124)
				end

				for _, v2 in ipairs(t19[k]) do
					t17[v2.e.name] = {
						tier = v2.e.tier,
						stage = v2.e.stage,
						cash = v121 * t15[#t15] * 5,
						shown = v2.e.shown
					}
				end
			end

			for _, v in ipairs(t20) do
				t17[v.name] = {
					tier = v.tier,
					stage = v.stage,
					cash = v.tier == "Scaled" and 10 or t21[v.tier] or n2,
					shown = v.shown
				}
			end

			return t17
		end
	}
end

do
	t13.of = function(p32)
		local v129 = t13.cache[p32]

		if v129 then
			return v129
		end

		local Eggs = t11.shared("Eggs")

		if not Eggs then
			t13.table = t13.table or t13.build()

			local table_ = t13.table and t13.table[p32]

			if not table_ then
				return {
					tier = "Common",
					rank = 1,
					cash = 0,
					shown = v45(p32),
					known = false
				}
			end

			local t22 = {
				tier = table_.tier or "Common",
				rank = table.find(t8, table_.tier) or 1,
				cash = table_.cash or 0,
				stage = table_.stage,
				stageIndex = table.find(t13.stageOrder or {}, table_.stage),
				shown = table_.shown or v45(p32),
				known = true
			}

			t13.cache[p32] = t22

			return t22
		end

		local v133 = v76(Eggs.tierOf, p32) or "Common"
		local TierRank = Eggs.TierRank and Eggs.TierRank[v133]

		TierRank = TierRank or table.find(t8, v133) or 1

		local v135 = tonumber(v76(Eggs.petCash, p32)) or 0
		local v136 = v76(Eggs.stageOf, p32)
		local v137 = tonumber(v136)
		local v138 = v76(Eggs.info, p32)
		local stage = v138 and type(v138.stage) == "string" and v138.stage or nil

		if not stage and v137 then
			t13.table = t13.table or t13.build()
			stage = t13.stageOrder and t13.stageOrder[v137] or nil
		end

		if stage and not v137 then
			t13.table = t13.table or t13.build()
			v137 = table.find(t13.stageOrder or {}, stage)
		end

		local t23 = {
			tier = v133,
			rank = TierRank,
			cash = v135,
			stage = stage,
			stageIndex = v137,
			shown = v138 and v138.shown or v45(p32),
			known = true
		}

		t13.cache[p32] = t23

		return t23
	end
end

do
	t13.spawnStage = function(p33)
		local v141 = t13.of(p33)

		if v141.stageIndex then
			return v141.stageIndex
		end

		t13.table = t13.table or t13.build()

		local stage = v141.stage

		if stage then
			stage = table.find(t13.stageOrder or {}, v141.stage)
		end

		return stage or nil
	end
end

t13.spawns = function(p34)
	return t13.of(p34).tier == "Event" or t13.spawnStage(p34) ~= nil
end
t13.tierAt = nil

do
	t13.tierStages = function()
		if t13.tierAt and next(t13.tierAt) ~= nil then
			return t13.tierAt
		end

		local tierAt = {}

		for _, v in ipairs(t13.names()) do
			local v146 = t13.of(v)
			local v147 = t13.spawnStage(v)

			if v147 and v146.tier ~= "Event" and v146.tier ~= "Scaled" then
				tierAt[v146.tier] = math.min(tierAt[v146.tier] or math.huge, v147)
			end
		end

		t13.tierAt = tierAt

		return tierAt
	end
end

t13.color = function(p35)
	local Eggs = t11.shared("Eggs")
	local v149 = Eggs and v76(Eggs.rarityColours, p35)

	if type(v149) == "table" then
		for _, v in pairs(v149) do
			if typeof(v) == "Color3" then
				return v
			end
		end
	end

	return nil
end

local t24 = {
	state = function()
		local Inventory = t11.client("Inventory")

		return Inventory and type(Inventory.state) == "table" and Inventory.state or nil
	end
}

do
	local function pets()
		local v155 = t24.state()

		return v155 and type(v155.Pets) == "table" and v155.Pets or {}
	end

	t24.pets = pets
end

do
	t24.send = function(p36, p37)
		return v74("EggAction", p36, p37)
	end
end

t24.maxEquipped = function()
	local v156 = t24.state()

	return v156 and v44(v156.MaxEquipped, 8) or 8
end
t24.equippedCount = function()
	local v157 = t24.state()

	return v157 and type(v157.Equipped) == "table" and #v157.Equipped or 0
end
t24.bag = function()
	if t24.bagAt then
		if os.clock() - t24.bagAt < 0.4 then
			return t24.bagN
		end
	end

	local bagN = 0

	for _, v in ipairs(t24.pets()) do
		if not v.Equipped then
			bagN += 1
		end
	end

	t24.bagAt = os.clock()
	t24.bagN = bagN

	return bagN
end
t24.maxPets = function()
	local Eggs = t11.shared("Eggs")
	local v162 = Eggs

	if v162 then
		v162 = v44(Eggs.BagHolds or Eggs.MaxPets, 1000)
	end

	return v162 or 1000
end

local v163

do
	v163 = function(p38)
		return v44(p38 and (p38.Scale or p38.Size), 1)
	end
end

t24.eggs = function()
	local v164 = t24.state()
	local t25 = {}
	local v166 = v164 and type(v164.Eggs) == "table"

	v166 = v166 and v164.Eggs or {}

	for k, v in pairs(v166) do
		if tonumber(v) and v > 0 then
			t25[k] = v
		end
	end

	return t25
end
t24.eggCount = function()
	local n3 = 0

	for _, v in pairs(t24.eggs()) do
		n3 += v
	end

	return n3
end
t24.income = function()
	local n4 = 0

	for _, v in ipairs(t24.pets()) do
		if v.Equipped then
			n4 += v44(v.Cash, 0)
		end
	end

	return n4
end
t24.holdGun = function()
	if t12.heldPet() == nil and t12.heldEgg() == nil then
		return false
	end

	t24.send("Hold", nil)

	return true
end

local t26

do
	t26 = {
		manualUntil = 0,
		note = nil,
		stop = function()
			local v176 = v58()
			local v177 = v51()

			if v176 then
				if v177 then
					v176:MoveTo(v177.Position)
				end
			end
		end,
		paused = function()
			return os.clock() < t26.manualUntil
		end,
		moveOnce = function(p39, p40, p41, p42)
			local now = os.clock()
			local Position
			local now2 = os.clock()
			local n5 = 0

			while t2.alive and p42() and os.clock() - now < p41 do
				local v182 = v51()
				local v183 = v58()

				if not v183 or not v182 then
					return "dead"
				end

				if v183.Health <= 0 then
					return "dead"
				end

				if t26.paused() then
					task.wait(0.2)
					now = os.clock()
					now2 = os.clock()

					continue
				end

				if v60(p39 - v182.Position).Magnitude <= p40 then
					return "ok"
				end

				if v183.Sit then
					v183.Sit = false
					v183.Jump = true
				end

				v183:MoveTo(p39)

				if Position and v60(v182.Position - Position).Magnitude > 0.35 then
					now2 = os.clock()
				end

				Position = v182.Position

				local v184 = os.clock() - now2

				if v184 > 0.6 and os.clock() - n5 > 0.8 then
					v183.Jump = true
					n5 = os.clock()
				end

				if v184 > 1.6 then
					return "stuck"
				end

				task.wait(0.05)
			end

			return p42() and "timeout" or "stopped"
		end,
		direct = function(p43, p44, p45, p46)
			return t26.moveOnce(p43, p44, p45, p46) == "ok"
		end
	}
end

do
	t26.path = function(p47, p48)
		local waypoints

		pcall(function()
			local v186 = PathfindingService:CreatePath({
				AgentRadius = 2,
				AgentHeight = 5,
				AgentCanJump = true,
				AgentCanClimb = true,
				WaypointSpacing = 4
			})

			v186:ComputeAsync(p47, p48)

			if v186.Status == Enum.PathStatus.Success then
				waypoints = v186:GetWaypoints()
			end
		end)

		return waypoints
	end
end

do
	t26.clear = function(p49, p50)
		local filterDescendantsInstances = { (v57()) }

		for _, v in ipairs({
			"HerdView",
			"PetsView",
			"OtherShots"
		}) do
			local v190 = workspace:FindFirstChild(v)

			if v190 then
				table.insert(filterDescendantsInstances, v190)
			end
		end

		for _, player in ipairs(Players:GetPlayers()) do
			if player.Character then
				table.insert(filterDescendantsInstances, player.Character)
			end
		end

		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		raycastParams.FilterDescendantsInstances = filterDescendantsInstances

		local vector3 = Vector3.new(p50.X, p49.Y, p50.Z)

		for _, v in ipairs({
			-1.5,
			0.5
		}) do
			local v197 = p49 + Vector3.new(0, v, 0)
			local v198 = vector3 + Vector3.new(0, v, 0) - v197

			if v198.Magnitude > 0.5 then
				local hit = workspace:Raycast(v197, v198, raycastParams)

				if hit and hit.Instance.CanCollide then
					return false
				end
			end
		end

		return true
	end
end

t26.sidestep = function()
	local v200 = v51()

	if not v200 then
		return
	end

	local v201 = v200.CFrame.RightVector * (math.random() < 0.5 and -1 or 1)

	t26.moveOnce(v200.Position + v60(v201 * 5 + -v200.CFrame.LookVector * 3), 1.5, 0.8, function()
		return true
	end)
end

do
	local s1 = "to"

	local function v203(p51, p52, p53, p54)
		local v204 = p54 or function()
			return true
		end
		local now = os.clock()
		local n6 = 0
		local exitTo

		while true do
			if not t2.alive or not v204() or not (os.clock() - now < p53) then
				exitTo = 1

				break
			end

			local v208 = v51()

			if not v208 then
				exitTo = 2

				break
			end

			if v60(p51 - v208.Position).Magnitude <= p52 then
				exitTo = 3

				break
			end

			n6 += 1

			if n6 > 6 then
				exitTo = 1

				break
			end

			local s2 = "ok"
			local v210, exitTo2, v212, v213, moveOnce, Position, v216

			if n6 ~= 1 or not t26.clear(v208.Position, p51) then
				v210 = t26.path(v208.Position, p51)

				if v210 and #v210 > 1 then
					exitTo2 = nil

					for i = 2, #v210 do
						v212 = v210[i]

						if not v204() or p53 < os.clock() - now then
							exitTo2 = 1

							break
						end

						if v212.Action == Enum.PathWaypointAction.Jump then
							v213 = v58()

							if v213 then
								v213.Jump = true
							end
						end

						moveOnce = t26.moveOnce
						Position = v212.Position
						v216 = i == #v210 and p52 or 2
						s2 = moveOnce(Position, v216, 4, v204)

						if s2 ~= "ok" then
							exitTo2 = 2

							break
						end
					end

					if exitTo2 == 1 then
						exitTo = 6

						break
					end

					if exitTo2 == 2 then
						if s2 == "dead" or s2 == "stopped" then
							exitTo = 7

							break
						end

						if s2 == "stuck" then
							t26.sidestep()
						end

						continue
					end

					if s2 == "dead" or s2 == "stopped" then
						exitTo = 7

						break
					end

					if s2 == "stuck" then
						t26.sidestep()
					end

					continue
				end

				s2 = t26.moveOnce(p51, p52, 4, v204)

				if s2 == "dead" or s2 == "stopped" then
					exitTo = 7

					break
				end

				if s2 == "stuck" then
					t26.sidestep()
				end

				continue
			end

			s2 = t26.moveOnce(p51, p52, p53, v204)

			if s2 ~= "ok" then
				if s2 == "dead" or s2 == "stopped" then
					exitTo = 4

					break
				end

				if s2 == "stuck" then
					t26.sidestep()
				end

				n6 += 1
				v208 = v51()

				if not v208 then
					exitTo = 5

					break
				end

				v210 = t26.path(v208.Position, p51)

				if v210 and #v210 > 1 then
					exitTo2 = nil

					for i = 2, #v210 do
						v212 = v210[i]

						if not v204() or p53 < os.clock() - now then
							exitTo2 = 1

							break
						end

						if v212.Action == Enum.PathWaypointAction.Jump then
							v213 = v58()

							if v213 then
								v213.Jump = true
							end
						end

						moveOnce = t26.moveOnce
						Position = v212.Position
						v216 = i == #v210 and p52 or 2
						s2 = moveOnce(Position, v216, 4, v204)

						if s2 ~= "ok" then
							exitTo2 = 2

							break
						end
					end

					if exitTo2 == 1 then
						exitTo = 6

						break
					end

					if exitTo2 == 2 then
						if s2 == "dead" or s2 == "stopped" then
							exitTo = 7

							break
						end

						if s2 == "stuck" then
							t26.sidestep()
						end

						continue
					end

					if s2 == "dead" or s2 == "stopped" then
						exitTo = 7

						break
					end

					if s2 == "stuck" then
						t26.sidestep()
					end

					continue
				end

				s2 = t26.moveOnce(p51, p52, 4, v204)

				if s2 == "dead" or s2 == "stopped" then
					exitTo = 7

					break
				end

				if s2 == "stuck" then
					t26.sidestep()
				end

				continue
			end

			break
		end

		if exitTo == 1 then
			local v219 = v51()
			local v220 = v219 ~= nil and v60(p51 - v219.Position).Magnitude <= p52

			if v220 then
				t26.stop()
			end

			return v220
		end

		if exitTo == 2 then
			return false
		end

		if exitTo == 3 then
			t26.stop()

			return true
		end

		if exitTo == 4 then
			return false
		end

		if exitTo == 5 then
			return false
		end

		if exitTo == 6 then
			return false
		end

		if exitTo == 7 then
			return false
		end

		t26.stop()

		return true
	end

	t26[s1] = v203
end

local t27

t27 = {
	ground = function(p55)
		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude

		local filterDescendantsInstances = { LocalPlayer.Character }
		local HerdView = workspace:FindFirstChild("HerdView")

		if HerdView then
			table.insert(filterDescendantsInstances, HerdView)
		end

		raycastParams.FilterDescendantsInstances = filterDescendantsInstances
		raycastParams.RespectCanCollide = true

		local hit = workspace:Raycast(p55 + Vector3.new(0, 4, 0), Vector3.new(0, -60, 0), raycastParams)

		return hit and hit.Position or p55
	end,
	stand = function(p56)
		local Character = LocalPlayer.Character
		local v227 = v58()
		local v228 = v51()

		if Character then
			if v227 and v228 and v227.Health > 0 then
				if v227.Sit then
					v227.Sit = false
				end

				local ok = pcall(function()
					Character:PivotTo(p56 + Vector3.new(0, v227.HipHeight + v228.Size.Y / 2, 0))
				end)

				pcall(function()
					v228.AssemblyLinearVelocity = Vector3.zero
				end)

				return ok
			end
		end

		return false
	end,
	to = function(p57, p58, p59, p60)
		if not p57 then
			return false
		end

		if p60 and not p60() then
			return false
		end

		local v230 = v51()

		if not v230 then
			return false
		end

		if v60(p57 - v230.Position).Magnitude <= (p58 or 2) then
			if math.abs(p57.Y - v230.Position.Y) < 10 then
				return true
			end
		end

		local v231 = t27.ground(p57)
		local v232 = v60(p57 - v230.Position)
		local cFrame = v232.Magnitude > 0.1 and CFrame.lookAt(v231, v231 + v232.Unit)

		if not t27.stand(cFrame or CFrame.new(v231) * v230.CFrame.Rotation) then
			return false
		end

		task.wait(0.25)

		return true
	end
}

local t28

do
	t28 = {
		mine = function()
			local Farm = t11.shared("Farm")
			local v236 = Farm

			v236 = v236 and v76(Farm.plotOf, LocalPlayer.UserId)

			if v236 then
				return v236
			end

			local Farms = workspace:FindFirstChild("Farms")
			local children = Farms and Farms:GetChildren() or {}

			for _, child in ipairs(children) do
				if child:GetAttribute("Owner") == LocalPlayer.UserId then
					return child
				end
			end

			return nil
		end,
		area = function()
			local v241 = t28.mine()
			local attribute = v241 and v241:GetAttribute("Area")
			local attribute2 = v241 and v241:GetAttribute("AreaSize")

			if typeof(attribute) == "CFrame" and typeof(attribute2) == "Vector3" then
				return attribute, attribute2
			end

			return nil
		end,
		front = function()
			local Farm = t11.shared("Farm")

			return Farm and v76(Farm.frontOf, LocalPlayer.UserId)
		end
	}
end

do
	t28.spotNear = function(p61)
		local v245, v246 = t28.area()

		if not v245 then
			return nil
		end

		local v247 = v245:PointToObjectSpace(p61)
		local v248 = v246.X / 2 - 3.5
		local v249 = v246.Z / 2 - 3.5
		local v250 = math.clamp(v247.X + (math.random() - 0.5) * 4, -v248, v248)
		local v251 = math.clamp(v247.Z + (math.random() - 0.5) * 4, -v249, v249)

		return v245:PointToWorldSpace(Vector3.new(v250, v246.Y / 2, v251))
	end
end

do
	t28.nextPrice = function()
		local Farm = t11.shared("Farm")
		local Prices = Farm and Farm.Prices

		return Prices and tonumber(Prices[t12.farmLevel() + 1]) or nil
	end
end

local function v254(p62)
	return p62 ~= nil and t12.money() - p62 >= v44(t3.keepMoney, 0)
end

local t29

t29 = {
	raw = nil,
	set = {},
	snap = {},
	unlocked = function()
		local raw = tostring(v43("UnlockedAnimals") or "")

		if raw ~= t29.raw then
			t29.raw = raw

			local set = {}

			for match in raw:gmatch("[^,]+") do
				set[match] = true
			end

			t29.set = set
		end

		return t29.set
	end,
	has = function(p63)
		return t29.unlocked()[p63] == true
	end
}

do
	t29.count = function()
		local n7 = 0

		for _ in pairs(t29.unlocked()) do
			n7 += 1
		end

		t13.table = t13.table or t13.build()

		local n8 = 0
		local table_ = t13.table

		table_ = table_ or {}

		for _, v in pairs(table_) do
			if v.tier ~= "Scaled" and v.stage ~= "Event" then
				n8 += 1
			end
		end

		if n8 == 0 then
			n8 = #t13.names()
		end

		return n7, n8
	end
end

local t30

t30 = {
	current = function()
		local Weather = t11.shared("Weather")
		local v267 = Weather and v76(Weather.current)

		if type(v267) == "table" then
			return v267
		end

		return nil
	end,
	golden = function()
		local v268 = t30.current()

		return v268 ~= nil and v268.Mutation ~= nil
	end,
	text = function()
		local v269 = t30.current()
		local serverTimeNow = workspace:GetServerTimeNow()

		if v269 then
			return tostring(v269.Name) .. (v269.Says and " (" .. v269.Says .. ")" or "") .. (v269.Until and "  |  " .. v46(v269.Until - serverTimeNow) .. " left" or "")
		end

		local Weather = t11.shared("Weather")
		local v272 = Weather and tonumber(v76(Weather.nextStart))

		if v272 then
			return "Clear  |  Next in " .. v46(v272 - serverTimeNow)
		end

		return "Clear  |  Next in about " .. v46(1800 - serverTimeNow % 1800)
	end,
	event = function()
		return ReplicatedStorage:GetAttribute("WorldEventActive") == true
	end,
	rift = function()
		local serverTimeNow = workspace:GetServerTimeNow()
		local attribute = ReplicatedStorage:GetAttribute("GoldMineRiftForce")

		if type(attribute) == "number" and serverTimeNow < math.abs(attribute) then
			return attribute > 0, math.abs(attribute)
		end

		local Shared = ReplicatedStorage:FindFirstChild("Shared")
		local GoldMine = Shared and Shared:FindFirstChild("GoldMine")
		local v277 = v66("s:GoldMineConfig", GoldMine and GoldMine:FindFirstChild("Config"))
		local Rift = type(v277) == "table" and type(v277.Rift) == "table" and v277.Rift or {}
		local v279 = v44(Rift.Every, 1800)
		local v280 = v44(Rift.Open, 300)
		local v281 = v44(Rift.At, 0)
		local v282 = math.floor((serverTimeNow - v281) / v279) * v279 + v281

		if serverTimeNow < v282 + v280 then
			return true, v282 + v280
		end

		return false, v282 + v279
	end,
	sleigh = function()
		local serverTimeNow = workspace:GetServerTimeNow()

		local function v284(p64)
			local attribute = ReplicatedStorage:GetAttribute(p64)

			return type(attribute) == "number" and attribute or nil
		end

		local SleighRunEventAt = v284("SleighRunEventAt")
		local SleighRunEventEnd = v284("SleighRunEventEnd")
		local SleighRunPortalForce = v284("SleighRunPortalForce")

		if SleighRunPortalForce then
			if serverTimeNow < math.abs(SleighRunPortalForce) then
				return SleighRunPortalForce > 0, math.abs(SleighRunPortalForce)
			end
		end

		if not SleighRunEventAt or not SleighRunEventEnd then
			return false, nil
		end

		if serverTimeNow < SleighRunEventAt then
			return false, SleighRunEventAt
		end

		if serverTimeNow < SleighRunEventEnd then
			return true, SleighRunEventEnd
		end

		local v289 = SleighRunEventEnd + 480
		local v290 = math.floor((serverTimeNow - 900) / 1800) * 1800 + 900

		if v289 <= v290 and serverTimeNow < v290 + 300 then
			return true, v290 + 300
		end

		local v291 = v290 + 1800

		if v291 < v289 then
			v291 = math.ceil((v289 - 900) / 1800) * 1800 + 900
		end

		return false, v291
	end,
	sleighText = function()
		local v292, v293 = t30.sleigh()

		if not v293 then
			return "Not scheduled right now"
		end

		local v294 = math.max(0, math.floor(v293 - workspace:GetServerTimeNow()))
		local v295 = string.format("%d:%02d", math.floor(v294 / 60), v294 % 60)

		return v292 and "OPEN NOW  |  closes in " .. v295 or "Closed  |  opens in " .. v295
	end,
	riftText = function()
		local v296, v297 = t30.rift()
		local v298 = math.max(0, math.floor(v297 - workspace:GetServerTimeNow()))
		local v299 = string.format("%d:%02d", math.floor(v298 / 60), v298 % 60)

		return v296 and "OPEN NOW  |  closes in " .. v299 or "Closed  |  opens in " .. v299
	end
}

local t31 = {
	equipped = function()
		local t32 = {}

		for _, v in ipairs(t24.pets()) do
			if v.Equipped then
				table.insert(t32, v)
			end
		end

		return t32
	end,
	full = function()
		return t24.equippedCount() >= t24.maxEquipped()
	end
}

do
	t31.weakest = function()
		local v304

		for _, v in ipairs(t31.equipped()) do
			if v304 then
				if not (v44(v.Cash, 0) < v44(v304.Cash, 0)) then
					continue
				end
			end

			v304 = v
		end

		return v304
	end
end

do
	t31.strongest = function(p65)
		local v307
		local v308 = p65 or t24.pets()

		for _, v in ipairs(v308) do
			if v307 then
				local v311 = v44(v.Cash, 0)

				if not (v44(v307.Cash, 0) < v311) then
					continue
				end
			end

			v307 = v
		end

		return v307
	end
end

t31.label = function(p66)
	if not p66 then
		return "None"
	end

	local v312 = t13.of(tostring(p66.Animal))

	return (p66.Mutation and p66.Mutation .. " " or "") .. (v163(p66) > 1 and v53(v163(p66)) .. "x " or "") .. v312.shown .. " [" .. v312.tier .. "]  $" .. v53(v44(p66.Cash, 0)) .. "/s"
end

local t33 = {
	raw = nil,
	list = {},
	passData = function()
		local ChristmasPass = v43("ChristmasPass")

		if type(ChristmasPass) ~= "string" or ChristmasPass == "" then
			return nil
		end

		local ok, result = pcall(HttpService.JSONDecode, HttpService, ChristmasPass)

		return ok and type(result) == "table" and result or nil
	end
}

do
	t33.all = function()
		local DailyQuests = v43("DailyQuests")

		if DailyQuests ~= nil and DailyQuests ~= "" then
			if DailyQuests ~= t33.raw then
				t33.raw = DailyQuests

				local v318 = DailyQuests

				if type(DailyQuests) == "string" then
					local ok, result = pcall(HttpService.JSONDecode, HttpService, DailyQuests)

					v318 = ok and result or nil
				end

				local list = {}

				local function v322(p67, p68)
					if type(p67) == "table" then
						if not (p68 > 3) then
							if type(p67.Id) ~= "string" then
								for _, v in pairs(p67) do
									v322(v, p68 + 1)
								end

								return
							end

							table.insert(list, p67)

							return
						end
					end
				end

				v322(v318, 0)
				t33.list = list

				return list
			end

			return t33.list
		end

		local ChristmasPass = v43("ChristmasPass")

		if ChristmasPass == t33.raw then
			return t33.list
		end

		t33.raw = ChristmasPass

		local v326 = t33.passData()
		local list = {}

		if v326 then
			local ipairs_ = ipairs
			local Slots = type(v326.Daily) == "table" and v326.Daily.Slots

			Slots = Slots or nil

			local t34 = {
				Slots,
				v326.Slots
			}

			for _, v in ipairs_(t34) do
				local ipairs_2 = ipairs
				local v335 = type(v) == "table" and v or {}

				for _, v2 in ipairs_2(v335) do
					if type(v2) == "table" and type(v2.Id) == "string" then
						table.insert(list, v2)
					end
				end
			end
		end

		t33.list = list

		return list
	end
end

do
	t33.progress = function(p69)
		for _, v in ipairs({
			"Got",
			"Progress",
			"Count",
			"Have",
			"Done",
			"Value",
			"N"
		}) do
			if type(p69[v]) == "number" then
				return p69[v]
			end
		end

		return nil
	end
end

do
	t33.finished = function(p70)
		if p70.Claimed ~= true then
			if p70.Complete ~= true and p70.Completed ~= true then
				local v340 = t33.progress(p70)
				local v341 = tonumber(p70.Goal)

				return v340 ~= nil and v341 ~= nil and v340 >= v341
			end
		end

		return true
	end
end

t33.stageIndex = function(p71)
	if type(p71) == "number" then
		return p71
	end

	if p71 == nil then
		return nil
	end

	t13.table = t13.table or t13.build()

	local v342 = table.find(t13.stageOrder or {}, p71)

	if v342 then
		return v342
	end

	for _, v in ipairs(t13.names()) do
		local v345 = t13.of(v)

		if v345.stage ~= p71 then
			continue
		end

		if v345.stageIndex then
			return v345.stageIndex
		end
	end

	return nil
end
t33.helps = function(p72)
	local v346 = t13.of(p72)

	for _, v in ipairs(t33.all()) do
		if not t33.finished(v) then
			if v.Id == "Target" then
				if v.Animal == p72 then
					return true
				end
			end

			if v.Id == "Tier" and v.Tier then
				local v349 = table.find(t8, v346.tier) or 0

				if (table.find(t8, v.Tier) or math.huge) <= v349 then
					return true
				end
			end

			if v.Id ~= "Kinds" or not v.Stage then
				continue
			end

			local v350 = t33.stageIndex(v.Stage)
			local stageIndex = v346.stageIndex or t33.stageIndex(v346.stage)

			if not v350 or not stageIndex or not (v350 <= stageIndex) then
				continue
			end

			if not table.find(v.Seen or {}, p72) then
				return true
			end
		end
	end

	return false
end
t33.text = function(p73)
	local Quests = t11.shared("Quests")
	local v353 = Quests and v76(Quests.words, p73, v53)
	local t35 = {}
	local v355, v356

	if type(v353) == "table" then
		for _, v in ipairs(v353) do
			if type(v) == "table" and type(v[1]) == "string" then
				table.insert(t35, v[1])
			end
		end

		v355 = #t35 > 0 and table.concat(t35) or tostring(p73.Id)
		v356 = t33.progress(p73)

		if v356 and p73.Goal then
			v355 ..= "  (" .. v53(v356) .. " / " .. v53(p73.Goal) .. ")"
		end
	else
		v355 = #t35 > 0 and table.concat(t35) or tostring(p73.Id)
		v356 = t33.progress(p73)

		if v356 and p73.Goal then
			v355 ..= "  (" .. v53(v356) .. " / " .. v53(p73.Goal) .. ")"
		end
	end

	if t33.finished(p73) then
		v355 ..= "  Done"
	end

	return v355
end

local t36

t36 = {
	ghosts = setmetatable({}, {
		__mode = "k"
	}),
	skip = setmetatable({}, {
		__mode = "k"
	}),
	shots = setmetatable({}, {
		__mode = "k"
	}),
	far = setmetatable({}, {
		__mode = "k"
	}),
	cache = nil,
	cacheAt = 0,
	list = function()
		if t36.cache and os.clock() - t36.cacheAt < 0.15 then
			local t37 = {}

			for _, v in ipairs(t36.cache) do
				if v.model.Parent and v.part.Parent then
					table.insert(t37, v)
				end
			end

			return t37
		end

		local cache = {}
		local HerdView = workspace:FindFirstChild("HerdView")
		local children = HerdView and HerdView:GetChildren() or {}

		for _, child in ipairs(children) do
			if child:IsA("Model") and child:GetAttribute("HerdId") and not t36.ghosts[child] then
				local Hitbox = child:FindFirstChild("Hitbox") or child.PrimaryPart or child:FindFirstChildWhichIsA("BasePart")

				if Hitbox then
					table.insert(cache, {
						model = child,
						part = Hitbox,
						name = child.Name,
						id = child:GetAttribute("HerdId")
					})
				end
			end
		end

		local now = os.clock()

		t36.cache = cache
		t36.cacheAt = now

		return cache
	end,
	edgeAt = 0,
	edgeZ = nil
}

do
	t36.manualEdge = function()
		local v370
		local v371, v372, v373 = ipairs(CollectionService:GetTagged("ScopeZone"))
		local v374 = geniter(v371, v372, v373)

		while true do
			local v375 = table.pack(v374())

			if v375[1] then
				local v376 = v375[3]

				if v376:IsA("BasePart") and v376:IsDescendantOf(workspace) then
					v370 = v376

					break
				end
			else
				break
			end
		end

		if not v370 then
			return nil
		end

		local attribute = v370:GetAttribute("ScopeFacing")

		if typeof(attribute) ~= "Vector3" then
			attribute = v370.CFrame.LookVector
		end

		local vector3 = Vector3.new(attribute.X, 0, attribute.Z)
		local Z = (v370.Position + (vector3.Magnitude > 0.001 and vector3.Unit or Vector3.new(0, 0, 1)) * ((math.max(t12.zoom(), 1) - 1) * 20 + 100)).Z
		local Stages = workspace:FindFirstChild("Stages")
		local n9 = 0
		local v382, v383, v384 = ipairs(Stages and Stages:GetChildren() or {})

		for _, v in v382, v383, v384 do
			local attribute2 = v:GetAttribute("StartZ")
			local attribute3 = v:GetAttribute("EndZ")

			if typeof(attribute2) == "number" and typeof(attribute3) == "number" and v:GetAttribute("Fogged") ~= true then
				n9 = math.max(n9, attribute2, attribute3)
			end
		end

		if n9 > 0 then
			Z = math.min(Z, n9)
		end

		return Z
	end
end

do
	t36.edge = function()
		if os.clock() - t36.edgeAt < 0.5 then
			return t36.edgeZ
		end

		t36.edgeAt = os.clock()

		local ScopeReach = t11.shared("ScopeReach")
		local ok, result, edgeZ

		if ScopeReach then
			local v393

			if type(ScopeReach.edge) ~= "function" then
				ok, result = pcall(t36.manualEdge)
				v393 = ok and result or nil
				edgeZ = v393
			elseif type(ScopeReach.zoomOf) == "function" then
				local ok2, result2 = pcall(function()
					return ScopeReach.edge(ScopeReach.zoomOf(LocalPlayer))
				end)

				edgeZ = ok2 and tonumber(result2) or nil

				if not edgeZ then
					ok, result = pcall(t36.manualEdge)
					v393 = ok and result or nil
					edgeZ = v393
				end
			else
				ok, result = pcall(t36.manualEdge)
				v393 = ok and result or nil
				edgeZ = v393
			end
		else
			ok, result = pcall(t36.manualEdge)
			edgeZ = ok and result or nil
		end

		t36.edgeZ = edgeZ

		return edgeZ
	end
end

do
	t36.range = function()
		local v396 = tonumber(t12.reachStage())

		if v396 then
			return v396
		end

		local ScopeReach = t11.shared("ScopeReach")

		if not ScopeReach then
			return nil
		end

		if type(ScopeReach.stage) == "function" and type(ScopeReach.zoomOf) == "function" then
			local ok, _, result2 = pcall(function()
				return ScopeReach.stage(ScopeReach.zoomOf(LocalPlayer))
			end)

			if ok and tonumber(result2) then
				return tonumber(result2)
			end
		end

		return nil
	end
end

do
	t36.stageOk = function(p74)
		local v401 = t36.range()

		if not v401 then
			return true
		end

		local v402 = t13.of(p74)

		if v402.tier == "Event" or v402.tier == "Scaled" then
			return true
		end

		local v403 = t13.spawnStage(p74)

		if v403 then
			return v403 <= v401
		end

		return next(t13.tierStages()) == nil
	end
end

t36.tierOk = function(p75)
	local v404 = t36.range()

	if not v404 then
		return true
	end

	local v405 = t13.tierStages()

	if next(v405) == nil then
		return true
	end

	local v406 = v405[p75]

	return v406 ~= nil and v406 <= v404
end

do
	t36.inReach = function(p76)
		if t36.far[p76.model] and os.clock() < t36.far[p76.model] then
			return false
		end

		local v407 = t36.edge()
		local ReachWall = workspace:FindFirstChild("ReachWall")

		if ReachWall then
			if ReachWall:IsA("BasePart") then
				v407 = math.min(v407 or math.huge, ReachWall.Position.Z)
			end
		end

		if v407 then
			if v407 ~= math.huge then
				local ok, result = pcall(p76.model.GetPivot, p76.model)

				return (ok and result.Position.Z or p76.part.Position.Z) < v407 - 3 and p76.part.Position.Z < v407 - 3
			end
		end

		return t36.stageOk(p76.name)
	end
end

t36.missingWanted = function(p77)
	return v32("missingAlways") and t29.raw ~= nil and t29.raw ~= "" and not t29.has(p77.name) and t13.of(p77.name).known
end
t36.allowed = function(p78)
	if t36.missingWanted(p78) then
		return true
	end

	local v411 = t13.of(p78.name)
	local snipeTiers = t3.snipeTiers or {}

	if not (next(snipeTiers) == nil or snipeTiers[v411.tier]) then
		return false
	end

	local snipeNames = t3.snipeNames or {}

	if next(snipeNames) ~= nil and not snipeNames[p78.name] and not snipeNames[v411.shown] then
		return false
	end

	if v44(t3.minCash, 0) > 0 and v411.cash < v44(t3.minCash, 0) then
		return false
	end

	if v32("betterThanPen") and t31.full() then
		local v414 = t31.weakest()

		if v414 and v411.cash <= v44(v414.Cash, 0) then
			return false
		end
	end

	return true
end
t36.origin = function()
	return workspace.CurrentCamera and workspace.CurrentCamera.CFrame.Position or v51() and v51().Position or Vector3.zero
end
t36.score = function(p79, p80)
	local v415 = t13.of(p79.name)

	if v32("mysteryFirst") and v415.tier == "Mystery" then
		return math.huge
	end

	local n10 = 0

	if (v32("missingFirst") or v32("missingAlways")) and not t29.has(p79.name) then
		n10 = 1e290
	end

	if v32("questFirst") and t33.helps(p79.name) then
		n10 = math.max(n10, 1e280)
	end

	return t36.baseScore(p79, p80, v415) + n10
end

do
	t36.baseScore = function(p81, p82, p83)
		local snipeMode = t3.snipeMode or "Highest Value First"

		if snipeMode == "Rarest First" then
			return p83.rank * 1000000 - p82 / 10000
		end

		if snipeMode == "Closest First" then
			return -p82
		end

		return p83.cash * 1000 - p82 / 10000
	end
end

t36.pick = function(p84, p85)
	local v418 = t36.origin()
	local v419
	local v420

	for _, v in ipairs(t36.list()) do
		if v.model ~= p84 and (not t36.skip[v.model] or not (os.clock() < t36.skip[v.model])) and (p85 or t36.allowed(v)) and t36.inReach(v) then
			local v423 = t36.score(v, (v.part.Position - v418).Magnitude)

			if not v419 or v420 < v423 then
				v419 = v
				v420 = v423
			end
		end
	end

	return v419, v420
end
t36.rangeIndex = function()
	return t36.range()
end
t36.stageName = function(p86)
	t13.table = t13.table or t13.build()

	return t13.stageOrder and t13.stageOrder[p86] or nil
end
t36.reachableName = function(p87)
	return t36.stageOk(p87)
end
t36.why = function()
	local v424 = t36.list()

	if #v424 == 0 then
		return "No animals in view yet"
	end

	local n11 = 0
	local n12 = 0

	for _, v in ipairs(v424) do
		if t36.allowed(v) then
			if not t36.inReach(v) then
				n11 += 1
			elseif t36.skip[v.model] and os.clock() < t36.skip[v.model] then
				n12 += 1
			end
		end
	end

	local snipeNames = t3.snipeNames or {}

	if next(snipeNames) ~= nil then
		local t38 = {}

		for k in pairs(snipeNames) do
			if not t36.reachableName(k) then
				table.insert(t38, t13.of(k).shown)
			end
		end

		local v432 = true

		for k in pairs(snipeNames) do
			if t36.reachableName(k) then
				v432 = false

				break
			end
		end

		if v432 and #t38 > 0 then
			local v434 = t36.rangeIndex()
			local v435 = v434 and t36.stageName(v434)

			return "Every animal you picked is beyond your range" .. (v435 and " (" .. v435 .. ")" or "") .. ". Pick closer animals, train scope, or turn on Snipe Anything In Range"
		end
	end

	if not (n11 > 0) then
		if n12 > 0 then
			return "Retrying " .. n12 .. " animal" .. (n12 == 1 and "" or "s") .. " that dodged shots"
		end

		return "No animals in range match your filters"
	end

	local v436 = n11 == 1 and ""

	return n11 .. " animal" .. (v436 or "s") .. " match your filters but are out of range"
end
t36.checkPicks = function(p88, p89)
	local t39 = {}
	local t40 = {}
	local n13 = 0
	local n14 = 0

	if not t36.range() then
		return t39, t40, 1, 1
	end

	local v441 = p88 or {}

	for k in pairs(v441) do
		if t36.stageOk(k) then
			n13 += 1
		else
			local v443 = t13.of(k)

			table.insert(t39, v443.shown .. (v443.stage and " (" .. tostring(v443.stage) .. ")" or ""))
		end
	end

	local v444 = t13.names()
	local t41 = {}
	local v446 = p89 or {}

	for k in pairs(v446) do
		if k ~= "Event" then
			if t36.tierOk(k) then
				n14 += 1
			elseif #v444 > 0 then
				local v448 = t13.tierStages()[k]
				local v449 = v448 and t36.stageName(v448)

				table.insert(t40, k .. (v449 and " (first in " .. v449 .. ", area " .. v448 .. ")" or " (never spawns naturally)"))
			end
		elseif t30.event() then
			n14 += 1
		else
			table.insert(t41, k)
		end
	end

	table.sort(t39)
	table.sort(t40, function(p90, p91)
		local v450 = t8
		local match = p90:match("^(%S+)")
		local v452 = table.find(v450, match) or 0
		local v453 = t8
		local match2 = p91:match("^(%S+)")

		return v452 < (table.find(v453, match2) or 0)
	end)

	return t39, t40, n13, n14, t41
end

do
	t36.picksText = function()
		local snipeNames = t3.snipeNames or {}
		local snipeTiers = t3.snipeTiers or {}

		if next(snipeNames) == nil then
			if next(snipeTiers) == nil then
				return "Any animal in range"
			end
		end

		local v457, v458, v459, v460, v461 = t36.checkPicks(snipeNames, snipeTiers)
		local t42 = {}

		if next(snipeTiers) ~= nil then
			local insert = table.insert
			local v464 = t42
			local v465 = v460 == 1 and "y"

			insert(v464, v460 .. " rarit" .. (v465 or "ies") .. " in range")
		end

		if next(snipeNames) ~= nil then
			table.insert(t42, v459 .. " animal" .. (v459 == 1 and "" or "s") .. " in range")
		end

		local v466 = #v457 + #v458

		if v466 > 0 then
			table.insert(t42, v466 .. " out of range")
		end

		if #v461 > 0 then
			table.insert(t42, "Event waits for a world event")
		end

		return table.concat(t42, "  |  ")
	end
end

do
	t36.allFar = function()
		if v32("missingAlways") then
			return false
		end

		if t36.farAt then
			if os.clock() - t36.farAt < 1 then
				return t36.farRes
			end
		end

		local now = os.clock()
		local v468 = t36.allFarRaw()

		t36.farAt = now
		t36.farRes = v468

		return t36.farRes
	end
end

t36.allFarRaw = function()
	local snipeNames = t3.snipeNames or {}
	local snipeTiers = t3.snipeTiers or {}
	local v471 = next(snipeNames) ~= nil
	local v472 = next(snipeTiers) ~= nil

	if not v471 and not v472 then
		return false
	end

	local v473, v474, v475, v476, v477 = t36.checkPicks(snipeNames, snipeTiers)

	if v471 and v475 == 0 and #v473 > 0 then
		return true
	end

	if v472 and v476 == 0 and #v474 + #v477 > 0 then
		return true
	end

	return false
end
t36.rangeText = function()
	local v478 = t36.range()
	local v479 = v478 and t36.stageName(v478)

	return v479 and v479 .. " (area " .. v478 .. ")" or v478 and "area " .. v478 or "your current area"
end

do
	local function matching()
		local n15 = 0
		local n16 = 0
		local n17 = 0

		for _, v in ipairs(t36.list()) do
			n15 += 1

			if t36.inReach(v) then
				n17 += 1

				if t36.allowed(v) then
					n16 += 1
				end
			end
		end

		return n15, n17, n16
	end

	t36.matching = matching
end

do
	t36.best = function(p92)
		local v486
		local v487

		for _, v in ipairs(t36.list()) do
			if not p92 or t36.allowed(v) and t36.inReach(v) then
				local cash = t13.of(v.name).cash

				if v486 and not (v487 < cash) then
					continue
				end

				v486 = v
				v487 = cash
			end
		end

		return v486
	end
end

do
	t36.label = function(p93)
		local v491 = t13.of(p93.name)
		local v492 = t29.raw ~= nil and t29.raw ~= "" and not t29.has(p93.name) and "NEW " or ""
		local shown = v491.shown
		local tier = v491.tier
		local v495 = v491.cash > 0 and "  $" .. v53(v491.cash) .. "/s"

		return v492 .. shown .. "  [" .. tier .. "]" .. (v495 or "")
	end
end

t36.maxEdge = function()
	local ScopeReach = t11.shared("ScopeReach")

	if not ScopeReach or type(ScopeReach.edge) ~= "function" or type(ScopeReach.maxZoomOf) ~= "function" then
		return nil
	end

	local ok, result = pcall(function()
		return ScopeReach.edge(ScopeReach.maxZoomOf(LocalPlayer))
	end)
	local v499 = ok and tonumber(result) or nil

	return v499
end

do
	t36.wantedBeyond = function()
		local v500 = t36.edge()
		local v501 = t36.maxEdge()

		if not v500 or not v501 or v501 <= v500 + 1 then
			return false
		end

		for _, v in ipairs(t36.list()) do
			local Z = v.part.Position.Z

			if v500 - 3 <= Z and Z < v501 - 3 and t36.allowed(v) then
				return true
			end
		end

		return false
	end
end

t36.valid = function(p94)
	local v505 = p94 ~= nil and p94.model.Parent ~= nil

	v505 = v505 and p94.part.Parent ~= nil

	if v505 then
		v505 = not (t36.skip[p94.model] and os.clock() < t36.skip[p94.model])
	end

	return v505 and t36.allowed(p94) and t36.inReach(p94)
end

do
	t29.missing = function(p95)
		if t29.raw == nil or t29.raw == "" then
			t29.unlocked()
		end

		if t29.raw == nil or t29.raw == "" then
			return {}
		end

		local v506 = p95 and t36.range() or nil
		local t43 = {}
		local v508 = t13.rawIndex() or {}

		for _, v in ipairs(v508) do
			if not (type(v) ~= "table" or type(v.name) ~= "string" or t29.has(v.name)) then
				local v511 = t13.of(v.name)
				local v512 = t13.spawnStage(v.name)

				if v512 and v511.tier ~= "Event" and v511.tier ~= "Scaled" and (not v506 or v512 <= v506) then
					table.insert(t43, {
						name = v.name,
						shown = v511.shown,
						tier = v511.tier,
						stage = v512,
						rank = v511.rank
					})
				end
			end
		end

		table.sort(t43, function(p96, p97)
			if p96.stage == p97.stage then
				return p96.rank < p97.rank
			end

			return p96.stage < p97.stage
		end)

		return t43
	end
end

do
	t29.missingText = function()
		local v513 = t29.missing(true)

		if #v513 == 0 then
			return t36.range() and "Nothing missing inside your range" or "Checking..."
		end

		local t44 = {}
		local v515 = math.min(#v513, 12)

		for i = 1, v515 do
			local v517 = v513[i]

			table.insert(t44, v517.shown .. "  [" .. v517.tier .. ", area " .. v517.stage .. "]")
		end

		if v515 < #v513 then
			table.insert(t44, "and " .. #v513 - v515 .. " more")
		end

		return #v513 .. " missing in your range\n" .. table.concat(t44, "\n")
	end
end

local t45 = {
	target = nil,
	bound = false
}

do
	t45.step = function()
		local target = t45.target

		if target then
			if target.part.Parent then
				if not v32("autoSnipe") and not v32("frostMoths") then
					if not v32("autoMine") then
						return
					end
				end

				local Scope = t11.client("Scope")

				if not Scope or not v76(Scope.isActive) then
					return
				end

				local CurrentCamera = workspace.CurrentCamera

				if not CurrentCamera then
					return
				end

				CurrentCamera.CFrame = CFrame.lookAt(CurrentCamera.CFrame.Position, target.part.Position)

				return
			end
		end
	end
end

do
	t45.bind = function()
		if t45.bound then
			return
		end

		t45.bound = true
		pcall(function()
			RunService:BindToRenderStep("NEOX_SFA_Aim", Enum.RenderPriority.Last.Value, function()
				pcall(t45.step)
			end)
		end)
	end
end

t45.unbind = function()
	t45.target = nil

	if t45.bound then
		t45.bound = false
		pcall(function()
			RunService:UnbindFromRenderStep("NEOX_SFA_Aim")
		end)
	end
end

do
	t45.onTarget = function()
		if not workspace.CurrentCamera then
			return false
		end

		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Include
		raycastParams.FilterDescendantsInstances = { workspace:FindFirstChild("HerdView") }

		local hit = workspace:Raycast(workspace.CurrentCamera.CFrame.Position, workspace.CurrentCamera.CFrame.LookVector * 4000, raycastParams)

		if not hit then
			return false
		end

		local Model = hit.Instance:FindFirstAncestorWhichIsA("Model")

		return Model ~= nil and Model:GetAttribute("HerdId") ~= nil
	end
end

t45.blocker = function(p98)
	local HerdView = workspace:FindFirstChild("HerdView")

	if not workspace.CurrentCamera or not HerdView or not p98 or not p98.part.Parent then
		return nil
	end

	local filterDescendantsInstances = { HerdView }

	for _, v in ipairs(CollectionService:GetTagged("ShotTarget")) do
		if v:IsA("BasePart") then
			table.insert(filterDescendantsInstances, v)
		end
	end

	local raycastParams = RaycastParams.new()

	raycastParams.FilterType = Enum.RaycastFilterType.Include
	raycastParams.FilterDescendantsInstances = filterDescendantsInstances

	local Position = workspace.CurrentCamera.CFrame.Position
	local v531 = p98.part.Position - Position

	if v531.Magnitude < 1 then
		return nil
	end

	local hit = workspace:Raycast(Position, v531.Unit * math.min(v531.Magnitude + 30, 4000), raycastParams)

	if not hit then
		return nil
	end

	if hit.Instance:IsDescendantOf(p98.model) then
		return nil
	end

	local Model = hit.Instance:FindFirstAncestorWhichIsA("Model")

	if Model and Model:GetAttribute("HerdId") then
		return Model
	end

	if CollectionService:HasTag(hit.Instance, "ShotTarget") then
		return hit.Instance
	end

	return nil
end

local t46

do
	t46 = {
		held = false,
		rand = function(p99, p100)
			return p99 + math.random() * (p100 - p99)
		end,
		blockedAt = function(p101, p102, p103)
			local v535 = p102 - GuiService:GetGuiInset().Y
			local u536 = false
			local t47 = {
				LocalPlayer:FindFirstChildOfClass("PlayerGui"),
				game:GetService("CoreGui")
			}

			if type(gethui) == "function" then
				local ok, result = pcall(gethui)

				if ok and typeof(result) == "Instance" and result ~= t47[2] then
					table.insert(t47, result)
				end
			end

			for _, v in ipairs(t47) do
				pcall(function()
					local guiObjectsAtPosition = v.GetGuiObjectsAtPosition and v:GetGuiObjectsAtPosition(p101, v535)

					guiObjectsAtPosition = guiObjectsAtPosition or {}

					for _, v2 in ipairs(guiObjectsAtPosition) do
						local ScreenGui = v2:FindFirstAncestorWhichIsA("ScreenGui")
						local Name = ScreenGui and ScreenGui.Name or ""
						local isGuiButton = v2:IsA("GuiButton") or v2:IsA("TextBox") or v2.Active

						if v2.Visible and isGuiButton and Name ~= "Scope" and (not p103 or Name ~= "Hunt" or v2.Name ~= "Fire") then
							u536 = true
						end
					end
				end)

				if u536 then
					break
				end
			end

			return u536
		end
	}
end

do
	t46.freeSpot = function()
		local ViewportSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)

		for _, v in ipairs({
			{
				0.5,
				0.5
			},
			{
				0.5,
				0.62
			},
			{
				0.5,
				0.38
			},
			{
				0.5,
				0.18
			},
			{
				0.5,
				0.86
			},
			{
				0.12,
				0.5
			},
			{
				0.88,
				0.5
			},
			{
				0.1,
				0.2
			},
			{
				0.9,
				0.2
			},
			{
				0.1,
				0.85
			},
			{
				0.9,
				0.85
			}
		}) do
			local v551 = ViewportSize.X * v[1] + t46.rand(-6, 6)
			local v552 = ViewportSize.Y * v[2] + t46.rand(-6, 6)

			if not t46.blockedAt(v551, v552, true) then
				return Vector2.new(v551, v552)
			end
		end

		return nil
	end
end

t46.click = function(p104)
	if t46.held then
		return false
	end

	t46.held = true

	local v553 = false

	if VirtualInputManager then
		v553 = pcall(function()
			VirtualInputManager:SendMouseButtonEvent(p104.X, p104.Y, 0, true, game, 0)
		end)
		task.wait(t46.rand(0.035, 0.09))
		pcall(function()
			VirtualInputManager:SendMouseButtonEvent(p104.X, p104.Y, 0, false, game, 0)
		end)
	elseif type(mouse1click) == "function" then
		if type(mousemoveabs) == "function" then
			pcall(mousemoveabs, p104.X, p104.Y)
		end

		v553 = pcall(mouse1click)
	end

	t46.held = false

	return v553
end

local function v554()
	if not VirtualInputManager then
		if type(mouse1click) ~= "function" then
			return false, "Your executor can't send mouse clicks (VirtualInputManager is missing)"
		end
	end

	if UserInputService:GetFocusedTextBox() then
		return false, "A text box is focused, click off it so the gun can shoot"
	end

	local v555 = t46.freeSpot()

	if not v555 then
		return false, "A menu is covering your screen, move or hide it (RightControl)"
	end

	if t46.click(v555) then
		return true
	end

	return false, "Could not click"
end

local t48

t48 = {
	holding = false,
	bound = false,
	burstUntil = 0,
	restUntil = 0,
	note = "Waiting",
	shots = 0,
	cfg = function()
		local Shared = ReplicatedStorage:FindFirstChild("Shared")
		local Events = Shared and Shared:FindFirstChild("Events")
		local GoblinKing = Events and Events:FindFirstChild("GoblinKing")

		return v66("s:GoblinKingConfig", GoblinKing and GoblinKing:FindFirstChild("Config"))
	end,
	state = function()
		local v560 = t48.cfg()
		local attribute = ReplicatedStorage:GetAttribute(type(v560) == "table" and v560.StateAttr or "GoblinKingState")

		return type(attribute) == "string" and attribute or ""
	end,
	fighting = function()
		local v562 = t48.state()

		return v562 == "Armor" or v562 == "Rage"
	end,
	coming = function()
		local v563 = t48.state()

		return v563 ~= "" and v563 ~= "Done"
	end,
	king = function()
		local GoblinKingClient = workspace:FindFirstChild("GoblinKingClient")
		local GoblinKing = GoblinKingClient and GoblinKingClient:FindFirstChild("GoblinKing")

		return GoblinKing and GoblinKing:IsA("Model") and GoblinKing or nil
	end,
	inHub = function()
		local v566 = v51()

		if not v566 then
			return false
		end

		local v567 = t48.cfg()
		local Position

		if type(v567) == "table" and type(v567.inHub) == "function" then
			local ok, result = pcall(v567.inHub, v566.Position)

			if ok then
				return result == true
			end

			Position = v566.Position
		else
			Position = v566.Position
		end

		return Position.X >= -130 and Position.X <= 130 and Position.Z >= -120 and Position.Z <= 29
	end,
	aimPoint = function()
		local v571 = t48.king()

		if not v571 then
			return nil
		end

		local ok, result, result2 = pcall(v571.GetBoundingBox, v571)

		if ok then
			return result.Position + Vector3.new(0, result2.Y * 0.12, 0)
		end

		return nil
	end,
	aim = function()
		if not t48.holding then
			return
		end

		local v575 = t48.aimPoint()

		if v575 and workspace.CurrentCamera then
			workspace.CurrentCamera.CFrame = CFrame.lookAt(workspace.CurrentCamera.CFrame.Position, v575)
		end
	end,
	bind = function()
		if t48.bound then
			return
		end

		t48.bound = true
		pcall(function()
			RunService:BindToRenderStep("NEOX_SFA_Goblin", Enum.RenderPriority.Last.Value, function()
				pcall(t48.aim)
			end)
		end)
	end,
	release = function()
		if t48.holding then
			t48.holding = false

			local pos = t48.pos

			if VirtualInputManager and pos then
				pcall(function()
					VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 0)
				end)
			end
		end
	end,
	stop = function()
		t48.release()

		if t48.bound then
			t48.bound = false
			pcall(function()
				RunService:UnbindFromRenderStep("NEOX_SFA_Goblin")
			end)
		end

		t48.note = "Off"
	end
}

do
	t48.step = function()
		if not t48.fighting() then
			t48.release()
			t48.note = t48.coming() and "The Goblin King is coming (" .. t48.state() .. ")" or "Waiting for the Goblin King"

			return
		end

		if not t48.inHub() then
			t48.release()
			t48.note = "Going to the spawn area to fight the Goblin King"

			if v43("AfkTraining") then
				v74("AfkLeave")
				task.wait(0.6)

				return
			end

			if not v41("goblinGo", 3) then
				t27.to(Vector3.new(t46.rand(-8, 8), 1.5, t46.rand(-10, -2)), 4, 10, function()
					return v32("autoGoblin") and t48.fighting()
				end)
			end

			return
		end

		local Scope = t11.client("Scope")

		if Scope and v76(Scope.isActive) == true then
			pcall(Scope.exit)
			task.wait(0.4)

			return
		end

		if not t48.aimPoint() then
			t48.release()
			t48.note = "Looking for the Goblin King"

			return
		end

		if not VirtualInputManager then
			t48.note = "Your executor can't hold the mouse (VirtualInputManager is missing)"

			return
		end

		t48.bind()

		local now = os.clock()

		if t48.holding then
			if t48.burstUntil <= now then
				t48.release()
				t48.restUntil = now + t46.rand(0.25, 0.7)
			end

			t48.note = "Shooting the Goblin King (" .. t48.state() .. ")"

			return
		end

		if now < t48.restUntil then
			return
		end

		local v579 = t46.freeSpot()

		if not v579 then
			t48.note = "A menu is covering your screen, move or hide it (RightControl)"

			return
		end

		t48.pos = v579
		t48.holding = true
		t48.burstUntil = now + t46.rand(1.5, 4)
		t48.shots += 1
		task.wait(t46.rand(0.05, 0.12))
		pcall(function()
			VirtualInputManager:SendMouseButtonEvent(v579.X, v579.Y, 0, true, game, 0)
		end)
		t48.note = "Shooting the Goblin King (" .. t48.state() .. ")"
	end
end

t48.text = function()
	local v580 = t48.state()

	if t48.fighting() then
		return "FIGHT ON (" .. v580 .. ")"
	end

	if t48.coming() then
		return "Coming (" .. v580 .. ")"
	end

	local v581 = t48.cfg()
	local attribute = ReplicatedStorage:GetAttribute(type(v581) == "table" and v581.AtAttr or "GoblinKingAt")

	if type(attribute) == "number" then
		if workspace:GetServerTimeNow() < attribute then
			local v583 = math.floor(attribute - workspace:GetServerTimeNow())

			return string.format("Comes in %d:%02d", math.floor(v583 / 60), v583 % 60)
		end
	end

	return "Not here right now"
end

local t49 = {
	owned = function()
		return v44(v43("LuckySnipes"), 0)
	end,
	isOn = function()
		local LuckySnipeSwitch = t11.client("LuckySnipeSwitch")

		if LuckySnipeSwitch and type(LuckySnipeSwitch.isOn) == "function" then
			local ok, result = pcall(LuckySnipeSwitch.isOn)

			if ok and type(result) == "boolean" then
				return result
			end
		end

		return v43("LuckySnipeOff") ~= true
	end,
	set = function(p105)
		local LuckySnipeSwitch = t11.client("LuckySnipeSwitch")

		if LuckySnipeSwitch and type(LuckySnipeSwitch.set) == "function" and pcall(LuckySnipeSwitch.set, p105) then
			return true
		end

		v74("LuckySnipeSwitch", p105)

		return true
	end
}

do
	t49.sync = function(p106)
		if not v32("luckyAuto") or t49.owned() <= 0 then
			return
		end

		local v589 = p106 ~= nil and (t3.luckyTiers or {})[t13.of(p106.name).tier] == true

		if not (v589 == t49.isOn() or v41("luckyswitch", 3)) then
			t49.set(v589)
		end
	end
end

local t50
local t51
local t52
local t53

do
	t53 = {
		note = "Off",
		runs = 0,
		holding = false,
		bound = false,
		aimFn = nil,
		pos = nil,
		burstUntil = 0,
		restUntil = 0,
		target = nil,
		last = "None",
		spikeSkip = {},
		promptAt = 0,
		prompts = {},
		stage = function()
			local GMStep = v43("GMStep")

			return type(GMStep) == "string" and GMStep or "None"
		end,
		inside = function()
			return t53.stage() ~= "None"
		end
	}
end

do
	t53.marker = function(p107)
		local GoldMine = workspace:FindFirstChild("GoldMine")
		local Markers = GoldMine and GoldMine:FindFirstChild("Markers")

		return Markers and Markers:FindFirstChild(p107)
	end
end

do
	t53.at = function(p108)
		if not p108 then
			return nil
		end

		if p108:IsA("BasePart") then
			return p108.Position
		end

		if not p108:IsA("Model") then
			return nil
		end

		local ok, result = pcall(p108.GetPivot, p108)

		return ok and result.Position or nil
	end
end

t53.riftPart = function()
	local GoldMineRift = workspace:FindFirstChild("GoldMineRift")

	if not GoldMineRift or not GoldMineRift:IsA("BasePart") then
		for _, v in ipairs(CollectionService:GetTagged("ShotTarget")) do
			if v:IsA("BasePart") then
				if v:IsDescendantOf(workspace) and string.find(v.Name, "Rift") then
					return v
				end
			end
		end

		return nil
	end

	if GoldMineRift:GetAttribute("Open") ~= true then
		if not CollectionService:HasTag(GoldMineRift, "ShotTarget") then
			for _, v in ipairs(CollectionService:GetTagged("ShotTarget")) do
				if v:IsA("BasePart") then
					if v:IsDescendantOf(workspace) and string.find(v.Name, "Rift") then
						return v
					end
				end
			end

			return nil
		end
	end

	return GoldMineRift
end

do
	local function riftWanted()
		return v32("autoMine") and not t53.inside() and t53.riftPart() ~= nil
	end

	t53.riftWanted = riftWanted
end

do
	t53.aim = function()
		local aimFn = t53.aimFn

		if not aimFn then
			return
		end

		local v606 = aimFn()

		if v606 and workspace.CurrentCamera then
			workspace.CurrentCamera.CFrame = CFrame.lookAt(workspace.CurrentCamera.CFrame.Position, v606)
		end
	end
end

do
	t53.bind = function()
		if t53.bound then
			return
		end

		t53.bound = true
		pcall(function()
			RunService:BindToRenderStep("NEOX_SFA_Mine", Enum.RenderPriority.Last.Value, function()
				pcall(t53.aim)
			end)
		end)
	end
end

t53.release = function()
	if t53.holding then
		t53.holding = false

		local pos = t53.pos

		if VirtualInputManager then
			if pos then
				pcall(function()
					VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 0)
				end)
			end
		end
	end
end
t53.stop = function()
	t53.release()
	t53.aimFn = nil
	t53.target = nil

	if t53.bound then
		t53.bound = false
		pcall(function()
			RunService:UnbindFromRenderStep("NEOX_SFA_Mine")
		end)
	end
end

do
	t53.hold = function(p109, p110)
		t53.aimFn = p109
		t53.bind()

		local now = os.clock()

		if t53.holding then
			if not p110 and t53.burstUntil <= now then
				t53.release()
				t53.restUntil = now + t46.rand(0.2, 0.55)
			end

			return true
		end

		if now < t53.restUntil then
			return true
		end

		if not VirtualInputManager then
			t53.note = "Your executor can't hold the mouse (VirtualInputManager is missing)"

			return false
		end

		local v609 = t46.freeSpot()

		if not v609 then
			t53.note = "A menu is covering your screen, move or hide it (RightControl)"

			return false
		end

		task.wait(t46.rand(0.12, 0.25))
		t53.pos = v609
		t53.holding = true
		t53.burstUntil = os.clock() + t46.rand(1.5, 4)
		pcall(function()
			VirtualInputManager:SendMouseButtonEvent(v609.X, v609.Y, 0, true, game, 0)
		end)

		return true
	end
end

t53.keep = function()
	return v32("autoMine") and t53.inside()
end
t53.go = function(p111, p112)
	local v610 = v51()

	if not v610 or not p111 then
		return false
	end

	local v611 = p112 or 4

	if (v610.Position - p111).Magnitude <= v611 + 2 then
		return true
	end

	t53.stop()

	if t26.to(p111, v611, 20, t53.keep) then
		return true
	end

	if not t53.keep() then
		return false
	end

	t27.to(t27.ground(p111), v611, 10, t53.keep)

	local v612 = v51()

	return v612 ~= nil and (v612.Position - p111).Magnitude <= v611 + 8
end

do
	t53.flamer = function()
		for _, v in ipairs({
			LocalPlayer.Character,
			LocalPlayer:FindFirstChildOfClass("Backpack")
		}) do
			if v then
				for _, child in ipairs(v:GetChildren()) do
					if child:IsA("Tool") and CollectionService:HasTag(child, "GoldMineFlamer") then
						return child
					end
				end
			end
		end

		return nil
	end
end

t53.equipFlamer = function()
	local v617 = t53.flamer()
	local v618 = v58()

	if v617 then
		if v618 then
			if v617.Parent ~= LocalPlayer.Character then
				pcall(v618.EquipTool, v618, v617)
				task.wait(0.3)
			end
		end
	end

	return v617
end
t53.unequipFlamer = function()
	local v619 = t53.flamer()
	local v620 = v58()

	if v619 then
		if v620 and v619.Parent == LocalPlayer.Character then
			pcall(v620.UnequipTools, v620)
			task.wait(0.2)
		end
	end
end
t53.goblin = function()
	local GoldMineCamp = workspace:FindFirstChild("GoldMineCamp")
	local v622 = v51()

	if not GoldMineCamp or not v622 then
		return nil
	end

	local Position = workspace.CurrentCamera and workspace.CurrentCamera.CFrame.Position or v622.Position
	local v624
	local huge = math.huge

	for _, descendant in ipairs(GoldMineCamp:GetDescendants()) do
		if descendant:IsA("BasePart") and descendant:GetAttribute("Target") ~= nil then
			local Magnitude = (descendant.Position - Position).Magnitude

			if Magnitude < 280 and Magnitude < huge then
				v624 = descendant
				huge = Magnitude
			end
		end
	end

	return v624
end

do
	t53.prompt = function(p113)
		if os.clock() - t53.promptAt > 3 then
			t53.promptAt = os.clock()
			table.clear(t53.prompts)

			for _, descendant in ipairs(workspace:GetDescendants()) do
				if descendant:IsA("ProximityPrompt") then
					table.insert(t53.prompts, descendant)
				end
			end
		end

		for _, prompt in ipairs(t53.prompts) do
			if prompt.Parent and prompt.Enabled and prompt.ActionText == p113 then
				return prompt
			end
		end

		return nil
	end
end

do
	t53.trigger = function(p114)
		if type(fireproximityprompt) == "function" and pcall(fireproximityprompt, p114) then
			return true
		end

		if not VirtualInputManager then
			return false
		end

		pcall(function()
			VirtualInputManager:SendKeyEvent(true, p114.KeyboardKeyCode, false, game)
		end)
		task.wait(t46.rand(0.06, 0.12))
		pcall(function()
			VirtualInputManager:SendKeyEvent(false, p114.KeyboardKeyCode, false, game)
		end)

		return true
	end
end

t53.usePrompt = function(p115)
	local Parent = p115.Parent
	local Position = Parent and (Parent:IsA("BasePart") and Parent.Position or Parent:IsA("Attachment") and Parent.WorldPosition or t53.at(Parent))

	if not Position then
		return false
	end

	if not t53.go(Position, math.max(3, math.min(p115.MaxActivationDistance - 4, 8))) then
		return false
	end

	task.wait(t46.rand(0.2, 0.5))

	return t53.trigger(p115)
end

do
	t53.camp = function()
		local vector3 = t53.at(t53.marker("CampFire")) or Vector3.new(0, 200, 15000)
		local v636 = v44(v43("GMFire"), 0)

		if not (v636 < 5) then
			t53.stop()

			local v637 = t53.flamer()

			if not v637 then
				t53.note = "Waiting for the flamethrower to drop"
				t53.go(vector3 + Vector3.new(14, 0, -10), 6)

				return
			end

			if v637:GetAttribute("Fuelled") == true or v43("GMTorch") == true then
				t53.note = "Flamethrower lit, heading to the gate"

				return
			end

			t53.note = "Lighting the flamethrower at the fire"
			t53.go(vector3, 2.5)

			return
		end

		t53.unequipFlamer()

		if not t53.go(vector3 + Vector3.new(14, 0, -10), 6) then
			t53.note = "Walking to the campfire"

			return
		end

		if t53.target and t53.target.Parent then
			if t53.target:GetAttribute("Target") == nil then
				t53.target = t53.goblin()
			end
		else
			t53.target = t53.goblin()
		end

		if t53.target then
			t53.note = "Shooting coal goblins (fire " .. v636 .. " / 5)"
			t53.hold(function()
				local target = t53.target

				return target and target.Parent and target.Position or nil
			end)
		else
			t53.release()
			t53.note = "Waiting for coal goblins (fire " .. v636 .. " / 5)"
		end
	end
end

do
	t53.torch = function()
		local IceGate = t53.marker("IceGate")
		local Door = IceGate and IceGate:FindFirstChild("Door")
		local Position = Door and Door:IsA("BasePart") and Door.Position or Vector3.new(0, 212, 15098)
		local v642 = v44(v43("GMGate"), 0)

		if v642 >= 3 then
			t53.stop()
			t53.note = "Gate melted, going into the caves"
			t53.go(t53.at(t53.marker("CaveRespawn")) or Vector3.new(0, 205, 15106), 5)

			return
		end

		t53.equipFlamer()

		if not t53.go(Vector3.new(Position.X, Position.Y - 9, Position.Z - 20), 5) then
			t53.note = "Walking to the ice gate"

			return
		end

		t53.note = "Melting the ice gate (" .. v642 .. " / 3)"
		t53.hold(function()
			return Position
		end, true)
	end
end

do
	t53.caves = function()
		t53.stop()

		local v643 = v51()
		local CaveTrail = t53.marker("CaveTrail")

		if not v643 then
			return
		end

		local t54 = {}
		local children = CaveTrail and CaveTrail:GetChildren() or {}

		for _, child in ipairs(children) do
			if child:IsA("BasePart") then
				table.insert(t54, child.Position)
			end
		end

		table.sort(t54, function(p116, p117)
			return p116.Z < p117.Z
		end)

		for _, v in ipairs(t54) do
			if not (v643.Position.Z + 3 < v.Z) then
				continue
			end

			t53.note = "Walking through the caves"
			t53.go(v, 4)

			return
		end

		t53.note = "Entering the mine"
		t53.go(t53.at(t53.marker("MineRespawn")) or Vector3.new(0, 227, 15180), 5)
	end
end

do
	t53.spike = function()
		local GMSpikes = v43("GMSpikes")

		if type(GMSpikes) ~= "string" then
			return nil
		end

		local v652 = v51()
		local t55
		local huge = math.huge

		for i = 1, #GMSpikes do
			if string.sub(GMSpikes, i, i) ~= "0" then
				if (t53.spikeSkip[i] or 0) <= os.clock() then
					local v656 = t53.marker(string.format("Spike_%02d", i))
					local Stand = v656 and v656:FindFirstChild("Stand")
					local Ice = v656 and (v656:FindFirstChild("Ice") or v656:FindFirstChild("Tip"))

					if Stand and Ice and Stand:IsA("BasePart") and Ice:IsA("BasePart") then
						local Magnitude = v652 and (Stand.Position - v652.Position).Magnitude or 0

						if Magnitude < huge then
							t55 = {
								i = i,
								stand = Stand.Position,
								ice = Ice.Position
							}
							huge = Magnitude
						end
					end
				end
			end
		end

		return t55
	end
end

t53.mine = function()
	local Pull = t53.prompt("Pull")

	if Pull then
		t53.stop()
		t53.note = "Pulling the candy press lever"

		if t53.usePrompt(Pull) then
			task.wait(1)
		end

		return
	end

	local v661 = t53.spike()

	if v661 then
		if t53.cur == v661.i then
			if os.clock() - t53.curAt > 10 then
				t53.spikeSkip[v661.i] = os.clock() + 30
				t53.cur = nil
				t53.release()

				return
			end
		else
			local i = v661.i
			local now = os.clock()

			t53.cur = i
			t53.curAt = now
		end

		t53.equipFlamer()

		if not t53.go(v661.stand, 3) then
			t53.note = "Walking to an ice shard"

			return
		end

		t53.note = "Melting ice shard " .. v661.i
		t53.hold(function()
			return v661.ice
		end, true)

		return
	end

	t53.stop()
	t53.cur = nil

	if v44(v43("GMPress"), 0) > 0 then
		t53.note = "Waiting for the candy press"

		local v664 = t53.at(t53.marker("Press"))

		if v664 then
			t53.go(v664, 10)
		end

		return
	end

	if not (v44(v43("GMCoins"), 0) > 0) then
		t53.note = "Waiting for ice shards to grow back"

		return
	end

	t53.note = "Going to the slide with " .. v53(v44(v43("GMCoins"), 0)) .. " candy canes"
	t53.go(t53.at(t53.marker("SlideStart")) or Vector3.new(99, 250, 15445), 4)
end

do
	local function step()
		local v666 = t53.stage()

		if v666 ~= t53.last then
			if t53.last == "Sell" and v666 == "Hub" then
				t53.runs += 1
			end

			t53.last = v666
			t53.stop()
			table.clear(t53.spikeSkip)
		end

		if not t12.alive() then
			t53.stop()
			t53.note = "Waiting for your character"
			task.wait(0.5)

			return
		end

		if v666 == "Hub" then
			if v32("mineHome") and t53.runs > 0 then
				local v667 = t53.prompt(t53.homeText or "Go Home")

				if not v667 then
					t53.note = "Walking to the home rift"
					t53.go(t53.at(t53.marker("HubRiftHome")) or Vector3.new(127, 200, 14977), 6)

					return
				end

				t53.note = "Going home through the rift"
				t53.usePrompt(v667)
				task.wait(2)

				return
			end

			t53.note = "Walking to the campfire"
			t53.go((t53.at(t53.marker("CampFire")) or Vector3.new(0, 200, 15000)) + Vector3.new(14, 0, -10), 6)
		elseif v666 == "Camp" then
			t53.camp()
		elseif v666 == "Torch" then
			t53.torch()
		elseif v666 == "Caves" then
			t53.caves()
		elseif v666 == "Mine" then
			t53.mine()
		elseif v666 == "Slide" then
			t53.stop()

			if v43("GMSliding") == true then
				t53.note = "Sliding home"
			else
				t53.note = "Getting on the slide"

				local go = t53.go

				go(t53.at(t53.marker("SlideStart")) or Vector3.new(99, 250, 15445), 4)
			end
		elseif v666 == "Sell" then
			t53.stop()
			t53.note = "Selling candy canes"
			t53.go(t53.at(t53.marker("HubZone")) or Vector3.new(118, 203, 15002), 6)
		end

		task.wait(0.1)
	end

	t53.step = step
end

do
	t53.text = function()
		local v669 = t53.stage()
		local v671 = "Now: " .. (v32("autoMine") and t53.note or "Off")
		local step = v669 == "None" and "Not in the mine" or v669
		local t56 = {
			v671,
			"Step: " .. step
		}

		if v669 ~= "None" then
			local v673 = v53
			local v674 = v44

			table.insert(t56, "Fire: " .. v44(v43("GMFire"), 0) .. " / 5   Gate: " .. v44(v43("GMGate"), 0) .. " / 3   Canes: " .. v673(v674(v43("GMCoins"), 0)))
		end

		table.insert(t56, "Runs Done: " .. t53.runs)

		return table.concat(t56, "\n")
	end
end

local t57

do
	t57 = {
		skip = setmetatable({}, {
			__mode = "k"
		}),
		shots = setmetatable({}, {
			__mode = "k"
		}),
		config = function()
			local Shared = ReplicatedStorage:FindFirstChild("Shared")
			local Events = Shared and Shared:FindFirstChild("Events")
			local FrostWeather = Events and Events:FindFirstChild("FrostWeather")

			return v66("s:FrostConfig", FrostWeather and FrostWeather:FindFirstChild("Config"))
		end,
		remote = function(p118)
			local FrostWeatherRemotes = ReplicatedStorage:FindFirstChild("FrostWeatherRemotes")

			return FrostWeatherRemotes and FrostWeatherRemotes:FindFirstChild(p118)
		end,
		enabled = function()
			local v680 = t57.config()

			if v680 then
				if v680.Enabled ~= false then
					return not v680.Ends or workspace:GetServerTimeNow() < v680.Ends
				end
			end

			return false
		end,
		shards = function()
			return v44(v43("FrostShards"), 0)
		end
	}
end

do
	t57.tries = function()
		return v44(v43("FrostTries"), 0)
	end
end

do
	t57.claimed = function()
		return v44(v43("FrostClaimed"), 0)
	end
end

do
	t57.boosted = function()
		return v44(v43("FrostBoosts"), 0) > 0
	end
end

t57.active = function()
	local FrostFlock = v43("FrostFlock")

	return type(FrostFlock) == "string" and #FrostFlock > 2
end
t57.moths = function()
	local t58 = {}

	for _, v in ipairs(CollectionService:GetTagged("ShotTarget")) do
		if v:IsA("BasePart") and (v.Name == "FrostFlyerHit" or v:GetAttribute("FlyerId") ~= nil) and v:IsDescendantOf(workspace) then
			table.insert(t58, v)
		end
	end

	return t58
end
t57.canShoot = function(p119)
	local ScopeReach = t11.shared("ScopeReach")

	if ScopeReach then
		if type(ScopeReach.canShoot) == "function" then
			local ok, result = pcall(ScopeReach.canShoot, LocalPlayer, p119.Z)

			if ok and type(result) == "boolean" then
				return result
			end
		end
	end

	local v688 = t36.edge()

	return not v688 or p119.Z < v688 - 3
end
t57.pick = function()
	if t53.riftWanted() then
		return t53.riftPart()
	end

	if not workspace.CurrentCamera then
		return nil
	end

	local v689
	local v690

	for _, v in ipairs(t57.moths()) do
		if (not t57.skip[v] or not (os.clock() < t57.skip[v])) and t57.canShoot(v.Position) then
			local Magnitude = (v.Position - workspace.CurrentCamera.CFrame.Position).Magnitude

			if not v690 or Magnitude < v690 then
				v689 = v
				v690 = Magnitude
			end
		end
	end

	return v689
end

do
	t57.unlocked = function()
		local v694 = t57.config()
		local v695 = v694 and v694.Keeper and tonumber(v694.Keeper.UnlockStage) or 6

		return v44(v43("ReachStage"), 1) >= v695
	end
end

t57.step = function()
	local v696 = t57.config()
	local v697 = tonumber(t3.frostStep) or 1

	if v696 and not (type(v696.Steps) ~= "table" or v696.Steps[v697]) then
		v697 = 1
	end

	return v697
end
t57.cost = function(p120)
	local v698 = t57.config()
	local v699 = v698 and type(v698.Steps) == "table"

	if v699 then
		v699 = v698.Steps[p120 or t57.step()]
	end

	return v699 and tonumber(v699.Shards) or 1000
end

do
	t57.chance = function(p121, p122)
		local v700 = t57.config()

		if not v700 or type(v700.chance) ~= "function" then
			return 0
		end

		local ok, result = pcall(v700.chance, tostring(p121.Animal), p121.Mutation, t57.boosted(), p122 or t57.step())

		return ok and tonumber(result) or 0
	end
end

t57.candidates = function()
	local v703 = t57.config()
	local Target = v703 and v703.Target or "Frost"
	local v705 = t57.step()
	local t59 = {}
	local v707, v708, v709 = ipairs(t24.pets())
	local v710 = geniter(v707, v708, v709)
	local v711

	while true do
		local v712 = table.pack(v710())

		if not v712[1] then
			v711 = t3.frostOrder == "Highest Chance First"

			break
		end

		local v713 = v712[3]

		if v713.Id and v713.Animal and v713.Mutation ~= Target then
			while v32("freezePenOnly") and not v713.Equipped do
				while true do
					local v714 = table.pack(v710())

					if v714[1] then
						v713 = v714[3]

						if v713.Id and v713.Animal and v713.Mutation ~= Target then
							break
						end
					else
						v711 = t3.frostOrder == "Highest Chance First"
						table.sort(t59, function(p123, p124)
							if v711 and p123.chance ~= p124.chance then
								return p123.chance > p124.chance
							end

							if v44(p123.pet.Cash, 0) == v44(p124.pet.Cash, 0) then
								return p123.chance > p124.chance
							end

							return v44(p123.pet.Cash, 0) > v44(p124.pet.Cash, 0)
						end)

						return t59
					end
				end
			end

			local v715 = t57.chance(v713, v705)

			if v715 > 0 then
				table.insert(t59, {
					pet = v713,
					chance = v715
				})
			end
		end
	end

	table.sort(t59, function(p125, p126)
		if v711 and p125.chance ~= p126.chance then
			return p125.chance > p126.chance
		end

		if v44(p125.pet.Cash, 0) == v44(p126.pet.Cash, 0) then
			return p125.chance > p126.chance
		end

		return v44(p125.pet.Cash, 0) > v44(p126.pet.Cash, 0)
	end)

	return t59
end

do
	t57.machinePos = function()
		local FrostWeatherMachine = workspace:FindFirstChild("FrostWeatherMachine")

		if FrostWeatherMachine then
			local ok, result = pcall(FrostWeatherMachine.GetPivot, FrostWeatherMachine)

			if ok then
				return result.Position
			end
		end

		local v719 = t57.config()
		local At = v719 and v719.Machine and v719.Machine.At

		return typeof(At) == "CFrame" and At.Position or nil
	end
end

t57.wantsFreeze = function()
	return v32("autoFreeze") and t57.enabled() and t57.unlocked() and not t12.afk() and t57.shards() >= t57.cost() and #t57.candidates() > 0
end
t57.freeze = function(p127)
	if not t57.enabled() then
		return false, "The frost event is over."
	end

	if not t57.unlocked() then
		return false, "Reach the Snow area first to use the Frost Machine."
	end

	local v721 = t57.step()
	local v722 = t57.cost(v721)

	if t57.shards() < v722 then
		return false, "You need " .. v53(v722) .. " Frost Shards (you have " .. v53(t57.shards()) .. ")."
	end

	local v723 = t57.candidates()

	if #v723 == 0 then
		return false, "No pets that can be frozen."
	end

	local Try = t57.remote("Try")

	if not Try then
		return false, "The Frost Machine is not here."
	end

	local v725 = t57.machinePos()

	if v725 then
		local v726 = v51()

		if v726 and v60(v725 - v726.Position).Magnitude > 9 then
			t50.note = "Teleporting to the Frost Machine"
			t27.to(v725, 8, 30, p127 or function()
				return true
			end)
		end
	end

	local v727 = v723[1]

	t50.note = "Freezing " .. t31.label(v727.pet)

	local ok, result = pcall(Try.InvokeServer, Try, v727.pet.Id, v721)

	t2.freezeTries += 1

	if not ok or type(result) ~= "table" then
		return false, "The Frost Machine didn't answer."
	end

	if not result.Ok then
		local v730 = false
		local tostring_ = tostring
		local Text = result.Text or "The Frost Machine said no."

		return v730, tostring_(Text)
	end

	local v733 = t31.label(v727.pet)

	if result.Frost == true then
		t2.frozen += 1
		v40("Frost Machine", "FROZEN! " .. v733, "Success")

		if v32("hookFreeze") and t51 then
			task.spawn(t51.send, "Pet Frozen!", "**Pet:** " .. v733 .. "\n**Chance:** " .. tostring(result.Chance or v727.chance) .. "%\n**Shards Left:** " .. v53(t57.shards()), 9227775)
		end
	else
		v40("Frost Machine", "No luck on " .. v733 .. " (" .. tostring(result.Chance or v727.chance) .. "% chance).", "Info")
	end

	local v734 = true
	local v735 = result.Frost == true and "Frozen" or "Not frozen"

	return v734, v735
end
t57.trip = function(p128)
	local v736, v737 = t57.freeze(p128)

	if not v736 then
		t50.note = v737
		v40("Frost Machine", v737, "Warning")
	end

	task.wait(v736 and 1.5 or 0.5)

	return v736
end
t57.nextReward = function()
	local v738 = t57.config()
	local Steps = v738 and v738.Track and v738.Track.Steps
	local v740 = t57.claimed() + 1

	return Steps and Steps[v740] or nil, v740
end

do
	t57.claim = function()
		local v741, v742 = t57.nextReward()

		if v741 then
			if not (t57.tries() < v44(v741.Tries, math.huge)) then
				local Claim = t57.remote("Claim")

				if not Claim or v41("frostclaim", 3) then
					return false
				end

				local ok, result = pcall(Claim.InvokeServer, Claim, v742)

				if not ok or type(result) ~= "table" or not result.Ok then
					return false
				end

				t2.frostClaims += 1
				v40("Frost Machine", "Reward claimed: " .. tostring(result.Text or "#" .. v742), "Success")

				return true
			end
		end

		return false
	end
end

t57.rewardText = function(p129)
	if not p129 then
		return "All claimed"
	end

	local v746 = tostring(p129.Kind)

	if v746 == "Shards" then
		return v53(v44(p129.Count, 0)) .. " Frost Shards"
	end

	if v746 == "Money" then
		return tostring(p129.Minutes or "?") .. " min of money"
	end

	if v746 == "Lucky" then
		return tostring(p129.Count or 1) .. " Lucky Snipes"
	end

	if v746 == "Boost" then
		return "2x Frost chance"
	end

	if v746 == "Egg" then
		return "Blizzard Yeti egg"
	end

	if v746 == "Pet" then
		return "Huge Frost Blizzard Yeti"
	end

	return v746
end

local t60

t60 = {
	last = 0,
	state = function()
		return ReplicatedStorage:GetAttribute("SnowGlobeState")
	end,
	fighting = function()
		local v748 = t60.state()

		return v748 == "Waves" or v748 == "Boss"
	end,
	stunned = function()
		return v44(v43("SnowGlobeStunUntil"), 0) > workspace:GetServerTimeNow()
	end,
	targets = function()
		local SnowGlobeLocal = workspace:FindFirstChild("SnowGlobeLocal")
		local t61 = {}
		local v751
		local descendants = SnowGlobeLocal and SnowGlobeLocal:GetDescendants()

		descendants = descendants or {}

		for _, descendant in ipairs(descendants) do
			if descendant:IsA("Model") then
				if descendant:GetAttribute("YetiId") == nil then
					if not v751 and (descendant:FindFirstChild("SnowGlobeRim") or descendant.Name == "SnowGlobeGolem") then
						v751 = descendant
					end
				else
					table.insert(t61, descendant)
				end
			end
		end

		return t61, v751
	end
}

do
	t60.screen = function(p130)
		local v755, v756 = workspace.CurrentCamera:WorldToScreenPoint(p130)

		if v756 and v755.Z > 0 then
			return Vector2.new(v755.X, v755.Y), v755.Z
		end

		return nil
	end
end

t60.point = function()
	local v757, v758 = t60.targets()
	local v759
	local v760

	for _, v in ipairs(v757) do
		local ok, result = pcall(v.GetBoundingBox, v)

		if ok then
			local v765, v766 = t60.screen(result.Position)

			if v765 and (not v760 or v766 < v760) then
				v759 = v765
				v760 = v766
			end
		end
	end

	if v759 then
		return v759, "yeti"
	end

	if v758 then
		local Core = ReplicatedStorage:GetAttribute("SnowGlobeCore") == true and v758:FindFirstChild("Core", true)

		if Core and Core:IsA("BasePart") then
			local v768 = t60.screen(Core.Position)

			if v768 then
				return v768, "core"
			end
		end

		local ok, result, result2 = pcall(v758.GetBoundingBox, v758)

		if ok then
			local v772 = t60.screen(result.Position + Vector3.new(0, result2.Y * -0.23, 0))

			if v772 then
				return v772, "golem"
			end
		end
	end

	return nil
end
t60.click = function(p131)
	local guiInset = GuiService:GetGuiInset()

	if VirtualInputManager then
		pcall(function()
			VirtualInputManager:SendMouseButtonEvent(p131.X, p131.Y + guiInset.Y, 0, true, game, 0)
		end)
		task.wait(0.02)
		pcall(function()
			VirtualInputManager:SendMouseButtonEvent(p131.X, p131.Y + guiInset.Y, 0, false, game, 0)
		end)

		return true
	end

	if type(mousemoveabs) ~= "function" or type(mouse1click) ~= "function" then
		return false
	end

	pcall(mousemoveabs, p131.X, p131.Y + guiInset.Y)
	pcall(mouse1click)

	return true
end
t60.step = function()
	if not v32("autoGlobe") then
		return
	end

	if not t60.fighting() then
		t60.note = nil
		task.wait(0.5)

		return
	end

	if t60.stunned() then
		t60.note = "Stunned, waiting"

		return
	end

	if os.clock() - t60.last < 0.18 then
		return
	end

	local v774, v775 = t60.point()

	if not v774 then
		t60.note = "Looking for yetis and the golem"

		return
	end

	t60.last = os.clock()

	if t60.click(v774) then
		t2.globeShots += 1
		t60.note = v775 == "yeti" and "Shooting yetis" or v775 == "core" and "Shooting the golem's core" or "Shooting the golem"
	else
		t60.note = "Your executor can't click for the Snow Globe fight"
		task.wait(2)
	end
end

local t62
local t63

t50 = {
	note = nil,
	lastShot = 0,
	waitingKill = nil,
	lastZoneTry = 0,
	onLineSince = nil,
	noTargetSince = nil,
	hop = nil,
	fullWarned = false,
	mothsOn = function()
		return v32("frostMoths") and t57.active() or t53.riftWanted()
	end
}

do
	t50.running = function()
		return v32("autoSnipe") or t50.mothsOn()
	end
end

t50.trainIdle = function()
	return v32("afkIdle") or v32("autoAfk")
end
t50.restWanted = function()
	if t50.mothsOn() then
		return false
	end

	return v32("goldenOnly") and not t30.golden() and not t30.event()
end

do
	t50.wantSnipe = function()
		if t50.mothsOn() then
			if t57.pick() ~= nil then
				return true
			end
		end

		if not v32("autoSnipe") then
			return false
		end

		if t50.restWanted() then
			return false
		end

		return t36.pick() ~= nil or v32("fallbackAny") and t36.pick(nil, true) ~= nil
	end
end

do
	t50.anyInRange = function()
		return t36.pick(nil, true) ~= nil
	end
end

t50.afkOk = function()
	return t62 ~= nil and t62.zonePos() ~= nil
end

do
	t50.zonePart = function()
		for _, v in ipairs(CollectionService:GetTagged("ScopeZone")) do
			if v:IsA("BasePart") and v:IsDescendantOf(workspace) then
				return v
			end
		end

		return nil
	end
end

do
	local function zonePos()
		local v781 = t50.zonePart()

		if v781 then
			return v781.Position, v781
		end

		local Spawn = workspace:FindFirstChild("Spawn")
		local ScopeLine = Spawn and Spawn:FindFirstChild("ScopeLine")

		if ScopeLine then
			local ok, result = pcall(ScopeLine.GetPivot, ScopeLine)

			if ok then
				return result.Position, nil
			end
		end

		return nil
	end

	t50.zonePos = zonePos
end

do
	t50.cutscene = function()
		local ShotCutscene = t11.client("ShotCutscene")

		return ShotCutscene and v76(ShotCutscene.isPlaying) == true, ShotCutscene
	end
end

local t64 = {
	orig = nil,
	mod = nil,
	fake = nil
}

do
	local function apply(p132)
		local ShotCutscene = t11.client("ShotCutscene")

		if not ShotCutscene or type(ShotCutscene.play) ~= "function" then
			return false
		end

		if not p132 then
			if t64.mod and t64.orig and t64.mod.play == t64.fake then
				pcall(function()
					t64.mod.play = t64.orig
				end)
			end

			return true
		end

		if t64.mod == ShotCutscene and ShotCutscene.play == t64.fake then
			return true
		end

		local play = ShotCutscene.play

		t64.mod = ShotCutscene
		t64.orig = play
		t64.fake = function(p133, ...)
			if not t2.alive or not v32("skipCutscene") then
				return play(p133, ...)
			end

			task.spawn(function()
				for i = 1, 60 do
					task.wait()

					if v76(ShotCutscene.isPlaying) == true then
						pcall(ShotCutscene.cancel)
					elseif i > 3 then
						break
					end
				end
			end)

			return play(p133, ...)
		end

		local function v792()
			ShotCutscene.play = t64.fake
		end

		return pcall(v792)
	end

	t64.apply = apply
end

do
	t50.scoped = function()
		local Scope = t11.client("Scope")

		return Scope ~= nil and v76(Scope.isActive) == true
	end
end

t50.black = function()
	local ScreenFade = t11.client("ScreenFade")

	return ScreenFade ~= nil and v76(ScreenFade.isBlack) == true
end
t50.keep = function()
	return t50.running() and not t50.scoped()
end

do
	t50.shootMoth = function(p134)
		local v795 = not (t45.target and t45.target.part == p134)

		t45.target = {
			model = p134,
			part = p134,
			name = "Frost Moth",
			moth = true
		}
		t49.sync(nil)
		t50.note = string.find(p134.Name, "Rift") and "Shooting the Gold Mine Rift" or "Sniping a frost moth"

		if v795 then
			RunService.RenderStepped:Wait()
			RunService.RenderStepped:Wait()
		end

		local v796 = math.max(v44(t3.shotDelay, 0.45), 0.45) - (os.clock() - t50.lastShot)

		if v796 > 0 then
			task.wait(v796)
		end

		RunService.RenderStepped:Wait()

		if not p134.Parent or not t50.scoped() then
			return
		end

		t50.lastShot = os.clock()

		local v797, v798 = v554()

		if not v797 then
			t50.note = v798 or "Could not shoot"
			task.wait(0.5)

			return
		end

		t2.shots += 1
		t57.shots[p134] = (t57.shots[p134] or 0) + 1

		local now = os.clock()

		if os.clock() - now < 0.45 then
			repeat
				if not p134.Parent then
					t2.moths += 1
					t45.target = nil

					return
				end

				RunService.Heartbeat:Wait()
			until not (os.clock() - now < 0.45)

			if t57.shots[p134] >= 6 then
				t57.shots[p134] = nil
				t57.skip[p134] = os.clock() + 5
				t45.target = nil
			end
		elseif t57.shots[p134] >= 6 then
			t57.shots[p134] = nil
			t57.skip[p134] = os.clock() + 5
			t45.target = nil
		end
	end
end

t50.lineBusy = function()
	local Takeover = t11.client("Takeover")

	return Takeover ~= nil and type(Takeover.active) == "function" and v76(Takeover.active, "ScopeLine") == true
end

do
	t50.lineSpot = function(p135, p136)
		local ScopeReach = t11.shared("ScopeReach")

		if p135 then
			if ScopeReach and type(ScopeReach.lineOf) == "function" then
				local ok, result, result2 = pcall(ScopeReach.lineOf, p135)

				if ok and typeof(result) == "Vector3" and typeof(result2) == "Vector3" then
					return result, result2
				end
			end
		end

		local attribute = p135 and p135:GetAttribute("ScopeFacing")

		if typeof(attribute) ~= "Vector3" then
			attribute = p135 and p135.CFrame.LookVector or Vector3.new(0, 0, 1)
		end

		local v806 = v60(attribute)
		local Unit = v806.Magnitude > 0.001 and v806.Unit or Vector3.new(0, 0, 1)

		return t27.ground(p136), Unit
	end
end

do
	t50.enterScope = function()
		if t24.holdGun() then
			t50.note = "Switching back to your gun"
			task.wait(0.5)

			return
		end

		local v808, v809 = t50.zonePos()

		if not v808 then
			t50.note = "Looking for the shooting line"
			task.wait(1)

			return
		end

		if t50.lineBusy() then
			t50.note = "Getting into the scope"
			task.wait(0.2)

			return
		end

		if t12.afk() then
			v74("AfkLeave")

			local now = os.clock()

			while t12.afk() and os.clock() - now < 2 do
				task.wait(0.05)
			end
		end

		local v811, v812 = t50.lineSpot(v809, v808)

		if v43("OnScopeLine") ~= true then
			t50.onLineSince = nil
			t50.note = "Teleporting to the shooting line"
			t27.stand(CFrame.lookAt(v811, v811 + v812))

			local now = os.clock()

			while t50.keep() and os.clock() - now < 3 do
				task.wait(0.1)
			end

			return
		end

		t50.onLineSince = t50.onLineSince or os.clock()

		if os.clock() - t50.onLineSince > 6 then
			t50.note = "Stepping off and back onto the line"

			local function v814()
				return true
			end

			t26.moveOnce(t27.ground(v811 - v812 * 7), 1.5, 2.5, v814)
			task.wait(t46.rand(0.25, 0.6))
			t26.moveOnce(v811, 1, 2.5, v814)
			t50.onLineSince = nil
		end

		task.wait(0.2)
	end
end

t50.goalReached = function()
	if v44(t3.stopAtCatches, 0) > 0 then
		local catches = t2.catches

		if v44(t3.stopAtCatches, 0) <= catches then
			return "Caught " .. t2.catches .. " animals"
		end
	end

	if v44(t3.stopAfterMins, 0) > 0 and t50.startedAt then
		local v816 = os.clock() - t50.startedAt

		if v44(t3.stopAfterMins, 0) * 60 <= v816 then
			return "Sniped for " .. math.floor(v44(t3.stopAfterMins, 0)) .. " minutes"
		end
	end

	if v44(t3.stopAtMoney, 0) > 0 then
		local v817 = t12.money()

		if v44(t3.stopAtMoney, 0) <= v817 then
			return "Reached $" .. v53(t3.stopAtMoney)
		end
	end

	return nil
end
t50.step = function()
	if not v32("autoSnipe") and not v32("frostMoths") and not t53.riftWanted() then
		t50.note = nil
		t45.target = nil

		return
	end

	if t53.inside() then
		t45.target = nil
		t50.note = "You are in the Gold Mine"
		task.wait(0.5)

		return
	end

	if v32("autoGlobe") and t60.fighting() then
		t45.target = nil
		t50.note = "Snow Globe fight is on"
		task.wait(0.3)

		return
	end

	if not v32("autoSnipe") and not t57.active() and not t57.wantsFreeze() and not t53.riftWanted() then
		t45.target = nil
		t50.note = t57.enabled() and "Waiting for a Blizzard (frost moths only fly then)" or "The frost event is over"
		task.wait(0.5)

		return
	end

	local goalReached = t50.goalReached()

	if goalReached and not t50.cutscene() then
		t50.note = "Goal reached: " .. goalReached

		if t50.onGoal then
			t50.onGoal(goalReached)
		end

		task.wait(0.5)

		return
	end

	if v32("autoGoblin") and t48.fighting() then
		t45.target = nil
		t50.note = "Fighting the Goblin King"
		task.wait(0.3)

		return
	end

	if v32("takeBreaks") then
		local now = os.clock()

		t50.breakAt = t50.breakAt or now + t46.rand(15, 30) * 60

		if t50.breakAt <= now then
			t50.breakEnd = now + t46.rand(60, 180)
			t50.breakAt = t50.breakEnd + t46.rand(15, 30) * 60
		end

		if now < (t50.breakEnd or 0) then
			t45.target = nil
			t50.note = "Taking a short break, back in " .. math.ceil(t50.breakEnd - now) .. "s"
			task.wait(0.5)

			return
		end
	end

	if not t12.alive() then
		t50.note = "Waiting for your character"
		task.wait(0.5)

		return
	end

	local v820, v821 = t50.cutscene()

	if v820 then
		t45.target = nil
		t50.note = "Catching"

		if v32("skipCutscene") and v821 and not v41("skipcut", 0.25) then
			pcall(v821.cancel)
		end

		task.wait(0.1)

		return
	end

	if t50.black() then
		task.wait(0.1)

		return
	end

	if t57.wantsFreeze() and not t50.cutscene() and not v41("frosttrip", 8) then
		if t50.scoped() then
			pcall(t11.client("Scope").exit)
			task.wait(0.5)
		end

		t45.target = nil
		t57.trip(function()
			return t57.wantsFreeze()
		end)

		return
	end

	if t12.afk() then
		if (t50.trainIdle() or v32("goldenOnly") or t50.fullBlocked) and not t50.wantSnipe() then
			t50.note = t50.restWanted() and "AFK training until Golden Sun" or "AFK training until a good animal shows up"

			if not t50.restWanted() and t50.tryHop() then
				return
			end

			task.wait(0.5)

			return
		end

		if t50.fullBlocked then
			t50.note = "Backpack full, AFK training"
			task.wait(0.5)

			return
		end

		t50.note = "A good animal showed up, leaving AFK training"

		if not v41("afkleave", 1) then
			v74("AfkLeave")
		end

		local now = os.clock()

		while t12.afk() and os.clock() - now < 2 do
			task.wait(0.05)
		end

		return
	end

	if v32("autoSnipe") and t50.backpackFull() then
		return
	end

	if t12.afk() and t50.fullBlocked then
		return
	end

	if not t50.mothsOn() and t36.allFar() and not v32("fallbackAny") then
		t45.target = nil
		t50.note = "Nothing you picked can be sniped right now (out of range or event only). Your range ends at " .. t36.rangeText()

		if t50.onAllFar then
			t50.onAllFar()
		end

		task.wait(0.5)

		return
	end

	if not t50.scoped() then
		t45.target = nil

		if t50.between() then
			return
		end

		if t50.restWanted() and not t50.afkOk() then
			t50.note = "Waiting for Golden Sun"
			task.wait(0.5)

			return
		end

		if not t50.trainIdle() and not v32("goldenOnly") or t50.wantSnipe() or not t50.afkOk() then
			t50.enterScope()

			return
		end

		t62.go(function()
			return v32("autoSnipe") and not t50.wantSnipe()
		end)

		return
	end

	if t50.restWanted() then
		t50.note = "Waiting for Golden Sun"
		t45.target = nil

		if t50.afkOk() then
			pcall(t11.client("Scope").exit)
		end

		task.wait(0.5)

		return
	end

	t45.bind()

	if t50.mothsOn() then
		local v823 = t57.pick()

		if v823 then
			t50.shootMoth(v823)

			return
		end
	end

	if not v32("autoSnipe") then
		t45.target = nil
		t50.note = "Waiting for frost moths to fly in range"
		task.wait(0.2)

		return
	end

	if t45.target and t45.target.moth then
		t45.target = nil
	end

	local target

	if v32("stickTarget") and t36.valid(t45.target) then
		target = t45.target
	elseif v32("stickTarget") and t50.fallback and t45.target and t45.target.model.Parent and t36.inReach(t45.target) then
		target = t45.target
	else
		target = t36.pick()
	end

	local ok3 = target or not (not not v32("fallbackAny") and not not t50.noTargetSince)

	if not ok3 then
		local v826 = os.clock() - t50.noTargetSince

		ok3 = not (v44(t3.fallbackAfter, 5) <= v826)
	end

	if ok3 then
		t50.fallback = false
	else
		target = t36.pick(nil, true)

		if target then
			t50.fallback = true
		end
	end

	if not target then
		t45.target = nil
		t49.sync(nil)

		if t36.wantedBeyond() and not v41("scopeusemax", 6) then
			t36.edgeAt = 0
		end

		t50.idle()

		return
	end

	if not t50.fallback then
		t50.noTargetSince = nil
	end

	if t45.target ~= target and t45.target and t45.target.model == target.model then
		target = t45.target
	end

	local v827 = t45.target == nil or t45.target.model ~= target.model

	t45.target = target
	t49.sync(target)

	if v827 then
		t50.aimAt = os.clock()
		t50.blockedSince = nil
		t52.set(2)
		RunService.RenderStepped:Wait()
		RunService.RenderStepped:Wait()
		task.wait(t46.rand(0.14, 0.34))
	end

	t50.note = (t50.fallback and "Nothing matches, sniping " or "Aiming at ") .. t36.label(target)

	if os.clock() < (t50.lockUntil or 0) then
		t50.note = "Catch is finishing, next shot in " .. string.format("%.1f", t50.lockUntil - os.clock()) .. "s (aiming at " .. t36.label(target) .. ")"
		t52.set(2)
		task.wait(math.min(t50.lockUntil - os.clock(), 0.25))

		return
	end

	if os.clock() < (t50.waitUntil or 0) then
		t52.set(2)
		task.wait(math.min(t50.waitUntil - os.clock(), 0.5))

		return
	end

	local v828 = math.max(v44(t3.shotDelay, 0.45), 0.45)
	local v829 = v828 + t46.rand(0.04, 0.24) - (os.clock() - t50.lastShot)

	if v829 > 0 then
		t52.set(2)
		task.wait(v829)
	end

	RunService.RenderStepped:Wait()

	if not target.model.Parent or not t50.scoped() then
		return
	end

	local v830 = t45.blocker(target)

	if v830 and (not v830:IsA("BasePart") or not v32("frostMoths")) then
		t50.blockedSince = t50.blockedSince or os.clock()

		local v831 = os.clock() - t50.blockedSince

		if v831 < 8 then
			if v831 < 0.05 then
				t2.blockedWaits += 1
			end

			t50.note = "Waiting for a clear shot at " .. t13.of(target.name).shown .. " (another animal is in the way)"
			t52.set(2)
			task.wait(0.05)

			return
		end
	end

	t50.blockedSince = nil
	t50.lastShot = os.clock()
	t50.waitingKill = target.model
	t50.refusal = nil

	local v832, v833 = v554()

	if not v832 then
		t50.note = v833 or "Could not shoot"
		task.wait(0.5)

		return
	end

	t52.set(3)
	t2.shots += 1

	local n18 = 0

	pcall(function()
		n18 = LocalPlayer:GetNetworkPing()
	end)

	local v835 = math.max(v828, math.min(n18 * 2 + 0.25, 1.2))
	local now = os.clock()
	local v837 = false

	while os.clock() - now < v835 do
		if not t50.cutscene() and t50.scoped() and target.model.Parent then
			if not t50.refusal then
				RunService.Heartbeat:Wait()

				continue
			end
		else
			v837 = true

			break
		end

		break
	end

	if v837 then
		t50.waitStreak = 0
		t36.shots[target.model] = 0
		t52.set(4)

		return
	end

	local refusal = t50.refusal

	if refusal then
		t50.refusal = nil

		if refusal == "Far" then
			t36.far[target.model] = os.clock() + 20
			t45.target = nil
		elseif refusal == "Gone" or refusal == "Yours" or refusal == "Tutorial" then
			t36.skip[target.model] = os.clock() + 30
			t45.target = nil
		end

		return
	end

	t36.shots[target.model] = (t36.shots[target.model] or 0) + 1

	local v839 = t36.shots[target.model]

	if math.max(v44(t3.giveUpShots, 4), 1) <= v839 then
		t36.shots[target.model] = 0

		local v840 = t36.edge()

		if v840 ~= nil and target.part.Position.Z > v840 - 25 then
			t36.far[target.model] = os.clock() + 10
		else
			t36.skip[target.model] = os.clock() + 4
		end

		t45.target = nil
	end
end

local t65

do
	t65 = {
		gone = {},
		ids = {},
		at = 0,
		ghost = function(p137)
			t36.ghosts[p137] = true
			t36.cache = nil

			for _, descendant in ipairs(p137:GetDescendants()) do
				if descendant:IsA("BasePart") then
					pcall(function()
						descendant.CanQuery = false
						descendant.LocalTransparencyModifier = 1
					end)
				end
			end
		end,
		stages = function()
			local Scope = t11.client("Scope")
			local ScopeReach = t11.shared("ScopeReach")
			local Herd = t11.shared("Herd")
			local Stages = workspace:FindFirstChild("Stages")

			if not Scope or not ScopeReach or not Herd or not Stages or type(Scope.zoomTarget) ~= "function" then
				return nil
			end

			local t66 = {}
			local v849 = v76(Scope.zoomTarget)
			local ok = type(v849) ~= "number" or type(ScopeReach.edge) ~= "function" or type(ScopeReach.stageAt) ~= "function"
			local v851

			if not ok then
				v851 = v76(ScopeReach.edge, v849)
				ok = type(v851) ~= "number"
			end

			local Z, n19, huge, t67, v856, exitTo2, v858, attribute

			if ok then
				local CurrentCamera = workspace.CurrentCamera

				Z = CurrentCamera and CurrentCamera.CFrame.Position.Z or 0
				n19 = 1
				huge = math.huge
				t67 = {}

				local exitTo

				for i = 1, 20 do
					local v863 = Stages:FindFirstChild("Stage" .. i)
					local attribute2 = v863 and v863:GetAttribute("LaneZ")

					if typeof(attribute2) == "number" then
						v856 = attribute2 - Z

						if math.abs(v856) < huge then
							n19 = i
							huge = math.abs(v856)
						end

						if -v44(Herd.ViewBehind, 120) < v856 and v856 < v44(Herd.ViewAhead, 450) then
							exitTo = 1

							break
						end
					end
				end

				if exitTo == 1 then
					repeat
						table.insert(t67, {
							s16,
							math.abs(v856)
						})
						exitTo2 = nil

						for i = 1, 20 do
							v858 = Stages:FindFirstChild("Stage" .. i)
							attribute = v858 and v858:GetAttribute("LaneZ")

							if typeof(attribute) == "number" then
								v856 = attribute - Z

								if math.abs(v856) < huge then
									n19 = i
									huge = math.abs(v856)
								end

								if -v44(Herd.ViewBehind, 120) < v856 and v856 < v44(Herd.ViewAhead, 450) then
									exitTo2 = 1

									break
								end
							end
						end
					until exitTo2 ~= 1
				end
			else
				local ok2, _, result2 = pcall(ScopeReach.stageAt, v851 - 0.01)
				local ok3, _, result4 = pcall(ScopeReach.stageAt, v851 - v44(ScopeReach.ViewDistance, 100))

				if ok2 and result2 then
					table.insert(t66, result2)
				end

				if ok3 and result4 and result4 ~= result2 then
					table.insert(t66, result4)
				end

				local CurrentCamera = workspace.CurrentCamera

				Z = CurrentCamera and CurrentCamera.CFrame.Position.Z or 0
				n19 = 1
				huge = math.huge
				t67 = {}

				local exitTo3

				for i = 1, 20 do
					v858 = Stages:FindFirstChild("Stage" .. i)
					attribute = v858 and v858:GetAttribute("LaneZ")

					if typeof(attribute) == "number" then
						v856 = attribute - Z

						if math.abs(v856) < huge then
							n19 = i
							huge = math.abs(v856)
						end

						if -v44(Herd.ViewBehind, 120) < v856 and v856 < v44(Herd.ViewAhead, 450) then
							exitTo3 = 1

							break
						end
					end
				end

				if exitTo3 == 1 then
					repeat
						table.insert(t67, {
							s16,
							math.abs(v856)
						})
						exitTo2 = nil

						for i = 1, 20 do
							v858 = Stages:FindFirstChild("Stage" .. i)
							attribute = v858 and v858:GetAttribute("LaneZ")

							if typeof(attribute) == "number" then
								v856 = attribute - Z

								if math.abs(v856) < huge then
									n19 = i
									huge = math.abs(v856)
								end

								if -v44(Herd.ViewBehind, 120) < v856 and v856 < v44(Herd.ViewAhead, 450) then
									exitTo2 = 1

									break
								end
							end
						end
					until exitTo2 ~= 1
				end
			end

			table.sort(t67, function(p138, p139)
				return p138[2] < p139[2]
			end)

			if #t67 == 0 then
				t67 = { {
					n19,
					huge
				} }
			end

			for _, v in ipairs(t67) do
				if v44(Herd.MaxStagesDrawn, 6) <= #t66 then
					break
				end

				if not table.find(t66, v[1]) then
					table.insert(t66, v[1])
				end
			end

			return t66
		end
	}
end

do
	t65.run = function(p140)
		if os.clock() - t65.at < 5 then
			return false, "Already fixing, give it a few seconds."
		end

		t65.at = os.clock()

		local n20 = 0
		local HerdView = workspace:FindFirstChild("HerdView")
		local children = HerdView and HerdView:GetChildren() or {}

		for _, child in ipairs(children) do
			local attribute = child:GetAttribute("HerdId")

			if attribute ~= nil and t65.ids[attribute] then
				t65.ghost(child)
				t36.skip[child] = os.clock() + 120
				n20 += 1
			end
		end

		local v884 = t65.stages()

		if v884 and #v884 > 0 then
			v74("HerdWatch", v884)
		end

		local LuckySnipeSwitch = t11.client("LuckySnipeSwitch")

		if LuckySnipeSwitch and type(LuckySnipeSwitch.set) == "function" then
			pcall(LuckySnipeSwitch.set, v43("LuckySnipeOff") ~= true)
		end

		local Scope = t11.client("Scope")

		if Scope and v76(Scope.isActive) == true then
			pcall(Scope.exit)
		end

		t45.target = nil
		t65.gone = {}
		t2.goneFixes += 1

		if p140 and v32("hookGone") then
			task.spawn(t51.send, "Shots Were Saying It Got Away", "The script re-synced the animals with the server to fix it.\n**Server:** " .. game.JobId, 16347926)
		end

		local v887 = v40
		local s3 = "Snipe Fix"
		local v889 = p140 and "Your shots kept saying \"It got away!\", so I " or ""
		local v890 = n20 > 0

		if v890 then
			v890 = " and hid " .. n20 .. " ghost animal" .. (n20 == 1 and "" or "s")
		end

		v887(s3, v889 .. "re-synced the animals with the server" .. (v890 or "") .. ". If it still happens, rejoin the server.", "Success")

		return true
	end
end

do
	t65.byId = function(p141)
		local HerdView = workspace:FindFirstChild("HerdView")
		local children = HerdView and HerdView:GetChildren() or {}

		for _, child in ipairs(children) do
			if child:GetAttribute("HerdId") == p141 then
				return child
			end
		end

		return nil
	end
end

do
	t65.note = function(p142)
		local now = os.clock()

		table.insert(t65.gone, now)

		if p142 ~= nil then
			t65.ids[p142] = now

			local v896 = t65.byId(p142)

			if v896 then
				t65.ghost(v896)
				t36.skip[v896] = now + 120
			end
		end

		while t65.gone[1] and now - t65.gone[1] > 20 do
			table.remove(t65.gone, 1)
		end

		if #t65.gone >= 3 and now - t65.at > 25 and (v32("autoSnipe") or v32("autoFixGone")) then
			task.spawn(t65.run, true)
		end
	end
end

do
	t50.refused = function(p143, p144)
		local refusal = tostring(p144 or "")

		t50.refusal = refusal

		if refusal == "Wait" then
			t50.waitStreak = (t50.waitStreak or 0) + 1
			t50.waitUntil = os.clock() + math.min(0.6 * t50.waitStreak, 4)
		elseif refusal == "Event" then
			t50.waitUntil = os.clock() + 5
			t50.note = "Catching is paused during the event, waiting"
		elseif refusal == "Loading" then
			t50.waitUntil = os.clock() + 1.5
		elseif refusal == "Line" then
			t50.waitUntil = os.clock() + 1

			local Scope = t11.client("Scope")

			if Scope then
				pcall(Scope.exit)
			end
		end

		if refusal == "Gone" then
			t65.note(p143)
		end

		if p143 ~= nil and (refusal == "Far" or refusal == "Gone" or refusal == "Yours") then
			for _, v in ipairs(t36.list()) do
				if v.id == p143 then
					if refusal == "Far" then
						t36.far[v.model] = os.clock() + 20
					else
						t36.skip[v.model] = os.clock() + 30
					end
				end
			end
		end
	end
end

t52 = {
	phase = 1,
	setAt = 0,
	lastCatch = nil,
	lastCatchAt = 0
}

do
	t52.set = function(p145)
		if t52.phase == p145 then
			if p145 == 3 then
				t52.setAt = os.clock()
			end
		else
			local now = os.clock()

			t52.phase = p145
			t52.setAt = now
		end
	end
end

t52.caught = function(p146)
	local now = os.clock()

	t52.lastCatch = p146
	t52.lastCatchAt = now
	t52.set(4)
end

do
	t52.parent = function()
		local hui

		pcall(function()
			hui = gethui()
		end)

		if not hui then
			pcall(function()
				hui = game:GetService("CoreGui")
			end)
		end

		return hui
	end
end

do
	t52.panel = function(p147)
		local TextLabel = Instance.new("TextLabel")

		TextLabel.Name = "Steps"
		TextLabel.Size = UDim2.new(1, 0, 0, 18)
		TextLabel.BackgroundTransparency = 1
		TextLabel.Font = Enum.Font.GothamBold
		TextLabel.TextSize = 13
		TextLabel.RichText = true
		TextLabel.TextColor3 = Color3.fromRGB(170, 160, 200)
		TextLabel.TextStrokeTransparency = 0.4
		TextLabel.Parent = p147

		local Frame = Instance.new("Frame")

		Frame.Position = UDim2.new(0.1, 0, 0, 22)
		Frame.Size = UDim2.new(0.8, 0, 0, 8)
		Frame.BackgroundColor3 = Color3.fromRGB(30, 24, 50)
		Frame.BorderSizePixel = 0
		Frame.Parent = p147
		Instance.new("UICorner", Frame).CornerRadius = UDim.new(1, 0)

		local Frame2 = Instance.new("Frame")

		Frame2.Size = UDim2.fromScale(0, 1)
		Frame2.BackgroundColor3 = Color3.fromRGB(139, 92, 246)
		Frame2.BorderSizePixel = 0
		Frame2.Parent = Frame
		Instance.new("UICorner", Frame2).CornerRadius = UDim.new(1, 0)

		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.Position = UDim2.new(0, 0, 0, 34)
		TextLabel2.Size = UDim2.new(1, 0, 1, -34)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Font = Enum.Font.GothamBold
		TextLabel2.TextSize = 15
		TextLabel2.TextWrapped = true
		TextLabel2.TextYAlignment = Enum.TextYAlignment.Top
		TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel2.TextStrokeColor3 = Color3.fromRGB(40, 20, 70)
		TextLabel2.TextStrokeTransparency = 0.2
		TextLabel2.Parent = p147

		return {
			steps = TextLabel,
			fill = Frame2,
			label = TextLabel2
		}
	end
end

do
	t52.build = function()
		local Character = LocalPlayer.Character
		local Head = Character and Character:FindFirstChild("Head")

		if not Head then
			return false
		end

		if t52.gui and t52.gui.Parent and t52.gui.Adornee == Head and t52.screen and t52.screen.Parent then
			return true
		end

		t52.clear()

		local BillboardGui = Instance.new("BillboardGui")

		BillboardGui.Name = "NeoxSnipeInfo"
		BillboardGui.Size = UDim2.fromOffset(340, 100)
		BillboardGui.StudsOffset = Vector3.new(0, 4.2, 0)
		BillboardGui.AlwaysOnTop = true
		BillboardGui.LightInfluence = 0
		BillboardGui.MaxDistance = 300
		BillboardGui.Adornee = Head

		local ScreenGui = Instance.new("ScreenGui")

		ScreenGui.Name = "NeoxSnipeMeter"
		ScreenGui.ResetOnSpawn = false
		ScreenGui.IgnoreGuiInset = true
		ScreenGui.DisplayOrder = 50
		ScreenGui.Enabled = false

		local Frame = Instance.new("Frame")

		Frame.AnchorPoint = Vector2.new(0.5, 0)
		Frame.Position = UDim2.new(0.5, 0, 0, 64)
		Frame.Size = UDim2.fromOffset(360, 100)
		Frame.BackgroundColor3 = Color3.fromRGB(14, 11, 24)
		Frame.BackgroundTransparency = 0.35
		Frame.BorderSizePixel = 0
		Frame.Parent = ScreenGui
		Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 10)

		local UIPadding = Instance.new("UIPadding")

		UIPadding.PaddingTop = UDim.new(0, 8)
		UIPadding.PaddingLeft = UDim.new(0, 8)
		UIPadding.PaddingRight = UDim.new(0, 8)
		UIPadding.Parent = Frame
		t52.head = t52.panel(BillboardGui)
		t52.scr = t52.panel(Frame)

		local v914 = t52.parent()

		for _, v in ipairs({
			BillboardGui,
			ScreenGui
		}) do
			if not pcall(function()
				v.Parent = v914
			end) or not v.Parent then
				v.Parent = LocalPlayer:WaitForChild("PlayerGui")
			end
		end

		t52.gui = BillboardGui
		t52.screen = ScreenGui

		return true
	end
end

do
	t52.clear = function()
		for _, v in ipairs({
			t52.gui,
			t52.screen
		}) do
			if v then
				pcall(function()
					v:Destroy()
				end)
			end
		end

		t52.gui = nil
		t52.screen = nil
		t52.head = nil
		t52.scr = nil
	end
end

do
	local function state()
		local now = os.clock()

		if t12.afk() then
			return {
				"TRAINING",
				"SNIPE"
			}, 1, now % 2 / 2, Color3.fromRGB(96, 165, 250)
		end

		local t68 = {
			"FIND",
			"AIM",
			"SHOOT",
			"CATCH"
		}

		if t50.cutscene() or t52.phase == 4 and now - t52.setAt < 2.5 then
			return t68, 4, 1, Color3.fromRGB(80, 220, 120)
		end

		if not t50.scoped() then
			return t68, 1, 0.15 + 0.1 * math.sin(now * 4), Color3.fromRGB(139, 92, 246)
		end

		if t52.phase == 3 and now - t52.setAt < 1.2 then
			return t68, 3, math.clamp((now - t52.setAt) / 0.6, 0, 1), Color3.fromRGB(245, 158, 11)
		end

		if not t45.target then
			return t68, 1, 0.35 + 0.15 * math.sin(now * 3), Color3.fromRGB(139, 92, 246)
		end

		local v922 = math.max(v44(t3.shotDelay, 0.45), 0.45)

		return t68, 2, t50.blockedSince and 0.5 + 0.2 * math.sin(now * 6) or math.clamp((now - t50.lastShot) / v922, 0, 1), Color3.fromRGB(96, 165, 250)
	end

	t52.state = state
end

t52.text = function()
	local t69 = { t50.note or t12.afk() and "AFK training" or "Looking for animals" }
	local target = t45.target

	if target and not target.moth and target.model.Parent and not t12.afk() then
		table.insert(t69, "Target: " .. t36.label(target))
	elseif t52.lastCatch and os.clock() - t52.lastCatchAt < 30 then
		table.insert(t69, "Last catch: " .. t52.lastCatch)
	end

	table.insert(t69, "Caught " .. t2.catches .. "  |  Shots " .. t2.shots .. "  |  Accuracy " .. (t2.shots > 0 and math.floor(t2.catches / t2.shots * 100 + 0.5) .. "%" or "-"))

	return table.concat(t69, "\n")
end

do
	t52.paint = function(p148, p149, p150, p151, p152, p153)
		if not p148 then
			return
		end

		local t70 = {}

		for i, v in ipairs(p149) do
			table.insert(t70, i == p150 and "<font color=\"#FFFFFF\">" .. v .. "</font>" or v)
		end

		local text = table.concat(t70, "  >  ")

		if p148.steps.Text ~= text then
			p148.steps.Text = text
		end

		p148.fill.Size = UDim2.fromScale(math.clamp(p151, 0, 1), 1)

		if p148.fill.BackgroundColor3 ~= p152 then
			p148.fill.BackgroundColor3 = p152
		end

		if p148.label.Text ~= p153 then
			p148.label.Text = p153
		end
	end
end

do
	t52.step = function()
		if v32("hideMeter") or not v32("autoSnipe") and not v32("frostMoths") and not v32("autoAfk") then
			if t52.gui then
				t52.clear()
			end

			return
		end

		if not t52.build() then
			return
		end

		local v929, v930, v931, v932 = t52.state()
		local v933 = t52.text()

		t52.paint(t52.head, v929, v930, v931, v932, v933)

		local Adornee = t52.gui and t52.gui.Adornee
		local v935 = t50.scoped() or workspace.CurrentCamera and Adornee and (workspace.CurrentCamera.CFrame.Position - Adornee.Position).Magnitude > 60

		t52.screen.Enabled = v935 and true or false

		if v935 then
			t52.paint(t52.scr, v929, v930, v931, v932, v933)
		end
	end
end

local t71 = {
	last = nil,
	still = 0,
	busy = function()
		if t50.scoped() or t50.cutscene() or t12.afk() or t50.lineBusy() or t50.black() then
			return true
		end

		if t60 and t60.fighting() then
			return true
		end

		local EggHatch = t11.client("EggHatch")

		if EggHatch and v76(EggHatch.isPlaying) == true then
			return true
		end

		local Takeover = t11.client("Takeover")

		if Takeover and type(Takeover.active) == "function" then
			for _, v in ipairs({
				"AdminAfkDrop",
				"SnowGlobeCutscene",
				"FrostCatch",
				"ScopeLine"
			}) do
				if v76(Takeover.active, v) == true then
					return true
				end
			end
		end

		return false
	end,
	reset = function()
		local v941 = v58()

		if not workspace.CurrentCamera or not v941 then
			return false
		end

		workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
		workspace.CurrentCamera.CameraSubject = v941
		pcall(function()
			UserInputService.MouseBehavior = Enum.MouseBehavior.Default
			UserInputService.MouseIconEnabled = true
		end)
		t2.camFixes += 1

		return true
	end
}

do
	t71.step = function()
		if not workspace.CurrentCamera or not t12.alive() then
			t71.last = nil
			t71.still = 0

			return
		end

		if workspace.CurrentCamera.CameraType ~= Enum.CameraType.Scriptable or t71.busy() then
			t71.last = nil
			t71.still = 0

			return
		end

		local CFrame_ = workspace.CurrentCamera.CFrame
		local ok = not (not not t71.last and (CFrame_.Position - t71.last.Position).Magnitude < 0.05)

		if not ok then
			ok = not (CFrame_.LookVector:Dot(t71.last.LookVector) > 0.9999)
		end

		if ok then
			t71.still = 0
		else
			t71.still += 0.5
		end

		t71.last = CFrame_

		if t71.still >= 2 then
			t71.last = nil
			t71.still = 0
			t71.reset()
		end
	end
end

local t72

t72 = {
	list = function()
		local GunShop = t11.shared("GunShop")

		return GunShop and type(GunShop.Guns) == "table" and GunShop.Guns or {}
	end,
	owned = function()
		local t73 = {}
		local OwnedGuns = v43("OwnedGuns") or ""

		for match in tostring(OwnedGuns):gmatch("%d+") do
			t73[tonumber(match)] = true
		end

		t73[t12.gunId()] = true

		return t73
	end,
	bestOwned = function()
		local v949 = t72.owned()
		local v950
		local v951

		for _, v in ipairs(t72.list()) do
			local v954 = v[1]
			local v955 = v44(v[4], 0)

			if v949[v954] and (not v950 or v951 < v955) then
				v950 = v954
				v951 = v955
			end
		end

		return v950
	end,
	nextBuy = function()
		local v956 = t72.owned()
		local t74

		for _, v in ipairs(t72.list()) do
			local v960 = v[1]
			local v961 = v44(v[4], 0)

			if not v956[v960] and v254(v961) and (not t74 or t74[2] < v961) then
				t74 = {
					v960,
					v961,
					v[2]
				}
			end
		end

		return t74
	end,
	nextAny = function()
		local v962 = t72.owned()

		for _, v in ipairs(t72.list()) do
			if not v962[v[1]] then
				return v
			end
		end

		return nil
	end
}

do
	t72.name = function(p154)
		for _, v in ipairs(t72.list()) do
			if v[1] == p154 then
				return v[2]
			end
		end

		return "Gun " .. tostring(p154)
	end
end

do
	t72.pad = function()
		local Spawn = workspace:FindFirstChild("Spawn")
		local GunShop = Spawn and Spawn:FindFirstChild("GunShop")
		local GunShopPad = GunShop and GunShop:FindFirstChild("GunShopPad")

		if GunShopPad then
			return GunShopPad
		end

		local GunShop2 = t11.shared("GunShop")
		local v971 = CollectionService
		local GetTagged = CollectionService.GetTagged
		local PadTag = GunShop2 and GunShop2.PadTag or "GunShopPad"

		for _, v in ipairs(GetTagged(v971, PadTag)) do
			if v:IsA("BasePart") then
				return v
			end
		end

		return nil
	end
end

t72.wants = function()
	if v32("autoBuyGuns") and t72.nextBuy() then
		return true
	end

	if not v32("autoBuyGuns") and not v32("equipBestGun") then
		return false
	end

	local v976 = t72.bestOwned()

	return v976 ~= nil and v976 ~= t12.gunId()
end

do
	t72.trip = function(p155)
		local v977 = t72.pad()

		if not v977 or v41("guntrip", 8) then
			return false
		end

		local v978 = p155 or function()
			return v32("autoBuyGuns")
		end

		t50.note = "Teleporting to the gun shop"

		if not t27.to(v977.Position, 6, 25, v978) then
			return false
		end

		local v979 = false
		local n21 = 1
		local v981 = v32("autoBuyGuns") and 25 or 0

		for i = n21, v981 do
			local v983 = t72.nextBuy()

			if v983 then
				local v984 = tostring(v43("OwnedGuns") or "")

				v74("GunShopBuy", v983[1])

				local now = os.clock()

				while tostring(v43("OwnedGuns") or "") == v984 and os.clock() - now < 2 do
					task.wait(0.1)
				end

				if tostring(v43("OwnedGuns") or "") ~= v984 then
					v979 = true
					t2.gunsBought += 1

					continue
				end
			end

			break
		end

		local v986 = t72.bestOwned()

		if v986 and v986 ~= t12.gunId() then
			v74("GunShopEquip", v986)
			task.wait(0.5)
		end

		return v979
	end
end

do
	t72.label = function(p156)
		return tostring(p156[2]) .. "  ($" .. v53(v44(p156[4], 0)) .. ")"
	end
end

do
	t72.byLabel = function(p157)
		for _, v in ipairs(t72.list()) do
			if t72.label(v) == p157 or v[2] == p157 then
				return v
			end
		end

		return nil
	end
end

do
	t72.visit = function(p158)
		local v989 = t72.pad()

		if not v989 then
			return false, "Gun shop not found."
		end

		if not t27.to(v989.Position, 6, 25, function()
			return true
		end) then
			return false, "Could not reach the gun shop."
		end

		return p158()
	end
end

t72.buyOne = function(p159)
	if not p159 then
		return false, "Pick a gun first."
	end

	if t72.owned()[p159[1]] then
		return t72.equipOne(p159)
	end

	if t12.money() < v44(p159[4], 0) then
		return false, "You need $" .. v53(v44(p159[4], 0) - t12.money()) .. " more."
	end

	local function v990()
		local v991 = tostring(v43("OwnedGuns") or "")

		v74("GunShopBuy", p159[1])

		local now = os.clock()

		while tostring(v43("OwnedGuns") or "") == v991 and os.clock() - now < 2 do
			task.wait(0.1)
		end

		if tostring(v43("OwnedGuns") or "") == v991 then
			return false, "The shop did not accept the purchase."
		end

		t2.gunsBought += 1
		v74("GunShopEquip", p159[1])

		return true, "Bought and equipped " .. p159[2] .. "."
	end

	return t72.visit(v990)
end
t72.equipOne = function(p160)
	if not p160 then
		return false, "Pick a gun first."
	end

	if not t72.owned()[p160[1]] then
		return false, "You don't own " .. p160[2] .. " yet."
	end

	if t12.gunId() ~= p160[1] then
		local function v993()
			v74("GunShopEquip", p160[1])
			task.wait(0.5)

			return t12.gunId() == p160[1], t12.gunId() == p160[1] and "Equipped " .. p160[2] .. "." or "The shop did not equip it."
		end

		return t72.visit(v993)
	end

	return true, p160[2] .. " is already equipped."
end

do
	t62 = {
		levels = function()
			local AfkStation = t11.shared("AfkStation")

			return AfkStation and type(AfkStation.Levels) == "table" and AfkStation.Levels or {}
		end,
		level = function()
			local AfkStation = t11.shared("AfkStation")

			return v44(v43(AfkStation and AfkStation.LevelAttribute or "AfkTargetLevel"), 1)
		end
	}
end

do
	t62.nextPrice = function()
		local v996 = t62.levels()[t62.level() + 1]

		return v996 and tonumber(v996.Price) or nil
	end
end

t62.station = function()
	local AfkStations = workspace:FindFirstChild("AfkStations")
	local v998 = AfkStations and AfkStations:FindFirstChild(tostring(LocalPlayer.UserId))

	if v998 or not AfkStations then
		return v998
	end

	for _, child in ipairs(AfkStations:GetChildren()) do
		if child:GetAttribute("Owner") == LocalPlayer.UserId then
			return child
		end
	end

	return nil
end
t62.zonePos = function()
	local v1001 = t62.station()
	local Zone = v1001 and v1001:FindFirstChild("Zone")

	if not Zone then
		return nil
	end

	if Zone:IsA("BasePart") then
		return Zone.Position
	end

	local ok, result = pcall(Zone.GetPivot, Zone)

	return ok and result.Position or nil
end
t62.step = function()
	if not v32("autoAfk") or v32("autoSnipe") then
		return
	end

	if t12.afk() then
		t50.note = "AFK training"
		task.wait(0.5)

		return
	end

	if t50.scoped() then
		pcall(t11.client("Scope").exit)
		task.wait(0.5)

		return
	end

	t24.holdGun()

	local v1005 = t62.zonePos()

	if not v1005 then
		t50.note = "Looking for your AFK station"
		task.wait(1)

		return
	end

	t50.note = "Teleporting to your AFK station"
	t27.to(v1005, 2, 25, function()
		local v1006 = v32("autoAfk")

		return v1006 and not v32("autoSnipe") and not t12.afk()
	end)

	local now = os.clock()

	while v32("autoAfk") and not t12.afk() and os.clock() - now < 3 do
		task.wait(0.1)
	end
end
t62.go = function(p161)
	if t12.afk() then
		return true
	end

	if t50.scoped() then
		pcall(t11.client("Scope").exit)
		task.wait(0.5)
	end

	t24.holdGun()

	local v1008 = t62.zonePos()

	if not v1008 then
		return false
	end

	t50.note = "Teleporting to your AFK station"
	t27.to(v1008, 2, 25, function()
		return p161() and not t12.afk()
	end)

	local now = os.clock()

	while true do
		if p161() then
			if not t12.afk() and os.clock() - now < 3 then
				task.wait(0.1)

				continue
			end

			break
		end

		break
	end

	return t12.afk()
end
t62.tapButton = function()
	local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
	local AfkStation = PlayerGui and PlayerGui:FindFirstChild("AfkStation")

	if AfkStation and AfkStation:IsA("ScreenGui") then
		if AfkStation.Enabled then
			local v1012, v1013, v1014 = ipairs(AfkStation:GetChildren())
			local v1015 = geniter(v1012, v1013, v1014)

			while true do
				local v1016 = table.pack(v1015())

				if not v1016[1] then
					break
				end

				local v1017 = v1016[3]

				if v1017.Name ~= "Tap" then
					continue
				end

				while true do
					local Button = v1017:FindFirstChild("Button")

					if not Button then
						break
					end

					if Button:IsA("GuiButton") and Button.Active then
						return Button
					end

					while true do
						local v1019 = table.pack(v1015())

						if v1019[1] then
							v1017 = v1019[3]

							if v1017.Name == "Tap" then
								break
							end
						else
							return nil
						end
					end
				end
			end

			return nil
		end
	end

	return nil
end
t62.seen = setmetatable({}, {
	__mode = "k"
})

do
	t62.boost = function()
		if not t12.afk() then
			return
		end

		local v1020 = t62.tapButton()

		if not v1020 then
			return
		end

		local now = os.clock()
		local v1022 = t62.seen[v1020]

		if not v1022 then
			t62.seen[v1020] = now + t46.rand(0.45, 1.3)

			return
		end

		if now < v1022 or not v1020.Parent or not v1020.Visible then
			return
		end

		t62.seen[v1020] = math.huge

		if t46.click(v1020.AbsolutePosition + v1020.AbsoluteSize / 2 + GuiService:GetGuiInset() + Vector2.new(t46.rand(-v1020.AbsoluteSize.X * 0.2, v1020.AbsoluteSize.X * 0.2), t46.rand(-v1020.AbsoluteSize.Y * 0.2, v1020.AbsoluteSize.Y * 0.2))) then
			t2.afkTaps += 1
		end
	end
end

local t75 = {
	near = function()
		local v1024, v1025 = t28.area()
		local v1026 = v51()

		if not v1024 or not v1026 then
			return false
		end

		local v1027 = v1024:PointToObjectSpace(v1026.Position)

		return math.abs(v1027.X) < v1025.X / 2 + 22 and math.abs(v1027.Z) < v1025.Z / 2 + 22
	end,
	placeEgg = function(p162)
		local v1028 = t24.equippedCount()

		if t24.maxEquipped() <= v1028 then
			return false
		end

		local key = next(t24.eggs())

		if not key then
			return false
		end

		if not t28.area() then
			return false
		end

		local v1030 = v51()

		if not v1030 then
			return false
		end

		local v1031 = t28.spotNear(v1030.Position)

		if not v1031 then
			return false
		end

		if (v1031 - v1030.Position).Magnitude > 22 then
			t50.note = "Teleporting into your pen"
			t27.to(v1031, 4, 12, p162)

			local v1032 = v51()

			if not v1032 then
				return false
			end

			v1031 = t28.spotNear(v1032.Position)
		end

		if t12.heldEgg() ~= key then
			t24.send("HoldEgg", key)

			local now = os.clock()

			while t12.heldEgg() ~= key and os.clock() - now < 1.5 do
				task.wait(0.05)
			end
		end

		if t12.heldEgg() ~= key then
			return false
		end

		t50.note = "Placing " .. v45(key) .. " egg"

		local v1034 = t24.eggs()[key] or 0

		t24.send("PlaceEgg", v1031)

		local now = os.clock()

		while v1034 <= (t24.eggs()[key] or 0) and os.clock() - now < 1.5 do
			task.wait(0.05)
		end

		if not ((t24.eggs()[key] or 0) < v1034) then
			return false
		end

		t2.eggsPlaced += 1

		return true
	end
}

t50.between = function()
	if t72.wants() then
		if not v41("gunwant", 20) then
			t72.trip(function()
				return v32("autoSnipe") and (v32("autoBuyGuns") or v32("equipBestGun"))
			end)

			return true
		end
	end

	if not v32("autoPlaceEggs") or not (t24.eggCount() > 0) or not (t24.equippedCount() < t24.maxEquipped()) or not t75.near() or v41("eggplace", 2) then
		return false
	end

	t75.placeEgg(function()
		return v32("autoSnipe") and v32("autoPlaceEggs")
	end)
	t24.holdGun()

	return true
end
t50.tryHop = function()
	if not v32("hopNoAnimals") or not t50.hop or not t50.noTargetSince then
		return false
	end

	if os.clock() - t50.noTargetSince < v44(t3.hopAfter, 90) or v41("hopnow", 30) then
		return false
	end

	t50.note = "No good animals here, hopping servers"
	t50.noTargetSince = os.clock()
	t50.hop()
	task.wait(5)

	return true
end

do
	t50.idle = function()
		t50.noTargetSince = t50.noTargetSince or os.clock()

		local v1036 = os.clock() - t50.noTargetSince

		t50.note = t36.why()

		if t50.tryHop() then
			return
		end

		if t50.trainIdle() and v1036 >= 8 and t50.afkOk() then
			t50.note = "Nothing to snipe, going to AFK train"
			pcall(t11.client("Scope").exit)
			task.wait(0.5)

			return
		end

		task.wait(0.2)
	end
end

t50.backpackFull = function()
	if t24.bag() < t24.maxPets() then
		t50.fullWarned = false
		t50.fullBlocked = false

		return false
	end

	t50.fullBlocked = true

	if v32("sellWhenFull") then
		if (next(t3.sellTiers or {}) ~= nil or v32("sellWorse")) and not v41("fullsell", 5) then
			t50.note = "Backpack full, selling"

			if t63.run(true) > 0 then
				return true
			end
		end
	end

	if not t50.fullWarned then
		t50.fullWarned = true
		v40("Snipe", "Your backpack is full. Sell pets or turn on Sell When Backpack Is Full.", "Warning")

		if t50.onFull then
			task.spawn(t50.onFull)
		end
	end

	t50.note = "Backpack full, sell some pets to keep sniping"
	t45.target = nil

	if t50.afkOk() and (t50.trainIdle() or v32("goalAfk")) then
		t62.go(function()
			return v32("autoSnipe") and t24.bag() >= t24.maxPets()
		end)
	else
		task.wait(1)
	end

	return true
end

do
	t63 = {
		set = function(p163)
			local t76 = {}

			if type(p163) == "table" then
				for k, v in pairs(p163) do
					if type(k) == "number" then
						t76[v] = true
					elseif v then
						t76[k] = true
					end
				end
			elseif type(p163) == "string" then
				t76[p163] = true
			end

			return t76
		end,
		plan = function()
			local v1040 = t24.pets()
			local sellTiers = t3.sellTiers or {}
			local v1042 = v32("sellWorse") and t31.full() and t31.weakest() or nil

			if next(sellTiers) == nil and not v1042 and not v32("sellDupes") then
				return {}, 0, t24.bag()
			end

			local t77 = {}

			for _, v in ipairs(v1040) do
				table.insert(t77, v)
			end

			table.sort(t77, function(p164, p165)
				return v44(p164.Cash, 0) > v44(p165.Cash, 0)
			end)

			local v1046 = v44(t3.keepTop, 0)
			local keepMuts = t3.keepMuts or {}
			local v1048 = v44(t3.keepSize, 0)
			local t78 = {}

			if v32("sellDupes") then
				for _, v in ipairs(v1040) do
					local v1052 = t78[v.Animal]

					if v1052 then
						local v1053 = v44(v.Cash, 0)

						if not (v44(v1052.Cash, 0) < v1053) then
							continue
						end
					end

					t78[v.Animal] = v
				end
			end

			local t79 = {}
			local n22 = 0

			for i, v in ipairs(t77) do
				if v1046 < i and not v.Equipped and not v.NoSell then
					local tier = t13.of(tostring(v.Animal)).tier
					local Mutation = v.Mutation
					local v1060 = v163(v)
					local v1061 = Mutation and keepMuts[Mutation] or v1048 > 0 and v1060 >= v1048
					local v1062 = v1042 ~= nil and v44(v.Cash, 0) < v44(v1042.Cash, 0)
					local v1063 = v32("sellDupes") and t78[v.Animal] ~= nil and t78[v.Animal].Id ~= v.Id

					if (sellTiers[tier] or v1062 or v1063) and not v1061 then
						table.insert(t79, v.Id)
						n22 += v44(v.Sell, 0)
					end
				end
			end

			return t79, n22, t24.bag()
		end
	}
end

do
	t63.run = function(p166)
		local v1064, v1065, v1066 = t63.plan()

		if #v1064 == 0 then
			return 0, 0
		end

		if not p166 and v1066 <= v44(t3.sellWhenAbove, 0) then
			return 0, 0
		end

		for _, v in ipairs(v1064) do
			t24.send("Sell", v)
			task.wait(t46.rand(0.22, 0.45))
		end

		t2.sold += #v1064
		t2.soldMoney += v1065

		return #v1064, v1065
	end
end

local t80 = {
	farm = function()
		local v1070 = t28.nextPrice()

		if v254(v1070) then
			v74("FarmUpgrade")
			t2.upgrades += 1
		end
	end,
	afk = function()
		local v1071 = t62.nextPrice()

		if v254(v1071) then
			v74("AfkUpgrade", t62.level() + 1)
			t2.upgrades += 1
		end
	end
}
local t81

t81 = {
	note = "Idle",
	count = function()
		local v1073 = t24.state()
		local Hats = v1073 and type(v1073.Hats) == "table" and v1073.Hats or {}
		local n23 = 0

		for _, Hat in pairs(Hats) do
			n23 += v44(Hat, 0)
		end

		return n23, Hats
	end,
	target = function()
		local v1078

		for _, v in ipairs(t24.pets()) do
			if v.Equipped and not v.Hat and v.Boost == nil then
				if v1078 then
					local v1081 = v44(v.Cash, 0)

					if not (v44(v1078.Cash, 0) < v1081) then
						continue
					end
				end

				v1078 = v
			end
		end

		return v1078
	end,
	step = function()
		local v1082, v1083 = t81.count()

		if v1082 <= 0 then
			t81.note = "You have no hats"

			return
		end

		local v1084 = t81.target()

		if not v1084 then
			t81.note = "Every pet in your pen already has a hat"

			return
		end

		if t50.scoped() or t50.cutscene() or t12.afk() or v41("puthat") then
			return
		end

		local v1085

		for k, v in pairs(v1083) do
			if v44(v, 0) > 0 then
				v1085 = k

				break
			end
		end

		if not v1085 then
			return
		end

		v41("puthat", 4)
		t81.note = "Putting a hat on your best pet"
		t24.send("HoldHat", v1085)

		local now = os.clock()

		while v43("HeldHat") ~= v1085 and os.clock() - now < 1.5 do
			task.wait(0.05)
		end

		t24.send("PutHat", v1084.Id)
		task.wait(0.6)

		if v43("HeldHat") ~= nil then
			t24.send("Hold", nil)
		end

		t2.hats += 1
		t81.note = "Put a hat on a pet"
	end
}

local t82 = {
	passMod = function()
		return t11.shared("ChristmasPass")
	end
}

do
	t82.passOpen = function()
		local v1090 = t82.passMod()

		if not v1090 then
			return false
		end

		local now = os.time()

		pcall(function()
			now = workspace:GetServerTimeNow()
		end)

		local v1092 = type(v1090.Ends) == "number" and now < v1090.Ends + v44(v1090.Grace, 0)

		return v1092
	end
end

t82.claimable = function()
	local v1093 = t82.passMod()
	local v1094 = t33.passData()
	local t83 = {
		tiers = {},
		hourly = {},
		daily = {}
	}

	if not v1093 or not v1094 then
		return t83
	end

	local v1096 = math.clamp(math.floor(v44(v1094.XP, 0) / v44(v1093.TierXP, 500)), 0, v44(v1093.Tiers, 50))
	local v1097 = v1094.Premium == true or v1094.Plus == true

	local function v1098(p167, p168)
		return type(p167) == "string" and string.sub(p167, p168, p168) == "1"
	end

	for i = 1, v1096 do
		if not v1098(v1094.Free, i) then
			table.insert(t83.tiers, {
				"Free",
				i
			})
		end

		if v1097 and not v1098(v1094.Prem, i) then
			table.insert(t83.tiers, {
				"Premium",
				i
			})
		end
	end

	local function v1100(p169, p170)
		local v1101 = type(p169) == "table" and p169 or {}

		for i, v in ipairs(v1101) do
			if not (type(v) ~= "table" or v.Claimed) then
				local v1104 = v44(v.Got, 0)

				if v44(v.Goal, 1) <= v1104 then
					table.insert(p170, i)
				end
			end
		end
	end

	v1100(v1094.Slots, t83.hourly)
	v1100(type(v1094.Daily) == "table" and v1094.Daily.Slots or nil, t83.daily)

	return t83
end

do
	t82.pass = function()
		if not t82.passOpen() then
			return 0
		end

		local v1105 = t82.claimable()
		local n24 = 0

		for _, v in ipairs(v1105.daily) do
			v74("ChristmasPass", "Daily", v)
			n24 += 1
			task.wait(0.3)
		end

		for _, v in ipairs(v1105.hourly) do
			v74("ChristmasPass", "Quest", v)
			n24 += 1
			task.wait(0.3)
		end

		for _, tier in ipairs(v1105.tiers) do
			v74("ChristmasPass", "Tier", tier[1], tier[2])
			n24 += 1
			task.wait(0.3)
		end

		if n24 > 0 then
			t2.passClaims += n24
		end

		return n24
	end
end

do
	t82.passText = function()
		local v1113 = t82.passMod()
		local v1114 = t33.passData()

		if not v1113 or not v1114 then
			return "The Christmas Pass is not open"
		end

		local v1115 = v44(v1114.XP, 0)
		local v1116 = v44(v1113.TierXP, 500)
		local v1117 = v44(v1113.Tiers, 50)
		local v1118 = math.clamp(math.floor(v1115 / v1116), 0, v1117)
		local v1119 = t82.claimable()
		local v1121 = "Tier: " .. v1118 .. " / " .. v1117 .. (v1118 < v1117 and "  (" .. v53(v1115 % v1116) .. " / " .. v53(v1116) .. " XP to the next)" or "")
		local v1122 = "Candy Canes: " .. v53(v44(v43("CandyCanes"), 0))
		local premiumPass = (v1114.Premium == true or v1114.Plus == true) and "Yes"

		premiumPass = premiumPass or "No"

		local v1124 = "Ready To Claim: " .. #v1119.tiers + #v1119.hourly + #v1119.daily
		local t84 = {
			v1121,
			v1122,
			"Premium Pass: " .. premiumPass,
			v1124
		}

		return table.concat(t84, "\n")
	end
end

t82.SHOP_NAMES = {
	"Aurora Egg",
	"Mystery Egg",
	"Pass XP",
	"x2 Training",
	"x2 Money",
	"Range Pack",
	"Money Pack"
}
t82.shop = function()
	local v1125 = t82.passMod()

	if not v1125 or type(v1125.Shop) ~= "table" or not t82.passOpen() then
		return 0
	end

	local caneItems = t3.caneItems or {}
	local v1127 = v44(v43("CandyCanes"), 0)
	local v1128 = v44(t3.keepCanes, 0)
	local n25 = 0

	for _, v in ipairs(v1125.Shop) do
		if type(v) == "table" and caneItems[v.Name] and not v41("cane:" .. tostring(v.Id)) then
			local v1132 = v44(v.Price, math.huge)

			if v1128 <= v1127 - v1132 then
				v41("cane:" .. tostring(v.Id), v.Daily and 120 or 3)
				v74("ChristmasPass", "Buy", v.Id)
				v1127 -= v1132
				n25 += 1
				task.wait(0.4)
			end
		end
	end

	if n25 > 0 then
		t2.caneBuys += n25
	end

	return n25
end
t82.offline = function()
	v74("OfflineEarnings", "claim")
end

do
	t82.chest = function()
		if v43("FreeChestClaimed") ~= true then
			v74("FreeChestClaim")
		end
	end
end

t82.trails = function()
	local AnimalIndex = t11.shared("AnimalIndex")
	local v1134 = AnimalIndex and v76(AnimalIndex.stages)
	local v1135 = type(v1134) == "table" and v1134 or {}

	for _, v in ipairs(v1135) do
		if type(v) == "table" and v.Name then
			v74("ClaimTrail", v.Name)
			task.wait(0.15)
		end
	end
end

do
	t82.redeem = function(p171)
		local RedeemCode = v72("RedeemCode")

		if not RedeemCode then
			return false, "Codes are not available."
		end

		local ok, result = pcall(RedeemCode.InvokeServer, RedeemCode, p171)

		if not ok then
			return false, tostring(result)
		end

		if type(result) == "table" then
			result = result.Text or result.Message or result.Ok and "Redeemed" or "Not valid"
		end

		return true, tostring(result)
	end
end

local t85

do
	t85 = {
		pen = function()
			local v1142 = t28.front()

			if v1142 then
				return v1142.Position
			end

			local v1143 = t28.area()

			return v1143 and v1143.Position or nil
		end,
		line = function()
			return (t50.zonePos())
		end,
		gunShop = function()
			local v1144 = t72.pad()

			return v1144 and v1144.Position or nil
		end,
		sellShop = function()
			local Spawn = workspace:FindFirstChild("Spawn")
			local v1146 = Spawn
			local SellPad

			if v1146 then
				local SellShop = Spawn:FindFirstChild("SellShop")

				SellPad = SellShop and SellShop:FindFirstChild("SellPad")
			else
				SellPad = v1146
			end

			return SellPad and SellPad.Position or nil
		end,
		afk = function()
			return t62.zonePos()
		end
	}
end

do
	t85.walk = function(p172)
		local v1149 = t85[p172]
		local v1150 = v1149 and v1149()

		if not v1150 then
			return false, "Could not find that spot."
		end

		if t50.scoped() then
			pcall(t11.client("Scope").exit)
			task.wait(0.4)
		end

		if t12.afk() then
			v74("AfkLeave")
			task.wait(0.6)
		end

		local v1151 = t27.to(v1150, 4, 40, function()
			return true
		end)
		local v1152 = v1151
		local v1153 = v1151 and "Arrived." or "Could not get there."

		return v1152, v1153
	end
end

local t86 = {
	set = function(p173, p174)
		LocalPlayer:SetAttribute(p173, p174)
		v74("SetPetVisibility", p173, p174)
	end
}
local t87 = {
	animals = {},
	MAX_HIGHLIGHTS = 28
}

do
	t87.step = function()
		local t88 = {}
		local t89 = {}
		local v1158 = t36.origin()

		if v32("animalEsp") then
			for _, v in ipairs(t36.list()) do
				if not v32("onlyWantedEsp") or t36.allowed(v) and t36.inReach(v) then
					t88[v.model] = true
					table.insert(t89, v)

					local v1161 = t87.animals[v.model]

					if not v1161 or not v1161.hl.Parent or not v1161.bb.Parent then
						if v1161 then
							pcall(function()
								v1161.hl:Destroy()
								v1161.bb:Destroy()
							end)
						end

						local color3 = t13.color(v.name) or Color3.fromRGB(235, 235, 245)
						local Highlight = Instance.new("Highlight")

						Highlight.FillColor = color3
						Highlight.OutlineColor = color3
						Highlight.FillTransparency = 0.65
						Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
						Highlight.Enabled = false
						Highlight.Adornee = v.model
						Highlight.Parent = v.model

						local BillboardGui = Instance.new("BillboardGui")

						BillboardGui.AlwaysOnTop = true
						BillboardGui.Size = UDim2.fromOffset(240, 30)
						BillboardGui.StudsOffset = Vector3.new(0, 4, 0)
						BillboardGui.Adornee = v.part
						BillboardGui.MaxDistance = 5000
						BillboardGui.Parent = v.model

						local TextLabel = Instance.new("TextLabel")

						TextLabel.BackgroundTransparency = 1
						TextLabel.Size = UDim2.fromScale(1, 1)
						TextLabel.Font = Enum.Font.GothamBold
						TextLabel.TextSize = v44(t3.espSize, 13)
						TextLabel.TextStrokeTransparency = 0.4
						TextLabel.TextColor3 = color3
						TextLabel.Parent = BillboardGui
						v1161 = {
							hl = Highlight,
							bb = BillboardGui,
							tl = TextLabel
						}
						t87.animals[v.model] = v1161
					end

					local target = t45.target ~= nil and t45.target.model == v.model
					local v1167 = t36.inReach(v) and "" or "  (out of range)"

					v1161.target = target

					local v1168 = v44(t3.espSize, 13)

					if v1161.tl.TextSize ~= v1168 then
						v1161.tl.TextSize = v1168
						v1161.bb.Size = UDim2.fromOffset(v1168 * 19, v1168 * 2.4)
					end

					local v1169 = v32("espNoDistance") and "" or "  " .. math.floor((v.part.Position - v1158).Magnitude + 0.5) .. "m"
					local text = (target and ">> " or "") .. t36.label(v) .. v1169 .. v1167

					if v1161.tl.Text ~= text then
						v1161.tl.Text = text
					end
				end
			end
		end

		table.sort(t89, function(p175, p176)
			local v1171 = t87.animals[p175.model]
			local v1172 = t87.animals[p176.model]

			if (v1171 and v1171.target) == (v1172 and v1172.target) then
				return t13.of(p175.name).cash > t13.of(p176.name).cash
			end

			return v1171 and v1171.target or false
		end)

		for i, v in ipairs(t89) do
			local v1175 = t87.animals[v.model]

			if v1175 then
				local enabled = i <= t87.MAX_HIGHLIGHTS and not v32("espNoOutline")

				if v1175.hl.Enabled ~= enabled then
					v1175.hl.Enabled = enabled
				end
			end
		end

		for k, animal in pairs(t87.animals) do
			if not t88[k] then
				pcall(function()
					animal.hl:Destroy()
					animal.bb:Destroy()
				end)
				t87.animals[k] = nil
			end
		end
	end
end

do
	t87.clear = function()
		for k, animal in pairs(t87.animals) do
			pcall(function()
				animal.hl:Destroy()
				animal.bb:Destroy()
			end)
			t87.animals[k] = nil
		end
	end
end

local t90

t90 = {
	saved = nil,
	apply = function(p177)
		if p177 and not t90.saved then
			t90.saved = {
				shadows = Lighting.GlobalShadows
			}
			pcall(function()
				t90.saved.quality = settings().Rendering.QualityLevel
				settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
			end)
			Lighting.GlobalShadows = false
		elseif not p177 and t90.saved then
			local saved = t90.saved

			t90.saved = nil
			Lighting.GlobalShadows = saved.shadows
			pcall(function()
				if saved.quality then
					settings().Rendering.QualityLevel = saved.quality
				end
			end)
		end
	end
}

local t91 = {
	fovSaved = nil
}

do
	t91.fov = function()
		if not workspace.CurrentCamera or t50.scoped() then
			return
		end

		if v32("fovOn") then
			t91.fovSaved = t91.fovSaved or workspace.CurrentCamera.FieldOfView
			workspace.CurrentCamera.FieldOfView = v44(t3.fov, 90)
		elseif t91.fovSaved then
			workspace.CurrentCamera.FieldOfView = t91.fovSaved
			t91.fovSaved = nil
		end
	end
end

local t92

do
	t92 = {
		snapshot = function()
			t2.start = {
				money = t12.money(),
				points = t12.points()
			}
			t2.startClock = os.clock()
			t2.catches = 0
			t2.shots = 0
			t2.mutated = 0
			t2.best = nil
			t2.sold = 0
			t2.soldMoney = 0
			t2.upgrades = 0
			t2.passClaims = 0
			t2.caneBuys = 0
			t2.goneFixes = 0
			t2.afkTaps = 0
			t2.hats = 0
			t2.gunsBought = 0
			t2.eggsPlaced = 0
			t2.claims = 0
			t2.recent = {}
			t2.byTier = {}
			t2.moths = 0
			t2.frozen = 0
			t2.freezeTries = 0
			t2.frostClaims = 0
			t2.globeShots = 0
		end,
		perHour = function(p178)
			return p178 / math.max((os.clock() - t2.startClock) / 3600, 0.00027777777777777778)
		end,
		accuracy = function()
			if t2.shots == 0 then
				return "-"
			end

			return math.floor(math.min(t2.catches / t2.shots, 1) * 100 + 0.5) .. "%"
		end,
		session = function()
			local v1185 = t12.money() - v44(t2.start.money, t12.money())
			local v1186 = t12.points() - v44(t2.start.points, t12.points())
			local best = t2.best
			local v1189 = "Time Played: " .. v46(os.clock() - t2.startClock)
			local v1190 = "Money Earned: $" .. v53(v1185) .. "  |  $" .. v53(t92.perHour(v1185)) .. " per hour"
			local v1191 = "Animals Caught: " .. t2.catches .. "  |  " .. v53(t92.perHour(t2.catches)) .. " per hour"
			local v1192 = "Shots: " .. t2.shots .. "  |  Accuracy: " .. t92.accuracy()
			local v1193 = "Mutated Catches: " .. t2.mutated
			local text = best and best.text or "None yet"
			local v1195 = "Scope Points Gained: " .. v53(v1186) .. "  |  " .. v53(t92.perHour(v1186)) .. " per hour"
			local v1196 = "Pets Sold: " .. t2.sold .. "  |  $" .. v53(t2.soldMoney)
			local v1197 = "Upgrades Bought: " .. t2.upgrades .. "  |  Guns Bought: " .. t2.gunsBought
			local v1198 = "Eggs Placed: " .. t2.eggsPlaced
			local v1199 = "Frost Moths Sniped: " .. t2.moths .. "  |  Pets Frozen: " .. t2.frozen .. " / " .. t2.freezeTries
			local v1200 = "Waited For A Clear Shot: " .. t2.blockedWaits .. " times  |  Camera Fixes: " .. t2.camFixes
			local v1201 = "Christmas Pass Claims: " .. t2.passClaims .. "  |  Candy Cane Buys: " .. t2.caneBuys
			local v1202 = "Shot Fixes: " .. t2.goneFixes .. "  |  Training Boost Taps: " .. t2.afkTaps .. "  |  Hats Placed: " .. t2.hats
			local t93 = {
				v1189,
				v1190,
				v1191,
				v1192,
				v1193,
				"Best Catch: " .. text,
				v1195,
				v1196,
				v1197,
				v1198,
				v1199,
				v1200,
				v1201,
				v1202
			}

			return table.concat(t93, "\n")
		end
	}
end

do
	t92.tiers = function()
		local t94 = {}

		for _, v in ipairs(t8) do
			local v1206 = t2.byTier[v]

			if v1206 and v1206 > 0 then
				table.insert(t94, v .. ": " .. v1206)
			end
		end

		if #t94 == 0 then
			return "Nothing caught yet this session."
		end

		return table.concat(t94, "\n")
	end
end

do
	t92.recent = function()
		if #t2.recent == 0 then
			return "Nothing caught yet this session."
		end

		return table.concat(t2.recent, "\n")
	end
end

do
	t92.server = function()
		local n26 = 0

		pcall(function()
			n26 = math.floor(LocalPlayer:GetNetworkPing() * 1000 + 0.5)
		end)

		local t95 = {
			"Players: " .. #Players:GetPlayers() .. " / " .. Players.MaxPlayers,
			"Ping: " .. n26 .. " ms",
			"Server Age: " .. v46(workspace.DistributedGameTime),
			"Your Session: " .. v46(os.clock() - t2.startClock)
		}

		return table.concat(t95, "\n")
	end
end

do
	t51 = {
		request = function()
			return type(request) == "function" and request or type(http_request) == "function" and http_request or type(syn) == "table" and syn.request or nil
		end,
		send = function(p179, p180, p181, p182)
			local v1212 = tostring(t3.webhook or "")

			if not v1212:match("^https://") then
				return false, "Paste your Discord webhook link first."
			end

			local v1213 = t51.request()

			if not v1213 then
				return false, "Your executor can't send webhooks."
			end

			local match = tostring(t3.hookPing or ""):match("^%s*(%d+)%s*$")
			local ok, result = pcall(v1213, {
				Url = v1212,
				Method = "POST",
				Headers = {
					["Content-Type"] = "application/json"
				},
				Body = HttpService:JSONEncode({
					content = p182 and v32("hookPingOn") and match and "<@" .. match .. ">" or nil,
					embeds = { {
						title = p179,
						description = p180,
						color = p181 or 9133302,
						footer = {
							text = "NEOX HUB | Snipe For Animals"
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
	}
end

do
	t51.progressText = function()
		return "**Player:** " .. tostring(LocalPlayer.DisplayName) .. "\n**Money:** $" .. v53(t12.money()) .. "\n**Scope Points:** " .. v53(t12.points()) .. "\n" .. t92.session():gsub("([^\n]+): ", "**%1:** ")
	end
end

local t96

do
	t96 = {
		lastReport = os.clock(),
		progress = -1,
		progressAt = os.clock(),
		caught = function(p183, p184, p185, p186, p187, p188, p189, p190, p191, p192)
			if p184 ~= LocalPlayer.UserId or type(p185) ~= "string" then
				return
			end

			t2.catches += 1

			local v1218 = tonumber(p186) or 1
			local n27 = 6
			local Herd = t11.shared("Herd")

			if Herd and type(Herd.killLockFor) == "function" then
				local ok, result = pcall(Herd.killLockFor, false, type(p190) == "table" and #p190 or 0, p188 == true, v1218, type(p187) == "string" and p187 or nil, p192 == true)

				if ok and tonumber(result) then
					n27 = tonumber(result)
				end
			end

			t50.lockUntil = os.clock() + n27 + 0.3
			t50.waitStreak = 0

			if type(p187) ~= "string" then
				p187 = nil
			end

			if p187 then
				t2.mutated += 1
			end

			local v1223 = t13.of(p185)

			t2.byTier[v1223.tier] = (t2.byTier[v1223.tier] or 0) + 1

			local v1224 = p187 and p187 .. " "
			local v1225 = (v1224 or "") .. (v1218 > 1 and v53(v1218) .. "x " or "") .. v1223.shown
			local v1226 = v1223.cash * v1218 * (p187 and 2 or 1)

			if not t2.best or t2.best.worth < v1226 then
				t2.best = {
					worth = v1226,
					text = v1225 .. " [" .. v1223.tier .. "]"
				}
			end

			pcall(t52.caught, v1225 .. " [" .. v1223.tier .. "]")

			local v1227 = t29.snapReady and not t29.snap[p185]

			table.insert(t2.recent, 1, os.date("%H:%M") .. "  " .. (v1227 and "NEW " or "") .. v1225 .. " [" .. v1223.tier .. "]")

			while #t2.recent > 10 do
				table.remove(t2.recent)
			end

			if v32("equipAfterCatch") then
				task.delay(2, function()
					t24.send("EquipBest")
				end)
			end

			t36.skip = setmetatable({}, {
				__mode = "k"
			})

			for _, v in ipairs(t36.list()) do
				if v.id == p183 then
					t36.shots[v.model] = nil
					t36.far[v.model] = nil
				end
			end

			local v1230 = false

			if v32("hookCatch") then
				if (table.find(t8, t3.hookCatchMin or "") or 1) <= (table.find(t8, v1223.tier) or 1) then
					v1230 = true
				end
			end

			if v32("hookMutated") and p187 then
				v1230 = true
			end

			if v32("hookBig") and v1218 >= 10 then
				v1230 = true
			end

			if v32("hookNew") and v1227 then
				v1230 = true
			end

			if v1230 then
				task.spawn(t51.send, "You Caught " .. v1225, "**Animal:** " .. v1223.shown .. "\n**Rarity:** " .. v1223.tier .. "\n**Size:** " .. v53(v1218) .. "x\n**Mutation:** " .. (p187 or "None") .. "\n**Base Income:** $" .. v53(v1223.cash) .. "/s", p187 and 16096779 or 2278750, true)
			end
		end
	}
end

do
	t96.stuck = function()
		local progress = t2.catches + t2.shots

		if progress ~= t96.progress or not v32("autoSnipe") then
			local now = os.clock()

			t96.progress = progress
			t96.progressAt = now

			return
		end

		if not v32("resetStuck") or os.clock() - t96.progressAt < 120 then
			return
		end

		if not t26.paused() and not t12.afk() and not t50.restWanted() and select(3, t36.matching()) ~= 0 then
			local v1233 = t24.bag()

			if not (t24.maxPets() <= v1233) then
				t96.progressAt = os.clock()

				local v1234 = v58()

				if v1234 then
					t50.note = "Snipe was stuck, resetting your character"
					t45.target = nil
					v1234.Health = 0

					if v32("hookStuck") then
						task.spawn(t51.send, "Auto Snipe Got Stuck", "Nothing happened for 2 minutes, so the script reset your character.\n**Server:** " .. game.JobId, 16347926)
					end
				end

				return
			end
		end

		t96.progressAt = os.clock()
	end
end

t96.wasGolden = nil

do
	t96.weather = function()
		local v1235 = t30.golden()

		if t96.wasGolden == false and v1235 and v32("hookWeather") then
			local v1236 = t30.current()

			task.spawn(t51.send, "Golden Sun Started", tostring(v1236 and v1236.Tip or "Better mutations for the next few minutes.") .. "\n**Server:** " .. game.JobId, 16096779)
		end

		t96.wasGolden = v1235
	end
end

t96.wasRift = nil
t96.wasSleigh = nil
t96.wasGoblin = nil
t96.events = function()
	local v1237 = t30.sleigh()

	if t96.wasSleigh == false and v1237 then
		if v32("sleighNotify") then
			v40("Sleigh Run", "The Sleigh Run portal is open!", "Success")
		end

		if v32("hookSleigh") then
			task.spawn(t51.send, "Sleigh Run Portal Opened", "The Sleigh Run portal is open.\n**Server:** " .. game.JobId, 2278750)
		end
	end

	t96.wasSleigh = v1237

	local v1238 = t48.coming()

	if t96.wasGoblin == false and v1238 then
		if v32("goblinNotify") then
			v40("Goblin King", "The Goblin King is coming to the spawn area!", "Success")
		end

		if v32("hookGoblin") then
			task.spawn(t51.send, "Goblin King Is Coming", "The Goblin King is coming to the spawn area.\n**Server:** " .. game.JobId, 15680580)
		end
	end

	t96.wasGoblin = v1238
end
t96.rift = function()
	local v1239 = t30.rift()

	if t96.wasRift == false then
		if v1239 then
			if v32("riftNotify") then
				v40("Gold Mine", "The Gold Mine rift is open for the next 5 minutes!", "Success")
			end

			if v32("hookRift") then
				task.spawn(t51.send, "Gold Mine Rift Opened", "The Gold Mine rift is open for the next 5 minutes.\n**Server:** " .. game.JobId, 16096779)
			end
		end
	end

	t96.wasRift = v1239
end
t96.seen = setmetatable({}, {
	__mode = "k"
})
t96.alerts = function()
	local alertTiers = t3.alertTiers or {}
	local v1241 = v32("animalAlerts") and next(alertTiers) ~= nil

	if not v1241 and not v32("alertMissing") then
		return
	end

	for _, v in ipairs(t36.list()) do
		if not t96.seen[v.model] then
			t96.seen[v.model] = true

			local v1244 = t13.of(v.name)

			if v32("alertMissing") and t29.raw ~= nil and t29.raw ~= "" and not t29.has(v.name) and (not v1241 or not alertTiers[v1244.tier]) then
				local v1245 = t36.inReach(v) and "in range" or "out of range"

				v40("Missing From Index", v1244.shown .. " [" .. v1244.tier .. "] appeared (" .. v1245 .. ")", "Success")

				if v32("hookMissing") then
					task.spawn(t51.send, "Missing Index Animal Appeared", "**Animal:** " .. v1244.shown .. "\n**Rarity:** " .. v1244.tier .. "\n**Status:** " .. v1245 .. "\n**Server:** " .. game.JobId, 2278750, true)
				end
			end

			if v1241 and alertTiers[v1244.tier] then
				local v1246 = t36.inReach(v) and "in range" or "out of range"

				v40("Animal Alert", v1244.shown .. " [" .. v1244.tier .. "] appeared (" .. v1246 .. ")", "Success")

				if v32("hookAlert") then
					task.spawn(t51.send, v1244.tier .. " Animal Appeared", "**Animal:** " .. v1244.shown .. "\n**Rarity:** " .. v1244.tier .. "\n**Income:** $" .. v53(v1244.cash) .. "/s\n**Status:** " .. v1246 .. "\n**Server:** " .. game.JobId, 3900150, true)
				end
			end
		end
	end
end
t96.lastRange = nil
t96.range = function()
	local v1247 = t36.range()

	if not v1247 then
		return
	end

	if t96.lastRange and t96.lastRange < v1247 then
		t36.far = setmetatable({}, {
			__mode = "k"
		})
		t36.edgeAt = 0
		v40("Range Up", "Your scope range now reaches " .. t36.rangeText() .. ".", "Success")

		local v1248, v1249

		if next(t3.snipeNames or {}) ~= nil then
			v1248, v1249 = t36.checkPicks(t3.snipeNames, t3.snipeTiers)

			if #v1248 == 0 and #v1249 == 0 then
				v40("Range Up", "Everything you picked is in range now.", "Success")
			end
		elseif next(t3.snipeTiers or {}) ~= nil then
			v1248, v1249 = t36.checkPicks(t3.snipeNames, t3.snipeTiers)

			if #v1248 == 0 and #v1249 == 0 then
				v40("Range Up", "Everything you picked is in range now.", "Success")
			end
		end
	end

	t96.lastRange = v1247
end
t96.pass = function()
	local v1250 = t33.passData()
	local ChristmasPass = t11.shared("ChristmasPass")

	if not v1250 or not ChristmasPass then
		return
	end

	local passTier = math.clamp(math.floor(v44(v1250.XP, 0) / v44(ChristmasPass.TierXP, 500)), 0, v44(ChristmasPass.Tiers, 50))

	if t96.passTier and t96.passTier < passTier and v32("hookPass") then
		local v1253 = v53
		local v1254 = v44

		task.spawn(t51.send, "Christmas Pass Tier " .. passTier .. " Reached", "**Tier:** " .. passTier .. " / " .. v44(ChristmasPass.Tiers, 50) .. "\n**Candy Canes:** " .. v1253(v1254(v43("CandyCanes"), 0)), 14753096)
	end

	t96.passTier = passTier
end

do
	t96.step = function()
		pcall(t96.stuck)
		pcall(t96.range)
		pcall(t96.alerts)
		pcall(t96.weather)
		pcall(t96.rift)
		pcall(t96.events)

		local v1255 = t29.unlocked()

		if t29.raw ~= nil and t29.raw ~= t96.snapRaw then
			t96.snapRaw = t29.raw
			t29.snap = table.clone(v1255)
			t29.snapReady = true
		end

		pcall(t96.pass)

		if v32("hookReport") then
			local v1256 = os.clock() - t96.lastReport

			if v44(t3.hookEvery, 30) * 60 <= v1256 then
				t96.lastReport = os.clock()
				task.spawn(t51.send, "NEOX HUB Progress Report", t51.progressText())
			end
		end
	end
end

local t97

do
	local t98 = {
		"ParticleEmitter",
		"Beam",
		"Trail",
		"Light",
		"Fire",
		"Smoke",
		"Sparkles",
		"Highlight",
		"BillboardGui",
		"SurfaceGui",
		"ProximityPrompt"
	}

	t97 = {
		groups = {},
		saved = {},
		refs = {},
		kind = function(p193)
			if p193:IsA("BasePart") then
				return "part"
			end

			if p193:IsA("Decal") then
				return "decal"
			end

			for _, v in ipairs(t98) do
				if p193:IsA(v) then
					return "fx"
				end
			end

			return nil
		end,
		apply = function(p194, p195)
			pcall(function()
				if p195 ~= "part" then
					if p195 ~= "decal" then
						if p194.Enabled then
							p194.Enabled = false
						end
					elseif p194.Transparency ~= 1 then
						p194.Transparency = 1
					end
				elseif p194.LocalTransparencyModifier ~= 1 then
					p194.LocalTransparencyModifier = 1
				end
			end)
		end
	}
end

do
	t97.group = function(p196)
		local v1261 = t97.groups[p196]

		if not v1261 then
			v1261 = {
				mine = {},
				conns = {},
				roots = {},
				on = false
			}
			t97.groups[p196] = v1261
		end

		return v1261
	end
end

do
	t97.one = function(p197, p198)
		if p197.mine[p198] then
			return
		end

		local v1262 = t97.kind(p198)

		if not v1262 then
			return
		end

		p197.mine[p198] = true

		local v1263 = t97.refs[p198] or 0

		if v1263 == 0 then
			local ok, result = pcall(function()
				if v1262 == "part" then
					return p198.LocalTransparencyModifier
				end

				if v1262 == "decal" then
					return p198.Transparency
				end

				return p198.Enabled
			end)

			t97.saved[p198] = {
				kind = v1262,
				value = ok and result or nil
			}
		end

		t97.refs[p198] = v1263 + 1
		t97.apply(p198, v1262)
	end
end

t97.root = function(p199, p200)
	if not p199.on or p199.roots[p200] then
		return
	end

	p199.roots[p200] = true
	t97.one(p199, p200)

	local n28 = 0

	for _, descendant in ipairs(p200:GetDescendants()) do
		if not p199.on then
			return
		end

		t97.one(p199, descendant)
		n28 += 1

		if n28 % 600 == 0 then
			task.wait()
		end
	end

	table.insert(p199.conns, p200.DescendantAdded:Connect(function(descendant)
		if p199.on and p199.roots[p200] then
			task.defer(t97.one, p199, descendant)
		end
	end))
end

do
	t97.folder = function(p201, p202, p203)
		if not p202 then
			return
		end

		for _, child in ipairs(p202:GetChildren()) do
			if p203(child) then
				task.spawn(t97.root, p201, child)
			end
		end

		table.insert(p201.conns, p202.ChildAdded:Connect(function(child)
			task.wait(0.1)

			if p201.on and p203(child) then
				t97.root(p201, child)
			end
		end))
	end
end

do
	t97.restore = function(p204)
		p204.on = false

		for _, conn in ipairs(p204.conns) do
			pcall(function()
				conn:Disconnect()
			end)
		end

		table.clear(p204.conns)

		for k in pairs(p204.mine) do
			local v1274 = (t97.refs[k] or 1) - 1

			if v1274 <= 0 then
				t97.refs[k] = nil

				local v1275 = t97.saved[k]

				t97.saved[k] = nil

				if v1275 and v1275.value ~= nil then
					pcall(function()
						if v1275.kind == "part" then
							k.LocalTransparencyModifier = v1275.value
						elseif v1275.kind == "decal" then
							k.Transparency = v1275.value
						else
							k.Enabled = v1275.value
						end
					end)
				end
			else
				t97.refs[k] = v1274
			end
		end

		table.clear(p204.mine)
		table.clear(p204.roots)
	end
end

do
	t97.sweep = function()
		local n29 = 0

		for k, v in pairs(t97.saved) do
			if k.Parent == nil then
				t97.saved[k] = nil
				t97.refs[k] = nil

				for _, group in pairs(t97.groups) do
					group.mine[k] = nil
				end
			else
				t97.apply(k, v.kind)
			end

			n29 += 1

			if n29 % 1500 == 0 then
				task.wait()
			end
		end
	end
end

do
	local function v1281(p205)
		return p205:IsA("Model") and p205:GetAttribute("Owner") ~= LocalPlayer.UserId
	end
	local function v1282(p206)
		return p206.Name ~= "MyPets"
	end

	t97.farms = function(p207)
		local farms = t97.group("farms")

		if not p207 then
			t97.restore(farms)

			return
		end

		if farms.on then
			return
		end

		farms.on = true

		local Farms = workspace:FindFirstChild("Farms")

		if Farms then
			t97.folder(farms, Farms, v1281)

			for _, child in ipairs(Farms:GetChildren()) do
				table.insert(farms.conns, child:GetAttributeChangedSignal("Owner"):Connect(function()
					if not farms.on then
						return
					end

					if v1281(child) then
						t97.root(farms, child)
					else
						t97.restore(farms)
						t97.farms(true)
					end
				end))
			end
		end

		t97.folder(farms, workspace:FindFirstChild("PetsView"), v1282)
	end
end

t97.players = function(p208)
	local players = t97.group("players")

	if not p208 then
		t97.restore(players)

		return
	end

	if players.on then
		return
	end

	players.on = true

	local function v1288(player)
		if player == LocalPlayer then
			return
		end

		if player.Character then
			task.spawn(t97.root, players, player.Character)
		end

		table.insert(players.conns, player.CharacterAdded:Connect(function(character)
			if players.on then
				task.spawn(t97.root, players, character)
			end
		end))
	end

	for _, player in ipairs(Players:GetPlayers()) do
		v1288(player)
	end

	table.insert(players.conns, Players.PlayerAdded:Connect(v1288))

	local OtherShots = workspace:FindFirstChild("OtherShots")

	if OtherShots then
		t97.root(players, OtherShots)
	end
end
t97.decor = function(p209)
	local decor = t97.group("decor")

	if not p209 then
		t97.restore(decor)

		return
	end

	if decor.on then
		return
	end

	decor.on = true

	local Stages = workspace:FindFirstChild("Stages")
	local children = Stages and Stages:GetChildren() or {}

	for _, child in ipairs(children) do
		local Decorations = child:FindFirstChild("Decorations")

		if Decorations then
			task.spawn(t97.root, decor, Decorations)
		end
	end

	for _, v in ipairs({
		"WeatherFx",
		"AfkFx",
		"FarmFx"
	}) do
		for _, child in ipairs(workspace:GetChildren()) do
			if child.Name == v then
				task.spawn(t97.root, decor, child)
			end
		end
	end
end
t97.active = function()
	for _, group in pairs(t97.groups) do
		if group.on then
			return true
		end
	end

	return false
end
t97.clear = function()
	for _, group in pairs(t97.groups) do
		t97.restore(group)
	end
end

local function v1306(p210)
	if p210 then
		if not t2.lightSaved then
			t2.lightSaved = {
				Brightness = Lighting.Brightness,
				ClockTime = Lighting.ClockTime,
				FogEnd = Lighting.FogEnd,
				GlobalShadows = Lighting.GlobalShadows,
				Ambient = Lighting.Ambient,
				OutdoorAmbient = Lighting.OutdoorAmbient
			}
		end

		Lighting.Brightness = 2
		Lighting.ClockTime = 14
		Lighting.FogEnd = 1000000
		Lighting.GlobalShadows = false
		Lighting.Ambient = Color3.fromRGB(178, 178, 178)
		Lighting.OutdoorAmbient = Color3.fromRGB(178, 178, 178)

		for _, child in ipairs(Lighting:GetChildren()) do
			if child:IsA("Atmosphere") then
				t2.atmo = t2.atmo or {}

				if t2.atmo[child] == nil then
					t2.atmo[child] = child.Density
				end

				child.Density = 0
			end
		end
	elseif t2.lightSaved then
		for k, v in pairs(t2.lightSaved) do
			pcall(function()
				Lighting[k] = v
			end)
		end

		t2.lightSaved = nil

		local pairs_ = pairs
		local atmo = t2.atmo or {}

		for k, v in pairs_(atmo) do
			if k.Parent then
				k.Density = v
			end
		end

		t2.atmo = nil
	end
end
local function v1315(p211)
	if p211 then
		for _, descendant in ipairs(workspace:GetDescendants()) do
			if (descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Beam") or descendant:IsA("Smoke") or descendant:IsA("Fire") or descendant:IsA("Sparkles")) and descendant.Enabled then
				t2.fxHidden[descendant] = true
				descendant.Enabled = false
			end
		end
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

local v1319, v1320

do
	local function v1321(p212)
		local v1322 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p212)
		local ok, result = pcall(function()
			return game:HttpGet(v1322)
		end)

		if not ok then
			return {}
		end

		local ok2, result2 = pcall(function()
			return HttpService:JSONDecode(result)
		end)

		if ok2 and type(result2) == "table" and type(result2.data) == "table" then
			return result2.data
		end

		return {}
	end
	local function v1327(p213)
		pcall(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, p213, LocalPlayer)
		end)
	end

	v1319 = function(p214)
		local t99 = {}
		local v1329 = v1321
		local v1330 = p214 and "Asc" or "Desc"

		for _, v in ipairs(v1329(v1330)) do
			if v.id ~= game.JobId then
				if (v.playing or 0) < (v.maxPlayers or 0) then
					if p214 then
						if not ((v.playing or 0) > 0) then
							continue
						end
					end

					table.insert(t99, v)
				end
			end
		end

		if #t99 == 0 then
			return false
		end

		v1327(p214 and t99[1].id or t99[math.random(1, #t99)].id)

		return true
	end
	v1320 = function()
		if #Players:GetPlayers() <= 1 then
			pcall(function()
				TeleportService:Teleport(game.PlaceId, LocalPlayer)
			end)
		else
			v1327(game.JobId)
		end
	end
end

local function v1333(p215)
	if type(setfpscap) ~= "function" then
		return false
	end

	pcall(setfpscap, p215)

	return true
end
local function v1334(p216, p217)
	pcall(function()
		p216:Set(p217)
	end)
	pcall(function()
		local value = rawget(p216, "_frame")
		local Content = value and value:FindFirstChild("Content", true)

		if Content and Content:IsA("TextLabel") and Content.Text ~= p217 then
			Content.Text = p217
		end
	end)
end
local function v1337(p218, p219, p220)
	if type(p218) ~= "table" then
		return
	end

	local v1338 = p220 or 0.5

	for _, v in ipairs(p219) do
		v.value = nil
		v.busy = false
		v.startedAt = 0
	end

	local function v1341()
		local t100 = {}

		for _, v in ipairs(p219) do
			local value = v.value

			if v.busy and os.clock() - v.startedAt > 4 then
				value = "Not responding"
			end

			if value ~= false then
				table.insert(t100, (v.label and v.label .. ": " or "") .. tostring(value or "Checking..."))
			end
		end

		return table.concat(t100, "\n")
	end
	local function v1346(p221)
		if p221.busy and os.clock() - p221.startedAt < 4 then
			return
		end

		local now = os.clock()

		p221.busy = true
		p221.startedAt = now
		task.spawn(function()
			local ok, result = pcall(p221.fn)

			if ok and result == false then
				p221.value = false
			elseif ok then
				p221.value = result ~= nil and tostring(result) or "None"
			else
				p221.value = "Error: " .. tostring(result):gsub("^.-:%d+: ", "")
			end

			p221.busy = false
		end)
	end

	local u1350

	local function v1351()
		if type(p218) ~= "table" then
			return true
		end

		local ok, result = pcall(function()
			local value = rawget(p218, "_frame")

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
		local v1356 = not ok or result ~= false

		return v1356
	end
	local function v1357()
		if not t2.alive or not v1351() then
			return
		end

		for _, v in ipairs(p219) do
			v1346(v)
		end

		local v1360 = v1341()

		if v1360 ~= u1350 then
			u1350 = v1360
			v1334(p218, v1360)
		end
	end

	v1334(p218, v1341())

	local n30 = 0
	local connection

	connection = RunService.Heartbeat:Connect(function()
		if not t2.alive then
			connection:Disconnect()

			return
		end

		if v1338 <= os.clock() - n30 then
			n30 = os.clock()
			v1357()
		end
	end)
	table.insert(t4, connection)
	task.spawn(function()
		while t2.alive do
			task.wait(v1338 * 2)

			if v1338 * 2 <= os.clock() - n30 then
				n30 = os.clock()
				v1357()
			end
		end
	end)
end
local function v1363(p222, p223, p224)
	v1337(p222, { {
		fn = p223
	} }, p224)
end

local v1364

do
	v1364 = function(p225)
		local function v1365(p226)
			if type(p226) == "table" then
				p226 = p226[1]
			end

			t3[p225] = p226
		end

		return v1365
	end
end

local t101 = {}

local function v1367(p227, p228, p229, p230)
	local v1368 = p227:Toggle({
		Title = p228,
		Value = false,
		Flag = p229,
		Callback = function(p231)
			pcall(p230, p231)
		end
	})

	if v1368 and p228:sub(1, 5) == "Auto " then
		table.insert(t101, v1368)
	end

	return v1368
end
local function v1369(p232, p233, p234, p235, p236, p237)
	local function v1370(p238)
		if p237 then
			pcall(p237, p238)
		end

		if p238 then
			v37(p234, p235, p236)
		else
			v39(p234)
		end
	end

	return v1367(p232, p233, p234, v1370)
end
local function v1371(p239, p240, p241, p242, p243, p244, p245, p246)
	local v1372 = p239
	local Slider = p239.Slider
	local t102 = {
		Title = p240,
		Step = p245 or 1,
		Value = {
			Min = p242,
			Max = p243,
			Default = p244
		},
		Flag = p241,
		Callback = function(p247)
			pcall(p246, p247)
		end
	}

	return Slider(v1372, t102)
end
local function v1375(p248, p249, p250)
	local _

	return p248:Button({
		Title = p249,
		Callback = function()
			task.spawn(pcall, p250)
		end
	})
end

local t103, v1379, v1380, v1381

do
	local function v1382(p251, p252, p253)
		return p251:Paragraph({
			Title = p252,
			Content = p253
		})
	end

	t103 = {}

	local t104

	t104 = {
		since = nil,
		step = function()
			local n31 = 0

			pcall(function()
				n31 = LocalPlayer:GetNetworkPing() * 1000
			end)

			if v44(t3.hopPing, 400) < n31 then
				t104.since = t104.since or os.clock()

				if os.clock() - t104.since > 20 and not v41("pingHop", 60) then
					v40("Server", "Ping is too high, finding a better server...", "Warning")

					if not v1319(false) then
						v40("Server", "No other server found.", "Warning")
					end
				end
			else
				t104.since = nil
			end
		end
	}

	local t105

	t105 = {
		gui = nil,
		body = nil,
		remove = function()
			if t105.gui then
				t105.gui:Destroy()
				t105.gui = nil
				t105.body = nil
			end
		end,
		build = function()
			if t105.gui then
				return
			end

			local ScreenGui = Instance.new("ScreenGui")

			ScreenGui.Name = "NeoxInfo"
			ScreenGui.ResetOnSpawn = false
			ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			ScreenGui.DisplayOrder = 50

			local hui

			pcall(function()
				hui = gethui()
			end)

			if not hui then
				pcall(function()
					hui = game:GetService("CoreGui")
				end)
			end

			if not pcall(function()
				ScreenGui.Parent = hui
			end) or not ScreenGui.Parent then
				ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
			end

			local Frame = Instance.new("Frame")

			Frame.Position = UDim2.new(0, 14, 0.32, 0)
			Frame.Size = UDim2.fromOffset(240, 0)
			Frame.AutomaticSize = Enum.AutomaticSize.Y
			Frame.BackgroundColor3 = Color3.fromRGB(16, 14, 26)
			Frame.BackgroundTransparency = 0.12
			Frame.BorderSizePixel = 0
			Frame.Active = true
			Frame.Parent = ScreenGui
			Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 8)

			local UIStroke = Instance.new("UIStroke", Frame)

			UIStroke.Color = Color3.fromRGB(139, 92, 246)
			UIStroke.Transparency = 0.3

			local UIPadding = Instance.new("UIPadding", Frame)

			UIPadding.PaddingTop = UDim.new(0, 8)
			UIPadding.PaddingBottom = UDim.new(0, 8)
			UIPadding.PaddingLeft = UDim.new(0, 10)
			UIPadding.PaddingRight = UDim.new(0, 10)

			local UIListLayout = Instance.new("UIListLayout", Frame)

			UIListLayout.Padding = UDim.new(0, 4)
			UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder

			local TextLabel = Instance.new("TextLabel")

			TextLabel.BackgroundTransparency = 1
			TextLabel.Size = UDim2.new(1, 0, 0, 16)
			TextLabel.Font = Enum.Font.GothamBold
			TextLabel.TextSize = 13
			TextLabel.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel.TextColor3 = Color3.fromRGB(168, 130, 255)
			TextLabel.Text = "NEOX HUB"
			TextLabel.LayoutOrder = 1
			TextLabel.Parent = Frame

			local TextLabel2 = Instance.new("TextLabel")

			TextLabel2.BackgroundTransparency = 1
			TextLabel2.Size = UDim2.new(1, 0, 0, 0)
			TextLabel2.AutomaticSize = Enum.AutomaticSize.Y
			TextLabel2.Font = Enum.Font.Gotham
			TextLabel2.TextSize = 12
			TextLabel2.TextWrapped = true
			TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel2.TextYAlignment = Enum.TextYAlignment.Top
			TextLabel2.TextColor3 = Color3.fromRGB(225, 225, 235)
			TextLabel2.Text = ""
			TextLabel2.LayoutOrder = 2
			TextLabel2.Parent = Frame

			local UserInputService2 = game:GetService("UserInputService")
			local u1395 = false
			local u1396
			local u1397

			Frame.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					local Position = Frame.Position
					local Position2 = input.Position

					u1395 = true
					u1396 = Position
					u1397 = Position2
				end
			end)
			Frame.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					u1395 = false
				end
			end)
			table.insert(t4, UserInputService2.InputChanged:Connect(function(input)
				if u1395 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
					local v1400 = input.Position - u1397

					Frame.Position = UDim2.new(u1396.X.Scale, u1396.X.Offset + v1400.X, u1396.Y.Scale, u1396.Y.Offset + v1400.Y)
				end
			end))
			t105.gui = ScreenGui
			t105.body = TextLabel2
		end,
		step = function()
			if not t105.body then
				return
			end

			local v1401 = t12.money() - v44(t2.start.money, t12.money())
			local _, v1403, v1404 = t36.matching()
			local t106 = {
				"Money: $" .. v53(t12.money()) .. "  (+$" .. v53(t92.perHour(v1401)) .. "/h)",
				"Caught: " .. t2.catches .. "  (" .. v53(t92.perHour(t2.catches)) .. "/h)  |  Accuracy: " .. t92.accuracy(),
				"Animals In Range: " .. v1403 .. "  |  Matching: " .. v1404,
				"Backpack: " .. t24.bag() .. " / " .. t24.maxPets() .. "  |  Pen: " .. t24.equippedCount() .. " / " .. t24.maxEquipped()
			}

			table.insert(t106, "Weather: " .. (t30.event() and "World event" or t30.text()))

			if t50.note then
				table.insert(t106, "Now: " .. t50.note)
			end

			t105.body.Text = table.concat(t106, "\n")
		end
	}
	t105.sync = function(p254)
		if p254 then
			t105.build()
			v37("Overlay", 0.5, t105.step)
		else
			v39("Overlay")
			t105.remove()
		end
	end

	local t107 = {
		gui = nil,
		last = nil,
		deadline = 0,
		total = 1
	}

	t107.remove = function()
		if t107.gui then
			t107.gui:Destroy()
			t107.gui = nil
		end
	end
	t107.build = function()
		if t107.gui and t107.gui.Parent then
			return
		end

		local ScreenGui = Instance.new("ScreenGui")

		ScreenGui.Name = "NeoxShotTimer"
		ScreenGui.ResetOnSpawn = false
		ScreenGui.IgnoreGuiInset = true
		ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		ScreenGui.DisplayOrder = 60

		local hui

		pcall(function()
			hui = gethui()
		end)

		if not hui then
			pcall(function()
				hui = game:GetService("CoreGui")
			end)
		end

		if not pcall(function()
			ScreenGui.Parent = hui
		end) or not ScreenGui.Parent then
			ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
		end

		local Frame = Instance.new("Frame")

		Frame.Name = "Box"
		Frame.AnchorPoint = Vector2.new(0.5, 0)
		Frame.Position = UDim2.new(0.5, 0, 0, 64)
		Frame.Size = UDim2.fromOffset(320, 112)
		Frame.BackgroundColor3 = Color3.fromRGB(14, 10, 24)
		Frame.BackgroundTransparency = 0.08
		Frame.BorderSizePixel = 0
		Frame.Visible = false
		Frame.Parent = ScreenGui
		Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 14)

		local UIStroke = Instance.new("UIStroke", Frame)

		UIStroke.Name = "Glow"
		UIStroke.Thickness = 3
		UIStroke.Color = Color3.fromRGB(255, 176, 32)

		local TextLabel = Instance.new("TextLabel")

		TextLabel.Name = "Head"
		TextLabel.BackgroundTransparency = 1
		TextLabel.Position = UDim2.fromOffset(0, 8)
		TextLabel.Size = UDim2.new(1, 0, 0, 18)
		TextLabel.Font = Enum.Font.GothamBlack
		TextLabel.TextSize = 16
		TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel.Text = "NEXT SHOT IN"
		TextLabel.Parent = Frame

		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.Name = "Big"
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Position = UDim2.fromOffset(0, 26)
		TextLabel2.Size = UDim2.new(1, 0, 0, 48)
		TextLabel2.Font = Enum.Font.GothamBlack
		TextLabel2.TextSize = 46
		TextLabel2.TextColor3 = Color3.fromRGB(255, 196, 40)
		TextLabel2.Text = "0.0s"
		TextLabel2.Parent = Frame

		local UIStroke2 = Instance.new("UIStroke", TextLabel2)

		UIStroke2.Thickness = 2.5
		UIStroke2.Color = Color3.fromRGB(60, 24, 0)

		local TextLabel3 = Instance.new("TextLabel")

		TextLabel3.Name = "Why"
		TextLabel3.BackgroundTransparency = 1
		TextLabel3.Position = UDim2.fromOffset(10, 76)
		TextLabel3.Size = UDim2.new(1, -20, 0, 16)
		TextLabel3.Font = Enum.Font.GothamBold
		TextLabel3.TextSize = 13
		TextLabel3.TextColor3 = Color3.fromRGB(220, 215, 235)
		TextLabel3.Text = ""
		TextLabel3.Parent = Frame

		local Frame2 = Instance.new("Frame")

		Frame2.Name = "Bar"
		Frame2.AnchorPoint = Vector2.new(0.5, 1)
		Frame2.Position = UDim2.new(0.5, 0, 1, -8)
		Frame2.Size = UDim2.new(1, -24, 0, 6)
		Frame2.BackgroundColor3 = Color3.fromRGB(45, 38, 62)
		Frame2.BorderSizePixel = 0
		Frame2.Parent = Frame
		Instance.new("UICorner", Frame2).CornerRadius = UDim.new(1, 0)

		local Frame3 = Instance.new("Frame")

		Frame3.Name = "Fill"
		Frame3.Size = UDim2.fromScale(1, 1)
		Frame3.BackgroundColor3 = Color3.fromRGB(255, 196, 40)
		Frame3.BorderSizePixel = 0
		Frame3.Parent = Frame2
		Instance.new("UICorner", Frame3).CornerRadius = UDim.new(1, 0)
		t107.gui = ScreenGui
	end
	t107.reason = function()
		local now = os.clock()

		if now < (t50.lockUntil or 0) then
			return t50.lockUntil, "Your last catch is finishing on the server"
		end

		if now < (t50.waitUntil or 0) then
			local refusal = t50.refusal

			if refusal == "Wait" then
				return t50.waitUntil, "Server said Wait a moment! Slowing down"
			end

			if refusal == "Event" then
				return t50.waitUntil, "Catching is paused during the event"
			end

			if refusal == "Loading" then
				return t50.waitUntil, "Animals are still loading"
			end

			if refusal == "Line" then
				return t50.waitUntil, "Something is blocking the shot, re-aiming"
			end

			return t50.waitUntil, "Getting ready for the next shot"
		end

		local v1419 = v44(t3.shotDelay, 0.45)

		if v1419 >= 1 then
			if now - (t50.lastShot or 0) < v1419 then
				return t50.lastShot + v1419, "Your shot delay setting"
			end
		end

		return nil
	end
	t107.step = function()
		if v32("hideShotTimer") or not v32("autoSnipe") then
			if t107.gui and t107.last ~= false then
				t107.gui.Box.Visible = false
				t107.last = false
			end

			return
		end

		local v1420, v1421 = t107.reason()
		local v1422 = v1420 and v1420 - os.clock() or 0

		if not v1420 or v1422 <= 0.05 then
			if t107.gui and t107.last ~= false then
				t107.gui.Box.Visible = false
				t107.last = false
			end

			return
		end

		t107.build()

		if math.abs(v1420 - t107.deadline) > 0.05 then
			t107.deadline = v1420
			t107.total = math.max(v1422, 0.1)
		end

		local Box = t107.gui.Box
		local v1424 = t52.screen and t52.screen.Parent and t52.screen.Enabled and 172 or 64

		if Box.Position.Y.Offset ~= v1424 then
			Box.Position = UDim2.new(0.5, 0, 0, v1424)
		end

		local text = string.format("%.1fs", v1422)
		local last = text .. v1421

		if t107.last == last then
			return
		end

		t107.last = last

		local v1427 = v1422 <= 1
		local color3 = v1427 and Color3.fromRGB(74, 222, 128) or Color3.fromRGB(255, 196, 40)

		Box.Visible = true
		Box.Big.Text = text
		Box.Big.TextColor3 = color3
		Box.Glow.Color = v1427 and Color3.fromRGB(34, 197, 94) or Color3.fromRGB(255, 176, 32)
		Box.Head.Text = v1427 and "FIRING SOON" or "NEXT SHOT IN"
		Box.Why.Text = v1421
		Box.Bar.Fill.BackgroundColor3 = color3
		Box.Bar.Fill.Size = UDim2.fromScale(math.clamp(v1422 / t107.total, 0, 1), 1)
	end
	table.insert(t4, RunService.RenderStepped:Connect(function()
		pcall(t107.step)
	end))

	local function v1429()
		if not t2.alive then
			return
		end

		t2.alive = false
		table.clear(t5)
		pcall(t45.unbind)
		pcall(t26.stop)
		pcall(t87.clear)
		pcall(t105.remove)
		pcall(t107.remove)
		pcall(t52.clear)
		pcall(t64.apply, false)
		pcall(function()
			RunService:UnbindFromRenderStep("NEOX_SFA_Mouse")
		end)
		t3.fovOn = false
		pcall(t91.fov)
		pcall(v1306, false)
		pcall(v1315, false)
		pcall(t90.apply, false)
		pcall(t97.clear)

		if t2.fpsSet then
			v1333(0)
		end

		pcall(function()
			RunService:Set3dRenderingEnabled(true)
		end)

		for _, v in ipairs(t4) do
			pcall(function()
				v:Disconnect()
			end)
		end

		table.clear(t4)
		v20.NEOX_SFA_Unload = nil
	end

	v1379 = v29:CreateWindow({
		Title = "NEOX HUB",
		Subtitle = "Snipe For Animals",
		Keybind = "RightControl",
		Size = UDim2.fromOffset(720, 480),
		ResetOnUnload = true,
		ErrorNotifications = false,
		Loading = {
			Title = "NEOX HUB",
			Text = "Loading Snipe For Animals"
		},
		ConfigurationSaving = {
			Enabled = true,
			FolderName = "NEOX HUB",
			FileName = "SnipeForAnimals",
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
				Entries = {
					{
						Title = "Auto Gold Mine Runs",
						Tag = "Dec 19, 2026",
						Changes = {
							"Added Auto Do Gold Mine Runs",
							"Auto shoots the Gold Mine Rift to get in",
							"Auto shoots coal goblins and fills the campfire",
							"Auto lights the flamethrower and melts the ice gate",
							"Auto walks the caves, melts ice shards and pulls the candy press",
							"Auto slides home and sells your candy canes",
							"Added Go Home After Each Gold Mine Run",
							"Added Gold Mine Run live status",
							"Auto Snipe now waits while you are inside the Gold Mine"
						}
					},
					{
						Title = "Safer Shooting, Goblin King And Event Update",
						Tag = "Dec 19, 2026",
						Changes = {
							"Added VirtualInputManager shooting with simulated mouse clicks",
							"Added human-like random timing between shots and on new targets",
							"Added Take Short Random Breaks While Sniping",
							"Added Auto Shoot The Goblin King",
							"Added Goblin King, Sleigh Run and Gold Mine Rift timers",
							"Added Notify Me When The Goblin King Is Coming",
							"Added Notify Me When The Sleigh Run Portal Opens",
							"Added Notify Me When The Gold Mine Rift Opens",
							"Added Goblin King, Sleigh Run and Gold Mine Rift webhook alerts",
							"Added Update Log page in Home",
							"Added an Event tab with all event features in one place",
							"Moved Christmas Pass, Candy Cane Shop and Pass Quests Snipe into the Event tab",
							"Moved event webhook alerts into the Event tab",
							"Changed Auto Boost Training to real clicks with human reaction time",
							"Changed stepping back onto the shooting line to walking",
							"Slowed down auto selling and Lucky Snipe switching",
							"Auto Snipe and AFK Training now pause while you fight the Goblin King",
							"Fixed Auto Upgrade AFK Target not upgrading",
							"Fixed the Discord invite link",
							"Removed Always Zoom To My Max Range (game removed it)",
							"Removed ended Frost and Snow Globe event features and the Frost Machine webhook",
							"Updated everything for the latest game update"
						}
					}
				}
			} }
		}
	})
	v20.NEOX_SFA_Unload = function()
		v1429()
		pcall(function()
			v29:Destroy()
		end)
	end
	pcall(function()
		v29:OnUnload(v1429)
	end)
	pcall(function()
		v1379:HeaderButton({
			Icon = "discord",
			Tooltip = "Copy Discord invite",
			Callback = function()
				v29:Copy("https://discord.gg/uC5e2NWFQX")
			end
		})
	end)
	v1380 = function(p255, p256)
		local ok, result = pcall(p256)

		if not ok then
			v40("NEOX HUB", p255 .. " failed to load: " .. tostring(result), "Error")
		end
	end

	local function v1434(p257, p258)
		local ok, result = pcall(p258)

		if not ok then
			v40("NEOX HUB", p257 .. " section failed: " .. tostring(result), "Error")
		end
	end
	local function v1437(p259)
		local v1438 = tostring(p259 or ""):lower():gsub("[,%s%$]", "")
		local v1439 = ({
			k = 1000,
			m = 1000000,
			b = 1e9,
			t = 1e12,
			qa = 1e15,
			qi = 1e18,
			sx = 1e21
		})[v1438:match("%a+$") or ""] or 1

		return (tonumber(v1438:match("^[%d%.]+")) or 0) * v1439
	end
	local function v1440(p260, p261, p262, p263, p264)
		if type(p262) ~= "table" or #p262 == 0 then
			p262 = { "Loading..." }
		end

		local _

		return p260:Dropdown({
			Title = p261,
			Values = p262,
			Multi = true,
			AllowNone = true,
			Flag = p263,
			Callback = function(p265)
				t3[p264] = t63.set(p265)
			end
		})
	end

	local t108 = {}

	v1381 = function()
		local v1444 = t13.rawIndex()
		local t109 = {}
		local t110 = {}
		local v1447 = type(v1444) == "table" and v1444 or {}

		for _, v in ipairs(v1447) do
			if type(v) == "table" and type(v.name) == "string" and not t110[v.name] and v.tier ~= "Scaled" and t13.spawns(v.name) then
				t110[v.name] = true
				table.insert(t109, v.name)
			end
		end

		if #t109 == 0 then
			for _, v in ipairs(t13.names()) do
				if t13.spawns(v) then
					table.insert(t109, v)
				end
			end
		end

		t13.table = t13.table or t13.build()

		local stageOrder = t13.stageOrder or {}

		table.sort(t109, function(p266, p267)
			local v1453 = table.find(stageOrder, t13.of(p266).stage) or 999
			local v1454 = table.find(stageOrder, t13.of(p267).stage) or 999

			if v1453 == v1454 then
				return t13.of(p266).cash < t13.of(p267).cash
			end

			return v1453 < v1454
		end)

		local t111 = {}

		for _, v in ipairs(t109) do
			local v1458 = t13.of(v)
			local v1459 = t13.spawnStage(v)
			local v1460 = v1458.shown .. (v1458.tier == "Event" and "  (World Event only)" or v1459 and "  (Area " .. v1459 .. " " .. tostring(v1458.stage) .. ", " .. v1458.tier .. ")" or v1458.stage and "  (" .. tostring(v1458.stage) .. ", " .. v1458.tier .. ")" or "")

			t108[v1460] = v
			table.insert(t111, v1460)
		end

		return t111
	end

	local function v1461()
		if v32("autoSnipe") or v32("autoAfk") or v32("autoPlaceEggs") or v32("frostMoths") or v32("autoFreeze") or v32("autoMine") then
			v37("Main", 0.03, function()
				if v32("autoGoblin") and t48.fighting() then
					t45.target = nil
					t50.note = "Fighting the Goblin King"
					task.wait(0.3)

					return
				end

				if v32("autoMine") and t53.inside() then
					t53.step()

					return
				end

				if v32("autoSnipe") or t53.riftWanted() or v32("frostMoths") and (t57.active() or not v32("autoAfk")) then
					t50.step()

					return
				end

				if t57.wantsFreeze() and not v41("frosttrip", 8) then
					t45.target = nil
					t57.trip(function()
						return t57.wantsFreeze()
					end)

					return
				end

				t45.target = nil

				if v32("autoPlaceEggs") and t24.eggCount() > 0 and t24.equippedCount() < t24.maxEquipped() and not t12.afk() and not v41("eggplace", 2) then
					if t75.placeEgg(function()
						return v32("autoPlaceEggs") and not v32("autoSnipe")
					end) then
						return
					end
				end

				if v32("autoAfk") then
					t62.step()

					return
				end

				t50.note = nil
				task.wait(0.5)
			end)
		else
			v39("Main")
			t45.unbind()
			t26.stop()
			t50.note = nil
		end
	end

	t50.hop = function()
		v1319(false)
	end
	t50.onGoal = function(p268)
		if v41("goalhit", 5) then
			return
		end

		v40("Snipe", "Goal reached: " .. p268 .. ". Auto Snipe stopped. Raise the goal or reset session stats to keep going.", "Success")

		if v32("hookStop") then
			task.spawn(t51.send, "Auto Snipe Stopped: Goal Reached", p268 .. "\n" .. t51.progressText(), 2278750, true)
		end

		if t103.autoSnipe then
			pcall(t103.autoSnipe.Set, t103.autoSnipe, false)
		end

		if v32("goalAfk") and t103.autoAfk then
			pcall(function()
				v1379:BuildAllTabs()
			end)

			if t103.autoAfk and not t103.autoAfk.Value then
				pcall(t103.autoAfk.Set, t103.autoAfk, true)
			end
		end
	end
	t50.onFull = function()
		if v32("hookFull") then
			t51.send("Backpack Full", "Your backpack is full (" .. t24.bag() .. " / " .. t24.maxPets() .. "). Sell pets so sniping can continue.", 15680580, true)
		end
	end

	local t112

	t112 = {
		money = {
			mode = "Highest Value First",
			on = {
				"skipCutscene",
				"betterThanPen",
				"afkIdle",
				"autoEquipBest",
				"equipAfterCatch",
				"autoUpgradeFarm",
				"autoBuyGuns",
				"sellWorse",
				"sellWhenFull",
				"autoSell",
				"autoSnipe"
			},
			off = { "autoAfk" },
			text = "Money Farm started: sniping the best value animals, equipping, upgrading and selling worse pets."
		},
		index = {
			mode = "Rarest First",
			on = {
				"skipCutscene",
				"missingFirst",
				"mysteryFirst",
				"equipAfterCatch",
				"autoEquipBest",
				"autoSnipe"
			},
			off = {
				"autoAfk",
				"betterThanPen"
			},
			text = "Index Farm started: catching animals missing from your index first."
		},
		afk = {
			on = {
				"autoAfk",
				"afkBoost",
				"autoUpgradeAfk",
				"autoEquipBest"
			},
			off = { "autoSnipe" },
			text = "AFK Farm started: training at your station with boosts and target upgrades."
		},
		apply = function(p269)
			local v1463 = t112[p269]

			if not v1463 then
				return
			end

			pcall(function()
				v1379:BuildAllTabs()
			end)

			local off = v1463.off or {}

			for _, v in ipairs(off) do
				local v1467 = t103[v]

				if v1467 and v1467.Value then
					pcall(v1467.Set, v1467, false)
				end
			end

			if v1463.mode then
				t3.snipeMode = v1463.mode

				if t103.snipeMode then
					pcall(t103.snipeMode.Set, t103.snipeMode, v1463.mode)
				end
			end

			for _, v in ipairs(v1463.on) do
				local v1470 = t103[v]

				if v1470 and not v1470.Value then
					pcall(v1470.Set, v1470, true)
				end
			end

			v40("Quick Start", v1463.text, "Success")
		end
	}

	local n32 = 0
	local v1472

	local function v1473()
		if not t36.range() then
			task.delay(3, function()
				if v1472 then
					v1472()
				end
			end)

			return
		end

		local v1474, v1475, _, _, v1478 = t36.checkPicks(t3.snipeNames, t3.snipeTiers)

		if #v1478 > 0 then
			v40("Event Animals", "Event animals only appear during a world event. They'll be sniped automatically when one starts.", "Info")
		end

		local t113 = {}

		if #v1474 > 0 then
			table.insert(t113, table.concat(v1474, ", ", 1, math.min(#v1474, 5)) .. (#v1474 > 5 and " and " .. #v1474 - 5 .. " more" or ""))
		end

		if #v1475 > 0 then
			table.insert(t113, table.concat(v1475, ", "))
		end

		if #t113 > 0 then
			if t36.allFar() and not v32("fallbackAny") then
				v40("Out Of Range", "Nothing you picked can be reached. Your range ends at " .. t36.rangeText() .. ". Pick animals inside your range or train more scope range in the Training tab.", "Warning")
			else
				v40("Out Of Range", table.concat(t113, " and ") .. " can't be reached yet. Your range ends at " .. t36.rangeText() .. ". They'll be skipped until you train more scope range.", "Warning")
			end
		end
	end

	t50.onAllFar = function()
		if v41("allfarwarn", 20) then
			return
		end

		v40("Out Of Range", "Auto Snipe is waiting: nothing you picked can be sniped right now. Your range ends at " .. t36.rangeText() .. ". Change your picks or train more scope range.", "Warning")
	end
	v1472 = function()
		n32 += 1

		local v1480 = n32

		task.delay(1.2, function()
			if v1480 == n32 then
				pcall(v1473)
			end
		end)
	end

	local function v1481(p270)
		p270:Section("Overview")
		v1434("Overview", function()
			v1337(v1382(p270, "Status", "Checking..."), {
				{
					label = "Now",
					fn = function()
						if t12.afk() then
							return t50.note or "AFK training"
						end

						return t50.note or t50.scoped() and "Scoped in" or "Idle"
					end
				},
				{
					label = "Money",
					fn = function()
						local v1482 = t12.money() - v44(t2.start.money, t12.money())

						return "$" .. v53(t12.money()) .. "  (+$" .. v53(v1482) .. " this session)"
					end
				},
				{
					label = "Scope",
					fn = function()
						local v1483 = t12.reachStage()

						return "Zoom x" .. v53(t12.zoom()) .. "  |  " .. v53(t12.points()) .. " points" .. (v1483 and "  |  Range: " .. tostring(v1483) or "")
					end
				},
				{
					label = "Animals",
					fn = function()
						local v1484, v1485, v1486 = t36.matching()

						return v1484 .. " in view  |  " .. v1485 .. " in range  |  " .. v1486 .. " match your filters"
					end
				},
				{
					label = "Your Picks",
					fn = function()
						return t36.picksText()
					end
				},
				{
					label = "Your Range",
					fn = function()
						return t36.range() and t36.rangeText() or "Checking..."
					end
				},
				{
					label = "Best Target",
					fn = function()
						local v1487 = t36.best(true)

						return v1487 and t36.label(v1487) or "None right now"
					end
				},
				{
					label = "Caught",
					fn = function()
						return t2.catches .. "  |  " .. v53(t92.perHour(t2.catches)) .. " per hour  |  Accuracy " .. t92.accuracy()
					end
				},
				{
					label = "Backpack",
					fn = function()
						return t24.bag() .. " / " .. t24.maxPets() .. " pets"
					end
				},
				{
					label = "Index",
					fn = function()
						local v1488, v1489 = t29.count()

						return v1488 .. " / " .. v1489 .. " animals found"
					end
				},
				{
					label = "Weather",
					fn = function()
						return t30.event() and "World event running" or t30.text()
					end
				}
			}, 0.5)
		end)
		p270:Section("Filters")
		v1434("Filters", function()
			p270:Dropdown({
				Title = "Snipe These Rarities",
				Values = t8,
				Multi = true,
				AllowNone = true,
				Flag = "SnipeTiers",
				Callback = function(p271)
					t3.snipeTiers = t63.set(p271)
					t50.noTargetSince = nil
					t45.target = nil
					v1472()
				end
			})
			t103.snipeNames = p270:Dropdown({
				Title = "Only These Animals",
				Values = { "Loading..." },
				Multi = true,
				AllowNone = true,
				Flag = "SnipeNames",
				Callback = function(p272)
					local snipeNames = {}

					for k in pairs(t63.set(p272)) do
						snipeNames[t108[k] or k] = true
					end

					t3.snipeNames = snipeNames
					t50.noTargetSince = nil
					t45.target = nil
					v1472()
				end
			})
			task.spawn(function()
				for i = 1, 30 do
					local ok, result = pcall(v1381)

					if not ok or type(result) ~= "table" or not (#result > 0) then
						task.wait(2)

						continue
					end

					pcall(function()
						t103.snipeNames:Refresh(result, true)
					end)

					return
				end
			end)
			p270:Input({
				Title = "Minimum Animal Income ($/s)",
				Placeholder = "0",
				Flag = "MinCash",
				Callback = function(p273)
					t3.minCash = v1437(p273)
				end
			})
			t103.betterThanPen = v1367(p270, "Only Snipe Animals That Earn More Than My Worst Pen Pet", "BetterThanPen", v1364("betterThanPen"))
			t103.fallbackAny = v1367(p270, "If Nothing I Picked Is In Range, Snipe The Best Animal That Is", "FallbackAny", v1364("fallbackAny"))
			v1371(p270, "Wait This Long Before Sniping Something Else (Seconds)", "FallbackAfter", 0, 60, 5, 1, v1364("fallbackAfter"))
		end)
		p270:Section("Targeting")
		v1434("Targeting", function()
			t103.snipeMode = p270:Dropdown({
				Title = "Snipe Order",
				Values = {
					"Highest Value First",
					"Rarest First",
					"Closest First"
				},
				Flag = "SnipeMode",
				Callback = v1364("snipeMode")
			})
			t103.mysteryFirst = v1367(p270, "Always Go For Mystery Animals First", "MysteryFirst", v1364("mysteryFirst"))
			v1367(p270, "Keep Shooting The Same Animal Until It's Caught", "StickTarget", v1364("stickTarget"))
		end)
		p270:Section("Index Hunting")
		v1434("Index Hunting", function()
			v1363(v1382(p270, "Missing From My Index (In My Range)", "Checking..."), t29.missingText, 3)
			t103.missingFirst = v1367(p270, "Catch Animals Missing From My Index First", "MissingFirst", v1364("missingFirst"))
			t103.missingAlways = v1367(p270, "Always Snipe Animals Missing From My Index (Even Outside My Filters)", "MissingAlways", function(p274)
				t3.missingAlways = p274
				t50.noTargetSince = nil
				t45.target = nil
			end)
		end)
		p270:Section("Auto Snipe")
		v1434("Auto Snipe", function()
			t103.autoSnipe = v1367(p270, "Auto Snipe Animals", "AutoSnipe", function(p275)
				t3.autoSnipe = p275
				t50.startedAt = p275 and os.clock() or nil

				if p275 then
					if t36.allFar() and not v32("fallbackAny") then
						t2.tried.allfarwarn = os.clock() + 20
						v40("Out Of Range", "Can't start: nothing you picked can be sniped right now (out of range or event only). Your range ends at " .. t36.rangeText() .. ".", "Warning")
						t3.autoSnipe = false
						task.defer(function()
							if t103.autoSnipe and t103.autoSnipe.Value then
								pcall(t103.autoSnipe.Set, t103.autoSnipe, false)
							end
						end)

						return
					end

					v1472()
				end

				if not p275 then
					t45.unbind()
				end

				t50.noTargetSince = nil
				v1461()
			end)
			t103.skipCutscene = v1367(p270, "Skip Catch Cutscene And Bullet Camera", "SkipCutscene", function(p276)
				t3.skipCutscene = p276
				t64.apply(p276)

				if p276 then
					task.delay(3, function()
						if v32("skipCutscene") then
							t64.apply(true)
						end
					end)
				end
			end)
			v1371(p270, "Time Between Shots (Seconds)", "ShotDelay", 0.4, 3, 0.4, 0.1, v1364("shotDelay"))
			v1371(p270, "Skip An Animal After This Many Misses", "GiveUpShots", 1, 10, 4, 1, v1364("giveUpShots"))
			v1367(p270, "Take Short Random Breaks While Sniping", "TakeBreaks", function(p277)
				t3.takeBreaks = p277
				t50.breakAt = nil
				t50.breakEnd = nil
			end)
		end)
		p270:Section("Fix Shooting Problems")
		v1434("Fix Shooting Problems", function()
			v1367(p270, "Auto Fix Shots That Keep Saying It Got Away!", "AutoFixGone", v1364("autoFixGone"))
			v1375(p270, "Fix It Got Away! Shots Now", function()
				task.spawn(function()
					local v1495, v1496 = t65.run(false)

					if not v1495 then
						v40("Snipe Fix", v1496, "Warning")
					end
				end)
			end)
		end)
		p270:Section("When Nothing To Snipe")
		v1434("When Nothing To Snipe", function()
			v1367(p270, "Hop Server When No Good Animals Spawn", "HopNoAnimals", v1364("hopNoAnimals"))
			v1371(p270, "Wait This Long Before Hopping (Seconds)", "HopAfter", 30, 600, 90, 10, v1364("hopAfter"))
		end)
		p270:Section("Goals")
		v1434("Goals", function()
			v1371(p270, "Stop Sniping After This Many Catches (0 = Never)", "StopAtCatches", 0, 1000, 0, 5, v1364("stopAtCatches"))
			v1371(p270, "Stop Sniping After This Many Minutes (0 = Never)", "StopAfterMins", 0, 600, 0, 5, v1364("stopAfterMins"))
			p270:Input({
				Title = "Stop Sniping When My Money Reaches",
				Placeholder = "0 = never",
				Flag = "StopAtMoney",
				Callback = function(p278)
					t3.stopAtMoney = v1437(p278)
				end
			})
		end)
		p270:Section("Animal Alerts")
		v1434("Animal Alerts", function()
			v1367(p270, "Notify Me When These Rarities Appear", "AnimalAlerts", v1364("animalAlerts"))
			v1440(p270, "Rarities To Alert Me About", t8, "AlertTiers", "alertTiers")
			v1367(p270, "Notify Me When An Animal Missing From My Index Appears", "AlertMissing", v1364("alertMissing"))
		end)
		p270:Section("Lucky Snipes")
		v1434("Lucky Snipes", function()
			v1367(p270, "Only Use Lucky Snipes On These Rarities", "LuckyAuto", v1364("luckyAuto"))
			v1440(p270, "Rarities To Use Lucky Snipes On", t8, "LuckyTiers", "luckyTiers")
		end)
		p270:Section("Quick Start")
		v1434("Quick Start", function()
			v1375(p270, "Start Money Farm", function()
				t112.apply("money")
			end)
			v1375(p270, "Start Index Farm", function()
				t112.apply("index")
			end)
			v1375(p270, "Start AFK Farm", function()
				t112.apply("afk")
			end)
		end)
	end
	local function v1497(p279)
		p279:Section("Overview")
		v1434("Overview", function()
			v1337(v1382(p279, "Base Status", "Checking..."), {
				{
					label = "Pen",
					fn = function()
						local v1498 = t28.nextPrice()

						return "Level " .. t12.farmLevel() .. "  |  " .. t24.equippedCount() .. " / " .. t24.maxEquipped() .. " pets  |  " .. (v1498 and "Next upgrade: $" .. v53(v1498) or "Maxed")
					end
				},
				{
					label = "Income",
					fn = function()
						local v1499 = t24.income()

						return "$" .. v53(v1499) .. "/s  |  $" .. v53(v1499 * 3600) .. " per hour"
					end
				},
				{
					label = "Best In Pen",
					fn = function()
						return t31.label(t31.strongest(t31.equipped()))
					end
				},
				{
					label = "Weakest In Pen",
					fn = function()
						return t31.label(t31.weakest())
					end
				},
				{
					label = "Best In Backpack",
					fn = function()
						local t114 = {}

						for _, v in ipairs(t24.pets()) do
							if not v.Equipped then
								table.insert(t114, v)
							end
						end

						return t31.label(t31.strongest(t114))
					end
				},
				{
					label = "Backpack",
					fn = function()
						return t24.bag() .. " / " .. t24.maxPets() .. " pets  |  " .. t24.eggCount() .. " eggs"
					end
				}
			}, 1)
		end)
		p279:Section("Pen Upgrades")
		v1434("Pen Upgrades", function()
			t103.autoUpgradeFarm = v1369(p279, "Auto Upgrade Pen", "AutoUpgradeFarm", 3, t80.farm, v1364("autoUpgradeFarm"))
			v1375(p279, "Upgrade Pen Now", function()
				local v1503 = t28.nextPrice()

				if not v1503 then
					v40("Base", "Your pen is maxed.", "Success")
				elseif t12.money() < v1503 then
					v40("Base", "You need $" .. v53(v1503 - t12.money()) .. " more.", "Warning")
				else
					v74("FarmUpgrade")
					t2.upgrades += 1
				end
			end)
		end)
		p279:Section("Pets In Pen")
		v1434("Pets In Pen", function()
			t103.autoEquipBest = v1369(p279, "Auto Equip Best Pets", "AutoEquipBest", 8, function()
				t24.send("EquipBest")
			end, v1364("autoEquipBest"))
			t103.equipAfterCatch = v1367(p279, "Equip Best Pets After Every Catch", "EquipAfterCatch", v1364("equipAfterCatch"))
			v1369(p279, "Auto Put Hats On My Best Pen Pets", "AutoHats", 5, t81.step, v1364("autoHats"))
			v1375(p279, "Equip Best Pets Now", function()
				t24.send("EquipBest")
			end)
		end)
		p279:Section("Eggs")
		v1434("Eggs", function()
			t103.autoPlaceEggs = v1367(p279, "Auto Place Eggs In Pen", "AutoPlaceEggs", function(p280)
				t3.autoPlaceEggs = p280
				v1461()
			end)
			v1375(p279, "Place Eggs Now", function()
				if t24.eggCount() ~= 0 then
					task.spawn(function()
						local n33 = 0

						for i = 1, 20 do
							if not t75.placeEgg(function()
								return true
							end) then
								break
							end

							n33 += 1
							task.wait(0.3)
						end

						t24.holdGun()
						v40("Base", n33 > 0 and "Placed " .. n33 .. " eggs." or "Could not place eggs. Make sure your pen has room.", n33 > 0 and "Success" or "Warning")
					end)

					return
				end

				v40("Base", "You have no eggs.", "Warning")
			end)
		end)
		p279:Section("Pet Display")
		v1434("Pet Display", function()
			v1367(p279, "Hide My Pets", "HideMyPets", function(p281)
				t86.set("ShowMyPets", not p281)
			end)
			v1367(p279, "Hide Other Players' Pets", "HideOtherPets", function(p282)
				t86.set("ShowOtherPets", not p282)
			end)
		end)
		p279:Section("Go To")
		v1434("Go To", function()
			local function v1506(p283, p284)
				v1375(p279, p283, function()
					if v32("autoSnipe") or v32("autoAfk") then
						v40("Base", "Turn off Auto Snipe and Auto AFK Training first.", "Warning")

						return
					end

					local v1507, v1508 = t85.walk(p284)

					v40("Base", v1508, v1507 and "Success" or "Warning")
				end)
			end

			v1506("Teleport To My Pen", "pen")
			v1506("Teleport To Shooting Line", "line")
			v1506("Teleport To Gun Shop", "gunShop")
			v1506("Teleport To Sell Shop", "sellShop")
			v1506("Teleport To My AFK Station", "afk")
		end)
	end
	local function v1509(p285)
		p285:Section("Overview")
		v1434("Overview", function()
			v1337(v1382(p285, "Sell Status", "Checking..."), {
				{
					label = "Pets To Sell",
					fn = function()
						if next(t3.sellTiers or {}) == nil and not v32("sellWorse") and not v32("sellDupes") then
							return "Pick rarities to sell"
						end

						local v1510, v1511, v1512 = t63.plan()

						return #v1510 .. " for $" .. v53(v1511) .. "  |  Backpack " .. v1512 .. " / " .. t24.maxPets()
					end
				},
				{
					label = "Sold This Session",
					fn = function()
						return t2.sold .. " pets  |  $" .. v53(t2.soldMoney)
					end
				}
			}, 1)
		end)
		p285:Section("Sell Pets")
		v1434("Sell Pets", function()
			v1440(p285, "Sell These Rarities", t8, "SellTiers", "sellTiers")
			v1440(p285, "Never Sell These Mutations", t9, "KeepMuts", "keepMuts")
			p285:Dropdown({
				Title = "Never Sell Pets This Big Or Bigger",
				Values = t10,
				AllowNone = true,
				Flag = "KeepSize",
				Callback = function(p286)
					if type(p286) == "table" then
						p286 = p286[1]
					end

					t3.keepSize = tonumber(tostring(p286 or ""):match("%d+")) or 0
				end
			})
			v1371(p285, "Always Keep My Best Pets (How Many)", "KeepTop", 0, 100, 0, 1, v1364("keepTop"))
			v1371(p285, "Only Sell When My Backpack Has More Pets Than", "SellWhenAbove", 0, 1000, 0, 10, v1364("sellWhenAbove"))
			t103.autoSell = v1369(p285, "Auto Sell Pets", "AutoSell", 8, function()
				t63.run(false)
			end, v1364("autoSell"))
			t103.sellWorse = v1367(p285, "Sell Pets That Earn Less Than My Worst Pen Pet", "SellWorse", v1364("sellWorse"))
			v1367(p285, "Sell Duplicate Pets (Keep The Best Of Each)", "SellDupes", v1364("sellDupes"))
			t103.sellWhenFull = v1367(p285, "Sell When Backpack Is Full", "SellWhenFull", v1364("sellWhenFull"))
			v1375(p285, "Sell Pets Now", function()
				if next(t3.sellTiers or {}) ~= nil or v32("sellWorse") or v32("sellDupes") then
					task.spawn(function()
						local v1513, v1514 = t63.run(true)

						v40("Sell", v1513 > 0 and "Sold " .. v1513 .. " pets for $" .. v53(v1514) .. "." or "Nothing matched.", v1513 > 0 and "Success" or "Warning")
					end)

					return
				end

				v40("Sell", "Pick rarities to sell first.", "Warning")
			end)
		end)
	end
	local function v1515(p287)
		p287:Section("Overview")
		v1434("Overview", function()
			v1337(v1382(p287, "Shop Status", "Checking..."), {
				{
					label = "Money",
					fn = function()
						return "$" .. v53(t12.money()) .. (v44(t3.keepMoney, 0) > 0 and "  |  Keeping $" .. v53(t3.keepMoney) or "")
					end
				},
				{
					label = "Gun",
					fn = function()
						local v1516 = t72.nextAny()

						return t72.name(t12.gunId()) .. "  |  " .. (v1516 and "Next: " .. tostring(v1516[2]) .. " $" .. v53(v1516[4]) or "Best gun owned")
					end
				}
			}, 1)
		end)
		p287:Section("Gun Shop")
		v1434("Gun Shop", function()
			t103.autoBuyGuns = v1367(p287, "Auto Buy Better Guns", "AutoBuyGuns", function(p288)
				t3.autoBuyGuns = p288

				if p288 and not v32("autoSnipe") then
					task.spawn(t72.trip)
				end
			end)
			t103.equipBestGun = v1369(p287, "Always Use My Best Gun", "EquipBestGun", 20, function()
				if not v32("autoSnipe") and not v32("autoAfk") and t72.wants() then
					t72.trip(function()
						return v32("equipBestGun") or v32("autoBuyGuns")
					end)
				end
			end, v1364("equipBestGun"))

			local t115 = {}

			pcall(function()
				for _, v in ipairs(t72.list()) do
					table.insert(t115, t72.label(v))
				end
			end)

			if #t115 == 0 then
				t115 = { "Loading..." }
			end

			local u1520

			p287:Dropdown({
				Title = "Pick A Gun",
				Values = t115,
				Flag = "PickGun",
				Callback = function(p289)
					if type(p289) == "table" then
						p289 = p289[1]
					end

					u1520 = t72.byLabel(p289)
				end
			})

			local function v1521(p290)
				if not v32("autoSnipe") then
					task.spawn(function()
						local v1522, v1523 = p290(u1520)

						v40("Shop", tostring(v1523 or v1522 and "Done." or "Failed."), v1522 and "Success" or "Warning")
					end)

					return
				end

				v40("Shop", "Turn off Auto Snipe first, then try again.", "Warning")
			end

			v1375(p287, "Buy Selected Gun", function()
				v1521(t72.buyOne)
			end)
			v1375(p287, "Equip Selected Gun", function()
				v1521(t72.equipOne)
			end)
		end)
		p287:Section("Budget")
		v1434("Budget", function()
			p287:Input({
				Title = "Always Keep This Much Money",
				Placeholder = "0",
				Flag = "KeepMoney",
				Callback = function(p291)
					t3.keepMoney = v1437(p291)
				end
			})
		end)
	end
	local function v1524()
		for _, v in ipairs(t33.all()) do
			if v.Id == "Train" then
				return v
			end
		end

		return nil
	end
	local function v1527(p292)
		p292:Section("Overview")
		v1434("Overview", function()
			v1337(v1382(p292, "Training Status", "Checking..."), {
				{
					label = "Now",
					fn = function()
						if t12.afk() then
							return "Training at your station"
						end

						return v32("autoAfk") and (t50.note or "Heading to your station") or "Not training"
					end
				},
				{
					label = "Scope Points",
					fn = function()
						local v1528 = t12.points() - v44(t2.start.points, t12.points())

						return v53(t12.points()) .. "  (+" .. v53(v1528) .. " this session  |  " .. v53(t92.perHour(v1528)) .. " per hour)"
					end
				},
				{
					label = "Scope Zoom",
					fn = function()
						local v1529 = t12.reachStage()

						return "x" .. v53(t12.zoom()) .. (v1529 and "  |  Range: " .. tostring(v1529) or "")
					end
				},
				{
					label = "Target",
					fn = function()
						local v1530 = t62.levels()[t62.level()]

						return v1530 and v1530.Name .. "  |  " .. v53(v1530.Points) .. " points per shot" or "Loading..."
					end
				},
				{
					label = "Next Target",
					fn = function()
						local v1531 = t62.levels()[t62.level() + 1]

						if not v1531 then
							return "Maxed"
						end

						local v1532 = t12.money() >= v44(v1531.Price, 0) and "  (can afford)" or ""

						return v1531.Name .. "  |  " .. v53(v1531.Points) .. " points per shot  |  $" .. v53(v1531.Price) .. v1532
					end
				},
				{
					label = "Training Quest",
					fn = function()
						local v1533 = v1524()

						return v1533 and t33.text(v1533) or "None today"
					end
				}
			}, 1)
		end)
		p292:Section("AFK Training")
		v1434("AFK Training", function()
			t103.autoAfk = v1367(p292, "Auto AFK Training", "AutoAfk", function(p293)
				t3.autoAfk = p293
				v1461()
			end)
			t103.afkBoost = v1369(p292, "Auto Boost Training", "AfkBoost", 0.15, t62.boost, v1364("afkBoost"))
			v1375(p292, "Start AFK Farm (Training, Boost And Upgrades)", function()
				t112.apply("afk")
			end)
			v1375(p292, "Teleport To My AFK Station", function()
				if v32("autoSnipe") or v32("autoAfk") then
					v40("Training", "Turn off Auto Snipe and Auto AFK Training first.", "Warning")

					return
				end

				local afk, v1535 = t85.walk("afk")

				v40("Training", v1535, afk and "Success" or "Warning")
			end)
			v1375(p292, "Stop Training Now", function()
				if v32("autoAfk") and t103.autoAfk then
					pcall(t103.autoAfk.Set, t103.autoAfk, false)
				end

				if t12.afk() then
					v74("AfkLeave")
				end
			end)
		end)
		p292:Section("Target Upgrades")
		v1434("Target Upgrades", function()
			t103.autoUpgradeAfk = v1369(p292, "Auto Upgrade AFK Target", "AutoUpgradeAfk", 3, t80.afk, v1364("autoUpgradeAfk"))
			v1375(p292, "Upgrade AFK Target Now", function()
				local v1536 = t62.nextPrice()

				if not v1536 then
					v40("Training", "Your AFK target is maxed.", "Success")
				elseif t12.money() < v1536 then
					v40("Training", "You need $" .. v53(v1536 - t12.money()) .. " more.", "Warning")
				else
					v74("AfkUpgrade", t62.level() + 1)
					t2.upgrades += 1
				end
			end)
		end)
		p292:Section("Training While Sniping")
		v1434("Training While Sniping", function()
			t103.afkIdle = v1367(p292, "Snipe While AFK Training (Train Until A Good Animal Shows Up)", "AfkIdle", v1364("afkIdle"))
			t103.goldenOnly = v1367(p292, "AFK Train Outside Golden Sun, Snipe During It", "GoldenOnly", v1364("goldenOnly"))
			t103.goalAfk = v1367(p292, "AFK Train After Reaching A Snipe Goal", "GoalAfk", v1364("goalAfk"))
		end)
	end
	local function v1537(p294)
		p294:Section("Overview")
		v1434("Overview", function()
			v1337(v1382(p294, "Event Status", "Checking..."), {
				{
					label = "Goblin King",
					fn = t48.text
				},
				{
					label = "Sleigh Run Portal",
					fn = t30.sleighText
				},
				{
					label = "Gold Mine Rift",
					fn = t30.riftText
				}
			}, 1)
		end)
		p294:Section("Goblin King")
		v1434("Goblin King", function()
			v1363(v1382(p294, "Goblin King Fight", "Checking..."), function()
				return "Now: " .. t48.note .. "\nBursts Fired: " .. t48.shots
			end, 1)
			v1369(p294, "Auto Shoot The Goblin King", "AutoGoblin", 0.1, t48.step, function(p295)
				t3.autoGoblin = p295

				if not p295 then
					t48.stop()
				end
			end)
			v1367(p294, "Notify Me When The Goblin King Is Coming", "GoblinNotify", v1364("goblinNotify"))
			v1367(p294, "Send Webhook When The Goblin King Is Coming", "HookGoblin", v1364("hookGoblin"))
		end)
		p294:Section("Christmas Pass")
		v1434("Christmas Pass", function()
			v1363(v1382(p294, "Pass Status", "Checking..."), t82.passText, 2)
			v1363(v1382(p294, "My Quests", "Checking..."), function()
				local v1538 = t33.all()

				if #v1538 == 0 then
					return "No quests right now."
				end

				local t116 = {}

				for i, v in ipairs(v1538) do
					table.insert(t116, i .. ". " .. t33.text(v))
				end

				return table.concat(t116, "\n")
			end, 2)
			v1369(p294, "Auto Claim Christmas Pass Rewards And Quests", "AutoPass", 20, t82.pass, v1364("autoPass"))
			v1375(p294, "Claim Everything Now", function()
				task.spawn(function()
					local v1542 = t82.pass()
					local v1543 = v40
					local s4 = "Christmas Pass"
					local v1545 = v1542 > 0

					if v1545 then
						v1545 = "Claimed " .. v1542 .. " reward" .. (v1542 == 1 and "" or "s") .. "."
					end

					v1543(s4, v1545 or "Nothing ready to claim yet.", v1542 > 0 and "Success" or "Info")
				end)
			end)
			t103.questFirst = v1367(p294, "Snipe Animals For My Pass Quests First", "QuestFirst", v1364("questFirst"))
			v1367(p294, "Send Webhook When I Reach A New Pass Tier", "HookPass", v1364("hookPass"))
		end)
		p294:Section("Candy Cane Shop")
		v1434("Candy Cane Shop", function()
			v1440(p294, "Buy These With Candy Canes", t82.SHOP_NAMES, "CaneItems", "caneItems")
			v1371(p294, "Always Keep This Many Candy Canes", "KeepCanes", 0, 10000, 0, 100, v1364("keepCanes"))
			v1369(p294, "Auto Buy From The Candy Cane Shop", "AutoCaneShop", 30, t82.shop, v1364("autoCaneShop"))
		end)
		p294:Section("Sleigh Run")

		local function v1546()
			v1367(p294, "Notify Me When The Sleigh Run Portal Opens", "SleighNotify", v1364("sleighNotify"))
			v1367(p294, "Send Webhook When The Sleigh Run Portal Opens", "HookSleigh", v1364("hookSleigh"))
		end

		v1434("Sleigh Run", v1546)
		p294:Section("Gold Mine Rift")
		v1434("Gold Mine Rift", function()
			v1363(v1382(p294, "Gold Mine Run", "Checking..."), t53.text, 1)
			t103.autoMine = v1367(p294, "Auto Do Gold Mine Runs", "AutoMine", function(p296)
				t3.autoMine = p296

				if not p296 then
					t53.stop()
				end

				v1461()
			end)
			v1367(p294, "Go Home After Each Gold Mine Run", "MineHome", v1364("mineHome"))
			v1367(p294, "Notify Me When The Gold Mine Rift Opens", "RiftNotify", v1364("riftNotify"))
			v1367(p294, "Send Webhook When The Gold Mine Rift Opens", "HookRift", v1364("hookRift"))
		end)
		p294:Section("Event Sign")
		v1434("Event Sign", function()
			v1375(p294, "Claim Event RSVP Reward", function()
				local EventClaim = v72("EventClaim")

				if not EventClaim then
					v40("Event", "No event reward right now.", "Warning")

					return
				end

				task.spawn(function()
					local ok, result = pcall(EventClaim.InvokeServer, EventClaim)

					v40("Event", ok and result ~= false and "Asked for the event reward. RSVP to the event first if nothing came." or "Couldn't claim. RSVP to the event first.", ok and "Info" or "Warning")
				end)
			end)
		end)
	end
	local function v1550(p297)
		p297:Section("Other Rewards")
		v1434("Other Rewards", function()
			v1369(p297, "Auto Claim Offline Earnings", "AutoOffline", 60, t82.offline, v1364("autoOffline"))
			v1369(p297, "Auto Claim Free Chest", "AutoChest", 60, t82.chest, v1364("autoChest"))
			v1369(p297, "Auto Claim Index Trails", "AutoTrails", 120, t82.trails, v1364("autoTrails"))
		end)
		p297:Section("Codes")
		v1434("Codes", function()
			local s5 = ""

			p297:Input({
				Title = "Code",
				Placeholder = "Type a code",
				Flag = "RedeemCode",
				Callback = function(p298)
					s5 = tostring(p298 or "")
				end
			})
			v1375(p297, "Redeem Code", function()
				if s5 == "" then
					v40("Codes", "Type a code first.", "Warning")

					return
				end

				local v1552, v1553 = t82.redeem(s5)

				v40("Codes", v1552 and "Result: " .. tostring(v1553) or v1553, v1552 and "Success" or "Warning")
			end)
		end)
	end
	local function v1554(p299)
		p299:Section("This Session")
		v1434("This Session", function()
			v1363(v1382(p299, "Session", "Checking..."), t92.session, 1)
			v1375(p299, "Reset Session Stats", function()
				t92.snapshot()
				v40("Stats", "Session stats reset.", "Success")
			end)
		end)
		p299:Section("Catches By Rarity")
		v1434("Catches By Rarity", function()
			v1363(v1382(p299, "This Session", "Checking..."), t92.tiers, 2)
		end)
		p299:Section("Recent Catches")
		v1434("Recent Catches", function()
			v1363(v1382(p299, "Last 10 Catches", "Checking..."), t92.recent, 1)
		end)
	end
	local function v1555(p300)
		p300:Section("ESP")
		v1434("ESP", function()
			t103.animalEsp = v1369(p300, "Animal ESP", "AnimalEsp", 0.3, t87.step, function(p301)
				t3.animalEsp = p301

				if not p301 then
					t87.clear()
				end
			end)
			v1367(p300, "Only Show Animals I Would Snipe", "OnlyWantedEsp", v1364("onlyWantedEsp"))
			v1367(p300, "Hide ESP Outlines", "EspNoOutline", v1364("espNoOutline"))
			v1367(p300, "Hide ESP Distance", "EspNoDistance", v1364("espNoDistance"))
			v1371(p300, "ESP Text Size", "EspSize", 9, 22, 13, 1, v1364("espSize"))
		end)
		p300:Section("World")
		v1434("World", function()
			v1367(p300, "Full Bright", "FullBright", function(p302)
				t3.fullBright = p302
				v1306(p302)
			end)
		end)
		p300:Section("Screen")
		v1434("Screen", function()
			v1367(p300, "On-Screen Info", "Overlay", function(p303)
				t3.overlay = p303
				t105.sync(p303)
			end)
			v1367(p300, "Hide The Big Next Shot Timer", "HideShotTimer", v1364("hideShotTimer"))
			v1367(p300, "Hide The Snipe Progress Meter", "HideMeter", function(p304)
				t3.hideMeter = p304

				if p304 then
					t52.clear()
				end
			end)
		end)
		p300:Section("Camera")
		v1434("Camera", function()
			v1369(p300, "Custom Field Of View", "FovOn", 0.1, t91.fov, function(p305)
				t3.fovOn = p305

				if not p305 then
					t91.fov()
				end
			end)
			v1371(p300, "Field Of View", "FovValue", 30, 120, 90, 1, v1364("fov"))
		end)
	end
	local function v1556(p306)
		p306:Section("Protection")
		v1434("Protection", function()
			t103.antiAfk = v1367(p306, "Anti AFK", "AntiAfk", v1364("antiAfk"))
			t103.autoReconnect = v1367(p306, "Auto Reconnect On Kick", "AutoReconnect", v1364("autoReconnect"))
			v1367(p306, "Reset Character If Snipe Gets Stuck", "ResetStuck", v1364("resetStuck"))
		end)
		p306:Section("Fixes")
		v1434("Fixes", function()
			v1375(p306, "Fix My Camera", function()
				if t71.reset() then
					v40("Player", "Camera is back on your character.", "Success")
				end
			end)
			v1375(p306, "Free My Mouse", function()
				UserInputService.MouseBehavior = Enum.MouseBehavior.Default
				UserInputService.MouseIconEnabled = true
			end)
		end)
	end
	local function v1557(p307)
		p307:Section("Performance")
		v1434("Performance", function()
			v1367(p307, "FPS Cap", "FpsCapOn", function(p308)
				t3.fpsCapOn = p308

				local v1558 = v1333(p308 and (tonumber(t3.fps) or 240) or 0)

				t2.fpsSet = v1558 and p308 or t2.fpsSet

				if p308 and not v1558 then
					v40("Performance", "Your executor does not support FPS cap.", "Warning")
				end
			end)
			v1371(p307, "Max FPS", "FpsValue", 15, 360, 240, 1, function(p309)
				t3.fps = p309

				if t3.fpsCapOn then
					v1333(p309)
				end
			end)
			v1367(p307, "No Rendering", "NoRender", function(p310)
				RunService:Set3dRenderingEnabled(not p310)
			end)
			v1367(p307, "Hide Particles", "NoParticles", function(p311)
				t3.noParticles = p311
				v1315(p311)
			end)
			v1367(p307, "Low Graphics", "LowGraphics", function(p312)
				t3.lowGraphics = p312
				t90.apply(p312)
			end)
			v1367(p307, "Stop Rendering When Roblox Is In The Background", "BgNoRender", function(p313)
				t3.bgNoRender = p313

				if not p313 and t2.bgOff then
					t2.bgOff = false
					RunService:Set3dRenderingEnabled(true)
				end
			end)
			v1367(p307, "Hide Map Decorations", "HideDecor", function(p314)
				t97.decor(p314)

				if t97.active() then
					v37("HideSweep", 3, t97.sweep)
				else
					v39("HideSweep")
				end
			end)
		end)
		p307:Section("Other Players")
		v1434("Other Players", function()
			local function v1559()
				if t97.active() then
					v37("HideSweep", 3, t97.sweep)
				else
					v39("HideSweep")
				end
			end

			v1367(p307, "Hide Other Players' Pens And Pets", "HideFarms", function(p315)
				t97.farms(p315)
				v1559()
			end)
			v1367(p307, "Hide Other Players", "HidePlayers", function(p316)
				t97.players(p316)
				v1559()
			end)
		end)
	end
	local function v1560(p317)
		p317:Section("Discord Webhook")
		v1434("Discord Webhook", function()
			p317:Input({
				Title = "Webhook Link",
				Placeholder = "https://discord.com/api/webhooks/...",
				Flag = "WebhookUrl",
				Callback = function(p318)
					t3.webhook = tostring(p318 or "")
				end
			})
			p317:Input({
				Title = "My Discord User ID (For Pings)",
				Placeholder = "123456789012345678",
				Flag = "WebhookPing",
				Callback = function(p319)
					t3.hookPing = tostring(p319 or "")
				end
			})
			v1367(p317, "Ping Me On Rare Catches And Alerts", "HookPingOn", v1364("hookPingOn"))
			v1375(p317, "Send Test Message", function()
				task.spawn(function()
					local v1561, v1562 = t51.send("NEOX HUB Connected", t51.progressText(), nil, true)

					v40("Webhook", v1561 and "Test message sent." or v1562, v1561 and "Success" or "Warning")
				end)
			end)
		end)
		p317:Section("Catches")
		v1434("Catches", function()
			v1367(p317, "I Catch A Rare Animal", "HookCatch", v1364("hookCatch"))
			p317:Dropdown({
				Title = "Lowest Rarity To Send",
				Values = t8,
				AllowNone = true,
				Flag = "HookCatchMin",
				Callback = function(p320)
					if type(p320) == "table" then
						p320 = p320[1]
					end

					t3.hookCatchMin = p320
				end
			})
			v1367(p317, "I Catch A Mutated Animal", "HookMutated", v1364("hookMutated"))
			v1367(p317, "I Catch A 10x Or Bigger Animal", "HookBig", v1364("hookBig"))
			v1367(p317, "I Catch An Animal Missing From My Index", "HookNew", v1364("hookNew"))
		end)
		p317:Section("Animals Showing Up")
		v1434("Animals Showing Up", function()
			v1367(p317, "An Animal From My Alert Rarities Shows Up", "HookAlert", v1364("hookAlert"))
			v1367(p317, "An Animal Missing From My Index Shows Up", "HookMissing", v1364("hookMissing"))
			v1367(p317, "Golden Sun Weather Starts", "HookWeather", v1364("hookWeather"))
		end)
		p317:Section("Problems")
		v1434("Problems", function()
			v1367(p317, "My Backpack Is Full", "HookFull", v1364("hookFull"))
			v1367(p317, "Auto Snipe Gets Stuck", "HookStuck", v1364("hookStuck"))
			v1367(p317, "Shots Keep Saying It Got Away!", "HookGone", v1364("hookGone"))
		end)
		p317:Section("Progress")
		v1434("Progress", function()
			v1367(p317, "Auto Snipe Stops Because A Goal Was Reached", "HookStop", v1364("hookStop"))
			v1367(p317, "Send A Progress Report", "HookReport", function(p321)
				t3.hookReport = p321
				t96.lastReport = os.clock()
			end)
			v1371(p317, "Send A Report Every (Minutes)", "HookEvery", 5, 120, 30, 5, v1364("hookEvery"))
		end)
	end
	local function v1563(p322)
		p322:Section("Overview")
		v1434("Overview", function()
			v1363(v1382(p322, "Server Info", "Checking..."), t92.server, 1)
		end)
		p322:Section("Server")
		v1434("Server", function()
			v1369(p322, "Auto Hop When Ping Is High", "PingHop", 2, t104.step, function(p323)
				t3.pingHop = p323
				t104.since = nil
			end)
			v1371(p322, "Max Ping (ms)", "HopPing", 150, 1500, 400, 50, v1364("hopPing"))
			v1375(p322, "Rejoin", v1320)
			v1375(p322, "Server Hop", function()
				if not v1319(false) then
					v40("Server", "No other server found.", "Warning")
				end
			end)
			v1375(p322, "Join Smallest Server", function()
				if not v1319(true) then
					v40("Server", "No other server found.", "Warning")
				end
			end)
		end)
		p322:Section("Utility")
		v1434("Utility", function()
			v1375(p322, "Copy Job Id", function()
				v29:Copy(game.JobId)
			end)
		end)
	end
	local function v1564(p324, p325)
		local _

		return setmetatable({}, {
			__index = function(p326, p327)
				local v1569 = p324[p327]

				if type(v1569) == "function" then
					local function v1570(...)
						local ok, result = pcall(v1569, p324, select(2, ...))

						if ok then
							return result
						end

						v40("NEOX HUB", p325 .. ": " .. tostring(result), "Error")

						return nil
					end

					return v1570
				end

				return v1569
			end
		})
	end
	local function v1573(p328, p329, p330, p331)
		local _

		return p328:Tab({
			Title = p329,
			Icon = p330,
			Build = function(p332)
				v1380(p329, function()
					p331(v1564(p332, p329))
				end)
			end
		})
	end

	local v1578 = v1379:TabSection({
		Title = "Main"
	})

	v1573(v1578, "Snipe", "crosshair", v1481)
	v1573(v1578, "Base", "house", v1497)
	v1573(v1578, "Sell", "coins", v1509)
	v1573(v1578, "Shop", "shopping-cart", v1515)
	v1573(v1578, "Training", "dumbbell", v1527)
	v1573(v1578, "Rewards", "gift", v1550)
	v1573(v1578, "Event", "snowflake", v1537)
	v1573(v1578, "Stats", "trophy", v1554)
	v1573(v1578, "Webhook", "bell", v1560)

	local v1579 = v1379:TabSection({
		Title = "Utility"
	})

	v1573(v1579, "Visuals", "eye", v1555)
	v1573(v1579, "Player", "user", v1556)
	v1573(v1579, "Performance", "gauge", v1557)
	v1573(v1579, "Server", "server", v1563)
end

do
	local t117 = {
		file = "NEOX HUB/SnipeForAnimals_AutoLoad.txt"
	}

	t117.get = function()
		local ok, result = pcall(function()
			if type(isfile) == "function" and isfile(t117.file) then
				return readfile(t117.file)
			end

			return nil
		end)
		local v1583 = ok and type(result) == "string" and result:gsub("^%s+", ""):gsub("%s+$", "") or nil
		local v1584 = v1583 ~= "" and v1583 or nil

		return v1584
	end

	local function set(p333)
		pcall(function()
			if type(isfolder) == "function" then
				if not (type(makefolder) ~= "function" or isfolder("NEOX HUB")) then
					makefolder("NEOX HUB")
				end
			end

			if p333 and p333 ~= "" and p333 ~= "None" then
				writefile(t117.file, p333)
			elseif type(delfile) == "function" and type(isfile) == "function" and isfile(t117.file) then
				delfile(t117.file)
			end
		end)
	end

	t117.set = set

	local function list()
		local t118 = { "None" }
		local ok, result = pcall(function()
			return v1379:ListConfigs()
		end)
		local v1590 = ok and type(result) == "table" and result or {}

		for _, v in ipairs(v1590) do
			table.insert(t118, v)
		end

		return t118
	end

	t117.list = list

	local t119 = {}

	v1380("Settings", function()
		local v1594 = v1379:SettingsTab({
			Server = false
		})

		v1594:Section("Auto Load")

		local v1595 = t117.get()
		local v1596 = v1594:Dropdown({
			Title = "Auto Load This Config When The Script Starts",
			Values = t117.list(),
			Value = v1595,
			Callback = function(p334)
				if type(p334) == "table" then
					p334 = p334[1]
				end

				t117.set(p334)

				if p334 and p334 ~= "None" then
					v40("Auto Load", "\"" .. tostring(p334) .. "\" will load every time the script starts.", "Success")
				end
			end
		})

		v1594:Button({
			Title = "Refresh Config List",
			Callback = function()
				pcall(function()
					v1596:Refresh(t117.list(), true)
				end)
			end
		})
		v1594:Section("Keybinds")

		local function v1597(p335, p336, p337)
			t119[p336] = {
				element = v1594:Keybind({
					Title = p335,
					Flag = p336,
					Callback = function()
					end
				}),
				run = function()
					if not t103[p337] then
						pcall(function()
							v1379:BuildAllTabs()
						end)
					end

					local v1598 = t103[p337]

					if v1598 then
						v1598:Set(not v1598.Value)
						v40("NEOX HUB", p335:gsub(" Key$", "") .. (v1598.Value and " on" or " off"), v1598.Value and "Success" or "Info")
					end
				end
			}
		end

		v1597("Auto Snipe Key", "AutoSnipeKey", "autoSnipe")
		v1597("Auto AFK Training Key", "AutoAfkKey", "autoAfk")
		v1597("Auto Boost Training Key", "AfkBoostKey", "afkBoost")
		v1597("Auto Sell Pets Key", "AutoSellKey", "autoSell")
		v1597("Animal ESP Key", "AnimalEspKey", "animalEsp")
		t119.StopAllKey = {
			element = v1594:Keybind({
				Title = "Stop Everything Key",
				Flag = "StopAllKey",
				Callback = function()
				end
			}),
			run = function()
				for _, v in ipairs(t101) do
					if type(v) == "table" and v.Value == true and type(v.Set) == "function" then
						pcall(v.Set, v, false)
					end
				end

				t45.unbind()
				t26.stop()
				t50.note = nil
				v40("NEOX HUB", "Stopped every auto feature.", "Warning")
			end
		}
	end)

	local function v1601(p338)
		local element = p338 and p338.element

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
		local v1608 = ok and result or nil

		return v1608
	end

	pcall(function()
		v35(UserInputService.InputBegan, function(p339)
			if p339.UserInputType ~= Enum.UserInputType.Keyboard or UserInputService:GetFocusedTextBox() then
				return
			end

			local KeyCode = p339.KeyCode

			task.defer(function()
				local u1610 = false

				pcall(function()
					u1610 = v1379._consumedKey == KeyCode or v1379._consumedAt and os.clock() - v1379._consumedAt < 0.3
				end)

				if u1610 then
					return
				end

				for _, v in pairs(t119) do
					local element = v.element

					if (type(element) ~= "table" or not element.Listening) and v1601(v) == KeyCode then
						task.spawn(pcall, v.run)
					end
				end
			end)
		end)
	end)
	pcall(function()
		RunService:BindToRenderStep("NEOX_SFA_Mouse", Enum.RenderPriority.Last.Value + 5, function()
			if not t2.alive then
				return
			end

			local u1614 = false
			local u1615 = false

			pcall(function()
				local v1616 = v1379.Minimized == true

				u1614 = v1379.Open == true
				u1615 = v1616
			end)

			if not u1614 or u1615 or UserInputService.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
				return
			end

			if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
				return
			end

			UserInputService.MouseBehavior = Enum.MouseBehavior.Default

			if not UserInputService.MouseIconEnabled then
				UserInputService.MouseIconEnabled = true
			end
		end)
	end)
	task.spawn(function()
		task.wait(1)

		local now = os.clock()

		while t2.alive and os.clock() - now < 25 do
			local u1618 = false

			pcall(function()
				u1618 = t13.rawIndex() ~= nil and v43("ReachStage") ~= nil and t11.shared("Eggs") ~= nil
			end)

			if u1618 then
				break
			end

			task.wait(0.5)
		end

		t13.cache = {}
		t13.tierAt = nil
		task.wait(0.5)

		local t120 = {}

		pcall(function()
			t120 = table.clone(v1379.Tabs or {})
		end)

		for _, v in ipairs(t120) do
			if not t2.alive then
				return
			end

			pcall(function()
				v:Build()
			end)
			task.wait()
		end

		pcall(function()
			v1379:BuildAllTabs()
		end)
		pcall(function()
			local v1622 = v1381()

			if t103.snipeNames and #v1622 > 0 then
				t103.snipeNames:Refresh(v1622, true)
			end
		end)

		local v1623 = t117.get()

		if v1623 and t2.alive then
			local ok, result, result2 = pcall(function()
				return v1379:LoadConfig(v1623)
			end)

			if ok and result then
				v40("Auto Load", "Loaded config \"" .. v1623 .. "\".", "Success")
			else
				v40("Auto Load", "Could not load \"" .. v1623 .. "\": " .. tostring(result2 or result), "Warning")
			end
		end
	end)
end

pcall(function()
	local HerdKill = v72("HerdKill")

	if HerdKill then
		v35(HerdKill.OnClientEvent, t96.caught)
	end
end)

do
	pcall(function()
		local HerdRefused = v72("HerdRefused")

		if HerdRefused then
			v35(HerdRefused.OnClientEvent, t50.refused)
		end
	end)
end

pcall(function()
	v35(UserInputService.InputBegan, function(p340, p341)
		if p341 or t50.scoped() then
			return
		end

		local KeyCode = p340.KeyCode

		if KeyCode == Enum.KeyCode.W then
			t26.manualUntil = os.clock() + 4
		elseif KeyCode == Enum.KeyCode.A or KeyCode == Enum.KeyCode.S or KeyCode == Enum.KeyCode.D or KeyCode == Enum.KeyCode.Space then
			t26.manualUntil = os.clock() + 4

			return
		end
	end)
end)

do
	pcall(function()
		v35(UserInputService.WindowFocusReleased, function()
			if t3.bgNoRender then
				t2.bgOff = true
				RunService:Set3dRenderingEnabled(false)
			end
		end)
		v35(UserInputService.WindowFocused, function()
			if t2.bgOff then
				t2.bgOff = false
				RunService:Set3dRenderingEnabled(true)
			end
		end)
	end)
end

do
	v35(LocalPlayer.Idled, function()
		if t3.antiAfk then
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end
	end)
end

pcall(function()
	v35(GuiService.ErrorMessageChanged, function()
		if t3.autoReconnect then
			task.delay(4, v1320)
		end
	end)
end)
t92.snapshot()
v37("Watch", 1, t96.step)
v37("Meter", 0.1, t52.step)
v37("CamFix", 0.5, t71.step)