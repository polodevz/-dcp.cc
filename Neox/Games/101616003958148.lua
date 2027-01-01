local function v1()
end

do
	local getconnections_ = getconnections or get_signal_cons

	if type(getconnections_) == "function" then
		local ok, result = pcall(game.GetService, game, "ScriptContext")
		local ok2, result2 = pcall(game.GetService, game, "LogService")
		local t1 = {}

		if ok and result then
			table.insert(t1, result.Error)
		end

		if ok2 and result2 then
			table.insert(t1, result2.MessageOut)
		end

		for _, v in ipairs(t1) do
			local ok3, result3 = pcall(getconnections_, v)

			if ok3 and type(result3) == "table" then
				for _, v2 in ipairs(result3) do
					pcall(function()
						if v2.Disable then
							v2:Disable()
						elseif v2.Disconnect then
							v2:Disconnect()
						end
					end)
				end
			end
		end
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

local function v23()
	local ok, result = pcall(function()
		return getgenv()
	end)
	local _G_ = ok and type(result) == "table" and result or _G

	return _G_
end

local v27 = v23()

if type(v27.NEOX_OBH_Unload) == "function" then
	pcall(v27.NEOX_OBH_Unload)
end

local lib = loadstring(game:HttpGet("https://github.com/hassanxzayn-lua/Nucleus-UI/releases/latest/download/NucleusUI.lua"))()
local t2 = {
	alive = true,
	fxHidden = {},
	tried = {},
	startClock = os.clock(),
	mouseHeld = false,
	stats = {
		deaths = 0,
		spawned = 0,
		seen = {},
		phases = {}
	}
}
local t3 = {
	autoMine = false,
	mineSlot = nil,
	aimbot = false,
	aimRange = 60,
	aimSnap = 30,
	autoSwitch = false,
	gunSlot = nil,
	switchRange = 25,
	mobEsp = false,
	playerEsp = false,
	nightVision = false,
	noScares = false,
	fovOn = false,
	fov = 90,
	noRecoil = false,
	autoRespawn = false,
	spawnAlerts = false,
	alertRange = 40,
	reloadOn = false,
	reloadAt = 0,
	safeMine = false,
	safeRange = 8,
	espRange = 300,
	tracers = false,
	fullBright = false,
	noParticles = false,
	phaseAlerts = false,
	webhook = "",
	hookPhase = false,
	hookDeath = false,
	hookReport = false,
	hookEvery = 30,
	alertSound = false,
	autoEat = false,
	eatAt = 14,
	autoHeal = false,
	healAt = 8,
	lowHp = false,
	lowHpAt = 6,
	hookLowHp = false,
	autoRevive = false,
	triggerbot = false,
	aimHead = false,
	aimFov = 180,
	aimCircle = false,
	aimMark = false,
	goalOn = false,
	goalBlocks = 100,
	goalPhase = nil,
	overlay = false,
	craftItem = nil,
	autoCraft = false,
	craftEvery = 60,
	pingHop = false,
	hopPing = 400,
	lowGraphics = false,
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
		lib:Notify(p8, p9, p10 or "Info", 4)
	end)
