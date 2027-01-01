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

local t1 = {}
local t2 = {}
local t3 = {}

local function v7(p1)
	local v8 = t2[p1]

	if v8 ~= nil then
		return v8
	end

	local v9 = t1[p1]

	if not v9 then
		error("NEOX HUB: no module named " .. tostring(p1), 2)
	end

	if t3[p1] then
		error("NEOX HUB: circular use of " .. tostring(p1), 2)
	end

	t3[p1] = true

	local ok, result = xpcall(v9, debug and type(debug.traceback) == "function" and debug.traceback or tostring, v7)

	t3[p1] = nil

	if not ok then
		error(result, 0)
	end

	if result == nil then
		result = true
	end

	t2[p1] = result

	return result
end

t1["core/env"] = function(p2)
	local v12 = p2("shared/env")

	v12.checkMissing({ {
		"setclipboard",
		v12.setClipboard
	} })

	for k in pairs({
		readfile = true,
		writefile = true,
		isfile = true,
		isfolder = true,
		makefolder = true,
		listfiles = true,
		delfile = true
	}) do
		v12.checkMissing({ {
			k,
			v12.files[k]
		} })
	end

	table.sort(v12.missing)

	local ReplicatedStorage = v12.ReplicatedStorage
	local t4 = {
		"Engine",
		"Service"
	}

	local function v16(p3)
		return {
			t4[1],
			t4[2],
			p3
		}
	end

	local v17, v18 = v12.modules(ReplicatedStorage, {
		Net = {
			"Packages",
			"Net"
		},
		Config = v16("Config"),
		PlayerData = v16("PlayerData"),
		ExperienceService = v16("ExperienceService"),
		TimeService = v16("TimeService"),
		GameModeRegistry = v16("GameModeRegistry"),
		CheckInService = v16("CheckInService"),
		OnlineRewardConfig = v16("OnlineRewardConfig"),
		StatsCore = {
			"Engine",
			"Service",
			"BallBattleStatsService",
			"Core"
		},
		BattleConfig = {
			"BattleDemo",
			"BattleConfig"
		},
		BattleSimulation = {
			"BattleDemo",
			"BattleSimulation"
		},
		ArenaOverride = {
			"BattleDemo",
			"ArenaOverride"
		}
	})

	v12.Game = v17
	v12.loadModule = v18

	local t5 = {}
	local t6 = {
		event = "RemoteEvent",
		unreliable = "UnreliableRemoteEvent",
		fn = "RemoteFunction"
	}
	local t7 = {
		event = "RE/",
		unreliable = "URE/",
		fn = "RF/"
	}

	local function v22(p4, p5)
		v12.elevate()

		local v23 = p4 .. p5

		if not t5[v23] or not t5[v23].Parent then
			local v24 = v12.need(ReplicatedStorage, "Packages", 10)
			local v25 = v24:FindFirstChild(t7[p4] .. p5, true)
			local v26 = os.clock() + 5

			while not v25 and os.clock() < v26 do
				task.wait(0.1)
				v25 = v24:FindFirstChild(t7[p4] .. p5, true)
			end

			v12.elevate()

			if not v25 then
				error("NEOX HUB: remote " .. p5 .. " is not available yet", 2)
			end

			assert(v25:IsA(t6[p4]), "NEOX HUB: remote " .. p5 .. " has an unexpected class")
			t5[v23] = v25
		end

		return t5[v23]
	end

	v12.event = function(p6)
		return v22("event", p6)
	end
	v12.unreliable = function(p7)
		return v22("unreliable", p7)
	end

	local t8 = {}
	local t9 = {}

	v12.requestIssues = {}
	v12.invoke = function(p8, ...)
		if v12.stopped then
			return false, "hub unloaded"
		end

		if not t8[p8] then
			if not (os.clock() < (t9[p8] or 0)) then
				local t10 = {}
				local v30 = table.pack(...)

				t8[p8] = t10
				task.spawn(function()
					t10.result = table.pack(v12.call(function()
						return v22("fn", p8):InvokeServer(table.unpack(v30, 1, v30.n))
					end))
					t10.done = true

					if t10.timedOut then
						t9[p8] = os.clock() + 30
						v12.requestIssues[p8] = "Late reply received; waiting for inventory/balance updates."

						local v31 = t9[p8]

						task.delay(30, function()
							if t9[p8] == v31 then
								v12.requestIssues[p8] = nil
							end
						end)
					end

					if t8[p8] == t10 then
						t8[p8] = nil
					end
				end)

				local v32 = os.clock() + 15

				while not (t10.done or v12.stopped or not (os.clock() < v32)) do
					task.wait(0.05)
				end

				v12.elevate()

				if v12.stopped then
					return false, "hub unloaded"
				end

				if t10.done then
					v12.requestIssues[p8] = nil

					return table.unpack(t10.result, 1, t10.result.n)
				end

				t10.timedOut = true
				v12.requestIssues[p8] = "No reply yet; duplicate requests are paused."

				return false, "request timed out; its result is not yet known"
			end
		end

		return false, "waiting for the previous " .. p8 .. " request"
	end
	v12.data = function(p9)
		local v33, v34 = v12.call(function()
			return v12.loadModule("PlayerData").client[p9]()
		end)

		if not v33 then
			return nil
		end

		return v34
	end
	v12.ballName = function(p10)
		local function v35()
			return v12.loadModule("Config").ball.byCnId[p10]
		end

		local ok, result = pcall(v35)
		local displayName = ok and result and result.displayName or tostring(p10)

		return displayName
	end

	return v12
