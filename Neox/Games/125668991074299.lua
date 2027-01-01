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

local spilled = {
	Players = game:GetService("Players"),
	RunService = game:GetService("RunService"),
	ReplicatedStorage = game:GetService("ReplicatedStorage"),
	HttpService = game:GetService("HttpService"),
	TeleportService = game:GetService("TeleportService")
}
local v5, t1, t2, v8, v9, v10, v11, v12, v13, v14
local v15, v16, v17, v18, v19, v20, t3

do
	local Lighting = game:GetService("Lighting")

	spilled.VirtualUser = game:GetService("VirtualUser")
	spilled.UserInputService = game:GetService("UserInputService")
	spilled.GuiService = game:GetService("GuiService")
	spilled.CollectionService = game:GetService("CollectionService")
	spilled.LocalPlayer = spilled.Players.LocalPlayer

	local function v23()
		local ok, result = pcall(function()
			return getgenv()
		end)
		local _G_ = ok and type(result) == "table" and result or _G

		return _G_
	end

	spilled.v26 = v23()

	if type(spilled.v26.NEOX_BAI_Unload) == "function" then
		pcall(spilled.v26.NEOX_BAI_Unload)
	end

	local function v27()
		local t4 = {
			"https://github.com/hassanxzayn-lua/Nucleus-UI/releases/latest/download/NucleusUI.lua",
			"https://github.com/hassanxzayn-lua/Nucleus-UI/releases/download/v4.14.1/NucleusUI.lua"
		}

		for i = 1, 4 do
			local ok, result = pcall(game.HttpGet, game, t4[(i - 1) % #t4 + 1])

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

	spilled.v34 = v27()

	if not spilled.v34 then
		pcall(function()
			game:GetService("StarterGui"):SetCore("SendNotification", {
				Title = "NEOX HUB",
				Text = "Could not download the UI. Check your internet and run the script again.",
				Duration = 10
			})
		end)

		return
	end

	spilled.t5 = {
		alive = true,
		paused = false,
		tried = {},
		startClock = os.clock(),
		lastCash = nil,
		stats = {
			earned = 0,
			runs = 0,
			shipped = 0,
			blips = 0,
			breakers = 0,
			cords = 0,
			resumes = 0,
			upgrades = 0,
			racks = 0,
			crates = 0,
			codes = 0,
			decisions = 0,
			phases = 0,
			architects = 0,
			powered = 0,
			seated = 0,
			plugged = 0,
			bought = 0,
			spent = 0,
			recycled = 0,
			opened = 0,
			flattened = 0,
			hired = 0,
			deals = 0,
			dealsPaid = 0,
			doors = 0,
			moves = 0,
			towers = 0,
			sold = 0,
			soldCash = 0,
			builds = 0,
			glitches = 0,
			sentOff = 0,
			gpuUps = 0
		}
	}
	spilled.t6 = {
		paused = false,
		loopDelay = 2,
		cashReserve = 0,
		autoBuildAll = false,
		autoSellSpare = false,
		autoDeals = false,
		dealSkip = false,
		autoCool = false,
		autoCordFix = false,
		autoHotRoom = false,
		autoSendOff = false,
		autoUpgradeGpu = false,
		autoSellPicked = false,
		autoSellWeak = false,
		sellPicks = {},
		shopAuto = false,
		shopAutoId = nil,
		shopAutoMax = 1,
		upgradeGain = 25,
		coolAt = 32,
		autoPremises = false,
		autoTowers = false,
		towerMax = 6,
		hookDeal = false,
		hookMove = false,
		hookUpgrade = false,
		hookGlitch = false,
		autoTrain = false,
		autoResume = false,
		cordTeleport = false,
		autoHire = false,
		hireRoles = {},
		hireTrait = nil,
		hookHire = false,
		trainWhenFull = false,
		autoMachines = false,
		autoAssemble = false,
		autoCables = false,
		autoBuyParts = false,
		autoBuyCards = false,
		autoBuyLeads = false,
		buyShare = 50,
		autoRecycle = false,
		autoOpenBoxes = false,
		autoFlatten = false,
		hookDemand = false,
		hookHot = false,
		autoBlip = false,
		autoBreakers = false,
		cordAlert = false,
		autoElectrician = false,
		electricianPick = {},
		autoArchitect = false,
		autoDecide = false,
		decideMode = nil,
		autoBuild = false,
		buildCrew = nil,
		autoRacks = false,
		rackKind = nil,
		rackLimit = 0,
		autoDaily = false,
		autoCodes = false,
		walkOn = false,
		walkSpeed = 24,
		jumpOn = false,
		jumpPower = 60,
		noclip = false,
		infJump = false,
		hideScreen = false,
		lowGraphics = false,
		bgNoRender = false,
		fpsCapOn = false,
		fps = 60,
		webhook = "",
		hookPing = false,
		pingId = "",
		hookShip = false,
		hookCord = false,
		hookTrip = false,
		hookPhase = false,
		hookKick = false,
		hookReport = false,
		hookEvery = 30,
		pingHop = false,
		hopPing = 400,
		antiAfk = false,
		autoReconnect = false,
		rejoinOn = false,
		rejoinHours = 3
	}
	v5 = function(p1)
		return spilled.t6[p1] == true
	end
	t1 = {}
	t2 = {}
	v8 = function(p2, p3)
		local connection = p2:Connect(function(...)
			pcall(p3, ...)
		end)

		table.insert(t1, connection)

		return connection
	end
	v9 = function(p4, p5, p6)
		if t2[p4] then
			return
		end

		local t7 = {}

		t2[p4] = t7
		task.spawn(function()
			while spilled.t5.alive and t2[p4] == t7 do
				if not spilled.t5.paused or p4 == "Watch" or p4 == "AntiAfk" then
					pcall(p6)
				end

				if t2[p4] ~= t7 then
					break
				end

				task.wait(p5 and p5 > 0 and p5 or nil)
			end
		end)
	end
	v10 = function(p7)
		t2[p7] = nil
	end
	v11 = function(p8, p9, p10)
		pcall(function()
			spilled.v34:Notify(p8, p9, p10 or "Info", 4)
		end)
	end
	v12 = function(p11, p12)
		local v37 = spilled.t5.tried[p11]

		if v37 and os.clock() < v37 then
			return true
		end

		if p12 then
			spilled.t5.tried[p11] = os.clock() + p12
		end

		return false
	end
	v13 = function(p13, p14)
		return tonumber(p13) or p14 or 0
	end
	v14 = function(p15)
		local v38 = math.max(math.floor(p15), 0)
		local v39 = v38 // 3600
		local v40 = v38 % 3600 // 60
		local v41 = v38 % 60

		if v39 > 0 then
			return string.format("%dh %02dm", v39, v40)
		end

		return string.format("%dm %02ds", v40, v41)
	end

	local function v42(p16)
		local v43 = math.floor(v13(p16, 0))
		local v44 = tostring(math.abs(v43)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")

		return (v43 < 0 and "-" or "") .. v44
	end

	v15 = function(p17)
		local v45 = v13(p17, 0)
		local v46 = math.abs(v45)

		for _, v in ipairs({
			{
				1e12,
				"T"
			},
			{
				1e9,
				"B"
			},
			{
				1000000,
				"M"
			},
			{
				1000,
				"K"
			}
		}) do
			if v[1] <= v46 then
				return string.format("%s%.2f%s", v45 < 0 and "-" or "", v46 / v[1], v[2])
			end
		end

		return v42(v45)
	end
	v16 = function()
		local ok, result = pcall(function()
			return workspace:GetServerTimeNow()
		end)
		local now = ok and result or os.time()

		return now
	end
	v17 = function(p18)
		return spilled.LocalPlayer:GetAttribute(p18)
	end
	v18 = function()
		return spilled.LocalPlayer.Character
	end
	v19 = function()
		local Character = spilled.LocalPlayer.Character

		return Character and Character:FindFirstChild("HumanoidRootPart") or nil
	end
	v20 = function()
		local Character = spilled.LocalPlayer.Character

		return Character and Character:FindFirstChildOfClass("Humanoid") or nil
	end
	t3 = {
		saved = nil,
		apply = function(p19)
			if p19 and not t3.saved then
				t3.saved = {
					shadows = Lighting.GlobalShadows
				}
				pcall(function()
					t3.saved.quality = settings().Rendering.QualityLevel
					settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
				end)
				Lighting.GlobalShadows = false
			elseif not p19 and t3.saved then
				local saved = t3.saved

				t3.saved = nil
				Lighting.GlobalShadows = saved.shadows
				pcall(function()
					if saved.quality then
						settings().Rendering.QualityLevel = saved.quality
					end
				end)
			end
		end
	}
end

local v55, v56

do
	local function v57(p20)
		local v58 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p20)
		local ok, result = pcall(function()
			return game:HttpGet(v58)
		end)

		if not ok then
			return {}
		end

		local ok2, result2 = pcall(function()
			return spilled.HttpService:JSONDecode(result)
		end)

		if ok2 and type(result2) == "table" and type(result2.data) == "table" then
			return result2.data
		end

		return {}
	end
	local function v63(p21)
		pcall(function()
			spilled.TeleportService:TeleportToPlaceInstance(game.PlaceId, p21, spilled.LocalPlayer)
		end)
	end

	v55 = function(p22)
		local t8 = {}
		local v65 = v57
		local v66 = p22 and "Asc" or "Desc"

		for _, v in ipairs(v65(v66)) do
			if v.id ~= game.JobId then
				if (v.playing or 0) < (v.maxPlayers or 0) then
					if p22 then
						if not ((v.playing or 0) > 0) then
							continue
						end
					end

					table.insert(t8, v)
				end
			end
		end

		if #t8 == 0 then
			return false
		end

		v63(p22 and t8[1].id or t8[math.random(1, #t8)].id)

		return true
	end
	v56 = function()
		if #spilled.Players:GetPlayers() <= 1 then
			pcall(function()
				spilled.TeleportService:Teleport(game.PlaceId, spilled.LocalPlayer)
			end)
		else
			v63(game.JobId)
		end
	end
end

local function v69(p23)
	if type(setfpscap) == "function" then
		pcall(setfpscap, p23)

		return true
	end

	return false
end

local v70

do
	local function v71(p24, p25)
		pcall(function()
			p24:Set(p25)
		end)
		pcall(function()
			local value = rawget(p24, "_frame")
			local Content = value and value:FindFirstChild("Content", true)

			if Content and Content:IsA("TextLabel") and Content.Text ~= p25 then
				Content.Text = p25
			end
		end)
	end
	local function v74(p26, p27, p28)
		local v75 = p28 or 0.5

		for _, v in ipairs(p27) do
			v.value = nil
			v.busy = false
			v.startedAt = 0
		end

		local function v78()
			local t9 = {}

			for _, v in ipairs(p27) do
				local value = v.value

				if v.busy then
					if os.clock() - v.startedAt > 4 then
						value = "Not responding"
					end
				end

				if value ~= false then
					table.insert(t9, (v.label and v.label .. ": " or "") .. tostring(value or "Checking..."))
				end
			end

			return table.concat(t9, "\n")
		end
		local function v83(p29)
			if p29.busy and os.clock() - p29.startedAt < 4 then
				return
			end

			local now = os.clock()

			p29.busy = true
			p29.startedAt = now
			task.spawn(function()
				local ok, result = pcall(p29.fn)

				if ok and result == false then
					p29.value = false
				elseif ok then
					p29.value = result ~= nil and tostring(result) or "None"
				else
					p29.value = "Error: " .. tostring(result):gsub("^.-:%d+: ", "")
				end

				p29.busy = false
			end)
		end

		if type(p26) ~= "table" then
			return
		end

		local u87

		local function v88()
			local ok, result = pcall(function()
				local value = rawget(p26, "_frame")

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
			local v93 = not ok or result ~= false

			return v93
		end
		local function v94()
			if not spilled.t5.alive or not v88() then
				return
			end

			for _, v in ipairs(p27) do
				v83(v)
			end

			local v97 = v78()

			if v97 ~= u87 then
				u87 = v97
				v71(p26, v97)
			end
		end

		v71(p26, v78())

		local n1 = 0
		local connection

		connection = spilled.RunService.Heartbeat:Connect(function()
			if not spilled.t5.alive then
				connection:Disconnect()

				return
			end

			if v75 <= os.clock() - n1 then
				n1 = os.clock()
				v94()
			end
		end)
		table.insert(t1, connection)
		task.spawn(function()
			while spilled.t5.alive do
				task.wait(v75 * 2)

				if v75 * 2 <= os.clock() - n1 then
					n1 = os.clock()
					v94()
				end
			end
		end)
	end

	v70 = function(p30, p31, p32)
		v74(p30, { {
			fn = p31
		} }, p32)
	end
end

local function v100(p33)
	local function v101(p34)
		if type(p34) == "table" then
			p34 = p34[1]
		end

		spilled.t6[p33] = p34
	end

	return v101
end

local t10 = {}
local v103

do
	v103 = function(p35, p36, p37, p38)
		local function v104(p39)
			pcall(p38, p39)
		end

		local v105 = p35:Toggle({
			Title = p36,
			Value = false,
			Flag = p37,
			Callback = v104
		})

		if v105 and (p36:sub(1, 5) == "Auto " or p36:sub(1, 4) == "Full") then
			table.insert(t10, v105)
		end

		return v105
	end
end

local function v106(p40, p41, p42, p43, p44, p45)
	local function v107(p46)
		if p45 then
			pcall(p45, p46)
		end

		if p46 then
			v9(p42, p43, p44)
		else
			v10(p42)
		end
	end

	return v103(p40, p41, p42, v107)
end
local function v108(p47, p48, p49, p50, p51, p52, p53, p54)
	local v109 = p47
	local Slider = p47.Slider
	local t11 = {
		Title = p48,
		Step = p53 or 1,
		Value = {
			Min = p50,
			Max = p51,
			Default = p52
		},
		Flag = p49,
		Callback = function(p55)
			pcall(p54, p55)
		end
	}

	return Slider(v109, t11)
end
local function v112(p56, p57, p58)
	local _

	return p56:Button({
		Title = p57,
		Callback = function()
			task.spawn(pcall, p58)
		end
	})
end
local function v115(p59, p60, p61)
	return p59:Paragraph({
		Title = p60,
		Content = p61
	})
end

local t12 = {}
local t13 = {
	since = nil
}

t13.step = function()
	local n2 = 0

	pcall(function()
		n2 = spilled.LocalPlayer:GetNetworkPing() * 1000
	end)

	if v13(spilled.t6.hopPing, 400) < n2 then
		t13.since = t13.since or os.clock()

		if os.clock() - t13.since > 20 and not v12("pingHop", 60) then
			v11("Server", "Ping is too high, finding a better server...", "Warning")

			if not v55(false) then
				v11("Server", "No other server found.", "Warning")
			end
		end
	else
		t13.since = nil
	end
end

local t14
local t15
local t16
local t17
local t18
local t19
local t20

t20 = {
	folder = function()
		local Shared = spilled.ReplicatedStorage:FindFirstChild("Shared")
		local RBXUtil = Shared and Shared:FindFirstChild("RBXUtil")

		return RBXUtil and RBXUtil:FindFirstChild("Net") or nil
	end,
	get = function(p62)
		local v128 = t20.folder()

		if v128 then
			return v128:FindFirstChild("RF/" .. p62) or v128:FindFirstChild("RE/" .. p62)
		end

		return nil
	end,
	invoke = function(p63, p64, ...)
		local v129 = t20.get(p63)

		if v129 then
			if v129:IsA("RemoteFunction") then
				local v130 = table.pack(...)
				local u131

				task.spawn(function()
					u131 = table.pack(pcall(v129.InvokeServer, v129, table.unpack(v130, 1, v130.n)))
				end)

				local now = os.clock()

				while not u131 do
					if os.clock() - now < (p64 or 10) then
						task.wait(0.05)

						continue
					end

					break
				end

				if u131 and u131[1] then
					return table.pack(table.unpack(u131, 2, u131.n))
				end

				return nil
			end
		end

		return nil
	end
}
t20.fire = function(p65, ...)
	local v133 = t20.get(p65)

	if v133 and v133:IsA("RemoteEvent") then
		return pcall(v133.FireServer, v133, ...)
	end

	return false
end
t20.ok = function(p66)
	if type(p66) ~= "table" then
		return false
	end

	local v134 = p66[1]

	if v134 == true then
		return true
	end

	if type(v134) == "table" then
		return v134.Ok == true or v134.ok == true
	end

	return false
end
t20.why = function(p67)
	if type(p67) ~= "table" then
		return "No answer from the server"
	end

	local v135 = p67[1]

	if type(v135) == "table" then
		local Text = v135.Text or v135.Msg or v135.Code

		if type(Text) == "string" and Text ~= "" then
			return Text
		end
	end

	local v137 = p67.n or #p67

	for i = v137, 1, -1 do
		if type(p67[i]) ~= "string" or p67[i] == "" then
			continue
		end

		return p67[i]
	end

	return "Not possible right now"
end

local t21 = {
	cache = {}
}

do
	t21.load = function(p68, p69)
		if not p68 then
			return nil
		end

		local fullName = p69 or p68:GetFullName()
		local v141 = t21.cache[fullName]

		if v141 ~= nil then
			local v142 = v141 or nil

			return v142
		end

		local t22

		task.spawn(function()
			local ok, result = pcall(require, p68)

			t22 = {
				ok = ok,
				res = result
			}
		end)

		local now = os.clock()

		while not t22 do
			if os.clock() - now < 4 then
				task.wait(0.05)

				continue
			end

			break
		end

		local res = t22 and t22.ok and type(t22.res) == "table" and t22.res

		res = res or false
		t21.cache[fullName] = res

		local v148 = res or nil

		return v148
	end
end

t21.cfg = function(p70)
	local Balancing = spilled.ReplicatedStorage:FindFirstChild("Balancing")
	local Core = Balancing and Balancing:FindFirstChild("Core")

	return t21.load(Core and Core:FindFirstChild(p70), "cfg:" .. p70)
end
t21.core = function(p71)
	local Shared = spilled.ReplicatedStorage:FindFirstChild("Shared")
	local Core = Shared and Shared:FindFirstChild("Core")

	return t21.load(Core and Core:FindFirstChild(p71), "core:" .. p71)
end

local t23

t23 = {
	replicaAt = 0,
	controller = function()
		if t23.ctl then
			return t23.ctl
		end

		if v12("dataCtl", 5) then
			return nil
		end

		local PlayerScripts = spilled.LocalPlayer:FindFirstChild("PlayerScripts")
		local Client = PlayerScripts and PlayerScripts:FindFirstChild("Client")
		local Init = Client and Client:FindFirstChild("Init")
		local Data = Init and Init:FindFirstChild("Data")
		local v158 = t21.load(Data and Data:FindFirstChild("DataController"), "dataController")

		if v158 and type(v158.GetLocalData) == "function" then
			t23.ctl = v158
		end

		return t23.ctl
	end
}
t23.scan = function()
	if type(getgc) ~= "function" or t23.scanning then
		return
	end

	t23.scanning = true
	task.spawn(function()
		local ok, result = pcall(getgc, true)

		if ok and type(result) == "table" then
			for _, v in ipairs(result) do
				if type(v) == "table" then
					local ok2, result2, result3 = pcall(function()
						return rawget(v, "Data"), rawget(v, "Tags")
					end)

					if ok2 and type(result2) == "table" and type(result3) == "table" and rawget(result3, "Player") == spilled.LocalPlayer and type(rawget(result2, "Training")) == "table" and type(rawget(result2, "Economy")) == "table" then
						t23.rep = v

						break
					end
				end
			end
		end

		t23.scanning = false
	end)
end
t23.valid = function(p72)
	return type(p72) == "table" and type(rawget(p72, "Data")) == "table" and type(p72.Data.Training) == "table"
end
t23.fromReplicaClient = function()
	local PlayerScripts = spilled.LocalPlayer:FindFirstChild("PlayerScripts")
	local Client = PlayerScripts and PlayerScripts:FindFirstChild("Client")
	local Init = Client and Client:FindFirstChild("Init")
	local Data = Init and Init:FindFirstChild("Data")
	local v170 = t21.load(Data and Data:FindFirstChild("ReplicaClient"), "replicaClient")

	if v170 then
		if type(v170.FromId) == "function" then
			for i = 1, 400 do
				local ok, result = pcall(v170.FromId, i)

				if ok and type(result) == "table" and type(result.Tags) == "table" and result.Tags.Player == spilled.LocalPlayer then
					if t23.valid(result) then
						return result
					end
				end
			end

			return nil
		end
	end

	return nil
end
t23.get = function()
	local rep = t23.rep

	if t23.valid(rep) then
		return rep.Data
	end

	t23.rep = nil

	if not v12("dataCtlGet", 4) then
		local v175 = t23.controller()

		if v175 and type(v175.GetPlayerData) == "function" then
			local ok, rep2 = pcall(v175.GetPlayerData, v175, spilled.LocalPlayer)

			if ok then
				if t23.valid(rep2) then
					t23.rep = rep2

					return rep2.Data
				end
			end
		end

		if v175 and not (type(v175.WaitForLocalData) ~= "function" or t23.waiting) then
			t23.waiting = true

			local now = os.clock()

			task.spawn(function()
				local ok, rep2 = pcall(v175.WaitForLocalData, v175)

				if ok then
					if t23.valid(rep2) then
						t23.rep = rep2
					end
				end

				t23.waiting = false
			end)
			task.delay(20, function()
				if t23.waiting and os.clock() - now >= 19 then
					t23.waiting = false
				end
			end)
		end
	end

	if not v12("dataRC", 10) then
		local v181 = t23.fromReplicaClient()

		if v181 then
			t23.rep = v181

			return v181.Data
		end
	end

	if not v12("dataScan", 30) then
		t23.scan()
	end

	local rep2 = t23.rep
	local Data = t23.valid(rep2) and rep2.Data or nil

	return Data
end
t23.cash = function()
	local v184 = t23.get()
	local v185 = v184 and v184.Economy and tonumber(v184.Economy.Cash)

	if v185 then
		return v185
	end

	local leaderstats = spilled.LocalPlayer:FindFirstChild("leaderstats")
	local Cash = leaderstats and (leaderstats:FindFirstChild("Cash") or leaderstats:FindFirstChildWhichIsA("NumberValue") or leaderstats:FindFirstChildWhichIsA("IntValue"))

	return Cash and tonumber(Cash.Value) or nil
end

do
	t23.spend = function()
		local v188 = t23.cash()

		if v188 then
			return v188 - v13(spilled.t6.cashReserve, 0)
		end

		return nil
	end
end

t23.tier = function()
	local v189 = t23.get()
	local Tier = v189 and v189.Premises and v189.Premises.Tier

	if type(Tier) == "string" and Tier ~= "" then
		return Tier
	end

	local v191 = t23.lot()
	local attribute = v191 and v191:GetAttribute("Premises")

	return type(attribute) == "string" and attribute or "Garage"
end
t23.lot = function()
	local Street = workspace:FindFirstChild("Street")
	local Lots = Street and Street:FindFirstChild("Lots")
	local children = Lots and Lots:GetChildren() or {}

	for _, child in ipairs(children) do
		if child:GetAttribute("OwnerUserId") == spilled.LocalPlayer.UserId then
			return child
		end
	end

	return nil
end

do
	t23.desertLot = function()
		local Desert = workspace:FindFirstChild("Desert")
		local Lots = Desert and Desert:FindFirstChild("Lots")
		local children = Lots and Lots:GetChildren() or {}

		for _, child in ipairs(children) do
			if child:GetAttribute("OwnerUserId") == spilled.LocalPlayer.UserId then
				return child
			end
		end

		return nil
	end
end

t23.find = function(p73, p74)
	if p73 then
		return (p73:FindFirstChild(p74, true))
	end

	return nil
end
t23.posOf = function(p75)
	if not p75 then
		return nil
	end

	if p75:IsA("BasePart") then
		return p75.Position
	end

	if not p75:IsA("Model") then
		if p75:IsA("Attachment") then
			return p75.WorldPosition
		end

		return nil
	end

	local ok, result = pcall(p75.GetPivot, p75)

	return ok and result.Position or nil
end

local v205

do
	v205 = function(p76)
		local v206 = t23.lot()
		local v207 = t23.desertLot()

		return t23.find(v206, p76) or t23.find(v207, p76)
	end
end

local v208

do
	local function v209(p77)
		if type(p77) == "number" then
			return p77 > 0
		end

		if type(p77) == "string" then
			return p77 ~= "" and p77 ~= "0" and p77:lower() ~= "false"
		end

		return p77 == true
	end

	v208 = function(p78)
		return v209(v17(p78))
	end
end

local t24

do
	t24 = {
		saved = nil,
		to = function(p79, p80)
			local v211 = v18()
			local v212 = v19()
			local v213 = v20()

			if not v211 or not v212 or not p79 then
				return false
			end

			if v213 and v213.Sit then
				v213.Sit = false
				task.wait(0.1)
			end

			local cFrame = p80 and CFrame.lookAt(p79, Vector3.new(p80.X, p79.Y, p80.Z)) or CFrame.new(p79)

			pcall(function()
				v211:PivotTo(cFrame)
				v212.AssemblyLinearVelocity = Vector3.zero
			end)

			return true
		end,
		near = function(p81, p82)
			local v215 = t23.posOf(p81)

			if not v215 then
				return false
			end

			local v216 = v19()
			local Position = v216 and v216.Position

			Position = Position or v215

			local vector3 = Vector3.new(Position.X - v215.X, 0, Position.Z - v215.Z)

			if vector3.Magnitude < 0.5 then
				vector3 = Vector3.new(0, 0, 1)
			end

			return t24.to(v215 + vector3.Unit * (p82 or 3) + Vector3.new(0, 3, 0), v215)
		end
	}
end

do
	t24.save = function()
		local v219 = v19()

		return v219 and v219.CFrame or nil
	end
end

t24.back = function(p83)
	local v220 = v18()

	if p83 then
		if v220 then
			pcall(function()
				v220:PivotTo(p83)
			end)
		end
	end
end
t24.myLot = function()
	local v221 = t23.lot()
	local v222 = v221 and (t23.find(v221, "Spawn") or t23.find(v221, "OwnerSpawn"))

	if v222 then
		return t24.to(t23.posOf(v222) + Vector3.new(0, 3, 0))
	end

	return false, "Your lot is still loading"
end

do
	t24.desert = function()
		local v223 = t23.desertLot()
		local v224 = v223 and (t23.find(v223, "Spawn") or t23.find(v223, "OwnerSpawn"))

		if v224 then
			return t24.to(t23.posOf(v224) + Vector3.new(0, 3, 0))
		end

		local Desert = workspace:FindFirstChild("Desert")
		local Frontage = Desert and Desert:FindFirstChild("Frontage")
		local Model = Frontage and Frontage:FindFirstChildWhichIsA("Model")

		if Model then
			return t24.near(Model, 6)
		end

		return false, "You don't own a desert plot yet"
	end
end

t24.dealer = function()
	local TownTunnel = workspace:FindFirstChild("TownTunnel")
	local Dealer = TownTunnel and TownTunnel:FindFirstChild("Dealer")
	local SalesSpot = Dealer and (Dealer:FindFirstChild("SalesSpot") or Dealer:FindFirstChild("Counter"))

	if SalesSpot then
		return t24.near(SalesSpot, 4)
	end

	return false, "The dealer is still loading"
end
t24.place = function(p84)
	local v231 = t23.find(t23.tier() == "DesertHall" and t23.desertLot() or t23.lot(), p84)

	if v231 then
		return t24.near(v231, 4)
	end

	return false, "Still loading"
end
t24.panel = function()
	local v232 = t23.tier() == "DesertHall"
	local v233 = t23.find(v232 and t23.desertLot() or t23.lot(), "Panel")

	if v233 then
		return t24.near(v233, 4)
	end

	return false, "Your panel is still loading"
end

local t25 = {
	hooked = false,
	noclipped = {}
}

t25.walk = function(p85)
	local v235 = v20()

	if p85 then
		if v235 and not t25.baseSpeed then
			t25.baseSpeed = v235.WalkSpeed
		end
	else
		if v235 and t25.baseSpeed then
			v235.WalkSpeed = t25.baseSpeed
		end

		t25.baseSpeed = nil
	end
end

do
	t25.stepped = function()
		if not spilled.t5.alive then
			return
		end

		local v236 = v18()
		local v237 = v20()

		if not v236 or not v237 then
			return
		end

		if v5("walkOn") and v237.WalkSpeed ~= v13(spilled.t6.walkSpeed, 24) then
			v237.WalkSpeed = v13(spilled.t6.walkSpeed, 24)
		end

		if v5("jumpOn") then
			if v237.UseJumpPower then
				if v237.JumpPower ~= v13(spilled.t6.jumpPower, 60) then
					v237.JumpPower = v13(spilled.t6.jumpPower, 60)
				end
			else
				local jumpHeight = v13(spilled.t6.jumpPower, 60) ^ 2 / (2 * workspace.Gravity)

				if math.abs(v237.JumpHeight - jumpHeight) > 0.05 then
					v237.JumpHeight = jumpHeight
				end
			end
		end

		if v5("noclip") then
			for _, descendant in ipairs(v236:GetDescendants()) do
				if descendant:IsA("BasePart") and descendant.CanCollide then
					t25.noclipped[descendant] = true
					descendant.CanCollide = false
				end
			end
		elseif next(t25.noclipped) then
			for k in pairs(t25.noclipped) do
				if k.Parent then
					k.CanCollide = true
				end
			end

			table.clear(t25.noclipped)
		end
	end
end

do
	t25.hook = function()
		if t25.hooked then
			return
		end

		t25.hooked = true
		v8(spilled.RunService.Stepped, t25.stepped)
		v8(spilled.UserInputService.JumpRequest, function()
			local v242 = v20()

			if v5("infJump") then
				if v242 then
					v242:ChangeState(Enum.HumanoidStateType.Jumping)
				end
			end
		end)
	end
end

local t26

do
	t26 = {
		note = "Idle",
		lastGen = nil,
		cordSeen = nil,
		cfg = function()
			return t21.cfg("Training")
		end,
		save = function()
			local v244 = t23.get()

			return v244 and type(v244.Training) == "table" and v244.Training or nil
		end,
		gens = function()
			local v245 = t26.cfg()

			return v245 and type(v245.Generations) == "table" and v245.Generations or {}
		end,
		genDef = function(p86)
			for _, v in ipairs(t26.gens()) do
				if v.Gen == p86 then
					return v
				end
			end

			return nil
		end,
		genName = function(p87)
			local v248 = t26.genDef(p87)

			return v248 and v248.Name or p87 and p87 >= 0 and "Gen " .. p87 or "No model"
		end
	}
end

do
	t26.nextGen = function(p88)
		if not p88 then
			return nil
		end

		local v249 = v13(p88.Gen, -1) + 1

		return t26.genDef(v249) and v249 or nil
	end
end

t26.order = function()
	local Shop = t21.cfg("Shop")

	return Shop and Shop.PremisesOrder or {
		"Garage",
		"Apartment",
		"SmallWarehouse",
		"BigWarehouse",
		"DesertHall"
	}
end
t26.reached = function(p89)
	if not p89 then
		return true
	end

	local v251 = t26.order()
	local v252 = table.find(v251, p89)
	local v253 = table.find(v251, t23.tier())

	if p89 ~= "DesertHall" then
		return v252 ~= nil and v253 ~= nil and v253 >= v252
	end

	local v254 = t23.get()
	local Desert = v254 and v254.Sites and v254.Sites.Desert

	return (v208("BuildOpen") or Desert and Desert.Build and v13(Desert.Build.Phase, 0) >= 7) == true or v253 == v252
end
t26.waiting = function(p90)
	local v256 = t26.nextGen(p90)
	local v257 = v256 and t26.genDef(v256)

	if v257 and v257.NeedsPremises and not t26.reached(v257.NeedsPremises) then
		return v257.WaitsText or "That model needs a bigger building"
	end

	return nil
end
t26.progress = function(p91)
	if type(p91) == "table" then
		if p91.Active and not (v13(p91.Size, 0) <= 0) then
			return math.clamp(v13(p91.Done, 0) / v13(p91.Size, 1), 0, 1)
		end
	end

	return 0
end
t26.start = function()
	local TrainingIntent = t20.invoke("TrainingIntent", 10, "StartRun")

	if t20.ok(TrainingIntent) then
		local stats = spilled.t5.stats

		stats.runs += 1
		t26.note = "Started training " .. t26.genName(t26.nextGen(t26.save()))

		return true
	end

	t26.note = "Training: " .. t20.why(TrainingIntent)

	return false, t20.why(TrainingIntent)
end
t26.setPaused = function(p92)
	local TrainingIntent = t20.invoke("TrainingIntent", 10, "PauseRun", p92)

	return t20.ok(TrainingIntent), t20.why(TrainingIntent)
end

do
	t26.looseCord = function()
		for _, v in ipairs(spilled.CollectionService:GetTagged("Part")) do
			if v:IsA("Model") and v:GetAttribute("Glitch") == true and v:IsDescendantOf(workspace) then
				local attribute = v:GetAttribute("Owner")

				if attribute == nil or attribute == spilled.LocalPlayer.UserId then
					return v
				end
			end
		end

		return nil
	end
end

t26.goToCord = function()
	local v264 = t26.looseCord()

	if v264 then
		return t24.near(v264, 2.5)
	end

	return false, "No loose cord right now"
end
t26.glitchAge = function()
	local v265 = tonumber(v17("GlitchAt"))

	if not v265 then
		return nil
	end

	local v266 = v16() - v265

	if v266 < 0 or v266 > 3600 then
		return nil
	end

	return v266
end
t26.fixBlip = function()
	local v267 = tonumber(v17("GlitchTarget"))

	if not v267 then
		return false
	end

	local BreakerIntent = t20.invoke("BreakerIntent", 8, v267, true)

	if t20.ok(BreakerIntent) then
		local stats = spilled.t5.stats

		stats.blips += 1
		t26.note = "Fixed a power blip on breaker " .. v267

		return true
	end

	return false
end
t26.demandFull = function()
	local v270 = v13(v17("DemandCap"), 0)

	return v270 > 0 and v13(v17("SiteCompute"), 0) >= v270
end
t26.step = function()
	local v271 = t26.demandFull()

	if t26.wasFull == false and v271 and v5("hookDemand") then
		task.spawn(t14.send, "Demand Is Full", "**" .. spilled.LocalPlayer.DisplayName .. "**: your compute now fills the demand cap. Train the next model to earn more.", 16096779, {
			ping = true
		})
	end

	t26.wasFull = v271

	local v272 = t26.save()

	if v272 then
		local v273 = v13(v272.Gen, -1)

		if t26.lastGen and t26.lastGen < v273 then
			local stats = spilled.t5.stats

			stats.shipped += 1

			if v5("hookShip") then
				task.spawn(t14.send, "Model Shipped", "**" .. spilled.LocalPlayer.DisplayName .. "** shipped **Gen " .. v273 .. ": " .. t26.genName(v273) .. "** (grade " .. tostring(v272.Grade or v17("Grade") or "?") .. ").", 2278750, {
					ping = true
				})
			end
		end

		t26.lastGen = v273
	end

	local Glitch = v17("Glitch")

	if Glitch == "PowerBlip" and v5("autoBlip") and not v12("blipFix", 2) then
		t26.fixBlip()
	end

	if Glitch == "LooseCord" and t26.cordSeen ~= v17("GlitchAt") then
		t26.cordSeen = v17("GlitchAt")

		local stats = spilled.t5.stats

		stats.cords += 1

		if v5("cordAlert") then
			v11("Loose Cord", "A blue network cord came loose. Plug it back in within 25 seconds for an A grade.", "Warning")
		end

		if v5("cordTeleport") then
			task.delay(0.3, t26.goToCord)
		end

		if v5("hookCord") then
			task.spawn(t14.send, "Loose Cord", "**" .. spilled.LocalPlayer.DisplayName .. "**: a network cord came loose during training. Plug it back in fast.", 16096779, {
				ping = true
			})
		end
	end

	if not v272 then
		local TrainPhase = v17("TrainPhase")

		if v5("autoTrain") and (TrainPhase == nil or TrainPhase == "") and not v12("startRun", 20) then
			t26.start()
		end

		return
	end

	local Run = v272.Run or {}

	if Run.Active then
		if Run.Paused and v5("autoResume") and not v12("resume", 10) and t26.setPaused(false) then
			local stats = spilled.t5.stats

			stats.resumes += 1
			t26.note = "Resumed your training run"
		end

		return
	end

	if v5("autoTrain") and not v12("startRun", 15) then
		if t15.ready() then
			t26.note = "Waiting to move to a bigger place first"

			return
		end

		if v5("trainWhenFull") and not t26.demandFull() then
			t26.note = "Waiting until your compute fills the demand cap"

			return
		end

		if not t26.nextGen(v272) then
			t26.note = "Every model is trained"

			return
		end

		local v280 = t26.waiting(v272)

		if v280 then
			t26.note = v280

			return
		end

		t26.start()
	end
end
t26.text = function()
	local v281 = t26.save()
	local t27 = {}

	if v281 then
		local v283 = v13(v281.Gen, -1)

		table.insert(t27, "Model: " .. (v283 >= 0 and "Gen " .. v283 .. " " .. t26.genName(v283) or "None yet") .. "   Grade: " .. tostring(v17("Grade") or v281.Grade or "-"))

		local Run = v281.Run or {}

		if Run.Active then
			local v285 = tostring(v17("TrainPhase") or "Training")

			table.insert(t27, "Training: Gen " .. tostring(Run.Gen) .. " " .. t26.genName(Run.Gen) .. "  " .. string.format("%.1f%%", t26.progress(Run) * 100) .. (Run.Paused and "  (PAUSED)" or "") .. "   Phase: " .. v285)
		else
			local v286 = t26.nextGen(v281)

			table.insert(t27, "Training: " .. (v286 and "Ready for Gen " .. v286 .. " " .. t26.genName(v286) or "Every model is trained") .. (v286 and t26.waiting(v281) and "  (" .. t26.waiting(v281) .. ")" or ""))
		end
	else
		table.insert(t27, "Waiting for your game data...")
	end

	local Glitch = v17("Glitch")
	local v288 = t26.glitchAge()
	local glitch = "None"

	if type(Glitch) == "string" and Glitch ~= "" then
		glitch = Glitch

		if type(v288) == "number" then
			local v290 = math.floor(v13(v288, 0))
			local v291 = v290 <= 25 and "  (fix now for an A)"

			if not v291 then
				v291 = v290 <= 60 and "  (late fix still helps)"
				v291 = v291 or "  (too late)"
			end

			glitch ..= "  " .. v290 .. "s" .. v291
		end
	end

	table.insert(t27, "Glitch: " .. glitch)
	table.insert(t27, "Income: $" .. v15(v17("IncomePerMin")) .. "/min   Compute: " .. v15(v17("SiteCompute")) .. " TF   Demand Cap: " .. v15(v17("DemandCap")) .. " TF")
	table.insert(t27, "Now: " .. t26.note)

	return table.concat(t27, "\n")
end

local t28

do
	t28 = {
		note = "Idle",
		pending = {},
		trips = {},
		reset = function(p93)
			local BreakerIntent = t20.invoke("BreakerIntent", 8, p93, true)

			return t20.ok(BreakerIntent), t20.why(BreakerIntent)
		end,
		onEvent = function(p94, p95, p96, p97)
			if p94 ~= "Tripped" or p97 == true then
				return
			end

			if p95 ~= nil then
				if p95 ~= spilled.LocalPlayer.UserId and p95 ~= spilled.LocalPlayer and tostring(p95) ~= tostring(spilled.LocalPlayer.UserId) then
					return
				end
			end

			local v294 = tonumber(p96)

			if not v294 then
				return
			end

			if v5("hookTrip") then
				task.spawn(t14.send, "Breaker Tripped", "**" .. spilled.LocalPlayer.DisplayName .. "**: breaker " .. v294 .. " tripped.", 15680580)
			end

			if v5("autoBreakers") then
				if not t28.pending[v294] then
					t28.pending[v294] = true
					task.spawn(function()
						for _, v in ipairs({
							1,
							3,
							6,
							12,
							20,
							30,
							45,
							60,
							60,
							60,
							60,
							60
						}) do
							task.wait(v)

							if not spilled.t5.alive or not v5("autoBreakers") then
								break
							end

							if t28.reset(v294) then
								local stats = spilled.t5.stats

								stats.breakers += 1
								t28.note = "Reset breaker " .. v294

								break
							end

							t28.note = "Breaker " .. v294 .. " is cooling down"
						end

						t28.pending[v294] = nil
					end)

					return
				end
			end
		end
	}
end

do
	t28.hook = function()
		if t28.hooked then
			return
		end

		local PowerEvent = t20.get("PowerEvent")

		if PowerEvent then
			if PowerEvent:IsA("RemoteEvent") then
				t28.hooked = true
				v8(PowerEvent.OnClientEvent, t28.onEvent)
			end
		end
	end
end

local t29

do
	t29 = {
		note = "Idle",
		cfg = function()
			return t21.cfg("Contractor")
		end,
		owned = function()
			local t30 = {}
			local v301 = t23.get()
			local Premises = v301 and v301.Premises

			Premises = Premises and v301.Premises.Upgrades

			local attribute, v304

			if type(Premises) == "table" then
				for k, Premise in pairs(Premises) do
					if type(k) == "number" and type(Premise) == "string" then
						t30[Premise] = true
					elseif type(k) == "string" and Premise then
						t30[k] = true
					end
				end

				v304 = t23.tier() == "DesertHall" and t23.desertLot() or t23.lot()
				attribute = v304 and v304:GetAttribute("Upgrades")
			elseif type(Premises) == "string" then
				for match in Premises:gmatch("[^,]+") do
					t30[match] = true
				end

				v304 = t23.tier() == "DesertHall" and t23.desertLot() or t23.lot()
				attribute = v304 and v304:GetAttribute("Upgrades")
			else
				local v308 = t23.tier() == "DesertHall" and t23.desertLot() or t23.lot()

				attribute = v308 and v308:GetAttribute("Upgrades")
			end

			if type(attribute) == "string" then
				for match in attribute:gmatch("[^,]+") do
					t30[match] = true
				end
			end

			return t30
		end
	}
end

t29.jobs = function(p98)
	local v310 = t29.cfg()
	local t31 = {}

	if not v310 then
		return t31
	end

	local Order = v310.Order or {}

	for _, v in ipairs(Order) do
		local Jobs = v310.Jobs and v310.Jobs[v]

		if Jobs and (p98 == nil or Jobs.Premises == p98) then
			table.insert(t31, Jobs)
		end
	end

	return t31
end

local function label(p99)
	return tostring(p99.Name) .. "  ($" .. v15(p99.Price) .. ")"
end

t29.label = label
t29.names = function()
	local t32 = {}
	local v318, v319, v320 = ipairs(t29.jobs(nil))
	local v321 = geniter(v318, v319, v320)
	local v322 = table.pack(v321())

	if v322[1] then
		local v323 = v322[3]
		local insert = table.insert
		local v325 = t32

		while true do
			insert(v325, t29.label(v323))

			local v326 = table.pack(v321())

			if v326[1] then
				v323 = v326[3]
				insert = table.insert
				v325 = t32
			else
				break
			end
		end
	end

	return t32
end
t29.order = function(p100)
	local ContractorIntent = t20.invoke("ContractorIntent", 10, "Order", p100)

	if t20.ok(ContractorIntent) then
		local stats = spilled.t5.stats

		stats.upgrades += 1

		return true
	end

	return false, t20.why(ContractorIntent)
end
t29.next = function()
	local v329 = t29.owned()
	local electricianPick = spilled.t6.electricianPick
	local v331 = type(electricianPick) ~= "table" or next(electricianPick) == nil

	for _, v in ipairs(t29.jobs(t23.tier())) do
		if v329[v.Id] or not v331 and not electricianPick[t29.label(v)] or v12("job:" .. v.Id) then
			continue
		end

		local v334 = true
		local ipairs_ = ipairs
		local Requires = v.Requires or {}

		for _, Require in ipairs_(Requires) do
			if not v329[Require] then
				v334 = false
			end
		end

		if v334 then
			return v
		end
	end

	return nil
end
t29.step = function()
	if not v5("autoElectrician") or v12("elecTry", 10) then
		return
	end

	local v339 = t29.next()

	if not v339 then
		t29.note = "Every electrician job here is done"

		return
	end

	local v340 = t23.spend()

	if v340 and v340 < v13(v339.Price, 0) then
		t29.note = "Saving up for " .. v339.Name .. " ($" .. v15(v339.Price) .. ")"

		return
	end

	local v341, v342 = t29.order(v339.Id)

	if v341 then
		t29.note = "Ordered " .. v339.Name
		v12("elecTry", 20)
	else
		t29.note = v339.Name .. ": " .. tostring(v342)
		v12("job:" .. v339.Id, 60)
	end
end
t29.premises = function()
	local Moving = t21.cfg("Moving")
	local Order = Moving and Moving.Order or {
		"Garage",
		"Apartment",
		"SmallWarehouse",
		"BigWarehouse"
	}
	local v345 = table.find(Order, t23.tier())
	local v346 = v345 and Order[v345 + 1]

	return v346, v346 and Moving and Moving.Prices and Moving.Prices[v346]
end
t29.buyPremises = function()
	local v347 = t29.premises()

	if not v347 then
		return false, "You already have the biggest place"
	end

	local PremisesIntent = t20.invoke("PremisesIntent", 10, "Buy", v347)

	if t20.ok(PremisesIntent) then
		return true, v347
	end

	return false, t20.why(PremisesIntent)
end
t29.text = function()
	local v349 = t29.owned()
	local v350 = t29.jobs(t23.tier())
	local n3 = 0

	for _, v in ipairs(v350) do
		if v349[v.Id] then
			n3 += 1
		end
	end

	local v354, v355 = t29.premises()
	local v357 = "Premises: " .. t23.tier() .. "   Cash: $" .. v15(t23.cash())
	local nextPremises = v354 and v354 .. " ($" .. v15(v355) .. ")" or "None"
	local v359 = "Now: " .. t29.note
	local t33 = {
		v357,
		"Next Premises: " .. nextPremises,
		"Electrician Jobs Here: " .. n3 .. " / " .. #v350,
		v359
	}

	return table.concat(t33, "\n")
end

local t34

do
	t34 = {
		note = "Idle",
		save = function()
			local v361 = t23.get()
			local Sites = v361 and v361.Sites

			return Sites and v361.Sites.Desert or nil
		end
	}
end

do
	t34.owned = function()
		local v363 = t34.save()

		return v363 ~= nil and v13(v363.Owned, 0) > 0
	end
end

do
	t34.table = function()
		return v205("ArchitectTable")
	end
end

t34.atTable = function(p101)
	local v364 = t34.table()

	if not v364 then
		return nil, "The drawing table is still loading"
	end

	local v365 = t24.save()

	t24.near(v364, 3)
	task.wait(0.4)

	local v366 = table.pack(pcall(p101))

	task.wait(0.2)

	if v365 then
		t24.back(v365)
	end

	if v366[1] then
		return table.unpack(v366, 2, v366.n)
	end

	return nil, tostring(v366[2])
end
t34.hire = function()
	local ArchitectIntent = t20.invoke("ArchitectIntent", 10, "Hire")

	if not t20.ok(ArchitectIntent) then
		if tostring(t20.why(ArchitectIntent)):find("table") then
			ArchitectIntent = t34.atTable(function()
				return t20.invoke("ArchitectIntent", 10, "Hire")
			end)
		end
	end

	if not t20.ok(ArchitectIntent) then
		return false, t20.why(ArchitectIntent)
	end

	local stats = spilled.t5.stats

	stats.architects += 1

	return true
end
t34.options = function(p102)
	local ArchitectChoices = t21.cfg("ArchitectChoices")
	local Decisions = ArchitectChoices and ArchitectChoices.Decisions

	return Decisions and ArchitectChoices.Decisions[p102]
end
t34.decide = function()
	local PlansDecision = v17("PlansDecision")

	if type(PlansDecision) ~= "string" or PlansDecision == "" then
		return false, "Nothing to decide right now"
	end

	local v372 = t34.options(PlansDecision)

	if not v372 then
		return false, "Unknown decision"
	end

	local Arlo = v372.Arlo

	if spilled.t6.decideMode == "Random Pick" and type(v372.Options) == "table" and #v372.Options > 0 then
		local v374 = v372.Options[math.random(1, #v372.Options)]

		Arlo = v374 and (v374.Id or v374.Key) or Arlo
	elseif spilled.t6.decideMode == "First Option" and type(v372.Options) == "table" and v372.Options[1] then
		Arlo = v372.Options[1].Id or v372.Options[1].Key or Arlo
	end

	if not Arlo then
		return false, "No option"
	end

	local ArchitectIntent = t20.invoke("ArchitectIntent", 10, "Decide", PlansDecision, Arlo)
	local stats

	if t20.ok(ArchitectIntent) then
		if t20.ok(ArchitectIntent) then
			stats = spilled.t5.stats
			stats.decisions += 1

			local Title = v372.Title or PlansDecision

			t34.note = Title .. ": picked " .. tostring(Arlo)

			return true
		end
	else
		ArchitectIntent = t34.atTable(function()
			return t20.invoke("ArchitectIntent", 10, "Decide", PlansDecision, Arlo)
		end)

		if t20.ok(ArchitectIntent) then
			stats = spilled.t5.stats
			stats.decisions += 1
			t34.note = (v372.Title or PlansDecision) .. ": picked " .. tostring(Arlo)

			return true
		end
	end

	return false, t20.why(ArchitectIntent)
end
t34.crew = function()
	local Build = t21.cfg("Build")
	local Default = Build and Build.Crew and Build.Crew.Default or 4

	return tonumber(spilled.t6.buildCrew) or Default
end
t34.startPhase = function()
	local BuildIntent = t20.invoke("BuildIntent", 10, "Start", t34.crew())

	if not t20.ok(BuildIntent) then
		return false, t20.why(BuildIntent)
	end

	local stats = spilled.t5.stats

	stats.phases += 1

	return true
end
t34.setCrew = function(p103)
	local BuildIntent = t20.invoke("BuildIntent", 10, "Crew", p103)

	return t20.ok(BuildIntent), t20.why(BuildIntent)
end
t34.phaseName = function(p104)
	local Build = t21.cfg("Build")
	local Phases = Build and Build.Phases and Build.Phases[p104]

	return Phases and Phases.Name or "Phase " .. tostring(p104)
end

local function v385()
	if not t34.owned() then
		t34.note = "You don't own the desert land yet"

		return
	end

	local PlansDone = v208("PlansDone")

	if v5("autoArchitect") and not (PlansDone or v208("PlansHired") or v12("archHire", 30)) then
		local v387, v388 = t34.hire()

		t34.note = v387 and "Hired the architect" or "Architect: " .. tostring(v388)
	end

	if v5("autoDecide") then
		if not v12("archDecide", 5) then
			local PlansDecision = v17("PlansDecision")

			if type(PlansDecision) == "string" and PlansDecision ~= "" then
				local v390, v391 = t34.decide()

				if not v390 then
					t34.note = "Decision: " .. tostring(v391)
					v12("archDecide", 20)
				end
			end
		end
	end

	if v5("autoBuild") then
		local v392, v393, v394, v395

		if PlansDone then
			if not v208("BuildOpen") then
				v392 = v13(v17("BuildSecondsLeft"), 0) > 0
				v392 = v392 and not v208("BuildPaused")

				if not (v392 or v12("buildStart", 20)) then
					v393 = v13(v17("BuildPhase"), 0)
					v394, v395 = t34.startPhase()

					if v394 then
						t34.note = "Started " .. t34.phaseName(v393 + 1)

						if v5("hookPhase") then
							task.spawn(t14.send, "Desert Build", "**" .. spilled.LocalPlayer.DisplayName .. "** started " .. t34.phaseName(v393 + 1) .. ".", 3900150)
						end
					else
						t34.note = "Build: " .. tostring(v395)
					end
				end
			end
		elseif v13(t34.save() and t34.save().Plans and t34.save().Plans.Done, 0) > 0 and not v208("BuildOpen") then
			v392 = v13(v17("BuildSecondsLeft"), 0) > 0

			if not (v392 and not v208("BuildPaused") or v12("buildStart", 20)) then
				v393 = v13(v17("BuildPhase"), 0)
				v394, v395 = t34.startPhase()

				if v394 then
					t34.note = "Started " .. t34.phaseName(v393 + 1)

					if v5("hookPhase") then
						task.spawn(t14.send, "Desert Build", "**" .. spilled.LocalPlayer.DisplayName .. "** started " .. t34.phaseName(v393 + 1) .. ".", 3900150)
					end
				else
					t34.note = "Build: " .. tostring(v395)
				end
			end
		end
	end
end

local s1 = "step"

t34[s1] = v385
t34.text = function()
	if not t34.save() then
		return "Waiting for your game data..."
	end

	local v398 = "Desert Land: " .. (t34.owned() and "Owned" or "Not owned")
	local architect = v208("PlansDone") and "Blueprints done"

	if not architect then
		architect = v208("PlansHired")

		if architect then
			local tostring_ = tostring

			architect = "Drawing " .. tostring_(v17("PlansStage") or "") .. "  " .. v14(v13(v17("PlansSecondsLeft"), 0)) .. " left"
		end

		architect = architect or "Not hired"
	end

	local v401 = "Architect: " .. architect
	local v402 = "Decision Waiting: " .. (type(v17("PlansDecision")) == "string" and v17("PlansDecision") ~= "" and v17("PlansDecision") or "None")
	local v403 = v208("BuildOpen") and "The hall is built"

	if not v403 then
		v403 = "Phase " .. tostring(v17("BuildPhase") or 0) .. " / 7" .. (v13(v17("BuildSecondsLeft"), 0) > 0 and "  " .. v14(v13(v17("BuildSecondsLeft"), 0)) .. " left" or "") .. (v208("BuildPaused") and "  (PAUSED: cash)" or "")
	end

	local v404 = "Build: " .. v403 .. "   Crew: " .. tostring(v17("BuildCrew") or "-")
	local v405 = "Now: " .. t34.note
	local t35 = {
		v398,
		v401,
		v402,
		v404,
		v405
	}

	return table.concat(t35, "\n")
end

local t36

do
	t36 = {
		note = "Idle",
		cfg = function()
			return t21.cfg("Staff")
		end,
		kinds = function()
			local v407 = t36.cfg()
			local t37 = {}
			local KindOrder = v407 and v407.KindOrder

			KindOrder = KindOrder or {
				"Liquid",
				"Datacenter",
				"GenA",
				"GenB"
			}

			for _, v in ipairs(KindOrder) do
				local Kinds = v407 and v407.Kinds and v407.Kinds[v]

				table.insert(t37, Kinds and Kinds.Name or v)
			end

			return t37
		end
	}
end

t36.kindKey = function(p105)
	local v413 = t36.cfg()
	local KindOrder = v413 and v413.KindOrder

	KindOrder = KindOrder or {}

	for _, v in ipairs(KindOrder) do
		local Kinds = v413.Kinds and v413.Kinds[v]

		if Kinds and Kinds.Name == p105 then
			return v
		end
	end

	return v413 and v413.DefaultKind or "Liquid"
end

do
	t36.hallTier = function()
		local v418 = t23.get()

		if v418 and v418.At == "Desert" then
			return "DesertHall"
		end

		if v208("BuildOpen") then
			return "DesertHall"
		end

		return t23.tier()
	end
end

do
	t36.bays = function(p106)
		local Handling = t21.cfg("Handling")
		local RackBays = Handling and Handling.Names and Handling.Names.RackBays or "RackBays"
		local Assets = spilled.ReplicatedStorage:FindFirstChild("Assets")
		local Premises = Assets and Assets:FindFirstChild("Premises")
		local v423 = Premises and Premises:FindFirstChild(p106)
		local v424 = v423 and v423:FindFirstChild(RackBays)
		local t38 = {}
		local children = v424 and v424:GetChildren() or {}

		for _, child in ipairs(children) do
			if child:IsA("BasePart") then
				local attribute = child:GetAttribute("Bay")

				if type(attribute) ~= "string" then
					attribute = string.match(child.Name, "^Bay_(.+)$")
				end

				if type(attribute) == "string" then
					table.insert(t38, attribute)
				end
			end
		end

		table.sort(t38, function(p107, p108)
			local v430, v431 = string.match(p107, "^(%a*)(%d*)")
			local v432, v433 = string.match(p108, "^(%a*)(%d*)")

			if v430 == v432 then
				return (tonumber(v431) or 0) < (tonumber(v433) or 0)
			end

			return (v430 or "") < (v432 or "")
		end)

		return t38
	end
end

t36.json = function(p109)
	local v434 = v17(p109)

	if type(v434) ~= "string" or v434 == "" then
		return {}
	end

	local ok, result = pcall(spilled.HttpService.JSONDecode, spilled.HttpService, v434)

	return ok and type(result) == "table" and result or {}
end
t36.freeBays = function()
	local v437 = t36.hallTier()
	local t39 = {}

	for _, v in ipairs(t36.json("StaffOrders")) do
		if type(v) == "table" and v.Bay then
			t39[v.Bay] = true
		end
	end

	local t40 = {}

	for _, v in ipairs(t36.json("StaffBays")) do
		if type(v) == "table" and type(v.Bay) == "string" then
			t40[v.Bay] = true
		end
	end

	for _, v in ipairs(spilled.CollectionService:GetTagged("Part")) do
		local attribute = v:GetAttribute("Bay")

		if not (type(attribute) ~= "string" or v:GetAttribute("Owner") ~= spilled.LocalPlayer.UserId or t40[attribute]) then
			t39[attribute] = true
		end
	end

	local t41 = {}

	for _, v in ipairs(t36.bays(v437)) do
		if not t39[v] then
			table.insert(t41, v)
		end
	end

	return t41, #t36.json("StaffOrders")
end

do
	t36.order = function(p110, p111)
		local StaffIntent = t20.invoke("StaffIntent", 10, "Order", {
			Bay = p110,
			Kind = p111
		})

		if not t20.ok(StaffIntent) then
			return false, t20.why(StaffIntent)
		end

		local stats = spilled.t5.stats

		stats.racks += 1

		return true
	end
end

t36.step = function()
	if v5("autoRacks") then
		if not v12("rackTry", 6) then
			if not v208("StaffUnlocked") then
				t36.note = "Technicians are locked: set up one rack by hand at your desert site first"

				return
			end

			if v13(v17("StaffHired"), 0) <= 0 then
				t36.note = "Hire at least one technician on the computer first"

				return
			end

			if v17("StaffPaused") ~= nil and v17("StaffPaused") ~= false and v17("StaffPaused") ~= "" then
				t36.note = "Technicians are paused: not enough cash for their wage"

				return
			end

			local v452 = v13(spilled.t6.rackLimit, 0)

			if v452 > 0 and v452 <= spilled.t5.stats.racks then
				t36.note = "Reached your rack order limit"

				return
			end

			local v453 = t36.cfg()
			local v454, v455 = t36.freeBays()

			if v13(v453 and v453.MaxOrders, 24) <= v455 then
				t36.note = "The work order list is full"

				return
			end

			local v456 = t23.spend()

			if v456 and v456 <= 0 then
				t36.note = "Keeping your cash reserve"

				return
			end

			local v457 = t36.kindKey(spilled.t6.rackKind)

			for _, v in ipairs(v454) do
				if v12("bay:" .. v) then
					continue
				end

				local v460, v461 = t36.order(v, v457)

				if v460 then
					t36.note = "Ordered a rack in bay " .. v

					return
				end

				t36.note = "Bay " .. v .. ": " .. tostring(v461)
				v12("bay:" .. v, 120)

				if tostring(v461):lower():find("cash") then
					v12("rackTry", 30)

					return
				end
			end

			if #v454 == 0 then
				t36.note = "No free bays left"
			end

			return
		end
	end
end
t36.text = function()
	local v462, v463 = t36.freeBays()
	local t42 = {
		"Technicians: " .. tostring(v17("StaffHired") or 0) .. "   Busy: " .. tostring(v17("StaffBusy") or 0) .. "   Unlocked: " .. (v208("StaffUnlocked") and "Yes" or "No"),
		"Hall: " .. t36.hallTier() .. "   Free Bays: " .. #v462 .. "   Orders Waiting: " .. v463,
		"Racks Ordered This Session: " .. spilled.t5.stats.racks,
		"Now: " .. t36.note
	}

	return table.concat(t42, "\n")
end

local t43

t43 = {
	note = "Idle",
	TRAITS = {
		"Pro",
		"Quick",
		"Thrifty",
		"Plain"
	},
	mod = function()
		return t21.core("Crew")
	end,
	state = function()
		local v470 = t43.mod()
		local v471 = t23.get()

		if not v470 or not v471 or type(v470.Read) ~= "function" then
			return nil
		end

		local ok, result = pcall(v470.Read, v471.Staff)

		return ok and type(result) == "table" and result or nil
	end
}
t43.roleNames = function()
	local Staff = t21.cfg("Staff")
	local t44 = {}
	local RoleOrder = Staff and Staff.RoleOrder

	RoleOrder = RoleOrder or {
		"Technician",
		"Recycler",
		"Cabler"
	}

	for _, v in ipairs(RoleOrder) do
		local Roles = Staff and Staff.Roles and Staff.Roles[v]

		table.insert(t44, Roles and Roles.Plural or v)
	end

	return t44
end
t43.roleKey = function(p112)
	local Staff = t21.cfg("Staff")
	local RoleOrder = Staff and Staff.RoleOrder

	RoleOrder = RoleOrder or {}

	for _, v in ipairs(RoleOrder) do
		local Roles = Staff.Roles and Staff.Roles[v]

		if Roles and (Roles.Plural == p112 or v == p112) then
			return v
		end
	end

	return nil
end
t43.rank = function(p113)
	local hireTrait = spilled.t6.hireTrait

	if hireTrait == "Cheapest Pay" then
		return ({
			Thrifty = 1,
			Plain = 2,
			Quick = 3,
			Pro = 4
		})[p113] or 9
	end

	if hireTrait == "Cheapest Fee" then
		return ({
			Plain = 1,
			Thrifty = 2,
			Quick = 3,
			Pro = 4
		})[p113] or 9
	end

	return table.find(t43.TRAITS, p113) or 9
end
t43.best = function()
	local v486 = t43.mod()
	local v487 = t43.state()

	if not v486 or not v487 then
		return nil, "Waiting for your game data"
	end

	local t45 = {}
	local hireRoles = type(spilled.t6.hireRoles) == "table" and spilled.t6.hireRoles or {}

	for k in pairs(hireRoles) do
		local v491 = t43.roleKey(k)

		if v491 then
			t45[v491] = true
		end
	end

	if next(t45) == nil then
		return nil, "Pick which crew roles to hire"
	end

	local ok, result = pcall(v486.Applicants, v487)

	if not ok or type(result) ~= "table" or #result == 0 then
		return nil, "No applicants yet"
	end

	local v494 = t23.spend() or 0
	local v495
	local v496

	for _, v in ipairs(result) do
		if type(v) == "table" then
			if t45[v.Role] and not (v.Taken or v12("hire:" .. tostring(v.Key))) then
				local ok2, result2, result3 = pcall(v486.CanHire, v487, v.Key, v494)

				if ok2 and result2 then
					if not v495 or t43.rank(v.Trait) < t43.rank(v495.Trait) or t43.rank(v.Trait) == t43.rank(v495.Trait) and v13(v.Fee, 0) < v13(v495.Fee, 0) then
						v495 = v
					end
				elseif ok2 and result3 == "CantAfford" then
					v496 = "Saving up to hire a " .. tostring(v.Role)
				end
			end
		end
	end

	if v495 then
		return v495
	end

	return nil, v496 or "Nobody to hire right now"
end
t43.one = function()
	local v502, v503 = t43.best()

	if not v502 then
		return false, v503
	end

	local StaffIntent = t20.invoke("StaffIntent", 10, "HireApplicant", v502.Key)

	if not t20.ok(StaffIntent) then
		v12("hire:" .. tostring(v502.Key), 120)

		return false, t20.why(StaffIntent)
	end

	local stats = spilled.t5.stats

	stats.hired += 1

	local v506 = (v502.Trait ~= "Plain" and v502.Trait .. " " or "") .. tostring(v502.Role) .. " " .. tostring(v502.Name)

	t43.note = "Hired " .. v506

	if v5("hookHire") then
		task.spawn(t14.send, "Crew Hired", "**" .. spilled.LocalPlayer.DisplayName .. "** hired " .. v506 .. ".", 2278750)
	end

	return true, v506
end
t43.step = function()
	if not v5("autoHire") or v12("hireTry", 15) then
		return
	end

	local v507, v508 = t43.one()

	if not v507 then
		t43.note = tostring(v508)
	end
end
t43.text = function()
	local v509 = t43.mod()
	local v510 = t43.state()
	local t46 = {}
	local Staff = t21.cfg("Staff")
	local RoleOrder = Staff and Staff.RoleOrder or {}

	for _, v in ipairs(RoleOrder) do
		local n4 = 0

		if v509 and v510 and type(v509.Count) == "function" then
			local ok, result = pcall(v509.Count, v510, v)

			n4 = ok and v13(result, 0) or 0
		end

		local Roles = Staff.Roles and Staff.Roles[v]
		local insert = table.insert
		local v521 = t46
		local Plural = Roles and Roles.Plural or v
		local tostring_ = tostring
		local Max = Roles and Roles.Max

		insert(v521, Plural .. ": " .. n4 .. "/" .. tostring_(Max or "?"))
	end

	return table.concat({
		table.concat(t46, "   "),
		"Hired This Session: " .. spilled.t5.stats.hired,
		"Now: " .. t43.note
	}, "\n")
end

local t47

do
	t47 = {
		note = "Idle",
		codes = function()
			local Codes = t21.cfg("Codes")
			local t48 = {}
			local Definitions = Codes and Codes.Definitions or {}

			for k, Definition in pairs(Definitions) do
				if type(Definition) ~= "table" or Definition.Enabled ~= false then
					table.insert(t48, k)
				end
			end

			for _, v in ipairs({
				"20KCCU",
				"GARAGE",
				"OVERCLOCK",
				"40KCCU",
				"DESERT",
				"SANDSTORM"
			}) do
				if not table.find(t48, v) then
					table.insert(t48, v)
				end
			end

			table.sort(t48)

			return t48
		end,
		redeemed = function()
			local v533 = t23.get()
			local t49 = {}
			local RedeemedCodes = v533 and v533.RedeemedCodes

			RedeemedCodes = RedeemedCodes or {}

			for k, RedeemedCode in pairs(RedeemedCodes) do
				if type(k) == "string" then
					t49[k:upper()] = true
				elseif type(RedeemedCode) == "string" then
					t49[RedeemedCode:upper()] = true
				end
			end

			return t49
		end,
		code = function(p114)
			local v538 = tostring(p114 or ""):gsub("^%s+", ""):gsub("%s+$", "")

			if v538 == "" then
				return false, "Type a code first."
			end

			local RedeemCodeRF = t20.invoke("RedeemCodeRF", 10, v538)

			if not t20.ok(RedeemCodeRF) then
				return false, t20.why(RedeemCodeRF)
			end

			local stats = spilled.t5.stats

			stats.codes += 1

			return true
		end
	}
end

do
	t47.allCodes = function()
		local v541 = t47.redeemed()
		local n5 = 0
		local v543, v544, v545 = ipairs(t47.codes())
		local v546 = geniter(v543, v544, v545)
		local v547 = table.pack(v546())

		if v547[1] then
			local v548 = v547[3]

			while true do
				if v541[v548:upper()] then
					local v549 = table.pack(v546())

					if v549[1] then
						v548 = v549[3]
					else
						break
					end
				else
					if t47.code(v548) then
						n5 += 1
					end

					task.wait(1.2)

					local v550 = table.pack(v546())

					if not v550[1] then
						break
					end

					v548 = v550[3]
				end
			end
		end

		local note = n5 > 0

		if note then
			note = "Redeemed " .. n5 .. " code" .. (n5 == 1 and "" or "s")
		end

		t47.note = note or "No new codes"

		return n5
	end
end

do
	t47.daily = function()
		local CrateIntent = t20.invoke("CrateIntent", 10, "Daily", "Daily")

		if not t20.ok(CrateIntent) then
			return false, t20.why(CrateIntent)
		end

		local stats = spilled.t5.stats

		stats.crates += 1
		t47.note = "Claimed the daily crate"

		return true
	end
end

do
	t47.step = function()
		if v5("autoDaily") then
			if not v12("dailyCrate", 300) then
				t47.daily()
			end
		end

		if v5("autoCodes") then
			if not v12("codesAuto", 1800) then
				t47.allCodes()
			end
		end
	end
end

local t50 = {
	saved = {},
	game = {}
}

do
	t50.snapshot = function()
		local PlayerGui = spilled.LocalPlayer:FindFirstChildOfClass("PlayerGui")
		local children = PlayerGui and PlayerGui:GetChildren()

		children = children or {}

		for _, child in ipairs(children) do
			if child:IsA("ScreenGui") then
				t50.game[child] = true
			end
		end
	end
end

t50.snapshot()
t50.isGame = function(p115)
	if not p115.Name:find("Nucleus") then
		if not p115.Name:find("NEOX") then
			return t50.game[p115] == true or p115.Name == "ScreenGui" or p115.Name == "Cmdr"
		end
	end

	return false
end
t50.apply = function(p116)
	local PlayerGui = spilled.LocalPlayer:FindFirstChildOfClass("PlayerGui")

	if not PlayerGui then
		return
	end

	if p116 then
		for _, child in ipairs(PlayerGui:GetChildren()) do
			if child:IsA("ScreenGui") then
				if child.Enabled and t50.isGame(child) and t50.saved[child] == nil then
					t50.saved[child] = true
					child.Enabled = false
				end
			end
		end
	else
		for k in pairs(t50.saved) do
			if k.Parent then
				k.Enabled = true
			end
		end

		table.clear(t50.saved)
	end
end

local t51

t51 = {
	track = function()
		local v564 = t23.cash()

		if not v564 then
			return
		end

		if spilled.t5.lastCash and spilled.t5.lastCash < v564 then
			local stats = spilled.t5.stats

			stats.earned += v564 - spilled.t5.lastCash
		end

		spilled.t5.lastCash = v564
	end,
	boosts = function()
		local t52 = {}

		for _, v in ipairs({
			"Income",
			"Train"
		}) do
			local v569 = v13(v17("Boost" .. v .. "Until"), 0) - v16()

			if v569 > 0 then
				table.insert(t52, (v == "Income" and "2x Cash " or "2x Training ") .. v14(v569))
			end
		end

		local v570 = #t52 > 0 and table.concat(t52, "   ")

		return v570 or "None"
	end,
	account = function()
		local v571 = t26.save()
		local v573 = "Cash: $" .. v15(t23.cash()) .. "   Income: $" .. v15(v17("IncomePerMin")) .. "/min   Power Bill: $" .. v15(v17("BillPerMin")) .. "/min"
		local v574 = "Compute: " .. v15(v17("SiteCompute")) .. " TF   Serving: " .. v15(v17("SiteServeTF")) .. " TF   Paid: " .. v15(v17("SitePaidTF")) .. " TF"
		local v575 = "Demand Cap: " .. v15(v17("DemandCap")) .. " TF   Power: " .. v15(v17("SiteWatts")) .. " W / " .. v15(v17("SiteCapacity")) .. " W"
		local v576 = v571 and v13(v571.Gen, -1) >= 0
		local v577 = "Model: " .. (v576 and "Gen " .. v571.Gen .. " " .. t26.genName(v571.Gen) or "None") .. "   Premises: " .. t23.tier()
		local v578 = "Boosts: " .. t51.boosts()
		local t53 = {
			v573,
			v574,
			v575,
			v577,
			v578
		}

		return table.concat(t53, "\n")
	end
}
t51.session = function()
	local stats = spilled.t5.stats
	local v580 = math.max((os.clock() - spilled.t5.startClock) / 3600, 0.016666666666666666)
	local t54 = {
		"Time: " .. v14(os.clock() - spilled.t5.startClock) .. "   Cash Earned: $" .. v15(stats.earned) .. "   Per Hour: $" .. v15(stats.earned / v580),
		"Runs Started: " .. stats.runs .. "   Models Shipped: " .. stats.shipped .. "   Runs Resumed: " .. stats.resumes,
		"Power Blips Fixed: " .. stats.blips .. "   Breakers Reset: " .. stats.breakers .. "   Loose Cords: " .. stats.cords,
		"Glitches Auto Fixed: " .. stats.glitches .. "   Containers Sent Off: " .. stats.sentOff,
		"Electrician Jobs: " .. stats.upgrades .. "   Racks Ordered: " .. stats.racks .. "   Crew Hired: " .. stats.hired .. "   Build Phases: " .. stats.phases .. "   Decisions: " .. stats.decisions,
		"Contracts Signed: " .. stats.deals .. "   Contracts Collected: " .. stats.dealsPaid .. "   Cooling Doors Opened: " .. stats.doors .. "   Moves: " .. stats.moves .. "   Towers Bought: " .. stats.towers,
		"Daily Crates: " .. stats.crates .. "   Codes: " .. stats.codes .. "   Machines Switched On: " .. stats.powered .. "   Parts Fitted: " .. stats.seated .. "   Cables Plugged: " .. stats.plugged .. "   Parts Bought: " .. stats.bought .. "   Boxes Recycled: " .. stats.recycled .. "   Boxes Opened: " .. stats.opened .. "   Boxes Flattened: " .. stats.flattened
	}

	return table.concat(t54, "\n")
end

do
	t51.server = function()
		local n6 = 0

		pcall(function()
			n6 = math.floor(spilled.LocalPlayer:GetNetworkPing() * 1000)
		end)

		local v591 = "Players: " .. #spilled.Players:GetPlayers() .. " / " .. spilled.Players.MaxPlayers
		local v592 = "Ping: " .. n6 .. " ms"
		local v593 = "Server Age: " .. v14(workspace.DistributedGameTime)
		local v594 = string.sub(game.JobId, 1, 18)
		local v595 = #game.JobId > 18 and "..." or ""
		local t55 = {
			v591,
			v592,
			v593,
			"Job Id: " .. v594 .. v595
		}

		return table.concat(t55, "\n")
	end
end

t14 = {
	request = function()
		local request_ = type(request) == "function" and request

		return request_ or type(http_request) == "function" and http_request or type(syn) == "table" and syn.request or nil
	end
}
t14.send = function(p117, p118, p119, p120)
	local v597 = p120 or {}
	local v598 = tostring(spilled.t6.webhook or "")

	if not v598:match("^https://") then
		return false, "Paste your Discord webhook link first."
	end

	local v599 = t14.request()

	if not v599 then
		return false, "Your executor can't send webhooks."
	end

	local t56 = {
		embeds = { {
			title = p117,
			description = p118,
			color = p119 or 9133302,
			author = {
				name = spilled.LocalPlayer.DisplayName .. " (@" .. spilled.LocalPlayer.Name .. ")"
			},
			thumbnail = {
				url = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. spilled.LocalPlayer.UserId .. "&width=150&height=150&format=png"
			},
			footer = {
				text = "NEOX HUB | Build an AI"
			},
			timestamp = DateTime.now():ToIsoDate()
		} }
	}
	local v601 = tostring(spilled.t6.pingId or ""):gsub("%D", "")

	if v597.ping and v5("hookPing") and #v601 > 5 then
		t56.content = "<@" .. v601 .. ">"
	end

	local ok, result = pcall(v599, {
		Url = v598,
		Method = "POST",
		Headers = {
			["Content-Type"] = "application/json"
		},
		Body = spilled.HttpService:JSONEncode(t56)
	})

	if ok then
		return true
	end

	return false, tostring(result)
end
t14.report = function()
	return t51.account() .. "\n\n" .. t51.session()
end

local t57 = {
	note = "Idle",
	skip = {},
	mine = function()
		local t58 = {}

		for _, v in ipairs(spilled.CollectionService:GetTagged("Part")) do
			if v:IsA("Model") and v:GetAttribute("Owner") == spilled.LocalPlayer.UserId then
				if v:IsDescendantOf(workspace) then
					table.insert(t58, v)
				end
			end
		end

		return t58
	end,
	uid = function(p121)
		return p121:GetAttribute("Uid")
	end,
	isCase = function(p122)
		return p122:GetAttribute("MachineJson") ~= nil or p122:GetAttribute("Kind") == "Case"
	end
}

do
	t57.idle = function(p123)
		if not t57.isCase(p123) or p123:GetAttribute("Running") == true then
			return false
		end

		local attribute = p123:GetAttribute("Need")

		if type(attribute) == "string" and attribute ~= "" then
			return false
		end

		local attribute2 = p123:GetAttribute("Heat")

		if attribute2 ~= nil and attribute2 ~= "Ok" then
			return false
		end

		local attribute3 = p123:GetAttribute("State")

		return attribute3 ~= "Held" and attribute3 ~= "Boxed"
	end
end

t57.toOpenBase = function(p124)
	return p124:GetAttribute("Kind") == "Box" and p124:GetAttribute("Open") ~= true and p124:GetAttribute("Flat") ~= true and p124:GetAttribute("State") == "Loose"
end
t57.role = function(p125)
	local Bulk = t21.core("Bulk")

	if Bulk and type(Bulk.Role) == "function" then
		local ok, result = pcall(Bulk.Role, p125:GetAttribute("PartId"))

		if ok then
			return result
		end
	end

	return nil
end
t57.toSendOff = function(p126)
	return t57.role(p126) == "Container" and p126:GetAttribute("Open") == true and v13(p126:GetAttribute("Items"), 0) <= 0 and p126:GetAttribute("State") == "Loose" and not (v13(p126:GetAttribute("LeavesIn"), 0) > 0)
end
t57.toFlattenBase = function(p127)
	local v614 = t57.role(p127) ~= "Container" and p127:GetAttribute("Kind") == "Box" and v13(p127:GetAttribute("Items"), 0) <= 0

	return v614 and p127:GetAttribute("Open") == true and p127:GetAttribute("Flat") ~= true and p127:GetAttribute("Content") == nil and v13(p127:GetAttribute("Count"), 0) <= 0 and p127:GetAttribute("State") == "Loose"
end
t57.counts = function()
	local t59 = {
		cases = 0,
		running = 0,
		idle = 0,
		hot = 0,
		need = 0,
		boxes = 0,
		empty = 0
	}

	for _, v in ipairs(t57.mine()) do
		if t57.isCase(v) then
			t59.cases += 1

			if v:GetAttribute("Running") == true then
				t59.running += 1
			elseif t57.idle(v) then
				t59.idle += 1
			end

			local attribute = v:GetAttribute("Heat")

			if attribute ~= nil and attribute ~= "Ok" then
				t59.hot += 1
			end

			local attribute2 = v:GetAttribute("Need")

			if type(attribute2) == "string" and attribute2 ~= "" then
				t59.need += 1
			end
		elseif t57.toOpen(v) then
			t59.boxes += 1
		elseif t57.toFlatten(v) then
			t59.empty += 1
		end
	end

	return t59
end
t57.act = function(p128, p129)
	local v620 = t57.uid(p128)

	if v620 == nil then
		return false, "No id"
	end

	local v621 = t23.posOf(p128)
	local v622 = v19()

	if v621 and v622 and (v622.Position - v621).Magnitude > 6 then
		t24.near(p128, 2.5)
		task.wait(0.3)
	end

	local PartIntent = t20.invoke("PartIntent", 8, p129, v620)

	return t20.ok(PartIntent), t20.why(PartIntent)
end
t57.batch = function(p130, p131, p132, p133, p134)
	local t60 = {}

	for _, v in ipairs(t57.mine()) do
		local v627 = t57.uid(v)

		if v627 ~= nil and not t57.skip[p131 .. tostring(v627)] and p130(v) then
			table.insert(t60, v)
		end
	end

	if #t60 == 0 then
		return 0
	end

	local v628 = v19()

	if v628 then
		table.sort(t60, function(p135, p136)
			return ((t23.posOf(p135) or v628.Position) - v628.Position).Magnitude < ((t23.posOf(p136) or v628.Position) - v628.Position).Magnitude
		end)
	end

	local v629 = t24.save()
	local n7 = 0

	for i = 1, math.min(p132, #t60) do
		if not spilled.t5.alive then
			break
		end

		local v632 = t60[i]
		local v633, v634 = t57.act(v632, p131)

		if v633 then
			n7 += 1

			local stats = spilled.t5.stats

			stats[p133] += 1
		else
			t57.skip[p131 .. tostring(t57.uid(v632))] = true
			task.delay(300, function()
				t57.skip[p131 .. tostring(t57.uid(v632))] = nil
			end)
			t57.note = p134 .. ": " .. tostring(v634)
		end

		task.wait(0.25)
	end

	if v629 then
		t24.back(v629)
	end

	if n7 > 0 then
		t57.note = p134 .. " " .. n7
	end

	return n7
end
t57.powerOn = function(p137)
	local t61 = {}

	for _, v in ipairs(t57.mine()) do
		local v639 = t57.uid(v)

		if v639 ~= nil then
			if not t57.skip["Power" .. tostring(v639)] and t57.idle(v) then
				table.insert(t61, v)
			end
		end
	end

	if #t61 == 0 then
		return 0
	end

	local v640 = t24.save()
	local n8 = 0

	for i = 1, math.min(p137, #t61) do
		local v643 = t61[i]

		if t57.act(v643, "Power") then
			local now = os.clock()

			while os.clock() - now < 5 and v643:GetAttribute("Running") ~= true do
				task.wait(0.25)
			end

			if v643:GetAttribute("Running") == true then
				n8 += 1

				local stats = spilled.t5.stats

				stats.powered += 1
			else
				t57.act(v643, "Power")

				local v646 = t57.uid(v643)

				t57.skip["Power" .. tostring(v646)] = true
				task.delay(600, function()
					local skip = t57.skip

					skip["Power" .. tostring(v646)] = nil
				end)
			end
		else
			local v648 = t57.uid(v643)

			t57.skip["Power" .. tostring(v648)] = true
			task.delay(300, function()
				local skip = t57.skip

				skip["Power" .. tostring(v648)] = nil
			end)
		end
	end

	if v640 then
		t24.back(v640)
	end

	if n8 > 0 then
		t57.note = "Switched on " .. n8 .. " machine" .. (n8 == 1 and "" or "s")
	end

	return n8
end

do
	t57.step = function()
		if v5("autoMachines") and not v12("machinesOn", 15) then
			t57.powerOn(6)
		end

		if v5("autoOpenBoxes") and not v12("openBoxes", 8) then
			t57.batch(t57.toOpen, "OpenBox", 8, "opened", "Opened")
		end

		if v5("autoFlatten") then
			if not v12("flattenBoxes", 10) then
				t57.batch(t57.toFlatten, "Flatten", 8, "flattened", "Flattened")
			end
		end

		if v5("autoSendOff") and not v12("sendOff", 15) then
			t57.batch(t57.toSendOff, "DockLeave", 4, "sentOff", "Sent off")
		end

		if v5("hookHot") then
			local hot = t57.counts().hot

			if hot > 0 then
				if (t57.lastHot or 0) == 0 then
					local spawn = task.spawn
					local send = t14.send

					spawn(send, "Machines Overheating", "**" .. spilled.LocalPlayer.DisplayName .. "**: " .. hot .. " machine" .. (hot == 1 and " is" or "s are") .. " too hot. Add cooling.", 15680580, {
						ping = true
					})
				end
			end

			t57.lastHot = hot
		end
	end
end

t57.text = function()
	local v653 = t57.counts()

	return table.concat({
		"Machines: " .. v653.cases .. "   Running: " .. v653.running .. "   Switched Off: " .. v653.idle,
		"Too Hot: " .. v653.hot .. "   Missing Power, Cable Or Cooling: " .. v653.need,
		"Unopened Boxes: " .. v653.boxes .. "   Empty Boxes: " .. v653.empty,
		"Now: " .. t57.note
	}, "\n")
end

local t62

t62 = {
	note = "Idle",
	skip = {},
	mine = {},
	busy = false,
	seatKinds = {
		Motherboard = true,
		Cpu = true,
		Cooler = true,
		Ram = true,
		Gpu = true,
		Storage = true,
		Psu = true,
		Fan = true
	},
	cableTypes = {
		"Power",
		"Net"
	},
	defs = function()
		if t62.defCache then
			return t62.defCache
		end

		local Hardware = t21.cfg("Hardware")

		if not Hardware or type(Hardware.Parts) ~= "table" then
			return nil
		end

		local defCache = {}

		for _, part in pairs(Hardware.Parts) do
			if type(part) == "table" and type(part.Id) == "string" then
				defCache[part.Id] = part
			end
		end

		t62.defCache = defCache

		return defCache
	end
}
t62.def = function(p138)
	local v659 = t62.defs()

	return v659 and type(p138) == "string" and v659[p138] or nil
end
t62.cableDef = function(p139)
	local Cables = t21.cfg("Cables")
	local Cables2 = Cables and Cables.Cables

	return type(Cables2) == "table" and type(p139) == "string" and Cables2[p139] or nil
end
t62.skipFor = function(p140, p141)
	t62.skip[p140] = os.clock() + (p141 or 120)
end

do
	t62.skipped = function(p142)
		local v662 = t62.skip[p142]

		if v662 and os.clock() < v662 then
			return true
		end

		t62.skip[p142] = nil

		return false
	end
end

t62.send = function(p143, p144, ...)
	local attribute = p143 and p143:GetAttribute("Intent")
	local v664 = type(attribute) == "string" and attribute ~= ""
	local v665 = t20.invoke(v664 and attribute or "PartIntent", 8, p144, ...)

	return t20.ok(v665), t20.why(v665)
end
t62.go = function(p145)
	local v666 = t23.posOf(p145)
	local v667 = v19()

	if not v666 or not v667 then
		return false
	end

	if (v667.Position - v666).Magnitude > 5 then
		t24.near(p145, 2.5)
		task.wait(0.35)
	end

	return true
end
t62.held = function(p146)
	return p146 and p146.Parent and p146:GetAttribute("State") == "Held" and p146:GetAttribute("Holder") == spilled.LocalPlayer.UserId
end
t62.machine = function(p147)
	local attribute = p147:GetAttribute("MachineJson")

	if type(attribute) ~= "string" or attribute == "" then
		return nil
	end

	local ok, result = pcall(spilled.HttpService.JSONDecode, spilled.HttpService, attribute)

	if ok and type(result) == "table" and type(result.Case) == "table" then
		return result
	end

	return nil
end

local function v671(p148, p149)
	if p148.Form == p149.Form then
		return true
	end

	if p148.Form ~= nil and type(p149.Fits) == "table" then
		for _, fit in pairs(p149.Fits) do
			if fit == p148.Form then
				return true
			end
		end
	end

	return false
end

t62.findSocket = function(p150, p151)
	local Machine = t21.core("Machine")

	if Machine and type(Machine.FindSocket) == "function" and type(Machine.Deserialise) == "function" then
		local ok, result, result2 = pcall(function()
			local v678 = Machine.Deserialise(p150)

			if v678 then
				return true, (Machine.FindSocket(v678, p151))
			end

			return false, nil
		end)

		if ok and result then
			local v679 = type(result2) == "string" and result2 ~= "" and result2 or nil

			return v679
		end
	end

	local v680 = t62.defs()
	local v681 = v680 and v680[p151]

	if not v681 or not p150 or type(p150.Case) ~= "table" then
		return nil
	end

	local v682 = v680[p150.Case.Id]

	if v681.Kind == "Cooler" and v682 then
		if type(v682.CoolC) == "number" then
			return nil
		end
	end

	local u683

	local function v684(p152, p153, p154)
		if u683 or p154 > 8 or type(p152) ~= "table" then
			return
		end

		local v685 = v680[p152.Id]

		if not v685 then
			return
		end

		local Sockets = type(p152.Sockets) == "table" and p152.Sockets or {}
		local Sockets2 = v685.Sockets or {}

		for _, v in ipairs(Sockets2) do
			if u683 then
				return
			end

			local Id = p153 == "" and v.Id or p153 .. "/" .. v.Id
			local v691 = Sockets[v.Id]

			if v691 then
				v684(v691, Id, p154 + 1)
			elseif v.Kind == v681.Kind and v671(v, v681) and (not v.After or Sockets[v.After]) then
				u683 = Id
			end
		end
	end

	v684(p150.Case, "", 0)

	return u683
end
t62.filled = function(p155)
	local n9 = 0

	local function v693(p156, p157)
		if type(p156) == "table" then
			if not (p157 > 8) then
				local pairs_ = pairs
				local Sockets = type(p156.Sockets) == "table" and p156.Sockets or {}

				for _, Socket in pairs_(Sockets) do
					n9 += 1
					v693(Socket, p157 + 1)
				end

				return
			end
		end
	end

	v693(p155 and p155.Case, 0)

	return n9
end
t62.scan = function()
	local UserId = spilled.LocalPlayer.UserId
	local t63 = {
		cases = {},
		parts = {},
		packs = {},
		leadBoxes = {},
		plugs = {},
		byUid = {}
	}

	for _, v in ipairs(spilled.CollectionService:GetTagged("Part")) do
		if v:IsA("Model") and v.Parent and v:IsDescendantOf(workspace) then
			local attribute = v:GetAttribute("Uid")

			if attribute ~= nil then
				t63.byUid[tostring(attribute)] = v
			end

			if v:GetAttribute("Owner") == UserId then
				if attribute ~= nil then
					local attribute2 = v:GetAttribute("PartId")
					local attribute3 = v:GetAttribute("State")
					local v705 = t62.def(attribute2)

					if v:GetAttribute("Intent") == "PowerIntent" and type(v:GetAttribute("Fits")) == "string" then
						table.insert(t63.plugs, v)
					elseif v:GetAttribute("MachineJson") ~= nil or v705 and v705.Kind == "Case" then
						table.insert(t63.cases, v)
					elseif v705 and t62.seatKinds[v705.Kind] then
						if attribute3 == "Loose" or t62.held(v) then
							table.insert(t63.parts, v)
						end
					elseif type(attribute2) ~= "string" or attribute2 ~= "Box_LeadBox" then
						if type(attribute2) == "string" and attribute2:sub(1, 8) == "Box_Pack" then
							local attribute4 = v:GetAttribute("Contains")
							local v707 = t62.def(attribute4)

							if v707 and t62.seatKinds[v707.Kind] and v13(v:GetAttribute("Count"), 0) > 0 and (attribute3 == "Loose" or t62.held(v)) then
								table.insert(t63.packs, v)
							end
						end
					elseif v13(v:GetAttribute("Count"), 0) > 0 and (attribute3 == "Loose" or t62.held(v)) then
						table.insert(t63.leadBoxes, v)
					end
				end
			end
		end
	end

	return t63
end
t62.inBox = function(p158, p159)
	local attribute = p158:GetAttribute("On")

	if type(attribute) == "string" then
		if attribute ~= "" then
			local v709 = p159.byUid[attribute]
			local attribute2 = v709 and v709:GetAttribute("PartId")

			if v709 and (v709:GetAttribute("Kind") == "Box" or type(attribute2) == "string" and attribute2:sub(1, 4) == "Box_") then
				return v709
			end

			return nil
		end
	end

	return nil
end
t62.openCases = function(p160)
	local t64 = {}

	for _, case in ipairs(p160.cases) do
		local attribute = case:GetAttribute("Uid")

		if not (case:GetAttribute("State") ~= "Loose" or t62.skipped("case" .. tostring(attribute))) then
			if not t62.inBox(case, p160) then
				local v715 = t62.machine(case)

				if v715 then
					table.insert(t64, {
						model = case,
						mach = v715,
						uid = attribute,
						filled = t62.filled(v715)
					})
				end
			end
		end
	end

	table.sort(t64, function(p161, p162)
		return p161.filled > p162.filled
	end)

	return t64
end
t62.nextJobBase = function(p163)
	local v716 = t62.openCases(p163)

	if #v716 == 0 then
		return nil
	end

	local v717 = table.clone(p163.parts)

	table.sort(v717, function(p164, p165)
		local v718 = t62.def(p164:GetAttribute("PartId"))
		local v719 = t62.def(p165:GetAttribute("PartId"))
		local v720 = v13(v718 and v718.Compute, 0)
		local v721 = v13(v719 and v719.Compute, 0)

		if v720 == v721 then
			return t18.price(p164:GetAttribute("PartId")) > t18.price(p165:GetAttribute("PartId"))
		end

		return v720 > v721
	end)

	for _, v in ipairs(v717) do
		local attribute = v:GetAttribute("Uid")

		if t62.skipped("part" .. tostring(attribute)) then
			continue
		end

		local attribute2 = v:GetAttribute("PartId")

		for _, v2 in ipairs(v716) do
			if t62.skipped("pc" .. tostring(attribute) .. tostring(v2.uid)) then
				continue
			end

			local v728 = t62.findSocket(v2.mach, attribute2)

			if v728 then
				return {
					item = v,
					case = v2.model,
					path = v728,
					partId = attribute2
				}
			end
		end
	end

	for _, pack in ipairs(p163.packs) do
		local attribute = pack:GetAttribute("Uid")

		if t62.skipped("part" .. tostring(attribute)) then
			continue
		end

		local attribute2 = pack:GetAttribute("Contains")

		for _, v in ipairs(v716) do
			if t62.skipped("pc" .. tostring(attribute) .. tostring(v.uid)) then
				continue
			end

			local v735 = t62.findSocket(v.mach, attribute2)

			if v735 then
				return {
					item = pack,
					case = v.model,
					path = v735,
					partId = attribute2,
					pack = true
				}
			end
		end
	end

	return nil
end

do
	t62.waitJson = function(p166, p167, p168)
		local now = os.clock()

		while true do
			if not (os.clock() - now < (p168 or 2)) then
				return false
			end

			if p166.Parent and p166:GetAttribute("MachineJson") == p167 then
				task.wait(0.1)

				continue
			end

			break
		end

		return true
	end
end

t62.take = function(p169)
	if t62.held(p169) then
		return true
	end

	t62.go(p169)

	local v737, v738 = t62.send(p169, "Take", p169:GetAttribute("Uid"))
	local now = os.clock()

	while v737 and os.clock() - now < 1.5 and not t62.held(p169) do
		task.wait(0.1)
	end

	if v737 or t62.held(p169) then
		t62.mine[tostring(p169:GetAttribute("Uid"))] = p169

		return true
	end

	return false, v738
end

local t65

do
	t65 = {
		note = "Idle",
		root = function(p170)
			local Root = p170

			Root = Root and p170:FindFirstChild("Root")

			if Root and Root:IsA("BasePart") then
				return Root
			end

			return p170 and p170:IsA("Model") and p170.PrimaryPart or nil
		end,
		size = function(p171)
			local v742 = t65.root(p171)

			if v742 then
				return v742.Size
			end

			local function v743()
				return p171:GetExtentsSize()
			end

			local ok, result = pcall(v743)
			local vector3 = ok and result or Vector3.new(2, 2, 2)

			return vector3
		end,
		find = function(p172)
			local Handling = t21.core("Handling")
			local v748 = v19()

			if not Handling or not v748 or type(Handling.FindRest) ~= "function" then
				return nil, "Still loading"
			end

			local v749 = t65.size(p172)
			local t66 = { p172 }
			local v751 = v748.Position + Vector3.new(0, 1.5, 0)
			local _, v753 = v748.CFrame:ToOrientation()
			local _, v755 = p172:GetPivot():ToOrientation()
			local v756

			for _, v in ipairs({
				0,
				40,
				-40,
				80,
				-80,
				120,
				-120,
				160,
				-160,
				180
			}) do
				local LookVector = CFrame.Angles(0, v753 + math.rad(v), 0).LookVector

				for _, v2 in ipairs({
					40,
					55,
					28,
					70,
					18
				}) do
					local ok, result, result2 = pcall(Handling.FindRest, CFrame.lookAt(v751, v751 + (LookVector * math.cos(math.rad(v2)) - Vector3.new(0, math.sin(math.rad(v2)), 0))), v749, v755, t66)

					if not ok or typeof(result) ~= "CFrame" then
						if ok and type(result2) == "string" then
							v756 = result2
						end

						continue
					end

					local v765 = true

					if type(Handling.CheckRest) == "function" then
						local ok2, result3, result4 = pcall(Handling.CheckRest, v748.Position, result, v749, t66)

						v765 = ok2 and result3 == true

						if not v765 then
							v756 = result4 or v756
						end
					end

					if v765 then
						return result
					end
				end
			end

			return nil, v756 or "NoRest"
		end
	}
end

do
	t65.spots = function()
		local t67 = {}
		local v770 = t23.tier() == "DesertHall" and t23.desertLot() or t23.lot()

		if not v770 then
			return t67
		end

		for _, v in ipairs({
			"Spawn",
			"OwnerSpawn",
			"Bench",
			"Router",
			"Panel",
			"Desk"
		}) do
			local v773 = t23.find(v770, v)
			local v774 = v773 and t23.posOf(v773)

			if v774 then
				table.insert(t67, v774)
			end
		end

		local ok, result, result2 = pcall(function()
			return v770:GetBoundingBox()
		end)

		if ok and result then
			for _, v in ipairs({
				{
					0,
					0
				},
				{
					0.25,
					0
				},
				{
					-0.25,
					0
				},
				{
					0,
					0.25
				},
				{
					0,
					-0.25
				}
			}) do
				table.insert(t67, (result * CFrame.new(result2.X * v[1], 0, result2.Z * v[2])).Position)
			end
		end

		return t67
	end
end

t65.put = function(p173)
	if not p173 or not t62.held(p173) then
		return true
	end

	local attribute = p173:GetAttribute("Uid")

	local function v781()
		local v782, v783 = t65.find(p173)

		if not v782 then
			return false, v783
		end

		local v784, v785 = t62.send(p173, "PutDown", attribute, v782, nil)
		local now = os.clock()

		while v784 and os.clock() - now < 2 and t62.held(p173) do
			task.wait(0.1)
		end

		return not t62.held(p173), v785
	end

	local v787, v788 = v781()

	if v787 then
		t65.note = "Put down " .. tostring(p173:GetAttribute("Title") or p173.Name)

		return true
	end

	for _, v in ipairs(t65.spots()) do
		if not t62.held(p173) then
			return true
		end

		local v791 = v19()

		t24.to(Vector3.new(v.X, math.max(v.Y, (v791 and v791.Position.Y or v.Y) - 3) + 3, v.Z))
		task.wait(0.35)

		local v792

		v792, v788 = v781()

		if not v792 then
			continue
		end

		t65.note = "Put down " .. tostring(p173:GetAttribute("Title") or p173.Name)

		return true
	end

	t65.note = "Couldn't find a clear spot: " .. tostring(v788)

	return false, v788
end

do
	t62.release = function(p174)
		if p174 then
			if t62.held(p174) then
				t65.put(p174)
			end
		end

		if p174 then
			t62.mine[tostring(p174:GetAttribute("Uid"))] = nil
		end
	end
end

do
	t62.cleanup = function()
		for k, v in pairs(t62.mine) do
			if t62.held(v) and v:GetAttribute("Intent") ~= "PowerIntent" then
				t62.release(v)
			elseif not t62.held(v) then
				t62.mine[k] = nil
			end
		end

		for _, v in ipairs(t57.mine()) do
			if t62.held(v) and v:GetAttribute("Intent") ~= "PowerIntent" then
				t65.put(v)
			end
		end
	end
end

t62.seatOne = function(p175)
	local item = p175.item
	local case = p175.case
	local attribute = item:GetAttribute("Uid")
	local attribute2 = case:GetAttribute("Uid")
	local v801, v802 = t62.take(item)

	if not v801 then
		t62.skipFor("part" .. tostring(attribute), 90)

		return 0, v802
	end

	t62.go(case)

	local n10 = 0
	local u804 = false

	local function v805(p176, p177)
		local v806, v807 = t62.send(item, p176, attribute, attribute2, p177)

		if not v806 and case:GetAttribute("Running") == true and t62.send(case, "Power", attribute2) then
			u804 = true

			local now = os.clock()

			while os.clock() - now < 3 and case:GetAttribute("Running") == true do
				task.wait(0.1)
			end

			v806, v807 = t62.send(item, p176, attribute, attribute2, p177)
		end

		return v806, v807
	end

	if p175.pack then
		local path = p175.path

		for i = 1, 16 do
			if not spilled.t5.alive or not path then
				break
			end

			local attribute3 = case:GetAttribute("MachineJson")
			local SeatFrom, v813 = v805("SeatFrom", path)

			if not SeatFrom then
				v802 = v813

				break
			end

			n10 += 1
			t62.waitJson(case, attribute3, 2)

			if not (v13(item:GetAttribute("Count"), 0) <= 0) then
				local v814 = t62.machine(case)

				path = v814 and t62.findSocket(v814, p175.partId)

				continue
			end

			break
		end

		t62.release(item)
	else
		local attribute3 = case:GetAttribute("MachineJson")
		local Seat, v817 = v805("Seat", p175.path)

		if Seat then
			n10 = 1
			t62.mine[tostring(attribute)] = nil
			t62.waitJson(case, attribute3, 2)
		else
			v802 = v817
			t62.release(item)
		end
	end

	if u804 and case.Parent and case:GetAttribute("Running") ~= true then
		task.wait(0.3)
		t62.send(case, "Power", attribute2)
	end

	if n10 == 0 then
		t62.skipFor("pc" .. tostring(attribute) .. tostring(attribute2), 180)
	end

	return n10, v802
end
t62.surface = function()
	local v818 = t23.tier() == "DesertHall" and t23.desertLot()

	v818 = v818 or t23.lot()

	local v819 = t23.find(v818, "Bench")

	if v819 then
		local ok, result, result2 = pcall(function()
			if v819:IsA("Model") then
				return v819:GetBoundingBox()
			end

			return v819.CFrame, v819.Size
		end)

		if ok and result then
			return result.Position + Vector3.new(0, result2.Y / 2, 0)
		end
	end

	local v823 = v19()

	if v823 then
		local hit = workspace:Raycast(v823.Position + v823.CFrame.LookVector * 4, Vector3.new(0, -20, 0))

		if hit then
			return hit.Position
		end
	end

	return nil
end

do
	t62.unbox = function(p178)
		local n11 = 0

		for _, case in ipairs(p178.cases) do
			local attribute = case:GetAttribute("Uid")

			if case:GetAttribute("State") == "Loose" then
				if t62.inBox(case, p178) and not t62.skipped("unbox" .. tostring(attribute)) then
					if t62.take(case) then
						task.wait(0.3)

						if t65.put(case) then
							n11 += 1
							t62.mine[tostring(attribute)] = nil
						else
							t62.release(case)
							t62.skipFor("unbox" .. tostring(attribute), 300)
						end
					else
						t62.skipFor("unbox" .. tostring(attribute), 120)
					end
				end
			end
		end

		return n11
	end
end

t62.assemble = function(p179)
	local v829 = t62.scan()

	if #v829.cases == 0 then
		t62.note = "No machine case on your lot"

		return 0
	end

	local v830
	local n12 = 0
	local v832

	if not v12("unboxCases", 20) then
		local v833 = false

		for _, case in ipairs(v829.cases) do
			if t62.inBox(case, v829) then
				v833 = true

				break
			end
		end

		if v833 then
			v830 = t24.save()

			if t62.unbox(v829) > 0 then
				task.wait(0.4)
				v829 = t62.scan()
			end
		end
	end

	for i = 1, p179 do
		if spilled.t5.alive and not spilled.t6.paused then
			local v837 = t62.nextJob(v829)

			if v837 then
				v830 = v830 or t24.save()

				local v838, v839 = t62.seatOne(v837)

				if v838 > 0 then
					n12 += v838

					local stats = spilled.t5.stats

					stats.seated += v838
				else
					v832 = v839
				end

				task.wait(0.2)
				v829 = t62.scan()

				continue
			end
		end

		break
	end

	if v830 then
		t24.back(v830)
	end

	if n12 > 0 then
		t62.note = "Seated " .. n12 .. " part" .. (n12 == 1 and "" or "s")
	elseif v832 then
		t62.note = "Seat: " .. tostring(v832)
	elseif #v829.parts == 0 and #v829.packs == 0 then
		t62.note = "No loose parts to fit"
	else
		t62.note = "Spare parts don't fit your cases"
	end

	return n12
end
t62.root = function(p180)
	local Root = p180:FindFirstChild("Root")

	if Root and Root:IsA("BasePart") then
		return Root
	end

	if p180:IsA("Model") then
		return p180.PrimaryPart
	end

	return p180:IsA("BasePart") and p180 or nil
end
t62.portsOf = function(p181)
	local t68 = {}

	local function v843(p182)
		if p182:IsA("Attachment") then
			if p182.Name:sub(1, 5) == "Port_" then
				table.insert(t68, p182)
			end
		end
	end

	local v844 = t62.root(p181)

	if v844 then
		for _, child in ipairs(v844:GetChildren()) do
			v843(child)
		end
	end

	if #t68 == 0 then
		for _, descendant in ipairs(p181:GetDescendants()) do
			v843(descendant)
		end
	end

	return t68
end
t62.portType = function(p183, p184)
	local attribute = p184:GetAttribute("PortType")

	if type(attribute) == "string" then
		return attribute
	end

	local v850 = p183.Name:lower()

	if v850:find("outlet") then
		return "Power"
	end

	if v850:find("router") then
		return "Net"
	end

	return nil
end
t62.myHost = function(p185)
	local attribute = p185:GetAttribute("Owner")

	if attribute == spilled.LocalPlayer.UserId then
		return true
	end

	if attribute ~= nil then
		return false
	end

	local v852 = t23.lot()
	local v853 = t23.desertLot()

	return v852 and p185:IsDescendantOf(v852) or v853 and p185:IsDescendantOf(v853) or false
end
t62.sources = function(p186)
	local t69 = {}
	local tagged = spilled.CollectionService:GetTagged("PortHost")

	for _, v in ipairs(tagged) do
		if v.Parent and v:GetAttribute("HostKind") ~= "Machine" and t62.myHost(v) and v:GetAttribute("Wired") ~= false then
			local attribute = v:GetAttribute("State")

			if attribute == nil or attribute == "Loose" or attribute == "Plugged" then
				for _, v2 in ipairs(t62.portsOf(v)) do
					local attribute2 = v2:GetAttribute("PortRole")

					if t62.portType(v, v2) == p186 and attribute2 ~= "Sink" and v2:GetAttribute("Plugged") == nil then
						local v862 = v2.Name:sub(6)

						if not t62.skipped("port" .. v:GetFullName() .. v862) then
							table.insert(t69, {
								host = v,
								att = v2,
								name = v862,
								role = attribute2
							})
						end
					end
				end
			end
		end
	end

	return t69
end

do
	t62.partner = function(p187)
		local Parent = p187.Parent

		if not Parent then
			return nil
		end

		local EndA = Parent:FindFirstChild("EndA")
		local EndB = Parent:FindFirstChild("EndB")

		if EndA == p187 then
			return EndB
		end

		if EndB == p187 then
			return EndA
		end

		return nil
	end
end

t62.fixed = function(p188)
	local Parent = p188.Parent
	local Parent2 = Parent and Parent.Parent

	return Parent2 ~= nil and Parent2:IsA("Model") and spilled.CollectionService:HasTag(Parent2, "PortHost")
end

do
	t62.fitsRole = function(p189, p190)
		local attribute = p189:GetAttribute("Fits")

		return attribute == "Any" or p190 == nil or p190 == "Any" or attribute == p190
	end
end

t62.free = function(p191)
	local attribute = p191:GetAttribute("State")

	return attribute == "Loose" or attribute == "Stowed" or attribute == "Coiled" or t62.held(p191)
end
t62.length = function(p192)
	local v870 = tonumber(p192:GetAttribute("Length"))

	if not v870 then
		local Parent = p192.Parent

		v870 = Parent and tonumber(Parent:GetAttribute("Length"))
	end

	return v870 or 12
end
t62.plug = function(p193, p194, p195)
	if not t62.held(p193) then
		local v872, v873 = t62.take(p193)

		if not v872 then
			return false, v873
		end
	end

	t62.go(p194:IsA("Model") and (t62.root(p194) or p194) or p194)

	local v874, v875 = t62.send(p193, "Plug", p193:GetAttribute("Uid"), p194, p195)

	if v874 then
		t62.mine[tostring(p193:GetAttribute("Uid"))] = nil

		local now = os.clock()

		while os.clock() - now < 1.5 and p193:GetAttribute("State") ~= "Plugged" do
			task.wait(0.1)
		end
	end

	return v874, v875
end
t62.wireOne = function(p196, p197, p198)
	local WorldPosition = p197.att.WorldPosition
	local v878 = t62.sources(p197.kind)

	table.sort(v878, function(p199, p200)
		return (p199.att.WorldPosition - WorldPosition).Magnitude < (p200.att.WorldPosition - WorldPosition).Magnitude
	end)

	local t70
	local huge = math.huge

	for _, plug in ipairs(p198.plugs) do
		local attribute = plug:GetAttribute("Uid")

		if plug:GetAttribute("PortType") == p197.kind and t62.free(plug) and t62.fitsRole(plug, p197.role) and not t62.fixed(plug) and not t62.skipped("plug" .. tostring(attribute)) then
			local v884 = t62.partner(plug)

			if v884 and v884:GetAttribute("State") == "Plugged" then
				local v885 = t23.posOf(v884)
				local Magnitude = v885 and (v885 - WorldPosition).Magnitude or math.huge

				if Magnitude <= t62.length(plug) - 0.5 and Magnitude < huge then
					t70 = {
						plug = plug
					}
					huge = Magnitude
				end
			elseif v884 and t62.free(v884) then
				local v887, v888, v889 = ipairs(v878)
				local v890 = geniter(v887, v888, v889)

				while true do
					local v891 = table.pack(v890())

					if not v891[1] then
						break
					end

					local v892 = v891[3]
					local Magnitude = (v892.att.WorldPosition - WorldPosition).Magnitude

					if t62.length(plug) - 0.8 < Magnitude then
						break
					end

					if t62.fitsRole(v884, v892.role) then
						if Magnitude + 100 < huge then
							t70 = {
								plug = plug,
								other = v884,
								src = v892
							}
							huge = Magnitude + 100
						end

						break
					end
				end
			end
		end
	end

	if t70 then
		local v894, v895 = t62.plug(t70.plug, p196, p197.name)

		if not v894 then
			t62.skipFor("plug" .. tostring(t70.plug:GetAttribute("Uid")), 120)
			t62.release(t70.plug)

			return false, v895
		end

		if t70.other then
			local v896, v897 = t62.plug(t70.other, t70.src.host, t70.src.name)

			if not v896 then
				t62.skipFor("port" .. t70.src.host:GetFullName() .. t70.src.name, 180)

				local v898

				for _, v in ipairs(t62.sources(p197.kind)) do
					if (v.att.WorldPosition - WorldPosition).Magnitude <= t62.length(t70.other) - 0.8 and t62.fitsRole(t70.other, v.role) then
						v898 = v

						break
					end
				end

				if v898 then
					v896, v897 = t62.plug(t70.other, v898.host, v898.name)
				end

				if not v896 then
					t62.release(t70.other)

					return true, v897
				end
			end
		end

		return true
	end

	for _, leadBoxe in ipairs(p198.leadBoxes) do
		local attribute = leadBoxe:GetAttribute("Uid")
		local v904 = t62.cableDef(leadBoxe:GetAttribute("Contains"))

		if v904 and not (v904.Type ~= p197.kind or t62.skipped("lead" .. tostring(attribute))) then
			local v905 = tonumber(v904.Length) or 12
			local v906
			local v907, v908, v909 = ipairs(v878)
			local v910 = geniter(v907, v908, v909)

			while true do
				local v911 = table.pack(v910())

				if v911[1] then
					local v912 = v911[3]

					if (v912.att.WorldPosition - WorldPosition).Magnitude <= v905 - 0.8 then
						v906 = v912

						break
					end
				else
					break
				end
			end

			if not v906 then
				continue
			end

			local v913, v914 = t62.take(leadBoxe)

			if not v913 then
				t62.skipFor("lead" .. tostring(attribute), 120)

				return false, v914
			end

			t62.go(p196)

			local v915, v916 = t62.send(leadBoxe, "PlugFrom", attribute, p196, p197.name)
			local v917 = v906

			if not v915 then
				t62.go(v906.host)
				v915, v916 = t62.send(leadBoxe, "PlugFrom", attribute, v906.host, v906.name)
				v917 = {
					host = p196,
					name = p197.name,
					role = p197.role
				}
			end

			if not v915 then
				t62.release(leadBoxe)
				t62.skipFor("lead" .. tostring(attribute), 180)

				return false, v916
			end

			task.wait(0.4)

			local v918
			local v919, v920, v921 = ipairs(t62.scan().plugs)

			for _, v in v919, v920, v921 do
				local attribute2 = v:GetAttribute("State")
				local v925 = t62.partner(v)

				if v:GetAttribute("PortType") == p197.kind and (t62.held(v) or attribute2 == "Coiled") and v925 and v925:GetAttribute("State") == "Plugged" then
					v918 = v

					break
				end
			end

			local v926 = true
			local v927

			if v918 then
				v926, v927 = t62.plug(v918, v917.host, v917.name)
			end

			t62.release(leadBoxe)

			return v926, v927
		end
	end

	return false, nil
end
t62.step = function()
	if t62.busy then
		return
	end

	t62.busy = true
	pcall(t62.cleanup)

	if v5("autoAssemble") and not v12("assemble", 6) then
		t57.batch(t57.toOpen, "OpenBox", 6, "opened", "Opened")
		pcall(t62.assemble, 12)
	end

	if v5("autoCables") and not v12("cables", 10) then
		pcall(t62.wire, 6)
	end

	t62.busy = false
end
t62.counts = function()
	local v928 = t62.scan()
	local t71 = {
		open = 0,
		parts = #v928.parts,
		packs = #v928.packs,
		unplugged = 0,
		leads = 0
	}

	for _, v in ipairs(t62.openCases(v928)) do
		for _, part in ipairs(v928.parts) do
			if t62.findSocket(v.mach, part:GetAttribute("PartId")) then
				t71.open += 1

				break
			end
		end
	end

	for _, case in ipairs(v928.cases) do
		t71.unplugged += #t62.machinePorts(case)
	end

	for _, plug in ipairs(v928.plugs) do
		if t62.free(plug) then
			t71.leads += 1
		end
	end

	return t71
end
t62.text = function()
	local v938 = t62.counts()

	return table.concat({
		"Loose Parts: " .. v938.parts .. "   Part Packs: " .. v938.packs .. "   Cases Ready For Parts: " .. v938.open,
		"Empty Cable Sockets: " .. v938.unplugged .. "   Free Lead Ends: " .. v938.leads,
		"Now: " .. t62.note
	}, "\n")
end

local t72 = {
	note = "Idle"
}

t18 = {
	note = "Idle",
	pending = {},
	recent = {},
	required = {
		"Motherboard",
		"Cpu",
		"Cooler",
		"Gpu",
		"Ram",
		"Storage",
		"Psu",
		"Fan"
	},
	gen = function()
		local v940 = t26.save()

		return v13(v940 and v940.Gen, v13(v17("Gen"), 0))
	end
}

do
	t18.unlocked = function(p201)
		local Unlock = p201.Unlock

		if type(Unlock) ~= "table" then
			return true
		end

		if Unlock.Gen and t18.gen() < v13(Unlock.Gen, 0) then
			return false
		end

		if Unlock.Premises and not t26.reached(Unlock.Premises) then
			return false
		end

		return true
	end
end

do
	t18.sellable = function(p202)
		local v942 = p202 and p202.Exclusive ~= true and p202.Sold ~= false and v13(p202.Price, 0) > 0 and t18.unlocked(p202)

		return v942 and not t62.skipped("buyid" .. p202.Id)
	end
end

t18.price = function(p203)
	local v943 = t62.def(p203)

	if v943 and v943.Price then
		return v13(v943.Price, 0)
	end

	local Shop = t21.cfg("Shop")

	return v13(Shop and Shop.Prices and Shop.Prices[p203], 0)
end

do
	t18.budget = function()
		local v945 = t23.spend()

		if not v945 then
			return 0
		end

		for i = #t18.recent, 1, -1 do
			local v947 = t18.recent[i]

			if os.clock() - v947.at > 8 then
				table.remove(t18.recent, i)
			else
				v945 -= v947.price
			end
		end

		if v945 <= 0 then
			return 0
		end

		return v945 * math.clamp(v13(spilled.t6.buyShare, 50), 1, 100) / 100
	end
end

do
	t18.copy = function(p204, p205)
		if type(p204) == "table" then
			if not ((p205 or 0) > 10) then
				local t73 = {}

				for k, v in pairs(p204) do
					t73[k] = t18.copy(v, (p205 or 0) + 1)
				end

				return t73
			end
		end

		return p204
	end
end

do
	t18.setAt = function(p206, p207, p208)
		local Case = p206.Case
		local v952 = string.split(p207, "/")

		for i, v in ipairs(v952) do
			Case.Sockets = type(Case.Sockets) == "table" and Case.Sockets or {}

			if i == #v952 then
				Case.Sockets[v] = {
					Id = p208
				}

				return true
			end

			Case = Case.Sockets[v]

			if type(Case) == "table" then
				continue
			end

			return false
		end

		return false
	end
end

t18.stats = function(p209, p210)
	local t74 = {
		watts = 0,
		cap = 0,
		caps = {},
		ram = 0,
		ramNeed = 0,
		kinds = {}
	}
	local v956 = t62.defs() or {}

	local function v957(p211, p212)
		if type(p211) ~= "table" or p212 > 8 then
			return
		end

		local v958 = v956[p211.Id]

		if v958 then
			t74.watts += v13(v958.Watts, 0)
			t74.kinds[v958.Kind] = (t74.kinds[v958.Kind] or 0) + 1

			if v958.Kind == "Psu" then
				table.insert(t74.caps, v13(v958.CapacityWatts, 0))
			elseif v958.Kind == "Ram" then
				t74.ram += v13(v958.RamGB, 0)
			elseif v958.Kind == "Gpu" then
				t74.ramNeed += v13(v958.RamNeedGB, 0)
			end
		end

		local Sockets = type(p211.Sockets) == "table" and p211.Sockets or {}

		for _, Socket in pairs(Sockets) do
			v957(Socket, p212 + 1)
		end
	end

	v957(p209.Case, 0)

	if p210 and p210.Redundant then
		for _, cap in ipairs(t74.caps) do
			t74.cap = math.max(t74.cap, cap)
		end
	else
		for _, cap in ipairs(t74.caps) do
			t74.cap += cap
		end
	end

	return t74
end

do
	t18.needs = function(p213, p214)
		if p214 == "Cooler" and p213 and p213.Passive then
			return false
		end

		if p214 == "Fan" and p213 and (p213.Fanless or p213.OpenAir) then
			return false
		end

		return true
	end
end

do
	t18.candidates = function(p215)
		local t75 = {}
		local v967 = t62.defs() or {}

		for _, v in pairs(v967) do
			if v.Kind == p215 and t18.sellable(v) then
				table.insert(t75, v)
			end
		end

		table.sort(t75, function(p216, p217)
			return v13(p216.Price, 0) < v13(p217.Price, 0)
		end)

		return t75
	end
end

do
	t18.orderBase = function(p218, p219, p220)
		local ShopIntent = t20.invoke("ShopIntent", 10, "Buy", p218, 1, nil)

		if not t20.ok(ShopIntent) then
			local v971 = t20.why(ShopIntent)

			t18.note = "Shop: " .. tostring(v971)
			t62.skipFor("buyid" .. p218, 600)

			return false, v971
		end

		local n13 = 300
		local v973 = ShopIntent[2]

		if type(v973) == "table" and type(v973.At) == "number" then
			local serverTimeNow = workspace:GetServerTimeNow()
			local v975 = v973.At - (v973.At > 1e9 and serverTimeNow or os.time())

			if v975 > 0 and v975 < 3600 then
				n13 = v975 + 150
			end
		end

		t18.pending[tostring(p219) .. ":" .. p218 .. ":" .. tostring(os.clock())] = {
			case = tostring(p219),
			id = p218,
			until_ = os.clock() + math.clamp(n13, 120, 1800)
		}

		local stats = spilled.t5.stats

		stats.bought += 1

		local v977 = t62.def(p218) or t62.cableDef(p218)
		local v978 = t18.price(p218)
		local stats2 = spilled.t5.stats

		stats2.spent += v978
		table.insert(t18.recent, {
			at = os.clock(),
			price = v978
		})
		t18.note = "Bought " .. tostring(v977 and (v977.Name or v977.Title) or p218) .. (p220 and " (" .. p220 .. ")" or "")

		return true
	end
end

t18.gpuRoom = function(p221)
	local u980
	local n14 = 0
	local v982 = t62.defs() or {}

	local function v983(p222, p223)
		if type(p222) ~= "table" or p223 > 8 then
			return
		end

		local v984 = v982[p222.Id]

		if v984 and v984.Kind == "Gpu" and n14 <= v13(v984.Watts, 0) then
			local Id = v984.Id
			local v986 = v13(v984.Watts, 0)

			u980 = Id
			n14 = v986
		end

		local Sockets = type(p222.Sockets) == "table" and p222.Sockets or {}

		for _, Socket in pairs(Sockets) do
			v983(Socket, p223 + 1)
		end
	end

	v983(p221.Case, 0)

	if not u980 then
		return 0
	end

	local v990 = t18.copy(p221)
	local n15 = 0

	for i = 1, 10 do
		local v993 = t62.findSocket(v990, u980)

		if not v993 then
			break
		end

		t18.setAt(v990, v993, u980)
		n15 += 1
	end

	return n15 * n14
end
t18.pick = function(p224, p225, p226, p227)
	local t76 = {}

	for _, v in ipairs(t18.candidates(p224)) do
		if v13(v.Price, 0) <= p227 and t62.findSocket(p225, v.Id) then
			table.insert(t76, v)
		end
	end

	if #t76 == 0 then
		return nil
	end

	if p224 == "Gpu" then
		local v997

		for _, v in ipairs(t76) do
			if v13(v.Price, 0) <= p227 * 0.5 then
				if v997 then
					local v1000 = v13(v.Compute, 0)

					if not (v13(v997.Compute, 0) < v1000) then
						continue
					end
				end

				v997 = v
			end
		end

		local v1001 = v997 or t76[1]

		return v1001
	end

	if p224 == "Ram" then
		for _, v in ipairs(t76) do
			if not (p226.ramNeed <= p226.ram + v13(v.RamGB, 0)) then
				continue
			end

			return v
		end

		table.sort(t76, function(p228, p229)
			return v13(p228.RamGB, 0) > v13(p229.RamGB, 0)
		end)

		return t76[1]
	end

	if p224 ~= "Psu" then
		return t76[1]
	end

	local v1004 = t18.gpuRoom(p225)

	for _, v in ipairs(t76) do
		if not (p226.watts + 120 + v1004 <= v13(v.CapacityWatts, 0)) then
			continue
		end

		return v
	end

	for _, v in ipairs(t76) do
		if not (p226.watts + 120 <= v13(v.CapacityWatts, 0)) then
			continue
		end

		return v
	end

	table.sort(t76, function(p230, p231)
		return v13(p230.CapacityWatts, 0) > v13(p231.CapacityWatts, 0)
	end)

	return t76[1]
end
t18.more = function(p232, p233, p234, p235)
	local v1009 = p234.kinds[p232] or 0

	if v1009 == 0 then
		return t18.needs(p235, p232)
	end

	if p232 == "Ram" then
		return p234.ram < p234.ramNeed
	end

	if p232 == "Psu" then
		return p235 ~= nil and p235.Redundant == true and v1009 < 2
	end

	if p232 ~= "Cpu" then
		return false
	end

	local v1010
	local v1011, v1012, v1013 = ipairs(t18.candidates("Cpu"))
	local v1014 = geniter(v1011, v1012, v1013)

	while true do
		local v1015 = table.pack(v1014())

		if v1015[1] then
			local v1016 = v1015[3]

			if t62.findSocket(p233, v1016.Id) then
				v1010 = v1016

				break
			end
		else
			break
		end
	end

	local Board = p233.Case.Sockets and p233.Case.Sockets.Board
	local v1018 = Board and t62.def(Board.Id)
	local n16 = 0
	local v1020, v1021, v1022 = ipairs(v1018 and v1018.Sockets or {})

	for _, v in v1020, v1021, v1022 do
		if v.Kind == "Cpu" then
			n16 += 1
		end
	end

	return v1010 ~= nil and n16 > 1
end
t18.missing = function(p236)
	local v1025 = t62.scan()

	if t18.unopened(v1025) then
		t18.note = "Waiting for delivered boxes to be opened"

		return 0
	end

	local n17 = 0

	for _, v in ipairs(t18.virtual(v1025)) do
		if p236 <= n17 then
			break
		end

		local v1029 = t18.stats(v.sim, v.def)

		for _, v2 in ipairs(t18.required) do
			for i = 1, 4 do
				if not (p236 <= n17) and t18.more(v2, v.sim, v1029, v.def) then
					local v1033 = t18.pick(v2, v.sim, v1029, t18.budget())

					if v1033 and t18.order(v1033.Id, v.uid, "missing " .. v2:lower()) then
						n17 += 1

						local v1034 = t62.findSocket(v.sim, v1033.Id)

						if v1034 then
							t18.setAt(v.sim, v1034, v1033.Id)
						end

						v1029 = t18.stats(v.sim, v.def)
						task.wait(0.6)

						continue
					end
				end

				break
			end
		end
	end

	if n17 == 0 then
		if t18.note:sub(1, 6) ~= "Shop: " then
			t18.note = "Nothing missing"
		end
	end

	return n17
end

do
	t18.ramFor = function(p237, p238, p239, p240)
		local v1035

		for _, v in ipairs(t18.candidates("Ram")) do
			if v13(v.Price, 0) <= p240 and t62.findSocket(p237, v.Id) and p238.ramNeed + p239 <= p238.ram + v13(v.RamGB, 0) then
				v1035 = v

				break
			end
		end

		return v1035
	end
end

t18.cards = function(p241)
	local v1038 = t62.scan()

	if t18.unopened(v1038) then
		t18.note = "Waiting for delivered boxes to be opened"

		return 0
	end

	local Gpu = t18.candidates("Gpu")

	table.sort(Gpu, function(p242, p243)
		return v13(p242.Compute, 0) > v13(p243.Compute, 0)
	end)

	local n18 = 0

	for _, v in ipairs(t18.virtual(v1038)) do
		if p241 <= n18 then
			break
		end

		local v1043 = t18.stats(v.sim, v.def)
		local v1044 = true

		for _, v2 in ipairs(t18.required) do
			if v2 ~= "Gpu" then
				if (v1043.kinds[v2] or 0) == 0 and t18.needs(v.def, v2) then
					v1044 = false
				end
			end
		end

		if v1044 then
			for i = 1, 8 do
				if not (p241 <= n18) then
					local v1048 = t18.budget()
					local v1049
					local v1050

					for _, v2 in ipairs(Gpu) do
						local v1053 = v13(v2.Price, 0)

						if v1053 <= v1048 then
							if t62.findSocket(v.sim, v2.Id) then
								local cap = v1043.cap

								if v1043.watts + v13(v2.Watts, 0) + 5 <= cap then
									local ram = v1043.ram

									if v1043.ramNeed + v13(v2.RamNeedGB, 0) <= ram then
										v1049 = v2

										break
									end

									local v1056 = t18.copy(v.sim)
									local v1057 = t62.findSocket(v1056, v2.Id)

									if v1057 then
										t18.setAt(v1056, v1057, v2.Id)
									end

									local v1058 = t18.ramFor(v1056, v1043, v13(v2.RamNeedGB, 0), v1048 - v1053)

									if v1058 then
										local cap2 = v1043.cap

										if v1043.watts + v13(v2.Watts, 0) + v13(v1058.Watts, 0) <= cap2 then
											v1049 = v2
											v1050 = v1058

											break
										end
									end
								end
							end
						end
					end

					if v1049 then
						if t18.order(v1049.Id, v.uid, "free card slot") then
							n18 += 1

							local v1060 = t62.findSocket(v.sim, v1049.Id)

							if v1060 then
								t18.setAt(v.sim, v1060, v1049.Id)
							end

							if v1050 and t18.order(v1050.Id, v.uid, "RAM for the new card") then
								n18 += 1

								local v1061 = t62.findSocket(v.sim, v1050.Id)

								if v1061 then
									t18.setAt(v.sim, v1061, v1050.Id)
								end
							end

							v1043 = t18.stats(v.sim, v.def)
							task.wait(0.6)

							continue
						end
					end
				end

				break
			end
		end
	end

	if n18 == 0 then
		if t18.note:sub(1, 6) ~= "Shop: " then
			if t18.note:sub(1, 7) ~= "Waiting" then
				t18.note = "No card fits your RAM, power and cash yet"
			end
		end
	end

	return n18
end
t18.step = function()
	if v5("autoBuyParts") and not v12("buyParts", 20) then
		pcall(t18.missing, 6)
	end

	if v5("autoBuyCards") and not v12("buyCards", 30) then
		pcall(t18.cards, 4)
	end

	if v5("autoBuyLeads") and not v12("buyLeads", 25) then
		pcall(t18.leads, 4)
	end
end
t18.text = function()
	local n19 = 0

	for _, v in pairs(t18.pending) do
		if os.clock() < v.until_ then
			n19 += 1
		end
	end

	return table.concat({
		"Spend Limit Per Buy: $" .. v15(t18.budget()) .. "   On The Way: " .. n19,
		"Bought This Session: " .. spilled.t5.stats.bought .. "   Spent: $" .. v15(spilled.t5.stats.spent),
		"Now: " .. t18.note,
		"Recycle Bin: " .. t72.note
	}, "\n")
end

do
	t72.spot = function()
		return t23.find(t23.tier() == "DesertHall" and t23.desertLot() or t23.lot(), "RecycleBin") or t23.find(t23.lot(), "RecycleBin")
	end
end

t72.flats = function()
	local t77 = {}

	for _, v in ipairs(t57.mine()) do
		if not (v:GetAttribute("Kind") ~= "Box" or v:GetAttribute("Flat") ~= true or v:GetAttribute("State") ~= "Loose" or t62.skipped("bin" .. tostring(v:GetAttribute("Uid")))) then
			table.insert(t77, v)
		end
	end

	return t77
end
t72.run = function(p244)
	local v1068 = t72.spot()

	if not v1068 then
		t72.note = "Recycle bin not found"

		return 0
	end

	local v1069 = t72.flats()

	if #v1069 == 0 then
		t72.note = "No flat boxes"

		return 0
	end

	local v1070 = t24.save()
	local n20 = 0
	local n21 = 1
	local v1073 = math.min(p244, #v1069)
	local v1074, v1075, attribute, v1077, v1078, v1079, v1080, stats, v1082

	if n21 <= v1073 then
		v1074 = n21

		if spilled.t5.alive then
			while true do
				v1075 = v1069[v1074]
				attribute = v1075:GetAttribute("Uid")
				v1077, v1078 = t62.take(v1075)

				if v1077 then
					t62.go(v1068)
					v1079, v1080 = t62.send(v1075, "Recycle")

					if v1079 then
						n20 += 1
						stats = spilled.t5.stats
						stats.recycled += 1
						t62.mine[tostring(attribute)] = nil
					else
						t62.release(v1075)
						t62.skipFor("bin" .. tostring(attribute), 600)
						t72.note = "Bin: " .. tostring(v1080)
					end
				else
					t62.skipFor("bin" .. tostring(attribute), 300)
					t72.note = "Bin: " .. tostring(v1078)
				end

				task.wait(0.25)
				v1082 += nil

				if nil <= 0 then
					if v1082 >= nil then
						v1074 = v1082

						if spilled.t5.alive then
							continue
						end
					end
				elseif v1082 <= nil then
					v1074 = v1082

					if not spilled.t5.alive then
						break
					end
				end

				break
			end
		end
	end

	if v1070 then
		t24.back(v1070)
	end

	if n20 > 0 then
		t72.note = "Recycled " .. n20 .. " flat box" .. (n20 == 1 and "" or "es")
	end

	return n20
end

local t78

do
	t78 = {
		note = "Idle",
		cfg = function()
			return t21.cfg("Deals")
		end,
		core = function()
			return t21.core("Deals")
		end,
		save = function()
			local v1084 = t23.get()

			return v1084 and type(v1084.Deals) == "table" and v1084.Deals or nil
		end,
		ask = function(p245, p246)
			local DealIntent = t20.invoke("DealIntent", 10, p245, p246)

			return t20.ok(DealIntent), t20.why(DealIntent)
		end,
		active = function(p247)
			local t79 = {}
			local v1087 = type(p247) == "table" and type(p247.Active) == "table"

			v1087 = v1087 and p247.Active or {}

			for _, v in pairs(v1087) do
				if type(v) == "table" and v.Id ~= nil then
					table.insert(t79, v)
				end
			end

			return t79
		end,
		gen = function()
			return v13(v17("Gen"), t18.gen())
		end,
		unlocked = function()
			local v1090 = t78.cfg()

			return t78.gen() >= v13(v1090 and v1090.UnlockGen, 2)
		end,
		collect = function()
			local n22 = 0

			for _, v in ipairs(t78.active(t78.save())) do
				local v1094 = v13(v.Done, 0)

				if v13(v.Work, math.huge) <= v1094 and not v12("dealCollect" .. tostring(v.Id), 20) then
					local Collect, v1096 = t78.ask("Collect", v.Id)

					if Collect then
						n22 += 1

						local stats = spilled.t5.stats

						stats.dealsPaid += 1
						t78.note = "Collected a finished contract"

						if v5("hookDeal") then
							task.spawn(t14.send, "Contract Paid", "**" .. spilled.LocalPlayer.DisplayName .. "** collected a finished contract.", 2278750)
						end
					else
						t78.note = "Collect: " .. tostring(v1096)
					end

					task.wait(0.4)
				end
			end

			return n22
		end,
		sign = function()
			local v1098 = t78.core()
			local v1099 = t78.cfg()
			local v1100 = t78.save()

			if not v1098 or not v1099 or not v1100 or type(v1098.Offers) ~= "function" then
				return 0
			end

			local serverTimeNow = workspace:GetServerTimeNow()
			local ok, result = pcall(v1098.Offers, serverTimeNow, v1100, {
				Gen = t78.gen()
			})

			if not ok or type(result) ~= "table" then
				return 0
			end

			local n23 = 0
			local Order = v1099.Order or {
				"Quick",
				"Standard",
				"Long"
			}

			for _, v in ipairs(Order) do
				local v1108 = result[v]

				if type(v1108) ~= "table" or v1108.N == nil or not (v13(v1108.At, 0) <= serverTimeNow + 1) or v12("dealOffer" .. v .. tostring(v1108.N)) then
					continue
				end

				local Sign, v1110 = t78.ask("Sign", v1108.N)

				if Sign then
					n23 += 1

					local stats = spilled.t5.stats

					stats.deals += 1
					t78.note = "Signed a " .. v:lower() .. " contract"
					task.wait(0.4)

					continue
				end

				local contract = tostring(v1110)

				spilled.t5.tried["dealOffer" .. v .. tostring(v1108.N)] = os.clock() + 240
				t78.note = "Contract: " .. contract

				if not (contract:find("NoSlot") or contract:find("PassSlot")) then
					if not contract:lower():find("slot") then
						if v5("dealSkip") then
							if not contract:find("Score") then
								if not contract:lower():find("needs") then
									continue
								end
							end

							t78.ask("Skip", v1108.N)
						end

						continue
					end
				end

				break
			end

			return n23
		end
	}
end

do
	t78[s1] = function()
		if not v5("autoDeals") or v12("dealTry", 12) then
			return
		end

		if t78.unlocked() then
			t78.collect()
			t78.sign()

			return
		end

		local v1113 = t78.cfg()

		t78.note = "Contracts open when Gen " .. tostring(v1113 and v1113.UnlockGen or 2) .. " ships"
	end
end

t78.text = function()
	local v1114 = t78.active(t78.save())
	local t80 = { "Contracts Working: " .. #v1114 }

	for _, v in ipairs(v1114) do
		local v1118 = math.floor(math.clamp(v13(v.Done, 0) / math.max(v13(v.Work, 1), 1), 0, 1) * 100)

		table.insert(t80, tostring(v.Client or "Client") .. " (" .. tostring(v.Length or "?") .. "): " .. v1118 .. "%" .. (v1118 >= 100 and "  [Ready]" or "") .. "  Pays $" .. v15(v.Pays))
	end

	table.insert(t80, "Signed This Session: " .. spilled.t5.stats.deals .. "   Collected: " .. spilled.t5.stats.dealsPaid)
	table.insert(t80, "Now: " .. t78.note)

	return table.concat(t80, "\n")
end

local t81

do
	t81 = {
		note = "Idle",
		root = function()
			return t23.tier() == "DesertHall" and t23.desertLot() or t23.lot()
		end
	}
end

do
	t81.temp = function()
		local v1120 = t23.find(t81.root(), "Thermometer")

		return v1120 and tonumber(v1120:GetAttribute("TempC")), v1120 and tonumber(v1120:GetAttribute("Slowing"))
	end
end

t81.doors = function()
	local v1121 = t81.root()
	local Premises = t21.cfg("Premises")
	local Tiers = Premises and Premises.Tiers and Premises.Tiers[t23.tier()]
	local t82 = {}

	if not v1121 then
		return t82
	end

	local Cooling = Tiers and Tiers.Cooling or {}

	for _, v in ipairs(Cooling) do
		if v.Door then
			for _, descendant in ipairs(v1121:GetDescendants()) do
				if descendant.Name == v.Door and (descendant:GetAttribute("Kind") == "Door" or descendant:IsA("Model")) then
					table.insert(t82, descendant)

					break
				end
			end
		end
	end

	return t82
end
t81.open = function(p248)
	local v1130 = t24.save()

	t24.near(p248, 4)
	task.wait(0.3)
	t20.fire("DoorIntent", p248)
	task.wait(0.6)
	t24.back(v1130)

	return p248:GetAttribute("Open") == true
end

do
	t81.step = function()
		if not v5("autoCool") or v12("coolTry", 6) then
			return
		end

		local v1131 = t81.temp()

		if not v1131 then
			t81.note = "Can't find your thermometer"

			return
		end

		local v1132 = t81.doors()

		if v1131 < v13(spilled.t6.coolAt, 32) then
			t81.note = string.format("Room is %.0f C, cool enough", v1131)

			return
		end

		for _, v in ipairs(v1132) do
			if v:GetAttribute("Open") == true or v12("door" .. v:GetFullName(), 20) then
				continue
			end

			if t81.open(v) then
				local stats = spilled.t5.stats

				stats.doors += 1
				t81.note = "Opened the " .. v.Name:gsub("(%l)(%u)", "%1 %2"):lower() .. " to cool down"
			else
				t81.note = "Couldn't open the " .. v.Name
			end

			return
		end

		t81.note = string.format("Room is %.0f C", v1131) .. (#v1132 == 0 and ", no door to open here: buy fans or AC" or ", cooling doors already open")
	end
end

t81.text = function()
	local v1136, v1137 = t81.temp()
	local Heat = t21.cfg("Heat")
	local Throttle = Heat and Heat.Throttle

	Throttle = Throttle and Heat.Throttle.HalfAt or 40

	local ShutdownAt = Heat and Heat.Throttle and Heat.Throttle.ShutdownAt or 45
	local t83 = {
		"Room Temperature: " .. (v1136 and string.format("%.1f C", v1136) or "?") .. "   (Slows At " .. Throttle .. " C, Shuts Down At " .. ShutdownAt .. " C)",
		"Machines Slowed By Heat: " .. tostring(v1137 or 0),
		"Doors Opened: " .. spilled.t5.stats.doors,
		"Now: " .. t81.note
	}

	return table.concat(t83, "\n")
end
t15 = {
	note = "Idle",
	running = function()
		local v1146 = t26.save()

		if v1146 and type(v1146.Run) == "table" then
			return v1146.Run.Active == true
		end

		local TrainPhase = v17("TrainPhase")

		return type(TrainPhase) == "string" and TrainPhase ~= ""
	end,
	ready = function()
		if not v5("autoPremises") then
			return false
		end

		local v1148, v1149 = t29.premises()
		local v1150 = t23.spend()

		return v1148 ~= nil and v1149 ~= nil and v1150 ~= nil and v1150 >= v13(v1149, math.huge)
	end
}
t15.step = function()
	if not v5("autoPremises") or v12("premTry", 20) then
		return
	end

	local v1151, v1152 = t29.premises()

	if not v1151 or not v1152 then
		t15.note = "You have the biggest place you can buy"

		return
	end

	local v1153 = t23.spend()

	if not v1153 or v1153 < v13(v1152, math.huge) then
		t15.note = "Saving $" .. v15(v1152) .. " for the " .. v1151

		return
	end

	if t15.running() then
		t15.note = "Moving to the " .. v1151 .. " after this training run"

		return
	end

	local v1154, v1155 = t29.buyPremises()

	if v1154 then
		local stats = spilled.t5.stats

		stats.moves += 1
		t15.note = "Moved to the " .. tostring(v1155)
		v11("Moving Day", "Moved your company to the " .. tostring(v1155) .. "!", "Success")

		if v5("hookMove") then
			task.spawn(t14.send, "Moved To A Bigger Place", "**" .. spilled.LocalPlayer.DisplayName .. "** moved to the **" .. tostring(v1155) .. "**.", 2278750, {
				ping = true
			})
		end
	else
		t15.note = "Move: " .. tostring(v1155)
	end
end

local t84

t84 = {
	note = "Idle",
	step = function()
		if not v5("autoTowers") or v12("towerTry", 45) then
			return
		end

		local v1158 = t23.tier()

		if v1158 ~= "Garage" and v1158 ~= "Apartment" then
			t84.note = "Racks take over in the warehouses"

			return
		end

		local v1159 = t62.scan()

		if t18.unopened(v1159) then
			t84.note = "Opening deliveries first"

			return
		end

		for _, v in pairs(t18.pending) do
			local v1162 = t62.def(v.id)

			if not (os.clock() < v.until_) or not v1162 or v1162.Kind ~= "Case" then
				continue
			end

			t84.note = "Waiting for the tower you bought to arrive"

			return
		end

		local v1163 = #v1159.cases

		if v13(spilled.t6.towerMax, 6) <= v1163 then
			t84.note = "You have " .. #v1159.cases .. " towers (your limit)"

			return
		end

		for _, v in ipairs(t18.virtual(v1159)) do
			local v1166 = t18.stats(v.sim, v.def)

			for _, v2 in ipairs(t18.required) do
				if t18.more(v2, v.sim, v1166, v.def) then
					t84.note = "Finishing your towers before buying another"

					return
				end
			end
		end

		local v1169 = t18.budget()
		local v1170

		for _, v in ipairs(t18.candidates("Case")) do
			if v13(v.Price, math.huge) <= v1169 then
				v1170 = v
			end
		end

		if not v1170 then
			t84.note = "Saving up for another tower"

			return
		end

		if t18.order(v1170.Id, nil, "new tower") then
			local stats = spilled.t5.stats

			stats.towers += 1
			t84.note = "Bought a new " .. tostring(v1170.Name or v1170.Id)
		end
	end
}

local t85

t85 = {
	note = "Idle",
	runBase = function(p249)
		if t62.busy or t16.busy then
			return 0
		end

		t62.busy = true

		local n24 = 0
		local t86 = {}

		pcall(t62.cleanup)

		local ok = pcall(function()
			local v1178 = t57.batch(t57.toOpen, "OpenBox", 20, "opened", "Opened")

			if v1178 > 0 then
				table.insert(t86, "opened " .. v1178)
				task.wait(0.5)
			end

			local ok, result = pcall(t62.assemble, p249 or 30)
			local v1181 = ok and v13(result, 0) or 0

			if v1181 > 0 then
				table.insert(t86, "fitted " .. v1181)
			end

			local ok2, result2 = pcall(t62.wire, math.max(4, math.floor((p249 or 30) / 2)))
			local v1184 = ok2 and v13(result2, 0) or 0

			if v1184 > 0 then
				table.insert(t86, "plugged " .. v1184)
			end

			local ok3, result3 = pcall(t57.powerOn, 20)
			local v1187 = ok3 and v13(result3, 0) or 0

			if v1187 > 0 then
				table.insert(t86, "switched on " .. v1187)
			end

			local v1188 = t57.batch(t57.toFlatten, "Flatten", 20, "flattened", "Flattened")

			if v1188 > 0 then
				table.insert(t86, "flattened " .. v1188)
			end

			local v1189 = t57.batch(t57.toSendOff, "DockLeave", 4, "sentOff", "Sent off")

			if v1189 > 0 then
				table.insert(t86, "sent off " .. v1189 .. " container" .. (v1189 == 1 and "" or "s"))
				v1188 += v1189
			end

			local n25 = 0

			if not v12("buildAllBin", 30) then
				local ok4, result4 = pcall(t72.run, 10)

				n25 = ok4 and v13(result4, 0) or 0

				if n25 > 0 then
					table.insert(t86, "recycled " .. n25)
				end
			end

			n24 = v1178 + v1181 + v1184 + v1187 + v1188 + n25
		end)

		pcall(t62.cleanup)
		t62.busy = false

		if ok then
			if #t86 > 0 then
				local stats = spilled.t5.stats

				stats.builds += 1
				t85.note = "Last pass: " .. table.concat(t86, ", ")
			else
				t85.note = "Everything is built. " .. tostring(t62.note)
			end
		else
			t85.note = "Something went wrong, trying again soon"
		end

		return n24
	end
}
t65.held = function()
	local t87 = {}

	for _, v in ipairs(t57.mine()) do
		if t62.held(v) then
			table.insert(t87, v)
		end
	end

	return t87
end
t65.machines = function()
	local t88 = {}

	for _, v in ipairs(t57.mine()) do
		if t57.isCase(v) then
			local v1200 = tostring(v:GetAttribute("Title") or v:GetAttribute("PartId") or v.Name)
			local attribute = v:GetAttribute("State")
			local attribute2 = v:GetAttribute("Need")
			local attribute3 = v:GetAttribute("Heat")
			local s2

			if v:GetAttribute("Running") == true then
				s2 = "Running"
			elseif attribute == "Held" then
				s2 = "Being carried"
			elseif attribute == "Boxed" then
				s2 = "Still in its box"
			elseif type(attribute2) ~= "string" or attribute2 == "" then
				s2 = "Switched off"
			else
				s2 = "Needs: " .. attribute2
			end

			if attribute3 ~= nil and attribute3 ~= "Ok" then
				s2 ..= "  (Hot: " .. tostring(attribute3) .. ")"
			end

			table.insert(t88, v1200 .. ": " .. s2)
		end
	end

	if #t88 == 0 then
		return "No machines yet"
	end

	table.sort(t88)

	return table.concat(t88, "\n")
end

local t89

do
	t89 = {
		note = "Idle",
		list = function()
			local v1206 = t62.scan()

			if t18.unopened(v1206) then
				return {}, "Waiting for delivered boxes to be opened first"
			end

			for _, v in pairs(t18.pending) do
				if not (os.clock() < v.until_) then
					continue
				end

				return {}, "Waiting for parts you ordered to arrive first"
			end

			local t90 = {}

			for _, case in ipairs(v1206.cases) do
				if case:GetAttribute("State") ~= "Loose" or t62.inBox(case, v1206) then
					return {}, "A machine is still boxed or being carried, waiting"
				end

				local v1212 = t62.machine(case)

				if v1212 then
					table.insert(t90, t18.copy(v1212))
				end
			end

			for _, v in ipairs(t57.mine()) do
				if t62.held(v) then
					return {}, "Waiting until nothing is being carried"
				end
			end

			local t91 = {}
			local v1216 = v5("autoUpgradeGpu") and t17.minCompute() or nil

			for _, part in ipairs(v1206.parts) do
				if not t62.held(part) then
					if part:GetAttribute("State") == "Loose" then
						local v1219 = t62.def(part:GetAttribute("PartId"))

						if not v1216 or not v1219 or v1219.Kind ~= "Gpu" or not (v1216 < v13(v1219.Compute, 0)) then
							table.insert(t91, part)
						end
					end
				end
			end

			table.sort(t91, function(p250, p251)
				return t18.price(p250:GetAttribute("PartId")) > t18.price(p251:GetAttribute("PartId"))
			end)

			local t92 = {}

			for _, v in ipairs(t91) do
				local attribute = v:GetAttribute("PartId")
				local v1224 = false

				for _, v2 in ipairs(t90) do
					local v1227 = t62.findSocket(v2, attribute)

					if v1227 then
						t18.setAt(v2, v1227, attribute)
						v1224 = true

						break
					end
				end

				if not (v1224 or v:GetAttribute("Locked") == true or v:GetAttribute("SellLock") == true) then
					if not t62.skipped("sell" .. tostring(v:GetAttribute("Uid"))) then
						table.insert(t92, v)
					end
				end
			end

			return t92, nil
		end,
		value = function(p252)
			local n26 = 0

			for _, v in ipairs(p252) do
				n26 += t18.price(v:GetAttribute("PartId")) * t19.back()
			end

			return n26
		end,
		sell = function(p253)
			local v1231, v1232 = t89.list()

			if v1232 then
				t89.note = v1232

				return 0
			end

			if #v1231 == 0 then
				t89.note = "No spare parts"

				return 0
			end

			local n27 = 0
			local n28 = 1
			local v1235 = p253 or 10

			for i = n28, math.min(v1235, #v1231) do
				local v1237 = v1231[i]
				local attribute = v1237:GetAttribute("PartId")
				local v1239 = t23.cash() or 0
				local ShopIntent = t20.invoke("ShopIntent", 10, "Sell", v1237:GetAttribute("Uid"))

				if t20.ok(ShopIntent) then
					n27 += 1

					local stats = spilled.t5.stats

					stats.sold += 1
					task.wait(0.3)

					local v1242 = (t23.cash() or v1239) - v1239

					if v1242 > 0 then
						local stats2 = spilled.t5.stats

						stats2.soldCash += v1242
					end

					local v1244 = t62.def(attribute)

					t89.note = "Sold a spare " .. tostring(v1244 and v1244.Name or attribute)
				else
					t89.note = "Sell: " .. t20.why(ShopIntent)
					t62.skipFor("sell" .. tostring(v1237:GetAttribute("Uid")), 600)
				end

				task.wait(0.7)
			end

			return n27
		end
	}
end

t89.text = function()
	local v1245, v1246 = t89.list()
	local v1248 = "Spare Parts: " .. #v1245 .. (#v1245 > 0 and "   (Sells For About $" .. v15(t89.value(v1245)) .. ")" or "")
	local v1249 = "Sold This Session: " .. spilled.t5.stats.sold .. "   Cash Back: $" .. v15(spilled.t5.stats.soldCash)
	local note = v1246 or t89.note
	local t93 = {
		v1248,
		v1249,
		"Now: " .. note
	}

	return table.concat(t93, "\n")
end

do
	t17 = {
		note = "Idle",
		ordered = {},
		gpus = function(p254)
			local v1251 = t62.defs() or {}
			local t94 = {}

			local function v1253(p255, p256, p257)
				if type(p255) ~= "table" or p257 > 8 then
					return
				end

				local v1254 = v1251[p255.Id]

				if v1254 and v1254.Kind == "Gpu" and p256 ~= "" then
					table.insert(t94, {
						path = p256,
						id = p255.Id,
						def = v1254
					})
				end

				local Sockets = type(p255.Sockets) == "table" and p255.Sockets or {}

				for k, Socket in pairs(Sockets) do
					v1253(Socket, p256 == "" and tostring(k) or p256 .. "/" .. tostring(k), p257 + 1)
				end
			end

			v1253(p254 and p254.Case, "", 0)
			table.sort(t94, function(p258, p259)
				return v13(p258.def.Compute, 0) < v13(p259.def.Compute, 0)
			end)

			return t94
		end,
		clearAt = function(p260, p261)
			local Case = p260.Case
			local v1259 = string.split(p261, "/")

			for i, v in ipairs(v1259) do
				if type(Case) ~= "table" or type(Case.Sockets) ~= "table" then
					return false
				end

				if i ~= #v1259 then
					Case = Case.Sockets[v]

					continue
				end

				if Case.Sockets[v] == nil then
					return false
				end

				Case.Sockets[v] = nil

				return true
			end

			return false
		end,
		model = function(p262, p263)
			for _, descendant in ipairs(p262:GetDescendants()) do
				if descendant:IsA("Model") and descendant:GetAttribute("Socket") == p263 then
					if descendant:GetAttribute("State") == "Seated" then
						return descendant
					end
				end
			end

			return nil
		end,
		minCompute = function()
			local v1264

			for _, case in ipairs(t62.scan().cases) do
				local v1267 = t17.gpus(t62.machine(case))[1]

				if v1267 then
					local v1268 = v13(v1267.def.Compute, 0)

					if not v1264 or v1268 < v1264 then
						v1264 = v1268
					end
				end
			end

			return v1264
		end,
		gain = function()
			return 1 + math.clamp(v13(spilled.t6.upgradeGain, 25), 1, 500) / 100
		end,
		fits = function(p264, p265, p266, p267)
			local v1269 = t18.stats(p264, p265)

			if t62.findSocket(p264, p267.Id) then
				return false
			end

			if v1269.cap > 0 and v1269.cap < v1269.watts - v13(p266.def.Watts, 0) + v13(p267.Watts, 0) + 5 then
				return false
			end

			if v1269.ram < v1269.ramNeed - v13(p266.def.RamNeedGB, 0) + v13(p267.RamNeedGB, 0) then
				return false
			end

			local v1270 = t18.copy(p264)

			if t17.clearAt(v1270, p266.path) then
				return t62.findSocket(v1270, p267.Id) ~= nil
			end

			return false
		end,
		swap = function(p268, p269, p270)
			local v1271 = t17.model(p268, p269.path)

			if not v1271 then
				t62.skipFor("upg" .. tostring(p268:GetAttribute("Uid")), 300)

				return false, "Can't find the old card in the tower"
			end

			local v1272 = p268:GetAttribute("Running") == true
			local v1273, v1274 = t62.take(v1271)

			if not v1273 and v1272 then
				t57.act(p268, "Power")

				local now = os.clock()

				while os.clock() - now < 4 and p268:GetAttribute("Running") == true do
					task.wait(0.2)
				end

				v1273, v1274 = t62.take(v1271)
			end

			if not v1273 then
				t62.skipFor("upg" .. tostring(p268:GetAttribute("Uid")), 300)

				return false, v1274
			end

			t62.skipFor("part" .. tostring(v1271:GetAttribute("Uid")), 900)
			task.wait(0.2)
			t65.put(v1271)
			task.wait(0.3)
			pcall(t62.assemble, 3)
			pcall(t57.powerOn, 3)

			local v1276 = p270:GetAttribute("State") == "Seated"

			if v1276 then
				local stats = spilled.t5.stats

				stats.gpuUps += 1

				if v5("hookUpgrade") then
					local v1278 = t62.def(p270:GetAttribute("PartId"))

					task.spawn(t14.send, "Graphics Card Upgraded", "**" .. spilled.LocalPlayer.DisplayName .. "** swapped **" .. tostring(p269.def.Name or p269.id) .. "** for **" .. tostring(v1278 and v1278.Name or p270:GetAttribute("PartId")) .. "**.", 2278750)
				end
			end

			if v1276 then
				return true
			end

			return false, "The new card didn't go in"
		end,
		run = function()
			local v1279 = t62.scan()

			if t18.unopened(v1279) then
				t17.note = "Waiting for delivered boxes to be opened"

				return 0
			end

			local t95 = {}

			for _, part in ipairs(v1279.parts) do
				local v1283 = t62.def(part:GetAttribute("PartId"))

				if v1283 and not (v1283.Kind ~= "Gpu" or part:GetAttribute("State") ~= "Loose" or t62.skipped("part" .. tostring(part:GetAttribute("Uid")))) then
					table.insert(t95, {
						model = part,
						def = v1283
					})
				end
			end

			table.sort(t95, function(p271, p272)
				return v13(p271.def.Compute, 0) > v13(p272.def.Compute, 0)
			end)

			for _, v in ipairs(t95) do
				for _, case in ipairs(v1279.cases) do
					local attribute = case:GetAttribute("Uid")

					if case:GetAttribute("State") ~= "Loose" or t62.inBox(case, v1279) or t62.skipped("upg" .. tostring(attribute)) then
						continue
					end

					local v1289 = t62.machine(case)
					local v1290 = v1289 and t17.gpus(v1289)[1]

					if v1290 then
						local v1291 = v13(v.def.Compute, 0)

						if not (v13(v1290.def.Compute, 0) < v1291) or not t17.fits(v1289, t62.def(v1289.Case.Id), v1290, v.def) then
							continue
						end

						local v1292, v1293 = t17.swap(case, v1290, v.model)

						t17.ordered[tostring(attribute)] = nil

						local note = v1292

						if note then
							note = "Swapped " .. tostring(v1290.def.Name or v1290.id) .. " for " .. tostring(v.def.Name or v.def.Id)
						end

						t17.note = note or "Swap: " .. tostring(v1293)

						local v1295 = v1292 and 1 or 0

						return v1295
					end
				end
			end

			if v12("upgOrder", 20) then
				return 0
			end

			local Gpu = t18.candidates("Gpu")

			table.sort(Gpu, function(p273, p274)
				return v13(p273.Compute, 0) > v13(p274.Compute, 0)
			end)

			local v1297 = t18.budget()
			local v1298 = false
			local v1299

			for _, v in ipairs(t18.virtual(v1279)) do
				local v1302 = tostring(v.uid)
				local v1303 = t17.ordered[v1302]

				if v1303 and os.clock() - v1303 < 900 or t62.skipped("upg" .. v1302) then
					continue
				end

				local v1304 = t17.gpus(v.sim)[1]

				if v1304 then
					v1298 = true

					local exitTo

					for _, v2 in ipairs(Gpu) do
						if v13(v2.Price, 0) <= v1297 then
							local v1308 = v13(v2.Compute, 0)

							if v13(v1304.def.Compute, 0) * t17.gain() <= v1308 and t17.fits(v.sim, v.def, v1304, v2) then
								v1299 = v2
								exitTo = 1

								break
							end
						end
					end

					if exitTo ~= 1 then
						continue
					end

					if not t18.order(v1299.Id, v.uid, "upgrade") then
						continue
					end

					t17.ordered[v1302] = os.clock()
					t17.note = "Ordered " .. tostring(v1299.Name or v1299.Id) .. " to replace " .. tostring(v1304.def.Name or v1304.id)

					return 1
				end
			end

			t17.note = v1298 and "No faster card you can afford fits yet" or "No graphics cards to upgrade yet"

			return 0
		end,
		step = function()
			if t62.busy or t16.busy then
				return 0
			end

			t62.busy = true

			local ok, result = pcall(t17.run)

			pcall(t62.cleanup)
			t62.busy = false

			if ok then
				return result
			end

			t17.note = "Something went wrong, trying again soon"

			return 0
		end
	}
end

t16 = {
	note = "Waiting for a glitch",
	busy = false,
	ports = function(p275)
		local t96 = {}
		local v1312, v1313, v1314 = ipairs(t62.sources(p275))

		for _, v in v1312, v1313, v1314 do
			table.insert(t96, v)
		end

		local v1317, v1318, v1319 = ipairs(t62.scan().cases)
		local v1320 = geniter(v1317, v1318, v1319)
		local v1321, v1322

		while true do
			local v1323 = table.pack(v1320())

			if not v1323[1] then
				break
			end

			local v1324 = v1323[3]

			while true do
				if v1324:GetAttribute("State") == "Loose" then
					local v1325, v1326, v1327 = ipairs(t62.machinePorts(v1324))

					v1321 = geniter(v1325, v1326, v1327)

					local exitTo

					while true do
						local v1329 = table.pack(v1321())

						if v1329[1] then
							v1322 = v1329[3]

							if v1322.kind == p275 then
								break
							end
						else
							exitTo = 1

							break
						end
					end

					if exitTo ~= 1 then
						break
					end
				end

				local v1330 = table.pack(v1320())

				if v1330[1] then
					v1324 = v1330[3]

					continue
				end

				return t96
			end

			local exitTo2

			repeat
				table.insert(t96, {
					host = v1324,
					att = v1322.att,
					name = v1322.name,
					role = v1322.role
				})
				exitTo2 = nil

				while true do
					local v1332 = table.pack(v1321())

					if v1332[1] then
						v1322 = v1332[3]

						if v1322.kind == p275 then
							exitTo2 = 1

							break
						end
					else
						break
					end
				end
			until exitTo2 ~= 1
		end

		return t96
	end
}

do
	t16.cord = function()
		local v1333 = t26.looseCord()

		if not v1333 then
			return false, "No loose cord right now"
		end

		local attribute = v1333:GetAttribute("PortType")

		if attribute ~= "Power" and attribute ~= "Net" then
			attribute = "Net"
		end

		local v1335 = t23.posOf(v1333)
		local v1336 = t62.partner(v1333)
		local v1337 = v1336 and v1336:GetAttribute("State") == "Plugged" and t23.posOf(v1336) or v1335

		if not v1335 then
			return false, "Can't see the cord"
		end

		local v1338 = t62.length(v1333)
		local v1339 = t16.ports(attribute)

		table.sort(v1339, function(p276, p277)
			return (p276.att.WorldPosition - v1335).Magnitude < (p277.att.WorldPosition - v1335).Magnitude
		end)

		local s3 = "No free socket in reach of the cord"

		for _, v in ipairs(v1339) do
			if not v1333.Parent or v1333:GetAttribute("Glitch") ~= true then
				return true
			end

			if not ((v1337 and (v.att.WorldPosition - v1337).Magnitude or 0) <= v1338 - 0.3) or not t62.fitsRole(v1333, v.role) then
				continue
			end

			local v1343, v1344 = t62.plug(v1333, v.host, v.name)

			if v1343 and (v1333:GetAttribute("State") == "Plugged" or v1333:GetAttribute("Glitch") ~= true) then
				return true
			end

			s3 = v1344 or s3
		end

		if t62.held(v1333) then
			t65.put(v1333)
		end

		return false, s3
	end
end

t16.hot = function()
	local v1345 = t81.doors()

	if #v1345 == 0 then
		return false, "No door to open here"
	end

	local n29 = 0

	for _, v in ipairs(v1345) do
		if v:GetAttribute("Open") ~= true and t81.open(v) then
			n29 += 1

			local stats = spilled.t5.stats

			stats.doors += 1
		end
	end

	return true
end
t16.fix = function(p278)
	if t16.busy then
		return
	end

	t16.busy = true

	local now = os.clock()

	while t62.busy and os.clock() - now < 12 do
		task.wait(0.2)
	end

	local v1351 = not t62.busy

	if v1351 then
		t62.busy = true
	end

	local v1352 = t24.save()
	local ok, result, result2 = pcall(function()
		if p278 == "LooseCord" then
			return t16.cord()
		end

		if p278 == "PowerBlip" then
			return t26.fixBlip(), "Breaker didn't flip"
		end

		if p278 == "HotRoom" then
			return t16.hot()
		end

		return false, "Unknown glitch"
	end)

	if not ok then
		result = false
		result2 = "Error, retrying"
	end

	if v1352 then
		pcall(t24.back, v1352)
	end

	if v1351 then
		t62.busy = false
	end

	if result then
		local stats = spilled.t5.stats

		stats.glitches += 1

		if v5("hookGlitch") then
			local spawn = task.spawn
			local send = t14.send
			local DisplayName = spilled.LocalPlayer.DisplayName

			spawn(send, "Glitch Fixed", "**" .. DisplayName .. "**: auto fixed a **" .. p278:gsub("(%l)(%u)", "%1 %2"):lower() .. "** in " .. string.format("%.1f", os.clock() - now) .. "s.", 2278750)
		end

		t16.note = "Fixed " .. p278:gsub("(%l)(%u)", "%1 %2"):lower() .. " in " .. string.format("%.1f", os.clock() - now) .. "s"
	else
		t16.note = "Couldn't fix " .. p278:gsub("(%l)(%u)", "%1 %2"):lower() .. ": " .. tostring(result2)
	end

	t16.busy = false
end
t16.wants = function(p279)
	if p279 == "LooseCord" then
		return v5("autoCordFix")
	end

	if p279 == "PowerBlip" then
		return v5("autoBlip")
	end

	if p279 == "HotRoom" then
		return v5("autoHotRoom") or v5("autoCool")
	end

	return false
end
t16.check = function()
	local Glitch = v17("Glitch")

	if type(Glitch) ~= "string" or Glitch == "" or not spilled.t5.alive or spilled.t6.paused then
		return
	end

	if t16.wants(Glitch) and not v12("glitch" .. Glitch, 3) then
		task.spawn(t16.fix, Glitch)
	end
end
t16.hook = function()
	if t16.conn then
		return
	end

	t16.conn = true
	v8(spilled.LocalPlayer:GetAttributeChangedSignal("Glitch"), function()
		task.delay(0.4, t16.check)
	end)
end

local t97

t97 = {
	note = "Idle",
	labels = {},
	groupNames = {},
	cfg = function()
		return t21.cfg("Shop")
	end,
	name = function(p280)
		local v1362 = t62.def(p280)

		if v1362 and type(v1362.Name) == "string" then
			return v1362.Name
		end

		local Cables = t21.cfg("Cables")
		local v1364 = Cables and type(Cables.Devices) == "table" and Cables.Devices[p280]

		if type(v1364) == "table" and type(v1364.Name) == "string" then
			return v1364.Name
		end

		local v1365 = Cables and type(Cables.Cables) == "table" and Cables.Cables[p280]

		if type(v1365) == "table" then
			if type(v1365.Name or v1365.Title) == "string" then
				return v1365.Name or v1365.Title
			end
		end

		local v1366 = t97.cfg()
		local Items = v1366 and v1366.Prebuilt and v1366.Prebuilt.Items and v1366.Prebuilt.Items[p280]

		if type(Items) == "table" then
			if type(Items.Name) == "string" then
				return Items.Name
			end
		end

		return (tostring(p280):gsub("(%l)(%u)", "%1 %2"))
	end
}

do
	local function price(p281)
		local v1369 = t62.def(p281)

		if v1369 then
			return v13(v1369.Price, 0)
		end

		local v1370 = t97.cfg()

		if v1370 and type(v1370.Prices) == "table" and v1370.Prices[p281] then
			return v13(v1370.Prices[p281], 0)
		end

		local Prebuilt = t21.core("Prebuilt")

		if Prebuilt then
			for _, v in ipairs({
				"ItemPrice",
				"Price"
			}) do
				if type(Prebuilt[v]) ~= "function" then
					continue
				end

				local ok, result = pcall(Prebuilt[v], p281)

				if ok and tonumber(result) and tonumber(result) > 0 then
					return tonumber(result)
				end
			end
		end

		return 0
	end

	t97.price = price
end

t97.unlocked = function(p282)
	local v1376 = t62.def(p282)

	if v1376 then
		return v1376.Exclusive ~= true and v1376.Sold ~= false and v13(v1376.Price, 0) > 0 and t18.unlocked(v1376)
	end

	local v1377 = t97.cfg()
	local v1378 = v1377 and type(v1377.Unlocks) == "table" and v1377.Unlocks[p282]

	if type(v1378) == "table" and v1378.Premises and not t26.reached(v1378.Premises) then
		return false
	end

	local Items = v1377 and v1377.Prebuilt and v1377.Prebuilt.Items and v1377.Prebuilt.Items[p282]

	if type(Items) == "table" then
		return Items.Exclusive ~= true and t18.unlocked(Items)
	end

	return true
end
t97.groups = function()
	local v1380 = t97.cfg()
	local v1381 = t62.defs() or {}
	local t98 = {}
	local Groups = v1380 and type(v1380.Groups) == "table" and v1380.Groups or {}

	for _, Group in ipairs(Groups) do
		local t99 = {}
		local t100 = {}

		local function v1388(p283)
			if type(p283) == "string" and not t99[p283] and t97.unlocked(p283) and t97.price(p283) > 0 then
				t99[p283] = true
				table.insert(t100, p283)
			end
		end

		local t101 = {}
		local t102 = {}
		local ipairs_ = ipairs
		local Kinds = Group.Kinds or {}

		for _, Kind in ipairs_(Kinds) do
			t101[Kind] = true
		end

		local ipairs_2 = ipairs
		local Forms = Group.Forms or {}

		for _, Form in ipairs_2(Forms) do
			t102[Form] = true
		end

		for k, v in pairs(v1381) do
			if t101[v.Kind] or v.Form and t102[v.Form] then
				v1388(k)
			end
		end

		local ipairs_3 = ipairs
		local t103 = {
			Group.Devices or {},
			Group.Cables or {},
			Group.Built or {}
		}

		for _, v in ipairs_3(t103) do
			for _, v2 in ipairs(v) do
				v1388(v2)
			end
		end

		table.sort(t100, function(p284, p285)
			return t97.price(p284) < t97.price(p285)
		end)

		if #t100 > 0 then
			table.insert(t98, {
				name = tostring(Group.Name or Group.Id),
				items = t100
			})
		end
	end

	return t98
end
t97.groupList = function()
	local groupNames = {}

	for _, v in ipairs(t97.groups()) do
		table.insert(groupNames, v.name)
	end

	t97.groupNames = groupNames

	return groupNames
end
t97.itemList = function(p286)
	local t104 = {}

	t97.labels = {}

	for _, v in ipairs(t97.groups()) do
		if v.name == p286 then
			for _, item in ipairs(v.items) do
				local v1415 = t97.name(item) .. "  ($" .. v15(t97.price(item)) .. ")"

				t97.labels[v1415] = item
				table.insert(t104, v1415)
			end
		end
	end

	return t104
end

do
	t97.maxQty = function()
		local Economy = t21.cfg("Economy")
		local MaxByTier = Economy and Economy.Delivery and Economy.Delivery.MaxByTier

		return math.max(1, v13(MaxByTier and MaxByTier[t23.tier()], v13(Economy and Economy.Delivery and Economy.Delivery.MaxQuantity, 10)))
	end
end

t97.owned = function(p287)
	local n30 = 0

	for _, v in ipairs(t57.mine()) do
		if v:GetAttribute("PartId") == p287 then
			n30 += 1
		elseif v:GetAttribute("Contains") == p287 then
			n30 += math.max(1, v13(v:GetAttribute("Count"), 1))
		end
	end

	for _, v in pairs(t18.pending) do
		if v.id == p287 and os.clock() < v.until_ then
			n30 += 1
		end
	end

	return n30
end
t97.stats = function(p288)
	local v1423 = t62.def(p288)
	local t105 = {
		t97.name(p288),
		"Price: $" .. v15(t97.price(p288)) .. "   You Own: " .. t97.owned(p288)
	}

	if v1423 then
		local t106 = {}

		if v1423.Compute then
			table.insert(t106, "Compute " .. tostring(v1423.Compute))
		end

		if v1423.Watts then
			table.insert(t106, tostring(v1423.Watts) .. " W")
		end

		if v1423.RamGB then
			table.insert(t106, tostring(v1423.RamGB) .. " GB")
		end

		if v1423.RamNeedGB then
			table.insert(t106, "Needs " .. tostring(v1423.RamNeedGB) .. " GB RAM")
		end

		if v1423.CapacityWatts then
			table.insert(t106, "Supplies " .. tostring(v1423.CapacityWatts) .. " W")
		end

		if #t106 > 0 then
			table.insert(t105, table.concat(t106, "   "))
		end

		if type(v1423.Tier) == "string" then
			table.insert(t105, v1423.Tier)
		end
	end

	return table.concat(t105, "\n")
end
t97.buy = function(p289, p290)
	if not p289 then
		return false, "Pick an item first"
	end

	local v1426 = math.clamp(math.floor(v13(p290, 1)), 1, t97.maxQty())
	local v1427 = t97.price(p289)
	local v1428 = t23.spend() or 0

	if v1428 < v1427 * v1426 then
		v1426 = math.floor(v1428 / math.max(v1427, 1))

		if v1426 < 1 then
			return false, "Not enough cash for " .. t97.name(p289) .. " ($" .. v15(v1427) .. ")"
		end
	end

	local ShopIntent = t20.invoke("ShopIntent", 10, "Buy", p289, v1426, nil)

	if not t20.ok(ShopIntent) then
		t97.note = "Shop: " .. t20.why(ShopIntent)

		return false, t20.why(ShopIntent)
	end

	local stats = spilled.t5.stats

	stats.bought += v1426

	local stats2 = spilled.t5.stats

	stats2.spent += v1427 * v1426
	table.insert(t18.recent, {
		at = os.clock(),
		price = v1427 * v1426
	})

	for i = 1, v1426 do
		t18.pending[p289 .. ":" .. tostring(os.clock()) .. ":" .. math.random(1, 1000000)] = {
			case = "shop",
			id = p289,
			until_ = os.clock() + 240
		}
	end

	t97.note = "Ordered " .. v1426 .. "x " .. t97.name(p289) .. " for $" .. v15(v1427 * v1426)

	return true, v1426
end
t97.bestCard = function()
	local v1433 = t23.spend() or 0
	local v1434

	for _, v in ipairs(t18.candidates("Gpu")) do
		if v13(v.Price, 0) <= v1433 then
			if v1434 then
				local v1437 = v13(v.Compute, 0)

				if not (v13(v1434.Compute, 0) < v1437) then
					continue
				end
			end

			v1434 = v
		end
	end

	return v1434
end
t97.autoStep = function()
	local shopAutoId = spilled.t6.shopAutoId

	if not shopAutoId or v12("shopAuto", 20) then
		return
	end

	local v1439 = v13(spilled.t6.shopAutoMax, 1)
	local v1440 = t97.owned(shopAutoId)

	if v1439 <= v1440 then
		t97.note = "You own " .. v1440 .. "x " .. t97.name(shopAutoId) .. " (your limit)"

		return
	end

	local v1441 = t97.price(shopAutoId)
	local v1442 = t18.budget()
	local v1443 = math.min(v1439 - v1440, t97.maxQty(), math.floor(v1442 / math.max(v1441, 1)))

	if v1443 < 1 then
		t97.note = "Saving up for " .. t97.name(shopAutoId) .. " ($" .. v15(v1441) .. ")"

		return
	end

	t97.buy(shopAutoId, v1443)
end
t19 = {
	note = "Idle",
	labels = {},
	machineLabels = {},
	back = function()
		local Economy = t21.cfg("Economy")

		return v13(Economy and Economy.SellBack, 0.5)
	end,
	worth = function(p291)
		return t97.price(p291) * t19.back()
	end
}

do
	t19.ok = function(p292)
		local attribute = p292:GetAttribute("PartId")

		return type(attribute) == "string" and p292:GetAttribute("State") == "Loose" and p292:GetAttribute("Locked") ~= true and p292:GetAttribute("LockedIn") == nil and p292:GetAttribute("Kind") ~= "Box" and p292:GetAttribute("Kind") ~= "Plug" and p292:GetAttribute("Intent") == nil and not t57.isCase(p292) and not t62.held(p292) and t97.price(attribute) > 0
	end
end

do
	t19.items = function()
		local t107 = {}

		for _, v in ipairs(t57.mine()) do
			if t19.ok(v) then
				table.insert(t107, v)
			end
		end

		return t107
	end
end

do
	t19.groupList = function()
		local t108 = {}

		for _, v in ipairs(t19.items()) do
			local attribute = v:GetAttribute("PartId")

			t108[attribute] = (t108[attribute] or 0) + 1
		end

		local t109 = {}

		for k in pairs(t108) do
			table.insert(t109, k)
		end

		table.sort(t109, function(p293, p294)
			return t97.name(p293) < t97.name(p294)
		end)

		local t110 = {}

		t19.labels = {}

		for _, v in ipairs(t109) do
			local v1458 = t97.name(v) .. "  x" .. t108[v] .. "  ($" .. v15(t19.worth(v)) .. " each)"

			t19.labels[v1458] = v
			table.insert(t110, v1458)
		end

		return t110
	end
end

t19.one = function(p295)
	local v1459 = t23.cash() or 0
	local ShopIntent = t20.invoke("ShopIntent", 10, "Sell", p295:GetAttribute("Uid"))

	if not t20.ok(ShopIntent) then
		t62.skipFor("sell" .. tostring(p295:GetAttribute("Uid")), 300)

		return false, t20.why(ShopIntent)
	end

	local stats = spilled.t5.stats

	stats.sold += 1
	task.wait(0.25)

	local v1462 = (t23.cash() or v1459) - v1459

	if v1462 > 0 then
		local stats2 = spilled.t5.stats

		stats2.soldCash += v1462
	end

	return true
end
t19.ids = function(p296, p297)
	local n31 = 0
	local v1465

	for _, v in ipairs(t19.items()) do
		if (p297 or 50) <= n31 or not spilled.t5.alive then
			break
		end

		if p296[v:GetAttribute("PartId")] and not t62.skipped("sell" .. tostring(v:GetAttribute("Uid"))) then
			local v1468, v1469 = t19.one(v)

			if v1468 then
				n31 += 1
			else
				v1465 = v1469
			end

			task.wait(0.3)
		end
	end

	if n31 > 0 then
		t19.note = "Sold " .. n31 .. " item" .. (n31 == 1 and "" or "s")
	elseif v1465 then
		t19.note = "Sell: " .. tostring(v1465)
	else
		t19.note = "Nothing picked is lying around"
	end

	return n31, v1465
end
t19.all = function(p298)
	local t111 = {}

	for _, v in ipairs(t19.items()) do
		t111[v:GetAttribute("PartId")] = true
	end

	return t19.ids(t111, p298)
end
t19.weakCards = function(p299)
	local v1473 = t17.minCompute()

	if not v1473 then
		return 0, "You have no graphics cards in machines"
	end

	local t112 = {}

	for _, v in ipairs(t19.items()) do
		local v1477 = t62.def(v:GetAttribute("PartId"))

		if v1477 and v1477.Kind == "Gpu" and v13(v1477.Compute, 0) <= v1473 then
			t112[v1477.Id] = true
		end
	end

	if next(t112) == nil then
		return 0, "No loose cards weaker than the ones in your machines"
	end

	return t19.ids(t112, p299)
end
t19.machineList = function()
	local t113 = {}

	t19.machineLabels = {}

	local v1479 = t62.scan()

	for i, case in ipairs(v1479.cases) do
		if not (case:GetAttribute("State") ~= "Loose" or t62.inBox(case, v1479)) then
			local attribute = case:GetAttribute("PartId")
			local v1483 = t62.machine(case)
			local v1484 = v1483 and t17.gpus(v1483) or {}
			local v1485 = "#" .. i .. " " .. t97.name(attribute) .. " (" .. #v1484 .. " card" .. (#v1484 == 1 and "" or "s") .. ", " .. (case:GetAttribute("Running") == true and "Running" or "Off") .. ")"

			t19.machineLabels[v1485] = case
			table.insert(t113, v1485)
		end
	end

	return t113
end
t19.machine = function(p300)
	if not p300 or not p300.Parent then
		return false, "Pick a machine first"
	end

	if p300:GetAttribute("Locked") == true then
		return false, "That machine is locked in the game's Sell page"
	end

	if p300:GetAttribute("Running") == true then
		t57.act(p300, "Power")

		local now = os.clock()

		while os.clock() - now < 4 and p300:GetAttribute("Running") == true do
			task.wait(0.2)
		end
	end

	local v1487 = t24.save()

	t24.near(p300, 3)
	task.wait(0.2)

	local v1488 = t23.cash() or 0
	local ShopIntent = t20.invoke("ShopIntent", 10, "Sell", p300:GetAttribute("Uid"))

	if v1487 then
		t24.back(v1487)
	end

	if not t20.ok(ShopIntent) then
		t19.note = "Sell: " .. t20.why(ShopIntent)

		return false, t20.why(ShopIntent)
	end

	local stats = spilled.t5.stats

	stats.sold += 1
	task.wait(0.3)

	local v1491 = (t23.cash() or v1488) - v1488

	if v1491 > 0 then
		local stats2 = spilled.t5.stats

		stats2.soldCash += v1491
	end

	t19.note = "Sold the whole machine" .. (v1491 > 0 and " for $" .. v15(v1491) or "")

	return true
end
t19.lock = function(p301)
	local t114 = {}

	for _, v in ipairs(t57.mine()) do
		if t57.isCase(v) and v:GetAttribute("State") ~= "Boxed" then
			table.insert(t114, v:GetAttribute("Uid"))
		end
	end

	if #t114 == 0 then
		return false, "No machines found"
	end

	local ShopIntent = t20.invoke("ShopIntent", 10, "Lock", t114, p301)

	return t20.ok(ShopIntent), t20.why(ShopIntent)
end
t19.step = function()
	if v5("autoSellPicked") and type(spilled.t6.sellPicks) == "table" and next(spilled.t6.sellPicks) and not v12("sellPicked", 15) then
		local t115 = {}

		for k in pairs(spilled.t6.sellPicks) do
			t115[t19.labels[k] or k] = true
		end

		t19.ids(t115, 20)
	end

	if v5("autoSellWeak") and not v12("sellWeak", 30) then
		t19.weakCards(10)
	end
end
t19.text = function()
	local v1499 = t19.items()
	local n32 = 0

	for _, v in ipairs(v1499) do
		n32 += t19.worth(v:GetAttribute("PartId"))
	end

	return "Cash: $" .. v15(t23.cash() or 0) .. "   Sell Back Rate: " .. math.floor(t19.back() * 100) .. "%" .. "\nLoose Items You Can Sell: " .. #v1499 .. " (about $" .. v15(n32) .. ")" .. "\nSold This Session: " .. spilled.t5.stats.sold .. " for $" .. v15(spilled.t5.stats.soldCash) .. "\nNow: " .. t19.note
end

local t116 = {
	running = false
}

t116.step = function()
	if t116.running then
		return
	end

	t116.running = true
	pcall(t116.tick)
	t116.running = false
end

do
	t116.tickBase = function()
		if v5("autoPremises") then
			pcall(t15.step)
		end

		pcall(t26.step)

		if v5("autoCordFix") or v5("autoHotRoom") or v5("autoCool") or v5("autoBlip") then
			pcall(t16.hook)
			pcall(t16.check)
		end

		if v5("autoDeals") then
			pcall(t78.step)
		end

		if v5("autoCool") then
			pcall(t81.step)
		end

		if v5("autoTowers") then
			pcall(t84.step)
		end

		if v5("autoBuildAll") and not v12("buildAll", 8) then
			pcall(t85.run, 16)
		end

		if v5("autoUpgradeGpu") then
			if not v12("upgradeGpu", 10) then
				pcall(t17.step)
			end
		end

		if v5("autoSellPicked") or v5("autoSellWeak") then
			pcall(t19.step)
		end

		if v5("shopAuto") then
			pcall(t97.autoStep)
		end

		if v5("autoSellSpare") and not v12("sellSpare", 60) then
			pcall(t89.sell, 6)
		end

		if v5("autoElectrician") then
			pcall(t29.step)
		end

		if v5("autoArchitect") or v5("autoDecide") or v5("autoBuild") then
			pcall(t34.step)
		end

		if v5("autoRacks") then
			pcall(t36.step)
		end

		if v5("autoHire") then
			pcall(t43.step)
		end

		if v5("autoDaily") or v5("autoCodes") then
			pcall(t47.step)
		end

		if v5("autoAssemble") or v5("autoCables") then
			pcall(t62.step)
		end

		if v5("autoBuyParts") or v5("autoBuyCards") or v5("autoBuyLeads") then
			pcall(t18.step)
		end

		if v5("autoRecycle") and not v12("recycleFlats", 20) then
			pcall(t72.run, 10)
		end

		if v5("autoMachines") or v5("autoOpenBoxes") or v5("autoFlatten") or v5("hookHot") then
			pcall(t57.step)
		end
	end
end

t116.anyOnBase = function()
	for _, v in ipairs({
		"autoBuildAll",
		"autoSellSpare",
		"autoCordFix",
		"autoHotRoom",
		"autoSendOff",
		"autoUpgradeGpu",
		"autoSellPicked",
		"autoSellWeak",
		"shopAuto",
		"autoDeals",
		"autoCool",
		"autoPremises",
		"autoTowers",
		"autoTrain",
		"autoResume",
		"autoBlip",
		"cordAlert",
		"hookShip",
		"hookCord",
		"autoElectrician",
		"autoArchitect",
		"autoDecide",
		"autoBuild",
		"autoRacks",
		"autoHire",
		"cordTeleport",
		"autoDaily",
		"autoCodes",
		"autoMachines",
		"autoOpenBoxes",
		"autoFlatten",
		"hookHot",
		"hookDemand",
		"trainWhenFull",
		"autoAssemble",
		"autoCables",
		"autoBuyParts",
		"autoBuyCards",
		"autoBuyLeads",
		"autoRecycle"
	}) do
		if v5(v) then
			return true
		end
	end

	return false
end
t116.loop = function()
	v10("Farm")

	if t116.anyOn() then
		task.defer(v9, "Farm", math.max(0.5, v13(spilled.t6.loopDelay, 2)), t116.step)
	end
end

local t117 = {
	lastReport = os.clock(),
	bootAt = os.clock()
}

do
	t117.step = function()
		t51.track()
		t28.hook()

		if v5("hookReport") then
			local v1507 = os.clock() - t117.lastReport

			if v13(spilled.t6.hookEvery, 30) * 60 <= v1507 then
				t117.lastReport = os.clock()
				task.spawn(t14.send, "Progress Report", t14.report(), 9133302)
			end
		end

		if v5("rejoinOn") then
			local v1508 = os.clock() - t117.bootAt

			if v13(spilled.t6.rejoinHours, 3) * 3600 < v1508 and not v12("timedRejoin", 600) then
				v56()
			end
		end

		if v5("hideScreen") then
			t50.apply(true)
		end
	end
end

local t118 = {
	cache = nil,
	at = 0
}

do
	t118.get = function()
		if t118.cache and os.clock() - t118.at < 0.6 then
			return t118.cache
		end

		local t119 = {}
		local t120 = {}
		local t121 = {}

		for _, v in ipairs(spilled.CollectionService:GetTagged("Part")) do
			if v:IsA("Model") and v.Parent and v:IsDescendantOf(workspace) then
				local attribute = v:GetAttribute("Uid")

				if attribute ~= nil then
					t121[tostring(attribute)] = v
				end

				if v:GetAttribute("State") == "Loose" then
					local attribute2 = v:GetAttribute("On")

					if type(attribute2) == "string" and attribute2 ~= "" then
						t119[attribute2] = true
						t120[attribute2] = t120[attribute2] or {}
						table.insert(t120[attribute2], v)
					end
				end
			end
		end

		t118.cache = {
			under = t119,
			byHost = t120,
			byUid = t121
		}
		t118.at = os.clock()

		return t118.cache
	end
end

t118.covered = function(p302)
	local v1517 = t118.get()
	local attribute = p302:GetAttribute("Uid")

	if attribute ~= nil and v1517.under[tostring(attribute)] then
		return true
	end

	local attribute2 = p302:GetAttribute("On")
	local v1520 = type(attribute2) == "string" and v1517.byHost[attribute2] or nil
	local v1521 = v1520 and t23.posOf(p302)

	if not v1521 then
		return false
	end

	for _, v in ipairs(v1520) do
		if v == p302 then
			continue
		end

		local v1524 = t23.posOf(v)

		if v1524 and v1521.Y + 0.4 < v1524.Y and Vector3.new(v1524.X - v1521.X, 0, v1524.Z - v1521.Z).Magnitude < 1.6 then
			return true
		end
	end

	return false
end
t118.holds = function(p303)
	local attribute = p303:GetAttribute("Uid")
	local v1526 = attribute ~= nil and t118.get().byHost[tostring(attribute)] or nil

	return v1526 and #v1526 or 0
end
t118.host = function(p304)
	local attribute = p304:GetAttribute("On")

	return type(attribute) == "string" and t118.get().byUid[attribute] or nil
end
t118.isBox = function(p305)
	if not p305 then
		return false
	end

	local attribute = p305:GetAttribute("Kind")
	local attribute2 = p305:GetAttribute("PartId")

	return attribute == "Box" or attribute == "Crate" or attribute == "Pallet" or type(attribute2) == "string" and attribute2:sub(1, 4) == "Box_"
end

do
	t118.shut = function(p306)
		return t57.role(p306) == "Container" and p306:GetAttribute("Open") ~= true
	end
end

t57.toOpen = function(p307)
	if p307:GetAttribute("Kind") == "Crate" then
		if p307:GetAttribute("Open") ~= true and p307:GetAttribute("Flat") ~= true and p307:GetAttribute("State") == "Loose" then
			return true
		end
	end

	if not t57.toOpenBase(p307) then
		return false
	end

	local v1530 = t118.host(p307)

	if v1530 and t118.shut(v1530) then
		return false
	end

	return not t118.covered(p307)
end
t57.toFlatten = function(p308)
	return t57.toFlattenBase(p308) and t118.holds(p308) == 0
end
t18.unopened = function()
	if not (v5("autoOpenBoxes") or v5("autoBuildAll") or v5("autoAssemble")) then
		return false
	end

	for _, v in ipairs(t57.mine()) do
		if t57.toOpen(v) then
			local attribute = v:GetAttribute("Contains")
			local v1534 = t62.def(attribute)

			if v1534 and t62.seatKinds[v1534.Kind] then
				return true
			end
		end
	end

	return false
end

local t122 = {
	note = "Idle",
	done = 0,
	big = function(p309)
		local attribute = p309:GetAttribute("Kind")
		local v1537 = t62.def(p309:GetAttribute("PartId"))

		return attribute == "Case" or attribute == "Rack" or p309:GetAttribute("MachineJson") ~= nil or v1537 ~= nil and (v1537.Kind == "Case" or v1537.Kind == "Rack")
	end
}

t122.list = function()
	local t123 = {}

	for _, v in ipairs(t57.mine()) do
		local attribute = v:GetAttribute("Uid")

		if attribute ~= nil and v:GetAttribute("State") == "Loose" and not t62.held(v) and type(v:GetAttribute("Rail")) ~= "number" and v:GetAttribute("Bolted") ~= true and t122.big(v) and not t62.skipped("unpack" .. tostring(attribute)) then
			local v1542 = t118.host(v)

			if v1542 and t118.isBox(v1542) and not (t118.shut(v1542) or t118.covered(v)) then
				table.insert(t123, v)
			end
		end
	end

	return t123
end

do
	t122.run = function(p310)
		local v1543 = t122.list()

		if #v1543 == 0 then
			return 0
		end

		local v1544 = t24.save()
		local n33 = 0
		local n34 = 1
		local v1547 = p310 or 4

		for i = n34, math.min(v1547, #v1543) do
			if not spilled.t5.alive or spilled.t6.paused then
				break
			end

			local v1549 = v1543[i]
			local attribute = v1549:GetAttribute("Uid")
			local v1551, v1552 = t62.take(v1549)

			if v1551 then
				task.wait(0.3)

				local v1553 = false

				if v1549:GetAttribute("Kind") == "Rack" and v5("autoRackBolt") then
					v1553 = RackB.bolt(v1549, true)
				end

				if v1553 or t65.put(v1549) then
					n33 += 1
					t122.done += 1
					t62.mine[tostring(attribute)] = nil
					t122.note = "Took " .. tostring(v1549:GetAttribute("Title") or v1549:GetAttribute("PartId") or "an item") .. " out of its box"
				else
					t62.release(v1549)
					t62.skipFor("unpack" .. tostring(attribute), 120)
					t122.note = "Couldn't find room to put it down"
				end
			else
				t62.skipFor("unpack" .. tostring(attribute), 60)
				t122.note = "Take: " .. tostring(v1552)
			end

			t118.cache = nil
			task.wait(0.3)
		end

		if v1544 then
			t24.back(v1544)
		end

		return n33
	end
end

do
	t62.nextJob = function(p311)
		local parts = {}

		for _, part in ipairs(p311.parts) do
			if t62.held(part) or not t118.covered(part) then
				table.insert(parts, part)
			end
		end

		local packs = {}

		for _, pack in ipairs(p311.packs) do
			if t62.held(pack) or not t118.covered(pack) then
				table.insert(packs, pack)
			end
		end

		local cases = {}

		for _, case in ipairs(p311.cases) do
			if type(case:GetAttribute("Rail")) ~= "number" then
				table.insert(cases, case)
			end
		end

		local v1563 = table.clone(p311)

		v1563.parts = parts
		v1563.packs = packs
		v1563.cases = cases

		return t62.nextJobBase(v1563)
	end
end

t18.arrived = function(p312, p313)
	local v1564 = p313[p312.id] or {}

	for _, v in ipairs(v1564) do
		if p312.seen[v] then
			continue
		end

		return true
	end

	return false
end
t18.index = function()
	local t124 = {}

	for _, v in ipairs(t57.mine()) do
		local v1570 = tostring(v:GetAttribute("Uid"))

		for _, v2 in ipairs({
			v:GetAttribute("PartId"),
			v:GetAttribute("Contains")
		}) do
			if type(v2) == "string" then
				t124[v2] = t124[v2] or {}
				table.insert(t124[v2], v1570)
			end
		end
	end

	return t124
end
t18.order = function(p314, p315, p316)
	local seen = {}
	local v1574 = t18.index()[p314] or {}

	for _, v in ipairs(v1574) do
		seen[v] = true
	end

	local t125 = {}

	for k in pairs(t18.pending) do
		t125[k] = true
	end

	local v1579, v1580 = t18.orderBase(p314, p315, p316)

	if v1579 then
		for k, v in pairs(t18.pending) do
			if not t125[k] then
				v.seen = seen
			end
		end
	end

	return v1579, v1580
end
t18.virtual = function(p317)
	local v1583 = t18.index()

	for k, v in pairs(t18.pending) do
		if v.until_ <= os.clock() or v.seen and t18.arrived(v, v1583) then
			t18.pending[k] = nil
		end
	end

	local t126 = {}

	for _, case in ipairs(p317.cases) do
		local attribute = case:GetAttribute("Uid")

		if case:GetAttribute("State") == "Loose" and type(case:GetAttribute("Rail")) ~= "number" then
			local v1590 = t62.machine(case)

			if v1590 then
				local v1591 = t18.copy(v1590)

				for _, v in pairs(t18.pending) do
					if v.case == tostring(attribute) then
						local v1594 = t62.findSocket(v1591, v.id)

						if v1594 then
							t18.setAt(v1591, v1594, v.id)
						end
					end
				end

				table.insert(t126, {
					model = case,
					uid = attribute,
					mach = v1590,
					sim = v1591,
					def = t62.def(v1590.Case.Id)
				})
			end
		end
	end

	local function v1595(p318, p319)
		for i = 1, p319 do
			local v1597 = false

			for _, v in ipairs(t126) do
				local v1600 = t62.findSocket(v.sim, p318)

				if v1600 then
					t18.setAt(v.sim, v1600, p318)
					v1597 = true

					break
				end
			end

			if v1597 then
				continue
			end

			return
		end
	end

	for _, v in ipairs(t57.mine()) do
		local attribute = v:GetAttribute("PartId")
		local attribute2 = v:GetAttribute("State")
		local v1605 = t62.def(attribute)

		if v1605 and t62.seatKinds[v1605.Kind] and attribute2 ~= "Seated" and attribute2 ~= "Plugged" then
			v1595(attribute, 1)
		else
			local attribute3 = v:GetAttribute("Contains")
			local v1607 = t62.def(attribute3)

			if v1607 and t62.seatKinds[v1607.Kind] and v:GetAttribute("Flat") ~= true then
				local v1608 = v13(v:GetAttribute("Count"), 0)

				if v1608 <= 0 and v:GetAttribute("Open") ~= true then
					v1608 = 1
				end

				if v1608 > 0 then
					v1595(attribute3, math.min(v1608, 16))
				end
			end
		end
	end

	return t126
end
RackB = {
	note = "Idle",
	bolted = 0,
	slid = 0,
	bought = 0
}
RackB.cfg = function()
	return t21.cfg("Racks")
end

do
	RackB.list = function()
		local t127 = {}

		for _, v in ipairs(t57.mine()) do
			if v:GetAttribute("Kind") == "Rack" then
				table.insert(t127, v)
			end
		end

		return t127
	end
end

RackB.isNode = function(p320)
	local v1612 = t62.def(p320:GetAttribute("PartId"))
	local v1613 = RackB.cfg()
	local v1614 = v1612 ~= nil and v1612.Kind == "Case"

	if v1614 then
		v1614 = v1612.Form == (v1613 and v1613.NodeForm or "Server")
	end

	return v1614 and v1612.HandBuilt ~= nil
end
RackB.racked = function(p321)
	return type(p321:GetAttribute("Rail")) == "number"
end
RackB.nodesOn = function(p322)
	local v1615 = tostring(p322:GetAttribute("Uid"))
	local t128 = {}

	for _, v in ipairs(t57.mine()) do
		local attribute = v:GetAttribute("On")

		if RackB.racked(v) and (attribute == v1615 or attribute == p322.Name) then
			table.insert(t128, v)
		end
	end

	return t128
end
RackB.rails = function()
	local v1620 = RackB.cfg()

	return v13(v1620 and v1620.Rails and v1620.Rails.Count, 4)
end

do
	RackB.freeRail = function(p323)
		local t129 = {}

		for _, v in ipairs(RackB.nodesOn(p323)) do
			t129[v:GetAttribute("Rail")] = true
		end

		for i = 1, RackB.rails(p323) do
			if t129[i] then
				continue
			end

			return i
		end

		return nil
	end
end

do
	RackB.liquid = function(p324)
		local v1625 = t62.def(p324:GetAttribute("PartId"))

		return v1625 ~= nil and v1625.Liquid == true
	end
end

RackB.complete = function(p325)
	local v1626 = t62.machine(p325)

	if not v1626 then
		return false
	end

	local Machine = t21.core("Machine")

	if Machine and type(Machine.BootCheck) == "function" then
		local ok, result = pcall(Machine.BootCheck, v1626, {
			Power = true,
			Network = true,
			Coolant = true
		}, false)

		if ok and type(result) == "boolean" then
			return result
		end
	end

	local v1630 = t18.stats(v1626, t62.def(v1626.Case.Id))
	local kinds = v1630.kinds
	local v1632 = (kinds.Motherboard or 0) > 0

	if v1632 then
		v1632 = (kinds.Cpu or 0) > 0
	end

	if v1632 then
		v1632 = (kinds.Ram or 0) > 0
	end

	v1632 = v1632 and v1630.ram >= v1630.ramNeed

	if v1632 then
		v1632 = (kinds.Gpu or 0) > 0
	end

	if v1632 then
		v1632 = (kinds.Storage or 0) > 0
	end

	if v1632 then
		v1632 = (kinds.Psu or 0) >= 2
	end

	if v1632 then
		v1632 = (kinds.Fan or 0) > 0
	end

	return v1632
end
RackB.markers = function()
	local t130 = {}

	for _, v in ipairs({
		t23.desertLot(),
		t23.lot()
	}) do
		if v then
			for _, descendant in ipairs(v:GetDescendants()) do
				if descendant:IsA("BasePart") and type(descendant:GetAttribute("Bay")) == "string" and type(descendant:GetAttribute("Row")) == "string" then
					table.insert(t130, descendant)
				end
			end
		end

		if #t130 > 0 then
			break
		end
	end

	return t130
end
RackB.freeMarkers = function()
	local t131 = {}

	for _, v in ipairs(RackB.list()) do
		local attribute = v:GetAttribute("Bay")

		if type(attribute) == "string" and v:GetAttribute("Bolted") == true then
			t131[attribute] = true
		end
	end

	for _, v in ipairs(t36.json("StaffOrders")) do
		if type(v) == "table" and v.Bay then
			t131[v.Bay] = true
		end
	end

	for _, v in ipairs(spilled.CollectionService:GetTagged("Part")) do
		local attribute = v:GetAttribute("Bay")

		if type(attribute) == "string" and v:GetAttribute("Kind") == "Rack" and v:GetAttribute("Bolted") == true then
			t131[attribute] = true
		end
	end

	local t132 = {}

	for _, v in ipairs(RackB.markers()) do
		if not (t131[v:GetAttribute("Bay")] or v:GetAttribute("Live") == false) then
			table.insert(t132, v)
		end
	end

	return t132
end
RackB.bayCF = function(p326, p327, p328)
	local v1650 = RackB.cfg()
	local Rows = v1650 and v1650.Bays and v1650.Bays.Rows and v1650.Bays.Rows[p326:GetAttribute("Row")]
	local v1652 = Rows and v13(Rows.Face, 1) or 1
	local Tiers = v1650 and v1650.Bays and v1650.Bays.Tiers and v1650.Bays.Tiers[t23.tier()]
	local v1654 = tonumber(p326:GetAttribute("Back")) or Tiers and tonumber(Tiers.Back)

	if not v1654 then
		v1654 = v13(v1650 and v1650.Bays and v1650.Bays.Back, 0)
	end

	local v1655 = CFrame.new(p326.Position) * (p328 or p326.CFrame.Rotation) * CFrame.new(0, 0, -v1652 * v1654)
	local n35 = 0
	local v1657 = v1655 * CFrame.Angles(n35, math.rad(v1652 > 0 and 0 or 180), 0)
	local v1658 = t65.root(p327)
	local v1659 = v1658 and v1658.Size.Y * 0.5

	if not v1659 then
		v1659 = v13(v1650 and v1650.RackSize and v1650.RackSize[2], 6.4) * 0.5
	end

	return CFrame.new(v1657.Position.X, p326.Position.Y - p326.Size.Y * 0.5 + v1659, v1657.Position.Z) * v1657.Rotation
end
RackB.bolt = function(p329, p330)
	if p329:GetAttribute("Bolted") == true then
		return true
	end

	local v1660 = RackB.freeMarkers()

	if #v1660 == 0 then
		RackB.note = "No free rack bay in this building"

		return false
	end

	local v1661 = v19()

	if v1661 then
		table.sort(v1660, function(p331, p332)
			return (p331.Position - v1661.Position).Magnitude < (p332.Position - v1661.Position).Magnitude
		end)
	end

	local attribute = p329:GetAttribute("Uid")

	if not p330 or not t62.held(p329) then
		local v1663, v1664 = t62.take(p329)

		if not v1663 then
			RackB.note = "Couldn't pick up the rack: " .. tostring(v1664)

			return false
		end
	end

	local Rotation = v1660[1].CFrame.Rotation

	for i = 1, math.min(3, #v1660) do
		local v1667 = v1660[i]

		t24.to(v1667.Position + v1667.CFrame.LookVector * 5 + Vector3.new(0, 3, 0))
		task.wait(0.4)

		local v1668, v1669 = t62.send(p329, "PutDown", attribute, RackB.bayCF(v1667, p329, Rotation), nil)
		local now = os.clock()

		while v1668 and os.clock() - now < 2.5 and p329:GetAttribute("Bolted") ~= true do
			task.wait(0.1)
		end

		if p329:GetAttribute("Bolted") ~= true then
			if t62.held(p329) or t62.take(p329) then
				RackB.note = "Bay " .. tostring(v1667:GetAttribute("Bay")) .. ": " .. tostring(v1669)

				continue
			end

			break
		end

		local RackB_ = RackB

		RackB_.bolted += 1
		RackB.note = "Bolted a rack into bay " .. tostring(v1667:GetAttribute("Bay"))
		t62.mine[tostring(attribute)] = nil

		return true
	end

	if t62.held(p329) then
		t62.release(p329)
	end

	return false
end
RackB.boltAll = function(p333)
	local n36 = 0
	local v1673

	for _, v in ipairs(RackB.list()) do
		if (p333 or 2) <= n36 or not spilled.t5.alive then
			break
		end

		local attribute = v:GetAttribute("Uid")

		if not (v:GetAttribute("Bolted") == true or v:GetAttribute("State") ~= "Loose" or t62.skipped("bolt" .. tostring(attribute))) then
			local v1677 = t118.host(v)

			if not v1677 or not t118.isBox(v1677) then
				v1673 = v1673 or t24.save()

				if RackB.bolt(v) then
					n36 += 1
				else
					t62.skipFor("bolt" .. tostring(attribute), 90)
				end
			end
		end
	end

	if v1673 then
		t24.back(v1673)
	end

	return n36
end
RackB.rackNode = function(p334, p335)
	local v1678 = RackB.freeRail(p335)

	if not v1678 then
		return false, "Rack is full"
	end

	local attribute = p334:GetAttribute("Uid")
	local v1680, v1681 = t62.take(p334)

	if not v1680 then
		return false, v1681
	end

	t62.go(p335)
	task.wait(0.2)

	local v1682, v1683 = t62.send(p334, "Rack", attribute, p335:GetAttribute("Uid"), v1678)
	local now = os.clock()

	while v1682 and os.clock() - now < 2 and not RackB.racked(p334) do
		task.wait(0.1)
	end

	if not RackB.racked(p334) then
		t62.release(p334)

		return false, v1683
	end

	t62.mine[tostring(attribute)] = nil

	return true
end
RackB.rackAll = function(p336)
	local t133 = {}

	for _, v in ipairs(RackB.list()) do
		if v:GetAttribute("Bolted") == true and RackB.freeRail(v) then
			table.insert(t133, v)
		end
	end

	if #t133 == 0 then
		return 0
	end

	local n37 = 0
	local v1689

	for _, v in ipairs(t57.mine()) do
		if (p336 or 4) <= n37 or not spilled.t5.alive then
			break
		end

		local attribute = v:GetAttribute("Uid")

		if RackB.isNode(v) and not (RackB.racked(v) or v:GetAttribute("State") ~= "Loose") then
			if not t62.skipped("racknode" .. tostring(attribute)) and RackB.complete(v) then
				local v1693 = t118.host(v)

				if not v1693 or not t118.isBox(v1693) then
					local v1694

					for _, v2 in ipairs(t133) do
						if RackB.liquid(v) == RackB.liquid(v2) and RackB.freeRail(v2) then
							v1694 = v2

							break
						end
					end

					if v1694 then
						v1689 = v1689 or t24.save()

						local v1697, v1698 = RackB.rackNode(v, v1694)

						if v1697 then
							n37 += 1

							local RackB_ = RackB

							RackB_.slid += 1
							RackB.note = "Slid a node into a rack"
						else
							RackB.note = "Rack: " .. tostring(v1698)
							t62.skipFor("racknode" .. tostring(attribute), 90)
						end

						task.wait(0.3)
					end
				end
			end
		end
	end

	if v1689 then
		t24.back(v1689)
	end

	return n37
end
RackB.kind = function()
	local v1700 = t36.cfg()
	local v1701 = type(spilled.t6.rackHandKind) == "string" and spilled.t6.rackHandKind ~= ""

	v1701 = v1701 and t36.kindKey(spilled.t6.rackHandKind) or "Datacenter"

	return v1701, v1700 and v1700.Kinds and v1700.Kinds[v1701] or nil
end
RackB.builtId = function(p337)
	local Parts = p337 and p337.Parts or {}

	for k in pairs(Parts) do
		if type(k) == "string" and k:sub(-5) == "Built" then
			return k
		end
	end

	return nil
end
RackB.pendingOf = function(p338)
	local n38 = 0

	for _, v in pairs(t18.pending) do
		if os.clock() < v.until_ and v.id == p338 then
			n38 += 1
		end
	end

	return n38
end

do
	RackB.countOwned = function(p339)
		local n39 = 0

		for _, v in ipairs(t57.mine()) do
			if v:GetAttribute("PartId") ~= p339 or RackB.racked(v) then
				if v:GetAttribute("Contains") == p339 and v:GetAttribute("Flat") ~= true then
					n39 += math.max(1, v13(v:GetAttribute("Count"), 1))
				end
			else
				n39 += 1
			end
		end

		return n39
	end
end

RackB.buy = function()
	local _, v1711 = RackB.kind()

	if not v1711 then
		RackB.note = "Pick a rack type first"

		return 0
	end

	local Rack = v1711.Rack
	local Chassis = v1711.Chassis
	local v1714 = v13(v1711.Nodes, 4)
	local t134 = {}

	for _, v in ipairs(RackB.list()) do
		if v:GetAttribute("PartId") == Rack or t62.def(v:GetAttribute("PartId")) and t62.def(v:GetAttribute("PartId")).Like == Rack then
			table.insert(t134, v)
		end
	end

	local n40 = 0

	for _, v in ipairs(t134) do
		n40 += math.max(0, v1714 - #RackB.nodesOn(v))
	end

	local v1721 = RackB.countOwned(Rack) - #t134
	local v1722 = RackB.pendingOf(Rack)
	local v1723 = n40 + (math.max(0, v1721) + v1722) * v1714
	local n41 = 0
	local v1725 = math.max(1, v13(spilled.t6.rackHandMax, 1))

	if v1723 == 0 and #t134 + math.max(0, v1721) + v1722 < v1725 then
		if not t18.order(Rack, "rack", "rack to build by hand") then
			RackB.note = "Rack: " .. t18.note

			return n41
		end

		n41 += 1

		local RackB_ = RackB

		RackB_.bought += 1
		v1723 += v1714
	end

	local v1727 = v5("rackBuyBuilt") and RackB.builtId(v1711) or nil
	local v1728 = RackB.countOwned(Chassis) + RackB.pendingOf(Chassis)

	if v1727 then
		v1728 += RackB.countOwned(v1727) + RackB.pendingOf(v1727)
	end

	for i = 1, math.min(v1723 - v1728, 2) do
		local v1730 = false

		if v1727 and not t62.skipped("buyid" .. v1727) then
			v1730 = t18.order(v1727, "rack", "ready-built node")
		end

		if not (v1730 or t18.order(Chassis, "rack", "node to build")) then
			break
		end

		n41 += 1

		local RackB_ = RackB

		RackB_.bought += 1
		task.wait(0.6)
	end

	if n41 > 0 then
		RackB.note = "Ordered " .. n41 .. " rack part" .. (n41 == 1 and "" or "s")
	end

	return n41
end
RackB.step = function()
	if t62.busy or t16.busy then
		return
	end

	t62.busy = true
	pcall(function()
		if v5("autoUnpack") and not v12("unpack", 8) then
			t122.run(4)
		end

		if v5("autoRackBolt") and not v12("rackBolt", 10) then
			RackB.boltAll(2)
		end

		if v5("autoRackNodes") and not v12("rackNodes", 8) then
			RackB.rackAll(4)
		end

		if v5("rackHandBuy") and not v12("rackBuy", 25) then
			RackB.buy()
		end
	end)
	t62.busy = false
end

do
	RackB.text = function()
		local v1732 = RackB.list()
		local n42 = 0
		local n43 = 0
		local n44 = 0

		for _, v in ipairs(v1732) do
			if v:GetAttribute("Bolted") == true then
				n42 += 1
				n43 += #RackB.nodesOn(v)
				n44 += RackB.rails(v)
			end
		end

		local n45 = 0
		local n46 = 0

		for _, v in ipairs(t57.mine()) do
			if RackB.isNode(v) and not RackB.racked(v) then
				n45 += 1

				if RackB.complete(v) then
					n46 += 1
				end
			end
		end

		return table.concat({
			"Racks: " .. #v1732 .. "   Bolted In A Bay: " .. n42 .. "   Free Bays: " .. #RackB.freeMarkers(),
			"Nodes In Racks: " .. n43 .. " / " .. n44 .. "   Nodes Waiting: " .. n45 .. " (" .. n46 .. " finished)",
			"Unpacked From Boxes: " .. t122.done .. "   Nodes Slid In: " .. RackB.slid .. "   Rack Parts Ordered: " .. RackB.bought,
			"Now: " .. RackB.note
		}, "\n")
	end
end

t62.machinePorts = function(p340)
	local t135 = {}
	local v1743 = p340:GetAttribute("Kind") == "Rack"

	if v1743 and p340:GetAttribute("Bolted") ~= true then
		return t135
	end

	for _, v in ipairs(t62.portsOf(p340)) do
		local v1746 = v.Name:sub(6)
		local attribute = v:GetAttribute("PortRole") or "Sink"

		if v:GetAttribute("Plugged") == nil and attribute ~= "Source" then
			local attribute2 = v:GetAttribute("PortType")

			if not v1743 then
				local v1749 = attribute2 or v1746

				if v1749 == "Power" or v1749 == "Net" then
					table.insert(t135, {
						att = v,
						name = v1746,
						kind = v1749,
						role = attribute
					})
				end
			elseif v1746 == "PduIn" then
				table.insert(t135, {
					att = v,
					name = v1746,
					kind = type(attribute2) == "string" and attribute2 or "Power208",
					role = attribute
				})
			elseif v1746 == "Up1" then
				table.insert(t135, {
					att = v,
					name = v1746,
					kind = type(attribute2) == "string" and attribute2 or "Net",
					role = attribute
				})
			end
		end
	end

	return t135
end
t62.hosts = function(p341)
	local t136 = {}

	for _, case in ipairs(p341.cases) do
		if case:GetAttribute("State") == "Loose" then
			table.insert(t136, case)
		end
	end

	for _, v in ipairs(RackB.list()) do
		if v:GetAttribute("Bolted") == true then
			table.insert(t136, v)
		end
	end

	return t136
end

do
	t62.wire = function(p342)
		local v1755 = t62.scan()
		local v1756
		local n47 = 0
		local v1758
		local t137 = {}
		local v1760, v1761, v1762 = ipairs(t62.hosts(v1755))
		local v1763 = geniter(v1760, v1761, v1762)

		while true do
			local v1764 = table.pack(v1763())

			if not v1764[1] then
				break
			end

			local v1765 = v1764[3]

			if p342 <= n47 or not spilled.t5.alive or spilled.t6.paused then
				break
			end

			local attribute = v1765:GetAttribute("Uid")

			if not t62.skipped("wire" .. tostring(attribute)) then
				for _, v in ipairs(t62.machinePorts(v1765)) do
					if p342 <= n47 then
						break
					end

					v1756 = v1756 or t24.save()

					local v1769, v1770 = t62.wireOne(v1765, v, v1755)

					if v1769 then
						n47 += 1

						local stats = spilled.t5.stats

						stats.plugged += 1
						task.wait(0.3)
						v1755 = t62.scan()
					else
						if v1770 then
							v1758 = v1770
						else
							t137[v.kind] = true
						end

						t62.skipFor("wire" .. tostring(attribute), 45)
					end
				end
			end
		end

		if v1756 then
			t24.back(v1756)
		end

		if n47 > 0 then
			t62.note = "Plugged in " .. n47 .. " cable" .. (n47 == 1 and "" or "s")
		elseif v1758 then
			t62.note = "Cables: " .. tostring(v1758)
		elseif next(t137) then
			local t138 = {}
			local v1773, v1774, v1775 = pairs(t137)

			for k in v1773, v1774, v1775 do
				table.insert(t138, k == "Net" and "network" or k == "Power" and "power" or k == "Power208" and "rack power cord" or k:lower())
			end

			table.sort(t138)
			t62.note = "Need a free " .. table.concat(t138, " and ") .. " lead near a free socket"
		end

		return n47
	end
end

t18.LEADS = {
	Power = {
		"PowerLead",
		"PowerLeadLong"
	},
	Net = {
		"NetLead",
		"NetLeadLong"
	},
	Power208 = { "RackCord" }
}
t18.PATCH = {
	Power = {
		"PatchPower",
		"PowerLead",
		"PowerLeadLong"
	},
	Net = {
		"PatchNet",
		"NetLead",
		"NetLeadLong"
	}
}
t18.leads = function(p343)
	local v1777 = t62.scan()
	local n48 = 0
	local Cables = t21.cfg("Cables")

	for _, v in ipairs(t62.hosts(v1777)) do
		if p343 <= n48 then
			break
		end

		local attribute = v:GetAttribute("Uid")

		for _, v2 in ipairs(t62.machinePorts(v)) do
			if p343 <= n48 then
				break
			end

			local v1785 = t62.sources(v2.kind)
			local WorldPosition = v2.att.WorldPosition
			local huge = math.huge
			local v1788
			local v1789, v1790, v1791 = ipairs(v1785)

			for _, v3 in v1789, v1790, v1791 do
				local Magnitude = (v3.att.WorldPosition - WorldPosition).Magnitude

				if Magnitude < huge then
					huge = Magnitude
					v1788 = v3
				end
			end

			local v1795 = t18.LEADS[v2.kind] or {}

			if v1788 then
				if v1788.host:GetAttribute("Kind") == "Rack" and t18.PATCH[v2.kind] then
					v1795 = t18.PATCH[v2.kind]
				end
			end

			local v1796 = false
			local v1797, v1798, v1799 = ipairs(v1777.plugs)
			local v1800 = geniter(v1797, v1798, v1799)

			while true do
				local v1801 = table.pack(v1800())

				if v1801[1] then
					local v1802 = v1801[3]

					if v1802:GetAttribute("PortType") == v2.kind and t62.free(v1802) and t62.fitsRole(v1802, v2.role) and not t62.fixed(v1802) then
						v1796 = true

						break
					end
				else
					break
				end
			end

			local v1803, v1804, v1805 = ipairs(v1777.leadBoxes)

			for _, v3 in v1803, v1804, v1805 do
				local v1808 = t62.cableDef(v3:GetAttribute("Contains"))

				if v1808 and v1808.Type == v2.kind then
					v1796 = true
				end
			end

			local v1809, v1810, v1811 = pairs(t18.pending)

			for _, v3 in v1809, v1810, v1811 do
				if os.clock() < v3.until_ and table.find(v1795, v3.id) then
					v1796 = true
				end
			end

			if not v1796 and v1788 then
				local v1814, v1815, v1816 = ipairs(v1795)
				local v1817 = geniter(v1814, v1815, v1816)

				while true do
					local v1818 = table.pack(v1817())

					if not v1818[1] then
						break
					end

					local v1819 = v1818[3]
					local Cables2 = Cables and Cables.Cables and Cables.Cables[v1819]
					local v1821 = t18.price(v1819)

					if Cables2 and huge <= v13(Cables2.Length, 12) - 0.8 and v13(v1821, 0) <= t18.budget() and not t62.skipped("buyid" .. v1819) then
						local order = t18.order
						local v1823 = v1819
						local v1824 = attribute
						local v1825 = v2.kind == "Net" and "network"

						if order(v1823, v1824, "for an empty " .. (v1825 or v2.kind == "Power208" and "rack power" or "power") .. " socket") then
							n48 += 1
						end

						break
					end
				end
			end
		end
	end

	return n48
end

do
	t116.tick = function()
		t116.tickBase()

		if v5("autoUnpack") or v5("autoRackBolt") or v5("autoRackNodes") or v5("rackHandBuy") then
			pcall(RackB.step)
		end

		if v5("seasonClaim") or v5("seasonCrates") or v5("seasonBuyGoods") then
			pcall(Season.step)
		end
	end
end

t116.anyOn = function()
	return t116.anyOnBase() or v5("autoUnpack") or v5("autoRackBolt") or v5("autoRackNodes") or v5("rackHandBuy") or v5("seasonClaim") or v5("seasonCrates") or v5("seasonBuyGoods")
end

do
	t85.run = function(p344)
		local u1826 = t85.runBase(p344)

		if not (t62.busy or t16.busy) then
			t62.busy = true
			pcall(function()
				local v1827 = t122.run(4)
				local v1828 = RackB.boltAll(2)
				local v1829 = RackB.rackAll(4)

				if v1827 + v1828 + v1829 > 0 then
					local t139 = {}

					if v1827 > 0 then
						table.insert(t139, "unpacked " .. v1827)
					end

					if v1828 > 0 then
						table.insert(t139, "bolted " .. v1828 .. " rack" .. (v1828 == 1 and "" or "s"))
					end

					if v1829 > 0 then
						table.insert(t139, "racked " .. v1829 .. " node" .. (v1829 == 1 and "" or "s"))
					end

					t85.note ..= ", " .. table.concat(t139, ", ")
					u1826 += v1827 + v1828 + v1829
				end
			end)
			t62.busy = false
		end

		return u1826
	end
end

Season = {
	note = "Waiting",
	claims = 0,
	crates = 0,
	goods = 0
}
Season.live = function()
	if workspace:GetAttribute("SeasonOn") ~= true then
		return false, "No season running right now"
	end

	if spilled.LocalPlayer:GetAttribute("SeasonUnlocked") == false then
		return false, "Season pass is locked for this lot"
	end

	return true
end
Season.ask = function(...)
	local v1831, v1832 = Season.live()

	if not v1831 then
		Season.note = v1832

		return false, v1832
	end

	local SeasonIntent = t20.invoke("SeasonIntent", 10, ...)

	if t20.ok(SeasonIntent) then
		return true
	end

	return false, t20.why(SeasonIntent)
end
Season.claimAll = function()
	local ClaimAll, v1835 = Season.ask("ClaimAll")

	if ClaimAll then
		local Season_ = Season

		Season_.claims += 1
		Season.note = "Claimed all ready season rewards"
	else
		Season.note = v1835 or "Nothing ready to claim"
	end

	return ClaimAll, v1835
end
Season.crate = function()
	local Buy, v1838 = Season.ask("Buy", "Crate", 1)

	if Buy then
		local Season_ = Season

		Season_.crates += 1
		Season.note = "Opened a Frost crate"
	else
		Season.note = v1838 or "Not enough season points"
	end

	return Buy, v1838
end
Season.NAMES = {
	Cards = "GPU Cards",
	Frost = "Frost Machine Part",
	Fan = "Fan",
	Leads = "Cables",
	Cash5 = "5 Minutes Of Cash",
	Lights = "Lights",
	Strip = "Light Strips",
	Sled = "Sled Cart",
	Yard = "Winter Yard Set",
	Blizzard = "Blizzard Box Fan"
}
Season.goodsList = function()
	local t140 = {}
	local t141 = {}
	local Season_ = t21.cfg and t21.cfg("Season")
	local Market = type(Season_) == "table" and type(Season_.Market) == "table" and Season_.Market or {}

	for _, v in ipairs(Market) do
		if type(v) == "table" and v.Id and (v.Kind == "Items" or v.Kind == "Cash") then
			local v1846 = (Season.NAMES[v.Id] or tostring(v.Id)) .. " (" .. tostring(v.Price or "?") .. ")"

			table.insert(t140, v1846)
			t141[v1846] = v.Id
		end
	end

	if #t140 == 0 then
		for k, name in pairs(Season.NAMES) do
			table.insert(t140, name)
			t141[name] = k
		end

		table.sort(t140)
	end

	return t140, t141
end
Season.buyGoods = function()
	local n49 = 0
	local seasonGoods = spilled.t6.seasonGoods

	if type(seasonGoods) ~= "table" then
		return 0
	end

	local _, v1852 = Season.goodsList()

	for k in pairs(seasonGoods) do
		local v1854 = v1852[k]

		if v1854 then
			if Season.ask("Buy", v1854) then
				n49 += 1

				local Season_ = Season

				Season_.goods += 1
			end

			task.wait(0.6)
		end
	end

	if n49 > 0 then
		Season.note = "Bought " .. n49 .. " season item" .. (n49 == 1 and "" or "s")
	end

	return n49
end
Season.step = function()
	if v5("seasonClaim") and not v12("seasonClaim", 45) then
		if not v12("seasonOpen", 600) then
			Season.ask("Open", nil)
		end

		Season.claimAll()
	end

	if v5("seasonCrates") and not (v12("seasonCrate", 8) or Season.crate()) then
		spilled.t5.tried.seasonCrate = os.clock() + 60
	end

	if v5("seasonBuyGoods") and not v12("seasonGoods", 120) then
		Season.buyGoods()
	end
end
Season.text = function()
	local v1856, v1857 = Season.live()
	local s4 = ""
	local Season_ = t21.cfg and t21.cfg("Season")

	if type(Season_) == "table" and tonumber(Season_.Ends) then
		local v1860 = math.max(0, Season_.Ends - workspace:GetServerTimeNow())

		s4 = "\nEnds In: " .. math.floor(v1860 / 86400) .. "d " .. math.floor(v1860 % 86400 / 3600) .. "h"
	end

	return "Season: " .. (v1856 and "Running" or v1857) .. s4 .. "\nNow: " .. Season.note .. "\nClaims: " .. Season.claims .. "   Crates: " .. Season.crates .. "   Items: " .. Season.goods
end

local v1861, v1862, v1863, v1864

do
	local function v1865(p345)
		local t142 = {}

		if type(p345) == "table" then
			for k, v in pairs(p345) do
				if type(k) == "number" then
					t142[tostring(v)] = true
				elseif v then
					t142[tostring(k)] = true
				end
			end
		elseif type(p345) == "string" and p345 ~= "" then
			t142[p345] = true
		end

		return t142
	end
	local function v1869()
		if not spilled.t5.alive then
			return
		end

		spilled.t5.alive = false
		table.clear(t2)
		pcall(t50.apply, false)
		pcall(t3.apply, false)

		if spilled.t5.fpsSet then
			v69(0)
		end

		pcall(function()
			spilled.RunService:Set3dRenderingEnabled(true)
		end)

		for _, v in ipairs(t1) do
			pcall(function()
				v:Disconnect()
			end)
		end

		table.clear(t1)
		spilled.v26.NEOX_BAI_Unload = nil
	end

	local v1872, v1873, v1874, v1875, v1876, v1877, v1878, v1879, v1880, v1881
	local v1882, v1883

	do
		v1861 = spilled.v34:CreateWindow({
			Title = "NEOX HUB",
			Subtitle = "Build an AI",
			Keybind = "RightControl",
			Size = UDim2.fromOffset(720, 480),
			ResetOnUnload = true,
			ErrorNotifications = false,
			Loading = {
				Title = "NEOX HUB",
				Text = "Loading Build an AI"
			},
			ConfigurationSaving = {
				Enabled = true,
				FolderName = "NEOX HUB",
				FileName = "BuildAnAI",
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
						Title = "Season Pass, Racks And Big Fixes",
						Tag = "Dec 19, 2026",
						Changes = {
							"Added Season Pass section (Frost season)",
							"Added Auto Claim Season Rewards",
							"Added Auto Open Frost Crates With Season Points",
							"Added Auto Buy Picked Season Shop Items",
							"Added Server Racks (Build By Hand) section",
							"Added Auto Bolt Racks Into Free Rack Bays",
							"Added Auto Slide Finished Nodes Into Racks",
							"Added Auto Buy A Rack And Nodes To Build",
							"Added Rack To Build picker and Racks To Build slider",
							"Added Buy Ready-Built Nodes Once Unlocked",
							"Added Auto Take Machines And Racks Out Of Their Boxes",
							"Added rack power and network leads to Auto Plug In",
							"Fixed auto buy getting stuck and not buying needed parts",
							"Fixed sold parts not getting bought again",
							"Fixed boxes getting flattened before being emptied",
							"Fixed items under other items in a pile getting stuck",
							"Fixed big crates and pallets never being opened",
							"Fixed Corbel N4 nodes not being built or racked",
							"Updated everything for the latest game update"
						}
					} }
				} }
			}
		})
		spilled.v26.NEOX_BAI_Unload = function()
			v1869()
			pcall(function()
				spilled.v34:Destroy()
			end)
		end
		pcall(function()
			spilled.v34:OnUnload(v1869)
		end)

		do
			do
				do
					pcall(function()
						v1861:HeaderButton({
							Icon = "discord",
							Tooltip = "Copy Discord invite",
							Callback = function()
								spilled.v34:Copy("https://discord.gg/uC5e2NWFQX")
							end
						})
					end)
				end

				do
					do
						v1862 = function(p346, p347)
							task.spawn(function()
								local ok, result = pcall(p347)

								if not ok then
									v11("NEOX HUB", p346 .. " failed to load: " .. tostring(result), "Error")
								end
							end)
						end
					end
				end

				do
					do
						v1872 = function(p348, p349)
							task.spawn(function()
								local ok, result = pcall(p349)

								if not ok then
									v11("NEOX HUB", p348 .. " section failed: " .. tostring(result), "Error")
								end
							end)
						end
					end
				end

				v1863 = function(p350)
					if type(p350) == "table" then
						return p350[1]
					end

					return p350
				end

				do
					v1873 = function(p351, p352, p353, p354)
						local v1888 = v11
						local v1889 = p351
						local v1890 = p352 and (p354 or "Done.")

						if not v1890 then
							v1890 = tostring(p353 or "Something went wrong.")
						end

						v1888(v1889, v1890, p352 and "Success" or "Warning")
					end
				end
			end

			v1864 = function()
				for _, v in ipairs(t10) do
					if type(v) == "table" and v.Value == true and type(v.Set) == "function" then
						pcall(v.Set, v, false)
					end
				end

				v10("Farm")
			end
			v1874 = function(p355)
				local function v1893(p356)
					spilled.t6[p355] = p356
					t116.loop()
				end

				return v1893
			end

			do
				v1875 = function(p357, p358, p359, p360, p361)
					local _

					return p357:Dropdown({
						Title = p358,
						Values = p359,
						Multi = true,
						AllowNone = true,
						Flag = p360,
						Callback = function(p362)
							spilled.t6[p361] = v1865(p362)
						end
					})
				end
			end
		end

		local function v1896(p363, p364, p365, p366, p367)
			local _

			return p363:Dropdown({
				Title = p364,
				Values = p365,
				AllowNone = true,
				Flag = p366,
				Callback = function(p368)
					spilled.t6[p367] = v1863(p368)
				end
			})
		end

		do
			do
				v1876 = function(p369, p370, p371, p372, p373)
					local v1900 = p369
					local Input = p369.Input
					local t143 = {
						Title = p370,
						Placeholder = p373 or "0",
						Numeric = true,
						Flag = p371,
						Callback = function(p374)
							spilled.t6[p372] = math.max(0, math.floor(v13(p374, 0)))
						end
					}

					return Input(v1900, t143)
				end
			end
		end

		v1877 = function(p375)
			p375:Section("Training Status")
			v1872("Training Status", function()
				v70(v115(p375, "Training", "Checking..."), t26.text, 0.5)
			end)
			p375:Section("Auto Train")
			v1872("Auto Train", function()
				t12.autoTrain = v103(p375, "Auto Start Training Runs", "AutoTrain", v1874("autoTrain"))
				v103(p375, "Auto Resume Paused Runs", "AutoResume", v1874("autoResume"))
				v103(p375, "Only Train When Demand Is Full (No Lost Income)", "TrainWhenFull", v1874("trainWhenFull"))
				v112(p375, "Start Training Now", function()
					local v1903, v1904 = t26.start()

					v1873("Training", v1903, v1904, t26.note)
				end)
				v112(p375, "Pause Or Resume My Run", function()
					local v1905 = t26.save()
					local Run = v1905 and v1905.Run

					if not Run or not Run.Active then
						v1873("Training", false, "No run is going.")

						return
					end

					local v1907, v1908 = t26.setPaused(not Run.Paused)

					v1873("Training", v1907, v1908, Run.Paused and "Run resumed." or "Run paused.")
				end)
			end)
			p375:Section("Glitches And Power")
			v1872("Glitches And Power", function()
				v70(v115(p375, "Power", "Checking..."), function()
					local Glitch = v17("Glitch")
					local v1910 = type(Glitch) == "string" and Glitch ~= "" and Glitch:gsub("(%l)(%u)", "%1 %2")

					return "Glitch Now: " .. (v1910 or "None") .. "\nFixer: " .. t16.note .. "\nBreakers: " .. t28.note .. "\nGlitches Fixed: " .. spilled.t5.stats.glitches .. "   Power Blips Fixed: " .. spilled.t5.stats.blips .. "   Breakers Reset: " .. spilled.t5.stats.breakers
				end, 1)
				t12.autoBlip = v103(p375, "Auto Fix Power Blips (A Grade)", "AutoBlip", v1874("autoBlip"))
				t12.autoBreakers = v103(p375, "Auto Reset Tripped Breakers", "AutoBreakers", function(p376)
					spilled.t6.autoBreakers = p376
					t28.hook()
				end)
				t12.autoCordFix = v103(p375, "Auto Plug Loose Cords Back In (A Grade)", "AutoCordFix", v1874("autoCordFix"))
				t12.autoHotRoom = v103(p375, "Auto Fix Hot Room Alerts (Opens The Door)", "AutoHotRoom", v1874("autoHotRoom"))
				v103(p375, "Loose Cord Alerts", "CordAlert", v1874("cordAlert"))
				v103(p375, "Auto Teleport To Loose Cords", "CordTeleport", v1874("cordTeleport"))
				v112(p375, "Teleport To The Loose Cord", function()
					local v1911, v1912 = t26.goToCord()

					if not v1911 then
						v1873("Loose Cord", false, v1912)
					end
				end)
				v112(p375, "Plug The Loose Cord Back In Now", function()
					local v1913, v1914 = t16.cord()

					v1873("Loose Cord", v1913, v1914, "Cord plugged back in!")
				end)
				v112(p375, "Fix The Power Blip Now", function()
					v1873("Power", t26.fixBlip(), "No power blip right now.", "Breaker reset!")
				end)
			end)
		end

		do
			do
				v1878 = function(p377)
					p377:Section("Machines And Boxes")
					v1872("Machines And Boxes", function()
						v70(v115(p377, "Workshop", "Checking..."), t57.text, 1)
					end)
					p377:Section("Build Status")
					v1872("Build Status", function()
						v70(v115(p377, "Assembly", "Checking..."), t62.text, 2)
					end)
					p377:Section("Build Everything")
					v1872("Build Everything", function()
						v70(v115(p377, "Builder", "Checking..."), function()
							return "Build Passes This Session: " .. spilled.t5.stats.builds .. "\nNow: " .. t85.note
						end, 1)
						t12.autoBuildAll = v103(p377, "Auto Build Everything (Open, Fit, Plug In, Switch On)", "AutoBuildAll", v1874("autoBuildAll"))
						v112(p377, "Build Everything Now", function()
							if t62.busy then
								v1873("Build", false, "Already building, one moment.")

								return
							end

							task.spawn(function()
								v1873("Build", t85.run(40) > 0, t85.note, t85.note)
							end)
						end)
					end)
					p377:Section("My Machines")
					v1872("My Machines", function()
						v70(v115(p377, "Machines", "Checking..."), t65.machines, 2)
						v112(p377, "Put Down Whatever I'm Carrying", function()
							local v1915 = t65.held()

							if #v1915 == 0 then
								v1873("Carry", false, "You aren't carrying anything.")

								return
							end

							local n50 = 0

							for _, v in ipairs(v1915) do
								if t65.put(v) then
									n50 += 1
								end
							end

							v1873("Carry", n50 > 0, t65.note, "Put it down.")
						end)
					end)
					p377:Section("Build")
					v1872("Build", function()
						t12.autoAssemble = v103(p377, "Auto Build Machines (Fit All Parts)", "AutoAssemble", v1874("autoAssemble"))
						t12.autoCables = v103(p377, "Auto Plug In Power, Network And Rack Leads", "AutoCables", v1874("autoCables"))
						v112(p377, "Fit All Loose Parts Now", function()
							if t62.busy then
								v1873("Build", false, "Already building, one moment.")

								return
							end

							task.spawn(function()
								t62.busy = true
								t57.batch(t57.toOpen, "OpenBox", 20, "opened", "Opened")

								local ok, result = pcall(t62.assemble, 40)

								t62.busy = false

								local v1921 = ok and result or 0

								v1873("Build", v1921 > 0, t62.note, "Fitted " .. v1921 .. " part" .. (v1921 == 1 and "" or "s") .. ".")
							end)
						end)
						v112(p377, "Plug In All Leads Now", function()
							if t62.busy then
								v1873("Cables", false, "Already building, one moment.")

								return
							end

							task.spawn(function()
								t62.busy = true

								local ok, result = pcall(t62.wire, 20)

								t62.busy = false

								local v1924 = ok and result or 0

								v1873("Cables", v1924 > 0, t62.note, "Plugged in " .. v1924 .. " lead" .. (v1924 == 1 and "" or "s") .. ".")
							end)
						end)
					end)
					p377:Section("Server Racks (Build By Hand)")
					v1872("Server Racks", function()
						v70(v115(p377, "Racks", "Checking..."), RackB.text, 2)
						t12.autoRackBolt = v103(p377, "Auto Bolt Racks Into Free Rack Bays", "AutoRackBolt", v1874("autoRackBolt"))
						t12.autoRackNodes = v103(p377, "Auto Slide Finished Nodes Into Racks", "AutoRackNodes", v1874("autoRackNodes"))
						t12.rackHandBuy = v103(p377, "Auto Buy A Rack And Nodes To Build", "RackHandBuy", v1874("rackHandBuy"))
						v1896(p377, "Rack To Build (Empty = Corbel N4 Rack)", t36.kinds(), "RackHandKind", "rackHandKind")
						v103(p377, "Buy Ready-Built Nodes Once Unlocked", "RackBuyBuilt", v100("rackBuyBuilt"))
						v108(p377, "Racks To Build By Hand", "RackHandMax", 1, 10, 1, 1, v100("rackHandMax"))
						v112(p377, "Bolt My Racks Into Bays Now", function()
							if t62.busy then
								v1873("Racks", false, "Already busy, one moment.")

								return
							end

							task.spawn(function()
								t62.busy = true

								local ok, result = pcall(RackB.boltAll, 4)

								t62.busy = false

								local v1927 = ok and result or 0

								v1873("Racks", v1927 > 0, RackB.note, "Bolted " .. v1927 .. " rack" .. (v1927 == 1 and "" or "s") .. ".")
							end)
						end)
						v112(p377, "Slide Finished Nodes In Now", function()
							if t62.busy then
								v1873("Racks", false, "Already busy, one moment.")

								return
							end

							task.spawn(function()
								t62.busy = true

								local ok, result = pcall(RackB.rackAll, 8)

								t62.busy = false

								local v1930 = ok and result or 0

								v1873("Racks", v1930 > 0, RackB.note == "Idle" and "No finished nodes or no rack with a free rail." or RackB.note, "Slid " .. v1930 .. " node" .. (v1930 == 1 and "" or "s") .. " in.")
							end)
						end)
					end)
					p377:Section("Machines")
					v1872("Machines", function()
						t12.autoMachines = v103(p377, "Auto Switch On Idle Machines", "AutoMachines", v1874("autoMachines"))
						v112(p377, "Switch On All Idle Machines Now", function()
							local v1931 = t57.powerOn(30)

							v1873("Machines", v1931 > 0, "No switched off machines found.", "Switched on " .. v1931 .. " machine" .. (v1931 == 1 and "" or "s") .. ".")
						end)
					end)
					p377:Section("Cooling")
					v1872("Cooling", function()
						v70(v115(p377, "Heat", "Checking..."), t81.text, 1)
						t12.autoCool = v103(p377, "Auto Open Doors When The Room Gets Hot", "AutoCool", v1874("autoCool"))
						v108(p377, "Open Doors When Hotter Than (C)", "CoolAt", 25, 44, 32, 1, v100("coolAt"))
						v112(p377, "Open Cooling Doors Now", function()
							local v1932 = t81.doors()

							if #v1932 == 0 then
								v1873("Cooling", false, "This place has no door that cools it. Buy a fan or an AC.")

								return
							end

							local n51 = 0

							for _, v in ipairs(v1932) do
								if v:GetAttribute("Open") ~= true and t81.open(v) then
									n51 += 1
								end
							end

							v1873("Cooling", n51 > 0, "Your cooling doors are already open.", "Opened " .. n51 .. " door" .. (n51 == 1 and "" or "s") .. ".")
						end)
					end)
					p377:Section("Deliveries")
					v1872("Deliveries", function()
						t12.autoOpenBoxes = v103(p377, "Auto Open Delivered Boxes", "AutoOpenBoxes", v1874("autoOpenBoxes"))
						t12.autoUnpack = v103(p377, "Auto Take Machines And Racks Out Of Their Boxes", "AutoUnpack", v1874("autoUnpack"))
						t12.autoFlatten = v103(p377, "Auto Flatten Empty Boxes", "AutoFlatten", v1874("autoFlatten"))
						t12.autoSendOff = v103(p377, "Auto Send Off Empty Containers (Warehouse Dock)", "AutoSendOff", v1874("autoSendOff"))
						t12.autoRecycle = v103(p377, "Auto Recycle Flat Boxes", "AutoRecycle", v1874("autoRecycle"))
						v112(p377, "Open All Boxes Now", function()
							local v1936 = t57.batch(t57.toOpen, "OpenBox", 40, "opened", "Opened")

							v1873("Boxes", v1936 > 0, "No unopened boxes found.", "Opened " .. v1936 .. " box" .. (v1936 == 1 and "" or "es") .. ".")
						end)
						v112(p377, "Take Everything Out Of Boxes Now", function()
							if t62.busy then
								v1873("Boxes", false, "Already busy, one moment.")

								return
							end

							task.spawn(function()
								t62.busy = true
								t57.batch(t57.toOpen, "OpenBox", 20, "opened", "Opened")

								local ok, result = pcall(t122.run, 12)

								t62.busy = false

								local v1939 = ok and result or 0

								v1873("Boxes", v1939 > 0, t122.note, "Took " .. v1939 .. " item" .. (v1939 == 1 and "" or "s") .. " out of their boxes.")
							end)
						end)
						v112(p377, "Flatten All Empty Boxes Now", function()
							local v1940 = t57.batch(t57.toFlatten, "Flatten", 40, "flattened", "Flattened")

							v1873("Boxes", v1940 > 0, "No empty boxes found.", "Flattened " .. v1940 .. " box" .. (v1940 == 1 and "" or "es") .. ".")
						end)
						v112(p377, "Recycle All Flat Boxes Now", function()
							local v1941 = t72.run(40)

							v1873("Recycle", v1941 > 0, t72.note, "Recycled " .. v1941 .. " flat box" .. (v1941 == 1 and "" or "es") .. ".")
						end)
					end)
				end
			end
		end

		v1879 = function(p378)
			p378:Section("Shop Status")
			v1872("Shop Status", function()
				v70(v115(p378, "Wallet", "Checking..."), function()
					return "Cash: $" .. v15(t23.cash() or 0) .. "   Spendable: $" .. v15(t23.spend() or 0) .. "\nMax Per Order Here: " .. t97.maxQty() .. "\nBought This Session: " .. spilled.t5.stats.bought .. " for $" .. v15(spilled.t5.stats.spent) .. "\nNow: " .. t97.note
				end, 1)
			end)
			p378:Section("Buy Anything")
			v1872("Buy Anything", function()
				local u1942
				local n52 = 1

				v70(v115(p378, "Selected Item", "Pick a category, then an item."), function()
					return u1942 and t97.stats(u1942) or "Pick a category, then an item."
				end, 2)

				local v1944
				local v1945 = p378:Dropdown({
					Title = "Category",
					Values = t97.groupList(),
					Callback = function(p379)
						local v1946 = t97.itemList(v1863(p379))

						u1942 = nil

						if v1944 then
							pcall(function()
								v1944:Refresh(v1946, false)
							end)
						end
					end
				})

				v1944 = p378:Dropdown({
					Title = "Item",
					Values = {},
					Callback = function(p380)
						u1942 = t97.labels[v1863(p380)]
						spilled.t6.shopAutoId = u1942
					end
				})
				v108(p378, "How Many To Buy", "ShopQty", 1, 50, 1, 1, function(p381)
					n52 = v13(type(p381) == "table" and p381[1] or p381, 1)
				end)
				v112(p378, "Buy Selected Item", function()
					local v1947, v1948 = t97.buy(u1942, n52)

					v1873("Shop", v1947, v1948, t97.note)
				end)
				v112(p378, "Refresh Shop Lists", function()
					pcall(function()
						v1945:Refresh(t97.groupList(), false)
						v1944:Refresh({}, false)
					end)
					u1942 = nil
					v1873("Shop", true, nil, "Shop lists updated.")
				end)
				t12.shopAuto = v103(p378, "Auto Buy The Selected Item When I Can Afford It", "ShopAuto", v1874("shopAuto"))
				v108(p378, "Stop When I Own This Many", "ShopAutoMax", 1, 50, 1, 1, v100("shopAutoMax"))
			end)
			p378:Section("Quick Buy")
			v1872("Quick Buy", function()
				v112(p378, "Buy The Best Graphics Card I Can Afford", function()
					local v1949 = t97.bestCard()

					if not v1949 then
						v1873("Shop", false, "You can't afford any graphics card right now.")

						return
					end

					local v1950, v1951 = t97.buy(v1949.Id, 1)

					v1873("Shop", v1950, v1951, t97.note)
				end)
				v112(p378, "Buy A Power Lead", function()
					local PowerLead, v1953 = t97.buy("PowerLead", 1)

					v1873("Shop", PowerLead, v1953, t97.note)
				end)
				v112(p378, "Buy A Network Lead", function()
					local NetLead, v1955 = t97.buy("NetLead", 1)

					v1873("Shop", NetLead, v1955, t97.note)
				end)
				v112(p378, "Buy A Box Fan", function()
					local BoxFan, v1957 = t97.buy("BoxFan", 1)

					v1873("Shop", BoxFan, v1957, t97.note)
				end)
			end)
			p378:Section("Auto Buying")
			v1872("Auto Buying", function()
				v70(v115(p378, "Shop", "Checking..."), t18.text, 2)
				t12.autoBuyParts = v103(p378, "Auto Buy Missing Parts (Machines That Can't Start)", "AutoBuyParts", v1874("autoBuyParts"))
				t12.autoBuyCards = v103(p378, "Auto Buy Best Graphics Cards For Free Slots", "AutoBuyCards", v1874("autoBuyCards"))
				t12.autoBuyLeads = v103(p378, "Auto Buy Leads For Empty Sockets", "AutoBuyLeads", v1874("autoBuyLeads"))
				v108(p378, "Spend Up To This % Of Cash Per Buy", "BuyShare", 1, 100, 50, 1, v100("buyShare"))
				v70(v115(p378, "Card Upgrades", "Checking..."), function()
					return "Cards Upgraded This Session: " .. spilled.t5.stats.gpuUps .. "\nNow: " .. t17.note
				end, 2)
				t12.autoUpgradeGpu = v103(p378, "Auto Upgrade Weak Graphics Cards To Faster Ones", "AutoUpgradeGpu", v1874("autoUpgradeGpu"))
				v108(p378, "Only Upgrade When The New Card Is This % Faster", "UpgradeGain", 10, 300, 25, 5, v100("upgradeGain"))
				v112(p378, "Upgrade A Graphics Card Now", function()
					v1873("Upgrade", t17.step() > 0, t17.note, t17.note)
				end)
				v112(p378, "Buy Missing Parts Now", function()
					local v1958 = t18.missing(20)

					v1873("Shop", v1958 > 0, t18.note, "Ordered " .. v1958 .. " part" .. (v1958 == 1 and "" or "s") .. ".")
				end)
				v112(p378, "Buy Graphics Cards Now", function()
					local v1959 = t18.cards(10)

					v1873("Shop", v1959 > 0, t18.note, "Ordered " .. v1959 .. " graphics card" .. (v1959 == 1 and "" or "s") .. ".")
				end)
				v112(p378, "Buy Missing Leads Now", function()
					local v1960 = t18.leads(10)

					v1873("Shop", v1960 > 0, v1960 == 0 and "No machine is missing a lead." or t18.note, "Ordered " .. v1960 .. " lead" .. (v1960 == 1 and "" or "s") .. ".")
				end)
			end)
			p378:Section("More Towers")
			v1872("More Towers", function()
				v70(v115(p378, "Towers", "Checking..."), function()
					return "Towers Bought This Session: " .. spilled.t5.stats.towers .. "\nNow: " .. t84.note
				end, 2)
				t12.autoTowers = v103(p378, "Auto Buy More Towers (Garage And Apartment)", "AutoTowers", v1874("autoTowers"))
				v108(p378, "Most Towers To Own", "TowerMax", 1, 16, 6, 1, v100("towerMax"))
			end)
		end
		v1880 = function(p382)
			p382:Section("Sell Status")
			v1872("Sell Status", function()
				v70(v115(p382, "Selling", "Checking..."), t19.text, 2)
			end)
			p382:Section("Spare Parts")
			v1872("Spare Parts", function()
				v70(v115(p382, "Spares", "Checking..."), t89.text, 3)
				t12.autoSellSpare = v103(p382, "Auto Sell Spare Parts No Machine Can Use", "AutoSellSpare", v1874("autoSellSpare"))
				v112(p382, "Sell Spare Parts Now", function()
					local v1961 = t89.sell(30)

					v1873("Spare Parts", v1961 > 0, t89.note, "Sold " .. v1961 .. " spare part" .. (v1961 == 1 and "" or "s") .. ".")
				end)
			end)
			p382:Section("Sell Items")
			v1872("Sell Items", function()
				local t144 = {}
				local v1963 = p382:Dropdown({
					Title = "Items To Sell",
					Values = t19.groupList(),
					Multi = true,
					Callback = function(p383)
						t144 = {}

						local sellPicks = {}
						local v1965 = type(p383) == "table" and p383 or { p383 }

						for _, v in ipairs(v1965) do
							local v1968 = t19.labels[v]

							if v1968 then
								t144[v1968] = true
								sellPicks[v1968] = true
							end
						end

						spilled.t6.sellPicks = sellPicks
					end
				})

				v112(p382, "Refresh Item List", function()
					pcall(function()
						v1963:Refresh(t19.groupList(), false)
					end)
					t144 = {}
					spilled.t6.sellPicks = {}
					v1873("Sell", true, nil, "Item list updated.")
				end)
				v112(p382, "Sell Selected Items", function()
					if next(t144) == nil then
						v1873("Sell", false, "Pick items to sell first.")

						return
					end

					local v1969, v1970 = t19.ids(t144, 100)

					v1873("Sell", v1969 > 0, v1970 or t19.note, t19.note .. ".")
					pcall(function()
						v1963:Refresh(t19.groupList(), false)
					end)
				end)
				t12.autoSellPicked = v103(p382, "Auto Sell Selected Items Whenever They Show Up", "AutoSellPicked", v1874("autoSellPicked"))
				t12.autoSellWeak = v103(p382, "Auto Sell Loose Cards Weaker Than My Machines' Cards", "AutoSellWeak", v1874("autoSellWeak"))
				v112(p382, "Sell Loose Weak Graphics Cards Now", function()
					local v1971, v1972 = t19.weakCards(50)

					v1873("Sell", v1971 > 0, v1972 or t19.note, t19.note .. ".")
				end)
				v112(p382, "Sell Every Loose Part Lying Around", function()
					local v1973, v1974 = t19.all(200)

					v1873("Sell", v1973 > 0, v1974 or t19.note, t19.note .. ".")
				end)
			end)
			p382:Section("Sell Machines")
			v1872("Sell Machines", function()
				local u1975
				local v1976 = p382:Dropdown({
					Title = "Machine To Sell",
					Values = t19.machineList(),
					Callback = function(p384)
						u1975 = t19.machineLabels[v1863(p384)]
					end
				})

				v112(p382, "Refresh Machine List", function()
					pcall(function()
						v1976:Refresh(t19.machineList(), false)
					end)
					u1975 = nil
				end)
				v112(p382, "Sell The Whole Machine (Switches It Off First)", function()
					local v1977, v1978 = t19.machine(u1975)

					v1873("Sell", v1977, v1978, t19.note .. ".")
					u1975 = nil
					pcall(function()
						v1976:Refresh(t19.machineList(), false)
					end)
				end)
				v112(p382, "Lock All My Machines (Can't Be Sold By Mistake)", function()
					local v1979, v1980 = t19.lock(true)

					v1873("Sell", v1979, v1980, "Locked your machines.")
				end)
				v112(p382, "Unlock All My Machines", function()
					local v1981, v1982 = t19.lock(false)

					v1873("Sell", v1981, v1982, "Unlocked your machines.")
				end)
			end)
		end
		v1881 = function(p385)
			p385:Section("Upgrades Status")

			local function v1983()
				v70(v115(p385, "Upgrades", "Checking..."), t29.text, 1)
			end

			v1872("Upgrades Status", v1983)
			p385:Section("Electrician")
			v1872("Electrician", function()
				t12.autoElectrician = v103(p385, "Auto Order Electrician Jobs", "AutoElectrician", v1874("autoElectrician"))
				v1875(p385, "Only These Jobs (Empty = All)", t29.names(), "ElectricianPick", "electricianPick")

				local u1984

				p385:Dropdown({
					Title = "Electrician Job",
					Values = t29.names(),
					AllowNone = true,
					Callback = function(p386)
						u1984 = v1863(p386)
					end
				})
				v112(p385, "Order This Job Now", function()
					if not u1984 then
						v1873("Electrician", false, "Pick a job first.")

						return
					end

					for _, v in ipairs(t29.jobs(nil)) do
						if t29.label(v) ~= u1984 then
							continue
						end

						local v1987, v1988 = t29.order(v.Id)

						v1873("Electrician", v1987, v1988, "Ordered " .. v.Name .. ".")

						return
					end
				end)
			end)
			p385:Section("Premises")
			v1872("Premises", function()
				local n53 = 0

				t12.autoPremises = v103(p385, "Auto Move To A Bigger Place When I Can Afford It", "AutoPremises", v1874("autoPremises"))
				v70(v115(p385, "Moving", "Checking..."), function()
					local v1990, v1991 = t29.premises()

					return "Next Place: " .. (v1990 and tostring(v1990) .. " for $" .. v15(v1991) or "None, you have the biggest") .. "\nNow: " .. t15.note
				end, 2)
				v112(p385, "Buy Next Premises", function()
					local v1992, v1993 = t29.premises()

					if not v1992 then
						v1873("Premises", false, "You already have the biggest place.")

						return
					end

					if os.clock() - n53 > 5 then
						n53 = os.clock()
						v11("Premises", "Press again to move to " .. v1992 .. " for $" .. v15(v1993) .. ". Your cables come unplugged when you move.", "Warning")

						return
					end

					n53 = 0

					local v1994, v1995 = t29.buyPremises()

					v1873("Premises", v1994, v1995, "Moving to " .. tostring(v1995) .. "!")
				end)
			end)
		end
		v1882 = function(p387)
			p387:Section("Desert Status")
			v1872("Desert Status", function()
				v70(v115(p387, "Desert Site", "Checking..."), t34.text, 1)
			end)
			p387:Section("Architect")
			v1872("Architect", function()
				v103(p387, "Auto Hire The Architect", "AutoArchitect", v1874("autoArchitect"))
				v103(p387, "Auto Make Blueprint Decisions", "AutoDecide", v1874("autoDecide"))
				v1896(p387, "Decision Pick (Empty = Architect's Choice)", {
					"Architect's Choice",
					"First Option",
					"Random Pick"
				}, "DecideMode", "decideMode")
				v112(p387, "Hire The Architect Now", function()
					local v1996, v1997 = t34.hire()

					v1873("Architect", v1996, v1997, "The architect is on his way.")
				end)
				v112(p387, "Make The Decision Now", function()
					local v1998, v1999 = t34.decide()

					v1873("Architect", v1998, v1999, t34.note)
				end)
			end)
			p387:Section("Construction")
			v1872("Construction", function()
				v103(p387, "Auto Start Build Phases", "AutoBuild", v1874("autoBuild"))
				v1896(p387, "Crew Size (Empty = 4)", {
					"4",
					"8",
					"16",
					"32"
				}, "BuildCrew", "buildCrew")
				v112(p387, "Set Crew Size Now", function()
					local v2000, v2001 = t34.setCrew(t34.crew())

					v1873("Build", v2000, v2001, "Crew of " .. t34.crew() .. ".")
				end)
				v112(p387, "Start The Next Phase Now", function()
					local v2002, v2003 = t34.startPhase()

					v1873("Build", v2002, v2003, "The crew is on it.")
				end)
			end)
		end

		do
			v1883 = function(p388)
				p388:Section("Hiring")
				v1872("Hiring", function()
					v70(v115(p388, "Crew", "Checking..."), t43.text, 1)
					t12.autoHire = v103(p388, "Auto Hire Crew", "AutoHire", v1874("autoHire"))
					v1875(p388, "Roles To Hire", t43.roleNames(), "HireRoles", "hireRoles")
					v1896(p388, "Hire Who (Empty = Best Workers)", {
						"Best Workers",
						"Cheapest Pay",
						"Cheapest Fee"
					}, "HireTrait", "hireTrait")
					v112(p388, "Hire The Best Applicant Now", function()
						local v2004, v2005 = t43.one()

						v1873("Crew", v2004, v2005, "Hired " .. tostring(v2005) .. ".")
					end)
				end)
				p388:Section("Technicians Status")
				v1872("Technicians Status", function()
					v70(v115(p388, "Technicians", "Checking..."), t36.text, 1)
				end)
				p388:Section("Rack Orders")
				v1872("Rack Orders", function()
					t12.autoRacks = v103(p388, "Auto Order Racks In Free Bays", "AutoRacks", v1874("autoRacks"))
					v1896(p388, "Rack Type (Empty = Liquid Rack)", t36.kinds(), "RackKind", "rackKind")
					v108(p388, "Stop After This Many Racks (0 = Never)", "RackLimit", 0, 120, 0, 1, v100("rackLimit"))
					v112(p388, "Order One Rack Now", function()
						local v2006 = t36.freeBays()

						if #v2006 ~= 0 then
							local v2007, v2008 = t36.order(v2006[1], t36.kindKey(spilled.t6.rackKind))

							v1873("Technicians", v2007, v2008, "Ordered a rack in bay " .. v2006[1] .. ".")

							return
						end

						v1873("Technicians", false, "No free bays.")
					end)
				end)
			end
		end
	end

	local function v2009(p389)
		p389:Section("Contracts Status")
		v1872("Contracts Status", function()
			v70(v115(p389, "Contracts", "Checking..."), t78.text, 1)
		end)
		p389:Section("Contracts")
		v1872("Contracts", function()
			t12.autoDeals = v103(p389, "Auto Sign And Collect Contracts", "AutoDeals", v1874("autoDeals"))
			v103(p389, "Skip Contracts My Models Aren't Good Enough For", "DealSkip", v100("dealSkip"))
			v112(p389, "Collect Finished Contracts Now", function()
				local v2010 = t78.collect()

				v1873("Contracts", v2010 > 0, "No contract is finished yet.", "Collected " .. v2010 .. " contract" .. (v2010 == 1 and "" or "s") .. ".")
			end)
			v112(p389, "Sign New Contracts Now", function()
				if not t78.unlocked() then
					v1873("Contracts", false, t78.note)

					return
				end

				local v2011 = t78.sign()

				v1873("Contracts", v2011 > 0, t78.note, "Signed " .. v2011 .. " contract" .. (v2011 == 1 and "" or "s") .. ".")
			end)
		end)
	end
	local function v2012(p390)
		p390:Section("Auto Claim")
		v1872("Auto Claim", function()
			v70(v115(p390, "Rewards", "Checking..."), function()
				return "Now: " .. t47.note .. "\nDaily Crates: " .. spilled.t5.stats.crates .. "   Codes: " .. spilled.t5.stats.codes
			end, 1)
			t12.autoDaily = v103(p390, "Auto Claim Daily Crate", "AutoDaily", v1874("autoDaily"))
			v112(p390, "Claim Daily Crate Now", function()
				local v2013, v2014 = t47.daily()

				v1873("Rewards", v2013, v2014, "Daily crate claimed!")
			end)
		end)
		p390:Section("Season Pass")
		v1872("Season Pass", function()
			v70(v115(p390, "Season", "Checking..."), Season.text, 1)
			v103(p390, "Auto Claim Season Rewards", "SeasonClaim", v1874("seasonClaim"))
			v112(p390, "Claim Season Rewards Now", function()
				local v2015, v2016 = Season.claimAll()

				v1873("Season", v2015, v2016, "Season rewards claimed!")
			end)
			v103(p390, "Auto Open Frost Crates With Season Points", "SeasonCrates", v1874("seasonCrates"))
			v112(p390, "Open One Frost Crate Now", function()
				local v2017, v2018 = Season.crate()

				v1873("Season", v2017, v2018, "Frost crate opened!")
			end)
			v1875(p390, "Season Shop Items To Buy", Season.goodsList(), "SeasonGoods", "seasonGoods")
			v103(p390, "Auto Buy Picked Season Shop Items", "SeasonBuyGoods", v1874("seasonBuyGoods"))
		end)
		p390:Section("Codes")
		v1872("Codes", function()
			v103(p390, "Auto Redeem All Codes", "AutoCodes", v1874("autoCodes"))
			v112(p390, "Redeem All Codes Now", function()
				v11("Codes", "Trying " .. #t47.codes() .. " codes...", "Info")

				local v2019 = t47.allCodes()

				v1873("Codes", v2019 > 0, "No new codes worked.", "Redeemed " .. v2019 .. " code" .. (v2019 == 1 and "" or "s") .. "!")
			end)

			local s5 = ""

			p390:Input({
				Title = "Code",
				Placeholder = "Type a code",
				Callback = function(p391)
					s5 = tostring(p391 or "")
				end
			})
			v112(p390, "Redeem This Code", function()
				local v2021, v2022 = t47.code(s5)

				v1873("Codes", v2021, v2022, "Code redeemed!")
			end)
		end)
	end
	local function v2023(p392)
		p392:Section("Movement")
		v1872("Movement", function()
			v103(p392, "Walk Speed", "WalkOn", function(p393)
				t25.walk(p393)
				spilled.t6.walkOn = p393
				t25.hook()
			end)
			v108(p392, "Speed", "WalkSpeed", 16, 120, 24, 1, v100("walkSpeed"))
			v103(p392, "Jump Power", "JumpOn", function(p394)
				spilled.t6.jumpOn = p394
				t25.hook()
			end)
			v108(p392, "Power", "JumpPower", 50, 200, 60, 5, v100("jumpPower"))
			v103(p392, "Infinite Jump", "InfJump", function(p395)
				spilled.t6.infJump = p395
				t25.hook()
			end)
			v103(p392, "Noclip", "Noclip", function(p396)
				spilled.t6.noclip = p396
				t25.hook()
			end)
		end)
		p392:Section("Teleports")
		v1872("Teleports", function()
			local function v2024(p397, p398)
				local v2025, v2026 = p397()

				if not v2025 then
					v1873(p398, false, v2026 or "Still loading.")
				end
			end

			v112(p392, "My Lot", function()
				v2024(t24.myLot, "My Lot")
			end)
			v112(p392, "My Power Panel", function()
				v2024(t24.panel, "Power Panel")
			end)
			v112(p392, "Router", function()
				v2024(function()
					return t24.place("Router")
				end, "Router")
			end)
			v112(p392, "Delivery Pad", function()
				v2024(function()
					return t24.place("DeliveryPad")
				end, "Delivery Pad")
			end)
			v112(p392, "Recycle Bin", function()
				v2024(function()
					return t24.place("RecycleBin")
				end, "Recycle Bin")
			end)
			v112(p392, "My Desert Site", function()
				v2024(t24.desert, "Desert Site")
			end)
			v112(p392, "Architect Drawing Table", function()
				local v2027 = t34.table()

				if v2027 then
					if not t24.near(v2027, 3) then
						v1873("Drawing Table", false, "The drawing table is still loading.")
					end
				else
					v1873("Drawing Table", false, "The drawing table is still loading.")

					return
				end
			end)
			v112(p392, "Car Dealer", function()
				v2024(t24.dealer, "Car Dealer")
			end)
		end)
	end
	local function v2028(p399)
		p399:Section("My Company")
		v1872("My Company", function()
			v70(v115(p399, "Company", "Checking..."), t51.account, 1)
		end)
		p399:Section("This Session")
		v1872("This Session", function()
			v70(v115(p399, "Session", "Checking..."), t51.session, 1)
			v112(p399, "Reset Session Stats", function()
				for k in pairs(spilled.t5.stats) do
					spilled.t5.stats[k] = 0
				end

				spilled.t5.startClock = os.clock()
				v11("Stats", "Session stats reset.", "Success")
			end)
		end)
	end
	local function v2030(p400)
		p400:Section("Automation")
		v1872("Automation", function()
			t12.paused = v103(p400, "Pause All Automation", "Paused", function(p401)
				spilled.t5.paused = p401
				spilled.t6.paused = p401
				v11("NEOX HUB", p401 and "Everything is paused." or "Everything is running again.", p401 and "Warning" or "Success")
			end)
			v112(p400, "Stop Everything", function()
				v1864()
				v11("NEOX HUB", "Stopped every auto feature.", "Warning")
			end)
		end)
		p400:Section("Spending")
		v1872("Spending", function()
			v1876(p400, "Always Keep This Much Cash", "CashReserve", "cashReserve")
		end)
		p400:Section("Speed")
		v1872("Speed", function()
			v108(p400, "Farm Check Delay (Seconds)", "LoopDelay", 0.5, 10, 2, 0.5, function(p402)
				spilled.t6.loopDelay = p402
				t116.loop()
			end)
		end)
	end

	local v2031

	do
		v2031 = function(p403)
			p403:Section("Performance")
			v1872("Performance", function()
				t12.hideScreen = v103(p403, "Hide Game Screen (Huge FPS Boost)", "HideScreen", function(p404)
					spilled.t6.hideScreen = p404
					t50.apply(p404)
				end)
				v103(p403, "FPS Cap", "FpsCapOn", function(p405)
					spilled.t6.fpsCapOn = p405

					local v2032 = v69(p405 and (tonumber(spilled.t6.fps) or 60) or 0)

					spilled.t5.fpsSet = v2032 and p405 or spilled.t5.fpsSet

					if p405 and not v2032 then
						v11("Performance", "Your executor does not support FPS cap.", "Warning")
					end
				end)
				v108(p403, "Max FPS", "FpsValue", 5, 360, 60, 1, function(p406)
					spilled.t6.fps = p406

					if spilled.t6.fpsCapOn then
						v69(p406)
					end
				end)
				v103(p403, "Low Graphics", "LowGraphics", function(p407)
					spilled.t6.lowGraphics = p407
					t3.apply(p407)
				end)
				v103(p403, "Stop Rendering When Roblox Is In The Background", "BgNoRender", function(p408)
					spilled.t6.bgNoRender = p408

					if not p408 and spilled.t5.bgOff then
						spilled.t5.bgOff = false
						spilled.RunService:Set3dRenderingEnabled(true)
						t50.apply(v5("hideScreen"))
					end
				end)
			end)
		end
	end

	local function v2033(p409)
		p409:Section("Discord Webhook")
		v1872("Discord Webhook", function()
			p409:Input({
				Title = "Webhook Link",
				Placeholder = "https://discord.com/api/webhooks/...",
				Flag = "WebhookUrl",
				Callback = function(p410)
					spilled.t6.webhook = tostring(p410 or "")
				end
			})
			v112(p409, "Send Test Message", function()
				local v2034, v2035 = t14.send("NEOX HUB Connected", t14.report())

				v11("Webhook", v2034 and "Test message sent." or v2035, v2034 and "Success" or "Warning")
			end)
		end)
		p409:Section("Alerts")
		v1872("Alerts", function()
			v103(p409, "A Model Ships", "HookShip", v1874("hookShip"))
			v103(p409, "A Cord Comes Loose", "HookCord", v1874("hookCord"))
			v103(p409, "My Compute Fills The Demand Cap", "HookDemand", v1874("hookDemand"))
			v103(p409, "A Machine Overheats", "HookHot", v1874("hookHot"))
			v103(p409, "I Hire Crew", "HookHire", v100("hookHire"))
			v103(p409, "A Breaker Trips", "HookTrip", function(p411)
				spilled.t6.hookTrip = p411
				t28.hook()
			end)
			v103(p409, "A Desert Build Phase Starts", "HookPhase", v100("hookPhase"))
			v103(p409, "A Contract Pays Out", "HookDeal", v100("hookDeal"))
			v103(p409, "I Move To A Bigger Place", "HookMove", v100("hookMove"))
			v103(p409, "A Graphics Card Gets Upgraded", "HookUpgrade", v100("hookUpgrade"))
			v103(p409, "A Training Glitch Gets Auto Fixed", "HookGlitch", v100("hookGlitch"))
			v103(p409, "I Get Kicked Or Disconnected", "HookKick", v100("hookKick"))
		end)
		p409:Section("Ping")
		v1872("Ping", function()
			v103(p409, "Ping Me On Big Alerts", "HookPing", v100("hookPing"))
			p409:Input({
				Title = "My Discord User ID",
				Placeholder = "123456789012345678",
				Numeric = true,
				Flag = "PingId",
				Callback = function(p412)
					spilled.t6.pingId = tostring(p412 or "")
				end
			})
		end)
		p409:Section("Session Report")
		v1872("Session Report", function()
			v103(p409, "Send Session Reports", "HookReport", function(p413)
				spilled.t6.hookReport = p413
				t117.lastReport = os.clock()
			end)
			v108(p409, "Report Every (Minutes)", "HookEvery", 5, 120, 30, 5, v100("hookEvery"))
			v112(p409, "Send A Report Now", function()
				local v2036, v2037 = t14.send("Session Report", t14.report(), 9133302)

				v11("Webhook", v2036 and "Report sent." or v2037, v2036 and "Success" or "Warning")
			end)
		end)
	end
	local function v2038(p414)
		p414:Section("Overview")
		v1872("Overview", function()
			v70(v115(p414, "Server Info", "Checking..."), t51.server, 1)
		end)
		p414:Section("Server")
		v1872("Server", function()
			v106(p414, "Auto Hop When Ping Is High", "PingHop", 5, t13.step, function(p415)
				spilled.t6.pingHop = p415
				t13.since = nil
			end)
			v108(p414, "Max Ping (ms)", "HopPing", 150, 1500, 400, 50, v100("hopPing"))
			v112(p414, "Rejoin", v56)
			v112(p414, "Server Hop", function()
				if not v55(false) then
					v11("Server", "No other server found.", "Warning")
				end
			end)
			v112(p414, "Join Smallest Server", function()
				if not v55(true) then
					v11("Server", "No other server found.", "Warning")
				end
			end)
		end)
		p414:Section("Protection")
		v1872("Protection", function()
			v103(p414, "Anti AFK", "AntiAfk", v100("antiAfk"))
			v103(p414, "Auto Reconnect On Kick", "AutoReconnect", v100("autoReconnect"))
			v103(p414, "Auto Rejoin Every Few Hours", "RejoinOn", function(p416)
				spilled.t6.rejoinOn = p416
				t117.bootAt = os.clock()
			end)
			v108(p414, "Rejoin Every (Hours)", "RejoinHours", 1, 12, 3, 1, v100("rejoinHours"))
		end)
		p414:Section("Utility")
		v1872("Utility", function()
			v112(p414, "Copy Job Id", function()
				spilled.v34:Copy(game.JobId)
			end)
		end)
	end
	local function v2039(p417, p418)
		local _

		return setmetatable({}, {
			__index = function(p419, p420)
				local v2042 = p417[p420]

				if type(v2042) == "function" then
					local function v2043(...)
						local ok, result = pcall(v2042, p417, select(2, ...))

						if ok then
							return result
						end

						v11("NEOX HUB", p418 .. ": " .. tostring(result), "Error")

						return nil
					end

					return v2043
				end

				return v2042
			end
		})
	end
	local function v2046(p421, p422, p423, p424)
		local _

		return p421:Tab({
			Title = p422,
			Icon = p423,
			Build = function(p425)
				v1862(p422, function()
					p424(v2039(p425, p422))
				end)
			end
		})
	end

	local v2050 = v1861:TabSection({
		Title = "Main"
	})

	do
		v2046(v2050, "Auto Farm", "cpu", v1877)
		v2046(v2050, "Machines & Boxes", "server-cog", v1878)
		v2046(v2050, "Shop", "shopping-cart", v1879)
		v2046(v2050, "Sell", "badge-dollar-sign", v1880)
		v2046(v2050, "Contracts", "mail", v2009)
		v2046(v2050, "Upgrades", "zap", v1881)
		v2046(v2050, "Desert Site", "building-2", v1882)
		v2046(v2050, "Crew", "hard-hat", v1883)
		v2046(v2050, "Rewards", "gift", v2012)
		v2046(v2050, "Player", "user", v2023)
		v2046(v2050, "Stats", "trophy", v2028)
	end

	local v2051 = v1861:TabSection({
		Title = "Utility"
	})

	v2046(v2051, "Control", "sliders-horizontal", v2030)
	v2046(v2051, "Performance", "gauge", v2031)
	v2046(v2051, "Webhook", "bell", v2033)
	v2046(v2051, "Server", "server", v2038)
end

do
	local t145

	t145 = {
		file = "NEOX HUB/BuildAnAI_AutoLoad.txt",
		get = function()
			local ok, result = pcall(function()
				if type(isfile) == "function" then
					if isfile(t145.file) then
						return readfile(t145.file)
					end
				end

				return nil
			end)
			local v2055 = ok and type(result) == "string" and result:gsub("^%s+", ""):gsub("%s+$", "") or nil
			local v2056 = v2055 ~= "" and v2055 or nil

			return v2056
		end
	}
	t145.set = function(p426)
		pcall(function()
			if not (type(isfolder) ~= "function" or type(makefolder) ~= "function" or isfolder("NEOX HUB")) then
				makefolder("NEOX HUB")
			end

			if p426 and p426 ~= "" and p426 ~= "None" then
				writefile(t145.file, p426)
			elseif type(delfile) == "function" and type(isfile) == "function" and isfile(t145.file) then
				delfile(t145.file)
			end
		end)
	end
	t145.list = function()
		local t146 = { "None" }
		local ok, result = pcall(function()
			return v1861:ListConfigs()
		end)
		local v2060 = ok and type(result) == "table" and result or {}

		for _, v in ipairs(v2060) do
			table.insert(t146, v)
		end

		return t146
	end

	local t147 = {}

	v1862("Settings", function()
		local v2064 = v1861:SettingsTab({
			Server = false
		})

		v2064:Section("Auto Load")

		local v2065 = v2064:Dropdown({
			Title = "Auto Load This Config When The Script Starts",
			Values = t145.list(),
			Value = t145.get(),
			Callback = function(p427)
				local v2066 = v1863(p427)

				t145.set(v2066)

				if v2066 and v2066 ~= "None" then
					v11("Auto Load", "\"" .. tostring(v2066) .. "\" will load every time the script starts.", "Success")
				end
			end
		})

		v2064:Button({
			Title = "Refresh Config List",
			Callback = function()
				pcall(function()
					v2065:Refresh(t145.list(), true)
				end)
			end
		})
		v2064:Section("Keybinds")

		local function v2067(p428, p429, p430)
			t147[p429] = {
				element = v2064:Keybind({
					Title = p428,
					Flag = p429,
					Callback = function()
					end
				}),
				run = function()
					if not t12[p430] then
						pcall(function()
							v1861:BuildAllTabs()
						end)
					end

					local v2068 = t12[p430]

					if v2068 then
						v2068:Set(not v2068.Value)
						v11("NEOX HUB", p428:gsub(" Key$", "") .. (v2068.Value and " on" or " off"), v2068.Value and "Success" or "Info")
					end
				end
			}
		end
		local function v2069(p431, p432, p433)
			t147[p432] = {
				element = v2064:Keybind({
					Title = p431,
					Flag = p432,
					Callback = function()
					end
				}),
				run = p433
			}
		end

		v2067("Auto Build Everything Key", "AutoBuildAllKey", "autoBuildAll")
		v2067("Auto Start Training Runs Key", "AutoTrainKey", "autoTrain")
		v2067("Auto Fix Power Blips Key", "AutoBlipKey", "autoBlip")
		v2067("Auto Reset Tripped Breakers Key", "AutoBreakersKey", "autoBreakers")
		v2067("Auto Order Electrician Jobs Key", "AutoElecKey", "autoElectrician")
		v2067("Auto Order Racks Key", "AutoRacksKey", "autoRacks")
		v2067("Auto Build Machines Key", "AutoAssembleKey", "autoAssemble")
		v2067("Auto Plug In Leads Key", "AutoCablesKey", "autoCables")
		v2067("Auto Buy Missing Parts Key", "AutoBuyPartsKey", "autoBuyParts")
		v2067("Auto Switch On Idle Machines Key", "AutoMachinesKey", "autoMachines")
		v2067("Auto Open Delivered Boxes Key", "AutoOpenBoxesKey", "autoOpenBoxes")
		v2067("Hide Game Screen Key", "HideScreenKey", "hideScreen")
		v2067("Pause All Automation Key", "PauseKey", "paused")
		v2069("Start Training Now Key", "StartTrainKey", function()
			local v2070, v2071 = t26.start()

			v11("Training", v2070 and t26.note or tostring(v2071), v2070 and "Success" or "Warning")
		end)
		v2067("Auto Hire Crew Key", "AutoHireKey", "autoHire")
		v2069("Teleport To Loose Cord Key", "CordKey", function()
			local v2072, v2073 = t26.goToCord()

			if not v2072 then
				v11("Loose Cord", tostring(v2073), "Warning")
			end
		end)
		v2069("Teleport To My Lot Key", "MyLotKey", function()
			t24.myLot()
		end)
		v2069("Stop Everything Key", "StopAllKey", function()
			v1864()
			v11("NEOX HUB", "Stopped every auto feature.", "Warning")
		end)
	end)

	local function v2074(p434)
		local element = p434 and p434.element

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
		local v2081 = ok and result or nil

		return v2081
	end

	pcall(function()
		v8(spilled.UserInputService.InputBegan, function(p435)
			if p435.UserInputType ~= Enum.UserInputType.Keyboard or spilled.UserInputService:GetFocusedTextBox() then
				return
			end

			local KeyCode = p435.KeyCode

			task.defer(function()
				local u2083 = false

				pcall(function()
					u2083 = v1861._consumedKey == KeyCode or v1861._consumedAt and os.clock() - v1861._consumedAt < 0.3
				end)

				if u2083 then
					return
				end

				for _, v in pairs(t147) do
					local element = v.element

					if (type(element) ~= "table" or not element.Listening) and v2074(v) == KeyCode then
						task.spawn(pcall, v.run)
					end
				end
			end)
		end)
	end)
	pcall(function()
		v8(spilled.UserInputService.WindowFocusReleased, function()
			if spilled.t6.bgNoRender then
				spilled.t5.bgOff = true
				spilled.RunService:Set3dRenderingEnabled(false)
				t50.apply(true)
			end
		end)
		v8(spilled.UserInputService.WindowFocused, function()
			if spilled.t5.bgOff then
				spilled.t5.bgOff = false
				spilled.RunService:Set3dRenderingEnabled(true)
				t50.apply(v5("hideScreen"))
			end
		end)
	end)

	local function v2087()
		pcall(function()
			spilled.VirtualUser:CaptureController()
			spilled.VirtualUser:ClickButton2(Vector2.new())
		end)
	end

	v8(spilled.LocalPlayer.Idled, function()
		if spilled.t6.antiAfk then
			v2087()
		end
	end)
	v9("AntiAfk", 240, function()
		if spilled.t6.antiAfk then
			v2087()
		end
	end)
	pcall(function()
		v8(spilled.GuiService.ErrorMessageChanged, function()
			if spilled.t6.hookKick then
				task.spawn(t14.send, "Disconnected", "**" .. spilled.LocalPlayer.DisplayName .. "** got kicked or disconnected." .. (spilled.t6.autoReconnect and " Rejoining..." or ""), 15680580, {
					ping = true
				})
			end

			if spilled.t6.autoReconnect then
				task.delay(4, v56)
			end
		end)
	end)
	t28.hook()
	task.spawn(function()
		task.wait(1.5)

		local t148 = {}

		pcall(function()
			t148 = table.clone(v1861.Tabs or {})
		end)

		for _, v in ipairs(t148) do
			if spilled.t5.alive then
				task.spawn(pcall, function()
					v:Build()
				end)
				task.wait()

				continue
			end

			return
		end

		local v2091 = t145.get()

		if v2091 and spilled.t5.alive then
			local ok, result, result2 = pcall(function()
				return v1861:LoadConfig(v2091)
			end)

			if ok and result then
				v11("Auto Load", "Loaded config \"" .. v2091 .. "\".", "Success")
			else
				v11("Auto Load", "Could not load \"" .. v2091 .. "\": " .. tostring(result2 or result), "Warning")
			end
		end
	end)
end

v9("Watch", 1, t117.step)