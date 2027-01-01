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
local LocalPlayer = Players.LocalPlayer

local function v15()
	local ok, result = pcall(function()
		return getgenv()
	end)
	local _G_ = ok and type(result) == "table" and result or _G

	return _G_
end

local v19 = v15()

if type(v19.NEOX_TEIS_Unload) == "function" then
	pcall(v19.NEOX_TEIS_Unload)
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
	fxHidden = {},
	tried = {},
	startClock = os.clock(),
	start = {},
	tosses = 0,
	perfects = 0,
	framePerfects = 0,
	pets = 0,
	mutated = 0,
	best = nil,
	bestHeight = 0,
	sold = 0,
	soldMoney = 0,
	upgrades = 0,
	trails = 0,
	slots = 0,
	hatched = 0,
	claims = 0,
	bubbles = 0,
	luckyUsed = 0,
	quests = 0,
	fused = 0,
	favorited = 0,
	recent = {},
	byRarity = {}
}
local t3 = {
	autoToss = false,
	timing = nil,
	skipShow = false,
	noCutscene = false,
	useLucky = false,
	cycleMode = nil,
	autoSpecial = false,
	autoNest = false,
	autoLamp = false,
	autoBar = false,
	resetStuck = false,
	hookEgg = false,
	fullPower = false,
	autoTrain = false,
	autoBubble = false,
	cycleTrain = 60,
	cycleTosses = 3,
	stopAtTosses = 0,
	autoEquipBest = false,
	autoHatch = false,
	autoSlots = false,
	autoCollect = false,
	autoSell = false,
	sellRarities = {},
	keepMuts = {},
	keepSize = nil,
	keepTop = 0,
	sellWhenAbove = 0,
	sellWhenFull = false,
	autoUpgrade = false,
	upgradePicks = {},
	autoTrail = false,
	equipBestTrail = false,
	keepMoney = 0,
	autoDaily = false,
	autoGifts = false,
	autoOffline = false,
	autoIndex = false,
	autoForever = false,
	autoQuests = false,
	autoFuse = false,
	fuseRarities = {},
	fuseNoMuts = false,
	autoPresents = false,
	autoXmasTrack = false,
	autoAdvent = false,
	autoFav = false,
	favRarities = {},
	favMuts = false,
	favBig = false,
	autoBoxes = false,
	autoPower = false,
	autoSize = false,
	fullBright = false,
	overlay = false,
	fovOn = false,
	fov = 90,
	noParticles = false,
	lowGraphics = false,
	bgNoRender = false,
	webhook = "",
	hookPet = false,
	hookPetMin = nil,
	hookMutated = false,
	hookBig = false,
	hookBest = false,
	hookFull = false,
	hookReport = false,
	hookEvery = 30,
	pingHop = false,
	hopPing = 400,
	antiAfk = false,
	autoReconnect = false,
	fpsCapOn = false,
	fps = 240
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
local function v36(p4, p5, p6)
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
local function v38(p7)
	t5[p7] = nil
end
local function v39(p8, p9, p10)
	pcall(function()
		v28:Notify(p8, p9, p10 or "Info", 4)
	end)
end
local function v40(p11, p12)
	local v41 = t2.tried[p11]

	if v41 then
		if os.clock() < v41 then
			return true
		end
	end

	if p12 then
		t2.tried[p11] = os.clock() + p12
	end

	return false
end
local function v42(p13)
	return LocalPlayer:GetAttribute(p13)
end
local function v43(p14, p15)
	return tonumber(p14) or p15 or 0
end
local function v44(p16)
	local v45 = math.max(math.floor(p16), 0)
	local v46 = v45 // 3600
	local v47 = v45 % 3600 // 60
	local v48 = v45 % 60

	if v46 > 0 then
		return string.format("%dh %02dm", v46, v47)
	end

	return string.format("%dm %02ds", v47, v48)
end
local function v49()
	local Character = LocalPlayer.Character

	return Character and Character:FindFirstChild("HumanoidRootPart")
end
local function v51(p17)
	local v52 = tonumber(p17) or 0

	if v52 ~= v52 or v52 == math.huge then
		return "0"
	end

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

	while math.abs(v52) >= 1000 and n1 < #t7 do
		v52 /= 1000
		n1 += 1
	end

	if math.abs(v52) >= 1000 then
		return string.format("%.2e", v52)
	end

	if n1 == 1 then
		return tostring(math.floor(v52 + 0.5))
	end

	return string.format("%.2f", v52):gsub("%.?0+$", "") .. t7[n1]
end
local function v55()
	return LocalPlayer.Character
end
local function v56()
	local v57 = v55()

	return v57 and v57:FindFirstChildOfClass("Humanoid")
end
local function v58(p18)
	return Vector3.new(p18.X, 0, p18.Z)
end

local VirtualInputManager

pcall(function()
	VirtualInputManager = game:GetService("VirtualInputManager")
end)

local t8 = {
	"Common",
	"Uncommon",
	"Rare",
	"Epic",
	"Legendary",
	"Mythic",
	"Cosmic",
	"Multiversal",
	"Glitched",
	"Crimson",
	"Divine"
}
local t9 = {
	"Gold",
	"Diamond",
	"Rainbow",
	"Dark Matter",
	"Frozen"
}
local t10 = {
	BIG = 1.3,
	HUGE = 1.8,
	COLOSSAL = 2.4,
	TITANIC = 3.1,
	BEHEMOTH = 3.3
}
local t11 = {
	"BIG",
	"HUGE",
	"COLOSSAL",
	"TITANIC",
	"BEHEMOTH"
}
local t12 = {
	{
		key = "Power",
		name = "Strength"
	},
	{
		key = "Bench",
		name = "Curl Bar"
	},
	{
		key = "Size",
		name = "Size"
	},
	{
		key = "Grip",
		name = "Sticky Hands"
	},
	{
		key = "Boost",
		name = "Cozy Nest"
	},
	{
		key = "Lamp",
		name = "Warm Lamp"
	},
	{
		key = "Luck",
		name = "Lucky Charm"
	}
}
local t13
local t14 = {
	cache = {},
	failedAt = {}
}

do
	local function v67(p19, p20)
		if t14.cache[p19] then
			return t14.cache[p19]
		end

		if t14.failedAt[p19] and os.clock() - t14.failedAt[p19] < 5 then
			return nil
		end

		if not p20 or not p20:IsA("ModuleScript") then
			t14.failedAt[p19] = os.clock()

			return nil
		end

		local ok, result = pcall(require, p20)

		if not ok or result == nil then
			pcall(function()
				local getrenv_ = getrenv and getrenv()

				if getrenv_ then
					if type(getrenv_.require) == "function" then
						local ok2, result2 = pcall(getrenv_.require, p20)

						ok = ok2
						result = result2
					end
				end
			end)
		end

		if ok and result ~= nil then
			t14.cache[p19] = result

			return result
		end

		t14.failedAt[p19] = os.clock()

		return nil
	end

	t14.shared = function(p21)
		local Shared = ReplicatedStorage:FindFirstChild("Shared")

		return v67("s:" .. p21, Shared and Shared:FindFirstChild(p21))
	end
	t14.SIGS = {
		State = {
			"runChanged",
			"dataChanged",
			"afterAvatar"
		},
		Toss = {
			"begin",
			"canStart",
			"replayEnd"
		},
		ThrowMeter = {
			"stopNow",
			"replayStop",
			"isTap"
		},
		Runs = {
			"views",
			"cashout",
			"windup",
			"EggPose"
		},
		Zones = {
			"begin",
			"finish",
			"squeezed",
			"step"
		},
		Reveal = {
			"letterbox",
			"skipFill",
			"unveil",
			"lockIn"
		},
		SkipReveal = { "skip" },
		Suspense = {
			"step",
			"stop",
			"busy",
			"play",
			"world",
			"tierOf"
		},
		Cine = {
			"step",
			"stop",
			"lit",
			"locked",
			"has",
			"clearWords"
		}
	}
	t14.split = nil
	t14.bornAt = os.clock()
	t14.clientInst = function(p22)
		local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
		local TossClient = PlayerScripts and PlayerScripts:FindFirstChild("TossClient")

		return TossClient and TossClient:FindFirstChild(p22)
	end
	t14.matches = function(p23, p24)
		local v76 = t14.SIGS[p23]

		if not v76 then
			return false
		end

		for _, v in ipairs(v76) do
			if rawget(p24, v) == nil then
				return false
			end
		end

		if p23 == "State" and type(rawget(p24, "data")) ~= "table" then
			return false
		end

		if p23 == "SkipReveal" then
			local n2 = 0

			for _ in pairs(p24) do
				n2 += 1
			end

			if n2 ~= 1 then
				return false
			end
		end

		return true
	end
	t14.scan = function(p25, p26)
		if type(getgc) == "function" then
			if t14.SIGS[p25] then
				local ok, result = pcall(getgc, true)

				if not ok or type(result) ~= "table" then
					return nil
				end

				for _, v in ipairs(result) do
					if type(v) == "table" and v ~= p26 then
						local u85 = false

						pcall(function()
							u85 = t14.matches(p25, v)
						end)

						if u85 then
							return v
						end
					end
				end

				return nil
			end
		end

		return nil
	end
	t14.decide = function()
		if t14.split ~= nil then
			return t14.split
		end

		if t14.decideAt and os.clock() - t14.decideAt < 2 then
			return nil
		end

		t14.decideAt = os.clock()

		local v86 = v67("c:StateRaw", t14.clientInst("State"))

		if v86 and type(v86.data) == "table" then
			t14.split = false
			t14.cache["c:State"] = v86

			return false
		end

		local State = t14.scan("State", v86)

		if State then
			t14.split = true
			t14.cache["c:State"] = State

			return true
		end

		if not (os.clock() - t14.bornAt > 25) then
			return nil
		end

		t14.split = false

		if v86 then
			t14.cache["c:State"] = v86
		end

		return false
	end
	t14.client = function(p27)
		local v88 = "c:" .. p27

		if t14.cache[v88] then
			return t14.cache[v88]
		end

		local v89 = t14.decide()

		if v89 == nil then
			return nil
		end

		if t14.cache[v88] then
			return t14.cache[v88]
		end

		if not v89 then
			return v67(v88, t14.clientInst(p27))
		end

		if t14.failedAt[v88] and os.clock() - t14.failedAt[v88] < 5 then
			return nil
		end

		local v90 = t14.scan(p27, nil)

		if v90 then
			t14.cache[v88] = v90

			return v90
		end

		t14.failedAt[v88] = os.clock()

		return nil
	end
end

local function v91(p28, ...)
	if type(p28) ~= "function" then
		return nil
	end

	local ok, result, result2, result3 = pcall(p28, ...)

	if ok then
		return result, result2, result3
	end

	return nil
end
local function v96(...)
	local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local Act = Remotes and Remotes:FindFirstChild("Act")

	if Act then
		if Act:IsA("RemoteEvent") then
			Act:FireServer(...)

			return true
		end
	end

	return false
end
local function v99(p29)
	local Remotes = ReplicatedStorage:FindFirstChild("Remotes")

	return Remotes and Remotes:FindFirstChild(p29)
end
local function v101()
	return t14.shared("Config")
end
local function v102(p30)
	local Fmt = t14.shared("Fmt")
	local v104 = Fmt

	if v104 then
		local v105 = v91
		local mShort = Fmt.mShort

		v104 = v105(mShort, tonumber(p30) or 0)
	end

	return v104 or v51(p30) .. " m"
end

local t15

t15 = {
	data = function()
		local State = t14.client("State")

		return State and type(State.data) == "table" and State.data or nil
	end,
	cash = function()
		local v109 = t15.data()

		return v109 and tonumber(v109.Cash) or 0
	end
}
t15.strength = function()
	local v110 = t15.data()

	return v110 and tonumber(v110.Strength) or 0
end
t15.strengthText = function()
	local v111 = v101()
	local v112 = v111

	if v112 then
		local v113 = v91
		local strengthText = v111.strengthText

		v112 = v113(strengthText, v91(v111.strengthShown, t15.strength()) or 0)
	end

	return v112 or v51(t15.strength())
end
t15.best = function()
	local v115 = t15.data()

	return v115 and tonumber(v115.Best) or 0
end
t15.benching = function()
	return v42("Benching") == true
end
t15.alive = function()
	local v116 = v56()

	return v116 ~= nil and v116.Health > 0 and v49() ~= nil
end
t15.plot = function()
	local Map = workspace:FindFirstChild("Map")
	local Plots = Map and Map:FindFirstChild("Plots")
	local children = Plots and Plots:GetChildren() or {}

	for _, child in ipairs(children) do
		if child:GetAttribute("Owner") == LocalPlayer.UserId then
			return child
		end
	end

	return nil
end
t15.reach = function()
	local v122 = v101()
	local v123 = t15.data()

	if not v122 or not v123 then
		return nil
	end

	local v124 = v91(v122.tossHeight, v123, 1)

	if not v124 then
		return nil
	end

	local v125 = v91(v122.eggIndexForHeight, v124) or 1
	local Eggs = v122.Eggs and v122.Eggs[v125]

	return v124, Eggs and Eggs.name or "?", v125
end
t15.lucky = function()
	local v127 = t15.data()

	return v127 and tonumber(v127.LuckyThrows) or 0
end

local t16 = {
	fire = function(p31, p32)
		local v129 = p31[p32 or "MouseButton1Down"]
		local u130 = false

		if type(getconnections) == "function" then
			pcall(function()
				for _, v in ipairs(getconnections(v129)) do
					pcall(function()
						if v.Function then
							v.Function()
						else
							v:Fire()
						end
					end)
					u130 = true
				end
			end)
		end

		if not u130 and type(firesignal) == "function" then
			u130 = pcall(firesignal, v129)
		end

		return u130
	end,
	gui = function(p33)
		local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

		return PlayerGui and PlayerGui:FindFirstChild(p33)
	end
}
local t17

t17 = {
	pets = function()
		local v135 = t15.data()
		local t18 = {}
		local Bag = v135 and type(v135.Bag) == "table" and v135.Bag or {}

		for _, v in pairs(Bag) do
			if type(v) == "table" and v.t == "pet" and type(v.id) == "number" then
				table.insert(t18, v)
			end
		end

		return t18
	end,
	count = function()
		return #t17.pets()
	end
}

do
	t17.max = function()
		local v140 = v101()

		return v140 and v140.Bag and v140.Bag.PETS or 250
	end
end

t17.full = function()
	return t17.count() >= t17.max()
end
t17.info = function(p34)
	local v141 = v101()
	local v142 = v141 and v91(v141.petDef, p34.e, p34.k)
	local v143 = tonumber(p34.m) or 0
	local s1

	if v143 > 0 then
		local v145 = v141 and v91(v141.isFrozen, v143) == true
		local v146 = v145

		if v146 then
			v146 = tonumber(v91(v141.mutBase, v143))

			if not v146 then
				v146 = v143 - v43(v141 and v141.FROZEN, 100)
			end
		end

		local Mutations = v141 and v141.Mutations and v141.Mutations[v146 or v143]

		if v145 then
			s1 = "Frozen"
		else
			s1 = Mutations and Mutations.name or "Mutated"
		end
	end

	local v148 = tonumber(p34.w)

	v148 = v148 or 1

	local name

	if v141 then
		local v150 = v91(v141.giantClass, v148) or v91(v141.weightClass, v148)

		if v150 and type(v150.name) == "string" and v150.name ~= "" then
			name = v150.name
		end
	end

	local v151 = v141 and v91(v141.itemIncome, t15.data(), p34) or 0

	return {
		name = v142 and (v142.petName or v142.id) or "Pet",
		rarity = v142 and v142.rarity or "Common",
		paid = v142 and v142.paid == true,
		mut = s1,
		size = name,
		weight = v148,
		income = tonumber(v151) or 0,
		fav = p34.f == 1
	}
end
t17.label = function(p35)
	local v152 = t17.info(p35)

	return (v152.mut and v152.mut .. " " or "") .. (v152.size and v152.size .. " " or "") .. v152.name .. " [" .. v152.rarity .. "]"
end

local t19

t19 = {
	manualUntil = 0,
	stop = function()
		local v154 = v56()
		local v155 = v49()

		if v154 then
			if v155 then
				v154:MoveTo(v155.Position)
			end
		end
	end,
	paused = function()
		return os.clock() < t19.manualUntil
	end
}

do
	t19.moveOnce = function(p36, p37, p38, p39)
		local now = os.clock()
		local Position
		local now2 = os.clock()
		local n3 = 0

		while t2.alive and p39() and os.clock() - now < p38 do
			local v160 = v49()
			local v161 = v56()

			if not v161 or not v160 or v161.Health <= 0 then
				return "dead"
			end

			if t19.paused() then
				task.wait(0.2)
				now = os.clock()
				now2 = os.clock()

				continue
			end

			if v58(p36 - v160.Position).Magnitude <= p37 then
				return "ok"
			end

			if v161.Sit then
				v161.Sit = false
				v161.Jump = true
			end

			v161:MoveTo(p36)

			if Position and v58(v160.Position - Position).Magnitude > 0.35 then
				now2 = os.clock()
			end

			Position = v160.Position

			local v162 = os.clock() - now2

			if v162 > 0.6 and os.clock() - n3 > 0.8 then
				v161.Jump = true
				n3 = os.clock()
			end

			if v162 > 1.6 then
				return "stuck"
			end

			task.wait(0.05)
		end

		return p39() and "timeout" or "stopped"
	end
end

t19.path = function(p40, p41)
	local waypoints

	pcall(function()
		local v164 = PathfindingService:CreatePath({
			AgentRadius = 2,
			AgentHeight = 5,
			AgentCanJump = true,
			WaypointSpacing = 4
		})

		v164:ComputeAsync(p40, p41)

		if v164.Status == Enum.PathStatus.Success then
			waypoints = v164:GetWaypoints()
		end
	end)

	return waypoints
end

do
	local function to(p42, p43, p44, p45)
		local v166 = p45 or function()
			return true
		end
		local now = os.clock()
		local n4 = 0

		while t2.alive and v166() and os.clock() - now < p44 and n4 < 5 do
			local v169 = v49()

			if not v169 then
				return false
			end

			if v58(p42 - v169.Position).Magnitude <= p43 then
				t19.stop()

				return true
			end

			n4 += 1

			local v170 = t19.moveOnce(p42, p43, math.min(p44, 8), v166)

			if v170 == "ok" then
				t19.stop()

				return true
			end

			if v170 == "dead" or v170 == "stopped" then
				return false
			end

			local v171 = v49()
			local v172 = v171 and t19.path(v171.Position, p42)

			if not v172 or not (#v172 > 1) then
				continue
			end

			for i = 2, #v172 do
				if not v166() or p44 < os.clock() - now then
					return false
				end

				local v174 = v172[i]

				if v174.Action == Enum.PathWaypointAction.Jump then
					local v175 = v56()

					if v175 then
						v175.Jump = true
					end
				end

				if t19.moveOnce(v174.Position, i == #v172 and p43 or 2, 4, v166) ~= "ok" then
					break
				end
			end
		end

		local v176 = v49()
		local v177 = v176 ~= nil and v58(p42 - v176.Position).Magnitude <= p43

		if v177 then
			t19.stop()
		end

		return v177
	end

	t19.to = to
end

local t20

do
	t20 = {
		phase = "toss",
		phaseAt = os.clock(),
		phaseTosses = 0,
		note = nil,
		busy = false,
		lastErr = nil,
		fails = 0,
		meterSince = nil,
		closedSince = nil,
		asGame = function(p46, ...)
			if type(p46) ~= "function" then
				return nil, "missing"
			end

			local v179 = table.pack(...)
			local u180 = false
			local u181
			local u182

			task.spawn(function()
				local genv = type(getgenv) == "function" and getgenv() or {}
				local setthreadidentity = genv.setthreadidentity or genv.set_thread_identity or genv.setidentity or type(genv.syn) == "table" and genv.syn.set_thread_identity

				if type(setthreadidentity) == "function" then
					pcall(setthreadidentity, 2)
				end

				local ok, result = pcall(p46, table.unpack(v179, 1, v179.n))

				if ok then
					u181 = result
				else
					u182 = tostring(result)
				end

				u180 = true
			end)

			local now = os.clock()

			while not u180 and os.clock() - now < 6 do
				task.wait()
			end

			return u181, u182
		end,
		view = function()
			local Runs = t14.client("Runs")

			return Runs and type(Runs.views) == "table" and Runs.views[LocalPlayer.UserId] or nil
		end,
		run = function()
			local State = t14.client("State")

			return State and State.run or nil
		end,
		flying = function()
			local v190 = t20.run() ~= nil

			return v190 or v42("Tossing") == true
		end
	}
end

t20.why = function()
	local State = t14.client("State")

	if not t15.data() then
		return "Waiting for your data to load"
	end

	if not t15.alive() then
		return "Waiting for your character"
	end

	if State then
		if State.autoSession then
			return "Waiting: the game's own Auto Toss is running, turn it off"
		end
	end

	if State and State.menuOpen then
		return "Waiting: close the game menu that is open"
	end

	if State and State.hatching then
		return "Waiting for a hatch to finish"
	end

	if State and State.windowUp and v91(State.windowUp) then
		return "Waiting: close the game popup that is open"
	end

	if t15.benching() then
		return "Leaving the bench to toss"
	end

	if v42("Tossing") then
		return "Your egg is still flying"
	end

	return "Stand on solid ground so you can toss"
end
t20.canStart = function()
	local Toss = t14.client("Toss")

	return Toss and v91(Toss.canStart) == true
end
t20.power = function()
	local v193 = t15.data()

	if v31("fullPower") and v193 then
		if not ((tonumber(v193.ThrowPower) or 0) == 0 or v40("power", 3)) then
			v96("power", 0)
		end
	end
end
t20.useLucky = function(p47)
	if v31("useLucky") then
		if not (t15.lucky() <= 0) then
			local v194 = t20.run()

			if type(v194) ~= "table" or v194.state ~= "meter" or v194.lucky then
				return false
			end

			v194.lucky = true
			v91(p47.lock)
			t2.luckyUsed += 1

			return true
		end
	end

	return false
end

do
	t20.timeThrow = function()
		local ThrowMeter = t14.client("ThrowMeter")
		local v196 = v101()

		if not ThrowMeter or not v196 then
			return
		end

		local v197 = os.clock() + 2.5

		while t2.alive and os.clock() < v197 and not v91(ThrowMeter.isOpen) do
			task.wait()
		end

		if not v91(ThrowMeter.isOpen) then
			return
		end

		local now = os.clock()
		local v199 = v91(v196.meterHalf) or 1.0858
		local v200 = t3.timing == "Frame Perfect (Highest)"
		local v201 = os.clock() + 6
		local v202 = false

		while t2.alive and os.clock() < v201 do
			if not v91(ThrowMeter.isOpen) then
				return
			end

			local v203 = os.clock() - now

			if not v202 and v203 > 0.15 then
				v202 = true
				t20.useLucky(ThrowMeter)
			end

			if v200 and v199 - 0.006 <= v203 then
				if v203 - v199 < 0.05 and type(ThrowMeter.replayStop) == "function" then
					v91(ThrowMeter.replayStop, v199)
					t2.framePerfects += 1
				else
					v91(ThrowMeter.stopNow)
				end

				t2.perfects += 1

				return
			end

			if not v200 and v199 - 0.012 <= v203 then
				v91(ThrowMeter.stopNow)
				t2.perfects += 1

				return
			end

			RunService.RenderStepped:Wait()
		end
	end
end

t20.once = function()
	local Toss = t14.client("Toss")

	if Toss then
		if not t20.busy then
			t20.busy = true

			local ok, result = pcall(t20.attempt, Toss)

			t20.busy = false

			return ok and result == true
		end
	end

	return false
end
t20.attempt = function(p48)
	t20.power()

	local v207, v208 = t20.asGame(p48.begin, true)
	local v209 = v207 == true

	if v208 then
		t20.lastErr = v208
	end

	if not v209 then
		local v210 = t20.run()
		local ThrowMeter = t14.client("ThrowMeter")

		if type(v210) == "table" and v210.state == "meter" then
			task.wait(0.3)

			if ThrowMeter and v91(ThrowMeter.isOpen) then
				v209 = true
			else
				t20.asGame(p48.replayEnd)
			end
		end
	end

	if v209 then
		t20.fails = 0
	else
		t20.fails += 1
	end

	if v209 then
		local now = os.clock()

		t2.tosses += 1
		t20.phaseTosses += 1
		t20.note = "Tossing"
		t20.timeThrow(now)
	end

	return v209
end
t20.unstick = function()
	local v213 = t20.run()
	local ThrowMeter = t14.client("ThrowMeter")
	local Toss = t14.client("Toss")

	if type(v213) == "table" and v213.state == "thrown" and not v213.confirmed and not v213.auto then
		t20.thrownSince = t20.thrownSince or os.clock()

		if os.clock() - t20.thrownSince > 12 and Toss then
			t20.thrownSince = nil
			t20.asGame(Toss.replayEnd)
			t20.note = "Freed a stuck toss"
		end

		return
	end

	t20.thrownSince = nil

	if type(v213) ~= "table" or v213.state ~= "meter" or t20.busy then
		t20.meterSince = nil
		t20.closedSince = nil

		return
	end

	if ThrowMeter and v91(ThrowMeter.isOpen) then
		t20.closedSince = nil
		t20.meterSince = t20.meterSince or os.clock()

		if os.clock() - t20.meterSince > 2.5 then
			v91(ThrowMeter.stopNow)
			t20.meterSince = os.clock()
		end
	else
		t20.meterSince = nil
		t20.closedSince = t20.closedSince or os.clock()

		if os.clock() - t20.closedSince > 3 then
			if Toss then
				t20.closedSince = nil
				t20.asGame(Toss.replayEnd)
				t20.note = "Freed a stuck toss"
			end
		end
	end
end
t20.skipShow = function()
	if not v31("skipShow") then
		return
	end

	if not v40("skipPatch", 2) then
		t13.patch()
	end

	local v216 = t20.view()
	local state = v216 and v216.state

	if state == "landed" or state == "roll" or state == "reveal" or state == "drop" then
		local SkipReveal = t14.client("SkipReveal")

		if SkipReveal then
			v91(SkipReveal.skip)
		end

		t20.fastReveal()
	end
end
t20.fastReveal = function()
	local v219 = t20.view()
	local state = v219 and v219.state

	if (state == "landed" or state == "roll" or state == "reveal") and not v219.skip then
		local Runs = t14.client("Runs")

		if Runs then
			v91(Runs.skip, LocalPlayer.UserId)
		end
	end
end
t13 = {
	saved = nil,
	root = nil,
	last = 0,
	wrapped = {},
	bound = false,
	wrap = function(p49, p50, p51)
		if type(p49) ~= "table" or type(p49[p50]) ~= "function" then
			return
		end

		t13.wrapped[p49] = t13.wrapped[p49] or {}

		if t13.wrapped[p49][p50] then
			return
		end

		local v222 = p49[p50]

		t13.wrapped[p49][p50] = v222
		p49[p50] = p51(v222)
	end
}

do
	t13.unwrap = function()
		for k, v in pairs(t13.wrapped) do
			for k2, v2 in pairs(v) do
				pcall(function()
					k[k2] = v2
				end)
			end
		end

		table.clear(t13.wrapped)
	end
end

t13.patch = function()
	local Zones = t14.client("Zones")
	local Reveal = t14.client("Reveal")

	t13.wrap(Zones, "step", function(p52)
		local function v229(p53, p54, p55, p56, ...)
			if v31("noCutscene") then
				p54 = 0
			end

			return p52(p53, p54, p55, p56, ...)
		end

		return v229
	end)
	t13.wrap(Reveal, "letterbox", function(p57)
		local function v230(p58, ...)
			if v31("noCutscene") then
				p58 = false
			end

			return p57(p58, ...)
		end

		return v230
	end)

	local function v231(p59)
		local function v232(p60, ...)
			if not v31("noCutscene") and not v31("skipShow") then
				return p59(p60, ...)
			end

			if type(p60) == "function" then
				task.spawn(pcall, p60)
			end
		end

		return v232
	end

	t13.wrap(Reveal, "show", v231)

	local Suspense = t14.client("Suspense")

	t13.wrap(Suspense, "step", function(p61)
		local function v234(...)
			if v31("skipShow") then
				v91(Suspense.stop)

				return true
			end

			return p61(...)
		end

		return v234
	end)

	local Cine = t14.client("Cine")

	t13.wrap(Cine, "step", function(p62)
		local function v236(...)
			if not v31("skipShow") then
				return p62(...)
			end

			v91(Cine.stop)

			return true
		end

		return v236
	end)
	t13.wrap(Suspense, "play", function(p63)
		local function v237(p64, p65, ...)
			if not v31("skipShow") then
				return p63(p64, p65, ...)
			end

			if type(p65) == "function" then
				task.spawn(pcall, p65)
			end

			return false
		end

		return v237
	end)
	t13.wrap(Reveal, "pet", function(p66)
		local function v238(...)
			if v31("noCutscene") then
				return nil
			end

			return p66(...)
		end

		return v238
	end)
end
t13.trigger = function()
	if v42("Tossing") == true or t20.run() ~= nil then
		return true
	end

	local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
	local TossMeter = PlayerGui and PlayerGui:FindFirstChild("TossMeter")

	return TossMeter ~= nil and TossMeter:FindFirstChild("Meter") ~= nil
end
t13.showGui = function()
	if t13.hidGui then
		pcall(function()
			t13.hidGui.Enabled = true
		end)
		t13.hidGui = nil
	end
end
t13.step = function()
	if not v40("cutPatch", 2) then
		t13.patch()
	end

	local v241 = v49()

	if not workspace.CurrentCamera or not v241 then
		return
	end

	local v242 = workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable

	if v242 and not t15.benching() and (t13.sticky or t13.trigger()) then
		t13.sticky = true

		if t13.saved and t13.root then
			workspace.CurrentCamera.CFrame = t13.saved + (v241.Position - t13.root)

			local cState = t14.cache["c:State"]

			workspace.CurrentCamera.FieldOfView = v31("fovOn") and v43(t3.fov, 90) or cState and tonumber(cState.fov) or 70
		end

		local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
		local TossReveal = PlayerGui and PlayerGui:FindFirstChild("TossReveal")

		if TossReveal and TossReveal:IsA("ScreenGui") and TossReveal.Enabled then
			TossReveal.Enabled = false
			t13.hidGui = TossReveal
		end
	else
		if not v242 then
			t13.sticky = false

			local Position = v241.Position

			t13.saved = workspace.CurrentCamera.CFrame
			t13.root = Position
		end

		if not t13.sticky then
			t13.showGui()
		end
	end
end
t13.sync = function(p67)
	if p67 then
		t13.patch()

		if not t13.bound then
			t13.bound = true
			RunService:BindToRenderStep("NeoxNoCutscene", Enum.RenderPriority.Last.Value + 50, function()
				pcall(t13.step)
			end)
		end
	else
		if t13.bound then
			t13.bound = false
			pcall(function()
				RunService:UnbindFromRenderStep("NeoxNoCutscene")
			end)
		end

		t13.sticky = false
		t13.showGui()

		local Reveal = t14.client("Reveal")

		if Reveal then
			v91(Reveal.letterbox, false)
		end
	end
end
t20.goalReached = function()
	local v248 = v43(t3.stopAtTosses, 0)

	return v248 > 0 and t2.tosses >= v248
end

local t21 = {
	note = nil,
	base = function()
		local v250 = t15.plot()
		local Curl = v250 and v250:FindFirstChild("Curl")
		local Base = Curl and Curl:FindFirstChild("Base")

		return Base and Base:IsA("BasePart") and Base or nil
	end,
	leave = function()
		if t15.benching() and not v40("leaveBench", 1.5) then
			v96("bench", false)
		end
	end
}

t21.go = function(p68)
	if t15.benching() then
		return true
	end

	local v253 = t21.base()
	local v254 = v49()

	if not v253 or not v254 then
		t21.note = "Can't find your bench yet"

		return false
	end

	if v58(v253.Position - v254.Position).Magnitude > 3.6 then
		t21.note = "Walking to your bench"

		if not t19.to(v253.Position, 3, 20, p68) then
			t21.note = "Couldn't reach your bench, retrying"

			return false
		end
	end

	local now = os.clock()

	while t2.alive and p68() and os.clock() - now < 1.8 and not t15.benching() do
		task.wait(0.1)
	end

	if not t15.benching() and p68() and not v40("sitBench", 2.5) then
		v96("bench", true)

		local now2 = os.clock()

		while true do
			if t2.alive then
				if os.clock() - now2 < 1.5 and not t15.benching() then
					task.wait(0.1)

					continue
				end

				break
			end

			break
		end
	end

	return t15.benching()
end

local function bubble()
	if not t15.benching() then
		return false
	end

	local CurlHud = t16.gui("CurlHud")
	local children = CurlHud and CurlHud:GetChildren() or {}

	for _, child in ipairs(children) do
		if child.Name ~= "Lift" or not child:IsA("Frame") then
			continue
		end

		local Button = child:FindFirstChild("Button")

		if Button and Button:IsA("GuiButton") and not v40("bubble:" .. tostring(child), 2) and t16.fire(Button) then
			t2.bubbles += 1

			return true
		end
	end

	return false
end

t21.bubble = bubble

local t22

do
	t22 = {
		note = nil,
		reachIdx = function()
			local _, _, v266 = t15.reach()

			return v266
		end,
		smart = function()
			return t3.cycleMode == "When I Can Reach A Better Egg"
		end,
		wants = function()
			local v267 = v31("autoToss")
			local v268 = v31("autoTrain")

			if v267 and t20.goalReached() then
				v267 = false
			end

			if not v267 or not v268 then
				if v267 then
					return "toss"
				end

				if v268 then
					return "train"
				end

				return nil
			end

			local ok = t20.phase ~= "toss"

			if not ok then
				local phaseTosses = t20.phaseTosses

				ok = not (not not (math.max(v43(t3.cycleTosses, 3), 1) <= phaseTosses) and not t20.flying())
			end

			if ok then
				if t20.phase == "train" then
					local v271

					if t22.smart() then
						local v272 = t22.reachIdx()

						v271 = v272 ~= nil and t20.lastEgg ~= nil and v272 > t20.lastEgg
					else
						v271 = os.clock() - t20.phaseAt >= math.max(v43(t3.cycleTrain, 60), 5)
					end

					if v271 then
						local now = os.clock()

						t20.phase = "toss"
						t20.phaseAt = now
						t20.phaseTosses = 0
					end
				end
			else
				local now = os.clock()

				t20.phase = "train"
				t20.phaseAt = now
				t20.lastEgg = t22.reachIdx()
			end

			return t20.phase
		end,
		step = function()
			local v275 = t22.wants()

			if not v275 then
				local v276 = v31("autoToss") and t20.goalReached()

				t22.note = v276 and "Toss goal reached (" .. t2.tosses .. " tosses)" or nil

				return
			end

			if t19.paused() then
				t22.note = "Paused while you move your character"

				return
			end

			if not t15.alive() or not t15.data() then
				t22.note = "Waiting for your character to load"

				return
			end

			if v275 ~= "toss" then
				t20.blockedSince = nil
			end

			if v275 == "toss" then
				if t20.flying() then
					t20.blockedSince = nil
					pcall(t20.unstick)
					t22.note = "Egg in the air  |  Toss " .. t2.tosses

					return
				end

				if t15.benching() then
					t22.note = "Leaving the bench to toss"
					t21.leave()

					return
				end

				if t20.canStart() then
					t20.blockedSince = nil
					t22.note = "Tossing"

					if not t20.once() and t20.lastErr and t20.fails >= 2 then
						t22.note = "Toss error: " .. tostring(t20.lastErr):sub(1, 120)
					end
				else
					t20.blockedSince = t20.blockedSince or os.clock()
					t22.note = t20.why()
				end

				return
			end

			if t20.flying() then
				t22.note = "Waiting for your egg to land before training"

				return
			end

			if not t15.benching() then
				t21.go(function()
					return t22.wants() == "train"
				end)
				t22.note = t21.note or "Getting on the bench"

				return
			end

			if v31("autoToss") and t22.smart() then
				local _, v278 = t15.reach()

				t22.note = "Training until a better egg than " .. tostring(v278 or "your current one") .. " is reachable"
			else
				local v279 = v31("autoToss") and math.max(v43(t3.cycleTrain, 60) - (os.clock() - t20.phaseAt), 0) or nil

				t22.note = "Training strength" .. (v279 and "  |  Tossing in " .. math.ceil(v279) .. "s" or "")
			end
		end
	}
end

local t23

t23 = {
	slots = function()
		local t24 = {}
		local v282 = t15.plot()
		local Slots = v282

		Slots = Slots and v282:FindFirstChild("Slots")

		local v284 = v101()
		local children = Slots and Slots:GetChildren() or {}

		for _, child in ipairs(children) do
			local attribute = child:GetAttribute("Egg")
			local attribute2 = child:GetAttribute("State")
			local v290 = tonumber(string.match(child.Name, "%d+"))

			if v290 and type(attribute) == "number" and attribute2 and not child:GetAttribute("ToBag") and (not v284 or not v284.Eggs or v284.Eggs[attribute]) then
				table.insert(t24, {
					n = v290,
					model = child,
					state = attribute2,
					readyAt = child:GetAttribute("ReadyAt")
				})
			end
		end

		table.sort(t24, function(p69, p70)
			return p69.n < p70.n
		end)

		return t24
	end,
	ready = function()
		local t25 = {}
		local serverTimeNow = workspace:GetServerTimeNow()

		for _, v in ipairs(t23.slots()) do
			if v.state == "egg" then
				if (tonumber(v.readyAt) or math.huge) <= serverTimeNow then
					table.insert(t25, v)
				end
			end
		end

		return t25
	end
}
t23.hatching = function()
	local n5 = 0
	local v296
	local serverTimeNow = workspace:GetServerTimeNow()

	for _, v in ipairs(t23.slots()) do
		if v.state == "egg" then
			n5 += 1

			local v300 = (tonumber(v.readyAt) or serverTimeNow) - serverTimeNow

			if v300 > 0 and (not v296 or v300 < v296) then
				v296 = v300
			end
		end
	end

	return n5, v296
end
t23.hatchReady = function()
	local n6 = 0

	for _, v in ipairs(t23.ready()) do
		if not v40("hatch:" .. v.n, 4) then
			v96("hatch", v.n)
			n6 += 1
			task.wait(0.15)
		end
	end

	t2.hatched += n6

	return n6
end
t23.lines = function()
	local v304 = v101()
	local v305 = t15.data()
	local t26 = {}

	if not v304 or not v305 or type(v305.Eggs) ~= "table" or type(v305.Hatch) ~= "table" then
		return t26
	end

	local n7 = 1
	local v308 = tonumber(v304.LINES) or 38

	for i = n7, v308 do
		local v310 = v305.Eggs[i]

		if type(v310) == "number" and v310 > 0 and v305.Hatch[i] == 0 then
			local v311 = v91(v304.lineItem, v305, i)

			if v311 then
				local v312 = t17.info(v311)

				v312.income = tonumber(v91(v304.lineIncome, v305, i)) or v312.income
				v312.line = i
				table.insert(t26, v312)
			end
		end
	end

	table.sort(t26, function(p71, p72)
		return p71.income > p72.income
	end)

	return t26
end
t23.income = function()
	local n8 = 0

	for _, v in ipairs(t23.lines()) do
		n8 += v.income
	end

	return n8
end
t23.walk = function()
	local v316 = t15.plot()
	local Area = v316 and v316:FindFirstChild("Area")

	if Area then
		return t19.to(Area.Position, 8, 25)
	end

	return false
end

do
	t23.special = function()
		local v318 = t15.plot()
		local attribute = v318 and v318:GetAttribute("MechaEggs")
		local t27 = {}
		local v321 = type(attribute) == "string" and attribute

		v321 = v321 or ""

		for match in string.gmatch(v321, "[^;]+") do
			local v323 = string.split(match, ",")
			local v324 = tonumber(v323[1])

			if v324 and (v323[6] == nil or v323[6] == "") then
				table.insert(t27, v324)
			end
		end

		return t27
	end
end

t23.hatchSpecial = function()
	local n9 = 0

	for _, v in ipairs(t23.special()) do
		if not v40("mecha:" .. v, 5) then
			v96("mechaHatch", v)
			n9 += 1
			task.wait(0.25)
		end
	end

	t2.hatched += n9

	return n9
end
t23.equipBest = function()
	if v40("equipBest", 6) then
		return false
	end

	v96("equipBest")

	return true
end

do
	t23.slotCount = function()
		local v328 = t15.data()
		local v329 = v101()

		return v328 and tonumber(v328.Slots) or v329 and v329.START_SLOTS or 7, v329 and v329.SLOTS or 26
	end
end

t23.nextSlotPrice = function()
	local v330 = v101()
	local v331, v332 = t23.slotCount()

	if v330 and not (v332 <= v331) then
		return v91(v330.slotCost, v331 + 1)
	end

	return nil
end

do
	t23.canSpend = function(p73)
		return p73 ~= nil and t15.cash() - p73 >= v43(t3.keepMoney, 0)
	end
end

t23.buySlot = function()
	local v333 = t23.nextSlotPrice()

	if t23.canSpend(v333) then
		if not v40("unlock", 1.5) then
			v96("unlock")
			t2.slots += 1

			return true
		end
	end

	return false
end

local t28 = {
	set = function(p74)
		local t29 = {}
		local v336 = type(p74) == "table" and p74 or {}

		for k, v in pairs(v336) do
			if type(k) == "number" and type(v) == "string" then
				t29[v] = true
			elseif type(k) == "string" and v == true then
				t29[k] = true
			end
		end

		return t29
	end,
	plan = function()
		local v339 = t17.pets()
		local t30 = {}

		for _, v in ipairs(v339) do
			table.insert(t30, {
				it = v,
				info = t17.info(v)
			})
		end

		table.sort(t30, function(p75, p76)
			return p75.info.income > p76.info.income
		end)

		local v343 = v43(t3.keepTop, 0)
		local keepSize = t3.keepSize and t10[t3.keepSize] or nil
		local sellRarities = t3.sellRarities or {}
		local keepMuts = t3.keepMuts or {}
		local t31 = {}
		local n10 = 0
		local v349 = v101()

		for i, v in ipairs(t30) do
			local info = v.info
			local fav = info.fav or info.paid or i <= v343 or i == 1

			if not fav and next(sellRarities) ~= nil and not sellRarities[info.rarity] then
				fav = true
			end

			if not fav then
				if next(sellRarities) == nil then
					fav = true
				end
			end

			if not fav and info.mut and (keepMuts[info.mut] or keepMuts["Any Mutation"]) then
				fav = true
			end

			if not fav and keepSize then
				if keepSize <= info.weight then
					fav = true
				end
			end

			if not fav then
				table.insert(t31, v.it.id)
				n10 += tonumber(v349 and v91(v349.itemSell, t15.data(), v.it) or 0) or 0
			end
		end

		return t31, n10
	end
}

t28.run = function(p77)
	if v40("sellRun", 2) then
		return 0
	end

	if not p77 and v43(t3.sellWhenAbove, 0) > 0 then
		if t17.count() <= v43(t3.sellWhenAbove, 0) then
			return 0
		end
	end

	local v354, v355 = t28.plan()

	if #v354 == 0 then
		return 0
	end

	v96("sellMany", {
		ids = v354,
		lines = {}
	})
	t2.sold += #v354
	t2.soldMoney += v355

	return #v354, v355
end

local t32

t32 = {
	upgradeRow = function(p78)
		local v357 = v101()
		local v358 = t15.data()
		local Upgrades = v357 and v357.Upgrades and v357.Upgrades[p78]

		if not Upgrades or not v358 then
			return nil
		end

		local v360 = tonumber(v358[p78]) or 0

		if (tonumber(Upgrades.max) or 0) <= v360 then
			return {
				key = p78,
				level = v360,
				maxed = true
			}
		end

		local v361 = v91(Upgrades.cost, v360, v358)

		return {
			key = p78,
			level = v360,
			price = tonumber(v361),
			maxed = false
		}
	end,
	nextUpgrade = function(p79)
		local v362

		for _, v in ipairs(t12) do
			if not p79 or p79[v.name] then
				local v365 = t32.upgradeRow(v.key)

				if v365 and not v365.maxed and v365.price and (not v362 or v365.price < v362.price) then
					v365.name = v.name
					v362 = v365
				end
			end
		end

		return v362
	end,
	buyUpgrade = function(p80)
		local v366 = t32.nextUpgrade(p80)

		if not v366 or not t23.canSpend(v366.price) or v40("upgrade", 0.6) then
			return nil
		end

		v96("upgrade", v366.key)
		t2.upgrades += 1

		return v366
	end
}
t32.trails = function()
	local Trails = t14.shared("Trails")

	return Trails and type(Trails.List) == "table" and Trails.List or {}
end
t32.owns = function(p81)
	local Trails = t14.shared("Trails")
	local v369 = t15.data()

	return Trails and v369 and v91(Trails.owns, v369, p81) == true
end

do
	t32.bestOwnedTrail = function()
		local v370

		for _, v in ipairs(t32.trails()) do
			if t32.owns(v.id) then
				if v370 then
					local v373 = tonumber(v.mult) or 0

					if not ((tonumber(v370.mult) or 0) < v373) then
						continue
					end
				end

				v370 = v
			end
		end

		return v370
	end
end

do
	t32.nextTrail = function()
		local v374 = t32.bestOwnedTrail()
		local v375 = v374 and tonumber(v374.mult)

		v375 = v375 or 0

		for _, v in ipairs(t32.trails()) do
			local v378 = tonumber(v.cost)

			if v378 and v378 > 0 and not v.secret then
				if not (v375 < (tonumber(v.mult) or 0)) or t32.owns(v.id) then
					continue
				end

				return v
			end
		end

		return nil
	end
end

do
	t32.buyTrail = function()
		local v379 = t32.nextTrail()

		if v379 and t23.canSpend(tonumber(v379.cost)) then
			if not v40("trail", 1.5) then
				v96("trail", {
					id = v379.id
				})
				t2.trails += 1

				return v379
			end
		end

		return nil
	end
end

t32.equipTrail = function()
	local v380 = t15.data()
	local v381 = t32.bestOwnedTrail()

	if v381 then
		if v380 and v380.Trail ~= v381.id and not v40("equipTrail", 4) then
			v96("trail", {
				id = v381.id
			})

			return true
		end
	end

	return false
end

local t33 = {
	now = function()
		return workspace:GetServerTimeNow()
	end
}

do
	t33.daily = function()
		local Daily = t14.shared("Daily")
		local v384 = t15.data()

		if not Daily or not v384 then
			return false
		end

		local v385 = v91
		local state = Daily.state
		local _, v388 = v385(state, v384, math.floor(t33.now()), v91(Daily.tzOf, v384, 0) or 0)

		if not v388 or v40("daily", 20) then
			return false
		end

		v96("daily")
		t2.claims += 1

		return true
	end
end

t33.gifts = function()
	local PlayGifts = t14.shared("PlayGifts")
	local GiftT0 = v42("GiftT0")

	if not PlayGifts or type(GiftT0) ~= "number" then
		return false
	end

	local v391 = v91(PlayGifts.ready, math.max(t33.now() - GiftT0, 0), tonumber(v42("GiftGot")) or 0)

	if type(v391) == "table" then
		if #v391 > 0 and not v40("gifts", 10) then
			v96("playGift", "all")
			t2.claims += #v391

			return true
		end
	end

	return false
end

do
	t33.offline = function()
		local v392 = t15.data()

		if v392 then
			if (tonumber(v392.Offline) or 0) > 0 and not v40("offline", 30) then
				v96("offline", "claim")
				t2.claims += 1

				return true
			end
		end

		return false
	end
end

t33.index = function()
	local v393 = v101()
	local v394 = t15.data()

	if v393 and v394 then
		if (tonumber(v91(v393.indexWaiting, v394)) or 0) > 0 and not v40("index", 10) then
			v96("indexClaim", "all")
			t2.claims += 1

			return true
		end
	end

	return false
end

do
	t33.forever = function()
		local Forever = t14.shared("Forever")
		local v396 = t15.data()

		if Forever and v396 and not (v91(Forever.claimable, v396.Forever, t33.now()) ~= true or v40("forever", 15)) then
			v96("forever", "claim")
			t2.claims += 1

			return true
		end

		return false
	end
end

t33.redeem = function(p82)
	local v397 = tostring(p82 or ""):gsub("^%s+", ""):gsub("%s+$", "")

	if v397 == "" then
		return false
	end

	v96("code", string.upper(v397))

	return true
end

do
	t33.quests = function()
		local Quests = t14.shared("Quests")
		local v399 = t15.data()
		local DailyQuest = v399 and v399.DailyQuest

		if not Quests or type(DailyQuest) ~= "table" or type(DailyQuest.Ids) ~= "table" then
			return 0
		end

		if Quests.V ~= nil and DailyQuest.V ~= Quests.V then
			return 0
		end

		local n11 = 0
		local n12 = 1
		local v403 = tonumber(Quests.SLOTS) or 3

		for i = n12, v403 do
			if not (v91(Quests.canClaim, DailyQuest, i) ~= true or v40("quest:" .. tostring(DailyQuest.On) .. ":" .. i, 10)) then
				v96("dailyQuest", {
					cmd = "claim",
					i = i,
					on = DailyQuest.On,
					id = DailyQuest.Ids[i]
				})
				n11 += 1
				task.wait(0.3)
			end
		end

		t2.claims += n11
		t2.quests += n11

		return n11
	end
end

do
	t33.questText = function()
		local Quests = t14.shared("Quests")
		local v406 = t15.data()
		local DailyQuest = v406 and v406.DailyQuest

		if not Quests or type(DailyQuest) ~= "table" or type(DailyQuest.Ids) ~= "table" then
			return "Waiting for quest data"
		end

		local n13 = 0
		local n14 = 0
		local v410 = tonumber(Quests.SLOTS) or 3

		for i = 1, v410 do
			if type(DailyQuest.Claimed) == "table" and DailyQuest.Claimed[i] == true then
				n14 += 1
			elseif v91(Quests.canClaim, DailyQuest, i) == true then
				n13 += 1
			end
		end

		return n14 .. " / " .. v410 .. " claimed  |  " .. n13 .. " ready"
	end
end

local t34

do
	t34 = {
		note = "Idle",
		groups = function()
			local v413 = v101()
			local v414 = t15.data()

			if not v413 or not v414 then
				return {}
			end

			local fuseRarities = t3.fuseRarities or {}
			local t35 = {}

			for _, v in ipairs(t17.pets()) do
				local v419 = v.f ~= 1 and v91(v413.fuseRefusal, v) == nil

				if v419 and v31("fuseNoMuts") then
					local v420 = tonumber(v.m)

					if (v420 or 0) > 0 then
						v419 = false
					end
				end

				if v419 and next(fuseRarities) ~= nil then
					v419 = fuseRarities[t17.info(v).rarity] == true
				end

				if v419 then
					local v421 = tostring(v.e) .. "/" .. tostring(v.k)

					t35[v421] = t35[v421] or {}
					table.insert(t35[v421], v)
				end
			end

			local t36 = {}

			for _, v in pairs(t35) do
				if (v413.Fuse and v413.Fuse.INPUT or 3) <= #v then
					table.sort(v, function(p83, p84)
						return (tonumber(p83.w) or 1) < (tonumber(p84.w) or 1)
					end)
					table.insert(t36, v)
				end
			end

			return t36
		end,
		price = function(p85)
			local v425 = v101()
			local v426 = t15.data()

			if v425 and v426 then
				return tonumber(v91(v425.fusePrice, p85, v91(v425.incomeMult, v426.Boost, v426.Rebirth) or 1, v426))
			end

			return nil
		end
	}
end

t34.next = function()
	local v427 = v101()
	local INPUT = v427 and v427.Fuse and v427.Fuse.INPUT or 3
	local t37

	for _, v in ipairs(t34.groups()) do
		local t38 = {}

		for i = 1, INPUT do
			t38[i] = v[i]
		end

		local v434 = t34.price(t38)

		if v434 and (not t37 or v434 < t37.price) then
			t37 = {
				pets = t38,
				price = v434
			}
		end
	end

	return t37
end

do
	t34.once = function()
		if t20.flying() then
			t34.note = "Waiting for your egg to land"

			return false
		end

		local v435 = t34.next()

		if not v435 then
			t34.note = "No 3 of the same pet to fuse"

			return false
		end

		if not t23.canSpend(v435.price) then
			t34.note = "Saving up $" .. v51(v435.price) .. " to fuse " .. t17.info(v435.pets[1]).name

			return false
		end

		if v40("fuse", 3) then
			return false
		end

		local t39 = {}

		for _, pet in ipairs(v435.pets) do
			table.insert(t39, pet.id)
		end

		v96("fuse", t39)
		t2.fused += 1
		t34.note = "Fused 3x " .. t17.info(v435.pets[1]).name .. " for $" .. v51(v435.price)

		return true
	end
end

local t40

t40 = {
	note = "Idle",
	wants = function(p86)
		local v440 = t17.info(p86)

		if (t3.favRarities or {})[v440.rarity] then
			return true
		end

		if v31("favMuts") and v440.mut then
			return true
		end

		if v31("favBig") and v440.size then
			if t10.HUGE <= (t10[v440.size] or 0) then
				return true
			end
		end

		return false
	end,
	step = function()
		local n15 = 0

		for _, v in ipairs(t17.pets()) do
			if n15 >= 10 then
				break
			end

			if v.f ~= 1 then
				if t40.wants(v) and not v40("fav:" .. tostring(v.id), 30) then
					v96("favorite", {
						id = v.id
					})
					n15 += 1
					t2.favorited += 1
					task.wait(0.25)
				end
			end
		end

		if n15 > 0 then
			t40.note = "Favorited " .. n15 .. " pets"
		end

		return n15
	end
}

local t41

t41 = {
	caught = 0,
	bound = false,
	note = "Idle",
	boxes = 0,
	winter = function()
		local WinterPass = t14.shared("WinterPass")
		local v446 = t15.data()
		local Advent = t14.shared("Advent")

		if not WinterPass or not v446 then
			return nil
		end

		local v448 = Advent and v91(Advent.now) or t33.now()
		local Winter = v446.Winter

		if type(Winter) ~= "table" or Winter.S ~= WinterPass.SEASON then
			Winter = v91(WinterPass.fresh, v448)
		end

		return WinterPass, v446, v91(WinterPass.view, Winter, v448) or Winter, v448
	end,
	boxText = function()
		local v450, v451, v452, v453 = t41.winter()

		if not v450 then
			return "Waiting for data"
		end

		if not v91(v450.counting, v453) or not v91(v450.shopOn, v453) then
			return "Closed right now"
		end

		local v454 = tonumber(v91(v450.walletOf, v451.Winter, v451.Xmas, v453)) or 0

		return (tonumber(v91(v450.boxesLeft, v452)) or 0) .. " left today  |  wallet " .. v51(v454) .. "  |  opened " .. t41.boxes .. " this session"
	end,
	openBoxes = function()
		local v455, v456, v457, v458 = t41.winter()

		if not v455 then
			return 0
		end

		local v459 = v101()

		if v459 and v91(v459.teaching, v456) == true then
			return 0
		end

		if not v91(v455.counting, v458) or not v91(v455.shopOn, v458) or v40("winterBox", 4) then
			return 0
		end

		pcall(t41.track)

		local v460 = tonumber(v91(v455.walletOf, v456.Winter, v456.Xmas, v458)) or 0
		local v461 = tonumber(v91(v455.boxesLeft, v457)) or 0
		local v462 = type(v455.PRESENT_OPENS) == "table" and table.clone(v455.PRESENT_OPENS) or { 1 }

		table.sort(v462, function(p87, p88)
			return p87 > p88
		end)

		for _, v in ipairs(v462) do
			local v465, v466 = v91(v455.presentPrice, v457, v)
			local v467 = tonumber(v466) or 0

			if v465 and v - v467 <= v461 and v465 <= v460 then
				v96("winter", {
					cmd = "present",
					n = v
				})
				t41.boxes += v

				return v
			end
		end

		return 0
	end,
	catch = function(p89)
		local v468 = tonumber(p89.at)
		local plan = p89.presents.plan
		local v470 = tonumber(p89.presents.life) or 1.8

		if not v468 then
			return
		end

		for i, v in ipairs(plan) do
			local v473 = v468 + (tonumber(v) or 0)

			task.spawn(function()
				local v474 = v473 - workspace:GetServerTimeNow() + 0.12

				if v474 > 0 then
					task.wait(v474)
				end

				if t2.alive and v31("autoPresents") then
					if not (v473 + v470 - 0.35 < workspace:GetServerTimeNow()) then
						v96("present", p89.id, i)
						t41.caught += 1

						return
					end
				end
			end)
		end
	end
}

do
	t41.hook = function()
		if t41.bound then
			return
		end

		local Note = v99("Note")

		if not Note or not Note:IsA("RemoteEvent") then
			return
		end

		t41.bound = true
		v34(Note.OnClientEvent, function(p90, p91)
			if p90 == "tossed" and v31("autoPresents") then
				if type(p91) == "table" and type(p91.presents) == "table" and type(p91.presents.plan) == "table" then
					t41.catch(p91)
				end
			end
		end)
	end
end

do
	t41.presents = function()
		local v476 = t15.data()
		local Xmas = v476 and v476.Xmas

		return type(Xmas) == "table" and (tonumber(Xmas.Presents) or 0) or 0
	end
end

t41.track = function()
	local Presents = t14.shared("Presents")
	local v479 = t15.data()

	if not Presents or not v479 or type(Presents.TRACK) ~= "table" then
		return 0
	end

	local n16 = 0

	for i = 1, #Presents.TRACK do
		if not (v91(Presents.claimable, v479, i, t33.now()) ~= true or v40("xmas:" .. i, 6)) then
			v96("xmasClaim", i)
			n16 += 1
			task.wait(0.35)
		end
	end

	t2.claims += n16

	return n16
end
t41.nextTrack = function()
	local Presents = t14.shared("Presents")
	local v483 = t15.data()

	if not Presents or not v483 or type(Presents.TRACK) ~= "table" then
		return nil
	end

	local v484 = v91(Presents.reconcile, v483.Xmas)
	local Claimed = type(v484) == "table" and type(v484.Claimed) == "table" and v484.Claimed or {}

	for i, v in ipairs(Presents.TRACK) do
		if not table.find(Claimed, i) then
			return i, tonumber(v.at) or 0, #Presents.TRACK
		end
	end

	return nil, nil, #Presents.TRACK
end

do
	t41.advent = function()
		local Advent = t14.shared("Advent")
		local v489 = t15.data()

		if not Advent or not v489 then
			return false
		end

		local v490 = v101()

		if v490 and v91(v490.teaching, v489) == true then
			return false
		end

		local v491 = v91(Advent.now) or t33.now()
		local v492 = v91(Advent.tzOf, v489, 0) or 0
		local v493 = v91(Advent.today, v491, v492)

		if v493 and v91(Advent.state, v489, v493, v491, v492) == "ready" then
			if not v40("advent", 20) then
				v96("advent")
				t2.claims += 1

				return true
			end
		end

		return false
	end
end

t41.adventText = function()
	local Advent = t14.shared("Advent")
	local v495 = t15.data()

	if not Advent or not v495 then
		return "Waiting for data"
	end

	local v496 = v91(Advent.now) or t33.now()
	local v497 = v91(Advent.tzOf, v495, 0) or 0
	local v498 = v91(Advent.today, v496, v497)

	if not v498 then
		return "Not running right now"
	end

	local v499 = v91(Advent.state, v495, v498, v496, v497)
	local v500 = v499 == "opened" and "Opened"

	if not v500 then
		v500 = v499 == "ready" and "Ready to open"

		if not v500 then
			v500 = tostring(v499 or "?")
		end
	end

	return "Day " .. v498 .. ": " .. v500
end

local t42

t42 = {
	saved = nil,
	apply = function(p92)
		if p92 and not t42.saved then
			t42.saved = {
				shadows = Lighting.GlobalShadows
			}
			pcall(function()
				t42.saved.quality = settings().Rendering.QualityLevel
				settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
			end)
			Lighting.GlobalShadows = false
		elseif not p92 and t42.saved then
			local saved = t42.saved

			t42.saved = nil
			Lighting.GlobalShadows = saved.shadows
			pcall(function()
				if saved.quality then
					settings().Rendering.QualityLevel = saved.quality
				end
			end)
		end
	end
}

local t43

t43 = {
	fovSaved = nil,
	fov = function()
		if not workspace.CurrentCamera or t20.flying() or t15.benching() then
			return
		end

		if v31("fovOn") then
			t43.fovSaved = t43.fovSaved or workspace.CurrentCamera.FieldOfView
			workspace.CurrentCamera.FieldOfView = v43(t3.fov, 90)
		elseif t43.fovSaved then
			workspace.CurrentCamera.FieldOfView = t43.fovSaved
			t43.fovSaved = nil
		end
	end
}

local t44 = {
	snapshot = function()
		t2.start = {
			cash = t15.cash(),
			strength = t15.strength(),
			best = t15.best()
		}
		t2.startClock = os.clock()
		t2.tosses = 0
		t2.perfects = 0
		t2.framePerfects = 0
		t2.pets = 0
		t2.mutated = 0
		t2.best = nil
		t2.sold = 0
		t2.soldMoney = 0
		t2.upgrades = 0
		t2.trails = 0
		t2.slots = 0
		t2.hatched = 0
		t2.claims = 0
		t2.bubbles = 0
		t2.luckyUsed = 0
		t2.recent = {}
		t2.byRarity = {}
		t20.phaseTosses = 0
	end,
	perHour = function(p93)
		return p93 / math.max((os.clock() - t2.startClock) / 3600, 0.00027777777777777778)
	end
}

do
	t44.session = function()
		local v505 = t15.cash() - v43(t2.start.cash, t15.cash())
		local v506 = t15.strength() - v43(t2.start.strength, t15.strength())
		local best = t2.best
		local v509 = "Time Played: " .. v44(os.clock() - t2.startClock)
		local v510 = "Cash Earned: $" .. v51(v505) .. "  |  $" .. v51(t44.perHour(v505)) .. " per hour"
		local v511 = "Strength Gained: " .. v51(v506) .. "  |  " .. v51(t44.perHour(v506)) .. " per hour"
		local v512 = "Tosses: " .. t2.tosses .. "  |  " .. v51(t44.perHour(t2.tosses)) .. " per hour"
		local v513 = "Perfect Tosses: " .. t2.perfects .. "  |  Frame Perfect: " .. t2.framePerfects
		local v514 = "Pets Got: " .. t2.pets .. "  |  Mutated: " .. t2.mutated
		local text = best and best.text or "None yet"
		local v516 = "Best Height Ever: " .. v102(t15.best())
		local v517 = "Pets Sold: " .. t2.sold .. "  |  $" .. v51(t2.soldMoney)
		local v518 = "Upgrades Bought: " .. t2.upgrades .. "  |  Trails Bought: " .. t2.trails .. "  |  Pen Slots Bought: " .. t2.slots
		local v519 = "Eggs Hatched: " .. t2.hatched .. "  |  2x Boosts Hit: " .. t2.bubbles
		local v520 = "Lucky Tosses Used: " .. t2.luckyUsed
		local v521 = "Rewards Claimed: " .. t2.claims
		local t45 = {
			v509,
			v510,
			v511,
			v512,
			v513,
			v514,
			"Best Pet: " .. text,
			v516,
			v517,
			v518,
			v519,
			v520,
			v521
		}

		return table.concat(t45, "\n")
	end
end

t44.rarities = function()
	local t46 = {}

	for _, v in ipairs(t8) do
		local v525 = t2.byRarity[v]

		if v525 and v525 > 0 then
			table.insert(t46, v .. ": " .. v525)
		end
	end

	if #t46 == 0 then
		return "No pets yet this session."
	end

	return table.concat(t46, "\n")
end
t44.recent = function()
	if #t2.recent == 0 then
		return "No pets yet this session."
	end

	return table.concat(t2.recent, "\n")
end
t44.server = function()
	local n17 = 0

	pcall(function()
		n17 = math.floor(LocalPlayer:GetNetworkPing() * 1000 + 0.5)
	end)

	local t47 = {
		"Players: " .. #Players:GetPlayers() .. " / " .. Players.MaxPlayers,
		"Ping: " .. n17 .. " ms",
		"Server Age: " .. v44(workspace.DistributedGameTime),
		"Your Session: " .. v44(os.clock() - t2.startClock)
	}

	return table.concat(t47, "\n")
end

local t48

t48 = {
	request = function()
		return type(request) == "function" and request or type(http_request) == "function" and http_request or type(syn) == "table" and syn.request or nil
	end,
	send = function(p94, p95, p96)
		local v529 = tostring(t3.webhook or "")

		if not v529:match("^https://") then
			return false, "Paste your Discord webhook link first."
		end

		local v530 = t48.request()

		if not v530 then
			return false, "Your executor can't send webhooks."
		end

		local ok, result = pcall(v530, {
			Url = v529,
			Method = "POST",
			Headers = {
				["Content-Type"] = "application/json"
			},
			Body = HttpService:JSONEncode({
				embeds = { {
					title = p94,
					description = p95,
					color = p96 or 9133302,
					footer = {
						text = "NEOX HUB | Throw An Egg Into Space"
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

do
	t48.progressText = function()
		return "**Player:** " .. tostring(LocalPlayer.DisplayName) .. "\n**Cash:** $" .. v51(t15.cash()) .. "\n**Strength:** " .. t15.strengthText() .. "\n" .. t44.session():gsub("([^\n]+): ", "**%1:** ")
	end
end

local t49 = {
	lastReport = os.clock(),
	lastBest = nil,
	wasFull = false,
	lastEgg = nil,
	pet = function(p97, p98, p99, p100)
		if v101() then
			if not ((tonumber(p98) or 0) <= 0) then
				local v534 = t17.info({
					e = p97,
					k = p98,
					m = p99,
					w = p100
				})

				t2.pets += 1

				if v534.mut then
					t2.mutated += 1
				end

				t2.byRarity[v534.rarity] = (t2.byRarity[v534.rarity] or 0) + 1

				local v535 = (v534.mut and v534.mut .. " " or "") .. (v534.size and v534.size .. " " or "") .. v534.name
				local v536 = table.find(t8, v534.rarity) or 1
				local v537 = v536 * 1000000 + v534.weight * 10 + (v534.mut and 100000 or 0)

				if not t2.best or t2.best.worth < v537 then
					t2.best = {
						worth = v537,
						text = v535 .. " [" .. v534.rarity .. "]"
					}
				end

				table.insert(t2.recent, 1, os.date("%H:%M") .. "  " .. v535 .. " [" .. v534.rarity .. "]")

				while #t2.recent > 10 do
					table.remove(t2.recent)
				end

				local v538 = false

				if v31("hookPet") then
					if (table.find(t8, t3.hookPetMin or "") or 1) <= v536 then
						v538 = true
					end
				end

				if v31("hookMutated") and v534.mut then
					v538 = true
				end

				if v31("hookBig") and v534.size and t10[v534.size] and t10.HUGE <= t10[v534.size] then
					v538 = true
				end

				if v538 then
					task.spawn(t48.send, "You Got " .. v535, "**Pet:** " .. v534.name .. "\n**Rarity:** " .. v534.rarity .. "\n**Size:** " .. (v534.size or "Normal") .. "\n**Mutation:** " .. (v534.mut or "None"), v534.mut and 16096779 or 2278750)
				end

				return
			end
		end
	end
}

t49.opened = function(p101, p102)
	if p101 ~= "opened" or type(p102) ~= "table" then
		return
	end

	t49.pet(p102.egg, p102.kind, p102.mut, p102.weight)

	if v31("autoEquipBest") then
		task.delay(2.5, function()
			if not v40("equipAfterPet", 6) then
				t2.tried.equipBest = nil
				t23.equipBest()
			end
		end)
	end

	if type(p102.extra) == "table" then
		for _, v in ipairs(p102.extra) do
			if type(v) == "table" then
				t49.pet(p102.egg, v.kind, v.mut, v.weight)
			end
		end
	end
end
t49.flyingSince = nil

do
	t49.stuck = function()
		if not v31("resetStuck") then
			t49.flyingSince = nil

			return
		end

		local v541 = v56()

		if not v541 or v541.Health <= 0 then
			return
		end

		if t20.flying() then
			t49.flyingSince = t49.flyingSince or os.clock()
		else
			t49.flyingSince = nil
		end

		local s2

		if t49.flyingSince and os.clock() - t49.flyingSince > 150 then
			s2 = "your toss never finished"
		elseif t20.blockedSince and os.clock() - t20.blockedSince > 45 and not t19.paused() then
			s2 = "the game would not let you toss"
		end

		if s2 and not v40("resetStuck", 60) then
			t49.flyingSince = nil
			t20.blockedSince = nil
			v39("Fixing Stuck Farm", "Respawning because " .. s2 .. ".", "Warning")
			v541.Health = 0
		end
	end
end

t49.step = function()
	pcall(t49.stuck)

	local v543 = t15.best()

	if t15.data() then
		if t49.lastBest and t49.lastBest < v543 then
			v39("New Best Height", "You reached " .. v102(v543) .. "!", "Success")

			if v31("hookBest") then
				task.spawn(t48.send, "New Best Height", "**Height:** " .. v102(v543) .. "\n**Strength:** " .. t15.strengthText(), 3900150)
			end
		end

		t49.lastBest = v543
	end

	local _, v545, v546 = t15.reach()

	if v546 then
		if t49.lastEgg and t49.lastEgg < v546 then
			v39("New Egg Reachable", "A perfect toss now reaches the " .. tostring(v545) .. "!", "Success")

			if v31("hookEgg") then
				task.spawn(t48.send, "New Egg Reachable", "**Egg:** " .. tostring(v545) .. "\n**Strength:** " .. t15.strengthText(), 2278750)
			end
		end

		t49.lastEgg = v546
	end

	local wasFull = t15.data() ~= nil and t17.full()

	if wasFull and not t49.wasFull then
		if v31("hookFull") then
			task.spawn(t48.send, "Backpack Full", "Your backpack is full (" .. t17.count() .. " / " .. t17.max() .. " pets).", 15680580)
		end

		if not v31("autoSell") then
			v39("Backpack Full", "Your backpack is full. Turn on Auto Sell in the Sell tab or the game will sell new pets for you.", "Warning")
		end
	end

	t49.wasFull = wasFull

	if v31("hookReport") then
		local v548 = os.clock() - t49.lastReport

		if v43(t3.hookEvery, 30) * 60 <= v548 then
			t49.lastReport = os.clock()
			task.spawn(t48.send, "NEOX HUB Progress Report", t48.progressText())
		end
	end
end

local t50

do
	local t51 = {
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

	t50 = {
		groups = {},
		saved = {},
		refs = {},
		kind = function(p103)
			if p103:IsA("BasePart") then
				return "part"
			end

			if p103:IsA("Decal") then
				return "decal"
			end

			for _, v in ipairs(t51) do
				if p103:IsA(v) then
					return "fx"
				end
			end

			return nil
		end,
		apply = function(p104, p105)
			pcall(function()
				if p105 ~= "part" then
					if p105 ~= "decal" then
						if p104.Enabled then
							p104.Enabled = false
						end
					elseif p104.Transparency ~= 1 then
						p104.Transparency = 1
					end
				elseif p104.LocalTransparencyModifier ~= 1 then
					p104.LocalTransparencyModifier = 1
				end
			end)
		end
	}
end

do
	t50.group = function(p106)
		local v553 = t50.groups[p106]

		if not v553 then
			v553 = {
				mine = {},
				conns = {},
				roots = {},
				on = false
			}
			t50.groups[p106] = v553
		end

		return v553
	end
end

t50.one = function(p107, p108)
	if p107.mine[p108] then
		return
	end

	local v554 = t50.kind(p108)

	if not v554 then
		return
	end

	p107.mine[p108] = true

	local v555 = t50.refs[p108] or 0

	if v555 == 0 then
		local ok, result = pcall(function()
			if v554 == "part" then
				return p108.LocalTransparencyModifier
			end

			if v554 == "decal" then
				return p108.Transparency
			end

			return p108.Enabled
		end)

		t50.saved[p108] = {
			kind = v554,
			value = ok and result or nil
		}
	end

	t50.refs[p108] = v555 + 1
	t50.apply(p108, v554)
end
t50.root = function(p109, p110)
	if not p109.on or p109.roots[p110] then
		return
	end

	p109.roots[p110] = true
	t50.one(p109, p110)

	local n18 = 0

	for _, descendant in ipairs(p110:GetDescendants()) do
		if not p109.on then
			return
		end

		t50.one(p109, descendant)
		n18 += 1

		if n18 % 600 == 0 then
			task.wait()
		end
	end

	table.insert(p109.conns, p110.DescendantAdded:Connect(function(descendant)
		if p109.on then
			if p109.roots[p110] then
				task.defer(t50.one, p109, descendant)
			end
		end
	end))
end
t50.folder = function(p111, p112, p113)
	if not p112 then
		return
	end

	for _, child in ipairs(p112:GetChildren()) do
		if p113(child) then
			task.spawn(t50.root, p111, child)
		end
	end

	table.insert(p111.conns, p112.ChildAdded:Connect(function(child)
		task.wait(0.1)

		if p111.on then
			if p113(child) then
				t50.root(p111, child)
			end
		end
	end))
end
t50.restore = function(p114)
	p114.on = false

	for _, conn in ipairs(p114.conns) do
		pcall(function()
			conn:Disconnect()
		end)
	end

	table.clear(p114.conns)

	for k in pairs(p114.mine) do
		local v566 = (t50.refs[k] or 1) - 1

		if v566 <= 0 then
			t50.refs[k] = nil

			local v567 = t50.saved[k]

			t50.saved[k] = nil

			if v567 and v567.value ~= nil then
				pcall(function()
					if v567.kind == "part" then
						k.LocalTransparencyModifier = v567.value
					elseif v567.kind == "decal" then
						k.Transparency = v567.value
					else
						k.Enabled = v567.value
					end
				end)
			end
		else
			t50.refs[k] = v566
		end
	end

	table.clear(p114.mine)
	table.clear(p114.roots)
end

do
	t50.sweep = function()
		local n19 = 0

		for k, v in pairs(t50.saved) do
			if k.Parent == nil then
				t50.saved[k] = nil
				t50.refs[k] = nil

				for _, group in pairs(t50.groups) do
					group.mine[k] = nil
				end
			else
				t50.apply(k, v.kind)
			end

			n19 += 1

			if n19 % 1500 == 0 then
				task.wait()
			end
		end
	end
end

local function v573(p115)
	return p115:GetAttribute("Owner") ~= LocalPlayer.UserId
end

t50.plots = function(p116)
	local plots = t50.group("plots")

	if not p116 then
		t50.restore(plots)

		return
	end

	if plots.on then
		return
	end

	plots.on = true

	local Map = workspace:FindFirstChild("Map")
	local Plots = Map and Map:FindFirstChild("Plots")

	if not Plots then
		return
	end

	t50.folder(plots, Plots, v573)

	for _, child in ipairs(Plots:GetChildren()) do
		table.insert(plots.conns, child:GetAttributeChangedSignal("Owner"):Connect(function()
			if not plots.on then
				return
			end

			if v573(child) then
				t50.root(plots, child)
			else
				t50.restore(plots)
				t50.plots(true)
			end
		end))
	end
end
t50.players = function(p117)
	local players = t50.group("players")

	if not p117 then
		t50.restore(players)

		return
	end

	if players.on then
		return
	end

	players.on = true

	local function v580(player)
		if player == LocalPlayer then
			return
		end

		if player.Character then
			task.spawn(t50.root, players, player.Character)
		end

		table.insert(players.conns, player.CharacterAdded:Connect(function(character)
			if players.on then
				task.spawn(t50.root, players, character)
			end
		end))
	end

	for _, player in ipairs(Players:GetPlayers()) do
		v580(player)
	end

	table.insert(players.conns, Players.PlayerAdded:Connect(v580))
end
t50.named = function(p118, p119, p120)
	local v583 = t50.group(p118)

	if not p120 then
		t50.restore(v583)

		return
	end

	if v583.on then
		return
	end

	v583.on = true

	for _, v in ipairs(p119) do
		local workspace_ = workspace

		for match in string.gmatch(v, "[^%.]+") do
			workspace_ = workspace_ and workspace_:FindFirstChild(match)
		end

		if workspace_ then
			task.spawn(t50.root, v583, workspace_)
		end
	end
end
t50.active = function()
	for _, group in pairs(t50.groups) do
		if group.on then
			return true
		end
	end

	return false
end
t50.clear = function()
	for _, group in pairs(t50.groups) do
		t50.restore(group)
	end
end

local function v592(p121)
	if p121 then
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
local function v601(p122)
	if p122 then
		local v602, v603, v604 = ipairs(workspace:GetDescendants())

		for _, v in v602, v603, v604 do
			if not v:IsA("ParticleEmitter") and not v:IsA("Trail") and not v:IsA("Beam") then
				if not v:IsA("Smoke") and not v:IsA("Fire") and not v:IsA("Sparkles") then
					continue
				end
			end

			if v.Enabled then
				t2.fxHidden[v] = true
				v.Enabled = false
			end
		end
	else
		local v607, v608, v609 = pairs(t2.fxHidden)
		local v610 = geniter(v607, v608, v609)
		local v611

		repeat
			local v612 = table.pack(v610())

			if not v612[1] then
				table.clear(t2.fxHidden)

				return
			end

			v611 = v612[2]
		until v611.Parent

		local exitTo

		repeat
			pcall(function()
				v611.Enabled = true
			end)
			exitTo = nil

			while true do
				local v614 = table.pack(v610())

				if not v614[1] then
					break
				end

				v611 = v614[2]

				if v611.Parent then
					exitTo = 1

					break
				end
			end
		until exitTo ~= 1

		table.clear(t2.fxHidden)
	end
end

local v615, v616

do
	local function v617(p123)
		local v618 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p123)
		local ok, result = pcall(function()
			return game:HttpGet(v618)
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
	local function v623(p124)
		pcall(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, p124, LocalPlayer)
		end)
	end

	v615 = function(p125)
		local t52 = {}
		local v625 = v617
		local v626 = p125 and "Asc" or "Desc"

		for _, v in ipairs(v625(v626)) do
			if v.id ~= game.JobId then
				if (v.playing or 0) < (v.maxPlayers or 0) then
					if p125 then
						if not ((v.playing or 0) > 0) then
							continue
						end
					end

					table.insert(t52, v)
				end
			end
		end

		if #t52 == 0 then
			return false
		end

		v623(p125 and t52[1].id or t52[math.random(1, #t52)].id)

		return true
	end
	v616 = function()
		if #Players:GetPlayers() <= 1 then
			pcall(function()
				TeleportService:Teleport(game.PlaceId, LocalPlayer)
			end)
		else
			v623(game.JobId)
		end
	end
end

local function v629(p126)
	if type(setfpscap) == "function" then
		pcall(setfpscap, p126)

		return true
	end

	return false
end

local v630, t53, t54, v633

do
	local function v634(p127, p128)
		pcall(function()
			p127:Set(p128)
		end)
		pcall(function()
			local value = rawget(p127, "_frame")
			local Content = value and value:FindFirstChild("Content", true)

			if Content then
				if Content:IsA("TextLabel") and Content.Text ~= p128 then
					Content.Text = p128
				end
			end
		end)
	end
	local function v637(p129, p130, p131)
		local v638 = p131 or 0.5

		for _, v in ipairs(p130) do
			v.value = nil
			v.busy = false
			v.startedAt = 0
		end

		local function v641()
			local t55 = {}

			for _, v in ipairs(p130) do
				local value = v.value

				if v.busy then
					if os.clock() - v.startedAt > 4 then
						value = "Not responding"
					end
				end

				if value ~= false then
					table.insert(t55, (v.label and v.label .. ": " or "") .. tostring(value or "Checking..."))
				end
			end

			return table.concat(t55, "\n")
		end
		local function v646(p132)
			if p132.busy and os.clock() - p132.startedAt < 4 then
				return
			end

			local now = os.clock()

			p132.busy = true
			p132.startedAt = now
			task.spawn(function()
				local ok, result = pcall(p132.fn)

				if ok and result == false then
					p132.value = false
				elseif ok then
					p132.value = result ~= nil and tostring(result) or "None"
				else
					p132.value = "Error: " .. tostring(result):gsub("^.-:%d+: ", "")
				end

				p132.busy = false
			end)
		end

		local u650

		local function v651()
			if not t2.alive then
				return
			end

			for _, v in ipairs(p130) do
				v646(v)
			end

			local v654 = v641()

			if v654 ~= u650 then
				u650 = v654
				v634(p129, v654)
			end
		end

		v634(p129, v641())

		local n20 = 0
		local connection

		connection = RunService.Heartbeat:Connect(function()
			if not t2.alive then
				connection:Disconnect()

				return
			end

			if v638 <= os.clock() - n20 then
				n20 = os.clock()
				v651()
			end
		end)
		table.insert(t4, connection)
		task.spawn(function()
			while t2.alive do
				task.wait(v638 * 2)

				if v638 * 2 <= os.clock() - n20 then
					n20 = os.clock()
					v651()
				end
			end
		end)
	end

	v630 = function(p133, p134, p135)
		v637(p133, { {
			fn = p134
		} }, p135)
	end

	local function v657(p136)
		local function v658(p137)
			if type(p137) == "table" then
				p137 = p137[1]
			end

			t3[p136] = p137
		end

		return v658
	end

	t53 = {}

	local function v659(p138, p139, p140, p141)
		local v660 = p138:Toggle({
			Title = p139,
			Value = false,
			Flag = p140,
			Callback = function(p142)
				pcall(p141, p142)
			end
		})

		if v660 then
			if p139:sub(1, 5) == "Auto " then
				table.insert(t53, v660)
			end
		end

		return v660
	end
	local function v661(p143, p144, p145, p146, p147, p148)
		local function v662(p149)
			if p148 then
				pcall(p148, p149)
			end

			if p149 then
				v36(p145, p146, p147)
			else
				v38(p145)
			end
		end

		return v659(p143, p144, p145, v662)
	end
	local function v663(p150, p151, p152, p153, p154, p155, p156, p157)
		local v664 = p150
		local Slider = p150.Slider
		local t56 = {
			Title = p151,
			Step = p156 or 1,
			Value = {
				Min = p153,
				Max = p154,
				Default = p155
			},
			Flag = p152,
			Callback = function(p158)
				pcall(p157, p158)
			end
		}

		return Slider(v664, t56)
	end
	local function v667(p159, p160, p161)
		local _

		return p159:Button({
			Title = p160,
			Callback = function()
				task.spawn(pcall, p161)
			end
		})
	end
	local function v672(p162, p163, p164)
		return p162:Paragraph({
			Title = p163,
			Content = p164
		})
	end

	t54 = {}

	local t57 = {
		since = nil
	}

	t57.step = function()
		local n21 = 0

		pcall(function()
			n21 = LocalPlayer:GetNetworkPing() * 1000
		end)

		if v43(t3.hopPing, 400) < n21 then
			t57.since = t57.since or os.clock()

			if os.clock() - t57.since > 20 and not v40("pingHop", 60) then
				v39("Server", "Ping is too high, finding a better server...", "Warning")

				if not v615(false) then
					v39("Server", "No other server found.", "Warning")
				end
			end
		else
			t57.since = nil
		end
	end

	local t58 = {
		gui = nil,
		body = nil
	}

	t58.remove = function()
		if t58.gui then
			t58.gui:Destroy()
			t58.gui = nil
			t58.body = nil
		end
	end
	t58.build = function()
		if t58.gui then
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
		local u685 = false
		local u686
		local u687

		Frame.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				local Position = Frame.Position
				local Position2 = input.Position

				u685 = true
				u686 = Position
				u687 = Position2
			end
		end)
		Frame.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				u685 = false

				return
			elseif input.UserInputType == Enum.UserInputType.Touch then
				u685 = false
			end
		end)
		table.insert(t4, UserInputService2.InputChanged:Connect(function(input)
			if u685 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				local v690 = input.Position - u687

				Frame.Position = UDim2.new(u686.X.Scale, u686.X.Offset + v690.X, u686.Y.Scale, u686.Y.Offset + v690.Y)
			end
		end))
		t58.gui = ScreenGui
		t58.body = TextLabel2
	end
	t58.step = function()
		if not t58.body then
			return
		end

		local v691 = t15.cash() - v43(t2.start.cash, t15.cash())
		local v692 = t15.strength() - v43(t2.start.strength, t15.strength())
		local t59 = {
			"Cash: $" .. v51(t15.cash()) .. "  (+$" .. v51(t44.perHour(v691)) .. "/h)",
			"Strength: " .. t15.strengthText() .. "  (+" .. v51(t44.perHour(v692)) .. "/h)",
			"Best Height: " .. v102(t15.best()),
			"Tosses: " .. t2.tosses .. "  (" .. v51(t44.perHour(t2.tosses)) .. "/h)  |  Perfect: " .. t2.perfects,
			"Backpack: " .. t17.count() .. " / " .. t17.max()
		}

		if t22.note then
			table.insert(t59, "Now: " .. t22.note)
		end

		t58.body.Text = table.concat(t59, "\n")
	end
	t58.sync = function(p165)
		if p165 then
			t58.build()
			v36("Overlay", 0.5, t58.step)
		else
			v38("Overlay")
			t58.remove()
		end
	end

	local function v699()
		if not t2.alive then
			return
		end

		t2.alive = false
		table.clear(t5)
		pcall(t19.stop)
		pcall(t13.sync, false)
		pcall(t13.unwrap)
		pcall(t58.remove)
		t3.fovOn = false
		pcall(t43.fov)
		pcall(v592, false)
		pcall(v601, false)
		pcall(t42.apply, false)
		pcall(t50.clear)

		if t2.fpsSet then
			v629(0)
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
		v19.NEOX_TEIS_Unload = nil
	end

	v633 = v28:CreateWindow({
		Title = "NEOX HUB",
		Subtitle = "Throw An Egg Into Space",
		Keybind = "RightControl",
		Size = UDim2.fromOffset(720, 480),
		ResetOnUnload = true,
		ErrorNotifications = false,
		Loading = {
			Title = "NEOX HUB",
			Text = "Loading Throw An Egg Into Space"
		},
		ConfigurationSaving = {
			Enabled = true,
			FolderName = "NEOX HUB",
			FileName = "ThrowAnEggIntoSpace",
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
	v19.NEOX_TEIS_Unload = function()
		v699()
		pcall(function()
			v28:Destroy()
		end)
	end
	pcall(function()
		v28:OnUnload(v699)
	end)
	pcall(function()
		v633:HeaderButton({
			Icon = "discord",
			Tooltip = "Copy Discord invite",
			Callback = function()
				v28:Copy("https://neoxsoftworks.eu/discord")
			end
		})
	end)

	local function v702(p166, p167)
		local ok, result = pcall(p167)

		if not ok then
			v39("NEOX HUB", p166 .. " failed to load: " .. tostring(result), "Error")
		end
	end
	local function v705(p168)
		local v706 = tostring(p168 or ""):lower():gsub("[,%s%$]", "")
		local v707 = ({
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
		})[v706:match("%a+$") or ""] or 1

		return (tonumber(v706:match("^[%d%.]+")) or 0) * v707
	end
	local function v708(p169, p170, p171, p172, p173)
		if type(p171) ~= "table" or #p171 == 0 then
			p171 = { "Loading..." }
		end

		local _

		return p169:Dropdown({
			Title = p170,
			Values = p171,
			Multi = true,
			AllowNone = true,
			Flag = p172,
			Callback = function(p174)
				t3[p173] = t28.set(p174)
			end
		})
	end
	local function v711()
		local t60 = {}

		for _, v in ipairs(t12) do
			table.insert(t60, v.name)
		end

		return t60
	end
	local function v715()
		if v31("autoToss") then
			v36("Farm", 0.05, t22.step)

			return
		elseif v31("autoTrain") then
			v36("Farm", 0.05, t22.step)
		else
			v38("Farm")
			t22.note = nil
			t19.stop()
		end
	end
	local function v716()
		local v717 = v31("autoToss")
		local v718 = v31("autoTrain")

		if v717 and v718 and t22.smart() then
			return "Cycle: toss " .. math.max(v43(t3.cycleTosses, 3), 1) .. " times, then train until a better egg is reachable"
		end

		if v717 and v718 then
			return "Cycle: toss " .. math.max(v43(t3.cycleTosses, 3), 1) .. " times, then train " .. math.max(v43(t3.cycleTrain, 60), 5) .. "s"
		end

		if v717 then
			return "Tossing only"
		end

		if v718 then
			return "Training only"
		end

		return "Off (turn on Auto Toss Eggs or Auto Train Strength)"
	end
	local function v719(p175)
		p175:Section("Overview")

		local v720 = v637
		local status = v672(p175, "Status", "Checking...")
		local t61 = {
			label = "Mode",
			fn = v716
		}
		local t62 = {
			label = "Strength",
			fn = t15.strengthText
		}

		v720(status, {
			{
				label = "Now",
				fn = function()
					return t22.note or t20.flying() and "Egg in the air" or t15.benching() and "On the bench" or "Idle"
				end
			},
			t61,
			{
				label = "Cash",
				fn = function()
					local v724 = t15.cash() - v43(t2.start.cash, t15.cash())

					return "$" .. v51(t15.cash()) .. "  (+$" .. v51(v724) .. " this session)"
				end
			},
			t62,
			{
				label = "Best Height",
				fn = function()
					return v102(t15.best())
				end
			},
			{
				label = "Perfect Toss Reaches",
				fn = function()
					local v725, v726 = t15.reach()

					return v725 and v102(v725) .. "  (" .. v726 .. ")" or "Checking..."
				end
			},
			{
				label = "Tosses",
				fn = function()
					return t2.tosses .. " this session  |  " .. t2.perfects .. " perfect"
				end
			},
			{
				label = "Lucky Tosses Saved",
				fn = function()
					return t15.lucky() .. "  |  used " .. t2.luckyUsed .. " this session"
				end
			}
		}, 0.5)
		p175:Section("Auto Toss")
		t54.autoToss = v659(p175, "Auto Toss Eggs", "AutoToss", function(p176)
			t3.autoToss = p176

			local now = os.clock()

			t20.phase = "toss"
			t20.phaseAt = now
			t20.phaseTosses = 0

			if p176 and t20.goalReached() then
				v39("Auto Toss", "You already reached your toss goal. Raise or reset it in Goals.", "Warning")
			end

			v715()
		end)
		p175:Dropdown({
			Title = "Toss Timing",
			Values = {
				"Perfect",
				"Frame Perfect (Highest)"
			},
			AllowNone = true,
			Flag = "TossTiming",
			Callback = function(p177)
				if type(p177) == "table" then
					p177 = p177[1]
				end

				t3.timing = p177
			end
		})
		t54.useLucky = v659(p175, "Use My Saved Lucky Tosses (x100 Luck)", "UseLucky", v657("useLucky"))
		t54.noCutscene = v659(p175, "No Toss Cutscene (Camera Stays On You)", "NoCutscene", function(p178)
			t3.noCutscene = p178
			t13.sync(p178)
		end)
		t54.skipShow = v661(p175, "Skip Egg Landing Animations", "SkipShow", 0.05, t20.skipShow, function(p179)
			t3.skipShow = p179

			if p179 then
				t13.patch()
			end
		end)
		v659(p175, "Always Toss At Full Power", "FullPower", v657("fullPower"))
		p175:Section("Toss And Train Together")
		p175:Dropdown({
			Title = "When To Go Back To Tossing",
			Values = {
				"After The Training Seconds Below",
				"When I Can Reach A Better Egg"
			},
			AllowNone = true,
			Flag = "CycleMode",
			Callback = function(p180)
				if type(p180) == "table" then
					p180 = p180[1]
				end

				t3.cycleMode = p180
			end
		})
		v663(p175, "Tosses Before Going Back To Train", "CycleTosses", 1, 25, 3, 1, v657("cycleTosses"))
		v663(p175, "Seconds To Train Before Tossing Again", "CycleTrain", 10, 900, 60, 5, v657("cycleTrain"))
		p175:Section("Goals")
		v663(p175, "Stop Tossing After This Many Tosses (0 = Never)", "StopAtTosses", 0, 1000, 0, 5, v657("stopAtTosses"))
		p175:Section("Quick Start")
		v667(p175, "Start Full Auto Farm", function()
			for _, v in ipairs({
				"autoToss",
				"autoTrain",
				"autoBubble",
				"useLucky",
				"noCutscene",
				"skipShow",
				"autoEquipBest",
				"autoHatch",
				"autoSpecial",
				"autoCollect",
				"autoSlots",
				"autoUpgrade",
				"autoTrail",
				"equipBestTrail"
			}) do
				local v730 = t54[v]

				if v730 and v730.Value ~= true then
					pcall(v730.Set, v730, true)
				end
			end

			v39("Full Auto Farm", "Tossing, training, hatching, equipping and upgrading are on. Pick rarities in the Sell tab if you want auto selling too.", "Success")
		end)
	end
	local function v731(p181)
		p181:Section("Overview")

		local v732 = v637
		local trainingStatus = v672(p181, "Training Status", "Checking...")
		local t63 = {
			label = "Strength",
			fn = t15.strengthText
		}

		v732(trainingStatus, {
			{
				label = "Now",
				fn = function()
					if t15.benching() then
						return "On the bench, lifting"
					end

					return t21.note or "Not on the bench"
				end
			},
			t63,
			{
				label = "Curl Bar",
				fn = function()
					local v735 = v101()
					local v736 = t15.data()
					local v737 = v735 and v736 and v91(v735.benchTier, v736)
					local Benches = v737 and v735.Benches and v735.Benches[v737]
					local v739 = v735 and v736 and v91(v735.repGain, v736)

					if not Benches then
						return "Checking..."
					end

					local name = Benches.name
					local v741 = #v735.Benches
					local v742 = v739

					if v742 then
						v742 = "  |  +" .. (v91(v735.strengthText, v739) or v51(v739)) .. " XP per lift"
					end

					return name .. " (" .. v737 .. " / " .. v741 .. ")" .. (v742 or "")
				end
			},
			{
				label = "Trail",
				fn = function()
					local v743 = t32.bestOwnedTrail()

					return v743 and v743.name .. " (x" .. tostring(v743.mult) .. " XP)" or "None"
				end
			},
			{
				label = "2x Boosts Hit",
				fn = function()
					return tostring(t2.bubbles)
				end
			}
		}, 0.5)
		p181:Section("Auto Train")
		t54.autoTrain = v659(p181, "Auto Train Strength", "AutoTrain", function(p182)
			t3.autoTrain = p182

			local now = os.clock()

			t20.phase = "toss"
			t20.phaseAt = now
			t20.phaseTosses = 0
			v715()
		end)
		t54.autoBubble = v661(p181, "Auto Hit 2x Boost Bubbles", "AutoBubble", 0.1, t21.bubble, v657("autoBubble"))
		t54.autoBar = v661(p181, "Auto Upgrade Curl Bar (Strength Per Lift)", "AutoBar", 1, function()
			t32.buyUpgrade({
				["Curl Bar"] = true
			})
		end, v657("autoBar"))
		t54.autoPower = v661(p181, "Auto Upgrade Strength (Throw Power)", "AutoPower", 1, function()
			t32.buyUpgrade({
				Strength = true
			})
		end, v657("autoPower"))
		t54.autoSize = v661(p181, "Auto Upgrade Size (Harder Throws)", "AutoSize", 1, function()
			t32.buyUpgrade({
				Size = true
			})
		end, v657("autoSize"))
		p181:Section("Bench")
		v667(p181, "Walk To My Bench", function()
			if t20.flying() then
				v39("Bench", "Wait for your egg to land first.", "Warning")

				return
			end

			if t21.go(function()
				return true
			end) then
				v39("Bench", "You're on the bench.", "Success")
			else
				v39("Bench", t21.note or "Couldn't reach your bench.", "Warning")
			end
		end)
		v667(p181, "Get Off The Bench", function()
			if not t15.benching() then
				v39("Bench", "You're not on the bench.", "Warning")

				return
			end

			if v31("autoTrain") then
				v39("Bench", "Auto Train Strength is on and will sit you back down. Turn it off first.", "Warning")
			end

			t2.tried.leaveBench = nil
			t21.leave()
		end)
	end
	local function v745(p183)
		p183:Section("Overview")
		v637(v672(p183, "Pen Status", "Checking..."), {
			{
				label = "Pets In Pen",
				fn = function()
					local v746, v747 = t23.slotCount()

					return #t23.lines() .. " pets  |  " .. v746 .. " / " .. v747 .. " slots unlocked"
				end
			},
			{
				label = "Pen Income",
				fn = function()
					return "$" .. v51(t23.income()) .. " per second"
				end
			},
			{
				label = "Best Pen Pet",
				fn = function()
					local v748 = t23.lines()[1]

					return v748 and v748.name .. " [" .. v748.rarity .. "]  $" .. v51(v748.income) .. "/s" or "None yet"
				end
			},
			{
				label = "Weakest Pen Pet",
				fn = function()
					local v749 = t23.lines()
					local v750 = v749[#v749]

					return v750 and v750.name .. " [" .. v750.rarity .. "]  $" .. v51(v750.income) .. "/s" or "None yet"
				end
			},
			{
				label = "Eggs Hatching",
				fn = function()
					local v751, v752 = t23.hatching()
					local v753 = #t23.ready()

					return v751 - v753 .. " growing  |  " .. v753 .. " ready" .. (v752 and "  |  next in " .. v44(v752) or "")
				end
			},
			{
				label = "Special Eggs",
				fn = function()
					return #t23.special() .. " waiting to hatch"
				end
			},
			{
				label = "Next Pen Slot",
				fn = function()
					local v754 = t23.nextSlotPrice()

					return v754 and "$" .. v51(v754) or "All slots bought"
				end
			}
		}, 1)
		p183:Section("Pets In Pen")
		t54.autoEquipBest = v661(p183, "Auto Equip Best Pets", "AutoEquipBest", 15, t23.equipBest, v657("autoEquipBest"))
		v667(p183, "Equip Best Pets Now", function()
			t2.tried.equipBest = nil
			t23.equipBest()
			v39("Pen", "Equipped your best pets.", "Success")
		end)
		p183:Section("Hatching")
		t54.autoHatch = v661(p183, "Auto Hatch Ready Eggs", "AutoHatch", 2, t23.hatchReady, v657("autoHatch"))
		v667(p183, "Hatch Ready Eggs Now", function()
			local v755 = t23.hatchReady()

			v39("Pen", v755 > 0 and "Hatched " .. v755 .. " eggs." or "No eggs are ready yet.", v755 > 0 and "Success" or "Warning")
		end)
		t54.autoSpecial = v661(p183, "Auto Hatch Rainbow, Frost And Mecha Eggs", "AutoSpecial", 3, t23.hatchSpecial, v657("autoSpecial"))
		v667(p183, "Hatch Rainbow, Frost And Mecha Eggs Now", function()
			local v756 = #t23.special()

			t23.hatchSpecial()
			v39("Pen", v756 > 0 and "Hatching " .. v756 .. " special eggs." or "You have no special eggs to hatch.", v756 > 0 and "Success" or "Warning")
		end)
		p183:Section("Pen Cash")
		t54.autoCollect = v661(p183, "Auto Collect Pen Cash", "AutoCollect", 5, function()
			v96("collectAll")
		end, v657("autoCollect"))
		v667(p183, "Collect Pen Cash Now", function()
			v96("collectAll")
			v39("Pen", "Collected your pen cash.", "Success")
		end)
		p183:Section("Pen Upgrades")
		t54.autoSlots = v661(p183, "Auto Buy Pen Slots", "AutoSlots", 3, t23.buySlot, v657("autoSlots"))
		v667(p183, "Buy Pen Slot Now", function()
			local v757 = t23.nextSlotPrice()

			if not v757 then
				v39("Pen Slots", "You already have every pen slot.", "Warning")
			elseif t23.canSpend(v757) then
				t2.tried.unlock = nil
				t23.buySlot()
				v39("Pen Slots", "Bought a pen slot for $" .. v51(v757) .. ".", "Success")
			else
				v39("Pen Slots", "You need $" .. v51(v757) .. " (keeping $" .. v51(v43(t3.keepMoney, 0)) .. ").", "Warning")
			end
		end)
		t54.autoNest = v661(p183, "Auto Upgrade Cozy Nest (Pet Income)", "AutoNest", 1, function()
			t32.buyUpgrade({
				["Cozy Nest"] = true
			})
		end, v657("autoNest"))
		t54.autoLamp = v661(p183, "Auto Upgrade Warm Lamp (Hatch Speed)", "AutoLamp", 1, function()
			t32.buyUpgrade({
				["Warm Lamp"] = true
			})
		end, v657("autoLamp"))
		p183:Section("Fuse")
		v637(v672(p183, "Fuse Status", "Checking..."), {
			{
				label = "Next Fuse",
				fn = function()
					local v758 = t34.next()

					return v758 and "3x " .. t17.info(v758.pets[1]).name .. " for $" .. v51(v758.price) or "No 3 of the same pet"
				end
			},
			{
				label = "Fused This Session",
				fn = function()
					return tostring(t2.fused)
				end
			},
			{
				label = "Now",
				fn = function()
					return t34.note
				end
			}
		}, 2)
		v708(p183, "Only Fuse These Rarities (Empty = All)", t8, "FuseRarities", "fuseRarities")
		v659(p183, "Never Fuse Mutated Pets", "FuseNoMuts", v657("fuseNoMuts"))
		t54.autoFuse = v661(p183, "Auto Fuse 3 Of The Same Pet", "AutoFuse", 2, t34.once, v657("autoFuse"))
		v667(p183, "Fuse Now", function()
			t2.tried.fuse = nil

			local v759 = t34.once()

			v39("Fuse", t34.note, v759 and "Success" or "Warning")
		end)
		p183:Section("Go To")
		v667(p183, "Walk To My Pen", function()
			if t20.flying() then
				v39("Pen", "Wait for your egg to land first.", "Warning")

				return
			end

			if t15.benching() then
				t2.tried.leaveBench = nil
				t21.leave()
				task.wait(1.2)
			end

			v39("Pen", t23.walk() and "You're at your pen." or "Couldn't reach your pen.", "Success")
		end)
	end
	local function v760(p184)
		p184:Section("Overview")
		v637(v672(p184, "Sell Status", "Checking..."), {
			{
				label = "Pets To Sell",
				fn = function()
					if next(t3.sellRarities or {}) == nil then
						return "Pick rarities to sell"
					end

					local v761, v762 = t28.plan()

					return #v761 .. " for $" .. v51(v762) .. "  |  Backpack " .. t17.count() .. " / " .. t17.max()
				end
			},
			{
				label = "Always Kept",
				fn = function()
					return "Favorites, paid pets and your best pet"
				end
			},
			{
				label = "Sold This Session",
				fn = function()
					return t2.sold .. " pets  |  $" .. v51(t2.soldMoney)
				end
			}
		}, 2)
		p184:Section("What To Sell")
		v708(p184, "Sell These Rarities", t8, "SellRarities", "sellRarities")

		local t64 = { "Any Mutation" }

		for _, v in ipairs(t9) do
			table.insert(t64, v)
		end

		v708(p184, "Never Sell These Mutations", t64, "KeepMuts", "keepMuts")
		p184:Dropdown({
			Title = "Never Sell Pets This Big Or Bigger",
			Values = t11,
			AllowNone = true,
			Flag = "KeepSize",
			Callback = function(p185)
				if type(p185) == "table" then
					p185 = p185[1]
				end

				t3.keepSize = p185
			end
		})
		v663(p184, "Never Sell My Top Pets (Count)", "KeepTop", 0, 100, 0, 1, v657("keepTop"))
		p184:Section("Protect Pets")
		v630(v672(p184, "Favorites", "Checking..."), function()
			return "Favorited This Session: " .. t2.favorited .. "\nNow: " .. t40.note
		end, 2)
		v708(p184, "Auto Favorite These Rarities", t8, "FavRarities", "favRarities")
		v659(p184, "Also Favorite Mutated Pets", "FavMuts", v657("favMuts"))
		v659(p184, "Also Favorite HUGE Or Bigger Pets", "FavBig", v657("favBig"))
		t54.autoFav = v661(p184, "Auto Favorite Pets I Want To Keep", "AutoFav", 5, t40.step, v657("autoFav"))
		p184:Section("When To Sell")
		v663(p184, "Only Sell When My Backpack Has More Than", "SellWhenAbove", 0, 250, 0, 5, v657("sellWhenAbove"))
		t54.autoSell = v661(p184, "Auto Sell Pets", "AutoSell", 6, function()
			if next(t3.sellRarities or {}) == nil then
				if not v40("sellPickWarn", 60) then
					v39("Auto Sell", "Pick the rarities to sell first.", "Warning")
				end

				return
			end

			t28.run(false)
		end, v657("autoSell"))
		t54.sellWhenFull = v661(p184, "Sell When Backpack Is Full", "SellWhenFull", 2, function()
			if t17.full() then
				if next(t3.sellRarities or {}) ~= nil then
					t28.run(true)
				end
			end
		end, v657("sellWhenFull"))
		v667(p184, "Sell Pets Now", function()
			if next(t3.sellRarities or {}) == nil then
				v39("Sell", "Pick rarities to sell first.", "Warning")

				return
			end

			t2.tried.sellRun = nil

			local v766, v767 = t28.run(true)

			v39("Sell", (v766 or 0) > 0 and "Sold " .. v766 .. " pets for $" .. v51(v767) .. "." or "Nothing matched what you picked.", (v766 or 0) > 0 and "Success" or "Warning")
		end)
	end
	local function v768(p186)
		p186:Section("Overview")
		v637(v672(p186, "Shop Status", "Checking..."), {
			{
				label = "Cash",
				fn = function()
					local v769 = v43(t3.keepMoney, 0)

					return "$" .. v51(t15.cash()) .. (v769 > 0 and "  |  keeping $" .. v51(v769) or "")
				end
			},
			{
				label = "Next Upgrade",
				fn = function()
					local v770 = t32.nextUpgrade(next(t3.upgradePicks or {}) ~= nil and t3.upgradePicks or nil)

					return v770 and v770.name .. " Lv " .. v770.level .. " > " .. v770.level + 1 .. " for $" .. v51(v770.price) or "Everything you picked is maxed"
				end
			},
			{
				label = "Buying",
				fn = function()
					if next(t3.upgradePicks or {}) == nil then
						return "All upgrades (pick some to limit it)"
					end

					local t65 = {}
					local v772, v773, v774 = ipairs(t12)
					local v775 = geniter(v772, v773, v774)

					while true do
						local v776 = table.pack(v775())

						if not v776[1] then
							break
						end

						local v777 = v776[3]

						if t3.upgradePicks[v777.name] then
							local exitTo

							repeat
								table.insert(t65, v777.name)
								exitTo = nil

								while true do
									local v779 = table.pack(v775())

									if not v779[1] then
										break
									end

									v777 = v779[3]

									if t3.upgradePicks[v777.name] then
										exitTo = 1

										break
									end
								end
							until exitTo ~= 1

							return table.concat(t65, ", ")
						end
					end

					return table.concat(t65, ", ")
				end
			},
			{
				label = "Next Trail",
				fn = function()
					local v780 = t32.nextTrail()

					return v780 and v780.name .. " (x" .. tostring(v780.mult) .. " XP) for $" .. v51(v780.cost) or "You own the best trail"
				end
			}
		}, 1)
		p186:Section("Upgrades")
		v708(p186, "Upgrades To Buy", v711(), "UpgradePicks", "upgradePicks")
		t54.autoUpgrade = v661(p186, "Auto Buy Upgrades", "AutoUpgrade", 0.8, function()
			t32.buyUpgrade(next(t3.upgradePicks or {}) ~= nil and t3.upgradePicks or nil)
		end, v657("autoUpgrade"))
		v667(p186, "Buy Cheapest Upgrade Now", function()
			local upgradePicks = next(t3.upgradePicks or {}) ~= nil and t3.upgradePicks or nil
			local v782 = t32.nextUpgrade(upgradePicks)

			if not v782 then
				v39("Upgrades", "Everything you picked is maxed.", "Warning")
			elseif t23.canSpend(v782.price) then
				t2.tried.upgrade = nil
				t32.buyUpgrade(upgradePicks)
				v39("Upgrades", "Bought " .. v782.name .. " Lv " .. v782.level + 1 .. ".", "Success")
			else
				v39("Upgrades", v782.name .. " costs $" .. v51(v782.price) .. ".", "Warning")
			end
		end)
		p186:Section("Trails")
		t54.autoTrail = v661(p186, "Auto Buy Better Trails", "AutoTrail", 2, t32.buyTrail, v657("autoTrail"))
		t54.equipBestTrail = v661(p186, "Always Use My Best Trail", "EquipBestTrail", 3, t32.equipTrail, v657("equipBestTrail"))
		v667(p186, "Buy Next Trail Now", function()
			local v783 = t32.nextTrail()

			if not v783 then
				v39("Trails", "You already own the best trail.", "Warning")
			elseif t23.canSpend(tonumber(v783.cost)) then
				t2.tried.trail = nil
				t32.buyTrail()
				v39("Trails", "Bought the " .. v783.name .. " trail.", "Success")
			else
				v39("Trails", v783.name .. " costs $" .. v51(v783.cost) .. ".", "Warning")
			end
		end)
		p186:Section("Budget")
		p186:Input({
			Title = "Always Keep This Much Money",
			Placeholder = "e.g. 500K, 2.5M, 1B",
			Flag = "KeepMoney",
			Callback = function(p187)
				t3.keepMoney = v705(p187)
			end
		})
	end
	local function v784(p188)
		p188:Section("Overview")
		v630(v672(p188, "Rewards Status", "Checking..."), function()
			return "Claimed This Session: " .. t2.claims
		end, 1)
		p188:Section("Free Rewards")
		v661(p188, "Auto Claim Daily Reward", "AutoDaily", 30, t33.daily, v657("autoDaily"))
		v661(p188, "Auto Claim Playtime Gifts", "AutoGifts", 15, t33.gifts, v657("autoGifts"))
		v661(p188, "Auto Claim Offline Cash", "AutoOffline", 60, t33.offline, v657("autoOffline"))
		v661(p188, "Auto Claim Index Rewards", "AutoIndex", 20, t33.index, v657("autoIndex"))
		v661(p188, "Auto Claim Free Forever Pack Rewards", "AutoForever", 30, t33.forever, v657("autoForever"))
		p188:Section("Daily Quests")
		v630(v672(p188, "Quests", "Checking..."), t33.questText, 2)
		v661(p188, "Auto Claim Daily Quests", "AutoQuests", 10, t33.quests, v657("autoQuests"))
		v667(p188, "Claim Finished Quests Now", function()
			local v785 = t33.quests()

			v39("Quests", v785 > 0 and "Claimed " .. v785 .. " quests." or "No quests are finished yet.", v785 > 0 and "Success" or "Warning")
		end)
		p188:Section("Codes")

		local s3 = ""

		p188:Input({
			Title = "Code",
			Placeholder = "Type a code",
			Flag = "RedeemCode",
			Callback = function(p189)
				s3 = tostring(p189 or "")
			end
		})
		v667(p188, "Redeem Code", function()
			if not t33.redeem(s3) then
				v39("Codes", "Type a code first.", "Warning")

				return
			end

			v39("Codes", "Sent the code. The game will tell you if it worked.", "Success")
		end)
	end
	local function v787(p190)
		p190:Section("Overview")

		local v788 = v637
		local christmasEvent = v672(p190, "Christmas Event", "Checking...")
		local t66 = {
			label = "Advent Calendar",
			fn = t41.adventText
		}

		v788(christmasEvent, {
			{
				label = "Presents",
				fn = function()
					return tostring(t41.presents())
				end
			},
			{
				label = "Caught This Session",
				fn = function()
					return tostring(t41.caught)
				end
			},
			{
				label = "Next Present Reward",
				fn = function()
					local v791, v792, v793 = t41.nextTrack()

					if v793 then
						return v791 and "#" .. v791 .. " / " .. v793 .. " at " .. v51(v792) .. " presents" or "All claimed"
					end

					return "Waiting for data"
				end
			},
			t66
		}, 2)
		p190:Section("Presents")
		t54.autoPresents = v659(p190, "Auto Catch Presents While Tossing", "AutoPresents", function(p191)
			t3.autoPresents = p191

			if p191 then
				t41.hook()
			end
		end)
		v661(p190, "Auto Claim Present Rewards", "AutoXmasTrack", 8, t41.track, v657("autoXmasTrack"))
		v667(p190, "Claim Present Rewards Now", function()
			local v794 = t41.track()

			v39("Presents", v794 > 0 and "Claimed " .. v794 .. " rewards." or "No present rewards are ready.", v794 > 0 and "Success" or "Warning")
		end)
		p190:Section("Winter Boxes")
		v630(v672(p190, "Winter Boxes", "Checking..."), t41.boxText, 2)
		v661(p190, "Auto Open Winter Boxes", "AutoBoxes", 5, t41.openBoxes, v657("autoBoxes"))
		v667(p190, "Open Winter Boxes Now", function()
			t2.tried.winterBox = nil

			local v795 = t41.openBoxes()

			v39("Winter Boxes", v795 > 0 and "Opening " .. v795 .. " boxes." or "Not enough in your wallet, or no boxes left today.", v795 > 0 and "Success" or "Warning")
		end)
		p190:Section("Advent Calendar")
		v661(p190, "Auto Open Advent Calendar", "AutoAdvent", 30, t41.advent, v657("autoAdvent"))
		v667(p190, "Open Today's Advent Door", function()
			t2.tried.advent = nil

			local v796 = t41.advent()

			v39("Advent", v796 and "Opened today's door." or t41.adventText(), v796 and "Success" or "Warning")
		end)
	end
	local function v797(p192)
		p192:Section("This Session")
		v630(v672(p192, "Session", "Checking..."), t44.session, 1)
		v667(p192, "Reset Session Stats", function()
			t44.snapshot()
			v39("Stats", "Session stats reset.", "Success")
		end)
		p192:Section("Pets By Rarity")
		v630(v672(p192, "This Session", "Checking..."), t44.rarities, 2)
		p192:Section("Recent Pets")
		v630(v672(p192, "Last 10 Pets", "Checking..."), t44.recent, 1)
	end
	local function v798(p193)
		p193:Section("World")
		v659(p193, "Full Bright", "FullBright", function(p194)
			t3.fullBright = p194
			v592(p194)
		end)
		p193:Section("Screen")
		v659(p193, "On-Screen Info", "Overlay", function(p195)
			t3.overlay = p195
			t58.sync(p195)
		end)
		p193:Section("Camera")
		v661(p193, "Custom FOV", "FovOn", 0.1, t43.fov, function(p196)
			t3.fovOn = p196

			if not p196 then
				t43.fov()
			end
		end)
		v663(p193, "FOV", "FovValue", 30, 120, 90, 1, v657("fov"))
	end
	local function v799()
		if not v31("antiAfk") or not VirtualInputManager then
			return
		end

		pcall(function()
			local ViewportSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(800, 600)

			VirtualInputManager:SendMouseMoveEvent(ViewportSize.X / 2 + math.random(-3, 3), ViewportSize.Y / 2 + math.random(-3, 3), game)
		end)
	end
	local function v801(p197)
		p197:Section("Movement")
		v667(p197, "Go Back To My Plot", function()
			if t20.flying() then
				v39("Home", "Wait for your egg to land first.", "Warning")

				return
			end

			if t15.benching() then
				t2.tried.leaveBench = nil
				t21.leave()
				task.wait(1.2)
			end

			v96("home")
			v39("Home", "Sent you back to your plot.", "Success")
		end)
		p197:Section("Protection")
		t54.antiAfk = v661(p197, "Anti AFK", "AntiAfk", 45, v799, v657("antiAfk"))
		t54.autoReconnect = v659(p197, "Auto Reconnect On Kick", "AutoReconnect", v657("autoReconnect"))
		v659(p197, "Respawn If Tossing Gets Stuck", "ResetStuck", v657("resetStuck"))
	end
	local function v802()
		if t50.active() then
			v36("HideSweep", 3, t50.sweep)
		else
			v38("HideSweep")
		end
	end
	local function v803(p198)
		p198:Section("Performance")
		v659(p198, "FPS Cap", "FpsCapOn", function(p199)
			t3.fpsCapOn = p199

			local v804 = v629(p199 and (tonumber(t3.fps) or 240) or 0)

			t2.fpsSet = v804 and p199 or t2.fpsSet

			if p199 and not v804 then
				v39("Performance", "Your executor does not support FPS cap.", "Warning")
			end
		end)
		v663(p198, "Max FPS", "FpsValue", 15, 360, 240, 1, function(p200)
			t3.fps = p200

			if t3.fpsCapOn then
				v629(p200)
			end
		end)
		v659(p198, "No Rendering", "NoRender", function(p201)
			RunService:Set3dRenderingEnabled(not p201)
		end)
		v659(p198, "Hide Particles", "NoParticles", function(p202)
			t3.noParticles = p202
			v601(p202)
		end)
		v659(p198, "Low Graphics", "LowGraphics", function(p203)
			t3.lowGraphics = p203
			t42.apply(p203)
		end)
		v659(p198, "Stop Rendering When Roblox Is In The Background", "BgNoRender", function(p204)
			t3.bgNoRender = p204

			if not p204 and t2.bgOff then
				t2.bgOff = false
				RunService:Set3dRenderingEnabled(true)
			end
		end)

		local function v805(p205)
			t50.named("sky", { "TossSky" }, p205)
			v802()
		end

		v659(p198, "Hide Sky Objects", "HideSky", v805)
		v659(p198, "Hide City Buildings", "HideCity", function(p206)
			t50.named("city", { "Map.City" }, p206)
			v802()
		end)
		p198:Section("Other Players")
		v659(p198, "Hide Other Players' Pens And Pets", "HidePlots", function(p207)
			t50.plots(p207)
			v802()
		end)
		v659(p198, "Hide Other Players", "HidePlayers", function(p208)
			t50.players(p208)
			v802()
		end)
	end
	local function v806(p209)
		p209:Section("Discord Webhook")
		p209:Input({
			Title = "Webhook Link",
			Placeholder = "https://discord.com/api/webhooks/...",
			Flag = "WebhookUrl",
			Callback = function(p210)
				t3.webhook = tostring(p210 or "")
			end
		})
		v667(p209, "Send Test Message", function()
			local v807, v808 = t48.send("NEOX HUB Connected", t48.progressText())

			v39("Webhook", v807 and "Test message sent." or v808, v807 and "Success" or "Warning")
		end)
		p209:Section("Send Me A Message When")
		v659(p209, "I Get A Rare Pet", "HookPet", v657("hookPet"))
		p209:Dropdown({
			Title = "Rare Means At Least",
			Values = t8,
			AllowNone = true,
			Flag = "HookPetMin",
			Callback = function(p211)
				if type(p211) == "table" then
					p211 = p211[1]
				end

				t3.hookPetMin = p211
			end
		})
		v659(p209, "I Get A Mutated Pet", "HookMutated", v657("hookMutated"))
		v659(p209, "I Get A HUGE Or Bigger Pet", "HookBig", v657("hookBig"))
		v659(p209, "I Reach A New Best Height", "HookBest", v657("hookBest"))
		v659(p209, "I Can Reach A New Egg", "HookEgg", v657("hookEgg"))
		v659(p209, "My Backpack Is Full", "HookFull", v657("hookFull"))
		v659(p209, "Progress Report", "HookReport", function(p212)
			t3.hookReport = p212
			t49.lastReport = os.clock()
		end)
		v663(p209, "Report Every (Minutes)", "HookEvery", 5, 120, 30, 5, v657("hookEvery"))
	end
	local function v809(p213)
		p213:Section("Overview")
		v630(v672(p213, "Server Info", "Checking..."), t44.server, 1)
		p213:Section("Server")
		v661(p213, "Auto Hop When Ping Is High", "PingHop", 5, t57.step, function(p214)
			t3.pingHop = p214
			t57.since = nil
		end)
		v663(p213, "Max Ping (ms)", "HopPing", 150, 1500, 400, 50, v657("hopPing"))
		v667(p213, "Rejoin", v616)
		v667(p213, "Server Hop", function()
			if not v615(false) then
				v39("Server", "No other server found.", "Warning")
			end
		end)
		v667(p213, "Join Smallest Server", function()
			if not v615(true) then
				v39("Server", "No other server found.", "Warning")
			end
		end)
		p213:Section("Utility")
		v667(p213, "Copy Job Id", function()
			v28:Copy(game.JobId)
		end)
	end
	local function v810(p215, p216)
		local _

		return setmetatable({}, {
			__index = function(p217, p218)
				local v813 = p215[p218]

				if type(v813) ~= "function" then
					return v813
				end

				local function v814(...)
					local ok, result = pcall(v813, p215, select(2, ...))

					if ok then
						return result
					end

					v39("NEOX HUB", p216 .. ": " .. tostring(result), "Error")

					return nil
				end

				return v814
			end
		})
	end
	local function v817(p219, p220, p221, p222)
		local _

		return p219:Tab({
			Title = p220,
			Icon = p221,
			Build = function(p223)
				v702(p220, function()
					p222(v810(p223, p220))
				end)
			end
		})
	end

	pcall(function()
		local v821 = v101()

		if v821 and type(v821.RarityOrder) == "table" and #v821.RarityOrder > 0 then
			t8 = table.clone(v821.RarityOrder)
		end
	end)

	local v822 = v633:TabSection({
		Title = "Main"
	})

	v817(v822, "Farm", "rocket", v719)
	v817(v822, "Training", "dumbbell", v731)
	v817(v822, "Pen", "fence", v745)
	v817(v822, "Sell", "coins", v760)
	v817(v822, "Shop", "shopping-cart", v768)
	v817(v822, "Rewards", "gift", v784)
	v817(v822, "Christmas Event", "snowflake", v787)
	v817(v822, "Stats", "trophy", v797)

	local v823 = v633:TabSection({
		Title = "Utility"
	})

	v817(v823, "Visuals", "eye", v798)
	v817(v823, "Player", "user", v801)
	v817(v823, "Performance", "gauge", v803)
	v817(v823, "Webhook", "bell", v806)
	v817(v823, "Server", "server", v809)
	v702("Settings", function()
		local v824 = v633:SettingsTab({
			Server = false
		})

		v824:Section("Keybinds")

		local function v825(p224, p225, p226)
			v824:Keybind({
				Title = p224,
				Flag = p225,
				Callback = function()
					if not t54[p226] then
						pcall(function()
							v633:BuildAllTabs()
						end)
					end

					local v826 = t54[p226]

					if v826 then
						v826:Set(not v826.Value)
					end
				end
			})
		end

		v825("Auto Toss Eggs Key", "AutoTossKey", "autoToss")
		v825("Auto Train Strength Key", "AutoTrainKey", "autoTrain")
		v825("Auto Sell Pets Key", "AutoSellKey", "autoSell")
		v824:Keybind({
			Title = "Stop Everything Key",
			Flag = "StopAllKey",
			Callback = function()
				for _, v in ipairs(t53) do
					if type(v) == "table" and v.Value == true and type(v.Set) == "function" then
						pcall(v.Set, v, false)
					end
				end

				t19.stop()
				t22.note = nil
				v39("NEOX HUB", "Stopped every auto feature.", "Warning")
			end
		})
	end)
end

pcall(function()
	local Note = v99("Note")

	if Note then
		v34(Note.OnClientEvent, t49.opened)
	end
end)
pcall(function()
	v34(UserInputService.InputBegan, function(p227, p228)
		if p228 then
			return
		end

		local KeyCode = p227.KeyCode

		if KeyCode == Enum.KeyCode.W or KeyCode == Enum.KeyCode.A then
			t19.manualUntil = os.clock() + 4

			return
		elseif KeyCode == Enum.KeyCode.S or KeyCode == Enum.KeyCode.D then
			t19.manualUntil = os.clock() + 4
		end
	end)
end)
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
v34(LocalPlayer.Idled, function()
	if t3.antiAfk then
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
	end
end)
pcall(function()
	v34(GuiService.ErrorMessageChanged, function()
		if t3.autoReconnect then
			task.delay(4, v616)
		end
	end)
end)
task.spawn(function()
	local now = os.clock()

	while t2.alive and not t15.data() and os.clock() - now < 30 do
		task.wait(0.5)
	end

	t44.snapshot()

	if not t15.data() then
		v39("NEOX HUB", "Couldn't read your game data yet. Some status lines will say Checking until it loads.", "Warning")
	end
end)
v36("Watch", 1, t49.step)