end
t1["core/fusion"] = function(p11)
	local v39 = p11("core/env")
	local t11

	t11 = {
		requiredCount = function(p12)
			if p12 == nil or p12 == "Higher rarity" then
				return 10
			end

			if p12 == "Shiny" or p12 == "Rainbow" then
				return 6
			end
		end,
		kind = function(p13)
			if p13.serial ~= nil then
				return "Rainbow"
			end

			local killCount

			if type(p13.metadata) == "table" then
				killCount = p13.metadata.killCount
			end

			if killCount == nil then
				killCount = p13.killCount
			end

			if killCount == nil then
				return "Classic"
			end

			if type(killCount) == "number" and killCount >= 0 and killCount < math.huge and killCount % 1 == 0 then
				return "Shiny"
			end

			return nil
		end,
		nextBatch = function(p14, p15, p16, p17, p18, p19)
			local v42 = p19 or "Higher rarity"
			local v43 = t11.requiredCount(v42)

			if not v43 then
				return nil
			end

			local v44 = p17 or {}
			local v45 = v42 == "Rainbow" and "Shiny" or "Classic"
			local t12 = {}
			local v47 = type(p15) == "table" and p15 or {}

			for _, v in pairs(v47) do
				local id = type(v) == "table" and (v.id or v.instanceId) or v

				if type(id) == "string" then
					t12[id] = true
				end
			end

			local t13 = {}
			local v52 = type(p14) == "table" and p14 or {}

			for k, v in pairs(v52) do
				if type(k) == "string" and type(v) == "table" and v.itemType == "Ball" and type(v.itemId) == "string" and v.ownerUserId == v39.LocalPlayer.UserId and t11.kind(v) == v45 and (v42 ~= "Higher rarity" or v.canFusion == true) then
					if not (t12[k] or v44[k] or not (v.locks == nil or type(v.locks) == "table" and next(v.locks) == nil)) then
						local v55 = v39.loadModule("Config").ball.byCnId[v.itemId]

						if v55 and type(v55.rating) == "number" and v55.rating <= p16 and (not p18 or p18(v.itemId)) then
							local v56 = v.itemId .. (v.tradable == true and ":tradable" or ":bound")
							local v57 = t13[v56]

							if not v57 then
								v57 = {
									ballId = v.itemId,
									rating = v55.rating,
									key = v56,
									ids = {}
								}
								t13[v56] = v57
							end

							v57.ids[#v57.ids + 1] = k
						end
					end
				end
			end

			local t14 = {}

			for _, v in pairs(t13) do
				if v43 < #v.ids then
					t14[#t14 + 1] = v
				end
			end

			table.sort(t14, function(p20, p21)
				return p20.rating < p21.rating or p20.rating == p21.rating and p20.key < p21.key
			end)

			local v61 = t14[1]

			if v61 then
				table.sort(v61.ids)

				return table.move(v61.ids, 2, v43 + 1, 1, {}), v61.ballId
			end

			return nil
		end
	}

	return t11
end
t1["core/limits"] = function(p22)
	local v62 = p22("core/env")

	local function v63()
		local ok, result = pcall(function()
			return v62.loadModule("Config").misc.coinsLimit
		end)
		local v66 = ok and type(result) == "table" and result or {}

		return v66
	end
	local function v67()
		local v68 = v63()
		local duelCoinLimit = v62.data("duelCoinLimit") or {}
		local v70 = v68["每日金币上限"]
		local v71 = v68["每周金币上限"]
		local v72, v73 = v62.call(function()
			return v62.loadModule("TimeService").getDayKey(0, v68["每日重置时间"])
		end)
		local v74, v75 = v62.call(function()
			return v62.loadModule("TimeService").getWeekKey(0, v68["每周重置时间"], v68["每周重置日期"])
		end)
		local v76 = v72 and duelCoinLimit.dailyKey == v73

		v76 = v76 and duelCoinLimit.dailyEarned or 0

		local weeklyEarned = v74 and duelCoinLimit.weeklyKey == v75 and duelCoinLimit.weeklyEarned or 0
		local v78 = type(v70) == "number" and v76 >= v70 or type(v71) == "number" and weeklyEarned >= v71

		return {
			day = v76,
			dayMax = v70,
			week = weeklyEarned,
			weekMax = v71,
			capped = v78 == true
		}
	end

	return {
		coins = v67
	}
end
t1["core/match"] = function(p23)
	local v79 = p23("core/env")
	local v80 = p23("shared/life")
	local t15 = {
		tableModel = nil,
		tableId = nil,
		state = nil,
		slot = nil,
		left = false,
		offer = nil,
		selectList = nil,
		weeklyFreeRoleIds = {},
		upgradeOffer = nil,
		ballLocked = nil,
		aimToken = nil,
		aimStartedAt = 0,
		aimLocked = nil,
		teammateAim = nil,
		replays = {},
		lastReplay = nil,
		capped = false,
		status = nil,
		prediction = nil,
		history = nil,
		session = nil
	}
	local t16 = {}

	t15.phase = function()
		return t15.state and t15.state.state or nil
	end
	t15.listen = function(p24, p25, p26)
		local u83
		local u84

		v80.loop("remote:" .. p24, 5, function()
			if u84 and u84.Connected and u83 and u83.Parent then
				return
			end

			if u84 then
				u84:Disconnect()
			end

			u83 = p26 and v79.unreliable(p24) or v79.event(p24)
			u84 = v80.connect(u83.OnClientEvent, p25, "match:" .. p24)
		end)
	end

	local listen = t15.listen

	t15.onRound = function(p27)
		t16[#t16 + 1] = p27
	end

	local function v86(p28)
		local players = type(p28) == "table" and p28.players

		if type(players) ~= "table" then
			return nil
		end

		for k, player in pairs(players) do
			if type(player) == "table" and player.userId == v79.LocalPlayer.UserId then
				return k
			end
		end

		return nil
	end
	local function v90()
		table.clear(t15.replays)
		table.clear(t15.weeklyFreeRoleIds)
		t15.lastReplay = nil
		t15.offer = nil
		t15.selectList = nil
		t15.upgradeOffer = nil
		t15.ballLocked = nil
		t15.aimLocked = nil
		t15.aimToken = nil
		t15.teammateAim = nil
	end
	local function v91(p29)
		local v92 = v86(p29)

		if not v92 then
			return false
		end

		if p29.tableId ~= t15.tableId or p29.state == "Countdown" and t15.phase() ~= "Countdown" then
			v90()
		end

		if p29.state == "Aiming" then
			if t15.phase() ~= "Aiming" or t15.aimToken == nil then
				t15.aimToken = {}
				t15.aimLocked = nil
				t15.teammateAim = nil
				t15.aimStartedAt = os.clock()
			end
		end

		t15.tableId = p29.tableId

		if typeof(p29.table) == "Instance" then
			t15.tableModel = p29.table
		end

		t15.state = p29
		t15.slot = v92
		t15.left = false

		return true
	end
	local function v93(p30)
		if type(p30) ~= "table" then
			return
		end

		if p30.table then
			if not (v91(p30) or p30.tableId ~= t15.tableId) then
				t15.left = true
			end

			return
		end

		if type(p30.tables) ~= "table" then
			return
		end

		local v94 = false

		for _, table_ in pairs(p30.tables) do
			v94 = v91(table_) or v94
		end

		if not v94 and t15.state then
			t15.left = true
		end
	end

	listen("DuelTableState", v93)

	local function v97(p31)
		local v98 = type(p31) == "table" and p31
		local v99 = table.clone(v98 or {})

		v99.at = os.clock()
		v99.revision = 0

		return v99
	end
	local function v100(p32)
		if type(p32) == "table" then
			if type(p32.weeklyFreeRoleIds) == "table" then
				table.clear(t15.weeklyFreeRoleIds)

				for _, weeklyFreeRoleId in ipairs(p32.weeklyFreeRoleIds) do
					if type(weeklyFreeRoleId) == "string" then
						t15.weeklyFreeRoleIds[weeklyFreeRoleId] = true
					end
				end

				return
			end
		end
	end

	t15.isWeeklyFree = function(p33)
		return t15.weeklyFreeRoleIds[p33] == true
	end
	listen("DuelTableBallOffer", function(p34, p35)
		if typeof(p34) == "Instance" then
			if type(p35) == "table" then
				if type(p35) == "table" and not p35.isReselect then
					v90()
				end

				t15.tableModel = p34
				t15.offer = v97(p35)
				t15.selectList = nil
				t15.ballLocked = nil
				v100(p35)

				return
			end
		end
	end)

	local function v103(p36, p37, p38)
		if v80.alive then
			if p36 == t15.tableModel and type(p37) == "table" and p38 then
				p38.rerollReplyAt = os.clock()
				p38.rerollPending = false
				p38.rerollError = p37.reason

				if p37.ok ~= false then
					if type(p37.offer) == "table" then
						p38.offer = p37.offer
						p38.revision += 1
						v100(p37)
					end
				end

				for _, v in ipairs({
					"rerollPrice",
					"rerollCurrency",
					"canReroll",
					"rerollsRemaining",
					"freeRerolls"
				}) do
					if p37[v] ~= nil then
						p38[v] = p37[v]
					end
				end

				return
			end
		end
	end

	listen("DuelTableBallRerollResult", function(p39, p40)
		if t15.phase() == "Picking" and not t15.ballLocked then
			v103(p39, p40, t15.offer)
		end
	end)
	listen("DuelTableUpgradeRerollResult", function(p41, p42)
		if t15.phase() == "Upgrading" then
			v103(p41, p42, t15.upgradeOffer)
		end
	end)
	listen("DuelTableRerollDenied", function(p43, p44)
		v103(p43, {
			ok = false,
			reason = p44
		}, t15.phase() == "Picking" and t15.offer or t15.upgradeOffer)
	end)
	listen("DuelTableBallSelectPurchaseResult", function(p45, p46)
		if p45 == t15.tableModel and type(p46) == "table" then
			if p46.ok ~= false and type(p46.roleIds) == "table" then
				if t15.phase() == "Picking" and not t15.ballLocked then
					t15.selectList = v97(p46)

					if t15.offer then
						t15.offer.selectPending = false
						t15.offer.selectError = nil
					end

					v100(p46)
				end
			end
		end
	end)
	listen("DuelTableBallSelectDenied", function(p47, p48)
		if p47 == t15.tableModel and t15.offer then
			t15.offer.selectPending = false
			t15.offer.selectError = p48 or "unavailable"
		end
	end)
	listen("DuelTableBallSelectConfirmDenied", function(p49, p50, p51)
		if p49 == t15.tableModel and t15.offer then
			t15.offer.selectConfirmError = p50 or "refused"

			if type(p51) == "number" then
				t15.offer.selectPrice = p51
			end
		end
	end)
	listen("DuelTableBallLocked", function(p52, p53)
		if p52 == t15.tableModel then
			t15.ballLocked = v97(p53)
		end
	end)
	listen("DuelTableBallSelectConfirmed", function(p54, p55)
		if p54 == t15.tableModel then
			t15.ballLocked = v97(p55)
		end
	end)
	listen("DuelTableUpgradeOffer", function(p56, p57)
		t15.tableModel = p56
		t15.upgradeOffer = v97(p57)
	end)
	listen("DuelTableUpgradeLocked", function(p58)
		if p58 == t15.tableModel then
			t15.upgradeOffer = nil
		end
	end)
	listen("DuelTableLaunchLocked", function(p59, p60)
		if p59 == t15.tableModel then
			t15.aimLocked = v97(p60)
		end
	end)
	listen("DuelTableAimPreview", function(p61, p62, p63)
		if p61 == t15.tableModel then
			if typeof(p63) == "Vector2" then
				t15.teammateAim = {
					userId = p62,
					direction = p63,
					at = os.clock()
				}
			end
		end
	end, true)
	listen("DuelCoinLimitReached", function()
		t15.capped = true
	end)
	listen("DuelTableReplayStream", function(p64)
		if type(p64) ~= "table" or p64.tableId ~= t15.tableId or type(p64.round) ~= "number" then
			return
		end

		t15.replays[p64.round] = p64
		t15.lastReplay = p64

		local UserId = v79.LocalPlayer.UserId
		local v107

		if p64.isDraw ~= true then
			v107 = table.find(type(p64.winnerUserIds) == "table" and p64.winnerUserIds or {}, UserId) ~= nil or p64.winnerUserId == UserId
		end

		for i, v in ipairs(t16) do
			v80.spawn("match:round:" .. i, v, p64, v107)
		end
	end)

	local function v110(p65, p66)
		if p65 and not p65.rerollTried then
			if not p65.rerollPending and p65.canReroll ~= false and (type(p65.rerollsRemaining) ~= "number" or not (p65.rerollsRemaining <= 0)) then
				if type(p65.freeRerolls) == "number" and p65.freeRerolls > 0 then
					return true
				end

				local rerollPrice = p65.rerollPrice

				if rerollPrice == 0 then
					return p65.canReroll == true
				end

				local rerollCurrency = p65.rerollCurrency or "diamonds"

				if rerollCurrency == "diamonds" and not p66 then
					return false
				end

				local v113 = (rerollCurrency == "coins" or rerollCurrency == "diamonds") and type(rerollPrice) == "number"

				v113 = v113 and rerollPrice > 0

				if v113 then
					v113 = (tonumber(v79.data(rerollCurrency)) or 0) >= rerollPrice
				end

				return v113
			end
		end

		return false
	end

	t15.canRerollBall = function(p67)
		local v114 = t15.seated() and t15.phase() == "Picking" and not t15.ballLocked

		return v114 and v110(t15.offer, p67)
	end
	t15.canRerollUpgrade = function(p68)
		local v115 = t15.seated() and t15.phase() == "Upgrading"

		return v115 and v110(t15.upgradeOffer, p68)
	end
	t15.seated = function()
		local v116 = t15.state ~= nil and not t15.left

		return v116 and t15.phase() ~= "Finished"
	end
	t15.teamSize = function()
		return t15.state and t15.state.teamSize or 1
	end
	t15.players = function()
		local t17 = {}
		local players = t15.state and t15.state.players
		local v119 = players and players[t15.slot]
		local v120 = type(players) == "table" and players or {}

		for k, v in pairs(v120) do
			if type(v) == "table" then
				local team = v.team or k
				local v124 = #t17 + 1
				local t18 = {
					userId = v.userId,
					team = team,
					index = v.teamIndex or 1,
					roleId = v.roleId,
					me = k == t15.slot
				}
				local teammate = k ~= t15.slot and v119 ~= nil

				if teammate then
					teammate = team == (v119.team or t15.slot)
				end

				t18.teammate = teammate
				t17[v124] = t18
			end
		end

		return t17
	end
	t15.team = function()
		local players = t15.state and t15.state.players
		local v128 = players and players[t15.slot]

		return v128 and v128.team or t15.slot
	end
	t15.hp = function(p69)
		local state = t15.state

		if state and type(state.hp) == "table" and p69 then
			return state.hp[p69.userId] or state.hp[tostring(p69.userId)]
		end

		return nil
	end
	t15.round = function()
		local lastReplay = t15.lastReplay

		if lastReplay then
			if type(lastReplay.round) == "number" then
				local v131 = t15.phase()

				return lastReplay.round + ((v131 == "Playing" or v131 == "Finished") and 0 or 1)
			end
		end

		return 1
	end
	t15.stakes = function()
		local v132
		local v133

		for _, v in ipairs(t15.players()) do
			local v136 = tonumber(t15.hp(v))

			if v136 then
				if v.me then
					v132 = v136
				elseif not v.teammate then
					v133 = math.min(v133 or math.huge, v136)
				end
			end
		end

		return v132, v133
	end
	t15.nextSeed = function()
		local lastReplay = t15.lastReplay

		if lastReplay and type(lastReplay.seed) == "number" then
			return lastReplay.seed + 1009
		end

		return nil
	end
	t15.forPlayer = function(p70, p71, p72)
		local v138 = type(p70) == "table" and p70[p71]

		if type(v138) == "table" then
			return v138[p72]
		end

		return v138
	end
	t15.lastPlay = function(p73)
		local replayOptions = t15.lastReplay and t15.lastReplay.replayOptions

		if replayOptions then
			return t15.forPlayer(replayOptions.selectedRoles, p73.team, p73.index), t15.forPlayer(replayOptions.initialDirections, p73.team, p73.index)
		end

		return nil, nil
	end
	t15.keepsAim = function(p74)
		local lastReplay = t15.lastReplay
		local v141 = lastReplay and t15.replays[lastReplay.round - 1]

		if not v141 then
			return nil
		end

		local v142 = t15.forPlayer((lastReplay.replayOptions or {}).initialDirections, p74.team, p74.index)
		local v143 = t15.forPlayer((v141.replayOptions or {}).initialDirections, p74.team, p74.index)

		return typeof(v142) == "Vector2" and typeof(v143) == "Vector2" and (v142 - v143).Magnitude < 0.001
	end
	t15.arena = function()
		local replayOptions = t15.lastReplay and t15.lastReplay.replayOptions

		if replayOptions then
			return replayOptions.arena
		end

		if not (t15.teamSize() > 1) or not t15.tableModel then
			return nil
		end

		local v145, v146 = v79.call(function()
			return v79.loadModule("ArenaOverride").buildArenaData(v79.loadModule("GameModeRegistry").getForTable(t15.tableModel))
		end)
		local v147 = v145 and v146 or nil

		return v147
	end
	v80.onCleanup(function()
		v90()
		table.clear(t16)
		t15.tableModel = nil
		t15.tableId = nil
		t15.state = nil
		t15.slot = nil
		t15.left = true
		t15.status = "Off"
		t15.prediction = nil
		t15.history = nil
		t15.session = nil
	end)

	return t15
end
t1["core/profile"] = function(p75)
	local v148 = p75("core/env")
	local v149 = p75("shared/life")
	local t20 = {}
	local u152 = false
	local now = os.clock()

	local function v154(p76)
		local v155 = tostring(p76)
		local v156 = t20[v155]

		if not v156 then
			v156 = {
				kept = 0,
				seen = 0,
				rounds = 0,
				won = 0,
				lost = 0,
				balls = {},
				at = os.time()
			}
			t20[v155] = v156
		end

		return v156
	end
	local function v157(p77)
		if type(p77) ~= "string" or p77 == "" then
			return nil
		end

		local ok, result = pcall(function()
			return v148.HttpService:JSONDecode(p77)
		end)

		v148.elevate()

		local v160 = ok and type(result) == "table" and result or nil

		return v160
	end
	local function v161(p78)
		local t21 = {}
		local v163 = type(p78) == "table" and p78

		v163 = v163 or {}

		for k, v in pairs(v163) do
			if type(k) == "string" then
				if type(v) == "table" then
					local v166 = tonumber(v.seen) or 0
					local v167 = tonumber(v.kept) or 0

					if v166 >= 0 and v166 < math.huge and v167 >= 0 and v167 <= v166 then
						local balls = {}
						local pairs_ = pairs
						local balls2 = type(v.balls) == "table" and v.balls or {}

						for k2, v2 in pairs_(balls2) do
							local v173 = tonumber(v2)

							if type(k2) == "string" and v173 and v173 > 0 and v173 < math.huge then
								balls[k2] = math.floor(v173)
							end
						end

						local t22 = {
							kept = math.floor(v167),
							seen = math.floor(v166)
						}
						local max = math.max
						local n1 = 0

						t22.rounds = max(n1, math.floor(tonumber(v.rounds) or 0))
						t22.won = math.max(n1, math.floor(tonumber(v.won) or 0))
						t22.lost = math.max(n1, math.floor(tonumber(v.lost) or 0))
						t22.balls = balls
						t22.at = math.max(n1, math.floor(tonumber(v.at) or 0))
						t21[k] = t22
					end
				end
			end
		end

		return t21
	end

	local files = v148.files
	local u178 = files.writefile ~= nil and files.isfolder ~= nil and files.makefolder ~= nil
	local ok, result = pcall(function()
		return v148.canCache and files.isfile("NEOX HUB/Ball VS Ball/opponents.json") and files.readfile("NEOX HUB/Ball VS Ball/opponents.json")
	end)

	v148.elevate()
	t20 = ok and v161(v157(result)) or {}

	local function v181()
		local t23 = {}

		for k in pairs(t20) do
			t23[#t23 + 1] = k
		end

		if #t23 <= 400 then
			return
		end

		table.sort(t23, function(p79, p80)
			return (t20[p79].at or 0) > (t20[p80].at or 0)
		end)

		for i = 401, #t23 do
			t20[t23[i]] = nil
		end
	end
	local function v185()
		if not u178 or not u152 then
			return
		end

		local now2 = os.clock()

		u152 = false
		now = now2
		v181()

		local ok2 = pcall(function()
			local s1 = ""

			for match in ("NEOX HUB/Ball VS Ball"):gmatch("[^/]+") do
				local v190 = s1 == "" and match

				s1 = v190 or s1 .. "/" .. match

				if not files.isfolder(s1) then
					files.makefolder(s1)
				end
			end

			files.writefile("NEOX HUB/Ball VS Ball/opponents.json", v148.HttpService:JSONEncode(t20))
		end)

		v148.elevate()

		if not ok2 then
			u178 = false
		end
	end

	v149.loop("duel:profile-save", 45, function()
		if u152 then
			if os.clock() - now >= 45 then
				v185()
			end
		end
	end)

	local t19 = {
		observe = function(p81, p82, p83, p84)
			if type(p81) ~= "number" then
				return
			end

			local v191 = v154(p81)

			v191.rounds += 1
			v191.at = os.time()

			if p82 ~= nil then
				v191.seen += 1
				v191.kept += p82 and 1 or 0
			end

			if type(p83) == "string" then
				v191.balls[p83] = (v191.balls[p83] or 0) + 1
			end

			if p84 == true then
				v191.lost += 1
			elseif p84 == false then
				v191.won += 1
			end

			u152 = true
		end,
		keepRate = function(p85)
			local v192 = t20[tostring(p85)]

			return ((v192 and v192.kept or 0) + 3) / ((v192 and v192.seen or 0) + 5)
		end
	}

	t19.tableKeepRate = function(p86)
		local n2 = 1
		local n3 = 0

		for _, v in ipairs(p86) do
			if not (v.me or v.teammate) then
				n2 *= t19.keepRate(v.userId)
				n3 += 1
			end
		end

		return n3 > 0 and n2 or 0.6
	end
	t19.likelyBall = function(p87)
		local v197 = t20[tostring(p87)]

		if not v197 then
			return nil
		end

		local v198
		local n4 = 0
		local n5 = 0

		for k, ball in pairs(v197.balls) do
			n5 += ball

			if n4 < ball then
				v198 = k
				n4 = ball
			end
		end

		if not v198 or n5 == 0 then
			return nil
		end

		return v198, n4 / n5
	end
	t19.describe = function(p88, p89)
		local v203 = t20[tostring(p88.userId)]
		local v204 = math.floor(t19.keepRate(p88.userId) * 100 + 0.5)
		local v205 = p89 or tostring(p88.userId)

		if not v203 or v203.rounds == 0 then
			return string.format("%s: new opponent, assuming %d%% aim repeat", v205, v204)
		end

		local v206, v207 = t19.likelyBall(p88.userId)

		return string.format("%s: %d rounds, repeats aim %d%% (%d/%d), %d-%d against you%s", v205, v203.rounds, v204, v203.kept, v203.seen, v203.won, v203.lost, v206 and string.format(", favours %s (%d%%)", v148.ballName(v206), math.floor(v207 * 100 + 0.5)) or "")
	end
	t19.count = function()
		local n6 = 0

		for _ in pairs(t20) do
			n6 += 1
		end

		return n6
	end
	t19.forget = function()
		table.clear(t20)
		u152 = true
		v185()
	end
	v149.onCleanup(v185)

	return t19
end
t1["core/sim"] = function(p90)
	local v210 = p90("core/env")
	local v211 = p90("shared/life")
	local t24 = {
		"BattleConfig",
		"BattleSimulation"
	}
	local t25 = {
		"ArenaOverride",
		"GameModeRegistry"
	}
	local t26 = {
		ready = function()
			for _, v in ipairs(t24) do
				if rawget(v210.Game, v) == nil then
					return false
				end
			end

			return true
		end
	}
	local t27 = {}

	v211.loop("duel:simulation-modules", 5, function()
		if not t26.ready() then
			for _, v in ipairs(t24) do
				v210.loadModule(v)
			end

			return
		end

		for _, v in ipairs(t25) do
			if rawget(v210.Game, v) == nil then
				if (t27[v] or 0) < 3 then
					t27[v] = (t27[v] or 0) + 1
					pcall(v210.loadModule, v)
				end
			end
		end
	end)

	local t28 = {
		win = 1,
		draw = 0.5,
		loss = 0
	}
	local now = os.clock()

	t26.breathe = function()
		if os.clock() - now >= 0.008 then
			task.wait()
			v210.elevate()
			now = os.clock()
		end

		return v211.alive
	end

	local function step(p91, p92)
		local _headlessEvents = p91._headlessEvents
		local state = p91.state

		table.clear(_headlessEvents)

		if state.finished then
			return state
		end

		state.elapsed += p92

		if p91.multiEntityMode then
			p91:_stepMultiEntity(p92, _headlessEvents)
		else
			local Blue = state.balls.Blue
			local Yellow = state.balls.Yellow

			p91:_updateBallSkill(Blue, Yellow, p92, _headlessEvents)
			p91:_updateBallSkill(Yellow, Blue, p92, _headlessEvents)

			if Blue.vampireStateRemaining > 0 and type(Blue.vampireAttachedTargetId) == "string" and Blue.vampireAttachedTargetId == Yellow.id then
				p91:_moveAttachedPair(Blue, Yellow, p92, _headlessEvents)
				p91:_handlePoisonSpikeCollisions(Blue, _headlessEvents)
				p91:_handlePoisonSpikeCollisions(Yellow, _headlessEvents)
			elseif Yellow.vampireStateRemaining > 0 and type(Yellow.vampireAttachedTargetId) == "string" and Yellow.vampireAttachedTargetId == Blue.id then
				p91:_moveAttachedPair(Yellow, Blue, p92, _headlessEvents)
				p91:_handlePoisonSpikeCollisions(Blue, _headlessEvents)
				p91:_handlePoisonSpikeCollisions(Yellow, _headlessEvents)
			else
				p91:_moveBall(Blue, p92, _headlessEvents)

				if (not Blue.traits.ChessPath or not Blue.traits.ChessPath.isActive) and (not Blue.traits.OnePunch or Blue.traits.OnePunch.phase ~= "Dash") then
					p91:_handleWallBounce(Blue, _headlessEvents)
					p91:_handlePoisonSpikeCollisions(Blue, _headlessEvents)
				end

				p91:_moveBall(Yellow, p92, _headlessEvents)

				if (not Yellow.traits.ChessPath or not Yellow.traits.ChessPath.isActive) and (not Yellow.traits.OnePunch or Yellow.traits.OnePunch.phase ~= "Dash") then
					p91:_handleWallBounce(Yellow, _headlessEvents)
					p91:_handlePoisonSpikeCollisions(Yellow, _headlessEvents)
				end
			end

			p91:_updateThomas(Blue, p92, _headlessEvents)
			p91:_updateThomas(Yellow, p92, _headlessEvents)
			p91:_handleBallCollision(_headlessEvents)
			p91:_handleDiceCollisions(_headlessEvents)
		end

		p91:_refreshAllBuffIndicators()
		p91:_updateWinner(_headlessEvents)

		return state
	end

	local t29 = {}

	local function v230(p93)
		local boardAssetName = p93 and p93.boardAssetName

		boardAssetName = boardAssetName or "default"

		if not t29[boardAssetName] then
			local v232, v233 = v210.call(v210.loadModule("ArenaOverride").resolveConfig, v210.loadModule("BattleConfig"), p93)

			t29[boardAssetName] = v232 and v233 or v210.loadModule("BattleConfig")
		end

		return t29[boardAssetName]
	end

	t26.maxDuration = function(p94)
		local ok, result = pcall(function()
			return v230(p94).replay.maxDuration
		end)
		local v236 = ok and type(result) == "number" and result > 0 and result or 1

		return v236
	end

	local t30 = {}
	local n7 = 0

	local function v239(p95, p96)
		local kind = typeof(p95)

		if kind == "Vector2" then
			p96[#p96 + 1] = string.format("v%.4f,%.4f", p95.X, p95.Y)
		elseif kind == "table" then
			local t31 = {}

			for k in pairs(p95) do
				t31[#t31 + 1] = k
			end

			table.sort(t31, function(p97, p98)
				return tostring(p97) < tostring(p98)
			end)
			p96[#p96 + 1] = "{"

			for _, v in ipairs(t31) do
				p96[#p96 + 1] = tostring(v)
				p96[#p96 + 1] = "="
				v239(p95[v], p96)
				p96[#p96 + 1] = ";"
			end

			p96[#p96 + 1] = "}"
		else
			p96[#p96 + 1] = tostring(p95)
		end

		return p96
	end
	local function v245(p99, p100, p101, p102, p103, p104)
		local t32 = {
			tostring(p99),
			"|",
			p104 and tostring(p104.boardAssetName) or "default",
			"|"
		}

		v239(p100, t32)
		t32[#t32 + 1] = "|"
		v239(p101, t32)
		t32[#t32 + 1] = "|"
		v239(p102, t32)
		t32[#t32 + 1] = "|"
		v239(p103, t32)

		return table.concat(t32)
	end

	t26.clearCache = function()
		table.clear(t30)
		n7 = 0
	end
	t26.run = function(p105, p106, p107, p108, p109, p110, p111, p112)
		if not t26.ready() then
			return nil, "simulation modules are still loading"
		end

		local v250 = v245(p105, p106, p107, p108, p109, p110)
		local v251 = t30[v250]

		if v251 then
			return v251[1], v251[2]
		end

		local v252 = v230(p110)
		local v253, v254, v255 = v210.call(function()
			local v256 = v210.loadModule("BattleSimulation").new(v252, p105, p106, p109, p108, p107)

			v256._headlessEvents = {}
			v256.step = step

			local fixedDt = v252.replay.fixedDt

			assert(type(fixedDt) == "number" and fixedDt > 0 and fixedDt < math.huge, "invalid simulation time step")

			local maxDuration = v252.replay.maxDuration

			assert(type(maxDuration) == "number" and maxDuration > 0 and maxDuration < math.huge, "invalid simulation duration")

			for i = 1, math.ceil(maxDuration / fixedDt) do
				if v256:step(fixedDt).finished then
					break
				end

				if not (i % 32 == 0 and os.clock() - now >= 0.008) then
					continue
				end

				task.wait()
				v210.elevate()
				now = os.clock()

				if not v211.alive or p111 and p111 <= os.clock() or p112 and not p112() then
					return nil, "simulation cancelled"
				end
			end

			local v260 = v256:getState()

			table.clear(v256._headlessEvents)

			return v260.finished and v260.winner or "Draw", v260.elapsed
		end)

		if not v253 then
			return nil, v254
		end

		if v254 == nil then
			return nil, v255
		end

		if n7 >= 4096 then
			t26.clearCache()
		end

		t30[v250] = {
			v254,
			v255
		}
		n7 += 1

		return v254, v255
	end
	t26.directions = function(p113)
		local t33 = {}

		for i = 0, p113 - 1 do
			local v263 = i / p113 * math.pi * 2

			t33[#t33 + 1] = Vector2.new(math.cos(v263), math.sin(v263))
		end

		return t33
	end

	local v264 = Random.new()

	t26.randomDirection = function()
		local v265 = v264:NextNumber(0, 6.2831853071795862)

		return Vector2.new(math.cos(v265), math.sin(v265))
	end
	t26.randomSeed = function()
		return math.floor(workspace:GetServerTimeNow() * 1000) + v264:NextInteger(-600000, 600000)
	end
	t26.outcome = function(p114, p115)
		if p114 == p115 then
			return t28.win
		end

		return p114 == "Draw" and t28.draw or t28.loss
	end
	t26.score = function(p116, p117, p118, p119)
		local v266 = t26.outcome(p116, p118)

		if v266 == t28.win then
			return v266 + 0.01 * (1 - math.clamp((p117 or 0) / p119, 0, 1))
		end

		return v266
	end

	local score = t26.score
	local t34 = {
		-0.33333333333333331,
		-0.16666666666666666,
		0.16666666666666666,
		0.33333333333333331
	}

	local function v269(p120, p121)
		local v270 = math.cos(p121)
		local v271 = math.sin(p121)

		return Vector2.new(p120.X * v270 - p120.Y * v271, p120.X * v271 + p120.Y * v270)
	end
	local function v272(p122, p123, p124, p125, p126)
		local v273 = t26.maxDuration(p122.arena)
		local t35 = {}
		local t36 = {}
		local n8 = 0
		local t37 = {}

		for i, v in ipairs(p124) do
			local t38 = {}
			local t39 = {}
			local v282 = i == 1 and (p126 or p125) or p125
			local v283, v284, v285 = ipairs(p123)
			local v286 = geniter(v283, v284, v285)
			local exitTo

			while true do
				local v288 = table.pack(v286())

				if not v288[1] then
					exitTo = 1

					break
				end

				local v289 = v288[2]
				local v290 = v288[3]

				if not v211.alive or p122.valid and not p122.valid() or v282 < os.clock() then
					exitTo = 1

					break
				end

				local v291, v292 = t26.run(v.seed, p122.roles, p122.place(v290, v), p122.statLevels, p122.traits, p122.arena, v282, p122.valid)

				t38[v289] = v291 and score(v291, v292, p122.team, v273) or 0

				if v291 then
					t39[v289] = t26.outcome(v291, p122.team)

					if i == 1 then
						t37[v289] = v291
					end

					t26.breathe()

					continue
				end

				break
			end

			if exitTo ~= 1 then
				return t35, n8, t37, t36
			end

			if #t38 < #p123 then
				break
			end

			local v293, v294, v295 = ipairs(t38)

			for k, v2 in v293, v294, v295 do
				t35[k] = (t35[k] or 0) + v2 * v.weight
				t36[k] = (t36[k] or 0) + t39[k] * v.weight
			end

			n8 = i
		end

		return t35, n8, t37, t36
	end

	t26.bestDirection = function(p127)
		if not t26.ready() or not v211.alive then
			return nil, 0, 0, nil
		end

		local now2 = os.clock()
		local v299, v300, v301, v302 = v272(p127, p127.directions, p127.scenarios, now2 + (p127.deadline - now2) * 0.65, p127.deadline)

		if v300 == 0 then
			return nil, 0, 0, nil
		end

		local n9 = 0

		for i = 1, v300 do
			n9 += p127.scenarios[i].weight
		end

		local n10 = 0

		for _, v in pairs(v301) do
			n10 += v == p127.team and 1 or 0
		end

		local v308
		local n11 = -1
		local v310
		local n12 = 0
		local t40 = {}

		for i, v in ipairs(v299) do
			t40[#t40 + 1] = i

			if n11 < v then
				v308 = p127.directions[i]
				v310 = v301[i]
				n11 = v
				n12 = v302[i]
			end
		end

		table.sort(t40, function(p128, p129)
			return v299[p128] > v299[p129]
		end)

		local v315 = 6.2831853071795862 / #p127.directions
		local t41 = {}

		for i = 1, math.min(3, #t40) do
			for _, v in ipairs(t34) do
				t41[#t41 + 1] = v269(p127.directions[t40[i]], v * v315)
			end
		end

		local v320, v321, v322, v323 = v272(p127, t41, table.move(p127.scenarios, 1, v300, 1, {}), p127.deadline)

		if v321 == v300 then
			for i, v in ipairs(v320) do
				if n11 < v then
					v308 = t41[i]
					v310 = v322[i]
					n11 = v
					n12 = v323[i]
				end
			end
		end

		return v308, math.clamp(n12 / n9, 0, 1), n10, v310
	end
	v211.onCleanup(function()
		table.clear(t29)
		table.clear(t27)
		t26.clearCache()
	end)

	return t26
end
t1["core/solver"] = function(p130)
	local v326 = p130("shared/life")
	local v327 = p130("core/sim")

	local function v328(p131, p132)
		if p131.score ~= p132.score then
			return p131.score > p132.score
		end

		if p131.worst == p132.worst then
			return p131.wins > p132.wins
		end

		return p131.worst > p132.worst
	end
	local function v329(p133, p134, p135, p136)
		for i = p135, p136 do
			if not v326.alive or p133.valid and not p133.valid() or p133.deadline <= os.clock() then
				return false
			end

			local v331, v332 = v327.run(p133.seed, p133.roles, p133.place(p134.direction, p133.opponents[i]), p133.statLevels, p133.traits, p133.arena, p133.deadline, p133.valid)

			if not v331 then
				return false
			end

			p134.scores[i] = v327.score(v331, v332, p133.team, p133.maxDuration)
			p134.outcomes[i] = v327.outcome(v331, p133.team)

			if i == 1 then
				p134.winner = v331
			end

			v327.breathe()
		end

		return true
	end
	local function v333(p137, p138, p139)
		local n13 = 0
		local n14 = 0
		local huge = math.huge
		local wins = 0

		for i = 1, p139 do
			local weight = p138.opponents[i].weight or 1

			n13 += p137.scores[i] * weight
			n14 += weight
			huge = math.min(huge, p137.outcomes[i])
			wins += p137.outcomes[i] >= 1 and 1 or 0
		end

		p137.expected = n14 > 0 and n13 / n14 or 0
		p137.worst = huge == math.huge and 0 or huge
		p137.wins = wins
		p137.columns = p139
		p137.score = (1 - p138.lambda) * p137.expected + p138.lambda * p137.worst
	end
	local function v340(p140)
		return {
			direction = p140,
			scores = {},
			outcomes = {},
			expected = 0,
			worst = 0,
			wins = 0,
			score = -1
		}
	end
	local function v341(p141, p142, p143)
		local t42 = {}
		local v343 = true

		for _, v in ipairs(p142) do
			local v346 = (v.columns or 0) + 1

			if p143 < v346 then
				v333(v, p141, p143)
				t42[#t42 + 1] = v
			else
				if not v329(p141, v, v346, p143) then
					v343 = false

					break
				end

				v333(v, p141, p143)
				t42[#t42 + 1] = v
			end
		end

		table.sort(t42, v328)

		return t42, v343
	end
	local function v347(p144, p145)
		local v348 = math.cos(p145)
		local v349 = math.sin(p145)

		return Vector2.new(p144.X * v348 - p144.Y * v349, p144.X * v349 + p144.Y * v348)
	end

	local t43 = {
		["Max Win Rate"] = 0.1,
		Exploit = 0,
		Balanced = 0.5,
		Safe = 1
	}
	local t44 = {
		-0.33333333333333331,
		-0.16666666666666666,
		0.16666666666666666,
		0.33333333333333331
	}
	local n15 = 0.6180339887498949

	local function v353(p146)
		local t45 = {}

		for i = 1, #p146 do
			t45[i] = i
		end

		table.sort(t45, function(p147, p148)
			return (p147 - 1) * n15 % 1 < (p148 - 1) * n15 % 1
		end)

		local t46 = {}

		for _, v in ipairs(t45) do
			t46[#t46 + 1] = p146[v]
		end

		return t46
	end

	return {
		lambda = function(p149, p150, p151)
			if p149 == "Max Win Rate" then
				return t43[p149]
			end

			local Balanced = t43[p149] or t43.Balanced

			if p150 == 1 then
				Balanced += 0.25
			end

			if p151 == 1 then
				Balanced -= 0.2
			end

			return math.clamp(Balanced, 0, 1)
		end,
		columns = function(p152, p153, p154, p155)
			local t47 = {}

			for _, v in ipairs(p152) do
				if not v.me then
					if not v.teammate then
						t47[#t47 + 1] = v
					end
				end
			end

			local v363 = true

			for _, v in ipairs(t47) do
				v363 = v363 and p153[v.userId] ~= nil
			end

			local v366 = v363

			if v366 then
				v366 = math.clamp(p154 or 0.6, 0.05, 0.95)
			end

			local t48 = {
				others = {},
				weight = v366 or 1 / math.max(1, p155),
				modelled = v363
			}

			for _, v in ipairs(p152) do
				if not v.me then
					t48.others[v.userId] = p153[v.userId] or v327.randomDirection()
				end
			end

			local t49 = { t48 }
			local v371 = (1 - t48.weight) / math.max(1, p155 - 1)

			if #t47 ~= 1 then
				for i = 2, p155 do
					local t50 = {}

					for k, other in pairs(t48.others) do
						t50[k] = other
					end

					for _, v in ipairs(t47) do
						t50[v.userId] = v327.randomDirection()
					end

					t49[#t49 + 1] = {
						others = t50,
						weight = v371
					}
				end

				return t49
			end

			local v378 = t47[1]
			local v379 = v327.directions(p155 - 1)

			for _, v in ipairs(v379) do
				local t51 = {}

				for k, other in pairs(t48.others) do
					t51[k] = other
				end

				t51[v378.userId] = v
				t49[#t49 + 1] = {
					others = t51,
					weight = v371
				}
			end

			return t49
		end,
		solve = function(p156)
			if v327.ready() and v326.alive then
				if p156.seed and #p156.ours ~= 0 and #p156.opponents ~= 0 then
					p156.lambda = math.clamp(p156.lambda or 0.5, 0, 1)
					p156.maxDuration = v327.maxDuration(p156.arena)

					local v385 = math.min(4, #p156.opponents)
					local v386 = #p156.opponents
					local t52 = {}

					for _, v in ipairs(v353(p156.ours)) do
						t52[#t52 + 1] = v340(v)
					end

					local v390 = v341(p156, t52, v385)

					if #v390 == 0 then
						return nil
					end

					local v391, v392 = v341(p156, table.move(v390, 1, math.min(4, #v390), 1, {}), v386)

					if #v391 == 0 then
						return v390[1], v385
					end

					if not v392 then
						return v391[1], v386
					end

					local v393 = 6.2831853071795862 / #p156.ours
					local v394 = table.move(v391, 1, #v391, 1, {})

					for i = 1, math.min(2, #v391) do
						for _, v in ipairs(t44) do
							v394[#v394 + 1] = v340(v347(v391[i].direction, v * v393))
						end
					end

					return v341(p156, v394, v386)[1], v386
				end
			end

			return nil
		end
	}
end
t1["core/stats"] = function(p157)
	local v398 = p157("core/env")
	local v399 = p157("shared/life")
	local data
	local u402 = -math.huge
	local u403 = false

	local function v404()
		if not u403 and os.clock() - u402 > 600 then
			local now = os.clock()

			u403 = true
			u402 = now
			v399.spawn("duel:statistics", function()
				local v406 = v398.call(v398.loadModule, "StatsCore")
				local GetAll, v408 = v398.invoke("BallBattleStats/GetAll")

				if v399.alive then
					if not v406 or not GetAll or type(v408) ~= "table" then
						u402 = os.clock() - 600 + 30
						u403 = false

						return
					end

					data = type(v408.data) == "table" and v408.data or v408
				else
					u402 = os.clock() - 600 + 30
				end

				u403 = false
			end)
		end

		return data
	end

	v404()

	local t53 = {
		winRate = function(p158)
			local v409 = (v404() or {})[p158]

			if type(v409) ~= "table" then
				return nil
			end

			local value = rawget(v398.Game, "StatsCore")

			if not value then
				return nil
			end

			local v411, v412 = v398.call(value.summarize, v409)

			return v411 and v412 and v412.winRate or nil
		end
	}

	t53.against = function(p159, p160)
		local v413 = (v404() or {})[p159]
		local v414 = p160 and type(v413) == "table"

		v414 = v414 and type(v413.opponents) == "table" and v413.opponents[p160]

		if type(v414) == "table" then
			local v415 = (v414.wins or 0) + (v414.losses or 0) + (v414.draws or 0)

			if v415 >= 500 then
				return (v414.wins + 0.5 * (v414.draws or 0)) / v415
			end
		end

		return t53.winRate(p159)
	end

	return t53
end
t1["core/trajectory"] = function(p161)
	local v416 = p161("core/env")
	local v417 = p161("shared/life")
	local v418 = p161("core/match")
	local Folder
	local u420
	local u421
	local t54 = {
		clear = function()
			v416.elevate()

			if Folder then
				Folder:Destroy()
			end

			Folder = nil
			u420 = nil
			u421 = nil
		end
	}

	t54.show = function(p162, p163, p164, p165)
		t54.clear()

		local tableModel = v418.tableModel

		if not v417.alive or not v418.seated() or not (v418.phase() == "Aiming" and tableModel) then
			return false
		end

		local ArenaAnchor = tableModel:FindFirstChild("棋盘锚点") or tableModel:FindFirstChild("ArenaAnchor")

		if not ArenaAnchor or not ArenaAnchor:IsA("BasePart") or p163.Magnitude < 1e-06 then
			return false
		end

		local v425, v426 = v416.call(v416.loadModule("ArenaOverride").resolveConfig, v416.loadModule("BattleConfig"), v418.arena())

		if not v425 or not v417.alive or tableModel ~= v418.tableModel or v418.phase() ~= "Aiming" then
			return false
		end

		local v427 = v426.slots[p162.team]
		local spawnPosition = v427

		if spawnPosition then
			spawnPosition = (v427.spawnPositionCorners or {})[p162.index] or v427.spawnPosition
		end

		if typeof(spawnPosition) ~= "Vector2" then
			return false
		end

		v416.elevate()
		Folder = Instance.new("Folder")
		Folder.Name = "NeoxAimPath"
		Folder.Parent = tableModel

		local aimToken = v418.aimToken

		u420 = tableModel
		u421 = aimToken

		local color3 = p164 > 0.6 and Color3.fromRGB(70, 235, 115)

		color3 = color3 or p164 >= 0.45 and Color3.fromRGB(255, 215, 65) or Color3.fromRGB(255, 85, 85)

		local Unit = p163.Unit
		local v432 = math.min(v426.arena.size.X, v426.arena.size.Y) * 0.3

		for _, v in ipairs({
			"X",
			"Y"
		}) do
			local v435 = Unit[v]

			if math.abs(v435) > 1e-06 then
				v432 = math.min(v432, math.max(0.2, (math.sign(v435) * (v426.arena.size[v] / 2 - 0.2) - spawnPosition[v]) / v435))
			end
		end

		local v436 = spawnPosition + Unit * v432
		local vector2 = Vector2.new(-Unit.Y, Unit.X)
		local v438 = math.min(1.1, v432 * 0.3)

		local function createAttachment(p166)
			local Attachment = Instance.new("Attachment")

			Attachment.Position = Vector3.new(p166.X, p166.Y, -0.3)
			Attachment.Parent = ArenaAnchor

			return Attachment
		end

		local Part = Instance.new("Part")

		Part.Name = "ArenaPlane"
		Part.Size = Vector3.new(0.1, 0.1, 0.1)
		Part.Transparency = 1
		Part.Anchored = true
		Part.CanCollide = false
		Part.CanTouch = false
		Part.CanQuery = false
		Part.CFrame = ArenaAnchor.CFrame
		Part.Parent = Folder
		ArenaAnchor = Part

		local v442 = createAttachment(spawnPosition)
		local v443 = createAttachment(v436)

		local function v444(p167, p168, p169)
			local Beam = Instance.new("Beam")

			Beam.Attachment0 = p167
			Beam.Attachment1 = p168
			Beam.Width0 = p169
			Beam.Width1 = p169

			local colorSequence = ColorSequence.new(color3)
			local numberSequence = NumberSequence.new(0)

			Beam.Color = colorSequence
			Beam.Transparency = numberSequence
			Beam.FaceCamera = true
			Beam.LightEmission = 1
			Beam.Segments = 1
			Beam.Parent = Folder
		end

		v444(v442, v443, 0.16)
		v444(v443, createAttachment(v436 - Unit * v438 + vector2 * v438 * 0.5), 0.16)
		v444(v443, createAttachment(v436 - Unit * v438 - vector2 * v438 * 0.5), 0.16)

		local BillboardGui = Instance.new("BillboardGui")

		BillboardGui.Name = "Prediction"
		BillboardGui.Adornee = Part
		BillboardGui.Size = UDim2.fromOffset(260, p165 and 58 or 44)
		BillboardGui.StudsOffsetWorldSpace = Part.CFrame.LookVector * 3
		BillboardGui.AlwaysOnTop = true
		BillboardGui.MaxDistance = 150
		BillboardGui.Parent = Folder

		local TextLabel = Instance.new("TextLabel")

		TextLabel.Size = UDim2.fromScale(1, 1)
		TextLabel.BackgroundTransparency = 1
		TextLabel.TextColor3 = color3
		TextLabel.TextStrokeTransparency = 0.25
		TextLabel.Font = Enum.Font.GothamBold
		TextLabel.TextSize = 18
		TextLabel.Text = string.format("Predicted: %s (%d%%)", p164 > 0.6 and "Win" or p164 >= 0.45 and "Even" or "Loss", math.floor(p164 * 100 + 0.5)) .. (p165 and "\n" .. p165 or "")
		TextLabel.Parent = BillboardGui

		return true
	end

	local function v450()
		if Folder then
			if not v417.alive or not v418.seated() then
				t54.clear()
			elseif v418.phase() ~= "Aiming" or v418.tableModel ~= u420 or v418.aimToken ~= u421 or not Folder.Parent then
				t54.clear()

				return
			end
		end
	end

	v418.listen("DuelTableState", v450)
	v417.loop("duel:trajectory", 0.1, v450)
	v417.onCleanup(t54.clear)

	return t54
end
t1["core/ui"] = function(p170)
	return p170("shared/ui").create({
		tabs = {
			{
				"Home",
				"house"
			},
			{
				"Duel",
				"swords"
			},
			{
				"Aim",
				"crosshair"
			},
			{
				"Intel",
				"radar"
			},
			{
				"Rewards",
				"gift"
			},
			{
				"Shop",
				"shopping-cart"
			},
			{
				"Webhook",
				"webhook"
			},
			{
				"Misc",
				"wrench"
			},
			{
				"Config",
				"save"
			},
			{
				"Settings",
				"settings"
			}
		}
	})
end
t1["core/upgrades"] = function(p171)
	local v451 = p171("core/env")
	local v452 = p171("core/sim")

	local function v453(p172)
		if type(p172) ~= "table" then
			return tostring(p172 or "")
		end

		local t55 = {}
		local v455 = tostring(p172.behaviorKey or "")
		local v456 = tostring(p172.displayName or "")
		local v457 = tostring(p172.cnId or "")
		local trigger = p172.trigger or ""

		do
			local values = table.pack(v455, v456, v457, tostring(trigger))

			table.move(values, 1, values.n, 1, t55)
		end

		return table.concat(t55, " ")
	end
	local function v460(p173, p174)
		for _, v in ipairs(p174) do
			if string.find(p173, v, 1, true) then
				return true
			end
		end

		return false
	end

	local t56 = {
		definition = function(p175)
			if type(p175) ~= "table" or type(p175.id) ~= "string" then
				return nil
			end

			local value = rawget(v451.Game, "BattleConfig")

			if not value then
				return nil
			end

			local basicStats = type(value.tournament_upgrade) == "table" and value.tournament_upgrade.basicStats or nil
			local traits = p175.kind == "effect" and value.traits or p175.kind == "basicStat" and basicStats
			local v467 = type(traits) == "table" and traits[p175.id] or nil
			local upgradeChoice = v451.loadModule("Config").upgradeChoice
			local byTargetCnId = type(upgradeChoice) == "table" and upgradeChoice.byTargetCnId or nil

			if type(byTargetCnId) == "table" then
				return byTargetCnId[v467 and v467.cnId or p175.id], v467
			end

			return nil, v467
		end
	}

	t56.score = function(p176, p177, p178)
		local v470, v471 = t56.definition(p176)
		local v472 = v470 and tonumber(v470.star)

		v472 = v472 or 0

		if not v470 then
			return -math.huge, nil
		end

		local Config = v451.loadModule("Config")
		local BattleConfig = v451.loadModule("BattleConfig")
		local v475 = Config.ball.byCnId[p177]
		local roles = BattleConfig.roles and BattleConfig.roles[p177]
		local traits = type(BattleConfig.traits) == "table" and BattleConfig.traits or {}
		local t57 = {}
		local v479 = v453(v475)
		local v480 = v453
		local skill = roles and roles.skill

		do
			local values = table.pack(v479, v480(skill))

			table.move(values, 1, values.n, 1, t57)
		end

		local skills = v475 and v475.skills or {}

		for _, skill2 in ipairs(skills) do
			t57[#t57 + 1] = v453(skill2)

			for k, trait in pairs(traits) do
				if type(trait) == "table" and trait.cnId == skill2 then
					t57[#t57 + 1] = k .. " " .. v453(trait)
				end
			end
		end

		local v488 = type(p178) == "table" and p178 or {}

		for _, v in ipairs(v488) do
			t57[#t57 + 1] = v453(v) .. " " .. v453(traits[v])
		end

		local v491 = string.lower(table.concat(t57, " "))
		local v492 = string.lower(p176.id .. " " .. v453(v471) .. " " .. v453(v470))
		local n16 = 0

		if v460(v491, {
			"blade",
			"axe",
			"burst"
		}) and v460(v492, {
			"attackspeed",
			"attack speed",
			"bounceaccel",
			"bounce accel",
			"ballhitaccel"
		}) then
			n16 = 15
		elseif v460(v491, {
				"poison",
				"acid",
				"snake",
				"venom",
				"virus"
			}) and v460(v492, {
				"poisonduration",
				"poison duration",
				"poisonampl",
				"poison ampl",
				"lastingpoison",
				"damageamplification",
				"venom"
			}) then
			n16 = 15
		elseif v460(v491, {
				"electric",
				"electro",
				"voltaic"
			}) and v460(v492, {
				"stun",
				"paraly",
				"paralysis",
				"shockduration",
				"shock duration"
			}) then
			n16 = 15
		elseif p176.id == "hp" or p176.id == "LowHpArmor" or v460(v492, {
				"defense",
				"shield",
				"health",
				"maxhp",
				"thick skin"
			}) then
			n16 = 3
		end

		return v472 * 10 + n16, v472
	end

	local function v494(p179)
		return type(p179) == "table" and type(p179.id) == "string" and (p179.kind == "effect" or p179.kind == "basicStat")
	end

	t56.best = function(p180, p181, p182)
		local v495
		local v496 = -math.huge
		local n17 = 0
		local v498 = true

		for _, v in ipairs(p180) do
			local v501, v502 = t56.score(v, p181, p182)

			v498 = v498 and v502 ~= nil
			n17 = math.max(n17, v502 or 0)

			if v494(v) then
				if v495 and not (v496 < v501) then
					continue
				end

				v495 = v
				v496 = v501
			end
		end

		return v495, n17, v498
	end

	local function v503(p183, p184)
		local v504 = table.clone(p183)

		v504[p184] = type(p183[p184]) == "table" and table.clone(p183[p184]) or nil

		return v504
	end
	local function v505(p185, p186, p187, p188)
		local v506 = type(p185) == "table" and p185[p186]

		if type(v506) ~= "table" then
			return nil
		end

		local v507 = type(v506[1]) == "table"

		if v507 ~= (p188 == true) then
			return nil
		end

		if v507 then
			return type(v506[p187]) == "table" and v506[p187] or nil
		end

		return v506
	end

	t56.project = function(p189, p190, p191, p192, p193, p194)
		if not v494(p189) then
			return nil
		end

		if p189.kind == "basicStat" then
			local v508 = v505(p190, p192, p193, p194)

			if not v508 or type(v508[p189.id]) ~= "number" then
				return nil
			end

			local v509 = v503(p190, p192)
			local v510 = v509[p192]

			if p194 then
				v510[p193] = table.clone(v510[p193])
				v510 = v510[p193]
			end

			local id = p189.id

			v510[id] += 1

			return v509, p191
		end

		local v512 = v505(p191, p192, p193, p194)

		if not v512 then
			return nil
		end

		for _, v in ipairs(v512) do
			if v == p189.id then
				return nil
			end
		end

		local v515 = v503(p191, p192)
		local v516 = v515[p192]

		if p194 then
			v516[p193] = table.clone(v516[p193])
			v516 = v516[p193]
		end

		v516[#v516 + 1] = p189.id

		return p190, v515
	end
	t56.bestBySimulation = function(p195, p196)
		if p196.seed and v452.ready() and type(p196.roles) == "table" then
			if type(p196.directions) == "table" then
				local v517 = v452.maxDuration(p196.arena)

				local function v518(p197, p198)
					local v519, v520 = v452.run(p196.seed, p196.roles, p196.directions, p197, p198, p196.arena, p196.deadline, p196.valid)

					if v519 then
						return v452.outcome(v519, p196.team), v452.score(v519, v520, p196.team, v517)
					end

					return nil
				end

				local v521 = v518(p196.statLevels, p196.traits)
				local v522
				local n18 = -1
				local n19 = -1
				local v525 = -math.huge
				local n20 = 0

				for _, v in ipairs(p195) do
					if p196.deadline <= os.clock() or p196.valid and not p196.valid() then
						break
					end

					local v529, v530 = t56.project(v, p196.statLevels, p196.traits, p196.team, p196.index, p196.teamMode)

					if v529 then
						local v531, v532 = v518(v529, v530)

						if v531 then
							n20 += 1

							local v533 = t56.score(v, p196.roleId, p196.secondary)

							if n18 < v531 or v531 == n18 and n19 < v532 or v531 == n18 and v532 == n19 and v525 < v533 then
								v522 = v
								n18 = v531
								n19 = v532
								v525 = v533
							end
						end
					end

					v452.breathe()
				end

				if not v522 or n20 < 2 then
					return nil
				end

				local v534 = n18 >= 1 and "wins" or n18 >= 0.5 and "draws" or "loses"
				local v535 = v521 and n18 > v521 and " (turns the round around)" or v521 and n18 < v521 and " (best of a losing round)" or ""

				return v522, string.format("%s: simulated, %s next round%s", v522.id, v534, v535), n18
			end
		end

		return nil
	end

	return t56
end
t1["features/duel"] = function(p199)
	local v536 = p199("core/env")
	local v537 = p199("shared/life")
	local v538 = p199("core/ui")
	local v539 = p199("core/match")
	local v540 = p199("core/sim")
	local v541 = p199("core/solver")
	local v542 = p199("core/profile")
	local v543 = p199("core/stats")
	local v544 = p199("core/limits")
	local v545 = p199("core/upgrades")
	local v546 = p199("core/trajectory")
	local Options = v538.Options
	local t58 = {
		"1v1 (3 HP)",
		"2v2"
	}
	local t59 = {
		["1v1 (3 HP)"] = "DuelQuickPlayRequest",
		["2v2"] = "Duel2v2QuickPlayRequest"
	}
	local t60 = {
		"Smart",
		"Best win rate",
		"First offered",
		"Selected inventory ball"
	}
	local t61 = {}

	for _, v in ipairs(v536.loadModule("Config").ball.list) do
		if v.canPlayerUse then
			t61[#t61 + 1] = v.displayName
		end
	end

	table.sort(t61)

	local Duel = v538.Tabs.Duel
	local v555 = Duel:AddGroupbox({
		Name = "Auto Farm"
	})

	v555:AddToggle("AutoDuel", {
		Text = "Auto Farm Duels",
		Default = false
	})
	v538.automation("AutoDuel")
	v555:AddDropdown("DuelMode", {
		Text = "Queue Mode",
		Values = t58,
		Default = t58[1]
	})
	v555:AddToggle("StopAtCoinCap", {
		Text = "Stop At Daily Coin Cap",
		Default = true
	})
	v555:AddToggle("ResumeAfterReset", {
		Text = "Resume After Daily Reset",
		Default = true
	})
	v555:AddButton({
		Text = "Leave Table",
		Func = function()
			v536.event("DuelTableLeaveRequest"):FireServer()
		end
	})

	local v556 = v538.panel(Duel:AddGroupbox({
		Name = "Live Match"
	}), 6, "Match Info")
	local v557 = Duel:AddGroupbox({
		Name = "Ball Selection"
	})

	v557:AddDropdown("PickStrategy", {
		Text = "Pick Mode",
		Values = t60,
		Default = t60[1]
	})
	v557:AddToggle("FreePick", {
		Text = "Use Free Pick",
		Default = true
	})

	local u558

	local function v559()
		local items = v536.data("items")

		if type(items) ~= "table" then
			return nil
		end

		local t62 = { "Choose an inventory ball" }
		local t63 = {}
		local t64 = {}

		for _, item in pairs(items) do
			if type(item) == "table" and item.itemType == "Ball" and type(item.itemId) == "string" then
				if item.ownerUserId ~= nil then
					if item.ownerUserId ~= v536.LocalPlayer.UserId then
						continue
					end
				end

				if not t64[item.itemId] then
					local v566 = v536.loadModule("Config").ball.byCnId[item.itemId]

					if v566 and v566.canPlayerUse ~= false then
						t64[item.itemId] = true

						local v567 = v536.ballName(item.itemId) .. " [" .. item.itemId .. "]"

						t63[v567] = item.itemId
						t62[#t62 + 1] = v567
					end
				end
			end
		end

		table.sort(t62, function(p200, p201)
			if p200 == "Choose an inventory ball" then
				return p201 ~= "Choose an inventory ball"
			end

			if p201 == "Choose an inventory ball" then
				return false
			end

			return p200 < p201
		end)

		return t62, t63
	end

	local v568, v569 = v559()
	local u570 = v569 or {}

	v557:AddDropdown("InventoryBall", {
		Text = "Inventory Ball",
		Values = v568 or { "Choose an inventory ball" },
		Default = "Choose an inventory ball"
	})
	v557:AddToggle("PaidInventoryPick", {
		Text = "Allow Paid Picks",
		Default = false
	})

	local v571 = v557:AddLabel("Waiting for a ball offer.", true, "Pick Cost")

	local function v572()
		if Options.PickStrategy.Value == "Selected inventory ball" then
			return u570[Options.InventoryBall.Value]
		end
	end
	local function v573(p202)
		local selectPrice = p202 and p202.selectPrice

		if type(selectPrice) == "number" and not (selectPrice < 0 or selectPrice ~= selectPrice) then
			if selectPrice ~= math.huge then
				if selectPrice == 0 then
					return true, "Inventory pick: free."
				end

				local vouchers = v536.data("vouchers")
				local v576 = type(vouchers) == "table" and tonumber(vouchers["指定卡"])

				if (v576 or 0) >= 1 then
					return v538.on("PaidInventoryPick"), "Inventory pick: 1 pick voucher" .. (v538.on("PaidInventoryPick") and "." or " (paid picks off).")
				end

				local v577 = (tonumber(v536.data("diamonds")) or 0) >= selectPrice
				local v578 = not v538.on("PaidInventoryPick") and " (paid picks off)." or not v577 and " (not enough diamonds)." or "."

				return v538.on("PaidInventoryPick") and v577, string.format("Inventory pick: %s diamonds%s", tostring(selectPrice), v578)
			end
		end

		return false, "Inventory selection is unavailable."
	end

	v537.loop("duel:inventory", 3, function()
		local v579, v580 = v559()

		if v579 then
			local v581 = table.concat(v579, "\0")

			u570 = v580

			if v581 ~= u558 then
				u558 = v581
				v536.elevate()
				Options.InventoryBall:SetValues(v579)
			end
		end

		if not v537.alive then
			return
		end

		v536.elevate()

		if v539.seated() and v539.phase() == "Picking" and not v539.ballLocked then
			local _, v583 = v573(v539.offer)

			v536.elevate()
			v571:SetText(v583)
		else
			v571:SetText("Inventory picks: available while choosing a ball.")
		end
	end)
	v557:AddDropdown("NeverPick", {
		Text = "Blacklisted Balls",
		Values = t61,
		Multi = true,
		Default = {}
	})
	v557:AddToggle("RerollBadOffers", {
		Text = "Auto Reroll Bad Offers",
		Default = true
	})
	v557:AddToggle("UseOwnedDiamondsForRerolls", {
		Text = "Reroll With Diamonds",
		Default = false
	})
	v557:AddSlider("RerollThreshold", {
		Text = "Reroll Below Win Rate (%)",
		Default = 50,
		Min = 30,
		Max = 70,
		Rounding = 0
	})
	v557:AddSlider("PickDelay", {
		Text = "Pick Delay (s)",
		Default = 2,
		Min = 0,
		Max = 20,
		Rounding = 0
	})

	local v584 = v538.Tabs.Aim:AddGroupbox({
		Name = "Smart Aim"
	})

	v584:AddToggle("SmartAim", {
		Text = "Smart Aim",
		Default = true
	})
	v584:AddToggle("AimTrajectory", {
		Text = "Show Aim Path",
		Default = true,
		Callback = function(p203)
			if not p203 then
				v546.clear()
			end
		end
	})
	v584:AddDropdown("AimStyle", {
		Text = "Aim Style",
		Values = {
			"Max Win Rate",
			"Balanced",
			"Exploit",
			"Safe"
		},
		Default = "Max Win Rate"
	})
	v584:AddSlider("AimThinkTime", {
		Text = "Think Time (s)",
		Default = 18,
		Min = 3,
		Max = 24,
		Rounding = 0
	})

	local v585 = v538.Tabs.Aim:AddGroupbox({
		Name = "Upgrade Cards"
	})

	v585:AddToggle("RerollLowUpgrades", {
		Text = "Reroll 1-Star Cards",
		Default = true
	})
	v585:AddToggle("SimulateUpgrades", {
		Text = "Simulate Card Picks",
		Default = true
	})

	local v586 = v585:AddLabel("No card picked yet.", true, "Last Card")
	local session = {
		rounds = {
			won = 0,
			lost = 0,
			draw = 0
		},
		matches = {
			won = 0,
			lost = 0
		},
		coins = 0
	}

	v539.status = "Off"

	local prediction
	local history = {}

	v539.history = history
	v539.session = session

	local function v590(p204, p205)
		return typeof(p204) == "Vector2" and typeof(p205) == "Vector2" and (p204 - p205).Magnitude < 0.001
	end
	local function v591(p206)
		local v592 = p206 == "Blue" and "Yellow"

		return v592 or "Blue"
	end
	local function v593(p207, p208)
		local t65 = {}
		local v595 = v539.teamSize() > 1

		for _, v in ipairs(p207) do
			if v595 then
				t65[v.team] = t65[v.team] or {}
				t65[v.team][v.index] = p208(v)
			else
				t65[v.team] = p208(v)
			end
		end

		return t65
	end
	local function v598(p209, p210)
		local v599 = type(p209) == "table" and p209[p210]

		if type(v599) ~= "table" then
			return v536.ballName(v599)
		end

		local t66 = {}

		for _, v in ipairs(v599) do
			t66[#t66 + 1] = v536.ballName(v)
		end

		return table.concat(t66, " + ")
	end

	v539.onRound(function(p211, p212)
		local rounds = session.rounds

		if p212 == nil then
			rounds.draw += 1
		elseif p212 then
			rounds.won += 1
		else
			rounds.lost += 1
		end

		if prediction then
			prediction.result = p212
		end

		local replayOptions = p211.replayOptions or {}
		local v605 = v539.team()
		local t67 = {
			round = p211.round,
			won = p212,
			balls = string.format("%s vs %s", v598(replayOptions.selectedRoles, v605), v598(replayOptions.selectedRoles, v591(v605)))
		}

		if prediction and prediction.seed then
			t67.seedRight = prediction.seed == p211.seed

			local othersKeptAim = true
			local opponents = 0
			local opponentsKept = 0

			for _, v in ipairs(v539.players()) do
				local v612 = prediction.assumed[v.userId]
				local teammateKeptAim = v612 ~= nil and v590(v612, v539.forPlayer(replayOptions.initialDirections, v.team, v.index))

				if v612 and not teammateKeptAim then
					othersKeptAim = false
				end

				if v.teammate then
					t67.teammateKeptAim = teammateKeptAim
				elseif not v.me then
					opponents += 1
					opponentsKept += teammateKeptAim and 1 or 0
				end
			end

			t67.othersKeptAim = othersKeptAim
			t67.opponentsKeptAim = string.format("%d/%d", opponentsKept, opponents)
			t67.opponentsKept = opponentsKept
			t67.opponents = opponents
			t67.predicted = prediction.predicted

			local worst = prediction.worst

			t67.expected = prediction.expected
			t67.worst = worst
		end

		for _, v in ipairs(v539.players()) do
			if not v.me then
				v542.observe(v.userId, v539.keepsAim(v), v539.forPlayer(replayOptions.selectedRoles, v.team, v.index), not v.teammate and p212 or nil)
			end
		end

		history[#history + 1] = t67

		if #history > 30 then
			table.remove(history, 1)
		end

		if p211.matchFinished then
			local matches = session.matches

			if p212 then
				matches.won += 1
			else
				matches.lost += 1
			end
		end
	end)
	v539.listen("CurrencyChanged", function(p213, p214, p215, p216)
		if p213 == "coins" and type(p214) == "number" then
			if type(p216) == "table" and p216.type == "duelReward" then
				session.coins += p214
			end
		end
	end)

	local function v618(p217)
		return (Options.NeverPick and Options.NeverPick.Value or {})[v536.ballName(p217)] == true
	end
	local function v619(p218)
		local t68 = {}

		for _, v in ipairs(p218) do
			if not v618(v) then
				t68[#t68 + 1] = v
			end
		end

		return #t68 > 0 and t68 or p218
	end
	local function v623(p219)
		if v539.teamSize() ~= 1 then
			return nil
		end

		for _, v in ipairs(p219) do
			if v.me then
				continue
			end

			return v
		end

		return nil
	end
	local function v626(p220, p221)
		if #p220 == 0 then
			return nil, "no eligible balls"
		end

		local v627 = p220[1]
		local n21 = -1
		local v629 = false

		for _, v in ipairs(p220) do
			local v632 = v543.against(v, p221)

			v629 = v629 or v632 ~= nil

			local v633 = v632 or 0

			if n21 < v633 then
				v627 = v
				n21 = v633
			end
		end

		if not v629 then
			return v627, v536.ballName(v627) .. ": statistics unavailable"
		end

		local v634 = v627
		local s3 = "%s: %d%% win rate%s"
		local v636 = v536.ballName(v627)

		return v634, string.format(s3, v636, math.floor(n21 * 100 + 0.5), p221 and " vs " .. v536.ballName(p221) or "")
	end
	local function v637(p222, p223, p224)
		local v638 = v539.nextSeed()

		if not v638 or not v540.ready() then
			return nil
		end

		local v639 = v539.players()
		local t69 = {}
		local t70 = {}

		for _, v in ipairs(v639) do
			if v.me then
				continue
			end

			local v644, v645 = v539.lastPlay(v)
			local roleId = v.teammate and v.roleId or v644 or v542.likelyBall(v.userId)

			if not roleId or not v645 then
				return nil
			end

			t69[v.userId] = roleId
			t70[v.userId] = v539.keepsAim(v) ~= false and v645 or nil
		end

		local replayOptions = v539.lastReplay.replayOptions or {}
		local v648 = v539.arena()
		local v649 = v541.columns(v639, t70, v542.tableKeepRate(v639), 6)
		local v650
		local n22 = -1
		local v652
		local n23 = 0
		local v654 = math.max(1, (p223 - os.clock()) / #p222)

		for _, v in ipairs(p222) do
			if not p224() then
				return nil
			end

			local v657, v658 = v541.solve({
				team = v539.team(),
				seed = v638,
				roles = v593(v639, function(p225)
					return p225.me and v or t69[p225.userId]
				end),
				ours = v540.directions(16),
				opponents = v649,
				place = function(p226, p227)
					local function v659(p228)
						return p228.me and p226 or p227.others[p228.userId]
					end

					return v593(v639, v659)
				end,
				statLevels = replayOptions.statLevels,
				traits = replayOptions.selectedSecondaryTraits,
				arena = v648,
				lambda = 0,
				deadline = math.min(p223, os.clock() + v654),
				valid = p224
			})

			if v657 then
				local v660 = v657.expected + 0.1 * (v657.wins / math.max(1, v658)) + 0.1 * (v543.winRate(v) or 0.5)

				if n22 < v660 then
					v650 = v
					n22 = v660
					v652 = v657
					n23 = v658
				end
			end
		end

		if v650 then
			return v650, string.format("%s: %d%% expected, beats %d/%d of their likely aims (simulated)", v536.ballName(v650), math.min(100, math.floor(v652.expected * 100 + 0.5)), v652.wins, n23)
		end

		return nil
	end
	local function v661(p229, p230, p231)
		local Value = Options.PickStrategy.Value
		local v663 = v572()

		if v663 and table.find(p229, v663) then
			return v663, v536.ballName(v663) .. ": selected inventory ball"
		end

		if Value == "First offered" then
			return p229[1], v536.ballName(p229[1]) .. ": first offered"
		end

		if Value == "Smart" then
			local v664, v665 = v637(p229, p230, p231)

			if v664 then
				return v664, v665
			end
		end

		local v666 = v623(v539.players())

		return v626(p229, v666 and (v539.lastPlay(v666) or v542.likelyBall(v666.userId)))
	end
	local function v667(p232, p233)
		local v668 = os.clock() + p233

		while v537.alive and not p232() and os.clock() < v668 do
			v537.wait(0.1)
		end

		v536.elevate()

		return v537.alive and p232()
	end

	local t71 = {}

	local function v670(p234, p235)
		local now = os.clock()

		if v537.alive then
			if not (now - (t71[p234] or -math.huge) < p235) then
				t71[p234] = now

				return true
			end
		end

		return false
	end
	local function v672(p236, p237, p238, p239)
		local function v673()
			local UseOwnedDiamondsForRerolls = v538.on("UseOwnedDiamondsForRerolls")

			if p236 == "ball" then
				return v539.canRerollBall(UseOwnedDiamondsForRerolls)
			end

			return v539.canRerollUpgrade(UseOwnedDiamondsForRerolls)
		end

		if not (p237.rerollTried or p238 - os.clock() < 4 or not v673()) then
			if v670("reroll:" .. p236, 5) then
				local v675 = v536.event(p236 == "ball" and "DuelTableBallReroll" or "DuelTableUpgradeReroll")

				if not p239() or not v673() then
					return
				end

				p237.rerollTried = true
				p237.rerollPending = true
				v539.status = p236 == "ball" and "Rerolling bad balls" or "Rerolling one-star upgrades"
				v536.elevate()
				v675:FireServer(v539.tableModel)
				v667(function()
					return not p239() or not p237.rerollPending
				end, math.min(3, p238 - os.clock()))

				return
			end
		end
	end
	local function v676(p240)
		if #p240 == 0 then
			return false
		end

		for _, v in ipairs(p240) do
			local v679 = v543.winRate(v)

			if not v618(v) and (v679 == nil or Options.RerollThreshold.Value <= v679 * 100) then
				return false
			end
		end

		return true
	end
	local function v680(p241)
		local tableModel = v539.tableModel
		local v682 = p241.at + (p241.duration or 30) - 4

		local function v683()
			return v537.alive and v538.on("AutoDuel") and v539.seated() and v539.phase() == "Picking" and v539.tableModel == tableModel and v539.offer == p241 and not v539.ballLocked
		end

		if not v683() then
			return true
		end

		local offer = p241.offer or {}
		local v685 = false
		local v686 = v572()
		local v687 = v686 and table.find(offer, v686) ~= nil
		local FreePick = not v687 and (v686 ~= nil or Options.PickStrategy.Value ~= "Selected inventory ball" and (v538.on("FreePick") or v538.on("PaidInventoryPick"))) and v573(p241) and (p241.selectPrice > 0 or v538.on("FreePick") or v686 ~= nil)

		if FreePick and not p241.selectAsked and v670("inventoryPick", 5) then
			p241.selectAsked = true
			p241.selectPending = true
			p241.selectError = nil
			p241.selectAskedAt = os.clock()
			v539.selectList = nil
			v536.elevate()
			v536.event("DuelTableBallSelectPurchase"):FireServer(tableModel)
			v667(function()
				return not v683() or not p241.selectPending
			end, math.max(0, math.min(4, v682 - os.clock())))
		end

		if not v683() then
			return true
		end

		if FreePick and p241.selectPending and os.clock() < v682 - 1 then
			v539.status = "Waiting for inventory choices"

			return false
		end

		if FreePick and v539.selectList and not p241.selectError and type(v539.selectList.roleIds) == "table" and #v539.selectList.roleIds > 0 and (not v686 or table.find(v539.selectList.roleIds, v686)) then
			offer = v539.selectList.roleIds
			v685 = true
		end

		if not v685 and not v687 and v538.on("RerollBadOffers") and v676(offer) and v539.canRerollBall(v538.on("UseOwnedDiamondsForRerolls")) then
			v672("ball", p241, v682, v683)
		end

		if not v683() then
			return true
		end

		if p241.rerollPending and os.clock() < v682 - 1 then
			v539.status = "Waiting for ball reroll"

			return false
		end

		local offer2 = v685 and offer or p241.offer or {}

		if #offer2 == 0 then
			return false
		end

		local v690 = math.min(p241.at + 12, v682 - 8)

		if v539.teamSize() > 1 and Options.PickStrategy.Value == "Smart" and v539.nextSeed() then
			v539.status = "Picking a ball (waiting for your teammate's pick)"
			v667(function()
				if v690 <= os.clock() or not v683() then
					return true
				end

				for _, v in ipairs(v539.players()) do
					if v.teammate and v.roleId then
						return true
					end
				end

				return false
			end, 12)
		end

		if not v683() then
			return true
		end

		v539.status = "Picking a ball"

		local offer3 = v685 and offer2 or p241.offer or {}
		local revision = p241.revision
		local v695 = v572()
		local v696, v697 = v661(v695 and table.find(offer3, v695) and { v695 } or v619(offer3), v682 - 1, v683)
		local v698 = math.min(p241.at + Options.PickDelay.Value, v682)

		v667(function()
			local v699 = not v683()

			return v699 or os.clock() >= v698
		end, math.max(0, v698 - os.clock()))

		if not v683() then
			return true
		end

		if not v696 or p241.revision ~= revision then
			return false
		end

		if v685 then
			local v700 = v572()

			if v700 and v700 ~= v696 then
				return false
			end

			local v701, v702 = v573(p241)

			if not v701 then
				v536.elevate()
				v571:SetText(v702)

				return false
			end
		end

		if not v683() then
			return true
		end

		p241.selectConfirmError = nil

		if v685 and p241.inventorySubmitted then
			return true
		end

		local v703 = v536.event(v685 and "DuelTableBallSelfSelect" or "DuelTableBallSelect")

		if v685 then
			local v704 = v572()

			if v704 and v704 ~= v696 or not v573(p241) then
				return false
			end
		end

		if not v683() then
			return true
		end

		if v685 then
			p241.inventorySubmitted = true
		end

		v536.elevate()
		v703:FireServer(tableModel, v696)

		local v705 = v539.isWeeklyFree(v696) and " (weekly free)" or ""

		prediction = {
			text = "Picked " .. v697 .. v705
		}
		v539.status = "Ball selected: " .. v536.ballName(v696) .. v705

		if v685 then
			v667(function()
				return not v683() or p241.selectConfirmError ~= nil
			end, 3)
		end

		if v685 and v683() then
			local v706, v707 = v626(v619(p241.offer or {}))

			if v706 then
				v536.elevate()
				v536.event("DuelTableBallSelect"):FireServer(tableModel, v706)
				prediction = {
					text = "Picked " .. v707
				}
				v539.status = "Inventory choice unavailable; selected " .. v536.ballName(v706)
			end
		end

		return true
	end
	local function v708()
		if not v540.ready() then
			v539.status = "Waiting for simulation modules"

			return
		end

		local aimToken = v539.aimToken
		local tableModel = v539.tableModel

		local function v711()
			local SmartAim = v537.alive and v538.on("SmartAim")

			return SmartAim and v539.seated() and v539.phase() == "Aiming" and v539.aimToken == aimToken and v539.tableModel == tableModel and not v539.aimLocked
		end

		local v713 = v539.players()
		local v714

		for _, v in ipairs(v713) do
			if v.me then
				v714 = v
			end

			if v.roleId then
				continue
			end

			return
		end

		if not v538.on("SmartAim") or not v714 then
			return
		end

		v539.status = "Aiming"

		local v717 = math.min(Options.AimThinkTime.Value, 26)
		local v718 = v539.aimStartedAt + 30 - 4 - v717
		local v719 = false

		for _, v in ipairs(v713) do
			v719 = v719 or v.teammate
		end

		while v719 and v711() and os.clock() < v718 do
			local teammateAim = v539.teammateAim

			if teammateAim and os.clock() - teammateAim.at >= 2 then
				break
			end

			v539.status = "Aiming (waiting for your teammate's aim)"
			v537.wait(0.2)
		end

		if not v711() then
			return
		end

		v539.status = "Aiming (solving launch directions)"

		local v723 = v539.nextSeed()
		local t72 = {}

		for _, v in ipairs(v713) do
			if not v.me then
				local _, v728 = v539.lastPlay(v)

				t72[v.userId] = v.teammate and v539.teammateAim and v539.teammateAim.userId == v.userId and v539.teammateAim.direction or v539.keepsAim(v) ~= false and v728 or nil
			end
		end

		local replayOptions = v539.lastReplay and v539.lastReplay.replayOptions or {}
		local v730 = v539.team()
		local v731 = v593(v713, function(p242)
			return p242.roleId
		end)

		local function v732(p243, p244)
			local function v733(p245)
				local me = p245.me and p243

				return me or p244.others[p245.userId]
			end

			return v593(v713, v733)
		end

		local v735 = math.clamp(math.floor(v717 / 18 * 48 / 6) * 6, 12, 48)
		local v736 = math.min(os.clock() + v717, v539.aimStartedAt + 30 - 4)
		local v737 = v539.arena()
		local direction, expected, v740, t73

		if v723 then
			local v742 = v542.tableKeepRate(v713)
			local v743 = math.clamp(math.floor(v717 / 2), 4, 12)
			local v744, v745 = v539.stakes()
			local v746 = v541.lambda(Options.AimStyle.Value, v744, v745)
			local v747, v748 = v541.solve({
				team = v730,
				seed = v723,
				roles = v731,
				ours = v540.directions(v735),
				opponents = v541.columns(v713, t72, v742, v743),
				place = v732,
				statLevels = replayOptions.statLevels,
				traits = replayOptions.selectedSecondaryTraits,
				arena = v737,
				lambda = v746,
				deadline = v736,
				valid = v711
			})

			if not v747 or not v711() then
				return
			end

			direction = v747.direction
			expected = v747.expected
			v740 = string.format("floor %s | beats %d/%d aims", v747.worst >= 1 and "a win" or v747.worst >= 0.5 and "a draw" or "a loss", v747.wins, v748)

			local v749 = v598

			t73 = {
				text = string.format("%s: %s (%s, %d%% expected, %s style at lambda %.2f)", string.format("%s vs %s", v598(v731, v730), v749(v731, v591(v730))), v747.winner == v730 and "expect a win" or v747.winner == "Draw" and "expect a draw" or "likely a loss", v740, math.min(100, math.floor(v747.expected * 100 + 0.5)), Options.AimStyle.Value, v746),
				seed = v723,
				assumed = t72,
				predicted = v747.winner == v730,
				expected = v747.expected,
				worst = v747.worst,
				wins = v747.wins,
				columns = v748,
				lambda = v746,
				modelled = v742
			}
		else
			local t74 = {}
			local v751 = math.clamp(math.floor(v717 / 10 * 6), 6, 20)

			for i = 1, v751 do
				local t75 = {}

				for _, v in ipairs(v713) do
					if not v.me then
						t75[v.userId] = t72[v.userId] or v540.randomDirection()
					end
				end

				t74[#t74 + 1] = {
					seed = v540.randomSeed(),
					others = t75,
					weight = 1
				}
			end

			local v756

			direction, expected, v756 = v540.bestDirection({
				team = v730,
				roles = v731,
				place = v732,
				directions = v540.directions(v735),
				scenarios = t74,
				arena = v737,
				deadline = v736,
				valid = v711
			})

			if not direction or not v711() then
				return
			end

			v740 = string.format("round 1 | %d seeds sampled", v751)

			local v757 = v598

			t73 = {
				text = string.format("%s: round 1, best aim wins %d%% of %d sampled seeds (%d/%d directions win the first)", string.format("%s vs %s", v598(v731, v730), v757(v731, v591(v730))), math.floor(expected * 100 + 0.5), v751, v756 or 0, v735),
				expected = expected
			}
		end

		v536.elevate()

		if v538.on("AimTrajectory") then
			local ok, result = pcall(v546.show, v714, direction, expected, v740)

			v537.errors["duel:trajectory"] = not ok and tostring(result) or nil

			if not ok then
				v546.clear()
			end
		end

		if not v711() then
			v546.clear()

			return
		end

		v536.elevate()

		if v539.teamSize() > 1 then
			v536.unreliable("DuelTableAimPreview"):FireServer(v539.tableModel, direction)
		end

		v536.event("DuelTableLaunchDirection"):FireServer(v539.tableModel, direction)
		prediction = t73
		v539.status = string.format("Aim selected (%d%% expected, %s)", math.min(100, math.floor(expected * 100 + 0.5)), v740)

		return true
	end
	local function v760(p246)
		local tableModel = v539.tableModel
		local v762 = v539.phase()

		local function v763()
			return v537.alive and v538.on("AutoDuel") and v539.seated() and v539.tableModel == tableModel and v539.phase() == v762 and v539.upgradeOffer == p246
		end

		local v764 = v539.players()
		local v765
		local roleId
		local v767
		local v768, v769, v770 = ipairs(v764)
		local v771 = geniter(v768, v769, v770)

		while true do
			local v772 = table.pack(v771())

			if not v772[1] then
				break
			end

			local v773 = v772[3]

			if v773.me then
				v765 = v773
				roleId = v773.roleId or v539.ballLocked and v539.ballLocked.roleId or v539.lastPlay(v773)

				local replayOptions = v539.lastReplay and v539.lastReplay.replayOptions
				local selectedSecondaryTraits = replayOptions and replayOptions.selectedSecondaryTraits

				v767 = selectedSecondaryTraits and selectedSecondaryTraits[v773.team]

				if v539.teamSize() > 1 and type(v767) == "table" then
					v767 = v767[v773.index]
				end

				break
			end
		end

		local v776 = p246.at + (p246.duration or 20) - 2
		local best = v545.best
		local _, v779, v780 = best(p246.offer or {}, roleId, v767)

		if v763() and v538.on("RerollLowUpgrades") and v780 and v779 == 1 and v539.canRerollUpgrade(v538.on("UseOwnedDiamondsForRerolls")) then
			v672("upgrade", p246, v776, v763)
		end

		if not v763() then
			return true
		end

		if p246.rerollPending and os.clock() < v776 - 1 then
			v539.status = "Waiting for upgrade reroll"

			return false
		end

		local offer = p246.offer or {}
		local v782
		local v783

		if v538.on("SimulateUpgrades") and v765 then
			local replayOptions = v539.lastReplay and v539.lastReplay.replayOptions or {}
			local t76 = {}
			local t77 = {}
			local v787 = true
			local v788, v789, v790 = ipairs(v764)

			for _, v in v788, v789, v790 do
				local v793, v794 = v539.lastPlay(v)

				if not v793 or not v794 then
					v787 = false

					break
				end

				local userId = v.userId

				t76[v.userId] = v793
				t77[userId] = v794
			end

			if v787 then
				v783, v782 = v545.bestBySimulation(offer, {
					seed = v539.nextSeed(),
					team = v765.team,
					index = v765.index,
					teamMode = v539.teamSize() > 1,
					roles = v593(v764, function(p247)
						return t76[p247.userId]
					end),
					directions = v593(v764, function(p248)
						return t77[p248.userId]
					end),
					statLevels = replayOptions.statLevels,
					traits = replayOptions.selectedSecondaryTraits,
					arena = v539.arena(),
					roleId = roleId,
					secondary = v767,
					deadline = v776,
					valid = v763
				})
			end
		end

		if not v783 then
			v783 = v545.best(offer, roleId, v767)
			v782 = v783 and v783.id .. ": best star rating and trait match" or nil
		end

		if not v783 then
			return false
		end

		if not v763() then
			return true
		end

		v539.status = "Selecting upgrade: " .. v783.id
		v536.elevate()
		v586:SetText(tostring(v782))
		v536.event("DuelTableUpgradeSelect"):FireServer(tableModel, {
			kind = v783.kind,
			id = v783.id
		})

		return true
	end

	local u796 = -math.huge
	local u797 = false
	local u798 = false
	local n24 = 0
	local u800
	local u801
	local u802
	local u803

	local function v804()
		if v538.on("SmartAim") and v539.seated() and v539.phase() == "Aiming" and v539.aimToken then
			if not (u801 == v539.aimToken or v539.aimLocked) then
				local aimToken = v539.aimToken

				if v539.aimStartedAt + 30 - 4 <= os.clock() then
					u801 = aimToken
					v539.status = "Aim window closed; the game keeps the current aim"

					return
				end

				if v708() then
					u801 = aimToken
				end

				return
			end
		end
	end

	v537.loop("duel:auto", 0.25, function()
		if not v538.on("AutoDuel") then
			v539.status = v538.on("SmartAim") and "Auto duel off (smart aim still aims your rounds)" or "Off"
			v804()

			return
		end

		if not v539.seated() then
			if v538.on("StopAtCoinCap") and (v539.capped or v544.coins().capped) then
				v539.status = "Stopped at the coin cap"
				v538.set("AutoDuel", false)

				local now = os.clock()

				u797 = true
				n24 = now
				v538.notify("Auto duel", "Coin cap reached: duels pay nothing more until the reset.", 8)

				return
			end

			v539.status = "Queueing (" .. Options.DuelMode.Value .. ")"

			if os.clock() - u796 > 6 then
				u796 = os.clock()
				v536.event(t59[Options.DuelMode.Value] or t59[t58[1]]):FireServer()
			end

			return
		end

		local v807 = v539.phase()

		v539.status = v807 == "Aiming" and (v539.aimLocked or u801 == v539.aimToken) and "Aim selected (waiting for other players)" or "In a match: " .. tostring(v807)

		if v807 == "Upgrading" and v539.upgradeOffer and u802 ~= v539.upgradeOffer then
			local upgradeOffer = v539.upgradeOffer

			if v760(upgradeOffer) then
				u802 = upgradeOffer
			end

			return
		end

		if v807 == "Picking" and v539.offer and u800 ~= v539.offer and not v539.ballLocked then
			local offer = v539.offer

			if u803 ~= offer then
				u803 = offer
				prediction = nil
			end

			if v680(offer) then
				u800 = offer
			end
		elseif v807 == "Aiming" then
			v804()
		end
	end)
	v538.Toggles.AutoDuel:OnChanged(function(p249)
		if p249 and not u798 then
			u797 = false
		end
	end)
	v537.loop("duel:resume", 30, function()
		if u797 and not v538.on("AutoDuel") and v538.on("ResumeAfterReset") then
			if not (os.clock() - n24 < 600) then
				local v810 = v544.coins()

				if v810.dayMax and not v810.capped then
					if (v810.day or 0) == 0 then
						u797 = false
						v539.capped = false
						u798 = true
						v538.set("AutoDuel", true)
						u798 = false
						v538.notify("Auto duel", "Daily coin cap reset: auto farming duels again.", 8)
					end
				end

				return
			end
		end
	end)
	v537.loop("duel:panel", 0.5, function()
		v539.prediction = prediction

		local t78 = { "Status: " .. v539.status }
		local set, v813, v814

		if v539.seated() then
			local v815
			local v816

			for _, v in ipairs(v539.players()) do
				if v.me then
					v815 = v539.hp(v)
				elseif not (v.teammate or v816) then
					v816 = v539.hp(v)
				end
			end

			t78[#t78 + 1] = string.format("%s, round %d: you %s hp, them %s hp", tostring(v539.tableId), v539.round(), tostring(v815 or "?"), tostring(v816 or "?"))
			t78[#t78 + 1] = v539.nextSeed() and "Seed: known (exact simulation)" or "Seed: unknown until round 1 is played"

			if prediction then
				t78[#t78 + 1] = prediction.text .. (prediction.result == true and " - won" or prediction.result == false and " - lost" or "")
			end

			local rounds = session.rounds
			local matches = session.matches

			t78[#t78 + 1] = string.format("Session: matches %d-%d, rounds %d-%d%s, +%d coins", matches.won, matches.lost, rounds.won, rounds.lost, rounds.draw > 0 and string.format(" (%d drawn)", rounds.draw) or "", session.coins)

			local v821 = v544.coins()
			local dayMax = v821.dayMax

			if dayMax then
				dayMax = string.format("Duel coins today: %d / %d, this week: %d / %d", v821.day, v821.dayMax, v821.week, v821.weekMax or 0)
			end

			dayMax = dayMax or ""
			set = v556.set
			v813 = t78
			v814 = dayMax
		else
			if prediction then
				local v823 = prediction.result == true and " - won" or prediction.result == false and " - lost" or ""

				t78[#t78 + 1] = prediction.text .. v823
			end

			local rounds = session.rounds
			local matches = session.matches
			local v826 = #t78 + 1
			local format = string.format
			local s4 = "Session: matches %d-%d, rounds %d-%d%s, +%d coins"
			local won = matches.won
			local lost = matches.lost
			local won2 = rounds.won
			local lost2 = rounds.lost
			local v833 = rounds.draw > 0 and string.format(" (%d drawn)", rounds.draw)

			t78[v826] = format(s4, won, lost, won2, lost2, v833 or "", session.coins)

			local v834 = v544.coins()
			local dayMax = v834.dayMax

			if dayMax then
				dayMax = string.format("Duel coins today: %d / %d, this week: %d / %d", v834.day, v834.dayMax, v834.week, v834.weekMax or 0)
			end

			dayMax = dayMax or ""
			set = v556.set
			v813 = t78
			v814 = dayMax
		end

		set(v813, v814)
	end)
	v537.onCleanup(function()
		table.clear(t71)
		table.clear(history)
		prediction = nil
		u800 = nil
		u801 = nil
		u802 = nil
		u803 = nil
		v539.prediction = nil
		v546.clear()
	end)

	return {
		history = history,
		session = session
	}
end
t1["features/home"] = function(p250)
	local v836 = p250("core/env")
	local v837 = p250("shared/life")
	local v838 = p250("core/ui")
	local v839 = p250("core/match")
	local v840 = p250("core/limits")
	local tab = v838.Tabs.Home.tab
	local t79

	t79 = {
		start = os.clock(),
		fps = 0,
		frames = 0,
		fpsAt = 0,
		PREMIUM_URL = "www.neoxsoftworks.eu/getneox",
		DISCORD = "https://neoxsoftworks.eu/discord",
		cache = {},
		base = nil,
		genv = function(p251)
			local ok, result = pcall(function()
				return v836.genv[p251]
			end)
			local v845 = ok and result or nil

			return v845
		end,
		dur = function(p252)
			local v846 = math.max(0, math.floor(p252))

			if v846 < 60 then
				return v846 .. "s"
			end

			if v846 < 3600 then
				return string.format("%dm %ds", v846 // 60, v846 % 60)
			end

			if v846 < 86400 then
				return string.format("%dh %dm", v846 // 3600, v846 % 3600 // 60)
			end

			return string.format("%dd %dh", v846 // 86400, v846 % 86400 // 3600)
		end,
		isPremium = function()
			local neoxKeyType = t79.genv("NEOX_KEY_TYPE")

			return neoxKeyType == "lifetime" or neoxKeyType == "1month"
		end,
		keyType = function()
			local neoxKeyType = t79.genv("NEOX_KEY_TYPE")

			if neoxKeyType == "lifetime" then
				return "Lifetime"
			end

			if neoxKeyType == "1month" then
				return "Monthly"
			end

			if neoxKeyType == "default" then
				return "Standard 10H"
			end

			return "Unknown"
		end,
		timeLeft = function()
			if t79.genv("NEOX_KEY_IS_LIFETIME") then
				return "Never"
			end

			local neoxKeyExpiry = t79.genv("NEOX_KEY_EXPIRY")

			if type(neoxKeyExpiry) ~= "number" then
				return "Unknown"
			end

			local v850 = math.floor(neoxKeyExpiry - os.time())

			if v850 <= 0 then
				return "Expired"
			end

			return t79.dur(v850)
		end,
		expiresOn = function()
			if t79.genv("NEOX_KEY_IS_LIFETIME") then
				return "Never"
			end

			local neoxKeyExpiry = t79.genv("NEOX_KEY_EXPIRY")

			if type(neoxKeyExpiry) == "number" then
				return os.date("%Y-%m-%d %H:%M", neoxKeyExpiry)
			end

			return "Unknown"
		end
	}
	t79.field = function(p253, p254, p255)
		return string.format("<font color=\"rgb(%d,%d,%d)\">%s:</font> %s", math.floor(p255.R * 255), math.floor(p255.G * 255), math.floor(p255.B * 255), p253, tostring(p254))
	end
	t79.copy = function(p256, p257, p258)
		if v836.setClipboard and pcall(v836.setClipboard, p256) then
			v838.notify("Copied", p257, 4, true)
		else
			v838.notify("NEOX HUB", p258 or p256, 8, true)
		end
	end
	t79.put = function(p259, p260, p261)
		if p259 and t79.cache[p260] ~= p261 then
			t79.cache[p260] = p261
			v836.elevate()
			pcall(function()
				p259:SetDesc(p261)
			end)
		end
	end
	t79.support = #v836.missing == 0 and "Full" or "Missing " .. table.concat(v836.missing, ", ")
	v836.elevate()

	if t79.isPremium() then
		tab:Paragraph({
			Title = "NEOX HUB | PREMIUM ACTIVE",
			Desc = "Thank you for supporting NEOX HUB!\nNo ads, no key resets. Enjoy farming.",
			Image = v838.LOGO,
			ImageSize = 60
		})
	else
		tab:Paragraph({
			Title = "NEOX HUB | GO PREMIUM",
			Desc = "You are on the free 10 hour key.\n\n" .. "With Premium you get:\n" .. "  - No ads, no new key every 10 hours\n" .. "  - Farm all night without your key running out\n" .. "  - Monthly or Lifetime (never expires)\n" .. "  - You support new features and fixes\n\n" .. "Get it at: " .. t79.PREMIUM_URL,
			Image = v838.LOGO,
			ImageSize = 60
		})
		tab:Button({
			Title = "Copy Premium Link",
			Callback = function()
				t79.copy("https://" .. t79.PREMIUM_URL, "Premium link copied! Paste it in your browser.", "Go to " .. t79.PREMIUM_URL)
			end
		})
	end

	tab:Divider()
	tab:Section({
		Title = "Account"
	})
	v837.connect(v836.RunService.Heartbeat, function()
		t79.frames += 1

		local now = os.clock()

		if now - t79.fpsAt >= 1 then
			t79.fps = t79.frames
			t79.frames = 0
			t79.fpsAt = now
		end
	end, "home:fps")
	t79.sessionDesc = function()
		local field = t79.field
		local color3 = Color3.fromRGB(100, 230, 160)
		local color32 = Color3.fromRGB(120, 180, 255)
		local color33 = Color3.fromRGB(160, 165, 180)
		local color34 = Color3.fromRGB(255, 175, 90)
		local v858 = tostring(game.JobId)

		if #v858 > 18 then
			v858 = string.sub(v858, 1, 18) .. "..."
		end

		local neoxKeyUsageCount = t79.genv("NEOX_KEY_USAGE_COUNT")
		local neoxKeyDiscord = t79.genv("NEOX_KEY_DISCORD")
		local neoxActiveHwid = t79.genv("NEOX_ACTIVE_HWID")
		local s5 = "-"

		pcall(function()
			local value = game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()

			if type(value) == "number" then
				s5 = math.floor(value) .. "ms"
			end
		end)

		local s6 = "Unknown"

		pcall(function()
			s6 = tostring(v836.LocalPlayer.AccountAge) .. " days"
		end)

		local User = field("User", v836.LocalPlayer.Name, color3)
		local Executor = field("Executor", v836.executor, color3)
		local Support = field("Support", t79.support, color3)
		local Game = field("Game", "Ball VS Ball [" .. tostring(game.PlaceId) .. "]", color32)
		local Server = field("Server", v858, color33)
		local Players = field("Players", #v836.Players:GetPlayers() .. "/" .. tostring(v836.Players.MaxPlayers), color33)
		local sessionTime = field("Session time", t79.dur(os.clock() - t79.start), color34)
		local keyType = field("Key Type", t79.keyType(), color32)
		local timeLeft = field("Time Left", t79.timeLeft(), color34)
		local expiresOn = field("Expires On", t79.expiresOn(), color33)
		local Usage = field("Usage", type(neoxKeyUsageCount) == "number" and tostring(neoxKeyUsageCount) or "-", color33)
		local Discord = field("Discord", type(neoxKeyDiscord) == "string" and neoxKeyDiscord ~= "" and neoxKeyDiscord or "Not Linked", color32)
		local v877 = field
		local s7 = "HWID"
		local v879 = type(neoxActiveHwid) == "string" and #neoxActiveHwid >= 4 and "****" .. string.sub(neoxActiveHwid, -4) or "Unknown"

		return User .. "\n" .. Executor .. "\n" .. Support .. "\n" .. Game .. "\n" .. Server .. "\n" .. Players .. "\n" .. sessionTime .. "\n" .. keyType .. "\n" .. timeLeft .. "\n" .. expiresOn .. "\n" .. Usage .. "\n" .. Discord .. "\n" .. v877(s7, v879, color33) .. "\n" .. field("Ping", s5, color3) .. "\n" .. field("FPS", tostring(t79.fps), color3) .. "\n" .. field("Account Age", s6, color33)
	end
	t79.session = tab:Paragraph({
		Title = "Session",
		Desc = t79.sessionDesc()
	})
	tab:Divider()
	tab:Section({
		Title = "Live Status"
	})
	t79.status = tab:Paragraph({
		Title = "Active Features",
		Desc = "Loading..."
	})
	tab:Divider()
	tab:Section({
		Title = "Session Stats"
	})
	t79.stats = tab:Paragraph({
		Title = "Stats",
		Desc = "Loading..."
	})
	tab:Button({
		Title = "Reset Session Stats",
		Callback = function()
			t79.start = os.clock()

			local session = v839.session

			if session then
				t79.base = {
					mw = session.matches.won,
					ml = session.matches.lost,
					rw = session.rounds.won,
					rl = session.rounds.lost,
					coins = session.coins
				}
			end

			v838.notify("Stats Reset", "Session stats and timer have been reset.", 3, true)
		end
	})
	tab:Divider()
	tab:Section({
		Title = "Community"
	})
	tab:Button({
		Title = "Copy Discord Invite",
		Callback = function()
			t79.copy(t79.DISCORD, "Discord invite has been copied to your clipboard.", "neoxsoftworks.eu/discord")
		end
	})

	local function v881(p262)
		return v838.on(p262) and "ON" or "OFF"
	end

	v837.loop("home:live", 1, function()
		t79.put(t79.session, "session", t79.sessionDesc())

		local put = t79.put
		local status = t79.status
		local s8 = "status"

		put(status, s8, "Doing: " .. tostring(v839.status or "Idle") .. "\nAuto Farm Duels: " .. v881("AutoDuel") .. "\nSmart Aim: " .. v881("SmartAim") .. "\nAuto Claim Rewards: " .. v881("AutoClaim") .. "\nAuto Fuse Duplicates: " .. v881("AutoFuseDuplicates") .. "\nAuto Buy Crates: " .. v881("AutoBuyCrate") .. "\nResume After Reset: " .. v881("ResumeAfterReset") .. "\nWebhook Alerts: " .. (v838.Options.WebhookUrl and tostring(v838.Options.WebhookUrl.Value):match("^https?://") and "ON" or "OFF") .. "\nAnti AFK: " .. v881("AntiAfk") .. "\nAuto Rejoin On Kick: " .. v881("AutoRejoin"))

		local s9 = "?"

		pcall(function()
			local exp = v836.data("exp") or {}
			local v887, v888 = v836.call(v836.loadModule("ExperienceService").getLevelInfo, exp.total or 0)

			if v887 and type(v888) == "table" and v888.level then
				s9 = tostring(v888.level)
			end
		end)

		local n25 = 0
		local n26 = 0
		local matchStats = v836.data("matchStats") or {}

		for _, matchStat in pairs(matchStats) do
			if type(matchStat) == "table" then
				n25 += tonumber(matchStat.matches) or 0
				n26 += tonumber(matchStat.wins) or 0
			end
		end

		local t80 = {
			day = 0
		}

		pcall(function()
			t80 = v840.coins()
		end)

		local session = v839.session
		local base = t79.base or {
			mw = 0,
			ml = 0,
			rw = 0,
			rl = 0,
			coins = 0
		}
		local s10 = "-"

		if session then
			s10 = string.format("matches %d-%d, rounds %d-%d, +%d coins", session.matches.won - base.mw, session.matches.lost - base.ml, session.rounds.won - base.rw, session.rounds.lost - base.rl, session.coins - base.coins)
		end

		t79.put(t79.stats, "stats", "Session: " .. t79.dur(os.clock() - t79.start) .. "\nThis Session: " .. s10 .. "\nLevel: " .. s9 .. "\nCoins: " .. tostring(v836.data("coins") or "?") .. "\nDiamonds: " .. tostring(v836.data("diamonds") or "?") .. "\nMatches: " .. n25 .. " (won " .. n26 .. ", " .. (n25 > 0 and math.floor(n26 / n25 * 100 + 0.5) or 0) .. "%)" .. "\nWin Streak: " .. tostring(v836.data("winStreak") or 0) .. " (best " .. tostring(v836.data("maxWinStreak") or 0) .. ")" .. "\nDuel Coins Today: " .. tostring(t80.day or 0) .. " / " .. tostring(t80.dayMax or "no cap"))
	end)
	v837.spawn("home:reminders", function()
		if t79.isPremium() then
			return
		end

		if not v837.wait(20) then
			return
		end

		local t81 = {}
		local now = os.clock()

		local function v900(p263, p264, p265)
			if t81[p263] then
				return
			end

			t81[p263] = true
			v838.notify(p264, p265 .. "\nCopy the link in Home > Copy Premium Link.", 8, true)
		end

		local v901

		while true do
			if not v837.alive then
				return
			end

			local neoxKeyExpiry = t79.genv("NEOX_KEY_EXPIRY")

			v901 = type(neoxKeyExpiry) == "number" and math.floor(neoxKeyExpiry - os.time()) or nil

			if v901 and v901 > 0 then
				if v901 <= 900 then
					break
				end

				if v901 <= 3600 then
					v900("60m", "Key Ends In 1 Hour", "Your free key has about 1 hour left. With Premium you never need a new key.")
				end
			end

			if os.clock() - now >= 1800 then
				v900("farm", "Nice Session!", "You've been farming for 30+ minutes. Premium keeps it going all night with no key resets.")
			end

			if v837.wait(30) then
				continue
			end

			return
		end

		while true do
			v900("15m", "Key Expiring Soon", "Your free key ends in about " .. math.max(1, math.floor(v901 / 60)) .. " minutes. Premium never stops your farm.")

			while true do
				if os.clock() - now >= 1800 then
					v900("farm", "Nice Session!", "You've been farming for 30+ minutes. Premium keeps it going all night with no key resets.")
				end

				if not v837.wait(30) then
					return
				end

				if not v837.alive then
					return
				end

				local neoxKeyExpiry = t79.genv("NEOX_KEY_EXPIRY")

				v901 = type(neoxKeyExpiry) == "number" and math.floor(neoxKeyExpiry - os.time()) or nil

				if v901 and v901 > 0 then
					if v901 <= 900 then
						break
					elseif v901 <= 3600 then
						v900("60m", "Key Ends In 1 Hour", "Your free key has about 1 hour left. With Premium you never need a new key.")
					end
				end
			end
		end
	end)

	return {}
end
t1["features/intel"] = function(p266)
	local v904 = p266("core/env")
	local v905 = p266("shared/life")
	local v906 = p266("core/ui")
	local v907 = p266("core/match")
	local v908 = p266("core/profile")
	local Intel = v906.Tabs.Intel
	local v910 = Intel:AddGroupbox({
		Name = "Opponent Tracker"
	})
	local v911 = v906.panel(v910, 6, "At Your Table")

	v910:AddButton({
		Text = "Reset Opponent Data",
		Func = function()
			v908.forget()
			v906.notify("Intel", "Opponent history cleared. Everyone starts at the default aim-repeat guess again.", 5)
		end
	})

	local t82 = {}

	local function v913(p267)
		if t82[p267] == nil then
			local playerByUserId = v904.Players:GetPlayerByUserId(p267)

			t82[p267] = playerByUserId and playerByUserId.DisplayName ~= "" and playerByUserId.DisplayName or false
		end

		return t82[p267] or nil
	end

	v905.loop("intel:opponents", 1, function()
		local t83 = {}

		if v907.seated() then
			local v916 = v907.players()

			for _, v in ipairs(v916) do
				if not v.me then
					local v919 = v.teammate and " (teammate)" or ""

					t83[#t83 + 1] = v908.describe(v, v913(v.userId)) .. v919
				end
			end

			t83[#t83 + 1] = string.format("Chance the table repeats every aim: %d%%", math.floor(v908.tableKeepRate(v916) * 100 + 0.5))
		else
			t83[#t83 + 1] = "Not at a table. Opponents show here once you sit down."
		end

		v911.set(t83, string.format("%d opponents remembered", v908.count()))
	end)

	local v920 = v906.panel(Intel:AddGroupbox({
		Name = "Aim Solver"
	}), 6, "Solver Output")

	local function v921(p268)
		return p268 and string.format("%d%%", math.floor(p268 * 100 + 0.5)) or "?"
	end
	local function v922(p269)
		if p269 == nil then
			return "?"
		end

		return p269 >= 1 and "win" or p269 >= 0.5 and "draw" or "loss"
	end

	v905.loop("intel:solver", 0.5, function()
		local prediction = v907.prediction
		local t84 = {}
		local v925, v926 = v907.stakes()

		if v907.seated() then
			t84[#t84 + 1] = string.format("Round %d | seed %s | hp %s vs %s", v907.round(), v907.nextSeed() and "known" or "unknown", tostring(v925 or "?"), tostring(v926 or "?"))
		end

		if prediction and prediction.columns then
			t84[#t84 + 1] = string.format("Expected result: %s", v921(prediction.expected))
			t84[#t84 + 1] = string.format("Guaranteed floor: %s, whatever they aim", v922(prediction.worst))
			t84[#t84 + 1] = string.format("Beats %d of %d opponent aims", prediction.wins or 0, prediction.columns)
			t84[#t84 + 1] = string.format("Risk weight %.2f (0 exploits, 1 plays safe), aim repeat %s", prediction.lambda or 0, v921(prediction.modelled))
		elseif prediction then
			t84[#t84 + 1] = prediction.text
		else
			t84[#t84 + 1] = "No round solved yet."
		end

		v920.set(t84, "From round 2 every round is solved as a grid of your aims against theirs.")
	end)

	local v927 = v906.panel(Intel:AddGroupbox({
		Name = "Prediction Accuracy"
	}), 9, "Results")

	v905.loop("intel:accuracy", 1, function()
		local history = v907.history or {}
		local n27 = 0
		local n28 = 0
		local n29 = 0
		local n30 = 0
		local n31 = 0
		local n32 = 0

		for _, v in ipairs(history) do
			if v.predicted ~= nil and v.won ~= nil then
				n27 += 1
				n28 += v.predicted == v.won and 1 or 0
			end

			if v.seedRight ~= nil then
				n29 += 1
				n30 += v.seedRight and 1 or 0
			end

			if v.opponents then
				n31 += v.opponentsKept or 0
				n32 += v.opponents
			end
		end

		local t85 = {}
		local v938 = #t85 + 1

		if n27 > 0 then
			t85[v938] = string.format("Win/loss calls right: %d of %d (%d%%)", n28, n27, math.floor(n28 / n27 * 100 + 0.5)) or "Win/loss calls right: none judged yet"
			t85[#t85 + 1] = n29 > 0 and string.format("Seed predicted exactly: %d of %d", n30, n29) or "Seed predicted exactly: from round 2"
			t85[#t85 + 1] = n32 > 0 and string.format("Opponents repeated their aim: %d of %d", n31, n32) or "Opponents repeated their aim: from round 2"

			for i = #history, math.max(1, #history - 5), -1 do
				local v940 = history[i]
				local v941 = v940.won == true and "won" or v940.won == false and "lost" or "drew"
				local v942 = v940.predicted == nil and "" or v940.predicted and ", called a win" or ", called a loss"

				t85[#t85 + 1] = string.format("R%s %s: %s%s", tostring(v940.round), v940.balls or "?", v941, v942)
			end
		else
			t85[v938] = "Win/loss calls right: none judged yet"
			t85[#t85 + 1] = n29 > 0 and string.format("Seed predicted exactly: %d of %d", n30, n29) or "Seed predicted exactly: from round 2"

			local v943 = #t85 + 1
			local v944 = n32 > 0 and string.format("Opponents repeated their aim: %d of %d", n31, n32)

			t85[v943] = v944 or "Opponents repeated their aim: from round 2"

			for i = #history, math.max(1, #history - 5), -1 do
				local v946 = history[i]
				local v947 = v946.won == true and "won" or v946.won == false and "lost" or "drew"
				local v948 = v946.predicted == nil and "" or v946.predicted and ", called a win" or ", called a loss"

				t85[#t85 + 1] = string.format("R%s %s: %s%s", tostring(v946.round), v946.balls or "?", v947, v948)
			end
		end

		local session = v907.session

		v927.set(t85, session and string.format("Session: matches %d-%d, rounds %d-%d", session.matches.won, session.matches.lost, session.rounds.won, session.rounds.lost) or "")
	end)
	v905.onCleanup(function()
		table.clear(t82)
	end)

	return {}
end
t1["features/rewards"] = function(p270)
	local v950 = p270("core/env")
	local v951 = p270("shared/life")
	local v952 = p270("core/ui")
	local v953 = p270("core/fusion")
	local Options = v952.Options
	local Config = v950.loadModule("Config")
	local v956 = v952.Tabs.Rewards:AddGroupbox({
		Name = "Auto Claim"
	})

	v956:AddToggle("AutoClaim", {
		Text = "Auto Claim Rewards",
		Default = true
	})
	v952.automation("AutoClaim", true)
	v956:AddToggle("ClaimQuests", {
		Text = "Daily Quests",
		Default = true
	})
	v956:AddToggle("ClaimOnline", {
		Text = "Online Reward Progress",
		Default = true
	})
	v956:AddToggle("ClaimCheckIn", {
		Text = "Daily Check-In",
		Default = true
	})
	v956:AddToggle("ClaimMail", {
		Text = "Mailbox",
		Default = true
	})
	v956:AddToggle("ClaimLevelRewards", {
		Text = "Level Rewards",
		Default = true
	})
	v956:AddToggle("ClaimFreeChests", {
		Text = "Free Chests",
		Default = true
	})
	v956:AddButton({
		Text = "Claim Group Reward",
		Func = function()
			v951.spawn("rewards:group", function()
				local GroupJoinRewardRequest, v958 = v950.invoke("GroupJoinRewardRequest")

				v952.notify("Group reward", GroupJoinRewardRequest and type(v958) == "table" and (v958.ok and "Claimed." or tostring(v958.reason)) or "The game did not answer.", 5)
			end)
		end
	})
	v956:AddToggle("ClaimGroup", {
		Text = "Auto Claim Group Reward",
		Default = true
	})

	local v959 = v952.panel(v956, #Config.dailyQuest.list + 9, "Reward Status")
	local t86 = {}

	local function v961(p271)
		local now = os.clock()

		if v951.alive then
			if not (now - (t86[p271] or -math.huge) < 120) then
				t86[p271] = now

				return true
			end
		end

		return false
	end
	local function v963(p272, p273, p274)
		if not v951.alive then
			return false
		end

		local alive = v951.alive and p272

		if alive then
			alive = type(p273) == "table" and p273.ok == true

			if not alive then
				t86[p274] = os.clock()

				return alive
			end
		else
			t86[p274] = os.clock()
		end

		return alive
	end

	local t87 = {}
	local t88 = {}
	local t89 = {}
	local n33 = 0
	local u969
	local u970 = false

	local function v971(p275, p276, p277)
		if v951.alive then
			if not t88[p275] then
				t88[p275] = true
				t87[#t87 + 1] = p276

				if #t87 > 3 then
					table.remove(t87, 1)
				end

				if v952.on("AutoClaim") and v952.on(p277) then
					v950.elevate()
					v952.notify("Free reward", p276, 5)
				end

				return
			end
		end
	end

	v951.connect(v950.event("LevelRewardResult").OnClientEvent, function(p278)
		if not v951.alive or type(p278) ~= "table" or p278.ok == false then
			return
		end

		for _, v in ipairs(p278) do
			if type(v) == "table" and type(v.level) == "number" then
				local v974 = "level:" .. v.level .. ":" .. tostring(v.rewardId or v.cnId)

				if not t88[v974] then
					n33 += 1
				end

				v971(v974, string.format("Level %d reward claimed", v.level), "ClaimLevelRewards")
			end
		end
	end)

	local function v975(p279, p280)
		if not v951.alive or type(p280) ~= "table" or p280.ok == false then
			return
		end

		local results = type(p280.results) == "table" and p280.results or p280

		if #results == 0 then
			return
		end

		t89[p279] = true
		v971("chest:" .. p279, string.format("%s chest claimed (%d items)", p279, #results), "ClaimFreeChests")
	end

	v951.connect(v950.event("NewbieFreeChestResult").OnClientEvent, function(p281)
		v975("Starter", p281)
	end)
	v951.connect(v950.event("FirstRaceFreeChestResult").OnClientEvent, function(p282)
		v975("First race", p282)
	end)

	local function v977(p283, p284)
		local exp = v950.data("exp")
		local v979 = type(exp) == "table" and tonumber(exp.total)

		if p284("ClaimLevelRewards") then
			if not u970 then
				if v961("level:ready") then
					v950.elevate()

					local LevelRewardReady = v950.event("LevelRewardReady")

					LevelRewardReady:FireServer()
					u970 = true
					u969 = v979
				end
			elseif v979 then
				if (u969 or -1) < v979 and v961("level:ready") then
					v950.elevate()
					v950.event("LevelRewardReady"):FireServer()
					u970 = true
					u969 = v979
				end
			end
		end

		local levelRewards = v950.data("levelRewards") or {}
		local t90 = {}

		for _, v in ipairs({
			"grantedRewards",
			"grantedRandom"
		}) do
			local pairs_ = pairs
			local v986 = type(levelRewards[v]) == "table" and levelRewards[v] or {}

			for k in pairs_(v986) do
				t90[tostring(k)] = true
			end
		end

		local n34 = 0

		for _ in pairs(t90) do
			n34 += 1
		end

		p283[#p283 + 1] = string.format("Level rewards: %d saved milestones, %d received this session", n34, n33)
	end

	local u990 = false

	local function v991(p285, p286)
		local hasClaimedNewbieFreeChestV2 = v950.data("hasClaimedNewbieFreeChestV2")
		local hasClaimedFirstRaceFreeChest = v950.data("hasClaimedFirstRaceFreeChest")
		local v994, v995

		if not p286("ClaimFreeChests") or t89.Starter or hasClaimedNewbieFreeChestV2 == nil or u990 and hasClaimedNewbieFreeChestV2 ~= false or not v961("chest:ready") then
			p285[#p285 + 1] = "Starter chest: " .. ((hasClaimedNewbieFreeChestV2 == true or t89.Starter) and "claimed" or "pending")
			v994 = #p285 + 1
			v995 = (hasClaimedFirstRaceFreeChest == true or t89["First race"]) and "claimed"
		else
			v950.elevate()
			v950.event("NewbieFreeChestReady"):FireServer()
			u990 = true
			p285[#p285 + 1] = "Starter chest: " .. ((hasClaimedNewbieFreeChestV2 == true or t89.Starter) and "claimed" or "pending")
			v994 = #p285 + 1
			v995 = (hasClaimedFirstRaceFreeChest == true or t89["First race"]) and "claimed"
		end

		p285[v994] = "First race chest: " .. (v995 or "awaiting first race")
	end
	local function v996(p287, p288)
		local dailyQuest = v950.data("dailyQuest") or {}
		local progress = dailyQuest.progress or {}
		local claimed = dailyQuest.claimed or {}

		for _, v in ipairs(Config.dailyQuest.list) do
			local v1002 = progress[v.cnId] or 0
			local v1003 = claimed[v.cnId] and "claimed" or string.format("%d/%d", math.min(v1002, v.requireCount), v.requireCount)

			if not claimed[v.cnId] and v.requireCount <= v1002 and p288("ClaimQuests") and v961("quest:" .. v.cnId) then
				local DailyQuestClaim, v1005 = v950.invoke("DailyQuestClaim", v.cnId)

				if v963(DailyQuestClaim, v1005, "quest:" .. v.cnId) then
					v1003 = "claimed now"
					v952.notify("Daily quest", string.format("%s: +%s coins", v.desc, tostring(v1005.rewardCoins or v.rewardCoins)), 5)
				end
			end

			p287[#p287 + 1] = string.format("%s: %s (%d coins)", v.desc, v1003, v.rewardCoins)
		end
	end
	local function v1006(p289)
		if not v952.on("ClaimOnline") then
			return
		end

		local onlineReward = v950.data("onlineReward") or {}
		local onlineSeconds = onlineReward.onlineSeconds or 0
		local claimed = onlineReward.claimed or {}
		local v1010, v1011 = v950.call(v950.loadModule("OnlineRewardConfig").getTiers)

		if not v1010 or type(v1011) ~= "table" or #v1011 == 0 then
			p289[#p289 + 1] = "Online rewards: waiting for reward tiers."

			return
		end

		local v1012
		local n35 = 0

		for _, v in ipairs(v1011) do
			local v1016 = claimed[tostring(v.index)] or claimed[v.index]

			if not v1016 and v.seconds <= onlineSeconds then
				n35 += 1
			end

			if not v1016 and onlineSeconds < v.seconds and (not v1012 or v.seconds < v1012.seconds) then
				v1012 = v
			end
		end

		p289[#p289 + 1] = string.format("Online %d min today: %s", onlineSeconds // 60, n35 > 0 and string.format("%d rewards awaiting the game's auto claim", n35) or v1012 and string.format("next reward at %d min", v1012.minutes) or "every reward claimed")
	end
	local function v1017(p290, p291)
		local client = v950.loadModule("CheckInService").client
		local v1019, v1020 = v950.call(client.getState)

		if not v1019 or type(v1020) ~= "table" then
			return
		end

		local n36 = 0

		for _, v in ipairs(v1020) do
			if v.status == "claimable" and p291("ClaimCheckIn") and v961("checkin:" .. v.dayIndex) then
				local v1024, v1025 = v950.call(client.claim, v.dayIndex)

				if v963(v1024, v1025, "checkin:" .. v.dayIndex) then
					v.status = "claimed"
					v952.notify("Check-in", string.format("Claimed day %d", v.dayIndex), 5)
				end
			end

			if v.status == "claimed" then
				n36 += 1
			end
		end

		p290[#p290 + 1] = string.format("Check-in: %d/%d days claimed", n36, #v1020)
	end
	local function v1026(p292, p293)
		local mailbox = v950.data("mailbox")

		mailbox = mailbox or {}

		local n37 = 0
		local mails = type(mailbox.mails) == "table" and mailbox.mails or {}

		for k, mail in pairs(mails) do
			if type(mail) == "table" then
				if (mail.claimedAt or 0) <= 0 then
					if p293("ClaimMail") and v961("mail:" .. k) then
						local Claim, v1033 = v950.invoke("MailService/Claim", k)

						if v963(Claim, v1033, "mail:" .. k) then
							v952.notify("Mail", "Claimed a mail reward", 5)
						else
							n37 += 1
						end
					else
						n37 += 1
					end
				end
			end
		end

		p292[#p292 + 1] = n37 > 0 and string.format("Mail: %d unclaimed", n37) or "Mail: nothing to claim"
	end

	local u1034 = false

	v951.loop("rewards:group", 30, function()
		if not u1034 then
			if v952.on("AutoClaim") and v952.on("ClaimGroup") and v961("group:auto") then
				local GroupJoinRewardRequest, v1036 = v950.invoke("GroupJoinRewardRequest")

				if not v951.alive then
					return
				end

				if GroupJoinRewardRequest and type(v1036) == "table" then
					local v1037 = string.lower(tostring(v1036.reason or ""))

					if v1036.ok then
						u1034 = true
						v952.notify("Group reward", "Claimed.", 5)
					elseif v1037:find("claim") or v1037:find("already") then
						u1034 = true
					end
				end

				return
			end
		end
	end)
	v951.loop("rewards:claim", 15, function()
		local t91 = {}

		local function v1039(p294)
			return v951.alive and v952.on("AutoClaim") and v952.on(p294)
		end

		for _, v in ipairs({
			v996,
			v1006,
			v1017,
			v1026,
			v977,
			v991
		}) do
			v(t91, v1039)

			if v951.alive then
				continue
			end

			return
		end

		for _, v in ipairs(t87) do
			t91[#t91 + 1] = v
		end

		v959.set(t91, v952.on("AutoClaim") and "Claiming automatically." or "Auto claim is off.")
	end)

	local v1044 = v952.Tabs.Shop:AddGroupbox({
		Name = "Ball Fusion"
	})

	v1044:AddToggle("AutoFuseDuplicates", {
		Text = "Auto Fuse Duplicates",
		Default = false
	})
	v952.automation("AutoFuseDuplicates", true)
	v1044:AddDropdown("FuseMode", {
		Text = "Fuse Into",
		Values = {
			"Higher rarity",
			"Shiny",
			"Rainbow"
		},
		Default = "Higher rarity"
	})

	local t92 = {}
	local t93 = {}
	local t94 = {}

	for _, v in ipairs(Config.rating.list) do
		if type(v.lvl) == "number" then
			t94[#t94 + 1] = v
		end
	end

	table.sort(t94, function(p295, p296)
		return p295.lvl < p296.lvl
	end)

	for i = 1, #t94 do
		local v1051 = t94[i]
		local v1052 = tostring(v1051.displayName or v1051.name or i == 1 and "Common" or "Uncommon") .. " (" .. v1051.lvl .. ")"
		local v1053 = #t92 + 1
		local lvl = v1051.lvl

		t92[v1053] = v1052
		t93[v1052] = lvl
	end

	if #t92 == 0 then
		t92 = {
			"Common",
			"Uncommon"
		}
		t93 = {
			Common = 1,
			Uncommon = 2
		}
	end

	v1044:AddDropdown("FuseMaxRarity", {
		Text = "Max Material Rarity",
		Values = t92,
		Default = t92[math.min(2, #t92)]
	})

	local v1055 = v1044:AddLabel("Fusion is off.", true, "Fusion Status")
	local t95 = {}
	local n38 = 0

	v951.loop("rewards:fusion", 1.5, function()
		if not v952.on("AutoFuseDuplicates") then
			v1055:SetText("Fusion is off.")

			return
		end

		local items = v950.data("items")

		if type(items) ~= "table" then
			v1055:SetText("Waiting for inventory.")

			return
		end

		local Value = Options.FuseMode.Value
		local v1060 = v953.requiredCount(Value)

		if not v1060 then
			v1055:SetText("Choose a fusion goal.")

			return
		end

		local function v1061(p297)
			return "fusion:" .. Value .. ":" .. p297
		end

		for k, v in pairs(t95) do
			if items[k] == nil or v <= os.clock() then
				t95[k] = nil
			end
		end

		local v1064, v1065 = v953.nextBatch(items, v950.data("equipment"), t93[Options.FuseMaxRarity.Value] or -math.huge, t95, function(p298)
			return os.clock() - (t86[v1061(p298)] or -math.huge) >= 120
		end, Value)

		if not v1064 then
			v1055:SetText(string.format("%d batches fused. %s needs %d matching copies plus one kept.", n38, Value, v1060))

			return
		end

		if not v952.on("AutoFuseDuplicates") or not v961(v1061(v1065)) then
			return
		end

		for _, v in ipairs(v1064) do
			t95[v] = os.clock() + 120
		end

		v950.elevate()
		v1055:SetText("Fusing " .. v950.ballName(v1065) .. "...")

		local FusionRequest, v1069

		if Value == "Higher rarity" then
			FusionRequest, v1069 = v950.invoke("FusionRequest", v1064)
		else
			FusionRequest, v1069 = v950.invoke("BallUpgradeRequest", v1064[1], table.move(v1064, 2, #v1064, 1, {}))
		end

		if not v951.alive then
			return
		end

		if FusionRequest and type(v1069) == "table" and v1069.ok == true then
			for _, v in ipairs(v1064) do
				t95[v] = math.huge
			end

			t86[v1061(v1065)] = nil
			n38 += 1
			v950.elevate()

			local v1072 = Value == "Higher rarity" and v950.ballName(v1069.cnId) or Value .. " " .. v950.ballName(v1065)

			v1055:SetText("Fused " .. v950.ballName(v1065) .. " into " .. v1072)
			v952.notify("Fusion", "Fused " .. v950.ballName(v1065) .. " into " .. v1072, 4)
		else
			v950.elevate()

			if not FusionRequest then
				for _, v in ipairs(v1064) do
					t95[v] = math.huge
				end
			end

			v1055:SetText("Fusion not confirmed: " .. tostring(type(v1069) == "table" and v1069.reason or v1069 or "no response"))
		end
	end)

	local v1075 = v952.Tabs.Shop:AddGroupbox({
		Name = "Crate Shop"
	})
	local t96 = {}
	local t97 = {}

	for _, v in ipairs(Config.crate.list) do
		if v.isForSale and type(v.coinsPrice) == "number" and v.coinsPrice > 0 then
			local v1080 = string.format("%s x%d (%d coins)", v.name, v.drawCount or 1, v.coinsPrice)

			t96[v1080] = v
			t97[#t97 + 1] = v1080
		end
	end

	v1075:AddDropdown("CrateChoice", {
		Text = "Crate",
		Values = t97,
		Default = t97[1]
	})
	v1075:AddSlider("CrateReserve", {
		Text = "Coins To Keep",
		Default = 0,
		Min = 0,
		Max = 20000,
		Rounding = 0
	})
	v1075:AddToggle("AutoBuyCrate", {
		Text = "Auto Buy Crates",
		Default = false
	})
	v952.automation("AutoBuyCrate", true)

	local v1081 = v1075:AddLabel("Nothing bought yet.", true, "Last Crate")

	local function v1082(p299)
		if type(p299) ~= "table" then
			return "?"
		end

		local itemId = p299.itemId or p299.targetId or p299.cnId
		local v1084 = itemId and Config.ball.byCnId[itemId]
		local displayName = v1084 and v1084.displayName

		if not displayName then
			displayName = tostring(itemId or p299.itemType or "?")
		end

		return displayName
	end
	local function v1086()
		local v1087 = t96[Options.CrateChoice.Value]

		if not v1087 then
			return false, "no crate chosen"
		end

		local GachaRoll, v1089 = v950.invoke("GachaRoll", v1087.cnId, "coins")

		if not GachaRoll or type(v1089) ~= "table" then
			return false, not GachaRoll and tostring(v1089) or "the game did not answer"
		end

		if not v1089.ok then
			return false, tostring(v1089.reason or "refused")
		end

		local t98 = {}
		local results = type(v1089.results) == "table" and v1089.results or { v1089 }

		for _, result in ipairs(results) do
			t98[#t98 + 1] = v1082(result)
		end

		return true, table.concat(t98, ", ")
	end
	local function v1094(p300, p301)
		if not v951.alive then
			return
		end

		v950.elevate()
		v1081:SetText(p300 and "Last crate: " .. p301 or "Could not buy: " .. p301)

		if p300 then
			v952.notify("Crate", "Got: " .. p301, 4)
		end
	end

	v1075:AddButton({
		Text = "Buy One Crate",
		Func = function()
			v951.spawn("rewards:buy-once", function()
				v1094(v1086())
			end)
		end
	})
	v951.loop("rewards:crates", 3, function()
		if not v952.on("AutoBuyCrate") then
			return
		end

		local v1095 = t96[Options.CrateChoice.Value]
		local coins = v950.data("coins") or 0

		if v1095 and v1095.coinsPrice + Options.CrateReserve.Value <= coins and v961("crate:" .. v1095.cnId) then
			local v1097, v1098 = v1086()

			if not v951.alive then
				return
			end

			if v1097 then
				t86["crate:" .. v1095.cnId] = nil
			end

			v1094(v1097, v1098)
		end
	end)
	v951.onCleanup(function()
		table.clear(t86)
		table.clear(t95)
		table.clear(t87)
		table.clear(t88)
		table.clear(t89)
	end)

	return {}
end
t1["features/codes"] = function(p302)
	local v1099 = p302("core/env")
	local v1100 = p302("shared/life")
	local v1101 = p302("core/ui")
	local t99 = {
		SUCCESS = "redeemed now",
		CLAIMED = "already redeemed",
		EXPIRED = "expired",
		INVALID = "not valid",
		INVALID_CODE = "not valid"
	}
	local v1103 = v1101.Tabs.Rewards:AddGroupbox({
		Name = "Codes"
	})

	v1103:AddToggle("RedeemOnLoad", {
		Text = "Auto Redeem Codes On Load",
		Default = true
	})

	local v1104 = v1103:AddLabel("Waiting...", true, "Code Results")
	local u1105 = false

	local function v1106()
		local t100 = {}

		for _, v in ipairs(v1099.loadModule("Config").codes.list) do
			if v.grantOnly then
				continue
			end

			if not v1100.alive then
				return
			end

			local RedeemCodeRedeem, v1111 = v1099.invoke("RedeemCodeRedeem", v.code)

			if not v1100.alive then
				return
			end

			t100[#t100 + 1] = string.format("%s: %s", v.code, RedeemCodeRedeem and (t99[v1111] or tostring(v1111)) or "the game did not answer")
			v1104:SetText(table.concat(t100, "\n"))

			if v1111 == "SUCCESS" then
				v1101.notify("Codes", "Redeemed " .. v.code, 5)
			end

			if v1100.wait(2.5) then
				continue
			end

			return
		end

		v1104:SetText(#t100 > 0 and table.concat(t100, "\n") or "No codes right now.")
	end
	local function v1112()
		if not u1105 then
			if v1100.alive then
				u1105 = true
				v1104:SetText("Redeeming...")
				v1100.spawn("codes:run", function()
					v1100.call("codes:redeem", v1106)
					u1105 = false
				end)

				return
			end
		end
	end

	v1103:AddButton({
		Text = "Redeem All Codes",
		Func = v1112
	})

	return {
		afterLoad = function()
			if v1101.on("RedeemOnLoad") then
				v1112()
			else
				v1104:SetText("Press Redeem All Codes to try every code.")
			end
		end
	}
end
t1["features/webhooks"] = function(p303)
	local v1113 = p303("core/env")
	local v1114 = p303("shared/life")
	local v1115 = p303("core/ui")
	local v1116 = p303("core/match")
	local v1117 = p303("core/limits")
	local v1118 = p303("shared/webhook")
	local Webhook = v1115.Tabs.Webhook

	v1118.build(Webhook, {
		game = "Ball VS Ball"
	})

	local v1120 = Webhook:AddGroupbox({
		Name = "Alerts"
	})

	v1120:AddToggle("HookMatches", {
		Text = "Match Results",
		Default = true
	})
	v1120:AddToggle("HookRewards", {
		Text = "Reward Claims",
		Default = true
	})
	v1120:AddToggle("HookShop", {
		Text = "Crate Pulls & Fusions",
		Default = true
	})
	v1120:AddToggle("HookCap", {
		Text = "Coin Cap Reached",
		Default = true
	})
	v1120:AddToggle("HookSummary", {
		Text = "Session Summary",
		Default = false
	})
	v1120:AddSlider("HookSummaryEvery", {
		Text = "Summary Every (min)",
		Default = 30,
		Min = 5,
		Max = 180,
		Rounding = 0
	})

	local t101 = {
		["Daily quest"] = true,
		["Check-in"] = true,
		Mail = true,
		["Free reward"] = true,
		Codes = true,
		["Group reward"] = true
	}
	local t102 = {
		Crate = true,
		Fusion = true
	}

	local function v1123()
		local t103 = {}

		pcall(function()
			local v1125 = #t103 + 1
			local t104 = {}
			local s11 = "Coins"
			local coins = v1113.data("coins") or "?"

			do
				local values = table.pack(s11, tostring(coins))

				table.move(values, 1, values.n, 1, t104)
			end

			t103[v1125] = t104

			local v1130 = #t103 + 1
			local t105 = {}
			local s12 = "Diamonds"
			local diamonds = v1113.data("diamonds") or "?"

			do
				local values = table.pack(s12, tostring(diamonds))

				table.move(values, 1, values.n, 1, t105)
			end

			t103[v1130] = t105

			local v1135 = #t103 + 1
			local t106 = {}
			local s13 = "Win Streak"
			local winStreak = v1113.data("winStreak") or 0

			do
				local values = table.pack(s13, tostring(winStreak))

				table.move(values, 1, values.n, 1, t106)
			end

			t103[v1135] = t106
		end)
		pcall(function()
			local v1140 = v1117.coins()

			if v1140.dayMax then
				local v1141 = #t103 + 1
				local t107 = {}
				local s14 = "Duel Coins Today"
				local format = string.format
				local s15 = "%d / %d"
				local day = v1140.day or 0

				do
					local values = table.pack(s14, format(s15, day, v1140.dayMax))

					table.move(values, 1, values.n, 1, t107)
				end

				t103[v1141] = t107
			end
		end)

		return t103
	end
	local function v1148()
		local session = v1116.session

		if session then
			return string.format("Matches %d-%d | Rounds %d-%d | +%d coins", session.matches.won, session.matches.lost, session.rounds.won, session.rounds.lost, session.coins)
		end

		return "-"
	end

	table.insert(v1115.hooks, function(p304, p305)
		if not v1118.ready() then
			return
		end

		if t101[p304] and v1115.on("HookRewards") then
			v1118.send({
				title = p304,
				description = p305,
				color = 16103485
			})
		elseif t102[p304] and v1115.on("HookShop") then
			v1118.send({
				title = p304,
				description = p305,
				color = 8141549
			})
		elseif p304 == "Auto duel" and v1115.on("HookCap") then
			v1118.send({
				title = "Coin Cap Reached",
				description = p305,
				color = 16103485,
				fields = v1123(),
				ping = true
			})
		end
	end)
	v1116.onRound(function(p306, p307)
		if p306.matchFinished then
			if v1115.on("HookMatches") and v1118.ready() then
				local t108 = { {
					"Session",
					v1148(),
					false
				} }

				for _, v in ipairs(v1123()) do
					t108[#t108 + 1] = v
				end

				v1118.send({
					title = p307 and "Match Won" or "Match Lost",
					description = string.format("Round %s finished the match.", tostring(p306.round)),
					color = p307 and 2278750 or 15680580,
					fields = t108
				})

				return
			end
		end
	end)

	local now = os.clock()

	v1114.loop("webhooks:summary", 15, function()
		if not v1115.on("HookSummary") then
			now = os.clock()

			return
		end

		if os.clock() - now < (v1115.Options.HookSummaryEvery.Value or 30) * 60 then
			return
		end

		now = os.clock()

		if not v1118.ready() then
			return
		end

		local t110 = {
			"Session",
			v1148(),
			false
		}
		local t111 = {
			"Doing",
			tostring(v1116.status or "Idle"),
			false
		}
		local t109 = {
			t110,
			t111
		}

		for _, v in ipairs(v1123()) do
			t109[#t109 + 1] = v
		end

		v1118.send({
			title = "Session Summary",
			color = 8141549,
			fields = t109
		})
	end)

	return {}
end
t1["features/misc"] = function(p308)
	local v1161 = p308("core/env")
	local v1162 = p308("shared/life")
	local v1163 = p308("core/ui")
	local v1164 = p308("shared/performance")
	local Misc = v1163.Tabs.Misc
	local v1166 = Misc:AddGroupbox({
		Name = "Safety"
	})

	v1166:AddToggle("AntiAfk", {
		Text = "Anti AFK",
		Default = true
	})
	v1166:AddToggle("AutoRejoin", {
		Text = "Auto Rejoin On Kick",
		Default = false
	})
	v1166:AddButton({
		Text = "Stop All Automation",
		Func = function()
			v1163.stopAll()
			v1163.notify("NEOX HUB", "Every automation is switched off.", 3, true)
		end
	})

	local _, v1168 = v1162.connect(v1161.LocalPlayer.Idled, function()
		if v1163.on("AntiAfk") then
			pcall(function()
				v1161.VirtualUser:CaptureController()
				v1161.VirtualUser:ClickButton2(Vector2.zero)
			end)
		end
	end, "misc:idle")
	local t112 = {}

	local function v1170(p309)
		if p309 and type(getconnections) == "function" then
			local ok, result = pcall(getconnections, v1161.LocalPlayer.Idled)
			local ipairs_ = ipairs
			local v1174 = ok and type(result) == "table" and result or {}

			for _, v in ipairs_(v1174) do
				local ok2, result2 = pcall(function()
					local v1179 = type(v.Function) == "function"

					return v1179 and v.Function ~= v1168 and v.Enabled == true and type(v.Disable) == "function"
				end)

				if ok2 and result2 and pcall(v.Disable, v) then
					t112[#t112 + 1] = v
				end
			end
		elseif not p309 then
			for _, v in ipairs(t112) do
				pcall(function()
					v:Enable()
				end)
			end

			table.clear(t112)
		end
	end

	v1163.Toggles.AntiAfk:OnChanged(function(p310)
		v1170(false)
		v1170(p310)
	end)
	v1170(v1163.on("AntiAfk"))
	v1162.onCleanup(function()
		v1170(false)
	end)

	local u1182 = false
	local GuiService = game:GetService("GuiService")

	v1162.connect(GuiService.ErrorMessageChanged, function()
		local ok, result = pcall(GuiService.GetErrorMessage, GuiService)

		if not ok or type(result) ~= "string" or not result:match("%S") or u1182 or not v1163.on("AutoRejoin") then
			return
		end

		u1182 = true
		v1162.spawn("misc:rejoin", function()
			for i = 1, 5 do
				if not v1162.wait(i == 1 and 3 or 10) or not v1163.on("AutoRejoin") then
					break
				end

				local ok2 = pcall(function()
					v1161.TeleportService:Teleport(game.PlaceId, v1161.LocalPlayer)
				end)

				v1161.elevate()

				if not ok2 then
					break
				end
			end

			u1182 = false
		end)
	end, "misc:kick")
	v1164.build(Misc)

	local v1188 = Misc:AddGroupbox({
		Name = "Server"
	})

	v1188:AddButton({
		Text = "Rejoin Server",
		Func = function()
			pcall(function()
				if #v1161.Players:GetPlayers() <= 1 then
					v1161.TeleportService:Teleport(game.PlaceId, v1161.LocalPlayer)
				else
					v1161.TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, v1161.LocalPlayer)
				end
			end)
		end
	})
	v1188:AddButton({
		Text = "Server Hop",
		Func = function()
			v1163.notify("Server Hop", "Looking for another server...", 3, true)

			local ok, result = pcall(function()
				return game:HttpGet("https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?sortOrder=Desc&limit=100&excludeFullGames=true")
			end)

			v1161.elevate()

			local t113 = {}

			if ok and type(result) == "string" then
				local ok2, result2 = pcall(function()
					return v1161.HttpService:JSONDecode(result)
				end)

				if ok2 and type(result2) == "table" and type(result2.data) == "table" then
					for _, v in ipairs(result2.data) do
						if type(v) == "table" and v.id ~= game.JobId and tonumber(v.playing) and tonumber(v.maxPlayers) and v.playing < v.maxPlayers then
							t113[#t113 + 1] = v.id
						end
					end
				end
			end

			local ok2

			if #t113 > 0 then
				local v1197 = t113[math.random(1, #t113)]

				ok2 = pcall(function()
					v1161.TeleportService:TeleportToPlaceInstance(game.PlaceId, v1197, v1161.LocalPlayer)
				end)
			else
				ok2 = pcall(function()
					v1161.TeleportService:Teleport(game.PlaceId, v1161.LocalPlayer)
				end)
			end

			v1161.elevate()

			if not ok2 then
				v1163.notify("Server Hop", "Teleport failed. Try again in a moment.", 5, true)
			end
		end
	})
	v1188:AddButton({
		Text = "Copy Job ID",
		Func = function()
			if v1161.setClipboard and pcall(v1161.setClipboard, tostring(game.JobId)) then
				v1163.notify("Copied", "Job ID copied.", 3, true)
			else
				v1163.notify("Job ID", tostring(game.JobId), 10, true)
			end
		end
	})

	return {}
end
t1["features/config"] = function(p311)
	local v1198 = p311("core/env")
	local v1199 = p311("shared/life")
	local v1200 = p311("core/ui")
	local files = v1198.files
	local tab = v1200.Tabs.Config.tab
	local t114 = {
		DIR = "NEOX HUB/Ball VS Ball",
		current = nil,
		savedAt = nil,
		savedText = nil,
		selected = nil,
		typed = "",
		importText = "",
		autoSave = false,
		resetArmed = 0,
		building = true
	}

	t114.PROFILES = t114.DIR .. "/profiles"
	t114.AUTOLOAD = t114.DIR .. "/autoload.txt"
	t114.canFiles = files.writefile ~= nil and files.readfile ~= nil and files.isfile ~= nil

	local function v1204(p312, p313)
		v1200.notify(p312, p313, 3, true)
	end

	t114.ensureFolders = function()
		if not files.makefolder then
			return false
		end

		for _, v in ipairs({
			"NEOX HUB",
			t114.DIR,
			t114.PROFILES
		}) do
			pcall(function()
				if not files.isfolder or not files.isfolder(v) then
					files.makefolder(v)
				end
			end)
		end

		return true
	end
	t114.clean = function(p314)
		return (string.gsub(string.gsub(string.gsub(tostring(p314 or ""), "[^%w%-_ ]", ""), "^%s+", ""), "%s+$", ""))
	end
	t114.path = function(p315)
		return t114.PROFILES .. "/" .. p315 .. ".json"
	end
	t114.list = function()
		local t115 = {}

		if not files.listfiles then
			return t115
		end

		local ok, result = pcall(files.listfiles, t114.PROFILES)

		if ok then
			if type(result) == "table" then
				for _, v in ipairs(result) do
					local v1212 = string.match(tostring(v), "([^/\\]+)%.json$")

					if v1212 then
						table.insert(t115, v1212)
					end
				end

				table.sort(t115)

				return t115
			end
		end

		return t115
	end

	local function v1213(p316)
		local obj = p316.obj

		if p316.kind == "Dropdown" then
			if obj.Multi then
				return v1200.toList(obj.Value)
			end
		end

		local Value = obj.Value
		local kind = type(Value)

		if kind ~= "boolean" then
			if kind ~= "number" and kind ~= "string" then
				return nil
			end
		end

		return Value
	end

	t114.payload = function()
		local t116 = {}

		for _, v in ipairs(v1200.Registry) do
			local v1220 = v1213(v)

			if v1220 ~= nil then
				t116[v.key] = {
					kind = v.kind,
					value = v1220
				}
			end
		end

		return t116
	end

	local t117 = {
		Input = 1,
		Dropdown = 2,
		Slider = 3,
		Toggle = 4
	}

	t114.apply = function(p317)
		if type(p317) ~= "table" then
			return 0
		end

		local t118 = {}

		for _, v in ipairs(v1200.Registry) do
			t118[v.key] = v
		end

		local t119 = {}

		for k, v in pairs(p317) do
			local v1228 = t118[k]

			if v1228 and type(v) == "table" and v.value ~= nil then
				table.insert(t119, {
					entry = v1228,
					value = v.value
				})
			end
		end

		table.sort(t119, function(p318, p319)
			local v1229 = t117[p318.entry.kind] or 5
			local v1230 = t117[p319.entry.kind] or 5

			if v1229 == v1230 then
				return p318.entry.key < p319.entry.key
			end

			return v1229 < v1230
		end)

		local n39 = 0

		for _, v in ipairs(t119) do
			if not v1199.alive then
				break
			end

			if pcall(function()
				v.entry.obj:SetValue(v.value)
			end) then
				n39 += 1
			end
		end

		v1198.elevate()

		return n39
	end
	t114.encode = function(p320)
		local ok, result = pcall(function()
			return v1198.HttpService:JSONEncode(p320)
		end)
		local v1236 = ok and result or nil

		return v1236
	end
	t114.decode = function(p321)
		local ok, result = pcall(function()
			return v1198.HttpService:JSONDecode(p321)
		end)
		local v1239 = ok and result or nil

		return v1239
	end
	t114.ago = function(p322)
		if not p322 then
			return "never"
		end

		local v1240 = math.max(0, math.floor(os.clock() - p322))

		if v1240 < 60 then
			return v1240 .. "s ago"
		end

		if v1240 < 3600 then
			return math.floor(v1240 / 60) .. "m ago"
		end

		return math.floor(v1240 / 3600) .. "h ago"
	end
	t114.autoName = function()
		if not t114.canFiles then
			return nil
		end

		local ok, result = pcall(files.isfile, t114.AUTOLOAD)

		if not ok or not result then
			return nil
		end

		local ok2, result2 = pcall(files.readfile, t114.AUTOLOAD)
		local v1245 = ok2 and t114.clean(result2) or ""

		return v1245 ~= "" and v1245 or nil
	end
	t114.status = function()
		if not t114.statusRef then
			return
		end

		local v1247 = "Current: " .. (t114.current or "none loaded")
		local v1248 = "Last saved: " .. t114.ago(t114.savedAt)
		local autoLoad = t114.autoName() or "off"
		local t120 = {
			v1247,
			v1248,
			"Auto load: " .. autoLoad
		}

		if not t114.canFiles then
			t120 = {
				"Your executor cannot save files.",
				"Use Export / Import with the clipboard instead."
			}
		end

		v1198.elevate()
		pcall(function()
			t114.statusRef:SetDesc(table.concat(t120, "\n"))
		end)
	end
	t114.refresh = function(p323)
		if not t114.drop then
			return
		end

		local v1250 = t114.list()

		v1198.elevate()
		pcall(function()
			t114.drop:Refresh(v1250)
		end)

		if p323 and table.find(v1250, p323) then
			t114.selected = p323
			pcall(function()
				t114.drop:Select(p323)
			end)
		end
	end
	t114.save = function(p324, p325)
		local v1251 = t114.clean(p324)

		if v1251 == "" then
			v1204("Config", "Type a config name first.")

			return false
		end

		local v1252 = t114.encode(t114.payload())

		if not t114.canFiles or not v1252 or not t114.ensureFolders() or not pcall(files.writefile, t114.path(v1251), v1252) then
			v1204("Save Failed", t114.canFiles and "Could not write the config file." or "Your executor does not support saving files.")

			return false
		end

		t114.current = v1251
		t114.savedAt = os.clock()
		t114.savedText = v1252

		if not p325 then
			v1204("Config Saved", "Saved as \"" .. v1251 .. "\".")
		end

		t114.refresh(v1251)
		t114.status()

		return true
	end
	t114.load = function(p326, p327)
		local v1253 = t114.clean(p326)
		local ok, result = pcall(files.readfile, t114.path(v1253))
		local v1256 = ok and t114.decode(result) or nil

		if type(v1256) ~= "table" then
			if not p327 then
				v1204("Load Failed", "Could not read \"" .. v1253 .. "\".")
			end

			return false
		end

		local v1257 = t114.apply(v1256)

		t114.current = v1253
		t114.savedText = t114.encode(t114.payload())

		if not p327 then
			v1204("Config Loaded", "\"" .. v1253 .. "\": applied " .. v1257 .. " settings.")
		end

		t114.status()

		return true, v1257
	end

	local function v1258()
		if t114.selected then
			return true
		end

		v1204("Config", "Pick a config in Select Config first.")

		return false
	end

	v1198.elevate()
	tab:Section({
		Title = "Status"
	})
	t114.statusRef = tab:Paragraph({
		Title = "Config",
		Desc = ""
	})
	tab:Section({
		Title = "My Configs"
	})
	t114.drop = tab:Dropdown({
		Title = "Select Config",
		Values = t114.list(),
		Value = nil,
		Callback = function(p328)
			local v1259 = type(p328) == "table" and p328[1] or p328

			t114.selected = v1259 and t114.clean(v1259) or nil
		end
	})

	local function v1260(p329)
		t114.typed = tostring(p329 or "")
	end

	tab:Input({
		Title = "Config Name",
		Value = "",
		Placeholder = "e.g. AFK Farm",
		Callback = v1260
	})
	tab:Button({
		Title = "Save As New / Update",
		Callback = function()
			local selected = t114.clean(t114.typed)

			if selected == "" then
				selected = t114.selected or ""
			end

			t114.save(selected)
		end
	})
	tab:Button({
		Title = "Load Selected",
		Callback = function()
			if v1258() then
				t114.load(t114.selected)
			end
		end
	})
	tab:Button({
		Title = "Overwrite Selected",
		Callback = function()
			if v1258() then
				t114.save(t114.selected)
			end
		end
	})
	tab:Button({
		Title = "Rename Selected",
		Callback = function()
			if not v1258() then
				return
			end

			local selected = t114.selected
			local v1263 = t114.clean(t114.typed)

			if v1263 == "" or v1263 == selected then
				v1204("Config", "Type the new name in Config Name first.")

				return
			end

			local ok, result = pcall(files.readfile, t114.path(selected))

			if not ok or not (type(result) == "string" and pcall(files.writefile, t114.path(v1263), result)) then
				v1204("Rename Failed", "Could not rename that config.")

				return
			end

			local status

			if files.delfile then
				pcall(files.delfile, t114.path(selected))

				if t114.autoName() == selected then
					pcall(files.writefile, t114.AUTOLOAD, v1263)
				end

				if t114.current == selected then
					t114.current = v1263
				end

				v1204("Config", "Renamed to \"" .. v1263 .. "\".")
				t114.refresh(v1263)
				status = t114.status
			else
				if t114.autoName() == selected then
					pcall(files.writefile, t114.AUTOLOAD, v1263)
				end

				if t114.current == selected then
					t114.current = v1263
				end

				v1204("Config", "Renamed to \"" .. v1263 .. "\".")
				t114.refresh(v1263)
				status = t114.status
			end

			status()
		end
	})
	tab:Button({
		Title = "Delete Selected",
		Callback = function()
			if not v1258() then
				return
			end

			local selected = t114.selected
			local ok, result = pcall(files.isfile, t114.path(selected))

			if not t114.canFiles or not files.delfile or not ok or not result then
				v1204("Delete Failed", "Could not delete that config.")

				return
			end

			pcall(files.delfile, t114.path(selected))

			if t114.autoName() == selected then
				pcall(files.delfile, t114.AUTOLOAD)
			end

			if t114.current == selected then
				t114.current = nil
			end

			v1204("Config", "Deleted \"" .. selected .. "\".")
			t114.selected = nil
			t114.refresh()
			t114.status()
		end
	})
	tab:Section({
		Title = "Automatic"
	})
	tab:Toggle({
		Title = "Auto Load Selected Config On Start",
		Value = t114.autoName() ~= nil,
		Callback = function(p330)
			if t114.building then
				return
			end

			if p330 then
				if not (not t114.autoName() or t114.selected or t114.current) then
					return
				end
			end

			if p330 then
				local selected = t114.selected or t114.current

				if not selected then
					v1204("Config", "Pick or save a config first, then turn this on.")

					return
				end

				t114.ensureFolders()
				pcall(files.writefile, t114.AUTOLOAD, selected)
				v1204("Config", "\"" .. selected .. "\" will load when the script starts.")
			elseif t114.canFiles and files.delfile then
				pcall(files.delfile, t114.AUTOLOAD)
			end

			t114.status()
		end
	})
	tab:Toggle({
		Title = "Auto Save Current Config",
		Value = false,
		Callback = function(p331)
			if t114.building then
				return
			end

			t114.autoSave = p331 == true

			if t114.autoSave and not t114.current then
				v1204("Config", "Load or save a config first; auto save keeps that one up to date.")
			end
		end
	})
	tab:Section({
		Title = "Clipboard"
	})
	tab:Button({
		Title = "Export Settings To Clipboard",
		Callback = function()
			local v1271 = t114.encode(t114.payload())

			if not v1271 or not v1198.setClipboard or not pcall(v1198.setClipboard, v1271) then
				v1204("Export Failed", "Your executor does not support the clipboard.")

				return
			end

			v1204("Exported", "Settings copied to clipboard.")
		end
	})
	tab:Input({
		Title = "Paste Settings",
		Value = "",
		Placeholder = "Paste exported settings here",
		Callback = function(p332)
			t114.importText = tostring(p332 or "")
		end
	})
	tab:Button({
		Title = "Import Pasted Settings",
		Callback = function()
			local v1272 = string.match(tostring(t114.importText or ""), "^%s*(.-)%s*$")

			if v1272 == "" then
				v1204("Import Failed", "Paste exported settings into the box first.")

				return
			end

			local v1273 = t114.decode(v1272)

			if type(v1273) ~= "table" then
				v1204("Import Failed", "That is not valid exported settings.")

				return
			end

			local v1274 = t114.apply(v1273)

			if v1274 == 0 then
				v1204("Import Failed", "Nothing in there matched this script.")

				return
			end

			v1204("Imported", "Applied " .. v1274 .. " settings. Save them as a config to keep them.")
		end
	})
	tab:Section({
		Title = "Reset"
	})
	tab:Button({
		Title = "Reset All Settings To Default",
		Callback = function()
			if os.clock() - t114.resetArmed > 4 then
				t114.resetArmed = os.clock()
				v1204("Reset", "Tap again within 4 seconds to reset every setting to default.")

				return
			end

			t114.resetArmed = 0

			local t121 = {}

			for _, v in ipairs(v1200.Registry) do
				if v.default ~= nil then
					t121[v.key] = {
						kind = v.kind,
						value = v.default
					}
				end
			end

			local v1278 = t114.apply(t121)

			t114.current = nil
			t114.status()
			v1204("Reset", "Reset " .. v1278 .. " settings to default.")
		end
	})
	t114.building = false
	t114.status()
	v1199.loop("config:autosave", 60, function()
		if t114.autoSave and t114.current and t114.canFiles then
			local v1279 = t114.encode(t114.payload())

			if v1279 and v1279 ~= t114.savedText then
				t114.save(t114.current, true)
			end
		end

		t114.status()
	end)

	return {
		finish = function()
			local v1280 = t114.autoName()

			if not v1280 then
				return
			end

			local v1281, v1282 = t114.load(v1280, true)

			if v1281 then
				t114.refresh(v1280)
				v1204("Config Auto-Loaded", "\"" .. v1280 .. "\": applied " .. tostring(v1282) .. " settings.")
			end
		end
	}
end
t1["features/settings"] = function(p333)
	local v1283 = p333("core/env")
	local v1284 = p333("core/ui")
	local WindUI = v1284.WindUI
	local Window = v1284.Window
	local Settings = v1284.Tabs.Settings
	local v1288 = Settings:AddGroupbox({
		Name = "Appearance"
	})
	local t122 = {}

	pcall(function()
		local t123 = {}

		for k, v in pairs(WindUI:GetThemes()) do
			local Name = type(k) == "string" and k or type(v) == "string" and v or type(v) == "table" and v.Name or nil

			if type(Name) == "string" and not t123[Name] then
				t123[Name] = true
				table.insert(t122, Name)
			end
		end
	end)
	table.sort(t122)

	if not table.find(t122, "NEOX") then
		table.insert(t122, 1, "NEOX")
	end

	v1288:AddDropdown("Theme", {
		Text = "Theme",
		Values = t122,
		Default = "NEOX",
		Callback = function(p334)
			v1283.elevate()
			pcall(function()
				WindUI:SetTheme(p334)
			end)
		end
	})
	v1288:AddToggle("SeeThrough", {
		Text = "See-Through Window",
		Default = false,
		Callback = function(p335)
			v1283.elevate()
			pcall(function()
				Window:ToggleTransparency(p335)
			end)
		end
	})
	v1288:AddSlider("MenuScale", {
		Text = "Menu Size",
		Default = 1,
		Min = 0.7,
		Max = 1.3,
		Rounding = 2,
		Callback = function(p336)
			v1283.elevate()
			pcall(function()
				Window:SetUIScale(p336)
			end)
		end
	})

	local v1294 = Settings:AddGroupbox({
		Name = "Menu"
	})

	v1294:AddDropdown("MenuKey", {
		Text = "Menu Key",
		Values = {
			"Q",
			"E",
			"R",
			"T",
			"F",
			"G",
			"H",
			"Z",
			"X",
			"C",
			"K",
			"RightShift",
			"LeftAlt",
			"RightAlt",
			"RightControl",
			"Insert",
			"Home",
			"End",
			"Delete",
			"F6",
			"F7",
			"F8"
		},
		Default = "Q",
		Callback = function(p337)
			local v1295 = Enum.KeyCode[tostring(p337)]

			if v1295 then
				v1283.elevate()
				pcall(function()
					Window:SetToggleKey(v1295)
				end)
			end
		end
	})
	v1294:AddToggle("Alerts", {
		Text = "Pop-up Alerts",
		Default = true,
		Callback = function(p338)
			v1284.alerts = p338
		end
	})

	local v1296 = Settings:AddGroupbox({
		Name = "About"
	})

	v1283.elevate()
	Settings.tab:Paragraph({
		Title = v1284.TITLE,
		Desc = "Toggle the window with the key selected above (default: Q).",
		Image = v1284.LOGO,
		ImageSize = 40
	})
	v1296:AddButton({
		Text = "Unload Script",
		Func = function()
			v1284.Library:Unload()
		end
	})

	return {}
end
t1.main = function(p339)
	if not game:IsLoaded() then
		local v1297 = os.clock() + 90

		while true do
			task.wait(0.1)

			if game:IsLoaded() then
				break
			elseif v1297 <= os.clock() then
				break
			end
		end

		assert(game:IsLoaded(), "NEOX HUB: the game has not finished loading; run the script again once it loads")
	end

	local v1298 = p339("core/env")
	local v1299 = p339("shared/life")
	local __NeoxBallBoot = v1298.genv.__NeoxBallBoot

	if type(__NeoxBallBoot) == "table" and type(__NeoxBallBoot.at) == "number" and os.clock() - __NeoxBallBoot.at < 120 then
		return "NEOX HUB is already loading"
	end

	local t124 = {
		at = os.clock()
	}

	v1298.genv.__NeoxBallBoot = t124

	local u1302
	local ok, result = xpcall(function()
		local ok, result = pcall(function()
			return v1298.loadModule("Config")
		end)

		v1298.elevate()

		if not ok then
			error("your executor could not load the game's modules (require): " .. tostring(result), 0)
		end

		local __NeoxBallHub = v1298.genv.__NeoxBallHub

		if type(__NeoxBallHub) == "table" and type(__NeoxBallHub.Ui) == "table" and __NeoxBallHub.Ui.Library then
			if type(__NeoxBallHub.Life) == "table" and type(__NeoxBallHub.Life.shutdown) == "function" then
				pcall(__NeoxBallHub.Life.shutdown)
			end

			pcall(__NeoxBallHub.Ui.Library.Unload, __NeoxBallHub.Ui.Library)
			v1298.genv.__NeoxBallHub = nil
			v1298.elevate()
		end

		u1302 = p339("core/ui")

		local t125 = {
			Ui = u1302,
			Life = v1299,
			Features = {}
		}

		v1298.genv.__NeoxBallHub = t125
		v1299.onCleanup(function()
			v1298.stopped = true

			if v1298.genv.__NeoxBallHub == t125 then
				v1298.genv.__NeoxBallHub = nil
			end
		end)

		local function v1309(p340)
			if not v1299.alive then
				return nil
			end

			task.wait()
			v1298.elevate()

			local ok2, result2 = xpcall(p339, v1298.traceback, p340)

			v1298.elevate()

			if not ok2 then
				v1299.errors["load:" .. p340] = tostring(result2)
				u1302.notify("NEOX HUB", string.format("%s failed to load; the rest still works.", p340), 8, true)
				warn("[NEOX HUB] " .. p340 .. ": " .. tostring(result2))
			end

			return ok2 and result2 or nil
		end

		local features = {}

		for _, v in ipairs({
			"features/home",
			"features/duel",
			"features/intel",
			"features/rewards",
			"features/codes",
			"features/webhooks",
			"features/misc",
			"features/config",
			"features/settings"
		}) do
			features[v] = v1309(v)
		end

		local featuresConfig = features["features/config"]

		if featuresConfig then
			v1299.call("config:autoload", featuresConfig.finish)
		end

		local featuresCodes = features["features/codes"]

		if featuresCodes then
			v1299.call("codes:after-load", featuresCodes.afterLoad)
		end

		t125.Features = features

		local ok2, result2 = pcall(p339, "core/match")

		t125.Match = ok2 and result2 or nil

		if v1299.alive and type(v1298.RuntimeState) == "table" and type(v1298.RuntimeState.onCleanup) == "function" then
			v1298.RuntimeState.onCleanup(function()
				v1298.elevate()
				pcall(function()
					u1302.Library:Unload()
				end)
			end)
		end

		v1298.elevate()
		pcall(function()
			u1302.Window:SelectTab(1)
		end)
		u1302.notify(u1302.TITLE, "Loaded Successfully!", 5, true)

		return "NEOX HUB loaded"
	end, v1298.traceback)

	if v1298.genv.__NeoxBallBoot == t124 then
		v1298.genv.__NeoxBallBoot = nil
	end

	if not ok then
		v1299.shutdown()
		error("[NEOX HUB] " .. v1298.executor .. ": " .. tostring(result), 0)
	end

	return result
end
t1["shared/env"] = function()
	local t126 = {
		Players = game:GetService("Players"),
		ReplicatedStorage = game:GetService("ReplicatedStorage"),
		RunService = game:GetService("RunService"),
		CollectionService = game:GetService("CollectionService"),
		VirtualUser = game:GetService("VirtualUser"),
		TeleportService = game:GetService("TeleportService"),
		HttpService = game:GetService("HttpService")
	}

	t126.LocalPlayer = t126.Players.LocalPlayer

	if not t126.LocalPlayer then
		local v1320 = os.clock() + 30

		while true do
			task.wait(0.05)
			t126.LocalPlayer = t126.Players.LocalPlayer

			if t126.LocalPlayer then
				break
			elseif v1320 <= os.clock() then
				break
			end
		end

		assert(t126.LocalPlayer, "NEOX HUB: local player is not ready; run the script again once the game loads")
	end

	local function v1321(...)
		for i = 1, select("#", ...) do
			local value = select(i, ...)

			if type(value) == "function" then
				return value
			end
		end
	end

	local v1324 = v1321(setthreadidentity, set_thread_identity, setidentity, setthreadcontext)

	t126.elevate = function()
		if v1324 then
			pcall(v1324, 8)
		end
	end
	t126.call = function(p341, ...)
		local v1325 = table.pack(pcall(p341, ...))

		t126.elevate()

		return table.unpack(v1325, 1, v1325.n)
	end

	local env = getfenv()

	local function v1327(p342, p343)
		return type(p342) == "table" and p342[p343] or nil
	end

	local syn = env.syn
	local fluxus = env.fluxus
	local ok, result = pcall(function()
		return getgenv()
	end)

	t126.genv = ok and type(result) == "table" and result or _G
	t126.request = v1321(request, http_request, v1327(http, "request"), v1327(syn, "request"), v1327(fluxus, "request"))
	t126.setClipboard = v1321(setclipboard, toclipboard, set_clipboard, v1327(Clipboard, "set"))
	t126.loadstring = v1321(loadstring)
	t126.files = {}

	for _, v in ipairs({
		"readfile",
		"writefile",
		"isfile",
		"isfolder",
		"makefolder",
		"listfiles",
		"delfile"
	}) do
		t126.files[v] = v1321(env[v], t126.genv[v])
	end

	t126.canCache = t126.files.readfile ~= nil and t126.files.isfile ~= nil
	t126.canSave = true

	for _, v in ipairs({
		"readfile",
		"writefile",
		"isfile",
		"isfolder",
		"makefolder",
		"listfiles",
		"delfile"
	}) do
		if not t126.files[v] then
			t126.canSave = false
		end
	end

	t126.traceback = debug and v1321(debug.traceback) or tostring

	local ok2, result2 = pcall(function()
		return identifyexecutor()
	end)

	t126.executor = ok2 and type(result2) == "string" and result2 or "Unknown"
	t126.missing = {}

	local t127 = {}

	t126.checkMissing = function(p344)
		for _, v in ipairs(p344) do
			if type(v[2]) ~= "function" then
				if not t127[v[1]] then
					t127[v[1]] = true
					t126.missing[#t126.missing + 1] = v[1]
				end
			end
		end
	end
	t126.firePrompt = function(p345)
		if fireproximityprompt and pcall(fireproximityprompt, p345) then
			t126.elevate()

			return true
		end

		local HoldDuration = p345.HoldDuration
		local RequiresLineOfSight = p345.RequiresLineOfSight
		local ok3 = pcall(function()
			p345.HoldDuration = 0
			p345.RequiresLineOfSight = false
			task.wait(0.1)
			p345:InputHoldBegin()
			task.wait()
			p345:InputHoldEnd()
		end)

		pcall(function()
			local v1344 = RequiresLineOfSight

			p345.HoldDuration = HoldDuration
			p345.RequiresLineOfSight = v1344
		end)
		t126.elevate()

		return ok3
	end
	t126.touch = function(p346, p347)
		if not firetouchinterest then
			return false
		end

		local ok3 = pcall(firetouchinterest, p346, p347, 0)

		task.wait()
		pcall(firetouchinterest, p346, p347, 1)

		return ok3
	end
	t126.ownsPart = function(p348)
		if not isnetworkowner then
			return nil
		end

		local ok3, result3 = pcall(isnetworkowner, p348)

		return ok3 and result3 == true
	end
	t126.need = function(p349, p350, p351)
		local v1348 = p349:WaitForChild(p350, p351 or 30)

		t126.elevate()

		if not v1348 then
			error(string.format("%s.%s is missing", p349:GetFullName(), p350), 2)
		end

		return v1348
	end
	t126.modules = function(p352, p353)
		local t128 = {}
		local t129 = {}

		local function v1351(p354)
			local value = rawget(t128, p354)

			if value ~= nil then
				return value
			end

			local v1353 = p353[p354]

			assert(v1353, "NEOX HUB: unknown game module " .. tostring(p354))

			if t126.stopped then
				error("NEOX HUB: hub unloaded", 2)
			end

			local v1354 = t129[p354]

			if not v1354 then
				v1354 = {}
				t129[p354] = v1354
				task.spawn(function()
					v1354.result = table.pack(t126.call(function()
						local v1355 = p352
						local v1356 = os.clock() + 30

						for _, v in ipairs(v1353) do
							v1355 = t126.need(v1355, v, math.max(0.1, v1356 - os.clock()))
						end

						return require(v1355)
					end))
					v1354.done = true
				end)
			end

			local v1359 = os.clock() + 30

			while not v1354.done do
				task.wait(0.05)

				if not t126.stopped then
					if not (v1359 <= os.clock()) then
						continue
					end
				end

				break
			end

			t126.elevate()

			if t126.stopped then
				error("NEOX HUB: hub unloaded", 2)
			end

			if not v1354.done then
				error("NEOX HUB: game module " .. p354 .. " is still loading; try again after the game finishes loading", 2)
			end

			t129[p354] = nil

			if not v1354.result[1] then
				error(v1354.result[2], 2)
			end

			local v1360 = v1354.result[2]

			rawset(t128, p354, v1360)

			return v1360
		end

		return setmetatable(t128, {
			__index = function(p355, p356)
				return v1351(p356)
			end
		}), v1351
	end
	t126.RuntimeState = getfenv().STATE

	return t126
end
t1["shared/life"] = function(p357)
	local v1361 = p357("shared/env")
	local t130 = {
		alive = true,
		errors = {}
	}
	local t131 = {}
	local t132 = {}
	local event = 0

	t130.onCleanup = function(p358)
		if not t130.alive then
			pcall(p358)

			return
		end

		t131[#t131 + 1] = p358
	end
	t130.call = function(p359, p360, ...)
		if not t130.alive then
			return false, "hub unloaded"
		end

		v1361.elevate()

		local v1366 = table.pack(xpcall(p360, v1361.traceback, ...))

		v1361.elevate()
		t130.errors[p359] = not v1366[1] and tostring(v1366[2]) or nil

		return table.unpack(v1366, 1, v1366.n)
	end
	t130.spawn = function(p361, p362, ...)
		local v1367 = table.pack(...)
		local v1368

		v1368 = task.defer(function()
			t130.call(p361, p362, table.unpack(v1367, 1, v1367.n))
			t132[v1368] = nil
		end)
		t132[v1368] = true

		return v1368
	end
	t130.connect = function(p363, p364, p365)
		event += 1

		local v1369 = p365 or "event:" .. event

		local function v1370(...)
			t130.call(v1369, p364, ...)
		end

		local connection = p363:Connect(v1370)

		t130.onCleanup(function()
			connection:Disconnect()
		end)

		return connection, v1370
	end
	t130.loop = function(p366, p367, p368)
		t130.spawn("loop:" .. p366, function()
			local n40 = 0

			while t130.alive do
				n40 = t130.call(p366, p368) and 0 or math.min(n40 + 1, 5)

				if not t130.alive then
					break
				end

				local ok, result = pcall(function()
					local v1375 = type(p367) == "function"

					return v1375 and p367() or p367
				end)
				local v1376 = ok and tonumber(result) or 1

				if v1376 ~= v1376 or v1376 == math.huge then
					v1376 = 1
				end

				task.wait(math.max(0.05, v1376, n40 > 0 and 2 ^ (n40 - 1) or 0))
			end
		end)
	end
	t130.wait = function(p369)
		local v1377 = os.clock() + p369

		while true do
			task.wait(math.min(0.1, p369))

			if not t130.alive then
				break
			elseif v1377 <= os.clock() then
				break
			end
		end

		v1361.elevate()

		return t130.alive
	end
	t130.shutdown = function()
		if not t130.alive then
			return
		end

		t130.alive = false

		for k in pairs(t132) do
			if k ~= coroutine.running() then
				pcall(task.cancel, k)
			end
		end

		table.clear(t132)

		for i = #t131, 1, -1 do
			pcall(t131[i])
		end

		table.clear(t131)
	end

	return t130
end
t1["shared/performance"] = function(p370)
	local v1380 = p370("shared/env")
	local v1381 = p370("shared/life")
	local v1382 = p370("shared/ui")
	local t134 = {
		"ParticleEmitter",
		"Trail",
		"Beam",
		"Fire",
		"Smoke",
		"Sparkles",
		"PostEffect",
		"Clouds"
	}
	local obj = setmetatable({}, {
		__mode = "k"
	})
	local u1386
	local u1387 = false

	local function v1388(p371, p372, p373)
		local ok, result = pcall(function()
			return p371[p372]
		end)

		if not ok or result == p373 then
			return
		end

		local v1391 = obj[p371]

		if not v1391 then
			v1391 = {}
			obj[p371] = v1391
		end

		if v1391[p372] == nil then
			v1391[p372] = result
		end

		pcall(function()
			p371[p372] = p373
		end)
	end
	local function v1392(p374)
		for _, v in ipairs(t134) do
			if p374:IsA(v) then
				return true
			end
		end

		return false
	end
	local function v1395(p375)
		if v1392(p375) then
			v1388(p375, "Enabled", false)
		end
	end
	local function v1396()
		if u1387 and setfpscap then
			pcall(setfpscap, v1382.Options.PerfFps.Value)
		end
	end
	local function v1397()
		if u1387 then
			return
		end

		u1387 = true

		if setfpscap then
			local ok, result = pcall(function()
				return getfpscap and getfpscap()
			end)

			u1386 = ok and tonumber(result) or 60
			v1396()
		end

		local Lighting = game:GetService("Lighting")

		v1388(Lighting, "GlobalShadows", false)

		local Terrain = workspace:FindFirstChildOfClass("Terrain")

		if Terrain then
			v1388(Terrain, "WaterWaveSize", 0)
			v1388(Terrain, "WaterWaveSpeed", 0)
			v1388(Terrain, "WaterReflectance", 0)
			v1388(Terrain, "Decoration", false)
		end

		pcall(function()
			v1388(settings().Rendering, "QualityLevel", Enum.QualityLevel.Level01)
		end)

		for _, v in ipairs({
			Lighting,
			workspace
		}) do
			for i, descendant in ipairs(v:GetDescendants()) do
				if not u1387 then
					return
				end

				v1395(descendant)

				if i % 4000 == 0 then
					task.wait()
				end
			end
		end
	end
	local function v1406()
		u1387 = false

		for k, v in pairs(obj) do
			for k2, v2 in pairs(v) do
				pcall(function()
					k[k2] = v2
				end)
			end
		end

		table.clear(obj)

		if u1386 and setfpscap then
			pcall(setfpscap, u1386)
			u1386 = nil
		end
	end
	local function v1411(p376)
		pcall(v1380.RunService.Set3dRenderingEnabled, v1380.RunService, p376)
	end

	local t133 = {
		build = function(p377)
			local v1412 = p377:AddGroupbox({
				Name = "Performance"
			})

			v1412:AddToggle("PerfMode", {
				Text = "Performance Mode",
				Default = false
			})
			v1412:AddSlider("PerfFps", {
				Text = "FPS Limit",
				Default = 30,
				Min = 5,
				Max = 240,
				Rounding = 0
			})
			v1412:AddToggle("PerfNoRender", {
				Text = "Disable 3D Rendering",
				Default = false
			})
			v1382.Toggles.PerfMode:OnChanged(function(p378)
				if p378 then
					task.spawn(v1397)
				else
					v1406()
				end
			end)
			v1382.Options.PerfFps:OnChanged(v1396)
			v1382.Toggles.PerfNoRender:OnChanged(function(p379)
				v1411(not p379)
			end)

			local t135 = {
				game:GetService("Lighting"),
				workspace
			}

			for _, v in ipairs(t135) do
				v1381.connect(v.DescendantAdded, function(p380)
					if u1387 then
						v1395(p380)
					end
				end)
			end

			v1381.onCleanup(function()
				v1406()
				v1411(true)
			end)

			return v1412
		end
	}

	return t133
end
t1["shared/ui"] = function(p381)
	local v1416 = p381("shared/env")
	local v1417 = p381("shared/life")
	local t136 = {
		Toggles = {},
		Options = {},
		Registry = {},
		alerts = true,
		TITLE = "NEOX HUB - Ball VS Ball",
		LOGO = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150"
	}

	local function v1419()
		local files = v1416.files
		local makefolder = files.readfile and files.writefile and files.isfile and files.isfolder and files.makefolder

		local function v1422(p382)
			if not makefolder then
				return
			end

			pcall(function()
				if not files.isfolder("NeoxHub") then
					files.makefolder("NeoxHub")
				end

				files.writefile("NeoxHub/WindUI.lua", p382)
			end)
		end
		local function v1423(p383)
			if type(p383) ~= "string" or #p383 < 10000 or not v1416.loadstring then
				return nil
			end

			local v1424 = v1416.loadstring(p383)

			if not v1424 then
				return nil
			end

			local ok, result = pcall(v1424)

			v1416.elevate()

			return ok and type(result) == "table" and type(result.CreateWindow) == "function" and result or nil
		end

		local lua

		if makefolder then
			pcall(function()
				if files.isfile("NeoxHub/WindUI.lua") then
					lua = files.readfile("NeoxHub/WindUI.lua")
				end
			end)
		end

		local v1428 = v1423(lua)

		if v1428 then
			task.spawn(function()
				task.wait(15)

				local ok, result = pcall(function()
					return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
				end)

				if ok and type(result) == "string" and #result > 10000 and result ~= lua then
					v1422(result)
				end
			end)

			return v1428
		end

		local v1431

		for i = 1, 4 do
			local ok, result = pcall(function()
				return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
			end)

			v1416.elevate()

			local v1435 = ok and v1423(result) or nil

			if not v1435 then
				v1431 = ok and "bad source" or result

				if i < 4 then
					task.wait(2)
				end

				continue
			end

			v1422(result)

			return v1435
		end

		error("WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v1431), 0)
	end
	local function v1436(p384, p385)
		p384.Value = p385
		p384.fired = (p384.fired or 0) + 1

		if p384.building then
			return
		end

		if p384.Callback then
			v1417.call("ui:" .. p384.key, p384.Callback, p385)
		end

		if p384.Changed then
			v1417.call("ui:" .. p384.key, p384.Changed, p385)
		end
	end
	local function v1437(p386, p387, p388, p389)
		p388.key = p386
		p388.Type = p387

		if p387 == "Toggle" then
			t136.Toggles[p386] = p388
		else
			t136.Options[p386] = p388
		end

		t136.Registry[#t136.Registry + 1] = {
			key = p386,
			kind = p387,
			obj = p388,
			default = p389
		}

		return p388
	end
	local function v1438(p390)
		local t137 = {}

		if type(p390) == "table" then
			for k, v in pairs(p390) do
				if type(v) == "string" then
					t137[v] = true
				elseif type(k) == "string" and v == true then
					t137[k] = true
				elseif type(v) == "table" and type(v.Title) == "string" then
					t137[v.Title] = true
				end
			end
		elseif type(p390) == "string" then
			t137[p390] = true
		end

		return t137
	end
	local function toList(p391)
		local t138 = {}
		local v1444 = p391 or {}

		for k, v in pairs(v1444) do
			if v then
				t138[#t138 + 1] = k
			end
		end

		table.sort(t138)

		return t138
	end

	t136.toList = toList

	local function v1447(p392, p393, p394)
		local fired = p392.fired or 0

		v1416.elevate()
		pcall(p393)

		if (p392.fired or 0) == fired then
			v1436(p392, p394)
		end
	end

	local t139 = {}

	t139.__index = t139
	t139.OnChanged = function(p395, p396)
		p395.Changed = p396
	end
	t139.SetValue = function(p397, p398)
		local Type = p397.Type

		if Type == "Toggle" then
			local v1451 = p398 == true

			v1447(p397, function()
				p397.element:Set(v1451)
			end, v1451)
		elseif Type == "Slider" then
			local v1452 = math.clamp(tonumber(p398) or p397.Default, p397.Min, p397.Max)

			v1447(p397, function()
				p397.element:Set(v1452)
			end, v1452)
		elseif Type == "Dropdown" then
			if p397.Multi then
				local v1453 = v1438(p398)

				v1447(p397, function()
					p397.element:Select(toList(v1453))
				end, v1453)
			else
				v1447(p397, function()
					p397.element:Select(p398)
				end, p398)
			end
		else
			local v1454 = tostring(p398 or "")

			v1447(p397, function()
				p397.element:Set(v1454)
			end, v1454)
		end
	end
	t139.SetValues = function(p399, p400)
		p399.Values = p400
		v1416.elevate()
		p399.building = true

		local Value = p399.Value

		pcall(function()
			p399.element:Refresh(p400)
		end)

		if p399.Multi then
			local t140 = {}
			local pairs_ = pairs
			local v1458 = Value or {}

			for k in pairs_(v1458) do
				if table.find(p400, k) then
					t140[#t140 + 1] = k
				end
			end

			if #t140 > 0 then
				pcall(function()
					p399.element:Select(t140)
				end)
			end
		elseif Value ~= nil and table.find(p400, Value) then
			pcall(function()
				p399.element:Select(Value)
			end)
		end

		p399.Value = Value
		p399.building = false
	end

	local t141 = {}

	t141.__index = t141
	t141.AddToggle = function(p401, p402, p403)
		local obj = setmetatable({
			Value = p403.Default == true,
			Default = p403.Default == true,
			Callback = p403.Callback,
			building = true
		}, t139)

		v1437(p402, "Toggle", obj, obj.Default)
		v1416.elevate()
		obj.element = p401.tab:Toggle({
			Title = p403.Text,
			Value = obj.Value,
			Callback = function(p404)
				v1436(obj, p404 == true)
			end
		})
		obj.building = false

		return obj
	end
	t141.AddSlider = function(p405, p406, p407)
		local v1462 = tonumber(p407.Rounding) or 0
		local v1463 = v1462 <= 0 and 1 or 10 ^ (-v1462)
		local obj = setmetatable({
			Value = p407.Default,
			Default = p407.Default,
			Min = p407.Min,
			Max = p407.Max,
			Callback = p407.Callback,
			building = true
		}, t139)

		v1437(p406, "Slider", obj, obj.Default)
		v1416.elevate()
		obj.element = p405.tab:Slider({
			Title = p407.Text,
			Step = v1463,
			Value = {
				Min = p407.Min,
				Max = p407.Max,
				Default = p407.Default
			},
			Callback = function(p408)
				local Default = tonumber(p408) or obj.Default
				local v1466 = 10 ^ math.max(v1462, 0)

				v1436(obj, math.floor(Default * v1466 + 0.5) / v1466)
			end
		})
		obj.building = false

		return obj
	end
	t141.AddDropdown = function(p409, p410, p411)
		local v1467 = p411.Multi == true
		local Default = v1467 and v1438(p411.Default) or p411.Default
		local obj = setmetatable({
			Value = Default,
			Default = Default,
			Multi = v1467,
			Values = p411.Values,
			Callback = p411.Callback,
			building = true
		}, t139)

		v1437(p410, "Dropdown", obj, v1467 and toList(Default) or Default)
		v1416.elevate()

		local tab = p409.tab
		local v1471 = tab
		local Dropdown = tab.Dropdown

		obj.element = Dropdown(v1471, {
			Title = p411.Text,
			Values = p411.Values,
			Value = v1467 and toList(Default) or Default,
			Multi = v1467,
			AllowNone = v1467,
			Callback = function(p412)
				if v1467 then
					v1436(obj, v1438(p412))
				else
					if type(p412) == "table" then
						p412 = p412.Title or p412[1]
					end

					v1436(obj, p412)
				end
			end
		})
		obj.building = false

		return obj
	end
	t141.AddInput = function(p413, p414, p415)
		local obj = setmetatable({
			Value = tostring(p415.Default or ""),
			Default = tostring(p415.Default or ""),
			Callback = p415.Callback,
			building = true
		}, t139)

		v1437(p414, "Input", obj, obj.Default)
		v1416.elevate()
		obj.element = p413.tab:Input({
			Title = p415.Text,
			Value = obj.Value,
			Placeholder = p415.Placeholder,
			Callback = function(p416)
				v1436(obj, tostring(p416 or ""))
			end
		})
		obj.building = false

		return obj
	end
	t141.AddButton = function(p417, p418, p419)
		if type(p418) == "string" then
			p418 = {
				Text = p418,
				Func = p419
			}
		end

		v1416.elevate()

		local tab = p417.tab
		local _

		return tab:Button({
			Title = p418.Text,
			Callback = function()
				v1417.call("ui:button", p418.Func)
			end
		})
	end
	t141.AddLabel = function(p420, p421, p422, p423)
		local t142 = {
			text = tostring(p421 or ""),
			useDesc = p423 ~= nil
		}

		v1416.elevate()

		if t142.useDesc then
			t142.element = p420.tab:Paragraph({
				Title = p423,
				Desc = t142.text
			})
		else
			t142.element = p420.tab:Paragraph({
				Title = t142.text
			})
		end

		t142.SetText = function(p424, p425)
			local text = tostring(p425 or "")

			if text == p424.text or not v1417.alive then
				return
			end

			p424.text = text
			v1416.elevate()
			pcall(function()
				if p424.useDesc then
					p424.element:SetDesc(text)
				else
					p424.element:SetTitle(text)
				end
			end)
		end
		t142.SetVisible = function()
		end

		return t142
	end
	t141.AddDivider = function(p426)
		v1416.elevate()
		pcall(function()
			p426.tab:Divider()
		end)
	end

	local function v1480(p427)
		return {
			tab = p427,
			AddGroupbox = function(p428, p429)
				v1416.elevate()
				pcall(function()
					p427:Section({
						Title = p429.Name
					})
				end)

				return setmetatable({
					tab = p427,
					name = p429.Name
				}, t141)
			end
		}
	end

	t136.create = function(p430)
		local v1481 = v1419()

		v1416.elevate()
		t136.WindUI = v1481
		pcall(function()
			v1481:AddTheme({
				Name = "NEOX",
				Background = Color3.fromHex("#0f0f1a"),
				Dialog = Color3.fromHex("#161624"),
				Accent = Color3.fromHex("#7c3aed"),
				Outline = Color3.fromHex("#7c3aed"),
				Button = Color3.fromHex("#3b2f6e"),
				Text = Color3.fromHex("#f0eeff"),
				Placeholder = Color3.fromHex("#9d8ec7"),
				Icon = Color3.fromHex("#c4b5fd"),
				Slider = Color3.fromHex("#7c3aed")
			})
		end)
		t136.Library = {
			Toggles = t136.Toggles,
			Options = t136.Options,
			Unload = function()
				v1417.shutdown()
			end
		}
		t136.Window = v1481:CreateWindow({
			Title = t136.TITLE,
			Icon = t136.LOGO,
			Folder = "NEOX HUB",
			Size = UDim2.fromOffset(600, 450),
			Theme = "NEOX",
			KeySystem = false
		})
		v1416.elevate()
		pcall(function()
			t136.Window:SetToggleKey(Enum.KeyCode.Q)
		end)
		pcall(function()
			v1481:SetNotificationLower(true)
		end)

		local u1482 = false

		pcall(function()
			t136.Window:OnDestroy(function()
				u1482 = true
				v1417.shutdown()
			end)
		end)
		v1417.onCleanup(function()
			if not u1482 then
				u1482 = true
				v1416.elevate()
				pcall(function()
					t136.Window:Destroy()
				end)
			end
		end)
		t136.Tabs = {}

		for _, tab in ipairs(p430.tabs) do
			v1416.elevate()
			t136.Tabs[tab[1]] = v1480(t136.Window:Tab({
				Title = tab[1],
				Icon = tab[2]
			}))
		end

		return t136
	end
	t136.hooks = {}
	t136.notify = function(p431, p432, p433, p434)
		if not v1417.alive then
			return
		end

		for _, hook in ipairs(t136.hooks) do
			pcall(hook, tostring(p431), tostring(p432))
		end

		if not t136.WindUI or not (t136.alerts or p434) then
			return
		end

		v1416.elevate()
		pcall(function()
			local WindUI = t136.WindUI
			local v1488 = WindUI
			local Notify = WindUI.Notify

			Notify(v1488, {
				Title = tostring(p431),
				Content = tostring(p432),
				Duration = p433 or 5,
				Icon = "bell"
			})
		end)
	end
	t136.panel = function(p435, p436, p437)
		local v1490 = p435:AddLabel("Loading...", true, p437 or "Live Status")

		return {
			set = function(p438, p439)
				if not v1417.alive then
					return
				end

				local v1491 = table.concat(p438, "\n")

				if p439 and p439 ~= "" then
					v1491 ..= "\n\n" .. p439
				end

				v1490:SetText(v1491)
			end
		}
	end
	t136.on = function(p440)
		local v1492 = t136.Toggles[p440]

		return v1492 ~= nil and v1492.Value == true
	end
	t136.set = function(p441, p442)
		local v1493 = t136.Toggles[p441]

		if v1493 and v1493.Value ~= p442 then
			v1493:SetValue(p442)
		end
	end

	local t143 = {}

	t136.automation = function(p443, p444)
		t143[#t143 + 1] = {
			name = p443,
			stays = p444 == true
		}
	end
	t136.stopAll = function(p445)
		for _, v in ipairs(t143) do
			if not p445 or not v.stays then
				t136.set(v.name, false)
			end
		end
	end

	return t136
end
t1["shared/webhook"] = function(p446)
	local v1497 = p446("shared/env")
	local v1498 = p446("shared/life")
	local v1499 = p446("shared/ui")
	local t144 = {}
	local s17 = "Roblox"
	local u1502

	local function v1503(p447)
		return (tostring(p447 or ""):gsub("^%s+", ""):gsub("%s+$", ""))
	end
	local function v1504()
		local WebhookUrl = v1499.Options.WebhookUrl

		return v1503(WebhookUrl and WebhookUrl.Value)
	end
	local function v1506()
		local WebhookUserId = v1499.Options.WebhookUserId
		local v1508 = v1503(WebhookUserId and WebhookUserId.Value):gsub("%D", "")

		return v1508 ~= "" and v1508 or nil
	end

	local t145 = {
		ready = function()
			return v1497.request ~= nil and v1504():match("^https?://.+") ~= nil
		end
	}

	local function v1510(p448)
		if u1502 then
			u1502:SetText(p448)
		end
	end
	local function v1511(p449)
		local ok, result = pcall(v1497.request, {
			Url = v1504(),
			Method = "POST",
			Headers = {
				["Content-Type"] = "application/json"
			},
			Body = v1497.HttpService:JSONEncode(p449)
		})

		v1497.elevate()

		if not ok or type(result) ~= "table" then
			return false, tostring(result)
		end

		local v1514 = tonumber(result.StatusCode) or 0

		if v1514 >= 200 and v1514 < 300 then
			return true
		end

		if v1514 ~= 429 then
			return false, "HTTP " .. v1514
		end

		local ok2, result2 = pcall(v1497.HttpService.JSONDecode, v1497.HttpService, result.Body or "")

		return false, "rate limited", ok2 and type(result2) == "table" and tonumber(result2.retry_after) or 2
	end

	task.spawn(function()
		while v1498.alive do
			local v1517 = t144[1]

			if v1517 and t145.ready() then
				table.remove(t144, 1)

				local v1518, v1519, v1520 = v1511(v1517)

				if v1520 then
					table.insert(t144, 1, v1517)
					v1498.wait(v1520)
				elseif v1518 then
					v1510("Last message sent at " .. os.date("%H:%M:%S"))
				else
					v1510("Last message failed: " .. tostring(v1519))
				end

				v1498.wait(1.1)
			else
				v1498.wait(0.25)
			end
		end
	end)
	t145.send = function(p450)
		if not t145.ready() then
			return false
		end

		local ping = p450.ping and v1506() or nil
		local t146 = {}
		local fields = p450.fields or {}

		for _, field in ipairs(fields) do
			t146[#t146 + 1] = {
				name = tostring(field[1]),
				value = tostring(field[2]):sub(1, 1024),
				inline = field[3] ~= false
			}
		end

		local t147 = {
			username = "NEOX HUB",
			content = ping and "<@" .. ping .. ">" or nil,
			allowed_mentions = {
				parse = {},
				users = ping and { ping } or {}
			},
			embeds = { {
				title = tostring(p450.title):sub(1, 256),
				description = p450.description and tostring(p450.description):sub(1, 4096) or nil,
				color = p450.color or 8141549,
				fields = #t146 > 0 and t146 or nil,
				footer = {
					text = string.format("%s · %s", v1497.LocalPlayer.Name, s17)
				},
				timestamp = DateTime.now():ToIsoDate()
			} }
		}

		if p450.urgent then
			table.insert(t144, 1, t147)
		else
			t144[#t144 + 1] = t147
		end

		while #t144 > 20 do
			table.remove(t144, p450.urgent and #t144 or 1)
		end

		return true
	end
	t145.build = function(p451, p452)
		s17 = p452.game or s17

		local v1527 = p451:AddGroupbox({
			Name = "Discord Webhook"
		})

		v1527:AddInput("WebhookUrl", {
			Text = "Webhook URL",
			Default = "",
			Placeholder = "https://discord.com/api/webhooks/...",
			Finished = true,
			ClearTextOnFocus = false
		})
		v1527:AddInput("WebhookUserId", {
			Text = "Discord User ID (Ping)",
			Default = "",
			Placeholder = "Optional, e.g. 123456789012345678",
			Finished = true,
			ClearTextOnFocus = false
		})
		v1527:AddToggle("WebhookDisconnect", {
			Text = "Alert On Disconnect / Kick",
			Default = true
		})
		v1527:AddButton({
			Text = "Send Test Message",
			Func = function()
				if v1497.request then
					if t145.ready() then
						t145.send({
							title = "NEOX HUB is connected",
							description = "Alerts for " .. s17 .. " will arrive here.",
							fields = { {
								"Executor",
								v1497.executor
							} },
							ping = true,
							urgent = true
						})
						v1499.notify("Webhook", "Test message queued.", 3)
					else
						v1499.notify("Webhook", "Paste your webhook URL first.", 4)
					end
				else
					v1499.notify("Webhook", "Your executor has no request function, so nothing can be sent.", 6)
				end
			end
		})
		u1502 = v1527:AddLabel(v1497.request and "Nothing sent yet" or "Your executor has no request function: webhooks cannot be sent.", true, "Webhook Status")

		local GuiService = game:GetService("GuiService")

		v1498.connect(GuiService.ErrorMessageChanged, function()
			local ok, result = pcall(GuiService.GetErrorMessage, GuiService)
			local v1531 = ok and v1503(result) or ""

			if v1531 ~= "" and v1499.on("WebhookDisconnect") then
				t145.send({
					title = "Disconnected",
					description = v1531,
					color = 8421504,
					ping = true,
					urgent = true
				})
			end
		end)

		return t145
	end

	return t145
end

return v7("main")