end
local function v40(p11, p12)
	local v41 = t2.tried[p11]

	if v41 and os.clock() < v41 then
		return true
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
	return (tostring(p16 or ""):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2"))
end

local t7 = {
	mod = nil,
	orig = nil,
	wrap = nil,
	hp = nil,
	maxHp = 20,
	food = nil,
	sat = nil,
	bar = nil,
	at = 0
}
local t8 = {
	busy = false,
	eaten = 0
}
local t9 = {}
local t10 = {
	busy = false,
	inv = nil,
	table = nil,
	book = nil,
	last = nil,
	rounds = 0
}

do
	local function v49(p17, p18)
		if type(p17) ~= "table" then
			return false
		end

		for _, v in ipairs(p18) do
			if type(rawget(p17, v)) ~= "function" then
				return false
			end
		end

		return true
	end

	t10.match = function(p19)
		if t10.inv or not v49(p19, {
			"tap",
			"slotCentre",
			"showsEffects",
			"preview",
			"isOpen"
		}) then
			if t10.table or not v49(p19, {
				"tap",
				"slotCentre",
				"touchMode",
				"usesBlock",
				"isOpen"
			}) then
				if t10.book or not v49(p19, {
					"send",
					"attach",
					"detach",
					"setGhost"
				}) then
					return false
				end

				t10.book = p19
			else
				t10.table = p19
			end
		else
			t10.inv = p19
		end

		return true
	end
end

local t11

do
	local function v53(p20)
		return type(p20) == "table" and type(rawget(p20, "render")) == "function" and type(rawget(p20, "xp")) == "function" and type(rawget(p20, "attackHotbar")) == "function" and type(rawget(p20, "init")) == "function"
	end

	t7.install = function(p21)
		if not t7.mod then
			if v53(p21) then
				t7.mod = p21
				t7.orig = p21.render

				local orig = t7.orig

				t7.wrap = function(...)
					local v55 = ...
					local value = select(3, ...)
					local value2 = select(6, ...)
					local value3 = select(7, ...)
					local value4 = select(10, ...)

					if type(v55) == "number" then
						t7.hp = v55
						t7.food = tonumber(value2)
						t7.sat = tonumber(value3)
						t7.bar = type(value) == "table" and value or t7.bar

						if type(value4) == "table" and tonumber(value4.maxHealth) then
							t7.maxHp = tonumber(value4.maxHealth)
						end

						t7.at = os.clock()
					end

					return orig(...)
				end
				p21.render = t7.wrap

				return
			end
		end
	end
	t7.remove = function()
		if t7.mod and t7.mod.render == t7.wrap then
			t7.mod.render = t7.orig
		end
	end
	t7.fresh = function()
		return t7.hp ~= nil and os.clock() - t7.at < 2
	end
	t11 = {
		host = nil,
		gun = nil,
		defs = {},
		assists = {},
		status = "Connecting to the game...",
		searching = false,
		nextTry = 0,
		defaults = nil
	}

	local function v60(p22)
		return type(p22) == "table" and type(rawget(p22, "tickHooks")) == "table" and rawget(p22, "loaded") == true and type(rawget(p22, "state")) == "function"
	end
	local function v61(p23)
		return type(p23) == "table" and type(rawget(p23, "assist")) == "table" and type(rawget(p23, "state")) == "table" and type(rawget(p23, "listeners")) == "table" and next(p23.listeners) ~= nil
	end
	local function v62(p24)
		return type(p24) == "table" and type(rawget(p24, "CONE")) == "number" and type(rawget(p24, "EASE")) == "number" and type(rawget(p24, "MAX_RATE")) == "number" and type(rawget(p24, "RANGE")) == "number"
	end
	local function v63(p25)
		return type(p25) == "table" and type(rawget(p25, "byId")) == "table" and type(rawget(p25, "Shooting")) == "table"
	end
	local function v64(p26)
		if not p26 or type(require) ~= "function" then
			return nil
		end

		local u65
		local u66 = false

		task.spawn(function()
			local ok, result = pcall(require, p26)

			if ok then
				u65 = result
			end

			u66 = true
		end)

		local now = os.clock()

		while not u66 and os.clock() - now < 4 do
			task.wait(0.1)
		end

		return u65
	end

	t11.find = function()
		if not (t11.searching or os.clock() < t11.nextTry) then
			if not t11.host or not t11.gun or not (#t11.assists > 0) or not (#t11.defs > 0) then
				t11.searching = true

				local tries = t11.tries or 0

				t11.tries = tries + 1
				task.spawn(function()
					if type(getgc) == "function" then
						local ok, result = pcall(getgc, true)

						if ok and type(result) == "table" then
							for i, v in ipairs(result) do
								if type(v) == "table" then
									if not t11.host and v60(v) then
										t11.host = v
									elseif not t11.gun and v61(v) then
										t11.gun = v
									elseif v62(v) and not table.find(t11.assists, v) then
										table.insert(t11.assists, v)
									elseif v63(v) and not table.find(t11.defs, v) then
										table.insert(t11.defs, v)
									elseif not t7.mod and v53(v) then
										t7.install(v)
									elseif not (t11.gunItems or type(rawget(v, "gunOf")) ~= "function") then
										t11.gunItems = v
									elseif not t10.inv or not t10.table then
										t10.match(v)
									elseif not t10.book then
										t10.match(v)

										if i % 20000 == 0 then
											task.wait()
										end

										continue
									end
								end

								if i % 20000 == 0 then
									task.wait()
								end
							end
						end
					else
						local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
						local FightClient = PlayerScripts and PlayerScripts:FindFirstChild("FightClient")
						local Guns = PlayerScripts and PlayerScripts:FindFirstChild("Guns")

						if not t7.mod then
							local install = t7.install
							local v79 = v64
							local v80 = FightClient

							install(v79(v80 and FightClient:FindFirstChild("HudBars")))
						end

						for _, v in ipairs({
							"InventoryScreen",
							"CraftingScreen",
							"RecipeBookScreen"
						}) do
							local v83 = v64(FightClient and FightClient:FindFirstChild(v))

							if v83 then
								t10.match(v83)
							end
						end

						if not t11.host then
							local v84 = v64(FightClient and FightClient:FindFirstChild("ClientHost"))

							if v60(v84) then
								t11.host = v84
							end
						end

						if not t11.gun then
							local v85 = v64(Guns and Guns:FindFirstChild("GunControl"))

							if v61(v85) then
								t11.gun = v85
							end
						end

						if #t11.assists == 0 then
							local v86 = v64(Guns and Guns:FindFirstChild("GunAssist"))

							if v62(v86) then
								table.insert(t11.assists, v86)
							end
						end

						if #t11.defs == 0 then
							local FightCore = ReplicatedStorage:FindFirstChild("FightCore")
							local Guns2 = FightCore

							Guns2 = Guns2 and FightCore:FindFirstChild("Guns")

							local v89 = v64(Guns2 and Guns2:FindFirstChild("GunDefs"))

							if v63(v89) then
								table.insert(t11.defs, v89)
							end
						end
					end

					if t11.assists[1] then
						if not t11.defaults then
							local v90 = t11.assists[1]

							t11.defaults = {
								CONE = v90.CONE,
								EASE = v90.EASE,
								MAX_RATE = v90.MAX_RATE,
								RANGE = v90.RANGE,
								RELOCK = v90.RELOCK,
								BODY = v90.BODY
							}
						end
					end

					if t11.host then
						t11.pump()
					end

					if t11.host and t11.gun then
						t11.status = "Ready"
					elseif t11.host or t11.gun then
						t11.status = "Partly ready"
					else
						t11.status = "Your executor can't reach the game's controls"
					end

					t11.nextTry = os.clock() + 10
					t11.searching = false
				end)

				return
			end

			if not t7.mod or not t10.inv or not t10.book then
				if not ((t11.tries or 0) >= 3) then
					t11.searching = true
					t11.tries = (t11.tries or 0) + 1
					task.spawn(function()
						if type(getgc) == "function" then
							local ok, result = pcall(getgc, true)

							if ok and type(result) == "table" then
								for i, v in ipairs(result) do
									if type(v) == "table" then
										if not t11.host and v60(v) then
											t11.host = v
										elseif not t11.gun and v61(v) then
											t11.gun = v
										elseif v62(v) and not table.find(t11.assists, v) then
											table.insert(t11.assists, v)
										elseif v63(v) and not table.find(t11.defs, v) then
											table.insert(t11.defs, v)
										elseif not t7.mod and v53(v) then
											t7.install(v)
										elseif not (t11.gunItems or type(rawget(v, "gunOf")) ~= "function") then
											t11.gunItems = v
										elseif not t10.inv or not t10.table then
											t10.match(v)
										elseif not t10.book then
											t10.match(v)

											if i % 20000 == 0 then
												task.wait()
											end

											continue
										end
									end

									if i % 20000 == 0 then
										task.wait()
									end
								end
							end
						else
							local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
							local FightClient = PlayerScripts and PlayerScripts:FindFirstChild("FightClient")
							local Guns = PlayerScripts and PlayerScripts:FindFirstChild("Guns")

							if not t7.mod then
								local install = t7.install
								local v99 = v64
								local v100 = FightClient

								install(v99(v100 and FightClient:FindFirstChild("HudBars")))
							end

							for _, v in ipairs({
								"InventoryScreen",
								"CraftingScreen",
								"RecipeBookScreen"
							}) do
								local v103 = v64(FightClient and FightClient:FindFirstChild(v))

								if v103 then
									t10.match(v103)
								end
							end

							if not t11.host then
								local v104 = v64(FightClient and FightClient:FindFirstChild("ClientHost"))

								if v60(v104) then
									t11.host = v104
								end
							end

							if not t11.gun then
								local v105 = v64(Guns and Guns:FindFirstChild("GunControl"))

								if v61(v105) then
									t11.gun = v105
								end
							end

							if #t11.assists == 0 then
								local v106 = v64(Guns and Guns:FindFirstChild("GunAssist"))

								if v62(v106) then
									table.insert(t11.assists, v106)
								end
							end

							if #t11.defs == 0 then
								local FightCore = ReplicatedStorage:FindFirstChild("FightCore")
								local Guns2 = FightCore

								Guns2 = Guns2 and FightCore:FindFirstChild("Guns")

								local v109 = v64(Guns2 and Guns2:FindFirstChild("GunDefs"))

								if v63(v109) then
									table.insert(t11.defs, v109)
								end
							end
						end

						if t11.assists[1] then
							if not t11.defaults then
								local v110 = t11.assists[1]

								t11.defaults = {
									CONE = v110.CONE,
									EASE = v110.EASE,
									MAX_RATE = v110.MAX_RATE,
									RANGE = v110.RANGE,
									RELOCK = v110.RELOCK,
									BODY = v110.BODY
								}
							end
						end

						if t11.host then
							t11.pump()
						end

						if t11.host and t11.gun then
							t11.status = "Ready"
						elseif t11.host or t11.gun then
							t11.status = "Partly ready"
						else
							t11.status = "Your executor can't reach the game's controls"
						end

						t11.nextTry = os.clock() + 10
						t11.searching = false
					end)

					return
				end
			end
		end
	end
end

t11.pump = function()
	if t11.pumping then
		return
	end

	t11.pumping = true
	task.spawn(function()
		while t2.alive do
			local host = t11.host

			if host then
				local ok, cache = pcall(host.state)

				if ok and type(cache) == "table" then
					t11.cache = cache
					t11.cacheAt = os.clock()
				end
			end

			task.wait(0.03)
		end
	end)
end

do
	t11.state = function()
		if t11.cache then
			if os.clock() - (t11.cacheAt or 0) < 1 then
				return t11.cache
			end
		end

		return nil
	end
end

do
	t11.responding = function()
		return t11.host ~= nil and t11.cacheAt ~= nil and os.clock() - t11.cacheAt < 3
	end
end

t11.look = function(p27, p28)
	local host = t11.host

	if not host or t11.lookBusy then
		return
	end

	t11.lookBusy = true
	task.spawn(function()
		pcall(host.lookAdd, p27, p28)
		t11.lookBusy = false
	end)
end

local t12

t12 = {
	vim = function()
		local ok, result = pcall(function()
			return game:GetService("VirtualInputManager")
		end)
		local v118 = ok and result or nil

		return v118
	end,
	point = function()
		local CurrentCamera = workspace.CurrentCamera

		CurrentCamera = CurrentCamera and workspace.CurrentCamera.ViewportSize
		CurrentCamera = CurrentCamera or Vector2.new(800, 600)

		return CurrentCamera.X - 4, CurrentCamera.Y * 0.5
	end,
	key = function(p29, p30)
		local v120 = t12.vim()

		if v120 then
			pcall(function()
				v120:SendKeyEvent(p30, p29, false, game)
			end)
		end
	end,
	press = function(p31)
		t12.key(p31, true)
		task.wait(0.05)
		t12.key(p31, false)
	end
}

do
	t12.rmouse = function(p32)
		local v121 = t12.vim()

		if v121 then
			local v122, v123 = t12.point()

			if pcall(function()
				v121:SendMouseButtonEvent(v122, v123, 1, p32, game, 0)
			end) then
				return
			end
		end

		if p32 and type(mouse2press) == "function" then
			pcall(mouse2press)
		elseif not (p32 or type(mouse2release) ~= "function") then
			pcall(mouse2release)
		end
	end
end

t12.mouse = function(p33)
	if t2.mouseHeld == p33 then
		return
	end

	t2.mouseHeld = p33

	local v124 = t12.vim()

	if v124 then
		local v125, v126 = t12.point()

		if pcall(function()
			v124:SendMouseButtonEvent(v125, v126, 0, p33, game, 0)
		end) then
			return
		end
	end

	if p33 and type(mouse1press) == "function" then
		pcall(mouse1press)
	elseif not (p33 or type(mouse1release) ~= "function") then
		pcall(mouse1release)
	end
end

do
	local t13 = {
		Enum.KeyCode.One,
		Enum.KeyCode.Two,
		Enum.KeyCode.Three,
		Enum.KeyCode.Four,
		Enum.KeyCode.Five,
		Enum.KeyCode.Six,
		Enum.KeyCode.Seven,
		Enum.KeyCode.Eight,
		Enum.KeyCode.Nine
	}

	t12.slot = function(p34)
		local v128 = tonumber(p34)

		if not v128 or not t13[v128] then
			return
		end

		local v129 = t11.state()

		if v129 and v129.slot == v128 then
			return
		end

		if v40("slotKey", 0.4) then
			return
		end

		local v130 = t12.vim()

		if v130 then
			if pcall(function()
				v130:SendKeyEvent(true, t13[v128], false, game)
				task.wait(0.03)
				v130:SendKeyEvent(false, t13[v128], false, game)
			end) then
				return
			end
		end

		if type(keypress) == "function" then
			pcall(keypress, 48 + v128)
			task.wait(0.03)
			pcall(keyrelease, 48 + v128)
		end
	end
end

local t14, t15, t16, t17

do
	local t18

	t18 = {
		ONE = {
			0,
			-1,
			0
		},
		GAP = 4,
		RING = {
			{
				0,
				0
			},
			{
				6,
				2
			},
			{
				-6,
				2
			},
			{
				9,
				7
			},
			{
				-9,
				7
			},
			{
				9,
				12
			},
			{
				-9,
				12
			},
			{
				6,
				17
			},
			{
				-6,
				17
			},
			{
				0,
				19
			}
		},
		cell = function(p35)
			if workspace:GetAttribute("ObLayout") ~= "row" then
				local v136 = t18.RING[p35]

				return v136 and {
					t18.ONE[1] + v136[1],
					t18.ONE[2],
					t18.ONE[3] + v136[2]
				} or nil
			end

			local t19 = {
				t18.ONE[1] + (p35 % 2 == 0 and 1 or -1) * (p35 // 2) * (t18.GAP + 1),
				t18.ONE[2],
				t18.ONE[3]
			}

			return t19
		end
	}
	t18.mine = function(p36)
		local v141 = v43(v42("ObSlot"), -1)
		local v142 = v141 >= 1 and t18.cell(v141)

		if v142 then
			return v142
		end

		local v143
		local v144

		for i = 1, #t18.RING do
			local v146 = t18.cell(i)

			if v146 and p36 then
				local v147 = v146[1] + 0.5 - p36.x
				local v148 = v146[3] + 0.5 - p36.z
				local v149 = v147 * v147 + v148 * v148

				if not v144 or v149 < v144 then
					v143 = v146
					v144 = v149
				end
			end
		end

		return v143
	end

	local function v150(p37)
		return (p37 + 180) % 360 - 180
	end
	local function v151(p38, p39, p40, p41, p42, p43)
		local v152 = p41 - p38
		local v153 = p43 - p40
		local v154 = math.sqrt(v152 * v152 + v153 * v153)

		return math.deg(math.atan2(-v152, v153)), math.deg(math.atan2(-(p42 - p39), v154))
	end

	t14 = {
		FRIENDLY = {
			Sheep = true,
			Cow = true,
			Pig = true,
			Chicken = true,
			IronGolem = true,
			Villager = true,
			Horse = true
		},
		folder = function()
			return workspace:FindFirstChild("ObMobs")
		end
	}
	t14.friendly = function(p44)
		local v155 = tostring(p44)

		if v155:sub(1, 6) == "Trader" then
			return true
		end

		for k in pairs(t14.FRIENDLY) do
			if v155:find(k, 1, true) then
				return true
			end
		end

		return false
	end
	t14.root = function(p45)
		local HumanoidRootPart = p45:FindFirstChild("HumanoidRootPart")

		if HumanoidRootPart then
			if HumanoidRootPart:IsA("BasePart") then
				return HumanoidRootPart
			end
		end

		return p45:FindFirstChildWhichIsA("BasePart")
	end
	t14.myPos = function()
		local v158 = t11.state()

		if v158 then
			return Vector3.new(v158.x, v158.y, v158.z) * 3
		end

		return workspace.CurrentCamera and workspace.CurrentCamera.CFrame.Position or nil
	end
	t14.nearestHostile = function(p46)
		local v159 = t14.folder()
		local v160 = t14.myPos()

		if v159 then
			if v160 then
				local v161
				local v162

				for _, child in ipairs(v159:GetChildren()) do
					if child:IsA("Model") and not t14.friendly(child.Name) then
						local v165 = t14.root(child)

						if v165 then
							local v166 = (v165.Position - v160).Magnitude / 3

							if v166 <= p46 and (not v162 or v166 < v162) then
								v161 = child
								v162 = v166
							end
						end
					end
				end

				return v161, v162
			end
		end

		return nil, nil
	end
	t15 = {
		lastApplied = false,
		angle = function()
			local v167 = math.clamp(v43(t3.aimFov, 180), 5, 180)

			return math.rad(v167)
		end
	}
	t15.apply = function()
		local v168 = v31("aimbot") or v31("triggerbot")

		if v168 then
			if not t11.gun or #t11.assists == 0 then
				t11.find()
			end
		end

		local gun = t11.gun

		if v168 then
			if gun then
				gun.assistForce = true
			end

			local CurrentCamera = workspace.CurrentCamera
			local v171 = math.rad(math.max(CurrentCamera and CurrentCamera.FieldOfView or 70, 1))
			local defaults = t11.defaults or {}

			for _, assist in ipairs(t11.assists) do
				assist.RANGE = math.max(v43(t3.aimRange, 60), 8)
				assist.BODY = v31("aimHead") and 0.92 or defaults.BODY or 0.6

				if v31("aimbot") then
					assist.CONE = t15.angle() / v171
					assist.EASE = math.max(v43(t3.aimSnap, 30), 1)
					assist.MAX_RATE = 20000
					assist.RELOCK = 0
				else
					assist.CONE = defaults.CONE or 0.55
					assist.EASE = defaults.EASE or 9
					assist.MAX_RATE = 0
					assist.RELOCK = defaults.RELOCK or 0.25
				end
			end

			t15.lastApplied = true
		elseif t15.lastApplied then
			t15.lastApplied = false

			if gun then
				gun.assistForce = nil
			end

			local defaults = t11.defaults

			if defaults then
				for _, assist in ipairs(t11.assists) do
					for k, default in pairs(defaults) do
						assist[k] = default
					end
				end
			end
		end
	end
	t15.target = function()
		local v180 = t14.folder()

		if not workspace.CurrentCamera or not v180 then
			return nil
		end

		local Position = workspace.CurrentCamera.CFrame.Position
		local LookVector = workspace.CurrentCamera.CFrame.LookVector
		local v183 = t15.angle()
		local v184 = v43(t3.aimRange, 60) * 3
		local v185
		local v186

		for _, child in ipairs(v180:GetChildren()) do
			if child:IsA("Model") and not t14.friendly(child.Name) then
				local v189 = t14.root(child)

				if v189 then
					local v190 = v189.Position - Position
					local Magnitude = v190.Magnitude

					if Magnitude > 0.5 and Magnitude <= v184 then
						local v192 = math.acos(math.clamp(v190.Unit:Dot(LookVector), -1, 1))

						if v192 <= v183 and (not v186 or v192 < v186) then
							v185 = child
							v186 = v192
						end
					end
				end
			end
		end

		return v185
	end
	t16 = {
		circle = nil,
		hl = nil,
		conn = nil
	}
	t16.step = function()
		if not workspace.CurrentCamera then
			return
		end

		if v31("aimCircle") and t16.circle then
			local v193 = t15.angle()
			local v194 = math.rad(workspace.CurrentCamera.FieldOfView) / 2

			if v193 < math.rad(85) then
				t16.circle.Radius = math.tan(v193) / math.tan(v194) * (workspace.CurrentCamera.ViewportSize.Y / 2)
				t16.circle.Position = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2)
				t16.circle.Visible = true
			else
				t16.circle.Visible = false
			end
		end

		if v31("aimMark") then
			local v195 = (v31("aimbot") or v31("triggerbot")) and t15.target() or nil

			if v195 then
				if not t16.hl then
					t16.hl = Instance.new("Highlight")
					t16.hl.Name = "NeoxAimMark"
					t16.hl.FillColor = Color3.fromRGB(255, 210, 60)
					t16.hl.OutlineColor = Color3.fromRGB(255, 230, 120)
					t16.hl.FillTransparency = 0.5
					t16.hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				end

				t16.hl.Adornee = v195
				t16.hl.Parent = v195
			elseif t16.hl then
				t16.hl.Parent = nil
			end
		end
	end
	t16.sync = function()
		if v31("aimCircle") and not t16.circle and type(Drawing) == "table" then
			local ok, circle = pcall(Drawing.new, "Circle")

			if ok and circle then
				circle.Thickness = 1.5
				circle.NumSides = 64
				circle.Filled = false
				circle.Color = Color3.fromRGB(168, 130, 255)
				circle.Transparency = 1
				t16.circle = circle
			end
		elseif not v31("aimCircle") and t16.circle then
			pcall(function()
				t16.circle:Remove()
			end)
			t16.circle = nil
		end

		if not v31("aimMark") and t16.hl then
			t16.hl:Destroy()
			t16.hl = nil
		end

		if (v31("aimCircle") or v31("aimMark")) and not t16.conn then
			t16.conn = v34(RunService.RenderStepped, t16.step)
		elseif not (v31("aimCircle") or v31("aimMark")) then
			if t16.conn then
				t16.conn:Disconnect()
				t16.conn = nil
			end
		end
	end
	t17 = {
		note = nil,
		stopMouse = function()
			if t2.mouseHeld then
				t12.mouse(false)
			end
		end,
		step = function(p47)
			if not (v31("autoMine") or v31("autoSwitch")) then
				t17.note = nil
				t17.stopMouse()

				return
			end

			if t8.busy then
				t17.note = t8.note or "Eating"

				return
			end

			if t10.busy then
				t17.note = "Crafting"

				return
			end

			if not t11.host then
				t11.find()
				t17.note = t11.status
				t17.stopMouse()

				return
			end

			local v198 = t11.state()

			if not v198 then
				t17.note = "Waiting for the game to load"
				t17.stopMouse()

				return
			end

			if v198.dead then
				t17.note = "You died, waiting to respawn"
				t17.stopMouse()

				return
			end

			if v198.screen then
				t17.note = "Paused while a game menu is open"
				t17.stopMouse()

				return
			end

			local v199 = v31("autoSwitch") and t9.gun()

			if v199 then
				local v200, v201 = t14.nearestHostile(v43(t3.switchRange, 25))

				if v200 then
					t17.stopMouse()
					t12.slot(v199)
					t17.note = "Fighting " .. v44(v200.Name) .. " (" .. math.floor(v201 + 0.5) .. " blocks)"

					return
				end
			end

			if v31("safeMine") then
				local v202, v203 = t14.nearestHostile(v43(t3.safeRange, 8))

				if v202 then
					t17.stopMouse()
					t17.note = "Paused, " .. v44(v202.Name) .. " is " .. math.floor(v203 + 0.5) .. " blocks away"

					return
				end
			end

			if not v31("autoMine") then
				t17.note = "Watching for monsters"
				t17.stopMouse()

				return
			end

			local v204 = t9.mine()

			if v204 then
				t12.slot(v204)
			end

			local v205 = t18.mine(v198)

			if not v205 then
				t17.note = "Looking for your block"
				t17.stopMouse()

				return
			end

			local v206 = v205[1] + 0.5
			local v207 = v205[2] + 0.5
			local v208 = v205[3] + 0.5
			local v209 = v198.y + v43(v198.eye, 1.62)

			if math.sqrt((v206 - v198.x) ^ 2 + (v208 - v198.z) ^ 2) > 4 then
				t17.note = "Stand on your block to mine it"
				t17.stopMouse()

				return
			end

			local v210, v211 = v151(v198.x, v209, v198.z, v206, v207, v208)
			local v212 = v150(v210 - v43(v198.yaw))
			local v213 = v211 - v43(v198.pitch)
			local v214 = math.min(1, (p47 or 0.016) * 20)

			t11.look(v212 * v214, v213 * v214)

			if math.abs(v212) < 12 and math.abs(v213) < 12 then
				t12.mouse(true)
				t17.note = "Mining your block"
			else
				t17.note = "Aiming at your block"
			end
		end
	}
end

local t20

t20 = {
	tags = setmetatable({}, {
		__mode = "k"
	}),
	tag = function(p48, p49, p50)
		local v216 = t20.tags[p48]

		if not v216 then
			local v217 = t14.root(p48)

			if not v217 then
				return
			end

			local Highlight = Instance.new("Highlight")

			Highlight.Name = "NeoxEsp"
			Highlight.FillTransparency = 0.75
			Highlight.OutlineTransparency = 0
			Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			Highlight.Adornee = p48
			Highlight.Parent = p48

			local BillboardGui = Instance.new("BillboardGui")

			BillboardGui.Name = "NeoxEspTag"
			BillboardGui.AlwaysOnTop = true
			BillboardGui.Size = UDim2.fromOffset(200, 34)
			BillboardGui.StudsOffset = Vector3.new(0, 4, 0)
			BillboardGui.Adornee = v217
			BillboardGui.Parent = p48

			local TextLabel = Instance.new("TextLabel")

			TextLabel.BackgroundTransparency = 1
			TextLabel.Size = UDim2.fromScale(1, 1)
			TextLabel.Font = Enum.Font.GothamBold
			TextLabel.TextSize = 13
			TextLabel.TextStrokeTransparency = 0.3
			TextLabel.Parent = BillboardGui
			v216 = {
				hl = Highlight,
				bb = BillboardGui,
				label = TextLabel,
				root = v217
			}
			t20.tags[p48] = v216
		end

		v216.hl.FillColor = p50
		v216.hl.OutlineColor = p50
		v216.label.TextColor3 = p50
		v216.label.Text = p49
	end,
	clear = function(p51)
		for k, tag in pairs(t20.tags) do
			if p51 == nil or tag.kind == p51 then
				pcall(function()
					tag.hl:Destroy()
					tag.bb:Destroy()
				end)
				t20.tags[k] = nil
			end
		end
	end,
	step = function()
		local v223 = t14.myPos()
		local t21 = {}

		if v31("mobEsp") then
			local v225 = t14.folder()
			local ipairs_ = ipairs
			local children = v225 and v225:GetChildren() or {}

			for _, child in ipairs_(children) do
				local isModel = child:IsA("Model") and t14.root(child)
				local v231 = isModel and v223 and math.floor((isModel.Position - v223).Magnitude / 3 + 0.5) or 0

				if isModel and v231 <= v43(t3.espRange, 300) then
					local v232 = t14.friendly(child.Name)

					t20.tag(child, v44(child.Name) .. " [" .. v231 .. "]", v232 and Color3.fromRGB(90, 220, 120) or Color3.fromRGB(255, 70, 70))

					if t20.tags[child] then
						t20.tags[child].kind = "mob"
						t21[child] = true
					end
				end
			end
		end

		if v31("playerEsp") then
			local Avatars = workspace:FindFirstChild("Avatars")

			for _, player in ipairs(Players:GetPlayers()) do
				if player ~= LocalPlayer then
					local Character = Avatars and Avatars:FindFirstChild(tostring(player.UserId)) or player.Character

					if Character and Character:IsA("Model") then
						local v237 = t14.root(Character)
						local v238 = v237 and v223

						t20.tag(Character, player.DisplayName .. " [" .. (v238 and math.floor((v237.Position - v223).Magnitude / 3 + 0.5) or 0) .. "]", Color3.fromRGB(90, 170, 255))

						if t20.tags[Character] then
							t20.tags[Character].kind = "player"
							t21[Character] = true
						end
					end
				end
			end
		end

		for k, tag in pairs(t20.tags) do
			if not t21[k] or not k.Parent then
				pcall(function()
					tag.hl:Destroy()
					tag.bb:Destroy()
				end)
				t20.tags[k] = nil
			end
		end
	end
}
t20.sync = function()
	if v31("mobEsp") or v31("playerEsp") then
		v36("Esp", 0.4, t20.step)
	else
		v38("Esp")
		t20.clear()
	end
end

local t22 = {
	nightVision = function(p52)
		pcall(function()
			if not p52 then
				if t2.nvSet then
					t2.nvSet = false
					LocalPlayer:SetAttribute("ObPass_nightVision", nil)
				end
			elseif v42("ObPass_nightVision") ~= true then
				t2.nvSet = true
				LocalPlayer:SetAttribute("ObPass_nightVision", true)
			end
		end)
	end,
	scares = function()
		local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
		local MobFx = PlayerGui and PlayerGui:FindFirstChild("MobFx")

		if MobFx then
			if MobFx:IsA("ScreenGui") then
				if v31("noScares") then
					t2.scaresSet = true

					if MobFx.Enabled then
						MobFx.Enabled = false
					end
				elseif t2.scaresSet then
					t2.scaresSet = false
					MobFx.Enabled = true
				end

				return
			end
		end
	end,
	fov = function()
		local host = t11.host

		if not host then
			return
		end

		if v31("fovOn") then
			host.fovOverride = math.clamp(v43(t3.fov, 90), 30, 120)
		elseif host.fovOverride ~= nil and t2.fovSet then
			host.fovOverride = nil
		end

		t2.fovSet = v31("fovOn")
	end
}
local t23

t23 = {
	saved = {},
	apply = function()
		for _, def in ipairs(t11.defs) do
			for _, v in pairs(def.byId) do
				if type(v) == "table" and type(v.data) == "table" then
					if not v31("noRecoil") then
						if t23.saved[v] ~= nil then
							v.data.recoil = t23.saved[v]
							t23.saved[v] = nil
						end
					elseif v.data.recoil ~= nil then
						t23.saved[v] = v.data.recoil
						v.data.recoil = nil
					end
				end
			end
		end
	end
}

local t24 = {
	count = 0,
	dead = function()
		local v251 = t11.state()

		if v251 then
			return v251.dead == true
		end

		local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
		local DeathScreen = PlayerGui and PlayerGui:FindFirstChild("DeathScreen")

		return DeathScreen ~= nil and DeathScreen:IsA("ScreenGui") and DeathScreen.Enabled
	end
}

t24.step = function()
	if t24.dead() then
		if not v40("respawn", 2) then
			local FightNet = ReplicatedStorage:FindFirstChild("FightNet")
			local C2S = FightNet and FightNet:FindFirstChild("C2S")

			if C2S then
				pcall(function()
					C2S:FireServer({
						k = "re"
					})
				end)
				t24.count += 1
			end

			return
		end
	end
end

local t25 = {
	PHASES = {
		{
			"Grass",
			0
		},
		{
			"Forest",
			25
		},
		{
			"Stone",
			70
		},
		{
			"Coal and Copper",
			140
		},
		{
			"Iron and Gold",
			240
		},
		{
			"Deep Dark",
			360
		},
		{
			"Deep Riches",
			500
		},
		{
			"Nether",
			660
		},
		{
			"Fortress",
			900
		},
		{
			"The End",
			1200
		}
	},
	start = nil,
	breaks = function()
		return v43(v42("ObBreaks"), v43(workspace:GetAttribute("Breaks")))
	end
}

do
	t25.phase = function(p53)
		local v257 = t25.PHASES[1][1]
		local v258
		local v259

		for i, phase in ipairs(t25.PHASES) do
			if phase[2] <= p53 then
				v257 = phase[1]

				local v262 = t25.PHASES[i + 1]

				v258 = v262 and v262[1]
				v259 = v262 and v262[2]
			end
		end

		return v257, v258, v259
	end
end

local t26 = {
	conn = nil,
	seen = setmetatable({}, {
		__mode = "k"
	})
}

do
	t26.check = function(p54)
		if v31("spawnAlerts") then
			if not (t26.seen[p54] or not p54:IsA("Model") or t14.friendly(p54.Name)) then
				t26.seen[p54] = true
				task.delay(0.3, function()
					local v264 = t14.root(p54)
					local v265 = t14.myPos()

					if v264 then
						if v265 and p54.Parent then
							local v266 = (v264.Position - v265).Magnitude / 3

							if v266 <= v43(t3.alertRange, 40) then
								if v31("alertSound") then
									local Sound = Instance.new("Sound")

									Sound.SoundId = "rbxasset://sounds/electronicpingshort.wav"
									Sound.Volume = 1
									Sound.Parent = workspace
									Sound:Play()
									game:GetService("Debris"):AddItem(Sound, 3)
								end

								v39("Monster Nearby", v44(p54.Name) .. " spawned " .. math.floor(v266 + 0.5) .. " blocks away", "Warning")
							end

							return
						end
					end
				end)

				return
			end
		end
	end
end

t26.sync = function()
	if not v31("spawnAlerts") or t26.conn then
		if not v31("spawnAlerts") and t26.conn then
			t26.conn:Disconnect()
			t26.conn = nil
		end
	else
		local v268 = t14.folder()

		if v268 then
			for _, child in ipairs(v268:GetChildren()) do
				t26.seen[child] = true
			end

			t26.conn = v34(v268.ChildAdded, t26.check)
		end
	end
end

local t27

t27 = {
	busy = false,
	info = function()
		local gun = t11.gun
		local value = gun and rawget(gun, "state")

		if type(value) ~= "table" or not value.gun then
			return nil
		end

		local v274 = type(value.rounds) == "table" and value.rounds[value.gun]

		if type(v274) ~= "table" then
			return nil
		end

		local v275 = type(value.rules) == "table" and v43(value.rules.reloadUntil) > workspace:GetServerTimeNow()

		return v43(v274.ammo), v274.reserve, v275
	end,
	step = function()
		if not t11.gun then
			t11.find()

			return
		end

		local v276, v277, v278 = t27.info()

		if not v276 or v278 or t27.busy then
			return
		end

		local v279 = t11.state()

		if v279 and (v279.dead or v279.screen) then
			return
		end

		if v276 <= v43(t3.reloadAt, 0) and v43(v277, 1) > 0 and type(t11.gun.reload) == "function" then
			t27.busy = true
			task.spawn(function()
				pcall(t11.gun.reload)
				task.wait(0.3)
				t27.busy = false
			end)
		end
	end
}

local t28 = {
	lines = {},
	conn = nil
}

do
	t28.clear = function()
		for k, line in pairs(t28.lines) do
			pcall(function()
				line:Remove()
			end)
			t28.lines[k] = nil
		end
	end
end

t28.step = function()
	local v283 = t14.folder()

	if not workspace.CurrentCamera or not v283 then
		t28.clear()

		return
	end

	local v284 = t14.myPos()
	local t29 = {}
	local vector2 = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y)

	for _, child in ipairs(v283:GetChildren()) do
		if child:IsA("Model") and not t14.friendly(child.Name) then
			local v289 = t14.root(child)

			if v289 and v284 and (v289.Position - v284).Magnitude / 3 <= v43(t3.espRange, 300) then
				local v290, v291 = workspace.CurrentCamera:WorldToViewportPoint(v289.Position)

				if v291 then
					local Line = t28.lines[child]

					if not Line then
						Line = Drawing.new("Line")
						Line.Thickness = 1.5
						Line.Color = Color3.fromRGB(255, 70, 70)
						Line.Transparency = 1
						t28.lines[child] = Line
					end

					Line.From = vector2
					Line.To = Vector2.new(v290.X, v290.Y)
					Line.Visible = true
					t29[child] = true
				end
			end
		end
	end

	for k, line in pairs(t28.lines) do
		if not t29[k] then
			pcall(function()
				line:Remove()
			end)
			t28.lines[k] = nil
		end
	end
end
t28.sync = function()
	if not v31("tracers") or t28.conn then
		if not v31("tracers") and t28.conn then
			t28.conn:Disconnect()
			t28.conn = nil
			t28.clear()
		end
	else
		if type(Drawing) ~= "table" or type(Drawing.new) ~= "function" then
			v39("Visuals", "Your executor does not support tracers.", "Warning")

			return
		end

		t28.conn = v34(RunService.RenderStepped, t28.step)
	end
end

local t30 = {
	request = function()
		return type(request) == "function" and request or type(http_request) == "function" and http_request or type(syn) == "table" and syn.request or nil
	end
}

t30.send = function(p55, p56, p57)
	local v296 = tostring(t3.webhook or "")

	if not v296:match("^https://") then
		return false, "Paste your Discord webhook link first."
	end

	local v297 = t30.request()

	if not v297 then
		return false, "Your executor can't send webhooks."
	end

	local ok, result = pcall(v297, {
		Url = v296,
		Method = "POST",
		Headers = {
			["Content-Type"] = "application/json"
		},
		Body = HttpService:JSONEncode({
			embeds = { {
				title = p55,
				description = p56,
				color = p57 or 9133302,
				footer = {
					text = "NEOX HUB | One Block Horrors But Gun"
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
t30.progressText = function()
	local v300 = t25.breaks()
	local start = t25.start or v300
	local v302, v303, v304 = t25.phase(v300)
	local v305 = math.max((os.clock() - t2.startClock) / 3600, 0.00027777777777777778)
	local t31 = {
		"**Player:** " .. tostring(LocalPlayer.DisplayName),
		"**Blocks Broken:** " .. v300 .. " (+" .. v300 - start .. " this session)",
		"**Speed:** " .. math.floor((v300 - start) / v305 + 0.5) .. " blocks per hour",
		"**Phase:** " .. v302
	}

	if v303 then
		table.insert(t31, "**Next Phase:** " .. v303 .. " in " .. math.max(v304 - v300, 0) .. " blocks")
	end

	return table.concat(t31, "\n")
end

local t32

t32 = {
	conn = nil,
	folder = nil,
	added = function(p58)
		if p58:IsA("Model") then
			if not t14.friendly(p58.Name) then
				local stats = t2.stats

				stats.spawned += 1

				local v309 = v44(p58.Name)

				stats.seen[v309] = (stats.seen[v309] or 0) + 1

				return
			end
		end
	end,
	sync = function()
		local v310 = t14.folder()

		if v310 and v310 ~= t32.folder then
			if t32.conn then
				t32.conn:Disconnect()
			end

			t32.folder = v310
			t32.conn = v34(v310.ChildAdded, t32.added)
		end
	end
}

local function v311(p59)
	local v312 = math.max(math.floor(p59), 0)
	local v313 = v312 // 3600
	local v314 = v312 % 3600 // 60
	local v315 = v312 % 60

	if v313 > 0 then
		return string.format("%dh %02dm", v313, v314)
	end

	return string.format("%dm %02ds", v314, v315)
end

local t33 = {
	reset = function()
		t2.startClock = os.clock()
		t25.start = t25.breaks()
		t2.stats.deaths = 0
		t2.stats.spawned = 0
		table.clear(t2.stats.seen)
		table.clear(t2.stats.phases)
	end,
	session = function()
		local v317 = t25.breaks()
		local v318 = v317 - (t25.start or v317)
		local v319 = os.clock() - t2.startClock
		local v320 = math.max(v319 / 3600, 0.00027777777777777778)
		local t34 = {
			"Time Played: " .. v311(v319),
			"Blocks Broken: " .. v318 .. "  |  " .. math.floor(v318 / v320 + 0.5) .. " per hour",
			"Deaths: " .. t2.stats.deaths,
			"Monsters Spawned: " .. t2.stats.spawned
		}
		local v326, v327, v328 = t25.phase(v317)

		if v327 then
			local v329 = v318 / math.max(v319, 1)
			local v330 = math.max(v328 - v317, 0)

			table.insert(t34, "Next Phase: " .. v327 .. " in " .. v330 .. " blocks" .. (v329 > 0 and "  (about " .. v311(v330 / v329) .. ")" or ""))
		else
			table.insert(t34, "Phase: " .. v326 .. " (final phase)")
		end

		return table.concat(t34, "\n")
	end,
	phases = function()
		local phases = t2.stats.phases

		if #phases == 0 then
			return "No new phase yet this session"
		end

		local t35 = {}

		for _, phase in ipairs(phases) do
			table.insert(t35, phase.name .. " after " .. v311(phase.at - t2.startClock))
		end

		return table.concat(t35, "\n")
	end,
	seen = function()
		local t36 = {}

		for k, v in pairs(t2.stats.seen) do
			table.insert(t36, {
				k,
				v
			})
		end

		if #t36 == 0 then
			return "None yet"
		end

		table.sort(t36, function(p60, p61)
			return p60[2] > p61[2]
		end)

		local t37 = {}

		for i = 1, math.min(#t36, 8) do
			table.insert(t37, t36[i][1] .. " x" .. t36[i][2])
		end

		return table.concat(t37, "\n")
	end,
	leaderboard = function()
		local t38 = {}

		for _, player in ipairs(Players:GetPlayers()) do
			local v343 = tonumber(player:GetAttribute("ObBreaks"))

			if v343 then
				table.insert(t38, {
					player,
					v343
				})
			end
		end

		if #t38 == 0 then
			return "No player data yet"
		end

		table.sort(t38, function(p62, p63)
			return p62[2] > p63[2]
		end)

		local t39 = {}

		for i = 1, math.min(#t38, 10) do
			local v346 = t38[i][1]
			local v347 = t38[i][2]

			table.insert(t39, i .. ". " .. v346.DisplayName .. (v346 == LocalPlayer and " (You)" or "") .. "  -  " .. v347 .. " blocks  |  " .. t25.phase(v347))
		end

		return table.concat(t39, "\n")
	end,
	monsters = function()
		local v348 = t14.folder()
		local v349 = t14.myPos()

		if v348 then
			if v349 then
				local t40 = {}
				local n1 = 0

				for _, child in ipairs(v348:GetChildren()) do
					if child:IsA("Model") then
						if t14.friendly(child.Name) then
							n1 += 1
						else
							local v354 = t14.root(child)

							if v354 then
								table.insert(t40, {
									v44(child.Name),
									(v354.Position - v349).Magnitude / 3
								})
							end
						end
					end
				end

				table.sort(t40, function(p64, p65)
					return p64[2] < p65[2]
				end)

				local t41 = { "Monsters: " .. #t40 .. "  |  Animals And Traders: " .. n1 }

				for i = 1, math.min(#t40, 8) do
					table.insert(t41, t40[i][1] .. "  -  " .. math.floor(t40[i][2] + 0.5) .. " blocks")
				end

				return table.concat(t41, "\n")
			end
		end

		return "No monsters right now"
	end
}
local t42

t42 = {
	saved = nil,
	apply = function(p66)
		if not p66 or t42.saved then
			if not p66 and t42.saved then
				local saved = t42.saved

				t42.saved = nil
				Lighting.GlobalShadows = saved.shadows
				pcall(function()
					if saved.quality then
						settings().Rendering.QualityLevel = saved.quality
					end
				end)

				for k in pairs(saved) do
					if typeof(k) == "Instance" and k.Parent then
						k.Enabled = true
					end
				end
			end
		else
			t42.saved = {
				shadows = Lighting.GlobalShadows
			}
			pcall(function()
				t42.saved.quality = settings().Rendering.QualityLevel
				settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
			end)
			Lighting.GlobalShadows = false

			for _, child in ipairs(Lighting:GetChildren()) do
				if child:IsA("PostEffect") and child.Enabled then
					t42.saved[child] = true
					child.Enabled = false
				end
			end
		end
	end
}
t33.server = function()
	local n2 = 0

	pcall(function()
		n2 = math.floor(LocalPlayer:GetNetworkPing() * 1000 + 0.5)
	end)

	local t43 = {
		"Players: " .. #Players:GetPlayers() .. " / " .. Players.MaxPlayers,
		"Ping: " .. n2 .. " ms",
		"Server Age: " .. v311(workspace.DistributedGameTime),
		"Your Session: " .. v311(os.clock() - t2.startClock)
	}

	return table.concat(t43, "\n")
end

local t44 = {
	phase = nil,
	dead = false,
	lastReport = os.clock()
}

t44.step = function()
	t25.start = t25.start or t25.breaks()
	t32.sync()

	local newPhase = t25.phase(t25.breaks())

	if t44.phase and newPhase ~= t44.phase then
		table.insert(t2.stats.phases, {
			name = newPhase,
			at = os.clock()
		})

		if v31("phaseAlerts") then
			v39("New Phase", "You reached " .. newPhase .. "!", "Success")
		end

		if v31("hookPhase") then
			task.spawn(t30.send, "New Phase: " .. newPhase, t30.progressText(), 2278750)
		end
	end

	t44.phase = newPhase

	local v369 = t11.state()
	local dead = v369 and v369.dead == true or false

	if dead and not t44.dead then
		local stats = t2.stats

		stats.deaths += 1
	end

	if dead and not t44.dead and v31("hookDeath") then
		task.spawn(t30.send, "You Died", t30.progressText(), 15680580)
	end

	t44.dead = dead

	if v31("hookReport") then
		local v372 = os.clock() - t44.lastReport

		if v43(t3.hookEvery, 30) * 60 <= v372 then
			t44.lastReport = os.clock()
			task.spawn(t30.send, "Progress Report", t30.progressText())
		end
	end
end
t8.FOODS = {
	"golden_carrot",
	"cooked_beef",
	"cooked_porkchop",
	"cooked_mutton",
	"cooked_salmon",
	"baked_potato",
	"rabbit_stew",
	"mushroom_stew",
	"beetroot_soup",
	"suspicious_stew",
	"cooked_chicken",
	"cooked_rabbit",
	"cooked_cod",
	"bread",
	"pumpkin_pie",
	"honey_bottle",
	"apple",
	"carrot",
	"beef",
	"porkchop",
	"mutton",
	"rabbit",
	"melon_slice",
	"sweet_berries",
	"glow_berries",
	"cookie",
	"potato",
	"beetroot",
	"dried_kelp",
	"cod",
	"salmon",
	"tropical_fish"
}
t8.HEAL = {
	"enchanted_golden_apple",
	"golden_apple"
}

local function v373(p67)
	if type(p67) == "table" then
		local v374 = tonumber(p67.count)

		if not ((v374 or 1) <= 0) then
			return (tostring(p67.id or ""):gsub("^.*:", ""):lower())
		end
	end

	return nil
end

t8.findSlot = function(p68)
	local bar = t7.bar

	if type(bar) ~= "table" then
		return nil
	end

	local v376
	local v377

	for i = 0, 8 do
		local v379 = v373(bar[i])

		if v379 then
			local v380 = table.find(p68, v379)

			if v380 and (not v377 or v380 < v377) then
				v376 = i + 1
				v377 = v380
			end
		end
	end

	return v376
end
t8.total = function(p69)
	local bar = t7.bar
	local n3 = 0

	if type(bar) == "table" then
		for i = 0, 8 do
			local v384 = v373(bar[i])

			if v384 and table.find(p69, v384) then
				n3 += tonumber(bar[i].count) or 1
			end
		end
	end

	return n3
end
t8.run = function(p70, p71, p72)
	t8.busy = true
	t8.note = p71
	task.spawn(function()
		local v385 = t11.state()
		local slot = v385 and v385.slot

		t17.stopMouse()
		t12.slot(p70)
		task.wait(0.45)
		t12.rmouse(true)

		local now = os.clock()

		while t2.alive and os.clock() - now < 3 do
			task.wait(0.1)

			if os.clock() - now > 1.7 and p72() then
				break
			end
		end

		t12.rmouse(false)
		t8.eaten += 1
		task.wait(0.45)

		if slot and slot ~= p70 then
			t12.slot(slot)
			task.wait(0.45)
		end

		t8.busy = false
		t8.note = nil
	end)
end

local function step()
	if t8.busy or not t7.fresh() then
		if not t7.mod then
			t11.find()
		end

		return
	end

	local v389 = t11.state()

	if not v389 or v389.dead or v389.screen then
		return
	end

	if v31("autoHeal") and t7.hp <= v43(t3.healAt, 8) then
		local v390 = t8.findSlot(t8.HEAL)

		if v390 then
			local hp = t7.hp

			t8.run(v390, "Eating a golden apple", function()
				return (t7.hp or 0) > hp
			end)

			return
		end
	end

	if v31("autoEat") and t7.food and t7.food <= v43(t3.eatAt, 14) then
		local v392 = t8.findSlot(t8.FOODS)

		if v392 then
			local food = t7.food

			t8.run(v392, "Eating", function()
				return (t7.food or 0) > food
			end)
		end
	end
end

t8.step = step
t8.hudText = function()
	if not t7.mod then
		return t11.searching and "Looking..." or "Not found yet"
	end

	if t7.fresh() then
		return math.floor(t7.hp + 0.5) .. " / " .. math.floor(t7.maxHp + 0.5) .. " Health  |  " .. (t7.food or 0) .. " / 20 Food"
	end

	return "Waiting for the game"
end

local t45 = {
	low = false
}

t45.step = function()
	if not t7.fresh() then
		return
	end

	local low = t7.hp <= v43(t3.lowHpAt, 6) and t7.hp > 0

	if low and not t45.low then
		if not v31("lowHp") then
			if v31("hookLowHp") then
				task.spawn(t30.send, "Low Health", "**Health:** " .. math.floor(t7.hp + 0.5) .. " / " .. math.floor(t7.maxHp + 0.5) .. "\n" .. t30.progressText(), 16096779)
			end

			t45.low = low

			return
		end

		v39("Low Health", "You have " .. math.floor(t7.hp + 0.5) .. " health left!", "Warning")

		local Sound = Instance.new("Sound")

		Sound.SoundId = "rbxasset://sounds/electronicpingshort.wav"
		Sound.Volume = 1
		Sound.Parent = workspace
		Sound:Play()
		game:GetService("Debris"):AddItem(Sound, 3)

		if v31("hookLowHp") then
			task.spawn(t30.send, "Low Health", "**Health:** " .. math.floor(t7.hp + 0.5) .. " / " .. math.floor(t7.maxHp + 0.5) .. "\n" .. t30.progressText(), 16096779)
		end
	end

	t45.low = low
end
t9.PICKS = {
	"netherite_pickaxe",
	"diamond_pickaxe",
	"iron_pickaxe",
	"stone_pickaxe",
	"golden_pickaxe",
	"wooden_pickaxe"
}
t9.isGun = function(p73)
	if not p73 then
		return false
	end

	for _, def in ipairs(t11.defs) do
		if type(def.byId) ~= "table" or def.byId[p73] == nil then
			continue
		end

		return true
	end

	local gunItems = t11.gunItems

	if gunItems then
		local ok, result = pcall(gunItems.gunOf, p73)

		if ok and result then
			return true
		end
	end

	return false
end
t9.mine = function()
	if t3.mineSlot then
		return tonumber(t3.mineSlot)
	end

	return t8.findSlot(t9.PICKS)
end

local function gun()
	if t3.gunSlot then
		return tonumber(t3.gunSlot)
	end

	local bar = t7.bar

	if type(bar) ~= "table" then
		return nil
	end

	for i = 0, 8 do
		local v405 = bar[i]

		if type(v405) == "table" and t9.isGun(v405.id) then
			return i + 1
		end
	end

	return nil
end

t9.gun = gun
t9.label = function(p74)
	if not p74 then
		return "None found"
	end

	local bar = t7.bar
	local v407 = type(bar) == "table" and v373(bar[p74 - 1])

	if not v407 then
		return "Slot " .. p74
	end

	local v408 = v44
	local v409 = v407:gsub("_(%l)", function(p75)
		return p75:upper()
	end):gsub("^%l", string.upper)

	return "Slot " .. p74 .. " (" .. v408(v409) .. ")"
end

local t46 = {
	count = 0
}

t46.step = function()
	for _, child in ipairs(workspace.Terrain:GetChildren()) do
		if child.Name ~= "ObReviveApple" then
			continue
		end

		local ProximityPrompt = child:FindFirstChildOfClass("ProximityPrompt")

		if not ProximityPrompt or not ProximityPrompt.Enabled or v40("revive" .. tostring(child), 4) then
			continue
		end

		v39("Revive", "Reviving " .. tostring(ProximityPrompt.ObjectText):gsub(" %(.*", ""), "Info")

		if type(fireproximityprompt) == "function" then
			pcall(fireproximityprompt, ProximityPrompt)
			t46.count += 1

			return
		else
			local v414 = t12.vim()

			if v414 then
				pcall(function()
					v414:SendKeyEvent(true, Enum.KeyCode.E, false, game)
					task.wait(ProximityPrompt.HoldDuration + 0.25)
					v414:SendKeyEvent(false, Enum.KeyCode.E, false, game)
				end)
			end
		end

		t46.count += 1

		return
	end
end
t10.WOODS = {
	"oak_planks",
	"spruce_planks",
	"birch_planks",
	"jungle_planks",
	"acacia_planks",
	"dark_oak_planks",
	"cherry_planks",
	"mangrove_planks",
	"pale_oak_planks",
	"poplar_planks",
	"crimson_planks",
	"warped_planks",
	"bamboo_planks"
}
t10.RECIPES = {
	{
		"Planks",
		t10.WOODS,
		2
	},
	{
		"Sticks",
		{ "stick" },
		2
	},
	{
		"Torches",
		{ "torch" },
		2
	},
	{
		"Crafting Table",
		{ "crafting_table" },
		2
	},
	{
		"Stone Bricks",
		{ "stone_bricks" },
		2
	},
	{
		"Shears",
		{ "shears" },
		2
	},
	{
		"Furnace",
		{ "furnace" },
		3
	},
	{
		"Chest",
		{ "chest" },
		3
	},
	{
		"Ladder",
		{ "ladder" },
		3
	},
	{
		"Wooden Pickaxe",
		{ "wooden_pickaxe" },
		3
	},
	{
		"Stone Pickaxe",
		{ "stone_pickaxe" },
		3
	},
	{
		"Iron Pickaxe",
		{ "iron_pickaxe" },
		3
	},
	{
		"Golden Pickaxe",
		{ "golden_pickaxe" },
		3
	},
	{
		"Diamond Pickaxe",
		{ "diamond_pickaxe" },
		3
	},
	{
		"Stone Sword",
		{ "stone_sword" },
		3
	},
	{
		"Iron Sword",
		{ "iron_sword" },
		3
	},
	{
		"Diamond Sword",
		{ "diamond_sword" },
		3
	},
	{
		"Stone Axe",
		{ "stone_axe" },
		3
	},
	{
		"Iron Axe",
		{ "iron_axe" },
		3
	},
	{
		"Diamond Axe",
		{ "diamond_axe" },
		3
	},
	{
		"Iron Shovel",
		{ "iron_shovel" },
		3
	},
	{
		"Diamond Shovel",
		{ "diamond_shovel" },
		3
	},
	{
		"Iron Helmet",
		{ "iron_helmet" },
		3
	},
	{
		"Iron Chestplate",
		{ "iron_chestplate" },
		3
	},
	{
		"Iron Leggings",
		{ "iron_leggings" },
		3
	},
	{
		"Iron Boots",
		{ "iron_boots" },
		3
	},
	{
		"Diamond Helmet",
		{ "diamond_helmet" },
		3
	},
	{
		"Diamond Chestplate",
		{ "diamond_chestplate" },
		3
	},
	{
		"Diamond Leggings",
		{ "diamond_leggings" },
		3
	},
	{
		"Diamond Boots",
		{ "diamond_boots" },
		3
	},
	{
		"Shield",
		{ "shield" },
		3
	},
	{
		"Bow",
		{ "bow" },
		3
	},
	{
		"Arrows",
		{ "arrow" },
		3
	},
	{
		"Crossbow",
		{ "crossbow" },
		3
	},
	{
		"Golden Apple",
		{ "golden_apple" },
		3
	},
	{
		"Golden Carrot",
		{ "golden_carrot" },
		3
	},
	{
		"Bread",
		{ "bread" },
		3
	},
	{
		"Cookie",
		{ "cookie" },
		3
	},
	{
		"Cake",
		{ "cake" },
		3
	},
	{
		"Bowl",
		{ "bowl" },
		3
	},
	{
		"Bucket",
		{ "bucket" },
		3
	},
	{
		"Fishing Rod",
		{ "fishing_rod" },
		3
	},
	{
		"Lantern",
		{ "lantern" },
		3
	},
	{
		"Campfire",
		{ "campfire" },
		3
	},
	{
		"Bed",
		{ "white_bed" },
		3
	},
	{
		"TNT",
		{ "tnt" },
		3
	},
	{
		"Spyglass",
		{ "spyglass" },
		3
	},
	{
		"Iron Block",
		{ "iron_block" },
		3
	},
	{
		"Gold Block",
		{ "gold_block" },
		3
	},
	{
		"Diamond Block",
		{ "diamond_block" },
		3
	},
	{
		"Coal Block",
		{ "coal_block" },
		3
	}
}
t10.names = function()
	local t47 = {}

	for _, recipe in ipairs(t10.RECIPES) do
		table.insert(t47, recipe[1])
	end

	return t47
end

do
	t10.find = function(p76)
		for _, recipe in ipairs(t10.RECIPES) do
			if recipe[1] == p76 then
				return recipe
			end
		end

		return nil
	end
end

do
	local function v420(p77)
		if not p77 then
			return false
		end

		local ok, result = pcall(p77.isOpen)

		return ok and result == true
	end

	t10.where = function()
		if v420(t10.table) then
			return "Crafting Table"
		end

		if v420(t10.inv) then
			return "Inventory"
		end

		return nil
	end
	t10.take = function(p78)
		if p78 then
			local ok, result = pcall(t10.table.slotCentre, 0)

			if ok and result then
				pcall(t10.table.touchMode, false, true)
				pcall(t10.table.tap, result)
				pcall(t10.table.touchMode, false, false)
			end
		else
			local ok, result = pcall(t10.inv.slotCentre, 0)

			if ok and result then
				t12.key(Enum.KeyCode.LeftShift, true)
				task.wait(0.05)
				pcall(t10.inv.tap, result)
				task.wait(0.05)
				t12.key(Enum.KeyCode.LeftShift, false)
			end
		end
	end
	t10.run = function(p79, p80, p81)
		if t10.busy then
			return false, "Already crafting, wait a second."
		end

		local v427 = t10.find(p79)

		if not v427 then
			return false, "Pick something to craft first."
		end

		if t10.inv then
			if t10.book then
				local v428 = t11.state()

				if v428 and v428.dead then
					return false, "You are dead."
				end

				local v429 = v420(t10.table)

				if not (v427[3] ~= 3 or v429) then
					return false, p79 .. " needs a crafting table. Open one, then press Craft."
				end

				t10.busy = true
				task.spawn(function()
					t17.stopMouse()

					local v430 = false

					if not (v429 or v420(t10.inv)) then
						t12.press(Enum.KeyCode.E)
						v430 = true

						local now = os.clock()

						while os.clock() - now < 2 and not v420(t10.inv) do
							task.wait(0.1)
						end
					end

					if v429 or v420(t10.inv) then
						local n4 = 1
						local max = math.max
						local v434 = max(p81 or 1, 1)
						local v435, exitTo

						if n4 <= v434 then
							local exitTo2

							while true do
								for _, v in ipairs(v427[2]) do
									if not t2.alive then
										break
									end

									pcall(t10.book.send, v, p80 == true)
									task.wait(0.3)
									t10.take(v429)
									task.wait(0.25)
								end

								v435 += nil

								if nil <= 0 then
									exitTo2 = 1

									break
								elseif v435 <= nil then
									continue
								end

								break
							end

							if exitTo2 == 1 and v435 >= nil then
								repeat
									exitTo = nil

									while true do
										for _, v in ipairs(v427[2]) do
											if not t2.alive then
												break
											end

											pcall(t10.book.send, v, p80 == true)
											task.wait(0.3)
											t10.take(v429)
											task.wait(0.25)
										end

										v435 += nil

										if nil <= 0 then
											exitTo = 1

											break
										elseif v435 <= nil then
											continue
										end

										break
									end
								until exitTo ~= 1 or not (v435 >= nil)

								t10.last = p79
								t10.rounds += 1

								if v430 and v420(t10.inv) then
									t12.press(Enum.KeyCode.E)
									task.wait(0.2)
								end
							else
								t10.last = p79
								t10.rounds += 1

								if v430 and v420(t10.inv) then
									t12.press(Enum.KeyCode.E)
									task.wait(0.2)
								end
							end
						else
							t10.last = p79
							t10.rounds += 1

							if v430 then
								if v420(t10.inv) then
									t12.press(Enum.KeyCode.E)
									task.wait(0.2)
								end
							end
						end
					else
						v39("Crafting", "Could not open your inventory.", "Warning")

						if v430 then
							if v420(t10.inv) then
								t12.press(Enum.KeyCode.E)
								task.wait(0.2)
							end
						end
					end

					t10.busy = false
				end)

				return true
			end
		end

		t11.find()

		return false, "Still connecting to the crafting menu, try again in a few seconds."
	end
end

local function v442(p82)
	if p82 then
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
local function v451(p83)
	if p83 then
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
local function v455(p84)
	local v456 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p84)
	local ok, result = pcall(function()
		return game:HttpGet(v456)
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
local function v461(p85)
	pcall(function()
		TeleportService:TeleportToPlaceInstance(game.PlaceId, p85, LocalPlayer)
	end)
end
local function v462(p86)
	local t48 = {}
	local v464 = v455
	local v465 = p86 and "Asc"

	v465 = v465 or "Desc"

	for _, v in ipairs(v464(v465)) do
		if v.id ~= game.JobId then
			if (v.playing or 0) < (v.maxPlayers or 0) then
				if p86 then
					if not ((v.playing or 0) > 0) then
						continue
					end
				end

				table.insert(t48, v)
			end
		end
	end

	if #t48 == 0 then
		return false
	end

	local v468 = v461
	local id = p86 and t48[1].id

	v468(id or t48[math.random(1, #t48)].id)

	return true
end
local function v470()
	if #Players:GetPlayers() <= 1 then
		pcall(function()
			TeleportService:Teleport(game.PlaceId, LocalPlayer)
		end)
	else
		v461(game.JobId)
	end
end
local function v471(p87)
	if type(setfpscap) ~= "function" then
		return false
	end

	pcall(setfpscap, p87)

	return true
end
local function v472(p88, p89)
	pcall(function()
		p88:Set(p89)
	end)
	pcall(function()
		local value = rawget(p88, "_frame")
		local Content = value and value:FindFirstChild("Content", true)

		if Content and Content:IsA("TextLabel") and Content.Text ~= p89 then
			Content.Text = p89
		end
	end)
end
local function v475(p90, p91, p92)
	local v476 = p92 or 0.5

	for _, v in ipairs(p91) do
		v.value = nil
		v.busy = false
		v.startedAt = 0
	end

	local function v479()
		local t49 = {}

		for _, v in ipairs(p91) do
			local value = v.value

			if v.busy and os.clock() - v.startedAt > 4 then
				value = "Not responding"
			end

			if value ~= false then
				table.insert(t49, (v.label and v.label .. ": " or "") .. tostring(value or "Checking..."))
			end
		end

		return table.concat(t49, "\n")
	end
	local function v484(p93)
		if p93.busy and os.clock() - p93.startedAt < 4 then
			return
		end

		local now = os.clock()

		p93.busy = true
		p93.startedAt = now
		task.spawn(function()
			local ok, result = pcall(p93.fn)

			if ok and result == false then
				p93.value = false
			elseif ok then
				p93.value = result ~= nil and tostring(result) or "None"
			else
				p93.value = "Error: " .. tostring(result):gsub("^.-:%d+: ", "")
			end

			p93.busy = false
		end)
	end

	local u488

	local function v489()
		if not t2.alive then
			return
		end

		for _, v in ipairs(p91) do
			v484(v)
		end

		local v492 = v479()

		if v492 ~= u488 then
			u488 = v492
			v472(p90, v492)
		end
	end

	v472(p90, v479())

	local n5 = 0
	local connection

	connection = RunService.Heartbeat:Connect(function()
		if not t2.alive then
			connection:Disconnect()

			return
		end

		if v476 <= os.clock() - n5 then
			n5 = os.clock()
			v489()
		end
	end)
	table.insert(t4, connection)
	task.spawn(function()
		while t2.alive do
			task.wait(v476 * 2)

			if v476 * 2 <= os.clock() - n5 then
				n5 = os.clock()
				v489()
			end
		end
	end)
end
local function v495(p94, p95, p96)
	v475(p94, { {
		fn = p95
	} }, p96)
end
local function v496(p97)
	local function v497(p98)
		if type(p98) == "table" then
			p98 = p98[1]
		end

		t3[p97] = p98
	end

	return v497
end
local function v498(p99, p100, p101, p102)
	local _

	return p99:Toggle({
		Title = p100,
		Value = false,
		Flag = p101,
		Callback = function(p103)
			pcall(p102, p103)
		end
	})
end
local function v502(p104, p105, p106, p107, p108, p109)
	local function v503(p110)
		if p109 then
			pcall(p109, p110)
		end

		if p110 then
			v36(p106, p107, p108)
		else
			v38(p106)
		end
	end

	return v498(p104, p105, p106, v503)
end
local function v504(p111, p112, p113, p114, p115, p116, p117, p118)
	local v505 = p111
	local Slider = p111.Slider
	local t50 = {
		Title = p112,
		Step = p117 or 1,
		Value = {
			Min = p114,
			Max = p115,
			Default = p116
		},
		Flag = p113,
		Callback = function(p119)
			pcall(p118, p119)
		end
	}

	return Slider(v505, t50)
end
local function v508(p120, p121, p122)
	local _

	return p120:Button({
		Title = p121,
		Callback = function()
			task.spawn(pcall, p122)
		end
	})
end
local function v513(p123, p124, p125)
	return p123:Paragraph({
		Title = p124,
		Content = p125
	})
end

local t51 = {}
local t52 = {
	since = nil
}

do
	t52.step = function()
		local n6 = 0

		pcall(function()
			n6 = LocalPlayer:GetNetworkPing() * 1000
		end)

		if v43(t3.hopPing, 400) < n6 then
			t52.since = t52.since or os.clock()

			if os.clock() - t52.since > 20 then
				if not v40("pingHop", 60) then
					v39("Server", "Ping is too high, finding a better server...", "Warning")

					if not v462(false) then
						v39("Server", "No other server found.", "Warning")
					end
				end
			end
		else
			t52.since = nil
		end
	end
end

local v517, v518, v519, v520

do
	local t53 = {
		done = false
	}

	t53.step = function()
		if not v31("goalOn") or t53.done then
			return
		end

		local v522 = t25.breaks()
		local v523 = v522 - (t25.start or v522)
		local v524
		local v525, v526, v527

		if v43(t3.goalBlocks, 0) > 0 then
			if v43(t3.goalBlocks, 0) <= v523 then
				v524 = "You broke " .. v523 .. " blocks this session."
			end

			if t3.goalPhase then
				v525 = nil
				v526 = nil
				v527 = t25.phase(v522)

				for i, phase in ipairs(t25.PHASES) do
					if phase[1] == t3.goalPhase then
						v525 = i
					end

					if phase[1] == v527 then
						v526 = i
					end
				end

				if v525 and v526 and v525 <= v526 then
					v524 = "You reached " .. v527 .. "."
				end

				if v524 then
					t53.done = true

					if t51.autoMine then
						pcall(function()
							t51.autoMine:Set(false)
						end)
						t3.autoMine = false
						t17.stopMouse()
						v39("Goal Reached", v524 .. " Auto Mine is off.", "Success")
						task.spawn(t30.send, "Goal Reached", v524 .. "\n" .. t30.progressText(), 2278750)

						return
					end

					t3.autoMine = false
					t17.stopMouse()
					v39("Goal Reached", v524 .. " Auto Mine is off.", "Success")
					task.spawn(t30.send, "Goal Reached", v524 .. "\n" .. t30.progressText(), 2278750)

					return
				end
			elseif v524 then
				t53.done = true

				if t51.autoMine then
					pcall(function()
						t51.autoMine:Set(false)
					end)
					t3.autoMine = false
				else
					t3.autoMine = false
				end

				t17.stopMouse()
				v39("Goal Reached", v524 .. " Auto Mine is off.", "Success")
				task.spawn(t30.send, "Goal Reached", v524 .. "\n" .. t30.progressText(), 2278750)

				return
			end
		elseif t3.goalPhase then
			v525 = nil
			v526 = nil
			v527 = t25.phase(v522)

			for i, phase in ipairs(t25.PHASES) do
				if phase[1] == t3.goalPhase then
					v525 = i
				end

				if phase[1] == v527 then
					v526 = i
				end
			end

			if v525 and v526 and v525 <= v526 then
				v524 = "You reached " .. v527 .. "."
			end

			if v524 then
				t53.done = true

				if t51.autoMine then
					pcall(function()
						t51.autoMine:Set(false)
					end)
					t3.autoMine = false
					t17.stopMouse()
					v39("Goal Reached", v524 .. " Auto Mine is off.", "Success")
					task.spawn(t30.send, "Goal Reached", v524 .. "\n" .. t30.progressText(), 2278750)

					return
				end

				t3.autoMine = false
				t17.stopMouse()
				v39("Goal Reached", v524 .. " Auto Mine is off.", "Success")
				task.spawn(t30.send, "Goal Reached", v524 .. "\n" .. t30.progressText(), 2278750)

				return
			end
		end
	end

	local t54

	t54 = {
		gui = nil,
		body = nil,
		remove = function()
			if t54.gui then
				t54.gui:Destroy()
				t54.gui = nil
				t54.body = nil
			end
		end,
		build = function()
			if t54.gui then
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
			Frame.Size = UDim2.fromOffset(250, 0)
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
			local u542 = false
			local u543
			local u544

			Frame.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					local Position = Frame.Position
					local Position2 = input.Position

					u542 = true
					u543 = Position
					u544 = Position2
				end
			end)
			Frame.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					u542 = false

					return
				elseif input.UserInputType == Enum.UserInputType.Touch then
					u542 = false
				end
			end)
			table.insert(t4, UserInputService.InputChanged:Connect(function(input)
				if u542 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
					local v547 = input.Position - u544

					Frame.Position = UDim2.new(u543.X.Scale, u543.X.Offset + v547.X, u543.Y.Scale, u543.Y.Offset + v547.Y)
				end
			end))
			t54.gui = ScreenGui
			t54.body = TextLabel2
		end
	}
	t54.step = function()
		if not t54.body then
			return
		end

		local v548 = t25.breaks()
		local start = t25.start
		local v550 = v548 - (start or v548)
		local v551 = math.max((os.clock() - t2.startClock) / 3600, 0.00027777777777777778)
		local v552, v553, v554 = t25.phase(v548)
		local v555, v556 = t14.nearestHostile(200)
		local v558 = "Phase: " .. v552 .. (v553 and "  (" .. math.max(v554 - v548, 0) .. " to " .. v553 .. ")" or "")
		local v559 = "Blocks: " .. v548 .. "  (+" .. v550 .. ", " .. math.floor(v550 / v551 + 0.5) .. "/h)"
		local v560 = "You: " .. t8.hudText()
		local monster = v555

		if monster then
			local v562 = v44(v555.Name)

			monster = v562 .. " " .. math.floor((v556 or 0) + 0.5) .. "m"
		end

		monster = monster or "None"

		local t55 = {
			v558,
			v559,
			v560,
			"Monster: " .. monster
		}
		local note = t8.note or t17.note

		if note then
			table.insert(t55, "Now: " .. note)
		end

		t54.body.Text = table.concat(t55, "\n")
	end
	t54.sync = function(p126)
		if p126 then
			t54.build()
			v36("Overlay", 0.5, t54.step)
		else
			v38("Overlay")
			t54.remove()
		end
	end

	local function v564()
		if not t2.alive then
			return
		end

		t2.alive = false
		table.clear(t5)
		t17.stopMouse()
		t3.aimbot = false
		t3.triggerbot = false
		t3.aimCircle = false
		t3.aimMark = false
		pcall(t16.sync)
		pcall(t54.remove)
		pcall(t15.apply)
		t3.noRecoil = false
		pcall(t23.apply)
		t3.spawnAlerts = false
		pcall(t26.sync)
		t3.fovOn = false
		pcall(t22.fov)
		t3.noScares = false
		pcall(t22.scares)
		pcall(t22.nightVision, false)
		pcall(t20.clear)
		t3.tracers = false
		pcall(t28.sync)
		pcall(v442, false)
		pcall(v451, false)
		pcall(t42.apply, false)
		pcall(t7.remove)

		if t8.busy then
			pcall(t12.rmouse, false)
		end

		if t2.fpsSet then
			v471(0)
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
		v27.NEOX_OBH_Unload = nil
	end

	v517 = lib:CreateWindow({
		Title = "NEOX HUB",
		Subtitle = "One Block Horrors But Gun",
		Keybind = "RightControl",
		Size = UDim2.fromOffset(720, 480),
		ResetOnUnload = true,
		ErrorNotifications = false,
		Loading = {
			Title = "NEOX HUB",
			Text = "Loading One Block Horrors But Gun"
		},
		ConfigurationSaving = {
			Enabled = true,
			FolderName = "NEOX HUB",
			FileName = "OneBlockHorrors",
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
	v27.NEOX_OBH_Unload = function()
		v564()
		pcall(function()
			lib:Destroy()
		end)
	end
	pcall(function()
		lib:OnUnload(v564)
	end)
	pcall(function()
		v517:HeaderButton({
			Icon = "discord",
			Tooltip = "Copy Discord invite",
			Callback = function()
				lib:Copy("https://neoxsoftworks.eu/discord")
			end
		})
	end)

	local t56 = {
		"1",
		"2",
		"3",
		"4",
		"5",
		"6",
		"7",
		"8",
		"9"
	}

	v518 = function(p127, p128)
		local ok, result = pcall(p128)

		if not ok then
			v39("NEOX HUB", p127 .. " failed to load: " .. tostring(result), "Error")
		end
	end

	local function v570()
		if v31("autoMine") or v31("autoSwitch") then
			t11.find()
		end
	end
	local function v571(p129)
		p129:Section("Overview")

		local v572 = v475
		local status = v513(p129, "Status", "Checking...")
		local t57 = {
			label = "Health",
			fn = t8.hudText
		}

		v572(status, {
			{
				label = "Game Access",
				fn = function()
					if t11.host and t11.cacheAt == nil then
						return "Connecting to the game..."
					end

					if not t11.host or t11.responding() then
						return t11.status
					end

					return "Game controls not responding"
				end
			},
			{
				label = "Blocks Broken",
				fn = function()
					local v575 = t25.breaks()

					t25.start = t25.start or v575

					return v575 .. " (+" .. v575 - t25.start .. " this session)"
				end
			},
			{
				label = "Phase",
				fn = function()
					local v576, v577, v578 = t25.phase(t25.breaks())

					if v577 then
						return v576 .. "  |  " .. v577 .. " in " .. math.max(v578 - t25.breaks(), 0) .. " blocks"
					end

					return v576
				end
			},
			t57,
			{
				label = "Mining With",
				fn = function()
					return t9.label(t9.mine())
				end
			},
			{
				label = "Gun",
				fn = function()
					return t9.label(t9.gun())
				end
			},
			{
				label = "Speed",
				fn = function()
					local v579 = t25.breaks()
					local v580 = math.max((os.clock() - t2.startClock) / 3600, 0.00027777777777777778)

					return math.floor((v579 - (t25.start or v579)) / v580 + 0.5) .. " blocks per hour"
				end
			},
			{
				label = "Nearest Monster",
				fn = function()
					local v581, v582 = t14.nearestHostile(200)
					local v583 = v581

					if v583 then
						local v584 = v44(v581.Name)
						local floor = math.floor
						local v586 = v582

						v583 = v584 .. " (" .. floor((v586 or 0) + 0.5) .. " blocks)"
					end

					return v583 or "None"
				end
			},
			{
				label = "Now",
				fn = function()
					if not v31("autoMine") then
						if not v31("autoSwitch") then
							return false
						end
					end

					return t17.note or "Starting..."
				end
			}
		}, 0.5)
		p129:Section("Auto Mine")
		t51.autoMine = v498(p129, "Auto Mine One Block", "AutoMine", function(p130)
			t3.autoMine = p130
			v570()

			if not p130 then
				t17.stopMouse()
			end
		end)
		p129:Dropdown({
			Title = "Mining Hotbar Slot",
			Values = t56,
			Flag = "MineSlot",
			Callback = v496("mineSlot")
		})
		p129:Section("Defend While Mining")
		t51.autoSwitch = v498(p129, "Switch To Gun When Monsters Come", "AutoSwitch", function(p131)
			t3.autoSwitch = p131
			v570()
		end)
		p129:Dropdown({
			Title = "Gun Hotbar Slot",
			Values = t56,
			Flag = "GunSlot",
			Callback = v496("gunSlot")
		})
		v504(p129, "Switch Range (Blocks)", "SwitchRange", 5, 60, 25, 1, v496("switchRange"))
		p129:Section("Safety")
		v498(p129, "Pause Mining When Monster Close", "SafeMine", v496("safeMine"))
		v504(p129, "Pause Range (Blocks)", "SafeRange", 3, 30, 8, 1, v496("safeRange"))
		p129:Section("Progress")
		v498(p129, "New Phase Alerts", "PhaseAlerts", v496("phaseAlerts"))
		p129:Section("Goal")
		v498(p129, "Stop Mining At Goal", "GoalOn", function(p132)
			t3.goalOn = p132
			t53.done = false

			if p132 then
				v36("Goal", 1, t53.step)
			else
				v38("Goal")
			end
		end)
		v504(p129, "Goal (Blocks This Session)", "GoalBlocks", 10, 3000, 100, 10, function(p133)
			t3.goalBlocks = p133
			t53.done = false
		end)
		p129:Dropdown({
			Title = "Or Stop At Phase",
			Values = {
				"Forest",
				"Stone",
				"Coal and Copper",
				"Iron and Gold",
				"Deep Dark",
				"Deep Riches",
				"Nether",
				"Fortress",
				"The End"
			},
			Flag = "GoalPhase",
			Callback = function(p134)
				if type(p134) == "table" then
					p134 = p134[1]
				end

				t3.goalPhase = p134
				t53.done = false
			end
		})
		p129:Section("Info")
		v513(p129, "How It Works", "Stand on your block and turn on Auto Mine. It aims at your block and keeps mining it. Leave the hotbar slots empty and it finds your best pickaxe and your gun by itself, or pick them yourself. Turn on Switch To Gun and Mob Aimbot too, and it swaps to your gun when a monster gets close, kills it, then goes back to mining. Close the menu while it mines.")
	end
	local function v587(p135)
		p135:Section("Overview")
		v475(v513(p135, "Combat Status", "Checking..."), {
			{
				label = "Game Access",
				fn = function()
					if t11.host and t11.cacheAt == nil then
						return "Connecting to the game..."
					end

					if t11.host then
						if not t11.responding() then
							return "Game controls not responding"
						end
					end

					return t11.status
				end
			},
			{
				label = "Aim",
				fn = function()
					local v588 = v31("aimbot") and "Aimbot"

					v588 = v588 or v31("triggerbot") and "Triggerbot" or nil

					if v588 then
						return v588 .. (#t11.assists > 0 and " On" or " (Waiting for the game)") .. (v31("aimHead") and "  |  Head" or "")
					end

					return "Off"
				end
			},
			{
				label = "Closest Monster",
				fn = function()
					local v589, v590 = t14.nearestHostile(v43(t3.aimRange, 60))
					local v591 = v589

					if v591 then
						local v592 = v44(v589.Name)
						local floor = math.floor
						local v594 = v590

						v591 = v592 .. " (" .. floor((v594 or 0) + 0.5) .. " blocks)"
					end

					return v591 or "None in range"
				end
			},
			{
				label = "Ammo",
				fn = function()
					local v595, v596, v597 = t27.info()

					if not v595 then
						return "No gun in hand"
					end

					local v598 = v596 and " / " .. tostring(v596)

					return v595 .. (v598 or "") .. (v597 and "  (Reloading)" or "")
				end
			}
		}, 0.5)
		p135:Section("Gun")

		local function v599()
			t11.find()

			if v31("aimbot") then
				v36("Aim", 0.25, t15.apply)
			elseif v31("triggerbot") then
				v36("Aim", 0.25, t15.apply)
				t15.apply()

				return
			else
				v38("Aim")
			end

			t15.apply()
		end

		t51.aimbot = v498(p135, "Mob Aimbot And Auto Shoot", "Aimbot", function(p136)
			t3.aimbot = p136
			v599()
		end)
		t51.triggerbot = v498(p135, "Triggerbot", "Triggerbot", function(p137)
			t3.triggerbot = p137
			v599()
		end)
		v498(p135, "Aim For Head", "AimHead", function(p138)
			t3.aimHead = p138
			t15.apply()
		end)
		v502(p135, "No Recoil", "NoRecoil", 2, t23.apply, function(p139)
			t3.noRecoil = p139
			t11.find()

			if not p139 then
				t23.apply()
			end
		end)
		t51.autoReload = v502(p135, "Auto Reload", "AutoReload", 0.2, t27.step, function(p140)
			t3.reloadOn = p140
			t11.find()
		end)
		v504(p135, "Reload When Ammo Is At", "ReloadAt", 0, 10, 0, 1, v496("reloadAt"))
		v504(p135, "Aim Range (Blocks)", "AimRange", 10, 200, 60, 5, v496("aimRange"))
		v504(p135, "Aim Snap Speed", "AimSnap", 5, 100, 30, 1, v496("aimSnap"))
		v504(p135, "Aim FOV (Degrees)", "AimFov", 5, 180, 180, 5, v496("aimFov"))
		p135:Section("Aim Visuals")
		v498(p135, "Show Aim Circle", "AimCircle", function(p141)
			t3.aimCircle = p141
			t16.sync()

			if p141 and not t16.circle then
				v39("Combat", "Your executor does not support the aim circle.", "Warning")
			end
		end)
		v498(p135, "Highlight Aim Target", "AimMark", function(p142)
			t3.aimMark = p142
			t16.sync()
		end)
		p135:Section("Info")
		v513(p135, "How It Works", "Hold a gun and turn on Mob Aimbot. It turns your aim onto the closest monster inside your Aim FOV and shoots on its own. Triggerbot does not move your aim, it only shoots the moment your crosshair is on a monster. Aim For Head goes for headshots. Both only target monsters, never players or animals. Auto Reload reloads for you as soon as your magazine runs low.")
	end

	v519 = function(p143)
		p143:Section("ESP")
		v498(p143, "Monster ESP", "MobEsp", function(p144)
			t3.mobEsp = p144
			t20.sync()
		end)
		v498(p143, "Player ESP", "PlayerEsp", function(p145)
			t3.playerEsp = p145
			t20.sync()
		end)
		v498(p143, "Monster Tracers", "Tracers", function(p146)
			t3.tracers = p146
			t28.sync()
		end)
		v504(p143, "ESP Range (Blocks)", "EspRange", 20, 500, 300, 10, v496("espRange"))
		p143:Section("Horror")
		v498(p143, "Free Night Vision", "NightVision", function(p147)
			t3.nightVision = p147
			t22.nightVision(p147)
		end)
		v502(p143, "No Jumpscares", "NoScares", 0.2, t22.scares, function(p148)
			t3.noScares = p148

			if not p148 then
				t22.scares()
			end
		end)
		p143:Section("Screen")
		v498(p143, "On-Screen Info", "Overlay", function(p149)
			t3.overlay = p149
			t54.sync(p149)
		end)
		p143:Section("World")
		v498(p143, "Full Bright", "FullBright", function(p150)
			t3.fullBright = p150
			v442(p150)
		end)
		p143:Section("Camera")
		v498(p143, "Custom FOV", "FovOn", function(p151)
			t3.fovOn = p151
			t11.find()

			if p151 then
				v36("Fov", 0.5, t22.fov)
			else
				v38("Fov")
				t22.fov()
			end
		end)
		v504(p143, "FOV", "FovValue", 30, 120, 90, 1, v496("fov"))
	end

	local function v600(p152)
		p152:Section("Protection")
		v498(p152, "Anti AFK", "AntiAfk", v496("antiAfk"))
		v498(p152, "Auto Reconnect On Kick", "AutoReconnect", v496("autoReconnect"))
	end

	v520 = function(p153)
		p153:Section("Performance")
		v498(p153, "FPS Cap", "FpsCapOn", function(p154)
			t3.fpsCapOn = p154

			local v601 = v471(p154 and (tonumber(t3.fps) or 240) or 0)

			t2.fpsSet = v601 and p154 or t2.fpsSet

			if p154 and not v601 then
				v39("Performance", "Your executor does not support FPS cap.", "Warning")
			end
		end)
		v504(p153, "Max FPS", "FpsValue", 15, 360, 240, 1, function(p155)
			t3.fps = p155

			if t3.fpsCapOn then
				v471(p155)
			end
		end)
		v498(p153, "No Rendering", "NoRender", function(p156)
			RunService:Set3dRenderingEnabled(not p156)
		end)
		v498(p153, "Hide Particles", "NoParticles", function(p157)
			t3.noParticles = p157
			v451(p157)
		end)
		v498(p153, "Low Graphics", "LowGraphics", function(p158)
			t3.lowGraphics = p158
			t42.apply(p158)
		end)
	end

	local function v602(p159)
		p159:Section("Discord Webhook")
		p159:Input({
			Title = "Webhook Link",
			Placeholder = "https://discord.com/api/webhooks/...",
			Flag = "WebhookUrl",
			Callback = function(p160)
				t3.webhook = tostring(p160 or "")
			end
		})
		v508(p159, "Send Test Message", function()
			local v603, v604 = t30.send("NEOX HUB Connected", t30.progressText())

			v39("Webhook", v603 and "Test message sent." or v604, v603 and "Success" or "Warning")
		end)
		p159:Section("Send Me A Message When")
		v498(p159, "I Reach A New Phase", "HookPhase", v496("hookPhase"))
		v498(p159, "I Die", "HookDeath", v496("hookDeath"))
		v498(p159, "My Health Gets Low", "HookLowHp", v496("hookLowHp"))
		v498(p159, "Progress Report", "HookReport", function(p161)
			t3.hookReport = p161
			t44.lastReport = os.clock()
		end)
		v504(p159, "Report Every (Minutes)", "HookEvery", 5, 120, 30, 5, v496("hookEvery"))
	end
	local function v605()
		if v31("autoEat") then
			t11.find()
			v36("Eat", 0.5, t8.step)
		elseif v31("autoHeal") then
			t11.find()
			v36("Eat", 0.5, t8.step)

			return
		else
			v38("Eat")
		end
	end
	local function v606(p162)
		p162:Section("Overview")
		v475(v513(p162, "Survival Status", "Checking..."), {
			{
				label = "You",
				fn = t8.hudText
			},
			{
				label = "Food In Hotbar",
				fn = function()
					return t8.total(t8.FOODS)
				end
			},
			{
				label = "Golden Apples In Hotbar",
				fn = function()
					return t8.total(t8.HEAL)
				end
			},
			{
				label = "Times Eaten",
				fn = function()
					return t8.eaten
				end
			},
			{
				label = "Deaths",
				fn = function()
					return t2.stats.deaths
				end
			},
			{
				label = "Teammates Revived",
				fn = function()
					return t46.count
				end
			},
			{
				label = "Now",
				fn = function()
					return t8.note or "Idle"
				end
			}
		}, 0.5)
		p162:Section("Auto Eat")
		t51.autoEat = v498(p162, "Auto Eat", "AutoEat", function(p163)
			t3.autoEat = p163
			v605()
		end)
		v504(p162, "Eat When Food Is At", "EatAt", 1, 19, 14, 1, v496("eatAt"))
		p162:Section("Auto Heal")
		v498(p162, "Auto Golden Apple", "AutoHeal", function(p164)
			t3.autoHeal = p164
			v605()
		end)
		v504(p162, "Eat When Health Is At", "HealAt", 1, 19, 8, 1, v496("healAt"))
		p162:Section("Respawn And Revive")
		t51.autoRespawn = v502(p162, "Auto Respawn", "AutoRespawn", 1, t24.step, function(p165)
			t3.autoRespawn = p165
			t11.find()
		end)
		v502(p162, "Auto Revive Teammates", "AutoRevive", 0.5, t46.step, v496("autoRevive"))
		p162:Section("Health Warning")
		v498(p162, "Low Health Warning", "LowHp", v496("lowHp"))
		v504(p162, "Warn When Health Is At", "LowHpAt", 1, 19, 6, 1, v496("lowHpAt"))
		p162:Section("Info")
		v513(p162, "How It Works", "Keep food or golden apples in your hotbar. Auto Eat picks your best food when you get hungry, eats it, then switches back to what you were holding. Auto Golden Apple does the same when your health drops. Auto Mine pauses while you eat. Auto Revive Teammates revives any teammate you walk up to, which costs 1 golden apple each time.")
	end

	local t58 = {
		last = 0
	}

	t58.step = function()
		if t10.busy or t8.busy or os.clock() - t58.last < v43(t3.craftEvery, 60) then
			return
		end

		local v608 = t10.find(t3.craftItem)

		if not v608 then
			return
		end

		if v608[3] == 3 and t10.where() ~= "Crafting Table" then
			return
		end

		t58.last = os.clock()
		t10.run(v608[1], true, 1)
	end

	local function v609(p166, p167)
		local v610, v611 = t10.run(p166, p167, p167 and 2 or 1)

		if not v610 then
			v39("Crafting", v611, "Warning")
		end
	end
	local function v612(p168)
		p168:Section("Overview")
		v475(v513(p168, "Crafting Status", "Checking..."), {
			{
				label = "Crafting Menu",
				fn = function()
					if not t10.inv or not t10.book then
						return t11.searching and "Connecting..." or "Not found yet"
					end

					local v613 = t10.busy and "Crafting..."

					return v613 or "Ready"
				end
			},
			{
				label = "Open Right Now",
				fn = function()
					return t10.where() or "Nothing"
				end
			},
			{
				label = "Selected",
				fn = function()
					local v614 = t10.find(t3.craftItem)

					if v614 then
						return v614[1] .. (v614[3] == 3 and "  (needs a crafting table)" or "  (works anywhere)")
					end

					return "Nothing yet"
				end
			},
			{
				label = "Last Crafted",
				fn = function()
					return t10.last or "Nothing yet"
				end
			}
		}, 0.5)
		p168:Section("Quick Craft")
		p168:Dropdown({
			Title = "Item To Craft",
			Values = t10.names(),
			Flag = "CraftItem",
			Callback = function(p169)
				if type(p169) == "table" then
					p169 = p169[1]
				end

				t3.craftItem = p169
			end
		})
		v508(p168, "Craft As Many As Possible", function()
			v609(t3.craftItem, true)
		end)
		v508(p168, "Craft One", function()
			v609(t3.craftItem, false)
		end)
		p168:Section("One Click Basics")

		for _, v in ipairs({
			"Planks",
			"Sticks",
			"Torches",
			"Crafting Table"
		}) do
			v508(p168, "Craft " .. v, function()
				v609(v, true)
			end)
		end

		p168:Section("Auto Craft")
		v502(p168, "Auto Craft Selected Item", "AutoCraft", 1, t58.step, function(p170)
			t3.autoCraft = p170
			t58.last = 0
			t11.find()
		end)
		v504(p168, "Craft Every (Seconds)", "CraftEvery", 10, 300, 60, 5, v496("craftEvery"))
		p168:Section("Info")
		v513(p168, "How It Works", "Small recipes like planks, sticks, torches and the crafting table work anywhere: it opens your inventory, crafts, and closes it again. Bigger recipes like pickaxes, armor and golden apples need a crafting table, so open one first and then press Craft. Auto Mine pauses while it crafts.")
	end
	local function v617(p171)
		p171:Section("This Session")
		v495(v513(p171, "Session", "Checking..."), t33.session, 1)
		v508(p171, "Reset Session Stats", function()
			t33.reset()
			v39("Stats", "Session stats reset.", "Success")
		end)
		p171:Section("Phases Reached")
		v495(v513(p171, "Phase Times", "Checking..."), t33.phases, 2)
		p171:Section("Server Leaderboard")
		v495(v513(p171, "Most Blocks Broken", "Checking..."), t33.leaderboard, 3)
	end
	local function v618(p172)
		p172:Section("Around You")
		v495(v513(p172, "Nearby Monsters", "Checking..."), t33.monsters, 0.5)
		p172:Section("Seen This Session")
		v495(v513(p172, "Monster Count", "Checking..."), t33.seen, 2)
		p172:Section("Spawn Alerts")
		v498(p172, "Monster Spawn Alerts", "SpawnAlerts", function(p173)
			t3.spawnAlerts = p173
			t26.sync()
		end)
		v498(p172, "Alert Sound", "AlertSound", v496("alertSound"))
		v504(p172, "Alert Range (Blocks)", "AlertRange", 10, 150, 40, 5, v496("alertRange"))
	end
	local function v619(p174)
		p174:Section("Overview")
		v495(v513(p174, "Server Info", "Checking..."), t33.server, 1)
		p174:Section("Server")
		v502(p174, "Auto Hop When Ping Is High", "PingHop", 2, t52.step, function(p175)
			t3.pingHop = p175
			t52.since = nil
		end)
		v504(p174, "Max Ping (ms)", "HopPing", 150, 1500, 400, 50, v496("hopPing"))
		v508(p174, "Rejoin", v470)
		v508(p174, "Server Hop", function()
			if not v462(false) then
				v39("Server", "No other server found.", "Warning")
			end
		end)
		v508(p174, "Join Smallest Server", function()
			if not v462(true) then
				v39("Server", "No other server found.", "Warning")
			end
		end)
		p174:Section("Utility")
		v508(p174, "Copy Job Id", function()
			lib:Copy(game.JobId)
		end)
	end
	local function v620(p176, p177, p178, p179)
		return p176:Tab({
			Title = p177,
			Icon = p178,
			Build = function(p180)
				v518(p177, function()
					p179(p180)
				end)
			end
		})
	end

	local v621 = v517:TabSection({
		Title = "Main"
	})

	v620(v621, "Farm", "pickaxe", v571)
	v620(v621, "Combat", "crosshair", v587)
	v620(v621, "Survival", "heart", v606)
	v620(v621, "Crafting", "hammer", v612)
	v620(v621, "Monsters", "skull", v618)
	v620(v621, "Stats", "trophy", v617)

	local v622 = v517:TabSection({
		Title = "Utility"
	})

	v620(v622, "Visuals", "eye", v519)
	v620(v622, "Player", "user", v600)
	v620(v622, "Performance", "gauge", v520)
	v620(v622, "Webhook", "bell", v602)
	v620(v622, "Server", "server", v619)
end

v518("Settings", function()
	local v623 = v517:SettingsTab({
		Server = false
	})

	v623:Section("Keybinds")

	local function v624(p181, p182, p183)
		v623:Keybind({
			Title = p181,
			Flag = p182,
			Callback = function()
				if not t51[p183] then
					pcall(function()
						v517:BuildAllTabs()
					end)
				end

				local v625 = t51[p183]

				if v625 then
					v625:Set(not v625.Value)
				end
			end
		})
	end

	v624("Auto Mine Key", "AutoMineKey", "autoMine")
	v624("Switch To Gun Key", "AutoSwitchKey", "autoSwitch")
	v624("Mob Aimbot Key", "AimbotKey", "aimbot")
	v624("Triggerbot Key", "TriggerbotKey", "triggerbot")
	v624("Auto Reload Key", "AutoReloadKey", "autoReload")
	v624("Auto Eat Key", "AutoEatKey", "autoEat")
end)

do
	v34(RunService.Heartbeat, function(p184)
		t17.step(p184)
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

do
	pcall(function()
		v34(GuiService.ErrorMessageChanged, function()
			if t3.autoReconnect then
				task.delay(4, v470)
			end
		end)
	end)
end

task.delay(2, t11.find)
v36("Watch", 1, t44.step)
v36("Warn", 0.5, t45.step)