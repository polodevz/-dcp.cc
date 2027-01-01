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
local LocalPlayer = Players.LocalPlayer

local function v14()
	local ok, result = pcall(function()
		return getgenv()
	end)
	local _G_ = ok and type(result) == "table" and result or _G

	return _G_
end

local v18 = v14()

if type(v18.NEOX_GW_Unload) == "function" then
	pcall(v18.NEOX_GW_Unload)
end

local function v19()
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

local v27 = v19()

if not v27 then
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
	caught = 0,
	banked = 0,
	molts = 0,
	sold = 0,
	soldValue = 0,
	upgrades = 0,
	claims = 0,
	feathers = 0,
	flakes = 0,
	byRarity = {},
	recent = {}
}
local t3 = {
	autoCatch = false,
	catchMode = "Teleport",
	flySafety = 95,
	catchRarities = {},
	catchMuts = {},
	maxZone = 0,
	restAt = 35,
	huntWait = 20,
	autoSkip = true,
	autoFeathers = false,
	autoMolt = false,
	autoWings = false,
	autoPen = false,
	autoSell = false,
	sellRarities = {},
	sellKeepMuts = false,
	autoIndex = false,
	autoUpgrade = false,
	upgradePicks = {},
	keepMoney = 0,
	autoAscend = false,
	autoDaily = false,
	autoGifts = false,
	autoFreePet = false,
	autoFlakes = false,
	petEsp = false,
	espRarities = {},
	espMax = 40,
	featherEsp = false,
	speedOn = false,
	speed = 32,
	jumpOn = false,
	jumpPower = 70,
	infJump = false,
	noclip = false,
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
	hookMolt = false,
	hookReport = false,
	reportEvery = 30,
	pingHop = false,
	hopPing = 400,
	antiAfk = false,
	autoReconnect = false,
	fpsCapOn = false,
	fps = 240
}

local function v30(p1)
	return t3[p1] == true
end

local t4 = {}
local t5 = {}

local function v33(p2, p3)
	local connection = p2:Connect(function(...)
		pcall(p3, ...)
	end)

	table.insert(t4, connection)

	return connection
end
local function v35(p4, p5, p6)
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

			if t5[p4] ~= t6 then
				break
			end

			task.wait(p5 and p5 > 0 and p5 or nil)
		end
	end)
end
local function v37(p7)
	t5[p7] = nil
end
local function v38(p8, p9, p10)
	pcall(function()
		v27:Notify(p8, p9, p10 or "Info", 4)
	end)
end
local function v39(p11, p12)
	local v40 = t2.tried[p11]

	if v40 then
		if os.clock() < v40 then
			return true
		end
	end

	if p12 then
		t2.tried[p11] = os.clock() + p12
	end

	return false
end
local function v41(p13, p14)
	return tonumber(p13) or p14 or 0
end
local function v42(p15)
	local v43 = math.max(math.floor(p15), 0)
	local v44 = v43 // 3600
	local v45 = v43 % 3600 // 60
	local v46 = v43 % 60

	if v44 > 0 then
		return string.format("%dh %02dm", v44, v45)
	end

	return string.format("%dm %02ds", v45, v46)
end
local function v47()
	local Character = LocalPlayer.Character

	return Character and Character:FindFirstChild("HumanoidRootPart")
end
local function v49(p16)
	local v50 = tonumber(p16) or 0

	if v50 ~= v50 or v50 == math.huge then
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

	while math.abs(v50) >= 1000 and n1 < #t7 do
		v50 /= 1000
		n1 += 1
	end

	if math.abs(v50) >= 1000 then
		return string.format("%.2e", v50)
	end

	if n1 == 1 then
		return tostring(math.floor(v50 + 0.5))
	end

	return string.format("%.2f", v50):gsub("%.?0+$", "") .. t7[n1]
end
local function v53()
	return LocalPlayer.Character
end
local function v54()
	local v55 = v53()

	return v55 and v55:FindFirstChildOfClass("Humanoid")
end

local GrowWings = ReplicatedStorage:WaitForChild("GrowWings", 30)
local t8
local t9
local t10
local t11
local t12 = {
	cfg = nil,
	util = nil
}

do
	t12.config = function()
		if not t12.cfg then
			local ok, cfg = pcall(function()
				return require(GrowWings.Shared.Config)
			end)

			if ok and type(cfg) == "table" then
				t12.cfg = cfg
			end
		end

		return t12.cfg
	end
end

t12.utilMod = function()
	if not t12.util then
		local ok, util = pcall(function()
			return require(GrowWings.Shared.Util)
		end)

		if ok and type(util) == "table" then
			t12.util = util
		end
	end

	return t12.util
end
t12.client = function()
	local _G_

	pcall(function()
		_G_ = getrenv()._G
	end)

	local GrowWingsClient = _G_ and _G_.GrowWingsClient or _G.GrowWingsClient

	if type(GrowWingsClient) == "table" then
		return GrowWingsClient
	end

	if t12.clientCache and t12.clientCache.Store then
		return t12.clientCache
	end

	if type(getgc) == "function" and not v39("gcClient", 10) then
		for _, v in ipairs(getgc(true)) do
			if type(v) == "table" and rawget(v, "Store") then
				if not rawget(v, "Flight") or not rawget(v, "PetRender") then
					continue
				end

				t12.clientCache = v

				return v
			end
		end
	end

	return nil
end
t12.snapshot = function()
	local v70 = t12.client()
	local Snapshot = v70

	Snapshot = Snapshot and v70.Store and v70.Store.Snapshot

	if type(Snapshot) == "table" then
		return Snapshot
	end

	if not t12.storeTried then
		t12.storeTried = true
		pcall(function()
			local Store = require(GrowWings.Client.Store)

			if type(Store) == "table" then
				t12.store = Store
			end
		end)
	end

	local Snapshot2 = t12.store and t12.store.Snapshot

	if type(Snapshot2) == "table" then
		return Snapshot2
	end

	return t12.snap
end
t12.remote = function(p17)
	local Remotes = GrowWings and GrowWings:FindFirstChild("Remotes")

	return Remotes and Remotes:FindFirstChild(p17)
end
t12.fire = function(p18, ...)
	local v75 = t12.remote(p18)

	if not v75 or not v75:IsA("RemoteEvent") then
		return false
	end

	local v76 = table.pack(...)

	local function v77()
		v75:FireServer(table.unpack(v76, 1, v76.n))
	end

	return pcall(v77)
end
t12.invoke = function(p19, ...)
	local v78 = t12.remote(p19)

	if v78 then
		if v78:IsA("RemoteFunction") then
			local v79 = table.pack(...)
			local ok, result, result2 = pcall(function()
				return v78:InvokeServer(table.unpack(v79, 1, v79.n))
			end)

			if ok then
				return result, result2
			end

			return false, tostring(result)
		end
	end

	return false, "Missing"
end
t12.attr = function(p20, p21)
	local attribute = LocalPlayer:GetAttribute(p20)

	if attribute == nil then
		return p21
	end

	return attribute
end
t12.money = function()
	return tonumber(t12.attr("Money", 0)) or 0
end
t12.feathers = function()
	return tonumber(t12.attr("Feathers", 0)) or 0
end
t12.stage = function()
	return tonumber(t12.attr("Stage", 1)) or 1
end
t12.flight = function()
	return tostring(t12.attr("FlightState", "Grounded"))
end
t12.carry = function()
	local CarryCount = t12.attr("CarryCount", nil)

	if CarryCount == nil then
		local CarryingPetId = t12.attr("CarryingPetId", "")

		CarryCount = (CarryingPetId or "") ~= "" and 1 or 0
	end

	return tonumber(CarryCount) or 0, tonumber(t12.attr("CarryCap", 1)) or 1
end
t12.stamina = function()
	return tonumber(t12.attr("Stamina", 0)) or 0, tonumber(t12.attr("MaxStamina", 100)) or 100
end
t12.rarity = function(p22)
	local v86 = t12.config()
	local v87 = v86 and v86.Species[p22]

	return v87 and v87.Rarity or "Common"
end
t12.rarityIndex = function(p23)
	local v88 = t12.config()
	local RarityOrder = v88

	RarityOrder = RarityOrder and v88.RarityOrder or {}

	for i, v in ipairs(RarityOrder) do
		if v == p23 then
			return i
		end
	end

	return 0
end
t12.speciesName = function(p24)
	local v92 = t12.config()
	local ok, result = pcall(function()
		return v92.SpeciesName(p24)
	end)

	if ok then
		if type(result) == "string" then
			return result
		end
	end

	local v95 = v92 and v92.Species[p24]
	local Name = v95 and v95.Name or tostring(p24)

	return Name
end
t12.income = function(p25, p26, p27, p28)
	local ok, result = pcall(t12.config().PetIncome, p25, p26, p27, p28)

	return ok and tonumber(result) or 0
end

do
	t12.petLabel = function(p29, p30, p31)
		local ok, result = pcall(t12.config().PetDisplayName, p29, p30, p31)

		if ok and type(result) == "string" then
			return result
		end

		return t12.speciesName(p29)
	end
end

do
	t12.rarities = function()
		local v101 = t12.config()
		local t13 = {}
		local RarityOrder = v101 and v101.RarityOrder

		RarityOrder = RarityOrder or {}

		for _, v in ipairs(RarityOrder) do
			table.insert(t13, v)
		end

		return t13
	end
end

do
	t12.mutations = function()
		local v106 = t12.config()
		local t14 = {}
		local Mutations = v106 and v106.Mutations or {}

		for _, Mutation in ipairs(Mutations) do
			if Mutation.Name and Mutation.Name ~= "None" then
				table.insert(t14, Mutation.Name)
			end
		end

		return t14
	end
end

do
	t12.bands = function()
		local v111 = t12.config()

		return v111 and v111.World and v111.World.Bands or {}
	end
end

t12.zoneOf = function(p32)
	local ok, result = pcall(t12.config().ZoneAt, p32)

	return ok and result or 0
end

do
	t12.nest = function()
		local GWFeathers = workspace:FindFirstChild("GWFeathers")
		local GWNestKit = GWFeathers and GWFeathers:FindFirstChild("GWNestKit")

		if GWNestKit then
			local GWNestPrompt = GWNestKit:FindFirstChild("GWNestPrompt")

			if GWNestPrompt and GWNestPrompt:IsA("BasePart") then
				return GWNestPrompt.Position
			end

			local ok, result = pcall(function()
				return GWNestKit:GetPivot().Position
			end)

			if ok then
				return result
			end
		end

		return nil
	end
end

t12.zoneName = function(p33)
	local v119 = t12.bands()[t12.zoneOf(p33)]

	return v119 and tostring(v119.Name) or "the sky"
end

do
	t12.petInfo = function(p34)
		local Runtime = GrowWings and GrowWings:FindFirstChild("Runtime")
		local Pets = Runtime and Runtime:FindFirstChild("Pets")
		local v122 = Pets and p34 and p34 ~= ""

		v122 = v122 and Pets:FindFirstChild(tostring(p34))

		if v122 then
			return v122, v122:GetAttributes()
		end

		return nil
	end
end

t12.alive = function()
	local v123 = v54()

	return v123 ~= nil and v123.Health > 0 and v47() ~= nil
end
t12.place = function(p35, p36)
	local v124 = v53()
	local v125 = v47()

	if v124 and v125 then
		if (v125.Position - p35).Magnitude > 80 then
			t2.lastJump = os.clock()
		end

		pcall(function()
			v124:PivotTo(p36 and CFrame.lookAt(p35, p36) or CFrame.new(p35) * v125.CFrame.Rotation)
			v125.AssemblyLinearVelocity = Vector3.zero
			v125.AssemblyAngularVelocity = Vector3.zero
		end)

		return true
	end

	return false
end
t12.home = function(p37)
	t12.fire("GoNest")

	local now = os.clock()
	local v127 = t12.nest()

	while p37 and os.clock() - now < 1.5 do
		local v128 = v47()

		if v128 and v127 and (v128.Position - v127).Magnitude < 30 then
			return true
		end

		task.wait(0.1)
	end

	local v129 = t12.nest()
	local v130 = v47()

	if v129 and v130 and (v130.Position - v129).Magnitude >= 30 then
		t12.place(v129 + Vector3.new(6, 4, 0))
	end

	return true
end

local t15 = {
	note = "Off",
	target = nil,
	busy = false,
	wild = function()
		local v132 = t12.config()
		local v133 = t12.utilMod()
		local Runtime = GrowWings and GrowWings:FindFirstChild("Runtime")
		local Pets = Runtime and Runtime:FindFirstChild("Pets")

		if not v132 or not v133 or not Pets then
			return {}
		end

		local serverTimeNow = workspace:GetServerTimeNow()
		local UserId = LocalPlayer.UserId
		local t16 = {}

		for _, child in ipairs(Pets:GetChildren()) do
			local attributes = child:GetAttributes()
			local v142 = attributes.State == "Dropped" and v30("catchDropped")

			if v142 then
				local v143 = attributes.DroppedBy == UserId

				if v143 then
					local v144 = tonumber(attributes.DT0)

					v143 = serverTimeNow - (v144 or 0) < v41(v132.Rules and v132.Rules.VoluntaryDropPickupDelay, 3)
				end

				v142 = not v143
			end

			if (attributes.State == "Wild" or v142) and type(attributes.Species) == "string" and v132.Species[attributes.Species] then
				local v145 = tonumber(attributes.TutorialOwner) or 0
				local v146 = tonumber(attributes.ReservedFor) or 0
				local v147 = v145 == 0 or v145 == UserId

				if v147 then
					local Roost = attributes.Roost

					if Roost then
						Roost = (tonumber(attributes.OwnerUserId) or 0) ~= UserId
					end

					v147 = not Roost
				end

				local v149 = v146 == 0 or v146 == UserId

				if not v149 then
					v149 = serverTimeNow >= (tonumber(attributes.ReservedUntil) or 0)
				end

				if v147 and v149 then
					local ok, result = pcall(v133.PetPosition, attributes, serverTimeNow)

					if ok and typeof(result) == "Vector3" then
						local v152 = t12.rarity(attributes.Species)
						local insert = table.insert
						local v154 = t16
						local t17 = {
							id = child.Name,
							inst = child,
							A = attributes,
							pos = result,
							rarity = v152,
							rank = t12.rarityIndex(v152),
							mut = attributes.Mutation or "None",
							value = t12.income(attributes.Species, attributes.Size, attributes.Mutation)
						}
						local mine = attributes.Roost ~= nil and attributes.Roost ~= false

						if mine then
							mine = (tonumber(attributes.OwnerUserId) or 0) == UserId
						end

						t17.mine = mine
						t17.dropped = attributes.State == "Dropped"
						insert(v154, t17)
					end
				end
			end
		end

		return t16
	end,
	wanted = function(p38)
		local catchRarities = t3.catchRarities or {}

		if next(catchRarities) ~= nil and not catchRarities[p38.rarity] then
			return false
		end

		local catchMuts = t3.catchMuts or {}

		if next(catchMuts) ~= nil then
			local v159 = false

			for k in pairs(catchMuts) do
				if tostring(p38.mut):find(k, 1, true) then
					v159 = true

					break
				end
			end

			if not v159 then
				return false
			end
		end

		local v161 = v41(t3.maxZone, 0)

		if v161 > 0 and v161 < t12.zoneOf(p38.pos.Y) then
			return false
		end

		return true
	end
}
local t18 = {
	stats = function()
		local v163 = t12.config()
		local Flight = v163 and v163.Flight or {}
		local u165

		pcall(function()
			u165 = v163.WingStats(t12.attr("Species", "Sparrow"), t12.attr("WingMutation", "None"), t12.stage())
		end)

		if type(u165) ~= "table" then
			u165 = {}
		end

		local v166 = math.clamp(v41(t3.flySafety, 95), 50, 100) / 100

		return {
			h = v41(Flight.Speed, 30) * v41(u165.Speed, 1) * v166,
			up = v41(Flight.ClimbSpeed, 18) * v41(u165.Climb, 1) * v166,
			down = v41(Flight.DescendSpeed, 40) * v41(u165.Descend, 1) * v166,
			cost = v41(u165.CostMult, 1),
			radius = v41(u165.CatchRadius, 6)
		}
	end,
	launchHeight = function()
		local v167 = tonumber(t12.attr("LaunchHeight", nil))

		if v167 then
			return v167
		end

		local ok, result = pcall(t12.utilMod().UpgradeValue, "Trampoline", tonumber(t12.attr("TrampolineLevel", 0)) or 0)

		return ok and tonumber(result) or 45
	end,
	set = function(p39, p40, p41)
		local v170 = v47()

		if not v170 then
			return
		end

		local v171 = p41

		if not v171 or v171.Magnitude < 0.05 then
			v171 = v170.CFrame.LookVector * Vector3.new(1, 0, 1)
		end

		if v171.Magnitude < 0.05 then
			v171 = Vector3.new(0, 0, -1)
		end

		v170.CFrame = CFrame.lookAt(p39, p39 + v171.Unit)
		v170.AssemblyLinearVelocity = p40
		v170.AssemblyAngularVelocity = Vector3.zero
	end
}

t18.frame = function(p42, p43, p44, p45)
	local v172 = v47()

	if not v172 then
		return math.huge
	end

	local Position = v172.Position
	local v174 = p42 - Position
	local vector3 = Vector3.new(v174.X, 0, v174.Z)
	local Magnitude = vector3.Magnitude
	local v177 = Magnitude > 0.05

	if v177 then
		v177 = vector3.Unit * math.min(Magnitude, (p45 or p43.h) * p44)
	end

	local v178 = Position + (v177 or Vector3.zero) + Vector3.new(0, v174.Y > 0 and math.min(v174.Y, p43.up * p44) or math.max(v174.Y, -p43.down * p44), 0)

	t18.set(v178, (v178 - Position) / math.max(p44, 0.001), Magnitude > 0.05 and vector3 or nil)

	return (p42 - v178).Magnitude
end

do
	local function go(p46, p47, p48, p49, p50)
		local now = os.clock()

		while t2.alive and os.clock() - now < p48 do
			local v181 = p46()
			local v182 = v47()

			if not v181 then
				return false
			end

			if not v182 then
				return false
			end

			if (v181 - v182.Position).Magnitude <= p47 then
				return true
			end

			if p50 and p50() then
				return false
			end

			local v183 = math.min(RunService.Heartbeat:Wait(), 0.1)

			t18.frame(v181, t18.stats(), v183, p49)
		end

		return false
	end

	t18.go = go
end

do
	t18.trampoline = function()
		local v184 = t12.config()
		local World = v184 and v184.World or {}
		local v186 = v47()
		local v187 = v54()

		if not v186 or not v187 then
			return false
		end

		local vector3 = Vector3.new(0, v41(World.TrampolineTopY, 3) + v186.Size.Y / 2 + v187.HipHeight + 0.3, 0)

		if (v186.Position - vector3).Magnitude > 4 then
			local vector32 = Vector3.new(v186.Position.X, vector3.Y, v186.Position.Z)

			if math.abs(v186.Position.Y - vector3.Y) > 6 then
				t18.go(function()
					return vector32
				end, 2, 15, 22)
			end

			t18.go(function()
				return vector3
			end, 2, 30, 22)
		end

		if v47() then
			t18.set(vector3, Vector3.zero, nil)

			return true
		end

		return false
	end
