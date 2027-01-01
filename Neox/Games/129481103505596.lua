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
local CollectionService = game:GetService("CollectionService")
local LocalPlayer = Players.LocalPlayer

local function v15()
	local ok, result = pcall(function()
		return getgenv()
	end)
	local _G_ = ok and type(result) == "table" and result or _G

	return _G_
end

local v19 = v15()

if type(v19.NEOX_NS_Unload) == "function" then
	pcall(v19.NEOX_NS_Unload)
end

local v20

do
	local function v21()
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

	v20 = v21()
end

do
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
end

local t2 = {
	alive = true,
	fxHidden = {},
	tried = {},
	startClock = os.clock(),
	stepTries = {},
	money0 = nil,
	lastMoney = nil,
	trip = nil,
	stats = {
		caught = 0,
		perfect = 0,
		lost = 0,
		illegal = 0,
		gold = 0,
		rainbow = 0,
		bucketed = 0,
		released = 0,
		sold = 0,
		soldCash = 0,
		earned = 0,
		harvested = 0,
		planted = 0,
		uprooted = 0,
		seeds = 0,
		veggies = 0,
		claims = 0,
		quests = 0,
		upgrades = 0,
		rods = 0,
		rebirths = 0,
		teleports = 0,
		common = 0,
		uncommon = 0,
		rarefish = 0,
		epic = 0,
		legendary = 0,
		kept = 0,
		meals = 0,
		cards = 0,
		bought = 0
	}
}
local t3 = {
	autoFish = false,
	castPower = 100,
	reactMin = 0.15,
	hookDelay = 150,
	biteTimeout = 60,
	fastReel = false,
	walkWater = false,
	autoOxygen = false,
	hopNearby = false,
	autoEscape = false,
	raftFish = false,
	autoBucket = false,
	releaseIllegal = false,
	releaseUnstorable = false,
	autoSell = false,
	sellRarities = {},
	keepSpecies = {},
	keepMutated = false,
	keepKg = 0,
	keepCrabs = false,
	releaseRarities = {},
	releaseKg = 0,
	autoFood = false,
	foodDish = nil,
	autoSeaCards = false,
	autoLandCards = false,
	sellAt = 100,
	sellTimer = false,
	sellEvery = 10,
	autoRod = false,
	autoHarvest = false,
	autoPlant = false,
	plantSeed = nil,
	autoUproot = false,
	autoSeeds = false,
	seedAmount = 10,
	autoVeg = false,
	autoDaily = false,
	autoQuests = false,
	autoBook = false,
	autoQ3 = false,
	ignoreGuards = false,
	autoHaul = false,
	autoHaulSell = false,
	autoRaft = false,
	autoRebirth = false,
	espPlayers = false,
	espNpcs = false,
	espPolice = false,
	espPlot = false,
	espGuards = false,
	espDistance = false,
	espSize = 13,
	speedOn = false,
	speed = 30,
	infJump = false,
	noclip = false,
	fly = false,
	flySpeed = 60,
	clickTp = false,
	fullBright = false,
	noFog = false,
	fovOn = false,
	fov = 15,
	overlay = false,
	noParticles = false,
	lowGraphics = false,
	bgNoRender = false,
	webhook = "",
	hookRare = false,
	hookMutation = false,
	hookSell = false,
	goalOn = false,
	goalMoney = 0,
	timerOn = false,
	timerMinutes = 60,
	pausePolice = false,
	policeRange = 80,
	pausePlayers = false,
	playerRange = 40,
	hookRarities = {},
	hookSpecies = {},
	hookHeavy = false,
	hookKg = 30,
	hookAll = false,
	hookPing = false,
	pingId = "",
	hookWanted = false,
	hookKick = false,
	hookUpgrade = false,
	hookStop = false,
	autoFix = false,
	autoCage = false,
	autoFeed = false,
	boatBoost = false,
	boatMult = 2,
	bikeBoost = false,
	bikeMult = 2,
	bikeTurn = false,
	turnMult = 1.5,
	vehFuel = false,
	vehFlip = false,
	autoUnstuck = false,
	vehPlace = nil,
	bikeKind = nil,
	autoFruit = false,
	autoFruitSell = false,
	fruitTypes = {},
	fruitNight = false,
	autoCoins = false,
	autoVote = false,
	voteSide = nil,
	eventAlerts = false,
	eventHook = false,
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
		v20:Notify(p8, p9, p10 or "Info", 4)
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
local function v51()
	return LocalPlayer.Character
end
local function v52()
	local v53 = v51()

	return v53 and v53:FindFirstChildOfClass("Humanoid")
end
local function v54(p17)
	return Vector3.new(p17.X, 0, p17.Z)
end

local t7

t7 = {
	saved = nil,
	apply = function(p18)
		if p18 and not t7.saved then
			t7.saved = {
				shadows = Lighting.GlobalShadows
			}
			pcall(function()
				t7.saved.quality = settings().Rendering.QualityLevel
				settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
			end)
			Lighting.GlobalShadows = false
		elseif not p18 and t7.saved then
			local saved = t7.saved

			t7.saved = nil
			Lighting.GlobalShadows = saved.shadows
			pcall(function()
				if saved.quality then
					settings().Rendering.QualityLevel = saved.quality
				end
			end)
		end
	end
}

local t8 = {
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
local t9

t9 = {
	groups = {},
	saved = {},
	refs = {},
	kind = function(p19)
		if p19:IsA("BasePart") then
			return "part"
		end

		if p19:IsA("Decal") then
			return "decal"
		end

		for _, v in ipairs(t8) do
			if p19:IsA(v) then
				return "fx"
			end
		end

		return nil
	end,
	apply = function(p20, p21)
		pcall(function()
			if p21 ~= "part" then
				if p21 ~= "decal" then
					if p20.Enabled then
						p20.Enabled = false
					end
				elseif p20.Transparency ~= 1 then
					p20.Transparency = 1
				end
			elseif p20.LocalTransparencyModifier ~= 1 then
				p20.LocalTransparencyModifier = 1
			end
		end)
	end,
	group = function(p22)
		local v61 = t9.groups[p22]

		if not v61 then
			v61 = {
				mine = {},
				conns = {},
				roots = {},
				on = false
			}
			t9.groups[p22] = v61
		end

		return v61
	end,
	one = function(p23, p24)
		if p23.mine[p24] then
			return
		end

		local v62 = t9.kind(p24)

		if not v62 then
			return
		end

		p23.mine[p24] = true

		local v63 = t9.refs[p24] or 0

		if v63 == 0 then
			local ok, result = pcall(function()
				if v62 == "part" then
					return p24.LocalTransparencyModifier
				end

				if v62 == "decal" then
					return p24.Transparency
				end

				return p24.Enabled
			end)

			t9.saved[p24] = {
				kind = v62,
				value = ok and result or nil
			}
		end

		t9.refs[p24] = v63 + 1
		t9.apply(p24, v62)
	end
}
t9.root = function(p25, p26)
	if not p25.on or p25.roots[p26] then
		return
	end

	p25.roots[p26] = true
	t9.one(p25, p26)

	local n1 = 0

	for _, descendant in ipairs(p26:GetDescendants()) do
		if not p25.on then
			return
		end

		t9.one(p25, descendant)
		n1 += 1

		if n1 % 600 == 0 then
			task.wait()
		end
	end

	table.insert(p25.conns, p26.DescendantAdded:Connect(function(descendant)
		if p25.on and p25.roots[p26] then
			task.defer(t9.one, p25, descendant)
		end
	end))
end
t9.folder = function(p27, p28, p29)
	if not p28 then
		return
	end

	for _, child in ipairs(p28:GetChildren()) do
		if p29(child) then
			task.spawn(t9.root, p27, child)
		end
	end

	table.insert(p27.conns, p28.ChildAdded:Connect(function(child)
		task.wait(0.1)

		if p27.on then
			if p29(child) then
				t9.root(p27, child)
			end
		end
	end))
end

do
	t9.restore = function(p30)
		p30.on = false

		for _, conn in ipairs(p30.conns) do
			pcall(function()
				conn:Disconnect()
			end)
		end

		table.clear(p30.conns)

		for k in pairs(p30.mine) do
			local v74 = (t9.refs[k] or 1) - 1

			if v74 <= 0 then
				t9.refs[k] = nil

				local v75 = t9.saved[k]

				t9.saved[k] = nil

				if v75 and v75.value ~= nil then
					pcall(function()
						if v75.kind == "part" then
							k.LocalTransparencyModifier = v75.value
						elseif v75.kind == "decal" then
							k.Transparency = v75.value
						else
							k.Enabled = v75.value
						end
					end)
				end
			else
				t9.refs[k] = v74
			end
		end

		table.clear(p30.mine)
		table.clear(p30.roots)
	end
end

do
	t9.sweep = function()
		local n2 = 0

		for k, v in pairs(t9.saved) do
			if k.Parent == nil then
				t9.saved[k] = nil
				t9.refs[k] = nil

				for _, group in pairs(t9.groups) do
					group.mine[k] = nil
				end
			else
				t9.apply(k, v.kind)
			end

			n2 += 1

			if n2 % 1500 == 0 then
				task.wait()
			end
		end
	end
end

t9.players = function(p31)
	local players = t9.group("players")

	if not p31 then
		t9.restore(players)

		return
	end

	if players.on then
		return
	end

	players.on = true

	local function v82(player)
		if player == LocalPlayer then
			return
		end

		if player.Character then
			task.spawn(t9.root, players, player.Character)
		end

		table.insert(players.conns, player.CharacterAdded:Connect(function(character)
			if players.on then
				task.spawn(t9.root, players, character)
			end
		end))
	end

	for _, player in ipairs(Players:GetPlayers()) do
		v82(player)
	end

	table.insert(players.conns, Players.PlayerAdded:Connect(v82))
end
t9.named = function(p32, p33, p34)
	local v85 = t9.group(p32)

	if not p34 then
		t9.restore(v85)

		return
	end

	if v85.on then
		return
	end

	v85.on = true

	for _, v in ipairs(p33) do
		local workspace_ = workspace

		for match in string.gmatch(v, "[^%.]+") do
			workspace_ = workspace_ and workspace_:FindFirstChild(match)
		end

		if workspace_ then
			task.spawn(t9.root, v85, workspace_)
		end
	end
end

do
	t9.active = function()
		for _, group in pairs(t9.groups) do
			if group.on then
				return true
			end
		end

		return false
	end
end

t9.clear = function()
	for _, group in pairs(t9.groups) do
		t9.restore(group)
	end
end

local v94

do
	v94 = function(p35)
		if p35 then
			local v95, v96, v97 = ipairs(workspace:GetDescendants())

			for _, v in v95, v96, v97 do
				if not (v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Beam")) then
					if not (v:IsA("Smoke") or v:IsA("Fire") or not not v:IsA("Sparkles")) then
						continue
					end
				end

				if v.Enabled then
					t2.fxHidden[v] = true
					v.Enabled = false
				end
			end
		else
			local v100, v101, v102 = pairs(t2.fxHidden)
			local v103 = geniter(v100, v101, v102)
			local exitTo
			local v105

			while true do
				local v106 = table.pack(v103())

				if not v106[1] then
					break
				end

				v105 = v106[2]

				if v105.Parent then
					exitTo = 1

					break
				end
			end

			if exitTo == 1 then
				local exitTo2

				repeat
					pcall(function()
						v105.Enabled = true
					end)
					exitTo2 = nil

					while true do
						local v108 = table.pack(v103())

						if not v108[1] then
							break
						end

						v105 = v108[2]

						if v105.Parent then
							exitTo2 = 1

							break
						end
					end
				until exitTo2 ~= 1
			end

			table.clear(t2.fxHidden)
		end
	end
end

local v109, v110

do
	local function v111(p36)
		local v112 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p36)
		local ok, result = pcall(function()
			return game:HttpGet(v112)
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
	local function v117(p37)
		pcall(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, p37, LocalPlayer)
		end)
	end

	v109 = function(p38)
		local t10 = {}
		local v119 = v111
		local v120 = p38 and "Asc" or "Desc"

		for _, v in ipairs(v119(v120)) do
			if v.id ~= game.JobId then
				if (v.playing or 0) < (v.maxPlayers or 0) then
					if p38 then
						if not ((v.playing or 0) > 0) then
							continue
						end
					end

					table.insert(t10, v)
				end
			end
		end

		if #t10 == 0 then
			return false
		end

		local v123 = v117
		local id = p38 and t10[1].id

		v123(id or t10[math.random(1, #t10)].id)

		return true
	end
	v110 = function()
		if #Players:GetPlayers() <= 1 then
			pcall(function()
				TeleportService:Teleport(game.PlaceId, LocalPlayer)
			end)
		else
			v117(game.JobId)
		end
	end
end

local function v125(p39)
	if type(setfpscap) ~= "function" then
		return false
	end

	pcall(setfpscap, p39)

	return true
end

local v126

do
	local function v127(p40, p41)
		pcall(function()
			p40:Set(p41)
		end)
		pcall(function()
			local value = rawget(p40, "_frame")
			local Content = value and value:FindFirstChild("Content", true)

			if Content and Content:IsA("TextLabel") and Content.Text ~= p41 then
				Content.Text = p41
			end
		end)
	end
	local function v130(p42, p43, p44)
		local v131 = p44
		local v132 = v131 or 0.5

		for _, v in ipairs(p43) do
			v.value = nil
			v.busy = false
			v.startedAt = 0
		end

		local function v135()
			local t11 = {}
			local v137, v138, v139 = ipairs(p43)
			local v140 = geniter(v137, v138, v139)
			local exitTo
			local v142, value

			while true do
				local v144 = table.pack(v140())

				if not v144[1] then
					break
				end

				v142 = v144[3]
				value = v142.value

				if v142.busy then
					exitTo = 1

					break
				elseif value ~= false then
					exitTo = 2

					break
				end
			end

			local exitTo2, exitTo4, insert, v148, v149, tostring_, v151, exitTo3

			if exitTo == 1 then
				while true do
					if os.clock() - v142.startedAt > 4 then
						value = "Not responding"
					end

					exitTo2 = nil

					while true do
						if value == false then
							local v153 = table.pack(v140())

							if not v153[1] then
								break
							end

							v142 = v153[3]
							value = v142.value

							if v142.busy then
								exitTo2 = 2

								break
							end

							continue
						end

						exitTo2 = 1

						break
					end

					if exitTo2 == 1 then
						exitTo4 = nil

						while true do
							insert = table.insert
							v148 = t11
							v149 = v142.label and v142.label .. ": " or ""
							tostring_ = tostring
							v151 = value or "Checking..."
							insert(v148, v149 .. tostring_(v151))
							exitTo3 = nil

							while true do
								local v154 = table.pack(v140())

								if not v154[1] then
									break
								end

								v142 = v154[3]
								value = v142.value

								if v142.busy then
									exitTo3 = 1

									break
								elseif value ~= false then
									exitTo3 = 2

									break
								end
							end

							if exitTo3 == 1 then
								exitTo4 = 1

								break
							elseif exitTo3 == 2 then
								continue
							end

							break
						end

						if exitTo4 == 1 then
							continue
						end
					elseif exitTo2 == 2 then
						continue
					end

					break
				end
			elseif exitTo == 2 then
				local exitTo6

				while true do
					insert = table.insert
					v148 = t11
					v149 = v142.label and v142.label .. ": " or ""
					tostring_ = tostring
					v151 = value or "Checking..."
					insert(v148, v149 .. tostring_(v151))

					local exitTo5

					while true do
						local v157 = table.pack(v140())

						if not v157[1] then
							break
						end

						v142 = v157[3]
						value = v142.value

						if v142.busy then
							exitTo5 = 1

							break
						elseif value ~= false then
							exitTo5 = 2

							break
						end
					end

					if exitTo5 == 1 then
						exitTo6 = 1

						break
					elseif exitTo5 == 2 then
						continue
					end

					break
				end

				if exitTo6 == 1 then
					while true do
						if os.clock() - v142.startedAt > 4 then
							value = "Not responding"
						end

						exitTo2 = nil

						while true do
							if value == false then
								local v158 = table.pack(v140())

								if not v158[1] then
									break
								end

								v142 = v158[3]
								value = v142.value

								if v142.busy then
									exitTo2 = 2

									break
								end

								continue
							end

							exitTo2 = 1

							break
						end

						if exitTo2 == 1 then
							exitTo4 = nil

							while true do
								insert = table.insert
								v148 = t11
								v149 = v142.label and v142.label .. ": " or ""
								tostring_ = tostring
								v151 = value or "Checking..."
								insert(v148, v149 .. tostring_(v151))
								exitTo3 = nil

								while true do
									local v159 = table.pack(v140())

									if not v159[1] then
										break
									end

									v142 = v159[3]
									value = v142.value

									if v142.busy then
										exitTo3 = 1

										break
									elseif value ~= false then
										exitTo3 = 2

										break
									end
								end

								if exitTo3 == 1 then
									exitTo4 = 1

									break
								elseif exitTo3 == 2 then
									continue
								end

								break
							end

							if exitTo4 == 1 then
								continue
							end
						elseif exitTo2 == 2 then
							continue
						end

						break
					end
				end
			end

			return table.concat(t11, "\n")
		end
		local function v160(p45)
			if p45.busy and os.clock() - p45.startedAt < 4 then
				return
			end

			local now = os.clock()

			p45.busy = true
			p45.startedAt = now
			task.spawn(function()
				local ok, result = pcall(p45.fn)

				if ok and result == false then
					p45.value = false
				elseif ok then
					p45.value = result ~= nil and tostring(result) or "None"
				else
					p45.value = "Error: " .. tostring(result):gsub("^.-:%d+: ", "")
				end

				p45.busy = false
			end)
		end

		if type(p42) ~= "table" then
			return
		end

		local u164

		local function v165()
			local ok, result = pcall(function()
				local value = rawget(p42, "_frame")

				if typeof(value) ~= "Instance" then
					return true
				end

				local Parent = value

				while true do
					if Parent and Parent:IsA("GuiObject") then
						if Parent.Visible then
							Parent = Parent.Parent

							continue
						end

						return false
					end

					break
				end

				return true
			end)
			local v170 = not ok or result ~= false

			return v170
		end
		local function v171()
			if not t2.alive or not v165() then
				return
			end

			for _, v in ipairs(p43) do
				v160(v)
			end

			local v174 = v135()

			if v174 ~= u164 then
				u164 = v174
				v127(p42, v174)
			end
		end

		v127(p42, v135())

		local n3 = 0
		local connection

		connection = RunService.Heartbeat:Connect(function()
			if not t2.alive then
				connection:Disconnect()

				return
			end

			if v132 <= os.clock() - n3 then
				n3 = os.clock()
				v171()
			end
		end)
		table.insert(t4, connection)
		task.spawn(function()
			while t2.alive do
				task.wait(v132 * 2)

				if v132 * 2 <= os.clock() - n3 then
					n3 = os.clock()
					v171()
				end
			end
		end)
	end

	v126 = function(p46, p47, p48)
		v130(p46, { {
			fn = p47
		} }, p48)
	end
end

local function v177(p49)
	local function v178(p50)
		if type(p50) == "table" then
			p50 = p50[1]
		end

		t3[p49] = p50
	end

	return v178
end

local t12 = {}

local function v180(p51, p52, p53, p54)
	local v181 = p51:Toggle({
		Title = p52,
		Value = false,
		Flag = p53,
		Callback = function(p55)
			pcall(p54, p55)
		end
	})

	if v181 and p52:sub(1, 5) == "Auto " then
		table.insert(t12, v181)
	end

	return v181
end
local function v182(p56, p57, p58, p59, p60, p61)
	local function v183(p62)
		if p61 then
			pcall(p61, p62)
		end

		if p62 then
			v36(p58, p59, p60)
		else
			v38(p58)
		end
	end

	return v180(p56, p57, p58, v183)
end
local function v184(p63, p64, p65, p66, p67, p68, p69, p70)
	local v185 = p63
	local Slider = p63.Slider
	local t13 = {
		Title = p64,
		Step = p69 or 1,
		Value = {
			Min = p66,
			Max = p67,
			Default = p68
		},
		Flag = p65,
		Callback = function(p71)
			pcall(p70, p71)
		end
	}

	return Slider(v185, t13)
end
local function v188(p72, p73, p74)
	local _

	return p72:Button({
		Title = p73,
		Callback = function()
			task.spawn(pcall, p74)
		end
	})
end
local function v191(p75, p76, p77)
	return p75:Paragraph({
		Title = p76,
		Content = p77
	})
end

local t14 = {}
local t15

t15 = {
	since = nil,
	step = function()
		local n4 = 0

		local function v195()
			n4 = LocalPlayer:GetNetworkPing() * 1000
		end

		pcall(v195)

		if v43(t3.hopPing, 400) < n4 then
			t15.since = t15.since or os.clock()

			if os.clock() - t15.since > 20 and not v40("pingHop", 60) then
				v39("Server", "Ping is too high, finding a better server...", "Warning")

				if not v109(false) then
					v39("Server", "No other server found.", "Warning")
				end
			end
		else
			t15.since = nil
		end
	end
}

local t16
local t17
local t18
local t19
local t20
local t21
local t22
local t23
local v204

do
	v204 = function(p78)
		if typeof(p78) == "Vector3" then
			return p78
		end

		if typeof(p78) == "CFrame" then
			return p78.Position
		end

		if typeof(p78) ~= "Instance" then
			return nil
		end

		if p78:IsA("BasePart") then
			return p78.Position
		end

		if p78:IsA("Attachment") then
			return p78.WorldPosition
		end

		if p78:IsA("Model") then
			local ok, result = pcall(p78.GetPivot, p78)

			return ok and result.Position or nil
		end

		local BasePart = p78:FindFirstAncestorWhichIsA("BasePart")

		return BasePart and BasePart.Position or nil
	end
end

local function v208(p79)
	local v209 = math.floor(tonumber(p79) or 0)
	local v210 = tostring(math.abs(v209)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")

	return (v209 < 0 and "-" or "") .. v210
end

local t24

do
	t24 = {
		alive = function()
			local v212 = v52()

			return v212 ~= nil and v212.Health > 0 and v49() ~= nil
		end,
		money = function()
			return v43(v42("Money"), 0)
		end,
		blocked = function()
			if v42("Jailed") == true or v42("InJail") == true or v42("Cuffed") == true or v42("PoliceCuffed") == true or v42("InCutscene") == true then
				return true
			end

			local t25 = {
				cuffing = true,
				down = true,
				surrendered = true
			}
			local v214 = v51()

			if t25[tostring(v42("ArrestState"))] or v214 and t25[tostring(v214:GetAttribute("ArrestState"))] then
				return true
			end

			if v214 and (v214:GetAttribute("Cuffed") == true or v214:GetAttribute("GunKnocked") == true or v214:GetAttribute("DownStumble") == true) then
				return true
			end

			return false
		end
	}
end

local t26

do
	t26 = {
		mods = {},
		shared = function()
			return ReplicatedStorage:FindFirstChild("Shared")
		end
	}
end

do
	t26.require = function(p80, p81)
		local v216 = t26.mods[p81]

		if v216 ~= nil then
			local v217 = v216 or nil

			return v217
		end

		if t26.loading and t26.loading[p81] then
			return nil
		end

		t26.loading = t26.loading or {}
		t26.loading[p81] = true

		local t27

		task.spawn(function()
			local ok, result = pcall(require, p80)

			t27 = {
				ok = ok,
				res = result
			}
			t26.mods[p81] = ok and type(result) == "table" and result or false
			t26.loading[p81] = nil
		end)

		local now = os.clock()

		while not t27 and os.clock() - now < 3 do
			task.wait(0.05)
		end

		if not t27 then
			return nil
		end

		local res = t27.ok and type(t27.res) == "table" and t27.res or nil

		return res
	end
end

local function mod(p82)
	local v224 = t26.shared()
	local Config = v224 and (v224:FindFirstChild(p82) or v224:FindFirstChild("Config") and v224.Config:FindFirstChild(p82))

	if Config and Config:IsA("ModuleScript") then
		return t26.require(Config, p82)
	end

	return nil
end

t26.mod = mod
t26.config = function(p83)
	local v226 = t26.shared()
	local Config = v226 and v226:FindFirstChild("Config")
	local v228 = Config and Config:FindFirstChild(p83)

	if v228 and v228:IsA("ModuleScript") then
		return t26.require(v228, "cfg:" .. p83)
	end

	return nil
end
t26.MOOD = {
	GAP = {
		1,
		2.6
	},
	WEIGHT = {
		burst = 0.42,
		tired = 0.3,
		shake = 0.28
	},
	burst = {
		DUR = {
			0.45,
			0.95
		},
		SPEED = 2,
		LOSS = 1.3
	},
	tired = {
		DUR = {
			1.3,
			2.3
		},
		SPEED = 0.35,
		ZONE = 1.45,
		GAIN = 1.8
	},
	shake = {
		DUR = {
			0.7,
			1.2
		},
		AMP = 0.05,
		HZ = 6.5
	},
	heavy = {
		GAP = 0.75,
		BURST_W = 2,
		TIRED_W = 0.6,
		BURST_SPEED = 1.2,
		GAIN = 0.88
	}
}
t26.mood = function()
	local FishFight = t26.config("FishFight")

	return FishFight and type(FishFight.MOOD) == "table" and FishFight.MOOD or t26.MOOD
end

do
	local t28 = {
		STEP = 0.016666666666666666,
		ACCEL = 2.6,
		DAMPING = 0.92,
		MAX_TOGGLES = 1500,
		TOLERANCE = 0.04
	}

	t28.new = function(p84)
		local t29 = {
			zoneVel = 0,
			fishPos = 0.5,
			fishTarget = 0.5,
			nextTurn = 0,
			steps = 0,
			inside = false,
			shown = 0.5,
			p = p84,
			rng = Random.new(p84.seed or 1)
		}

		t29.zonePos = 0.5 - p84.zoneSize / 2
		t29.progress = p84.startProgress
		t29.zs = p84.zoneSize

		if p84.v2 then
			local MOOD = t28.MOOD

			t29.heavy = t29.rng:NextNumber() < (tonumber(p84.heavyChance) or 0)
			t29.mood = "calm"
			t29.moodLeft = t29.rng:NextNumber(MOOD.GAP[1], MOOD.GAP[2]) * 0.6
			t29.moods = 0
			t29.zoneK = 1
			t29.t = 0
			t29.tension = 0
			t29.broken = false
		end

		return t29
	end
	t28.stepV2 = function(p85, p86)
		local p = p85.p
		local STEP = t28.STEP
		local MOOD = t28.MOOD
		local heavy = MOOD.heavy

		p85.t += STEP
		p85.moodLeft -= STEP

		if p85.moodLeft <= 0 then
			if p85.mood == "calm" then
				local burst = MOOD.WEIGHT.burst
				local tired = MOOD.WEIGHT.tired
				local shake = MOOD.WEIGHT.shake

				if p85.heavy then
					burst *= heavy.BURST_W
					tired *= heavy.TIRED_W
				end

				local v240 = p85.rng:NextNumber() * (burst + tired + shake)
				local mood = v240 <= burst and "burst" or v240 <= burst + tired and "tired" or "shake"

				p85.mood = mood

				local DUR = MOOD[mood].DUR

				p85.moodLeft = p85.rng:NextNumber(DUR[1], DUR[2])
				p85.moods += 1

				if mood == "burst" then
					p85.fishTarget = p85.fishPos < 0.5 and p85.rng:NextNumber(0.85, 0.97) or p85.rng:NextNumber(0.03, 0.15)
					p85.nextTurn = p85.moodLeft
				end
			else
				p85.mood = "calm"
				p85.moodLeft = p85.rng:NextNumber(MOOD.GAP[1], MOOD.GAP[2]) * (p85.heavy and (heavy.GAP or 1) or 1)
			end
		end

		p85.zoneK += math.clamp((p85.mood == "tired" and (MOOD.tired.ZONE or 1) or 1) - p85.zoneK, -2 * STEP, 2 * STEP)

		local zs = math.min(p.zoneSize * p85.zoneK, 0.6)

		p85.zoneVel += (p86 and t28.ACCEL or -t28.ACCEL) * STEP
		p85.zoneVel *= t28.DAMPING
		p85.zonePos += p85.zoneVel * STEP

		if p85.zonePos < 0 then
			p85.zonePos = 0
			p85.zoneVel = 0
		elseif 1 - zs < p85.zonePos then
			p85.zonePos = 1 - zs
			p85.zoneVel = 0
		end

		local fishSpeed = p.fishSpeed

		if p85.mood == "burst" then
			fishSpeed *= MOOD.burst.SPEED * (p85.heavy and (heavy.BURST_SPEED or 1) or 1)
		elseif p85.mood == "tired" then
			fishSpeed *= MOOD.tired.SPEED
		elseif p85.mood == "shake" then
			fishSpeed *= 0.5
		end

		if p85.mood ~= "burst" then
			p85.nextTurn -= STEP

			if p85.nextTurn <= 0 then
				p85.fishTarget = p85.rng:NextNumber(0.05, 0.95)
				p85.nextTurn = p.fishTurnEvery * p85.rng:NextNumber(0.6, 1.4) * (p85.mood == "tired" and 2 or 1)
			end
		end

		local v245 = fishSpeed * STEP

		p85.fishPos += math.clamp(p85.fishTarget - p85.fishPos, -v245, v245)

		local fishPos = p85.fishPos

		if p85.mood == "shake" then
			fishPos += MOOD.shake.AMP * math.sin(p85.t * 2 * 3.1415926535897931 * MOOD.shake.HZ)
		end

		p85.shown = math.clamp(fishPos, 0, 1)

		local inside = p85.shown >= p85.zonePos and p85.shown <= p85.zonePos + zs
		local v248 = p.gainPerSec * (p85.mood == "tired" and (MOOD.tired.GAIN or 1) or 1) * (p85.heavy and heavy.GAIN or 1)
		local progress = p85.progress
		local v250 = inside and v248 and v248

		if not v250 then
			v250 = -(p.lossPerSec * (p85.mood == "burst" and (MOOD.burst.LOSS or 1) or 1))
		end

		p85.progress = progress + v250 * STEP
		p85.steps += 1
		p85.inside = inside
		p85.zs = zs

		local v251 = tonumber(p.breakAt)

		if v251 then
			p85.tension = math.min(1, p85.t / v251)

			if v251 <= p85.t then
				p85.broken = true
			end
		end

		return inside
	end
	t28.maxSteps = function(p87)
		return math.ceil((tonumber(p87.timeout) or 60) / t28.STEP)
	end
	t28.step = function(p88, p89)
		if p88.p.v2 then
			return t28.stepV2(p88, p89)
		end

		local p = p88.p
		local STEP = t28.STEP

		p88.zoneVel += (p89 and t28.ACCEL or -t28.ACCEL) * STEP
		p88.zoneVel *= t28.DAMPING
		p88.zonePos += p88.zoneVel * STEP

		if p88.zonePos < 0 then
			p88.zonePos = 0
			p88.zoneVel = 0
		elseif 1 - p.zoneSize < p88.zonePos then
			p88.zonePos = 1 - p.zoneSize
			p88.zoneVel = 0
		end

		p88.nextTurn -= STEP

		if p88.nextTurn <= 0 then
			p88.fishTarget = p88.rng:NextNumber(0.05, 0.95)
			p88.nextTurn = p.fishTurnEvery * p88.rng:NextNumber(0.6, 1.4)
		end

		local v254 = p.fishSpeed * STEP

		p88.fishPos += math.clamp(p88.fishTarget - p88.fishPos, -v254, v254)

		local inside = p88.fishPos >= p88.zonePos and p88.fishPos <= p88.zonePos + p.zoneSize

		p88.progress += (inside and p.gainPerSec or -p.lossPerSec) * STEP
		p88.steps += 1
		p88.inside = inside

		return inside
	end
	t28.replay = function(p90, p91, p92)
		local v256 = t28.new(p90)
		local v257 = math.min(p92 or math.huge, t28.maxSteps(p90))
		local n5 = 1
		local v259 = false

		while v256.steps < v257 do
			while p91[n5] ~= nil and p91[n5] <= v256.steps do
				n5 += 1
				v259 = not v259
			end

			t28.step(v256, v259)

			if v256.broken then
				return false, v256.steps
			end

			if 1 - t28.TOLERANCE <= v256.progress then
				return true, v256.steps
			end

			if v256.progress <= -t28.TOLERANCE then
				return false, v256.steps
			end
		end

		return false, v256.steps
	end
	t26.reel = function()
		local ReelSim = t26.mod("ReelSim")

		if ReelSim then
			if ReelSim.new and ReelSim.step then
				if ReelSim.replay and ReelSim.maxSteps then
					return ReelSim
				end
			end
		end

		t28.MOOD = t26.mood()

		return t28
	end
end

t26.remote = function(p93)
	local Remotes = ReplicatedStorage:FindFirstChild("Remotes")

	return Remotes and Remotes:FindFirstChild(p93) or nil
end

do
	t26.fire = function(p94, ...)
		local v262 = t26.remote(p94)

		if v262 and (v262:IsA("RemoteEvent") or v262:IsA("UnreliableRemoteEvent")) then
			return pcall(v262.FireServer, v262, ...)
		end

		return false
	end
end

do
	t26.invoke = function(p95, p96, ...)
		local v263 = t26.remote(p95)

		if not v263 or not v263:IsA("RemoteFunction") then
			return nil
		end

		local v264 = table.pack(...)
		local u265

		local function v266()
			u265 = table.pack(pcall(v263.InvokeServer, v263, table.unpack(v264, 1, v264.n)))
		end

		task.spawn(v266)

		local now = os.clock()

		while not u265 do
			if not (os.clock() - now < (p96 or 10)) then
				break
			end

			task.wait(0.05)
		end

		if u265 and u265[1] then
			return u265[2]
		end

		return nil
	end
end

t26.ok = function(p97)
	return type(p97) == "table" and p97.ok == true
end
t26.data = function(p98)
	if type(p98) == "table" then
		return type(p98.data) == "table" and p98.data or type(p98.args) == "table" and p98.args or nil
	end

	return nil
end
t26.why = function(p99)
	if type(p99) ~= "table" then
		return "No answer from the server"
	end

	local v268 = tostring(p99.key or p99.reason or "Refused")
	local Text = t26.mod("Text")

	if Text and Text.translate then
		local ok, result = pcall(Text.translate, v268, p99.args)

		if ok and type(result) == "string" and result ~= "" and result ~= v268 then
			return (result:gsub("<[^>]->", ""))
		end
	end

	return (v268:gsub("_", " "):lower():gsub("^%l", string.upper))
end

local t30

t30 = {
	owner = nil,
	at = 0,
	take = function(p100)
		if t30.owner then
			if t30.owner ~= p100 and os.clock() - t30.at < 45 then
				return false
			end
		end

		local now = os.clock()

		t30.owner = p100
		t30.at = now

		return true
	end,
	free = function(p101)
		if t30.owner == p101 then
			t30.owner = nil
		end
	end,
	busy = function(p102)
		return t30.owner ~= nil and t30.owner ~= p102 and os.clock() - t30.at < 45
	end
}

local t31

do
	local t32 = {
		at = -100,
		boxes = {},
		parts = {}
	}

	t32.refresh = function()
		if os.clock() - t32.at < 5 then
			return
		end

		t32.at = os.clock()

		local boxes = {}
		local OrchardOwners = t26.config("OrchardOwners")
		local Sites = OrchardOwners and type(OrchardOwners.Sites) == "table" and OrchardOwners.Sites or {}

		for _, Site in pairs(Sites) do
			local fence = type(Site) == "table" and Site.fence

			if type(fence) == "table" and tonumber(fence.minX) and tonumber(fence.maxX) and tonumber(fence.minZ) and tonumber(fence.maxZ) then
				table.insert(boxes, {
					fence.minX,
					fence.maxX,
					fence.minZ,
					fence.maxZ
				})
			end
		end

		if #boxes == 0 then
			boxes = {
				{
					52,
					392,
					867,
					1090
				},
				{
					52,
					392,
					630,
					865
				}
			}
		end

		t32.boxes = boxes

		local parts = {}

		for _, v in ipairs({
			"OrchardFence",
			"FenceWire"
		}) do
			for _, v2 in ipairs(CollectionService:GetTagged(v)) do
				if v2:IsA("BasePart") then
					table.insert(parts, v2)
				end
			end
		end

		t32.parts = parts
	end
	t32.inBox = function(p103, p104, p105)
		local v287 = p104 >= p103[1] and p104 <= p103[2] and p105 >= p103[3]

		return v287 and p105 <= p103[4]
	end
	t32.slab = function(p106, p107, p108, p109, p110, p111)
		local v288 = p107 - p106

		if math.abs(v288) < 1e-06 then
			if p106 < p108 or p109 < p106 then
				return nil
			end

			return p110, p111
		end

		local v289 = (p108 - p106) / v288
		local v290 = (p109 - p106) / v288

		if v290 < v289 then
			local v291 = v289

			v289 = v290
			v290 = v291
		end

		local v292 = math.max(p110, v289)
		local v293 = math.min(p111, v290)

		if v293 < v292 then
			return nil
		end

		return v292, v293
	end
	t32.crosses = function(p112, p113)
		t32.refresh()

		local v294 = math.max(p112.Y, p113.Y)
		local v295 = false

		for _, boxe in ipairs(t32.boxes) do
			local v298 = t32.inBox(boxe, p112.X, p112.Z)

			if v298 == t32.inBox(boxe, p113.X, p113.Z) then
				if not v298 then
					local v299, v300 = t32.slab(p112.X, p113.X, boxe[1], boxe[2], 0, 1)

					if v299 then
						local v301 = t32.slab(p112.Z, p113.Z, boxe[3], boxe[4], v299, v300)

						if v301 then
							v295 = true
						end
					end
				end
			else
				v295 = true
			end
		end

		for _, part in ipairs(t32.parts) do
			if part.Parent then
				local v305 = part.CFrame:PointToObjectSpace(p112)
				local v306 = part.CFrame:PointToObjectSpace(p113)
				local v307 = part.Size / 2
				local v308, v309 = t32.slab(v305.X, v306.X, -v307.X - 1.5, v307.X + 1.5, 0, 1)

				if v308 then
					v308, v309 = t32.slab(v305.Y, v306.Y, -v307.Y - 3, v307.Y + 12, v308, v309)
				end

				if v308 then
					local v310

					v308, v310 = t32.slab(v305.Z, v306.Z, -v307.Z - 1.5, v307.Z + 1.5, v308, v309)
				end

				if v308 then
					v295 = true
					v294 = math.max(v294, part.Position.Y + v307.Y)
				end
			end
		end

		return v295, v294
	end
	t31 = {
		hover = function(p114, p115, p116, p117)
			local Rotation = p115.CFrame.Rotation
			local v312 = p115.CFrame:ToObjectSpace(p114:GetPivot())
			local now = os.clock()

			while true do
				pcall(function()
					p114:PivotTo(CFrame.new(p116) * Rotation * v312)
					p115.AssemblyLinearVelocity = Vector3.zero
					p115.AssemblyAngularVelocity = Vector3.zero
				end)
				RunService.Heartbeat:Wait()

				if p117 <= os.clock() - now then
					break
				elseif not p114.Parent then
					break
				end
			end
		end
	}
	t31.safe = function(p118, p119, p120)
		if not p118 or not p119 or not p120 then
			return false
		end

		if p119.Anchored then
			p119.Anchored = false
		end

		local Position = p119.Position
		local Position2 = p120.Position
		local v316, v317 = t32.crosses(Position, Position2)

		if v316 then
			local v318 = math.max(v317 + 28, Position.Y + 4, Position2.Y + 4)

			t31.hover(p118, p119, Vector3.new(Position.X, v318, Position.Z), 0.35)
			t31.hover(p118, p119, Vector3.new(Position2.X, v318, Position2.Z), 0.35)
		end

		return (pcall(function()
			p118:PivotTo(p120)
			p119.AssemblyLinearVelocity = Vector3.zero
		end))
	end
end

t31.ground = function(p121)
	local raycastParams = RaycastParams.new()

	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.FilterDescendantsInstances = { LocalPlayer.Character }
	raycastParams.RespectCanCollide = true

	local hit = workspace:Raycast(p121 + Vector3.new(0, 4, 0), Vector3.new(0, -20, 0), raycastParams)

	return hit and hit.Position or nil
end

do
	t31.place = function(p122, p123)
		local v321 = v51()
		local v322 = v49()
		local v323 = v52()

		if not v321 or not v322 or not v323 or not (v323.Health > 0) then
			return false
		end

		local v324 = p122 + Vector3.new(0, v323.HipHeight + v322.Size.Y / 2 + 0.15, 0)
		local vector3 = p123 and v54(p123 - v324) or Vector3.zero
		local cFrame = vector3.Magnitude > 0.1 and CFrame.lookAt(v324, v324 + vector3.Unit) or CFrame.new(v324) * v322.CFrame.Rotation

		if v323.Sit then
			v323.Sit = false
			task.wait(0.1)
		end

		t31.safe(v321, v322, cFrame)

		local stats = t2.stats

		stats.teleports += 1

		return true
	end
end

t31.near = function(p124, p125)
	local v328 = v204(p124)

	if not v328 then
		return false
	end

	local v329 = v49()
	local v330 = p125 or 4

	if v329 and (v329.Position - v328).Magnitude <= v330 + 3 then
		return true
	end

	local vector3 = v329 and v54(v329.Position - v328) or Vector3.zero
	local t33 = {}

	if vector3.Magnitude > 0.1 then
		table.insert(t33, vector3.Unit)
	end

	for i = 0, 315, 45 do
		local v334 = math.rad(i)

		table.insert(t33, Vector3.new(math.cos(v334), 0, math.sin(v334)))
	end

	for _, v in ipairs(t33) do
		local v337 = t31.ground(v328 + v * v330)

		if v337 and math.abs(v337.Y - v328.Y) < 8 then
			return t31.place(v337, v328)
		end
	end

	return t31.place(t31.ground(v328) or v328, nil)
end

do
	t31.saveHere = function()
		local v338 = v49()

		return v338 and v338.CFrame or nil
	end
end

t31.back = function(p126)
	local v339 = v51()
	local v340 = v49()

	if p126 then
		if v339 and v340 then
			t31.safe(v339, v340, p126)

			local stats = t2.stats

			stats.teleports += 1
		end
	end
end

local t34 = {
	LIST = {
		{
			name = "Fish Buyer (Village)",
			npc = "NPC_fish_buyer",
			pos = Vector3.new(-20.65, 6.19, -28.55)
		},
		{
			name = "Fish Buyer (East Pier)",
			npc = "NPC_fish_buyer#2",
			pos = Vector3.new(397.35, 6.19, -23.55)
		},
		{
			name = "Garden Seed Shop",
			model = "GardenSeedShop",
			pos = Vector3.new(144, 10.3, 585.6)
		},
		{
			name = "Garden Buyer",
			model = "GardenBuyer",
			pos = Vector3.new(36.6, 7.2, 543.4)
		},
		{
			name = "Fuel Auntie (Village)",
			npc = "NPC_fuel_auntie",
			pos = Vector3.new(23.6, 6.19, -28.75)
		},
		{
			name = "Fuel Auntie (East Pier)",
			npc = "NPC_fuel_auntie#2",
			pos = Vector3.new(444, 6.19, -24.5)
		},
		{
			name = "Grocery Shop",
			npc = "NPC_shopkeeper",
			pos = Vector3.new(-42.8, 10.19, 540.6)
		},
		{
			name = "Electronics Shop",
			npc = "NPC_baowin",
			pos = Vector3.new(115.5, 10.49, 588.15)
		},
		{
			name = "Barber",
			npc = "NPC_barber",
			pos = Vector3.new(65.3, 10.49, 589.7)
		},
		{
			name = "Bike Mechanic",
			npc = "NPC_bike_mechanic",
			pos = Vector3.new(-322.8, 10.49, 505.3)
		},
		{
			name = "Boat Shop (Tow Driver)",
			npc = "NPC_tow_driver",
			pos = Vector3.new(-312.5, 6.19, 399.5)
		},
		{
			name = "Police Station",
			npc = "NPC_jail_officer",
			pos = Vector3.new(305, 20.19, 544.5)
		},
		{
			name = "Bang Tang",
			npc = "NPC_bangtang",
			pos = Vector3.new(-161, 10.19, 590.65)
		},
		{
			name = "Fish Market",
			path = {
				"Map",
				"Village",
				"FishMarket"
			},
			pos = Vector3.new(-24, 6.2, -30)
		},
		{
			name = "Durian Orchard",
			dyn = true,
			pos = Vector3.new(220, 7.2, 990)
		},
		{
			name = "Fruit Buyer",
			dyn = true,
			pos = Vector3.new(-670, 12, 1272)
		}
	},
	dyn = {}
}

t34.names = function()
	local t35 = { "My Raft" }

	for _, v in ipairs(t34.LIST) do
		table.insert(t35, v.name)
	end

	return t35
end
t34.find = function(p127)
	for _, v in ipairs(t34.LIST) do
		if v.name == p127 then
			return v
		end
	end

	return nil
end
t34.where = function(p128)
	if p128.dyn and t34.dyn[p128.name] then
		local ok, result = pcall(t34.dyn[p128.name])

		if ok and typeof(result) == "Vector3" then
			return result
		end
	end

	local v350, v351

	if p128.path then
		local workspace_ = workspace

		for _, v in ipairs(p128.path) do
			workspace_ = workspace_ and workspace_:FindFirstChild(v)
		end

		local v355 = workspace_ and v204(workspace_)

		if v355 and v355.Magnitude > 1 then
			return v355
		end

		if p128.npc then
			local RoleNPCs = workspace:FindFirstChild("RoleNPCs")
			local v357 = RoleNPCs and RoleNPCs:FindFirstChild(p128.npc)

			v350 = v357 and v204(v357)

			if v350 then
				return v350
			end
		end

		if p128.model then
			local Map = workspace:FindFirstChild("Map")
			local v359 = Map and Map:FindFirstChild(p128.model)
			local ProximityPrompt = v359 and v359:FindFirstChildWhichIsA("ProximityPrompt", true)

			v351 = ProximityPrompt and v204(ProximityPrompt.Parent)
			v351 = v351 or v359 and v204(v359)

			if v351 then
				return v351
			end
		end
	else
		if p128.npc then
			local RoleNPCs = workspace:FindFirstChild("RoleNPCs")
			local v362 = RoleNPCs and RoleNPCs:FindFirstChild(p128.npc)

			v350 = v362 and v204(v362)

			if v350 then
				return v350
			end
		end

		if p128.model then
			local Map = workspace:FindFirstChild("Map")
			local v364 = Map and Map:FindFirstChild(p128.model)
			local ProximityPrompt = v364 and v364:FindFirstChildWhichIsA("ProximityPrompt", true)

			v351 = ProximityPrompt and v204(ProximityPrompt.Parent)

			local ok = v351

			if not ok then
				v351 = v364
				ok = not v351
			end

			if ok then
				if v351 then
					return v351
				end
			else
				v351 = v204(v364)

				if v351 then
					return v351
				end
			end
		end
	end

	return p128.pos
end
t34.go = function(p129)
	if p129 ~= "My Raft" then
		local v367 = t34.find(p129)

		if v367 then
			return t31.near(t34.where(v367), 5)
		end

		return false, "Pick a place first."
	end

	local v368 = t19.plot()
	local v369 = v368

	if v369 then
		v369 = v204(v368:FindFirstChild("Raft") or v368)
	end

	if v369 then
		return t31.near(v369, 5)
	end

	return false, "Could not find your raft."
end
t34.buyer = function()
	local v370 = v49()
	local v371
	local huge = math.huge

	for _, v in ipairs({
		"Fish Buyer (Village)",
		"Fish Buyer (East Pier)"
	}) do
		local v375 = t34.where(t34.find(v))
		local Magnitude = v370 and (v370.Position - v375).Magnitude or 0

		if Magnitude < huge then
			v371 = v375
			huge = Magnitude
		end
	end

	return v371
end

local t36

do
	t36 = {
		note = "Idle",
		busy = false,
		events = {},
		last = nil,
		lastSold = os.clock(),
		spot = nil,
		early = 0.35,
		log = {},
		best = {
			rarestRank = -1
		},
		progressAt = os.clock(),
		rods = function()
			local t37 = {}

			for _, v in ipairs({
				v51(),
				LocalPlayer:FindFirstChildOfClass("Backpack")
			}) do
				if v then
					for _, child in ipairs(v:GetChildren()) do
						if child:IsA("Tool") and child:GetAttribute("RodLevel") then
							table.insert(t37, child)
						end
					end
				end
			end

			table.sort(t37, function(p130, p131)
				return v43(p130:GetAttribute("RodLevel")) > v43(p131:GetAttribute("RodLevel"))
			end)

			return t37
		end,
		rodLevel = function()
			local v383 = t36.rods()[1]

			return v383 and v43(v383:GetAttribute("RodLevel")) or 0
		end
	}
end

do
	t36.held = function()
		local v384 = v51()

		return v384 and v384:FindFirstChild("HeldFish") or nil
	end
end

t36.bucket = function()
	for _, v in ipairs({
		v51(),
		LocalPlayer:FindFirstChildOfClass("Backpack")
	}) do
		if v then
			for _, child in ipairs(v:GetChildren()) do
				if child:IsA("Tool") and child:GetAttribute("FishBucketItem") ~= nil then
					return child
				end
			end
		end
	end

	return nil
end
t36.bucketText = function()
	local v389 = v43(v42("BucketCap"), 0)

	if v389 <= 0 and not t36.bucket() then
		return "No bucket"
	end

	return v43(v42("BucketCount"), 0) .. " / " .. (v389 > 0 and v389 or 6)
end
t36.bucketFull = function()
	local v390 = v43(v42("BucketCap"), 0)

	if v390 <= 0 then
		return false
	end

	local v391 = v43(t3.sellAt, 100) / 100

	return v43(v42("BucketCount"), 0) >= math.max(1, math.floor(v390 * v391 + 0.0001))
end
t36.equip = function()
	local v392 = v51()
	local v393 = v52()
	local Tool = v392 and v392:FindFirstChildOfClass("Tool")

	if Tool then
		if Tool:GetAttribute("RodLevel") then
			return Tool
		end
	end

	local v395 = t36.rods()[1]

	if not v395 or not v393 then
		return nil
	end

	if v395.Parent ~= v392 then
		pcall(v393.EquipTool, v393, v395)
		task.wait(0.35)
	end

	return v395.Parent == v392 and v395 or nil
end
t36.blocker = function()
	local CastRules = t26.mod("CastRules")

	if not CastRules or not CastRules.why then
		return nil
	end

	local v397 = v51()
	local v398 = v49()
	local v399 = false

	if v398 and CastRules.nearHole then
		local ok, result = pcall(CastRules.nearHole, v398.Position)

		v399 = ok and result or false
	end

	local ok, result = pcall(CastRules.why, LocalPlayer, v397, nil, v399)

	if ok and result then
		return t26.why({
			key = result
		})
	end

	return nil
end

local function raftSpot()
	local v405 = t19.plot()
	local Raft = v405 and v405:FindFirstChild("Raft")
	local Collision = Raft and Raft:FindFirstChild("Collision")
	local Walk_Pier = Collision and Collision:FindFirstChild("Walk_Pier")
	local Markers = Raft and Raft:FindFirstChild("Markers")
	local BoatSpawn = Markers and Markers:FindFirstChild("BoatSpawn")

	if not Walk_Pier or not Walk_Pier:IsA("BasePart") then
		return nil
	end

	local v411

	if BoatSpawn and BoatSpawn:IsA("BasePart") then
		v411 = v54(BoatSpawn.Position - Walk_Pier.Position)
	end

	if not v411 or v411.Magnitude < 0.1 then
		v411 = v54(Walk_Pier.Position - Raft:GetBoundingBox().Position)
	end

	if v411.Magnitude < 0.1 then
		return nil
	end

	local Unit = v411.Unit

	return Walk_Pier.Position + Unit * math.max((math.abs(Unit.X) > math.abs(Unit.Z) and Walk_Pier.Size.X / 2 or Walk_Pier.Size.Z / 2) - 1, 0) + Vector3.new(0, Walk_Pier.Size.Y / 2, 0), Unit
end

t36.raftSpot = raftSpot
t36.target = function()
	if v31("raftFish") then
		local v413, v414 = t36.raftSpot()

		if v413 then
			return v413, v414, "raft"
		end

		if t36.spot then
			return t36.spot.Position, t36.spot.LookVector, "spot"
		end
	elseif t36.spot then
		return t36.spot.Position, t36.spot.LookVector, "spot"
	end

	return nil
end
t36.aim = function()
	local v415 = v49()
	local LookVector
	local _, v418 = t36.target()

	if v418 then
		LookVector = v418
	elseif v415 then
		LookVector = v415.CFrame.LookVector
	end

	local vector3 = LookVector and v54(LookVector) or Vector3.new(0, 0, -1)
	local Unit = vector3.Magnitude > 0.01 and vector3.Unit or Vector3.new(0, 0, -1)
	local CastRules = t26.mod("CastRules")

	if CastRules and CastRules.aimFor then
		local ok, result = pcall(CastRules.aimFor, LocalPlayer, v51(), Unit)

		if ok and typeof(result) == "Vector3" then
			return result
		end
	end

	return Unit
end
t36.plan = function(p132, p133)
	local STEP = p132.STEP
	local ACCEL = p132.ACCEL
	local DAMPING = p132.DAMPING
	local TOLERANCE = p132.TOLERANCE
	local v428 = p132.maxSteps(p133)
	local v429 = t26.mood()
	local v430 = p133.v2 and true or false
	local v431 = p132.new(p133)
	local t38 = {}
	local t39 = {}
	local t40 = {}
	local t41 = {}
	local t42 = {}

	for i = 1, v428 do
		p132.step(v431, false)

		if v430 then
			t38[i] = v431.shown
			t39[i] = v431.zs
			t40[i] = p133.gainPerSec * (v431.mood == "tired" and v429 and (v429.tired.GAIN or 1) or 1) * (v431.heavy and v429 and v429.heavy.GAIN or 1)
			t41[i] = p133.lossPerSec * (v431.mood == "burst" and v429 and (v429.burst.LOSS or 1) or 1)
			t42[i] = v431.broken == true
		else
			t38[i] = v431.fishPos
			t39[i] = p133.zoneSize
			t40[i] = p133.gainPerSec
			t41[i] = p133.lossPerSec
			t42[i] = false
		end

		if i % 900 == 0 then
			task.wait()
		end
	end

	if v430 and not v429 then
		return false
	end

	local v438 = math.max(3, math.ceil(v428 / (p132.MAX_TOGGLES - 20)))
	local v439 = p132.new(p133)
	local t43 = { {
		pos = v439.zonePos,
		vel = v439.zoneVel,
		prog = v439.progress,
		hold = false
	} }
	local n6 = 0
	local v442, huge

	while true do
		if not (#t43 > 0) then
			return false
		end

		local v444 = n6 * v438

		if v428 <= v444 then
			return false
		end

		local t44 = {}

		v442 = nil
		huge = math.huge

		local v446, v447, v448 = ipairs(t43)

		for _, v in v446, v447, v448 do
			for i = 0, 1 do
				local v452 = i == 1
				local pos = v.pos
				local vel = v.vel
				local prog = v.prog
				local v456 = false

				for i2 = 1, v438 do
					local v458 = v444 + i2

					if v428 < v458 then
						v456 = true

						break
					end

					local v459 = t39[v458]

					vel = (vel + (v452 and ACCEL or -ACCEL) * STEP) * DAMPING
					pos += vel * STEP

					if pos < 0 then
						pos = 0
						vel = 0
					elseif 1 - v459 < pos then
						pos = 1 - v459
						vel = 0
					end

					local v460 = t38[v458]

					prog += (v460 >= pos and v460 <= pos + v459 and t40[v458] or -t41[v458]) * STEP

					if t42[v458] or prog <= -TOLERANCE then
						v456 = true

						break
					elseif 1 - TOLERANCE <= prog then
						if v458 < huge then
							v442 = {
								parent = v,
								hold = v452
							}
							huge = v458
						end

						v456 = true

						break
					end
				end

				if not v456 then
					local v461 = math.min(v444 + v438, v428)

					table.insert(t44, {
						pos = pos,
						vel = vel,
						prog = prog,
						hold = v452,
						parent = v,
						score = prog - math.abs(pos + t39[v461] / 2 - t38[v461]) * 0.04
					})
				end
			end
		end

		if v442 then
			break
		end

		table.sort(t44, function(p134, p135)
			return p134.score > p135.score
		end)
		t43 = {}

		local t45 = {}
		local v463, v464, v465 = ipairs(t44)
		local v466 = geniter(v463, v464, v465)

		while true do
			local v467 = table.pack(v466())

			if not v467[1] then
				break
			end

			local v468 = v467[3]
			local v469 = math.floor(v468.pos * 300) .. ":" .. math.floor(v468.vel * 60) .. (v468.hold and "h" or "r")

			if t45[v469] then
				continue
			end

			t45[v469] = true
			table.insert(t43, v468)

			if #t43 >= 56 then
				break
			end
		end

		n6 += 1

		if n6 % 25 == 0 then
			task.wait()
		end
	end

	local t46 = {}
	local parent = v442

	while parent and parent.parent ~= nil do
		table.insert(t46, 1, parent.hold)
		parent = parent.parent
	end

	local t47 = {}
	local v473 = false
	local v474, v475, v476 = ipairs(t46)

	for k, v in v474, v475, v476 do
		if v ~= v473 then
			table.insert(t47, (k - 1) * v438)
			v473 = v
		end
	end

	return true, t47, huge
end
t36.solve = function(p136)
	local v479 = t26.reel()

	if v479 then
		if type(p136) == "table" and p136.zoneSize then
			local ok, result, result2, result3 = pcall(t36.plan, v479, p136)

			if ok and result then
				local v484, v485 = v479.replay(p136, result2, result3)

				if v484 then
					return true, result2, v485
				end
			end

			return false, {}, 1
		end
	end

	return false, {}, 1
end
t36.onEvent = function(p137, p138)
	if type(p138) ~= "table" then
		p138 = {}
	end

	if p137 == "Bite" or p137 == "Lost" or p137 == "Ended" then
		if p138.castId ~= nil then
			t36.events[p138.castId] = {
				kind = p137,
				data = p138,
				at = os.clock()
			}
		end
	elseif p137 == "Caught" and type(p138.fish) == "table" then
		t36.last = {
			fish = p138.fish,
			great = p138.great,
			at = os.clock()
		}
		t36.caught(p138.fish, p138.great)

		if type(p138.great) == "table" and p138.great.token ~= nil then
			if p138.fish.id ~= nil then
				local id = p138.fish.id
				local token = p138.great.token

				task.delay(0.8, function()
					for i = 1, 3 do
						local GreatCatchChoice = t26.invoke("GreatCatchChoice", 6, id, "Keep", token)

						if type(GreatCatchChoice) == "table" and GreatCatchChoice.key == "TOO_FAST" then
							task.wait(0.4)

							continue
						end

						break
					end
				end)
			end
		end
	end
end

do
	local s1 = "hook"

	local function v491()
		if t36.hooked then
			return true
		end

		local FishingEvent = t26.remote("FishingEvent")

		if not FishingEvent then
			return false
		end

		t36.hooked = true
		v34(FishingEvent.OnClientEvent, t36.onEvent)

		return true
	end

	t36[s1] = v491
end

t36.DATA = {
	Anchovy = "Common",
	AndamanButterflyfish = "Uncommon",
	AndamanDamsel = "Common",
	AndamanGrunt = "Rare",
	BananaPrawn = "Uncommon",
	Barracuda = "Uncommon",
	Barramundi = "Uncommon",
	BigfinReefSquid = "Rare",
	BlacktipShark = "Rare",
	Cobia = "Epic",
	CoralHind = "Rare",
	CoralTrout = "Rare",
	Croaker = "Common",
	EightbarGrouper = "Epic",
	FlatheadLobster = "Epic",
	GiantGrouper = "Legendary",
	GiantKingMackerel = "Epic",
	GiantTrevally = "Epic",
	Grouper = "Rare",
	Hairtail = "Uncommon",
	HardtailScad = "Common",
	HumpbackGrouper = "Epic",
	IndianSquid = "Common",
	Kawakawa = "Uncommon",
	KingMackerel = "Uncommon",
	LittleSquid = "Common",
	Mackerel = "Common",
	MangroveJack = "Uncommon",
	MantaRay = "Illegal",
	MitreSquid = "Rare",
	OrnateSpinyLobster = "Legendary",
	PeacockHind = "Uncommon",
	Pearlfish = "Rare",
	PharaohCuttlefish = "Uncommon",
	Pomfret = "Uncommon",
	Ponyfish = "Common",
	Pufferfish = "Illegal",
	RedSnapper = "Rare",
	Sailfish = "Legendary",
	Sawfish = "Illegal",
	SeaCatfish = "Common",
	Stingray = "Uncommon",
	Sweetlips = "Rare",
	Threadfin = "Rare",
	ThreadfinBream = "Common",
	TigerGrouper = "Epic",
	TigerPrawn = "Rare",
	Trevally = "Common",
	YellowstripeScad = "Common"
}
t36.species = function(p139)
	local cfgFish = t26.mods["cfg:Fish"] or nil
	local Species = cfgFish and cfgFish.Species

	Species = Species and cfgFish.Species[p139.species]

	if type(Species) == "table" then
		return Species
	end

	local v495 = t36.DATA[p139.species]

	if v495 then
		return {
			rarity = v495,
			illegal = v495 == "Illegal"
		}
	end

	return {}
end
t26.pretty = function(p140)
	local v496 = p140

	return (tostring(v496 or ""):gsub("_", " "):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2"):gsub("^%l", string.upper):gsub(" %l", string.upper))
end
t36.RARITIES = {
	"Common",
	"Uncommon",
	"Rare",
	"Epic",
	"Legendary"
}
t36.rarityOf = function(p141)
	return t36.species({
		species = p141
	}).rarity
end

do
	t36.speciesNames = function()
		local t48 = {}

		for i, rarity in ipairs(t36.RARITIES) do
			t48[rarity] = i
		end

		local t49 = {}

		for k, v in pairs(t36.DATA) do
			table.insert(t49, {
				id = k,
				name = t26.pretty(k),
				r = t48[v] or 9
			})
		end

		table.sort(t49, function(p142, p143)
			if p142.r == p143.r then
				return p142.name < p143.name
			end

			return p142.r < p143.r
		end)

		local t50 = {}

		t36.nameToId = {}

		for _, v in ipairs(t49) do
			table.insert(t50, v.name)
			t36.nameToId[v.name] = v.id
		end

		return t50
	end
end

do
	t36.keepSet = function()
		local t51 = {}

		if not t36.nameToId then
			t36.speciesNames()
		end

		local keepSpecies = t3.keepSpecies or {}

		for k in pairs(keepSpecies) do
			local v509 = t36.nameToId[k]

			if v509 then
				t51[v509] = true
			end
		end

		return t51
	end
end

t36.shouldRelease = function(p144, p145)
	if t36.species({
		species = p144
	}).illegal and v31("releaseIllegal") then
		return false
	end

	if p144 and t36.keepSet()[p144] then
		return false
	end

	local v510 = t36.rarityOf(p144)

	if v510 and t3.releaseRarities and t3.releaseRarities[v510] then
		return true
	end

	local v511 = v43(t3.releaseKg, 0)

	if v511 > 0 and p145 and p145 < v511 then
		return true
	end

	return false
end
t36.label = function(p146)
	local v512 = t36.species(p146)
	local nameEn = v512.nameEn or v512.name or v512.display
	local v514 = tostring(nameEn or p146.species or "Fish")
	local v515 = p146.mutation and p146.mutation ~= "Normal" and tostring(p146.mutation) .. " " or ""
	local v516 = tonumber(p146.weight or p146.kg or p146.mass)

	return v515 .. v514 .. (v516 and string.format(" (%.1f kg)", v516) or "")
end

do
	t36.rare = function(p147)
		local v517 = tostring(p147.rarity or t36.species(p147).rarity or "")

		return v517 == "Legendary" or v517 == "Epic", v517
	end
end

t36.caught = function(p148)
	local stats = t2.stats

	stats.caught += 1

	local v519 = ({
		Common = "common",
		Uncommon = "uncommon",
		Rare = "rarefish",
		Epic = "epic",
		Legendary = "legendary"
	})[tostring(t36.rarityOf(p148.species))]

	if v519 then
		local stats2 = t2.stats

		stats2[v519] += 1
	end

	if p148.mutation == "Gold" then
		local stats2 = t2.stats

		stats2.gold += 1
	elseif p148.mutation == "Rainbow" then
		local stats2 = t2.stats

		stats2.rainbow += 1
	end

	local v523 = t36.species(p148)

	if v523.illegal then
		if v31("releaseIllegal") and p148.id ~= nil then
			task.spawn(function()
				task.wait(0.6)

				local IllegalChoice = t26.invoke("IllegalChoice", 8, p148.id, "Release")

				if t26.ok(IllegalChoice) then
					local stats2 = t2.stats

					stats2.illegal += 1
				end
			end)
		end
	end

	t36.progressAt = os.clock()

	local heavyKg = tonumber(p148.weight or p148.kg or p148.weightKg or p148.mass)
	local v527 = tostring(p148.rarity or v523.rarity or "Unknown")

	table.insert(t36.log, 1, {
		label = t36.label(p148),
		rarity = v527,
		at = os.clock()
	})

	if #t36.log > 8 then
		table.remove(t36.log)
	end

	local rarestRank = (({
		Common = 1,
		Uncommon = 2,
		Rare = 3,
		Epic = 4,
		Legendary = 5,
		Illegal = 3
	})[v527] or 0) + ((p148.mutation == "Gold" or p148.mutation == "Rainbow") and 0.5 or 0)

	if not t36.best.rarest or t36.best.rarestRank < rarestRank then
		local best = t36.best

		t36.best.rarest = t36.label(p148) .. " (" .. v527 .. ")"
		best.rarestRank = rarestRank
	end

	if heavyKg and (not t36.best.heavyKg or t36.best.heavyKg < heavyKg) then
		local best = t36.best

		t36.best.heaviest = t36.label(p148)
		best.heavyKg = heavyKg
	end

	task.spawn(t16.catch, p148, v527, heavyKg)
end
t36.wait = function(p149, p150, p151)
	local now = os.clock()

	while t2.alive do
		if not (os.clock() - now < p151) then
			break
		end

		local v532 = t36.events[p149]

		if v532 and p150[v532.kind] then
			return v532
		end

		if not v31("autoFish") then
			return nil
		end

		task.wait(0.03)
	end

	return nil
end

do
	t36.release = function()
		local v533 = t36.held()

		if not v533 then
			return false
		end

		local v534 = v52()

		if v534 then
			if v534.SeatPart then
				t36.note = "Stand up to release fish"

				return false
			end
		end

		local attribute = v533:GetAttribute("HeldT0")

		if type(attribute) == "number" then
			local v536 = 1.15 - (workspace:GetServerTimeNow() - attribute)

			if v536 > 0 then
				task.wait(v536)
			end
		end

		local ReleaseRules = t26.mod("ReleaseRules")

		if ReleaseRules and type(ReleaseRules.nearWater) == "function" then
			local ok, result = pcall(ReleaseRules.nearWater, v51())

			if ok and result == false then
				t36.note = "Too far from the water to release"

				return false
			end
		end

		local ReleaseHeldFish = t26.invoke("ReleaseHeldFish", 6, "Info")
		local v541 = t26.data(ReleaseHeldFish)

		if not v541 or v541.id == nil or v541.card then
			return false
		end

		local v542 = tonumber(v541.hold)

		if not v542 and ReleaseRules and type(ReleaseRules.holdSeconds) == "function" then
			local ok, result = pcall(ReleaseRules.holdSeconds, v541)

			v542 = ok and tonumber(result) or nil
		end

		local v545 = math.max(0.2, v542 or 3)

		t36.note = "Releasing a fish"
		task.wait(v545 + 0.3)

		if not t36.held() then
			return false
		end

		local ReleaseHeldFish2 = t26.invoke("ReleaseHeldFish", 6, "Release", v541.id)

		task.wait(0.3)

		if t26.ok(ReleaseHeldFish2) or not t36.held() then
			local stats = t2.stats

			stats.released += 1

			return true
		end

		t36.note = "Release: " .. t26.why(ReleaseHeldFish2)

		return false
	end
end

t36.store = function()
	local v548 = t36.held()

	if not v548 then
		return true
	end

	local fish = t36.last and os.clock() - t36.last.at < 20 and t36.last.fish or nil
	local HeldFishSpecies = v42("HeldFishSpecies") or fish and fish.species
	local v551 = fish

	if v551 then
		v551 = tonumber(fish.weight or fish.kg or fish.weightKg)
	end

	v551 = v551 or nil

	if HeldFishSpecies then
		if t36.shouldRelease(HeldFishSpecies, v551) and t36.release() then
			t36.note = "Released a " .. t26.pretty(HeldFishSpecies)

			return true
		end
	end

	if v31("autoCage") and t21.toCage() then
		return true
	end

	if v31("autoBucket") and t36.bucket() and not (v548:GetAttribute("BucketOk") == false or t36.bucketFull()) then
		local v552 = v43(v42("BucketCount"), 0)
		local FishBucket = t26.invoke("FishBucket", 8, "Put")

		task.wait(0.4)

		if t26.ok(FishBucket) or v552 < v43(v42("BucketCount"), 0) or not t36.held() then
			local stats = t2.stats

			stats.bucketed += 1

			return true
		end
	end

	if v31("autoSell") and not v40("heldSellTry", 15) and t17.run(true) then
		return true
	end

	if v31("releaseUnstorable") then
		return t36.release()
	end

	return false
end
t36.cycle = function()
	local v555 = math.clamp(v43(t3.castPower, 100) / 100, 0.05, 1)
	local v556 = v43((t26.config("Fishing") or {}).CHARGE_TIME, 1.2)

	t36.note = "Casting"
	t26.fire("FishCharge", true)
	task.wait(v556 * v555 + 0.05)

	local CastLine = t26.invoke("CastLine", 10, v555, t36.aim())
	local v558 = t26.data(CastLine)

	if not t26.ok(CastLine) or not v558 or v558.castId == nil then
		t26.fire("FishCharge", false)
		t36.note = "Cast refused: " .. t26.why(CastLine)
		task.wait(1.5)

		return false
	end

	local castId = v558.castId

	t36.progressAt = os.clock()
	t36.note = "Waiting for a bite"

	local v560 = t36.wait(castId, {
		Bite = true,
		Lost = true,
		Ended = true
	}, math.clamp(v43(t3.biteTimeout, 60), 10, 120))

	if not v560 or v560.kind ~= "Bite" then
		if not v560 then
			pcall(t26.invoke, "CancelCast", 5)
		end

		t36.note = v560 and "Fish got away" or "No bite, casting again"

		return false
	end

	local v561 = v43(v560.data.window, 1.2)
	local v562 = v43(t3.hookDelay, 150)

	task.wait(v562 <= 0 and 0 or math.min(v562 / 1000 + math.random() * 0.08, math.max(v561 * 0.6, 0.05)))
	t36.note = "Hooking"

	local HookFish = t26.invoke("HookFish", 8, castId)
	local v564 = t26.data(HookFish)
	local params = v564 and v564.params

	if not t26.ok(HookFish) or type(params) ~= "table" then
		t36.note = "Missed the hook: " .. t26.why(HookFish)

		local stats = t2.stats

		stats.lost += 1

		return false
	end

	local now = os.clock()

	t36.note = "Reeling (perfect)"

	local v568, v569, v570 = t36.solve(params)
	local v571 = t26.reel()
	local early = v31("fastReel") and v568 and t36.early or 0
	local STEP = v571 and v571.STEP
	local v574 = math.max(v570 * (STEP or 0.016666666666666666) + 0.12 - early, 0.2)

	while os.clock() - now < v574 do
		local v575 = t36.events[castId]

		if v575 and (v575.kind == "Lost" or v575.kind == "Ended") then
			t36.note = "Fish got away"

			local stats = t2.stats

			stats.lost += 1

			return false
		end

		task.wait(0.05)
	end

	local caught = t2.stats.caught
	local MinigameResult = t26.invoke("MinigameResult", 10, castId, v568, v569, v570)

	if v568 and t26.ok(MinigameResult) then
		local stats = t2.stats

		stats.perfect += 1

		local now2 = os.clock()

		while t2.stats.caught == caught and os.clock() - now2 < 3 do
			task.wait(0.05)
		end

		t36.note = t36.last and "Caught " .. t36.label(t36.last.fish) or "Caught a fish"

		return true
	end

	local stats = t2.stats

	stats.lost += 1

	if v568 and early > 0 then
		t36.early = math.max(0, t36.early - 0.15)
		t36.note = "Fast Reel was too fast, slowing it down a little"

		return false
	end

	t36.note = v568 and "Reel refused: " .. t26.why(MinigameResult) or "Fish too strong for your rod (buy a better rod)"

	return false
end
t36.step = function()
	if t36.busy or not v31("autoFish") then
		return
	end

	if not t24.alive() or t24.blocked() then
		t36.note = "Waiting for your character"

		return
	end

	local paused = t20 and t20.hold()

	if paused then
		t36.note = "Paused: " .. paused

		return
	end

	if t30.busy("fish") then
		return
	end

	t36.hook()
	t36.busy = true

	local ok, result = pcall(function()
		if t36.held() then
			t36.note = "Storing your fish"

			if not t36.store() then
				t36.note = "Hands full: turn on bucket, selling or releasing"
				task.wait(2)
			end

			return
		end

		if v31("autoSell") and t36.bucketFull() then
			if not v40("autoSellTry", 15) then
				t17.run(true)

				return
			end
		end

		if v31("autoSell") and v31("sellTimer") then
			local v585 = os.clock() - t36.lastSold

			if v43(t3.sellEvery, 10) * 60 < v585 then
				t36.lastSold = os.clock()
				t17.run(true)

				return
			end
		end

		local v586 = v49()
		local v587, v588, v589 = t36.target()

		if v587 and v586 and v54(v586.Position - v587).Magnitude > 6 then
			if v589 == "raft" then
				t36.note = "Going to your raft (5x faster bites)"
				t31.place(v587, v587 + v588 * 10)
			else
				t36.note = "Going back to your fishing spot"
				t31.back(t36.spot)
			end

			task.wait(0.6)
		elseif v31("raftFish") and not v587 then
			t36.note = "Could not find your raft, fishing where you stand"
		end

		if #t36.rods() == 0 then
			t36.note = "You don't have a fishing rod"
			task.wait(2)

			return
		end

		if not t36.equip() then
			t36.note = "Equipping your rod"

			return
		end

		local v590 = t36.blocker()

		if v590 then
			t36.note = "Can't cast here: " .. v590
			task.wait(1.5)

			return
		end

		t30.take("fish")
		t36.cycle()
		t30.free("fish")
		task.wait(v43((t26.config("Fishing") or {}).CAST_COOLDOWN, 1) + 0.15)
	end)

	t30.free("fish")
	t36.busy = false

	if not ok then
		t36.note = "Error: " .. tostring(result):gsub("^.-:%d+: ", "")
	end
end

do
	t36.saveSpot = function()
		local v591 = v49()

		if not v591 then
			return false
		end

		local CurrentCamera = workspace.CurrentCamera and v54(workspace.CurrentCamera.CFrame.LookVector) or v54(v591.CFrame.LookVector)

		if CurrentCamera.Magnitude < 0.01 then
			CurrentCamera = v54(v591.CFrame.LookVector)
		end

		t36.spot = CFrame.lookAt(v591.Position, v591.Position + CurrentCamera.Unit)

		return true
	end
end

t36.statusText = function()
	local v593 = t36.held()
	local v595 = "Now: " .. t36.note
	local v596 = "Rod Level: " .. t36.rodLevel()
	local v597 = "Bucket: " .. t36.bucketText()
	local v598 = "In Hand: " .. (v593 and (v593:GetAttribute("Species") or v593:GetAttribute("SpeciesName") or v42("HeldFishSpecies") or "A fish") or "Nothing")
	local fishingSpot = v31("raftFish") and "My Raft (5x faster bites)" or t36.spot and "Saved" or "Not saved (fishes where you stand)"
	local v600 = "Caught: " .. t2.stats.caught .. "   Perfect Reels: " .. t2.stats.perfect .. "   Lost: " .. t2.stats.lost
	local t52 = {
		v595,
		v596,
		v597,
		v598,
		"Fishing Spot: " .. fishingSpot,
		v600
	}

	return table.concat(t52, "\n")
end
t36.logText = function()
	if #t36.log == 0 then
		return "No catches yet"
	end

	local t53 = {}

	for i, v in ipairs(t36.log) do
		table.insert(t53, i .. ". " .. v.label .. "  [" .. v.rarity .. "]")
	end

	return table.concat(t53, "\n")
end

do
	local function bestText()
		return "Rarest: " .. (t36.best.rarest or "None yet") .. "\nHeaviest: " .. (t36.best.heaviest and t36.best.heaviest or "None yet") .. "\nGold: " .. t2.stats.gold .. "   Rainbow: " .. t2.stats.rainbow
	end

	t36.bestText = bestText
end

do
	t17 = {
		note = "Idle",
		busy = false,
		quote = function()
			local FishFlow = t26.invoke("FishFlow", 10, "SellQuote")
			local v606 = t26.data(FishFlow)

			if not t26.ok(FishFlow) or not v606 or type(v606.sources) ~= "table" then
				return nil, t26.why(FishFlow)
			end

			local t54 = {}
			local t55 = {}
			local n7 = 0
			local n8 = 0
			local t56 = {}
			local v612 = t36.keepSet()
			local sellRarities = t3.sellRarities or {}
			local v614 = next(sellRarities) ~= nil

			for _, source in ipairs(v606.sources) do
				local ipairs_ = ipairs
				local items = type(source.items) == "table" and source.items or {}

				for _, item in ipairs_(items) do
					if item.refuse == nil then
						if source.kind ~= "crab" then
							if item.id ~= nil then
								local v621 = t36.rarityOf(item.species) or "Other"
								local v622 = false
								local v623

								if v31("keepMutated") and (item.mutation == "Gold" or item.mutation == "Rainbow") then
									v622 = true
								elseif item.species and v612[item.species] then
									v622 = true
								elseif v43(t3.keepKg, 0) > 0 then
									local v624 = v43(item.weightKg, 0)

									if v43(t3.keepKg, 0) <= v624 then
										v622 = true
									else
										if v614 and not sellRarities[v621] then
											v622 = true
										end

										if v622 then
											n8 += 1
										else
											table.insert(t54, item.id)
											n7 += v43(item.price, 0)
											v623 = t56[v621] or 0
											t56[v621] = v623 + v43(item.price, 0)
										end

										continue
									end
								elseif v614 and not sellRarities[v621] then
									v622 = true
								end

								if v622 then
									n8 += 1
								else
									table.insert(t54, item.id)
									n7 += v43(item.price, 0)
									v623 = t56[v621] or 0
									t56[v621] = v623 + v43(item.price, 0)
								end
							end
						elseif item.key ~= nil then
							if v31("keepCrabs") then
								n8 += 1
							else
								table.insert(t55, item.key)
								n7 += v43(item.price, 0)
								t56.Crabs = (t56.Crabs or 0) + v43(item.price, 0)
							end
						end
					end
				end
			end

			return {
				fish = t54,
				crabs = t55,
				total = n7,
				kept = n8,
				byRarity = t56
			}
		end
	}
end

do
	t17.run = function(p152)
		if t17.busy then
			return false
		end

		if not t30.take("sell") then
			return false
		end

		t17.busy = true

		local v625 = t31.saveHere()
		local ok, result = pcall(function()
			t17.note = "Going to the fish buyer"

			local v628 = t34.buyer()

			if not v628 then
				return false
			end

			t31.near(v628, 5)
			task.wait(0.6)

			local v629, v630 = t17.quote()

			if not v629 then
				t17.note = "Could not get a price: " .. tostring(v630)

				return false
			end

			if #v629.fish == 0 and #v629.crabs == 0 then
				t17.note = v629.kept > 0 and "Nothing to sell (keeping " .. v629.kept .. ")" or "Nothing to sell"

				return false
			end

			local v631 = t24.money()
			local FishFlow = t26.invoke("FishFlow", 12, "SellAll", v629.fish, v629.crabs)

			if not t26.ok(FishFlow) then
				t17.note = "Sale refused: " .. t26.why(FishFlow)

				return false
			end

			task.wait(0.5)

			local v633 = math.max(t24.money() - v631, 0)

			if v633 == 0 then
				v633 = v629.total
			end

			local stats = t2.stats

			stats.sold += 1

			local stats2 = t2.stats

			stats2.soldCash += v633
			t36.lastSold = os.clock()
			t2.stats.kept = v629.kept
			t17.note = "Sold " .. #v629.fish + #v629.crabs .. " for $" .. v208(v633) .. (v629.kept > 0 and "  (kept " .. v629.kept .. ")" or "")

			if v31("hookSell") then
				task.spawn(t16.send, "Fish Sold", "**" .. LocalPlayer.DisplayName .. "** sold " .. #v629.fish + #v629.crabs .. " catches for **$" .. v208(v633) .. "**\nMoney: $" .. v208(t24.money()), 2278750)
			end

			if v31("autoRod") then
				t18.rodHere()
			end

			return true
		end)

		if p152 ~= false then
			if v625 then
				task.wait(0.3)
				t31.back(v625)
			end
		end

		t17.busy = false
		t30.free("sell")

		if ok then
			return result == true
		end

		t17.note = "Error: " .. tostring(result):gsub("^.-:%d+: ", "")

		return false
	end
end

t18 = {
	note = "Idle",
	rodPrice = function(p153)
		local Rods = t26.config("Rods")

		if not Rods then
			return nil
		end

		local ok, result = pcall(function()
			return Rods.get and Rods.get(p153) or Rods.Levels and Rods.Levels[p153]
		end)

		if not ok or type(result) ~= "table" then
			return nil
		end

		local price = result.price or result.cost or result.Price or result.Cost

		return tonumber(price)
	end
}

do
	t18.rodHere = function()
		local v640 = t36.rodLevel()
		local ShopCatalog = t26.invoke("ShopCatalog", 8, "rod_shop", true)
		local v642 = t26.data(ShopCatalog)

		if t26.ok(ShopCatalog) and v642 and type(v642.items) == "table" then
			local t57

			for _, item in ipairs(v642.items) do
				local v646 = tonumber(tostring(item.id or ""):match("^rod_(%d+)$"))

				if v646 and v640 < v646 then
					if tostring(item.state or "buy") == "buy" and v43(item.price, math.huge) <= t24.money() and (not t57 or t57.lv < v646) then
						t57 = {
							lv = v646,
							id = item.id
						}
					end
				end
			end

			if not t57 then
				return false
			end

			local ShopBuy = t26.invoke("ShopBuy", 8, "rod_shop", t57.id)

			if t26.ok(ShopBuy) then
				local stats = t2.stats

				stats.rods += 1
				t18.note = "Bought a level " .. t57.lv .. " rod"
				v39("Shop", t18.note, "Success")
				task.spawn(t16.event, "hookUpgrade", "New Rod", "**" .. LocalPlayer.DisplayName .. "** bought a level " .. t57.lv .. " rod.", 3900150)
				task.wait(0.5)

				return true
			end
		end

		for i = 5, v640 + 1, -1 do
			local v650 = t18.rodPrice(i)

			if v650 and not (v650 <= t24.money()) then
				continue
			end

			for _, v in ipairs({
				"rod_shop",
				"fish_market"
			}) do
				local ShopBuy = t26.invoke("ShopBuy", 8, v, "rod_" .. i)

				if t26.ok(ShopBuy) then
					local stats = t2.stats

					stats.rods += 1
					t18.note = "Bought a level " .. i .. " rod"
					v39("Shop", t18.note, "Success")
					task.wait(0.5)

					return true
				end
			end
		end

		return false
	end
end

t18.buyRod = function()
	if t36.rodLevel() >= 5 then
		return false, "You already have the best rod."
	end

	if not t30.take("shop") then
		return false, "Busy with another trip, try again in a moment."
	end

	local v655 = t31.saveHere()
	local u656 = false

	pcall(function()
		t31.near(t34.buyer(), 5)
		task.wait(0.6)
		u656 = t18.rodHere()
	end)
	t31.back(v655)
	t30.free("shop")

	local v657 = u656
	local note = u656 and t18.note or "Could not buy a better rod (not enough money?)"

	return v657, note
end

do
	t18.raftStep = function()
		if v31("autoRaft") then
			if not v40("raftUp", 20) then
				local UpgradeRaft = t26.invoke("UpgradeRaft", 8)

				if t26.ok(UpgradeRaft) then
					local stats = t2.stats

					stats.upgrades += 1
					v39("Raft", "Raft upgraded!", "Success")
					task.spawn(t16.event, "hookUpgrade", "Raft Upgraded", "**" .. LocalPlayer.DisplayName .. "** upgraded their raft to level " .. tostring(v42("RaftLevel") or "?") .. ".", 3900150)
				end

				return
			end
		end
	end
end

do
	t18.rebirthState = function()
		local Rebirth = t26.invoke("Rebirth", 8, "State")

		return t26.ok(Rebirth) and t26.data(Rebirth) or nil
	end
end

t18.rebirth = function()
	local v662 = t18.rebirthState()

	if not v662 then
		return false, "Rebirth is not available right now."
	end

	if v662.enabled == false then
		return false, "Rebirth is switched off in this server."
	end

	local Rebirth = t26.invoke("Rebirth", 10, "Do", v662.n)

	if not t26.ok(Rebirth) then
		return false, t26.why(Rebirth)
	end

	local stats = t2.stats

	stats.rebirths += 1
	task.spawn(t16.event, "hookUpgrade", "Rebirth", "**" .. LocalPlayer.DisplayName .. "** rebirthed (" .. tostring(v42("Rebirths") or "?") .. " total).", 11032055)

	return true
end
t18.rebirthStep = function()
	if v31("autoRebirth") then
		if not v40("rebirth", 30) then
			local v665 = t18.rebirthState()

			if v665 and v665.ready == true and v665.enabled ~= false and t18.rebirth() then
				v39("Rebirth", "Rebirth done!", "Success")
			end

			return
		end
	end
end
t19 = {
	note = "Idle",
	busy = false,
	harvestedSinceSell = 0,
	PLANTS = {
		{
			id = "SpringOnion",
			name = "Spring Onion"
		},
		{
			id = "MorningGlory",
			name = "Morning Glory"
		},
		{
			id = "BirdChili",
			name = "Bird Chili"
		},
		{
			id = "HolyBasil",
			name = "Holy Basil"
		},
		{
			id = "Galangal",
			name = "Galangal"
		},
		{
			id = "Lemongrass",
			name = "Lemongrass"
		},
		{
			id = "ThaiEggplant",
			name = "Thai Eggplant"
		},
		{
			id = "Pennywort",
			name = "Pennywort"
		},
		{
			id = "Turmeric",
			name = "Turmeric"
		},
		{
			id = "PeaEggplant",
			name = "Pea Eggplant"
		},
		{
			id = "WildBetel",
			name = "Wild Betel"
		},
		{
			id = "VegFern",
			name = "Vegetable Fern"
		},
		{
			id = "Liang",
			name = "Liang"
		},
		{
			id = "KaffirLime",
			name = "Kaffir Lime"
		},
		{
			id = "Pahom",
			name = "Pahom"
		},
		{
			id = "TorchGinger",
			name = "Torch Ginger"
		},
		{
			id = "Peppercorn",
			name = "Peppercorn"
		}
	}
}

do
	t19.names = function()
		local t58 = {}

		for _, plant in ipairs(t19.PLANTS) do
			table.insert(t58, plant.name)
		end

		return t58
	end
end

t19.idOf = function(p154)
	for _, plant in ipairs(t19.PLANTS) do
		if plant.name == p154 then
			return plant.id
		end
	end

	return nil
end

do
	t19.plot = function()
		local Map = workspace:FindFirstChild("Map")
		local Plots = Map and Map:FindFirstChild("Plots")

		if not Plots then
			return nil
		end

		local PlotIndex = v42("PlotIndex")

		if PlotIndex then
			local v674 = Plots:FindFirstChild(string.format("Plot_%02d", v43(PlotIndex))) or Plots:FindFirstChild("Plot_" .. tostring(PlotIndex))

			if v674 then
				return v674
			end
		end

		for _, child in ipairs(Plots:GetChildren()) do
			local Garden = child:FindFirstChild("Garden", true)

			if Garden and Garden:GetAttribute("OwnerUserId") == LocalPlayer.UserId then
				return child
			end

			local Anchor = child:FindFirstChild("Anchor")

			if Anchor and Anchor:GetAttribute("OwnerUserId") == LocalPlayer.UserId then
				return child
			end
		end

		return nil
	end
end

t19.model = function()
	local v679 = t19.plot()
	local Raft = v679 and v679:FindFirstChild("Raft")
	local Garden = Raft and Raft:FindFirstChild("Garden") or v679 and v679:FindFirstChild("Garden", true)

	if Garden and (Garden:GetAttribute("OwnerUserId") == nil or Garden:GetAttribute("OwnerUserId") == LocalPlayer.UserId) then
		return Garden
	end

	return nil
end
t19.spots = function()
	local v682 = t19.model()
	local Spots = v682 and v682:FindFirstChild("Spots")
	local t59 = {}

	if not Spots then
		return t59
	end

	for _, child in ipairs(Spots:GetChildren()) do
		local v687 = tonumber(tostring(child.Name):match("(%d+)$"))

		if v687 and child:IsA("BasePart") then
			table.insert(t59, {
				index = v687,
				part = child,
				stage = child:GetAttribute("Stage"),
				plant = child:GetAttribute("PlantId")
			})
		end
	end

	table.sort(t59, function(p155, p156)
		return p155.index < p156.index
	end)

	return t59
end

do
	t19.counts = function()
		local n9 = 0
		local n10 = 0
		local n11 = 0
		local n12 = 0

		for _, v in ipairs(t19.spots()) do
			if v.stage ~= nil then
				if v.stage ~= "" then
					if v.stage == "Stage3" then
						n9 += 1
					elseif v.stage == "Old" then
						n10 += 1
					else
						n12 += 1
					end

					continue
				end
			end

			n11 += 1
		end

		return n9, n10, n11, n12
	end
end

t19.data = function()
	local GardenAction = t26.invoke("GardenAction", 8, "Get")

	return t26.ok(GardenAction) and t26.data(GardenAction) or nil
end
t19.seedCount = function(p157, p158)
	local seeds = p157 and p157.seeds

	return type(seeds) == "table" and v43(seeds[p158], 0) or 0
end
t19.statusText = function()
	if not t19.model() then
		return "Now: " .. t19.note .. "\nGarden: Not found (unlock the raft garden first)"
	end

	local readyToHarvest, withered, emptySpots, growing = t19.counts()

	return table.concat({
		"Now: " .. t19.note,
		"Ready To Harvest: " .. readyToHarvest,
		"Growing: " .. growing,
		"Empty Spots: " .. emptySpots,
		"Withered: " .. withered,
		"Harvested: " .. t2.stats.harvested .. "   Planted: " .. t2.stats.planted
	}, "\n")
end

do
	t19.at = function(p159)
		local v700 = v49()

		if v700 then
			if (v700.Position - p159.Position).Magnitude <= 9 then
				return true
			end
		end

		t31.near(p159.Position, 3)
		task.wait(0.25)

		return true
	end
end

do
	t19.buySeeds = function(p160, p161)
		local v701 = t31.saveHere()

		t19.note = "Buying seeds"
		t31.near(t34.where(t34.find("Garden Seed Shop")), 5)
		task.wait(0.6)

		local GardenAction = t26.invoke("GardenAction", 10, "Buy", p160, p161)
		local v703 = t26.ok(GardenAction)

		if v703 then
			local stats = t2.stats

			stats.seeds += p161
		else
			t19.note = "Could not buy seeds: " .. t26.why(GardenAction)
		end

		t31.back(v701)

		return v703
	end
end

t19.sellVeg = function()
	local v705 = t31.saveHere()

	t19.note = "Selling vegetables"
	t31.near(t34.where(t34.find("Garden Buyer")), 5)
	task.wait(0.6)

	local v706 = t24.money()
	local GardenAction = t26.invoke("GardenAction", 10, "SellAll")
	local v708 = t26.ok(GardenAction)

	task.wait(0.4)

	if v708 then
		local stats = t2.stats

		stats.veggies += 1

		local stats2 = t2.stats

		stats2.earned += math.max(t24.money() - v706, 0)
		t19.harvestedSinceSell = 0
		t19.note = "Sold vegetables for $" .. v208(math.max(t24.money() - v706, 0))
		t31.back(v705)
	else
		t19.note = "Could not sell: " .. t26.why(GardenAction)
		t31.back(v705)
	end

	return v708
end
t19.step = function()
	if t19.busy then
		return
	end

	if not v31("autoHarvest") then
		if not (v31("autoPlant") or v31("autoUproot") or v31("autoVeg")) then
			return
		end
	end

	if not t24.alive() or t24.blocked() then
		return
	end

	local paused = t20 and t20.hold()

	if paused then
		t19.note = "Paused: " .. paused

		return
	end

	if not t19.model() then
		t19.note = "No garden found on your raft"

		return
	end

	local t60 = {}
	local plantSeed = t3.plantSeed and t19.idOf(t3.plantSeed)

	for _, v in ipairs(t19.spots()) do
		if v.stage == "Stage3" and v31("autoHarvest") then
			table.insert(t60, {
				s = v,
				act = "Harvest"
			})
		elseif v.stage == "Old" and v31("autoUproot") then
			table.insert(t60, {
				s = v,
				act = "Uproot"
			})
		elseif (v.stage == nil or v.stage == "") and v31("autoPlant") and plantSeed then
			table.insert(t60, {
				s = v,
				act = "Plant"
			})
		end
	end

	local v716 = v31("autoVeg") and t19.harvestedSinceSell > 0 and not v40("vegSell", 45)

	if not (#t60 ~= 0 or v716) then
		if t19.note:sub(1, 4) ~= "Sold" then
			if t19.note:sub(1, 5) ~= "Could" then
				t19.note = "Waiting for plants to grow"
			end
		end

		return
	end

	if t36.busy and not t36.held() then
		local now = os.clock()

		while t36.busy and os.clock() - now < 30 do
			task.wait(0.2)
		end
	end

	if not t30.take("garden") then
		return
	end

	t19.busy = true

	local v718 = t31.saveHere()
	local ok, result = pcall(function()
		local v721

		for _, v in ipairs(t60) do
			if not t2.alive then
				return
			end

			if v.act == "Plant" then
				v721 = v721 or t19.data()

				if t19.seedCount(v721, plantSeed) <= 0 then
					if v31("autoSeeds") and not v40("seedBuy", 20) then
						t19.buySeeds(plantSeed, math.max(1, v43(t3.seedAmount, 10)))
						v721 = t19.data()
					end

					if t19.seedCount(v721, plantSeed) <= 0 then
						t19.note = "Out of " .. tostring(t3.plantSeed) .. " seeds"

						continue
					end
				end
			end

			t19.at(v.s.part)
			t19.note = (v.act == "Plant" and "Planting" or v.act == "Harvest" and "Harvesting" or "Clearing") .. " spot " .. v.s.index

			local GardenAction

			if v.act == "Plant" then
				GardenAction = t26.invoke("GardenAction", 8, "Plant", v.s.index, plantSeed)

				if t26.ok(GardenAction) then
					local stats = t2.stats

					stats.planted += 1

					if v721 and type(v721.seeds) == "table" then
						v721.seeds[plantSeed] = v43(v721.seeds[plantSeed], 1) - 1
					end
				end
			elseif v.act == "Harvest" then
				GardenAction = t26.invoke("GardenAction", 8, "Harvest", v.s.index)

				if t26.ok(GardenAction) then
					local stats = t2.stats

					stats.harvested += 1
					t19.harvestedSinceSell += 1
				elseif v31("autoUproot") then
					GardenAction = t26.invoke("GardenAction", 8, "Uproot", v.s.index)

					if t26.ok(GardenAction) then
						local stats = t2.stats

						stats.uprooted += 1
					end
				end
			else
				GardenAction = t26.invoke("GardenAction", 8, "Uproot", v.s.index)

				if t26.ok(GardenAction) then
					local stats = t2.stats

					stats.uprooted += 1
				end
			end

			if not t26.ok(GardenAction) then
				t19.note = v.act .. " failed: " .. t26.why(GardenAction)
			end

			task.wait(0.25)
		end

		if v31("autoVeg") and t19.harvestedSinceSell > 0 then
			t19.sellVeg()
		end

		t19.note = "Garden done"
	end)

	t31.back(v718)
	t19.busy = false
	t30.free("garden")

	if not ok then
		t19.note = "Error: " .. tostring(result):gsub("^.-:%d+: ", "")
	end
end
t19.harvestNow = function()
	local t61 = {
		t3.autoHarvest,
		t3.autoPlant,
		t3.autoUproot,
		t3.autoVeg
	}

	t3.autoHarvest = true
	t3.autoPlant = false
	t3.autoUproot = false
	t3.autoVeg = false
	pcall(t19.step)

	local v730 = t61[2]
	local v731 = t61[3]
	local v732 = t61[4]

	t3.autoHarvest = t61[1]
	t3.autoPlant = v730
	t3.autoUproot = v731
	t3.autoVeg = v732
end

local t62 = {
	note = "Idle"
}

t62.daily = function(p162)
	local n13 = 0

	for _, v in ipairs({
		"Claim",
		"ClaimPlay",
		"GroupClaim"
	}) do
		local DailyAction = t26.invoke("DailyAction", 8, v)

		if t26.ok(DailyAction) then
			n13 += 1
		end

		task.wait(0.2)
	end

	local stats = t2.stats

	stats.claims += n13

	if n13 > 0 then
		t62.note = "Claimed " .. n13 .. " daily reward" .. (n13 == 1 and "" or "s")

		if p162 then
			v39("Rewards", t62.note, "Success")
		end
	elseif p162 then
		v39("Rewards", "Nothing to claim right now.", "Info")
	end

	return n13
end
t62.quests = function(p163)
	local QuestAction = t26.invoke("QuestAction", 8, "Get")
	local v740 = t26.data(QuestAction)
	local n14 = 0

	if v740 then
		local ipairs_ = ipairs
		local list = type(v740.list) == "table" and v740.list or {}

		for k, v in ipairs_(list) do
			if type(v) == "table" and v.done and not v.claimed then
				if t26.ok(t26.invoke("QuestAction", 8, "Claim", k)) then
					n14 += 1
				end

				task.wait(0.2)
			end
		end

		local bonus = v740.bonus

		if type(bonus) == "table" and bonus.ready and not bonus.claimed and t26.ok(t26.invoke("QuestAction", 8, "Claim", "bonus")) then
			n14 += 1
		end

		local week = v740.week

		if type(week) == "table" and (week.ready or week.done) then
			if not week.claimed and t26.ok(t26.invoke("QuestAction", 8, "Claim", "week")) then
				n14 += 1
			end
		end
	end

	local stats = t2.stats

	stats.quests += n14

	if n14 > 0 then
		t62.note = "Claimed " .. n14 .. " quest reward" .. (n14 == 1 and "" or "s")
	end

	if p163 then
		v39("Quests", n14 > 0 and t62.note or "No finished quests to claim.", n14 > 0 and "Success" or "Info")
	end

	return n14
end
t62.book = function(p164)
	local FishBookAction = t26.invoke("FishBookAction", 8, "Get")
	local v750 = t26.data(FishBookAction)
	local n15 = 0
	local FishBookRules = t26.mod("FishBookRules")

	if v750 and FishBookRules and FishBookRules.readyToClaim then
		local ok, result = pcall(FishBookRules.readyToClaim, v750)

		if ok then
			if type(result) == "table" then
				for k in pairs(result) do
					if t26.ok(t26.invoke("FishBookAction", 8, "Claim", k)) then
						n15 += 1
					end

					task.wait(0.2)
				end
			end
		end
	end

	local stats = t2.stats

	stats.claims += n15

	if n15 > 0 then
		local v757 = n15 == 1 and ""

		t62.note = "Claimed " .. n15 .. " fish book reward" .. (v757 or "s")
	end

	if p164 then
		local v758 = v39
		local s2 = "Fish Book"
		local note = n15 > 0 and t62.note or "No fish book rewards ready."

		v758(s2, note, n15 > 0 and "Success" or "Info")
	end

	return n15
end
t17.step = function()
	if not v31("autoFish") then
		if not t17.busy and v31("autoSell") then
			if not t24.alive() or t24.blocked() or t20 and t20.hold() then
				return
			end

			if not t36.bucketFull() or v40("autoSellTry", 15) then
				if v31("sellTimer") then
					local v761 = os.clock() - t36.lastSold

					if v43(t3.sellEvery, 10) * 60 < v761 then
						t36.lastSold = os.clock()
						t17.run(true)
					end
				end
			else
				t17.run(true)
			end

			return
		end
	end
end
t17.preview = function()
	if not t30.take("quote") then
		return false, "Busy with another trip, try again in a moment."
	end

	local v762 = t31.saveHere()
	local u763
	local u764

	pcall(function()
		t31.near(t34.buyer(), 5)
		task.wait(0.6)

		local v765, v766 = t17.quote()

		u763 = v765
		u764 = v766
	end)
	t31.back(v762)
	t30.free("quote")

	if not u763 then
		local v767 = false
		local tostring_ = tostring
		local v769 = u764 or "Could not get a price."

		return v767, tostring_(v769)
	end

	local t63 = {}

	for _, v in ipairs({
		"Common",
		"Uncommon",
		"Rare",
		"Epic",
		"Legendary",
		"Crabs",
		"Other"
	}) do
		if u763.byRarity[v] then
			table.insert(t63, v .. " $" .. v208(u763.byRarity[v]))
		end
	end

	local v773 = true
	local v774 = #u763.fish + #u763.crabs
	local v775 = v208(u763.total)
	local v776 = u763.kept > 0 and ", keeping " .. u763.kept or ""
	local v777 = #t63 > 0 and "\n" .. table.concat(t63, ", ") or ""

	return v773, v774 .. " to sell, worth $" .. v775 .. v776 .. v777
end

local t64

t64 = {
	note = "Idle",
	busy = false,
	untilAt = 0,
	BUFFS = {
		bite = "Faster Bites",
		reel = "Easier Reeling",
		run = "Faster Running",
		squidSteady = "Steadier Squid",
		squidBite = "Faster Squid Bites"
	},
	DATA = {
		{
			"cha_chak",
			"cha_chak",
			"bite",
			25,
			3
		},
		{
			"cha_khiao",
			"cha_chak",
			"bite",
			35,
			3
		},
		{
			"kaeng_som",
			"krua_nasuan",
			"bite",
			60,
			5
		},
		{
			"mankai_tom",
			"khao_mankai",
			"bite",
			55,
			5
		},
		{
			"larb_kai",
			"tam_nasuan",
			"bite",
			60,
			5
		},
		{
			"khaomok_kai",
			"khao_mankai",
			"bite",
			65,
			5
		},
		{
			"kai_yang",
			"tam_nasuan",
			"bite",
			70,
			5
		},
		{
			"sato_kung",
			"krua_nasuan",
			"bite",
			90,
			6
		},
		{
			"cocoa_yen",
			"cha_chak",
			"reel",
			30,
			3
		},
		{
			"tam_pu",
			"tam_nasuan",
			"reel",
			50,
			4
		},
		{
			"mankai_ruam",
			"khao_mankai",
			"reel",
			65,
			6
		},
		{
			"khaopad_pu",
			"krua_nasuan",
			"reel",
			80,
			5
		},
		{
			"sup_kai",
			"khao_mankai",
			"run",
			15,
			2
		},
		{
			"nom_sot",
			"cha_chak",
			"run",
			20,
			3
		},
		{
			"cha_yen",
			"cha_chak",
			"run",
			30,
			3
		},
		{
			"khai_jiao",
			"krua_nasuan",
			"run",
			35,
			3
		},
		{
			"som_tam",
			"tam_nasuan",
			"run",
			45,
			4
		},
		{
			"sup_nomai",
			"tam_nasuan",
			"run",
			45,
			4
		},
		{
			"nam_oi",
			"nam_oi",
			"run",
			50,
			3
		},
		{
			"kaprao_kai",
			"krua_nasuan",
			"run",
			55,
			5
		},
		{
			"mankai_tod",
			"khao_mankai",
			"run",
			55,
			5
		}
	},
	SHOPS = {
		cha_chak = {
			model = "ตลาดนัด",
			point = "SellPoint_N1",
			pos = Vector3.new(81, 10, 505.9)
		},
		tam_nasuan = {
			model = "ร้านส้มตำ",
			point = "OrderPoint",
			pos = Vector3.new(42, 7.2, 571.2)
		},
		krua_nasuan = {
			model = "ร้านตามสั่ง",
			point = "OrderPoint",
			pos = Vector3.new(36.6, 7.2, 543.4)
		},
		khao_mankai = {
			model = "ตลาดนัด",
			point = "SellPoint_S1",
			pos = Vector3.new(81, 10, 531.1)
		},
		nam_oi = {
			model = "ร้านน้ำอ้อย",
			point = "OrderPoint",
			pos = Vector3.new(-159, 10, 593.6)
		}
	},
	menu = function()
		local t65 = {}

		t64.byLabel = {}

		for _, v in ipairs(t64.DATA) do
			local v782 = t26.pretty(v[1]) .. " - " .. (t64.BUFFS[v[3]] or t26.pretty(v[3])) .. " ($" .. v[4] .. ", " .. v[5] .. " min)"

			table.insert(t65, v782)
			t64.byLabel[v782] = {
				id = v[1],
				shop = v[2],
				d = {
					buff = v[3],
					price = v[4],
					minutes = v[5]
				}
			}
		end

		return t65
	end
}

do
	t64.shopPos = function(p165)
		local v783 = t64.SHOPS[p165]

		if not v783 then
			return nil
		end

		local v784 = workspace:FindFirstChild(v783.model)
		local v785 = v784 and v784:FindFirstChild(v783.point, true)

		return v785 and v204(v785) or v783.pos
	end
end

t64.heldDish = function()
	for _, v in ipairs({
		v51(),
		LocalPlayer:FindFirstChildOfClass("Backpack")
	}) do
		if v then
			for _, child in ipairs(v:GetChildren()) do
				if child:IsA("Tool") and type(child:GetAttribute("FoodItem")) == "string" then
					return child
				end
			end
		end
	end

	return nil
end
t64.eatHeld = function()
	local v790 = t64.heldDish()
	local v791 = v52()

	if v790 then
		if v791 then
			if v790.Parent ~= v51() then
				pcall(v791.EquipTool, v791, v790)
				task.wait(0.4)
			end

			local FoodEat = t26.invoke("FoodEat", 8, nil)

			if not t26.ok(FoodEat) then
				t64.note = "Could not eat: " .. t26.why(FoodEat)

				return false
			end

			local now = os.clock()

			task.wait(0.5)

			while v42("FoodEating") ~= nil and os.clock() - now < 25 do
				task.wait(0.3)
			end

			return true
		end
	end

	return false
end
t64.buyAndEat = function(p166)
	local byLabel = t64.byLabel and t64.byLabel[p166]

	if not byLabel then
		t64.menu()
		byLabel = t64.byLabel[p166]
	end

	if not byLabel then
		return false, "Pick a food first."
	end

	if t24.money() < v43(byLabel.d.price) then
		return false, "Not enough money for " .. t26.pretty(byLabel.id) .. "."
	end

	if not t30.take("food") then
		return false, "Busy with another trip, try again in a moment."
	end

	t64.busy = true

	local v795 = t31.saveHere()
	local u796 = false
	local s3

	pcall(function()
		if not t64.heldDish() then
			local v798 = t64.shopPos(byLabel.shop)

			if not v798 then
				s3 = "Could not find the food stall."

				return
			end

			t64.note = "Ordering " .. t26.pretty(byLabel.id)
			t31.near(v798, 4)
			task.wait(0.6)

			local FoodOrder = t26.invoke("FoodOrder", 10, byLabel.shop, byLabel.id)

			if not t26.ok(FoodOrder) then
				s3 = "Order refused: " .. t26.why(FoodOrder)

				return
			end

			local now = os.clock()

			while not t64.heldDish() and os.clock() - now < 5 do
				task.wait(0.2)
			end
		end

		t64.note = "Eating"
		u796 = t64.eatHeld()

		if u796 then
			local stats = t2.stats

			stats.meals += 1
			t64.untilAt = os.clock() + v43(byLabel.d.minutes, 3) * 60 - 5
			t64.note = "Ate " .. t26.pretty(byLabel.id) .. " (" .. (t64.BUFFS[byLabel.d.buff] or "buff") .. ")"
		end
	end)
	t31.back(v795)
	t64.busy = false
	t30.free("food")

	if u796 then
		task.defer(t36.equip)
	end

	local v802 = u796
	local note = s3 or t64.note

	return v802, note
end
t64.step = function()
	if not v31("autoFood") or t64.busy or os.clock() < t64.untilAt then
		return
	end

	if t3.foodDish and t24.alive() and not (t24.blocked() or v42("FoodEating") ~= nil) then
		if not t20 or not t20.hold() then
			if v40("foodTry", 30) then
				return
			end

			if t36.busy then
				local now = os.clock()

				while t36.busy and os.clock() - now < 30 do
					task.wait(0.2)
				end
			end

			t64.buyAndEat(t3.foodDish)

			return
		end
	end
end

do
	local t66 = {
		note = "Idle",
		count = function(p167)
			if type(p167) == "number" then
				return p167
			end

			if type(p167) ~= "table" then
				return 0
			end

			local n16 = 0

			for _, v in pairs(p167) do
				local v809 = type(v) == "number" and v

				if not v809 then
					v809 = type(v) == "table"

					if v809 then
						v809 = v43(v.n or v.count or v.qty, 1)
					end

					v809 = v809 or 1
				end

				n16 += v809
			end

			return n16
		end,
		running = function(p168)
			if p168 ~= nil then
				if p168 ~= false then
					if type(p168) == "number" then
						return p168 > os.time() or p168 > workspace:GetServerTimeNow()
					end

					if type(p168) == "table" then
						local v810 = tonumber(p168.ends or p168.endsAt or p168.untilAt or p168["until"] or p168.e)

						if v810 then
							return v810 > workspace:GetServerTimeNow()
						end

						local v811 = tonumber(p168.left or p168.secs or p168.seconds)

						if v811 then
							return v811 > 0
						end
					end

					return true
				end
			end

			return false
		end
	}

	t66.step = function()
		if not v31("autoSeaCards") and not v31("autoLandCards") or v40("cardTry", 30) then
			return
		end

		local BoostCardAction = t26.invoke("BoostCardAction", 8, "Get")
		local v813 = t26.data(BoostCardAction)

		if not v813 then
			return
		end

		local bag = type(v813.bag) == "table" and v813.bag or {}
		local run = type(v813.run) == "table" and v813.run or {}

		for _, v in ipairs({
			"sea",
			"land"
		}) do
			if v31(v == "sea" and "autoSeaCards" or "autoLandCards") and t66.count(bag[v]) > 0 and not t66.running(run[v]) then
				local BoostCardAction2 = t26.invoke("BoostCardAction", 8, "Use", v, HttpService:GenerateGUID(false))

				if t26.ok(BoostCardAction2) then
					local stats = t2.stats

					stats.cards += 1
					t66.note = "Used a " .. v .. " money card"
					v39("Boost Cards", t66.note, "Success")
				end
			end
		end
	end
	t18.SHOPS = {
		{
			name = "Fish Market (Rods)",
			id = "rod_shop",
			place = "Fish Buyer (Village)"
		},
		{
			name = "Boat Shop",
			id = "boat_shop",
			place = "Boat Shop (Tow Driver)"
		},
		{
			name = "Bike Shop",
			id = "bike_shop",
			place = "Bike Mechanic"
		},
		{
			name = "Grocery",
			id = "grocery",
			place = "Grocery Shop"
		},
		{
			name = "Electronics",
			id = "electronics_shop",
			place = "Electronics Shop"
		}
	}
	t18.names = function()
		local t67 = {}

		for _, shop in ipairs(t18.SHOPS) do
			table.insert(t67, shop.name)
		end

		return t67
	end
	t18.find = function(p169)
		for _, shop in ipairs(t18.SHOPS) do
			if shop.name == p169 then
				return shop
			end
		end

		return nil
	end

	local function itemName(p170)
		local displayName = p170.displayName or p170.name

		if not (type(displayName) ~= "string" or displayName == "" or displayName:find("[\128-\255]")) then
			return displayName
		end

		local Text = t26.mod("Text")

		if Text and Text.translate then
			if p170.nameKey then
				local ok, result = pcall(Text.translate, p170.nameKey)

				if ok and not (type(result) ~= "string" or result == p170.nameKey or result:find("[\128-\255]")) then
					return (result:gsub("%s*%b()", ""))
				end
			end
		end

		return t26.pretty(p170.id)
	end

	t18.itemName = itemName
	t18.catalog = function(p171)
		local v830 = t18.find(p171)

		if not v830 then
			return nil, "Pick a shop first."
		end

		local ShopCatalog = t26.invoke("ShopCatalog", 8, v830.id, true)

		if not t26.ok(ShopCatalog) then
			if not t30.take("catalog") then
				return nil, "Busy with another trip, try again in a moment."
			end

			local v832 = t31.saveHere()

			t31.near(t34.where(t34.find(v830.place)), 5)
			task.wait(0.6)
			ShopCatalog = t26.invoke("ShopCatalog", 8, v830.id, true)
			t31.back(v832)
			t30.free("catalog")
		end

		local v833 = t26.data(ShopCatalog)

		if t26.ok(ShopCatalog) then
			if v833 and type(v833.items) == "table" then
				local t68 = {}

				t18.items = {}

				for _, item in ipairs(v833.items) do
					if type(item) == "table" and item.id ~= nil then
						local v837 = tostring(item.state or "buy")
						local v838 = t18.itemName(item) .. "  $" .. v208(v43(item.price, 0)) .. (v837 ~= "buy" and "  (" .. t26.pretty(v837) .. ")" or "")

						table.insert(t68, v838)
						t18.items[v838] = {
							shop = v830,
							item = item
						}
					end
				end

				return t68
			end
		end

		return nil, t26.why(ShopCatalog)
	end
	t18.buy = function(p172, p173)
		local items = t18.items and t18.items[p172]

		if not items then
			return false, "Load the shop and pick an item first."
		end

		if not t30.take("buy") then
			return false, "Busy with another trip, try again in a moment."
		end

		local v840 = t31.saveHere()
		local n17 = 0
		local u842

		pcall(function()
			t31.near(t34.where(t34.find(items.shop.place)), 5)
			task.wait(0.6)

			local n18 = 1
			local n19 = 1
			local v845 = p173 or 1

			for i = n18, math.max(n19, v845) do
				local ShopBuy = t26.invoke("ShopBuy", 8, items.shop.id, items.item.id)

				if t26.ok(ShopBuy) then
					n17 += 1

					local stats = t2.stats

					stats.bought += 1
					task.wait(0.45)
				else
					u842 = t26.why(ShopBuy)

					break
				end
			end
		end)
		t31.back(v840)
		t30.free("buy")

		if n17 > 0 then
			return true, "Bought " .. n17 .. "x " .. t18.itemName(items.item) .. "."
		end

		local v849 = false
		local v850 = u842 or "Could not buy that."

		return v849, v850
	end
	t62.q3 = function()
		local Q3Action = t26.invoke("Q3Action", 8, "Get")
		local data = type(Q3Action) == "table" and type(Q3Action.data) == "table" and Q3Action.data or nil

		if not data then
			return 0
		end

		local n20 = 0

		for _, v in ipairs({
			"day",
			"week",
			"month"
		}) do
			local v856 = data[v]

			if type(v856) == "table" then
				local ipairs_ = ipairs
				local list = type(v856.list) == "table" and v856.list or {}

				for k, v2 in ipairs_(list) do
					if type(v2) == "table" and v2.done == true and v2.claimed ~= true then
						local Q3Action2 = t26.invoke("Q3Action", 8, "Claim", v, k)

						if t26.ok(Q3Action2) then
							n20 += 1
						end

						task.wait(0.3)
					end
				end

				if type(v856.bonus) == "table" and v856.bonus.ready == true then
					local Q3Action2 = t26.invoke("Q3Action", 8, "Claim", v, "bonus")

					if t26.ok(Q3Action2) then
						n20 += 1
					end
				end
			end
		end

		if n20 > 0 then
			local stats = t2.stats

			stats.quests += n20
			t62.note = "Claimed " .. n20 .. " quest reward" .. (n20 == 1 and "" or "s")
		end

		return n20
	end

	local function step()
		if v31("autoDaily") and not v40("dailyClaim", 120) then
			t62.daily(false)
		end

		if v31("autoQuests") then
			if not v40("questClaim", 60) then
				t62.quests(false)
			end
		end

		if v31("autoBook") and not v40("bookClaim", 90) then
			t62.book(false)
		end

		if v31("autoQ3") then
			if not v40("q3Claim", 60) then
				t62.q3()
			end
		end

		t18.raftStep()
		t18.rebirthStep()
		t66.step()
	end

	t62.step = step
end

t21 = {
	note = "Idle",
	state = nil,
	stateAt = 0,
	fedAt = {}
}
t21.getState = function(p174)
	if not p174 then
		if t21.state and os.clock() - t21.stateAt < 8 then
			return t21.state
		end
	end

	if t21.fetching and os.clock() - t21.fetching < 10 then
		return t21.state
	end

	t21.fetching = os.clock()

	local GetState = t26.invoke("GetState", 8)

	t21.fetching = nil

	local v866 = t26.data(GetState)

	if v866 then
		local now = os.clock()

		t21.state = v866
		t21.stateAt = now
	end

	return t21.state
end
t21.part = function(p175)
	local v868 = t19.plot()
	local Raft = v868 and v868:FindFirstChild("Raft")
	local Collision = Raft and Raft:FindFirstChild("Collision")

	return Collision and Collision:FindFirstChild(p175) or nil
end

do
	t21.cagePos = function()
		local Walk_CageNear = t21.part("Walk_CageNear") or t21.part("Walk_CageOuter") or t21.part("Walk_Walkway")

		if Walk_CageNear then
			if Walk_CageNear:IsA("BasePart") then
				return Walk_CageNear.Position + Vector3.new(0, Walk_CageNear.Size.Y / 2, 0)
			end
		end

		return nil
	end
end

do
	t21.near = function(p176, p177)
		local v872 = v49()
		local v873 = v872 and p176

		if v873 then
			v873 = (v872.Position - p176).Magnitude <= (p177 or 8)
		end

		return v873
	end
end

t21.cages = function()
	local v874 = t21.getState()

	return v874 and type(v874.cages) == "table" and v874.cages or {}
end
t21.cageText = function()
	local state = t21.state
	local cages = state and type(state.cages) == "table" and state.cages or {}
	local n21 = 0

	for _, cage in ipairs(cages) do
		n21 += type(cage.fish) == "table" and #cage.fish or 0
	end

	local RaftLevel = v42("RaftLevel")
	local t69 = {
		"Raft Level: " .. tostring(RaftLevel or state and state.raftLevel or "?") .. (v42("RaftUpgradeReady") == true and "  (upgrade ready)" or ""),
		"Cages: " .. #cages .. "   Fish In Cages: " .. n21 .. "   Fully Grown: " .. #t21.readyFish(false),
		"Feed Scoops: " .. tostring(v42("FeedScoops") or state and state.feedScoops or 0),
		"Now: " .. t21.note
	}

	return table.concat(t69, "\n")
end
t21.toCage = function()
	if not t36.held() then
		return false
	end

	local fish = t36.last and os.clock() - t36.last.at < 20 and t36.last.fish or nil
	local HeldFishSpecies = v42("HeldFishSpecies") or fish and fish.species
	local v888 = t36.species({
		species = HeldFishSpecies
	})

	if not v888.illegal then
		if not v888.protected then
			local v889 = t21.cages()

			if #v889 == 0 then
				t21.note = "No cages on your raft yet"

				return false
			end

			local v890 = t21.cagePos()
			local v891

			if v890 and not t21.near(v890, 10) then
				v891 = t31.saveHere()
				t31.near(v890, 2)
				task.wait(0.5)
			end

			local v892 = false

			for i = 1, #v889 do
				local PlaceHeldFish = t26.invoke("PlaceHeldFish", 8, i)

				if t26.ok(PlaceHeldFish) then
					v892 = true
					t2.stats.caged = (t2.stats.caged or 0) + 1
					t21.note = "Put a " .. t26.pretty(HeldFishSpecies or "fish") .. " in cage " .. i
					t21.stateAt = 0

					break
				end
			end

			if not v892 then
				t21.note = "Cages are full"
			end

			if v891 then
				t31.back(v891)
			end

			return v892
		end
	end

	return false
end
t21.readyFish = function(p178)
	local v895 = t21.getState(p178)
	local FishMath = t26.mod("FishMath")

	if not v895 or not FishMath or type(FishMath.isReady) ~= "function" then
		return {}
	end

	local serverTimeNow = tonumber(v895.clock) and v895.clock + (os.clock() - t21.stateAt) or workspace:GetServerTimeNow()
	local t70 = {}
	local cages = type(v895.cages) == "table" and v895.cages or {}

	for i, cage in ipairs(cages) do
		local ipairs_ = ipairs
		local fish = type(cage) == "table" and type(cage.fish) == "table" and cage.fish or {}

		for _, v in ipairs_(fish) do
			if not (type(v) ~= "table" or v.id == nil or v.loaded) then
				local ok, result = pcall(FishMath.isReady, v, serverTimeNow, v895.growScale)

				if ok then
					if result then
						table.insert(t70, {
							id = v.id,
							cage = i,
							species = v.species
						})
					end
				end
			end
		end
	end

	return t70
end
t21.haulStep = function()
	if v31("autoHaul") and not t36.busy then
		if t24.alive() and not t24.blocked() and not v40("haulTry", 30) then
			local v908 = t21.readyFish(true)

			if #v908 == 0 then
				return
			end

			if not t30.take("haul") then
				return
			end

			local v909
			local v910 = t21.cagePos()

			if v910 and not t21.near(v910, 8) then
				v909 = t31.saveHere()
				t31.near(v910, 2)
				task.wait(0.5)
			end

			local n22 = 0

			for _, v in ipairs(v908) do
				local LoadBike = t26.invoke("LoadBike", 8, v.id)

				if t26.ok(LoadBike) then
					n22 += 1
					task.wait(0.3)
				else
					t21.note = "Haul: " .. t26.why(LoadBike)

					break
				end
			end

			if v909 then
				t31.back(v909)
			end

			t30.free("haul")

			if n22 > 0 then
				t21.stateAt = 0
				t2.stats.hauled = (t2.stats.hauled or 0) + n22
				t21.note = "Loaded " .. n22 .. " grown fish onto your bike"

				if v31("autoHaulSell") then
					task.wait(0.5)
					t22.sellLoad()
				end
			end

			return
		end
	end
end
t21.feedStep = function()
	if v31("autoFeed") then
		if not v40("feedTry", 20) then
			local v915 = t21.getState(true)

			if not v915 then
				return
			end

			local v916 = v43(v42("FeedScoops") or v915.feedScoops, 0)

			if v916 <= 0 then
				t21.note = "Out of cage feed"

				return
			end

			local PlotIndex = v42("PlotIndex") or v915.plotIndex
			local t71 = {}
			local ipairs_ = ipairs
			local cages = type(v915.cages) == "table" and v915.cages

			cages = cages or {}

			for k, cage in ipairs_(cages) do
				if type(cage.fish) == "table" and #cage.fish > 0 then
					if os.clock() - (t21.fedAt[k] or -999) > 185 then
						table.insert(t71, k)
					end
				end
			end

			if #t71 == 0 then
				return
			end

			if t36.busy then
				return
			end

			if not t30.take("feed") then
				return
			end

			local v923
			local v924 = t21.cagePos()

			if v924 then
				if not t21.near(v924, 6) then
					v923 = t31.saveHere()
					t31.near(v924, 2)
					task.wait(0.5)
				end
			end

			for _, v in ipairs(t71) do
				if v916 <= 0 then
					break
				end

				local FeedCage = t26.invoke("FeedCage", 8, PlotIndex, v)

				t21.fedAt[v] = os.clock()

				if t26.ok(FeedCage) then
					v916 -= 1
					t21.note = "Fed cage " .. v
				end

				task.wait(0.4)
			end

			if v923 then
				t31.back(v923)
			end

			t30.free("feed")

			return
		end
	end
end
t22 = {
	note = "Idle",
	upAt = nil,
	stuckAt = nil,
	BIKES = {
		"Motorbike",
		"Bike2T",
		"FamilyTrike"
	},
	modelOf = function(p179)
		local Model = p179

		Model = Model and p179:FindFirstAncestorOfClass("Model")

		while Model do
			if Model:GetAttribute("VehicleType") ~= nil then
				break
			end

			Model = Model:FindFirstAncestorOfClass("Model")
		end

		return Model
	end,
	current = function()
		local v929 = v52()
		local SeatPart = v929 and v929.SeatPart

		if not SeatPart or not SeatPart:IsA("VehicleSeat") then
			return nil
		end

		local v931 = t22.modelOf(SeatPart)

		if v931 then
			return v931, SeatPart
		end

		return nil
	end,
	isBoat = function(p180)
		local v932 = tostring(p180:GetAttribute("VehicleType") or "")

		return p180:GetAttribute("BoatLevel") ~= nil or string.find(v932, "Boat") ~= nil
	end
}
t22.mine = function(p181)
	for _, v in ipairs({
		"Vehicles",
		"Boats"
	}) do
		local v935 = workspace:FindFirstChild(v)
		local ipairs_ = ipairs
		local children = v935 and v935:GetChildren() or {}

		for _, child in ipairs_(children) do
			if child:IsA("Model") and child:GetAttribute("OwnerUserId") == LocalPlayer.UserId and child:GetAttribute("VehicleType") ~= nil and (p181 == nil or p181 == "boat" == t22.isBoat(child)) then
				return child
			end
		end
	end

	return nil
end

do
	t22.seatOf = function(p182)
		local DriverSeat = p182 and p182:FindFirstChild("DriverSeat", true)

		if DriverSeat and DriverSeat:IsA("VehicleSeat") then
			return DriverSeat
		end

		return p182 and p182:FindFirstChildWhichIsA("VehicleSeat", true) or nil
	end
end

do
	t22.zero = function(p183)
		local PrimaryPart = p183 and p183.PrimaryPart

		if PrimaryPart then
			PrimaryPart.AssemblyLinearVelocity = Vector3.zero
			PrimaryPart.AssemblyAngularVelocity = Vector3.zero
		end
	end
end

t22.stepped = function()
	if not t2.alive then
		return
	end

	local v942, v943 = t22.current()

	if not v942 or v943.Name ~= "DriverSeat" then
		t22.upAt = nil
		t22.stuckAt = nil

		return
	end

	local v944 = t22.isBoat(v942)

	if v31("vehFuel") then
		local attribute = v942:GetAttribute("Fuel")

		if type(attribute) == "number" then
			local v946 = v43(v942:GetAttribute("FuelCapacity"), 100)

			if v946 <= 0 then
				v946 = 100
			end

			if attribute < v946 * 0.5 then
				v942:SetAttribute("Fuel", v946)
			end
		end
	end

	local PrimaryPart = v942.PrimaryPart

	if not PrimaryPart then
		return
	end

	if v944 and v31("boatBoost") or not v944 and v31("bikeBoost") then
		local v948 = math.clamp(v43(v944 and t3.boatMult or t3.bikeMult, 2), 1, 10)
		local Drive = PrimaryPart:FindFirstChild("Drive") or PrimaryPart:FindFirstChild("DriveVelocity")

		if v948 > 1 and Drive and Drive:IsA("LinearVelocity") then
			local v950 = 100 * v948

			if Drive.VelocityConstraintMode == Enum.VelocityConstraintMode.Plane then
				local planeVelocity = Drive.PlaneVelocity * v948

				if v950 < planeVelocity.Magnitude then
					planeVelocity = planeVelocity.Unit * v950
				end

				Drive.PlaneVelocity = planeVelocity
			elseif Drive.VelocityConstraintMode == Enum.VelocityConstraintMode.Vector then
				local VectorVelocity = Drive.VectorVelocity
				local vector3 = Vector3.new(VectorVelocity.X * v948, 0, VectorVelocity.Z * v948)

				if v950 < vector3.Magnitude then
					vector3 = vector3.Unit * v950
				end

				Drive.VectorVelocity = Vector3.new(vector3.X, VectorVelocity.Y, vector3.Z)
			end
		end
	end

	if not v944 and v31("bikeTurn") then
		local DriveTurn = PrimaryPart:FindFirstChild("DriveTurn")

		if DriveTurn and DriveTurn:IsA("AngularVelocity") then
			DriveTurn.AngularVelocity *= math.clamp(v43(t3.turnMult, 1.5), 1, 3)
		end
	end

	if v31("vehFlip") then
		t22.flipStep(v942, PrimaryPart)
	end
end

do
	t22.upright = function(p184, p185, p186)
		local vector3 = v54(p185.CFrame.LookVector)

		if vector3.Magnitude < 0.1 then
			vector3 = v54(p185.CFrame.UpVector)
		end

		if vector3.Magnitude < 0.1 then
			vector3 = Vector3.new(0, 0, -1)
		end

		local v956 = p185.Position + Vector3.new(0, p186 or 3, 0)
		local v957 = p185.CFrame:ToObjectSpace(p184:GetPivot())

		p184:PivotTo(CFrame.lookAt(v956, v956 + vector3.Unit) * v957)
		t22.zero(p184)
	end
end

t22.flipStep = function(p187, p188)
	if p188.CFrame.UpVector.Y < 0.4 then
		t22.upAt = t22.upAt or os.clock()

		if os.clock() - t22.upAt > 0.7 then
			t22.upAt = nil
			t22.upright(p187, p188, 3)
		end
	else
		t22.upAt = nil
	end
end
t22.unstuckStep = function()
	if not v31("autoUnstuck") then
		return
	end

	local v958, v959 = t22.current()
	local PrimaryPart = v958 and v958.PrimaryPart

	if not PrimaryPart or not v959 or v959.Name ~= "DriverSeat" then
		t22.stuckAt = nil

		return
	end

	if math.abs(v959.ThrottleFloat) > 0.3 and PrimaryPart.AssemblyLinearVelocity.Magnitude < 1.5 then
		t22.stuckAt = t22.stuckAt or os.clock()

		if os.clock() - t22.stuckAt > 2.5 then
			t22.stuckAt = nil
			t22.upright(v958, PrimaryPart, 5)
			t22.note = "Got you unstuck"
		end
	else
		t22.stuckAt = nil
	end
end
t22.hook = function()
	if t22.hooked then
		return
	end

	t22.hooked = true
	v34(RunService.Stepped, t22.stepped)
end

do
	t22.callRemote = function()
		local VehicleRemotes = ReplicatedStorage:FindFirstChild("VehicleRemotes")
		local CallVehicle = VehicleRemotes and VehicleRemotes:FindFirstChild("CallVehicle")

		return CallVehicle and CallVehicle:IsA("RemoteFunction") and CallVehicle or nil
	end
end

do
	local function call(p189)
		local v964 = t22.callRemote()

		if not v964 then
			return false, "Calling vehicles is not available right now."
		end

		local t72

		if p189 == "Boat" then
			t72 = {
				level = v43(v42("BoatLevel"), 1)
			}
		end

		local u966

		task.spawn(function()
			u966 = table.pack(pcall(v964.InvokeServer, v964, p189, t72))
		end)

		local now = os.clock()

		while not u966 and os.clock() - now < 8 do
			task.wait(0.05)
		end

		if not u966 or not u966[1] then
			return false, "No answer from the server"
		end

		local v968 = u966[2]

		if type(v968) ~= "table" or v968.ok ~= false then
			return true
		end

		return false, t26.why(v968)
	end

	t22.call = call
end

t22.bikeKind = function()
	local bike = t22.mine("bike")
	local attribute = bike and bike:GetAttribute("VehicleType")

	if type(attribute) == "string" then
		return attribute
	end

	return t3.bikeKind or "Motorbike"
end
t22.goTo = function(p190)
	local v971 = t22.mine(p190)

	if not v971 then
		return false, "Your " .. p190 .. " is not out. Call it first."
	end

	local v972 = t22.seatOf(v971)

	return t31.near(v972 or v971, 4)
end
t22.ride = function(p191)
	local v973 = t22.seatOf(p191)
	local v974 = v52()
	local v975 = v51()

	if not v973 or not v974 or not v975 then
		return false
	end

	if v974.SeatPart == v973 then
		return true
	end

	for i = 1, 3 do
		if v974.Sit then
			v974.Sit = false
			task.wait(0.15)
		end

		local v977 = v49()

		if v977 then
			t31.safe(v975, v977, v973.CFrame * CFrame.new(0, 2.2, 0))
		end

		pcall(function()
			v973:Sit(v974)
		end)

		local now = os.clock()

		while os.clock() - now < 1.5 do
			if v974.SeatPart ~= v973 then
				task.wait(0.1)

				continue
			end

			task.wait(0.4)

			return true
		end
	end

	return v974.SeatPart == v973
end
t22.leave = function()
	local v979 = v52()

	if v979 and v979.SeatPart then
		v979.Sit = false
		v979.Jump = true
		task.wait(0.3)
	end
end
t22.spot = function(p192, p193)
	local raycastParams = RaycastParams.new()

	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.RespectCanCollide = true

	local filterDescendantsInstances = { LocalPlayer.Character }

	for _, v in ipairs({
		"Vehicles",
		"Boats",
		"OrchardFruit",
		"OrchardDropped"
	}) do
		local v984 = workspace:FindFirstChild(v)

		if v984 then
			table.insert(filterDescendantsInstances, v984)
		end
	end

	raycastParams.FilterDescendantsInstances = filterDescendantsInstances

	local hit = workspace:Raycast(p192 + Vector3.new(0, p193 or 6, 0), Vector3.new(0, -60, 0), raycastParams)

	return hit and hit.Position or p192
end

do
	t22.moveTo = function(p194, p195)
		local v986 = t22.current()
		local PrimaryPart = v986 and v986.PrimaryPart

		if not PrimaryPart then
			return false, "Get on your vehicle first."
		end

		local vector3

		if t22.isBoat(v986) then
			vector3 = Vector3.new(p194.X, PrimaryPart.Position.Y, p194.Z)
		else
			vector3 = t22.spot(p194) + Vector3.new(0, 3.5, 0)
		end

		local vector32 = p195 and v54(p195 - vector3) or v54(PrimaryPart.CFrame.LookVector)

		if vector32.Magnitude < 0.1 then
			vector32 = Vector3.new(0, 0, -1)
		end

		local v990 = PrimaryPart.CFrame:ToObjectSpace(v986:GetPivot())
		local v991 = t31.safe(v986, PrimaryPart, CFrame.lookAt(vector3, vector3 + vector32.Unit) * v990)

		t22.zero(v986)

		local stats = t2.stats

		stats.teleports += 1

		return v991
	end
end

t22.trip = function(p196, p197, p198)
	local v993 = t22.current()
	local v994 = false

	if not v993 then
		local bike = t22.mine("bike")

		if bike and t22.ride(bike) then
			v993 = t22.current()
			v994 = v993 ~= nil
		end
	end

	local pivot = v993 and v993:GetPivot()
	local v997 = not v993 and t31.saveHere() or nil

	if v993 then
		t22.moveTo(p196, p198)
		task.wait(0.7)
	else
		t31.near(p196, 5)
		task.wait(0.4)
	end

	local ok, result = pcall(p197)

	if v993 and pivot then
		local PrimaryPart = v993.PrimaryPart

		if PrimaryPart then
			t31.safe(v993, PrimaryPart, pivot)
		else
			pcall(function()
				v993:PivotTo(pivot)
			end)
		end

		t22.zero(v993)

		if v994 then
			task.wait(0.3)
			t22.leave()
		end
	elseif v997 then
		t31.back(v997)
	end

	local v1001 = ok and result or nil

	return v1001
end
t22.statusText = function()
	local v1002 = t22.current()
	local t73 = {}

	if v1002 then
		local PrimaryPart = v1002.PrimaryPart
		local Magnitude = PrimaryPart and PrimaryPart.AssemblyLinearVelocity.Magnitude or 0

		table.insert(t73, "Riding: " .. t26.pretty(tostring(v1002:GetAttribute("VehicleType") or "Vehicle")))
		table.insert(t73, "Speed: " .. math.floor(Magnitude + 0.5) .. " studs/s")

		local attribute = v1002:GetAttribute("Fuel")
		local attribute2 = v1002:GetAttribute("FuelCapacity")

		if type(attribute) == "number" then
			table.insert(t73, "Fuel: " .. string.format("%.1f", attribute) .. (type(attribute2) == "number" and " / " .. string.format("%g", attribute2) or ""))
		end
	else
		table.insert(t73, "Riding: Nothing")
	end

	local v1008 = v49()

	for _, v in ipairs({
		"bike",
		"boat"
	}) do
		local v1011 = t22.mine(v)
		local v1012 = v1011 and v204(v1011)

		table.insert(t73, "My " .. (v == "bike" and "Bike" or "Boat") .. ": " .. (v1012 and v1008 and math.floor((v1008.Position - v1012).Magnitude) .. " studs away" or "Not out"))
	end

	table.insert(t73, "Now: " .. t22.note)

	return table.concat(t73, "\n")
end

do
	t22.sellLoad = function()
		local v1013 = t22.trip(t34.where(t34.find("Fish Market")), function()
			return t26.invoke("SellLoad", 10)
		end)

		if t26.ok(v1013) then
			t2.stats.sold = (t2.stats.sold or 0) + 1
			t22.note = "Sold the bike load"
		else
			t22.note = t26.why(v1013)
		end

		return t26.ok(v1013), t26.why(v1013)
	end
end

t22.loadBike = function()
	local v1014 = t21.cagePos()
	local v1015

	if v1014 and not t21.near(v1014, 8) then
		v1015 = t31.saveHere()
		t31.near(v1014, 2)
		task.wait(0.5)
	end

	local LoadBike = t26.invoke("LoadBike", 8, nil)

	if v1015 then
		task.wait(0.3)
		t31.back(v1015)
	end

	return t26.ok(LoadBike), t26.why(LoadBike)
end

local t74 = {
	note = "Idle",
	skip = {},
	cut = 0,
	sold = 0,
	cfg = function()
		return t26.config("Orchard")
	end
}

t74.reach = function(p199)
	local v1018 = t74.cfg()
	local v1019 = v1018 and type(v1018.Types) == "table" and v1018.Types[p199]

	return v43(v1019 and v1019.reach, 16)
end

do
	t74.cap = function()
		local v1020 = t74.cfg()

		if v1020 and type(v1020.capOf) == "function" then
			local ok, result = pcall(v1020.capOf, LocalPlayer)

			if ok and tonumber(result) then
				return tonumber(result)
			end
		end

		return v43(v1020 and type(v1020.Basket) == "table" and v1020.Basket.capacity, 6)
	end
end

do
	t74.count = function()
		return v43(v42("BasketCount"), 0)
	end
end

do
	t74.full = function()
		return t74.count() >= t74.cap()
	end
end

t74.buyer = function()
	local workspace_ = workspace

	for _, v in ipairs({
		"Map",
		"Island",
		"BuyerIslet",
		"Buyer_RubberDurian"
	}) do
		workspace_ = workspace_ and workspace_:FindFirstChild(v)
	end

	return workspace_ and workspace_:IsA("BasePart") and workspace_ or nil
end
t74.buyerPos = function()
	local v1026 = t74.buyer()

	if v1026 then
		return v1026.CFrame * Vector3.new(12, -0.6, -1.5)
	end

	return Vector3.new(-762, 9.6, 1270.5)
end
t74.folder = function()
	return workspace:FindFirstChild("OrchardFruit")
end
t74.wanted = function(p200)
	local fruitTypes = t3.fruitTypes

	if type(fruitTypes) == "table" and next(fruitTypes) ~= nil then
		return fruitTypes[p200] == true
	end

	return p200 == "Durian" or p200 == "Sator"
end
t74.tipOf = function(p201)
	local attribute = p201:GetAttribute("Tip")

	if typeof(attribute) == "Vector3" then
		return attribute
	end

	local PrimaryPart = p201.PrimaryPart

	return PrimaryPart and PrimaryPart.Position + Vector3.new(0, PrimaryPart.Size.Y / 2, 0) or nil
end
t74.fruits = function()
	t74.hidden = 0

	local v1030 = t74.folder()
	local v1031 = v49()
	local t75 = {}
	local children = v1030 and v1030:GetChildren() or {}

	for _, child in ipairs(children) do
		local attribute = child:GetAttribute("TreeType")

		if child:IsA("Model") and type(attribute) == "string" and t74.wanted(attribute) then
			if (t74.skip[child.Name] or 0) < os.clock() then
				local v1037 = t74.tipOf(child)

				if v1037 and not t74.safe(v1037) then
					t74.hidden = (t74.hidden or 0) + 1
					v1037 = nil
				end

				if v1037 then
					table.insert(t75, {
						model = child,
						kind = attribute,
						tip = v1037,
						d = v1031 and (v1031.Position - v1037).Magnitude or 0
					})
				end
			end
		end
	end

	table.sort(t75, function(p202, p203)
		return p202.d < p203.d
	end)

	return t75
end

local t76

do
	local t77 = {
		list = function()
			local t78 = {}

			for _, v in ipairs(CollectionService:GetTagged("OrchardOwnerNpc")) do
				local Head

				if v:IsA("Model") then
					local PrimaryPart = v.PrimaryPart or v:FindFirstChild("HumanoidRootPart")

					Head = PrimaryPart or v:FindFirstChild("Head")
				elseif v:IsA("BasePart") then
					Head = v
				end

				if Head and Head:IsDescendantOf(workspace) then
					table.insert(t78, {
						model = v,
						part = Head
					})
				end
			end

			return t78
		end
	}

	t77.sees = function(p204)
		local OrchardOwners = t26.config("OrchardOwners")
		local Sight = OrchardOwners and type(OrchardOwners.Sight) == "table" and OrchardOwners.Sight or {}
		local isNight = t23 and t23.isNight and t23.isNight()
		local v1048 = v43(isNight and Sight.nightRange or Sight.range, isNight and 35 or 60) + 10
		local v1049 = math.rad(v43(Sight.fov, 110) / 2 + 12)

		for _, v in ipairs(t77.list()) do
			local v1052 = p204 - v.part.Position
			local Magnitude = v1052.Magnitude

			if Magnitude < 24 then
				return true
			end

			if not (Magnitude < v1048) then
				continue
			end

			local v1054 = v54(v.part.CFrame.LookVector)
			local v1055 = v54(v1052)

			if not (v1054.Magnitude > 0.1) then
				continue
			end

			if not (v1055.Magnitude > 0.1) then
				continue
			end

			if math.acos(math.clamp(v1054.Unit:Dot(v1055.Unit), -1, 1)) <= v1049 then
				return true
			end
		end

		return false
	end

	local function near(p205, p206)
		local n23 = 0

		for _, v in ipairs(t77.list()) do
			if (v.part.Position - p205).Magnitude <= p206 then
				n23 += 1
			end
		end

		return n23
	end

	t77.near = near
	t74.safe = function(p207)
		return v31("ignoreGuards") or not t77.sees(p207)
	end
	t74.orchardPos = function()
		local v1060 = t74.fruits()[1]

		if v1060 then
			return t22.spot(v1060.tip, 0)
		end

		return Vector3.new(220, 7.2, 990)
	end
	t74.tool = function()
		local v1061

		for _, v in ipairs({
			v51(),
			LocalPlayer:FindFirstChildOfClass("Backpack")
		}) do
			local ipairs_ = ipairs
			local children = v and v:GetChildren() or {}

			for _, child in ipairs_(children) do
				if child:IsA("Tool") and child:GetAttribute("HarvestTool") == "Pole" then
					v1061 = child

					if child.Parent == v51() then
						return child
					end
				end
			end
		end

		return v1061
	end
	t74.equip = function()
		local v1068 = t74.tool()
		local v1069 = v52()

		if not v1068 or not v1069 then
			return false
		end

		if v1068.Parent ~= v51() then
			pcall(v1069.EquipTool, v1069, v1068)
			task.wait(0.3)
		end

		return v1068.Parent == v51()
	end

	local function hold(p208)
		local v1071 = v49()

		if v1071 then
			v1071.Anchored = p208

			if not p208 then
				v1071.AssemblyLinearVelocity = Vector3.zero
			end
		end
	end

	t74.hold = hold
	t74.standFor = function(p209, p210)
		local v1072 = t22.spot(p209, 0)
		local v1073 = v52()
		local v1074 = v49()
		local v1075 = (v1073 and v1073.HipHeight or 2) + (v1074 and v1074.Size.Y / 2 or 1)

		if (v1072 + Vector3.new(0, v1075, 0) + Vector3.new(0, 1.5, 0) - p209).Magnitude <= p210 - 1.5 then
			return v1072, false
		end

		return p209 - Vector3.new(0, math.max(p210 * 0.5, 4) + 1.5 + v1075, 0), true
	end
	t74.cutOne = function(p211)
		local v1076 = t74.reach(p211.kind)
		local v1077, v1078 = t74.standFor(p211.tip, v1076)
		local v1079 = v51()
		local v1080 = v49()
		local v1081 = v52()

		if not v1079 or not v1080 or not v1081 then
			return false
		end

		if v1081.Sit then
			t22.leave()
		end

		local Name, StartCut, FinishCut, args

		if v1078 then
			t31.safe(v1079, v1080, CFrame.lookAt(v1077, Vector3.new(p211.tip.X, v1077.Y, p211.tip.Z + 0.01)))
			t74.hold(true)
			task.wait(0.2)
			Name = p211.model.Name

			if t74.safe(p211.tip) then
				StartCut = t26.invoke("StartCut", 8, Name)

				if not t26.ok(StartCut) then
					t74.hold(false)
					t74.skip[Name] = os.clock() + 45
					t74.note = "Skipped a " .. p211.kind .. ": " .. t26.why(StartCut)

					return false
				end

				t74.note = "Cutting a " .. p211.kind
				task.wait(v43(type(StartCut.args) == "table" and StartCut.args.cutTime, 2) + 0.2)
				FinishCut = t26.invoke("FinishCut", 8, Name)
				t74.hold(false)

				if not t26.ok(FinishCut) then
					t74.skip[Name] = os.clock() + 30
					t74.note = t26.why(FinishCut)

					return false
				end

				t74.cut += 1
				args = type(FinishCut.args) == "table" and FinishCut.args or {}

				local v1086 = args.mutation and args.mutation ~= "Normal" and tostring(args.mutation) .. " " or ""

				t74.note = "Cut a " .. v1086 .. p211.kind

				return true, Name
			end
		else
			t31.place(v1077, p211.tip)
			t74.hold(true)
			task.wait(0.2)
			Name = p211.model.Name

			if t74.safe(p211.tip) then
				StartCut = t26.invoke("StartCut", 8, Name)

				if not t26.ok(StartCut) then
					t74.hold(false)
					t74.skip[Name] = os.clock() + 45
					t74.note = "Skipped a " .. p211.kind .. ": " .. t26.why(StartCut)

					return false
				end

				t74.note = "Cutting a " .. p211.kind
				task.wait(v43(type(StartCut.args) == "table" and StartCut.args.cutTime, 2) + 0.2)
				FinishCut = t26.invoke("FinishCut", 8, Name)
				t74.hold(false)

				if not t26.ok(FinishCut) then
					t74.skip[Name] = os.clock() + 30
					t74.note = t26.why(FinishCut)

					return false
				end

				t74.cut += 1
				args = type(FinishCut.args) == "table" and FinishCut.args or {}
				t74.note = "Cut a " .. (args.mutation and args.mutation ~= "Normal" and tostring(args.mutation) .. " " or "") .. p211.kind

				return true, Name
			end
		end

		t74.hold(false)
		t74.skip[Name] = os.clock() + 8
		t74.note = "A guard is watching that tree"

		return false
	end
	t74.dropped = function()
		local t79 = {}

		for _, v in ipairs({
			"OrchardDropped",
			"OrchardDiscarded"
		}) do
			local v1090 = workspace:FindFirstChild(v)
			local ipairs_ = ipairs
			local children = v1090 and v1090:GetChildren() or {}

			for _, child in ipairs_(children) do
				local attribute = child:GetAttribute("KeepFor")

				if child:IsA("Model") and attribute == LocalPlayer.UserId then
					if (t74.skip["d" .. child.Name] or 0) < os.clock() then
						table.insert(t79, child)
					end
				end
			end
		end

		return t79
	end
	t74.pickUp = function(p212)
		local v1096 = v204(p212)

		if not v1096 then
			return false
		end

		t31.near(v1096, 2)
		task.wait(0.25)

		local PickUpFruit = t26.invoke("PickUpFruit", 8, p212.Name)

		if t26.ok(PickUpFruit) then
			return true
		end

		t74.skip["d" .. p212.Name] = os.clock() + 20
		t74.note = t26.why(PickUpFruit)

		return false
	end
	t74.basket = function()
		local bike = t22.mine("bike")
		local CargoBasket = bike and bike:FindFirstChild("CargoBasket", true)

		if CargoBasket and CargoBasket:IsA("Attachment") then
			return CargoBasket, bike
		end

		return nil, bike
	end
	t74.putAway = function()
		local v1100 = t74.basket()

		if not v1100 then
			if not v40("callBikeFruit", 20) then
				t74.note = "Calling your bike for the fruit basket"
				t22.call(t22.bikeKind())
				task.wait(2)
				v1100 = t74.basket()
			end

			if not v1100 then
				t74.note = "Your bike has no fruit basket here"

				return false
			end
		end

		t31.near(v1100.WorldPosition, 3)
		task.wait(0.25)

		local PutInBasket = t26.invoke("PutInBasket", 8)

		if t26.ok(PutInBasket) then
			t74.note = "Put fruit in the basket (" .. t74.count() .. "/" .. t74.cap() .. ")"

			return true
		end

		t74.note = t26.why(PutInBasket)

		return false
	end
	t74.sell = function()
		local v1102 = t24.money()
		local v1103 = t74.buyer()
		local trip = t22.trip
		local v1105 = t74.buyerPos()

		local function v1106()
			return t26.invoke("SellFruit", 10)
		end

		local v1107 = trip(v1105, v1106, v1103 and v1103.Position or nil)

		if not t26.ok(v1107) then
			t74.note = t26.why(v1107)

			return false, t74.note
		end

		t74.sold += 1

		local v1108 = t24.money() - v1102

		t74.note = v1108 > 0 and "Sold fruit for $" .. v208(v1108) or "Sold fruit"

		return true
	end
	t74.step = function()
		if not v31("autoFruit") then
			return
		end

		if not t24.alive() or t24.blocked() or t20 and t20.hold() or t36.busy then
			return
		end

		if not t30.take("orchard") then
			return
		end

		local ok, result = pcall(function()
			local Carrying = v42("Carrying")

			if Carrying == "Fruit" then
				if t74.full() then
					if not v31("autoFruitSell") then
						t74.note = "Basket is full, sell your fruit"

						return
					end

					t74.sell()
				end

				t74.putAway()

				return
			end

			if t74.full() then
				if v31("autoFruitSell") and not v40("fruitSell", 15) then
					t74.sell()
				else
					t74.note = "Basket is full, sell your fruit"
				end

				return
			end

			if Carrying ~= nil then
				t74.note = "Your hands are busy"

				return
			end

			local v1112 = t74.dropped()[1]

			if v1112 then
				t74.pickUp(v1112)

				return
			end

			if v31("fruitNight") and t23 and not t23.isNight() then
				t74.note = "Waiting for night (rainbow fruit time)"

				return
			end

			if not t74.equip() then
				t74.note = "You need a Durian Pole"

				return
			end

			local v1113 = t74.fruits()[1]

			if not v1113 then
				t74.note = (t74.hidden or 0) > 0 and "Waiting for the orchard guards to look away" or "No fruit to cut right now"

				return
			end

			local v1114, v1115 = t74.cutOne(v1113)

			if v1114 then
				if v1115 then
					local now = os.clock()

					while true do
						if not (os.clock() - now < 3.5) then
							return
						end

						for _, v in ipairs({
							"OrchardDropped",
							"OrchardDiscarded"
						}) do
							local v1119 = workspace:FindFirstChild(v)
							local v1120 = v1119 and v1119:FindFirstChild(v1115)

							if v1120 then
								task.wait(0.4)
								t74.pickUp(v1120)

								return
							end
						end

						if v42("Carrying") ~= "Fruit" then
							task.wait(0.2)

							continue
						end

						break
					end

					return
				end
			end
		end)

		t74.hold(false)
		t30.free("orchard")

		if not ok then
			t74.note = "Error: " .. tostring(result)
		end
	end
	t74.statusText = function()
		local t80 = {
			"Basket: " .. t74.count() .. " / " .. t74.cap(),
			"Holding: " .. tostring(v42("Carrying") or "Nothing"),
			"Durian Pole: " .. (t74.tool() and "Yes" or "No") .. "   Guards Nearby: " .. (v49() and t77.near(v49().Position, 120) or 0),
			"Fruit Cut: " .. t74.cut .. "   Sold Trips: " .. t74.sold,
			"Now: " .. t74.note
		}

		return table.concat(t80, "\n")
	end
	t34.dyn["Fruit Buyer"] = t74.buyerPos
	t34.dyn["Durian Orchard"] = t74.orchardPos
	t76 = {
		items = {},
		gui = nil,
		MAX_HL = 30,
		COLORS = {
			player = Color3.fromRGB(96, 165, 250),
			police = Color3.fromRGB(239, 68, 68),
			npc = Color3.fromRGB(250, 204, 21),
			plot = Color3.fromRGB(34, 197, 94),
			ripe = Color3.fromRGB(132, 204, 22),
			guard = Color3.fromRGB(249, 115, 22)
		},
		folder = function()
			if t76.gui and t76.gui.Parent then
				return t76.gui
			end

			local Folder = Instance.new("Folder")

			Folder.Name = "NS_NeoxMarks"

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

			t76.gui = Folder

			return Folder
		end,
		NPC_NAMES = {
			NPC_fish_buyer = "FISH BUYER",
			["NPC_fish_buyer#2"] = "FISH BUYER",
			NPC_fuel_auntie = "FUEL",
			["NPC_fuel_auntie#2"] = "FUEL",
			NPC_tow_driver = "BOAT SHOP",
			NPC_bike_mechanic = "BIKE MECHANIC",
			NPC_shopkeeper = "GROCERY",
			NPC_barber = "BARBER",
			NPC_baowin = "ELECTRONICS",
			NPC_jail_officer = "POLICE",
			NPC_bangtang = "BANG TANG"
		}
	}
	t76.isPolice = function(p213)
		return p213:GetAttribute("PoliceOnDuty") == true or p213:GetAttribute("PoliceOutfit") ~= nil and p213:GetAttribute("PoliceOutfit") ~= false
	end
	t76.collect = function()
		local t81 = {}
		local t82 = {}

		local function v1131(p214, p215, p216)
			if p214 and not t82[p214] then
				if p214:IsDescendantOf(workspace) then
					t82[p214] = true
					table.insert(t81, {
						inst = p214,
						kind = p215,
						name = p216,
						color = t76.COLORS[p215]
					})
				end
			end
		end

		if v31("espPlayers") or v31("espPolice") then
			for _, player in ipairs(Players:GetPlayers()) do
				if player ~= LocalPlayer and player.Character then
					local v1134 = t76.isPolice(player)

					if v1134 and (v31("espPolice") or v31("espPlayers")) or not v1134 and v31("espPlayers") then
						local v1135 = v43(player:GetAttribute("WantedStars"), 0)

						v1131(player.Character, v1134 and "police" or "player", player.DisplayName .. (v1134 and "  [POLICE]" or v1135 > 0 and "  [WANTED " .. v1135 .. "]" or ""))
					end
				end
			end
		end

		if v31("espNpcs") then
			local RoleNPCs = workspace:FindFirstChild("RoleNPCs")
			local ipairs_ = ipairs
			local children = RoleNPCs and RoleNPCs:GetChildren() or {}

			for _, child in ipairs_(children) do
				local v1141 = v1131
				local v1142 = child
				local s4 = "npc"
				local v1144 = t76.NPC_NAMES[child.Name]

				if not v1144 then
					v1144 = child.Name:gsub("^NPC_", ""):gsub("_", " "):upper()
				end

				v1141(v1142, s4, v1144)
			end
		end

		if v31("espGuards") then
			for _, v in ipairs(t77.list()) do
				v1131(v.model, "guard", "ORCHARD GUARD")
			end
		end

		if v31("espPlot") then
			local v1147 = t19.plot()
			local Raft = v1147 and (v1147:FindFirstChild("Raft") or v1147)

			if Raft then
				v1131(Raft, "plot", "MY RAFT")
			end

			for _, v in ipairs(t19.spots()) do
				if v.stage == "Stage3" then
					v1131(v.part, "ripe", "READY")
				end
			end
		end

		return t81
	end
end

t76.make = function(p217)
	local BillboardGui = Instance.new("BillboardGui")

	BillboardGui.Name = "NS_Mark"
	BillboardGui.AlwaysOnTop = true
	BillboardGui.LightInfluence = 0
	BillboardGui.MaxDistance = 4000
	BillboardGui.Size = UDim2.fromOffset(240, 26)
	BillboardGui.StudsOffset = Vector3.new(0, p217.kind == "ripe" and 1.5 or 3, 0)

	local TextLabel = Instance.new("TextLabel")

	TextLabel.BackgroundTransparency = 1
	TextLabel.Size = UDim2.fromScale(1, 1)
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.TextSize = v43(t3.espSize, 13)
	TextLabel.TextStrokeTransparency = 0.35
	TextLabel.TextColor3 = p217.color
	TextLabel.Parent = BillboardGui

	local inst = p217.inst
	local v1154 = p217.kind == "player" or p217.kind == "police" or p217.kind == "npc" or p217.kind == "guard"

	if inst:IsA("Model") then
		inst = inst.PrimaryPart or inst:FindFirstChild("HumanoidRootPart") or inst:FindFirstChild("Head") or inst:FindFirstChildWhichIsA("BasePart", true)
	end

	BillboardGui.Adornee = inst
	BillboardGui.Parent = t76.folder()

	local Highlight = Instance.new("Highlight")

	Highlight.Name = "NS_MarkHl"
	Highlight.FillColor = p217.color
	Highlight.OutlineColor = p217.color
	Highlight.FillTransparency = 0.72
	Highlight.OutlineTransparency = 0.1
	Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	Highlight.Enabled = false
	Highlight.Adornee = v1154 and p217.inst or nil
	Highlight.Parent = t76.folder()

	return {
		bb = BillboardGui,
		tl = TextLabel,
		hl = Highlight,
		kind = p217.kind,
		canHl = v1154
	}
end
t76.drop = function(p218)
	local v1156 = t76.items[p218]

	if v1156 then
		pcall(function()
			v1156.bb:Destroy()
			v1156.hl:Destroy()
		end)
		t76.items[p218] = nil
	end
end

do
	local function clear()
		for k in pairs(t76.items) do
			t76.drop(k)
		end

		if t76.gui then
			pcall(function()
				t76.gui:Destroy()
			end)
			t76.gui = nil
		end
	end

	t76.clear = clear
end

t76.any = function()
	local v1159 = v31("espPlayers") or v31("espPolice") or v31("espNpcs")

	return v1159 or v31("espPlot") or v31("espGuards")
end
t76.ORDER = {
	police = 1,
	player = 2,
	npc = 3,
	plot = 4,
	ripe = 5
}

do
	t76.step = function()
		if not t76.any() then
			if next(t76.items) then
				t76.clear()
			end

			return
		end

		local v1160 = t76.collect()
		local t83 = {}
		local v1162 = v49()
		local n24 = 0

		table.sort(v1160, function(p219, p220)
			return (t76.ORDER[p219.kind] or 6) < (t76.ORDER[p220.kind] or 6)
		end)

		for _, v in ipairs(v1160) do
			t83[v.inst] = true

			local v1166 = t76.items[v.inst]

			if v1166 and (v1166.kind ~= v.kind or not v1166.bb.Parent) then
				t76.drop(v.inst)
				v1166 = nil
			end

			if not v1166 then
				v1166 = t76.make(v)
				t76.items[v.inst] = v1166
			end

			local name = v.name

			if v31("espDistance") then
				if v1162 then
					local v1168 = v204(v.inst)

					if v1168 then
						name ..= "  " .. math.floor((v1168 - v1162.Position).Magnitude + 0.5) .. "m"
					end
				end
			end

			if v1166.tl.Text ~= name then
				v1166.tl.Text = name
			end

			local v1169 = v43(t3.espSize, 13)

			if v1166.tl.TextSize ~= v1169 then
				v1166.tl.TextSize = v1169
			end

			local enabled = false

			if v1166.canHl then
				n24 += 1
				enabled = n24 <= t76.MAX_HL
			end

			if v1166.hl.Enabled ~= enabled then
				v1166.hl.Enabled = enabled
			end
		end

		for k in pairs(t76.items) do
			if not t83[k] then
				t76.drop(k)
			end
		end
	end
end

local t84

t84 = {
	hooked = false,
	noclipped = {},
	key = function(p221)
		if UserInputService:GetFocusedTextBox() then
			return false
		end

		return UserInputService:IsKeyDown(p221)
	end,
	stepped = function(p222, p223)
		if not t2.alive then
			return
		end

		local v1173 = v51()
		local v1174 = v52()
		local v1175 = v49()

		if not v1173 or not v1174 or not v1175 then
			return
		end

		if v31("speedOn") and not (v31("fly") or v1174.Sit or not (v1174.Health > 0)) then
			local MoveDirection = v1174.MoveDirection
			local v1177 = v43(t3.speed, 30) - math.max(v1174.WalkSpeed, 0)

			if MoveDirection.Magnitude > 0.05 and v1177 > 0 then
				local v1178 = v54(MoveDirection).Unit * v1177 * math.min(p223 or 0.016666666666666666, 0.1)

				pcall(function()
					v1175.CFrame += v1178
				end)
			end
		end

		if v31("noclip") or v31("fly") then
			for _, child in ipairs(v1173:GetChildren()) do
				if child:IsA("BasePart") and child.CanCollide then
					t84.noclipped[child] = true
					child.CanCollide = false
				end
			end
		elseif next(t84.noclipped) then
			t84.unclip()
		end
	end
}

do
	t84.flyStep = function()
		if t2.alive then
			if v31("fly") then
				local v1181 = v49()
				local v1182 = v52()
				local CurrentCamera = workspace.CurrentCamera

				if not v1181 or not v1182 or not CurrentCamera or v1182.SeatPart or v1181.Anchored then
					return
				end

				local vector3 = Vector3.zero
				local CFrame_ = CurrentCamera.CFrame

				if t84.key(Enum.KeyCode.W) then
					vector3 += CFrame_.LookVector
				end

				if t84.key(Enum.KeyCode.S) then
					vector3 -= CFrame_.LookVector
				end

				if t84.key(Enum.KeyCode.D) then
					vector3 += CFrame_.RightVector
				end

				if t84.key(Enum.KeyCode.A) then
					vector3 -= CFrame_.RightVector
				end

				if t84.key(Enum.KeyCode.Space) then
					vector3 += Vector3.yAxis
				end

				if t84.key(Enum.KeyCode.LeftControl) then
					vector3 -= Vector3.yAxis
				end

				if vector3.Magnitude < 0.01 and v1182.MoveDirection.Magnitude > 0.01 then
					vector3 = v1182.MoveDirection
				end

				v1181.AssemblyLinearVelocity = vector3.Magnitude > 0.01 and vector3.Unit * v43(t3.flySpeed, 60) or Vector3.zero

				return
			end
		end
	end
end

do
	t84.unclip = function()
		local v1186, v1187, v1188 = pairs(t84.noclipped)
		local v1189 = geniter(v1186, v1187, v1188)
		local v1190

		repeat
			local v1191 = table.pack(v1189())

			if not v1191[1] then
				table.clear(t84.noclipped)

				return
			end

			v1190 = v1191[2]
		until v1190.Parent

		local exitTo

		repeat
			pcall(function()
				v1190.CanCollide = true
			end)
			exitTo = nil

			while true do
				local v1193 = table.pack(v1189())

				if not v1193[1] then
					break
				end

				v1190 = v1193[2]

				if v1190.Parent then
					exitTo = 1

					break
				end
			end
		until exitTo ~= 1

		table.clear(t84.noclipped)
	end
end

t84.hook = function()
	if t84.hooked then
		return
	end

	t84.hooked = true
	v34(RunService.Stepped, t84.stepped)
	v34(RunService.Heartbeat, t84.flyStep)
	v34(UserInputService.JumpRequest, function()
		if not v31("infJump") or UserInputService:GetFocusedTextBox() then
			return
		end

		local v1194 = v52()

		if v1194 and not (not (v1194.Health > 0) or v1194.Sit or v40("jumpGap", 0.2)) then
			task.defer(function()
				pcall(v1194.ChangeState, v1194, Enum.HumanoidStateType.Jumping)
			end)
		end
	end)
end

local t85

t85 = {
	mouseFree = false,
	bound = false,
	frame = function()
		if not t2.alive then
			return
		end

		if v31("fovOn") then
			local CurrentCamera = workspace.CurrentCamera

			if CurrentCamera then
				local fieldOfView = math.clamp((t85.baseFov or 70) + v43(t3.fov, 15), 1, 120)

				if math.abs(CurrentCamera.FieldOfView - fieldOfView) > 0.05 then
					CurrentCamera.FieldOfView = fieldOfView
				end
			end
		end
	end
}

do
	t85.sync = function()
		local v1198 = v31("fovOn")

		if v1198 and not t85.bound then
			t85.bound = true

			local CurrentCamera = workspace.CurrentCamera

			t85.baseFov = CurrentCamera and CurrentCamera.FieldOfView or 70
			pcall(function()
				RunService:BindToRenderStep("NEOX_NS_Cam", Enum.RenderPriority.Last.Value + 3, t85.frame)
			end)
		elseif not v1198 and t85.bound then
			t85.bound = false
			pcall(function()
				RunService:UnbindFromRenderStep("NEOX_NS_Cam")
			end)

			local CurrentCamera = workspace.CurrentCamera

			if CurrentCamera and t85.baseFov then
				CurrentCamera.FieldOfView = t85.baseFov
			end
		end
	end
end

local t86 = {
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

		if v31("fullBright") then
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

		if v31("fullBright") or v31("noFog") then
			Lighting.FogEnd = 1000000
			Lighting.FogStart = 1000000

			for _, child in ipairs(Lighting:GetChildren()) do
				if child:IsA("Atmosphere") and child.Density ~= 0 then
					child.Density = 0
				end
			end
		end
	end
}

do
	t86.sync = function()
		local v1206 = v31("fullBright") or v31("noFog")

		if v1206 and not t86.bound then
			t86.bound = true
			t86.saved = {}

			for _, prop in ipairs(t86.PROPS) do
				t86.saved[prop] = Lighting[prop]
			end

			t86.atmo = {}

			for _, child in ipairs(Lighting:GetChildren()) do
				if child:IsA("Atmosphere") then
					t86.atmo[child] = child.Density
				end
			end

			pcall(function()
				RunService:BindToRenderStep("NEOX_NS_Light", Enum.RenderPriority.Last.Value + 2, t86.frame)
			end)

			if not t86.beat then
				t86.beat = true
				v34(RunService.Heartbeat, function()
					if t86.bound then
						t86.frame()
					end
				end)
			end
		elseif not v1206 and t86.bound then
			t86.bound = false
			pcall(function()
				RunService:UnbindFromRenderStep("NEOX_NS_Light")
			end)

			local pairs_ = pairs
			local saved = t86.saved or {}

			for k, v in pairs_(saved) do
				pcall(function()
					Lighting[k] = v
				end)
			end

			local pairs_2 = pairs
			local atmo = t86.atmo or {}

			for k, v in pairs_2(atmo) do
				if k.Parent then
					k.Density = v
				end
			end

			t86.saved = nil
			t86.atmo = nil
		end
	end
end

local t87 = {
	track = function()
		local v1220 = t24.money()

		if t2.money0 == nil and v42("Money") ~= nil then
			t2.money0 = v1220
			t2.lastMoney = v1220
		end

		if t2.lastMoney then
			if t2.lastMoney < v1220 then
				local stats = t2.stats

				stats.earned += v1220 - t2.lastMoney
			end

			t2.lastMoney = v1220
		end
	end,
	session = function()
		local stats = t2.stats
		local t88 = {
			"Time Played: " .. v44(os.clock() - t2.startClock),
			"Money Now: $" .. v208(t24.money()),
			"Money Earned: $" .. v208(stats.earned),
			"Fish Caught: " .. stats.caught,
			"Perfect Reels: " .. stats.perfect,
			"Fish Lost: " .. stats.lost,
			"Common: " .. stats.common .. "   Uncommon: " .. stats.uncommon .. "   Rare: " .. stats.rarefish,
			"Epic: " .. stats.epic .. "   Legendary: " .. stats.legendary,
			"Gold Fish: " .. stats.gold .. "   Rainbow Fish: " .. stats.rainbow,
			"Put In Bucket: " .. stats.bucketed,
			"Illegal Fish Released: " .. stats.illegal,
			"Other Fish Released: " .. stats.released,
			"Times Sold: " .. stats.sold .. "  ($" .. v208(stats.soldCash) .. ")",
			"Crops Harvested: " .. stats.harvested,
			"Seeds Planted: " .. stats.planted,
			"Seeds Bought: " .. stats.seeds,
			"Vegetable Sales: " .. stats.veggies,
			"Rewards Claimed: " .. stats.claims,
			"Quests Claimed: " .. stats.quests,
			"Raft Upgrades: " .. stats.upgrades,
			"Rods Bought: " .. stats.rods,
			"Shop Items Bought: " .. stats.bought,
			"Meals Eaten: " .. stats.meals,
			"Boost Cards Used: " .. stats.cards,
			"Rebirths: " .. stats.rebirths,
			"Teleports: " .. stats.teleports
		}

		return table.concat(t88, "\n")
	end,
	server = function()
		local n25 = 0

		pcall(function()
			n25 = math.floor(LocalPlayer:GetNetworkPing() * 1000)
		end)

		local v1252 = "Players: " .. #Players:GetPlayers() .. " / " .. Players.MaxPlayers
		local v1253 = "Ping: " .. n25 .. " ms"
		local v1254 = "Server Age: " .. v44(workspace.DistributedGameTime)
		local v1255 = string.sub(game.JobId, 1, 18)
		local v1256 = #game.JobId > 18 and "..." or ""
		local t89 = {
			v1252,
			v1253,
			v1254,
			"Job Id: " .. v1255 .. v1256
		}

		return table.concat(t89, "\n")
	end,
	me = function()
		local v1257 = v43(v42("WantedStars"), 0)
		local v1259 = "Money: $" .. v208(t24.money())
		local v1260 = "Rebirths: " .. v43(v42("Rebirths"), 0)
		local v1261 = "Raft Level: " .. tostring(v42("RaftLevel") or "?")
		local v1262 = "Rod Level: " .. t36.rodLevel()
		local v1263 = "Bucket: " .. t36.bucketText()
		local wanted = v1257 > 0

		if wanted then
			wanted = v1257 .. " star" .. (v1257 == 1 and "" or "s")
		end

		wanted = wanted or "No"

		local t90 = {
			v1259,
			v1260,
			v1261,
			v1262,
			v1263,
			"Wanted: " .. wanted
		}

		return table.concat(t90, "\n")
	end
}

t16 = {
	request = function()
		return type(request) == "function" and request or type(http_request) == "function" and http_request or type(syn) == "table" and syn.request or nil
	end,
	send = function(p224, p225, p226, p227)
		local v1265 = p227 or {}
		local v1266 = tostring(t3.webhook or "")

		if not v1266:match("^https://") then
			return false, "Paste your Discord webhook link first."
		end

		local v1267 = t16.request()

		if not v1267 then
			return false, "Your executor can't send webhooks."
		end

		local t91 = {
			title = p224,
			description = p225,
			color = p226 or 9133302,
			author = {
				name = LocalPlayer.DisplayName .. " (@" .. LocalPlayer.Name .. ")"
			},
			thumbnail = {
				url = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. LocalPlayer.UserId .. "&width=150&height=150&format=png"
			},
			footer = {
				text = "NEOX HUB | Native Southerner"
			},
			timestamp = DateTime.now():ToIsoDate()
		}

		if v1265.fields then
			t91.fields = v1265.fields
		end

		local t92 = {
			embeds = { t91 }
		}
		local v1270 = tostring(t3.pingId or ""):gsub("%D", "")

		if v1265.ping and v31("hookPing") and #v1270 > 5 then
			t92.content = "<@" .. v1270 .. ">"
		end

		local ok, result = pcall(v1267, {
			Url = v1266,
			Method = "POST",
			Headers = {
				["Content-Type"] = "application/json"
			},
			Body = HttpService:JSONEncode(t92)
		})

		if ok then
			return true
		end

		return false, tostring(result)
	end
}
t16.event = function(p228, p229, p230, p231)
	if v31(p228) then
		t16.send(p229, p230, p231)
	end
end
t16.COLORS = {
	Common = 10265519,
	Uncommon = 2278750,
	Rare = 3900150,
	Epic = 11032055,
	Legendary = 16096779,
	Illegal = 15680580
}
t16.catch = function(p232, p233, p234)
	local t93 = {}

	if v31("hookMutation") and (p232.mutation == "Gold" or p232.mutation == "Rainbow") then
		table.insert(t93, p232.mutation .. " Fish")
	end

	if t3.hookRarities then
		if t3.hookRarities[p233] then
			table.insert(t93, p233 .. " Fish")
		end
	end

	if t3.hookSpecies and next(t3.hookSpecies) then
		if not t36.nameToId then
			t36.speciesNames()
		end

		for k in pairs(t3.hookSpecies) do
			if t36.nameToId[k] == p232.species then
				table.insert(t93, "Wanted Fish")

				break
			end
		end
	end

	if v31("hookHeavy") and p234 and v43(t3.hookKg, 30) <= p234 then
		table.insert(t93, "Heavy Fish")
	end

	local v1275 = #t93 > 0

	if not v1275 and v31("hookAll") then
		table.insert(t93, "Catch")
	end

	if #t93 == 0 then
		return
	end

	local v1276 = p232.mutation == "Gold" and 16436245 or p232.mutation == "Rainbow" and 15485081 or t16.COLORS[p233] or 9133302
	local v1277 = tonumber(p232.price or p232.value or p232.sell)
	local t94 = {
		{
			name = "Fish",
			value = t26.pretty(p232.species or "Fish"),
			inline = true
		},
		{
			name = "Rarity",
			value = p233,
			inline = true
		},
		{
			name = "Mutation",
			value = tostring(p232.mutation or "Normal"),
			inline = true
		},
		{
			name = "Weight",
			value = p234 and string.format("%.1f kg", p234) or "Unknown",
			inline = true
		},
		{
			name = "Caught This Session",
			value = tostring(t2.stats.caught),
			inline = true
		},
		{
			name = "Money",
			value = "$" .. v208(t24.money()),
			inline = true
		}
	}

	if v1277 then
		table.insert(t94, 4, {
			name = "Value",
			value = "$" .. v208(v1277),
			inline = true
		})
	end

	t16.send(table.concat(t93, " + ") .. "!", "**" .. LocalPlayer.DisplayName .. "** caught a **" .. t36.label(p232) .. "**", v1276, {
		fields = t94,
		ping = v1275
	})
end
t16.progressText = function()
	return "**Player:** " .. tostring(LocalPlayer.DisplayName) .. "\n" .. t87.session():gsub("([^\n]+): ", "**%1:** ")
end

local t101 = {
	lastReport = os.clock(),
	stars = nil,
	jailed = nil
}

do
	t101.legal = function()
		local v1286 = v43(v42("WantedStars"), 0)
		local jailed = v42("Jailed") == true or v42("InJail") == true

		if t101.stars ~= nil and t101.stars < v1286 then
			task.spawn(t16.event, "hookWanted", "Wanted!", "**" .. LocalPlayer.DisplayName .. "** is now wanted (" .. v1286 .. " star" .. (v1286 == 1 and "" or "s") .. ").", 15680580)
		end

		if t101.jailed == false then
			if jailed then
				task.spawn(t16.event, "hookWanted", "Arrested", "**" .. LocalPlayer.DisplayName .. "** got arrested and sent to jail.", 15680580)
			end
		end

		t101.stars = v1286
		t101.jailed = jailed
	end
end

t101.unstick = function()
	if not v31("autoFix") or not v31("autoFish") or t36.busy then
		return
	end

	if os.clock() - (t36.progressAt or os.clock()) < 150 then
		return
	end

	t36.progressAt = os.clock()
	t36.note = "Fishing looked stuck, fixing it"
	task.spawn(function()
		pcall(t26.invoke, "CancelCast", 5)
		pcall(t26.fire, "FishCharge", false)

		local v1288 = v52()

		if v1288 then
			pcall(v1288.UnequipTools, v1288)
		end

		t30.owner = nil
		task.wait(0.5)

		local v1289, v1290, v1291 = t36.target()

		if v1289 then
			if v1291 == "raft" then
				t31.place(v1289, v1289 + v1290 * 10)
			else
				t31.back(t36.spot)
			end
		end

		t36.equip()
	end)
end

do
	t101.step = function()
		t87.track()
		t101.legal()
		t101.unstick()

		if v31("hookReport") then
			local v1292 = os.clock() - t101.lastReport

			if v43(t3.hookEvery, 30) * 60 <= v1292 then
				t101.lastReport = os.clock()
				task.spawn(t16.send, "Progress Report", t16.progressText(), 9133302)
			end
		end

		if t9.active() and not v40("hideSweep", 2) then
			task.spawn(t9.sweep)
		end
	end
end

t20 = {
	note = "Running",
	startedAt = nil,
	onStop = nil,
	reason = nil,
	lastHold = nil,
	near = function(p235, p236)
		local v1293 = v49()

		if not v1293 then
			return nil
		end

		local v1294
		local v1295 = p236

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer and p235(player) then
				local HumanoidRootPart = player.Character and player.Character:FindFirstChild("HumanoidRootPart")

				if HumanoidRootPart then
					local Magnitude = (HumanoidRootPart.Position - v1293.Position).Magnitude

					if Magnitude <= v1295 then
						v1294 = player
						v1295 = Magnitude
					end
				end
			end
		end

		return v1294, v1295
	end,
	maybeHop = function()
		if v31("hopNearby") and t20.anyOn() and not v40("safetyHop", 30) then
			v39("Farm Safety", "Someone came close, switching servers...", "Warning")
			task.spawn(function()
				if not v109(false) then
					v39("Farm Safety", "No other server found.", "Warning")
				end
			end)
		end
	end
}

do
	t20.hold = function()
		if v31("pausePolice") then
			local v1300, v1301 = t20.near(t76.isPolice, v43(t3.policeRange, 80))

			if v1300 then
				t20.lastHold = "Police nearby (" .. math.floor(v1301 or 0) .. "m)"
				t20.maybeHop()

				return t20.lastHold
			end
		end

		if v31("pausePlayers") then
			local v1302, v1303 = t20.near(function()
				return true
			end, v43(t3.playerRange, 40))

			if v1302 then
				t20.lastHold = v1302.DisplayName .. " is nearby (" .. math.floor(v1303 or 0) .. "m)"
				t20.maybeHop()

				return t20.lastHold
			end
		end

		t20.lastHold = nil

		return nil
	end
end

t20.anyOn = function()
	return v31("autoFish") or v31("autoSell") or v31("autoHarvest") or v31("autoPlant") or v31("autoUproot") or v31("autoVeg") or v31("autoFood") or v31("autoFruit") or v31("autoCoins")
end
t20.step = function()
	if not t20.anyOn() then
		t20.startedAt = nil

		return
	end

	t20.startedAt = t20.startedAt or os.clock()

	local reason
	local ok = not (not not v31("goalOn") and v43(t3.goalMoney, 0) > 0)

	if not ok then
		local v1306 = t24.money()

		ok = not (v43(t3.goalMoney, 0) <= v1306)
	end

	if ok then
		if v31("timerOn") then
			local v1307 = os.clock() - t20.startedAt

			if v43(t3.timerMinutes, 60) * 60 <= v1307 then
				reason = "Farm timer finished (" .. v43(t3.timerMinutes, 60) .. " min)"
			end
		end
	else
		reason = "You reached your money goal of $" .. v208(t3.goalMoney)
	end

	if reason and t20.onStop then
		t20.reason = reason
		t20.startedAt = nil
		t20.onStop(reason)
	end
end

do
	t20.speedText = function()
		local stats = t2.stats
		local v1309 = math.max((os.clock() - t2.startClock) / 3600, 0.016666666666666666)
		local v1310 = stats.earned / v1309
		local t102 = {
			"Money Per Hour: $" .. v208(v1310),
			"Fish Per Hour: " .. math.floor(stats.caught / v1309 + 0.5),
			"Perfect Reel Rate: " .. (stats.caught + stats.lost > 0 and math.floor(stats.perfect / math.max(stats.perfect + stats.lost, 1) * 100 + 0.5) or 0) .. "%",
			"Average Sale: $" .. v208(stats.sold > 0 and stats.soldCash / stats.sold or 0)
		}

		if v31("goalOn") and v43(t3.goalMoney, 0) > 0 then
			local v1316 = v43(t3.goalMoney, 0) - t24.money()

			if v1316 <= 0 then
				table.insert(t102, "Money Goal: Reached")
			elseif v1310 > 0 then
				table.insert(t102, "Money Goal: $" .. v208(v1316) .. " left (about " .. v44(v1316 / v1310 * 3600) .. ")")
			else
				table.insert(t102, "Money Goal: $" .. v208(v1316) .. " left")
			end
		end

		if v31("timerOn") and t20.startedAt then
			table.insert(t102, "Timer: " .. v44(math.max(v43(t3.timerMinutes, 60) * 60 - (os.clock() - t20.startedAt), 0)) .. " left")
		end

		local v1317 = t102
		local lastHold = t20.lastHold

		table.insert(v1317, "Safety: " .. (lastHold and "Paused, " .. t20.lastHold or (v31("pausePolice") or v31("pausePlayers")) and "Watching" or "Off"))

		if t20.reason then
			table.insert(t102, "Last Stop: " .. t20.reason)
		end

		return table.concat(t102, "\n")
	end
end

local t103 = {
	part = nil,
	refilling = false,
	HIGH = 42
}

do
	t103.ray = function(p237, p238)
		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude

		local filterDescendantsInstances = { v51() }

		if t103.part then
			table.insert(filterDescendantsInstances, t103.part)
		end

		raycastParams.FilterDescendantsInstances = filterDescendantsInstances
		raycastParams.RespectCanCollide = true

		return workspace:Raycast(p237, Vector3.new(0, -p238, 0), raycastParams)
	end
end

do
	t103.overLand = function(p239)
		local v1322 = t103.ray(Vector3.new(p239.X, math.max(p239.Y, 60), p239.Z), 120)

		return v1322 ~= nil and v1322.Position.Y > -1.5
	end
end

t103.step = function()
	if not v31("walkWater") then
		if t103.part then
			t103.part:Destroy()
			t103.part = nil
		end

		return
	end

	local v1323 = v49()
	local v1324 = v52()

	if v1323 and not (v1323.Anchored or not not v1324 and v1324.SeatPart) then
		if not (os.clock() < (t103.pauseUntil or 0)) then
			if not t103.part or not t103.part.Parent then
				local Part = Instance.new("Part")

				Part.Name = "NS_WaterFloor"
				Part.Anchored = true
				Part.CanCollide = true
				Part.CanQuery = false
				Part.CanTouch = false
				Part.Transparency = 1
				Part.Size = Vector3.new(16, 1, 16)
				Part.Parent = workspace
				t103.part = Part
			end

			local Position = v1323.Position

			if t103.overLand(Position) or UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) and not UserInputService:GetFocusedTextBox() then
				t103.part.CFrame = CFrame.new(Position.X, -500, Position.Z)

				return
			end

			local HIGH = t103.HIGH

			if Position.Y < HIGH then
				local v1328 = v52()
				local v1329 = (v1328 and v1328.HipHeight or 2) + v1323.Size.Y / 2 + 0.2

				pcall(function()
					v51():PivotTo(CFrame.new(Position.X, HIGH + v1329, Position.Z) * v1323.CFrame.Rotation)
					v1323.AssemblyLinearVelocity = Vector3.zero
				end)
			end

			t103.part.CFrame = CFrame.new(Position.X, HIGH - 0.5, Position.Z)

			return
		end
	end

	if t103.part then
		t103.part.CFrame = CFrame.new(0, -500, 0)
	end
end
t103.left = function()
	local v1330 = v43(v42("SwimMax"), 6)

	if v1330 <= 0 then
		v1330 = 6
	end

	local SwimAt = v42("SwimAt")
	local SwimUsed = v42("SwimUsed")

	if type(SwimAt) == "number" and type(SwimUsed) == "number" then
		return v1330 - (SwimUsed + v43(v42("SwimRate"), 0) * math.max(0, workspace:GetServerTimeNow() - SwimAt))
	end

	local SwimLeft = v42("SwimLeft")

	return type(SwimLeft) == "number" and SwimLeft or v1330
end
t103.safeSpot = function()
	local v1334 = v49()
	local u1335
	local huge = math.huge

	local function v1337(p240)
		if p240 and v1334 then
			local Magnitude = (p240 - v1334.Position).Magnitude

			if Magnitude < huge then
				u1335 = p240
				huge = Magnitude
			end
		end
	end

	local v1339 = t19.plot()
	local Raft = v1339 and v1339:FindFirstChild("Raft")
	local Walk_Walkway = Raft and Raft:FindFirstChild("Collision") and Raft.Collision:FindFirstChild("Walk_Walkway")

	if Walk_Walkway and Walk_Walkway:IsA("BasePart") then
		v1337(Walk_Walkway.Position + Vector3.new(0, Walk_Walkway.Size.Y / 2, 0))
	end

	for _, v in ipairs(t34.LIST) do
		v1337(t34.where(v))
	end

	return u1335
end
t103.refillStep = function()
	if not v31("autoOxygen") or t103.refilling then
		return
	end

	if v42("SwimWet") ~= true or t103.left() > 2.2 or not t24.alive() then
		return
	end

	local v1344 = t103.safeSpot()

	if not v1344 then
		return
	end

	t103.refilling = true

	local v1345 = t31.saveHere()

	t31.near(v1344, 3)

	local now = os.clock()

	task.wait(0.6)

	while os.clock() - now < 6 do
		if v42("SwimWet") == true then
			task.wait(0.2)

			continue
		elseif v43(v42("SwimUsed"), 0) > 0.3 then
			task.wait(0.2)

			continue
		end

		break
	end

	task.wait(0.3)

	if v1345 then
		t31.back(v1345)
	end

	t103.refilling = false
end

local t104 = {
	last = 0,
	step = function()
		if not v31("autoEscape") then
			return
		end

		local CuffTugRole = v42("CuffTugRole")

		if CuffTugRole ~= "thief" and CuffTugRole ~= "officer" then
			return
		end

		if v42("CuffTugGame") == "pull" then
			return
		end

		local CuffTugTap = t26.remote("CuffTugTap")

		if CuffTugTap then
			for i = 1, 3 do
				pcall(CuffTugTap.FireServer, CuffTugTap)
				task.wait(0.06)
			end
		end
	end
}

t23 = {
	prev = {},
	vote = nil,
	voted = {},
	coins = 0,
	votes = 0,
	gifts = 0,
	note = "Idle"
}

do
	t23.LIST = {
		{
			key = "loy",
			name = "Loy Krathong Festival",
			on = function()
				return ReplicatedStorage:GetAttribute("LoyKrathongLive") == true or ReplicatedStorage:GetAttribute("LoyKrathongOn") == true
			end
		},
		{
			key = "gold",
			name = "Durian Gold",
			on = function()
				return ReplicatedStorage:GetAttribute("DurianGoldOn") == true
			end
		},
		{
			key = "climb",
			name = "Durian Climb",
			on = function()
				return ReplicatedStorage:GetAttribute("DurianClimbOn") == true
			end
		},
		{
			key = "parade",
			name = "Parade Truck",
			on = function()
				local AdminVehicles = workspace:FindFirstChild("AdminVehicles")

				return AdminVehicles ~= nil and AdminVehicles:FindFirstChild("ParadeTruck") ~= nil
			end
		},
		{
			key = "vote",
			name = "Server Vote",
			on = function()
				local vote = t23.vote
				local v1353 = vote ~= nil and vote.op == "tally"

				if v1353 then
					v1353 = os.clock() < (vote.endsAt or 0)
				end

				return v1353
			end
		},
		{
			key = "night",
			name = "Night (Rainbow Fruit Chance)",
			on = function()
				return t23.isNight()
			end
		}
	}
end

t23.isNight = function()
	local DayNight = t26.mod("DayNight")

	if type(DayNight) == "table" and type(DayNight.isNight) == "function" then
		local ok, result = pcall(DayNight.isNight)

		if ok and type(result) == "boolean" then
			return result
		end
	end

	local ClockTime = Lighting.ClockTime

	return ClockTime >= 18 or ClockTime < 6
end
t23.clockText = function()
	local ClockTime = Lighting.ClockTime
	local v1359 = math.floor(ClockTime)
	local v1360 = math.floor((ClockTime - v1359) * 60)

	return string.format("%02d:%02d", v1359, v1360)
end
t23.isOn = function(p241)
	local ok, result = pcall(p241.on)

	return ok and result == true
end
t23.statusText = function()
	local t105 = {}

	for _, v in ipairs(t23.LIST) do
		local v1366 = t23.isOn(v)
		local s5 = ""

		if v.key == "vote" and v1366 then
			s5 = "  (" .. math.max(0, math.floor((t23.vote.endsAt or 0) - os.clock())) .. "s left)"
		elseif v.key == "night" then
			s5 = "  (" .. t23.clockText() .. ")"
		end

		table.insert(t105, v.name .. ": " .. (v1366 and "LIVE" or "Off") .. s5)
	end

	local attribute = ReplicatedStorage:GetAttribute("OrchardSeasonEndsAt")

	if type(attribute) == "number" then
		local v1369 = attribute - workspace:GetServerTimeNow()

		table.insert(t105, "Orchard Season: " .. (v1369 > 0 and "ends in " .. v44(v1369) or "over"))
	end

	table.insert(t105, "Coins Collected: " .. t23.coins .. "   Votes: " .. t23.votes .. "   Vote Gifts: " .. t23.gifts)
	table.insert(t105, "Now: " .. t23.note)

	return table.concat(t105, "\n")
end
t23.step = function()
	for _, v in ipairs(t23.LIST) do
		local v1372 = t23.isOn(v)
		local v1373 = t23.prev[v.key]

		t23.prev[v.key] = v1372

		if v1372 and v1373 == false then
			if v31("eventAlerts") then
				v39("Event Started", v.name .. " is live now!", "Success")
			end

			if v31("eventHook") then
				task.spawn(t16.send, "Event Started", "**" .. v.name .. "** just started in " .. LocalPlayer.DisplayName .. "'s server.", 16096779)
			end
		end
	end
end

do
	t23.voteRemote = function()
		local EventVoteAction = t26.remote("EventVoteAction")

		return EventVoteAction and EventVoteAction:IsA("RemoteEvent") and EventVoteAction or nil
	end
end

do
	t23.onVote = function(p242)
		if type(p242) ~= "table" or type(p242.op) ~= "string" then
			return
		end

		if p242.op == "gift" then
			if p242.capped ~= true then
				t23.gifts += 1
				t23.note = "Got a vote gift"

				if v31("eventAlerts") then
					v39("Server Vote", "You got a vote gift!", "Success")
				end
			end

			return
		end

		if p242.op == "end" then
			if t23.vote and t23.vote.id == p242.id then
				t23.vote = nil
			end

			return
		end

		if p242.op == "tally" or p242.op == "result" then
			t23.vote = {
				id = p242.id,
				op = p242.op,
				endsAt = os.clock() + v43(p242.secondsLeft, 0)
			}

			if p242.op == "tally" and v31("autoVote") and type(p242.id) == "string" and not t23.voted[p242.id] and p242.mine ~= 1 and p242.mine ~= 2 then
				t23.voted[p242.id] = true

				local v1375 = t3.voteSide == "Second Option" and 2 or 1

				task.delay(0.5 + math.random() * 1.5, function()
					local v1376 = t23.voteRemote()

					if v1376 and v31("autoVote") then
						pcall(v1376.FireServer, v1376, v1375)
						t23.votes += 1
						t23.note = "Voted in a server vote"
					end
				end)
			end
		end
	end
end

t23.hookVote = function()
	if t23.voteHooked then
		return
	end

	local v1377 = t23.voteRemote()

	if not v1377 then
		return
	end

	t23.voteHooked = true
	v34(v1377.OnClientEvent, t23.onVote)
	pcall(v1377.FireServer, v1377, "hello")
end
t23.coinParts = function()
	local LoyKrathongLive_Local = workspace:FindFirstChild("LoyKrathongLive_Local")
	local v1379 = v49()
	local t106 = {}
	local children = LoyKrathongLive_Local and LoyKrathongLive_Local:GetChildren() or {}

	for _, child in ipairs(children) do
		if child:IsA("BasePart") and string.match(child.Name, "^Coin%d+$") then
			table.insert(t106, child)
		end
	end

	if v1379 then
		table.sort(t106, function(p243, p244)
			return (p243.Position - v1379.Position).Magnitude < (p244.Position - v1379.Position).Magnitude
		end)
	end

	return t106
end
t23.coinStep = function()
	if not v31("autoCoins") then
		return
	end

	local v1384 = v52()

	if not t24.alive() or t24.blocked() or t36.busy or v1384 and v1384.SeatPart or t20 and t20.hold() then
		return
	end

	local v1385 = t23.coinParts()

	if #v1385 == 0 then
		return
	end

	if not t30.take("coins") then
		return
	end

	local v1386 = t31.saveHere()

	t23.note = "Collecting " .. #v1385 .. " floating coins"
	pcall(function()
		for i, v in ipairs(v1385) do
			if i > 30 or not v31("autoCoins") or not t2.alive then
				break
			end

			if v.Parent then
				t103.pauseUntil = os.clock() + 2

				local v1389 = v49()

				pcall(function()
					v51():PivotTo(CFrame.new(v.Position + Vector3.new(0, 2.5, 0)))

					if v1389 then
						v1389.AssemblyLinearVelocity = Vector3.zero
					end
				end)

				local now = os.clock()

				while v.Parent and os.clock() - now < 1.2 do
					task.wait(0.1)
				end

				if not v.Parent then
					t23.coins += 1
				end
			end
		end
	end)
	t103.pauseUntil = 0

	if v1386 then
		t31.back(v1386)
	end

	t30.free("coins")
	t23.note = "Idle"
end
t23.takeKrathongMoney = function()
	local LoyKrathongAction = t26.invoke("LoyKrathongAction", 8, "Take", "all")

	return t26.ok(LoyKrathongAction), t26.why(LoyKrathongAction)
end
t23.goldSpot = function()
	local CollectionService2 = game:GetService("CollectionService")

	for _, v in ipairs({
		"DurianGoldRing",
		"DurianGoldBoard"
	}) do
		for _, v2 in ipairs(CollectionService2:GetTagged(v)) do
			local v1397 = v204(v2)

			if v1397 then
				return v1397
			end
		end
	end

	local DurianGoldHouse = workspace:FindFirstChild("DurianGoldHouse", true)

	return DurianGoldHouse and v204(DurianGoldHouse) or nil
end
t23.riverSpot = function()
	return Vector3.new(160, 3, 372)
end

local t107

t107 = {
	gui = nil,
	body = nil,
	remove = function()
		if t107.gui then
			t107.gui:Destroy()
			t107.gui = nil
			t107.body = nil
		end
	end
}
t107.build = function()
	if t107.gui then
		return
	end

	local ScreenGui = Instance.new("ScreenGui")

	ScreenGui.Name = "NS_NeoxInfo"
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
	local u1409 = false
	local u1410
	local u1411

	Frame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			local Position = Frame.Position
			local Position2 = input.Position

			u1409 = true
			u1410 = Position
			u1411 = Position2
		end
	end)
	Frame.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			u1409 = false
		elseif input.UserInputType == Enum.UserInputType.Touch then
			u1409 = false

			return
		end
	end)
	table.insert(t4, UserInputService2.InputChanged:Connect(function(input)
		if u1409 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local v1414 = input.Position - u1411

			Frame.Position = UDim2.new(u1410.X.Scale, u1410.X.Offset + v1414.X, u1410.Y.Scale, u1410.Y.Offset + v1414.Y)
		end
	end))
	t107.gui = ScreenGui
	t107.body = TextLabel2
end

do
	t107.step = function()
		if not t107.body then
			return
		end

		t107.body.Text = table.concat({
			"Money: $" .. v208(t24.money()) .. "   Earned: $" .. v208(t2.stats.earned),
			"Fishing: " .. t36.note,
			"Bucket: " .. t36.bucketText() .. "   Rod: " .. t36.rodLevel(),
			"Caught: " .. t2.stats.caught .. "   Perfect: " .. t2.stats.perfect .. "   Lost: " .. t2.stats.lost,
			"Selling: " .. t17.note,
			"Garden: " .. t19.note,
			"Orchard: " .. t74.note,
			"Time: " .. v44(os.clock() - t2.startClock)
		}, "\n")
	end
end

do
	t107.sync = function(p245)
		if p245 then
			t107.build()
			v36("Overlay", 0.5, t107.step)
		else
			v38("Overlay")
			t107.remove()
		end
	end
end

local function v1415()
	if t9.active() then
		v36("HideSweep", 2, t9.sweep)
	else
		v38("HideSweep")
	end
end
local function v1416(p246)
	local t108 = {}

	if type(p246) == "table" then
		for k, v in pairs(p246) do
			if type(k) == "number" then
				t108[tostring(v)] = true
			elseif v then
				t108[tostring(k)] = true
			end
		end
	elseif type(p246) == "string" and p246 ~= "" then
		t108[p246] = true
	end

	return t108
end
local function v1420()
	local t109 = {}

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then
			table.insert(t109, player.DisplayName .. " (@" .. player.Name .. ")")
		end
	end

	if #t109 == 0 then
		t109 = { "No other players" }
	end

	return t109
end

local v1424, v1425, v1426, v1427

do
	local function v1428(p247)
		for _, player in ipairs(Players:GetPlayers()) do
			if p247 == player.DisplayName .. " (@" .. player.Name .. ")" then
				return player
			end
		end

		return nil
	end

	do
		local function v1431()
			if not t2.alive then
				return
			end

			t2.alive = false
			table.clear(t5)
			pcall(t107.remove)
			pcall(t76.clear)
			pcall(t84.unclip)
			pcall(t74.hold, false)
			pcall(function()
				t3.walkWater = false
				t103.step()
			end)
			pcall(function()
				t26.fire("FishCharge", false)
			end)
			pcall(function()
				t3.fovOn = false
				t85.sync()
			end)
			pcall(function()
				t3.fullBright = false
				t3.noFog = false
				t86.sync()
			end)
			pcall(v94, false)
			pcall(t7.apply, false)
			pcall(t9.clear)

			if t2.fpsSet then
				v125(0)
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
			v19.NEOX_NS_Unload = nil
		end

		v1424 = v20:CreateWindow({
			Title = "NEOX HUB",
			Subtitle = "Native Southerner",
			Keybind = "RightControl",
			Size = UDim2.fromOffset(720, 480),
			ResetOnUnload = true,
			ErrorNotifications = false,
			Loading = {
				Title = "NEOX HUB",
				Text = "Loading Native Southerner"
			},
			ConfigurationSaving = {
				Enabled = true,
				FolderName = "NEOX HUB",
				FileName = "NativeSoutherner",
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
		v19.NEOX_NS_Unload = function()
			v1431()
			pcall(function()
				v20:Destroy()
			end)
		end
		pcall(function()
			v20:OnUnload(v1431)
		end)
	end

	pcall(function()
		v1424:HeaderButton({
			Icon = "discord",
			Tooltip = "Copy Discord invite",
			Callback = function()
				v20:Copy("https://neoxsoftworks.eu/discord")
			end
		})
	end)
	v1425 = function(p248, p249)
		task.spawn(function()
			local ok, result = pcall(p249)

			if not ok then
				v39("NEOX HUB", p248 .. " failed to load: " .. tostring(result), "Error")
			end
		end)
	end

	local function v1436(p250, p251)
		task.spawn(function()
			local ok, result = pcall(p251)

			if not ok then
				v39("NEOX HUB", p250 .. " section failed: " .. tostring(result), "Error")
			end
		end)
	end

	v1426 = function(p252)
		if type(p252) == "table" then
			return p252[1]
		end

		return p252
	end

	local function v1439()
		if v31("autoHarvest") or v31("autoPlant") or v31("autoUproot") or v31("autoVeg") then
			v36("Garden", 2, t19.step)
		else
			v38("Garden")
		end
	end

	local v1440

	do
		v1440 = function()
			if v31("autoDaily") then
				v36("Rewards", 5, t62.step)
			else
				if v31("autoQuests") or v31("autoBook") or v31("autoQ3") or v31("autoRaft") or v31("autoRebirth") or v31("autoSeaCards") or v31("autoLandCards") then
					v36("Rewards", 5, t62.step)

					return
				end

				v38("Rewards")
			end
		end
	end

	local v1441

	do
		v1441 = function(p253, p254, p255, p256)
			local v1442 = v39
			local v1443 = p253
			local v1444 = p254 and (p256 or "Done.")

			if not v1444 then
				v1444 = tostring(p255 or "Something went wrong.")
			end

			v1442(v1443, v1444, p254 and "Success" or "Warning")
		end
	end

	v1427 = function()
		for _, v in ipairs(t12) do
			if type(v) == "table" and v.Value == true and type(v.Set) == "function" then
				pcall(v.Set, v, false)
			end
		end

		t36.note = "Idle"
	end
	t20.onStop = function(p257)
		v1427()
		v39("Auto Farm", p257 .. ". Every auto feature is now off.", "Success")

		if t3.hookStop then
			task.spawn(t16.send, "Farm Stopped", "**" .. LocalPlayer.DisplayName .. "**: " .. p257 .. "\nMoney: $" .. v208(t24.money()), 2278750)
		end
	end

	local function v1447(p258)
		p258:Section("Auto Fish")
		v1436("Auto Fish", function()
			t14.autoFish = v182(p258, "Auto Fish (Perfect Reel Every Time)", "AutoFish", 0.2, t36.step, function(p259)
				local autoFish = t3.autoFish

				t3.autoFish = p259

				if not p259 then
					t36.note = "Idle"

					if autoFish then
						task.spawn(pcall, t26.fire, "FishCharge", false)
					end
				end
			end)
			v184(p258, "Cast Power (%)", "CastPower", 10, 100, 100, 5, v177("castPower"))
			v126(v191(p258, "Fishing Status", "Checking..."), t36.statusText, 0.5)
		end)
		p258:Section("Blatant")
		v1436("Blatant", function()
			v180(p258, "Fast Reel (As Fast As The Game Allows)", "FastReel", function(p260)
				t3.fastReel = p260
				t36.early = 0.35
			end)
			v184(p258, "Hook Delay (ms, 0 = Instant)", "HookDelay", 0, 600, 150, 10, v177("hookDelay"))
			v184(p258, "Recast If No Bite After (Seconds)", "BiteTimeout", 10, 120, 60, 5, v177("biteTimeout"))
			v180(p258, "Auto Fix Stuck Fishing", "AutoFix", v177("autoFix"))
		end)
		p258:Section("Fishing Spot")
		v1436("Fishing Spot", function()
			v180(p258, "Fish From My Raft (5x Faster Bites)", "RaftFish", v177("raftFish"))
			v188(p258, "Save This Spot (Face The Water First)", function()
				v1441("Fishing Spot", t36.saveSpot(), "Could not save the spot.", "Spot saved. Auto Fish will always come back here.")
			end)
			v188(p258, "Go To My Fishing Spot", function()
				if t36.spot then
					t31.back(t36.spot)
				else
					v39("Fishing Spot", "Save a spot first.", "Warning")
				end
			end)
			v188(p258, "Forget My Fishing Spot", function()
				t36.spot = nil
				v39("Fishing Spot", "Auto Fish will fish where you stand.", "Info")
			end)
		end)
		p258:Section("Catches")
		v1436("Catches", function()
			t14.autoBucket = v180(p258, "Auto Put Fish In My Bucket", "AutoBucket", v177("autoBucket"))
			t14.releaseIllegal = v180(p258, "Auto Release Illegal Fish", "AutoReleaseIllegal", v177("releaseIllegal"))
			v180(p258, "Auto Release Fish I Can't Store Or Sell", "AutoReleaseFull", v177("releaseUnstorable"))
		end)
		p258:Section("Release Junk Fish")
		v1436("Release Junk Fish", function()
			p258:Dropdown({
				Title = "Auto Release These Rarities",
				Values = t36.RARITIES,
				Multi = true,
				AllowNone = true,
				Flag = "ReleaseRarities",
				Callback = function(p261)
					t3.releaseRarities = v1416(p261)
				end
			})
			v184(p258, "Auto Release Fish Lighter Than (kg, 0 = Off)", "ReleaseKg", 0, 50, 0, 1, v177("releaseKg"))
		end)
		p258:Section("Food Buffs")
		v1436("Food Buffs", function()
			v180(p258, "Auto Eat Food For Its Buff", "AutoFood", function(p262)
				t3.autoFood = p262

				if p262 then
					v36("Food", 3, t64.step)
				else
					v38("Food")
				end
			end)
			p258:Dropdown({
				Title = "Food To Eat",
				Values = t64.menu(),
				AllowNone = true,
				Flag = "FoodDish",
				Callback = function(p263)
					t3.foodDish = v1426(p263)
					t64.untilAt = 0
				end
			})
			v188(p258, "Buy And Eat It Now", function()
				if not t3.foodDish then
					v39("Food", "Pick a food first.", "Warning")

					return
				end

				local v1449, v1450 = t64.buyAndEat(t3.foodDish)

				v1441("Food", v1449, v1450, v1450)
			end)
		end)
		p258:Section("Rod")
		v1436("Rod", function()
			v188(p258, "Equip My Best Rod", function()
				local v1451 = t36.equip()

				v1441("Rod", v1451 ~= nil, "You don't have a fishing rod.", v1451 and "Equipped level " .. v43(v1451:GetAttribute("RodLevel")) .. " rod." or nil)
			end)
		end)
		p258:Section("Farm Goals")
		v1436("Farm Goals", function()
			v180(p258, "Stop Farming When I Reach My Money Goal", "GoalOn", v177("goalOn"))
			p258:Input({
				Title = "Money Goal",
				Placeholder = "100000",
				Numeric = true,
				Flag = "GoalMoney",
				Callback = function(p264)
					local v1452 = tostring(p264 or ""):gsub("[^%d]", "")

					t3.goalMoney = tonumber(v1452) or 0
				end
			})
			v180(p258, "Stop Farming After A Set Time", "TimerOn", function(p265)
				t3.timerOn = p265
				t20.startedAt = t20.anyOn() and os.clock() or nil
			end)
			v184(p258, "Farm For (Minutes)", "TimerMinutes", 5, 600, 60, 5, v177("timerMinutes"))
		end)
		p258:Section("Farm Safety")
		v1436("Farm Safety", function()
			v180(p258, "Pause Farming When Police Are Nearby", "PausePolice", v177("pausePolice"))
			v184(p258, "Police Distance (Studs)", "PoliceRange", 20, 300, 80, 10, v177("policeRange"))
			v180(p258, "Pause Farming When Players Are Nearby", "PausePlayers", v177("pausePlayers"))
			v184(p258, "Player Distance (Studs)", "PlayerRange", 10, 200, 40, 5, v177("playerRange"))
			v180(p258, "Server Hop Instead Of Pausing", "HopNearby", v177("hopNearby"))
		end)
		p258:Section("Farm Speed")
		v1436("Farm Speed", function()
			v126(v191(p258, "Farm Speed", "Checking..."), t20.speedText, 1)
		end)
		p258:Section("Catch Log")
		v1436("Catch Log", function()
			v126(v191(p258, "Best Catches", "Checking..."), t36.bestText, 1)
			v126(v191(p258, "Last Catches", "Checking..."), t36.logText, 1)
		end)
	end

	local v1453

	do
		local function v1454()
			if v31("bikeBoost") or v31("boatBoost") or v31("bikeTurn") or v31("vehFuel") or v31("vehFlip") then
				t22.hook()
			end

			if v31("autoUnstuck") then
				v36("Unstuck", 0.5, t22.unstuckStep)
			else
				v38("Unstuck")
			end
		end
		local function v1455(p266)
			local function v1456(p267)
				t3[p266] = p267
				v1454()
			end

			return v1456
		end

		v1453 = function(p268)
			p268:Section("My Vehicles")
			v1436("My Vehicles", function()
				v126(v191(p268, "Vehicle", "Checking..."), t22.statusText, 0.5)
				p268:Dropdown({
					Title = "Bike To Call",
					Values = t22.BIKES,
					AllowNone = true,
					Flag = "BikeKind",
					Callback = function(p269)
						t3.bikeKind = v1426(p269)
					end
				})
				v188(p268, "Call My Bike", function()
					local v1457, v1458 = t22.call(t22.bikeKind())

					v1441("Vehicles", v1457, v1458, "Your bike is on the way.")
				end)
				v188(p268, "Call My Boat", function()
					local Boat, v1460 = t22.call("Boat")

					v1441("Vehicles", Boat, v1460, "Your boat is on the way.")
				end)
				v188(p268, "Go To My Bike", function()
					local bike, v1462 = t22.goTo("bike")

					if not bike then
						v1441("Vehicles", false, v1462)
					end
				end)
				v188(p268, "Go To My Boat", function()
					local boat, v1464 = t22.goTo("boat")

					if not boat then
						v1441("Vehicles", false, v1464)
					end
				end)
				v188(p268, "Get On My Bike", function()
					local bike = t22.mine("bike")

					if not bike then
						v1441("Vehicles", false, "Your bike is not out. Call it first.")

						return
					end

					v1441("Vehicles", t22.ride(bike), "Could not get on your bike.", "You are on your bike.")
				end)
				v188(p268, "Get On My Boat", function()
					local boat = t22.mine("boat")

					if not boat then
						v1441("Vehicles", false, "Your boat is not out. Call it first.")

						return
					end

					v1441("Vehicles", t22.ride(boat), "Could not get on your boat.", "You are on your boat.")
				end)
			end)
			p268:Section("Bike Speed")
			v1436("Bike Speed", function()
				t14.bikeBoost = v180(p268, "Bike Speed Boost", "BikeBoost", v1455("bikeBoost"))
				v184(p268, "Bike Speed (x)", "BikeMult", 1, 10, 2, 0.5, v177("bikeMult"))
				v180(p268, "Sharper Bike Steering", "BikeTurn", v1455("bikeTurn"))
				v184(p268, "Steering Strength (x)", "TurnMult", 1, 3, 1.5, 0.1, v177("turnMult"))
			end)
			p268:Section("Boat Speed")
			v1436("Boat Speed", function()
				t14.boatBoost = v180(p268, "Boat Speed Boost", "BoatBoost", v1455("boatBoost"))
				v184(p268, "Boat Speed (x)", "BoatMult", 1, 10, 2, 0.5, v177("boatMult"))
			end)
			p268:Section("Fuel And Safety")
			v1436("Fuel And Safety", function()
				v180(p268, "Unlimited Fuel (Bikes And Boats)", "VehFuel", v1455("vehFuel"))
				v180(p268, "Auto Flip Back Up When Crashed", "VehFlip", v1455("vehFlip"))
				v180(p268, "Auto Unstuck When Stuck", "AutoUnstuck", v1455("autoUnstuck"))
				v188(p268, "Flip My Vehicle Upright", function()
					local v1467 = t22.current()

					if not v1467 or not v1467.PrimaryPart then
						v1441("Vehicles", false, "Get on your vehicle first.")

						return
					end

					t22.upright(v1467, v1467.PrimaryPart, 4)
				end)
				v188(p268, "Unstuck My Vehicle (Game)", function()
					local VehicleUnstuck = t26.invoke("VehicleUnstuck", 8)
					local v1469 = v1441
					local s6 = "Vehicles"
					local v1471 = VehicleUnstuck ~= nil

					v1469(s6, v1471 and (type(VehicleUnstuck) ~= "table" or VehicleUnstuck.ok ~= false), t26.why(VehicleUnstuck), "Unstuck asked.")
				end)
			end)
			p268:Section("Vehicle Teleport")
			v1436("Vehicle Teleport", function()
				p268:Dropdown({
					Title = "Take My Vehicle To",
					Values = t34.names(),
					AllowNone = true,
					Flag = "VehPlace",
					Callback = function(p270)
						t3.vehPlace = v1426(p270)
					end
				})
				v188(p268, "Teleport With My Vehicle", function()
					local vehPlace = t3.vehPlace

					if not vehPlace then
						v1441("Vehicles", false, "Pick a place first.")

						return
					end

					local v1473

					if vehPlace == "My Raft" then
						local v1474 = t19.plot()
						local v1475 = v1474

						if v1475 then
							v1475 = v204(v1474:FindFirstChild("Raft") or v1474)
						end

						v1473 = v1475
					else
						local v1476 = t34.find(vehPlace)

						v1473 = v1476 and t34.where(v1476)
					end

					if not v1473 then
						v1441("Vehicles", false, "Could not find that place.")

						return
					end

					if not t22.current() then
						local bike = t22.mine("bike")

						if not bike or not t22.ride(bike) then
							v1441("Vehicles", false, "Get on your bike or boat first.")

							return
						end
					end

					local v1478, v1479 = t22.moveTo(v1473)

					v1441("Vehicles", v1478, v1479, "Arrived.")
				end)
			end)
			p268:Section("Fish Haul")
			v1436("Fish Haul", function()
				v188(p268, "Load Cage Fish Onto My Bike", function()
					local v1480, v1481 = t22.loadBike()

					v1441("Haul", v1480, v1481, "Loaded fish onto your bike.")
				end)
				v188(p268, "Sell My Bike Load At The Fish Market", function()
					local v1482, v1483 = t22.sellLoad()

					v1441("Haul", v1482, v1483, "Sold your bike load!")
				end)
			end)
			p268:Section("My Raft")
			v1436("My Raft", function()
				v126(v191(p268, "Raft", "Checking..."), function()
					task.spawn(t21.getState)

					return t21.cageText()
				end, 2)
				v188(p268, "Go To My Raft", function()
					local v1484, v1485 = t34.go("My Raft")

					if not v1484 and v1485 then
						v39("Raft", tostring(v1485), "Warning")
					end
				end)
				v188(p268, "Upgrade My Raft Now", function()
					local UpgradeRaft = t26.invoke("UpgradeRaft", 8)

					if t26.ok(UpgradeRaft) then
						local stats = t2.stats

						stats.upgrades += 1
					end

					v1441("Raft", t26.ok(UpgradeRaft), t26.why(UpgradeRaft), "Raft upgraded!")
				end)
			end)
			p268:Section("Fish Cages")
			v1436("Fish Cages", function()
				v180(p268, "Auto Put Caught Fish In My Raft Cages", "AutoCage", v177("autoCage"))
				v180(p268, "Auto Load Fully Grown Cage Fish Onto My Bike", "AutoHaul", function(p271)
					t3.autoHaul = p271

					if p271 then
						v36("Haul", 10, t21.haulStep)
					else
						v38("Haul")
					end
				end)
				v180(p268, "Auto Sell The Bike Load After Loading", "AutoHaulSell", v177("autoHaulSell"))
				v180(p268, "Auto Feed My Cages", "AutoFeed", function(p272)
					t3.autoFeed = p272

					if p272 then
						v36("Feed", 5, t21.feedStep)
					else
						v38("Feed")
					end
				end)
			end)
		end
	end

	local function v1488(p273)
		p273:Section("Auto Harvest")
		v1436("Auto Harvest", function()
			v126(v191(p273, "Orchard", "Checking..."), t74.statusText, 1)
			t14.autoFruit = v182(p273, "Auto Harvest Fruit", "AutoFruit", 0.5, t74.step, v177("autoFruit"))
			p273:Dropdown({
				Title = "Fruits To Harvest (Empty = Durian And Sator)",
				Values = {
					"Durian",
					"Sator",
					"Palm",
					"Coconut"
				},
				Multi = true,
				AllowNone = true,
				Flag = "FruitTypes",
				Callback = function(p274)
					t3.fruitTypes = v1416(p274)
				end
			})
			v180(p273, "Auto Sell Fruit When Basket Is Full", "AutoFruitSell", v177("autoFruitSell"))
		end)
		p273:Section("Orchard Guards")
		v1436("Orchard Guards", function()
			v180(p273, "Ignore Orchard Guards (Risky)", "IgnoreGuards", v177("ignoreGuards"))
		end)
		p273:Section("Selling")
		v1436("Selling", function()
			v188(p273, "Sell My Fruit Now", function()
				local v1489, v1490 = t74.sell()

				v1441("Orchard", v1489, v1490, t74.note)
			end)
			v188(p273, "Put Held Fruit In My Basket", function()
				v1441("Orchard", t74.putAway(), t74.note, t74.note)
			end)
		end)
		p273:Section("Go To")
		v1436("Go To", function()
			v188(p273, "Durian Orchard", function()
				t31.near(t74.orchardPos(), 4)
			end)
			v188(p273, "Fruit Buyer", function()
				t31.near(t74.buyerPos(), 4)
			end)
		end)
	end
	local function v1491()
		if v31("eventAlerts") or v31("eventHook") then
			v36("Events", 2, t23.step)
		else
			v38("Events")
		end
	end
	local function v1492(p275)
		p275:Section("Live Events")
		v1436("Live Events", function()
			t23.hookVote()
			v126(v191(p275, "Events", "Checking..."), t23.statusText, 1)
			v180(p275, "Alert Me When An Event Starts", "EventAlerts", function(p276)
				t3.eventAlerts = p276
				v1491()
			end)
			v180(p275, "Send Event Alerts To My Webhook", "EventHook", function(p277)
				t3.eventHook = p277
				v1491()
			end)
		end)
		p275:Section("Server Votes")
		v1436("Server Votes", function()
			t14.autoVote = v180(p275, "Auto Vote In Server Votes (Free Gifts)", "AutoVote", function(p278)
				t3.autoVote = p278

				if p278 then
					t23.hookVote()
				end
			end)
			p275:Dropdown({
				Title = "Vote For",
				Values = {
					"First Option",
					"Second Option"
				},
				AllowNone = true,
				Flag = "VoteSide",
				Callback = function(p279)
					t3.voteSide = v1426(p279)
				end
			})
		end)
		p275:Section("Loy Krathong Festival")
		v1436("Loy Krathong Festival", function()
			t14.autoCoins = v182(p275, "Auto Collect Floating Coins", "AutoCoins", 1, t23.coinStep, v177("autoCoins"))
			v188(p275, "Collect My Krathong Money", function()
				local v1493, v1494 = t23.takeKrathongMoney()

				v1441("Loy Krathong", v1493, v1494, "Collected your krathong money.")
			end)
			v188(p275, "Go To The Festival River", function()
				t31.near(t23.riverSpot(), 3)
			end)
		end)
		p275:Section("Durian Gold")
		v1436("Durian Gold", function()
			v188(p275, "Go To The Durian Gold Stall", function()
				local v1495 = t23.goldSpot()

				if v1495 then
					t31.near(v1495, 4)

					return
				end

				v1441("Durian Gold", false, "The Durian Gold stall is not loaded right now.")
			end)
		end)
		p275:Section("Rainbow Night")
		v1436("Rainbow Night", function()
			v180(p275, "Only Harvest Fruit At Night (Rainbow Fruit Chance)", "FruitNight", v177("fruitNight"))
		end)
	end

	local v1496

	do
		v1496 = function(p280)
			p280:Section("Auto Sell")
			v1436("Auto Sell", function()
				t14.autoSell = v182(p280, "Auto Sell When My Bucket Is Full", "AutoSell", 1, t17.step, v177("autoSell"))
				v184(p280, "Sell When The Bucket Is This Full (%)", "SellAt", 20, 100, 100, 10, v177("sellAt"))
				v180(p280, "Also Sell Every Few Minutes", "SellTimer", function(p281)
					t3.sellTimer = p281
					t36.lastSold = os.clock()
				end)
				v184(p280, "Sell Every (Minutes)", "SellEvery", 1, 60, 10, 1, v177("sellEvery"))
			end)
			p280:Section("What To Sell")
			v1436("What To Sell", function()
				p280:Dropdown({
					Title = "Only Sell These Rarities (Empty = Sell All)",
					Values = t36.RARITIES,
					Multi = true,
					AllowNone = true,
					Flag = "SellRarities",
					Callback = function(p282)
						t3.sellRarities = v1416(p282)
					end
				})
				p280:Dropdown({
					Title = "Never Sell These Fish",
					Values = t36.speciesNames(),
					Multi = true,
					AllowNone = true,
					Flag = "KeepSpecies",
					Callback = function(p283)
						t3.keepSpecies = v1416(p283)
					end
				})
				v180(p280, "Keep Gold And Rainbow Fish", "KeepMutated", v177("keepMutated"))
				v184(p280, "Keep Fish Heavier Than (kg, 0 = Off)", "KeepKg", 0, 100, 0, 1, v177("keepKg"))
				v180(p280, "Keep My Crabs", "KeepCrabs", v177("keepCrabs"))
			end)
			p280:Section("Sell Now")
			v1436("Sell Now", function()
				v188(p280, "Sell All My Fish And Crabs Now", function()
					v1441("Sell", t17.run(true), t17.note, t17.note)
				end)
				v188(p280, "Check What My Catch Is Worth", function()
					local v1497, v1498 = t17.preview()

					v1441("Sell", v1497, v1498, v1498)
				end)
				v126(v191(p280, "Selling", "Checking..."), function()
					return "Now: " .. t17.note .. "\nBucket: " .. t36.bucketText() .. "\nTimes Sold: " .. t2.stats.sold .. "  ($" .. v208(t2.stats.soldCash) .. ")\nKept Last Sale: " .. t2.stats.kept
				end, 0.5)
			end)
		end
	end

	local v1499, v1500

	do
		local function v1501(p284)
			p284:Section("Auto Garden")
			v1436("Auto Garden", function()
				t14.autoHarvest = v180(p284, "Auto Harvest Ripe Crops", "AutoHarvest", function(p285)
					t3.autoHarvest = p285
					v1439()
				end)
				t14.autoPlant = v180(p284, "Auto Replant Empty Spots", "AutoPlant", function(p286)
					t3.autoPlant = p286
					v1439()
				end)
				p284:Dropdown({
					Title = "Seed To Plant",
					Values = t19.names(),
					AllowNone = true,
					Flag = "PlantSeed",
					Callback = function(p287)
						t3.plantSeed = v1426(p287)
					end
				})
				t14.autoUproot = v180(p284, "Auto Clear Withered Plants", "AutoUproot", function(p288)
					t3.autoUproot = p288
					v1439()
				end)
				v126(v191(p284, "Garden Status", "Checking..."), t19.statusText, 1)
			end)
			p284:Section("Seeds")
			v1436("Seeds", function()
				v180(p284, "Auto Buy Seeds When I Run Out", "AutoSeeds", v177("autoSeeds"))
				v184(p284, "Seeds Per Purchase", "SeedAmount", 1, 50, 10, 1, v177("seedAmount"))
				v188(p284, "Buy Seeds Now", function()
					local plantSeed = t3.plantSeed and t19.idOf(t3.plantSeed)

					if not plantSeed then
						v39("Garden", "Pick a seed first.", "Warning")

						return
					end

					v1441("Garden", t19.buySeeds(plantSeed, math.max(1, v43(t3.seedAmount, 10))), t19.note, "Seeds bought.")
				end)
			end)
			p284:Section("Vegetables")
			v1436("Vegetables", function()
				t14.autoVeg = v180(p284, "Auto Sell Vegetables After Harvesting", "AutoVeg", function(p289)
					t3.autoVeg = p289
					v1439()
				end)
				v188(p284, "Harvest Everything Now", function()
					t19.harvestNow()
					v39("Garden", t19.note, "Info")
				end)
				v188(p284, "Sell Vegetables Now", function()
					v1441("Garden", t19.sellVeg(), t19.note, t19.note)
				end)
				v188(p284, "Go To My Raft", function()
					local v1503, v1504 = t34.go("My Raft")

					if not v1503 then
						v39("Garden", tostring(v1504), "Warning")
					end
				end)
			end)
		end

		v1499 = function(p290)
			p290:Section("Rods")
			v1436("Rods", function()
				v126(v191(p290, "My Rod", "Checking..."), function()
					local v1505 = t36.rods()[1]
					local v1506 = t36.rodLevel()

					return "Best Rod: " .. (v1505 and t26.pretty(v1505.Name) .. " (Level " .. v1506 .. ")" or "None") .. "\nMoney: $" .. v208(t24.money()) .. "\nLast: " .. t18.note
				end, 1)
				v188(p290, "Buy The Best Rod I Can Afford", function()
					local v1507, v1508 = t18.buyRod()

					v1441("Rod", v1507, v1508, v1508)
				end)
				v180(p290, "Auto Buy Better Rods Every Time I Sell", "AutoRod", v177("autoRod"))
			end)
			p290:Section("Shop Browser")
			v1436("Shop Browser", function()
				local u1509
				local u1510
				local n26 = 1

				p290:Dropdown({
					Title = "Shop",
					Values = t18.names(),
					AllowNone = true,
					Callback = function(p291)
						u1509 = v1426(p291)
					end
				})

				local v1512 = p290:Dropdown({
					Title = "Item",
					Values = { "Load a shop first" },
					AllowNone = true,
					Callback = function(p292)
						u1510 = v1426(p292)
					end
				})

				v188(p290, "Load Shop Items", function()
					local v1513, v1514 = t18.catalog(u1509)

					if not v1513 then
						v39("Shop", tostring(v1514), "Warning")

						return
					end

					pcall(function()
						v1512:Refresh(#v1513 > 0 and v1513 or { "Nothing for sale" }, true)
					end)
					u1510 = nil
					v39("Shop", #v1513 .. " items loaded.", "Success")
				end)
				v184(p290, "Amount", "BuyAmount", 1, 25, 1, 1, function(p293)
					n26 = p293
				end)
				v188(p290, "Buy Item", function()
					local v1515, v1516 = t18.buy(u1510, n26)

					v1441("Shop", v1515, v1516, v1516)
				end)
			end)
		end

		local function v1517(p294)
			p294:Section("Auto Claim")
			v1436("Auto Claim", function()
				t14.autoDaily = v180(p294, "Auto Claim Daily And Playtime Rewards", "AutoDaily", function(p295)
					t3.autoDaily = p295
					v1440()
				end)
				t14.autoQuests = v180(p294, "Auto Claim Quest Rewards", "AutoQuests", function(p296)
					t3.autoQuests = p296
					v1440()
				end)
				t14.autoBook = v180(p294, "Auto Claim Fish Book Rewards", "AutoBook", function(p297)
					t3.autoBook = p297
					v1440()
				end)
				v180(p294, "Auto Claim Daily, Weekly And Monthly Quests", "AutoQ3", function(p298)
					t3.autoQ3 = p298
					v1440()
				end)
				v126(v191(p294, "Rewards", "Checking..."), function()
					return "Last: " .. t62.note .. "\nRewards Claimed: " .. t2.stats.claims .. "\nQuests Claimed: " .. t2.stats.quests
				end, 1)
			end)
			p294:Section("Boost Cards")
			v1436("Boost Cards", function()
				v180(p294, "Auto Use My Sea Money Cards", "AutoSeaCards", function(p299)
					t3.autoSeaCards = p299
					v1440()
				end)
				v180(p294, "Auto Use My Land Money Cards", "AutoLandCards", function(p300)
					t3.autoLandCards = p300
					v1440()
				end)
			end)
			p294:Section("Claim Now")
			v1436("Claim Now", function()
				v188(p294, "Claim Daily Rewards Now", function()
					t62.daily(true)
				end)
				v188(p294, "Claim Quest Rewards Now", function()
					t62.quests(true)
				end)
				v188(p294, "Claim Fish Book Rewards Now", function()
					t62.book(true)
				end)
			end)
		end
		local function v1518(p301)
			p301:Section("Raft")
			v1436("Raft", function()
				v180(p301, "Auto Upgrade My Raft", "AutoRaft", function(p302)
					t3.autoRaft = p302
					v1440()
				end)
				v188(p301, "Upgrade My Raft Now", function()
					local UpgradeRaft = t26.invoke("UpgradeRaft", 8)

					if t26.ok(UpgradeRaft) then
						local stats = t2.stats

						stats.upgrades += 1
					end

					v1441("Raft", t26.ok(UpgradeRaft), t26.why(UpgradeRaft), "Raft upgraded!")
				end)
			end)
			p301:Section("Rebirth")
			v1436("Rebirth", function()
				v180(p301, "Auto Rebirth When Ready", "AutoRebirth", function(p303)
					t3.autoRebirth = p303
					v1440()
				end)
				v188(p301, "Rebirth Now", function()
					local v1521, v1522 = t18.rebirth()

					v1441("Rebirth", v1521, v1522, "Rebirth done!")
				end)
			end)
			p301:Section("My Progress")
			v1436("My Progress", function()
				v126(v191(p301, "Progress", "Checking..."), t87.me, 1)
			end)
		end
		local function v1523(p304)
			p304:Section("Places")
			v1436("Places", function()
				local u1524

				p304:Dropdown({
					Title = "Place",
					Values = t34.names(),
					AllowNone = true,
					Callback = function(p305)
						u1524 = v1426(p305)
					end
				})
				v188(p304, "Teleport To Place", function()
					if u1524 then
						local v1525, v1526 = t34.go(u1524)

						if not v1525 and v1526 then
							v39("Teleport", tostring(v1526), "Warning")
						end

						return
					end

					v39("Teleport", "Pick a place first.", "Warning")
				end)
			end)
			p304:Section("Quick Teleports")
			v1436("Quick Teleports", function()
				v188(p304, "Nearest Fish Buyer", function()
					t31.near(t34.buyer(), 5)
				end)
				v188(p304, "My Raft", function()
					local v1527, v1528 = t34.go("My Raft")

					if not v1527 and v1528 then
						v39("Teleport", tostring(v1528), "Warning")
					end
				end)
				v188(p304, "Garden Seed Shop", function()
					t34.go("Garden Seed Shop")
				end)
				v188(p304, "Garden Buyer", function()
					t34.go("Garden Buyer")
				end)
			end)
			p304:Section("Players")
			v1436("Players", function()
				local u1529
				local v1530 = p304:Dropdown({
					Title = "Player",
					Values = v1420(),
					AllowNone = true,
					Callback = function(p306)
						u1529 = v1426(p306)
					end
				})

				v188(p304, "Teleport To Player", function()
					local v1531 = u1529 and v1428(u1529)
					local HumanoidRootPart = v1531 and v1531.Character and v1531.Character:FindFirstChild("HumanoidRootPart")

					if HumanoidRootPart then
						t31.near(HumanoidRootPart.Position, 3)
					else
						v39("Teleport", "Pick a player first.", "Warning")
					end
				end)
				v188(p304, "Refresh Player List", function()
					pcall(function()
						v1530:Refresh(v1420(), true)
					end)
				end)
			end)
		end

		v1500 = function(p307)
			p307:Section("Show Through Walls")
			v1436("Show Through Walls", function()
				local function v1533(p308, p309, p310)
					local function v1534(p311)
						t3[p310] = p311

						if t76.any() then
							v36("Esp", 0.4, t76.step)
						else
							v38("Esp")
							t76.clear()
						end
					end

					return v180(p307, p308, p309, v1534)
				end

				t14.espPlayers = v1533("Players (Shows Wanted Stars)", "EspPlayers", "espPlayers")
				v1533("Police Officers", "EspPolice", "espPolice")
				v1533("Shops And NPCs", "EspNpcs", "espNpcs")
				v1533("My Raft And Ripe Crops", "EspPlot", "espPlot")
				v1533("Orchard Guards", "EspGuards", "espGuards")
			end)
			p307:Section("Look")
			v1436("Look", function()
				v180(p307, "Show Distance", "EspDistance", v177("espDistance"))
				v184(p307, "Text Size", "EspSize", 9, 22, 13, 1, v177("espSize"))
			end)
		end

		local function v1535(p312)
			p312:Section("This Session")
			v1436("This Session", function()
				v126(v191(p312, "Session", "Checking..."), t87.session, 1)
				v188(p312, "Reset Session Stats", function()
					for k in pairs(t2.stats) do
						t2.stats[k] = 0
					end

					t2.startClock = os.clock()
					v39("Stats", "Session stats reset.", "Success")
				end)
			end)
		end
		local function v1537(p313)
			p313:Section("World")
			v1436("World", function()
				v180(p313, "Full Bright", "FullBright", function(p314)
					t3.fullBright = p314
					t86.sync()
				end)
				v180(p313, "No Fog", "NoFog", function(p315)
					t3.noFog = p315
					t86.sync()
				end)
			end)
			p313:Section("Screen")
			v1436("Screen", function()
				v180(p313, "On-Screen Farm Info", "Overlay", function(p316)
					t3.overlay = p316
					t107.sync(p316)
				end)
			end)
			p313:Section("Camera")
			v1436("Camera", function()
				v180(p313, "Wider View", "FovOn", function(p317)
					t3.fovOn = p317
					t85.sync()
				end)
				v184(p313, "Extra View Width", "FovValue", 5, 40, 15, 1, v177("fov"))
			end)
		end
		local function v1538(p318)
			p318:Section("Movement")
			v1436("Movement", function()
				t14.speedOn = v180(p318, "Walk Speed", "SpeedOn", function(p319)
					t3.speedOn = p319
					t84.hook()
				end)
				v184(p318, "Speed", "SpeedValue", 16, 100, 30, 1, v177("speed"))
				v180(p318, "Infinite Jump", "InfJump", function(p320)
					t3.infJump = p320
					t84.hook()
				end)
				t14.noclip = v180(p318, "Noclip", "Noclip", function(p321)
					t3.noclip = p321
					t84.hook()
				end)
				t14.fly = v180(p318, "Fly", "Fly", function(p322)
					t3.fly = p322
					t84.hook()

					if not p322 then
						local v1539 = v49()

						if v1539 then
							v1539.AssemblyLinearVelocity = Vector3.zero
						end
					end
				end)
				v184(p318, "Fly Speed", "FlySpeed", 20, 200, 60, 5, v177("flySpeed"))
				v180(p318, "Click To Teleport (Hold Ctrl And Click)", "ClickTp", v177("clickTp"))
			end)
			p318:Section("Water")
			v1436("Water", function()
				local function v1540(p323)
					t3.walkWater = p323

					if p323 then
						v36("Water", 0, t103.step)
					else
						v38("Water")
						t103.step()
					end
				end

				v180(p318, "Walk Over Water (Hold Ctrl To Drop Down)", "WalkWater", v1540)
				v180(p318, "Never Drown (Auto Refill Oxygen)", "AutoOxygen", function(p324)
					t3.autoOxygen = p324

					if p324 then
						v36("Oxygen", 0.2, t103.refillStep)
					else
						v38("Oxygen")
					end
				end)
			end)
			p318:Section("Protection")
			v1436("Protection", function()
				v180(p318, "Auto Escape Arrest (Wins The Cuff Mash)", "AutoEscape", function(p325)
					t3.autoEscape = p325

					if p325 then
						v36("Escape", 0.05, t104.step)
					else
						v38("Escape")
					end
				end)
				t14.antiAfk = v180(p318, "Anti AFK", "AntiAfk", v177("antiAfk"))
				t14.autoReconnect = v180(p318, "Auto Reconnect On Kick", "AutoReconnect", v177("autoReconnect"))
			end)
		end
		local function v1541(p326)
			p326:Section("Performance")
			v1436("Performance", function()
				v180(p326, "FPS Cap", "FpsCapOn", function(p327)
					t3.fpsCapOn = p327

					local v1542 = v125(p327 and (tonumber(t3.fps) or 240) or 0)

					t2.fpsSet = v1542 and p327 or t2.fpsSet

					if p327 and not v1542 then
						v39("Performance", "Your executor does not support FPS cap.", "Warning")
					end
				end)
				v184(p326, "Max FPS", "FpsValue", 15, 360, 240, 1, function(p328)
					t3.fps = p328

					if t3.fpsCapOn then
						v125(p328)
					end
				end)
				v180(p326, "No Rendering", "NoRender", function(p329)
					RunService:Set3dRenderingEnabled(not p329)
				end)
				v180(p326, "Hide Particles", "NoParticles", function(p330)
					t3.noParticles = p330
					v94(p330)
				end)
				v180(p326, "Low Graphics", "LowGraphics", function(p331)
					t3.lowGraphics = p331
					t7.apply(p331)
				end)
				v180(p326, "Stop Rendering When Roblox Is In The Background", "BgNoRender", function(p332)
					t3.bgNoRender = p332

					if not p332 then
						if t2.bgOff then
							t2.bgOff = false
							RunService:Set3dRenderingEnabled(true)
						end
					end
				end)
			end)
			p326:Section("Other Players")
			v1436("Other Players", function()
				v180(p326, "Hide Other Players", "HidePlayers", function(p333)
					t9.players(p333)
					v1415()
				end)
			end)
		end
		local function v1543(p334)
			p334:Section("Discord Webhook")
			v1436("Discord Webhook", function()
				p334:Input({
					Title = "Webhook Link",
					Placeholder = "https://discord.com/api/webhooks/...",
					Flag = "WebhookUrl",
					Callback = function(p335)
						t3.webhook = tostring(p335 or "")
					end
				})
				v188(p334, "Send Test Message", function()
					local v1544, v1545 = t16.send("NEOX HUB Connected", t16.progressText())

					v39("Webhook", v1544 and "Test message sent." or v1545, v1544 and "Success" or "Warning")
				end)
			end)
			p334:Section("Catch Alerts")
			v1436("Catch Alerts", function()
				p334:Dropdown({
					Title = "Alert Me For These Rarities",
					Values = {
						"Common",
						"Uncommon",
						"Rare",
						"Epic",
						"Legendary",
						"Illegal"
					},
					Multi = true,
					AllowNone = true,
					Flag = "HookRarities",
					Callback = function(p336)
						t3.hookRarities = v1416(p336)
					end
				})
				p334:Dropdown({
					Title = "Alert Me For These Fish",
					Values = t36.speciesNames(),
					Multi = true,
					AllowNone = true,
					Flag = "HookSpecies",
					Callback = function(p337)
						t3.hookSpecies = v1416(p337)
					end
				})
				v180(p334, "Alert Me For Gold And Rainbow Fish", "HookMutation", v177("hookMutation"))
				v180(p334, "Alert Me For Heavy Fish", "HookHeavy", v177("hookHeavy"))
				v184(p334, "Heavier Than (kg)", "HookKg", 5, 150, 30, 5, v177("hookKg"))
				v180(p334, "Send Every Catch", "HookAll", v177("hookAll"))
			end)
			p334:Section("Ping")
			v1436("Ping", function()
				v180(p334, "Ping Me On Catch Alerts", "HookPing", v177("hookPing"))
				p334:Input({
					Title = "My Discord User ID",
					Placeholder = "123456789012345678",
					Numeric = true,
					Flag = "PingId",
					Callback = function(p338)
						t3.pingId = tostring(p338 or "")
					end
				})
			end)
			p334:Section("Other Alerts")
			v1436("Other Alerts", function()
				v180(p334, "I Sell My Fish", "HookSell", v177("hookSell"))
				v180(p334, "I Buy A Rod, Upgrade My Raft Or Rebirth", "HookUpgrade", v177("hookUpgrade"))
				v180(p334, "I Get Wanted Or Arrested", "HookWanted", v177("hookWanted"))
				v180(p334, "I Get Kicked Or Disconnected", "HookKick", v177("hookKick"))
				v180(p334, "My Farm Goal Or Timer Stops The Farm", "HookStop", v177("hookStop"))
			end)
			p334:Section("Progress Report")
			v1436("Progress Report", function()
				v180(p334, "Send Progress Reports", "HookReport", function(p339)
					t3.hookReport = p339
					t101.lastReport = os.clock()
				end)
				v184(p334, "Report Every (Minutes)", "HookEvery", 5, 120, 30, 5, v177("hookEvery"))
				v188(p334, "Send A Report Now", function()
					local v1546, v1547 = t16.send("Progress Report", t16.progressText(), 9133302)

					v39("Webhook", v1546 and "Report sent." or v1547, v1546 and "Success" or "Warning")
				end)
			end)
		end
		local function v1548(p340)
			p340:Section("Overview")
			v1436("Overview", function()
				v126(v191(p340, "Server Info", "Checking..."), t87.server, 1)
			end)
			p340:Section("Server")
			v1436("Server", function()
				v182(p340, "Auto Hop When Ping Is High", "PingHop", 5, t15.step, function(p341)
					t3.pingHop = p341
					t15.since = nil
				end)
				v184(p340, "Max Ping (ms)", "HopPing", 150, 1500, 400, 50, v177("hopPing"))
				v188(p340, "Rejoin", v110)
				v188(p340, "Server Hop", function()
					if not v109(false) then
						v39("Server", "No other server found.", "Warning")
					end
				end)
				v188(p340, "Join Smallest Server", function()
					if not v109(true) then
						v39("Server", "No other server found.", "Warning")
					end
				end)
			end)
			p340:Section("Utility")
			v1436("Utility", function()
				v188(p340, "Copy Job Id", function()
					v20:Copy(game.JobId)
				end)
			end)
		end
		local function v1549(p342, p343)
			local _

			return setmetatable({}, {
				__index = function(p344, p345)
					local v1552 = p342[p345]

					if type(v1552) ~= "function" then
						return v1552
					end

					local function v1553(...)
						local ok, result = pcall(v1552, p342, select(2, ...))

						if ok then
							return result
						end

						v39("NEOX HUB", p343 .. ": " .. tostring(result), "Error")

						return nil
					end

					return v1553
				end
			})
		end
		local function v1556(p346, p347, p348, p349)
			local _

			return p346:Tab({
				Title = p347,
				Icon = p348,
				Build = function(p350)
					v1425(p347, function()
						p349(v1549(p350, p347))
					end)
				end
			})
		end

		local v1560 = v1424:TabSection({
			Title = "Main"
		})

		v1556(v1560, "Auto Farm", "fish", v1447)
		v1556(v1560, "Sell", "badge-dollar-sign", v1496)
		v1556(v1560, "Garden", "sprout", v1501)
		v1556(v1560, "Vehicles", "car", v1453)
		v1556(v1560, "Orchard", "trees", v1488)
		v1556(v1560, "Events", "party-popper", v1492)
		v1556(v1560, "Shop", "shopping-cart", v1499)
		v1556(v1560, "Rewards", "gift", v1517)
		v1556(v1560, "Upgrades", "hammer", v1518)
		v1556(v1560, "Teleports", "map-pin", v1523)
		v1556(v1560, "ESP", "scan-eye", v1500)
		v1556(v1560, "Stats", "trophy", v1535)

		local v1561 = v1424:TabSection({
			Title = "Utility"
		})

		v1556(v1561, "Visuals", "eye", v1537)
		v1556(v1561, "Player", "user", v1538)
		v1556(v1561, "Performance", "gauge", v1541)
		v1556(v1561, "Webhook", "bell", v1543)
		v1556(v1561, "Server", "server", v1548)
	end
end

do
	local t110 = {
		file = "NEOX HUB/NativeSoutherner_AutoLoad.txt"
	}

	t110.get = function()
		local ok, result = pcall(function()
			if type(isfile) == "function" and isfile(t110.file) then
				return readfile(t110.file)
			end

			return nil
		end)
		local v1565 = ok and type(result) == "string" and result:gsub("^%s+", ""):gsub("%s+$", "") or nil
		local v1566 = v1565 ~= "" and v1565 or nil

		return v1566
	end
	t110.set = function(p351)
		pcall(function()
			if not (type(isfolder) ~= "function" or type(makefolder) ~= "function" or isfolder("NEOX HUB")) then
				makefolder("NEOX HUB")
			end

			if p351 and p351 ~= "" and p351 ~= "None" then
				writefile(t110.file, p351)
			elseif type(delfile) == "function" and type(isfile) == "function" and isfile(t110.file) then
				delfile(t110.file)
			end
		end)
	end
	t110.list = function()
		local t111 = { "None" }
		local ok, result = pcall(function()
			return v1424:ListConfigs()
		end)
		local v1570 = ok and type(result) == "table" and result or {}

		for _, v in ipairs(v1570) do
			table.insert(t111, v)
		end

		return t111
	end

	local t112 = {}

	v1425("Settings", function()
		local v1574 = v1424:SettingsTab({
			Server = false
		})

		v1574:Section("Auto Load")

		local v1575 = v1574:Dropdown({
			Title = "Auto Load This Config When The Script Starts",
			Values = t110.list(),
			Value = t110.get(),
			Callback = function(p352)
				local v1576 = v1426(p352)

				t110.set(v1576)

				if v1576 and v1576 ~= "None" then
					v39("Auto Load", "\"" .. tostring(v1576) .. "\" will load every time the script starts.", "Success")
				end
			end
		})

		v1574:Button({
			Title = "Refresh Config List",
			Callback = function()
				pcall(function()
					v1575:Refresh(t110.list(), true)
				end)
			end
		})
		v1574:Section("Keybinds")

		local function v1577(p353, p354, p355)
			t112[p354] = {
				element = v1574:Keybind({
					Title = p353,
					Flag = p354,
					Callback = function()
					end
				}),
				run = function()
					if not t14[p355] then
						pcall(function()
							v1424:BuildAllTabs()
						end)
					end

					local v1578 = t14[p355]

					if v1578 then
						v1578:Set(not v1578.Value)
						v39("NEOX HUB", p353:gsub(" Key$", "") .. (v1578.Value and " on" or " off"), v1578.Value and "Success" or "Info")
					end
				end
			}
		end
		local function v1579(p356, p357, p358)
			t112[p357] = {
				element = v1574:Keybind({
					Title = p356,
					Flag = p357,
					Callback = function()
					end
				}),
				run = p358
			}
		end

		v1577("Auto Fish Key", "AutoFishKey", "autoFish")
		v1577("Auto Sell Key", "AutoSellKey", "autoSell")
		v1577("Auto Harvest Key", "AutoHarvestKey", "autoHarvest")
		v1577("Player ESP Key", "EspPlayersKey", "espPlayers")
		v1577("Fly Key", "FlyKey", "fly")
		v1577("Noclip Key", "NoclipKey", "noclip")
		v1577("Walk Speed Key", "SpeedKey", "speedOn")
		v1577("Auto Harvest Fruit Key", "AutoFruitKey", "autoFruit")
		v1577("Bike Speed Boost Key", "BikeBoostKey", "bikeBoost")
		v1577("Boat Speed Boost Key", "BoatBoostKey", "boatBoost")
		v1577("Auto Collect Coins Key", "AutoCoinsKey", "autoCoins")
		v1579("Sell Everything Now Key", "SellNowKey", function()
			v39("Sell", t17.note, t17.run(true) and "Success" or "Warning")
		end)
		v1579("Save Fishing Spot Key", "SaveSpotKey", function()
			if t36.saveSpot() then
				v39("Fishing Spot", "Spot saved.", "Success")
			end
		end)
		v1579("Stop Everything Key", "StopAllKey", function()
			v1427()
			v39("NEOX HUB", "Stopped every auto feature.", "Warning")
		end)
	end)

	local function v1580(p359)
		local element = p359 and p359.element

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
		local v1587 = ok and result or nil

		return v1587
	end

	pcall(function()
		v34(UserInputService.InputBegan, function(p360, p361)
			if p360.UserInputType == Enum.UserInputType.MouseButton1 and v31("clickTp") and not p361 then
				if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl) then
					local CurrentCamera = workspace.CurrentCamera
					local mouseLocation = UserInputService:GetMouseLocation()
					local v1590 = CurrentCamera:ViewportPointToRay(mouseLocation.X, mouseLocation.Y)
					local raycastParams = RaycastParams.new()

					raycastParams.FilterType = Enum.RaycastFilterType.Exclude
					raycastParams.FilterDescendantsInstances = {
						LocalPlayer.Character,
						CurrentCamera
					}

					local hit = workspace:Raycast(v1590.Origin, v1590.Direction * 1500, raycastParams)

					if hit then
						t31.place(hit.Position)
					end
				end

				return
			end

			if p360.UserInputType ~= Enum.UserInputType.Keyboard or UserInputService:GetFocusedTextBox() then
				return
			end

			local KeyCode = p360.KeyCode

			task.defer(function()
				local u1594 = false

				pcall(function()
					u1594 = v1424._consumedKey == KeyCode or v1424._consumedAt and os.clock() - v1424._consumedAt < 0.3
				end)

				if u1594 then
					return
				end

				for _, v in pairs(t112) do
					local element = v.element

					if (type(element) ~= "table" or not element.Listening) and v1580(v) == KeyCode then
						task.spawn(pcall, v.run)
					end
				end
			end)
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
			if t3.hookKick then
				task.spawn(t16.send, "Disconnected", "**" .. LocalPlayer.DisplayName .. "** got kicked or disconnected." .. (t3.autoReconnect and " Rejoining..." or ""), 15680580)
			end

			if t3.autoReconnect then
				task.delay(4, v110)
			end
		end)
	end)
	pcall(function()
		v34(LocalPlayer.CharacterAdded, function()
			t84.noclipped = {}
			t36.busy = false
		end)
	end)
	task.spawn(function()
		for i = 1, 30 do
			if t2.alive and not t36.hook() then
				task.wait(1)

				continue
			end

			return
		end
	end)
	task.spawn(function()
		task.wait(1.5)

		local t113 = {}

		pcall(function()
			t113 = table.clone(v1424.Tabs or {})
		end)

		for _, v in ipairs(t113) do
			if t2.alive then
				task.spawn(pcall, function()
					v:Build()
				end)
				task.wait()

				continue
			end

			return
		end

		local v1602 = t110.get()

		if v1602 and t2.alive then
			local ok, result, result2 = pcall(function()
				return v1424:LoadConfig(v1602)
			end)

			if ok and result then
				v39("Auto Load", "Loaded config \"" .. v1602 .. "\".", "Success")
			else
				v39("Auto Load", "Could not load \"" .. v1602 .. "\": " .. tostring(result2 or result), "Warning")
			end
		end
	end)
end

v36("Watch", 1, t101.step)
v36("FarmGuard", 1, t20.step)