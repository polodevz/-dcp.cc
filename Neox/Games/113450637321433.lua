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

if type(v19.NEOX_BAB_Unload) == "function" then
	pcall(v19.NEOX_BAB_Unload)
end

local function v20()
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
	paused = false,
	tried = {},
	startClock = os.clock(),
	lastCash = nil,
	stats = {
		earned = 0,
		checkouts = 0,
		vault = 0,
		tips = 0,
		mixes = 0,
		bakes = 0,
		taken = 0,
		stocked = 0,
		bought = 0,
		spent = 0,
		upgrades = 0,
		promotes = 0,
		discoveries = 0,
		logins = 0,
		crystals = 0,
		drops = 0,
		opened = 0,
		pantry = 0,
		vouchers = 0,
		assigned = 0,
		expands = 0,
		gifts = 0,
		treeGrows = 0
	}
}
local t3 = {
	paused = false,
	cashReserve = 0,
	autoBake = false,
	bakeTarget = nil,
	bakeQuality = "Perfect",
	autoStock = false,
	autoBuyIngredients = false,
	buyBatches = 3,
	autoCheckout = false,
	autoVault = false,
	autoTips = false,
	autoOpenStore = false,
	autoPickup = false,
	autoUpgrade = false,
	upgradeTypes = {},
	autoPromote = false,
	autoDiscovery = false,
	autoDaily = false,
	autoTree = false,
	autoTreeGrow = false,
	pantryTake = false,
	useVouchers = false,
	voucherMin = 120,
	autoAssign = false,
	autoExpand = false,
	autoMail = false,
	autoLetter = false,
	hideScreen = false,
	lowGraphics = false,
	bgNoRender = false,
	fpsCapOn = false,
	fps = 60,
	webhook = "",
	hookPing = false,
	pingId = "",
	hookDiscovery = false,
	hookUpgrade = false,
	hookPromote = false,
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
		while t2.alive do
			if t5[p4] == t6 then
				if not t2.paused or p4 == "Watch" or p4 == "AntiAfk" then
					pcall(p6)
				end

				if t5[p4] == t6 then
					task.wait(p5 and p5 > 0 and p5 or nil)

					continue
				end
			end

			break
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

	if v41 and os.clock() < v41 then
		return true
	end

	if p12 then
		t2.tried[p11] = os.clock() + p12
	end

	return false
end
local function v42(p13, p14)
	return tonumber(p13) or p14 or 0
end
local function v43(p15)
	local v44 = math.max(math.floor(p15), 0)
	local v45 = v44 // 3600
	local v46 = v44 % 3600 // 60
	local v47 = v44 % 60

	if v45 > 0 then
		return string.format("%dh %02dm", v45, v46)
	end

	return string.format("%dm %02ds", v46, v47)
end
local function v48(p16)
	local v49 = math.floor(v42(p16, 0))
	local v50 = tostring(math.abs(v49)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")

	return (v49 < 0 and "-" or "") .. v50
end
local function v51(p17)
	local v52 = v42(p17, 0)
	local v53 = math.abs(v52)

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
		if v[1] <= v53 then
			return string.format("%s%.2f%s", v52 < 0 and "-" or "", v53 / v[1], v[2])
		end
	end

	return v48(v52)
end
local function v56()
	local Character = LocalPlayer.Character

	return Character and Character:FindFirstChild("HumanoidRootPart") or nil
end
local function v58()
	local Character = LocalPlayer.Character

	return Character and Character:FindFirstChildOfClass("Humanoid") or nil
end
local function v60(p18)
	return (tostring(p18 or ""):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2"))
end

local t7 = {
	saved = nil
}

do
	t7.apply = function(p19)
		if p19 and not t7.saved then
			t7.saved = {
				shadows = Lighting.GlobalShadows
			}
			pcall(function()
				t7.saved.quality = settings().Rendering.QualityLevel
				settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
			end)
			Lighting.GlobalShadows = false
		elseif not p19 and t7.saved then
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
end

local function v63(p20)
	local v64 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p20)
	local ok, result = pcall(function()
		return game:HttpGet(v64)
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
local function v69(p21)
	pcall(function()
		TeleportService:TeleportToPlaceInstance(game.PlaceId, p21, LocalPlayer)
	end)
end
local function v70(p22)
	local t8 = {}
	local v72 = v63
	local v73 = p22 and "Asc" or "Desc"

	for _, v in ipairs(v72(v73)) do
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

	local v76 = v69
	local id = p22 and t8[1].id

	v76(id or t8[math.random(1, #t8)].id)

	return true
end
local function v78()
	if #Players:GetPlayers() <= 1 then
		pcall(function()
			TeleportService:Teleport(game.PlaceId, LocalPlayer)
		end)
	else
		v69(game.JobId)
	end
end
local function v79(p23)
	if type(setfpscap) ~= "function" then
		return false
	end

	pcall(setfpscap, p23)

	return true
end
local function v80(p24, p25)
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
local function v83(p26, p27, p28)
	local v84 = p28 or 0.5

	for _, v in ipairs(p27) do
		v.value = nil
		v.busy = false
		v.startedAt = 0
	end

	local function v87()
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
	local function v92(p29)
		if p29.busy then
			if os.clock() - p29.startedAt < 4 then
				return
			end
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

	local u96

	local function v97()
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
		local v102 = not ok or result ~= false

		return v102
	end
	local function v103()
		if not t2.alive or not v97() then
			return
		end

		for _, v in ipairs(p27) do
			v92(v)
		end

		local v106 = v87()

		if v106 ~= u96 then
			u96 = v106
			v80(p26, v106)
		end
	end

	v80(p26, v87())

	local n1 = 0
	local connection

	connection = RunService.Heartbeat:Connect(function()
		if t2.alive then
			if v84 <= os.clock() - n1 then
				n1 = os.clock()
				v103()
			end

			return
		end

		connection:Disconnect()
	end)
	table.insert(t4, connection)
	task.spawn(function()
		while t2.alive do
			task.wait(v84 * 2)

			if v84 * 2 <= os.clock() - n1 then
				n1 = os.clock()
				v103()
			end
		end
	end)
end
local function v109(p30, p31, p32)
	v83(p30, { {
		fn = p31
	} }, p32)
end
local function v110(p33)
	local function v111(p34)
		if type(p34) == "table" then
			p34 = p34[1]
		end

		t3[p33] = p34
	end

	return v111
end

local t10 = {}

local function v113(p35, p36, p37, p38)
	local v114 = p35:Toggle({
		Title = p36,
		Value = false,
		Flag = p37,
		Callback = function(p39)
			pcall(p38, p39)
		end
	})

	if v114 and (p36:sub(1, 5) == "Auto " or p36:sub(1, 4) == "Full") then
		table.insert(t10, v114)
	end

	return v114
end
local function v115(p40, p41, p42, p43, p44, p45)
	local function v116(p46)
		if p45 then
			pcall(p45, p46)
		end

		if p46 then
			v36(p42, p43, p44)
		else
			v38(p42)
		end
	end

	return v113(p40, p41, p42, v116)
end
local function v117(p47, p48, p49, p50, p51, p52, p53, p54)
	local v118 = p47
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

	return Slider(v118, t11)
end
local function v121(p56, p57, p58)
	local _

	return p56:Button({
		Title = p57,
		Callback = function()
			task.spawn(pcall, p58)
		end
	})
end
local function v126(p59, p60, p61)
	return p59:Paragraph({
		Title = p60,
		Content = p61
	})
end

local t12 = {}
local t13 = {
	since = nil
}

do
	t13.step = function()
		local n2 = 0

		pcall(function()
			n2 = LocalPlayer:GetNetworkPing() * 1000
		end)

		if v42(t3.hopPing, 400) < n2 then
			t13.since = t13.since or os.clock()

			if os.clock() - t13.since > 20 and not v40("pingHop", 60) then
				v39("Server", "Ping is too high, finding a better server...", "Warning")

				if not v70(false) then
					v39("Server", "No other server found.", "Warning")
				end
			end
		else
			t13.since = nil
		end
	end
end

local t14
local t15

t15 = {
	cache = {},
	req = function(p62, p63)
		local v132 = t15.cache[p62]

		if v132 ~= nil then
			return v132 or nil
		end

		local ok, result = pcall(p63)

		if ok then
			if typeof(result) == "Instance" and result:IsA("ModuleScript") then
				local ok2, result2 = pcall(require, result)

				if ok2 and type(result2) == "table" then
					t15.cache[p62] = result2

					return result2
				end

				return nil
			end
		end

		return nil
	end
}
t15.ctrl = function(p64, p65)
	local function v137()
		local Controllers = ReplicatedStorage.Client.Controllers

		return p65 and Controllers[p65][p64] or Controllers[p64]
	end

	return t15.req("c:" .. p64, v137)
end
t15.shared = function(p66)
	local function v139()
		local Shared = ReplicatedStorage.Shared

		for match in string.gmatch(p66, "[^%.]+") do
			Shared = Shared[match]
		end

		return Shared
	end

	return t15.req("s:" .. p66, v139)
end
t15.sc = function()
	return t15.ctrl("StateController")
end
t15.net = function()
	local function v142()
		return ReplicatedStorage.Net.Client
	end

	return t15.req("net", v142)
end
t15.lookup = function()
	local function v143()
		return ReplicatedStorage.Client.World.MachineLookup
	end

	return t15.req("lookup", v143)
end

do
	t15.plot = function()
		local function v144()
			return ReplicatedStorage.Client.World.PlotOwnership
		end

		return t15.req("plot", v144)
	end
end

local function v145(p67, p68)
	local v146 = t15.net()
	local v147 = v146 and v146[p67]

	if type(v147) == "table" and type(v147.Fire) == "function" then
		return (pcall(v147.Fire, p68))
	end

	return false
end
local function v148()
	local v149 = t15.sc()

	if v149 and type(v149.TrackRequest) == "function" then
		local ok, result = pcall(v149.TrackRequest, nil)

		if ok and type(result) == "number" then
			return result
		end
	end

	return math.random(100000, 4000000)
end

local t16 = {
	get = function(p69)
		local v153 = t15.sc()

		if not v153 then
			return {}
		end

		local ok, result = pcall(v153.Get, p69)

		return ok and type(result) == "table" and result or {}
	end,
	keys = function(p70)
		local v156 = t15.sc()

		if not v156 then
			return {}
		end

		local ok, result = pcall(v156.GetKeys, p70)

		return ok and type(result) == "table" and result or {}
	end,
	key = function(p71, p72)
		local v159 = t15.sc()

		if not v159 then
			return nil
		end

		local ok, result = pcall(v159.GetKey, p71, p72)

		return ok and type(result) == "table" and result or nil
	end
}

t16.money = function()
	return v42(t16.get("Wallet").Money, 0)
end
t16.spendable = function()
	return t16.money() - v42(t3.cashReserve, 0)
end
t16.now = function()
	local ServerTime = t15.shared("ServerTime")

	if ServerTime and type(ServerTime.Now) == "function" then
		local ok, result = pcall(ServerTime.Now)

		if ok and type(result) == "number" then
			return result
		end
	end

	return workspace:GetServerTimeNow()
end
t16.ownPlot = function()
	local v165 = t15.plot()

	if v165 then
		if type(v165.GetOwnPlot) == "function" then
			local ok, result = pcall(v165.GetOwnPlot)

			if ok and typeof(result) == "Instance" then
				return result
			end
		end
	end

	return nil
end
t16.inOwnPlot = function(p73)
	local v168 = t15.plot()

	if not v168 or type(v168.IsInOwnPlot) ~= "function" then
		return false
	end

	local ok, result = pcall(v168.IsInOwnPlot, p73)

	return ok and result == true
end
t16.posOf = function(p74)
	if typeof(p74) ~= "Instance" then
		return nil
	end

	if p74:IsA("BasePart") then
		return p74.Position
	end

	if not p74:IsA("Model") then
		return nil
	end

	if p74.PrimaryPart then
		return p74.PrimaryPart.Position
	end

	local ok, result = pcall(p74.GetPivot, p74)

	return ok and result.Position or nil
end
t16.recipesFound = function()
	local Discovery = t15.shared("Discovery")

	if not Discovery then
		return 0
	end

	local CountRecipesDiscovered = Discovery.CountRecipesDiscovered
	local v175 = Discovery.FlagsFromKeys(t16.keys("Discovery"))
	local ok, result = pcall(CountRecipesDiscovered, v175)

	return ok and v42(result, 0) or 0
end
t16.lockedPlaces = function()
	local Discovery = t15.shared("Discovery")

	if not Discovery then
		return {}
	end

	local ok, result = pcall(Discovery.LockedPlaces, function(p75)
		local v181 = t15.sc()

		return v181 and v181.HasKey("Discovery", p75) or false
	end)
	local v182 = ok and type(result) == "table" and result or {}

	return v182
end
t16.stacks = function()
	local t17 = {}

	for _, v in ipairs(t16.keys("Inventory")) do
		local Inventory = t16.key("Inventory", v)

		if Inventory then
			if type(Inventory.ItemName) == "string" and Inventory.ItemName ~= "" and type(Inventory.Guids) == "table" and #Inventory.Guids > 0 then
				table.insert(t17, {
					id = v,
					name = Inventory.ItemName,
					mods = Inventory.Modifiers or "",
					stored = Inventory.Stored == true,
					count = #Inventory.Guids,
					quality = Inventory.Quality or ""
				})
			end
		end
	end

	return t17
end
t16.bagCount = function(p76, p77)
	local n3 = 0

	for _, v in ipairs(t16.stacks()) do
		if v.name == p76 then
			if not v.stored and (not p77 or v.mods == "") then
				n3 += v.count
			end
		end
	end

	return n3
end
t16.bagStack = function(p78, p79)
	for _, v in ipairs(t16.stacks()) do
		if v.name == p78 and not v.stored then
			if p79 == nil then
				return v
			end

			if p79(v) then
				return v
			end
		end
	end

	return nil
end

do
	t16.bagFull = function()
		local BackpackItems = t15.ctrl("BackpackItems")

		if not BackpackItems or type(BackpackItems.IsFull) ~= "function" then
			return false
		end

		local ok, result = pcall(BackpackItems.IsFull)

		return ok and result == true
	end
end

local t18 = {
	to = function(p80, p81)
		local Character = LocalPlayer.Character
		local v197 = v56()
		local v198 = v58()

		if Character and v197 then
			if p80 then
				if v198 and v198.Sit then
					v198.Sit = false
					task.wait(0.1)
				end

				local cFrame = p81 and CFrame.lookAt(p80, Vector3.new(p81.X, p80.Y, p81.Z)) or CFrame.new(p80)

				pcall(function()
					Character:PivotTo(cFrame)
					v197.AssemblyLinearVelocity = Vector3.zero
				end)

				return true
			end
		end

		return false
	end
}

t18.near = function(p82, p83, p84)
	local v200 = t16.posOf(p82)
	local v201 = v56()

	if not v200 or not v201 then
		return false
	end

	local v202 = p83 or 4

	if (v201.Position - v200).Magnitude <= (p84 or v202 + 3) then
		return true
	end

	local v203 = t16.ownPlot()
	local Position = v203 and t16.posOf(v203)

	Position = Position or v201.Position

	local vector3 = Vector3.new(Position.X - v200.X, 0, Position.Z - v200.Z)

	if vector3.Magnitude < 1 then
		vector3 = Vector3.new(v201.Position.X - v200.X, 0, v201.Position.Z - v200.Z)
	end

	if vector3.Magnitude < 0.5 then
		vector3 = Vector3.new(0, 0, 1)
	end

	t18.to(v200 + vector3.Unit * v202 + Vector3.new(0, 3, 0), v200)
	task.wait(0.2)

	return true
end
t18.bakery = function()
	local v206 = t16.ownPlot()
	local v207 = v206 and t16.posOf(v206)

	if v207 then
		return t18.to(v207 + Vector3.new(0, 5, 0))
	end

	return false
end
t18.market = function()
	local Stands = workspace:FindFirstChild("Stands")
	local GeneralIngredients = Stands and Stands:FindFirstChild("GeneralIngredients")

	if GeneralIngredients then
		return t18.near(GeneralIngredients, 6, 0)
	end

	return false
end
t18.eventHub = function()
	local EventHub = workspace:FindFirstChild("EventHub")

	if EventHub then
		return t18.to(t16.posOf(EventHub) + Vector3.new(0, 4, 0))
	end

	return false
end

local t19 = {
	list = function(p85)
		local t20 = {}
		local v213 = t15.lookup()
		local Config = t15.shared("Placeable.Config")

		for _, v in ipairs(t16.keys("Machine")) do
			local Machine = t16.key("Machine", v)

			if Machine then
				local MachineType = Machine.MachineType

				if p85 == nil or MachineType == p85 or p85 == "Display" and Config and Config.IsDisplayCase(MachineType) then
					local v219 = v213 and v213.FindByPlacementId(v)

					if v219 then
						table.insert(t20, {
							id = v,
							row = Machine,
							model = v219,
							kind = MachineType
						})
					end
				end
			end
		end

		return t20
	end,
	send = function(p86, p87, p88)
		local v220 = p88 and table.clone(p88) or {}

		v220.PlacementId = p86.id
		v220.Action = p87

		return v145("MachineAction", v220)
	end,
	busy = function(p89)
		return p89.State == "Cooking" or p89.State == "Mixing" or p89.State == "Working" or p89.State == "Assembling"
	end
}

t19.finished = function(p90)
	if p90.State == "Ready" or p90.State == "Done" then
		return true
	end

	if t19.busy(p90) then
		return v42(p90.StartedAt, 0) > 0 and t16.now() >= v42(p90.StartedAt, 0) + v42(p90.Duration, 0) + 0.3
	end

	return p90.State == "Idle" and type(p90.Outputs) == "table" and #p90.Outputs > 0
end
t19.level = function(p91)
	local Config = t15.shared("Placeable.Config")

	return Config and Config.GetLevel(p91.kind, v42(p91.row.Level, 1)) or nil
end
t19.loaded = function(p92)
	local t21 = {}
	local Inputs = type(p92.Inputs) == "table" and p92.Inputs or {}

	for _, Input in ipairs(Inputs) do
		local ItemName = Input.ItemName
		local v227 = t21[Input.ItemName]

		t21[ItemName] = (v227 or 0) + v42(Input.Count, 1)
	end

	return t21
end

local t22

t22 = {
	note = "Idle",
	recipeCache = nil,
	byName = {},
	need = {},
	skipShape = {},
	recipes = function()
		if t22.recipeCache then
			return t22.recipeCache
		end

		local RecipeData = t15.shared("RecipeData")
		local ItemRegistry = t15.shared("ItemModules.ItemRegistry")

		if not RecipeData or not ItemRegistry then
			return {}
		end

		local recipeCache = {}
		local t23 = {}
		local Recipes = RecipeData.Recipes or {}

		for _, Recipe in ipairs(Recipes) do
			local v236 = type(Recipe.Inputs) == "table" and Recipe.Inputs[1]
			local Name = Recipe.Output and Recipe.Output.Name
			local ModifierInputs = type(Recipe.ModifierInputs) == "table" and Recipe.ModifierInputs or Recipe.ModifierInput and { Recipe.ModifierInput } or {}

			if Name and v236 and #Recipe.Inputs == 1 and #ModifierInputs <= 1 and not Recipe.Age and RecipeData.GetMixerRecipe(v236.Name) and not t23[Name] then
				t23[Name] = true

				local ItemName = ModifierInputs[1] and ModifierInputs[1].ItemName or nil
				local ok, result = pcall(ItemRegistry.GetDisplayName, Name)
				local v242 = v42(Recipe.YieldCount, 1)

				if v242 <= 1 then
					local ipairs_ = ipairs
					local OvenShapes = RecipeData.OvenShapes or {}

					for _, OvenShape in ipairs_(OvenShapes) do
						if OvenShape.Id == Recipe.ShapeId then
							v242 = v42(OvenShape.YieldCount, 1)
						end
					end
				end

				local ok2, result2 = pcall(ItemRegistry.GetPrice, Name)
				local ok3, result3 = pcall(ItemRegistry.GetDifficulty, Name)
				local v251 = v42
				local v252 = type(RecipeData.BakeSecondsByDifficulty) == "table"

				if v252 then
					v252 = RecipeData.BakeSecondsByDifficulty[ok3 and v42(result3, 1) or 1]
				end

				table.insert(recipeCache, {
					secs = v251(v252, 30),
					out = Name,
					name = ok and type(result) == "string" and result or v60(Name),
					shape = Recipe.ShapeId,
					dough = v236.Name,
					flavor = ItemName,
					token = ModifierInputs[1] and ModifierInputs[1].Token or nil,
					yield = math.max(1, v242),
					price = ok2 and v42(result2, 0) or 0
				})
			end
		end

		table.sort(recipeCache, function(p93, p94)
			return p93.price * p93.yield / (p93.secs + 15) > p94.price * p94.yield / (p94.secs + 15)
		end)
		t22.recipeCache = recipeCache

		for _, v in ipairs(recipeCache) do
			t22.byName[v.name] = v
		end

		return recipeCache
	end,
	names = function()
		local t24 = {}

		for _, v in ipairs(t22.recipes()) do
			table.insert(t24, v.name)
		end

		return t24
	end,
	ingredients = function(p95)
		local RecipeData = t15.shared("RecipeData")
		local v259 = RecipeData and RecipeData.GetMixerRecipe(p95.dough)
		local t25 = {}
		local n4 = 0
		local Ingredients = v259 and v259.Ingredients or {}

		for _, Ingredient in ipairs(Ingredients) do
			t25[Ingredient.Name] = (t25[Ingredient.Name] or 0) + v42(Ingredient.Count, 1)
			n4 += v42(Ingredient.Count, 1)
		end

		if p95.flavor then
			t25[p95.flavor] = (t25[p95.flavor] or 0) + 1
			n4 += 1
		end

		return t25, n4
	end,
	stands = function()
		local StandConfig = t15.shared("StandConfig")
		local v266 = t16.recipesFound()
		local t26 = {}
		local v268 = type(StandConfig) == "table" and StandConfig or {}

		for k, v in pairs(v268) do
			if type(v) == "table" then
				if v.Sets then
					local Stand = t16.key("Stand", k)
					local v272 = v266 >= v42(v.RequiredRecipesDiscovered, 0)
					local ipairs_ = ipairs
					local Slots = Stand and type(Stand.Slots) == "table" and Stand.Slots or {}

					for _, Slot in ipairs_(Slots) do
						if type(Slot) == "table" and Slot.ItemId then
							local v277 = t26[Slot.ItemId]
							local t27 = {
								stand = k,
								index = Slot.Index,
								price = v42(Slot.Price, 0),
								stock = v42(Slot.Stock, 0),
								open = v272
							}

							if v277 then
								if not t27.open or not (v277.stock < t27.stock) then
									continue
								end
							end

							t26[Slot.ItemId] = t27
						end
					end
				end
			end
		end

		return t26
	end
}
t22.canSource = function(p96, p97)
	local v279 = t22.ingredients(p96)

	for k, v in pairs(v279) do
		local v282 = p97[k]

		if not (t16.bagCount(k, true) < v) or v282 and v282.open then
			continue
		end

		return false
	end

	return true
end
t22.mixerCap = function()
	local n5 = 0
	local v284, v285, v286 = ipairs(t19.list("Mixer"))
	local v287 = geniter(v284, v285, v286)
	local v288 = table.pack(v287())

	if v288[1] then
		local v289 = v288[3]

		while true do
			local v290 = t19.level(v289)

			n5 = math.max(n5, v42(v290 and v290.MaxIngredients, 2))

			local v291 = table.pack(v287())

			if not v291[1] then
				break
			end

			v289 = v291[3]
		end
	end

	return n5
end
t22.target = function()
	local v292 = t22.recipes()

	if t3.bakeTarget then
		if t22.byName[t3.bakeTarget] then
			return t22.byName[t3.bakeTarget]
		end
	end

	local RecipeData = t15.shared("RecipeData")
	local v294 = t16.lockedPlaces()
	local v295 = t22.stands()
	local v296 = t22.mixerCap()

	for _, v in ipairs(v292) do
		local _, v300 = t22.ingredients(v)

		if RecipeData and RecipeData.IsLocked(v.out, v294) or not (v300 <= v296) or t22.skipShape[v.out] or not t22.canSource(v, v295) then
			continue
		end

		return v
	end

	return v292[#v292]
end
t22.doughMatch = function(p98)
	local function v301(p99)
		if p98.token then
			return string.find(p99.mods, p98.token, 1, true) ~= nil
		end

		return p99.mods == ""
	end

	return v301
end
t22.acted = function(p100, p101)
	return v40("mach:" .. p100.id, p101 or 1.5)
end
t22.takeFinished = function()
	local v302, v303, v304 = ipairs({
		"Oven",
		"Mixer"
	})
	local v305 = geniter(v302, v303, v304)
	local v306 = table.pack(v305())

	if v306[1] then
		local v307 = v306[3]

		while true do
			for _, v in ipairs(t19.list(v307)) do
				if t19.finished(v.row) and not v40("take:" .. v.id) then
					if t16.bagFull() then
						t22.note = "Your backpack is full"

						return true
					end

					t18.near(v.model, 4)
					t19.send(v, "Interact")
					v40("take:" .. v.id, 2)

					local stats = t2.stats

					stats.taken += 1
					t22.note = "Took items out of the " .. v60(v307)

					return true
				end
			end

			local v311 = table.pack(v305())

			if not v311[1] then
				break
			end

			v307 = v311[3]
		end
	end

	return false
end
t22.stock = function()
	local Slots = t15.shared("Placeable.Slots")
	local ItemRegistry = t15.shared("ItemModules.ItemRegistry")

	if not Slots or not ItemRegistry then
		return false
	end

	local t28 = {}

	for _, v in ipairs(t16.stacks()) do
		if not v.stored and ItemRegistry.IsSellableProduct(v.name) then
			local ok, result = pcall(ItemRegistry.GetPrice, v.name, v.quality ~= "" and v.quality or nil)
			local v319 = ok and v42(result, 0)

			v.price = v319 or 0
			table.insert(t28, v)
		end
	end

	table.sort(t28, function(p102, p103)
		return p102.price > p103.price
	end)

	if #t28 == 0 then
		return false
	end

	for _, v in ipairs(t19.list("Display")) do
		if v40("stock:" .. v.id) then
			continue
		end

		for _, v2 in ipairs(t28) do
			local ok, result = pcall(Slots.FindEmptySlot, v.model, v.kind, v2.name)

			if ok and result then
				t18.near(v.model, 4)
				t19.send(v, "Interact", {
					ItemName = v2.name,
					StackId = v2.id,
					SlotIndex = Slots.GetSlotIndex(result)
				})
				v40("stock:" .. v.id, 0.8)

				local stats = t2.stats

				stats.stocked += 1
				t22.note = "Put " .. v60(v2.name) .. " in the display case"

				return true
			end
		end
	end

	return false
end
t22.oven = function(p104)
	local Config = t15.shared("Placeable.Config")
	local v328, v329, v330 = ipairs(t19.list("Oven"))
	local v331 = geniter(v328, v329, v330)
	local v332, row

	while true do
		local v334 = table.pack(v331())

		if v334[1] then
			v332 = v334[3]
			row = v332.row

			if not t22.acted(v332) then
				break
			end
		else
			return false
		end
	end

	local v335

	while true do
		local n6 = 1

		if Config and type(Config.GetBatchSize) == "function" then
			local ok, result = pcall(Config.GetBatchSize, v332.kind, v42(row.Level, 1))

			n6 = ok and math.max(1, v42(result, 1)) or 1
		end

		local n7 = 0
		local ipairs_ = ipairs
		local Inputs = type(row.Inputs) == "table" and row.Inputs or {}

		for _, Input in ipairs_(Inputs) do
			n7 += v42(Input.Count, 1)
		end

		v335 = t16.bagStack(p104.dough, t22.doughMatch(p104))

		if row.State == "Idle" and n7 == 0 and v335 then
			break
		end

		if row.State ~= "Loaded" then
			while true do
				local v344 = table.pack(v331())

				if v344[1] then
					v332 = v344[3]
					row = v332.row

					if not t22.acted(v332) then
						break
					end
				else
					return false
				end
			end

			continue
		end

		if v335 and n7 < n6 then
			t18.near(v332.model, 4)
			t19.send(v332, "Interact", {
				ItemName = v335.name,
				StackId = v335.id
			})
			t22.acted(v332, 1.2)
			t22.note = "Adding more " .. v60(p104.dough) .. " to the oven"

			return true
		end

		local Inputs2 = row.Inputs and row.Inputs[1]
		local shape = p104.shape

		if Inputs2 and Inputs2.ItemName ~= p104.dough then
			local RecipeData = t15.shared("RecipeData")

			for _, v in ipairs(t22.recipes()) do
				if v.dough == Inputs2.ItemName then
					shape = v.shape

					break
				end
			end

			if RecipeData then
				shape = shape or "BakingTray"
			end
		end

		t18.near(v332.model, 4)
		t19.send(v332, "StartBaking", {
			ShapeId = shape,
			Quality = t3.bakeQuality or "Perfect"
		})
		t22.acted(v332, 2)

		local stats = t2.stats

		stats.bakes += 1
		t22.note = "Baking " .. p104.name

		return true
	end

	t18.near(v332.model, 4)
	t19.send(v332, "Interact", {
		ItemName = v335.name,
		StackId = v335.id
	})
	t22.acted(v332, 1.2)
	t22.note = "Loading " .. v60(p104.dough) .. " into the oven"

	return true
end
t22.mixer = function(p105)
	local v351, v352 = t22.ingredients(p105)

	for _, v in ipairs(t19.list("Mixer")) do
		local row = v.row

		if row.State ~= "Idle" or t22.acted(v) then
			continue
		end

		local v356 = t19.level(v)

		if v42(v356 and v356.MaxIngredients, 2) < v352 then
			t22.note = "Your mixer is too small for " .. p105.name .. " (needs " .. v352 .. " slots)"

			return false
		end

		local v357 = t19.loaded(row)

		for k, v2 in pairs(v357) do
			if not ((v351[k] or 0) < v2) then
				continue
			end

			t18.near(v.model, 4)
			t19.send(v, "ReturnItems")
			t22.acted(v, 1.5)
			t22.note = "Clearing the mixer"

			return true
		end

		local v360 = true

		for k, v2 in pairs(v351) do
			if not ((v357[k] or 0) < v2) then
				continue
			end

			v360 = false

			local v363 = t16.bagStack(k, function(p106)
				return p106.mods == ""
			end)

			if not v363 then
				if not v31("pantryTake") or not t22.fromPantry(k) then
					t22.need[k] = true

					continue
				end

				return true
			end

			t18.near(v.model, 4)
			t19.send(v, "Interact", {
				ItemName = k,
				StackId = v363.id
			})
			t22.acted(v, 0.9)
			t22.note = "Adding " .. v60(k) .. " to the mixer"

			return true
		end

		if not v360 then
			continue
		end

		t18.near(v.model, 4)
		t19.send(v, "StartMixing", {
			RecipeName = p105.dough
		})
		t22.acted(v, 2)

		local stats = t2.stats

		stats.mixes += 1
		t22.note = "Mixing " .. v60(p105.dough)

		return true
	end

	return false
end
t22.fromPantry = function(p107)
	local v365

	for _, v in ipairs(t16.stacks()) do
		if v.name == p107 then
			if v.stored and v.mods == "" then
				v365 = v

				break
			end
		end
	end

	if not v365 or t16.bagFull() or v40("pantry:" .. p107, 2) then
		return false
	end

	local v368 = t19.list("Storage")[1]

	if not v368 then
		return false
	end

	t18.near(v368.model, 4)
	t19.send(v368, "RemoveItem", {
		StackId = v365.id
	})

	local stats = t2.stats

	stats.pantry += 1
	t22.note = "Took " .. v60(p107) .. " out of the pantry"

	return true
end
t22.voucher = function()
	if v42(t16.get("Vouchers").FinishBake, 0) <= 0 then
		return false
	end

	for _, v in ipairs(t19.list("Oven")) do
		local row = v.row

		if row.State ~= "Cooking" then
			continue
		end

		local v373 = v42(row.StartedAt, 0) + v42(row.Duration, 0) - t16.now()

		if v42(t3.voucherMin, 120) <= v373 and not v40("voucher:" .. v.id, 10) then
			t18.near(v.model, 4)
			t19.send(v, "FinishBake")

			local stats = t2.stats

			stats.vouchers += 1
			t22.note = "Used a free Finish Bake voucher"

			return true
		end
	end

	return false
end
t22.buy = function(p108)
	local v375 = t22.ingredients(p108)
	local v376 = t22.stands()
	local v377 = math.max(1, v42(t3.buyBatches, 3))

	for k, v in pairs(v375) do
		if not (t16.bagCount(k, true) < v * v377) then
			continue
		end

		local v380 = v376[k]

		if not v380 then
			t22.note = "No stand sells " .. v60(k)

			continue
		end

		if not v380.open then
			t22.note = "The " .. v60(k) .. " stand is still locked"

			continue
		end

		if v380.stock <= 0 then
			t22.note = v60(k) .. " is sold out, waiting for a delivery"

			continue
		end

		if t16.spendable() < v380.price then
			t22.note = "Not enough cash for " .. v60(k)

			continue
		end

		if t16.bagFull() then
			t22.note = "Your backpack is full"

			continue
		end

		if v40("buy:" .. k, 0.6) then
			continue
		end

		local Stands = workspace:FindFirstChild("Stands")
		local v382 = Stands and Stands:FindFirstChild(v380.stand)

		if v382 then
			t18.near(v382, 4, 9)
		end

		if not v145("BuyStandSlot", {
			OpId = v148(),
			StandId = v380.stand,
			SlotIndex = v380.index
		}) then
			continue
		end

		local stats = t2.stats

		stats.bought += 1

		local stats2 = t2.stats

		stats2.spent += v380.price
		t22.note = "Bought " .. v60(k)

		return true
	end

	return false
end
t22.step = function()
	if not t15.sc() then
		t22.note = "Waiting for the game to load"

		return
	end

	if #t19.list(nil) == 0 then
		t22.note = "No machines found, build your bakery first"

		return
	end

	if t22.takeFinished() then
		return
	end

	if v31("useVouchers") and t22.voucher() then
		return
	end

	if v31("autoStock") and t22.stock() then
		return
	end

	local v385 = t22.target()

	if not v385 then
		t22.note = "No recipe found"

		return
	end

	table.clear(t22.need)

	if t22.oven(v385) then
		return
	end

	if t22.mixer(v385) then
		return
	end

	if v31("autoBuyIngredients") and next(t22.need) and t22.buy(v385) then
		return
	end

	if next(t22.need) and not v31("autoBuyIngredients") then
		local t29 = {}

		for k in pairs(t22.need) do
			table.insert(t29, v60(k))
		end

		t22.note = "Missing " .. table.concat(t29, ", ") .. " (turn on Auto Buy Ingredients)"
	elseif not (t22.note ~= "Idle" and string.find(t22.note, "Waiting")) then
		t22.note = "Waiting for machines (" .. v385.name .. ")"
	end
end
t22.text = function()
	local v388 = t22.target()
	local v390 = "Now: " .. (v31("autoBake") and t22.note or "Off")
	local baking = v388 and v388.name .. "  ($" .. v51(v388.price) .. " x" .. v388.yield .. ")" or "Nothing"
	local t30 = {
		v390,
		"Baking: " .. baking
	}

	if v388 then
		local v392 = t22.ingredients(v388)
		local t31 = {}

		for k, v in pairs(v392) do
			table.insert(t31, v60(k) .. " " .. t16.bagCount(k, true) .. "/" .. v)
		end

		table.sort(t31)
		table.insert(t30, "Ingredients: " .. table.concat(t31, "   "))
	end

	local t32 = {}

	for _, v in ipairs(t19.list(nil)) do
		if v.kind == "Mixer" or v.kind == "Oven" then
			local row = v.row
			local v400 = t19.busy(row) and math.max(0, v42(row.StartedAt, 0) + v42(row.Duration, 0) - t16.now()) or nil

			table.insert(t32, v60(v.kind) .. ": " .. tostring(row.State) .. (v400 and v400 > 0 and " " .. math.ceil(v400) .. "s" or ""))
		end
	end

	table.insert(t30, #t32 > 0 and table.concat(t32, "   ") or "Machines: none found")

	return table.concat(t30, "\n")
end

local t33

t33 = {
	note = "Idle",
	checkout = function()
		local VisualConfig = t15.shared("Npc.VisualConfig")
		local v403 = v42(VisualConfig and VisualConfig.CheckoutServerDistance, 18) - 6

		for _, v in ipairs(CollectionService:GetTagged("Npc")) do
			if v:IsA("Model") then
				if v:GetAttribute("CheckoutOwnerUserId") ~= LocalPlayer.UserId or v:GetAttribute("CheckoutManual") ~= true and v:GetAttribute("CheckoutReady") ~= true or v40("co:" .. v:GetDebugId(), 3) then
					continue
				end

				t18.near(v, math.min(6, v403), v403)

				if not v145("CheckoutCustomer", {
					Customer = v
				}) then
					continue
				end

				local stats = t2.stats

				stats.checkouts += 1
				t33.note = "Checked out a customer"

				return true
			end
		end

		return false
	end,
	vault = function()
		local Vault = t16.get("Vault")

		if v42(Vault.Balance, 0) > 0 and not v40("vault", 3) then
			local v408 = t19.list("CashRegister")[1]

			if v408 then
				t18.near(v408.model, 4, 10)
			end

			if v145("CollectVault", {
				OpId = v148()
			}) then
				local stats = t2.stats

				stats.vault += v42(Vault.Balance, 0)
				t33.note = "Collected $" .. v51(Vault.Balance) .. " from the vault"

				return true
			end
		end

		return false
	end
}
t33.tips = function()
	local TipJar = t16.get("TipJar")

	if v42(TipJar.Balance, 0) > 0 and not v40("tips", 3) then
		local v411 = t16.ownPlot()

		if v411 then
			for _, descendant in ipairs(v411:GetDescendants()) do
				if descendant:IsA("Model") and string.find(descendant.Name, "TipJar") then
					t18.near(descendant, 4, 10)

					break
				end
			end
		end

		if v145("CollectTipJar", {
			OpId = v148()
		}) then
			local stats = t2.stats

			stats.tips += v42(TipJar.Balance, 0)
			t33.note = "Collected $" .. v51(TipJar.Balance) .. " in tips"

			return true
		end
	end

	return false
end
t33.openStore = function()
	if v40("openStore", 10) then
		return false
	end

	local v415 = t16.ownPlot()
	local descendants = v415 and v415:GetDescendants() or {}

	for _, descendant in ipairs(descendants) do
		if descendant:GetAttribute("StoreOpen") ~= false or not v145("SetStoreOpen", {
			Open = true
		}) then
			continue
		end

		pcall(function()
			descendant:SetAttribute("StoreOpen", true)
		end)

		local stats = t2.stats

		stats.opened += 1
		t33.note = "Opened the bakery"

		return true
	end

	return false
end
t33.pickup = function()
	local ItemDrops = workspace:FindFirstChild("ItemDrops")
	local v421 = t16.ownPlot()
	local v422 = v421 and t16.posOf(v421)

	if not ItemDrops or not v422 or t16.bagFull() then
		return false
	end

	for _, child in ipairs(ItemDrops:GetChildren()) do
		local v425 = t16.posOf(child)

		if v425 and (v425 - v422).Magnitude < 90 and not v40("drop:" .. child:GetDebugId(), 4) then
			t18.near(child, 2, 6)

			if not v145("PickupDrop", {
				Drop = child
			}) then
				continue
			end

			local stats = t2.stats

			stats.drops += 1
			t33.note = "Picked up a dropped item"

			return true
		end
	end

	return false
end

local t34

t34 = {
	note = "Idle",
	upgrade = function()
		local Config = t15.shared("Placeable.Config")

		if not Config then
			return false
		end

		local upgradeTypes = t3.upgradeTypes
		local v430 = type(upgradeTypes) ~= "table" or next(upgradeTypes) == nil

		for _, v in ipairs(t19.list(nil)) do
			if (v430 or upgradeTypes[v60(v.kind)]) and not v40("upg:" .. v.id) then
				local ok, result, result2 = pcall(Config.GetNextLevel, v.kind, v42(v.row.Level, 1))

				if not ok or not result or type(result2) ~= "table" or not (v42(result2.Cost, 0) > 0) then
					continue
				end

				local v436 = t16.spendable()

				if not (v42(result2.Cost, 0) <= v436) then
					continue
				end

				t18.near(v.model, 4)
				v145("UpgradeMachine", {
					OpId = v148(),
					PlacementId = v.id,
					ExpectedLevel = v42(v.row.Level, 1),
					ExpectedCost = v42(result2.Cost, 0)
				})
				v40("upg:" .. v.id, 4)

				local stats = t2.stats

				stats.upgrades += 1
				t34.note = "Upgraded " .. v60(v.kind) .. " to level " .. result

				if v31("hookUpgrade") then
					task.spawn(t14.send, "Machine Upgraded", "**" .. v60(v.kind) .. "** is now level **" .. result .. "** for $" .. v51(result2.Cost) .. ".", 2278750)
				end

				return true
			end
		end

		return false
	end
}
t34.promote = function()
	local HelperData = t15.shared("HelperData")

	if not HelperData then
		return false
	end

	for _, v in ipairs(t16.keys("Helper")) do
		local Helper = t16.key("Helper", v)

		if Helper and not v40("promo:" .. v) then
			local v442 = v42(Helper.Level, 1)
			local Ranks = HelperData.Ranks and HelperData.Ranks[v442]

			if not Ranks then
				continue
			end

			if not Ranks.XpToNext or not (v442 < v42(HelperData.MaxLevel, 3)) or not (Ranks.XpToNext <= v42(Helper.Xp, 0)) then
				continue
			end

			local v444 = t16.spendable()

			if not (v42(Ranks.PromoteCost, 0) <= v444) then
				continue
			end

			v145("PromoteHelper", {
				HelperUid = v
			})
			v40("promo:" .. v, 15)

			local stats = t2.stats

			stats.promotes += 1

			local GivenName = type(Helper.GivenName) == "string" and Helper.GivenName ~= "" and Helper.GivenName or v60(Helper.SpeciesId)

			t34.note = "Promoted " .. GivenName

			if v31("hookPromote") then
				task.spawn(t14.send, "Helper Promoted", "**" .. GivenName .. "** got promoted for $" .. v51(Ranks.PromoteCost) .. ".", 16096779)
			end

			return true
		end
	end

	return false
end
t34.SLOT_ORDER = {
	CashRegister = 1,
	Workstation = 2,
	AssemblyBench = 3,
	Storage = 4,
	Oven = 5,
	Mixer = 6
}
t34.assign = function()
	local v447 = t15.lookup()

	if not v447 then
		return false
	end

	local t35 = {}
	local t36 = {}

	for _, v in ipairs(t16.keys("Helper")) do
		local Helper = t16.key("Helper", v)

		if Helper then
			local AssignedPlacementId = Helper.AssignedPlacementId or ""

			if AssignedPlacementId == "" then
				table.insert(t36, {
					uid = v,
					h = Helper
				})
			else
				t35[AssignedPlacementId] = (t35[AssignedPlacementId] or 0) + 1
			end
		end
	end

	if #t36 == 0 then
		return false
	end

	local t37 = {}

	for _, v in ipairs(t19.list(nil)) do
		local ok, result = pcall(v447.HelperSlots, v.model)

		if (t35[v.id] or 0) < (ok and v42(result, 0) or 0) then
			table.insert(t37, v)
		end
	end

	table.sort(t37, function(p109, p110)
		return (t34.SLOT_ORDER[p109.kind] or 9) < (t34.SLOT_ORDER[p110.kind] or 9)
	end)

	local v459 = t37[1]
	local v460 = t36[1]

	if not v459 or not v460 or v40("assign:" .. v460.uid, 6) then
		return false
	end

	v145("AssignHelper", {
		HelperUid = v460.uid,
		PlacementId = v459.id
	})

	local stats = t2.stats

	stats.assigned += 1
	t34.note = "Put " .. (type(v460.h.GivenName) == "string" and v460.h.GivenName ~= "" and v460.h.GivenName or v60(v460.h.SpeciesId)) .. " to work at the " .. v60(v459.kind)

	return true
end

do
	t34.expand = function()
		local v462 = t16.ownPlot()

		if not v462 or v40("expand", 8) then
			return false
		end

		local v463 = v462:GetAttribute("BuildingLevel") ~= nil and v462

		v463 = v463 or nil

		if not v463 then
			for _, descendant in ipairs(v462:GetDescendants()) do
				if descendant:GetAttribute("BuildingLevel") ~= nil then
					v463 = descendant

					break
				end
			end
		end

		if not v463 or type(v463:GetAttribute("BuildingFinishAt")) == "number" then
			return false
		end

		local BuildingThemes = t15.shared("Build.BuildingThemes")
		local v467 = v42(v463:GetAttribute("BuildingLevel"), 1)
		local v468 = BuildingThemes and type(BuildingThemes.Upgrades) == "table"

		v468 = v468 and BuildingThemes.Upgrades[v467 + 1]

		if type(v468) ~= "table" or t16.spendable() < v42(v468.Cost, 0) then
			return false
		end

		v145("ExpandBuilding", {
			OpId = v148(),
			ExpectedLevel = v467,
			ExpectedCost = v42(v468.Cost, 0)
		})

		local stats = t2.stats

		stats.expands += 1
		t34.note = "Started expanding the bakery to level " .. v467 + 1

		if v31("hookUpgrade") then
			task.spawn(t14.send, "Bakery Expanding", "Started expanding the bakery to level **" .. v467 + 1 .. "** for $" .. v51(v468.Cost) .. ".", 2278750)
		end

		return true
	end
end

do
	t34.helperText = function()
		local HelperData = t15.shared("HelperData")
		local t38 = {}

		for _, v in ipairs(t16.keys("Helper")) do
			local Helper = t16.key("Helper", v)

			if Helper then
				local v475 = v42(Helper.Level, 1)
				local Ranks = HelperData and HelperData.Ranks and HelperData.Ranks[v475]

				table.insert(t38, (type(Helper.GivenName) == "string" and Helper.GivenName ~= "" and Helper.GivenName or v60(Helper.SpeciesId)) .. " - " .. (Ranks and Ranks.Name or "Level " .. v475) .. (Ranks and Ranks.XpToNext and " " .. v42(Helper.Xp, 0) .. "/" .. Ranks.XpToNext .. " XP" or "") .. ((Helper.AssignedPlacementId or "") ~= "" and "  (working)" or "  (free)"))
			end
		end

		return #t38 > 0 and table.concat(t38, "\n") or "No helpers yet."
	end
end

local t39 = {
	note = "Idle"
}

do
	t39.discoveries = function()
		local n8 = 0

		for _, v in ipairs(t16.keys("Discovery")) do
			local Discovery = t16.key("Discovery", v)

			if Discovery and not (Discovery.RewardClaimed ~= false or string.sub(v, 1, 5) ~= "Item:" or v40("disc:" .. v, 30)) then
				local v482 = string.sub(v, 6)
				local v483, v484 = string.match(v482, "^([^|]+)|Flavor:(.+)$")
				local v485 = v483 or v482

				v145("ClaimDiscoveryReward", {
					ItemName = v485,
					Flavor = v484
				})
				n8 += 1

				local stats = t2.stats

				stats.discoveries += 1

				if v31("hookDiscovery") then
					task.spawn(t14.send, "Discovery Reward", "Claimed the reward for **" .. v60(v485) .. (v484 and " (" .. v60(v484) .. ")" or "") .. "**.", 9133302)
				end

				task.wait(0.3)
			end
		end

		if n8 > 0 then
			t39.note = "Claimed " .. n8 .. " discovery reward" .. (n8 == 1 and "" or "s")
		end

		return n8
	end
end

t39.daily = function()
	if v40("daily", 900) then
		return false
	end

	v145("ClaimDailyLogin")

	local stats = t2.stats

	stats.logins += 1
	t39.note = "Asked for the daily login reward"

	return true
end
t39.mail = function()
	local Mailbox = t16.get("Mailbox")
	local Gifting = t15.shared("Gifting")
	local GiftController = t15.ctrl("GiftController", "Social")
	local n9 = 0
	local Gifts = type(Mailbox.Gifts) == "table" and Mailbox.Gifts or {}

	for _, Gift in ipairs(Gifts) do
		if type(Gift) == "table" and Gift.Id and not v40("gift:" .. tostring(Gift.Id), 30) then
			local v495 = true

			if Gifting and type(Gifting.CanOpen) == "function" then
				local ok, result = pcall(Gifting.CanOpen, Mailbox, Gift, t16.now())

				v495 = not ok or result ~= false
			end

			if v495 then
				if GiftController and type(GiftController.Open) == "function" then
					pcall(GiftController.Open, Gift.Id, "Panel")
				else
					v145("OpenGift", {
						OpId = math.random(1, 60000),
						GiftId = Gift.Id,
						Source = "Panel"
					})
				end

				n9 += 1

				local stats = t2.stats

				stats.gifts += 1
				task.wait(1.5)
			end
		end
	end

	if n9 > 0 then
		t39.note = "Opened " .. n9 .. " gift" .. (n9 == 1 and "" or "s")
	end

	return n9
end
t39.letter = function()
	local CreatorLetter = t16.get("CreatorLetter")

	if CreatorLetter.Arrived == true and CreatorLetter.Claimed ~= true then
		if not v40("letter", 60) then
			v145("ClaimCreatorLetter")
			t39.note = "Claimed the creator letter reward"

			return true
		end
	end

	return false
end

local t40

t40 = {
	note = "Idle",
	tree = function()
		if v40("tree", 25) then
			return false
		end

		local BakerySpruce_Trunk

		for _, v in ipairs(CollectionService:GetTagged("WinterTree")) do
			if t16.inOwnPlot(v) then
				BakerySpruce_Trunk = v

				break
			end
		end

		if not BakerySpruce_Trunk then
			local v504 = t16.ownPlot()

			BakerySpruce_Trunk = v504 and v504:FindFirstChild("BakerySpruce_Trunk", true)
		end

		if BakerySpruce_Trunk then
			t18.near(BakerySpruce_Trunk, 5, 12)
		end

		v145("WinterTreeCollect")

		local stats = t2.stats

		stats.crystals += 1
		t40.note = BakerySpruce_Trunk and "Collected ice crystals from your tree" or "Asked to collect ice crystals"

		return true
	end
}
t40.myTree = function()
	for _, v in ipairs(CollectionService:GetTagged("WinterTree")) do
		if t16.inOwnPlot(v) then
			return v
		end
	end

	return nil
end
t40.grow = function()
	local Winter = t15.shared("Winter")
	local v509 = t40.myTree()

	if Winter and v509 then
		if not v40("treeGrow", 15) then
			local v510 = v42(v509:GetAttribute(Winter.TreeLevelAttribute or "Level"), 1)
			local v511 = v509
			local GetAttribute = v509.GetAttribute
			local v513 = GetAttribute(v511, Winter.TreeGrowsAttribute or "GrowsAt")

			if type(v513) == "number" and t16.now() < v513 then
				t40.note = "Your tree is growing (" .. v43(v513 - t16.now()) .. " left)"

				return false
			end

			local v514 = type(Winter.TreeLevels) == "table" and Winter.TreeLevels[v510 + 1]

			if type(v514) ~= "table" then
				return false
			end

			if v42(t16.get("WinterWallet").IceCrystals, 0) < v42(v514.Cost, 0) then
				return false
			end

			t18.near(v509, 5, 14)
			v145("WinterTreeGrow")

			local stats = t2.stats

			stats.treeGrows += 1
			t40.note = "Started growing your tree to level " .. v510 + 1

			return true
		end
	end

	return false
end
t40.text = function()
	local WinterWallet = t16.get("WinterWallet")
	local v517 = v48(WinterWallet.IceCrystals)

	return "Ice Crystals: " .. v517 .. "   Wishes: " .. v48(WinterWallet.Wishes) .. "\nNow: " .. (v31("autoTree") and t40.note or "Off")
end

local t41, t42, v520, v521, v522, v523

do
	local t43 = {
		anyOn = function()
			return v31("autoBake") or v31("autoStock") or v31("autoCheckout") or v31("autoVault") or v31("autoTips") or v31("autoOpenStore") or v31("autoPickup")
		end,
		tick = function()
			if not t15.sc() then
				return
			end

			if v31("autoOpenStore") and t33.openStore() then
				return
			end

			if v31("autoCheckout") and t33.checkout() then
				return
			end

			if v31("autoVault") and t33.vault() then
				return
			end

			if v31("autoTips") and t33.tips() then
				return
			end

			if v31("autoPickup") and t33.pickup() then
				return
			end

			if v31("autoBake") then
				t22.step()
			elseif v31("autoStock") and not t22.stock() then
				t22.note = "Nothing to put out"
			end
		end
	}

	t43.loop = function()
		if t43.anyOn() then
			v36("Farm", 0.35, t43.tick)
		else
			v38("Farm")
		end
	end
	t43.text = function()
		return "Shop: " .. t33.note .. "\nCash: $" .. v51(t16.money()) .. "   Vault: $" .. v51(t16.get("Vault").Balance) .. " / " .. v51(t16.get("Vault").Capacity) .. "   Tips: $" .. v51(t16.get("TipJar").Balance)
	end
	t41 = {
		saved = {},
		game = {},
		isGame = function(p111)
			return not (p111.Name:find("Nucleus") or p111.Name:find("NEOX"))
		end
	}
	t41.apply = function(p112)
		local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

		if not PlayerGui then
			return
		end

		if p112 then
			for _, child in ipairs(PlayerGui:GetChildren()) do
				if child:IsA("ScreenGui") and child.Enabled then
					if t41.isGame(child) and t41.saved[child] == nil then
						t41.saved[child] = true
						child.Enabled = false
					end
				end
			end
		else
			for k in pairs(t41.saved) do
				if k.Parent then
					k.Enabled = true
				end
			end

			table.clear(t41.saved)
		end
	end

	local t44 = {
		track = function()
			local v530 = t16.money()

			if t2.lastCash and t2.lastCash < v530 then
				local stats = t2.stats

				stats.earned += v530 - t2.lastCash
			end

			t2.lastCash = v530
		end,
		account = function()
			local Wallet = t16.get("Wallet")
			local Vault = t16.get("Vault")
			local Discovery = t15.shared("Discovery")
			local v535 = Discovery and select(2, pcall(Discovery.TotalRecipes)) or "?"
			local v537 = "Cash: $" .. v51(Wallet.Money) .. "   Lifetime Earned: $" .. v51(Wallet.LifetimeEarned)
			local v538 = v51
			local v539 = "Vault: $" .. v51(Vault.Balance) .. " / " .. v51(Vault.Capacity) .. "   Tip Jar: $" .. v538(t16.get("TipJar").Balance)
			local v540 = "Recipes Found: " .. t16.recipesFound() .. " / " .. tostring(v535) .. "   Helpers: " .. #t16.keys("Helper") .. "   Machines: " .. #t16.keys("Machine")
			local t45 = {
				v537,
				v539,
				v540
			}

			return table.concat(t45, "\n")
		end,
		session = function()
			local stats = t2.stats
			local v542 = math.max((os.clock() - t2.startClock) / 3600, 0.016666666666666666)
			local t46 = {
				"Time: " .. v43(os.clock() - t2.startClock) .. "   Cash Earned: $" .. v51(stats.earned) .. "   Per Hour: $" .. v51(stats.earned / v542),
				"Customers Checked Out: " .. stats.checkouts .. "   Vault Collected: $" .. v51(stats.vault) .. "   Tips: $" .. v51(stats.tips),
				"Mixes: " .. stats.mixes .. "   Bakes: " .. stats.bakes .. "   Taken Out: " .. stats.taken .. "   Put On Display: " .. stats.stocked,
				"Ingredients Bought: " .. stats.bought .. " ($" .. v51(stats.spent) .. ")   Upgrades: " .. stats.upgrades .. "   Promotions: " .. stats.promotes,
				"Discovery Rewards: " .. stats.discoveries .. "   Gifts Opened: " .. stats.gifts .. "   Items Picked Up: " .. stats.drops,
				"Helpers Put To Work: " .. stats.assigned .. "   Pantry Takes: " .. stats.pantry .. "   Vouchers Used: " .. stats.vouchers .. "   Expansions: " .. stats.expands
			}

			return table.concat(t46, "\n")
		end,
		server = function()
			local n10 = 0

			pcall(function()
				n10 = math.floor(LocalPlayer:GetNetworkPing() * 1000)
			end)

			local v552 = "Players: " .. #Players:GetPlayers() .. " / " .. Players.MaxPlayers
			local v553 = "Ping: " .. n10 .. " ms"
			local v554 = "Server Age: " .. v43(workspace.DistributedGameTime)
			local v555 = string.sub(game.JobId, 1, 18)
			local v556 = #game.JobId > 18 and "..." or ""
			local t47 = {
				v552,
				v553,
				v554,
				"Job Id: " .. v555 .. v556
			}

			return table.concat(t47, "\n")
		end
	}

	t14 = {
		request = function()
			local request_ = type(request) == "function" and request

			return request_ or type(http_request) == "function" and http_request or type(syn) == "table" and syn.request or nil
		end,
		send = function(p113, p114, p115, p116)
			local v558 = p116 or {}
			local v559 = tostring(t3.webhook or "")

			if not v559:match("^https://") then
				return false, "Paste your Discord webhook link first."
			end

			local v560 = t14.request()

			if not v560 then
				return false, "Your executor can't send webhooks."
			end

			local t48 = {
				embeds = { {
					title = p113,
					description = p114,
					color = p115 or 9133302,
					author = {
						name = LocalPlayer.DisplayName .. " (@" .. LocalPlayer.Name .. ")"
					},
					thumbnail = {
						url = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. LocalPlayer.UserId .. "&width=150&height=150&format=png"
					},
					footer = {
						text = "NEOX HUB | Build a Bakery"
					},
					timestamp = DateTime.now():ToIsoDate()
				} }
			}
			local v562 = tostring(t3.pingId or ""):gsub("%D", "")

			if v558.ping then
				if v31("hookPing") and #v562 > 5 then
					t48.content = "<@" .. v562 .. ">"
				end
			end

			local ok, result = pcall(v560, {
				Url = v559,
				Method = "POST",
				Headers = {
					["Content-Type"] = "application/json"
				},
				Body = HttpService:JSONEncode(t48)
			})

			if ok then
				return true
			end

			return false, tostring(result)
		end,
		report = function()
			return t44.account() .. "\n\n" .. t44.session()
		end
	}
	t42 = {
		lastReport = os.clock(),
		bootAt = os.clock(),
		step = function()
			t44.track()

			if v31("autoAssign") then
				pcall(t34.assign)
			end

			if v31("autoExpand") then
				pcall(t34.expand)
			end

			if v31("autoMail") and not v40("mailScan", 20) then
				pcall(t39.mail)
			end

			if v31("autoLetter") then
				pcall(t39.letter)
			end

			if v31("autoTreeGrow") then
				pcall(t40.grow)
			end

			if v31("autoUpgrade") then
				pcall(t34.upgrade)
			end

			if v31("autoPromote") then
				pcall(t34.promote)
			end

			if v31("autoDiscovery") and not v40("discScan", 10) then
				pcall(t39.discoveries)
			end

			if v31("autoDaily") then
				pcall(t39.daily)
			end

			if v31("hookReport") then
				local v565 = os.clock() - t42.lastReport

				if v42(t3.hookEvery, 30) * 60 <= v565 then
					t42.lastReport = os.clock()
					task.spawn(t14.send, "Progress Report", t14.report(), 9133302)
				end
			end

			if v31("rejoinOn") then
				local v566 = os.clock() - t42.bootAt

				if v42(t3.rejoinHours, 3) * 3600 < v566 and not v40("timedRejoin", 600) then
					v78()
				end
			end

			if v31("hideScreen") then
				t41.apply(true)
			end
		end
	}

	local function v567(p117)
		local t49 = {}

		if type(p117) == "table" then
			for k, v in pairs(p117) do
				if type(k) == "number" then
					t49[tostring(v)] = true
				elseif v then
					t49[tostring(k)] = true
				end
			end
		elseif type(p117) == "string" and p117 ~= "" then
			t49[p117] = true
		end

		return t49
	end

	v520 = v28:CreateWindow({
		Title = "NEOX HUB",
		Subtitle = "Build a Bakery",
		Keybind = "RightControl",
		Size = UDim2.fromOffset(720, 480),
		ResetOnUnload = true,
		ErrorNotifications = false,
		Loading = {
			Title = "NEOX HUB",
			Text = "Loading Build a Bakery"
		},
		ConfigurationSaving = {
			Enabled = true,
			FolderName = "NEOX HUB",
			FileName = "BuildABakery",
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
				Entries = {
					{
						Title = "More Auto Features",
						Tag = "Dec 20, 2026",
						Changes = {
							"Added Auto Take Ingredients Out Of The Pantry",
							"Added Use Free Finish Bake Vouchers On Long Bakes",
							"Added Auto Put Free Helpers To Work",
							"Added Auto Expand My Bakery",
							"Added Auto Open Mailbox Gifts",
							"Added Auto Claim Creator Letter",
							"Added Auto Grow My Christmas Tree (Winter event)",
							"Display cases now get the most valuable pastries first"
						}
					},
					{
						Title = "Release",
						Tag = "Dec 20, 2026",
						Changes = {
							"Added Auto Bake (mixer, oven and take out)",
							"Added Pastry To Bake picker with auto best pick",
							"Added Auto Buy Ingredients from the market stands",
							"Added Auto Put Pastries In Display Cases",
							"Added Auto Checkout Customers",
							"Added Auto Collect Vault and Auto Collect Tip Jar",
							"Added Auto Open My Bakery",
							"Added Auto Pick Up Dropped Items",
							"Added Auto Upgrade Machines",
							"Added Auto Promote Helpers",
							"Added Auto Claim Discovery Rewards and Daily Login",
							"Added Auto Collect Ice Crystals (Winter event)",
							"Added Teleports, Stats, Webhook and Server tools"
						}
					}
				}
			} }
		}
	})

	local function v571()
		if not t2.alive then
			return
		end

		t2.alive = false
		table.clear(t5)
		pcall(t41.apply, false)
		pcall(t7.apply, false)

		if t2.fpsSet then
			v79(0)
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
		v19.NEOX_BAB_Unload = nil
	end

	v19.NEOX_BAB_Unload = function()
		v571()
		pcall(function()
			v28:Destroy()
		end)
	end
	pcall(function()
		v28:OnUnload(v571)
	end)
	pcall(function()
		v520:HeaderButton({
			Icon = "discord",
			Tooltip = "Copy Discord invite",
			Callback = function()
				v28:Copy("https://discord.gg/uC5e2NWFQX")
			end
		})
	end)
	v521 = function(p118, p119)
		task.spawn(function()
			local ok, result = pcall(p119)

			if not ok then
				v39("NEOX HUB", p118 .. " failed to load: " .. tostring(result), "Error")
			end
		end)
	end

	local function v576(p120, p121)
		task.spawn(function()
			local ok, result = pcall(p121)

			if not ok then
				v39("NEOX HUB", p120 .. " section failed: " .. tostring(result), "Error")
			end
		end)
	end

	v522 = function(p122)
		if type(p122) == "table" then
			return p122[1]
		end

		return p122
	end

	local function v579(p123, p124, p125, p126)
		local v580 = v39
		local v581 = p123
		local v582 = p124 and (p126 or "Done.")

		if not v582 then
			v582 = tostring(p125 or "Something went wrong.")
		end

		v580(v581, v582, p124 and "Success" or "Warning")
	end

	v523 = function()
		for _, v in ipairs(t10) do
			if type(v) == "table" and v.Value == true then
				if type(v.Set) == "function" then
					pcall(v.Set, v, false)
				end
			end
		end

		v38("Farm")
	end

	local function v585(p127)
		local function v586(p128)
			t3[p127] = p128
			t43.loop()
		end

		return v586
	end
	local function v587(p129, p130, p131, p132, p133)
		local _

		return p129:Dropdown({
			Title = p130,
			Values = p131,
			Multi = true,
			AllowNone = true,
			Flag = p132,
			Callback = function(p134)
				t3[p133] = v567(p134)
			end
		})
	end
	local function v591(p135, p136, p137, p138, p139)
		return p135:Dropdown({
			Title = p136,
			Values = p137,
			AllowNone = true,
			Flag = p138,
			Callback = function(p140)
				t3[p139] = v522(p140)
			end
		})
	end
	local function v592(p141, p142, p143, p144, p145)
		local v593 = p141
		local Input = p141.Input
		local t50 = {
			Title = p142,
			Placeholder = p145 or "0",
			Numeric = true,
			Flag = p143,
			Callback = function(p146)
				t3[p144] = math.max(0, math.floor(v42(p146, 0)))
			end
		}

		return Input(v593, t50)
	end
	local function v596()
		local Config = t15.shared("Placeable.Config")
		local t51 = {}
		local v599 = type(Config) == "table"

		v599 = v599 and Config or {}

		for k, v in pairs(v599) do
			if type(v) == "table" and type(v.Levels) == "table" then
				local n11 = 0

				for _ in pairs(v.Levels) do
					n11 += 1
				end

				if n11 > 1 then
					table.insert(t51, v60(k))
				end
			end
		end

		table.sort(t51)

		return t51
	end
	local function v604(p147)
		p147:Section("Bakery Status")
		v576("Bakery Status", function()
			v109(v126(p147, "Baking", "Checking..."), t22.text, 1)
		end)
		p147:Section("Auto Bake")
		v576("Auto Bake", function()
			t12.autoBake = v113(p147, "Auto Bake (Mix, Bake And Take Out)", "AutoBake", v585("autoBake"))
			v591(p147, "Pastry To Bake (Empty = Best One I Can Make)", t22.names(), "BakeTarget", "bakeTarget")
			t12.autoBuy = v113(p147, "Auto Buy Ingredients From The Market", "AutoBuyIngredients", v110("autoBuyIngredients"))
			v117(p147, "Ingredients To Keep (Batches)", "BuyBatches", 1, 10, 3, 1, v110("buyBatches"))
			v113(p147, "Auto Take Ingredients Out Of The Pantry", "PantryTake", v110("pantryTake"))
		end)
		p147:Section("Vouchers")
		v576("Vouchers", function()
			v109(v126(p147, "Vouchers", "Checking..."), function()
				return "Free Finish Bake Vouchers: " .. v48(t16.get("Vouchers").FinishBake) .. "   Used This Session: " .. t2.stats.vouchers
			end, 2)
			v113(p147, "Use Free Finish Bake Vouchers On Long Bakes", "UseVouchers", v110("useVouchers"))
			v117(p147, "Only When The Bake Has This Many Seconds Left", "VoucherMin", 30, 900, 120, 30, v110("voucherMin"))
		end)
		p147:Section("Display Cases")
		v576("Display Cases", function()
			t12.autoStock = v113(p147, "Auto Put Pastries In Display Cases", "AutoStock", v585("autoStock"))
			v121(p147, "Put Pastries Out Now", function()
				local n12 = 0

				for i = 1, 30 do
					if not t22.stock() then
						break
					end

					n12 += 1
					task.wait(0.4)
				end

				v579("Display", n12 > 0, "Nothing to put out or the cases are full.", "Put out " .. n12 .. " pastr" .. (n12 == 1 and "y." or "ies."))
			end)
		end)
	end
	local function v607(p148)
		p148:Section("Shop Status")
		v576("Shop Status", function()
			v109(v126(p148, "Shop", "Checking..."), t43.text, 1)
		end)
		p148:Section("Customers")
		v576("Customers", function()
			t12.autoCheckout = v113(p148, "Auto Checkout Customers", "AutoCheckout", v585("autoCheckout"))
			t12.autoOpenStore = v113(p148, "Auto Open My Bakery", "AutoOpenStore", v585("autoOpenStore"))
		end)
		p148:Section("Cash")
		v576("Cash", function()
			t12.autoVault = v113(p148, "Auto Collect Vault", "AutoVault", v585("autoVault"))
			t12.autoTips = v113(p148, "Auto Collect Tip Jar", "AutoTips", v585("autoTips"))
			v121(p148, "Collect Vault And Tips Now", function()
				local tried = t2.tried

				t2.tried.vault = nil
				tried.tips = nil

				local v609 = t33.vault()
				local v610 = t33.tips()

				v579("Cash", v609 or v610, "Nothing to collect right now.", t33.note)
			end)
		end)
		p148:Section("Items")
		v576("Items", function()
			v113(p148, "Auto Pick Up Dropped Items Near My Bakery", "AutoPickup", v585("autoPickup"))
		end)
	end
	local function v611(p149)
		p149:Section("Machines")
		v576("Machines", function()
			v109(v126(p149, "Upgrades", "Checking..."), function()
				return "Now: " .. (v31("autoUpgrade") and t34.note or "Off") .. "\nUpgrades Bought: " .. t2.stats.upgrades
			end, 1)
			t12.autoUpgrade = v113(p149, "Auto Upgrade Machines", "AutoUpgrade", v110("autoUpgrade"))
			v587(p149, "Machines To Upgrade (Empty = All)", v596(), "UpgradeTypes", "upgradeTypes")
		end)
		p149:Section("Bakery")
		v576("Bakery", function()
			v113(p149, "Auto Expand My Bakery", "AutoExpand", v110("autoExpand"))
		end)
		p149:Section("Helpers")
		v576("Helpers", function()
			v109(v126(p149, "My Helpers", "Checking..."), t34.helperText, 2)
			t12.autoPromote = v113(p149, "Auto Promote Helpers", "AutoPromote", v110("autoPromote"))
			v113(p149, "Auto Put Free Helpers To Work", "AutoAssign", v110("autoAssign"))
			v109(v126(p149, "Helper Status", "Checking..."), function()
				return "Now: " .. t34.note .. "\nHelpers Put To Work: " .. t2.stats.assigned .. "   Promotions: " .. t2.stats.promotes
			end, 1)
		end)
	end
	local function v612(p150)
		p150:Section("Rewards")
		v576("Rewards", function()
			v109(v126(p150, "Rewards", "Checking..."), function()
				return "Now: " .. t39.note .. "\nDiscovery Rewards Claimed: " .. t2.stats.discoveries
			end, 1)
			v113(p150, "Auto Claim Discovery Rewards", "AutoDiscovery", v110("autoDiscovery"))
			v113(p150, "Auto Claim Daily Login", "AutoDaily", v110("autoDaily"))
			v113(p150, "Auto Open Mailbox Gifts", "AutoMail", v110("autoMail"))
			v113(p150, "Auto Claim Creator Letter", "AutoLetter", v110("autoLetter"))
			v121(p150, "Open Mailbox Gifts Now", function()
				local v613 = t39.mail()

				v579("Rewards", v613 > 0, "No gifts to open right now.", "Opened " .. v613 .. " gift" .. (v613 == 1 and "." or "s."))
			end)
			v121(p150, "Claim Discovery Rewards Now", function()
				local v614 = t39.discoveries()

				v579("Rewards", v614 > 0, "No discovery rewards to claim.", "Claimed " .. v614 .. " reward" .. (v614 == 1 and "." or "s."))
			end)
			v121(p150, "Claim Daily Login Now", function()
				t2.tried.daily = nil
				t39.daily()
				v579("Rewards", true, nil, "Asked for the daily login reward.")
			end)
		end)
	end
	local function v615(p151)
		p151:Section("Winter Event")
		v576("Winter Event", function()
			v109(v126(p151, "Winter", "Checking..."), t40.text, 1)
			v115(p151, "Auto Collect Ice Crystals From My Tree", "AutoTree", 5, t40.tree, v110("autoTree"))
			v113(p151, "Auto Grow My Christmas Tree", "AutoTreeGrow", v110("autoTreeGrow"))
			v121(p151, "Collect Ice Crystals Now", function()
				t2.tried.tree = nil
				t40.tree()
				v579("Winter", true, nil, t40.note)
			end)
			v121(p151, "Teleport To Event Hub", function()
				if not t18.eventHub() then
					v579("Teleport", false, "Event hub not found.")
				end
			end)
		end)
	end
	local function v616(p152)
		p152:Section("Teleport")
		v576("Teleport", function()
			v121(p152, "Teleport To My Bakery", function()
				if not t18.bakery() then
					v579("Teleport", false, "Your bakery was not found.")
				end
			end)
			v121(p152, "Teleport To Market Stands", function()
				if not t18.market() then
					v579("Teleport", false, "Market stands not found.")
				end
			end)
		end)
	end
	local function v617(p153)
		p153:Section("My Bakery")
		v576("My Bakery", function()
			v109(v126(p153, "Bakery", "Checking..."), t44.account, 1)
		end)
		p153:Section("This Session")
		v576("This Session", function()
			v109(v126(p153, "Session", "Checking..."), t44.session, 1)
			v121(p153, "Reset Session Stats", function()
				for k in pairs(t2.stats) do
					t2.stats[k] = 0
				end

				t2.startClock = os.clock()
				v39("Stats", "Session stats reset.", "Success")
			end)
		end)
	end
	local function v619(p154)
		p154:Section("Automation")
		v576("Automation", function()
			t12.paused = v113(p154, "Pause All Automation", "Paused", function(p155)
				t2.paused = p155
				t3.paused = p155
				v39("NEOX HUB", p155 and "Everything is paused." or "Everything is running again.", p155 and "Warning" or "Success")
			end)
			v121(p154, "Stop Everything", function()
				v523()
				v39("NEOX HUB", "Stopped every auto feature.", "Warning")
			end)
		end)
		p154:Section("Spending")
		v576("Spending", function()
			v592(p154, "Always Keep This Much Cash", "CashReserve", "cashReserve")
		end)
	end
	local function v620(p156)
		p156:Section("Performance")
		v576("Performance", function()
			t12.hideScreen = v113(p156, "Hide Game Screen (Huge FPS Boost)", "HideScreen", function(p157)
				t3.hideScreen = p157
				t41.apply(p157)
			end)

			local function v621(p158)
				t3.fpsCapOn = p158

				local v622 = v79(p158 and (tonumber(t3.fps) or 60) or 0)

				t2.fpsSet = v622 and p158 or t2.fpsSet

				if p158 and not v622 then
					v39("Performance", "Your executor does not support FPS cap.", "Warning")
				end
			end

			v113(p156, "FPS Cap", "FpsCapOn", v621)
			v117(p156, "Max FPS", "FpsValue", 5, 360, 60, 1, function(p159)
				t3.fps = p159

				if t3.fpsCapOn then
					v79(p159)
				end
			end)
			v113(p156, "Low Graphics", "LowGraphics", function(p160)
				t3.lowGraphics = p160
				t7.apply(p160)
			end)
			v113(p156, "Stop Rendering When Roblox Is In The Background", "BgNoRender", function(p161)
				t3.bgNoRender = p161

				if not p161 and t2.bgOff then
					t2.bgOff = false
					RunService:Set3dRenderingEnabled(true)
					t41.apply(v31("hideScreen"))
				end
			end)
		end)
	end
	local function v623(p162)
		p162:Section("Discord Webhook")
		v576("Discord Webhook", function()
			p162:Input({
				Title = "Webhook Link",
				Placeholder = "https://discord.com/api/webhooks/...",
				Flag = "WebhookUrl",
				Callback = function(p163)
					t3.webhook = tostring(p163 or "")
				end
			})
			v121(p162, "Send Test Message", function()
				local v624, v625 = t14.send("NEOX HUB Connected", t14.report())

				v39("Webhook", v624 and "Test message sent." or v625, v624 and "Success" or "Warning")
			end)
		end)
		p162:Section("Alerts")
		v576("Alerts", function()
			v113(p162, "A Machine Gets Upgraded", "HookUpgrade", v110("hookUpgrade"))
			v113(p162, "A Helper Gets Promoted", "HookPromote", v110("hookPromote"))
			v113(p162, "A Discovery Reward Gets Claimed", "HookDiscovery", v110("hookDiscovery"))
			v113(p162, "I Get Kicked Or Disconnected", "HookKick", v110("hookKick"))
		end)
		p162:Section("Ping")
		v576("Ping", function()
			v113(p162, "Ping Me On Big Alerts", "HookPing", v110("hookPing"))
			p162:Input({
				Title = "My Discord User ID",
				Placeholder = "123456789012345678",
				Numeric = true,
				Flag = "PingId",
				Callback = function(p164)
					t3.pingId = tostring(p164 or "")
				end
			})
		end)
		p162:Section("Session Report")
		v576("Session Report", function()
			v113(p162, "Send Session Reports", "HookReport", function(p165)
				t3.hookReport = p165
				t42.lastReport = os.clock()
			end)
			v117(p162, "Report Every (Minutes)", "HookEvery", 5, 120, 30, 5, v110("hookEvery"))
			v121(p162, "Send A Report Now", function()
				local v626, v627 = t14.send("Session Report", t14.report(), 9133302)

				v39("Webhook", v626 and "Report sent." or v627, v626 and "Success" or "Warning")
			end)
		end)
	end
	local function v628(p166)
		p166:Section("Overview")
		v576("Overview", function()
			v109(v126(p166, "Server Info", "Checking..."), t44.server, 1)
		end)
		p166:Section("Server")
		v576("Server", function()
			v115(p166, "Auto Hop When Ping Is High", "PingHop", 5, t13.step, function(p167)
				t3.pingHop = p167
				t13.since = nil
			end)
			v117(p166, "Max Ping (ms)", "HopPing", 150, 1500, 400, 50, v110("hopPing"))
			v121(p166, "Rejoin", v78)
			v121(p166, "Server Hop", function()
				if not v70(false) then
					v39("Server", "No other server found.", "Warning")
				end
			end)
			v121(p166, "Join Smallest Server", function()
				if not v70(true) then
					v39("Server", "No other server found.", "Warning")
				end
			end)
		end)
		p166:Section("Protection")
		v576("Protection", function()
			v113(p166, "Anti AFK", "AntiAfk", v110("antiAfk"))
			v113(p166, "Auto Reconnect On Kick", "AutoReconnect", v110("autoReconnect"))
			v113(p166, "Auto Rejoin Every Few Hours", "RejoinOn", function(p168)
				t3.rejoinOn = p168
				t42.bootAt = os.clock()
			end)
			v117(p166, "Rejoin Every (Hours)", "RejoinHours", 1, 12, 3, 1, v110("rejoinHours"))
		end)
		p166:Section("Utility")
		v576("Utility", function()
			v121(p166, "Copy Job Id", function()
				v28:Copy(game.JobId)
			end)
		end)
	end
	local function v629(p169, p170)
		return setmetatable({}, {
			__index = function(p171, p172)
				local v630 = p169[p172]

				if type(v630) ~= "function" then
					return v630
				end

				local function v631(...)
					local ok, result = pcall(v630, p169, select(2, ...))

					if ok then
						return result
					end

					v39("NEOX HUB", p170 .. ": " .. tostring(result), "Error")

					return nil
				end

				return v631
			end
		})
	end
	local function v634(p173, p174, p175, p176)
		local _

		return p173:Tab({
			Title = p174,
			Icon = p175,
			Build = function(p177)
				v521(p174, function()
					p176(v629(p177, p174))
				end)
			end
		})
	end

	local v639 = v520:TabSection({
		Title = "Main"
	})

	v634(v639, "Auto Bake", "cookie", v604)
	v634(v639, "Shop", "store", v607)
	v634(v639, "Upgrades", "trending-up", v611)
	v634(v639, "Rewards", "gift", v612)
	v634(v639, "Event", "snowflake", v615)
	v634(v639, "Teleport", "map-pin", v616)
	v634(v639, "Stats", "trophy", v617)

	local v640 = v520:TabSection({
		Title = "Utility"
	})

	v634(v640, "Control", "sliders-horizontal", v619)
	v634(v640, "Performance", "gauge", v620)
	v634(v640, "Webhook", "bell", v623)
	v634(v640, "Server", "server", v628)
end

do
	local t52 = {
		file = "NEOX HUB/BuildABakery_AutoLoad.txt"
	}

	t52.get = function()
		local ok, result = pcall(function()
			if type(isfile) == "function" and isfile(t52.file) then
				return readfile(t52.file)
			end

			return nil
		end)
		local v644 = ok and type(result) == "string" and result:gsub("^%s+", ""):gsub("%s+$", "") or nil
		local v645 = v644 ~= "" and v644 or nil

		return v645
	end

	local function set(p178)
		pcall(function()
			if not (type(isfolder) ~= "function" or type(makefolder) ~= "function" or isfolder("NEOX HUB")) then
				makefolder("NEOX HUB")
			end

			if p178 and p178 ~= "" and p178 ~= "None" then
				writefile(t52.file, p178)
			elseif type(delfile) == "function" and type(isfile) == "function" and isfile(t52.file) then
				delfile(t52.file)
			end
		end)
	end

	t52.set = set
	t52.list = function()
		local t53 = { "None" }
		local ok, result = pcall(function()
			return v520:ListConfigs()
		end)
		local v650 = ok and type(result) == "table" and result or {}

		for _, v in ipairs(v650) do
			table.insert(t53, v)
		end

		return t53
	end

	local t54 = {}

	v521("Settings", function()
		local v654 = v520:SettingsTab({
			Server = false
		})

		v654:Section("Auto Load")

		local v655 = v654:Dropdown({
			Title = "Auto Load This Config When The Script Starts",
			Values = t52.list(),
			Value = t52.get(),
			Callback = function(p179)
				local v656 = v522(p179)

				t52.set(v656)

				if v656 and v656 ~= "None" then
					v39("Auto Load", "\"" .. tostring(v656) .. "\" will load every time the script starts.", "Success")
				end
			end
		})

		v654:Button({
			Title = "Refresh Config List",
			Callback = function()
				pcall(function()
					v655:Refresh(t52.list(), true)
				end)
			end
		})
		v654:Section("Keybinds")

		local function v657(p180, p181, p182)
			t54[p181] = {
				element = v654:Keybind({
					Title = p180,
					Flag = p181,
					Callback = function()
					end
				}),
				run = function()
					if not t12[p182] then
						pcall(function()
							v520:BuildAllTabs()
						end)
					end

					local v658 = t12[p182]

					if v658 then
						v658:Set(not v658.Value)
						v39("NEOX HUB", p180:gsub(" Key$", "") .. (v658.Value and " on" or " off"), v658.Value and "Success" or "Info")
					end
				end
			}
		end
		local function v659(p183, p184, p185)
			t54[p184] = {
				element = v654:Keybind({
					Title = p183,
					Flag = p184,
					Callback = function()
					end
				}),
				run = p185
			}
		end

		v657("Auto Bake Key", "AutoBakeKey", "autoBake")
		v657("Auto Checkout Customers Key", "AutoCheckoutKey", "autoCheckout")
		v657("Auto Put Pastries Out Key", "AutoStockKey", "autoStock")
		v657("Auto Collect Vault Key", "AutoVaultKey", "autoVault")
		v657("Hide Game Screen Key", "HideScreenKey", "hideScreen")
		v657("Pause All Automation Key", "PauseKey", "paused")
		v659("Teleport To My Bakery Key", "BakeryKey", function()
			t18.bakery()
		end)
		v659("Stop Everything Key", "StopAllKey", function()
			v523()
			v39("NEOX HUB", "Stopped every auto feature.", "Warning")
		end)
	end)

	local function v660(p186)
		local element = p186 and p186.element

		if type(element) ~= "table" then
			return nil
		end

		local Value = element.Value
		local ok, result, v665

		if Value == nil and type(element.Get) == "function" then
			local ok2, result2 = pcall(element.Get, element)

			Value = ok2 and result2 or nil

			if typeof(Value) ~= "EnumItem" then
				if type(Value) ~= "string" or Value == "" then
					return nil
				end

				ok, result = pcall(function()
					return Enum.KeyCode[Value]
				end)
				v665 = ok and result or nil

				return v665
			end
		elseif typeof(Value) ~= "EnumItem" then
			if type(Value) ~= "string" or Value == "" then
				return nil
			end

			ok, result = pcall(function()
				return Enum.KeyCode[Value]
			end)
			v665 = ok and result or nil

			return v665
		end

		return Value
	end

	pcall(function()
		v34(UserInputService.InputBegan, function(p187)
			if p187.UserInputType == Enum.UserInputType.Keyboard then
				if not UserInputService:GetFocusedTextBox() then
					local KeyCode = p187.KeyCode

					task.defer(function()
						local u669 = false

						pcall(function()
							local v670 = v520._consumedKey == KeyCode

							u669 = v670 or v520._consumedAt and os.clock() - v520._consumedAt < 0.3
						end)

						if u669 then
							return
						end

						for _, v in pairs(t54) do
							local element = v.element

							if (type(element) ~= "table" or not element.Listening) and v660(v) == KeyCode then
								task.spawn(pcall, v.run)
							end
						end
					end)

					return
				end
			end
		end)
	end)
	pcall(function()
		v34(UserInputService.WindowFocusReleased, function()
			if t3.bgNoRender then
				t2.bgOff = true
				RunService:Set3dRenderingEnabled(false)
				t41.apply(true)
			end
		end)
		v34(UserInputService.WindowFocused, function()
			if t2.bgOff then
				t2.bgOff = false
				RunService:Set3dRenderingEnabled(true)
				t41.apply(v31("hideScreen"))
			end
		end)
	end)

	local function v674()
		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end)
	end

	v34(LocalPlayer.Idled, function()
		if t3.antiAfk then
			v674()
		end
	end)
	v36("AntiAfk", 240, function()
		if t3.antiAfk then
			v674()
		end
	end)
	pcall(function()
		v34(GuiService.ErrorMessageChanged, function()
			if t3.hookKick then
				local spawn = task.spawn
				local send = t14.send
				local s1 = "Disconnected"
				local DisplayName = LocalPlayer.DisplayName

				spawn(send, s1, "**" .. DisplayName .. "** got kicked or disconnected." .. (t3.autoReconnect and " Rejoining..." or ""), 15680580, {
					ping = true
				})
			end

			if t3.autoReconnect then
				task.delay(4, v78)
			end
		end)
	end)
	task.spawn(function()
		task.wait(1.5)

		local t55 = {}

		pcall(function()
			t55 = table.clone(v520.Tabs or {})
		end)

		for _, v in ipairs(t55) do
			if t2.alive then
				task.spawn(pcall, function()
					v:Build()
				end)
				task.wait()

				continue
			end

			return
		end

		local v682 = t52.get()

		if v682 and t2.alive then
			local ok, result, result2 = pcall(function()
				return v520:LoadConfig(v682)
			end)

			if ok and result then
				v39("Auto Load", "Loaded config \"" .. v682 .. "\".", "Success")
			else
				v39("Auto Load", "Could not load \"" .. v682 .. "\": " .. tostring(result2 or result), "Warning")
			end
		end
	end)
end

v36("Watch", 1, t42.step)