end

do
	t18.launch = function(p51)
		if not t18.trampoline() then
			return false
		end

		task.wait(0.25)
		t12.fire("Launch")

		local v190 = t12.config()
		local Flight = v190 and v190.Flight or {}
		local v192 = v41(Flight.LaunchGravity, 80) * v41(Flight.TrampolineKick, 1.5) * (1 + (tonumber(t12.attr("T_ExpressLaunch", 0)) or 0)) ^ 2
		local v193 = math.sqrt(2 * v192 * t18.launchHeight())
		local v194 = v47()

		if not v194 then
			return false
		end

		local Y = v194.Position.Y
		local v196 = t18.stats()
		local n2 = 0

		while true do
			if not t2.alive or not (n2 < v193 / v192) then
				return true
			end

			local v198 = math.min(RunService.Heartbeat:Wait(), 0.1)

			n2 += v198

			local v199 = v47()

			if not v199 then
				break
			end

			local v200 = Y + v193 * n2 - 0.5 * v192 * n2 * n2
			local v201 = p51 and p51()

			if v201 and v201.Y < v200 - 3 then
				return true
			end

			local Position = v199.Position
			local vector3 = Vector3.zero

			if v201 then
				local vector32 = Vector3.new(v201.X - Position.X, 0, v201.Z - Position.Z)

				if vector32.Magnitude > 0.5 then
					vector3 = vector32.Unit * math.min(vector32.Magnitude, v196.h * v198)
				end
			end

			t18.set(Vector3.new(Position.X + vector3.X, v200, Position.Z + vector3.Z), Vector3.new(vector3.X / v198, v193 - v192 * n2, vector3.Z / v198), vector3.Magnitude > 0.01 and vector3 or nil)
		end

		return false
	end
end

