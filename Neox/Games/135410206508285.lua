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
local v20, t1, t2, t3, v24, t4, t5, v27, t6, v29
local v30, v31, v32, v33, v34, v35, v36, v37, v38, v39
local Game, t7, Places, Anomalies, Shop, t8, v46, t9, t10, t11
local t12, t13, t14, t15, t16, t17, t18, t19, t20, t21
local v60, t22, t23, v63, v64, t24, t25, t26, t27, t28
local t29, t30, t31, t32, t33, t34, t35, t36, t37
local t38, t39, t40, t41, t42, t43, t44, t45
local t46, t47, t48, t49, t50, t51, t52, t53, t54, t55

do
	if type(v19.NEOX_LASTTRAIN_Unload) == "function" then
		pcall(v19.NEOX_LASTTRAIN_Unload)
	end

	local function v97()
		local t56 = {
			"https://github.com/hassanxzayn-lua/Nucleus-UI/releases/latest/download/NucleusUI.lua",
			"https://github.com/hassanxzayn-lua/Nucleus-UI/releases/download/v4.14.1/NucleusUI.lua"
		}

		for i = 1, 4 do
			local ok, result = pcall(game.HttpGet, game, t56[(i - 1) % #t56 + 1])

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

	v20 = v97()

	if not v20 then
		pcall(function()
			game:GetService("StarterGui"):SetCore("SendNotification", {
				Title = "NEOX HUB",
				Text = "Could not download the UI. Check your internet and run the script again.",
				Duration = 10
			})
		end)

		return
	end

	t1 = {
		alive = true,
		tried = {},
		startClock = os.clock(),
		cashStart = nil,
		kills = 0,
		lassoed = 0,
		classUses = 0,
		twisters = 0,
		braziers = 0,
		traderBuys = 0,
		kitsUsed = 0,
		salvage = 0,
		dynamite = 0,
		upgrades = 0,
		builds = 0,
		magic = 0,
		approved = 0,
		bagsLet = 0,
		bagsDeclined = 0,
		coalFed = 0,
		corpsesBurned = 0,
		fixes = 0,
		puzzles = 0,
		carRepairs = 0,
		cashPicked = 0,
		chests = 0,
		revives = 0,
		heals = 0,
		escapes = 0,
		dodges = 0,
		bought = 0,
		runs = 0,
		bestStation = 0,
		levers = 0,
		fxHidden = {}
	}
	t2 = {
		killAura = false,
		auraRange = 250,
		auraTargets = {},
		autoEquip = false,
		autoReload = false,
		silentAim = false,
		shootSuspects = false,
		autoApprove = false,
		approveTp = false,
		autoBag = false,
		autoBagStart = false,
		autoCoal = false,
		fuelAt = 60,
		burnCorpses = false,
		autoFix = false,
		autoPuzzle = false,
		autoCarRepair = false,
		keepCash = 0,
		autoLever = false,
		leverDelay = 20,
		autoPlunger = false,
		autoCash = false,
		autoChests = false,
		autoHeal = false,
		healAt = 45,
		autoRevive = false,
		autoBandage = false,
		autoEscape = false,
		autoBuy = false,
		buyItems = {},
		buyKeep = 0,
		skipCutscenes = false,
		runEnd = nil,
		endDelay = 5,
		stayOnTrain = false,
		autoReconnect = false,
		eventAura = false,
		autoLasso = false,
		autoUpgrade = false,
		autoCrate = false,
		noSpread = false,
		noRecoil = false,
		rapidFire = false,
		rapidSpeed = 2,
		gunSwap = false,
		autoClass = false,
		smartLever = false,
		stayLight = false,
		autoEden = false,
		autoTwister = false,
		showLasso = false,
		shopAlerts = false,
		shopPick = nil,
		shopTimes = 1,
		shopReturn = false,
		magicFirst = nil,
		autoTrader = false,
		traderItems = {},
		traderKeep = 0,
		autoRepairKit = false,
		autoSalvage = false,
		autoDynamite = false,
		noJumpscare = false,
		retreatLow = false,
		retreatAt = 25,
		showAura = false,
		auraPriority = nil,
		wallbang = false,
		triggerbot = false,
		aimLock = false,
		silentFov = 0,
		showFov = false,
		tracers = false,
		xray = false,
		thirdPerson = false,
		lassoAssist = false,
		autoFling = false,
		dodgeSpit = false,
		autoSprint = false,
		monsterAlerts = false,
		instantPrompts = false,
		longReach = false,
		noWeather = false,
		clickTp = false,
		autoLore = false,
		upgradeCats = {},
		upKeep = 0,
		autoBuild = false,
		autoRoof = false,
		lassoTp = false,
		lassoChasers = false,
		dodgeStrikes = false,
		eventAlerts = false,
		tpSpeed = 50,
		instantTp = false,
		espAnomalies = false,
		espSuspects = false,
		espSafe = false,
		espLoot = false,
		espBreakdowns = false,
		espTeam = false,
		espDist = 1000,
		bright = false,
		noFog = false,
		fovOn = false,
		fov = 90,
		wsOn = false,
		ws = 30,
		jpOn = false,
		jp = 50,
		infJump = false,
		noclip = false,
		fly = false,
		flySpeed = 60,
		antiAfk = false,
		hideParticles = false,
		lowGfx = false,
		noRender = false,
		hideOthers = false,
		fpsOn = false,
		fpsCap = 60,
		pingHop = false,
		hopPing = 400,
		webhook = "",
		hookPing = "",
		hookPingOn = false,
		hookRun = false,
		hookStation = false,
		hookReport = false,
		hookEvery = 30
	}
	t3 = {
		els = {}
	}
	v24 = function(p1)
		return t2[p1] == true
	end
	t4 = {}
	t5 = {}
	v27 = function(p2, p3)
		local connection = p2:Connect(function(...)
			pcall(p3, ...)
		end)

		table.insert(t4, connection)

		return connection
	end
	t6 = {
		lines = {},
		last = {},
		add = function(p4, p5)
			local v106 = tostring(p4)

			if t6.last[p5 or "x"] == v106 then
				return
			end

			t6.last[p5 or "x"] = v106
			table.insert(t6.lines, 1, os.date("%H:%M:%S") .. "  " .. v106)

			while #t6.lines > 25 do
				table.remove(t6.lines)
			end
		end
	}
	t6.text = function()
		return #t6.lines > 0 and table.concat(t6.lines, "\n") or "Nothing yet"
	end
	v29 = function(p6, p7, p8)
		if t5[p6] then
			return
		end

		local t57 = {}

		t5[p6] = t57
		task.spawn(function()
			while t1.alive and t5[p6] == t57 do
				local ok, result = pcall(p8)

				if not ok then
					t6.add("Error in " .. p6 .. ": " .. tostring(result):gsub("^.-:%d+: ", ""), "err:" .. p6)
				end

				if t5[p6] ~= t57 then
					break
				end

				task.wait(p7 and p7 > 0 and p7 or nil)
			end
		end)
	end

	local function v110(p9)
		t5[p9] = nil
	end

	v30 = function(p10, p11, p12)
		pcall(function()
			local v111 = v20
			local Notify = v20.Notify
			local v113 = p10
			local v114 = p11

			Notify(v111, v113, v114, p12 or "Info", 4)
		end)
	end
	v31 = function(p13, p14)
		local v115 = t1.tried[p13]

		if v115 then
			if os.clock() < v115 then
				return true
			end
		end

		if p14 then
			t1.tried[p13] = os.clock() + p14
		end

		return false
	end

	local function v116(p15, p16)
		t1.tried[p15] = os.clock() + p16
	end

	do
		v32 = function(p17, p18)
			local v117 = tonumber(p17)

			if v117 ~= nil and v117 == v117 then
				return v117
			end

			return p18 or 0
		end
	end

	v33 = function(p19)
		local v118 = math.max(math.floor(p19), 0)
		local v119 = v118 // 3600
		local v120 = v118 % 3600 // 60
		local v121 = v118 % 60

		if v119 > 0 then
			return string.format("%dh %02dm", v119, v120)
		end

		return string.format("%dm %02ds", v120, v121)
	end

	do
		v34 = function(p20)
			local v122 = tonumber(p20) or 0
			local t58 = {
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

			while math.abs(v122) >= 1000 and n1 < #t58 do
				v122 /= 1000
				n1 += 1
			end

			if n1 == 1 then
				return tostring(math.floor(v122 + 0.5))
			end

			return string.format("%.2f", v122):gsub("%.?0+$", "") .. t58[n1]
		end
	end

	v35 = function()
		return LocalPlayer.Character
	end
	v36 = function()
		local Character = LocalPlayer.Character

		return Character and Character:FindFirstChild("HumanoidRootPart")
	end

	local function v126()
		local v127 = v35()

		return v127 and v127:FindFirstChildOfClass("Humanoid")
	end

	local Items, v129

	do
		local function v130()
			local v131 = v126()

			return v131 ~= nil and v131.Health > 0 and v36() ~= nil
		end

		v37 = function()
			local ok, result = pcall(function()
				return workspace:GetServerTimeNow()
			end)
			local now = ok and result or os.time()

			return now
		end
		v38 = function(p21)
			if type(p21) ~= "string" or p21 == "" then
				return nil
			end

			local ok, result = pcall(HttpService.JSONDecode, HttpService, p21)

			return ok and type(result) == "table" and result or nil
		end

		local function v137(p22)
			local t59 = {}

			if type(p22) == "table" then
				for k, v in pairs(p22) do
					if type(k) == "number" and type(v) == "string" then
						table.insert(t59, v)
					elseif type(k) == "string" and v then
						table.insert(t59, k)
					end
				end
			elseif type(p22) == "string" then
				for match in p22:gmatch("[^,]+") do
					table.insert(t59, match)
				end
			end

			return t59
		end

		v39 = function(p23)
			local t60 = {}

			for _, v in ipairs(v137(p23)) do
				t60[v] = true
			end

			return t60
		end
		Game = ReplicatedStorage:WaitForChild("Game", 20)
		t7 = {
			mod = function(p24)
				if p24 then
					if p24:IsA("ModuleScript") then
						local ok, result = pcall(require, p24)

						return ok and result or nil
					end
				end

				return nil
			end,
			config = function(p25)
				local Config = Game and Game:FindFirstChild("Config")

				return t7.mod(Config and Config:FindFirstChild(p25))
			end
		}
		Places = t7.config("Places") or {}
		Items = t7.config("Items") or {}
		Anomalies = t7.config("Anomalies") or {}
		Shop = t7.config("Shop") or {}
		v129 = t7.mod(Game and Game:FindFirstChild("Shared") and Game.Shared:FindFirstChild("EngineRepair")) or {}
		t8 = {}
		pcall(function()
			for _, v in ipairs(Anomalies.Bag.Weird) do
				t8[v.Id] = v.Name or v.Id
			end
		end)
		v46 = function()
			return Places.Run == nil or game.PlaceId == Places.Run or workspace:FindFirstChild("Train") ~= nil
		end
		t9 = {
			cache = {},
			get = function(p26)
				local v150 = t9.cache[p26]

				if v150 then
					return v150
				end

				if v31("ctrl:" .. p26, 3) then
					return nil
				end

				local u151

				pcall(function()
					local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
					local Controllers = PlayerScripts and PlayerScripts:FindFirstChild("Controllers")
					local v154 = Controllers and Controllers:FindFirstChild(p26)

					if v154 and v154:IsA("ModuleScript") then
						local ok, result = pcall(require, v154)

						if ok and type(result) == "table" and rawget(result, "Name") == p26 then
							u151 = result
						end
					end
				end)

				if not (u151 or type(getgc) ~= "function") then
					pcall(function()
						for _, v in ipairs(getgc(true)) do
							if type(v) == "table" then
								if rawget(v, "Name") == p26 and type(rawget(v, "Init")) == "function" then
									u151 = v

									break
								end
							end
						end
					end)
				end

				if u151 then
					t9.cache[p26] = u151
				end

				return u151
			end
		}
		t10 = {
			get = function(p27, p28)
				local StateController = t9.get("StateController")
				local value = StateController and rawget(StateController, "S")

				if type(value) ~= "table" then
					return p28
				end

				local v161 = value[p27]

				if type(v161) ~= "function" and (type(v161) ~= "table" or not getmetatable(v161)) then
					return p28
				end

				local ok, result = pcall(v161)

				if ok and result ~= nil then
					return result
				end

				return p28
			end
		}
		t11 = {
			own = {}
		}

		local t61 = {
			Weapon = "WeaponController",
			Items = "ItemBarController",
			BagCheck = "BagCheckController",
			Loot = "LootController",
			EngineRepair = "EngineRepairController",
			Economy = "ShopController",
			RunFlow = "ResultsController",
			Health = "HealthController"
		}

		t11.get = function(p29)
			local v165 = t61[p29]
			local v166 = v165 and t9.get(v165)
			local value = v166 and rawget(v166, "Network")

			if type(value) == "table" and value.Client then
				return value
			end

			local v168 = t11.own[p29]

			if v168 then
				return v168
			end

			local v169 = t7.mod(Game and Game:FindFirstChild("UI") and Game.UI:FindFirstChild("Net"))

			if v169 and type(v169.open) == "function" then
				local ok, result = pcall(v169.open, p29, {})

				if ok and type(result) == "table" then
					t11.own[p29] = result

					return result
				end
			end

			return nil
		end
		t11.fire = function(p30, p31, ...)
			local v172 = t11.get(p30)

			if v172 then
				return (pcall(v172.fire, v172, p31, ...))
			end

			return false
		end
		t11.fetch = function(p32, p33, p34, ...)
			local v173 = t11.get(p32)

			if not v173 then
				return nil
			end

			local v174 = table.pack(...)
			local u175 = false
			local u176

			task.spawn(function()
				local ok, result = pcall(v173.fetch, v173, p34, table.unpack(v174, 1, v174.n))

				u176 = ok and result or nil
				u175 = true
			end)

			local now = os.clock()

			while not u175 do
				if os.clock() - now < (p33 or 8) then
					task.wait(0.05)

					continue
				end

				break
			end

			return u176
		end
		t12 = {
			model = function()
				return workspace:FindFirstChild("Train")
			end
		}
		t12.attr = function(p35)
			local v180 = t12.model()

			return v180 and v180:GetAttribute(p35) or nil
		end
		t12.state = function()
			return t12.attr("State") or t10.get("TrainState", "Unknown")
		end
		t12.atStation = function()
			return t12.state() == "Station"
		end
		t12.fuel = function()
			local v181 = v32(t12.attr("Fuel"), -1)
			local v182 = v32(t12.attr("FuelMax"), 0)

			if v181 < 0 or v182 <= 0 then
				return nil
			end

			return v181 / v182 * 100
		end
		t12.station = function()
			return v32(t12.attr("StationIndex"), v32(t10.get("StationIndex", 0), 0))
		end
		t12.center = function()
			local v183 = t12.model()
			local Locomotive = v183 and v183:FindFirstChild("Locomotive")
			local ok, result = pcall(function()
				return (Locomotive or v183):GetPivot()
			end)
			local v187 = ok and result or nil

			return v187
		end
		t12.text = function()
			local v188 = t12.state()
			local v189 = t12.fuel()
			local v190 = tostring(v188) .. " | Station " .. t12.station()

			if v189 then
				v190 ..= " | Fuel " .. math.floor(v32(v189)) .. "%"
			end

			local Speed = t12.attr("Speed")

			if Speed then
				v190 ..= " | Speed " .. math.floor(v32(Speed))
			end

			return v190
		end
		t13 = {
			attr = function(p36)
				return LocalPlayer:GetAttribute(p36)
			end
		}
		t13.cash = function()
			return v32(t13.attr("Cash"), 0)
		end
		t13.health = function()
			return v32(t13.attr("Health"), 100), math.max(v32(t13.attr("MaxHealth"), 100), 1)
		end
		t13.down = function()
			return t13.attr("Downed") == true or t13.attr("Dead") == true or t13.attr("TT_IsWatching") == true
		end
		t13.ok = function()
			return v130() and not t13.down() and t13.attr("InCutscene") ~= true
		end
		t13.tool = function()
			return t13.attr("HeldTool") or t10.get("Tool", "")
		end
		t13.owned = function(p37)
			local ItemBarController = t9.get("ItemBarController")
			local value = ItemBarController and rawget(ItemBarController, "Owned")

			if type(value) == "table" then
				return v32(value[p37], 0)
			end

			return 0
		end
		t13.text = function()
			if not v130() then
				return "Respawning"
			end

			if t13.attr("Dead") then
				return "Dead (spectating)"
			end

			if t13.attr("Downed") then
				return "Downed, waiting for help"
			end

			local v194, v195 = t13.health()
			local v196 = t13.tool()

			return "Health " .. math.floor(v194) .. "/" .. math.floor(v195) .. " | Cash " .. v34(t13.cash()) .. (v196 and v196 ~= "" and " | Holding " .. tostring(v196) or "")
		end
	end

	t14 = {
		token = 0,
		busy = false,
		trips = 0,
		factor = 1,
		pushbacks = 0,
		stop = function()
			t14.token += 1
			t14.busy = false
		end,
		ghost = function()
			local v197 = v35()

			if not v197 then
				return
			end

			for _, descendant in ipairs(v197:GetDescendants()) do
				if descendant:IsA("BasePart") and descendant.CanCollide then
					descendant.CanCollide = false
				end
			end
		end,
		place = function(p38, p39)
			local v200 = v36()

			if not v200 then
				return false
			end

			if typeof(p39) == "Vector3" and (Vector3.new(p39.X, 0, p39.Z) - Vector3.new(p38.X, 0, p38.Z)).Magnitude > 0.1 then
				v200.CFrame = CFrame.lookAt(p38, Vector3.new(p39.X, p38.Y, p39.Z))
			else
				v200.CFrame = CFrame.new(p38) * (v200.CFrame - v200.Position)
			end

			pcall(function()
				v200.AssemblyLinearVelocity = Vector3.zero
				v200.AssemblyAngularVelocity = Vector3.zero
			end)

			return true
		end,
		speed = function()
			return math.max(v32(t2.tpSpeed, 50) * t14.factor, 16)
		end
	}

	local function v201(p40)
		if type(p40) ~= "function" then
			return typeof(p40) == "Vector3" and p40 or nil
		end

		local ok, result = pcall(p40)

		return ok and typeof(result) == "Vector3" and result or nil
	end

	t14.to = function(p41, p42, p43)
		local v204 = v36()
		local v205 = v201(p41)

		if not v204 or not v205 then
			return false
		end

		local v206 = p42 or 3
		local Magnitude = (v204.Position - v205).Magnitude

		if Magnitude <= v206 then
			return true
		end

		if v32(t13.attr("RoofGun"), 0) ~= 0 then
			t11.fetch("Weapon", 3, "Dismount")
			task.wait(0.2)
		end

		t14.token += 1

		local token = t14.token

		t14.trips += 1

		if v24("instantTp") or Magnitude < 6 then
			t14.place(v205, p43)

			return true
		end

		t14.busy = true

		local now = os.clock()
		local v210 = now

		while t1.alive and t14.token == token and os.clock() - v210 < 25 do
			local v211 = v36()
			local v212 = v201(p41)

			if not v211 or not v212 or not t13.ok() then
				break
			end

			local now2 = os.clock()
			local v214 = t14.speed() * math.min(now2 - now, 0.1)

			now = now2

			local v215 = v212 - v211.Position

			t14.ghost()

			if v215.Magnitude <= math.max(v214, v206) then
				t14.place(v212, p43)

				break
			end

			t14.place(v211.Position + v215.Unit * v214, p43)
			RunService.Heartbeat:Wait()
		end

		if t14.token == token then
			t14.busy = false

			if Magnitude > 20 then
				task.delay(0.45, function()
					local v216 = v36()
					local v217 = v201(p41)

					if not v216 or not v217 or t14.token ~= token then
						return
					end

					local Magnitude2 = (v216.Position - v217).Magnitude

					if math.max(v206 + 10, 14) < Magnitude2 then
						t14.pushbacks += 1
						t14.factor = math.max(t14.factor * 0.75, 0.3)
						t6.add("The game pulled me back, slowing down to " .. math.floor(t14.speed()) .. " speed", "pushback" .. t14.pushbacks)
					elseif t14.factor < 1 then
						t14.factor = math.min(t14.factor * 1.03, 1)
					end
				end)
			end
		end

		return t14.token == token
	end

	do
		t14.text = function()
			local trips = t14.trips
			local pushbacks = t14.pushbacks

			return "Moves: " .. trips .. " | Pulled Back: " .. pushbacks .. " | Speed: " .. math.floor(t14.speed()) .. (t14.factor < 1 and " (slowed down to stay safe)" or "")
		end
	end

	t14.posOf = function(p44)
		if typeof(p44) ~= "Instance" then
			return nil
		end

		local ok, result = pcall(function()
			if p44:IsA("BasePart") then
				return p44.Position
			end

			if p44:IsA("Model") then
				return p44:GetPivot().Position
			end

			if p44:IsA("Attachment") then
				return p44.WorldPosition
			end

			local BasePart = p44:FindFirstChildWhichIsA("BasePart", true)

			return BasePart and BasePart.Position or nil
		end)
		local v224 = ok and result or nil

		return v224
	end
	t14.beside = function(p45, p46)
		local function v225()
			local v226 = t14.posOf(p45)
			local v227 = v36()

			if not v226 or not v227 then
				return nil
			end

			local vector3 = Vector3.new(v227.Position.X - v226.X, 0, v227.Position.Z - v226.Z)

			return v226 + (vector3.Magnitude > 0.5 and vector3.Unit or Vector3.new(1, 0, 0)) * (p46 or 4) + Vector3.new(0, 1.5, 0)
		end

		return v225
	end

	do
		t14.dist = function(p47)
			local v229 = t14.posOf(p47)
			local v230 = v36()

			if v229 and v230 then
				return (v229 - v230.Position).Magnitude
			end

			return math.huge
		end
	end

	t15 = {
		all = setmetatable({}, {
			__mode = "k"
		}),
		track = function(p48)
			if p48:IsA("ProximityPrompt") then
				t15.all[p48] = true
			end
		end,
		init = function()
			if t15.ready then
				return
			end

			t15.ready = true
			task.spawn(function()
				local descendants = workspace:GetDescendants()

				for i, descendant in ipairs(descendants) do
					t15.track(descendant)

					if i % 4000 == 0 then
						task.wait()
					end
				end
			end)
			v27(workspace.DescendantAdded, t15.track)
		end
	}

	do
		t15.kind = function(p49)
			local attribute = p49:GetAttribute("Kind")

			return type(attribute) == "string" and attribute or nil
		end
	end

	t15.list = function(p50)
		t15.init()

		local t62 = {}

		for k in pairs(t15.all) do
			if k.Parent and k:IsDescendantOf(workspace) and k.Enabled then
				local v237 = t15.kind(k)

				if v237 then
					if p50[v237] then
						table.insert(t62, k)
					end
				end
			end
		end

		local v238 = v36()

		if v238 then
			local t63 = {}

			for _, v in ipairs(t62) do
				local v242 = t14.posOf(v.Parent)

				t63[v] = v242 and (v242 - v238.Position).Magnitude or math.huge
			end

			table.sort(t62, function(p51, p52)
				return t63[p51] < t63[p52]
			end)
		end

		return t62
	end
	t15.fire = function(p53)
		if not p53 or not p53:IsA("ProximityPrompt") then
			return false
		end

		if type(fireproximityprompt) == "function" then
			if pcall(fireproximityprompt, p53) then
				return true
			end
		end

		return (pcall(function()
			p53:InputHoldBegin()
			task.wait((p53.HoldDuration or 0) + 0.1)
			p53:InputHoldEnd()
		end))
	end
	t15.use = function(p54, p55)
		if not p54 or not p54.Parent then
			return false
		end

		local MaxActivationDistance = p54.MaxActivationDistance > 0 and p54.MaxActivationDistance or 8

		if MaxActivationDistance - 1.5 < t14.dist(p54.Parent) then
			if not p55 then
				return false
			end

			t14.to(t14.beside(p54.Parent, math.clamp(MaxActivationDistance * 0.45, 2.5, 4)), 2)

			if MaxActivationDistance + 2 < t14.dist(p54.Parent) then
				return false
			end
		end

		return t15.fire(p54)
	end
	t16 = {
		wsSaved = nil,
		jpSaved = nil,
		flyMover = nil,
		step = function()
			local v244 = v126()
			local v245 = v36()

			if v244 then
				if v24("wsOn") then
					t16.wsSaved = t16.wsSaved or v244.WalkSpeed
					v244.WalkSpeed = v32(t2.ws, 30)
				elseif t16.wsSaved then
					v244.WalkSpeed = t16.wsSaved
					t16.wsSaved = nil
				end

				if v24("jpOn") then
					if t16.jpSaved == nil then
						t16.jpSaved = {
							v244.UseJumpPower,
							v244.JumpPower
						}
					end

					v244.UseJumpPower = true
					v244.JumpPower = v32(t2.jp, 50)
				elseif t16.jpSaved then
					v244.UseJumpPower = t16.jpSaved[1]
					v244.JumpPower = t16.jpSaved[2]
					t16.jpSaved = nil
				end
			end

			if v24("fly") and v245 and v244 then
				local flyMover = t16.flyMover

				if not flyMover or flyMover.Parent ~= v245 then
					local BodyVelocity = Instance.new("BodyVelocity")

					BodyVelocity.Name = "NEOXFly"
					BodyVelocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)
					BodyVelocity.Velocity = Vector3.zero
					BodyVelocity.Parent = v245
					t16.flyMover = BodyVelocity
				end

				v244.PlatformStand = true
			elseif t16.flyMover then
				pcall(function()
					t16.flyMover:Destroy()
				end)
				t16.flyMover = nil

				if v244 then
					v244.PlatformStand = false
				end
			end
		end,
		flyFrame = function()
			local flyMover = t16.flyMover

			if not v24("fly") or not flyMover or not flyMover.Parent then
				return
			end

			local v249 = v126()
			local vector3 = Vector3.zero

			if v249 and v249.MoveDirection.Magnitude > 0 then
				local LookVector = workspace.CurrentCamera.CFrame.LookVector
				local MoveDirection = v249.MoveDirection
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

			local velocity = vector3.Magnitude > 0 and vector3.Unit * v32(t2.flySpeed, 60)

			flyMover.Velocity = velocity or Vector3.zero
		end
	}

	do
		t16.noclipFrame = function()
			if v24("noclip") then
				t14.ghost()
			elseif v24("fly") then
				t14.ghost()

				return
			end
		end
	end

	do
		t16.jump = function()
			if v24("infJump") then
				local v255 = v126()

				if v255 then
					v255:ChangeState(Enum.HumanoidStateType.Jumping)
				end
			end
		end
	end

	t17 = {}
	t18 = {}
	t19 = {}
	t20 = {
		note = "Off",
		cache = nil,
		cacheAt = 0
	}
	t21 = {
		note = "Off"
	}
	v60 = function(p56)
		return t2[p56] == true
	end
	t22 = {
		owner = nil,
		untilT = 0,
		tool = false,
		note = "Idle"
	}
	t22.claim = function(p57, p58, p59)
		if t22.owner and t22.owner ~= p57 and os.clock() < t22.untilT then
			return false
		end

		local now = os.clock()
		local v257 = p58 or 6

		t22.owner = p57
		t22.untilT = now + v257
		t22.tool = p59 == true

		return true
	end
	t22.free = function(p60)
		if t22.owner == p60 then
			t22.owner = nil
			t22.tool = false
		end
	end
	t22.busy = function(p61)
		return t22.owner ~= nil and t22.owner ~= p61 and os.clock() < t22.untilT
	end
	t22.toolBusy = function()
		return t22.owner ~= nil and t22.tool and os.clock() < t22.untilT
	end
	t23 = {
		equip = function(p62)
			if t13.tool() == p62 then
				return true
			end

			t11.fire("Items", "Equip", p62)

			local now = os.clock()

			repeat
				if not (os.clock() - now < 1.5) then
					return t13.tool() == p62
				end

				task.wait(0.05)
			until t13.tool() == p62

			return true
		end
	}

	do
		local t64 = {
			"GoldenMinigun",
			"LMG",
			"Riftcaster",
			"Comet",
			"TommyGun",
			"BurstCarbine",
			"Rifle",
			"Shotgun",
			"PocketUzi",
			"DualPistols",
			"Revolver",
			"GrenadeLauncher"
		}

		v63 = function(p63)
			return Items.ById and Items.ById[p63] or nil
		end
		v64 = function(p64)
			local v260 = v63(p64)

			return v260 ~= nil and v260.Weapon ~= nil and p64 ~= "Dynamite" and p64 ~= "FlareGun"
		end
		t24 = {
			note = "Off",
			shotAt = setmetatable({}, {
				__mode = "k"
			}),
			origShoot = nil,
			dead = function(p65)
				if not p65 or not p65.Parent then
					return true
				end

				if not p65:GetAttribute("Corpse") then
					if p65:GetAttribute("Dead") ~= true and p65:GetAttribute("Action") ~= "Dead" then
						local attribute = p65:GetAttribute("Health")

						if type(attribute) == "number" and attribute <= 0 then
							return true
						end

						local Humanoid = p65:FindFirstChildOfClass("Humanoid")

						return Humanoid ~= nil and Humanoid.Health <= 0
					end
				end

				return true
			end
		}
		t25 = {
			note = "Off",
			wait = setmetatable({}, {
				__mode = "k"
			}),
			cues = function(p66)
				local t65 = {}

				if p66:GetAttribute("IDWrongPhoto") == true then
					table.insert(t65, "Wrong Photo")
				end

				if p66:GetAttribute("IDMissingPhoto") == true then
					table.insert(t65, "No Photo")
				end

				if p66:GetAttribute("IDHeadSpin") then
					table.insert(t65, "Spinning Head")
				end

				if p66:GetAttribute("IDRumbleLuggage") then
					table.insert(t65, "Moving Luggage")
				end

				if p66:HasTag("TutorialAnomaly") then
					table.insert(t65, "Tutorial Anomaly")
				end

				local attribute = p66:GetAttribute("IDAge")

				if type(attribute) == "number" and (attribute < 1 or attribute > 120) then
					table.insert(t65, "Impossible Age " .. tostring(attribute))
				end

				return t65
			end,
			list = function()
				local t66 = {}

				for _, v in ipairs(CollectionService:GetTagged("PassengerID")) do
					if v:IsA("Model") and v:IsDescendantOf(workspace) and not t24.dead(v) then
						table.insert(t66, v)
					end
				end

				return t66
			end,
			pending = function(p67)
				return p67:GetAttribute("IDEnabled") == true and p67:GetAttribute("IDChecked") ~= true and p67:GetAttribute("Hostile") ~= true
			end
		}
		t24.kind = function(p68)
			if p68 and p68:IsA("Model") then
				if not Players:GetPlayerFromCharacter(p68) then
					local PortalAliens = workspace:FindFirstChild("PortalAliens")
					local PortalHarvester = workspace:FindFirstChild("PortalHarvester")

					if PortalAliens and p68:IsDescendantOf(PortalAliens) or PortalHarvester and (p68 == PortalHarvester or p68:IsDescendantOf(PortalHarvester)) then
						return "Event"
					end

					if p68:GetAttribute("Hostile") == true or p68:GetAttribute("LassoWasHostile") == true or p68:HasTag("JumperAnomaly") then
						return "Anomaly"
					end

					local PassengerID = p68:HasTag("PassengerID") or p68:GetAttribute("ShootOwner") == "PassengerService" or p68:GetAttribute("NPCClass") == "Passenger"

					if p68:HasTag("AnimatedTrainAnomaly") and not PassengerID then
						return "Anomaly"
					end

					local Chasers = workspace:FindFirstChild("Chasers")

					if p68:GetAttribute("EnemyType") or Chasers and p68:IsDescendantOf(Chasers) then
						return "Chaser"
					end

					if PassengerID and p68:GetAttribute("IDChecked") ~= true and #t25.cues(p68) > 0 then
						return "Suspect"
					end

					return nil
				end
			end

			return nil
		end
		t24.isBad = function(p69)
			if typeof(p69) == "Instance" then
				if p69:IsA("Model") then
					local v272 = t24.kind(p69)

					return v272 == "Anomaly" or v272 == "Chaser" or v272 == "Event" or v272 == "Suspect"
				end
			end

			return false
		end
		t24.allowed = function(p70)
			if not p70 then
				return false
			end

			if p70 == "Suspect" then
				return v24("shootSuspects")
			end

			if p70 == "Event" then
				local v273 = v60("eventAura")

				if not v273 then
					v273 = (t2.auraTargets or {})["Event Monsters"] == true
				end

				return v273
			end

			local auraTargets = t2.auraTargets or {}

			if next(auraTargets) == nil then
				return true
			end

			local Anomalies2 = p70 == "Anomaly" and auraTargets.Anomalies or p70 == "Chaser" and auraTargets.Chasers

			return Anomalies2 or false
		end
		t24.aimPart = function(p71)
			local TrainSellGasRender = p71:FindFirstChild("TrainSellGasRender")

			for _, v in ipairs({
				p71,
				TrainSellGasRender
			}) do
				if not v then
					continue
				end

				for _, v2 in ipairs({
					"Head",
					"UpperTorso",
					"Torso",
					"HumanoidRootPart"
				}) do
					local v281 = v:FindFirstChild(v2)

					if v281 and v281:IsA("BasePart") then
						return v281
					end
				end
			end

			if p71.PrimaryPart then
				return p71.PrimaryPart
			end

			return p71:FindFirstChildWhichIsA("BasePart", true)
		end
		t24.candidates = function()
			local t67 = {}
			local t68 = {}

			local function v284(p72)
				if p72 and p72:IsA("Model") and not t68[p72] then
					t68[p72] = true
					table.insert(t67, p72)
				end
			end

			for _, v in ipairs(CollectionService:GetTagged("Shootable")) do
				v284(v)
			end

			for _, v in ipairs({
				"AnimatedTrainAnomaly",
				"JumperAnomaly"
			}) do
				for _, v2 in ipairs(CollectionService:GetTagged(v)) do
					v284(v2)
				end
			end

			for _, v in ipairs({
				"Chasers",
				"PortalAliens"
			}) do
				local v293 = workspace:FindFirstChild(v)

				if v293 then
					for _, child in ipairs(v293:GetChildren()) do
						v284(child)
					end
				end
			end

			local PortalHarvester = workspace:FindFirstChild("PortalHarvester")

			if PortalHarvester and PortalHarvester:IsA("Model") then
				v284(PortalHarvester)
			end

			return t67
		end
		t24.params = function()
			local filterDescendantsInstances = { workspace.CurrentCamera }
			local CombatFx = workspace:FindFirstChild("CombatFx")

			if CombatFx then
				table.insert(filterDescendantsInstances, CombatFx)
			end

			for _, player in ipairs(Players:GetPlayers()) do
				if player.Character then
					table.insert(filterDescendantsInstances, player.Character)
				end
			end

			local raycastParams = RaycastParams.new()

			raycastParams.FilterType = Enum.RaycastFilterType.Exclude
			raycastParams.FilterDescendantsInstances = filterDescendantsInstances
			raycastParams.IgnoreWater = true

			return raycastParams
		end
		t24.visible = function(p73, p74, p75)
			if not workspace.CurrentCamera then
				return false
			end

			local Position = workspace.CurrentCamera.CFrame.Position
			local v303 = p74.Position - Position
			local hit = workspace:Raycast(Position, v303.Unit * (v303.Magnitude + 3), p75)

			if not hit then
				return true
			end

			if hit.Instance:IsDescendantOf(p73) then
				return true
			end

			return hit.Distance >= v303.Magnitude - 4
		end
		t24.inFov = function(p76, p77)
			if not p77 or p77 <= 0 then
				return true
			end

			local v305, v306 = workspace.CurrentCamera:WorldToViewportPoint(p76.Position)

			if v306 and not (v305.Z <= 0) then
				local v307

				if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
					v307 = workspace.CurrentCamera.ViewportSize / 2
				else
					local mouseLocation = UserInputService:GetMouseLocation()

					v307 = Vector2.new(mouseLocation.X, mouseLocation.Y - GuiService:GetGuiInset().Y)
				end

				return (Vector2.new(v305.X, v305.Y) - v307).Magnitude <= p77
			end

			return false
		end
		t24.pick = function(p78, p79)
			local v309 = v36()

			if not v309 then
				return nil
			end

			local v310 = p78 and 400

			v310 = v310 or v32(t2.auraRange, 250)

			local v311 = t24.params()
			local auraPriority = t2.auraPriority
			local v313
			local v314
			local v315

			for _, v in ipairs(t24.candidates()) do
				local v318 = t24.kind(v)

				if t24.allowed(v318) then
					if not t24.dead(v) then
						local v319 = t24.aimPart(v)

						if v319 then
							local Magnitude = (v319.Position - v309.Position).Magnitude

							if Magnitude <= v310 and t24.inFov(v319, p79) and (v24("wallbang") or t24.visible(v, v319, v311)) then
								local v321 = v32(v:GetAttribute("Health"), 100)
								local v322

								if auraPriority == "Closest" then
									v322 = Magnitude
								elseif auraPriority == "Lowest Health" then
									v322 = v321 + Magnitude * 0.01
								elseif auraPriority == "Highest Health" then
									v322 = -v321 + Magnitude * 0.01
								else
									local v323 = v318 == "Anomaly" and 40

									v322 = Magnitude - (v323 or 0) - (v318 == "Event" and 20 or 0)
								end

								if not v314 or v322 < v314 then
									v313 = v
									v314 = v322
									v315 = v319
								end
							end
						end
					end
				end
			end

			return v313, v315
		end
		t24.cached = function()
			local cache = t24.cache

			if cache and os.clock() - cache.at < 0.15 then
				if cache.t and not t24.dead(cache.t) and cache.part and cache.part.Parent then
					return cache.t, cache.part
				end
			end

			local v325, v326 = t24.pick(false)

			t24.cache = {
				t = v325,
				part = v326,
				at = os.clock()
			}

			return v325, v326
		end
		t24.loadedGun = function(p80)
			for _, v in ipairs(t64) do
				if v == p80 or not (t13.owned(v) >= 1) then
					continue
				end

				if not v64(v) then
					continue
				end

				local v329 = t13.attr("Ammo_" .. v)

				if type(v329) ~= "number" or v329 > 0 then
					return v
				end
			end

			return nil
		end
		t24.ctrl = function()
			return t9.get("WeaponController")
		end
		t24.hook = function()
			local v330 = t24.ctrl()

			if not v330 or t24.origShoot or type(rawget(v330, "Shoot")) ~= "function" then
				return
			end

			local origShoot = rawget(v330, "Shoot")

			t24.origShoot = origShoot
			v330.Shoot = function(p81, p82, p83, p84, ...)
				if t1.alive and v24("silentAim") and p84 == nil then
					local ok, result, result2 = pcall(t24.pick, true, v32(t2.silentFov, 0))
					local CurrentCamera = workspace.CurrentCamera

					if ok and result and result2 and CurrentCamera then
						p84 = (result2.Position - CurrentCamera.CFrame.Position).Unit
						p82 = nil
					end
				end

				return origShoot(p81, p82, p83, p84, ...)
			end
		end
		t24.unhook = function()
			local WeaponController = t9.cache.WeaponController

			if WeaponController then
				if t24.origShoot then
					WeaponController.Shoot = t24.origShoot
				end
			end

			t24.origShoot = nil
		end
		t24.shootableOf = function(p85)
			while true do
				if not p85 then
					return nil
				end

				if p85 == workspace then
					return nil
				end

				if p85:IsA("Model") then
					if p85:HasTag("Shootable") then
						break
					end
				end

				p85 = p85.Parent
			end

			return p85
		end
		t24.blocked = function(p86, p87)
			local hit = workspace:Raycast(p87.CFrame.Position, p87.CFrame.LookVector * 400, t24.params())
			local v338 = hit and t24.shootableOf(hit.Instance)

			return v338 ~= nil and v338 ~= p86
		end
		t24.mounted = function()
			return t10.get("Mounted", false) == true or v32(t13.attr("RoofGun"), 0) ~= 0
		end
		t24.bestGun = function()
			for _, v in ipairs(t64) do
				if t13.owned(v) >= 1 then
					return v
				end
			end

			return nil
		end
		t24.equipGun = function()
			if not t24.mounted() then
				if not v64(t13.tool()) then
					local v341 = t24.bestGun()

					if not v341 or v31("equipgun", 1.5) then
						return false
					end

					return t23.equip(v341)
				end
			end

			return true
		end
		t24.reload = function()
			local v342 = t24.ctrl()

			if v342 then
				if not v31("reload", 0.6) then
					if t24.mounted() then
						local v343 = v32(t10.get("RoofAmmo", -1), -1)
						local v344 = v32(t10.get("RoofMagazine", 0), 0)

						if v344 > 0 and v343 >= 0 and v343 < v344 then
							pcall(v342.ReloadEarly, v342)
						end

						return
					end

					local v345 = v32(t10.get("Ammo", -1), -1)
					local v346 = v32(t10.get("Magazine", 0), 0)

					if v346 > 0 and v345 >= 0 and v345 < v346 then
						pcall(v342.ReloadEarly, v342)
					end

					return
				end
			end
		end
		t24.track = function()
			for k, v in pairs(t24.shotAt) do
				if t24.dead(k) then
					if os.clock() - v < 4 then
						t1.kills += 1
					end

					t24.shotAt[k] = nil
				elseif os.clock() - v > 12 then
					t24.shotAt[k] = nil
				end
			end
		end
		t24.step = function()
			t24.track()

			if v60("silentAim") or v24("silentAim") then
				t24.hook()
			end

			if not v60("killAura") then
				t24.note = "Off"

				return
			end

			if not t13.ok() then
				t24.note = "Waiting until I can fight"

				return
			end

			if t22.toolBusy() then
				t24.note = "Paused while " .. tostring(t22.note)

				return
			end

			local v349, v350 = t24.cached()

			if not v349 then
				t24.note = "No monsters in range"

				if v60("autoReload") and not t24.mounted() then
					t24.reload()
				end

				return
			end

			if v60("autoEquip") then
				t24.equipGun()
			end

			if not t24.mounted() then
				if not v64(t13.tool()) then
					t24.note = "Hold a gun so I can shoot"

					return
				end
			end

			if v60("autoReload") then
				if t24.mounted() and v32(t10.get("RoofAmmo", 1), 1) <= 0 or not t24.mounted() and v32(t10.get("Ammo", 1), 1) <= 0 then
					if v24("gunSwap") then
						if not t24.mounted() then
							local v351 = t24.loadedGun(t13.tool())

							if v351 and not v31("gunswap", 0.4) then
								t23.equip(v351)
								t24.note = "Swapped to a loaded " .. v351

								return
							end
						end
					end

					t24.note = "Reloading"
					t24.reload()

					return
				end
			end

			local v352 = t24.ctrl()

			if not v352 or not workspace.CurrentCamera then
				t24.note = "Waiting for the gun system"

				return
			end

			local Unit = (v350.Position - workspace.CurrentCamera.CFrame.Position).Unit

			if t24.mounted() or t24.blocked(v349, workspace.CurrentCamera) then
				pcall(function()
					workspace.CurrentCamera.CFrame = CFrame.lookAt(workspace.CurrentCamera.CFrame.Position, v350.Position)
				end)
			end

			local origShoot = t24.origShoot or rawget(v352, "Shoot")

			if type(origShoot) == "function" then
				pcall(origShoot, v352, nil, nil, Unit)
				t24.shotAt[v349] = os.clock()
				t24.note = "Shooting " .. (t24.kind(v349) or "Monster") .. " (" .. math.floor(t14.dist(v349)) .. " studs)"
			end
		end
		t25.front = function(p88)
			local function v355()
				local Head = p88:FindFirstChild("Head") or t24.aimPart(p88)

				if not Head then
					return nil
				end

				local CFrame_ = Head.CFrame
				local vector3 = Vector3.new(CFrame_.LookVector.X, 0, CFrame_.LookVector.Z)

				if vector3.Magnitude < 0.1 then
					vector3 = Vector3.new(1, 0, 0)
				end

				return Head.Position + vector3.Unit * 4.5 - Vector3.new(0, 1.2, 0)
			end

			return v355
		end
		t25.step = function()
			if not v60("autoApprove") then
				t25.note = "Off"

				return
			end

			if not t13.ok() then
				return
			end

			if not v36() then
				return
			end

			local v359
			local v360
			local n2 = 0

			for _, v in ipairs(t25.list()) do
				if t25.pending(v) then
					if #t25.cues(v) > 0 then
						n2 += 1
					elseif not t25.wait[v] or not (os.clock() < t25.wait[v]) then
						local v364 = t14.dist(v)

						if not v360 or v364 < v360 then
							v359 = v
							v360 = v364
						end
					end
				end
			end

			if not v359 then
				t25.note = n2 > 0 and n2 .. " suspicious passenger(s) left alone" or "No passengers waiting"

				return
			end

			local v365 = tostring(v359:GetAttribute("IDName") or "Passenger")

			if v360 > 12 then
				if not v60("approveTp") then
					t25.note = "Walk near " .. v365 .. " to check their ticket"

					return
				end

				if not t22.claim("pass", 8) then
					return
				end

				t22.note = "checking a ticket"
				t25.note = "Going to " .. v365
				t14.to(t25.front(v359), 2, t14.posOf(v359))
				t22.free("pass")

				if t14.dist(v359) > 13 then
					t25.wait[v359] = os.clock() + 3

					return
				end
			end

			t25.note = "Checking " .. v365
			t11.fire("Weapon", "InspectTicket", v359)
			task.wait(0.35)

			local BagCheck = t11.fetch("BagCheck", 6, "MarkPassengerSafe", v359)

			if type(BagCheck) == "table" and BagCheck.Ok then
				t1.approved += 1
				t25.note = "Approved " .. v365
				t6.add("Approved " .. v365, "pass" .. t1.approved)

				return
			end

			if v359:GetAttribute("IDChecked") == true then
				t1.approved += 1
				t25.note = "Approved " .. v365
				t6.add("Approved " .. v365, "pass" .. t1.approved)
			else
				t25.wait[v359] = os.clock() + 8
				t25.note = "Could not approve " .. v365 .. (type(BagCheck) == "table" and BagCheck.Reason and " (" .. tostring(BagCheck.Reason) .. ")" or "")
			end
		end
		t26 = {
			note = "Off",
			live = nil,
			liveAt = 0,
			skip = {},
			magicDone = {},
			CATS = {
				"Better Guns",
				"Run Upgrades",
				"Train Add-Ons",
				"Magician Perks",
				"Bandages When Hurt",
				"Repairs When Broken"
			}
		}

		local t69 = {
			"DeadeyeII",
			"Deadeye",
			"FanHammer",
			"QuickHands",
			"ThickSkin",
			"SecondWind",
			"BountyHunter",
			"Overdrive",
			"NightOwl",
			"CursedCoin"
		}

		t26.cats = function()
			local upgradeCats = t2.upgradeCats or {}

			if next(upgradeCats) == nil then
				local t70 = {}

				for _, cat in ipairs(t26.CATS) do
					t70[cat] = true
				end

				return t70
			end

			return upgradeCats
		end
		t26.items = function(p89)
			local Economy

			if p89 or not t26.live then
				Economy = t11.fetch("Economy", 6, "GetShop")
			else
				if os.clock() - t26.liveAt < 4 then
					return t26.live
				end

				Economy = t11.fetch("Economy", 6, "GetShop")
			end

			if type(Economy) == "table" and type(Economy.Items) == "table" then
				local Items2 = Economy.Items
				local now = os.clock()

				t26.live = Items2
				t26.liveAt = now
			end

			return t26.live
		end
		t26.stall = function(p90)
			local Station = workspace:FindFirstChild("Station")

			for _, v in ipairs(t15.list({
				Stall = true
			})) do
				if v:GetAttribute("Stall") == p90 and not v:GetAttribute("TraderVisit") and (not Station or v:IsDescendantOf(Station)) then
					return v
				end
			end

			return nil
		end
		t26.rank = function(p91)
			for i, v in ipairs(t64) do
				if v == p91 then
					return i
				end
			end

			return 99
		end
		t26.myBest = function()
			local n3 = 99

			for i, v in ipairs(t64) do
				if t13.owned(v) >= 1 and i < n3 then
					n3 = i
				end
			end

			return n3
		end
		t26.gunCount = function()
			local n4 = 0

			for _, v in ipairs(t64) do
				if t13.owned(v) >= 1 then
					n4 += 1
				end
			end

			return n4
		end
		t26.crewHurt = function()
			for _, player in ipairs(Players:GetPlayers()) do
				local v388 = v32(player:GetAttribute("Health"), 100)
				local v389 = math.max(v32(player:GetAttribute("MaxHealth"), 100), 1)

				if player:GetAttribute("Dead") ~= true and v388 / v389 < 0.6 then
					return true
				end
			end

			return false
		end
		t26.candidates = function(p92)
			local v390 = t26.cats()
			local t71 = {}
			local v392 = t26.myBest()
			local v393 = t12.station()
			local Items2 = Shop.Items or {}

			for _, v in ipairs(Items2) do
				local v397 = p92[v.Id]

				if type(v) == "table" then
					if not (type(v397) ~= "table" or v.TraderOnly or v397.RobuxKey or v397.Owned or t26.skip[v.Id .. ":" .. v393]) then
						local v398 = v397.Ok ~= false or v397.Reason == "TooFar" or v397.Reason == "NoMoney"
						local v399 = v32(v397.Price, v32(v.Price, 0))
						local v400 = type(v397.Level) == "number" and type(v397.MaxLevel) == "number" and v397.Level >= v397.MaxLevel
						local n5
						local v402

						if v398 and not v400 then
							if v.Effect == "GiveWeapon" and v64(v.Arg) and v390["Better Guns"] then
								local v403 = t26.rank(v.Arg)

								if v403 < v392 and t13.owned(v.Arg) < 1 then
									n5 = 1
									v402 = v403
								elseif v24("gunSwap") and t13.owned(v.Arg) < 1 and t26.gunCount() < 2 then
									v402 = 50 + v399
									n5 = 1
								end
							elseif v.Stall == "Perks" and v390["Run Upgrades"] then
								n5 = 2
								v402 = v399
							elseif v.Stall == "AddOns" and v390["Train Add-Ons"] then
								n5 = 3
								v402 = v399
							elseif v.Id == "HealthKit" and v390["Bandages When Hurt"] and t26.crewHurt() then
								n5 = 0
								v402 = 0
							elseif v.Id == "Repair" and v390["Repairs When Broken"] then
								n5 = 0
								v402 = 1
							end
						end

						if n5 then
							table.insert(t71, {
								it = v,
								price = v399,
								cat = n5,
								score = v402
							})
						end
					end
				end
			end

			table.sort(t71, function(p93, p94)
				if p93.cat == p94.cat then
					return p93.score < p94.score
				end

				return p93.cat < p94.cat
			end)

			return t71
		end
		t26.goTo = function(p95)
			if t14.dist(p95.Parent) > 7 then
				t14.to(t14.beside(p95.Parent, 4), 2)
			end
		end
		t26.magic = function(p96)
			local v404 = t12.station()

			if not p96 and (t26.magicDone[v404] or not t26.cats()["Magician Perks"]) then
				return false
			end

			local Magician = t26.stall("Magician")

			if not Magician then
				return false
			end

			if not t22.claim("upgrade", 12) then
				return true
			end

			t22.note = "visiting the Magician"
			t26.note = "Visiting the Magician"
			t26.goTo(Magician)

			local Economy = t11.fetch("Economy", 6, "MagicOpen")

			t26.magicDone[v404] = true

			if type(Economy) == "table" and Economy.Ok and not Economy.Spent and type(Economy.Ids) == "table" and #Economy.Ids > 0 then
				local v407 = Economy.Ids[1]
				local magicIds = t2.magicFirst and t26.magicIds and t26.magicIds[t2.magicFirst]

				if magicIds and table.find(Economy.Ids, magicIds) then
					v407 = magicIds
				else
					for _, v in ipairs(t69) do
						if table.find(Economy.Ids, v) then
							v407 = v

							break
						end
					end
				end

				local Economy2 = t11.fetch("Economy", 6, "MagicPick", v407)

				if type(Economy2) ~= "table" or Economy2.Ok ~= false then
					t1.magic += 1
					t26.note = "Magician gave me " .. tostring(v407)
					t6.add("Picked " .. tostring(v407) .. " from the Magician", "magic" .. t1.magic)
				end
			end

			t22.free("upgrade")

			return true
		end
	end

	t26.step = function()
		if not v60("autoUpgrade") then
			t26.note = "Off"

			return
		end

		if not t12.atStation() or t12.attr("DepartAt") ~= nil then
			t26.note = "Shops open at the next station"

			return
		end

		if not t13.ok() or v31("upgrade", 1.2) then
			return
		end

		local v412 = t26.items(false)

		if type(v412) ~= "table" then
			t26.note = "Waiting for the shop"

			return
		end

		local v413 = t12.station()

		for _, v in ipairs(t26.candidates(v412)) do
			local v416 = t13.cash() - v.price

			if v32(t2.upKeep, 0) <= v416 then
				local v417 = t26.stall(v.it.Stall)

				if not v417 then
					continue
				end

				if not t22.claim("upgrade", 12) then
					return
				end

				t22.note = "shopping for upgrades"
				t26.busyAt = os.clock()

				local v418 = tostring(v.it.Name or v.it.Id)

				t26.note = "Buying " .. v418
				t26.goTo(v417)

				local Economy = t11.fetch("Economy", 6, "Buy", v.it.Id)

				t26.liveAt = 0

				if type(Economy) == "table" and Economy.Ok then
					t1.upgrades += 1
					t26.note = "Bought " .. v418
					t6.add("Bought " .. v418 .. " for " .. v.price, "upg" .. t1.upgrades)
				else
					t26.skip[v.it.Id .. ":" .. v413] = true
					t26.note = "Could not buy " .. v418 .. (type(Economy) == "table" and Economy.Reason and " (" .. tostring(Economy.Reason) .. ")" or "")
				end

				t22.free("upgrade")

				return
			end
		end

		if t26.magic() then
			return
		end

		t26.note = "Nothing worth buying here"
	end
	t27 = {
		note = "Off"
	}
	t27.cfg = function()
		if not t27.c then
			local Buildables = t7.config("Buildables")

			t27.c = Buildables or {}

			local Shared = Game and Game:FindFirstChild("Shared")

			t27.bp = t7.mod(Shared and Shared:FindFirstChild("BuildPlacement")) or {}
		end

		return t27.c, t27.bp
	end
	t27.step = function()
		if not v60("autoBuild") then
			t27.note = "Off"

			return
		end

		if t13.ok() then
			if not v31("build", 1) then
				local v422, v423 = t27.cfg()

				if type(v422.Order) ~= "table" or type(v423.Available) ~= "function" then
					return
				end

				local v424 = t12.model()

				if not v424 then
					return
				end

				for _, v in ipairs(v422.Order) do
					if t13.owned(v) >= 1 then
						local ById = v422.ById and v422.ById[v] or {}

						for _, child in ipairs(v424:GetChildren()) do
							local ok, result = pcall(v423.Available, child, v)
							local Floor = child:FindFirstChild("Floor")

							if not ok or not result or not Floor then
								continue
							end

							local Position = Floor.Position

							if ById.Kind == "Roof" then
								local ok2, result2 = pcall(v423.RoofFrame, child)

								if ok2 and result2 then
									Position = result2.Position
								end
							end

							local ok2, result2 = pcall(v423.Point, child, Position)

							if not ok2 then
								continue
							end

							if typeof(result2) ~= "Vector3" then
								continue
							end

							if not t22.claim("build", 12, true) then
								return
							end

							t22.note = "building on the train"

							local v438 = tostring(ById.Name or v)

							t27.note = "Placing " .. v438
							t14.to(result2 + Vector3.new(0, 2.5, 0), 2)

							if t23.equip(v) then
								if t11.fetch("Items", 6, "PlaceBuildable", child, result2) then
									t1.builds += 1
									t27.note = "Placed " .. v438 .. " on " .. tostring(child.Name)
									t6.add("Placed " .. v438, "build" .. t1.builds)
								else
									t27.note = "Could not place " .. v438
								end
							end

							t22.free("build")

							return
						end

						t27.note = "No free spot for " .. tostring(ById.Name or v)
					end
				end

				return
			end
		end
	end
	t28 = {
		note = "Off"
	}
	t28.step = function()
		if not v60("autoRoof") then
			t28.note = "Off"

			return
		end

		local v439 = t12.state()

		if t24.mounted() then
			t28.note = "Manning the roof gun"

			if not (v439 ~= "Station" and v439 ~= "Ended" or v31("dismount", 3)) then
				t11.fetch("Weapon", 3, "Dismount")
			end

			return
		end

		if v439 == "Station" or v439 == "Ended" or not t13.ok() or t22.busy("roof") or v31("roof", 4) then
			return
		end

		local v440 = t15.list({
			RoofGun = true
		})[1]

		if not v440 then
			t28.note = "No roof gun on the train"

			return
		end

		if not t22.claim("roof", 6) then
			return
		end

		t22.note = "getting on the roof gun"
		t28.note = "Getting on the roof gun"
		t15.use(v440, true)
		t22.free("roof")
	end
	t29 = {
		note = "Off",
		parts = function()
			if not t29.cp then
				local v441 = Game
				local mod, CoalParts

				if v441 then
					local Shared = Game:FindFirstChild("Shared")

					mod = t7.mod
					CoalParts = Shared and Shared:FindFirstChild("CoalParts")
				else
					mod = t7.mod
					CoalParts = v441
				end

				t29.cp = mod(CoalParts) or {}
			end

			return t29.cp
		end,
		need = function()
			if t12.attr("NeedsDepartureCoal") ~= true then
				if not t12.attr("NextLegCoalMissing") then
					local v445 = v32(t12.attr("TenderCoal"), -1)
					local v446 = v32(t12.attr("TenderMax"), 0)
					local v447 = v445 >= 0 and v446 > 0

					return v447 and v445 / v446 < 0.5
				end
			end

			return true
		end,
		found = function()
			local v448
			local v449

			for _, v in ipairs({
				"Train",
				"Station"
			}) do
				local v452 = workspace:FindFirstChild(v)

				if v452 then
					for _, descendant in ipairs(v452:GetDescendants()) do
						local attribute = descendant:GetAttribute("CoalAction")

						if attribute == "FoundCrate" or attribute == "DroppedCrate" then
							local v456 = t14.dist(descendant)

							if not v449 or v456 < v449 then
								v448 = descendant
								v449 = v456
							end
						end
					end
				end
			end

			for _, child in ipairs(workspace:GetChildren()) do
				local attribute = child:GetAttribute("CoalAction")

				if attribute == "FoundCrate" or attribute == "DroppedCrate" then
					local v460 = t14.dist(child)

					if not v449 or v460 < v449 then
						v448 = child
						v449 = v460
					end
				end
			end

			return v448, v449
		end,
		place = function()
			local v461 = t29.parts()
			local v462 = t12.model()
			local Tender = v462 and v462:FindFirstChild("Tender")
			local CoalSlots = Tender and Tender:FindFirstChild("CoalSlots")
			local Floor = Tender and Tender:FindFirstChild("Floor")

			if not CoalSlots or not Floor or type(v461.nextLayer) ~= "function" or type(v461.stackFrame) ~= "function" then
				return false
			end

			if not t23.equip("CoalCrate") then
				return false
			end

			for _, child in ipairs(CoalSlots:GetChildren()) do
				if not child:IsA("BasePart") then
					continue
				end

				local v468 = v461.nextLayer(child)

				if not v468 then
					continue
				end

				local Position = (v461.stackFrame(child, v468) * CFrame.new(0, v32(v461.Height, 1.52) / 2, 0)).Position
				local vector3 = Vector3.new(child.Position.X, Floor.Position.Y + Floor.Size.Y / 2 + 3.2, child.Position.Z)
				local vector32 = Vector3.new(Floor.Position.X - child.Position.X, 0, Floor.Position.Z - child.Position.Z)

				if vector32.Magnitude > 0.5 then
					vector3 += vector32.Unit * 3
				end

				t14.to(vector3, 1.5, Position)
				task.wait(0.15)
				t11.fire("Items", "PlaceCrate", child, v468, Position)
				task.wait(0.6)

				if t13.owned("CoalCrate") < 1 then
					return true
				end
			end

			return t13.owned("CoalCrate") < 1
		end,
		step = function()
			if not v60("autoCrate") then
				t29.note = "Off"

				return
			end

			if t13.ok() and t12.state() ~= "Ended" then
				if not v31("crate", 1.5) then
					if t13.owned("CoalCrate") >= 1 then
						if not t22.claim("crate", 15, true) then
							return
						end

						t22.note = "stacking a coal crate"
						t29.note = "Putting a coal crate in the coal room"

						if t29.place() then
							t1.crates = (t1.crates or 0) + 1
							t29.note = "Stacked a coal crate"
							t6.add("Stacked a coal crate in the coal room", "crate" .. t1.crates)
						else
							t29.note = "Could not find room for the crate"
						end

						t22.free("crate")

						return
					end

					if not t29.need() then
						t29.note = "Coal room is stocked"

						return
					end

					local v472, v473 = t29.found()

					if v472 and v473 < 200 then
						if not t22.claim("crate", 10, true) then
							return
						end

						t22.note = "picking up a coal crate"
						t29.note = "Picking up a free coal crate"
						t20.interact(v472)
						task.wait(0.5)
						t22.free("crate")

						return
					end

					if not t12.atStation() or t12.attr("DepartAt") ~= nil then
						t29.note = "Coal is low, will buy a crate at the station"

						return
					end

					local Supplies = t26.stall("Supplies")

					if not Supplies then
						t29.note = "No coal seller here"

						return
					end

					local v475 = t26.items(false)
					local Coal = type(v475) == "table" and v475.Coal or nil
					local v477 = type(Coal) == "table" and v32(Coal.Price, 20) or 20

					if type(Coal) == "table" and Coal.Ok == false and Coal.Reason ~= "TooFar" then
						t29.note = "Can't buy a crate right now (" .. tostring(Coal.Reason) .. ")"

						return
					end

					if t13.cash() < v477 then
						t29.note = "Need " .. v477 .. " cash for a coal crate"

						return
					end

					if not t22.claim("crate", 12) then
						return
					end

					t22.note = "buying a coal crate"
					t29.note = "Buying a coal crate"
					t26.goTo(Supplies)

					local Economy = t11.fetch("Economy", 6, "Buy", "Coal")

					t26.liveAt = 0

					if type(Economy) == "table" and Economy.Ok then
						t6.add("Bought a coal crate", "cratebuy" .. os.clock())
					else
						t29.note = "Could not buy a crate" .. (type(Economy) == "table" and Economy.Reason and " (" .. tostring(Economy.Reason) .. ")" or "")
					end

					t22.free("crate")

					return
				end
			end
		end
	}

	do
		t30 = {
			note = "Off",
			remote = function()
				return Game and Game:FindFirstChild("LassoAction")
			end
		}
	end

	t30.range = function()
		if not t30.rules then
			local Shared = Game and Game:FindFirstChild("Shared")

			t30.rules = t7.mod(Shared and Shared:FindFirstChild("LassoRules")) or {}
		end

		return v32(t30.rules.Range, 33)
	end
	t30.holding = function()
		return t13.attr("LassoHolding") == true
	end
	t30.held = function()
		local LassoTarget = LocalPlayer:FindFirstChild("LassoTarget")

		return LassoTarget and LassoTarget:IsA("ObjectValue") and LassoTarget.Value or nil
	end
	t30.free = function(p97)
		return not (p97:GetAttribute("LassoHolder") or p97:GetAttribute("LassoFlight") or p97:GetAttribute("LassoInFlight") or p97:GetAttribute("LassoReservedBy"))
	end
	t30.targets = function()
		local t72 = {}

		for _, v in ipairs(t24.candidates()) do
			if not t24.dead(v) and t30.free(v) then
				local v484 = t24.kind(v)

				if v484 ~= "Suspect" then
					if v484 ~= "Anomaly" then
						if v484 ~= "Chaser" and v484 ~= "Anomaly" or not v24("lassoChasers") and t24.bestGun() then
							continue
						end

						table.insert(t72, {
							model = v,
							kind = v484,
							passenger = false
						})

						continue
					end

					if not v:IsDescendantOf(t12.model() or workspace) then
						if (v484 == "Chaser" or v484 == "Anomaly") and (v24("lassoChasers") or not t24.bestGun()) then
							table.insert(t72, {
								model = v,
								kind = v484,
								passenger = false
							})
						end

						continue
					end
				end

				local insert = table.insert
				local v486 = t72

				insert(v486, {
					model = v,
					kind = "Anomaly",
					passenger = v484 == "Suspect" or v:HasTag("PassengerID")
				})
			end
		end

		for _, v in ipairs(t25.list()) do
			local v489 = false

			for _, v2 in ipairs(t72) do
				if v2.model == v then
					v489 = true

					break
				end
			end

			if not v489 then
				if t30.free(v) and v:GetAttribute("IDChecked") ~= true and (v:GetAttribute("Hostile") == true or #t25.cues(v) > 0) then
					table.insert(t72, {
						model = v,
						kind = "Anomaly",
						passenger = true
					})
				end
			end
		end

		return t72
	end

	do
		t30.clear = function(p98, p99, p100)
			local v492 = v35()
			local raycastParams = RaycastParams.new()

			raycastParams.FilterType = Enum.RaycastFilterType.Exclude

			local filterDescendantsInstances = { workspace.CurrentCamera }

			for _, player in ipairs(Players:GetPlayers()) do
				if player.Character then
					table.insert(filterDescendantsInstances, player.Character)
				end
			end

			if v492 then
				table.insert(filterDescendantsInstances, v492)
			end

			raycastParams.FilterDescendantsInstances = filterDescendantsInstances

			local v497 = p100.Position - p98
			local hit = workspace:Raycast(p98, v497.Unit * (v497.Magnitude + 2), raycastParams)

			if not hit then
				return true
			end

			if hit.Instance:IsDescendantOf(p99) then
				return true
			end

			local v499 = t24.shootableOf(hit.Instance)

			if v499 and v499 ~= p99 then
				return false
			end

			return hit.Distance >= v497.Magnitude - 1.5
		end
	end

	t30.spot = function(p101)
		local v500 = t24.aimPart(p101)

		if not v500 then
			return nil
		end

		local Position = v500.Position
		local vector3 = Vector3.new(v500.CFrame.LookVector.X, 0, v500.CFrame.LookVector.Z)

		if vector3.Magnitude < 0.1 then
			vector3 = Vector3.new(1, 0, 0)
		end

		local Unit = vector3.Unit
		local vector32 = Vector3.new(-Unit.Z, 0, Unit.X)

		for _, v in ipairs({
			Unit * 4 + Vector3.new(0, 1, 0),
			Vector3.new(0, 4.5, 0) + Unit * 2,
			vector32 * 4 + Vector3.new(0, 1, 0),
			-vector32 * 4 + Vector3.new(0, 1, 0),
			-Unit * 4 + Vector3.new(0, 1, 0),
			Vector3.new(0, 6, 0)
		}) do
			local v507 = Position + v

			if t30.clear(v507, p101, v500) then
				return v507 - Vector3.new(0, 1.5, 0)
			end
		end

		return Position + Vector3.new(0, 6, 0) - Vector3.new(0, 1.5, 0)
	end
	t30.throwDir = function()
		local v508 = v36()
		local v509 = t12.model()
		local RightVector, Unit

		if v509 then
			local ok, result, result2 = pcall(v509.GetBoundingBox, v509)

			if ok then
				local LookVector = result2.X >= result2.Z and result.LookVector or result.RightVector
				local vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)

				if vector3.Magnitude > 0.1 and v508 then
					Unit = vector3.Unit

					if (v508.Position - result.Position):Dot(Unit) < 0 then
						Unit = -Unit
					end
				else
					Unit = nil
				end

				if not Unit then
					RightVector = v508 and v508.CFrame.RightVector or Vector3.new(1, 0, 0)
					Unit = Vector3.new(RightVector.X, 0, RightVector.Z).Unit
				end
			else
				RightVector = v508 and v508.CFrame.RightVector or Vector3.new(1, 0, 0)
				Unit = Vector3.new(RightVector.X, 0, RightVector.Z).Unit
			end
		else
			RightVector = v508 and v508.CFrame.RightVector or Vector3.new(1, 0, 0)
			Unit = Vector3.new(RightVector.X, 0, RightVector.Z).Unit
		end

		return (Unit + Vector3.new(0, 0.35, 0)).Unit
	end

	do
		t30.fling = function(p102)
			local v517 = t30.held()

			pcall(p102.FireServer, p102, "Throw", t30.throwDir())
			t1.lassoed += 1

			local v518 = v517

			if v518 then
				v518 = tostring(v517:GetAttribute("IDName") or v517:GetAttribute("EnemyType") or "an anomaly")
			end

			v518 = v518 or "an anomaly"
			t30.note = "Flung " .. v518 .. " off the train"
			t6.add("Flung " .. v518 .. " off the train", "lasso" .. t1.lassoed)
		end
	end

	t30.step = function()
		if not v60("autoLasso") then
			t30.note = "Off"

			return
		end

		if not t13.ok() then
			return
		end

		local v519 = t30.remote()

		if not v519 then
			t30.note = "Waiting for the game"

			return
		end

		if t30.holding() then
			local v520 = t30.held()

			if v520 and v520:GetAttribute("SalvageName") then
				return
			end

			if not v520 or not t24.isBad(v520) then
				if not v31("lassorelease", 2) then
					pcall(v519.FireServer, v519, "Release")

					if v520 then
						t30.note = "Let go of a normal passenger"
					end
				end
			elseif not v31("lassothrow", 1) then
				t30.fling(v519)
			end

			return
		end

		if not v36() then
			return
		end

		local v521
		local v522

		for _, v in ipairs(t30.targets()) do
			if not t25.wait[v.model] or not (os.clock() < t25.wait[v.model]) then
				local v525 = t14.dist(v.model)
				local passenger = v.passenger and v60("lassoTp")

				if v525 <= (passenger and 400 or t30.range() - 4) and (not v522 or v525 < v522) then
					v521 = v
					v522 = v525
				end
			end
		end

		if not v521 then
			t30.note = "No anomalies to lasso"

			return
		end

		if not t22.claim("lasso", 10, true) then
			return
		end

		t22.note = "lassoing an anomaly"

		local model = v521.model
		local v528 = tostring(model:GetAttribute("IDName") or model:GetAttribute("EnemyType") or v521.kind)
		local ok, result = pcall(function()
			if v521.passenger then
				local v531 = v35()
				local Head = v531 and v531:FindFirstChild("Head")
				local v533 = t24.aimPart(model)

				if not Head or not v533 or not (t14.dist(model) <= 12) or not t30.clear(Head.Position, model, v533) then
					t30.note = "Getting a clear shot at " .. v528

					local v534 = t30.spot(model)

					if v534 then
						t14.to(v534, 1.5, t14.posOf(model))
						task.wait(0.15)
					end
				end
			end

			local v535 = t14.dist(model)

			if t30.range() - 3 < v535 then
				t25.wait[model] = os.clock() + 3
				t30.note = v528 .. " is too far to lasso"

				return
			end

			if not t23.equip("Lasso") then
				t30.note = "I need a lasso in my hotbar"
				t25.wait[model] = os.clock() + 4

				return
			end

			local v536 = v35()
			local Head = v536 and v536:FindFirstChild("Head")
			local v538 = t24.aimPart(model)

			if not Head or not v538 then
				return
			end

			if not t30.clear(Head.Position, model, v538) then
				t25.wait[model] = os.clock() + 2
				t30.note = "Someone is in the way of " .. v528

				return
			end

			t30.note = "Lassoing " .. v528
			pcall(v519.FireServer, v519, "Cast", (v538.Position - Head.Position).Unit)

			local now = os.clock()

			while os.clock() - now < 1.5 and not t30.holding() do
				task.wait(0.05)
			end

			local v540 = t30.held()

			if t30.holding() and v540 and (v540 == model or t24.isBad(v540)) then
				task.wait(0.35)
				t30.fling(v519)
				v116("lassothrow", 1)
			elseif t30.holding() then
				pcall(v519.FireServer, v519, "Release")
				t25.wait[model] = os.clock() + 2
				t30.note = "Grabbed the wrong passenger, let them go"
			else
				t25.wait[model] = os.clock() + 1.5
				t30.note = "Missed " .. v528 .. ", trying again"
			end
		end)

		if not ok then
			t30.note = "Error: " .. tostring(result)
		end

		t22.free("lasso")
	end
	t31 = {
		saved = setmetatable({}, {
			__mode = "k"
		})
	}

	do
		local t73 = {
			"Spread",
			"Kick",
			"Cooldown",
			"VisualRecoilImpulse",
			"CameraRecoilScale",
			"VisualRecoilTravel",
			"BurstGap",
			"Recovery"
		}

		t31.apply = function()
			local t74 = {}
			local WeaponController = t9.cache.WeaponController

			if not WeaponController then
				WeaponController = (v24("noSpread") or v24("noRecoil") or v24("rapidFire")) and t9.get("WeaponController")
			end

			WeaponController = WeaponController or nil

			local value = WeaponController and rawget(WeaponController, "Defs")

			if type(value) == "table" then
				table.insert(t74, value)
			end

			local Weapons = t7.config("Weapons")

			if Weapons and type(Weapons.ById) == "table" then
				table.insert(t74, Weapons.ById)
			end

			for _, v in ipairs(t74) do
				for _, v2 in pairs(v) do
					if type(v2) == "table" then
						local v550 = t31.saved[v2]

						if not v550 then
							v550 = {}

							for _, v3 in ipairs(t73) do
								v550[v3] = v2[v3]
							end

							t31.saved[v2] = v550
						end

						local function v553(p103, p104)
							if v550[p103] ~= nil then
								if v2[p103] ~= p104 then
									pcall(function()
										v2[p103] = p104
									end)
								end
							end
						end

						v553("Spread", v24("noSpread") and 0 or v550.Spread)

						local v554 = v553
						local s1 = "Kick"

						v554(s1, v24("noRecoil") and 0 or v550.Kick)
						v553("VisualRecoilImpulse", v24("noRecoil") and 0 or v550.VisualRecoilImpulse)
						v553("VisualRecoilTravel", v24("noRecoil") and 0 or v550.VisualRecoilTravel)
						v553("CameraRecoilScale", v24("noRecoil") and 0 or v550.CameraRecoilScale)

						local v556 = v24("rapidFire") and math.max(v32(t2.rapidSpeed, 2), 1) or 1

						v553("Cooldown", v550.Cooldown and v550.Cooldown / v556 or nil)
						v553("BurstGap", v550.BurstGap and v550.BurstGap / v556 or nil)
						v553("Recovery", v550.Recovery and v550.Recovery / v556 or nil)
					end
				end
			end
		end
	end

	t31.reset = function()
		t2.noSpread = false
		t2.noRecoil = false
		t2.rapidFire = false
		pcall(t31.apply)
	end

	do
		t32 = {
			orig = nil,
			ctrl = nil,
			target = function()
				local v557 = v35()
				local Head = v557 and v557:FindFirstChild("Head")

				if not workspace.CurrentCamera or not Head then
					return nil
				end

				local v559
				local v560

				for _, v in ipairs(t30.targets()) do
					local v563 = t24.aimPart(v.model)

					if v563 then
						local Magnitude = (v563.Position - Head.Position).Magnitude

						if Magnitude <= t30.range() - 2 and t30.clear(Head.Position, v.model, v563) and (not v560 or Magnitude < v560) then
							v559 = v563
							v560 = Magnitude
						end
					end
				end

				return v559
			end
		}
	end

	t32.hook = function()
		local LassoController = t9.get("LassoController")

		if LassoController and not t32.orig then
			if type(rawget(LassoController, "PressCast")) == "function" then
				local orig = rawget(LassoController, "PressCast")

				t32.orig = orig
				t32.ctrl = LassoController
				LassoController.PressCast = function(p105, p106, ...)
					if t1.alive and v24("lassoAssist") and t13.attr("LassoHolding") ~= true then
						local ok, result = pcall(t32.target)
						local CurrentCamera = workspace.CurrentCamera

						if ok and result and CurrentCamera then
							local v570, v571 = CurrentCamera:WorldToScreenPoint(result.Position)

							if v571 and v570.Z > 0 then
								p106 = Vector2.new(v570.X, v570.Y)
							end
						end
					end

					return orig(p105, p106, ...)
				end

				return
			end
		end
	end
	t32.unhook = function()
		if t32.ctrl and t32.orig then
			t32.ctrl.PressCast = t32.orig
		end

		t32.orig = nil
		t32.ctrl = nil
	end

	local function step()
		if v24("lassoAssist") then
			t32.hook()
		end

		if not v24("autoFling") or v60("autoLasso") then
			return
		end

		if t13.attr("LassoHolding") ~= true then
			return
		end

		local v573 = t30.held()
		local v574 = t30.remote()

		if v573 and v574 and t24.isBad(v573) and not v31("autofling", 1) then
			task.wait(0.25)
			t30.fling(v574)
		end
	end

	t32.step = step
	t33 = {
		axis = function()
			local v575 = t12.model()

			if not v575 then
				return nil
			end

			local ok, result, result2 = pcall(v575.GetBoundingBox, v575)

			if not ok then
				return nil
			end

			local RightVector = result2.X >= result2.Z and result.RightVector or result.LookVector
			local vector3 = Vector3.new(RightVector.X, 0, RightVector.Z)

			return vector3.Magnitude > 0.1 and vector3.Unit or nil
		end,
		step = function()
			if not v24("dodgeSpit") then
				return
			end

			local v581 = v36()

			if not v581 or not t13.ok() then
				return
			end

			local v582 = v37()

			for _, v in ipairs(CollectionService:GetTagged("TrainSpitShot")) do
				local attribute = v:GetAttribute("SpitTo")
				local v586 = v32(v:GetAttribute("SpitStart"), 0)
				local v587 = math.max(v32(v:GetAttribute("SpitDuration"), 1), 0.05)

				if typeof(attribute) ~= "Vector3" then
					continue
				end

				local v588 = v586 + v587 - v582
				local vector3 = Vector3.new(attribute.X - v581.Position.X, 0, attribute.Z - v581.Position.Z)

				if not (v588 > -0.05) or not (v588 < 1.2) or not (vector3.Magnitude < 7) then
					continue
				end

				if v31("spit:" .. tostring(v), 2) then
					continue
				end

				local vector32 = t33.axis() or Vector3.new(1, 0, 0)

				t14.place(v581.Position + ((-vector3):Dot(vector32) >= 0 and vector32 or -vector32) * 9)
				t1.dodges += 1
				t6.add("Dodged a spit attack", "spit" .. t1.dodges)

				return
			end
		end
	}
	t34 = {
		hostile = setmetatable({}, {
			__mode = "k"
		}),
		chasers = 0,
		breaks = 0,
		step = function()
			if not v24("monsterAlerts") then
				return
			end

			for _, v in ipairs(t25.list()) do
				if not (v:GetAttribute("Hostile") ~= true or t34.hostile[v]) then
					t34.hostile[v] = true
					v30("Anomaly!", tostring(v:GetAttribute("IDName") or "A passenger") .. " just turned into an anomaly!", "Warning")
				end
			end

			local chasers = 0
			local Chasers = workspace:FindFirstChild("Chasers")

			if Chasers then
				for _, child in ipairs(Chasers:GetChildren()) do
					if child:IsA("Model") and not t24.dead(child) then
						chasers += 1
					end
				end
			end

			if chasers > 0 and t34.chasers == 0 then
				v30("Chasers", chasers .. " chaser(s) are coming for the train!", "Warning")
			end

			t34.chasers = chasers

			local breaks = #t21.spots()

			if t34.breaks < breaks then
				v30("Breakdown", "The train just broke down!", "Warning")
			end

			t34.breaks = breaks
		end
	}
	t35 = {
		saved = setmetatable({}, {
			__mode = "k"
		})
	}
	t35.step = function()
		local v598 = v24("instantPrompts")
		local v599 = v24("longReach")

		if not (v598 or v599 or next(t35.saved) ~= nil) then
			return
		end

		t15.init()

		for k in pairs(t15.all) do
			if k.Parent then
				local v601 = t35.saved[k]

				if (v598 or v599) and not v601 then
					v601 = {
						hold = k.HoldDuration,
						dist = k.MaxActivationDistance
					}
					t35.saved[k] = v601
				end

				if v601 then
					pcall(function()
						local hold = v598 and 0 or v601.hold
						local dist = v599 and v601.dist > 0 and v601.dist * 2 or v601.dist

						if k.HoldDuration ~= hold then
							k.HoldDuration = hold
						end

						if k.MaxActivationDistance ~= dist then
							k.MaxActivationDistance = dist
						end
					end)

					if not (v598 or v599) then
						t35.saved[k] = nil
					end
				end
			end
		end
	end

	do
		t35.reset = function()
			t2.instantPrompts = false
			t2.longReach = false
			pcall(t35.step)
		end
	end

	t36 = {
		hidden = {}
	}
	t36.step = function()
		if v24("noWeather") then
			local t75 = {
				workspace:FindFirstChild("RunStormFX"),
				workspace.CurrentCamera
			}

			for _, v in ipairs(t75) do
				if v then
					for _, descendant in ipairs(v:GetDescendants()) do
						if (descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") or descendant:IsA("Trail")) and descendant.Enabled then
							t36.hidden[descendant] = true
							descendant.Enabled = false
						end
					end
				end
			end
		elseif next(t36.hidden) then
			for k in pairs(t36.hidden) do
				if k.Parent then
					pcall(function()
						k.Enabled = true
					end)
				end
			end

			table.clear(t36.hidden)
		end
	end
	t37 = {
		floorOf = function(p107)
			local Floor = p107 and p107:FindFirstChild("Floor")

			if Floor and Floor:IsA("BasePart") then
				return Floor.Position + Vector3.new(0, Floor.Size.Y / 2 + 3, 0)
			end

			local v611 = t14.posOf(p107)

			return v611 and v611 + Vector3.new(0, 3, 0) or nil
		end,
		go = function(p108, p109)
			if typeof(p108) ~= "Vector3" then
				v30("Teleport", "Could not find " .. p109 .. " right now.", "Warning")

				return
			end

			t14.to(p108, 2)
		end
	}
	t37.cab = function()
		local v612 = t12.model()

		t37.go(t37.floorOf(v612 and v612:FindFirstChild("Locomotive")), "the cab")
	end
	t37.furnace = function()
		local v613 = t12.model()
		local v614 = v613
		local Firebox

		if v614 then
			local Locomotive = v613:FindFirstChild("Locomotive")

			Firebox = Locomotive and Locomotive:FindFirstChild("Firebox")
		else
			Firebox = v614
		end

		t37.go(Firebox and t14.beside(Firebox, 4)() or nil, "the furnace")
	end
	t37.coalRoom = function()
		local v617 = t12.model()

		t37.go(t37.floorOf(v617 and v617:FindFirstChild("Tender")), "the coal room")
	end
	t37.roof = function()
		local v618 = t12.model()

		if not v618 then
			t37.go(nil, "the train")

			return
		end

		local ok, result, result2 = pcall(v618.GetBoundingBox, v618)

		t37.go(ok and result.Position + Vector3.new(0, result2.Y / 2 + 3, 0) or nil, "the roof")
	end

	do
		t37.lastCar = function()
			local v622 = t12.model()
			local Locomotive = v622 and v622:FindFirstChild("Locomotive")
			local v624 = Locomotive and t14.posOf(Locomotive)
			local v625
			local v626

			if v622 and v624 then
				for _, child in ipairs(v622:GetChildren()) do
					if child:IsA("Model") and child:GetAttribute("CarType") and not child:GetAttribute("CoachDetached") then
						local v629 = t14.posOf(child)
						local Magnitude = v629 and (v629 - v624).Magnitude or 0

						if not v626 or v626 < Magnitude then
							v625 = child
							v626 = Magnitude
						end
					end
				end
			end

			t37.go(t37.floorOf(v625), "the last carriage")
		end
	end

	t37.stall = function(p110, p111)
		local v631 = t26.stall(p110)

		t37.go(v631 and t14.beside(v631.Parent, 4)() or nil, p111 .. " (only at stations that have it)")
	end
	t37.lever = function()
		local CabLever = workspace:FindFirstChild("CabLever")

		t37.go(CabLever and t14.beside(CabLever, 4)() or nil, "the Go lever")
	end
	t37.onClick = function(p112, p113)
		if not p113 then
			if v24("clickTp") then
				if p112.UserInputType == Enum.UserInputType.MouseButton1 then
					if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
						local CurrentCamera = workspace.CurrentCamera
						local mouseLocation = UserInputService:GetMouseLocation()
						local v635 = CurrentCamera:ViewportPointToRay(mouseLocation.X, mouseLocation.Y)
						local raycastParams = RaycastParams.new()

						raycastParams.FilterType = Enum.RaycastFilterType.Exclude
						raycastParams.FilterDescendantsInstances = {
							v35(),
							CurrentCamera
						}

						local hit = workspace:Raycast(v635.Origin, v635.Direction * 1000, raycastParams)

						if hit then
							t14.place(hit.Position + Vector3.new(0, 3, 0))
						end

						return
					end
				end

				return
			end
		end
	end
	t38 = {
		train = function()
			local t76 = {}

			table.insert(t76, "State: " .. tostring(t12.state()) .. " | Station: " .. t12.station())

			local MilesToEden = t12.attr("MilesToEden") or workspace:GetAttribute("MilesToEden")

			if MilesToEden then
				table.insert(t76, "Miles To Eden: " .. v34(MilesToEden))
			end

			local Speed = t12.attr("Speed")
			local MaxSpeed = t12.attr("MaxSpeed")
			local v642, n6, n7, n8, TenderCoal, TenderMax, attribute, attribute2, insert, v651, v652, v653, Weather

			if Speed then
				local insert2 = table.insert
				local v656 = t76
				local v657 = math.floor(v32(Speed))
				local ok = not MaxSpeed
				local v659

				if not ok then
					v659 = " / " .. math.floor(v32(MaxSpeed))
					ok = not v659
				end

				if ok then
					v659 = ""
				end

				insert2(v656, "Speed: " .. v657 .. v659)
				v642 = t12.fuel()

				if v642 then
					table.insert(t76, "Fuel: " .. math.floor(v32(v642)) .. "%")
					TenderCoal = t12.attr("TenderCoal")
					TenderMax = t12.attr("TenderMax")

					if TenderCoal and TenderMax then
						table.insert(t76, "Coal Room: " .. tostring(TenderCoal) .. " / " .. tostring(TenderMax))
					end

					attribute = workspace:GetAttribute("IsNight")

					if attribute == nil then
						attribute = t12.attr("IsNight")
					end

					attribute2 = workspace:GetAttribute("DayPhase")
					table.insert(t76, "Time: " .. (attribute and "Night" or "Day") .. (attribute2 and " (" .. tostring(attribute2) .. ")" or ""))
					Weather = t12.attr("Weather") or workspace:GetAttribute("Weather")

					if Weather then
						table.insert(t76, "Weather: " .. tostring(Weather))
					end

					n6 = 0
					n7 = 0
					n8 = 0
				else
					TenderCoal = t12.attr("TenderCoal")
					TenderMax = t12.attr("TenderMax")

					if TenderCoal and TenderMax then
						table.insert(t76, "Coal Room: " .. tostring(TenderCoal) .. " / " .. tostring(TenderMax))
					end

					attribute = workspace:GetAttribute("IsNight")

					if attribute == nil then
						attribute = t12.attr("IsNight")
					end

					attribute2 = workspace:GetAttribute("DayPhase")
					insert = table.insert
					v651 = t76
					v652 = attribute and "Night" or "Day"
					v653 = attribute2 and " (" .. tostring(attribute2) .. ")" or ""
					insert(v651, "Time: " .. v652 .. v653)
					Weather = t12.attr("Weather") or workspace:GetAttribute("Weather")

					if Weather then
						table.insert(t76, "Weather: " .. tostring(Weather))
					end

					n6 = 0
					n7 = 0
					n8 = 0
				end
			else
				v642 = t12.fuel()

				if v642 then
					table.insert(t76, "Fuel: " .. math.floor(v32(v642)) .. "%")
					TenderCoal = t12.attr("TenderCoal")
					TenderMax = t12.attr("TenderMax")

					if TenderCoal and TenderMax then
						table.insert(t76, "Coal Room: " .. tostring(TenderCoal) .. " / " .. tostring(TenderMax))
					end

					attribute = workspace:GetAttribute("IsNight")

					if attribute == nil then
						attribute = t12.attr("IsNight")
					end

					attribute2 = workspace:GetAttribute("DayPhase")
					insert = table.insert
					v651 = t76
					v652 = attribute and "Night" or "Day"
					v653 = attribute2 and " (" .. tostring(attribute2) .. ")" or ""
					insert(v651, "Time: " .. v652 .. v653)
					Weather = t12.attr("Weather") or workspace:GetAttribute("Weather")

					if Weather then
						table.insert(t76, "Weather: " .. tostring(Weather))
					end

					n6 = 0
					n7 = 0
					n8 = 0
				else
					local TenderCoal2 = t12.attr("TenderCoal")
					local TenderMax2 = t12.attr("TenderMax")

					if TenderCoal2 and TenderMax2 then
						table.insert(t76, "Coal Room: " .. tostring(TenderCoal2) .. " / " .. tostring(TenderMax2))
					end

					local attribute3 = workspace:GetAttribute("IsNight")

					if attribute3 == nil then
						attribute3 = t12.attr("IsNight")
					end

					local attribute4 = workspace:GetAttribute("DayPhase")
					local insert2 = table.insert
					local v665 = t76
					local v666 = attribute3

					insert2(v665, "Time: " .. (v666 and "Night" or "Day") .. (attribute4 and " (" .. tostring(attribute4) .. ")" or ""))

					local Weather2 = t12.attr("Weather") or workspace:GetAttribute("Weather")

					if Weather2 then
						table.insert(t76, "Weather: " .. tostring(Weather2))
					end

					n6 = 0
					n7 = 0
					n8 = 0
				end
			end

			local v668 = t12.model()

			if v668 then
				for _, child in ipairs(v668:GetChildren()) do
					if child:IsA("Model") and child:GetAttribute("CarType") then
						n6 += 1
					end
				end
			end

			for _, v in ipairs(t25.list()) do
				n7 += 1

				if v:GetAttribute("Hostile") ~= true then
					if not (#t25.cues(v) > 0) then
						continue
					end

					if v:GetAttribute("IDChecked") == true then
						continue
					end
				end

				n8 += 1
			end

			table.insert(t76, "Carriages: " .. n6 .. " | Passengers: " .. n7 .. " | Suspicious: " .. n8)
			table.insert(t76, "Breakdowns: " .. #t21.spots())

			return table.concat(t76, "\n")
		end,
		passengers = function()
			local t77 = {}

			for _, v in ipairs(t25.list()) do
				local v676 = tostring(v:GetAttribute("IDName") or "Passenger")
				local attribute = v:GetAttribute("IDAge")
				local s2

				if v:GetAttribute("Hostile") == true then
					s2 = "ANOMALY"
				elseif v:GetAttribute("IDChecked") == true then
					s2 = "Checked"
				elseif #t25.cues(v) > 0 then
					s2 = "Suspect (" .. table.concat(t25.cues(v), ", ") .. ")"
				elseif v:GetAttribute("IDEnabled") == true then
					s2 = "Waiting For Check"
				else
					s2 = "Boarding"
				end

				local insert = table.insert
				local v680 = t77
				local v681 = attribute and ", age " .. tostring(attribute)

				insert(v680, v676 .. (v681 or "") .. ": " .. s2)
			end

			return #t77 > 0 and table.concat(t77, "\n") or "No passengers right now"
		end
	}
	t39 = {
		note = "Off"
	}
	t39.cfg = function()
		if t39.c == nil then
			t39.c = t7.config("ClassAbilities") or false
		end

		return t39.c or nil
	end
	t39.step = function()
		if not v24("autoClass") then
			t39.note = "Off"

			return
		end

		if not t13.ok() or v31("classuse", 1) then
			return
		end

		local v682 = t39.cfg()

		if not v682 or type(v682.Get) ~= "function" then
			t39.note = "Waiting for the game"

			return
		end

		local ok, result, result2 = pcall(v682.Get, LocalPlayer)

		if not ok or type(result) ~= "table" then
			t39.note = "No class ability"

			return
		end

		local ClassId = result2 or t13.attr("ClassId")
		local v687 = v32(t13.attr(result.Ready or ""), 0)

		if v37() < v687 then
			t39.note = tostring(result.Name or ClassId) .. " ready in " .. math.ceil(v687 - v37()) .. "s"

			return
		end

		local v688, v689 = t24.pick(true)
		local v690 = t12.state() ~= "Station" and t12.state() ~= "Ended"
		local ClassAction = Game and Game:FindFirstChild("ClassAction")
		local v692 = false

		if ClassId ~= "Lamplighter" and ClassId ~= "Herdsman" then
			if ClassId == "Engineer" then
				local v693 = v36()

				if v693 and ClassAction and v690 then
					local raycastParams = RaycastParams.new()

					raycastParams.FilterType = Enum.RaycastFilterType.Exclude
					raycastParams.FilterDescendantsInstances = {
						v35(),
						workspace.CurrentCamera
					}

					local hit = workspace:Raycast(v693.Position + v693.CFrame.LookVector * 4, Vector3.new(0, -12, 0), raycastParams)

					pcall(ClassAction.FireServer, ClassAction, hit and hit.Position or v693.Position)
					v692 = true
				end
			elseif ClassId == "Sorcerer" then
				local SorcererAbility = Game and Game:FindFirstChild("SorcererAbility")
				local CurrentCamera = workspace.CurrentCamera

				if v688 and v689 and SorcererAbility and CurrentCamera then
					pcall(SorcererAbility.FireServer, SorcererAbility, (v689.Position - CurrentCamera.CFrame.Position).Unit)
					v692 = true
				end
			elseif result.Tool and ClassId ~= "Gunslinger" and v688 and v689 and ClassAction and t13.owned(result.Tool) >= 1 and t22.claim("class", 4, true) then
				t22.note = "using my class ability"

				if t23.equip(result.Tool) then
					pcall(ClassAction.FireServer, ClassAction, v689.Position)
					v692 = true
					task.wait(0.3)
				end

				t22.free("class")
			end
		elseif v688 and ClassAction then
			pcall(ClassAction.FireServer, ClassAction)
			v692 = true
		end

		if v692 then
			t1.classUses += 1
			t39.note = "Used " .. tostring(result.Name or ClassId)
			t6.add("Used " .. tostring(result.Name or ClassId), "class" .. t1.classUses)
		else
			t39.note = tostring(result.Name or ClassId) .. " is ready, waiting for monsters"
		end
	end
	t40 = {
		note = "Off",
		step = function()
			if not v24("autoSalvage") then
				t40.note = "Off"

				return
			end

			if t13.ok() then
				if not v31("salvage", 0.5) then
					local v698 = t30.remote()

					if not v698 then
						return
					end

					if t13.attr("LassoHolding") == true then
						local v699 = t30.held()

						if v699 and v699:GetAttribute("SalvageName") then
							if v32(v699:GetAttribute("SalvageTimber"), 0) > 0 then
								pcall(v698.FireServer, v698, "StowTimber")
								t1.salvage += 1
								t40.note = "Stowed timber from " .. tostring(v699:GetAttribute("SalvageName"))
								t6.add("Stowed salvage timber", "salv" .. t1.salvage)
							else
								pcall(v698.FireServer, v698, "Release")
							end
						end

						return
					end

					local v700 = v35()
					local Head = v700 and v700:FindFirstChild("Head")

					if not Head then
						return
					end

					local v702
					local v703

					for _, v in ipairs(CollectionService:GetTagged("TracksideLassoCargo")) do
						if v:IsDescendantOf(workspace) then
							if t30.free(v) then
								local v706 = t14.posOf(v)
								local Magnitude = v706 and (v706 - Head.Position).Magnitude or math.huge

								if Magnitude <= t30.range() - 3 and (not v703 or Magnitude < v703) then
									v702 = v
									v703 = Magnitude
								end
							end
						end
					end

					if not v702 then
						t40.note = "No salvage in reach"

						return
					end

					if not t22.claim("salvage", 4, true) then
						return
					end

					t22.note = "lassoing salvage"

					if t23.equip("Lasso") then
						local v708 = t14.posOf(v702)

						if v708 then
							t40.note = "Lassoing " .. tostring(v702:GetAttribute("SalvageName") or "salvage")
							pcall(v698.FireServer, v698, "Cast", (v708 - Head.Position).Unit)

							local now = os.clock()

							while os.clock() - now < 1.2 and t13.attr("LassoHolding") ~= true do
								task.wait(0.05)
							end
						end
					end

					t22.free("salvage")

					return
				end
			end
		end
	}

	do
		t41 = {
			note = "Off",
			group = function()
				local v710 = v36()

				if not v710 then
					return nil
				end

				local t78 = {}

				for _, v in ipairs(t24.candidates()) do
					local v714 = t24.kind(v)

					if not (v714 ~= "Chaser" and v714 ~= "Event" or t24.dead(v)) then
						local v715 = t14.posOf(v)

						if v715 then
							local Magnitude = (v715 - v710.Position).Magnitude

							if Magnitude > 18 and Magnitude < 85 then
								table.insert(t78, v715)
							end
						end
					end
				end

				local v717
				local v718

				for _, v in ipairs(t78) do
					local n9 = 0

					for _, v2 in ipairs(t78) do
						if (v - v2).Magnitude < 14 then
							n9 += 1
						end
					end

					if n9 >= 3 and (not v718 or v718 < n9) then
						v717 = v
						v718 = n9
					end
				end

				return v717, v718
			end,
			step = function()
				if not v24("autoDynamite") then
					t41.note = "Off"

					return
				end

				if not t13.ok() or t24.mounted() or v31("dynamite", 2.5) then
					return
				end

				if t13.owned("Dynamite") < 1 then
					t41.note = "No dynamite"

					return
				end

				local v724, v725 = t41.group()

				if not v724 then
					t41.note = "Waiting for a group of monsters"

					return
				end

				local v726 = t24.ctrl()

				if not v726 or not workspace.CurrentCamera or not t22.claim("dynamite", 4, true) then
					return
				end

				t22.note = "throwing dynamite"

				local v727 = t13.tool()

				if t23.equip("Dynamite") then
					pcall(t24.origShoot or rawget(v726, "Shoot"), v726, nil, nil, (v724 - workspace.CurrentCamera.CFrame.Position).Unit)
					t1.dynamite += 1
					t41.note = "Threw dynamite at " .. v725 .. " monsters"
					t6.add("Threw dynamite at " .. v725 .. " monsters", "boom" .. t1.dynamite)
					task.wait(0.5)

					if v727 and v727 ~= "" and v727 ~= "Dynamite" then
						t23.equip(v727)
					end
				end

				t22.free("dynamite")
			end
		}
	end

	t42 = {
		off = {}
	}

	do
		t42.step = function()
			local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")

			if not PlayerScripts then
				return
			end

			for _, v in ipairs({
				"HunterJumpscare",
				"HarvesterDangerVignette"
			}) do
				local v731 = PlayerScripts:FindFirstChild(v)

				if v731 then
					if v731:IsA("LocalScript") then
						if not v24("noJumpscare") or v731.Disabled then
							if not v24("noJumpscare") and t42.off[v731] then
								v731.Disabled = false
								t42.off[v731] = nil
							end
						else
							t42.off[v731] = true
							v731.Disabled = true
						end
					end
				end
			end
		end
	end

	t37.downed = function()
		local v732
		local v733

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer and player.Character and player:GetAttribute("Downed") == true then
				local HumanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")
				local huge = HumanoidRootPart and t14.dist(HumanoidRootPart) or math.huge

				if HumanoidRootPart and (not v733 or huge < v733) then
					v732 = HumanoidRootPart
					v733 = huge
				end
			end
		end

		local go = t37.go
		local v739 = v732 and t14.beside(v732, 3)()

		go(v739 or nil, "a downed teammate")
	end
	t37.teammate = function()
		local t79 = {}
		local v741, v742, v743 = ipairs(Players:GetPlayers())
		local v744 = geniter(v741, v742, v743)
		local exitTo
		local v746

		while true do
			local v747 = table.pack(v744())

			if not v747[1] then
				exitTo = 1

				break
			end

			v746 = v747[3]

			if v746 == LocalPlayer then
				continue
			elseif not v746.Character then
				continue
			end

			break
		end

		local v748

		if exitTo == 1 then
			if #t79 > 0 then
				v748 = t79[math.random(1, #t79)] or nil
			else
				v748 = nil
			end
		else
			local exitTo2

			repeat
				if v746.Character:FindFirstChild("HumanoidRootPart") then
					table.insert(t79, v746.Character.HumanoidRootPart)
				end

				exitTo2 = nil

				while true do
					local v750 = table.pack(v744())

					if not v750[1] then
						break
					end

					v746 = v750[3]

					if v746 ~= LocalPlayer and v746.Character then
						exitTo2 = 1

						break
					end
				end
			until exitTo2 ~= 1

			if #t79 > 0 then
				v748 = t79[math.random(1, #t79)] or nil
			else
				v748 = nil
			end
		end

		t37.go(v748 and t14.beside(v748, 3)() or nil, "a teammate")
	end
	t43 = {
		note = "Ready",
		labels = {},
		byLabel = {},
		stallNames = {}
	}
	pcall(function()
		local Stalls = Shop.Stalls or {}

		for k, Stall in pairs(Stalls) do
			t43.stallNames[k] = Stall.Name or k
		end

		local Items2 = Shop.Items or {}

		for _, v in ipairs(Items2) do
			if type(v) == "table" and v.Id and not v.TraderOnly then
				local v757 = tostring(v.Name or v.Id) .. " (" .. tostring(t43.stallNames[v.Stall] or v.Stall or "Shop") .. ")"

				if not t43.byLabel[v757] then
					table.insert(t43.labels, v757)
					t43.byLabel[v757] = v
				end
			end
		end
	end)
	t26.magicIds = {}
	t26.magicNames = {}
	pcall(function()
		local MagicPool = Shop.MagicPool or {}

		for _, v in ipairs(MagicPool) do
			local v761 = tostring(v.Name or v.Id) .. " (" .. tostring(v.Buff or "") .. ")"

			t26.magicIds[v761] = v.Id
			table.insert(t26.magicNames, v761)
		end
	end)

	do
		t43.reason = function(p114)
			local Reasons = Shop.Reasons or {}

			return tostring(Reasons[p114] or p114 or "Failed")
		end
	end

	t43.byId = function(p115)
		local Items2 = Shop.Items or {}

		for _, v in ipairs(Items2) do
			if v.Id == p115 then
				return v
			end
		end

		return nil
	end
	t43.open = function()
		return t12.atStation() and t12.attr("DepartAt") == nil
	end

	do
		t43.buy = function(p116, p117)
			if not p116 then
				return false, "Pick an item first"
			end

			if not t43.open() then
				return false, "Shops only open while the train is parked at a station"
			end

			local v766 = t26.stall(p116.Stall)

			if not v766 then
				local v767 = false
				local tostring_ = tostring
				local Stall = t43.stallNames[p116.Stall] or p116.Stall

				return v767, tostring_(Stall) .. " is not at this station"
			end

			local v770 = v36()
			local Position = v770 and v770.Position

			if not t22.claim("shop", 20) then
				return false, "Busy with another task, try again"
			end

			t22.note = "shopping"

			local n10 = 0
			local Reason
			local ok, result = pcall(function()
				t26.goTo(v766)

				local n11 = 1
				local v777 = p117 or 1

				for i = n11, math.max(v777, 1) do
					local Economy = t11.fetch("Economy", 6, "Buy", p116.Id)

					if type(Economy) ~= "table" or not Economy.Ok then
						Reason = type(Economy) == "table" and Economy.Reason or "Failed"

						break
					end

					n10 += 1
					t1.bought += 1
					task.wait(0.25)
				end
			end)

			t26.liveAt = 0

			if v24("shopReturn") and Position then
				t14.to(Position, 2)
			end

			t22.free("shop")

			if not ok then
				return false, tostring(result)
			end

			if not (n10 > 0) then
				return false, t43.reason(Reason)
			end

			local v780 = tostring(p116.Name or p116.Id)

			t6.add("Bought " .. v780 .. (n10 > 1 and " x" .. n10 or ""), "shopbuy" .. os.clock())

			local v781 = true
			local v782 = n10 > 1 and " x" .. n10 or ""
			local v783 = Reason and " (stopped: " .. t43.reason(Reason) .. ")" or ""

			return v781, "Bought " .. v780 .. v782 .. v783
		end
	end

	t43.buyNotify = function(p118, p119)
		local v784, v785 = t43.buy(p118, p119)

		t43.note = v785

		local v786 = v30
		local s3 = "Shop"
		local v788 = v785
		local v789 = v784 and "Success"

		v786(s3, v788, v789 or "Warning")
	end
	t43.text = function()
		if not t43.open() then
			return "Shops only open while the train is parked at a station.\nWallet: " .. v34(t13.cash()) .. " Cash"
		end

		local v790 = t26.items(false)

		if type(v790) ~= "table" then
			return "Loading the shop..."
		end

		local t80 = {}
		local t81 = {}
		local Items2 = Shop.Items or {}

		for _, v in ipairs(Items2) do
			local v796 = v790[v.Id]

			if not (type(v796) ~= "table" or v.TraderOnly or v796.RobuxKey or not t26.stall(v.Stall)) then
				local v797 = tostring(t43.stallNames[v.Stall] or v.Stall)

				if not t80[v797] then
					t80[v797] = {}
					table.insert(t81, v797)
				end

				local v798 = v32(v796.Price, v32(v.Price, 0))
				local s4

				if v796.Owned then
					s4 = "Owned"
				elseif type(v796.Level) == "number" and type(v796.MaxLevel) == "number" and v796.MaxLevel <= v796.Level then
					s4 = "Maxed"
				elseif v796.Ok ~= false or v796.Reason == "TooFar" then
					if t13.cash() < v798 then
						s4 = "Need " .. v34(v798 - t13.cash()) .. " more"
					else
						s4 = "Can buy"
					end
				else
					s4 = t43.reason(v796.Reason)
				end

				local v800 = type(v796.Level) == "number" and type(v796.MaxLevel) == "number" and " Lv " .. v796.Level .. "/" .. v796.MaxLevel or ""

				table.insert(t80[v797], "  " .. tostring(v.Name or v.Id) .. v800 .. " - " .. v34(v798) .. " Cash - " .. s4)
			end
		end

		local t82 = { "Wallet: " .. v34(t13.cash()) .. " Cash" }

		for _, v in ipairs(t81) do
			table.insert(t82, v .. ":")

			for _, v2 in ipairs(t80[v]) do
				table.insert(t82, v2)
			end
		end

		if #t81 == 0 then
			table.insert(t82, "No shops at this station")
		end

		return table.concat(t82, "\n")
	end

	do
		t43.bestGun = function()
			local v806 = t26.items(true)

			if type(v806) ~= "table" then
				return nil
			end

			local v807
			local v808
			local Items2 = Shop.Items or {}

			for _, v in ipairs(Items2) do
				local v812 = v806[v.Id]

				if v.Effect == "GiveWeapon" and v64(v.Arg) then
					if type(v812) == "table" and not v812.Owned and not v812.RobuxKey and (v812.Ok ~= false or v812.Reason == "TooFar") and t13.owned(v.Arg) < 1 and v32(v812.Price, 0) <= t13.cash() and t26.stall(v.Stall) then
						local v813 = t26.rank(v.Arg)

						if not v808 or v813 < v808 then
							v807 = v
							v808 = v813
						end
					end
				end
			end

			return v807
		end
	end

	do
		t43.allUpgrades = function()
			local v814 = t26.items(true)

			if type(v814) ~= "table" then
				v30("Shop", "Could not load the shop.", "Warning")

				return
			end

			local n12 = 0

			for i = 1, 15 do
				local v817 = t26.candidates(v814)
				local v818

				for _, v in ipairs(v817) do
					if v.cat == 2 and v.price <= t13.cash() then
						v818 = v

						break
					end
				end

				if not v818 then
					break
				end

				if t43.buy(v818.it, 1) then
					n12 += 1
				else
					t26.skip[v818.it.Id .. ":" .. t12.station()] = true
				end

				v814 = t26.items(true) or v814
			end

			v30("Shop", n12 > 0 and "Bought " .. n12 .. " upgrade levels." or "Nothing you can afford right now.", n12 > 0 and "Success" or "Info")
		end
	end

	t44 = {
		note = "Off",
		done = {},
		labels = {},
		byLabel = {}
	}
	pcall(function()
		local Items2 = Shop.Items or {}

		for _, v in ipairs(Items2) do
			if type(v) == "table" and (v.TraderOnly or v.GunOffer) then
				local v824 = tostring(v.Name or v.Id) .. " (" .. tostring(v.Price or "?") .. " Cash)"

				table.insert(t44.labels, v824)
				t44.byLabel[v824] = v
			end
		end
	end)

	do
		t44.prompt = function()
			local v825, v826, v827 = ipairs(t15.list({
				Stall = true
			}))
			local v828 = geniter(v825, v826, v827)
			local v829 = table.pack(v828())

			if v829[1] then
				local v830 = v829[3]

				while not v830:GetAttribute("TraderVisit") do
					local v831 = table.pack(v828())

					if not v831[1] then
						return nil
					end

					v830 = v831[3]
				end

				return v830
			end

			return nil
		end
	end

	t44.text = function()
		local v832 = t44.prompt()

		if not v832 then
			return "The Wandering Trader is not here right now"
		end

		local Economy = t11.fetch("Economy", 5, "GetTraderShop", v832:GetAttribute("TraderVisit"))

		if type(Economy) ~= "table" or not Economy.Ok or type(Economy.Items) ~= "table" then
			return "The Wandering Trader is here (" .. math.floor(t14.dist(v832.Parent)) .. " studs away)"
		end

		local t83 = { "The Wandering Trader is here (" .. math.floor(t14.dist(v832.Parent)) .. " studs away)" }

		for k, item in pairs(Economy.Items) do
			if not (type(item) ~= "table" or item.RobuxKey) then
				local v837 = t43.byId(k)
				local insert = table.insert
				local v839 = t83
				local v840 = tostring(v837 and v837.Name or k)
				local v841 = v34
				local v842 = v32
				local Price = item.Price
				local Price2 = v837 and v837.Price

				insert(v839, "  " .. v840 .. " - " .. v841(v842(Price, Price2 or 0)) .. " Cash" .. (item.Ok == false and item.Reason ~= "TooFar" and " - " .. t43.reason(item.Reason) or ""))
			end
		end

		return table.concat(t83, "\n")
	end
	t44.step = function()
		if not v24("autoTrader") then
			t44.note = "Off"

			return
		end

		if not t13.ok() or v31("trader", 2) then
			return
		end

		local v845 = t44.prompt()

		if not v845 then
			t44.note = "Waiting for the Wandering Trader"

			return
		end

		local attribute = v845:GetAttribute("TraderVisit")
		local Economy = t11.fetch("Economy", 5, "GetTraderShop", attribute)

		if type(Economy) ~= "table" or not Economy.Ok or type(Economy.Items) ~= "table" then
			t44.note = "The trader is not open"

			return
		end

		local traderItems = t2.traderItems or {}

		for k in pairs(traderItems) do
			local v850 = t44.byLabel[k]
			local v851 = v850 and Economy.Items[v850.Id]
			local v852 = tostring(attribute) .. ":" .. tostring(v850 and v850.Id)

			if type(v851) ~= "table" or v851.RobuxKey or t44.done[v852] or v851.Ok == false and v851.Reason ~= "TooFar" then
				continue
			end

			local v853 = v32(v851.Price, v32(v850.Price, 0))
			local v854 = t13.cash() - v853

			if v32(t2.traderKeep, 0) <= v854 then
				if not t22.claim("trader", 10) then
					continue
				end

				t22.note = "buying from the trader"
				t26.goTo(v845)

				local Economy2 = t11.fetch("Economy", 6, "BuyFromTrader", attribute, v850.Id)

				t44.done[v852] = true

				if type(Economy2) == "table" and Economy2.Ok then
					t1.traderBuys += 1
					t44.note = "Bought " .. tostring(v850.Name or v850.Id) .. " from the trader"
					t6.add(t44.note, "trader" .. t1.traderBuys)
				else
					t44.note = "Trader said: " .. t43.reason(type(Economy2) == "table" and Economy2.Reason or nil)
				end

				t22.free("trader")

				return
			end
		end

		t44.note = "Nothing to buy from the trader"
	end
	t45 = {
		note = "Off",
		zones = function()
			local RepairKitZones = workspace.CurrentCamera and workspace.CurrentCamera:FindFirstChild("RepairKitZones")
			local t84 = {}

			if RepairKitZones then
				for _, descendant in ipairs(RepairKitZones:GetDescendants()) do
					if descendant:IsA("BasePart") and descendant:GetAttribute("Key") then
						table.insert(t84, descendant)
					end
				end
			end

			return t84
		end
	}

	do
		t45.step = function()
			if not v24("autoRepairKit") then
				t45.note = "Off"

				return
			end

			if not t13.ok() or v31("repairkit", 2) then
				return
			end

			if t13.owned("RepairKit") < 1 then
				t45.note = "No repair kits"

				return
			end

			local RepairKitFix = ReplicatedStorage:FindFirstChild("RepairKitFix")
			local v861 = t12.model()

			if not RepairKitFix or not v861 then
				return
			end

			local v862 = t45.zones()

			if #v862 == 0 then
				t45.note = "Nothing to fix"

				return
			end

			if not t22.claim("kit", 6, true) then
				return
			end

			t22.note = "using a repair kit"

			local v863 = v862[1]

			if t14.dist(v863) > 12 then
				t14.to(t14.beside(v863, 4), 2)
			end

			if t23.equip("RepairKit") then
				local v864 = v861
				local FindFirstChild = v861.FindFirstChild
				local Name = v863.Parent and v863.Parent.Name
				local v867 = FindFirstChild(v864, Name or "")

				pcall(RepairKitFix.FireServer, RepairKitFix, v867, v863:GetAttribute("Key"))
				t1.kitsUsed += 1
				t45.note = "Used a repair kit on " .. tostring(v867 and v867.Name or "a car")
				t6.add(t45.note, "kit" .. t1.kitsUsed)
				task.wait(0.4)
			end

			t22.free("kit")
		end
	end

	t46 = {
		note = "Off"
	}
	t46.step = function()
		if not v24("stayLight") or not t13.ok() then
			return
		end

		if t13.attr("NightRest") ~= "out" or v31("staylight", 2) then
			return
		end

		local Station = workspace:FindFirstChild("Station")
		local CabLever = workspace:FindFirstChild("CabLever")
		local v870 = CabLever and t14.posOf(CabLever) or Station and t14.posOf(Station)

		if v870 then
			t14.stop()
			t14.place(v870 + Vector3.new(3, 3, 0))
			t46.note = "Moved back into the light"
			t6.add("Moved back into the station light", "light" .. os.clock())
		end
	end
	t47 = {
		note = "Off",
		step = function()
			if not v24("autoEden") then
				t47.note = "Off"

				return
			end

			if not t13.ok() or v31("eden", 1) then
				return
			end

			t20.cacheAt = 0

			local v871 = t20.scan()
			local v872

			for _, v in ipairs(v871.brazier) do
				if v.Parent then
					if not v:GetAttribute("Lit") then
						if not v.Parent then
							v872 = v

							break
						elseif not v.Parent:GetAttribute("Lit") then
							v872 = v

							break
						end
					end
				end
			end

			if not v872 then
				t47.note = #v871.brazier > 0 and "Every brazier is lit" or "No braziers here"

				return
			end

			if not t22.claim("eden", 15, true) then
				return
			end

			t22.note = "lighting braziers"

			if not pcall(function()
				if t13.owned("Coal") < 1 then
					local v875 = t20.nearest(v871.edenCoal) or t20.nearest(v871.take)

					if v875 then
						t47.note = "Grabbing coal for the brazier"

						for i = 1, 3 do
							t20.interact(v875)
							task.wait(0.35)
						end
					end
				end

				if t13.owned("Coal") >= 1 and t23.equip("Coal") then
					t47.note = "Feeding a brazier"
					t20.interact(v872)
					task.wait(0.4)
					t1.braziers += 1
				end
			end) then
				t47.note = "Could not reach the brazier"
			end

			t22.free("eden")
		end
	}
	t48 = {
		note = "Off",
		mod = function()
			if t48.m == nil then
				local Shared = Game and Game:FindFirstChild("Shared")

				t48.m = t7.mod(Shared and Shared:FindFirstChild("GunSkills")) or false
			end

			return t48.m or nil
		end,
		step = function()
			if not v24("autoTwister") then
				t48.note = "Off"

				return
			end

			if t13.ok() and not t24.mounted() then
				if t13.attr("LassoHolding") ~= true and not v31("twister", 1) then
					local v878 = t48.mod()

					if not v878 or type(v878.Has) ~= "function" or type(v878.Left) ~= "function" then
						return
					end

					local ok, result = pcall(v878.Has, LocalPlayer, "Lasso")

					if not ok or not result then
						t48.note = "Lasso Twister is not unlocked"

						return
					end

					local ok2, result2 = pcall(v878.Left, LocalPlayer, "Lasso")

					if ok2 then
						if v32(result2, 0) > 0 then
							t48.note = "Twister ready in " .. math.ceil(v32(result2, 0)) .. "s"

							return
						end
					end

					local v883 = v36()

					if not v883 then
						return
					end

					local v884 = v32(v878.Lasso and v878.Lasso.Radius, 16)
					local n13 = 0

					for _, v in ipairs(t24.candidates()) do
						local v888 = t14.posOf(v)

						if not v888 then
							continue
						end

						if (v888 - v883.Position).Magnitude <= v884 + 2 and not t24.dead(v) then
							if t24.isBad(v) then
								n13 += 1

								continue
							end

							if v:HasTag("PassengerID") or v:GetAttribute("ShootOwner") == "PassengerService" then
								t48.note = "Passengers too close for the Twister"

								return
							end
						end
					end

					if n13 < 2 then
						t48.note = "Twister ready, waiting for 2 monsters close by"

						return
					end

					if not t22.claim("twister", 4, true) then
						return
					end

					t22.note = "spinning the lasso twister"

					if t23.equip("Lasso") then
						local Weapon = t11.fetch("Weapon", 4, "GunSkill", "Lasso")

						if type(Weapon) == "table" then
							if Weapon.Ok then
								t1.twisters += 1
								t48.note = "Spun the Twister on " .. n13 .. " monsters"
								t6.add(t48.note, "twist" .. t1.twisters)
								task.wait(2.4)
							end
						end
					end

					t22.free("twister")

					return
				end
			end
		end
	}
	t49 = {}
	t49.step = function()
		local v890 = v36()

		if v24("showLasso") and v890 then
			local sphere = t49.sphere

			if not sphere then
				sphere = Instance.new("Part")
				sphere.Name = "NEOXLassoRange"
				sphere.Shape = Enum.PartType.Ball
				sphere.Anchored = true
				sphere.CanCollide = false
				sphere.CanQuery = false
				sphere.CanTouch = false
				sphere.CastShadow = false
				sphere.Material = Enum.Material.ForceField
				sphere.Color = Color3.fromRGB(255, 190, 80)
				sphere.Transparency = 0.5
				sphere.Parent = workspace.CurrentCamera
				t49.sphere = sphere
			elseif not sphere.Parent then
				sphere = Instance.new("Part")
				sphere.Name = "NEOXLassoRange"
				sphere.Shape = Enum.PartType.Ball
				sphere.Anchored = true
				sphere.CanCollide = false
				sphere.CanQuery = false
				sphere.CanTouch = false
				sphere.CastShadow = false
				sphere.Material = Enum.Material.ForceField
				sphere.Color = Color3.fromRGB(255, 190, 80)
				sphere.Transparency = 0.5
				sphere.Parent = workspace.CurrentCamera
				t49.sphere = sphere
			end

			local v892 = t30.range() * 2

			if sphere.Size.X ~= v892 then
				sphere.Size = Vector3.new(v892, v892, v892)
			end

			sphere.CFrame = CFrame.new(v890.Position)
		elseif t49.sphere then
			pcall(function()
				t49.sphere:Destroy()
			end)
			t49.sphere = nil
		end
	end
	t50 = {
		saved = nil,
		save = function()
			local v893 = v36()
			local v894 = t12.center()

			if not v893 then
				return
			end

			if v894 then
				t50.saved = {
					rel = v894:PointToObjectSpace(v893.Position),
					onTrain = true
				}
			else
				t50.saved = {
					pos = v893.Position,
					onTrain = false
				}
			end

			v30("Saved Spot", "Saved. Use Back To My Saved Spot to return, even after the train moves.", "Success")
		end
	}

	do
		t50.back = function()
			local saved = t50.saved

			if not saved then
				v30("Saved Spot", "Save a spot first.", "Warning")

				return
			end

			if not saved.onTrain then
				t14.to(saved.pos, 2)
			elseif t12.center() then
				t14.to(function()
					local v896 = t12.center()

					return v896 and v896:PointToWorldSpace(saved.rel) or nil
				end, 2)
			end
		end
	end

	t51 = {
		startAt = os.clock(),
		cashStart = nil,
		stationStart = 0,
		lastState = nil,
		step = function()
			local v897 = t12.state()

			if t51.lastState == "Ended" and v897 ~= "Ended" or t51.cashStart == nil then
				t51.startAt = os.clock()
				t51.cashStart = t13.cash()
				t51.stationStart = t12.station()
			end

			t51.lastState = v897
		end
	}

	do
		t51.text = function()
			local v898 = math.max((os.clock() - t51.startAt) / 60, 0.01)
			local v899 = math.max(t13.cash() - (t51.cashStart or t13.cash()), 0)

			return table.concat({
				"Run Time: " .. v33(os.clock() - t51.startAt),
				"Stations This Run: " .. math.max(t12.station() - t51.stationStart, 0),
				"Cash Now: " .. v34(t13.cash()) .. " | Gained: " .. v34(v899) .. " (" .. string.format("%.1f", v899 / v898) .. " per minute)"
			}, "\n")
		end
	end

	t52 = {
		lastStation = -1,
		trader = false
	}

	do
		t52.step = function()
			if not v24("shopAlerts") then
				return
			end

			if t12.atStation() and t12.station() ~= t52.lastStation then
				t52.lastStation = t12.station()
				task.wait(2)

				local t85 = {}

				for k, stallName in pairs(t43.stallNames) do
					if k ~= "Supplies" and t26.stall(k) then
						table.insert(t85, stallName)
					end
				end

				if #t85 > 0 then
					table.sort(t85)
					v30("Shops Here", table.concat(t85, ", "), "Info")
				end
			end

			local trader = t44.prompt() ~= nil

			if trader and not t52.trader then
				v30("Wandering Trader", "The Wandering Trader is here!", "Success")
			end

			t52.trader = trader
		end
	end

	t53 = {
		note = "Off",
		seen = setmetatable({}, {
			__mode = "k"
		}),
		done = setmetatable({}, {
			__mode = "k"
		}),
		weird = function(p120)
			local v904 = type(p120) == "table" and p120 or {}

			for _, v in ipairs(v904) do
				if t8[v] then
					return t8[v]
				end
			end

			return nil
		end,
		docBad = function(p121)
			if type(p121) ~= "table" then
				return nil
			end

			local v907 = v32(p121.Photo, 0)

			if v907 == -1 then
				return "No Photo"
			end

			if v907 > 0 then
				return "Wrong Photo"
			end

			local v908 = tonumber(p121.Age)

			if v908 and (v908 < 1 or v908 > 120) then
				return "Impossible Age"
			end

			return nil
		end,
		busy = function(p122)
			local value = rawget(p122, "Busy")

			if type(value) ~= "function" and type(value) ~= "table" then
				return false
			end

			local ok, result = pcall(value)

			return ok and result == true
		end
	}
	t53.step = function()
		if not v60("autoBag") then
			t53.note = "Off"

			return
		end

		local BagCheckController = t9.get("BagCheckController")

		if not BagCheckController then
			t53.note = "Waiting for the game"

			return
		end

		local value = rawget(BagCheckController, "Session")

		if not value then
			t53.note = "No bag open"
			t53.startStep()

			return
		end

		if value.Closing or value.Deciding or value.Waiting or t53.busy(BagCheckController) then
			return
		end

		t53.seen[value] = t53.seen[value] or os.clock()

		if os.clock() - t53.seen[value] < 0.7 then
			return
		end

		if t53.done[value] and os.clock() - t53.done[value] < 1.5 then
			return
		end

		t53.done[value] = os.clock()

		local refusedAPassenger = t53.weird(value.Items) or t53.docBad(value.Document)

		if refusedAPassenger then
			t53.note = "Refused a passenger: " .. refusedAPassenger
			t1.bagsDeclined += 1
			t6.add("Refused a passenger (" .. refusedAPassenger .. ")", "bagno" .. t1.bagsDeclined)
			pcall(BagCheckController.Decline, BagCheckController)
		else
			if value.Document or value.IdOnly then
				t1.bagsLet += 1
				t53.note = "Let a passenger on"
			else
				t53.note = "Bag is clean, checking passport"
			end

			pcall(BagCheckController.LetOn, BagCheckController)
		end
	end
	t53.startStep = function()
		if not v60("autoBagStart") or not t12.atStation() or not t13.ok() then
			return
		end

		if v31("bagstart", 2.5) then
			return
		end

		local v915 = t15.list({
			BagCheck = true,
			Suitcase = true
		})[1]

		if not v915 or not t22.claim("bag", 6) then
			return
		end

		t22.note = "opening a bag"
		t53.note = "Opening the next bag"
		t15.use(v915, true)
		t22.free("bag")
	end

	do
		t20.scan = function()
			if t20.cache and os.clock() - t20.cacheAt < 2 then
				return t20.cache
			end

			local cache = {
				take = {},
				feed = {},
				corpse = {},
				edenCoal = {},
				brazier = {}
			}

			for _, v in ipairs({
				"Train",
				"Station",
				"Passengers",
				"EdenFinale",
				"LanternPavilion"
			}) do
				local v919 = workspace:FindFirstChild(v)

				if v919 then
					for i, descendant in ipairs(v919:GetDescendants()) do
						local attribute = descendant:GetAttribute("CoalAction")

						if attribute ~= "Take" then
							if attribute == "EdenCoal" then
								table.insert(cache.edenCoal, descendant)
							elseif attribute ~= "Feed" then
								if attribute == "Corpse" then
									table.insert(cache.corpse, descendant)
								end
							elseif descendant:GetAttribute("EdenBrazier") then
								table.insert(cache.brazier, descendant)
							else
								table.insert(cache.feed, descendant)
							end
						elseif descendant.Parent then
							if not descendant.Parent:GetAttribute("Exposed") then
								if i % 3000 ~= 0 then
									continue
								end

								task.wait()

								continue
							end

							table.insert(cache.take, descendant)
						end

						if i % 3000 == 0 then
							task.wait()
						end
					end
				end
			end

			local now = os.clock()

			t20.cache = cache
			t20.cacheAt = now

			return cache
		end
	end

	t20.nearest = function(p123)
		local v924
		local v925

		for _, v in ipairs(p123) do
			if v.Parent then
				local v928 = t14.dist(v)

				if not v925 or v928 < v925 then
					v924 = v
					v925 = v928
				end
			end
		end

		return v924
	end

	do
		t20.hitPart = function(p124)
			if p124:GetAttribute("CoalAction") == "Corpse" and p124:GetAttribute("NPCProxy") then
				local NPCPhysicsProxy = p124:FindFirstChild("NPCPhysicsProxy")

				if NPCPhysicsProxy and NPCPhysicsProxy:IsA("BasePart") then
					return NPCPhysicsProxy
				end
			end

			if p124:IsA("BasePart") then
				return p124
			end

			return p124:FindFirstChildWhichIsA("BasePart", true) or p124
		end
	end

	t20.interact = function(p125)
		local v930 = t20.hitPart(p125)
		local v931 = t14.posOf(v930)

		if not v931 then
			return false
		end

		if t14.dist(v930) > 8 then
			t14.to(t14.beside(v930, 3), 2)
		end

		return t11.fire("Items", "InteractCoal", v930, v931)
	end
	t20.cap = function()
		local Coal = v63("Coal")
		local u933 = Coal and v32(Coal.MaxOwned, 3) or 3

		pcall(function()
			if type(Items.Cap) == "function" then
				u933 = v32(Items.Cap("Coal"), u933)
			end
		end)

		return math.max(u933, 1)
	end
	t20.step = function()
		if not v60("autoCoal") then
			t20.note = "Off"

			return
		end

		if not t13.ok() or t12.state() == "Ended" then
			return
		end

		local v934 = t12.fuel()

		if not v934 then
			t20.note = "Waiting for the train"

			return
		end

		local v935 = v934 < v32(t2.fuelAt, 60)
		local v936 = v60("burnCorpses")
		local v937 = t13.owned("Coal") + (v936 and t13.owned("AnomalyCorpse") or 0)

		if not (v935 or v937 ~= 0) then
			t20.note = "Fuel is fine (" .. math.floor(v32(v934)) .. "%)"

			return
		end

		if not t22.claim("coal", 20, true) then
			return
		end

		t22.note = "shoveling coal"

		local ok, result = pcall(function()
			local v940 = t20.scan()

			if v936 then
				if t13.owned("AnomalyCorpse") < 1 and t13.owned("Coal") < 1 then
					local v941 = t20.nearest(v940.corpse)

					if v941 and t14.dist(v941) < 120 then
						t20.note = "Picking up an anomaly body to burn"
						t20.interact(v941)
						task.wait(0.5)
					end
				end
			end

			if t13.owned("AnomalyCorpse") < 1 or not v936 then
				local n14 = 0

				while t13.owned("Coal") < t20.cap() and n14 < t20.cap() + 1 do
					n14 += 1

					local v943 = t20.nearest(v940.take)

					if not v943 then
						break
					end

					t20.note = "Grabbing coal"
					t20.interact(v943)
					task.wait(0.35)
				end
			end

			local v944 = t20.nearest(v940.feed)

			if not v944 then
				t20.note = "Can't find the furnace"

				return
			end

			for _, v in ipairs({
				"AnomalyCorpse",
				"Coal"
			}) do
				if v == "Coal" or v936 then
					local n15 = 0

					while t13.owned(v) >= 1 and n15 < 5 do
						if not t1.alive then
							break
						end

						n15 += 1

						local v948 = t12.fuel()

						if v948 and v948 >= 95 or t12.attr("FuelOverloaded") == true then
							t20.note = "Furnace is full, holding the rest"

							break
						end

						if not t23.equip(v) then
							break
						end

						local v949 = t13.owned(v)

						t20.note = v == "Coal" and "Feeding the furnace" or "Burning an anomaly body"
						t20.interact(v944)
						task.wait(0.45)

						if t13.owned(v) < v949 then
							if v == "Coal" then
								t1.coalFed += 1
							else
								t1.corpsesBurned += 1
							end
						end
					end
				end
			end

			local v950 = t12.fuel()

			t20.note = "Fuel " .. (v950 and math.floor(v32(v950)) or "?") .. "%"
		end)

		if not ok then
			t20.note = "Error: " .. tostring(result)
		end

		t22.free("coal")
	end
	t21.spots = function()
		local t86 = {}

		for _, v in ipairs(CollectionService:GetTagged("BreakdownSpot")) do
			if v:IsDescendantOf(workspace) then
				table.insert(t86, v)
			end
		end

		return t86
	end
	t21.promptFor = function(p126)
		if p126:IsA("ProximityPrompt") then
			return p126
		end

		local ProximityPrompt = p126:FindFirstChildWhichIsA("ProximityPrompt", true)

		if ProximityPrompt then
			return ProximityPrompt
		end

		local v955 = t14.posOf(p126)

		if not v955 then
			return nil
		end

		local v956
		local Magnitude

		for _, v in ipairs(t15.list({
			Breakdown = true,
			EngineRepair = true
		})) do
			local v960 = t14.posOf(v.Parent)

			if v960 and (v960 - v955).Magnitude < 14 and (not Magnitude or (v960 - v955).Magnitude < Magnitude) then
				Magnitude = (v960 - v955).Magnitude
				v956 = v
			end
		end

		return v956
	end
	t21.step = function()
		if not v60("autoFix") then
			t21.note = "Off"

			return
		end

		if not t13.ok() then
			return
		end

		local v961 = t21.spots()

		if #v961 == 0 then
			t21.note = "Nothing is broken"

			return
		end

		for _, v in ipairs(v961) do
			local v964 = t21.promptFor(v)

			if not v964 or not v964.Enabled or v31("fix:" .. v964:GetFullName(), 4) then
				continue
			end

			if not t22.claim("fix", 10) then
				return
			end

			t22.note = "fixing the train"

			local v965 = tostring(v:GetAttribute("Kind") or v964.ObjectText or "Breakdown")

			t21.note = "Fixing " .. v965

			if t15.use(v964, true) then
				t1.fixes += 1
				t6.add("Fixed " .. v965, "fix" .. t1.fixes)
			end

			t22.free("fix")

			return
		end
	end
	t21.puzzleStep = function()
		if not v60("autoPuzzle") then
			return
		end

		local EngineRepairController = t9.get("EngineRepairController")
		local value = EngineRepairController and rawget(EngineRepairController, "Board")

		if not value then
			return
		end

		local ok, result = pcall(value)

		if not ok or type(result) ~= "table" or not result.Session or result.Solved or type(result.Turns) ~= "table" then
			return
		end

		local Layouts = v129.Layouts and v129.Layouts[result.Layout]

		if not Layouts then
			return
		end

		for _, v in ipairs(Layouts.Order) do
			if result.Turns[v] == Layouts.Goal[v] then
				continue
			end

			t21.note = "Solving the engine pipes"
			t11.fire("EngineRepair", "TurnPipe", result.Session, v)

			return
		end

		if not v31("puzzle:" .. tostring(result.Session), 30) then
			t1.puzzles += 1
			t6.add("Solved the engine pipes", "puz" .. t1.puzzles)
		end
	end
	t54 = {
		note = "Off",
		ghosts = function()
			local t87 = {}
			local v974 = t12.model()

			if not v974 then
				return t87
			end

			for _, child in ipairs(v974:GetChildren()) do
				local RepairGhosts = child:FindFirstChild("RepairGhosts")

				if RepairGhosts then
					for _, child2 in ipairs(RepairGhosts:GetChildren()) do
						if child2:IsA("Model") and child2:GetAttribute("Key") then
							table.insert(t87, {
								car = child,
								ghost = child2,
								price = v32(child2:GetAttribute("Price"), 0)
							})
						end
					end
				end
			end

			return t87
		end,
		step = function()
			if not v60("autoCarRepair") then
				t54.note = "Off"

				return
			end

			if t12.atStation() then
				if t12.attr("DepartAt") == nil and t13.ok() then
					local CarRepairTap = ReplicatedStorage:FindFirstChild("CarRepairTap")

					if not CarRepairTap then
						return
					end

					local v981 = t54.ghosts()

					if #v981 == 0 then
						t54.note = "The train is fully repaired"

						return
					end

					for _, v in ipairs(v981) do
						local v984 = t13.cash() - v.price

						if v32(t2.keepCash, 0) <= v984 then
							if v31("car:" .. v.ghost:GetFullName(), 0.6) then
								continue
							end

							if t14.dist(v.ghost) > 30 then
								if not t22.claim("car", 6) then
									return
								end

								t22.note = "repairing the train"
								t14.to(t14.beside(v.ghost, 6), 3)
								t22.free("car")
							end

							pcall(CarRepairTap.FireServer, CarRepairTap, v.car, v.ghost:GetAttribute("Key"))
							t1.carRepairs += 1
							t54.note = "Repairing " .. tostring(v.car.Name)

							return
						end
					end

					t54.note = "Saving cash (keep amount reached)"

					return
				end
			end

			t54.note = "Repairs open while parked at a station"
		end
	}
	t55 = {
		note = "Off",
		arrivedAt = nil,
		lastState = nil
	}

	do
		t55.step = function()
			local v985 = t12.state()

			if v985 ~= t55.lastState then
				t55.lastState = v985

				if v985 == "Station" then
					t55.arrivedAt = os.clock()

					local v986 = t12.station()

					if t1.bestStation < v986 then
						t1.bestStation = v986

						if v24("hookStation") then
							task.spawn(t17.send, "Reached Station " .. v986, "**Player:** " .. tostring(LocalPlayer.DisplayName) .. "\n" .. t19.text():gsub("([^\n|]+): ", "**%1:** "), 3900150, false)
						end
					end
				end
			end

			if not v60("autoLever") then
				t55.note = "Off"

				return
			end

			if v985 ~= "Station" or t12.attr("DepartAt") ~= nil then
				t55.note = v985 == "Station" and "Leaving soon" or "Train is moving"

				return
			end

			local v987 = v32(t2.leverDelay, 20) - (os.clock() - (t55.arrivedAt or os.clock()))

			if v987 > 0 then
				t55.note = "Pulling the lever in " .. math.ceil(v987) .. "s"

				return
			end

			if v24("smartLever") then
				local waiting = t55.blocker()

				if waiting then
					t55.note = "Waiting: " .. waiting

					return
				end
			end

			if not t13.ok() or v31("lever", 6) then
				return
			end

			local Enabled = t15.list({
				Lever = true
			})[1]

			if not Enabled then
				local CabLever = workspace:FindFirstChild("CabLever")
				local ProximityPrompt = CabLever and CabLever:FindFirstChildWhichIsA("ProximityPrompt", true)

				Enabled = ProximityPrompt and ProximityPrompt.Enabled and ProximityPrompt or nil
			end

			if not Enabled or not t22.claim("lever", 6) then
				return
			end

			t22.note = "pulling the lever"
			t55.note = "Pulling the Go lever"

			if t15.use(Enabled, true) then
				t1.levers += 1
				t6.add("Pulled the Go lever", "lever" .. t1.levers)
			end

			t22.free("lever")
		end
	end
end

do
	t55.blocker = function()
		if not t12.attr("StayForNight") then
			if workspace:GetAttribute("IsNight") ~= true then
				for _, v in ipairs(t25.list()) do
					if t25.pending(v) and #t25.cues(v) == 0 then
						return "passengers still need ticket checks"
					end
				end

				local BagCheckController = t9.cache.BagCheckController

				if BagCheckController and rawget(BagCheckController, "Session") then
					return "a bag check is open"
				end

				if #t15.list({
					BagCheck = true,
					Suitcase = true
				}) > 0 then
					return "bags still waiting to be checked"
				end

				if t29.need() then
					return "the coal room needs a crate"
				end

				if #t21.spots() > 0 then
					return "the train is broken"
				end

				if t26.busyAt and os.clock() - t26.busyAt < 4 then
					return "still shopping"
				end

				return nil
			end
		end

		return "night, staying at the station"
	end
end

local t88 = {
	note = "Off",
	grabbed = setmetatable({}, {
		__mode = "k"
	}),
	list = function(p127)
		local t89 = {}

		for _, v in ipairs({
			"Loot",
			"TrainLoot"
		}) do
			local v999 = workspace:FindFirstChild(v)

			if v999 then
				for _, child in ipairs(v999:GetChildren()) do
					if child:IsA("Model") and child:GetAttribute("LootKind") == p127 and not child:GetAttribute("Vanish") and (p127 ~= "Chest" or not child:GetAttribute("Opened")) then
						table.insert(t89, child)
					end
				end
			end
		end

		return t89
	end,
	reachable = function(p128)
		if t12.atStation() then
			return t14.dist(p128) < 250
		end

		local v1002 = t12.center()
		local v1003 = t14.posOf(p128)

		return v1002 ~= nil and v1003 ~= nil and (v1003 - v1002.Position).Magnitude < 90
	end
}

do
	t88.cashStep = function()
		if not v60("autoCash") then
			t88.note = "Off"

			return
		end

		if not t13.ok() then
			return
		end

		local v1004
		local v1005

		for _, v in ipairs(t88.list("Cash")) do
			if v:GetAttribute("LootId") and (not t88.grabbed[v] or not (os.clock() - t88.grabbed[v] < 4)) and t88.reachable(v) then
				local v1008 = t14.dist(v)

				if not v1005 or v1008 < v1005 then
					v1004 = v
					v1005 = v1008
				end
			end
		end

		if not v1004 then
			t88.note = "No cash lying around"

			return
		end

		if not t22.claim("cash", 6) then
			return
		end

		t22.note = "picking up cash"
		t88.note = "Picking up " .. tostring(v1004:GetAttribute("CashKind") or "cash")
		t14.to(function()
			local v1009 = t14.posOf(v1004)

			return v1009 and v1009 + Vector3.new(0, 2.5, 0) or nil
		end, 2)
		t88.grabbed[v1004] = os.clock()
		t11.fire("Loot", "Grab", v1004:GetAttribute("LootId"))
		t1.cashPicked += 1
		t22.free("cash")
	end
end

t88.chestStep = function()
	if not v60("autoChests") or not t13.ok() then
		return
	end

	for _, v in ipairs(t88.list("Chest")) do
		local ChestPrompt = v:FindFirstChild("ChestPrompt", true)

		if not ChestPrompt or not ChestPrompt.Enabled or not t88.reachable(v) then
			continue
		end

		if v31("chest:" .. tostring(v:GetAttribute("LootId") or v:GetFullName()), 5) then
			continue
		end

		if not t22.claim("chest", 8) then
			return
		end

		t22.note = "opening a chest"
		t88.note = "Opening a " .. tostring(v:GetAttribute("Rarity") or "") .. " chest"

		if t15.use(ChestPrompt, true) then
			t1.chests += 1
			t6.add("Opened a " .. tostring(v:GetAttribute("Rarity") or "") .. " chest", "chest" .. t1.chests)
		end

		t22.free("chest")

		return
	end
end

local t90

t90 = {
	note = "Off",
	step = function()
		if not v60("autoHeal") then
			t90.note = "Off"

			return
		end

		if not t13.ok() then
			return
		end

		local v1014, v1015 = t13.health()

		if v32(t2.healAt, 45) < v1014 / v1015 * 100 then
			t90.note = "Health is fine"

			return
		end

		if t13.owned("MedKit") < 1 then
			t90.note = "Low health but no med kit"

			return
		end

		if v31("heal", 5) or not t22.claim("heal", 10, true) then
			return
		end

		t22.note = "healing"
		t90.note = "Using a med kit"

		if t23.equip("MedKit") then
			local MedKit = v63("MedKit")
			local v1017 = MedKit and v32(MedKit.Hold, 2)

			v1017 = v1017 or 2
			t11.fire("Items", "HoldStart", "MedKit")
			task.wait(v1017 + 0.15)
			t11.fire("Items", "HoldFinish", "MedKit", nil)
			t1.heals += 1
			t6.add("Healed with a med kit", "heal" .. t1.heals)
		end

		t22.free("heal")
	end
}

local t91 = {
	note = "Off"
}

do
	t91.reviveStep = function()
		if not v60("autoRevive") or not t13.ok() then
			return
		end

		local v1019 = t15.list({
			Revive = true
		})

		for _, v in ipairs(v1019) do
			if v31("rev:" .. v:GetFullName(), 4) or not (t14.dist(v.Parent) < 200) then
				continue
			end

			if not t22.claim("revive", 8) then
				return
			end

			t22.note = "reviving a teammate"
			t91.note = "Reviving " .. tostring(v.ObjectText ~= "" and v.ObjectText or "a teammate")

			if t15.use(v, true) then
				t1.revives += 1
				t6.add("Revived a teammate", "rev" .. t1.revives)
			end

			t22.free("revive")

			return
		end
	end
end

t91.bandageStep = function()
	if not v60("autoBandage") or not t13.ok() then
		return
	end

	local BandageFriend = Game and Game:FindFirstChild("BandageFriend")

	if not BandageFriend then
		return
	end

	for _, player in ipairs(Players:GetPlayers()) do
		if player == LocalPlayer or not player.Character or player:GetAttribute("Downed") == true or player:GetAttribute("Dead") == true then
			continue
		end

		local v1025 = v32(player:GetAttribute("Health"), 100)
		local v1026 = math.max(v32(player:GetAttribute("MaxHealth"), 100), 1)
		local HumanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")

		if not HumanoidRootPart or not (v1025 / v1026 < 0.6) or v31("band:" .. player.UserId, 8) or not (t14.dist(HumanoidRootPart) < 150) then
			continue
		end

		if not t22.claim("bandage", 8) then
			return
		end

		t22.note = "bandaging a teammate"
		t91.note = "Bandaging " .. player.DisplayName
		t14.to(t14.beside(HumanoidRootPart, 4), 2)
		pcall(BandageFriend.FireServer, BandageFriend, "Begin", player)
		task.wait(2.1)
		pcall(BandageFriend.FireServer, BandageFriend, "Finish", player)
		t22.free("bandage")

		return
	end
end

local t92 = {
	seq = 0,
	session = nil
}

do
	t92.step = function()
		if not v60("autoEscape") then
			return
		end

		local v1029 = v35()

		if not v1029 then
			return
		end

		local attribute = v1029:GetAttribute("LassoHolder") and v1029:GetAttribute("LassoEscapeSession")

		if not attribute then
			t92.session = nil

			return
		end

		local LassoAction = Game and Game:FindFirstChild("LassoAction")

		if not LassoAction then
			return
		end

		if t92.session ~= attribute then
			t92.session = attribute
			t92.seq = 0
			t1.escapes += 1
			t6.add("Got grabbed, breaking free", "esc" .. t1.escapes)
		end

		t92.seq += 1
		pcall(LassoAction.FireServer, LassoAction, "EscapeTap", attribute, t92.seq)
	end
end

local t93 = {
	note = "Off",
	done = {},
	labels = {},
	byLabel = {}
}

pcall(function()
	local Items = Shop.Items or {}

	for _, Item in ipairs(Items) do
		if type(Item) == "table" and Item.Id then
			local v1036 = tostring(Item.Name or Item.Id) .. " (" .. tostring(Item.Price or "?") .. " Cash)"

			if not t93.byLabel[v1036] then
				table.insert(t93.labels, v1036)
				t93.byLabel[v1036] = Item
			end
		end
	end
end)
t93.stall = function(p129)
	local v1037
	local v1038

	for _, v in ipairs(t15.list({
		Stall = true
	})) do
		if v:GetAttribute("Stall") == p129 or p129 == nil then
			local v1041 = t14.dist(v.Parent)

			if not v1038 or v1041 < v1038 then
				v1037 = v
				v1038 = v1041
			end
		end
	end

	return v1037
end

do
	t93.step = function()
		if not v24("autoBuy") then
			t93.note = "Off"

			return
		end

		if not t12.atStation() or not t13.ok() then
			t93.note = "Buys at the next station"

			return
		end

		local v1042 = t12.station()
		local buyItems = t2.buyItems or {}

		for k in pairs(buyItems) do
			local v1045 = t93.byLabel[k]
			local buy = tostring(v1045 and v1045.Id) .. ":" .. v1042

			if not v1045 or t93.done[buy] or v31("buy:" .. buy, 4) then
				continue
			end

			local v1047 = v32(v1045.Price, 0)

			if t13.cash() - v1047 < v32(t2.buyKeep, 0) then
				t93.note = "Not enough cash for " .. tostring(v1045.Name or v1045.Id)

				continue
			end

			local v1048 = t93.stall(v1045.Stall)

			if v1048 and t14.dist(v1048.Parent) > 30 then
				if not t22.claim("buy", 8) then
					return
				end

				t22.note = "shopping"
				t14.to(t14.beside(v1048.Parent, 5), 3)
				t22.free("buy")
			end

			local Economy = t11.fetch("Economy", 6, "Buy", v1045.Id)

			if type(Economy) == "table" and Economy.Ok then
				t93.done[buy] = true
				t1.bought += 1
				t93.note = "Bought " .. tostring(v1045.Name or v1045.Id)
				t6.add("Bought " .. tostring(v1045.Name or v1045.Id), "buy" .. t1.bought)
			else
				t93.note = "Could not buy " .. tostring(v1045.Name or v1045.Id) .. (type(Economy) == "table" and Economy.Reason and " (" .. tostring(Economy.Reason) .. ")" or "")
				t93.done[buy] = type(Economy) == "table" and Economy.Reason and true or nil
			end

			return
		end
	end
end

local t94 = {
	voted = setmetatable({}, {
		__mode = "k"
	})
}

t94.step = function()
	if not v60("skipCutscenes") then
		return
	end

	local Cutscenes = Game and Game:FindFirstChild("Cutscenes")
	local SkipVotes = Cutscenes and Cutscenes:FindFirstChild("SkipVotes")
	local SkipVoteRemote = Cutscenes and Cutscenes:FindFirstChild("SkipVoteRemote")

	if not SkipVotes or not SkipVoteRemote then
		return
	end

	for _, child in ipairs(SkipVotes:GetChildren()) do
		if not t94.voted[child] then
			t94.voted[child] = true
			pcall(SkipVoteRemote.FireServer, SkipVoteRemote, child.Name)
		end
	end
end

local t95

do
	t95 = {
		note = "Off",
		endedAt = nil,
		mode = function()
			if t2.runEnd then
				return t2.runEnd
			end

			return nil
		end,
		ended = function()
			return t12.state() == "Ended" or t10.get("Results", nil) ~= nil
		end
	}
end

t95.step = function()
	if t95.ended() then
		if not t95.endedAt then
			t95.endedAt = os.clock()
			t1.runs += 1
			t6.add("Run finished at station " .. t12.station(), "run" .. t1.runs)

			if v24("hookRun") then
				task.spawn(t17.send, "Run Finished", "**Player:** " .. tostring(LocalPlayer.DisplayName) .. "\n**Reached Station:** " .. t12.station() .. "\n" .. t19.text():gsub("([^\n|]+): ", "**%1:** "), 16096779, false)
			end
		end

		local v1057 = t95.mode()

		if not v1057 then
			t95.note = "Run over"

			return
		end

		local v1058 = v32(t2.endDelay, 5) - (os.clock() - t95.endedAt)

		if v1058 > 0 then
			t95.note = v1057 .. " in " .. math.ceil(v1058) .. "s"

			return
		end

		if v31("runend", 8) then
			return
		end

		t95.note = v1057 == "Play Again" and "Voting to play again" or "Going back to the lobby"
		t11.fetch("RunFlow", 8, v1057 == "Play Again" and "VoteReplay" or "ReturnToLobby")
	else
		t95.endedAt = nil

		local note = t95.mode()

		if note then
			note = "Will " .. t95.mode():lower() .. " when the run ends"
		end

		t95.note = note or "Off"
	end
end

local t96

t96 = {
	note = "No event right now",
	active = function()
		return workspace:GetAttribute("PortalEvent") == true
	end,
	text = function()
		if not t96.active() then
			return "No event right now"
		end

		local t97 = { "Portal Event: " .. tostring(workspace:GetAttribute("PortalEventPhase") or "Active") }
		local v1062 = v32(workspace:GetAttribute("PortalEventEndsAt"), 0) - v37()

		if v1062 > 0 then
			table.insert(t97, "Ends In: " .. v33(v1062))
		end

		local attribute = workspace:GetAttribute("PortalBossHP")
		local attribute2 = workspace:GetAttribute("PortalBossMax")

		if attribute and attribute2 then
			table.insert(t97, "Harvester Health: " .. v34(attribute) .. " / " .. v34(attribute2))
		end

		local aliensAlive = 0
		local PortalAliens = workspace:FindFirstChild("PortalAliens")

		if PortalAliens then
			for _, child in ipairs(PortalAliens:GetChildren()) do
				if child:IsA("Model") and not t24.dead(child) then
					aliensAlive += 1
				end
			end
		end

		table.insert(t97, "Aliens Alive: " .. aliensAlive)
		table.insert(t97, "Strikes Dodged: " .. t1.dodges)

		return table.concat(t97, "\n")
	end
}

do
	t96.dodgeStep = function()
		if not v60("dodgeStrikes") then
			return
		end

		local HarvesterWarnings = workspace:FindFirstChild("HarvesterWarnings")
		local v1070 = v36()

		if not HarvesterWarnings or not v1070 then
			return
		end

		local v1071 = v37()

		for _, child in ipairs(HarvesterWarnings:GetChildren()) do
			if not child:IsA("BasePart") then
				continue
			end

			if child.Name:sub(-4) ~= "Zone" then
				continue
			end

			local v1074 = v32(child:GetAttribute("StrikeAt"), 0) - v1071

			if not (v1074 > -0.3) or not (v1074 < 2.5) then
				continue
			end

			local v1075 = child.CFrame:PointToObjectSpace(v1070.Position)
			local v1076, v1077

			if child.Shape == Enum.PartType.Cylinder then
				v1076 = math.min(child.Size.Y, child.Size.Z) / 2
				v1077 = Vector2.new(v1075.Y, v1075.Z).Magnitude < v1076 + 2
			else
				v1076 = math.max(child.Size.X, child.Size.Z) / 2
				v1077 = math.abs(v1075.X) < child.Size.X / 2 + 2 and math.abs(v1075.Z) < child.Size.Z / 2 + 2
			end

			if not v1077 then
				continue
			end

			local vector3 = Vector3.new(v1070.Position.X - child.Position.X, 0, v1070.Position.Z - child.Position.Z)
			local Unit = vector3.Magnitude > 0.5 and vector3.Unit or Vector3.new(child.CFrame.RightVector.X, 0, child.CFrame.RightVector.Z).Unit

			t14.place(Vector3.new(child.Position.X, v1070.Position.Y, child.Position.Z) + Unit * (v1076 + 5))
			t1.dodges += 1
			t6.add("Dodged a Harvester strike", "dodge" .. t1.dodges)

			return
		end
	end
end

t96.alertStep = function()
	if not v24("eventAlerts") then
		t96.was = t96.active()

		return
	end

	local v1080 = t96.active()

	if v1080 and not t96.was then
		v30("Event", "The Portal Event just started!", "Success")
	end

	t96.was = v1080
end

do
	t19.perHour = function(p130)
		local v1081 = (os.clock() - t1.startClock) / 3600

		return v1081 > 0.01 and v34(p130 / v1081) or "0"
	end
end

local function text()
	local t98 = {
		"Session: " .. v33(os.clock() - t1.startClock),
		"Cash: " .. v34(t13.cash()) .. " | Best Station: " .. math.max(t1.bestStation, t12.station()),
		"Monsters Killed: " .. t1.kills .. " (" .. t19.perHour(t1.kills) .. "/h) | Anomalies Flung: " .. t1.lassoed,
		"Twisters Spun: " .. t1.twisters .. " | Braziers Fed: " .. t1.braziers,
		"Class Abilities Used: " .. t1.classUses .. " | Dynamite Thrown: " .. t1.dynamite .. " | Salvage Stowed: " .. t1.salvage,
		"Passengers Approved: " .. t1.approved .. " | Bags Let On: " .. t1.bagsLet .. " | Refused: " .. t1.bagsDeclined,
		"Coal Fed: " .. t1.coalFed .. " | Bodies Burned: " .. t1.corpsesBurned .. " | Crates Stacked: " .. (t1.crates or 0),
		"Breakdowns Fixed: " .. t1.fixes .. " | Pipes Solved: " .. t1.puzzles .. " | Car Repairs: " .. t1.carRepairs,
		"Cash Picked Up: " .. t1.cashPicked .. " | Chests: " .. t1.chests,
		"Revives: " .. t1.revives .. " | Heals: " .. t1.heals .. " | Broke Free: " .. t1.escapes,
		"Upgrades Bought: " .. t1.upgrades .. " | Add-Ons Placed: " .. t1.builds .. " | Magician Perks: " .. t1.magic,
		"Trader Buys: " .. t1.traderBuys .. " | Repair Kits Used: " .. t1.kitsUsed,
		"Items Bought: " .. t1.bought .. " | Levers Pulled: " .. t1.levers .. " | Runs: " .. t1.runs
	}

	return table.concat(t98, "\n")
end

t19.text = text

do
	t17.request = function()
		return type(request) == "function" and request or type(http_request) == "function" and http_request or type(syn) == "table" and syn.request or nil
	end
end

local function send(p131, p132, p133, p134)
	local v1098 = tostring(t2.webhook or "")

	if not v1098:match("^https://") then
		return false, "Paste your Discord webhook link first."
	end

	local v1099 = t17.request()

	if not v1099 then
		return false, "Your executor can't send webhooks."
	end

	local match = tostring(t2.hookPing or ""):match("^%s*(%d+)%s*$")
	local v1101 = HttpService
	local JSONEncode = HttpService.JSONEncode
	local t99 = {
		content = p134 and v24("hookPingOn") and match and "<@" .. match .. ">" or nil
	}
	local t100 = {
		title = p131,
		description = p132
	}
	local v1106 = p133

	t100.color = v1106 or 9133302
	t100.footer = {
		text = "NEOX HUB | The Last Train"
	}
	t100.timestamp = DateTime.now():ToIsoDate()

	local embeds = { t100 }

	t99.embeds = embeds

	local ok, result = pcall(v1099, {
		Url = v1098,
		Method = "POST",
		Headers = {
			["Content-Type"] = "application/json"
		},
		Body = JSONEncode(v1101, t99)
	})

	if ok then
		return true
	end

	return false, tostring(result)
end

t17.send = send

local t101

t101 = {
	lastReport = os.clock(),
	step = function()
		if v24("hookReport") then
			local v1110 = os.clock() - t101.lastReport

			if v32(t2.hookEvery, 30) * 60 <= v1110 then
				t101.lastReport = os.clock()
				task.spawn(t17.send, "The Last Train Progress Report", "**Player:** " .. tostring(LocalPlayer.DisplayName) .. "\n" .. t19.text():gsub("([^\n|]+): ", "**%1:** "), 2278750, false)
			end
		end
	end
}

local t102 = {
	marks = {},
	tick = 0
}

do
	t102.root = function()
		if t102.folder and t102.folder.Parent then
			return t102.folder
		end

		local Folder = Instance.new("Folder")

		Folder.Name = HttpService:GenerateGUID(false)

		if not pcall(function()
			Folder.Parent = type(gethui) == "function" and gethui() or game:GetService("CoreGui")
		end) or not Folder.Parent then
			Folder.Parent = LocalPlayer:WaitForChild("PlayerGui")
		end

		t102.folder = Folder

		return Folder
	end
end

do
	local function part(p135)
		if p135:IsA("BasePart") then
			return p135
		end

		if p135:IsA("Model") then
			return t24.aimPart(p135)
		end

		return p135:FindFirstChildWhichIsA("BasePart", true)
	end

	t102.part = part
end

do
	t102.mark = function(p136, p137, p138, p139)
		local v1114 = t102.marks[p136]

		if not v1114 then
			local v1115 = t102.part(p136)

			if not v1115 then
				return
			end

			local BillboardGui = Instance.new("BillboardGui")

			BillboardGui.AlwaysOnTop = true
			BillboardGui.LightInfluence = 0
			BillboardGui.Size = UDim2.fromOffset(220, 36)
			BillboardGui.StudsOffset = Vector3.new(0, 3, 0)
			BillboardGui.Adornee = v1115

			local TextLabel = Instance.new("TextLabel")

			TextLabel.BackgroundTransparency = 1
			TextLabel.Size = UDim2.fromScale(1, 1)
			TextLabel.Font = Enum.Font.GothamBold
			TextLabel.TextSize = 13
			TextLabel.TextStrokeTransparency = 0.35
			TextLabel.Parent = BillboardGui
			BillboardGui.Parent = t102.root()
			v1114 = {
				bb = BillboardGui,
				tl = TextLabel
			}

			if p139 and p136:IsA("Model") then
				local Highlight = Instance.new("Highlight")

				Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				Highlight.FillTransparency = 0.65
				Highlight.OutlineTransparency = 0
				Highlight.Adornee = p136
				Highlight.Parent = t102.root()
				v1114.hl = Highlight
			end

			t102.marks[p136] = v1114
		end

		if v1114.tl.Text ~= p137 then
			v1114.tl.Text = p137
		end

		v1114.tl.TextColor3 = p138

		if v1114.hl then
			v1114.hl.FillColor = p138
			v1114.hl.OutlineColor = p138
		end

		v1114.seen = t102.tick
	end
end

t102.clear = function()
	for k, mark in pairs(t102.marks) do
		pcall(function()
			mark.bb:Destroy()

			if mark.hl then
				mark.hl:Destroy()
			end
		end)
		t102.marks[k] = nil
	end
end

local t103, t104, t105, t106, t107

do
	local t108 = {
		Anomaly = Color3.fromRGB(255, 60, 60),
		Chaser = Color3.fromRGB(255, 150, 50),
		Event = Color3.fromRGB(190, 90, 255)
	}

	t102.step = function()
		t102.tick += 1

		local v1127 = v36()
		local v1128 = v32(t2.espDist, 1000)

		local function v1129(p140, p141, p142, p143)
			local v1130 = t14.posOf(p140)

			if not v1130 then
				return
			end

			local Magnitude = v1127 and (v1130 - v1127.Position).Magnitude or 0

			if v1128 < Magnitude then
				return
			end

			t102.mark(p140, p141 .. " [" .. math.floor(Magnitude) .. "]", p142, p143)
		end

		if v24("espAnomalies") then
			for _, v in ipairs(t24.candidates()) do
				local v1134 = t24.kind(v)

				if t108[v1134] and not t24.dead(v) then
					local v1135 = v1134 == "Chaser"

					if v1135 then
						v1135 = tostring(v:GetAttribute("EnemyType") or "Chaser")
					end

					v1135 = v1135 or v1134 == "Event" and "Portal Monster" or "ANOMALY"

					local attribute = v:GetAttribute("Health")

					if type(attribute) == "number" then
						v1135 ..= " " .. math.floor(attribute) .. " HP"
					end

					v1129(v, v1135, t108[v1134], true)
				end
			end
		end

		if v24("espSuspects") or v24("espSafe") then
			for _, v in ipairs(t25.list()) do
				if v:GetAttribute("Hostile") ~= true then
					local v1139 = t25.cues(v)

					if not (#v1139 > 0) or v:GetAttribute("IDChecked") == true then
						if v24("espSafe") then
							local v1140 = v:GetAttribute("IDChecked") == true

							v1129(v, v1140 and "Checked" or "Not Checked", v1140 and Color3.fromRGB(90, 220, 140) or Color3.fromRGB(230, 230, 230), false)
						end
					elseif v24("espSuspects") then
						v1129(v, "SUSPECT: " .. table.concat(v1139, ", "), Color3.fromRGB(255, 90, 90), true)
					end
				end
			end
		end

		if v24("espLoot") then
			for _, v in ipairs(t88.list("Cash")) do
				v1129(v, tostring(v:GetAttribute("CashKind") or "Cash") .. (v:GetAttribute("Value") and " " .. tostring(v:GetAttribute("Value")) or ""), Color3.fromRGB(255, 215, 80), false)
			end

			for _, v in ipairs(t88.list("Chest")) do
				v1129(v, tostring(v:GetAttribute("Rarity") or "") .. " Chest", Color3.fromRGB(255, 180, 60), true)
			end
		end

		if v24("espBreakdowns") then
			for _, v in ipairs(t21.spots()) do
				v1129(v:IsA("ProximityPrompt") and v.Parent or v, "BROKEN: " .. tostring(v:GetAttribute("Kind") or "Breakdown"), Color3.fromRGB(255, 120, 200), false)
			end
		end

		if v24("espTeam") then
			for _, player in ipairs(Players:GetPlayers()) do
				if player ~= LocalPlayer and player.Character then
					local v1149 = player:GetAttribute("Downed") == true
					local v1150 = v32(player:GetAttribute("Health"), 0)

					v1129(player.Character, player.DisplayName .. (v1149 and " (DOWNED)" or " " .. math.floor(v1150) .. " HP"), v1149 and Color3.fromRGB(255, 80, 80) or Color3.fromRGB(110, 180, 255), true)
				end
			end
		end

		for k, mark in pairs(t102.marks) do
			if not (mark.seen == t102.tick and k.Parent) then
				pcall(function()
					mark.bb:Destroy()

					if mark.hl then
						mark.hl:Destroy()
					end
				end)
				t102.marks[k] = nil
			end
		end
	end
	t103 = {
		sphere = nil
	}
	t103.step = function()
		local v1153 = v36()

		if v24("showAura") and v1153 then
			local sphere = t103.sphere

			if not sphere or not sphere.Parent then
				sphere = Instance.new("Part")
				sphere.Name = "NEOXAura"
				sphere.Shape = Enum.PartType.Ball
				sphere.Anchored = true
				sphere.CanCollide = false
				sphere.CanQuery = false
				sphere.CanTouch = false
				sphere.CastShadow = false
				sphere.Material = Enum.Material.ForceField
				sphere.Color = Color3.fromRGB(140, 90, 255)
				sphere.Transparency = 0.55
				sphere.Parent = workspace.CurrentCamera
				t103.sphere = sphere
			end

			local v1155 = v32(t2.auraRange, 250) * 2

			if sphere.Size.X ~= v1155 then
				sphere.Size = Vector3.new(v1155, v1155, v1155)
			end

			sphere.CFrame = CFrame.new(v1153.Position)
		elseif t103.sphere then
			pcall(function()
				t103.sphere:Destroy()
			end)
			t103.sphere = nil
		end
	end
	t104 = {
		step = function()
			local v1156 = v32(t2.silentFov, 0)

			if v24("showFov") and v1156 > 0 then
				local gui = t104.gui

				if not gui or not gui.Parent then
					local ScreenGui = Instance.new("ScreenGui")

					ScreenGui.Name = HttpService:GenerateGUID(false)
					ScreenGui.IgnoreGuiInset = true
					ScreenGui.ResetOnSpawn = false
					ScreenGui.DisplayOrder = 999
					pcall(function()
						ScreenGui.Parent = type(gethui) == "function" and gethui() or game:GetService("CoreGui")
					end)

					if not ScreenGui.Parent then
						ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
					end

					local Frame = Instance.new("Frame")

					Frame.Name = "Ring"
					Frame.AnchorPoint = Vector2.new(0.5, 0.5)
					Frame.BackgroundTransparency = 1
					Frame.Parent = ScreenGui

					local UICorner = Instance.new("UICorner")

					UICorner.CornerRadius = UDim.new(1, 0)
					UICorner.Parent = Frame

					local UIStroke = Instance.new("UIStroke")

					UIStroke.Color = Color3.fromRGB(170, 120, 255)
					UIStroke.Thickness = 1.5
					UIStroke.Parent = Frame
					t104.gui = ScreenGui
					t104.frame = Frame
				end

				local CurrentCamera = workspace.CurrentCamera
				local v1163

				if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
					v1163 = CurrentCamera.ViewportSize / 2
				else
					local mouseLocation = UserInputService:GetMouseLocation()

					v1163 = Vector2.new(mouseLocation.X, mouseLocation.Y)
				end

				t104.frame.Position = UDim2.fromOffset(v1163.X, v1163.Y)
				t104.frame.Size = UDim2.fromOffset(v1156 * 2, v1156 * 2)
			elseif t104.gui then
				pcall(function()
					t104.gui:Destroy()
				end)
				t104.gui = nil
			end
		end
	}
	t105 = {
		orig = nil,
		mod = nil
	}
	t105.hook = function()
		if t105.orig then
			return
		end

		local Shared = Game and Game:FindFirstChild("Shared")
		local v1166 = t7.mod(Shared and Shared:FindFirstChild("ShotRay"))

		if type(v1166) ~= "table" or type(rawget(v1166, "Cast")) ~= "function" then
			return
		end

		local orig = rawget(v1166, "Cast")

		t105.orig = orig
		t105.mod = v1166
		v1166.Cast = function(p144, p145, p146, ...)
			local v1168 = orig(p144, p145, p146, ...)

			if not t1.alive or not v24("wallbang") or typeof(p146) ~= "RaycastParams" or p146.FilterType ~= Enum.RaycastFilterType.Exclude then
				return v1168
			end

			if v1168 and v1168.Instance and t24.shootableOf(v1168.Instance) then
				return v1168
			end

			local ok, result = pcall(function()
				local v1171 = table.clone(p146.FilterDescendantsInstances)
				local v1172 = v1168

				for i = 1, 8 do
					if not v1172 or not v1172.Instance then
						return nil
					end

					local v1174 = t24.shootableOf(v1172.Instance)

					if v1174 then
						return t24.isBad(v1174) and v1172 or nil
					end

					table.insert(v1171, v1172.Instance)

					local raycastParams = RaycastParams.new()

					raycastParams.FilterType = Enum.RaycastFilterType.Exclude
					raycastParams.FilterDescendantsInstances = v1171
					raycastParams.IgnoreWater = p146.IgnoreWater
					raycastParams.CollisionGroup = p146.CollisionGroup
					raycastParams.RespectCanCollide = p146.RespectCanCollide
					v1172 = orig(p144, p145, raycastParams)
				end

				return nil
			end)

			if not ok or not result then
				return v1168
			end

			return result
		end
	end
	t105.unhook = function()
		if t105.mod and t105.orig then
			t105.mod.Cast = t105.orig
		end

		t105.orig = nil
		t105.mod = nil
	end
	t106 = {
		bound = false,
		frame = function()
			if not t1.alive or not v24("aimLock") then
				return
			end

			if not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
				return
			end

			local ok, result, result2 = pcall(t24.pick, true, v32(t2.silentFov, 0))

			if ok and result and result2 and workspace.CurrentCamera then
				workspace.CurrentCamera.CFrame = CFrame.lookAt(workspace.CurrentCamera.CFrame.Position, result2.Position)
			end
		end,
		bind = function()
			if t106.bound then
				return
			end

			t106.bound = true
			pcall(function()
				RunService:BindToRenderStep("NEOXAimLock", Enum.RenderPriority.Camera.Value + 1, t106.frame)
			end)
		end
	}
	t106.unbind = function()
		if t106.bound then
			pcall(function()
				RunService:UnbindFromRenderStep("NEOXAimLock")
			end)
			t106.bound = false
		end
	end
	t107 = {
		beams = {}
	}
	t107.step = function()
		local v1179 = v36()
		local t109 = {}

		if v24("tracers") and v1179 then
			local NEOXTracerFrom = v1179:FindFirstChild("NEOXTracerFrom")

			if not NEOXTracerFrom then
				NEOXTracerFrom = Instance.new("Attachment")
				NEOXTracerFrom.Name = "NEOXTracerFrom"
				NEOXTracerFrom.Parent = v1179
			end

			local n16 = 0

			for _, v in ipairs(t24.candidates()) do
				local v1185 = t24.kind(v)

				if t108 and t108[v1185] and not t24.dead(v) and n16 < 20 then
					local v1186 = t24.aimPart(v)

					if v1186 and (v1186.Position - v1179.Position).Magnitude <= v32(t2.espDist, 1000) then
						n16 += 1
						t109[v] = true

						local v1187 = t107.beams[v]

						if not v1187 or not v1187.beam.Parent or v1187.a1.Parent ~= v1186 or v1187.beam.Attachment0 ~= NEOXTracerFrom then
							if v1187 then
								pcall(function()
									v1187.beam:Destroy()
									v1187.a1:Destroy()
								end)
							end

							local Attachment = Instance.new("Attachment")

							Attachment.Parent = v1186

							local Beam = Instance.new("Beam")

							Beam.Attachment0 = NEOXTracerFrom
							Beam.Attachment1 = Attachment
							Beam.Width0 = 0.12
							Beam.Width1 = 0.12
							Beam.FaceCamera = true
							Beam.LightInfluence = 0
							Beam.Color = ColorSequence.new(t108[v1185])
							Beam.Transparency = NumberSequence.new(0.2)
							Beam.Parent = v1179
							t107.beams[v] = {
								beam = Beam,
								a1 = Attachment
							}
						end
					end
				end
			end
		end

		for k, beam in pairs(t107.beams) do
			if not t109[k] then
				pcall(function()
					beam.beam:Destroy()
					beam.a1:Destroy()
				end)
				t107.beams[k] = nil
			end
		end
	end
end

local t110 = {
	parts = {}
}

local function step()
	if v24("xray") then
		local v1194 = t12.model()

		if not v1194 then
			return
		end

		for _, descendant in ipairs(v1194:GetDescendants()) do
			if descendant:IsA("BasePart") and not t110.parts[descendant] and descendant.Transparency < 0.9 and descendant.Name ~= "Floor" and descendant.Name ~= "Deck" then
				t110.parts[descendant] = true
				descendant.LocalTransparencyModifier = 0.7
			end
		end
	elseif next(t110.parts) then
		for k in pairs(t110.parts) do
			pcall(function()
				k.LocalTransparencyModifier = 0
			end)
		end

		table.clear(t110.parts)
	end
end

t110.step = step

local t111

t111 = {
	saved = nil,
	step = function()
		if v24("thirdPerson") then
			if not t111.saved then
				t111.saved = {
					LocalPlayer.CameraMode,
					LocalPlayer.CameraMaxZoomDistance,
					LocalPlayer.CameraMinZoomDistance
				}
			end

			if LocalPlayer.CameraMode ~= Enum.CameraMode.Classic then
				LocalPlayer.CameraMode = Enum.CameraMode.Classic
			end

			if LocalPlayer.CameraMaxZoomDistance < 25 then
				LocalPlayer.CameraMaxZoomDistance = 25
			end

			if LocalPlayer.CameraMinZoomDistance < 10 then
				LocalPlayer.CameraMinZoomDistance = 10
			end
		elseif t111.saved then
			local saved = t111.saved

			t111.saved = nil
			pcall(function()
				LocalPlayer.CameraMinZoomDistance = saved[3]
				LocalPlayer.CameraMaxZoomDistance = saved[2]
				LocalPlayer.CameraMode = saved[1]
			end)
		end
	end
}

local t112 = {
	text = function()
		local BagCheckController = t9.cache.BagCheckController
		local value = BagCheckController and rawget(BagCheckController, "Session")

		if not value then
			return "No bag open right now"
		end

		local t113 = {}
		local Items = type(value.Items) == "table" and value.Items or {}

		for _, Item in ipairs(Items) do
			local ItemById = Anomalies.ItemById and Anomalies.ItemById[Item]

			table.insert(t113, (t8[Item] and "WEIRD: " or "") .. (ItemById and ItemById.Name or tostring(Item)))
		end

		local Document = value.Document

		if type(Document) == "table" then
			local insert = table.insert
			local v1210 = t113
			local v1211 = tostring(Document.Name or "?")
			local v1212 = tostring(Document.Age or "?")
			local v1213 = t53.docBad(Document) and " (" .. t53.docBad(Document) .. ")"

			insert(v1210, "Passport: " .. v1211 .. ", age " .. v1212 .. (v1213 or ""))
		end

		table.insert(t113, (t53.weird(value.Items) or t53.docBad(value.Document)) and "Verdict: REFUSE" or "Verdict: Let them on")

		return table.concat(t113, "\n")
	end
}
local t114

t114 = {
	fovSaved = nil,
	fov = function()
		if not workspace.CurrentCamera then
			return
		end

		if v24("fovOn") then
			t114.fovSaved = t114.fovSaved or workspace.CurrentCamera.FieldOfView
			workspace.CurrentCamera.FieldOfView = v32(t2.fov, 90)
		elseif t114.fovSaved then
			workspace.CurrentCamera.FieldOfView = t114.fovSaved
			t114.fovSaved = nil
		end
	end
}
t114.light = function()
	local v1215 = v24("bright")
	local v1216 = v24("noFog")

	if (v1215 or v1216) and not t1.lightSaved then
		t1.lightSaved = {
			Brightness = Lighting.Brightness,
			ClockTime = Lighting.ClockTime,
			FogEnd = Lighting.FogEnd,
			FogStart = Lighting.FogStart,
			GlobalShadows = Lighting.GlobalShadows,
			Ambient = Lighting.Ambient,
			OutdoorAmbient = Lighting.OutdoorAmbient,
			ExposureCompensation = Lighting.ExposureCompensation
		}
		t1.atmos = {}

		for _, child in ipairs(Lighting:GetChildren()) do
			if child:IsA("Atmosphere") then
				t1.atmos[child] = {
					child.Density,
					child.Haze
				}
			elseif child:IsA("ColorCorrectionEffect") or child:IsA("BloomEffect") or child:IsA("BlurEffect") then
				t1.atmos[child] = {
					enabled = child.Enabled
				}
			end
		end
	end

	if v1215 then
		Lighting.Brightness = 2.5
		Lighting.ClockTime = 14
		Lighting.GlobalShadows = false
		Lighting.Ambient = Color3.fromRGB(190, 190, 190)
		Lighting.OutdoorAmbient = Color3.fromRGB(190, 190, 190)
		Lighting.ExposureCompensation = 0.4

		local pairs_ = pairs
		local atmos = t1.atmos or {}

		for k, atmo in pairs_(atmos) do
			if k.Parent and atmo.enabled ~= nil and k:IsA("ColorCorrectionEffect") then
				k.Enabled = false
			end
		end
	end

	if v1216 then
		Lighting.FogEnd = 1000000
		Lighting.FogStart = 1000000

		local pairs_ = pairs
		local atmos = t1.atmos or {}

		for k in pairs_(atmos) do
			if k.Parent and k:IsA("Atmosphere") then
				k.Density = 0
				k.Haze = 0
			end
		end
	end

	if not (v1215 or v1216 or not t1.lightSaved) then
		for k, v in pairs(t1.lightSaved) do
			pcall(function()
				Lighting[k] = v
			end)
		end

		local pairs_ = pairs
		local atmos = t1.atmos or {}

		for k, atmo in pairs_(atmos) do
			pcall(function()
				if k:IsA("Atmosphere") then
					local v1232 = atmo[2]

					k.Density = atmo[1]
					k.Haze = v1232
				elseif atmo.enabled ~= nil then
					k.Enabled = atmo.enabled
				end
			end)
		end

		t1.lightSaved = nil
		t1.atmos = nil
	end
end
t114.particles = function(p147)
	if p147 then
		for _, descendant in ipairs(workspace:GetDescendants()) do
			if (descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Beam") or descendant:IsA("Smoke") or descendant:IsA("Fire") or descendant:IsA("Sparkles")) and descendant.Enabled then
				t1.fxHidden[descendant] = true
				descendant.Enabled = false
			end
		end
	else
		for k in pairs(t1.fxHidden) do
			if k.Parent then
				pcall(function()
					k.Enabled = true
				end)
			end
		end

		table.clear(t1.fxHidden)
	end
end
t114.graphics = function(p148)
	if not p148 or t1.gfxSaved then
		if not p148 and t1.gfxSaved then
			local gfxSaved = t1.gfxSaved

			t1.gfxSaved = nil
			Lighting.GlobalShadows = gfxSaved.shadows
			pcall(function()
				if gfxSaved.quality then
					settings().Rendering.QualityLevel = gfxSaved.quality
				end
			end)
		end
	else
		t1.gfxSaved = {
			shadows = Lighting.GlobalShadows
		}
		pcall(function()
			t1.gfxSaved.quality = settings().Rendering.QualityLevel
			settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
		end)
		Lighting.GlobalShadows = false
	end
end
t114.others = function()
	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer and player.Character then
			for _, descendant in ipairs(player.Character:GetDescendants()) do
				if descendant:IsA("BasePart") or descendant:IsA("Decal") then
					pcall(function()
						local localTransparencyModifier = v24("hideOthers") and 1

						descendant.LocalTransparencyModifier = localTransparencyModifier or 0
					end)
				end
			end
		end
	end
end

local function v1242(p149)
	local v1243 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p149)
	local ok, result = pcall(function()
		return game:HttpGet(v1243)
	end)

	if not ok then
		return {}
	end

	local v1246 = v38(result)
	local data = v1246 and type(v1246.data) == "table" and v1246.data or {}

	return data
end

t18.to = function(p150)
	pcall(function()
		TeleportService:TeleportToPlaceInstance(game.PlaceId, p150, LocalPlayer)
	end)
end
t18.go = function(p151)
	local t115 = {}
	local v1249 = v1242
	local v1250 = p151 and "Asc" or "Desc"

	for _, v in ipairs(v1249(v1250)) do
		if v.id ~= game.JobId then
			if (v.playing or 0) < (v.maxPlayers or 0) then
				if p151 then
					if not ((v.playing or 0) > 0) then
						continue
					end
				end

				table.insert(t115, v)
			end
		end
	end

	if #t115 == 0 then
		return false
	end

	t18.to(p151 and t115[1].id or t115[math.random(1, #t115)].id)

	return true
end
t18.rejoin = function()
	if not (#Players:GetPlayers() <= 1) and v46() then
		t18.to(game.JobId)
	else
		pcall(function()
			TeleportService:Teleport(Places.Lobby or game.PlaceId, LocalPlayer)
		end)
	end
end
t18.lobby = function()
	pcall(function()
		TeleportService:Teleport(Places.Lobby or game.PlaceId, LocalPlayer)
	end)
end
t18.step = function()
	if v24("pingHop") then
		local n17 = 0

		pcall(function()
			n17 = LocalPlayer:GetNetworkPing() * 1000
		end)

		if v32(t2.hopPing, 400) < n17 then
			t18.since = t18.since or os.clock()

			if os.clock() - t18.since > 20 and not v31("pinghop", 60) then
				t18.since = nil
				v30("Server", "Ping is high, rejoining.", "Info")
				t18.rejoin()
			end
		else
			t18.since = nil
		end
	end
end
t18.onError = function()
	if v60("autoReconnect") and not v31("reconnect", 20) then
		task.delay(4, t18.rejoin)
	end
end

local v1254

do
	v1254 = function(p152)
		if type(setfpscap) ~= "function" then
			return false
		end

		pcall(setfpscap, p152)

		return true
	end
end

local v1255, v1256, v1257, v1258, t116, v1260, v1261, v1262, v1263, v1264
local v1265, v1266, v1267, v1268, v1269, v1270, v1271, v1272, v1273

do
	local function v1274(p153, p154)
		pcall(function()
			p153:Set(p154)
		end)
		pcall(function()
			local value = rawget(p153, "_frame")
			local Content = value and value:FindFirstChild("Content", true)

			if Content and Content:IsA("TextLabel") and Content.Text ~= p154 then
				Content.Text = p154
			end
		end)
	end
	local function v1277(p155, p156, p157)
		if type(p155) ~= "table" then
			return
		end

		local v1278 = p157 or 0.5

		for _, v in ipairs(p156) do
			v.value = nil
			v.busy = false
			v.startedAt = 0
		end

		local function v1281()
			local t117 = {}

			for _, v in ipairs(p156) do
				local value = v.value

				if v.busy and os.clock() - v.startedAt > 4 then
					value = "Not responding"
				end

				if value ~= false then
					table.insert(t117, (v.label and v.label .. ": " or "") .. tostring(value or "Checking..."))
				end
			end

			return table.concat(t117, "\n")
		end
		local function v1286(p158)
			if p158.busy then
				if os.clock() - p158.startedAt < 4 then
					return
				end
			end

			local now = os.clock()

			p158.busy = true
			p158.startedAt = now
			task.spawn(function()
				local ok, result = pcall(p158.fn)

				if ok and result == false then
					p158.value = false
				elseif ok then
					p158.value = result ~= nil and tostring(result) or "None"
				else
					p158.value = "Error: " .. tostring(result):gsub("^.-:%d+: ", "")
				end

				p158.busy = false
			end)
		end

		local u1290

		local function v1291()
			if type(p155) ~= "table" then
				return true
			end

			local ok, result = pcall(function()
				local value = rawget(p155, "_frame")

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
			local v1296 = not ok or result ~= false

			return v1296
		end
		local function v1297()
			if not t1.alive or not v1291() then
				return
			end

			for _, v in ipairs(p156) do
				v1286(v)
			end

			local v1300 = v1281()

			if v1300 ~= u1290 then
				u1290 = v1300
				v1274(p155, v1300)
			end
		end

		v1274(p155, v1281())

		local n18 = 0
		local connection

		connection = RunService.Heartbeat:Connect(function()
			if not t1.alive then
				connection:Disconnect()

				return
			end

			if v1278 <= os.clock() - n18 then
				n18 = os.clock()
				v1297()
			end
		end)
		table.insert(t4, connection)
		task.spawn(function()
			while t1.alive do
				task.wait(v1278 * 2)

				if v1278 * 2 <= os.clock() - n18 then
					n18 = os.clock()
					v1297()
				end
			end
		end)
	end

	v1255 = function(p159, p160, p161)
		v1277(p159, { {
			fn = p160
		} }, p161)
	end
	v1256 = function(p162, p163)
		local ok, result = pcall(p163)

		if not ok then
			v30("NEOX HUB", p162 .. " failed to load: " .. tostring(result), "Error")
		end
	end
	v1257 = function(p164, p165)
		local ok, result = pcall(p165)

		if not ok then
			v30("NEOX HUB", p164 .. " section failed: " .. tostring(result), "Error")
		end
	end
	v1258 = function(p166)
		local function v1307(p167)
			if type(p167) == "table" then
				p167 = p167[1]
			end

			t2[p166] = p167
		end

		return v1307
	end

	local function v1308(p168)
		local function v1309(p169)
			t2[p168] = v39(p169)
		end

		return v1309
	end

	t116 = {}

	local function v1310(p170, p171, p172, p173)
		local v1311 = p170:Toggle({
			Title = p171,
			Value = false,
			Flag = p172,
			Callback = function(p174)
				pcall(p173, p174)
			end
		})

		if v1311 and (p171:sub(1, 5) == "Auto " or p171:sub(1, 4) == "Full") then
			table.insert(t116, v1311)
		end

		if v1311 then
			t3.els[p172] = v1311
		end

		return v1311
	end
	local function v1312(p175, p176, p177, p178, p179, p180, p181, p182)
		local v1313 = p175:Slider({
			Title = p176,
			Step = p181 or 1,
			Value = {
				Min = p178,
				Max = p179,
				Default = p180
			},
			Flag = p177,
			Callback = function(p183)
				pcall(p182, p183)
			end
		})

		if v1313 then
			t3.sliders = t3.sliders or {}
			t3.sliders[p177] = v1313
		end

		return v1313
	end
	local function v1314(p184, p185, p186)
		return p184:Button({
			Title = p185,
			Callback = function()
				task.spawn(pcall, p186)
			end
		})
	end
	local function v1315(p187, p188, p189)
		return p187:Paragraph({
			Title = p188,
			Content = p189
		})
	end
	local function v1316(p190, p191, p192, p193, p194)
		if type(p192) ~= "table" or #p192 == 0 then
			p192 = { "Loading..." }
		end

		return p190:Dropdown({
			Title = p191,
			Values = p192,
			Multi = true,
			AllowNone = true,
			Flag = p193,
			Callback = v1308(p194)
		})
	end
	local function v1317(p195, p196, p197, p198, p199)
		if type(p197) ~= "table" or #p197 == 0 then
			p197 = { "Loading..." }
		end

		return p195:Dropdown({
			Title = p196,
			Values = p197,
			AllowNone = true,
			Flag = p198,
			Callback = v1258(p199)
		})
	end
	local function v1318(p200, p201, p202, p203)
		return v1310(p200, p201, p202, v1258(p203))
	end

	v1260 = function(p204)
		p204:Section("Live Status")
		v1257("Live Status", function()
			v1277(v1315(p204, "What Is Happening", "Checking..."), {
				{
					label = "Me",
					fn = t13.text
				},
				{
					label = "Train",
					fn = t12.text
				},
				{
					label = "Doing",
					fn = function()
						local v1319 = t22.owner and os.clock() < t22.untilT

						if v1319 then
							v1319 = t22.note:sub(1, 1):upper() .. t22.note:sub(2)
						end

						return v1319 or "Watching"
					end
				},
				{
					label = "Combat",
					fn = function()
						return t24.note
					end
				},
				{
					label = "Lasso",
					fn = function()
						return t30.note
					end
				},
				{
					label = "Passengers",
					fn = function()
						return t25.note
					end
				},
				{
					label = "Bags",
					fn = function()
						return t53.note
					end
				},
				{
					label = "Furnace",
					fn = function()
						return t20.note
					end
				},
				{
					label = "Repairs",
					fn = function()
						return t21.note
					end
				},
				{
					label = "Loot",
					fn = function()
						return t88.note
					end
				},
				{
					label = "Upgrades",
					fn = function()
						return t26.note
					end
				},
				{
					label = "Run End",
					fn = function()
						return t95.note
					end
				}
			}, 0.5)
		end)
		p204:Section("Run")
		v1257("Run", function()
			v1317(p204, "When The Run Ends", {
				"Play Again",
				"Return To Lobby"
			}, "RunEnd", "runEnd")
			v1312(p204, "Wait Before Playing Again (Seconds)", "EndDelay", 0, 60, 5, 1, v1258("endDelay"))
			v1318(p204, "Auto Skip Cutscenes", "SkipCutscenes", "skipCutscenes")
			v1318(p204, "Teleport Back If I Fall Off The Train", "StayOnTrain", "stayOnTrain")
		end)
		p204:Section("Survival")
		v1257("Survival", function()
			v1318(p204, "Auto Heal With Med Kits", "AutoHeal", "autoHeal")
			v1312(p204, "Heal When Health Is Below (%)", "HealAt", 10, 90, 45, 5, v1258("healAt"))
			v1318(p204, "Auto Revive Downed Teammates (Teleports)", "AutoRevive", "autoRevive")
			v1318(p204, "Auto Bandage Hurt Teammates (Teleports)", "AutoBandage", "autoBandage")
			v1318(p204, "Auto Break Free When Grabbed", "AutoEscape", "autoEscape")
			v1318(p204, "Auto Dodge Spitter Spit", "DodgeSpit", "dodgeSpit")
			v1318(p204, "Auto Sprint", "AutoSprint", "autoSprint")
			v1318(p204, "Stay In The Light At Night", "StayLight", "stayLight")
			v1318(p204, "Retreat To The Cab When Health Is Low", "RetreatLow", "retreatLow")
			v1312(p204, "Retreat When Health Is Below (%)", "RetreatAt", 5, 60, 25, 5, v1258("retreatAt"))
			v1310(p204, "Disable Jumpscares", "NoJumpscare", function(p205)
				t2.noJumpscare = p205
				t42.step()
			end)
			v1318(p204, "Warn Me About Anomalies, Chasers And Breakdowns", "MonsterAlerts", "monsterAlerts")
			v1255(v1315(p204, "Survival Status", "Checking..."), function()
				return "Heal: " .. t90.note .. "\nTeammates: " .. t91.note .. "\nRevives: " .. t1.revives .. " | Heals: " .. t1.heals .. " | Broke Free: " .. t1.escapes
			end, 1)
		end)
	end
	v1261 = function(p206)
		p206:Section("Kill Aura")
		v1257("Kill Aura", function()
			v1318(p206, "Auto Shoot Monsters (Kill Aura)", "KillAura", "killAura")
			v1316(p206, "Only Shoot These (Empty = All Monsters)", {
				"Anomalies",
				"Chasers",
				"Event Monsters"
			}, "AuraTargets", "auraTargets")
			v1312(p206, "Kill Aura Range", "AuraRange", 30, 400, 250, 10, v1258("auraRange"))
			v1318(p206, "Show Kill Aura Range", "ShowAura", "showAura")
			v1317(p206, "Shoot First", {
				"Closest",
				"Lowest Health",
				"Highest Health",
				"Anomalies First"
			}, "AuraPriority", "auraPriority")
			v1255(v1315(p206, "Combat Status", "Checking..."), function()
				local Ammo = t10.get("Ammo", nil)
				local Magazine = t10.get("Magazine", nil)

				return t24.note .. "\nMonsters Killed: " .. t1.kills .. (Ammo and Magazine and "\nAmmo: " .. tostring(Ammo) .. " / " .. tostring(Magazine) or "")
			end, 0.5)
		end)
		p206:Section("Guns")
		v1257("Guns", function()
			v1318(p206, "Auto Equip My Best Gun", "AutoEquip", "autoEquip")
			v1318(p206, "Auto Reload", "AutoReload", "autoReload")
			v1318(p206, "Silent Aim (My Shots Hit The Nearest Monster)", "SilentAim", "silentAim")
			v1312(p206, "Silent Aim And Aim Lock FOV (0 = Whole Screen)", "SilentFov", 0, 600, 0, 10, v1258("silentFov"))
			v1318(p206, "Show FOV Circle", "ShowFov", "showFov")
			v1310(p206, "Aim Lock (Hold Right Click)", "AimLock", function(p207)
				t2.aimLock = p207

				if p207 then
					t106.bind()
				else
					t106.unbind()
				end
			end)
			v1318(p206, "Triggerbot (Shoots When I Aim At A Monster)", "Triggerbot", "triggerbot")
			v1310(p206, "Shoot Through Walls (Some Hits May Not Count)", "Wallbang", function(p208)
				t2.wallbang = p208

				if p208 then
					t105.hook()
				end
			end)
			v1318(p206, "No Reload Downtime (Swaps To A Loaded Gun)", "GunSwap", "gunSwap")
			v1315(p206, "About Reloading", "The game server counts your bullets, so no script can skip a reload for real. No Reload Downtime swaps to another loaded gun the moment yours runs dry, and your other guns refill while put away. With Auto Buy Upgrades on, it also buys a second gun if you only own one.")
		end)
		p206:Section("Gun Mods")
		v1257("Gun Mods", function()
			v1310(p206, "No Spread (Every Bullet Goes Straight)", "NoSpread", function(p209)
				t2.noSpread = p209
				t31.apply()
			end)
			v1310(p206, "No Recoil", "NoRecoil", function(p210)
				t2.noRecoil = p210
				t31.apply()
			end)
			v1310(p206, "Rapid Fire (Some Extra Shots May Not Count)", "RapidFire", function(p211)
				t2.rapidFire = p211
				t31.apply()
			end)
			v1312(p206, "Rapid Fire Speed (x)", "RapidSpeed", 2, 10, 2, 1, function(p212)
				t2.rapidSpeed = p212
				t31.apply()
			end)
		end)
		p206:Section("Lasso")
		v1257("Lasso", function()
			v1318(p206, "Lasso Aim Assist (My Lasso Hits The Nearest Anomaly)", "LassoAssist", "lassoAssist")
			v1318(p206, "Auto Fling Anomalies I Lasso Off The Train", "AutoFling", "autoFling")
			v1318(p206, "Auto Use Lasso Twister On Monster Groups", "AutoTwister", "autoTwister")
			v1318(p206, "Show Lasso Range", "ShowLasso", "showLasso")
			v1255(v1315(p206, "Twister Status", "Checking..."), function()
				return t48.note
			end, 1)
		end)
		p206:Section("Abilities")
		v1257("Abilities", function()
			v1318(p206, "Auto Use My Class Ability", "AutoClass", "autoClass")
			v1318(p206, "Auto Throw Dynamite At Monster Groups", "AutoDynamite", "autoDynamite")
			v1318(p206, "Auto Lasso Trackside Salvage (Free Timber For Repairs)", "AutoSalvage", "autoSalvage")
			v1255(v1315(p206, "Ability Status", "Checking..."), function()
				return "Class: " .. t39.note .. "\nDynamite: " .. t41.note .. "\nSalvage: " .. t40.note
			end, 1)
		end)
		p206:Section("Risky")
		v1257("Risky", function()
			v1318(p206, "Also Shoot Suspicious Passengers (Wrong Ones Cost Cash)", "ShootSuspects", "shootSuspects")
		end)
	end
	v1262 = function(p213)
		p213:Section("Anomaly Passengers")
		v1257("Anomaly Passengers", function()
			v1318(p213, "Auto Lasso Anomalies And Fling Them Off The Train", "AutoLasso", "autoLasso")
			v1318(p213, "Walk To Anomalies To Lasso Them (Teleports)", "LassoTp", "lassoTp")
			v1318(p213, "Also Lasso Chasers", "LassoChasers", "lassoChasers")
			v1255(v1315(p213, "Lasso Status", "Checking..."), function()
				return t30.note .. "\nAnomalies Flung: " .. t1.lassoed
			end, 1)
		end)
		p213:Section("Ticket Checks")
		v1257("Ticket Checks", function()
			v1318(p213, "Auto Approve Normal Passengers", "AutoApprove", "autoApprove")
			v1318(p213, "Walk To Passengers To Check Them (Teleports)", "ApproveTp", "approveTp")
			v1255(v1315(p213, "Ticket Status", "Checking..."), function()
				return t25.note .. "\nApproved This Session: " .. t1.approved
			end, 1)
		end)
		p213:Section("Bag Checks")
		v1257("Bag Checks", function()
			v1318(p213, "Auto Check Bags (Refuses Weird Items And Fake Passports)", "AutoBag", "autoBag")
			v1318(p213, "Auto Open The Next Bag At Stations (Teleports)", "AutoBagStart", "autoBagStart")
			v1255(v1315(p213, "Bag Status", "Checking..."), function()
				return t53.note .. "\nLet On: " .. t1.bagsLet .. " | Refused: " .. t1.bagsDeclined
			end, 1)
		end)
		p213:Section("Bag Inspector")
		v1257("Bag Inspector", function()
			v1255(v1315(p213, "The Bag I Am Checking", "Checking..."), t112.text, 0.5)
		end)
		p213:Section("All Passengers")
		v1257("All Passengers", function()
			v1255(v1315(p213, "Every Passenger On Board", "Checking..."), t38.passengers, 1)
		end)
		p213:Section("Suspicious Passengers")
		v1257("Suspicious Passengers", function()
			v1255(v1315(p213, "Who Looks Wrong", "Checking..."), function()
				local t118 = {}

				for _, v in ipairs(t25.list()) do
					if v:GetAttribute("Hostile") == true then
						table.insert(t118, tostring(v:GetAttribute("IDName") or "Passenger") .. ": REVEALED ANOMALY")
					elseif v:GetAttribute("IDChecked") ~= true then
						local v1325 = t25.cues(v)

						if #v1325 > 0 then
							table.insert(t118, tostring(v:GetAttribute("IDName") or "Passenger") .. ": " .. table.concat(v1325, ", "))
						end
					end
				end

				local v1326 = #t118 > 0 and table.concat(t118, "\n")

				return v1326 or "Nobody looks suspicious right now"
			end, 1)
		end)
	end
	v1263 = function(p214)
		p214:Section("Train Info")
		v1257("Train Info", function()
			v1255(v1315(p214, "Train Right Now", "Checking..."), t38.train, 1)
		end)
		p214:Section("Furnace")
		v1257("Furnace", function()
			v1318(p214, "Auto Feed The Furnace", "AutoCoal", "autoCoal")
			v1312(p214, "Feed When Fuel Is Below (%)", "FuelAt", 10, 100, 60, 5, v1258("fuelAt"))
			v1318(p214, "Burn Anomaly Bodies For Fuel", "BurnCorpses", "burnCorpses")
			v1318(p214, "Auto Keep The Coal Room Stocked (Buys And Stacks Crates)", "AutoCrate", "autoCrate")
			v1318(p214, "Auto Light Eden Braziers (Finale)", "AutoEden", "autoEden")
			v1255(v1315(p214, "Furnace Status", "Checking..."), function()
				return t12.text() .. "\n" .. t20.note .. "\nCoal Room: " .. t29.note .. "\nCoal Fed: " .. t1.coalFed .. " | Bodies Burned: " .. t1.corpsesBurned
			end, 1)
		end)
		p214:Section("Repairs")
		v1257("Repairs", function()
			v1318(p214, "Auto Fix Breakdowns (Teleports)", "AutoFix", "autoFix")
			v1318(p214, "Auto Solve The Engine Pipe Puzzle", "AutoPuzzle", "autoPuzzle")
			v1318(p214, "Auto Repair Damaged Carriages (Costs Cash)", "AutoCarRepair", "autoCarRepair")
			v1318(p214, "Auto Use Repair Kits On Broken Cars", "AutoRepairKit", "autoRepairKit")
			v1312(p214, "Keep At Least This Much Cash", "KeepCash", 0, 2000, 0, 25, v1258("keepCash"))
			v1255(v1315(p214, "Repair Status", "Checking..."), function()
				return "Breakdowns: " .. t21.note .. "\nRepair Kits: " .. t45.note .. "\nCarriages: " .. t54.note .. "\nFixed: " .. t1.fixes .. " | Pipes Solved: " .. t1.puzzles .. " | Car Repairs: " .. t1.carRepairs
			end, 1)
		end)
		p214:Section("Train Add-Ons")
		v1257("Train Add-Ons", function()
			v1318(p214, "Auto Place Add-Ons I Carry (Sentries, Plating, Spikes, Torches)", "AutoBuild", "autoBuild")
			v1318(p214, "Auto Man The Roof Gun While The Train Moves", "AutoRoof", "autoRoof")
			v1255(v1315(p214, "Add-On Status", "Checking..."), function()
				return "Building: " .. t27.note .. "\nRoof Gun: " .. t28.note .. "\nAdd-Ons Placed: " .. t1.builds
			end, 1)
		end)
		p214:Section("Departure")
		v1257("Departure", function()
			v1318(p214, "Auto Pull The Go Lever", "AutoLever", "autoLever")
			v1318(p214, "Smart Lever (Waits Until Checks, Coal And Repairs Are Done)", "SmartLever", "smartLever")
			v1312(p214, "Pull The Lever After Arriving (Seconds)", "LeverDelay", 5, 120, 20, 5, v1258("leverDelay"))
			v1318(p214, "Auto Push The Plunger To Clear The Tracks", "AutoPlunger", "autoPlunger")
			v1255(v1315(p214, "Departure Status", "Checking..."), function()
				return t55.note .. "\nLevers Pulled: " .. t1.levers
			end, 1)
		end)
	end
	v1264 = function(p215)
		p215:Section("Loot")
		v1257("Loot", function()
			v1318(p215, "Auto Collect Cash (Teleports)", "AutoCash", "autoCash")
			v1318(p215, "Auto Open Chests (Teleports)", "AutoChests", "autoChests")
			v1255(v1315(p215, "Loot Status", "Checking..."), function()
				return t88.note .. "\nCash Picked Up: " .. t1.cashPicked .. " | Chests: " .. t1.chests .. "\nWallet: " .. v34(t13.cash()) .. " Cash"
			end, 1)
		end)
	end
	v1265 = function(p216)
		p216:Section("Shop Right Now")
		v1257("Shop Right Now", function()
			v1255(v1315(p216, "What This Station Sells", "Checking..."), t43.text, 2)
		end)
		p216:Section("Buy Now")
		v1257("Buy Now", function()
			v1317(p216, "Item To Buy", t43.labels, "ShopPick", "shopPick")
			v1312(p216, "How Many To Buy", "ShopTimes", 1, 10, 1, 1, v1258("shopTimes"))
			v1314(p216, "Buy Selected Item", function()
				t43.buyNotify(t2.shopPick and t43.byLabel[t2.shopPick], v32(t2.shopTimes, 1))
			end)
			v1318(p216, "Teleport Back After Buying", "ShopReturn", "shopReturn")
			v1255(v1315(p216, "Last Purchase", "Ready"), function()
				return t43.note
			end, 1)
		end)
		p216:Section("Quick Buy")
		v1257("Quick Buy", function()
			v1314(p216, "Buy Bandages (Heals The Whole Crew)", function()
				t43.buyNotify(t43.byId("HealthKit"), 1)
			end)
			v1314(p216, "Buy Repair (Fixes Every Broken Car)", function()
				t43.buyNotify(t43.byId("Repair"), 1)
			end)
			v1314(p216, "Buy A Coal Crate", function()
				t43.buyNotify(t43.byId("Coal"), 1)
			end)
			v1314(p216, "Buy Dynamite x3", function()
				t43.buyNotify(t43.byId("Dynamite"), 1)
			end)
			v1314(p216, "Buy The Best Gun I Can Afford", function()
				local v1327 = t43.bestGun()

				if not v1327 then
					v30("Shop", "No better gun you can afford here.", "Info")

					return
				end

				t43.buyNotify(v1327, 1)
			end)
			v1314(p216, "Buy Every Upgrade I Can Afford", t43.allUpgrades)
		end)
		p216:Section("Auto Upgrade")
		v1257("Auto Upgrade", function()
			v1318(p216, "Auto Buy Upgrades At Every Station (Teleports)", "AutoUpgrade", "autoUpgrade")
			v1316(p216, "What To Buy (Empty = Everything)", t26.CATS, "UpgradeCats", "upgradeCats")
			v1312(p216, "Keep At Least This Much Cash", "UpKeep", 0, 2000, 0, 25, v1258("upKeep"))
			v1255(v1315(p216, "Upgrade Status", "Checking..."), function()
				return t26.note .. "\nUpgrades Bought: " .. t1.upgrades .. " | Magician Perks: " .. t1.magic
			end, 1)
		end)
		p216:Section("Auto Buy Every Station")
		v1257("Auto Buy Every Station", function()
			v1316(p216, "Items To Buy At Every Station", t93.labels, "BuyItems", "buyItems")
			v1318(p216, "Auto Buy Selected Items", "AutoBuy", "autoBuy")
			v1312(p216, "Keep At Least This Much Cash", "BuyKeep", 0, 2000, 0, 25, v1258("buyKeep"))
			v1255(v1315(p216, "Auto Buy Status", "Checking..."), function()
				return t93.note .. "\nItems Bought: " .. t1.bought
			end, 1)
		end)
		p216:Section("Magician")
		v1257("Magician", function()
			v1317(p216, "Magician Perk I Want Most", t26.magicNames, "MagicFirst", "magicFirst")
			v1314(p216, "Visit The Magician Now", function()
				if not t43.open() then
					v30("Magician", "Shops only open while the train is parked at a station.", "Warning")

					return
				end

				if t26.stall("Magician") then
					t26.magic(true)
					v30("Magician", t26.note, "Info")

					return
				end

				v30("Magician", "The Magician is not at this station.", "Warning")
			end)
		end)
		p216:Section("Shop Alerts")
		v1257("Shop Alerts", function()
			v1318(p216, "Tell Me Which Shops And Traders Are Here", "ShopAlerts", "shopAlerts")
		end)
		p216:Section("Wandering Trader")
		v1257("Wandering Trader", function()
			v1316(p216, "Trader Items To Buy", t44.labels, "TraderItems", "traderItems")
			v1318(p216, "Auto Buy From The Wandering Trader (Teleports)", "AutoTrader", "autoTrader")
			v1312(p216, "Keep At Least This Much Cash", "TraderKeep", 0, 2000, 0, 25, v1258("traderKeep"))
			v1255(v1315(p216, "Trader", "Checking..."), function()
				return t44.text() .. "\n" .. t44.note
			end, 3)
		end)
		p216:Section("Selling")
		v1257("Selling", function()
			v1315(p216, "About Selling", "This game has no selling during a run. Cash only goes into guns, upgrades, add-ons and supplies, so the best way to use it is Auto Buy Upgrades with a keep amount.")
		end)
	end
	v1266 = function(p217)
		p217:Section("Portal Event")
		v1257("Portal Event", function()
			v1318(p217, "Auto Shoot Portal Aliens And The Harvester", "EventAura", "eventAura")
			v1318(p217, "Auto Dodge Harvester Strikes", "DodgeStrikes", "dodgeStrikes")
			v1318(p217, "Tell Me When The Portal Event Starts", "EventAlerts", "eventAlerts")
			v1255(v1315(p217, "Event Status", "Checking..."), t96.text, 1)
		end)
	end
	v1267 = function(p218)
		p218:Section("This Run")
		v1257("This Run", function()
			v1255(v1315(p218, "Current Run", "Checking..."), t51.text, 1)
		end)
		p218:Section("Session")
		v1257("Session", function()
			v1255(v1315(p218, "This Session", "Checking..."), t19.text, 1)
		end)
		p218:Section("Farm Log")
		v1257("Farm Log", function()
			v1255(v1315(p218, "What The Farm Did", "Nothing yet"), t6.text, 1)
			v1314(p218, "Copy Farm Log", function()
				v20:Copy(t6.text() .. "\n\n" .. t19.text())
				v30("Farm Log", "Copied. Paste it to report a problem.", "Success")
			end)
		end)
	end
	v1268 = function(p219)
		p219:Section("Discord Webhook")
		v1257("Discord Webhook", function()
			p219:Input({
				Title = "Webhook Link",
				Placeholder = "https://discord.com/api/webhooks/...",
				Flag = "WebhookUrl",
				Callback = function(p220)
					t2.webhook = tostring(p220 or "")
				end
			})
			p219:Input({
				Title = "My Discord User ID (For Pings)",
				Placeholder = "123456789012345678",
				Flag = "WebhookPing",
				Callback = function(p221)
					t2.hookPing = tostring(p221 or "")
				end
			})
			v1318(p219, "Ping Me With Reports", "HookPingOn", "hookPingOn")
			v1314(p219, "Send Test Message", function()
				local v1328, v1329 = t17.send("NEOX HUB Connected", t19.text(), nil, true)

				v30("Webhook", v1328 and "Test message sent." or v1329, v1328 and "Success" or "Warning")
			end)
		end)
		p219:Section("Events")
		v1257("Events", function()
			v1318(p219, "Run Finished", "HookRun", "hookRun")
			v1318(p219, "New Best Station Reached", "HookStation", "hookStation")
		end)
		p219:Section("Progress")
		v1257("Progress", function()
			v1310(p219, "Send A Progress Report", "HookReport", function(p222)
				t2.hookReport = p222
				t101.lastReport = os.clock()
			end)
			v1312(p219, "Send A Report Every (Minutes)", "HookEvery", 5, 240, 30, 5, v1258("hookEvery"))
		end)
	end
	v1269 = function(p223)
		p223:Section("Train")
		v1257("Train", function()
			v1314(p223, "Teleport To The Cab", t37.cab)
			v1314(p223, "Teleport To The Furnace", t37.furnace)
			v1314(p223, "Teleport To The Coal Room", t37.coalRoom)
			v1314(p223, "Teleport To The Train Roof", t37.roof)
			v1314(p223, "Teleport To The Last Carriage", t37.lastCar)
		end)
		p223:Section("Station")
		v1257("Station", function()
			v1314(p223, "Teleport To The Go Lever", t37.lever)
			v1314(p223, "Teleport To Basics (Coal, Repairs, Bandages)", function()
				t37.stall("Supplies", "Basics")
			end)
			v1314(p223, "Teleport To The Gunsmith", function()
				t37.stall("Weapons", "the Gunsmith")
			end)
			v1314(p223, "Teleport To The Gunslinger", function()
				t37.stall("GunSlinger", "the Gunslinger")
			end)
			v1314(p223, "Teleport To The Engineer", function()
				t37.stall("AddOns", "the Engineer")
			end)
			v1314(p223, "Teleport To Upgrades", function()
				t37.stall("Perks", "Upgrades")
			end)
			v1314(p223, "Teleport To The Magician", function()
				t37.stall("Magician", "the Magician")
			end)
		end)
		p223:Section("Teammates")
		v1257("Teammates", function()
			v1314(p223, "Teleport To The Nearest Downed Teammate", t37.downed)
			v1314(p223, "Teleport To A Random Teammate", t37.teammate)
		end)
		p223:Section("Saved Spot")
		v1257("Saved Spot", function()
			v1314(p223, "Save My Spot (Moves With The Train)", t50.save)
			v1314(p223, "Back To My Saved Spot", t50.back)
		end)
		p223:Section("Click Teleport")
		v1257("Click Teleport", function()
			v1318(p223, "Click Teleport (Hold Left Ctrl And Click)", "ClickTp", "clickTp")
		end)
	end
	v1270 = function(p224)
		p224:Section("ESP")
		v1257("ESP", function()
			v1318(p224, "Anomaly And Chaser ESP", "EspAnomalies", "espAnomalies")
			v1318(p224, "Suspicious Passenger ESP (Shows Why)", "EspSuspects", "espSuspects")
			v1318(p224, "Checked Passenger ESP", "EspSafe", "espSafe")
			v1318(p224, "Cash And Chest ESP", "EspLoot", "espLoot")
			v1318(p224, "Breakdown ESP", "EspBreakdowns", "espBreakdowns")
			v1318(p224, "Teammate ESP", "EspTeam", "espTeam")
			v1318(p224, "Monster Tracers", "Tracers", "tracers")
			v1312(p224, "ESP Max Distance", "EspDist", 50, 3000, 1000, 50, v1258("espDist"))
		end)
		p224:Section("World")
		v1257("World", function()
			v1310(p224, "X-Ray Train Walls", "Xray", function(p225)
				t2.xray = p225
				t110.step()
			end)
			v1310(p224, "Remove Rain, Snow And Storms", "NoWeather", function(p226)
				t2.noWeather = p226
				t36.step()
			end)
			v1310(p224, "Full Bright", "Bright", function(p227)
				t2.bright = p227
				t114.light()
			end)
			v1310(p224, "No Fog", "NoFog", function(p228)
				t2.noFog = p228
				t114.light()
			end)
		end)
		p224:Section("Camera")
		v1257("Camera", function()
			v1318(p224, "Custom Field Of View", "FovOn", "fovOn")
			v1310(p224, "Third Person Camera", "ThirdPerson", function(p229)
				t2.thirdPerson = p229
				t111.step()
			end)
			v1312(p224, "Field Of View", "Fov", 50, 120, 90, 1, v1258("fov"))
		end)
	end
	v1271 = function(p230)
		p230:Section("Protection")
		v1257("Protection", function()
			v1318(p230, "Anti AFK", "AntiAfk", "antiAfk")
		end)
		p230:Section("Interact")
		v1257("Interact", function()
			v1310(p230, "Instant Interact (No Hold Time)", "InstantPrompts", function(p231)
				t2.instantPrompts = p231
				t35.step()
			end)
			v1310(p230, "Longer Interact Reach", "LongReach", function(p232)
				t2.longReach = p232
				t35.step()
			end)
			v1318(p230, "Auto Read Lore Signs", "AutoLore", "autoLore")
		end)
		p230:Section("Movement")
		v1257("Movement", function()
			v1318(p230, "Custom Walk Speed", "WsOn", "wsOn")
			v1312(p230, "Walk Speed", "Ws", 16, 120, 30, 1, v1258("ws"))
			v1318(p230, "Custom Jump Power", "JpOn", "jpOn")
			v1312(p230, "Jump Power", "Jp", 20, 200, 50, 1, v1258("jp"))
			v1318(p230, "Infinite Jump", "InfJump", "infJump")
			v1318(p230, "Noclip", "Noclip", "noclip")
			v1318(p230, "Fly", "Fly", "fly")
			v1312(p230, "Fly Speed", "FlySpeed", 10, 200, 60, 5, v1258("flySpeed"))
		end)
		p230:Section("Teleport Settings")
		v1257("Teleport Settings", function()
			v1312(p230, "Teleport Speed", "TpSpeed", 20, 200, 50, 5, v1258("tpSpeed"))
			v1255(v1315(p230, "Teleport Status", "Checking..."), t14.text, 1)
			v1318(p230, "Instant Teleport (Riskier)", "InstantTp", "instantTp")
		end)
	end
	v1272 = function(p233)
		p233:Section("Performance")
		v1257("Performance", function()
			v1310(p233, "FPS Cap", "FpsCapOn", function(p234)
				t2.fpsOn = p234

				if p234 then
					if not v1254(v32(t2.fpsCap, 60)) then
						v30("Performance", "Your executor can't change the FPS cap.", "Warning")
					end

					t1.fpsSet = true
				else
					v1254(0)
				end
			end)
			v1312(p233, "Max FPS", "FpsCap", 10, 360, 60, 5, function(p235)
				t2.fpsCap = p235

				if v24("fpsOn") then
					v1254(p235)
				end
			end)
			v1310(p233, "No Rendering", "NoRender", function(p236)
				pcall(function()
					RunService:Set3dRenderingEnabled(not p236)
				end)
			end)
			v1310(p233, "Hide Particles", "NoParticles", function(p237)
				t114.particles(p237)
			end)
			v1310(p233, "Low Graphics", "LowGraphics", function(p238)
				t114.graphics(p238)
			end)
			v1310(p233, "Hide Other Players", "HideOthers", function(p239)
				t2.hideOthers = p239
				t114.others()
			end)
		end)
	end
	v1273 = function(p240)
		p240:Section("Server")
		v1257("Server", function()
			v1318(p240, "Auto Reconnect On Kick", "AutoReconnect", "autoReconnect")
			v1318(p240, "Auto Rejoin When Ping Is High", "PingHop", "pingHop")
			v1312(p240, "Max Ping (ms)", "HopPing", 150, 1500, 400, 50, v1258("hopPing"))
			v1314(p240, "Rejoin", t18.rejoin)
			v1314(p240, "Go Back To The Lobby", t18.lobby)
		end)
		p240:Section("Utility")
		v1257("Utility", function()
			v1314(p240, "Copy Job Id", function()
				v20:Copy(game.JobId)
				v30("Server", "Job Id copied.", "Success")
			end)
		end)
	end
end

local v1330

do
	local function v1331()
		if not t1.alive then
			return
		end

		t1.alive = false
		table.clear(t5)
		pcall(t14.stop)
		pcall(t102.clear)
		pcall(t24.unhook)
		t2.noJumpscare = false
		pcall(t42.step)
		pcall(t105.unhook)
		pcall(t106.unbind)
		t2.showAura = false
		t2.showFov = false
		t2.tracers = false
		t2.xray = false
		t2.thirdPerson = false
		pcall(t103.step)
		t2.showLasso = false
		pcall(t49.step)
		pcall(t104.step)
		pcall(t107.step)
		pcall(t110.step)
		pcall(t111.step)
		pcall(t32.unhook)
		pcall(t31.reset)
		pcall(t35.reset)
		t2.noWeather = false
		pcall(t36.step)
		t2.wsOn = false
		t2.jpOn = false
		t2.noclip = false
		t2.fly = false
		pcall(t16.step)
		t2.fovOn = false
		pcall(t114.fov)
		t2.bright = false
		t2.noFog = false
		pcall(t114.light)
		pcall(t114.particles, false)

		if t1.gfxSaved then
			pcall(t114.graphics, false)
		end

		if t2.hideOthers then
			t2.hideOthers = false
			pcall(t114.others)
		end

		if t1.fpsSet then
			v1254(0)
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
		v19.NEOX_LASTTRAIN_Unload = nil
	end

	local t119 = {}

	pcall(function()
		local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

		for _, child in ipairs(PlayerGui:GetChildren()) do
			t119[child] = true
		end
	end)
	v1330 = v20:CreateWindow({
		Title = "NEOX HUB",
		Subtitle = "The Last Train",
		Keybind = "RightControl",
		Size = UDim2.fromOffset(720, 480),
		ResetOnUnload = true,
		ErrorNotifications = false,
		Loading = {
			Title = "NEOX HUB",
			Text = "Loading The Last Train"
		},
		ConfigurationSaving = {
			Enabled = true,
			FolderName = "NEOX HUB",
			FileName = "TheLastTrain",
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
						"Added Auto Shoot Monsters (Kill Aura) with a range slider and a target filter for Anomalies, Chasers and Event Monsters",
						"Added Auto Equip My Best Gun and Auto Reload",
						"Added Silent Aim (your own shots hit the nearest monster)",
						"Added Also Shoot Suspicious Passengers for players who want to take the risk",
						"Added Auto Lasso Anomalies And Fling Them Off The Train (also finishes the lasso tutorial)",
						"Added Walk To Anomalies To Lasso Them and Also Lasso Chasers",
						"Added Auto Buy Upgrades At Every Station: better guns, run upgrades, train add-ons, Magician perks, bandages and repairs, with a cash keep amount",
						"Added Auto Place Add-Ons I Carry (sentries, plating, spikes and torches)",
						"Added Auto Man The Roof Gun While The Train Moves",
						"Kill aura now aims properly on the roof gun and never hits a passenger standing in the way",
						"Added Auto Keep The Coal Room Stocked: picks up free crates, buys crates at stations and stacks them in the coal room",
						"Fixed the lasso throwing normal passengers: it only lassos real anomalies, finds a clear shot first and lets go of anyone else",
						"Fixed the kill aura treating some passengers as monsters",
						"Added No Spread, No Recoil and Rapid Fire gun mods with a Rapid Fire Speed slider",
						"Kill aura now fires every frame for instant shooting, with Show Kill Aura Range and a Shoot First option",
						"Added No Reload Downtime: swaps to a loaded gun when yours is empty, and Auto Buy Upgrades buys a second gun for it",
						"Added Auto Use My Class Ability (Lantern Flash, Buffalo Call, Deploy Sentry, Frontier Hex and more)",
						"Added Auto Throw Dynamite At Monster Groups and Auto Lasso Trackside Salvage",
						"Added Retreat To The Cab When Health Is Low and Disable Jumpscares",
						"Added Teleport To The Nearest Downed Teammate and Teleport To A Random Teammate",
						"Added Aim Lock, Triggerbot, Shoot Through Walls, a Silent Aim FOV slider and Show FOV Circle",
						"Added Monster Tracers, X-Ray Train Walls and Third Person Camera",
						"Added a Bag Inspector that shows every item, the passport and the verdict",
						"Added Lasso Aim Assist and Auto Fling Anomalies I Lasso Off The Train",
						"Added Auto Dodge Spitter Spit, Auto Sprint and alerts for anomalies, chasers and breakdowns",
						"Added Instant Interact, Longer Interact Reach and Auto Read Lore Signs",
						"Added Teleports tab: cab, furnace, coal room, roof, last carriage, Go lever, every station shop and Click Teleport",
						"Added Train Info and an All Passengers list with ages and status",
						"Added monster health to Anomaly And Chaser ESP and Remove Rain, Snow And Storms",
						"Added Shop tab: a live list of everything this station sells with prices and status, Buy Now with an amount, Teleport Back After Buying and Quick Buy buttons",
						"Added Buy The Best Gun I Can Afford and Buy Every Upgrade I Can Afford",
						"Added Magician Perk I Want Most and Visit The Magician Now",
						"Added Auto Buy From The Wandering Trader with a live trader list",
						"Added Auto Use Repair Kits On Broken Cars",
						"Added Smart Lever: waits until tickets, bags, coal and repairs are done and never leaves at night",
						"Added Stay In The Light At Night",
						"Added Auto Light Eden Braziers for the finale",
						"Added Auto Use Lasso Twister On Monster Groups (never near passengers) and Show Lasso Range",
						"Added Save My Spot and Back To My Saved Spot that follow the moving train",
						"Added Current Run stats with cash per minute and Shop Alerts for shops and the Wandering Trader",
						"Auto Feed The Furnace now stops before the furnace overloads and never feeds the Eden braziers by mistake",
						"Added Auto Approve Normal Passengers (skips anyone with a wrong photo, no photo, spinning head, moving luggage or an impossible age)",
						"Added Walk To Passengers To Check Them",
						"Added Auto Check Bags: refuses passengers with weird items or fake passports and lets normal ones on",
						"Added Auto Open The Next Bag At Stations",
						"Added Suspicious Passengers list that shows exactly why someone looks wrong",
						"Added Auto Feed The Furnace with a fuel slider and Burn Anomaly Bodies For Fuel",
						"Added Auto Fix Breakdowns and Auto Solve The Engine Pipe Puzzle",
						"Added Auto Repair Damaged Carriages with a cash keep amount",
						"Added Auto Pull The Go Lever with a wait slider and Auto Push The Plunger To Clear The Tracks",
						"Added Auto Collect Cash and Auto Open Chests",
						"Added Auto Buy Selected Items at every station with a cash keep amount",
						"Added Auto Heal With Med Kits with a health slider",
						"Added Auto Revive Downed Teammates and Auto Bandage Hurt Teammates",
						"Added Auto Break Free When Grabbed",
						"Added Auto Skip Cutscenes",
						"Added When The Run Ends: Play Again or Return To Lobby with a wait slider",
						"Added Teleport Back If I Fall Off The Train",
						"Added Event tab: Auto Shoot Portal Aliens And The Harvester, Auto Dodge Harvester Strikes and event alerts",
						"Added Stats with kills per hour, best station, passengers, coal, repairs and more",
						"Added Farm Log with Copy Farm Log",
						"Added Webhook for finished runs, new best stations and progress reports",
						"Added Anomaly, Chaser, Suspicious Passenger, Checked Passenger, Cash, Chest, Breakdown and Teammate ESP",
						"Added Full Bright, No Fog and Custom Field Of View",
						"Added safe movement that slows itself down if the game ever pulls you back, with Teleport Status",
						"Added Player, Performance and Server tabs"
					}
				} }
			} }
		}
	})
	t3.hubGuis = {}
	task.delay(1, function()
		pcall(function()
			local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

			for _, child in ipairs(PlayerGui:GetChildren()) do
				if not t119[child] then
					t3.hubGuis[child] = true
				end
			end
		end)
	end)
	v19.NEOX_LASTTRAIN_Unload = function()
		v1331()
		pcall(function()
			v20:Destroy()
		end)
	end
	pcall(function()
		v20:OnUnload(v1331)
	end)
end

do
	pcall(function()
		v1330:HeaderButton({
			Icon = "discord",
			Tooltip = "Copy Discord invite",
			Callback = function()
				v20:Copy("https://discord.gg/uC5e2NWFQX")
			end
		})
	end)
end

do
	local function v1341(p241, p242)
		local _

		return setmetatable({}, {
			__index = function(p243, p244)
				local v1346 = p241[p244]

				if type(v1346) ~= "function" then
					return v1346
				end

				local function v1347(...)
					local ok, result = pcall(v1346, p241, select(2, ...))

					if ok then
						return result
					end

					v30("NEOX HUB", p242 .. ": " .. tostring(result), "Error")

					return nil
				end

				return v1347
			end
		})
	end
	local function v1350(p245, p246, p247, p248)
		return p245:Tab({
			Title = p246,
			Icon = p247,
			Build = function(p249)
				v1256(p246, function()
					p248(v1341(p249, p246))
				end)
			end
		})
	end

	local v1351 = v1330:TabSection({
		Title = "Main"
	})

	v1350(v1351, "Automation", "zap", v1260)
	v1350(v1351, "Combat", "swords", v1261)
	v1350(v1351, "Passengers", "users", v1262)
	v1350(v1351, "Train", "train-front", v1263)
	v1350(v1351, "Shop", "shopping-cart", v1265)
	v1350(v1351, "Loot", "package", v1264)
	v1350(v1351, "Event", "sparkles", v1266)
	v1350(v1351, "Stats", "trophy", v1267)
	v1350(v1351, "Webhook", "bell", v1268)

	local v1352 = v1330:TabSection({
		Title = "Utility"
	})

	v1350(v1352, "Teleports", "map-pin", v1269)
	v1350(v1352, "Visuals", "eye", v1270)
	v1350(v1352, "Player", "user", v1271)
	v1350(v1352, "Performance", "gauge", v1272)
	v1350(v1352, "Server", "server", v1273)
end

do
	local t120

	t120 = {
		file = "NEOX HUB/TheLastTrain_AutoLoad.txt",
		get = function()
			local ok, result = pcall(function()
				if type(isfile) == "function" and isfile(t120.file) then
					return readfile(t120.file)
				end

				return nil
			end)
			local v1356 = ok and type(result) == "string" and result:gsub("^%s+", ""):gsub("%s+$", "") or nil
			local v1357 = v1356 ~= "" and v1356 or nil

			return v1357
		end,
		set = function(p250)
			pcall(function()
				if not (type(isfolder) ~= "function" or type(makefolder) ~= "function" or isfolder("NEOX HUB")) then
					makefolder("NEOX HUB")
				end

				if not p250 or p250 == "" or p250 == "None" then
					if type(delfile) == "function" and type(isfile) == "function" and isfile(t120.file) then
						delfile(t120.file)
					end
				else
					writefile(t120.file, p250)
				end
			end)
		end,
		list = function()
			local t121 = { "None" }
			local ok, result = pcall(function()
				return v1330:ListConfigs()
			end)
			local v1361 = ok and type(result) == "table" and result or {}

			for _, v in ipairs(v1361) do
				table.insert(t121, v)
			end

			return t121
		end
	}

	local t122 = {}

	local function v1365()
		for _, v in ipairs(t116) do
			if type(v) == "table" and v.Value == true and type(v.Set) == "function" then
				pcall(v.Set, v, false)
			end
		end

		local t123 = {
			smartLever = true,
			stayLight = true,
			autoTwister = true,
			autoClass = true,
			autoSalvage = true,
			autoDynamite = true,
			retreatLow = true,
			killAura = true,
			triggerbot = true,
			wallbang = true,
			gunSwap = true,
			aimLock = true,
			eventAura = true,
			dodgeStrikes = true,
			skipCutscenes = true,
			stayOnTrain = true,
			burnCorpses = true,
			noSpread = true,
			noRecoil = true,
			rapidFire = true,
			lassoAssist = true,
			dodgeSpit = true,
			monsterAlerts = true,
			instantPrompts = true,
			longReach = true,
			noWeather = true,
			clickTp = true,
			approveTp = true,
			lassoTp = true,
			lassoChasers = true,
			silentAim = true,
			shootSuspects = true
		}

		for k, v in pairs(t2) do
			if v == true and (k:sub(1, 4) == "auto" or t123[k]) then
				t2[k] = false
			end
		end

		t2.runEnd = nil
		t14.stop()
	end

	v1256("Settings", function()
		local v1371 = v1330:SettingsTab({
			Server = false
		})

		v1371:Section("Auto Load")

		local v1372 = t120.get()
		local v1373 = v1371:Dropdown({
			Title = "Auto Load This Config When The Script Starts",
			Values = t120.list(),
			Value = v1372,
			Callback = function(p251)
				if type(p251) == "table" then
					p251 = p251[1]
				end

				t120.set(p251)

				if p251 and p251 ~= "None" then
					v30("Auto Load", "\"" .. tostring(p251) .. "\" will load every time the script starts.", "Success")
				end
			end
		})

		v1371:Button({
			Title = "Refresh Config List",
			Callback = function()
				pcall(function()
					v1373:Refresh(t120.list(), true)
				end)
			end
		})
		v1371:Section("Keybinds")

		local function v1374(p252, p253, p254)
			t122[p253] = {
				element = v1371:Keybind({
					Title = p252,
					Flag = p253,
					Callback = function()
					end
				}),
				run = function()
					if not t3.els[p254] then
						pcall(function()
							v1330:BuildAllTabs()
						end)
					end

					local v1375 = t3.els[p254]

					if v1375 then
						v1375:Set(not v1375.Value)
						v30("NEOX HUB", p252:gsub(" Key$", "") .. (v1375.Value and " on" or " off"), v1375.Value and "Success" or "Info")
					end
				end
			}
		end

		v1374("Kill Aura Key", "KillAuraKey", "KillAura")
		v1374("Auto Lasso Key", "AutoLassoKey", "AutoLasso")
		v1374("Auto Feed The Furnace Key", "AutoCoalKey", "AutoCoal")
		v1374("Silent Aim Key", "SilentAimKey", "SilentAim")
		v1374("Fly Key", "FlyKey", "Fly")
		t122.StopAllKey = {
			element = v1371:Keybind({
				Title = "Stop Everything Key",
				Flag = "StopAllKey",
				Callback = function()
				end
			}),
			run = function()
				v1365()
				v30("NEOX HUB", "Stopped every auto feature.", "Warning")
			end
		}
	end)

	local function v1376(p255)
		local element = p255 and p255.element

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
		local v1383 = ok and result or nil

		return v1383
	end

	pcall(function()
		v27(UserInputService.InputBegan, function(p256)
			if p256.UserInputType == Enum.UserInputType.Keyboard then
				if not UserInputService:GetFocusedTextBox() then
					local KeyCode = p256.KeyCode

					task.defer(function()
						local u1385 = false

						pcall(function()
							u1385 = v1330._consumedKey == KeyCode or v1330._consumedAt and os.clock() - v1330._consumedAt < 0.3
						end)

						if u1385 then
							return
						end

						for _, v in pairs(t122) do
							local element = v.element

							if (type(element) ~= "table" or not element.Listening) and v1376(v) == KeyCode then
								task.spawn(pcall, v.run)
							end
						end
					end)

					return
				end
			end
		end)
	end)
	task.spawn(function()
		task.wait(1)

		local t124 = {}

		pcall(function()
			t124 = table.clone(v1330.Tabs or {})
		end)

		for _, v in ipairs(t124) do
			if t1.alive then
				pcall(function()
					v:Build()
				end)
				task.wait()

				continue
			end

			return
		end

		pcall(function()
			v1330:BuildAllTabs()
		end)

		local v1392 = t120.get()

		if v1392 and t1.alive then
			local ok, result, result2 = pcall(function()
				return v1330:LoadConfig(v1392)
			end)

			if ok and result then
				v30("Auto Load", "Loaded config \"" .. v1392 .. "\".", "Success")
			else
				v30("Auto Load", "Could not load \"" .. v1392 .. "\": " .. tostring(result2 or result), "Warning")
			end
		end
	end)
end

do
	pcall(function()
		v27(LocalPlayer.CharacterAdded, function()
			t14.stop()
			t16.flyMover = nil
			t22.owner = nil

			if v24("hideOthers") then
				task.wait(1)
				t114.others()
			end
		end)
	end)
end

v27(LocalPlayer.Idled, function()
	if v60("antiAfk") then
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
	end
end)
pcall(function()
	v27(GuiService.ErrorMessageChanged, t18.onError)
end)
v27(UserInputService.JumpRequest, t16.jump)
v27(UserInputService.InputBegan, t37.onClick)
v27(RunService.Stepped, t16.noclipFrame)
v27(RunService.RenderStepped, t16.flyFrame)
v27(RunService.RenderStepped, t103.step)
v27(RunService.RenderStepped, t49.step)
v27(RunService.RenderStepped, t104.step)
t15.init()
v29("Combat", 0, t24.step)
v29("Trigger", 0, ({
	step = function()
		if v24("wallbang") then
			t105.hook()
		end

		if not v24("triggerbot") or not t13.ok() then
			return
		end

		local v1396 = t24.ctrl()

		if not workspace.CurrentCamera or not v1396 or not (t24.mounted() or v64(t13.tool())) then
			return
		end

		local hit = workspace:Raycast(workspace.CurrentCamera.CFrame.Position, workspace.CurrentCamera.CFrame.LookVector * 400, t24.params())
		local v1398 = hit and t24.shootableOf(hit.Instance)

		if v1398 and t24.isBad(v1398) and t24.kind(v1398) ~= "Suspect" and not t24.dead(v1398) then
			pcall(t24.origShoot or rawget(v1396, "Shoot"), v1396, nil, nil, nil)
			t24.shotAt[v1398] = os.clock()
		end
	end
}).step)
v29("Tracers", 0.5, t107.step)
v29("Xray", 3, t110.step)
v29("Cam3", 1, t111.step)
v29("Lasso", 0.25, t30.step)
v29("ClassUse", 0.5, t39.step)
v29("Light", 0.5, t46.step)
v29("Eden", 0.5, t47.step)
v29("Twister", 0.4, t48.step)
v29("RunInfo", 1, t51.step)
v29("ShopAlert", 1, t52.step)
v29("Salvage", 0.3, t40.step)
v29("Boom", 0.5, t41.step)
v29("Scare", 2, t42.step)
v29("Retreat", 0.3, ({
	note = "Off",
	step = function()
		if not v24("retreatLow") or not t13.ok() then
			return
		end

		local v1399, v1400 = t13.health()

		if v32(t2.retreatAt, 25) < v1399 / v1400 * 100 or v31("retreat", 6) then
			return
		end

		local v1401 = t12.model()
		local Locomotive = v1401 and v1401:FindFirstChild("Locomotive")
		local Floor = Locomotive and Locomotive:FindFirstChild("Floor")

		if Floor then
			t14.stop()
			t14.place(Floor.Position + Vector3.new(0, Floor.Size.Y / 2 + 3, 0))
			v30("Retreat", "Low health, moved you to the cab.", "Warning")
			t6.add("Low health, retreated to the cab", "retreat" .. os.clock())
		end
	end
}).step)
v29("Assist", 0.25, t32.step)
v29("Mods", 2, t31.apply)
v29("Spit", 0.05, t33.step)
v29("Sprint", 0.3, ({
	step = function()
		if not v24("autoSprint") then
			return
		end

		local SprintController = t9.get("SprintController")

		if not SprintController or rawget(SprintController, "Held") or not t13.ok() then
			return
		end

		local ok, result = pcall(SprintController.IsMoving, SprintController)

		if ok and result and v32(t13.attr("SprintEnergy"), 1) > 0.2 then
			pcall(SprintController.SetHeld, SprintController, true, true)
		end
	end
}).step)
v29("Alerts", 1, t34.step)
v29("Reach", 1, t35.step)
v29("Weather", 2, t36.step)
v29("Lore", 2, ({
	step = function()
		if v24("autoLore") then
			if t13.ok() then
				for _, v in ipairs(t15.list({
					LoreSign = true
				})) do
					if v31("lore:" .. v:GetFullName(), 600) then
						continue
					end

					if t14.dist(v.Parent) < 150 and t22.claim("lore", 6) then
						t22.note = "reading a lore sign"
						t15.use(v, true)
						t6.add("Read a lore sign", "lore" .. v:GetFullName())
						t22.free("lore")
					end

					return
				end

				return
			end
		end
	end
}).step)
v29("Upgrade", 0.5, t26.step)
v29("Trader", 1, t44.step)
v29("Kit", 0.5, t45.step)
v29("Crate", 0.5, t29.step)
v29("Build", 0.5, t27.step)
v29("Roof", 1, t28.step)
v29("Pass", 0.4, t25.step)
v29("Bag", 0.25, t53.step)
v29("Coal", 0.4, t20.step)
v29("Fix", 0.5, t21.step)
v29("Puzzle", 0.15, t21.puzzleStep)
v29("Cars", 0.5, t54.step)
v29("Lever", 1, t55.step)
v29("Plunger", 1, ({
	step = function()
		if not v60("autoPlunger") or not t13.ok() or v31("plunger", 3) then
			return
		end

		local v1409 = t15.list({
			Plunger = true
		})[1]

		if not v1409 or t14.dist(v1409.Parent) > 150 or not t22.claim("plunger", 6) then
			return
		end

		t22.note = "clearing the tracks"
		t15.use(v1409, true)
		t6.add("Pushed the plunger to clear the tracks", "plunger")
		t22.free("plunger")
	end
}).step)
v29("Cash", 0.2, t88.cashStep)
v29("Chest", 0.6, t88.chestStep)
v29("Heal", 0.5, t90.step)
v29("Revive", 0.6, t91.reviveStep)
v29("Bandage", 1, t91.bandageStep)
v29("Escape", 0.08, t92.step)
v29("Buy", 1, t93.step)
v29("Skip", 1, t94.step)
v29("RunEnd", 1, t95.step)
v29("Stay", 0.5, ({
	step = function()
		if v60("stayOnTrain") and t13.ok() then
			if not (t14.busy or t22.busy("stay")) then
				local v1410 = t12.state()

				if v1410 == "Station" or v1410 == "Ended" or v1410 == "Unknown" then
					return
				end

				local v1411 = t12.model()
				local v1412 = v36()

				if not v1411 or not v1412 then
					return
				end

				local ok, result, result2 = pcall(v1411.GetBoundingBox, v1411)

				if not ok then
					return
				end

				local v1416 = result:PointToObjectSpace(v1412.Position)

				if (math.abs(v1416.X) > result2.X / 2 + 25 or math.abs(v1416.Z) > result2.Z / 2 + 25 or v1416.Y < -result2.Y / 2 - 20) and not v31("stay", 3) then
					local v1417 = t12.center()

					if v1417 then
						t14.place(v1417.Position + Vector3.new(0, result2.Y / 2 + 4, 0))
						t6.add("Fell off the train, put me back on", "stay")
					end
				end

				return
			end
		end
	end
}).step)
v29("Dodge", 0.05, t96.dodgeStep)
v29("EventAlert", 2, t96.alertStep)
v29("Watch", 5, t101.step)
v29("Esp", 0.4, t102.step)
v29("AfkPulse", 50, ({
	afkPulse = function()
		if not v60("antiAfk") then
			return
		end

		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end)
	end
}).afkPulse)
v29("Hop", 3, t18.step)
v29("Body", 0.25, t16.step)
v29("Fov", 1, t114.fov)
v29("Light", 2, t114.light)