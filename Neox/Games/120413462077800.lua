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
local GuiService = game:GetService("GuiService")
local LocalPlayer = Players.LocalPlayer

local function v13()
	local ok, result = pcall(function()
		return getgenv()
	end)
	local _G_ = ok and type(result) == "table" and result or _G

	return _G_
end

local v17 = v13()

if type(v17.NEOX_SWSA_Unload) == "function" then
	pcall(v17.NEOX_SWSA_Unload)
end

local function v18()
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

local v26 = v18()

if not v26 then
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
	stolen = 0,
	hatched = 0,
	sold = 0,
	planted = 0,
	loaded = 0,
	smashed = 0,
	eggsSold = 0,
	soldMoney = 0,
	upgrades = 0,
	trips = 0,
	grabbed = 0
}
local t3 = {
	autoSteal = false,
	stealMode = nil,
	stealRarities = {},
	stealMuts = {},
	minValue = 0,
	retarget = false,
	eggNames = {},
	goHomeAt = 1,
	fillArms = false,
	rushRare = false,
	autoPlantStored = false,
	trainIdle = false,
	hopNoEggs = false,
	hopAfter = 60,
	autoTrain = false,
	autoHatch = false,
	autoEquipBest = false,
	autoSell = false,
	autoSellEggs = false,
	sellPetRarities = {},
	sellEggRarities = {},
	keepMuts = {},
	keepTop = 0,
	sellWhenAbove = 0,
	favRarities = {},
	favMuts = {},
	autoFav = false,
	keepMoney = 0,
	hookHatch = false,
	hookFull = false,
	resetStuck = false,
	hookHatchMin = nil,
	autoIndex = false,
	autoLoad = false,
	autoLever = false,
	autoUpgradeBase = false,
	autoUpgradeTrainer = false,
	autoUpgradeSmasher = false,
	autoDaily = false,
	autoGift = false,
	autoOffline = false,
	eggEsp = false,
	rareOnlyEsp = false,
	fullBright = false,
	overlay = false,
	fovOn = false,
	fov = 90,
	noParticles = false,
	lowGraphics = false,
	gamePerf = false,
	webhook = "",
	hookReport = false,
	hookEvery = 30,
	hookRare = false,
	pingHop = false,
	hopPing = 400,
	antiAfk = false,
	autoReconnect = false,
	fpsCapOn = false,
	fps = 240
}

local function v29(p1)
	return t3[p1] == true
end

local t4 = {}
local t5 = {}

local function v32(p2, p3)
	local connection = p2:Connect(function(...)
		pcall(p3, ...)
	end)

	table.insert(t4, connection)

	return connection
end
local function v34(p4, p5, p6)
	if t5[p4] then
		return
	end

	local t6 = {}

	t5[p4] = t6
	task.spawn(function()
		while t2.alive do
			if t5[p4] == t6 then
				pcall(p6)

				if t5[p4] == t6 then
					task.wait(p5 and p5 > 0 and p5 or nil)

					continue
				end
			end

			break
		end
	end)
end
local function v36(p7)
	t5[p7] = nil
end
local function v37(p8, p9, p10)
	pcall(function()
		v26:Notify(p8, p9, p10 or "Info", 4)
	end)
end
local function v38(p11, p12)
	local v39 = t2.tried[p11]

	if v39 and os.clock() < v39 then
		return true
	end

	if p12 then
		t2.tried[p11] = os.clock() + p12
	end

	return false
end
local function v40(p13)
	return LocalPlayer:GetAttribute(p13)
end
local function v41(p14, p15)
	return tonumber(p14) or p15 or 0
end
local function v42(p16)
	local v43 = tostring(p16 or ""):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2"):gsub("_", " ")

	return v43
end
local function v44(p17)
	local v45 = math.max(math.floor(p17), 0)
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
local function v51(p18)
	local v52 = tonumber(p18) or 0
	local t7 = {
		"",
		"K",
		"M",
		"B",
		"T",
		"Qa",
		"Qi",
		"Sx"
	}
	local n1 = 1

	while math.abs(v52) >= 1000 and n1 < #t7 do
		v52 /= 1000
		n1 += 1
	end

	if n1 == 1 then
		return tostring(math.floor(v52 + 0.5))
	end

	return string.format("%.2f", v52):gsub("%.?0+$", "") .. t7[n1]
end
local function v55()
	return LocalPlayer.Character
end

local t8 = {
	ghost = 0,
	rawCarry = function()
		local v57 = v55()

		return v57 and tonumber(v57:GetAttribute("Carry")) or 0
	end
}

t8.carry = function()
	local v58 = t8.rawCarry()

	if v58 < t8.ghost then
		t8.ghost = v58
	end

	return v58 - t8.ghost
end
t8.training = function()
	local v59 = v55()

	return v59 ~= nil and v59:GetAttribute("Training") == true
end
t8.money = function()
	return tonumber(v40("Money")) or 0
end
t8.strength = function()
	return tonumber(v40("Strength")) or 0
end
t8.arms = function()
	local v60 = v55()
	local SpiderPack = v60 and v60:FindFirstChild("SpiderPack")

	return SpiderPack and tonumber(SpiderPack:GetAttribute("Arms")) or 2
end

local t9

t9 = {
	mine = function()
		local Map = workspace:FindFirstChild("Map")
		local Bases = Map and Map:FindFirstChild("Bases")

		if not Bases then
			return nil
		end

		for _, child in ipairs(Bases:GetChildren()) do
			if child:GetAttribute("OwnerUserId") == LocalPlayer.UserId then
				return child
			end
		end

		return nil
	end,
	pos = function()
		local v67 = t9.mine()

		if not v67 then
			return nil
		end

		local ok, result = pcall(v67.GetPivot, v67)

		return ok and result.Position or nil
	end,
	trainPrompt = function()
		local workspace_ = t9.mine() or workspace

		for _, descendant in ipairs(workspace_:GetDescendants()) do
			if descendant:IsA("ProximityPrompt") and descendant.ActionText == "Train" then
				return descendant
			end
		end

		return nil
	end
}

local function fence()
	local v74 = t9.mine()

	return v74 and v74:FindFirstChild("Fence")
end

t9.fence = fence
t9.penSize = function(p19)
	local v75 = (tonumber(p19:GetAttribute("PlotSize")) or 70) / 2

	return v75, tonumber(p19:GetAttribute("Depth")) or v75 * 2
end
t9.penMiddle = function()
	local v76 = t9.fence()

	if not v76 then
		return nil
	end

	local v77, v78 = t9.penSize(v76)

	return v76:GetPivot() * Vector3.new(0, 0, -v77 + v78 / 2)
end
t9.inPen = function(p20, p21)
	local v79 = t9.fence()

	if v79 then
		if p20 then
			local v80, v81 = t9.penSize(v79)
			local v82 = v79:GetPivot():PointToObjectSpace(p20)
			local v83 = p21 or 0

			return math.abs(v82.X) < v80 + v83 and v82.Z > -v80 - v83 and v82.Z < -v80 + v81 + v83
		end
	end

	return false
end

do
	t9.growing = function()
		local v84 = t9.mine()
		local t10 = {}
		local GrowingEggs = v84 and v84:FindFirstChild("GrowingEggs")

		if GrowingEggs then
			for _, child in ipairs(GrowingEggs:GetChildren()) do
				local ok, result = pcall(child.GetPivot, child)

				if ok then
					table.insert(t10, result.Position)
				end
			end
		end

		return t10
	end
end

t9.spotIndex = 0
t9.plantSpot = function()
	local v91 = t9.fence()

	if not v91 then
		return nil
	end

	local v92, v93 = t9.penSize(v91)
	local pivot = v91:GetPivot()
	local v95 = t9.growing()
	local v96 = math.max(math.floor((v92 * 2 - 10) / 7), 2)
	local v97 = math.max(math.floor((v93 - 10) / 7), 2)
	local v98 = v96 * v97

	for i = 1, v98 do
		t9.spotIndex = t9.spotIndex % v98 + 1

		local v100 = t9.spotIndex - 1
		local v101 = pivot:PointToWorldSpace(Vector3.new(-v92 + 5 + v100 % v96 * ((v92 * 2 - 10) / math.max(v96 - 1, 1)), 0, -v92 + 5 + math.floor(v100 / v96) * ((v93 - 10) / math.max(v97 - 1, 1))))
		local v102 = true

		for _, v in ipairs(v95) do
			if (Vector3.new(v.X, 0, v.Z) - Vector3.new(v101.X, 0, v101.Z)).Magnitude < 5 then
				v102 = false

				break
			end
		end

		if v102 then
			return v101
		end
	end

	return pivot:PointToWorldSpace(Vector3.new(math.random(-10, 10), 0, -v92 + v93 / 2 + math.random(-10, 10)))
end

do
	t9.machine = function()
		local v105 = t9.mine()

		return v105 and v105:FindFirstChild("EggMachine")
	end
end

