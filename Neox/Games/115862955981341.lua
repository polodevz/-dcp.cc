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

if type(v18.NEOX_R51_Unload) == "function" then
	pcall(v18.NEOX_R51_Unload)
end

local function v19()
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
	usedPrompts = {},
	busyUntil = 0,
	stepTries = {},
	cash0 = nil,
	scrap0 = nil,
	stats = {
		loot = 0,
		cash = 0,
		scrap = 0,
		junk = 0,
		safes = 0,
		sold = 0,
		soldCash = 0,
		bought = 0,
		upgrades = 0,
		repairs = 0,
		heals = 0,
		getups = 0,
		revives = 0,
		teleports = 0,
		cans = 0,
		pumps = 0,
		kits = 0,
		seats = 0,
		stops = 0,
		guns = 0,
		siphons = 0,
		escapes = 0,
		drinks = 0,
		throws = 0,
		chips = 0,
		runs = 0,
		claims = 0,
		bodies = 0
	}
}
local t3 = {
	autoLoot = false,
	lootTypes = {},
	lootRange = 150,
	lootStopped = false,
	lootReturn = false,
	autoJunk = false,
	junkRange = 120,
	autoSafes = false,
	autoSellOpen = false,
	autoShop = false,
	shopItems = {},
	shopAmount = 1,
	autoDrive = false,
	driveSpeed = 70,
	driveBoost = false,
	boostAbove = 50,
	driveFork = nil,
	driveStopLoot = false,
	stopRange = 120,
	driveStopPump = false,
	autoGasCan = false,
	grabGasCans = false,
	refuelAt = 60,
	autoPump = false,
	autoSiphon = false,
	autoKit = false,
	autoEscape = false,
	autoEnergy = false,
	energyRange = 80,
	autoThrow = false,
	throwRange = 60,
	autoChip = false,
	kitAt = 60,
	infStamina = false,
	autoShoot = false,
	espPumps = false,
	espGas = false,
	espGuns = false,
	autoGuns = false,
	killAura = false,
	auraRange = 250,
	autoEquip = false,
	saveAmmo = false,
	saveAmmoBoss = false,
	targetPriority = "Closest",
	jumpOn = false,
	jumpPower = 70,
	hipOn = false,
	hipHeight = 4,
	thirdPerson = false,
	thirdLock = false,
	camDist = 12,
	shoulder = 2,
	shoulderUp = 1,
	crosshair = false,
	crossStyle = "Classic",
	crossSize = 8,
	crossGap = 4,
	crossThick = 2,
	crossRot = 0,
	crossAlpha = 0,
	crossDot = false,
	crossOutline = false,
	crossFeedback = false,
	highlightTarget = false,
	aimRing = false,
	ringStyle = "Solid",
	ringThick = 2,
	ringAlpha = 30,
	ringFill = false,
	ringFillAlpha = 85,
	ringSpin = false,
	hunt = false,
	huntStopped = false,
	huntRange = 150,
	huntHeight = 10,
	huntDist = 8,
	bandageFirst = false,
	espMaxDist = 0,
	espMax = 0,
	espHealthBar = false,
	espNoOutline = false,
	espArrows = false,
	driveGuns = false,
	fleeBoost = false,
	driveFight = false,
	fightRange = 70,
	driveStopTrader = false,
	stayOnRv = false,
	closeSell = false,
	closeShop = false,
	upgradeCats = {},
	upgradeNames = {},
	upgradeKeep = 0,
	autoRepair = false,
	autoUpgrade = false,
	autoRevive = false,
	autoHeal = false,
	healAt = 45,
	autoGetUp = false,
	autoSkipIntro = false,
	instantPrompts = false,
	silentAim = false,
	aimPart = "Head",
	aimFov = 25,
	aimDist = 600,
	aimWalls = false,
	aimAssist = false,
	aimPower = 6,
	longRange = false,
	espEnemies = false,
	espBosses = false,
	espLoot = false,
	espJunk = false,
	espSafes = false,
	espPlayers = false,
	espRV = false,
	espDistance = false,
	espHealth = false,
	espSize = 13,
	enemyAlert = false,
	enemyAlertDist = 60,
	speedOn = false,
	speed = 24,
	infJump = false,
	noclip = false,
	fly = false,
	flySpeed = 60,
	clickTp = false,
	fullBright = false,
	noFog = false,
	noDust = false,
	fovOn = false,
	fov = 15,
	overlay = false,
	noParticles = false,
	lowGraphics = false,
	bgNoRender = false,
	webhook = "",
	hookSell = false,
	hookSafe = false,
	hookUpgrade = false,
	hookDown = false,
	hookReport = false,
	hookEvery = 30,
	pingHop = false,
	hopPing = 400,
	burnBelow = 90,
	autoBodies = false,
	fullFarm = false,
	farmResume = false,
	farmCrew = nil,
	farmHop = false,
	farmStopAt = 0,
	hookRun = false,
	autoClaim = false,
	autoStreak = false,
	autoOrders = false,
	autoAdvent = false,
	autoWheel = false,
	wheelFlakes = false,
	keepFlakes = 0,
	crewSize = 4,
	endingGoal = nil,
	endingClass = false,
	autoGoals = false,
	autoKeypads = false,
	autoRescue = false,
	noSpread = false,
	noRecoil = false,
	fastFire = false,
	fireRate = 2,
	fastReload = false,
	infAmmo = false,
	autoCarnival = false,
	espSurvivors = false,
	espKeypads = false,
	aimWeak = false,
	espWeak = false,
	autoClass = false,
	classPick = nil,
	showerAlert = false,
	hookRewards = false,
	hookShower = false,
	antiAfk = false,
	autoReconnect = false,
	fpsCapOn = false,
	fps = 240
}
local t4 = {
	note = "Idle",
	got = 0,
	codes = 0,
	spins = 0,
	orders = 0,
	advent = 0,
	alerted = {}
}
local t5 = {}
local t6 = {
	note = "Idle",
	done = 0
}
local t8 = {}

local function v35(p1)
	return t3[p1] == true or t3.fullFarm == true and t8[p1] == true
end

local t9 = {}
local t10 = {}

local function v38(p2, p3)
	local connection = p2:Connect(function(...)
		pcall(p3, ...)
	end)

	table.insert(t9, connection)

	return connection
end
local function v40(p4, p5, p6)
	if t10[p4] then
		return
	end

	local t11 = {}

	t10[p4] = t11
	task.spawn(function()
		while t2.alive and t10[p4] == t11 do
			pcall(p6)

			if t10[p4] ~= t11 then
				break
			end

			task.wait(p5 and p5 > 0 and p5 or nil)
		end
	end)
end
local function v42(p7)
	t10[p7] = nil
end
local function v43(p8, p9, p10)
	pcall(function()
		local v44 = v27
		local Notify = v27.Notify
		local v46 = p8
		local v47 = p9

		Notify(v44, v46, v47, p10 or "Info", 4)
	end)
end
local function v48(p11, p12)
	local v49 = t2.tried[p11]

	if v49 then
		if os.clock() < v49 then
			return true
		end
	end

	if p12 then
		t2.tried[p11] = os.clock() + p12
	end

	return false
end
local function v50(p13, p14, p15)
	local now = os.clock()
	local v52 = t2.stepTries[p13]

	if not v52 or p15 and p15 < now - v52.at then
		v52 = {
			n = 0,
			at = now
		}
		t2.stepTries[p13] = v52
	end

	if p14 <= v52.n then
		return false
	end

	v52.n += 1

	return true
end
local function v53(p16, p17, p18)
	local v54 = t2.stepTries[p16]

	return not v54 or v54.n < p17 or p18 ~= nil and os.clock() - v54.at > p18
end
local function v55(p19)
	return LocalPlayer:GetAttribute(p19)
end
local function v56(p20, p21)
	return tonumber(p20) or p21 or 0
end
local function v57(p22)
	local v58 = math.max(math.floor(p22), 0)
	local v59 = v58 // 3600
	local v60 = v58 % 3600 // 60
	local v61 = v58 % 60

	if v59 > 0 then
		return string.format("%dh %02dm", v59, v60)
	end

	return string.format("%dm %02ds", v60, v61)
end
local function v62()
	local Character = LocalPlayer.Character

	return Character and Character:FindFirstChild("HumanoidRootPart")
end
local function v64()
	return LocalPlayer.Character
end
local function v65()
	local v66 = v64()

	return v66 and v66:FindFirstChildOfClass("Humanoid")
end
local function v67(p23)
	return Vector3.new(p23.X, 0, p23.Z)
end

local t12

t12 = {
	saved = nil,
	apply = function(p24)
		if not p24 or t12.saved then
			if not p24 and t12.saved then
				local saved = t12.saved

				t12.saved = nil
				Lighting.GlobalShadows = saved.shadows
				pcall(function()
					if saved.quality then
						settings().Rendering.QualityLevel = saved.quality
					end
				end)
			end
		else
			t12.saved = {
				shadows = Lighting.GlobalShadows
			}
			pcall(function()
				t12.saved.quality = settings().Rendering.QualityLevel
				settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
			end)
			Lighting.GlobalShadows = false
		end
	end
}

local t13

do
	local t14 = {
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

	t13 = {
		groups = {},
		saved = {},
		refs = {},
		kind = function(p25)
			if p25:IsA("BasePart") then
				return "part"
			end

			if p25:IsA("Decal") then
				return "decal"
			end

			for _, v in ipairs(t14) do
				if p25:IsA(v) then
					return "fx"
				end
			end

			return nil
		end,
		apply = function(p26, p27)
			pcall(function()
				if p27 ~= "part" then
					if p27 ~= "decal" then
						if p26.Enabled then
							p26.Enabled = false
						end
					elseif p26.Transparency ~= 1 then
						p26.Transparency = 1
					end
				elseif p26.LocalTransparencyModifier ~= 1 then
					p26.LocalTransparencyModifier = 1
				end
			end)
		end,
		group = function(p28)
			local v74 = t13.groups[p28]

			if not v74 then
				v74 = {
					mine = {},
					conns = {},
					roots = {},
					on = false
				}
				t13.groups[p28] = v74
			end

			return v74
		end
	}
end

do
	t13.one = function(p29, p30)
		if p29.mine[p30] then
			return
		end

		local v75 = t13.kind(p30)

		if not v75 then
			return
		end

		p29.mine[p30] = true

		local v76 = t13.refs[p30] or 0

		if v76 == 0 then
			local ok, result = pcall(function()
				if v75 == "part" then
					return p30.LocalTransparencyModifier
				end

				if v75 == "decal" then
					return p30.Transparency
				end

				return p30.Enabled
			end)

			t13.saved[p30] = {
				kind = v75,
				value = ok and result or nil
			}
		end

		t13.refs[p30] = v76 + 1
		t13.apply(p30, v75)
	end
end

t13.root = function(p31, p32)
	if not p31.on or p31.roots[p32] then
		return
	end

	p31.roots[p32] = true
	t13.one(p31, p32)

	local n1 = 0

	for _, descendant in ipairs(p32:GetDescendants()) do
		if not p31.on then
			return
		end

		t13.one(p31, descendant)
		n1 += 1

		if n1 % 600 == 0 then
			task.wait()
		end
	end

	table.insert(p31.conns, p32.DescendantAdded:Connect(function(descendant)
		if p31.on and p31.roots[p32] then
			task.defer(t13.one, p31, descendant)
		end
	end))
end

do
	t13.folder = function(p33, p34, p35)
		if not p34 then
			return
		end

		for _, child in ipairs(p34:GetChildren()) do
			if p35(child) then
				task.spawn(t13.root, p33, child)
			end
		end

		table.insert(p33.conns, p34.ChildAdded:Connect(function(child)
			task.wait(0.1)

			if p33.on then
				if p35(child) then
					t13.root(p33, child)
				end
			end
		end))
	end
end

t13.restore = function(p36)
	p36.on = false

	for _, conn in ipairs(p36.conns) do
		pcall(function()
			conn:Disconnect()
		end)
	end

	table.clear(p36.conns)

	for k in pairs(p36.mine) do
		local v87 = (t13.refs[k] or 1) - 1

		if v87 <= 0 then
			t13.refs[k] = nil

			local v88 = t13.saved[k]

			t13.saved[k] = nil

			if v88 and v88.value ~= nil then
				pcall(function()
					if v88.kind == "part" then
						k.LocalTransparencyModifier = v88.value
					elseif v88.kind == "decal" then
						k.Transparency = v88.value
					else
						k.Enabled = v88.value
					end
				end)
			end
		else
			t13.refs[k] = v87
		end
	end

	table.clear(p36.mine)
	table.clear(p36.roots)
end
t13.sweep = function()
	local n2 = 0

	for k, v in pairs(t13.saved) do
		if k.Parent == nil then
			t13.saved[k] = nil
			t13.refs[k] = nil

			for _, group in pairs(t13.groups) do
				group.mine[k] = nil
			end
		else
			t13.apply(k, v.kind)
		end

		n2 += 1

		if n2 % 1500 == 0 then
			task.wait()
		end
	end
end
t13.players = function(p37)
	local players = t13.group("players")

	if not p37 then
		t13.restore(players)

		return
	end

	if players.on then
		return
	end

	players.on = true

	local function v95(player)
		if player == LocalPlayer then
			return
		end

		if player.Character then
			task.spawn(t13.root, players, player.Character)
		end

		table.insert(players.conns, player.CharacterAdded:Connect(function(character)
			if players.on then
				task.spawn(t13.root, players, character)
			end
		end))
	end

	for _, player in ipairs(Players:GetPlayers()) do
		v95(player)
	end

	table.insert(players.conns, Players.PlayerAdded:Connect(v95))
end
t13.named = function(p38, p39, p40)
	local v98 = t13.group(p38)

	if not p40 then
		t13.restore(v98)

		return
	end

	if v98.on then
		return
	end

	v98.on = true

	for _, v in ipairs(p39) do
		local workspace_ = workspace

		for match in string.gmatch(v, "[^%.]+") do
			workspace_ = workspace_ and workspace_:FindFirstChild(match)
		end

		if workspace_ then
			task.spawn(t13.root, v98, workspace_)
		end
	end
end
t13.active = function()
	for _, group in pairs(t13.groups) do
		if group.on then
			return true
		end
	end

	return false
end
t13.clear = function()
	for _, group in pairs(t13.groups) do
		t13.restore(group)
	end
end

local function v107(p41)
	if p41 then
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
end

local v111, v112

do
	local function v113(p42)
		local v114 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p42)
		local ok, result = pcall(function()
			return game:HttpGet(v114)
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
	local function v119(p43)
		pcall(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, p43, LocalPlayer)
		end)
	end

	v111 = function(p44)
		local t15 = {}
		local v121 = v113
		local v122 = p44 and "Asc" or "Desc"

		for _, v in ipairs(v121(v122)) do
			if v.id ~= game.JobId then
				if (v.playing or 0) < (v.maxPlayers or 0) then
					if p44 then
						if not ((v.playing or 0) > 0) then
							continue
						end
					end

					table.insert(t15, v)
				end
			end
		end

		if #t15 == 0 then
			return false
		end

		v119(p44 and t15[1].id or t15[math.random(1, #t15)].id)

		return true
	end
	v112 = function()
		if #Players:GetPlayers() <= 1 then
			pcall(function()
				TeleportService:Teleport(game.PlaceId, LocalPlayer)
			end)
		else
			v119(game.JobId)
		end
	end
end

local function v125(p45)
	if type(setfpscap) ~= "function" then
		return false
	end

	pcall(setfpscap, p45)

	return true
end

local v126

do
	local function v127(p46, p47)
		pcall(function()
			p46:Set(p47)
		end)
		pcall(function()
			local value = rawget(p46, "_frame")
			local Content = value and value:FindFirstChild("Content", true)

			if Content and Content:IsA("TextLabel") and Content.Text ~= p47 then
				Content.Text = p47
			end
		end)
	end

	v126 = function(p48, p49, p50)
		local v130 = p50 or 0.5

		for _, v in ipairs(p49) do
			v.value = nil
			v.busy = false
			v.startedAt = 0
		end

		local function v133()
			local t16 = {}

			for _, v in ipairs(p49) do
				local value = v.value

				if v.busy and os.clock() - v.startedAt > 4 then
					value = "Not responding"
				end

				if value ~= false then
					table.insert(t16, (v.label and v.label .. ": " or "") .. tostring(value or "Checking..."))
				end
			end

			return table.concat(t16, "\n")
		end
		local function v138(p51)
			if p51.busy then
				if os.clock() - p51.startedAt < 4 then
					return
				end
			end

			local now = os.clock()

			p51.busy = true
			p51.startedAt = now
			task.spawn(function()
				local ok, result = pcall(p51.fn)

				if ok and result == false then
					p51.value = false
				elseif ok then
					local value = result ~= nil and tostring(result)

					p51.value = value or "None"
				else
					p51.value = "Error: " .. tostring(result):gsub("^.-:%d+: ", "")
				end

				p51.busy = false
			end)
		end

		if type(p48) ~= "table" then
			return
		end

		local u143

		local function v144()
			local ok, result = pcall(function()
				local value = rawget(p48, "_frame")

				if typeof(value) ~= "Instance" then
					return true
				end

				local Parent = value

				if not Parent then
					return true
				end

				while true do
					if not Parent:IsA("GuiObject") then
						return true
					end

					if not Parent.Visible then
						break
					end

					Parent = Parent.Parent

					if Parent then
						continue
					end

					return true
				end

				return false
			end)
			local v149 = not ok or result ~= false

			return v149
		end
		local function v150()
			if t2.alive then
				if v144() then
					for _, v in ipairs(p49) do
						v138(v)
					end

					local v153 = v133()

					if v153 ~= u143 then
						u143 = v153
						v127(p48, v153)
					end

					return
				end
			end
		end

		v127(p48, v133())

		local n3 = 0
		local connection

		connection = RunService.Heartbeat:Connect(function()
			if not t2.alive then
				connection:Disconnect()

				return
			end

			if v130 <= os.clock() - n3 then
				n3 = os.clock()
				v150()
			end
		end)
		table.insert(t9, connection)
		task.spawn(function()
			while t2.alive do
				task.wait(v130 * 2)

				if v130 * 2 <= os.clock() - n3 then
					n3 = os.clock()
					v150()
				end
			end
		end)
	end
end

local function v156(p52, p53, p54)
	v126(p52, { {
		fn = p53
	} }, p54)
end
local function v157(p55)
	local function v158(p56)
		if type(p56) == "table" then
			p56 = p56[1]
		end

		t3[p55] = p56
	end

	return v158
end

local t17 = {}

local function v160(p57, p58, p59, p60)
	local v161 = p57:Toggle({
		Title = p58,
		Value = false,
		Flag = p59,
		Callback = function(p61)
			pcall(p60, p61)
		end
	})

	if v161 and p58:sub(1, 5) == "Auto " then
		table.insert(t17, v161)
	end

	return v161
end
local function v162(p62, p63, p64, p65, p66, p67)
	local function v163(p68)
		if p67 then
			pcall(p67, p68)
		end

		if p68 then
			v40(p64, p65, p66)
		else
			v42(p64)
		end
	end

	return v160(p62, p63, p64, v163)
end
local function v164(p69, p70, p71, p72, p73, p74, p75, p76)
	local v165 = p69
	local Slider = p69.Slider
	local t18 = {
		Title = p70,
		Step = p75 or 1,
		Value = {
			Min = p72,
			Max = p73,
			Default = p74
		},
		Flag = p71,
		Callback = function(p77)
			pcall(p76, p77)
		end
	}

	return Slider(v165, t18)
end
local function v168(p78, p79, p80)
	local _

	return p78:Button({
		Title = p79,
		Callback = function()
			task.spawn(pcall, p80)
		end
	})
end
local function v171(p81, p82, p83)
	return p81:Paragraph({
		Title = p82,
		Content = p83
	})
end

local t19 = {}
local t20

t20 = {
	since = nil,
	step = function()
		local n4 = 0

		pcall(function()
			n4 = LocalPlayer:GetNetworkPing() * 1000
		end)

		if v56(t3.hopPing, 400) < n4 then
			t20.since = t20.since or os.clock()

			if os.clock() - t20.since > 20 and not v48("pingHop", 60) then
				v43("Server", "Ping is too high, finding a better server...", "Warning")

				if not v111(false) then
					v43("Server", "No other server found.", "Warning")
				end
			end
		else
			t20.since = nil
		end
	end
}

local t21
local CollectionService = game:GetService("CollectionService")

local function v177(p84)
	if typeof(p84) == "Vector3" then
		return p84
	end

	if typeof(p84) == "CFrame" then
		return p84.Position
	end

	if typeof(p84) ~= "Instance" then
		return nil
	end

	if p84:IsA("BasePart") then
		return p84.Position
	end

	if p84:IsA("Attachment") then
		return p84.WorldPosition
	end

	if p84:IsA("Model") then
		local ok, result = pcall(p84.GetPivot, p84)

		return ok and result.Position or nil
	end

	local BasePart = p84:FindFirstAncestorWhichIsA("BasePart")

	return BasePart and BasePart.Position or nil
end

local obj = setmetatable({}, {
	__mode = "k"
})
local n5 = 0

local function v183(p85)
	local v184 = obj[p85]

	if not v184 then
		n5 += 1
		v184 = tostring(n5)
		obj[p85] = v184
	end

	return v184
end

local t22 = {
	alive = function()
		local v186 = v65()

		return v186 ~= nil and v186.Health > 0 and v62() ~= nil
	end,
	down = function()
		return v55("R51Down") ~= nil
	end
}
local t23

do
	t23 = {
		mods = {},
		root = function()
			return ReplicatedStorage:FindFirstChild("Road51")
		end
	}
end

do
	t23.remote = function(p86)
		local v188 = t23.root()
		local Remotes = v188 and v188:FindFirstChild("Remotes")

		return Remotes and Remotes:FindFirstChild(p86) or nil
	end
end

do
	t23.fire = function(p87, ...)
		local v190 = t23.remote(p87)

		if not v190 then
			return false
		end

		if not v190:IsA("RemoteEvent") then
			if not v190:IsA("UnreliableRemoteEvent") then
				return false
			end
		end

		return pcall(v190.FireServer, v190, ...)
	end
end

t23.invoke = function(p88, p89, ...)
	local v191 = t23.remote(p88)

	if not v191 or not v191:IsA("RemoteFunction") then
		return false, "The game is not ready yet."
	end

	local v192 = table.pack(...)
	local u193

	task.spawn(function()
		u193 = table.pack(pcall(v191.InvokeServer, v191, table.unpack(v192, 1, v192.n)))
	end)

	local now = os.clock()

	while not u193 do
		if os.clock() - now < (p89 or 8) then
			task.wait(0.05)

			continue
		end

		break
	end

	if u193 then
		return table.unpack(u193, 1, u193.n)
	end

	return false, "The server took too long to answer."
end

do
	t23.mod = function(p90)
		local v195 = t23.mods[p90]

		if v195 ~= nil then
			return v195 or nil
		end

		local v196 = t23.root()
		local v197 = v196 and v196:FindFirstChild(p90)

		if not v197 then
			return nil
		end

		local ok, result = pcall(require, v197)

		t23.mods[p90] = ok and type(result) == "table" and result or false

		return t23.mods[p90] or nil
	end
end

do
	t23.shared = function(p91)
		return workspace:GetAttribute(p91 == "cash" and "R51_SharedCash" or "R51_SharedScrap") == true
	end
end

do
	t23.cash = function()
		local R51Cash = v55("R51Cash")
		local v201 = t23.root()

		if (t23.shared("cash") or type(R51Cash) ~= "number") and v201 then
			R51Cash = v201:GetAttribute("Cash")
		end

		return tonumber(R51Cash) or 0
	end
end

do
	t23.scrap = function()
		local R51Scrap = v55("R51Scrap")
		local v203 = t23.root()

		if (t23.shared("scrap") or type(R51Scrap) ~= "number") and v203 then
			R51Scrap = v203:GetAttribute("Scrap")
		end

		return tonumber(R51Scrap) or 0
	end
end

t23.inRun = function()
	return t23.root() ~= nil and workspace:FindFirstChild("R51Vehicles") ~= nil
end

local t24

t24 = {
	model = function()
		local R51Vehicles = workspace:FindFirstChild("R51Vehicles")

		if not R51Vehicles then
			return nil
		end

		local RV = R51Vehicles:FindFirstChild("RV")

		if RV and RV:IsA("Model") then
			return RV
		end

		for _, child in ipairs(R51Vehicles:GetChildren()) do
			if child:IsA("Model") and child:FindFirstChild("Chassis") then
				return child
			end
		end

		return nil
	end,
	chassis = function()
		local v209 = t24.model()
		local Chassis = v209 and v209:FindFirstChild("Chassis")

		return Chassis and Chassis:IsA("BasePart") and Chassis or nil
	end
}

do
	t24.speed = function()
		local v211 = t24.chassis()

		return v211 and v211.AssemblyLinearVelocity.Magnitude or 0
	end
end

t24.stopped = function()
	return t24.speed() < 6
end

do
	t24.pos = function()
		local v212 = t24.chassis()
		local Position = v212 and v212.Position

		return Position or nil
	end
end

t24.spot = function()
	local v214 = t24.model()

	return v214 and v214:FindFirstChild("SpawnInside", true) or nil
end
t24.onBoard = function()
	local v215 = t24.model()
	local v216 = v62()

	if not v215 or not v216 then
		return false
	end

	local ok, result, result2 = pcall(v215.GetBoundingBox, v215)

	if not ok then
		return false
	end

	local v220 = result:PointToObjectSpace(v216.Position)

	return math.abs(v220.X) <= result2.X / 2 + 1 and math.abs(v220.Y) <= result2.Y / 2 + 4 and math.abs(v220.Z) <= result2.Z / 2 + 1
end
t24.health = function()
	local v221 = t24.model()
	local v222 = t23.root()
	local t25 = {
		v221,
		v221 and v221:FindFirstChild("Chassis"),
		v222
	}

	for _, v in ipairs(t25) do
		if not v then
			continue
		end

		for _, v2 in ipairs({
			{
				"Health",
				"HealthMax"
			},
			{
				"Health",
				"MaxHealth"
			},
			{
				"HP",
				"MaxHP"
			},
			{
				"RVHealth",
				"RVMaxHealth"
			},
			{
				"Hull",
				"HullMax"
			}
		}) do
			local attribute = v:GetAttribute(v2[1])
			local attribute2 = v:GetAttribute(v2[2])

			if type(attribute) == "number" and type(attribute2) == "number" and attribute2 > 0 then
				return attribute, attribute2
			end
		end
	end

	return nil
end

local t26

do
	t26 = {
		ground = function(p92, p93)
			local raycastParams = RaycastParams.new()

			raycastParams.FilterType = Enum.RaycastFilterType.Exclude

			local filterDescendantsInstances = { LocalPlayer.Character }

			if typeof(p93) == "Instance" then
				table.insert(filterDescendantsInstances, p93)
			end

			raycastParams.FilterDescendantsInstances = filterDescendantsInstances
			raycastParams.RespectCanCollide = true

			local hit = workspace:Raycast(p92 + Vector3.new(0, 3, 0), Vector3.new(0, -14, 0), raycastParams)

			return hit and hit.Position or nil
		end,
		spotNear = function(p94, p95)
			local v234 = v62()

			if not v234 then
				return nil
			end

			local v235 = p95 or 3
			local v236 = t26.ground(p94)
			local t27 = {}
			local v238 = v67(v234.Position - p94)

			if v238.Magnitude > 0.1 then
				table.insert(t27, v238.Unit)
			end

			for i = 0, 315, 45 do
				local v240 = math.rad(i)

				table.insert(t27, Vector3.new(math.cos(v240), 0, math.sin(v240)))
			end

			local raycastParams = RaycastParams.new()

			raycastParams.FilterType = Enum.RaycastFilterType.Exclude
			raycastParams.FilterDescendantsInstances = { LocalPlayer.Character }
			raycastParams.RespectCanCollide = true

			local Y = v236 and v236.Y or p94.Y - 2.5

			for _, v in ipairs(t27) do
				local vector3 = Vector3.new(p94.X, Y + 2.5, p94.Z)

				if workspace:Raycast(vector3, v * v235, raycastParams) then
					continue
				end

				local v246 = t26.ground(vector3 + v * v235)

				if v246 and math.abs(v246.Y - Y) < 4 then
					return v246
				end
			end

			return v236 or Vector3.new(p94.X, Y, p94.Z)
		end
	}
end

do
	t26.place = function(p96, p97)
		local v247 = v64()
		local v248 = v62()
		local v249 = v65()

		if not v247 or not v248 or not v249 or not (v249.Health > 0) then
			return false
		end

		local v250 = p96 + Vector3.new(0, v249.HipHeight + v248.Size.Y / 2 + 0.1, 0)
		local vector3 = p97 and v67(p97 - v250) or Vector3.zero
		local cFrame = vector3.Magnitude > 0.1 and CFrame.lookAt(v250, v250 + vector3.Unit) or CFrame.new(v250) * v248.CFrame.Rotation

		if v249.Sit then
			v249.Sit = false
		end

		pcall(function()
			v247:PivotTo(cFrame)
			v248.AssemblyLinearVelocity = Vector3.zero
		end)

		local stats = t2.stats

		stats.teleports += 1

		return true
	end
end

t26.near = function(p98, p99)
	local v254 = v177(p98)

	if not v254 then
		return false
	end

	local v255 = v62()

	if v255 then
		if (v255.Position - v254).Magnitude <= (p99 or 3) + 2.5 then
			return true
		end
	end

	local v256 = t26.spotNear(v254, p99)

	if v256 then
		return t26.place(v256, v254)
	end

	return false
end
t26.to = function(p100)
	local v257 = v177(p100)

	if not v257 then
		return false
	end

	local ground = t26.ground
	local v259 = v257

	return t26.place(ground(v259, typeof(p100) == "Instance" and p100 or nil) or v257)
end
t24.goInside = function()
	local v260 = t24.spot()

	if v260 then
		return t26.to(v260)
	end

	local v261 = t24.model()
	local BoardPoint = v261 and v261:FindFirstChild("BoardPoint", true)

	if BoardPoint then
		return t26.near(BoardPoint, 2)
	end

	return false
end

local t28 = {
	all = {},
	hooked = false,
	instant = {}
}

do
	t28.instantApply = function(p101)
		if not v35("instantPrompts") or p101.HoldDuration == 0 then
			return
		end

		if t28.instant[p101] == nil then
			t28.instant[p101] = p101.HoldDuration
		end

		p101.HoldDuration = 0
	end
end

t28.instantRestore = function()
	for k, v in pairs(t28.instant) do
		if k.Parent then
			pcall(function()
				k.HoldDuration = v
			end)
		end
	end

	table.clear(t28.instant)
end
t28.track = function(p102)
	if p102:IsA("ProximityPrompt") then
		t28.all[p102] = true

		if v35("instantPrompts") then
			task.defer(t28.instantApply, p102)
		end
	end
end

do
	t28.hook = function()
		if t28.hooked then
			return
		end

		t28.hooked = true
		task.spawn(function()
			local n6 = 0

			for _, descendant in ipairs(workspace:GetDescendants()) do
				if descendant:IsA("ProximityPrompt") then
					t28.all[descendant] = true
				end

				n6 += 1

				if n6 % 4000 == 0 then
					task.wait()
				end
			end
		end)
		v38(workspace.DescendantAdded, t28.track)
	end
end

t28.pos = function(p103)
	local Parent = p103.Parent

	if Parent then
		if Parent:IsA("Attachment") then
			return Parent.WorldPosition
		end
	end

	return v177(Parent)
end
t28.ready = function(p104)
	local v270 = t2.usedPrompts[p104]

	return not (v270 and os.clock() < v270.untilAt)
end
t28.mark = function(p105)
	local v271 = t2.usedPrompts[p105]

	v271 = v271 or {
		tries = 0,
		untilAt = 0
	}
	t2.usedPrompts[p105] = v271
	v271.tries += 1

	if v271.tries >= 6 then
		v271.untilAt = os.clock() + 300
	elseif v271.tries >= 3 then
		v271.untilAt = os.clock() + 15
	else
		v271.untilAt = os.clock() + 2
	end
end

do
	t28.press = function(p106)
		if p106 and p106.Parent then
			if p106.Enabled then
				local v272 = false

				if type(fireproximityprompt) == "function" then
					v272 = pcall(fireproximityprompt, p106, 0) or pcall(fireproximityprompt, p106)
				end

				v272 = v272 or pcall(function()
					p106:InputHoldBegin()
					task.wait(math.max(p106.HoldDuration, 0) + 0.05)
					p106:InputHoldEnd()
				end)

				return v272
			end
		end

		return false
	end
end

t28.use = function(p107)
	if p107 then
		if p107.Parent then
			t28.mark(p107)
			t2.busyUntil = math.max(t2.busyUntil, os.clock() + 1.5)

			local v273 = t28.pos(p107)

			if not v273 then
				return false
			end

			local v274 = math.clamp((p107.MaxActivationDistance or 8) - 3, 1.5, 3)

			if not t26.near(v273, v274) then
				return false
			end

			task.wait(0.12)

			return t28.press(p107)
		end
	end

	return false
end
t28.blocked = function(p108)
	local R51Vehicles = workspace:FindFirstChild("R51Vehicles")

	if R51Vehicles and p108:IsDescendantOf(R51Vehicles) then
		return true
	end

	for _, player in ipairs(Players:GetPlayers()) do
		if player.Character and p108:IsDescendantOf(player.Character) then
			return true
		end
	end

	return false
end

local t29

t29 = {
	note = "Idle",
	away = false,
	KINDS = {
		"Cash",
		"Scrap",
		"Ammo",
		"Gas Cans",
		"Supplies",
		"Crates",
		"Armor And Attachments"
	},
	VERBS = {
		take = true,
		grab = true,
		salvage = true,
		["pick up"] = true,
		attach = true,
		wear = true,
		swap = true,
		open = true,
		search = true,
		siphon = true
	},
	HOST = {
		CashStack = "Cash",
		ScrapPile = "Scrap",
		LootCrate = "Crates",
		Crate = "Crates",
		GasCan = "Gas Cans",
		RepairKit = "Supplies",
		MinigunAmmo = "Ammo",
		FirstAid = "Supplies",
		FirstAidKit = "Supplies",
		EnergyDrink = "Supplies",
		SurgeInjector = "Supplies",
		Camera = "Supplies"
	},
	COLORS = {
		Cash = Color3.fromRGB(74, 222, 128),
		Scrap = Color3.fromRGB(251, 146, 60),
		Ammo = Color3.fromRGB(250, 204, 21),
		["Gas Cans"] = Color3.fromRGB(239, 68, 68),
		Supplies = Color3.fromRGB(56, 189, 248),
		Crates = Color3.fromRGB(214, 160, 110),
		["Armor And Attachments"] = Color3.fromRGB(45, 212, 191),
		Revive = Color3.fromRGB(244, 114, 182),
		Trader = Color3.fromRGB(167, 139, 250),
		Siphon = Color3.fromRGB(251, 191, 36)
	},
	kind = function(p109)
		local Name = p109.Name
		local v280 = tostring(p109.ActionText or "")
		local v281 = tostring(p109.ObjectText or "")

		if Name == "R51Revive" then
			return "Revive"
		end

		if Name == "SupplyTake" or Name == "TakeSupply" then
			return v281:lower():find("gas", 1, true) and "Gas Cans" or "Supplies"
		end

		if Name == "ShopPrompt" or Name == "TownPrompt" then
			return "Trader"
		end

		local v282 = v280:gsub("^%s*(.-)%s*$", "%1")
		local v283 = string.lower(v282)

		if t29.VERBS[v283] then
			if not (p109:GetAttribute("Weapon") ~= nil or CollectionService:HasTag(p109, "R51WeaponPickup")) then
				if v283 == "swap" or (v283 == "take" or v283 == "pick up") and t29.isWeapon(v281) then
					return nil
				end

				if v283 == "siphon" then
					return "Siphon"
				end

				if v283 == "wear" or v283 == "attach" then
					return "Armor And Attachments"
				end

				if v283 == "salvage" then
					return "Scrap"
				end

				if v283 ~= "search" then
					if v283 ~= "open" then
						local v284 = t29.hostKind(p109)

						if v284 and v283 ~= "carry" then
							return v284
						end

						if v283 == "grab" and v281:find("^%s*%$") then
							return "Cash"
						end

						if v283 == "take" then
							return "Ammo"
						end

						if v283 == "pick up" then
							return "Supplies"
						end

						return nil
					end
				end

				return "Crates"
			end
		end

		return nil
	end,
	isWeapon = function(p110)
		local ToolIcons = t23.mod("ToolIcons")
		local WEAPON = ToolIcons and type(ToolIcons.WEAPON) == "table" and ToolIcons.WEAPON or nil

		return WEAPON ~= nil and p110 ~= "" and WEAPON[p110] ~= nil
	end
}

do
	t29.hostKind = function(p111)
		local Parent = p111.Parent

		for i = 1, 3 do
			if not Parent or Parent == workspace then
				return nil
			end

			local v289 = t29.HOST[Parent.Name]

			if v289 then
				return v289
			end

			Parent = Parent.Parent
		end

		return nil
	end
end

do
	t29.label = function(p112)
		local v290 = tostring(p112.ActionText or "")
		local v291 = tostring(p112.ObjectText or "")

		return v291 ~= "" and v290 .. " " .. v291 or v290
	end
end

t29.anchor = function()
	local v292 = t24.pos()

	if v292 then
		return v292
	end

	local v293 = v62()

	return v293 and v293.Position or nil
end

do
	t29.list = function(p113, p114)
		local t30 = {}
		local v295 = t29.anchor()
		local v296, v297, v298 = pairs(t28.all)
		local v299 = geniter(v296, v297, v298)
		local v300

		while true do
			local v301 = table.pack(v299())

			if not v301[1] then
				break
			end

			local v302 = v301[2]

			if v302.Parent then
				if v302.Enabled then
					while true do
						local ok = not v302:IsDescendantOf(workspace)

						if not ok then
							v300 = t29.kind(v302)
							ok = not v300 or p113 ~= nil and not p113[v300]
						end

						if ok then
							local exitTo

							while true do
								local v305 = table.pack(v299())

								if v305[1] then
									v302 = v305[2]

									if v302.Parent then
										if v302.Enabled then
											exitTo = 1

											break
										end
									else
										t28.all[v302] = nil
									end
								else
									break
								end
							end

							if exitTo == 1 then
								continue
							end
						else
							if not t28.blocked(v302) then
								local v306 = t28.pos(v302)

								if v306 and (not p114 or not v295 or (v306 - v295).Magnitude <= p114) then
									table.insert(t30, {
										prompt = v302,
										kind = v300,
										pos = v306
									})
								end
							end

							local exitTo2

							while true do
								local v308 = table.pack(v299())

								if v308[1] then
									v302 = v308[2]

									if v302.Parent then
										if v302.Enabled then
											exitTo2 = 1

											break
										end
									else
										t28.all[v302] = nil
									end
								else
									break
								end
							end

							if exitTo2 == 1 then
								continue
							end
						end

						break
					end

					return t30
				end
			else
				t28.all[v302] = nil
			end
		end

		return t30
	end
end

t29.wanted = function()
	local t31 = {}
	local v310 = false
	local lootTypes = t3.lootTypes or {}

	for k, lootType in pairs(lootTypes) do
		if lootType then
			t31[k] = true
			v310 = true
		end
	end

	if not v310 then
		for _, kind in ipairs(t29.KINDS) do
			t31[kind] = true
		end
	end

	return t31
end

do
	t29.nearest = function(p115, p116)
		local v316 = v62()

		if not v316 then
			return nil
		end

		local v317
		local huge = math.huge

		for _, v in ipairs(t29.list(p115, p116)) do
			if t28.ready(v.prompt) then
				local Magnitude = (v.pos - v316.Position).Magnitude

				if Magnitude < huge then
					v317 = v
					huge = Magnitude
				end
			end
		end

		return v317
	end
end

t29.canLeave = function()
	if v35("lootStopped") then
		if t24.model() then
			return t24.stopped()
		end
	end

	return true
end
t29.backHome = function()
	if t29.away and v35("lootReturn") then
		if not t24.onBoard() then
			t29.away = false
			t24.goInside()
		end
	end
end

do
	t29.step = function()
		if t22.alive() then
			if not t22.down() then
				if not t29.canLeave() then
					t29.note = "Waiting for the RV to stop"
					t29.backHome()

					return
				end

				local v322 = t29.nearest(t29.wanted(), v56(t3.lootRange, 150))

				if not v322 then
					t29.note = "No loot nearby"
					t29.backHome()

					return
				end

				t29.note = "Looting: " .. t29.label(v322.prompt)

				if t28.use(v322.prompt) then
					local stats = t2.stats

					stats.loot += 1
				end

				t29.away = not t24.onBoard()
				task.wait(0.2)

				return
			end
		end

		t29.note = "Waiting"
	end
end

local t32

do
	t32 = {
		ok = function(p117)
			if not p117 or not p117:IsA("Model") or not p117.Parent or not p117:IsDescendantOf(workspace) or not p117.PrimaryPart then
				return false
			end

			if not p117:GetAttribute("CarriedBy") then
				if not p117:GetAttribute("NoPack") then
					local v325 = tonumber(p117:GetAttribute("NoPickupUntil")) or 0

					if workspace:GetServerTimeNow() < v325 then
						return false
					end

					local R51Vehicles = workspace:FindFirstChild("R51Vehicles")

					if R51Vehicles and p117:IsDescendantOf(R51Vehicles) then
						return false
					end

					for _, player in ipairs(Players:GetPlayers()) do
						if player.Character and p117:IsDescendantOf(player.Character) then
							return false
						end
					end

					local Grab = t23.mod("Grab")

					if Grab and Grab.vehicleOf then
						local ok, result = pcall(Grab.vehicleOf, p117.PrimaryPart)

						if ok and result then
							return false
						end
					end

					return true
				end
			end

			return false
		end,
		name = function(p118)
			local Grab = t23.mod("Grab")

			if Grab then
				if Grab.kind then
					local ok, result = pcall(Grab.kind, p118)

					if ok and type(result) == "table" and result.name then
						return tostring(result.name)
					end
				end
			end

			return tostring(p118:GetAttribute("Kind") or p118.Name)
		end,
		list = function(p119)
			local t33 = {}
			local v336 = t29.anchor()

			for _, v in ipairs(CollectionService:GetTagged("R51Grab")) do
				if t32.ok(v) then
					local v339 = v177(v)

					if v339 and (not p119 or not v336 or (v339 - v336).Magnitude <= p119) then
						table.insert(t33, {
							model = v,
							pos = v339
						})
					end
				end
			end

			return t33
		end,
		space = function()
			local v340 = tonumber(LocalPlayer:GetAttribute("PackMax")) or tonumber(workspace:GetAttribute("R51_PackSlots")) or 5
			local R51Pack = LocalPlayer:FindFirstChild("R51Pack")
			local n7 = 0

			if R51Pack then
				for _, child in ipairs(R51Pack:GetChildren()) do
					if child:IsA("Model") then
						n7 += 1
					end
				end
			else
				n7 = tonumber(LocalPlayer:GetAttribute("PackCount")) or 0
			end

			return n7, v340
		end,
		full = function()
			local v345, v346 = t32.space()

			return v345 >= v346
		end,
		step = function()
			if t22.alive() then
				if not t22.down() and t29.canLeave() then
					if t32.full() then
						t29.note = "Backpack is full, sell at a trader"

						return
					end

					local v347 = v62()

					if not v347 then
						return
					end

					local v348
					local huge = math.huge

					for _, v in ipairs(t32.list(v56(t3.junkRange, 120))) do
						if not v48("junk:" .. v183(v.model)) then
							local Magnitude = (v.pos - v347.Position).Magnitude

							if Magnitude < huge then
								v348 = v
								huge = Magnitude
							end
						end
					end

					if not v348 then
						t29.backHome()

						return
					end

					local v353 = "junk:" .. v183(v348.model)

					if not v50(v353, 3, 90) then
						v48(v353, 90)

						return
					end

					v48(v353, 2)
					t29.note = "Packing: " .. t32.name(v348.model)
					t26.near(v348.pos, 3)
					task.wait(0.1)
					t23.fire("PackStash", v348.model)

					local model = v348.model

					task.delay(1.2, function()
						if not t32.ok(model) then
							local stats = t2.stats

							stats.junk += 1
						end
					end)
					t29.away = not t24.onBoard()

					return
				end
			end
		end
	}
end

local t34

t34 = {
	code = function(p120)
		local v357 = t23.root()
		local RunTips = v357 and v357:FindFirstChild("RunTips")
		local attribute = p120:GetAttribute("TipId")
		local v360 = RunTips and attribute ~= nil and RunTips:FindFirstChild(tostring(attribute))
		local attribute2 = v360 and v360:GetAttribute("Code")

		return attribute2 ~= nil and tostring(attribute2) or nil
	end,
	list = function()
		local t35 = {}

		for _, v in ipairs(CollectionService:GetTagged("R51TipLoot")) do
			if v:IsDescendantOf(workspace) and v:GetAttribute("TipKind") == "safe" then
				table.insert(t35, {
					model = v,
					code = t34.code(v),
					open = v:GetAttribute("SafeState") == "open",
					locked = (tonumber(v:GetAttribute("SafeLockedUntil")) or 0) > workspace:GetServerTimeNow()
				})
			end
		end

		return t35
	end,
	text = function()
		local t36 = {}
		local v366 = v62()

		for _, v in ipairs(t34.list()) do
			local s1 = ""
			local v370 = v177(v.model)

			if v366 and v370 then
				s1 = "  (" .. math.floor((v370 - v366.Position).Magnitude + 0.5) .. "m)"
			end

			table.insert(t36, "Safe: " .. (v.open and "Open" or v.code and table.concat(string.split(v.code, ""), "-") or "Code not found yet") .. s1)
		end

		return #t36 > 0 and table.concat(t36, "\n") or "No safes on this stretch of road"
	end
}

do
	local function step()
		if t22.alive() and not t22.down() then
			if t29.canLeave() then
				local v372 = t29.anchor()

				for _, v in ipairs(t34.list()) do
					local v375 = v177(v.model)

					if v.open or v.locked or not v.code or not v375 or v372 and not ((v375 - v372).Magnitude <= v56(t3.lootRange, 150)) then
						continue
					end

					if not v50("safe:" .. v183(v.model), 3, 120) then
						continue
					end

					t29.note = "Cracking a safe"
					t26.near(v.model, 3)
					task.wait(0.15)

					local SafeTry, v377 = t23.invoke("SafeTry", 6, v.model, v.code)

					if SafeTry and v377 then
						local stats = t2.stats

						stats.safes += 1
						v43("Safes", "Cracked a safe with code " .. v.code .. ".", "Success")

						if v35("hookSafe") and t21 then
							task.spawn(t21.send, "Safe Cracked", "Opened a safe with code **" .. v.code .. "**.", 2278750)
						end
					end

					t29.away = not t24.onBoard()

					return
				end

				return
			end
		end
	end

	t34.step = step
end

local t37 = {
	counter = nil,
	counterAt = 0,
	station = nil,
	stationAt = 0,
	title = nil,
	SHOP = {
		{
			"Pistol Ammo",
			"AmmoPistol"
		},
		{
			"Rifle Ammo",
			"AmmoRifle"
		},
		{
			"Shotgun Shells",
			"AmmoShells"
		},
		{
			"Sniper Ammo",
			"AmmoSniper"
		},
		{
			"Explosive Ammo",
			"AmmoExplosive"
		},
		{
			"Turret Ammo",
			"TurretAmmo"
		},
		{
			"Bandage",
			"Bandage"
		},
		{
			"First Aid",
			"FirstAid"
		},
		{
			"Repair Kit",
			"RepairKit"
		},
		{
			"Gas Can",
			"GasCan"
		},
		{
			"Heal Me",
			"Heal"
		},
		{
			"Fix The RV",
			"FixRV"
		}
	}
}

do
	t37.shopNames = function()
		local t38 = {}

		for _, v in ipairs(t37.SHOP) do
			table.insert(t38, v[1])
		end

		return t38
	end
end

t37.shopId = function(p121)
	for _, v in ipairs(t37.SHOP) do
		if v[1] == p121 then
			return v[2]
		end
	end

	return nil
end

do
	t37.sellAll = function()
		if not t37.counter then
			return false, "Open a trading post first, then press this."
		end

		if t37.beforeSell then
			pcall(t37.beforeSell)
		end

		local v385 = t23.cash()
		local SellPack, v387, v388 = t23.invoke("SellPack", 8, t37.counter, "all")

		if not SellPack or not v387 then
			local v389 = false
			local tostring_ = tostring
			local v391 = v388 or v387 or "The trader did not buy anything."

			return v389, tostring_(v391)
		end

		local stats = t2.stats

		stats.sold += 1
		task.delay(1.5, function()
			local v393 = math.max(t23.cash() - v385, 0)
			local stats2 = t2.stats

			stats2.soldCash += v393

			if v35("hookSell") and t21 then
				t21.send("Sold At The Trading Post", "Earned **$" .. v393 .. "** from selling.\nCash now: **$" .. t23.cash() .. "**", 2278750)
			end
		end)

		return true
	end
end

do
	t37.close = function()
		if UserInputService:GetFocusedTextBox() then
			return
		end

		pcall(function()
			local VirtualInputManager = game:GetService("VirtualInputManager")

			VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Backspace, false, game)
			task.wait(0.05)
			VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Backspace, false, game)
		end)
	end
end

do
	t37.onSell = function(p122, p123)
		t37.counter = p122
		t37.counterAt = os.clock()
		t37.title = p123

		if v35("autoSellOpen") then
			task.delay(0.5, function()
				local v396, v397 = t37.sellAll()

				v43("Trading Post", v396 and "Sold everything in your pack." or tostring(v397), v396 and "Success" or "Warning")

				if v35("closeSell") then
					task.delay(1.5, t37.close)
				end
			end)
		end
	end
end

do
	t37.buyList = function()
		local t39 = {}
		local shopItems = t3.shopItems or {}

		for k, shopItem in pairs(shopItems) do
			local v402 = shopItem and t37.shopId(k)

			if v402 then
				table.insert(t39, v402)
			end
		end

		if #t39 == 0 and t3.fullFarm == true and t37.farmPick then
			local ok, result = pcall(t37.farmPick)

			if ok and type(result) == "table" then
				return result, true
			end
		end

		return t39, false
	end
end

do
	t37.buyAll = function()
		if not t37.station then
			return 0, "Open a shop first, then press this."
		end

		local v405, v406 = t37.buyList()

		if #v405 == 0 then
			return 0, v406 and "Nothing needed right now." or "Pick what to buy first."
		end

		local n8 = 0
		local v408 = v406 and 1

		v408 = v408 or math.max(v56(t3.shopAmount, 1), 1)

		for _, v in ipairs(v405) do
			for i = 1, v408 do
				local ShopBuy, v413 = t23.invoke("ShopBuy", 8, t37.station, v, nil)

				if not ShopBuy or not v413 then
					break
				end

				n8 += 1

				local stats = t2.stats

				stats.bought += 1
				task.wait(0.3)
			end
		end

		return n8
	end
end

t37.onShop = function(p124)
	t37.station = p124
	t37.stationAt = os.clock()

	if v35("autoShop") then
		task.delay(0.5, function()
			local v415, v416 = t37.buyAll()

			if v415 > 0 then
				v43("Shop", "Bought " .. v415 .. " item" .. (v415 == 1 and "" or "s") .. ".", "Success")
			elseif v416 and t3.fullFarm ~= true then
				v43("Shop", v416, "Warning")
			end

			if v35("closeShop") then
				task.delay(1.5, t37.close)
			end
		end)
	end
end
t37.visited = setmetatable({}, {
	__mode = "k"
})

do
	t37.pending = function(p125)
		local t40 = {}

		for _, v in ipairs(t29.list({
			Trader = true
		}, p125)) do
			if not t37.visited[v.prompt] then
				table.insert(t40, v)
			end
		end

		return t40
	end
end

t37.visit = function(p126)
	t37.visited[p126.prompt] = true
	t2.busyUntil = math.max(t2.busyUntil, os.clock() + 6)

	local v420 = v65()

	if v420 and v420.Sit then
		v420.Sit = false
		task.wait(0.2)
	end

	return t28.use(p126.prompt)
end

do
	local function visitNearest()
		t28.hook()

		local v422 = v62()
		local v423
		local huge = math.huge

		for _, v in ipairs(t29.list({
			Trader = true
		}, nil)) do
			local Magnitude = v422 and (v.pos - v422.Position).Magnitude or 0

			if Magnitude < huge then
				v423 = v
				huge = Magnitude
			end
		end

		if not v423 then
			return false, "No trader is loaded nearby."
		end

		t37.visited[v423.prompt] = nil

		return t37.visit(v423)
	end

	t37.visitNearest = visitNearest
end

do
	t37.hook = function()
		task.spawn(function()
			for i = 1, 120 do
				local SellOpen = t23.remote("SellOpen")
				local ShopOpen = t23.remote("ShopOpen")

				if not SellOpen or not ShopOpen then
					task.wait(1)

					continue
				end

				v38(SellOpen.OnClientEvent, t37.onSell)
				v38(ShopOpen.OnClientEvent, t37.onShop)

				return
			end
		end)
	end
end

local t41

do
	t41 = {
		CATS = {
			HULL = "Hull",
			RAM = "Ram",
			ENGINE = "Engine",
			FUEL = "Fuel",
			CREW = "Crew",
			GUNS = "Guns"
		},
		CAT_NAMES = {
			"Hull",
			"Ram",
			"Engine",
			"Fuel",
			"Crew",
			"Guns"
		},
		pretty = function(p127)
			local t42 = {}
			local v433 = p127 or "?"

			for match in tostring(v433):gmatch("%S+") do
				if match:upper():match("^[IVX]+$") then
					table.insert(t42, match:upper())
				else
					table.insert(t42, match:sub(1, 1):upper() .. match:sub(2):lower())
				end
			end

			return table.concat(t42, " ")
		end,
		truck = function()
			local v435 = t24.model()

			return v435 ~= nil and v435:GetAttribute("RVKind") == "Truck"
		end,
		set = function(p128)
			local v436 = t23.root()
			local t43 = {}
			local attribute = v436 and v436:GetAttribute(p128)

			attribute = attribute or ""

			for match in tostring(attribute):gmatch("[^,]+") do
				t43[match] = true
			end

			return t43
		end,
		state = function()
			local Upgrades = t23.mod("Upgrades")
			local v441 = t23.root()

			if not Upgrades or not v441 then
				return nil
			end

			local v442 = t41.truck()
			local truck = v442 and Upgrades.truck or Upgrades.list

			if type(truck) ~= "table" then
				return nil
			end

			local t44 = {}

			if type(Upgrades.parse) == "function" then
				local ok, result = pcall(Upgrades.parse, v441:GetAttribute("Upgrades"))

				if ok and type(result) == "table" then
					t44 = result
				end
			end

			return Upgrades, t44, tonumber(v441:GetAttribute("Scrap")) or t23.scrap(), truck, v442
		end
	}
end

do
	t41.names = function()
		local Upgrades = t23.mod("Upgrades")
		local t45 = {}
		local t46 = {}
		local t47 = {
			Upgrades and Upgrades.list or {},
			Upgrades and Upgrades.truck or {}
		}

		for _, v in ipairs(t47) do
			for _, v2 in ipairs(v) do
				local v455 = type(v2) == "table"

				if v455 then
					v455 = t41.pretty(v2.name or v2.id)
				end

				v455 = v455 or nil

				if v455 and not t46[v455] then
					t46[v455] = true
					table.insert(t45, v455)
				end
			end
		end

		if #t45 == 0 then
			t45 = { "Join a run to load upgrades" }
		end

		return t45
	end
end

do
	t41.available = function(p129, p130)
		if not p130 then
			return true
		end

		local TruckKits = t41.set("TruckKits")

		if not next(TruckKits) or TruckKits[p129.id] then
			return not t41.set("BenchLocked")[p129.id]
		end

		return false
	end
end

t41.wanted = function(p131)
	local upgradeCats = t3.upgradeCats or {}
	local upgradeNames = t3.upgradeNames or {}

	if next(upgradeCats) then
		if not upgradeCats[t41.CATS[p131.cat] or ""] then
			return false
		end
	end

	if next(upgradeNames) then
		if not upgradeNames[t41.pretty(p131.name or p131.id)] then
			return false
		end
	end

	return true
end
t41.ready = function(p132)
	local v459, v460, v461, v462, v463 = t41.state()

	if not v459 then
		return {}
	end

	local v464 = v461 - v56(t3.upgradeKeep, 0)
	local t48 = {}

	for _, v in ipairs(v462) do
		if type(v) == "table" and v.id and not v460[v.id] and (not v.requires or v460[v.requires]) then
			if (tonumber(v.cost) or 0) <= v464 and t41.available(v, v463) and (p132 or t41.wanted(v)) then
				table.insert(t48, v)
			end
		end
	end

	table.sort(t48, function(p133, p134)
		local v468 = tonumber(p133.cost)

		return (v468 or 0) < (tonumber(p134.cost) or 0)
	end)

	return t48
end
t41.build = function(p135)
	local WorkbenchBuild, v470

	if t41.truck() then
		local v471 = t24.model()
		local Workbench = v471 and v471:FindFirstChild("Workbench")

		if Workbench then
			t2.busyUntil = math.max(t2.busyUntil, os.clock() + 3)

			local v473 = v65()

			if v473 and v473.Sit then
				v473.Sit = false
				task.wait(0.2)
			end

			t26.near(v177(Workbench), 3)
			task.wait(0.2)
		end

		WorkbenchBuild, v470 = t23.invoke("WorkbenchBuild", 8, p135.id)

		if not WorkbenchBuild or not v470 then
			WorkbenchBuild, v470 = t23.invoke("BuildUpgrade", 8, p135.id)
		end
	else
		WorkbenchBuild, v470 = t23.invoke("BuildUpgrade", 8, p135.id)
	end

	if WorkbenchBuild then
		if v470 then
			local stats = t2.stats

			stats.upgrades += 1

			local v475 = t41.pretty(p135.name or p135.id)

			v43("Upgrades", "Built " .. v475 .. ".", "Success")

			if v35("hookUpgrade") and t21 then
				task.spawn(t21.send, "Upgrade Built", "Built **" .. v475 .. "** for " .. tostring(p135.cost or "?") .. " scrap.", 3900150)
			end

			return true
		end
	end

	return false
end
t41.step = function()
	local v476, v477, v478 = ipairs(t41.ready(false))
	local v479 = geniter(v476, v477, v478)
	local v480 = table.pack(v479())

	if v480[1] then
		local v481 = v480[3]

		while true do
			if not v50("up:" .. v481.id, 2, 120) then
				local v482 = table.pack(v479())

				if v482[1] then
					v481 = v482[3]

					continue
				end

				return
			end

			break
		end

		t41.build(v481)

		return
	end
end

do
	t41.buildAll = function(p136)
		local n9 = 0
		local n10 = 1
		local n11 = 25
		local v486, v487

		if n10 <= n11 then
			while true do
				v486 = false

				for _, v in ipairs(t41.ready(p136)) do
					if v50("upNow:" .. v.id, 1, 20) and t41.build(v) then
						n9 += 1
						v486 = true
						task.wait(0.4)

						break
					end
				end

				if v486 then
					v487 += nil

					if not (nil <= 0) then
						if v487 <= nil then
							continue
						end
					elseif v487 >= nil then
						continue
					end
				end

				break
			end
		end

		return n9
	end
end

do
	t41.cheapest = function()
		local v490 = t41.ready(true)[1]

		if not v490 then
			return false, "Nothing you can afford right now."
		end

		if t41.build(v490) then
			return true
		end

		return false, "Could not build " .. t41.pretty(v490.name or v490.id) .. "."
	end
end

do
	t41.counts = function()
		local v491, v492, _, v494 = t41.state()

		if v491 then
			local n12 = 0

			for _, v in ipairs(v494) do
				if v492[v.id] then
					n12 += 1
				end
			end

			return n12, #v494
		end

		return 0, 0
	end
end

do
	t41.nextText = function()
		local v498, v499, v500, v501, v502 = t41.state()

		if not v498 then
			return "Join a run first"
		end

		local v503

		for _, v in ipairs(v501) do
			if not v499[v.id] and (not v.requires or v499[v.requires]) and t41.available(v, v502) then
				if t41.wanted(v) then
					if v503 then
						if not ((tonumber(v.cost) or 0) < (tonumber(v503.cost) or 0)) then
							continue
						end
					end

					v503 = v
				end
			end
		end

		if not v503 then
			return "Everything you picked is built"
		end

		local v506 = (tonumber(v503.cost) or 0) + v56(t3.upgradeKeep, 0) - v500
		local pretty = t41.pretty

		return pretty(v503.name or v503.id) .. "  (" .. tostring(v503.cost) .. " scrap" .. (v506 > 0 and ", need " .. v506 .. " more)" or ", ready)")
	end
end

do
	local function listText()
		local v509, v510, v511, v512, v513 = t41.state()

		if not v509 then
			return "Join a run to see your upgrades"
		end

		local t49 = {}
		local v515 = v511 - v56(t3.upgradeKeep, 0)

		for _, v in ipairs(v512) do
			local s2, insert, v520, pretty, name, v523, v524

			if v510[v.id] then
				s2 = "[Built]"
			elseif t41.available(v, v513) then
				local v525

				if v.requires then
					if v510[v.requires] then
						v525 = tonumber(v.cost) or 0

						if v525 <= v515 then
							s2 = "[Ready]"
						else
							s2 = "[" .. tostring(v.cost) .. " Scrap]"
						end

						insert = table.insert
						v520 = t49
						pretty = t41.pretty
						name = v.name or v.id
						v523 = pretty(name)
						v524 = t41.CATS[v.cat] or "Other"
						insert(v520, s2 .. "  " .. v523 .. "  -  " .. v524)

						continue
					end

					s2 = "[Locked]"
				else
					v525 = tonumber(v.cost) or 0

					if v525 <= v515 then
						s2 = "[Ready]"
					else
						s2 = "[" .. tostring(v.cost) .. " Scrap]"
					end
				end
			else
				s2 = "[Not Here]"
			end

			insert = table.insert
			v520 = t49
			pretty = t41.pretty
			name = v.name or v.id
			v523 = pretty(name)
			v524 = t41.CATS[v.cat] or "Other"
			insert(v520, s2 .. "  " .. v523 .. "  -  " .. v524)
		end

		return table.concat(t49, "\n")
	end

	t41.listText = listText
end

do
	t41.repair = function()
		local RepairRV, v527 = t23.invoke("RepairRV", 8)

		if RepairRV then
			if v527 then
				local stats = t2.stats

				stats.repairs += 1

				return true
			end
		end

		return false
	end
end

t41.repairStep = function()
	local v529, v530 = t24.health()

	if v529 and v530 <= v529 then
		return
	end

	if v48("repair", v529 and 8 or 30) then
		return
	end

	t41.repair()
end

local t50

t50 = {
	downSince = nil,
	tools = function(p137)
		local t51 = {}

		for _, v in ipairs({
			v64(),
			LocalPlayer:FindFirstChildOfClass("Backpack")
		}) do
			if v then
				for _, child in ipairs(v:GetChildren()) do
					if child:IsA("Tool") then
						if p137[child:GetAttribute("R51Supply") or ""] then
							table.insert(t51, child)
						end
					end
				end
			end
		end

		return t51
	end,
	packed = function(p138)
		local t52 = {}
		local R51Pack = LocalPlayer:FindFirstChild("R51Pack")
		local Grab = t23.mod("Grab")

		if not R51Pack or not Grab or type(Grab.KINDS) ~= "table" then
			return t52
		end

		for _, child in ipairs(R51Pack:GetChildren()) do
			if child:IsA("Model") then
				local v542 = Grab.KINDS[child:GetAttribute("Kind") or ""]

				if type(v542) == "table" and v542.supply and p138[v542.supply] then
					table.insert(t52, child)
				end
			end
		end

		return t52
	end,
	have = function(p139)
		return #t50.tools(p139) + #t50.packed(p139)
	end,
	pull = function(p140)
		local v543 = t50.tools(p140)[1]

		if v543 then
			return v543
		end

		local v544 = t50.packed(p140)[1]

		if not v544 or v48("pull:" .. v183(v544)) then
			return nil
		end

		v48("pull:" .. v183(v544), 3)
		t23.fire("PackToBar", v544)

		for i = 1, 15 do
			task.wait(0.1)

			local v546 = t50.tools(p140)[1]

			if v546 then
				return v546
			end
		end

		return nil
	end
}

do
	t50.healing = function()
		local Supplies = t23.mod("Supplies")

		if Supplies then
			if type(Supplies.surgeBusy) == "function" then
				for _, v in ipairs({
					v64(),
					LocalPlayer
				}) do
					if not v then
						continue
					end

					local ok, result = pcall(Supplies.surgeBusy, v)

					if ok and result == true then
						return true
					end
				end

				return false
			end
		end

		return false
	end
end

do
	t50.useSupply = function(p141, p142)
		local v552 = v65()
		local v553 = v64()

		if not p141 or not v552 or not v553 or not (v552.Health > 0) or t22.down() then
			return false
		end

		t2.busyUntil = math.max(t2.busyUntil, os.clock() + 2.5)

		if v552.Sit then
			if workspace:GetAttribute("R51_DriverTools") ~= true then
				v552.Sit = false
				task.wait(0.25)
			end
		end

		local Tool = v553:FindFirstChildOfClass("Tool")

		if p141.Parent ~= v553 then
			pcall(v552.EquipTool, v552, p141)
			task.wait(0.25)
		end

		if p142 then
			t23.fire("SupplyUse", p141, p142)
		else
			t23.fire("SupplyUse", p141)
		end

		if Tool then
			if Tool ~= p141 then
				task.delay(2.5, function()
					local Backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
					local v556 = v65()
					local v557 = v64()

					if v556 and v557 and Tool.Parent == Backpack and not v557:FindFirstChildOfClass("Tool") then
						pcall(v556.EquipTool, v556, Tool)
					end
				end)
			end
		end

		return true
	end
end

t50.healNow = function(p143)
	local v558 = v65()
	local v559 = v64()

	if v558 and v559 then
		if v558.Health > 0 and not t22.down() then
			local v560 = v558.Health / math.max(v558.MaxHealth, 1) * 100

			if not p143 and v56(t3.healAt, 45) <= v560 then
				return false
			end

			if v560 >= 99.5 then
				return false, "You are already at full health."
			end

			if t50.healing() then
				return false, "You are already healing."
			end

			local v561 = v560 < 35 and {
				FirstAid = 1,
				SurgeInjector = 2,
				Bandage = 3
			} or {
				Bandage = 1,
				FirstAid = 2,
				SurgeInjector = 3
			}

			if v35("bandageFirst") then
				v561 = {
					Bandage = 1,
					FirstAid = 2,
					SurgeInjector = 3
				}
			end

			local v562 = true
			local Supplies = t23.mod("Supplies")

			if Supplies and type(Supplies.bandageTo) == "function" then
				local ok, result = pcall(Supplies.bandageTo, v558.Health, v558.MaxHealth)

				v562 = not ok or result ~= nil
			end

			local v566
			local n13 = 99

			if #t50.tools({
				FirstAid = true,
				Bandage = true,
				SurgeInjector = true
			}) == 0 then
				t50.pull(v560 < 35 and {
					FirstAid = true,
					SurgeInjector = true,
					Bandage = true
				} or {
					Bandage = true,
					FirstAid = true,
					SurgeInjector = true
				})
			end

			for _, v in ipairs(t50.tools({
				FirstAid = true,
				Bandage = true,
				SurgeInjector = true
			})) do
				local attribute = v:GetAttribute("R51Supply") or ""
				local v571 = v561[attribute] or 9

				if not (attribute ~= "Bandage" or v562) then
					v571 = 99
				end

				if v571 < n13 then
					v566 = v
					n13 = v571
				end
			end

			if not v566 then
				return false, "You have no bandages, first aid kits or adrenaline."
			end

			local Tool = v559:FindFirstChildOfClass("Tool")

			t2.busyUntil = math.max(t2.busyUntil, os.clock() + 3)

			if v558.Sit then
				if workspace:GetAttribute("R51_DriverTools") ~= true then
					v558.Sit = false
					task.wait(0.25)
				end
			end

			if v566.Parent ~= v559 then
				pcall(v558.EquipTool, v558, v566)
				task.wait(0.25)
			end

			t23.fire("SupplyUse", v566)

			local stats = t2.stats

			stats.heals += 1

			if Tool and Tool ~= v566 then
				task.delay(3.5, function()
					local Backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
					local v575 = v65()

					if v575 then
						if Tool.Parent == Backpack then
							pcall(v575.EquipTool, v575, Tool)
						end
					end
				end)
			end

			return true
		end
	end

	return false, "You can't heal right now."
end

do
	t50.healStep = function()
		if v48("heal") then
			return
		end

		if t50.healNow(false) then
			v48("heal", 5)
		end
	end
end

t50.credits = function()
	return (tonumber(v55("R51ReviveCredits")) or 0) + (v55("R51FreeRevive") == true and 1 or 0)
end

do
	t50.hasKit = function()
		if t50.credits() > 0 then
			return true
		end

		local Revive = t23.mod("Revive")

		if not Revive then
			return t50.have({
				FirstAid = true,
				Bandage = true
			}) > 0
		end

		if Revive.hasKit then
			local ok, result = pcall(Revive.hasKit, LocalPlayer)

			if ok then
				return result == true
			end
		end

		return t50.have({
			FirstAid = true,
			Bandage = true
		}) > 0
	end
end

t50.getUp = function(p144)
	if not t22.down() then
		return false, "You are not down."
	end

	if v55("R51DownDead") ~= nil then
		return false, "Too late to get up this time."
	end

	if not (p144 or t50.hasKit() or t50.have({
		FirstAid = true,
		Bandage = true
	}) ~= 0) then
		return false, "You need a bandage, first aid kit or a free revive."
	end

	if #t50.tools({
		FirstAid = true,
		Bandage = true
	}) == 0 then
		t50.pull({
			FirstAid = true,
			Bandage = true
		})
	end

	t23.fire("ReviveSelf")

	return true
end
t50.getUpStep = function()
	if not t22.down() then
		t50.downSince = nil

		return
	end

	if not t50.downSince then
		t50.downSince = os.clock()

		if v35("hookDown") and t21 then
			task.spawn(t21.send, "You Went Down", "You got knocked down on the road.", 15680580)
		end
	end

	if v48("getup") then
		return
	end

	v48("getup", 2.2)

	if t50.getUp(false) then
		local stats = t2.stats

		stats.getups += 1
	end
end
t50.reviveStep = function()
	if not t22.alive() or t22.down() then
		return
	end

	local v580 = v62()
	local v581
	local huge = math.huge

	for _, v in ipairs(t29.list({
		Revive = true
	}, nil)) do
		if t28.ready(v.prompt) then
			if v580 then
				local Magnitude = (v.pos - v580.Position).Magnitude

				if Magnitude < huge and Magnitude <= 400 then
					v581 = v
					huge = Magnitude
				end
			end
		end
	end

	if v581 then
		t29.note = "Reviving a crew mate"

		if t28.use(v581.prompt) then
			local stats = t2.stats

			stats.revives += 1
		end
	end
end

do
	t50.escapeStep = function()
		if v55("R51ChupaPin") == nil then
			t50.pinned = false

			return
		end

		if not t50.pinned then
			t50.pinned = true

			local stats = t2.stats

			stats.escapes += 1

			if v35("hookDown") and t21 then
				task.spawn(t21.send, "Pinned Down", "A chupacabra pinned you. Mashing free.", 16096779)
			end
		end

		t23.fire("ChupaMash")
	end
end

t50.introStep = function()
	if type(v55("R51IntroPlay")) == "number" then
		if not (v55("R51IntroDone") == true or v48("intro", 3)) then
			t23.fire("IntroState", "skip")
		end
	end
end

local t53 = {
	cache = nil,
	cacheAt = 0,
	orig = nil,
	AA = nil,
	saved = nil,
	fighting = false,
	BOSSES = {
		Brute = true,
		Overseer = true,
		PatientZero = true,
		Worm = true,
		Lamplighter = true,
		Stiltwalker = true,
		GrinningMan = true,
		Bus = true,
		Ironback = true
	},
	NOT = {
		Car = true,
		Relay = true,
		LabTube = true
	}
}

do
	t53.dmg = function()
		if t53.D == nil then
			local ok, result = pcall(function()
				return require(ReplicatedStorage:WaitForChild("GunKernel", 5):WaitForChild("Damageable", 5))
			end)

			t53.D = ok and type(result) == "table" and result or false
		end

		local D = t53.D or nil

		return D
	end
end

t53.isEnemy = function(p145)
	if p145 then
		if p145:IsA("Model") and p145.Parent then
			if Players:GetPlayerFromCharacter(p145) then
				return false
			end

			local R51Allies = workspace:FindFirstChild("R51Allies")

			if R51Allies then
				if p145:IsDescendantOf(R51Allies) then
					return false
				end
			end

			local attribute = p145:GetAttribute("DamageableType")

			if attribute == "Townsfolk" or p145:GetAttribute("R51Blocked") == true then
				return false
			end

			if attribute ~= "R51Target" then
				return true
			end

			local attribute2 = p145:GetAttribute("Kind")

			if type(attribute2) == "string" and attribute2 ~= "" then
				return not t53.NOT[attribute2]
			end

			local R51Enemies = workspace:FindFirstChild("R51Enemies")

			return R51Enemies ~= nil and p145:IsDescendantOf(R51Enemies)
		end
	end

	return false
end

do
	t53.health = function(p146)
		local attribute = p146:GetAttribute("Health")
		local attribute2 = p146:GetAttribute("MaxHealth")

		if type(attribute) == "number" then
			return attribute, type(attribute2) == "number" and attribute2 or attribute
		end

		local attribute3 = p146:GetAttribute("HP")
		local attribute4 = p146:GetAttribute("HPMax")

		if type(attribute3) == "number" then
			return attribute3, type(attribute4) == "number" and attribute4 or attribute3
		end

		local Humanoid = p146:FindFirstChildOfClass("Humanoid")

		if Humanoid then
			return Humanoid.Health, Humanoid.MaxHealth
		end

		return nil
	end
end

t53.bossIds = function()
	if not (t53.ids ~= nil or v48("bossIds", 10)) then
		local ids = {}

		pcall(function()
			local EnemyIndexConfig = require(ReplicatedStorage:FindFirstChild("Shared"):FindFirstChild("EnemyIndexConfig"))
			local LIST = EnemyIndexConfig.LIST or {}

			for _, v in ipairs(LIST) do
				if type(v) == "table" and v.boss == true then
					if type(v.id) == "string" then
						ids[v.id] = true
					end

					if type(v.model) == "string" then
						ids[v.model] = true
					end
				end
			end
		end)

		if next(ids) then
			t53.ids = ids
		end
	end

	local ids = t53.ids or {}

	return ids
end
t53.isBoss = function(p147)
	if p147:GetAttribute("CrewBig") == true then
		return true
	end

	local attribute = p147:GetAttribute("Kind")

	if type(attribute) == "string" and (t53.BOSSES[attribute] or t53.bossIds()[attribute]) then
		return true
	end

	if t53.bossIds()[p147.Name] then
		return true
	end

	local _, v609 = t53.health(p147)

	return v609 ~= nil and v609 >= 1500
end

do
	t53.name = function(p148)
		local attribute = p148:GetAttribute("Kind")
		local v611 = type(attribute) == "string"

		return (tostring(v611 and attribute ~= "" and attribute or p148.Name):gsub("^R51", ""):gsub("(%l)(%u)", "%1 %2"))
	end
end

do
	t53.dead = function(p149)
		local attribute = p149:GetAttribute("State")

		if attribute ~= "Dead" and attribute ~= "Dying" then
			if p149:GetAttribute("Dead") ~= true and p149:GetAttribute("R51Dust") ~= true then
				local v613 = t53.health(p149)

				return v613 ~= nil and v613 <= 0
			end
		end

		return true
	end
end

t53.list = function()
	if t53.cache and os.clock() - t53.cacheAt < 0.25 then
		return t53.cache
	end

	local cache = {}
	local t54 = {}
	local v616 = t53.dmg()

	if v616 and type(v616.GetAll) == "function" then
		local ok, result = pcall(v616.GetAll)

		if ok and type(result) == "table" then
			for _, v in pairs(result) do
				local Model = type(v) == "table" and v.Model

				if Model then
					if not (t54[Model] or not t53.isEnemy(Model) or t53.dead(Model)) then
						local v622 = true

						if type(v.IsAlive) == "function" then
							local ok2, result2 = pcall(v.IsAlive, v)

							v622 = not ok2 or result2 ~= false
						end

						if v622 then
							t54[Model] = true
							table.insert(cache, Model)
						end
					end
				end
			end
		end
	end

	for _, v in ipairs({
		"R51Enemies",
		"Zombies"
	}) do
		local v627 = workspace:FindFirstChild(v)
		local ipairs_ = ipairs
		local children = v627 and v627:GetChildren() or {}

		for _, child in ipairs_(children) do
			if child:IsA("Model") and not t54[child] then
				if t53.isEnemy(child) and not t53.dead(child) then
					t54[child] = true
					table.insert(cache, child)
				end
			end
		end
	end

	local now = os.clock()

	t53.cache = cache
	t53.cacheAt = now

	return cache
end
t53.weakList = function()
	if t53.wl and os.clock() - t53.wlAt < 0.5 then
		return t53.wl
	end

	local wl = {}

	for _, v in ipairs(CollectionService:GetTagged("R51WeakPoint")) do
		if v.Parent and v:IsDescendantOf(workspace) then
			if not CollectionService:HasTag(v, "R51Relay") and v56(v:GetAttribute("Health"), 1) > 0 then
				local Core = v:FindFirstChild("Core")

				if not Core or not Core:IsA("BasePart") then
					Core = v:IsA("BasePart") and v or v:IsA("Model") and v.PrimaryPart or v:FindFirstChildWhichIsA("BasePart", true)
				end

				if Core then
					table.insert(wl, {
						inst = v,
						part = Core
					})
				end
			end
		end
	end

	local now = os.clock()

	t53.wl = wl
	t53.wlAt = now

	return wl
end
t53.weakFor = function(p150)
	local v638 = t53.weakList()

	if #v638 == 0 then
		return nil
	end

	for _, v in ipairs(v638) do
		if not v.inst:IsDescendantOf(p150) then
			continue
		end

		return v.part
	end

	local ok, result = pcall(function()
		return p150:GetPivot().Position
	end)

	if not ok then
		return nil
	end

	local part
	local n14 = 70

	for _, v in ipairs(v638) do
		local Magnitude = (v.part.Position - result).Magnitude

		if Magnitude < n14 then
			part = v.part
			n14 = Magnitude
		end
	end

	return part
end
t53.part = function(p151, p152)
	local function v648(p153)
		return p153 and p153:IsA("BasePart") and p153.CanQuery ~= false
	end

	if p152 == nil then
		if (v35("aimWeak") or t3.fullFarm) and t53.isBoss(p151) then
			local v649 = t53.weakFor(p151)

			if v648(v649) then
				return v649
			end
		end
	end

	if (p152 or t3.aimPart) == "Head" then
		for _, v in ipairs({
			"Head",
			"Eyes",
			"EyeGlow",
			"Eye",
			"LensGlow"
		}) do
			local v652 = p151:FindFirstChild(v, true)

			if not v648(v652) then
				continue
			end

			return v652
		end
	end

	for _, v in ipairs({
		"UpperTorso",
		"Torso",
		"HumanoidRootPart",
		"RootPart",
		"Body"
	}) do
		local v655 = p151:FindFirstChild(v, true)

		if not v648(v655) then
			continue
		end

		return v655
	end

	if v648(p151.PrimaryPart) then
		return p151.PrimaryPart
	end

	local BasePart = p151:FindFirstChildWhichIsA("BasePart", true)
	local v657 = v648(BasePart) and BasePart or nil

	return v657
end
t53.visible = function(p154, p155, p156)
	local raycastParams = RaycastParams.new()

	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.FilterDescendantsInstances = {
		LocalPlayer.Character,
		workspace.CurrentCamera
	}

	local hit = workspace:Raycast(p154, p155.Position - p154, raycastParams)

	return not hit or hit.Instance:IsDescendantOf(p156)
end
t53.target = function(p157, p158)
	local v660
	local huge = math.huge
	local v662 = math.rad(v56(t3.aimFov, 25))
	local v663 = v56(t3.aimDist, 600)

	for _, v in ipairs(t53.list()) do
		local v666 = t53.part(v)

		if v666 then
			local v667 = v666.Position - p157
			local Magnitude = v667.Magnitude

			if Magnitude > 0.5 then
				if Magnitude <= v663 then
					local v669 = math.acos(math.clamp(p158:Dot(v667.Unit), -1, 1))

					if v669 <= v662 and (not v35("aimWalls") or t53.visible(p157, v666, v)) then
						local v670 = v669 * 50 + Magnitude * 0.02
						local targetPriority = t3.targetPriority or "Closest"

						if targetPriority == "Bosses First" and t53.isBoss(v) then
							v670 -= 1000
						elseif targetPriority == "Lowest Health" then
							v670 += (t53.health(v) or 0) * 0.001
						elseif targetPriority == "Highest Health" then
							v670 -= (t53.health(v) or 0) * 0.001
						end

						if v670 < huge then
							v660 = v666
							huge = v670
						end
					end
				end
			end
		end
	end

	return v660
end
t53.closest = function(p159, p160, p161)
	local v672
	local huge = math.huge

	for _, v in ipairs(t53.list()) do
		local v676 = t53.part(v)

		if v676 then
			local Magnitude = (v676.Position - p159).Magnitude

			if Magnitude <= p160 and Magnitude < huge and (not p161 or t53.visible(p159, v676, v)) then
				v672 = v676
				huge = Magnitude
			end
		end
	end

	return v672, huge
end
t53.PRIORITY = {
	"Closest",
	"Lowest Health",
	"Highest Health",
	"Bosses First"
}
t53.rank = function(p162, p163)
	local targetPriority = t3.targetPriority or "Closest"

	if targetPriority == "Lowest Health" then
		local v679 = t53.health(p162)

		return (v679 or 1000000) + p163 * 0.01
	end

	if targetPriority == "Highest Health" then
		return -(t53.health(p162) or 0) + p163 * 0.01
	end

	if targetPriority == "Bosses First" then
		return (t53.isBoss(p162) and 0 or 1000000) + p163
	end

	return p163
end
t53.pick = function(p164, p165, p166)
	local v680
	local huge = math.huge
	local v682

	for _, v in ipairs(t53.list()) do
		local v685 = t53.part(v)

		if v685 then
			local Magnitude = (v685.Position - p164).Magnitude

			if Magnitude <= p165 then
				local v687 = t53.rank(v, Magnitude)

				if v687 < huge and (not p166 or t53.visible(p164, v685, v)) then
					v680 = v685
					huge = v687
					v682 = Magnitude
				end
			end
		end
	end

	return v680, v682
end
t53.auraOn = function()
	return v35("killAura") or t53.fighting or v35("hunt")
end
t53.auraTarget = function()
	local v688 = v62()
	local Position = v688 and v688.Position

	Position = Position or workspace.CurrentCamera and workspace.CurrentCamera.CFrame.Position

	if Position then
		return t53.pick(Position, v56(t3.auraRange, 250), v35("aimWalls"))
	end

	return nil
end
t53.nearest = function()
	local v690 = v62()

	if not v690 then
		return nil
	end

	local v691
	local huge = math.huge

	for _, v in ipairs(t53.list()) do
		local v695 = v177(v)

		if v695 then
			local Magnitude = (v695 - v690.Position).Magnitude

			if Magnitude < huge then
				v691 = v
				huge = Magnitude
			end
		end
	end

	return v691, huge
end
t53.hook = function()
	if t53.orig then
		return true
	end

	local AimAssist = t23.mod("AimAssist")

	if not AimAssist or type(AimAssist.bend) ~= "function" then
		return false
	end

	t53.AA = AimAssist
	t53.orig = AimAssist.bend
	AimAssist.bend = function(p167, p168)
		if t2.alive then
			if t3.silentAim or t53.auraOn() then
				if typeof(p167) == "Vector3" then
					local ok, result = pcall(function()
						local v700 = t53.auraOn() and t53.auraTarget()

						v700 = v700 or nil

						if not v700 then
							if t3.silentAim then
								local Position = workspace.CurrentCamera.CFrame.Position
								local v702 = p167 - Position

								if v702.Magnitude < 0.5 then
									return nil
								end

								v700 = t53.target(Position, v702.Unit)
							end
						end

						return v700 and v700.Position or nil
					end)

					if ok and result then
						return result
					end
				end
			end
		end

		return t53.orig(p167, p168)
	end

	return true
end
t53.unhook = function()
	if t53.AA and t53.orig then
		t53.AA.bend = t53.orig
	end

	t53.orig = nil
end
t53.ASSIST = {
	"R51_AimAssist",
	"R51_AimAssistMouse",
	"R51_AimAssistMouseStuds",
	"R51_AimAssistGamepad",
	"R51_AimAssistGamepadStuds",
	"R51_AimAssistTouch",
	"R51_AimAssistTouchStuds",
	"R51_AimAssistRange",
	"R51_GunRange",
	"R51_ShotgunRange"
}

do
	t53.applyAttrs = function()
		local v703 = v35("aimAssist")

		v703 = v703 or v35("longRange")

		if v703 and not t53.saved then
			t53.saved = {}

			for _, v in ipairs(t53.ASSIST) do
				t53.saved[v] = {
					v = workspace:GetAttribute(v)
				}
			end
		end

		if not t53.saved then
			return
		end

		local function v706(p169, p170)
			if p170 == nil then
				p170 = t53.saved[p169] and t53.saved[p169].v
			end

			if workspace:GetAttribute(p169) ~= p170 then
				workspace:SetAttribute(p169, p170)
			end
		end

		local v707 = v56(t3.aimPower, 6)

		if v35("aimAssist") then
			v706("R51_AimAssist", true)
			v706("R51_AimAssistMouse", v707)
			v706("R51_AimAssistMouseStuds", v707 * 1.6)
			v706("R51_AimAssistGamepad", v707 * 1.5)
			v706("R51_AimAssistGamepadStuds", v707 * 2)
			v706("R51_AimAssistTouch", v707 * 1.8)
			v706("R51_AimAssistTouchStuds", v707 * 2.2)
			v706("R51_AimAssistRange", 1500)

			if v35("longRange") then
				v706("R51_GunRange", 3000)
				v706("R51_ShotgunRange", 450)
			else
				v706("R51_GunRange", nil)
				v706("R51_ShotgunRange", nil)
			end
		else
			for _, v in ipairs({
				"R51_AimAssist",
				"R51_AimAssistMouse",
				"R51_AimAssistMouseStuds",
				"R51_AimAssistGamepad",
				"R51_AimAssistGamepadStuds",
				"R51_AimAssistTouch",
				"R51_AimAssistTouchStuds",
				"R51_AimAssistRange"
			}) do
				v706(v, nil)
			end

			if v35("longRange") then
				v706("R51_GunRange", 3000)
				v706("R51_ShotgunRange", 450)
			else
				local v710 = v706
				local s3 = "R51_GunRange"
				local v712

				v710(s3, v712)
				v706("R51_ShotgunRange", nil)
			end
		end

		if not v703 then
			t53.saved = nil
		end
	end
end

local function v713()
	local ok, result = pcall(function()
		return getrenv()._G
	end)

	if ok then
		if type(result) == "table" then
			return result
		end
	end

	return _G
end

local t55 = {
	get = function(p171, p172)
		local Config = t23.mod("Config")

		if Config then
			if type(Config.get) == "function" then
				local ok, result = pcall(Config.get, p171)

				if ok and result ~= nil then
					return result
				end
			end
		end

		return p172
	end,
	const = function(p173, p174)
		local Config = t23.mod("Config")

		if Config and Config[p173] ~= nil then
			return Config[p173]
		end

		return p174
	end
}

local function v721(p175, p176)
	local u722 = true
	local connection = RunService.Heartbeat:Connect(function()
		if not u722 then
			return
		end

		local v724 = v62()

		if not v724 then
			return
		end

		pcall(function()
			local v725 = p175()

			if v725 then
				v724.CFrame = v725

				local Parent = p176 and p176.Parent

				v724.AssemblyLinearVelocity = Parent and p176.AssemblyLinearVelocity or Vector3.zero
			end
		end)
	end)

	table.insert(t9, connection)

	local function v727()
		u722 = false
		connection:Disconnect()
	end

	return v727
end
local function v728()
	local v729 = v65()

	if v729 and v729.Sit then
		v729.Sit = false
		pcall(v729.ChangeState, v729, Enum.HumanoidStateType.Jumping)
		task.wait(0.2)
	end
end

local t56 = {
	note = "Idle",
	level = function()
		local v731 = t24.model()

		if not v731 then
			return nil
		end

		local attribute = v731:GetAttribute("Fuel")
		local attribute2 = v731:GetAttribute("FuelMax")

		if type(attribute) == "number" then
			return attribute, type(attribute2) == "number" and attribute2 > 0 and attribute2 or 100, v731:GetAttribute("FuelFree") == true
		end

		return nil
	end
}

do
	t56.pct = function()
		local v734, v735 = t56.level()

		return v734 and v734 / v735 * 100 or nil
	end
end

t56.text = function()
	local v736, v737, v738 = t56.level()

	if not v736 then
		return "Not on the road"
	end

	if v738 then
		return "Free fuel right now"
	end

	return math.floor(v736 + 0.5) .. " / " .. math.floor(v737 + 0.5) .. "  (" .. math.floor(v736 / v737 * 100 + 0.5) .. "%)"
end
t56.needs = function()
	local v739, v740, v741 = t56.level()

	if v739 then
		if not v741 then
			return v740 - v739 >= 1
		end
	end

	return false
end

do
	t56.low = function()
		local v742, v743, v744 = t56.level()

		if not v742 or v744 then
			return false
		end

		return v742 / v743 * 100 <= v56(t3.refuelAt, 60) and v743 - v742 >= 1
	end
end

do
	t56.cap = function()
		local v745 = t24.model()
		local FuelCap = v745 and v745:FindFirstChild("FuelCap", true)

		return FuelCap and FuelCap:IsA("BasePart") and FuelCap or nil
	end
end

do
	t56.cans = function()
		return t50.tools({
			GasCan = true
		})
	end
end

do
	local function canCount()
		return t50.have({
			GasCan = true
		})
	end

	t56.canCount = canCount
end

t56.nextCan = function()
	return t50.pull({
		GasCan = true
	})
end

do
	local function rvSpeed()
		local v749 = t24.model()
		local attribute = v749 and v749:GetAttribute("Speed")

		if type(attribute) == "number" then
			return math.abs(attribute)
		end

		return t24.speed()
	end

	t56.rvSpeed = rvSpeed
end

t56.parked = function()
	local v751 = t24.model()

	if v751 then
		return t56.rvSpeed() <= 1.5 and v56(v751:GetAttribute("TargetSpeed"), 0) <= 0.5
	end

	return false
end

do
	t56.pumpBody = function(p177)
		local Parent = p177.Parent

		for i = 1, 6 do
			if not Parent or Parent == workspace then
				break
			end

			local PumpBody = Parent:FindFirstChild("PumpBody", true)

			if PumpBody and PumpBody:IsA("BasePart") then
				return PumpBody
			end

			Parent = Parent.Parent
		end

		return nil
	end
end

t56.pumps = function()
	local t57 = {}

	for k in pairs(t28.all) do
		if k.Parent then
			if k.Name == "FillPrompt" and k.Enabled and k:IsDescendantOf(workspace) then
				local v757 = t56.pumpBody(k)

				if v757 then
					local Parent = v757.Parent and v757.Parent.Parent

					if Parent == nil or Parent:GetAttribute("Blown") == nil then
						table.insert(t57, {
							prompt = k,
							body = v757,
							pos = v757.Position,
							price = tonumber(v757:GetAttribute("FuelPrice")) or 0
						})
					end
				end
			end
		else
			t28.all[k] = nil
		end
	end

	return t57
end
t56.tries = function(p178)
	local v759 = t2.usedPrompts[p178]

	return v759 and v759.tries or 0
end

do
	t56.forward = function()
		local v760 = t24.chassis()

		if not v760 then
			return nil
		end

		local v761 = v67(v760.AssemblyLinearVelocity)

		if v761.Magnitude > 3 then
			return v761.Unit
		end

		local v762 = t24.model()
		local ok, result = pcall(v762.GetPivot, v762)
		local v765 = v67(ok and result.LookVector or v760.CFrame.LookVector)

		return v765.Magnitude > 0.1 and v765.Unit or nil
	end
end

t56.pumpAhead = function()
	local v766 = t24.pos()
	local v767 = t56.forward()

	if not v766 or not v767 then
		return nil
	end

	local v768
	local huge = math.huge

	for _, v in ipairs(t56.pumps()) do
		if t28.ready(v.prompt) and t56.tries(v.prompt) < 3 then
			local v772 = v67(v.pos - v766)
			local v773 = v772:Dot(v767)

			if v773 > -50 and v773 < 700 and (v772 - v767 * v773).Magnitude < 90 and v773 < huge then
				v768 = v
				huge = v773
			end
		end
	end

	return v768, huge
end
t56.pumpNear = function()
	local v774 = t24.pos()

	if not v774 then
		return nil
	end

	local v775
	local huge = math.huge

	for _, v in ipairs(t56.pumps()) do
		local Magnitude = (v.pos - v774).Magnitude

		if Magnitude < 78 then
			if Magnitude < huge and t28.ready(v.prompt) and t56.tries(v.prompt) < 3 then
				v775 = v
				huge = Magnitude
			end
		end
	end

	return v775
end
t56.nearestPump = function()
	local v780 = v62()
	local Position = t24.pos() or v780 and v780.Position

	if not Position then
		return nil
	end

	local v782
	local huge = math.huge

	for _, v in ipairs(t56.pumps()) do
		local Magnitude = (v.pos - Position).Magnitude

		if Magnitude < huge then
			v782 = v
			huge = Magnitude
		end
	end

	return v782, huge
end
t56.pumpNow = function()
	if not t56.needs() then
		return false, "The tank is already full."
	end

	if t56.rvSpeed() > 2 then
		return false, "Stop the RV next to a gas pump first."
	end

	local v787 = t56.pumpNear()

	if not v787 then
		return false, "Stop the RV next to a gas pump first."
	end

	if v787.price > 0 and t23.cash() < v787.price then
		return false, "You don't have enough cash for gas."
	end

	t56.note = "Filling up at the pump"
	t2.busyUntil = math.max(t2.busyUntil, os.clock() + 5)
	v728()

	if not t28.use(v787.prompt) then
		return false, "Could not reach the pump."
	end

	local stats = t2.stats

	stats.pumps += 1
	task.delay(3.5, function()
		if not (not t2.alive or v35("autoDrive") or t24.onBoard()) then
			t24.goInside()
		end
	end)

	return true
end

do
	t56.pumpStep = function()
		if not t22.alive() or t22.down() then
			return
		end

		local v789 = t56.pct()

		if v789 and not (v789 >= 97) then
			if t56.needs() then
				if t56.rvSpeed() > 2 or v48("pumpAuto") then
					return
				end

				if t56.pumpNear() then
					v48("pumpAuto", 7)
					t56.pumpNow()

					return
				end

				return
			end
		end
	end
end

do
	t56.pour = function(p179)
		local v790 = t56.cap()
		local v791 = t24.chassis()
		local v792 = v65()
		local v793 = v64()

		if not v790 or not v791 or not v792 or not v793 or not (v792.Health > 0) or t22.down() then
			return false, "Could not reach the fuel cap."
		end

		if not t56.needs() then
			return false, "The tank is already full."
		end

		t56.note = "Pouring a gas can"
		t2.busyUntil = math.max(t2.busyUntil, os.clock() + 4.5)
		v728()

		local v794 = t56.level()
		local v795 = v721(function()
			if not v790.Parent or not v791.Parent then
				return nil
			end

			local v796 = v67(v790.Position - v791.Position)

			if v796.Magnitude < 0.5 then
				v796 = v67(v791.CFrame.RightVector)
			end

			local v797 = v790.Position + v796.Unit * 2.5

			return CFrame.lookAt(v797, Vector3.new(v790.Position.X, v797.Y, v790.Position.Z))
		end, v791)
		local ok = pcall(function()
			task.wait(0.15)

			if p179.Parent ~= v793 then
				v792:EquipTool(p179)
				task.wait(0.3)
			end

			t23.fire("SupplyUse", p179)
			task.wait(2.3)
		end)

		v795()

		local stats = t2.stats

		stats.teleports += 1

		local v800 = t56.level()
		local v801 = ok and (v800 and v794 and v800 > v794 + 0.5 or p179.Parent == nil)

		if v801 then
			local stats2 = t2.stats

			stats2.cans += 1
		end

		t24.goInside()
		t56.note = v801 and "Poured a gas can" or "The pour did not go through"

		if not v801 then
			return false, "The pour did not go through."
		end

		return true
	end
end

t56.pourNow = function()
	local v803 = t56.nextCan()

	if v803 then
		return t56.pour(v803)
	end

	return false, "You have no gas cans."
end
t56.canStep = function()
	if not t22.alive() or t22.down() then
		return
	end

	if not t56.low() then
		t56.note = "Tank is fine"

		return
	end

	if v48("pour") then
		return
	end

	local v804 = t56.nextCan()

	if v804 then
		v48("pour", 4)
		t56.pour(v804)

		return
	end

	if v35("grabGasCans") and t29.canLeave() then
		local v805 = t29.nearest({
			["Gas Cans"] = true
		}, v56(t3.lootRange, 150))

		if v805 then
			t56.note = "Grabbing a gas can"

			if t28.use(v805.prompt) then
				local stats = t2.stats

				stats.loot += 1
			end

			return
		end
	end

	t56.note = "Low on fuel and no gas cans"
end
t56.siphons = function()
	local t58 = {}
	local v808 = t24.pos()

	if not v808 then
		return t58
	end

	local v809 = v56(t55.get("SiphonReach", 45), 45) - 4

	for k in pairs(t28.all) do
		if k.Parent then
			if k.Enabled and k:IsDescendantOf(workspace) and t29.kind(k) == "Siphon" and not t28.blocked(k) then
				local v811 = t28.pos(k)

				if v811 and (v811 - v808).Magnitude <= v809 then
					table.insert(t58, {
						prompt = k,
						pos = v811
					})
				end
			end
		else
			t28.all[k] = nil
		end
	end

	return t58
end
t56.siphonNow = function()
	if not t56.needs() then
		return false, "The tank is already full."
	end

	if t56.rvSpeed() > 2 then
		return false, "Stop the RV next to a car first."
	end

	local v812 = v62()
	local v813
	local huge = math.huge

	for _, v in ipairs(t56.siphons()) do
		if t28.ready(v.prompt) then
			local Magnitude = v812 and (v.pos - v812.Position).Magnitude or 0

			if Magnitude < huge then
				v813 = v
				huge = Magnitude
			end
		end
	end

	if not v813 then
		return false, "No car to siphon near the RV."
	end

	t56.note = "Siphoning fuel from a car"
	t2.busyUntil = math.max(t2.busyUntil, os.clock() + 4)
	v728()

	if not t28.use(v813.prompt) then
		return false, "Could not reach the car."
	end

	local stats = t2.stats

	stats.siphons += 1
	task.delay(3, function()
		if not (not t2.alive or v35("autoDrive") or t24.onBoard()) then
			t24.goInside()
		end
	end)

	return true
end
t56.siphonStep = function()
	if t22.alive() then
		if not t22.down() and t56.low() then
			if t56.rvSpeed() > 2 or v48("siphon") then
				return
			end

			if #t56.siphons() == 0 then
				return
			end

			v48("siphon", 3.5)
			t56.siphonNow()

			return
		end
	end
end
t56.isBody = function(p180)
	return p180 ~= nil and p180:IsA("Model") and (CollectionService:HasTag(p180, "R51Corpse") or p180:GetAttribute("Kind") == "Corpse")
end

do
	t56.drum = function()
		local R51Vehicles = workspace:FindFirstChild("R51Vehicles")

		if not R51Vehicles then
			return nil
		end

		for _, v in ipairs(CollectionService:GetTagged("R51Grinder")) do
			if v:IsA("Model") and v:IsDescendantOf(R51Vehicles) then
				return v
			end
		end

		local v822 = t24.model()
		local FuelDrum = v822 and v822:FindFirstChild("FuelDrum", true)

		return FuelDrum and FuelDrum:IsA("Model") and FuelDrum or nil
	end
end

t56.mouth = function(p181)
	local Body = p181:FindFirstChild("Body")
	local HopperMouth = Body and Body:FindFirstChild("HopperMouth")

	if HopperMouth and HopperMouth:IsA("Attachment") then
		return HopperMouth.WorldPosition
	end

	return v177(p181)
end

do
	t56.packedBodies = function()
		local t59 = {}
		local R51Pack = LocalPlayer:FindFirstChild("R51Pack")
		local children = R51Pack and R51Pack:GetChildren() or {}

		for _, child in ipairs(children) do
			if t56.isBody(child) then
				table.insert(t59, child)
			end
		end

		return t59
	end
end

do
	local function bodies(p182)
		local t60 = {}
		local v833 = t29.anchor()
		local R51Pack = LocalPlayer:FindFirstChild("R51Pack")

		for _, v in ipairs(CollectionService:GetTagged("R51Corpse")) do
			if v:IsA("Model") and v:IsDescendantOf(workspace) and (not R51Pack or not v:IsDescendantOf(R51Pack)) and not v:GetAttribute("CarriedBy") and not v:GetAttribute("NoPack") then
				local v837 = v177(v)

				if v837 and (not p182 or not v833 or (v837 - v833).Magnitude <= p182) and not v48("body:" .. v183(v)) then
					table.insert(t60, {
						model = v,
						pos = v837
					})
				end
			end
		end

		return t60
	end

	t56.bodies = bodies
end

t56.burnWanted = function()
	if not t56.needs() then
		return false
	end

	local v838 = t56.pct()

	return v838 ~= nil and v838 <= v56(t3.burnBelow, 90)
end

do
	t56.feedNow = function()
		local v839 = t56.drum()

		if not v839 then
			return false, "This RV has no fuel drum."
		end

		local v840 = t56.packedBodies()

		if #v840 == 0 then
			return false, "No dead bodies in your backpack."
		end

		if not t56.needs() then
			return false, "The tank is already full."
		end

		local v841 = t24.chassis()

		if not v841 then
			return false, "Get on the road first."
		end

		t56.note = "Burning dead bodies for fuel"
		t2.busyUntil = math.max(t2.busyUntil, os.clock() + 2 + #v840 * 0.6)
		v728()

		local v842 = v721(function()
			if not v839.Parent or not v841.Parent then
				return nil
			end

			local v843 = t56.mouth(v839)

			if not v843 then
				return nil
			end

			local v844 = v67(v843 - v841.Position)
			local v845 = v843 + (v844.Magnitude > 0.5 and v844.Unit or v67(v841.CFrame.RightVector)) * 3 + Vector3.new(0, 1, 0)

			return CFrame.lookAt(v845, Vector3.new(v843.X, v845.Y, v843.Z))
		end, v841)
		local n15 = 0

		pcall(function()
			task.wait(0.2)

			for i, v in ipairs(v840) do
				if i > 8 or not t56.needs() then
					break
				end

				if v.Parent then
					t23.fire("PackTake", "feed", v839, v)
					n15 += 1
					task.wait(0.55)
				end
			end
		end)
		v842()

		local stats = t2.stats

		stats.teleports += 1

		local stats2 = t2.stats

		stats2.bodies += n15
		t24.goInside()

		local note = n15 > 0

		if note then
			note = "Burned " .. n15 .. " bod" .. (n15 == 1 and "y" or "ies")
		end

		t56.note = note or "Could not burn bodies"

		return n15 > 0
	end
end

t56.bodyStep = function()
	if t22.alive() then
		if not t22.down() and t56.burnWanted() and t56.drum() then
			if #t56.packedBodies() > 0 then
				if not v48("feedBodies", 3) then
					t56.feedNow()
				end

				return
			end

			if not t29.canLeave() or t32.full() then
				return
			end

			local v852 = v62()
			local v853
			local huge = math.huge

			for _, v in ipairs(t56.bodies(v56(t3.lootRange, 150))) do
				local Magnitude = v852 and (v.pos - v852.Position).Magnitude or 0

				if Magnitude < huge then
					v853 = v
					huge = Magnitude
				end
			end

			if not v853 then
				return
			end

			local v858 = "body:" .. v183(v853.model)

			if not v50(v858, 3, 120) then
				v48(v858, 120)

				return
			end

			v48(v858, 2)
			t56.note = "Picking up a dead body for fuel"
			t2.busyUntil = math.max(t2.busyUntil, os.clock() + 1.5)
			t26.near(v853.pos, 3)
			task.wait(0.15)
			t23.fire("PackStash", v853.model)
			t29.away = not t24.onBoard()

			return
		end
	end
end

local t61 = {
	note = "Idle",
	use = function(p183)
		local v860 = v65()
		local v861 = v64()

		if not v860 or not v861 or not (v860.Health > 0) or t22.down() then
			return false, "You can't use a kit right now."
		end

		local v862, v863 = t24.health()

		if v862 and v863 - 0.5 <= v862 then
			return false, "The RV has no damage."
		end

		t2.busyUntil = math.max(t2.busyUntil, os.clock() + 4)
		v728()

		if not t24.onBoard() then
			t24.goInside()
			task.wait(0.25)
		end

		if p183.Parent ~= v861 then
			pcall(v860.EquipTool, v860, p183)
			task.wait(0.3)
		end

		t23.fire("SupplyUse", p183)

		local stats = t2.stats

		stats.kits += 1

		return true
	end
}

do
	t61.useNow = function()
		local v865 = t50.pull({
			RepairKit = true
		})

		if v865 then
			return t61.use(v865)
		end

		return false, "You have no repair kits."
	end
end

t61.step = function()
	local v866, v867 = t24.health()

	if not v866 or v867 - 0.5 <= v866 then
		return
	end

	if v56(t3.kitAt, 60) < v866 / v867 * 100 or v48("kit") then
		return
	end

	local v868 = t50.pull({
		RepairKit = true
	})

	if not v868 then
		return
	end

	v48("kit", 4)
	t61.use(v868)
end

local t62

do
	t62 = {
		energyLeft = function()
			local Supplies = t23.mod("Supplies")

			if not Supplies or type(Supplies.energyLeft) ~= "function" then
				return 0
			end

			local n16 = 0

			for _, v in ipairs({
				v64(),
				LocalPlayer
			}) do
				if v then
					local ok, result = pcall(Supplies.energyLeft, v)

					if ok and type(result) == "number" and n16 < result then
						n16 = result
					end
				end
			end

			return n16
		end
	}
end

do
	t62.energyStep = function()
		if not t22.alive() or t22.down() or v48("energy") then
			return
		end

		local v876 = v65()

		if v876 and v876.Sit or t62.energyLeft() > 0 then
			return
		end

		local v877 = v62()

		if not v877 or not t53.closest(v877.Position, v56(t3.energyRange, 80), false) then
			return
		end

		local v878 = t50.pull({
			EnergyDrink = true
		})

		if not v878 then
			return
		end

		v48("energy", 6)

		if t50.useSupply(v878) then
			local stats = t2.stats

			stats.drinks += 1
		end
	end
end

do
	t62.throwTarget = function()
		local v880 = v62()

		if not v880 then
			return nil
		end

		local v881
		local huge = math.huge

		for _, v in ipairs(t53.list()) do
			if t53.isBoss(v) then
				local v885 = t53.part(v, "Body")

				if v885 then
					local Magnitude = (v885.Position - v880.Position).Magnitude

					if Magnitude >= 10 and Magnitude <= v56(t3.throwRange, 60) and Magnitude < huge then
						v881 = v885
						huge = Magnitude
					end
				end
			end
		end

		return v881, huge
	end
end

t62.throwStep = function()
	if not t22.alive() or t22.down() or v48("throw") then
		return
	end

	local v887 = v65()

	if v887 and v887.Sit then
		if workspace:GetAttribute("R51_DriverTools") ~= true then
			return
		end
	end

	local v888, v889 = t62.throwTarget()

	if not v888 then
		return
	end

	local v890 = t50.pull({
		Dynamite = true,
		Molotov = true
	})

	if not v890 then
		return
	end

	v48("throw", 3)

	local v891 = v62()
	local v892 = v888.Position + Vector3.new(0, v889 * 0.12, 0) - v891.Position

	if v892.Magnitude > 0.5 and t50.useSupply(v890, v892.Unit) then
		local stats = t2.stats

		stats.throws += 1
	end
end
t62.chipStep = function()
	if not t22.alive() or t22.down() or v48("chip") then
		return
	end

	local v894 = v65()

	if v894 and v894.Sit then
		return
	end

	if t23.scrap() <= v56(t3.upgradeKeep, 0) then
		return
	end

	for k in pairs(t28.all) do
		if not k.Parent or k.Name ~= "ScrapChipPrompt" or not k.Enabled or not k:IsDescendantOf(workspace) or not t28.ready(k) then
			continue
		end

		v48("chip", 2)

		if t28.use(k) then
			local stats = t2.stats

			stats.chips += 1
			t24.goInside()
		end

		return
	end
end

local t63

t63 = {
	note = "Idle",
	pick = nil,
	names = function()
		if t63.map == nil then
			local WeaponNames = t23.mod("WeaponNames")
			local map = {}
			local back = {}

			if WeaponNames and type(WeaponNames.MAP) == "table" then
				for k, v in pairs(WeaponNames.MAP) do
					map[k] = v
					back[v] = back[v] or k
				end
			end

			t63.map = map
			t63.back = back
		end

		return t63.map, t63.back
	end,
	info = function(p184)
		if p184 and p184:IsA("Tool") then
			if p184:GetAttribute("R51Supply") == nil and p184:GetAttribute("R51Hammer") == nil and p184.Name ~= "Backpack" then
				local v903, v904 = t63.names()
				local attribute = p184:GetAttribute("WeaponName") or v904[p184.Name] or p184.Name
				local Loadout = t23.mod("Loadout")
				local Ammo = t23.mod("Ammo")
				local GunBalance = t23.mod("GunBalance")
				local v909

				if Loadout and type(Loadout.classOf) == "function" then
					local ok, result = pcall(Loadout.classOf, attribute)

					v909 = ok and result or nil
				end

				local v912 = GunBalance and type(GunBalance.DAMAGE) == "table" and tonumber(GunBalance.DAMAGE[attribute]) or nil
				local v913

				if Ammo and type(Ammo.typeOf) == "function" then
					local ok, result = pcall(Ammo.typeOf, attribute)

					v913 = ok and result or nil
				end

				if not v909 and (v912 or v913) then
					v909 = "primary"
				end

				if v909 then
					return {
						tool = p184,
						name = attribute,
						label = v903[attribute] or p184.Name,
						cls = v909,
						ammo = v913,
						dmg = v912 or v909 == "melee" and 30 or 25
					}
				end

				return nil
			end
		end

		return nil
	end
}

do
	t63.unlimited = function()
		local Ammo = t23.mod("Ammo")

		if not Ammo or type(Ammo.enabled) ~= "function" then
			return false
		end

		local ok, result = pcall(Ammo.enabled)

		return ok and result == false
	end
end

t63.rounds = function(p185)
	if p185.cls == "melee" or not p185.ammo or t63.unlimited() then
		return math.huge
	end

	local EquippedWeaponController = v713().EquippedWeaponController

	if type(EquippedWeaponController) == "table" and EquippedWeaponController.IsEquipped and p185.tool.Parent == v64() and type(EquippedWeaponController.Ammo) == "table" then
		local v920 = v56(EquippedWeaponController.Ammo.Clip, 0)
		local n17 = 0

		if type(EquippedWeaponController.ReserveRounds) == "function" then
			local ok, result = pcall(EquippedWeaponController.ReserveRounds, EquippedWeaponController)

			n17 = ok and v56(result, 0) or 0
		end

		return v920 + n17
	end

	local Ammo = t23.mod("Ammo")
	local v925 = v56(LocalPlayer:GetAttribute("R51Ammo_" .. p185.ammo), 0)
	local n18 = 0

	if Ammo and type(Ammo.clipAttr) == "function" then
		local ok, result = pcall(Ammo.clipAttr, p185.name)

		if ok then
			if type(result) == "string" then
				n18 = v56(LocalPlayer:GetAttribute(result), v56(p185.tool:GetAttribute(result), 0))
			end
		end
	end

	return n18 + v925
end
t63.list = function()
	local t64 = {}

	for _, v in ipairs({
		v64(),
		LocalPlayer:FindFirstChildOfClass("Backpack")
	}) do
		local ipairs_ = ipairs
		local children = v and v:GetChildren() or {}

		for _, child in ipairs_(children) do
			local v936 = t63.info(child)

			if v936 then
				v936.rounds = t63.rounds(v936)
				table.insert(t64, v936)
			end
		end
	end

	return t64
end
t63.MELEE_RANGE = 12

do
	t63.score = function(p186, p187, p188)
		p186.rounds = p186.rounds or t63.rounds(p186)

		if p186.cls == "melee" then
			if t63.MELEE_RANGE < p187 then
				return nil
			end

			return p186.dmg * 0.6
		end

		if p186.rounds <= 0 then
			return nil
		end

		local dmg = p186.dmg

		if p186.ammo == "Explosive" then
			if p187 < 18 then
				return nil
			end

			dmg *= p188 and 1.8 or 0.9
		elseif p186.ammo == "Shells" then
			dmg *= p187 <= 30 and 1.4 or 0.45
		elseif p186.ammo == "Sniper" then
			local v938 = p187 < 25 and 0.7

			dmg *= v938 or 1.15
		end

		if p186.rounds < 6 then
			dmg *= 0.8
		end

		return dmg
	end
end

t63.best = function(p189, p190)
	local v939
	local n19 = -1
	local v941

	for _, v in ipairs(t63.list()) do
		if v.cls == "melee" and (not v941 or v941.dmg < v.dmg) then
			v941 = v
		end

		local v944 = t63.score(v, p189, p190)

		if v944 and n19 < v944 then
			v939 = v
			n19 = v944
		end
	end

	if v35("saveAmmo") and v941 and p189 <= t63.MELEE_RANGE and (not p190 or not v35("saveAmmoBoss")) then
		return v941
	end

	if not v939 and v941 then
		v939 = v941
	end

	return v939
end

do
	t63.held = function()
		local v945 = v64()
		local v946 = t63.info(v945 and v945:FindFirstChildOfClass("Tool"))

		if v946 then
			v946.rounds = t63.rounds(v946)
		end

		return v946
	end
end

do
	local function text()
		local t65 = {}

		for _, v in ipairs(t63.list()) do
			local v951 = v.cls == "melee" and "melee" or v.rounds == math.huge and "unlimited" or tostring(v.rounds) .. " rounds"

			table.insert(t65, (v.tool.Parent == v64() and "> " or "") .. v.label .. "  (" .. v951 .. ", " .. math.floor(v.dmg) .. " dmg)")
		end

		return #t65 > 0 and table.concat(t65, "\n") or "No weapons"
	end

	t63.text = text
end

local t66

do
	t66 = {
		nearRv = function(p191, p192)
			local v953 = t24.pos()

			if not v953 then
				return nil
			end

			local v954 = p191 or v56(t3.fightRange, 70)

			for _, v in ipairs(t53.list()) do
				local v957 = v177(v)

				if not v957 or not ((v957 - v953).Magnitude <= v954) or p192 and t53.isBoss(v) then
					continue
				end

				return v
			end

			return nil
		end,
		guns = function()
			local t67 = {}
			local GunBalance = t23.mod("GunBalance")
			local DAMAGE = GunBalance and type(GunBalance.DAMAGE) == "table" and GunBalance.DAMAGE or {}

			for _, v in ipairs({
				v64(),
				LocalPlayer:FindFirstChildOfClass("Backpack")
			}) do
				local ipairs_ = ipairs
				local children = v and v:GetChildren() or {}

				for _, child in ipairs_(children) do
					if child:IsA("Tool") and child:GetAttribute("R51Supply") == nil and child:GetAttribute("R51Hammer") == nil and child.Name ~= "Backpack" then
						table.insert(t67, {
							tool = child,
							dmg = tonumber(DAMAGE[child:GetAttribute("WeaponName") or child.Name]) or tonumber(DAMAGE[child.Name]) or 1
						})
					end
				end
			end

			table.sort(t67, function(p193, p194)
				return p193.dmg > p194.dmg
			end)

			return t67
		end,
		holding = function()
			local v967 = v64()
			local Tool = v967 and v967:FindFirstChildOfClass("Tool")

			return Tool ~= nil and Tool:GetAttribute("R51Supply") == nil
		end,
		driverTools = function(p195)
			local v969 = p195 and true or nil

			if workspace:GetAttribute("R51_DriverTools") ~= v969 then
				workspace:SetAttribute("R51_DriverTools", v969)
			end
		end,
		equipStep = function()
			if not (v35("autoEquip") or t53.fighting) then
				if t53.auraOn() then
					local v970 = t63.held()
					local note = v970

					if note then
						note = "Kill aura is using " .. v970.label .. (v970.cls ~= "melee" and v970.rounds ~= math.huge and "  (" .. tostring(v970.rounds) .. " rounds)" or "")
					end

					t63.note = note or "Kill aura uses the weapon in your hands, hold one"
				end

				return
			end

			if t22.alive() then
				if not t22.down() and not (os.clock() < t2.busyUntil) then
					local v972 = v64()
					local Tool = v972 and v972:FindFirstChildOfClass("Tool")

					if Tool and Tool:GetAttribute("R51Supply") ~= nil then
						return
					end

					local v974 = v65()

					if not v974 then
						return
					end

					if v974.Sit then
						if workspace:GetAttribute("R51_DriverTools") ~= true then
							return
						end
					end

					local v975 = v62()
					local v976
					local v977

					if v975 then
						v976, v977 = t53.closest(v975.Position, v56(t3.auraRange, 250), false)
					end

					local v978 = t63.held()
					local v979 = v978 ~= nil and v978.cls ~= "melee" and v978.rounds <= 0

					if not (v976 or v979) then
						if v978 then
							t63.note = "Holding " .. v978.label .. ", no enemies near"
						end

						return
					end

					local v980 = v977 or 40
					local Model = v976 and v976:FindFirstAncestorWhichIsA("Model")
					local v982 = Model ~= nil and t53.isBoss(Model)
					local v983 = t63.best(v980, v982)

					t63.pick = v983

					if not v983 then
						t63.note = "No weapon to use"

						return
					end

					t63.note = "Using " .. v983.label .. (v983.cls == "melee" and " (no gun ammo or enemy is close)" or "") .. (v979 and v983.tool.Parent ~= v972 and ", " .. v978.label .. " is out of ammo" or "")

					if v983.tool.Parent == v972 then
						if v979 then
							t63.note = v978.label .. " is out of ammo and nothing else to use"
						end

						return
					end

					local v984 = t63.held()

					if v984 then
						if v984.cls ~= "melee" then
							local v985 = t63.score(v984, v980, v982) or -1
							local v986 = t63.score(v983, v980, v982) or -1

							if v985 > 0 and v986 < v985 * 1.15 then
								return
							end
						end
					end

					if not v48("equipGun", 0.8) then
						pcall(v974.EquipTool, v974, v983.tool)
					end

					return
				end
			end
		end,
		stayStep = function()
			if not v35("stayOnRv") then
				return
			end

			if not t24.model() or t24.onBoard() or not t22.alive() or t22.down() then
				return
			end

			if t56.rvSpeed() < 8 or os.clock() < t2.busyUntil + 1 or v48("stayOn") then
				return
			end

			v48("stayOn", 1.5)
			t24.goInside()
		end
	}
end

local t68

do
	t68 = {
		note = "Off",
		want = nil,
		stopFor = nil,
		stopSince = nil,
		ignore = {},
		hooked = false,
		at = 0,
		live = false,
		slowSince = nil,
		backUntil = 0,
		turnUntil = 0,
		turnDir = 1,
		stucks = 0,
		chain = 0,
		lastStuck = 0,
		LIMIT = {
			pump = 45,
			loot = 60,
			trader = 25,
			fight = 90,
			revive = 30,
			junk = 40,
			gun = 20,
			safe = 30,
			fuel = 120,
			bodies = 30
		},
		LABELS = {
			pump = "Stopping at a gas pump",
			loot = "Stopping for loot",
			trader = "Stopping at a trader",
			fight = "Stopping to fight enemies",
			revive = "Stopping to revive a crew mate",
			junk = "Stopping to pack junk",
			gun = "Stopping for a better gun",
			safe = "Stopping to crack a safe",
			bodies = "Stopping to grab dead bodies for fuel",
			fuel = "Out of fuel, getting gas"
		},
		urgent = nil,
		extra = nil,
		FORKS = {
			"Stay On The Main Road",
			"Take Safe Side Roads",
			"Take Every Side Road (Even Dangerous)"
		},
		FORK_MODE = {
			["Stay On The Main Road"] = "main",
			["Take Safe Side Roads"] = "safe",
			["Take Side Roads Unless Dangerous"] = "safe",
			["Take Every Side Road (Even Dangerous)"] = "every",
			["Take Side Roads"] = "every"
		},
		seat = function()
			local v988 = t24.model()
			local DriverSeat = v988 and v988:FindFirstChild("DriverSeat", true)

			return DriverSeat and DriverSeat:IsA("BasePart") and DriverSeat or nil
		end
	}
end

do
	t68.seated = function()
		local v990 = v65()
		local v991 = t68.seat()

		return v990 ~= nil and v991 ~= nil and v990.SeatPart == v991
	end
end

t68.taken = function()
	local v992 = t68.seat()
	local Occupant

	if v992 and (v992:IsA("Seat") or v992:IsA("VehicleSeat")) then
		Occupant = v992.Occupant
	end

	return Occupant ~= nil and Occupant ~= v65()
end
t68.sit = function()
	local v994 = t68.seat()
	local v995 = v65()

	if not v994 or not v995 or not (v995.Health > 0) or t22.down() then
		return false, "You can't get in right now."
	end

	if t68.seated() then
		return true
	end

	if t68.taken() then
		t68.note = "Another player is driving"

		return false, "Another player is driving."
	end

	local DrivePrompt = v994:FindFirstChild("DrivePrompt", true)

	if not DrivePrompt or not DrivePrompt:IsA("ProximityPrompt") then
		local v997 = t24.model()

		DrivePrompt = v997 and v997:FindFirstChild("DrivePrompt", true)
	end

	if not DrivePrompt then
		return false, "Could not find the driver seat."
	end

	t68.note = "Getting in the driver seat"
	t26.place(v994.Position, v994.Position + v994.CFrame.LookVector * 5)
	task.wait(0.15)
	t28.press(DrivePrompt)

	for i = 1, 8 do
		task.wait(0.1)

		if not t68.seated() then
			continue
		end

		local stats = t2.stats

		stats.seats += 1

		return true
	end

	return false, "Could not get in the driver seat."
end

do
	t68.send = function(p196, p197, p198)
		return t23.fire("DriveInput", p196, p197, p198 == true)
	end
end

t68.plan = function()
	if t68.planMod == nil then
		local v1000 = t23.root()
		local Client = v1000 and v1000:FindFirstChild("Client")
		local Drive = Client and Client:FindFirstChild("Drive")
		local v1003 = false
		local result

		if Drive and Drive:IsA("ModuleScript") then
			v1003, result = pcall(require, Drive)
		end

		t68.planMod = v1003 and type(result) == "table" and result or false
	end

	local plan = t68.planMod and t68.planMod.plan

	if type(plan) ~= "table" then
		local R51Client = v713().R51Client

		plan = type(R51Client) == "table" and R51Client.plan or nil
	end

	return type(plan) == "table" and type(plan.forks) == "table" and plan or nil
end

do
	t68.fork = function(p199)
		local v1007 = t68.plan()
		local v1008 = v1007 and v1007.forks[p199]

		return type(v1008) == "table" and v1008 or nil
	end
end

t68.forkDanger = function(p200)
	local v1009 = t68.fork(p200)

	if v1009 then
		return v1009.danger == true
	end

	return true
end
t68.signMemo = {
	at = 0,
	id = nil,
	v = 0
}

do
	t68.signs = function()
		local v1010 = t24.model()
		local v1011 = t24.pos()
		local v1012 = t56.forward()

		if not v1010 or not v1011 or not v1012 then
			return 0
		end

		local attribute = v1010:GetAttribute("ForkId") or 0
		local signMemo = t68.signMemo

		if signMemo.id == attribute and os.clock() - signMemo.at < 1 then
			return signMemo.v
		end

		local v1015 = v1012:Cross(Vector3.yAxis)
		local n20 = 0

		for _, v in ipairs(CollectionService:GetTagged("R51ArrowBoard")) do
			if v:IsDescendantOf(workspace) then
				local v1019 = v177(v)
				local v1020 = v1019 and v67(v1019 - v1011)

				if v1020 and v1020.Magnitude < 650 and v1020:Dot(v1012) > -20 then
					local t69
					local t70

					for _, descendant in ipairs(v:GetDescendants()) do
						local v1025 = descendant:IsA("BasePart") and tonumber(descendant:GetAttribute("Seq")) or nil

						if v1025 and v1025 > 0 then
							if not t69 or v1025 < t69.s then
								t69 = {
									s = v1025,
									p = descendant.Position
								}
							end

							if not t70 or t70.s < v1025 then
								t70 = {
									s = v1025,
									p = descendant.Position
								}
							end
						end
					end

					if t69 and t70 and t69.s < t70.s then
						local v1026 = v67(t70.p - t69.p):Dot(v1015)

						if math.abs(v1026) > 0.2 then
							n20 += v1026 > 0 and 1 or -1
						end
					end
				end
			end
		end

		local v1027 = n20 > 0 and 1 or n20 < 0 and -1 or 0

		signMemo.at = os.clock()
		signMemo.id = attribute
		signMemo.v = v1027

		return v1027
	end
end

t68.locked = function(p201)
	local v1028 = t68.fork(p201)

	if v1028 then
		if type(v1028.lock) == "string" then
			local v1029 = t23.root()

			return not (v1029 and v1029:GetAttribute(v1028.lock) == true)
		end
	end

	return false
end

do
	t68.wantSide = function(p202, p203)
		if t68.locked(p202) then
			return false
		end

		local v1030 = t68.fork(p202)
		local v1031 = v1030 and t5.wantFork(v1030.kind)

		if v1031 ~= nil then
			return v1031
		end

		local v1032 = t24.model()
		local v1033 = v1032 and (v56(v1032:GetAttribute("ForkSide"), 1) < 0 and -1 or 1) or 1
		local v1034 = t68.signs()

		if v1034 ~= 0 then
			return v1034 == v1033
		end

		local v1035 = t68.FORK_MODE[p203 or t3.driveFork or ""] or "main"

		if v1035 == "every" then
			return true
		end

		return v1035 == "safe" and not t68.forkDanger(p202)
	end
end

t68.forkSteer = function()
	local v1036 = t24.model()
	local driveFork = t3.driveFork or "Stay On The Main Road"

	if not v1036 then
		return 0
	end

	local attribute = v1036:GetAttribute("ForkId") or 0

	if attribute == 0 then
		return 0
	end

	local v1039 = v56(v1036:GetAttribute("ForkSide"), 1) < 0 and -1 or 1
	local v1040 = v1036:GetAttribute("ForkChoice") == attribute
	local v1041 = t68.wantSide(attribute, driveFork)
	local v1042 = v56(v1036:GetAttribute("Lane"), 0)

	if v1041 and not v1040 then
		return v1039
	end

	if not v1041 and (v1040 or v1042 == v1039) then
		return -v1039
	end

	return 0
end

do
	t68.forkText = function()
		local v1043 = t24.model()
		local attribute = v1043 and v1043:GetAttribute("ForkId") or 0

		if attribute == 0 then
			return "None ahead"
		end

		local v1045 = v56(v1043:GetAttribute("ForkDist"), 0)
		local v1046 = v1043:GetAttribute("ForkChoice") == attribute
		local v1047 = t68.fork(attribute)
		local altTitle = v1047 and (v1047.altTitle or v1047.landmark) or "Side road"
		local v1049 = t68.signs()
		local v1050 = v56(v1043:GetAttribute("ForkSide"), 1) < 0 and -1 or 1
		local v1051 = t68.wantSide(attribute) and "taking it" or "staying on the main road"

		if v1049 ~= 0 then
			v1051 ..= v1049 == v1050 and " (signs point to it)" or " (signs point away)"
		end

		local v1052 = tostring(altTitle)
		local v1053 = t68.forkDanger(attribute) and " [DANGER]" or ""

		return v1052 .. v1053 .. "  ->  " .. v1051 .. (v1046 and " (in the exit lane)" or "") .. (v1045 > 0 and "  (" .. math.floor(v1045) .. " ft)" or "")
	end
end

do
	t68.lootPending = function()
		if not v35("autoLoot") then
			return false
		end

		for _, v in ipairs(t29.list(t29.wanted(), v56(t3.stopRange, 120))) do
			if t56.tries(v.prompt) < 3 then
				return true
			end
		end

		return false
	end
end

do
	t68.hook2 = function(p204, p205)
		if not p204 then
			return nil
		end

		local ok, result = pcall(p204, p205)

		if ok and type(result) == "string" then
			if (t68.ignore[result] or 0) < p205 then
				return result
			end
		end

		return nil
	end
end

do
	t68.reason = function()
		local now = os.clock()

		if v35("driveFight") then
			if (t68.ignore.fight or 0) < now and t66.nearRv(nil, true) then
				return "fight"
			end
		end

		local v1059 = t68.hook2(t68.urgent, now)

		if v1059 then
			return v1059
		end

		if v35("driveStopPump") then
			if (t68.ignore.pump or 0) < now and t68.stopFor == "pump" and t56.parked() and t56.pumpNear() then
				if (t56.pct() or 100) < 95 then
					return "pump"
				end
			end
		end

		if v35("driveStopPump") then
			if (t68.ignore.pump or 0) < now and t56.low() then
				local v1060, v1061 = t56.pumpAhead()

				if v1060 then
					local v1062 = t56.rvSpeed()

					if v1061 <= v1062 * v1062 / (2 * math.max(v56(t55.get("Brake", 22), 22), 5)) + 45 then
						return "pump"
					end
				end
			end
		end

		if v35("driveStopLoot") then
			if (t68.ignore.loot or 0) < now and t68.lootPending() then
				return "loot"
			end
		end

		local v1063 = t68.hook2(t68.extra, now)

		if v1063 then
			return v1063
		end

		if v35("driveStopTrader") then
			if (t68.ignore.trader or 0) < now and #t37.pending(v56(t3.stopRange, 120)) > 0 then
				return "trader"
			end
		end

		return nil
	end
end

t68.input = function()
	local v1064 = t24.model()

	if not v1064 then
		return nil
	end

	local v1065 = v56(v1064:GetAttribute("TargetSpeed"), 0)
	local want = t68.want

	if want == "brake" then
		if v1065 > 0.5 then
			return -1, 0, false
		end

		if v1065 < -0.3 then
			return 1, 0, false
		end

		return 0, 0, false
	end

	if want == "back" then
		return v1065 > -12 and -1 or 0, 0, false
	end

	if want ~= "go" then
		return nil
	end

	local v1067 = v56(t3.driveSpeed, 70)
	local n21 = 0

	if v1065 < v1067 - 1 then
		n21 = 1
	elseif v1067 + 2 < v1065 then
		n21 = -1
	end

	local v1069 = false

	if v35("driveBoost") and n21 >= 0 then
		local v1070 = t56.pct()

		v1069 = v1070 ~= nil and v1070 > v56(t3.boostAbove, 50)
	end

	if v35("fleeBoost") and t66.nearRv() then
		local v1071 = t56.pct()

		v1069 = v1071 ~= nil and v1071 > 25
	end

	if v1069 then
		n21 = 1
	end

	local v1072 = t68.forkSteer()

	if not (os.clock() < t68.turnUntil) then
		return n21, v1072, v1069
	end

	local v1073 = t56.pct()

	return 1, v1072 ~= 0 and v1072 or t68.turnDir, t68.chain >= 2 and v1073 ~= nil and v1073 > 15
end
t68.beat = function()
	if not t2.alive then
		return
	end

	if not v35("autoDrive") or not t68.want then
		if t68.live then
			t68.live = false

			if t68.seated() then
				t68.send(0, 0, false)
			end
		end

		return
	end

	local now = os.clock()

	if now - t68.at < 0.03 or not t68.seated() then
		return
	end

	t68.at = now

	local v1075, v1076, v1077 = t68.input()

	if v1075 then
		t68.send(v1075, v1076, v1077)
		t68.live = true
	end
end

do
	t68.hook = function()
		if t68.hooked then
			return
		end

		t68.hooked = true
		v38(RunService.Heartbeat, t68.beat)
	end
end

t68.step = function()
	if not t24.model() then
		t68.want = nil
		t68.note = "Waiting for a run"

		return
	end

	if not t22.alive() or t22.down() then
		t68.want = nil
		t68.note = "Waiting"

		return
	end

	local now = os.clock()
	local v1079 = t68.reason()

	t53.fighting = v1079 == "fight"

	if v1079 ~= t68.stopFor then
		t68.stopFor = v1079
		t68.stopSince = v1079 and now or nil

		if v1079 then
			local stats = t2.stats

			stats.stops += 1
		end
	end

	if v1079 then
		if (t68.LIMIT[v1079] or 60) < now - t68.stopSince then
			t68.ignore[v1079] = now + (v1079 == "pump" and 90 or 25)
			t53.fighting = false
			t68.stopFor = nil
			t68.stopSince = nil
			v1079 = nil
		end
	end

	local v1081 = t68.seated()

	if not v1079 then
		if v1081 then
			if t68.unstuck(now) then
				return
			end

			t68.want = "go"
			t68.note = "Driving"

			return
		end

		t68.want = nil

		if t68.taken() then
			t68.note = "Another player is driving"

			return
		end

		if now < t2.busyUntil then
			t68.note = "Waiting for other tasks"

			return
		end

		if not v48("driveSit", 2.5) then
			t68.sit()
		end

		return
	end

	local note = t68.LABELS[v1079] or "Stopping"

	if v1081 and not t56.parked() then
		t68.want = "brake"
		t68.note = note

		return
	end

	t68.want = nil

	if not t56.parked() then
		t68.note = note

		return
	end

	if v1079 == "pump" then
		if t56.pumpNear() then
			t68.note = "Filling up at the pump"

			if not v48("drivePump", 6) then
				t56.pumpNow()
			end
		else
			t68.ignore.pump = now + 90
		end

		return
	end

	if v1079 == "trader" then
		t68.note = "Selling and buying at a trader"

		if not v48("driveTrade", 7) then
			local v1083 = t37.pending(v56(t3.stopRange, 120))[1]

			if v1083 then
				t37.visit(v1083)
			end
		end

		return
	end

	if v1079 == "fight" then
		t68.note = "Fighting off enemies"

		if v1081 and not v35("driveGuns") then
			v728()
		end

		return
	end

	t68.note = v1079 == "loot" and "Stopped for loot" or note

	if v1081 then
		v728()
	end
end
t68.unstuck = function(p206)
	if p206 < t68.backUntil then
		t68.want = "back"
		t68.note = "Stuck, backing up"

		return true
	end

	local v1084 = t24.model()
	local v1085 = t56.level()
	local _, _, v1088 = t56.level()
	local v1089 = t56.rvSpeed() > 4
	local v1090 = v1084 ~= nil and v56(v1084:GetAttribute("TargetSpeed"), 0) > 8

	if v1089 or not v1090 or not v1088 and (not v1085 or not (v1085 > 0.5)) or t68.want ~= "go" then
		t68.slowSince = nil

		return false
	end

	t68.slowSince = t68.slowSince or p206

	if p206 - t68.slowSince < 6 then
		return false
	end

	t68.slowSince = nil
	t68.stucks += 1
	t68.chain = p206 - t68.lastStuck < 40 and t68.chain + 1 or 1
	t68.lastStuck = p206
	t68.turnDir = t68.stucks % 2 == 0 and -1 or 1
	t68.backUntil = p206 + 2 + math.min(t68.chain - 1, 2)
	t68.turnUntil = t68.backUntil + 2.5
	t68.want = "back"
	t68.note = "Stuck, backing up"

	return true
end

do
	t68.stop = function()
		t53.fighting = false
		t68.want = nil
		t68.slowSince = nil
		t68.backUntil = 0
		t68.turnUntil = 0
		t68.stopFor = nil
		t68.stopSince = nil
		t68.note = "Off"
	end
end

do
	local function speedText()
		local v1092 = t24.model()

		if not v1092 then
			return "Not on the road"
		end

		local v1093 = v56(v1092:GetAttribute("TargetSpeed"), 0)
		local v1094 = v1093 < -0.3 and "Reverse" or v1093 <= 0.5 and "Parked" or "Cruise " .. math.floor(v1093 + 0.5)

		return math.floor(t56.rvSpeed() + 0.5) .. " mph  |  " .. v1094 .. "  |  Lane " .. tostring(v1092:GetAttribute("Lane") or "?")
	end

	t68.speedText = speedText
end

t68.progressText = function()
	local v1095 = t24.model()
	local v1096 = v1095 and tonumber(v1095:GetAttribute("S"))
	local v1097 = v56(t55.const("GATE_S", 0), 0)

	if not v1096 or v1097 <= 0 then
		return "Unknown"
	end

	local v1098 = math.clamp(v1096 / v1097 * 100, 0, 100)
	local v1099 = math.max(0, (v1097 - v1096) / v56(t55.const("MILE", 1000), 1000))

	return string.format("%d%%  (%.1f miles to Area 51)", math.floor(v1098), v1099)
end

do
	t68.seatText = function()
		if not t68.seat() then
			return "No driver seat found"
		end

		if t68.seated() then
			return "You are driving"
		end

		if t68.taken() then
			return "Another player is driving"
		end

		return "Empty"
	end
end

local t71

do
	t71 = {
		note = "Idle",
		dmg = function(p207)
			local GunBalance = t23.mod("GunBalance")

			return tonumber(GunBalance and type(GunBalance.DAMAGE) == "table" and GunBalance.DAMAGE[p207])
		end,
		cls = function(p208)
			local Loadout = t23.mod("Loadout")

			if Loadout and type(Loadout.PISTOLS) == "table" and Loadout.PISTOLS[p208] then
				return "pistol"
			end

			if t71.dmg(p208) then
				return "primary"
			end

			return nil
		end,
		best = function(p209)
			local n22 = 0

			for _, v in ipairs({
				v64(),
				LocalPlayer:FindFirstChildOfClass("Backpack")
			}) do
				local ipairs_ = ipairs
				local children = v and v:GetChildren() or {}

				for _, child in ipairs_(children) do
					if child:IsA("Tool") and child:GetAttribute("R51Supply") == nil and t71.cls(child.Name) == p209 then
						n22 = math.max(n22, t71.dmg(child.Name) or 0)
					end
				end
			end

			return n22
		end
	}
end

do
	t71.tag = function()
		local Loadout = t23.mod("Loadout")

		return Loadout and type(Loadout.PICKUP_TAG) == "string" and Loadout.PICKUP_TAG or "R51WeaponPickup"
	end
end

do
	t71.list = function(p210)
		local t72 = {}
		local v1112 = t29.anchor()

		for _, v in ipairs(CollectionService:GetTagged(t71.tag())) do
			if v:IsA("ProximityPrompt") and v.Enabled and v:IsDescendantOf(workspace) then
				local attribute = v:GetAttribute("Weapon")
				local v1116 = t28.pos(v)

				if type(attribute) == "string" and v1116 and (not p210 or not v1112 or (v1116 - v1112).Magnitude <= p210) then
					table.insert(t72, {
						prompt = v,
						weapon = attribute,
						pos = v1116,
						dmg = t71.dmg(attribute),
						cls = t71.cls(attribute)
					})
				end
			end
		end

		return t72
	end
end

t71.upgrade = function(p211)
	if p211.cls and p211.dmg then
		return p211.dmg > t71.best(p211.cls) + 0.5
	end

	return false
end

do
	t71.take = function(p212)
		local v1117 = t71.best(p212.cls)

		t71.note = "Grabbing " .. p212.weapon
		t26.near(p212.pos, 2.5)
		task.wait(0.15)
		t23.fire("TakeWeapon", p212.prompt)
		task.delay(1.5, function()
			if p212.cls then
				if v1117 < t71.best(p212.cls) then
					local stats = t2.stats

					stats.guns += 1
					v43("Weapons", "Picked up " .. p212.weapon .. ".", "Success")
				end
			end
		end)
		t29.away = not t24.onBoard()

		return true
	end
end

t71.step = function()
	if not t22.alive() or t22.down() or not t29.canLeave() then
		return
	end

	local v1119 = v62()

	if not v1119 then
		return
	end

	local v1120
	local huge = math.huge

	for _, v in ipairs(t71.list(v56(t3.lootRange, 150))) do
		if t71.upgrade(v) and not v48("gun:" .. v183(v.prompt)) and v53("gunA:" .. v183(v.prompt), 3, 300) then
			local Magnitude = (v.pos - v1119.Position).Magnitude

			if Magnitude < huge then
				v1120 = v
				huge = Magnitude
			end
		end
	end

	if not v1120 then
		t71.note = "No better guns nearby"
		t29.backHome()

		return
	end

	v48("gun:" .. v183(v1120.prompt), 10)
	v50("gunA:" .. v183(v1120.prompt), 3, 300)
	t71.take(v1120)
end

do
	t71.text = function()
		local t73 = {}

		for _, v in ipairs(t71.list(nil)) do
			table.insert(t73, v.weapon .. (v.dmg and "  (" .. v.dmg .. " dmg)" or "") .. (t71.upgrade(v) and "  [Better]" or ""))

			if #t73 >= 8 then
				break
			end
		end

		return #t73 > 0 and table.concat(t73, "\n") or "No guns lying around"
	end
end

local t74

t74 = {
	items = {},
	gui = nil,
	MAX_HL = 30,
	COLORS = {
		enemy = Color3.fromRGB(255, 70, 70),
		boss = Color3.fromRGB(255, 140, 40),
		junk = Color3.fromRGB(200, 200, 210),
		safe = Color3.fromRGB(196, 132, 252),
		player = Color3.fromRGB(96, 165, 250),
		rv = Color3.fromRGB(255, 255, 255),
		pump = Color3.fromRGB(250, 204, 21),
		gas = Color3.fromRGB(239, 68, 68),
		gun = Color3.fromRGB(244, 63, 94),
		weak = Color3.fromRGB(255, 84, 48),
		survivor = Color3.fromRGB(74, 222, 128),
		keypad = Color3.fromRGB(255, 190, 70)
	},
	folder = function()
		if t74.gui then
			if t74.gui.Parent then
				return t74.gui
			end
		end

		local Folder = Instance.new("Folder")

		Folder.Name = "NeoxRoadEsp"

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
		end) or not Folder.Parent then
			Folder.Parent = LocalPlayer:WaitForChild("PlayerGui")
		end

		t74.gui = Folder

		return Folder
	end,
	collect = function()
		local t75 = {}
		local t76 = {}

		local function v1133(p213, p214, p215, p216, p217)
			if p213 and not t76[p213] and p213:IsDescendantOf(workspace) then
				t76[p213] = true

				local espEnemyColor = p216 or t74.COLORS[p214]

				if p214 == "enemy" and t3.espEnemyColor then
					espEnemyColor = t3.espEnemyColor
				elseif p214 == "boss" and t3.espBossColor then
					espEnemyColor = t3.espBossColor
				elseif p214 == "player" and t3.espPlayerColor then
					espEnemyColor = t3.espPlayerColor
				elseif p214:sub(1, 5) == "loot:" and t3.espLootColor then
					espEnemyColor = t3.espLootColor
				end

				table.insert(t75, {
					inst = p213,
					kind = p214,
					name = p215,
					color = espEnemyColor,
					extra = p217
				})
			end
		end

		local v1135, Parent, isAttachment, v1138, model, s4, v1141, v1142, v1143, v1144, part, s5, v1147, attribute

		if v35("espEnemies") or v35("espBosses") then
			for _, v in ipairs(t53.list()) do
				local v1151 = t53.isBoss(v)

				if v1151 and v35("espBosses") or not v1151 and v35("espEnemies") then
					v1133(v, v1151 and "boss" or "enemy", t53.name(v), nil, v)
				end
			end

			if v35("espSurvivors") then
				for _, v in ipairs(CollectionService:GetTagged("R51Crew")) do
					if v:IsDescendantOf(workspace) and v:GetAttribute("R51Bound") then
						v1133(v, "survivor", "SURVIVOR TO RESCUE")
					end
				end

				if v35("espKeypads") then
					t6.hookPads()

					for k, pad in pairs(t6.pads) do
						attribute = k.Parent and k:GetAttribute("S4Code")

						if type(attribute) == "string" then
							v1133(pad, "keypad", "KEYPAD CODE " .. attribute)
						end
					end

					if v35("espWeak") then
						for _, v in ipairs(t53.weakList()) do
							v1142 = v56(v.inst:GetAttribute("Health"), 0)
							v1143 = v56(v.inst:GetAttribute("MaxHealth"), 0)
							v1144 = v1133
							part = v.part
							s5 = "weak"
							v1147 = v1143 > 0 and "  " .. math.floor(v1142 / v1143 * 100 + 0.5) .. "%" or ""
							v1144(part, s5, "WEAK POINT" .. v1147)
						end

						if v35("espSafes") then
							for _, v in ipairs(t34.list()) do
								if not v.open then
									v1138 = v1133
									model = v.model
									s4 = "safe"
									v1141 = v.code and table.concat(string.split(v.code, ""), "-") or "????"
									v1138(model, s4, "SAFE " .. v1141)
								end
							end

							if v35("espLoot") then
								for _, v in ipairs(t29.list(nil, nil)) do
									if v.kind ~= "Revive" then
										Parent = v.prompt.Parent
										isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
										v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
									end
								end

								v1135 = v35("espJunk")
							else
								v1135 = v35("espJunk")
							end
						elseif v35("espLoot") then
							for _, v in ipairs(t29.list(nil, nil)) do
								if v.kind ~= "Revive" then
									Parent = v.prompt.Parent
									isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
									v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
								end
							end

							v1135 = v35("espJunk")
						else
							v1135 = v35("espJunk")
						end
					elseif v35("espSafes") then
						for _, v in ipairs(t34.list()) do
							if not v.open then
								v1138 = v1133
								model = v.model
								s4 = "safe"
								v1141 = v.code and table.concat(string.split(v.code, ""), "-") or "????"
								v1138(model, s4, "SAFE " .. v1141)
							end
						end

						if v35("espLoot") then
							for _, v in ipairs(t29.list(nil, nil)) do
								if v.kind ~= "Revive" then
									Parent = v.prompt.Parent
									isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
									v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
								end
							end

							v1135 = v35("espJunk")
						else
							v1135 = v35("espJunk")
						end
					elseif v35("espLoot") then
						for _, v in ipairs(t29.list(nil, nil)) do
							if v.kind ~= "Revive" then
								Parent = v.prompt.Parent
								isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
								v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
							end
						end

						v1135 = v35("espJunk")
					else
						v1135 = v35("espJunk")
					end
				elseif v35("espWeak") then
					for _, v in ipairs(t53.weakList()) do
						v1142 = v56(v.inst:GetAttribute("Health"), 0)
						v1143 = v56(v.inst:GetAttribute("MaxHealth"), 0)
						v1144 = v1133
						part = v.part
						s5 = "weak"
						v1147 = v1143 > 0 and "  " .. math.floor(v1142 / v1143 * 100 + 0.5) .. "%" or ""
						v1144(part, s5, "WEAK POINT" .. v1147)
					end

					if v35("espSafes") then
						for _, v in ipairs(t34.list()) do
							if not v.open then
								v1138 = v1133
								model = v.model
								s4 = "safe"
								v1141 = v.code and table.concat(string.split(v.code, ""), "-") or "????"
								v1138(model, s4, "SAFE " .. v1141)
							end
						end

						if v35("espLoot") then
							for _, v in ipairs(t29.list(nil, nil)) do
								if v.kind ~= "Revive" then
									Parent = v.prompt.Parent
									isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
									v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
								end
							end

							v1135 = v35("espJunk")
						else
							v1135 = v35("espJunk")
						end
					elseif v35("espLoot") then
						for _, v in ipairs(t29.list(nil, nil)) do
							if v.kind ~= "Revive" then
								Parent = v.prompt.Parent
								isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
								v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
							end
						end

						v1135 = v35("espJunk")
					else
						v1135 = v35("espJunk")
					end
				elseif v35("espSafes") then
					for _, v in ipairs(t34.list()) do
						if not v.open then
							v1138 = v1133
							model = v.model
							s4 = "safe"
							v1141 = v.code and table.concat(string.split(v.code, ""), "-") or "????"
							v1138(model, s4, "SAFE " .. v1141)
						end
					end

					if v35("espLoot") then
						for _, v in ipairs(t29.list(nil, nil)) do
							if v.kind ~= "Revive" then
								Parent = v.prompt.Parent
								isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
								v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
							end
						end

						v1135 = v35("espJunk")
					else
						v1135 = v35("espJunk")
					end
				elseif v35("espLoot") then
					for _, v in ipairs(t29.list(nil, nil)) do
						if v.kind ~= "Revive" then
							Parent = v.prompt.Parent
							isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
							v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
						end
					end

					v1135 = v35("espJunk")
				else
					v1135 = v35("espJunk")
				end
			elseif v35("espKeypads") then
				t6.hookPads()

				for k, pad in pairs(t6.pads) do
					attribute = k.Parent and k:GetAttribute("S4Code")

					if type(attribute) == "string" then
						v1133(pad, "keypad", "KEYPAD CODE " .. attribute)
					end
				end

				if v35("espWeak") then
					for _, v in ipairs(t53.weakList()) do
						v1142 = v56(v.inst:GetAttribute("Health"), 0)
						v1143 = v56(v.inst:GetAttribute("MaxHealth"), 0)
						v1144 = v1133
						part = v.part
						s5 = "weak"
						v1147 = v1143 > 0 and "  " .. math.floor(v1142 / v1143 * 100 + 0.5) .. "%" or ""
						v1144(part, s5, "WEAK POINT" .. v1147)
					end

					if v35("espSafes") then
						for _, v in ipairs(t34.list()) do
							if not v.open then
								v1138 = v1133
								model = v.model
								s4 = "safe"
								v1141 = v.code and table.concat(string.split(v.code, ""), "-") or "????"
								v1138(model, s4, "SAFE " .. v1141)
							end
						end

						if v35("espLoot") then
							for _, v in ipairs(t29.list(nil, nil)) do
								if v.kind ~= "Revive" then
									Parent = v.prompt.Parent
									isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
									v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
								end
							end

							v1135 = v35("espJunk")
						else
							v1135 = v35("espJunk")
						end
					elseif v35("espLoot") then
						for _, v in ipairs(t29.list(nil, nil)) do
							if v.kind ~= "Revive" then
								Parent = v.prompt.Parent
								isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
								v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
							end
						end

						v1135 = v35("espJunk")
					else
						v1135 = v35("espJunk")
					end
				elseif v35("espSafes") then
					for _, v in ipairs(t34.list()) do
						if not v.open then
							v1138 = v1133
							model = v.model
							s4 = "safe"
							v1141 = v.code and table.concat(string.split(v.code, ""), "-") or "????"
							v1138(model, s4, "SAFE " .. v1141)
						end
					end

					if v35("espLoot") then
						for _, v in ipairs(t29.list(nil, nil)) do
							if v.kind ~= "Revive" then
								Parent = v.prompt.Parent
								isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
								v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
							end
						end

						v1135 = v35("espJunk")
					else
						v1135 = v35("espJunk")
					end
				elseif v35("espLoot") then
					for _, v in ipairs(t29.list(nil, nil)) do
						if v.kind ~= "Revive" then
							Parent = v.prompt.Parent
							isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
							v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
						end
					end

					v1135 = v35("espJunk")
				else
					v1135 = v35("espJunk")
				end
			elseif v35("espWeak") then
				for _, v in ipairs(t53.weakList()) do
					v1142 = v56(v.inst:GetAttribute("Health"), 0)
					v1143 = v56(v.inst:GetAttribute("MaxHealth"), 0)
					v1144 = v1133
					part = v.part
					s5 = "weak"
					v1147 = v1143 > 0 and "  " .. math.floor(v1142 / v1143 * 100 + 0.5) .. "%" or ""
					v1144(part, s5, "WEAK POINT" .. v1147)
				end

				if v35("espSafes") then
					for _, v in ipairs(t34.list()) do
						if not v.open then
							v1138 = v1133
							model = v.model
							s4 = "safe"
							v1141 = v.code and table.concat(string.split(v.code, ""), "-") or "????"
							v1138(model, s4, "SAFE " .. v1141)
						end
					end

					if v35("espLoot") then
						for _, v in ipairs(t29.list(nil, nil)) do
							if v.kind ~= "Revive" then
								Parent = v.prompt.Parent
								isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
								v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
							end
						end

						v1135 = v35("espJunk")
					else
						v1135 = v35("espJunk")
					end
				elseif v35("espLoot") then
					for _, v in ipairs(t29.list(nil, nil)) do
						if v.kind ~= "Revive" then
							Parent = v.prompt.Parent
							isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
							v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
						end
					end

					v1135 = v35("espJunk")
				else
					v1135 = v35("espJunk")
				end
			elseif v35("espSafes") then
				for _, v in ipairs(t34.list()) do
					if not v.open then
						v1138 = v1133
						model = v.model
						s4 = "safe"
						v1141 = v.code and table.concat(string.split(v.code, ""), "-") or "????"
						v1138(model, s4, "SAFE " .. v1141)
					end
				end

				if v35("espLoot") then
					for _, v in ipairs(t29.list(nil, nil)) do
						if v.kind ~= "Revive" then
							Parent = v.prompt.Parent
							isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
							v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
						end
					end

					v1135 = v35("espJunk")
				else
					v1135 = v35("espJunk")
				end
			elseif v35("espLoot") then
				for _, v in ipairs(t29.list(nil, nil)) do
					if v.kind ~= "Revive" then
						Parent = v.prompt.Parent
						isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
						v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
					end
				end

				v1135 = v35("espJunk")
			else
				v1135 = v35("espJunk")
			end
		elseif v35("espSurvivors") then
			for _, v in ipairs(CollectionService:GetTagged("R51Crew")) do
				if v:IsDescendantOf(workspace) and v:GetAttribute("R51Bound") then
					v1133(v, "survivor", "SURVIVOR TO RESCUE")
				end
			end

			if v35("espKeypads") then
				t6.hookPads()

				for k, pad in pairs(t6.pads) do
					attribute = k.Parent and k:GetAttribute("S4Code")

					if type(attribute) == "string" then
						v1133(pad, "keypad", "KEYPAD CODE " .. attribute)
					end
				end

				if v35("espWeak") then
					for _, v in ipairs(t53.weakList()) do
						v1142 = v56(v.inst:GetAttribute("Health"), 0)
						v1143 = v56(v.inst:GetAttribute("MaxHealth"), 0)
						v1133(v.part, "weak", "WEAK POINT" .. (v1143 > 0 and "  " .. math.floor(v1142 / v1143 * 100 + 0.5) .. "%" or ""))
					end

					if v35("espSafes") then
						for _, v in ipairs(t34.list()) do
							if not v.open then
								v1138 = v1133
								model = v.model
								s4 = "safe"
								v1138(model, s4, "SAFE " .. (v.code and table.concat(string.split(v.code, ""), "-") or "????"))
							end
						end

						if v35("espLoot") then
							for _, v in ipairs(t29.list(nil, nil)) do
								if v.kind ~= "Revive" then
									Parent = v.prompt.Parent
									v1133(Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
								end
							end

							v1135 = v35("espJunk")
						else
							v1135 = v35("espJunk")
						end
					elseif v35("espLoot") then
						for _, v in ipairs(t29.list(nil, nil)) do
							if v.kind ~= "Revive" then
								Parent = v.prompt.Parent
								isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
								v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
							end
						end

						v1135 = v35("espJunk")
					else
						v1135 = v35("espJunk")
					end
				elseif v35("espSafes") then
					for _, v in ipairs(t34.list()) do
						if not v.open then
							v1138 = v1133
							model = v.model
							s4 = "safe"
							v1141 = v.code and table.concat(string.split(v.code, ""), "-") or "????"
							v1138(model, s4, "SAFE " .. v1141)
						end
					end

					if v35("espLoot") then
						for _, v in ipairs(t29.list(nil, nil)) do
							if v.kind ~= "Revive" then
								Parent = v.prompt.Parent
								isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
								v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
							end
						end

						v1135 = v35("espJunk")
					else
						v1135 = v35("espJunk")
					end
				elseif v35("espLoot") then
					for _, v in ipairs(t29.list(nil, nil)) do
						if v.kind ~= "Revive" then
							Parent = v.prompt.Parent
							isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
							v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
						end
					end

					v1135 = v35("espJunk")
				else
					v1135 = v35("espJunk")
				end
			elseif v35("espWeak") then
				for _, v in ipairs(t53.weakList()) do
					v1142 = v56(v.inst:GetAttribute("Health"), 0)
					v1143 = v56(v.inst:GetAttribute("MaxHealth"), 0)
					v1144 = v1133
					part = v.part
					s5 = "weak"
					v1147 = v1143 > 0 and "  " .. math.floor(v1142 / v1143 * 100 + 0.5) .. "%" or ""
					v1144(part, s5, "WEAK POINT" .. v1147)
				end

				if v35("espSafes") then
					for _, v in ipairs(t34.list()) do
						if not v.open then
							v1138 = v1133
							model = v.model
							s4 = "safe"
							v1141 = v.code and table.concat(string.split(v.code, ""), "-") or "????"
							v1138(model, s4, "SAFE " .. v1141)
						end
					end

					if v35("espLoot") then
						for _, v in ipairs(t29.list(nil, nil)) do
							if v.kind ~= "Revive" then
								Parent = v.prompt.Parent
								isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
								v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
							end
						end

						v1135 = v35("espJunk")
					else
						v1135 = v35("espJunk")
					end
				elseif v35("espLoot") then
					for _, v in ipairs(t29.list(nil, nil)) do
						if v.kind ~= "Revive" then
							Parent = v.prompt.Parent
							isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
							v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
						end
					end

					v1135 = v35("espJunk")
				else
					v1135 = v35("espJunk")
				end
			elseif v35("espSafes") then
				for _, v in ipairs(t34.list()) do
					if not v.open then
						v1138 = v1133
						model = v.model
						s4 = "safe"
						v1141 = v.code and table.concat(string.split(v.code, ""), "-") or "????"
						v1138(model, s4, "SAFE " .. v1141)
					end
				end

				if v35("espLoot") then
					for _, v in ipairs(t29.list(nil, nil)) do
						if v.kind ~= "Revive" then
							Parent = v.prompt.Parent
							isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
							v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
						end
					end

					v1135 = v35("espJunk")
				else
					v1135 = v35("espJunk")
				end
			elseif v35("espLoot") then
				for _, v in ipairs(t29.list(nil, nil)) do
					if v.kind ~= "Revive" then
						Parent = v.prompt.Parent
						isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
						v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
					end
				end

				v1135 = v35("espJunk")
			else
				v1135 = v35("espJunk")
			end
		elseif v35("espKeypads") then
			t6.hookPads()

			for k, pad in pairs(t6.pads) do
				attribute = k.Parent and k:GetAttribute("S4Code")

				if type(attribute) == "string" then
					v1133(pad, "keypad", "KEYPAD CODE " .. attribute)
				end
			end

			if v35("espWeak") then
				for _, v in ipairs(t53.weakList()) do
					v1142 = v56(v.inst:GetAttribute("Health"), 0)
					v1143 = v56(v.inst:GetAttribute("MaxHealth"), 0)
					v1144 = v1133
					part = v.part
					s5 = "weak"
					v1147 = v1143 > 0 and "  " .. math.floor(v1142 / v1143 * 100 + 0.5) .. "%" or ""
					v1144(part, s5, "WEAK POINT" .. v1147)
				end

				if v35("espSafes") then
					for _, v in ipairs(t34.list()) do
						if not v.open then
							v1138 = v1133
							model = v.model
							s4 = "safe"
							v1141 = v.code and table.concat(string.split(v.code, ""), "-") or "????"
							v1138(model, s4, "SAFE " .. v1141)
						end
					end

					if v35("espLoot") then
						for _, v in ipairs(t29.list(nil, nil)) do
							if v.kind ~= "Revive" then
								Parent = v.prompt.Parent
								isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
								v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
							end
						end

						v1135 = v35("espJunk")
					else
						v1135 = v35("espJunk")
					end
				elseif v35("espLoot") then
					for _, v in ipairs(t29.list(nil, nil)) do
						if v.kind ~= "Revive" then
							Parent = v.prompt.Parent
							isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
							v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
						end
					end

					v1135 = v35("espJunk")
				else
					v1135 = v35("espJunk")
				end
			elseif v35("espSafes") then
				for _, v in ipairs(t34.list()) do
					if not v.open then
						v1138 = v1133
						model = v.model
						s4 = "safe"
						v1141 = v.code and table.concat(string.split(v.code, ""), "-") or "????"
						v1138(model, s4, "SAFE " .. v1141)
					end
				end

				if v35("espLoot") then
					for _, v in ipairs(t29.list(nil, nil)) do
						if v.kind ~= "Revive" then
							Parent = v.prompt.Parent
							isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
							v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
						end
					end

					v1135 = v35("espJunk")
				else
					v1135 = v35("espJunk")
				end
			elseif v35("espLoot") then
				for _, v in ipairs(t29.list(nil, nil)) do
					if v.kind ~= "Revive" then
						Parent = v.prompt.Parent
						isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
						v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
					end
				end

				v1135 = v35("espJunk")
			else
				v1135 = v35("espJunk")
			end
		elseif v35("espWeak") then
			for _, v in ipairs(t53.weakList()) do
				v1142 = v56(v.inst:GetAttribute("Health"), 0)
				v1143 = v56(v.inst:GetAttribute("MaxHealth"), 0)
				v1144 = v1133
				part = v.part
				s5 = "weak"
				v1147 = v1143 > 0 and "  " .. math.floor(v1142 / v1143 * 100 + 0.5) .. "%" or ""
				v1144(part, s5, "WEAK POINT" .. v1147)
			end

			if v35("espSafes") then
				for _, v in ipairs(t34.list()) do
					if not v.open then
						v1138 = v1133
						model = v.model
						s4 = "safe"
						v1141 = v.code and table.concat(string.split(v.code, ""), "-") or "????"
						v1138(model, s4, "SAFE " .. v1141)
					end
				end

				if v35("espLoot") then
					for _, v in ipairs(t29.list(nil, nil)) do
						if v.kind ~= "Revive" then
							Parent = v.prompt.Parent
							isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
							v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
						end
					end

					v1135 = v35("espJunk")
				else
					v1135 = v35("espJunk")
				end
			elseif v35("espLoot") then
				for _, v in ipairs(t29.list(nil, nil)) do
					if v.kind ~= "Revive" then
						Parent = v.prompt.Parent
						isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
						v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
					end
				end

				v1135 = v35("espJunk")
			else
				v1135 = v35("espJunk")
			end
		elseif v35("espSafes") then
			for _, v in ipairs(t34.list()) do
				if not v.open then
					v1138 = v1133
					model = v.model
					s4 = "safe"
					v1141 = v.code and table.concat(string.split(v.code, ""), "-") or "????"
					v1138(model, s4, "SAFE " .. v1141)
				end
			end

			if v35("espLoot") then
				for _, v in ipairs(t29.list(nil, nil)) do
					if v.kind ~= "Revive" then
						Parent = v.prompt.Parent
						isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
						v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
					end
				end

				v1135 = v35("espJunk")
			else
				v1135 = v35("espJunk")
			end
		elseif v35("espLoot") then
			for _, v in ipairs(t29.list(nil, nil)) do
				if v.kind ~= "Revive" then
					Parent = v.prompt.Parent
					isAttachment = Parent and Parent:IsA("Attachment") and Parent or Parent and Parent.Parent and Parent.Parent:IsA("Model") and Parent.Parent or Parent
					v1133(isAttachment, "loot:" .. v.kind, t29.label(v.prompt), t29.COLORS[v.kind])
				end
			end

			v1135 = v35("espJunk")
		else
			v1135 = v35("espJunk")
		end

		if v1135 then
			for _, v in ipairs(t32.list(nil)) do
				v1133(v.model, "junk", t32.name(v.model))
			end
		end

		if v35("espPlayers") then
			for _, player in ipairs(Players:GetPlayers()) do
				if player ~= LocalPlayer and player.Character then
					v1133(player.Character, "player", player.DisplayName .. (player:GetAttribute("R51Down") ~= nil and "  [DOWN]" or ""))
				end
			end
		end

		if v35("espPumps") then
			for _, v in ipairs(t56.pumps()) do
				v1133(v.body, "pump", "GAS PUMP" .. (v.price > 0 and string.format("  $%.2f", v.price) or ""))
			end
		end

		if v35("espGas") then
			for _, v in ipairs(t29.list({
				["Gas Cans"] = true
			}, nil)) do
				local Parent2 = v.prompt.Parent

				v1133(Parent2 and Parent2:IsA("Attachment") and Parent2 or Parent2 and Parent2.Parent and Parent2.Parent:IsA("Model") and Parent2.Parent or Parent2, "gas", "GAS CAN")
			end
		end

		if v35("espGuns") then
			for _, v in ipairs(t71.list(nil)) do
				local v1287 = v1133
				local Parent2 = v.prompt.Parent
				local s6 = "gun"
				local weapon = v.weapon
				local v1291 = v.dmg and "  " .. v.dmg .. " DMG" or ""

				v1287(Parent2, s6, weapon .. v1291 .. (t71.upgrade(v) and "  [BETTER]" or ""))
			end
		end

		if v35("espRV") then
			local v1292 = t24.model()

			if v1292 then
				v1133(v1292, "rv", "THE RV")
			end
		end

		return t75
	end,
	make = function(p218)
		local BillboardGui = Instance.new("BillboardGui")

		BillboardGui.Name = "NeoxEsp"
		BillboardGui.AlwaysOnTop = true
		BillboardGui.LightInfluence = 0
		BillboardGui.MaxDistance = 3000
		BillboardGui.Size = UDim2.fromOffset(240, 26)
		BillboardGui.StudsOffset = Vector3.new(0, p218.kind:sub(1, 5) == "loot:" and 1.5 or 3, 0)

		local TextLabel = Instance.new("TextLabel")

		TextLabel.BackgroundTransparency = 1
		TextLabel.Size = UDim2.fromScale(1, 1)
		TextLabel.Font = Enum.Font.GothamBold
		TextLabel.TextSize = v56(t3.espSize, 13)
		TextLabel.TextStrokeTransparency = 0.35
		TextLabel.TextColor3 = p218.color
		TextLabel.Parent = BillboardGui

		local Frame
		local Frame2

		if p218.extra then
			BillboardGui.Size = UDim2.fromOffset(240, 34)
			TextLabel.Size = UDim2.new(1, 0, 0, 24)
			Frame = Instance.new("Frame")
			Frame.AnchorPoint = Vector2.new(0.5, 0)
			Frame.Position = UDim2.new(0.5, 0, 0, 26)
			Frame.Size = UDim2.fromOffset(70, 5)
			Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
			Frame.BorderSizePixel = 0
			Frame.Visible = false
			Frame.Parent = BillboardGui
			Frame2 = Instance.new("Frame")
			Frame2.BorderSizePixel = 0
			Frame2.Size = UDim2.fromScale(1, 1)
			Frame2.BackgroundColor3 = Color3.fromRGB(74, 222, 128)
			Frame2.Parent = Frame
		end

		local inst = p218.inst
		local v1298 = not inst:IsA("Attachment") and p218.kind ~= "rv"

		if inst:IsA("Model") then
			inst = inst.PrimaryPart or inst:FindFirstChild("HumanoidRootPart") or inst:FindFirstChild("Head") or inst:FindFirstChildWhichIsA("BasePart", true)
		end

		BillboardGui.Adornee = inst
		BillboardGui.Parent = t74.folder()

		local Highlight = Instance.new("Highlight")

		Highlight.Name = "NeoxEspHl"
		Highlight.FillColor = p218.color
		Highlight.OutlineColor = p218.color
		Highlight.FillTransparency = 0.72
		Highlight.OutlineTransparency = 0.1
		Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		Highlight.Enabled = false
		Highlight.Adornee = v1298 and p218.inst or nil
		Highlight.Parent = t74.folder()

		return {
			bb = BillboardGui,
			tl = TextLabel,
			hl = Highlight,
			kind = p218.kind,
			canHl = v1298,
			bar = Frame,
			fill = Frame2,
			color = p218.color
		}
	end,
	drop = function(p219)
		local v1300 = t74.items[p219]

		if v1300 then
			pcall(function()
				v1300.bb:Destroy()
				v1300.hl:Destroy()
			end)
			t74.items[p219] = nil
		end
	end
}

do
	t74.clear = function()
		for k in pairs(t74.items) do
			t74.drop(k)
		end

		if t74.gui then
			pcall(function()
				t74.gui:Destroy()
			end)
			t74.gui = nil
		end
	end
end

do
	t74.any = function()
		return v35("espEnemies") or v35("espBosses") or v35("espWeak") or v35("espSurvivors") or v35("espKeypads") or v35("espLoot") or v35("espJunk") or v35("espSafes") or v35("espPlayers") or v35("espRV") or v35("espPumps") or v35("espGas") or v35("espGuns")
	end
end

t74.ORDER = {
	boss = 1,
	enemy = 2,
	player = 3,
	safe = 4,
	rv = 5,
	pump = 5,
	gas = 5,
	junk = 7
}

do
	t74.step = function()
		if not t74.any() then
			if next(t74.items) then
				t74.clear()
			end

			return
		end

		local v1302 = t74.collect()
		local t77 = {}
		local v1304 = v62()
		local n23 = 0
		local v1306 = v56(t3.espMaxDist, 0)
		local t78 = {}

		for _, v in ipairs(v1302) do
			local v1310 = v1304 and v177(v.inst)

			v.dist = v1310 and (v1310 - v1304.Position).Magnitude or 0

			if v1306 <= 0 or v.dist <= v1306 then
				table.insert(t78, v)
			end
		end

		table.sort(t78, function(p220, p221)
			local v1311 = t74.ORDER[p220.kind] or 6
			local v1312 = t74.ORDER[p221.kind] or 6

			if v1311 == v1312 then
				return p220.dist < p221.dist
			end

			return v1311 < v1312
		end)

		local v1313 = v56(t3.espMax, 0)

		if v1313 > 0 and v1313 < #t78 then
			for i = #t78, v1313 + 1, -1 do
				table.remove(t78, i)
			end
		end

		for _, v in ipairs(t78) do
			t77[v.inst] = true

			local v1317 = t74.items[v.inst]

			if v1317 and (v1317.kind ~= v.kind or not v1317.bb.Parent or v1317.color ~= v.color) then
				t74.drop(v.inst)
				v1317 = nil
			end

			if not v1317 then
				v1317 = t74.make(v)
				t74.items[v.inst] = v1317
			end

			local name = v.name

			if v.extra and v35("espHealth") then
				local v1319, v1320 = t53.health(v.extra)

				if v1319 then
					name ..= "  " .. math.floor(v1319 + 0.5) .. "/" .. math.floor((v1320 or v1319) + 0.5)
				end
			end

			if v35("espDistance") and v1304 then
				local v1321 = v177(v.inst)

				if v1321 then
					name ..= "  " .. math.floor((v1321 - v1304.Position).Magnitude + 0.5) .. "m"
				end
			end

			if v1317.tl.Text ~= name then
				v1317.tl.Text = name
			end

			local v1322 = v56(t3.espSize, 13)

			if v1317.tl.TextSize ~= v1322 then
				v1317.tl.TextSize = v1322
			end

			if v1317.bar then
				local v1323 = v35("espHealthBar")

				if v1317.bar.Visible ~= v1323 then
					v1317.bar.Visible = v1323
				end

				if v1323 then
					local v1324, v1325 = t53.health(v.extra)
					local v1326 = v1324

					if v1326 then
						v1326 = math.clamp(v1324 / math.max(v1325 or v1324, 1), 0, 1)
					end

					v1326 = v1326 or 0
					v1317.fill.Size = UDim2.fromScale(v1326, 1)
					v1317.fill.BackgroundColor3 = Color3.fromRGB(math.floor(255 * (1 - v1326)), math.floor(200 * v1326 + 40), 60)
				end
			end

			local enabled = false

			if v1317.canHl and not v35("espNoOutline") then
				n23 += 1
				enabled = n23 <= t74.MAX_HL
			end

			if v1317.hl.Enabled ~= enabled then
				v1317.hl.Enabled = enabled
			end
		end

		for k in pairs(t74.items) do
			if not t77[k] then
				t74.drop(k)
			end
		end
	end
end

local t79

t79 = {
	hooked = false,
	noclipped = {},
	speedSet = false,
	key = function(p222)
		if UserInputService:GetFocusedTextBox() then
			return false
		end

		return UserInputService:IsKeyDown(p222)
	end,
	stepped = function()
		if not t2.alive then
			return
		end

		local v1330 = v64()
		local v1331 = v65()
		local v1332 = v62()

		if not v1330 or not v1331 or not v1332 then
			return
		end

		if not v35("speedOn") or v1331.Sit then
			if t79.speedSet then
				t79.speedSet = false

				if v1331.WalkSpeed > 16 then
					v1331.WalkSpeed = 16
				end
			end
		else
			local v1333 = v56(t3.speed, 24)

			if v1331.WalkSpeed ~= v1333 then
				v1331.WalkSpeed = v1333
			end

			t79.speedSet = true
		end

		if v35("infStamina") then
			local Stamina = v713().Stamina

			if type(Stamina) == "table" then
				local value = tonumber(Stamina.Max) or 100

				if Stamina.Value ~= value then
					Stamina.Value = value
				end

				if Stamina.Exhausted then
					Stamina.Exhausted = false
				end
			end
		end

		if v35("noclip") or v35("fly") then
			for _, descendant in ipairs(v1330:GetDescendants()) do
				if descendant:IsA("BasePart") and descendant.CanCollide then
					t79.noclipped[descendant] = true
					descendant.CanCollide = false
				end
			end
		elseif next(t79.noclipped) then
			t79.unclip()
		end
	end
}

do
	t79.flyStep = function()
		if not t2.alive or not v35("fly") then
			return
		end

		local v1338 = v62()
		local v1339 = v65()

		if not v1338 or not v1339 or not workspace.CurrentCamera then
			return
		end

		local vector3 = Vector3.zero
		local CFrame_ = workspace.CurrentCamera.CFrame

		if t79.key(Enum.KeyCode.W) then
			vector3 += CFrame_.LookVector
		end

		if t79.key(Enum.KeyCode.S) then
			vector3 -= CFrame_.LookVector
		end

		if t79.key(Enum.KeyCode.D) then
			vector3 += CFrame_.RightVector
		end

		if t79.key(Enum.KeyCode.A) then
			vector3 -= CFrame_.RightVector
		end

		if t79.key(Enum.KeyCode.Space) then
			vector3 += Vector3.yAxis
		end

		if t79.key(Enum.KeyCode.LeftControl) then
			vector3 -= Vector3.yAxis
		end

		if vector3.Magnitude < 0.01 and v1339.MoveDirection.Magnitude > 0.01 then
			vector3 = v1339.MoveDirection
		end

		v1338.AssemblyLinearVelocity = vector3.Magnitude > 0.01 and vector3.Unit * v56(t3.flySpeed, 60) or Vector3.zero
	end
end

do
	local function unclip()
		for k in pairs(t79.noclipped) do
			if k.Parent then
				pcall(function()
					k.CanCollide = true
				end)
			end
		end

		table.clear(t79.noclipped)
	end

	t79.unclip = unclip
end

do
	t79.hook = function()
		if t79.hooked then
			return
		end

		t79.hooked = true
		v38(RunService.Stepped, t79.stepped)
		v38(RunService.Heartbeat, t79.flyStep)
		v38(UserInputService.JumpRequest, function()
			if v35("infJump") then
				if not UserInputService:GetFocusedTextBox() then
					local v1344 = v65()

					if v1344 and v1344.Health > 0 and not v1344.Sit and not v48("jumpGap", 0.2) then
						task.defer(function()
							pcall(v1344.ChangeState, v1344, Enum.HumanoidStateType.Jumping)
						end)
					end

					return
				end
			end
		end)
	end
end

local t80 = {
	mouseFree = false,
	bound = false
}

do
	t80.frame = function()
		if not t2.alive then
			return
		end

		if v35("fovOn") then
			local CurrentCamera = workspace.CurrentCamera

			if CurrentCamera then
				local fieldOfView = math.clamp((t80.baseFov or 70) + v56(t3.fov, 15), 1, 120)

				if math.abs(CurrentCamera.FieldOfView - fieldOfView) > 0.05 then
					CurrentCamera.FieldOfView = fieldOfView
				end
			end
		end

		if t80.mouseFree then
			if not (UserInputService.MouseBehavior ~= Enum.MouseBehavior.LockCenter or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)) then
				UserInputService.MouseBehavior = Enum.MouseBehavior.Default
			end

			if not UserInputService.MouseIconEnabled then
				UserInputService.MouseIconEnabled = true
			end
		end
	end
end

t80.sync = function()
	local mouseFree = v35("fovOn") or t80.mouseFree

	if not mouseFree or t80.bound then
		if not mouseFree and t80.bound then
			t80.bound = false
			pcall(function()
				RunService:UnbindFromRenderStep("NEOX_R51_Cam")
			end)

			local CurrentCamera = workspace.CurrentCamera

			if CurrentCamera and t80.baseFov then
				CurrentCamera.FieldOfView = t80.baseFov
			end
		end
	else
		t80.bound = true

		local CurrentCamera = workspace.CurrentCamera

		t80.baseFov = CurrentCamera and CurrentCamera.FieldOfView or 70
		pcall(function()
			RunService:BindToRenderStep("NEOX_R51_Cam", Enum.RenderPriority.Last.Value + 3, t80.frame)
		end)
	end
end

do
	local function freeMouse(p223)
		t80.mouseFree = p223
		t80.sync()
	end

	t80.freeMouse = freeMouse
end

local t81

t81 = {
	saved = nil,
	bound = false,
	beat = false,
	PROPS = {
		"Brightness",
		"ClockTime",
		"FogEnd",
		"FogStart",
		"GlobalShadows",
		"Ambient",
		"OutdoorAmbient",
		"ExposureCompensation"
	},
	frame = function()
		if not t2.alive then
			return
		end

		if v35("fullBright") then
			Lighting.Brightness = 2
			Lighting.ClockTime = 13
			Lighting.GlobalShadows = false
			Lighting.Ambient = Color3.fromRGB(170, 170, 170)
			Lighting.OutdoorAmbient = Color3.fromRGB(170, 170, 170)
			Lighting.ExposureCompensation = 0.2

			for _, child in ipairs(Lighting:GetChildren()) do
				if child:IsA("ColorCorrectionEffect") and child.Enabled and child.Brightness < 0 then
					child.Brightness = 0
				end
			end
		end

		if v35("fullBright") or v35("noFog") then
			Lighting.FogEnd = 1000000
			Lighting.FogStart = 1000000

			for _, child in ipairs(Lighting:GetChildren()) do
				if child:IsA("Atmosphere") and child.Density ~= 0 then
					child.Density = 0
				end
			end
		end
	end,
	sync = function()
		local v1357 = v35("fullBright") or v35("noFog")

		if not v1357 or t81.bound then
			if not v1357 and t81.bound then
				t81.bound = false
				pcall(function()
					RunService:UnbindFromRenderStep("NEOX_R51_Light")
				end)

				local pairs_ = pairs
				local saved = t81.saved or {}

				for k, v in pairs_(saved) do
					pcall(function()
						Lighting[k] = v
					end)
				end

				local pairs_2 = pairs
				local atmo = t81.atmo or {}

				for k, v in pairs_2(atmo) do
					if k.Parent then
						k.Density = v
					end
				end

				t81.saved = nil
				t81.atmo = nil
			end
		else
			t81.bound = true
			t81.saved = {}

			for _, prop in ipairs(t81.PROPS) do
				t81.saved[prop] = Lighting[prop]
			end

			t81.atmo = {}

			for _, child in ipairs(Lighting:GetChildren()) do
				if child:IsA("Atmosphere") then
					t81.atmo[child] = child.Density
				end
			end

			pcall(function()
				RunService:BindToRenderStep("NEOX_R51_Light", Enum.RenderPriority.Last.Value + 2, t81.frame)
			end)

			if not t81.beat then
				t81.beat = true
				v38(RunService.Heartbeat, function()
					if t81.bound then
						t81.frame()
					end
				end)
			end
		end
	end
}

do
	t81.dust = function(p224)
		t13.named("dust", {
			"R51DustLocal",
			"Bin.ShowcaseVFX"
		}, p224)
	end
end

local t82

do
	t82 = {
		money = function(p225)
			local v1371 = math.floor(tonumber(p225) or 0)
			local v1372 = tostring(math.abs(v1371)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")

			return (v1371 < 0 and "-" or "") .. v1372
		end,
		track = function()
			local v1373 = t23.cash()
			local v1374 = t23.scrap()

			if t2.cash0 == nil and t23.inRun() then
				t2.cash0 = v1373
				t2.scrap0 = v1374
				t2.lastCash = v1373
				t2.lastScrap = v1374
			end

			if t2.lastCash then
				if t2.lastCash < v1373 then
					local stats = t2.stats

					stats.cash += v1373 - t2.lastCash
				end

				if t2.lastScrap < v1374 then
					local stats = t2.stats

					stats.scrap += v1374 - t2.lastScrap
				end

				t2.lastCash = v1373
				t2.lastScrap = v1374
			end
		end,
		session = function()
			local stats = t2.stats
			local t83 = {
				"Time Played: " .. v57(os.clock() - t2.startClock),
				"Runs Finished: " .. stats.runs,
				"Lobby Rewards Claimed: " .. stats.claims,
				"Daily Orders Claimed: " .. t4.orders .. "  |  Advent Gifts: " .. t4.advent,
				"Christmas Wheel Spins: " .. t4.spins .. "  |  Codes Redeemed: " .. t4.codes,
				"Cash Now: $" .. t82.money(t23.cash()),
				"Scrap Now: " .. t82.money(t23.scrap()),
				"Cash Earned: $" .. t82.money(stats.cash),
				"Scrap Earned: " .. t82.money(stats.scrap),
				"Loot Picked Up: " .. stats.loot,
				"Junk Packed: " .. stats.junk,
				"Safes Cracked: " .. stats.safes,
				"Times Sold: " .. stats.sold .. "  ($" .. t82.money(stats.soldCash) .. ")",
				"Items Bought: " .. stats.bought,
				"RV Upgrades Built: " .. stats.upgrades,
				"RV Repairs: " .. stats.repairs,
				"Heals Used: " .. stats.heals,
				"Gas Cans Poured: " .. stats.cans,
				"Gas Pump Fill Ups: " .. stats.pumps,
				"Fuel Siphoned From Cars: " .. stats.siphons,
				"Dead Bodies Burned For Fuel: " .. stats.bodies,
				"Repair Kits Used: " .. stats.kits,
				"Times I Took The Wheel: " .. stats.seats,
				"Auto Stops: " .. stats.stops,
				"Guns Picked Up: " .. stats.guns,
				"Got Back Up: " .. stats.getups,
				"Escaped Chupacabras: " .. stats.escapes,
				"Energy Drinks Used: " .. stats.drinks,
				"Dynamite And Molotovs Thrown: " .. stats.throws,
				"Scrap Chipped In: " .. stats.chips,
				"Crew Revived: " .. stats.revives,
				"Teleports: " .. stats.teleports
			}

			return table.concat(t83, "\n")
		end,
		server = function()
			local n24 = 0

			pcall(function()
				n24 = math.floor(LocalPlayer:GetNetworkPing() * 1000)
			end)

			local v1413 = "Players: " .. #Players:GetPlayers() .. " / " .. Players.MaxPlayers
			local v1414 = "Ping: " .. n24 .. " ms"
			local v1415 = "Server Age: " .. v57(workspace.DistributedGameTime)
			local v1416 = string.sub(game.JobId, 1, 18)
			local v1417 = #game.JobId > 18 and "..." or ""
			local t84 = {
				v1413,
				v1414,
				v1415,
				"Job Id: " .. v1416 .. v1417
			}

			return table.concat(t84, "\n")
		end,
		rvText = function()
			if not t24.model() then
				return "Not on the road"
			end

			local v1418 = t24.speed()
			local v1419 = v1418 < 6 and "Stopped" or "Moving (" .. math.floor(v1418 + 0.5) .. " studs/s)"
			local v1420, v1421 = t24.health()

			if v1420 then
				v1419 ..= "  |  Health " .. math.floor(v1420) .. " / " .. math.floor(v1421)
			end

			return v1419 .. (t24.onBoard() and "  |  You are on board" or "  |  You are outside")
		end
	}
end

t21 = {
	request = function()
		return type(request) == "function" and request or type(http_request) == "function" and http_request or type(syn) == "table" and syn.request or nil
	end
}

do
	t21.send = function(p226, p227, p228)
		local v1422 = tostring(t3.webhook or "")

		if not v1422:match("^https://") then
			return false, "Paste your Discord webhook link first."
		end

		local v1423 = t21.request()

		if not v1423 then
			return false, "Your executor can't send webhooks."
		end

		local ok, result = pcall(v1423, {
			Url = v1422,
			Method = "POST",
			Headers = {
				["Content-Type"] = "application/json"
			},
			Body = HttpService:JSONEncode({
				embeds = { {
					title = p226,
					description = p227,
					color = p228 or 9133302,
					footer = {
						text = "NEOX HUB | Road to Area 51"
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
end

t21.progressText = function()
	return "**Player:** " .. tostring(LocalPlayer.DisplayName) .. "\n" .. t82.session():gsub("([^\n]+): ", "**%1:** ")
end

local t85

t85 = {
	lastReport = os.clock(),
	alert = function()
		if not v35("enemyAlert") then
			return
		end

		local v1427, v1428 = t53.nearest()

		if v1427 and v1428 <= v56(t3.enemyAlertDist, 60) then
			if not v48("enemyAlert", 6) then
				v43("Danger", t53.name(v1427) .. " is " .. math.floor(v1428 + 0.5) .. " studs away!", "Warning")
			end
		end
	end,
	instant = function()
		if v35("instantPrompts") then
			for k in pairs(t28.all) do
				if k.Parent then
					t28.instantApply(k)
				end
			end
		elseif next(t28.instant) then
			t28.instantRestore()
		end
	end,
	step = function()
		t82.track()
		t66.stayStep()
		t85.alert()
		t85.instant()

		if v35("aimAssist") or v35("longRange") or t53.saved then
			t53.applyAttrs()
		end

		if (v35("silentAim") or t53.auraOn()) and not t53.orig then
			t53.hook()
		end

		if v35("hookReport") then
			local v1430 = os.clock() - t85.lastReport

			if v56(t3.hookEvery, 30) * 60 <= v1430 then
				t85.lastReport = os.clock()
				task.spawn(t21.send, "Road Report", t21.progressText(), 9133302)
			end
		end

		if t13.active() and not v48("hideSweep", 2) then
			task.spawn(t13.sweep)
		end
	end
}

local t86

do
	t86 = {
		down = false,
		ctrl = function()
			local EquippedWeaponController = v713().EquippedWeaponController

			if type(EquippedWeaponController) == "table" and EquippedWeaponController.IsEquipped and type(EquippedWeaponController.SimulateInput) == "function" then
				return EquippedWeaponController
			end

			return nil
		end,
		press = function(p229)
			if p229 == t86.down then
				return
			end

			t86.down = p229

			local v1433 = t86.ctrl()

			if v1433 and pcall(v1433.SimulateInput, v1433, Enum.UserInputType.MouseButton1, p229) then
				return
			end

			if t80.mouseFree then
				return
			end

			local v1434 = false

			if p229 and type(mouse1press) == "function" then
				v1434 = pcall(mouse1press)
			elseif not (p229 or type(mouse1release) ~= "function") then
				v1434 = pcall(mouse1release)
			end

			if not v1434 then
				pcall(function()
					local mouseLocation = UserInputService:GetMouseLocation()

					game:GetService("VirtualInputManager"):SendMouseButtonEvent(mouseLocation.X, mouseLocation.Y, 0, p229, game, 0)
				end)
			end
		end,
		target = function()
			local v1436 = v64()
			local Tool = v1436 and v1436:FindFirstChildOfClass("Tool")

			if not Tool or not workspace.CurrentCamera or Tool:GetAttribute("R51Supply") ~= nil then
				return nil
			end

			if t80.mouseFree and not t86.ctrl() or not t22.alive() or t22.down() or UserInputService:GetFocusedTextBox() then
				return nil
			end

			local v1438 = t63.info(Tool)
			local v1439 = v1438 ~= nil and v1438.cls == "melee"

			if t53.auraOn() then
				local v1440 = t53.auraTarget()

				if v1440 and v1439 then
					local v1441 = v62()

					if v1441 then
						if not (t63.MELEE_RANGE < (v1440.Position - v1441.Position).Magnitude) then
							local v1442 = v65()

							if v1442 and not v1442.Sit then
								local vector3 = Vector3.new(v1440.Position.X, v1441.Position.Y, v1440.Position.Z)

								if (vector3 - v1441.Position).Magnitude > 0.5 then
									pcall(function()
										v1441.CFrame = CFrame.lookAt(v1441.Position, vector3)
									end)
								end
							end

							return v1440
						end
					end

					return nil
				end

				if v1440 then
					return v1440
				end
			end

			if v1439 then
				return nil
			end

			if v35("autoShoot") then
				return t53.target(workspace.CurrentCamera.CFrame.Position, workspace.CurrentCamera.CFrame.LookVector)
			end

			return nil
		end,
		step = function()
			if t2.alive then
				if v35("autoShoot") or t53.auraOn() then
					if t86.target() then
						t86.press(not t86.down)
					else
						t86.press(false)
					end

					return
				end
			end

			t86.press(false)
		end
	}
end

local t87 = {
	note = "Off",
	doing = nil,
	last = nil,
	lastAt = 0,
	endAt = nil,
	partyAt = nil,
	lobbyAt = nil,
	boardTries = 0,
	badTruck = {},
	next = {},
	farAt = nil,
	progS = nil,
	progAt = 0,
	onAt = 0,
	cash0 = nil,
	file = "NEOX HUB/RoadToArea51_Farm.txt",
	CREWS = {
		"Solo",
		"Friends Only Crew",
		"Open Crew"
	},
	AMMO = {
		Pistol = "Pistol Ammo",
		Rifle = "Rifle Ammo",
		Shells = "Shotgun Shells",
		Sniper = "Sniper Ammo",
		Explosive = "Explosive Ammo"
	},
	FORCE = {
		"autoDrive",
		"autoLoot",
		"lootStopped",
		"lootReturn",
		"driveStopLoot",
		"driveStopPump",
		"driveStopTrader",
		"driveFight",
		"driveGuns",
		"fleeBoost",
		"grabGasCans",
		"autoSellOpen",
		"closeSell",
		"autoShop",
		"closeShop",
		"killAura",
		"autoEquip",
		"stayOnRv",
		"instantPrompts",
		"antiAfk",
		"autoReconnect"
	}
}

for _, v in ipairs(t87.FORCE) do
	t8[v] = true
end

t87.where = function()
	if workspace:GetAttribute("BootMode") == "Lobby" then
		if workspace:GetAttribute("LobbyComplete") ~= true then
			return "lobby"
		end
	end

	if workspace:GetAttribute("RunTerminated") ~= true then
		if workspace:GetAttribute("RunCompleted") ~= true then
			if t23.inRun() and t24.model() then
				return "run"
			end

			return "loading"
		end
	end

	return "ended"
end
t87.remote = function(p230, ...)
	local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local v1448 = Remotes and Remotes:FindFirstChild(p230)

	if v1448 and v1448:IsA("RemoteEvent") then
		return pcall(v1448.FireServer, v1448, ...)
	end

	return false
end
t87.invoke = function(p231, ...)
	local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local v1450 = Remotes and Remotes:FindFirstChild(p231)

	if not v1450 or not v1450:IsA("RemoteFunction") then
		return false
	end

	local v1451 = table.pack(...)
	local u1452

	task.spawn(function()
		u1452 = table.pack(pcall(v1450.InvokeServer, v1450, table.unpack(v1451, 1, v1451.n)))
	end)

	local now = os.clock()

	while not u1452 and os.clock() - now < 8 do
		task.wait(0.1)
	end

	local v1454 = u1452 ~= nil and u1452[1] == true

	v1454 = v1454 and type(u1452[2]) == "table" and u1452[2].ok == true

	return v1454
end

do
	t87.read = function()
		local ok, result = pcall(function()
			if type(isfile) == "function" and isfile(t87.file) then
				return readfile(t87.file)
			end

			return nil
		end)
		local v1457 = ok and type(result) == "string" and result or ""

		return v1457
	end
end

t87.saved = function()
	return t87.read():sub(1, 1) == "1"
end

do
	t87.restore = function()
		local runs = tonumber(t87.read():match(":(%d+)"))

		if runs and t2.stats.runs < runs then
			t2.stats.runs = runs
		end
	end
end

t87.save = function()
	pcall(function()
		if not (type(isfolder) ~= "function" or type(makefolder) ~= "function" or isfolder("NEOX HUB")) then
			makefolder("NEOX HUB")
		end

		if t3.fullFarm and t3.farmResume then
			writefile(t87.file, "1:" .. tostring(t2.stats.runs))
		elseif type(isfile) == "function" and type(delfile) == "function" and isfile(t87.file) then
			delfile(t87.file)
		end
	end)
end
t87.empty = function()
	local v1459, v1460, v1461 = t56.level()

	return v1459 ~= nil and not v1461 and v1459 <= math.max(v1460 * 0.02, 0.5)
end
t87.ammo = function(p232)
	local Ammo = t23.mod("Ammo")
	local n25 = 0

	for _, v in ipairs({
		LocalPlayer,
		v64()
	}) do
		if v then
			n25 = math.max(n25, v56(v:GetAttribute("R51Ammo_" .. p232), 0))
		end
	end

	local n26 = 0

	if Ammo and type(Ammo.max) == "function" then
		local ok, result = pcall(Ammo.max, p232)

		n26 = ok and v56(result, 0) or 0
	end

	return n25, n26
end
t87.gunTypes = function()
	local Ammo = t23.mod("Ammo")
	local t88 = {}
	local t89 = {}

	if not Ammo or type(Ammo.typeOf) ~= "function" then
		return t88
	end

	for _, v in ipairs(t66.guns()) do
		local ok, result = pcall(Ammo.typeOf, v.tool:GetAttribute("WeaponName") or v.tool.Name)

		if ok and type(result) == "string" and not t89[result] then
			t89[result] = true
			table.insert(t88, result)
		end
	end

	return t88
end
t87.shopList = function()
	local t90 = {}
	local v1477 = v65()

	if v1477 and v1477.MaxHealth > 0 and v1477.Health / v1477.MaxHealth < 0.7 then
		table.insert(t90, "Heal Me")
	end

	local v1478, v1479 = t24.health()

	if v1478 and v1479 and v1478 / v1479 < 0.7 then
		table.insert(t90, "Fix The RV")
	end

	for _, v in ipairs(t87.gunTypes()) do
		local v1482, v1483 = t87.ammo(v)

		if t87.AMMO[v] and v1483 > 0 and v1482 < v1483 * 0.5 then
			table.insert(t90, t87.AMMO[v])
		end
	end

	if t56.canCount() == 0 then
		table.insert(t90, "Gas Can")
	end

	if t50.have({
		RepairKit = true
	}) == 0 then
		table.insert(t90, "Repair Kit")
	end

	if t50.have({
		FirstAid = true,
		Bandage = true,
		SurgeInjector = true
	}) == 0 then
		table.insert(t90, "First Aid")
	end

	return t90
end

do
	t37.farmPick = function()
		local t91 = {}

		for _, v in ipairs(t87.shopList()) do
			local v1487 = t37.shopId(v)

			if v1487 then
				table.insert(t91, v1487)
			end
		end

		return t91
	end
end

do
	t87.safeReady = function(p233, p234, p235)
		local v1488 = v177(p233.model)

		if p233.open or p233.locked or not p233.code or not v1488 or p234 and p235 < (v1488 - p234).Magnitude then
			return false
		end

		local v1489 = t2.stepTries["safe:" .. v183(p233.model)]

		return not v1489 or v1489.n < 3 or os.clock() - v1489.at > 120
	end
end

t87.memo = {}
t87.cached = function(p236, p237, p238)
	local v1490 = t87.memo[p236]
	local now = os.clock()

	if v1490 and now - v1490.at < p237 then
		return v1490.v
	end

	local ok, result = pcall(p238)
	local v1494 = ok and result or nil

	t87.memo[p236] = {
		at = now,
		v = v1494
	}

	return v1494
end
t87.urgent = function()
	if t3.fullFarm then
		return t87.cached("urgent", 0.3, t87.urgentNow)
	end

	return nil
end

do
	t87.extra = function()
		if t3.fullFarm then
			return t87.cached("extra", 0.6, t87.extraNow)
		end

		return nil
	end
end

t87.urgentNow = function()
	if t87.empty() and t56.canCount() == 0 then
		return "fuel"
	end

	if t6.actionable() then
		return "goal"
	end

	for _, v in ipairs(t29.list({
		Revive = true
	}, 250)) do
		if t28.ready(v.prompt) then
			return "revive"
		end
	end

	return nil
end

do
	local function extraNow()
		local v1498 = v56(t3.stopRange, 120)

		if t56.burnWanted() and not t32.full() and t56.drum() and #t56.bodies(v1498) > 0 then
			return "bodies"
		end

		if not t32.full() then
			for _, v in ipairs(t32.list(v1498)) do
				if v48("junk:" .. v183(v.model)) then
					continue
				end

				return "junk"
			end
		end

		for _, v in ipairs(t71.list(v1498)) do
			if t71.upgrade(v) and not v48("gun:" .. v183(v.prompt)) and v53("gunA:" .. v183(v.prompt), 3, 300) then
				return "gun"
			end
		end

		local v1503 = t29.anchor()

		for _, v in ipairs(t34.list()) do
			if t87.safeReady(v, v1503, v1498) then
				return "safe"
			end
		end

		return nil
	end

	t87.extraNow = extraNow
end

t87.KEEP = {
	GasCan = true,
	RepairKit = true,
	FirstAid = true,
	Bandage = true,
	SurgeInjector = true,
	EnergyDrink = true,
	Dynamite = true,
	Molotov = true,
	MinigunAmmo = true
}

do
	t37.beforeSell = function()
		local n27 = 0

		for _, v in ipairs(t50.packed(t87.KEEP)) do
			if n27 >= 4 then
				break
			end

			t23.fire("PackToBar", v)
			n27 += 1
			task.wait(0.35)
		end

		if n27 > 0 then
			task.wait(0.4)
		end
	end
end

t68.urgent = t87.urgent
t68.extra = t87.extra

do
	t87.repairStep = function()
		local v1509, v1510 = t24.health()

		if v1509 and not (v1510 * 0.8 <= v1509) then
			if not v48("repair") then
				v48("repair", 8)
				t41.repair()

				return
			end
		end
	end
end

t87.fuelStep = function()
	if not t87.empty() or not t56.parked() or t56.canCount() > 0 then
		return
	end

	local v1511 = t29.nearest({
		["Gas Cans"] = true
	}, 900)

	if v1511 then
		t56.note = "Out of fuel, grabbing a gas can"

		if t28.use(v1511.prompt) then
			local stats = t2.stats

			stats.loot += 1
		end

		return
	end

	if #t56.siphons() > 0 then
		return
	end

	local v1513 = t37.pending(900)[1]

	if not v1513 or v48("farmFuelTrade", 10) then
		t56.note = "Out of fuel and no gas nearby"

		return
	end

	t56.note = "Out of fuel, buying a gas can"
	t37.visit(v1513)
end
t87.INPLACE = {
	{
		"AutoDrive",
		0.1,
		t68.step
	},
	{
		"AutoEscape",
		0.09,
		t50.escapeStep
	},
	{
		"AutoGetUp",
		0.5,
		t50.getUpStep
	},
	{
		"AutoHeal",
		0.5,
		t50.healStep
	},
	{
		"AutoEnergy",
		0.5,
		t62.energyStep
	},
	{
		"AutoThrow",
		0.5,
		t62.throwStep
	},
	{
		"AutoSkipIntro",
		1,
		t50.introStep
	},
	{
		"AutoUpgrade",
		3,
		t41.step
	},
	{
		"AutoRepair",
		2,
		t87.repairStep
	}
}
t87.MOVERS = {
	{
		"AutoRevive",
		0.5,
		t50.reviveStep,
		"Reviving a crew mate"
	},
	{
		"AutoBodies",
		0.5,
		t56.bodyStep,
		"Burning dead bodies for fuel"
	},
	{
		"AutoGasCan",
		0.5,
		t56.canStep,
		"Refueling the RV"
	},
	{
		"AutoSiphon",
		0.75,
		t56.siphonStep,
		"Siphoning fuel from a car"
	},
	{
		"AutoPump",
		1,
		t56.pumpStep,
		"Filling up at a pump"
	},
	{
		"FarmFuel",
		1,
		t87.fuelStep,
		"Out of fuel, getting gas"
	},
	{
		"AutoKit",
		1,
		t61.step,
		"Fixing the RV with a kit"
	},
	{
		"AutoChip",
		2,
		t62.chipStep,
		"Chipping in scrap"
	},
	{
		"AutoGuns",
		0.5,
		t71.step,
		"Grabbing a better gun"
	},
	{
		"AutoSafes",
		0.5,
		t34.step,
		"Cracking a safe"
	},
	{
		"AutoLoot",
		0.15,
		t29.step,
		"Looting"
	},
	{
		"AutoJunk",
		0.3,
		t32.step,
		"Packing junk"
	}
}
t87.moverStep = function()
	if t87.where() ~= "run" or not t22.alive() or t22.down() then
		t87.doing = nil

		return
	end

	for _, mover in ipairs(t87.MOVERS) do
		local v1516 = mover[1]

		if not t10[v1516] then
			if (t87.next[v1516] or 0) <= os.clock() then
				t87.next[v1516] = os.clock() + mover[2]

				local teleports = t2.stats.teleports

				t87.doing = mover[4]
				pcall(mover[3])
				t87.doing = nil

				if t2.stats.teleports ~= teleports then
					local v1518 = mover[4]
					local now = os.clock()

					t87.last = v1518
					t87.lastAt = now

					return
				end
			end
		end

		if not t3.fullFarm or not t22.alive() or t22.down() then
			return
		end
	end
end
t87.crewOf = function(p239)
	local n28 = 0
	local attribute = p239:GetAttribute("Crew")

	if type(attribute) == "string" then
		for _ in attribute:gmatch("[^,]+") do
			n28 += 1
		end
	end

	return n28
end
t87.truck = function()
	local v1523 = v62()
	local t92
	local huge = math.huge

	for _, v in ipairs(CollectionService:GetTagged("SpawnTruck")) do
		if v:IsA("Model") and v:IsDescendantOf(workspace) and v:GetAttribute("Boardable") == true and t87.crewOf(v) == 0 then
			if (t87.badTruck[v] or 0) < os.clock() then
				local v1528
				local v1529

				for _, descendant in ipairs(v:GetDescendants()) do
					if descendant:IsA("BasePart") then
						if descendant.Name == "BackOfTruck" then
							v1528 = descendant
						elseif descendant.Name == "Van" then
							v1529 = descendant
						end
					end
				end

				if v1528 then
					local Magnitude = v1523 and (v1528.Position - v1523.Position).Magnitude or 0

					if Magnitude < huge then
						t92 = {
							truck = v,
							door = v1528,
							van = v1529
						}
						huge = Magnitude
					end
				end
			end
		end
	end

	return t92
end

do
	t87.board = function(p240)
		local door = p240.door
		local Position = p240.van and p240.van.Position or door.Position
		local v1535 = door.Position - Vector3.new(0, door.Size.Y / 2, 0)
		local t93 = {
			v1535,
			v1535 + (Position - door.Position) * Vector3.new(0.3, 0, 0.3),
			Vector3.new(Position.X, v1535.Y, Position.Z)
		}

		t87.boardTries += 1
		t26.place(t93[(t87.boardTries - 1) % #t93 + 1], Position)

		if t87.boardTries >= 6 then
			t87.boardTries = 0
			t87.badTruck[p240.truck] = os.clock() + 60
		end
	end
end

t87.claimStep = function()
	if t87.where() ~= "lobby" then
		return
	end

	local n29 = 0

	if LocalPlayer:GetAttribute("R51StreakReady") == true and not v48("farmStreak", 20) and t87.invoke("DailyStreakClaim") then
		n29 += 1
	end

	if not v48("farmBadges", 45) and t87.invoke("BadgeClaim", "All") then
		n29 += 1
	end

	if not v48("farmFoes", 45) and t87.invoke("EnemyIndexClaim", "All") then
		n29 += 1
	end

	if n29 > 0 then
		local stats = t2.stats

		stats.claims += n29
		v43("Rewards", "Claimed " .. n29 .. " lobby reward" .. (n29 == 1 and "" or "s") .. ".", "Success")
	end
end

do
	t87.lobbyStep = function()
		t87.lobbyAt = t87.lobbyAt or os.clock()

		if LocalPlayer:GetAttribute("Launching") == true then
			t87.note = "Truck is leaving for the road"

			return
		end

		if v35("farmHop") and os.clock() - t87.lobbyAt > 240 and not v48("farmHop", 60) then
			t87.note = "Lobby is stuck, moving to another lobby"
			t87.save()

			if LocalPlayer:GetAttribute("IsInParty") == true then
				t87.remote("ExitParty")
			end

			if v111(false) then
				return
			end
		end

		if LocalPlayer:GetAttribute("IsInParty") ~= true then
			t87.partyAt = nil

			if not t22.alive() then
				t87.note = "Waiting to spawn"

				return
			end

			if t87.claimHook then
				pcall(t87.claimHook)
			end

			if v48("farmBoard") then
				return
			end

			local v1539 = t87.truck()

			if not v1539 then
				t87.note = "Waiting for a free truck"

				return
			end

			t87.note = "Getting in a truck"
			v48("farmBoard", 2.5)
			t87.board(v1539)

			return
		end

		t87.boardTries = 0
		t87.partyAt = t87.partyAt or os.clock()

		if LocalPlayer:GetAttribute("IsCreatingParty") == true then
			t87.note = "Starting a new run"

			if not v48("farmParty", 4) then
				local farmCrew = t3.farmCrew or "Solo"

				t87.remote("CreateParty", {
					MaxPlayers = farmCrew == "Solo" and 1 or math.clamp(math.floor(v56(t3.crewSize, 4)), 2, 4),
					FriendsOnly = farmCrew ~= "Open Crew"
				})
			end
		else
			t87.note = "In a truck, waiting for it to leave"
		end

		if os.clock() - t87.partyAt > 90 and not v48("farmExit", 15) then
			t87.partyAt = nil
			t87.note = "Truck took too long, trying another"
			t87.remote("ExitParty")
		end
	end
end

t87.runReport = function()
	local v1541 = workspace:GetAttribute("RunCompleted") == true and "Made it to Area 51!"

	return (v1541 or "The run ended.") .. "\n**Road:** " .. t68.progressText() .. "\n**Runs Finished:** " .. t2.stats.runs .. "\n**Cash:** $" .. t82.money(t23.cash()) .. "\n**Scrap:** " .. t82.money(t23.scrap()) .. "\n**Loot Picked Up:** " .. t2.stats.loot
end
t87.endStep = function()
	if not t87.endAt then
		t87.endAt = os.clock()

		local stats = t2.stats

		stats.runs += 1
		pcall(t5.record)
		t87.save()
		t68.stop()

		if v35("hookRun") and t21 then
			task.spawn(t21.send, "Run Finished", t87.runReport(), 2278750)
		end

		local v1543 = v56(t3.farmStopAt, 0)

		if v1543 > 0 and v1543 <= t2.stats.runs then
			v43("Full Auto Farm", "Finished " .. t2.stats.runs .. " runs. Farm turned off.", "Success")
			task.defer(function()
				if not pcall(function()
					t19.fullFarm:Set(false)
				end) or t3.fullFarm then
					t87.set(false)
				end
			end)

			return
		end
	end

	if os.clock() - t87.endAt < 8 then
		t87.note = "Run over, collecting rewards"

		return
	end

	t87.note = "Heading to the next run"

	if not v48("farmBack", 12) then
		t87.remote("GameOverToLobby")
	end
end

do
	t87.step = function()
		local v1544 = t87.where()

		if v1544 ~= "ended" then
			t87.endAt = nil
		end

		if v1544 ~= "lobby" then
			t87.partyAt = nil
			t87.lobbyAt = nil
			t87.boardTries = 0
		end

		if v1544 ~= "run" then
			t87.farAt = nil
			t87.progS = nil
		end

		if v1544 == "lobby" then
			t87.lobbyStep()
		elseif v1544 == "ended" then
			t87.endStep()
		elseif v1544 ~= "run" then
			t87.note = "Waiting for the game to load"
		elseif not t22.alive() then
			t87.note = "Dead, waiting to respawn"
		elseif t22.down() then
			t87.note = v55("R51ChupaPin") ~= nil and "Pinned, breaking free" or "Knocked down, getting back up"
		elseif t87.guard() then
			t87.note = t87.last or "Fixing a stuck spot"
		elseif t87.doing then
			t87.note = t87.doing
		elseif not t68.taken() or t68.seated() then
			t87.note = t68.note
		else
			t87.note = t24.stopped() and "Another player is driving, looting while stopped" or "Another player is driving"
		end
	end
end

do
	t87.guard = function()
		local now = os.clock()
		local v1546 = v62()
		local v1547 = t24.pos()

		if v1546 and v1547 and not t87.doing and t2.busyUntil + 2 < now and (v1546.Position - v1547).Magnitude > 300 then
			t87.farAt = t87.farAt or now

			if now - t87.farAt > 8 then
				t87.farAt = nil
				t87.last = "Got back to the RV"
				t87.lastAt = now
				t29.away = false
				t24.goInside()

				return true
			end
		else
			t87.farAt = nil
		end

		local v1548 = t24.model()
		local progS = v1548 and tonumber(v1548:GetAttribute("S"))

		if not progS or not t68.seated() or t68.stopFor ~= nil then
			t87.progS = progS
			t87.progAt = now

			return false
		end

		if not t87.progS or t87.progS + 5 < progS then
			t87.progS = progS
			t87.progAt = now

			return false
		end

		local v1550 = t56.level()
		local _, _, v1553 = t56.level()

		if not (now - t87.progAt > 75) or not v1553 and (not v1550 or not (v1550 > 0.5)) then
			return false
		end

		t87.progS = progS
		t87.progAt = now
		t87.last = "Reset a stuck drive"
		t87.lastAt = now
		t68.stop()
		t68.ignore = {}
		v728()
		t24.goInside()

		return true
	end
end

do
	t87.perHour = function()
		if not t3.fullFarm or not t87.cash0 then
			return "Turn on the farm to measure"
		end

		local v1554 = (os.clock() - t87.onAt) / 60

		if v1554 < 2 then
			return "Measuring..."
		end

		return "$" .. t82.money(math.floor(math.max(t2.stats.cash - t87.cash0, 0) / v1554 * 60)) .. " / hour  (this server)"
	end
end

do
	t87.set = function(p241)
		local v1555 = t3.fullFarm == true

		t3.fullFarm = p241 == true

		if t3.fullFarm and not v1555 then
			t87.onAt = os.clock()
			t87.cash0 = t2.stats.cash
		end

		if t3.fullFarm then
			t28.hook()
			t68.hook()
			t66.driverTools(true)
			pcall(t53.hook)

			for _, v in ipairs(t87.INPLACE) do
				local v1558 = v[1]
				local v1559 = v[3]

				v40("Farm" .. v1558, v[2], function()
					if not (t10[v1558] or t87.where() ~= "run") then
						v1559()

						return
					end
				end)
			end

			v40("FarmMovers", 0.1, t87.moverStep)
			v40("FarmMain", 0.5, t87.step)
		else
			for _, v in ipairs(t87.INPLACE) do
				v42("Farm" .. v[1])
			end

			v42("FarmMovers")
			v42("FarmMain")

			if not t10.AutoDrive then
				t68.stop()
			end

			if not v35("autoShoot") then
				t86.press(false)
			end

			t66.driverTools(t3.driveGuns == true)
			t53.fighting = false
			t87.doing = nil
			t87.note = "Off"
		end

		t87.save()
	end
end

t87.text = function()
	if t3.fullFarm then
		return t87.note
	end

	return "Full Auto Farm is off"
end
t87.rvText = function()
	local v1562, v1563 = t24.health()

	if v1562 then
		return math.floor(v1562 + 0.5) .. " / " .. math.floor(v1563 + 0.5) .. "  (" .. math.floor(v1562 / v1563 * 100 + 0.5) .. "%)"
	end

	return "Not on the road"
end

do
	t87.packText = function()
		local v1564, v1565 = t32.space()

		return v1564 .. " / " .. v1565 .. (v1564 >= v1565 and "  (Full)" or "")
	end
end

do
	t87.lastText = function()
		if t87.last then
			return t87.last .. "  (" .. math.floor(os.clock() - t87.lastAt) .. "s ago)"
		end

		return "Nothing yet"
	end
end

local t94 = {
	gui = nil,
	body = nil
}

do
	t94.remove = function()
		if t94.gui then
			t94.gui:Destroy()
			t94.gui = nil
			t94.body = nil
		end
	end
end

t94.build = function()
	if t94.gui then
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
	Frame.Size = UDim2.fromOffset(300, 0)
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
	local u1576 = false
	local u1577
	local u1578

	Frame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			local Position = Frame.Position
			local Position2 = input.Position

			u1576 = true
			u1577 = Position
			u1578 = Position2
		end
	end)
	Frame.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			u1576 = false
		end
	end)
	table.insert(t9, UserInputService2.InputChanged:Connect(function(input)
		if u1576 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local v1581 = input.Position - u1578

			Frame.Position = UDim2.new(u1577.X.Scale, u1577.X.Offset + v1581.X, u1577.Y.Scale, u1577.Y.Offset + v1581.Y)
		end
	end))
	t94.gui = ScreenGui
	t94.body = TextLabel2
end

do
	t94.step = function()
		if not t94.body then
			return
		end

		local v1582, v1583 = t53.nearest()
		local body = t94.body
		local v1586 = "Cash: $" .. t82.money(t23.cash()) .. "   Scrap: " .. t82.money(t23.scrap())
		local v1587 = "RV: " .. t82.rvText()
		local v1588 = "Fuel: " .. t56.text()
		local v1589 = "Drive: " .. (v35("autoDrive") and t68.note or t68.seatText())
		local closestEnemy = v1582 and t53.name(v1582) .. " (" .. math.floor(v1583 + 0.5) .. "m)" or "None"
		local v1591 = "Loot Nearby: " .. #t29.list(nil, v56(t3.lootRange, 150))
		local v1592 = "Now: " .. t29.note
		local t95 = {
			v1586,
			v1587,
			v1588,
			v1589,
			"Closest Enemy: " .. closestEnemy,
			v1591,
			v1592
		}

		body.Text = table.concat(t95, "\n")
	end
end

do
	t94.sync = function(p242)
		if p242 then
			t94.build()
			v40("Overlay", 0.5, t94.step)
		else
			v42("Overlay")
			t94.remove()
		end
	end
end

local t96 = {
	bound = false,
	saved = nil,
	jumpSaved = nil,
	hipSaved = nil
}

do
	local function frame()
		if not t2.alive then
			return
		end

		local v1595 = v65()

		if v35("jumpOn") and v1595 then
			if not t96.jumpSaved then
				t96.jumpSaved = {
					use = v1595.UseJumpPower,
					power = v1595.JumpPower,
					height = v1595.JumpHeight
				}
			end

			if not v1595.UseJumpPower then
				v1595.UseJumpPower = true
			end

			local v1596 = v56(t3.jumpPower, 70)

			if v1595.JumpPower ~= v1596 then
				v1595.JumpPower = v1596
			end
		elseif t96.jumpSaved and v1595 then
			pcall(function()
				v1595.UseJumpPower = t96.jumpSaved.use
				v1595.JumpPower = t96.jumpSaved.power
				v1595.JumpHeight = t96.jumpSaved.height
			end)
			t96.jumpSaved = nil
		end

		if v35("hipOn") and v1595 then
			if not t96.hipSaved then
				t96.hipSaved = v1595.HipHeight
			end

			local v1597 = v56(t3.hipHeight, 4)

			if math.abs(v1595.HipHeight - v1597) > 0.01 then
				v1595.HipHeight = v1597
			end
		elseif t96.hipSaved and v1595 then
			pcall(function()
				v1595.HipHeight = t96.hipSaved
			end)
			t96.hipSaved = nil
		end

		if v35("thirdPerson") then
			if not t96.saved then
				t96.saved = {
					mode = LocalPlayer.CameraMode,
					min = LocalPlayer.CameraMinZoomDistance,
					max = LocalPlayer.CameraMaxZoomDistance
				}
			end

			local v1598 = v56(t3.camDist, 12)

			if LocalPlayer.CameraMode ~= Enum.CameraMode.Classic then
				LocalPlayer.CameraMode = Enum.CameraMode.Classic
			end

			if LocalPlayer.CameraMaxZoomDistance ~= v1598 then
				LocalPlayer.CameraMaxZoomDistance = v1598
			end

			if LocalPlayer.CameraMinZoomDistance ~= v1598 then
				LocalPlayer.CameraMinZoomDistance = v1598
			end

			pcall(function()
				local v1599 = v713()

				if v1599.FORCE_FIRST_PERSON then
					v1599.FORCE_FIRST_PERSON = false
				end
			end)

			if v1595 then
				local vector3 = Vector3.new(v56(t3.shoulder, 2), v56(t3.shoulderUp, 1), 0)

				if v1595.CameraOffset ~= vector3 then
					v1595.CameraOffset = vector3
				end
			end

			if v35("thirdLock") and not t80.mouseFree and UserInputService.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
				UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
			end
		elseif t96.saved then
			pcall(function()
				LocalPlayer.CameraMaxZoomDistance = t96.saved.max
				LocalPlayer.CameraMinZoomDistance = t96.saved.min
				LocalPlayer.CameraMode = t96.saved.mode
			end)

			if v1595 then
				v1595.CameraOffset = Vector3.zero
			end

			t96.saved = nil
		end
	end

	t96.frame = frame
end

t96.restore = function()
	local v1601 = v65()

	if t96.jumpSaved and v1601 then
		pcall(function()
			v1601.UseJumpPower = t96.jumpSaved.use
			v1601.JumpPower = t96.jumpSaved.power
			v1601.JumpHeight = t96.jumpSaved.height
		end)
	end

	if t96.hipSaved and v1601 then
		pcall(function()
			v1601.HipHeight = t96.hipSaved
		end)
	end

	if t96.saved then
		pcall(function()
			LocalPlayer.CameraMaxZoomDistance = t96.saved.max
			LocalPlayer.CameraMinZoomDistance = t96.saved.min
			LocalPlayer.CameraMode = t96.saved.mode
		end)

		if v1601 then
			v1601.CameraOffset = Vector3.zero
		end
	end

	t96.jumpSaved = nil
	t96.hipSaved = nil
	t96.saved = nil

	if t96.bound then
		t96.bound = false
		pcall(function()
			RunService:UnbindFromRenderStep("NEOX_R51_View")
		end)
	end
end
t96.sync = function()
	local v1602 = v35("jumpOn") or v35("hipOn") or v35("thirdPerson") or t96.saved ~= nil or t96.jumpSaved ~= nil or t96.hipSaved ~= nil

	if not v1602 or t96.bound then
		if not v1602 and t96.bound then
			t96.bound = false
			pcall(function()
				RunService:UnbindFromRenderStep("NEOX_R51_View")
			end)
		end
	else
		t96.bound = true
		pcall(function()
			RunService:BindToRenderStep("NEOX_R51_View", Enum.RenderPriority.Camera.Value - 1, t96.frame)
		end)
	end
end
t96.set = function(p243)
	local function v1603(p244)
		if type(p244) == "table" then
			p244 = p244[1]
		end

		t3[p243] = p244
		t96.sync()

		if p244 == false then
			task.delay(0.1, function()
				pcall(t96.frame)
				t96.sync()
			end)
		end
	end

	return v1603
end

local t97

t97 = {
	gui = nil,
	cross = nil,
	ring = nil,
	lines = {},
	dashes = {},
	bound = false,
	spin = 0,
	target = nil,
	hl = nil,
	STYLES = {
		"Classic",
		"Plus",
		"Dot",
		"Circle",
		"Circle With Dot",
		"T-Shape",
		"X",
		"Box",
		"Chevron",
		"Diamond"
	},
	RINGS = {
		"Solid",
		"Dashed",
		"Double Ring",
		"Glow",
		"Dots"
	},
	root = function()
		if t97.gui then
			if t97.gui.Parent then
				return t97.gui
			end
		end

		local ScreenGui = Instance.new("ScreenGui")

		ScreenGui.Name = "NeoxRoadReticle"
		ScreenGui.IgnoreGuiInset = true
		ScreenGui.ResetOnSpawn = false
		ScreenGui.DisplayOrder = 50
		ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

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

		t97.gui = ScreenGui

		return ScreenGui
	end,
	clearLines = function()
		for _, line in ipairs(t97.lines) do
			line:Destroy()
		end

		table.clear(t97.lines)
	end
}

do
	t97.segment = function(p245, p246, p247, p248, p249, p250, p251, p252)
		local v1609 = (p246 + p247) / 2
		local Magnitude = (p247 - p246).Magnitude
		local Frame = Instance.new("Frame")

		Frame.BorderSizePixel = 0
		Frame.AnchorPoint = Vector2.new(0.5, 0.5)
		Frame.Position = UDim2.fromOffset(v1609.X, v1609.Y)
		Frame.Size = UDim2.fromOffset(math.max(Magnitude, p248), p248)
		Frame.Rotation = math.deg(math.atan2(p247.Y - p246.Y, p247.X - p246.X))
		Frame.BackgroundColor3 = p249
		Frame.BackgroundTransparency = p250
		Frame.ZIndex = p252 or 3

		if p251 then
			local UIStroke = Instance.new("UIStroke")

			UIStroke.Color = Color3.new(0, 0, 0)
			UIStroke.Thickness = 1
			UIStroke.Transparency = math.min(p250 + 0.1, 1)
			UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			UIStroke.Parent = Frame
		end

		Frame.Parent = p245
		table.insert(t97.lines, Frame)

		return Frame
	end
end

t97.circle = function(p253, p254, p255, p256, p257, p258, p259, p260)
	local Frame = Instance.new("Frame")

	Frame.AnchorPoint = Vector2.new(0.5, 0.5)
	Frame.Position = UDim2.fromOffset(0, 0)
	Frame.Size = UDim2.fromOffset(p254 * 2, p254 * 2)
	Frame.BackgroundColor3 = p256
	Frame.BackgroundTransparency = p259 and p257 or 1
	Frame.BorderSizePixel = 0
	Frame.ZIndex = p260 or 3

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(1, 0)
	UICorner.Parent = Frame

	if p255 > 0 then
		local UIStroke = Instance.new("UIStroke")

		UIStroke.Color = p256
		UIStroke.Thickness = p255
		UIStroke.Transparency = p257
		UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		UIStroke.Parent = Frame

		if p258 then
			local UIStroke2 = Instance.new("UIStroke")

			UIStroke2.Color = Color3.new(0, 0, 0)
			UIStroke2.Thickness = p255 + 2
			UIStroke2.Transparency = math.min(p257 + 0.3, 1)
			UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			UIStroke2.Parent = Frame
			UIStroke.Parent = nil

			local Frame2 = Instance.new("Frame")

			Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
			Frame2.Position = UDim2.fromScale(0.5, 0.5)
			Frame2.Size = UDim2.fromScale(1, 1)
			Frame2.BackgroundTransparency = 1
			Frame2.ZIndex = (p260 or 3) + 1

			local UICorner2 = Instance.new("UICorner")

			UICorner2.CornerRadius = UDim.new(1, 0)
			UICorner2.Parent = Frame2
			UIStroke.Parent = Frame2
			Frame2.Parent = Frame
		end
	end

	Frame.Parent = p253
	table.insert(t97.lines, Frame)

	return Frame
end

do
	t97.key = function()
		return table.concat({
			tostring(t3.crossStyle),
			v56(t3.crossSize, 8),
			v56(t3.crossGap, 4),
			v56(t3.crossThick, 2),
			v56(t3.crossAlpha, 0),
			tostring(v35("crossDot")),
			tostring(v35("crossOutline")),
			tostring(t97.color())
		}, "|")
	end
end

t97.color = function()
	if v35("crossFeedback") and t97.target then
		return t3.crossHitColor or Color3.fromRGB(255, 60, 60)
	end

	return t3.crossColor or Color3.fromRGB(255, 255, 255)
end

do
	t97.build = function()
		t97.clearLines()

		if t97.cross then
			t97.cross:Destroy()
		end

		local Frame = Instance.new("Frame")

		Frame.Name = "Cross"
		Frame.BackgroundTransparency = 1
		Frame.Size = UDim2.fromOffset(0, 0)
		Frame.AnchorPoint = Vector2.new(0.5, 0.5)
		Frame.Parent = t97.root()
		t97.cross = Frame

		local crossStyle = t3.crossStyle or "Classic"
		local v1621 = v56(t3.crossSize, 8)
		local v1622 = v56(t3.crossGap, 4)
		local v1623 = v56(t3.crossThick, 2)
		local v1624 = math.clamp(v56(t3.crossAlpha, 0) / 100, 0, 1)
		local v1625 = t97.color()
		local v1626 = v35("crossOutline")

		local function v1627(p261, p262)
			t97.segment(Frame, p261, p262, v1623, v1625, v1624, v1626)
		end

		if crossStyle == "Classic" then
			v1627(Vector2.new(v1622, 0), Vector2.new(v1622 + v1621, 0))
			v1627(Vector2.new(-v1622, 0), Vector2.new(-v1622 - v1621, 0))
			v1627(Vector2.new(0, v1622), Vector2.new(0, v1622 + v1621))
			v1627(Vector2.new(0, -v1622), Vector2.new(0, -v1622 - v1621))
		elseif crossStyle == "Plus" then
			v1627(Vector2.new(-v1621 - v1622, 0), Vector2.new(v1621 + v1622, 0))
			v1627(Vector2.new(0, -v1621 - v1622), Vector2.new(0, v1621 + v1622))
		elseif crossStyle == "Circle" or crossStyle == "Circle With Dot" then
			t97.circle(Frame, v1622 + v1621 / 2, v1623, v1625, v1624, v1626, false)
		elseif crossStyle == "T-Shape" then
			v1627(Vector2.new(v1622, 0), Vector2.new(v1622 + v1621, 0))
			v1627(Vector2.new(-v1622, 0), Vector2.new(-v1622 - v1621, 0))
			v1627(Vector2.new(0, v1622), Vector2.new(0, v1622 + v1621))
		elseif crossStyle == "X" then
			for _, v in ipairs({
				Vector2.new(0.7071, 0.7071),
				Vector2.new(-0.7071, 0.7071),
				Vector2.new(0.7071, -0.7071),
				Vector2.new(-0.7071, -0.7071)
			}) do
				v1627(v * v1622, v * (v1622 + v1621))
			end
		elseif crossStyle == "Box" then
			local v1630 = v1622 + v1621 / 2

			v1627(Vector2.new(-v1630, -v1630), Vector2.new(v1630, -v1630))
			v1627(Vector2.new(-v1630, v1630), Vector2.new(v1630, v1630))
			v1627(Vector2.new(-v1630, -v1630), Vector2.new(-v1630, v1630))
			v1627(Vector2.new(v1630, -v1630), Vector2.new(v1630, v1630))
		elseif crossStyle == "Chevron" then
			v1627(Vector2.new(-v1621, v1622 + v1621), Vector2.new(0, v1622))
			v1627(Vector2.new(v1621, v1622 + v1621), Vector2.new(0, v1622))
		elseif crossStyle == "Diamond" then
			local v1631 = v1622 + v1621 / 2

			v1627(Vector2.new(0, -v1631), Vector2.new(v1631, 0))
			v1627(Vector2.new(v1631, 0), Vector2.new(0, v1631))
			v1627(Vector2.new(0, v1631), Vector2.new(-v1631, 0))
			v1627(Vector2.new(-v1631, 0), Vector2.new(0, -v1631))
		end

		if crossStyle == "Dot" or crossStyle == "Circle With Dot" or v35("crossDot") then
			local v1632 = t97.circle(Frame, math.max(v1623 + 1, 3) / 2, 0, v1625, v1624, false, true, 4)

			if v1626 then
				local UIStroke = Instance.new("UIStroke")

				UIStroke.Color = Color3.new(0, 0, 0)
				UIStroke.Thickness = 1
				UIStroke.Transparency = math.min(v1624 + 0.1, 1)
				UIStroke.Parent = v1632
			end
		end

		t97.builtKey = t97.key()
	end
end

do
	t97.radius = function()
		if not workspace.CurrentCamera then
			return 100
		end

		local v1634 = math.rad(workspace.CurrentCamera.FieldOfView / 2)
		local v1635 = math.rad(math.clamp(v56(t3.aimFov, 25), 1, 89))

		return math.tan(v1635) / math.tan(v1634) * (workspace.CurrentCamera.ViewportSize.Y / 2)
	end
end

t97.buildRing = function()
	if t97.ring then
		t97.ring:Destroy()
	end

	for _, dashe in ipairs(t97.dashes) do
		dashe:Destroy()
	end

	table.clear(t97.dashes)

	local Frame = Instance.new("Frame")

	Frame.Name = "Ring"
	Frame.BackgroundTransparency = 1
	Frame.AnchorPoint = Vector2.new(0.5, 0.5)
	Frame.Size = UDim2.fromOffset(0, 0)
	Frame.Parent = t97.root()
	t97.ring = Frame

	local ringStyle = t3.ringStyle or "Solid"
	local ringColor = t3.ringColor or Color3.fromRGB(255, 255, 255)
	local backgroundTransparency = math.clamp(v56(t3.ringAlpha, 30) / 100, 0, 1)
	local v1642 = v56(t3.ringThick, 2)

	local function createFrame(p263, p264, p265, p266)
		local Frame2 = Instance.new("Frame")

		Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
		Frame2.Position = UDim2.fromOffset(0, 0)
		Frame2.BackgroundColor3 = ringColor
		Frame2.BackgroundTransparency = p266 and math.clamp(v56(t3.ringFillAlpha, 85) / 100, 0, 1) or 1
		Frame2.BorderSizePixel = 0

		local UICorner = Instance.new("UICorner")

		UICorner.CornerRadius = UDim.new(1, 0)
		UICorner.Parent = Frame2

		if p264 > 0 then
			local UIStroke = Instance.new("UIStroke")

			UIStroke.Color = ringColor
			UIStroke.Thickness = p264
			UIStroke.Transparency = p265
			UIStroke.Parent = Frame2
		end

		Frame2:SetAttribute("Scale", p263)
		Frame2.Parent = Frame
		table.insert(t97.dashes, Frame2)

		return Frame2
	end

	if ringStyle == "Dashed" or ringStyle == "Dots" then
		local v1647 = ringStyle == "Dashed" and 36 or 48

		for i = 1, v1647 do
			local Frame2 = Instance.new("Frame")

			Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
			Frame2.BorderSizePixel = 0
			Frame2.BackgroundColor3 = ringColor
			Frame2.BackgroundTransparency = backgroundTransparency
			Frame2:SetAttribute("Dash", i / v1647)
			Frame2:SetAttribute("Kind", ringStyle)

			if ringStyle == "Dots" then
				local UICorner = Instance.new("UICorner")

				UICorner.CornerRadius = UDim.new(1, 0)
				UICorner.Parent = Frame2
			end

			Frame2.Parent = Frame
			table.insert(t97.dashes, Frame2)
		end

		if v35("ringFill") then
			createFrame(1, 0, backgroundTransparency, true)
		end
	elseif ringStyle == "Double Ring" then
		createFrame(1, v1642, backgroundTransparency, v35("ringFill"))
		createFrame(0.92, math.max(v1642 - 1, 1), math.min(backgroundTransparency + 0.25, 1), false)
	elseif ringStyle == "Glow" then
		createFrame(1, v1642 + 6, math.min(backgroundTransparency + 0.6, 1), false)
		createFrame(1, v1642 + 3, math.min(backgroundTransparency + 0.4, 1), false)
		createFrame(1, v1642, backgroundTransparency, v35("ringFill"))
	else
		createFrame(1, v1642, backgroundTransparency, v35("ringFill"))
	end

	t97.ringKey = t97.ringSig()
end
t97.ringSig = function()
	return table.concat({
		tostring(t3.ringStyle),
		tostring(t3.ringColor),
		v56(t3.ringAlpha, 30),
		v56(t3.ringThick, 2),
		tostring(v35("ringFill")),
		v56(t3.ringFillAlpha, 85)
	}, "|")
end

do
	t97.aimPoint = function()
		if t80.mouseFree or v35("thirdPerson") and not v35("thirdLock") then
			return UserInputService:GetMouseLocation()
		end

		return workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize / 2 or Vector2.new(0, 0)
	end
end

do
	t97.findTarget = function()
		if not workspace.CurrentCamera then
			return nil
		end

		local v1651

		if t53.auraOn() then
			v1651 = t53.auraTarget()
		end

		if not v1651 and (v35("silentAim") or v35("crossFeedback") or v35("highlightTarget")) then
			v1651 = t53.target(workspace.CurrentCamera.CFrame.Position, workspace.CurrentCamera.CFrame.LookVector)
		end

		return v1651
	end
end

t97.highlight = function(p267)
	local Model = p267 and p267:FindFirstAncestorWhichIsA("Model")

	if not v35("highlightTarget") or not Model then
		if t97.hl then
			t97.hl.Enabled = false
		end

		return
	end

	if not t97.hl or not t97.hl.Parent then
		local Highlight = Instance.new("Highlight")

		Highlight.Name = "NeoxTarget"
		Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		Highlight.FillTransparency = 0.55
		Highlight.OutlineTransparency = 0
		Highlight.Parent = t97.root()
		t97.hl = Highlight
	end

	local targetColor = t3.targetColor or Color3.fromRGB(255, 60, 60)

	t97.hl.FillColor = targetColor
	t97.hl.OutlineColor = targetColor

	if t97.hl.Adornee ~= Model then
		t97.hl.Adornee = Model
	end

	t97.hl.Enabled = true
end
t97.frame = function(p268)
	if not t2.alive then
		return
	end

	local v1655 = v35("crosshair")
	local v1656 = v35("aimRing")

	if not (v1655 or v1656 or v35("highlightTarget")) then
		return
	end

	t97.target = (v35("crossFeedback") or v35("highlightTarget")) and t97.findTarget() or nil
	t97.highlight(t97.target)

	local v1657 = t97.aimPoint()

	if v1655 then
		if not t97.cross or not t97.cross.Parent or t97.builtKey ~= t97.key() then
			t97.build()
		end

		t97.cross.Visible = true
		t97.cross.Position = UDim2.fromOffset(v1657.X, v1657.Y)
		t97.cross.Rotation = v56(t3.crossRot, 0)
	elseif t97.cross then
		t97.cross.Visible = false
	end

	if v1656 then
		if not t97.ring or not t97.ring.Parent or t97.ringKey ~= t97.ringSig() then
			t97.buildRing()
		end

		local v1658 = t97.radius()

		t97.ring.Visible = true
		t97.ring.Position = UDim2.fromOffset(v1657.X, v1657.Y)

		if v35("ringSpin") then
			t97.spin = (t97.spin + (p268 or 0.016) * 0.25) % 1
		end

		local v1659 = v35("ringSpin") and 1 + math.sin(os.clock() * 3) * 0.015 or 1
		local v1660 = v56(t3.ringThick, 2)

		for _, dashe in ipairs(t97.dashes) do
			local attribute = dashe:GetAttribute("Dash")

			if attribute then
				local v1664 = (attribute + t97.spin) * math.pi * 2
				local attribute2 = dashe:GetAttribute("Kind")

				dashe.Position = UDim2.fromOffset(math.cos(v1664) * v1658, math.sin(v1664) * v1658)

				if attribute2 == "Dots" then
					dashe.Size = UDim2.fromOffset(v1660 + 2, v1660 + 2)
					dashe.Rotation = 0
				else
					dashe.Size = UDim2.fromOffset(math.max(v1658 * 0.09, 4), v1660)
					dashe.Rotation = math.deg(v1664) + 90
				end
			else
				local v1666 = v1658 * 2 * (dashe:GetAttribute("Scale") or 1) * v1659

				dashe.Size = UDim2.fromOffset(v1666, v1666)
			end
		end
	elseif t97.ring then
		t97.ring.Visible = false
	end
end
t97.sync = function()
	local v1667 = v35("crosshair") or v35("aimRing") or v35("highlightTarget")

	if not v1667 or t97.bound then
		if not v1667 and t97.bound then
			t97.bound = false
			pcall(function()
				RunService:UnbindFromRenderStep("NEOX_R51_Reticle")
			end)
		end
	else
		t97.bound = true
		pcall(function()
			RunService:BindToRenderStep("NEOX_R51_Reticle", Enum.RenderPriority.Last.Value + 5, t97.frame)
		end)
	end

	if not v35("crosshair") and t97.cross then
		t97.cross:Destroy()
		t97.cross = nil
		t97.clearLines()
	end

	if not v35("aimRing") and t97.ring then
		t97.ring:Destroy()
		t97.ring = nil
		table.clear(t97.dashes)
	end

	if not v35("highlightTarget") and t97.hl then
		t97.hl:Destroy()
		t97.hl = nil
	end

	if not v1667 and t97.gui then
		t97.gui:Destroy()
		t97.gui = nil
	end
end

do
	t97.set = function(p269)
		local function v1668(p270)
			if type(p270) == "table" then
				p270 = p270[1]
			end

			t3[p269] = p270
			t97.sync()
		end

		return v1668
	end
end

local t98 = {
	note = "Off",
	away = false
}

do
	t98.step = function()
		if not v35("hunt") or not t2.alive then
			if t98.away then
				t98.away = false
				pcall(t24.goInside)
			end

			t98.note = "Off"

			return
		end

		if not t22.alive() or t22.down() then
			t98.note = "Waiting for you to get back up"

			return
		end

		if os.clock() < t2.busyUntil then
			return
		end

		if v35("huntStopped") and t24.model() and not t24.stopped() then
			if t98.away then
				t98.away = false
				pcall(t24.goInside)
			end

			t98.note = "Waiting for the RV to stop"

			return
		end

		local Position = t24.pos() or v62() and v62().Position

		if not Position then
			return
		end

		local v1671, v1672 = t53.pick(Position, v56(t3.huntRange, 150), false)

		if not v1671 then
			if t98.away then
				t98.away = false
				t98.note = "No enemies left, back in the RV"
				pcall(t24.goInside)
			else
				t98.note = "No enemies near the RV"
			end

			return
		end

		local v1673 = v62()
		local v1674 = v64()
		local v1675 = v65()

		if not v1673 or not v1674 or not v1675 then
			return
		end

		local Position2 = v1671.Position
		local v1677 = v67(v1673.Position - Position2)
		local v1678 = Position2 + (v1677.Magnitude > 0.5 and v1677.Unit or Vector3.new(0, 0, 1)) * v56(t3.huntDist, 8) + Vector3.new(0, v56(t3.huntHeight, 10), 0)

		if v1675.Sit then
			v1675.Sit = false
		end

		pcall(function()
			v1674:PivotTo(CFrame.lookAt(v1678, Position2))
			v1673.AssemblyLinearVelocity = Vector3.zero
		end)
		t98.away = true

		local Model = v1671:FindFirstAncestorWhichIsA("Model")

		t98.note = "Hunting " .. (Model and t53.name(Model) or "an enemy") .. "  (" .. math.floor((v1672 or 0) + 0.5) .. "m from the RV)"
	end
end

local t99 = {
	gui = nil,
	items = {}
}

do
	t99.root = function()
		if t99.gui and t99.gui.Parent then
			return t99.gui
		end

		local ScreenGui = Instance.new("ScreenGui")

		ScreenGui.Name = "NeoxRoadArrows"
		ScreenGui.IgnoreGuiInset = true
		ScreenGui.ResetOnSpawn = false
		ScreenGui.DisplayOrder = 40

		local hui

		pcall(function()
			hui = gethui()
		end)

		if not pcall(function()
			ScreenGui.Parent = hui or game:GetService("CoreGui")
		end) or not ScreenGui.Parent then
			ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
		end

		t99.gui = ScreenGui

		return ScreenGui
	end
end

do
	t99.clear = function()
		for _, item in pairs(t99.items) do
			item:Destroy()
		end

		table.clear(t99.items)

		if t99.gui then
			t99.gui:Destroy()
			t99.gui = nil
		end
	end
end

t99.step = function()
	if not v35("espArrows") then
		if t99.gui then
			t99.clear()
		end

		return
	end

	local v1685 = v62()

	if not workspace.CurrentCamera or not v1685 then
		return
	end

	local ViewportSize = workspace.CurrentCamera.ViewportSize
	local v1687 = ViewportSize / 2
	local v1688 = math.min(ViewportSize.X, ViewportSize.Y) / 2 - 40
	local t100 = {}
	local n30 = 0
	local v1691 = v56(t3.espMaxDist, 0)

	for _, v in ipairs(t53.list()) do
		local v1694 = v177(v)

		if v1694 and n30 < 20 then
			if v1691 <= 0 or (v1694 - v1685.Position).Magnitude <= v1691 then
				local v1695, v1696 = workspace.CurrentCamera:WorldToViewportPoint(v1694)

				if not v1696 or v1695.Z < 0 then
					n30 += 1

					local v1697 = workspace.CurrentCamera.CFrame:PointToObjectSpace(v1694)
					local vector2 = Vector2.new(v1697.X, -v1697.Y)

					if vector2.Magnitude < 0.01 then
						vector2 = Vector2.new(0, 1)
					end

					local Unit = vector2.Unit
					local TextLabel = t99.items[v]

					if not TextLabel then
						TextLabel = Instance.new("TextLabel")
						TextLabel.BackgroundTransparency = 1
						TextLabel.Size = UDim2.fromOffset(28, 28)
						TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
						TextLabel.Font = Enum.Font.GothamBlack
						TextLabel.Text = "^"
						TextLabel.TextScaled = true
						TextLabel.TextStrokeTransparency = 0.3
						TextLabel.Parent = t99.root()
						t99.items[v] = TextLabel
					end

					local v1701 = t53.isBoss(v)

					TextLabel.TextColor3 = v1701 and (t3.espBossColor or t74.COLORS.boss) or t3.espEnemyColor or t74.COLORS.enemy
					TextLabel.Position = UDim2.fromOffset(v1687.X + Unit.X * v1688, v1687.Y + Unit.Y * v1688)
					TextLabel.Rotation = math.deg(math.atan2(Unit.Y, Unit.X)) + 90
					TextLabel.Size = v1701 and UDim2.fromOffset(38, 38) or UDim2.fromOffset(26, 26)
					t100[v] = true
				end
			end
		end
	end

	for k, item in pairs(t99.items) do
		if not t100[k] then
			item:Destroy()
			t99.items[k] = nil
		end
	end
end
t4.here = function()
	return t87.where() == "lobby"
end
t4.remote = function(p271)
	local Remotes = ReplicatedStorage:FindFirstChild("Remotes")

	return Remotes and Remotes:FindFirstChild(p271) or nil
end

do
	t4.call = function(p272, ...)
		local v1705 = t4.remote(p272)

		if not v1705 or not v1705:IsA("RemoteFunction") then
			return nil
		end

		local v1706 = table.pack(...)
		local u1707

		task.spawn(function()
			u1707 = table.pack(pcall(v1705.InvokeServer, v1705, table.unpack(v1706, 1, v1706.n)))
		end)

		local now = os.clock()

		while not u1707 and os.clock() - now < 8 do
			task.wait(0.1)
		end

		if not u1707 or u1707[1] ~= true then
			return nil
		end

		return u1707[2]
	end
end

do
	t4.ok = function(p273)
		return type(p273) == "table" and p273.ok == true
	end
end

t4.busy = function(p274)
	return type(p274) == "table" and p274.code == "BUSY"
end

do
	t4.shared = function(p275)
		local Shared = ReplicatedStorage:FindFirstChild("Shared")
		local v1710 = Shared and Shared:FindFirstChild(p275)

		if not v1710 then
			return nil
		end

		local ok, result = pcall(require, v1710)

		return ok and type(result) == "table" and result or nil
	end
end

t4.streak = function()
	if v55("R51StreakReady") == true then
		return t4.ok(t4.call("DailyStreakClaim")) and 1 or 0
	end

	return 0
end
t4.badges = function()
	local n31 = 0

	if t4.ok(t4.call("BadgeClaim", "All")) then
		n31 += 1
	end

	if t4.ok(t4.call("EnemyIndexClaim", "All")) then
		n31 += 1
	end

	return n31
end

do
	t4.orderRows = function()
		local R51DailyQuests = v55("R51DailyQuests")

		if type(R51DailyQuests) ~= "string" then
			return nil
		end

		local ok, result = pcall(function()
			return HttpService:JSONDecode(R51DailyQuests)
		end)

		if not ok or type(result) ~= "table" or type(result.rows) ~= "table" then
			return nil
		end

		local t101 = {}

		for i = 1, 3 do
			local v1719 = result.rows[i]

			if type(v1719) == "table" then
				local t102 = {
					text = tostring(v1719.t or "Order " .. i)
				}

				t102.have = v56(v1719.p, 0)
				t102.need = math.max(v56(v1719.n, 1), 1)
				t102.done = v1719.done == true
				t102.paid = v1719.paid == true
				t101[i] = t102
			end
		end

		return t101, result
	end
end

t4.dailyOrders = function()
	local n32 = 0
	local v1722 = t4.orderRows()

	for i = 1, 3 do
		local v1724 = v1722 and v1722[i]

		if not v1722 or v1724 and v1724.done and not v1724.paid then
			local DailyOrdersClaim = t4.call("DailyOrdersClaim", i, true)

			if t4.busy(DailyOrdersClaim) then
				task.wait(0.8)
				DailyOrdersClaim = t4.call("DailyOrdersClaim", i, true)
			end

			if t4.ok(DailyOrdersClaim) then
				n32 += 1
				t4.orders += 1
			end

			task.wait(0.3)
		end
	end

	return n32
end
t4.adventGift = function()
	local AdventCalendar = t4.call("AdventCalendar", "claim")

	if t4.ok(AdventCalendar) then
		t4.advent += 1

		return 1
	end

	return 0
end
t4.bank = function()
	return v56(v55("R51XmasWheelBank"), 0)
end
t4.flakes = function()
	return v56(v55("R51XmasWheelCurrency"), 0)
end

do
	t4.wheelCost = function()
		local XmasWheelConfig = t4.shared("XmasWheelConfig")

		return XmasWheelConfig and XmasWheelConfig.CURRENCY and v56(XmasWheelConfig.CURRENCY.cost, 500) or 500
	end
end

t4.wheel = function(p276)
	local n33 = 0

	while t4.bank() > 0 and n33 < 25 and t2.alive do
		local XmasWheelSpin = t4.call("XmasWheelSpin", "spin", "bank")

		if t4.busy(XmasWheelSpin) then
			task.wait(1)

			continue
		elseif t4.ok(XmasWheelSpin) then
			n33 += 1
			t4.spins += 1
			task.wait(0.8)

			continue
		end

		break
	end

	if p276 then
		local v1730 = t4.wheelCost()

		while true do
			local v1731 = t4.flakes() - v1730

			if not (v56(t3.keepFlakes, 0) <= v1731) or not (n33 < 50) or not t2.alive then
				break
			end

			local XmasWheelSpin = t4.call("XmasWheelSpin", "spin", "currency")

			if t4.busy(XmasWheelSpin) then
				task.wait(1)

				continue
			elseif t4.ok(XmasWheelSpin) then
				n33 += 1
				t4.spins += 1
				task.wait(0.8)

				continue
			end

			break
		end
	end

	return n33
end
t4.codeList = function()
	local t103 = {}
	local CodesConfig = t4.shared("CodesConfig")

	if CodesConfig and type(CodesConfig.BUILTIN) == "table" then
		for k in pairs(CodesConfig.BUILTIN) do
			table.insert(t103, tostring(k))
		end
	end

	table.sort(t103)

	return t103
end

do
	t4.redeemAll = function()
		local v1736 = t4.codeList()

		if #v1736 == 0 then
			v43("Codes", "No codes found. Go to the lobby first.", "Warning")

			return
		end

		local n34 = 0

		for _, v in ipairs(v1736) do
			local RedeemCode = t4.call("RedeemCode", v, {
				joined = true
			})

			if t4.busy(RedeemCode) then
				task.wait(1)
				RedeemCode = t4.call("RedeemCode", v, {
					joined = true
				})
			end

			if t4.ok(RedeemCode) then
				n34 += 1
				t4.codes += 1
			end

			task.wait(0.6)
		end

		local v1741 = v43
		local s7 = "Codes"
		local v1743 = n34 > 0

		if v1743 then
			v1743 = "Redeemed " .. n34 .. " new code" .. (n34 == 1 and "" or "s") .. "."
		end

		v1741(s7, v1743 or "No new codes to redeem. Some codes need you to be in the game's group.", n34 > 0 and "Success" or "Info")
	end
end

t4.claimAll = function(p277)
	if not t4.here() then
		if not p277 then
			v43("Rewards", "Free rewards can only be claimed in the lobby.", "Info")
		end

		return 0
	end

	local v1744 = t4.streak() + t4.badges() + t4.dailyOrders() + t4.adventGift() + t4.wheel(false)

	t4.got += v1744

	local stats = t2.stats

	stats.claims += v1744

	if v1744 > 0 then
		v43("Rewards", "Claimed " .. v1744 .. " free reward" .. (v1744 == 1 and "" or "s") .. ".", "Success")
	elseif not p277 then
		v43("Rewards", "Nothing to claim right now.", "Info")
	end

	return v1744
end

do
	t4.farmClaim = function()
		if v48("lobbyClaimAll", 90) then
			return
		end

		t4.claimAll(true)
	end
end

t4.step = function()
	t4.showerStep()

	if not t4.here() then
		return
	end

	t4.classStep()

	local n35 = 0

	if v35("autoStreak") and v55("R51StreakReady") == true and not v48("lbStreak", 20) then
		n35 += t4.streak()
	end

	if v35("autoClaim") and not v48("lbBadges", 60) then
		n35 += t4.badges()
	end

	if v35("autoOrders") and not v48("lbOrders", 120) then
		n35 += t4.dailyOrders()
	end

	if v35("autoAdvent") and not v48("lbAdvent", 300) then
		n35 += t4.adventGift()
	end

	if v35("autoWheel") then
		if t4.bank() > 0 then
			if not v48("lbWheel", 10) then
				n35 += t4.wheel(v35("wheelFlakes"))
			end
		elseif v35("wheelFlakes") then
			local v1747 = t4.flakes() - t4.wheelCost()

			if v56(t3.keepFlakes, 0) <= v1747 and not v48("lbWheel", 10) then
				n35 += t4.wheel(v35("wheelFlakes"))
			end
		end
	end

	if n35 > 0 then
		t4.got += n35

		local stats = t2.stats

		stats.claims += n35
		v43("Rewards", "Claimed " .. n35 .. " reward" .. (n35 == 1 and "" or "s") .. ".", "Success")

		if v35("hookRewards") then
			task.spawn(t21.send, "Rewards Claimed", "Claimed **" .. n35 .. "** reward" .. (n35 == 1 and "" or "s") .. " in the lobby.", 2278750)
		end
	end
end
t4.rewardText = function()
	local v1749 = v55("R51StreakReady") == true and "Ready to claim" or "Claimed"
	local t104 = { "Daily Streak: " .. v1749 .. "  (Day " .. tostring(v55("R51StreakCount") or 0) .. ")" }
	local v1751 = t4.orderRows()

	if v1751 then
		for i = 1, 3 do
			local v1753 = v1751[i]

			if v1753 then
				local v1754 = v1753.paid and "Claimed" or v1753.done and "READY TO CLAIM" or math.min(v1753.have, v1753.need) .. "/" .. v1753.need

				table.insert(t104, "Order " .. i .. ": " .. v1753.text:gsub("<[^>]+>", "") .. "  [" .. v1754 .. "]")
			end
		end
	else
		table.insert(t104, "Daily Orders: open the Daily Orders board once to get today's orders")
	end

	table.insert(t104, "Claimed This Session: " .. t4.got .. "  |  Daily Orders: " .. t4.orders .. "  |  Codes: " .. t4.codes)

	if not t4.here() then
		table.insert(t104, "Rewards are claimed when you're in the lobby")
	end

	return table.concat(t104, "\n")
end
t4.showerIn = function()
	local attribute = workspace:GetAttribute("R51StampStormAt")

	if type(attribute) == "number" then
		if not (attribute <= 0) then
			return attribute - workspace:GetServerTimeNow()
		end
	end

	return nil
end

do
	t4.showerText = function()
		local v1756 = t4.showerIn()

		if not v1756 then
			return "Snowflake Shower: not scheduled in this server"
		end

		if v1756 > 0 then
			return "Snowflake Shower: starts in " .. v57(v1756)
		end

		if v1756 > -180 then
			return "Snowflake Shower: HAPPENING NOW in the lobby"
		end

		return "Snowflake Shower: over for today"
	end
end

t4.showerStep = function()
	if not v35("showerAlert") then
		return
	end

	local v1757 = t4.showerIn()
	local v1758 = tostring(workspace:GetAttribute("R51StampStormId") or workspace:GetAttribute("R51StampStormAt") or "")

	if not v1757 or v1758 == "" then
		return
	end

	for _, v in ipairs({
		300,
		60,
		0
	}) do
		local v1761 = v1758 .. ":" .. v

		if v1757 <= v and v - 30 < v1757 and not t4.alerted[v1761] then
			t4.alerted[v1761] = true

			local v1762 = v == 0 and "The Snowflake Shower is starting now in the lobby!"

			if not v1762 then
				v1762 = "The Snowflake Shower starts in " .. math.floor(v / 60) .. " minute" .. (v == 60 and "" or "s") .. "."
			end

			v43("Snowflake Shower", v1762, "Info")

			if v35("hookShower") then
				task.spawn(t21.send, "Snowflake Shower", v1762, 6333946)
			end
		end
	end
end
t4.eventText = function()
	return "Banked Wheel Spins: " .. t4.bank() .. "\nSnowflakes: " .. t82.money(t4.flakes()) .. "  (" .. t4.wheelCost() .. " per spin)\nWheel Spins Used: " .. t4.spins .. "  |  Advent Gifts: " .. t4.advent .. "\n" .. t4.showerText()
end
t4.classes = function()
	local t105 = {}
	local classMap = {}
	local ClassConfig = t4.shared("ClassConfig")

	if ClassConfig and type(ClassConfig.ORDER) == "table" and type(ClassConfig.Classes) == "table" then
		for _, v in ipairs(ClassConfig.ORDER) do
			local v1768 = ClassConfig.Classes[v]

			if type(v1768) == "table" and v1768.hidden ~= true then
				local v1769 = tostring(v1768.name or v):lower():gsub("^%l", string.upper):gsub(" %l", string.upper)

				if v1768.tagline then
					v1769 ..= " (" .. tostring(v1768.tagline):lower():gsub("^%l", string.upper) .. ")"
				end

				table.insert(t105, v1769)
				classMap[v1769] = v
			end
		end
	end

	t4.classMap = classMap

	return t105
end

do
	t4.classId = function(p278)
		if not t4.classMap then
			t4.classes()
		end

		return p278 and t4.classMap[p278] or nil
	end
end

do
	t4.equipClass = function(p279, p280)
		local v1770 = t4.classId(p279)

		if not v1770 then
			if not p280 then
				v43("Class", "Pick a class first.", "Warning")
			end

			return false
		end

		if not t4.here() then
			if not p280 then
				v43("Class", "Classes can only be changed in the lobby.", "Info")
			end

			return false
		end

		if v55("R51Class") == v1770 then
			if not p280 then
				v43("Class", "That class is already equipped.", "Info")
			end

			return true
		end

		local ClassEquip = t4.call("ClassEquip", v1770)

		if not t4.ok(ClassEquip) then
			if not p280 then
				v43("Class", "Couldn't equip it. You may not own this class yet.", "Warning")
			end

			return false
		end

		v43("Class", "Equipped " .. p279 .. ".", "Success")

		return true
	end
end

t4.classStep = function()
	if t4.endingClassStep() then
		return
	end

	if v35("autoClass") and t3.classPick and t4.here() and not v48("autoClass", 30) then
		local v1772 = t4.classId(t3.classPick)

		if v1772 and v55("R51Class") ~= v1772 then
			t4.equipClass(t3.classPick, true)
		end
	end
end
t4.PLACES = {
	"Garage",
	"Outfitters / Classes",
	"Daily Mailbox",
	"Daily Orders",
	"Christmas Wheel",
	"Advent Calendar",
	"Salvage Station",
	"Christmas Tree NPC"
}

do
	t4.model = function()
		return workspace:FindFirstChild("Lobby")
	end
end

do
	t4.path = function(...)
		local v1773 = t4.model()

		for _, v in ipairs({ ... }) do
			v1773 = v1773 and v1773:FindFirstChild(v)
		end

		return v1773
	end
end

t4.search = function(p281)
	local v1776 = t4.model()

	if not v1776 then
		return nil
	end

	for _, descendant in ipairs(v1776:GetDescendants()) do
		if descendant:IsA("Model") or descendant:IsA("BasePart") then
			local v1779 = descendant.Name:lower()

			for _, v in ipairs(p281) do
				if v1779:find(v, 1, true) then
					return descendant
				end
			end
		end
	end

	return nil
end
t4.find = function(p282)
	local v1782 = t4.model()

	if not v1782 then
		return nil
	end

	if p282 == "Garage" then
		return t4.path("V2", "Garage", "CounterPoint") or t4.path("V2", "Garage") or v1782:FindFirstChild("Garage", true)
	end

	if p282 == "Outfitters / Classes" then
		return v1782:FindFirstChild("R51ClassStage", true) or v1782:FindFirstChild("ClassStage", true) or t4.search({
			"outfit",
			"classstage",
			"classes"
		})
	end

	if p282 == "Daily Mailbox" then
		return t4.path("V2", "Stamps", "ScripExchange", "DailyMail") or v1782:FindFirstChild("DailyMail", true)
	end

	if p282 == "Daily Orders" then
		return v1782:FindFirstChild("DailyOrdersBay", true) or t4.search({
			"dailyorders",
			"dailyquest"
		})
	end

	if p282 == "Christmas Wheel" then
		return v1782:FindFirstChild("XmasWheel") or v1782:FindFirstChild("XmasWheel", true)
	end

	if p282 == "Advent Calendar" then
		return v1782:FindFirstChild("AdventCalendarStand", true) or t4.search({ "advent" })
	end

	if p282 == "Salvage Station" then
		return v1782:FindFirstChild("SalvageStation", true)
	end

	if p282 == "Christmas Tree NPC" then
		return t4.path("V2", "Community") or t4.search({ "community" })
	end

	return nil
end

do
	t4.go = function(p283)
		if not p283 then
			v43("Lobby", "Pick a place first.", "Warning")

			return
		end

		if not t4.model() then
			v43("Lobby", "Lobby teleports only work in the lobby.", "Info")

			return
		end

		local v1783 = t4.find(p283)

		if not v1783 then
			v43("Lobby", "Couldn't find " .. p283 .. " in this lobby.", "Warning")

			return
		end

		if LocalPlayer:GetAttribute("IsInParty") == true then
			t87.remote("ExitParty")
			task.wait(0.5)
		end

		if not t26.near(v1783, 6) then
			v43("Lobby", "Couldn't teleport there.", "Warning")
		end
	end
end

do
	t4.crewPick = function()
		local farmCrew = t3.farmCrew or "Solo"

		return farmCrew == "Solo" and 1 or math.clamp(math.floor(v56(t3.crewSize, 4)), 2, 4), farmCrew ~= "Open Crew"
	end
end

t4.board = function()
	if not t4.here() then
		v43("Lobby", "You need to be in the lobby.", "Info")

		return false
	end

	if LocalPlayer:GetAttribute("IsInParty") == true then
		v43("Lobby", "You're already in a truck.", "Info")

		return true
	end

	for i = 1, 8 do
		local v1786 = t87.truck()

		if not v1786 then
			v43("Lobby", "No empty truck right now.", "Warning")

			return false
		end

		t87.board(v1786)
		task.wait(0.6)

		if LocalPlayer:GetAttribute("IsInParty") == true then
			return true
		end
	end

	v43("Lobby", "Couldn't get in a truck.", "Warning")

	return false
end

do
	t4.startRun = function()
		if not t4.board() then
			return
		end

		local now = os.clock()

		while LocalPlayer:GetAttribute("IsCreatingParty") ~= true and os.clock() - now < 4 do
			task.wait(0.2)
		end

		if LocalPlayer:GetAttribute("IsCreatingParty") == true then
			local v1788, v1789 = t4.crewPick()

			t87.remote("CreateParty", {
				MaxPlayers = v1788,
				FriendsOnly = v1789
			})
			v43("Lobby", "Started a " .. (v1788 == 1 and "solo run" or v1788 .. " player crew") .. ".", "Success")
		end
	end
end

do
	t4.leave = function()
		if LocalPlayer:GetAttribute("IsInParty") == true then
			t87.remote("ExitParty")
			v43("Lobby", "Left the truck.", "Success")

			return
		end

		v43("Lobby", "You're not in a truck.", "Info")
	end
end

do
	t4.partyText = function()
		if not t4.here() then
			local v1790 = t87.where()

			return v1790 == "run" and "On the road" or v1790 == "ended" and "Run over, heading back" or "Loading"
		end

		if LocalPlayer:GetAttribute("Launching") == true then
			return "Truck is leaving for the road"
		end

		if LocalPlayer:GetAttribute("IsCreatingParty") == true then
			return "In a truck, setting up the crew"
		end

		if LocalPlayer:GetAttribute("IsInParty") ~= true then
			local v1791, v1792 = t4.crewPick()
			local v1793 = v1791 == 1 and "Solo"

			if not v1793 then
				v1793 = v1791 .. " players" .. (v1792 and ", friends only" or ", open")
			end

			return "Not in a truck  |  Next run: " .. v1793
		end

		local v1794 = t87.partyAt and math.floor(os.clock() - t87.partyAt) or 0

		return "In a truck, waiting to leave" .. (v1794 > 0 and "  (" .. v1794 .. "s)" or "")
	end
end

t87.claimHook = t4.farmClaim
t5.IDS = {
	"area51",
	"city",
	"mountain",
	"space"
}
t5.NAMES = {
	area51 = "Area 51",
	city = "Mothership",
	mountain = "The Mountain",
	space = "Grey Matter"
}
t5.CLASS = {
	mountain = "Grey",
	space = "RocketScientist"
}
t5.CHOICES = {
	"Area 51 (Main Road)",
	"Mothership (Old Road)",
	"The Mountain (Service Road, Needs Grey Class)",
	"Grey Matter (Launch Site, Needs Rocket Scientist)",
	"Every Ending, One By One"
}
t5.BY_CHOICE = {
	["Area 51 (Main Road)"] = "area51",
	["Mothership (Old Road)"] = "city",
	["The Mountain (Service Road, Needs Grey Class)"] = "mountain",
	["Grey Matter (Launch Site, Needs Rocket Scientist)"] = "space"
}
t5.file = "NEOX HUB/RoadToArea51_Endings.txt"
t5.done = {}
t5.loaded = false

do
	t5.load = function()
		if t5.loaded then
			return
		end

		t5.loaded = true
		pcall(function()
			if type(isfile) == "function" then
				if isfile(t5.file) then
					for match, match2 in tostring(readfile(t5.file)):gmatch("(%w+)=(%d+)") do
						t5.done[match] = tonumber(match2)
					end
				end
			end
		end)
	end
end

t5.save = function()
	pcall(function()
		if not (type(isfolder) ~= "function" or type(makefolder) ~= "function" or isfolder("NEOX HUB")) then
			makefolder("NEOX HUB")
		end

		local t106 = {}

		for _, v in ipairs(t5.IDS) do
			table.insert(t106, v .. "=" .. tostring(t5.done[v] or 0))
		end

		writefile(t5.file, table.concat(t106, ","))
	end)
end

do
	t5.target = function()
		local endingGoal = t3.endingGoal

		if not endingGoal then
			return nil
		end

		if t5.BY_CHOICE[endingGoal] then
			return t5.BY_CHOICE[endingGoal]
		end

		t5.load()

		local v1801
		local huge = math.huge

		for _, v in ipairs(t5.IDS) do
			local v1805 = t5.done[v] or 0

			if v1805 < huge then
				v1801 = v
				huge = v1805
			end
		end

		return v1801
	end
end

do
	t5.record = function()
		local v1806 = t23.root()

		if v1806 then
			if workspace:GetAttribute("RunCompleted") == true and v1806:GetAttribute("Phase") ~= "Wipe" then
				t5.load()

				local attribute = v1806:GetAttribute("EndingKind")
				local v1808 = (type(attribute) ~= "string" or attribute == "") and "area51" or attribute

				t5.done[v1808] = (t5.done[v1808] or 0) + 1
				t5.save()
				v43("Endings", "Finished the " .. (t5.NAMES[v1808] or v1808) .. " ending.", "Success")

				return
			end
		end
	end
end

do
	t5.wantFork = function(p284)
		local v1809 = t5.target()

		if not v1809 then
			return nil
		end

		if p284 == "city" then
			return v1809 == "city"
		end

		if p284 == "mountain" then
			return v1809 == "mountain"
		end

		if p284 == "rocket" then
			return v1809 == "space"
		end

		return nil
	end
end

do
	t5.text = function()
		t5.load()

		local v1810 = t5.target()
		local t107 = {}

		for _, v in ipairs(t5.IDS) do
			table.insert(t107, t5.NAMES[v] .. " x" .. tostring(t5.done[v] or 0))
		end

		local R51EndingsHad = v55("R51EndingsHad")
		local R51EndingsTotal = v55("R51EndingsTotal")
		local v1816 = v1810 and "Going for: " .. t5.NAMES[v1810] or "Going for: any (pick one in Farm)"

		if type(R51EndingsHad) == "number" and type(R51EndingsTotal) == "number" then
			v1816 ..= "  |  Unlocked: " .. R51EndingsHad .. "/" .. R51EndingsTotal
		end

		return v1816 .. "\n" .. table.concat(t107, "  |  ")
	end
end

t4.equipId = function(p285, p286)
	if not p285 or not (v55("R51Class") ~= p285 and t4.here()) then
		return v55("R51Class") == p285
	end

	local ClassEquip = t4.call("ClassEquip", p285)

	if t4.ok(ClassEquip) then
		v43("Class", "Equipped the " .. p285 .. " class.", "Success")

		return true
	end

	if not p286 then
		v43("Class", "Couldn't equip it. You may not own this class yet.", "Warning")
	end

	return false
end

do
	t4.endingClassStep = function()
		if not v35("endingClass") or not t4.here() or v48("endingClass", 30) then
			return false
		end

		local v1818 = t5.target()
		local v1819 = v1818 and t5.CLASS[v1818]

		if not v1819 or v55("R51Class") == v1819 then
			return v1819 ~= nil
		end

		if not (t4.equipId(v1819, true) or v48("endingClassWarn", 600)) then
			v43("Endings", "The " .. t5.NAMES[v1818] .. " ending needs the " .. v1819 .. " class. Buy it in the lobby to go for it.", "Warning")
		end

		return true
	end
end

t6.SKIP = {
	buy = true,
	gift = true,
	sit = true,
	["turn on"] = true,
	["turn off"] = true,
	play = true,
	flush = true,
	tune = true,
	["song id"] = true,
	controls = true,
	upgrade = true,
	drive = true
}
t6.objective = function()
	local v1820 = t23.root()
	local attribute = v1820 and v1820:GetAttribute("Objective")

	if type(attribute) ~= "string" or attribute == "" then
		return nil
	end

	local v1822 = attribute:gsub("<[^>]+>", ""):gsub("^[^%w]+", "")

	return v1822 ~= "" and v1822 or nil
end
t6.items = function()
	local t108 = {}
	local R51Guide = LocalPlayer:FindFirstChild("R51Guide")
	local children = R51Guide and R51Guide:GetChildren() or {}

	for _, child in ipairs(children) do
		if child:IsA("ObjectValue") and child.Value then
			if child.Value:IsDescendantOf(workspace) then
				local Spot = child:FindFirstChild("Spot")

				table.insert(t108, {
					target = child.Value,
					spot = Spot and Spot.Value or child.Value,
					pri = v56(child:GetAttribute("Priority"), 5)
				})
			end
		end
	end

	for _, v in ipairs(CollectionService:GetTagged("R51QuestMark")) do
		local attribute = v:GetAttribute("QuestWho")

		if v:IsDescendantOf(workspace) and not CollectionService:HasTag(v, "R51WeakPoint") and (type(attribute) ~= "string" or attribute:find("," .. LocalPlayer.UserId .. ",", 1, true) ~= nil) then
			table.insert(t108, {
				target = v,
				spot = v,
				pri = 4
			})
		end
	end

	table.sort(t108, function(p287, p288)
		return p287.pri > p288.pri
	end)

	return t108
end
t6.okPrompt = function(p289)
	if not p289.Parent or not p289.Enabled or t28.blocked(p289) or not t28.ready(p289) then
		return false
	end

	local v1832 = tostring(p289.ActionText or ""):gsub("^%s+", ""):gsub("%s+$", "")

	return not t6.SKIP[string.lower(v1832)]
end
t6.promptFor = function(p290)
	local v1833 = v177(p290.spot) or v177(p290.target)

	if not v1833 then
		return nil
	end

	local v1834
	local huge = math.huge

	for k in pairs(t28.all) do
		if k.Parent and t6.okPrompt(k) then
			local v1837 = t28.pos(k)

			if v1837 then
				local Magnitude = (v1837 - v1833).Magnitude
				local v1839 = k:IsDescendantOf(p290.target)

				if v1839 or Magnitude <= 22 then
					local v1840 = v1839 and Magnitude - 1000 or Magnitude

					if v1840 < huge then
						v1834 = k
						huge = v1840
					end
				end
			end
		end
	end

	return v1834
end
t6.pads = {}
t6.padHooked = false
t6.trackPad = function(p291)
	if p291:IsA("BasePart") and p291.Name == "Screen1" and p291.Parent then
		t6.pads[p291.Parent] = p291
	end
end
t6.hookPads = function()
	if t6.padHooked then
		return
	end

	t6.padHooked = true
	task.spawn(function()
		local n36 = 0

		for _, descendant in ipairs(workspace:GetDescendants()) do
			t6.trackPad(descendant)
			n36 += 1

			if n36 % 4000 == 0 then
				task.wait()
			end
		end
	end)
	v38(workspace.DescendantAdded, t6.trackPad)
end

do
	t6.pad = function()
		if not (v35("autoKeypads") or t3.fullFarm) then
			return nil
		end

		t6.hookPads()

		local v1844 = t24.pos()

		for k, pad in pairs(t6.pads) do
			if not k.Parent or not pad.Parent then
				t6.pads[k] = nil

				continue
			end

			local attribute = k:GetAttribute("S4Code")

			if type(attribute) == "string" and #attribute >= 4 and not t2.tried["pad:" .. attribute] and (not v1844 or (pad.Position - v1844).Magnitude <= 600) then
				return k, pad, attribute
			end
		end

		return nil
	end
end

t6.survivor = function()
	if not (v35("autoRescue") or t3.fullFarm) then
		return nil
	end

	local v1848 = t24.pos()

	for _, v in ipairs(CollectionService:GetTagged("R51Crew")) do
		if not v:IsDescendantOf(workspace) or not v:GetAttribute("R51Bound") then
			continue
		end

		local v1851 = v177(v)

		if not v1851 or v1848 and not ((v1851 - v1848).Magnitude <= 450) then
			continue
		end

		for _, descendant in ipairs(v:GetDescendants()) do
			if descendant:IsA("ProximityPrompt") and descendant.Enabled and t28.ready(descendant) then
				return descendant, v
			end
		end
	end

	return nil
end
t6.next = function()
	if t87.where() ~= "run" then
		return nil
	end

	local v1854 = t6.survivor()

	if v1854 then
		return v1854, nil
	end

	if not (v35("autoGoals") or t3.fullFarm) then
		return nil
	end

	local v1855 = t24.pos()

	for _, v in ipairs(t6.items()) do
		local v1858 = t6.promptFor(v)
		local v1859 = v1858 and t28.pos(v1858)

		if v1859 and (not v1855 or (v1859 - v1855).Magnitude <= 450) then
			return v1858, v
		end
	end

	return nil
end

do
	t6.actionable = function()
		if v48("goalScan") then
			return false
		end

		if t87.where() == "run" and (t6.pad() or t6.next()) then
			return true
		end

		v48("goalScan", 1.5)

		return false
	end
end

do
	t6.enterPad = function()
		local v1860, v1861, pad = t6.pad()

		if not v1860 then
			return false
		end

		t2.tried["pad:" .. pad] = os.clock() + 30
		t6.note = "Entering the keypad code " .. pad
		t26.near(v1861, 4)
		task.wait(0.3)

		if t23.fire("S4Code", pad) then
			t6.pads_done = (t6.pads_done or 0) + 1
			t6.done += 1

			local note = t6.note
			local now = os.clock()

			t87.last = note
			t87.lastAt = now
			v43("Keypad", "Entered code " .. pad .. ".", "Success")
		end

		task.wait(1)

		return true
	end
end

do
	t6.step = function()
		if not t22.alive() or t22.down() or t87.where() ~= "run" then
			return
		end

		if t6.enterPad() then
			return
		end

		local v1865, v1866 = t6.next()

		if not v1865 then
			return
		end

		local v1867 = v1866 == nil
		local note = v1867 and "Rescuing a survivor"

		if not note then
			note = "Doing the objective (" .. tostring(v1865.ActionText ~= "" and v1865.ActionText or v1865.ObjectText) .. ")"
		end

		t6.note = note

		if t28.use(v1865) then
			t6.done += 1

			if v1867 then
				t6.rescued = (t6.rescued or 0) + 1
			end

			local note2 = t6.note
			local now = os.clock()

			t87.last = note2
			t87.lastAt = now
			task.wait(0.6)
		end
	end
end

t6.text = function()
	local v1871 = t6.objective()
	local t109 = {}

	if t6.done > 0 then
		table.insert(t109, t6.done .. " done")
	end

	if (t6.rescued or 0) > 0 then
		table.insert(t109, t6.rescued .. " rescued")
	end

	if (t6.pads_done or 0) > 0 then
		table.insert(t109, t6.pads_done .. " keypads")
	end

	return (v1871 or "None right now") .. (#t109 > 0 and "  (" .. table.concat(t109, ", ") .. ")" or "")
end

local t7 = {
	saved = {}
}

t7.walk = function(p292, p293, p294, p295)
	if p293 > 7 or p294[p292] then
		return
	end

	p294[p292] = true

	local value = rawget(p292, "Min")
	local value2 = rawget(p292, "Max")
	local value3 = rawget(p292, "Inc")

	if type(value) == "number" and type(value2) == "number" and type(value3) == "number" and rawget(p292, "Rec") ~= nil then
		p295("spread", p292)
	end

	if type(rawget(p292, "Fireport")) == "number" or type(rawget(p292, "Shake")) == "number" and type(rawget(p292, "Camera")) == "number" then
		p295("recoil", p292)
	end

	for _, v in next, p292, nil do
		if type(v) == "table" then
			t7.walk(v, p293 + 1, p294, p295)
		end
	end
end

do
	t7.each = function(p296)
		local InventoryRoot = ReplicatedStorage:FindFirstChild("InventoryRoot")
		local InventoryData = InventoryRoot and InventoryRoot:FindFirstChild("InventoryData")
		local Weapons = InventoryData and InventoryData:FindFirstChild("Weapons")

		if not Weapons then
			return
		end

		local t110 = {}

		for _, descendant in ipairs(Weapons:GetDescendants()) do
			if descendant:IsA("ModuleScript") then
				local ok, result = pcall(require, descendant)

				if ok and type(result) == "table" then
					pcall(t7.walk, result, 0, t110, p296)
				end
			end
		end
	end
end

do
	t7.fix = function(p297, p298)
		local v1886 = v35("noSpread")
		local v1887 = v35("noRecoil")

		if p297 ~= "spread" then
			if v1887 then
				if not t7.saved[p298] then
					local Viewmodel = type(rawget(p298, "Viewmodel")) == "table" and p298.Viewmodel or nil

					t7.saved[p298] = {
						Fireport = p298.Fireport,
						Shake = p298.Shake,
						Camera = p298.Camera,
						vm = Viewmodel and {
							MinY = Viewmodel.MinY,
							MaxY = Viewmodel.MaxY,
							MinX = Viewmodel.MinX,
							MaxX = Viewmodel.MaxX
						} or nil
					}
				end

				if type(rawget(p298, "Fireport")) == "number" then
					p298.Fireport = 0
				end

				if type(rawget(p298, "Shake")) == "number" then
					p298.Shake = 0
				end

				if type(rawget(p298, "Camera")) == "number" then
					p298.Camera = 0
				end

				local Viewmodel = type(rawget(p298, "Viewmodel")) == "table" and p298.Viewmodel or nil

				if Viewmodel then
					Viewmodel.MinY = 0
					Viewmodel.MaxY = 0
					Viewmodel.MinX = 0
					Viewmodel.MaxX = 0
				end
			elseif t7.saved[p298] then
				local v1890 = t7.saved[p298]
				local Shake = v1890.Shake
				local Camera = v1890.Camera

				p298.Fireport = v1890.Fireport
				p298.Shake = Shake
				p298.Camera = Camera

				local Viewmodel = type(rawget(p298, "Viewmodel")) == "table" and p298.Viewmodel or nil

				if Viewmodel and v1890.vm then
					local MaxY = v1890.vm.MaxY
					local MinX = v1890.vm.MinX
					local MaxX = v1890.vm.MaxX

					Viewmodel.MinY = v1890.vm.MinY
					Viewmodel.MaxY = MaxY
					Viewmodel.MinX = MinX
					Viewmodel.MaxX = MaxX
				end

				t7.saved[p298] = nil
			end
		elseif v1886 then
			t7.saved[p298] = t7.saved[p298] or {
				Min = p298.Min,
				Max = p298.Max,
				Inc = p298.Inc
			}
			p298.Min = 0
			p298.Max = 0
			p298.Inc = 0
		elseif t7.saved[p298] then
			local v1897 = t7.saved[p298]
			local Max = v1897.Max
			local Inc = v1897.Inc

			p298.Min = v1897.Min
			p298.Max = Max
			p298.Inc = Inc
			t7.saved[p298] = nil
		end
	end
end

do
	t7.apply = function()
		t7.each(t7.fix)
	end
end

t7.step = function()
	if v35("noSpread") or v35("noRecoil") or next(t7.saved) then
		t7.apply()
	end
end
table.insert(t87.MOVERS, 2, {
	"AutoGoals",
	0.5,
	t6.step,
	"Doing the objective"
})
t87.MOVERS[2][1] = "GoalLoop"

do
	t6.loop = function()
		if v35("autoGoals") or v35("autoKeypads") or v35("autoRescue") then
			v40("GoalLoop", 0.5, t6.step)
		else
			v42("GoalLoop")
		end
	end
end

t68.LIMIT.goal = 90
t68.LABELS.goal = "Stopping for an objective"
t7.found = 0
t7.patched = setmetatable({}, {
	__mode = "k"
})
t7.scanAt = 0
t7.toolWas = nil
t7.isGun = function(p299)
	if type(p299) ~= "table" or type(rawget(p299, "ControllerData")) ~= "table" or type(rawget(p299, "Timers")) ~= "table" then
		return false
	end

	local ok, result = pcall(function()
		return p299.IsLocalOwner == true and not p299.Destroyed and type(p299.Ammo) == "table" and type(p299.Ammo.Clip) == "number"
	end)
	local v1902 = ok and result

	return v1902
end

do
	t7.scan = function()
		local t111 = {}

		if type(getgc) == "function" then
			local ok, result = pcall(getgc, true)

			if ok then
				local v1906 = result

				if type(v1906) == "table" then
					for _, v in ipairs(result) do
						if t7.isGun(v) then
							table.insert(t111, v)
						end
					end
				end
			end
		end

		if #t111 == 0 then
			local v1909 = v713()
			local v1910 = type(v1909) == "table"

			if v1910 then
				v1910 = rawget(v1909, "LocalSession")
			end

			local t112 = {}

			local function v1912(p300, p301)
				if p301 > 6 or t112[p300] then
					return
				end

				t112[p300] = true

				if t7.isGun(p300) then
					table.insert(t111, p300)

					return
				end

				for _, v in next, p300, nil do
					if type(v) == "table" then
						v1912(v, p301 + 1)
					end
				end
			end

			if type(v1910) == "table" then
				pcall(v1912, v1910, 0)
			end
		end

		for _, v in ipairs(t111) do
			if not t7.patched[v] then
				t7.patched[v] = {}
			end
		end
	end
end

do
	t7.heldTool = function()
		local Character = LocalPlayer.Character

		return Character and Character:FindFirstChildOfClass("Tool")
	end
end

t7.timer = function(p302, p303, p304, p305)
	if type(p302) ~= "table" or type(rawget(p302, "DefaultTime")) ~= "number" then
		return
	end

	if p304[p305] == nil then
		p304[p305] = p302.DefaultTime
	end

	p302.DefaultTime = p303 and math.min(p304[p305], 0.05) or p304[p305]
end
t7.wrap = function(p306, p307)
	if p307.wrapped then
		return
	end

	p307.wrapped = true

	local __Activate = p306.__Activate

	if type(__Activate) == "function" then
		p306.__Activate = function(p308, ...)
			if v35("infAmmo") and type(p308.Ammo) == "table" then
				local clip = tonumber(p308.ControllerData.Ammo)

				if clip and p308.Ammo.Clip < clip then
					p308.Ammo.Clip = clip
				end
			end

			local v1920 = table.pack(__Activate(p308, ...))

			if v35("infAmmo") and type(p308.Ammo) == "table" then
				local clip = tonumber(p308.ControllerData.Ammo)

				if clip then
					p308.Ammo.Clip = clip
					pcall(function()
						p308.Hotbar:Update()
					end)
				end
			end

			return table.unpack(v1920, 1, v1920.n)
		end
	end

	local ServerClip = p306.ServerClip

	if type(ServerClip) == "function" then
		p306.ServerClip = function(p309, ...)
			if v35("infAmmo") then
				return
			end

			return ServerClip(p309, ...)
		end
	end
end
t7.patchOne = function(p310, p311)
	if p310.ActivationCooldown ~= nil then
		if p311.cool == nil and type(p310.ActivationCooldown) == "number" then
			p311.cool = p310.ActivationCooldown
		end

		if p311.cool then
			local v1923 = math.clamp(v56(t3.fireRate, 2), 1, 10)

			p310.ActivationCooldown = v35("fastFire") and p311.cool / v1923 or p311.cool
		end
	end

	local Timers = p310.Timers
	local Cooldowns = type(Timers.Cooldowns) == "table" and Timers.Cooldowns or {}

	p311.timers = p311.timers or {}
	t7.timer(Timers.ReloadTime, v35("fastReload"), p311.timers, "ReloadTime")
	t7.timer(Cooldowns.Reload, v35("fastReload"), p311.timers, "Reload")

	if v35("fastReload") then
		local ReloadLockout = p310.ControllerData.ReloadLockout

		if type(ReloadLockout) == "number" then
			p311.lock = p311.lock or ReloadLockout
			p310.ControllerData.ReloadLockout = 0
		end
	elseif p311.lock then
		p310.ControllerData.ReloadLockout = p311.lock
		p311.lock = nil
	end

	if v35("infAmmo") then
		t7.wrap(p310, p311)

		local clip = tonumber(p310.ControllerData.Ammo)

		if clip and type(p310.Ammo) == "table" and p310.Ammo.Clip < clip and not p310.Reloading then
			p310.Ammo.Clip = clip
		end
	end

	local t113 = {}

	for _, v in ipairs({
		rawget(p310, "ControllerData"),
		rawget(p310, "Data")
	}) do
		if type(v) == "table" then
			pcall(t7.walk, v, 0, t113, t7.fix)
		end
	end
end

do
	t7.liveStep = function()
		local v1931 = v35("fastFire") or v35("fastReload") or v35("infAmmo") or v35("noSpread") or v35("noRecoil")

		if not (v1931 or next(t7.patched) ~= nil) then
			return
		end

		local v1932 = t7.heldTool()

		if v1931 and (v1932 ~= t7.toolWas or os.clock() - t7.scanAt > 15) then
			t7.toolWas = v1932
			t7.scanAt = os.clock()
			t7.scan()
		end

		local found = 0

		for k, v in pairs(t7.patched) do
			local u1936 = true

			pcall(function()
				u1936 = k.Destroyed == true
			end)

			if u1936 then
				t7.patched[k] = nil
			else
				found += 1
				pcall(t7.patchOne, k, v)
			end
		end

		t7.found = found

		if not v1931 then
			table.clear(t7.patched)
		end
	end
end

do
	t7.text = function()
		local v1937 = t7.heldTool()

		return "Guns Patched: " .. t7.found .. (v1937 and "\nHolding: " .. v1937.Name or "") .. (type(getgc) == "function" and "" or "\nYour executor has no getgc, using backup search")
	end
end

local t114 = {
	won = 0,
	booths = {},
	hooked = false
}

do
	t114.track = function(p312)
		if p312:IsA("BasePart") and p312:GetAttribute("ShotReact") == "CarnivalBottle" then
			local Games = p312:FindFirstAncestor("Games")
			local Parent = Games and Games.Parent

			if Parent and Parent:IsA("Model") then
				t114.booths[Parent] = true
			end
		end
	end
end

t114.hook = function()
	if t114.hooked then
		return
	end

	t114.hooked = true
	task.spawn(function()
		local n37 = 0

		for _, descendant in ipairs(workspace:GetDescendants()) do
			t114.track(descendant)
			n37 += 1

			if n37 % 4000 == 0 then
				task.wait()
			end
		end
	end)
	v38(workspace.DescendantAdded, function(p313)
		task.defer(t114.track, p313)
	end)
end

do
	t114.step = function()
		if not ((v35("autoCarnival") or t3.fullFarm) and t87.where() == "run") then
			return
		end

		t114.hook()

		for k in pairs(t114.booths) do
			if not k.Parent then
				t114.booths[k] = nil

				continue
			end

			if k:GetAttribute("RingTossPaid") or v48("carnival:" .. v183(k), 20) then
				continue
			end

			local v1945 = t24.pos()
			local v1946 = v177(k)

			if not v1946 or v1945 and not ((v1946 - v1945).Magnitude <= 400) then
				continue
			end

			t26.near(k, 8)
			task.wait(0.3)

			if t23.fire("CarnivalJackpot", k) then
				t114.won += 1
				v43("Carnival", "Hit the ring toss jackpot.", "Success")
			end

			task.wait(0.5)

			return
		end
	end
end

local function v1947()
	if t13.active() then
		v40("HideSweep", 2, t13.sweep)
	else
		v42("HideSweep")
	end
end
local function v1948(p314)
	local t115 = {}

	if type(p314) == "table" then
		for k, v in pairs(p314) do
			if type(k) == "number" then
				t115[tostring(v)] = true
			elseif v then
				t115[tostring(k)] = true
			end
		end
	elseif type(p314) == "string" and p314 ~= "" then
		t115[p314] = true
	end

	return t115
end
local function v1952()
	local t116 = {}

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then
			table.insert(t116, player.DisplayName .. " (@" .. player.Name .. ")")
		end
	end

	if #t116 == 0 then
		t116 = { "No other players" }
	end

	return t116
end
local function v1956(p315)
	for _, player in ipairs(Players:GetPlayers()) do
		if p315 == player.DisplayName .. " (@" .. player.Name .. ")" then
			return player
		end
	end

	return nil
end

local v1959

do
	local function v1960()
		if not t2.alive then
			return
		end

		t2.alive = false
		table.clear(t10)
		pcall(t94.remove)
		pcall(t74.clear)
		pcall(t53.unhook)
		pcall(t86.press, false)
		pcall(t68.stop)
		pcall(t66.driverTools, false)
		pcall(function()
			t3.aimAssist = false
			t3.longRange = false
			t53.applyAttrs()
		end)
		pcall(t79.unclip)
		pcall(t96.restore)
		pcall(function()
			t3.crosshair = false
			t3.aimRing = false
			t3.highlightTarget = false
			t97.sync()
		end)
		pcall(t99.clear)
		pcall(t28.instantRestore)
		pcall(function()
			t3.fovOn = false
			t80.freeMouse(false)
		end)
		pcall(function()
			t3.fullBright = false
			t3.noFog = false
			t81.sync()
		end)
		pcall(v107, false)
		pcall(t12.apply, false)
		pcall(t13.clear)

		if t2.fpsSet then
			v125(0)
		end

		pcall(function()
			RunService:Set3dRenderingEnabled(true)
		end)

		for _, v in ipairs(t9) do
			pcall(function()
				v:Disconnect()
			end)
		end

		table.clear(t9)
		v18.NEOX_R51_Unload = nil
	end

	v1959 = v27:CreateWindow({
		Title = "NEOX HUB",
		Subtitle = "Road to Area 51",
		Keybind = "RightControl",
		Size = UDim2.fromOffset(720, 480),
		ResetOnUnload = true,
		ErrorNotifications = false,
		Loading = {
			Title = "NEOX HUB",
			Text = "Loading Road to Area 51"
		},
		ConfigurationSaving = {
			Enabled = true,
			FolderName = "NEOX HUB",
			FileName = "RoadToArea51",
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
			},
			Pages = { {
				Name = "Update Log",
				Icon = "scroll-text",
				Entries = { {
					Title = "Christmas Update, Lobby And Rewards",
					Tag = "Dec 21, 2026",
					Changes = {
						"Updated for the game's Christmas Pt 1 update",
						"Added Lobby tab with Truck Status",
						"Added Board The Nearest Empty Truck",
						"Added Start A Run Now (uses your crew settings)",
						"Added Leave The Truck",
						"Added Lobby Teleports: Garage, Outfitters / Classes, Daily Mailbox, Daily Orders, Christmas Wheel, Advent Calendar, Salvage Station, Christmas Tree NPC",
						"Added Rewards tab",
						"Added Auto Claim Daily Streak",
						"Added Auto Claim Completed Daily Orders",
						"Added Claim All Free Rewards Now",
						"Added Redeem All Codes",
						"Added Event tab",
						"Added Auto Claim Free Advent Gifts",
						"Added Auto Use Banked Christmas Wheel Spins",
						"Added Also Spin With My Snowflakes and Keep This Many Snowflakes",
						"Added Friends Only Crew and Crew Size for new runs",
						"Full Auto Farm now claims every free lobby reward between runs",
						"Boss detection now knows every new boss (Krampus, Stolen Sleigh, The Thaw, Ironback, The Roller, The Siphon and more)",
						"Moved reward claiming from the Farm tab to the Rewards tab",
						"Added Shoot Boss Weak Points (More Damage) for kill aura, silent aim and auto shoot",
						"Added Boss Weak Points ESP with weak point health",
						"Added Class picker, Equip This Class and Auto Equip This Class In The Lobby",
						"Added Daily Orders progress to the Rewards status",
						"Daily Orders now only claims orders that are finished",
						"Added Snowflake Shower countdown",
						"Added Warn Me Before The Snowflake Shower",
						"Added Go To The Lobby Center",
						"Added webhook messages for lobby rewards and the Snowflake Shower",
						"Full Auto Farm now follows the game's objectives (gates, scanners, switches, pickups)",
						"Added Auto Do Objectives",
						"Added Ending To Go For: Area 51, Mothership, The Mountain, Grey Matter or Every Ending One By One",
						"Road splits now follow your ending (Old Road, Service Road, Launch Site)",
						"Added Equip The Class My Ending Needs (Grey for The Mountain, Rocket Scientist for Grey Matter)",
						"Farm remembers which endings you finished and goes for the next one",
						"Full Auto Farm now shoots boss weak points automatically",
						"Added Objective and Endings to Farm Status",
						"Added Perfect Accuracy (No Spread)",
						"Added No Recoil",
						"Added Auto Rescue Survivors (Full Auto Farm does it too)",
						"Added Auto Enter Keypad Codes (reads the code and types it for you)",
						"Added Survivors To Rescue ESP and Keypad Codes ESP",
						"Added Rapid Fire with a Fire Rate Multiplier (1x to 10x)",
						"Added Instant Reload",
						"Added Infinite Ammo",
						"No Spread and No Recoil now also patch the gun in your hands",
						"Added Gun Mods status",
						"Added Auto Win Carnival Ring Toss (Full Auto Farm does it too)",
						"Added daily orders, advent gifts, wheel spins and codes to Stats"
					}
				} }
			} }
		}
	})
	v18.NEOX_R51_Unload = function()
		v1960()
		pcall(function()
			v27:Destroy()
		end)
	end
	pcall(function()
		v27:OnUnload(v1960)
	end)
end

do
	pcall(function()
		v1959:HeaderButton({
			Icon = "discord",
			Tooltip = "Copy Discord invite",
			Callback = function()
				v27:Copy("https://neoxsoftworks.eu/discord")
			end
		})
	end)
end

local function v1963(p316, p317)
	local ok, result = pcall(p317)

	if not ok then
		v43("NEOX HUB", p316 .. " failed to load: " .. tostring(result), "Error")
	end
end
local function v1966(p318, p319)
	local ok, result = pcall(p319)

	if not ok then
		v43("NEOX HUB", p318 .. " section failed: " .. tostring(result), "Error")
	end
end
local function v1969(p320)
	if type(p320) == "table" then
		return p320[1]
	end

	return p320
end

local v1970, v1971

do
	local function v1972()
		local t117 = {}

		for _, v in ipairs(t29.list(nil, v56(t3.lootRange, 150))) do
			if v.kind ~= "Revive" and v.kind ~= "Trader" then
				t117[v.kind] = (t117[v.kind] or 0) + 1
			end
		end

		local t118 = {}

		for _, kind in ipairs(t29.KINDS) do
			if t117[kind] then
				table.insert(t118, kind .. " " .. t117[kind])
			end
		end

		return #t118 > 0 and table.concat(t118, ", ") or "Nothing"
	end
	local function v1979()
		if not t24.goInside() then
			v43("RV", "Could not find the RV.", "Warning")
		end
	end

	v1970 = function(p321)
		p321:Section("Full Auto Farm")
		v1966("Full Auto Farm", function()
			t19.fullFarm = p321:Toggle({
				Title = "Full Auto Farm",
				Value = t3.fullFarm == true,
				Flag = "FullFarm",
				Callback = function(p322)
					pcall(t87.set, p322)
				end
			})
			table.insert(t17, t19.fullFarm)

			local v1980 = v126
			local farmStatus = v171(p321, "Farm Status", "Checking...")
			local t119 = {
				label = "Fuel",
				fn = t56.text
			}
			local t120 = {
				label = "RV Health",
				fn = t87.rvText
			}
			local t121 = {
				label = "Backpack",
				fn = t87.packText
			}

			local function v1985()
				return "$" .. t82.money(t23.cash())
			end

			local t122 = {
				label = "Cash Rate",
				fn = t87.perHour
			}
			local t123 = {
				label = "Truck",
				fn = t4.partyText
			}
			local t124 = {
				label = "Objective",
				fn = t6.text
			}
			local t125 = {
				label = "Endings",
				fn = t5.text
			}

			v1980(farmStatus, {
				{
					label = "Now",
					fn = t87.text
				},
				{
					label = "Last Action",
					fn = t87.lastText
				},
				{
					label = "Speed",
					fn = t68.speedText
				},
				{
					label = "Road",
					fn = t68.progressText
				},
				{
					label = "Next Road Split",
					fn = t68.forkText
				},
				{
					label = "Weapon",
					fn = function()
						return t63.note
					end
				},
				t119,
				t120,
				t121,
				{
					label = "Cash",
					fn = v1985
				},
				{
					label = "Scrap",
					fn = function()
						return t82.money(t23.scrap())
					end
				},
				t122,
				t123,
				t124,
				t125,
				{
					label = "Runs Finished",
					fn = function()
						return tostring(t2.stats.runs)
					end
				}
			}, 0.5)
		end)
		p321:Section("Between Runs")
		v1966("Between Runs", function()
			p321:Dropdown({
				Title = "Start New Runs As",
				Values = t87.CREWS,
				AllowNone = true,
				Flag = "FarmCrew",
				Callback = function(p323)
					t3.farmCrew = v1969(p323)
				end
			})
			v164(p321, "Crew Size (Crew Runs Only)", "CrewSize", 2, 4, 4, 1, v157("crewSize"))
			p321:Dropdown({
				Title = "Ending To Go For",
				Values = t5.CHOICES,
				AllowNone = true,
				Flag = "EndingGoal",
				Callback = function(p324)
					t3.endingGoal = v1969(p324)
				end
			})
			v160(p321, "Equip The Class My Ending Needs", "EndingClass", v157("endingClass"))
			t19.farmResume = p321:Toggle({
				Title = "Keep Farming When The Script Loads In A New Server",
				Value = t3.farmResume == true,
				Flag = "FarmResume",
				Callback = function(p325)
					t3.farmResume = p325 == true
					t87.save()
				end
			})
		end)
		p321:Section("Objectives")
		v1966("Objectives", function()
			v160(p321, "Auto Do Objectives (Gates, Scanners, Switches)", "AutoGoals", function(p326)
				t3.autoGoals = p326
				t28.hook()
				t6.loop()
			end)
			v160(p321, "Auto Rescue Survivors", "AutoRescue", function(p327)
				t3.autoRescue = p327
				t28.hook()
				t6.loop()
			end)
			v160(p321, "Auto Enter Keypad Codes", "AutoKeypads", function(p328)
				t3.autoKeypads = p328
				t6.loop()
			end)
			v160(p321, "Auto Win Carnival Ring Toss", "AutoCarnival", v157("autoCarnival"))
		end)
		p321:Section("Safety")
		v1966("Safety", function()
			v164(p321, "Stop The Farm After This Many Runs (0 = Never)", "FarmStopAt", 0, 100, 0, 1, v157("farmStopAt"))
			v160(p321, "Move To Another Lobby If No Truck Leaves For 4 Minutes", "FarmHop", v157("farmHop"))
		end)
	end

	local function v1990(p329)
		p329:Section("Truck")
		v1966("Truck", function()
			v156(v171(p329, "Truck Status", "Checking..."), t4.partyText, 1)
			v168(p329, "Board The Nearest Empty Truck", t4.board)
			v168(p329, "Start A Run Now (Uses Your Crew Settings)", t4.startRun)
			v168(p329, "Leave The Truck", t4.leave)
		end)
		p329:Section("Class")
		v1966("Class", function()
			local function v1991(p330)
				t3.classPick = v1969(p330)
			end

			p329:Dropdown({
				Title = "Class",
				Values = t4.classes(),
				AllowNone = true,
				Flag = "ClassPick",
				Callback = v1991
			})
			v168(p329, "Equip This Class", function()
				t4.equipClass(t3.classPick, false)
			end)
			v160(p329, "Auto Equip This Class In The Lobby", "AutoClass", v157("autoClass"))
		end)
		p329:Section("Lobby Teleports")
		v1966("Lobby Teleports", function()
			p329:Dropdown({
				Title = "Place",
				Values = t4.PLACES,
				AllowNone = true,
				Flag = "LobbyPlace",
				Callback = function(p331)
					t3.lobbyPlace = v1969(p331)
				end
			})
			v168(p329, "Teleport There", function()
				t4.go(t3.lobbyPlace)
			end)
		end)
	end
	local function v1992(p332)
		p332:Section("Overview")
		v1966("Overview", function()
			v156(v171(p332, "Rewards", "Checking..."), t4.rewardText, 1)
		end)
		p332:Section("Auto Claim")
		v1966("Auto Claim", function()
			v160(p332, "Auto Claim Daily Streak", "AutoStreak", v157("autoStreak"))
			v160(p332, "Auto Claim Completed Daily Orders", "AutoOrders", v157("autoOrders"))
			v160(p332, "Auto Claim Badge And Enemy Index Rewards", "AutoClaim", v157("autoClaim"))
		end)
		p332:Section("Claim Now")
		v1966("Claim Now", function()
			v168(p332, "Claim All Free Rewards Now", function()
				t4.claimAll(false)
			end)
			v168(p332, "Redeem All Codes", t4.redeemAll)
		end)
	end

	v1971 = function(p333)
		p333:Section("Overview")
		v1966("Overview", function()
			v156(v171(p333, "Christmas Event", "Checking..."), t4.eventText, 1)
		end)
		p333:Section("Advent Calendar")
		v1966("Advent Calendar", function()
			v160(p333, "Auto Claim Free Advent Gifts", "AutoAdvent", v157("autoAdvent"))
			v168(p333, "Claim Today's Advent Gift Now", function()
				if not t4.here() then
					v43("Advent Calendar", "Go to the lobby first.", "Info")

					return
				end

				v43("Advent Calendar", t4.adventGift() > 0 and "Claimed today's gift." or "Nothing to claim right now.", "Info")
			end)
		end)
		p333:Section("Snowflake Shower")
		v1966("Snowflake Shower", function()
			v156(v171(p333, "Shower", "Checking..."), t4.showerText, 1)
			v160(p333, "Warn Me Before The Snowflake Shower", "ShowerAlert", v157("showerAlert"))
			v168(p333, "Go To The Lobby Center", function()
				local SpawnLocation = workspace:FindFirstChild("SpawnLocation", true)

				if t4.model() then
					if SpawnLocation then
						t26.near(SpawnLocation, 4)
					end
				else
					v43("Snowflake Shower", "The shower happens in the lobby.", "Info")
				end
			end)
		end)
		p333:Section("Christmas Wheel")
		v1966("Christmas Wheel", function()
			v160(p333, "Auto Use Banked Christmas Wheel Spins", "AutoWheel", v157("autoWheel"))
			v160(p333, "Also Spin With My Snowflakes", "WheelFlakes", v157("wheelFlakes"))
			v164(p333, "Keep This Many Snowflakes", "KeepFlakes", 0, 10000, 0, 50, v157("keepFlakes"))
			v168(p333, "Use All Banked Spins Now", function()
				if not t4.here() then
					v43("Christmas Wheel", "Go to the lobby first.", "Info")

					return
				end

				local v1994 = t4.wheel(v35("wheelFlakes"))
				local v1995 = v43
				local s8 = "Christmas Wheel"
				local v1997 = v1994 > 0

				if v1997 then
					v1997 = "Spun the wheel " .. v1994 .. " time" .. (v1994 == 1 and "" or "s") .. "."
				end

				v1995(s8, v1997 or "No spins to use.", "Info")
			end)
		end)
	end

	local function v1998(p334)
		p334:Section("Overview")
		v1966("Overview", function()
			local t126 = {
				label = "Loot In Range",
				fn = v1972
			}

			v126(v171(p334, "Status", "Checking..."), {
				{
					label = "Now",
					fn = function()
						return (v35("autoLoot") or v35("autoJunk") or v35("autoSafes")) and t29.note or "Auto Loot is off"
					end
				},
				{
					label = "Cash",
					fn = function()
						return "$" .. t82.money(t23.cash())
					end
				},
				{
					label = "Scrap",
					fn = function()
						return t82.money(t23.scrap())
					end
				},
				t126,
				{
					label = "Junk In Range",
					fn = function()
						return #t32.list(v56(t3.junkRange, 120))
					end
				}
			}, 0.75)
		end)
		p334:Section("Auto Loot")
		v1966("Auto Loot", function()
			t19.autoLoot = v162(p334, "Auto Loot", "AutoLoot", 0.15, t29.step, function(p335)
				t3.autoLoot = p335
				t28.hook()

				if not p335 then
					t29.note = "Idle"
				end
			end)
			p334:Dropdown({
				Title = "Loot These",
				Values = t29.KINDS,
				Multi = true,
				AllowNone = true,
				Flag = "LootTypes",
				Callback = function(p336)
					t3.lootTypes = v1948(p336)
				end
			})
			v164(p334, "Loot Range From The RV", "LootRange", 30, 800, 150, 10, v157("lootRange"))
			v160(p334, "Only Loot When The RV Is Stopped", "LootStopped", v157("lootStopped"))
			v160(p334, "Go Back Inside The RV After Looting", "LootReturn", v157("lootReturn"))
			v160(p334, "Instant Interact", "InstantPrompts", function(p337)
				t3.instantPrompts = p337
				t28.hook()
				t85.instant()
			end)
			v168(p334, "Teleport To The Nearest Loot", function()
				t28.hook()

				local v2000 = t29.nearest(t29.wanted(), nil)

				if v2000 then
					t26.near(v2000.pos, 2.5)
				else
					v43("Loot", "No loot found.", "Warning")
				end
			end)
		end)
		p334:Section("Junk")
		v1966("Junk", function()
			t19.autoJunk = v162(p334, "Auto Pack Junk Into My Backpack", "AutoJunk", 0.3, t32.step, v157("autoJunk"))
			v164(p334, "Junk Range From The RV", "JunkRange", 30, 800, 120, 10, v157("junkRange"))
		end)
		p334:Section("Weapons")
		v1966("Weapons", function()
			t19.autoGuns = v162(p334, "Auto Pick Up Stronger Guns", "AutoGuns", 0.5, t71.step, v157("autoGuns"))
			v156(v171(p334, "Guns Nearby", "Checking..."), t71.text, 1.5)
		end)
		p334:Section("Safes")
		v1966("Safes", function()
			t19.autoSafes = v162(p334, "Auto Crack Safes", "AutoSafes", 0.5, t34.step, v157("autoSafes"))
			v156(v171(p334, "Safe Codes", "Checking..."), t34.text, 1)
		end)
	end
	local function v2001(p338)
		p338:Section("Overview")
		v1966("Overview", function()
			local v2002 = v126
			local status = v171(p338, "Status", "Checking...")
			local t127 = {
				label = "Driver Seat",
				fn = t68.seatText
			}
			local t128 = {
				label = "Speed",
				fn = t68.speedText
			}
			local t129 = {
				label = "Fuel",
				fn = t56.text
			}
			local t130 = {
				label = "Trip",
				fn = t68.progressText
			}
			local t131 = {
				label = "Road Split",
				fn = t68.forkText
			}

			v2002(status, {
				{
					label = "Now",
					fn = function()
						return v35("autoDrive") and t68.note or "Auto Drive is off"
					end
				},
				t127,
				t128,
				t129,
				t130,
				t131
			}, 0.5)
		end)
		p338:Section("Auto Drive")
		v1966("Auto Drive", function()
			t19.autoDrive = v162(p338, "Auto Drive", "AutoDrive", 0.1, t68.step, function(p339)
				t3.autoDrive = p339
				t28.hook()
				t68.hook()

				if not p339 then
					t68.stop()
				end
			end)
			v164(p338, "Cruise Speed (mph)", "DriveSpeed", 15, 150, 70, 1, v157("driveSpeed"))
			v160(p338, "Use Boost", "DriveBoost", v157("driveBoost"))
			v164(p338, "Only Boost When Fuel Is Above (%)", "BoostAbove", 0, 100, 50, 5, v157("boostAbove"))
		end)
		p338:Section("Road Splits")
		v1966("Road Splits", function()
			p338:Dropdown({
				Title = "At Road Splits",
				Values = t68.FORKS,
				AllowNone = true,
				Flag = "DriveFork",
				Callback = function(p340)
					t3.driveFork = v1969(p340)
				end
			})
		end)
		p338:Section("Auto Stops")
		v1966("Auto Stops", function()
			v160(p338, "Stop The RV For Loot (Uses Auto Loot)", "DriveStopLoot", function(p341)
				t3.driveStopLoot = p341
				t28.hook()
			end)
			v164(p338, "Loot Stop Range", "StopRange", 30, 400, 120, 10, v157("stopRange"))
			v160(p338, "Stop At Gas Pumps When Fuel Is Low", "DriveStopPump", function(p342)
				t3.driveStopPump = p342
				t28.hook()
			end)
			v160(p338, "Stop At Traders To Sell And Buy", "DriveStopTrader", function(p343)
				t3.driveStopTrader = p343
				t28.hook()
			end)
		end)
		p338:Section("Protection")
		v1966("Protection", function()
			v160(p338, "Use Guns While Driving", "DriveGuns", function(p344)
				t3.driveGuns = p344
				t66.driverTools(p344)
			end)
			v160(p338, "Boost Away From Enemies", "FleeBoost", v157("fleeBoost"))
			v160(p338, "Stop And Fight Enemies Near The RV", "DriveFight", v157("driveFight"))
			v164(p338, "Enemy Range Around The RV", "FightRange", 20, 200, 70, 5, v157("fightRange"))
		end)
		p338:Section("Driver Seat")
		v1966("Driver Seat", function()
			v168(p338, "Take The Wheel", function()
				local v2009, v2010 = t68.sit()
				local v2011 = v43
				local s9 = "Drive"
				local v2013 = v2009 and "You are in the driver seat."

				if not v2013 then
					v2013 = tostring(v2010 or "Could not get in.")
				end

				v2011(s9, v2013, v2009 and "Success" or "Warning")
			end)
			v168(p338, "Leave The Driver Seat", function()
				local v2014 = v65()

				if v2014 and v2014.Sit then
					v2014.Sit = false
					pcall(v2014.ChangeState, v2014, Enum.HumanoidStateType.Jumping)
				end
			end)
		end)
	end
	local function v2015(p345)
		p345:Section("Overview")
		v1966("Overview", function()
			v126(v171(p345, "Status", "Checking..."), {
				{
					label = "Fuel",
					fn = t56.text
				},
				{
					label = "Gas Cans",
					fn = function()
						return t56.canCount()
					end
				},
				{
					label = "Nearest Gas Pump",
					fn = function()
						local v2016, v2017 = t56.nearestPump()

						if v2016 then
							return math.floor(v2017 + 0.5) .. " studs" .. (v2016.price > 0 and string.format("  ($%.2f a gallon)", v2016.price) or "")
						end

						return "None loaded"
					end
				},
				{
					label = "Now",
					fn = function()
						return (v35("autoGasCan") or v35("autoPump") or v35("autoSiphon")) and t56.note or "Off"
					end
				}
			}, 0.75)
		end)
		p345:Section("Gas Cans")
		v1966("Gas Cans", function()
			t19.autoGasCan = v162(p345, "Auto Pour Gas Cans When Fuel Is Low", "AutoGasCan", 0.5, t56.canStep, function(p346)
				t3.autoGasCan = p346
				t28.hook()

				if not p346 then
					t56.note = "Idle"
				end
			end)
			v160(p345, "Auto Grab Gas Cans When Fuel Is Low", "GrabGasCans", function(p347)
				t3.grabGasCans = p347
				t28.hook()
			end)
			v164(p345, "Refuel Below (%)", "RefuelAt", 5, 95, 60, 5, v157("refuelAt"))
			v168(p345, "Pour A Gas Can Now", function()
				local v2018, v2019 = t56.pourNow()
				local v2020 = v43
				local s10 = "Fuel"
				local v2022 = v2018 and "Poured a gas can into the RV."

				if not v2022 then
					v2022 = tostring(v2019 or "Could not pour.")
				end

				v2020(s10, v2022, v2018 and "Success" or "Warning")
			end)
		end)
		p345:Section("Siphon")
		v1966("Siphon", function()
			t19.autoSiphon = v162(p345, "Auto Siphon Fuel From Cars When Fuel Is Low", "AutoSiphon", 0.75, t56.siphonStep, function(p348)
				t3.autoSiphon = p348
				t28.hook()
			end)
			v168(p345, "Siphon From The Nearest Car Now", function()
				t28.hook()

				local v2023, v2024 = t56.siphonNow()
				local v2025 = v43
				local s11 = "Fuel"
				local v2027 = v2023 and "Siphoning fuel into the RV."

				if not v2027 then
					v2027 = tostring(v2024 or "Could not siphon.")
				end

				v2025(s11, v2027, v2023 and "Success" or "Warning")
			end)
		end)
		p345:Section("Dead Bodies")
		v1966("Dead Bodies", function()
			t19.autoBodies = v162(p345, "Auto Burn Dead Bodies In The Fuel Drum", "AutoBodies", 0.5, t56.bodyStep, function(p349)
				t3.autoBodies = p349
				t28.hook()
			end)
			v164(p345, "Burn Bodies When Fuel Is Below (%)", "BurnBelow", 10, 99, 90, 1, v157("burnBelow"))
			v168(p345, "Burn The Bodies In My Backpack Now", function()
				local v2028, v2029 = t56.feedNow()
				local v2030 = v43
				local s12 = "Fuel"
				local v2032 = v2028 and "Burning bodies for fuel."

				if not v2032 then
					v2032 = tostring(v2029 or "Could not burn bodies.")
				end

				v2030(s12, v2032, v2028 and "Success" or "Warning")
			end)
			v126(v171(p345, "Bodies", "Checking..."), {
				{
					label = "In My Backpack",
					fn = function()
						return tostring(#t56.packedBodies())
					end
				},
				{
					label = "Nearby",
					fn = function()
						return tostring(#t56.bodies(v56(t3.lootRange, 150)))
					end
				},
				{
					label = "Fuel Drum",
					fn = function()
						return t56.drum() and "Found on the RV" or "Not found"
					end
				}
			}, 1)
		end)
		p345:Section("Gas Pumps")
		v1966("Gas Pumps", function()
			t19.autoPump = v162(p345, "Auto Fill Up When The RV Stops At A Pump", "AutoPump", 1, t56.pumpStep, function(p350)
				t3.autoPump = p350
				t28.hook()
			end)
			v168(p345, "Fill Up Now", function()
				t28.hook()

				local v2033, v2034 = t56.pumpNow()
				local v2035 = v43
				local s13 = "Fuel"
				local v2037 = v2033 and "Filling up the RV."

				if not v2037 then
					v2037 = tostring(v2034 or "Could not fill up.")
				end

				v2035(s13, v2037, v2033 and "Success" or "Warning")
			end)
			v168(p345, "Teleport To The Nearest Gas Pump", function()
				t28.hook()

				local v2038 = t56.nearestPump()

				if v2038 then
					t26.near(v2038.pos, 4)
				else
					v43("Fuel", "No gas pump is loaded nearby.", "Warning")
				end
			end)
		end)
	end
	local function v2039(p351)
		p351:Section("Overview")
		v1966("Overview", function()
			v126(v171(p351, "Status", "Checking..."), {
				{
					label = "RV",
					fn = t82.rvText
				},
				{
					label = "Scrap",
					fn = function()
						return t82.money(t23.scrap())
					end
				},
				{
					label = "Repair Kits",
					fn = function()
						return #t50.tools({
							RepairKit = true
						})
					end
				},
				{
					label = "Upgrades Built",
					fn = function()
						local v2040, v2041 = t41.counts()

						return v2040 .. " / " .. v2041
					end
				}
			}, 1)
		end)
		p351:Section("Repair")
		v1966("Repair", function()
			t19.autoRepair = v162(p351, "Auto Repair The RV", "AutoRepair", 2, t41.repairStep, v157("autoRepair"))
			t19.autoKit = v162(p351, "Auto Use Repair Kits", "AutoKit", 1, t61.step, v157("autoKit"))
			v164(p351, "Use Repair Kits Below (%)", "KitAt", 10, 95, 60, 5, v157("kitAt"))
			v168(p351, "Repair The RV Now", function()
				local v2042 = t41.repair()
				local v2043 = v43
				local s14 = "RV"
				local v2045 = v2042 and "The RV is repaired." or "Could not repair. It may be full health or you need more scrap."

				v2043(s14, v2045, v2042 and "Success" or "Warning")
			end)
			v168(p351, "Use A Repair Kit Now", function()
				local v2046, v2047 = t61.useNow()
				local v2048 = v43
				local s15 = "RV"
				local v2050 = v2046 and "Fixing the RV with a repair kit."

				if not v2050 then
					v2050 = tostring(v2047 or "Could not use a kit.")
				end

				v2048(s15, v2050, v2046 and "Success" or "Warning")
			end)
		end)
		p351:Section("Get Around")
		v1966("Get Around", function()
			v168(p351, "Get Inside The RV", v1979)
			v168(p351, "Teleport To The Fuel Cap", function()
				local v2051 = t56.cap()

				if v2051 then
					t26.near(v2051.Position, 3)
				else
					v43("RV", "Could not find the RV.", "Warning")
				end
			end)
		end)
		p351:Section("Protection")
		v1966("Protection", function()
			v160(p351, "Never Fall Off The RV", "StayOnRv", v157("stayOnRv"))
		end)
	end
	local function v2052(p352)
		p352:Section("Overview")
		v1966("Overview", function()
			local v2053 = v126
			local status = v171(p352, "Status", "Checking...")
			local t132 = {
				label = "Next Upgrade",
				fn = t41.nextText
			}

			v2053(status, {
				{
					label = "Vehicle",
					fn = function()
						if t24.model() then
							return t41.truck() and "Truck" or "RV"
						end

						return "Not on the road"
					end
				},
				{
					label = "Scrap",
					fn = function()
						return t82.money(t23.scrap())
					end
				},
				{
					label = "Built",
					fn = function()
						local v2056, v2057 = t41.counts()

						return v2056 .. " / " .. v2057
					end
				},
				t132,
				{
					label = "Built This Session",
					fn = function()
						return t2.stats.upgrades
					end
				}
			}, 1)
		end)
		p352:Section("Auto Build")
		v1966("Auto Build", function()
			t19.autoUpgrade = v162(p352, "Auto Build Upgrades", "AutoUpgrade", 3, t41.step, v157("autoUpgrade"))
			p352:Dropdown({
				Title = "Only These Categories",
				Values = t41.CAT_NAMES,
				Multi = true,
				AllowNone = true,
				Flag = "UpgradeCats",
				Callback = function(p353)
					t3.upgradeCats = v1948(p353)
				end
			})

			local v2058 = p352:Dropdown({
				Title = "Only These Upgrades",
				Values = t41.names(),
				Multi = true,
				AllowNone = true,
				Flag = "UpgradeNames",
				Callback = function(p354)
					t3.upgradeNames = v1948(p354)
				end
			})

			v162(p352, "Auto Chip In Scrap For Crew Upgrades", "AutoChip", 2, t62.chipStep, function(p355)
				t3.autoChip = p355
				t28.hook()
			end)
			v164(p352, "Keep This Much Scrap", "UpgradeKeep", 0, 300, 0, 5, v157("upgradeKeep"))
			v168(p352, "Refresh Upgrade List", function()
				pcall(function()
					v2058:Refresh(t41.names(), true)
				end)
			end)
		end)
		p352:Section("Build Now")
		v1966("Build Now", function()
			v168(p352, "Build Every Upgrade I Can Afford", function()
				local v2059 = t41.buildAll(true)
				local v2060 = v43
				local s16 = "Upgrades"
				local v2062 = v2059 > 0

				if v2062 then
					v2062 = "Built " .. v2059 .. " upgrade" .. (v2059 == 1 and "" or "s") .. "."
				end

				v2060(s16, v2062 or "Nothing you can afford right now.", v2059 > 0 and "Success" or "Warning")
			end)
			v168(p352, "Build The Cheapest Upgrade", function()
				local v2063, v2064 = t41.cheapest()

				if not v2063 then
					v43("Upgrades", tostring(v2064), "Warning")
				end
			end)
		end)
		p352:Section("All Upgrades")
		v1966("All Upgrades", function()
			v156(v171(p352, "Upgrade List", "Checking..."), t41.listText, 2)
		end)
	end
	local function v2065(p356)
		p356:Section("Overview")
		v1966("Overview", function()
			v126(v171(p356, "Status", "Checking..."), {
				{
					label = "Cash",
					fn = function()
						return "$" .. t82.money(t23.cash())
					end
				},
				{
					label = "Shop",
					fn = function()
						return t37.station and "Ready to buy" or "Open a shop to buy"
					end
				},
				{
					label = "Items Bought",
					fn = function()
						return t2.stats.bought
					end
				}
			}, 1)
		end)
		p356:Section("Auto Buy")
		v1966("Auto Buy", function()
			v160(p356, "Auto Buy When I Open A Shop", "AutoShop", v157("autoShop"))
			p356:Dropdown({
				Title = "Buy These",
				Values = t37.shopNames(),
				Multi = true,
				AllowNone = true,
				Flag = "ShopItems",
				Callback = function(p357)
					t3.shopItems = v1948(p357)
				end
			})
			v164(p356, "How Many Of Each", "ShopAmount", 1, 10, 1, 1, v157("shopAmount"))
			v160(p356, "Auto Close The Menu After Buying", "CloseShop", v157("closeShop"))
			v168(p356, "Visit The Nearest Trader", function()
				local v2066, v2067 = t37.visitNearest()

				if not v2066 and v2067 then
					v43("Shop", tostring(v2067), "Warning")
				end
			end)
			v168(p356, "Buy Now", function()
				local v2068, v2069 = t37.buyAll()
				local v2070 = v43
				local s17 = "Shop"
				local v2072 = v2068 > 0

				if v2072 then
					v2072 = "Bought " .. v2068 .. " item" .. (v2068 == 1 and "" or "s") .. "."
				end

				if not v2072 then
					v2072 = tostring(v2069 or "Nothing was bought.")
				end

				v2070(s17, v2072, v2068 > 0 and "Success" or "Warning")
			end)
		end)
	end
	local function v2073(p358)
		p358:Section("Overview")
		v1966("Overview", function()
			v126(v171(p358, "Status", "Checking..."), {
				{
					label = "Cash",
					fn = function()
						return "$" .. t82.money(t23.cash())
					end
				},
				{
					label = "Trading Post",
					fn = function()
						local counter = t37.counter

						if counter then
							counter = "Ready to sell" .. (t37.title and "  (" .. tostring(t37.title) .. ")" or "")
						end

						return counter or "Open a trading post to sell"
					end
				},
				{
					label = "Times Sold",
					fn = function()
						return t2.stats.sold
					end
				},
				{
					label = "Earned From Selling",
					fn = function()
						return "$" .. t82.money(t2.stats.soldCash)
					end
				}
			}, 1)
		end)
		p358:Section("Trading Post")
		v1966("Trading Post", function()
			v160(p358, "Auto Sell Everything When I Open A Trading Post", "AutoSellOpen", v157("autoSellOpen"))
			v160(p358, "Auto Close The Menu After Selling", "CloseSell", v157("closeSell"))
			v168(p358, "Visit The Nearest Trader", function()
				local v2075, v2076 = t37.visitNearest()

				if not v2075 and v2076 then
					v43("Trading Post", tostring(v2076), "Warning")
				end
			end)
			v168(p358, "Sell Everything Now", function()
				local v2077, v2078 = t37.sellAll()

				v43("Trading Post", v2077 and "Sold everything in your pack." or tostring(v2078), v2077 and "Success" or "Warning")
			end)
		end)
	end
	local function v2079(p359)
		p359:Section("Kill Aura")
		v1966("Kill Aura", function()
			t19.killAura = v160(p359, "Kill Aura", "KillAura", function(p360)
				t3.killAura = p360

				if p360 and not t53.hook() then
					v43("Combat", "Kill aura will turn on when you get into a run.", "Warning")
				end
			end)
			v164(p359, "Kill Aura Range", "AuraRange", 30, 1000, 250, 10, v157("auraRange"))
			p359:Dropdown({
				Title = "Target Priority",
				Values = t53.PRIORITY,
				Flag = "TargetPriority",
				Callback = function(p361)
					t3.targetPriority = type(p361) == "table" and p361[1] or p361
				end
			})
			v160(p359, "Shoot Boss Weak Points (More Damage)", "AimWeak", v157("aimWeak"))
			v160(p359, "Perfect Accuracy (No Spread)", "NoSpread", function(p362)
				t3.noSpread = p362
				task.spawn(t7.apply)
			end)
			v160(p359, "No Recoil", "NoRecoil", function(p363)
				t3.noRecoil = p363
				task.spawn(t7.apply)
			end)
			v160(p359, "Rapid Fire", "FastFire", v157("fastFire"))
			v164(p359, "Fire Rate Multiplier", "FireRate", 1, 10, 2, 0.5, v157("fireRate"))
			v160(p359, "Instant Reload", "FastReload", v157("fastReload"))
			v160(p359, "Infinite Ammo", "InfAmmo", v157("infAmmo"))
			v156(v171(p359, "Gun Mods", "Checking..."), t7.text, 2)
			v160(p359, "Auto Equip My Best Gun", "AutoEquip", v157("autoEquip"))
			v160(p359, "Save Ammo (Use Melee On Close Enemies)", "SaveAmmo", v157("saveAmmo"))
			v160(p359, "Still Use Guns On Close Bosses", "SaveAmmoBoss", v157("saveAmmoBoss"))
		end)
		p359:Section("Hunt Enemies")
		v1966("Hunt Enemies", function()
			v156(v171(p359, "Hunter", "Checking..."), function()
				return t98.note
			end, 0.5)
			t19.hunt = v160(p359, "Hunt Enemies Near The RV (Teleport Above Them)", "Hunt", function(p364)
				t3.hunt = p364
				t53.hook()

				if p364 then
					v40("Hunt", 0.12, t98.step)
				else
					v42("Hunt")
					pcall(t98.step)
				end
			end)
			v160(p359, "Only Hunt When The RV Is Stopped", "HuntStopped", v157("huntStopped"))
			v164(p359, "Hunt Range From The RV", "HuntRange", 30, 600, 150, 10, v157("huntRange"))
			v164(p359, "Hunt Height Above Enemies", "HuntHeight", 0, 40, 10, 1, v157("huntHeight"))
			v164(p359, "Hunt Distance From Enemies", "HuntDist", 0, 30, 8, 1, v157("huntDist"))
		end)
		p359:Section("Weapon Picker")
		v1966("Weapon Picker", function()
			local v2080 = v126
			local myWeapons = v171(p359, "My Weapons", "Checking...")
			local t133 = {
				fn = t63.text
			}

			v2080(myWeapons, {
				{
					label = "Now",
					fn = function()
						return (v35("autoEquip") or t53.auraOn()) and t63.note or "Turn on Kill Aura or Auto Equip My Best Gun"
					end
				},
				t133
			}, 1)
		end)
		p359:Section("Silent Aim")
		v1966("Silent Aim", function()
			v156(v171(p359, "Aim Check", "Checking..."), function()
				local v2083 = t53.orig ~= nil
				local CurrentCamera = workspace.CurrentCamera and t53.target(workspace.CurrentCamera.CFrame.Position, workspace.CurrentCamera.CFrame.LookVector)
				local Model = CurrentCamera and CurrentCamera:FindFirstAncestorWhichIsA("Model")
				local v2086 = CurrentCamera and workspace.CurrentCamera and math.floor((CurrentCamera.Position - workspace.CurrentCamera.CFrame.Position).Magnitude + 0.5)

				return "Aim Hook: " .. (v2083 and "Working" or "Waiting for a run") .. "\nEnemies Tracked: " .. #t53.list() .. "\nIn Aim Circle: " .. (Model and t53.name(Model) .. " (" .. tostring(v2086) .. "m)" or "Nobody")
			end, 0.5)
			t19.silentAim = v160(p359, "Silent Aim", "SilentAim", function(p365)
				t3.silentAim = p365

				if p365 and not t53.hook() then
					v43("Combat", "Silent aim will turn on when you get into a run.", "Warning")
				end
			end)
			p359:Dropdown({
				Title = "Aim At",
				Values = {
					"Head",
					"Body"
				},
				AllowNone = true,
				Flag = "AimPart",
				Callback = function(p366)
					t3.aimPart = v1969(p366) or "Head"
				end
			})
			v164(p359, "Aim Circle Size", "AimFov", 5, 180, 25, 1, v157("aimFov"))
			v164(p359, "Max Aim Distance", "AimDist", 50, 2000, 600, 25, v157("aimDist"))
			v160(p359, "Only Aim At Enemies I Can See", "AimWalls", v157("aimWalls"))
		end)
		p359:Section("Auto Shoot")
		v1966("Auto Shoot", function()
			t19.autoShoot = v160(p359, "Auto Shoot Enemies In The Aim Circle", "AutoShoot", function(p367)
				t3.autoShoot = p367

				if not p367 then
					t86.press(false)
				end
			end)
		end)
		p359:Section("Aim Help")
		v1966("Aim Help", function()
			v160(p359, "Stronger Aim Assist", "AimAssist", function(p368)
				t3.aimAssist = p368
				t53.applyAttrs()
			end)
			v164(p359, "Aim Assist Strength", "AimPower", 1, 25, 6, 1, function(p369)
				t3.aimPower = p369

				if t3.aimAssist then
					t53.applyAttrs()
				end
			end)
			v160(p359, "Longer Gun Range", "LongRange", function(p370)
				t3.longRange = p370
				t53.applyAttrs()
			end)
		end)
		p359:Section("Throwables")
		v1966("Throwables", function()
			v162(p359, "Auto Throw Dynamite And Molotovs At Bosses", "AutoThrow", 0.5, t62.throwStep, v157("autoThrow"))
			v164(p359, "Throw Range", "ThrowRange", 20, 120, 60, 5, v157("throwRange"))
		end)
		p359:Section("Alerts")
		v1966("Alerts", function()
			v160(p359, "Warn Me When Enemies Are Close", "EnemyAlert", v157("enemyAlert"))
			v164(p359, "Warning Distance", "EnemyAlertDist", 15, 200, 60, 5, v157("enemyAlertDist"))
		end)
	end
	local function v2087(p371)
		p371:Section("Health")
		v1966("Health", function()
			t19.autoHeal = v162(p371, "Auto Heal", "AutoHeal", 0.5, t50.healStep, v157("autoHeal"))
			v164(p371, "Heal Below (%)", "HealAt", 10, 95, 45, 5, v157("healAt"))
			v160(p371, "Use Bandages First (Save First Aid Kits)", "BandageFirst", v157("bandageFirst"))
			v168(p371, "Heal Now", function()
				local v2088, v2089 = t50.healNow(true)
				local v2090 = v43
				local s18 = "Health"
				local v2092 = v2088 and "Healing up."

				if not v2092 then
					v2092 = tostring(v2089 or "Could not heal.")
				end

				v2090(s18, v2092, v2088 and "Success" or "Warning")
			end)
		end)
		p371:Section("Going Down")
		v1966("Going Down", function()
			t19.autoGetUp = v162(p371, "Auto Get Back Up (Uses Your Kits)", "AutoGetUp", 0.5, t50.getUpStep, v157("autoGetUp"))
			t19.autoRevive = v162(p371, "Auto Revive My Crew", "AutoRevive", 0.5, t50.reviveStep, function(p372)
				t3.autoRevive = p372
				t28.hook()
			end)
			v168(p371, "Get Back Up Now", function()
				local v2093, v2094 = t50.getUp(true)

				v43("Health", v2093 and "Getting back up." or tostring(v2094), v2093 and "Success" or "Warning")
			end)
		end)
		p371:Section("Supplies")
		v1966("Supplies", function()
			v162(p371, "Auto Drink Energy Drinks When Enemies Are Close", "AutoEnergy", 0.5, t62.energyStep, v157("autoEnergy"))
			v164(p371, "Enemy Distance For Energy Drinks", "EnergyRange", 20, 250, 80, 5, v157("energyRange"))
		end)
		p371:Section("Grabs")
		v1966("Grabs", function()
			v162(p371, "Auto Escape Chupacabra Pins", "AutoEscape", 0.09, t50.escapeStep, v157("autoEscape"))
		end)
		p371:Section("Other")
		v1966("Other", function()
			v162(p371, "Auto Skip The Intro", "AutoSkipIntro", 1, t50.introStep, v157("autoSkipIntro"))
		end)
	end
	local function v2095(p373)
		p373:Section("Show Through Walls")
		v1966("Show Through Walls", function()
			local function v2096(p374, p375, p376)
				local function v2097(p377)
					t3[p376] = p377
					t28.hook()

					if t74.any() then
						v40("Esp", 0.4, t74.step)
					else
						v42("Esp")
						t74.clear()
					end
				end

				return v160(p373, p374, p375, v2097)
			end

			t19.espEnemies = v2096("Enemies", "EspEnemies", "espEnemies")
			v2096("Bosses", "EspBosses", "espBosses")
			v2096("Boss Weak Points", "EspWeak", "espWeak")
			v2096("Survivors To Rescue", "EspSurvivors", "espSurvivors")
			v2096("Keypad Codes", "EspKeypads", "espKeypads")
			v2096("Loot", "EspLoot", "espLoot")
			v2096("Junk", "EspJunk", "espJunk")
			v2096("Safes (With Codes)", "EspSafes", "espSafes")
			v2096("Players", "EspPlayers", "espPlayers")
			v2096("The RV", "EspRV", "espRV")
			v2096("Gas Pumps", "EspPumps", "espPumps")
			v2096("Gas Cans", "EspGas", "espGas")
			v2096("Guns On The Ground", "EspGuns", "espGuns")
		end)
		p373:Section("Look")
		v1966("Look", function()
			v160(p373, "Show Distance", "EspDistance", v157("espDistance"))
			v160(p373, "Show Enemy Health", "EspHealth", v157("espHealth"))
			v164(p373, "Text Size", "EspSize", 9, 22, 13, 1, v157("espSize"))
			v160(p373, "Health Bars", "EspHealthBar", v157("espHealthBar"))
			v160(p373, "No Outlines (Text Only)", "EspNoOutline", v157("espNoOutline"))
			v160(p373, "Arrows To Off-Screen Enemies", "EspArrows", function(p378)
				t3.espArrows = p378

				if p378 then
					v40("Arrows", 0.05, t99.step)
				else
					v42("Arrows")
					t99.clear()
				end
			end)
			v164(p373, "Max ESP Distance (0 = No Limit)", "EspMaxDist", 0, 3000, 0, 50, v157("espMaxDist"))
			v164(p373, "Max ESP Labels (0 = No Limit)", "EspMax", 0, 200, 0, 5, v157("espMax"))
		end)
		p373:Section("Colors")
		v1966("Colors", function()
			p373:ColorPicker({
				Title = "Enemy Color",
				Default = t74.COLORS.enemy,
				Flag = "EspEnemyColor",
				Callback = function(p379)
					t3.espEnemyColor = p379
				end
			})
			p373:ColorPicker({
				Title = "Boss Color",
				Default = t74.COLORS.boss,
				Flag = "EspBossColor",
				Callback = function(p380)
					t3.espBossColor = p380
				end
			})
			p373:ColorPicker({
				Title = "Loot Color",
				Default = Color3.fromRGB(74, 222, 128),
				Flag = "EspLootColor",
				Callback = function(p381)
					t3.espLootColor = p381
				end
			})
			p373:ColorPicker({
				Title = "Player Color",
				Default = t74.COLORS.player,
				Flag = "EspPlayerColor",
				Callback = function(p382)
					t3.espPlayerColor = p382
				end
			})
		end)
	end
	local function v2098(p383)
		p383:Section("Crosshair")
		v1966("Crosshair", function()
			t19.crosshair = v160(p383, "Custom Crosshair", "Crosshair", t97.set("crosshair"))
			p383:Dropdown({
				Title = "Crosshair Style",
				Values = t97.STYLES,
				Flag = "CrossStyle",
				Callback = function(p384)
					t3.crossStyle = type(p384) == "table" and p384[1] or p384
				end
			})
			p383:ColorPicker({
				Title = "Crosshair Color",
				Default = Color3.fromRGB(255, 255, 255),
				Flag = "CrossColor",
				Callback = function(p385)
					t3.crossColor = p385
				end
			})
			v164(p383, "Crosshair Size", "CrossSize", 2, 40, 8, 1, v157("crossSize"))
			v164(p383, "Crosshair Gap", "CrossGap", 0, 30, 4, 1, v157("crossGap"))
			v164(p383, "Crosshair Thickness", "CrossThick", 1, 8, 2, 1, v157("crossThick"))
			v164(p383, "Crosshair Rotation", "CrossRot", 0, 360, 0, 5, v157("crossRot"))
			v164(p383, "Crosshair See-Through (%)", "CrossAlpha", 0, 90, 0, 5, v157("crossAlpha"))
			v160(p383, "Center Dot", "CrossDot", v157("crossDot"))
			v160(p383, "Black Outline", "CrossOutline", v157("crossOutline"))
		end)
		p383:Section("Target Feedback")
		v1966("Target Feedback", function()
			v160(p383, "Change Crosshair Color When Aiming At An Enemy", "CrossFeedback", t97.set("crossFeedback"))
			p383:ColorPicker({
				Title = "On-Target Color",
				Default = Color3.fromRGB(255, 60, 60),
				Flag = "CrossHitColor",
				Callback = function(p386)
					t3.crossHitColor = p386
				end
			})
			v160(p383, "Highlight My Target", "HighlightTarget", t97.set("highlightTarget"))
			p383:ColorPicker({
				Title = "Target Highlight Color",
				Default = Color3.fromRGB(255, 60, 60),
				Flag = "TargetColor",
				Callback = function(p387)
					t3.targetColor = p387
				end
			})
		end)
		p383:Section("Aim Circle")
		v1966("Aim Circle", function()
			t19.aimRing = v160(p383, "Show Aim Circle (Silent Aim Size)", "AimRing", t97.set("aimRing"))
			p383:Dropdown({
				Title = "Aim Circle Style",
				Values = t97.RINGS,
				Flag = "RingStyle",
				Callback = function(p388)
					t3.ringStyle = type(p388) == "table" and p388[1] or p388
				end
			})
			p383:ColorPicker({
				Title = "Aim Circle Color",
				Default = Color3.fromRGB(255, 255, 255),
				Flag = "RingColor",
				Callback = function(p389)
					t3.ringColor = p389
				end
			})
			v164(p383, "Aim Circle Thickness", "RingThick", 1, 8, 2, 1, v157("ringThick"))
			v164(p383, "Aim Circle See-Through (%)", "RingAlpha", 0, 90, 30, 5, v157("ringAlpha"))
			v160(p383, "Fill The Aim Circle", "RingFill", v157("ringFill"))
			v164(p383, "Fill See-Through (%)", "RingFillAlpha", 50, 98, 85, 1, v157("ringFillAlpha"))
			v160(p383, "Animate The Aim Circle", "RingSpin", v157("ringSpin"))
		end)
	end
	local function v2099(p390)
		p390:Section("This Session")
		v1966("This Session", function()
			v156(v171(p390, "Session", "Checking..."), t82.session, 1)
			v168(p390, "Reset Session Stats", function()
				for k in pairs(t2.stats) do
					t2.stats[k] = 0
				end

				t2.startClock = os.clock()
				v43("Stats", "Session stats reset.", "Success")
			end)
		end)
	end
	local function v2101(p391)
		p391:Section("World")

		local function v2102()
			v160(p391, "Full Bright", "FullBright", function(p392)
				t3.fullBright = p392
				t81.sync()
			end)
			v160(p391, "No Fog", "NoFog", function(p393)
				t3.noFog = p393
				t81.sync()
			end)
			v160(p391, "No Dust Storms", "NoDust", function(p394)
				t3.noDust = p394
				t81.dust(p394)
				v1947()
			end)
		end

		v1966("World", v2102)
		p391:Section("Screen")
		v1966("Screen", function()
			v160(p391, "On-Screen Run Info", "Overlay", function(p395)
				t3.overlay = p395
				t94.sync(p395)
			end)
		end)
		p391:Section("Camera")
		v1966("Camera", function()
			v160(p391, "Wider View", "FovOn", function(p396)
				t3.fovOn = p396
				t80.sync()
			end)
			v164(p391, "Extra View Width", "FovValue", 5, 40, 15, 1, v157("fov"))
		end)
	end
	local function v2103(p397)
		p397:Section("Movement")
		v1966("Movement", function()
			t19.speedOn = v160(p397, "Walk Speed", "SpeedOn", function(p398)
				t3.speedOn = p398
				t79.hook()
			end)
			v164(p397, "Speed", "SpeedValue", 16, 80, 24, 1, v157("speed"))
			v160(p397, "Jump Power", "JumpOn", t96.set("jumpOn"))
			v164(p397, "Jump Power Amount", "JumpPower", 50, 250, 70, 5, v157("jumpPower"))
			v160(p397, "Hip Height", "HipOn", t96.set("hipOn"))
			v164(p397, "Hip Height Amount", "HipHeight", 0, 25, 4, 0.5, v157("hipHeight"))
			v160(p397, "Infinite Stamina", "InfStamina", function(p399)
				t3.infStamina = p399
				t79.hook()
			end)

			local function v2104(p400)
				t3.infJump = p400
				t79.hook()
			end

			v160(p397, "Infinite Jump", "InfJump", v2104)
			t19.noclip = v160(p397, "Noclip", "Noclip", function(p401)
				t3.noclip = p401
				t79.hook()
			end)
			t19.fly = v160(p397, "Fly", "Fly", function(p402)
				t3.fly = p402
				t79.hook()

				if not p402 then
					local v2105 = v62()

					if v2105 then
						v2105.AssemblyLinearVelocity = Vector3.zero
					end
				end
			end)
			v164(p397, "Fly Speed", "FlySpeed", 20, 200, 60, 5, v157("flySpeed"))
			v160(p397, "Click To Teleport (Hold Ctrl And Click)", "ClickTp", v157("clickTp"))
		end)
		p397:Section("Camera")
		v1966("Camera", function()
			t19.thirdPerson = v160(p397, "Third Person Camera", "ThirdPerson", t96.set("thirdPerson"))
			v164(p397, "Camera Distance", "CamDist", 4, 40, 12, 1, v157("camDist"))
			v164(p397, "Shoulder Offset", "Shoulder", -5, 5, 2, 0.5, v157("shoulder"))
			v164(p397, "Camera Height", "ShoulderUp", -2, 5, 1, 0.5, v157("shoulderUp"))
			v160(p397, "Lock Mouse To The Center In Third Person", "ThirdLock", v157("thirdLock"))
		end)
		p397:Section("Teleport")
		v1966("Teleport", function()
			v168(p397, "Get Inside The RV", function()
				if not t24.goInside() then
					v43("RV", "Could not find the RV.", "Warning")
				end
			end)

			local u2106
			local v2107 = p397:Dropdown({
				Title = "Player",
				Values = v1952(),
				AllowNone = true,
				Callback = function(p403)
					u2106 = v1969(p403)
				end
			})

			v168(p397, "Teleport To Player", function()
				local v2108 = u2106 and v1956(u2106)
				local HumanoidRootPart = v2108 and v2108.Character and v2108.Character:FindFirstChild("HumanoidRootPart")

				if HumanoidRootPart then
					t26.near(HumanoidRootPart.Position, 3)
				else
					v43("Teleport", "Pick a player first.", "Warning")
				end
			end)
			v168(p397, "Refresh Player List", function()
				pcall(function()
					v2107:Refresh(v1952(), true)
				end)
			end)
		end)
		p397:Section("Protection")
		v1966("Protection", function()
			t19.antiAfk = v160(p397, "Anti AFK", "AntiAfk", v157("antiAfk"))
			t19.autoReconnect = v160(p397, "Auto Reconnect On Kick", "AutoReconnect", v157("autoReconnect"))
		end)
	end
	local function v2110(p404)
		p404:Section("Performance")
		v1966("Performance", function()
			v160(p404, "FPS Cap", "FpsCapOn", function(p405)
				t3.fpsCapOn = p405

				local v2111 = v125(p405 and (tonumber(t3.fps) or 240) or 0)

				t2.fpsSet = v2111 and p405 or t2.fpsSet

				if p405 and not v2111 then
					v43("Performance", "Your executor does not support FPS cap.", "Warning")
				end
			end)
			v164(p404, "Max FPS", "FpsValue", 15, 360, 240, 1, function(p406)
				t3.fps = p406

				if t3.fpsCapOn then
					v125(p406)
				end
			end)
			v160(p404, "No Rendering", "NoRender", function(p407)
				RunService:Set3dRenderingEnabled(not p407)
			end)
			v160(p404, "Hide Particles", "NoParticles", function(p408)
				t3.noParticles = p408
				v107(p408)
			end)
			v160(p404, "Low Graphics", "LowGraphics", function(p409)
				t3.lowGraphics = p409
				t12.apply(p409)
			end)
			v160(p404, "Stop Rendering When Roblox Is In The Background", "BgNoRender", function(p410)
				t3.bgNoRender = p410

				if not p410 and t2.bgOff then
					t2.bgOff = false
					RunService:Set3dRenderingEnabled(true)
				end
			end)
		end)
		p404:Section("Other Players")
		v1966("Other Players", function()
			v160(p404, "Hide Other Players", "HidePlayers", function(p411)
				t13.players(p411)
				v1947()
			end)
		end)
	end
	local function v2112(p412)
		p412:Section("Discord Webhook")
		v1966("Discord Webhook", function()
			p412:Input({
				Title = "Webhook Link",
				Placeholder = "https://discord.com/api/webhooks/...",
				Flag = "WebhookUrl",
				Callback = function(p413)
					t3.webhook = tostring(p413 or "")
				end
			})
			v168(p412, "Send Test Message", function()
				local v2113, v2114 = t21.send("NEOX HUB Connected", t21.progressText())

				v43("Webhook", v2113 and "Test message sent." or v2114, v2113 and "Success" or "Warning")
			end)
		end)
		p412:Section("Send Me A Message When")
		v1966("Send Me A Message When", function()
			v160(p412, "I Sell At A Trading Post", "HookSell", v157("hookSell"))
			v160(p412, "I Crack A Safe", "HookSafe", v157("hookSafe"))
			v160(p412, "An RV Upgrade Is Built", "HookUpgrade", v157("hookUpgrade"))
			v160(p412, "A Run Ends", "HookRun", v157("hookRun"))
			v160(p412, "I Claim Lobby Rewards", "HookRewards", v157("hookRewards"))
			v160(p412, "The Snowflake Shower Is Starting", "HookShower", v157("hookShower"))
			v160(p412, "I Go Down", "HookDown", function(p414)
				t3.hookDown = p414

				if p414 then
					v40("DownWatch", 1, function()
						if not v35("autoGetUp") then
							if not t22.down() or t50.downSince then
								if not t22.down() then
									t50.downSince = nil
								end
							else
								t50.downSince = os.clock()
								t21.send("You Went Down", "You got knocked down on the road.", 15680580)
							end
						end
					end)
				else
					v42("DownWatch")
				end
			end)
			v160(p412, "Progress Report", "HookReport", function(p415)
				t3.hookReport = p415
				t85.lastReport = os.clock()
			end)
			v164(p412, "Report Every (Minutes)", "HookEvery", 5, 120, 30, 5, v157("hookEvery"))
		end)
	end
	local function v2115(p416)
		p416:Section("Overview")
		v1966("Overview", function()
			v156(v171(p416, "Server Info", "Checking..."), t82.server, 1)
		end)
		p416:Section("Server")
		v1966("Server", function()
			v162(p416, "Auto Hop When Ping Is High", "PingHop", 5, t20.step, function(p417)
				t3.pingHop = p417
				t20.since = nil
			end)
			v164(p416, "Max Ping (ms)", "HopPing", 150, 1500, 400, 50, v157("hopPing"))
			v168(p416, "Rejoin", v112)
			v168(p416, "Server Hop", function()
				if not v111(false) then
					v43("Server", "No other server found.", "Warning")
				end
			end)
			v168(p416, "Join Smallest Server", function()
				if not v111(true) then
					v43("Server", "No other server found.", "Warning")
				end
			end)
		end)
		p416:Section("Utility")
		v1966("Utility", function()
			v168(p416, "Copy Job Id", function()
				v27:Copy(game.JobId)
			end)
		end)
	end
	local function v2116(p418, p419)
		local _

		return setmetatable({}, {
			__index = function(p420, p421)
				local v2120 = p418[p421]

				if type(v2120) == "function" then
					local function v2121(...)
						local ok, result = pcall(v2120, p418, select(2, ...))

						if ok then
							return result
						end

						v43("NEOX HUB", p419 .. ": " .. tostring(result), "Error")

						return nil
					end

					return v2121
				end

				return v2120
			end
		})
	end
	local function v2124(p422, p423, p424, p425)
		local _

		return p422:Tab({
			Title = p423,
			Icon = p424,
			Build = function(p426)
				v1963(p423, function()
					p425(v2116(p426, p423))
				end)
			end
		})
	end

	local v2128 = v1959:TabSection({
		Title = "Main"
	})

	v2124(v2128, "Farm", "zap", v1970)
	v2124(v2128, "Lobby", "flag", v1990)
	v2124(v2128, "Rewards", "gift", v1992)
	v2124(v2128, "Loot", "package", v1998)
	v2124(v2128, "Drive", "car", v2001)
	v2124(v2128, "Fuel", "fuel", v2015)
	v2124(v2128, "RV", "wrench", v2039)
	v2124(v2128, "Upgrades", "hammer", v2052)
	v2124(v2128, "Shop", "shopping-cart", v2065)
	v2124(v2128, "Sell", "badge-dollar-sign", v2073)
	v2124(v2128, "Combat", "crosshair", v2079)
	v2124(v2128, "Crosshair", "locate-fixed", v2098)
	v2124(v2128, "Survive", "heart-pulse", v2087)
	v2124(v2128, "ESP", "scan-eye", v2095)
	v2124(v2128, "Event", "snowflake", v1971)
	v2124(v2128, "Stats", "trophy", v2099)

	local v2129 = v1959:TabSection({
		Title = "Utility"
	})

	v2124(v2129, "Visuals", "eye", v2101)
	v2124(v2129, "Player", "user", v2103)
	v2124(v2129, "Performance", "gauge", v2110)
	v2124(v2129, "Webhook", "bell", v2112)
	v2124(v2129, "Server", "server", v2115)
end

do
	local t134

	t134 = {
		file = "NEOX HUB/RoadToArea51_AutoLoad.txt",
		get = function()
			local ok, result = pcall(function()
				if type(isfile) == "function" and isfile(t134.file) then
					return readfile(t134.file)
				end

				return nil
			end)
			local v2133 = ok and type(result) == "string" and result:gsub("^%s+", ""):gsub("%s+$", "") or nil
			local v2134 = v2133 ~= "" and v2133 or nil

			return v2134
		end,
		set = function(p427)
			pcall(function()
				if not (type(isfolder) ~= "function" or type(makefolder) ~= "function" or isfolder("NEOX HUB")) then
					makefolder("NEOX HUB")
				end

				if not p427 or p427 == "" or p427 == "None" then
					if type(delfile) == "function" and type(isfile) == "function" and isfile(t134.file) then
						delfile(t134.file)
					end
				else
					writefile(t134.file, p427)
				end
			end)
		end,
		list = function()
			local t135 = { "None" }
			local ok, result = pcall(function()
				return v1959:ListConfigs()
			end)
			local v2138 = ok and type(result) == "table" and result or {}

			for _, v in ipairs(v2138) do
				table.insert(t135, v)
			end

			return t135
		end
	}

	local t136 = {}

	v1963("Settings", function()
		local v2142 = v1959:SettingsTab({
			Server = false
		})

		v2142:Section("Auto Load")

		local v2143 = v2142:Dropdown({
			Title = "Auto Load This Config When The Script Starts",
			Values = t134.list(),
			Value = t134.get(),
			Callback = function(p428)
				local v2144 = v1969(p428)

				t134.set(v2144)

				if v2144 and v2144 ~= "None" then
					v43("Auto Load", "\"" .. tostring(v2144) .. "\" will load every time the script starts.", "Success")
				end
			end
		})

		v2142:Button({
			Title = "Refresh Config List",
			Callback = function()
				pcall(function()
					v2143:Refresh(t134.list(), true)
				end)
			end
		})
		v2142:Section("Keybinds")

		local function v2145(p429, p430, p431)
			t136[p430] = {
				element = v2142:Keybind({
					Title = p429,
					Flag = p430,
					Callback = function()
					end
				}),
				run = function()
					local v2146

					if t19[p431] then
						v2146 = t19[p431]
					else
						pcall(function()
							v1959:BuildAllTabs()
						end)
						v2146 = t19[p431]
					end

					if v2146 then
						v2146:Set(not v2146.Value)
						v43("NEOX HUB", p429:gsub(" Key$", "") .. (v2146.Value and " on" or " off"), v2146.Value and "Success" or "Info")
					end
				end
			}
		end

		v2145("Auto Loot Key", "AutoLootKey", "autoLoot")
		v2145("Auto Drive Key", "AutoDriveKey", "autoDrive")
		v2145("Kill Aura Key", "KillAuraKey", "killAura")
		v2145("Silent Aim Key", "SilentAimKey", "silentAim")
		v2145("Auto Shoot Key", "AutoShootKey", "autoShoot")
		v2145("Enemy ESP Key", "EspEnemiesKey", "espEnemies")
		v2145("Fly Key", "FlyKey", "fly")
		v2145("Noclip Key", "NoclipKey", "noclip")
		v2145("Walk Speed Key", "SpeedKey", "speedOn")
		t136.RvKey = {
			element = v2142:Keybind({
				Title = "Get Inside The RV Key",
				Flag = "RvKey",
				Callback = function()
				end
			}),
			run = function()
				if not t24.goInside() then
					v43("RV", "Could not find the RV.", "Warning")
				end
			end
		}
		t136.StopAllKey = {
			element = v2142:Keybind({
				Title = "Stop Everything Key",
				Flag = "StopAllKey",
				Callback = function()
				end
			}),
			run = function()
				for _, v in ipairs(t17) do
					if type(v) == "table" and v.Value == true and type(v.Set) == "function" then
						pcall(v.Set, v, false)
					end
				end

				t29.note = "Idle"
				v43("NEOX HUB", "Stopped every auto feature.", "Warning")
			end
		}
	end)

	local function v2149(p432)
		local element = p432 and p432.element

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
		local v2156 = ok and result or nil

		return v2156
	end

	pcall(function()
		v38(UserInputService.InputBegan, function(p433, p434)
			if p433.UserInputType == Enum.UserInputType.MouseButton1 and v35("clickTp") and not p434 then
				if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl) then
					local CurrentCamera = workspace.CurrentCamera
					local mouseLocation = UserInputService:GetMouseLocation()
					local v2159 = CurrentCamera:ViewportPointToRay(mouseLocation.X, mouseLocation.Y)
					local raycastParams = RaycastParams.new()

					raycastParams.FilterType = Enum.RaycastFilterType.Exclude
					raycastParams.FilterDescendantsInstances = {
						LocalPlayer.Character,
						CurrentCamera
					}

					local hit = workspace:Raycast(v2159.Origin, v2159.Direction * 1500, raycastParams)

					if hit then
						t26.place(hit.Position)
					end
				end

				return
			end

			if p433.UserInputType ~= Enum.UserInputType.Keyboard or UserInputService:GetFocusedTextBox() then
				return
			end

			local KeyCode = p433.KeyCode

			task.defer(function()
				local u2163 = false

				pcall(function()
					u2163 = v1959._consumedKey == KeyCode or v1959._consumedAt and os.clock() - v1959._consumedAt < 0.3
				end)

				if u2163 then
					return
				end

				for _, v in pairs(t136) do
					local element = v.element

					if (type(element) ~= "table" or not element.Listening) and v2149(v) == KeyCode then
						task.spawn(pcall, v.run)
					end
				end
			end)
		end)
	end)

	local t137 = {
		on = false
	}

	v40("MouseFree", 0.1, function()
		local u2168 = false
		local u2169 = false

		pcall(function()
			local v2170 = v1959.Minimized == true

			u2168 = v1959.Open == true
			u2169 = v2170
		end)

		local on = u2168 and not u2169

		if on ~= t137.on then
			t137.on = on
			t80.freeMouse(on)
		end
	end)
	pcall(function()
		v38(UserInputService.WindowFocusReleased, function()
			if t3.bgNoRender then
				t2.bgOff = true
				RunService:Set3dRenderingEnabled(false)
			end
		end)
		v38(UserInputService.WindowFocused, function()
			if t2.bgOff then
				t2.bgOff = false
				RunService:Set3dRenderingEnabled(true)
			end
		end)
	end)
	v38(LocalPlayer.Idled, function()
		if v35("antiAfk") then
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end
	end)
	pcall(function()
		v38(GuiService.ErrorMessageChanged, function()
			if v35("autoReconnect") then
				task.delay(4, v112)
			end
		end)
	end)
	pcall(function()
		v38(LocalPlayer.CharacterAdded, function()
			t79.noclipped = {}
			t79.speedSet = false
		end)
	end)
	t37.hook()
	task.spawn(function()
		for i = 1, 60 do
			if not t2.alive or t53.hook() then
				return
			end

			task.wait(1)
		end
	end)
	task.spawn(function()
		task.wait(1.5)

		local t138 = {}

		pcall(function()
			t138 = table.clone(v1959.Tabs or {})
		end)

		for _, v in ipairs(t138) do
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
			v1959:BuildAllTabs()
		end)

		local v2176 = t134.get()

		if v2176 and t2.alive then
			local ok, result, result2 = pcall(function()
				return v1959:LoadConfig(v2176)
			end)

			if ok and result then
				v43("Auto Load", "Loaded config \"" .. v2176 .. "\".", "Success")
			else
				v43("Auto Load", "Could not load \"" .. v2176 .. "\": " .. tostring(result2 or result), "Warning")
			end
		end

		if t2.alive and t3.fullFarm ~= true and t87.saved() then
			t87.restore()
			t3.farmResume = true
			pcall(function()
				t19.farmResume:Set(true)
			end)

			if not pcall(function()
				t19.fullFarm:Set(true)
			end) or t3.fullFarm ~= true then
				t87.set(true)
			end

			v43("Full Auto Farm", "Picked up farming where it left off.", "Success")
		end
	end)
end

t28.hook()
v40("Watch", 1, t85.step)
v40("Lobby", 5, t4.step)
v40("GunMods", 8, t7.step)
v40("GunLive", 1, t7.liveStep)
v40("Carnival", 2, t114.step)
v40("Shoot", 0.06, t86.step)
v40("Equip", 0.3, t66.equipStep)