do
	local t19 = {
		list = nil,
		at = 0,
		surface = function(p52)
			local ok, result, result2 = pcall(function()
				return p52:GetBoundingBox()
			end)

			if not ok then
				return nil
			end

			local raycastParams = RaycastParams.new()

			raycastParams.FilterType = Enum.RaycastFilterType.Include
			raycastParams.FilterDescendantsInstances = { p52 }

			local Position

			for _, v in ipairs({
				Vector3.zero,
				Vector3.new(result2.X * 0.2, 0, 0),
				Vector3.new(-result2.X * 0.2, 0, 0),
				Vector3.new(0, 0, result2.Z * 0.2),
				Vector3.new(0, 0, -result2.Z * 0.2)
			}) do
				local hit = workspace:Raycast(result.Position + v + Vector3.new(0, result2.Y / 2 + 10, 0), Vector3.new(0, -(result2.Y + 30), 0), raycastParams)

				if hit and hit.Normal.Y > 0.7 and (not Position or hit.Position.Y < Position.Y) then
					Position = hit.Position
				end
			end

			local v214 = Position and Position + Vector3.new(0, 3.5, 0) or nil

			return v214
		end
	}

	t19.scan = function()
		if t19.list then
			if os.clock() - t19.at < 120 then
				return t19.list
			end
		end

		local list = {}
		local GrowWingsWorld = workspace:FindFirstChild("GrowWingsWorld")
		local Islands = GrowWingsWorld and GrowWingsWorld:FindFirstChild("Islands")
		local children = Islands and Islands:GetChildren() or {}

		for _, child in ipairs(children) do
			if child:IsA("Model") or child:IsA("BasePart") then
				local v221 = t19.surface(child)

				if v221 then
					table.insert(list, {
						name = child.Name,
						pos = v221
					})
				end
			end
		end

		local now = os.clock()

		t19.list = list
		t19.at = now

		return list
	end
	t19.cost = function(p53, p54, p55)
		local Magnitude = Vector3.new(p54.X - p53.X, 0, p54.Z - p53.Z).Magnitude

		return (math.max(0, p54.Y - p53.Y) * 1.67 + Magnitude * 0.28 + math.max(0, p53.Y - p54.Y) * 0.02 + 6) * p55
	end
	t19.reach = function(p56, p57, p58, p59)
		local v224 = t19.scan()
		local t20 = {}
		local t21 = {}

		for i, v in ipairs(v224) do
			if t19.cost(p56, v.pos, p59) <= p57 * 0.85 then
				t20[i] = { v.pos }
				table.insert(t21, i)
			end
		end

		local n3 = 1

		while n3 <= #t21 do
			local v230 = t21[n3]

			n3 += 1

			for i, v in ipairs(v224) do
				if not t20[i] and t19.cost(v224[v230].pos, v.pos, p59) <= p58 * 0.85 then
					local v233 = table.clone(t20[v230])

					table.insert(v233, v.pos)
					t20[i] = v233
					table.insert(t21, i)
				end
			end
		end

		return t20, v224
	end
	t15.origin = function()
		local v234 = v47()
		local Position = v234 and v234.Position

		Position = Position or Vector3.zero

		if t12.flight() == "Grounded" and Vector3.new(Position.X, 0, Position.Z).Magnitude < 220 and Position.Y < 40 then
			return Vector3.new(0, 3 + t18.launchHeight(), 0), true
		end

		return Position, false
	end
	t15.plan = function(p60, p61, p62, p63)
		local v236, v237 = t12.stamina()
		local v238 = t15.origin()

		if t19.cost(v238, p60.pos, p61.cost) <= v236 * 0.85 then
			return {}
		end

		if not v30("islandHop") then
			return nil
		end

		if not p62 then
			p62, p63 = t19.reach(v238, v236, v237, p61.cost)
		end

		local v239

		for k, v in pairs(p62) do
			if t19.cost(p63[k].pos, p60.pos, p61.cost) <= v237 * 0.85 and (not v239 or #v < #v239) then
				v239 = v
			end
		end

		return v239
	end
	t15.radius = function(p64)
		local v242 = t12.config()
		local CatchRadiusFor = v242.CatchRadiusFor
		local ok, result = pcall(CatchRadiusFor, p64.A and p64.A.Species, p64.A and p64.A.Size)

		return math.max((ok and tonumber(result) or 6) * 0.8, 3)
	end
	t15.score = function(p65)
		local v246 = p65.mine and 2e300 or 0
		local v247 = p65.dropped and 1e300

		return v246 + (v247 or 0) + p65.value
	end
	t15.best = function()
		local v248
		local n4 = -1
		local v250 = t18.stats()

		t15.outOfReach = 0

		local v251
		local v252

		if v30("islandHop") then
			local v253, v254 = t12.stamina()

			v251, v252 = t19.reach(t15.origin(), v253, v254, v250.cost)
		end

		for _, v in ipairs(t15.wild()) do
			if (v.mine or t15.wanted(v)) and not v39("skip:" .. v.id, nil) then
				v.plan = t15.plan(v, v250, v251, v252)

				if v.plan then
					local v257 = t15.score(v)

					if n4 < v257 or v257 == n4 and v248 and v248.rank < v.rank then
						v248 = v
						n4 = v257
					end
				else
					t15.outOfReach += 1
				end
			end
		end

		return v248
	end
end

t15.posOf = function(p66)
	local v258 = t12.utilMod()

	if v258 and p66 then
		if p66.Parent then
			local attributes = p66:GetAttributes()

			if attributes.State ~= "Wild" and attributes.State ~= "Dropped" then
				return nil
			end

			local ok, result = pcall(v258.PetPosition, attributes, workspace:GetServerTimeNow())

			return ok and result or nil
		end
	end

	return nil
end
t15.go = function(p67)
	if not v47() then
		return false
	end

	local v262 = t12.carry()

	local function v263()
		return t15.posOf(p67.inst)
	end

	if not v263() then
		return false
	end

	local v264 = t18.stats()
	local v265 = table.clone(p67.plan or t15.plan(p67, v264) or {})

	local function v266()
		return v265[1] or v263()
	end

	local _, v268 = t15.origin()

	if v268 and v266() then
		local Y = v266().Y

		if v47().Position.Y + 8 < Y then
			t15.note = "Launching off the trampoline"
			t18.launch(v266)
		end
	end

	while true do
		if #v265 > 0 and t2.alive then
			local v270 = v265[1]

			t15.note = "Flying to an island to refuel (" .. #v265 .. " stop" .. (#v265 == 1 and "" or "s") .. " left)"

			if not t18.go(function()
				return v270
			end, 4, 120, nil, function()
				return t12.flight() == "Exhausted"
			end) then
				break
			end

			t18.set(v270, Vector3.zero, nil)
			t15.note = "Refueling stamina on an island"

			local now = os.clock()
			local v272 = v47()

			if v272 then
				v272.AssemblyLinearVelocity = Vector3.zero
			end

			while t2.alive and os.clock() - now < 60 do
				local v273, v274 = t12.stamina()

				if v274 * 0.95 <= v273 then
					break
				end

				RunService.Heartbeat:Wait()
				t18.set(v270, Vector3.zero, nil)
			end

			table.remove(v265, 1)

			continue
		end

		local v275 = t15.radius(p67)
		local n5 = 0
		local now = os.clock()

		while true do
			if t2.alive and os.clock() - now < 90 then
				local v278 = v263()
				local v279 = v47()

				if not v278 then
					return t12.carry() > v262
				end

				if not v279 then
					return t12.carry() > v262
				end

				if t12.flight() == "Exhausted" then
					t15.note = "Ran out of stamina"

					return t12.carry() > v262
				end

				if (v278 - v279.Position).Magnitude <= v275 and os.clock() - n5 > 0.25 then
					n5 = os.clock()
					t12.fire("Catch", p67.id)
				end

				if v262 < t12.carry() then
					break
				end

				local v280 = math.min(RunService.Heartbeat:Wait(), 0.1)

				t18.frame(v278, v264, v280)

				continue
			end

			return t12.carry() > v262
		end

		return true
	end

	return false
end
t15.rest = function()
	local v281, v282 = t12.stamina()
	local v283 = math.clamp(v41(t3.restAt, 35), 5, 100) / 100
	local v284 = t12.flight()

	if v284 ~= "Exhausted" and (v284 ~= "Grounded" or v282 * v283 <= v281) then
		return false
	end

	t15.note = "Resting to get stamina back (" .. math.floor(v281) .. " / " .. math.floor(v282) .. ")"
	t12.home(true)

	local now = os.clock()

	while true do
		if t2.alive and v30("autoCatch") and os.clock() - now < 30 then
			local v286, v287 = t12.stamina()

			if not (v287 * v283 <= v286) or t12.flight() == "Exhausted" then
				task.wait(0.5)

				continue
			end

			break
		end

		break
	end

	return true
end

local function bank()
	local v289 = t12.carry()

	if v289 <= 0 then
		return true
	end

	local v290 = v289 == 1 and ""

	t15.note = "Taking " .. v289 .. " pet" .. (v290 or "s") .. " home"
	t12.home(true)

	local now = os.clock()

	while t12.carry() > 0 and os.clock() - now < 5 and t2.alive do
		task.wait(0.15)
	end

	if t12.carry() > 0 then
		local v292 = t12.nest()

		if v292 then
			t18.go(function()
				return v292 + Vector3.new(0, 4, 0)
			end, 6, 120, nil, function()
				return t12.carry() == 0
			end)
		end

		task.wait(1)
	end

	local v293 = t12.carry() == 0

	if v293 then
		t15.homeTasks()
	end

	return v293
end

t15.bank = bank
t15.homeTasks = function()
	if v30("autoFeathers") and #t10.list() > 0 then
		t10.collect(true)
	end

	if v30("autoMolt") and not v39("molt", 4) then
		t9.molt()
	end

	if t12.flight() == "Grounded" then
		if v30("autoSell") and not v39("sell", 20) then
			pcall(t11.autoSell)
		end

		if v30("autoPen") and not v39("penBest", 30) then
			pcall(t11.penBest)
		end

		if v30("autoWings") and not v39("wings", 30) then
			pcall(t9.wear, true)
		end
	end
end
t15.step = function()
	if not v30("autoCatch") or t15.busy then
		return
	end

	if not t12.alive() then
		t15.note = "Waiting to respawn"

		return
	end

	t15.busy = true

	local ok, result = pcall(function()
		local v296, v297 = t12.carry()

		if v297 <= v296 then
			t15.bank()

			return
		end

		if t15.rest() then
			return
		end

		local v298 = os.clock() - (t2.lastJump or -1e9)

		if v298 < 62 then
			t15.note = "Waiting " .. math.ceil(62 - v298) .. "s after a teleport so the game doesn't block catches"

			return
		end

		local v299 = t15.best()

		if v299 then
			t15.target = v299
			t15.note = "Catching " .. t12.petLabel(v299.A.Species, v299.A.Size, v299.mut) .. " (" .. v299.rarity .. ", $" .. v49(v299.value) .. "/s)"

			if t15.go(v299) then
				t2.caught += 1
				t2.byRarity[v299.rarity] = (t2.byRarity[v299.rarity] or 0) + 1

				local v300, v301 = t12.carry()

				if v301 <= v300 then
					t15.bank()
				end
			else
				t2.tried["skip:" .. v299.id] = os.clock() + 20
				t15.note = "Couldn't catch that one, picking another"
			end

			t15.target = nil

			return
		end

		local note = (t15.outOfReach or 0) > 0

		if note then
			note = "All " .. t15.outOfReach .. " pets you want are too far for your stamina" .. (v30("islandHop") and "" or ", turn on island refuel")
		end

		t15.note = note or "No wild pets you want are flying right now"

		if v296 > 0 then
			t15.bank()
		end
	end)

	t15.busy = false

	if not ok then
		t15.note = "Error: " .. tostring(result):sub(1, 80)
	end
end
t15.count = function()
	local v303 = t15.wild()
	local n6 = 0

	for _, v in ipairs(v303) do
		if t15.wanted(v) then
			n6 += 1
		end
	end

	return #v303, n6
end
t10 = {
	note = "Idle"
}
t9 = {
	note = "Idle",
	cost = function()
		local v307 = t12.config()
		local v308 = t12.stage()

		if not v307 or v308 >= #v307.Stages then
			return nil
		end

		local ok, result = pcall(v307.Stage, v308 + 1)

		return ok and result and tonumber(result.Cost) or nil
	end
}

do
	t9.molt = function()
		local v311 = t9.cost()

		if not v311 then
			t9.note = "Your wings are fully grown"

			return false
		end

		if t12.feathers() < v311 then
			t9.note = "Need " .. v49(v311 - t12.feathers()) .. " more feathers"

			return false
		end

		if t12.carry() > 0 then
			t15.bank()

			if t12.carry() > 0 then
				t9.note = "Bank your pet first"

				return false
			end
		end

		local v312 = v47()
		local v313 = t12.nest()

		if v312 then
			if v313 then
				if (v312.Position - v313).Magnitude > 40 or t12.flight() ~= "Grounded" then
					t12.home(true)
					task.wait(0.5)
					v313 = t12.nest()
				end
			end
		end

		local v314 = v47()

		if v314 and v313 and (v314.Position - v313).Magnitude > 6 then
			t12.place(v313 + Vector3.new(0, 3, 3), v313)
			task.wait(0.4)
		end

		t9.note = "Growing your wings"

		local v315 = t12.stage()

		t12.fire("Molt")

		local GWFeathers = workspace:FindFirstChild("GWFeathers")
		local v317 = GWFeathers
		local GWNestKit = v317 and GWFeathers:FindFirstChild("GWNestKit")
		local GrowPrompt = GWNestKit and GWNestKit:FindFirstChild("GrowPrompt", true)

		if GrowPrompt and GrowPrompt:IsA("ProximityPrompt") and type(fireproximityprompt) == "function" then
			task.delay(0.6, function()
				if t12.stage() == v315 then
					pcall(fireproximityprompt, GrowPrompt)
				end
			end)

			local now = os.clock()

			while t12.stage() == v315 and os.clock() - now < 10 do
				task.wait(0.25)
			end
		else
			local now = os.clock()

			while t12.stage() == v315 and os.clock() - now < 10 do
				task.wait(0.25)
			end
		end

		if not (v315 < t12.stage()) then
			t9.note = "The molt didn't start, trying again soon"

			return false
		end

		t2.molts += 1
		t9.note = "Grew to stage " .. t12.stage()

		if v30("hookMolt") then
			task.spawn(t8.send, "Wings Grew!", "**" .. LocalPlayer.DisplayName .. "** grew their wings to **stage " .. t12.stage() .. "**.", 2278750)
		end

		return true
	end
end

t9.ready = function()
	local v322 = t9.cost()

	return v322 ~= nil and t12.feathers() >= v322
end
t9.step = function()
	if not v30("autoMolt") then
		return
	end

	if not t9.ready() then
		local v323 = t9.cost()

		t9.note = v323 and "Need " .. v49(v323 - t12.feathers()) .. " more feathers" or "Your wings are fully grown"

		return
	end

	if not t15.busy then
		if not v39("molt", 6) then
			t15.busy = true
			pcall(t9.molt)
			t15.busy = false

			return
		end
	end
end
t9.text = function()
	local v324 = t9.cost()
	local v325 = t12.feathers()
	local v327 = t12.stage()
	local t22 = { "Wing Stage: " .. v327 .. " / " .. #(t12.config() and t12.config().Stages or {}) }

	if v324 then
		local v328 = math.clamp(v325 / math.max(v324, 1), 0, 1)

		table.insert(t22, "Feathers: " .. v49(v325) .. " / " .. v49(v324) .. "  (" .. math.floor(v328 * 100) .. "%)")
		table.insert(t22, v328 >= 1 and "Ready to grow!" or "Need " .. v49(v324 - v325) .. " more feathers")
	else
		table.insert(t22, "Fully grown!")
	end

	table.insert(t22, "Grown This Session: " .. t2.molts)
	table.insert(t22, "Now: " .. t9.note)

	return table.concat(t22, "\n")
end

do
	t9.bestPet = function()
		local v329 = t12.config()
		local v330 = t12.snapshot()

		if not v329 or not v330 or type(v330.Pets) ~= "table" then
			return nil
		end

		local v331
		local n7 = -1

		for _, pet in ipairs(v330.Pets) do
			local ok, result = pcall(v329.WingScore, pet.S, pet.M)
			local v337 = ok and tonumber(result) or 0

			if n7 < v337 then
				v331 = pet
				n7 = v337
			end
		end

		return v331, n7
	end
end

t9.wear = function(p68)
	local v338 = t12.config()
	local v339 = t12.snapshot()
	local v340, v341 = t9.bestPet()

	if not v338 or not v339 or not v340 then
		return false, "No pets yet"
	end

	if v339.Equipped == v340.Id then
		return false, "Already wearing your best wings"
	end

	local ok, result = pcall(v338.WingScore, t12.attr("Species", "Sparrow"), t12.attr("WingMutation", "None"))

	if ok and tonumber(result) and v341 <= result then
		return false, "Your current wings are already the best"
	end

	if t12.flight() ~= "Grounded" then
		if p68 then
			return false, "Not on the ground"
		end

		t12.home(true)
		task.wait(1)
	end

	local PetAction, v345 = t12.invoke("PetAction", "Equip", v340.Id)

	if PetAction then
		t9.note = "Now wearing " .. t12.petLabel(v340.S, v340.Z, v340.M) .. " wings"

		return true
	end

	return false, v345
end
t10.list = function()
	local t23 = {}
	local GWFeathers = workspace:FindFirstChild("GWFeathers")
	local OutlinedGroup = GWFeathers and GWFeathers:FindFirstChild("OutlinedGroup")
	local children = OutlinedGroup and OutlinedGroup:GetChildren() or {}

	for _, child in ipairs(children) do
		if child.Name == "GWFeather" then
			local ok, result = pcall(function()
				return child:GetPivot().Position
			end)

			if ok then
				table.insert(t23, {
					inst = child,
					pos = result
				})
			end
		end
	end

	for _, v in ipairs({
		workspace:FindFirstChild("GWSkyFeathers"),
		GWFeathers
	}) do
		if v then
			for _, child in ipairs(v:GetChildren()) do
				if child:IsA("Model") then
					if child.Name == "Feather" or child.Name == "GWSkyFeather" then
						local ok, result = pcall(function()
							return child:GetPivot().Position
						end)

						if ok then
							table.insert(t23, {
								inst = child,
								pos = result
							})
						end
					end
				end
			end
		end
	end

	return t23
end

do
	t10.collect = function(p69)
		if not p69 and (t15.busy or t12.carry() > 0) then
			return 0
		end

		local v360 = t10.list()

		if #v360 == 0 then
			t10.note = "No feathers waiting"

			return 0
		end

		local v361 = t12.feathers()
		local v362 = v47()
		local Position = v362 and v362.Position
		local n8 = 0

		for _, v in ipairs(v360) do
			if not t2.alive then
				break
			end

			if v.inst.Parent then
				t12.place(v.pos + Vector3.new(0, 2, 0))
				n8 += 1
				task.wait(0.12)
			end
		end

		task.wait(0.3)

		local v367 = t12.feathers() - v361

		if v367 > 0 then
			t2.feathers += v367
		end

		t10.note = "Picked up " .. v49(math.max(v367, 0)) .. " feathers"

		if Position and not (p69 or v30("autoCatch")) then
			t12.place(Position)
		end

		return n8
	end
end

t11 = {
	note = "Idle",
	list = function()
		local v368 = t12.snapshot()

		return v368 and type(v368.Pets) == "table" and v368.Pets or {}
	end,
	inPen = function()
		local v369 = t12.snapshot()
		local t24 = {}

		if v369 and type(v369.Pen) == "table" then
			for _, v in pairs(v369.Pen) do
				t24[v] = true
			end
		end

		return t24
	end,
	penBest = function()
		local PetAction, v374 = t12.invoke("PetAction", "PenBest")
		local note = PetAction and "Put your best pets in the pen"

		if not note then
			note = tostring(v374 or "Couldn't update the pen")
		end

		t11.note = note

		return PetAction
	end
}

do
	t11.sizeName = function(p70)
		local ok, result = pcall(t12.config().SizeInfo, p70)

		if ok and type(result) == "table" and result.Name then
			return tostring(result.Name)
		end

		return tostring(p70)
	end
end

t11.sizes = function()
	local v378 = t12.config()
	local t25 = {}
	local v380, v381, v382 = ipairs(v378 and v378.Sizes or {})
	local v383 = geniter(v380, v381, v382)
	local v384 = table.pack(v383())

	if v384[1] then
		local v385 = v384[3]

		while true do
			table.insert(t25, tostring(v385.Name))

			local v386 = table.pack(v383())

			if v386[1] then
				v385 = v386[3]
			else
				break
			end
		end
	end

	return t25
end
t11.value = function(p71)
	return t12.income(p71.S, p71.Z, p71.M, p71.I)
end

do
	t11.sellPrice = function(p72)
		local v387 = t12.config()

		return t11.value(p72) * v41(v387 and v387.Pets and v387.Pets.ReleaseRefundSeconds, 30)
	end
end

t11.label = function(p73)
	return t12.petLabel(p73.S, p73.Z, p73.M)
end
t11.protected = function(p74)
	local v388 = t12.snapshot()
	local v389 = t12.config()

	if p74.L then
		return "Favorite"
	end

	if v388 then
		if v388.Equipped == p74.Id then
			return "Your wings"
		end
	end

	if t11.inPen()[p74.Id] then
		return "In your pen"
	end

	local ok, result = pcall(v389.IsAscended, p74.M)

	if ok and result or p74.Locked then
		return "Locked"
	end

	return nil
end

do
	t11.full = function()
		local v392 = t12.snapshot()
		local v393 = v392 and tonumber(v392.InventoryCap)

		return v393 ~= nil and v393 - 1 <= #t11.list()
	end
end

t11.sellable = function()
	local sellRarities = t3.sellRarities or {}

	if next(sellRarities) == nil then
		return {}
	end

	local sellSizes = t3.sellSizes or {}
	local v396 = v41(t3.sellUnder, 0)
	local v397 = t11.list()
	local t26 = {}
	local v399 = math.floor(v41(t3.sellKeepBest, 0))

	if v399 > 0 then
		local v400 = table.clone(v397)

		table.sort(v400, function(p75, p76)
			return t11.value(p75) > t11.value(p76)
		end)

		for i = 1, math.min(v399, #v400) do
			t26[v400[i].Id] = true
		end
	end

	local t27 = {}

	for _, v in ipairs(v397) do
		local v405 = v.M ~= nil and v.M ~= "None"

		if sellRarities[t12.rarity(v.S)] and not (t26[v.Id] or t11.protected(v) or not not v30("sellKeepMuts") and v405) then
			if next(sellSizes) ~= nil then
				if not sellSizes[t11.sizeName(v.Z)] then
					continue
				end
			end

			if v396 <= 0 or t11.value(v) < v396 then
				table.insert(t27, v)
			end
		end
	end

	table.sort(t27, function(p77, p78)
		return t11.value(p77) < t11.value(p78)
	end)

	return t27
end

do
	t11.sellIds = function(p79)
		if #p79 == 0 then
			return 0
		end

		local t28 = {}
		local n9 = 0

		for i, v in ipairs(p79) do
			if i > 50 then
				break
			end

			table.insert(t28, v.Id)
			n9 += t11.sellPrice(v)
		end

		local PetAction, v411 = t12.invoke("PetAction", "SellMany", t28)

		if not PetAction then
			t11.note = type(v411) == "string" and v411 or "Couldn't sell"

			return 0
		end

		t2.sold += #t28
		t2.soldValue += n9

		local v412 = #t28
		local v413 = #t28 == 1 and ""

		t11.note = "Sold " .. v412 .. " pet" .. (v413 or "s") .. " for about $" .. v49(n9)

		return #t28
	end
end

t11.sellOne = function(p80)
	for _, v in ipairs(t11.list()) do
		if v.Id == p80 then
			local v416 = t11.protected(v)

			if v416 then
				return false, "Can't sell that pet: " .. v416
			end

			if t12.flight() ~= "Grounded" then
				t12.home(true)
				task.wait(1)
			end

			return t11.sellIds({ v }) > 0, t11.note
		end
	end

	return false, "That pet is gone, refresh the list"
end

do
	t11.sell = function(p81)
		local v417 = t11.sellable()

		if #v417 == 0 then
			t11.note = "Nothing to sell"

			return 0
		end

		if t12.flight() ~= "Grounded" then
			if p81 then
				return 0
			end

			t12.home(true)
			task.wait(1)
		end

		local n10 = 0

		while #v417 > 0 and n10 < 500 do
			local v419 = t11.sellIds(v417)

			if v419 <= 0 then
				break
			end

			n10 += v419
			task.wait(0.4)
			v417 = t11.sellable()
		end

		if n10 > 0 then
			t11.note = "Sold " .. n10 .. " pet" .. (n10 == 1 and "" or "s")
		end

		return n10
	end
end

t11.autoSell = function()
	if v30("sellWhenFull") then
		if not t11.full() then
			return 0
		end
	end

	return t11.sell(true)
end
t11.favWanted = function(p82)
	if (t3.favRarities or {})[t12.rarity(p82.S)] then
		return true
	end

	return v30("favMuts") and p82.M ~= nil and p82.M ~= "None"
end
t11.autoFav = function()
	local n11 = 0

	for _, v in ipairs(t11.list()) do
		if n11 >= 5 then
			break
		end

		if not v.L and t11.favWanted(v) and not v39("fav:" .. tostring(v.Id), 20) then
			if t12.invoke("PetAction", "Lock", v.Id) then
				n11 += 1
			end

			task.wait(0.3)
		end
	end

	if n11 > 0 then
		t11.note = "Favorited " .. n11 .. " pets"
	end

	return n11
end
t11.potions = function()
	return math.max(0, math.floor(tonumber(t12.attr("MutationPotions", 0)) or 0))
end

do
	t11.potionTarget = function()
		local v423
		local n12 = -1

		for _, v in ipairs(t11.list()) do
			if v.M == nil or v.M == "None" then
				local v427 = t12.income(v.S, v.Z, v.M, v.I)

				if n12 < v427 then
					v423 = v
					n12 = v427
				end
			end
		end

		return v423
	end
end

t11.usePotion = function()
	if t11.potions() <= 0 then
		t11.note = "No mutation potions left"

		return false
	end

	local v428 = t11.potionTarget()

	if not v428 then
		t11.note = "All your pets already have a mutation"

		return false
	end

	local Potion, v430 = t12.invoke("Potion", "Use", v428.Id)

	if Potion then
		t11.note = "Used a potion on " .. t12.petLabel(v428.S, v428.Z, v428.M)

		return true
	end

	t11.note = type(v430) == "string" and v430 or "Couldn't use a potion"

	return false
end
t11.storageCost = function()
	local v431 = t12.config()
	local v432 = t12.snapshot()

	if not v431 or not v432 then
		return nil, 0
	end

	local v433 = tonumber(v432.StorageBuys) or 0
	local ok, result = pcall(function()
		return v431.StorageCost(v433, v431.BestPenIncome(v432.Pets, v432.PenSlots or 0))
	end)
	local v436 = ok and tonumber(result) or nil

	return v436, v433
end
t11.buyStorage = function()
	local v437, v438 = t11.storageCost()

	if not v437 then
		return false, "Storage is maxed"
	end

	if t12.money() - v437 < v41(t3.keepMoney, 0) then
		return false, "Need $" .. v49(v437) .. " for more storage"
	end

	local PetAction, v440 = t12.invoke("PetAction", "Storage", v438)

	if PetAction then
		t11.note = "Bought more pet storage"
		t2.upgrades += 1

		return true
	end

	return false, type(v440) == "string" and v440 or "Couldn't buy storage"
end
t11.text = function()
	local v441 = t11.list()
	local v442 = t12.snapshot()
	local InventoryCap = v442 and v442.InventoryCap
	local n13 = 0

	for _ in pairs(t11.inPen()) do
		n13 += 1
	end

	return "Pets: " .. #v441 .. (InventoryCap and " / " .. tostring(InventoryCap) or "") .. "\nIn Pen: " .. n13 .. " / " .. tostring(v442 and v442.PenSlots or "?") .. "\nIncome: $" .. v49(t12.attr("IncomePerSec", 0)) .. "/s\nNow: " .. t11.note
end

local t29 = {
	note = "Idle",
	LIST = {
		{
			key = "Training",
			name = "Wing Training",
			attr = "TrainingLevel"
		},
		{
			key = "Trampoline",
			name = "Trampoline Power",
			attr = "TrampolineLevel"
		},
		{
			key = "Pens",
			name = "Pen Slots",
			attr = "PenLevel"
		}
	},
	cost = function(p83)
		local v447 = t12.utilMod()
		local UpgradeCost = v447.UpgradeCost
		local key = p83.key
		local ok, result = pcall(UpgradeCost, key, tonumber(t12.attr(p83.attr, 0)) or 0)

		return ok and tonumber(result) or nil
	end
}

t29.buy = function(p84)
	local v452 = t29.cost(p84)

	if not v452 then
		return false, p84.name .. " is maxed"
	end

	if t12.money() - v452 < v41(t3.keepMoney, 0) then
		return false, "Not enough cash for " .. p84.name
	end

	local Upgrade, v454 = t12.invoke("Upgrade", p84.key)

	if Upgrade then
		t2.upgrades += 1
		t29.note = "Bought " .. p84.name

		return true
	end

	return false, tostring(v454 or "Couldn't buy")
end
t29.step = function()
	local upgradePicks = t3.upgradePicks or {}
	local v456
	local huge = math.huge

	for _, v in ipairs(t29.LIST) do
		if next(upgradePicks) == nil or upgradePicks[v.name] then
			local v460 = t29.cost(v)

			if v460 and v460 < huge then
				v456 = v
				huge = v460
			end
		end
	end

	local ok = not v456

	if not ok then
		local v462 = t12.money() - huge

		ok = not (v41(t3.keepMoney, 0) <= v462)
	end

	if ok then
		if v456 then
			t29.note = "Saving $" .. v49(huge) .. " for " .. v456.name
		else
			t29.note = "Everything you picked is maxed"
		end
	else
		local v463, v464 = t29.buy(v456)

		if not v463 then
			t29.note = tostring(v464)
		end
	end
end
t29.text = function()
	local t30 = {}

	for _, v in ipairs(t29.LIST) do
		local v468 = t29.cost(v)
		local insert = table.insert
		local v470 = t30
		local name = v.name

		insert(v470, name .. ": level " .. tostring(t12.attr(v.attr, 0)) .. "  (" .. (v468 and "$" .. v49(v468) or "maxed") .. ")")
	end

	table.insert(t30, "Now: " .. t29.note)

	return table.concat(t30, "\n")
end

local t31 = {
	note = "Idle"
}
local t32

t32 = {
	note = "Idle",
	SPINES = {
		Wings = "Wing Training",
		Launch = "Trampoline",
		Nest = "Nest"
	},
	cfg = function()
		local v474 = t12.config()

		return v474 and v474.SkyTree
	end,
	owned = function()
		local t33 = {}

		for match in string.gmatch(tostring(t12.attr("TreeOwned", "")), "[^,]+") do
			t33[match] = true
		end

		return t33
	end,
	ups = function()
		return {
			Training = t12.attr("TrainingLevel", 0),
			Trampoline = t12.attr("TrampolineLevel", 0),
			Pens = t12.attr("PenLevel", 0)
		}
	end,
	category = function(p85)
		if p85.Kind == "Spine" then
			return t32.SPINES[p85.Spine] or tostring(p85.Spine)
		end

		if p85.Kind == "Cap" then
			return "Capstones"
		end

		if p85.Kind == "Bridge" then
			return "Bridges"
		end

		return tostring(p85.Branch or "Other")
	end
}

do
	t32.categories = function()
		local v477 = t32.cfg()
		local t34 = {
			"Wing Training",
			"Trampoline",
			"Nest"
		}
		local t35 = {
			["Wing Training"] = true,
			Trampoline = true,
			Nest = true
		}
		local List = v477 and v477.List or {}

		for _, v in ipairs(List) do
			if v.Kind == "Branch" then
				local v483 = t32.category(v)

				if not t35[v483] then
					t35[v483] = true
					table.insert(t34, v483)
				end
			end
		end

		table.insert(t34, "Bridges")
		table.insert(t34, "Capstones")

		return t34
	end
end

t32.nodes = function()
	local v484 = t32.cfg()
	local v485 = t12.config()
	local t36 = {}

	if not v484 or not v485 then
		return t36, 0, 0
	end

	local v487 = t32.owned()
	local v488 = t32.ups()
	local v489 = tonumber(t12.attr("BestY", 0)) or 0
	local n14 = 0
	local n15 = 0
	local List = v484.List

	List = List or {}

	for _, v in ipairs(List) do
		if v.Kind ~= "Start" then
			n15 += 1

			local ok, result = pcall(v484.Owns, v, v487, v488)

			if ok and result then
				n14 += 1
			else
				local ok2, result2 = pcall(v485.NodeHidden, v)
				local ok3, result3 = pcall(v484.CanReach, v, v487, v488)
				local ok4, result4 = pcall(v485.NodeLockZone, v, v489)
				local ok5, result5 = pcall(function()
					return v484.Price(v, v484.CreepFor(v, v487))
				end)
				local insert = table.insert
				local v506 = t36
				local t37 = {
					node = v,
					cat = t32.category(v)
				}
				local price = ok5 and tonumber(result5) or tonumber(v.Cost)

				t37.price = price or math.huge
				t37.hidden = ok2 and result2 == true
				t37.reach = ok3 and result3 == true
				t37.lock = ok4 and result4 or nil
				insert(v506, t37)
			end
		end
	end

	return t36, n14, n15
end
t32.buyable = function(p86)
	local treeCats = t3.treeCats or {}
	local t38 = {}
	local v511 = t32.nodes()

	for _, v in ipairs(v511) do
		if v.reach and not (v.hidden or v.lock) then
			if p86 then
				if next(treeCats) ~= nil and not treeCats[v.cat] then
					continue
				end
			end

			table.insert(t38, v)
		end
	end

	table.sort(t38, function(p87, p88)
		return p87.price < p88.price
	end)

	return t38
end
t32.label = function(p89)
	return tostring(p89.node.Name) .. " (" .. p89.cat .. ") - $" .. v49(p89.price)
end
t32.buy = function(p90)
	if t12.money() - p90.price < v41(t3.keepMoney, 0) then
		return false, "Need $" .. v49(p90.price) .. " for " .. tostring(p90.node.Name)
	end

	local Upgrade, v515

	if p90.node.Kind == "Spine" then
		Upgrade, v515 = t12.invoke("Upgrade", p90.node.Upgrade)
	else
		Upgrade, v515 = t12.invoke("SkyTree", "Buy", p90.node.Id)
	end

	if Upgrade then
		t2.upgrades += 1
		t32.note = "Bought " .. tostring(p90.node.Name)

		return true
	end

	return false, type(v515) == "string" and v515 or "Couldn't buy " .. tostring(p90.node.Name)
end
t32.step = function()
	local v516 = t32.buyable(true)[1]

	if not v516 then
		t32.note = "Nothing left to buy in what you picked"

		return false
	end

	if t12.money() - v516.price < v41(t3.keepMoney, 0) then
		t32.note = "Saving $" .. v49(v516.price) .. " for " .. tostring(v516.node.Name)

		return false
	end

	local v517, v518 = t32.buy(v516)

	if not v517 then
		t32.note = tostring(v518)
	end

	return v517
end
t32.text = function()
	local _, v520, v521 = t32.nodes()
	local v522 = t32.buyable(true)
	local t39 = {
		"Perks Owned: " .. v520 .. " / " .. v521,
		"Cash: $" .. v49(t12.money())
	}

	if #v522 == 0 then
		table.insert(t39, "Next: nothing buyable right now")
	else
		for i, v in ipairs(v522) do
			if i > 4 then
				break
			end

			table.insert(t39, (i == 1 and "Next: " or "Then: ") .. tostring(v.node.Name) .. " - $" .. v49(v.price) .. "  (" .. tostring(v.node.Desc or v.cat) .. ")")
		end
	end

	table.insert(t39, "Now: " .. t32.note)

	return table.concat(t39, "\n")
end

local t40

t40 = {
	note = "Idle",
	next = function()
		local v528 = t12.config()
		local v529 = math.floor(tonumber(t12.attr("AscLevel", 0)) or 0)
		local ok, result = pcall(v528.AscendNext, v529)

		return v529, ok and type(result) == "table" and result or nil
	end,
	ready = function()
		local _, v533 = t40.next()

		if not v533 then
			return false, "You reached the max ascension"
		end

		local v534 = t12.config()
		local v535 = v41(v534 and v534.Ascension and v534.Ascension.StaminaFloor, 0)
		local v536 = tonumber(t12.attr("StaminaStat", 0)) or 0
		local v537 = v41(v533.Stamina, 0) + v535

		if v536 < v537 then
			return false, "Need " .. v49(v537 - v536) .. " more stamina"
		end

		if t12.money() < v41(v533.Cash, 0) then
			return false, "Need $" .. v49(v41(v533.Cash, 0) - t12.money()) .. " more cash"
		end

		return true
	end
}
t40.go = function()
	local v538, v539 = t40.ready()

	if not v538 then
		t40.note = v539

		return false, v539
	end

	if t12.carry() > 0 then
		t15.bank()
	end

	local v540 = t12.config()
	local AltarPos = v540 and v540.Ascension and v540.Ascension.AltarPos

	if typeof(AltarPos) == "Vector3" then
		t12.place(AltarPos + Vector3.new(0, 4, 10), AltarPos)
		task.wait(0.6)
	end

	if t12.attr("AscUnlocked", nil) == false then
		t12.invoke("Ascend", "Unlock")
		task.wait(0.6)
	end

	local Ascend, v543 = t12.invoke("Ascend", "Ascend")

	task.wait(0.5)
	t12.home(false)

	if Ascend and type(v543) == "table" then
		t40.note = "Ascended to level " .. tostring(t12.attr("AscLevel", "?"))

		return true
	end

	t40.note = type(v543) == "string" and v543 or "Ascend failed"

	return false, t40.note
end
t40.text = function()
	local ascensionLevel, v545 = t40.next()
	local t41 = { "Ascension Level: " .. ascensionLevel }

	if v545 then
		table.insert(t41, "Next Needs: $" .. v49(v545.Cash) .. " and " .. v49(v545.Stamina) .. " stamina")
		table.insert(t41, "You Have: $" .. v49(t12.money()) .. " and " .. v49(t12.attr("StaminaStat", 0)) .. " stamina")
		table.insert(t41, "Now: " .. t40.note)
	else
		table.insert(t41, "Max level reached")
		table.insert(t41, "Now: " .. t40.note)
	end

	return table.concat(t41, "\n")
end

local t42

t42 = {
	note = "Idle",
	data = function()
		local v548 = t12.snapshot()

		return v548 and type(v548.Roost) == "table" and v548.Roost or nil
	end,
	busy = function(p91)
		return p91 ~= nil and (p91.Call ~= nil or p91.Visitor ~= nil and not p91.Visitor.Picked)
	end,
	feathers = function()
		local v549 = t42.data()
		local t43 = {}
		local Feathers = v549 and v549.Feathers

		Feathers = Feathers or {}

		for _, v in ipairs(t12.rarities()) do
			local v554 = tonumber(Feathers[v]) or 0

			if v554 > 0 then
				table.insert(t43, {
					rarity = v,
					count = v554
				})
			end
		end

		return t43
	end,
	call = function(p92)
		local v555 = t42.data()

		if not v555 then
			t42.note = "Roost info not loaded yet"

			return false
		end

		if not v555.Unlocked then
			t42.note = "Unlock your roost in game first"

			return false
		end

		if t42.busy(v555) then
			t42.note = "A pet is already on its way"

			return false
		end

		local roostRarities = t3.roostRarities or {}
		local rarity

		for _, v in ipairs(t42.feathers()) do
			if p92 or next(roostRarities) == nil or roostRarities[v.rarity] then
				rarity = v.rarity
			end
		end

		if not rarity then
			t42.note = "No roost feathers to use"

			return false
		end

		local Roost, v561 = t12.invoke("Roost", "Call", rarity)

		if Roost then
			t42.note = "Calling a " .. rarity .. " pet"

			return true
		end

		t42.note = type(v561) == "string" and v561 or "Couldn't call a pet"

		return false
	end,
	skip = function()
		local v562 = t42.data()

		if v562 and v562.Call then
			if type(v562.Skips) == "table" then
				local v563 = false

				for _, skip in pairs(v562.Skips) do
					if (tonumber(skip) or 0) > 0 then
						v563 = true

						break
					end
				end

				local v566 = v41(v562.Call.Ends, 0) - workspace:GetServerTimeNow()
				local v567 = t12.config()

				if v563 then
					if not (v566 <= v41(v567 and v567.RoostSkip and v567.RoostSkip.MinLeft, 20)) then
						local Roost = t12.invoke("Roost", "SkipUse")

						if Roost then
							t42.note = "Used a free skip"
						end

						return Roost
					end
				end

				return false
			end
		end

		return false
	end,
	text = function()
		local v569 = t42.data()

		if not v569 then
			return "Roost info not loaded yet"
		end

		local t44 = { "Unlocked: " .. (v569.Unlocked and "Yes" or "No") }
		local t45 = {}

		for _, v in ipairs(t42.feathers()) do
			table.insert(t45, v.rarity .. " x" .. v.count)
		end

		local v574 = t44
		local v575 = #t45 > 0 and table.concat(t45, ", ")

		table.insert(v574, "Roost Feathers: " .. (v575 or "None"))

		if v569.Call then
			local v576 = v41(v569.Call.Ends, 0) - workspace:GetServerTimeNow()

			table.insert(t44, "Calling: " .. (v576 > 0 and v42(v576) .. " left" or "arriving now"))
		elseif v569.Visitor and not v569.Visitor.Picked then
			table.insert(t44, "A pet is waiting at your roost!")
		else
			table.insert(t44, "Calling: Nothing")
		end

		table.insert(t44, "Now: " .. t42.note)

		return table.concat(t44, "\n")
	end
}
t42.catchMine = function()
	for _, v in ipairs(t15.wild()) do
		if v.mine then
			return v
		end
	end

	return nil
end
t31.daily = function()
	local ClaimDaily = t12.invoke("ClaimDaily")

	if ClaimDaily then
		t2.claims += 1
		t31.note = "Claimed your daily reward"
	end

	return ClaimDaily
end
t31.gifts = function()
	local v580 = t12.config()
	local v581 = t12.snapshot()

	if not v580 or not v581 then
		return 0
	end

	local Claimed = v581.Gifts and v581.Gifts.Claimed or {}
	local v583 = tonumber(t12.attr("GiftPlaytime", 0)) or 0
	local n16 = 0
	local PlaytimeGifts = v580.PlaytimeGifts or {}

	for i, PlaytimeGift in ipairs(PlaytimeGifts) do
		local v588 = tonumber(PlaytimeGift.Seconds)

		if not v588 then
			v588 = (tonumber(PlaytimeGift.Minutes) or 0) * 60
		end

		if not (Claimed[tostring(i)] or Claimed[i]) then
			if v588 <= v583 and not v39("gift" .. i, 30) then
				if t12.invoke("ClaimGift", i) then
					n16 += 1
					t2.claims += 1
				end

				task.wait(0.4)
			end
		end
	end

	if n16 > 0 then
		t31.note = "Opened " .. n16 .. " playtime gift" .. (n16 == 1 and "" or "s")
	end

	return n16
end
t31.index = function()
	local IndexClaim, v590 = t12.invoke("IndexClaim", "All")

	if IndexClaim and type(IndexClaim) == "table" then
		t2.claims += 1
		t31.note = "Claimed index rewards"

		return true
	end

	return IndexClaim == true, v590
end

do
	t31.freePet = function()
		local FreePet, v592 = t12.invoke("FreePet", "Check")

		if FreePet then
			if type(v592) == "table" and v592.InGroup == true and t12.invoke("FreePet", "Claim") then
				t31.note = "Claimed the free pet"

				return true
			end
		end

		return false
	end
end

t31.code = function(p93)
	local v593 = tostring(p93 or ""):gsub("^%s+", ""):gsub("%s+$", "")

	if v593 == "" then
		return false, "Type a code first"
	end

	local RedeemCode, v595 = t12.invoke("RedeemCode", v593)

	if RedeemCode and type(v595) == "table" then
		return true
	end

	return false, type(v595) == "string" and v595 or "That code didn't work"
end
t31.step = function()
	if v30("autoDaily") and not v39("daily", 300) then
		t31.daily()
	end

	if v30("autoGifts") then
		t31.gifts()
	end

	if v30("autoIndex") and not v39("index", 60) then
		t31.index()
	end

	if v30("autoFreePet") and not v39("freePet", 600) then
		t31.freePet()
	end

	local v596 = not t15.busy and t12.flight() == "Grounded"

	if v30("autoPen") and v596 and not v39("penBest", 30) then
		t11.penBest()
	end

	if v30("autoSell") and v596 and not v39("sell", 20) then
		t11.autoSell()
	end

	if v30("autoWings") and v596 and not v39("wings", 30) then
		t9.wear(true)
	end

	if v30("autoTree") and not v39("tree", 2) then
		t32.step()
	end

	if v30("autoAscend") and not v39("ascend", 20) and t40.ready() then
		if not t15.busy then
			t15.busy = true
			pcall(t40.go)
			t15.busy = false
		end
	end

	if v30("autoQuests") then
		t31.quest()
	end

	if v30("autoFav") and not v39("fav", 10) then
		t11.autoFav()
	end

	if v30("autoPotion") and not v39("potion", 8) then
		t11.usePotion()
	end

	if v30("autoStorage") and not v39("storage", 15) then
		t11.buyStorage()
	end

	if v30("autoRoost") and not v39("roost", 10) then
		t42.call()
	end

	if v30("roostSkip") and not v39("roostSkip", 15) then
		t42.skip()
	end
end
t31.quest = function()
	local v597 = tonumber(t12.attr("QuestI", 0)) or 0

	if v597 < 1 then
		return false
	end

	if (tonumber(t12.attr("QuestP", 0)) or 0) < (tonumber(t12.attr("QuestG", 1)) or 1) or v39("quest" .. v597, 6) then
		return false
	end

	local v598 = t12.config()
	local List = v598 and v598.StarterQuests and v598.StarterQuests.List and v598.StarterQuests.List[v597]

	if List and List.Reward and List.Reward.Kind == "Egg" and t12.flight() ~= "Grounded" then
		t2.tried["quest" .. v597] = nil

		return false
	end

	t12.fire("TutorialAck", "QuestClaim", v597)
	t2.claims += 1
	t31.note = "Claimed quest " .. v597

	return true
end

local t46 = {
	note = "Idle",
	flakePos = function(p94)
		if not p94 or not p94.Parent then
			return nil
		end

		local ok, result = pcall(function()
			return p94:GetPivot().Position
		end)
		local v603 = ok and result.Magnitude > 1 and result or nil

		return v603
	end
}

t46.collect = function()
	local FrostWorld = workspace:FindFirstChild("FrostWorld")

	if not FrostWorld or t15.busy or t12.carry() > 0 then
		return 0
	end

	t15.busy = true

	local n17 = 0

	pcall(function()
		for i = 1, 10 do
			local v607 = FrostWorld:FindFirstChild(string.format("F%02d", i))
			local v608 = t46.flakePos(v607)

			if not v608 or v39("flake" .. i, 20) then
				continue
			end

			local v609 = t12.stamina()
			local v610 = v47()

			if t12.flight() ~= "Exhausted" and v610 then
				local function v611()
					return t46.flakePos(v607)
				end

				if t12.flight() == "Grounded" and v610.Position.Y + 8 < v608.Y then
					t18.launch(v611)
				end

				if not (v609 * 0.85 < math.max(0, v608.Y - v47().Position.Y) * 1.67) then
					t46.note = "Flying to snowflake " .. i

					if t18.go(v611, 8, 40, nil, function()
						return t12.flight() == "Exhausted"
					end) and t12.invoke("Frost", "Flake", i) then
						n17 += 1
						t2.flakes += 1
					end

					continue
				end
			end

			break
		end
	end)
	t15.busy = false

	if t12.flight() ~= "Grounded" then
		t12.home(false)
	end

	if n17 > 0 then
		t46.note = "Collected " .. n17 .. " snowflakes"
	else
		t46.note = "No snowflakes ready"
	end

	return n17
end

local t47 = {
	note = "Off",
	nextAt = 0,
	hits = 0,
	stolen = 0,
	tool = function()
		for _, v in ipairs({
			v53(),
			LocalPlayer:FindFirstChildOfClass("Backpack")
		}) do
			if v then
				for _, child in ipairs(v:GetChildren()) do
					if child:IsA("Tool") and child:GetAttribute("GWAttack") == true then
						return child
					end
				end
			end
		end

		return nil
	end,
	lobby = function(p95)
		local ok, result = pcall(t12.config().InBatLobby, p95)

		return ok and result == true
	end
}

do
	t47.hittable = function(p96, p97)
		local v619 = t12.config()

		if not p96:GetAttribute("GWHidden") then
			if not ((tonumber(p96:GetAttribute("Tutorial")) or 0) < v41(v619 and v619.TutorialFinal, 0)) then
				local attribute = p96:GetAttribute("FlightState") or "Grounded"

				if attribute == "Grounded" or attribute == "Exhausted" then
					return false
				end

				if t47.lobby(p97.Position) then
					return false
				end

				local serverTimeNow = workspace:GetServerTimeNow()

				return serverTimeNow >= (tonumber(p96:GetAttribute("BatProtectUntil")) or 0)
			end
		end

		return false
	end
end

do
	t47.carried = function(p98)
		local attribute = p98:GetAttribute("CarryingPetId") or ""

		if attribute == "" then
			return nil
		end

		local _, v624 = t12.petInfo(attribute)

		if not v624 or not v624.Species then
			return {
				id = attribute,
				rarity = "Common",
				rank = 0,
				value = 0
			}
		end

		local v625 = t12.rarity(v624.Species)

		return {
			id = attribute,
			A = v624,
			rarity = v625,
			rank = t12.rarityIndex(v625),
			value = t12.income(v624.Species, v624.Size, v624.Mutation),
			label = t12.petLabel(v624.Species, v624.Size, v624.Mutation)
		}
	end
end

t47.reach = function(p99)
	local v626 = t12.config()
	local ok, result = pcall(v626.AttackReach, tonumber(LocalPlayer:GetAttribute("WingScale")) or 1, tonumber(p99:GetAttribute("WingScale")) or 1, tonumber(LocalPlayer:GetAttribute("T_AttackRange")) or 0)

	return ok and tonumber(result) or 18
end
t47.targets = function(p100)
	local v629 = v47()
	local t48 = {}

	if not v629 then
		return t48
	end

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then
			local Character = player.Character
			local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
			local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

			if HumanoidRootPart and Humanoid and Humanoid.Health > 0 and t47.hittable(player, HumanoidRootPart) then
				local v636 = t47.carried(player)

				if not p100 or v636 then
					table.insert(t48, {
						plr = player,
						hrp = HumanoidRootPart,
						pet = v636,
						dist = (HumanoidRootPart.Position - v629.Position).Magnitude
					})
				end
			end
		end
	end

	return t48
end

do
	local function ready()
		return os.clock() >= t47.nextAt
	end

	t47.ready = ready
end

t47.swing = function(p101)
	if not t47.ready() then
		return false
	end

	local v638 = t47.tool()

	if not v638 then
		t47.note = "You don't have the bat yet"

		return false
	end

	local v639 = v54()

	if v639 and v638.Parent ~= v53() then
		pcall(v639.EquipTool, v639, v638)
	end

	local v640 = t12.config()
	local v641 = math.max(0.8, v41(v640 and v640.Bat and v640.Bat.Cooldown, 3) - (tonumber(LocalPlayer:GetAttribute("T_AttackCD")) or 0))

	t47.nextAt = os.clock() + v641 + 0.1
	pcall(function()
		v638:Activate()
	end)
	t12.fire("Bat", p101)
	t47.hits += 1

	return true
end

do
	t47.auraStep = function()
		local v642 = v47()

		if not v642 or t47.lobby(v642.Position) or not t47.ready() then
			return
		end

		local v643

		for _, v in ipairs(t47.targets(v30("batCarryOnly"))) do
			if v.dist <= t47.reach(v.plr) then
				if not v643 or v.dist < v643.dist then
					v643 = v
				end
			end
		end

		if v643 then
			t47.swing(v643.plr)
			t47.note = "Hit " .. v643.plr.DisplayName
		else
			t47.note = "No one in reach"
		end
	end
end

local function stealWanted(p102)
	local stealRarities = t3.stealRarities

	stealRarities = stealRarities or {}

	return p102 ~= nil and (next(stealRarities) == nil or stealRarities[p102.rarity] == true)
end

t47.stealWanted = stealWanted

do
	t47.stealStep = function()
		if not t15.busy then
			if t12.alive() then
				local v648, v649 = t12.carry()

				if v649 <= v648 then
					if not v30("autoCatch") then
						t15.busy = true
						pcall(t15.bank)
						t15.busy = false
					end

					return
				end

				if t12.flight() == "Exhausted" then
					t47.note = "Out of stamina, resting"

					return
				end

				local v650

				for _, v in ipairs(t47.targets(true)) do
					if t47.stealWanted(v.pet) and not v39("steal:" .. v.plr.UserId, nil) and (not v650 or v650.pet.value < v.pet.value) then
						v650 = v
					end
				end

				if not v650 then
					t47.note = "No one is carrying a pet you want"

					return
				end

				t15.busy = true

				local ok, result = pcall(function()
					local id = v650.pet.id

					t47.note = "Going after " .. v650.plr.DisplayName .. "'s " .. tostring(v650.pet.label or v650.pet.rarity)

					local now = os.clock()

					while not t47.ready() and os.clock() - now < 4 do
						task.wait(0.05)
					end

					local hrp = v650.hrp

					local function v658()
						if hrp.Parent then
							return hrp.Position - hrp.CFrame.LookVector * 4
						end

						return nil
					end

					local v659 = v658()
					local v660 = v47()

					if not v659 or not v660 then
						return
					end

					if t12.flight() == "Grounded" then
						if v660.Position.Y + 8 < v659.Y then
							t47.note = "Launching after " .. v650.plr.DisplayName
							t18.launch(v658)
						end
					end

					local function v661()
						return t12.flight() == "Exhausted" or v650.plr:GetAttribute("CarryingPetId") ~= id
					end

					if not t18.go(v658, math.max(t47.reach(v650.plr) * 0.7, 6), 45, nil, v661) then
						t2.tried["steal:" .. v650.plr.UserId] = os.clock() + 20
						t47.note = "Couldn't catch up to " .. v650.plr.DisplayName

						return
					end

					t47.swing(v650.plr)

					local now2 = os.clock()

					while os.clock() - now2 < 1.5 do
						local v663, v664 = t12.petInfo(id)

						if not v663 or v664.State ~= "Dropped" then
							if v663 then
								task.wait(0.05)

								continue
							end

							break
						end

						local v665 = t12.carry()

						if t15.go({
							id = id,
							inst = v663,
							A = v664
						}) or v665 < t12.carry() then
							t47.stolen += 1
							t2.caught += 1
							t47.note = "Stole a " .. tostring(v650.pet.label or v650.pet.rarity) .. "!"

							local v666, v667 = t12.carry()

							if v667 <= v666 then
								t15.bank()
							end
						end

						return
					end

					t2.tried["steal:" .. v650.plr.UserId] = os.clock() + 6
				end)

				t15.busy = false

				if not ok then
					t47.note = "Error: " .. tostring(result):sub(1, 80)
				end

				return
			end
		end
	end
end

local t49 = {
	count = 0,
	slowSet = false,
	SLOW = {
		"GWPrizeSlow",
		"GWHatchSlow"
	},
	PATHS = {
		{
			"GWPrizeRoll",
			"Root",
			"Skip"
		},
		{
			"GWRoostWheel",
			"Root",
			"Result",
			"Hint"
		},
		{
			"GWMutationWheel",
			"Root",
			"Result",
			"Hint"
		}
	},
	vim = function()
		local ok, result = pcall(function()
			return game:GetService("VirtualInputManager")
		end)
		local v671 = ok and result or nil

		return v671
	end,
	call = function(p103)
		task.spawn(function()
			pcall(function()
				if type(setthreadidentity) == "function" then
					setthreadidentity(2)
				end
			end)
			pcall(p103)
		end)
	end,
	find = function(p104, p105)
		for _, v in ipairs(p105) do
			p104 = p104 and p104:FindFirstChild(v)
		end

		return p104
	end,
	shown = function(p106)
		local Parent = p106

		while Parent and not Parent:IsA("PlayerGui") do
			if Parent:IsA("ScreenGui") then
				return Parent.Enabled
			end

			if Parent:IsA("GuiObject") and not Parent.Visible then
				return false
			end

			Parent = Parent.Parent
		end

		return p106 ~= nil
	end
}

do
	t49.press = function()
		local v675 = t49.vim()

		if not v675 then
			return false
		end

		pcall(function()
			v675:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
		end)
		task.wait(0.03)
		pcall(function()
			v675:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
		end)

		return true
	end
end

t49.click = function(p107)
	local u676 = false

	if type(getconnections) == "function" then
		for _, v in ipairs({
			"Activated",
			"MouseButton1Click",
			"MouseButton1Down"
		}) do
			pcall(function()
				for _, v2 in ipairs(getconnections(p107[v])) do
					if v2.Function then
						t49.call(function()
							v2.Function()
						end)
						u676 = true
					end
				end
			end)

			if u676 then
				return true
			end
		end
	end

	if type(firesignal) == "function" then
		u676 = pcall(firesignal, p107.Activated)
	end

	return u676
end

do
	t49.setSlow = function(p108)
		for _, v in ipairs(t49.SLOW) do
			pcall(function()
				local v683 = LocalPlayer
				local SetAttribute = LocalPlayer.SetAttribute
				local v685 = v
				local v686 = p108

				SetAttribute(v683, v685, v686 and 25 or nil)
			end)
		end

		t49.slowSet = p108
	end
end

t49.mod = function(p109)
	t49.mods = t49.mods or {}

	local v687 = t49.mods[p109]

	if v687 then
		return v687
	end

	local v688 = t12.client()
	local u689 = v688 and v688[p109]

	if type(u689) ~= "table" then
		pcall(function()
			local module = require(GrowWings.Client[p109])

			if type(module) == "table" then
				if type(rawget(module, "Busy")) == "function" then
					u689 = module
				end
			end
		end)
	end

	if type(u689) ~= "table" then
		if type(getgc) == "function" and not v39("gcMod" .. p109, 15) then
			for _, v in ipairs(getgc(true)) do
				if type(v) == "table" and type(rawget(v, "Busy")) == "function" then
					if p109 == "PrizeRoll" and type(rawget(v, "Later")) == "function" and type(rawget(v, "Pending")) == "function" then
						u689 = v

						break
					end

					if p109 == "EggHatch" and rawget(v, "Later") == nil then
						if type(rawget(v, "Hatch") or rawget(v, "Play")) == "function" then
							if rawget(v, "Pending") == nil then
								u689 = v

								break
							end
						end
					end
				end
			end
		end
	end

	if type(u689) == "table" then
		t49.mods[p109] = u689

		return u689
	end

	return nil
end
t49.source = function(p110)
	local source

	pcall(function()
		source = debug.info(p110, "s")
	end)

	if not (source or type(debug.getinfo) ~= "function") then
		pcall(function()
			local v694 = debug.getinfo(p110)

			source = v694 and (v694.source or v694.short_src)
		end)
	end

	local v695 = source or ""

	return tostring(v695)
end
t49.fake = function(p111)
	if type(getconnections) ~= "function" then
		return false
	end

	local t50 = {
		UserInputType = Enum.UserInputType.Keyboard,
		KeyCode = Enum.KeyCode.Space,
		UserInputState = Enum.UserInputState.Begin,
		Position = Vector3.zero
	}
	local u697 = false

	pcall(function()
		for _, v in ipairs(getconnections(UserInputService.InputBegan)) do
			local Function = v.Function

			if Function then
				if t49.source(Function):find(p111, 1, true) then
					t49.call(function()
						Function(t50, false)
					end)
					u697 = true
				end
			end
		end
	end)

	return u697
end
t49.tap = function()
	local v701 = t49.vim()

	if not v701 or not workspace.CurrentCamera then
		return false
	end

	local ViewportSize = workspace.CurrentCamera.ViewportSize
	local v703 = ViewportSize.X / 2
	local v704 = ViewportSize.Y - 20

	pcall(function()
		v701:SendMouseButtonEvent(v703, v704, 0, true, game, 0)
	end)
	task.wait(0.03)
	pcall(function()
		v701:SendMouseButtonEvent(v703, v704, 0, false, game, 0)
	end)

	return true
end
t49.screen = function(p112, p113)
	local v705 = t49.fake(p112)

	if p113 then
		local v706 = t49.mod(p113)

		if v706 then
			if type(rawget(v706, "_abort")) == "function" then
				t49.call(v706._abort)
				v705 = true
			end
		end
	end

	local v707 = "skipHard:" .. p112

	if not t2.tried[v707] then
		t2.tried[v707] = os.clock() + 1.5
	end

	if not v705 or t2.tried[v707] <= os.clock() then
		t49.press()
		t49.tap()
	end
end
t49.step = function()
	if not t49.slowSet then
		t49.setSlow(true)
	end

	local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
	local v709 = false
	local PrizeRoll = t49.mod("PrizeRoll")
	local v711 = false

	if PrizeRoll and type(rawget(PrizeRoll, "Busy")) == "function" then
		local ok, result = pcall(PrizeRoll.Busy)

		v711 = ok and result == true
	end

	local v714 = PlayerGui and t49.find(PlayerGui, {
		"GWPrizeRoll",
		"Root"
	})

	if v711 or v714 and t49.shown(v714) then
		v709 = true
		t49.screen("PrizeRoll", "PrizeRoll")
	end

	if PlayerGui then
		local v715 = t49.find(PlayerGui, {
			"GWRoostWheel",
			"Root",
			"Result",
			"Hint"
		})

		if v715 then
			if t49.shown(v715) then
				v709 = true
				t49.screen("Roost", nil)
			end
		end

		local v716 = t49.find(PlayerGui, {
			"GWMutationWheel",
			"Root",
			"Result",
			"Hint"
		})

		if v716 and t49.shown(v716) then
			v709 = true
			t49.screen("Potions", nil)
		end

		local v717 = t49.find(PlayerGui, {
			"GWFrost",
			"Result"
		})

		if v717 and t49.shown(v717) then
			local v718, v719, v720 = ipairs(v717:GetDescendants())
			local v721 = geniter(v718, v719, v720)

			while true do
				local v722 = table.pack(v721())

				if not v722[1] then
					break
				end

				local v723 = v722[3]

				if v723:IsA("GuiButton") and t49.shown(v723) and (v723.Name == "Continue" or v723.Parent and v723.Parent.Name == "Continue") then
					v709 = t49.click(v723) or v709

					break
				end
			end
		end
	end

	local EggHatch = t49.mod("EggHatch")

	if EggHatch and type(rawget(EggHatch, "Busy")) == "function" then
		local ok, result = pcall(EggHatch.Busy)

		if ok and result then
			v709 = true
			t49.screen("EggHatch", nil)
		end
	end

	if v709 then
		if not v39("skipCount", 2) then
			t49.count += 1
		end
	else
		local v727, v728, v729 = pairs(t2.tried)

		for k in v727, v728, v729 do
			if type(k) == "string" then
				if k:sub(1, 9) == "skipHard:" then
					t2.tried[k] = nil
				end
			end
		end
	end

	return v709
end

local t51

t51 = {
	seen = {},
	joined = os.clock(),
	note = "Idle",
	matches = function()
		local notifyRarities = t3.notifyRarities or {}
		local t52 = {}

		if next(notifyRarities) == nil then
			return t52
		end

		local v734, v735, v736 = ipairs(t15.wild())
		local v737 = geniter(v734, v735, v736)

		while true do
			local v738 = table.pack(v737())

			if not v738[1] then
				break
			end

			local v739 = v738[3]

			if notifyRarities[v739.rarity] and not v739.dropped then
				local exitTo

				repeat
					table.insert(t52, v739)
					exitTo = nil

					while true do
						local v741 = table.pack(v737())

						if v741[1] then
							v739 = v741[3]

							if notifyRarities[v739.rarity] and not v739.dropped then
								exitTo = 1

								break
							end
						else
							break
						end
					end
				until exitTo ~= 1

				return t52
			end
		end

		return t52
	end,
	step = function()
		for _, v in ipairs(t51.matches()) do
			if not t51.seen[v.id] then
				t51.seen[v.id] = true

				local v744 = t12.petLabel(v.A.Species, v.A.Size, v.mut)

				if v30("notifyOn") then
					v38("Rare Pet Spawned!", v744 .. " [" .. v.rarity .. "] is flying in " .. t12.zoneName(v.pos.Y) .. ".", "Success")
				end

				if v30("hookSpawn") then
					task.spawn(t8.send, "Rare Pet Spawned", "A **" .. v744 .. "** [" .. v.rarity .. "] is flying in **" .. t12.zoneName(v.pos.Y) .. "**\n**Earns:** $" .. v49(v.value) .. "/s\n**Job Id:** " .. game.JobId, 3900150)
				end
			end
		end
	end
}

local t53

t53 = {
	hooked = false,
	noclipped = {},
	speedSet = false,
	jumpSet = nil,
	stepped = function()
		if not t2.alive then
			return
		end

		local v746 = v53()
		local v747 = v54()

		if v746 then
			if v747 then
				if v30("speedOn") then
					local v748 = v41(t3.speed, 32)

					if v747.WalkSpeed ~= v748 then
						v747.WalkSpeed = v748
					end

					t53.speedSet = true
				elseif t53.speedSet then
					t53.speedSet = false
					v747.WalkSpeed = 16
				end

				if v30("jumpOn") then
					if not t53.jumpSet then
						t53.jumpSet = {
							use = v747.UseJumpPower,
							power = v747.JumpPower,
							height = v747.JumpHeight
						}
					end

					v747.UseJumpPower = true

					local v749 = v41(t3.jumpPower, 70)

					if v747.JumpPower ~= v749 then
						v747.JumpPower = v749

						if v30("noclip") or v30("autoCatch") then
							for _, descendant in ipairs(v746:GetDescendants()) do
								if descendant:IsA("BasePart") and descendant.CanCollide then
									t53.noclipped[descendant] = true
									descendant.CanCollide = false
								end
							end
						elseif v30("autoSteal") then
							for _, descendant in ipairs(v746:GetDescendants()) do
								if descendant:IsA("BasePart") and descendant.CanCollide then
									t53.noclipped[descendant] = true
									descendant.CanCollide = false
								end
							end
						elseif next(t53.noclipped) then
							t53.unclip()
						end
					elseif v30("noclip") or v30("autoCatch") then
						for _, descendant in ipairs(v746:GetDescendants()) do
							if descendant:IsA("BasePart") and descendant.CanCollide then
								t53.noclipped[descendant] = true
								descendant.CanCollide = false
							end
						end
					elseif v30("autoSteal") then
						for _, descendant in ipairs(v746:GetDescendants()) do
							if descendant:IsA("BasePart") and descendant.CanCollide then
								t53.noclipped[descendant] = true
								descendant.CanCollide = false
							end
						end
					elseif next(t53.noclipped) then
						t53.unclip()

						return
					end
				elseif t53.jumpSet then
					pcall(function()
						v747.UseJumpPower = t53.jumpSet.use
						v747.JumpPower = t53.jumpSet.power
						v747.JumpHeight = t53.jumpSet.height
					end)
					t53.jumpSet = nil

					if v30("noclip") or v30("autoCatch") then
						for _, descendant in ipairs(v746:GetDescendants()) do
							if descendant:IsA("BasePart") and descendant.CanCollide then
								t53.noclipped[descendant] = true
								descendant.CanCollide = false
							end
						end
					elseif v30("autoSteal") then
						for _, descendant in ipairs(v746:GetDescendants()) do
							if descendant:IsA("BasePart") and descendant.CanCollide then
								t53.noclipped[descendant] = true
								descendant.CanCollide = false
							end
						end
					elseif next(t53.noclipped) then
						t53.unclip()

						return
					end
				elseif v30("noclip") or v30("autoCatch") then
					for _, descendant in ipairs(v746:GetDescendants()) do
						if descendant:IsA("BasePart") and descendant.CanCollide then
							t53.noclipped[descendant] = true
							descendant.CanCollide = false
						end
					end
				elseif v30("autoSteal") then
					for _, descendant in ipairs(v746:GetDescendants()) do
						if descendant:IsA("BasePart") and descendant.CanCollide then
							t53.noclipped[descendant] = true
							descendant.CanCollide = false
						end
					end
				elseif next(t53.noclipped) then
					t53.unclip()

					return
				end

				return
			end
		end
	end,
	unclip = function()
		for k in pairs(t53.noclipped) do
			if k.Parent then
				pcall(function()
					k.CanCollide = true
				end)
			end
		end

		table.clear(t53.noclipped)
	end,
	hook = function()
		if t53.hooked then
			return
		end

		t53.hooked = true
		v33(RunService.Stepped, t53.stepped)
		v33(UserInputService.JumpRequest, function()
			if v30("infJump") then
				if not UserInputService:GetFocusedTextBox() then
					local v767 = v54()

					if v767 and v767.Health > 0 and not v39("jumpGap", 0.15) then
						task.defer(function()
							pcall(v767.ChangeState, v767, Enum.HumanoidStateType.Jumping)
						end)
					end

					return
				end
			end
		end)
	end
}

local t54 = {
	items = {},
	root = nil
}

t54.folder = function()
	if t54.root and t54.root.Parent then
		return t54.root
	end

	local Folder = Instance.new("Folder")

	Folder.Name = "NeoxGWEsp"
	Folder.Parent = workspace.CurrentCamera or workspace
	t54.root = Folder

	return Folder
end
t54.item = function(p114, p115)
	local v770 = t54.items[p114]

	if v770 and v770.part.Parent then
		return v770
	end

	local Part = Instance.new("Part")

	Part.Name = "NeoxEspAnchor"
	Part.Anchored = true
	Part.CanCollide = false
	Part.CanTouch = false
	Part.CanQuery = false
	Part.Transparency = 1
	Part.Size = Vector3.new(0.2, 0.2, 0.2)
	Part.Parent = t54.folder()

	local BillboardGui = Instance.new("BillboardGui")

	BillboardGui.AlwaysOnTop = true
	BillboardGui.LightInfluence = 0
	BillboardGui.Size = UDim2.fromOffset(240, 34)
	BillboardGui.StudsOffset = Vector3.new(0, 2, 0)
	BillboardGui.Adornee = Part
	BillboardGui.Parent = Part

	local TextLabel = Instance.new("TextLabel")

	TextLabel.BackgroundTransparency = 1
	TextLabel.Size = UDim2.fromScale(1, 1)
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.TextSize = 13
	TextLabel.TextStrokeTransparency = 0.3
	TextLabel.TextColor3 = p115
	TextLabel.Parent = BillboardGui

	local t55 = {
		part = Part,
		tl = TextLabel
	}

	t54.items[p114] = t55

	return t55
end
t54.clear = function()
	for _, item in pairs(t54.items) do
		pcall(function()
			item.part:Destroy()
		end)
	end

	table.clear(t54.items)

	if t54.root then
		t54.root:Destroy()
		t54.root = nil
	end
end
t54.color = function(p116)
	local v777 = t12.config()
	local Rarities = v777 and v777.Rarities

	Rarities = Rarities and v777.Rarities[p116]

	return Rarities and typeof(Rarities.Color) == "Color3" and Rarities.Color or Color3.new(1, 1, 1)
end

do
	t54.step = function()
		if not (v30("petEsp") or v30("featherEsp")) then
			if t54.root then
				t54.clear()
			end

			return
		end

		local v779 = v47()
		local Position = v779 and v779.Position or Vector3.zero
		local t56 = {}

		if v30("petEsp") then
			local v782 = t15.wild()
			local espRarities = t3.espRarities or {}
			local t57 = {}
			local v785, v786, v787 = ipairs(v782)

			for _, v in v785, v786, v787 do
				if next(espRarities) == nil or espRarities[v.rarity] then
					v.dist = (v.pos - Position).Magnitude
					table.insert(t57, v)
				end
			end

			table.sort(t57, function(p117, p118)
				if p117.rank == p118.rank then
					return p117.dist < p118.dist
				end

				return p117.rank > p118.rank
			end)

			local v790, v791, v792 = ipairs(t57)
			local v793 = geniter(v790, v791, v792)

			while true do
				local v794 = table.pack(v793())

				if v794[1] then
					local v795 = v794[2]
					local v796 = v794[3]

					if v41(t3.espMax, 40) < v795 then
						break
					end

					local v797 = "pet:" .. v796.id
					local v798 = t54.item(v797, t54.color(v796.rarity))

					v798.part.CFrame = CFrame.new(v796.pos)
					v798.tl.Text = (v796.mut ~= "None" and v796.mut .. " " or "") .. t12.speciesName(v796.A.Species) .. " [" .. v796.rarity .. "]  " .. math.floor(v796.dist) .. "m\n$" .. v49(v796.value) .. "/s"
					t56[v797] = true

					continue
				end

				break
			end
		end

		if v30("featherEsp") then
			local v799, v800, v801 = ipairs(t10.list())
			local v802 = geniter(v799, v800, v801)

			while true do
				local v803 = table.pack(v802())

				if v803[1] then
					local feather = v803[2]
					local v805 = v803[3]

					if feather > 30 then
						break
					end

					local v806 = "feather:" .. feather
					local v807 = t54.item(v806, Color3.fromRGB(255, 220, 90))

					v807.part.CFrame = CFrame.new(v805.pos)
					v807.tl.Text = "Feather  " .. math.floor((v805.pos - Position).Magnitude) .. "m"
					t56[v806] = true

					continue
				end

				break
			end
		end

		local v808, v809, v810 = pairs(t54.items)

		for k, v in v808, v809, v810 do
			if not t56[k] then
				pcall(function()
					v.part:Destroy()
				end)
				t54.items[k] = nil
			end
		end
	end
end

local t58 = {
	saved = nil
}

t58.apply = function(p119)
	if p119 and not t58.saved then
		t58.saved = {
			shadows = Lighting.GlobalShadows
		}
		pcall(function()
			t58.saved.quality = settings().Rendering.QualityLevel
			settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
		end)
		Lighting.GlobalShadows = false
	elseif not p119 and t58.saved then
		local saved = t58.saved

		t58.saved = nil
		Lighting.GlobalShadows = saved.shadows
		pcall(function()
			if saved.quality then
				settings().Rendering.QualityLevel = saved.quality
			end
		end)
	end
end

local t59

t59 = {
	fovSaved = nil,
	fov = function()
		if not workspace.CurrentCamera then
			return
		end

		if v30("fovOn") then
			t59.fovSaved = t59.fovSaved or workspace.CurrentCamera.FieldOfView
			workspace.CurrentCamera.FieldOfView = v41(t3.fov, 90)
		elseif t59.fovSaved then
			workspace.CurrentCamera.FieldOfView = t59.fovSaved
			t59.fovSaved = nil
		end
	end
}

local t60

do
	t60 = {
		perHour = function(p120)
			return p120 / math.max(os.clock() - t2.startClock, 1) * 3600
		end
	}
end

t60.session = function()
	local v817 = t12.money() - v41(t2.start.money, t12.money())

	return table.concat({
		"Time: " .. v42(os.clock() - t2.startClock),
		"Cash Earned: $" .. v49(v817) .. "  ($" .. v49(t60.perHour(v817)) .. "/h)",
		"Pets Caught: " .. t2.caught .. "  (" .. v49(t60.perHour(t2.caught)) .. "/h)",
		"Pets Banked: " .. t2.banked,
		"Feathers Picked Up: " .. v49(t2.feathers),
		"Wing Molts: " .. t2.molts,
		"Pets Sold: " .. t2.sold,
		"Upgrades Bought: " .. t2.upgrades,
		"Rewards Claimed: " .. t2.claims,
		"Snowflakes: " .. t2.flakes
	}, "\n")
end
t60.rarities = function()
	local t61 = {}
	local v819, v820, v821 = ipairs(t12.rarities())
	local v822 = geniter(v819, v820, v821)
	local exitTo2
	local v824, v825

	while true do
		local v826 = table.pack(v822())

		if v826[1] then
			v824 = v826[3]
			v825 = t2.byRarity[v824]

			if v825 and v825 > 0 then
				exitTo2 = 1

				break
			end
		else
			break
		end
	end

	local v827

	if exitTo2 == 1 then
		local exitTo

		repeat
			table.insert(t61, v824 .. ": " .. v825)
			exitTo = nil

			while true do
				local v829 = table.pack(v822())

				if v829[1] then
					v824 = v829[3]
					v825 = t2.byRarity[v824]

					if v825 and v825 > 0 then
						exitTo = 1

						break
					end
				else
					break
				end
			end
		until exitTo ~= 1

		v827 = #t61 > 0 and table.concat(t61, "\n")
	else
		v827 = #t61 > 0 and table.concat(t61, "\n")
	end

	return v827 or "Nothing caught yet"
end
t60.recent = function()
	if #t2.recent == 0 then
		return "Nothing banked yet"
	end

	return table.concat(t2.recent, "\n")
end
t60.server = function()
	local n18 = 0

	pcall(function()
		n18 = math.floor(LocalPlayer:GetNetworkPing() * 1000 + 0.5)
	end)

	return "Players: " .. #Players:GetPlayers() .. " / " .. Players.MaxPlayers .. "\nPing: " .. n18 .. " ms\nJob Id: " .. string.sub(game.JobId, 1, 18) .. "..."
end
t8 = {
	request = function()
		return type(request) == "function" and request or type(http_request) == "function" and http_request or type(syn) == "table" and syn.request or nil
	end
}

do
	t8.send = function(p121, p122, p123)
		local v831 = tostring(t3.webhook or "")

		if not v831:match("^https://") then
			return false, "Paste your Discord webhook link first."
		end

		local v832 = t8.request()

		if not v832 then
			return false, "Your executor can't send webhooks."
		end

		local v833 = HttpService
		local JSONEncode = HttpService.JSONEncode
		local t63 = {
			title = p121,
			description = p122,
			color = p123 or 9133302
		}

		t63.footer = {
			text = "NEOX HUB | Grow Wings"
		}
		t63.timestamp = DateTime.now():ToIsoDate()

		local embeds = { t63 }
		local t62 = {
			embeds = embeds
		}
		local ok, result = pcall(v832, {
			Url = v831,
			Method = "POST",
			Headers = {
				["Content-Type"] = "application/json"
			},
			Body = JSONEncode(v833, t62)
		})

		if ok then
			return true
		end

		return false, tostring(result)
	end
end

t8.progress = function()
	return "**Player:** " .. LocalPlayer.DisplayName .. "\n**Cash:** $" .. v49(t12.money()) .. "\n**Feathers:** " .. v49(t12.feathers()) .. "\n**Wing Stage:** " .. t12.stage() .. "\n" .. t60.session():gsub("([^\n]+): ", "**%1:** ")
end
t8.banked = function(p124)
	if type(p124) == "table" then
		if p124.S then
			t2.banked += 1

			local v840 = t12.rarity(p124.S)
			local v841 = t12.petLabel(p124.S, p124.Z, p124.M)

			table.insert(t2.recent, 1, v841 .. " [" .. v840 .. "]" .. (p124.Discovery and "  NEW" or ""))

			while #t2.recent > 8 do
				table.remove(t2.recent)
			end

			local hookPetMin = t3.hookPetMin
			local v843 = v30("hookPet") and (not hookPetMin or t12.rarityIndex(v840) >= t12.rarityIndex(hookPetMin))

			if v30("hookMutated") and p124.M then
				if v843 or p124.M ~= "None" then
					local spawn = task.spawn
					local send = t8.send
					local v846 = "Caught " .. v841
					local DisplayName = LocalPlayer.DisplayName
					local tostring_ = tostring
					local M = p124.M or "None"

					spawn(send, v846, "**" .. DisplayName .. "** banked a **" .. v841 .. "**\n**Rarity:** " .. v840 .. "\n**Mutation:** " .. tostring_(M) .. "\n**Earns:** $" .. v49(t12.income(p124.S, p124.Z, p124.M, p124.I)) .. "/s", 16096779)
				end
			elseif v843 then
				task.spawn(t8.send, "Caught " .. v841, "**" .. LocalPlayer.DisplayName .. "** banked a **" .. v841 .. "**\n**Rarity:** " .. v840 .. "\n**Mutation:** " .. tostring(p124.M or "None") .. "\n**Earns:** $" .. v49(t12.income(p124.S, p124.Z, p124.M, p124.I)) .. "/s", 16096779)
			end

			return
		end
	end
end

local t64

t64 = {
	lastReport = os.clock(),
	step = function()
		if t2.start.money == nil and LocalPlayer:GetAttribute("Money") ~= nil then
			t2.start.money = t12.money()
		end

		if v30("hookReport") then
			local v851 = os.clock() - t64.lastReport

			if math.max(v41(t3.reportEvery, 30), 5) * 60 <= v851 then
				t64.lastReport = os.clock()
				task.spawn(t8.send, "Progress Report", t8.progress())
			end
		end
	end
}

local function v852(p125)
	if p125 then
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
local function v861(p126)
	if p126 then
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

local v865, v866

do
	local function v867(p127)
		local v868 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p127)
		local ok, result = pcall(function()
			return game:HttpGet(v868)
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
	local function v873(p128)
		pcall(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, p128, LocalPlayer)
		end)
	end

	v865 = function(p129)
		local t65 = {}
		local v875 = v867
		local v876 = p129 and "Asc" or "Desc"

		for _, v in ipairs(v875(v876)) do
			if v.id ~= game.JobId then
				if (v.playing or 0) < (v.maxPlayers or 0) then
					if p129 then
						if not ((v.playing or 0) > 0) then
							continue
						end
					end

					table.insert(t65, v)
				end
			end
		end

		if #t65 == 0 then
			return false
		end

		v873(p129 and t65[1].id or t65[math.random(1, #t65)].id)

		return true
	end
	v866 = function()
		if #Players:GetPlayers() <= 1 then
			pcall(function()
				TeleportService:Teleport(game.PlaceId, LocalPlayer)
			end)
		else
			v873(game.JobId)
		end
	end
end

local v879, v880, t66, t67, v883

do
	local function v884(p130)
		if type(setfpscap) == "function" then
			pcall(setfpscap, p130)

			return true
		end

		return false
	end
	local function v885(p131, p132)
		pcall(function()
			p131:Set(p132)
		end)
		pcall(function()
			local value = rawget(p131, "_frame")
			local Content = value and value:FindFirstChild("Content", true)

			if Content and Content:IsA("TextLabel") and Content.Text ~= p132 then
				Content.Text = p132
			end
		end)
	end
	local function v888(p133, p134, p135)
		local v889 = p135 or 0.5

		for _, v in ipairs(p134) do
			v.value = nil
			v.busy = false
			v.startedAt = 0
		end

		local function v892()
			local t68 = {}

			for _, v in ipairs(p134) do
				local value = v.value

				if v.busy and os.clock() - v.startedAt > 4 then
					value = "Not responding"
				end

				if value ~= false then
					table.insert(t68, (v.label and v.label .. ": " or "") .. tostring(value or "Checking..."))
				end
			end

			return table.concat(t68, "\n")
		end
		local function v897(p136)
			if p136.busy and os.clock() - p136.startedAt < 4 then
				return
			end

			local now = os.clock()

			p136.busy = true
			p136.startedAt = now
			task.spawn(function()
				local ok, result = pcall(p136.fn)

				if ok and result == false then
					p136.value = false
				elseif ok then
					p136.value = result ~= nil and tostring(result) or "None"
				else
					p136.value = "Error: " .. tostring(result):gsub("^.-:%d+: ", "")
				end

				p136.busy = false
			end)
		end

		local u901

		local function v902()
			if not t2.alive then
				return
			end

			for _, v in ipairs(p134) do
				v897(v)
			end

			local v905 = v892()

			if v905 ~= u901 then
				u901 = v905
				v885(p133, v905)
			end
		end

		v885(p133, v892())

		local n19 = 0
		local connection

		connection = RunService.Heartbeat:Connect(function()
			if t2.alive then
				if v889 <= os.clock() - n19 then
					n19 = os.clock()
					v902()
				end

				return
			end

			connection:Disconnect()
		end)
		table.insert(t4, connection)
		task.spawn(function()
			while t2.alive do
				task.wait(v889 * 2)

				if v889 * 2 <= os.clock() - n19 then
					n19 = os.clock()
					v902()
				end
			end
		end)
	end

	v879 = function(p137, p138, p139)
		v888(p137, { {
			fn = p138
		} }, p139)
	end
	v880 = function(p140)
		local function v908(p141)
			if type(p141) == "table" then
				p141 = p141[1]
			end

			t3[p140] = p141
		end

		return v908
	end
	t66 = {}

	local function v909(p142, p143, p144, p145)
		local v910 = p142:Toggle({
			Title = p143,
			Value = false,
			Flag = p144,
			Callback = function(p146)
				pcall(p145, p146)
			end
		})

		if v910 and p143:sub(1, 5) == "Auto " then
			table.insert(t66, v910)
		end

		return v910
	end
	local function v911(p147, p148, p149, p150, p151, p152)
		local function v912(p153)
			if p152 then
				pcall(p152, p153)
			end

			if p153 then
				v35(p149, p150, p151)
			else
				v37(p149)
			end
		end

		return v909(p147, p148, p149, v912)
	end
	local function v913(p154, p155, p156, p157, p158, p159, p160, p161)
		local v914 = p154
		local Slider = p154.Slider
		local t69 = {
			Title = p155,
			Step = p160 or 1,
			Value = {
				Min = p157,
				Max = p158,
				Default = p159
			},
			Flag = p156,
			Callback = function(p162)
				pcall(p161, p162)
			end
		}

		return Slider(v914, t69)
	end
	local function v917(p163, p164, p165)
		return p163:Button({
			Title = p164,
			Callback = function()
				task.spawn(pcall, p165)
			end
		})
	end
	local function v918(p166, p167, p168)
		return p166:Paragraph({
			Title = p167,
			Content = p168
		})
	end

	t67 = {}

	local t70 = {
		since = nil
	}

	t70.step = function()
		local n20 = 0

		pcall(function()
			n20 = LocalPlayer:GetNetworkPing() * 1000
		end)

		if v41(t3.hopPing, 400) < n20 then
			t70.since = t70.since or os.clock()

			if os.clock() - t70.since > 20 and not v39("pingHop", 60) then
				v38("Server", "Ping is too high, finding a better server...", "Warning")

				if not v865(false) then
					v38("Server", "No other server found.", "Warning")
				end
			end
		else
			t70.since = nil
		end
	end

	local t71

	t71 = {
		gui = nil,
		body = nil,
		remove = function()
			if t71.gui then
				t71.gui:Destroy()
				t71.gui = nil
				t71.body = nil
			end
		end,
		build = function()
			if t71.gui then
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
			local u931 = false
			local u932
			local u933

			Frame.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					local Position = Frame.Position
					local Position2 = input.Position

					u931 = true
					u932 = Position
					u933 = Position2
				end
			end)
			Frame.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					u931 = false
				end
			end)
			table.insert(t4, UserInputService2.InputChanged:Connect(function(input)
				if u931 then
					if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
						local v936 = input.Position - u933

						Frame.Position = UDim2.new(u932.X.Scale, u932.X.Offset + v936.X, u932.Y.Scale, u932.Y.Offset + v936.Y)
					end
				else
					return
				end
			end))
			t71.gui = ScreenGui
			t71.body = TextLabel2
		end,
		step = function()
			if not t71.body then
				return
			end

			local v937, v938 = t12.carry()
			local v939, v940 = t12.stamina()
			local t72 = {
				"Cash: $" .. v49(t12.money()) .. "  (+$" .. v49(t12.attr("IncomePerSec", 0)) .. "/s)",
				"Feathers: " .. v49(t12.feathers()) .. "  |  Wing Stage: " .. t12.stage(),
				"Stamina: " .. math.floor(v939) .. " / " .. math.floor(v940) .. "  |  Carrying: " .. v937 .. "/" .. v938,
				"Caught: " .. t2.caught .. "  (" .. v49(t60.perHour(t2.caught)) .. "/h)"
			}

			if v30("autoCatch") then
				table.insert(t72, "Now: " .. tostring(t15.note))
			end

			t71.body.Text = table.concat(t72, "\n")
		end
	}
	t71.sync = function(p169)
		if p169 then
			t71.build()
			v35("Overlay", 0.5, t71.step)
		else
			v37("Overlay")
			t71.remove()
		end
	end

	local function v942()
		if not t2.alive then
			return
		end

		t2.alive = false
		table.clear(t5)
		pcall(t71.remove)
		pcall(t54.clear)
		pcall(t53.unclip)
		pcall(function()
			local v943 = v54()

			if v943 then
				if t53.speedSet then
					v943.WalkSpeed = 16
				end

				if t53.jumpSet then
					v943.UseJumpPower = t53.jumpSet.use
					v943.JumpPower = t53.jumpSet.power
					v943.JumpHeight = t53.jumpSet.height
				end
			end
		end)
		pcall(t49.setSlow, false)
		t3.fovOn = false
		pcall(t59.fov)
		pcall(v852, false)
		pcall(v861, false)
		pcall(t58.apply, false)

		if t2.fpsSet then
			v884(0)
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
		v18.NEOX_GW_Unload = nil
	end

	v883 = v27:CreateWindow({
		Title = "NEOX HUB",
		Subtitle = "Grow Wings",
		Keybind = "RightControl",
		Size = UDim2.fromOffset(720, 480),
		ResetOnUnload = true,
		ErrorNotifications = false,
		Loading = {
			Title = "NEOX HUB",
			Text = "Loading Grow Wings"
		},
		ConfigurationSaving = {
			Enabled = true,
			FolderName = "NEOX HUB",
			FileName = "GrowWings",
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
	v18.NEOX_GW_Unload = function()
		v942()
		pcall(function()
			v27:Destroy()
		end)
	end
	pcall(function()
		v27:OnUnload(v942)
	end)
	pcall(function()
		v883:HeaderButton({
			Icon = "discord",
			Tooltip = "Copy Discord invite",
			Callback = function()
				v27:Copy("https://discord.gg/uC5e2NWFQX")
			end
		})
	end)

	local function v946(p170, p171)
		local ok, result = pcall(p171)

		if not ok then
			v38("NEOX HUB", p170 .. " failed to load: " .. tostring(result), "Error")
		end
	end
	local function v949(p172, p173, p174, p175)
		local v950 = v38
		local v951 = p172
		local v952 = p173 and (p175 or "Done.")

		if not v952 then
			v952 = tostring(p174 or "That didn't work.")
		end

		local v953 = p173 and "Success"

		v950(v951, v952, v953 or "Warning")
	end
	local function v954(p176)
		local t73 = {}

		if type(p176) == "table" then
			local v956, v957, v958 = pairs(p176)
			local v959 = geniter(v956, v957, v958)
			local v960 = table.pack(v959())

			if v960[1] then
				local v961 = v960[2]
				local v962 = v960[3]

				while true do
					if type(v961) == "number" and type(v962) == "string" then
						t73[v962] = true

						local v963 = table.pack(v959())

						if not v963[1] then
							break
						end

						v961 = v963[2]
						v962 = v963[3]

						continue
					end

					if type(v961) == "string" and v962 == true then
						t73[v961] = true
					end

					local v964 = table.pack(v959())

					if not v964[1] then
						break
					end

					v961 = v964[2]
					v962 = v964[3]
				end
			end
		elseif type(p176) == "string" then
			t73[p176] = true
		end

		return t73
	end
	local function v965(p177, p178, p179, p180, p181)
		if type(p179) ~= "table" or #p179 == 0 then
			p179 = { "Loading..." }
		end

		local _

		return p177:Dropdown({
			Title = p178,
			Values = p179,
			Multi = true,
			AllowNone = true,
			Flag = p180,
			Callback = function(p182)
				t3[p181] = v954(p182)
			end
		})
	end
	local function v968(p183)
		local v969 = tostring(p183 or ""):lower():gsub("[,%s%$]", "")
		local v970 = ({
			k = 1000,
			m = 1000000,
			b = 1e9,
			t = 1e12,
			qa = 1e15,
			qi = 1e18,
			sx = 1e21
		})[v969:match("%a+$") or ""] or 1

		return (tonumber(v969:match("^[%d%.]+")) or 0) * v970
	end
	local function v971()
		local t74 = {}

		for i, v in ipairs(t12.bands()) do
			table.insert(t74, i .. ". " .. tostring(v.Name))
		end

		return t74
	end
	local function v975(p184)
		p184:Section("Overview")
		v888(v918(p184, "Status", "Checking..."), {
			{
				label = "Cash",
				fn = function()
					return "$" .. v49(t12.money()) .. "  (+$" .. v49(t12.attr("IncomePerSec", 0)) .. "/s)"
				end
			},
			{
				label = "Carrying",
				fn = function()
					local v976, v977 = t12.carry()

					return v976 .. " / " .. v977
				end
			},
			{
				label = "Stamina",
				fn = function()
					local v978, v979 = t12.stamina()

					return math.floor(v978) .. " / " .. math.floor(v979) .. "  (" .. t12.flight() .. ")"
				end
			},
			{
				label = "Wild Pets",
				fn = function()
					local v980, v981 = t15.count()

					return v980 .. " flying  |  " .. v981 .. " match your picks"
				end
			},
			{
				label = "Caught This Session",
				fn = function()
					return t2.caught .. "  (" .. v49(t60.perHour(t2.caught)) .. "/h)"
				end
			},
			{
				label = "Now",
				fn = function()
					return v30("autoCatch") and t15.note or "Off"
				end
			}
		}, 0.5)
		p184:Section("Auto Catch")
		t67.autoCatch = v909(p184, "Auto Catch Pets", "AutoCatch", function(p185)
			t3.autoCatch = p185
			t53.hook()

			if p185 then
				v35("Catch", 0.1, t15.step)
			else
				v37("Catch")
				t15.note = "Off"
			end
		end)
		v913(p184, "Flight Speed (% Of Your Wings' Speed)", "FlySafety", 50, 100, 95, 5, v880("flySafety"))
		v965(p184, "Only Catch These Rarities (Empty = All)", t12.rarities(), "CatchRarities", "catchRarities")
		v965(p184, "Only Catch These Mutations (Empty = Any)", t12.mutations(), "CatchMuts", "catchMuts")
		v913(p184, "Highest Zone To Hunt In (0 = Any)", "MaxZone", 0, math.max(#t12.bands(), 17), 0, 1, v880("maxZone"))
		v913(p184, "Rest Until Stamina Is Back To (%)", "RestAt", 10, 100, 35, 5, v880("restAt"))
		v909(p184, "Refuel Stamina On Islands (Unlimited Range)", "IslandHop", v880("islandHop"))
		v909(p184, "Also Grab Dropped Pets", "CatchDropped", v880("catchDropped"))
		p184:Section("Rare Pet Hunter")
		v965(p184, "Rarities To Hunt", t12.rarities(), "NotifyRarities", "notifyRarities")
		v879(v918(p184, "Hunter", "Checking..."), function()
			local v982 = t51.matches()

			if #v982 == 0 then
				return "No hunted pets flying in this server\nNow: " .. t51.note
			end

			table.sort(v982, function(p186, p187)
				return p186.value > p187.value
			end)

			local t75 = {}

			for i, v in ipairs(v982) do
				if i > 5 then
					break
				end

				table.insert(t75, t12.petLabel(v.A.Species, v.A.Size, v.mut) .. " [" .. v.rarity .. "] in " .. t12.zoneName(v.pos.Y))
			end

			return table.concat(t75, "\n")
		end, 1)
		v911(p184, "Notify Me When One Spawns", "NotifyOn", 2, t51.step, v880("notifyOn"))
		v911(p184, "Server Hop Until One Is Flying", "HuntHop", 2, function()
			if #t51.matches() > 0 then
				t51.note = "Found one! Staying here"

				return
			end

			local v986 = math.max(v41(t3.huntWait, 20), 5) - (os.clock() - t51.joined)

			if v986 > 0 then
				t51.note = "Hopping in " .. math.ceil(v986) .. "s if nothing spawns"

				return
			end

			if not v39("huntHop", 20) then
				t51.note = "Hopping to a new server..."

				if not v865(false) then
					t51.note = "No other server found, retrying"
				end
			end
		end, function(p188)
			t3.huntHop = p188
			t51.joined = os.clock()

			if p188 then
				if next(t3.notifyRarities or {}) == nil then
					v38("Hunter", "Pick the rarities to hunt first.", "Warning")
				end
			end
		end)
		v913(p184, "Wait Before Hopping (Seconds)", "HuntWait", 5, 120, 20, 5, v880("huntWait"))
		p184:Section("Auto Grow")
		v879(v918(p184, "Grow", "Checking..."), t9.text, 1)
		t67.autoMolt = v911(p184, "Auto Grow Wings", "AutoMolt", 2, t9.step, v880("autoMolt"))
		v917(p184, "Grow My Wings Now", function()
			if t15.busy then
				v38("Grow", "Wait for the current catch to finish.", "Warning")

				return
			end

			t15.busy = true

			local ok, result = pcall(t9.molt)

			t15.busy = false
			v949("Grow", ok and result == true, t9.note, t9.note .. ".")
		end)
		p184:Section("Cutscenes")
		t67.autoSkip = p184:Toggle({
			Title = "Auto Skip Pet Reveals & Cutscenes",
			Value = t3.autoSkip == true,
			Flag = "AutoSkip",
			Callback = function(p189)
				t3.autoSkip = p189

				if p189 then
					v35("AutoSkip", 0.25, t49.step)
				else
					v37("AutoSkip")
					t49.setSlow(false)
				end
			end
		})

		if t67.autoSkip then
			table.insert(t66, t67.autoSkip)
		end

		v879(v918(p184, "Skipped", "Checking..."), function()
			return "Screens Skipped: " .. t49.count
		end, 2)
		p184:Section("Quick Actions")
		v917(p184, "Catch The Best Pet Now", function()
			local v989 = t15.best()

			if not v989 then
				v38("Catch", "No wild pets match your picks right now.", "Warning")

				return
			end

			if t15.go(v989) then
				t2.caught += 1
				v38("Catch", "Caught " .. t12.petLabel(v989.A.Species, v989.A.Size, v989.mut) .. "! Taking it home.", "Success")
				t15.bank()
			else
				v38("Catch", "Couldn't catch it. Your hands might be full or you're out of stamina.", "Warning")
			end
		end)
		v917(p184, "Go Home", function()
			t12.home(true)
		end)
		v917(p184, "Bring My Pets Home", function()
			v949("Home", t15.bank(), "Some pets didn't bank yet, try again.", "Pets are home.")
		end)
	end
	local function v990(p190)
		p190:Section("My Wings")
		v879(v918(p190, "Wings", "Checking..."), function()
			local v991 = t9.cost()
			local v992 = t9.bestPet()

			return "Wing Stage: " .. t12.stage() .. "\nFeathers: " .. v49(t12.feathers()) .. (v991 and "  (next molt: " .. v49(v991) .. ")" or "  (fully grown)") .. "\nWearing: " .. t12.speciesName(t12.attr("Species", "Sparrow")) .. " wings" .. "\nBest Wings You Own: " .. (v992 and t12.petLabel(v992.S, v992.Z, v992.M) or "None") .. "\nNow: " .. t9.note
		end, 1)
		p190:Section("Feathers")
		v879(v918(p190, "Feather Pickup", "Checking..."), function()
			return "Feathers Waiting: " .. #t10.list() .. "\nPicked Up This Session: " .. v49(t2.feathers) .. "\nNow: " .. t10.note
		end, 1)
		t67.autoFeathers = v911(p190, "Auto Collect Feathers", "AutoFeathers", 6, t10.collect, v880("autoFeathers"))
		v917(p190, "Collect Feathers Now", function()
			v949("Feathers", t10.collect() > 0, "No feathers waiting right now.", t10.note .. ".")
		end)
		p190:Section("Best Wings")
		t67.autoWings = v909(p190, "Auto Wear My Best Wings", "AutoWings", v880("autoWings"))
		v917(p190, "Wear My Best Wings Now", function()
			local v993, v994 = t9.wear()

			v949("Wings", v993, v994, t9.note .. ".")
		end)
		p190:Section("Ascend")
		v879(v918(p190, "Ascension", "Checking..."), t40.text, 1)
		v909(p190, "Auto Ascend When I Can", "AutoAscend", v880("autoAscend"))
		v917(p190, "Ascend Now", function()
			if t15.busy then
				v38("Ascend", "Wait for the current catch to finish.", "Warning")

				return
			end

			t15.busy = true

			local ok, result = pcall(t40.go)

			t15.busy = false
			v949("Ascend", ok and result == true, t40.note, t40.note .. ".")
		end)
		v917(p190, "Teleport To The Altar", function()
			local v997 = t12.config()
			local AltarPos = v997 and v997.Ascension and v997.Ascension.AltarPos

			if typeof(AltarPos) == "Vector3" then
				t12.place(AltarPos + Vector3.new(0, 4, 10), AltarPos)
			end
		end)
	end
	local function v999(p191)
		p191:Section("My Pets")
		v879(v918(p191, "Pets", "Checking..."), t11.text, 1)
		t67.autoPen = v909(p191, "Auto Put My Best Pets In The Pen", "AutoPen", v880("autoPen"))
		v917(p191, "Fill My Pen With My Best Pets", function()
			v949("Pen", t11.penBest(), t11.note, t11.note .. ".")
		end)
		p191:Section("Favorite")
		v965(p191, "Favorite These Rarities", t12.rarities(), "FavRarities", "favRarities")
		v909(p191, "Also Favorite Mutated Pets", "FavMuts", v880("favMuts"))
		v909(p191, "Auto Favorite Pets", "AutoFav", v880("autoFav"))
		v917(p191, "Favorite Picked Pets Now", function()
			local v1000 = t11.autoFav()

			v949("Favorite", v1000 > 0, "Nothing new to favorite.", "Favorited " .. v1000 .. " pets.")
		end)
		p191:Section("Mutation Potions")
		v879(v918(p191, "Potions", "Checking..."), function()
			local v1001 = t11.potionTarget()

			return "Potions: " .. t11.potions() .. "\nNext Pet: " .. (v1001 and t11.label(v1001) or "None")
		end, 1)
		v909(p191, "Auto Use Potions On My Best Pet", "AutoPotion", v880("autoPotion"))
		v917(p191, "Use A Potion Now", function()
			v949("Potions", t11.usePotion(), t11.note, t11.note .. ".")
		end)
		p191:Section("Index")
		t67.autoIndex = v909(p191, "Auto Claim Index Rewards", "AutoIndex", v880("autoIndex"))
		v917(p191, "Claim Index Rewards Now", function()
			v949("Index", t31.index(), "Nothing to claim yet.", "Claimed your index rewards.")
		end)
	end
	local function v1002()
		local v1003 = table.clone(t11.list())

		table.sort(v1003, function(p192, p193)
			return t11.value(p192) < t11.value(p193)
		end)

		local t76 = {}
		local t77 = {}

		for i, v in ipairs(v1003) do
			if not t11.protected(v) then
				local v1008 = i .. ". " .. t11.label(v) .. " [" .. t12.rarity(v.S) .. "] $" .. v49(t11.value(v)) .. "/s"

				table.insert(t76, v1008)
				t77[v1008] = v.Id
			end
		end

		if #t76 == 0 then
			t76 = { "No sellable pets" }
		end

		return t76, t77
	end
	local function v1009(p194)
		p194:Section("Overview")
		v879(v918(p194, "Sell", "Checking..."), function()
			local v1010 = t11.sellable()
			local n21 = 0

			for _, v in ipairs(v1010) do
				n21 += t11.sellPrice(v)
			end

			local v1014 = t12.snapshot()

			return "Pets: " .. #t11.list() .. " / " .. tostring(v1014 and v1014.InventoryCap or "?") .. (t11.full() and "  (FULL)" or "") .. "\nWould Sell: " .. #v1010 .. " pets for about $" .. v49(n21) .. "\nSold This Session: " .. t2.sold .. " (about $" .. v49(t2.soldValue) .. ")\nNow: " .. t11.note
		end, 1)
		p194:Section("What To Sell")
		v965(p194, "Sell These Rarities", t12.rarities(), "SellRarities", "sellRarities")
		v965(p194, "Only These Sizes (Empty = Any)", t11.sizes(), "SellSizes", "sellSizes")
		p194:Input({
			Title = "Only Sell Pets Earning Less Than ($/s)",
			Placeholder = "0 = any",
			Flag = "SellUnder",
			Callback = function(p195)
				t3.sellUnder = v968(p195)
			end
		})
		v913(p194, "Always Keep My Best Pets (Count)", "SellKeepBest", 0, 100, 0, 1, v880("sellKeepBest"))
		v909(p194, "Never Sell Mutated Pets", "SellKeepMuts", v880("sellKeepMuts"))
		p194:Section("Auto Sell")
		t67.autoSell = v909(p194, "Auto Sell Pets", "AutoSell", v880("autoSell"))
		v909(p194, "Only Sell When My Storage Is Full", "SellWhenFull", v880("sellWhenFull"))
		v917(p194, "Sell Picked Pets Now", function()
			v949("Sell", t11.sell() > 0, t11.note, t11.note .. ".")
		end)
		p194:Section("Preview")
		v879(v918(p194, "Cheapest Pets That Would Be Sold", "Checking..."), function()
			local v1015 = t11.sellable()

			if #v1015 == 0 then
				return "Nothing matches your picks"
			end

			local t78 = {}
			local v1017, v1018, v1019 = ipairs(v1015)
			local v1020 = geniter(v1017, v1018, v1019)
			local v1021 = table.pack(v1020())

			if v1021[1] then
				local v1022 = v1021[3]

				if v1021[2] > 8 then
					table.insert(t78, "...and " .. #v1015 - 8 .. " more")
				else
					while true do
						table.insert(t78, t11.label(v1022) .. " [" .. t12.rarity(v1022.S) .. "] - $" .. v49(t11.sellPrice(v1022)))

						local v1023 = table.pack(v1020())

						if v1023[1] then
							v1022 = v1023[3]

							if v1023[2] > 8 then
								table.insert(t78, "...and " .. #v1015 - 8 .. " more")

								break
							end
						else
							break
						end
					end
				end
			end

			return table.concat(t78, "\n")
		end, 2)
		p194:Section("Sell One Pet")

		local u1024, u1025 = v1002()
		local u1026
		local v1027 = p194:Dropdown({
			Title = "Pick A Pet",
			Values = u1024,
			AllowNone = true,
			Callback = function(p196)
				u1026 = type(p196) == "table" and p196[1] or p196
			end
		})

		v917(p194, "Refresh Pet List", function()
			local v1028, v1029 = v1002()

			u1024 = v1028
			u1025 = v1029
			u1026 = nil
			pcall(function()
				v1027:Refresh(u1024, false)
			end)
		end)
		v917(p194, "Sell This Pet", function()
			local v1030 = u1026 and u1025[u1026]

			if not v1030 then
				v38("Sell", "Pick a pet first.", "Warning")

				return
			end

			local v1031, v1032 = t11.sellOne(v1030)

			v949("Sell", v1031, v1032, t11.note .. ".")

			if v1031 then
				local v1033, v1034 = v1002()

				u1024 = v1033
				u1025 = v1034
				u1026 = nil
				pcall(function()
					v1027:Refresh(u1024, false)
				end)
			end
		end)
	end
	local function v1035(p197)
		p197:Section("Roost")
		v879(v918(p197, "My Roost", "Checking..."), t42.text, 1)
		v965(p197, "Call These Rarities (Empty = Best I Have)", t12.rarities(), "RoostRarities", "roostRarities")
		v909(p197, "Auto Call Roost Pets", "AutoRoost", v880("autoRoost"))
		v909(p197, "Auto Use Free Skips", "RoostSkip", v880("roostSkip"))
		v917(p197, "Call A Pet Now", function()
			v949("Roost", t42.call(next(t3.roostRarities or {}) == nil), t42.note, t42.note .. ".")
		end)
		v917(p197, "Catch My Roost Pet", function()
			if t15.busy then
				v38("Roost", "Wait for the current catch to finish.", "Warning")

				return
			end

			local v1036 = t42.catchMine()

			if not v1036 then
				v38("Roost", "No pet is waiting at your roost.", "Warning")

				return
			end

			t15.busy = true

			if pcall(t15.go, v1036) and t12.carry() > 0 then
				t15.bank()
			end

			t15.busy = false
		end)
		v917(p197, "Teleport To My Roost", function()
			local v1037 = t12.config()
			local Position = v1037 and v1037.Roost and v1037.Roost.Position

			if typeof(Position) == "Vector3" then
				t12.place(Position + Vector3.new(0, 6, 0))
			end
		end)
	end
	local function v1039(p198)
		p198:Section("Overview")
		v879(v918(p198, "PvP", "Checking..."), function()
			local n22 = 0

			for _, v in ipairs(t47.targets(true)) do
				if v.pet then
					n22 += 1
				end
			end

			return "Have Bat: " .. (t47.tool() and "Yes" or "No") .. "\nFlyers Carrying Pets: " .. n22 .. "\nHits: " .. t47.hits .. "  |  Pets Stolen: " .. t47.stolen .. "\nNow: " .. t47.note
		end, 1)
		p198:Section("Bat Aura")
		v911(p198, "Bat Aura", "BatAura", 0.15, t47.auraStep, function(p199)
			t3.batAura = p199

			if not p199 then
				t47.note = "Off"
			end
		end)
		v909(p198, "Only Hit Players Carrying Pets", "BatCarryOnly", v880("batCarryOnly"))
		p198:Section("Steal Pets")
		v965(p198, "Steal These Rarities (Empty = Any)", t12.rarities(), "StealRarities", "stealRarities")
		t67.autoSteal = v911(p198, "Auto Steal Pets", "AutoSteal", 0.3, t47.stealStep, function(p200)
			t3.autoSteal = p200
			t53.hook()

			if not p200 then
				t47.note = "Off"
			end
		end)
	end
	local function v1043()
		local t79 = {}
		local t80 = {}

		for _, v in ipairs(t32.buyable(false)) do
			local v1048 = t32.label(v)

			table.insert(t79, v1048)
			t80[v1048] = v.node.Id
		end

		if #t79 == 0 then
			t79 = { "Nothing buyable right now" }
		end

		return t79, t80
	end
	local function v1049(p201)
		p201:Section("Spending")
		p201:Input({
			Title = "Always Keep This Much Cash",
			Placeholder = "0",
			Flag = "KeepMoney",
			Callback = function(p202)
				t3.keepMoney = v968(p202)
			end
		})
		p201:Section("Sky Tree")
		v879(v918(p201, "Sky Tree Perks", "Checking..."), t32.text, 1)
		v965(p201, "Branches To Buy (Empty = All)", t32.categories(), "TreeCats", "treeCats")
		t67.autoTree = v909(p201, "Auto Buy Sky Tree Perks", "AutoTree", v880("autoTree"))

		local u1050, u1051 = v1043()
		local u1052
		local v1053 = p201:Dropdown({
			Title = "Pick A Perk",
			Values = u1050,
			AllowNone = true,
			Callback = function(p203)
				u1052 = type(p203) == "table" and p203[1] or p203
			end
		})

		local function v1054()
			local v1055, v1056 = v1043()

			u1050 = v1055
			u1051 = v1056
			u1052 = nil
			pcall(function()
				v1053:Refresh(u1050, false)
			end)
		end

		v917(p201, "Refresh Perk List", v1054)
		v917(p201, "Buy This Perk", function()
			local v1057 = u1052 and u1051[u1052]

			if not v1057 then
				v38("Sky Tree", "Pick a perk first.", "Warning")

				return
			end

			for _, v in ipairs(t32.buyable(false)) do
				if v.node.Id == v1057 then
					local v1060, v1061 = t32.buy(v)

					v949("Sky Tree", v1060, v1061, "Bought " .. tostring(v.node.Name) .. ".")
					v1054()

					return
				end
			end

			v38("Sky Tree", "That perk can't be bought right now.", "Warning")
			v1054()
		end)
		v917(p201, "Buy The Cheapest Perk", function()
			local v1062 = t32.buyable(true)[1]

			if v1062 then
				local v1063, v1064 = t32.buy(v1062)

				v949("Sky Tree", v1063, v1064, "Bought " .. tostring(v1062.node.Name) .. ".")

				return
			end

			v38("Sky Tree", "Nothing buyable in what you picked.", "Warning")
		end)
		p201:Section("Upgrades")
		v879(v918(p201, "Upgrade Levels", "Checking..."), t29.text, 1)

		local t81 = {}

		for _, v in ipairs(t29.LIST) do
			table.insert(t81, v.name)
		end

		v965(p201, "Upgrades To Buy (Empty = All)", t81, "UpgradePicks", "upgradePicks")
		t67.autoUpgrade = v911(p201, "Auto Buy Upgrades", "AutoUpgrade", 2, t29.step, v880("autoUpgrade"))

		for _, v in ipairs(t29.LIST) do
			v917(p201, "Buy " .. v.name, function()
				local v1070, v1071 = t29.buy(v)

				v949("Upgrades", v1070, v1071, "Bought " .. v.name .. ".")
			end)
		end

		p201:Section("Pet Storage")
		v879(v918(p201, "Pet Storage", "Checking..."), function()
			local v1072 = t11.storageCost()
			local v1073 = t12.snapshot()

			return "Space: " .. #t11.list() .. " / " .. tostring(v1073 and v1073.InventoryCap or "?") .. "\nMore Space Costs: " .. (v1072 and "$" .. v49(v1072) or "maxed")
		end, 1)
		v909(p201, "Auto Buy More Storage", "AutoStorage", v880("autoStorage"))
		v917(p201, "Buy More Storage Now", function()
			local v1074, v1075 = t11.buyStorage()

			v949("Storage", v1074, v1075, "Bought more pet storage.")
		end)
	end
	local function v1076(p204)
		p204:Section("Rewards")
		v879(v918(p204, "Rewards", "Checking..."), function()
			local v1077 = v42

			return "Playtime: " .. v1077(tonumber(t12.attr("GiftPlaytime", 0)) or 0) .. "\nRewards Claimed: " .. t2.claims .. "\nNow: " .. t31.note
		end, 1)
		t67.autoDaily = v909(p204, "Auto Claim Daily Reward", "AutoDaily", v880("autoDaily"))
		t67.autoGifts = v909(p204, "Auto Open Playtime Gifts", "AutoGifts", v880("autoGifts"))
		v909(p204, "Auto Claim Free Group Pet", "AutoFreePet", v880("autoFreePet"))
		v909(p204, "Auto Claim Quests", "AutoQuests", v880("autoQuests"))
		v917(p204, "Claim Daily Reward Now", function()
			v949("Daily", t31.daily(), "Already claimed today.", "Claimed your daily reward.")
		end)
		v917(p204, "Open Playtime Gifts Now", function()
			for k in pairs(t2.tried) do
				if tostring(k):sub(1, 4) == "gift" then
					t2.tried[k] = nil
				end
			end

			local v1079 = t31.gifts()

			v949("Gifts", v1079 > 0, "No gifts are ready yet.", "Opened " .. v1079 .. " gift" .. (v1079 == 1 and "" or "s") .. ".")
		end)
		p204:Section("Codes")

		local s1 = ""

		p204:Input({
			Title = "Code",
			Placeholder = "Type a code",
			Callback = function(p205)
				s1 = tostring(p205 or "")
			end
		})
		v917(p204, "Redeem This Code", function()
			local v1081, v1082 = t31.code(s1)

			v949("Codes", v1081, v1082, "Code redeemed!")
		end)
	end
	local function v1083(p206)
		p206:Section("Snowflakes")
		v879(v918(p206, "Frost Event", "Checking..."), function()
			return "Snowflakes Collected: " .. t2.flakes .. "\nFrost Flakes: " .. tostring(t12.attr("FrostFlakes", 0)) .. "\nNow: " .. t46.note
		end, 1)
		t67.autoFlakes = v911(p206, "Auto Collect Snowflakes", "AutoFlakes", 10, t46.collect, v880("autoFlakes"))
		v917(p206, "Collect Snowflakes Now", function()
			for i = 1, 10 do
				t2.tried["flake" .. i] = nil
			end

			local v1085 = t46.collect()

			v949("Snowflakes", v1085 > 0, "No snowflakes ready right now.", "Collected " .. v1085 .. " snowflakes.")
		end)
	end
	local function v1086(p207)
		p207:Section("This Session")
		v879(v918(p207, "Session", "Checking..."), t60.session, 1)
		p207:Section("Caught By Rarity")
		v879(v918(p207, "Rarities", "Checking..."), t60.rarities, 2)
		p207:Section("Recently Banked")
		v879(v918(p207, "Recent", "Checking..."), t60.recent, 2)
		v917(p207, "Reset Session Stats", function()
			t2.caught = 0
			t2.banked = 0
			t2.molts = 0
			t2.sold = 0
			t2.soldValue = 0
			t2.upgrades = 0
			t2.claims = 0
			t2.feathers = 0
			t2.flakes = 0
			t2.byRarity = {}
			t2.recent = {}
			t2.startClock = os.clock()
			t2.start.money = t12.money()
			v38("Stats", "Session stats reset.", "Success")
		end)
	end
	local function v1087(p208)
		p208:Section("Movement")
		t67.speedOn = v909(p208, "Walk Speed", "SpeedOn", function(p209)
			t3.speedOn = p209
			t53.hook()
		end)
		v913(p208, "Speed", "SpeedValue", 16, 200, 32, 1, v880("speed"))
		v909(p208, "Jump Power", "JumpOn", function(p210)
			t3.jumpOn = p210
			t53.hook()
		end)
		v913(p208, "Jump Power Amount", "JumpPower", 50, 300, 70, 5, v880("jumpPower"))
		v909(p208, "Infinite Jump", "InfJump", function(p211)
			t3.infJump = p211
			t53.hook()
		end)
		t67.noclip = v909(p208, "Noclip", "Noclip", function(p212)
			t3.noclip = p212
			t53.hook()
		end)
		p208:Section("Teleport")

		local u1088

		p208:Dropdown({
			Title = "Zone",
			Values = v971(),
			AllowNone = true,
			Callback = function(p213)
				u1088 = type(p213) == "table" and p213[1] or p213
			end
		})
		v917(p208, "Teleport To That Zone", function()
			local v1089 = tonumber(tostring(u1088 or ""):match("^(%d+)"))
			local v1090 = v1089 and t12.bands()[v1089]
			local v1091 = v47()

			if not v1090 or not v1091 then
				v38("Teleport", "Pick a zone first.", "Warning")

				return
			end

			t12.place(Vector3.new(v1091.Position.X, ((tonumber(v1090.MinY) or 0) + (tonumber(v1090.MaxY) or 0)) / 2, v1091.Position.Z))
		end)
		v917(p208, "Teleport Home", function()
			t12.home(true)
		end)
		p208:Section("AFK")
		t67.antiAfk = v909(p208, "Anti AFK", "AntiAfk", v880("antiAfk"))
		t67.autoReconnect = v909(p208, "Auto Reconnect On Kick", "AutoReconnect", v880("autoReconnect"))
	end
	local function v1092(p214)
		p214:Section("ESP")

		local function v1093(p215, p216, p217)
			local function v1094(p218)
				t3[p217] = p218

				if v30("petEsp") or v30("featherEsp") then
					v35("Esp", 0.1, t54.step)
				else
					v37("Esp")
					t54.clear()
				end
			end

			return v909(p214, p215, p216, v1094)
		end

		t67.petEsp = v1093("Wild Pet ESP", "PetEsp", "petEsp")
		v965(p214, "Only Show These Rarities (Empty = All)", t12.rarities(), "EspRarities", "espRarities")
		v913(p214, "Max Pets Shown", "EspMax", 5, 100, 40, 5, v880("espMax"))
		v1093("Feather ESP", "FeatherEsp", "featherEsp")
		p214:Section("World")
		v909(p214, "Full Bright", "FullBright", function(p219)
			t3.fullBright = p219
			v852(p219)
		end)
		p214:Section("Screen")
		v909(p214, "On-Screen Info", "Overlay", function(p220)
			t3.overlay = p220
			t71.sync(p220)
		end)
		p214:Section("Camera")
		v911(p214, "Custom FOV", "FovOn", 0.1, t59.fov, function(p221)
			t3.fovOn = p221

			if not p221 then
				t59.fov()
			end
		end)
		v913(p214, "FOV", "FovValue", 30, 120, 90, 1, v880("fov"))
	end
	local function v1095(p222)
		p222:Section("Performance")
		v909(p222, "FPS Cap", "FpsCapOn", function(p223)
			t3.fpsCapOn = p223

			local v1096 = v884(p223 and (tonumber(t3.fps) or 240) or 0)

			t2.fpsSet = v1096 and p223 or t2.fpsSet

			if p223 and not v1096 then
				v38("Performance", "Your executor does not support FPS cap.", "Warning")
			end
		end)
		v913(p222, "Max FPS", "FpsValue", 15, 360, 240, 1, function(p224)
			t3.fps = p224

			if t3.fpsCapOn then
				v884(p224)
			end
		end)
		v909(p222, "No Rendering", "NoRender", function(p225)
			RunService:Set3dRenderingEnabled(not p225)
		end)
		v909(p222, "Hide Particles", "NoParticles", function(p226)
			t3.noParticles = p226
			v861(p226)
		end)
		v909(p222, "Low Graphics", "LowGraphics", function(p227)
			t3.lowGraphics = p227
			t58.apply(p227)
		end)
		v909(p222, "Stop Rendering When Roblox Is In The Background", "BgNoRender", function(p228)
			t3.bgNoRender = p228

			if not p228 and t2.bgOff then
				t2.bgOff = false
				RunService:Set3dRenderingEnabled(true)
			end
		end)
	end
	local function v1097(p229)
		p229:Section("Discord Webhook")
		p229:Input({
			Title = "Webhook Link",
			Placeholder = "https://discord.com/api/webhooks/...",
			Flag = "WebhookUrl",
			Callback = function(p230)
				t3.webhook = tostring(p230 or "")
			end
		})
		v917(p229, "Send Test Message", function()
			local v1098, v1099 = t8.send("NEOX HUB Connected", t8.progress())

			v38("Webhook", v1098 and "Test message sent." or v1099, v1098 and "Success" or "Warning")
		end)
		p229:Section("Send Me A Message When")
		v909(p229, "I Catch A Rare Pet", "HookPet", v880("hookPet"))
		p229:Dropdown({
			Title = "Rare Means At Least",
			Values = t12.rarities(),
			AllowNone = true,
			Flag = "HookPetMin",
			Callback = function(p231)
				if type(p231) == "table" then
					p231 = p231[1]
				end

				t3.hookPetMin = p231
			end
		})
		v909(p229, "I Catch A Mutated Pet", "HookMutated", v880("hookMutated"))
		v909(p229, "A Hunted Rarity Spawns", "HookSpawn", function(p232)
			t3.hookSpawn = p232

			if p232 then
				v35("HuntWatch", 2, t51.step)
			elseif not v30("notifyOn") then
				v37("HuntWatch")
			end
		end)
		v909(p229, "My Wings Grow", "HookMolt", v880("hookMolt"))
		v909(p229, "Progress Report", "HookReport", function(p233)
			t3.hookReport = p233
			t64.lastReport = os.clock()
		end)
		v913(p229, "Report Every (Minutes)", "ReportEvery", 5, 120, 30, 5, v880("reportEvery"))
	end
	local function v1100(p234)
		p234:Section("Overview")
		v879(v918(p234, "Server Info", "Checking..."), t60.server, 1)
		p234:Section("Server")
		v911(p234, "Auto Hop When Ping Is High", "PingHop", 5, t70.step, function(p235)
			t3.pingHop = p235
			t70.since = nil
		end)
		v913(p234, "Max Ping (ms)", "HopPing", 150, 1500, 400, 50, v880("hopPing"))
		v917(p234, "Rejoin", v866)
		v917(p234, "Server Hop", function()
			if not v865(false) then
				v38("Server", "No other server found.", "Warning")
			end
		end)

		local function v1101()
			if not v865(true) then
				v38("Server", "No other server found.", "Warning")
			end
		end

		v917(p234, "Join Smallest Server", v1101)
		p234:Section("Utility")
		v917(p234, "Copy Job Id", function()
			v27:Copy(game.JobId)
		end)
	end
	local function v1102(p236, p237)
		local _

		return setmetatable({}, {
			__index = function(p238, p239)
				local v1105 = p236[p239]

				if type(v1105) ~= "function" then
					return v1105
				end

				local function v1106(...)
					local ok, result = pcall(v1105, p236, select(2, ...))

					if ok then
						return result
					end

					v38("NEOX HUB", p237 .. ": " .. tostring(result), "Error")

					return nil
				end

				return v1106
			end
		})
	end
	local function v1109(p240, p241, p242, p243)
		local _

		return p240:Tab({
			Title = p241,
			Icon = p242,
			Build = function(p244)
				v946(p241, function()
					p243(v1102(p244, p241))
				end)
			end
		})
	end

	local v1114 = v883:TabSection({
		Title = "Main"
	})

	v1109(v1114, "Farm", "rocket", v975)
	v1109(v1114, "Wings", "feather", v990)
	v1109(v1114, "Pets", "paw-print", v999)
	v1109(v1114, "Roost", "bird", v1035)
	v1109(v1114, "PvP", "swords", v1039)
	v1109(v1114, "Shop", "shopping-cart", v1049)
	v1109(v1114, "Sell", "badge-dollar-sign", v1009)
	v1109(v1114, "Rewards", "gift", v1076)
	v1109(v1114, "Frost Event", "snowflake", v1083)
	v1109(v1114, "Stats", "trophy", v1086)

	local v1115 = v883:TabSection({
		Title = "Utility"
	})

	v1109(v1115, "Player", "user", v1087)
	v1109(v1115, "Visuals", "eye", v1092)
	v1109(v1115, "Performance", "gauge", v1095)
	v1109(v1115, "Webhook", "bell", v1097)
	v1109(v1115, "Server", "server", v1100)
	v946("Settings", function()
		local v1116 = v883:SettingsTab({
			Server = false
		})

		v1116:Section("Keybinds")

		local function v1117(p245, p246, p247)
			v1116:Keybind({
				Title = p245,
				Flag = p246,
				Callback = function()
					if not t67[p247] then
						pcall(function()
							v883:BuildAllTabs()
						end)
					end

					local v1118 = t67[p247]

					if v1118 then
						v1118:Set(not v1118.Value)
					end
				end
			})
		end

		v1117("Auto Catch Pets Key", "AutoCatchKey", "autoCatch")
		v1117("Auto Collect Feathers Key", "AutoFeathersKey", "autoFeathers")
		v1117("Auto Grow Wings Key", "AutoMoltKey", "autoMolt")
		v1117("Auto Buy Upgrades Key", "AutoUpgradeKey", "autoUpgrade")
		v1117("Auto Buy Sky Tree Key", "AutoTreeKey", "autoTree")
		v1117("Auto Sell Key", "AutoSellKey", "autoSell")
		v1117("Wild Pet ESP Key", "PetEspKey", "petEsp")
		v1117("Noclip Key", "NoclipKey", "noclip")
		v1117("Auto Steal Pets Key", "AutoStealKey", "autoSteal")
		v1116:Keybind({
			Title = "Go Home Key",
			Flag = "GoHomeKey",
			Callback = function()
				task.spawn(t12.home, true)
			end
		})
		v1116:Keybind({
			Title = "Stop Everything Key",
			Flag = "StopAllKey",
			Callback = function()
				for _, v in ipairs(t66) do
					if type(v) == "table" and v.Value == true and type(v.Set) == "function" then
						pcall(v.Set, v, false)
					end
				end

				t15.note = "Off"
				v38("NEOX HUB", "Stopped every auto feature.", "Warning")
			end
		})
	end)
end

pcall(function()
	v33(UserInputService.WindowFocusReleased, function()
		if t3.bgNoRender then
			t2.bgOff = true
			RunService:Set3dRenderingEnabled(false)
		end
	end)
	v33(UserInputService.WindowFocused, function()
		if t2.bgOff then
			t2.bgOff = false
			RunService:Set3dRenderingEnabled(true)
		end
	end)
end)
v33(LocalPlayer.Idled, function()
	if t3.antiAfk then
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
	end
end)

do
	pcall(function()
		v33(GuiService.ErrorMessageChanged, function()
			if t3.autoReconnect then
				task.delay(4, v866)
			end
		end)
	end)
end

pcall(function()
	local State = t12.remote("State")

	if State then
		v33(State.OnClientEvent, function(p248)
			if type(p248) == "table" then
				t12.snap = p248
			end
		end)
	end
end)
pcall(function()
	local Banked = t12.remote("Banked")

	if Banked then
		v33(Banked.OnClientEvent, t8.banked)
	end
end)

if t3.autoSkip then
	v35("AutoSkip", 0.25, t49.step)
end

v35("Rewards", 3, t31.step)
v35("Watch", 1, t64.step)