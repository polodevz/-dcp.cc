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

game:GetService("CollectionService")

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

if type(v18.NEOX_DTYF_Unload) == "function" then
	pcall(v18.NEOX_DTYF_Unload)
end

local function v19()
	local t1 = {
		"https://github.com/hassanxzayn-lua/Nucleus-UI/releases/latest/download/NucleusUI.lua",
		"https://github.com/hassanxzayn-lua/Nucleus-UI/releases/download/v4.14.1/NucleusUI.lua"
	}

	for i = 1, 4 do
		local ok, result = pcall(game.HttpGet, game, t1[(i - 1) % #t1 + 1])

		if ok then
			if type(result) == "string" and #result > 1000 then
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
	tried = {},
	startClock = os.clock(),
	picked = 0,
	deposited = 0,
	depositValue = 0,
	sold = 0,
	floorsDown = 0,
	bestFloor = 0,
	gens = 0,
	checks = 0,
	escapes = 0,
	hides = 0,
	safeRuns = 0,
	flares = 0,
	medkits = 0,
	shots = 0,
	lucky = 0,
	gifts = 0,
	bought = 0,
	revives = 0,
	rounds = 0,
	scans = 0,
	fakesFound = 0,
	spins = 0,
	rares = 0,
	fxHidden = {}
}
local t3 = {
	fullFarm = false,
	autoLoot = false,
	lootMin = 0,
	lootOrder = nil,
	maxWeight = 0,
	rareAlerts = false,
	flashlight = false,
	liftAlert = false,
	freeSpins = false,
	spinTarget = nil,
	autoSpin = false,
	spinKeep = 0,
	runMode = nil,
	classPick = nil,
	lootKits = false,
	lootFullFirst = false,
	autoDeposit = false,
	autoQuota = false,
	boardLift = false,
	autoVote = false,
	autoSellFloor = false,
	autoSell = false,
	autoGens = false,
	perfectChecks = false,
	autoEscape = false,
	roundEnd = nil,
	endDelay = 4,
	autoLobby = false,
	freeRevive = false,
	autoLucky = false,
	autoGifts = false,
	fleeSafe = false,
	autoHide = false,
	autoFlare = false,
	dangerDist = 35,
	monsterAlerts = false,
	autoMedkit = false,
	medkitAt = 45,
	infStamina = false,
	noHazards = false,
	noJumpscare = false,
	fakeAlerts = false,
	autoScan = false,
	autoShoot = false,
	shootEye = false,
	shootRange = 120,
	autoFlame = false,
	autoRpg = false,
	autoLife = false,
	lifeAt = 2,
	autoUpgrades = false,
	upgradePick = {},
	upKeep = 0,
	shopPick = nil,
	shopTp = false,
	roundBuy = {},
	autoRoundBuy = false,
	espMonster = false,
	espFake = false,
	espLoot = false,
	espPlayers = false,
	espLockers = false,
	espGens = false,
	espExtras = false,
	espEye = false,
	tracers = false,
	espDist = 1000,
	bright = false,
	noFog = false,
	noDark = false,
	fovOn = false,
	fov = 90,
	wsOn = false,
	ws = 20,
	jpOn = false,
	jp = 40,
	infJump = false,
	noclip = false,
	fly = false,
	flySpeed = 50,
	antiAfk = false,
	instantPrompts = false,
	longReach = false,
	clickTp = false,
	tpSpeed = 40,
	instantTp = false,
	hideParticles = false,
	lowGfx = false,
	hideOthers = false,
	fpsOn = false,
	fpsCap = 60,
	autoReconnect = false,
	pingHop = false,
	hopPing = 400,
	webhook = "",
	hookPing = "",
	hookPingOn = false,
	hookRound = false,
	hookFloor = false,
	hookReport = false,
	hookEvery = 30
}
local t4 = {
	els = {}
}

local function v31(p1)
	return t3[p1] == true
end

local t5 = {}
local t6 = {}

local function v34(p2, p3)
	local connection = p2:Connect(function(...)
		pcall(p3, ...)
	end)

	table.insert(t5, connection)

	return connection
end

local t7

t7 = {
	lines = {},
	last = {},
	add = function(p4, p5)
		local v37 = tostring(p4)

		if t7.last[p5 or "x"] == v37 then
			return
		end

		t7.last[p5 or "x"] = v37
		table.insert(t7.lines, 1, os.date("%H:%M:%S") .. "  " .. v37)

		while #t7.lines > 25 do
			table.remove(t7.lines)
		end
	end
}
t7.text = function()
	return #t7.lines > 0 and table.concat(t7.lines, "\n") or "Nothing yet"
end

local function v38(p6, p7, p8)
	if t6[p6] then
		return
	end

	local t8 = {}

	t6[p6] = t8
	task.spawn(function()
		while t2.alive do
			if t6[p6] == t8 then
				local ok, result = pcall(p8)

				if not ok then
					t7.add("Error in " .. p6 .. ": " .. tostring(result):gsub("^.-:%d+: ", ""), "err:" .. p6)
				end

				if t6[p6] == t8 then
					task.wait(p7 and p7 > 0 and p7 or nil)

					continue
				end
			end

			break
		end
	end)
end
local function v42(p9)
	t6[p9] = nil
end
local function v43(p10, p11, p12)
	pcall(function()
		v27:Notify(p10, p11, p12 or "Info", 4)
	end)
end
local function v44(p13, p14)
	local v45 = t2.tried[p13]

	if v45 and os.clock() < v45 then
		return true
	end

	if p14 then
		t2.tried[p13] = os.clock() + p14
	end

	return false
end

do
	local function v46(p15, p16)
		t2.tried[p15] = os.clock() + p16
	end
end

local function v47(p17, p18)
	local v48 = tonumber(p17)

	if v48 ~= nil and v48 == v48 then
		return v48
	end

	return p18 or 0
end
local function v49(p19)
	local v50 = math.max(math.floor(p19), 0)
	local v51 = v50 // 3600
	local v52 = v50 % 3600 // 60
	local v53 = v50 % 60

	if v51 > 0 then
		return string.format("%dh %02dm", v51, v52)
	end

	return string.format("%dm %02ds", v52, v53)
end
local function v54(p20)
	local v55 = tonumber(p20) or 0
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

	while math.abs(v55) >= 1000 and n1 < #t9 do
		v55 /= 1000
		n1 += 1
	end

	if n1 == 1 then
		return tostring(math.floor(v55 + 0.5))
	end

	return string.format("%.2f", v55):gsub("%.?0+$", "") .. t9[n1]
end
local function v58()
	return LocalPlayer.Character
end
local function v59()
	local Character = LocalPlayer.Character

	return Character and Character:FindFirstChild("HumanoidRootPart")
end
local function v61()
	local v62 = v58()

	return v62 and v62:FindFirstChildOfClass("Humanoid")
end

local v63

do
	v63 = function()
		local v64 = v61()

		return v64 ~= nil and v64.Health > 0 and v59() ~= nil
	end
end

local function v65()
	local ok, result = pcall(function()
		return workspace:GetServerTimeNow()
	end)
	local now = ok and result or os.time()

	return now
end

local v69

do
	v69 = function(p21)
		if type(p21) == "string" then
			if p21 ~= "" then
				local ok, result = pcall(HttpService.JSONDecode, HttpService, p21)

				return ok and type(result) == "table" and result or nil
			end
		end

		return nil
	end
end

local v72

do
	local function v73(p22)
		local t10 = {}

		if type(p22) == "table" then
			local v75, v76, v77 = pairs(p22)
			local v78 = geniter(v75, v76, v77)

			while true do
				local v79 = table.pack(v78())

				if not v79[1] then
					break
				end

				local v80 = v79[2]
				local v81 = v79[3]

				while true do
					if type(v80) == "number" and type(v81) == "string" then
						table.insert(t10, v81)
					else
						if not (type(v80) == "string" and v81) then
							break
						end

						table.insert(t10, v80)
					end

					local v82 = table.pack(v78())

					if v82[1] then
						v80 = v82[2]
						v81 = v82[3]

						continue
					end

					return t10
				end
			end
		elseif type(p22) == "string" then
			local v83, v84, v85 = p22:gmatch("[^,]+")

			for k in v83, v84, v85 do
				table.insert(t10, k)
			end
		end

		return t10
	end

	v72 = function(p23)
		local t11 = {}

		for _, v in ipairs(v73(p23)) do
			t11[v] = true
		end

		return t11
	end
end

local t12

do
	local Remotes = ReplicatedStorage:WaitForChild("Remotes", 20)
	local Shared = ReplicatedStorage:FindFirstChild("Shared")

	t12 = {
		mod = function(p24)
			if p24 then
				if p24:IsA("ModuleScript") then
					local ok, result = pcall(require, p24)

					return ok and result or nil
				end
			end

			return nil
		end,
		shared = function(p25)
			return t12.mod(Shared and Shared:FindFirstChild(p25))
		end,
		remote = function(p26)
			return Remotes and Remotes:FindFirstChild(p26) or nil
		end
	}
end

do
	t12.fire = function(p27, ...)
		local v95 = t12.remote(p27)

		if v95 and v95:IsA("RemoteEvent") then
			return (pcall(v95.FireServer, v95, ...))
		end

		return false
	end
end

t12.invoke = function(p28, p29, ...)
	local v96 = t12.remote(p28)

	if not v96 or not v96:IsA("RemoteFunction") then
		return nil
	end

	local v97 = table.pack(...)
	local u98 = false
	local u99

	task.spawn(function()
		local ok, result = pcall(v96.InvokeServer, v96, table.unpack(v97, 1, v97.n))

		u99 = ok and result or nil
		u98 = true
	end)

	local now = os.clock()

	while not u98 do
		if os.clock() - now < (p29 or 8) then
			task.wait(0.05)

			continue
		end

		break
	end

	return u99
end
t12.client = function(p30)
	local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
	local Client = PlayerScripts and PlayerScripts:FindFirstChild("Client")

	for match in tostring(p30):gmatch("[^%.]+") do
		Client = Client and Client:FindFirstChild(match)
	end

	return t12.mod(Client)
end

local Scrap, CoinShop, v108

do
	local Config = t12.shared("Config") or {}

	Scrap = t12.shared("Scrap") or {}
	CoinShop = t12.shared("CoinShop") or {}
	v108 = function(p31, p32)
		local v110 = Config

		for match in p31:gmatch("[^%.]+") do
			if type(v110) ~= "table" then
				return p32
			end

			v110 = v110[match]
		end

		return v110 == nil and p32 or v110
	end
end

local t13 = {
	attr = function(p33)
		return workspace:GetAttribute(p33)
	end
}

t13.phase = function()
	return t13.attr("Phase") or "Unknown"
end

do
	t13.lobby = function()
		return workspace:FindFirstChild("Lobby") ~= nil
	end
end

do
	t13.map = function()
		return workspace:FindFirstChild("Map")
	end
end

do
	t13.floor = function()
		return v47(t13.attr("Floor"), 0)
	end
end

t13.sellFloor = function()
	return t13.attr("SellFloor") == true
end
t13.quota = function()
	local v113 = v47(t13.attr("LiftValue"), 0)
	local v114 = tonumber(t13.attr("LiftHold"))

	if v114 and v113 < v114 then
		v113 = v114
	end

	return v47(t13.attr("Quota"), 0), v113
end
t13.leaving = function()
	return t13.attr("LiftState") == "Leaving"
end

do
	t13.lift = function()
		local v115 = t13.map()

		return v115 and v115:FindFirstChild("Lift") or nil
	end
end

t13.liftFloor = function()
	local v116 = t13.lift()
	local Floor = v116 and v116:FindFirstChild("Floor")

	return Floor and Floor:IsA("BasePart") and Floor or nil
end

do
	t13.liftLeaves = function()
		local LiftLeavesAt = t13.attr("LiftLeavesAt")

		if type(LiftLeavesAt) ~= "number" or LiftLeavesAt <= 0 then
			return nil
		end

		return LiftLeavesAt - v65()
	end
end

t13.text = function()
	if t13.lobby() then
		return "In the lobby"
	end

	local v119 = tostring(t13.phase())

	if t13.attr("Floor") then
		v119 ..= " | Floor " .. t13.floor()
	end

	if t13.sellFloor() then
		v119 ..= " (Sell Floor)"
	end

	local v120, v121 = t13.quota()

	if v120 > 0 then
		v119 ..= " | Lift $" .. math.floor(v121) .. " / $" .. math.floor(v120)
	end

	local LiftState = t13.attr("LiftState")

	if LiftState then
		v119 ..= " | Lift " .. tostring(LiftState)
	end

	local v123 = t13.liftLeaves()

	if v123 and v123 > 0 then
		v119 ..= " (leaves in " .. math.ceil(v47(v123)) .. "s)"
	end

	return v119
end

local t14 = {
	attr = function(p34)
		return LocalPlayer:GetAttribute(p34)
	end
}

t14.state = function()
	return t14.attr("State") or "Unknown"
end

local function ok2()
	local State = t14.attr("State")

	return v63() and (State == nil or State == "Alive")
end

t14.ok = ok2
t14.lives = function()
	return v47(t14.attr("Lives"), 0)
end
t14.profile = function()
	local Profile = t12.client("Profile")

	if Profile and type(Profile.get) == "function" then
		local ok, result = pcall(Profile.get)

		if ok and type(result) == "table" then
			return result
		end
	end

	return nil
end
t14.cash = function()
	local v130 = t14.profile()
	local v131 = v130 and v47(v130.Cash, 0)

	return v131 or 0
end
t14.health = function()
	local v132 = v61()

	if v132 then
		return v132.Health, math.max(v132.MaxHealth, 1)
	end

	return 0, 100
end
t14.tools = function()
	local t15 = {}

	for _, v in ipairs({
		LocalPlayer:FindFirstChildOfClass("Backpack"),
		v58()
	}) do
		if v then
			for _, child in ipairs(v:GetChildren()) do
				if child:IsA("Tool") then
					table.insert(t15, child)
				end
			end
		end
	end

	return t15
end

do
	local t16 = {
		Medkit = true,
		Flare = true,
		Polaroid = true,
		Scanner = true,
		Radar = true,
		Pistol = true,
		Minigun = true,
		Flamethrower = true,
		RPG = true
	}

	t14.isLoot = function(p35)
		local attribute = p35:GetAttribute("Item") or p35.Name

		return p35:GetAttribute("Value") ~= nil and not p35:GetAttribute("Weapon") and not t16[attribute]
	end
end

t14.loot = function()
	local t17 = {}

	for _, v in ipairs(t14.tools()) do
		if t14.isLoot(v) then
			table.insert(t17, v)
		end
	end

	return t17
end
t14.lootValue = function()
	local n2 = 0

	for _, v in ipairs(t14.loot()) do
		n2 += v47(v:GetAttribute("Value"), 0)
	end

	return n2
end

do
	t14.tool = function(p36)
		for _, v in ipairs(t14.tools()) do
			if v:GetAttribute("Item") == p36 or v.Name == p36 then
				return v
			end
		end

		return nil
	end
end

t14.slots = function()
	local v148 = v47(t14.attr("Slots"), 0)

	if v148 <= 0 then
		local ClassConfig = t12.shared("ClassConfig")
		local v150 = v47(t14.attr("Up_Pockets"), 0)

		if ClassConfig and type(ClassConfig.extraSlots) == "function" then
			local ok, result = pcall(ClassConfig.extraSlots, LocalPlayer)

			if ok and type(result) == "number" then
				v150 = result
			end
		end

		v148 = v47(v108("Player.MaxItems", 6), 6) + v150
	end

	return v148
end
t14.used = function()
	local n3 = 0

	for _, v in ipairs(t14.tools()) do
		n3 += math.clamp(v47(v:GetAttribute("Slots"), 1), 1, 3)
	end

	return n3
end
t14.free = function()
	return math.max(t14.slots() - t14.used(), 0)
end

do
	t14.equip = function(p37)
		local v156 = v61()

		if not v156 or not p37 then
			return false
		end

		if p37.Parent ~= v58() then
			pcall(v156.EquipTool, v156, p37)

			local now = os.clock()

			while os.clock() - now < 1 and p37.Parent ~= v58() do
				task.wait(0.05)
			end
		end

		return p37.Parent == v58()
	end
end

t14.text = function()
	if t13.lobby() then
		return "Lobby | Cash " .. v54(t14.cash())
	end

	local v158, v159 = t14.health()

	return tostring(t14.state()) .. " | Health " .. math.floor(v158) .. "/" .. math.floor(v159) .. " | Lives " .. t14.lives() .. " | Bag " .. t14.used() .. "/" .. t14.slots() .. " ($" .. math.floor(t14.lootValue()) .. ") | Cash " .. v54(t14.cash())
end

local t18

t18 = {
	model = function()
		local Monster = workspace:FindFirstChild("Monster")

		return Monster and Monster:IsA("Model") and Monster or nil
	end,
	root = function()
		local v162 = t18.model()

		return v162 and (v162:FindFirstChild("HumanoidRootPart") or v162.PrimaryPart) or nil
	end,
	active = function()
		local v163 = t18.root()

		return v163 ~= nil and v163.Position.Y > -50
	end
}
t18.state = function()
	local v164 = t18.model()

	return v164 and v164:GetAttribute("State") or nil
end
t18.chasing = function()
	return t18.state() == "Chase"
end

do
	t18.dist = function()
		local v165 = t18.root()
		local v166 = v59()

		if v165 and v166 and t18.active() then
			return (v165.Position - v166.Position).Magnitude
		end

		return math.huge
	end
end

t18.disguised = function()
	local v167 = t18.model()
	local Skin = v167 and v167:FindFirstChild("Skin")

	if not Skin then
		return false
	end

	for _, descendant in ipairs(Skin:GetDescendants()) do
		if descendant:IsA("BasePart") and descendant.Transparency < 0.9 then
			return true
		end
	end

	return false
end

do
	t18.text = function()
		if not t18.active() then
			return "Not out right now"
		end

		local v171 = t18.dist()
		local v172 = t18.state()

		return tostring(v172 or "Roaming") .. (t18.disguised() and " (disguised as a friend)" or "") .. " | " .. (v171 < math.huge and math.floor(v171) .. " studs away" or "far")
	end
end

t18.danger = function()
	return t18.active() and t18.dist() <= v47(t3.dangerDist, 35) and (t18.chasing() or t18.dist() <= 15)
end

local t19 = {
	token = 0,
	busy = false,
	trips = 0,
	factor = 1,
	pushbacks = 0
}

local function stop()
	t19.token += 1
	t19.busy = false
end

t19.stop = stop
t19.ghost = function()
	local v175 = v58()

	if not v175 then
		return
	end

	for _, descendant in ipairs(v175:GetDescendants()) do
		if descendant:IsA("BasePart") and descendant.CanCollide then
			descendant.CanCollide = false
		end
	end
end
t19.place = function(p38, p39)
	local v178 = v59()

	if not v178 then
		return false
	end

	if typeof(p39) == "Vector3" then
		if (Vector3.new(p39.X, 0, p39.Z) - Vector3.new(p38.X, 0, p38.Z)).Magnitude > 0.1 then
			v178.CFrame = CFrame.lookAt(p38, Vector3.new(p39.X, p38.Y, p39.Z))
		else
			v178.CFrame = CFrame.new(p38) * (v178.CFrame - v178.Position)
		end
	else
		v178.CFrame = CFrame.new(p38) * (v178.CFrame - v178.Position)
		pcall(function()
			v178.AssemblyLinearVelocity = Vector3.zero
			v178.AssemblyAngularVelocity = Vector3.zero
		end)

		return true
	end

	pcall(function()
		v178.AssemblyLinearVelocity = Vector3.zero
		v178.AssemblyAngularVelocity = Vector3.zero
	end)

	return true
end
t19.speed = function()
	return math.max(v47(t3.tpSpeed, 50) * t19.factor, 16)
end

do
	local function v179(p40)
		if type(p40) ~= "function" then
			return typeof(p40) == "Vector3" and p40 or nil
		end

		local ok, result = pcall(p40)
		local v182 = ok and typeof(result) == "Vector3"

		return v182 and result or nil
	end

	t19.ground = function(p41, p42)
		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude

		local filterDescendantsInstances = { workspace.CurrentCamera }

		for _, player in ipairs(Players:GetPlayers()) do
			if player.Character then
				table.insert(filterDescendantsInstances, player.Character)
			end
		end

		for _, v in ipairs({
			"Pickups",
			"Monster",
			"SellTentacle",
			"ScanFx",
			"AnomalyVisuals"
		}) do
			local v189 = workspace:FindFirstChild(v)

			if v189 then
				table.insert(filterDescendantsInstances, v189)
			end
		end

		raycastParams.FilterDescendantsInstances = filterDescendantsInstances

		local v190 = p41 + Vector3.new(0, 2, 0)
		local hit = workspace:Raycast(v190, Vector3.new(0, -(p42 or 15), 0), raycastParams)

		return hit and hit.Position or nil
	end
	t19.to = function(p43, p44, p45)
		local v192 = v59()
		local v193 = v179(p43)

		if not v192 or not v193 then
			return false
		end

		if not t19.ground(v193, 18) then
			t7.add("Skipped a spot with no floor under it", "nofloor")

			return false
		end

		local v194 = p44 or 3
		local Magnitude = (v192.Position - v193).Magnitude

		if Magnitude <= v194 then
			return true
		end

		if t14.attr("Hiding") then
			t12.fire("Hide", "Leave")
			task.wait(0.2)
		end

		t19.token += 1

		local token = t19.token

		t19.trips += 1

		if v31("instantTp") or Magnitude < 6 then
			t19.place(v193, p45)

			return true
		end

		t19.busy = true

		local now = os.clock()
		local v198 = now

		while t2.alive and t19.token == token and os.clock() - v198 < 25 do
			local v199 = v59()
			local v200 = v179(p43)

			if not v199 or not v200 or not t14.ok() then
				break
			end

			local now2 = os.clock()
			local v202 = t19.speed() * math.min(now2 - now, 0.1)

			now = now2

			local v203 = v200 - v199.Position

			t19.ghost()

			if not (v203.Magnitude <= math.max(v202, v194)) then
				t19.place(v199.Position + v203.Unit * v202, p45)
				RunService.Heartbeat:Wait()

				continue
			end

			t19.place(v200, p45)

			break
		end

		if t19.token == token then
			t19.busy = false

			if Magnitude > 20 then
				task.delay(0.45, function()
					local v204 = v59()
					local v205 = v179(p43)

					if not v204 or not v205 or t19.token ~= token then
						return
					end

					local Magnitude2 = (v204.Position - v205).Magnitude

					if math.max(v194 + 10, 14) < Magnitude2 then
						t19.pushbacks += 1
						t19.factor = math.max(t19.factor * 0.75, 0.3)
						t7.add("The game pulled me back, slowing down to " .. math.floor(t19.speed()) .. " speed", "pushback" .. t19.pushbacks)
					elseif t19.factor < 1 then
						t19.factor = math.min(t19.factor * 1.03, 1)
					end
				end)
			end
		end

		return t19.token == token
	end
end

t19.text = function()
	return "Moves: " .. t19.trips .. " | Pulled Back: " .. t19.pushbacks .. " | Speed: " .. math.floor(t19.speed()) .. (t19.factor < 1 and " (slowed down to stay safe)" or "")
end
t19.posOf = function(p46)
	if typeof(p46) ~= "Instance" then
		return nil
	end

	local ok, result = pcall(function()
		if p46:IsA("BasePart") then
			return p46.Position
		end

		if p46:IsA("Model") then
			return p46:GetPivot().Position
		end

		if p46:IsA("Attachment") then
			return p46.WorldPosition
		end

		local BasePart = p46:FindFirstChildWhichIsA("BasePart", true)

		return BasePart and BasePart.Position or nil
	end)
	local v210 = ok and result or nil

	return v210
end
t19.beside = function(p47, p48)
	local function v211()
		local v212 = t19.posOf(p47)
		local v213 = v59()

		if v212 then
			if v213 then
				local vector3 = Vector3.new(v213.Position.X - v212.X, 0, v213.Position.Z - v212.Z)
				local Unit = vector3.Magnitude > 0.5 and vector3.Unit or Vector3.new(1, 0, 0)

				return v212 + Unit * (p48 or 4) + Vector3.new(0, 1.5, 0)
			end
		end

		return nil
	end

	return v211
end
t19.dist = function(p49)
	local v216 = t19.posOf(p49)
	local v217 = v59()

	if v216 then
		if v217 then
			return (v216 - v217.Position).Magnitude
		end
	end

	return math.huge
end

local t20

t20 = {
	all = {},
	scanning = false,
	lastScan = 0,
	track = function(p50)
		if p50:IsA("ProximityPrompt") then
			t20.all[p50] = true
		end
	end
}
t20.scan = function()
	if t20.scanning then
		return
	end

	t20.scanning = true
	t20.lastScan = os.clock()
	task.spawn(function()
		local ok = pcall(function()
			for k in pairs(t20.all) do
				if not k.Parent then
					t20.all[k] = nil
				end
			end

			local descendants = workspace:GetDescendants()

			for i, descendant in ipairs(descendants) do
				if descendant:IsA("ProximityPrompt") then
					t20.all[descendant] = true
				end

				if i % 3000 == 0 then
					task.wait()
				end
			end
		end)

		t20.scanning = false

		if not ok then
			t20.lastScan = 0
		end
	end)
end

do
	t20.init = function()
		if not t20.ready then
			t20.ready = true
			v34(workspace.DescendantAdded, t20.track)
			t20.scan()

			return
		end

		if os.clock() - t20.lastScan > 8 then
			t20.scan()
		end
	end
end

t20.kind = function(p51)
	local attribute = p51:GetAttribute("Kind")

	return type(attribute) == "string" and attribute or nil
end
t20.list = function(p52)
	t20.init()

	local t21 = {}

	for k in pairs(t20.all) do
		if k.Parent and k:IsDescendantOf(workspace) and k.Enabled then
			local v227 = t20.kind(k)

			if v227 and p52[v227] then
				table.insert(t21, k)
			end
		end
	end

	local v228 = v59()

	if v228 then
		local t22 = {}

		for _, v in ipairs(t21) do
			local v232 = t19.posOf(v.Parent)

			t22[v] = v232 and (v232 - v228.Position).Magnitude or math.huge
		end

		table.sort(t21, function(p53, p54)
			return t22[p53] < t22[p54]
		end)
	end

	return t21
end
t20.fire = function(p55)
	if p55 then
		if p55:IsA("ProximityPrompt") then
			if type(fireproximityprompt) == "function" and pcall(fireproximityprompt, p55) then
				return true
			end

			return (pcall(function()
				p55:InputHoldBegin()
				task.wait((p55.HoldDuration or 0) + 0.1)
				p55:InputHoldEnd()
			end))
		end
	end

	return false
end
t20.use = function(p56, p57)
	if not p56 or not p56.Parent then
		return false
	end

	local MaxActivationDistance = p56.MaxActivationDistance > 0 and p56.MaxActivationDistance

	MaxActivationDistance = MaxActivationDistance or 8

	if MaxActivationDistance - 1.5 < t19.dist(p56.Parent) then
		if not p57 then
			return false
		end

		t19.to(t19.beside(p56.Parent, math.clamp(MaxActivationDistance * 0.45, 2.5, 4)), 2)

		if MaxActivationDistance + 2 < t19.dist(p56.Parent) then
			return false
		end
	end

	return t20.fire(p56)
end

local t23

t23 = {
	wsSaved = nil,
	jpSaved = nil,
	flyMover = nil,
	step = function()
		local v235 = v61()
		local v236 = v59()

		if v235 then
			if v31("wsOn") then
				t23.wsSaved = t23.wsSaved or v235.WalkSpeed
				v235.WalkSpeed = v47(t3.ws, 30)
			elseif t23.wsSaved then
				v235.WalkSpeed = t23.wsSaved
				t23.wsSaved = nil
			end

			if v31("jpOn") then
				if t23.jpSaved == nil then
					t23.jpSaved = {
						v235.UseJumpPower,
						v235.JumpPower
					}
				end

				v235.UseJumpPower = true
				v235.JumpPower = v47(t3.jp, 50)
			elseif t23.jpSaved then
				v235.UseJumpPower = t23.jpSaved[1]
				v235.JumpPower = t23.jpSaved[2]
				t23.jpSaved = nil
			end
		end

		if v31("fly") and v236 and v235 then
			local flyMover = t23.flyMover

			if not flyMover or flyMover.Parent ~= v236 then
				local BodyVelocity = Instance.new("BodyVelocity")

				BodyVelocity.Name = "NEOXFly"
				BodyVelocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)
				BodyVelocity.Velocity = Vector3.zero
				BodyVelocity.Parent = v236
				t23.flyMover = BodyVelocity
			end

			v235.PlatformStand = true
		elseif t23.flyMover then
			pcall(function()
				t23.flyMover:Destroy()
			end)
			t23.flyMover = nil

			if v235 then
				v235.PlatformStand = false
			end
		end
	end,
	flyFrame = function()
		local flyMover = t23.flyMover

		if v31("fly") then
			if flyMover and flyMover.Parent then
				local CurrentCamera = workspace.CurrentCamera
				local v241 = v61()
				local vector3 = Vector3.zero

				if v241 and v241.MoveDirection.Magnitude > 0 then
					local LookVector = CurrentCamera.CFrame.LookVector
					local MoveDirection = v241.MoveDirection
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

				flyMover.Velocity = vector3.Magnitude > 0 and vector3.Unit * v47(t3.flySpeed, 60) or Vector3.zero

				return
			end
		end
	end
}

