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
local PathfindingService = game:GetService("PathfindingService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local CollectionService = game:GetService("CollectionService")
local LocalPlayer = Players.LocalPlayer

local function v16()
	local ok, result = pcall(function()
		return getgenv()
	end)
	local _G_ = ok and type(result) == "table" and result or _G

	return _G_
end

local v20 = v16()

if type(v20.NEOX_TFF_Unload) == "function" then
	pcall(v20.NEOX_TFF_Unload)
end

local v21

do
	local function v22()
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

	v21 = v22()
end

if not v21 then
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
	fxHidden = {},
	tried = {},
	blocked = {},
	startClock = os.clock(),
	start = {},
	phase = "throw",
	phaseSince = os.clock(),
	cycleThrows = 0,
	holding = false,
	recent = {},
	stats = {
		throws = 0,
		caught = 0,
		sold = 0,
		placed = 0,
		upgrades = 0,
		foods = 0,
		claims = 0,
		taps = 0,
		hatched = 0,
		supers = 0,
		advent = 0,
		pass = 0,
		fused = 0,
		revealed = 0,
		presents = 0
	}
}
local t3 = {
	autoThrow = false,
	instantThrow = false,
	goalCatches = 0,
	goalMoney = 0,
	goalLevel = 0,
	autoFavorite = false,
	favRarities = {},
	favMutated = false,
	hookGoal = false,
	aimArea = false,
	areaPick = nil,
	autoSuper = false,
	autoTrain = false,
	autoTap = false,
	cycleThrows = 10,
	cycleTrain = 60,
	trainToArea = false,
	autoPlace = false,
	autoHatch = false,
	autoSell = false,
	sellAt = 5,
	sellMutated = false,
	sellEvent = false,
	autoSellRarity = false,
	sellRarities = {},
	invPick = {},
	gardenPick = {},
	foodPick = nil,
	autoFood = false,
	autoStand = false,
	autoFence = false,
	autoOffline = false,
	autoIndex = false,
	autoFree = false,
	keepMoney = 0,
	rareAlerts = false,
	alertRarity = nil,
	autoAdvent = false,
	autoPassPlaytime = false,
	autoPassTasks = false,
	autoPresents = false,
	presentsWithFlakes = false,
	keepSnowflakes = 0,
	autoPassShop = false,
	passShopPicks = {},
	autoGlobe = false,
	globeOvercharged = false,
	globeFavorites = false,
	fullBright = false,
	overlay = false,
	fovOn = false,
	fov = 90,
	noParticles = false,
	lowGraphics = false,
	bgNoRender = false,
	webhook = "",
	hookCatch = false,
	hookCatchMin = nil,
	hookMutated = false,
	hookGlobe = false,
	hookReport = false,
	hookEvery = 30,
	pingHop = false,
	hopPing = 400,
	antiAfk = false,
	autoReconnect = false,
	fpsCapOn = false,
	fps = 240
}

local function v32(p1)
	return t3[p1] == true
end

local t4 = {}
local t5 = {}

local function v35(p2, p3)
	local connection = p2:Connect(function(...)
		pcall(p3, ...)
	end)

	table.insert(t4, connection)

	return connection
end
local function v37(p4, p5, p6)
	if t5[p4] then
		return
	end

	local t6 = {}

	t5[p4] = t6
	task.spawn(function()
		while t2.alive and t5[p4] == t6 do
			pcall(p6)

			if t5[p4] ~= t6 then
				break
			end

			task.wait(p5 and p5 > 0 and p5 or nil)
		end
	end)
end
local function v39(p7)
	t5[p7] = nil