t9.levels = nil
t9.capacity = function(p22)
	if not t9.levels then
		local ok, result = pcall(require, ReplicatedStorage:FindFirstChild("Bases") and ReplicatedStorage.Bases:FindFirstChild("Config"))
		local v108 = ok and type(result) == "table"

		t9.levels = v108 and result.Smasher and result.Smasher.Levels or {}
	end

	if not p22 then
		return 1
	end

	local v109 = t9.mine()
	local v110 = t9.levels[math.clamp(tonumber(p22:GetAttribute("Level")) or v109 and tonumber(v109:GetAttribute("SmasherLevel")) or 1, 1, math.max(#t9.levels, 1))]

	return v110 and tonumber(v110.Capacity) or 1
end
t9.machineIdle = function(p23)
	if not p23 or p23:GetAttribute("Running") then
		return false
	end

	local attribute = p23:GetAttribute("Stage")

	return attribute == nil or attribute == "Idle"
end

do
	t9.machineLoaded = function(p24)
		return p24 and tonumber(p24:GetAttribute("Loaded")) or 0
	end
end

t9.machineRoom = function()
	local v112 = t9.machine()

	return t9.machineIdle(v112) and t9.machineLoaded(v112) < t9.capacity(v112), v112
end

local function wallZ()
	local Map = workspace:FindFirstChild("Map")
	local NightWall = Map and Map:FindFirstChild("NightWall")
	local Above = NightWall and NightWall:FindFirstChild("Above")

	return Above and Above:IsA("BasePart") and Above.Position.Z or 0
end
local function v117(p25)
	local Parent = p25 and p25.Parent

	if Parent and Parent:IsA("Attachment") then
		Parent = Parent.Parent
	end

	local isBasePart = Parent and Parent:IsA("BasePart") and Parent

	return isBasePart or nil
end

local t11 = {
	data = nil,
	loading = false,
	state = function()
		local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
		local GameUI = PlayerGui and PlayerGui:FindFirstChild("GameUI")
		local GameClient = GameUI and GameUI:FindFirstChild("GameClient")
		local GetState = GameClient and GameClient:FindFirstChild("GetState")

		if not GetState then
			return nil
		end

		local ok, result = pcall(GetState.Invoke, GetState)

		return ok and type(result) == "table" and result or nil
	end
}

do
	t11.loadData = function()
		if not t11.data then
			if not t11.loading then
				t11.loading = true
				task.spawn(function()
					local Data = ReplicatedStorage:FindFirstChild("PetGame") and ReplicatedStorage.PetGame:FindFirstChild("Data")

					if Data then
						local ok, data = pcall(require, Data)

						if ok and type(data) == "table" then
							t11.data = data
						end
					end

					t11.loading = false
				end)

				return nil
			end
		end

		return t11.data
	end
end

t11.rarity = function(p26)
	local v130 = t11.loadData()

	if not v130 or type(v130.info) ~= "function" then
		return nil
	end

	local ok, result = pcall(v130.info, p26)

	return ok and type(result) == "table" and tonumber(result.rarity) or nil
end
t11.RARITIES = {
	"Common",
	"Uncommon",
	"Rare",
	"Epic",
	"Legendary",
	"Cosmic",
	"Secret",
	"Divine",
	"Immortal"
}
t11.act = function(...)
	local PetGame = ReplicatedStorage:FindFirstChild("PetGame")
	local Action = PetGame and PetGame:FindFirstChild("Remotes") and PetGame.Remotes:FindFirstChild("Action")

	if Action then
		Action:FireServer(...)
	end
end

do
	t11.eggReady = function(p27)
		local serverTimeNow = workspace:GetServerTimeNow()
		local v136 = tonumber(p27[5])
		local v137 = tonumber(p27[8]) or serverTimeNow
		local v138 = tonumber(p27[7]) or 1

		if v136 then
			return v136 - v137 - (serverTimeNow - v137) * v138 <= 0
		end

		return false
	end
end

t11.counts = function()
	local v139 = t11.state()

	if not v139 then
		return nil
	end

	local n2 = 0
	local n3 = 0
	local n4 = 0
	local eggs = v139.eggs or {}

	for _, egg in ipairs(eggs) do
		n2 += 1

		if t11.eggReady(egg) then
			n3 += 1
		end
	end

	local pets = v139.pets or {}

	for _ in ipairs(pets) do
		n4 += 1
	end

	return n2, n3, n4
end
t11.hatchStep = function()
	local v148 = t11.state()

	if not v148 then
		return
	end

	local eggs = v148.eggs or {}

	for _, egg in ipairs(eggs) do
		if v29("autoHatch") and t11.eggReady(egg) then
			if not v38("hatch" .. tostring(egg[1]), 5) then
				t11.act("Hatch", egg[1])
				t2.hatched += 1
				task.wait(0.4)
			end
		end
	end
end
t11.call = function(p28, ...)
	local v152 = t11.loadData()
	local v153 = v152 and v152[p28]

	if type(v153) ~= "function" then
		return nil
	end

	local ok, result = pcall(v153, ...)

	return ok and result or nil
end
t11.rarityName = function(p29)
	if not p29 then
		return nil
	end

	local data = t11.data
	local v157 = data and type(data.Rarities) == "table" and data.Rarities[p29]

	return v157 and type(v157.name) == "string" and v157.name or t11.RARITIES[p29]
end

do
	t11.mutName = function(p30)
		if p30 ~= nil then
			if p30 ~= "" then
				if p30 ~= "None" and p30 ~= false then
					return tostring(p30)
				end
			end
		end

		return "None"
	end
end

t11.petName = function(p31)
	local petName = t11.call("petName", p31)

	if type(petName) ~= "string" or petName == "" or petName == "Pet" then
		petName = tostring(p31):match("^([^:]+)") or tostring(p31)
	end

	return petName
end
t11.income = function(p32)
	return tonumber(t11.call("income", p32[2], p32[3], p32[4])) or 0
end
t11.maxPets = function()
	return t11.data and tonumber(t11.data.MaxPets) or 250
end

do
	t11.maxStored = function()
		local v159 = t11.data and tonumber(t11.data.MaxStoredEggs)

		return v159 or 200
	end
end

t11.storedCount = function(p33)
	local n5 = 0
	local stored = p33 and p33.stored or {}

	for _, v in pairs(stored) do
		n5 += tonumber(v) or 0
	end

	return n5
end
t11.best = function()
	local v164 = t11.state()
	local v165
	local v166
	local pets = v164 and v164.pets or {}

	for _, pet in ipairs(pets) do
		local v170 = t11.income(pet)

		if v165 then
			if not (v166 < v170) then
				continue
			end
		end

		v165 = pet
		v166 = v170
	end

	return v165, v166
end
t11.favStep = function()
	local favRarities = t3.favRarities or {}
	local favMuts = t3.favMuts or {}

	if next(favRarities) == nil and next(favMuts) == nil then
		return 0
	end

	local v173 = t11.state()
	local n6 = 0
	local pets = v173 and v173.pets or {}

	for _, pet in ipairs(pets) do
		if pet[5] ~= true then
			local v178 = t11.rarityName(t11.rarity(pet[2]))
			local v179 = t11.mutName(pet[3])

			if (v178 and favRarities[v178] or v179 ~= "None" and favMuts[v179]) and not v38("fav" .. tostring(pet[1]), 15) then
				t11.act("Fav", "P", pet[1])
				n6 += 1
				task.wait(0.15)
			end
		end
	end

	return n6
end

local t12 = {
	set = function(p34)
		local t13 = {}

		if type(p34) == "table" then
			for k, v in pairs(p34) do
				if type(k) == "number" then
					t13[v] = true
				elseif v then
					t13[k] = true
				end
			end
		elseif type(p34) == "string" then
			t13[p34] = true
		end

		return t13
	end,
	petPlan = function()
		local v184 = t11.state()

		if not v184 then
			return nil
		end

		local pets = v184.pets or {}
		local sellPetRarities = t3.sellPetRarities or {}

		if next(sellPetRarities) == nil then
			return {}, 0, #pets
		end

		local t14 = {}
		local equipped = v184.equipped or {}

		for _, v in ipairs(equipped) do
			t14[v] = true
		end

		local t15 = {}

		for _, pet in ipairs(pets) do
			table.insert(t15, {
				v = pet,
				income = t11.income(pet)
			})
		end

		table.sort(t15, function(p35, p36)
			return p35.income > p36.income
		end)

		local v194 = v41(t3.keepTop, 0)
		local keepMuts = t3.keepMuts or {}
		local favRarities = t3.favRarities or {}
		local favMuts = t3.favMuts or {}
		local t16 = {}
		local n7 = 0

		for i, v in ipairs(t15) do
			local v202 = v.v

			if v194 < i and not t14[v202[1]] and v202[5] ~= true then
				local v203 = t11.rarityName(t11.rarity(v202[2]))
				local v204 = t11.mutName(v202[3])
				local v205 = v29("autoFav") and (v203 and favRarities[v203] or v204 ~= "None" and favMuts[v204])

				if v203 and sellPetRarities[v203] and not (v204 ~= "None" and keepMuts[v204] or v205) then
					table.insert(t16, v202[1])
					n7 += tonumber(t11.call("petPrice", v202[2], v202[3], v202[4])) or 0
				end
			end
		end

		return t16, n7, #pets
	end,
	eggPlan = function()
		local v206 = t11.state()

		if not v206 then
			return nil
		end

		local v207 = t11.storedCount(v206)
		local sellEggRarities = t3.sellEggRarities or {}

		if next(sellEggRarities) == nil then
			return {}, 0, 0, v207
		end

		local t17 = {}
		local items = v206.items or {}

		for _, item in ipairs(items) do
			if type(item) == "table" and item[5] == true then
				t17[item[2]] = (t17[item[2]] or 0) + 1
			end
		end

		local t18 = {}
		local n8 = 0
		local n9 = 0
		local stored = v206.stored or {}

		for k, v in pairs(stored) do
			local max = math.max
			local v220 = max(0, (tonumber(v) or 0) - (t17[k] or 0))
			local v221 = t11.rarityName(t11.rarity(k))

			if v220 > 0 and v221 and sellEggRarities[v221] then
				t18[k] = v220
				n8 += v220
				n9 += (tonumber(t11.call("eggPrice", k)) or 0) * v220
			end
		end

		return t18, n9, n8, v207
	end
}

local function pets(p37)
	local v223, v224, v225 = t12.petPlan()

	if v223 then
		if #v223 ~= 0 then
			local n10, v227, v228

			if p37 then
				n10 = 50
				v227 = #v223 + 0
				v228 = 1 - n10
			else
				if v225 < v41(t3.sellWhenAbove, 0) then
					return 0
				end

				n10 = 50
				v227 = #v223 + 0
				v228 = 1 - n10
			end

			local v229 = v228 + n10
			local exitTo, v231, sold

			if n10 <= 0 then
				if not (v229 >= v227) then
					sold = t2.sold + #v223
					t2.sold = sold
					t2.soldMoney += v224

					return #v223, v224
				end

				local exitTo2

				while true do
					v231 = v229
					t11.act("Sell", {
						pets = table.move(v223, v231, math.min(v231 + 49, #v223), 1, {}),
						eggs = {}
					})
					task.wait(0.3)
					v229 += n10

					if not (n10 <= 0) then
						exitTo2 = 1

						break
					elseif v229 >= v227 then
						continue
					end

					break
				end

				if exitTo2 == 1 and v229 <= v227 then
					repeat
						v231 = v229
						exitTo = nil

						while true do
							t11.act("Sell", {
								pets = table.move(v223, v231, math.min(v231 + 49, #v223), 1, {}),
								eggs = {}
							})
							task.wait(0.3)
							v229 += n10

							if not (n10 <= 0) then
								exitTo = 1

								break
							end

							if v229 >= v227 then
								v231 = v229

								continue
							end

							break
						end
					until not (exitTo == 1 and v229 <= v227)
				end

				sold = t2.sold + #v223
				t2.sold = sold
				t2.soldMoney += v224

				return #v223, v224
			elseif v229 <= v227 then
				repeat
					v231 = v229
					exitTo = nil

					while true do
						t11.act("Sell", {
							pets = table.move(v223, v231, math.min(v231 + 49, #v223), 1, {}),
							eggs = {}
						})
						task.wait(0.3)
						v229 += n10

						if not (n10 <= 0) then
							exitTo = 1

							break
						end

						if v229 >= v227 then
							v231 = v229

							continue
						end

						break
					end
				until not (exitTo == 1 and v229 <= v227)

				sold = t2.sold + #v223
			else
				sold = t2.sold + #v223
			end

			t2.sold = sold
			t2.soldMoney += v224

			return #v223, v224
		end
	end

	return 0
end

t12.pets = pets
t12.eggs = function()
	local v234, v235, v236 = t12.eggPlan()

	if not v234 or v236 == 0 then
		return 0
	end

	t11.act("Sell", {
		pets = {},
		eggs = v234
	})
	t2.eggsSold += v236
	t2.soldMoney += v235

	return v236, v235
end

local t19 = {
	listCache = nil,
	listAt = 0
}

do
	t19.list = function()
		if not t19.listCache or not (os.clock() - t19.listAt < 0.25) then
			local v238 = t19.scan()
			local now = os.clock()

			t19.listCache = v238
			t19.listAt = now

			return v238
		end

		local t20 = {}

		for _, v in ipairs(t19.listCache) do
			if v.prompt.Parent and v.prompt.Enabled then
				table.insert(t20, v)
			end
		end

		return t20
	end
end

t19.scan = function()
	local t21 = {}

	local function v244(p38, p39)
		if not p38 then
			return
		end

		for _, descendant in ipairs(p38:GetDescendants()) do
			if descendant:IsA("ProximityPrompt") then
				if descendant.ActionText == "Steal" and descendant.Enabled then
					local v247 = v117(descendant)

					if v247 then
						table.insert(t21, {
							prompt = descendant,
							part = v247,
							model = v247:FindFirstAncestorOfClass("Model") or v247,
							rare = p39
						})
					end
				end
			end
		end
	end

	v244(workspace:FindFirstChild("EggsRare"), true)
	v244(workspace:FindFirstChild("Eggs"), false)

	return t21
end
t19.cache = setmetatable({}, {
	__mode = "k"
})
t19.MUTS = {
	{
		"EggModels",
		"None"
	},
	{
		"EggModelsShiny",
		"Shiny"
	},
	{
		"EggModelsGolden",
		"Golden"
	}
}

do
	local function v248(p40)
		local t22 = {}

		for _, descendant in ipairs(p40:GetDescendants()) do
			if descendant:IsA("BasePart") then
				if descendant.Name ~= "Root" then
					table.insert(t22, descendant.Name .. ":" .. descendant.Color:ToHex() .. ":" .. descendant.Material.Name)
				end
			end
		end

		table.sort(t22)

		return table.concat(t22, "|")
	end

	t19.index = function()
		if t19.idx then
			return t19.idx
		end

		local v252 = t11.loadData()
		local PetGame = ReplicatedStorage:FindFirstChild("PetGame")

		if not v252 or not PetGame then
			return nil
		end

		local idx = {
			bySig = {},
			byName = {},
			names = {}
		}

		for _, mut in ipairs(t19.MUTS) do
			local v257 = PetGame:FindFirstChild(mut[1])

			if v257 then
				for _, child in ipairs(v257:GetChildren()) do
					local v260 = v248(child)
					local t23 = {
						key = child.Name,
						mut = mut[2]
					}
					local v262 = idx.bySig[v260]

					if v262 and v262.key ~= t23.key then
						v262.dup = true
					else
						idx.bySig[v260] = t23
					end

					local attribute = child:GetAttribute("EggName")

					if type(attribute) == "string" and mut[2] == "None" then
						idx.byName[attribute] = child.Name
					end
				end
			end
		end

		t19.idx = idx

		return idx
	end
	t19.keyInfo = function(p41)
		local data = t11.data

		if data then
			if p41 then
				local ok, result = pcall(data.info, p41)

				return ok and type(result) == "table" and result or nil
			end
		end

		return nil
	end
	t19.info = function(p42)
		local model = p42.model
		local v268 = t19.cache[model]

		if v268 and v268.name == model.Name then
			return v268
		end

		local v269 = t19.index()

		if not v269 then
			return {
				name = model.Name,
				rarity = p42.rare and 5 or 1,
				income = 0,
				strength = 0,
				mut = "None",
				known = false
			}
		end

		local key
		local s1 = "None"
		local attribute = model:GetAttribute("Creature")
		local attribute2 = model:GetAttribute("Rank")

		if attribute then
			if t11.data then
				local ok, result = pcall(t11.data.key, attribute, attribute2 or 1)

				if ok then
					key = result
				end
			end
		end

		local v276 = v269.bySig[v248(model)]

		if v276 and not v276.dup then
			key = key or v276.key
			s1 = v276.mut
			v269.byName[model.Name] = v269.byName[model.Name] or v276.key
		end

		local v277 = key or v269.byName[model.Name]
		local attribute3 = model:GetAttribute("Mutation") or model:GetAttribute("Mut")

		if type(attribute3) == "string" and attribute3 ~= "" then
			s1 = attribute3
		end

		local v279 = t19.keyInfo(v277)

		if not v279 and not t11.data then
			t11.loadData()

			return {
				name = model.Name,
				key = v277,
				mut = s1,
				rarity = p42.rare and 5 or 1,
				income = 0,
				known = false
			}
		end

		local t24 = {
			name = model.Name,
			key = v277,
			mut = s1,
			rarity = v279 and tonumber(v279.rarity) or p42.rare and 5 or 1,
			income = v279 and tonumber(v279.income) or 0,
			biome = v279 and tonumber(v279.biome) or nil,
			known = v279 ~= nil
		}

		t19.cache[model] = t24

		return t24
	end
end

t19.rarityOf = function(p43)
	return t19.info(p43).rarity
end

do
	t19.rarityName = function(p44)
		return t11.RARITIES[p44 or 0] or "Unknown"
	end
end

t19.income = function(p45)
	local v281 = t19.info(p45)

	if v281.real == nil then
		local real = v281.key and tonumber(t11.call("income", v281.key, v281.mut, 1))

		if real and real > 0 then
			v281.real = real
		else
			local v283 = v281.mut == "Rainbow" and 10 or v281.mut == "Candy" and 6 or v281.mut == "Golden" and 3

			v283 = v283 or v281.mut == "Shiny" and 2 or 1
			v281.real = math.max(v281.income, 0) * v283
		end
	end

	return v281.real
end
t19.value = function(p46)
	return math.max(t19.income(p46), 1) * (p46.rare and 2 or 1)
end
t19.mutName = function(p47)
	local mut = t19.info(p47).mut

	return (mut == nil or mut == "None") and "Normal" or mut
end
t19.label = function(p48)
	local v285 = t19.info(p48)
	local v286 = v285.mut ~= "None" and v285.mut .. " " or ""
	local v287 = t19.income(p48)

	return v286 .. p48.model.Name .. "  [" .. t19.rarityName(v285.rarity) .. "]" .. (v287 > 0 and "  $" .. v51(v287) .. "/s" or "")
end
t19.names = function()
	local t25 = {}
	local t26 = {}

	for _, v in ipairs(t19.list()) do
		if not t25[v.model.Name] then
			t25[v.model.Name] = true
			table.insert(t26, v.model.Name)
		end
	end

	table.sort(t26)

	return t26
end

do
	t19.danger = function(p49)
		local v292 = t19.info(p49)
		local data = t11.data
		local biome = data and type(data.Biomes) == "table" and v292.biome and data.Biomes[v292.biome]

		return biome and tonumber(biome.strength) or 0
	end
end

t19.allowed = function(p50)
	local eggNames = t3.eggNames or {}

	if next(eggNames) ~= nil and not eggNames[p50.model.Name] then
		return false
	end

	local stealRarities = t3.stealRarities or {}

	if next(stealRarities) ~= nil and not stealRarities[t19.rarityName(t19.rarityOf(p50))] then
		return false
	end

	local stealMuts = t3.stealMuts or {}

	if next(stealMuts) ~= nil and not stealMuts[t19.mutName(p50)] then
		return false
	end

	if t3.stealMode == "Rare Spawns Only" and not p50.rare then
		return false
	end

	if v41(t3.minValue, 0) > 0 and t19.income(p50) < v41(t3.minValue, 0) then
		return false
	end

	return true
end
t19.score = function(p51, p52)
	if v29("rushRare") and p51.rare then
		return math.huge
	end

	local stealMode = t3.stealMode or "Best Value First"

	if stealMode == "Closest First" then
		return -p52
	end

	if stealMode == "Rarest First" then
		return t19.rarityOf(p51) * 1000000 + math.min(t19.value(p51), 1e300) / 1e300 - p52 / 10000000
	end

	if stealMode == "Smart (Value And Distance)" then
		return t19.value(p51) / (1 + p52 / 120)
	end

	return t19.value(p51)
end

do
	t19.pick = function(p53, p54, p55)
		local v299 = v49()

		if not v299 then
			return nil
		end

		local v300
		local v301
		local v302

		for _, v in ipairs(t19.list()) do
			if v.model ~= p54 then
				if (not p53[v.model] or not (os.clock() < p53[v.model])) and t19.allowed(v) and (not p55 or not (p55 < math.abs(v.part.Position.Z - wallZ()))) then
					local Magnitude = (v.part.Position - v299.Position).Magnitude
					local v306 = t19.score(v, Magnitude)

					if not v300 or v301 < v306 or v306 == v301 and Magnitude < v302 then
						v300 = v
						v301 = v306
						v302 = Magnitude
					end
				end
			end
		end

		return v300, v301
	end
end

t19.matching = function()
	local n11 = 0

	for _, v in ipairs(t19.list()) do
		if t19.allowed(v) then
			n11 += 1
		end
	end

	return n11
end
t19.best = function(p56)
	local v310
	local v311

	for _, v in ipairs(t19.list()) do
		local v314 = (not p56 or t19.allowed(v)) and t19.value(v) or -1

		if v314 >= 0 and (not v310 or v311 < v314) then
			v310 = v
			v311 = v314
		end
	end

	return v310
end

do
	t19.nearest = function()
		local v315 = v49()

		if not v315 then
			return nil
		end

		local v316
		local v317

		for _, v in ipairs(t19.list()) do
			local Magnitude = (v.part.Position - v315.Position).Magnitude

			if not v317 or Magnitude < v317 then
				v316 = v
				v317 = Magnitude
			end
		end

		return v316, v317
	end
end

local t27 = {
	dir = nil,
	patched = {},
	note = nil,
	manualUntil = 0,
	keys = {},
	sentAt = {},
	heading = nil,
	laneHeading = nil,
	LANE = 70,
	LANE_EDGE = 6,
	BAND = 6,
	local2 = function(p57)
		if not p57 or not workspace.CurrentCamera then
			return nil
		end

		local LookVector = workspace.CurrentCamera.CFrame.LookVector
		local vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)
		local RightVector = workspace.CurrentCamera.CFrame.RightVector
		local vector32 = Vector3.new(RightVector.X, 0, RightVector.Z)

		if vector3.Magnitude < 0.05 or vector32.Magnitude < 0.05 then
			return nil
		end

		return p57:Dot(vector32.Unit), p57:Dot(vector3.Unit)
	end
}

do
	t27.vector = function()
		local v326, v327 = t27.local2(t27.dir)

		if v326 then
			return Vector3.new(v326, 0, -v327)
		end

		return nil
	end
end

do
	t27.patch = function(p58)
		if type(p58) ~= "table" or t27.patched[p58] then
			return
		end

		local GetMoveVector = p58.GetMoveVector

		if type(GetMoveVector) ~= "function" then
			return
		end

		t27.patched[p58] = GetMoveVector
		p58.GetMoveVector = function(p59, ...)
			local v329 = t27.vector()

			if v329 then
				return v329
			end

			return GetMoveVector(p59, ...)
		end
	end
end

t27.camStep = function()
	local heading = t27.heading

	if heading then
		if not (os.clock() < t27.manualUntil) then
			local CurrentCamera = workspace.CurrentCamera
			local v332 = v49()

			if not CurrentCamera or not v332 then
				return
			end

			local vector3 = Vector3.new(heading.X, 0, heading.Z)

			if vector3.Magnitude < 0.05 then
				return
			end

			local Unit = vector3.Unit
			local CFrame_ = CurrentCamera.CFrame
			local v336 = v332.Position + Vector3.new(0, 2, 0)
			local v337 = math.clamp((CFrame_.Position - v336).Magnitude, 10, 40)
			local v338 = math.clamp(math.asin(math.clamp(-CFrame_.LookVector.Y, -1, 1)), math.rad(12), math.rad(40))
			local vector32 = Vector3.new(CFrame_.LookVector.X, 0, CFrame_.LookVector.Z)
			local v340 = vector32.Magnitude > 0.05 and vector32.Unit:Dot(Unit) > -0.9 and vector32.Unit:Lerp(Unit, 0.25) or Unit

			CurrentCamera.CFrame = CFrame.lookAt(v336 + (-(v340.Magnitude > 0.05 and v340.Unit or Unit) * math.cos(v338) + Vector3.new(0, math.sin(v338), 0)) * v337, v336)

			return
		end
	end
end

do
	t27.install = function()
		if t27.installed then
			return
		end

		t27.installed = true
		pcall(function()
			RunService:BindToRenderStep("NEOX_SWSA_Cam", Enum.RenderPriority.Last.Value, t27.camStep)
		end)
		pcall(function()
			local PlayerModule = LocalPlayer:FindFirstChild("PlayerScripts") and LocalPlayer.PlayerScripts:FindFirstChild("PlayerModule")

			if PlayerModule then
				t27.patch(require(PlayerModule):GetControls())
			end
		end)

		if type(getgc) == "function" then
			task.spawn(function()
				pcall(function()
					for i, v in ipairs(getgc(true)) do
						if type(v) == "table" then
							if rawget(v, "activeController") ~= nil then
								pcall(t27.patch, v)
							end
						end

						if i % 20000 == 0 then
							task.wait()
						end
					end
				end)
			end)
		end
	end
end

t27.key = function(p60, p61)
	if t27.keys[p60] == true == p61 then
		return
	end

	t27.keys[p60] = p61 or nil
	t27.sentAt[p60] = os.clock()
	pcall(function()
		game:GetService("VirtualInputManager"):SendKeyEvent(p61, p60, false, game)
	end)
end
t27.release = function()
	for k in pairs(t27.keys) do
		t27.key(k, false)
	end
end
t27.steer = function(p62)
	t27.dir = p62

	local v345, v346 = t27.local2(p62)

	if not v345 then
		t27.release()

		return
	end

	t27.key(Enum.KeyCode.W, v346 > 0.38)
	t27.key(Enum.KeyCode.S, v346 < -0.38)
	t27.key(Enum.KeyCode.D, v345 > 0.38)
	t27.key(Enum.KeyCode.A, v345 < -0.38)
end
t27.stop = function()
	t27.dir = nil
	t27.heading = nil
	t27.release()
end

do
	local function ours(p63)
		if t27.keys[p63] then
			return true
		end

		return t27.sentAt[p63] ~= nil and os.clock() - t27.sentAt[p63] < 1
	end

	t27.ours = ours
end

t27.unpatch = function()
	t27.stop()
	pcall(function()
		RunService:UnbindFromRenderStep("NEOX_SWSA_Cam")
	end)

	for k, v in pairs(t27.patched) do
		pcall(function()
			k.GetMoveVector = v
		end)
	end

	table.clear(t27.patched)
end

do
	t27.goTo = function(p64, p65, p66, p67, p68, p69)
		t27.install()

		local now = os.clock()
		local v351 = v49()

		if v351 then
			p66 = math.max(p66 or 25, (p64 - v351.Position).Magnitude / 8)
		end

		local Position
		local now2 = os.clock()
		local n12 = 0
		local n13 = 0

		while t2.alive and p67() do
			if not (os.clock() < t27.manualUntil) then
				local v356 = v49()

				if not v356 then
					t27.stop()

					return false
				end

				if t27.nightBlocked(v356.Position, p64) then
					t27.stop()
					t27.waitingWall = true
					task.wait(0.2)
					now = os.clock()
					now2 = os.clock()
					Position = nil

					continue
				end

				t27.waitingWall = false

				local v357 = p64 - v356.Position
				local vector3 = Vector3.new(v357.X, 0, v357.Z)

				if vector3.Magnitude <= p65 and (p68 or math.abs(v357.Y) <= p65 * 2) then
					if not p69 then
						t27.stop()
					end

					return true
				end

				if (p66 or 25) < os.clock() - now then
					t27.stop()

					return false
				end

				if Position and (v356.Position - Position).Magnitude > 1.5 then
					now2 = os.clock()
				end

				Position = v356.Position

				local Unit = vector3.Magnitude > 0.1 and vector3.Unit or Vector3.new(v356.CFrame.LookVector.X, 0, v356.CFrame.LookVector.Z).Unit

				if os.clock() - now2 > 1.5 then
					n12 = p68 and t27.laneHeading and 0 or os.clock() + 0.8
					now2 = os.clock()

					if n13 < os.clock() then
						n13 = os.clock() + 2
						task.spawn(function()
							t27.key(Enum.KeyCode.Space, true)
							task.wait(0.15)
							t27.key(Enum.KeyCode.Space, false)
						end)
					end
				end

				if os.clock() < n12 then
					Unit = (Unit + Vector3.new(-Unit.Z, 0, Unit.X) * 1.2).Unit
				end

				t27.heading = t27.laneHeading or Unit
				t27.steer(Unit)
				task.wait()

				continue
			end

			t27.stop()
			task.wait(0.2)
			now = os.clock()
		end

		if t27.coast then
			t27.coast = false
		else
			t27.stop()
		end

		return false
	end
end

t27.night = function()
	return workspace:GetAttribute("NightWall") == true
end
t27.wallZ = wallZ

do
	t27.nightBlocked = function(p70, p71)
		if not t27.night() then
			return false
		end

		local v360 = t27.wallZ()

		return p70.Z < v360 ~= (p71.Z < v360)
	end
end

t27.nightIn = function()
	if t27.night() then
		return 0
	end

	local serverTimeNow = workspace:GetServerTimeNow()
	local v362 = tonumber(workspace:GetAttribute("NightStart"))

	if v362 and serverTimeNow < v362 then
		return v362 - serverTimeNow
	end

	return 300 - serverTimeNow % 300
end
t27.center = function()
	local Map = workspace:FindFirstChild("Map")
	local SafeZoneSign = Map and Map:FindFirstChild("SafeZoneSign")

	if SafeZoneSign and SafeZoneSign:IsA("BasePart") then
		return SafeZoneSign.Position
	end

	return Vector3.new(0, 0, 13)
end

local function inLane(p72)
	return p72.Z < t27.center().Z - 10
end

t27.inLane = inLane
t27.travel = function(p73, p74, p75, p76)
	local v366 = v49()

	if not v366 then
		return false
	end

	local v367 = t27.center()
	local X = v367.X
	local Position = v366.Position
	local t28 = {}

	local function v371(p77, p78, p79)
		table.insert(t28, {
			at = p77,
			head = p78,
			flat = p79
		})
	end

	if t27.inLane(p73) then
		local vector3 = Position

		if not t27.inLane(Position) then
			if math.abs(Position.X - X) > 30 or v367.Z + 12 < Position.Z then
				v371(Vector3.new(X, Position.Y, v367.Z), nil, true)
			end

			vector3 = Vector3.new(X, Position.Y, v367.Z)
		end

		local v373 = p73.Z < vector3.Z and -1 or 1
		local vector32 = Vector3.new(0, 0, v373)

		if math.abs(vector3.Z - p73.Z) > 30 then
			local X2 = math.abs(vector3.X - X) <= t27.BAND and vector3.X or X

			if math.abs(vector3.X - X2) > 6 then
				v371(Vector3.new(X2, vector3.Y, vector3.Z), vector32, true)
			end

			v371(Vector3.new(X2, p73.Y, p73.Z - v373 * 6), vector32, true)
		end

		v371(p73, vector32, false)
	else
		local vector3 = Vector3.new(0, 0, 1)

		if t27.inLane(Position) then
			local X2 = math.abs(Position.X - X) <= t27.BAND and Position.X or X

			if math.abs(Position.X - X2) > 6 and Position.Z < v367.Z - 25 then
				v371(Vector3.new(X2, Position.Y, Position.Z), vector3, true)
			end

			if (Vector3.new(p73.X, 0, p73.Z) - Vector3.new(X, 0, v367.Z)).Magnitude > 12 then
				v371(Vector3.new(X2, Position.Y, v367.Z), vector3, true)
				v371(p73, nil, false)
			else
				v371(Vector3.new(X2, p73.Y, p73.Z), vector3, false)
			end
		else
			v371(p73, nil, false)
		end
	end

	local v378 = false

	for i, v in ipairs(t28) do
		t27.laneHeading = v.head

		if i == #t28 then
			v378 = t27.goTo(v.at, p74, p75, p76)

			continue
		end

		v378 = t27.goTo(v.at, 8, p75, p76, true, true)

		if not v378 and not p76() then
			break
		end
	end

	t27.laneHeading = nil
	t27.coast = false

	return v378
end

local v381, t29

do
	local function v383(p80)
		if p80 then
			if p80.Enabled then
				if type(fireproximityprompt) == "function" then
					return pcall(fireproximityprompt, p80)
				end

				local function v384()
					local VirtualInputManager = game:GetService("VirtualInputManager")

					VirtualInputManager:SendKeyEvent(true, p80.KeyboardKeyCode, false, game)
					task.wait(math.max(p80.HoldDuration, 0) + 0.15)
					VirtualInputManager:SendKeyEvent(false, p80.KeyboardKeyCode, false, game)
				end

				return pcall(v384)
			end
		end

		return false
	end

	v381 = function(p81)
		local Bases = ReplicatedStorage:FindFirstChild("Bases")
		local Remotes = Bases and Bases:FindFirstChild("Remotes")

		return Remotes and Remotes:FindFirstChild(p81)
	end
	t29 = {
		skip = setmetatable({}, {
			__mode = "k"
		}),
		full = false,
		noEggSince = nil,
		hop = nil,
		homeAt = function()
			if t29.full then
				return 1
			end

			if v29("fillArms") then
				return math.max(t8.arms(), 1)
			end

			return math.max(v41(t3.goHomeAt, 1), 1)
		end
	}

	local function v388()
		return ReplicatedStorage:FindFirstChild("EggDrop")
	end
	local function keepCarrying()
		return (v29("autoSteal") or v29("autoPlantStored") or v29("autoLoad")) and t8.carry() > 0
	end

	t29.keepCarrying = keepCarrying
	t29.loadMachine = function()
		local v390, v391 = t9.machineRoom()
		local HitPad = v391 and v391:FindFirstChild("HitPad")
		local PullLever = ReplicatedStorage:FindFirstChild("PullLever")

		if v390 and HitPad then
			if PullLever then
				t27.note = "Loading the egg machine"

				if not t27.travel(HitPad.Position, 16, 40, t29.keepCarrying) then
					return false
				end

				local n14 = 0

				for i = 1, 20 do
					if t9.machineRoom() and not (t8.carry() <= 0) then
						local v396 = t8.carry()

						PullLever:FireServer("Load")
						task.wait(0.5)

						if t8.carry() < v396 then
							n14 += v396 - t8.carry()

							continue
						end
					end

					break
				end

				t2.loaded += n14

				return n14 > 0
			end
		end

		return false
	end
	t29.pullLever = function()
		local v397 = t9.machine()
		local LeverSpot = v397 and v397:FindFirstChild("LeverSpot")
		local PullLever = ReplicatedStorage:FindFirstChild("PullLever")

		if not LeverSpot or not PullLever or not t9.machineIdle(v397) or t9.machineLoaded(v397) <= 0 then
			return false
		end

		if t9.machineLoaded(v397) < t9.capacity(v397) and t8.carry() > 0 then
			return false
		end

		if v38("leverwalk", 8) then
			return false
		end

		t27.note = "Pulling the lever"

		if not t27.travel(LeverSpot.Position, 30, 30, function()
			return v29("autoLever")
		end) then
			return false
		end

		PullLever:FireServer()
		t2.smashed += t9.machineLoaded(v397)
		task.wait(1)

		return true
	end
	t29.plantAll = function()
		local v400 = v388()
		local v401 = t9.penMiddle()

		if not v400 or not v401 then
			t27.note = "Looking for your pen"
			task.wait(0.5)

			return false
		end

		local v402 = v49()

		if not v402 or not t9.inPen(v402.Position, 2) then
			t27.note = "Walking into your pen"
			t27.travel(v401, 8, 40, t29.keepCarrying)
		end

		local n15 = 0
		local n16 = 0

		while t2.alive and t8.carry() > 0 and n16 < 4 do
			local v405 = t9.plantSpot()

			if not v405 then
				break
			end

			t27.note = "Planting eggs in your pen"

			local v406 = t8.carry()

			v400:FireServer("Plant", v405)
			task.wait(0.45)

			if t8.carry() < v406 then
				n15 += v406 - t8.carry()
				n16 = 0
			else
				n16 += 1
			end
		end

		t2.planted += n15

		return n15 > 0
	end
	t29.speed = function()
		return math.max((tonumber(t11.call("playerSpeed", t8.strength())) or 42) * 0.8, 20)
	end
	t29.safeSpot = function()
		local v407 = t27.center()

		return Vector3.new(v407.X, v407.Y + 3, v407.Z)
	end
	t29.inventory = function()
		local v408 = t11.state()

		if v408 then
			return math.max(t11.storedCount(v408), type(v408.items) == "table" and #v408.items or 0)
		end

		return nil
	end
	t29.inventoryFull = function()
		local v409 = t29.inventory()

		return v409 ~= nil and v409 >= t11.maxStored()
	end
	t29.depositFails = 0
	t29.deposit = function()
		local v410 = t8.carry()
		local v411 = t29.inventory()
		local v412 = t29.eggOut()

		local function v413()
			if t8.carry() < v410 then
				return true
			end

			if not v412 and t29.eggOut() then
				return true
			end

			local v414 = t29.inventory()

			return v411 ~= nil and v414 ~= nil and v414 > v411
		end

		local note = t27.night() and "Night wall is up, waiting at the wall"

		if not note then
			note = "Bringing " .. v410 .. " egg" .. (v410 == 1 and "" or "s") .. " to the safe zone"
		end

		t27.note = note

		local v416 = t29.safeSpot()

		t27.travel(v416, 6, 40, function()
			return v29("autoSteal") and not v413()
		end)

		local now = os.clock()

		while v29("autoSteal") and not v413() and os.clock() - now < 2 do
			task.wait(0.05)
		end

		if v29("autoSteal") and not v413() then
			t27.note = "Stepping further into the safe zone"
			t27.goTo(v416 + Vector3.new(0, 0, 10), 4, 8, function()
				return v29("autoSteal") and not v413()
			end, true)

			local now2 = os.clock()

			while v29("autoSteal") and not v413() and os.clock() - now2 < 3 do
				task.wait(0.1)
			end
		end

		local n17 = 0
		local v420 = t29.inventory()

		if v411 and v420 and v411 < v420 then
			n17 = v420 - v411
		end

		if t8.carry() < v410 then
			n17 = math.max(n17, v410 - t8.carry())
		end

		if n17 > 0 then
			t2.stolen += n17
			t2.trips += 1

			local now2 = os.clock()

			while t8.carry() > 0 and not t29.eggOut() and os.clock() - now2 < 0.6 do
				task.wait(0.05)
			end

			if t29.eggOut() or t29.heldPet() or t8.carry() > 0 then
				t27.note = "Putting the egg in your hand away"
				t29.emptyHands()
			end

			local v422 = t29.inventory()

			if t8.carry() > 0 and v411 and v422 and v410 <= v422 - v411 then
				t8.ghost = t8.rawCarry()
			end
		end

		t29.full = false
	end
	t29.storedStep = function()
		if t8.carry() > 0 then
			return false
		end

		local v423 = v29("autoLoad") and t9.machineRoom()

		if not v29("autoPlantStored") and not v423 then
			return false
		end

		local v424 = t11.state()
		local items = v424 and v424.items

		if type(items) ~= "table" or #items == 0 then
			return false
		end

		local v426

		for _, item in ipairs(items) do
			if type(item) == "table" and item[5] ~= true and not v38("takeegg" .. tostring(item[1])) then
				v426 = item

				break
			end
		end

		if not v426 then
			return false
		end

		v38("takeegg" .. tostring(v426[1]), 6)
		t27.note = "Taking out a stored egg"
		t11.act("TakeEgg", v426[1])

		local now = os.clock()

		while t8.carry() <= 0 and os.clock() - now < 2 do
			task.wait(0.1)
		end

		if t8.carry() <= 0 then
			return false
		end

		if v423 then
			t29.loadMachine()
		end

		if t8.carry() > 0 then
			if v29("autoPlantStored") then
				t29.plantAll()
			else
				t11.act("PutEggs")
			end
		end

		return true
	end
	t29.idle = function(p82, p83)
		t27.note = p82
		t29.noEggSince = t29.noEggSince or os.clock()

		if not p83 and v29("hopNoEggs") and t8.carry() == 0 and t29.hop then
			local v430 = os.clock() - t29.noEggSince

			if v41(t3.hopAfter, 60) <= v430 then
				t27.note = "No good eggs here, hopping servers"
				t29.noEggSince = os.clock()
				t29.hop()
				task.wait(5)

				return
			end
		end

		if not v29("trainIdle") then
			if not v29("autoTrain") then
				task.wait(0.5)

				return
			end
		end

		if not t8.training() then
			t29.trainStep(true)
		end

		task.wait(0.5)
	end
	t29.untrain = function()
		if not t8.training() then
			return false
		end

		local Train = v381("Train")

		if Train and not v38("untrain", 2) then
			Train:FireServer(false)
		end

		task.wait(0.3)

		return true
	end
	t29.whenIdle = function(p84, p85)
		if t8.carry() == 0 and t29.storedStep() then
			return
		end

		if t8.carry() == 0 then
			if v29("autoLever") and t29.pullLever() then
				return
			end
		end

		t29.idle(p84, p85)
	end
	t29.heldPet = function()
		local v432 = t11.state()

		return v432 ~= nil and v432.held ~= nil and v432.held ~= false
	end
	t29.eggOut = function()
		local attribute = LocalPlayer:GetAttribute("EggOutId")

		return attribute ~= nil and attribute ~= 0 and attribute ~= false
	end
	t29.emptyHands = function()
		local v434 = false

		if t29.eggOut() then
			t11.act("PutEggs")
			v434 = true
		end

		local v435 = t11.state()

		if v435 and v435.held ~= nil and v435.held ~= false and not v38("unholdpet", 20) then
			t11.act("Hold", v435.held)
			v434 = true
		end

		if v434 then
			local now = os.clock()

			while os.clock() - now < 1.2 and t29.eggOut() do
				task.wait(0.05)
			end

			if t8.rawCarry() == 0 then
				t8.ghost = 0
			end
		end

		return v434
	end
	t29.waitGrab = function(p86, p87, p88)
		local now = os.clock()

		while t8.carry() <= p87 and os.clock() - now < 2.5 do
			if p88 and os.clock() - now > 0.3 then
				p88 = false
				t27.stop()
			end

			if p86.prompt.Parent and p86.prompt.Enabled or not (os.clock() - now > 1.2) then
				task.wait(0.03)

				continue
			end

			break
		end

		if p88 and t8.carry() <= p87 then
			t27.stop()
		end

		return t8.carry() > p87
	end
	t29.stealStep = function()
		if not v29("autoSteal") then
			t27.note = nil

			return
		end

		if (t29.eggOut() or t29.heldPet()) and not v38("emptyhands", 3) then
			t27.note = "Putting the egg in your hand away"
			t29.emptyHands()
		end

		if t8.carry() > 0 then
			local v438 = t8.carry()

			if t29.homeAt() <= v438 then
				if t29.untrain() then
					return
				end

				t29.deposit()

				return
			end
		end

		if t8.carry() == 0 and t29.inventoryFull() then
			if not t29.fullWarned then
				t29.fullWarned = true

				if t29.onFull then
					task.spawn(t29.onFull)
				end
			end

			t29.whenIdle("Egg inventory full (" .. tostring(t29.inventory()) .. " / " .. t11.maxStored() .. ")", true)

			return
		end

		t29.fullWarned = false

		local v439 = v49()
		local v440 = v439 and v439.Position.Z >= t27.wallZ()

		if t27.night() and v440 then
			t29.whenIdle("Night wall is up, waiting in the safe zone", true)

			return
		end

		local v441
		local v442 = t27.nightIn()

		if v442 < 150 then
			v441 = math.max((v442 - 4) * t29.speed() / 2.2, 0)
		end

		local v443 = t19.pick(t29.skip, nil, v441)

		if not v443 then
			if t8.carry() > 0 then
				t29.full = true

				return
			end

			if not v441 or not t19.pick(t29.skip) then
				t29.whenIdle("No eggs match your filters right now")

				return
			end

			if v440 then
				t29.whenIdle("Night wall in " .. math.ceil(v442) .. "s, waiting so you don't get stuck", true)
			else
				t27.note = "Night wall in " .. math.ceil(v442) .. "s, heading back"
				t27.travel(t29.safeSpot(), 6, 40, function()
					return v29("autoSteal") and t19.pick(t29.skip, nil, math.max((t27.nightIn() - 4) * t29.speed() / 2.2, 0)) == nil
				end)
			end

			return
		end

		t29.noEggSince = nil

		if t29.untrain() then
			return
		end

		t27.note = "Going for " .. t19.label(v443)
		t29.target = v443.model

		local v444 = math.max(v443.prompt.MaxActivationDistance - 4, 4)
		local v445 = t8.carry()
		local n18 = 0
		local u447 = false
		local u448 = false
		local v449 = math.max(v443.prompt.MaxActivationDistance - 2, 4)
		local coast = type(fireproximityprompt) == "function"
		local v451 = t27.travel(v443.part.Position, v444, 30, function()
			if not u447 and v29("autoSteal") then
				if v443.prompt.Parent ~= nil and v443.prompt.Enabled then
					if v445 < t8.carry() then
						local v452 = t8.carry()

						if t29.homeAt() <= v452 then
							u447 = true

							return false
						end
					end

					local v453 = v49()

					if v453 and (v443.part.Position - v453.Position).Magnitude <= v449 then
						u448 = true
						t27.coast = coast

						return false
					end

					if n18 < os.clock() then
						n18 = os.clock() + 0.5

						if not t19.allowed(v443) then
							u447 = true

							return false
						end

						if v29("retarget") and v453 then
							local v454 = t19.score(v443, (v443.part.Position - v453.Position).Magnitude)
							local v455, v456 = t19.pick(t29.skip, v443.model)

							if v455 and v456 and v454 < v456 then
								if v456 ~= math.huge then
									if not (v454 * 1.5 + 1e-09 <= v456) and (not (v454 < 0) or not (v454 + 40 < v456)) then
										return true
									end
								end

								t27.note = "Switching to " .. t19.label(v455)
								u447 = true

								return false
							end
						end
					end

					return true
				end
			end

			return false
		end)

		if u447 then
			return
		end

		if v451 or u448 then
			t27.note = "Stealing " .. v42(v443.model.Name)
			v383(v443.prompt)

			if t29.waitGrab(v443, v445, u448 and coast) then
				t2.grabbed += 1
			else
				t29.skip[v443.model] = os.clock() + 6

				if v445 > 0 then
					t29.full = true
				end
			end
		else
			t29.skip[v443.model] = os.clock() + 10
		end
	end
	t29.trainStep = function(p89)
		if t8.training() or not p89 and (not v29("autoTrain") or v29("autoSteal")) then
			return
		end

		local Train = v381("Train")

		if not Train then
			return
		end

		if not v38("train", 2) then
			t27.note = "Training"
			Train:FireServer(true)

			local now = os.clock()

			while not t8.training() and os.clock() - now < 1.2 do
				task.wait(0.1)
			end

			if t8.training() then
				return
			end
		end

		local v459 = t9.trainPrompt()
		local v460 = v117(v459)

		if not v460 or v38("trainwalk", 6) then
			return
		end

		t27.note = "Walking to your trainer"

		if t27.travel(v460.Position, math.max(v459.MaxActivationDistance - 5, 4), 40, function()
			return p89 or v29("autoTrain") and not v29("autoSteal")
		end) then
			t27.note = "Training"
			v383(v459)
			task.wait(0.4)

			if not t8.training() then
				Train:FireServer(true)
			end
		end
	end
end

local t30

t30 = {
	config = function()
		if t30.cfg == nil then
			local ok, result = pcall(require, ReplicatedStorage:FindFirstChild("Bases") and ReplicatedStorage.Bases:FindFirstChild("Config"))

			t30.cfg = ok and type(result) == "table" and result or false
		end

		return t30.cfg or nil
	end
}
t30.info = function()
	local v464 = t9.mine()
	local v465 = t30.config()

	if not v464 or not v465 then
		return nil
	end

	local v467 = tonumber(v464:GetAttribute("FenceLevel")) or 1
	local v468 = v464:GetAttribute("MachineUnlocked") == true
	local v469 = tonumber(v465.MaxLevel) or 11
	local t31 = {
		pen = {
			level = v467,
			max = v469,
			unlocked = v468
		}
	}

	if v465.Unlock and not v468 then
		t31.pen.cost = tonumber(v465.Unlock.Cost)
		t31.pen.what = "Unlock Puncher"
	elseif v467 < v469 and v465.Upgrades and v465.Upgrades[v467] then
		t31.pen.cost = tonumber(v465.Upgrades[v467].Cost)
		t31.pen.what = "Pen Level " .. v467 + 1
	end

	t31.pen.slots = (tonumber(v465.StartEquip) or 7) + (tonumber(v465.EquipPerLevel) or 1) * (v467 - 1)

	local Levels = v465.Trainer and v465.Trainer.Levels or {}
	local v471 = tonumber(v464:GetAttribute("TrainerLevel")) or 1
	local v472 = Levels[math.clamp(v471, 1, math.max(#Levels, 1))]
	local v473 = Levels[v471 + 1]

	t31.trainer = {
		level = v471,
		max = #Levels,
		style = v472 and v472.Style or "?",
		mult = v472 and v472.Multiplier or 1,
		cost = v473 and tonumber(v473.Cost),
		what = v473 and v473.Style
	}

	local Levels2 = v465.Smasher and v465.Smasher.Levels or {}
	local v475 = tonumber(v464:GetAttribute("SmasherLevel")) or 1
	local v476 = Levels2[math.clamp(v475, 1, math.max(#Levels2, 1))]
	local v477 = Levels2[v475 + 1]

	t31.smasher = {
		level = v475,
		max = #Levels2,
		capacity = v476 and v476.Capacity or 1,
		cost = v477 and tonumber(v477.Cost),
		what = v477 and "Holds " .. tostring(v477.Capacity)
	}

	return t31
end

do
	t30.line = function(p90, p91)
		if not p90 then
			return "Loading..."
		end

		local v478 = "Level " .. p90.level .. " / " .. p90.max .. (p91 and "  |  " .. p91 or "")

		if not p90.cost then
			return v478 .. "  |  Maxed"
		end

		local v479 = t8.money() >= p90.cost and "  (can afford)" or ""

		return v478 .. "  |  Next: $" .. v51(p90.cost) .. v479
	end
end

t30.canBuy = function(p92)
	if p92 then
		return t8.money() - p92 >= v41(t3.keepMoney, 0)
	end

	return false
end
t30.step = function()
	local v480 = t30.info()

	if not v480 then
		return
	end

	local t32 = {}

	if v29("autoUpgradeBase") and t30.canBuy(v480.pen.cost) then
		table.insert(t32, {
			cost = v480.pen.cost,
			remote = "Upgrade"
		})
	end

	if v29("autoUpgradeTrainer") and t30.canBuy(v480.trainer.cost) then
		table.insert(t32, {
			cost = v480.trainer.cost,
			remote = "UpgradeTrainer"
		})
	end

	if v29("autoUpgradeSmasher") and t30.canBuy(v480.smasher.cost) then
		table.insert(t32, {
			cost = v480.smasher.cost,
			remote = "UpgradeSmasher"
		})
	end

	table.sort(t32, function(p93, p94)
		return p93.cost < p94.cost
	end)

	local v482 = t32[1]

	if v482 then
		local v483 = v381(v482.remote)

		if v483 then
			v483:FireServer()
			t2.upgrades += 1
		end
	end
end

local t33 = {
	daily = function()
		local Daily = ReplicatedStorage:FindFirstChild("Daily")
		local Claim = Daily and Daily:FindFirstChild("Remotes") and Daily.Remotes:FindFirstChild("Claim")

		if Claim then
			Claim:FireServer()
		end
	end,
	gift = function()
		local FreeGift = ReplicatedStorage:FindFirstChild("FreeGift")
		local Claim = FreeGift and FreeGift:FindFirstChild("Claim")

		if Claim then
			task.spawn(pcall, Claim.InvokeServer, Claim)
		end
	end,
	offline = function()
		local ClaimOffline = ReplicatedStorage:FindFirstChild("ClaimOffline")

		if ClaimOffline then
			ClaimOffline:FireServer()
		end
	end,
	redeem = function(p95)
		local Shop = ReplicatedStorage:FindFirstChild("Shop")
		local Redeem = Shop and Shop:FindFirstChild("Remotes") and Shop.Remotes:FindFirstChild("Redeem")

		if not Redeem then
			return false, "Code system not found."
		end

		local ok, result = pcall(Redeem.InvokeServer, Redeem, p95)

		if ok then
			return true, result
		end

		return false, tostring(result)
	end
}
local t34

t34 = {
	eggs = {},
	MAX_HIGHLIGHTS = 28,
	color = function(p96)
		local v495 = t19.rarityOf(p96)
		local data = t11.data
		local color3

		if data and type(data.Rarities) == "table" and data.Rarities[v495] then
			pcall(function()
				color3 = Color3.fromHex(data.Rarities[v495].colors and data.Rarities[v495].colors[1] or data.Rarities[v495].text)
			end)
		end

		return color3
	end,
	step = function()
		local v498 = v49()
		local t35 = {}
		local t36 = {}

		if v29("eggEsp") then
			for _, v in ipairs(t19.list()) do
				if not v29("rareOnlyEsp") or t19.allowed(v) then
					t35[v.model] = true
					table.insert(t36, v)

					local v503 = t34.eggs[v.model]

					if not v503 or not v503.hl.Parent or not v503.bb.Parent then
						local Highlight, BillboardGui, TextLabel, uDim2, n19

						if v503 then
							pcall(function()
								v503.hl:Destroy()
								v503.bb:Destroy()
							end)
							Highlight = Instance.new("Highlight")
							Highlight.FillTransparency = 0.6
							Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							Highlight.Adornee = v.model
							Highlight.Enabled = false
							Highlight.Parent = v.model
							BillboardGui = Instance.new("BillboardGui")
							BillboardGui.AlwaysOnTop = true
							BillboardGui.Size = UDim2.fromOffset(200, 30)
							BillboardGui.StudsOffset = Vector3.new(0, 4, 0)
							BillboardGui.Adornee = v.part
							BillboardGui.Parent = v.model
							TextLabel = Instance.new("TextLabel")
							TextLabel.BackgroundTransparency = 1
							uDim2 = UDim2.fromScale
							n19 = 1
						else
							Highlight = Instance.new("Highlight")
							Highlight.FillTransparency = 0.6
							Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							Highlight.Adornee = v.model
							Highlight.Enabled = false
							Highlight.Parent = v.model
							BillboardGui = Instance.new("BillboardGui")
							BillboardGui.AlwaysOnTop = true
							BillboardGui.Size = UDim2.fromOffset(200, 30)
							BillboardGui.StudsOffset = Vector3.new(0, 4, 0)
							BillboardGui.Adornee = v.part
							BillboardGui.Parent = v.model
							TextLabel = Instance.new("TextLabel")
							TextLabel.BackgroundTransparency = 1
							uDim2 = UDim2.fromScale
							n19 = 1
						end

						TextLabel.Size = uDim2(n19, 1)
						TextLabel.Font = Enum.Font.GothamBold
						TextLabel.TextSize = 13
						TextLabel.TextStrokeTransparency = 0.4
						TextLabel.Parent = BillboardGui
						v503 = {
							hl = Highlight,
							bb = BillboardGui,
							tl = TextLabel
						}
						t34.eggs[v.model] = v503
					end

					if not v503.colored then
						local v509 = t34.color(v)

						v503.colored = v509 ~= nil

						local color3 = v509 or Color3.fromRGB(235, 235, 245)

						v503.hl.FillColor = color3
						v503.hl.OutlineColor = color3
						v503.tl.TextColor3 = color3
					end

					local target = v29("autoSteal") and t29.target == v.model
					local tl = v503.tl
					local v513 = target and ">> " or ""
					local v514 = t19.label(v)
					local v515 = v498 and "  " .. math.floor((v.part.Position - v498.Position).Magnitude + 0.5) .. "m"

					tl.Text = v513 .. v514 .. (v515 or "")
					v503.target = target
				end
			end
		end

		table.sort(t36, function(p97, p98)
			local v516 = t34.eggs[p97.model]
			local v517 = t34.eggs[p98.model]

			if (v516 and v516.target) == (v517 and v517.target) then
				return t19.value(p97) > t19.value(p98)
			end

			return v516 and v516.target or false
		end)

		for i, v in ipairs(t36) do
			local v520 = t34.eggs[v.model]

			if v520 then
				local enabled = i <= t34.MAX_HIGHLIGHTS

				if v520.hl.Enabled ~= enabled then
					v520.hl.Enabled = enabled
				end
			end
		end

		for k, egg in pairs(t34.eggs) do
			if not t35[k] then
				pcall(function()
					egg.hl:Destroy()
					egg.bb:Destroy()
				end)
				t34.eggs[k] = nil
			end
		end
	end,
	clear = function()
		for k, egg in pairs(t34.eggs) do
			pcall(function()
				egg.hl:Destroy()
				egg.bb:Destroy()
			end)
			t34.eggs[k] = nil
		end
	end
}

local t37 = {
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
local t38

t38 = {
	groups = {},
	saved = {},
	refs = {},
	kind = function(p99)
		if p99:IsA("BasePart") then
			return "part"
		end

		if p99:IsA("Decal") then
			return "decal"
		end

		local v528, v529, v530 = ipairs(t37)
		local v531 = geniter(v528, v529, v530)
		local v532 = table.pack(v531())

		if v532[1] then
			local v533 = v532[3]

			while true do
				if p99:IsA(v533) then
					return "fx"
				end

				local v534 = table.pack(v531())

				if not v534[1] then
					break
				end

				v533 = v534[3]
			end
		end

		return nil
	end,
	apply = function(p100, p101)
		pcall(function()
			if p101 == "part" then
				if p100.LocalTransparencyModifier ~= 1 then
					p100.LocalTransparencyModifier = 1
				end
			elseif p101 == "decal" then
				if p100.Transparency ~= 1 then
					p100.Transparency = 1
				end
			elseif p100.Enabled then
				p100.Enabled = false
			end
		end)
	end,
	group = function(p102)
		local v535 = t38.groups[p102]

		if not v535 then
			v535 = {
				mine = {},
				conns = {},
				roots = {},
				on = false
			}
			t38.groups[p102] = v535
		end

		return v535
	end
}
t38.one = function(p103, p104)
	if p103.mine[p104] then
		return
	end

	local v536 = t38.kind(p104)

	if not v536 then
		return
	end

	p103.mine[p104] = true

	local v537 = t38.refs[p104] or 0

	if v537 == 0 then
		local ok, result = pcall(function()
			if v536 == "part" then
				return p104.LocalTransparencyModifier
			end

			if v536 == "decal" then
				return p104.Transparency
			end

			return p104.Enabled
		end)

		t38.saved[p104] = {
			kind = v536,
			value = ok and result or nil
		}
	end

	t38.refs[p104] = v537 + 1
	t38.apply(p104, v536)
end
t38.root = function(p105, p106)
	if p105.on then
		if not p105.roots[p106] then
			p105.roots[p106] = true
			t38.one(p105, p106)

			local n20 = 0

			for _, descendant in ipairs(p106:GetDescendants()) do
				if p105.on then
					t38.one(p105, descendant)
					n20 += 1

					if n20 % 600 == 0 then
						task.wait()
					end

					continue
				end

				return
			end

			table.insert(p105.conns, p106.DescendantAdded:Connect(function(descendant)
				if p105.on and p105.roots[p106] then
					task.defer(t38.one, p105, descendant)
				end
			end))

			return
		end
	end
end
t38.folder = function(p107, p108, p109)
	if not p108 then
		return
	end

	for _, child in ipairs(p108:GetChildren()) do
		if p109(child) then
			task.spawn(t38.root, p107, child)
		end
	end

	table.insert(p107.conns, p108.ChildAdded:Connect(function(child)
		task.wait(0.1)

		if p107.on and p109(child) then
			t38.root(p107, child)
		end
	end))
end
t38.restore = function(p110)
	p110.on = false

	for _, conn in ipairs(p110.conns) do
		pcall(function()
			conn:Disconnect()
		end)
	end

	table.clear(p110.conns)

	for k in pairs(p110.mine) do
		local v548 = (t38.refs[k] or 1) - 1

		if v548 <= 0 then
			t38.refs[k] = nil

			local v549 = t38.saved[k]

			t38.saved[k] = nil

			if v549 and v549.value ~= nil then
				pcall(function()
					if v549.kind == "part" then
						k.LocalTransparencyModifier = v549.value
					elseif v549.kind == "decal" then
						k.Transparency = v549.value
					else
						k.Enabled = v549.value
					end
				end)
			end
		else
			t38.refs[k] = v548
		end
	end

	table.clear(p110.mine)
	table.clear(p110.roots)
end
t38.sweep = function()
	local n21 = 0

	for k, v in pairs(t38.saved) do
		if k.Parent == nil then
			t38.saved[k] = nil
			t38.refs[k] = nil

			for _, group in pairs(t38.groups) do
				group.mine[k] = nil
			end
		else
			t38.apply(k, v.kind)
		end

		n21 += 1

		if n21 % 1500 == 0 then
			task.wait()
		end
	end
end

do
	local function v555(p111)
		local v556 = LocalPlayer.Name .. "_"

		return p111.Name:sub(1, #v556) ~= v556
	end
	local function v557(p112)
		return p112.Name ~= tostring(LocalPlayer.UserId)
	end

	t38.bases = function(p113)
		local bases = t38.group("bases")

		if not p113 then
			t38.restore(bases)

			return
		end

		if bases.on then
			return
		end

		bases.on = true

		local Map = workspace:FindFirstChild("Map")
		local Bases = Map and Map:FindFirstChild("Bases")

		if Bases then
			local function v561(p114)
				return p114:GetAttribute("OwnerUserId") ~= LocalPlayer.UserId
			end

			t38.folder(bases, Bases, v561)

			for _, child in ipairs(Bases:GetChildren()) do
				table.insert(bases.conns, child:GetAttributeChangedSignal("OwnerUserId"):Connect(function()
					if not bases.on then
						return
					end

					if v561(child) then
						t38.root(bases, child)
					else
						t38.restore(bases)
						t38.bases(true)
					end
				end))
			end
		end

		t38.folder(bases, workspace:FindFirstChild("SpiderArmsFX"), v555)
		t38.folder(bases, workspace:FindFirstChild("CarriedEggs"), v557)
	end
	t38.players = function(p115)
		local players = t38.group("players")

		if not p115 then
			t38.restore(players)

			return
		end

		if players.on then
			return
		end

		players.on = true

		local function v565(player)
			if player == LocalPlayer then
				return
			end

			if player.Character then
				task.spawn(t38.root, players, player.Character)
			end

			table.insert(players.conns, player.CharacterAdded:Connect(function(character)
				if players.on then
					task.spawn(t38.root, players, character)
				end
			end))
		end

		for _, player in ipairs(Players:GetPlayers()) do
			v565(player)
		end

		table.insert(players.conns, Players.PlayerAdded:Connect(v565))
		t38.folder(players, workspace:FindFirstChild("SpiderArmsFX"), v555)
		t38.folder(players, workspace:FindFirstChild("CarriedEggs"), v557)
	end
end

t38.active = function()
	for _, group in pairs(t38.groups) do
		if group.on then
			return true
		end
	end

	return false
end

local function clear()
	local v571, v572, v573 = pairs(t38.groups)
	local v574 = geniter(v571, v572, v573)
	local v575 = table.pack(v574())

	if v575[1] then
		local v576 = v575[3]

		while true do
			t38.restore(v576)

			local v577 = table.pack(v574())

			if v577[1] then
				v576 = v577[3]
			else
				break
			end
		end
	end
end

t38.clear = clear

local t39 = {
	saved = nil
}

do
	t39.apply = function(p116)
		if p116 and not t39.saved then
			t39.saved = {
				shadows = Lighting.GlobalShadows
			}
			pcall(function()
				t39.saved.quality = settings().Rendering.QualityLevel
				settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
			end)
			Lighting.GlobalShadows = false
		elseif not p116 and t39.saved then
			local saved = t39.saved

			t39.saved = nil
			Lighting.GlobalShadows = saved.shadows
			pcall(function()
				if saved.quality then
					settings().Rendering.QualityLevel = saved.quality
				end
			end)
		end
	end
end

local t40 = {
	fovSaved = nil
}

do
	t40.fov = function()
		if not workspace.CurrentCamera then
			return
		end

		if v29("fovOn") then
			t40.fovSaved = t40.fovSaved or workspace.CurrentCamera.FieldOfView
			workspace.CurrentCamera.FieldOfView = v41(t3.fov, 90)
		elseif t40.fovSaved then
			workspace.CurrentCamera.FieldOfView = t40.fovSaved
			t40.fovSaved = nil
		end
	end
end

local t41

t41 = {
	snapshot = function()
		t2.start = {
			money = t8.money(),
			strength = t8.strength()
		}
		t2.startClock = os.clock()
		t2.stolen = 0
		t2.hatched = 0
		t2.sold = 0
		t2.planted = 0
		t2.loaded = 0
		t2.smashed = 0
		t2.eggsSold = 0
		t2.soldMoney = 0
		t2.upgrades = 0
		t2.trips = 0
	end,
	perHour = function(p117)
		return p117 / math.max((os.clock() - t2.startClock) / 3600, 0.00027777777777777778)
	end,
	session = function()
		local v582 = t8.money() - v41(t2.start.money, t8.money())
		local v583 = t8.strength() - v41(t2.start.strength, t8.strength())
		local t42 = {
			"Time Played: " .. v44(os.clock() - t2.startClock),
			"Money Earned: $" .. v51(v582) .. "  |  $" .. v51(t41.perHour(v582)) .. " per hour",
			"Strength Gained: " .. v51(v583) .. "  |  " .. v51(t41.perHour(v583)) .. " per hour",
			"Eggs Stolen: " .. t2.stolen .. "  |  " .. v51(t41.perHour(t2.stolen)) .. " per hour",
			"Trips To Safe Zone: " .. t2.trips,
			"Eggs Planted: " .. t2.planted .. "  |  Loaded In Machine: " .. t2.loaded,
			"Eggs Hatched: " .. t2.hatched,
			"Pets Sold: " .. t2.sold .. "  |  Eggs Sold: " .. t2.eggsSold,
			"Money From Selling: $" .. v51(t2.soldMoney),
			"Upgrades Bought: " .. t2.upgrades
		}

		return table.concat(t42, "\n")
	end,
	server = function()
		local n22 = 0

		pcall(function()
			n22 = math.floor(LocalPlayer:GetNetworkPing() * 1000 + 0.5)
		end)

		local t43 = {
			"Players: " .. #Players:GetPlayers() .. " / " .. Players.MaxPlayers,
			"Ping: " .. n22 .. " ms",
			"Server Age: " .. v44(workspace.DistributedGameTime),
			"Your Session: " .. v44(os.clock() - t2.startClock)
		}

		return table.concat(t43, "\n")
	end
}

local t44

t44 = {
	request = function()
		return type(request) == "function" and request or type(http_request) == "function" and http_request or type(syn) == "table" and syn.request or nil
	end,
	send = function(p118, p119, p120)
		local v601 = tostring(t3.webhook or "")

		if not v601:match("^https://") then
			return false, "Paste your Discord webhook link first."
		end

		local v602 = t44.request()

		if not v602 then
			return false, "Your executor can't send webhooks."
		end

		local v603 = HttpService
		local JSONEncode = HttpService.JSONEncode
		local t46 = {
			title = p118,
			description = p119
		}
		local v608 = p120

		t46.color = v608 or 9133302
		t46.footer = {
			text = "NEOX HUB | Steal with Spider Arms"
		}
		t46.timestamp = DateTime.now():ToIsoDate()

		local embeds = { t46 }
		local t45 = {
			embeds = embeds
		}
		local ok, result = pcall(v602, {
			Url = v601,
			Method = "POST",
			Headers = {
				["Content-Type"] = "application/json"
			},
			Body = JSONEncode(v603, t45)
		})

		if ok then
			return true
		end

		return false, tostring(result)
	end,
	progressText = function()
		local v611 = tostring(LocalPlayer.DisplayName)
		local v612 = v51(t8.money())

		return "**Player:** " .. v611 .. "\n**Money:** $" .. v612 .. "\n**Strength:** " .. v51(t8.strength()) .. "\n" .. t41.session():gsub("([^\n]+): ", "**%1:** ")
	end
}

local t47 = {
	lastReport = os.clock()
}
local now = os.clock()

t47.progress = -1
t47.progressAt = now

do
	t47.stuck = function()
		local progress = t2.grabbed + t2.trips

		if progress ~= t47.progress or not v29("autoSteal") then
			local now2 = os.clock()

			t47.progress = progress
			t47.progressAt = now2

			return
		end

		if v29("resetStuck") then
			if not (os.clock() - t47.progressAt < 180) then
				if t27.night() or t29.inventoryFull() or t19.matching() == 0 or os.clock() < t27.manualUntil then
					t47.progressAt = os.clock()

					return
				end

				t47.progressAt = os.clock()

				local Character = LocalPlayer.Character
				local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

				if Humanoid then
					t27.stop()
					t27.note = "Farm was stuck, resetting your character"
					Humanoid.Health = 0
				end

				return
			end
		end
	end
end

t47.step = function()
	pcall(t47.stuck)

	if v29("hookReport") then
		local v619 = os.clock() - t47.lastReport

		if v41(t3.hookEvery, 30) * 60 <= v619 then
			t47.lastReport = os.clock()
			task.spawn(t44.send, "Progress Report", t44.progressText())
		end
	end
end
t47.hatched = function(p121, p122)
	if p121 ~= LocalPlayer.UserId or type(p122) ~= "table" or type(p122.key) ~= "string" then
		return
	end

	if not v29("hookHatch") then
		return
	end

	local v620 = t11.rarity(p122.key) or 0

	if v620 < (table.find(t11.RARITIES, t3.hookHatchMin or "") or 1) then
		return
	end

	local v621 = t11.mutName(p122.mut)
	local v622 = "**Pet:** " .. ((v621 ~= "None" and v621 .. " " or "") .. t11.petName(p122.key)) .. "\n**Rarity:** " .. tostring(t11.rarityName(v620) or "?")
	local v623 = tonumber(t11.call("income", p122.key, p122.mut, p122.size))

	if v623 then
		v622 ..= "\n**Income:** $" .. v51(v623) .. "/s"
	end

	task.spawn(t44.send, "You Hatched A " .. tostring(t11.rarityName(v620) or "Pet"), v622, 2278750)
end
t47.inventoryFull = function()
	if not v29("hookFull") then
		return
	end

	task.spawn(t44.send, "Egg Inventory Full", "Your egg inventory is full. Sell, plant or hatch eggs so stealing can continue.", 15680580)
end
t29.onFull = function()
	t47.inventoryFull()
end
t47.rareEgg = function(...)
	if not v29("hookRare") then
		return
	end

	local t48 = {}

	for _, v in ipairs({ ... }) do
		if type(v) == "string" or type(v) == "number" then
			table.insert(t48, tostring(v))
		elseif typeof(v) == "Instance" then
			table.insert(t48, v.Name)
		end
	end

	local send = t44.send
	local s2 = "Rare Egg Spawned"

	task.spawn(send, s2, (#t48 > 0 and table.concat(t48, " ") or "A rare egg just spawned.") .. "\n**Server:** " .. game.JobId, 16096779)
end

local function v629(p123)
	if p123 then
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
local function v638(p124)
	if p124 then
		local v639, v640, v641 = ipairs(workspace:GetDescendants())

		for _, v in v639, v640, v641 do
			if not v:IsA("ParticleEmitter") and not v:IsA("Trail") then
				if not v:IsA("Beam") and not v:IsA("Smoke") and not v:IsA("Fire") and not v:IsA("Sparkles") then
					continue
				end
			end

			if v.Enabled then
				t2.fxHidden[v] = true
				v.Enabled = false
			end
		end
	else
		local v644, v645, v646 = pairs(t2.fxHidden)
		local v647 = geniter(v644, v645, v646)
		local exitTo
		local v649

		while true do
			local v650 = table.pack(v647())

			if v650[1] then
				v649 = v650[2]

				if v649.Parent then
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
				pcall(function()
					v649.Enabled = true
				end)
				exitTo2 = nil

				while true do
					local v652 = table.pack(v647())

					if v652[1] then
						v649 = v652[2]

						if v649.Parent then
							exitTo2 = 1

							break
						end
					else
						break
					end
				end
			until exitTo2 ~= 1
		end

		table.clear(t2.fxHidden)
	end
end
local function v653(p125)
	local v654 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p125)
	local ok, result = pcall(function()
		return game:HttpGet(v654)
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
local function v659(p126)
	pcall(function()
		TeleportService:TeleportToPlaceInstance(game.PlaceId, p126, LocalPlayer)
	end)
end
local function v660(p127)
	local t49 = {}
	local v662 = v653
	local v663 = p127 and "Asc" or "Desc"

	for _, v in ipairs(v662(v663)) do
		if v.id ~= game.JobId then
			if (v.playing or 0) < (v.maxPlayers or 0) then
				if p127 then
					if not ((v.playing or 0) > 0) then
						continue
					end
				end

				table.insert(t49, v)
			end
		end
	end

	if #t49 == 0 then
		return false
	end

	v659(p127 and t49[1].id or t49[math.random(1, #t49)].id)

	return true
end
local function v666()
	if #Players:GetPlayers() <= 1 then
		pcall(function()
			TeleportService:Teleport(game.PlaceId, LocalPlayer)
		end)
	else
		v659(game.JobId)
	end
end
local function v667(p128)
	if type(setfpscap) ~= "function" then
		return false
	end

	pcall(setfpscap, p128)

	return true
end

local v668, t50, t51

do
	local function v671(p129, p130)
		pcall(function()
			p129:Set(p130)
		end)
		pcall(function()
			local value = rawget(p129, "_frame")
			local Content = value and value:FindFirstChild("Content", true)

			if Content and Content:IsA("TextLabel") and Content.Text ~= p130 then
				Content.Text = p130
			end
		end)
	end
	local function v674(p131, p132, p133)
		local v675 = p133 or 0.5

		for _, v in ipairs(p132) do
			v.value = nil
			v.busy = false
			v.startedAt = 0
		end

		local function v678()
			local t52 = {}

			for _, v in ipairs(p132) do
				local value = v.value

				if v.busy and os.clock() - v.startedAt > 4 then
					value = "Not responding"
				end

				if value ~= false then
					table.insert(t52, (v.label and v.label .. ": " or "") .. tostring(value or "Checking..."))
				end
			end

			return table.concat(t52, "\n")
		end
		local function v683(p134)
			if p134.busy and os.clock() - p134.startedAt < 4 then
				return
			end

			local now2 = os.clock()

			p134.busy = true
			p134.startedAt = now2
			task.spawn(function()
				local ok, result = pcall(p134.fn)

				if ok and result == false then
					p134.value = false
				elseif ok then
					p134.value = result ~= nil and tostring(result) or "None"
				else
					p134.value = "Error: " .. tostring(result):gsub("^.-:%d+: ", "")
				end

				p134.busy = false
			end)
		end

		local u687

		local function v688()
			if not t2.alive then
				return
			end

			for _, v in ipairs(p132) do
				v683(v)
			end

			local v691 = v678()

			if v691 ~= u687 then
				u687 = v691
				v671(p131, v691)
			end
		end

		v671(p131, v678())

		local n23 = 0
		local connection

		connection = RunService.Heartbeat:Connect(function()
			if not t2.alive then
				connection:Disconnect()

				return
			end

			if v675 <= os.clock() - n23 then
				n23 = os.clock()
				v688()
			end
		end)
		table.insert(t4, connection)
		task.spawn(function()
			while t2.alive do
				task.wait(v675 * 2)

				if v675 * 2 <= os.clock() - n23 then
					n23 = os.clock()
					v688()
				end
			end
		end)
	end

	v668 = function(p135, p136, p137)
		v674(p135, { {
			fn = p136
		} }, p137)
	end

	local function v694(p138)
		local function v695(p139)
			if type(p139) == "table" then
				p139 = p139[1]
			end

			t3[p138] = p139
		end

		return v695
	end

	t50 = {}

	local function v696(p140, p141, p142, p143)
		local function v697(p144)
			pcall(p143, p144)
		end

		local v698 = p140:Toggle({
			Title = p141,
			Value = false,
			Flag = p142,
			Callback = v697
		})

		if p141:sub(1, 5) == "Auto " then
			table.insert(t50, v698)
		end

		return v698
	end
	local function v699(p145, p146, p147, p148, p149, p150)
		local function v700(p151)
			if p150 then
				pcall(p150, p151)
			end

			if p151 then
				v34(p147, p148, p149)
			else
				v36(p147)
			end
		end

		return v696(p145, p146, p147, v700)
	end
	local function v701(p152, p153, p154, p155, p156, p157, p158, p159)
		local v702 = p152
		local Slider = p152.Slider
		local t53 = {
			Title = p153,
			Step = p158 or 1
		}

		t53.Value = {
			Min = p155,
			Max = p156,
			Default = p157
		}
		t53.Flag = p154
		t53.Callback = function(p160)
			pcall(p159, p160)
		end

		return Slider(v702, t53)
	end
	local function v705(p161, p162, p163)
		local _

		return p161:Button({
			Title = p162,
			Callback = function()
				task.spawn(pcall, p163)
			end
		})
	end
	local function v708(p164, p165, p166)
		return p164:Paragraph({
			Title = p165,
			Content = p166
		})
	end

	t51 = {}

	local t54

	t54 = {
		since = nil,
		step = function()
			local n24 = 0

			pcall(function()
				n24 = LocalPlayer:GetNetworkPing() * 1000
			end)

			if v41(t3.hopPing, 400) < n24 then
				t54.since = t54.since or os.clock()

				if os.clock() - t54.since > 20 and not v38("pingHop", 60) then
					v37("Server", "Ping is too high, finding a better server...", "Warning")

					if not v660(false) then
						v37("Server", "No other server found.", "Warning")
					end
				end
			else
				t54.since = nil
			end
		end
	}

	local t55

	t55 = {
		gui = nil,
		body = nil,
		remove = function()
			if t55.gui then
				t55.gui:Destroy()
				t55.gui = nil
				t55.body = nil
			end
		end,
		build = function()
			if t55.gui then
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

			local UserInputService = game:GetService("UserInputService")
			local u721 = false
			local u722
			local u723

			Frame.InputBegan:Connect(function(input)
				local Position, Position2

				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					Position = Frame.Position
					Position2 = input.Position
					u721 = true
					u722 = Position
					u723 = Position2

					return
				elseif input.UserInputType == Enum.UserInputType.Touch then
					Position = Frame.Position
					Position2 = input.Position
					u721 = true
					u722 = Position
					u723 = Position2
				end
			end)
			Frame.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					u721 = false

					return
				elseif input.UserInputType == Enum.UserInputType.Touch then
					u721 = false
				end
			end)
			table.insert(t4, UserInputService.InputChanged:Connect(function(input)
				if u721 then
					local v726

					if input.UserInputType == Enum.UserInputType.MouseMovement then
						v726 = input.Position - u723
						Frame.Position = UDim2.new(u722.X.Scale, u722.X.Offset + v726.X, u722.Y.Scale, u722.Y.Offset + v726.Y)

						return
					elseif input.UserInputType == Enum.UserInputType.Touch then
						v726 = input.Position - u723
						Frame.Position = UDim2.new(u722.X.Scale, u722.X.Offset + v726.X, u722.Y.Scale, u722.Y.Offset + v726.Y)
					end
				end
			end))
			t55.gui = ScreenGui
			t55.body = TextLabel2
		end
	}
	t55.step = function()
		if not t55.body then
			return
		end

		local v727 = t8.money() - v41(t2.start.money, t8.money())
		local v728, v729 = t11.counts()
		local t56 = {
			"Money: $" .. v51(t8.money()) .. "  (+$" .. v51(t41.perHour(v727)) .. "/h)",
			"Strength: " .. v51(t8.strength()) .. "  |  Arms: " .. t8.arms(),
			"Carrying: " .. t8.carry() .. "  |  Inventory: " .. tostring(t29.inventory() or "?") .. "  |  Stolen: " .. t2.stolen
		}

		if v728 then
			table.insert(t56, "Eggs: " .. v728 .. " (" .. v729 .. " ready)")
		end

		if t27.note then
			table.insert(t56, "Now: " .. t27.note)
		end

		t55.body.Text = table.concat(t56, "\n")
	end
	t55.sync = function(p167)
		if p167 then
			t55.build()
			v34("Overlay", 0.5, t55.step)
		else
			v36("Overlay")
			t55.remove()
		end
	end

	local function v734()
		if not t2.alive then
			return
		end

		t2.alive = false
		table.clear(t5)
		pcall(t27.unpatch)
		pcall(t34.clear)
		pcall(t55.remove)
		t3.fovOn = false
		pcall(t40.fov)
		pcall(v629, false)
		pcall(v638, false)
		pcall(t39.apply, false)
		pcall(t38.clear)

		if t2.fpsSet then
			v667(0)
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
		v17.NEOX_SWSA_Unload = nil
	end

	local v737 = v26:CreateWindow({
		Title = "NEOX HUB",
		Subtitle = "Steal with Spider Arms",
		Keybind = "RightControl",
		Size = UDim2.fromOffset(720, 480),
		ResetOnUnload = true,
		ErrorNotifications = false,
		Loading = {
			Title = "NEOX HUB",
			Text = "Loading Steal with Spider Arms"
		},
		ConfigurationSaving = {
			Enabled = true,
			FolderName = "NEOX HUB",
			FileName = "StealWithSpiderArms",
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

	v17.NEOX_SWSA_Unload = function()
		v734()
		pcall(function()
			v26:Destroy()
		end)
	end
	pcall(function()
		v26:OnUnload(v734)
	end)
	pcall(function()
		v737:HeaderButton({
			Icon = "discord",
			Tooltip = "Copy Discord invite",
			Callback = function()
				v26:Copy("https://neoxsoftworks.eu/discord")
			end
		})
	end)

	local function v738(p168, p169)
		local ok, result = pcall(p169)

		if not ok then
			v37("NEOX HUB", p168 .. " failed to load: " .. tostring(result), "Error")
		end
	end

	t29.hop = function()
		v660(false)
	end

	local function v741(p170)
		local v742 = tostring(p170 or ""):lower():gsub("[,%s%$]", "")
		local t57 = {
			k = 1000,
			m = 1000000,
			b = 1e9,
			t = 1e12,
			qa = 1e15,
			qi = 1e18
		}
		local v744 = t57[v742:match("%a+$") or ""] or 1

		return (tonumber(v742:match("^[%d%.]+")) or 0) * v744
	end
	local function v745(p171, p172, p173, p174, p175)
		local _

		return p171:Dropdown({
			Title = p172,
			Values = p173,
			Multi = true,
			AllowNone = true,
			Flag = p174,
			Callback = function(p176)
				t3[p175] = t12.set(p176)
				t11.loadData()
			end
		})
	end
	local function v749()
		if v29("autoSteal") then
			v34("Farm", 0.05, function()
				if v29("autoSteal") then
					t29.stealStep()

					return
				end

				if t29.storedStep() then
					return
				end

				if v29("autoTrain") then
					t29.trainStep()
				end

				task.wait(0.5)
			end)

			return
		elseif v29("autoTrain") or v29("autoPlantStored") or v29("autoLoad") then
			v34("Farm", 0.05, function()
				if v29("autoSteal") then
					t29.stealStep()

					return
				end

				if t29.storedStep() then
					return
				end

				if v29("autoTrain") then
					t29.trainStep()
				end

				task.wait(0.5)
			end)
		else
			v36("Farm")
			t27.stop()
			t27.note = nil
			t29.target = nil
		end
	end
	local function v750(p177)
		p177:Section("Overview")
		v674(v708(p177, "Status", "Checking..."), {
			{
				label = "Now",
				fn = function()
					if t27.waitingWall then
						return "Night wall is up, waiting on the centre path"
					end

					if t8.training() then
						return "Training"
					end

					return t27.note or "Idle"
				end
			},
			{
				label = "Night Wall",
				fn = function()
					if t27.night() then
						return "Up right now"
					end

					local v751 = math.ceil(t27.nightIn())

					return "In " .. (v751 >= 60 and v751 // 60 .. "m " .. v751 % 60 .. "s" or v751 .. "s")
				end
			},
			{
				label = "Money",
				fn = function()
					local v752 = t8.money() - v41(t2.start.money, t8.money())

					return "$" .. v51(t8.money()) .. "  (+$" .. v51(v752) .. " this session)"
				end
			},
			{
				label = "Strength",
				fn = function()
					return v51(t8.strength()) .. "  |  Arms: " .. t8.arms()
				end
			},
			{
				label = "Eggs",
				fn = function()
					local v753 = t29.inventory()

					return t8.carry() .. " carrying  |  " .. (v753 and v753 .. " / " .. t11.maxStored() or "?") .. " in inventory"
				end
			},
			{
				label = "Stolen",
				fn = function()
					return t2.stolen .. " eggs in " .. t2.trips .. " trips  |  " .. v51(t41.perHour(t2.stolen)) .. " per hour"
				end
			},
			{
				label = "Best Egg For Your Filters",
				fn = function()
					local v754 = t19.best(true)

					return v754 and t19.label(v754) or "None right now"
				end
			},
			{
				label = "Eggs On Map",
				fn = function()
					local n25 = 0
					local n26 = 0

					for _, v in ipairs(t19.list()) do
						n25 += 1

						if v.rare then
							n26 += 1
						end
					end

					return n25 .. " (" .. n26 .. " rare)  |  " .. t19.matching() .. " match your filters"
				end
			}
		}, 0.5)
		p177:Section("Auto Steal")
		t51.autoSteal = v696(p177, "Auto Steal Eggs", "AutoSteal", function(p178)
			t3.autoSteal = p178
			v749()
		end)
		p177:Dropdown({
			Title = "Steal Order",
			Values = {
				"Best Value First",
				"Smart (Value And Distance)",
				"Rarest First",
				"Closest First",
				"Rare Spawns Only"
			},
			Flag = "StealMode",
			Callback = v694("stealMode")
		})
		v696(p177, "Rush Rare Spawns", "RushRare", v694("rushRare"))
		v696(p177, "Switch To Better Eggs On The Way", "Retarget", v694("retarget"))
		p177:Section("Egg Filters")
		v745(p177, "Steal These Rarities", t11.RARITIES, "StealRarities", "stealRarities")
		v745(p177, "Steal These Mutations", {
			"Normal",
			"Shiny",
			"Golden",
			"Candy",
			"Rainbow"
		}, "StealMuts", "stealMuts")
		p177:Dropdown({
			Title = "Only These Eggs",
			Values = t19.names(),
			Multi = true,
			AllowNone = true,
			Flag = "EggNames",
			Callback = function(p179)
				t3.eggNames = t12.set(p179)
			end
		})
		p177:Input({
			Title = "Minimum Egg Income ($/s)",
			Placeholder = "0",
			Flag = "MinValue",
			Callback = function(p180)
				t3.minValue = v741(p180)
			end
		})
		p177:Section("Trips")
		v701(p177, "Return To Safe Zone When Carrying", "GoHomeAt", 1, 20, 1, 1, v694("goHomeAt"))
		v696(p177, "Fill All Arms Before Returning", "FillArms", v694("fillArms"))
		p177:Section("When No Good Eggs")
		v696(p177, "Train While Waiting", "TrainIdle", v694("trainIdle"))
		v696(p177, "Hop Server When No Good Eggs", "HopNoEggs", v694("hopNoEggs"))
		v701(p177, "Hop After (Seconds)", "HopAfter", 20, 300, 60, 10, v694("hopAfter"))
		p177:Section("Strength")
		t51.autoTrain = v696(p177, "Auto Train Strength", "AutoTrain", function(p181)
			t3.autoTrain = p181
			v749()

			if not p181 and t8.training() then
				local Train = v381("Train")

				if Train then
					Train:FireServer(false)
				end
			end
		end)
	end

	local t58 = {
		"Shiny",
		"Golden",
		"Candy",
		"Rainbow"
	}

	local function v761(p182, p183, p184, p185, p186)
		local _

		return p182:Dropdown({
			Title = p183,
			Values = p184,
			Multi = true,
			AllowNone = true,
			Flag = p185,
			Callback = function(p187)
				t3[p186] = t12.set(p187)
				t11.loadData()
			end
		})
	end
	local function v764(p188)
		p188:Section("Overview")
		v674(v708(p188, "Base Status", "Checking..."), {
			{
				label = "Your Base",
				fn = function()
					local v765 = t9.mine()

					return v765 and v765.Name or "Not found yet"
				end
			},
			{
				label = "Pen",
				fn = function()
					local v766 = t30.info()

					return v766 and t30.line(v766.pen, v766.pen.slots .. " pet slots") or "Loading..."
				end
			},
			{
				label = "Puncher",
				fn = function()
					local v767 = t30.info()

					if not v767 then
						return "Loading..."
					end

					if v767.pen.unlocked then
						return t30.line(v767.trainer, v767.trainer.style .. " x" .. v51(v767.trainer.mult))
					end

					return "Locked  |  Unlock: $" .. v51(v767.pen.cost or 0)
				end
			},
			{
				label = "Egg Machine",
				fn = function()
					local v768 = t30.info()

					return v768 and t30.line(v768.smasher, "Holds " .. v768.smasher.capacity) or "Loading..."
				end
			},
			{
				label = "Machine Now",
				fn = function()
					local v769 = t9.machine()

					if v769 then
						return t9.machineLoaded(v769) .. " / " .. t9.capacity(v769) .. " loaded  |  " .. (t9.machineIdle(v769) and "Idle" or "Smashing")
					end

					return "Not built yet"
				end
			},
			{
				label = "Growing In Pen",
				fn = function()
					local v770 = #t9.growing()

					return v770 .. " egg" .. (v770 == 1 and "" or "s")
				end
			}
		}, 1)
		p188:Section("Upgrades")
		t51.autoUpgradeBase = v699(p188, "Auto Upgrade Pen", "AutoUpgradeBase", 3, t30.step, v694("autoUpgradeBase"))
		t51.autoUpgradeTrainer = v699(p188, "Auto Upgrade Puncher", "AutoUpgradeTrainer", 3, t30.step, v694("autoUpgradeTrainer"))
		t51.autoUpgradeSmasher = v699(p188, "Auto Upgrade Egg Machine", "AutoUpgradeSmasher", 3, t30.step, v694("autoUpgradeSmasher"))
		p188:Input({
			Title = "Always Keep This Much Money",
			Placeholder = "0",
			Flag = "KeepMoney",
			Callback = function(p189)
				t3.keepMoney = v741(p189)
			end
		})
		v705(p188, "Buy Cheapest Upgrade Now", function()
			local v771 = t30.info()

			if not v771 then
				v37("Base", "Base not found yet.", "Warning")

				return
			end

			local v772

			for _, v in ipairs({
				{
					v771.pen.cost,
					"Upgrade"
				},
				{
					v771.trainer.cost,
					"UpgradeTrainer"
				},
				{
					v771.smasher.cost,
					"UpgradeSmasher"
				}
			}) do
				if v[1] and (not v772 or v[1] < v772[1]) then
					v772 = v
				end
			end

			if not v772 then
				v37("Base", "Everything is maxed.", "Success")

				return
			end

			if t8.money() < v772[1] then
				v37("Base", "Need $" .. v51(v772[1] - t8.money()) .. " more.", "Warning")

				return
			end

			local v775 = v381(v772[2])

			if v775 then
				v775:FireServer()
				t2.upgrades += 1
			end
		end)
		p188:Section("Egg Machine")
		t51.autoLoad = v696(p188, "Auto Load Egg Machine", "AutoLoad", function(p190)
			t3.autoLoad = p190
			v749()
		end)
		t51.autoLever = v699(p188, "Auto Pull Lever", "AutoLever", 5, function()
			local v776 = t9.machine()
			local PullLever = ReplicatedStorage:FindFirstChild("PullLever")

			if PullLever and v776 and t9.machineIdle(v776) and t9.machineLoaded(v776) > 0 then
				PullLever:FireServer()
			end
		end, v694("autoLever"))
		p188:Section("Pen")
		v696(p188, "Auto Plant Stored Eggs", "AutoPlantStored", function(p191)
			t3.autoPlantStored = p191
			v749()
		end)
		v705(p188, "Walk Home", function()
			local v778 = t9.penMiddle() or t9.pos()

			if not v778 then
				v37("Base", "Base not found yet.", "Warning")

				return
			end

			if t5.Farm then
				v37("Base", "Turn off the auto farm first.", "Warning")

				return
			end

			task.spawn(t27.travel, v778, 8, 60, function()
				return not v29("autoSteal")
			end)
		end)
	end
	local function v779(p192)
		p192:Section("Overview")
		v674(v708(p192, "Pets Status", "Checking..."), {
			{
				label = "Pets",
				fn = function()
					local v780 = t11.state()

					if v780 then
						return #(v780.pets or {}) .. " / " .. t11.maxPets() .. "  |  " .. #(v780.equipped or {}) .. " in your pen"
					end

					return "Loading..."
				end
			},
			{
				label = "Best Pet",
				fn = function()
					local v781, v782 = t11.best()

					if not v781 then
						return "None yet"
					end

					local v783 = t11.mutName(v781[3])
					local v784 = v783 ~= "None" and v783 .. " "

					return (v784 or "") .. t11.petName(v781[2]) .. " [" .. tostring(t11.rarityName(t11.rarity(v781[2])) or "?") .. "]  $" .. v51(v782) .. "/s"
				end
			},
			{
				label = "Eggs Growing",
				fn = function()
					local v785, v786 = t11.counts()

					return v785 and v785 .. "  (" .. v786 .. " ready to hatch)" or "Loading..."
				end
			},
			{
				label = "Stored Eggs",
				fn = function()
					local v787 = t11.state()

					return v787 and t11.storedCount(v787) .. " / " .. t11.maxStored() or "Loading..."
				end
			},
			{
				label = "Hatched This Session",
				fn = function()
					return t2.hatched
				end
			}
		}, 1)
		p192:Section("Hatching")
		t51.autoHatch = v699(p192, "Auto Hatch Ready Eggs", "AutoHatch", 2, t11.hatchStep, v694("autoHatch"))
		v705(p192, "Hatch All Ready Eggs Now", function()
			local autoHatch = t3.autoHatch

			t3.autoHatch = true
			task.spawn(function()
				t11.hatchStep()
				t3.autoHatch = autoHatch
			end)
		end)
		p192:Section("Your Pen")
		t51.autoEquipBest = v699(p192, "Auto Equip Best Pets", "AutoEquipBest", 10, function()
			t11.act("EquipBest")
		end, v694("autoEquipBest"))
		v705(p192, "Equip Best Pets Now", function()
			t11.act("EquipBest")
		end)
		p192:Section("Favourites")
		v761(p192, "Favourite These Rarities", t11.RARITIES, "FavRarities", "favRarities")
		v761(p192, "Favourite These Mutations", t58, "FavMuts", "favMuts")
		t51.autoFav = v699(p192, "Auto Favourite", "AutoFav", 5, t11.favStep, v694("autoFav"))
		v705(p192, "Favourite Now", function()
			task.spawn(function()
				local v789 = t11.favStep()

				v37("Pets", v789 > 0 and "Favourited " .. v789 .. " pets." or "Nothing new to favourite.", "Success")
			end)
		end)
		p192:Section("Index")
		t51.autoIndex = v699(p192, "Auto Claim Index Rewards", "AutoIndex", 30, function()
			t11.act("ClaimAll")
		end, v694("autoIndex"))
	end
	local function v790(p193)
		p193:Section("Overview")
		v674(v708(p193, "Sell Status", "Checking..."), {
			{
				label = "Pets To Sell",
				fn = function()
					local v791, v792, v793 = t12.petPlan()

					if not v791 then
						return "Loading..."
					end

					if next(t3.sellPetRarities or {}) == nil then
						return "Pick rarities to sell"
					end

					return #v791 .. " for $" .. v51(v792) .. "  |  You have " .. v793 .. " / " .. t11.maxPets()
				end
			},
			{
				label = "Eggs To Sell",
				fn = function()
					local v794, v795, v796, v797 = t12.eggPlan()

					if not v794 then
						return "Loading..."
					end

					if next(t3.sellEggRarities or {}) == nil then
						return "Pick rarities to sell"
					end

					return v796 .. " for $" .. v51(v795) .. "  |  You have " .. v797 .. " / " .. t11.maxStored()
				end
			},
			{
				label = "Sold This Session",
				fn = function()
					return t2.sold .. " pets, " .. t2.eggsSold .. " eggs  |  $" .. v51(t2.soldMoney)
				end
			}
		}, 1)
		p193:Section("Sell Pets")
		v761(p193, "Sell These Pet Rarities", t11.RARITIES, "SellPetRarities", "sellPetRarities")
		v761(p193, "Never Sell These Mutations", t58, "KeepMuts", "keepMuts")
		v701(p193, "Always Keep My Best Pets", "KeepTop", 0, 100, 0, 1, v694("keepTop"))
		v701(p193, "Only Sell When I Have More Than", "SellWhenAbove", 0, 250, 0, 5, v694("sellWhenAbove"))
		t51.autoSell = v699(p193, "Auto Sell Pets", "AutoSell", 10, function()
			t12.pets(false)
		end, v694("autoSell"))

		local function v798()
			if next(t3.sellPetRarities or {}) == nil then
				v37("Sell", "Pick rarities to sell first.", "Warning")

				return
			end

			task.spawn(function()
				local v799, v800 = t12.pets(true)

				v37("Sell", v799 > 0 and "Sold " .. v799 .. " pets for $" .. v51(v800) .. "." or "Nothing matched.", v799 > 0 and "Success" or "Warning")
			end)
		end

		v705(p193, "Sell Pets Now", v798)
		p193:Section("Sell Eggs")
		v761(p193, "Sell These Egg Rarities", t11.RARITIES, "SellEggRarities", "sellEggRarities")
		t51.autoSellEggs = v699(p193, "Auto Sell Eggs", "AutoSellEggs", 10, t12.eggs, v694("autoSellEggs"))
		v705(p193, "Sell Eggs Now", function()
			if next(t3.sellEggRarities or {}) == nil then
				v37("Sell", "Pick rarities to sell first.", "Warning")

				return
			end

			local v801, v802 = t12.eggs()

			v37("Sell", v801 > 0 and "Sold " .. v801 .. " eggs for $" .. v51(v802) .. "." or "Nothing matched.", v801 > 0 and "Success" or "Warning")
		end)
	end
	local function v803(p194)
		p194:Section("Free Rewards")
		t51.autoDaily = v699(p194, "Auto Claim Daily Reward", "AutoDaily", 60, t33.daily, v694("autoDaily"))
		t51.autoGift = v699(p194, "Auto Claim Free Gift", "AutoGift", 60, t33.gift, v694("autoGift"))
		t51.autoOffline = v699(p194, "Auto Claim Offline Earnings", "AutoOffline", 60, t33.offline, v694("autoOffline"))
		p194:Section("Codes")

		local s3 = ""

		p194:Input({
			Title = "Code",
			Placeholder = "Type a code",
			Flag = "RedeemCode",
			Callback = function(p195)
				s3 = tostring(p195 or "")
			end
		})
		v705(p194, "Redeem Code", function()
			if s3 == "" then
				v37("Codes", "Type a code first.", "Warning")

				return
			end

			local v805, v806 = t33.redeem(s3)

			v37("Codes", v805 and "Result: " .. tostring(v806) or v806, v805 and "Success" or "Warning")
		end)
	end
	local function v807(p196)
		p196:Section("This Session")
		v668(v708(p196, "Session", "Checking..."), t41.session, 1)
		v705(p196, "Reset Session Stats", function()
			t41.snapshot()
			v37("Stats", "Session stats reset.", "Success")
		end)
	end
	local function v808(p197)
		p197:Section("ESP")
		t51.eggEsp = v699(p197, "Egg ESP", "EggEsp", 0.5, t34.step, function(p198)
			t3.eggEsp = p198

			if not p198 then
				t34.clear()
			end
		end)
		v696(p197, "Only Show Eggs I Would Steal", "RareOnlyEsp", v694("rareOnlyEsp"))
		p197:Section("World")
		v696(p197, "Full Bright", "FullBright", function(p199)
			t3.fullBright = p199
			v629(p199)
		end)
		p197:Section("Screen")
		v696(p197, "On-Screen Info", "Overlay", function(p200)
			t3.overlay = p200
			t55.sync(p200)
		end)
		p197:Section("Camera")
		v699(p197, "Custom FOV", "FovOn", 0.1, t40.fov, function(p201)
			t3.fovOn = p201

			if not p201 then
				t40.fov()
			end
		end)
		v701(p197, "FOV", "FovValue", 30, 120, 90, 1, v694("fov"))
	end
	local function v809(p202)
		p202:Section("Protection")
		t51.antiAfk = v696(p202, "Anti AFK", "AntiAfk", v694("antiAfk"))
		t51.autoReconnect = v696(p202, "Auto Reconnect On Kick", "AutoReconnect", v694("autoReconnect"))
		v696(p202, "Reset Character If Farm Gets Stuck", "ResetStuck", v694("resetStuck"))
	end
	local function v810(p203)
		p203:Section("Performance")
		v696(p203, "FPS Cap", "FpsCapOn", function(p204)
			t3.fpsCapOn = p204

			local v811 = v667(p204 and (tonumber(t3.fps) or 240) or 0)

			t2.fpsSet = v811 and p204 or t2.fpsSet

			if p204 and not v811 then
				v37("Performance", "Your executor does not support FPS cap.", "Warning")
			end
		end)
		v701(p203, "Max FPS", "FpsValue", 15, 360, 240, 1, function(p205)
			t3.fps = p205

			if t3.fpsCapOn then
				v667(p205)
			end
		end)
		v696(p203, "No Rendering", "NoRender", function(p206)
			RunService:Set3dRenderingEnabled(not p206)
		end)
		v696(p203, "Hide Particles", "NoParticles", function(p207)
			t3.noParticles = p207
			v638(p207)
		end)
		v696(p203, "Low Graphics", "LowGraphics", function(p208)
			t3.lowGraphics = p208
			t39.apply(p208)
		end)
		p203:Section("Other Players")

		local function v812()
			if t38.active() then
				v34("HideSweep", 3, t38.sweep)
			else
				v36("HideSweep")
			end
		end

		v696(p203, "Hide Other Players' Bases", "HideBases", function(p209)
			t38.bases(p209)
			v812()
		end)
		v696(p203, "Hide Other Players", "HidePlayers", function(p210)
			t38.players(p210)
			v812()
		end)
	end
	local function v813(p211)
		p211:Section("Discord Webhook")
		p211:Input({
			Title = "Webhook Link",
			Placeholder = "https://discord.com/api/webhooks/...",
			Flag = "WebhookUrl",
			Callback = function(p212)
				t3.webhook = tostring(p212 or "")
			end
		})
		v705(p211, "Send Test Message", function()
			local v814, v815 = t44.send("NEOX HUB Connected", t44.progressText())
			local v816 = v37
			local s4 = "Webhook"
			local v818 = v814 and "Test message sent." or v815

			v816(s4, v818, v814 and "Success" or "Warning")
		end)
		p211:Section("Send Me A Message When")
		v696(p211, "A Rare Egg Spawns", "HookRare", v694("hookRare"))
		v696(p211, "My Egg Inventory Is Full", "HookFull", v694("hookFull"))
		v696(p211, "I Hatch A Good Pet", "HookHatch", v694("hookHatch"))
		p211:Dropdown({
			Title = "Good Pet Means At Least",
			Values = t11.RARITIES,
			Flag = "HookHatchMin",
			Callback = function(p213)
				if type(p213) == "table" then
					p213 = p213[1]
				end

				t3.hookHatchMin = p213
			end
		})
		v696(p211, "Progress Report", "HookReport", function(p214)
			t3.hookReport = p214
			t47.lastReport = os.clock()
		end)
		v701(p211, "Report Every (Minutes)", "HookEvery", 5, 120, 30, 5, v694("hookEvery"))
	end
	local function v819(p215)
		p215:Section("Overview")
		v668(v708(p215, "Server Info", "Checking..."), t41.server, 1)
		p215:Section("Server")
		v699(p215, "Auto Hop When Ping Is High", "PingHop", 2, t54.step, function(p216)
			t3.pingHop = p216
			t54.since = nil
		end)
		v701(p215, "Max Ping (ms)", "HopPing", 150, 1500, 400, 50, v694("hopPing"))
		v705(p215, "Rejoin", v666)
		v705(p215, "Server Hop", function()
			if not v660(false) then
				v37("Server", "No other server found.", "Warning")
			end
		end)
		v705(p215, "Join Smallest Server", function()
			if not v660(true) then
				v37("Server", "No other server found.", "Warning")
			end
		end)
		p215:Section("Utility")
		v705(p215, "Copy Job Id", function()
			v26:Copy(game.JobId)
		end)
	end
	local function v820(p217, p218, p219, p220)
		return p217:Tab({
			Title = p218,
			Icon = p219,
			Build = function(p221)
				v738(p218, function()
					p220(p221)
				end)
			end
		})
	end

	local v821 = v737:TabSection({
		Title = "Main"
	})

	v820(v821, "Farm", "egg", v750)
	v820(v821, "Base", "house", v764)
	v820(v821, "Pets", "paw-print", v779)
	v820(v821, "Sell", "coins", v790)
	v820(v821, "Rewards", "gift", v803)
	v820(v821, "Stats", "trophy", v807)

	local v822 = v737:TabSection({
		Title = "Utility"
	})

	v820(v822, "Visuals", "eye", v808)
	v820(v822, "Player", "user", v809)
	v820(v822, "Performance", "gauge", v810)
	v820(v822, "Webhook", "bell", v813)
	v820(v822, "Server", "server", v819)
	v738("Settings", function()
		local v823 = v737:SettingsTab({
			Server = false
		})

		v823:Section("Keybinds")

		local function v824(p222, p223, p224)
			v823:Keybind({
				Title = p222,
				Flag = p223,
				Callback = function()
					if not t51[p224] then
						pcall(function()
							v737:BuildAllTabs()
						end)
					end

					local v825 = t51[p224]

					if v825 then
						v825:Set(not v825.Value)
					end
				end
			})
		end

		v824("Auto Steal Eggs Key", "AutoStealKey", "autoSteal")
		v824("Auto Train Key", "AutoTrainKey", "autoTrain")
		v824("Auto Hatch Key", "AutoHatchKey", "autoHatch")
		v824("Auto Sell Pets Key", "AutoSellKey", "autoSell")
		v824("Egg ESP Key", "EggEspKey", "eggEsp")
		v823:Keybind({
			Title = "Stop Everything Key",
			Flag = "StopAllKey",
			Callback = function()
				for _, v in ipairs(t50) do
					if type(v) == "table" and v.Value == true and type(v.Set) == "function" then
						pcall(v.Set, v, false)
					end
				end

				t27.stop()
				t27.note = nil
				v37("NEOX HUB", "Stopped every auto feature.", "Warning")
			end
		})
	end)
end

pcall(function()
	local PetGame = ReplicatedStorage:FindFirstChild("PetGame")
	local Hatched = PetGame and PetGame:FindFirstChild("Remotes") and PetGame.Remotes:FindFirstChild("Hatched")

	if Hatched then
		v32(Hatched.OnClientEvent, t47.hatched)
	end
end)

do
	pcall(function()
		local EggSpawned = ReplicatedStorage:FindFirstChild("EggSpawned")

		if EggSpawned then
			v32(EggSpawned.OnClientEvent, t47.rareEgg)
		end
	end)
end

do
	pcall(function()
		v32(game:GetService("UserInputService").InputBegan, function(p225, p226)
			if p226 then
				return
			end

			local KeyCode = p225.KeyCode

			if (KeyCode == Enum.KeyCode.W or KeyCode == Enum.KeyCode.A or KeyCode == Enum.KeyCode.S or KeyCode == Enum.KeyCode.D or KeyCode == Enum.KeyCode.Space) and not t27.ours(KeyCode) then
				t27.manualUntil = os.clock() + 4
			end
		end)
	end)
end

v32(LocalPlayer.Idled, function()
	if t3.antiAfk then
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
	end
end)

do
	pcall(function()
		v32(GuiService.ErrorMessageChanged, function()
			if t3.autoReconnect then
				task.delay(4, v666)
			end
		end)
	end)
end

t11.loadData()
t41.snapshot()
v34("Watch", 1, t47.step)