do
	t23.noclipFrame = function()
		if v31("noclip") or v31("fly") then
			t19.ghost()
		end
	end
end

t23.jump = function()
	if v31("infJump") then
		local v246 = v61()

		if v246 then
			v246:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end
end
t23.speedFrame = function()
	local v247 = v61()

	if not v247 then
		return
	end

	if v31("wsOn") then
		v247.WalkSpeed = v47(t3.ws, 20)
	end

	if v31("jpOn") or v31("infJump") then
		v247.UseJumpPower = true
		v247.JumpPower = v47(t3.jp, 40)
	end
end

local t24 = {}
local t25 = {}
local t26 = {}
local t27 = {}
local t28 = {
	autoLoot = true,
	autoQuota = true,
	boardLift = true,
	autoVote = true,
	autoGens = true,
	perfectChecks = true,
	autoEscape = true,
	autoLobby = true,
	freeRevive = true,
	autoLucky = true,
	autoGifts = true,
	fleeSafe = true,
	autoFlare = true,
	autoMedkit = true,
	autoShoot = true,
	shootEye = true,
	autoLife = true,
	antiAfk = true,
	autoReconnect = true
}

local function v253(p58)
	return t3[p58] == true or t3.fullFarm == true and t28[p58] == true
end

local t29

t29 = {
	owner = nil,
	untilT = 0,
	tool = false,
	note = "Idle",
	claim = function(p59, p60, p61)
		if t29.owner and t29.owner ~= p59 then
			if os.clock() < t29.untilT then
				return false
			end
		end

		local now = os.clock()
		local v256 = p60 or 6

		t29.owner = p59
		t29.untilT = now + v256
		t29.tool = p61 == true

		return true
	end
}
t29.force = function(p62, p63, p64)
	t19.stop()

	local untilT = os.clock() + (p63 or 6)
	local note = p64 or t29.note

	t29.owner = p62
	t29.untilT = untilT
	t29.tool = true
	t29.note = note
end
t29.free = function(p65)
	if t29.owner == p65 then
		t29.owner = nil
		t29.tool = false
	end
end
t29.busy = function(p66)
	return t29.owner ~= nil and t29.owner ~= p66 and os.clock() < t29.untilT
end
t29.toolBusy = function()
	return t29.owner ~= nil and t29.tool and os.clock() < t29.untilT
end

local t30

do
	local KitValue = v108("Floors.KitValue", {
		Medkit = 25,
		Flare = 15,
		Polaroid = 35
	})
	local RARITY = type(Scrap.RARITY) == "table" and Scrap.RARITY or {
		Golden = {
			Mult = 3
		},
		Rainbow = {
			Mult = 8
		}
	}

	t30 = {
		note = "Off",
		wait = {},
		sizes = {},
		lastTry = nil,
		slotMsg = 0,
		key = function(p67, p68)
			local v262 = p68

			if v262 then
				v262 = tostring(p68.ObjectText or "")
			end

			v262 = v262 or ""

			return v262 ~= "" and v262 or p67 and p67.Name or "?"
		end,
		size = function(p69, p70)
			local v263 = p69 and tonumber(p69:GetAttribute("Slots"))

			if v263 then
				return math.clamp(v263, 1, 3)
			end

			return t30.sizes[t30.key(p69, p70)] or 1
		end,
		cleanWait = function()
			local now = os.clock()

			for k, v in pairs(t30.wait) do
				if not (v < now) then
					if k.Parent then
						continue
					end
				end

				t30.wait[k] = nil
			end
		end
	}
	task.spawn(function()
		local Toast = t12.remote("Toast")

		if Toast then
			if Toast:IsA("RemoteEvent") then
				v34(Toast.OnClientEvent, function(p71)
					if type(p71) ~= "string" then
						return
					end

					local v268 = tonumber(p71:lower():match("needs (%d+) free slot"))

					if v268 and t30.lastTry then
						t30.sizes[t30.lastTry] = math.clamp(v268, 1, 3)
						t30.slotMsg = os.clock()
					end
				end)

				return
			end
		end
	end)
	t30.weight = function(p72)
		local v269 = tonumber(p72:GetAttribute("Weight"))

		if v269 then
			return v269
		end

		local v270 = (type(Scrap.Defs) == "table" and Scrap.Defs or {})[p72.Name]

		return v270 and v47(v270.Weight, 1) or 1
	end
	t30.estimate = function(p73, p74)
		local v271 = tonumber(p73:GetAttribute("Value"))
		local Name = p73.Name

		if v271 and v271 > 0 then
			return v271, KitValue[Name] ~= nil
		end

		if KitValue[Name] then
			return v47(KitValue[Name], 15), true
		end

		local Defs = type(Scrap.Defs) == "table" and Scrap.Defs
		local v274 = (Defs or {})[Name]
		local v275 = v274 and (v47(v274.Min, 5) + v47(v274.Max, 10)) / 2 or 10
		local v276 = tostring(p74.ObjectText or "")
		local n4 = 1

		for k, v in pairs(RARITY) do
			if type(v) == "table" and v276:find(k, 1, true) then
				n4 = math.max(n4, v47(v.Mult, 1))
			end
		end

		return v275 * n4, false
	end
end

t30.banked = function(p75)
	local v280 = t13.liftFloor()

	if v280 then
		local v281 = v280.CFrame:PointToObjectSpace(p75)

		if math.abs(v281.X) <= v280.Size.X / 2 + 2 then
			if math.abs(v281.Z) <= v280.Size.Z / 2 + 2 and v281.Y > -3 and v281.Y < 14 then
				return true
			end
		end
	end

	local counter = t13.sellFloor() and t27 and t27.counter and t27.counter() or nil

	if counter then
		if (p75 - counter.Position).Magnitude < 14 then
			return true
		end
	end

	return false
end

do
	t30.list = function()
		t20.init()

		local t31 = {}
		local v284 = v59()

		for k in pairs(t20.all) do
			if k.Name == "PickUp" and k.Parent and k.Enabled and k:IsDescendantOf(workspace) then
				local Model = k:FindFirstAncestorWhichIsA("Model")

				if Model and Model ~= workspace and not Players:GetPlayerFromCharacter(Model) then
					if not v58() or not Model:IsDescendantOf(v58()) then
						local v287, v288 = t30.estimate(Model, k)
						local v289 = t19.posOf(k.Parent)

						if v289 and not t30.banked(v289) and t19.ground(v289, 12) then
							table.insert(t31, {
								prompt = k,
								model = Model,
								value = v287,
								kit = v288,
								pos = v289,
								dist = v284 and (v289 - v284.Position).Magnitude or 0,
								name = tostring(k.ObjectText ~= "" and k.ObjectText or Model.Name),
								size = t30.size(Model, k)
							})
						end
					end
				end
			end
		end

		return t31
	end
end

t30.best = function()
	local v290
	local v291
	local v292 = t18.root()
	local info = {
		total = 0,
		kits = 0,
		cheap = 0,
		cooling = 0,
		monster = 0,
		big = 0
	}
	local v294 = t14.free()

	t30.cleanWait()

	for _, v in ipairs(t30.list()) do
		info.total += 1

		local v297 = v47(t3.maxWeight, 0)
		local kit = v.kit and v253("lootKits") or not v.kit and v.value >= v47(t3.lootMin, 0) and (v297 <= 0 or t30.weight(v.model) <= v297)
		local v299 = t30.wait[v.prompt] and os.clock() < t30.wait[v.prompt]
		local v300 = v292 and t18.active() and t18.chasing() and (v292.Position - v.pos).Magnitude < 25

		if kit then
			if v294 < v.size then
				info.big += 1
			elseif v299 then
				info.cooling += 1
			elseif v300 then
				info.monster += 1
			else
				local v301

				if t3.lootOrder == "Highest Value First" then
					v301 = v.value - v.dist * 0.001
				elseif t3.lootOrder == "Nearest First" then
					v301 = -v.dist
				else
					v301 = v.value / (1 + v.dist / 120)
				end

				if not v291 or v291 < v301 then
					v290 = v
					v291 = v301
				end
			end
		elseif v.kit then
			info.kits += 1
		else
			info.cheap += 1
		end
	end

	t30.info = info

	return v290
end

do
	t30.why = function()
		local info = t30.info or {}
		local v303 = v47(info.total, 0)

		if v303 ~= 0 then
			return "Found " .. v303 .. " loot but skipped them: " .. v47(info.kits, 0) .. " kits (turn on the kits toggle), " .. v47(info.cheap, 0) .. " below your minimum value or too heavy, " .. v47(info.cooling, 0) .. " retrying soon, " .. v47(info.monster, 0) .. " near the monster, " .. v47(info.big, 0) .. " too big for the free slots"
		end

		local n5 = 0

		for _ in pairs(t20.all) do
			n5 += 1
		end

		return "No loot found on this floor (checked " .. n5 .. " prompts)"
	end
end