end
local function v40(p8, p9, p10)
	pcall(function()
		v21:Notify(p8, p9, p10 or "Info", 4)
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
local function v43(p13)
	return LocalPlayer:GetAttribute(p13)
end
local function v44(p14, p15)
	return tonumber(p14) or p15 or 0
end
local function v45(p16)
	local v46 = math.max(math.floor(p16), 0)
	local v47 = v46 // 3600
	local v48 = v46 % 3600 // 60
	local v49 = v46 % 60

	if v47 > 0 then
		return string.format("%dh %02dm", v47, v48)
	end

	return string.format("%dm %02ds", v48, v49)
end
local function v50()
	local Character = LocalPlayer.Character

	return Character and Character:FindFirstChild("HumanoidRootPart")
end

local v52, VirtualInputManager, t7, v55, v56, v57, t8

do
	local function v59(p17)
		local v60 = tonumber(p17) or 0

		if v60 ~= v60 or v60 == math.huge then
			return "0"
		end

		local t9 = {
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

		while math.abs(v60) >= 1000 and n1 < #t9 do
			v60 /= 1000
			n1 += 1
		end

		if math.abs(v60) >= 1000 then
			return string.format("%.2e", v60)
		end

		if n1 == 1 then
			return tostring(math.floor(v60 + 0.5))
		end

		return string.format("%.2f", v60):gsub("%.?0+$", "") .. t9[n1]
	end
	local function v63()
		return LocalPlayer.Character
	end

	v52 = function()
		local v64 = v63()

		return v64 and v64:FindFirstChildOfClass("Humanoid")
	end

	local function v65(p18)
		return Vector3.new(p18.X, 0, p18.Z)
	end

	VirtualInputManager = nil
	pcall(function()
		VirtualInputManager = game:GetService("VirtualInputManager")
	end)
	t7 = {
		manualUntil = 0,
		stop = function()
			local v66 = v52()
			local v67 = v50()

			if v66 and v67 then
				v66:MoveTo(v67.Position)
			end
		end
	}
	t7.paused = function()
		return os.clock() < t7.manualUntil
	end
	t7.moveOnce = function(p19, p20, p21, p22)
		local now = os.clock()
		local Position
		local now2 = os.clock()
		local n2 = 0

		while t2.alive and p22() and os.clock() - now < p21 do
			local v72 = v50()
			local v73 = v52()

			if not v73 or not v72 or v73.Health <= 0 then
				return "dead"
			end

			if t7.paused() then
				task.wait(0.2)
				now = os.clock()
				now2 = os.clock()

				continue
			end

			if v65(p19 - v72.Position).Magnitude <= p20 then
				return "ok"
			end

			if v73.Sit then
				v73.Sit = false
				v73.Jump = true
			end

			v73:MoveTo(p19)

			if Position and v65(v72.Position - Position).Magnitude > 0.35 then
				now2 = os.clock()
			end

			Position = v72.Position

			local v74 = os.clock() - now2

			if v74 > 0.6 and os.clock() - n2 > 0.8 then
				v73.Jump = true
				n2 = os.clock()
			end

			if v74 > 1.6 then
				return "stuck"
			end

			task.wait(0.05)
		end

		return p22() and "timeout" or "stopped"
	end
	t7.path = function(p23, p24)
		local waypoints

		pcall(function()
			local v76 = PathfindingService:CreatePath({
				AgentRadius = 1.25,
				AgentHeight = 5,
				AgentCanJump = true,
				WaypointSpacing = 3
			})

			v76:ComputeAsync(p23, p24)

			if v76.Status == Enum.PathStatus.Success then
				waypoints = v76:GetWaypoints()
			end
		end)

		return waypoints
	end
	t7.to = function(p25, p26, p27, p28)
		local v77 = p28 or function()
			return true
		end
		local now = os.clock()
		local n3 = 0
		local exitTo

		while true do
			if not t2.alive then
				exitTo = 1

				break
			end

			if not v77() or not (os.clock() - now < p27) or not (n3 < 5) then
				exitTo = 1

				break
			end

			local v81 = v50()

			if not v81 then
				exitTo = 2

				break
			end

			if not (v65(p25 - v81.Position).Magnitude <= p26) then
				n3 += 1

				local v82 = t7.moveOnce(p25, p26, math.min(p27, 8), v77)

				if v82 == "ok" then
					exitTo = 3

					break
				end

				if v82 == "dead" or v82 == "stopped" then
					exitTo = 4

					break
				end

				local v83 = v50()
				local v84 = v83 and t7.path(v83.Position, p25)

				if not v84 or not (#v84 > 1) then
					continue
				end

				local exitTo2

				for i = 2, #v84 do
					if not v77() or p27 < os.clock() - now then
						exitTo2 = 1

						break
					end

					local v87 = v84[i]

					if v87.Action == Enum.PathWaypointAction.Jump then
						local v88 = v52()

						if v88 then
							v88.Jump = true
						end
					end

					if t7.moveOnce(v87.Position, i == #v84 and p26 or 2, 4, v77) ~= "ok" then
						break
					end
				end

				if exitTo2 == 1 then
					exitTo = 5

					break
				end

				continue
			end

			break
		end

		if exitTo == 1 then
			local v89 = v50()
			local v90 = v89 ~= nil and v65(p25 - v89.Position).Magnitude <= p26

			if v90 then
				t7.stop()
			end

			return v90
		end

		if exitTo == 2 then
			return false
		end

		if exitTo == 3 then
			t7.stop()

			return true
		end

		if exitTo == 4 then
			return false
		end

		if exitTo == 5 then
			return false
		end

		t7.stop()

		return true
	end
	v55 = nil
	v56 = function(p29, ...)
		local ok, result, result2, result3 = pcall(p29, ...)

		if ok then
			return result, result2, result3
		end

		return nil
	end
	v57 = function(p30)
		local v95 = t2.blocked[p30]

		return v95 ~= nil and os.clock() < v95
	end

	local t10 = {
		cache = {}
	}

	t10.req = function(p31)
		if not p31 then
			return nil
		end

		local v97 = t10.cache[p31]

		if v97 ~= nil then
			return v97 or nil
		end

		local v98 = false
		local result

		if p31:IsA("ModuleScript") then
			v98, result = pcall(require, p31)
		end

		if v98 and type(result) == "table" then
			t10.cache[p31] = result

			return result
		end

		t10.cache[p31] = false

		return nil
	end
	t8 = {
		shared = function(p32)
			local Shared = ReplicatedStorage:FindFirstChild("Shared")

			return t10.req(Shared and Shared:FindFirstChild(p32))
		end,
		config = function(p33)
			local Config = ReplicatedStorage:FindFirstChild("Config")

			return t10.req(Config and Config:FindFirstChild(p33))
		end,
		controller = function(p34)
			local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
			local Client = PlayerScripts and PlayerScripts:FindFirstChild("Client")
			local Controllers = Client and Client:FindFirstChild("Controllers")

			return t10.req(Controllers and Controllers:FindFirstChild(p34))
		end,
		remote = function(p35)
			local Remotes = ReplicatedStorage:FindFirstChild("Remotes")

			return Remotes and Remotes:FindFirstChild(p35)
		end,
		invoke = function(p36, ...)
			local v106 = t8.remote(p36)

			if not v106 or not v106:IsA("RemoteFunction") then
				return {
					Ok = false,
					Reason = "Missing"
				}
			end

			local ok, result = pcall(v106.InvokeServer, v106, ...)

			if ok and type(result) == "table" then
				return result
			end

			return {
				Ok = false,
				Reason = ok and "Refused" or "Connection"
			}
		end,
		invokeWait = function(p37, p38, p39, ...)
			local v109 = table.pack(...)
			local u110

			task.spawn(function()
				u110 = t8.invoke(p37, table.unpack(v109, 1, v109.n))
			end)

			local now = os.clock()

			while u110 == nil and os.clock() - now < p38 do
				if p39 and os.clock() - now > 1 then
					pcall(p39, os.clock() - now)
				end

				task.wait(0.1)
			end

			local v112 = u110 or {
				Ok = false,
				Reason = "Timeout"
			}

			return v112
		end
	}

	local function fire(p40, ...)
		local v114 = t8.remote(p40)

		if v114 then
			if v114:IsA("RemoteEvent") then
				pcall(v114.FireServer, v114, ...)

				return true
			end
		end

		return false
	end

	t8.fire = fire

	local function short(p41)
		local v116 = tonumber(p41) or 0
		local NumberFormat = t8.shared("NumberFormat")
		local Abbreviate = NumberFormat and NumberFormat.Abbreviate and v56(NumberFormat.Abbreviate, v116)

		if type(Abbreviate) == "string" then
			return Abbreviate
		end

		return v59(v116)
	end

	t8.short = short
end

t8.reason = function(p42)
	local t11 = {
		TooFar = "You are too far away.",
		Money = "Not enough money.",
		NotEnough = "Not enough money.",
		Closed = "That is closed right now.",
		Full = "Your garden is full.",
		Nothing = "Nothing to do.",
		Busy = "You are busy right now.",
		Cooldown = "Wait a moment.",
		TooFast = "Wait a moment.",
		Training = "You are training.",
		Missing = "The game feature was not found.",
		Connection = "Connection problem.",
		Owned = "You already own it.",
		Locked = "That is locked.",
		Max = "Already maxed.",
		Favorited = "That animal is a favorite.",
		Claimed = "Already claimed.",
		NotDone = "Not done yet.",
		Incomplete = "Fill all three posters first.",
		NothingToPlace = "No animals match the posters yet.",
		NotReady = "Not ready yet."
	}
	local Reason = type(p42) == "table" and p42.Reason or nil

	return t11[tostring(Reason)] or Reason and tostring(Reason) or "The game refused it."
end

local t12 = {
	ctl = function()
		return t8.controller("DataController")
	end
}

t12.get = function(p43)
	local v122 = t12.ctl()

	if v122 then
		if type(v122.Get) == "function" then
			return v56(v122.Get, v122, p43)
		end
	end

	return nil
end
t12.path = function(p44)
	local v123 = t12.ctl()

	if v123 and type(v123.GetPath) == "function" then
		return v56(v123.GetPath, v123, p44)
	end

	return nil
end

do
	t12.player = function()
		local v124 = t12.ctl()

		if v124 then
			if type(v124.GetPlayerData) == "function" then
				return v56(v124.GetPlayerData, v124)
			end
		end

		return nil
	end
end

do
	t12.table = function(p45)
		local v125 = t12.get(p45)

		return type(v125) == "table" and v125 or {}
	end
end

t12.ready = function()
	return t12.get("Money") ~= nil
end

do
	t12.num = function(p46)
		return tonumber(t12.get(p46)) or 0
	end
end

do
	t12.attr = function(p47)
		return tonumber(LocalPlayer:GetAttribute(p47)) or 0
	end
end

t12.money = function()
	return t12.num("Money")
end
t12.canSpend = function(p48)
	local huge = tonumber(p48) or math.huge

	return t12.money() - huge >= v44(t3.keepMoney, 0)
end
t12.level = function()
	return math.max(1, t12.num("Level"))
end

do
	t12.plot = function()
		local attribute = LocalPlayer:GetAttribute("PlotIndex")
		local Plots = workspace:FindFirstChild("Plots")

		return attribute and Plots and Plots:FindFirstChild(tostring(attribute))
	end
end

do
	t12.animals = function()
		local t13 = {}
		local Animals = t12.get("Animals")

		if type(Animals) ~= "table" then
			return t13
		end

		for k, Animal in pairs(Animals) do
			if type(Animal) == "table" and type(Animal.ModelName) == "string" then
				Animal.Id = k
				table.insert(t13, Animal)
			end
		end

		return t13
	end
end

do
	local function split()
		local t14 = {}
		local t15 = {}

		for _, v in ipairs(t12.animals()) do
			if v.Placed then
				table.insert(t14, v)
			else
				table.insert(t15, v)
			end
		end

		return t14, t15
	end

	t12.split = split
end

t12.info = function(p49)
	local AnimalEconomy = t8.config("AnimalEconomy")

	return AnimalEconomy and AnimalEconomy.Get and v56(AnimalEconomy.Get, p49.ModelName) or nil
end
t12.income = function(p50)
	local Mutations = t8.shared("Mutations")

	if Mutations and Mutations.IncomeOf then
		local v140 = tonumber(v56(Mutations.IncomeOf, p50, t12.attr("BestIncome")))

		if v140 then
			return v140
		end
	end

	local v141 = t12.info(p50)

	return v141 and tonumber(v141.Income) or 0
end
t12.sellPrice = function(p51)
	local GameConfig = t8.config("GameConfig")
	local v143 = GameConfig

	v143 = v143 and GameConfig.Economy and tonumber(GameConfig.Economy.SellMultiplier) or 20

	return t12.income(p51) * v143
end

do
	t12.rarity = function(p52)
		local v144 = t12.info(p52)
		local v145 = v144

		if v145 then
			v145 = tostring(v144.Rarity or "?")
		end

		return v145 or "?"
	end
end

t12.rarityList = function()
	local RarityConfig = t8.config("RarityConfig")
	local t16 = {}
	local List = RarityConfig and RarityConfig.List or {}

	for _, v in ipairs(List) do
		if type(v) == "table" and v.Name then
			table.insert(t16, v.Name)
		end
	end

	if #t16 == 0 then
		t16 = {
			"Common",
			"Uncommon",
			"Rare",
			"Epic",
			"Legendary",
			"Mythical",
			"Secret"
		}
	end

	return t16
end
t12.rarityRank = function(p53)
	for i, v in ipairs(t12.rarityList()) do
		if v == p53 then
			return i
		end
	end

	return 0
end
t12.mutated = function(p54)
	local Mutation = p54.Mutation

	return type(Mutation) == "string" and Mutation ~= "" and Mutation ~= "None" and Mutation ~= "Normal"
end
t12.event = function(p55)
	local Mutations = t8.shared("Mutations")
	local EventOnlyNames = Mutations and Mutations.EventOnlyNames and v56(Mutations.EventOnlyNames, p55)

	return type(EventOnlyNames) == "table" and #EventOnlyNames > 0
end
t12.name = function(p56)
	local ModelName = p56.ModelName

	return (tostring(ModelName or "?"):gsub("(%l)(%u)", "%1 %2"))
end
t12.slots = function()
	local FenceConfig = t8.config("FenceConfig")
	local Upgrades = FenceConfig and FenceConfig.Upgrades

	Upgrades = Upgrades and FenceConfig.Upgrades[t12.num("FenceLevel")]

	if type(Upgrades) == "table" and tonumber(Upgrades.Slots) then
		return tonumber(Upgrades.Slots)
	end

	return FenceConfig and tonumber(FenceConfig.BaseSlots) or 10
end
t12.worstPlaced = function(p57)
	local v159

	for _, v in ipairs(p57) do
		local v162 = t12.income(v)

		if not v159 or v162 < v159 then
			v159 = v162
		end
	end

	return v159
end
t12.power = function()
	local LevelConfig = t8.config("LevelConfig")

	return LevelConfig and LevelConfig.ThrowPowerForLevel and tonumber(v56(LevelConfig.ThrowPowerForLevel, t12.level())) or 0
end

do
	t12.effectivePower = function()
		local LevelConfig = t8.config("LevelConfig")

		return LevelConfig and LevelConfig.EffectiveThrowPower and tonumber(v56(LevelConfig.EffectiveThrowPower, t12.level(), t12.get("ThrowPower"))) or t12.power()
	end
end

t12.reach = function(p58)
	local AreaUtil = t8.shared("AreaUtil")
	local MaxReachableArea = AreaUtil and AreaUtil.MaxReachableArea

	if MaxReachableArea then
		MaxReachableArea = tonumber(v56(AreaUtil.MaxReachableArea, p58 or t12.power()))
	end

	return MaxReachableArea or 1
end
t12.areaName = function(p59)
	local AreaUtil = t8.shared("AreaUtil")
	local Get = AreaUtil and AreaUtil.Get and v56(AreaUtil.Get, p59)
	local v169 = type(Get) == "table"

	if v169 then
		v169 = tostring(Get.Name or Get.Key or p59)
	end

	if not v169 then
		v169 = tostring(p59 or "?")
	end

	return v169
end

do
	t12.areaNames = function()
		local AreaUtil = t8.shared("AreaUtil")
		local t17, n4, v173, v174

		if AreaUtil and AreaUtil.Count then
			local v175 = tonumber(v56(AreaUtil.Count)) or 0

			t17 = {}
			n4 = 1
			v173 = v175 + 0
			v174 = 1 - n4
		else
			t17 = {}
			n4 = 1
			v173 = 0
			v174 = 1 - n4
		end

		local v176 = v174 + n4
		local v177

		if n4 <= 0 then
			if v176 >= v173 then
				v177 = v176

				while true do
					table.insert(t17, t12.areaName(v177))
					v176 += n4

					if n4 <= 0 then
						if v176 >= v173 then
							v177 = v176

							continue
						end

						break
					end

					if v176 <= v173 then
						v177 = v176

						continue
					end

					break
				end
			end
		elseif v176 <= v173 then
			v177 = v176

			while true do
				table.insert(t17, t12.areaName(v177))
				v176 += n4

				if n4 <= 0 then
					if v176 >= v173 then
						v177 = v176

						continue
					end

					break
				end

				if v176 <= v173 then
					v177 = v176

					continue
				end

				break
			end
		end

		return t17
	end
end

t12.xpNeed = function()
	local BalanceCurve = t8.shared("BalanceCurve")

	return BalanceCurve and BalanceCurve.GetXpForLevel and tonumber(v56(BalanceCurve.GetXpForLevel, LocalPlayer, t12.level())) or 0
end
t12.price = function(p60)
	local BalanceCurve = t8.shared("BalanceCurve")
	local v180 = BalanceCurve and BalanceCurve.GetItemPrice and tonumber(v56(BalanceCurve.GetItemPrice, LocalPlayer, p60))

	if not v180 then
		v180 = tonumber(p60 and p60.Price)
	end

	return v180 or math.huge
end

local t18

t18 = {
	props = function(p61, p62)
		local LocalPlotProps = workspace:FindFirstChild("LocalPlotProps")
		local v183 = LocalPlotProps

		v183 = v183 and LocalPlotProps:FindFirstChild(p61)

		local PrimaryPart = v183 and (v183:FindFirstChild(p62, true) or v183.PrimaryPart)

		if PrimaryPart and PrimaryPart:IsA("BasePart") then
			return PrimaryPart.Position
		end

		return nil
	end,
	offset = function(p63)
		local v185 = t12.plot()
		local GameConfig = t8.config("GameConfig")
		local Plot = GameConfig and GameConfig.Plot and GameConfig.Plot[p63]

		if v185 and typeof(Plot) == "Vector3" then
			return v185.Position + Plot
		end

		return nil
	end,
	training = function()
		return t18.props("TrainingArea", "TrainingSpot") or t18.offset("TrainingSpotOffset")
	end
}
t18.foodShop = function()
	return t18.props("FoodShop", "ActivationCircle") or t18.offset("ShopCircleOffset")
end
t18.fenceSign = function()
	local PlotUpgradeSign = t18.props("PlotUpgradeSign", "Face")

	if PlotUpgradeSign then
		return PlotUpgradeSign
	end

	local v189 = t12.plot()
	local FenceConfig = t8.config("FenceConfig")

	if v189 and FenceConfig and typeof(FenceConfig.SignOffset) == "Vector3" then
		return v189.Position + FenceConfig.SignOffset
	end

	return nil
end

do
	t18.barButton = function()
		return t18.offset("UpgradeButtonOffset")
	end
end

do
	t18.plot = function()
		local v191 = t12.plot()

		if v191 then
			return v191.Position + Vector3.new(0, v191.Size.Y / 2, 0)
		end

		return nil
	end
end

t18.sell = function()
	local SellPlace = workspace:FindFirstChild("SellPlace")

	return SellPlace and SellPlace:GetPivot().Position or nil
end
t18.line = function()
	local StarterArea = workspace:FindFirstChild("StarterArea")
	local CrossLine = StarterArea and StarterArea:FindFirstChild("CrossLine")

	if StarterArea and CrossLine then
		return Vector3.new(StarterArea.Position.X, StarterArea.Position.Y + StarterArea.Size.Y / 2, CrossLine.Position.Z + 3)
	end

	return nil
end

do
	t18.globe = function()
		local SnowGlobeStand = workspace:FindFirstChild("SnowGlobeStand")

		if not SnowGlobeStand then
			return nil
		end

		local ok, result = pcall(SnowGlobeStand.GetPivot, SnowGlobeStand)

		return ok and result.Position or nil
	end
end

local t19
local t20 = {
	go = function(p64, p65)
		if not p64 then
			return false
		end

		if t2.holding and t19 then
			t19.release()
			task.wait()
		end

		local v200 = v50()

		if not v200 then
			return false
		end

		v200.Anchored = false
		t2.holding = false

		local vector3 = p65 or Vector3.new(0, 3.5, 4)

		v200.AssemblyLinearVelocity = Vector3.zero
		v200.CFrame = CFrame.new(p64 + vector3) * (v200.CFrame - v200.CFrame.Position)
		task.wait(0.2)

		return true
	end
}
local t21

t21 = {
	active = function()
		local attribute = LocalPlayer:GetAttribute("Training")

		return attribute ~= nil and attribute ~= false
	end,
	stop = function()
		if not t21.active() then
			return
		end

		t8.invoke("Training_Stop")

		local now = os.clock()

		while t21.active() and os.clock() - now < 3 do
			task.wait(0.1)
		end

		task.wait(0.3)
	end,
	start = function()
		if t21.active() then
			return true
		end

		local v205 = t18.training()

		if not v205 or not v50() then
			t21.note = "Pull-up bar not found"
			task.wait(1)

			return false
		end

		t21.note = "Going to the pull-up bar"
		t20.go(v205, Vector3.new(0, 3.5, 12))
		task.wait(0.25)
		t20.go(v205, Vector3.new(0, 3.5, 0))

		local now = os.clock()

		while not t21.active() and os.clock() - now < 3 do
			task.wait(0.1)
		end

		if not t21.active() then
			local TrainingController = t8.controller("TrainingController")

			if TrainingController and type(TrainingController.Start) == "function" then
				task.spawn(pcall, TrainingController.Start)

				local now2 = os.clock()

				while not t21.active() and os.clock() - now2 < 3 do
					task.wait(0.1)
				end
			end
		end

		return t21.active()
	end
}

do
	t21.onBonus = function(p66, p67)
		if not v32("autoTap") or p66 == nil then
			return
		end

		local v209 = (tonumber(p67) or 0) - workspace:GetServerTimeNow()

		if v209 < 0.4 then
			return
		end

		task.delay(math.min(0.25 + math.random() * 0.35, v209 - 0.2), function()
			if t8.invoke("Training_TapBonus", p66).Ok then
				local stats = t2.stats

				stats.taps += 1
			end
		end)
	end
end

local function v211(p68, p69)
	local v212 = p69()

	if not v212.Ok and v212.Reason == "TooFar" then
		if p68 then
			if t21.active() then
				t21.stop()
			end

			if not t20.go(p68) then
				return v212
			end

			task.wait(0.2)

			return p69()
		end
	end

	return v212
end

local t22 = {
	gui = nil,
	label = nil,
	model = nil,
	spin = 0,
	parent = function()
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
}

t22.say = function(p70)
	pcall(t22.sayRaw, p70)
end
t22.sayRaw = function(p71)
	local Character = LocalPlayer.Character
	local Head = Character and Character:FindFirstChild("Head")

	if not Head then
		return
	end

	if not t22.gui or not t22.gui.Parent or t22.gui.Adornee ~= Head then
		if t22.gui then
			pcall(function()
				t22.gui:Destroy()
			end)
		end

		local BillboardGui = Instance.new("BillboardGui")

		BillboardGui.Name = "NeoxThrowInfo"
		BillboardGui.Size = UDim2.fromOffset(320, 84)
		BillboardGui.StudsOffset = Vector3.new(0, 4, 0)
		BillboardGui.AlwaysOnTop = true
		BillboardGui.LightInfluence = 0
		BillboardGui.MaxDistance = 300
		BillboardGui.Adornee = Head

		local TextLabel = Instance.new("TextLabel")

		TextLabel.Size = UDim2.new(1, 0, 0, 18)
		TextLabel.BackgroundTransparency = 1
		TextLabel.Font = Enum.Font.GothamBold
		TextLabel.TextSize = 13
		TextLabel.RichText = true
		TextLabel.TextColor3 = Color3.fromRGB(170, 160, 200)
		TextLabel.TextStrokeTransparency = 0.4
		TextLabel.Parent = BillboardGui

		local Frame = Instance.new("Frame")

		Frame.Position = UDim2.new(0.1, 0, 0, 22)
		Frame.Size = UDim2.new(0.8, 0, 0, 8)
		Frame.BackgroundColor3 = Color3.fromRGB(30, 24, 50)
		Frame.BorderSizePixel = 0
		Frame.Parent = BillboardGui
		Instance.new("UICorner", Frame).CornerRadius = UDim.new(1, 0)

		local Frame2 = Instance.new("Frame")

		Frame2.Size = UDim2.fromScale(0, 1)
		Frame2.BackgroundColor3 = Color3.fromRGB(139, 92, 246)
		Frame2.BorderSizePixel = 0
		Frame2.Parent = Frame
		Instance.new("UICorner", Frame2).CornerRadius = UDim.new(1, 0)

		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.Position = UDim2.new(0, 0, 0, 32)
		TextLabel2.Size = UDim2.new(1, 0, 1, -32)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Font = Enum.Font.GothamBold
		TextLabel2.TextSize = 16
		TextLabel2.TextWrapped = true
		TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel2.TextStrokeColor3 = Color3.fromRGB(40, 20, 70)
		TextLabel2.TextStrokeTransparency = 0.2
		TextLabel2.Parent = BillboardGui

		if not pcall(function()
			BillboardGui.Parent = t22.parent()
		end) or not BillboardGui.Parent then
			BillboardGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
		end

		t22.gui = BillboardGui
		t22.label = TextLabel2
		t22.steps = TextLabel
		t22.fill = Frame2
	end

	t22.label.Text = p71
end

do
	t22.stage = function(p72, p73)
		pcall(function()
			if not t22.steps then
				return
			end

			local t23 = {}

			for i, v in ipairs({
				"CHARGING",
				"FLYING",
				"CAUGHT"
			}) do
				if i == p72 then
					table.insert(t23, "<font color=\"#FFFFFF\">" .. v .. "</font>")
				else
					table.insert(t23, v)
				end
			end

			t22.steps.Text = table.concat(t23, "  >  ")
			t22.fill.Size = UDim2.fromScale(math.clamp(p73 or 0, 0, 1), 1)
			t22.fill.BackgroundColor3 = p72 == 3 and Color3.fromRGB(80, 220, 120) or p72 == 2 and Color3.fromRGB(96, 165, 250) or Color3.fromRGB(139, 92, 246)
		end)
	end
end

t22.food = function(p74, p75)
	task.spawn(pcall, function()
		local v225 = v50()

		if not v225 then
			return
		end

		local v226 = v225.Position + Vector3.new(0, 2.5, 0)
		local LandingPosition = typeof(p74.LandingPosition) == "Vector3" and p74.LandingPosition

		if not LandingPosition then
			LandingPosition = v226 + Vector3.new(0, 0, -math.max(tonumber(p74.Distance) or 60, 20))
		end

		local Part = Instance.new("Part")

		Part.Name = "NeoxFood"
		Part.Shape = Enum.PartType.Ball
		Part.Size = Vector3.new(1.4, 1.4, 1.4)
		Part.Material = Enum.Material.Neon
		Part.Color = Color3.fromRGB(255, 196, 80)
		Part.Anchored = true
		Part.CanCollide = false
		Part.CanQuery = false
		Part.CanTouch = false

		local Attachment = Instance.new("Attachment", Part)

		Attachment.Position = Vector3.new(0, 0.4, 0)

		local Attachment2 = Instance.new("Attachment", Part)

		Attachment2.Position = Vector3.new(0, -0.4, 0)

		local Trail = Instance.new("Trail")

		Trail.Attachment0 = Attachment
		Trail.Attachment1 = Attachment2
		Trail.Lifetime = 0.5
		Trail.Color = ColorSequence.new(Color3.fromRGB(255, 220, 120), Color3.fromRGB(255, 120, 60))
		Trail.Transparency = NumberSequence.new(0.2, 1)
		Trail.Parent = Part
		Part.CFrame = CFrame.new(v226)
		Part.Parent = workspace

		local v232 = math.clamp((LandingPosition - v226).Magnitude * 0.35, 12, 120)
		local now = os.clock()

		p75 = math.max(p75 or 1, 0.3)

		while t2.alive and Part.Parent do
			local v234 = math.clamp((os.clock() - now) / p75, 0, 1)

			Part.CFrame = CFrame.new(v226:Lerp(LandingPosition, v234) + Vector3.new(0, math.sin(v234 * math.pi) * v232, 0))

			if v234 >= 1 then
				break
			else
				RunService.Heartbeat:Wait()
			end
		end

		task.wait(0.2)
		Part:Destroy()
	end)
end
t22.dropAnimal = function()
	if t22.model and not t22.model.Parent then
		t22.model = nil
	end

	if t22.model then
		pcall(function()
			t22.model:Destroy()
		end)
		t22.model = nil
	end

	if t22.conn then
		t22.conn:Disconnect()
		t22.conn = nil
	end
end
t22.reset = function()
	t22.token = (t22.token or 0) + 1
	t22.dropAnimal()
end
t22.clear = function()
	t22.reset()

	if t22.gui then
		pcall(function()
			t22.gui:Destroy()
		end)
		t22.gui = nil
		t22.label = nil
	end
end
t22.animal = function(p76, p77)
	t22.token = (t22.token or 0) + 1

	local token = t22.token

	task.spawn(function()
		pcall(t22.animalRaw, p76, p77, token)
	end)
end
t22.animalRaw = function(p78, p79, p80)
	t22.dropAnimal()

	local v236 = v50()

	if not v236 or not p78 then
		return
	end

	local clone
	local AnimalUtil = t8.shared("AnimalUtil")

	if AnimalUtil and AnimalUtil.Create then
		clone = v56(AnimalUtil.Create, p78)
	end

	if not clone then
		local Animals = ReplicatedStorage:FindFirstChild("Animals")
		local v240 = Animals and Animals:FindFirstChild(p78)

		clone = v240 and v240:Clone()
	end

	if not clone or not clone:IsA("Model") then
		return
	end

	pcall(function()
		CollectionService:RemoveTag(clone, "Animal")
	end)

	for _, descendant in ipairs(clone:GetDescendants()) do
		if descendant:IsA("BasePart") then
			descendant.Anchored = true
			descendant.CanCollide = false
			descendant.CanQuery = false
			descendant.CanTouch = false
		end
	end

	if not clone.PrimaryPart then
		clone.PrimaryPart = clone:FindFirstChildWhichIsA("BasePart", true)
	end

	local v243 = false

	if AnimalUtil and AnimalUtil.ScaleToLongest then
		v243 = pcall(AnimalUtil.ScaleToLongest, clone, 4)
	end

	pcall(function()
		local extentsSize = clone:GetExtentsSize()
		local v245 = math.max(extentsSize.X, extentsSize.Y, extentsSize.Z)

		if v245 > 4.5 or not v243 then
			clone:ScaleTo(clone:GetScale() * (4 / math.max(v245, 0.1)))
		end
	end)

	if type(p79) == "string" and p79 ~= "" then
		local Mutations = t8.shared("Mutations")

		if Mutations and Mutations.Apply then
			pcall(Mutations.Apply, clone, p79)
		end
	end

	if not (p80 == t22.token and t2.alive) then
		pcall(function()
			clone:Destroy()
		end)

		return
	end

	t22.dropAnimal()

	local v247 = v236.CFrame * CFrame.new(6.5, 1, -2)

	clone:PivotTo(v247)
	clone.Name = "NeoxCatchPreview"
	clone.Parent = workspace
	t22.model = clone
	t22.spin = 0
	t22.conn = RunService.Heartbeat:Connect(function(dt)
		if t22.model then
			if t22.model.Parent then
				t22.spin += dt * 1.6
				pcall(function()
					t22.model:PivotTo(v247 * CFrame.new(0, math.sin(t22.spin * 2) * 0.35, 0) * CFrame.Angles(0, t22.spin, 0))
				end)

				return
			end
		end
	end)
	table.insert(t4, t22.conn)
end
t22.catchText = function(p81, p82)
	if not p81 then
		return "an animal"
	end

	local t24 = {
		ModelName = p81,
		Mutation = p82
	}

	return (type(p82) == "string" and p82 ~= "" and p82 .. " " or "") .. t12.name(t24) .. " [" .. t12.rarity(t24) .. "]"
end
t19 = {
	launchCF = function()
		local AreaUtil = t8.shared("AreaUtil")
		local GetLaunchPosition = AreaUtil and AreaUtil.GetLaunchPosition

		GetLaunchPosition = GetLaunchPosition and v56(AreaUtil.GetLaunchPosition)

		local StarterArea = workspace:FindFirstChild("StarterArea")

		if typeof(GetLaunchPosition) ~= "Vector3" then
			if not StarterArea then
				return nil
			end

			GetLaunchPosition = Vector3.new(StarterArea.Position.X, StarterArea.Position.Y + StarterArea.Size.Y / 2, StarterArea.Position.Z)
		end

		local CrossLine = StarterArea and StarterArea:FindFirstChild("CrossLine")

		if CrossLine then
			GetLaunchPosition = Vector3.new(GetLaunchPosition.X, GetLaunchPosition.Y, CrossLine.Position.Z - 1.5)
		end

		local v253 = v50()
		local v254 = v52()
		local HipHeight = v254 and v254.HipHeight or 2
		local v256 = GetLaunchPosition + Vector3.new(0, HipHeight + (v253 and v253.Size.Y / 2 or 1) + 0.1, 0)

		return CFrame.lookAt(v256, v256 + Vector3.new(0, 0, -10))
	end,
	readyIn = function()
		local attribute = LocalPlayer:GetAttribute("ThrowReadyAt")

		if type(attribute) == "number" then
			return attribute - workspace:GetServerTimeNow()
		end

		return 0
	end
}

do
	t19.hold = function(p83)
		local v258 = v50()

		if not v258 then
			return false
		end

		if t2.holding and v258.Anchored and (v258.Position - p83.Position).Magnitude <= 1 then
			return true
		end

		local cFrame = CFrame.new(p83.Position.X, p83.Position.Y, p83.Position.Z + 4.5) * (p83 - p83.Position)

		if (v258.Position - cFrame.Position).Magnitude > 2 or v258.Anchored then
			t19.note = "Going to the throw line"
			v258.Anchored = false
			t2.holding = false

			local now = os.clock()

			while os.clock() - now < 0.45 do
				v258.AssemblyLinearVelocity = Vector3.zero
				v258.CFrame = cFrame
				RunService.Heartbeat:Wait()
			end
		end

		local v261 = v50()

		if not v261 then
			return false
		end

		v261.AssemblyLinearVelocity = Vector3.zero
		v261.CFrame = p83
		v261.Anchored = true
		t2.holding = true

		return true
	end
end

t19.release = function()
	local v262 = v50()

	if t2.holding and v262 then
		local v263 = t18.line()

		if v263 and (v262.Position - v263).Magnitude < 12 then
			local v264 = v263 + Vector3.new(0, 3.5, 0)

			v262.AssemblyLinearVelocity = Vector3.zero
			v262.CFrame = CFrame.lookAt(v264, v264 + Vector3.new(0, 0, 1))
		end

		v262.Anchored = false
	end

	t2.holding = false
end
t19.gameSequence = function()
	local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

	return PlayerGui and PlayerGui:FindFirstChild("ThrowSequence") ~= nil
end
t19.putAway = function()
	local Character = LocalPlayer.Character
	local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

	if not Humanoid then
		return
	end

	for _, child in ipairs(Character:GetChildren()) do
		if not child:IsA("Tool") or child:GetAttribute("AnimalId") == nil then
			continue
		end

		pcall(function()
			Humanoid:UnequipTools()
		end)

		return
	end
end
t19.showMe = function()
	local Character = LocalPlayer.Character

	if Character then
		if not t19.gameSequence() then
			t19.putAway()

			for _, descendant in ipairs(Character:GetDescendants()) do
				if descendant:IsA("BasePart") and descendant.Name ~= "HumanoidRootPart" or descendant:IsA("Decal") then
					local attribute = descendant:GetAttribute("OrigTransparency")

					if type(attribute) == "number" and descendant.Transparency ~= attribute then
						descendant.Transparency = attribute
					end

					if descendant:IsA("BasePart") and descendant.LocalTransparencyModifier >= 0.99 then
						descendant.LocalTransparencyModifier = 0
					end
				end
			end

			return
		end
	end
end

do
	t19.finishGameSequence = function()
		if not t19.gameSequence() then
			t19.seqSince = nil

			return false
		end

		t19.seqSince = t19.seqSince or os.clock()
		t19.note = "Finishing the game's throw"

		if os.clock() - t19.seqSince > 2 and not v41("seqtap", 1.5) and VirtualInputManager then
			pcall(function()
				local ViewportSize = workspace.CurrentCamera.ViewportSize
				local guiInset = GuiService:GetGuiInset()

				VirtualInputManager:SendMouseButtonEvent(ViewportSize.X / 2, ViewportSize.Y / 2 + guiInset.Y, 0, true, game, 0)
				task.wait(0.03)
				VirtualInputManager:SendMouseButtonEvent(ViewportSize.X / 2, ViewportSize.Y / 2 + guiInset.Y, 0, false, game, 0)
			end)
		end

		task.wait(0.3)

		return true
	end
end

do
	t19.animate = function()
		task.spawn(pcall, function()
			local Character = LocalPlayer.Character
			local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
			local Animator = Humanoid and Humanoid:FindFirstChildOfClass("Animator")

			if not Animator then
				return
			end

			if not t19.track or t19.trackFor ~= Animator then
				local AnimationLibrary = t8.shared("AnimationLibrary")
				local Animations = ReplicatedStorage:FindFirstChild("Animations")
				local v281

				if Animations then
					if Animations:FindFirstChild("Throw") and AnimationLibrary and AnimationLibrary.GetThrowId then
						v281 = AnimationLibrary.GetThrowId()
					end
				end

				if type(v281) ~= "string" then
					return
				end

				local Animation = Instance.new("Animation")

				Animation.AnimationId = v281
				t19.track = Animator:LoadAnimation(Animation)
				t19.trackFor = Animator
				t19.track.Looped = false
				t19.track.Priority = Enum.AnimationPriority.Action
			end

			t19.track:Play(0.05)
		end)
	end
end

do
	t19.meterPeak = function()
		local ThrowMeterMath = t8.shared("ThrowMeterMath")

		return ThrowMeterMath and ThrowMeterMath.HalfPeriod and tonumber(v56(ThrowMeterMath.HalfPeriod)) or 1.0858
	end
end

do
	t19.meterAt = function(p84)
		local ThrowMeterMath = t8.shared("ThrowMeterMath")
		local Position = ThrowMeterMath and ThrowMeterMath.Position

		return Position and tonumber(v56(ThrowMeterMath.Position, p84)) or 1
	end
end

do
	local function finish()
		for i = 1, 3 do
			if t8.invoke("Throw_Complete").Ok ~= false then
				return true
			end

			task.wait(1)
		end

		t8.invoke("Throw_Cancel")

		return false
	end

	t19.finish = finish
end

t19.once = function()
	if t19.finishGameSequence() then
		return true
	end

	t19.showMe()

	local v288 = t19.launchCF()

	if not v288 then
		t19.note = "Throw line not found"
		task.wait(1)

		return false
	end

	if not t19.hold(v288) then
		t19.note = "Waiting for your character"
		task.wait(0.5)

		return false
	end

	local v289 = t19.readyIn()

	if v289 > 0 then
		t19.note = "Throw ready in " .. string.format("%.1f", v289) .. "s"
		t22.say("Next throw in " .. string.format("%.1f", v289) .. "s" .. (t19.lastText and "\nLast catch: " .. t19.lastText or ""))
		t22.stage(3, 1)
		task.wait(math.min(v289 + 0.05, 0.25))

		return true
	end

	local Throw_Start = t8.invokeWait("Throw_Start", 12, function(p85)
		t22.say("Waiting for the game to start the throw... " .. math.floor(p85) .. "s")
	end)

	if not Throw_Start.Ok then
		local v291 = tostring(Throw_Start.Reason)

		t19.note = "Throw refused: " .. t8.reason(Throw_Start)
		t22.say(t19.note)

		if v291 == "Training" then
			t21.stop()
		elseif v291 == "Busy" then
			t19.finish()
		elseif v291 == "TooFar" then
			t19.release()
		end

		local wait = task.wait
		local v293 = v291 == "Cooldown"

		wait(v293 and 0.4 or 1.2)

		return false
	end

	t19.note = "Throwing (perfect power)"
	t22.say("Charging a perfect throw..." .. (t19.lastText and "\nLast catch: " .. t19.lastText or ""))
	t22.stage(1, 0)
	t8.fire("Throw_MeterStarted")

	local now = os.clock()

	if v32("autoSuper") and t12.num("SuperThrows") > 0 and t8.invoke("Throw_UseSuper").Ok then
		local stats = t2.stats

		stats.supers += 1
	end

	local v296 = t19.meterPeak()

	while os.clock() - now < v296 + 0.015 do
		t22.stage(1, (os.clock() - now) / v296)
		task.wait()
	end

	t22.say("Perfect power! Throwing...")

	local meterLive = t2.meterLive and t19.meterAt(os.clock() - now) or t19.meterAt(v296)

	local function v298(p86)
		t22.say("Waiting for the game to throw... " .. math.floor(p86) .. "s")
	end

	local Throw_Resolve = t8.invokeWait("Throw_Resolve", 15, v298, meterLive)

	if not Throw_Resolve.Ok then
		t2.meterLive = not t2.meterLive
		t8.invoke("Throw_Cancel")
		t19.note = "Throw failed: " .. t8.reason(Throw_Resolve)
		t22.say(t19.note)
		task.wait(1)

		return false
	end

	t19.animate()

	local stats = t2.stats

	stats.throws += 1
	t2.lastCatch = Throw_Resolve.ModelName
	t2.lastDistance = tonumber(Throw_Resolve.Distance)
	t2.lastArea = tonumber(Throw_Resolve.AreaIndex)
	t19.note = "Food landing" .. (Throw_Resolve.ModelName and " (" .. t12.name({
		ModelName = Throw_Resolve.ModelName
	}) .. ")" or "")

	local v301 = math.clamp(tonumber(Throw_Resolve.FlightTime) or 2.5, 0.5, 8)
	local ok, catchText = pcall(t22.catchText, Throw_Resolve.ModelName, Throw_Resolve.Mutation)

	if not ok then
		catchText = tostring(Throw_Resolve.ModelName or "an animal")
	end

	t22.animal(Throw_Resolve.ModelName, Throw_Resolve.Mutation)
	t22.food(Throw_Resolve, v32("instantThrow") and 0.8 or v301)
	t22.stage(2, 0)
	t19.catchText = catchText
	t19.flightEnds = os.clock() + v301
	t22.say("Food is flying " .. (Throw_Resolve.Distance and t8.short(Throw_Resolve.Distance) .. " studs" or "") .. "\nCatching: " .. catchText)

	local v304

	if v32("instantThrow") then
		v304 = t19.fastFinish(v301)
	else
		local v305 = os.clock() + v301 + 0.8

		while t2.alive and os.clock() < v305 do
			t22.say("Lands in " .. string.format("%.1f", math.max(0, v305 - os.clock())) .. "s\nCatching: " .. catchText)
			t22.stage(2, 1 - math.max(0, v305 - os.clock()) / (v301 + 0.8))
			task.wait(0.1)
		end

		t8.fire("Throw_Revealed")
		task.wait(0.35)
		v304 = t19.finish()
	end

	if v304 then
		local stats2 = t2.stats

		stats2.caught += 1
		t19.note = "Caught " .. (Throw_Resolve.ModelName and t12.name({
			ModelName = Throw_Resolve.ModelName
		}) or "an animal")

		local v307 = Throw_Resolve.ModelName and (tonumber(v56(t12.income, {
			ModelName = Throw_Resolve.ModelName,
			Mutation = Throw_Resolve.Mutation
		})) or 0) or 0

		t19.putAway()
		task.delay(0.3, t19.putAway)
		t19.lastText = catchText .. (v307 > 0 and "  +$" .. t8.short(v307) .. "/s" or "")
		t22.say("Caught " .. catchText .. "!" .. (v307 > 0 and "\n+$" .. t8.short(v307) .. "/s" or ""))
		t22.stage(3, 1)
		task.wait(0.6)
	else
		t22.reset()
		t22.say("Throw didn't finish, trying again")
	end

	t2.cycleThrows += 1

	return true
end

do
	t19.fastFinish = function(p87)
		local now = os.clock()
		local say, v310, tostring_, catchText

		if t2.alive and os.clock() - now < 0.8 then
			repeat
				t22.stage(2, (os.clock() - now) / 0.8)

				local say2 = t22.say
				local v314 = string.format("%.1f", math.max(0, 0.8 - (os.clock() - now)))
				local tostring_2 = tostring
				local catchText2 = t19.catchText

				say2("Landing in " .. v314 .. "s\nCatching: " .. tostring_2(catchText2 or "?"))
				RunService.Heartbeat:Wait()
			until not t2.alive or not (os.clock() - now < 0.8)

			t22.stage(2, 1)

			if t2.alive and os.clock() - now < p87 + 4 then
				t8.fire("Throw_Revealed")

				while true do
					repeat
						if t8.invoke("Throw_Complete").Ok ~= false then
							return true
						end

						t19.note = "Landing (" .. string.format("%.1f", math.max(0, p87 - (os.clock() - now))) .. "s)"
						say = t22.say
						v310 = string.format("%.1f", math.max(0, p87 - (os.clock() - now)))
						tostring_ = tostring
						catchText = t19.catchText or "?"
						say("Lands in " .. v310 .. "s\nCatching: " .. tostring_(catchText))
						t22.stage(2, 1)
						task.wait(0.2)

						if not t2.alive or not (os.clock() - now < p87 + 4) then
							t8.invoke("Throw_Cancel")

							return false
						end
					until p87 <= os.clock() - now

					t8.fire("Throw_Revealed")
				end
			end
		else
			t22.stage(2, 1)

			if t2.alive and os.clock() - now < p87 + 4 then
				t8.fire("Throw_Revealed")

				while true do
					repeat
						if t8.invoke("Throw_Complete").Ok ~= false then
							return true
						end

						t19.note = "Landing (" .. string.format("%.1f", math.max(0, p87 - (os.clock() - now))) .. "s)"
						say = t22.say
						v310 = string.format("%.1f", math.max(0, p87 - (os.clock() - now)))
						tostring_ = tostring
						catchText = t19.catchText or "?"
						say("Lands in " .. v310 .. "s\nCatching: " .. tostring_(catchText))
						t22.stage(2, 1)
						task.wait(0.2)

						if not t2.alive or not (os.clock() - now < p87 + 4) then
							t8.invoke("Throw_Cancel")

							return false
						end
					until p87 <= os.clock() - now

					t8.fire("Throw_Revealed")
				end
			end
		end

		t8.invoke("Throw_Cancel")

		return false
	end
end

local t25 = {
	set = false,
	areaIndex = function(p88)
		for i, v in ipairs(t12.areaNames()) do
			if v == p88 then
				return i
			end
		end

		return nil
	end
}

t25.apply = function()
	local AreaUtil = t8.shared("AreaUtil")
	local areaPick = v32("aimArea") and t3.areaPick and t25.areaIndex(t3.areaPick)

	if areaPick and AreaUtil and AreaUtil.TargetDistanceForArea then
		local v322 = tonumber(v56(AreaUtil.TargetDistanceForArea, areaPick))

		if v322 then
			local Player_SetThrowPower = t8.invoke("Player_SetThrowPower", math.floor(v322))

			t25.set = Player_SetThrowPower.Ok == true

			return Player_SetThrowPower.Ok
		end
	end

	if not t25.set then
		return false
	end

	local Player_SetThrowPower = t8.invoke("Player_SetThrowPower", 0)

	t25.set = false

	return Player_SetThrowPower.Ok
end

local t26

t26 = {
	betterWaiting = function()
		local v326, v327 = t12.split()

		if #v327 == 0 then
			return false
		end

		if t12.slots() > #v326 then
			return true
		end

		local v328 = t12.worstPlaced(v326) or 0

		for _, v in ipairs(v327) do
			if v328 < t12.income(v) then
				return true
			end
		end

		return false
	end,
	placeBest = function()
		local Plot_EquipBest = t8.invoke("Plot_EquipBest")

		if Plot_EquipBest.Ok then
			local stats = t2.stats

			stats.placed += 1
		end

		return Plot_EquipBest
	end,
	autoPlace = function()
		if not v41("place", nil) then
			if t26.betterWaiting() then
				local v333 = t26.placeBest()

				v41("place", v333.Ok and 4 or 20)

				return v333.Ok
			end
		end

		return false
	end,
	eggs = function()
		local t27 = {}

		local function v335(p89)
			local children = p89 and p89:GetChildren()

			children = children or {}

			for _, child in ipairs(children) do
				if child:IsA("Tool") then
					if child:GetAttribute("EggKey") then
						table.insert(t27, child)
					end
				end
			end
		end

		v335(LocalPlayer:FindFirstChildOfClass("Backpack"))
		v335(LocalPlayer.Character)

		return t27
	end,
	hatch = function(p90)
		local v339 = v52()

		if not t12.plot() or not v339 or not p90 then
			return {
				Ok = false,
				Reason = "Missing"
			}
		end

		if t21.active() then
			t21.stop()
		end

		if t2.holding then
			t19.release()
		end

		local attribute = p90:GetAttribute("EggKey")
		local v341 = v211(t18.plot(), function()
			if p90.Parent ~= LocalPlayer.Character then
				pcall(function()
					v339:EquipTool(p90)
				end)
				task.wait(0.35)
			end

			return t8.invoke("Egg_Place", attribute)
		end)

		pcall(function()
			v339:UnequipTools()
		end)

		if v341.Ok then
			local stats = t2.stats

			stats.hatched += 1
		end

		return v341
	end,
	autoHatch = function()
		if v41("hatch", nil) then
			return false
		end

		local v343 = t26.eggs()[1]

		if not v343 then
			v41("hatch", 5)

			return false
		end

		local v344 = t26.hatch(v343)

		v41("hatch", v344.Ok and 8 or 30)

		if not v344.Ok then
			t26.note = "Egg: " .. t8.reason(v344)
		end

		return true
	end
}

local t28 = {
	individual = function(p91)
		local EggsConfig = t8.config("EggsConfig")

		return EggsConfig and type(EggsConfig.RequiresIndividualSale) == "function" and v56(EggsConfig.RequiresIndividualSale, p91) == true
	end
}

do
	t28.protected = function(p92)
		if not p92.Bought and p92.Favorite ~= true then
			if not t28.individual(p92) then
				if t12.mutated(p92) and not t3.sellMutated then
					return true
				end

				if t12.event(p92) and not t3.sellEvent then
					return true
				end

				return false
			end
		end

		return true
	end
end

t28.label = function(p93)
	local v347 = t12.rarity(p93)

	if t12.mutated(p93) then
		v347 ..= ", " .. tostring(p93.Mutation)
	end

	return string.format("%s [%s] $%s/s  #%s", t12.name(p93), v347, t8.short(t12.income(p93)), tostring(p93.Id):sub(-4))
end
t28.lists = function()
	local v348, v349 = t12.split()

	local function v350(p94)
		table.sort(p94, function(p95, p96)
			return t12.income(p95) < t12.income(p96)
		end)

		local t29 = {}
		local t30 = {}

		for _, v in ipairs(p94) do
			if not v.Bought and v.Favorite ~= true and not t28.individual(v) then
				local v355 = t28.label(v)

				if not t30[v355] then
					t30[v355] = v.Id
					table.insert(t29, v355)
				end
			end
		end

		return t29, t30
	end

	local v356, v357 = v350(v349)
	local v358, v359 = v350(v348)

	return v356, v357, v358, v359
end
t28.value = function(p97)
	local n5 = 0

	for _, v in ipairs(p97) do
		if not v.Bought then
			n5 += t12.sellPrice(v)
		end
	end

	return n5
end
t28.run = function(p98)
	if #p98 == 0 then
		return false, "Nothing to sell."
	end

	local n6 = 0
	local v364

	for _, v in ipairs(p98) do
		local Plot_SellAnimal = t8.invoke("Plot_SellAnimal", v)

		if Plot_SellAnimal.Ok then
			n6 += 1
		else
			v364 = Plot_SellAnimal
		end

		task.wait(0.12)
	end

	local stats = t2.stats

	stats.sold += n6

	if n6 > 0 then
		return true, "Sold " .. n6 .. " animal" .. (n6 == 1 and "" or "s") .. "."
	end

	return false, t8.reason(v364)
end
t28.all = function()
	local _, v370 = t12.split()
	local n7 = 0

	for _, v in ipairs(v370) do
		if not v.Bought and v.Favorite ~= true and not t28.individual(v) and (t3.sellEvent or not t12.event(v)) then
			n7 += 1
		end
	end

	local Plot_SellAll

	if t3.sellEvent then
		Plot_SellAll = t8.invoke("Plot_SellAll")
	else
		Plot_SellAll = t8.invoke("Plot_SellAll", {
			KeepEventOnly = true
		})
	end

	if not Plot_SellAll.Ok then
		return false, t8.reason(Plot_SellAll)
	end

	local stats = t2.stats

	stats.sold += n7

	return true, "Sold your inventory animals."
end
t28.weakIds = function()
	local v376, v377 = t12.split()
	local t31 = {}

	if t12.slots() > #v376 then
		return t31
	end

	local v379 = t12.worstPlaced(v376)

	if not v379 then
		return t31
	end

	for _, v in ipairs(v377) do
		if not t28.protected(v) and t12.income(v) < v379 then
			table.insert(t31, v.Id)
		end
	end

	return t31
end
t28.rarityIds = function()
	local sellRarities = t3.sellRarities or {}
	local t32 = {}

	if next(sellRarities) == nil then
		return t32
	end

	local _, v385 = t12.split()

	for _, v in ipairs(v385) do
		if sellRarities[t12.rarity(v)] and not t28.protected(v) then
			table.insert(t32, v.Id)
		end
	end

	return t32
end
t28.auto = function(p99, p100)
	if not v41(p99, nil) then
		if not (math.max(1, v44(t3.sellAt, 5)) > #p100) then
			local v388 = t28.run(p100)

			v41(p99, v388 and 3 or 30)

			return v388
		end
	end

	return false
end

local t33

do
	t33 = {
		cfg = function()
			return t8.config("FoodsConfig")
		end,
		equipped = function()
			return tonumber(t12.get("EquippedFood")) or 1
		end,
		owned = function(p101)
			return t12.path("OwnedFoods." .. tostring(p101.Index)) == true
		end
	}
end

do
	t33.rows = function()
		local v390 = t33.cfg()
		local t34 = {}
		local v392 = v390 and v390.CountAll and tonumber(v56(v390.CountAll)) or 0
		local v393 = t33.equipped()

		for i = 1, v392 do
			local v395 = v56(v390.GetAny, i)

			if type(v395) == "table" then
				if not (v390.IsLocked and v56(v390.IsLocked, i) == true) then
					local v396 = t33.owned(v395) or tonumber(v395.Price) == 0
					local v397 = v393 == i and "  [Equipped]" or v396 and "  [Owned]" or ""

					table.insert(t34, {
						i = i,
						food = v395,
						owned = v396,
						label = string.format("%s (%s) $%s%s", tostring(v395.Name or "Food " .. i), tostring(v395.Rarity or "?"), t8.short(t12.price(v395)), v397),
						name = tostring(v395.Name)
					})
				end
			end
		end

		return t34
	end
end

t33.indexFor = function(p102)
	if type(p102) ~= "string" then
		return nil
	end

	local match = p102:match("^(.-) %(")

	for _, v in ipairs(t33.rows()) do
		if v.name == match then
			return v.i
		end
	end

	return nil
end

local function call(p103, p104)
	local function v402()
		return t8.invoke(p103, p104)
	end

	return v211(t18.foodShop(), v402)
end

t33.call = call
t33.auto = function()
	if v41("food", nil) then
		return false
	end

	local v403 = t33.rows()
	local v404
	local v405

	for _, v in ipairs(v403) do
		if v.owned then
			v404 = v
		else
			v405 = v405 or v
		end
	end

	local Shop_Equip, v409, s1

	if v405 then
		if t12.canSpend(t12.price(v405.food)) then
			local Shop_Buy = t33.call("Shop_Buy", v405.i)

			v41("food", Shop_Buy.Ok and 1 or 20)

			if Shop_Buy.Ok then
				local stats = t2.stats

				stats.foods += 1
				t33.call("Shop_Equip", v405.i)
			end

			return true
		end

		if not v404 or t33.equipped() == v404.i then
			v41("food", 3)

			return false
		end

		Shop_Equip = t33.call("Shop_Equip", v404.i)
		v409 = v41
		s1 = "food"
	else
		if not v404 or t33.equipped() == v404.i then
			v41("food", 3)

			return false
		end

		Shop_Equip = t33.call("Shop_Equip", v404.i)
		v409 = v41
		s1 = "food"
	end

	v409(s1, Shop_Equip.Ok and 2 or 20)

	return true
end

local t35 = {
	standNext = function()
		local StandsConfig = t8.config("StandsConfig")
		local Stand = t12.num("Stand")
		local Get = StandsConfig and StandsConfig.Get and v56(StandsConfig.Get, Stand + 1)
		local GetAny = StandsConfig and StandsConfig.GetAny and v56(StandsConfig.GetAny, Stand)
		local v418 = type(Get) == "table"

		return v418 and Get or nil, type(GetAny) == "table" and GetAny or nil
	end
}

t35.stand = function()
	local v419 = t35.standNext()

	if not v419 or v41("stand", nil) or not t12.canSpend(t12.price(v419)) then
		return false
	end

	local function v420()
		return t8.invoke("Stand_Upgrade")
	end

	local v421 = v211(t18.barButton(), v420)

	v41("stand", v421.Ok and 1 or 20)

	if v421.Ok then
		local stats = t2.stats

		stats.upgrades += 1
	else
		t35.note = "Pull-up bar: " .. t8.reason(v421)
	end

	return true
end
t35.fenceNext = function()
	local FenceConfig = t8.config("FenceConfig")
	local Upgrades = FenceConfig and FenceConfig.Upgrades and FenceConfig.Upgrades[t12.num("FenceLevel") + 1]

	return type(Upgrades) == "table" and Upgrades or nil
end
t35.fence = function()
	local v425 = t35.fenceNext()

	if v425 then
		if not v41("fence", nil) then
			if t12.canSpend(tonumber(v425.Price) or math.huge) then
				local v426 = v211(t18.fenceSign(), function()
					return t8.invoke("Plot_UpgradeFence")
				end)

				v41("fence", v426.Ok and 1 or 20)

				if v426.Ok then
					local stats = t2.stats

					stats.upgrades += 1
				else
					t35.note = "Fence: " .. t8.reason(v426)
				end

				return true
			end
		end
	end

	return false
end

local t36

t36 = {
	offlineReady = function()
		local OfflinePending = t12.get("OfflinePending")
		local v430 = type(OfflinePending) == "table"

		if v430 then
			v430 = (tonumber(OfflinePending.Base) or 0) > 0
		end

		return v430
	end,
	offline = function()
		if not t36.offlineReady() then
			return false
		end

		local Offline_Claim = t8.invoke("Offline_Claim")

		if Offline_Claim.Ok then
			local stats = t2.stats

			stats.claims += 1
		end

		return Offline_Claim.Ok
	end
}

do
	t36.indexKeys = function()
		local IndexRewards = t8.shared("IndexRewards")
		local v434 = t12.player()
		local Claimable = IndexRewards and IndexRewards.Claimable

		Claimable = Claimable and v434 and v56(IndexRewards.Claimable, v434)

		return type(Claimable) == "table" and Claimable or {}
	end
end

do
	t36.index = function()
		local n8 = 0

		for _, v in ipairs(t36.indexKeys()) do
			if t8.invoke("IndexRewards_Claim", v).Ok then
				n8 += 1

				local stats = t2.stats

				stats.claims += 1
			end

			task.wait(0.3)
		end

		return n8 > 0
	end
end

t36.free = function()
	if t12.get("FreeAnimalClaimed") == true then
		return false
	end

	local Shop_ClaimFree = t8.invoke("Shop_ClaimFree")

	if Shop_ClaimFree.Ok then
		local stats = t2.stats

		stats.claims += 1
	end

	return Shop_ClaimFree.Ok
end

local t37, t38, t39, t40, t41

do
	local t42 = {
		hit = function()
			local v448 = v44(t3.goalCatches, 0)

			if v448 > 0 then
				if v448 <= t2.stats.caught then
					return "Caught " .. t2.stats.caught .. " animals"
				end
			end

			local v449 = v44(t3.goalMoney, 0)

			if v449 > 0 and v449 <= t12.money() then
				return "Reached $" .. t8.short(v449)
			end

			local v450 = v44(t3.goalLevel, 0)

			if v450 > 0 and v450 <= t12.level() then
				return "Reached level " .. t12.level()
			end

			return nil
		end
	}

	t37 = {
		wants = function(p105)
			if p105.Favorite ~= true then
				if not p105.Bought then
					if v32("favMutated") then
						if t12.mutated(p105) then
							return true
						end
					end

					local favRarities = t3.favRarities or {}

					return next(favRarities) ~= nil and favRarities[t12.rarity(p105)] == true
				end
			end

			return false
		end,
		step = function()
			if not v32("autoFavorite") or v41("fav", nil) then
				return false
			end

			local n9 = 0

			for _, v in ipairs(t12.animals()) do
				if not t37.wants(v) then
					continue
				end

				if t8.invoke("Plot_FavoriteAnimal", v.Id, true).Ok then
					n9 += 1
				end

				task.wait(0.25)

				if n9 >= 10 then
					break
				end
			end

			v41("fav", n9 > 0 and 1 or 5)

			return n9 > 0
		end
	}
	t38 = {
		mod = function()
			return t8.shared("Advent")
		end,
		today = function()
			local v455 = t38.mod()

			return v455 and v455.Today and tonumber(v56(v455.Today)) or nil
		end
	}
	t38.open = function()
		local v456 = t38.mod()

		if not v456 then
			return false
		end

		if v456.IsOver and v56(v456.IsOver) == true then
			return false
		end

		return t38.today() ~= nil
	end
	t38.canClaim = function()
		local v457 = t38.mod()
		local v458 = t38.today()

		if v457 and v458 then
			if v457.CanClaim then
				return v56(v457.CanClaim, t12.table("Advent"), v458) == true, v458
			end
		end

		return false, v458
	end
	t38.claim = function()
		local v459, v460 = t38.canClaim()

		if not v459 or v41("advent", 10) then
			return false
		end

		local Advent_Action = t8.invoke("Advent_Action", "Claim", v460)

		if Advent_Action.Ok then
			local stats = t2.stats

			stats.advent += 1
			v40("Advent Calendar", "Claimed day " .. v460 .. ": " .. tostring(type(Advent_Action.Reward) == "table" and (Advent_Action.Reward.Name or Advent_Action.Reward.Kind) or "Day " .. v460), "Success")
		end

		return Advent_Action.Ok
	end
	t39 = {
		mod = function()
			return t8.shared("ChristmasPass")
		end,
		cfg = function()
			return t8.config("ChristmasPassConfig")
		end,
		data = function()
			return t12.table("ChristmasPass")
		end,
		week = function()
			local v463 = t39.mod()

			return v463 and v463.Week and tonumber(v56(v463.Week)) or 0
		end,
		live = function()
			local v464 = t39.mod()

			if not v464 then
				return false
			end

			if v464.IsLive then
				return v56(v464.IsLive) == true
			end

			return t39.week() > 0
		end,
		np = function()
			local v465 = t39.cfg()
			local NorthPolePassKey = v465 and v465.NorthPolePassKey

			return LocalPlayer:GetAttribute("Pass_" .. (NorthPolePassKey or "NorthPolePass")) == true
		end,
		snowflakes = function()
			return tonumber(t39.data().Snowflakes) or 0
		end,
		act = function(...)
			local ChristmasPass_Action = t8.invoke("ChristmasPass_Action", ...)

			if ChristmasPass_Action.Reason == "TooFast" then
				task.wait(0.3)
				ChristmasPass_Action = t8.invoke("ChristmasPass_Action", ...)
			end

			return ChristmasPass_Action
		end,
		playtimeReady = function()
			local v468 = t39.mod()

			return v468 and v468.PlaytimeClaimable and (tonumber(v56(v468.PlaytimeClaimable, t39.data(), t39.np())) or 0) or 0
		end,
		claimPlaytime = function()
			if not t39.live() or t39.playtimeReady() <= 0 or v41("passplay", 5) then
				return false
			end

			local ClaimAllPlaytime = t39.act("ClaimAllPlaytime")

			if ClaimAllPlaytime.Ok then
				local stats = t2.stats

				stats.pass += 1
			end

			return ClaimAllPlaytime.Ok
		end
	}
	t39.readyTasks = function()
		local v471 = t39.mod()
		local v472 = t39.cfg()
		local v473 = t39.data()
		local t43 = {}

		if not v471 or not v472 then
			return t43
		end

		local v475 = v471.Part and tonumber(v56(v471.Part)) or 1
		local PartTasks = v471.PartTasks and v56(v471.PartTasks, v475) or {}

		for _, PartTask in ipairs(PartTasks) do
			local v479, v480 = v56(v471.TaskState, v473, PartTask)
			local TaskList = v472.TaskList and v472.TaskList[PartTask]
			local v482 = TaskList and TaskList.Tiers and #TaskList.Tiers or 0
			local TierOf = v471.TierOf

			if TierOf then
				TierOf = tonumber(v56(v471.TierOf, PartTask, v479 or 1))
			end

			if TierOf then
				if (v479 or 1) <= v482 then
					if TierOf <= (v480 or 0) then
						table.insert(t43, {
							"ClaimTask",
							PartTask
						})
					end
				end
			end
		end

		local n10 = 0
		local Daily = v472.Daily or {}

		for _, v in ipairs(Daily) do
			local v488, v489 = v56(v471.DailyState, v473, v.Key)

			if v489 then
				n10 += 1
			else
				local v490 = v488 or 0

				if (tonumber(v.Target) or math.huge) <= v490 then
					table.insert(t43, {
						"ClaimDaily",
						v.Key
					})
				end
			end
		end

		if v472.Daily and n10 == #v472.Daily and v473.DailyAll ~= true then
			table.insert(t43, {
				"ClaimDaily",
				"All"
			})
		end

		local Weekly = v471.Weekly and v56(v471.Weekly)
		local Weekly2 = type(v473.Weekly) == "table" and v473.Weekly or {}

		if type(Weekly) == "table" and Weekly2.Claimed ~= true then
			local v493 = tonumber(Weekly2.Count) or 0

			if (tonumber(Weekly.Target) or math.huge) <= v493 then
				table.insert(t43, { "ClaimWeekly" })
			end
		end

		return t43
	end
	t39.claimTasks = function()
		if not t39.live() or v41("passtasks", 5) then
			return false
		end

		local v494 = false

		for _, v in ipairs(t39.readyTasks()) do
			if t39.act(table.unpack(v)).Ok then
				local stats = t2.stats

				stats.pass += 1
				v494 = true
			end

			task.wait(0.4)
		end

		return v494
	end
	t39.freePresents = function()
		return tonumber(t39.data().Presents) or 0
	end
	t39.presentCost = function()
		local v498 = t39.cfg()

		return v498 and tonumber(v498.PresentCost) or 100
	end
	t39.openPresents = function()
		if t39.live() then
			if not v41("presents", 3) then
				if t39.freePresents() > 0 then
					local OpenPresent = t39.act("OpenPresent", true, nil)

					if OpenPresent.Ok then
						local stats = t2.stats

						stats.presents += 1
					end

					return OpenPresent.Ok
				end

				if v32("presentsWithFlakes") then
					local v501 = t39.snowflakes() - t39.presentCost()

					if v44(t3.keepSnowflakes, 0) <= v501 then
						local OpenPresent = t39.act("OpenPresent", false, nil)

						if OpenPresent.Ok then
							local stats = t2.stats

							stats.presents += 1
						end

						return OpenPresent.Ok
					end
				end

				return false
			end
		end

		return false
	end
	t39.shopItems = function()
		local v504 = t39.mod()
		local ShopItems = v504 and v504.ShopItems and v56(v504.ShopItems)

		return type(ShopItems) == "table" and ShopItems or {}
	end
	t39.shopNames = function()
		local t44 = {}

		for _, v in ipairs(t39.shopItems()) do
			table.insert(t44, tostring(v.Name))
		end

		if #t44 == 0 then
			t44 = {
				"Nutcracker Grizzly",
				"Rainbow Egg",
				"Festive Mutated Pet",
				"Super Lucky Throw x1",
				"3min worth of Cash",
				"1min worth of Cash",
				"2x Cash Boost (5m)",
				"2x Training Boost (5m)",
				"1.5x Training Boost (5m)"
			}
		end

		return t44
	end
	t39.boughtCount = function(p106)
		local v509 = t39.mod()
		local Bought = v509 and v509.Bought and v56(v509.Bought, t39.data(), p106)

		if Bought == true then
			return math.huge
		end

		return tonumber(Bought) or 0
	end
	t39.buyPicks = function()
		if t39.live() then
			if not v41("passshop", 4) then
				local passShopPicks = t3.passShopPicks or {}

				if next(passShopPicks) == nil then
					return false
				end

				for _, v in ipairs(t39.shopItems()) do
					if not passShopPicks[tostring(v.Name)] then
						continue
					end

					if t39.boughtCount(v) < (tonumber(v.Limit) or 1) then
						local huge = tonumber(v.Cost) or math.huge
						local v515 = t39.snowflakes() - huge

						if not (v44(t3.keepSnowflakes, 0) <= v515) or not t39.act("Buy", v.Key).Ok then
							continue
						end

						local stats = t2.stats

						stats.pass += 1
						v40("Christmas Pass", "Bought " .. tostring(v.Name) .. ".", "Success")

						return true
					end
				end

				return false
			end
		end

		return false
	end
	t40 = {
		note = nil,
		mod = function()
			return t8.shared("SnowGlobe")
		end,
		data = function()
			return t12.table("SnowGlobe")
		end,
		open = function()
			local v517 = t40.mod()

			if not v517 then
				return false
			end

			local serverTimeNow = workspace:GetServerTimeNow()
			local OpensAt = v517.OpensAt

			OpensAt = OpensAt and v56(v517.OpensAt)

			local EndsAt = v517.EndsAt and v56(v517.EndsAt)

			if type(OpensAt) ~= "number" or serverTimeNow < OpensAt then
				return false
			end

			return type(EndsAt) ~= "number" or serverTimeNow < EndsAt
		end,
		eligible = function()
			local v521 = t40.mod()

			if v521 then
				if v521.IsEligible then
					return v56(v521.IsEligible, LocalPlayer) == true
				end
			end

			return true
		end
	}
	t40.fusion = function()
		local v522 = t40.mod()

		return v522 and v522.Fusion and v56(v522.Fusion, t40.data()) or nil
	end
	t40.slots = function()
		local v523 = t40.mod()
		local v524 = v523

		v524 = v524 and tonumber(v523.SLOTS) or 3

		local Slots = type(t40.data().Slots) == "table" and t40.data().Slots or {}
		local t45 = {}
		local n11 = 0

		for i = 1, v524 do
			t45[i] = Slots["S" .. i]

			if t45[i] ~= nil then
				n11 += 1
			end
		end

		return t45, n11, v524
	end
	t40.picks = function()
		local v529 = t40.mod()

		if v529 then
			if v529.BoardFor then
				if v529.AutoFill then
					local v530 = v56(v529.BoardFor, t40.data())

					if type(v530) ~= "table" or type(v530.Posters) ~= "table" then
						return {}
					end

					local v531 = v56(v529.AutoFill, v530.Posters, t40.slots(), t12.table("Animals"))

					return type(v531) == "table" and v531 or {}
				end
			end
		end

		return {}
	end
	t40.safePicks = function()
		local Animals = t12.table("Animals")

		for _, v in pairs(t40.picks()) do
			local v535 = Animals[v]

			if type(v535) == "table" then
				if v535.Mutation == "Overcharged" and not v32("globeOvercharged") then
					return false, "Your Overcharged animals are kept (turn on Use Overcharged Animals to allow them)"
				end

				if v535.Favorite == true and not v32("globeFavorites") then
					return false, "Your favorite animals are kept (turn on Use Favorite Animals to allow them)"
				end

				if v535.Placed then
					return false, "An animal in your garden matches, the hub won't take it"
				end
			end
		end

		return true
	end
	t40.invoke = function(...)
		local SnowGlobe_Action = t8.invoke("SnowGlobe_Action", ...)

		if SnowGlobe_Action.Reason == "TooFast" then
			task.wait(0.3)
			SnowGlobe_Action = t8.invoke("SnowGlobe_Action", ...)
		end

		if SnowGlobe_Action.Reason == "TooFar" then
			local v537 = t18.globe()

			if v537 then
				if t21.active() then
					t21.stop()
				end

				if t2.holding then
					t19.release()
				end

				t40.note = "Walking to the Snow Globe"
				t20.go(v537, Vector3.new(0, 3.5, 9))
				SnowGlobe_Action = t8.invoke("SnowGlobe_Action", ...)
			end
		end

		return SnowGlobe_Action
	end
	t40.want = function()
		if not v32("autoGlobe") or not t40.open() or not t40.eligible() then
			return nil
		end

		local v538 = t40.fusion()

		if v538 then
			return v538.Ready and "reveal" or nil
		end

		local _, v540, v541 = t40.slots()

		if v541 <= v540 then
			return "fuse"
		end

		if v41("globefill", nil) then
			return nil
		end

		return "fill"
	end
	t40.step = function()
		local v542 = t40.want()

		if not v542 then
			local v543 = t40.fusion()
			local note = v543

			if note then
				note = "Fusing, ready in " .. v45(v543.Left or 0)
			end

			t40.note = note or t40.note

			return false
		end

		if v542 == "reveal" then
			local Reveal = t40.invoke("Reveal")

			if Reveal.Ok then
				local stats = t2.stats

				stats.revealed += 1

				local Reward = type(Reveal.Reward) == "table" and Reveal.Reward or {}
				local revealed = tostring(Reward.Title or "") .. " " .. t12.name({
					ModelName = Reward.ModelName or "?"
				})

				t40.note = "Got " .. revealed
				v40("Snow Globe", "Revealed: " .. revealed, "Success")

				if v32("hookGlobe") and v55 then
					task.spawn(v55.send, "Snow Globe Fusion", "**Animal:** " .. revealed .. (Reward.Mutation and "\n**Mutation:** " .. tostring(Reward.Mutation) or ""), 6333946)
				end
			else
				t40.note = "Reveal: " .. t8.reason(Reveal)
				v41("globeerr", 10)
			end

			return true
		end

		if v542 == "fuse" then
			local Fuse = t40.invoke("Fuse", "Wanted")

			if Fuse.Ok then
				local stats = t2.stats

				stats.fused += 1
				t40.note = "Fusing your animals"
			else
				t40.note = "Fuse: " .. t8.reason(Fuse)
				v41("globefill", 30)
			end

			return true
		end

		local v551, v552 = t40.safePicks()

		if not v551 then
			t40.note = v552
			v41("globefill", 30)

			return false
		end

		if next(t40.picks()) == nil then
			t40.note = "No animals match the wanted posters yet"
			v41("globefill", 30)

			return false
		end

		local AutoFill = t40.invoke("AutoFill", "Wanted")

		if AutoFill.Ok then
			local note = (tonumber(AutoFill.Missing) or 0) > 0 and "Some posters still need a matching animal"

			t40.note = note or "Filled the wanted posters"
			v41("globefill", (tonumber(AutoFill.Missing) or 0) > 0 and 30 or 2)
		else
			t40.note = "Fill: " .. t8.reason(AutoFill)
			v41("globefill", 30)
		end

		return true
	end

	local t46 = {}

	t41 = {
		LABELS = {
			globe = "Working the Snow Globe",
			hatch = "Hatching an egg",
			stand = "Upgrading the pull-up bar",
			fence = "Upgrading the fence",
			food = "Buying better food",
			farm = "Farming"
		},
		reachNow = function()
			return t12.reach(t12.power())
		end,
		farm = function()
			local v556 = v52()

			if not v556 or v556.Health <= 0 or not t12.ready() then
				t46.note = "Waiting for your character"
				task.wait(0.5)

				return true
			end

			local v557 = v32("autoThrow")
			local v558 = v32("autoTrain")
			local phase

			if v557 and v558 then
				local ok = t2.phase ~= "throw"

				if not ok then
					local cycleThrows = t2.cycleThrows

					ok = not (v44(t3.cycleThrows, 10) <= cycleThrows)
				end

				if ok then
					if t2.phase == "train" then
						local v562

						if v32("trainToArea") then
							local v563 = #t12.areaNames()
							local v564 = t41.reachNow()

							v562 = v564 > (t2.trainReach or v564) or v563 > 0 and v564 >= v563
						else
							v562 = os.clock() - t2.phaseSince >= v44(t3.cycleTrain, 60)
						end

						if v562 then
							local now = os.clock()

							t2.phase = "throw"
							t2.phaseSince = now
							t2.cycleThrows = 0
						end
					end
				else
					local now = os.clock()

					t2.phase = "train"
					t2.phaseSince = now
					t2.cycleThrows = 0
					t2.trainReach = t41.reachNow()
				end

				phase = t2.phase
			elseif v557 then
				phase = "throw"
			else
				if not v558 then
					return false
				end

				phase = "train"
			end

			if phase == "train" and t12.num("Stand") < 1 then
				if not v557 then
					t46.note = "Buy a pull-up bar first (Auto Upgrade Pull-up Bar can do it)"
					task.wait(1)

					return true
				end

				local now = os.clock()

				t2.phase = "throw"
				t2.phaseSince = now
				t2.cycleThrows = 0
				phase = "throw"
			end

			local goalReached = t42.hit()

			if goalReached then
				if t2.holding then
					t19.release()
				end

				if t2.trainedByUs and t21.active() then
					t21.stop()
					t2.trainedByUs = false
				end

				t46.note = "Goal reached: " .. goalReached

				if not v41("goalnote", 3600) then
					v40("Goal Reached", goalReached .. ". Throwing and training stopped.", "Success")

					if v32("hookGoal") then
						task.spawn(v55.send, "Goal Reached", "**" .. goalReached .. "**\n" .. v55.progressText(), 2278750)
					end
				end

				task.wait(1)

				return true
			end

			if phase == "throw" then
				if t21.active() then
					t46.note = "Stopping training to throw"
					t21.stop()

					return true
				end

				local ok, result = pcall(t19.once)

				if not ok then
					t19.note = "Retrying the throw"
					t22.say("Retrying the throw...")
					v40("Auto Throw", "Throw hit an error: " .. tostring(result):sub(1, 120) .. ". Send this to us on Discord.", "Warning")
					task.wait(1)
				end

				t46.note = t19.note

				return true
			end

			if t2.holding then
				t19.release()
			end

			if t21.active() then
				t2.trainedByUs = true

				local v571 = v557 and not v32("trainToArea") and math.max(0, v44(t3.cycleTrain, 60) - (os.clock() - t2.phaseSince)) or nil
				local s2 = ""

				if v571 then
					s2 = " (" .. math.floor(v571) .. "s left)"
				elseif v557 and v32("trainToArea") then
					s2 = " until " .. t12.areaName(t41.reachNow() + 1) .. " is in reach"
				end

				t46.note = "Training" .. s2
				task.wait(0.25)
			else
				t46.note = "Starting pull-ups"

				if t21.start() then
					t2.trainedByUs = true
				else
					t46.note = t21.note or "Waiting to start training"
					task.wait(0.5)
				end
			end

			return true
		end
	}

	local t47 = {
		"farm",
		t41.farm
	}

	t41.JOBS = {
		{
			"globe",
			function()
				return v32("autoGlobe") and t40.want() ~= nil and t40.step()
			end
		},
		{
			"hatch",
			function()
				return v32("autoHatch") and t26.autoHatch()
			end
		},
		{
			"stand",
			function()
				return v32("autoStand") and t35.stand()
			end
		},
		{
			"fence",
			function()
				return v32("autoFence") and t35.fence()
			end
		},
		{
			"food",
			function()
				local v574 = v32("autoFood")

				return v574 and t33.auto()
			end
		},
		t47
	}
	t41.tick = function()
		if t2.manual then
			task.wait(0.1)

			return
		end

		for _, job in ipairs(t41.JOBS) do
			if not v57("job" .. job[1]) then
				t2.job = job[1]

				local ok, result = pcall(job[2])

				if not ok then
					t2.blocked["job" .. job[1]] = os.clock() + 5

					continue
				end

				if result then
					return
				end
			end
		end

		t2.job = nil
		t46.note = "Nothing to do right now"

		if t2.holding then
			t19.release()
		end

		task.wait(0.3)
	end
	t41.KEYS = {
		"autoThrow",
		"autoTrain",
		"autoHatch",
		"autoStand",
		"autoFence",
		"autoFood",
		"autoGlobe"
	}
	t41.any = function()
		for _, key in ipairs(t41.KEYS) do
			if v32(key) then
				return true
			end
		end

		return false
	end
	t41.refresh = function()
		if t41.any() then
			v37("Brain", 0, t41.tick)
		else
			v39("Brain")
			t2.job = nil
			t46.note = nil
			task.spawn(function()
				task.wait(0.1)
				t19.release()

				if t2.trainedByUs and t21.active() then
					t21.stop()
				end

				t2.trainedByUs = false
			end)
		end
	end
	t41.status = function()
		if not t41.any() then
			return "Off"
		end

		if t2.manual then
			return "Running your button action"
		end

		if t2.job == "globe" then
			return t40.note or t41.LABELS.globe
		end

		if t2.job ~= "farm" and t2.job then
			return t41.LABELS[t2.job] or t2.job
		end

		return t46.note or "Starting"
	end
end

do
	t41.manual = function(p107)
		task.spawn(function()
			t2.manual = true

			local now = os.clock()

			while t5.Brain and t2.job do
				if t2.job ~= "farm" and os.clock() - now < 3 then
					task.wait(0.05)

					continue
				end

				break
			end

			local ok, result = pcall(p107)

			if not ok then
				v40("NEOX HUB", tostring(result), "Error")
			end

			t2.manual = nil
		end)
	end
end

local v584

do
	local t48

	t48 = {
		tick = function()
			if v32("autoPlace") then
				t26.autoPlace()
			end

			if v32("autoSell") then
				t28.auto("sellweak", t28.weakIds())
			end

			if v32("autoSellRarity") then
				t28.auto("sellrarity", t28.rarityIds())
			end

			if v32("autoOffline") then
				if not v41("offline", nil) then
					t36.offline()
					v41("offline", 30)
				end
			end

			if v32("autoIndex") and not v41("index", nil) then
				t36.index()
				v41("index", 20)
			end

			if v32("autoFree") and not v41("free", nil) then
				v41("free", t36.free() and 60 or 300)
			end

			if v32("autoFavorite") then
				t37.step()
			end

			if v32("autoAdvent") then
				t38.claim()
			end

			if v32("autoPassPlaytime") then
				t39.claimPlaytime()
			end

			if v32("autoPassTasks") then
				t39.claimTasks()
			end

			if v32("autoPresents") then
				t39.openPresents()
			end

			if v32("autoPassShop") then
				t39.buyPicks()
			end
		end,
		KEYS = {
			"autoFavorite",
			"autoPlace",
			"autoSell",
			"autoSellRarity",
			"autoOffline",
			"autoIndex",
			"autoFree",
			"autoAdvent",
			"autoPassPlaytime",
			"autoPassTasks",
			"autoPresents",
			"autoPassShop"
		},
		any = function()
			for _, key in ipairs(t48.KEYS) do
				if v32(key) then
					return true
				end
			end

			return false
		end
	}
	t48.refresh = function()
		if t48.any() then
			v37("Maint", 2, t48.tick)
		else
			v39("Maint")
		end
	end
	v584 = function()
		t41.refresh()
		t48.refresh()
	end
end

local t49 = {
	saved = nil
}

t49.apply = function(p108)
	if not p108 or t49.saved then
		if not p108 and t49.saved then
			local saved = t49.saved

			t49.saved = nil
			Lighting.GlobalShadows = saved.shadows
			pcall(function()
				if saved.quality then
					settings().Rendering.QualityLevel = saved.quality
				end
			end)
		end
	else
		t49.saved = {
			shadows = Lighting.GlobalShadows
		}
		pcall(function()
			t49.saved.quality = settings().Rendering.QualityLevel
			settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
		end)
		Lighting.GlobalShadows = false
	end
end

local t50 = {
	fovSaved = nil
}

t50.fov = function()
	if not workspace.CurrentCamera then
		return
	end

	if v32("fovOn") then
		t50.fovSaved = t50.fovSaved or workspace.CurrentCamera.FieldOfView
		workspace.CurrentCamera.FieldOfView = v44(t3.fov, 90)
	elseif t50.fovSaved then
		workspace.CurrentCamera.FieldOfView = t50.fovSaved
		t50.fovSaved = nil
	end
end

local t51

t51 = {
	snapshot = function()
		t2.start = {
			money = t12.money(),
			level = t12.level()
		}
		t2.startClock = os.clock()

		for k in pairs(t2.stats) do
			t2.stats[k] = 0
		end

		t2.recent = {}
		t2.best = nil
	end,
	perHour = function(p109)
		return p109 / math.max((os.clock() - t2.startClock) / 3600, 0.00027777777777777778)
	end,
	session = function()
		local stats = t2.stats
		local v594 = t12.money() - v44(t2.start.money, t12.money())
		local v596 = "Time Played: " .. v45(os.clock() - t2.startClock)
		local v597 = "Money Earned: $" .. t8.short(v594) .. "  |  $" .. t8.short(t51.perHour(v594)) .. " per hour"
		local v598 = "Levels Gained: " .. math.max(0, t12.level() - v44(t2.start.level, t12.level()))
		local v599 = "Throws: " .. stats.throws .. "  |  Animals Caught: " .. stats.caught .. "  |  " .. t8.short(t51.perHour(stats.caught)) .. " per hour"
		local v600 = "Super Throws Used: " .. stats.supers .. "  |  x2 Taps: " .. stats.taps
		local v601 = "Placed: " .. stats.placed .. "  |  Sold: " .. stats.sold .. "  |  Eggs Hatched: " .. stats.hatched
		local v602 = "Upgrades: " .. stats.upgrades .. "  |  Foods Bought: " .. stats.foods .. "  |  Rewards Claimed: " .. stats.claims
		local v603 = "Advent Days: " .. stats.advent .. "  |  Pass Rewards: " .. stats.pass .. "  |  Presents: " .. stats.presents
		local v604 = "Snow Globe Fusions: " .. stats.fused .. "  |  Reveals: " .. stats.revealed
		local text = t2.best and t2.best.text or "None yet"
		local t52 = {
			v596,
			v597,
			v598,
			v599,
			v600,
			v601,
			v602,
			v603,
			v604,
			"Best Catch: " .. text
		}

		return table.concat(t52, "\n")
	end,
	recent = function()
		if #t2.recent == 0 then
			return "No catches yet this session."
		end

		return table.concat(t2.recent, "\n")
	end
}
t51.server = function()
	local n12 = 0

	pcall(function()
		n12 = math.floor(LocalPlayer:GetNetworkPing() * 1000 + 0.5)
	end)

	local t53 = {
		"Players: " .. #Players:GetPlayers() .. " / " .. Players.MaxPlayers,
		"Ping: " .. n12 .. " ms",
		"Server Age: " .. v45(workspace.DistributedGameTime),
		"Your Session: " .. v45(os.clock() - t2.startClock)
	}

	return table.concat(t53, "\n")
end
v55 = {
	request = function()
		return type(request) == "function" and request or type(http_request) == "function" and http_request or type(syn) == "table" and syn.request or nil
	end,
	send = function(p110, p111, p112)
		local v608 = tostring(t3.webhook or "")

		if not v608:match("^https://") then
			return false, "Paste your Discord webhook link first."
		end

		local v609 = v55.request()

		if not v609 then
			return false, "Your executor can't send webhooks."
		end

		local ok, result = pcall(v609, {
			Url = v608,
			Method = "POST",
			Headers = {
				["Content-Type"] = "application/json"
			},
			Body = HttpService:JSONEncode({
				embeds = { {
					title = p110,
					description = p111,
					color = p112 or 9133302,
					footer = {
						text = "NEOX HUB | Throw Food For Animals"
					},
					timestamp = DateTime.now():ToIsoDate()
				} }
			})
		})

		if ok then
			return true
		end

		return false, tostring(result)
	end,
	progressText = function()
		return "**Player:** " .. tostring(LocalPlayer.DisplayName) .. "\n**Money:** $" .. t8.short(t12.money()) .. "\n**Level:** " .. t12.level() .. "\n" .. t51.session():gsub("([^\n]+): ", "**%1:** ")
	end
}

local t54

t54 = {
	known = nil,
	lastReport = os.clock(),
	line = function(p113)
		return t12.name(p113) .. " [" .. t12.rarity(p113) .. (t12.mutated(p113) and ", " .. tostring(p113.Mutation) or "") .. "] $" .. t8.short(t12.income(p113)) .. "/s"
	end,
	step = function()
		local known = {}
		local t55 = {}

		for _, v in ipairs(t12.animals()) do
			known[v.Id] = true

			if t54.known and not t54.known[v.Id] then
				table.insert(t55, v)
			end
		end

		if next(known) ~= nil or t54.known ~= nil then
			t54.known = known
		end

		for _, v in ipairs(t55) do
			local v619 = t12.income(v)

			if not t2.best or t2.best.inc < v619 then
				t2.best = {
					inc = v619,
					text = t54.line(v)
				}
			end
		end

		local alertRarity = t3.alertRarity and t12.rarityRank(t3.alertRarity) or 0
		local hookCatchMin = t3.hookCatchMin and t12.rarityRank(t3.hookCatchMin)

		hookCatchMin = hookCatchMin or 0

		for _, v in ipairs(t55) do
			table.insert(t2.recent, 1, os.date("%H:%M") .. "  " .. t54.line(v))

			while #t2.recent > 10 do
				table.remove(t2.recent)
			end

			local v624 = t12.rarityRank(t12.rarity(v))

			if v32("rareAlerts") then
				if (alertRarity > 0 and alertRarity or 5) <= v624 then
					v40("Rare Catch!", t54.line(v), "Success")
				end
			end

			if v32("hookCatch") then
				if (hookCatchMin > 0 and hookCatchMin or 5) <= v624 or v32("hookMutated") and t12.mutated(v) then
					task.spawn(v55.send, "Rare Catch!", "**Animal:** " .. t54.line(v), 2278750)

					continue
				end
			end

			if v32("hookMutated") and t12.mutated(v) then
				task.spawn(v55.send, "Mutated Catch!", "**Animal:** " .. t54.line(v), 16096779)
			end
		end

		if v32("hookReport") then
			local v625 = os.clock() - t54.lastReport

			if v44(t3.hookEvery, 30) * 60 <= v625 then
				t54.lastReport = os.clock()
				task.spawn(v55.send, "NEOX HUB Progress Report", v55.progressText())
			end
		end
	end
}

local t56 = {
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
local t57

t57 = {
	groups = {},
	saved = {},
	refs = {},
	kind = function(p114)
		if p114:IsA("BasePart") then
			return "part"
		end

		if p114:IsA("Decal") then
			return "decal"
		end

		for _, v in ipairs(t56) do
			if p114:IsA(v) then
				return "fx"
			end
		end

		return nil
	end,
	apply = function(p115, p116)
		pcall(function()
			if p116 == "part" then
				if p115.LocalTransparencyModifier ~= 1 then
					p115.LocalTransparencyModifier = 1
				end
			elseif p116 == "decal" then
				if p115.Transparency ~= 1 then
					p115.Transparency = 1
				end
			elseif p115.Enabled then
				p115.Enabled = false
			end
		end)
	end,
	group = function(p117)
		local v630 = t57.groups[p117]

		if not v630 then
			v630 = {
				mine = {},
				conns = {},
				roots = {},
				on = false
			}
			t57.groups[p117] = v630
		end

		return v630
	end,
	one = function(p118, p119)
		if p118.mine[p119] then
			return
		end

		local v631 = t57.kind(p119)

		if not v631 then
			return
		end

		p118.mine[p119] = true

		local v632 = t57.refs[p119] or 0

		if v632 == 0 then
			local ok, result = pcall(function()
				if v631 == "part" then
					return p119.LocalTransparencyModifier
				end

				if v631 == "decal" then
					return p119.Transparency
				end

				return p119.Enabled
			end)

			t57.saved[p119] = {
				kind = v631,
				value = ok and result or nil
			}
		end

		t57.refs[p119] = v632 + 1
		t57.apply(p119, v631)
	end
}
t57.root = function(p120, p121)
	if not p120.on or p120.roots[p121] then
		return
	end

	p120.roots[p121] = true
	t57.one(p120, p121)

	local n13 = 0

	for _, descendant in ipairs(p121:GetDescendants()) do
		if p120.on then
			t57.one(p120, descendant)
			n13 += 1

			if n13 % 600 == 0 then
				task.wait()
			end

			continue
		end

		return
	end

	table.insert(p120.conns, p121.DescendantAdded:Connect(function(descendant)
		if p120.on then
			if p120.roots[p121] then
				task.defer(t57.one, p120, descendant)
			end
		end
	end))
end
t57.folder = function(p122, p123, p124)
	if not p123 then
		return
	end

	for _, child in ipairs(p123:GetChildren()) do
		if p124(child) then
			task.spawn(t57.root, p122, child)
		end
	end

	table.insert(p122.conns, p123.ChildAdded:Connect(function(child)
		task.wait(0.1)

		if p122.on then
			if p124(child) then
				t57.root(p122, child)
			end
		end
	end))
end

do
	t57.restore = function(p125)
		p125.on = false

		local v640, v641, v642 = ipairs(p125.conns)

		for _, v in v640, v641, v642 do
			pcall(function()
				v:Disconnect()
			end)
		end

		table.clear(p125.conns)

		local v645, v646, v647 = pairs(p125.mine)
		local v648 = geniter(v645, v646, v647)

		while true do
			local v649 = table.pack(v648())

			if not v649[1] then
				break
			end

			local v650 = v649[2]
			local v651 = (t57.refs[v650] or 1) - 1

			if v651 <= 0 then
				t57.refs[v650] = nil

				local v652 = t57.saved[v650]

				t57.saved[v650] = nil

				if v652 and v652.value ~= nil then
					local exitTo

					repeat
						pcall(function()
							if v652.kind == "part" then
								v650.LocalTransparencyModifier = v652.value
							elseif v652.kind == "decal" then
								v650.Transparency = v652.value
							else
								v650.Enabled = v652.value
							end
						end)
						exitTo = nil

						while true do
							local v654 = table.pack(v648())

							if not v654[1] then
								break
							end

							v650 = v654[2]

							local v655 = (t57.refs[v650] or 1) - 1

							if v655 <= 0 then
								t57.refs[v650] = nil
								v652 = t57.saved[v650]
								t57.saved[v650] = nil

								if v652 and v652.value ~= nil then
									exitTo = 1

									break
								end
							else
								t57.refs[v650] = v655
							end
						end
					until exitTo ~= 1

					table.clear(p125.mine)
					table.clear(p125.roots)

					return
				end
			else
				t57.refs[v650] = v651
			end
		end

		table.clear(p125.mine)
		table.clear(p125.roots)
	end
end

do
	t57.sweep = function()
		local n14 = 0

		for k, v in pairs(t57.saved) do
			if k.Parent == nil then
				t57.saved[k] = nil
				t57.refs[k] = nil

				for _, group in pairs(t57.groups) do
					group.mine[k] = nil
				end
			else
				t57.apply(k, v.kind)
			end

			n14 += 1

			if n14 % 1500 == 0 then
				task.wait()
			end
		end
	end
end

do
	t57.players = function(p126)
		local players = t57.group("players")

		if not p126 then
			t57.restore(players)

			return
		end

		if players.on then
			return
		end

		players.on = true

		local function v662(player)
			if player == LocalPlayer then
				return
			end

			if player.Character then
				task.spawn(t57.root, players, player.Character)
			end

			table.insert(players.conns, player.CharacterAdded:Connect(function(character)
				if players.on then
					task.spawn(t57.root, players, character)
				end
			end))
		end

		for _, player in ipairs(Players:GetPlayers()) do
			v662(player)
		end

		table.insert(players.conns, Players.PlayerAdded:Connect(v662))
	end
end

t57.named = function(p127, p128, p129)
	local v665 = t57.group(p127)

	if not p129 then
		t57.restore(v665)

		return
	end

	if v665.on then
		return
	end

	v665.on = true

	for _, v in ipairs(p128) do
		local workspace_ = workspace

		for match in string.gmatch(v, "[^%.]+") do
			workspace_ = workspace_ and workspace_:FindFirstChild(match)
		end

		if workspace_ then
			task.spawn(t57.root, v665, workspace_)
		end
	end
end

do
	t57.active = function()
		for _, group in pairs(t57.groups) do
			if group.on then
				return true
			end
		end

		return false
	end
end

t57.clear = function()
	for _, group in pairs(t57.groups) do
		t57.restore(group)
	end
end

local function v674(p130)
	if p130 then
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

local v683

do
	v683 = function(p131)
		if p131 then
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

local v687, v688

do
	local function v689(p132)
		local v690 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p132)
		local ok, result = pcall(function()
			return game:HttpGet(v690)
		end)

		if not ok then
			return {}
		end

		local ok2, result2 = pcall(function()
			return HttpService:JSONDecode(result)
		end)

		if not ok2 or type(result2) ~= "table" or type(result2.data) ~= "table" then
			return {}
		end

		return result2.data
	end
	local function v695(p133)
		pcall(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, p133, LocalPlayer)
		end)
	end

	v687 = function(p134)
		local t58 = {}
		local v697 = v689
		local v698 = p134 and "Asc" or "Desc"

		for _, v in ipairs(v697(v698)) do
			if v.id ~= game.JobId then
				if (v.playing or 0) < (v.maxPlayers or 0) then
					if p134 then
						if not ((v.playing or 0) > 0) then
							continue
						end
					end

					table.insert(t58, v)
				end
			end
		end

		if #t58 == 0 then
			return false
		end

		v695(p134 and t58[1].id or t58[math.random(1, #t58)].id)

		return true
	end
	v688 = function()
		if #Players:GetPlayers() <= 1 then
			pcall(function()
				TeleportService:Teleport(game.PlaceId, LocalPlayer)
			end)
		else
			v695(game.JobId)
		end
	end
end

local function v701(p135)
	if type(setfpscap) == "function" then
		pcall(setfpscap, p135)

		return true
	end

	return false
end
local function v702(p136, p137)
	pcall(function()
		p136:Set(p137)
	end)
	pcall(function()
		local value = rawget(p136, "_frame")
		local Content = value and value:FindFirstChild("Content", true)

		if Content and Content:IsA("TextLabel") and Content.Text ~= p137 then
			Content.Text = p137

			return
		end
	end)
end
local function v705(p138, p139, p140)
	local v706 = p140 or 0.5

	for _, v in ipairs(p139) do
		v.value = nil
		v.busy = false
		v.startedAt = 0
	end

	local function v709()
		local t59 = {}

		for _, v in ipairs(p139) do
			local value = v.value

			if v.busy and os.clock() - v.startedAt > 4 then
				value = "Not responding"
			end

			if value ~= false then
				table.insert(t59, (v.label and v.label .. ": " or "") .. tostring(value or "Checking..."))
			end
		end

		return table.concat(t59, "\n")
	end
	local function v714(p141)
		if p141.busy then
			if os.clock() - p141.startedAt < 4 then
				return
			end
		end

		local now = os.clock()

		p141.busy = true
		p141.startedAt = now
		task.spawn(function()
			local ok, result = pcall(p141.fn)

			if ok and result == false then
				p141.value = false
			elseif ok then
				p141.value = result ~= nil and tostring(result) or "None"
			else
				p141.value = "Error: " .. tostring(result):gsub("^.-:%d+: ", "")
			end

			p141.busy = false
		end)
	end

	local u718

	local function v719()
		if not t2.alive then
			return
		end

		for _, v in ipairs(p139) do
			v714(v)
		end

		local v722 = v709()

		if v722 ~= u718 then
			u718 = v722
			v702(p138, v722)
		end
	end

	v702(p138, v709())

	local n15 = 0
	local connection

	connection = RunService.Heartbeat:Connect(function()
		if not t2.alive then
			connection:Disconnect()

			return
		end

		if v706 <= os.clock() - n15 then
			n15 = os.clock()
			v719()
		end
	end)
	table.insert(t4, connection)
	task.spawn(function()
		while t2.alive do
			task.wait(v706 * 2)

			if v706 * 2 <= os.clock() - n15 then
				n15 = os.clock()
				v719()
			end
		end
	end)
end
local function v725(p142, p143, p144)
	v705(p142, { {
		fn = p143
	} }, p144)
end

local v726

do
	v726 = function(p145)
		local function v727(p146)
			if type(p146) == "table" then
				p146 = p146[1]
			end

			t3[p145] = p146
		end

		return v727
	end
end

local t60 = {}

local function v729(p147, p148, p149, p150)
	local v730 = p147:Toggle({
		Title = p148,
		Value = false,
		Flag = p149,
		Callback = function(p151)
			pcall(p150, p151)
		end
	})

	if v730 and p148:sub(1, 5) == "Auto " then
		table.insert(t60, v730)
	end

	return v730
end
local function v731(p152, p153, p154, p155, p156, p157)
	local function v732(p158)
		if p157 then
			pcall(p157, p158)
		end

		if p158 then
			v37(p154, p155, p156)
		else
			v39(p154)
		end
	end

	return v729(p152, p153, p154, v732)
end
local function v733(p159, p160, p161, p162, p163, p164, p165, p166)
	local v734 = p159
	local Slider = p159.Slider
	local t61 = {
		Title = p160,
		Step = p165 or 1,
		Value = {
			Min = p162,
			Max = p163,
			Default = p164
		},
		Flag = p161,
		Callback = function(p167)
			pcall(p166, p167)
		end
	}

	return Slider(v734, t61)
end
local function v737(p168, p169, p170)
	local _

	return p168:Button({
		Title = p169,
		Callback = function()
			task.spawn(pcall, p170)
		end
	})
end
local function v741(p171, p172, p173)
	return p171:Paragraph({
		Title = p172,
		Content = p173
	})
end

local t62 = {}
local v743

do
	local t63 = {
		since = nil
	}

	local function step()
		local n16 = 0

		local function v747()
			n16 = LocalPlayer:GetNetworkPing() * 1000
		end

		pcall(v747)

		if v44(t3.hopPing, 400) < n16 then
			t63.since = t63.since or os.clock()

			if os.clock() - t63.since > 20 and not v41("pingHop", 60) then
				v40("Server", "Ping is too high, finding a better server...", "Warning")

				if not v687(false) then
					v40("Server", "No other server found.", "Warning")
				end
			end
		else
			t63.since = nil
		end
	end

	t63.step = step

	local t64 = {
		gui = nil,
		body = nil
	}

	t64.remove = function()
		if t64.gui then
			t64.gui:Destroy()
			t64.gui = nil
			t64.body = nil
		end
	end
	t64.build = function()
		if t64.gui then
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
		local u758 = false
		local u759
		local u760

		Frame.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				local Position = Frame.Position
				local Position2 = input.Position

				u758 = true
				u759 = Position
				u760 = Position2
			end
		end)
		Frame.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				u758 = false
			end
		end)
		table.insert(t4, UserInputService2.InputChanged:Connect(function(input)
			if u758 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				local v763 = input.Position - u760

				Frame.Position = UDim2.new(u759.X.Scale, u759.X.Offset + v763.X, u759.Y.Scale, u759.Y.Offset + v763.Y)
			end
		end))
		t64.gui = ScreenGui
		t64.body = TextLabel2
	end
	t64.step = function()
		if not t64.body then
			return
		end

		local v764 = t12.money() - v44(t2.start.money, t12.money())
		local v765 = t12.split()

		t64.body.Text = table.concat({
			"Money: $" .. t8.short(t12.money()) .. "  (+$" .. t8.short(t51.perHour(v764)) .. "/h)",
			"Level " .. t12.level() .. "  |  Reach: " .. t12.areaName(t12.reach(t12.power())),
			"Garden: " .. #v765 .. "/" .. t12.slots() .. "  |  Caught: " .. t2.stats.caught,
			"Now: " .. t41.status()
		}, "\n")
	end
	t64.sync = function(p174)
		if p174 then
			t64.build()
			v37("Overlay", 0.5, t64.step)
		else
			v39("Overlay")
			t64.remove()
		end
	end

	local t65

	t65 = {
		gui = nil,
		remove = function()
			if t65.gui then
				pcall(function()
					t65.gui:Destroy()
				end)
				t65.gui = nil
				t65.label = nil
			end
		end,
		step = function()
			local Character = LocalPlayer.Character
			local Head = Character and Character:FindFirstChild("Head")

			if not Head then
				return
			end

			if not t65.gui or not t65.gui.Parent or t65.gui.Adornee ~= Head then
				t65.remove()

				local BillboardGui = Instance.new("BillboardGui")

				BillboardGui.Name = "NeoxStatus"
				BillboardGui.Size = UDim2.fromOffset(260, 46)
				BillboardGui.StudsOffset = Vector3.new(0, 5.6, 0)
				BillboardGui.AlwaysOnTop = true
				BillboardGui.LightInfluence = 0
				BillboardGui.MaxDistance = 250
				BillboardGui.Adornee = Head

				local TextLabel = Instance.new("TextLabel")

				TextLabel.Size = UDim2.fromScale(1, 1)
				TextLabel.BackgroundTransparency = 1
				TextLabel.Font = Enum.Font.GothamBold
				TextLabel.TextSize = 14
				TextLabel.TextWrapped = true
				TextLabel.TextColor3 = Color3.fromRGB(235, 228, 255)
				TextLabel.TextStrokeTransparency = 0.35
				TextLabel.Parent = BillboardGui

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
					BillboardGui.Parent = hui
				end) or not BillboardGui.Parent then
					BillboardGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
				end

				t65.gui = BillboardGui
				t65.label = TextLabel
			end

			t65.label.Text = "NEOX HUB  |  " .. t41.status() .. "\nThrows " .. t2.stats.throws .. "  |  Caught " .. t2.stats.caught
		end
	}

	local function v772()
		if not t2.alive then
			return
		end

		t2.alive = false
		table.clear(t5)
		pcall(t19.release)

		if t25.set then
			task.spawn(t8.invoke, "Player_SetThrowPower", 0)
		end

		if t2.trainedByUs and t21.active() then
			task.spawn(t8.invoke, "Training_Stop")
		end

		pcall(t7.stop)
		pcall(t64.remove)
		pcall(t65.remove)
		pcall(t22.clear)
		t3.fovOn = false
		pcall(t50.fov)
		pcall(v674, false)
		pcall(v683, false)
		pcall(t49.apply, false)
		pcall(t57.clear)

		if t2.fpsSet then
			v701(0)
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
		v20.NEOX_TFF_Unload = nil
	end

	v743 = v21:CreateWindow({
		Title = "NEOX HUB",
		Subtitle = "Throw Food For Animals",
		Keybind = "RightControl",
		Size = UDim2.fromOffset(720, 480),
		ResetOnUnload = true,
		ErrorNotifications = false,
		Loading = {
			Title = "NEOX HUB",
			Text = "Loading Throw Food For Animals"
		},
		ConfigurationSaving = {
			Enabled = true,
			FolderName = "NEOX HUB",
			FileName = "ThrowFoodForAnimals",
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
					Link = "https://neoxsoftworks.eu/discord"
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
				DiscordLink = "https://neoxsoftworks.eu/discord"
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
	v20.NEOX_TFF_Unload = function()
		v772()
		pcall(function()
			v21:Destroy()
		end)
	end
	pcall(function()
		v21:OnUnload(v772)
	end)
	pcall(function()
		v743:HeaderButton({
			Icon = "discord",
			Tooltip = "Copy Discord invite",
			Callback = function()
				v21:Copy("https://neoxsoftworks.eu/discord")
			end
		})
	end)

	local function v775(p175, p176)
		local ok, result = pcall(p176)

		if not ok then
			v40("NEOX HUB", p175 .. " failed to load: " .. tostring(result), "Error")
		end
	end
	local function v778(p177)
		local v779 = tostring(p177 or ""):lower():gsub("[,%s%$]", "")
		local v780 = ({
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
		})[v779:match("%a+$") or ""] or 1

		return (tonumber(v779:match("^[%d%.]+")) or 0) * v780
	end
	local function v781(p178)
		if type(p178) == "table" then
			return p178[1]
		end

		return p178
	end
	local function v782(p179)
		local t66 = {}
		local v784, v785, v786 = pairs(type(p179) == "table" and p179 or {})
		local v787 = geniter(v784, v785, v786)
		local v788 = table.pack(v787())

		if v788[1] then
			local v789 = v788[2]
			local v790 = v788[3]

			while true do
				if type(v789) == "number" then
					t66[v790] = true
				elseif v790 == true then
					t66[v789] = true
				end

				local v791 = table.pack(v787())

				if not v791[1] then
					break
				end

				v789 = v791[2]
				v790 = v791[3]
			end
		end

		return t66
	end
	local function v792(p180)
		local function v793(p181)
			t3[p180] = p181

			if p180 == "autoThrow" or p180 == "autoTrain" then
				t2.phase = v32("autoThrow") and "throw" or "train"
				t2.phaseSince = os.clock()
				t2.cycleThrows = 0
			end

			if p180 == "autoTrain" and not p181 and t2.trainedByUs and not v32("autoThrow") then
				task.spawn(t21.stop)
				t2.trainedByUs = false
			end

			if p180 == "autoThrow" then
				if p181 then
					v37("ShowMe", 0.1, t19.showMe)
				else
					v39("ShowMe")
					t22.clear()
					task.spawn(t19.release)
				end
			end

			v584()
		end

		return v793
	end
	local function v794(p182)
		p182:Section("Overview")
		v705(v741(p182, "Status", "Checking..."), {
			{
				label = "Now",
				fn = t41.status
			},
			{
				label = "Money",
				fn = function()
					return "$" .. t8.short(t12.money()) .. "  |  Income $" .. t8.short(t12.attr("IncomeRate")) .. "/s"
				end
			},
			{
				label = "Level",
				fn = function()
					local v795 = t12.xpNeed()

					return t12.level() .. "  |  XP " .. t8.short(t12.num("Xp")) .. (v795 > 0 and " / " .. t8.short(v795) or "")
				end
			},
			{
				label = "Throw Power",
				fn = function()
					local v796 = t12.effectivePower()

					return t8.short(v796) .. " studs  |  Reach: " .. t12.areaName(t12.reach(v796))
				end
			},
			{
				label = "Super Throws",
				fn = function()
					return tostring(t12.num("SuperThrows"))
				end
			},
			{
				label = "Last Catch",
				fn = function()
					if not t2.lastCatch then
						return "-"
					end

					local t67 = {
						ModelName = t2.lastCatch
					}

					return t12.name(t67) .. " [" .. t12.rarity(t67) .. "]" .. (t2.lastDistance and "  " .. t8.short(t2.lastDistance) .. " studs" or "")
				end
			}
		}, 0.5)
		p182:Section("Auto Throw")
		t62.autoThrow = v729(p182, "Auto Throw (Perfect Power)", "AutoThrow", v792("autoThrow"))
		t62.instantThrow = v729(p182, "Instant Throw (No Waiting For The Food To Land)", "InstantThrow", v726("instantThrow"))
		p182:Dropdown({
			Title = "Target Area",
			Values = t12.areaNames(),
			AllowNone = true,
			Flag = "AreaPick",
			Callback = function(p183)
				t3.areaPick = v781(p183)

				if v32("aimArea") then
					task.spawn(t25.apply)
				end
			end
		})
		v729(p182, "Throw At Target Area", "AimArea", function(p184)
			t3.aimArea = p184
			task.spawn(t25.apply)
		end)
		v729(p182, "Auto Use Saved Super Throws", "AutoSuper", v726("autoSuper"))
		p182:Section("Auto Train")
		t62.autoTrain = v729(p182, "Auto Train (Pull-ups)", "AutoTrain", v792("autoTrain"))
		t62.autoTap = v729(p182, "Auto Tap x2 Training Bonus", "AutoTap", v726("autoTap"))
		p182:Section("Train And Throw Cycle")
		v733(p182, "Throws Before Training", "CycleThrows", 1, 50, 10, 1, v726("cycleThrows"))
		v733(p182, "Training Time (Seconds)", "CycleTrain", 10, 600, 60, 5, v726("cycleTrain"))
		v729(p182, "Train Until Next Area Is In Reach", "TrainToArea", v726("trainToArea"))
		p182:Section("Goals")
		v733(p182, "Stop After This Many Catches (0 = Never)", "GoalCatches", 0, 1000, 0, 5, v726("goalCatches"))
		v733(p182, "Stop At This Level (0 = Never)", "GoalLevel", 0, 500, 0, 1, v726("goalLevel"))
		p182:Input({
			Title = "Stop When My Money Reaches",
			Placeholder = "e.g. 50M, 1B",
			Flag = "GoalMoney",
			Callback = function(p185)
				t3.goalMoney = v778(p185)
			end
		})
		p182:Section("Quick Start")
		v737(p182, "Start Full Auto Farm", function()
			for _, v in ipairs({
				"autoThrow",
				"instantThrow",
				"autoTrain",
				"autoTap",
				"autoSuper",
				"autoPlace",
				"autoHatch",
				"autoSell",
				"autoFood",
				"autoStand",
				"autoFence",
				"autoOffline",
				"autoIndex",
				"autoFree"
			}) do
				local v800 = t62[v]

				if v800 and v800.Value ~= true then
					pcall(v800.Set, v800, true)
				end
			end

			v40("Full Auto Farm", "Throwing, training, placing, hatching, selling weaker animals, upgrades and rewards are on.", "Success")
		end)
	end
	local function v801(p186)
		p186:Section("Garden")
		v705(v741(p186, "Garden", "Checking..."), {
			{
				label = "Placed",
				fn = function()
					local v802, v803 = t12.split()

					return #v802 .. " / " .. t12.slots() .. "  |  In Inventory: " .. #v803
				end
			},
			{
				label = "Best Animal",
				fn = function()
					local v804 = t12.split()
					local v805
					local v806

					for _, v in ipairs(v804) do
						local v809 = t12.income(v)

						if not v806 or v806 < v809 then
							v805 = v
							v806 = v809
						end
					end

					return v805 and t54.line(v805) or "None"
				end
			},
			{
				label = "Weakest Placed",
				fn = function()
					local worstPlaced = t12.worstPlaced
					local v811 = t12.split()
					local v812 = worstPlaced(v811)

					return v812 and "$" .. t8.short(v812) .. "/s" or "None"
				end
			},
			{
				label = "Better Animal Waiting",
				fn = function()
					return t26.betterWaiting() and "Yes" or "No"
				end
			}
		}, 1)
		t62.autoPlace = v729(p186, "Auto Place Best Animals", "AutoPlace", v792("autoPlace"))
		v737(p186, "Place Best Animals Now", function()
			local v813 = t26.placeBest()
			local v814 = v40
			local s3 = "Animals"
			local v816 = v813.Ok and "Placed your best animals."

			v814(s3, v816 or t8.reason(v813), v813.Ok and "Success" or "Warning")
		end)
		p186:Section("Favorites")
		p186:Dropdown({
			Title = "Favorite These Rarities",
			Values = t12.rarityList(),
			Multi = true,
			AllowNone = true,
			Flag = "FavRarities",
			Callback = function(p187)
				t3.favRarities = v782(p187)
			end
		})
		v729(p186, "Also Favorite Mutated Animals", "FavMutated", v726("favMutated"))
		t62.autoFavorite = v729(p186, "Auto Favorite Animals", "AutoFavorite", v792("autoFavorite"))
		p186:Section("Eggs")
		v725(v741(p186, "Eggs", "Checking..."), function()
			local t68 = {}

			for _, v in ipairs(t26.eggs()) do
				local v820 = tostring(v:GetAttribute("EggKey"))

				t68[v820] = (t68[v820] or 0) + 1
			end

			local t69 = {}

			for k, v in pairs(t68) do
				table.insert(t69, k .. " x" .. v)
			end

			table.sort(t69)

			return "Eggs: " .. (#t69 > 0 and table.concat(t69, ", ") or "None") .. (t26.note and "\nLast Message: " .. t26.note or "")
		end, 1)
		t62.autoHatch = v729(p186, "Auto Hatch Eggs", "AutoHatch", v792("autoHatch"))
		v737(p186, "Hatch All Eggs Now", function()
			t41.manual(function()
				local v824 = t26.eggs()

				if #v824 == 0 then
					v40("Eggs", "You have no eggs.", "Warning")

					return
				end

				local n17 = 0

				for _, v in ipairs(v824) do
					local v828 = t26.hatch(v)

					if not v828.Ok then
						v40("Eggs", t8.reason(v828), "Warning")

						break
					end

					n17 += 1
					task.wait(1)
				end

				if n17 > 0 then
					v40("Eggs", "Hatching " .. n17 .. " egg" .. (n17 == 1 and "" or "s") .. ".", "Success")
				end
			end)
		end)
	end
	local function v829(p188)
		local v830
		local v831
		local t70 = {}
		local t71 = {}

		local function v834()
			local v835, v836, v837, v838 = t28.lists()

			t70 = v836
			t71 = v838
			t3.invPick = {}
			t3.gardenPick = {}
			pcall(function()
				v830:Refresh(v835)
			end)
			pcall(function()
				v831:Refresh(v837)
			end)
		end
		local function v839(p189, p190)
			local t72 = {}
			local v841 = p189

			v841 = v841 or {}

			for k in pairs(v841) do
				if p190[k] then
					table.insert(t72, p190[k])
				end
			end

			return t72
		end

		p188:Section("Overview")
		v705(v741(p188, "Sell Status", "Checking..."), {
			{
				label = "Inventory",
				fn = function()
					local _, v844 = t12.split()

					return #v844 .. " animals (worth $" .. t8.short(t28.value(v844)) .. ")"
				end
			},
			{
				label = "Garden",
				fn = function()
					local v845 = t12.split()

					return #v845 .. " animals (worth $" .. t8.short(t28.value(v845)) .. ")"
				end
			},
			{
				label = "Weaker Animals Ready",
				fn = function()
					return tostring(#t28.weakIds())
				end
			},
			{
				label = "Sold This Session",
				fn = function()
					return tostring(t2.stats.sold)
				end
			}
		}, 1)
		p188:Section("Auto Sell")
		t62.autoSell = v729(p188, "Auto Sell Weaker Animals", "AutoSell", v792("autoSell"))
		v733(p188, "Sell When This Many Are Ready", "SellAt", 1, 30, 5, 1, v726("sellAt"))
		p188:Dropdown({
			Title = "Always Sell These Rarities",
			Values = t12.rarityList(),
			Multi = true,
			AllowNone = true,
			Flag = "SellRarities",
			Callback = function(p191)
				t3.sellRarities = v782(p191)
			end
		})
		v729(p188, "Auto Sell Chosen Rarities", "AutoSellRarity", v792("autoSellRarity"))
		v729(p188, "Also Sell Mutated Animals", "SellMutated", v726("sellMutated"))
		v729(p188, "Also Sell Event Animals", "SellEvent", v726("sellEvent"))
		p188:Section("Inventory")

		local v846, v847

		v846, t70, v847, t71 = t28.lists()
		v830 = p188:Dropdown({
			Title = "Inventory Animals",
			Values = v846,
			Multi = true,
			AllowNone = true,
			Callback = function(p192)
				t3.invPick = v782(p192)
			end
		})
		v737(p188, "Sell Selected Inventory Animals", function()
			local v848 = v839(t3.invPick, t70)

			if #v848 == 0 then
				v40("Sell", "Pick animals from the list first.", "Warning")

				return
			end

			local _, v850 = t28.run(v848)

			v40("Sell", v850, "Info")
			v834()
		end)
		v737(p188, "Sell All Inventory", function()
			local _, v852 = t28.all()

			v40("Sell", v852, "Info")
			v834()
		end)
		p188:Section("Garden")
		v831 = p188:Dropdown({
			Title = "Garden Animals",
			Values = v847,
			Multi = true,
			AllowNone = true,
			Callback = function(p193)
				t3.gardenPick = v782(p193)
			end
		})
		v737(p188, "Sell Selected Garden Animals", function()
			local v853 = v839(t3.gardenPick, t71)

			if #v853 == 0 then
				v40("Sell", "Pick animals from the list first.", "Warning")

				return
			end

			local _, v855 = t28.run(v853)

			v40("Sell", v855, "Info")
			v834()
		end)
		v737(p188, "Refresh Animal Lists", v834)
	end
	local function v856(p194)
		local function v857()
			local t73 = {}

			for _, v in ipairs(t33.rows()) do
				table.insert(t73, v.label)
			end

			return t73
		end

		p194:Section("Overview")
		v705(v741(p194, "Food Status", "Checking..."), {
			{
				label = "Equipped",
				fn = function()
					for _, v in ipairs(t33.rows()) do
						if v.i == t33.equipped() then
							return v.name .. " (" .. tostring(v.food.Rarity) .. ")"
						end
					end

					return "?"
				end
			},
			{
				label = "Next Food",
				fn = function()
					for _, v in ipairs(t33.rows()) do
						if not v.owned then
							return v.name .. " for $" .. t8.short(t12.price(v.food))
						end
					end

					return "All foods owned"
				end
			},
			{
				label = "Money",
				fn = function()
					local v865 = v44(t3.keepMoney, 0)

					return "$" .. t8.short(t12.money()) .. (v865 > 0 and "  |  keeping $" .. t8.short(v865) or "")
				end
			}
		}, 1)
		p194:Section("Food")
		t62.autoFood = v729(p194, "Auto Buy And Equip Best Food", "AutoFood", v792("autoFood"))

		local v866 = p194:Dropdown({
			Title = "Pick A Food",
			Values = v857(),
			AllowNone = true,
			Callback = function(p195)
				t3.foodPick = v781(p195)
			end
		})

		v737(p194, "Buy Selected Food", function()
			local v867 = t33.indexFor(t3.foodPick)

			if not v867 then
				v40("Shop", "Pick a food first.", "Warning")

				return
			end

			t41.manual(function()
				local Shop_Buy = t33.call("Shop_Buy", v867)

				if Shop_Buy.Ok then
					local stats = t2.stats

					stats.foods += 1
				end

				v40("Shop", Shop_Buy.Ok and "Food bought!" or t8.reason(Shop_Buy), Shop_Buy.Ok and "Success" or "Warning")
				pcall(function()
					v866:Refresh(v857())
				end)
			end)
		end)
		v737(p194, "Equip Selected Food", function()
			local v870 = t33.indexFor(t3.foodPick)

			if not v870 then
				v40("Shop", "Pick a food first.", "Warning")

				return
			end

			t41.manual(function()
				local Shop_Equip = t33.call("Shop_Equip", v870)
				local v872 = v40
				local s4 = "Shop"
				local v874 = Shop_Equip.Ok and "Food equipped."

				v872(s4, v874 or t8.reason(Shop_Equip), Shop_Equip.Ok and "Success" or "Warning")
				pcall(function()
					v866:Refresh(v857())
				end)
			end)
		end)
		p194:Section("Budget")
		p194:Input({
			Title = "Always Keep This Much Money",
			Placeholder = "e.g. 5K, 1M, 50B",
			Flag = "KeepMoney",
			Callback = function(p196)
				t3.keepMoney = v778(p196)
			end
		})
	end
	local function v875(p197)
		p197:Section("Overview")
		v705(v741(p197, "Upgrade Status", "Checking..."), {
			{
				label = "Pull-up Bar",
				fn = function()
					local v876, v877 = t35.standNext()

					return (v877 and tostring(v877.Name) .. " (" .. t8.short(v877.XpPerRep) .. " XP per rep)" or "None") .. "  >  " .. (v876 and tostring(v876.Name) .. " ($" .. t8.short(t12.price(v876)) .. ")" or "Maxed")
				end
			},
			{
				label = "Fence",
				fn = function()
					local v878 = t35.fenceNext()

					return t12.slots() .. " slots  >  " .. (v878 and tostring(v878.Slots) .. " slots ($" .. t8.short(v878.Price) .. ")" or "Maxed")
				end
			},
			{
				label = "Last Message",
				fn = function()
					return t35.note or "-"
				end
			}
		}, 1)
		p197:Section("Auto Upgrade")
		t62.autoStand = v729(p197, "Auto Upgrade Pull-up Bar", "AutoStand", v792("autoStand"))
		t62.autoFence = v729(p197, "Auto Upgrade Fence", "AutoFence", v792("autoFence"))
	end
	local function v879(p198)
		p198:Section("Overview")
		v705(v741(p198, "Rewards Status", "Checking..."), {
			{
				label = "Index Rewards Ready",
				fn = function()
					return tostring(#t36.indexKeys())
				end
			},
			{
				label = "Offline Earnings",
				fn = function()
					return t36.offlineReady() and "Ready" or "None"
				end
			},
			{
				label = "Free Animal",
				fn = function()
					return t12.get("FreeAnimalClaimed") == true and "Claimed" or "Not claimed"
				end
			}
		}, 2)
		p198:Section("Auto Claim")
		t62.autoIndex = v729(p198, "Auto Claim Index Rewards", "AutoIndex", v792("autoIndex"))
		t62.autoOffline = v729(p198, "Auto Collect Offline Earnings", "AutoOffline", v792("autoOffline"))
		t62.autoFree = v729(p198, "Auto Claim Free Animal", "AutoFree", v792("autoFree"))
		v737(p198, "Claim Everything Now", function()
			local claims = t2.stats.claims

			t36.index()
			t36.offline()
			t36.free()
			v40("Rewards", "Claimed " .. t2.stats.claims - claims .. " rewards.", "Success")
		end)
	end
	local function v881(p199)
		p199:Section("Overview")
		v705(v741(p199, "Christmas Status", "Checking..."), {
			{
				label = "Advent Calendar",
				fn = function()
					if not t38.open() then
						return "Closed"
					end

					local v882, v883 = t38.canClaim()

					return "Day " .. tostring(v883) .. (v882 and "  |  Ready to claim" or "  |  Claimed today")
				end
			},
			{
				label = "Christmas Pass",
				fn = function()
					if t39.live() then
						return "Week " .. t39.week() .. "  |  " .. t8.short(t39.snowflakes()) .. " Snowflakes  |  " .. #t39.readyTasks() .. " tasks ready"
					end

					return "Not open right now"
				end
			},
			{
				label = "Presents",
				fn = function()
					return t39.freePresents() .. " free  |  " .. t39.presentCost() .. " Snowflakes each"
				end
			},
			{
				label = "Snow Globe",
				fn = function()
					if not t40.open() then
						return "Closed"
					end

					if not t40.eligible() then
						return "Locked (reach the Jungle and play 15 minutes)"
					end

					local v884 = t40.fusion()

					if not v884 then
						local _, v886, v887 = t40.slots()

						return v886 .. " / " .. v887 .. " posters filled" .. (t40.note and "  |  " .. t40.note or "")
					end

					local v888 = v884.Ready and "Fusion ready to reveal"

					if not v888 then
						v888 = "Fusing, ready in " .. v45(v884.Left or 0)
					end

					return v888
				end
			}
		}, 1)
		p199:Section("Advent Calendar")
		t62.autoAdvent = v729(p199, "Auto Claim Advent Calendar", "AutoAdvent", v792("autoAdvent"))
		v737(p199, "Claim Today's Advent Reward", function()
			t2.tried.advent = nil

			if not t38.claim() then
				v40("Advent Calendar", "Nothing to claim today.", "Warning")
			end
		end)
		p199:Section("Christmas Pass")
		t62.autoPassPlaytime = v729(p199, "Auto Claim Pass Playtime Rewards", "AutoPassPlaytime", v792("autoPassPlaytime"))
		t62.autoPassTasks = v729(p199, "Auto Claim Pass Tasks", "AutoPassTasks", v792("autoPassTasks"))
		t62.autoPresents = v729(p199, "Auto Open Presents", "AutoPresents", v792("autoPresents"))
		v729(p199, "Also Spend Snowflakes On Presents", "PresentsWithFlakes", v726("presentsWithFlakes"))
		v733(p199, "Always Keep This Many Snowflakes", "KeepSnowflakes", 0, 5000, 0, 50, v726("keepSnowflakes"))
		v737(p199, "Claim All Pass Rewards Now", function()
			local tried = t2.tried

			t2.tried.passplay = nil
			tried.passtasks = nil

			local v890 = t39.claimPlaytime()
			local v891 = t39.claimTasks()

			v40("Christmas Pass", (v890 or v891) and "Claimed your pass rewards." or "Nothing ready to claim.", (v890 or v891) and "Success" or "Warning")
		end)
		p199:Section("Snowflake Shop")
		p199:Dropdown({
			Title = "Snowflake Shop Items To Buy",
			Values = t39.shopNames(),
			Multi = true,
			AllowNone = true,
			Flag = "PassShopPicks",
			Callback = function(p200)
				t3.passShopPicks = v782(p200)
			end
		})
		t62.autoPassShop = v729(p199, "Auto Buy From Snowflake Shop", "AutoPassShop", v792("autoPassShop"))
		p199:Section("Snow Globe")
		t62.autoGlobe = v729(p199, "Auto Fuse In The Snow Globe", "AutoGlobe", v792("autoGlobe"))
		v729(p199, "Let The Snow Globe Use Overcharged Animals", "GlobeOvercharged", v726("globeOvercharged"))
		v729(p199, "Let The Snow Globe Use Favorite Animals", "GlobeFavorites", v726("globeFavorites"))
		v737(p199, "Fuse Or Reveal Now", function()
			local autoGlobe = t3.autoGlobe

			t3.autoGlobe = true
			t2.tried.globefill = nil
			t41.manual(function()
				local v893 = t40.step()

				v40("Snow Globe", t40.note or v893 and "Done." or "Nothing to do right now.", "Info")
			end)
			task.delay(0.2, function()
				t3.autoGlobe = autoGlobe
			end)
		end)
	end
	local function v894(p201)
		p201:Section("This Session")
		v725(v741(p201, "Session", "Checking..."), t51.session, 1)
		v737(p201, "Reset Session Stats", function()
			t51.snapshot()
			v40("Stats", "Session stats reset.", "Success")
		end)
		p201:Section("Recent Catches")
		v725(v741(p201, "Last 10 Catches", "Checking..."), t51.recent, 2)
	end
	local function v895(p202)
		p202:Section("World")
		v729(p202, "Full Bright", "FullBright", function(p203)
			t3.fullBright = p203
			v674(p203)
		end)
		p202:Section("Screen")
		v729(p202, "On-Screen Info", "Overlay", function(p204)
			t3.overlay = p204
			t64.sync(p204)
		end)
		v731(p202, "Show What The Farm Is Doing Above My Head", "StatusTag", 0.3, t65.step, function(p205)
			if not p205 then
				t65.remove()
			end
		end)
		p202:Section("Catch Alerts")
		v729(p202, "Rare Catch Alerts", "RareAlerts", v726("rareAlerts"))
		p202:Dropdown({
			Title = "Alert From Rarity",
			Values = t12.rarityList(),
			AllowNone = true,
			Flag = "AlertRarity",
			Callback = function(p206)
				t3.alertRarity = v781(p206)
			end
		})
		p202:Section("Camera")
		v731(p202, "Custom FOV", "FovOn", 0.1, t50.fov, function(p207)
			t3.fovOn = p207

			if not p207 then
				t50.fov()
			end
		end)
		v733(p202, "FOV", "FovValue", 30, 120, 90, 1, v726("fov"))
	end
	local function v896()
		if not v32("antiAfk") or not VirtualInputManager then
			return
		end

		pcall(function()
			local ViewportSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(800, 600)

			VirtualInputManager:SendMouseMoveEvent(ViewportSize.X / 2 + math.random(-3, 3), ViewportSize.Y / 2 + math.random(-3, 3), game)
		end)
	end
	local function v898(p208)
		p208:Section("Protection")
		t62.antiAfk = v731(p208, "Anti AFK", "AntiAfk", 45, v896, v726("antiAfk"))
		t62.autoReconnect = v729(p208, "Auto Reconnect On Kick", "AutoReconnect", v726("autoReconnect"))
		p208:Section("Teleport")

		local function v899(p209, p210, p211)
			v737(p208, p209, function()
				if t41.any() then
					v40("Teleport", "Turn off the auto farm features first.", "Warning")

					return
				end

				local v900 = p210()

				if v900 then
					t20.go(v900, p211)

					return
				end

				v40("Teleport", "That place isn't loaded right now.", "Warning")
			end)
		end

		v899("Teleport To Throw Line", t18.line, Vector3.new(0, 3.5, 0))
		v899("Teleport To My Plot", t18.plot)
		v899("Teleport To Pull-up Bar", t18.training, Vector3.new(0, 3.5, 10))
		v899("Teleport To Food Shop", t18.foodShop)
		v899("Teleport To Sell Shop", t18.sell)
		v899("Teleport To Snow Globe", t18.globe, Vector3.new(0, 3.5, 9))
	end
	local function v901()
		if t57.active() then
			v37("HideSweep", 3, t57.sweep)
		else
			v39("HideSweep")
		end
	end
	local function v902(p212)
		p212:Section("Performance")
		v729(p212, "FPS Cap", "FpsCapOn", function(p213)
			t3.fpsCapOn = p213

			local v903 = v701(p213 and (tonumber(t3.fps) or 240) or 0)

			t2.fpsSet = v903 and p213 or t2.fpsSet

			if p213 and not v903 then
				v40("Performance", "Your executor does not support FPS cap.", "Warning")
			end
		end)
		v733(p212, "Max FPS", "FpsValue", 15, 360, 240, 1, function(p214)
			t3.fps = p214

			if t3.fpsCapOn then
				v701(p214)
			end
		end)
		v729(p212, "No Rendering", "NoRender", function(p215)
			RunService:Set3dRenderingEnabled(not p215)
		end)
		v729(p212, "Hide Particles", "NoParticles", function(p216)
			t3.noParticles = p216
			v683(p216)
		end)
		v729(p212, "Low Graphics", "LowGraphics", function(p217)
			t3.lowGraphics = p217
			t49.apply(p217)
		end)
		v729(p212, "Stop Rendering When Roblox Is In The Background", "BgNoRender", function(p218)
			t3.bgNoRender = p218

			if not p218 and t2.bgOff then
				t2.bgOff = false
				RunService:Set3dRenderingEnabled(true)
			end
		end)
		v729(p212, "Hide Map Decorations", "HideDecor", function(p219)
			t57.named("decor", {
				"Biomes",
				"Leaderboards"
			}, p219)
			v901()
		end)
		p212:Section("Other Players")
		v729(p212, "Hide Other Players", "HidePlayers", function(p220)
			t57.players(p220)
			v901()
		end)
	end
	local function v904(p221)
		p221:Section("Discord Webhook")
		p221:Input({
			Title = "Webhook Link",
			Placeholder = "https://discord.com/api/webhooks/...",
			Flag = "WebhookUrl",
			Callback = function(p222)
				t3.webhook = tostring(p222 or "")
			end
		})
		v737(p221, "Send Test Message", function()
			local v905, v906 = v55.send("NEOX HUB Connected", v55.progressText())

			v40("Webhook", v905 and "Test message sent." or v906, v905 and "Success" or "Warning")
		end)
		p221:Section("Send Me A Message When")
		v729(p221, "I Catch A Rare Animal", "HookCatch", v726("hookCatch"))
		p221:Dropdown({
			Title = "Rare Means At Least",
			Values = t12.rarityList(),
			AllowNone = true,
			Flag = "HookCatchMin",
			Callback = function(p223)
				t3.hookCatchMin = v781(p223)
			end
		})
		v729(p221, "I Catch A Mutated Animal", "HookMutated", v726("hookMutated"))
		v729(p221, "I Get An Animal From The Snow Globe", "HookGlobe", v726("hookGlobe"))
		v729(p221, "I Reach A Farm Goal", "HookGoal", v726("hookGoal"))
		v729(p221, "Progress Report", "HookReport", function(p224)
			t3.hookReport = p224
			t54.lastReport = os.clock()
		end)
		v733(p221, "Report Every (Minutes)", "HookEvery", 5, 120, 30, 5, v726("hookEvery"))
	end
	local function v907(p225)
		p225:Section("Overview")
		v725(v741(p225, "Server Info", "Checking..."), t51.server, 1)
		p225:Section("Server")
		v731(p225, "Auto Hop When Ping Is High", "PingHop", 5, t63.step, function(p226)
			t3.pingHop = p226
			t63.since = nil
		end)
		v733(p225, "Max Ping (ms)", "HopPing", 150, 1500, 400, 50, v726("hopPing"))
		v737(p225, "Rejoin", v688)
		v737(p225, "Server Hop", function()
			if not v687(false) then
				v40("Server", "No other server found.", "Warning")
			end
		end)
		v737(p225, "Join Smallest Server", function()
			if not v687(true) then
				v40("Server", "No other server found.", "Warning")
			end
		end)
		p225:Section("Utility")
		v737(p225, "Copy Job Id", function()
			v21:Copy(game.JobId)
		end)
	end
	local function v908(p227, p228)
		local _

		return setmetatable({}, {
			__index = function(p229, p230)
				local v913 = p227[p230]

				if type(v913) ~= "function" then
					return v913
				end

				local function v914(...)
					local ok, result = pcall(v913, p227, select(2, ...))

					if ok then
						return result
					end

					v40("NEOX HUB", p228 .. ": " .. tostring(result), "Error")

					return nil
				end

				return v914
			end
		})
	end
	local function v917(p231, p232, p233, p234)
		local _

		return p231:Tab({
			Title = p232,
			Icon = p233,
			Build = function(p235)
				v775(p232, function()
					p234(v908(p235, p232))
				end)
			end
		})
	end

	local v922 = v743:TabSection({
		Title = "Main"
	})

	v917(v922, "Farm", "target", v794)
	v917(v922, "Animals", "paw-print", v801)
	v917(v922, "Sell", "coins", v829)
	v917(v922, "Shop", "shopping-cart", v856)
	v917(v922, "Upgrades", "circle-arrow-up", v875)
	v917(v922, "Rewards", "gift", v879)
	v917(v922, "Christmas Event", "snowflake", v881)
	v917(v922, "Stats", "trophy", v894)

	local v923 = v743:TabSection({
		Title = "Utility"
	})

	v917(v923, "Visuals", "eye", v895)
	v917(v923, "Player", "user", v898)
	v917(v923, "Performance", "gauge", v902)
	v917(v923, "Webhook", "bell", v904)
	v917(v923, "Server", "server", v907)
	v775("Settings", function()
		local v924 = v743:SettingsTab({
			Server = false
		})

		v924:Section("Keybinds")

		local function v925(p236, p237, p238)
			v924:Keybind({
				Title = p236,
				Flag = p237,
				Callback = function()
					if not t62[p238] then
						pcall(function()
							v743:BuildAllTabs()
						end)
					end

					local v926 = t62[p238]

					if v926 then
						v926:Set(not v926.Value)
					end
				end
			})
		end

		v925("Auto Throw Key", "AutoThrowKey", "autoThrow")
		v925("Auto Train Key", "AutoTrainKey", "autoTrain")
		v924:Keybind({
			Title = "Stop Everything Key",
			Flag = "StopAllKey",
			Callback = function()
				for _, v in ipairs(t60) do
					if type(v) == "table" and v.Value == true and type(v.Set) == "function" then
						pcall(v.Set, v, false)
					end
				end

				t7.stop()
				t19.release()
				v40("NEOX HUB", "Stopped every auto feature.", "Warning")
			end
		})
	end)
end

do
	pcall(function()
		v35(UserInputService.InputBegan, function(p239, p240)
			if p240 then
				return
			end

			local KeyCode = p239.KeyCode

			if KeyCode == Enum.KeyCode.W or KeyCode == Enum.KeyCode.A or KeyCode == Enum.KeyCode.S or KeyCode == Enum.KeyCode.D then
				t7.manualUntil = os.clock() + 4
			end
		end)
	end)
end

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
v35(LocalPlayer.Idled, function()
	if t3.antiAfk then
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
	end
end)
pcall(function()
	v35(GuiService.ErrorMessageChanged, function()
		if t3.autoReconnect then
			task.delay(4, v688)
		end
	end)
end)
pcall(function()
	v35(LocalPlayer.CharacterAdded, function()
		t2.holding = false
	end)
end)

do
	task.spawn(function()
		for i = 1, 60 do
			local Training_Bonus = t8.remote("Training_Bonus")

			if not Training_Bonus or not Training_Bonus:IsA("RemoteEvent") then
				task.wait(1)

				continue
			end

			v35(Training_Bonus.OnClientEvent, t21.onBonus)

			return
		end
	end)
end

task.spawn(function()
	local now = os.clock()

	while t2.alive and not t12.ready() and os.clock() - now < 30 do
		task.wait(0.5)
	end

	t51.snapshot()
end)
v37("Watch", 1.5, t54.step)