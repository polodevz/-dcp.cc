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
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local LocalPlayer = Players.LocalPlayer

local function v15()
	local ok, result = pcall(function()
		return getgenv()
	end)
	local _G_ = ok and type(result) == "table" and result or _G

	return _G_
end

local v19 = v15()

if type(v19.NEOX_CAT_Unload) == "function" then
	pcall(v19.NEOX_CAT_Unload)
end

local function v20()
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

local v28 = v20()

if not v28 then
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
	start = {},
	chopped = 0,
	fruits = 0,
	fed = 0,
	taken = 0,
	placed = 0,
	hatched = 0,
	sold = 0,
	upgrades = 0,
	bought = 0,
	claims = 0,
	giants = 0,
	mutatedPets = 0,
	best = nil,
	recent = {},
	byTier = {},
	lastProgress = os.clock(),
	fxHidden = {}
}
local t3 = {
	fullFarm = false,
	snowFirst = false,
	autoRescue = false,
	trapSafe = false,
	trapAlert = false,
	hookTrapped = false,
	webhookRare = "",
	hookKick = false,
	hookPetsFull = false,
	hookGoal = false,
	hookPlain = false,
	eventAlerts = false,
	hookEvents = false,
	instantPrompts = false,
	instantFeed = false,
	autoPotion = false,
	autoSnowman = false,
	espSnowy = false,
	hookSnowman = false,
	walkMove = false,
	moveMode = nil,
	trainWhen = {},
	feedOrder = nil,
	eggOrder = nil,
	noFeedMuts = {},
	noFeedGiant = false,
	feedChestnuts = false,
	takeIfRoom = false,
	eggMutAlert = false,
	hookEggMut = false,
	penOrder = nil,
	lockMutated = false,
	lockGiant = false,
	lockTiers = {},
	petAlert = false,
	plantPick = nil,
	hatchAlert = false,
	treePick = nil,
	tradeAccept = nil,
	tradeDeclineAll = false,
	tradeFriendsOnly = false,
	tradeNotify = false,
	tradeAntiScam = false,
	tradeAutoReady = false,
	tradeMargin = 10,
	tradeRarity = nil,
	tradePoints = 0,
	tradeChoc = 0,
	tradePlayer = nil,
	hookTrade = false,
	tradeMut = nil,
	tradeTimeout = 0,
	tradeChangeNote = false,
	tradeFill = {},
	finderGui = false,
	tradeAutoFill = false,
	tradeAutoCurrency = false,
	tradeAutoSend = false,
	tradeAutoAll = false,
	skipBusyTrees = false,
	giantMin = 0,
	mutTreeAlert = false,
	hookMutTree = false,
	mutHop = false,
	mutHopMins = 5,
	gardenTake = nil,
	glideBoost = 2,
	autoSpeed = false,
	avoidTraps = false,
	espTraps = false,
	devStop = false,
	devLeave = false,
	autoTitan = false,
	autoPlant = false,
	autoPops = false,
	cycleOn = false,
	cycleChop = 10,
	cycleTrain = 5,
	incSlots = {},
	zones = {},
	treeMode = nil,
	pickMode = nil,
	wantMuts = {},
	keepWantMuts = false,
	homeBase = false,
	sellInFarm = false,
	feedAt = 5,
	hookWantMut = false,
	takeMutated = false,
	antiKnock = false,
	batAura = false,
	batWho = nil,
	batReach = false,
	batFriends = false,
	batChase = false,
	holdSpot = false,
	dodgeSwings = false,
	keepAway = false,
	regrab = false,
	hitAlert = false,
	hpBar = false,
	hideOtherTrees = false,
	quietMode = false,
	antiVoid = false,
	pauseOnMove = false,
	stuckRejoin = false,
	hpBarAll = false,
	batEsp = false,
	hookHit = false,
	chopAura = false,
	wsOn = false,
	ws = 24,
	jpOn = false,
	jp = 60,
	infJump = false,
	noclip = false,
	fly = false,
	flySpeed = 50,
	espPlayers = false,
	espDistance = false,
	espChams = false,
	espTracers = false,
	espMutTrees = false,
	espEggs = false,
	espHoliday = false,
	espDist = 1500,
	straightMove = false,
	holidayChop = false,
	holidayCarry = false,
	holidayOpen = false,
	holidayGoblin = false,
	tpSpeed = 60,
	autoGiant = false,
	autoSpins = false,
	autoPresent = false,
	autoChop = false,
	autoPickup = false,
	autoFeed = false,
	autoTake = false,
	autoPlace = false,
	autoHatch = false,
	autoEquipBest = false,
	autoTrain = false,
	trainForNext = false,
	takeAt = nil,
	pickAnyFruit = false,
	gotoZone = nil,
	gotoPlace = nil,
	gotoPlayer = nil,
	stopAfterMins = 0,
	stopAtForce = 0,
	overlay = false,
	carrierEsp = false,
	alertGiant = false,
	hookGiantSpawn = false,
	crowdHop = false,
	crowdMax = 3,
	muteGame = false,
	smallPets = false,
	grabGiants = false,
	autoSkin = false,
	autoBestAxe = false,
	autoSell = false,
	sellTiers = {},
	keepMuts = {},
	keepGiant = false,
	sellAbove = 0,
	autoIncubators = false,
	autoPen = false,
	autoTrainUp = false,
	autoAxe = false,
	autoGarden = false,
	keepCash = 0,
	autoMount = false,
	autoRide = false,
	autoTrail = false,
	autoWearTrail = false,
	autoQuests = false,
	autoDaily = false,
	autoIndex = false,
	autoOffline = false,
	autoMoon = false,
	autoFreeGift = false,
	autoXmas = false,
	xmasItems = {},
	keepChoc = 0,
	fruitEsp = false,
	fullBright = false,
	fovOn = false,
	fov = 90,
	antiAfk = false,
	autoReconnect = false,
	resetStuck = false,
	noParticles = false,
	lowGraphics = false,
	hideOthers = false,
	hidePens = false,
	hidePetsOthers = false,
	autoAdBoost = false,
	bgNoRender = false,
	fpsCapOn = false,
	fps = 240,
	pingHop = false,
	hopPing = 400,
	webhook = "",
	hookPing = "",
	hookPingOn = false,
	hookHatch = false,
	hookHatchMin = nil,
	hookMutated = false,
	hookGiantPet = false,
	hookGiantFruit = false,
	hookZone = false,
	hookStuck = false,
	hookReport = false,
	hookEvery = 30
}

local function v31(p1)
	return t3[p1] == true
end

local t4 = {}
local t5 = {}

local function v34(p2, p3)
	local connection = p2:Connect(function(...)
		pcall(p3, ...)
	end)

	table.insert(t4, connection)

	return connection
end

local t6 = {}

local function v37(p4, p5, p6)
	if t5[p4] then
		return
	end

	local t7 = {}

	t5[p4] = t7
	t6[p4] = {
		beat = os.clock(),
		delay = p5 or 0,
		fn = p6,
		born = os.clock()
	}
	task.spawn(function()
		if t2.alive then
			local v39 = t5[p4]
			local v40 = t7

			while v39 == v40 do
				if t6[p4] then
					t6[p4].beat = os.clock()
				end

				local ok, result = pcall(p6)

				if not ok then
					t2.loopErr = t2.loopErr or {}
					t2.loopErr[p4] = {
						tostring(result),
						os.clock()
					}
				end

				if t5[p4] == t7 then
					task.wait(p5 and p5 > 0 and p5 or nil)

					if t2.alive then
						v39 = t5[p4]
						v40 = t7

						continue
					end
				end

				break
			end
		end
	end)
end
local function v43(p7)
	t5[p7] = nil
end
local function v44(p8, p9, p10)
	if t3.quietMode and (p10 == nil or p10 == "Info" or p10 == "Success") then
		return
	end

	pcall(function()
		v28:Notify(p8, p9, p10 or "Info", 4)
	end)
end
local function v45(p11, p12)
	local v46 = t2.tried[p11]

	if v46 and os.clock() < v46 then
		return true
	end

	if p12 then
		t2.tried[p11] = os.clock() + p12
	end

	return false
end
local function v47(p13)
	return LocalPlayer:GetAttribute(p13)
end
local function v48(p14, p15)
	local v49 = tonumber(p14)

	if v49 ~= nil then
		if v49 == v49 then
			return v49
		end
	end

	return p15 or 0
end
local function v50(p16)
	local v51 = math.max(math.floor(p16), 0)
	local v52 = v51 // 3600
	local v53 = v51 % 3600 // 60
	local v54 = v51 % 60

	if v52 > 0 then
		return string.format("%dh %02dm", v52, v53)
	end

	return string.format("%dm %02ds", v53, v54)
end
local function v55(p17)
	local v56 = tonumber(p17) or 0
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

	while math.abs(v56) >= 1000 and n1 < #t8 do
		v56 /= 1000
		n1 += 1
	end

	if n1 == 1 then
		return tostring(math.floor(v56 + 0.5))
	end

	return string.format("%.2f", v56):gsub("%.?0+$", "") .. t8[n1]
end
local function v59()
	return LocalPlayer.Character
end
local function v60()
	local Character = LocalPlayer.Character

	return Character and Character:FindFirstChild("HumanoidRootPart")
end

local v62

do
	v62 = function()
		local v63 = v59()

		return v63 and v63:FindFirstChildOfClass("Humanoid")
	end
end

local function v64()
	local v65 = v62()

	return v65 ~= nil and v65.Health > 0 and v60() ~= nil
end
local function v66(p18)
	return Vector3.new(p18.X, 0, p18.Z)
end
local function v67()
	local ok, result = pcall(function()
		return workspace:GetServerTimeNow()
	end)
	local now = ok and result or os.time()

	return now
end
local function v71(p19)
	if type(p19) == "string" then
		if p19 ~= "" then
			local ok, result = pcall(HttpService.JSONDecode, HttpService, p19)

			return ok and type(result) == "table" and result or nil
		end
	end

	return nil
end

local v74

do
	local function v75(p20)
		local t9 = {}

		if type(p20) == "table" then
			for k, v in pairs(p20) do
				if type(k) == "number" and type(v) == "string" then
					table.insert(t9, v)
				elseif type(k) == "string" and v then
					table.insert(t9, k)
				end
			end
		elseif type(p20) == "string" then
			for match in p20:gmatch("[^,]+") do
				table.insert(t9, match)
			end
		end

		return t9
	end

	v74 = function(p21)
		local t10 = {}

		for _, v in ipairs(v75(p21)) do
			t10[v] = true
		end

		return t10
	end
end

local VirtualInputManager

pcall(function()
	VirtualInputManager = game:GetService("VirtualInputManager")
end)

local t11

do
	t11 = {
		mods = {},
		failed = {},
		timed = function(p22, p23, ...)
			local v85 = table.pack(...)
			local u86

			task.spawn(function()
				u86 = table.pack(pcall(p23, table.unpack(v85, 1, v85.n)))
			end)

			local now = os.clock()

			while not u86 and os.clock() - now < p22 do
				task.wait(0.05)
			end

			if not u86 then
				return false, "timed out"
			end

			return table.unpack(u86, 1, u86.n)
		end,
		stage = function(p24)
			if t11.stageName ~= p24 then
				local now = os.clock()

				t11.stageName = p24
				t11.stageAt = now
			end
		end
	}
end

local t12 = {}
local t13 = {
	note = nil
}
local t14 = {}

do
	t11.folder = function()
		return ReplicatedStorage:FindFirstChild("EggGame")
	end
end

do
	t11.mod = function(p25, p26)
		local v92 = p26 and "s:"
		local v93 = (v92 or "e:") .. p25

		if t11.mods[v93] then
			return t11.mods[v93]
		end

		if t11.failed[v93] and os.clock() - t11.failed[v93] < 5 then
			return nil
		end

		local Shared = p26 and ReplicatedStorage:FindFirstChild("Shared") or t11.folder()
		local v95 = Shared and Shared:FindFirstChild(p25)

		if v95 and v95:IsA("ModuleScript") then
			if t11.loading and t11.loading[v93] then
				return nil
			end

			t11.loading = t11.loading or {}
			t11.loading[v93] = true

			local v96, v97 = t11.timed(4, require, v95)

			if v97 == "timed out" and v96 == false then
				task.spawn(function()
					local now = os.clock()

					while os.clock() - now < 60 and not t11.mods[v93] do
						task.wait(1)

						local ok, result = pcall(require, v95)

						if ok and result ~= nil then
							t11.mods[v93] = result
						end
					end

					t11.loading[v93] = nil
				end)
				t11.failed[v93] = os.clock()

				return nil
			end

			t11.loading[v93] = nil

			if v96 and v97 ~= nil then
				t11.mods[v93] = v97

				return v97
			end
		end

		t11.failed[v93] = os.clock()

		return nil
	end
end

t11.cfg = function()
	return t11.mod("Config")
end

do
	t11.scfg = function()
		return t11.mod("Config", true)
	end
end

do
	local s1 = "remote"

	local function v102(p27)
		local v103 = t11.folder()
		local Remotes = v103 and v103:FindFirstChild("Remotes")

		return Remotes and Remotes:FindFirstChild(p27)
	end

	t11[s1] = v102
end

do
	t11.fire = function(p28, ...)
		if p28 == "Travel" and t11.onTravel then
			pcall(t11.onTravel)
		end

		local v105 = t11.remote(p28)

		if not v105 or not v105:IsA("RemoteEvent") then
			return false
		end

		local v106 = table.pack(...)

		return (pcall(function()
			v105:FireServer(table.unpack(v106, 1, v106.n))
		end))
	end
end

t11.invoke = function(p29, ...)
	local v107 = t11.remote(p29)

	if not v107 or not v107:IsA("RemoteFunction") then
		return false, "missing"
	end

	local v108 = table.pack(...)
	local u109
	local u110 = false

	task.spawn(function()
		u109 = table.pack(pcall(function()
			return v107:InvokeServer(table.unpack(v108, 1, v108.n))
		end))
		u110 = true
	end)

	local now = os.clock()

	while not u110 and os.clock() - now < 10 do
		task.wait(0.05)
	end

	if not u110 then
		return false, "timeout"
	end

	if u109[1] then
		return true, table.unpack(u109, 2, u109.n)
	end

	return false, u109[2]
end
t11.lobby = function()
	return workspace:FindFirstChild("Lobby")
end

do
	t11.tutorial = function()
		return v47("TutorialStep") ~= nil
	end
end

do
	t11.treesMod = function()
		return t11.mod("Trees")
	end
end

do
	t11.treesInst = function()
		local v112 = t11.folder()

		return v112 and v112:FindFirstChild("Trees")
	end
end

t11.curtainClosed = function()
	local v113 = t11.treesInst()

	return v113 ~= nil and v113:GetAttribute("CurtainClosed") == true
end

do
	t11.curtainIn = function()
		if t11.curtainClosed() then
			return 0
		end

		local v114 = t11.treesInst()
		local attribute = v114 and v114:GetAttribute("CurtainNextClose")

		if type(attribute) == "number" then
			local v116 = attribute - v67()

			if v116 < -2 then
				return math.huge
			end

			return v116
		end

		return math.huge
	end
end

do
	t11.curtainOpensIn = function()
		local v117 = t11.treesInst()

		if not v117 then
			return 0
		end

		local attribute = v117:GetAttribute("CurtainOpenAt")

		if t11.curtainClosed() and type(attribute) == "number" then
			return math.max(attribute - v67(), 0)
		end

		return 0
	end
end

local t15

do
	t15 = {
		cash = function()
			local Wallet = LocalPlayer:FindFirstChild("Wallet")
			local Cash = Wallet and Wallet:FindFirstChild("Cash")

			return Cash and v48(Cash.Value, 0) or 0
		end,
		force = function()
			return v48(v47("Force"), 0)
		end,
		points = function()
			return v48(v47("TimePoints"), 0)
		end,
		chocolate = function()
			return v48(v47("Chocolate"), 0)
		end,
		income = function()
			return v48(v47("IncomePerSecond"), 0)
		end,
		carrying = function()
			return v47("CarriedFruit") ~= nil or v47("CarriedGift") ~= nil
		end,
		plot = function()
			local PlotId = v47("PlotId")
			local Plots = workspace:FindFirstChild("Plots")

			if not Plots then
				return nil
			end

			if PlotId ~= nil then
				local v124 = Plots:FindFirstChild("Plot" .. tostring(PlotId))

				if v124 then
					return v124
				end
			end

			for _, child in ipairs(Plots:GetChildren()) do
				local Incubators = child:FindFirstChild("Incubators")

				if Incubators then
					for _, child2 in ipairs(Incubators:GetChildren()) do
						if child2:GetAttribute("OwnerUserId") == LocalPlayer.UserId then
							return child
						end
					end
				end
			end

			return nil
		end,
		frame = function()
			local v130 = t15.plot()
			local BaseLayout = t11.mod("BaseLayout", true)

			if not v130 or not BaseLayout then
				return nil
			end

			local ok, result = pcall(BaseLayout.frameFromAttributes, v130)

			return ok and result or nil
		end,
		base = function()
			local v134 = t15.plot()

			if not v134 then
				return t15.baseCache
			end

			local Spawn = v134:FindFirstChild("Spawn")

			if Spawn then
				if Spawn:IsA("BasePart") then
					t15.baseCache = Spawn.Position

					return Spawn.Position
				end
			end

			local Plate = v134:FindFirstChild("Plate")

			if Plate and Plate:IsA("BasePart") then
				t15.baseCache = Plate.Position

				return Plate.Position
			end

			local attribute = v134:GetAttribute("Frame")

			if typeof(attribute) == "CFrame" then
				return attribute.Position
			end

			return t15.baseCache
		end,
		inPlate = function(p30)
			local v138 = t15.plot()
			local Plate = v138 and v138:FindFirstChild("Plate")

			if Plate then
				if Plate:IsA("BasePart") then
					if p30 then
						local v140 = Plate.CFrame:PointToObjectSpace(p30)

						return math.abs(v140.X) <= Plate.Size.X / 2 and math.abs(v140.Z) <= Plate.Size.Z / 2
					end
				end
			end

			return false
		end
	}
end

do
	t15.inBase = function()
		local v141 = t15.plot()
		local v142 = v60()
		local Plate = v141 and v141:FindFirstChild("Plate")

		if Plate then
			if Plate:IsA("BasePart") and v142 then
				local v144 = Plate.CFrame:PointToObjectSpace(v142.Position)

				return math.abs(v144.X) <= Plate.Size.X / 2 and math.abs(v144.Z) <= Plate.Size.Z / 2
			end
		end

		return false
	end
end

local t16

do
	t16 = {
		tools = function()
			local t17 = {}

			for _, v in ipairs({
				LocalPlayer:FindFirstChildOfClass("Backpack"),
				v59()
			}) do
				if v then
					for _, child in ipairs(v:GetChildren()) do
						if child:IsA("Tool") then
							table.insert(t17, child)
						end
					end
				end
			end

			return t17
		end,
		cap = function(p31)
			local v151 = t11.cfg()

			if v151 and type(v151.inventoryMax) == "function" then
				local ok, result = pcall(v151.inventoryMax, LocalPlayer, p31)

				if ok and type(result) == "number" and result > 0 then
					return result
				end
			end

			local v154 = v48
			local InventoryMax = v151 and v151.InventoryMax
			local v156 = v154(InventoryMax and v151.InventoryMax[p31], 100)

			if LocalPlayer:GetAttribute("Pass_" .. tostring(v151 and v151.InventoryPassKey or "DoubleInventory")) == true then
				v156 *= v48(v151 and v151.InventoryPassMultiplier, 2)
			end

			return v156
		end,
		held = function()
			local v157 = v59()

			return v157 and v157:FindFirstChildOfClass("Tool")
		end,
		axe = function()
			for _, v in ipairs(t16.tools()) do
				if CollectionService:HasTag(v, "EggGameAxe") then
					return v
				end
			end

			for _, v in ipairs(t16.tools()) do
				if v.Name:lower():find("axe") and v:GetAttribute("Fruit") == nil and v:GetAttribute("EggTier") == nil and v:GetAttribute("PetId") == nil then
					return v
				end
			end

			return nil
		end,
		fruitValue = function(p32)
			local v162 = t11.cfg()
			local attribute = p32:GetAttribute("XP")

			if type(attribute) == "number" and attribute == attribute then
				return attribute
			end

			local attribute2 = p32:GetAttribute("Fruit")
			local fruit = v162 and v162.fruit and v162.fruit(attribute2)
			local XP = fruit and fruit.XP or 1
			local n2 = 1

			pcall(function()
				local fruitXPMultiplier = v162.fruitXPMultiplier

				n2 = fruitXPMultiplier(p32:GetAttribute("Mutation") or "Normal") * v162.giantScale(v48(p32:GetAttribute("Giant"), 0))
			end)

			return XP * n2
		end
	}
end

do
	t16.fruits = function()
		local t18 = {}

		for _, v in ipairs(t16.tools()) do
			if type(v:GetAttribute("Fruit")) == "string" and v:GetAttribute("GiantEggId") == nil then
				table.insert(t18, v)
			end
		end

		table.sort(t18, function(p33, p34)
			return t16.fruitValue(p33) > t16.fruitValue(p34)
		end)

		return t18
	end
end

t16.eggs = function()
	local t19 = {}

	for _, v in ipairs(t16.tools()) do
		if type(v:GetAttribute("EggTier")) == "string" then
			table.insert(t19, v)
		end
	end

	table.sort(t19, function(p35, p36)
		return t12.index(p35:GetAttribute("EggTier")) > t12.index(p36:GetAttribute("EggTier"))
	end)

	return t19
end
t16.pets = function()
	local t20 = {}

	for _, v in ipairs(t16.tools()) do
		if type(v:GetAttribute("PetId")) == "string" then
			table.insert(t20, v)
		end
	end

	return t20
end

do
	t16.equip = function(p37)
		local v178 = v62()

		if not v178 or not p37 or not p37.Parent then
			return false
		end

		if p37.Parent == v59() then
			return true
		end

		pcall(function()
			v178:EquipTool(p37)
		end)

		local now = os.clock()

		while os.clock() - now < 1 do
			if p37.Parent == v59() then
				return true
			end

			task.wait(0.05)
		end

		return p37.Parent == v59()
	end
end

t16.unequip = function()
	local v180 = v62()

	if v180 and t16.held() then
		pcall(function()
			v180:UnequipTools()
		end)
		task.wait(0.1)
	end
end

local t21

t21 = {
	fire = function(p38)
		if p38 and p38.Parent then
			if p38:IsA("ProximityPrompt") then
				local v182 = t21.at(p38)
				local v183 = v60()

				if v182 and v183 then
					local v184 = v183.Position - v182
					local Magnitude = Vector3.new(v184.X, 0, v184.Z).Magnitude

					if v48(p38.MaxActivationDistance, 10) + 1 < Magnitude or math.abs(v184.Y) > 14 then
						return false
					end
				end

				local v186 = v48(p38.HoldDuration, 0)

				t21.busy = true

				local ok = pcall(function()
					p38:InputHoldBegin()
					task.wait(v186 + 0.15)
					p38:InputHoldEnd()
				end)

				t21.busy = false

				if not ok then
					if type(fireproximityprompt) == "function" then
						ok = pcall(fireproximityprompt, p38)
					end
				end

				return ok
			end
		end

		return false
	end,
	busy = false
}
t21.shown = setmetatable({}, {
	__mode = "k"
})
pcall(function()
	local ProximityPromptService = game:GetService("ProximityPromptService")

	v34(ProximityPromptService.PromptShown, function(p39)
		t21.shown[p39] = true
	end)
	v34(ProximityPromptService.PromptHidden, function(p40)
		t21.shown[p40] = nil
	end)
end)
t21.waitUntil = function(p41, p42)
	local now = os.clock()

	while os.clock() - now < p42 do
		local ok, result = pcall(p41)

		if ok and result then
			return true
		end

		RunService.Heartbeat:Wait()
	end

	local ok, result = pcall(p41)

	return ok and result == true
end

do
	t21.at = function(p43)
		local Parent = p43 and p43.Parent

		if Parent then
			if Parent:IsA("Attachment") then
				return Parent.WorldPosition
			end
		end

		if Parent and Parent:IsA("BasePart") then
			return Parent.Position
		end

		if Parent and Parent:IsA("Model") then
			return Parent:GetPivot().Position
		end

		return nil
	end
end

local t22 = {
	token = 0,
	note = nil
}

do
	t22.stop = function()
		t22.token += 1
	end
end

t22.pfs = game:GetService("PathfindingService")
t22.inForest = function(p44)
	local v196 = p44 ~= nil and p44.X > 92

	return v196 and math.abs(p44.Z) < 66
end

do
	t22.shortcut = function(p45)
		if t15.carrying() then
			return
		end

		local v197 = v60()

		if not v197 or v66(p45 - v197.Position).Magnitude < 160 then
			return
		end

		local v198 = t11.lobby()
		local ForestCurtain = v198 and v198:FindFirstChild("ForestCurtain")
		local v200 = ForestCurtain and v66(ForestCurtain:GetPivot().Position - v197.Position).Magnitude < 150

		if t22.inForest(p45) and not t22.inForest(v197.Position) and not v200 then
			if not v45("travelTrees", 4) then
				t11.fire("Travel", "Trees")
				task.wait(1.5)
			end
		elseif t15.inPlate(p45) and not t15.inBase() then
			if not v45("travelBase", 4) then
				t11.fire("Travel", "Base")
				task.wait(1.5)
			end
		end
	end
end

t22.direct = function(p46, p47, p48, p49)
	local v201 = v62()
	local v202 = v60()

	if not v201 or not v202 then
		return false
	end

	local Position = v202.Position
	local now = os.clock()
	local now2 = os.clock()

	v201:MoveTo(p46)

	while true do
		if t22.token ~= p48 then
			return t22.nearFlat(p46, p47)
		end

		if not (os.clock() < p49) or not v64() then
			return t22.nearFlat(p46, p47)
		end

		task.wait(0.15)
		t13.beat = os.clock()

		if t22.nearFlat(p46, p47) then
			break
		end

		local v206 = v62()
		local v207 = v60()

		if os.clock() - now2 > 2 then
			now2 = os.clock()
			v206:MoveTo(p46)
		end

		if os.clock() - now > 1.5 then
			if (v207.Position - Position).Magnitude < 2 then
				v206.Jump = true

				local v208 = v66(p46 - v207.Position)

				if v208.Magnitude > 0.1 then
					v206:MoveTo(v207.Position + v208.Unit:Cross(Vector3.yAxis) * (math.random() > 0.5 and 10 or -10))
					task.wait(0.7)
					v206:MoveTo(p46)
					now2 = os.clock()
				end
			end

			Position = v207.Position
			now = os.clock()
		end
	end

	return true
end

do
	t22.path = function(p50, p51, p52, p53)
		local v209 = v60()

		if not v209 then
			return false
		end

		local v210 = t22.pfs:CreatePath({
			AgentRadius = 2.5,
			AgentHeight = 5.5,
			AgentCanJump = true,
			WaypointSpacing = 6
		})

		if not t11.timed(2.5, function()
			v210:ComputeAsync(v209.Position, p50)
		end) or v210.Status ~= Enum.PathStatus.Success then
			return false
		end

		local v211

		for i, v in ipairs(v210:GetWaypoints()) do
			if i > 1 then
				if t22.token ~= p52 then
					return false
				end

				if p53 < os.clock() or not v64() then
					return false
				end

				local v214 = v62()

				if v.Action == Enum.PathWaypointAction.Jump then
					v214.Jump = true
				end

				v214:MoveTo(v.Position)

				local v215 = v60()

				if not v214 or not v215 then
					return false
				end

				local now = os.clock()
				local Position = v215.Position
				local exitTo

				while true do
					task.wait(0.1)
					t13.beat = os.clock()

					if t22.token ~= p52 or not v64() then
						exitTo = 1

						break
					end

					if t22.nearFlat(p50, p51) then
						exitTo = 2

						break
					end

					local v219 = v60()

					v211 = v62()

					if v219 and v211 then
						local Position2 = v219.Position

						if v66(Position2 - v.Position).Magnitude < 3.5 then
							exitTo = 3

							break
						end

						if os.clock() - now > 3 then
							if (Position2 - Position).Magnitude < 1.5 then
								exitTo = 4

								break
							end

							now = os.clock()
							Position = Position2
							v211:MoveTo(v.Position)

							continue
						end

						continue
					end

					break
				end

				if exitTo == 1 then
					return false
				end

				if exitTo == 2 then
					return true
				end

				if exitTo == 3 then
					continue
				end

				if exitTo == 4 then
					v211.Jump = true

					return false
				end

				return false
			end
		end

		return t22.nearFlat(p50, p51 + 2)
	end
end

do
	t22.leg = function(p54, p55, p56, p57)
		if t22.nearFlat(p54, p55) then
			return true
		end

		if t22.token ~= p56 or p57 < os.clock() then
			return false
		end

		t22.ghost(true)

		local ok, result = pcall(t22.direct, p54, p55, p56, p57)

		t22.ghost(false)

		return ok and result
	end
end

t22.snaps = 0
t22.safeCap = nil
t22.lastSnap = 0
t22.trips = 0
t22.MODES = {
	"Safe Glide (Walk Speed, No Ban Risk)",
	"Real Walking (Slowest)",
	"Fast Teleport (Can Get You Banned)"
}
t22.safeMul = 1
t22.forcedSafe = false
t22.forcedWalk = false

do
	local function walkSpeed()
		local v224 = v62()

		return math.clamp(v48(v224 and v224.WalkSpeed, 16), 10, 40)
	end

	t22.walkSpeed = walkSpeed
end

t22.fast = function()
	return t3.moveMode == t22.MODES[3] and not t22.forcedSafe
end

do
	t22.walking = function()
		return v31("walkMove") or t22.forcedWalk
	end
end

do
	t22.boost = function()
		local v225 = math.clamp(v48(t3.glideBoost, 2), 1, 6)

		if not v31("autoSpeed") then
			return v225
		end

		t22.tuned = t22.tuned or v225
		t22.tuneAt = t22.tuneAt or os.clock()

		if os.clock() - t22.tuneAt > 45 and os.clock() - v48(t22.lastSnap, 0) > 45 then
			t22.tuneAt = os.clock()

			if not t22.learnedCap or t22.walkSpeed() * (t22.tuned + 0.25) <= t22.learnedCap then
				t22.tuned = math.min(t22.tuned + 0.25, 6)
			end
		end

		return math.max(t22.tuned, 1)
	end
end

t22.speed = function()
	if not t22.fast() then
		local v226 = t22.walkSpeed() * t22.boost()

		if t22.learnedCap then
			v226 = math.min(v226, t22.learnedCap)
		end

		return math.max(v226, t22.walkSpeed())
	end

	local v227 = math.clamp(v48(t3.tpSpeed, 60), 20, 600)

	if t22.safeCap then
		v227 = math.min(v227, t22.safeCap)
	end

	return v227
end
t22.ground = function(p58)
	local raycastParams = RaycastParams.new()

	raycastParams.FilterType = Enum.RaycastFilterType.Exclude

	local filterDescendantsInstances = {}

	for _, player in ipairs(Players:GetPlayers()) do
		if player.Character then
			table.insert(filterDescendantsInstances, player.Character)
		end
	end

	local v232 = p58 + Vector3.new(0, 4, 0)

	for i = 1, 8 do
		raycastParams.FilterDescendantsInstances = filterDescendantsInstances

		local hit = workspace:Raycast(v232, Vector3.new(0, -90, 0), raycastParams)

		if not hit then
			break
		end

		if hit.Instance.CanCollide then
			return hit.Position
		end

		table.insert(filterDescendantsInstances, hit.Instance)
	end

	return p58
end
t22.ghost = function(p59)
	if t22.ghostConn then
		t22.ghostConn:Disconnect()
		t22.ghostConn = nil
	end

	if p59 then
		t22.ghostConn = RunService.Stepped:Connect(function()
			local Character = LocalPlayer.Character

			if Character then
				for _, descendant in ipairs(Character:GetDescendants()) do
					if descendant:IsA("BasePart") and descendant.CanCollide then
						descendant:SetAttribute("NeoxCol", true)
						descendant.CanCollide = false
					end
				end
			end
		end)

		return
	end

	local Character = LocalPlayer.Character

	if Character then
		for _, descendant in ipairs(Character:GetDescendants()) do
			if descendant:IsA("BasePart") and descendant:GetAttribute("NeoxCol") then
				descendant:SetAttribute("NeoxCol", nil)
				descendant.CanCollide = true
			end
		end
	end
end
t22.route = function()
	return nil
end
t22.traps = function()
	local t23 = {}
	local Traps = workspace:FindFirstChild("Traps")

	if Traps then
		for _, child in ipairs(Traps:GetChildren()) do
			local ok, result = pcall(function()
				return child:GetPivot().Position
			end)

			if ok then
				table.insert(t23, result)
			end
		end
	end

	return t23
end

do
	t22.trapNear = function(p60, p61)
		if not p60 then
			return false
		end

		for _, v in ipairs(t22.traps()) do
			if v66(v - p60).Magnitude < p61 then
				return true
			end
		end

		return false
	end
end

t22.avoidTraps = function(p62, p63)
	if not v31("avoidTraps") then
		if not v31("fullFarm") then
			return p63
		end
	end

	local v249 = t22.traps()

	if #v249 == 0 then
		return p63
	end

	local t24 = {}
	local v251 = p62

	for _, v in ipairs(p63) do
		for i = 1, 3 do
			local t25
			local v256 = v66(v251)
			local v257 = v66(v)
			local v258 = v257 - v256
			local v259 = v258:Dot(v258)

			for _, v2 in ipairs(v249) do
				local v262 = v66(v2)
				local v263 = v256 + v258 * (v259 > 0 and math.clamp((v262 - v256):Dot(v258) / v259, 0, 1) or 0)

				if (v262 - v263).Magnitude < 5 and (v262 - v257).Magnitude > 3 and (v262 - v256).Magnitude > 3 then
					t25 = {
						t = v262,
						c = v263
					}

					break
				end
			end

			if not t25 then
				break
			end

			local vector3 = v258.Magnitude > 0.1 and v258.Unit:Cross(Vector3.yAxis) or Vector3.xAxis
			local v265 = t25.c - t25.t

			if v265.Magnitude > 0.1 then
				if v265.Unit:Dot(vector3) < 0 then
					vector3 = -vector3
				end
			end

			local v266 = t22.ground(Vector3.new(t25.t.X, v.Y, t25.t.Z) + vector3 * 7)

			table.insert(t24, v266)
			v251 = v266
			t22.dodged = (t22.dodged or 0) + 1
		end

		table.insert(t24, v)
		v251 = v
	end

	return t24
end
t22.ignoreUntil = 0
t11.onTravel = function()
	t22.ignore(3)
	t22.travelAt = os.clock()
end

do
	local function ignore(p64)
		local ignoreUntil = t22.ignoreUntil

		t22.ignoreUntil = math.max(ignoreUntil, os.clock() + (p64 or 1.5))
	end

	t22.ignore = ignore
end

t22.recover = function()
	local v269 = os.clock() - t22.lastSnap

	if v269 > 180 then
		if t22.forcedWalk then
			t22.forcedWalk = false
			t22.safeSnaps = 0
		elseif (t22.safeSnaps or 0) > 0 then
			t22.forcedWalk = false
			t22.safeSnaps = 0
		end
	end

	if v269 > 600 and (t22.learnedCap or t22.forcedSafe) then
		t22.learnedCap = nil
		t22.forcedSafe = false
		t22.safeCap = nil
	end
end
t22.onSnap = function(p65)
	if os.clock() < t22.ignoreUntil or v47("Training") == true then
		return
	end

	t22.snaps += 1
	t22.lastSnap = os.clock()

	if t22.fast() then
		t22.forcedSafe = true
		t22.safeCap = math.max(20, math.floor(p65 * 0.6))
		v44("Anti-Cheat Protection", "The game pulled you back. Switched to Safe Glide so you don't get banned.", "Warning")

		return
	end

	local v270 = t22.walkSpeed()

	if p65 <= v270 + 0.5 then
		t22.safeSnaps = (t22.safeSnaps or 0) + 1

		if t22.safeSnaps >= 3 and not t22.forcedWalk then
			t22.forcedWalk = true
			v44("Anti-Cheat Protection", "The game keeps pulling you back, switched to Real Walking to stay safe.", "Warning")
		end

		return
	end

	t22.learnedCap = math.max(math.floor(p65 * 0.8), v270)

	if t22.tuned then
		t22.tuned = math.max(t22.learnedCap / math.max(v270, 1), 1)
		t22.tuneAt = os.clock()
	end

	v44("Anti-Cheat Protection", "The game pulled you back at " .. math.floor(p65) .. " studs/s. Max speed is now " .. t22.learnedCap .. " studs/s so it won't happen again.", "Warning")
end
t22.glide = function(p66, p67, p68)
	local Character = LocalPlayer.Character
	local v272 = v60()
	local v273 = v62()

	if not Character or not v272 or not v273 then
		return false
	end

	local v274 = v273.HipHeight + v272.Size.Y / 2 + 0.2
	local v275 = t22.route(v272.Position, p66)

	t11.stage("move: gliding")

	if t22.token ~= p68 then
		return false
	end

	if v275 then
		table.remove(v275, 1)
	else
		v275 = { t22.ground(p66) }
	end

	local u276 = v60()

	if not u276 then
		return false
	end

	local v277 = t22.avoidTraps(u276.Position, v275)
	local v278 = t22.speed()
	local Position = u276.Position
	local n3 = 0
	local v281 = Position

	for _, v in ipairs(v277) do
		n3 += (v - v281).Magnitude
		v281 = v
	end

	local v284 = os.clock() + math.clamp(n3 / v278 * 1.5 + 4, 4, 400)
	local u285 = false
	local n4 = 0

	t22.trips += 1
	t22.gliding = true
	t22.ghost(true)

	local now = os.clock()
	local v288 = math.max((p67 or 4) - 0.75, 1)
	local ok = pcall(function()
		for i, v in ipairs(v277) do
			local v292 = v + Vector3.new(0, v274, 0)
			local v293 = i == #v277

			while t22.token == p68 and v64() and os.clock() < v284 do
				local result = RunService.Heartbeat:Wait()

				t13.beat = os.clock()
				u276 = v60()

				if not u276 then
					return
				end

				if (u276.Position - Position).Magnitude > 8 and os.clock() < t22.ignoreUntil then
					Position = u276.Position
				elseif (u276.Position - Position).Magnitude > 8 then
					n4 += 1
					Position = u276.Position

					if n4 >= 2 then
						u285 = true

						return
					end
				end

				local v295 = v292 - Position
				local Magnitude = v295.Magnitude

				if Magnitude <= 0.5 or v293 and v66(p66 - Position).Magnitude <= v288 and math.abs(v295.Y) < 4 then
					break
				end

				Position += v295.Unit * math.min(Magnitude, v278 * math.clamp(0.4 + (os.clock() - now) / 0.25 * 0.6, 0.4, 1) * math.min(result, 0.1))

				local vector3 = Vector3.new(v295.X, 0, v295.Z)

				u276.CFrame = vector3.Magnitude > 0.1 and CFrame.lookAt(Position, Position + vector3) or CFrame.new(Position) * u276.CFrame.Rotation
				u276.AssemblyLinearVelocity = Vector3.zero
				u276.AssemblyAngularVelocity = Vector3.zero
			end
		end
	end)

	t22.gliding = false
	t22.ghost(false)
	u276 = v60()

	if u276 then
		u276.AssemblyLinearVelocity = Vector3.zero
	end

	if u285 and os.clock() < t22.ignoreUntil + 1 then
		return false, false
	end

	if u285 then
		t22.onSnap(v278)

		return false, true
	end

	local v298 = ok and t22.token == p68

	if v298 then
		v298 = t22.nearFlat(p66, (p67 or 4) + 2)
	end

	return v298, false
end
t22.unstick = function()
	local v299 = v60()
	local v300 = v62()

	if not v299 or not v300 then
		return
	end

	if v47("Training") == true then
		t22.ignore(4)
		pcall(function()
			v300:UnequipTools()
		end)
		v300.Jump = true

		local now = os.clock()

		while os.clock() - now < 2.5 and v47("Training") == true do
			task.wait(0.1)
		end

		if v299.Anchored then
			t22.ignore(4)

			local now2 = os.clock()

			while os.clock() - now2 < 3 and v299.Parent and v299.Anchored do
				task.wait(0.1)
			end
		end

		if v300.PlatformStand and not v299:FindFirstChild("Knockdown") then
			v300.PlatformStand = false

			return
		end
	else
		if v299.Anchored then
			t22.ignore(4)

			local now = os.clock()

			while os.clock() - now < 3 and v299.Parent and v299.Anchored do
				task.wait(0.1)
			end
		end

		if v300.PlatformStand then
			if not v299:FindFirstChild("Knockdown") then
				v300.PlatformStand = false
			end
		end
	end
end
t22.softReset = function()
	t22.forcedWalk = false
	t22.forcedSafe = false
	t22.learnedCap = nil
	t22.safeCap = nil
	t22.safeSnaps = 0
	t22.stop()
end
t22.to = function(p69, p70)
	if p69 then
		if not t22.nearFlat(p69, p70 or 4) then
			t11.stage("move: getting free")
			t22.unstick()
		end
	end

	if t22.walking() then
		t11.stage("move: walking")

		return t22.walkTo(p69, p70)
	end

	local v304 = p70 or 4
	local v305 = v60()
	local v306 = v62()

	if not v305 or not v306 or not p69 then
		return false
	end

	t22.token += 1

	local token = t22.token

	if t22.nearFlat(p69, v304) then
		return true
	end

	if v306.Sit then
		v306.Sit = false
	end

	t11.stage("move: travel shortcut")
	t22.shortcut(p69)

	if t22.token ~= token then
		return false
	end

	local v308 = v60()

	if v308 and not t22.fast() and not t15.carrying() and t22.inForest(v308.Position) then
		if not t22.inForest(p69) and t15.inPlate(p69) and v66(p69 - v308.Position).Magnitude > 120 then
			t22.glide(Vector3.new(86, v308.Position.Y, math.clamp(v308.Position.Z, -50, 50)), 4, token)

			if t22.token ~= token then
				return false
			end

			if not v45("travelBaseExit", 3) then
				t11.fire("Travel", "Base")
				task.wait(1.5)
			end

			if t22.nearFlat(p69, v304) then
				return true
			end
		end
	end

	t11.stage("move: loading area")
	t22.stream(p69, 1)

	for i = 1, 2 do
		t11.stage("move: gliding")

		local v310, v311 = t22.glide(p69, v304, token)

		if v310 then
			return true
		end

		if t22.token ~= token then
			return false
		end

		if v311 then
			task.wait(0.4)

			return t22.walkTo(p69, v304)
		end

		if t22.nearFlat(p69, v304 + 3) then
			return true
		end
	end

	return t22.walkTo(p69, v304)
end
t22.text = function()
	local v312 = t22.walking() and "Real Walking" or t22.fast() and "Fast Teleport (Risky)"

	if not v312 then
		v312 = "Safe Glide" .. (t22.learnedCap and " (max " .. t22.learnedCap .. " studs/s learned)" or "")
	end

	local v313 = ((("Mode: " .. v312 .. (t22.forcedSafe and " (switched to stay safe)" or "") .. (t22.forcedWalk and not v31("walkMove") and " (switched to stay safe)" or "")) .. "\nSpeed: " .. math.floor(t22.walking() and t22.walkSpeed() or t22.speed()) .. " studs/s (" .. math.floor(t22.boost() * 100 + 0.5) / 100 .. "x)   Your Walk Speed: " .. math.floor(t22.walkSpeed())) .. "\nTrips: " .. t22.trips .. "  |  Times The Game Pulled You Back: " .. t22.snaps) .. "\nPath: Straight Line (Goes Through Trees And Walls)"

	return v313 .. "\nBear Traps Nearby: " .. #t22.traps() .. "  |  Traps Avoided: " .. (t22.dodged or 0)
end

do
	t22.walkTo = function(p71, p72)
		local v314 = p72 or 4
		local v315 = v60()
		local v316 = v62()

		if not v315 or not v316 or not p71 then
			return false
		end

		t22.token += 1

		local token = t22.token

		if t22.nearFlat(p71, v314) then
			return true
		end

		if v316.Sit then
			v316.Sit = false
		end

		t22.shortcut(p71)

		if t22.token ~= token then
			return false
		end

		local v318 = v60()

		if not v318 then
			return false
		end

		local Magnitude = (v318.Position - p71).Magnitude

		t22.leg(p71, v314, token, os.clock() + math.clamp(Magnitude / 8 + 20, 20, 360))

		return t22.token == token and t22.nearFlat(p71, v314 + 2)
	end
end

t22.stream = function(p73, p74)
	if not p73 then
		return
	end

	local v320 = math.floor(p73.X / 64) .. ":" .. math.floor(p73.Z / 64)

	t22.streaming = t22.streaming or {}

	if t22.streaming[v320] and os.clock() - t22.streaming[v320] < 20 then
		return
	end

	t22.streaming[v320] = os.clock()

	local u321 = false

	task.spawn(function()
		pcall(function()
			LocalPlayer:RequestStreamAroundAsync(p73, p74 or 3)
		end)
		u321 = true
		t22.streaming[v320] = nil
	end)

	local waitUntil = t21.waitUntil

	local function v323()
		return u321
	end

	waitUntil(v323, math.min(p74 or 1, 1.5))
end
t22.face = function(p75)
	local v324 = v60()

	if v324 then
		if p75 then
			local v325 = v66(p75 - v324.Position)

			if v325.Magnitude > 0.3 then
				v324.CFrame = CFrame.lookAt(v324.Position, v324.Position + v325)
			end
		end
	end
end
t22.near = function(p76, p77)
	local v326 = v60()

	return v326 ~= nil and p76 ~= nil and (v326.Position - p76).Magnitude <= p77
end
t22.nearFlat = function(p78, p79)
	local v327 = v60()

	return v327 ~= nil and p78 ~= nil and v66(v327.Position - p78).Magnitude <= p79 and math.abs(v327.Position.Y - p78.Y) < 14
end
t22.walk = function(p80, p81)
	local v328 = v62()

	if v328 then
		if p80 then
			local now = os.clock()

			v328:MoveTo(p80)

			while os.clock() - now < (p81 or 3) and t22.nearFlat(p80, 2) == false do
				task.wait(0.1)
			end

			return
		end
	end
end

local t26
local t27
local t28
local t29
local t30
local t31
local t32

local function v337(p82)
	return v31(p82) or v31("fullFarm")
end

local t33 = {}

for _, v in ipairs({
	"autoChop",
	"autoPickup",
	"grabGiants",
	"autoTrain",
	"autoPops",
	"autoPotion",
	"autoFeed",
	"autoTake",
	"autoPlant",
	"autoPlace",
	"autoHatch",
	"autoEquipBest",
	"autoIncubators",
	"autoPen",
	"autoTrainUp",
	"autoAxe",
	"autoBestAxe",
	"autoGarden",
	"autoMount",
	"autoRide",
	"autoTrail",
	"autoWearTrail",
	"autoSkin",
	"autoQuests",
	"autoDaily",
	"autoIndex",
	"autoOffline",
	"autoMoon",
	"autoGiant",
	"autoSpins",
	"autoPresent",
	"autoTitan",
	"autoSnowman",
	"holidayChop",
	"holidayCarry",
	"holidayOpen",
	"holidayGoblin",
	"instantFeed",
	"avoidTraps",
	"autoRescue"
}) do
	t33[v] = true
end

local t34

do
	t34 = {
		byLabel = {},
		count = function()
			local v342 = t11.treesMod()

			return v342 and type(v342.Zones) == "table" and #v342.Zones or 0
		end,
		info = function(p83)
			local v343 = t11.treesMod()

			return v343 and v343.Zones and v343.Zones[p83] or nil
		end,
		req = function(p84)
			local v344 = t11.treesMod()

			if not v344 or not v344.recommendedForce then
				return math.huge
			end

			local ok, result = pcall(v344.recommendedForce, p84)

			return ok and v48(result, math.huge) or math.huge
		end,
		folder = function(p85)
			local v347 = t11.lobby()
			local TreeZones = v347 and v347:FindFirstChild("TreeZones")

			return TreeZones and TreeZones:FindFirstChild("Zone" .. p85)
		end
	}
end

do
	t34.best = function()
		local v349 = t15.force()
		local n5 = 1

		for i = 1, t34.count() do
			if t34.folder(i) and t34.req(i) <= v349 then
				n5 = i
			end
		end

		return n5
	end
end

t34.NEAREST = "Nearest Zone I Can Chop"
t34.filterLabels = function()
	local t35 = { t34.NEAREST }

	for _, v in ipairs(t34.labels()) do
		table.insert(t35, v)
	end

	return t35
end
t34.skipped = function(p86)
	return t34.skip ~= nil and t34.skip[p86] ~= nil and os.clock() < t34.skip[p86]
end
t34.candidates = function()
	if next(t34.byLabel) == nil then
		t34.labels()
	end

	local v355 = false

	for k in pairs(t3.zones) do
		if t34.byLabel[k] then
			v355 = true

			break
		end
	end

	local v357 = t15.force()
	local t36 = {}

	for i = 1, t34.count() do
		if t34.folder(i) and not t34.skipped(i) then
			if v355 then
				if t3.zones[t34.label(i)] then
					table.insert(t36, i)
				end
			elseif t34.req(i) <= v357 then
				table.insert(t36, i)
			end
		end
	end

	if v355 and #t36 == 0 then
		for i = 1, t34.count() do
			if t34.folder(i) and t3.zones[t34.label(i)] then
				table.insert(t36, i)
			end
		end
	end

	return t36, v355
end
t34.exitDist = function(p87)
	local v361 = t34.center(p87) or t34.guess(p87)
	local v362 = t11.lobby()
	local ForestCurtain = v362

	ForestCurtain = ForestCurtain and v362:FindFirstChild("ForestCurtain")

	return v66(v361 - (ForestCurtain and ForestCurtain:GetPivot().Position or Vector3.new(91, 0, 0))).Magnitude
end

do
	t34.rate = function(p88)
		local v364 = t34.info(p88)
		local v365 = v48(t2.avgDmg, 0)

		if not v364 or v365 <= 0 then
			return nil
		end

		local v366 = t11.cfg()
		local fruit = v366 and v366.fruit and v366.fruit(v364.Fruit)
		local v368 = fruit and v48(fruit.XP, 1) or 1
		local v369 = math.max(math.ceil(v48(v364.Health, 0) / v365), 1) * 0.365 + 2
		local v370 = v31("homeBase")

		if v370 then
			v370 = 2 * v66((t34.center(p88) or t34.guess(p88)) - (t15.base() or Vector3.zero)).Magnitude
		end

		return v368 / (v369 + (v370 or 2 * t34.exitDist(p88)) / t22.speed() + 5) * 60, v369
	end
end

t34.smart = function(p89)
	local v371
	local n6 = -1
	local v373

	for _, v in ipairs(p89) do
		local v376 = t34.rate(v)

		if not v376 then
			return nil
		end

		if v == t34.smartPick then
			v373 = v376
		end

		if n6 < v376 then
			v371 = v
			n6 = v376
		end
	end

	if t34.smartPick and v373 and n6 < v373 * 1.15 then
		return t34.smartPick
	end

	t34.smartPick = v371

	return v371
end

do
	t34.target = function()
		local v377, v378 = t34.candidates()

		if #v377 == 0 then
			return t34.best()
		end

		if not t3.zones[t34.NEAREST] then
			local v379 = t34.smart(v377)

			if v379 then
				return v379
			end

			if v378 then
				local v380 = t15.force()
				local v381

				for _, v in ipairs(v377) do
					if t34.req(v) <= v380 then
						v381 = v
					end
				end

				if v381 then
					return v381
				end
			end
		end

		if not t3.zones[t34.NEAREST] then
			return v377[#v377]
		end

		local v384 = v60()
		local v385
		local huge = math.huge

		for _, v in ipairs(v377) do
			local v389 = t34.center(v)
			local Magnitude = v384 and v389

			Magnitude = Magnitude and (v389 - v384.Position).Magnitude or math.huge

			if Magnitude < huge then
				v385 = v
				huge = Magnitude
			end
		end

		return v385 or v377[#v377]
	end
end

t34.isEmpty = function(p90)
	return t34.empty ~= nil and t34.empty[p90] ~= nil and os.clock() < t34.empty[p90]
end

do
	t34.markEmpty = function(p91)
		t34.empty = t34.empty or {}
		t34.empty[p91] = os.clock() + 40
	end
end

t34.order = function()
	local v391 = t34.candidates()
	local v392 = t34.target()
	local t37 = {}
	local t38 = {}

	if v392 then
		table.insert(t37, v392)
	end

	for _, v in ipairs(v391) do
		if v ~= v392 then
			table.insert(t38, v)
		end
	end

	local v397 = v60()
	local v398 = t3.zones[t34.NEAREST] and v397
	local t39 = {}

	for _, v in ipairs(t38) do
		t39[v] = t34.rate(v) or 0
	end

	table.sort(t38, function(p92, p93)
		if v398 then
			return ((t34.center(p92) or t34.guess(p92)) - v397.Position).Magnitude < ((t34.center(p93) or t34.guess(p93)) - v397.Position).Magnitude
		end

		if t39[p92] == t39[p93] then
			return p92 > p93
		end

		return t39[p92] > t39[p93]
	end)

	for _, v in ipairs(t38) do
		table.insert(t37, v)
	end

	return t37
end

do
	t34.label = function(p94)
		local v404 = t34.info(p94)

		return "Zone " .. p94 .. " - " .. tostring(v404 and v404.Name or "?") .. " (" .. tostring(v404 and v404.Fruit or "?") .. ")"
	end
end

do
	t34.labels = function()
		local t40 = {}

		table.clear(t34.byLabel)

		for i = 1, t34.count() do
			local v407 = t34.label(i)

			t34.byLabel[v407] = i
			table.insert(t40, v407)
		end

		return t40
	end
end

do
	t34.center = function(p95)
		local v408 = t34.folder(p95)

		if not v408 then
			return nil
		end

		local vector3 = Vector3.zero
		local n7 = 0

		for _, v in ipairs({
			v408:FindFirstChild("TreeSpots"),
			v408:FindFirstChild("Trees")
		}) do
			if v then
				for _, child in ipairs(v:GetChildren()) do
					local ok, result = pcall(function()
						return child:IsA("Model") and child:GetPivot().Position or child:IsA("BasePart") and child.Position or nil
					end)

					if ok and result then
						vector3 += result
						n7 += 1
					end
				end
			end

			if n7 > 0 then
				break
			end
		end

		local Ground = v408:FindFirstChild("Ground")

		if n7 == 0 and Ground and Ground:IsA("BasePart") then
			return Ground.Position + Vector3.new(0, Ground.Size.Y / 2, 0)
		end

		if n7 > 0 then
			t34.cache[p95] = vector3 / n7

			return vector3 / n7
		end

		if t34.cache[p95] then
			return t34.cache[p95]
		end

		return t34.guess(p95)
	end
end

t34.cache = {}

do
	t34.guess = function(p96)
		if p96 <= 1 then
			return Vector3.new(127.8, 0, 0)
		end

		return Vector3.new(189 + 56 * (p96 - 2), 0, 0)
	end
end

do
	t34.at = function(p97)
		local v418 = t11.lobby()

		if not (not not (v418 and v418:FindFirstChild("TreeZones")) and p97) then
			return nil
		end

		for i = 1, t34.count() do
			local Ground = t34.folder(i) and t34.folder(i):FindFirstChild("Ground")

			if Ground and Ground:IsA("BasePart") then
				local v421 = Ground.CFrame:PointToObjectSpace(p97)

				if math.abs(v421.X) <= Ground.Size.X / 2 and math.abs(v421.Z) <= Ground.Size.Z / 2 then
					return i
				end
			end
		end

		return nil
	end
end

local t41

t41 = {
	bad = setmetatable({}, {
		__mode = "k"
	}),
	current = nil,
	lastHit = 0,
	fellAt = 0,
	lastPos = nil,
	fails = 0,
	result = function(p98, p99)
		if p99 then
			t41.fails = 0

			return
		end

		t41.fails += 1

		if t41.fails >= 3 then
			t41.fails = 0

			local _, v424 = t34.candidates()

			if v424 then
				t34.skip = t34.skip or {}
				t34.skip[p98] = os.clock() + 180
				v44("Auto Farm", "Couldn't chop " .. t34.label(p98) .. " right now, trying your other zones for 3 minutes.", "Warning")
			end
		end
	end,
	loadZone = function(p100)
		local v425 = t34.center(p100)

		if not v425 then
			return false
		end

		if #t41.trees(p100) > 0 then
			return true
		end

		local v426 = t34.folder(p100)
		local Trees = v426 and v426:FindFirstChild("Trees")

		if t22.nearFlat(v425, 40) and Trees then
			if #Trees:GetChildren() > 0 then
				return false
			end
		end

		t13.note = "Going to " .. t34.label(p100)
		t22.stream(v425, 4)
		t22.to(v425, 6)

		local now = os.clock()

		while os.clock() - now < 5 do
			if #t41.trees(p100) > 0 then
				return true
			end

			task.wait(0.2)
		end

		return #t41.trees(p100) > 0
	end
}

do
	t41.ownTree = function()
		for _, v in ipairs(CollectionService:GetTagged("FruitTree")) do
			if v:GetAttribute("OnlyFor") ~= LocalPlayer.UserId or not t41.standing(v) or t41.bad[v] and os.clock() < t41.bad[v] then
				continue
			end

			return v
		end

		return nil
	end
end

t41.standing = function(p101)
	if p101 then
		if p101.Parent and p101:IsA("Model") then
			local attribute = p101:GetAttribute("State")

			if attribute ~= nil and attribute ~= "Standing" then
				return false
			end

			if p101:GetAttribute("RescueHidden") then
				return false
			end

			local attribute2 = p101:GetAttribute("OnlyFor")

			if type(attribute2) == "number" and attribute2 ~= LocalPlayer.UserId then
				return false
			end

			local attribute3 = p101:GetAttribute("Health")

			return attribute3 == nil or v48(attribute3, 1) > 0
		end
	end

	return false
end
t41.trees = function(p102)
	local v434 = t34.folder(p102)
	local Trees = v434 and v434:FindFirstChild("Trees")
	local t42 = {}

	if not Trees then
		return t42
	end

	for _, child in ipairs(Trees:GetChildren()) do
		if t41.standing(child) then
			if not t41.bad[child] or not (os.clock() < t41.bad[child]) then
				table.insert(t42, child)
			end
		end
	end

	return t42
end

do
	t41.radius = function(p103)
		return v48(p103:GetAttribute("TrunkRadius"), v48(p103:GetAttribute("LogRadius"), 2.8))
	end
end

t41.crowd = function(p104)
	local n8 = 0

	for _, player in ipairs(Players:GetPlayers()) do
		local HumanoidRootPart = player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart")

		if HumanoidRootPart and (HumanoidRootPart.Position - p104).Magnitude < 16 then
			n8 += 1
		end
	end

	return n8
end
t41.PICKS = {
	"Nearest Tree",
	"Lowest Health Tree",
	"Tree With The Fewest Players"
}
t41.times = {}
t41.alerted = {}

do
	t41.mutTrees = function()
		local t43 = {}

		for i = 1, math.max(t34.count(), 0) do
			for _, v in ipairs(t41.trees(i)) do
				local attribute = v:GetAttribute("Mutation")

				if type(attribute) == "string" and attribute ~= "" and attribute ~= "Normal" then
					table.insert(t43, {
						model = v,
						mut = attribute,
						zone = i
					})
				end
			end
		end

		return t43
	end
end

t41.watchMut = function()
	local v448 = (v31("mutTreeAlert") or v31("hookMutTree") or v31("mutHop")) and t41.mutTrees()

	v448 = v448 or {}

	local v449 = next(t3.wantMuts) ~= nil
	local v450 = false

	for _, v in ipairs(v448) do
		if not v449 or t3.wantMuts[v.mut] then
			v450 = true

			if not t41.alerted[v.model] then
				t41.alerted[v.model] = true

				local v453 = v.mut .. " tree in " .. t34.label(v.zone)

				if v31("mutTreeAlert") then
					v44("Mutated Tree", "A " .. v453 .. " just showed up!", "Success")
				end

				if v31("hookMutTree") then
					local v454 = t34.info(v.zone)
					local enqueue = t14.enqueue
					local s2 = "Mutated Tree Spawned"
					local v457 = "**Mutation:** " .. v.mut .. "\n**Fruit:** " .. tostring(v454 and v454.Fruit or "?") .. "\n**Zone:** " .. t34.label(v.zone)
					local n9 = 11032055
					local v459 = true
					local icon = t14.icon
					local s3 = "fruit"

					enqueue(s2, v457, n9, v459, icon(s3, v454 and v454.Fruit))
				end
			end
		end
	end

	for k in pairs(t41.alerted) do
		if not k.Parent then
			t41.alerted[k] = nil
		end
	end

	if v31("mutHop") and t13.active() then
		if v450 then
			t41.noMutSince = nil

			return
		end

		local ok = not t41.current

		if not ok then
			ok = not t41.current:GetAttribute("Mutation")
		end

		if ok then
			t41.noMutSince = t41.noMutSince or os.clock()

			if math.max(v48(t3.mutHopMins, 5), 1) * 60 < os.clock() - t41.noMutSince and not v45("mutHop", 60) and not t15.carrying() then
				v44("Mutation Hunt", "No " .. (v449 and "wanted " or "") .. "mutated trees for a while, moving to a new server.", "Info")
				t41.noMutSince = nil
				task.delay(1, function()
					if t41.hop then
						if not t41.hop(false) then
							t41.hop(true)
						end
					end
				end)
			end
		else
			t41.noMutSince = nil
		end
	else
		t41.noMutSince = nil
	end
end
t41.stageLine = function()
	return "Step: " .. tostring(t11.stageName or "none") .. " (" .. math.floor(os.clock() - v48(t11.stageAt, os.clock())) .. "s)"
end

do
	t41.nowLine = function()
		if not t13.active() then
			return "Now: Farm is off"
		end

		if v31("fullFarm") then
			return "Now (Full Auto Farm): " .. tostring(t13.note or "Starting")
		end

		return "Now: " .. tostring(t13.note or "Starting")
	end
end

do
	t41.text = function()
		local n10 = 0

		for _, time in ipairs(t41.times) do
			n10 += time
		end

		local v467 = #t41.times > 0 and n10 / #t41.times or nil
		local current = t41.current
		local Parent = current and current.Parent and v48(current:GetAttribute("Health"), 0)
		local Parent2 = current and current.Parent and v48(current:GetAttribute("MaxHealth"), 0)
		local v471 = math.max((os.clock() - t2.startClock) / 60, 1)
		local v472 = #t41.mutTrees()
		local v473 = t41.nowLine()
		local v474 = t41.stageLine()
		local chopped = t2.chopped
		local v476 = v55(t2.chopped / v471 * 60)
		local avgDmg = t2.avgDmg and v55(t2.avgDmg) or "Measuring..."
		local v478 = v467 and math.floor(v467 * 10) / 10 .. "s" or "-"

		return v473 .. "\n" .. v474 .. "\nTrees Chopped: " .. chopped .. "   (" .. v476 .. "/h)" .. "\nDamage Per Hit: " .. avgDmg .. "   Avg Time Per Tree: " .. v478 .. "\nCurrent Tree: " .. (Parent and v55(Parent) .. " / " .. v55(Parent2) .. " HP" or "None") .. "\nMutated Trees Loaded: " .. v472 .. "   Giant Fruit Grabbed: " .. t2.giants .. (t41.noMutSince and "\nServer Hop In: " .. v50(math.max(v48(t3.mutHopMins, 5) * 60 - (os.clock() - t41.noMutSince), 0)) or "")
	end
end

t41.isMut = function(p105)
	local attribute = p105:GetAttribute("Mutation")

	if type(attribute) ~= "string" or attribute == "" or attribute == "Normal" then
		return false
	end

	if next(t3.wantMuts) == nil then
		return true
	end

	return t3.wantMuts[attribute] == true or t41.wantedMut ~= nil and t41.wantedMut(attribute)
end
t41.estimate = function(p106)
	local v480 = v48(t2.avgDmg, 0)

	if v480 <= 0 then
		return nil
	end

	local v481 = v48(t11.treesMod() and t11.treesMod().HitCooldown, 0.35) + 0.015

	return math.ceil(v48(p106:GetAttribute("Health"), 1) / v480) * v481
end
t41.pick = function(p107, p108)
	local v482 = v60()
	local v483
	local huge = math.huge

	for _, v in ipairs(t41.trees(p107)) do
		local ok, result = pcall(function()
			return v:GetPivot().Position
		end)

		if ok then
			local Magnitude = v482 and (v482.Position - result).Magnitude or 0
			local v490 = v48(v:GetAttribute("Health"), 1)
			local v491 = v490 / math.max(v48(v:GetAttribute("MaxHealth"), 1), 1)
			local v492

			if t2.avgDmg and t2.avgDmg > 0 then
				v492 = Magnitude / t22.speed() + v490 / t2.avgDmg * 0.365 + t41.crowd(result) * 3
			else
				v492 = Magnitude * 0.05 + v491 * 10 + t41.crowd(result) * 8
			end

			if t3.treePick == t41.PICKS[1] then
				v492 = Magnitude
			elseif t3.treePick == t41.PICKS[2] then
				v492 = v490 + Magnitude * 0.001
			elseif t3.treePick == t41.PICKS[3] then
				v492 = t41.crowd(result) * 1000 + Magnitude
			end

			if v31("skipBusyTrees") and t41.crowd(result) > 0 and v ~= t41.current then
				v492 = p108 and v492 + 5000 or math.huge
			end

			if v31("trapSafe") and t22.trapNear(result, t41.radius(v) + 3) then
				v492 += 500
			end

			local attribute = v:GetAttribute("Mutation")
			local v494 = type(attribute) == "string" and attribute ~= "" and attribute ~= "Normal"

			if v494 and (t3.wantMuts[attribute] or t41.wantedMut ~= nil and t41.wantedMut(attribute)) then
				v492 -= 2000
			elseif v494 and t3.treeMode ~= nil and t3.treeMode ~= "Any Tree" then
				v492 -= 1000
			elseif not v494 and t3.treeMode == "Mutated Trees Only" then
				v492 = math.huge
			end

			if v492 < huge then
				v483 = v
				huge = v492
			end
		end
	end

	return v483
end
t41.stand = function(p109)
	local Position = p109:GetPivot().Position
	local v496 = v60()
	local vector3 = v496 and v66(v496.Position - Position) or Vector3.new(1, 0, 0)

	if vector3.Magnitude < 0.5 then
		vector3 = Vector3.new(1, 0, 0)
	end

	local v498 = t41.radius(p109) + 4
	local v499 = Position + vector3.Unit * v498

	if (v31("trapSafe") or v31("avoidTraps") or v31("fullFarm")) and t22.trapNear(v499, 4.5) then
		local v500 = math.atan2(vector3.Z, vector3.X)

		for i = 1, 7 do
			local v502 = v500 + (i % 2 == 1 and 1 or -1) * math.ceil(i / 2) * math.pi / 4
			local v503 = Position + Vector3.new(math.cos(v502), 0, math.sin(v502)) * v498

			if not t22.trapNear(v503, 4.5) then
				return v503
			end
		end
	end

	return v499
end
t41.run = function(p110)
	local v504 = t16.axe()

	if not v504 then
		t13.note = "No axe in your inventory"

		return false
	end

	t41.current = p110

	local Parent = p110.Parent and p110.Parent.Parent
	local v506 = Parent and tonumber(tostring(Parent.Name):match("%d+"))
	local v507 = v506 and t34.label(v506)

	t13.note = "Chopping a tree in " .. (v507 or "the forest")

	local Position = p110:GetPivot().Position

	t41.lastPos = Position
	t11.stage("chop: going to tree")

	if not t22.to(t41.stand(p110), 4) then
		t41.current = nil

		return false
	end

	t11.stage("chop: swinging")

	local v509 = v48(p110:GetAttribute("Health"), 0)
	local now = os.clock()
	local now2 = os.clock()
	local v512 = t41.forceFire == true
	local n11 = 0

	while t2.alive and t41.standing(p110) do
		t13.beat = os.clock()

		if t13.allowed("chop") and not t11.curtainClosed() then
			if not (t11.curtainIn() < 3) and not t15.carrying() then
				local TreeFilm = v47("TreeFilm")

				if TreeFilm and TreeFilm ~= 0 and TreeFilm ~= "" and os.clock() - now2 < 12 then
					task.wait(0.5)
					now = os.clock()

					continue
				end

				if (not v337("autoGiant") or not t26.live()) and (not v337("autoTitan") or not t28.live()) then
					local v515 = v60()

					if v515 then
						local Position2 = p110:GetPivot().Position
						local Magnitude = v66(v515.Position - Position2).Magnitude

						if t41.radius(p110) + 8 < Magnitude then
							t22.to(t41.stand(p110), 3)
						end

						t22.face(Position2)

						if t16.held() ~= v504 then
							t16.equip(v504)
						end

						if v512 then
							t11.fire("TreeChop", p110)
						else
							pcall(function()
								v504:Activate()
							end)
						end

						t41.lastHit = os.clock()
						task.wait(math.max(v48(t11.treesMod() and t11.treesMod().HitCooldown, 0.35) + 0.015 - (os.clock() - t41.lastHit), 0.01))

						local v518 = v48(p110:GetAttribute("Health"), 0)
						local v519

						if v518 == v509 then
							if v512 or not (function()
								n11 += 1

								return n11 >= 6
							end)() then
								if os.clock() - now > 15 then
									t41.bad[p110] = os.clock() + 60

									break
								end

								v519 = os.clock() - now2

								if math.max(240, v48(t41.estimate(p110), 0) * 1.5 + 30) < v519 then
									t41.bad[p110] = os.clock() + 60

									break
								end

								continue
							end

							v512 = true
							t41.legitFails = (t41.legitFails or 0) + 1

							if t41.legitFails >= 3 then
								t41.forceFire = true
								v519 = os.clock() - now2

								if math.max(240, v48(t41.estimate(p110), 0) * 1.5 + 30) < v519 then
									t41.bad[p110] = os.clock() + 60

									break
								end

								continue
							end

							v519 = os.clock() - now2

							if math.max(240, v48(t41.estimate(p110), 0) * 1.5 + 30) < v519 then
								t41.bad[p110] = os.clock() + 60

								break
							end

							continue
						end

						if v518 < v509 then
							if v518 > 0 then
								local avgDmg = v509 - v518

								t2.avgDmg = t2.avgDmg and t2.avgDmg * 0.8 + avgDmg * 0.2 or avgDmg

								if t2.avgDmg < avgDmg * 0.25 then
									t2.avgDmg = avgDmg
								end
							end

							t41.lastDmg = os.clock()
							t2.lastProgress = os.clock()
						end

						now = os.clock()
						v509 = v518
						n11 = 0

						if not v512 then
							t41.legitFails = 0
							v519 = os.clock() - now2

							if math.max(240, v48(t41.estimate(p110), 0) * 1.5 + 30) < v519 then
								t41.bad[p110] = os.clock() + 60

								break
							end

							continue
						end

						v519 = os.clock() - now2

						if math.max(240, v48(t41.estimate(p110), 0) * 1.5 + 30) < v519 then
							t41.bad[p110] = os.clock() + 60

							break
						end

						continue
					end
				end
			end
		end

		break
	end

	t41.current = nil

	if t41.standing(p110) then
		return false
	end

	table.insert(t41.times, os.clock() - now2)

	while #t41.times > 20 do
		table.remove(t41.times, 1)
	end

	t41.fellAt = os.clock()
	t2.lastProgress = os.clock()

	return true, Position
end

local t44

do
	t44 = {
		mine = {},
		lastPick = 0,
		folder = function()
			return workspace:FindFirstChild("GroundFruits")
		end,
		prompt = function(p111)
			local BuyPrompt = p111:FindFirstChild("BuyPrompt", true)

			if BuyPrompt then
				if not BuyPrompt:IsA("ProximityPrompt") then
					BuyPrompt = p111:FindFirstChildWhichIsA("ProximityPrompt", true)
				end
			else
				BuyPrompt = p111:FindFirstChildWhichIsA("ProximityPrompt", true)

				return BuyPrompt
			end

			return BuyPrompt
		end,
		value = function(p112)
			local v523 = t11.cfg()
			local attribute = p112:GetAttribute("Fruit")
			local attribute2 = p112:GetAttribute("Giant")
			local attribute3 = p112:GetAttribute("Mutation")

			if type(attribute) ~= "string" then
				local Label = p112:FindFirstChild("Label", true)

				attribute = Label and Label:IsA("TextLabel") and Label.Text or p112.Name:gsub("^Giant %+%d+%% ", "")
			end

			if type(attribute2) ~= "number" then
				attribute2 = tonumber(p112.Name:match("^Giant %+(%d+)%%")) or 0
			end

			local fruit = v523 and v523.fruit and v523.fruit(attribute)
			local XP = fruit and fruit.XP or 1

			pcall(function()
				XP = XP * v523.giantScale(attribute2) * v523.fruitXPMultiplier(type(attribute3) == "string" and attribute3 or "Normal")
			end)

			return XP, attribute2, attribute
		end,
		ours = function(p113)
			local attribute = p113:GetAttribute("OnlyFor")

			if type(attribute) == "number" then
				return attribute == LocalPlayer.UserId
			end

			local attribute2 = p113:GetAttribute("OwnerUserId") or p113:GetAttribute("Owner")

			if attribute2 == nil then
				return t44.mine[p113] ~= nil
			end

			return attribute2 == LocalPlayer.UserId or attribute2 == LocalPlayer.Name
		end,
		mut = function(p114)
			local attribute = p114:GetAttribute("Mutation")

			if type(attribute) ~= "string" then
				local Mutations = p114:FindFirstChild("Mutations", true)

				attribute = Mutations and Mutations:IsA("TextLabel") and Mutations.Text ~= "" and Mutations.Text or "Normal"
			end

			return attribute
		end
	}
end

do
	t44.wanted = function(p115)
		return t44.wantedMut(t44.mut(p115))
	end
end

do
	t44.wantedMut = function(p116)
		local v534 = tostring(p116 or "Normal")

		if next(t3.wantMuts) == nil or v534 == "Normal" or v534 == "" then
			return false
		end

		if t3.wantMuts[v534] then
			return true
		end

		local v535 = t11.cfg()
		local ok, result = pcall(function()
			return v535.mutationParts(v534)
		end)

		if ok then
			if type(result) == "table" then
				for _, v in ipairs(result) do
					if t3.wantMuts[v] then
						return true
					end
				end
			end
		end

		for k in pairs(t3.wantMuts) do
			if v534:find(k, 1, true) then
				return true
			end
		end

		return false
	end
end

t41.wantedMut = t44.wantedMut
t44.mutNames = function()
	local t45 = {}
	local v542 = t11.cfg()

	if v542 and type(v542.Mutations) == "table" then
		for _, mutation in ipairs(v542.Mutations) do
			if type(mutation) == "table" and type(mutation.Name) == "string" then
				if mutation.Name ~= "Normal" then
					table.insert(t45, mutation.Name)
				end
			end
		end
	end

	if #t45 == 0 then
		t45 = {
			"Sugarplum",
			"Shiny",
			"Wet",
			"Bloom",
			"Electric",
			"Chocolate",
			"Gold",
			"Toxic",
			"Gingerbread",
			"Candy Cane",
			"Diamond",
			"Rainbow",
			"Volcanic",
			"Dark Matter",
			"Frozen",
			"Void",
			"Astral",
			"Nebula",
			"Divine",
			"Glitched",
			"Jolly",
			"Aurora"
		}
	end

	return t45
end

do
	t44.special = function(p117)
		local _, v546 = t44.value(p117)
		local attribute = p117:GetAttribute("Mutation")

		if type(attribute) ~= "string" then
			local Mutations = p117:FindFirstChild("Mutations", true)

			attribute = Mutations and Mutations:IsA("TextLabel") and Mutations.Text ~= "" and Mutations.Text or "Normal"
		end

		return v546 and v546 > 0 and v546 >= v48(t3.giantMin, 0) or attribute ~= "Normal" and attribute ~= ""
	end
end

t44.list = function(p118, p119)
	local t46 = {}
	local v550 = t44.folder()

	if not v550 then
		return t46
	end

	for _, child in ipairs(v550:GetChildren()) do
		if child:IsA("Model") and child.Parent then
			local attribute = child:GetAttribute("OnlyFor")
			local v554 = t44.prompt(child)
			local v555 = t3.pickMode == "Only Fruit With My Mutations" and next(t3.wantMuts) ~= nil and not t44.wanted(child)

			if v554 and v554.Enabled and not v555 and v31("trapSafe") then
				local ok, result = pcall(function()
					return child:GetPivot().Position
				end)

				v555 = ok and t22.trapNear(result, 3.5) or false
			end

			if v554 and v554.Enabled and not v555 and (type(attribute) ~= "number" or attribute == LocalPlayer.UserId) then
				if t44.bad then
					if t44.bad[child] and os.clock() < t44.bad[child] then
						continue
					end
				end

				if t44.ours(child) or p118 or p119 and (t44.special(child) or t44.wanted(child)) then
					local ok, result = pcall(function()
						return child:GetPivot().Position
					end)

					if ok then
						table.insert(t46, {
							model = child,
							prompt = v554,
							pos = result,
							value = t44.value(child),
							mine = t44.ours(child)
						})
					end
				end
			end
		end
	end

	local v560 = v60()

	table.sort(t46, function(p120, p121)
		if p120.mine ~= p121.mine then
			return p120.mine
		end

		if p120.value == p121.value then
			return v560 and (p120.pos - v560.Position).Magnitude < (p121.pos - v560.Position).Magnitude or false
		end

		return p120.value > p121.value
	end)

	return t46
end
t44.bad = setmetatable({}, {
	__mode = "k"
})
t44.picked = function(p122)
	t2.fruits += 1
	t44.lastPick = os.clock()
	t44.fails[p122.model] = nil

	if t44.wanted(p122.model) then
		t2.wantedGot = (t2.wantedGot or 0) + 1

		local v561 = t44.mut(p122.model) .. " " .. tostring(p122.model.Name)

		v44("Mutation Hunt", "Got a " .. v561 .. "!", "Success")

		if v31("hookWantMut") then
			local _, _, v564 = t44.value(p122.model)

			t14.enqueue("Wanted Mutation Fruit", "**Fruit:** " .. v561, 11032055, true, t14.icon("fruit", v564))
		end
	end

	local v565, v566, v567 = t44.value(p122.model)

	if v566 and v566 > 0 then
		t2.giants += 1

		if v31("hookGiantFruit") then
			t14.enqueue("Giant Fruit Picked Up", "**Fruit:** " .. tostring(v567) .. "\n**Giant:** +" .. v566 .. "%\n**XP:** " .. v55(v565), 16096779, true, t14.icon("fruit", v567))
		end
	end
end

do
	t44.pick = function(p123)
		if not p123 or not p123.model or not p123.model.Parent or not p123.prompt or not p123.prompt.Parent then
			return false
		end

		if t15.carrying() then
			return true
		end

		local model = p123.model
		local prompt = p123.prompt

		t13.note = "Picking up " .. tostring(model.Name or "fruit")
		t11.stage("fruit: going to fruit")
		t16.unequip()

		if not prompt.Enabled then
			t21.waitUntil(function()
				return prompt.Enabled or not prompt.Parent
			end, 3)

			if not prompt.Parent or not prompt.Enabled then
				t44.bad[model] = os.clock() + 10

				return false
			end
		end

		local function v570()
			return t21.at(prompt) or p123.pos
		end

		local v571 = math.clamp(v48(prompt.MaxActivationDistance, 8) - 2, 1.5, 5)

		t44.waitLanding(model, v571)

		if not model.Parent or not prompt.Parent then
			return false
		end

		t11.stage("fruit: going to fruit")

		if not t22.to(v570(), v571) then
			return false
		end

		t11.stage("fruit: picking up")
		pcall(function()
			prompt.RequiresLineOfSight = false
		end)

		for i = 1, 3 do
			if t15.carrying() or not model.Parent or not prompt.Parent then
				break
			end

			if i >= 2 then
				t22.to(v570(), 1.5)

				local v573 = v59()
				local v574 = v62()

				if v574 and v573 and v573:GetAttribute("MountRidden") then
					v574.Jump = true
					t21.waitUntil(function()
						return v574.FloorMaterial == Enum.Material.Air
					end, 0.5)
				end
			end

			local v575 = v60()

			if v575 then
				v575.AssemblyLinearVelocity = Vector3.zero
			end

			t21.waitUntil(function()
				local v576 = t21.shown[prompt] == true

				return v576 or not prompt.Parent
			end, 0.6)

			if i == 3 and type(fireproximityprompt) == "function" then
				pcall(fireproximityprompt, prompt)
			else
				t21.fire(prompt, true)
			end

			t21.waitUntil(function()
				return t15.carrying() or not model.Parent or not prompt.Parent
			end, v48(prompt.HoldDuration, 0.5) + 1.2)
		end

		if t15.carrying() then
			t44.picked(p123)

			return true
		end

		if not model.Parent or not prompt.Parent then
			t13.note = "Someone else picked up the " .. tostring(model.Name or "fruit")

			return false
		end

		t44.fails[model] = (t44.fails[model] or 0) + 1
		t44.bad[model] = os.clock() + (t44.fails[model] >= 2 and 60 or 10)
		t13.note = "Couldn't pick up " .. tostring(model.Name) .. ", skipping it"

		return false
	end
end

t44.fails = setmetatable({}, {
	__mode = "k"
})
t44.landing = setmetatable({}, {
	__mode = "k"
})

do
	t44.falling = function(p124)
		local attribute = p124:GetAttribute("DropAt")

		return type(attribute) == "number" and v67() - attribute < 2.5
	end
end

do
	t44.waitLanding = function(p125, p126)
		if not t44.falling(p125) then
			return
		end

		local attribute = p125:GetAttribute("DropAt")
		local v579 = t44.landing[p125]

		t13.note = "Waiting for the " .. tostring(p125.Name or "fruit") .. " to land"
		t11.stage("fruit: waiting to land")

		if v579 then
			t22.to(v579, p126)
		end

		t21.waitUntil(function()
			if not p125.Parent then
				return true
			end

			local v580 = v67() - attribute

			if v580 >= 2.5 then
				return true
			end

			if v579 then
				return v580 > 0.7 and (p125:GetPivot().Position - v579).Magnitude < 0.3
			end

			return v580 > 1.6
		end, 3)
	end
end

do
	t44.after = function(p127)
		local now = os.clock()

		while os.clock() - now < 3 do
			if t15.carrying() then
				return true
			end

			local v582 = t44.list(v31("pickAnyFruit"))

			for _, v in ipairs(v582) do
				if v.mine then
					return t44.pick(v)
				end

				if not p127 or not ((v.pos - p127).Magnitude < 35) then
					continue
				end

				if os.clock() - (t44.mine[v.model] or 0) < 6 then
					return t44.pick(v)
				end
			end

			task.wait(0.05)
		end

		return false
	end
end

t44.homeSpot = function()
	local v585 = t15.plot()
	local Incubators = v585 and v585:FindFirstChild("Incubators")

	if Incubators then
		for _, child in ipairs(Incubators:GetChildren()) do
			if child:GetAttribute("OwnerUserId") ~= LocalPlayer.UserId or child:GetAttribute("Locked") == true then
				continue
			end

			local EggPrompt = child:FindFirstChild("EggPrompt", true)
			local v590 = EggPrompt and t21.at(EggPrompt)

			if v590 then
				return v590
			end
		end
	end

	return t15.base()
end
t44.exit = function()
	local v591 = t11.lobby()
	local ForestCurtain = v591 and v591:FindFirstChild("ForestCurtain")
	local v593 = v60()

	if not ForestCurtain or not v593 then
		return nil
	end

	local Position = ForestCurtain:GetPivot().Position
	local vector3 = Vector3.new(Position.X, 0, Position.Z)
	local v596 = vector3.Magnitude > 0

	v596 = v596 and -vector3.Unit or Vector3.new(-1, 0, 0)

	local vector32 = Vector3.new(-v596.Z, 0, v596.X)
	local v598 = math.clamp((v593.Position - vector3):Dot(vector32), -45, 45)

	return Vector3.new(Position.X, v593.Position.Y, Position.Z) + vector32 * v598 + v596 * 10, v596
end

do
	t44.secure = function()
		local v599 = v60()

		if not v31("homeBase") then
			if v599 and t22.inForest(v599.Position) then
				local v600, v601 = t44.exit()

				if not v600 then
					return false
				end

				local v602 = v47("CarriedGift") ~= nil and "gift" or "fruit"

				if t11.curtainClosed() then
					t13.note = "Waiting for the forest exit to open"
					t11.stage("fruit: waiting for exit")
					t22.to(v600 - v601 * 8, 4)
					t21.waitUntil(function()
						return not t11.curtainClosed() or not t15.carrying()
					end, 15)

					if t11.curtainClosed() then
						return false
					end
				end

				t13.note = v47("CarriedGift") ~= nil and "Taking the gift out of the forest" or "Taking the fruit out of the forest"
				t11.stage("fruit: leaving forest")
				t22.to(v600, 4)

				local now = os.clock()

				while t15.carrying() and os.clock() - now < 1.5 do
					task.wait(0.05)
				end

				if t15.carrying() then
					t22.to(v600 + v601 * 14, 4)

					local now2 = os.clock()

					while t15.carrying() and os.clock() - now2 < 1.5 do
						task.wait(0.05)
					end
				end

				if t15.carrying() then
					if not t11.curtainClosed() then
						t44.exitFails[v602] = (t44.exitFails[v602] or 0) + 1

						if t44.exitFails[v602] >= 3 then
							t44.exitFails[v602] = 0
							t44.exitBroken[v602] = os.clock() + 300
						end
					end

					return false
				end

				t44.exitFails[v602] = 0
				t44.homeFails = 0
				t2.secured = (t2.secured or 0) + 1
				t2.lastProgress = os.clock()

				return true
			end
		end

		return false
	end
end

t44.exitFails = {}
t44.exitBroken = {}

do
	t44.home = function()
		local v605 = v47("CarriedGift") ~= nil and "gift" or "fruit"
		local v606 = t44.exitBroken[v605]

		if v606 then
			local now = os.clock()

			if v48(v606, 0) < now then
				t44.exitBroken[v605] = nil
				v606 = nil
			end
		end

		if t11.curtainClosed() then
			if t22.inForest((v60() or {}).Position or Vector3.zero) then
				t44.secure()

				if t15.carrying() then
					return false
				end

				return true
			end
		end

		if not v606 and t44.secure() then
			return true
		end

		t13.note = v47("CarriedGift") ~= nil and "Bringing the gift home" or "Bringing the fruit home"
		t22.stream(t15.base(), 3)

		local v608 = t44.homeSpot()

		if not v608 then
			return false
		end

		t22.to(v608, 5)

		local now = os.clock()

		while true do
			if t15.carrying() then
				if os.clock() - now < 4 then
					task.wait(0.1)

					continue
				end

				break
			end

			break
		end

		local v610, Plate

		if t15.carrying() then
			local v612 = t15.base()

			if v612 then
				t22.to(v612, 4)
				t22.walk(v612 + Vector3.new(math.random(-6, 6), 0, math.random(-6, 6)), 2)

				local now2 = os.clock()

				while t15.carrying() and os.clock() - now2 < 4 do
					task.wait(0.1)
				end

				if t15.carrying() then
					t44.homeFails = (t44.homeFails or 0) + 1

					if t44.homeFails >= 3 then
						t44.homeFails = 0

						local v614 = t15.plot()
						local Plate2 = v614 and v614:FindFirstChild("Plate")

						if Plate2 and Plate2:IsA("BasePart") then
							t22.walk(Plate2.Position, 4)
						end
					end
				else
					t44.homeFails = 0
					t2.lastProgress = os.clock()
				end
			else
				local now2 = os.clock()

				while t15.carrying() and os.clock() - now2 < 4 do
					task.wait(0.1)
				end

				if t15.carrying() then
					local homeFails = t44.homeFails or 0

					t44.homeFails = homeFails + 1

					if t44.homeFails >= 3 then
						t44.homeFails = 0
						v610 = t15.plot()
						Plate = v610 and v610:FindFirstChild("Plate")

						if Plate and Plate:IsA("BasePart") then
							t22.walk(Plate.Position, 4)
						end
					end
				else
					t44.homeFails = 0
					t2.lastProgress = os.clock()
				end
			end
		elseif t15.carrying() then
			t44.homeFails = (t44.homeFails or 0) + 1

			if t44.homeFails >= 3 then
				t44.homeFails = 0
				v610 = t15.plot()
				Plate = v610 and v610:FindFirstChild("Plate")

				if Plate and Plate:IsA("BasePart") then
					t22.walk(Plate.Position, 4)
				end
			end
		else
			t44.homeFails = 0
			t2.lastProgress = os.clock()
		end

		return not t15.carrying()
	end
end

t12.labelMap = {}

do
	t12.list = function()
		local v618 = t11.cfg()

		return v618 and type(v618.Eggs) == "table" and v618.Eggs or {}
	end
end

t12.index = function(p128)
	if type(p128) ~= "string" then
		return 0
	end

	for i, v in ipairs(t12.list()) do
		if v.Key == p128 then
			return i
		end
	end

	return 0
end
t12.name = function(p129)
	for _, v in ipairs(t12.list()) do
		if v.Key == p129 then
			return v.Name or p129
		end
	end

	return tostring(p129 or "?")
end
t12.labels = function()
	local t47 = {}

	table.clear(t12.labelMap)

	for i, v in ipairs(t12.list()) do
		local v626 = tostring(v.Name or v.Key) .. " (Zone " .. tostring(v.Zone or i) .. ")"

		t12.labelMap[v626] = v.Key
		table.insert(t47, v626)
	end

	return t47
end

do
	t12.target = function()
		local takeAt = t3.takeAt and t12.labelMap[t3.takeAt]

		if takeAt then
			return t12.index(takeAt)
		end

		return math.clamp(t34.best(), 1, math.max(#t12.list(), 1))
	end
end

t12.incubators = function()
	local t48 = {}
	local v629 = t15.plot()
	local Incubators = v629 and v629:FindFirstChild("Incubators")

	if not Incubators then
		return t48
	end

	for _, child in ipairs(Incubators:GetChildren()) do
		if child:IsA("Model") then
			if child:GetAttribute("OwnerUserId") == LocalPlayer.UserId and child:GetAttribute("Locked") ~= true and child:FindFirstChild("EggPrompt", true) and (next(t3.incSlots) == nil or t3.incSlots["Incubator " .. tostring(child:GetAttribute("Slot"))]) then
				table.insert(t48, child)
			end
		end
	end

	table.sort(t48, function(p130, p131)
		return v48(p130:GetAttribute("Slot"), 9) < v48(p131:GetAttribute("Slot"), 9)
	end)

	return t48
end

do
	t12.progress = function(p132)
		local v633 = t11.cfg()
		local attribute = p132:GetAttribute("EggTier")
		local v635 = v48(p132:GetAttribute("EggXP"), 0)
		local TierXP = v633 and v633.TierXP and v633.TierXP[attribute]
		local v637 = TierXP and TierXP > 0 and math.clamp(v635 / TierXP, 0, 1) or 1

		return t12.index(attribute) + v637, v637
	end
end

do
	t12.hasEgg = function(p133)
		return p133:GetAttribute("EggInside") == true or type(p133:GetAttribute("EggTier")) == "string"
	end
end

t12.FEED_ORDER = {
	"Weakest Fruit First (Saves Your Best)",
	"Best Fruit First (Grows Eggs Fastest)",
	"Mutated Fruit First"
}
t12.EGG_ORDER = {
	"Least Grown Egg First (Even)",
	"Most Grown Egg First (Finish One At A Time)",
	"Mutated Eggs First"
}

do
	t12.fruitMutated = function(p134)
		local attribute = p134:GetAttribute("Mutation")

		return type(attribute) == "string" and attribute ~= "" and attribute ~= "Normal", attribute
	end
end

do
	t12.isChestnut = function(p135)
		local v639 = t11.cfg()
		local Name = v639 and type(v639.Christmas) == "table" and type(v639.Christmas.Chestnut) == "table" and v639.Christmas.Chestnut.Name or "Chestnut"

		return p135:GetAttribute("Fruit") == Name
	end
end

t12.refused = setmetatable({}, {
	__mode = "k"
})
t12.feedList = function()
	local t49 = {}

	for _, v in ipairs(t16.fruits()) do
		local v644, v645 = t12.fruitMutated(v)

		if not (t12.isChestnut(v) or t12.refused[v] and os.clock() < t12.refused[v] or v31("keepWantMuts") and t44.wantedMut(v645) or v644 and type(t3.noFeedMuts) == "table" and t3.noFeedMuts[v645] or v31("noFeedGiant") and v48(v:GetAttribute("Giant"), 0) > 0) then
			table.insert(t49, v)
		end
	end

	local feedOrder = t3.feedOrder

	if feedOrder == t12.FEED_ORDER[1] then
		table.sort(t49, function(p136, p137)
			return v48(t16.fruitValue(p136), 0) < v48(t16.fruitValue(p137), 0)
		end)
	elseif feedOrder == t12.FEED_ORDER[2] then
		table.sort(t49, function(p138, p139)
			return v48(t16.fruitValue(p138), 0) > v48(t16.fruitValue(p139), 0)
		end)
	elseif feedOrder == t12.FEED_ORDER[3] then
		table.sort(t49, function(p140, p141)
			local v647 = t12.fruitMutated(p140)

			if v647 == t12.fruitMutated(p141) then
				return v48(t16.fruitValue(p140), 0) > v48(t16.fruitValue(p141), 0)
			end

			return v647
		end)
	end

	return t49
end
t12.feedFruit = function()
	return t12.feedList()[1]
end
t12.mutated = function(p142)
	local attribute = p142:GetAttribute("EggMutation")

	return type(attribute) == "string" and attribute ~= "" and attribute ~= "Normal"
end

do
	t12.ready = function(p143)
		if not t12.hasEgg(p143) then
			return false
		end

		if v31("takeMutated") then
			if t12.mutated(p143) then
				return true
			end
		end

		return t12.index(p143:GetAttribute("EggTier")) >= t12.target()
	end
end

t12.feedable = function()
	local t50 = {}

	for _, v in ipairs(t12.incubators()) do
		if t12.hasEgg(v) and (not v337("autoTake") or not t12.ready(v)) then
			table.insert(t50, v)
		end
	end

	local eggOrder = t3.eggOrder

	table.sort(t50, function(p144, p145)
		if eggOrder == t12.EGG_ORDER[3] then
			if t12.mutated(p144) ~= t12.mutated(p145) then
				return t12.mutated(p144)
			end
		end

		if eggOrder == t12.EGG_ORDER[2] then
			return t12.progress(p144) > t12.progress(p145)
		end

		return t12.progress(p144) < t12.progress(p145)
	end)

	return t50
end

do
	t12.feedText = function()
		local v653 = t12.feedList()
		local n12 = 0

		for _, v in ipairs(v653) do
			n12 += v48(t16.fruitValue(v), 0)
		end

		local v657 = t12.feedable()
		local v658 = v657[1]

		return "Fruit I Can Feed: " .. #v653 .. " / " .. #t16.fruits() .. " in bag   (" .. v55(n12) .. " XP)" .. "\nEggs That Need Food: " .. #v657 .. "\nNext Egg To Feed: " .. (v658 and "Incubator " .. tostring(v658:GetAttribute("Slot")) .. ", " .. t12.name(v658:GetAttribute("EggTier")) or "None") .. "\nFruit Fed This Session: " .. t2.fed
	end
end

t12.mutSeen = {}

do
	t12.mutWatch = function()
		if not v31("eggMutAlert") and not v31("hookEggMut") then
			return
		end

		for _, v in ipairs(t12.incubators()) do
			local v661 = tostring(v:GetAttribute("Slot")) .. ":" .. tostring(v:GetAttribute("EggTier"))
			local attribute = v:GetAttribute("EggMutation")

			if t12.hasEgg(v) then
				if t12.mutated(v) then
					if t12.mutSeen[v661] == attribute then
						continue
					end

					local primedMut = t12.mutSeen[v661] == nil and t12.primedMut

					t12.mutSeen[v661] = attribute

					if not primedMut then
						continue
					end

					local v664 = tostring(attribute) .. " " .. t12.name(v:GetAttribute("EggTier")) .. " in incubator " .. tostring(v:GetAttribute("Slot"))

					if v31("eggMutAlert") then
						v44("Mutated Egg", "You got a " .. v664 .. "!", "Success")
					end

					if not v31("hookEggMut") then
						continue
					end

					t14.enqueue("Egg Mutated", "**Egg:** " .. t12.name(v:GetAttribute("EggTier")) .. "\n**Mutation:** " .. tostring(attribute) .. "\n**Incubator:** " .. tostring(v:GetAttribute("Slot")), 11032055, true, t14.icon("egg", v:GetAttribute("EggTier")))

					continue
				end
			end

			if t12.mutSeen[v661] then
				t12.mutSeen[v661] = nil
			end
		end

		t12.primedMut = true
	end
end

t12.prompt = function(p146)
	local EggPrompt = p146:FindFirstChild("EggPrompt", true)

	return EggPrompt and EggPrompt:IsA("ProximityPrompt") and EggPrompt or nil
end
t12.waitMeal = function()
	if v337("instantFeed") then
		return
	end

	local now = os.clock()

	while v47("EggMeal") == true and os.clock() - now < 6 do
		task.wait(0.1)
	end
end
t12.feed = function()
	local v667 = t12.feedable()
	local v668 = t16.fruits()

	if #v667 ~= 0 then
		if #v668 ~= 0 then
			local v669 = v667[1]
			local v670 = t12.prompt(v669)
			local v671 = v670 and t21.at(v670)

			if not v671 then
				return false
			end

			t13.note = "Feeding your " .. t12.name(v669:GetAttribute("EggTier"))
			t11.stage("feeding eggs")

			if not t22.to(v671, 5) then
				return false
			end

			local v672 = false

			for i = 1, 30 do
				if t2.alive and t13.allowed("feed") then
					local v674 = t12.feedFruit()

					if v674 and (not v337("autoTake") or not t12.ready(v669)) then
						t12.waitMeal()

						if t16.equip(v674) then
							local now = os.clock()

							while os.clock() - now < 0.8 do
								if v670.Enabled then
									if not tostring(v670.ActionText):find("Feed") then
										task.wait(0.05)

										continue
									end
								else
									task.wait(0.05)

									continue
								end

								break
							end

							t21.fire(v670)

							local now2 = os.clock()

							while os.clock() - now2 < 3 and v674.Parent and (v674.Parent == v59() or v674.Parent == LocalPlayer:FindFirstChildOfClass("Backpack")) do
								task.wait(0.05)
							end

							if v674.Parent == v59() or v674.Parent == LocalPlayer:FindFirstChildOfClass("Backpack") then
								t12.refused[v674] = os.clock() + 60

								break
							end

							v672 = true
							t2.fed += 1
							t2.lastProgress = os.clock()

							continue
						end
					end
				end

				break
			end

			t12.waitMeal()
			t16.unequip()

			return v672
		end
	end

	return false
end

do
	t12.chestnuts = function()
		local t51 = {}
		local v678, v679, v680 = ipairs(t16.fruits())
		local v681 = geniter(v678, v679, v680)

		while true do
			local v682 = table.pack(v681())

			if not v682[1] then
				break
			end

			local v683 = v682[3]

			while true do
				if t12.isChestnut(v683) then
					if t12.refused[v683] and os.clock() < t12.refused[v683] then
						break
					end

					table.insert(t51, v683)

					local v684 = table.pack(v681())

					if v684[1] then
						v683 = v684[3]

						continue
					end

					return t51
				end

				break
			end
		end

		return t51
	end
end

do
	t12.chestnutTarget = function(p147)
		local v685 = tostring(p147:GetAttribute("Mutation") or "")
		local v686
		local n13 = -1

		for _, v in ipairs(t12.incubators()) do
			if t12.hasEgg(v) then
				local v690 = tostring(v:GetAttribute("EggMutation") or "")
				local v691 = v685 ~= "" and v690:find(v685, 1, true) ~= nil
				local v692 = t12.index(v:GetAttribute("EggTier"))

				if not v691 and n13 < v692 then
					v686 = v
					n13 = v692
				end
			end
		end

		return v686
	end
end

t12.feedChestnut = function()
	for _, v in ipairs(t12.chestnuts()) do
		local v695 = t12.chestnutTarget(v)

		if v695 then
			local v696 = t12.prompt(v695)
			local v697 = v696 and t21.at(v696)

			if not v697 then
				return false
			end

			t13.note = "Feeding a " .. tostring(v:GetAttribute("Mutation") or "") .. " Chestnut to your " .. t12.name(v695:GetAttribute("EggTier"))

			if not t22.to(v697, 5) then
				return false
			end

			t12.waitMeal()

			if not t16.equip(v) then
				t12.refused[v] = os.clock() + 60

				return false
			end

			local now = os.clock()

			while os.clock() - now < 0.8 do
				if v696.Enabled then
					if not tostring(v696.ActionText):find("Feed") then
						task.wait(0.05)

						continue
					end
				else
					task.wait(0.05)

					continue
				end

				break
			end

			t21.fire(v696)

			local now2 = os.clock()

			while os.clock() - now2 < 3 and v.Parent and (v.Parent == v59() or v.Parent == LocalPlayer:FindFirstChildOfClass("Backpack")) do
				task.wait(0.05)
			end

			t16.unequip()

			if v.Parent == v59() or v.Parent == LocalPlayer:FindFirstChildOfClass("Backpack") then
				t12.refused[v] = os.clock() + 120

				return false
			end

			t2.chestnuts = (t2.chestnuts or 0) + 1
			v44("Chestnut", "Fed a " .. tostring(v:GetAttribute("Mutation") or "") .. " Chestnut to your " .. t12.name(v695:GetAttribute("EggTier")) .. ".", "Success")

			return true
		end
	end

	return false
end
t12.takeable = function()
	if #t16.eggs() >= 8 then
		return nil
	end

	if v31("takeIfRoom") then
		local v700 = #t12.pen() + #t16.eggs()

		if t12.penMax() <= v700 then
			return nil
		end
	end

	for _, v in ipairs(t12.incubators()) do
		if t12.ready(v) then
			if v:GetAttribute("EggInside") == false or v45("take" .. tostring(v:GetAttribute("Slot"))) then
				continue
			end

			return v
		end
	end

	return nil
end
t12.take = function(p148)
	local v703 = t12.prompt(p148)
	local v704 = v703 and t21.at(v703)

	if not v704 then
		return false
	end

	t13.note = "Taking your " .. t12.name(p148:GetAttribute("EggTier"))
	t16.unequip()
	t12.waitMeal()
	t22.to(v704, 5)
	task.wait(1.1)

	local v705 = #t16.eggs()
	local now = os.clock()

	while os.clock() - now < 1.5 do
		if v703.Enabled then
			if not tostring(v703.ActionText):lower():find("take") then
				task.wait(0.05)

				continue
			end
		else
			task.wait(0.05)

			continue
		end

		break
	end

	t21.fire(v703)

	for i = 1, 2 do
		local now2 = os.clock()

		while os.clock() - now2 < 3.5 do
			if v705 < #t16.eggs() then
				t2.taken += 1
				t2.lastProgress = os.clock()

				return true
			end

			task.wait(0.1)
		end

		if i == 1 then
			t21.fire(v703, true)
		end
	end

	t2.tried["take" .. tostring(p148:GetAttribute("Slot"))] = os.clock() + 20

	return false
end
t12.pen = function()
	local t52 = {}
	local v710 = t15.plot()
	local Eggs = v710 and v710:FindFirstChild("Eggs")

	if Eggs then
		for _, child in ipairs(Eggs:GetChildren()) do
			if child:IsA("Model") and (child:GetAttribute("OwnerUserId") == nil or child:GetAttribute("OwnerUserId") == LocalPlayer.UserId) then
				table.insert(t52, child)
			end
		end
	end

	return t52
end
t12.penMax = function()
	local v714 = t11.cfg()

	return v48(v714 and v714.PenEggsMax, 4)
end
t12.penPoint = function()
	local v715 = t15.plot()

	if not v715 then
		return nil
	end

	local Zones = t11.mod("Zones")
	local BaseLayout = t11.mod("BaseLayout", true)
	local ok, result = pcall(function()
		local v720 = Zones.pen(v715)

		return BaseLayout.point(v720.frame, 0, (v720.d1 + v720.d2) / 2, 0)
	end)

	if ok and result then
		return result
	end

	local Pets = v715:FindFirstChild("Pets")
	local Model = Pets and Pets:FindFirstChildWhichIsA("Model")

	if Model then
		return Model:GetPivot().Position
	end

	return t15.base()
end
t12.PEN_ORDER = {
	"Best Eggs First",
	"Fastest Hatching Eggs First",
	"Mutated Eggs First"
}
t12.penPick = function()
	local v723 = t16.eggs()
	local penOrder = t3.penOrder
	local v725 = t11.cfg()

	local function v726(p149)
		local attribute = p149:GetAttribute("EggTier")

		return v48(v725 and v725.HatchTimes and v725.HatchTimes[attribute], math.huge)
	end
	local function v728(p150)
		local attribute = p150:GetAttribute("EggMutation") or p150:GetAttribute("Mutation")

		return type(attribute) == "string" and attribute ~= "" and attribute ~= "Normal"
	end

	if penOrder == t12.PEN_ORDER[2] then
		table.sort(v723, function(p151, p152)
			return v726(p151) < v726(p152)
		end)
	elseif penOrder == t12.PEN_ORDER[3] then
		table.sort(v723, function(p153, p154)
			if v728(p153) == v728(p154) then
				return t12.index(p153:GetAttribute("EggTier")) > t12.index(p154:GetAttribute("EggTier"))
			end

			return v728(p153)
		end)
	end

	return v723[1]
end
t12.place = function()
	local v730 = t12.penPick()
	local v731 = t12.penPoint()

	if not v730 or not v731 then
		return false
	end

	t13.note = "Putting your " .. t12.name(v730:GetAttribute("EggTier")) .. " in the pen"

	if not t22.to(v731 + Vector3.new(math.random(-6, 6), 0, math.random(-6, 6)), 3) then
		return false
	end

	if not t16.equip(v730) then
		return false
	end

	task.wait(0.25)

	local v732 = #t12.pen()

	pcall(function()
		v730:Activate()
	end)

	local now = os.clock()

	while os.clock() - now < 2 do
		if v730.Parent ~= v59() or v732 < #t12.pen() then
			t2.placed += 1
			t2.lastProgress = os.clock()

			return true
		end

		task.wait(0.1)
	end

	if type(mouse1click) == "function" then
		pcall(mouse1click)
	elseif VirtualInputManager then
		pcall(function()
			local ViewportSize = workspace.CurrentCamera.ViewportSize

			VirtualInputManager:SendMouseButtonEvent(ViewportSize.X / 2, ViewportSize.Y / 2, 0, true, game, 0)
			task.wait(0.05)
			VirtualInputManager:SendMouseButtonEvent(ViewportSize.X / 2, ViewportSize.Y / 2, 0, false, game, 0)
		end)
	end

	local now2 = os.clock()

	while os.clock() - now2 < 2 do
		if v730.Parent ~= v59() or v732 < #t12.pen() then
			t2.placed += 1
			t2.lastProgress = os.clock()

			return true
		end

		task.wait(0.1)
	end

	t16.unequip()
	t2.tried.place = os.clock() + 30

	return false
end

do
	t12.placePet = function()
		local v736 = t16.pets()[1]
		local v737 = t12.penPoint()

		if v736 then
			if v737 then
				t13.note = "Putting your pet in the pen"
				t22.to(v737 + Vector3.new(math.random(-5, 5), 0, math.random(-5, 5)), 3)

				if t16.equip(v736) then
					task.wait(0.25)
					pcall(function()
						v736:Activate()
					end)
					task.wait(1)
				end

				return true
			end
		end

		return false
	end
end

do
	t12.readyInPen = function()
		local t53 = {}

		for _, v in ipairs(t12.pen()) do
			if v:GetAttribute("Ready") == true and not v:GetAttribute("Hatching") and type(v:GetAttribute("EggId")) == "string" then
				table.insert(t53, v)
			end
		end

		return t53
	end
end

t12.hatch = function()
	local v741 = t12.readyInPen()

	if #v741 == 0 then
		return false
	end

	t13.note = "Hatching " .. #v741 .. " egg" .. (#v741 == 1 and "" or "s")

	if not t15.inBase() then
		t22.to(t12.penPoint(), 8)
	end

	local v742 = t16.axe()

	if v742 and not t16.held() then
		t16.equip(v742)
	end

	for _, v in ipairs(v741) do
		t11.fire("HatchEgg", v:GetAttribute("EggId"))
		task.wait(0.25)
	end

	task.wait(2)

	for _, v in ipairs(t12.readyInPen()) do
		local HatchPrompt = v:FindFirstChild("HatchPrompt", true)
		local v748 = HatchPrompt and t21.at(HatchPrompt)

		if v748 then
			t22.to(v748, 6)
			t21.fire(HatchPrompt)
			task.wait(0.4)
		end
	end

	t2.lastProgress = os.clock()

	return true
end

local t54 = {
	lastEquip = 0,
	seen = {},
	primed = false
}

do
	t54.equipBest = function(p155)
		if not p155 and os.clock() - t54.lastEquip < 20 then
			return false
		end

		if not p155 and (#t16.pets() == 0 or not t15.inBase()) then
			return false
		end

		t54.lastEquip = os.clock()

		return t11.fire("EquipBestPets")
	end
end

do
	t54.tierIndex = function(p156)
		local v750 = t11.cfg()
		local Tiers = v750 and v750.Tiers and table.find(v750.Tiers, p156)

		return Tiers or 0
	end
end

t54.robux = function(p157)
	if ReplicatedStorage:GetAttribute("Dec25Released") == nil then
		return false
	end

	local RobuxPets = t11.mod("RobuxPets", true)

	if type(RobuxPets) ~= "table" then
		return false
	end

	local attribute = p157:GetAttribute("PetSpecies")
	local attribute2 = p157:GetAttribute("EggTier")
	local ok, result = pcall(function()
		if attribute ~= nil then
			return RobuxPets.isPetLocked(attribute) == true or RobuxPets.isPaid ~= nil and RobuxPets.isPaid("Pet", {
				species = attribute
			}) == true
		end

		if attribute2 == nil then
			return false
		end

		return RobuxPets.isEggLocked(attribute2) == true or RobuxPets.isPaid ~= nil and RobuxPets.isPaid("Egg", {
			tier = attribute2
		}) == true
	end)
	local v757 = ok and result == true

	return v757
end
t54.parts = function(p158)
	local v758 = t11.cfg()
	local ok, result = pcall(function()
		return v758.mutationParts(p158)
	end)

	if ok and type(result) == "table" then
		return result
	end

	local t55 = {}
	local v762 = p158 or "Normal"

	for match in tostring(v762):gmatch("[^%+,/]+") do
		local insert = table.insert
		local v765 = match:gsub("^%s+", ""):gsub("%s+$", "")

		insert(t55, v765)
	end

	return t55
end

do
	t54.describe = function(p159)
		local attribute = p159:GetAttribute("PetMutation")
		local v767 = v48(p159:GetAttribute("PetGiant"), 0)
		local v768 = tostring(p159:GetAttribute("PetSpecies") or p159.Name)

		if type(attribute) == "string" and attribute ~= "Normal" and attribute ~= "" then
			v768 = attribute .. " " .. v768
		end

		if v767 > 0 then
			v768 = "Giant +" .. v767 .. "% " .. v768
		end

		return v768 .. " (" .. tostring(p159:GetAttribute("PetTier") or "?") .. ")"
	end
end

t54.onNew = function(p160)
	if not p160:IsA("Tool") or type(p160:GetAttribute("PetId")) ~= "string" then
		return
	end

	local attribute = p160:GetAttribute("PetId")

	if t54.seen[attribute] then
		return
	end

	t54.seen[attribute] = true

	if not t54.primed then
		return
	end

	t2.hatched += 1
	t2.lastProgress = os.clock()

	local attribute2 = p160:GetAttribute("PetTier")

	t2.byTier[attribute2 or "?"] = (t2.byTier[attribute2 or "?"] or 0) + 1

	local v771 = t54.describe(p160)

	table.insert(t2.recent, 1, v771)

	while #t2.recent > 10 do
		table.remove(t2.recent)
	end

	local attribute3 = p160:GetAttribute("PetMutation")
	local v773 = type(attribute3) == "string" and attribute3 ~= "Normal" and attribute3 ~= ""

	if v773 then
		t2.mutatedPets += 1
	end

	local ok = not t2.best

	if not ok then
		local v775 = t54.tierIndex(attribute2)

		ok = not not (t54.tierIndex(t2.bestTier) < v775)
	end

	if ok then
		t2.best = v771
		t2.bestTier = attribute2
	end

	local v776 = false

	if v31("hookHatch") then
		local hookHatchMin = t3.hookHatchMin and t54.tierIndex(t3.hookHatchMin) or 0

		v776 = t54.tierIndex(attribute2) >= hookHatchMin
	end

	if v776 or v31("hookMutated") and v773 or v31("hookGiantPet") and v48(p160:GetAttribute("PetGiant"), 0) > 0 then
		local attribute4 = p160:GetAttribute("PetIncome")
		local enqueue = t14.enqueue
		local v780 = "You Hatched " .. v771
		local v781 = tostring(p160:GetAttribute("PetSpecies") or p160.Name)
		local v782 = tostring(attribute2 or "?")
		local v783 = tostring(v773 and attribute3 or "None")
		local v784 = v48(p160:GetAttribute("PetGiant"), 0) > 0 and "\n**Giant:** +" .. v48(p160:GetAttribute("PetGiant"), 0) .. "%" or ""

		enqueue(v780, "**Pet:** " .. v781 .. "\n**Rarity:** " .. v782 .. "\n**Mutation:** " .. v783 .. v784 .. (attribute4 and "\n**Income:** $" .. v55(attribute4) .. "/s" or "") .. "\n**Pets Hatched This Session:** " .. t2.hatched, v773 and 16096779 or 2278750, true, t14.icon("pet", p160:GetAttribute("PetSpecies")))

		if v31("petAlert") then
			if v773 then
				v44("Rare Hatch", "You hatched a " .. v771 .. "!", "Success")
			elseif v48(p160:GetAttribute("PetGiant"), 0) > 0 then
				v44("Rare Hatch", "You hatched a " .. v771 .. "!", "Success")
			end
		end
	elseif v31("petAlert") then
		if v773 or v48(p160:GetAttribute("PetGiant"), 0) > 0 then
			v44("Rare Hatch", "You hatched a " .. v771 .. "!", "Success")
		end
	end

	if v337("autoEquipBest") then
		t54.equipBest(true)
	end
end
t54.req = 900000

do
	t54.shouldLock = function(p161)
		if p161:GetAttribute("Locked") == true then
			return false
		end

		local attribute = p161:GetAttribute("PetMutation")

		if v31("lockMutated") and type(attribute) == "string" and attribute ~= "" and attribute ~= "Normal" then
			return true
		end

		if v31("lockGiant") and v48(p161:GetAttribute("PetGiant"), 0) > 0 then
			return true
		end

		local attribute2 = p161:GetAttribute("PetTier")

		return type(t3.lockTiers) == "table" and attribute2 ~= nil and t3.lockTiers[attribute2] == true
	end
end

do
	t54.lock = function(p162)
		local t56 = {}

		for _, v in ipairs(p162) do
			local attribute = v:GetAttribute("PetId")

			if type(attribute) == "string" then
				table.insert(t56, attribute)
			end

			if #t56 >= 50 then
				break
			end
		end

		if #t56 == 0 then
			return 0
		end

		t54.req += 1
		t11.fire("Inventory", "lock", t54.req, {
			pets = t56,
			eggs = {},
			fruits = {}
		}, true)

		return #t56
	end
end

t54.autoLock = function(p163)
	if not p163 and not v31("lockMutated") and not v31("lockGiant") then
		if next(t3.lockTiers or {}) == nil then
			return 0
		end
	end

	if not p163 and v45("petLock", 8) then
		return 0
	end

	local t57 = {}

	for _, v in ipairs(t16.pets()) do
		if t54.shouldLock(v) then
			table.insert(t57, v)
		end
	end

	local v794 = t54.lock(t57)

	if v794 > 0 then
		t54.locked = (t54.locked or 0) + v794
		v44("Pets", "Locked " .. v794 .. " pet(s) so they can't be sold.", "Success")
	end

	return v794
end

do
	t54.text = function()
		local v795 = t16.pets()
		local n14 = 0
		local n15 = 0
		local v798
		local n16 = -1
		local t58 = {}

		for _, v in ipairs(v795) do
			if v:GetAttribute("Locked") == true then
				n14 += 1
			end

			n15 += v48(v:GetAttribute("PetIncome"), 0)

			local attribute = v:GetAttribute("PetTier")

			t58[attribute or "?"] = (t58[attribute or "?"] or 0) + 1

			local v804 = t54.tierIndex(attribute)

			if n16 < v804 then
				v798 = v
				n16 = v804
			end
		end

		local v805 = t11.cfg()
		local t59 = {}
		local Tiers = v805 and v805.Tiers or {}

		for _, Tier in ipairs(Tiers) do
			if t58[Tier] then
				table.insert(t59, Tier .. " " .. t58[Tier])
			end
		end

		return "Pets In Bag: " .. #v795 .. " / " .. t16.cap("Pets") .. "   Locked: " .. n14 .. "\nPets In Pen: " .. #t54.pen() .. " / " .. t54.penLimit() .. "   Total Income: $" .. v55(t15.income()) .. "/s" .. "\nBest Pet In Bag: " .. (v798 and t54.describe(v798) or "None") .. "\nBy Rarity: " .. (#t59 > 0 and table.concat(t59, ", ") or "None") .. "\nPets Hatched This Session: " .. t2.hatched .. "   Locked By Script: " .. (t54.locked or 0)
	end
end

do
	t54.pen = function()
		local PenPets = v47("PenPets")
		local v811 = type(PenPets) == "table" and PenPets

		v811 = v811 or v71(PenPets)

		local t60 = {}

		if type(v811) == "table" then
			for _, v in pairs(v811) do
				if type(v) == "table" then
					table.insert(t60, v)
				end
			end
		end

		table.sort(t60, function(p164, p165)
			return v48(p164.Income, 0) > v48(p165.Income, 0)
		end)

		return t60
	end
end

t54.penLimit = function()
	local PenLimit = v47("PenLimit")

	if type(PenLimit) == "number" then
		return PenLimit
	end

	local v816 = t11.cfg()

	return v48(tonumber(PenLimit), v48(v816 and v816.PenPetLimit, 5))
end

do
	t54.penName = function(p166)
		local v817 = tostring(p166.Mutation or "Normal")

		return (v817 ~= "Normal" and v817 ~= "" and v817 .. " " or "") .. tostring(p166.Tier or "") .. " " .. tostring(p166.Species or "Pet")
	end
end

do
	t54.penSummary = function(p167)
		local v818 = t54.pen()
		local n17 = 0

		for _, v in ipairs(v818) do
			n17 += v48(v.Income, 0)
		end

		local t61 = { "Pets In Pen: " .. #v818 .. " / " .. t54.penLimit() .. "   Pen Income: $" .. v55(n17) .. "/s" }

		for i, v in ipairs(v818) do
			if (p167 or 10) < i then
				table.insert(t61, "  ...and " .. #v818 - i + 1 .. " more")

				break
			end

			table.insert(t61, "  " .. i .. ". " .. t54.penName(v) .. "  $" .. v55(v48(v.Income, 0)) .. "/s")
		end

		return table.concat(t61, "\n"), v818
	end
end

t54.bagBest = function()
	local v825
	local n18 = -1

	for _, v in ipairs(t16.pets()) do
		local v829 = v48(v:GetAttribute("PetIncome"), 0)

		if n18 < v829 then
			v825 = v
			n18 = v829
		end
	end

	return v825, n18
end

do
	t54.upgradeText = function()
		local v830 = t54.pen()
		local v831 = v830[#v830]
		local v832, v833 = t54.bagBest()

		if not v831 then
			return "Your pen has no pets yet"
		end

		local v834 = "Weakest In Pen: " .. t54.penName(v831) .. "  $" .. v55(v48(v831.Income, 0)) .. "/s"

		if v832 then
			v834 ..= "\nBest In Bag: " .. t54.describe(v832) .. "  $" .. v55(v833) .. "/s"

			if v48(v831.Income, 0) < v833 and t54.penLimit() <= #v830 then
				v834 ..= "\nTip: your bag has a better pet, press Equip Best Pets"
			end
		end

		return v834
	end
end

do
	t54.takeWeakest = function()
		local v835 = t54.pen()
		local v836 = v835[#v835]

		if v836 and v836.Id then
			t11.fire("TakePet", v836.Id)
			v44("Pen", "Took " .. t54.penName(v836) .. " out of your pen.", "Success")

			return
		end

		v44("Pen", "No pets in your pen.", "Info")
	end
end

t54.readySeen = {}
t54.hatchWatch = function()
	if not v31("hatchAlert") then
		return
	end

	for _, v in ipairs(t12.readyInPen()) do
		local attribute = v:GetAttribute("EggId")

		if attribute and not t54.readySeen[attribute] then
			t54.readySeen[attribute] = true

			if t54.readyPrimed then
				v44("Pen", t12.name(v:GetAttribute("EggTier")) .. " is ready to hatch!", "Success")
			end
		end
	end

	t54.readyPrimed = true
end
t54.prime = function()
	for _, v in ipairs(t16.pets()) do
		t54.seen[v:GetAttribute("PetId")] = true
	end

	t54.primed = true
end

local t62

do
	t62 = {
		set = function(p168)
			local t63 = {}

			if type(p168) == "table" then
				for k, v in pairs(p168) do
					if type(k) == "number" then
						t63[v] = true
					elseif v then
						t63[k] = true
					end
				end
			elseif type(p168) == "string" then
				t63[p168] = true
			end

			return t63
		end,
		enabled = function()
			return v31("autoSell") or v31("fullFarm") and v31("sellInFarm")
		end,
		smart = function()
			return next(t3.sellTiers) == nil and v31("fullFarm") and v31("sellInFarm")
		end,
		bestTier = function()
			local n19 = 0

			for _, v in ipairs(t16.pets()) do
				n19 = math.max(n19, t54.tierIndex(v:GetAttribute("PetTier")))
			end

			local v849 = t15.plot()
			local Pets = v849 and v849:FindFirstChild("Pets")
			local children = Pets and Pets:GetChildren() or {}

			for _, child in ipairs(children) do
				n19 = math.max(n19, t54.tierIndex(child:GetAttribute("PetTier") or child:GetAttribute("Tier")))
			end

			return n19
		end,
		candidates = function()
			local t64 = {}

			if t62.smart() then
				local v855 = t62.bestTier() - 2

				for _, v in ipairs(t16.pets()) do
					local v858 = tostring(v:GetAttribute("PetMutation") or "Normal")

					if not (v:GetAttribute("Locked") == true or t54.robux(v)) then
						if v858 ~= "Normal" and v858 ~= "" then
							continue
						end

						if v48(v:GetAttribute("PetGiant"), 0) <= 0 and t54.tierIndex(v:GetAttribute("PetTier")) <= v855 then
							table.insert(t64, v)
						end
					end
				end

				return t64
			end

			for _, v in ipairs(t16.pets()) do
				local attribute = v:GetAttribute("PetTier")
				local v862 = v:GetAttribute("Locked") == true or t54.robux(v) or not t3.sellTiers[attribute]

				if not v862 then
					local ipairs_ = ipairs
					local parts = t54.parts
					local attribute2 = v:GetAttribute("PetMutation") or "Normal"

					for _, v2 in ipairs_(parts(attribute2)) do
						if t3.keepMuts[v2] then
							v862 = true
						end
					end
				end

				if not v862 and v31("keepGiant") and v48(v:GetAttribute("PetGiant"), 0) > 0 then
					v862 = true
				end

				if not v862 then
					table.insert(t64, v)
				end
			end

			return t64
		end,
		spot = function()
			local v868 = t11.lobby()
			local SellShop = v868 and v868:FindFirstChild("SellShop")
			local Pad = SellShop and SellShop:FindFirstChild("Pad")

			if Pad and Pad:IsA("BasePart") then
				return Pad.Position
			end

			return SellShop and SellShop:GetPivot().Position or Vector3.new(-66.1, 0, -18.2)
		end,
		due = function()
			if not t62.enabled() or v45("sellWait") then
				return false
			end

			return v48(t3.sellAbove, 0) < #t16.pets() and #t62.candidates() > 0
		end,
		run = function(p169)
			if not (next(t3.sellTiers) ~= nil or t62.smart()) then
				if p169 then
					v44("Sell", "Pick the rarities you want to sell first.", "Warning")
				end

				return false
			end

			t54.equipBest(true)
			task.wait(1)

			local v871 = t62.candidates()

			if #v871 == 0 then
				if p169 then
					v44("Sell", "Nothing to sell with your settings.", "Info")
				end

				t2.tried.sellWait = os.clock() + 30

				return false
			end

			local v872 = t62.spot()

			if not v872 then
				return false
			end

			t13.note = "Selling " .. #v871 .. " pets"
			t16.unequip()
			t22.to(v872, 5)
			task.wait(0.3)

			local t65 = {}

			for _, v in ipairs(v871) do
				table.insert(t65, v:GetAttribute("PetId"))
			end

			t11.fire("SellPets", t65)
			task.wait(1.2)

			local n20 = 0

			for _, v in ipairs(v871) do
				if v.Parent then
					n20 += 1
				end
			end

			t2.sold += #v871 - n20
			t2.tried.sellWait = os.clock() + 20

			return true
		end
	}
end

local t66 = {
	state = nil,
	log = {},
	readySig = nil,
	done = 0,
	remote = function()
		return t11.remote("Trade")
	end,
	name = function(p170)
		local playerByUserId = type(p170) == "number" and Players:GetPlayerByUserId(p170) or nil
		local DisplayName = playerByUserId and playerByUserId.DisplayName

		if not DisplayName then
			DisplayName = tostring(p170 or "?")
		end

		return DisplayName
	end,
	petIncome = function(p171)
		local v882 = t11.cfg()
		local ok, result = pcall(function()
			return v882.petIncome(p171.Tier, type(p171.Mutation) == "string" and p171.Mutation or "Normal", v48(p171.Giant, 0), p171.Species)
		end)
		local v885 = ok and type(result) == "number" and result or v48(p171.Income, 0)

		return v885
	end,
	side = function(p172)
		local v886 = type(p172) == "table" and p172
		local v887 = v886 or {}

		return v887.pets or {}, v887.eggs or {}, v887.fruits or {}, v48(v887.points, 0), v48(v887.chocolate, 0)
	end
}

do
	t66.income = function(p173)
		local v888 = t66.side(p173)
		local n21 = 0

		for _, v in ipairs(v888) do
			n21 += t66.petIncome(v)
		end

		return n21
	end
end

t66.sig = function(p174)
	local v892, v893, v894, v895, v896 = t66.side(p174)
	local t67 = {}

	for _, v in ipairs(v892) do
		table.insert(t67, "p" .. tostring(v.Id or v.Species) .. tostring(v.Mutation) .. tostring(v.Giant))
	end

	for _, v in ipairs(v893) do
		table.insert(t67, "e" .. tostring(v.Id or v.Tier) .. tostring(v.Mutation))
	end

	for _, v in ipairs(v894) do
		table.insert(t67, "f" .. tostring(v.Fruit) .. tostring(v.Mutation) .. tostring(v.Giant))
	end

	table.sort(t67)

	return table.concat(t67, "|") .. "|t" .. v895 .. "|c" .. v896
end

do
	t66.lines = function(p175)
		local v904, v905, v906, v907, v908 = t66.side(p175)
		local t68 = {}

		local function v910(p176)
			local Mutation = p176.Mutation

			return type(Mutation) == "string" and Mutation ~= "" and Mutation ~= "Normal" and Mutation .. " " or ""
		end
		local function v912(p177)
			return v48(p177.Giant, 0) > 0 and "Giant +" .. v48(p177.Giant, 0) .. "% " or ""
		end

		for _, v in ipairs(v904) do
			table.insert(t68, v912(v) .. v910(v) .. tostring(v.Tier or "") .. " " .. tostring(v.Species or "Pet") .. " ($" .. v55(t66.petIncome(v)) .. "/s)")
		end

		for _, v in ipairs(v905) do
			table.insert(t68, v912(v) .. v910(v) .. t12.name(v.Tier))
		end

		for _, v in ipairs(v906) do
			local insert = table.insert
			local v920 = t68
			local v921 = v912(v)

			insert(v920, v921 .. v910(v) .. tostring(v.Fruit or "Fruit") .. (v.XP and " (" .. v55(v48(v.XP, 0)) .. " XP)" or ""))
		end

		if v907 > 0 then
			table.insert(t68, v55(v907) .. " Time Points")
		end

		if v908 > 0 then
			table.insert(t68, v55(v908) .. " Chocolate")
		end

		return t68
	end
end

t66.text = function()
	local state = t66.state

	if not state then
		return "Not in a trade right now" .. (t66.lastReq and "\nLast Request From: " .. t66.name(t66.lastReq) or "") .. (t66.sendNote and "\nAuto Send: " .. t66.sendNote or "") .. "\nTrades Finished This Session: " .. t66.done
	end

	local v923 = t66.lines(state.mine)
	local v924 = t66.lines(state.theirs)
	local v925 = t66.income(state.mine)
	local v926 = t66.income(state.theirs)
	local v927 = v926 > v925 and "You get MORE pet income" or v926 < v925 and "You get LESS pet income" or "Same pet income"
	local v928 = t66.name(state.partner)
	local v929 = #v924
	local v930 = #v924 > 0 and table.concat(v924, ", ") or "Nothing yet"
	local v931 = #v923
	local v932 = #v923 > 0 and table.concat(v923, ", ") or "Nothing yet"
	local v933 = v55(v926)
	local v934 = v55(v925)
	local v935 = state.readyMine and "YES"

	return "Trading With: " .. v928 .. "\nThey Give (" .. v929 .. "): " .. v930 .. "\nYou Give (" .. v931 .. "): " .. v932 .. "\nPet Income: They $" .. v933 .. "/s  vs  You $" .. v934 .. "/s  (" .. v927 .. ")" .. "\nReady: You " .. (v935 or "no") .. "  |  Them " .. (state.readyTheirs and "YES" or "no") .. (state.countdown ~= nil and "\nTrade is finishing..." or "") .. "\nTrades Finished This Session: " .. t66.done
end

do
	t66.logText = function()
		if #t66.log == 0 then
			return "No trades finished this session"
		end

		return table.concat(t66.log, "\n")
	end
end

t66.blocked = {}

do
	t66.onRequest = function(p178)
		t66.lastReq = p178

		if t66.blocked[p178] then
			local v936 = t66.remote()

			if v936 then
				pcall(v936.FireServer, v936, "answer", p178, false)
			end

			return
		end

		local playerByUserId = type(p178) == "number" and Players:GetPlayerByUserId(p178) or nil
		local v938 = false

		if playerByUserId then
			local v939, v940 = t11.timed(3, LocalPlayer.IsFriendsWith, LocalPlayer, p178)

			v938 = v939 and v940 == true
		end

		local v941 = t66.remote()

		if not v941 then
			return
		end

		if v31("tradeDeclineAll") then
			pcall(v941.FireServer, v941, "answer", p178, false)
			v44("Trading", "Declined a trade request from " .. t66.name(p178) .. ".", "Info")

			return
		end

		if t3.tradeAccept == "Everyone" or t3.tradeAccept == "Friends Only" and v938 then
			pcall(v941.FireServer, v941, "answer", p178, true)
			v44("Trading", "Accepted a trade request from " .. t66.name(p178) .. ".", "Success")

			return
		end

		if v31("tradeFriendsOnly") and not v938 then
			pcall(v941.FireServer, v941, "answer", p178, false)
			v44("Trading", "Declined " .. t66.name(p178) .. " (not your friend).", "Info")

			return
		end

		if v31("tradeNotify") then
			v44("Trade Request", t66.name(p178) .. " wants to trade with you.", "Info")
		end
	end
end

do
	t66.onState = function(p179)
		if type(p179) ~= "table" then
			return
		end

		local state = t66.state

		if not state or state.partner ~= p179.partner then
			t66.startedAt = os.clock()
			t66.theirLast = nil

			if v31("tradeAutoFill") or v31("tradeAutoCurrency") then
				task.delay(0.6, t66.autoFill)
			end
		end

		t66.state = p179

		local v943 = t66.sig(p179.theirs)

		if v31("tradeChangeNote") and t66.theirLast and t66.theirLast ~= v943 then
			v44("Trading", t66.name(p179.partner) .. " changed their offer.", "Info")
		end

		t66.theirLast = v943

		if p179.countdown ~= nil then
			t66.finishing = {
				mine = t66.lines(p179.mine),
				theirs = t66.lines(p179.theirs),
				partner = p179.partner
			}
		end

		local v944 = t66.remote()
		local v945 = t66.sig(p179.theirs)

		if not p179.readyMine then
			t66.readySig = nil
		elseif t66.readySig == nil then
			t66.readySig = v945
		elseif v31("tradeAntiScam") and t66.readySig ~= v945 then
			if v944 then
				pcall(v944.FireServer, v944, "ready", false)
				t66.readySig = nil
				v44("Anti-Scam", t66.name(p179.partner) .. " changed their offer after you were ready, so you are not ready anymore.", "Warning")

				return
			end
		end

		if v31("tradeAutoReady") and v944 and not p179.readyMine and p179.countdown == nil then
			local v946, v947, v948, v949, v950 = t66.side(p179.mine)
			local v951 = t66.side(p179.theirs)
			local v952 = t66.income(p179.mine)
			local v953 = t66.income(p179.theirs)

			if #v947 == 0 and #v948 == 0 and v949 == 0 and v950 == 0 and #v951 > 0 and #v946 > 0 and v952 * (1 + v48(t3.tradeMargin, 10) / 100) <= v953 and not v45("tradeReady", 2) then
				pcall(v944.FireServer, v944, "ready", true, {
					points = v949,
					chocolate = v950
				})
				v44("Trading", "Their pets make more than yours, you are now ready.", "Success")
			end
		end
	end
end

do
	t66.onClosed = function()
		local finishing = t66.finishing

		if finishing then
			t66.done += 1
			table.insert(t66.log, 1, "With " .. t66.name(finishing.partner) .. ": got " .. (#finishing.theirs > 0 and table.concat(finishing.theirs, ", ") or "nothing") .. " / gave " .. (#finishing.mine > 0 and table.concat(finishing.mine, ", ") or "nothing"))

			while #t66.log > 5 do
				table.remove(t66.log)
			end

			if v31("hookTrade") then
				local enqueue = t14.enqueue
				local s4 = "Trade Finished"
				local v957 = t66.name(finishing.partner)
				local v958 = #finishing.theirs > 0 and table.concat(finishing.theirs, ", ") or "nothing"
				local v959 = #finishing.mine > 0

				enqueue(s4, "**Partner:** " .. v957 .. "\n**Got:** " .. v958 .. "\n**Gave:** " .. (v959 and table.concat(finishing.mine, ", ") or "nothing"), 3900150, false)
			end
		end

		t66.state = nil
		t66.finishing = nil
		t66.readySig = nil
		t66.startedAt = nil
	end
end

t66.FILL = {
	"My Weakest Pets",
	"My Duplicate Pets",
	"My Pets Of The Picked Rarity",
	"My Pets With The Picked Mutation",
	"My Eggs",
	"My Secured Fruit"
}
t66.FILL_KIND = {
	"weak",
	"dupes",
	"rarity",
	"mutation",
	"eggs",
	"fruit"
}

do
	t66.autoFill = function()
		if not t66.state then
			return
		end

		local v960 = t66.current()
		local n22 = 0

		if v31("tradeAutoFill") then
			for i, v in ipairs(t66.FILL) do
				if t3.tradeFill[v] then
					local _, v965 = t66.add(t66.FILL_KIND[i], v960)

					n22 += v965 or 0
				end
			end
		end

		if v31("tradeAutoCurrency") then
			t66.add("currency", v960)
		end

		if n22 > 0 or v31("tradeAutoCurrency") then
			t66.fire("offer", v960)
			v44("Trading", "Filled your offer automatically (" .. n22 .. " item(s)).", "Success")
		end
	end
end

t66.sentTo = {}
t66.autoSendStep = function()
	if not v31("tradeAutoSend") and not v31("tradeAutoAll") then
		t66.sendNote = nil

		return
	end

	if t66.state then
		t66.sendNote = "In a trade"

		return
	end

	if t13.active() then
		t66.sendNote = "Waiting: turn off the auto farm so it can walk to players"

		return
	end

	if t15.carrying() then
		t66.sendNote = "Waiting: you are carrying fruit"

		return
	end

	if v45("tradeAutoSend", 12) then
		return
	end

	local tradePlayer

	if v31("tradeAutoSend") then
		tradePlayer = t3.tradePlayer and t66.playerId(t3.tradePlayer)

		if not tradePlayer then
			t66.sendNote = "No player to send a request to right now"

			return
		end
	else
		local UserId

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer and not t66.blocked[player.UserId] and t66.canTradeWith(player) then
				local v970 = t66.sentTo[player.UserId] or 0

				if os.clock() - v970 > 60 then
					if UserId then
						if not (v970 < (t66.sentTo[UserId] or 0)) then
							continue
						end
					end

					UserId = player.UserId
				end
			end
		end

		tradePlayer = UserId

		if not tradePlayer then
			t66.sendNote = "No player to send a request to right now"

			return
		end
	end

	t66.sentTo[tradePlayer] = os.clock()
	t66.sendNote = "Sending a request to " .. t66.name(tradePlayer)
	t66.goRequest(tradePlayer, true)
end
t66.timeoutStep = function()
	local v971 = v48(t3.tradeTimeout, 0)

	if v971 > 0 then
		if t66.state and t66.startedAt and t66.state.countdown == nil and v971 * 60 < os.clock() - t66.startedAt then
			t66.startedAt = os.clock()
			t66.fire("cancel")
			v44("Trading", "Cancelled the trade, it took too long.", "Info")
		end
	end
end

do
	t66.canTradeWith = function(p180)
		local HumanoidRootPart = p180 and p180.Character and p180.Character:FindFirstChild("HumanoidRootPart")

		if not HumanoidRootPart then
			return false, "That player has no character right now."
		end

		local ok, result = pcall(function()
			return t11.mod("Zones").isPvP(HumanoidRootPart.Position)
		end)

		if ok and result then
			return false, "That player is in the forest, the game only allows trades outside it."
		end

		if p180:GetAttribute("CarriedFruit") ~= nil then
			return false, "That player is carrying fruit right now."
		end

		if p180:GetAttribute("TutorialStep") == nil then
			return true
		end

		return false, "That player is still in the tutorial."
	end
end

do
	t66.goRequest = function(p181, p182)
		local playerByUserId = p181 and Players:GetPlayerByUserId(p181)

		if not playerByUserId then
			if not p182 then
				v44("Trading", "That player left.", "Warning")
			end

			return
		end

		local v976, v977 = t66.canTradeWith(playerByUserId)

		if not v976 then
			if not p182 then
				v44("Trading", v977, "Warning")
			end

			return
		end

		if t15.carrying() then
			v44("Trading", "You can't trade while carrying fruit.", "Warning")

			return
		end

		if t13.active() then
			v44("Trading", "Turn off the auto farm first, it's moving you too.", "Warning")

			return
		end

		local v978 = t11.scfg()
		local v979 = v48(v978 and v978.Trade and v978.Trade.PromptDistance, 12) - 4

		v44("Trading", "Going to " .. playerByUserId.DisplayName .. "...", "Info")

		local now = os.clock()

		while os.clock() - now < 25 do
			local HumanoidRootPart = playerByUserId.Character and playerByUserId.Character:FindFirstChild("HumanoidRootPart")
			local v982 = v60()

			if not HumanoidRootPart or not v982 then
				break
			end

			if (HumanoidRootPart.Position - v982.Position).Magnitude <= v979 then
				t66.fire("request", p181)
				v44("Trading", "Sent a trade request to " .. playerByUserId.DisplayName .. ".", "Success")

				return
			end

			t22.to(HumanoidRootPart.Position + (v982.Position - HumanoidRootPart.Position).Unit * 4, v979 - 1)
			task.wait(0.2)
		end

		v44("Trading", "Couldn't get close enough to " .. playerByUserId.DisplayName .. ".", "Warning")
	end
end

task.spawn(function()
	local v983

	for i = 1, 30 do
		v983 = t66.remote()

		if v983 then
			break
		end

		task.wait(2)
	end

	if v983 and v983:IsA("RemoteEvent") then
		v34(v983.OnClientEvent, function(p183, p184, p185)
			if p183 == "state" then
				t66.onState(p184)
			elseif p183 == "requested" then
				t66.onRequest(p184, p185)
			elseif p183 == "closed" then
				t66.onClosed()
			end
		end)
	end
end)
t66.fire = function(...)
	local v985 = t66.remote()

	if v985 then
		return (pcall(v985.FireServer, v985, ...))
	end

	v44("Trading", "Trading isn't available right now.", "Warning")

	return false
end
t66.current = function()
	local state = t66.state
	local v987, v988, v989, v990, v991 = t66.side(state and state.mine)
	local t69 = {
		pets = {},
		eggs = {},
		fruits = {},
		points = v990,
		chocolate = v991
	}

	for _, v in ipairs(v987) do
		table.insert(t69.pets, v.Id)
	end

	for _, v in ipairs(v988) do
		table.insert(t69.eggs, v.Id)
	end

	for _, v in ipairs(v989) do
		if v.Tool then
			table.insert(t69.fruits, v.Tool)
		end
	end

	return t69
end
t66.count = function(p186)
	return #p186.pets + #p186.eggs + #p186.fruits
end

do
	t66.max = function()
		local v999 = t11.scfg()

		return v48(v999 and v999.Trade and v999.Trade.MaxItems, 8)
	end
end

do
	t66.add = function(p187, p188)
		if not t66.state then
			if not p188 then
				v44("Trading", "Start a trade first.", "Warning")
			end

			return
		end

		local v1000 = p188 or t66.current()
		local n23 = 0

		local function v1002()
			return t66.count(v1000) < t66.max()
		end

		if p187 == "weak" or p187 == "rarity" then
			local t70 = {}

			for _, v in ipairs(t16.pets()) do
				local attribute = v:GetAttribute("PetId")
				local v1007 = v:GetAttribute("Locked") ~= true and not t54.robux(v) and v:GetAttribute("PetMutation") ~= "Gingerbread" and not table.find(v1000.pets, attribute)

				if v1007 and p187 == "rarity" then
					v1007 = t3.tradeRarity ~= nil and v:GetAttribute("PetTier") == t3.tradeRarity
				end

				if v1007 then
					table.insert(t70, v)
				end
			end

			table.sort(t70, function(p189, p190)
				return v48(p189:GetAttribute("PetIncome"), 0) < v48(p190:GetAttribute("PetIncome"), 0)
			end)

			for _, v in ipairs(t70) do
				if not v1002() then
					break
				end

				table.insert(v1000.pets, v:GetAttribute("PetId"))
				n23 += 1
			end
		elseif p187 == "dupes" then
			local t71 = {}

			for _, v in ipairs(t16.pets()) do
				if v:GetAttribute("Locked") ~= true then
					if not t54.robux(v) and v:GetAttribute("PetMutation") ~= "Gingerbread" then
						local v1013 = tostring(v:GetAttribute("PetSpecies")) .. "|" .. tostring(v:GetAttribute("PetTier")) .. "|" .. tostring(v:GetAttribute("PetMutation"))

						t71[v1013] = t71[v1013] or {}
						table.insert(t71[v1013], v)
					end
				end
			end

			for _, v in pairs(t71) do
				table.sort(v, function(p191, p192)
					return v48(p191:GetAttribute("PetIncome"), 0) > v48(p192:GetAttribute("PetIncome"), 0)
				end)

				for i = 2, #v do
					local attribute = v[i]:GetAttribute("PetId")

					if v1002() and not table.find(v1000.pets, attribute) then
						table.insert(v1000.pets, attribute)
						n23 += 1
					end
				end
			end
		elseif p187 == "mutation" then
			for _, v in ipairs(t16.pets()) do
				local attribute = v:GetAttribute("PetId")
				local attribute2 = v:GetAttribute("PetMutation")

				if v1002() then
					if t3.tradeMut and type(attribute2) == "string" and attribute2:find(t3.tradeMut, 1, true) and v:GetAttribute("Locked") ~= true and not t54.robux(v) and not table.find(v1000.pets, attribute) then
						table.insert(v1000.pets, attribute)
						n23 += 1
					end
				end
			end
		elseif p187 == "eggs" then
			for _, v in ipairs(t16.eggs()) do
				local attribute = v:GetAttribute("EggId")

				if v1002() and not (v:GetAttribute("Locked") == true or t54.robux(v)) then
					if not (v:GetAttribute("EggTier") == "Gingerbread" or v:GetAttribute("EggTier") == "Primal" or table.find(v1000.eggs, attribute)) then
						table.insert(v1000.eggs, attribute)
						n23 += 1
					end
				end
			end
		elseif p187 == "fruit" then
			for _, v in ipairs(t16.fruits()) do
				if v1002() and v:GetAttribute("Secured") == true and v:GetAttribute("Locked") ~= true and not t12.isChestnut(v) and not table.find(v1000.fruits, v) then
					table.insert(v1000.fruits, v)
					n23 += 1
				end
			end
		elseif p187 == "clear" then
			v1000 = {
				pets = {},
				eggs = {},
				fruits = {},
				points = 0,
				chocolate = 0
			}
		elseif p187 == "currency" then
			v1000.points = math.max(math.floor(v48(t3.tradePoints, 0)), 0)
			v1000.chocolate = math.max(math.floor(v48(t3.tradeChoc, 0)), 0)
		end

		if p188 then
			return v1000, n23
		end

		t66.fire("offer", v1000)

		if p187 == "clear" then
			v44("Trading", "Cleared your offer.", "Info")
		elseif p187 == "currency" then
			v44("Trading", "Set your Time Points and Chocolate.", "Info")
		else
			v44("Trading", n23 > 0 and "Added " .. n23 .. " item(s) to your offer." or "Nothing to add (offer full or no matching items).", n23 > 0 and "Success" or "Info")
		end
	end
end

do
	t66.ready = function(p193)
		local state = t66.state

		if not state then
			v44("Trading", "Start a trade first.", "Warning")

			return
		end

		local _, _, _, v1031, v1032 = t66.side(state.mine)

		if p193 then
			t66.fire("ready", true, {
				points = v1031,
				chocolate = v1032
			})
		else
			t66.fire("ready", false)
		end
	end
end

t66.playerId = function(p194)
	for _, player in ipairs(Players:GetPlayers()) do
		if player == LocalPlayer then
			continue
		end

		if player.DisplayName .. " (@" .. player.Name .. ")" == p194 then
			return player.UserId
		end
	end

	return nil
end

do
	t66.players = function()
		local t72 = {}

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer then
				table.insert(t72, player.DisplayName .. " (@" .. player.Name .. ")")
			end
		end

		table.sort(t72)

		return #t72 > 0 and t72 or { "No other players" }
	end
end

local t73 = {
	since = nil,
	parts = function()
		local v1039 = t15.plot()
		local Base = v1039 and v1039:FindFirstChild("Base")
		local Training = Base and Base:FindFirstChild("Training")

		return Training, Training and Training:FindFirstChild("TrainingSpot"), Training and Training:FindFirstChild("TrainingLog")
	end
}

do
	t73.spot = function()
		local _, v1043, v1044 = t73.parts()

		if v1043 and v1043:IsA("BasePart") then
			return v1043.Position, v1044
		end

		if v1044 and v1044:IsA("Model") then
			return v1044:GetPivot().Position + Vector3.new(4, 0, 0), v1044
		end

		local BaseLayout = t11.mod("BaseLayout", true)
		local v1046 = t15.frame()

		if BaseLayout and v1046 then
			local ok, result = pcall(BaseLayout.trainingCFrame, v1046)

			if ok and result then
				return result.Position, nil
			end
		end

		return nil, nil
	end
end

do
	t73.step = function()
		t11.stage("training")

		local v1049, v1050 = t73.spot()
		local v1051 = t16.axe()

		if not v1049 or not v1051 then
			t13.note = v1049 and "No axe in your inventory" or "Can't find your training log"

			return false
		end

		t13.note = "Training Strength (" .. v55(t15.force()) .. ")"

		if t73.why then
			t13.note ..= " - " .. t73.why
		end

		if (v337("autoPotion") or t73.has(6)) and t73.boostLeft() <= 2 and #t73.potions() > 0 then
			t73.drink(false)
		end

		if not t22.nearFlat(v1049, 4) then
			t11.stage("training: going to log")
			t22.stream(v1049, 2)

			if not t22.to(v1049, 2) and not t22.nearFlat(v1049, 6) then
				t73.miss = (t73.miss or 0) + 1

				if t73.miss >= 2 and not t15.inBase() and not v45("trainTravel", 6) then
					t11.fire("Travel", "Base")
					t21.waitUntil(function()
						return t15.inBase()
					end, 3)
				end

				t13.note = "Going to your training log"

				return false
			end

			t73.miss = 0

			local _, v1053 = t73.spot()

			v1050 = v1053
			t11.stage("training")
		end

		if t16.held() ~= v1051 then
			t16.equip(v1051)
		end

		if v1050 then
			t22.face(v1050:GetPivot().Position)
		end

		t73.since = t73.since or os.clock()

		if v47("Training") ~= true and os.clock() - t73.since > 3 then
			if os.clock() - (t73.lastClick or 0) > 1 then
				t73.lastClick = os.clock()
				pcall(function()
					v1051:Activate()
				end)
			end
		end

		task.wait(0.4)

		return true
	end
end

do
	t73.reset = function()
		t73.since = nil
	end
end

t73.drunk = 0

do
	t73.boostLeft = function()
		local TrainBoostEnds = v47("TrainBoostEnds")

		return type(TrainBoostEnds) == "number" and math.max(TrainBoostEnds - v67(), 0) or 0
	end
end

do
	t73.potionInfo = function(p195)
		local ok, result = pcall(function()
			return t11.mod("Potions", true)
		end)
		local attribute = p195:GetAttribute("Potion")
		local v1058 = ok and type(result) == "table"

		v1058 = v1058 and result.byKey and result.byKey[attribute] or nil

		return v1058
	end
end

t73.potions = function()
	local t74 = {}

	for _, v in ipairs(t16.tools()) do
		if v:GetAttribute("Potion") ~= nil then
			table.insert(t74, v)
		end
	end

	table.sort(t74, function(p196, p197)
		local v1062 = t73.potionInfo(p196)
		local v1063 = t73.potionInfo(p197)

		return v48(v1062 and v1062.Seconds, 0) > v48(v1063 and v1063.Seconds, 0)
	end)

	return t74
end
t73.drink = function(p198)
	if not p198 and t73.boostLeft() > 2 then
		return false
	end

	local v1064 = t73.potions()[1]

	if not v1064 then
		if p198 then
			v44("Potions", "You don't have any strength potions.", "Warning")
		end

		return false
	end

	if not p198 and v45("potion", 8) then
		return false
	end

	local v1065 = t73.boostLeft()

	if not t16.equip(v1064) then
		return false
	end

	task.wait(0.2)
	pcall(function()
		v1064:Activate()
	end)

	local now = os.clock()

	while os.clock() - now < 2 and t73.boostLeft() <= v1065 + 1 do
		task.wait(0.1)
	end

	if not (v1065 + 1 < t73.boostLeft()) then
		return false
	end

	t73.drunk += 1

	local v1067 = t73.potionInfo(v1064)

	v44("Potions", "Drank a " .. tostring(v1067 and v1067.Name or "strength potion") .. ".", "Success")

	return true
end
t73.CONDS = {
	"Trees Are Resetting Or None Are Left",
	"I'm Too Weak For The Next Zone",
	"My Fruit Bag Is Full",
	"My Eggs Don't Need Any Fruit",
	"A 2x Strength Boost Is Running",
	"I Have Strength Potions (Drinks Them)",
	"My Zone Is Crowded (3+ Other Players)",
	"On A Timer (Set The Minutes Below)"
}

do
	t73.has = function(p199)
		local v1068 = type(t3.trainWhen) == "table"

		return v1068 and t3.trainWhen[t73.CONDS[p199]] == true
	end
end

do
	local function crowded()
		local v1070 = t34.center(t34.target())

		if not v1070 then
			return false
		end

		local n24 = 0

		for _, player in ipairs(Players:GetPlayers()) do
			local HumanoidRootPart = player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart")

			if HumanoidRootPart and v66(HumanoidRootPart.Position - v1070).Magnitude < 45 then
				n24 += 1
			end
		end

		return n24 >= 3
	end

	t73.crowded = crowded
end

t73.forced = function(p200)
	if v47("TutorialStep") ~= nil then
		return nil
	end

	if t73.has(2) and t13.weakForNext() then
		return "too weak for the next zone"
	end

	if t73.has(3) and p200 then
		return "fruit bag is full"
	end

	if t73.has(4) and #t12.incubators() > 0 and #t12.feedable() == 0 then
		return "eggs don't need fruit"
	end

	if t73.has(5) and t73.boostLeft() > 0 then
		return "2x boost is running"
	end

	if t73.has(6) and #t73.potions() > 0 then
		return "drinking strength potions"
	end

	if t73.has(7) and t73.crowded() then
		return "zone is crowded"
	end

	if t73.has(8) and t29.training() then
		return "timer says train"
	end

	return nil
end

do
	t73.text = function()
		local v1075 = t34.best() + 1
		local v1076 = v1075 <= t34.count() and v55(t34.req(v1075)) .. " for " .. t34.label(v1075) or "You can chop every zone"
		local t75 = {}

		for _, cond in ipairs(t73.CONDS) do
			if t3.trainWhen[cond] then
				table.insert(t75, cond)
			end
		end

		return "Strength: " .. v55(t15.force()) .. "   Training Now: " .. (v47("Training") == true and "Yes" or "No") .. "\nNext Zone Needs: " .. v1076 .. "\nSwitches To Training When: " .. (#t75 > 0 and table.concat(t75, ", ") or "Nothing picked") .. (t73.why and "\nTraining Because: " .. t73.why or "") .. (t73.has(8) and "\nTimer: " .. t29.text() or "")
	end
end

do
	t73.boostText = function()
		local v1080 = t73.boostLeft()
		local n25 = 0

		for _, v in ipairs(t73.potions()) do
			local v1084 = v48

			n25 += math.max(v48(v:GetAttribute("Count"), v1084(v:GetAttribute("Amount"), 1)), 1)
		end

		local AdBoostEnds = v47("AdBoostEnds")
		local v1086 = type(AdBoostEnds) == "number" and math.max(AdBoostEnds - v67(), 0) or 0

		return "Strength Boost: " .. (v1080 > 0 and v48(v47("TrainBoost"), 2) .. "x, " .. v50(v1080) .. " left" or "None") .. "\n2x Strength Offer: " .. (v1086 > 0 and "Active, " .. v50(v1086) .. " left" or t32.note) .. "\nPotions In My Bag: " .. n25 .. "   Drank This Session: " .. t73.drunk
	end
end

t32 = {
	next = 0,
	off = false,
	busy = false,
	got = 0,
	note = "Not Active",
	running = function()
		local AdBoostEnds = v47("AdBoostEnds")

		return type(AdBoostEnds) == "number" and v67() < AdBoostEnds
	end
}

do
	t32.step = function()
		if not v31("autoAdBoost") then
			t32.note = "Not Active"

			return
		end

		if t32.off then
			t32.note = "The game turned this offer off for you"

			return
		end

		if t32.busy then
			return
		end

		if t32.running() then
			return
		end

		if os.clock() < t32.next then
			t32.note = "Trying again in " .. v50(t32.next - os.clock())

			return
		end

		if v47("TutorialStep") ~= nil or v47("CarriedFruit") ~= nil then
			return
		end

		local AdBoost = t11.remote("AdBoost")

		if not AdBoost or not AdBoost:IsA("RemoteFunction") then
			t32.note = "Not in this game version"

			return
		end

		local function v1089()
			return game:GetService("AdService"):GetAdAvailabilityNowAsync(Enum.AdFormat.RewardedVideo).AdAvailabilityResult
		end

		local ok, result = pcall(v1089)

		if not ok or result ~= Enum.AdAvailabilityResult.IsAvailable then
			t32.next = os.clock() + 120
			t32.note = "Roblox has no offer for you right now"

			return
		end

		t32.busy = true
		t32.note = "Accepting the 2x offer..."

		local token = {}

		t32.token = token
		task.delay(120, function()
			if t32.token == token then
				t32.busy = false
			end
		end)
		task.spawn(function()
			pcall(AdBoost.InvokeServer, AdBoost, "shown")
			task.wait(1)

			local ok2, result2 = pcall(AdBoost.InvokeServer, AdBoost, "watch")

			if t32.token ~= token then
				return
			end

			t32.busy = false

			local v1095 = ok2 and type(result2) == "string" and result2 or "NoAd"

			if v1095 == "Done" then
				t32.got += 1
				t32.next = os.clock() + 30
				v44("2x Strength", "Got 2x Strength for 10 minutes!", "Success")
			elseif v1095 == "Off" then
				t32.off = true
			elseif v1095 == "NoAd" then
				t32.next = os.clock() + 120
				t32.note = "No offer right now"
			else
				t32.next = os.clock() + 900
				t32.note = "Offer skipped"
			end
		end)
	end
end

local t76

do
	t76 = {
		cd = {},
		signs = function()
			local t77 = {}

			for _, v in ipairs(CollectionService:GetTagged("IncubatorSign")) do
				if v:GetAttribute("OwnerUserId") == LocalPlayer.UserId then
					table.insert(t77, v)
				end
			end

			if #t77 == 0 then
				local v1100 = t15.plot()

				if v1100 then
					for _, descendant in ipairs(v1100:GetDescendants()) do
						if descendant:IsA("Model") and descendant:GetAttribute("Price") ~= nil and descendant:GetAttribute("OwnerUserId") == LocalPlayer.UserId and descendant:FindFirstChild("Board") and descendant.Parent and descendant.Parent.Name ~= "Garden" then
							table.insert(t77, descendant)
						end
					end
				end
			end

			table.sort(t77, function(p201, p202)
				return v48(p201:GetAttribute("Price"), math.huge) < v48(p202:GetAttribute("Price"), math.huge)
			end)

			return t77
		end,
		kind = function(p203)
			local attribute = p203:GetAttribute("Kind")

			if attribute == "Pen" or attribute == "Training" then
				return attribute
			end

			return "Incubator"
		end,
		allowed = function(p204)
			if p204 == "Pen" then
				return v337("autoPen")
			end

			if p204 == "Training" then
				return v337("autoTrainUp")
			end

			return v337("autoIncubators")
		end
	}
end

do
	t76.buy = function(p205)
		local v1104 = t76.kind(p205)

		if v1104 == "Pen" then
			return t11.fire("UpgradePen")
		end

		if v1104 == "Training" then
			return t11.fire("TrainUpgrade")
		end

		return t11.fire("UpgradeIncubator", p205:GetAttribute("Slot"))
	end
end

t76.step = function(p206)
	for _, v in ipairs(t76.signs()) do
		local v1107 = t76.kind(v)
		local attribute = v:GetAttribute("Price")

		if (p206 or t76.allowed(v1107)) and type(attribute) == "number" and attribute >= 0 then
			local v1109 = t15.cash() - attribute

			if v48(t3.keepCash, 0) <= v1109 then
				local fullName = v:GetFullName()

				if not t76.cd[fullName] or not (os.clock() < t76.cd[fullName]) then
					t76.cd[fullName] = os.clock() + 8

					if t76.buy(v) then
						t2.upgrades += 1
						task.wait(0.4)
					end
				end
			end
		end
	end
end
t76.axe = function()
	local v1111 = t11.cfg()
	local List = v1111 and v1111.Axes and v1111.Axes.List

	if not List then
		return
	end

	local v1113 = math.floor(v48(v47("AxeLevel"), 0))
	local v1114 = List[v1113 + 1]

	if v1114 then
		local v1115 = t15.points()

		if v48(v1114.Price, math.huge) <= v1115 and not v45("axeBuy", 3) then
			local AxeShop, v1117, v1118 = t11.invoke("AxeShop", "Buy", v1113 + 1)

			if AxeShop and v1117 == true then
				t2.bought += 1
				v44("Axe Shop", "Bought the " .. tostring(v1114.Name) .. ".", "Success")
				task.wait(0.5)
				t11.invoke("AxeShop", "Equip", v1113 + 1)
			else
				t2.tried.errAxe = os.clock() + 300

				if not v45("axeFailNote", 300) then
					v44("Axe Shop", "Couldn't buy the next axe" .. (v1118 and " (" .. tostring(v1118) .. ")" or "") .. ", trying again in 5 minutes.", "Warning")
				end
			end
		end
	end
end

do
	t76.bestAxe = function()
		local v1119 = math.floor(v48(v47("AxeLevel"), 0))
		local AxeSpecial = v47("AxeSpecial")

		if v1119 < 1 or type(AxeSpecial) == "string" and AxeSpecial ~= "" then
			return
		end

		if math.floor(v48(v47("AxeSkin"), 0)) < v1119 and not v45("axeEquip", 15) then
			t11.invoke("AxeShop", "Equip", v1119)
		end
	end
end

t76.bestSkin = function()
	local v1121 = t11.cfg()
	local HatchBonus = v1121 and v1121.BaseSkins and v1121.BaseSkins.HatchBonus

	if not HatchBonus then
		return
	end

	local v1123
	local n26 = -1

	for k in pairs(v74(v71(v47("BaseSkinsUnlocked")))) do
		local v1126 = v48(HatchBonus[k], -1)

		if n26 < v1126 then
			v1123 = k
			n26 = v1126
		end
	end

	local BaseSkin = v47("BaseSkin")

	if v1123 and BaseSkin ~= v1123 and v48(HatchBonus[BaseSkin], -1) < n26 and not v45("skin", 15) then
		t11.fire("BaseSkin", "Wear", v1123)
	end
end

do
	t76.gardenSigns = function()
		local t78 = {}
		local v1129 = t15.plot()
		local Base = v1129 and v1129:FindFirstChild("Base")
		local Garden = Base and Base:FindFirstChild("Garden")

		if not Garden then
			return t78
		end

		for _, child in ipairs(Garden:GetChildren()) do
			if child:IsA("Model") and child:GetAttribute("Price") ~= nil and child:GetAttribute("Locked") ~= true then
				table.insert(t78, child)
			end
		end

		table.sort(t78, function(p207, p208)
			return v48(p207:GetAttribute("Price"), math.huge) < v48(p208:GetAttribute("Price"), math.huge)
		end)

		return t78
	end
end

t76.garden = function()
	local v1134 = t11.folder()

	if v1134 and v1134:GetAttribute("GardenOn") == false then
		return
	end

	for _, v in ipairs(t76.gardenSigns()) do
		local v1137 = v48(v:GetAttribute("Price"), math.huge)

		if v1137 >= 0 and v1137 <= t15.points() and not v45("garden" .. v.Name, 6) then
			local v1138 = math.floor(v48(v:GetAttribute("Level"), 0)) + 1
			local v1139 = v:GetAttribute("Unlock") == true
			local attribute = v:GetAttribute("Kind")
			local invoke = t11.invoke
			local s5 = "Garden"

			invoke(s5, "HoldBegin", v1139 and "Unlock" or attribute, v1138)
			task.wait(1.1)

			local v1143 = t11.invoke(s5, v1139 and "Unlock" or "Upgrade", attribute, v1138)

			if v1143 then
				t2.upgrades += 1
			end

			return
		end
	end
end

local t79

do
	t79 = {
		mountsOnSale = function()
			local v1146 = t11.lobby()
			local MountShop = v1146 and v1146:FindFirstChild("MountShop")
			local Mounts = t11.mod("Mounts")
			local v1149 = v67()

			for _, v in ipairs({
				MountShop,
				t11.remote("MountShop")
			}) do
				if v then
					local attribute = v:GetAttribute("OnSale")
					local attribute2 = v:GetAttribute("NextChangeAt")

					if type(attribute) ~= "string" or type(attribute2) == "number" and not (v1149 < attribute2) then
						continue
					end

					local t80 = {}

					for match in attribute:gmatch("[^,]+") do
						if Mounts and Mounts.byKey and Mounts.byKey[match] then
							table.insert(t80, match)
						end
					end

					if not (#t80 > 0) then
						continue
					end

					return t80
				end
			end

			local ok, result = pcall(function()
				return Mounts.currentShopSet(v1149)
			end)
			local v1158 = ok and type(result) == "table" and result or {}

			return v1158
		end,
		mountsOwned = function()
			return v74(v47("MountsOwned"))
		end
	}
end

do
	t79.bestMountToBuy = function()
		local Mounts = t11.mod("Mounts")

		if not Mounts or not Mounts.byKey then
			return nil
		end

		local v1160 = t79.mountsOwned()
		local v1161

		for _, v in ipairs(t79.mountsOnSale()) do
			local v1164 = Mounts.byKey[v]

			if v1164 and not v1160[v] and type(v1164.Price) == "number" then
				local v1165 = t15.cash() - v1164.Price

				if v48(t3.keepCash, 0) <= v1165 then
					if v1161 then
						local v1166 = v48(v1164.Bonus, 0)

						if not (v48(v1161.Bonus, 0) < v1166) then
							continue
						end
					end

					v1161 = v1164
				end
			end
		end

		return v1161
	end
end

t79.bestMountOwned = function()
	local Mounts = t11.mod("Mounts")

	if not Mounts or not Mounts.byKey then
		return nil
	end

	local v1168

	for k in pairs(t79.mountsOwned()) do
		local v1170 = Mounts.byKey[k]

		if v1170 then
			if v1168 then
				local v1171 = v48(v1170.Bonus, 0)

				if not (v48(v1168.Bonus, 0) < v1171) then
					continue
				end
			end

			v1168 = v1170
		end
	end

	return v1168
end

do
	t79.trailsOwned = function()
		return v74(v71(v47("Trails")) or v47("Trails"))
	end
end

t79.trailList = function()
	local v1172 = t11.scfg()

	return v1172 and type(v1172.Trails) == "table" and v1172.Trails or {}
end
t79.bestTrailToBuy = function()
	local v1173 = t79.trailsOwned()
	local v1174

	for _, v in ipairs(t79.trailList()) do
		if not v1173[v.Key] and type(v.Price) == "number" then
			local v1177 = t15.cash() - v.Price

			if v48(t3.keepCash, 0) <= v1177 then
				if v1174 then
					local v1178 = v48(v.Boost, 0)

					if not (v48(v1174.Boost, 0) < v1178) then
						continue
					end
				end

				v1174 = v
			end
		end
	end

	return v1174
end

do
	t79.bestTrailOwned = function()
		local v1179 = t79.trailsOwned()
		local v1180

		for _, v in ipairs(t79.trailList()) do
			if v1179[v.Key] then
				if v1180 then
					local v1183 = v48(v.Boost, 0)

					if not (v48(v1180.Boost, 0) < v1183) then
						continue
					end
				end

				v1180 = v
			end
		end

		return v1180
	end
end

t79.xmasActive = function()
	local v1184 = t11.cfg()
	local ok, result = pcall(function()
		return v1184.christmasActive()
	end)

	if ok and type(result) == "boolean" then
		return result
	end

	local Christmas = v1184 and v1184.Christmas
	local v1188 = v67()
	local v1189 = Christmas ~= nil and v1188 >= v48(Christmas.Starts, 0) and v1188 <= v48(Christmas.Ends, 0)

	return v1189
end

do
	t79.xmasItems = function()
		local v1190 = t11.cfg()
		local Christmas = v1190 and v1190.Christmas
		local t81 = {}

		if not Christmas then
			return t81
		end

		local t82 = {
			Mount = "Yule Reindeer Mount",
			BaseSkin = "Christmas Base Skin",
			Axe = "Candy Cane Axe"
		}
		local Shop = Christmas.Shop or {}

		for _, v in ipairs(Shop) do
			table.insert(t81, {
				label = (t82[v.Kind] or tostring(v.Kind) .. " " .. tostring(v.Key)) .. " (" .. tostring(v.Price) .. " Chocolate)",
				kind = v.Kind,
				key = v.Key,
				price = v48(v.Price, math.huge),
				once = true
			})
		end

		local Chestnut = Christmas.Chestnut
		local Prices = Chestnut and Chestnut.Prices or {}

		for _, Price in ipairs(Prices) do
			table.insert(t81, {
				label = tostring(Price.Mutation) .. " Chestnut (" .. tostring(Price.Price) .. "+ Chocolate)",
				kind = Chestnut.Name or "Chestnut",
				key = Price.Mutation,
				price = v48(Price.Price, math.huge),
				once = false
			})
		end

		return t81
	end
end

t79.xmasOwned = {}

do
	t79.xmasStep = function()
		if not t79.xmasActive() then
			return
		end

		if not v45("xmasState", 30) then
			local ChristmasShop, v1202 = t11.invoke("ChristmasShop", "state")

			if ChristmasShop and type(v1202) == "table" and type(v1202.Owned) == "table" then
				t79.xmasOwned = v1202.Owned
			end
		end

		for _, v in ipairs(t79.xmasItems()) do
			if t3.xmasItems[v.label] then
				local v1205 = t15.chocolate() - v.price

				if v48(t3.keepChoc, 0) <= v1205 and not (not not v.once and t79.xmasOwned[v.key] or v45("xmas" .. v.label, 4)) then
					local ChristmasShop, v1207 = t11.invoke("ChristmasShop", "buy", v.kind, v.key)

					if ChristmasShop and v1207 ~= nil and v1207 ~= false then
						t2.bought += 1

						if v.once then
							t79.xmasOwned[v.key] = true
						end

						task.wait(0.5)
					end
				end
			end
		end
	end
end

t79.step = function()
	if v337("autoSkin") then
		t76.bestSkin()
	end
end
t79.xmasWanted = function()
	if not v31("autoXmas") or not t79.xmasActive() then
		return false
	end

	for _, v in ipairs(t79.xmasItems()) do
		if t3.xmasItems[v.label] then
			local v1210 = t15.chocolate() - v.price

			if v48(t3.keepChoc, 0) <= v1210 and (not v.once or not t79.xmasOwned[v.key]) then
				return true
			end
		end
	end

	return false
end

do
	t76.priority = function(p209)
		local v1211 = t76.kind(p209)

		if v1211 == "Training" then
			return 1
		end

		if v1211 == "Incubator" and p209:GetAttribute("Locked") == true then
			return 2
		end

		if v1211 == "Incubator" then
			return 3
		end

		return 4
	end
end

t76.affordableSign = function()
	local v1212
	local huge = math.huge
	local huge2 = math.huge

	for _, v in ipairs(t76.signs()) do
		local attribute = v:GetAttribute("Price")

		if not v45("sign" .. v:GetFullName()) and t76.allowed(t76.kind(v)) and type(attribute) == "number" and attribute >= 0 then
			local v1218 = t15.cash() - attribute

			if v48(t3.keepCash, 0) <= v1218 then
				local v1219 = t76.priority(v)

				if v1219 < huge or v1219 == huge and attribute < huge2 then
					v1212 = v
					huge = v1219
					huge2 = attribute
				end
			end
		end
	end

	return v1212
end

do
	t76.nextGoal = function()
		local v1220
		local huge = math.huge
		local huge2 = math.huge

		for _, v in ipairs(t76.signs()) do
			local attribute = v:GetAttribute("Price")

			if t76.allowed(t76.kind(v)) and type(attribute) == "number" and attribute >= 0 then
				local v1226 = t76.priority(v)

				if v1226 < huge or v1226 == huge and attribute < huge2 then
					v1220 = v
					huge = v1226
					huge2 = attribute
				end
			end
		end

		return v1220, huge2
	end
end

do
	t76.axeReady = function()
		local v1227 = t11.cfg()
		local List = v1227 and v1227.Axes and v1227.Axes.List
		local v1229 = List and List[math.floor(v48(v47("AxeLevel"), 0)) + 1]

		return v1229 ~= nil and t15.points() >= v48(v1229.Price, math.huge)
	end
end

do
	t76.needBestAxe = function()
		local v1230 = math.floor(v48(v47("AxeLevel"), 0))
		local AxeSpecial = v47("AxeSpecial")
		local v1232 = v1230 >= 1

		if v1232 then
			v1232 = not (type(AxeSpecial) == "string" and AxeSpecial ~= "")
		end

		return v1232 and math.floor(v48(v47("AxeSkin"), 0)) < v1230
	end
end

t76.gardenNext = function()
	local v1233 = t11.folder()

	if v1233 and v1233:GetAttribute("GardenOn") == false then
		return nil
	end

	for _, v in ipairs(t76.gardenSigns()) do
		local v1236 = v48(v:GetAttribute("Price"), math.huge)

		if v1236 >= 0 and v1236 <= t15.points() then
			return v
		end
	end

	return nil
end

local t83

do
	t83 = {
		quests = function()
			local v1238 = v71(v47("Quests"))

			if not v1238 then
				return 0
			end

			local n27 = 0

			for _, v in pairs(v1238) do
				if type(v) == "table" and v.done == true and type(v.id) == "string" and not v.claimed and not v45("q" .. v.id, 6) then
					if t11.fire("ClaimQuest", v.id) then
						n27 += 1
						t2.claims += 1
						task.wait(0.4)
					end
				end
			end

			return n27
		end,
		daily = function()
			local DailyNext = v47("DailyNext")

			if type(DailyNext) == "number" and v67() < DailyNext then
				return false
			end

			if v45("daily", 60) then
				return false
			end

			local Daily, v1244 = t11.invoke("Daily", "claim")

			if Daily and v1244 then
				t2.claims += 1

				return true
			end

			return false
		end,
		index = function()
			local v1245 = v74(v71(v47("IndexFound")))
			local v1246 = v74(v71(v47("IndexClaimed")))
			local n28 = 0

			for k in pairs(v1245) do
				if v1246[k] or v45("idx" .. k, 30) then
					continue
				else
					if t11.fire("ClaimIndex", k) then
						n28 += 1
						t2.claims += 1
						task.wait(1.1)
					end

					if not (n28 >= 5) then
						continue
					end
				end

				break
			end

			return n28
		end,
		offline = function()
			if not v45("offline", 600) then
				t11.fire("OfflineEarnings", "claim")
			end
		end,
		freeGift = function()
			if not (v47("FreeGiftClaimed") == true or v45("freeGift", 120)) then
				t11.fire("FreeGift", "claim")
			end
		end,
		moonEgg = function()
			if not t15.inBase() then
				return false
			end

			local v1249 = t15.plot()
			local MoonEgg = v1249 and v1249:FindFirstChild("MoonEgg")

			if not MoonEgg then
				return false
			end

			local attribute = MoonEgg:GetAttribute("Ends")

			if type(attribute) ~= "number" or not (attribute <= v67()) or MoonEgg:GetAttribute("Opening") == true or v45("moon", 20) then
				return false
			end

			t11.fire("MoonEgg", "open")
			t2.claims += 1

			return true
		end,
		step = function()
			if t11.tutorial() then
				return
			end

			if v337("autoQuests") then
				t83.quests()
			end

			if v337("autoDaily") then
				t83.daily()
			end

			if v337("autoIndex") then
				t83.index()
			end

			if v337("autoOffline") then
				t83.offline()
			end

			if v337("autoMoon") then
				t83.moonEgg()
			end

			if v337("autoSpins") then
				pcall(t27.step)
			end

			if v337("autoPresent") then
				pcall(t27.present)
			end
		end
	}
end

do
	t26 = {
		note = "Waiting",
		chops = 0,
		last = 0,
		mod = function()
			return t11.mod("GiantTree", true)
		end
	}
end

do
	t26.folder = function()
		local v1252 = t26.mod()

		return ReplicatedStorage:FindFirstChild(v1252 and v1252.FolderName or "GiantTree")
	end
end

do
	t26.live = function()
		local v1253 = t26.folder()

		if not v1253 then
			return false
		end

		local attribute = v1253:GetAttribute("StartAt")

		if type(attribute) ~= "number" or v1253:GetAttribute("FallAt") ~= nil then
			return false
		end

		local v1255 = v67()
		local attribute2 = v1253:GetAttribute("PausedAt")
		local attribute3 = v1253:GetAttribute("AbortAt")

		if not (v1255 < attribute) then
			if (type(attribute2) ~= "number" or not (attribute2 <= v1255)) and (type(attribute3) ~= "number" or not (attribute3 <= v1255)) then
				return true
			end
		end

		return false
	end
end

t26.stand = function()
	local v1258 = t26.mod()
	local Center = v1258 and v1258.Center or Vector3.new(-47.32, 0, 0)
	local v1260 = v48(v1258 and v1258.TrunkRadius, 11)
	local v1261 = v60()
	local vector3 = v1261 and v66(v1261.Position - Center) or Vector3.new(1, 0, 0)

	if vector3.Magnitude < 1 then
		vector3 = Vector3.new(1, 0, 0)
	end

	return Vector3.new(Center.X, v1261 and v1261.Position.Y or Center.Y, Center.Z) + vector3.Unit * (v1260 + 4), Center
end
t26.step = function()
	local v1263 = t26.mod()
	local v1264 = t16.axe()

	if not v1263 or not v1264 then
		t26.note = v1264 and "Waiting for the giant tree" or "No axe in your inventory"
		t13.note = t26.note
		task.wait(0.5)

		return
	end

	local v1265, v1266 = t26.stand()
	local v1267 = v60()

	if not v1267 then
		return
	end

	local ok, result = pcall(v1263.CanChop, v1267.Position)
	local Magnitude = v66(v1267.Position - v1266).Magnitude

	if not ok or not result or v48(v1263.TrunkRadius, 11) + 10 < Magnitude then
		t26.note = "Going to the giant tree"
		t13.note = t26.note
		t22.to(v1265, 3)

		return
	end

	if t16.held() ~= v1264 then
		t16.equip(v1264)
	end

	t22.face(v1266)

	local v1271 = os.clock() - t26.last

	if v48(t11.treesMod() and t11.treesMod().HitCooldown, 0.35) + 0.03 <= v1271 then
		t26.last = os.clock()

		local ChopsAttribute = v1263.ChopsAttribute or "TreeChops"
		local v1273 = v48(v47(ChopsAttribute), 0)
		local ok2

		if t26.useFire then
			ok2 = t11.fire(v1263.RemoteName or "GiantTree", "Chop")
		else
			ok2 = pcall(function()
				v1264:Activate()
			end)
			task.delay(1.5, function()
				if v1273 < v48(v47(ChopsAttribute), 0) then
					t26.miss = 0
				else
					t26.miss = (t26.miss or 0) + 1

					if t26.miss >= 6 then
						t26.useFire = true
					end
				end
			end)
		end

		if ok2 then
			t26.chops += 1
		end
	end

	t26.note = "Chopping the giant tree (" .. v55(v48(v47(v1263.ChopsAttribute or "TreeChops"), t26.chops)) .. " chops)"
	t13.note = t26.note
	task.wait(0.05)
end
t26.text = function()
	local v1275 = t26.folder()
	local v1276 = t26.mod()
	local v1277 = v67()
	local s6

	if t26.live() then
		s6 = "CHOPPING NOW"
	elseif v1275 and type(v1275:GetAttribute("StartAt")) == "number" and v1277 < v1275:GetAttribute("StartAt") then
		s6 = "Starts in " .. v50(v1275:GetAttribute("StartAt") - v1277)
	elseif v1275 and v1275:GetAttribute("FallAt") ~= nil then
		s6 = "The tree fell"
	else
		s6 = "Not happening right now"
	end

	local s7 = "None"

	if v1276 and type(v1276.RankOf) == "function" then
		local ok, result = pcall(v1276.RankOf, v48(v47(v1276.ChopsAttribute or "TreeChops"), 0))

		s7 = ok and type(result) == "table" and tostring(result.Id) or s7
	end

	return "Giant Tree: " .. s6 .. "\nMy Chops: " .. v55(v48(v47(v1276 and v1276.ChopsAttribute or "TreeChops"), 0)) .. "   Rank: " .. s7 .. "\nNow: " .. (v337("autoGiant") and t26.note or "Off")
end
t27 = {
	note = "Idle",
	spins = 0,
	step = function()
		if v48(v47("ChristmasSpins"), 0) > 0 and not v45("xmasSpin", 4) then
			local s8 = "ChristmasSpin"
			local ChristmasSpin = t11.mod("ChristmasSpin", true)

			if type(ChristmasSpin) == "table" and ChristmasSpin.Remote then
				s8 = ChristmasSpin.Remote
			end

			local v1284, v1285 = t11.invoke(s8, "spin")

			if v1284 and type(v1285) == "table" and v1285.ok then
				t27.spins += 1
				t27.note = "Spun the Christmas wheel"
			end

			return true
		end

		if not (v48(v47("HolidaySpins"), 0) > 0) or v45("holidaySpin", 4) then
			return false
		end

		if t11.invoke("HolidaySpin", "spin", 1) then
			t27.spins += 1
			t27.note = "Spun the holiday wheel"
		end

		return true
	end,
	present = function()
		local v1286 = t26.mod()
		local OpensAt = v1286 and v1286.Present and v1286.Present.OpensAt

		if type(OpensAt) ~= "number" or not (OpensAt <= v67()) or v45("treePresent", 600) then
			return false
		end

		t11.fire(v1286.RemoteName or "GiantTree", "ClaimPresent")
		t27.note = "Asked for the Christmas tree present"

		return true
	end,
	text = function()
		local v1288 = t26.mod()
		local OpensAt = v1288 and v1288.Present and v1288.Present.OpensAt
		local v1290 = type(OpensAt) == "number" and OpensAt - v67() or nil

		return "Christmas Wheel Spins: " .. v48(v47("ChristmasSpins"), 0) .. "   Holiday Wheel Spins: " .. v48(v47("HolidaySpins"), 0) .. "\nTree Present: " .. (v1290 and (v1290 > 0 and "opens in " .. v50(v1290) or "OPEN") or "?") .. "\nNow: " .. t27.note .. "   Spins Used: " .. t27.spins
	end
}

local t84

t84 = {
	note = "Idle",
	chopped = 0,
	carried = 0,
	opened = 0,
	goblins = 0,
	bad = setmetatable({}, {
		__mode = "k"
	}),
	trees = function()
		local t85 = {}

		for _, v in ipairs(CollectionService:GetTagged("HolidayTree")) do
			if v:IsA("Model") and v.Parent and v:GetAttribute("FellAt") == nil and (not t84.bad[v] or not (os.clock() < t84.bad[v])) then
				table.insert(t85, v)
			end
		end

		local v1295 = v60()

		if v1295 then
			table.sort(t85, function(p210, p211)
				return (p210:GetPivot().Position - v1295.Position).Magnitude < (p211:GetPivot().Position - v1295.Position).Magnitude
			end)
		end

		return t85
	end
}

do
	t84.ground = function()
		local t86 = {}
		local MyHolidayGifts = workspace:FindFirstChild("MyHolidayGifts")

		if MyHolidayGifts then
			for _, child in ipairs(MyHolidayGifts:GetChildren()) do
				local Carry = child:FindFirstChild("Carry", true)

				if child:IsA("Model") and Carry and Carry:IsA("ProximityPrompt") and (not t84.bad[child] or not (os.clock() < t84.bad[child])) then
					table.insert(t86, {
						model = child,
						prompt = Carry
					})
				end
			end
		end

		local v1301 = v60()

		if v1301 then
			table.sort(t86, function(p212, p213)
				return (p212.model:GetPivot().Position - v1301.Position).Magnitude < (p213.model:GetPivot().Position - v1301.Position).Magnitude
			end)
		end

		return t86
	end
end

t84.pen = function()
	local t87 = {}
	local v1303 = t15.plot()
	local HolidayGifts = v1303 and v1303:FindFirstChild("HolidayGifts")

	if HolidayGifts then
		for _, child in ipairs(HolidayGifts:GetChildren()) do
			if child:IsA("Model") and (child:GetAttribute("OwnerUserId") == nil or child:GetAttribute("OwnerUserId") == LocalPlayer.UserId) and child:GetAttribute("OpenedAt") == nil then
				table.insert(t87, child)
			end
		end
	end

	return t87
end

do
	t84.ready = function()
		local t88 = {}
		local v1308 = v67()

		for _, v in ipairs(t84.pen()) do
			local attribute = v:GetAttribute("ReadyAt")

			if type(attribute) == "number" and attribute <= v1308 and type(v:GetAttribute("GiftId")) == "string" then
				table.insert(t88, v)
			end
		end

		return t88
	end
end

t84.penFull = function()
	return #t84.pen() >= 6
end

do
	t84.stand = function(p214)
		local Position = p214:GetPivot().Position
		local v1313 = v60()
		local vector3 = v1313 and v66(v1313.Position - Position) or Vector3.new(1, 0, 0)

		if vector3.Magnitude < 0.5 then
			vector3 = Vector3.new(1, 0, 0)
		end

		return Position + vector3.Unit * (v48(p214:GetAttribute("Radius"), 2) + 5)
	end
end

t84.chop = function(p215)
	local v1315 = t16.axe()

	if not v1315 then
		t13.note = "No axe in your inventory"

		return false
	end

	t84.note = "Chopping a holiday tree"
	t13.note = t84.note

	if not t22.to(t84.stand(p215), 3) then
		return false
	end

	local now = os.clock()

	while t2.alive and p215.Parent and p215:GetAttribute("FellAt") == nil and CollectionService:HasTag(p215, "HolidayTree") and os.clock() - now < 90 and v337("holidayChop") and not t15.carrying() do
		local v1317 = v60()

		if not v1317 then
			break
		end

		local Position = p215:GetPivot().Position

		if v66(v1317.Position - Position).Magnitude - v48(p215:GetAttribute("Radius"), 2) > 11 then
			t22.to(t84.stand(p215), 3)
		end

		t22.face(Position)

		if t16.held() ~= v1315 then
			t16.equip(v1315)
		end

		t11.fire("HolidayWorld", "Chop", p215)
		task.wait(0.4)
	end

	if p215.Parent and p215:GetAttribute("FellAt") == nil and CollectionService:HasTag(p215, "HolidayTree") then
		return false
	end

	t84.chopped += 1
	t2.lastProgress = os.clock()
	task.wait(0.8)

	return true
end
t84.carry = function(p216)
	t84.note = "Picking up a holiday gift"
	t13.note = t84.note
	t16.unequip()

	if not t22.to(p216.model:GetPivot().Position, 4) then
		return false
	end

	task.wait(0.15)
	t21.fire(p216.prompt)

	local now = os.clock()

	while v47("CarriedGift") == nil and os.clock() - now < 3 do
		task.wait(0.1)
	end

	if v47("CarriedGift") == nil then
		return false
	end

	t84.carried += 1
	t2.lastProgress = os.clock()

	return t44.home()
end
t84.open = function()
	local v1320 = t84.ready()

	if #v1320 == 0 then
		return false
	end

	t84.note = "Opening holiday gifts"
	t13.note = t84.note
	t16.unequip()

	if not t22.to(v1320[1]:GetPivot().Position, 10) then
		return false
	end

	for _, v in ipairs(v1320) do
		local attribute = v:GetAttribute("GiftId")
		local attribute2 = v:GetAttribute("ReadyAt")

		if v.Parent and type(attribute) == "string" and type(attribute2) == "number" and attribute2 <= v67() and v:GetAttribute("OpenedAt") == nil then
			t11.fire("HolidayGifts", "Open", attribute)
			t84.opened += 1
			t2.lastProgress = os.clock()
			task.wait(1.5)
		end
	end

	return true
end

do
	t84.key = function()
		for _, v in ipairs({
			v59(),
			LocalPlayer:FindFirstChildOfClass("Backpack")
		}) do
			if v then
				for _, child in ipairs(v:GetChildren()) do
					if child:IsA("Tool") and child:GetAttribute("HolidayKey") ~= nil then
						return child
					end
				end
			end
		end

		return nil
	end
end

do
	local function goblinModel()
		local Lobby = workspace:FindFirstChild("Lobby")
		local HolidayGoblin = Lobby and Lobby:FindFirstChild("HolidayGoblin")

		return HolidayGoblin and HolidayGoblin:IsA("Model") and HolidayGoblin or nil
	end

	t84.goblinModel = goblinModel
end

t84.goblinDue = function()
	local GoblinReadyAt = v47("GoblinReadyAt")

	if type(GoblinReadyAt) == "number" then
		return v67() >= GoblinReadyAt + 1 and "Collect" or nil
	end

	return t84.key() and "Give" or nil
end

do
	t84.goblin = function()
		local v1333 = t84.goblinDue()
		local v1334 = t84.goblinModel()

		if not v1333 or not v1334 then
			return false
		end

		t84.note = v1333 == "Give" and "Giving a key to the goblin" or "Collecting the goblin's reward"
		t13.note = t84.note

		local GoblinPrompt = v1334:FindFirstChild("GoblinPrompt", true)

		if not t22.to(GoblinPrompt and t21.at(GoblinPrompt) or (v1334:GetPivot() * CFrame.new(-4, 0, -8.4)).Position, 6) then
			return false
		end

		local GoblinReadyAt = v47("GoblinReadyAt")

		if v1333 == "Collect" and (type(GoblinReadyAt) ~= "number" or not (GoblinReadyAt + 1 <= v67())) then
			return false
		end

		if v1333 == "Give" then
			if type(GoblinReadyAt) == "number" then
				return false
			end

			local v1337 = t84.key()

			if not v1337 then
				return false
			end

			t16.equip(v1337)
			task.wait(0.3)
		end

		t11.fire("HolidayGoblin", v1333)
		t84.goblins += 1
		t2.lastProgress = os.clock()
		task.wait(2)
		t16.unequip()

		return true
	end
end

do
	t84.wanted = function()
		local v1338 = v337("holidayChop") or v337("holidayCarry") or v337("holidayOpen")

		return v1338 or v337("holidayGoblin")
	end
end

do
	t84.step = function()
		if v337("holidayOpen") and #t84.ready() > 0 and not v45("hgOpen", 10) then
			t84.open()

			return true
		end

		if v337("holidayGoblin") and t84.goblinDue() and not v45("hgGoblin", 30) then
			t84.goblin()

			return true
		end

		if v337("holidayCarry") and not t84.penFull() then
			local v1339 = t84.ground()[1]

			if v1339 then
				if not t84.carry(v1339) then
					t84.bad[v1339.model] = os.clock() + 20
				end

				return true
			end
		end

		if v337("holidayChop") then
			local v1340 = t84.trees()[1]

			if v1340 then
				if not t84.chop(v1340) then
					t84.bad[v1340] = os.clock() + 30
				end

				return true
			end
		end

		t84.note = "Waiting"

		return false
	end
end

do
	t84.text = function()
		local v1341 = #t84.pen()
		local v1342 = #t84.ready()
		local GoblinReadyAt = v47("GoblinReadyAt")
		local v1344

		if type(GoblinReadyAt) == "number" then
			local v1345 = GoblinReadyAt - v67()

			v1344 = v1345 > 0 and "working, done in " .. v50(v1345) or "reward READY"
		else
			v1344 = t84.key() and "you have a key, ready to give" or "needs a key"
		end

		return "Holiday Trees Nearby: " .. #t84.trees() .. "   Gifts On The Ground: " .. #t84.ground() .. "\nGifts In My Pen: " .. v1341 .. "/6   Ready To Open: " .. v1342 .. "\nGoblin: " .. v1344 .. "\nChopped: " .. t84.chopped .. "   Carried: " .. t84.carried .. "   Opened: " .. t84.opened .. "   Goblin: " .. t84.goblins .. "\nNow: " .. (t84.wanted() and t84.note or "Off")
	end
end

local t89 = {
	note = "Off",
	built = 0,
	chopped = 0,
	rot = 0,
	earned = 0
}

task.spawn(function()
	local Snowman

	for i = 1, 30 do
		Snowman = t11.remote("Snowman")

		if not Snowman then
			task.wait(2)

			continue
		end

		break
	end

	if Snowman and Snowman:IsA("RemoteEvent") then
		v34(Snowman.OnClientEvent, function(p217, p218)
			if p217 == "Earned" and type(p218) == "number" and p218 > 0 then
				t89.earned += p218
			end
		end)
	end
end)
t89.cfg = function()
	return t11.mod("Snowman", true)
end
t89.ends = function()
	local attribute = ReplicatedStorage:GetAttribute("SnowmanEnds")

	if type(attribute) ~= "number" then
		local v1350 = t89.cfg()

		attribute = v1350 and v1350.Ends
	end

	return type(attribute) == "number" and attribute - v67() or 0
end
t89.open = function()
	return ReplicatedStorage:GetAttribute("SnowmanOpen") == true and v47("SnowParts") ~= nil and v47("TutorialStep") == nil and t89.ends() > 0
end

do
	t89.amount = function()
		return v48(v47("Snow"), 0)
	end
end

do
	t89.parts = function()
		return math.floor(v48(v47("SnowParts"), 0))
	end
end

t89.nextPart = function()
	local v1351 = t89.cfg()

	return v1351 and type(v1351.Parts) == "table" and v1351.Parts[t89.parts() + 1] or nil
end

do
	t89.canBuild = function()
		local v1352 = t89.nextPart()

		return v1352 ~= nil and t89.amount() >= v48(v1352.Snow, math.huge)
	end
end

t89.kind = function(p219)
	local attribute = p219:GetAttribute("Snowy")

	return type(attribute) == "string" and attribute ~= "" and attribute or nil
end
t89.worth = function(p220)
	local v1354 = t89.cfg()
	local Trees = v1354 and v1354.Trees or {}

	return p220 == "Glow" and v48(Trees.GlowSnow, 15) or v48(Trees.Snow, 3)
end

do
	t89.spot = function()
		local v1356 = t89.cfg()

		if v1356 and typeof(v1356.At) == "CFrame" then
			return (v1356.At * CFrame.new(0, 3, -7)).Position
		end

		return nil
	end
end

t89.trees = function()
	local t90 = {}
	local v1358 = v60()
	local v1359 = t15.force()

	for i = 1, t34.best() do
		if t34.folder(i) and t34.req(i) <= v1359 then
			for _, v in ipairs(t41.trees(i)) do
				local v1363 = t89.kind(v)

				if v1363 then
					local ok, result = pcall(function()
						return v:GetPivot().Position
					end)

					if ok then
						local v1366 = v48(v:GetAttribute("Health"), 1)

						table.insert(t90, {
							model = v,
							zone = i,
							kind = v1363,
							score = ((v1358 and (v1358.Position - result).Magnitude or 0) / t22.speed() + (t2.avgDmg and t2.avgDmg > 0 and v1366 / t2.avgDmg * 0.365 or i * 4) + t41.crowd(result) * 3) / t89.worth(v1363)
						})
					end
				end
			end
		end
	end

	table.sort(t90, function(p221, p222)
		return p221.score < p222.score
	end)

	return t90
end

do
	t89.chopStep = function()
		local v1367 = t89.trees()[1]

		if not v1367 then
			local v1368 = math.min(t34.best(), 4)

			for i = 1, v1368 do
				t89.rot = t89.rot % v1368 + 1

				if not v45("snowZone" .. t89.rot, 30) then
					t73.reset()
					t89.note = "Looking for snowy trees in " .. t34.label(t89.rot)
					t13.note = t89.note
					t41.loadZone(t89.rot)

					return true
				end
			end

			t89.note = "No snowy trees right now, they come back every minute"

			return false
		end

		t73.reset()
		t89.note = "Chopping a " .. (v1367.kind == "Glow" and "glowing " or "") .. "snowy tree in " .. t34.label(v1367.zone)
		t13.note = t89.note

		local v1370, v1371 = t41.run(v1367.model)

		if v1370 then
			t89.chopped += 1

			if (v337("autoPickup") or v337("autoChop")) and t44.after(v1371) then
				t44.home()
			end
		else
			t41.bad[v1367.model] = os.clock() + 20
		end

		return true
	end
end

do
	t89.buildStep = function()
		if not t89.open() or not t89.canBuild() then
			return false
		end

		local v1372 = t89.spot()

		if not v1372 then
			return false
		end

		t73.reset()

		local v1373 = t89.nextPart()

		t89.note = "Building the " .. tostring(v1373 and v1373.Name or "next part")
		t13.note = t89.note
		t16.unequip()

		if not t22.to(v1372, 6) then
			return false
		end

		if v47("SnowMet") ~= true then
			t11.fire("Snowman", "Met")

			local now = os.clock()

			while os.clock() - now < 3 and v47("SnowMet") ~= true do
				task.wait(0.1)
			end
		end

		local v1375 = t89.parts()

		t11.fire("Snowman", "Rebuild")

		local now = os.clock()

		while os.clock() - now < 5 and t89.parts() == v1375 do
			task.wait(0.1)
		end

		if not (v1375 < t89.parts()) then
			t2.tried.snowBuild = os.clock() + 30

			return false
		end

		t89.built += 1
		t2.lastProgress = os.clock()

		local v1377 = tostring(v1373 and v1373.Name or "part")
		local v1378 = tostring(v1373 and v1373.Text or "")

		v44("Snowman", "Built the " .. v1377 .. "! Reward: " .. v1378, "Success")

		if v31("hookSnowman") then
			t14.enqueue("Snowman Part Built", "**Part:** " .. v1377 .. "\n**Reward:** " .. v1378 .. "\n**Parts Built:** " .. t89.parts() .. "/6", 8246268, false)
		end

		return true
	end
end

t89.text = function()
	if not t89.open() then
		return "Snowman Event: Not running right now"
	end

	local v1379 = t89.cfg()
	local v1380 = v1379 and type(v1379.Parts) == "table" and #v1379.Parts or 6
	local v1381 = t89.nextPart()
	local v1382 = v1381 and tostring(v1381.Name) .. " (" .. v55(t89.amount()) .. "/" .. v55(v48(v1381.Snow, 0)) .. " snow)\nReward: " .. tostring(v1381.Text) or "All parts built!"
	local v1383 = t89.trees()
	local n29 = 0

	for _, v in ipairs(v1383) do
		if v.kind == "Glow" then
			n29 += 1
		end
	end

	return "Snow: " .. v55(t89.amount()) .. "   Parts Built: " .. t89.parts() .. "/" .. v1380 .. "\nNext: " .. v1382 .. "\nSnowy Trees Loaded: " .. #v1383 .. (n29 > 0 and "   Glowing: " .. n29 or "") .. "\nEvent Ends In: " .. v50(t89.ends()) .. "\nSnow Earned: " .. v55(t89.earned) .. " (" .. v55(t89.earned / math.max((os.clock() - t2.startClock) / 3600, 0.016666666666666666)) .. "/h)   Snowy Trees Chopped: " .. t89.chopped .. "\nParts Built This Session: " .. t89.built .. "\nNow: " .. ((v31("snowFirst") or v337("autoSnowman")) and t89.note or "Off")
end

local t91

t91 = {
	note = "Waiting for the event",
	chops = 0,
	fed = 0,
	gifts = 0,
	bad = setmetatable({}, {
		__mode = "k"
	}),
	active = function()
		return workspace:FindFirstChild("RescueTargets") ~= nil
	end,
	prompts = function(p223)
		local t92 = {}
		local v1389 = v60()
		local ReindeerRescue = workspace:FindFirstChild("ReindeerRescue")
		local descendants = ReindeerRescue and ReindeerRescue:GetDescendants() or {}

		for _, descendant in ipairs(descendants) do
			if descendant:IsA("ProximityPrompt") and descendant.Enabled and p223[descendant.Name] and (not t91.bad[descendant] or not (os.clock() < t91.bad[descendant])) then
				local v1394 = t21.at(descendant)

				if v1394 then
					table.insert(t92, {
						p = descendant,
						at = v1394,
						dist = v1389 and (v1394 - v1389.Position).Magnitude or 0
					})
				end
			end
		end

		table.sort(t92, function(p224, p225)
			return p224.dist < p225.dist
		end)

		return t92
	end,
	trees = function()
		local t93 = {}
		local v1396 = v60()
		local RescueTargets = workspace:FindFirstChild("RescueTargets")
		local children = RescueTargets and RescueTargets:GetChildren() or {}

		for _, child in ipairs(children) do
			if child:IsA("Model") and child:GetAttribute("RescueIndex") and (not t91.bad[child] or not (os.clock() < t91.bad[child])) then
				local ok, result = pcall(function()
					return child:GetPivot().Position
				end)

				if ok then
					table.insert(t93, {
						m = child,
						pos = result,
						dist = v1396 and (result - v1396.Position).Magnitude or 0
					})
				end
			end
		end

		table.sort(t93, function(p226, p227)
			return p226.dist < p227.dist
		end)

		return t93
	end
}

do
	t91.use = function(p228, p229)
		t91.note = p229
		t13.note = p229

		local v1403 = math.max(v48(p228.p.MaxActivationDistance, 6) - 1.5, 2)

		if not t22.to(p228.at, v1403) then
			t91.bad[p228.p] = os.clock() + 20

			return false
		end

		t16.unequip()
		task.wait(0.1)
		t21.fire(p228.p)
		task.wait(0.4)

		return true
	end
end

t91.step = function()
	if not t91.active() then
		t91.note = "Waiting for the event"

		return false
	end

	t73.reset()

	local v1404 = t91.prompts({
		Feed = true,
		Deposit = true
	})

	if v1404[1] then
		local v1405 = v1404[1].p.Name == "Feed"

		if t91.use(v1404[1], v1405 and "Feeding a reindeer" or "Dropping a gift in Santa's sack") then
			if v1405 then
				t91.fed += 1
			else
				t91.gifts += 1
			end
		end

		return true
	end

	local v1406 = t91.prompts({
		Collect = true
	})

	if v1406[1] then
		t91.use(v1406[1], "Picking up a gift")

		return true
	end

	local ReindeerRescue = workspace:FindFirstChild("ReindeerRescue")
	local v1408 = v60()
	local v1409
	local huge = math.huge
	local descendants = ReindeerRescue and v1408 and ReindeerRescue:GetDescendants() or {}

	for _, descendant in ipairs(descendants) do
		if descendant:IsA("Model") then
			if descendant.Name:lower():find("cookie") and not descendant:GetAttribute("RescueIndex") and descendant.PrimaryPart then
				local Magnitude = (descendant.PrimaryPart.Position - v1408.Position).Magnitude

				if Magnitude < huge then
					v1409 = descendant
					huge = Magnitude
				end
			end
		end
	end

	if v1409 and huge < 200 then
		t91.note = "Picking up a cookie"
		t13.note = t91.note
		t22.to(v1409.PrimaryPart.Position, 2)
		t21.waitUntil(function()
			return not v1409.Parent or #t91.prompts({
				Feed = true
			}) > 0
		end, 1.5)

		return true
	end

	local v1415 = t91.trees()[1]

	if not v1415 then
		t91.note = "Waiting for the next part of the event"

		return false
	end

	local v1416 = t16.axe()

	if not v1416 then
		t91.note = "No axe in your inventory"

		return true
	end

	t91.note = "Chopping a " .. (v1415.m.Name:find("Cookie") and "cookie" or "gift") .. " tree"
	t13.note = t91.note

	local v1417 = v60()
	local vector3 = v1417 and v66(v1417.Position - v1415.pos) or Vector3.new(1, 0, 0)

	if vector3.Magnitude < 0.5 then
		vector3 = Vector3.new(1, 0, 0)
	end

	if not t22.nearFlat(v1415.pos, 6) then
		t22.to(v1415.pos + vector3.Unit * 4, 2)

		if not t22.nearFlat(v1415.pos, 8) then
			t91.bad[v1415.m] = os.clock() + 30

			return false
		end
	end

	local v1419 = v48(t11.treesMod() and t11.treesMod().HitCooldown, 0.35) + 0.02
	local now = os.clock()

	while v1415.m.Parent do
		if not v1415.m:GetAttribute("RescueIndex") or not (os.clock() - now < 6) or #t91.prompts({
			Feed = true,
			Deposit = true
		}) ~= 0 then
			break
		end

		if t16.held() ~= v1416 then
			t16.equip(v1416)
		end

		t22.face(v1415.pos)
		pcall(function()
			v1416:Activate()
		end)
		task.wait(v1419)
	end

	t91.chops += 1

	return true
end

do
	t91.text = function()
		return "Reindeer Rescue: " .. (t91.active() and "RUNNING" or "Not running") .. "\nTrees Chopped: " .. t91.chops .. "   Reindeer Fed: " .. t91.fed .. "   Gifts Delivered: " .. t91.gifts .. "\nNow: " .. (v337("autoRescue") and t91.note or "Off")
	end
end

local t94

do
	t94 = {
		seen = {},
		left = function(p230)
			local v1422 = math.max(math.floor(p230), 0)

			if v1422 >= 86400 then
				return string.format("%dd %dh", v1422 // 86400, v1422 % 86400 // 3600)
			end

			return v50(v1422)
		end,
		line = function(p231, p232, p233, p234, p235)
			local v1423 = v67()

			if type(p233) == "number" and v1423 < p233 then
				table.insert(p231, p232 .. ": Starts in " .. t94.left(p233 - v1423))
			elseif type(p234) == "number" then
				table.insert(p231, p232 .. ": " .. (v1423 < p234 and p235 .. " in " .. t94.left(p234 - v1423) or "Over"))
			elseif type(p233) == "number" then
				table.insert(p231, p232 .. ": Open")
			end
		end,
		xmasText = function()
			local t95 = {}
			local EventTimes = t11.mod("EventTimes", true)

			if type(EventTimes) == "table" then
				local function v1426(p236, p237)
					return type(EventTimes[p236]) == "table" and EventTimes[p236][p237] or nil
				end

				t94.line(t95, "Galaxy Graveyard (Zone 29)", v1426("GalaxyGraveyardZone", "Releases"), nil, "")
				t94.line(t95, "Lucky Wheel", v1426("LuckyWheelAndHourlyEvents", "WheelOpens"), v1426("LuckyWheelAndHourlyEvents", "WheelCloses"), "Closes")
				t94.line(t95, "Christmas Shop", v1426("ChristmasShopAndChocolate", "Starts"), v1426("ChristmasShopAndChocolate", "Ends"), "Ends")
				t94.line(t95, "Lobby Christmas Event", v1426("LobbyCountdownBoard", "EventStarts"), v1426("LobbyCountdownBoard", "EventEnds"), "Ends")
				t94.line(t95, "Christmas Bundles", v1426("ChristmasBundles", "SaleStarts"), v1426("ChristmasBundles", "SaleEnds"), "Ends")
				t94.line(t95, "Santa's Night", v1426("SantasNightEveryHour", "Starts"), v1426("SantasNightEveryHour", "Ends"), "Ends")
				t94.line(t95, "Save The Snowman", v1426("SaveTheSnowman", "Starts"), v1426("SaveTheSnowman", "Ends"), "Ends")
			else
				table.insert(t95, "Galaxy Graveyard (Zone 29): " .. (ReplicatedStorage:GetAttribute("Dec25Released") == true and "Open" or "Not Out Yet"))

				local Snowman = t11.mod("Snowman", true)

				if type(Snowman) == "table" and type(Snowman.Ends) == "number" then
					local v1428 = Snowman.Ends - v67()

					table.insert(t95, "Snowman Event: " .. (v1428 > 0 and "Ends in " .. t94.left(v1428) or "Over"))
				end
			end

			local n30 = 0

			for _, v in ipairs(t16.fruits()) do
				if t12.isChestnut(v) then
					n30 += 1
				end
			end

			table.insert(t95, "Chestnuts In Your Bag: " .. n30 .. "   Fed To Eggs: " .. (t2.chestnuts or 0))

			return table.concat(t95, "\n")
		end
	}
end

do
	t94.step = function()
		if not v31("eventAlerts") and not v31("hookEvents") then
			return
		end

		for k, v in pairs({
			["Giant Christmas Tree"] = t26.live(),
			["Titan Boss"] = t28.live(),
			["Reindeer Rescue"] = t91.active(),
			["Snowman Event"] = t89.open(),
			["Galaxy Graveyard (Dec 25 Update)"] = ReplicatedStorage:GetAttribute("Dec25Released") == true
		}) do
			if v and t94.seen[k] == false then
				if v31("eventAlerts") then
					v44("Event Started", k .. " just started!", "Success")
				end

				if v31("hookEvents") then
					t14.enqueue("Event Started", "**Event:** " .. k, 16096779, true)
				end
			end

			t94.seen[k] = v and true or false
		end
	end
end

do
	t28 = {
		note = "Waiting",
		hits = 0,
		folder = function()
			return ReplicatedStorage:FindFirstChild("GiantEgg")
		end,
		stage = function()
			local v1434 = t28.folder()
			local TitanAttacks = t11.mod("TitanAttacks", true)

			if v1434 and TitanAttacks then
				if type(TitanAttacks.stageOf) == "function" then
					local ok, result = pcall(TitanAttacks.stageOf, v1434, v67())

					return ok and type(result) == "string" and result or ""
				end
			end

			return ""
		end
	}
end

do
	t28.live = function()
		local v1438 = t28.stage()

		return v1438 == "Fight" or v1438 == "Kneel"
	end
end

t28.spot = function()
	local v1439 = t11.scfg()
	local Fight = v1439 and v1439.GiantEgg and v1439.GiantEgg.Fight

	return Fight and typeof(Fight.Spot) == "Vector3" and Fight.Spot or Vector3.new(70, 0, 0), v48(Fight and Fight.Reach, 24)
end
t28.step = function()
	local v1441 = t16.axe()

	if not v1441 then
		t28.note = "No axe in your inventory"
		t13.note = t28.note
		task.wait(0.5)

		return
	end

	local v1442, v1443 = t28.spot()
	local v1444 = v60()

	if not v1444 then
		return
	end

	if v1443 - 4 < v66(v1444.Position - v1442).Magnitude then
		t28.note = "Going to the Titan"
		t13.note = t28.note

		local vector3 = v66(v1444.Position - v1442)

		if vector3.Magnitude < 1 then
			vector3 = Vector3.new(0, 0, 1)
		end

		t22.to(v1442 + vector3.Unit * math.max(v1443 - 9, 6), 3)

		return
	end

	local v1446 = v62()

	if v1446 and v1446.PlatformStand then
		task.wait(0.2)

		return
	end

	if t16.held() ~= v1441 then
		t16.equip(v1441)
	end

	t22.face(v1442)
	pcall(function()
		v1441:Activate()
	end)
	t28.hits += 1
	t28.note = "Hitting the Titan (" .. t28.hits .. " swings)"
	t13.note = t28.note
	task.wait(0.37)
end
t28.text = function()
	local v1447 = ({
		Fight = "FIGHTING NOW",
		Kneel = "FIGHTING NOW (Kneeling)",
		Film = "Starting soon",
		Dying = "Titan is dying",
		Hatch = "Hatching"
	})[t28.stage()] or "Not happening right now"

	return "Titan: " .. v1447 .. "\nMy Swings: " .. t28.hits .. "\nNow: " .. (v337("autoTitan") and t28.note or "Off")
end

local t96 = {
	planted = 0,
	prompt = function()
		local v1449 = t15.plot()
		local v1450 = v1449
		local GardenPrompt

		if v1450 then
			local Base = v1449:FindFirstChild("Base")
			local v1453 = Base

			if v1453 then
				local Garden = Base:FindFirstChild("Garden")

				GardenPrompt = Garden and Garden:FindFirstChild("GardenPrompt", true)
			else
				GardenPrompt = v1453
			end
		else
			GardenPrompt = v1450
		end

		return GardenPrompt and GardenPrompt:IsA("ProximityPrompt") and GardenPrompt or nil
	end
}

do
	t96.ready = function()
		local v1455 = t96.prompt()

		return v1455 and v1455:GetAttribute("Usable") == true and v1455 or nil
	end
end

t96.PICK = {
	"Best Normal Fruit",
	"Weakest Normal Fruit",
	"Best Fruit (Mutated Too)"
}
t96.TAKE = {
	"It Gets Any Mutation",
	"It Gets One Of My Wanted Mutations",
	"After Every Roll"
}
t96.fruit = function()
	local plantPick = t3.plantPick
	local v1457
	local v1458

	for _, v in ipairs(t16.fruits()) do
		local attribute = v:GetAttribute("Mutation")

		if attribute == nil or attribute == "Normal" or attribute == "" or plantPick == t96.PICK[3] then
			local v1462 = v48(t16.fruitValue(v), 0)

			if v1458 == nil or plantPick == t96.PICK[2] and v1462 < v1458 or plantPick ~= t96.PICK[2] and v1458 < v1462 then
				v1457 = v
				v1458 = v1462
			end
		end
	end

	return v1457
end

do
	local function model()
		local v1464 = t15.plot()
		local Base = v1464 and v1464:FindFirstChild("Base")

		return Base and Base:FindFirstChild("Garden")
	end

	t96.model = model
end

do
	t96.nextRoll = function()
		local v1466 = t96.model()
		local attribute = v1466 and v1466:GetAttribute("NextRoll")

		return type(attribute) == "number" and attribute or nil
	end
end

t96.insideMut = function()
	local v1468 = t96.model()

	if not v1468 then
		return nil
	end

	for _, descendant in ipairs(v1468:GetDescendants()) do
		local attribute = descendant:GetAttribute("Fruit")

		if type(attribute) ~= "string" then
			continue
		end

		local attribute2 = descendant:GetAttribute("Mutation")

		return type(attribute2) == "string" and attribute2 or "Normal", attribute
	end

	return nil
end

do
	t96.shouldTake = function()
		local gardenTake = t3.gardenTake
		local v1474 = t96.insideMut()
		local v1475 = not t96.plantRoll or v67() > t96.plantRoll + 1

		if gardenTake == t96.TAKE[3] then
			return v1475
		end

		if not v1474 then
			return v1475
		end

		if v1474 == "Normal" or v1474 == "" then
			return false
		end

		if gardenTake ~= t96.TAKE[2] or next(t3.wantMuts) == nil then
			return true
		end

		return t44.wantedMut(v1474)
	end
end

t96.due = function()
	local v1476 = t96.ready()

	if not v1476 then
		return false
	end

	if tostring(v1476.ActionText):lower():find("plant") then
		return t96.fruit() ~= nil
	end

	return t96.shouldTake()
end

do
	t96.text = function()
		if not t96.model() then
			return "Mutation Garden: not found (unlock it first)"
		end

		local v1477 = t96.prompt()
		local v1478, v1479 = t96.insideMut()
		local v1480 = t96.nextRoll()
		local v1481 = v1477 and tostring(v1477.ActionText) or "?"
		local v1482 = v1477 and v1477:GetAttribute("Usable") == true and "ready (" .. v1481 .. ")" or "busy"
		local v1483 = v1479 and tostring(v1478) .. " " .. tostring(v1479) or v1481:lower():find("plant") and "Empty" or "Unknown"
		local v1484 = v1480 and v1480 > v67()

		return "Garden: " .. v1482 .. "\nInside: " .. v1483 .. "\nNext Roll: " .. (v1484 and v50(v1480 - v67()) or "-") .. "\nPlanted Or Taken This Session: " .. t96.planted .. "\nTime Points: " .. v55(t15.points())
	end
end

t96.step = function()
	local v1485 = t96.ready()

	if not v1485 then
		return false
	end

	local v1486 = tostring(v1485.ActionText):lower():find("plant") ~= nil
	local v1487 = v1486 and t96.fruit() or nil

	if v1486 and not v1487 then
		return false
	end

	if not v1486 and not t96.shouldTake() then
		return false
	end

	t13.note = v1486 and "Planting fruit in the mutation garden" or "Taking fruit from the mutation garden"

	local v1488 = t21.at(v1485)

	if not v1488 or not t22.to(v1488, 5) then
		return false
	end

	if v1487 then
		t16.equip(v1487)
		task.wait(0.3)
	end

	t21.fire(v1485)
	task.wait(0.8)
	t16.unequip()

	if v1486 then
		t96.plantRoll = t96.nextRoll() or v67() + 300
	else
		t96.plantRoll = nil
	end

	t96.planted += 1
	t2.lastProgress = os.clock()

	return true
end
t29 = {
	start = nil,
	training = function()
		if not v31("cycleOn") and not t73.has(8) then
			t29.start = nil

			return false
		end

		local v1489 = math.max(v48(t3.cycleChop, 10), 1) * 60
		local v1490 = math.max(v48(t3.cycleTrain, 5), 1) * 60

		t29.start = t29.start or os.clock()

		return (os.clock() - t29.start) % (v1489 + v1490) >= v1489
	end
}

do
	t29.text = function()
		if not v31("cycleOn") and not t73.has(8) then
			return "Off"
		end

		local v1491 = math.max(v48(t3.cycleChop, 10), 1) * 60
		local v1492 = math.max(v48(t3.cycleTrain, 5), 1) * 60
		local v1493 = (os.clock() - (t29.start or os.clock())) % (v1491 + v1492)

		if v1491 <= v1493 then
			return "Training, chopping again in " .. v50(v1491 + v1492 - v1493)
		end

		return "Chopping, training in " .. v50(v1491 - v1493)
	end
end

local t97

t97 = {
	n = 0,
	hook = function()
		if t97.conn then
			return
		end

		local TrainPop = t11.remote("TrainPop")

		if not TrainPop or not TrainPop:IsA("RemoteEvent") then
			return
		end

		t97.conn = v34(TrainPop.OnClientEvent, function(p238, p239, p240, p241)
			if p238 ~= "Show" or p241 ~= nil or p239 == nil or not v337("autoPops") then
				return
			end

			task.delay(0.25 + math.random() * 0.35, function()
				if t2.alive and v337("autoPops") then
					pcall(function()
						TrainPop:FireServer(p239)
					end)
					t97.n += 1
				end
			end)
		end)
	end
}

local t98

t98 = {
	saved = 0,
	hook = function()
		if t98.conn then
			return
		end

		local Knockback = t11.remote("Knockback")

		if not Knockback or not Knockback:IsA("RemoteEvent") then
			return
		end

		t98.conn = v34(Knockback.OnClientEvent, function()
			t22.ignore(2.5)

			local v1498 = v60()
			local CFrame_ = v1498 and v1498.CFrame

			pcall(t31.onHit, CFrame_)

			if not v31("antiKnock") and not v31("holdSpot") then
				return
			end

			t98.saved += 1

			local now = os.clock()

			task.spawn(function()
				while os.clock() - now < 1.2 and t2.alive do
					local v1501 = v62()
					local v1502 = v60()

					if v1501 and v1502 then
						v1502.AssemblyLinearVelocity = Vector3.new(0, math.min(v1502.AssemblyLinearVelocity.Y, 0), 0)
						v1502.AssemblyAngularVelocity = Vector3.zero

						local Knockdown = v1502:FindFirstChild("Knockdown")

						if Knockdown then
							Knockdown:Destroy()
						end

						if v31("holdSpot") and CFrame_ and os.clock() - now < 0.5 and (v1502.Position - CFrame_.Position).Magnitude > 1.5 and (v1502.Position - CFrame_.Position).Magnitude < 40 then
							v1502.CFrame = CFrame_
						end

						if v1501.PlatformStand then
							v1501.PlatformStand = false
							pcall(function()
								v1501:ChangeState(Enum.HumanoidStateType.GettingUp)
							end)
						end
					end

					RunService.Heartbeat:Wait()
				end
			end)
		end)
	end
}

local t99

do
	t99 = {
		hits = 0,
		lastHit = 0,
		tool = function()
			for _, v in ipairs({
				v59(),
				LocalPlayer:FindFirstChildOfClass("Backpack")
			}) do
				if v then
					for _, child in ipairs(v:GetChildren()) do
						if child:IsA("Tool") and CollectionService:HasTag(child, "EggGameBat") then
							return child
						end
					end
				end
			end

			return nil
		end,
		target = function()
			local v1509 = v60()

			if not v1509 then
				return nil
			end

			local batWho = t3.batWho or "Players Carrying Fruit"
			local v1511
			local v1512 = v31("batReach") and 12 or 8
			local v1513

			for _, player in ipairs(Players:GetPlayers()) do
				if player ~= LocalPlayer and player.Character and t31.canHit(player) then
					local v1516 = batWho == "Everyone Near Me" or batWho == "Players Who Hit Me" and t31.hitBy[player] and os.clock() - t31.hitBy[player] < 30 or batWho == "Players Carrying Fruit" and player:GetAttribute("CarriedFruit") ~= nil
					local HumanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")
					local Humanoid = player.Character:FindFirstChildOfClass("Humanoid")

					if v1516 and HumanoidRootPart and Humanoid and Humanoid.Health > 0 then
						local Magnitude = (HumanoidRootPart.Position - v1509.Position).Magnitude

						if Magnitude < v1512 then
							v1511 = HumanoidRootPart
							v1512 = Magnitude
							v1513 = player
						end
					end
				end
			end

			return v1511, v1513
		end
	}
end

do
	t99.step = function()
		if not v31("batAura") or t15.carrying() then
			return
		end

		local v1520 = t99.tool()
		local v1521, v1522 = t99.target()

		if not v1520 or not v1521 then
			return
		end

		local v1523 = t16.held()

		if v1523 and v1523 ~= v1520 and v1523 ~= t16.axe() then
			return
		end

		if v45("batSwing", 1.05) then
			return
		end

		if v1523 ~= v1520 then
			t16.equip(v1520)
			task.wait(0.08)
		end

		t22.face(v1521.Position)
		pcall(function()
			v1520:Activate()
		end)
		t99.hits += 1
		t99.lastHit = os.clock()

		local ok = not (not not v31("batReach") and not not v1522)
		local BatHit

		if not ok then
			task.wait(0.06)

			local v1526 = v60()

			BatHit = t11.remote("BatHit")
			ok = not (not not v1526 and not not BatHit and not not v1521.Parent and (v1521.Position - v1526.Position).Magnitude <= 12.5)
		end

		if ok then
			task.wait(0.25)

			if v1523 and v1523 ~= v1520 and v1523.Parent then
				t16.equip(v1523)
			end
		else
			pcall(function()
				BatHit:FireServer(v1522)
			end)
			task.wait(0.25)

			if v1523 then
				if v1523 ~= v1520 and v1523.Parent then
					t16.equip(v1523)
				end
			end
		end

		if not t13.active() then
			task.wait(0.6)

			local v1527 = t99.drop()

			if v1527 and t44.pick(v1527) then
				t44.home()
			end
		end
	end
end

do
	t99.drop = function()
		if t15.carrying() or os.clock() - t99.lastHit > 6 then
			return nil
		end

		local v1528 = v60()

		if not v1528 then
			return nil
		end

		for _, v in ipairs(t44.list(true)) do
			if not v.mine and (v.pos - v1528.Position).Magnitude < 30 then
				return v
			end
		end

		return nil
	end
end

do
	t31 = {
		swings = setmetatable({}, {
			__mode = "k"
		}),
		hitBy = setmetatable({}, {
			__mode = "k"
		}),
		friends = setmetatable({}, {
			__mode = "k"
		}),
		marks = {},
		gotHit = 0,
		knocked = 0,
		dodged = 0,
		regrabbed = 0,
		lastBy = nil,
		regrabAt = 0,
		inForest = function(p242)
			local ok, result = pcall(function()
				return t11.mod("Zones").isPvP(p242)
			end)
			local v1533 = ok and result == true

			return v1533
		end,
		isFriend = function(p243)
			local v1534 = t31.friends[p243]

			if v1534 ~= nil then
				return v1534
			end

			local v1535, v1536 = t11.timed(3, LocalPlayer.IsFriendsWith, LocalPlayer, p243.UserId)

			t31.friends[p243] = v1535 and v1536 == true

			return t31.friends[p243]
		end,
		canHit = function(p244)
			local HumanoidRootPart = p244.Character and p244.Character:FindFirstChild("HumanoidRootPart")

			if not HumanoidRootPart then
				return false
			end

			if not v31("batFriends") and t31.isFriend(p244) then
				return false
			end

			if p244:GetAttribute("Dev") == true then
				return false
			end

			return t31.inForest(HumanoidRootPart.Position)
		end
	}
end

do
	t31.holdsBat = function(p245)
		local Tool = p245.Character and p245.Character:FindFirstChildOfClass("Tool")

		return Tool ~= nil and CollectionService:HasTag(Tool, "EggGameBat")
	end
end

do
	t31.hook = function()
		t98.hook()

		if t31.conn then
			return
		end

		local BatSwing = t11.remote("BatSwing")

		if not BatSwing or not BatSwing:IsA("RemoteEvent") then
			return
		end

		t31.conn = v34(BatSwing.OnClientEvent, function(p246)
			if typeof(p246) ~= "Instance" or not p246:IsA("Player") or p246 == LocalPlayer then
				return
			end

			t31.swings[p246] = os.clock()

			if v31("dodgeSwings") then
				local HumanoidRootPart = p246.Character and p246.Character:FindFirstChild("HumanoidRootPart")
				local v1541 = v60()

				if HumanoidRootPart and v1541 and (HumanoidRootPart.Position - v1541.Position).Magnitude < 14 and t31.inForest(v1541.Position) and not v45("dodge", 0.9) and t31.shift(HumanoidRootPart.Position, 9) then
					t31.dodged += 1
				end
			end
		end)
	end
end

t31.shift = function(p247, p248)
	t22.ignore(1.5)

	local v1542 = v60()
	local v1543 = v59()

	if not v1542 or not v1543 then
		return false
	end

	local v1544 = v66(v1542.Position - p247)

	if v1544.Magnitude < 0.1 then
		v1544 = -v66(v1542.CFrame.LookVector)
	end

	local raycastParams = RaycastParams.new()

	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.FilterDescendantsInstances = { v1543 }

	local hit = workspace:Raycast(v1542.Position, Vector3.new(0, -12, 0), raycastParams)
	local v1547 = hit and v1542.Position.Y - hit.Position.Y or 3

	for _, v in ipairs({
		0,
		35,
		-35,
		70,
		-70
	}) do
		local v1550 = CFrame.Angles(0, math.rad(v), 0) * v1544.Unit
		local hit2 = workspace:Raycast(v1542.Position + v1550 * p248 + Vector3.new(0, 6, 0), Vector3.new(0, -16, 0), raycastParams)
		local hit3 = workspace:Raycast(v1542.Position, v1550 * p248, raycastParams)

		if hit2 and not hit3 and math.abs(hit2.Position.Y - (v1542.Position.Y - v1547)) < 5 then
			local v1553 = hit2.Position + Vector3.new(0, v1547, 0)

			v1542.CFrame = CFrame.lookAt(v1553, v1553 + v66(v1542.CFrame.LookVector))

			return true
		end
	end

	return false
end

do
	t31.onHit = function(p249)
		t31.knocked += 1

		local v1554 = v60()
		local v1555
		local n31 = 18

		if v1554 then
			for k, swing in pairs(t31.swings) do
				local HumanoidRootPart = k.Parent and k.Character and k.Character:FindFirstChild("HumanoidRootPart")

				if HumanoidRootPart and os.clock() - swing < 0.8 then
					local Magnitude = (HumanoidRootPart.Position - v1554.Position).Magnitude

					if Magnitude < n31 then
						v1555 = k
						n31 = Magnitude
					end
				end
			end
		end

		local v1561 = t15.carrying()

		if v1555 then
			t31.gotHit += 1
			t31.hitBy[v1555] = os.clock()
			t31.lastBy = v1555.DisplayName

			if v31("hitAlert") then
				if not v45("hitAlert", 3) then
					v44("Combat", v1555.DisplayName .. " hit you with a bat" .. (v1561 and " and you dropped your fruit." or "."), "Warning")
				end
			end

			if v31("hookHit") and not v45("hookHitSend", 30) then
				t14.enqueue("Got Hit", "**By:** " .. v1555.DisplayName .. " (@" .. v1555.Name .. ")\n**Was Carrying Fruit:** " .. (v1561 and "Yes" or "No") .. "\n**Times Hit This Session:** " .. t31.gotHit, 15680580, false)
			end
		end

		if v1561 and v31("regrab") and p249 then
			t31.regrabAt = os.clock()
			t31.regrabPos = p249.Position
		end
	end
end

t31.regrabTarget = function()
	if v31("regrab") and t31.regrabPos then
		if not (os.clock() - t31.regrabAt > 8) and not t15.carrying() then
			local v1562
			local n32 = 30

			for _, v in ipairs(t44.list(true)) do
				local Magnitude = (v.pos - t31.regrabPos).Magnitude

				if Magnitude < n32 then
					v1562 = v
					n32 = Magnitude
				end
			end

			return v1562
		end
	end

	return nil
end

do
	t31.regrabStep = function()
		if t13.active() or os.clock() - t31.regrabAt < 0.5 then
			return
		end

		local v1567 = t31.regrabTarget()

		if v1567 then
			t31.regrabPos = nil

			if t44.pick(v1567) then
				t31.regrabbed += 1
			end
		end
	end
end

t31.dangerNear = function(p250)
	local v1568 = v60()

	if not v1568 then
		return nil
	end

	local v1569
	local v1570 = p250

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer and t31.holdsBat(player) then
			local HumanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")

			if HumanoidRootPart then
				local Magnitude = (HumanoidRootPart.Position - v1568.Position).Magnitude

				if Magnitude < v1570 then
					v1569 = HumanoidRootPart
					v1570 = Magnitude
				end
			end
		end
	end

	return v1569
end
t31.keepAwayStep = function()
	if not v31("keepAway") or not t15.carrying() then
		return
	end

	local v1575 = v60()

	if not v1575 or not t31.inForest(v1575.Position) then
		return
	end

	local v1576 = t31.dangerNear(11)

	if v1576 and not v45("keepAway", 1.2) and t31.shift(v1576.Position, 8) then
		t31.dodged += 1
	end
end
t31.chaseStep = function()
	if not v31("batChase") or not v31("batAura") or t13.active() or t15.carrying() then
		return
	end

	local v1577 = v60()
	local v1578 = v62()

	if not v1577 or not v1578 or not t31.inForest(v1577.Position) then
		return
	end

	local v1579
	local n33 = 70

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer and player:GetAttribute("CarriedFruit") ~= nil and t31.canHit(player) then
			local HumanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")

			if HumanoidRootPart then
				local Magnitude = (HumanoidRootPart.Position - v1577.Position).Magnitude

				if Magnitude < n33 then
					v1579 = HumanoidRootPart
					n33 = Magnitude
				end
			end
		end
	end

	if v1579 and n33 > 5 then
		v1578:MoveTo(v1579.Position)
	end
end
t31.espStep = function()
	for k, mark in pairs(t31.marks) do
		if not v31("batEsp") or not k.Parent or not t31.holdsBat(k) or not mark.Parent or mark.Adornee ~= k.Character then
			pcall(function()
				mark:Destroy()
			end)
			t31.marks[k] = nil
		end
	end

	if not v31("batEsp") then
		return
	end

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer and player.Character and t31.holdsBat(player) then
			if not t31.marks[player] then
				local Highlight = Instance.new("Highlight")

				Highlight.Name = "NeoxBat"
				Highlight.FillColor = Color3.fromRGB(239, 68, 68)
				Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
				Highlight.FillTransparency = 0.5
				Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				Highlight.Adornee = player.Character
				Highlight.Parent = player.Character
				t31.marks[player] = Highlight
			end
		end
	end
end

do
	t31.step = function()
		t31.hook()
		t31.keepAwayStep()
		t31.regrabStep()
		t31.chaseStep()
		t31.espStep()
	end
end

do
	t31.text = function()
		local v1590 = v60()
		local v1591 = v1590 and t31.inForest(v1590.Position)
		local n34 = 0
		local n35 = 0

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer and player.Character then
				local HumanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")

				if HumanoidRootPart and v1590 and (HumanoidRootPart.Position - v1590.Position).Magnitude < 60 then
					if t31.holdsBat(player) then
						n34 += 1
					end

					if player:GetAttribute("CarriedFruit") ~= nil then
						n35 += 1
					end
				end
			end
		end

		local v1597 = v1591 and "Yes" or "No"
		local gotHit = t31.gotHit
		local saved = t98.saved or 0

		return "In The Forest (Fights Allowed): " .. v1597 .. "\nNear Me: " .. n34 .. " With A Bat Out   " .. n35 .. " Carrying Fruit" .. "\nTimes Hit By Players: " .. gotHit .. "   Knockbacks Blocked: " .. saved .. "\nSwings Dodged: " .. t31.dodged .. "   Fruit Grabbed Back: " .. t31.regrabbed .. "\nMy Bat Swings: " .. (t99.hits or 0) .. "\nLast Hit By: " .. (t31.lastBy or "Nobody")
	end
end

local t100 = {
	swings = 0,
	tree = function()
		local v1601 = v60()

		if not v1601 then
			return nil
		end

		local v1602
		local n36 = 11

		for i = 1, t34.count() do
			local v1605 = t34.center(i)

			if v1605 and v66(v1605 - v1601.Position).Magnitude < 160 then
				for _, v in ipairs(t41.trees(i)) do
					local ok, result = pcall(function()
						return v:GetPivot().Position
					end)

					if ok then
						local v1610 = v66(v1601.Position - result).Magnitude - t41.radius(v)

						if v1610 < n36 then
							v1602 = v
							n36 = v1610
						end
					end
				end
			end
		end

		return v1602
	end
}

do
	t100.step = function()
		if v31("chopAura") then
			if not t41.current and not t15.carrying() and not t13.active() then
				local v1611 = t16.axe()
				local v1612 = v1611 and t100.tree()

				if not v1612 then
					return
				end

				if t16.held() ~= v1611 then
					t16.equip(v1611)
				end

				t22.face(v1612:GetPivot().Position)
				pcall(function()
					v1611:Activate()
				end)
				t100.swings += 1

				return
			end
		end
	end
end

local t101 = {
	orig = {}
}

do
	t101.antiVoid = function()
		if not v31("antiVoid") then
			return
		end

		local v1614 = v60()
		local v1615 = v62()

		if not v1614 or not v1615 or not (v1615.Health > 0) then
			t101.safe = nil

			return
		end

		if os.clock() - (t22.travelAt or 0) < 5 then
			t101.safe = nil

			return
		end

		if not (v1615.FloorMaterial == Enum.Material.Air or v1615.PlatformStand) then
			if not t101.safe or (v1614.Position - t101.safe).Magnitude > 3 then
				t101.safe = v1614.Position
			end

			return
		end

		if t101.safe and v1614.Position.Y < t101.safe.Y - 45 then
			t22.ignore(3)
			t22.stop()
			v1614.AssemblyLinearVelocity = Vector3.zero
			v1614.CFrame = CFrame.new(t101.safe + Vector3.new(0, 3, 0))
			t101.saves = (t101.saves or 0) + 1
			v44("Anti Void", "You were falling off the map, put you back.", "Warning")
		end
	end
end

t101.step = function()
	pcall(t101.antiVoid)

	local v1616 = v62()

	if not v1616 then
		return
	end

	if v31("wsOn") then
		t101.orig.ws = t101.orig.ws or v1616.WalkSpeed

		if v1616.WalkSpeed ~= v48(t3.ws, 24) then
			v1616.WalkSpeed = v48(t3.ws, 24)
		end
	elseif t101.orig.ws then
		v1616.WalkSpeed = t101.orig.ws
		t101.orig.ws = nil
	end

	if v31("jpOn") then
		t101.orig.jp = t101.orig.jp or v1616.JumpPower
		v1616.UseJumpPower = true

		if v1616.JumpPower ~= v48(t3.jp, 60) then
			v1616.JumpPower = v48(t3.jp, 60)
		end
	elseif t101.orig.jp then
		v1616.JumpPower = t101.orig.jp
		t101.orig.jp = nil
	end
end
t101.hook = function()
	if t101.hooked then
		return
	end

	t101.hooked = true
	v34(UserInputService.JumpRequest, function()
		if v31("infJump") then
			local v1617 = v62()

			if v1617 then
				v1617:ChangeState(Enum.HumanoidStateType.Jumping)
			end
		end
	end)
	v34(RunService.Stepped, function()
		if v31("noclip") then
			local v1618 = v59()

			if v1618 then
				for _, descendant in ipairs(v1618:GetDescendants()) do
					if descendant:IsA("BasePart") and descendant.CanCollide then
						descendant:SetAttribute("NeoxCol", true)
						descendant.CanCollide = false
					end
				end
			end
		elseif t101.wasNoclip and not t22.gliding then
			local v1621 = v59()

			if v1621 then
				for _, descendant in ipairs(v1621:GetDescendants()) do
					if descendant:IsA("BasePart") and descendant:GetAttribute("NeoxCol") then
						descendant:SetAttribute("NeoxCol", nil)
						descendant.CanCollide = true
					end
				end
			end
		end

		t101.wasNoclip = v31("noclip")
	end)
	v34(RunService.RenderStepped, function()
		if v31("espTracers") or next(t30.lines) then
			t30.tracers()
		end
	end)
	v34(RunService.Heartbeat, function()
		if not v31("fly") or t22.gliding then
			return
		end

		local v1624 = v62()
		local v1625 = v60()

		if not v1624 or not v1625 or not workspace.CurrentCamera then
			return
		end

		local MoveDirection = v1624.MoveDirection

		if MoveDirection.Magnitude > 0 then
			MoveDirection = Vector3.new(MoveDirection.X, workspace.CurrentCamera.CFrame.LookVector.Y * MoveDirection.Magnitude, MoveDirection.Z)
		end

		if UserInputService:IsKeyDown(Enum.KeyCode.Space) or v1624.Jump then
			MoveDirection += Vector3.new(0, 1, 0)
		elseif UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
			MoveDirection -= Vector3.new(0, 1, 0)
		end

		v1625.AssemblyLinearVelocity = MoveDirection.Magnitude > 0 and MoveDirection.Unit * v48(t3.flySpeed, 50) or Vector3.zero
	end)
end
t30 = {
	list = {},
	tick = 0,
	lines = {}
}

do
	t30.set = function(p251, p252, p253, p254, p255)
		local v1627 = t30.list[p251]

		if not v1627 or not v1627.gui.Parent or v1627.gui.Adornee ~= p252 then
			if v1627 then
				pcall(function()
					v1627.gui:Destroy()

					if v1627.hl then
						v1627.hl:Destroy()
					end
				end)
			end

			local BillboardGui = Instance.new("BillboardGui")

			BillboardGui.Name = "NeoxMark"
			BillboardGui.AlwaysOnTop = true
			BillboardGui.Size = UDim2.fromOffset(220, 36)
			BillboardGui.StudsOffset = Vector3.new(0, 3.5, 0)
			BillboardGui.MaxDistance = 100000
			BillboardGui.Adornee = p252

			local TextLabel = Instance.new("TextLabel")

			TextLabel.BackgroundTransparency = 1
			TextLabel.Size = UDim2.fromScale(1, 1)
			TextLabel.Font = Enum.Font.GothamBold
			TextLabel.TextSize = 13
			TextLabel.TextStrokeTransparency = 0.3
			TextLabel.TextWrapped = true
			TextLabel.Parent = BillboardGui
			BillboardGui.Parent = p252
			v1627 = {
				gui = BillboardGui,
				label = TextLabel
			}
			t30.list[p251] = v1627
		end

		if p255 and (not v1627.hl or not v1627.hl.Parent) then
			local Highlight = Instance.new("Highlight")

			Highlight.Name = "NeoxMarkGlow"
			Highlight.FillTransparency = 0.6
			Highlight.OutlineTransparency = 0
			Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			Highlight.Adornee = p255
			Highlight.Parent = p255
			v1627.hl = Highlight
		elseif not p255 and v1627.hl then
			pcall(function()
				v1627.hl:Destroy()
			end)
			v1627.hl = nil
		end

		if v1627.hl then
			v1627.hl.FillColor = p254
			v1627.hl.OutlineColor = p254
		end

		v1627.label.Text = p253
		v1627.label.TextColor3 = p254
		v1627.seen = t30.tick
	end
end

t30.part = function(p256)
	if p256:IsA("BasePart") then
		return p256
	end

	return p256.PrimaryPart or p256:FindFirstChildWhichIsA("BasePart", true)
end

do
	t30.step = function()
		t30.tick += 1

		local v1631 = v60()
		local v1632 = v48(t3.espDist, 1500)

		local function v1633(p257)
			return not v1631 or (p257 - v1631.Position).Magnitude > v1632
		end
		local function v1634(p258)
			return v1631 and math.floor((p258 - v1631.Position).Magnitude) or 0
		end

		if v31("espPlayers") then
			for _, player in ipairs(Players:GetPlayers()) do
				local Character = player ~= LocalPlayer and player.Character
				local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

				if HumanoidRootPart and not v1633(HumanoidRootPart.Position) then
					local attribute = player:GetAttribute("CarriedFruit")
					local DisplayName = player.DisplayName

					if v31("espDistance") then
						DisplayName ..= "  [" .. v1634(HumanoidRootPart.Position) .. "m]"
					end

					if attribute ~= nil then
						DisplayName ..= "\nCarrying: " .. tostring(attribute)
					end

					t30.set("p" .. player.UserId, Character:FindFirstChild("Head") or HumanoidRootPart, DisplayName, attribute ~= nil and Color3.fromRGB(255, 170, 40) or Color3.fromRGB(120, 190, 255), v31("espChams") and Character or nil)
				end
			end
		end

		if v31("espMutTrees") then
			for i = 1, math.max(t34.count(), 0) do
				for _, v in ipairs(t41.trees(i)) do
					local attribute = v:GetAttribute("Mutation")

					if type(attribute) == "string" and attribute ~= "" and attribute ~= "Normal" then
						local v1645 = t30.part(v)

						if v1645 and not v1633(v1645.Position) then
							t30.set(v, v1645, attribute .. " Tree" .. (v31("espDistance") and "  [" .. v1634(v1645.Position) .. "m]" or ""), Color3.fromRGB(200, 120, 255), nil)
						end
					end
				end
			end
		end

		if v31("espTraps") then
			local Traps = workspace:FindFirstChild("Traps")
			local ipairs_ = ipairs
			local children = Traps and Traps:GetChildren() or {}

			for _, child in ipairs_(children) do
				local v1651 = t30.part(child)

				if v1651 and not v1633(v1651.Position) then
					t30.set(child, v1651, "Bear Trap" .. (v31("espDistance") and "  [" .. v1634(v1651.Position) .. "m]" or ""), Color3.fromRGB(255, 70, 70), child)
				end
			end
		end

		if v31("espSnowy") then
			for i = 1, math.max(t34.count(), 0) do
				for _, v in ipairs(t41.trees(i)) do
					local v1655 = t89.kind(v)

					if v1655 then
						local v1656 = t30.part(v)

						if v1656 and not v1633(v1656.Position) then
							local attribute = v:GetAttribute("Mutation")

							t30.set(v, v1656, (v1655 == "Glow" and "Glowing Snowy " or "Snowy ") .. (type(attribute) == "string" and attribute ~= "" and attribute ~= "Normal" and attribute .. " " or "") .. "Tree (+" .. t89.worth(v1655) .. " Snow)" .. (v31("espDistance") and "  [" .. v1634(v1656.Position) .. "m]" or ""), v1655 == "Glow" and Color3.fromRGB(120, 230, 255) or Color3.fromRGB(235, 245, 255), nil)
						end
					end
				end
			end
		end

		if v31("espEggs") then
			for _, v in ipairs(t12.incubators()) do
				if t12.hasEgg(v) then
					local attribute = v:GetAttribute("EggMutation")
					local v1661 = t12.ready(v)
					local v1662 = t30.part(v)

					if v1662 and (v1661 or type(attribute) == "string" and attribute ~= "Normal" and attribute ~= "") then
						t30.set(v, v1662, (v1661 and "READY: " or "") .. t12.name(v:GetAttribute("EggTier")) .. (type(attribute) == "string" and attribute ~= "Normal" and attribute ~= "" and " (" .. attribute .. ")" or ""), v1661 and Color3.fromRGB(110, 255, 140) or Color3.fromRGB(200, 120, 255), nil)
					end
				end
			end

			for _, v in ipairs(t12.readyInPen()) do
				local v1665 = t30.part(v)

				if v1665 then
					t30.set(v, v1665, "Ready To Hatch", Color3.fromRGB(110, 255, 140), nil)
				end
			end
		end

		if v31("espHoliday") then
			for _, v in ipairs(t84.trees()) do
				local v1668 = t30.part(v)

				if v1668 and not v1633(v1668.Position) then
					t30.set(v, v1668, "Holiday Tree  [" .. v1634(v1668.Position) .. "m]", Color3.fromRGB(255, 90, 90), nil)
				end
			end

			for _, v in ipairs(t84.ground()) do
				local v1671 = t30.part(v.model)

				if v1671 and not v1633(v1671.Position) then
					t30.set(v.model, v1671, "Holiday Gift  [" .. v1634(v1671.Position) .. "m]", Color3.fromRGB(255, 215, 80), nil)
				end
			end
		end

		for k, v in pairs(t30.list) do
			if v.seen ~= t30.tick or not v.gui.Parent then
				pcall(function()
					v.gui:Destroy()

					if v.hl then
						v.hl:Destroy()
					end
				end)
				t30.list[k] = nil
			end
		end
	end
end

t30.tracers = function()
	local v1674 = v31("espTracers") and type(Drawing) == "table"
	local t102 = {}

	if v1674 and workspace.CurrentCamera then
		local v1676 = v60()
		local vector2 = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y - 40)

		for _, player in ipairs(Players:GetPlayers()) do
			local HumanoidRootPart = player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart")

			if HumanoidRootPart and v1676 and (HumanoidRootPart.Position - v1676.Position).Magnitude <= v48(t3.espDist, 1500) then
				local v1681, v1682 = workspace.CurrentCamera:WorldToViewportPoint(HumanoidRootPart.Position)
				local v1683 = t30.lines[player]

				if not v1683 then
					local ok, result = pcall(function()
						local Line = Drawing.new("Line")

						Line.Thickness = 1.5
						Line.Transparency = 1

						return Line
					end)

					v1683 = ok and result or nil
					t30.lines[player] = v1683
				end

				if v1683 then
					t102[player] = true
					v1683.From = vector2
					v1683.To = Vector2.new(v1681.X, v1681.Y)
					v1683.Color = player:GetAttribute("CarriedFruit") ~= nil and Color3.fromRGB(255, 170, 40) or Color3.fromRGB(120, 190, 255)
					v1683.Visible = v1682
				end
			end
		end
	end

	for k, line in pairs(t30.lines) do
		if not t102[k] then
			pcall(function()
				line:Remove()
			end)
			t30.lines[k] = nil
		end
	end
end
t30.clear = function()
	for k, v in pairs(t30.list) do
		pcall(function()
			v.gui:Destroy()

			if v.hl then
				v.hl:Destroy()
			end
		end)
		t30.list[k] = nil
	end

	for k, line in pairs(t30.lines) do
		pcall(function()
			line:Remove()
		end)
		t30.lines[k] = nil
	end
end
t44.huntText = function()
	local v1693, v1694 = t34.candidates()
	local v1695 = t34.target()
	local v1696 = (t3.zones[t34.NEAREST] and "Nearest" or v1694 and "Your Picks" or t2.avgDmg and "Smartest (Most Fruit XP Per Minute)" or "Best For My Strength (Measuring Damage)") .. " -> " .. t34.label(v1695)
	local v1697 = t34.rate(v1695)

	if v1697 then
		v1696 ..= "  (~" .. v55(v1697) .. " XP/min)"
	end

	if v1694 and #v1693 == 0 then
		v1696 = "None of your picked zones are ready, using " .. t34.label(v1695)
	end

	if t34.now and t34.now ~= v1695 and t13.active() then
		v1696 ..= "\nChopping Now: " .. t34.label(t34.now)
	end

	if v1694 and #v1693 > 1 then
		local t103 = {}

		for _, v in ipairs(v1693) do
			local v1701 = t34.folder(v)
			local Trees = v1701 and v1701:FindFirstChild("Trees")
			local v1703 = #t41.trees(v)
			local v1704

			if v1703 > 0 then
				v1704 = v1703 .. " Trees"
			elseif Trees and #Trees:GetChildren() > 0 then
				v1704 = "Growing Back"
			else
				v1704 = "Not Loaded"
			end

			table.insert(t103, "Zone " .. v .. ": " .. v1704)
		end

		v1696 ..= "\nYour Zones: " .. table.concat(t103, "  -  ")
	end

	local t104 = {}

	for k in pairs(t3.wantMuts) do
		table.insert(t104, k)
	end

	table.sort(t104)

	local n37 = 0

	if #t104 > 0 then
		local v1708 = t44.folder()
		local ipairs_ = ipairs
		local children = v1708 and v1708:GetChildren() or {}

		for _, child in ipairs_(children) do
			if child:IsA("Model") and t44.wanted(child) then
				n37 += 1
			end
		end
	end

	local treeMode = t3.treeMode or "Any Tree"
	local v1714 = #t104 > 0 and table.concat(t104, ", ")

	v1714 = v1714 or "Any"

	local pickMode = t3.pickMode or "All Fruit"
	local v1716 = #t104 > 0

	if v1716 then
		v1716 = "\nWanted Fruit On The Ground: " .. n37 .. "   Got This Session: " .. (t2.wantedGot or 0)
	end

	return "Zone: " .. v1696 .. "\nTree: " .. treeMode .. "\nMutation: " .. v1714 .. "\nPick Up: " .. pickMode .. (v1716 or "")
end

local t105

do
	t105 = {
		shop = function(p259, p260)
			local v1718 = t11.lobby()
			local v1719 = v1718 and v1718:FindFirstChild(p259) or workspace:FindFirstChild(p259)
			local Pad = v1719 and v1719:FindFirstChild("Pad")

			if Pad then
				if Pad:IsA("BasePart") then
					return Pad.Position
				end
			end

			if v1719 then
				local ok, result = pcall(function()
					return v1719:GetPivot().Position
				end)

				if ok then
					return result
				end
			end

			return p260
		end,
		board = function(p261)
			local Board = p261:FindFirstChild("Board")

			if Board and Board:IsA("BasePart") then
				return Board.Position
			end

			return p261:GetPivot().Position
		end,
		wanted = function()
			local v1724 = v31("autoIncubators") or v31("autoPen") or v31("autoTrainUp") or v31("autoAxe") or v31("autoBestAxe")

			return v1724 or v31("autoGarden") or v31("autoMount") or v31("autoRide") or v31("autoTrail") or v31("autoWearTrail") or v31("autoXmas") or v31("autoFreeGift")
		end
	}
end

do
	t105.next = function()
		local v1725 = t76.affordableSign()

		if v1725 then
			local v1726 = t76.kind(v1725)
			local v1727 = v1726 == "Incubator"

			if v1727 then
				v1727 = (v1725:GetAttribute("Locked") == true and "Unlocking" or "Upgrading") .. " incubator " .. tostring(v1725:GetAttribute("Slot") or "")
			end

			v1727 = v1727 or "Upgrading your " .. v1726:lower()

			local attribute = v1725:GetAttribute("Price")
			local attribute2 = v1725:GetAttribute("Level")

			local function v1730()
				return not v1725.Parent or v1725:GetAttribute("Price") ~= attribute or v1725:GetAttribute("Level") ~= attribute2 or v1725:GetAttribute("Locked") == true
			end

			return {
				key = "sign" .. v1725:GetFullName(),
				name = v1727,
				pos = t105.board(v1725),
				near = 6,
				cd = 12,
				first = function()
					if t76.buy(v1725) then
						local now = os.clock()

						while os.clock() - now < 2 and not v1730() do
							task.wait(0.1)
						end
					end

					if not v1730() then
						return false
					end

					t2.upgrades += 1

					return true
				end,
				run = function()
					if t76.buy(v1725) then
						local now = os.clock()

						while os.clock() - now < 2.5 and not v1730() do
							task.wait(0.1)
						end

						if v1730() then
							t2.upgrades += 1
						end
					end
				end,
				check = v1730
			}
		end

		if v337("autoAxe") and t76.axeReady() and not v45("errAxe") then
			return {
				key = "errAxe",
				name = "Buying a better axe",
				pos = t105.shop("AxeShop", Vector3.new(24.8, 0, -25.5)),
				cd = 20,
				run = t76.axe
			}
		end

		if v337("autoBestAxe") and t76.needBestAxe() then
			if not v45("errBestAxe") then
				return {
					key = "errBestAxe",
					name = "Equipping your best axe",
					pos = t105.shop("AxeShop", Vector3.new(24.8, 0, -25.5)),
					cd = 60,
					run = t76.bestAxe,
					check = function()
						return not t76.needBestAxe()
					end
				}
			end
		end

		if v337("autoGarden") and not v45("errGarden") then
			local v1733 = t76.gardenNext()

			if v1733 then
				return {
					key = "errGarden",
					name = "Upgrading your mutation garden",
					pos = t105.board(v1733),
					near = 8,
					cd = 15,
					run = t76.garden
				}
			end
		end

		local MountShop = t105.shop("MountShop", Vector3.new(25, 0, 22.4))

		if v337("autoMount") and not v45("errMount") then
			local v1735 = t79.bestMountToBuy()

			if v1735 then
				local u1736 = false
				local t106 = {
					key = "errMount",
					name = "Buying the " .. tostring(v1735.DisplayName or v1735.Key) .. " mount",
					pos = MountShop,
					cd = 30,
					run = function()
						local MountShop2, v1739 = t11.invoke("MountShop", "Buy", v1735.Key)

						if MountShop2 and v1739 == true then
							u1736 = true
							t2.bought += 1
							v44("Mount Shop", "Bought " .. tostring(v1735.DisplayName or v1735.Key) .. ".", "Success")
						end
					end,
					check = function()
						return u1736
					end
				}

				return t106
			end
		end

		if v337("autoRide") and not v45("errRide") then
			local v1740 = t79.bestMountOwned()

			if v1740 and v47("EquippedMount") ~= v1740.Key then
				return {
					key = "errRide",
					name = "Riding your best mount",
					pos = MountShop,
					cd = 60,
					run = function()
						t11.invoke("MountShop", "Equip", v1740.Key)
					end,
					check = function()
						return v47("EquippedMount") == v1740.Key
					end
				}
			end
		end

		local TrailShop = t105.shop("TrailShop", Vector3.new(-66.3, 0, 18))

		if v337("autoTrail") and not v45("errTrail") then
			local v1742 = t79.bestTrailToBuy()

			if v1742 then
				return {
					key = "errTrail",
					name = "Buying a better trail",
					pos = TrailShop,
					cd = 30,
					run = function()
						t11.fire("Trail", "buy", v1742.Key)
						task.wait(1)
					end,
					check = function()
						local v1743 = t79.bestTrailToBuy()
						local v1744 = not v1743 or v1743.Key ~= v1742.Key

						if v1744 then
							t2.bought += 1
						end

						return v1744
					end
				}
			end
		end

		if v337("autoWearTrail") and not v45("errWear") then
			local v1745 = t79.bestTrailOwned()

			if v1745 and v47("Trail") ~= v1745.Key then
				return {
					key = "errWear",
					name = "Wearing your best trail",
					pos = TrailShop,
					cd = 60,
					run = function()
						t11.fire("Trail", "wear", v1745.Key)
						task.wait(1)
					end,
					check = function()
						return v47("Trail") == v1745.Key
					end
				}
			end
		end

		if t79.xmasWanted() and not v45("errXmas") then
			return {
				key = "errXmas",
				name = "Shopping at the Christmas shop",
				pos = t105.shop("ChristmasShop", Vector3.new(-106.5, 0, -1)),
				cd = 20,
				run = t79.xmasStep
			}
		end

		if v31("autoFreeGift") and not (v47("FreeGiftClaimed") == true or v45("errGift")) then
			return {
				key = "errGift",
				name = "Claiming the free gift",
				pos = t105.shop("FreeGiftChest", Vector3.new(67, 0, -24)),
				cd = 300,
				run = t83.freeGift,
				check = function()
					return v47("FreeGiftClaimed") == true
				end
			}
		end

		return nil
	end
end

t105.run = function()
	if t15.carrying() then
		return false
	end

	local v1746 = t105.next()

	if not v1746 then
		return false
	end

	t73.reset()
	t13.note = v1746.name
	t2.tried[v1746.key] = os.clock() + (v1746.cd or 20)

	if v1746.first then
		local ok, result = pcall(v1746.first)

		if ok and result then
			t105.fails = t105.fails or {}
			t105.fails[v1746.key] = nil

			return true
		end
	end

	local token = {}

	t105.token = token
	task.delay(25, function()
		if t105.token == token then
			t22.stop()
		end
	end)
	t11.stage("errand: " .. tostring(v1746.name))

	local v1750 = t22.to(v1746.pos, v1746.near or 7)

	t105.token = nil

	local v1751 = false

	if v1750 then
		pcall(v1746.run)
		task.wait(0.3)
		v1751 = true

		if v1746.check then
			local ok, result = pcall(v1746.check)

			v1751 = ok and result == true
		end
	end

	t105.fails = t105.fails or {}

	local v1754 = tostring(v1746.key):gsub("^sign.*", "sign")

	if v1751 then
		t105.fails[v1746.key] = nil
	else
		local v1755 = (t105.fails[v1746.key] or 0) + 1

		t105.fails[v1746.key] = v1755

		if v1755 >= 2 then
			local v1756 = math.min(60 * 2 ^ (v1755 - 2), 900)

			t2.tried[v1746.key] = os.clock() + v1756

			if not v45("errNote" .. v1754, 300) then
				v44("Auto Farm", (v1750 and "The game didn't accept: " .. v1746.name or "Couldn't get to: " .. v1746.name) .. ". Skipping it for " .. v50(v1756) .. " and farming meanwhile.", "Warning")
			end
		end
	end

	return true
end

do
	t13.active = function()
		return v31("autoGiant") or v31("autoTitan") or v31("autoPlant") or v31("autoRescue") and t91.active() or t84.wanted() or (v31("snowFirst") or v31("autoSnowman")) and t89.open() or v31("fullFarm") or v31("autoChop") or v31("autoPickup") or v31("autoFeed") or v31("autoTake") or v31("autoPlace") or v31("autoHatch") or v31("autoTrain") or v31("autoSell") or v31("grabGiants") or t105.wanted()
	end
end

do
	t13.needTime = function(p262)
		local v1757 = t34.center(p262) or t34.guess(p262)
		local v1758 = v60()
		local _, v1760 = t34.rate(p262)
		local v1761 = math.min(v48(v1760, 0), 90)

		if not t22.walking() then
			return 15 + v1761 + (v1758 and (v1758.Position - v1757).Magnitude or 300) / t22.speed()
		end

		local v1762 = math.max(v1757.X - 80, 0) / 12
		local v1763

		if v1758 and t22.inForest(v1758.Position) then
			v1763 = v1762 + math.abs(v1758.Position.X - v1757.X) / 14
		else
			v1763 = v1762 + 15
		end

		return 30 + v1761 + v1763
	end
end

t13.allowed = function(p263)
	if not t2.alive then
		return false
	end

	if p263 == "chop" then
		return v337("autoChop") or v31("snowFirst") and t89.open()
	end

	if p263 == "feed" then
		return v337("autoFeed") or t12.manual == true
	end

	return t13.active()
end

do
	t13.weakForNext = function()
		local v1764 = t34.best() + 1

		return v1764 <= t34.count() and t34.folder(v1764) ~= nil and t15.force() < t34.req(v1764)
	end
end

do
	t13.step = function()
		t13.beat = os.clock()
		t11.stage("farm: deciding")

		if not t13.active() then
			t13.note = nil
			t73.reset()
			task.wait(0.3)

			return
		end

		if t13.pauseUntil and os.clock() < t13.pauseUntil then
			t13.note = "Paused while you move yourself (back in " .. math.ceil(t13.pauseUntil - os.clock()) .. "s)"
			t73.reset()
			task.wait(0.3)

			return
		end

		if not v64() then
			t13.note = "Waiting for your character"
			t73.reset()
			task.wait(1)

			return
		end

		if not t15.plot() then
			t13.note = "Waiting for your base to load"
			task.wait(1)

			return
		end

		local TutorialStep = v47("TutorialStep")

		if v337("autoGiant") and t26.live() and not t15.carrying() then
			t73.reset()
			t26.step()

			return
		end

		if v337("autoTitan") and not t15.carrying() and t28.live() then
			t73.reset()
			t28.step()

			return
		end

		if t15.carrying() then
			t73.reset()
			t44.home()

			return
		end

		local v1766 = t31.regrabTarget()

		if v1766 then
			if os.clock() - t31.regrabAt > 0.5 then
				t31.regrabPos = nil
				t73.reset()

				if t44.pick(v1766) then
					t31.regrabbed += 1
					t44.home()
				end

				return
			end
		end

		if v337("autoRescue") and t91.active() and t91.step() then
			return
		end

		if v337("autoSnowman") and t89.open() and t89.canBuild() and not v45("snowBuild", 5) and t89.buildStep() then
			return
		end

		if t84.wanted() and t84.step() then
			t73.reset()

			return
		end

		if TutorialStep == "PlacePet" and #t16.pets() > 0 and not v45("tutPet", 6) then
			t73.reset()
			t12.placePet()

			return
		end

		local v1767 = t16.cap("Pets") <= #t16.pets()

		if v1767 and t62.enabled() and not v45("fullSell", 20) then
			t73.reset()
			t62.run(false)

			return
		end

		if v1767 and v31("hookPetsFull") and not v45("petsFullHook", 900) then
			t14.enqueue("Pet Bag Is Full", "**Pets:** " .. #t16.pets() .. " / " .. t16.cap("Pets") .. "\nSell some pets or turn on Auto Sell so eggs can keep hatching.", 16347926, true)
		end

		if v1767 and not v45("petsFullWarn", 120) then
			v44("Auto Farm", "Your pet inventory is full. Turn on Auto Sell Pets or sell some pets so eggs can hatch.", "Warning")
		end

		if v337("autoHatch") and not v1767 and #t12.readyInPen() > 0 and not v45("hatch", 4) then
			t73.reset()
			t12.hatch()

			return
		end

		if v337("autoEquipBest") then
			t54.equipBest(false)
		end

		if v337("autoPlace") and #t16.eggs() > 0 and t12.penMax() > #t12.pen() and not v45("place") then
			t73.reset()
			t12.place()

			return
		end

		if v337("autoTake") and t16.cap("Eggs") > #t16.eggs() then
			local v1768 = t12.takeable()

			if v1768 then
				t73.reset()
				t12.take(v1768)

				return
			end
		end

		if v31("feedChestnuts") and #t12.chestnuts() > 0 and not v45("chestnutWait", 0) then
			t73.reset()

			if not t12.feedChestnut() then
				t2.tried.chestnutWait = os.clock() + 20
			end

			return
		end

		local v1769 = math.max(v48(t3.feedAt, 1), 1) <= #t16.fruits() or t16.cap("Fruits") - 1 <= #t16.fruits() or not v337("autoChop") or t11.curtainClosed()

		if v337("autoFeed") and v1769 and t12.feedFruit() and #t12.feedable() > 0 and not v45("feedWait") then
			t73.reset()

			if not t12.feed() then
				t2.tried.feedWait = os.clock() + 5
			end

			return
		end

		if t62.due() then
			t73.reset()
			t62.run(false)

			return
		end

		if t105.run() then
			return
		end

		if v337("autoPlant") and t96.due() and not v45("garden", 10) then
			t73.reset()
			t96.step()

			return
		end

		local v1770 = t16.cap("Fruits") - 1 <= #t16.fruits()

		if v1770 and not v45("fruitFullWarn", 120) then
			if #t12.feedList() == 0 then
				v44("Auto Farm", "Your fruit bag is full (" .. #t16.fruits() .. "/" .. t16.cap("Fruits") .. ") of fruit the farm is told to keep (chestnuts, kept mutations or giant fruit). Feed some yourself or change the Feeding filters.", "Warning")
			elseif not v337("autoFeed") then
				v44("Auto Farm", "Your fruit bag is full. Turn on Auto Feed Eggs or free some space.", "Warning")
			end
		end

		if v1770 and v337("autoChop") and not v337("autoTrain") then
			t13.note = "Fruit bag is full (" .. #t16.fruits() .. "/" .. t16.cap("Fruits") .. "), chopping paused until there is space"
		end

		local v1771 = not t11.curtainClosed() and t11.curtainIn() > t13.needTime(t34.target())

		if v31("batAura") and not t15.carrying() then
			local v1772 = t99.drop()

			if v1772 then
				t73.reset()

				if t44.pick(v1772) then
					t44.home()
				end

				return
			end
		end

		if not v1770 and v1771 then
			if next(t3.wantMuts) ~= nil and (v337("autoPickup") or v337("autoChop")) then
				local v1773, v1774, v1775 = ipairs(t44.list(v31("pickAnyFruit"), true))

				for _, v in v1773, v1774, v1775 do
					if t44.wanted(v.model) then
						t73.reset()

						if t44.pick(v) then
							t44.home()
						end

						return
					end
				end
			end

			if v337("grabGiants") then
				local v1778, v1779, v1780 = ipairs(t44.list(v31("pickAnyFruit"), true))

				for _, v in v1778, v1779, v1780 do
					if t44.special(v.model) then
						t73.reset()

						if t44.pick(v) then
							t44.home()
						end

						return
					end
				end
			end

			if v337("autoPickup") or v337("autoChop") then
				local v1783 = t44.list(v337("autoPickup") and v31("pickAnyFruit"))

				if #v1783 > 0 then
					t73.reset()

					if t44.pick(v1783[1]) then
						t44.home()
					end

					return
				end
			end
		end

		if v31("snowFirst") and t89.open() and v1771 and not v1770 and t89.chopStep() then
			return
		end

		local why = TutorialStep == nil and v337("autoTrain") and t73.forced(v1770) or nil

		t73.why = why

		if v1770 and not why and v337("autoTrain") then
			t73.why = "fruit bag is full (" .. #t16.fruits() .. "/" .. t16.cap("Fruits") .. ")"
		end

		local v1785 = false

		if v337("autoChop") and v1771 and not why and not v1770 then
			local v1786 = t41.ownTree()
			local v1787 = t34.order()
			local v1788 = v1787[1] or t34.target()

			if not v1786 then
				local v1789 = t3.treeMode ~= nil and t3.treeMode ~= "Any Tree" or next(t3.wantMuts) ~= nil
				local v1790
				local v1791
				local v1792, v1793, v1794 = ipairs(v1787)
				local v1795 = geniter(v1792, v1793, v1794)

				while true do
					local v1796 = table.pack(v1795())

					if not v1796[1] then
						break
					end

					local v1797 = v1796[3]
					local v1798 = t41.pick(v1797)

					if v1798 then
						if v1789 and not t41.isMut(v1798) then
							if not v1790 then
								v1790 = v1798
								v1791 = v1797
							end
						else
							v1786 = v1798
							v1788 = v1797

							break
						end
					end
				end

				if not v1786 and v1790 then
					v1786 = v1790
					v1788 = v1791
				end

				if not v1786 and v31("skipBusyTrees") then
					local v1799, v1800, v1801 = ipairs(v1787)
					local v1802 = geniter(v1799, v1800, v1801)

					while true do
						local v1803 = table.pack(v1802())

						if v1803[1] then
							local v1804 = v1803[3]
							local v1805 = t41.pick(v1804, true)

							if v1805 then
								v1786 = v1805
								v1788 = v1804

								break
							end
						else
							break
						end
					end
				end

				if not v1786 then
					local v1806, v1807, v1808 = ipairs(v1787)
					local v1809 = geniter(v1806, v1807, v1808)

					while true do
						local v1810 = table.pack(v1809())

						if not v1810[1] then
							break
						end

						local v1811 = v1810[3]

						if not t34.isEmpty(v1811) and #t41.trees(v1811) == 0 then
							if t41.loadZone(v1811) then
								local v1812 = t41.pick(v1811)

								if v1812 then
									v1786 = v1812
									v1788 = v1811
								end
							end

							if not v1786 then
								t34.markEmpty(v1811)
							end

							break
						end
					end
				end
			end

			if v1786 then
				t73.reset()
				t34.now = v1788

				local v1813, v1814 = t41.run(v1786)

				t41.result(v1788, v1813)

				if v1813 and t44.after(v1814) then
					t44.home()
				end

				return
			end

			v1785 = true

			local n38 = 0
			local v1816, v1817, v1818 = ipairs(v1787)

			for _, v in v1816, v1817, v1818 do
				n38 += #t41.trees(v)
			end

			if n38 > 0 and t3.treeMode == "Mutated Trees Only" then
				t13.note = "Waiting for a mutated tree in your zones"
			else
				t13.note = #v1787 > 1 and "All " .. #v1787 .. " zones are chopped, waiting for trees to grow back" or "Waiting for trees in " .. t34.label(v1788)
			end
		elseif v337("autoChop") and not v1771 then
			v1785 = true
			t13.note = "Trees are resetting, back in " .. math.ceil(math.max(t11.curtainOpensIn(), t11.curtainIn(), 0)) .. "s"
		end

		if v1785 and v337("autoTrain") and not why then
			t73.why = "no trees to chop right now"
		end

		if v337("autoTrain") then
			t73.step()

			return
		end

		if not v1785 then
			t13.note = v1770 and "Fruit bag is full, waiting for space" or "Nothing to do right now"
		end

		task.wait(0.3)
	end
end

t13.status = function()
	if t13.active() then
		return t13.note or "Starting"
	end

	return "Off"
end

local t107

do
	t107 = {
		snapshot = function()
			t2.start = {
				cash = t15.cash(),
				force = t15.force(),
				points = t15.points()
			}
			t2.startClock = os.clock()
			t2.chopped = 0
			t2.fruits = 0
			t2.fed = 0
			t2.taken = 0
			t2.placed = 0
			t2.hatched = 0
			t2.sold = 0
			t2.upgrades = 0
			t2.bought = 0
			t2.claims = 0
			t2.giants = 0
			t2.mutatedPets = 0
			t2.best = nil
			t2.bestTier = nil
			table.clear(t2.recent)
			table.clear(t2.byTier)
		end,
		perHour = function(p264)
			return p264 / math.max((os.clock() - t2.startClock) / 60, 1) * 60
		end,
		session = function()
			local v1822 = t15.cash() - v48(t2.start.cash, t15.cash())
			local v1823 = t15.force() - v48(t2.start.force, t15.force())
			local t108 = {
				"Time Farming: " .. v50(os.clock() - t2.startClock),
				"Cash Made: $" .. v55(v1822) .. "  ($" .. v55(t107.perHour(v1822)) .. "/h)",
				"Strength Gained: " .. v55(v1823) .. "  (" .. v55(t107.perHour(v1823)) .. "/h)",
				"Trees Chopped: " .. t2.chopped .. "  |  Fruit Collected: " .. t2.fruits .. "  |  Secured: " .. (t2.secured or 0),
				"Fruit Fed: " .. t2.fed .. "  |  Eggs Taken: " .. t2.taken,
				"Eggs Placed: " .. t2.placed .. "  |  Pets Hatched: " .. t2.hatched,
				"Mutated Pets: " .. t2.mutatedPets .. "  |  Giant Fruit: " .. t2.giants,
				"Pets Sold: " .. t2.sold .. "  |  Upgrades: " .. t2.upgrades,
				"Items Bought: " .. t2.bought .. "  |  Rewards Claimed: " .. t2.claims,
				"Wanted Mutations: " .. (t2.wantedGot or 0) .. "  |  Titan Swings: " .. t28.hits,
				"Holiday Trees: " .. t84.chopped .. "  |  Gifts Opened: " .. t84.opened,
				"Snowy Trees: " .. t89.chopped .. "  |  Snow Earned: " .. v55(t89.earned) .. "  |  Snowman Parts: " .. t89.built,
				"Best Pet: " .. tostring(t2.best or "None yet")
			}

			return table.concat(t108, "\n")
		end,
		tiers = function()
			local v1838 = t11.cfg()
			local t109 = {}
			local Tiers = v1838 and v1838.Tiers or {}

			for _, Tier in ipairs(Tiers) do
				if t2.byTier[Tier] then
					table.insert(t109, Tier .. ": " .. t2.byTier[Tier])
				end
			end

			return #t109 > 0 and table.concat(t109, "\n") or "No pets hatched yet"
		end
	}
end

do
	t107.recent = function()
		return #t2.recent > 0 and table.concat(t2.recent, "\n") or "No pets hatched yet"
	end
end

t107.server = function()
	local n39 = 0

	pcall(function()
		n39 = math.floor(LocalPlayer:GetNetworkPing() * 1000 + 0.5)
	end)

	local t110 = {
		"Players: " .. #Players:GetPlayers() .. " / " .. Players.MaxPlayers,
		"Ping: " .. n39 .. " ms",
		"Server Age: " .. v50(workspace.DistributedGameTime),
		"Your Session: " .. v50(os.clock() - t2.startClock)
	}

	return table.concat(t110, "\n")
end

do
	t14.request = function()
		return type(request) == "function" and request or type(http_request) == "function" and http_request or type(syn) == "table" and syn.request or nil
	end
end

t14.queue = {}
t14.sent = 0
t14.avatar = function()
	if t14.avatarUrl ~= nil then
		local avatarUrl = t14.avatarUrl or nil

		return avatarUrl
	end

	t14.avatarUrl = false

	local v1849, v1850 = t11.timed(8, function()
		return game:HttpGet("https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds=" .. LocalPlayer.UserId .. "&size=150x150&format=Png&isCircular=false")
	end)
	local v1851 = v1849 and v71(v1850)
	local imageUrl = v1851 and type(v1851.data) == "table" and v1851.data[1] and v1851.data[1].imageUrl

	if type(imageUrl) == "string" and imageUrl:match("^https://") then
		t14.avatarUrl = imageUrl
	end

	local avatarUrl = t14.avatarUrl or nil

	return avatarUrl
end
t14.images = {}

do
	t14.theme = function()
		if t14.themeMod == nil then
			local ok, result = pcall(function()
				local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
				local Theme = PlayerScripts and PlayerScripts:FindFirstChild("Client") and PlayerScripts.Client:FindFirstChild("UI") and PlayerScripts.Client.UI:FindFirstChild("Theme")

				return Theme and require(Theme)
			end)

			t14.themeMod = ok and type(result) == "table" and result or false
		end

		local themeMod = t14.themeMod or nil

		return themeMod
	end
end

do
	t14.icon = function(p265, p266)
		local v1859 = t14.theme()

		if not v1859 or not p266 then
			return nil
		end

		local ok, result = pcall(function()
			if p265 == "pet" then
				return v1859.petIcon(p266)
			end

			if p265 == "egg" then
				return v1859.eggIcon(p266)
			end

			return v1859.packIcon("Food", p266)
		end)
		local v1862 = ok and type(result) == "string" and result or nil

		return v1862
	end
end

do
	t14.imageUrl = function(p267)
		local match = p267 and tostring(p267):match("(%d+)")

		if not match then
			return nil
		end

		if t14.images[match] ~= nil then
			local v1864 = t14.images[match] or nil

			return v1864
		end

		t14.images[match] = false

		local v1865, v1866 = t11.timed(8, function()
			return game:HttpGet("https://thumbnails.roblox.com/v1/assets?assetIds=" .. match .. "&returnPolicy=PlaceHolder&size=420x420&format=Png&isCircular=false")
		end)
		local v1867 = v1865 and v71(v1866)
		local imageUrl = v1867 and type(v1867.data) == "table" and v1867.data[1] and v1867.data[1].imageUrl

		if type(imageUrl) == "string" and imageUrl:match("^https://") then
			t14.images[match] = imageUrl
		end

		local v1869 = t14.images[match] or nil

		return v1869
	end
end

do
	t14.build = function(p268, p269, p270, p271, p272)
		local match = tostring(t3.hookPing or ""):match("^%s*(%d+)%s*$")
		local t111 = {}
		local t112 = {}
		local v1873 = p269 or ""

		for match2 in (tostring(v1873) .. "\n"):gmatch("([^\n]*)\n") do
			local match3, v1876 = match2:match("^%*%*(.-):%*%*%s*(.+)$")

			if match3 and v1876 and not v31("hookPlain") and #t111 < 24 then
				table.insert(t111, {
					name = match3,
					value = v1876:sub(1, 1000),
					inline = #v1876 < 40
				})
			elseif match2 ~= "" then
				table.insert(t112, match2)
			end
		end

		local v1877 = math.floor((os.clock() - t2.startClock) / 60)
		local t113 = {
			title = p268,
			description = #t112 > 0 and table.concat(t112, "\n"):sub(1, 3900) or nil,
			color = p270 or 9133302,
			fields = #t111 > 0 and t111 or nil,
			author = {
				name = tostring(LocalPlayer.DisplayName) .. " (@" .. tostring(LocalPlayer.Name) .. ")"
			},
			thumbnail = p272 and t14.imageUrl(p272) and {
				url = t14.imageUrl(p272)
			} or nil,
			footer = {
				text = "NEOX HUB  |  Chop a Tree and Grow an Egg  |  " .. #Players:GetPlayers() .. "/" .. Players.MaxPlayers .. " players  |  session " .. math.floor(v1877 / 60) .. "h " .. v1877 % 60 .. "m"
			},
			timestamp = DateTime.now():ToIsoDate()
		}

		return {
			username = "NEOX HUB",
			content = p271 and v31("hookPingOn") and match and "<@" .. match .. ">" or nil,
			embeds = { t113 }
		}
	end
end

do
	t14.post = function(p273, p274)
		local v1879 = t14.request()

		if not v1879 then
			return false, "Your executor can't send webhooks."
		end

		local json = HttpService:JSONEncode(p274)

		for i = 1, 3 do
			local v1882, v1883 = t11.timed(15, v1879, {
				Url = p273,
				Method = "POST",
				Headers = {
					["Content-Type"] = "application/json"
				},
				Body = json
			})

			if not v1882 then
				return false, tostring(v1883)
			end

			local v1884 = type(v1883) == "table" and tonumber(v1883.StatusCode) or 204

			if v1884 ~= 429 then
				if v1884 >= 400 then
					return false, "Discord said " .. v1884 .. " (check your webhook link)"
				end

				t14.sent += 1

				return true
			end

			local v1885 = v71(type(v1883) == "table" and v1883.Body or "")

			task.wait(math.clamp(v48(v1885 and v1885.retry_after, 2), 0.5, 10))
		end

		return false, "Discord is busy, try again."
	end
end

t14.send = function(p275, p276, p277, p278, p279)
	local webhook = t3.webhook
	local v1887 = tostring(webhook or "")
	local v1888 = tostring(t3.webhookRare or "")

	if p278 and v1888:match("^https://discord") then
		v1887 = v1888
	end

	if not v1887:match("^https://") then
		return false, "Paste your Discord webhook link first."
	end

	if t14.request() then
		return t14.post(v1887, t14.build(p275, p276, p277, p278, p279))
	end

	return false, "Your executor can't send webhooks."
end
t14.enqueue = function(p280, p281, p282, p283, p284)
	if #t14.queue >= 20 then
		table.remove(t14.queue, 1)
	end

	table.insert(t14.queue, {
		p280,
		p281,
		p282,
		p283,
		p284
	})
end
task.spawn(function()
	while t2.alive do
		local v1889 = table.remove(t14.queue, 1)

		if v1889 then
			pcall(t14.send, v1889[1], v1889[2], v1889[3], v1889[4], v1889[5])
			task.wait(1.2)
		else
			task.wait(0.5)
		end
	end
end)

do
	t14.progressText = function()
		local t114 = {
			"**Cash:** $" .. v55(t15.cash()),
			"**Strength:** " .. v55(t15.force()),
			"**Income:** $" .. v55(t15.income()) .. "/s",
			"**Time Points:** " .. v55(t15.points()),
			"**Best Zone:** " .. t34.label(t34.best()),
			"**Doing:** " .. tostring(t13.status())
		}

		for match in (t107.session() .. "\n"):gmatch("([^\n]*)\n") do
			for match2 in (match .. "  |  "):gmatch("(.-)  |  ") do
				local match3, v1894 = match2:match("^%s*(.-):%s*(.+)$")

				if match3 and v1894 then
					table.insert(t114, "**" .. match3 .. ":** " .. v1894)
				end
			end
		end

		return table.concat(t114, "\n")
	end
end

local t115

t115 = {
	bars = {},
	seen = {},
	gui = nil,
	holder = function()
		if t115.gui and t115.gui.Parent then
			return t115.gui
		end

		local Folder = Instance.new("Folder")

		Folder.Name = "NeoxTreeBars"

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
			Folder.Parent = hui
		end) then
			Folder.Parent = LocalPlayer:WaitForChild("PlayerGui")
		end

		t115.gui = Folder

		return Folder
	end,
	color = function(p285)
		if p285 > 0.6 then
			return Color3.fromRGB(74, 222, 128), Color3.fromRGB(34, 197, 94)
		end

		if p285 > 0.3 then
			return Color3.fromRGB(250, 204, 21), Color3.fromRGB(234, 179, 8)
		end

		return Color3.fromRGB(248, 113, 113), Color3.fromRGB(239, 68, 68)
	end,
	trunk = function(p286)
		local TrunkBase = p286:FindFirstChild("TrunkBase")

		if TrunkBase and TrunkBase:IsA("BasePart") then
			return TrunkBase
		end

		local Trunk = p286:FindFirstChild("Trunk", true)

		if Trunk and Trunk:IsA("BasePart") then
			return Trunk
		end

		return p286.PrimaryPart or p286:FindFirstChildWhichIsA("BasePart", true)
	end,
	make = function(p287)
		local v1900 = t115.trunk(p287)

		if not v1900 then
			return nil
		end

		local ok, result = pcall(function()
			return p287:GetBoundingBox()
		end)
		local v1903 = ok and result.Position.Y - v1900.Position.Y or 3
		local BillboardGui = Instance.new("BillboardGui")

		BillboardGui.Name = "NeoxTreeBar"
		BillboardGui.AlwaysOnTop = true
		BillboardGui.LightInfluence = 0
		BillboardGui.Size = UDim2.fromOffset(150, 12)
		BillboardGui.StudsOffset = Vector3.new(0, math.clamp(v1903, 0, 40), 0)
		BillboardGui.MaxDistance = 250
		BillboardGui.Adornee = v1900

		local Frame = Instance.new("Frame")

		Frame.Size = UDim2.fromScale(1, 1)
		Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
		Frame.BackgroundTransparency = 0.55
		Frame.BorderSizePixel = 0
		Frame.ClipsDescendants = true
		Frame.Parent = BillboardGui

		local UICorner = Instance.new("UICorner")

		UICorner.CornerRadius = UDim.new(1, 0)
		UICorner.Parent = Frame

		local UIStroke = Instance.new("UIStroke")

		UIStroke.Color = Color3.fromRGB(255, 255, 255)
		UIStroke.Transparency = 0.6
		UIStroke.Thickness = 1.5
		UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		UIStroke.Parent = Frame

		local Frame2 = Instance.new("Frame")

		Frame2.Size = UDim2.fromScale(1, 1)
		Frame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame2.BackgroundTransparency = 0.3
		Frame2.BorderSizePixel = 0
		Frame2.Parent = Frame

		local UICorner2 = Instance.new("UICorner")

		UICorner2.CornerRadius = UDim.new(1, 0)
		UICorner2.Parent = Frame2

		local Frame3 = Instance.new("Frame")

		Frame3.Size = UDim2.fromScale(1, 1)
		Frame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame3.BorderSizePixel = 0
		Frame3.ZIndex = 2
		Frame3.Parent = Frame

		local UICorner3 = Instance.new("UICorner")

		UICorner3.CornerRadius = UDim.new(1, 0)
		UICorner3.Parent = Frame3

		local UIGradient = Instance.new("UIGradient")

		UIGradient.Rotation = 90
		UIGradient.Parent = Frame3
		BillboardGui.Parent = t115.holder()

		return {
			gui = BillboardGui,
			card = Frame,
			stroke = UIStroke,
			fill = Frame3,
			trail = Frame2,
			grad = UIGradient,
			frac = 1
		}
	end,
	update = function(p288, p289, p290)
		local TweenService = game:GetService("TweenService")
		local v1914 = v48(p289:GetAttribute("Health"), 0)
		local frac = math.clamp(v1914 / math.max(v48(p289:GetAttribute("MaxHealth"), v1914), 1), 0, 1)
		local v1916, v1917 = t115.color(frac)

		p288.grad.Color = ColorSequence.new(v1916, v1917)
		p288.stroke.Color = p290 and Color3.fromRGB(167, 139, 250) or Color3.fromRGB(255, 255, 255)
		p288.stroke.Transparency = p290 and 0.2 or 0.6

		if math.abs(frac - p288.frac) > 0.0005 then
			TweenService:Create(p288.fill, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Size = UDim2.fromScale(frac, 1)
			}):Play()
			TweenService:Create(p288.trail, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, 0, false, 0.3), {
				Size = UDim2.fromScale(frac, 1)
			}):Play()
			p288.frac = frac
		end
	end,
	drop = function(p291)
		local v1918 = t115.bars[p291]

		t115.bars[p291] = nil

		if not v1918 then
			return
		end

		local TweenService = game:GetService("TweenService")

		pcall(function()
			TweenService:Create(v1918.fill, TweenInfo.new(0.15), {
				Size = UDim2.fromScale(0, 1)
			}):Play()
			TweenService:Create(v1918.trail, TweenInfo.new(0.3), {
				Size = UDim2.fromScale(0, 1)
			}):Play()

			for _, descendant in ipairs(v1918.card:GetDescendants()) do
				if descendant:IsA("TextLabel") then
					TweenService:Create(descendant, TweenInfo.new(0.35), {
						TextTransparency = 1
					}):Play()
				elseif descendant:IsA("Frame") then
					TweenService:Create(descendant, TweenInfo.new(0.35), {
						BackgroundTransparency = 1
					}):Play()
				elseif descendant:IsA("UIStroke") then
					TweenService:Create(descendant, TweenInfo.new(0.35), {
						Transparency = 1
					}):Play()
				end
			end

			TweenService:Create(v1918.card, TweenInfo.new(0.35), {
				BackgroundTransparency = 1
			}):Play()
		end)
		task.delay(0.45, function()
			pcall(function()
				v1918.gui:Destroy()
			end)
		end)
	end,
	step = function()
		local t116 = {}
		local v1923 = v60()

		if v31("hpBar") or v31("hpBarAll") then
			if t41.current and t41.current.Parent then
				t116[t41.current] = true
			end

			if v1923 then
				local t117 = {}

				for _, v in ipairs(CollectionService:GetTagged("FruitTree")) do
					if v:IsA("Model") and v.Parent and t41.standing(v) then
						local ok, result = pcall(function()
							return v:GetPivot().Position
						end)

						if ok then
							local Magnitude = (result - v1923.Position).Magnitude
							local v1930 = v48(v:GetAttribute("Health"), 0)
							local v1931 = t115.seen[v]

							if v1931 and v1930 < v1931[1] then
								t115.seen[v] = {
									v1930,
									os.clock()
								}
							elseif not v1931 or v1931[1] < v1930 then
								t115.seen[v] = {
									v1930,
									v1931 and v1931[2] or 0
								}
							end

							local v1932 = t115.seen[v][2] > 0 and os.clock() - t115.seen[v][2] < 4

							if v31("hpBar") and v1932 and Magnitude < 18 then
								t116[v] = true
							elseif v31("hpBarAll") and Magnitude < 70 then
								table.insert(t117, {
									v,
									Magnitude
								})
							end
						end
					end
				end

				table.sort(t117, function(p292, p293)
					return p292[2] < p293[2]
				end)

				for i = 1, math.min(#t117, 12) do
					t116[t117[i][1]] = true
				end
			end
		end

		for k in pairs(t115.bars) do
			if not t116[k] or not k.Parent or not t41.standing(k) then
				t115.drop(k)
			end
		end

		for k in pairs(t116) do
			if k.Parent and t41.standing(k) then
				local v1936 = t115.bars[k]

				if not v1936 or not v1936.gui.Parent then
					v1936 = t115.make(k)
					t115.bars[k] = v1936
				end

				if v1936 then
					pcall(t115.update, v1936, k, k == t41.current)
				end
			end
		end

		for k in pairs(t115.seen) do
			if not k.Parent then
				t115.seen[k] = nil
			end
		end
	end,
	clear = function()
		for k, bar in pairs(t115.bars) do
			pcall(function()
				bar.gui:Destroy()
			end)
			t115.bars[k] = nil
		end

		if t115.gui then
			pcall(function()
				t115.gui:Destroy()
			end)
			t115.gui = nil
		end
	end
}

local t118

do
	t118 = {
		lastReport = os.clock(),
		zone = nil,
		fruitAdded = function(p294)
			task.wait(0.1)

			if not p294 or not p294.Parent or not p294:IsA("Model") then
				return
			end

			if p294.Name:find("^Giant") and not t44.ours(p294) and (v31("alertGiant") or v31("hookGiantSpawn")) then
				local v1941 = t44.value(p294)
				local v1942 = t34.at(p294:GetPivot().Position)
				local v1943 = v1942 and t34.label(v1942) or "the forest"

				if v31("alertGiant") then
					v44("Giant Fruit", p294.Name .. " appeared in " .. v1943 .. "!", "Success")
				end

				if v31("hookGiantSpawn") then
					local _, v1945, v1946 = t44.value(p294)

					t14.enqueue("Giant Fruit Appeared", "**Fruit:** " .. tostring(v1946) .. "\n**Giant:** +" .. v48(v1945, 0) .. "%\n**Where:** " .. v1943 .. "\n**XP:** " .. v55(v1941), 16096779, true, t14.icon("fruit", v1946))
				end
			end

			local ok, result = pcall(function()
				return p294:GetPivot().Position
			end)

			if not ok then
				return
			end

			local attribute = p294:GetAttribute("DropFrom")

			if typeof(attribute) == "Vector3" then
				result = attribute
			end

			if t41.lastPos and v66(result - t41.lastPos).Magnitude < 40 then
				if t41.current then
					t44.mine[p294] = os.clock()

					return
				elseif os.clock() - (t41.fellAt or 0) < 4 then
					t44.mine[p294] = os.clock()
				end
			end
		end,
		treeFell = function(p295, p296)
			if p296 == LocalPlayer or typeof(p296) == "Instance" and p296 == v59() then
				t2.chopped += 1
				t2.lastProgress = os.clock()
			end
		end,
		backpack = function(p297)
			if not p297 then
				return
			end

			v34(p297.ChildAdded, function(p298)
				task.wait(0.2)
				t54.onNew(p298)
			end)
		end,
		lastForce = nil,
		crowdSince = nil,
		crowd = function()
			if not v31("crowdHop") or not v31("fullFarm") and not v31("autoChop") then
				t118.crowdSince = nil

				return
			end

			local v1950 = t34.center(t34.target())

			if not v1950 then
				return
			end

			local n40 = 0

			for _, player in ipairs(Players:GetPlayers()) do
				local HumanoidRootPart = player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart")

				if HumanoidRootPart and v66(HumanoidRootPart.Position - v1950).Magnitude < 90 then
					n40 += 1
				end
			end

			if v48(t3.crowdMax, 3) < n40 and not t15.carrying() then
				t118.crowdSince = t118.crowdSince or os.clock()

				if os.clock() - t118.crowdSince > 90 then
					t118.crowdSince = nil
					v44("Server", "Too many players in your zone, finding a quieter server.", "Info")
					t118.hop(true)
				end
			else
				t118.crowdSince = nil
			end
		end
	}
end

do
	t118.goals = function()
		if not v31("fullFarm") then
			return
		end

		local v1955 = v48(t3.stopAfterMins, 0)
		local v1956

		if v1955 > 0 and t2.farmStart and v1955 * 60 <= os.clock() - t2.farmStart then
			v1956 = "Farmed for " .. v1955 .. " minutes"
		elseif v48(t3.stopAtForce, 0) > 0 then
			local v1957 = t15.force()

			if v48(t3.stopAtForce, 0) <= v1957 then
				v1956 = "Reached " .. v55(t3.stopAtForce) .. " Strength"
			end
		end

		if v1956 and t13.stopAll then
			t13.stopAll()
			v44("Auto Farm", "Stopped: " .. v1956 .. ".", "Success")

			if v31("hookReport") or v31("hookStuck") or v31("hookGoal") then
				t14.enqueue("Goal Reached, Farm Stopped", "**Reason:** " .. v1956 .. "\n" .. t14.progressText(), 2278750, true)
			end
		end
	end
end

do
	t118.trap = function()
		local v1958 = v59()
		local attribute = v1958 and v1958:GetAttribute("Trapped")

		if attribute and not t118.wasTrapped then
			t2.trapped = (t2.trapped or 0) + 1

			if v31("trapAlert") then
				v44("Anti Trap", "You got caught in a bear trap!", "Warning")
			end

			if v31("hookTrapped") then
				t14.enqueue("Caught In A Bear Trap", "**Times Trapped This Session:** " .. t2.trapped .. "\n**Carrying Fruit:** " .. (t15.carrying() and "Yes" or "No") .. "\n**Doing:** " .. tostring(t13.status()), 15680580, false)
			end
		end

		t118.wasTrapped = attribute and true or false
	end
end

t118.diag = function()
	local v1960 = v60()
	local v1961 = v62()
	local t119 = {}

	if v1960 then
		if v1960.Anchored then
			table.insert(t119, "anchored")
		end
	else
		table.insert(t119, "no character")
	end

	local v1963

	if v1961 then
		if v1961.Sit then
			table.insert(t119, "sitting")
		end

		if v1961.PlatformStand then
			table.insert(t119, "knocked")
		end

		table.insert(t119, "walk " .. math.floor(v1961.WalkSpeed))

		local insert = table.insert
		local v1965 = tostring(v1961:GetState()):gsub("Enum.HumanoidStateType.", "")

		insert(t119, v1965)

		if v47("Training") == true then
			table.insert(t119, "training")
		end

		v1963 = v59()

		if v1963 then
			if v1963:GetAttribute("MountRidden") then
				table.insert(t119, "on mount")
			end
		end
	else
		if v47("Training") == true then
			table.insert(t119, "training")
		end

		v1963 = v59()

		if v1963 and v1963:GetAttribute("MountRidden") then
			table.insert(t119, "on mount")
		end
	end

	if t22.forcedWalk then
		table.insert(t119, "forced walking")
	end

	if t22.learnedCap then
		table.insert(t119, "speed cap " .. t22.learnedCap)
	end

	table.insert(t119, "pullbacks " .. t22.snaps)

	return table.concat(t119, ", ")
end

do
	t118.respawn = function(p299)
		local v1966 = v62()

		if not v1966 or v1966.Health <= 0 then
			return
		end

		t2.respawns = (t2.respawns or 0) + 1
		v44("Auto Farm", "The farm keeps getting stuck (" .. p299 .. "), respawning your character to fix it.", "Warning")
		t22.softReset()
		pcall(function()
			v1966.Health = 0
		end)
	end
end

t118.gotStuck = function(p300)
	t2.farmRestarts = (t2.farmRestarts or 0) + 1
	t2.lastStuck = p300 .. " [" .. t118.diag() .. "]"
	t118.restarts = t118.restarts or {}
	table.insert(t118.restarts, os.clock())

	while #t118.restarts > 0 and os.clock() - t118.restarts[1] > 600 do
		table.remove(t118.restarts, 1)
	end

	if #t118.restarts >= 2 and not v45("stuckRespawn", 180) then
		task.delay(1, t118.respawn, p300)
	end

	if v31("hookStuck") and not v45("hookStuckFix", 120) then
		t14.enqueue("Auto Farm Got Stuck", "**Fixed:** " .. p300 .. "\n**Times This Session:** " .. t2.farmRestarts, 16347926, false)
	end

	if v31("stuckRejoin") and #t118.restarts >= 3 then
		if t118.rejoin and not v45("stuckRejoinGo", 300) then
			v44("Auto Farm", "The farm got stuck 3 times in 10 minutes, rejoining the server to fix it.", "Warning")

			if v31("hookStuck") then
				t14.enqueue("Rejoining The Server", "The farm got stuck 3 times in 10 minutes.", 16347926, true)
			end

			task.delay(2, function()
				pcall(t118.rejoin)
			end)
		end
	end
end

do
	t118.stageGuard = function()
		if not t13.active() then
			return
		end

		local v1967 = tostring(t11.stageName or "")
		local v1968 = os.clock() - v48(t11.stageAt, os.clock())
		local v1969 = v1967:find("^move:") and 50 or v1967:find("^farm:") and 30 or v1967:find("^errand:") and 45 or nil

		if v1969 and v1969 < v1968 and not v45("stageFix", 20) then
			local v1970 = "Stuck on step \"" .. v1967 .. "\" for " .. math.floor(v1968) .. "s"

			t11.stage("farm: restarting")
			t13.beat = os.clock()
			t5.Brain = nil
			t22.softReset()
			t34.empty = {}
			v37("Brain", 0.03, t13.step)
			v44("Auto Farm", v1970 .. ", restarted the farm.", "Warning")
			t118.gotStuck(v1970)
		end
	end
end

do
	t118.stuck = function()
		pcall(t118.stageGuard)

		local v1971 = v60()
		local stuckNote = tostring(t13.note or "")

		if not t13.active() or not v1971 then
			t118.stuckSince = nil

			return
		end

		local v1973 = stuckNote:find("^Chopping") and os.clock() - v48(t41.lastDmg, 0) < 25

		if not (stuckNote:find("^Paused") or stuckNote:find("^Training") or v1973 or stuckNote:find("^Waiting") or stuckNote:find("^Trees are") or stuckNote:find("^All ") or stuckNote:find("^Nothing") or stuckNote:find("^Fruit bag") or stuckNote:find("^Feeding") or stuckNote:find("^Hatching")) and stuckNote == t118.stuckNote then
			if t118.stuckPos and not ((v1971.Position - t118.stuckPos).Magnitude > 4) then
				if os.clock() - t118.stuckSince > 45 and not v45("stuckFix", 45) then
					t118.stuckSince = os.clock()

					local v1974 = t44.folder()
					local Position = v1971.Position
					local ipairs_ = ipairs
					local children = v1974 and v1974:GetChildren() or {}

					for _, child in ipairs_(children) do
						local ok, result = pcall(function()
							return child:GetPivot().Position
						end)

						if ok and (result - Position).Magnitude < 20 then
							t44.bad[child] = os.clock() + 90
						end
					end

					t13.beat = os.clock()
					t5.Brain = nil
					t22.softReset()
					t34.empty = {}

					for k in pairs(t2.tried) do
						if type(k) == "string" and (k:find("^sign") or k:find("^err")) then
							t2.tried[k] = math.max(v48(t2.tried[k], 0), os.clock() + 120)
						end
					end

					pcall(function()
						v62():UnequipTools()
					end)
					t13.note = nil
					v37("Brain", 0.03, t13.step)
					v44("Auto Farm", "The farm stood still on \"" .. stuckNote .. "\" too long, so it skipped that and kept going.", "Warning")
					t118.gotStuck("Stood still on " .. stuckNote)
				end

				return
			end
		end

		local Position = v1971.Position
		local now = os.clock()

		t118.stuckNote = stuckNote
		t118.stuckPos = Position
		t118.stuckSince = now
	end
end

t118.brain = function()
	if t13.active() and t13.beat and os.clock() - t13.beat > 120 and not v45("brainRestart", 120) then
		t13.beat = os.clock()
		t5.Brain = nil
		t22.softReset()
		t34.empty = {}

		for k in pairs(t2.tried) do
			if type(k) == "string" and (k:find("^sign") or k:find("^err")) then
				t2.tried[k] = math.max(v48(t2.tried[k], 0), os.clock() + 120)
			end
		end

		v37("Brain", 0.03, t13.step)
		v44("Auto Farm", "The farm got stuck on something, restarted it.", "Warning")
		t118.gotStuck("The farm froze, restarted it")
	end
end

do
	t118.step = function()
		pcall(t118.brain)
		pcall(t118.stuck)
		pcall(t22.recover)
		pcall(t118.trap)
		pcall(t118.goals)

		local v1986 = t15.force()

		if t118.lastForce and t118.lastForce < v1986 then
			t2.lastProgress = os.clock()
		end

		t118.lastForce = v1986
		pcall(t118.crowd)

		local v1987 = t34.best()

		if t118.zone and t118.zone < v1987 then
			v44("New Zone", "You're strong enough for " .. t34.label(v1987) .. "!", "Success")

			if v31("hookZone") then
				t14.enqueue("New Zone Unlocked", "**Zone:** " .. t34.label(v1987) .. "\n**Strength:** " .. v55(t15.force()), 2278750, true)
			end
		end

		t118.zone = v1987

		if v31("hookReport") then
			local v1988 = os.clock() - t118.lastReport

			if v48(t3.hookEvery, 30) * 60 <= v1988 then
				t118.lastReport = os.clock()
				t14.enqueue("Progress Report", t14.progressText(), 3900150)
			end
		end

		local v1989 = tostring(t13.note or "")

		if v1989:find("^Training") or v1989:find("^Paused") or v1989:find("^Waiting") or v1989:find("^All ") or v1989:find("^Trees are") or v1989:find("^Nothing") or v1989:find("^Fruit bag") or t11.curtainClosed() then
			t118.noProg = os.clock()
		elseif v337("autoChop") and t13.active() and os.clock() - math.max(t2.lastProgress, v48(t118.noProg, 0)) > 180 and not v45("noProgFix", 180) then
			t118.noProg = os.clock()
			t2.lastProgress = os.clock()
			t13.beat = os.clock()
			t5.Brain = nil
			t22.softReset()
			v37("Brain", 0.03, t13.step)
			t118.gotStuck("Nothing chopped for 3 minutes on " .. v1989)
			v44("Auto Farm", "Nothing got chopped for 3 minutes, restarted the farm.", "Warning")
		end

		if v31("fullFarm") and t13.active() and os.clock() - t2.lastProgress > 240 then
			t2.lastProgress = os.clock()

			if v31("hookStuck") then
				t14.enqueue("Auto Farm Got Stuck", "Nothing happened for 4 minutes." .. (v31("resetStuck") and " Resetting your character." or "") .. "\n**Doing:** " .. t13.status(), 16347926, true)
			end

			if v31("resetStuck") then
				local v1990 = v62()

				if v1990 then
					t22.stop()
					v1990.Health = 0
				end
			end
		end
	end
end

local t120

t120 = {
	tags = {},
	marks = {},
	carriers = function()
		for k, mark in pairs(t120.marks) do
			if not v31("carrierEsp") or not k.Parent or k:GetAttribute("CarriedFruit") == nil or not mark.Parent or mark.Adornee ~= k.Character then
				pcall(function()
					mark:Destroy()
				end)
				t120.marks[k] = nil
			end
		end

		if not v31("carrierEsp") then
			return
		end

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer and player.Character and player:GetAttribute("CarriedFruit") ~= nil and not t120.marks[player] then
				local Highlight = Instance.new("Highlight")

				Highlight.Name = "NeoxCarrier"
				Highlight.FillColor = Color3.fromRGB(255, 170, 40)
				Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
				Highlight.FillTransparency = 0.45
				Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				Highlight.Adornee = player.Character
				Highlight.Parent = player.Character
				t120.marks[player] = Highlight
			end
		end
	end
}

do
	t120.clear = function()
		for k, tag in pairs(t120.tags) do
			pcall(function()
				tag:Destroy()
			end)
			t120.tags[k] = nil
		end
	end
end

local t121

t121 = {
	gui = nil,
	body = nil,
	remove = function()
		if t121.gui then
			pcall(function()
				t121.gui:Destroy()
			end)
			t121.gui = nil
			t121.body = nil
		end
	end,
	build = function()
		if t121.gui and t121.gui.Parent then
			return
		end

		local ScreenGui = Instance.new("ScreenGui")

		ScreenGui.Name = "NeoxFarmInfo"
		ScreenGui.ResetOnSpawn = false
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

		Frame.Position = UDim2.new(0, 14, 0.3, 0)
		Frame.Size = UDim2.fromOffset(270, 0)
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

		local u2008 = false
		local u2009
		local u2010

		Frame.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				local Position = Frame.Position
				local Position2 = input.Position

				u2008 = true
				u2009 = Position
				u2010 = Position2
			end
		end)
		Frame.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				u2008 = false
			elseif input.UserInputType == Enum.UserInputType.Touch then
				u2008 = false

				return
			end
		end)
		table.insert(t4, UserInputService.InputChanged:Connect(function(input)
			if u2008 then
				if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
					local v2013 = input.Position - u2010

					Frame.Position = UDim2.new(u2009.X.Scale, u2009.X.Offset + v2013.X, u2009.Y.Scale, u2009.Y.Offset + v2013.Y)
				end
			end
		end))
		t121.gui = ScreenGui
		t121.body = TextLabel2
	end
}

do
	t121.step = function()
		if not v31("overlay") then
			t121.remove()

			return
		end

		t121.build()

		if not t121.body then
			return
		end

		local v2014 = t15.cash() - v48(t2.start.cash, t15.cash())
		local v2015 = t15.force() - v48(t2.start.force, t15.force())

		t121.body.Text = table.concat({
			"Now: " .. t13.status(),
			"Cash: $" .. v55(t15.cash()) .. "  (+$" .. v55(t107.perHour(v2014)) .. "/h)",
			"Strength: " .. v55(t15.force()) .. "  (+" .. v55(t107.perHour(v2015)) .. "/h)",
			"Zone: " .. t34.label(t34.target()),
			"Trees: " .. t2.chopped .. "  |  Fed: " .. t2.fed .. "  |  Hatched: " .. t2.hatched,
			"Fruit: " .. #t16.fruits() .. "  |  Eggs: " .. #t16.eggs() .. "  |  Pets: " .. #t16.pets(),
			"Time: " .. v50(os.clock() - t2.startClock)
		}, "\n")
	end
end

do
	t120.step = function()
		if not v31("fruitEsp") then
			t120.clear()

			return
		end

		local v2016 = t44.folder()
		local v2017 = v60()
		local t122 = {}
		local children = v2016 and v2016:GetChildren() or {}

		for _, child in ipairs(children) do
			local isModel = child:IsA("Model") and t44.prompt(child)

			if isModel and isModel.Enabled then
				t122[child] = true

				local BillboardGui = t120.tags[child]

				if not BillboardGui or not BillboardGui.Parent then
					BillboardGui = Instance.new("BillboardGui")
					BillboardGui.Name = "NeoxFruitEsp"
					BillboardGui.AlwaysOnTop = true
					BillboardGui.Size = UDim2.fromOffset(200, 34)
					BillboardGui.StudsOffset = Vector3.new(0, 3, 0)
					BillboardGui.MaxDistance = 2000

					local TextLabel = Instance.new("TextLabel")

					TextLabel.BackgroundTransparency = 1
					TextLabel.Size = UDim2.fromScale(1, 1)
					TextLabel.Font = Enum.Font.GothamBold
					TextLabel.TextSize = 13
					TextLabel.TextStrokeTransparency = 0.3
					TextLabel.Parent = BillboardGui
					BillboardGui.Adornee = child.PrimaryPart or child:FindFirstChildWhichIsA("BasePart", true)
					BillboardGui.Parent = child
					t120.tags[child] = BillboardGui
				end

				local TextLabel = BillboardGui:FindFirstChildOfClass("TextLabel")

				if TextLabel then
					local _, v2027 = t44.value(child)

					TextLabel.Text = child.Name .. "  [" .. (v2017 and math.floor((child:GetPivot().Position - v2017.Position).Magnitude) or 0) .. "m]" .. (t44.ours(child) and "  (Yours)" or "")
					TextLabel.TextColor3 = t44.ours(child) and Color3.fromRGB(110, 255, 140) or v2027 and v2027 > 0 and Color3.fromRGB(255, 200, 60) or Color3.fromRGB(235, 235, 245)
				end
			end
		end

		for k, tag in pairs(t120.tags) do
			if not t122[k] then
				pcall(function()
					tag:Destroy()
				end)
				t120.tags[k] = nil
			end
		end
	end
end

local t123

t123 = {
	fovSaved = nil,
	fov = function()
		if not workspace.CurrentCamera then
			return
		end

		if v31("fovOn") then
			t123.fovSaved = t123.fovSaved or workspace.CurrentCamera.FieldOfView
			workspace.CurrentCamera.FieldOfView = v48(t3.fov, 90)
		elseif t123.fovSaved then
			workspace.CurrentCamera.FieldOfView = t123.fovSaved
			t123.fovSaved = nil
		end
	end,
	bright = function(p301)
		if p301 then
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
		elseif t2.lightSaved then
			for k, v in pairs(t2.lightSaved) do
				pcall(function()
					Lighting[k] = v
				end)
			end

			t2.lightSaved = nil
		end
	end
}

do
	t123.particles = function(p302)
		if p302 then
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
end

do
	t123.graphics = function(p303)
		if not p303 or t2.gfxSaved then
			if not p303 and t2.gfxSaved then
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

		t11.fire("Settings", "LowGraphics", p303 and true or false)
		t11.fire("Settings", "MutationEffects", not p303)
	end
end

do
	t123.setting = function(p304, p305)
		t11.fire("Settings", p304, p305)
	end
end

do
	t123.others = function()
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer and player.Character then
				for _, descendant in ipairs(player.Character:GetDescendants()) do
					if descendant:IsA("BasePart") or descendant:IsA("Decal") then
						pcall(function()
							descendant.LocalTransparencyModifier = v31("hideOthers") and 1 or 0
						end)
					end
				end
			end
		end
	end
end

local t124

t124 = {
	plots = {},
	pets = {},
	conns = {},
	saved = setmetatable({}, {
		__mode = "k"
	}),
	one = function(p306, p307)
		if p306:IsA("BasePart") or p306:IsA("Decal") or p306:IsA("Texture") then
			pcall(function()
				p306.LocalTransparencyModifier = p307 and 1 or 0
			end)
		elseif p306:IsA("BillboardGui") or p306:IsA("SurfaceGui") or p306:IsA("ParticleEmitter") or p306:IsA("Beam") or p306:IsA("Trail") or p306:IsA("Light") or p306:IsA("Highlight") or p306:IsA("ProximityPrompt") then
			if p307 then
				if t124.saved[p306] == nil then
					t124.saved[p306] = p306.Enabled
				end

				pcall(function()
					p306.Enabled = false
				end)
			elseif t124.saved[p306] ~= nil then
				local v2042 = t124.saved[p306]

				t124.saved[p306] = nil
				pcall(function()
					p306.Enabled = v2042
				end)
			end
		end
	end
}

do
	t124.apply = function(p308, p309, p310)
		if t124.conns[p310] then
			t124.conns[p310]:Disconnect()
			t124.conns[p310] = nil
		end

		t124.one(p308, p309)

		for i, descendant in ipairs(p308:GetDescendants()) do
			t124.one(descendant, p309)

			if i % 400 == 0 then
				task.wait()
			end
		end

		if p309 then
			t124.conns[p310] = p308.DescendantAdded:Connect(function(descendant)
				task.defer(t124.one, descendant, true)
			end)
		end
	end
end

t124.step = function()
	local v2045 = v31("hidePetsOthers") or v31("hidePens")

	if not (t2.othersSent ~= nil or v2045) then
		t2.othersSent = false
	end

	if t2.othersSent ~= v2045 then
		t2.othersSent = v2045
		t11.fire("Settings", "HideOthersPets", v2045)
	end

	local Plots = workspace:FindFirstChild("Plots")
	local v2047 = t15.plot()
	local children = Plots and Plots:GetChildren() or {}

	for _, child in ipairs(children) do
		if child ~= v2047 then
			local v2051 = v31("hidePens")

			if t124.plots[child] ~= v2051 and (v2051 or t124.plots[child] ~= nil) then
				t124.apply(child, v2051, child)
				t124.plots[child] = v2051
				t124.pets[child] = v2051 or nil
			end

			local Pets = child:FindFirstChild("Pets")
			local v2053 = v2045

			if Pets and not v2051 then
				if (t124.pets[child] or false) ~= v2053 then
					t124.apply(Pets, v2053, Pets)
					t124.pets[child] = v2053
				end
			end
		end
	end

	for k in pairs(t124.plots) do
		if not k.Parent then
			local pets = t124.pets

			t124.plots[k] = nil
			pets[k] = nil

			if t124.conns[k] then
				t124.conns[k]:Disconnect()
				t124.conns[k] = nil
			end
		end
	end
end
t124.treeState = setmetatable({}, {
	__mode = "k"
})
t124.treesStep = function()
	local current = v31("hideOtherTrees") and t41.current and t41.current.Parent and t41.current or nil

	for _, v in ipairs(CollectionService:GetTagged("FruitTree")) do
		local attribute = v:GetAttribute("OnlyFor")

		if v:IsA("Model") and (type(attribute) ~= "number" or attribute == LocalPlayer.UserId) then
			local v2060 = current ~= nil and v ~= current

			if (t124.treeState[v] or false) ~= v2060 then
				t124.treeState[v] = v2060
				t124.apply(v, v2060, v)
			end
		end
	end
end

do
	t124.clear = function()
		t3.hidePens = false
		t3.hidePetsOthers = false
		t3.hideOtherTrees = false
		pcall(t124.step)
		pcall(t124.treesStep)

		for k, conn in pairs(t124.conns) do
			pcall(function()
				conn:Disconnect()
			end)
			t124.conns[k] = nil
		end
	end
end

local v2063, hop

do
	local function v2065(p311)
		local v2066 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p311)
		local v2067, v2068 = t11.timed(10, function()
			return game:HttpGet(v2066)
		end)

		if not v2067 or type(v2068) ~= "string" then
			return {}
		end

		local v2069 = v71(v2068)
		local data = v2069 and type(v2069.data) == "table" and v2069.data or {}

		return data
	end

	v2063 = function(p312)
		pcall(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, p312, LocalPlayer)
		end)
	end
	hop = function(p313)
		local t125 = {}
		local v2072 = v2065
		local v2073 = p313 and "Asc" or "Desc"

		for _, v in ipairs(v2072(v2073)) do
			if v.id ~= game.JobId then
				if (v.playing or 0) < (v.maxPlayers or 0) then
					if p313 then
						if not ((v.playing or 0) > 0) then
							continue
						end
					end

					table.insert(t125, v)
				end
			end
		end

		if #t125 == 0 then
			return false
		end

		v2063(p313 and t125[1].id or t125[math.random(1, #t125)].id)

		return true
	end
end

t118.hop = hop
t41.hop = hop

local t126 = {
	api = "https://neoxsoftworks.eu/api/treefinder",
	data = {},
	fetchedAt = 0,
	search = "",
	sort = 1,
	chip = nil,
	online = nil,
	SORTS = {
		"Giant",
		"Newest",
		"Mutation",
		"Zone",
		"XP",
		"Fast",
		"Long",
		"Soon",
		"Players",
		"HP"
	},
	SORT_LABELS = {
		"Biggest Giant",
		"Newest",
		"Most Mutations",
		"Highest Zone",
		"Most XP",
		"Fastest To Chop",
		"Most Time Left",
		"Resets Soonest",
		"Fewest Players",
		"Lowest HP"
	},
	expanded = {},
	page = 1,
	PER_PAGE = 5,
	flags = {},
	seen = {},
	tried = {}
}

do
	t126.hasFilter = function()
		local v2077 = t126.chip ~= nil or next(t126.flags) ~= nil

		if not v2077 then
			v2077 = tostring(t126.search or "") ~= ""
		end

		return v2077
	end
end

do
	t126.rid = function(p314)
		local it = p314.it

		return p314.job .. "|" .. tostring(it.k) .. "|" .. tostring(it.f) .. "|" .. tostring(it.m) .. "|" .. tostring(it.zi) .. "|" .. tostring(it.g)
	end
end

do
	t126.matches = function(p315)
		local v2079 = os.clock() - (t126.fetchedAt or os.clock())

		if t126.matchLabel then
			local matchLabel = t126.matchLabel
			local text = t126.hasFilter()

			if text then
				text = #p315 .. " match" .. (#p315 == 1 and "" or "es")
			end

			matchLabel.Text = text or ""
		end

		if t3.finderAlert then
			local t127 = {}

			for _, v in ipairs(p315) do
				local v2085 = t126.rid(v)

				if not t126.seen[v2085] then
					t126.seen[v2085] = true

					if t126.seeded and v48(v.it.left, 0) - v2079 > 20 then
						table.insert(t127, v)
					end
				end
			end

			t126.seeded = true

			for i = 1, math.min(#t127, 2) do
				local it = t127[i].it
				local v2088 = t126.tags(it)
				local v2089 = v44
				local s9 = "NEOX Tree Finder"
				local v2091 = #v2088 > 0 and table.concat(v2088, " ") .. " " or ""

				v2089(s9, "New match: " .. v2091 .. tostring(it.f) .. (it.k == "tree" and " Tree" or "") .. " in Zone " .. v48(it.zi, 0) .. " (" .. t127[i].players .. "/" .. t127[i].max .. " players)", "Success")
			end
		end

		if t3.finderAutoJoin and not t126.joining and t126.hasFilter() then
			for _, v in ipairs(p315) do
				local it = v.it
				local v2095 = v48(it.left, 0) - v2079

				if v.job ~= game.JobId and not t126.tried[v.job] and (v.max <= 0 or v.players < v.max) and v2095 > 25 and v.age < 60 and t126.detail(it).can then
					t126.joining = true
					t126.tried[v.job] = true

					local job = v.job

					v44("NEOX Tree Finder", "Joining a server with " .. tostring(it.f) .. (it.k == "tree" and " Tree" or "") .. " in 5 seconds. Turn Auto Join off to cancel.", "Warning")
					task.delay(5, function()
						if t3.finderAutoJoin and job:match("^%x+%-%x+%-%x+%-%x+%-%x+$") then
							v2063(job)
							task.delay(20, function()
								t126.joining = false
							end)
						else
							t126.joining = false
						end
					end)

					break
				end
			end
		end
	end
end

t126.secret = "401713a0bb768fe0febcf8e75170ab45260d2e872a27fb80"

do
	local t128 = {
		1116352408,
		1899447441,
		3049323471,
		3921009573,
		961987163,
		1508970993,
		2453635748,
		2870763221,
		3624381080,
		310598401,
		607225278,
		1426881987,
		1925078388,
		2162078206,
		2614888103,
		3248222580,
		3835390401,
		4022224774,
		264347078,
		604807628,
		770255983,
		1249150122,
		1555081692,
		1996064986,
		2554220882,
		2821834349,
		2952996808,
		3210313671,
		3336571891,
		3584528711,
		113926993,
		338241895,
		666307205,
		773529912,
		1294757372,
		1396182291,
		1695183700,
		1986661051,
		2177026350,
		2456956037,
		2730485921,
		2820302411,
		3259730800,
		3345764771,
		3516065817,
		3600352804,
		4094571909,
		275423344,
		430227734,
		506948616,
		659060556,
		883997877,
		958139571,
		1322822218,
		1537002063,
		1747873779,
		1955562222,
		2024104815,
		2227730452,
		2361852424,
		2428436474,
		2756734187,
		3204031479,
		3329325298
	}

	t126.digest = function(p316)
		local v2098 = #p316
		local v2099 = p316 .. "\128" .. string.rep("\0", (55 - v2098) % 64) .. string.pack(">I4I4", math.floor(v2098 * 8 / 4294967296), v2098 * 8 % 4294967296)
		local t129 = {
			1779033703,
			3144134277,
			1013904242,
			2773480762,
			1359893119,
			2600822924,
			528734635,
			1541459225
		}
		local t130 = {}

		for i = 1, #v2099, 64 do
			for i2 = 0, 15 do
				t130[i2] = string.unpack(">I4", v2099, i + i2 * 4)
			end

			for i2 = 16, 63 do
				local v2105 = t130[i2 - 15]
				local v2106 = t130[i2 - 2]
				local bxor = bit32.bxor

				t130[i2] = (t130[i2 - 16] + bit32.bxor(bit32.rrotate(v2105, 7), bit32.rrotate(v2105, 18), bit32.rshift(v2105, 3)) + t130[i2 - 7] + bxor(bit32.rrotate(v2106, 17), bit32.rrotate(v2106, 19), bit32.rshift(v2106, 10))) % 4294967296
			end

			local v2108 = t129[1]
			local v2109 = t129[2]
			local v2110 = t129[3]
			local v2111 = t129[4]
			local v2112 = t129[5]
			local v2113 = t129[6]
			local v2114 = t129[7]
			local v2115 = t129[8]

			for i2 = 0, 63 do
				local bxor = bit32.bxor
				local band = bit32.band
				local v2119 = (v2115 + bit32.bxor(bit32.rrotate(v2112, 6), bit32.rrotate(v2112, 11), bit32.rrotate(v2112, 25)) + bxor(bit32.band(v2112, v2113), band(bit32.bnot(v2112), v2114)) + t128[i2 + 1] + t130[i2]) % 4294967296
				local bxor2 = bit32.bxor
				local v2121 = (v2119 + (bit32.bxor(bit32.rrotate(v2108, 2), bit32.rrotate(v2108, 13), bit32.rrotate(v2108, 22)) + bxor2(bit32.band(v2108, v2109), bit32.band(v2108, v2110), bit32.band(v2109, v2110))) % 4294967296) % 4294967296

				v2115 = v2114
				v2114 = v2113
				v2113 = v2112
				v2112 = (v2111 + v2119) % 4294967296
				v2111 = v2110
				v2110 = v2109
				v2109 = v2108
				v2108 = v2121
			end

			t129[1] = (t129[1] + v2108) % 4294967296
			t129[2] = (t129[2] + v2109) % 4294967296
			t129[3] = (t129[3] + v2110) % 4294967296
			t129[4] = (t129[4] + v2111) % 4294967296
			t129[5] = (t129[5] + v2112) % 4294967296
			t129[6] = (t129[6] + v2113) % 4294967296
			t129[7] = (t129[7] + v2114) % 4294967296
			t129[8] = (t129[8] + v2115) % 4294967296
		end

		return string.pack(">I4I4I4I4I4I4I4I4", t129[1], t129[2], t129[3], t129[4], t129[5], t129[6], t129[7], t129[8])
	end
	t126.hmac = function(p317, p318)
		if #p317 > 64 then
			p317 = t126.digest(p317)
		end

		local v2122 = p317 .. string.rep("\0", 64 - #p317)
		local v2123 = v2122:gsub(".", function(p319)
			return string.char(bit32.bxor(p319:byte(), 54))
		end)
		local v2124 = t126.digest(v2122:gsub(".", function(p320)
			return string.char(bit32.bxor(p320:byte(), 92))
		end) .. t126.digest(v2123 .. p318))

		return (v2124:gsub(".", function(p321)
			return string.format("%02x", p321:byte())
		end))
	end
end

t126.clean = function(p322, p323)
	return tostring(p322 or ""):gsub("[^%w %+%%%.%-']", ""):sub(1, p323 or 40)
end
t126.collect = function()
	local t131 = {}
	local t132 = {}

	for i = 1, math.max(t34.count(), 0) do
		local v2128 = t34.info(i)
		local v2129 = t34.folder(i)
		local Trees = v2129 and v2129:FindFirstChild("Trees")

		if Trees and #Trees:GetChildren() > 0 then
			table.insert(t132, i)
		end

		for _, v in ipairs(t41.trees(i)) do
			local attribute = v:GetAttribute("Mutation")

			if type(attribute) == "string" and attribute ~= "" and attribute ~= "Normal" and #t131 < 60 then
				local ok, result = pcall(function()
					return v:GetPivot().Position
				end)
				local v2136 = v48(v:GetAttribute("Health"), 1)

				table.insert(t131, {
					k = "tree",
					f = v2128 and v2128.Fruit or "?",
					m = attribute,
					g = 0,
					zi = i,
					hp = math.clamp(math.floor(v2136 / math.max(v48(v:GetAttribute("MaxHealth"), v2136), 1) * 100 + 0.5), 0, 100),
					p = ok and math.floor(result.X) .. "," .. math.floor(result.Z) or "0,0"
				})
			end
		end
	end

	local n41 = 45

	pcall(function()
		n41 = v48(t11.cfg().Carry.GroundFruitSeconds, 45)
	end)

	local v2138 = v67()
	local v2139 = t44.folder()
	local children = v2139 and v2139:GetChildren() or {}

	for _, child in ipairs(children) do
		if child:IsA("Model") and #t131 < 60 then
			local attribute = child:GetAttribute("OnlyFor")
			local v2144 = tonumber(child:GetAttribute("DropAt"))
			local v2145 = v2144 and v2144 + n41 - v2138 or n41

			if attribute == nil and v2145 > 8 then
				local _, v2147, v2148 = t44.value(child)
				local attribute2 = child:GetAttribute("Mutation")
				local v2150 = type(attribute2) == "string" and attribute2 ~= "" and attribute2 ~= "Normal"

				if v2147 and v2147 > 0 or v2150 then
					local ok, result = pcall(function()
						return child:GetPivot().Position
					end)
					local v2153 = ok and t34.at(result)

					v2153 = v2153 or 0
					table.insert(t131, {
						k = "fruit",
						f = tostring(v2148),
						m = v2150 and attribute2 or "",
						g = v2147 or 0,
						zi = v48(v2153, 0),
						ex = math.clamp(math.floor(v2145), 0, 60),
						p = ok and math.floor(result.X) .. "," .. math.floor(result.Z) or "0,0"
					})
				end
			end
		end
	end

	local v2154 = t11.curtainClosed() and 0 or t11.curtainIn()
	local v2155 = t131
	local v2156 = t132
	local v2157 = v2154 == math.huge and 900 or math.clamp(math.floor(v2154), 0, 900)

	return v2155, v2156, v2157
end
t126.sig = function()
	local v2158 = t126.collect()
	local t133 = {}

	for _, v in ipairs(v2158) do
		table.insert(t133, v.k .. v.f .. tostring(v.m) .. v.p .. tostring(v.hp or ""))
	end

	table.sort(t133)

	return table.concat(t133, "|")
end

do
	t126.report = function()
		local v2162 = t14.request()

		if not v2162 then
			return
		end

		local v2163 = tostring(game.PlaceId)
		local now = os.time()
		local v2165, v2166, v2167 = t126.collect()

		t126.lastSig = t126.sig()

		local json = HttpService:JSONEncode({
			players = #Players:GetPlayers(),
			max = Players.MaxPlayers,
			items = v2165,
			zs = v2166,
			rs = v2167
		})

		t11.timed(10, v2162, {
			Url = t126.api .. "/report",
			Method = "POST",
			Headers = {
				["Content-Type"] = "application/json"
			},
			Body = HttpService:JSONEncode({
				placeId = v2163,
				jobId = game.JobId,
				ts = now,
				data = json,
				sig = t126.hmac(t126.secret, "report|" .. v2163 .. "|" .. game.JobId .. "|" .. now .. "|" .. json)
			})
		})
	end
end

t126.fetch = function()
	if os.clock() - (t126.lastTry or 0) < 2.5 then
		return
	end

	t126.lastTry = os.clock()

	local v2169 = tostring(game.PlaceId)
	local now = os.time()
	local v2171 = t126.hmac(t126.secret, "list|" .. v2169 .. "|" .. now)
	local v2172, v2173 = t11.timed(10, function()
		return game:HttpGet(t126.api .. "/list?placeId=" .. v2169 .. "&ts=" .. now .. "&sig=" .. v2171)
	end)
	local v2174 = v2172 and v71(v2173)

	if type(v2174) == "table" and type(v2174.servers) == "table" then
		local data = {}

		for _, server in ipairs(v2174.servers) do
			if type(server) == "table" and type(server.jobId) == "string" then
				if server.jobId:match("^%x+%-%x+%-%x+%-%x+%-%x+$") then
					local t134 = {}
					local ipairs_ = ipairs
					local items = type(server.items) == "table" and server.items or {}

					for k, item in ipairs_(items) do
						if k > 60 then
							break
						end

						if type(item) == "table" then
							local insert = table.insert
							local v2184 = t134
							local t135 = {
								k = item.k == "tree" and "tree" or "fruit",
								f = t126.clean(item.f, 30)
							}

							t135.m = t126.clean(item.m, 40)
							t135.g = math.clamp(math.floor(v48(item.g, 0)), 0, 5000)
							t135.z = t126.clean(item.z, 30)
							t135.zi = math.clamp(math.floor(v48(item.zi, 0)), 0, 99)
							t135.hp = math.clamp(math.floor(v48(item.hp, 100)), 0, 100)
							t135.age = math.clamp(math.floor(v48(item.age, 0)), 0, 3600)
							t135.left = math.clamp(math.floor(v48(item.left, 60)), 0, 900)
							insert(v2184, t135)
						end
					end

					table.insert(data, {
						jobId = server.jobId,
						players = math.clamp(math.floor(v48(server.players, 0)), 0, 99),
						max = math.clamp(math.floor(v48(server.max, 0)), 0, 99),
						age = math.clamp(math.floor(v48(server.age, 0)), 0, 3600),
						items = t134
					})
				end
			end
		end

		t126.data = data
		t126.fetchedAt = os.clock()
		t126.okAt = os.clock()
		t126.online = true
	elseif not t126.okAt or not (os.clock() - t126.okAt < 30) then
		t126.online = false
	end
end
t126.rows = function()
	local t136 = {}

	for _, v in ipairs(t126.data) do
		if type(v) == "table" and v.jobId ~= game.JobId then
			local ipairs_ = ipairs
			local items = type(v.items) == "table" and v.items or {}

			for _, item in ipairs_(items) do
				local v2193 = os.clock() - t126.fetchedAt

				if v48(item.left, 60) - v2193 > 3 then
					table.insert(t136, {
						job = tostring(v.jobId),
						players = v48(v.players, 0),
						max = v48(v.max, 0),
						age = v48(item.age, v48(v.age, 0)),
						it = item
					})
				end
			end
		end
	end

	return t136
end
t126.tags = function(p324)
	local t137 = {}

	if v48(p324.g, 0) > 0 then
		table.insert(t137, "Giant")
	end

	if type(p324.m) == "string" then
		if p324.m ~= "" then
			for match in p324.m:gmatch("[^%+,/]+") do
				local insert = table.insert
				local v2197 = match:gsub("^%s+", ""):gsub("%s+$", "")

				insert(t137, v2197)
			end
		end
	end

	return t137
end
t126.mutColor = function(p325)
	if p325 == "Giant" then
		return Color3.fromRGB(90, 200, 250)
	end

	local v2198 = t11.cfg()
	local Mutations = v2198 and v2198.Mutations or {}

	for _, Mutation in ipairs(Mutations) do
		if type(Mutation) == "table" and Mutation.Name == p325 and typeof(Mutation.Color) == "Color3" then
			return Mutation.Color
		end
	end

	return Color3.fromRGB(200, 200, 220)
end
t126.icons = {}
t126.loadTheme = function()
	if t126.theme ~= nil or t126.themeLoading then
		return
	end

	t126.themeLoading = true
	task.spawn(function()
		local ok, result = pcall(function()
			local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
			local Theme = PlayerScripts and PlayerScripts:FindFirstChild("Client") and PlayerScripts.Client:FindFirstChild("UI") and PlayerScripts.Client.UI:FindFirstChild("Theme")

			return Theme and require(Theme)
		end)

		t126.theme = ok and type(result) == "table" and type(result.packIcon) == "function" and result or false
		t126.themeLoading = false
		t126.renderKey = nil
	end)
end
t126.icon = function(p326)
	local v2206 = t126.icons[p326]

	if v2206 ~= nil then
		local v2207 = v2206 or nil

		return v2207
	end

	if not t126.theme then
		t126.loadTheme()

		return nil
	end

	t126.icons[p326] = false
	task.spawn(function()
		local ok, result = pcall(t126.theme.packIcon, "Food", p326)

		if ok and type(result) == "string" and result ~= "" then
			t126.icons[p326] = result
			t126.renderKey = nil
		end
	end)

	return nil
end

local t138

t138 = {
	bg = Color3.fromRGB(13, 15, 20),
	panel = Color3.fromRGB(20, 23, 30),
	card = Color3.fromRGB(24, 28, 36),
	hl = Color3.fromRGB(31, 36, 46),
	line = Color3.fromRGB(38, 44, 56),
	text = Color3.fromRGB(236, 239, 245),
	dim = Color3.fromRGB(139, 147, 165),
	faint = Color3.fromRGB(96, 104, 122),
	accent = Color3.fromRGB(56, 189, 248),
	accent2 = Color3.fromRGB(129, 140, 248),
	font = function(p327)
		local ok, result = pcall(function()
			return Font.new("rbxasset://fonts/families/Montserrat.json", p327 or Enum.FontWeight.Regular)
		end)
		local v2213 = ok and result or nil

		return v2213
	end,
	new = function(p328, p329, p330)
		local instance = Instance.new(p328)
		local v2215 = p329 or {}

		for k, v in pairs(v2215) do
			if k == "Weight" then
				local v2218 = t138.font(v)

				if v2218 then
					instance.FontFace = v2218
				end
			else
				instance[k] = v
			end
		end

		if p330 then
			instance.Parent = p330
		end

		return instance
	end
}

do
	t138.round = function(p331, p332)
		return t138.new("UICorner", {
			CornerRadius = UDim.new(0, p332 or 10)
		}, p331)
	end
end

do
	t138.stroke = function(p333, p334, p335)
		return t138.new("UIStroke", {
			Color = p334 or t138.line,
			Thickness = p335 or 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		}, p333)
	end
end

do
	t138.hover = function(p336, p337, p338)
		local TweenService = game:GetService("TweenService")
		local tweenInfo = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

		p336.MouseEnter:Connect(function()
			TweenService:Create(p336, tweenInfo, {
				BackgroundColor3 = p338
			}):Play()
		end)
		p336.MouseLeave:Connect(function()
			TweenService:Create(p336, tweenInfo, {
				BackgroundColor3 = p337
			}):Play()
		end)
	end
end

t138.button = function(p339, p340, p341, p342, p343, p344, p345, p346)
	local TextButton = t138.new("TextButton", {
		Size = p341,
		Position = p342,
		BackgroundColor3 = p343,
		AutoButtonColor = false,
		Text = p340,
		TextColor3 = p345 or t138.text,
		TextSize = 13,
		Font = Enum.Font.GothamMedium,
		Weight = p346 or Enum.FontWeight.SemiBold
	}, p339)

	t138.round(TextButton, 10)
	t138.hover(TextButton, p343, p344)

	return TextButton
end
t138.dot = function(p347, p348, p349)
	local new = t138.new
	local s10 = "Frame"
	local v2225 = p349 or 8
	local t139 = {
		Size = UDim2.fromOffset(v2225, p349 or 8),
		BackgroundColor3 = p348,
		BorderSizePixel = 0
	}
	local v2226 = new(s10, t139, p347)

	t138.round(v2226, 99)

	return v2226
end

do
	t138.bar = function(p350, p351, p352, p353, p354, p355, p356)
		local Frame = t138.new("Frame", {
			Size = UDim2.fromOffset(p351, p352),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, p353, 0.5, p354),
			Rotation = p355 or 0,
			BackgroundColor3 = p356,
			BorderSizePixel = 0
		}, p350)

		t138.round(Frame, 99)

		return Frame
	end
end

t138.iconX = function(p357, p358, p359)
	local v2228 = p359 or 12

	t138.bar(p357, v2228, 2, 0, 0, 45, p358)
	t138.bar(p357, v2228, 2, 0, 0, -45, p358)
end
t138.iconRefresh = function(p360, p361)
	local Frame = t138.new("Frame", {
		Size = UDim2.fromOffset(14, 14),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		BackgroundTransparency = 1
	}, p360)
	local Frame2 = t138.new("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1
	}, Frame)

	t138.round(Frame2, 99)

	local UIStroke = t138.new("UIStroke", {
		Color = p361,
		Thickness = 2
	}, Frame2)

	t138.new("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(0.72, 0),
			NumberSequenceKeypoint.new(0.73, 1),
			NumberSequenceKeypoint.new(1, 1)
		})
	}, UIStroke)
	t138.new("Frame", {
		Size = UDim2.fromOffset(5, 5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(1, -1, 0, 3),
		Rotation = 45,
		BackgroundColor3 = p361,
		BorderSizePixel = 0
	}, Frame).ZIndex = Frame2.ZIndex + 1

	return Frame2
end

do
	t138.iconSort = function(p362, p363)
		t138.bar(p362, 14, 2, 0, -4, 0, p363)
		t138.bar(p362, 10, 2, -2, 0, 0, p363)
		t138.bar(p362, 6, 2, -4, 4, 0, p363)
	end
end

t138.CHEV = {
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
t138.setChevron = function(p364, p365)
	local right = t138.CHEV[p365] or t138.CHEV.right

	for i, child in ipairs(p364:GetChildren()) do
		local v2235 = right[i]

		if v2235 then
			child.Position = UDim2.new(0.5, v2235[1], 0.5, v2235[2])
			child.Rotation = v2235[3]
		end
	end
end

do
	t138.iconChevron = function(p366, p367, p368, p369)
		local v2236 = p369 or 6
		local Frame = t138.new("Frame", {
			Size = UDim2.fromOffset(12, 12),
			BackgroundTransparency = 1
		}, p366)

		t138.bar(Frame, v2236, 2, 0, 0, 0, p367)
		t138.bar(Frame, v2236, 2, 0, 0, 0, p367)
		t138.setChevron(Frame, p368)

		return Frame
	end
end

do
	t138.iconCheck = function(p370, p371)
		local Frame = t138.new("Frame", {
			Size = UDim2.fromOffset(12, 12),
			BackgroundTransparency = 1
		}, p370)

		t138.bar(Frame, 5, 2, -3, 1, 45, p371)
		t138.bar(Frame, 9, 2, 1, -1, -45, p371)

		return Frame
	end
end

t138.iconText = function(p372, p373, p374, p375, p376, p377, p378, p379)
	local TextButton = t138.new("TextButton", {
		Size = p374,
		Position = p375,
		BackgroundColor3 = p376,
		AutoButtonColor = false,
		Text = ""
	}, p372)

	t138.round(TextButton, 8)
	t138.hover(TextButton, p376, p377)
	t138.new("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		Padding = UDim.new(0, 6),
		SortOrder = Enum.SortOrder.LayoutOrder
	}, TextButton)

	local Frame = t138.new("Frame", {
		Size = UDim2.fromOffset(14, 14),
		BackgroundTransparency = 1,
		LayoutOrder = 1
	}, TextButton)
	local v2241 = p379 and p379(Frame)

	return TextButton, t138.new("TextLabel", {
		LayoutOrder = 2,
		BackgroundTransparency = 1,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromOffset(0, 14),
		Text = p373,
		TextColor3 = p378 or t138.text,
		TextSize = 12,
		Font = Enum.Font.GothamMedium,
		Weight = Enum.FontWeight.SemiBold
	}, TextButton), v2241, Frame
end
t138.iconUser = function(p380, p381, p382)
	local Frame = t138.new("Frame", {
		Size = UDim2.fromOffset(10, 11),
		Position = UDim2.fromOffset(p382 or 0, 1),
		BackgroundTransparency = 1
	}, p380)

	t138.round(t138.new("Frame", {
		Size = UDim2.fromOffset(5, 5),
		Position = UDim2.fromOffset(2, 0),
		BackgroundColor3 = p381,
		BorderSizePixel = 0
	}, Frame), 99)
	t138.round(t138.new("Frame", {
		Size = UDim2.fromOffset(9, 4),
		Position = UDim2.fromOffset(0, 6),
		BackgroundColor3 = p381,
		BorderSizePixel = 0
	}, Frame), 3)

	return Frame
end

do
	t138.iconButton = function(p383, p384, p385, p386, p387)
		local TextButton = t138.new("TextButton", {
			Size = p384,
			Position = p385,
			BackgroundColor3 = p386,
			AutoButtonColor = false,
			Text = ""
		}, p383)

		t138.round(TextButton, 8)
		t138.hover(TextButton, p386, p387)

		return TextButton
	end
end

do
	t126.close = function()
		local gui = t126.gui

		t126.gui = nil
		t126.list = nil
		t126.chips = nil
		t126.sub = nil
		t126.status = nil
		t126.statusDot = nil
		t126.rowRefs = nil
		t126.renderKey = nil

		if gui then
			local Frame = gui:FindFirstChildWhichIsA("Frame")
			local UIScale = Frame and Frame:FindFirstChildWhichIsA("UIScale")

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
end

do
	t126.build = function()
		if t126.gui and t126.gui.Parent then
			return
		end

		local TweenService = game:GetService("TweenService")
		local ScreenGui = t138.new("ScreenGui", {
			Name = "NeoxTreeFinder",
			ResetOnSpawn = false,
			DisplayOrder = 60,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		})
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

		local Frame = t138.new("Frame", {
			Size = UDim2.fromOffset(400, 570),
			Position = UDim2.new(0, 24, 0.5, -285),
			BackgroundColor3 = t138.bg,
			BorderSizePixel = 0,
			Active = true,
			ClipsDescendants = true
		}, ScreenGui)

		t138.round(Frame, 14)
		t138.stroke(Frame, t138.line)
		TweenService:Create(t138.new("UIScale", {
			Scale = 0.94
		}, Frame), TweenInfo.new(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
			Scale = 1
		}):Play()

		local Frame2 = t138.new("Frame", {
			Size = UDim2.new(1, 0, 0, 56),
			BackgroundTransparency = 1,
			Active = true
		}, Frame)

		t138.new("Frame", {
			Size = UDim2.new(1, 0, 0, 1),
			Position = UDim2.new(0, 0, 1, 0),
			BackgroundColor3 = t138.line,
			BackgroundTransparency = 0.4,
			BorderSizePixel = 0
		}, Frame2)
		t138.new("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(16, 12),
			Size = UDim2.fromOffset(200, 18),
			Text = "NEOX TREE FINDER",
			TextColor3 = t138.text,
			TextSize = 15,
			TextXAlignment = Enum.TextXAlignment.Left,
			Font = Enum.Font.GothamBold,
			Weight = Enum.FontWeight.Bold
		}, Frame2)

		local TextLabel = t138.new("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(16, 31),
			Size = UDim2.fromOffset(220, 14),
			Text = "Loading",
			TextColor3 = t138.faint,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			Font = Enum.Font.Gotham,
			Weight = Enum.FontWeight.Medium
		}, Frame2)
		local v2253, _, v2255 = t138.iconText(Frame2, "Refresh", UDim2.fromOffset(86, 28), UDim2.new(1, -130, 0, 14), t138.card, t138.hl, t138.text, function(p388)
			return t138.iconRefresh(p388, t138.dim)
		end)

		t138.stroke(v2253, t138.line)
		v2253.MouseButton1Click:Connect(function()
			v2255.Rotation = 0
			TweenService:Create(v2255, TweenInfo.new(0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
				Rotation = 360
			}):Play()
			t126.lastTry = 0
			task.spawn(function()
				t126.fetch()
				t126.renderKey = nil
				t126.refresh()
			end)
		end)

		local v2256 = t138.iconButton(Frame2, UDim2.fromOffset(28, 28), UDim2.new(1, -40, 0, 14), t138.bg, Color3.fromRGB(52, 28, 32))

		t138.iconX(v2256, t138.dim, 11)
		v2256.MouseButton1Click:Connect(function()
			t3.finderGui = false

			local FinderGui = t126.els and t126.els.FinderGui

			if type(FinderGui) == "table" and FinderGui.Value == true then
				if type(FinderGui.Set) == "function" then
					pcall(FinderGui.Set, FinderGui, false)
				end
			end

			t126.close()
		end)

		local Frame3 = t138.new("Frame", {
			Size = UDim2.new(1, -28, 0, 32),
			Position = UDim2.fromOffset(14, 60),
			BackgroundColor3 = t138.panel,
			BorderSizePixel = 0
		}, Frame)

		t138.round(Frame3, 9)

		local v2259 = t138.stroke(Frame3, t138.line)
		local Frame4 = t138.new("Frame", {
			Size = UDim2.fromOffset(10, 10),
			Position = UDim2.fromOffset(11, 10),
			BackgroundTransparency = 1
		}, Frame3)

		t138.round(Frame4, 99)
		t138.stroke(Frame4, t138.faint, 1.6)
		t138.new("Frame", {
			Size = UDim2.fromOffset(4, 2),
			Position = UDim2.fromOffset(19, 21),
			Rotation = 45,
			BackgroundColor3 = t138.faint,
			BorderSizePixel = 0
		}, Frame3)

		local TextBox = t138.new("TextBox", {
			Size = UDim2.new(1, -60, 1, 0),
			Position = UDim2.fromOffset(28, 0),
			BackgroundTransparency = 1,
			Text = t126.search,
			PlaceholderText = "Search fruit, mutation or zone",
			PlaceholderColor3 = t138.faint,
			TextColor3 = t138.text,
			TextSize = 12,
			ClearTextOnFocus = false,
			TextXAlignment = Enum.TextXAlignment.Left,
			Font = Enum.Font.Gotham,
			Weight = Enum.FontWeight.Medium
		}, Frame3)
		local v2262 = t138.iconButton(Frame3, UDim2.fromOffset(22, 22), UDim2.new(1, -27, 0.5, -11), t138.panel, t138.card)

		t138.iconX(v2262, t138.faint, 9)

		local function syncClear()
			v2262.Visible = t126.search ~= "" or t126.chip ~= nil or next(t126.flags) ~= nil
		end

		syncClear()
		v2262.MouseButton1Click:Connect(function()
			t126.search = ""
			t126.chip = nil
			t126.flags = {}
			TextBox.Text = ""
			syncClear()
			t126.renderKey = nil
			t126.refresh()
		end)
		TextBox.Focused:Connect(function()
			TweenService:Create(v2259, TweenInfo.new(0.15), {
				Color = t138.accent
			}):Play()
		end)
		TextBox.FocusLost:Connect(function()
			TweenService:Create(v2259, TweenInfo.new(0.15), {
				Color = t138.line
			}):Play()
		end)
		TextBox:GetPropertyChangedSignal("Text"):Connect(function()
			t126.search = TextBox.Text
			t126.page = 1
			syncClear()
			t126.refresh()
		end)
		t126.syncClear = syncClear

		local v2264, v2265 = t138.iconText(Frame, "Sort: " .. t126.SORT_LABELS[t126.sort], UDim2.fromOffset(172, 30), UDim2.fromOffset(14, 100), t138.panel, t138.card, t138.text, function(p389)
			local Frame5 = t138.new("Frame", {
				Size = UDim2.fromOffset(14, 14),
				BackgroundTransparency = 1
			}, p389)

			t138.iconSort(Frame5, t138.dim)

			return Frame5
		end)

		t138.stroke(v2264, t138.line)
		v2265.TextSize = 11

		local v2269 = t138.iconChevron(v2264, t138.faint, "down")

		v2269.LayoutOrder = 3

		local v2270 = t138.iconText(Frame, "Clear", UDim2.fromOffset(64, 30), UDim2.new(1, -78, 0, 100), t138.panel, t138.card, t138.dim, function(p390)
			local Frame5 = t138.new("Frame", {
				Size = UDim2.fromOffset(14, 14),
				BackgroundTransparency = 1
			}, p390)

			t138.iconX(Frame5, t138.dim, 9)

			return Frame5
		end)

		t138.stroke(v2270, t138.line)
		v2270.MouseButton1Click:Connect(function()
			t126.search = ""
			t126.chip = nil
			t126.page = 1
			t126.flags = {}
			TextBox.Text = ""
			syncClear()
			t126.renderKey = nil
			t126.refresh()
		end)

		local Frame5 = t138.new("Frame", {
			Size = UDim2.fromOffset(220, #t126.SORT_LABELS * 30 + 8 + 14),
			Position = UDim2.fromOffset(14, 134),
			BackgroundColor3 = t138.panel,
			BorderSizePixel = 0,
			Visible = false,
			ZIndex = 20
		}, Frame)

		t138.round(Frame5, 10)
		t138.stroke(Frame5, t138.line)
		t138.new("UIPadding", {
			PaddingTop = UDim.new(0, 4),
			PaddingBottom = UDim.new(0, 4),
			PaddingLeft = UDim.new(0, 4),
			PaddingRight = UDim.new(0, 4)
		}, Frame5)
		t138.new("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder
		}, Frame5)

		local function v2273()
			for _, child in ipairs(Frame5:GetChildren()) do
				if child:IsA("TextButton") then
					child:Destroy()
				end
			end

			for i, sortLabel in ipairs(t126.SORT_LABELS) do
				local v2278 = t126.SORTS[i] == "Players"
				local TextButton = t138.new("TextButton", {
					LayoutOrder = i,
					Size = UDim2.new(1, 0, 0, v2278 and 44 or 30),
					BackgroundColor3 = t138.panel,
					AutoButtonColor = false,
					Text = "",
					ZIndex = 21
				}, Frame5)

				t138.round(TextButton, 7)
				t138.hover(TextButton, t138.panel, t138.hl)

				if v2278 then
					t138.new("TextLabel", {
						BackgroundTransparency = 1,
						Position = UDim2.fromOffset(10, 25),
						Size = UDim2.new(1, -20, 0, 12),
						Text = "Some may be private servers you can't join",
						TextColor3 = t138.faint,
						TextSize = 10,
						TextXAlignment = Enum.TextXAlignment.Left,
						Font = Enum.Font.Gotham,
						Weight = Enum.FontWeight.Medium,
						ZIndex = 22
					}, TextButton)
				end

				t138.new("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(10, v2278 and 6 or 0),
					Size = UDim2.new(1, -36, 0, v2278 and 18 or 30),
					Text = sortLabel,
					TextColor3 = i == t126.sort and t138.text or t138.dim,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					Font = Enum.Font.GothamMedium,
					Weight = i == t126.sort and Enum.FontWeight.SemiBold or Enum.FontWeight.Medium,
					ZIndex = 22
				}, TextButton)

				if i == t126.sort then
					local v2280 = t138.iconCheck(TextButton, t138.accent)

					v2280.Position = UDim2.new(1, -22, 0.5, -6)
					v2280.ZIndex = 22

					for _, descendant in ipairs(v2280:GetDescendants()) do
						if descendant:IsA("GuiObject") then
							descendant.ZIndex = 22
						end
					end
				end

				TextButton.MouseButton1Click:Connect(function()
					t126.sort = i
					t126.page = 1
					v2265.Text = "Sort: " .. sortLabel
					Frame5.Visible = false
					t138.setChevron(v2269, "down")
					t126.renderKey = nil
					t126.refresh()
				end)
			end
		end

		local v2283, v2284 = t138.iconText(Frame, "Filter", UDim2.fromOffset(128, 30), UDim2.fromOffset(190, 100), t138.panel, t138.card, t138.text, function(p391)
			local Frame6 = t138.new("Frame", {
				Size = UDim2.fromOffset(14, 14),
				BackgroundTransparency = 1
			}, p391)

			t138.bar(Frame6, 14, 2, 0, -4, 0, t138.dim)
			t138.bar(Frame6, 9, 2, 0, 0, 0, t138.dim)
			t138.bar(Frame6, 4, 2, 0, 4, 0, t138.dim)

			return Frame6
		end)

		t138.stroke(v2283, t138.line)

		local v2286 = t138.iconChevron(v2283, t138.faint, "down")

		v2286.LayoutOrder = 3

		local Frame6 = t138.new("Frame", {
			Size = UDim2.fromOffset(268, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			Position = UDim2.new(1, -282, 0, 134),
			BackgroundColor3 = t138.panel,
			BorderSizePixel = 0,
			Visible = false,
			ZIndex = 20
		}, Frame)

		t138.round(Frame6, 10)
		t138.stroke(Frame6, t138.line)
		t138.new("UIPadding", {
			PaddingTop = UDim.new(0, 10),
			PaddingBottom = UDim.new(0, 10),
			PaddingLeft = UDim.new(0, 10),
			PaddingRight = UDim.new(0, 10)
		}, Frame6)
		t138.new("UIListLayout", {
			Padding = UDim.new(0, 6),
			SortOrder = Enum.SortOrder.LayoutOrder
		}, Frame6)
		t126.fdrop = Frame6
		t126.filterLabel = v2284
		t126.closeDrops = function()
			Frame5.Visible = false
			Frame6.Visible = false
			t138.setChevron(v2269, "down")
			t138.setChevron(v2286, "down")
		end
		v2283.MouseButton1Click:Connect(function()
			local visible = not Frame6.Visible

			t126.closeDrops()
			Frame6.Visible = visible
			t138.setChevron(v2286, visible and "up" or "down")

			if visible then
				t126.buildFilterDrop()
			end
		end)
		v2264.MouseButton1Click:Connect(function()
			local visible = not Frame5.Visible

			t126.closeDrops()
			Frame5.Visible = visible

			if visible then
				v2273()
			end

			t138.setChevron(v2269, visible and "up" or "down")
		end)

		local Frame7 = t138.new("Frame", {
			Size = UDim2.new(1, -28, 0, 24),
			Position = UDim2.fromOffset(14, 138),
			BackgroundTransparency = 1
		}, Frame)

		t138.new("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, 6),
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder
		}, Frame7)

		local function v2291(p392, p393, p394, p395)
			local TextButton = t138.new("TextButton", {
				LayoutOrder = p392,
				AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.fromOffset(0, 24),
				BackgroundTransparency = 1,
				AutoButtonColor = false,
				Text = ""
			}, Frame7)

			t138.new("UIStroke", {
				Transparency = 1
			}, TextButton)
			t138.new("UIPadding", {
				PaddingLeft = UDim.new(0, 2),
				PaddingRight = UDim.new(0, 12)
			}, TextButton)
			t138.new("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				Padding = UDim.new(0, 7),
				VerticalAlignment = Enum.VerticalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder
			}, TextButton)

			local Frame8 = t138.new("Frame", {
				LayoutOrder = 1,
				Size = UDim2.fromOffset(22, 12),
				BackgroundColor3 = t138.line,
				BorderSizePixel = 0
			}, TextButton)

			t138.round(Frame8, 6)

			local Frame9 = t138.new("Frame", {
				Size = UDim2.fromOffset(8, 8),
				Position = UDim2.fromOffset(2, 2),
				BackgroundColor3 = t138.dim,
				BorderSizePixel = 0
			}, Frame8)

			t138.round(Frame9, 4)
			t138.new("TextLabel", {
				LayoutOrder = 2,
				BackgroundTransparency = 1,
				AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.fromOffset(0, 24),
				Text = p393,
				TextColor3 = t138.text,
				TextSize = 11,
				Font = Enum.Font.GothamMedium,
				Weight = Enum.FontWeight.SemiBold
			}, TextButton)

			local function v2295()
				local v2296 = t3[p394] == true

				Frame8.BackgroundColor3 = v2296 and t138.accent or t138.line
				Frame9.Position = UDim2.fromOffset(v2296 and 12 or 2, 2)
				Frame9.BackgroundColor3 = v2296 and Color3.new(1, 1, 1) or t138.dim
			end

			v2295()
			TextButton.MouseButton1Click:Connect(function()
				t3[p394] = not t3[p394]
				v2295()

				if p395 then
					p395(t3[p394])
				end
			end)

			return TextButton
		end

		v2291(1, "Notify On New Matches", "finderAlert", function(p396)
			t126.seeded = false
			t126.seen = {}

			if p396 then
				v44("NEOX Tree Finder", "You'll get a notification when a new tree matches your filters.", "Success")
			end
		end)
		v2291(2, "Auto Join Best", "finderAutoJoin", function(p397)
			t126.joining = false

			if p397 and not t126.hasFilter() then
				v44("NEOX Tree Finder", "Pick a filter, search or chip first so it knows what to join.", "Warning")
			end
		end)
		t126.matchLabel = t138.new("TextLabel", {
			LayoutOrder = 3,
			BackgroundTransparency = 1,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromOffset(0, 24),
			Text = "",
			TextColor3 = t138.faint,
			TextSize = 10,
			Font = Enum.Font.Gotham,
			Weight = Enum.FontWeight.Medium
		}, Frame7)

		local ScrollingFrame = t138.new("ScrollingFrame", {
			Size = UDim2.new(1, -20, 1, -240),
			Position = UDim2.fromOffset(14, 168),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = t138.line,
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.new()
		}, Frame)

		t138.new("UIListLayout", {
			Padding = UDim.new(0, 6),
			SortOrder = Enum.SortOrder.LayoutOrder
		}, ScrollingFrame)
		t138.new("UIPadding", {
			PaddingRight = UDim.new(0, 6),
			PaddingBottom = UDim.new(0, 6)
		}, ScrollingFrame)

		local Frame8 = t138.new("Frame", {
			Size = UDim2.new(1, -28, 0, 30),
			Position = UDim2.new(0, 14, 1, -64),
			BackgroundTransparency = 1
		}, Frame)
		local v2299 = t138.iconText(Frame8, "Prev", UDim2.fromOffset(80, 30), UDim2.fromOffset(0, 0), t138.panel, t138.card, t138.text, function(p398)
			local v2301 = t138.iconChevron(p398, t138.dim, "left")

			v2301.Position = UDim2.fromOffset(1, 1)

			return v2301
		end)

		t138.stroke(v2299, t138.line)

		local v2302, _, _, v2305 = t138.iconText(Frame8, "Next", UDim2.fromOffset(80, 30), UDim2.new(1, -80, 0, 0), t138.panel, t138.card, t138.text, function(p399)
			local v2306 = t138.iconChevron(p399, t138.dim, "right")

			v2306.Position = UDim2.fromOffset(1, 1)

			return v2306
		end)

		v2305.LayoutOrder = 3
		t138.stroke(v2302, t138.line)

		local TextLabel2 = t138.new("TextLabel", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, -180, 1, 0),
			Position = UDim2.fromOffset(90, 0),
			Text = "Page 1 of 1",
			TextColor3 = t138.dim,
			TextSize = 12,
			Font = Enum.Font.GothamMedium,
			Weight = Enum.FontWeight.SemiBold
		}, Frame8)

		v2299.MouseButton1Click:Connect(function()
			if t126.page > 1 then
				t126.page -= 1
				t126.renderKey = nil
				t126.refresh()
			end
		end)
		v2302.MouseButton1Click:Connect(function()
			if t126.page < (t126.pages or 1) then
				t126.page += 1
				t126.renderKey = nil
				t126.refresh()
			end
		end)
		t126.pageLabel = TextLabel2
		t126.prevB = v2299
		t126.nextB = v2302

		local Frame9 = t138.new("Frame", {
			Size = UDim2.new(1, 0, 0, 26),
			Position = UDim2.new(0, 0, 1, -26),
			BackgroundColor3 = t138.panel,
			BorderSizePixel = 0
		}, Frame)

		t138.new("Frame", {
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundColor3 = t138.line,
			BorderSizePixel = 0
		}, Frame9)

		local v2309 = t138.dot(Frame9, Color3.fromRGB(250, 204, 21), 6)

		v2309.Position = UDim2.new(0, 14, 0.5, -3)

		local TextLabel3 = t138.new("TextLabel", {
			BackgroundTransparency = 1,
			Size = UDim2.new(0.5, -26, 1, 0),
			Position = UDim2.fromOffset(26, 0),
			Text = "Connecting",
			TextColor3 = t138.faint,
			TextSize = 10,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Font = Enum.Font.Gotham,
			Weight = Enum.FontWeight.Medium
		}, Frame9)
		local Frame10 = t138.new("Frame", {
			Size = UDim2.new(0.5, -14, 1, 0),
			Position = UDim2.new(0.5, 0, 0, 0),
			BackgroundTransparency = 1
		}, Frame9)

		t138.new("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 6),
			SortOrder = Enum.SortOrder.LayoutOrder
		}, Frame10)

		local v2312 = t138.dot(Frame10, Color3.fromRGB(74, 222, 128), 6)

		v2312.LayoutOrder = 1
		t126.resetText = t138.new("TextLabel", {
			LayoutOrder = 2,
			BackgroundTransparency = 1,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromOffset(0, 26),
			Text = "Checking reset",
			TextColor3 = t138.dim,
			TextSize = 10,
			Font = Enum.Font.GothamMedium,
			Weight = Enum.FontWeight.SemiBold
		}, Frame10)
		t126.resetDot = v2312

		local u2313
		local u2314
		local u2315

		Frame2.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				local Position = input.Position
				local Position2 = Frame.Position

				u2313 = true
				u2314 = Position
				u2315 = Position2
			end
		end)
		v34(UserInputService.InputChanged, function(p400)
			if u2313 and (p400.UserInputType == Enum.UserInputType.MouseMovement or p400.UserInputType == Enum.UserInputType.Touch) then
				local v2318 = p400.Position - u2314

				Frame.Position = UDim2.new(u2315.X.Scale, u2315.X.Offset + v2318.X, u2315.Y.Scale, u2315.Y.Offset + v2318.Y)
			end
		end)
		v34(UserInputService.InputEnded, function(p401)
			if p401.UserInputType == Enum.UserInputType.MouseButton1 or p401.UserInputType == Enum.UserInputType.Touch then
				u2313 = false
			end
		end)
		t126.gui = ScreenGui
		t126.list = ScrollingFrame
		t126.chips = nil
		t126.sub = TextLabel
		t126.status = TextLabel3
		t126.statusDot = v2309
		t126.renderKey = nil
		task.spawn(function()
			t126.fetch()
			t126.refresh()
		end)
	end
end

do
	t126.empty = function(p402, p403, p404)
		local Frame = t138.new("Frame", {
			Size = UDim2.new(1, 0, 0, 120),
			BackgroundTransparency = 1,
			LayoutOrder = 1
		}, p402)

		t138.new("TextLabel", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 18),
			Position = UDim2.fromOffset(0, 40),
			Text = p403,
			TextColor3 = t138.text,
			TextSize = 13,
			Font = Enum.Font.GothamBold,
			Weight = Enum.FontWeight.SemiBold
		}, Frame)
		t138.new("TextLabel", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, -40, 0, 30),
			Position = UDim2.fromOffset(20, 60),
			Text = p404,
			TextWrapped = true,
			TextColor3 = t138.faint,
			TextSize = 11,
			Font = Enum.Font.Gotham,
			Weight = Enum.FontWeight.Medium
		}, Frame)
	end
end

do
	t126.filtered = function()
		local v2320 = t126.rows()
		local v2321 = tostring(t126.search or ""):lower()
		local t140 = {}

		for _, v in ipairs(v2320) do
			local v2325 = t126.tags(v.it)
			local flags = t126.flags
			local v2327 = (not t126.chip or table.find(v2325, t126.chip) ~= nil) and (not flags.can or t126.detail(v.it).can) and (not flags.trees or v.it.k == "tree") and (not flags.ground or v.it.k ~= "tree") and (not flags.open or v.max <= 0 or v.players < v.max) and (not flags.fresh or v.age + (os.clock() - v48(t126.fetchedAt, os.clock())) < 30)

			if v2327 then
				if v2321 ~= "" then
					v2327 = (tostring(v.it.f) .. " " .. tostring(v.it.m) .. " " .. tostring(v.it.z) .. " zone " .. tostring(v.it.zi) .. (v48(v.it.g, 0) > 0 and " giant" or "")):lower():find(v2321, 1, true) ~= nil
				end
			end

			if v2327 then
				table.insert(t140, v)
			end
		end

		local v2328 = t126.SORTS[t126.sort]
		local v2329 = os.clock() - (t126.fetchedAt or os.clock())
		local t141 = {}

		local function v2331(p405)
			local v2332 = t141[p405]

			if not v2332 then
				v2332 = t126.detail(p405.it)
				t141[p405] = v2332
			end

			return v2332
		end

		table.sort(t140, function(p406, p407)
			if v2328 == "XP" then
				local v2333 = v48(v2331(p406).xp, 0)
				local v2334 = v48(v2331(p407).xp, 0)

				if v2333 ~= v2334 then
					return v2333 > v2334
				end
			elseif v2328 == "Fast" then
				local secs = v2331(p406).secs or math.huge
				local secs2 = v2331(p407).secs or math.huge

				if not v2331(p406).can then
					secs = math.huge
				end

				if not v2331(p407).can then
					secs2 = math.huge
				end

				if secs ~= secs2 then
					return secs < secs2
				end
			elseif v2328 == "Long" or v2328 == "Soon" then
				local v2337 = v48(p406.it.left, 0) - v2329
				local v2338 = v48(p407.it.left, 0) - v2329

				if v2337 ~= v2338 then
					return v2328 == "Long" == (v2337 > v2338)
				end
			elseif v2328 ~= "Players" then
				if v2328 == "HP" then
					local v2339 = p406.it.k == "tree" and v48(p406.it.hp, 100) or 101
					local v2340 = p407.it.k == "tree" and v48(p407.it.hp, 100) or 101

					if v2339 ~= v2340 then
						return v2339 < v2340
					end
				else
					if v2328 == "Newest" then
						return p406.age < p407.age
					end

					if v2328 == "Mutation" then
						local v2341 = #t126.tags(p406.it)
						local v2342 = #t126.tags(p407.it)

						if v2341 ~= v2342 then
							return v2341 > v2342
						end
					elseif v2328 == "Zone" and v48(p406.it.zi, 0) ~= v48(p407.it.zi, 0) then
						return v48(p406.it.zi, 0) > v48(p407.it.zi, 0)
					end
				end
			elseif p406.players ~= p407.players then
				return p406.players < p407.players
			end

			if v48(p406.it.g, 0) == v48(p407.it.g, 0) then
				return p406.age < p407.age
			end

			return v48(p406.it.g, 0) > v48(p407.it.g, 0)
		end)

		return t140, v2320
	end
end

do
	t126.tick = function()
		if t126.resetText and t126.resetText.Parent then
			pcall(function()
				if t11.curtainClosed() then
					t126.resetDot.BackgroundColor3 = Color3.fromRGB(248, 113, 113)
					t126.resetText.Text = "Your trees are back in " .. math.ceil(t11.curtainOpensIn()) .. "s"
				else
					local v2343 = t11.curtainIn()

					t126.resetDot.BackgroundColor3 = v2343 <= 30 and Color3.fromRGB(250, 204, 21) or Color3.fromRGB(74, 222, 128)
					t126.resetText.Text = v2343 < math.huge and "Your trees reset in " .. v50(v2343) or "Checking reset"
				end
			end)
		end

		local v2344 = os.clock() - t126.fetchedAt
		local rowRefs = t126.rowRefs or {}

		for _, rowRef in ipairs(rowRefs) do
			local r = rowRef.r
			local it = rowRef.r.it
			local v2350 = math.floor(r.age + v2344)

			rowRef.meta.Text = rowRef.metaText or ""

			if rowRef.extra and rowRef.extra.Visible then
				local d = rowRef.d or {}
				local huge = v48(it.zi, 0) > 0 and t34.req(v48(it.zi, 0)) or math.huge
				local t142 = {
					"Server: " .. r.players .. "/" .. r.max .. " players",
					"Seen " .. (v2350 <= 5 and "just now" or v2350 < 60 and v2350 .. "s ago" or math.floor(v2350 / 60) .. "m ago"),
					it.k == "tree" and "Resets in " .. v50(math.max(v48(it.left, 0) - v2344, 0)) or "Gone in " .. math.floor(math.max(v48(it.left, 0) - v2344, 0)) .. "s"
				}

				if huge < math.huge then
					table.insert(t142, "Strength Needed: " .. v55(huge) .. " (you have " .. v55(t15.force()) .. ")")
				end

				if v48(it.g, 0) > 0 then
					table.insert(t142, "Giant: +" .. v48(it.g, 0) .. "% size")
				end

				if d.xp then
					table.insert(t142, "Fruit XP: " .. v55(d.xp))
				end

				table.insert(t142, "Server ID: " .. tostring(r.job):sub(1, 8))
				rowRef.extra.Text = table.concat(t142, "   ")
			end

			local v2357 = math.max(v48(it.left, 0) - v2344, 0)

			if rowRef.timer then
				rowRef.timer.Text = it.k == "tree" and v50(v2357) or math.floor(v2357) .. "s left"
			end

			if v2357 <= 0 and rowRef.row.Parent then
				rowRef.row.Visible = false
			end
		end

		if t126.status then
			local servers = 0

			for _, v in ipairs(t126.data) do
				if type(v) == "table" and v.jobId ~= game.JobId then
					servers += 1
				end
			end

			local v2361 = math.floor(v2344)

			if t126.online then
				t126.statusDot.BackgroundColor3 = Color3.fromRGB(74, 222, 128)
				t126.status.Text = "Connected - updated " .. v2361 .. "s ago"
				t126.servers = servers
			elseif t126.online == false then
				t126.statusDot.BackgroundColor3 = Color3.fromRGB(248, 113, 113)
				t126.status.Text = "Offline - retrying"
			else
				t126.statusDot.BackgroundColor3 = Color3.fromRGB(250, 204, 21)
				t126.status.Text = "Connecting"
			end
		end
	end
end

t126.detail = function(p408)
	local t143 = {
		can = true
	}
	local v2363 = t11.cfg()

	pcall(function()
		local v2364 = v2363.fruit(tostring(p408.f))
		local v2365 = v2364 and v48(v2364.XP, 0) or 0
		local m = type(p408.m) == "string" and p408.m ~= "" and p408.m or "Normal"
		local v2367 = v48
		local v2368 = v2365 * v48(v2363.fruitXPMultiplier(m), 1) * v2367(v2363.giantScale(v48(p408.g, 0)), 1)

		t143.xp = v2368 > 0 and v2368 or nil
	end)

	local v2369 = v48(p408.zi, 0)

	if v2369 > 0 then
		local v2370 = t34.req(v2369)

		if v2370 < math.huge and t15.force() < v2370 then
			t143.can = false
			t143.need = v2370
		end

		local v2371 = t34.info(v2369)
		local v2372 = v48(t2.avgDmg, 0)

		if p408.k == "tree" and v2371 and v2372 > 0 then
			t143.secs = math.max(math.ceil(v48(v2371.Health, 0) * math.clamp(v48(p408.hp, 100), 1, 100) / 100 / v2372), 1) * 0.365
		end
	end

	return t143
end

do
	t126.TOGGLES = {
		{
			"can",
			"I Can Chop",
			function(p409)
				return t126.detail(p409.it).can
			end
		},
		{
			"trees",
			"Trees Only",
			function(p410)
				return p410.it.k == "tree"
			end
		},
		{
			"ground",
			"Ground Fruit Only",
			function(p411)
				return p411.it.k ~= "tree"
			end
		},
		{
			"open",
			"Not Full",
			function(p412)
				return p412.max <= 0 or p412.players < p412.max
			end
		},
		{
			"fresh",
			"Seen Under 30s",
			function(p413)
				return p413.age + (os.clock() - v48(t126.fetchedAt, os.clock())) < 30
			end
		}
	}
end

do
	t126.applyFilter = function()
		t126.page = 1

		if t126.syncClear then
			t126.syncClear()
		end

		t126.renderKey = nil
		t126.refresh()
	end
end

do
	t126.buildFilterDrop = function()
		local fdrop = t126.fdrop

		if not fdrop or not fdrop.Parent then
			return
		end

		for _, child in ipairs(fdrop:GetChildren()) do
			if child:IsA("GuiObject") then
				child:Destroy()
			end
		end

		local filterData = t126.filterData or {
			all = {},
			counts = {},
			order = {}
		}

		local function v2377(p414, p415)
			t138.new("TextLabel", {
				LayoutOrder = p414,
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 14),
				Text = p415,
				TextColor3 = t138.faint,
				TextSize = 10,
				TextXAlignment = Enum.TextXAlignment.Left,
				Font = Enum.Font.GothamBold,
				Weight = Enum.FontWeight.Bold,
				ZIndex = 21
			}, fdrop)
		end
		local function v2378(p416)
			local Frame = t138.new("Frame", {
				LayoutOrder = p416,
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				ZIndex = 21
			}, fdrop)

			t138.new("UIGridLayout", {
				CellSize = UDim2.new(0.5, -3, 0, 26),
				CellPadding = UDim2.fromOffset(6, 2),
				SortOrder = Enum.SortOrder.LayoutOrder
			}, Frame)

			return Frame
		end
		local function v2380(p417, p418, p419, p420, p421, p422, p423, p424)
			local TextButton = t138.new("TextButton", {
				LayoutOrder = p418,
				BackgroundColor3 = t138.panel,
				AutoButtonColor = false,
				Text = "",
				ZIndex = 22
			}, p417)

			t138.round(TextButton, 6)
			t138.hover(TextButton, t138.panel, t138.hl)

			local Frame = t138.new("Frame", {
				Size = UDim2.fromOffset(12, 12),
				Position = UDim2.new(0, 6, 0.5, -6),
				BackgroundColor3 = p421 and t138.accent or t138.panel,
				BorderSizePixel = 0,
				ZIndex = 23
			}, TextButton)

			t138.round(Frame, p422 and 6 or 3)
			t138.stroke(Frame, p421 and t138.accent or t138.faint).Thickness = 1.2

			local n42, new, s11, t144

			if p421 and not p422 then
				local v2387 = t138.iconCheck(Frame, Color3.fromRGB(8, 20, 30))

				v2387.Position = UDim2.fromOffset(1, 1)
				v2387.Size = UDim2.fromOffset(10, 10)

				for _, descendant in ipairs(v2387:GetDescendants()) do
					if descendant:IsA("GuiObject") then
						descendant.ZIndex = 24
					end
				end

				v2387.ZIndex = 24
				n42 = 24

				if p423 then
					local v2390 = t138.dot(TextButton, p423, 6)

					v2390.Position = UDim2.new(0, 24, 0.5, -3)
					v2390.ZIndex = 23
					n42 = 34
				end

				new = t138.new
				s11 = "TextLabel"
				t144 = {}
			else
				if p421 and p422 then
					t138.round(t138.new("Frame", {
						Size = UDim2.fromOffset(4, 4),
						Position = UDim2.fromOffset(4, 4),
						BackgroundColor3 = Color3.fromRGB(8, 20, 30),
						BorderSizePixel = 0,
						ZIndex = 24
					}, Frame), 2)
				end

				n42 = 24

				if p423 then
					local v2391 = t138.dot(TextButton, p423, 6)

					v2391.Position = UDim2.new(0, 24, 0.5, -3)
					v2391.ZIndex = 23
					n42 = 34
				end

				new = t138.new
				s11 = "TextLabel"
				t144 = {}
			end

			t144.BackgroundTransparency = 1
			t144.Position = UDim2.fromOffset(n42, 0)
			t144.Size = UDim2.new(1, -n42 - 26, 1, 0)
			t144.Text = p419
			t144.TextColor3 = t138.text
			t144.TextSize = 11
			t144.TextXAlignment = Enum.TextXAlignment.Left
			t144.TextTruncate = Enum.TextTruncate.AtEnd
			t144.Font = Enum.Font.GothamMedium
			t144.Weight = Enum.FontWeight.Medium
			t144.ZIndex = 23
			new(s11, t144, TextButton)

			if p420 then
				t138.new("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.new(1, -28, 0, 0),
					Size = UDim2.fromOffset(22, 26),
					Text = tostring(p420),
					TextColor3 = t138.faint,
					TextSize = 10,
					TextXAlignment = Enum.TextXAlignment.Right,
					Font = Enum.Font.Gotham,
					Weight = Enum.FontWeight.Medium,
					ZIndex = 23
				}, TextButton)
			end

			TextButton.MouseButton1Click:Connect(p424)
		end

		v2377(1, "SHOW")

		local v2392 = v2378(2)

		for i, toggle in ipairs(t126.TOGGLES) do
			local v2395 = toggle[1]
			local v2396 = toggle[2]
			local v2397 = toggle[3]
			local n43 = 0

			for _, v in ipairs(filterData.all) do
				if v2397(v) then
					n43 += 1
				end
			end

			v2380(v2392, i, v2396, n43, t126.flags[v2395] == true, false, nil, function()
				if t126.flags[v2395] then
					t126.flags[v2395] = nil
				else
					t126.flags[v2395] = true

					if v2395 == "trees" then
						t126.flags.ground = nil
					elseif v2395 == "ground" then
						t126.flags.trees = nil
					end
				end

				t126.applyFilter()
				t126.buildFilterDrop()
			end)
		end

		v2377(3, "MUTATION")

		local v2401 = v2378(4)

		v2380(v2401, 0, "Any", #filterData.all, t126.chip == nil, true, nil, function()
			t126.chip = nil
			t126.applyFilter()
			t126.buildFilterDrop()
		end)

		for i, v in ipairs(filterData.order) do
			v2380(v2401, i, v, filterData.counts[v], t126.chip == v, true, t126.mutColor(v), function()
				t126.chip = t126.chip ~= v and v or nil
				t126.applyFilter()
				t126.buildFilterDrop()
			end)
		end
	end
end

do
	t126.subText = function(p425, p426)
		local n44 = 0

		for _, v in ipairs(t126.data) do
			if type(v) == "table" and v.jobId ~= game.JobId then
				n44 += 1
			end
		end

		local v2407 = p425 == p426 and p426 .. " trees" or p425 .. " of " .. p426 .. " trees"

		return v2407 .. " in " .. n44 .. " server" .. (n44 == 1 and "" or "s")
	end
end

t126.refresh = function()
	local list = t126.list

	if not list or not list.Parent then
		return
	end

	local v2409, v2410 = t126.filtered()

	pcall(t126.matches, v2409)

	local PER_PAGE = t126.PER_PAGE

	t126.pages = math.max(math.ceil(#v2409 / PER_PAGE), 1)
	t126.page = math.clamp(t126.page, 1, t126.pages)

	local v2412 = (t126.page - 1) * PER_PAGE + 1
	local t145 = {}

	for i = v2412, math.min(v2412 + PER_PAGE - 1, #v2409) do
		table.insert(t145, v2409[i])
	end

	local t146 = {}

	for i, v in ipairs(t145) do
		t146[i] = v.job .. v.it.k .. tostring(v.it.f) .. tostring(v.it.m) .. tostring(v.it.g) .. tostring(v.it.zi) .. tostring(v.it.hp)
	end

	local t147 = {}

	for k in pairs(t126.flags) do
		table.insert(t147, k)
	end

	table.sort(t147)

	local renderKey = table.concat(t146, ";") .. "|" .. #v2410 .. "|" .. tostring(t126.chip) .. "|" .. table.concat(t147, ",") .. "|" .. tostring(t126.online) .. "|" .. t126.page .. "|" .. t126.pages

	if t126.pageLabel then
		t126.pageLabel.Text = "Page " .. t126.page .. " of " .. t126.pages
		t126.prevB.Visible = t126.page > 1
		t126.nextB.Visible = t126.page < t126.pages
	end

	if t126.renderKey == renderKey and t126.rowRefs then
		for i, rowRef in ipairs(t126.rowRefs) do
			if t145[i] then
				rowRef.r = t145[i]
			end
		end

		if t126.sub then
			t126.sub.Text = t126.subText(#v2409, #v2410)
		end

		t126.tick()

		return
	end

	t126.renderKey = renderKey

	for _, child in ipairs(list:GetChildren()) do
		if not child:IsA("UIListLayout") and not child:IsA("UIPadding") then
			child:Destroy()
		end
	end

	local t148 = {}
	local t149 = {}

	for _, v in ipairs(v2410) do
		for _, v2 in ipairs(t126.tags(v.it)) do
			if not t148[v2] then
				t148[v2] = 0
				table.insert(t149, v2)
			end

			t148[v2] += 1
		end
	end

	table.sort(t149, function(p427, p428)
		if p427 == "Giant" or p428 == "Giant" then
			return p427 == "Giant"
		end

		if t148[p427] == t148[p428] then
			return p427 < p428
		end

		return t148[p427] > t148[p428]
	end)
	t126.filterData = {
		all = v2410,
		counts = t148,
		order = t149
	}

	if t126.filterLabel then
		local v2431 = t126.chip and 1 or 0

		for _ in pairs(t126.flags) do
			v2431 += 1
		end

		t126.filterLabel.Text = v2431 > 0 and "Filter (" .. v2431 .. ")" or "Filter"
	end

	if t126.fdrop and t126.fdrop.Visible then
		pcall(t126.buildFilterDrop)
	end

	local rowRefs = {}
	local TweenService = game:GetService("TweenService")

	if t126.SORTS[t126.sort] == "Players" and #t145 > 0 then
		local Frame = t138.new("Frame", {
			LayoutOrder = 0,
			Size = UDim2.new(1, 0, 0, 26),
			BackgroundColor3 = t138.panel,
			BorderSizePixel = 0
		}, list)

		t138.round(Frame, 8)
		t138.stroke(Frame, t138.line)
		t138.new("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(10, 0),
			Size = UDim2.new(1, -20, 1, 0),
			Text = "Some low player servers are private and can't be joined.",
			TextColor3 = t138.dim,
			TextSize = 10,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Font = Enum.Font.Gotham,
			Weight = Enum.FontWeight.Medium
		}, Frame)
	end

	for i, v in ipairs(t145) do
		pcall(function()
			local it = v.it
			local v2439 = t126.tags(it)
			local v2440 = v48(it.g, 0) > 0
			local accent = v2440 and t138.accent or t126.mutColor(tostring(v2439[1]))
			local v2442 = t126.detail(it)
			local Frame = t138.new("Frame", {
				LayoutOrder = i,
				Size = UDim2.new(1, 0, 0, 60),
				BackgroundColor3 = t138.card,
				BorderSizePixel = 0,
				BackgroundTransparency = 1
			}, list)

			t138.round(Frame, 10)
			t138.hover(Frame, t138.card, t138.hl)
			TweenService:Create(Frame, TweenInfo.new(0.16 + i * 0.03, Enum.EasingStyle.Quad), {
				BackgroundTransparency = 0
			}):Play()

			local Frame2 = t138.new("Frame", {
				Size = UDim2.fromOffset(44, 44),
				Position = UDim2.fromOffset(8, 8),
				BackgroundColor3 = accent:Lerp(t138.bg, 0.72),
				BorderSizePixel = 0
			}, Frame)

			t138.round(Frame2, 9)
			t138.stroke(Frame2, accent).Transparency = 0.65

			local v2445 = t126.icon(tostring(it.f))

			if v2445 then
				t138.new("ImageLabel", {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(32, 32),
					Position = UDim2.fromOffset(6, 6),
					Image = v2445,
					ScaleType = Enum.ScaleType.Fit
				}, Frame2)
			else
				t138.new("TextLabel", {
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 1),
					Text = string.upper(tostring(it.f):sub(1, 1)),
					TextColor3 = t138.text,
					TextSize = 18,
					Font = Enum.Font.GothamBold,
					Weight = Enum.FontWeight.Bold
				}, Frame2)
			end

			local Frame3 = t138.new("Frame", {
				Position = UDim2.fromOffset(62, 6),
				Size = UDim2.new(1, -140, 0, 48),
				BackgroundTransparency = 1
			}, Frame)
			local TextLabel = t138.new("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(0, 1),
				Size = UDim2.new(1, -60, 0, 16),
				Text = tostring(it.f) .. (it.k == "tree" and " Tree" or ""),
				TextColor3 = t138.text,
				TextSize = 13,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Font = Enum.Font.GothamBold,
				Weight = Enum.FontWeight.Bold
			}, Frame3)
			local TextLabel2 = t138.new("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.new(1, -60, 0, 2),
				Size = UDim2.fromOffset(60, 14),
				Text = "",
				TextColor3 = it.k == "tree" and t138.dim or Color3.fromRGB(250, 204, 21),
				TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Right,
				Font = Enum.Font.GothamMedium,
				Weight = Enum.FontWeight.SemiBold
			}, Frame3)
			local TextLabel3 = t138.new("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(0, 19),
				Size = UDim2.new(1, 0, 0, 12),
				Text = "",
				TextColor3 = t138.faint,
				TextSize = 10,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Font = Enum.Font.Gotham,
				Weight = Enum.FontWeight.Medium
			}, Frame3)
			local Frame4 = t138.new("Frame", {
				Position = UDim2.fromOffset(0, 33),
				Size = UDim2.new(1, -78, 0, 16),
				BackgroundTransparency = 1,
				ClipsDescendants = true
			}, Frame3)

			t138.new("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				Padding = UDim.new(0, 4),
				VerticalAlignment = Enum.VerticalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder
			}, Frame4)

			local t150 = {}

			if it.k ~= "tree" then
				table.insert(t150, {
					"Ground",
					t138.dim
				})
			end

			if v2440 then
				table.insert(t150, {
					"Giant +" .. v48(it.g, 0) .. "%",
					t138.accent
				})
			end

			for _, v2 in ipairs(v2439) do
				if v2 ~= "Giant" then
					table.insert(t150, {
						v2,
						t126.mutColor(v2)
					})
				end
			end

			for i2, v2 in ipairs(t150) do
				if i2 > 3 then
					t138.new("TextLabel", {
						LayoutOrder = i2,
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.X,
						Size = UDim2.fromOffset(0, 16),
						Text = "+" .. #t150 - 3,
						TextColor3 = t138.faint,
						TextSize = 10,
						Font = Enum.Font.GothamBold,
						Weight = Enum.FontWeight.Bold
					}, Frame4)

					break
				end

				local TextLabel4 = t138.new("TextLabel", {
					LayoutOrder = i2,
					AutomaticSize = Enum.AutomaticSize.X,
					Size = UDim2.fromOffset(0, 16),
					BackgroundColor3 = v2[2],
					BackgroundTransparency = 0.8,
					Text = v2[1],
					TextColor3 = v2[2]:Lerp(Color3.new(1, 1, 1), 0.35),
					TextSize = 10,
					Font = Enum.Font.GothamBold,
					Weight = Enum.FontWeight.SemiBold
				}, Frame4)

				t138.round(TextLabel4, 5)
				t138.new("UIPadding", {
					PaddingLeft = UDim.new(0, 6),
					PaddingRight = UDim.new(0, 6)
				}, TextLabel4)
			end

			if not v2442.can then
				t138.new("TextLabel", {
					BackgroundTransparency = 1,
					Position = UDim2.new(1, -76, 0, 34),
					Size = UDim2.fromOffset(76, 14),
					Text = "Needs " .. v55(v2442.need or 0),
					TextColor3 = Color3.fromRGB(248, 113, 113),
					TextSize = 10,
					TextXAlignment = Enum.TextXAlignment.Right,
					Font = Enum.Font.GothamMedium,
					Weight = Enum.FontWeight.SemiBold
				}, Frame3)
			end

			local v2457 = t138.button(Frame, "Join", UDim2.fromOffset(58, 28), UDim2.new(1, -66, 0, 9), t138.accent, Color3.fromRGB(125, 211, 252), Color3.fromRGB(8, 20, 30), Enum.FontWeight.Bold)

			v2457.TextSize = 12

			local v2458 = v.max > 0 and v.players >= v.max
			local Frame5 = t138.new("Frame", {
				Size = UDim2.fromOffset(58, 14),
				Position = UDim2.new(1, -66, 0, 40),
				BackgroundTransparency = 1
			}, Frame)

			t138.iconUser(Frame5, v2458 and Color3.fromRGB(248, 113, 113) or t138.faint, 14)
			t138.new("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(28, 0),
				Size = UDim2.fromOffset(30, 14),
				Text = v.players .. "/" .. v.max,
				TextColor3 = v2458 and Color3.fromRGB(248, 113, 113) or t138.faint,
				TextSize = 10,
				TextXAlignment = Enum.TextXAlignment.Left,
				Font = Enum.Font.GothamMedium,
				Weight = Enum.FontWeight.Medium
			}, Frame5)

			local t151 = {}

			table.insert(t151, v48(it.zi, 0) > 0 and "Zone " .. v48(it.zi, 0) or "Zone ?")

			if it.k == "tree" then
				table.insert(t151, math.floor(v48(it.hp, 100)) .. "% HP")
			end

			if v2442.xp then
				table.insert(t151, v55(v2442.xp) .. " XP" .. (it.k == "tree" and " each" or ""))
			end

			if v2442.secs and v2442.can then
				table.insert(t151, v2442.secs < 60 and "~" .. math.ceil(v2442.secs) .. "s to chop" or "~" .. math.ceil(v2442.secs / 60) .. "m to chop")
			end

			local v2461 = table.concat(t151, "   ")
			local v2462 = v.job .. "|" .. tostring(it.k) .. "|" .. tostring(it.f) .. "|" .. tostring(it.m) .. "|" .. tostring(it.zi)
			local TextLabel4 = t138.new("TextLabel", {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(62, 58),
				Size = UDim2.new(1, -78, 0, 30),
				Text = "",
				TextColor3 = t138.dim,
				TextSize = 10,
				TextWrapped = true,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Top,
				Font = Enum.Font.Gotham,
				Weight = Enum.FontWeight.Medium,
				Visible = false
			}, Frame)
			local new = t138.new
			local t152 = {
				BackgroundTransparency = 1,
				Text = "",
				Size = UDim2.new(1, -74, 0, 60),
				Position = UDim2.fromOffset(0, 0),
				AutoButtonColor = false
			}

			local function v2466()
				local visible = t126.expanded[v2462] == true

				TextLabel4.Visible = visible
				Frame.Size = UDim2.new(1, 0, 0, visible and 94 or 60)
			end

			new("TextButton", t152, Frame).MouseButton1Click:Connect(function()
				t126.expanded[v2462] = not t126.expanded[v2462] or nil
				v2466()
				t126.tick()
			end)
			v2466()

			local job = v.job

			v2457.MouseButton1Click:Connect(function()
				if not job:match("^%x+%-%x+%-%x+%-%x+%-%x+$") or job == game.JobId then
					return
				end

				v2457.Text = "..."
				v44("NEOX Tree Finder", "Joining the server...", "Info")
				v2063(job)
			end)
			table.insert(rowRefs, {
				r = v,
				row = Frame,
				meta = TextLabel3,
				metaText = v2461,
				timer = TextLabel2,
				name = TextLabel,
				extra = TextLabel4,
				d = v2442
			})
		end)
	end

	t126.rowRefs = rowRefs

	if #v2409 == 0 then
		if t126.online == false then
			t126.empty(list, "Offline", "Can't reach the NEOX server. Trying again soon.")
		elseif t126.online then
			t126.empty(list, #v2410 > 0 and "Nothing matches" or "Nothing yet", #v2410 > 0 and "Try another search or filter." or "You're connected. Trees from other servers show up here as NEOX HUB players share them.")
		else
			t126.empty(list, "Connecting", "Getting trees from the NEOX server.")
		end
	end

	if t126.sub then
		t126.sub.Text = t126.subText(#v2409, #v2410)
	end

	t126.tick()
end
t126.premium = function()
	if type(v28.IsPremium) == "function" then
		local ok, result = pcall(v28.IsPremium, v28)

		if ok then
			if type(result) == "boolean" then
				return result
			end
		end
	end

	local v2471 = tostring(v19.NEOX_KEY_TYPE or ""):lower()

	return v19.NEOX_KEY_IS_LIFETIME == true or v2471 == "lifetime" or v2471 == "1month" or v2471 == "monthly"
end

do
	t126.lockSync = function()
		local FinderGui = t126.els and t126.els.FinderGui

		if FinderGui then
			if type(FinderGui.SetLocked) == "function" then
				local v2473 = not t126.premium()

				if FinderGui.Locked ~= v2473 then
					pcall(FinderGui.SetLocked, FinderGui, v2473, "Premium Only")
				end

				if v2473 and FinderGui.Value == true and type(FinderGui.Set) == "function" then
					pcall(FinderGui.Set, FinderGui, false)
				end

				return
			end
		end
	end
end

t126.step = function()
	if not v45("finderLock", 5) then
		t126.lockSync()
	end

	local v2474 = os.clock() - (t126.reportedAt or 0)

	if v2474 > 15 or v2474 > 9 and not v45("finderSig", 2) and t126.sig() ~= t126.lastSig then
		t126.reportedAt = os.clock()
		task.spawn(t126.report)
	end

	if v31("finderGui") and t126.premium() then
		t126.build()

		if not v45("finderFetch", 5) and not t126.fetching then
			t126.fetching = true
			task.spawn(function()
				pcall(t126.fetch)
				t126.fetching = false
				pcall(t126.refresh)
			end)
			task.delay(20, function()
				t126.fetching = false
			end)
		elseif not v45("finderTick", 1) then
			t126.refresh()
		end
	elseif t126.gui then
		t126.close()
	end
end
t118.staff = function()
	if not v31("devStop") and not v31("devLeave") then
		t118.devSeen = nil

		return
	end

	for _, player in ipairs(Players:GetPlayers()) do
		if player == LocalPlayer or player:GetAttribute("Dev") ~= true then
			continue
		end

		if t118.devSeen ~= player then
			t118.devSeen = player
			v44("Staff Alert", tostring(player.DisplayName) .. " is a game developer and is in your server.", "Warning")

			if v31("devLeave") then
				task.spawn(function()
					t13.stopAll()
					task.wait(1)

					if not t118.hop(false) then
						t118.hop(true)
					end
				end)
			elseif v31("devStop") then
				t13.stopAll()
			end
		end

		return
	end

	t118.devSeen = nil
end

local function rejoin()
	if #Players:GetPlayers() <= 1 then
		pcall(function()
			TeleportService:Teleport(game.PlaceId, LocalPlayer)
		end)
	else
		v2063(game.JobId)
	end
end

t118.rejoin = rejoin

local v2478

do
	v2478 = function(p429)
		if type(setfpscap) == "function" then
			pcall(setfpscap, p429)

			return true
		end

		return false
	end
end

local t153

t153 = {
	since = nil,
	step = function()
		if not v31("pingHop") then
			t153.since = nil

			return
		end

		local n45 = 0

		pcall(function()
			n45 = LocalPlayer:GetNetworkPing() * 1000
		end)

		if v48(t3.hopPing, 400) < n45 then
			t153.since = t153.since or os.clock()

			if os.clock() - t153.since > 20 then
				t153.since = nil
				hop(true)
			end
		else
			t153.since = nil
		end
	end
}

local v2481

do
	local function v2482(p430, p431)
		pcall(function()
			p430:Set(p431)
		end)
		pcall(function()
			local value = rawget(p430, "_frame")
			local Content = value and value:FindFirstChild("Content", true)

			if Content and Content:IsA("TextLabel") and Content.Text ~= p431 then
				Content.Text = p431
			end
		end)
	end
	local function v2485(p432, p433, p434)
		if type(p432) ~= "table" then
			return
		end

		local v2486 = p434 or 0.5

		for _, v in ipairs(p433) do
			v.value = nil
			v.busy = false
			v.startedAt = 0
		end

		local function v2489()
			local t154 = {}

			for _, v in ipairs(p433) do
				local value = v.value

				if v.busy and os.clock() - v.startedAt > 4 then
					value = "Not responding"
				end

				if value ~= false then
					table.insert(t154, (v.label and v.label .. ": " or "") .. tostring(value or "Checking..."))
				end
			end

			return table.concat(t154, "\n")
		end
		local function v2494(p435)
			if p435.busy and os.clock() - p435.startedAt < 4 then
				return
			end

			local now = os.clock()

			p435.busy = true
			p435.startedAt = now
			task.spawn(function()
				local ok, result = pcall(p435.fn)

				if ok and result == false then
					p435.value = false
				elseif ok then
					p435.value = result ~= nil and tostring(result) or "None"
				else
					p435.value = "Error: " .. tostring(result):gsub("^.-:%d+: ", "")
				end

				p435.busy = false
			end)
		end

		local u2498

		local function v2499()
			if type(p432) ~= "table" then
				return true
			end

			local ok, result = pcall(function()
				local value = rawget(p432, "_frame")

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
			local v2504 = not ok or result ~= false

			return v2504
		end
		local function v2505()
			if not t2.alive or not v2499() then
				return
			end

			for _, v in ipairs(p433) do
				v2494(v)
			end

			local v2508 = v2489()

			if v2508 ~= u2498 then
				u2498 = v2508
				v2482(p432, v2508)
			end
		end

		v2482(p432, v2489())

		local n46 = 0
		local connection

		connection = RunService.Heartbeat:Connect(function()
			if not t2.alive then
				connection:Disconnect()

				return
			end

			if v2486 <= os.clock() - n46 then
				n46 = os.clock()
				v2505()
			end
		end)
		table.insert(t4, connection)
		task.spawn(function()
			while t2.alive do
				task.wait(v2486 * 2)

				if v2486 * 2 <= os.clock() - n46 then
					n46 = os.clock()
					v2505()
				end
			end
		end)
	end

	v2481 = function(p436, p437, p438)
		v2485(p436, { {
			fn = p437
		} }, p438)
	end
end

local function v2511(p439, p440)
	local ok, result = pcall(p440)

	if not ok then
		v44("NEOX HUB", p439 .. " failed to load: " .. tostring(result), "Error")
	end
end

local v2514

do
	v2514 = function(p441, p442)
		local ok, result = pcall(p442)

		if not ok then
			v44("NEOX HUB", p441 .. " section failed: " .. tostring(result), "Error")
		end
	end
end

local v2517

do
	v2517 = function(p443)
		local function v2518(p444)
			if type(p444) == "table" then
				p444 = p444[1]
			end

			t3[p443] = p444
		end

		return v2518
	end
end

local t155 = {}
local t156 = {
	els = {}
}

t126.els = t156.els

local t157 = {}

local function v2522(p445, p446, p447, p448)
	local v2523 = p447:sub(1, 1):lower() .. p447:sub(2)
	local v2524

	v2524 = p445:Toggle({
		Title = p446,
		Value = t157[p447] == true,
		Flag = p447,
		Callback = function(p449)
			if p449 ~= true or not t33[v2523] or not t3.fullFarm then
				pcall(p448, p449)

				return
			end

			t3[v2523] = false

			if not v45("fullNote" .. v2523, 2) then
				v44("Already In Full Auto Farm", "\"" .. p446 .. "\" is already done by Full Auto Farm, so it stays off.", "Info")
			end

			task.defer(function()
				if v2524 then
					if v2524.Value == true and type(v2524.Set) == "function" then
						pcall(v2524.Set, v2524, false)
					end
				end
			end)
		end
	})

	if v2524 and (p446:sub(1, 5) == "Auto " or p446:sub(1, 4) == "Full") then
		table.insert(t155, v2524)
	end

	if v2524 then
		t156.els[p447] = v2524
	end

	return v2524
end

local v2525, v2526, v2527, v2528, v2529, v2530, v2531, v2532, v2533, v2534
local v2535

do
	local t158 = {
		"FullFarm",
		"SnowFirst",
		"DevStop",
		"AntiAfk",
		"AutoReconnect",
		"ResetStuck",
		"AntiKnock"
	}

	local function v2537()
		for _, v in ipairs(t158) do
			t157[v] = true
			t3[v:sub(1, 1):lower() .. v:sub(2)] = true

			local v2540 = t156.els[v]

			if type(v2540) == "table" and type(v2540.Set) == "function" and v2540.Value ~= true then
				pcall(v2540.Set, v2540, true)
			end
		end

		t2.lastProgress = os.clock()
		t2.farmStart = t2.farmStart or os.clock()
		t2.farmForce0 = t2.farmForce0 or t15.force()
		v44("Best Farm Setup", "Turned on Full Auto Farm (chopping, training, eggs, upgrades, rewards and events), snowy trees first and protection. Selling pets stays off.", "Success")
	end

	v2525 = function(p450, p451, p452, p453, p454, p455, p456, p457)
		local v2541 = p450
		local Slider = p450.Slider
		local t159 = {
			Title = p451,
			Step = p456 or 1,
			Value = {
				Min = p453,
				Max = p454,
				Default = p455
			},
			Flag = p452,
			Callback = function(p458)
				pcall(p457, p458)
			end
		}

		return Slider(v2541, t159)
	end
	v2526 = function(p459, p460, p461)
		local _

		return p459:Button({
			Title = p460,
			Callback = function()
				task.spawn(pcall, p461)
			end
		})
	end

	local function v2547(p462, p463, p464)
		return p462:Paragraph({
			Title = p463,
			Content = p464
		})
	end
	local function v2548(p465, p466, p467, p468, p469)
		if type(p467) ~= "table" or #p467 == 0 then
			p467 = { "Loading..." }
		end

		local _

		return p465:Dropdown({
			Title = p466,
			Values = p467,
			Multi = true,
			AllowNone = true,
			Flag = p468,
			Callback = function(p470)
				t3[p469] = t62.set(p470)
			end
		})
	end
	local function v2552(p471, p472, p473, p474, p475)
		if type(p473) ~= "table" or #p473 == 0 then
			p473 = { "Loading..." }
		end

		return p471:Dropdown({
			Title = p472,
			Values = p473,
			AllowNone = true,
			Flag = p474,
			Callback = function(p476)
				if type(p476) == "table" then
					p476 = p476[1]
				end

				t3[p475] = p476
			end
		})
	end
	local function v2553(p477)
		local v2554 = tostring(p477 or ""):lower():gsub("[,%s%$]", "")
		local v2555 = ({
			k = 1000,
			m = 1000000,
			b = 1e9,
			t = 1e12,
			qa = 1e15,
			qi = 1e18,
			sx = 1e21,
			sp = 1e24,
			oc = 1e27,
			no = 1e30,
			dc = 1e33
		})[v2554:match("%a+$") or ""] or 1

		return (tonumber(v2554:match("^[%d%.]+")) or 0) * v2555
	end

	local t160 = {
		health = function()
			local n47 = 0
			local n48 = 0

			for k in pairs(t6) do
				n47 += 1

				if t5[k] then
					n48 += 1
				end
			end

			local v2560
			local n49 = 0
			local loopErr = t2.loopErr or {}

			for k, v in pairs(loopErr) do
				if n49 < v[2] then
					v2560 = k .. ": " .. tostring(v[1]):sub(1, 120)
					n49 = v[2]
				end
			end

			local v2565 = n48 == n47 and "Everything Running" or n48 .. " / " .. n47 .. " Running"
			local v2566 = v50(os.clock() - (t2.bootClock or os.clock()))
			local farmRestarts = t2.farmRestarts or 0
			local loopRestarts = t2.loopRestarts or 0
			local v2569 = t2.lastRestart and " (last: " .. t2.lastRestart .. ")" or ""
			local snaps = t22.snaps or 0
			local respawns = t2.respawns or 0

			return "Status: " .. v2565 .. "\nRunning For: " .. v2566 .. "\nFarm Unstuck Automatically: " .. farmRestarts .. " Times" .. "\nBackground Tasks Restarted: " .. loopRestarts .. v2569 .. "\nGame Pullbacks: " .. snaps .. "   Auto Respawns: " .. respawns .. (t2.lastStuck and "\nLast Stuck: " .. tostring(t2.lastStuck):sub(1, 160) or "") .. (v2560 and os.clock() - n49 < 300 and "\nLast Error: " .. v2560 or "\nLast Error: None")
		end,
		farm = function()
			local v2572 = t34.best() + 1
			local t161 = {
				"Now: " .. t13.status(),
				t41.stageLine() .. "  |  Moving By: " .. (t22.walking() and "Walking" or t22.fast() and "Teleport" or "Glide"),
				"Strength: " .. v55(t15.force()) .. "  |  Cash: $" .. v55(t15.cash()) .. "  |  Fruit Bag: " .. #t16.fruits() .. "/" .. t16.cap("Fruits"),
				"Time Points: " .. v55(t15.points()) .. "  |  Income: $" .. v55(t15.income()) .. "/s",
				"Strongest Zone You Can Chop: " .. t34.label(t34.best())
			}

			if v2572 <= t34.count() then
				local v2579 = t34.req(v2572) - t15.force()
				local v2580 = t107.perHour(t15.force() - v48(t2.start.force, t15.force()))
				local v2581 = v2580 > 0 and v2579 > 0 and "  (about " .. v50(v2579 / v2580 * 3600) .. ")" or ""

				table.insert(t161, "Next Zone Needs: " .. v55(t34.req(v2572)) .. " Strength" .. v2581)
			end

			local v2582, v2583 = t76.nextGoal()

			if v2582 and v2583 < math.huge then
				local v2584 = v2583 - t15.cash()
				local v2585 = t15.income()
				local v2586 = v2584 <= 0 and "  (ready)" or v2585 > 0 and "  (about " .. v50(v2584 / v2585) .. ")" or ""

				table.insert(t161, "Next Upgrade: " .. t76.kind(v2582) .. " for $" .. v55(v2583) .. v2586)
			end

			table.insert(t161, "Chopping In: " .. t34.label(t34.now or t34.target()))
			table.insert(t161, "Damage Per Hit: " .. (t2.avgDmg and v55(t2.avgDmg) or "Measuring...") .. "  |  Fruit Secured: " .. (t2.secured or 0))

			if t11.curtainClosed() then
				table.insert(t161, "Trees: Resetting, back in " .. math.ceil(t11.curtainOpensIn()) .. "s")
			else
				local v2587 = t11.curtainIn()

				table.insert(t161, "Trees: Open" .. (v2587 < math.huge and ", reset in " .. v50(v2587) or ""))
			end

			if t11.tutorial() then
				table.insert(t161, "Tutorial: Not finished yet")
			end

			local loopErr = t2.loopErr or {}

			for k, v in pairs(loopErr) do
				if os.clock() - v[2] < 30 then
					table.insert(t161, "Error In " .. k .. ": " .. tostring(v[1]):sub(1, 160))
				end
			end

			return table.concat(t161, "\n")
		end,
		incubators = function()
			local t162 = {}
			local v2592 = t12.target()

			for _, v in ipairs(t12.incubators()) do
				local v2595 = tostring(v:GetAttribute("Slot") or "?")
				local attribute = v:GetAttribute("EggTier")
				local v2597 = v48(v:GetAttribute("Level"), 1)

				if t12.hasEgg(v) and type(attribute) == "string" then
					local _, v2599 = t12.progress(v)
					local attribute2 = v:GetAttribute("EggMutation")

					table.insert(t162, "Incubator " .. v2595 .. " (Lv " .. v2597 .. "): " .. (type(attribute2) == "string" and attribute2 ~= "Normal" and attribute2 ~= "" and attribute2 .. " " or "") .. t12.name(attribute) .. "  " .. math.floor(v2599 * 100) .. "%" .. (t12.index(attribute) >= v2592 and "  [Ready To Take]" or ""))
				else
					table.insert(t162, "Incubator " .. v2595 .. " (Lv " .. v2597 .. "): Empty")
				end
			end

			local v2601 = t12.list()

			table.insert(t162, "Taking Eggs At: " .. tostring(v2601[v2592] and v2601[v2592].Name or "?"))

			return #t162 > 1 and table.concat(t162, "\n") or "Waiting for your base to load"
		end,
		pen = function()
			local t163 = {}
			local v2603 = v67()
			local v2604 = t12.pen()

			table.insert(t163, "Eggs In Pen: " .. #v2604 .. " / " .. t12.penMax() .. "   Ready: " .. #t12.readyInPen())

			for _, v in ipairs(v2604) do
				local attribute = v:GetAttribute("EggTier") and t12.name(v:GetAttribute("EggTier")) or v.Name
				local v2608 = v48
				local v2609 = v48(v:GetAttribute("GrowStart"), v2603) + v2608(v:GetAttribute("GrowSeconds"), 0) - v2603

				table.insert(t163, attribute .. ": " .. ((v:GetAttribute("Ready") == true or v2609 <= 0) and "Ready To Hatch" or "hatches in " .. v50(v2609)))
			end

			table.insert(t163, "Eggs In Backpack: " .. #t16.eggs() .. "  |  Fruit In Backpack: " .. #t16.fruits())
			table.insert(t163, "Pets In Backpack: " .. #t16.pets() .. " / " .. t16.cap("Pets"))

			return table.concat(t163, "\n")
		end,
		sell = function()
			if next(t3.sellTiers) == nil then
				return "Pick the rarities you want to sell"
			end

			return "Pets You Have: " .. #t16.pets() .. "\nPets That Would Be Sold: " .. #t62.candidates()
		end,
		upgrades = function()
			local t164 = {}

			for _, v in ipairs(t76.signs()) do
				local v2613 = t76.kind(v)
				local attribute = v:GetAttribute("Price")
				local v2615 = v2613 == "Incubator"

				if v2615 then
					v2615 = "Incubator " .. tostring(v:GetAttribute("Slot") or "?") .. (v:GetAttribute("Locked") == true and " (Unlock)" or "")
				end

				table.insert(t164, (v2615 or v2613) .. ": " .. (type(attribute) == "number" and attribute >= 0 and "$" .. v55(attribute) or "Maxed"))
			end

			local v2616 = t11.cfg()
			local List = v2616 and v2616.Axes and v2616.Axes.List
			local v2618 = math.floor(v48(v47("AxeLevel"), 0))

			if List then
				local v2619 = List[v2618 + 1]

				table.insert(t164, "Axe: " .. (v2619 and tostring(v2619.Name) .. " for " .. v55(v2619.Price) .. " Time Points" or "Best axe owned"))
			end

			table.insert(t164, "Your Cash: $" .. v55(t15.cash()) .. "  |  Time Points: " .. v55(t15.points()))

			return table.concat(t164, "\n")
		end,
		mounts = function()
			local Mounts = t11.mod("Mounts")
			local v2621 = t79.mountsOwned()
			local t165 = {}

			for _, v in ipairs(t79.mountsOnSale()) do
				local byKey = Mounts and Mounts.byKey and Mounts.byKey[v]

				if byKey then
					table.insert(t165, tostring(byKey.DisplayName or v) .. ": " .. (v2621[v] and "Owned" or "$" .. v55(byKey.Price)) .. "  (x" .. tostring(byKey.Bonus) .. ")")
				end
			end

			local v2626 = t79.bestMountOwned()
			local v2627 = t165
			local v2628 = tostring(v47("EquippedMount") or "None")
			local v2629 = v2626

			if v2629 then
				v2629 = "  |  Best Owned: " .. tostring(v2626.DisplayName or v2626.Key)
			end

			table.insert(v2627, "Riding: " .. v2628 .. (v2629 or ""))

			return table.concat(t165, "\n")
		end,
		xmas = function()
			return "Chocolate: " .. v55(t15.chocolate()) .. "\nEvent: " .. (t79.xmasActive() and "Running" or "Not running")
		end
	}

	local function v2630(p478)
		t156.fullFarm = v2522(p478, "Full Auto Farm (Does Everything For You)", "FullFarm", function(p479)
			t3.fullFarm = p479
			t2.lastProgress = os.clock()
			t2.farmStart = p479 and os.clock() or nil
			t2.farmForce0 = p479 and t15.force() or nil

			if p479 then
				local n50 = 0

				for k in pairs(t33) do
					if t3[k] == true then
						n50 += 1
						t3[k] = false

						local v2633 = t156.els[k:sub(1, 1):upper() .. k:sub(2)]

						if type(v2633) == "table" and v2633.Value == true and type(v2633.Set) == "function" then
							pcall(v2633.Set, v2633, false)
						end
					end
				end

				if n50 > 0 then
					v44("Full Auto Farm", "Turned off " .. n50 .. " toggle(s) because Full Auto Farm already does them.", "Info")
				end
			else
				t22.stop()
				t73.reset()
			end
		end)
	end

	v2527 = function(p480)
		p480:Section("Overview")
		v2514("Overview", function()
			v2481(v2547(p480, "Farm Status", "Checking..."), t160.farm, 0.5)
		end)
		p480:Section("Full Auto Farm")
		v2514("Full Auto Farm", function()
			v2526(p480, "Turn On Best Farm Setup (Everything Except Selling)", v2537)
			v2630(p480)
			v2522(p480, "Also Sell Weak Pets (Keeps Mutated, Giant And Your Best)", "SellInFarm", v2517("sellInFarm"))
		end)
		p480:Section("Never Stop")
		v2514("Never Stop", function()
			v2522(p480, "Pause The Farm When I Walk Myself (Resumes After 6s)", "PauseOnMove", v2517("pauseOnMove"))
			v2522(p480, "Rejoin The Server If The Farm Keeps Getting Stuck", "StuckRejoin", v2517("stuckRejoin"))
			v2481(v2547(p480, "Script Health", "Checking..."), t160.health, 2)
		end)
		p480:Section("Goals")
		v2514("Goals", function()
			v2525(p480, "Stop The Farm After (Minutes, 0 = Never)", "StopAfterMins", 0, 600, 0, 10, v2517("stopAfterMins"))
			p480:Input({
				Title = "Stop The Farm When My Strength Reaches",
				Placeholder = "Example: 5M",
				Flag = "StopAtForce",
				Callback = function(p481)
					t3.stopAtForce = v2553(p481)
				end
			})
		end)
	end
	v2528 = function(p482)
		p482:Section("Overview")
		v2514("Overview", function()
			v2481(v2547(p482, "Chop Status", "Checking..."), t41.text, 1)
		end)
		p482:Section("Chopping")
		v2514("Chopping", function()
			t156.autoChop = v2522(p482, "Auto Chop Trees", "AutoChop", function(p483)
				t3.autoChop = p483

				if not p483 then
					t22.stop()
				end
			end)
			v2522(p482, "Chop Aura (Swings At Any Tree You Walk Up To)", "ChopAura", v2517("chopAura"))
			v2552(p482, "How To Pick Trees (Empty = Smartest)", t41.PICKS, "TreePick", "treePick")
			v2522(p482, "Skip Trees Other Players Are Chopping", "SkipBusyTrees", v2517("skipBusyTrees"))
			v2522(p482, "Auto Use My Best Axe", "AutoBestAxe", v2517("autoBestAxe"))
			v2522(p482, "Hide Other Trees While Chopping (Only Show My Tree)", "HideOtherTrees", function(p484)
				t3.hideOtherTrees = p484
				task.spawn(t124.treesStep)
			end)
		end)
		p482:Section("Tree Health Bar")
		v2514("Tree Health Bar", function()
			v2522(p482, "Show Health Bar On The Tree I'm Chopping", "HpBar", v2517("hpBar"))
			v2522(p482, "Show Health Bars On All Trees Near Me", "HpBarAll", v2517("hpBarAll"))
		end)
		p482:Section("Which Trees")
		v2514("Which Trees", function()
			v2481(v2547(p482, "Current Filters", "Checking..."), t44.huntText, 1)
			t156.zone = v2548(p482, "Zone (Empty = Smartest Zone For Me)", t34.filterLabels(), "FilterZones", "zones")
			v2552(p482, "Tree (Empty = Any Tree)", {
				"Any Tree",
				"Mutated Trees First",
				"Mutated Trees Only"
			}, "FilterTree", "treeMode")
			v2548(p482, "Fruit Mutation I Want (Empty = Any)", t44.mutNames(), "WantMuts", "wantMuts")
		end)
		p482:Section("Mutation Hunt")
		v2514("Mutation Hunt", function()
			v2522(p482, "Notify Me When A Mutated Tree Spawns", "MutTreeAlert", v2517("mutTreeAlert"))
			v2522(p482, "Auto Server Hop When No Mutated Trees", "MutHop", v2517("mutHop"))
			v2525(p482, "Hop After No Mutated Trees For (Minutes)", "MutHopMins", 1, 30, 5, 1, v2517("mutHopMins"))
		end)
		p482:Section("Fruit")
		v2514("Fruit", function()
			v2522(p482, "Auto Grab Fruit On The Ground", "AutoPickup", v2517("autoPickup"))
			v2552(p482, "Pick Up (Empty = All Fruit)", {
				"All Fruit",
				"Only Fruit With My Mutations"
			}, "FilterPickUp", "pickMode")
			v2522(p482, "Auto Grab Giant And Mutated Fruit Anywhere", "GrabGiants", v2517("grabGiants"))
			v2525(p482, "Only Grab Giant Fruit Of At Least (+%)", "GiantMin", 0, 500, 0, 10, v2517("giantMin"))
			v2522(p482, "Also Grab Fruit Other Players Dropped", "PickAnyFruit", v2517("pickAnyFruit"))
			v2522(p482, "Always Carry Fruit To My Base (Slower)", "HomeBase", v2517("homeBase"))
			v2522(p482, "Notify Me When A Giant Fruit Appears", "AlertGiant", v2517("alertGiant"))
		end)
	end
	v2529 = function(p485)
		p485:Section("Overview")
		v2514("Overview", function()
			v2481(v2547(p485, "Training Status", "Checking..."), t73.text, 1)
		end)
		p485:Section("Auto Train")
		v2514("Auto Train", function()
			t156.autoTrain = v2522(p485, "Auto Train Strength (Trains When Not Chopping)", "AutoTrain", function(p486)
				t3.autoTrain = p486
				t73.reset()
			end)
			v2548(p485, "Switch From Chopping To Training When", t73.CONDS, "TrainWhen", "trainWhen")
			v2525(p485, "Timer: Chop For (Minutes)", "CycleChop", 1, 60, 10, 1, v2517("cycleChop"))
			v2525(p485, "Timer: Train For (Minutes)", "CycleTrain", 1, 60, 5, 1, v2517("cycleTrain"))
			v2526(p485, "Go To My Training Spot", function()
				if t13.active() then
					v44("Travel", "Turn off the auto farm first, it's moving you too.", "Warning")

					return
				end

				local v2634 = t73.spot()

				if v2634 then
					t22.to(v2634, 3)
				else
					v44("Travel", "Couldn't find your training log.", "Warning")
				end
			end)
		end)
		p485:Section("Strength Boosts")
		v2514("Strength Boosts", function()
			v2481(v2547(p485, "Strength Boost", "Checking..."), t73.boostText, 1)
			v2522(p485, "Auto Drink Strength Potions While Training (2x Strength)", "AutoPotion", v2517("autoPotion"))
			v2522(p485, "Auto Accept The 2x Strength Offer (Plays A Short Ad)", "AutoAdBoost", v2517("autoAdBoost"))
			v2526(p485, "Drink A Strength Potion Now", function()
				task.spawn(t73.drink, true)
			end)
			v2522(p485, "Auto Press The Multiplier Bubbles While Training (x1.5, x2 And More)", "AutoPops", function(p487)
				t3.autoPops = p487
				t97.hook()
			end)
			v2522(p485, "Auto Upgrade Training Log", "AutoTrainUp", v2517("autoTrainUp"))
		end)
	end

	local t166

	t166 = {
		order = {
			"My Base",
			"My Incubators",
			"My Pen",
			"My Training Log",
			"Strongest Zone I Can Chop",
			"Sell Shop",
			"Axe Shop",
			"Mount Shop",
			"Christmas Shop",
			"Trail Shop",
			"Free Gift Chest",
			"Puddles The Snowman"
		},
		shops = {
			["Sell Shop"] = {
				"SellShop",
				Vector3.new(-66.1, 0, -18.2)
			},
			["Axe Shop"] = {
				"AxeShop",
				Vector3.new(24.8, 0, -25.5)
			},
			["Mount Shop"] = {
				"MountShop",
				Vector3.new(25, 0, 22.4)
			},
			["Christmas Shop"] = {
				"ChristmasShop",
				Vector3.new(-106.5, 0, -1)
			},
			["Trail Shop"] = {
				"TrailShop",
				Vector3.new(-66.3, 0, 18)
			},
			["Free Gift Chest"] = {
				"FreeGiftChest",
				Vector3.new(67, 0, -24)
			}
		},
		pos = function(p488)
			if p488 == "My Base" then
				return t15.base()
			end

			if p488 == "My Incubators" then
				return t44.homeSpot()
			end

			if p488 == "My Pen" then
				return t12.penPoint()
			end

			if p488 == "My Training Log" then
				return (t73.spot())
			end

			if p488 == "Strongest Zone I Can Chop" then
				return t34.center(t34.best())
			end

			if p488 == "Puddles The Snowman" then
				return t89.spot()
			end

			local v2636 = t166.shops[p488]

			if not v2636 then
				return nil
			end

			local v2637 = t11.lobby()
			local v2638 = v2637 and v2637:FindFirstChild(v2636[1]) or workspace:FindFirstChild(v2636[1])
			local Pad = v2638 and v2638:FindFirstChild("Pad")

			if Pad and Pad:IsA("BasePart") then
				return Pad.Position
			end

			return v2636[2]
		end,
		go = function(p489)
			if not p489 then
				v44("Travel", "Couldn't find that place right now.", "Warning")

				return
			end

			if t13.active() then
				v44("Travel", "Turn off the auto farm first, it's moving you too.", "Warning")

				return
			end

			v44("Travel", t22.fast() and "Teleporting there..." or "Going there...", "Info")

			if t22.to(p489, 5) then
				v44("Travel", "You're there.", "Success")
			end
		end
	}

	local function players()
		local t167 = {}

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer then
				table.insert(t167, player.DisplayName .. " (@" .. player.Name .. ")")
			end
		end

		table.sort(t167)

		return #t167 > 0 and t167 or { "No other players" }
	end

	t166.players = players
	t160.zones = function()
		local t168 = {}
		local v2645 = t15.force()

		for i = 1, t34.count() do
			local v2647 = t34.req(i)

			table.insert(t168, (v2645 >= v2647 and "[Can Chop] " or "[Locked] ") .. t34.label(i) .. ": " .. v55(v2647) .. " Strength")
		end

		return #t168 > 0 and table.concat(t168, "\n") or "Loading zones..."
	end
	v2530 = function(p490)
		p490:Section("Movement")
		v2514("Movement", function()
			p490:Dropdown({
				Title = "How The Farm Moves You (Empty = Safe Glide)",
				Values = t22.MODES,
				AllowNone = true,
				Flag = "MoveMode",
				Callback = function(p491)
					if type(p491) == "table" then
						p491 = p491[1]
					end

					t3.moveMode = p491
					t3.walkMove = p491 == t22.MODES[2]
					t22.forcedSafe = false
					t22.forcedWalk = false
					t22.safeCap = nil
					t22.safeMul = 1
					t22.safeSnaps = 0
					t22.learnedCap = nil
					t22.stop()
				end
			})
			v2525(p490, "Safe Glide Speed (x Your Walk Speed)", "GlideBoost", 1, 6, 2, 0.1, function(p492)
				t3.glideBoost = p492
				t22.tuned = nil
			end)
			v2522(p490, "Auto Find The Fastest Safe Speed (Speeds Up Until The Game Pushes Back)", "AutoSpeed", function(p493)
				t3.autoSpeed = p493
				t22.tuned = nil
				t22.tuneAt = nil
			end)
			v2525(p490, "Fast Teleport Speed (Only For Fast Teleport)", "TpSpeed", 20, 300, 60, 10, function(p494)
				t3.tpSpeed = p494
				t22.safeCap = nil
			end)
			v2481(v2547(p490, "Movement Status", "Checking..."), t22.text, 1)
		end)
		p490:Section("Game Travel")
		v2514("Game Travel", function()
			v2526(p490, "Go To My Training Spot", function()
				local go = t166.go
				local v2649 = t73.spot()

				go(v2649)
			end)
			v2526(p490, "Go To My Base", function()
				if t15.carrying() then
					v44("Travel", "The game doesn't allow this while you carry fruit.", "Warning")

					return
				end

				t11.fire("Travel", "Base")
			end)
			v2526(p490, "Go To The Farm", function()
				if not t15.carrying() then
					t11.fire("Travel", "Trees")

					return
				end

				v44("Travel", "The game doesn't allow this while you carry fruit.", "Warning")
			end)
		end)
		p490:Section("Places")
		v2514("Places", function()
			v2552(p490, "Pick A Place", t166.order, "GotoPlace", "gotoPlace")
			v2526(p490, "Teleport To Picked Place", function()
				if not t3.gotoPlace then
					v44("Travel", "Pick a place first.", "Warning")

					return
				end

				t166.go(t166.pos(t3.gotoPlace))
			end)
		end)
		p490:Section("Zones")
		v2514("Zones", function()
			t156.gotoZone = v2552(p490, "Pick A Zone", t34.labels(), "GotoZone", "gotoZone")
			v2526(p490, "Teleport To Picked Zone", function()
				local gotoZone = t3.gotoZone and t34.byLabel[t3.gotoZone]

				if gotoZone then
					t166.go(t34.center(gotoZone))

					return
				end

				v44("Travel", "Pick a zone first.", "Warning")
			end)
			v2481(v2547(p490, "Zone Strength Needed", "Checking..."), t160.zones, 3)
		end)
		p490:Section("Players")
		v2514("Players", function()
			local pickAPlayer = v2552(p490, "Pick A Player", t166.players(), "GotoPlayer", "gotoPlayer")

			v2526(p490, "Refresh Player List", function()
				pcall(function()
					pickAPlayer:Refresh(t166.players(), true)
				end)
			end)
			v2526(p490, "Teleport To Picked Player", function()
				local match = tostring(t3.gotoPlayer or ""):match("%(@(.-)%)$")
				local v2653 = match and Players:FindFirstChild(match)
				local Character = v2653 and v2653.Character

				Character = Character and v2653.Character:FindFirstChild("HumanoidRootPart")

				if not Character then
					v44("Travel", "Pick a player that's in the game.", "Warning")

					return
				end

				t166.go(Character.Position)
			end)
		end)
	end
	v2531 = function(p495)
		p495:Section("Overview")
		v2514("Overview", function()
			v2481(v2547(p495, "Feeding Status", "Checking..."), t12.feedText, 1)
		end)
		p495:Section("Auto Feed")
		v2514("Auto Feed", function()
			v2522(p495, "Auto Feed Eggs", "AutoFeed", v2517("autoFeed"))
			v2525(p495, "Feed Eggs When I Have This Many Fruit", "FeedAt", 1, 30, 5, 1, v2517("feedAt"))
			v2522(p495, "Instant Feed (Skip The Egg Eating Animation)", "InstantFeed", v2517("instantFeed"))
			v2526(p495, "Feed My Eggs Now", function()
				if t13.active() then
					v44("Feeding", "Turn off the auto farm first, it's already feeding.", "Warning")

					return
				end

				if not t12.feedFruit() or #t12.feedable() == 0 then
					v44("Feeding", "You need fruit you're allowed to feed and an egg in an incubator.", "Info")

					return
				end

				t12.manual = true
				pcall(t12.feed)
				t12.manual = false
			end)
		end)
		p495:Section("Which Fruit To Feed")
		v2514("Which Fruit To Feed", function()
			v2552(p495, "Fruit Order (Empty = Bag Order)", t12.FEED_ORDER, "FeedOrder", "feedOrder")
			v2548(p495, "Never Feed Fruit With These Mutations", t44.mutNames(), "NoFeedMuts", "noFeedMuts")
			v2522(p495, "Never Feed Giant Fruit", "NoFeedGiant", v2517("noFeedGiant"))
			v2522(p495, "Feed My Chestnuts To My Best Egg (Gives It The Mutation)", "FeedChestnuts", v2517("feedChestnuts"))
			v2522(p495, "Keep Fruit With My Wanted Mutations (Chop Tab Filter)", "KeepWantMuts", v2517("keepWantMuts"))
		end)
		p495:Section("Which Eggs To Feed")
		v2514("Which Eggs To Feed", function()
			v2552(p495, "Egg Order (Empty = Least Grown First)", t12.EGG_ORDER, "EggOrder", "eggOrder")
			v2548(p495, "Only Feed These Incubators (None = All)", {
				"Incubator 1",
				"Incubator 2",
				"Incubator 3",
				"Incubator 4",
				"Incubator 5",
				"Incubator 6"
			}, "IncSlots", "incSlots")
		end)
	end
	v2532 = function(p496)
		p496:Section("Overview")
		v2514("Overview", function()
			v2481(v2547(p496, "My Incubators", "Checking..."), t160.incubators, 1)
		end)
		p496:Section("Taking Eggs")
		v2514("Taking Eggs", function()
			v2522(p496, "Auto Take Eggs", "AutoTake", v2517("autoTake"))
			t156.takeAt = v2552(p496, "Take Eggs When They Reach", t12.labels(), "TakeAt", "takeAt")
			v2522(p496, "Take Mutated Eggs Right Away", "TakeMutated", v2517("takeMutated"))
			v2522(p496, "Only Take Eggs When My Pen Has Room", "TakeIfRoom", v2517("takeIfRoom"))
		end)
		p496:Section("Incubators")
		v2514("Incubators", function()
			v2522(p496, "Auto Unlock And Upgrade Incubators", "AutoIncubators", v2517("autoIncubators"))
			v2522(p496, "Notify Me When An Egg Mutates", "EggMutAlert", v2517("eggMutAlert"))
		end)
		p496:Section("Moon Egg")
		v2514("Moon Egg", function()
			v2522(p496, "Auto Open The Moon Egg When Ready", "AutoMoon", v2517("autoMoon"))
		end)
	end
	v2533 = function(p497)
		p497:Section("Overview")
		v2514("Overview", function()
			v2481(v2547(p497, "Eggs In My Pen", "Checking..."), t160.pen, 1)
			v2481(v2547(p497, "Pets In My Pen", "Checking..."), function()
				return (t54.penSummary(10))
			end, 2)
			v2481(v2547(p497, "Pen Upgrade Check", "Checking..."), t54.upgradeText, 2)
		end)
		p497:Section("Pen")
		v2514("Pen", function()
			v2522(p497, "Auto Put Eggs In My Pen", "AutoPlace", v2517("autoPlace"))
			v2552(p497, "Which Eggs Go In First (Empty = Best Eggs)", t12.PEN_ORDER, "PenOrder", "penOrder")
			v2522(p497, "Auto Upgrade Pen (More Egg Space)", "AutoPen", v2517("autoPen"))
		end)
		p497:Section("Pen Pets")
		v2514("Pen Pets", function()
			v2526(p497, "Put My Best Pets In The Pen Now", function()
				t54.equipBest(true)
				v44("Pen", "Put your best pets in the pen.", "Success")
			end)
			v2526(p497, "Take My Weakest Pet Out Of The Pen", t54.takeWeakest)
		end)
		p497:Section("Hatching")
		v2514("Hatching", function()
			v2522(p497, "Auto Hatch Eggs", "AutoHatch", v2517("autoHatch"))
			v2526(p497, "Hatch Ready Eggs Now", function()
				if #t12.readyInPen() == 0 then
					v44("Pen", "No eggs are ready to hatch yet.", "Info")

					return
				end

				t12.hatch()
			end)
			v2522(p497, "Notify Me When A Pen Egg Is Ready To Hatch", "HatchAlert", v2517("hatchAlert"))
			v2526(p497, "Put My Best Egg In The Pen Now", function()
				if t13.active() then
					v44("Pen", "Turn off the auto farm first, it's moving you too.", "Warning")

					return
				end

				if #t16.eggs() ~= 0 then
					local v2655 = #t12.pen()

					if not (t12.penMax() <= v2655) then
						task.spawn(t12.place)

						return
					end
				end

				v44("Pen", "You need an egg in your bag and room in your pen.", "Info")
			end)
		end)
	end
	v2534 = function(p498)
		p498:Section("Overview")
		v2514("Overview", function()
			v2481(v2547(p498, "My Pets", "Checking..."), t54.text, 1)
		end)
		p498:Section("Equip")
		v2514("Equip", function()
			v2522(p498, "Auto Equip Best Pets", "AutoEquipBest", v2517("autoEquipBest"))
			v2526(p498, "Equip Best Pets Now", function()
				t54.equipBest(true)
				v44("Pets", "Equipped your best pets.", "Success")
			end)
		end)
		p498:Section("Lock Pets (Can't Be Sold)")
		v2514("Lock Pets (Can't Be Sold)", function()
			v2522(p498, "Auto Lock Mutated Pets", "LockMutated", v2517("lockMutated"))
			v2522(p498, "Auto Lock Giant Pets", "LockGiant", v2517("lockGiant"))

			local v2656 = t11.cfg()

			v2548(p498, "Auto Lock Pets Of These Rarities", v2656 and v2656.Tiers or {}, "LockTiers", "lockTiers")
			v2526(p498, "Lock Matching Pets Now", function()
				if t54.autoLock(true) == 0 then
					v44("Pets", "No unlocked pets match your lock settings.", "Info")
				end
			end)
		end)
		p498:Section("Alerts")
		v2514("Alerts", function()
			v2522(p498, "Notify Me When I Hatch A Mutated Or Giant Pet", "PetAlert", v2517("petAlert"))
		end)
	end

	local function v2657(p499)
		p499:Section("Overview")
		v2514("Overview", function()
			v2481(v2547(p499, "Mutation Garden", "Checking..."), t96.text, 1)
		end)
		p499:Section("Auto Plant")
		v2514("Auto Plant", function()
			v2522(p499, "Auto Plant Fruit In My Mutation Garden", "AutoPlant", v2517("autoPlant"))
			v2552(p499, "Fruit To Plant (Empty = Best Normal Fruit)", t96.PICK, "PlantPick", "plantPick")
			v2552(p499, "Take The Fruit Out When (Empty = Any Mutation)", t96.TAKE, "GardenTake", "gardenTake")
			v2526(p499, "Plant Or Take Out Now", function()
				if t13.active() then
					v44("Garden", "Turn off the auto farm first, it's moving you too.", "Warning")

					return
				end

				if not t96.ready() then
					v44("Garden", "Your garden isn't ready right now.", "Info")

					return
				end

				task.spawn(function()
					t96.plantRoll = nil

					if not t96.step() then
						v44("Garden", "Nothing to do: no fruit to plant or the fruit isn't done yet.", "Info")
					end
				end)
			end)
		end)
		p499:Section("Garden Upgrades")
		v2514("Garden Upgrades", function()
			v2522(p499, "Auto Upgrade Mutation Garden (Luck And Speed)", "AutoGarden", v2517("autoGarden"))
		end)
	end
	local function v2658(p500)
		p500:Section("Overview")
		v2514("Overview", function()
			v2481(v2547(p500, "Trade Status", "Checking..."), t66.text, 0.5)
		end)
		p500:Section("Trade Requests")
		v2514("Trade Requests", function()
			v2552(p500, "Auto Accept Trade Requests From (Empty = Nobody)", {
				"Friends Only",
				"Everyone"
			}, "TradeAccept", "tradeAccept")
			v2522(p500, "Auto Decline Requests From Non-Friends", "TradeFriendsOnly", v2517("tradeFriendsOnly"))
			v2522(p500, "Auto Decline Every Trade Request", "TradeDeclineAll", v2517("tradeDeclineAll"))
			v2522(p500, "Notify Me About Trade Requests", "TradeNotify", v2517("tradeNotify"))
		end)
		p500:Section("Send A Trade")
		v2514("Send A Trade", function()
			local pickAPlayer = v2552(p500, "Pick A Player", t66.players(), "TradePlayer", "tradePlayer")

			v2526(p500, "Refresh Player List", function()
				if pickAPlayer and type(pickAPlayer.Refresh) == "function" then
					pcall(pickAPlayer.Refresh, pickAPlayer, t66.players(), true)
				end
			end)
			v2526(p500, "Go To Player And Send Trade Request", function()
				local tradePlayer = t3.tradePlayer and t66.playerId(t3.tradePlayer)

				if not tradePlayer then
					v44("Trading", "Pick a player first.", "Warning")

					return
				end

				task.spawn(t66.goRequest, tradePlayer)
			end)
			v2522(p500, "Auto Send Trade Requests To This Player", "TradeAutoSend", v2517("tradeAutoSend"))
			v2522(p500, "Auto Send Trade Requests To Everyone (One By One)", "TradeAutoAll", v2517("tradeAutoAll"))
			v2526(p500, "Block Trade Requests From This Player", function()
				local tradePlayer = t3.tradePlayer and t66.playerId(t3.tradePlayer)

				if not tradePlayer then
					v44("Trading", "Pick a player first.", "Warning")

					return
				end

				t66.blocked[tradePlayer] = true
				v44("Trading", "Their trade requests will be declined for this session.", "Success")
			end)
		end)
		p500:Section("Auto Fill My Offer")
		v2514("Auto Fill My Offer", function()
			v2522(p500, "Auto Fill My Offer When A Trade Starts", "TradeAutoFill", v2517("tradeAutoFill"))
			v2548(p500, "Fill My Offer With", t66.FILL, "TradeFill", "tradeFill")
			v2522(p500, "Auto Add My Time Points And Chocolate (Amounts Below)", "TradeAutoCurrency", v2517("tradeAutoCurrency"))
		end)
		p500:Section("My Offer (By Hand)")
		v2514("My Offer (By Hand)", function()
			v2526(p500, "Add My Weakest Pets (Skips Locked)", function()
				t66.add("weak")
			end)

			local v2662 = t11.cfg()

			v2552(p500, "Rarity To Add", v2662 and v2662.Tiers or {}, "TradeRarity", "tradeRarity")
			v2526(p500, "Add My Pets Of That Rarity", function()
				t66.add("rarity")
			end)
			v2526(p500, "Add My Duplicate Pets (Keeps The Best One)", function()
				t66.add("dupes")
			end)
			v2552(p500, "Mutation To Add", t44.mutNames(), "TradeMut", "tradeMut")
			v2526(p500, "Add My Pets With That Mutation", function()
				t66.add("mutation")
			end)
			v2526(p500, "Add My Eggs", function()
				t66.add("eggs")
			end)
			v2526(p500, "Add My Secured Fruit", function()
				t66.add("fruit")
			end)
			p500:Input({
				Title = "Time Points To Offer",
				Placeholder = "Example: 500",
				Flag = "TradePoints",
				Callback = function(p501)
					t3.tradePoints = v2553(p501)
				end
			})
			p500:Input({
				Title = "Chocolate To Offer",
				Placeholder = "Example: 50",
				Flag = "TradeChoc",
				Callback = function(p502)
					t3.tradeChoc = v2553(p502)
				end
			})
			v2526(p500, "Put These Time Points And Chocolate In My Offer", function()
				t66.add("currency")
			end)
			v2526(p500, "Clear My Offer", function()
				t66.add("clear")
			end)
		end)
		p500:Section("Finish The Trade")
		v2514("Finish The Trade", function()
			v2526(p500, "Ready", function()
				t66.ready(true)
			end)
			v2526(p500, "Not Ready", function()
				t66.ready(false)
			end)
			v2526(p500, "Cancel Trade", function()
				t66.fire("cancel")
			end)
		end)
		p500:Section("Safety")
		v2514("Safety", function()
			v2522(p500, "Anti-Scam (Unready If They Change Their Offer)", "TradeAntiScam", v2517("tradeAntiScam"))
			v2522(p500, "Auto Ready When Their Pets Make More Than Mine", "TradeAutoReady", v2517("tradeAutoReady"))
			v2525(p500, "Auto Ready Only If They Give At Least This Much More (%)", "TradeMargin", 0, 200, 10, 5, v2517("tradeMargin"))
			v2522(p500, "Notify Me When They Change Their Offer", "TradeChangeNote", v2517("tradeChangeNote"))
			v2525(p500, "Auto Cancel Trades Longer Than (Minutes, 0 = Never)", "TradeTimeout", 0, 15, 0, 1, v2517("tradeTimeout"))
		end)
		p500:Section("Trade History")
		v2514("Trade History", function()
			v2481(v2547(p500, "Last 5 Trades", "Checking..."), t66.logText, 2)
		end)
	end
	local function v2663(p503)
		p503:Section("Tree Finder")
		v2514("Tree Finder", function()
			v2522(p503, "Show NEOX Tree Finder (Giant And Mutated Trees In Other Servers)", "FinderGui", function(p504)
				if p504 and not t126.premium() then
					t3.finderGui = false
					t126.close()
					v44("Premium Only", "The NEOX Tree Finder is for Premium users. Get Premium at neoxsoftworks.eu/getneox", "Warning")
					task.defer(t126.lockSync)

					return
				end

				t3.finderGui = p504

				if p504 then
					t126.build()
				else
					t126.close()
				end
			end)
			t126.lockSync()
		end)
	end
	local function v2664(p505)
		p505:Section("Overview")
		v2514("Overview", function()
			v2481(v2547(p505, "Sell Status", "Checking..."), t160.sell, 1)
		end)
		p505:Section("Sell Pets")
		v2514("Sell Pets", function()
			local v2665 = t11.cfg()

			v2548(p505, "Sell These Rarities", v2665 and v2665.Tiers or {}, "SellTiers", "sellTiers")

			local t169 = {}
			local Mutations = v2665 and v2665.Mutations or {}

			for _, Mutation in ipairs(Mutations) do
				if Mutation.Name and Mutation.Name ~= "Normal" then
					table.insert(t169, Mutation.Name)
				end
			end

			v2548(p505, "Never Sell These Mutations", t169, "KeepMuts", "keepMuts")
			v2522(p505, "Never Sell Giant Pets", "KeepGiant", v2517("keepGiant"))
			v2525(p505, "Only Sell When I Have More Pets Than", "SellAbove", 0, 100, 0, 1, v2517("sellAbove"))
			t156.autoSell = v2522(p505, "Auto Sell Pets", "AutoSell", v2517("autoSell"))
			v2526(p505, "Sell Pets Now", function()
				t62.run(true)
			end)
		end)
	end
	local function v2670(p506)
		p506:Section("Overview")
		v2514("Overview", function()
			v2481(v2547(p506, "Upgrade Prices", "Checking..."), t160.upgrades, 1)
		end)
		p506:Section("Cash Upgrades")
		v2514("Cash Upgrades", function()
			p506:Input({
				Title = "Always Keep This Much Cash",
				Placeholder = "Example: 50M",
				Flag = "KeepCash",
				Callback = function(p507)
					t3.keepCash = v2553(p507)
				end
			})
			v2526(p506, "Buy Every Upgrade I Can Afford Now", function()
				if t13.active() then
					v44("Upgrades", "Turn on the upgrade toggles instead, the farm buys them on its trips.", "Info")

					return
				end

				local upgrades = t2.upgrades

				for _, v in ipairs(t76.signs()) do
					local attribute = v:GetAttribute("Price")

					if type(attribute) == "number" and attribute >= 0 then
						local v2675 = t15.cash() - attribute

						if v48(t3.keepCash, 0) <= v2675 then
							if t22.to(t105.board(v), 6) and t76.buy(v) then
								t2.upgrades += 1
								task.wait(0.8)
							end
						end
					end
				end

				v44("Upgrades", t2.upgrades > upgrades and "Bought " .. t2.upgrades - upgrades .. " upgrade(s)." or "Nothing you can afford right now.", t2.upgrades > upgrades and "Success" or "Info")
			end)
		end)
		p506:Section("Axes")
		v2514("Axes", function()
			v2522(p506, "Auto Buy Better Axes", "AutoAxe", v2517("autoAxe"))
		end)
	end
	local function v2676(p508)
		p508:Section("Mounts")
		v2514("Mounts", function()
			v2481(v2547(p508, "Mount Shop", "Checking..."), t160.mounts, 2)
			v2522(p508, "Auto Buy The Best Mount In The Shop", "AutoMount", v2517("autoMount"))
			v2522(p508, "Auto Ride My Best Mount", "AutoRide", v2517("autoRide"))
		end)
		p508:Section("Trails")
		v2514("Trails", function()
			v2522(p508, "Auto Buy Better Trails", "AutoTrail", v2517("autoTrail"))
			v2522(p508, "Auto Wear My Best Trail", "AutoWearTrail", v2517("autoWearTrail"))
		end)
		p508:Section("Base Skins")
		v2514("Base Skins", function()
			v2522(p508, "Auto Wear My Best Base Skin (Best Hatch Bonus)", "AutoSkin", v2517("autoSkin"))
		end)
	end
	local function v2677(p509)
		p509:Section("Rewards")
		v2514("Rewards", function()
			v2522(p509, "Auto Claim Quests", "AutoQuests", v2517("autoQuests"))
			v2522(p509, "Auto Claim Daily Gift", "AutoDaily", v2517("autoDaily"))
			v2522(p509, "Auto Claim Pet Index Rewards", "AutoIndex", v2517("autoIndex"))
			v2522(p509, "Auto Claim Offline Cash", "AutoOffline", v2517("autoOffline"))
			v2522(p509, "Auto Claim Free Gift Chest (Group Members)", "AutoFreeGift", v2517("autoFreeGift"))
			v2526(p509, "Claim Everything Now", function()
				local claims = t2.claims

				t83.quests()
				t83.daily()
				t83.index()
				t83.offline()
				t83.moonEgg()
				t83.freeGift()
				v44("Rewards", t2.claims > claims and "Claimed " .. t2.claims - claims .. " reward(s)." or "Nothing to claim right now.", "Info")
			end)
		end)
		p509:Section("Codes")
		v2514("Codes", function()
			local s12 = ""

			p509:Input({
				Title = "Code",
				Placeholder = "Type a code here",
				Callback = function(p510)
					s12 = tostring(p510 or "")
				end
			})
			v2526(p509, "Redeem Code", function()
				if s12:gsub("%s", "") == "" then
					v44("Codes", "Type a code first.", "Warning")

					return
				end

				local Code, v2681, v2682 = t11.invoke("Code", s12)
				local v2683 = v44
				local s13 = "Codes"
				local v2685 = Code

				if v2685 then
					v2685 = v2681 == true and "Code redeemed!"

					if not v2685 then
						v2685 = tostring(v2682 or v2681 or "Wrong or used code.")
					end
				end

				v2685 = v2685 or "Could not reach the game."

				local v2686 = Code and v2681 == true

				v2683(s13, v2685, v2686 and "Success" or "Warning")
			end)
		end)
	end
	local function v2687(p511)
		p511:Section("Christmas Update")
		v2514("Christmas Update", function()
			v2481(v2547(p511, "Christmas Event Timers", "Checking..."), t94.xmasText, 1)
		end)
		p511:Section("Reindeer Rescue")
		v2514("Reindeer Rescue", function()
			v2481(v2547(p511, "Reindeer Rescue", "Checking..."), t91.text, 1)
			v2522(p511, "Auto Do The Reindeer Rescue (Chop, Feed, Deliver Gifts)", "AutoRescue", v2517("autoRescue"))
		end)
		p511:Section("Event Alerts")
		v2514("Event Alerts", function()
			v2522(p511, "Notify Me When An Event Starts", "EventAlerts", v2517("eventAlerts"))
		end)
		p511:Section("Snowman Event")
		v2514("Snowman Event", function()
			v2481(v2547(p511, "Snowman", "Checking..."), t89.text, 1)
			v2522(p511, "Auto Chop Snowy Trees First (Gets Snow For The Snowman)", "SnowFirst", function(p512)
				t3.snowFirst = p512

				if not p512 then
					t22.stop()
				end
			end)
			v2522(p511, "Auto Build The Snowman (Claims Every Reward)", "AutoSnowman", v2517("autoSnowman"))
			v2526(p511, "Teleport To Puddles The Snowman", function()
				t166.go(t89.spot())
			end)
		end)
		p511:Section("Titan Boss")
		v2514("Titan Boss", function()
			v2481(v2547(p511, "Titan", "Checking..."), t28.text, 1)
			v2522(p511, "Auto Fight The Titan Boss", "AutoTitan", function(p513)
				t3.autoTitan = p513

				if not p513 then
					t22.stop()
				end
			end)
		end)
		p511:Section("Giant Christmas Tree")
		v2514("Giant Christmas Tree", function()
			v2481(v2547(p511, "Giant Tree", "Checking..."), t26.text, 1)
			v2522(p511, "Auto Chop The Giant Christmas Tree", "AutoGiant", function(p514)
				t3.autoGiant = p514

				if not p514 then
					t22.stop()
				end
			end)
		end)
		p511:Section("Holiday Trees And Gifts")
		v2514("Holiday Trees And Gifts", function()
			v2481(v2547(p511, "Holiday Status", "Checking..."), t84.text, 1)
			v2522(p511, "Auto Chop Holiday Trees", "HolidayChop", function(p515)
				t3.holidayChop = p515

				if not p515 then
					t22.stop()
				end
			end)
			v2522(p511, "Auto Carry Holiday Gifts Home", "HolidayCarry", v2517("holidayCarry"))
			v2522(p511, "Auto Open Ready Holiday Gifts", "HolidayOpen", v2517("holidayOpen"))
			v2522(p511, "Auto Give Goblin Keys And Collect His Reward", "HolidayGoblin", v2517("holidayGoblin"))
		end)
		p511:Section("Wheels And Present")
		v2514("Wheels And Present", function()
			v2481(v2547(p511, "Spins", "Checking..."), t27.text, 1)
			v2522(p511, "Auto Use Free Lucky Wheel Spins", "AutoSpins", v2517("autoSpins"))
			v2522(p511, "Auto Claim The Christmas Tree Present", "AutoPresent", v2517("autoPresent"))
		end)
		p511:Section("Christmas Shop")
		v2514("Christmas Shop", function()
			v2481(v2547(p511, "Event Info", "Checking..."), t160.xmas, 1)

			local t170 = {}

			for _, v in ipairs(t79.xmasItems()) do
				table.insert(t170, v.label)
			end

			v2548(p511, "Buy These With Chocolate", t170, "XmasItems", "xmasItems")
			v2525(p511, "Always Keep This Much Chocolate", "KeepChoc", 0, 1000, 0, 10, v2517("keepChoc"))
			v2522(p511, "Auto Buy From The Christmas Shop", "AutoXmas", v2517("autoXmas"))
		end)
	end
	local function v2691(p516)
		p516:Section("This Session")
		v2514("This Session", function()
			v2481(v2547(p516, "Session", "Checking..."), t107.session, 1)
			v2526(p516, "Reset Session Stats", function()
				t107.snapshot()
				v44("Stats", "Session stats reset.", "Success")
			end)
		end)
		p516:Section("Pets Hatched By Rarity")
		v2514("Pets Hatched By Rarity", function()
			v2481(v2547(p516, "This Session", "Checking..."), t107.tiers, 2)
		end)
		p516:Section("Recent Pets")
		v2514("Recent Pets", function()
			v2481(v2547(p516, "Last 10 Pets", "Checking..."), t107.recent, 2)
		end)
	end
	local function v2692(p517)
		p517:Section("Discord Webhook")
		v2514("Discord Webhook", function()
			p517:Input({
				Title = "Webhook Link",
				Placeholder = "https://discord.com/api/webhooks/...",
				Flag = "WebhookUrl",
				Callback = function(p518)
					t3.webhook = tostring(p518 or "")
				end
			})
			p517:Input({
				Title = "Second Webhook For Rare Stuff (Optional)",
				Placeholder = "Rare pets, mutations and problems go here",
				Flag = "WebhookRare",
				Callback = function(p519)
					t3.webhookRare = tostring(p519 or "")
				end
			})
			p517:Input({
				Title = "My Discord User ID (For Pings)",
				Placeholder = "123456789012345678",
				Flag = "WebhookPing",
				Callback = function(p520)
					t3.hookPing = tostring(p520 or "")
				end
			})
			v2522(p517, "Ping Me On Good Pets And Problems", "HookPingOn", v2517("hookPingOn"))
			v2522(p517, "Show Stats As Plain Text Instead Of Boxes", "HookPlain", v2517("hookPlain"))
			v2526(p517, "Send Test Message", function()
				task.spawn(function()
					local v2693, v2694 = t14.send("NEOX HUB Connected", "Your webhook works.\n" .. t14.progressText(), nil, true)

					v44("Webhook", v2693 and "Test message sent." or v2694, v2693 and "Success" or "Warning")
				end)
			end)
			v2526(p517, "Send A Progress Report Now", function()
				task.spawn(function()
					local v2695, v2696 = t14.send("Progress Report", t14.progressText(), 3900150)

					v44("Webhook", v2695 and "Report sent." or v2696, v2695 and "Success" or "Warning")
				end)
			end)
		end)
		p517:Section("Pets")
		v2514("Pets", function()
			local v2697 = t11.cfg()

			v2522(p517, "I Hatch A Pet", "HookHatch", v2517("hookHatch"))
			v2552(p517, "Lowest Rarity To Send", v2697 and v2697.Tiers or {}, "HookHatchMin", "hookHatchMin")
			v2522(p517, "I Hatch A Mutated Pet", "HookMutated", v2517("hookMutated"))
			v2522(p517, "I Hatch A Giant Pet", "HookGiantPet", v2517("hookGiantPet"))
			v2522(p517, "An Egg In My Incubator Mutates", "HookEggMut", v2517("hookEggMut"))
			v2522(p517, "A Trade Finishes", "HookTrade", v2517("hookTrade"))
		end)
		p517:Section("Fruit")
		v2514("Fruit", function()
			v2522(p517, "I Pick Up A Giant Fruit", "HookGiantFruit", v2517("hookGiantFruit"))
			v2522(p517, "I Pick Up A Fruit With My Wanted Mutation", "HookWantMut", v2517("hookWantMut"))
			v2522(p517, "A Giant Fruit Appears", "HookGiantSpawn", v2517("hookGiantSpawn"))
			v2522(p517, "A Mutated Tree Spawns", "HookMutTree", v2517("hookMutTree"))
		end)
		p517:Section("Progress")
		v2514("Progress", function()
			v2522(p517, "I Get Strong Enough For A New Zone", "HookZone", v2517("hookZone"))
			v2522(p517, "I Build A Snowman Part", "HookSnowman", v2517("hookSnowman"))
			v2522(p517, "An Event Starts (Giant Tree, Titan, Rescue, Snowman)", "HookEvents", v2517("hookEvents"))
			v2522(p517, "Send A Progress Report", "HookReport", function(p521)
				t3.hookReport = p521
				t118.lastReport = os.clock()
			end)
			v2525(p517, "Send A Report Every (Minutes)", "HookEvery", 5, 120, 30, 5, v2517("hookEvery"))
		end)
		p517:Section("Problems")
		v2514("Problems", function()
			v2522(p517, "The Auto Farm Gets Stuck", "HookStuck", v2517("hookStuck"))
			v2522(p517, "I Get Disconnected Or Kicked", "HookKick", v2517("hookKick"))
			v2522(p517, "My Pet Bag Is Full", "HookPetsFull", v2517("hookPetsFull"))
			v2522(p517, "I Get Caught In A Bear Trap", "HookTrapped", v2517("hookTrapped"))
			v2522(p517, "Another Player Hits Me With A Bat", "HookHit", function(p522)
				t3.hookHit = p522
				t31.hook()
			end)
			v2522(p517, "I Reach My Farm Goal", "HookGoal", v2517("hookGoal"))
		end)
	end
	local function v2698(p523)
		p523:Section("ESP")
		v2514("ESP", function()
			v2522(p523, "Fruit ESP", "FruitEsp", function(p524)
				t3.fruitEsp = p524

				if not p524 then
					t120.clear()
				end
			end)
			v2522(p523, "Highlight Players Carrying Fruit", "CarrierEsp", function(p525)
				t3.carrierEsp = p525
				t120.carriers()
			end)
		end)
		p523:Section("Player And World ESP")
		v2514("Player And World ESP", function()
			v2522(p523, "Player ESP (Name And Fruit)", "EspPlayers", v2517("espPlayers"))
			v2522(p523, "Show Distance", "EspDistance", v2517("espDistance"))
			v2522(p523, "Glow Players Through Walls", "EspChams", v2517("espChams"))
			v2522(p523, "Tracer Lines To Players", "EspTracers", function(p526)
				t3.espTracers = p526

				if p526 and type(Drawing) ~= "table" then
					v44("ESP", "Your executor doesn't support tracer lines.", "Warning")
				end
			end)
			v2522(p523, "Mutated Tree ESP", "EspMutTrees", v2517("espMutTrees"))
			v2522(p523, "Egg ESP (Ready And Mutated Eggs)", "EspEggs", v2517("espEggs"))
			v2522(p523, "Holiday Tree And Gift ESP", "EspHoliday", v2517("espHoliday"))
			v2522(p523, "Snowy Tree ESP", "EspSnowy", v2517("espSnowy"))
			v2522(p523, "Bear Trap ESP", "EspTraps", v2517("espTraps"))
			v2525(p523, "ESP Max Distance", "EspDist", 100, 5000, 1500, 50, v2517("espDist"))
		end)
		p523:Section("Screen")
		v2514("Screen", function()
			v2522(p523, "On-Screen Farm Info", "Overlay", function(p527)
				t3.overlay = p527
				t121.step()
			end)
		end)
		p523:Section("World")
		v2514("World", function()
			v2522(p523, "Full Bright", "FullBright", function(p528)
				t3.fullBright = p528
				t123.bright(p528)
			end)
		end)
		p523:Section("Camera")
		v2514("Camera", function()
			v2522(p523, "Custom Field Of View", "FovOn", function(p529)
				t3.fovOn = p529
				t123.fov()
			end)
			v2525(p523, "Field Of View", "Fov", 40, 120, 90, 1, function(p530)
				t3.fov = p530
				t123.fov()
			end)
		end)
	end
	local function v2699(p531)
		p531:Section("Protection")
		v2514("Protection", function()
			v2522(p531, "Anti AFK", "AntiAfk", v2517("antiAfk"))
			v2522(p531, "Auto Reconnect On Kick", "AutoReconnect", v2517("autoReconnect"))
			v2522(p531, "Reset Character If The Farm Gets Stuck", "ResetStuck", v2517("resetStuck"))
			v2522(p531, "Stop Everything When A Game Developer Joins", "DevStop", v2517("devStop"))
			v2522(p531, "Leave The Server When A Game Developer Joins", "DevLeave", v2517("devLeave"))
			v2522(p531, "Anti Void (Puts You Back If You Fall Off The Map)", "AntiVoid", v2517("antiVoid"))
			v2522(p531, "Quiet Mode (Only Show Warnings And Errors)", "QuietMode", v2517("quietMode"))
		end)
		p531:Section("Anti Trap")
		v2514("Anti Trap", function()
			v2522(p531, "Walk Around Bear Traps (No More Getting Stunned)", "AvoidTraps", v2517("avoidTraps"))
			v2522(p531, "Never Chop Or Grab Fruit Right Next To A Trap", "TrapSafe", v2517("trapSafe"))
			v2522(p531, "Notify Me When I Get Trapped", "TrapAlert", v2517("trapAlert"))
			v2481(v2547(p531, "Traps", "Checking..."), function()
				return "Bear Traps Nearby: " .. #t22.traps() .. "   Traps Avoided: " .. (t22.dodged or 0) .. "   Times Trapped: " .. (t2.trapped or 0)
			end, 2)
		end)
		p531:Section("Movement (Can Get You Banned)")
		v2514("Movement", function()
			v2522(p531, "Custom Walk Speed", "WsOn", v2517("wsOn"))
			v2525(p531, "Walk Speed", "Ws", 16, 100, 24, 1, v2517("ws"))
			v2522(p531, "Custom Jump Power", "JpOn", v2517("jpOn"))
			v2525(p531, "Jump Power", "Jp", 50, 200, 60, 5, v2517("jp"))
			v2522(p531, "Infinite Jump", "InfJump", v2517("infJump"))
			v2522(p531, "Noclip", "Noclip", v2517("noclip"))
			v2522(p531, "Fly", "Fly", v2517("fly"))
			v2525(p531, "Fly Speed", "FlySpeed", 10, 150, 50, 5, v2517("flySpeed"))
		end)
	end
	local function v2700(p532)
		p532:Section("Overview")
		v2514("Overview", function()
			v2481(v2547(p532, "Combat Status", "Checking..."), t31.text, 1)
		end)
		p532:Section("Anti Hit")
		v2514("Anti Hit", function()
			v2522(p532, "Anti Knockback (Get Up Instantly When Hit)", "AntiKnock", function(p533)
				t3.antiKnock = p533
				t31.hook()
			end)
			v2522(p532, "Stay In Place When Hit (No Getting Pushed Away)", "HoldSpot", function(p534)
				t3.holdSpot = p534
				t31.hook()
			end)
			v2522(p532, "Dodge Bat Swings (Step Away When Someone Swings Near Me)", "DodgeSwings", function(p535)
				t3.dodgeSwings = p535
				t31.hook()
			end)
			v2522(p532, "Keep Away From Players With A Bat While Carrying Fruit", "KeepAway", v2517("keepAway"))
			v2522(p532, "Auto Grab My Fruit Back When I Get Hit", "Regrab", function(p536)
				t3.regrab = p536
				t31.hook()
			end)
			v2522(p532, "Notify Me When Someone Hits Me", "HitAlert", function(p537)
				t3.hitAlert = p537
				t31.hook()
			end)
		end)
		p532:Section("Attack")
		v2514("Attack", function()
			v2522(p532, "Auto Bat Players Near Me (Grabs The Fruit They Drop)", "BatAura", function(p538)
				t3.batAura = p538
				t31.hook()
			end)
			v2552(p532, "Who To Hit (Empty = Players Carrying Fruit)", {
				"Players Carrying Fruit",
				"Players Who Hit Me",
				"Everyone Near Me"
			}, "BatWho", "batWho")
			v2522(p532, "Longer Bat Reach (Hits Up To 12 Studs Away)", "BatReach", v2517("batReach"))
			v2522(p532, "Chase Players Carrying Fruit (Only While The Farm Is Off)", "BatChase", v2517("batChase"))
			v2522(p532, "Also Hit My Friends", "BatFriends", v2517("batFriends"))
		end)
		p532:Section("Visuals")
		v2514("Combat Visuals", function()
			v2522(p532, "Highlight Players Holding A Bat", "BatEsp", v2517("batEsp"))
		end)
	end
	local function v2701(p539)
		p539:Section("Performance")
		v2514("Performance", function()
			v2522(p539, "Limit FPS", "FpsCapOn", function(p540)
				t3.fpsCapOn = p540

				if p540 then
					if not v2478(v48(t3.fps, 240)) then
						v44("Performance", "Your executor can't change the FPS cap.", "Warning")
					end

					t2.fpsSet = true
				else
					v2478(0)
				end
			end)
			v2525(p539, "Max FPS", "Fps", 10, 360, 240, 5, function(p541)
				t3.fps = p541

				if v31("fpsCapOn") then
					v2478(p541)
				end
			end)
			v2522(p539, "Turn Off 3D Rendering (Saves CPU)", "NoRender", function(p542)
				pcall(function()
					RunService:Set3dRenderingEnabled(not p542)
				end)
			end)
			v2522(p539, "Hide Particles", "NoParticles", function(p543)
				t3.noParticles = p543
				t123.particles(p543)
			end)
			v2522(p539, "Low Graphics", "LowGraphics", function(p544)
				t3.lowGraphics = p544
				t123.graphics(p544)
			end)
			v2522(p539, "Stop Rendering When Roblox Is In The Background", "BgNoRender", v2517("bgNoRender"))
			v2522(p539, "Hide Other Players", "HideOthers", function(p545)
				t3.hideOthers = p545
				t123.others()
			end)
			v2522(p539, "Hide Other Players' Pets", "HidePetsOthers", function(p546)
				t3.hidePetsOthers = p546
				task.spawn(t124.step)
			end)
			v2522(p539, "Hide Other Players' Pens (Their Whole Base)", "HidePens", function(p547)
				t3.hidePens = p547
				task.spawn(t124.step)
			end)
			v2522(p539, "Make Pets Smaller (Less Lag)", "SmallPets", function(p548)
				t3.smallPets = p548
				t123.setting("SmallPets", p548)
			end)
			v2522(p539, "Mute Game Music And Sounds", "MuteGame", function(p549)
				t3.muteGame = p549
				t123.setting("Music", not p549)
				t123.setting("Sounds", not p549)
			end)
		end)
	end
	local function v2702(p550)
		p550:Section("Overview")
		v2514("Overview", function()
			v2481(v2547(p550, "Server Info", "Checking..."), t107.server, 1)
			v2481(v2547(p550, "Script Health", "Checking..."), t160.health, 2)
		end)
		p550:Section("Server")
		v2514("Server", function()
			v2522(p550, "Auto Hop When Ping Is High", "PingHop", function(p551)
				t3.pingHop = p551
				t153.since = nil
			end)
			v2525(p550, "Max Ping (ms)", "HopPing", 150, 1500, 400, 50, v2517("hopPing"))
			v2522(p550, "Auto Hop When My Zone Is Crowded", "CrowdHop", v2517("crowdHop"))
			v2525(p550, "Most Players Allowed In My Zone", "CrowdMax", 1, 10, 3, 1, v2517("crowdMax"))
			v2526(p550, "Rejoin", rejoin)
			v2526(p550, "Server Hop", function()
				if not hop(false) then
					v44("Server", "No other server found.", "Warning")
				end
			end)
			v2526(p550, "Join Smallest Server", function()
				if not hop(true) then
					v44("Server", "No other server found.", "Warning")
				end
			end)
		end)
		p550:Section("Utility")
		v2514("Utility", function()
			v2526(p550, "Copy Job Id", function()
				v28:Copy(game.JobId)
			end)
		end)
	end
	local function v2703()
		if not t2.alive then
			return
		end

		t2.alive = false
		table.clear(t5)
		pcall(t22.stop)
		pcall(t120.clear)
		t3.carrierEsp = false
		pcall(t120.carriers)
		t3.batEsp = false
		pcall(t31.espStep)
		pcall(t115.clear)
		pcall(t121.remove)
		pcall(t30.clear)
		pcall(t126.close)
		t3.wsOn = false
		t3.jpOn = false
		t3.noclip = false
		t3.fly = false
		pcall(t101.step)
		pcall(t22.ghost, false)
		t3.fovOn = false
		pcall(t123.fov)
		pcall(t123.bright, false)
		pcall(t123.particles, false)

		if t2.gfxSaved then
			pcall(t123.graphics, false)
		end

		if t3.hideOthers then
			t3.hideOthers = false
			pcall(t123.others)
		end

		pcall(t124.clear)

		if t2.fpsSet then
			v2478(0)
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
		v19.NEOX_CAT_Unload = nil
	end

	v2535 = v28:CreateWindow({
		Title = "NEOX HUB",
		Subtitle = "Chop a Tree and Grow an Egg",
		Keybind = "RightControl",
		Size = UDim2.fromOffset(720, 480),
		ResetOnUnload = true,
		ErrorNotifications = false,
		Loading = {
			Title = "NEOX HUB",
			Text = "Loading Chop a Tree and Grow an Egg"
		},
		ConfigurationSaving = {
			Enabled = true,
			FolderName = "NEOX HUB",
			FileName = "ChopATreeGrowAnEgg",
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
						Title = "Backpack Fix And Game Update",
						Tag = "Dec 29, 2026",
						Changes = {
							"Fixed the fruit bag counting as full at 200 when you own the Double Inventory pass: the script now uses the game's real limit (400 with the pass)",
							"Same fix for pets, eggs and equipment limits",
							"Updated Reindeer Rescue for the new game version: it now picks up cookies, feeds the reindeer and delivers gifts the new way",
							"Christmas Event Timers in the Event tab now show live countdowns for the Lucky Wheel, Christmas Shop, Lobby Event, Bundles, Santa's Night and Save The Snowman",
							"Galaxy Graveyard (Zone 29) is now marked Open",
							"NEOX Tree Finder is now a Premium only feature"
						}
					},
					{
						Title = "Tree Finder Redesign",
						Tag = "Dec 24, 2026",
						Changes = {
							"Tree Finder now shows a picture of every fruit with a mutation colored tile",
							"Tree Finder rows show every mutation and giant size as tags, ground fruit is marked",
							"Tree Finder shows when each tree resets and how many players are in the server, full servers in red",
							"Tree Finder shows a live timer for when the trees in your server reset",
							"Tree Finder has a cleaner, organized layout with the picture, name, details and tags lined up",
							"Tree Finder rows now show zone, tree HP, XP per fruit and how long the tree takes you to chop",
							"Tree Finder shows if you are strong enough to chop each tree, or how much strength you need",
							"New I Can Chop filter in the Tree Finder to only show trees you can chop",
							"Fixed the Sort dropdown and Clear button overlapping",
							"Renamed to NEOX TREE FINDER",
							"New Tree Finder filters: Trees Only, Ground Fruit, Not Full and Fresh (seen in the last 30 seconds)",
							"Fixed the farm getting stuck going back and forth to an upgrade the game wouldn't accept: it now checks if it worked and skips it for a while if not",
							"Same check for buying and wearing trails, riding mounts, equipping your best axe and the free gift",
							"Chop Status now shows what the farm is doing right now",
							"Fixed the farm standing still on Upgrading your training: upgrades are now bought from where you stand, and any trip to an upgrade gives up after 25 seconds",
							"New Tree Finder sorts: Most XP, Fastest To Chop, Most Time Left, Resets Soonest, Fewest Players and Lowest HP",
							"Click a tree in the Tree Finder to see more: players, when it was seen, reset time, strength needed, giant size, fruit XP and server ID",
							"Fixed the farm freezing right after training: it now stops training properly before walking away",
							"When the farm unsticks itself it now also resets movement like a fresh start and skips upgrades for 2 minutes",
							"Fixed the farm standing still on Chopping a tree when its hits weren't landing: the stuck guard now catches it",
							"If nothing gets chopped for 3 minutes the farm restarts itself",
							"If the farm gets stuck twice in 10 minutes it respawns your character, which fixes it like restarting the game used to",
							"Script Health now shows the last thing the farm got stuck on and why",
							"Farm Status and Chop Status show the exact step the farm is on and for how long",
							"If any farm step takes too long (moving, deciding or an errand) the farm restarts itself right away",
							"If the farm switched to walking to stay safe, it goes back to gliding after 3 minutes instead of 15",
							"Tree Finder: new Alert New Matches switch, notifies you when a new tree matches your filters",
							"Tree Finder: new Auto Join Best Match switch, joins the best server for your filters (5 second countdown, skips full servers and trees you can't chop)",
							"Tree Finder shows how many trees match your filters",
							"Tree Finder has a calmer, cleaner look with plain switches and less color",
							"Tree Finder filters moved into a Filter dropdown next to Sort, no more side scrolling: Show options with checkboxes and a Mutation list with counts",
							"Filter button shows how many filters are on",
							"Skip Trees Other Players Are Chopping now falls back to busy trees when every tree is busy, instead of standing still",
							"With picked zones the farm now chops the one that gives the most XP per minute for you, not just the highest one",
							"If every picked zone fails it keeps trying your picked zones instead of switching to a zone you didn't pick",
							"Big trees are no longer given up on after 4 minutes when your hits are landing",
							"Clearer farm status when waiting: mutated tree or regrowing trees",
							"Fixed Damage Per Hit being measured wrong when a hit finished off a small tree",
							"Tree Finder: Fewest Players sort now notes that some small servers are private and can't be joined",
							"Rebuilt fruit pickup: waits for the fruit to be ready, gets in range, waits until the game shows the prompt, presses it and confirms you are carrying it",
							"Pickup tries 3 ways in a row (normal, right next to the fruit, direct trigger) and stops right away if someone else took the fruit",
							"Auto Chop alone never trains anymore, training only happens with Auto Train or Full Auto Farm",
							"Fixed training standing still away from the training log: it now walks there properly and uses Travel to your base if needed",
							"Farm Status shows your fruit bag and explains when it is full of fruit the farm keeps",
							"Fixed the farm freezing on loading area: asking the game to load a far away zone could hang forever, now it never waits more than 1.5 seconds",
							"Tree Finder no longer asks the game to load every zone, which could block the farm from loading the zone it needs",
							"Fixed carrying fruit while the forest exit is closed: the farm now waits next to the exit instead of giving up on the fast exit for the whole session",
							"Every game request, path search, friend check and web request now has a time limit so nothing can freeze the farm or other features",
							"Movement no longer uses path finding: the farm moves in a straight line to where it needs to go and passes through trees and walls",
							"New Hide Other Trees While Chopping in the Chop tab: only the tree you are chopping stays visible",
							"Smoother and faster gliding: eases into speed, stops as soon as it is in reach instead of going to the exact spot",
							"Fixed slow pickups after chopping: the farm no longer chases fruit while it is still falling, it walks to where the fruit will land and grabs it the moment it lands",
							"Safe Glide Speed now goes up to 6x your walk speed",
							"New Auto Find The Fastest Safe Speed in Travel: speeds up a little every 45 seconds until the game pushes back, then stays just under that",
							"Fixed the farm getting stuck on Picking up while riding a mount: the mount lifts you up and the script thought the fruit was too far"
						}
					},
					{
						Title = "Snowman Event And Game Update Fixes",
						Tag = "Dec 24, 2026",
						Changes = {
							"Added Snowman Event section in the Event tab",
							"Added Auto Chop Snowy Trees First (picks the fastest snow, glowing trees first)",
							"Added Auto Build The Snowman (talks to Puddles and builds every part you can afford)",
							"Added Snowman live status (snow, next part, reward, time left)",
							"Added Teleport To Puddles The Snowman",
							"Added Snowy Tree ESP",
							"Added Puddles The Snowman to Travel places",
							"Added webhook for snowman parts built",
							"Added snowy trees and snowman parts to Stats",
							"Full Auto Farm and Best Farm Setup now build the snowman too",
							"Fixed the farm getting stuck on trees hidden by the Reindeer Rescue event",
							"Chopping now pauses during the game's tree cutscenes instead of giving up on the tree",
							"Added the new Jolly, Aurora, Gingerbread and Sugarplum mutations to the mutation lists",
							"Added Instant Feed (feeds eggs without waiting for the eating animation)",
							"Added Auto Drink Strength Potions While Training (only when no boost is running)",
							"Added Drink A Strength Potion Now and a Strength Boost status",
							"Clearer names for many toggles",
							"Fixed the game pulling you back: new Safe Glide moves you along a real path at a safe speed",
							"Added Safe Glide Speed (2x your walk speed by default, up to 4x)",
							"Safe Glide learns the game's speed limit: if you get pulled back once, it stays under that speed",
							"Faster trips home: walks to the forest exit, then uses the game's Travel to your base",
							"Added How The Farm Moves You (Safe Glide, Real Walking or Fast Teleport)",
							"Anti-cheat protection: if the game pulls you back, the script slows down or switches to walking by itself",
							"Fast Teleport now switches to Safe Glide the moment the game pulls you back",
							"Added Walk Around Bear Traps (players put traps at the forest exit)",
							"Added Bear Trap ESP",
							"Added Stop Everything When A Game Developer Joins",
							"Added Leave The Server When A Game Developer Joins",
							"Movement Status now shows your mode, real speed, pullbacks and traps avoided",
							"New tabs: Full Auto Farm, Chop, Training, Feed & Eggs and Pen & Pets, so everything is easy to find",
							"Added Switch From Chopping To Training When (8 conditions you can mix)",
							"Conditions: no trees left, too weak for next zone, fruit bag full, eggs don't need fruit, 2x boost running, have potions, zone crowded, timer",
							"Training Status now shows why you are training",
							"Toggles that Full Auto Farm already does now stay off and tell you instead",
							"Turning on Full Auto Farm turns off the toggles it already covers",
							"Full Auto Farm now also does: grab giant fruit, Giant Christmas Tree, free wheel spins, tree present, potions while training, instant feed and walking around bear traps",
							"Best Farm Setup now only turns on Full Auto Farm, snowy trees first and protection",
							"New tabs: Feeding, Eggs, Pen, Pets and Planting",
							"Feeding: Fruit Order, Never Feed These Mutations, Never Feed Giant Fruit, Egg Order and Feeding Status",
							"Eggs: Only Take Eggs When My Pen Has Room and Notify Me When An Egg Mutates",
							"Pen: Which Eggs Go In First (best, fastest hatching or mutated) and Put My Best Egg In The Pen Now",
							"Pets: Auto Lock Mutated, Giant or chosen rarity pets so they can't be sold, plus a My Pets overview",
							"Pets: Notify Me When I Hatch A Mutated Or Giant Pet",
							"Planting: Fruit To Plant, Take The Fruit Out When, Plant Or Take Out Now and a garden overview",
							"Fixed Auto Plant taking the fruit back out before the garden could mutate it",
							"Added webhook for mutated eggs",
							"Moved incubator, pen, training log and garden upgrades into their own tabs",
							"Fixed Pen tab showing raw pet data: now shows a clean list of pen pets with their income",
							"Added Pen Income, Pen Upgrade Check (weakest pen pet vs best pet in your bag)",
							"Added Put My Best Pets In The Pen Now and Take My Weakest Pet Out Of The Pen",
							"Added Notify Me When A Pen Egg Is Ready To Hatch",
							"Pen eggs now show their real names and how many are ready",
							"Fixed the farm not picking up fruit: removed Instant Interact, the game checks the hold time on its server",
							"Added Chop Status (trees per hour, damage, time per tree, current tree HP)",
							"Added How To Pick Trees (smartest, nearest, lowest health or fewest players)",
							"Added Skip Trees Other Players Are Chopping",
							"Added Only Grab Giant Fruit Of At Least (+%)",
							"Added Mutation Hunt: Notify Me When A Mutated Tree Spawns and Auto Server Hop When No Mutated Trees",
							"Added webhook for mutated trees",
							"Moved Auto Use My Best Axe to the Chop tab",
							"New Trading tab",
							"Trade Status: what they give, what you give, pet income on both sides and who is ready",
							"Auto Accept Trade Requests From (friends only or everyone)",
							"Auto Decline Requests From Non-Friends and Auto Decline Every Trade Request",
							"Send Trade Request to any player in the server",
							"Quick offer buttons: weakest pets, pets of a rarity, eggs, secured fruit, Time Points and Chocolate, clear offer",
							"Ready, Not Ready and Cancel Trade buttons",
							"Anti-Scam: unreadies you if they change their offer after you are ready",
							"Auto Ready When Their Pets Make More Than Mine (with a minimum margin)",
							"Trade History (last 5 trades) and a webhook when a trade finishes",
							"Fixed Get Closer To Trade: Send Trade Request now walks you to the player first",
							"Tells you why a player can't trade (in the forest, carrying fruit or in the tutorial)",
							"Added Block Trade Requests From This Player",
							"Added Add My Duplicate Pets (Keeps The Best One) and Add My Pets With That Mutation",
							"Added Notify Me When They Change Their Offer",
							"Added Auto Cancel Trades Longer Than (Minutes)",
							"Added Auto Fill My Offer When A Trade Starts (pick what to fill it with)",
							"Added Auto Add My Time Points And Chocolate",
							"Added Auto Send Trade Requests To This Player and To Everyone (One By One)",
							"Trade Status now shows auto send progress and trades finished",
							"New Tree Finder tab",
							"Tree Finder: one toggle opens a window with giant fruit and mutated trees in other servers",
							"Search, sort (giant, newest, mutation), mutation filter chips and a Join button on every tree",
							"Tree Finder now checks every zone of your server before sharing it, so more trees show up for everyone",
							"Tree Finder now shows if it is connected to the NEOX server, how many servers are sharing and when it last updated",
							"Redesigned the Tree Finder window: cleaner layout, hover effects, gradient tags, colored filter chips and a status bar",
							"Tree Finder window is smaller and cleaner with the NEOX N badge",
							"Tree Finder security: every request is signed, old or copied requests are rejected, fake data is filtered out and spam is rate limited",
							"Tree Finder accuracy: shares every 15s and right away when something changes, list updates every 5s",
							"Tree Finder only shows trees that are still standing, with their HP and when the trees reset",
							"Ground fruit only shows if anyone can grab it and has time left, with a countdown",
							"Chopped trees and picked fruit disappear from the list right away when a player in that server sees it",
							"Tree Finder redesign: no pictures, icon buttons, color bars, HP bars, live timers and smooth animations",
							"Tree Finder list no longer flickers, it only rebuilds when the data or your filters change",
							"Tree Finder buttons now have icons and text, a real Sort dropdown (biggest giant, newest, most mutations, highest zone) and pages with Prev and Next",
							"Added Auto Do The Reindeer Rescue: chops cookie and gift trees, feeds the reindeer, picks up and delivers gifts",
							"Added Reindeer Rescue status (trees, reindeer fed, gifts delivered)",
							"Added Notify Me When An Event Starts and a webhook for it (Giant Tree, Titan, Rescue, Snowman)",
							"Full Auto Farm now also does the Reindeer Rescue",
							"New Anti Trap section: walk around traps, never chop or grab fruit next to a trap, trapped alerts and trap stats",
							"Tree standing spots now move around traps automatically",
							"Webhook upgrade: your avatar, stats shown as neat boxes, server and session info in the footer",
							"Webhook messages are queued and retried, so Discord never drops them when many happen at once",
							"Added a second webhook for rare stuff (pinged messages go there)",
							"Added webhooks: disconnected or kicked, pet bag full, caught in a trap, farm goal reached",
							"Added Send A Progress Report Now button and a richer progress report",
							"Webhooks now show a picture of the fruit, pet or egg instead of your avatar",
							"Fixed Full Auto Farm freezing on Buying a better axe: game requests now time out after 10 seconds",
							"If buying an axe fails, the farm tells you why and tries again in 5 minutes instead of looping",
							"Added a farm watchdog: if the farm ever freezes for 2 minutes it restarts itself",
							"Fixed chopping standing still forever during the Santa's Night event cutscene flag",
							"Farm Status now shows any script error so problems are easy to report",
							"Fixed picking 2 or more zones: when one zone runs out of trees it now goes to your other zones",
							"Smart zone mode also moves to the next best zone when the best one is empty",
							"Mutated Trees First and Only now search every zone you picked, not just one",
							"Mutation filter now matches mixed mutations too (for example Snowy Gold counts as Gold)",
							"Current Filters shows how many trees are left in each picked zone",
							"New Combat tab with Anti Knockback, Stay In Place When Hit, Dodge Bat Swings and Keep Away From Bats",
							"Combat: Auto Grab My Fruit Back When I Get Hit and Notify Me When Someone Hits Me",
							"Combat: Auto Bat with Who To Hit (fruit carriers, players who hit me, everyone), Longer Bat Reach and Chase",
							"Combat: friends are never hit unless you allow it, and bat holders can be highlighted",
							"Webhook: new alert when another player hits you with a bat",
							"Anti Knockback and Auto Bat moved from the Player tab to the Combat tab",
							"Fixed the farm sometimes standing still next to a fruit it couldn't pick up: it moves closer, tries again, then skips it",
							"New stuck guard: if the farm stands in one place on the same step for 45 seconds it skips that step and keeps going",
							"Farm Status now shows Nothing To Do or Fruit Bag Full instead of an old step when the farm is idle",
							"New Tree Health Bar in the Chop tab: a clean bar in the middle of the tree that drops smoothly as you chop",
							"Option to show health bars on all trees near you",
							"Fixed bat hits, knockbacks and the game's teleports being mistaken for anti-cheat pullbacks, which slowed your movement down for no reason",
							"Movement speed now recovers by itself after 15 minutes with no real pullbacks",
							"Every background task is now watched: if one ever freezes it restarts itself automatically",
							"Fixed Tree Finder freezing if the NEOX server was slow to answer",
							"Fixed a rare freeze when using strength potions and a few rare errors when your character respawns",
							"Lower memory use on long sessions",
							"New Never Stop section in Full Auto Farm: Pause The Farm When I Walk Myself and Rejoin If The Farm Keeps Getting Stuck",
							"New Script Health panel (Full Auto Farm and Server tabs) shows that everything is running",
							"The Farm Got Stuck webhook now also reports each automatic fix",
							"New Anti Void and Quiet Mode in the Player tab",
							"Updated for the 5:30 PM Christmas update: checked every remote, module and path the script uses, all still work",
							"Robux and limited pets (Christmas Egg pets, Snowy Owl, Blizzard Seal, Crystal Dragon, Santa's Warbear, Aurora Whale, Soldier Tiger) are never sold or traded by the script",
							"Chestnuts are no longer fed to random eggs or traded by accident",
							"New Feed My Chestnuts To My Best Egg in the Feeding tab: gives your best egg the chestnut mutation",
							"Fruit the game refuses to feed is skipped for a minute instead of being retried over and over",
							"Ready for the Dec 25 Galaxy Graveyard (Zone 29) and Gravity Papaya trees, including the Tree Finder",
							"New Christmas Update panel in the Event tab: Galaxy Graveyard status, limited sale timer, Snowman timer and chestnuts",
							"Event alerts now tell you when the Dec 25 update goes live",
							"New Hide Other Players' Pets and Hide Other Players' Pens in the Performance tab",
							"Hide Other Players now only hides the players, pets have their own toggle",
							"New Auto Accept The 2x Strength Offer in the Training tab",
							"Fixed the training multiplier bubbles (x1.7 and so on) not being pressed when only Full Auto Farm was on",
							"Multiplier bubbles are pressed faster"
						}
					},
					{
						Title = "Titan Boss, Mutation Hunt, ESP And Safer Chopping",
						Tag = "Dec 21, 2026",
						Changes = {
							"Chopping now swings your axe like a real player (safer)",
							"Giant Christmas Tree also uses real axe swings now",
							"Fixed the goblin walk spot",
							"Added Auto Fight The Titan Boss",
							"Added Auto Pop Training Bubbles (free ones only)",
							"Added Task Cycle (chop and train on a timer)",
							"Added Chop Aura",
							"Added Take Mutated Eggs Right Away",
							"Added Only Use These Incubators",
							"Added Feed My Eggs Now",
							"Added Auto Plant Fruit In My Mutation Garden",
							"Added Go To My Training Spot",
							"Added Player ESP, Distance, Glow And Tracers",
							"Added Mutated Tree, Egg And Holiday ESP",
							"Added Anti Knockback",
							"Added Auto Bat Players Carrying Fruit Near Me",
							"Added Walk Speed, Jump Power, Infinite Jump, Noclip And Fly",
							"Best Farm Setup now also does the Titan, bubbles and anti knockback",
							"Added Filters: Zone, Tree, Fruit Mutation and Pick Up",
							"Zone filter: pick one or more zones, or the nearest one",
							"Tree filter: any tree, mutated trees first or mutated only",
							"Fruit Mutation filter: farm grabs those mutations first, anywhere",
							"Pick Up filter: all fruit or only your mutations",
							"Added Current Filters status",
							"Notifies you when you get a wanted mutation",
							"Added Keep Fruit With My Mutations (Don't Feed Them)",
							"Added webhook ping for wanted mutation fruit",
							"Bat now grabs the fruit the player drops",
							"Added wanted mutations, Titan and holiday counts to Stats",
							"Farm stops a tree early when the Giant Tree or Titan starts",
							"Fixed Feed My Eggs Now doing nothing",
							"Fixed Fly and Noclip fighting with teleports",
							"Bat no longer swaps tools while feeding or planting",
							"Much faster farm: fruit is secured at the forest exit instead of your base",
							"Added Always Carry Fruit To My Base (Slower)",
							"Swings land right on the game's cooldown",
							"Smarter tree pick using your real damage, distance and crowd",
							"Added Feed Eggs When I Have This Many Fruit (fewer trips)",
							"No more pointless Travel jumps near the forest",
							"Added Damage Per Hit and Fruit Secured to Farm Status",
							"Smart zone pick: chops the zone with the most fruit XP per minute for you",
							"Farm won't start a tree it can't finish before the trees reset",
							"Full Auto Farm now buys everything: upgrades, axes, garden, mounts and trails",
							"Smart buying: training first, then new incubators, then the cheapest upgrade",
							"Added Also Sell Weak Pets toggle under Full Auto Farm",
							"Smart selling keeps mutated, giant, locked and your best rarities",
							"Farm Status now shows when you'll reach the next zone and next upgrade"
						}
					},
					{
						Title = "Smart Teleport Fix And Holiday Farm",
						Tag = "Dec 20, 2026",
						Changes = {
							"Fixed teleport getting stuck on fences and walls",
							"Teleport now follows a smart path around walls",
							"Added auto slow down if the game pushes you back",
							"Added Fly Straight Through Walls option",
							"Added Teleport Status (speed, trips, pushbacks)",
							"Added Auto Chop Holiday Trees",
							"Added Auto Carry Holiday Gifts Home",
							"Added Auto Open Ready Holiday Gifts",
							"Added Auto Give Keys To The Goblin And Collect",
							"Added Holiday Status",
							"Added Turn On Best Farm Setup button",
							"Full Auto Farm now also does the holiday event"
						}
					},
					{
						Title = "Teleport Farm And Giant Tree Event",
						Tag = "Dec 20, 2026",
						Changes = {
							"Added a new teleport system, no more walking",
							"Added Teleport Speed slider",
							"Added Walk Instead Of Teleport (Slowest, Safest)",
							"Uses the game's own Travel to jump between base and farm",
							"Added Auto Chop The Giant Christmas Tree",
							"Added Auto Use Free Wheel Spins",
							"Added Auto Claim The Christmas Tree Present",
							"Added Giant Tree and Spins live status",
							"Added Update Log page in Home",
							"Renamed Christmas Event tab to Event",
							"Updated everything for the latest game update (28 zones)"
						}
					}
				}
			} }
		}
	})
	v19.NEOX_CAT_Unload = function()
		v2703()
		pcall(function()
			v28:Destroy()
		end)
	end
	pcall(function()
		v28:OnUnload(v2703)
	end)
	pcall(function()
		v2535:HeaderButton({
			Icon = "discord",
			Tooltip = "Copy Discord invite",
			Callback = function()
				v28:Copy("https://discord.gg/uC5e2NWFQX")
			end
		})
	end)

	local function v2706(p552, p553)
		local _

		return setmetatable({}, {
			__index = function(p554, p555)
				local v2709 = p552[p555]

				if type(v2709) ~= "function" then
					return v2709
				end

				local function v2710(...)
					local ok, result = pcall(v2709, p552, select(2, ...))

					if ok then
						return result
					end

					v44("NEOX HUB", p553 .. ": " .. tostring(result), "Error")

					return nil
				end

				return v2710
			end
		})
	end
	local function v2713(p556, p557, p558, p559)
		return p556:Tab({
			Title = p557,
			Icon = p558,
			Build = function(p560)
				v2511(p557, function()
					p559(v2706(p560, p557))
				end)
			end
		})
	end

	local v2714 = v2535:TabSection({
		Title = "Main"
	})

	v2713(v2714, "Full Auto Farm", "zap", v2527)
	v2713(v2714, "Chop", "axe", v2528)
	v2713(v2714, "Training", "dumbbell", v2529)
	v2713(v2714, "Feeding", "apple", v2531)
	v2713(v2714, "Eggs", "egg", v2532)
	v2713(v2714, "Pen", "box", v2533)
	v2713(v2714, "Pets", "paw-print", v2534)
	v2713(v2714, "Planting", "sprout", v2657)
	v2713(v2714, "Trading", "repeat", v2658)
	v2713(v2714, "Combat", "swords", v2700)
	v2713(v2714, "Tree Finder", "search", v2663)
	v2713(v2714, "Sell", "coins", v2664)
	v2713(v2714, "Upgrades", "trending-up", v2670)
	v2713(v2714, "Shop", "shopping-cart", v2676)
	v2713(v2714, "Rewards", "gift", v2677)
	v2713(v2714, "Event", "snowflake", v2687)
	v2713(v2714, "Stats", "trophy", v2691)
	v2713(v2714, "Webhook", "bell", v2692)

	local v2715 = v2535:TabSection({
		Title = "Utility"
	})

	v2713(v2715, "Travel", "map-pin", v2530)
	v2713(v2715, "Visuals", "eye", v2698)
	v2713(v2715, "Player", "user", v2699)
	v2713(v2715, "Performance", "gauge", v2701)
	v2713(v2715, "Server", "server", v2702)
end

do
	local t171 = {
		file = "NEOX HUB/ChopATreeGrowAnEgg_AutoLoad.txt"
	}

	t171.get = function()
		local ok, result = pcall(function()
			if type(isfile) == "function" and isfile(t171.file) then
				return readfile(t171.file)
			end

			return nil
		end)
		local v2719 = ok and type(result) == "string" and result:gsub("^%s+", ""):gsub("%s+$", "") or nil
		local v2720 = v2719 ~= "" and v2719 or nil

		return v2720
	end
	t171.set = function(p561)
		pcall(function()
			if not (type(isfolder) ~= "function" or type(makefolder) ~= "function" or isfolder("NEOX HUB")) then
				makefolder("NEOX HUB")
			end

			if p561 and p561 ~= "" and p561 ~= "None" then
				writefile(t171.file, p561)
			elseif type(delfile) == "function" and type(isfile) == "function" and isfile(t171.file) then
				delfile(t171.file)
			end
		end)
	end
	t171.list = function()
		local t172 = { "None" }
		local ok, result = pcall(function()
			return v2535:ListConfigs()
		end)
		local v2724 = ok and type(result) == "table" and result or {}

		for _, v in ipairs(v2724) do
			table.insert(t172, v)
		end

		return t172
	end

	local t173 = {}

	t13.stopAll = function()
		for _, v in ipairs(t155) do
			if type(v) == "table" and v.Value == true and type(v.Set) == "function" then
				pcall(v.Set, v, false)
			end
		end

		for k, v in pairs(t3) do
			if v == true and (k:sub(1, 4) == "auto" or k:sub(1, 7) == "holiday" or k == "fullFarm" or k == "grabGiants" or k == "snowFirst") then
				t3[k] = false
			end
		end

		table.clear(t157)
		t22.stop()
		t73.reset()
	end
	v2511("Settings", function()
		local v2732 = v2535:SettingsTab({
			Server = false
		})

		v2732:Section("Auto Load")

		local v2733 = t171.get()
		local v2734 = v2732:Dropdown({
			Title = "Auto Load This Config When The Script Starts",
			Values = t171.list(),
			Value = v2733,
			Callback = function(p562)
				if type(p562) == "table" then
					p562 = p562[1]
				end

				t171.set(p562)

				if p562 and p562 ~= "None" then
					v44("Auto Load", "\"" .. tostring(p562) .. "\" will load every time the script starts.", "Success")
				end
			end
		})

		v2732:Button({
			Title = "Refresh Config List",
			Callback = function()
				pcall(function()
					v2734:Refresh(t171.list(), true)
				end)
			end
		})
		v2732:Section("Keybinds")

		local function v2735(p563, p564, p565)
			t173[p564] = {
				element = v2732:Keybind({
					Title = p563,
					Flag = p564,
					Callback = function()
					end
				}),
				run = function()
					if not t156[p565] then
						pcall(function()
							v2535:BuildAllTabs()
						end)
					end

					local v2736 = t156[p565]

					if v2736 then
						v2736:Set(not v2736.Value)
						v44("NEOX HUB", p563:gsub(" Key$", "") .. (v2736.Value and " on" or " off"), v2736.Value and "Success" or "Info")
					end
				end
			}
		end

		v2735("Full Auto Farm Key", "FullFarmKey", "fullFarm")
		v2735("Auto Chop Trees Key", "AutoChopKey", "autoChop")
		v2735("Auto Train Strength Key", "AutoTrainKey", "autoTrain")
		v2735("Auto Sell Pets Key", "AutoSellKey", "autoSell")
		t173.StopAllKey = {
			element = v2732:Keybind({
				Title = "Stop Everything Key",
				Flag = "StopAllKey",
				Callback = function()
				end
			}),
			run = function()
				t13.stopAll()
				v44("NEOX HUB", "Stopped every auto feature.", "Warning")
			end
		}
	end)

	local function v2737(p566)
		local element = p566 and p566.element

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
		local v2744 = ok and result or nil

		return v2744
	end

	pcall(function()
		v34(UserInputService.InputBegan, function(p567)
			if p567.UserInputType ~= Enum.UserInputType.Keyboard or UserInputService:GetFocusedTextBox() then
				return
			end

			local KeyCode = p567.KeyCode

			task.defer(function()
				local u2746 = false

				pcall(function()
					u2746 = v2535._consumedKey == KeyCode or v2535._consumedAt and os.clock() - v2535._consumedAt < 0.3
				end)

				if u2746 then
					return
				end

				for _, v in pairs(t173) do
					local element = v.element

					if (type(element) ~= "table" or not element.Listening) and v2737(v) == KeyCode then
						task.spawn(pcall, v.run)
					end
				end
			end)
		end)
	end)
	task.spawn(function()
		local now = os.clock()

		while t2.alive and os.clock() - now < 25 and (not t11.cfg() or not t11.treesMod() or not t15.plot()) do
			task.wait(0.5)
		end

		task.wait(0.5)

		local t174 = {}

		pcall(function()
			t174 = table.clone(v2535.Tabs or {})
		end)

		for _, v in ipairs(t174) do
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
			v2535:BuildAllTabs()
		end)
		pcall(function()
			if t156.zone then
				t156.zone:Refresh(t34.filterLabels(), true)
			end

			if t156.gotoZone then
				t156.gotoZone:Refresh(t34.labels(), true)
			end

			if t156.takeAt then
				t156.takeAt:Refresh(t12.labels(), true)
			end
		end)

		local v2754 = t171.get()

		if v2754 and t2.alive then
			local ok, result, result2 = pcall(function()
				return v2535:LoadConfig(v2754)
			end)

			if ok and result then
				v44("Auto Load", "Loaded config \"" .. v2754 .. "\".", "Success")
			else
				v44("Auto Load", "Could not load \"" .. v2754 .. "\": " .. tostring(result2 or result), "Warning")
			end
		end
	end)
end

do
	pcall(function()
		local TreeFell = t11.remote("TreeFell")

		if TreeFell then
			v34(TreeFell.OnClientEvent, t118.treeFell)
		end
	end)
end

pcall(function()
	local GroundFruits = t44.folder() or workspace:WaitForChild("GroundFruits", 10)

	if GroundFruits then
		v34(GroundFruits.ChildAdded, function(p568)
			pcall(function()
				if p568:IsA("Model") then
					t44.landing[p568] = p568:GetPivot().Position
				end
			end)
		end)
		v34(GroundFruits.ChildAdded, t118.fruitAdded)
	end
end)
pcall(function()
	t118.backpack(LocalPlayer:FindFirstChildOfClass("Backpack"))
	v34(LocalPlayer.ChildAdded, function(p569)
		if p569:IsA("Backpack") then
			t118.backpack(p569)
		end
	end)
	v34(LocalPlayer.CharacterAdded, function()
		t22.stop()
		t73.reset()

		if v31("hideOthers") then
			task.wait(1)
			t123.others()
		end
	end)
end)
pcall(function()
	v34(LocalPlayer:GetAttributeChangedSignal("CarriedFruit"), function()
		if t15.carrying() or t15.inBase() then
			return
		end

		local v2760 = v60()
		local v2761 = t44.folder()

		task.wait(0.4)

		local children = v2761 and v2760 and v2761:GetChildren() or {}

		for _, child in ipairs(children) do
			local ok, result = pcall(function()
				return child:GetPivot().Position
			end)

			if ok and (result - v2760.Position).Magnitude < 30 then
				t44.mine[child] = os.clock()
			end
		end
	end)
end)
pcall(function()
	v34(Players.PlayerAdded, function(p570)
		v34(p570.CharacterAdded, function()
			if v31("hideOthers") then
				task.wait(1)
				t123.others()
			end
		end)
	end)

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then
			v34(player.CharacterAdded, function()
				if v31("hideOthers") then
					task.wait(1)
					t123.others()
				end
			end)
		end
	end
end)

do
	pcall(function()
		v34(UserInputService.WindowFocusReleased, function()
			if t3.bgNoRender then
				t2.bgOff = true
				RunService:Set3dRenderingEnabled(false)
			end
		end)
		v34(UserInputService.WindowFocused, function()
			if t2.bgOff then
				t2.bgOff = false
				RunService:Set3dRenderingEnabled(true)
			end
		end)
	end)
end

do
	v34(LocalPlayer.Idled, function()
		if t3.antiAfk then
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end
	end)
end

pcall(function()
	v34(GuiService.ErrorMessageChanged, function()
		if v31("hookKick") and not v45("kickHook", 30) then
			local s14 = ""

			pcall(function()
				s14 = GuiService:GetErrorMessage()
			end)
			pcall(t14.send, "Disconnected", "**Message:** " .. (s14 ~= "" and s14 or "Unknown") .. "\n**Auto Reconnect:** " .. (t3.autoReconnect and "On" or "Off") .. "\n" .. t14.progressText(), 15680580, true)
		end

		if t3.autoReconnect then
			task.delay(4, rejoin)
		end
	end)
end)
t107.snapshot()
task.spawn(function()
	local now = os.clock()

	task.wait(3)

	while t2.alive and v47("InventoryReady") == false and os.clock() - now < 20 do
		task.wait(0.5)
	end

	task.wait(1)
	t54.prime()
end)
t2.bootClock = os.clock()
v34(UserInputService.InputBegan, function(p571, p572)
	if p572 or not v31("pauseOnMove") or not t13.active() then
		return
	end

	local KeyCode = p571.KeyCode

	if KeyCode == Enum.KeyCode.W or KeyCode == Enum.KeyCode.A or KeyCode == Enum.KeyCode.S or KeyCode == Enum.KeyCode.D or KeyCode == Enum.KeyCode.Up or KeyCode == Enum.KeyCode.Down or KeyCode == Enum.KeyCode.Left or KeyCode == Enum.KeyCode.Right or KeyCode == Enum.KeyCode.Space or KeyCode == Enum.KeyCode.Thumbstick1 then
		local v2772 = t13.pauseUntil and os.clock() < t13.pauseUntil

		t13.pauseUntil = os.clock() + 6

		if not v2772 then
			t22.stop()
		end
	end
end)
v37("Brain", 0.03, t13.step)
v37("Shops", 3, t79.step)
v37("Rewards", 5, t83.step)
v37("Watch", 1, t118.step)
v37("Staff", 1, t118.staff)
v37("EggMut", 2, t12.mutWatch)
v37("PetLock", 3, t54.autoLock)
v37("HatchAlert", 2, t54.hatchWatch)
v37("MutTrees", 2, t41.watchMut)
v37("TradeTimeout", 2, t66.timeoutStep)
v37("TradeSend", 1, t66.autoSendStep)
v37("Finder", 1, t126.step)
v37("EventWatch", 2, t94.step)
v37("Esp", 0.5, t120.step)
v37("Carriers", 0.5, t120.carriers)
v37("Overlay", 0.5, t121.step)
v37("AfkPulse", 50, ({
	afkPulse = function()
		if not v31("antiAfk") then
			if not v31("fullFarm") then
				return
			end
		end

		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end)

		if VirtualInputManager then
			pcall(function()
				local ViewportSize = workspace.CurrentCamera.ViewportSize

				VirtualInputManager:SendMouseMoveEvent(ViewportSize.X / 2 + math.random(-3, 3), ViewportSize.Y / 2 + math.random(-3, 3), game)
			end)
		end
	end
}).afkPulse)
v37("PingHop", 2, t153.step)
v37("Fov", 1, t123.fov)
v37("Marks", 0.5, t30.step)
v37("Bat", 0.15, t99.step)
v37("Combat", 0.2, t31.step)
v37("HpBar", 0.1, t115.step)
v37("Hide", 2, t124.step)
v37("HideTrees", 0.3, t124.treesStep)
v37("Ad", 3, t32.step)
v37("Pops", 2, t97.hook)
task.spawn(function()
	while t2.alive do
		task.wait(5)
		pcall(function()
			for k, v in pairs(t6) do
				if t5[k] and k ~= "Brain" then
					local v2776 = os.clock() - v.beat

					if math.max(150, v.delay * 30) < v2776 then
						t5[k] = nil
						t2.loopRestarts = (t2.loopRestarts or 0) + 1
						t2.lastRestart = k
						v37(k, v.delay, v.fn)
					end
				end
			end

			if t13.active() and t13.beat and os.clock() - t13.beat > 150 then
				t118.brain()
			end
		end)
	end
end)
v37("ChopAura", 0.37, t100.step)
v37("Body", 0.25, t101.step)
task.spawn(function()
	task.wait(2)
	pcall(t97.hook)
	pcall(t98.hook)
	pcall(t101.hook)
end)