t30.selfCheck = function()
	local t32 = {}

	table.insert(t32, "Lobby: " .. tostring(t13.lobby()))
	table.insert(t32, "Phase: " .. tostring(t13.phase()) .. " | My State: " .. tostring(t14.state()))
	table.insert(t32, "Character Ready: " .. tostring(v63()) .. " | Hiding: " .. tostring(t14.attr("Hiding")))
	table.insert(t32, "Bag: " .. t14.used() .. "/" .. t14.slots() .. " | Loot In Bag: " .. #t14.loot())

	local n6 = 0

	for _ in pairs(t20.all) do
		n6 += 1
	end

	table.insert(t32, "Prompts Tracked: " .. n6 .. " | Loot Found: " .. #t30.list())
	table.insert(t32, "fireproximityprompt: " .. tostring(type(fireproximityprompt) == "function"))
	table.insert(t32, "Lift Floor: " .. tostring(t13.liftFloor() ~= nil) .. " | Lift Leaves In: " .. tostring(t13.liftLeaves()))
	table.insert(t32, "Monster: " .. t18.text())
	table.insert(t32, "Farm: " .. tostring(t30.note))

	return table.concat(t32, "\n")
end
t30.pick = function(p76)
	local v309 = #t14.tools()
	local MaxActivationDistance = p76.prompt.MaxActivationDistance > 0 and p76.prompt.MaxActivationDistance or 7

	if MaxActivationDistance - 1.5 < (p76.pos - (v59() and v59().Position or p76.pos)).Magnitude then
		t19.to(t19.beside(p76.prompt.Parent, math.min(3, MaxActivationDistance * 0.4)), 1.5)
		t30.lastTry = t30.key(p76.model, p76.prompt)

		local now = os.clock()

		t20.fire(p76.prompt)

		local now2 = os.clock()

		while os.clock() - now2 < 0.8 and v309 >= #t14.tools() and p76.prompt.Parent do
			task.wait(0.05)
		end

		if not (v309 < #t14.tools()) and p76.prompt.Parent then
			if now <= t30.slotMsg then
				t30.note = p76.name .. " needs " .. tostring(t30.sizes[t30.lastTry]) .. " free slots, skipping it for now"
				t30.wait[p76.prompt] = os.clock() + 2
			else
				t30.wait[p76.prompt] = os.clock() + 6
			end

			return false
		end
	else
		t30.lastTry = t30.key(p76.model, p76.prompt)

		local now = os.clock()

		t20.fire(p76.prompt)

		local now2 = os.clock()

		while os.clock() - now2 < 0.8 and v309 >= #t14.tools() and p76.prompt.Parent do
			task.wait(0.05)
		end

		if not (v309 < #t14.tools()) and p76.prompt.Parent then
			if not (now <= t30.slotMsg) then
				t30.wait[p76.prompt] = os.clock() + 6

				return false
			end

			t30.note = p76.name .. " needs " .. tostring(t30.sizes[t30.lastTry]) .. " free slots, skipping it for now"
			t30.wait[p76.prompt] = os.clock() + 2

			return false
		end
	end

	t2.picked += 1
	t7.add("Picked up " .. p76.name, "pick" .. t2.picked)

	return true
end

local t33

do
	t33 = {
		note = "Off",
		lastFloor = nil,
		inside = function()
			local v316 = t13.liftFloor()
			local v317 = v59()

			if v316 then
				if v317 then
					local v318 = v316.CFrame:PointToObjectSpace(v317.Position)

					return math.abs(v318.X) <= v316.Size.X / 2 + 0.5 and math.abs(v318.Z) <= v316.Size.Z / 2 + 0.5 and v318.Y > -2 and v318.Y < 12
				end
			end

			return false
		end,
		spot = function(p77)
			local v319 = t13.liftFloor()

			if not v319 then
				return nil
			end

			local vector3 = p77 or Vector3.zero

			return v319.CFrame:PointToWorldSpace(Vector3.new(vector3.X, v319.Size.Y / 2 + 3, vector3.Z))
		end,
		enter = function()
			if t13.attr("LiftState") == "Moving" and not t33.inside() then
				return false
			end

			local v321 = t33.spot(Vector3.new(math.random(-15, 15) / 10, 0, math.random(-15, 15) / 10))

			if not v321 then
				return false
			end

			if not t33.inside() then
				t19.to(v321, 1.5)
			end

			return t33.inside()
		end
	}
end

do
	local function prompt(p78)
		local v323 = t13.lift()
		local v324 = v323 and v323:FindFirstChild(p78)

		return v324 and v324:FindFirstChildWhichIsA("ProximityPrompt", true) or nil
	end

	t33.prompt = prompt
end

t27.counter = function()
	local v325 = t13.map()
	local CounterZone = v325 and v325:FindFirstChild("CounterZone", true)

	return CounterZone and CounterZone:IsA("BasePart") and CounterZone or nil
end

do
	t27.spot = function()
		local v327 = t27.counter()

		if not v327 then
			return nil
		end

		local v328 = t13.map()
		local Mouth = v328 and v328:FindFirstChild("Mouth", true)
		local LookVector = v327.CFrame.LookVector

		if Mouth then
			if Mouth:IsA("BasePart") then
				local v331 = v327.Position - Mouth.Position
				local vector3 = Vector3.new(v331.X, 0, v331.Z)

				if vector3.Magnitude > 0.5 then
					LookVector = vector3.Unit
				end
			end
		end

		return v327.Position + LookVector * (v327.Size.Z / 2 + 2.5) + Vector3.new(0, 2.5, 0), v327
	end
end

t30.dropAll = function(p79, p80)
	local v333 = t14.loot()

	if #v333 == 0 then
		return 0
	end

	local n7 = 0
	local n8 = 0
	local v336, v337, v338 = ipairs(v333)
	local v339 = geniter(v336, v337, v338)
	local exitTo
	local v341, v342

	while true do
		local v343 = table.pack(v339())
		local ok = not v343[1]

		if not ok then
			v341 = v343[3]
			ok = not t2.alive
		end

		if ok or not t14.ok() then
			exitTo = 1

			break
		end

		v342 = v47(v341:GetAttribute("Value"), 0)

		if not t14.equip(v341) then
			task.wait(0.15)

			continue
		end

		local v345 = v59()

		t12.fire("Drop", p79 and CFrame.new(p79) or v345 and v345.CFrame * CFrame.new(0, -1, -2))

		local now = os.clock()

		while os.clock() - now < 1 and v341.Parent do
			if v341.Parent == v58() then
				task.wait(0.05)

				continue
			elseif v341.Parent == LocalPlayer:FindFirstChildOfClass("Backpack") then
				task.wait(0.05)

				continue
			end

			break
		end

		if v341.Parent == v58() or v341.Parent == LocalPlayer:FindFirstChildOfClass("Backpack") then
			task.wait(0.15)

			continue
		end

		break
	end

	if exitTo == 1 then
		if n7 > 0 then
			t7.add(p80 .. " " .. n7 .. " item(s) worth $" .. math.floor(n8), p80 .. os.clock())
		end
	else
		n7 += 1
		n8 += v342

		local v347

		while true do
			task.wait(0.15)

			local v348 = table.pack(v339())
			local ok3 = not v348[1]

			if not ok3 then
				v347 = v348[3]
				ok3 = not t2.alive or not t14.ok()
			end

			if ok3 then
				break
			end

			local v350 = v47(v347:GetAttribute("Value"), 0)

			if t14.equip(v347) then
				local v351 = v59()

				t12.fire("Drop", p79 and CFrame.new(p79) or v351 and v351.CFrame * CFrame.new(0, -1, -2))

				local now = os.clock()

				while os.clock() - now < 1 and v347.Parent and (v347.Parent == v58() or v347.Parent == LocalPlayer:FindFirstChildOfClass("Backpack")) do
					task.wait(0.05)
				end

				if v347.Parent ~= v58() and v347.Parent ~= LocalPlayer:FindFirstChildOfClass("Backpack") then
					n7 += 1
					n8 += v350
				end
			end
		end

		if n7 > 0 then
			t7.add(p80 .. " " .. n7 .. " item(s) worth $" .. math.floor(n8), p80 .. os.clock())
		end
	end

	return n7, n8
end
t30.deposit = function()
	if t13.sellFloor() and v253("autoSell") then
		local v353, v354 = t27.spot()

		if v353 then
			t30.note = "Selling loot at the counter"
			t19.to(v353, 1.5, v354.Position)

			local v355, v356 = t30.dropAll(v354.Position + Vector3.new(0, v354.Size.Y / 2 + 1, 0), "Sold")

			t2.sold += v355
			t2.depositValue += v356

			return v355 > 0
		end
	end

	if not t13.liftFloor() then
		t30.note = "No lift on this floor"

		return false
	end

	t30.note = "Dropping loot in the lift"

	if not t33.enter() then
		t30.note = "Could not get into the lift"

		return false
	end

	local v357, v358 = t30.dropAll(nil, "Dropped in the lift")

	t2.deposited += v357
	t2.depositValue += v358

	return v357 > 0
end

local t34

t34 = {
	ready = function()
		return not t13.lobby() and t14.ok() and t13.phase() ~= "Ended" and not t14.attr("Hiding")
	end,
	step = function()
		if not (v253("autoLoot") or v253("autoDeposit")) then
			t30.note = "Off"

			return
		end

		if not t34.ready() then
			if t13.lobby() then
				t30.note = "In the lobby, waiting for a round"
			elseif not v63() then
				t30.note = "Waiting for my character"
			elseif t14.state() ~= "Alive" then
				t30.note = "Waiting, my state is " .. tostring(t14.state())
			elseif t14.attr("Hiding") then
				t30.note = "Waiting, I am hiding"
			else
				t30.note = "Waiting, round phase is " .. tostring(t13.phase())
			end

			return
		end

		if t13.attr("LiftState") == "Moving" then
			t30.note = "Riding the lift"

			return
		end

		local v360, v361

		if not t13.leaving() then
			if t18.danger() and (v253("fleeSafe") or v253("autoHide")) then
				t30.note = "Hiding from the monster"

				return
			end

			v360 = t14.free()

			if v253("autoDeposit") then
				if #t14.loot() > 0 then
					if not t29.claim("deposit", 15, true) then
						return
					end

					t29.note = "dropping loot in the lift"
					t30.deposit()
					t29.free("deposit")

					return
				end
			end

			v361 = v253("autoLoot") and v360 > 0 and t30.best() or nil

			if v361 then
				if not t29.claim("loot", 8) then
					return
				end

				t29.note = "picking up loot"
				t30.note = "Grabbing " .. v361.name .. " (~$" .. math.floor(v361.value) .. ")"
				t30.pick(v361)
				t29.free("loot")

				return
			end

			if v253("autoLoot") then
				if #t14.loot() > 0 then
					if not t29.claim("deposit", 15, true) then
						return
					end

					t29.note = "dropping loot in the lift"
					t30.deposit()
					t29.free("deposit")

					return
				end
			end

			if v360 <= 0 then
				t30.note = "Bag is full of items that are not loot (medkits, flares and so on)"
			else
				local note = v253("autoLoot") and t30.why() or "Turn on Auto Collect Loot"

				t30.note = note
			end

			return
		end

		if not v253("boardLift") then
			if not v253("autoQuota") then
				if t18.danger() and (v253("fleeSafe") or v253("autoHide")) then
					t30.note = "Hiding from the monster"

					return
				end

				v360 = t14.free()

				if v253("autoDeposit") then
					if #t14.loot() > 0 then
						if not t29.claim("deposit", 15, true) then
							return
						end

						t29.note = "dropping loot in the lift"
						t30.deposit()
						t29.free("deposit")

						return
					end
				end

				v361 = v253("autoLoot") and v360 > 0 and t30.best() or nil

				if v361 then
					if not t29.claim("loot", 8) then
						return
					end

					t29.note = "picking up loot"
					t30.note = "Grabbing " .. v361.name .. " (~$" .. math.floor(v361.value) .. ")"
					t30.pick(v361)
					t29.free("loot")

					return
				end

				if v253("autoLoot") then
					if #t14.loot() > 0 then
						if not t29.claim("deposit", 15, true) then
							return
						end

						t29.note = "dropping loot in the lift"
						t30.deposit()
						t29.free("deposit")

						return
					end
				end

				if v360 <= 0 then
					t30.note = "Bag is full of items that are not loot (medkits, flares and so on)"
				else
					t30.note = v253("autoLoot") and t30.why() or "Turn on Auto Collect Loot"
				end

				return
			end
		end

		if not t33.inside() then
			t29.force("lift", 6, "getting in the lift")
			t33.enter()
			t29.free("lift")
		end

		t30.note = "Lift is leaving, staying inside"
	end
}

do
	t33.step = function()
		local v363 = t13.floor()

		if t33.lastFloor and t33.lastFloor < v363 then
			t2.floorsDown += v363 - t33.lastFloor

			if t2.bestFloor < v363 then
				t2.bestFloor = v363

				if v31("hookFloor") then
					task.spawn(t24.send, "Reached Floor " .. v363, "**Player:** " .. tostring(LocalPlayer.DisplayName) .. "\n" .. t26.text():gsub("([^\n|]+): ", "**%1:** "), 3900150, false)
				end
			end
		end

		t33.lastFloor = v363

		if t13.lobby() or not t14.ok() then
			t33.note = t13.lobby() and "Lobby" or "Waiting"

			return
		end

		if v253("autoVote") and t13.attr("VoteGoing") and not t14.attr("Voted") and not v44("vote", 3) then
			t12.fire("Vote", true)
			t7.add("Voted yes", "vote" .. os.clock())
		end

		if t13.attr("LiftState") == "Moving" then
			t33.note = "Riding the lift"

			return
		end

		if t13.leaving() then
			local v364 = t13.liftLeaves()

			t33.note = "Lift leaves in " .. (v364 and math.max(math.ceil(v47(v364)), 0) or "?") .. "s" .. (t33.inside() and " (I am inside)" or "")

			if (v253("boardLift") or v253("autoQuota")) and not t33.inside() then
				t29.force("lift", 6, "getting in the lift")
				t33.enter()
				t29.free("lift")
			end

			return
		end

		local v365, v366 = t13.quota()

		if v253("autoQuota") and v365 > 0 and v365 <= v366 and not v44("quota", 3) then
			local Down = t33.prompt("Down")

			if Down and Down.Enabled then
				t29.force("quota", 10, "sending the lift down")
				t33.note = "Quota met, sending the lift down"
				t33.enter()

				local MaxActivationDistance = Down.MaxActivationDistance > 0 and Down.MaxActivationDistance or 6
				local v369 = t19.posOf(Down.Parent)
				local v370 = t33.spot()

				if v369 and v370 and MaxActivationDistance - 1.5 < t19.dist(Down.Parent) then
					local vector3 = Vector3.new(v370.X - v369.X, 0, v370.Z - v369.Z)
					local Unit = vector3.Magnitude > 0.1 and vector3.Unit

					Unit = Unit or Vector3.zero
					t19.to(Vector3.new(v369.X, v370.Y, v369.Z) + Unit * 2.5, 1, v369)
				end

				t20.fire(Down)
				task.wait(1.3)
				t7.add("Quota met ($" .. math.floor(v366) .. "/$" .. math.floor(v365) .. "), pressed Fill Quota", "quota" .. v363)

				if not t33.inside() then
					t33.enter()
				end

				t29.free("quota")

				return
			end

			if Down and not v44("quotawhy", 10) then
				t33.note = "Quota met but the Fill Quota button is not ready yet"
			end
		end

		if v253("autoSellFloor") and not t13.sellFloor() and #t14.loot() > 0 and (not (v365 > 0) or not (v365 <= v366)) and not v44("sellfloor", 6) then
			local Up = t33.prompt("Up")

			if Up and Up.Enabled and t29.claim("sellfloor", 8) then
				t29.note = "going to the sell floor"
				t33.note = "Taking the lift up to sell"
				t33.enter()
				t20.use(Up, true)
				t7.add("Took the lift up to the sell floor", "sellfloor" .. os.clock())
				t29.free("sellfloor")

				return
			end
		end

		if v365 > 0 then
			t33.note = "Lift has $" .. math.floor(v366) .. " of $" .. math.floor(v365) .. (v366 >= v365 and " (quota met)" or "")
		else
			t33.note = t13.sellFloor() and "On the sell floor" or "Waiting for the lift"
		end
	end
end

local t35 = {
	note = "Off",
	hooked = false,
	list = function()
		local v375 = t13.map()
		local Generators = v375 and v375:FindFirstChild("Generators")
		local t36 = {}

		if Generators then
			for _, child in ipairs(Generators:GetChildren()) do
				if child:IsA("Model") then
					table.insert(t36, child)
				end
			end
		end

		return t36
	end
}

do
	t35.hook = function()
		if t35.hooked then
			return
		end

		local GenCheck = t12.remote("GenCheck")

		if not GenCheck then
			return
		end

		t35.hooked = true
		v34(GenCheck.OnClientEvent, function(p81, p82, p83, p84, p85, p86)
			if not (p81 == "Check" and (v253("perfectChecks") or v253("autoGens"))) then
				return
			end

			local v381 = math.max(v47(p84, 1), 0.05)

			task.delay(math.max(0.6 + (v47(p85, 0) + v47(p86, 0) / 2) / v381, 0.62), function()
				if t2.alive then
					t12.fire("GenCheck", p83, true)
					t2.checks += 1
				end
			end)
		end)
	end
end

do
	t35.step = function()
		t35.hook()

		if not v253("autoGens") then
			t35.note = "Off"

			return
		end

		if not t34.ready() then
			return
		end

		local v382 = t35.list()

		if #v382 == 0 then
			t35.note = "No generators on this map"

			return
		end

		local n9 = 0
		local v384
		local v385

		for _, v in ipairs(v382) do
			if v:GetAttribute("Running") then
				n9 += 1
			else
				local v388 = t19.dist(v)
				local v389 = t19.posOf(v)
				local v390 = t18.root()

				if not (v390 and t18.active() and v389 and (v390.Position - v389).Magnitude < 25 or not (not v385 or not not (v388 < v385))) then
					v384 = v
					v385 = v388
				end
			end
		end

		if not v384 then
			t35.note = n9 .. "/" .. #v382 .. " generators running"

			return
		end

		if t18.danger() then
			t35.note = "Monster nearby, waiting"

			return
		end

		if not t29.claim("gen", 4) then
			return
		end

		t29.note = "repairing a generator"
		t35.note = "Repairing a generator (" .. math.floor(v47(v384:GetAttribute("Progress"), 0) * 100) .. "%)"

		if t19.dist(v384) > 6 then
			t19.to(t19.beside(v384, 4), 2, t19.posOf(v384))
		end

		if v384:GetAttribute("Running") and not v44("gen:" .. v384:GetFullName(), 9999) then
			t2.gens += 1
			t7.add("Generator running", "gen" .. t2.gens)
		end

		t29.free("gen")
	end
end

local t37

t37 = {
	note = "Off",
	door = function()
		local v392 = t13.map()
		local Exit = v392 and v392:FindFirstChild("Exit")

		if not Exit then
			return nil
		end

		local DoorL = Exit:FindFirstChild("DoorL")
		local DoorR = Exit:FindFirstChild("DoorR")
		local v396

		if DoorL and DoorR then
			v396 = (DoorL.Position + DoorR.Position) / 2
		else
			v396 = t19.posOf(Exit)
		end

		local Sign = Exit:FindFirstChild("Sign")
		local LookVector = Sign and Sign:IsA("BasePart") and Sign.CFrame.LookVector or Vector3.new(0, 0, 1)
		local vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)

		return v396, vector3.Magnitude > 0.1 and vector3.Unit or Vector3.new(0, 0, 1)
	end,
	step = function()
		if not v253("autoEscape") then
			t37.note = "Off"

			return
		end

		if not t14.ok() then
			return
		end

		if not (t13.phase() == "Escape" and t13.attr("DoorOpen")) then
			t37.note = "Waiting for the exit to open"

			return
		end

		local v400, v401 = t37.door()

		if v400 then
			if not v44("escape", 4) then
				t29.force("escape", 8, "escaping")
				t37.note = "Running out the exit"

				local vector3 = Vector3.new(v400.X, v400.Y, v400.Z)

				for _, v in ipairs({
					0,
					8,
					-8,
					14,
					-14
				}) do
					if t14.state() ~= "Alive" then
						break
					end

					t19.to(vector3 + v401 * v, 2)
					task.wait(0.6)
				end

				if t14.state() == "Escaped" then
					t2.escapes += 1
					t7.add("Escaped!", "esc" .. t2.escapes)
				end

				t29.free("escape")

				return
			end
		end
	end
}

local t38

t38 = {
	note = "Off",
	endedAt = nil,
	phase = nil,
	step = function()
		local v406 = t13.phase()
		local roundEnd, v408, v409, note, fire, v412

		if v406 == t38.phase then
			if not t13.lobby() then
				roundEnd = t3.roundEnd or t3.fullFarm and "Play Again" or nil

				if v406 ~= "Ended" then
					local note2 = roundEnd and "Will " .. roundEnd:lower() .. " when the round ends" or "Off"

					t38.note = note2

					return
				end

				if not roundEnd then
					t38.note = "Round over"

					return
				end

				v408 = v47(t3.endDelay, 4)

				local now = os.clock()
				local endedAt = t38.endedAt or os.clock()

				v409 = v408 - (now - endedAt)

				if v409 > 0 then
					t38.note = roundEnd .. " in " .. math.ceil(v409) .. "s"

					return
				end

				if v44("roundend", 8) then
					return
				end

				note = roundEnd == "Play Again" and "Voting to play again" or "Going back to the lobby"
				t38.note = note
				fire = t12.fire
				v412 = roundEnd == "Play Again" and "PlayAgain" or "BackToLobby"
				fire(v412)

				return
			end
		else
			local ok = v406 ~= "Ended"

			if not ok then
				t2.rounds += 1
				t38.endedAt = os.clock()
				t7.add("Round over on floor " .. t13.floor(), "round" .. t2.rounds)
				ok = not v31("hookRound")
			end

			if ok then
				t38.phase = v406

				if not t13.lobby() then
					roundEnd = t3.roundEnd or t3.fullFarm and "Play Again" or nil

					if v406 ~= "Ended" then
						t38.note = roundEnd and "Will " .. roundEnd:lower() .. " when the round ends" or "Off"

						return
					end

					if not roundEnd then
						t38.note = "Round over"

						return
					end

					v408 = v47(t3.endDelay, 4)
					v409 = v408 - (os.clock() - (t38.endedAt or os.clock()))

					if v409 > 0 then
						t38.note = roundEnd .. " in " .. math.ceil(v409) .. "s"

						return
					end

					if v44("roundend", 8) then
						return
					end

					note = roundEnd == "Play Again" and "Voting to play again" or "Going back to the lobby"
					t38.note = note
					fire = t12.fire
					v412 = roundEnd == "Play Again" and "PlayAgain" or "BackToLobby"
					fire(v412)

					return
				end
			else
				task.spawn(t24.send, "Round Finished", "**Player:** " .. tostring(LocalPlayer.DisplayName) .. "\n**Floor:** " .. t13.floor() .. "\n**Result:** " .. tostring(t14.state()) .. "\n" .. t26.text():gsub("([^\n|]+): ", "**%1:** "), 16096779, false)
				t38.phase = v406

				if not t13.lobby() then
					roundEnd = t3.roundEnd or t3.fullFarm and "Play Again" or nil

					if not roundEnd then
						t38.note = "Round over"

						return
					end

					v409 = v47(t3.endDelay, 4) - (os.clock() - (t38.endedAt or os.clock()))

					if v409 > 0 then
						t38.note = roundEnd .. " in " .. math.ceil(v409) .. "s"

						return
					end

					if v44("roundend", 8) then
						return
					end

					t38.note = roundEnd == "Play Again" and "Voting to play again" or "Going back to the lobby"
					t12.fire(roundEnd == "Play Again" and "PlayAgain" or "BackToLobby")

					return
				end
			end
		end

		t38.lobbyStep()
	end
}

do
	t38.myPad = function()
		local Lobby = workspace:FindFirstChild("Lobby")
		local Pads = Lobby and Lobby:FindFirstChild("Pads")

		if not Pads then
			return nil, nil
		end

		local v419 = tostring(LocalPlayer.UserId)
		local v420

		for _, child in ipairs(Pads:GetChildren()) do
			local tostring_ = tostring
			local attribute = child:GetAttribute("Members") or ""

			for match in tostring_(attribute):gmatch("%d+") do
				if match == v419 then
					return child, nil
				end
			end

			if not v420 then
				if (child:GetAttribute("State") or "Empty") == "Empty" then
					v420 = child
				end
			end
		end

		return nil, v420
	end
end

t38.lobbyStep = function()
	if not v253("autoLobby") then
		t38.note = "Off"

		return
	end

	local v426, v427 = t38.myPad()

	if not v426 then
		if not v427 or v44("joinpad", 4) then
			t38.note = "Looking for an empty party pad"
		else
			t38.note = "Stepping on an empty party pad"

			local v428 = t19.posOf(v427)

			if v428 then
				t19.to(v428 + Vector3.new(0, 3, 0), 1.5)
			end
		end

		return
	end

	local attribute = v426:GetAttribute("Index")
	local attribute2 = v426:GetAttribute("State")
	local v431 = v426:GetAttribute("Leader") == LocalPlayer.UserId

	if v431 and t3.runMode and v426:GetAttribute("Mode") ~= t3.runMode and not v44("padmode", 3) then
		t12.fire("Pad", "Mode", attribute, t3.runMode)
	end

	t38.note = "On party pad " .. tostring(attribute) .. " (" .. tostring(attribute2) .. ")"

	if v431 and attribute2 == "Picking" and not v44("padpick", 3) then
		t12.fire("Pad", "Pick", attribute, 1)
	elseif v431 and attribute2 == "Filling" and not v44("padstart", 3) then
		t12.fire("Pad", "Start", attribute, nil)
		t7.add("Started a solo run", "padstart" .. os.clock())
	end
end

local t39 = {
	note = "Off"
}

t39.step = function()
	if not v253("freeRevive") then
		return
	end

	local v433 = v47(t14.attr("ReviveUntil"), 0)

	if v65() < v433 and t14.state() ~= "Alive" then
		if not v44("revive", 5) then
			t12.fire("Revive", "Token")
			t39.note = "Tried a free revive"
		end
	end

	if t14.state() == "Alive" and t39.wasDead then
		t2.revives += 1
	end

	t39.wasDead = t14.state() ~= "Alive"
end

local t40

t40 = {
	note = "Off",
	step = function()
		if not t34.ready() or t18.danger() then
			return
		end

		t20.init()

		for k in pairs(t20.all) do
			if not k.Parent or not k.Enabled or not k:IsDescendantOf(workspace) then
				continue
			end

			local s1
			local ok = not (k.Name == "Open" and v253("autoLucky"))

			if not ok then
				ok = not tostring(k.ActionText):upper():find("FREE")
			end

			if ok then
				if k.Name == "OpenGift" and v253("autoGifts") then
					s1 = "gift"
				end
			else
				s1 = "lucky"
			end

			if not s1 or v44("extra:" .. k:GetFullName(), 8) then
				continue
			end

			if not t29.claim("extra", 8) then
				return
			end

			t29.note = s1 == "lucky" and "opening a lucky block" or "opening a gift"

			local note = s1 == "lucky" and "Opening a free lucky block"

			t40.note = note or "Opening a gift"

			if t20.use(k, true) then
				if s1 == "lucky" then
					t2.lucky += 1
				else
					t2.gifts += 1
				end

				t7.add(t40.note, s1 .. os.clock())
			end

			t29.free("extra")

			return
		end
	end
}

local t41

do
	t41 = {
		note = "Off",
		hidden = false,
		calmSince = nil,
		zone = function()
			local v440 = t13.map()
			local SafeBox, CoinShop2

			if v440 then
				local SafeZone = v440:FindFirstChild("SafeZone")

				if SafeZone and SafeZone:IsA("BasePart") then
					return SafeZone.Position + Vector3.new(0, 2, 0)
				end

				CoinShop2 = v440

				if CoinShop2 then
					CoinShop2 = v440:FindFirstChild("CoinShop")
					SafeBox = CoinShop2 and CoinShop2:FindFirstChild("SafeBox")
				else
					SafeBox = CoinShop2 and CoinShop2:FindFirstChild("SafeBox")
				end
			else
				local v444 = v440

				if v444 then
					CoinShop2 = v440:FindFirstChild("CoinShop")
					SafeBox = CoinShop2 and CoinShop2:FindFirstChild("SafeBox")
				else
					SafeBox = v444
				end
			end

			if SafeBox and SafeBox:IsA("BasePart") then
				return SafeBox.Position + Vector3.new(0, 2, 0)
			end

			return t33.spot()
		end,
		locker = function()
			local v445 = t13.map()
			local Lockers = v445 and v445:FindFirstChild("Lockers")
			local v447
			local v448
			local v449 = t18.root()

			if Lockers then
				for _, descendant in ipairs(Lockers:GetDescendants()) do
					if descendant:IsA("ProximityPrompt") then
						if descendant.Name == "Hide" and descendant.Enabled then
							local v452 = t19.posOf(descendant.Parent)
							local v453 = t19.dist(descendant.Parent)

							if (v449 and v452 and (v449.Position - v452).Magnitude or math.huge) > 20 and (not v448 or v453 < v448) then
								v447 = descendant
								v448 = v453
							end
						end
					end
				end
			end

			return v447
		end,
		flare = function()
			local Flare = t14.tool("Flare")

			if not Flare or v44("flare", 6) then
				return false
			end

			if not t14.equip(Flare) then
				return false
			end

			pcall(Flare.Activate, Flare)
			t2.flares += 1
			t7.add("Lit a flare to scare the monster", "flare" .. t2.flares)

			return true
		end,
		step = function()
			if t13.lobby() or not v63() then
				return
			end

			local v455 = t18.danger()

			if t41.hidden then
				if not t14.attr("Hiding") or t18.active() and not (t18.dist() > 60) and t18.chasing() then
					t41.calmSince = nil
				else
					t41.calmSince = t41.calmSince or os.clock()

					if os.clock() - t41.calmSince > 4 then
						t12.fire("Hide", "Leave")
						t41.hidden = false
						t41.calmSince = nil
						t41.note = "Monster gone, left the locker"
					end
				end

				if not t14.attr("Hiding") then
					t41.hidden = false
				end

				return
			end

			if v455 then
				if t14.state() == "Alive" then
					if v253("autoFlare") and t18.dist() < 20 then
						t41.flare()
					end

					if v253("fleeSafe") and not v44("flee", 2) then
						local v456 = t41.zone()

						if v456 then
							t29.force("safety", 3, "running from the monster")
							t19.place(v456)
							t2.safeRuns += 1
							t41.note = "Ran to the safe zone"
							t7.add("Monster was close, ran to the safe zone", "flee" .. t2.safeRuns)
							t29.free("safety")

							return
						end
					end

					if not (not v253("autoHide") or t14.attr("Hiding") or v44("hide", 3)) then
						local v457 = t41.locker()

						if v457 then
							t29.force("safety", 4, "hiding in a locker")
							t20.use(v457, true)
							t41.hidden = true
							t2.hides += 1
							t41.note = "Hiding in a locker"
							t7.add("Hid in a locker", "hide" .. t2.hides)
							t29.free("safety")
						end
					end

					return
				end
			end

			local note = t18.active()

			if note then
				note = "Monster " .. (t18.dist() < math.huge and math.floor(t18.dist()) .. " studs away" or "far")
			end

			t41.note = note or "Safe"
		end
	}
end

local t42

t42 = {
	safe = nil,
	airSince = nil,
	rescues = 0,
	liftAt = 0,
	rescueSpot = function()
		local t43 = {}

		if t42.safe then
			table.insert(t43, t42.safe)
		end

		local v461 = t33.spot()

		if v461 then
			table.insert(t43, v461)
		end

		local v462 = t41.zone()

		if v462 then
			table.insert(t43, v462)
		end

		local v463 = t13.map()
		local Spawns = v463 and v463:FindFirstChild("Spawns")
		local children = Spawns and Spawns:GetChildren() or {}

		for _, child in ipairs(children) do
			local v468 = t19.posOf(child)

			if v468 then
				table.insert(t43, v468 + Vector3.new(0, 3, 0))
			end
		end

		for _, v in ipairs(t43) do
			local v471 = t19.ground(v, 20)

			if v471 then
				return v471 + Vector3.new(0, 3, 0)
			end
		end

		return nil
	end,
	step = function()
		local v472 = v59()
		local v473 = v61()

		if v472 and v473 then
			if not (v473.Health <= 0 or t13.lobby() or v31("fly")) then
				if t13.attr("LiftState") == "Moving" then
					t42.liftAt = os.clock()
					t42.airSince = nil
					t42.safe = nil

					return
				end

				if os.clock() - t42.liftAt < 4 then
					return
				end

				if v473.FloorMaterial ~= Enum.Material.Air and t19.ground(v472.Position, 8) then
					t42.safe = v472.Position
					t42.airSince = nil

					return
				end

				if t19.busy then
					return
				end

				t42.airSince = t42.airSince or os.clock()

				if (os.clock() - t42.airSince > 1 and not t19.ground(v472.Position, 60) or t42.safe and v472.Position.Y < t42.safe.Y - 35) and not v44("voidsave", 1) then
					local v474 = t42.rescueSpot()

					if v474 then
						t19.stop()
						t19.place(v474)
						t42.rescues += 1
						t42.airSince = nil
						t7.add("Caught a fall into the void and put you back on the floor", "void" .. t42.rescues)
					end
				end

				return
			end
		end

		t42.airSince = nil
	end
}

local t44

do
	t44 = {
		floor = function()
			local n10 = 0
			local n11 = 0
			local n12 = 0

			for _, v in ipairs(t30.list()) do
				if not v.kit then
					n10 += v.value
					n11 += 1

					if v.value >= 100 then
						n12 += 1
					end
				end
			end

			return n10, n11, n12
		end,
		text = function()
			local v481, v482, v483 = t44.floor()
			local v484, v485 = t13.quota()
			local v486 = math.max(v484 - v485 - t14.lootValue(), 0)
			local v487 = "Loot left on this floor: " .. v482 .. " items (~$" .. math.floor(v481) .. ")" .. (v483 > 0 and ", " .. v483 .. " worth $100+" or "")

			if v484 > 0 then
				v487 ..= "\nStill needed for the quota: $" .. math.floor(v486) .. (v486 <= 0 and " (enough!)" or "")
			end

			return v487
		end
	}
end

local t45

t45 = {
	seen = setmetatable({}, {
		__mode = "k"
	}),
	step = function()
		if not v31("rareAlerts") or t13.lobby() then
			return
		end

		for _, v in ipairs(t30.list()) do
			if not (v.kit or t45.seen[v.prompt]) then
				t45.seen[v.prompt] = true

				local v491 = tostring(v.prompt.ObjectText or "")

				if v.value >= 100 or v491:find("Golden", 1, true) or v491:find("Rainbow", 1, true) then
					t2.rares += 1
					v43("Rare Loot", v.name .. " (~$" .. math.floor(v.value) .. ") is on this floor, " .. math.floor(v.dist) .. " studs away", "Success")
				end
			end
		end
	end
}

local t46

t46 = {
	warned = false,
	step = function()
		if v31("liftAlert") then
			if not t13.lobby() then
				if t13.leaving() and not t33.inside() and t14.ok() then
					local v493 = t13.liftLeaves()

					if not t46.warned or v493 and v493 < 10 and not v44("liftalert10", 30) then
						t46.warned = true
						v43("Get In The Lift!", "The lift leaves in " .. (v493 and math.max(math.ceil(v47(v493)), 0) or "?") .. "s and you are not inside.", "Warning")
					end
				elseif not t13.leaving() then
					t46.warned = false
				end

				return
			end
		end
	end
}

local t47 = {
	note = "Off",
	labels = {},
	byLabel = {},
	rarityOrder = {}
}

do
	pcall(function()
		local ClassConfig = t12.shared("ClassConfig") or {}
		local list = ClassConfig.list or {}

		for _, v in ipairs(list) do
			local v499 = tostring(v.Name)
			local v500 = tostring(v.Rarity)
			local tostring_ = tostring
			local PerkName = v.PerkName or v.Perk
			local v503 = v499 .. " (" .. v500 .. ": " .. tostring_(PerkName or "") .. ")"

			table.insert(t47.labels, v503)
			t47.byLabel[v503] = v
		end

		local Rarities = ClassConfig.Rarities or {}

		for k, Rarity in pairs(Rarities) do
			t47.rarityOrder[k] = v47(Rarity.order, 0)
		end

		t47.cost = v47(ClassConfig.SPIN_COST, 500)
	end)
end

t47.current = function()
	local ClassConfig = t12.shared("ClassConfig")
	local Class = t14.attr("Class")

	return ClassConfig and type(ClassConfig.get) == "function" and ClassConfig.get(Class) or nil, Class
end

do
	t47.text = function()
		local v509, v510 = t47.current()
		local v511 = t14.attr("FreeSpinUsed") ~= true or v47(t14.attr("FreeSpins"), 0) > 0
		local v512 = v509 and tostring(v509.Name) .. " (" .. tostring(v509.Rarity) .. ")"

		if not v512 then
			v512 = tostring(v510 or "None")
		end

		return "Class: " .. v512 .. "\nFree Spin Ready: " .. tostring(v511) .. " | Spins Used: " .. t2.spins .. "\n" .. t47.note
	end
end

do
	t47.targetMet = function()
		local v513 = t47.current()
		local spinTarget = t3.spinTarget

		if spinTarget and v513 then
			return v47(t47.rarityOrder[v513.Rarity], 0) >= v47(t47.rarityOrder[spinTarget], 99)
		end

		return false
	end
end

t47.spin = function()
	local Class = t12.invoke("Class", 10, "Spin")

	t2.spins += 1
	task.wait(4)

	local v516 = t47.current()

	t47.note = "Spun and got " .. (v516 and tostring(v516.Name) or "something")
	t7.add(t47.note, "spin" .. t2.spins)

	return Class
end
t47.step = function()
	if not t13.lobby() then
		return
	end

	local v517 = t14.attr("FreeSpinUsed") ~= true or v47(t14.attr("FreeSpins"), 0) > 0

	if v31("freeSpins") and v517 and not v44("freespin", 8) then
		t47.note = "Using a free class spin"
		t47.spin()

		return
	end

	if not v31("autoSpin") or not t3.spinTarget or t47.targetMet() or v44("paidspin", 7) then
		if v31("autoSpin") and t47.targetMet() then
			t47.note = "You already have a " .. tostring(t3.spinTarget) .. " or better class"
		end
	else
		if t14.cash() - v47(t47.cost, 500) < v47(t3.spinKeep, 0) then
			t47.note = "Not enough cash to keep spinning"

			return
		end

		t47.note = "Spinning for a " .. tostring(t3.spinTarget) .. " class"
		t47.spin()

		if t47.targetMet() then
			v43("Class", "Got a " .. tostring(t3.spinTarget) .. " or better class!", "Success")
		end
	end
end
t47.choose = function()
	local classPick = t3.classPick and t47.byLabel[t3.classPick]

	if not classPick then
		v43("Class", "Pick a class first.", "Warning")

		return
	end

	local Class = t12.invoke("Class", 8, "Choose", classPick.Id)
	local Class2 = t14.attr("Class")

	v43("Class", Class2 == classPick.Id and "Now using " .. tostring(classPick.Name) or "Could not switch to " .. tostring(classPick.Name) .. " (you may not own it)", Class2 == classPick.Id and "Success" or "Warning")

	return Class
end

local t48 = {
	redeem = function(p87)
		local v522 = tostring(p87 or ""):gsub("^%s+", ""):gsub("%s+$", "")

		if v522 == "" then
			v43("Codes", "Type a code first.", "Warning")

			return
		end

		local Redeem = t12.remote("Redeem")

		if not Redeem then
			v43("Codes", "Codes can only be redeemed in the lobby.", "Warning")

			return
		end

		local u524 = false
		local u525
		local u526

		task.spawn(function()
			local ok, result, result2 = pcall(Redeem.InvokeServer, Redeem, v522)

			if ok then
				u525 = result
				u526 = result2
			end

			u524 = true
		end)

		local now = os.clock()

		while not u524 and os.clock() - now < 8 do
			task.wait(0.1)
		end

		local v531 = v43
		local s2 = "Codes"
		local v533 = u526

		if not v533 then
			v533 = u525 and "Code redeemed!" or "That code did not work."
		end

		v531(s2, tostring(v533), u525 and "Success" or "Warning")
	end
}
local t49 = {
	note = "Off"
}

do
	t49.step = function()
		if not v253("autoMedkit") or not t14.ok() then
			return
		end

		local v535, v536 = t14.health()

		if v47(t3.medkitAt, 45) < v535 / v536 * 100 then
			return
		end

		local Medkit = t14.tool("Medkit")

		if Medkit then
			if not (v44("medkit", 4) or t29.toolBusy()) then
				if t14.equip(Medkit) then
					pcall(Medkit.Activate, Medkit)
					t2.medkits += 1
					t49.note = "Used a medkit"
					t7.add("Used a medkit", "med" .. t2.medkits)
				end

				return
			end
		end
	end
end

local t50 = {
	warned = false
}

t50.step = function()
	if not v31("infStamina") then
		return
	end

	local Movement = t12.client("Game.Movement")

	if not Movement or type(Movement.stamina) ~= "function" then
		return
	end

	if type(debug) ~= "table" or type(debug.setupvalue) ~= "function" then
		if not t50.warned then
			t50.warned = true
			v43("Infinite Stamina", "Your executor can't do this one.", "Warning")
		end

		return
	end

	local n13 = 225

	if type(Movement.maxStamina) == "function" then
		local ok, result = pcall(Movement.maxStamina)

		if ok and type(result) == "number" then
			n13 = result
		end
	end

	pcall(debug.setupvalue, Movement.stamina, 1, n13)
end

local t51

t51 = {
	parts = {},
	step = function()
		if v31("noHazards") then
			local v544 = t13.map()

			if not v544 then
				return
			end

			for _, descendant in ipairs(v544:GetDescendants()) do
				if descendant:IsA("BasePart") then
					if descendant.Name ~= "FloorHazard" then
						if not descendant.Name:find("Hazard") then
							continue
						end
					end

					if not t51.parts[descendant] then
						t51.parts[descendant] = descendant.CanTouch
						descendant.CanTouch = false
					end
				end
			end
		elseif next(t51.parts) then
			for k, part in pairs(t51.parts) do
				pcall(function()
					k.CanTouch = part
				end)
			end

			table.clear(t51.parts)
		end
	end
}

local t52

t52 = {
	orig = nil,
	mod = nil,
	step = function()
		local mod = t52.mod or t12.client("Jumpscare")

		if mod then
			if type(mod) == "table" then
				t52.mod = mod

				if not v31("noJumpscare") then
					if t52.orig then
						mod.play = t52.orig
						t52.orig = nil
					end
				elseif not (t52.orig or type(rawget(mod, "play")) ~= "function") then
					t52.orig = rawget(mod, "play")
					mod.play = function()
					end
				end

				return
			end
		end
	end
}

local t53

t53 = {
	marked = setmetatable({}, {
		__mode = "k"
	}),
	wasDisguised = false,
	hooked = false,
	skinwalkers = function()
		local t54 = {}

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer then
				if player:GetAttribute("SkinForm") == "Monster" or player:GetAttribute("SkinWearing") then
					table.insert(t54, player)
				end
			end
		end

		return t54
	end,
	hook = function()
		if t53.hooked then
			return
		end

		local Scanner = t12.remote("Scanner")

		if not Scanner then
			return
		end

		t53.hooked = true
		v34(Scanner.OnClientEvent, function(p88, p89, p90, p91)
			if p88 ~= "Scan" or typeof(p90) ~= "Instance" then
				return
			end

			if p91 == true then
				t53.marked[p90] = os.clock()
				t2.fakesFound += 1

				local playerFromCharacter = Players:GetPlayerFromCharacter(p90)

				v43("Fake Friend!", (playerFromCharacter and playerFromCharacter.DisplayName or p90.Name) .. " is NOT human!", "Warning")
				t7.add("Scanner: " .. (playerFromCharacter and playerFromCharacter.DisplayName or p90.Name) .. " is fake", "fake" .. t2.fakesFound)
			end
		end)
	end
}
t53.step = function()
	t53.hook()

	local v557 = t18.active() and t18.disguised()

	if v31("fakeAlerts") then
		if v557 and not t53.wasDisguised then
			v43("Don't Trust Them", "The monster is disguised as a friend right now!", "Warning")
		end

		for _, v in ipairs(t53.skinwalkers()) do
			if not v44("skinalert:" .. v.UserId, 60) then
				v43("Skinwalker", v.DisplayName .. " is playing as a skinwalker!", "Warning")
			end
		end
	end

	t53.wasDisguised = v557

	if v253("autoScan") and t14.ok() and not v44("scan", 6.5) then
		local Scanner = t14.tool("Scanner")
		local v561 = v59()

		if Scanner and v561 then
			local t55 = {}
			local v563 = t18.model()

			if v563 and t18.active() then
				if t18.dist() <= 25 then
					table.insert(t55, v563)
				end
			end

			for _, player in ipairs(Players:GetPlayers()) do
				local Character = player ~= LocalPlayer and player.Character
				local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

				if HumanoidRootPart and (HumanoidRootPart.Position - v561.Position).Magnitude <= 25 then
					table.insert(t55, Character)
				end
			end

			local v568 = t55[1]

			if v568 and not t29.toolBusy() and t14.equip(Scanner) then
				t12.fire("Scanner", "Scan", v568)
				t2.scans += 1
			end
		end
	end
end
t53.text = function()
	local t56 = {}

	if t18.active() then
		table.insert(t56, "Monster: " .. t18.text())
	else
		table.insert(t56, "Monster: not out right now")
	end

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then
			local s3 = "Real"

			if player:GetAttribute("SkinForm") == "Monster" or player:GetAttribute("SkinWearing") then
				s3 = "SKINWALKER"
			elseif player.Character and t53.marked[player.Character] then
				s3 = "SCANNED FAKE"
			elseif player:GetAttribute("State") and player:GetAttribute("State") ~= "Alive" then
				s3 = tostring(player:GetAttribute("State"))
			end

			table.insert(t56, player.DisplayName .. ": " .. s3)
		end
	end

	if #t56 == 1 then
		table.insert(t56, "No other players")
	end

	return table.concat(t56, "\n")
end

local t57

do
	local t58 = {
		Pistol = 0.75,
		Minigun = 0.075
	}

	t57 = {
		note = "Off",
		lastShot = 0,
		flaming = false,
		target = function()
			local v575 = v59()

			if not v575 then
				return nil
			end

			local v576 = v47(t3.shootRange, 120)

			if v253("autoShoot") or v253("autoFlame") or v253("autoRpg") then
				local v577 = t18.root()

				if v577 then
					if t18.active() and (v577.Position - v575.Position).Magnitude <= v576 then
						return v577, "Monster"
					end
				end
			end

			if v253("shootEye") then
				local Anomalies = workspace:FindFirstChild("Anomalies")
				local Eye = Anomalies and Anomalies:FindFirstChild("Eye")
				local Root = Eye and Eye:FindFirstChild("Root")

				if Root and Root:IsA("BasePart") and (Root.Position - v575.Position).Magnitude <= v576 then
					return Root, "Eye"
				end
			end

			return nil
		end,
		weapon = function(p92)
			for _, v in ipairs(t14.tools()) do
				local attribute = v:GetAttribute("Item")

				if attribute and p92[attribute] then
					return v, attribute
				end
			end

			return nil
		end,
		stopFlame = function()
			if t57.flaming then
				t12.fire("Flame", "Fire", false)
				t57.flaming = false
			end
		end,
		step = function()
			if not (v253("autoShoot") or v253("shootEye") or v253("autoFlame") or v253("autoRpg")) then
				t57.note = "Off"
				t57.stopFlame()

				return
			end

			if not t14.ok() or t29.toolBusy() then
				t57.stopFlame()

				return
			end

			local v584, v585 = t57.target()

			if not v584 then
				t57.note = "Nothing to shoot"
				t57.stopFlame()

				return
			end

			local v586 = v58()
			local Head = v586 and v586:FindFirstChild("Head")

			if not Head then
				return
			end

			local v588 = v584.Position - Head.Position

			if v253("autoFlame") and v588.Magnitude <= 28 then
				local v589 = t57.weapon({
					Flamethrower = true
				})

				if v589 and t14.equip(v589) then
					t12.fire("Flame", "Aim", v588.Unit)

					if not t57.flaming then
						t12.fire("Flame", "Fire", true, v588.Unit)
						t57.flaming = true
					end

					t57.note = "Burning the " .. v585:lower()

					return
				end
			end

			t57.stopFlame()

			if v253("autoRpg") and not v44("rpg", 2.5) then
				local v590 = t57.weapon({
					RPG = true
				})

				if v590 and t14.equip(v590) then
					t12.fire("Rpg", "Fire", v588.Unit)
					t2.shots += 1
					t57.note = "Fired the RPG at the " .. v585:lower()

					return
				end
			end

			if v253("autoShoot") or v585 == "Eye" then
				local v591, v592 = t57.weapon({
					Pistol = true,
					Minigun = true
				})

				if v591 and t14.equip(v591) then
					if (t58[v592] or 0.75) <= os.clock() - t57.lastShot then
						t57.lastShot = os.clock()
						t12.fire("Weapon", "Shoot", v592, v588)
						t2.shots += 1
						t57.note = "Shooting the " .. v585:lower() .. " (" .. math.floor(v588.Magnitude) .. " studs)"
					end

					return
				end

				t57.note = "No gun (buy the Revolver to stun it)"
			end
		end
	}
end

local t59 = {
	note = "Ready",
	labels = {},
	byLabel = {},
	upLabels = {},
	upByLabel = {}
}

pcall(function()
	local v594, v595, v596 = ipairs(CoinShop.Round or {})

	for _, v in v594, v595, v596 do
		local v599 = tostring(v.Name or v.Id):lower():gsub("^%l", string.upper):gsub(" %l", string.upper) .. " (" .. tostring(v.Price) .. ")"

		table.insert(t59.labels, v599)
		t59.byLabel[v599] = v
	end

	local v600, v601, v602 = ipairs(CoinShop.Team or {})
	local v603 = geniter(v600, v601, v602)
	local v604 = table.pack(v603())
	local ipairs_, Upgrades

	if v604[1] then
		local v607 = v604[3]

		while true do
			local v608 = tostring(v607.Name or v607.Id):lower():gsub("^%l", string.upper):gsub(" %l", string.upper) .. " (" .. tostring(v607.Price) .. ")"

			table.insert(t59.labels, v608)
			t59.byLabel[v608] = v607

			local v609 = table.pack(v603())

			if not v609[1] then
				break
			end

			v607 = v609[3]
		end

		ipairs_ = ipairs
		Upgrades = CoinShop.Upgrades or {}
	else
		ipairs_ = ipairs
		Upgrades = CoinShop.Upgrades or {}
	end

	local v610, v611, v612 = ipairs_(Upgrades)

	for _, v in v610, v611, v612 do
		local v615 = tostring(v.Name or v.Id):lower():gsub("^%l", string.upper):gsub(" %l", string.upper)

		table.insert(t59.upLabels, v615)
		t59.upByLabel[v615] = v
	end
end)
t59.prompt = function()
	local v616 = t13.map()
	local CoinShop2 = v616 and v616:FindFirstChild("CoinShop")

	return CoinShop2 and CoinShop2:FindFirstChildWhichIsA("ProximityPrompt", true) or nil
end
t59.buy = function(p93, p94, p95)
	if t13.lobby() then
		return false, "Jeremy's shop is only in a round"
	end

	if p94 and t14.cash() < p94 then
		return false, "Not enough cash (need " .. v54(p94) .. ")"
	end

	local Position = v59() and v59().Position
	local v619 = t59.prompt()
	local v620 = false

	if v31("shopTp") then
		if v619 and t19.dist(v619.Parent) > 8 and t29.claim("shop", 10) then
			t29.note = "shopping"
			t19.to(t19.beside(v619.Parent, 4), 2)
			v620 = true
		end
	end

	local v621 = t14.cash()

	t12.fire("CoinShop", "Buy", p93)
	task.wait(0.6)

	if v620 and Position then
		t19.to(Position, 2)
	end

	t29.free("shop")

	if not (v621 - t14.cash() > 0) and p94 then
		return false, "The shop did not take it (too far or not allowed right now)"
	end

	t2.bought += 1
	t7.add("Bought " .. tostring(p95 or p93), "buy" .. os.clock())

	return true, "Bought " .. tostring(p95 or p93)
end
t59.step = function()
	if not t13.lobby() then
		if t14.ok() then
			local roundBuy, pairs_, upgradePick, v625, v626, Prices, v628, v629, v630

			if v253("autoLife") and t14.lives() <= v47(t3.lifeAt, 2) and not v44("buylife", 6) then
				local Life = CoinShop.find and CoinShop.find("Life")
				local v632 = Life and v47(Life.Price, 100) or 100

				if v632 <= t14.cash() then
					local _, v634 = t59.buy("Life", v632, "an extra life")

					t59.note = v634

					if not v253("autoUpgrades") or v44("buyup", 3) then
						if v253("autoRoundBuy") and (t13.attr("ShopOpen") or t13.phase() == "Intro") then
							for _, v in ipairs(v108("Buy", {})) do
								if type(v) == "table" then
									roundBuy = t3.roundBuy or {}

									if roundBuy[v.Id] then
										for i = 1, math.max(v47(v.Max, 1), 1) do
											if not v44("roundbuy:" .. tostring(v.Id) .. ":" .. i .. ":" .. t2.rounds .. ":" .. t13.floor(), 99999) then
												t12.fire("Buy", v.Id)
												task.wait(0.3)
											end
										end
									end
								end
							end
						end
					else
						pairs_ = pairs
						upgradePick = t3.upgradePick or {}

						for k in pairs_(upgradePick) do
							v625 = t59.upByLabel[k]

							if not v625 then
								continue
							end

							v626 = v47(t14.attr("Up_" .. v625.Id), 0)
							Prices = v625.Prices and v625.Prices[v626 + 1]

							if not Prices then
								continue
							end

							v628 = t14.cash() - Prices

							if not (v47(t3.upKeep, 0) <= v628) then
								continue
							end

							if v44("up:" .. v625.Id .. ":" .. v626, 20) then
								continue
							end

							v629, v630 = t59.buy(v625.Id, Prices, k .. " level " .. v626 + 1)
							t59.note = v630

							return
						end

						if v253("autoRoundBuy") and (t13.attr("ShopOpen") or t13.phase() == "Intro") then
							for _, v in ipairs(v108("Buy", {})) do
								if type(v) == "table" then
									if (t3.roundBuy or {})[v.Id] then
										for i = 1, math.max(v47(v.Max, 1), 1) do
											if not v44("roundbuy:" .. tostring(v.Id) .. ":" .. i .. ":" .. t2.rounds .. ":" .. t13.floor(), 99999) then
												t12.fire("Buy", v.Id)
												task.wait(0.3)
											end
										end
									end
								end
							end
						end
					end
				elseif not v253("autoUpgrades") then
					if v253("autoRoundBuy") and (t13.attr("ShopOpen") or t13.phase() == "Intro") then
						for _, v in ipairs(v108("Buy", {})) do
							if type(v) == "table" then
								roundBuy = t3.roundBuy or {}

								if roundBuy[v.Id] then
									for i = 1, math.max(v47(v.Max, 1), 1) do
										if not v44("roundbuy:" .. tostring(v.Id) .. ":" .. i .. ":" .. t2.rounds .. ":" .. t13.floor(), 99999) then
											t12.fire("Buy", v.Id)
											task.wait(0.3)
										end
									end
								end
							end
						end
					end
				elseif v44("buyup", 3) then
					if v253("autoRoundBuy") and (t13.attr("ShopOpen") or t13.phase() == "Intro") then
						for _, v in ipairs(v108("Buy", {})) do
							if type(v) == "table" then
								roundBuy = t3.roundBuy or {}

								if roundBuy[v.Id] then
									for i = 1, math.max(v47(v.Max, 1), 1) do
										if not v44("roundbuy:" .. tostring(v.Id) .. ":" .. i .. ":" .. t2.rounds .. ":" .. t13.floor(), 99999) then
											t12.fire("Buy", v.Id)
											task.wait(0.3)
										end
									end
								end
							end
						end
					end
				else
					pairs_ = pairs
					upgradePick = t3.upgradePick or {}

					for k in pairs_(upgradePick) do
						v625 = t59.upByLabel[k]

						if not v625 then
							continue
						end

						v626 = v47(t14.attr("Up_" .. v625.Id), 0)
						Prices = v625.Prices and v625.Prices[v626 + 1]

						if not Prices then
							continue
						end

						v628 = t14.cash() - Prices

						if not (v47(t3.upKeep, 0) <= v628) then
							continue
						end

						if v44("up:" .. v625.Id .. ":" .. v626, 20) then
							continue
						end

						v629, v630 = t59.buy(v625.Id, Prices, k .. " level " .. v626 + 1)
						t59.note = v630

						return
					end

					if v253("autoRoundBuy") and (t13.attr("ShopOpen") or t13.phase() == "Intro") then
						for _, v in ipairs(v108("Buy", {})) do
							if type(v) == "table" then
								roundBuy = t3.roundBuy or {}

								if roundBuy[v.Id] then
									for i = 1, math.max(v47(v.Max, 1), 1) do
										if not v44("roundbuy:" .. tostring(v.Id) .. ":" .. i .. ":" .. t2.rounds .. ":" .. t13.floor(), 99999) then
											t12.fire("Buy", v.Id)
											task.wait(0.3)
										end
									end
								end
							end
						end
					end
				end
			else
				local ok = not v253("autoUpgrades")

				if ok then
					if v253("autoRoundBuy") and (t13.attr("ShopOpen") or t13.phase() == "Intro") then
						for _, v in ipairs(v108("Buy", {})) do
							if type(v) == "table" then
								roundBuy = t3.roundBuy or {}

								if roundBuy[v.Id] then
									for i = 1, math.max(v47(v.Max, 1), 1) do
										if not v44("roundbuy:" .. tostring(v.Id) .. ":" .. i .. ":" .. t2.rounds .. ":" .. t13.floor(), 99999) then
											t12.fire("Buy", v.Id)
											task.wait(0.3)
										end
									end
								end
							end
						end
					end
				else
					ok = v44("buyup", 3)

					if ok then
						if v253("autoRoundBuy") and (t13.attr("ShopOpen") or t13.phase() == "Intro") then
							for _, v in ipairs(v108("Buy", {})) do
								if type(v) == "table" then
									roundBuy = t3.roundBuy or {}

									if roundBuy[v.Id] then
										for i = 1, math.max(v47(v.Max, 1), 1) do
											if not v44("roundbuy:" .. tostring(v.Id) .. ":" .. i .. ":" .. t2.rounds .. ":" .. t13.floor(), 99999) then
												t12.fire("Buy", v.Id)
												task.wait(0.3)
											end
										end
									end
								end
							end
						end
					else
						pairs_ = pairs
						upgradePick = t3.upgradePick or {}

						for k in pairs_(upgradePick) do
							v625 = t59.upByLabel[k]

							if not v625 then
								continue
							end

							v626 = v47(t14.attr("Up_" .. v625.Id), 0)
							Prices = v625.Prices and v625.Prices[v626 + 1]

							if not Prices then
								continue
							end

							v628 = t14.cash() - Prices

							if not (v47(t3.upKeep, 0) <= v628) then
								continue
							end

							if v44("up:" .. v625.Id .. ":" .. v626, 20) then
								continue
							end

							v629, v630 = t59.buy(v625.Id, Prices, k .. " level " .. v626 + 1)
							t59.note = v630

							return
						end

						if v253("autoRoundBuy") and (t13.attr("ShopOpen") or t13.phase() == "Intro") then
							for _, v in ipairs(v108("Buy", {})) do
								if type(v) == "table" then
									roundBuy = t3.roundBuy or {}

									if roundBuy[v.Id] then
										for i = 1, math.max(v47(v.Max, 1), 1) do
											if not v44("roundbuy:" .. tostring(v.Id) .. ":" .. i .. ":" .. t2.rounds .. ":" .. t13.floor(), 99999) then
												t12.fire("Buy", v.Id)
												task.wait(0.3)
											end
										end
									end
								end
							end
						end
					end
				end
			end

			return
		end
	end
end
t59.text = function()
	local t60 = { "Cash: " .. v54(t14.cash()) .. " | Lives: " .. t14.lives() }
	local Upgrades = CoinShop.Upgrades or {}

	for _, Upgrade in ipairs(Upgrades) do
		local v667 = v47(t14.attr("Up_" .. Upgrade.Id), 0)
		local Prices = Upgrade.Prices and Upgrade.Prices[v667 + 1]

		table.insert(t60, tostring(Upgrade.Name) .. " Lv " .. v667 .. "/" .. (Upgrade.Prices and #Upgrade.Prices or 0) .. (Prices and " - next " .. v54(Prices) or " - maxed"))
	end

	for k, v in pairs({
		ScannerUntil = "Friend Scanner",
		RevolverUntil = "Revolver",
		FlamethrowerUntil = "Flamethrower"
	}) do
		local v671 = v47(t14.attr(k), 0) - v65()

		if v671 > 0 then
			table.insert(t60, v .. ": " .. v49(v671) .. " left")
		end
	end

	return table.concat(t60, "\n")
end

local t61

do
	t61 = {
		go = function(p96, p97)
			if typeof(p96) == "Vector3" then
				t19.to(p96, 2)

				return
			end

			v43("Teleport", "Could not find " .. p97 .. " right now.", "Warning")
		end
	}
end

t61.lift = function()
	t61.go(t33.spot(), "the lift")
end
t61.safe = function()
	t61.go(t41.zone(), "the safe zone")
end
t61.shop = function()
	local v673 = t59.prompt()
	local go = t61.go
	local v675 = v673 and t19.beside(v673.Parent, 4)()

	go(v675 or nil, "Jeremy's shop")
end
t61.exit = function()
	local v676, v677 = t37.door()
	local go = t61.go
	local v679 = v676 and v676 - v677 * 6

	go(v679 or nil, "the exit")
end
t61.locker = function()
	local v680 = t41.locker()

	t61.go(v680 and t19.beside(v680.Parent, 3)() or nil, "a locker")
end
t61.loot = function()
	local v681 = t30.best()

	v681 = v681 or t30.list()[1]
	t61.go(v681 and t19.beside(v681.prompt.Parent, 3)() or nil, "any loot")
end
t61.gen = function()
	for _, v in ipairs(t35.list()) do
		if v:GetAttribute("Running") then
			continue
		end

		t61.go(t19.beside(v, 4)(), "a generator")

		return
	end

	t61.go(nil, "a broken generator")
end
t61.counter = function()
	t61.go(t27.spot(), "the sell counter (only on the sell floor)")
end
t61.spawnPoint = function()
	local v684 = t13.map()
	local v685

	if v684 then
		local Spawns = v684:FindFirstChild("Spawns")
		local children = Spawns and Spawns:GetChildren() or {}

		v685 = #children > 0 and children[math.random(1, #children)] or nil
	else
		local t62 = {}

		v685 = #t62 > 0 and t62[math.random(1, #t62)]
		v685 = v685 or nil
	end

	t61.go(v685 and t19.posOf(v685) + Vector3.new(0, 3, 0) or nil, "a spawn point")
end
t61.player = function()
	local t63 = {}

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer and player.Character then
			if player.Character:FindFirstChild("HumanoidRootPart") then
				table.insert(t63, player.Character.HumanoidRootPart)
			end
		end
	end

	local v692 = #t63 > 0 and t63[math.random(1, #t63)] or nil

	t61.go(v692 and t19.beside(v692, 3)() or nil, "a teammate")
end
t61.onClick = function(p98, p99)
	if not p99 then
		if v31("clickTp") then
			if p98.UserInputType == Enum.UserInputType.MouseButton1 then
				if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
					local CurrentCamera = workspace.CurrentCamera
					local mouseLocation = UserInputService:GetMouseLocation()
					local v695 = CurrentCamera:ViewportPointToRay(mouseLocation.X, mouseLocation.Y)
					local raycastParams = RaycastParams.new()

					raycastParams.FilterType = Enum.RaycastFilterType.Exclude
					raycastParams.FilterDescendantsInstances = {
						v58(),
						CurrentCamera
					}

					local hit = workspace:Raycast(v695.Origin, v695.Direction * 1000, raycastParams)

					if hit then
						t19.place(hit.Position + Vector3.new(0, 3, 0))
					end

					return
				end
			end

			return
		end
	end
end

local t64

t64 = {
	saved = nil,
	save = function()
		local v699 = v59()

		if v699 then
			t64.saved = v699.Position
			v43("Saved Spot", "Saved your spot.", "Success")
		end
	end,
	back = function()
		if not t64.saved then
			v43("Saved Spot", "Save a spot first.", "Warning")

			return
		end

		t19.to(t64.saved, 2)
	end
}

local t65 = {
	lastChase = false
}

local function step()
	if not v31("monsterAlerts") then
		return
	end

	local lastChase = t18.chasing() and t18.dist() < 80

	if lastChase and not t65.lastChase then
		v43("Run!", "The monster is chasing (" .. math.floor(t18.dist()) .. " studs)!", "Warning")
	end

	t65.lastChase = lastChase
end

t65.step = step

local t66

t66 = {
	saved = {},
	step = function()
		if v31("noDark") then
			for _, child in ipairs(Lighting:GetChildren()) do
				if (child:IsA("ColorCorrectionEffect") or child:IsA("DepthOfFieldEffect") or child:IsA("BlurEffect")) and child.Enabled and t66.saved[child] == nil then
					t66.saved[child] = true
					child.Enabled = false
				end
			end

			local CurrentCamera = workspace.CurrentCamera

			if CurrentCamera then
				for _, child in ipairs(CurrentCamera:GetChildren()) do
					if (child:IsA("ColorCorrectionEffect") or child:IsA("BlurEffect")) and child.Enabled then
						if t66.saved[child] == nil then
							t66.saved[child] = true
							child.Enabled = false
						end
					end
				end
			end
		elseif next(t66.saved) then
			for k in pairs(t66.saved) do
				pcall(function()
					k.Enabled = true
				end)
			end

			table.clear(t66.saved)
		end
	end
}
t26.perHour = function(p100)
	local v710 = (os.clock() - t2.startClock) / 3600

	return v710 > 0.01 and v54(p100 / v710) or "0"
end
t26.text = function()
	local t67 = {
		"Session: " .. v49(os.clock() - t2.startClock) .. " | Rounds: " .. t2.rounds,
		"Cash: " .. v54(t14.cash()) .. " | Best Floor: " .. math.max(t2.bestFloor, t13.floor()) .. " | Floors Down: " .. t2.floorsDown,
		"Loot Picked Up: " .. t2.picked .. " (" .. t26.perHour(t2.picked) .. "/h)",
		"Dropped In Lift: " .. t2.deposited .. " | Sold: " .. t2.sold .. " | Value: $" .. math.floor(t2.depositValue),
		"Generators: " .. t2.gens .. " | Perfect Checks: " .. t2.checks .. " | Escapes: " .. t2.escapes,
		"Safe Zone Runs: " .. t2.safeRuns .. " | Locker Hides: " .. t2.hides .. " | Flares: " .. t2.flares,
		"Medkits: " .. t2.medkits .. " | Shots: " .. t2.shots .. " | Revives: " .. t2.revives,
		"Lucky Blocks: " .. t2.lucky .. " | Gifts: " .. t2.gifts .. " | Bought: " .. t2.bought,
		"Scans: " .. t2.scans .. " | Fakes Found: " .. t2.fakesFound .. " | Void Saves: " .. t42.rescues,
		"Rare Loot Spotted: " .. t2.rares .. " | Class Spins: " .. t2.spins
	}

	return table.concat(t67, "\n")
end

local t68

t68 = {
	lastReport = os.clock(),
	step = function()
		if v31("hookReport") then
			local v723 = os.clock() - t68.lastReport

			if v47(t3.hookEvery, 30) * 60 <= v723 then
				t68.lastReport = os.clock()
				task.spawn(t24.send, "Don't Trust Your Friends Progress", "**Player:** " .. tostring(LocalPlayer.DisplayName) .. "\n" .. t26.text():gsub("([^\n|]+): ", "**%1:** "), 2278750, false)
			end
		end
	end
}

local t69

t69 = {
	saved = setmetatable({}, {
		__mode = "k"
	}),
	step = function()
		local v725 = v31("instantPrompts")
		local v726 = v31("longReach")

		if not (v725 or v726 or next(t69.saved) ~= nil) then
			return
		end

		t20.init()

		for k in pairs(t20.all) do
			if k.Parent then
				local v728 = t69.saved[k]

				if (v725 or v726) and not v728 then
					v728 = {
						hold = k.HoldDuration,
						dist = k.MaxActivationDistance
					}
					t69.saved[k] = v728
				end

				if v728 then
					pcall(function()
						local hold = v725 and 0 or v728.hold
						local maxActivationDistance = v726 and v728.dist > 0

						maxActivationDistance = maxActivationDistance and v728.dist * 2 or v728.dist

						if k.HoldDuration ~= hold then
							k.HoldDuration = hold
						end

						if k.MaxActivationDistance ~= maxActivationDistance then
							k.MaxActivationDistance = maxActivationDistance
						end
					end)

					if not (v725 or v726) then
						t69.saved[k] = nil
					end
				end
			end
		end
	end
}
t69.reset = function()
	t3.instantPrompts = false
	t3.longReach = false
	pcall(t69.step)
end
t24.request = function()
	return type(request) == "function" and request or type(http_request) == "function" and http_request or type(syn) == "table" and syn.request or nil
end
t24.send = function(p101, p102, p103, p104)
	local v731 = tostring(t3.webhook or "")

	if not v731:match("^https://") then
		return false, "Paste your Discord webhook link first."
	end

	local v732 = t24.request()

	if not v732 then
		return false, "Your executor can't send webhooks."
	end

	local match = tostring(t3.hookPing or ""):match("^%s*(%d+)%s*$")
	local ok, result = pcall(v732, {
		Url = v731,
		Method = "POST",
		Headers = {
			["Content-Type"] = "application/json"
		},
		Body = HttpService:JSONEncode({
			content = p104 and v31("hookPingOn") and match and "<@" .. match .. ">" or nil,
			embeds = { {
				title = p101,
				description = p102,
				color = p103 or 9133302,
				footer = {
					text = "NEOX HUB | Don't Trust Your Friends"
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

local t70 = {
	marks = {},
	tick = 0
}

t70.root = function()
	if t70.folder and t70.folder.Parent then
		return t70.folder
	end

	local Folder = Instance.new("Folder")

	Folder.Name = HttpService:GenerateGUID(false)

	if not pcall(function()
		local hui = type(gethui) == "function" and gethui()

		Folder.Parent = hui or game:GetService("CoreGui")
	end) or not Folder.Parent then
		Folder.Parent = LocalPlayer:WaitForChild("PlayerGui")
	end

	t70.folder = Folder

	return Folder
end
t70.part = function(p105)
	if p105:IsA("BasePart") then
		return p105
	end

	if p105:IsA("Model") then
		return p105:FindFirstChild("HumanoidRootPart") or p105:FindFirstChild("Head") or p105.PrimaryPart or p105:FindFirstChildWhichIsA("BasePart", true)
	end

	return p105:FindFirstChildWhichIsA("BasePart", true)
end
t70.mark = function(p106, p107, p108, p109)
	local v739 = t70.marks[p106]

	if v739 then
		if v739.tl.Text ~= p107 then
			v739.tl.Text = p107
		end

		v739.tl.TextColor3 = p108

		if v739.hl then
			v739.hl.FillColor = p108
			v739.hl.OutlineColor = p108
		end
	else
		local v740 = t70.part(p106)

		if not v740 then
			return
		end

		local BillboardGui = Instance.new("BillboardGui")

		BillboardGui.AlwaysOnTop = true
		BillboardGui.LightInfluence = 0
		BillboardGui.Size = UDim2.fromOffset(220, 36)
		BillboardGui.StudsOffset = Vector3.new(0, 3, 0)
		BillboardGui.Adornee = v740

		local TextLabel = Instance.new("TextLabel")

		TextLabel.BackgroundTransparency = 1
		TextLabel.Size = UDim2.fromScale(1, 1)
		TextLabel.Font = Enum.Font.GothamBold
		TextLabel.TextSize = 13
		TextLabel.TextStrokeTransparency = 0.35
		TextLabel.Parent = BillboardGui
		BillboardGui.Parent = t70.root()
		v739 = {
			bb = BillboardGui,
			tl = TextLabel
		}

		if p109 and p106:IsA("Model") then
			local Highlight = Instance.new("Highlight")

			Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			Highlight.FillTransparency = 0.65
			Highlight.OutlineTransparency = 0
			Highlight.Adornee = p106
			Highlight.Parent = t70.root()
			v739.hl = Highlight
		end

		t70.marks[p106] = v739

		if v739.tl.Text ~= p107 then
			v739.tl.Text = p107
		end

		v739.tl.TextColor3 = p108

		if v739.hl then
			v739.hl.FillColor = p108
			v739.hl.OutlineColor = p108
		end
	end

	v739.seen = t70.tick
end
t70.clear = function()
	for k, mark in pairs(t70.marks) do
		pcall(function()
			mark.bb:Destroy()

			if mark.hl then
				mark.hl:Destroy()
			end
		end)
		t70.marks[k] = nil
	end
end

local t71

t71 = {
	fovSaved = nil,
	fov = function()
		if not workspace.CurrentCamera then
			return
		end

		if v31("fovOn") then
			t71.fovSaved = t71.fovSaved or workspace.CurrentCamera.FieldOfView
			workspace.CurrentCamera.FieldOfView = v47(t3.fov, 90)
		elseif t71.fovSaved then
			workspace.CurrentCamera.FieldOfView = t71.fovSaved
			t71.fovSaved = nil
		end
	end,
	light = function()
		local v747 = v31("bright")
		local v748 = v31("noFog")

		if (v747 or v748) and not t2.lightSaved then
			t2.lightSaved = {
				Brightness = Lighting.Brightness,
				ClockTime = Lighting.ClockTime,
				FogEnd = Lighting.FogEnd,
				FogStart = Lighting.FogStart,
				GlobalShadows = Lighting.GlobalShadows,
				Ambient = Lighting.Ambient,
				OutdoorAmbient = Lighting.OutdoorAmbient,
				ExposureCompensation = Lighting.ExposureCompensation
			}
			t2.atmos = {}

			for _, child in ipairs(Lighting:GetChildren()) do
				if child:IsA("Atmosphere") then
					t2.atmos[child] = {
						child.Density,
						child.Haze
					}
				elseif child:IsA("ColorCorrectionEffect") or child:IsA("BloomEffect") or child:IsA("BlurEffect") then
					t2.atmos[child] = {
						enabled = child.Enabled
					}
				end
			end
		end

		if v747 then
			Lighting.Brightness = 2.5
			Lighting.ClockTime = 14
			Lighting.GlobalShadows = false
			Lighting.Ambient = Color3.fromRGB(190, 190, 190)
			Lighting.OutdoorAmbient = Color3.fromRGB(190, 190, 190)
			Lighting.ExposureCompensation = 0.4

			local pairs_ = pairs
			local atmos = t2.atmos or {}

			for k, atmo in pairs_(atmos) do
				if k.Parent and atmo.enabled ~= nil and k:IsA("ColorCorrectionEffect") then
					k.Enabled = false
				end
			end
		end

		if v748 then
			Lighting.FogEnd = 1000000
			Lighting.FogStart = 1000000

			local pairs_ = pairs
			local atmos = t2.atmos or {}

			for k in pairs_(atmos) do
				if k.Parent and k:IsA("Atmosphere") then
					k.Density = 0
					k.Haze = 0
				end
			end
		end

		if not (v747 or v748 or not t2.lightSaved) then
			for k, v in pairs(t2.lightSaved) do
				pcall(function()
					Lighting[k] = v
				end)
			end

			local pairs_ = pairs
			local atmos = t2.atmos or {}

			for k, atmo in pairs_(atmos) do
				pcall(function()
					if k:IsA("Atmosphere") then
						local v764 = atmo[2]

						k.Density = atmo[1]
						k.Haze = v764
					elseif atmo.enabled ~= nil then
						k.Enabled = atmo.enabled
					end
				end)
			end

			t2.lightSaved = nil
			t2.atmos = nil
		end
	end,
	particles = function(p110)
		if p110 then
			for _, descendant in ipairs(workspace:GetDescendants()) do
				if not (descendant:IsA("ParticleEmitter") or descendant:IsA("Trail")) then
					if not (descendant:IsA("Beam") or descendant:IsA("Smoke") or descendant:IsA("Fire") or descendant:IsA("Sparkles")) then
						continue
					end
				end

				if descendant.Enabled then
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
	end,
	graphics = function(p111)
		if not p111 or t2.gfxSaved then
			if not p111 and t2.gfxSaved then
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
}

do
	t71.others = function()
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer and player.Character then
				for _, descendant in ipairs(player.Character:GetDescendants()) do
					if descendant:IsA("BasePart") or descendant:IsA("Decal") then
						pcall(function()
							local localTransparencyModifier = v31("hideOthers") and 1

							descendant.LocalTransparencyModifier = localTransparencyModifier or 0
						end)
					end
				end
			end
		end
	end
end

do
	local function v774(p112)
		local v775 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p112)
		local ok, result = pcall(function()
			return game:HttpGet(v775)
		end)

		if not ok then
			return {}
		end

		local v778 = v69(result)
		local data = v778 and type(v778.data) == "table" and v778.data or {}

		return data
	end

	t25.to = function(p113)
		pcall(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, p113, LocalPlayer)
		end)
	end
	t25.go = function(p114)
		local t72 = {}
		local v781 = v774
		local v782 = p114 and "Asc" or "Desc"

		for _, v in ipairs(v781(v782)) do
			if v.id ~= game.JobId then
				if (v.playing or 0) < (v.maxPlayers or 0) then
					if p114 then
						if not ((v.playing or 0) > 0) then
							continue
						end
					end

					table.insert(t72, v)
				end
			end
		end

		if #t72 == 0 then
			return false
		end

		t25.to(p114 and t72[1].id or t72[math.random(1, #t72)].id)

		return true
	end
end

t25.rejoin = function()
	if #Players:GetPlayers() <= 1 or t13.lobby() then
		pcall(function()
			TeleportService:Teleport(game.PlaceId, LocalPlayer)
		end)
	else
		t25.to(game.JobId)
	end
end
t25.lobby = function()
	if not t13.lobby() then
		if t12.fire("BackToLobby") then
			return
		end
	end

	pcall(function()
		TeleportService:Teleport(game.PlaceId, LocalPlayer)
	end)
end
t25.step = function()
	if v31("pingHop") then
		local n14 = 0

		pcall(function()
			n14 = LocalPlayer:GetNetworkPing() * 1000
		end)

		if v47(t3.hopPing, 400) < n14 then
			t25.since = t25.since or os.clock()

			if os.clock() - t25.since > 20 and not v44("pinghop", 60) then
				t25.since = nil
				v43("Server", "Ping is high, rejoining.", "Info")
				t25.rejoin()
			end
		else
			t25.since = nil
		end
	end
end
t25.onError = function()
	if v253("autoReconnect") and not v44("reconnect", 20) then
		task.delay(4, t25.rejoin)
	end
end

local v786

do
	v786 = function(p115)
		if type(setfpscap) ~= "function" then
			return false
		end

		pcall(setfpscap, p115)

		return true
	end
end

local t73

do
	local t74 = {
		monster = Color3.fromRGB(255, 60, 60),
		fake = Color3.fromRGB(255, 40, 200),
		loot = Color3.fromRGB(255, 215, 80),
		rare = Color3.fromRGB(120, 255, 160),
		kit = Color3.fromRGB(120, 200, 255),
		player = Color3.fromRGB(110, 180, 255),
		locker = Color3.fromRGB(180, 180, 180),
		gen = Color3.fromRGB(255, 170, 60),
		extra = Color3.fromRGB(255, 120, 255),
		eye = Color3.fromRGB(255, 90, 40)
	}

	t70.step = function()
		t70.tick += 1

		local v789 = v59()
		local v790 = v47(t3.espDist, 1000)

		local function v791(p116, p117, p118, p119, p120)
			local v792 = t19.posOf(p116)

			if not v792 then
				return
			end

			local Magnitude = v789 and (v792 - v789.Position).Magnitude or 0

			if math.min(v790, p120 or v790) < Magnitude then
				return
			end

			t70.mark(p116, p117 .. " [" .. math.floor(Magnitude) .. "]", p118, p119)
		end

		if v31("espMonster") or v31("espFake") then
			local v794 = t18.model()

			if v794 and t18.active() then
				local v795 = t18.disguised()

				if v31("espMonster") or v795 then
					v791(v794, (v795 and "FAKE FRIEND (MONSTER)" or "MONSTER") .. " - " .. tostring(t18.state() or "Roaming"), v795 and t74.fake or t74.monster, true)
				end
			end
		end

		local v796, Lockers, n15, kit, v800, model, name, v803, v804, Humanoid

		if v31("espFake") then
			for _, player in ipairs(Players:GetPlayers()) do
				if player ~= LocalPlayer and player.Character then
					if player:GetAttribute("SkinForm") == "Monster" or player:GetAttribute("SkinWearing") then
						v791(player.Character, "SKINWALKER " .. player.DisplayName, t74.fake, true)
					elseif t53.marked[player.Character] then
						v791(player.Character, "FAKE " .. player.DisplayName, t74.fake, true)
					end
				end
			end

			if v31("espPlayers") then
				for _, player in ipairs(Players:GetPlayers()) do
					if player ~= LocalPlayer and player.Character and not t70.marks[player.Character] then
						v804 = tostring(player:GetAttribute("State") or "")
						Humanoid = player.Character:FindFirstChildOfClass("Humanoid")
						v791(player.Character, player.DisplayName .. (v804 ~= "" and v804 ~= "Alive" and " (" .. v804 .. ")" or Humanoid and " " .. math.floor(Humanoid.Health) .. " HP" or ""), t74.player, false)
					end
				end

				if v31("espLoot") then
					n15 = 0

					for _, v in ipairs(t30.list()) do
						if n15 < 80 then
							n15 += 1
							kit = v.kit and t74.kit or v.value >= 60 and t74.rare or t74.loot
							v791(v.model, v.name .. (v.kit and "" or " ~$" .. math.floor(v.value)), kit, v.value >= 60)
						end
					end

					if v31("espLockers") then
						v796 = t13.map()
						Lockers = v796

						if not Lockers then
						else
							Lockers = v796:FindFirstChild("Lockers")

							if Lockers then
								for _, child in ipairs(Lockers:GetChildren()) do
									v791(child, "Locker", t74.locker, false, 120)
								end
							end
						end
					end
				elseif v31("espLockers") then
					v796 = t13.map()
					Lockers = v796

					if not Lockers then
					else
						Lockers = v796:FindFirstChild("Lockers")

						if Lockers then
							for _, child in ipairs(Lockers:GetChildren()) do
								v791(child, "Locker", t74.locker, false, 120)
							end
						end
					end
				end
			elseif v31("espLoot") then
				n15 = 0

				for _, v in ipairs(t30.list()) do
					if n15 < 80 then
						n15 += 1
						kit = v.kit and t74.kit or v.value >= 60 and t74.rare or t74.loot
						v800 = v791
						model = v.model
						name = v.name
						v803 = v.kit and "" or " ~$" .. math.floor(v.value)
						v800(model, name .. v803, kit, v.value >= 60)
					end
				end

				if v31("espLockers") then
					v796 = t13.map()
					Lockers = v796

					if not Lockers then
					else
						Lockers = v796:FindFirstChild("Lockers")

						if Lockers then
							for _, child in ipairs(Lockers:GetChildren()) do
								v791(child, "Locker", t74.locker, false, 120)
							end
						end
					end
				end
			elseif v31("espLockers") then
				v796 = t13.map()
				Lockers = v796

				if not Lockers then
				else
					Lockers = v796:FindFirstChild("Lockers")

					if Lockers then
						for _, child in ipairs(Lockers:GetChildren()) do
							v791(child, "Locker", t74.locker, false, 120)
						end
					end
				end
			end
		elseif v31("espPlayers") then
			for _, player in ipairs(Players:GetPlayers()) do
				if player ~= LocalPlayer and player.Character and not t70.marks[player.Character] then
					local tostring_ = tostring
					local attribute = player:GetAttribute("State") or ""

					v804 = tostring_(attribute)
					Humanoid = player.Character:FindFirstChildOfClass("Humanoid")

					local v826 = v791
					local Character = player.Character
					local DisplayName = player.DisplayName
					local v829 = v804 ~= "" and v804 ~= "Alive" and " (" .. v804 .. ")" or Humanoid and " " .. math.floor(Humanoid.Health) .. " HP" or ""

					v826(Character, DisplayName .. v829, t74.player, false)
				end
			end

			if v31("espLoot") then
				n15 = 0

				for _, v in ipairs(t30.list()) do
					if n15 < 80 then
						n15 += 1
						kit = v.kit and t74.kit or v.value >= 60 and t74.rare or t74.loot
						v800 = v791
						model = v.model
						name = v.name
						v803 = v.kit and "" or " ~$" .. math.floor(v.value)
						v800(model, name .. v803, kit, v.value >= 60)
					end
				end

				if v31("espLockers") then
					v796 = t13.map()
					Lockers = v796

					if not Lockers then
					else
						Lockers = v796:FindFirstChild("Lockers")

						if Lockers then
							for _, child in ipairs(Lockers:GetChildren()) do
								v791(child, "Locker", t74.locker, false, 120)
							end
						end
					end
				end
			elseif v31("espLockers") then
				v796 = t13.map()
				Lockers = v796

				if not Lockers then
				else
					Lockers = v796:FindFirstChild("Lockers")

					if Lockers then
						for _, child in ipairs(Lockers:GetChildren()) do
							v791(child, "Locker", t74.locker, false, 120)
						end
					end
				end
			end
		elseif v31("espLoot") then
			n15 = 0

			for _, v in ipairs(t30.list()) do
				if n15 < 80 then
					n15 += 1
					kit = v.kit and t74.kit or v.value >= 60 and t74.rare or t74.loot
					v800 = v791
					model = v.model
					name = v.name
					v803 = v.kit and "" or " ~$" .. math.floor(v.value)
					v800(model, name .. v803, kit, v.value >= 60)
				end
			end

			if v31("espLockers") then
				v796 = t13.map()
				Lockers = v796

				if not Lockers then
				else
					Lockers = v796:FindFirstChild("Lockers")

					if Lockers then
						for _, child in ipairs(Lockers:GetChildren()) do
							v791(child, "Locker", t74.locker, false, 120)
						end
					end
				end
			end
		elseif v31("espLockers") then
			v796 = t13.map()

			if v796 then
				Lockers = v796:FindFirstChild("Lockers")

				if Lockers then
					for _, child in ipairs(Lockers:GetChildren()) do
						v791(child, "Locker", t74.locker, false, 120)
					end
				end
			end
		end

		if v31("espGens") then
			for _, v in ipairs(t35.list()) do
				local attribute = v:GetAttribute("Running")

				v791(v, attribute and "Generator (Running)" or "Generator " .. math.floor(v47(v:GetAttribute("Progress"), 0) * 100) .. "%", attribute and t74.rare or t74.gen, not attribute)
			end

			local v845 = t37.door()
			local v846 = t13.map()
			local Exit = v846 and v846:FindFirstChild("Exit")

			if Exit and v845 then
				v791(Exit, t13.attr("DoorOpen") and "EXIT (OPEN)" or "Exit", t74.rare, false)
			end
		end

		if v31("espExtras") then
			t20.init()

			for k in pairs(t20.all) do
				if k.Parent and k.Enabled and k:IsDescendantOf(workspace) then
					if k.Name == "Open" then
						if tostring(k.ActionText):upper():find("FREE") then
							v791(k.Parent, "Free Lucky Block", t74.extra, true)

							continue
						end
					end

					if k.Name == "OpenGift" then
						v791(k.Parent, "Gift", t74.extra, true)
					elseif k.Name == "ShopPrompt" then
						v791(k.Parent, "Jeremy's Shop", t74.kit, false)
					end
				end
			end

			local v849 = t13.liftFloor()

			if v849 then
				v791(v849, "Lift", t74.rare, false)
			end
		end

		if v31("espEye") then
			local Anomalies = workspace:FindFirstChild("Anomalies")

			if Anomalies then
				for _, child in ipairs(Anomalies:GetChildren()) do
					v791(child, tostring(child.Name):upper() .. " ANOMALY", t74.eye, true)
				end
			end
		end

		for k, mark in pairs(t70.marks) do
			if mark.seen ~= t70.tick or not k.Parent then
				pcall(function()
					mark.bb:Destroy()

					if mark.hl then
						mark.hl:Destroy()
					end
				end)
				t70.marks[k] = nil
			end
		end
	end
	t73 = {
		beam = nil,
		a1 = nil
	}
	t73.step = function()
		local v855 = v59()
		local v856 = t18.root()

		if v31("tracers") and v855 and v856 and t18.active() then
			local NEOXTracerFrom = v855:FindFirstChild("NEOXTracerFrom")

			if not NEOXTracerFrom then
				NEOXTracerFrom = Instance.new("Attachment")
				NEOXTracerFrom.Name = "NEOXTracerFrom"
				NEOXTracerFrom.Parent = v855
			end

			if not t73.beam or not t73.beam.Parent or not t73.a1 or t73.a1.Parent ~= v856 or t73.beam.Attachment0 ~= NEOXTracerFrom then
				pcall(function()
					if t73.beam then
						t73.beam:Destroy()
					end

					if t73.a1 then
						t73.a1:Destroy()
					end
				end)

				local Attachment = Instance.new("Attachment")

				Attachment.Parent = v856

				local Beam = Instance.new("Beam")

				Beam.Attachment0 = NEOXTracerFrom
				Beam.Attachment1 = Attachment
				Beam.Width0 = 0.15
				Beam.Width1 = 0.15
				Beam.FaceCamera = true
				Beam.LightInfluence = 0
				Beam.Color = ColorSequence.new(t18.disguised() and t74.fake or t74.monster)
				Beam.Parent = v855
				t73.beam = Beam
				t73.a1 = Attachment
			end
		elseif t73.beam then
			pcall(function()
				t73.beam:Destroy()
				t73.a1:Destroy()
			end)
			t73.beam = nil
			t73.a1 = nil
		end
	end
end

local v860, t75, v862

do
	local function v863(p121, p122)
		pcall(function()
			p121:Set(p122)
		end)
		pcall(function()
			local value = rawget(p121, "_frame")
			local Content = value and value:FindFirstChild("Content", true)

			if Content and Content:IsA("TextLabel") and Content.Text ~= p122 then
				Content.Text = p122
			end
		end)
	end

	local v866, v867, v868, v869, v870, v871, v872, v873, v874, v875
	local v876, v877, v878, v879

	do
		local function v880(p123, p124, p125)
			if type(p123) ~= "table" then
				return
			end

			local v881 = p125 or 0.5

			for _, v in ipairs(p124) do
				v.value = nil
				v.busy = false
				v.startedAt = 0
			end

			local function v884()
				local t76 = {}

				for _, v in ipairs(p124) do
					local value = v.value

					if v.busy and os.clock() - v.startedAt > 4 then
						value = "Not responding"
					end

					if value ~= false then
						table.insert(t76, (v.label and v.label .. ": " or "") .. tostring(value or "Checking..."))
					end
				end

				return table.concat(t76, "\n")
			end
			local function v889(p126)
				if p126.busy and os.clock() - p126.startedAt < 4 then
					return
				end

				local now = os.clock()

				p126.busy = true
				p126.startedAt = now
				task.spawn(function()
					local ok, result = pcall(p126.fn)

					if ok and result == false then
						p126.value = false
					elseif ok then
						p126.value = result ~= nil and tostring(result) or "None"
					else
						p126.value = "Error: " .. tostring(result):gsub("^.-:%d+: ", "")
					end

					p126.busy = false
				end)
			end

			local u893

			local function v894()
				if type(p123) ~= "table" then
					return true
				end

				local ok, result = pcall(function()
					local value = rawget(p123, "_frame")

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
				end)
				local v899 = not ok or result ~= false

				return v899
			end
			local function v900()
				if not t2.alive or not v894() then
					return
				end

				for _, v in ipairs(p124) do
					v889(v)
				end

				local v903 = v884()

				if v903 ~= u893 then
					u893 = v903
					v863(p123, v903)
				end
			end

			v863(p123, v884())

			local n16 = 0
			local connection

			connection = RunService.Heartbeat:Connect(function()
				if not t2.alive then
					connection:Disconnect()

					return
				end

				if v881 <= os.clock() - n16 then
					n16 = os.clock()
					v900()
				end
			end)
			table.insert(t5, connection)
			task.spawn(function()
				while t2.alive do
					task.wait(v881 * 2)

					if v881 * 2 <= os.clock() - n16 then
						n16 = os.clock()
						v900()
					end
				end
			end)
		end

		v866 = function(p127, p128, p129)
			v880(p127, { {
				fn = p128
			} }, p129)
		end
		v860 = function(p130, p131)
			local ok, result = pcall(p131)

			if not ok then
				v43("NEOX HUB", p130 .. " failed to load: " .. tostring(result), "Error")
			end
		end
		v867 = function(p132, p133)
			local ok, result = pcall(p133)

			if not ok then
				v43("NEOX HUB", p132 .. " section failed: " .. tostring(result), "Error")
			end
		end
		v868 = function(p134)
			local function v910(p135)
				if type(p135) == "table" then
					p135 = p135[1]
				end

				t3[p134] = p135
			end

			return v910
		end

		local function v911(p136)
			local function v912(p137)
				t3[p136] = v72(p137)
			end

			return v912
		end

		t75 = {}
		v869 = function(p138, p139, p140, p141)
			local v913 = p138:Toggle({
				Title = p139,
				Value = false,
				Flag = p140,
				Callback = function(p142)
					pcall(p141, p142)
				end
			})

			if v913 and (p139:sub(1, 5) == "Auto " or p139:sub(1, 4) == "Full") then
				table.insert(t75, v913)
			end

			if v913 then
				t4.els[p140] = v913
			end

			return v913
		end
		v870 = function(p143, p144, p145, p146, p147, p148, p149, p150)
			local v914 = p143:Slider({
				Title = p144,
				Step = p149 or 1,
				Value = {
					Min = p146,
					Max = p147,
					Default = p148
				},
				Flag = p145,
				Callback = function(p151)
					pcall(p150, p151)
				end
			})

			if v914 then
				t4.sliders = t4.sliders or {}
				t4.sliders[p145] = v914
			end

			return v914
		end
		v871 = function(p152, p153, p154)
			local _

			return p152:Button({
				Title = p153,
				Callback = function()
					task.spawn(pcall, p154)
				end
			})
		end
		v872 = function(p155, p156, p157)
			return p155:Paragraph({
				Title = p156,
				Content = p157
			})
		end

		local function v917(p158, p159, p160, p161, p162)
			if type(p160) ~= "table" or #p160 == 0 then
				p160 = { "Loading..." }
			end

			return p158:Dropdown({
				Title = p159,
				Values = p160,
				Multi = true,
				AllowNone = true,
				Flag = p161,
				Callback = v911(p162)
			})
		end
		local function v918(p163, p164, p165, p166, p167)
			if type(p165) ~= "table" or #p165 == 0 then
				p165 = { "Loading..." }
			end

			return p163:Dropdown({
				Title = p164,
				Values = p165,
				AllowNone = true,
				Flag = p166,
				Callback = v868(p167)
			})
		end

		v873 = function(p168, p169, p170, p171)
			local v919 = v868(p171)

			local function v920(p172)
				v919(p172)

				if p172 and t3.fullFarm and t28[p171] and t4.ready then
					v43("Already In Full Auto Farm", "\"" .. p169 .. "\" is already done by Full Auto Farm, so you don't need it on.", "Info")
				end
			end

			return v869(p168, p169, p170, v920)
		end
		v874 = function(p173)
			p173:Section("Full Auto Farm")
			v867("Full Auto Farm", function()
				v872(p173, "What Full Auto Farm Does", "Collects the best loot, drops it in the lift, sends the lift down when the quota is met and rides it to the next floor. It also repairs generators with perfect skill checks, escapes when the exit opens, runs from the monster, lights flares, uses medkits, shoots the monster and the Eye when you have a gun, buys an extra life when you run low, opens free lucky blocks and gifts, uses free revives, plays again and starts a new run from the lobby.")
				t4.fullFarm = v869(p173, "Full Auto Farm", "FullFarm", function(p174)
					t3.fullFarm = p174 == true

					if p174 then
						t20.init()

						if not t4.ready then
							return
						end

						local t77 = {}

						for k in pairs(t28) do
							if t3[k] == true then
								table.insert(t77, k)
							end
						end

						if #t77 > 0 then
							v43("Full Auto Farm", #t77 .. " toggle(s) you turned on are already part of Full Auto Farm.", "Info")
						end
					else
						t19.stop()
					end
				end)
			end)
			p173:Section("Live Status")
			v867("Live Status", function()
				v880(v872(p173, "What Is Happening", "Checking..."), {
					{
						label = "Me",
						fn = t14.text
					},
					{
						label = "Round",
						fn = t13.text
					},
					{
						label = "Monster",
						fn = t18.text
					},
					{
						label = "Doing",
						fn = function()
							local v923 = t29.owner and os.clock() < t29.untilT

							if v923 then
								v923 = t29.note:sub(1, 1):upper() .. t29.note:sub(2)
							end

							return v923 or "Watching"
						end
					},
					{
						label = "Loot",
						fn = function()
							return t30.note
						end
					},
					{
						label = "Lift",
						fn = function()
							return t33.note
						end
					},
					{
						label = "Safety",
						fn = function()
							return t41.note
						end
					},
					{
						label = "Round End",
						fn = function()
							return t38.note
						end
					}
				}, 0.5)
			end)
			p173:Section("Self Check")
			v867("Self Check", function()
				v871(p173, "Run A Self Check", function()
					local v924 = t30.selfCheck()

					v27:Copy(v924)
					v43("Self Check", "Copied the result. Paste it to me if the farm is stuck.", "Info")
				end)
				v866(v872(p173, "Self Check Result", "Checking..."), t30.selfCheck, 2)
			end)
			p173:Section("Loot Farm")
			v867("Loot Farm", function()
				v873(p173, "Auto Collect Loot (Teleports)", "AutoLoot", "autoLoot")
				v870(p173, "Only Pick Up Loot Worth At Least ($)", "LootMin", 0, 150, 0, 5, v868("lootMin"))
				v918(p173, "Loot Order", {
					"Best Value For The Distance",
					"Highest Value First",
					"Nearest First"
				}, "LootOrder", "lootOrder")
				v870(p173, "Skip Loot Heavier Than (LB, 0 = No Limit)", "MaxWeight", 0, 60, 0, 1, v868("maxWeight"))
				v873(p173, "Tell Me When Rare Loot Is On The Floor", "RareAlerts", "rareAlerts")
				v866(v872(p173, "Floor Loot", "Checking..."), t44.text, 2)
				v873(p173, "Also Pick Up Medkits, Flares And Polaroids", "LootKits", "lootKits")
				v873(p173, "Drop Loot In The Lift After Every Pickup", "AutoDeposit", "autoDeposit")
			end)
			p173:Section("Lift")
			v867("Lift", function()
				v873(p173, "Auto Send The Lift Down When The Quota Is Met", "AutoQuota", "autoQuota")
				v873(p173, "Auto Get In The Lift Before It Leaves", "BoardLift", "boardLift")
				v873(p173, "Auto Vote Yes", "AutoVote", "autoVote")
				v873(p173, "Warn Me When The Lift Is Leaving Without Me", "LiftAlert", "liftAlert")
				v873(p173, "Auto Take The Lift Up To The Sell Floor", "AutoSellFloor", "autoSellFloor")
				v873(p173, "Auto Sell Loot At The Sell Counter", "AutoSell", "autoSell")
			end)
			p173:Section("Generators And Exit")
			v867("Generators And Exit", function()
				v873(p173, "Auto Repair Generators (Teleports)", "AutoGens", "autoGens")
				v873(p173, "Perfect Skill Checks", "PerfectChecks", "perfectChecks")
				v873(p173, "Auto Escape When The Exit Opens", "AutoEscape", "autoEscape")
				v866(v872(p173, "Generator Status", "Checking..."), function()
					return "Generators: " .. t35.note .. "\nExit: " .. t37.note .. "\nPerfect Checks: " .. t2.checks
				end, 1)
			end)
			p173:Section("Rounds")
			v867("Rounds", function()
				v918(p173, "When The Round Ends", {
					"Play Again",
					"Back To Lobby"
				}, "RoundEnd", "roundEnd")
				v870(p173, "Wait Before Leaving (Seconds)", "EndDelay", 0, 30, 4, 1, v868("endDelay"))
				v873(p173, "Auto Start A Solo Run In The Lobby", "AutoLobby", "autoLobby")
				v918(p173, "Run Mode For Auto Start", {
					"Normal",
					"Blackout"
				}, "RunMode", "runMode")
				v873(p173, "Auto Use Free Revives", "FreeRevive", "freeRevive")
			end)
			p173:Section("Extras")
			v867("Extras", function()
				v873(p173, "Auto Open Free Lucky Blocks", "AutoLucky", "autoLucky")
				v873(p173, "Auto Open Gifts", "AutoGifts", "autoGifts")
			end)
		end
		v875 = function(p175)
			p175:Section("Monster")
			v867("Monster", function()
				v873(p175, "Auto Run To The Safe Zone When Chased", "FleeSafe", "fleeSafe")
				v873(p175, "Auto Hide In A Locker When Chased", "AutoHide", "autoHide")
				v873(p175, "Auto Light A Flare When The Monster Gets Close", "AutoFlare", "autoFlare")
				v870(p175, "Danger Distance", "DangerDist", 15, 80, 35, 5, v868("dangerDist"))
				v873(p175, "Warn Me When The Monster Chases", "MonsterAlerts", "monsterAlerts")
				v866(v872(p175, "Monster Right Now", "Checking..."), function()
					return t18.text() .. "\n" .. t41.note .. "\nSafe Zone Runs: " .. t2.safeRuns .. " | Locker Hides: " .. t2.hides .. " | Flares: " .. t2.flares
				end, 0.5)
			end)
			p175:Section("Health And Stamina")
			v867("Health And Stamina", function()
				v873(p175, "Auto Use Medkit When Health Is Low", "AutoMedkit", "autoMedkit")
				v870(p175, "Use Medkit When Health Is Below (%)", "MedkitAt", 10, 90, 45, 5, v868("medkitAt"))
				v873(p175, "Infinite Stamina", "InfStamina", "infStamina")
				v873(p175, "Always Keep My Flashlight On", "Flashlight", "flashlight")
				v869(p175, "Remove Floor Hazards", "NoHazards", function(p176)
					t3.noHazards = p176
					t51.step()
				end)
				v869(p175, "Disable Jumpscares", "NoJumpscare", function(p177)
					t3.noJumpscare = p177
					t52.step()
				end)
			end)
		end
		v876 = function(p178)
			p178:Section("Who Is Real")

			local function v925()
				v866(v872(p178, "Everyone Right Now", "Checking..."), t53.text, 1)
			end

			v867("Who Is Real", v925)
			p178:Section("Reveal")
			v867("Reveal", function()
				v873(p178, "Fake Friend ESP (Shows The Monster In Disguise)", "EspFake", "espFake")
				v873(p178, "Warn Me When A Friend Is Fake", "FakeAlerts", "fakeAlerts")
				v873(p178, "Auto Scan Friends With The Friend Scanner", "AutoScan", "autoScan")
				v871(p178, "Teleport Away From The Monster", function()
					local v926 = t41.zone()

					if v926 then
						t19.place(v926)
					else
						v43("Teleport", "No safe zone found.", "Warning")
					end
				end)
			end)
		end
		v877 = function(p179)
			p179:Section("Weapons")
			v867("Weapons", function()
				v873(p179, "Auto Shoot The Monster (Stuns It)", "AutoShoot", "autoShoot")
				v873(p179, "Auto Shoot The Eye Anomaly", "ShootEye", "shootEye")
				v873(p179, "Auto Use The Flamethrower On The Monster", "AutoFlame", "autoFlame")
				v873(p179, "Auto Fire The RPG At The Monster", "AutoRpg", "autoRpg")
				v870(p179, "Shooting Range", "ShootRange", 20, 200, 120, 5, v868("shootRange"))
				v866(v872(p179, "Combat Status", "Checking..."), function()
					return t57.note .. "\nShots Fired: " .. t2.shots
				end, 0.5)
			end)
		end
		v878 = function(p180)
			p180:Section("Jeremy's Shop")
			v867("Jeremy's Shop", function()
				v866(v872(p180, "My Cash And Upgrades", "Checking..."), t59.text, 1)
				v918(p180, "Item To Buy", t59.labels, "ShopPick", "shopPick")
				v871(p180, "Buy Selected Item", function()
					local shopPick = t3.shopPick and t59.byLabel[t3.shopPick]

					if not shopPick then
						v43("Shop", "Pick an item first.", "Warning")

						return
					end

					local v928, v929 = t59.buy(shopPick.Id, v47(shopPick.Price, 0), shopPick.Name)

					t59.note = v929
					v43("Shop", v929, v928 and "Success" or "Warning")
				end)
				v873(p180, "Walk To Jeremy To Buy (Teleports)", "ShopTp", "shopTp")
				v866(v872(p180, "Last Purchase", "Ready"), function()
					return t59.note
				end, 1)
			end)
			p180:Section("Auto Buy")
			v867("Auto Buy", function()
				v873(p180, "Auto Buy An Extra Life When Lives Are Low", "AutoLife", "autoLife")
				v870(p180, "Buy A Life At Or Below", "LifeAt", 1, 9, 2, 1, v868("lifeAt"))
				v917(p180, "Upgrades To Buy", t59.upLabels, "UpgradePick", "upgradePick")
				v873(p180, "Auto Buy Upgrades", "AutoUpgrades", "autoUpgrades")
				v870(p180, "Keep At Least This Much Cash", "UpKeep", 0, 3000, 0, 50, v868("upKeep"))
			end)
			p180:Section("Round Start Shop")
			v867("Round Start Shop", function()
				local t78 = {}

				for _, v in ipairs(v108("Buy", {})) do
					if type(v) == "table" and v.Id then
						table.insert(t78, v.Id)
					end
				end

				v917(p180, "Buy These When The Round Starts", t78, "RoundBuy", "roundBuy")
				v873(p180, "Auto Buy At Round Start", "AutoRoundBuy", "autoRoundBuy")
			end)
		end
		v879 = function(p181)
			p181:Section("Class")
			v867("Class", function()
				v866(v872(p181, "My Class", "Checking..."), t47.text, 2)
				v873(p181, "Auto Use Free Class Spins", "FreeSpins", "freeSpins")
				v918(p181, "Spin Until I Get At Least", {
					"Uncommon",
					"Rare",
					"Legendary",
					"Mythic"
				}, "SpinTarget", "spinTarget")
				v873(p181, "Auto Spin For A Better Class (Costs Cash)", "AutoSpin", "autoSpin")
				v870(p181, "Keep At Least This Much Cash", "SpinKeep", 0, 10000, 0, 100, v868("spinKeep"))
				v918(p181, "Class To Use", t47.labels, "ClassPick", "classPick")
				v871(p181, "Switch To This Class", t47.choose)
			end)
			p181:Section("Codes")
			v867("Codes", function()
				p181:Input({
					Title = "Code",
					Placeholder = "Type a code here",
					Flag = "CodeText",
					Callback = function(p182)
						t3.codeText = tostring(p182 or "")
					end
				})
				v871(p181, "Redeem Code", function()
					task.spawn(t48.redeem, t3.codeText)
				end)
			end)
		end
	end

	local function v933(p183)
		p183:Section("Session")
		v867("Session", function()
			v866(v872(p183, "This Session", "Checking..."), t26.text, 1)
		end)
		p183:Section("Farm Log")
		v867("Farm Log", function()
			v866(v872(p183, "What The Script Did", "Nothing yet"), t7.text, 1)
			v871(p183, "Copy Farm Log", function()
				v27:Copy(t7.text() .. "\n\n" .. t26.text())
				v43("Farm Log", "Copied. Paste it to report a problem.", "Success")
			end)
		end)
	end
	local function v934(p184)
		p184:Section("Discord Webhook")
		v867("Discord Webhook", function()
			p184:Input({
				Title = "Webhook Link",
				Placeholder = "https://discord.com/api/webhooks/...",
				Flag = "WebhookUrl",
				Callback = function(p185)
					t3.webhook = tostring(p185 or "")
				end
			})
			p184:Input({
				Title = "My Discord User ID (For Pings)",
				Placeholder = "123456789012345678",
				Flag = "WebhookPing",
				Callback = function(p186)
					t3.hookPing = tostring(p186 or "")
				end
			})
			v873(p184, "Ping Me With Reports", "HookPingOn", "hookPingOn")
			v871(p184, "Send Test Message", function()
				local v935, v936 = t24.send("NEOX HUB Connected", t26.text(), nil, true)

				v43("Webhook", v935 and "Test message sent." or v936, v935 and "Success" or "Warning")
			end)
		end)
		p184:Section("Events")
		v867("Events", function()
			v873(p184, "Round Finished", "HookRound", "hookRound")
			v873(p184, "New Best Floor Reached", "HookFloor", "hookFloor")
		end)
		p184:Section("Progress")
		v867("Progress", function()
			v869(p184, "Send A Progress Report", "HookReport", function(p187)
				t3.hookReport = p187
				t68.lastReport = os.clock()
			end)
			v870(p184, "Send A Report Every (Minutes)", "HookEvery", 5, 240, 30, 5, v868("hookEvery"))
		end)
	end
	local function v937(p188)
		p188:Section("Places")
		v867("Places", function()
			v871(p188, "Teleport To The Lift", t61.lift)
			v871(p188, "Teleport To The Safe Zone", t61.safe)
			v871(p188, "Teleport To Jeremy's Shop", t61.shop)
			v871(p188, "Teleport To The Exit", t61.exit)
			v871(p188, "Teleport To The Sell Counter", t61.counter)
			v871(p188, "Teleport To The Nearest Locker", t61.locker)
			v871(p188, "Teleport To The Best Loot", t61.loot)
			v871(p188, "Teleport To A Broken Generator", t61.gen)
			v871(p188, "Teleport To A Random Spawn", t61.spawnPoint)
			v871(p188, "Teleport To A Random Teammate", t61.player)
		end)
		p188:Section("Saved Spot")
		v867("Saved Spot", function()
			v871(p188, "Save My Spot", t64.save)
			v871(p188, "Back To My Saved Spot", t64.back)
		end)
		p188:Section("Click Teleport")
		v867("Click Teleport", function()
			v873(p188, "Click Teleport (Hold Left Ctrl And Click)", "ClickTp", "clickTp")
		end)
	end
	local function v938(p189)
		p189:Section("ESP")
		v867("ESP", function()
			v873(p189, "Monster ESP", "EspMonster", "espMonster")
			v873(p189, "Loot ESP (Shows Value)", "EspLoot", "espLoot")
			v873(p189, "Player ESP", "EspPlayers", "espPlayers")
			v873(p189, "Locker ESP", "EspLockers", "espLockers")
			v873(p189, "Generator And Exit ESP", "EspGens", "espGens")
			v873(p189, "Lucky Block, Gift, Shop And Lift ESP", "EspExtras", "espExtras")
			v873(p189, "Eye Anomaly ESP", "EspEye", "espEye")
			v873(p189, "Monster Tracer", "Tracers", "tracers")
			v870(p189, "ESP Max Distance", "EspDist", 50, 3000, 1000, 50, v868("espDist"))
		end)
		p189:Section("World")
		v867("World", function()
			v869(p189, "Full Bright", "Bright", function(p190)
				t3.bright = p190
				t71.light()
			end)
			v869(p189, "No Fog", "NoFog", function(p191)
				t3.noFog = p191
				t71.light()
			end)
			v869(p189, "Remove Dark And Blur Effects", "NoDark", function(p192)
				t3.noDark = p192
				t66.step()
			end)
		end)
		p189:Section("Camera")
		v867("Camera", function()
			v873(p189, "Custom Field Of View", "FovOn", "fovOn")
			v870(p189, "Field Of View", "Fov", 50, 120, 90, 1, v868("fov"))
		end)
	end
	local function v939(p193)
		p193:Section("Protection")
		v867("Protection", function()
			v873(p193, "Anti AFK", "AntiAfk", "antiAfk")
		end)
		p193:Section("Interact")
		v867("Interact", function()
			v869(p193, "Instant Interact (No Hold Time)", "InstantPrompts", function(p194)
				t3.instantPrompts = p194
				t69.step()
			end)
			v869(p193, "Longer Interact Reach", "LongReach", function(p195)
				t3.longReach = p195
				t69.step()
			end)
		end)
		p193:Section("Movement")
		v867("Movement", function()
			v873(p193, "Custom Walk Speed", "WsOn", "wsOn")
			v870(p193, "Walk Speed", "Ws", 12, 60, 20, 1, v868("ws"))
			v873(p193, "Custom Jump Power", "JpOn", "jpOn")
			v870(p193, "Jump Power", "Jp", 20, 120, 40, 1, v868("jp"))
			v873(p193, "Infinite Jump", "InfJump", "infJump")
			v873(p193, "Noclip", "Noclip", "noclip")
			v873(p193, "Fly", "Fly", "fly")
			v870(p193, "Fly Speed", "FlySpeed", 10, 150, 50, 5, v868("flySpeed"))
		end)
		p193:Section("Teleport Settings")
		v867("Teleport Settings", function()
			v870(p193, "Teleport Speed", "TpSpeed", 16, 150, 40, 2, v868("tpSpeed"))
			v866(v872(p193, "Teleport Status", "Checking..."), t19.text, 1)
			v873(p193, "Instant Teleport (Riskier)", "InstantTp", "instantTp")
		end)
	end
	local function v940(p196)
		p196:Section("Performance")
		v867("Performance", function()
			v869(p196, "FPS Cap", "FpsCapOn", function(p197)
				t3.fpsOn = p197

				if p197 then
					if not v786(v47(t3.fpsCap, 60)) then
						v43("Performance", "Your executor can't change the FPS cap.", "Warning")
					end

					t2.fpsSet = true
				else
					v786(0)
				end
			end)
			v870(p196, "Max FPS", "FpsCap", 10, 360, 60, 5, function(p198)
				t3.fpsCap = p198

				if v31("fpsOn") then
					v786(p198)
				end
			end)
			v869(p196, "No Rendering", "NoRender", function(p199)
				pcall(function()
					RunService:Set3dRenderingEnabled(not p199)
				end)
			end)

			local function v941(p200)
				t71.particles(p200)
			end

			v869(p196, "Hide Particles", "NoParticles", v941)
			v869(p196, "Low Graphics", "LowGraphics", function(p201)
				t71.graphics(p201)
			end)
			v869(p196, "Hide Other Players", "HideOthers", function(p202)
				t3.hideOthers = p202
				t71.others()
			end)
		end)
	end
	local function v942(p203)
		p203:Section("Server")
		v867("Server", function()
			v873(p203, "Auto Reconnect On Kick", "AutoReconnect", "autoReconnect")
			v873(p203, "Auto Rejoin When Ping Is High", "PingHop", "pingHop")
			v870(p203, "Max Ping (ms)", "HopPing", 150, 1500, 400, 50, v868("hopPing"))
			v871(p203, "Rejoin", t25.rejoin)
			v871(p203, "Go Back To The Lobby", t25.lobby)
		end)
		p203:Section("Utility")
		v867("Utility", function()
			v871(p203, "Copy Job Id", function()
				v27:Copy(game.JobId)
				v43("Server", "Job Id copied.", "Success")
			end)
		end)
	end
	local function v943()
		if not t2.alive then
			return
		end

		t2.alive = false
		table.clear(t6)
		pcall(t19.stop)
		pcall(t70.clear)
		pcall(t57.stopFlame)
		t3.noJumpscare = false
		t3.noHazards = false
		t3.noDark = false
		t3.tracers = false
		pcall(t52.step)
		pcall(t51.step)
		pcall(t66.step)
		pcall(t73.step)
		pcall(t69.reset)
		t3.wsOn = false
		t3.jpOn = false
		t3.noclip = false
		t3.fly = false
		pcall(t23.step)
		t3.fovOn = false
		pcall(t71.fov)
		t3.bright = false
		t3.noFog = false
		pcall(t71.light)
		pcall(t71.particles, false)

		if t2.gfxSaved then
			pcall(t71.graphics, false)
		end

		if t3.hideOthers then
			t3.hideOthers = false
			pcall(t71.others)
		end

		if t2.fpsSet then
			v786(0)
		end

		pcall(function()
			RunService:Set3dRenderingEnabled(true)
		end)

		for _, v in ipairs(t5) do
			pcall(function()
				v:Disconnect()
			end)
		end

		table.clear(t5)
		v18.NEOX_DTYF_Unload = nil
	end

	local t79 = {}

	pcall(function()
		local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

		for _, child in ipairs(PlayerGui:GetChildren()) do
			t79[child] = true
		end
	end)
	v862 = v27:CreateWindow({
		Title = "NEOX HUB",
		Subtitle = "Don't Trust Your Friends",
		Keybind = "RightControl",
		Size = UDim2.fromOffset(720, 480),
		ResetOnUnload = true,
		ErrorNotifications = false,
		Loading = {
			Title = "NEOX HUB",
			Text = "Loading Don't Trust Your Friends"
		},
		ConfigurationSaving = {
			Enabled = true,
			FolderName = "NEOX HUB",
			FileName = "DontTrustYourFriends",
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
						"Added Full Auto Farm: loot, lift quota, next floors, generators, escape, monster safety, medkits, flares, shooting, extra lives, lucky blocks, gifts, revives, play again and lobby starts in one toggle",
						"Fixed the farm getting stuck on NEEDS FREE SLOTS: it now learns how many slots each item takes, skips items that do not fit and drops its loot in the lift",
						"Added a notice when you turn on something Full Auto Farm already does",
						"Added Loot Order, Skip Loot Heavier Than, Rare Loot alerts and a Floor Loot panel that shows what is left and what the quota still needs",
						"Added Warn Me When The Lift Is Leaving Without Me and Always Keep My Flashlight On",
						"Added Lobby tab: Auto Use Free Class Spins, Auto Spin For A Better Class, Switch To This Class and Redeem Code",
						"Added Run Mode For Auto Start (Normal or Blackout)",
						"Added Auto Collect Loot with a minimum value slider and an option for medkits, flares and polaroids",
						"Added void protection: never teleports to a spot without a floor, skips loot that fell into the void and catches you if you start falling",
						"Added Auto Drop Loot In The Lift and Auto Sell Loot At The Sell Counter",
						"Added Auto Send The Lift Down When The Quota Is Met, Auto Get In The Lift Before It Leaves and Auto Vote Yes",
						"Added Auto Take The Lift Up To The Sell Floor",
						"Added Auto Repair Generators, Perfect Skill Checks and Auto Escape When The Exit Opens",
						"Added When The Round Ends (Play Again or Back To Lobby), Auto Start A Solo Run In The Lobby and Auto Use Free Revives",
						"Added Auto Open Free Lucky Blocks and Auto Open Gifts",
						"Added Auto Run To The Safe Zone, Auto Hide In A Locker and Auto Light A Flare when the monster gets close, with a danger distance slider",
						"Added Auto Use Medkit, Infinite Stamina, Remove Floor Hazards and Disable Jumpscares",
						"Added Fake Friends tab: see who is real, Fake Friend ESP for the monster in disguise, skinwalker alerts and Auto Scan with the Friend Scanner",
						"Added Auto Shoot The Monster, Auto Shoot The Eye Anomaly, Auto Flamethrower and Auto RPG",
						"Added Jeremy's Shop: buy any item, Auto Buy Extra Life, Auto Buy Upgrades and Auto Buy At Round Start",
						"Added Teleports for the lift, safe zone, shop, exit, sell counter, lockers, loot, generators, spawns and teammates",
						"Added Monster, Loot, Player, Locker, Generator, Lucky Block and Eye ESP plus a Monster Tracer",
						"Added Full Bright, No Fog and Remove Dark And Blur Effects",
						"Added Stats, Farm Log and Webhook for finished rounds, new best floors and progress reports",
						"Added Player, Performance and Server tabs"
					}
				} }
			} }
		}
	})
	t4.hubGuis = {}
	task.delay(1, function()
		pcall(function()
			local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

			for _, child in ipairs(PlayerGui:GetChildren()) do
				if not t79[child] then
					t4.hubGuis[child] = true
				end
			end
		end)
	end)
	v18.NEOX_DTYF_Unload = function()
		v943()
		pcall(function()
			v27:Destroy()
		end)
	end
	pcall(function()
		v27:OnUnload(v943)
	end)
	pcall(function()
		v862:HeaderButton({
			Icon = "discord",
			Tooltip = "Copy Discord invite",
			Callback = function()
				v27:Copy("https://discord.gg/uC5e2NWFQX")
			end
		})
	end)

	local function v953(p204, p205)
		local _

		return setmetatable({}, {
			__index = function(p206, p207)
				local v958 = p204[p207]

				if type(v958) ~= "function" then
					return v958
				end

				local function v959(...)
					local ok, result = pcall(v958, p204, select(2, ...))

					if ok then
						return result
					end

					v43("NEOX HUB", p205 .. ": " .. tostring(result), "Error")

					return nil
				end

				return v959
			end
		})
	end
	local function v962(p208, p209, p210, p211)
		local _

		return p208:Tab({
			Title = p209,
			Icon = p210,
			Build = function(p212)
				v860(p209, function()
					p211(v953(p212, p209))
				end)
			end
		})
	end

	local v966 = v862:TabSection({
		Title = "Main"
	})

	v962(v966, "Auto Farm", "zap", v874)
	v962(v966, "Survival", "shield", v875)
	v962(v966, "Fake Friends", "users", v876)
	v962(v966, "Combat", "swords", v877)
	v962(v966, "Shop", "shopping-cart", v878)
	v962(v966, "Lobby", "door-open", v879)
	v962(v966, "Stats", "trophy", v933)
	v962(v966, "Webhook", "bell", v934)

	local v967 = v862:TabSection({
		Title = "Utility"
	})

	v962(v967, "Teleports", "map-pin", v937)
	v962(v967, "Visuals", "eye", v938)
	v962(v967, "Player", "user", v939)
	v962(v967, "Performance", "gauge", v940)
	v962(v967, "Server", "server", v942)
end

do
	local t80 = {
		file = "NEOX HUB/DontTrustYourFriends_AutoLoad.txt"
	}

	t80.get = function()
		local ok, result = pcall(function()
			if type(isfile) == "function" and isfile(t80.file) then
				return readfile(t80.file)
			end

			return nil
		end)
		local v971 = ok and type(result) == "string" and result:gsub("^%s+", ""):gsub("%s+$", "") or nil
		local v972 = v971 ~= "" and v971 or nil

		return v972
	end
	t80.set = function(p213)
		pcall(function()
			if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder("NEOX HUB") then
				makefolder("NEOX HUB")
			end

			if not p213 or p213 == "" or p213 == "None" then
				if type(delfile) == "function" and type(isfile) == "function" and isfile(t80.file) then
					delfile(t80.file)
				end
			else
				writefile(t80.file, p213)
			end
		end)
	end
	t80.list = function()
		local t81 = { "None" }
		local ok, result = pcall(function()
			return v862:ListConfigs()
		end)
		local v976 = ok and type(result) == "table" and result or {}

		for _, v in ipairs(v976) do
			table.insert(t81, v)
		end

		return t81
	end

	local t82 = {}

	local function v980()
		for _, v in ipairs(t75) do
			if type(v) == "table" and v.Value == true and type(v.Set) == "function" then
				pcall(v.Set, v, false)
			end
		end

		local t83 = {
			fullFarm = true,
			perfectChecks = true,
			boardLift = true,
			fleeSafe = true,
			shootEye = true,
			infStamina = true,
			clickTp = true,
			instantPrompts = true,
			longReach = true
		}

		for k, v in pairs(t3) do
			if v == true and (k:sub(1, 4) == "auto" or t83[k]) then
				t3[k] = false
			end
		end

		t3.roundEnd = nil
		t19.stop()
	end

	v860("Settings", function()
		local v986 = v862:SettingsTab({
			Server = false
		})

		v986:Section("Auto Load")

		local v987 = t80.get()
		local v988 = v986:Dropdown({
			Title = "Auto Load This Config When The Script Starts",
			Values = t80.list(),
			Value = v987,
			Callback = function(p214)
				if type(p214) == "table" then
					p214 = p214[1]
				end

				t80.set(p214)

				if p214 then
					if p214 ~= "None" then
						v43("Auto Load", "\"" .. tostring(p214) .. "\" will load every time the script starts.", "Success")
					end
				end
			end
		})

		v986:Button({
			Title = "Refresh Config List",
			Callback = function()
				pcall(function()
					v988:Refresh(t80.list(), true)
				end)
			end
		})
		v986:Section("Keybinds")

		local function v989(p215, p216, p217)
			t82[p216] = {
				element = v986:Keybind({
					Title = p215,
					Flag = p216,
					Callback = function()
					end
				}),
				run = function()
					if not t4.els[p217] then
						pcall(function()
							v862:BuildAllTabs()
						end)
					end

					local v990 = t4.els[p217]

					if v990 then
						v990:Set(not v990.Value)
						v43("NEOX HUB", p215:gsub(" Key$", "") .. (v990.Value and " on" or " off"), v990.Value and "Success" or "Info")
					end
				end
			}
		end

		v989("Full Auto Farm Key", "FullFarmKey", "FullFarm")
		v989("Auto Collect Loot Key", "AutoLootKey", "AutoLoot")
		v989("Auto Run To The Safe Zone Key", "FleeSafeKey", "FleeSafe")
		v989("Auto Shoot The Monster Key", "AutoShootKey", "AutoShoot")
		v989("Fly Key", "FlyKey", "Fly")
		t82.StopAllKey = {
			element = v986:Keybind({
				Title = "Stop Everything Key",
				Flag = "StopAllKey",
				Callback = function()
				end
			}),
			run = function()
				v980()
				v43("NEOX HUB", "Stopped every auto feature.", "Warning")
			end
		}
	end)

	local function v991(p218)
		local element = p218 and p218.element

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
		local v998 = ok and result or nil

		return v998
	end

	pcall(function()
		v34(UserInputService.InputBegan, function(p219)
			if p219.UserInputType ~= Enum.UserInputType.Keyboard or UserInputService:GetFocusedTextBox() then
				return
			end

			local KeyCode = p219.KeyCode

			task.defer(function()
				local u1000 = false

				local function v1001()
					u1000 = v862._consumedKey == KeyCode or v862._consumedAt and os.clock() - v862._consumedAt < 0.3
				end

				pcall(v1001)

				if u1000 then
					return
				end

				for _, v in pairs(t82) do
					local element = v.element

					if not (type(element) == "table" and element.Listening or v991(v) ~= KeyCode) then
						task.spawn(pcall, v.run)
					end
				end
			end)
		end)
	end)
	task.delay(6, function()
		t4.ready = true
	end)
	task.spawn(function()
		task.wait(1)

		local t84 = {}

		pcall(function()
			t84 = table.clone(v862.Tabs or {})
		end)

		for _, v in ipairs(t84) do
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
			v862:BuildAllTabs()
		end)

		local v1008 = t80.get()

		if v1008 and t2.alive then
			local ok, result, result2 = pcall(function()
				return v862:LoadConfig(v1008)
			end)

			if ok and result then
				v43("Auto Load", "Loaded config \"" .. v1008 .. "\".", "Success")
			else
				v43("Auto Load", "Could not load \"" .. v1008 .. "\": " .. tostring(result2 or result), "Warning")
			end
		end
	end)
end

pcall(function()
	v34(LocalPlayer.CharacterAdded, function()
		t19.stop()
		t23.flyMover = nil
		t29.owner = nil
		t41.hidden = false

		if v31("hideOthers") then
			task.wait(1)
			t71.others()
		end
	end)
end)
v34(LocalPlayer.Idled, function()
	if v253("antiAfk") then
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
	end
end)
pcall(function()
	v34(GuiService.ErrorMessageChanged, t25.onError)
end)
v34(UserInputService.JumpRequest, t23.jump)
v34(UserInputService.InputBegan, t61.onClick)
v34(RunService.Stepped, t23.noclipFrame)
v34(RunService.RenderStepped, t23.flyFrame)
v34(RunService.RenderStepped, t23.speedFrame)
t20.init()
v38("Safety", 0.1, t41.step)
v38("Void", 0.1, t42.step)
v38("Rare", 2, t45.step)
v38("Light", 1, ({
	step = function()
		if v31("flashlight") then
			if not t13.lobby() and t14.ok() then
				local v1012 = v58()

				if v1012 and not (v1012:GetAttribute("FlashlightOn") or v44("flashlight", 3)) then
					t12.fire("Flashlight", true)
				end

				return
			end
		end
	end
}).step)
v38("LiftAlert", 1, t46.step)
v38("Classes", 1, t47.step)
v38("Farm", 0.25, t34.step)
v38("Lift", 0.5, t33.step)
v38("Gen", 0.5, t35.step)
v38("Exit", 0.5, t37.step)
v38("Round", 1, t38.step)
v38("Revive", 1, t39.step)
v38("Extras", 1, t40.step)
v38("Heal", 0.5, t49.step)
v38("Stam", 0.1, t50.step)
v38("Hazard", 3, t51.step)
v38("Scare", 2, t52.step)
v38("Fake", 0.5, t53.step)
v38("Combat", 0.05, t57.step)
v38("Shop", 1, t59.step)
v38("Alerts", 0.5, t65.step)
v38("Dark", 2, t66.step)
v38("Reach", 1, t69.step)
v38("Watch", 5, t68.step)
v38("Esp", 0.4, t70.step)
v38("Tracer", 0.3, t73.step)
v38("AfkPulse", 50, ({
	afkPulse = function()
		if not v253("antiAfk") then
			return
		end

		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end)
	end
}).afkPulse)
v38("Hop", 3, t25.step)
v38("Body", 0.25, t23.step)
v38("Fov", 1, t71.fov)
v38("Light", 2, t71.light)
