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

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local t1 = {
	genv = getgenv and getgenv() or _G,
	registry = {},
	cleaned = false
}

if t1.genv.NEOX_HV_Unload then
	pcall(t1.genv.NEOX_HV_Unload)
end

local LocalPlayer = Players.LocalPlayer
local ChickenOrHero = ReplicatedStorage:WaitForChild("ChickenOrHero")
local Movement = ChickenOrHero:WaitForChild("Movement")
local MovementProfiles = require(Movement:WaitForChild("MovementProfiles"))
local BoostInput = require(Movement:WaitForChild("BoostInput"))
local Game = ChickenOrHero:WaitForChild("Game")
local Session = Game:WaitForChild("Session")
local MapVoteState = Game:WaitForChild("MapVoteState")
local MapVoteEvent = Game:WaitForChild("MapVoteEvent")
local ContactCatchConfig = require(Game:WaitForChild("ContactCatchConfig"))
local TacklePrediction = require(Game:WaitForChild("TacklePrediction"))
local MeleeEvent = Game:WaitForChild("MeleeEvent")
local RescueConfig = require(Game:WaitForChild("RescueConfig"))
local v22 = math.max(3, tonumber(RescueConfig.Range) or 6) - 0.25
local n1 = 0.1
local v24 = math.max(n1, tonumber(RescueConfig.HoldSeconds) or 1.2)
local v25 = math.max(0.1, tonumber(RescueConfig.FinishGrace) or 0.5)
local RescueEvent = Game:WaitForChild("RescueEvent")
local GearCatalog = require(ChickenOrHero:WaitForChild("Gear"):WaitForChild("GearCatalog"))
local ArmoryEvent = ChickenOrHero:WaitForChild("Weapons"):WaitForChild("ArmoryEvent")
local SpinWheelEvent = ChickenOrHero:WaitForChild("SpinWheelEvent")
local JourneyConfig = require(ChickenOrHero:WaitForChild("Progression"):WaitForChild("JourneyConfig"))
local JourneyEvent = ChickenOrHero:WaitForChild("Progression"):WaitForChild("JourneyEvent")
local PlayerPreferences = ChickenOrHero:WaitForChild("Game"):WaitForChild("PlayerPreferences")

require(ChickenOrHero:WaitForChild("Presentation"):WaitForChild("HudNavigation"))

local v33
local t2 = {
	runnerEnabled = true,
	strategy = "Hero",
	customSpeed = false,
	speedMultiplier = 1,
	autoGems = true,
	gemScanInterval = 0.25,
	gemMaxDistance = 220,
	gemCollectDistance = 4.5,
	autoRevive = true,
	reviveBeforeGems = true,
	reviveMaxDistance = 220,
	avoidCatchers = true,
	predictionTime = 0.65,
	avoidStrength = 2.2,
	panicDistance = 15,
	safezoneDepthRatio = 0.52,
	safezoneValidationRatio = 0.44,
	safezoneEdgeMargin = 4.5,
	edgeRayHeight = 12,
	edgeRayDepth = 52,
	edgeLookAhead = 14,
	edgeSecondLookAhead = 28,
	autoDash = true,
	dashCooldown = 0.85,
	dashDistance = 48,
	dashClosingSpeed = 10,
	smoothMovement = true,
	turnRate = 9,
	emergencySafeZone = true,
	showThreats = true,
	showGoal = true,
	corridorEnabled = true,
	corridorMinWidth = 4.25,
	corridorCenterRange = 26,
	corridorLockTime = 1.65,
	corridorPassDistance = 20,
	corridorApproachDistance = 60,
	sideGapEnabled = true,
	sideGapAngles = {
		18,
		30,
		42,
		54,
		68,
		82
	},
	sideGapMinClearance = 3.5,
	sideGapCommitTime = 0.8,
	sideGapForwardBias = 6.5,
	catcherChase = true,
	catcherCustomSpeed = false,
	catcherSpeedMultiplier = 1,
	catcherPrediction = 0.45,
	catcherSmoothing = 6,
	smartPriority = true,
	catcherAttackPriority = "Smart",
	autoTackle = true,
	tackleRange = 12,
	tackleCooldown = 1.2,
	autoMelee = true,
	meleeRange = 9,
	meleeCooldown = 0.35,
	smoothTurn = true,
	turnRateCatcher = 14,
	followTarget = true,
	showHitboxes = true,
	showGoalUtility = true,
	showThreatUtility = false,
	showDebugUI = false,
	cameraFollow = true,
	cameraResponse = 0.25,
	autoSpinWheel = false,
	wheelSpinInterval = 6,
	wheelMinimumCredits = 1,
	wheelAnnounce = true,
	autoClaimJourneyRewards = false,
	journeyClaimAnnounce = true,
	autoMapVote = false,
	mapVoteAnnounce = true,
	mapVoteSelections = {},
	disableBuiltinAFK = false
}
local t3 = {
	profile = nil,
	profileRole = nil,
	runnerTick = 0,
	runnerPlanAt = -math.huge,
	runnerPlanDirection = Vector3.zero,
	runnerPlanGoal = Vector3.zero,
	catcherTick = 0,
	utilityTick = 0,
	lastMove = os.clock(),
	lastMovePosition = nil,
	moveCommandAt = -math.huge,
	stuck = false,
	path = Vector3.zero,
	goal = nil,
	goalMode = "SafeZone",
	goalSide = nil,
	assistMode = nil,
	assistTarget = nil,
	assistSince = -math.huge,
	gemTarget = nil,
	gemIgnored = {},
	gemScanAt = -math.huge,
	reviveTarget = nil,
	reviveStarted = false,
	reviveStartAt = 0,
	reviveInputToken = 0,
	catchers = {},
	catcherCacheAt = 0,
	threats = {},
	threatAt = 0,
	threatHistory = {},
	dashAt = -math.huge,
	dashStatus = "idle",
	dashLastRequestAt = -math.huge,
	dashLastCount = nil,
	ping = 0,
	pingAt = 0,
	armory = {
		loaded = false,
		abilities = {}
	},
	armoryAt = -math.huge,
	catcherTargets = {},
	catcherTargetAt = 0,
	catcherTarget = nil,
	edgeRisk = false,
	edgeDirection = Vector3.zero,
	catcherPath = Vector3.zero,
	catcherVelocity = {},
	meleeId = 0,
	lastMelee = -math.huge,
	lastTackle = -math.huge,
	mapCacheAt = -math.huge,
	mapCache = nil,
	edgeCheckAt = -math.huge,
	edgeCheckPosition = nil,
	edgeCheckDirection = Vector3.zero,
	edgeCheckGoal = Vector3.zero,
	edgeRecoveryAt = -math.huge,
	edgeRecoveryDirection = Vector3.zero,
	edgeRecoveryUntil = -math.huge,
	stuckRecoveryUntil = -math.huge,
	stuckRecoveryDirection = Vector3.zero,
	safeCheckAt = -math.huge,
	safeCheckPosition = nil,
	safeCheckA = false,
	safeCheckB = false,
	routeActive = false,
	routeComplete = false,
	routeStartSide = nil,
	routeTargetSide = nil,
	routeCompletePosition = nil,
	routeCompleteAt = -math.huge,
	corridorActive = false,
	corridorGoal = Vector3.zero,
	corridorCenter = Vector3.zero,
	corridorAxis = Vector3.zero,
	corridorGapWidth = 0,
	corridorStartedAt = -math.huge,
	sideGapDirection = Vector3.zero,
	sideGapUntil = -math.huge,
	sideGapReason = "",
	wheelScanAt = -math.huge,
	wheelActionAt = -math.huge,
	wheelStatus = "disabled",
	wheelLastButton = nil,
	wheelSpinCount = 0,
	wheelCredits = 0,
	wheelNextFreeAt = 0,
	wheelPurchasesAvailable = false,
	wheelDiscountAvailable = false,
	wheelStateRequestAt = -math.huge,
	wheelSpinRequestAt = -math.huge,
	wheelEventReady = false,
	wheelSpinning = false,
	wheelLastStateAt = -math.huge,
	wheelStatusAt = -math.huge,
	wheelNextAttemptAt = -math.huge,
	wheelMinimumCredits = 1,
	afkOverrideStatus = "disabled",
	afkOverrideLastRequestAt = -math.huge,
	afkOverrideRequestInterval = 2,
	afkOverrideInLobby = false,
	afkOverrideRequestCount = 0,
	journeyScanAt = -math.huge,
	journeyStatus = "disabled",
	journeyClaimCount = 0,
	journeyLastClaimAt = -math.huge,
	journeyClaimedButtons = {},
	journeyLoaded = false,
	journeySeasonId = nil,
	journeyRequestAt = -math.huge,
	journeyClaimInFlight = false,
	journeyLastStateAt = -math.huge,
	journeyTier = 1,
	journeyPremium = false,
	journeyClaims = {},
	journeyLastClaimResultAt = -math.huge,
	mapVoteScanAt = -math.huge,
	mapVoteStatus = "disabled",
	mapVoteOptions = {},
	mapVoteLastActionAt = -math.huge,
	mapVoteOpen = false,
	mapVotePhase = "Waiting",
	mapVoteToken = nil,
	mapVoteOptionIds = {},
	mapVoteLastStateAt = -math.huge,
	debugLastError = nil,
	debugLastErrorAt = -math.huge,
	debugEnabled = false,
	debugGui = nil,
	debugLabel = nil,
	debugPanelAt = -math.huge,
	journeyNextClaimAt = -math.huge,
	journeyManualPending = false
}
local t4 = {
	map = nil,
	a = nil,
	b = nil,
	cached = false
}
local t5 = {
	goal = nil,
	threats = {},
	hitboxes = {}
}
local t6 = {
	"Map 1",
	"Map 2",
	"Map 3"
}

local function v39(p1)
	return Vector3.new(p1.X, 0, p1.Z)
end
local function v40(p2)
	return (p2 or LocalPlayer).Character
end
local function v41(p3)
	local v42 = v40(p3)

	return v42 and v42:FindFirstChildOfClass("Humanoid") or nil
end
local function v43(p4)
	local v44 = v40(p4)

	return v44 and v44:FindFirstChild("HumanoidRootPart") or nil
end
local function v45()
	return LocalPlayer:GetAttribute("GameRole") or "Lobby"
end
local function v46()
	return LocalPlayer:GetAttribute("RunState") or "Idle"
end
local function v47()
	if LocalPlayer:GetAttribute("InMatch") ~= true then
		return false
	end

	if v45() == "Runner" then
		return v46() == "Active"
	end

	return false
end
local function v48()
	if LocalPlayer:GetAttribute("InMatch") ~= true then
		return false
	end

	if v45() == "Catcher" then
		return v46() == "Active"
	end

	return false
end
local function v49()
	if LocalPlayer:GetAttribute("ClientReady") ~= true then
		return false
	end

	if Session:GetAttribute("GlobalPaused") == true then
		return false
	end

	if Session:GetAttribute("MapChanging") == true then
		return false
	end

	local v50 = v40()

	if not v50 then
		return false
	end

	if v50:GetAttribute("Ragdolled") == true then
		return false
	end

	if v50:GetAttribute("GearMotion") == true then
		return false
	end

	if v50:GetAttribute("MovementLocked") == true then
		return false
	end

	local v51 = v41()

	if not v51 or v51.Health <= 0 then
		return false
	end

	if v51.PlatformStand or v51.Sit then
		return false
	end

	return true
end
local function v52(p5)
	local v53 = p5 or v45()

	if t3.profile and t3.profileRole == v53 then
		return t3.profile.MaxSpeed or 16
	end

	local ok, profile = pcall(MovementProfiles.get, v53, LocalPlayer)

	if ok and profile then
		t3.profile = profile
		t3.profileRole = v53

		return profile.MaxSpeed or 16
	end

	return 16
end
local function v56()
	local v57 = math.max(v52("Runner"), 1)

	if t2.customSpeed then
		v57 *= math.clamp(t2.speedMultiplier, 1, 2)
	end

	return v57
end
local function v58()
	local v59 = math.max(v52("Catcher"), 1)

	if t2.catcherCustomSpeed then
		v59 *= math.clamp(t2.catcherSpeedMultiplier, 1, 2)
	end

	return v59
end
local function v60()
	local v61 = v41()
	local v62 = v40()

	if v61 then
		if v62 then
			local walkSpeed = tonumber(v62:GetAttribute("MovementSpeed"))

			if walkSpeed and walkSpeed > 0 then
				v61.WalkSpeed = walkSpeed
			end

			return
		end
	end
end
local function v64(p6)
	if p6 - t3.pingAt < 0.5 then
		return
	end

	t3.pingAt = p6

	local n2 = 0

	pcall(function()
		n2 = LocalPlayer:GetNetworkPing() * 0.5
	end)
	t3.ping = math.max(n2, 0)
end

local t7, v67, v68, v69, v70, v71, v72, v73, v74, v75
local v76, v77

do
	local function v78()
		local now = os.clock()

		if now - t3.mapCacheAt < 0.35 then
			return t3.mapCache
		end

		t3.mapCacheAt = now

		local ActiveMap = Game:FindFirstChild("ActiveMap")

		if ActiveMap then
			if ActiveMap:IsA("ObjectValue") and ActiveMap.Value then
				if ActiveMap.Value:IsDescendantOf(workspace) then
					t3.mapCache = ActiveMap.Value

					return t3.mapCache
				end
			end
		end

		local v81

		for _, child in ipairs(workspace:GetChildren()) do
			if child:FindFirstChild("Field") then
				v81 = child

				break
			end
		end

		t3.mapCache = v81

		return v81
	end

	t7 = {
		map = nil,
		field = nil,
		invisWall = nil,
		params = nil,
		wallParams = nil
	}

	local function v84(p7)
		if not p7 then
			return nil
		end

		local Field = p7:FindFirstChild("Field")

		if Field then
			return Field
		end

		return p7:FindFirstChild("Field", true)
	end
	local function v86(p8)
		if p8 then
			return p8:FindFirstChild("InvisWall", true)
		end

		return nil
	end
	local function v87()
		local v88 = v78()
		local v89 = v84(v88)
		local v90 = v86(v89)
		local v91 = v89 or v88

		if t7.map == v88 and t7.field == v89 and t7.invisWall == v90 and t7.params then
			return
		end

		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Include
		raycastParams.FilterDescendantsInstances = v91 and { v91 } or {}
		raycastParams.IgnoreWater = true
		t7.map = v88
		t7.field = v89
		t7.invisWall = v90
		t7.params = raycastParams
		t7.wallParams = nil
	end
	local function v93()
		v87()

		return t7.params
	end
	local function v94()
		v87()

		local invisWall = t7.invisWall

		if not invisWall or not invisWall:IsDescendantOf(workspace) then
			t7.invisWall = nil
			t7.wallParams = nil

			return nil
		end

		if t7.wallParams then
			return t7.wallParams
		end

		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Include
		raycastParams.FilterDescendantsInstances = { invisWall }
		raycastParams.IgnoreWater = true
		t7.wallParams = raycastParams

		return raycastParams
	end

	v67 = function(p9, p10, p11)
		local v97 = v39(p10)

		if v97.Magnitude < 0.05 then
			return nil
		end

		local v98 = v94()

		if not v98 then
			return nil
		end

		local Unit = v97.Unit
		local vector3 = Vector3.new(p9.X, p9.Y + 2.5, p9.Z)

		return workspace:Raycast(vector3, Unit * p11, v98)
	end

	local function v101(p12, p13)
		if not v78() then
			return true
		end

		local v102 = v93()

		if not (v102 and #v102.FilterDescendantsInstances ~= 0) then
			return false
		end

		local hit = workspace:Raycast(Vector3.new(p12.X, math.max(p13 + 12, p12.Y + 10), p12.Z), Vector3.new(0, -(t2.edgeRayHeight + t2.edgeRayDepth), 0), v102)

		return hit ~= nil and hit.Normal.Y >= 0.35
	end
	local function v104(p14, p15)
		return v101(p14, p15)
	end

	v68 = function()
		if t4.a then
			if t4.b then
				return (t4.a.center + t4.b.center) * 0.5
			end
		end

		if t4.a then
			return t4.a.center
		end

		if t4.b then
			return t4.b.center
		end

		return nil
	end
	v69 = function(p16, p17, p18)
		local v105 = v39(p17)

		if v105.Magnitude < 0.05 then
			return 0
		end

		local Unit = v105.Unit
		local vector3 = Vector3.new(-Unit.Z, 0, Unit.X)
		local n3 = 0

		if v104(p16 + Unit * 6, p18) then
			n3 += 2
		end

		if v104(p16 + Unit * 14, p18) then
			n3 += 2
		end

		if v104(p16 + Unit * 24, p18) then
			n3 += 1
		end

		if v104(p16 + Unit * 14 + vector3 * 3, p18) then
			n3 += 1
		end

		if v104(p16 + Unit * 14 - vector3 * 3, p18) then
			n3 += 1
		end

		return n3
	end

	local function v109(p19, p20)
		local t8 = {
			Vector3.new(1, 0, 0),
			Vector3.new(-1, 0, 0),
			Vector3.new(0, 0, 1),
			Vector3.new(0, 0, -1)
		}
		local vector3 = Vector3.zero
		local n4 = 0

		for _, v in ipairs(t8) do
			if v67(p19, v, 9) or not v104(p19 + v * 7, p20) then
				vector3 += v
				n4 += 1
			end
		end

		if n4 == 0 or vector3.Magnitude < 0.05 then
			return Vector3.zero
		end

		local v115 = v39(-vector3)

		if v115.Magnitude < 0.05 then
			return Vector3.zero
		end

		local Unit = v115.Unit

		if v69(p19, Unit, p20) < 3 then
			return Vector3.zero
		end

		return Unit
	end

	v70 = function(p21, p22, p23, p24)
		local v117 = v39(p22)

		if v117.Magnitude < 0.05 then
			return false
		end

		local Unit = v117.Unit

		if v67(p21, Unit, math.max(8, p24)) then
			return false
		end

		local v119 = v69(p21, Unit, p23)

		if p24 <= 14 then
			return v119 >= 4
		end

		return v119 >= 5
	end

	local function v120(p25, p26, p27)
		local v121 = v39(p26)

		if v121.Magnitude < 0.05 then
			return true
		end

		local Unit = v121.Unit

		return not v70(p25, Unit, p27, t2.edgeLookAhead) or not v70(p25, Unit, p27, t2.edgeSecondLookAhead)
	end

	v71 = function(p28, p29)
		local v123 = math.rad(p29)
		local v124 = math.cos(v123)
		local v125 = math.sin(v123)

		return Vector3.new(p28.X * v124 - p28.Z * v125, 0, p28.X * v125 + p28.Z * v124)
	end
	v72 = function(p30, p31, p32, p33)
		local v126 = v39(p31)

		if v126.Magnitude < 0.05 then
			return Vector3.zero, false
		end

		local Unit = v126.Unit
		local now = os.clock()

		if t3.edgeCheckPosition and t3.edgeCheckDirection.Magnitude > 0.05 and now - t3.edgeCheckAt < 0.055 and v39(p30 - t3.edgeCheckPosition).Magnitude < 2.5 then
			if t3.edgeCheckDirection:Dot(Unit) > 0.96 and t3.edgeCheckGoal.Magnitude > 0.05 and v39(p32 - t3.edgeCheckGoal).Magnitude < 8 then
				return t3.edgeDirection, t3.edgeRisk
			end
		end

		local v129 = v109(p30, p33)
		local v130 = v120(p30, Unit, p33)
		local v131 = v129.Magnitude > 0.05 and v129:Dot(Unit) < 0.35

		t3.edgeCheckAt = now
		t3.edgeCheckPosition = p30
		t3.edgeCheckDirection = Unit
		t3.edgeCheckGoal = v39(p32)

		if not v130 and not v131 then
			t3.edgeDirection = Unit
			t3.edgeRisk = false

			return Unit, false
		end

		local v132 = v39(p32 - p30)
		local Unit2

		if v132.Magnitude < 0.05 then
			Unit2 = Unit
		else
			Unit2 = v132.Unit
		end

		local Unit3 = v129

		if Unit3.Magnitude < 0.05 then
			local v135 = v68()

			if v135 then
				Unit3 = v39(v135 - p30)

				if Unit3.Magnitude > 0.05 then
					Unit3 = Unit3.Unit
				end
			end
		end

		local t9 = {}

		local function v137(p34)
			local v138 = v39(p34)

			if v138.Magnitude < 0.05 then
				return
			end

			local Unit4 = v138.Unit

			for _, v in ipairs(t9) do
				if v:Dot(Unit4) > 0.985 then
					return
				end
			end

			t9[#t9 + 1] = Unit4
		end

		v137(Unit3)
		v137(Unit2)
		v137(Unit)

		local v142 = Unit3.Magnitude > 0.05 and Unit3 or Unit

		for _, v in ipairs({
			-35,
			35,
			-70,
			70,
			90,
			-90,
			135,
			-135,
			180
		}) do
			v137(v71(v142, v))
		end

		local v145
		local v146 = -math.huge

		for _, v in ipairs(t9) do
			local v149 = v69(p30, v, p33)

			if v149 >= 6 then
				local v150 = v149 * 4.5 + v:Dot(Unit2) * 5

				if Unit3.Magnitude > 0.05 then
					v150 += v:Dot(Unit3) * (v131 and 10 or 5)
				end

				if v:Dot(Unit) > 0 then
					v150 += 2
				end

				if v146 < v150 then
					v146 = v150
					v145 = v
				end
			end
		end

		if v145 then
			t3.edgeDirection = v145
			t3.edgeRisk = true
			t3.edgeRecoveryAt = now

			return v145, true
		end

		if not (Unit3.Magnitude > 0.05) then
			t3.edgeDirection = -Unit
			t3.edgeRisk = true
			t3.edgeRecoveryAt = now

			return -Unit, true
		end

		t3.edgeDirection = Unit3
		t3.edgeRisk = true
		t3.edgeRecoveryAt = now

		return Unit3, true
	end

	local function v151(p35, p36)
		for _, v in ipairs(p36) do
			local v154 = p35:FindFirstChild(v)

			if v154 then
				return v154
			end
		end

		for _, descendant in ipairs(p35:GetDescendants()) do
			local v157 = descendant.Name:lower()

			for _, v in ipairs(p36) do
				if v157 == v:lower() then
					return descendant
				end
			end
		end

		return nil
	end
	local function v160(p37)
		if not p37 then
			return nil
		end

		local vector3 = Vector3.new(math.huge, math.huge, math.huge)
		local vector32 = Vector3.new(-math.huge, -math.huge, -math.huge)
		local u163 = false

		local function v164(p38)
			local Position = p38.Position
			local v166 = p38.Size * 0.5

			vector3 = Vector3.new(math.min(vector3.X, Position.X - v166.X), math.min(vector3.Y, Position.Y - v166.Y), math.min(vector3.Z, Position.Z - v166.Z))
			vector32 = Vector3.new(math.max(vector32.X, Position.X + v166.X), math.max(vector32.Y, Position.Y + v166.Y), math.max(vector32.Z, Position.Z + v166.Z))
			u163 = true
		end

		if p37:IsA("BasePart") then
			v164(p37)
		end

		for _, descendant in ipairs(p37:GetDescendants()) do
			if descendant:IsA("BasePart") then
				v164(descendant)
			end
		end

		if not u163 then
			return nil
		end

		return vector3, vector32
	end
	local function v169(p39)
		local v170, v171 = v160(p39)

		if v170 then
			return {
				instance = p39,
				name = p39.Name,
				min = v170,
				max = v171,
				center = (v170 + v171) * 0.5
			}
		end

		return nil
	end

	v73 = function()
		local v172 = v78()

		if t4.cached then
			if t4.map == v172 and t4.a and t4.b and t4.a.instance and t4.a.instance.Parent and t4.b.instance and t4.b.instance.Parent then
				return
			end
		end

		t4.map = v172
		t4.a = nil
		t4.b = nil
		t4.cached = true

		local Field = v172 and v172:FindFirstChild("Field")

		if not Field then
			return
		end

		local v174 = v151(Field, {
			"SafezoneASide",
			"SafeZoneASide"
		})
		local v175 = v151(Field, {
			"SafezoneBSide",
			"SafeZoneBSide"
		})

		t4.a = v169(v174)
		t4.b = v169(v175)
	end
	v74 = function(p40, p41)
		if p41 then
			return p40.X >= p41.min.X and p40.X <= p41.max.X and p40.Z >= p41.min.Z and p40.Z <= p41.max.Z and p40.Y >= p41.min.Y - 8 and p40.Y <= p41.max.Y + 8
		end

		return false
	end
	v75 = function(p42)
		if v74(p42, t4.a) then
			return t4.a
		end

		if v74(p42, t4.b) then
			return t4.b
		end

		return nil
	end

	local function v176(p43, p44)
		if not p43 then
			return Vector3.zero
		end

		local vector3 = p44 and v39(p43.center - p44.center)

		vector3 = vector3 or Vector3.zero

		if vector3.Magnitude > 0.05 then
			local v178 = math.abs(vector3.X)

			if math.abs(vector3.Z) <= v178 then
				return Vector3.new(vector3.X >= 0 and 1 or -1, 0, 0)
			end

			return Vector3.new(0, 0, vector3.Z >= 0 and 1 or -1)
		end

		if p43.instance then
			if p43.instance:IsA("BasePart") then
				local v179 = v39(p43.instance.CFrame.LookVector)

				if v179.Magnitude > 0.05 then
					local v180 = math.abs(v179.X)

					if math.abs(v179.Z) <= v180 then
						return Vector3.new(v179.X >= 0 and 1 or -1, 0, 0)
					end

					return Vector3.new(0, 0, v179.Z >= 0 and 1 or -1)
				end
			end
		end

		return Vector3.zero
	end
	local function v181(p45, p46)
		if not p45 then
			return 0
		end

		local v182 = p45.max - p45.min
		local v183 = math.abs(p46.X)

		if math.abs(p46.Z) <= v183 then
			return math.abs(v182.X) * 0.5
		end

		return math.abs(v182.Z) * 0.5
	end
	local function v184(p47, p48, p49)
		if not p47 then
			return nil
		end

		local v185 = v176(p47, p48)
		local v186 = v181(p47, v185)
		local v187 = math.min(t2.safezoneEdgeMargin, math.max(0, v186 - 0.75))
		local v188 = math.min(math.max(0, v186 - v187), v186 * t2.safezoneDepthRatio)
		local v189 = math.min(v187, math.max(0, (p47.max.X - p47.min.X) * 0.5 - 0.75))
		local v190 = math.min(v187, math.max(0, (p47.max.Z - p47.min.Z) * 0.5 - 0.75))

		for _, v in ipairs({
			t2.safezoneDepthRatio,
			0.46,
			0.4,
			0.34
		}) do
			local v193 = p47.center + v185 * math.min(math.max(0, v186 - v187), v186 * v)
			local vector3 = Vector3.new(math.clamp(v193.X, p47.min.X + v189, p47.max.X - v189), p49, math.clamp(v193.Z, p47.min.Z + v190, p47.max.Z - v190))

			if v70(vector3, v185, p49, 6) and v70(vector3, -v185, p49, 4) then
				return vector3
			end
		end

		local v195 = p47.center + v185 * v188

		return Vector3.new(math.clamp(v195.X, p47.min.X + v189, p47.max.X - v189), p49, math.clamp(v195.Z, p47.min.Z + v190, p47.max.Z - v190))
	end
	local function v196(p50, p51, p52)
		if not p51 or not v74(p50, p51) then
			return false
		end

		local v197 = v176(p51, p52)

		if v197.Magnitude < 0.05 then
			return false
		end

		local v198 = v181(p51, v197)
		local v199 = math.min(t2.safezoneEdgeMargin, math.max(0, v198 - 0.75))

		if p50.X >= p51.min.X + v199 and p50.X <= p51.max.X - v199 and p50.Z >= p51.min.Z + v199 and p50.Z <= p51.max.Z - v199 then
			return v39(p50 - p51.center):Dot(v197) >= math.min(math.max(0, v198 - v199), v198 * t2.safezoneValidationRatio) and v104(p50, p50.Y)
		end

		return false
	end
	local function v200(p53, p54)
		if p53 then
			return Vector3.new(p53.center.X, p54, p53.center.Z)
		end

		return nil
	end
	local function v201(p55, p56, p57)
		local v202 = v74(p55, p56)
		local v203 = v74(p55, p57)

		if v202 and not v203 then
			return p56
		end

		if v203 and not v202 then
			return p57
		end

		return v39(p55 - p56.center).Magnitude <= v39(p55 - p57.center).Magnitude and p56 or p57
	end
	local function v204(p58)
		v73()

		local a = t4.a
		local b = t4.b

		if not a or not b then
			t3.routeActive = false
			t3.routeComplete = false
			t3.routeStartSide = nil
			t3.routeTargetSide = nil
			t3.routeCompletePosition = nil
			t3.routeCompleteAt = -math.huge
			t3.goalSide = nil
			t3.goal = nil

			return nil, nil
		end

		local v207 = v201(p58, a, b)
		local v208 = v207 == a and b or a

		t3.routeActive = true
		t3.routeComplete = false
		t3.routeStartSide = v207.name
		t3.routeTargetSide = v208.name
		t3.routeCompletePosition = nil
		t3.routeCompleteAt = -math.huge
		t3.goalSide = v208.name
		t3.goal = v184(v208, v207, p58.Y) or v200(v208, p58.Y)
		t3.safeCheckAt = -math.huge
		t3.safeCheckPosition = nil

		return t3.goal, v208
	end

	v76 = function(p59)
		v73()

		local a = t4.a
		local b = t4.b

		if not a or not b then
			t3.goal = nil
			t3.goalSide = nil
			t3.routeActive = false
			t3.routeComplete = false
			t3.routeStartSide = nil
			t3.routeTargetSide = nil
			t3.routeCompletePosition = nil
			t3.routeCompleteAt = -math.huge

			return nil, nil
		end

		if not t3.routeActive or not t3.routeTargetSide then
			return v204(p59)
		end

		if t3.routeComplete then
			return nil, nil
		end

		local now = os.clock()

		if not t3.safeCheckPosition or now - t3.safeCheckAt >= 0.08 or v39(p59 - t3.safeCheckPosition).Magnitude >= 2 then
			t3.safeCheckAt = now
			t3.safeCheckPosition = p59
			t3.safeCheckA = v196(p59, a, b)
			t3.safeCheckB = v196(p59, b, a)
		end

		local v212 = t3.routeTargetSide == a.name and a or b
		local v213 = v212 == a and b or a

		if v212 == a and t3.safeCheckA or v212 == b and t3.safeCheckB then
			t3.routeComplete = true
			t3.routeCompletePosition = p59
			t3.routeCompleteAt = now
			t3.goal = nil
			t3.goalSide = v212.name

			return nil, v212
		end

		t3.goalSide = v212.name

		if t3.goal then
			t3.goal = Vector3.new(t3.goal.X, p59.Y, t3.goal.Z)
		else
			t3.goal = v184(v212, v213, p59.Y) or v200(v212, p59.Y)
		end

		return t3.goal, v212
	end
	v77 = function(p60)
		v73()

		local a = t4.a
		local b = t4.b

		if not a or not b then
			return nil
		end

		local v216

		if t3.routeTargetSide == a.name then
			v216 = a
		elseif t3.routeTargetSide == b.name then
			v216 = b
		elseif t3.goalSide == a.name then
			v216 = a
		elseif t3.goalSide == b.name then
			v216 = b
		elseif not v74(p60, a) or v74(p60, b) then
			if not v74(p60, b) or v74(p60, a) then
				v216 = b
			else
				v216 = a
			end
		else
			v216 = b
		end

		local v217 = v184
		local v218 = v216
		local v219 = v216 == a

		return v217(v218, v219 and b or a, p60.Y) or v200(v216, p60.Y)
	end
end

local v220, v221, v222

do
	local function v223(p61)
		local v224 = p61.Name:lower()
		local isBasePart = p61:IsA("BasePart")

		if isBasePart then
			isBasePart = v224:sub(1, 4) == "gem_" or v224 == "gem" or v224 == "gems" or v224:find("gempickup", 1, true) ~= nil
		end

		return isBasePart
	end
	local function v226(p62, p63)
		if p62 - t3.gemScanAt < t2.gemScanInterval then
			return
		end

		t3.gemScanAt = p62

		local LocalRunnerGems = workspace:FindFirstChild("LocalRunnerGems")
		local v228
		local v229

		if LocalRunnerGems then
			for _, child in ipairs(LocalRunnerGems:GetChildren()) do
				if v223(child) and child.Parent then
					local Magnitude = v39(child.Position - p63).Magnitude
					local v233 = t3.gemIgnored[child]

					if Magnitude <= t2.gemMaxDistance and (not v233 or v233 <= p62) and (not v229 or Magnitude < v229) then
						v228 = child
						v229 = Magnitude
					end
				end
			end
		end

		if not v228 then
			local Gems = workspace:FindFirstChild("Gems") or workspace:FindFirstChild("Gem")

			if Gems then
				for _, descendant in ipairs(Gems:GetDescendants()) do
					if v223(descendant) and descendant.Parent then
						local Magnitude = v39(descendant.Position - p63).Magnitude
						local v238 = t3.gemIgnored[descendant]

						if Magnitude <= t2.gemMaxDistance then
							if v238 then
								if not (v238 <= p62) then
									continue
								end
							end

							if not v229 or Magnitude < v229 then
								v228 = descendant
								v229 = Magnitude
							end
						end
					end
				end
			end
		end

		t3.gemTarget = v228
	end
	local function v239(p64)
		local v240
		local v241

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer and player.Parent then
				local Character = player.Character
				local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

				if HumanoidRootPart and Character:GetAttribute("RescueAvailable") == true and Character:GetAttribute("Ragdolled") == true then
					local attribute = Character:GetAttribute("RescueHelperId")

					if attribute == nil or attribute == LocalPlayer.UserId then
						local Magnitude = v39(HumanoidRootPart.Position - p64).Magnitude

						if Magnitude <= t2.reviveMaxDistance and (not v241 or Magnitude < v241) then
							v240 = player
							v241 = Magnitude
						end
					end
				end
			end
		end

		return v240
	end

	v220 = function()
		if t3.reviveTarget and t3.reviveStarted then
			pcall(function()
				RescueEvent:FireServer("Cancel", t3.reviveTarget.UserId)
			end)
		end

		t3.reviveTarget = nil
		t3.reviveStarted = false
		t3.reviveStartAt = 0
	end

	local function v248(p65)
		local v249 = v43()
		local v250 = p65 and v43(p65)

		if not v249 or not v250 then
			return false
		end

		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		raycastParams.FilterDescendantsInstances = {
			v249.Parent,
			v250.Parent
		}
		raycastParams.RespectCanCollide = true

		local ok, result = pcall(function()
			return workspace:Raycast(v249.Position, v250.Position - v249.Position, raycastParams)
		end)
		local v254 = ok and result == nil

		return v254
	end
	local function v255(p66, p67)
		if not t2.autoRevive then
			v220()

			return nil
		end

		local reviveTarget = t3.reviveTarget
		local v257 = reviveTarget and v43(reviveTarget)
		local ok = not reviveTarget or not reviveTarget.Parent or not v257

		if not ok then
			ok = reviveTarget.Character:GetAttribute("RescueAvailable") ~= true
		end

		local ok2 = ok

		if not ok2 then
			ok2 = reviveTarget.Character:GetAttribute("Ragdolled") ~= true
		end

		if ok2 then
			v220()
			reviveTarget = nil
		end

		if not reviveTarget then
			reviveTarget = v239(p67)

			if not reviveTarget then
				return nil
			end

			t3.reviveTarget = reviveTarget
		end

		local v260 = v43(reviveTarget)

		if not v260 then
			v220()

			return nil
		end

		t3.goalMode = "Revive"

		local Magnitude = v39(v260.Position - p67).Magnitude

		if math.max(v22, t2.reviveMaxDistance) < Magnitude then
			v220()

			return nil
		end

		if Magnitude <= v22 then
			if not t3.reviveStarted and p66 < t3.reviveStartAt then
				return v260.Position
			end

			if v248(reviveTarget) then
				if not t3.reviveStarted then
					t3.reviveStarted = true
					t3.reviveStartAt = p66
					pcall(function()
						RescueEvent:FireServer("Begin", reviveTarget.UserId)
					end)
				elseif v24 <= p66 - t3.reviveStartAt then
					pcall(function()
						RescueEvent:FireServer("Finish", reviveTarget.UserId)
					end)
					t3.reviveStarted = false
					t3.reviveStartAt = p66 + v25 + 0.5
				end
			end
		elseif t3.reviveStarted then
			v220()
		end

		return v260.Position
	end
	local function v262(p68)
		if p68 - t3.catcherCacheAt < 0.12 then
			return
		end

		t3.catcherCacheAt = p68

		local catchers = t3.catchers

		table.clear(catchers)

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer and player.Parent then
				if player:GetAttribute("GameRole") == "Catcher" and player:GetAttribute("RunState") == "Active" then
					local Character = player.Character
					local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
					local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

					if Humanoid and Humanoid.Health > 0 and HumanoidRootPart and Character:GetAttribute("Ragdolled") ~= true and Character:GetAttribute("MovementLocked") ~= true then
						catchers[#catchers + 1] = player
					end
				end
			end
		end
	end

	v221 = function(p69, p70)
		if p69 - t3.threatAt < 0.045 then
			return t3.threats
		end

		t3.threatAt = p69
		table.clear(t3.threats)

		local v269 = v43()
		local vector3 = v269 and v39(v269.AssemblyLinearVelocity) or Vector3.zero
		local v271 = math.max(v56(), 1)

		if vector3.Magnitude < 3 and t3.path.Magnitude > 0.05 then
			vector3 = t3.path.Unit * v271
		end

		local n5 = 0

		pcall(function()
			n5 = workspace:GetServerTimeNow()
		end)

		for _, catcher in ipairs(t3.catchers) do
			local v275 = v43(catcher)

			if v275 then
				local v276 = v39(v275.Position)
				local v277 = v276 - p70
				local Magnitude = v277.Magnitude

				if Magnitude <= 105 then
					local v279 = v39(v275.AssemblyLinearVelocity)
					local v280 = t3.threatHistory[catcher]

					if not v280 then
						v280 = {
							position = v276,
							velocity = v279,
							time = p69
						}
						t3.threatHistory[catcher] = v280
					end

					local v281 = p69 - v280.time
					local vector32 = Vector3.zero

					if v281 > 0.025 and v281 < 0.25 then
						vector32 = (v279 - v280.velocity) / v281

						if vector32.Magnitude > 70 then
							vector32 = vector32.Unit * 70
						end
					end

					v280.position = v276
					v280.velocity = v279
					v280.time = p69

					local v283 = v276 - p70
					local v284 = v279 - vector3
					local v285 = v284:Dot(v284)
					local n6 = 0

					if v285 > 0.25 then
						n6 = math.clamp(-v283:Dot(v284) / v285, 0, 1.8)
					end

					local v287 = math.clamp(math.clamp(t2.predictionTime + t3.ping * 0.85, 0.28, 1.15) * math.clamp(v279.Magnitude / math.max(v271, 1), 0.65, 1.25), 0.28, 1.15)
					local Character = catcher.Character
					local v289 = Character and Character:GetAttribute("TackleActive") == true
					local attribute = Character and Character:GetAttribute("TackleDirection")

					if typeof(attribute) ~= "Vector3" then
						attribute = Vector3.zero
					end

					local Unit = v39(attribute)

					if Unit.Magnitude < 0.05 then
						Unit = v279
					end

					if Unit.Magnitude < 0.05 then
						Unit = v39(v275.CFrame.LookVector)
					end

					if Unit.Magnitude > 0.05 then
						Unit = Unit.Unit
					end

					if v289 then
						v287 = math.min(1.8, v287 + 0.32)
					end

					local v292 = math.max(8, tonumber(ContactCatchConfig.MinForward) or 0)
					local max = math.max
					local n7 = 0
					local v295 = v292 + max(n7, tonumber(ContactCatchConfig.HandRadius) or 0) + math.max(n7, tonumber(ContactCatchConfig.ContactPadding) or 0) + math.max(n7, tonumber(ContactCatchConfig.RunnerRadius) or 0)

					if v289 then
						v295 += 8 + math.min(tonumber(Character:GetAttribute("TackleReach")) or 0, 8)
					elseif v271 * 0.8 < v279.Magnitude then
						v295 += 2
					end

					local n8 = 0

					if Magnitude > 0.05 then
						n8 = math.max(0, v279:Dot(-v277.Unit))
					end

					local huge = math.huge

					if n8 > 0.5 then
						huge = math.max(0, (Magnitude - v295) / n8)
					elseif Magnitude <= v295 then
						huge = 0
					end

					local v298 = math.min(n6, v287)

					if huge < v298 then
						v298 = huge
					end

					local v299 = v276 + v279 * v298 + vector32 * (0.5 * v298 * v298)
					local v300 = p70 + vector3 * v298
					local Magnitude2 = v39(v299 - v300).Magnitude
					local v302 = v276 + v279 * v287 + vector32 * (0.5 * v287 * v287)

					if v289 and Unit.Magnitude > 0.05 then
						local v303 = tonumber(Character:GetAttribute("TackleDuration")) or 0.45
						local v304 = tonumber(Character:GetAttribute("TackleStartedAt")) or 0
						local v305 = math.clamp(v303 - (n5 > 0 and math.max(0, n5 - v304) or 0), 0, v287)
						local v306 = math.max(v279.Magnitude, v271 * 2.2)

						v302 = v276 + Unit * math.min(v306 * v305, v295 + 18)
						v299 = v276 + Unit * math.min(v306 * math.min(v298, v305), v295 + 18)
						Magnitude2 = v39(v299 - v300).Magnitude
					end

					local v307 = huge <= math.min(v287 + 0.04, 0.72) or Magnitude2 <= v295 * 1.35 or v289 and Magnitude2 <= v295 * 2.15
					local v308 = n8 >= math.max(6.5, v271 * 0.34) and Magnitude <= 50

					t3.threats[#t3.threats + 1] = {
						player = catcher,
						root = v275,
						position = v276,
						velocity = v279,
						acceleration = vector32,
						distance = Magnitude,
						closing = n8,
						predicted = v302,
						intercept = v299,
						interceptRunner = v300,
						interceptTime = math.max(0, v298),
						interceptGap = Magnitude2,
						danger = v295,
						tackle = v289,
						collisionRisk = v307,
						preTackle = v308,
						timeToDanger = huge
					}
				end
			end
		end

		table.sort(t3.threats, function(p71, p72)
			if p71.collisionRisk ~= p72.collisionRisk then
				return p71.collisionRisk
			end

			if p71.timeToDanger ~= p72.timeToDanger then
				return p71.timeToDanger < p72.timeToDanger
			end

			if p71.tackle ~= p72.tackle then
				return p71.tackle
			end

			if p71.interceptGap == p72.interceptGap then
				return p71.distance < p72.distance
			end

			return p71.interceptGap < p72.interceptGap
		end)

		for k, v in pairs(t3.threatHistory) do
			if not k.Parent or p69 - v.time > 1.2 then
				t3.threatHistory[k] = nil
			end
		end

		return t3.threats
	end

	local function v311(p73, p74)
		local v312 = math.rad(p74)
		local v313 = math.cos(v312)
		local v314 = math.sin(v312)

		return Vector3.new(p73.X * v313 - p73.Z * v314, 0, p73.X * v314 + p73.Z * v313)
	end
	local function v315(p75, p76, p77)
		if p76.Magnitude < 0.05 then
			return -math.huge
		end

		local Unit = p76.Unit
		local v317 = math.max(v56(), 1)
		local huge = math.huge
		local v319, v320, v321 = ipairs({
			0.1,
			0.22,
			0.36,
			0.52,
			0.7,
			0.9
		})
		local v322 = geniter(v319, v320, v321)

		while true do
			local v323 = table.pack(v322())

			if not v323[1] then
				break
			end

			local v324 = v323[3]

			while true do
				local v325 = p75 + Unit * v317 * v324
				local v326, v327, v328 = ipairs(p77)
				local v329 = geniter(v326, v327, v328)
				local v330 = table.pack(v329())

				if not v330[1] then
					break
				end

				local v331 = v330[3]

				while true do
					local v332

					if v331.tackle and v39(v331.intercept - v331.position).Magnitude > 0.05 then
						local Unit2 = v39(v331.intercept - v331.position).Unit
						local v334 = math.min(v324, math.max(v331.interceptTime, 0.12))

						v332 = v331.position + Unit2 * math.min(math.max(v331.velocity.Magnitude, v317 * 2.2) * v334, v331.danger + 18)
					else
						v332 = v331.position + v331.velocity * v324 + v331.acceleration * (0.5 * v324 * v324)
					end

					local v335 = v39(v325 - v332).Magnitude - v331.danger

					if v335 < huge then
						huge = v335
					end

					local v336 = table.pack(v329())

					if not v336[1] then
						break
					end

					v331 = v336[3]
				end

				local v337 = table.pack(v322())

				if v337[1] then
					v324 = v337[3]

					continue
				end

				return huge
			end
		end

		return huge
	end
	local function v338(p78, p79)
		local v339 = v39(p79)

		if v339.Magnitude < 0.05 then
			return
		end

		local Unit = v339.Unit

		for _, v in ipairs(p78) do
			if v:Dot(Unit) > 0.985 then
				return
			end
		end

		p78[#p78 + 1] = Unit
	end
	local function v343(p80, p81)
		v73()

		local a = t4.a
		local b = t4.b

		if not a or not b then
			return nil, nil, nil
		end

		local v346 = v39(b.center - a.center)

		if v346.Magnitude < 0.05 then
			return nil, nil, nil
		end

		local v347 = math.abs(v346.X)
		local vector3

		if math.abs(v346.Z) <= v347 then
			vector3 = Vector3.new(v346.X >= 0 and 1 or -1, 0, 0)
		else
			local vector3New = Vector3.new

			vector3 = vector3New(0, 0, v346.Z >= 0 and 1 or -1)
		end

		local v350 = v39(p81 - p80)

		if v350.Magnitude > 0.05 and vector3:Dot(v350) < 0 then
			vector3 = -vector3
		end

		return vector3, Vector3.new(-vector3.Z, 0, vector3.X), (a.center + b.center) * 0.5
	end
	local function v351()
		t3.corridorActive = false
		t3.corridorGoal = Vector3.zero
		t3.corridorCenter = Vector3.zero
		t3.corridorAxis = Vector3.zero
		t3.corridorGapWidth = 0
		t3.corridorStartedAt = -math.huge
	end
	local function v352(p82, p83, p84, p85)
		if not t2.corridorEnabled or #p84 < 2 then
			v351()

			return nil
		end

		local v353, v354, v355 = v343(p82, p83)

		if not v353 then
			v351()

			return nil
		end

		local v356 = (v355 - p82):Dot(v353)

		if not (v356 < -12) then
			if not (t2.corridorApproachDistance < v356) then
				local v357 = v355:Dot(v354)
				local t10 = {}

				for _, v in ipairs(p84) do
					local v361 = math.abs((v.position - v355):Dot(v353))
					local v362 = (v.position - v355):Dot(v354)

					if v361 <= t2.corridorCenterRange and v.distance <= 100 then
						t10[#t10 + 1] = {
							threat = v,
							lateral = v362,
							buffer = math.clamp(v.danger * 0.38, 2.25, 5.25)
						}
					end
				end

				if #t10 < 2 then
					if not t3.corridorActive or not (p85 - t3.corridorStartedAt <= t2.corridorLockTime) then
						v351()

						return nil
					end

					return t3.corridorGoal
				end

				table.sort(t10, function(p86, p87)
					return p86.lateral < p87.lateral
				end)

				local center
				local corridorGapWidth = -math.huge
				local v365 = -math.huge
				local huge = math.huge
				local v367 = -math.huge

				for _, v in ipairs(t10) do
					huge = math.min(huge, v.lateral - v.buffer)
					v367 = math.max(v367, v.lateral + v.buffer)
				end

				local t11 = {}

				for i = 1, #t10 - 1 do
					local v372 = t10[i].lateral + t10[i].buffer
					local v373 = t10[i + 1].lateral - t10[i + 1].buffer

					if v372 < v373 then
						t11[#t11 + 1] = {
							left = v372,
							right = v373,
							center = (v372 + v373) * 0.5
						}
					end
				end

				local v374 = math.min(huge - 9, v357 - 28)
				local v375 = math.max(v367 + 9, v357 + 28)

				if v374 < t10[1].lateral - t10[1].buffer then
					t11[#t11 + 1] = {
						left = v374,
						right = t10[1].lateral - t10[1].buffer,
						center = (v374 + t10[1].lateral - t10[1].buffer) * 0.5
					}
				end

				if t10[#t10].lateral + t10[#t10].buffer < v375 then
					t11[#t11 + 1] = {
						left = t10[#t10].lateral + t10[#t10].buffer,
						right = v375,
						center = (t10[#t10].lateral + t10[#t10].buffer + v375) * 0.5
					}
				end

				for _, v in ipairs(t11) do
					local v378 = v.right - v.left

					if t2.corridorMinWidth <= v378 then
						local v379 = v.center - v357
						local v380 = v355 + v354 * v379
						local v381 = v380 + v353 * t2.corridorPassDistance
						local v382 = v315(p82, v39(v380 - v353 * math.min(12, math.max(6, v356 * 0.15)) - p82), p84)
						local v383 = v315(p82, v39(v381 - p82), p84)
						local v384 = v70(v380 - v353 * 4, v353, p82.Y, 8)
						local v385 = v378 * 2.8 + (1 - math.min(math.abs(v379) / 28, 1)) * 6 + math.min(v383, 15) * 1.4 + math.min(v382, 10)
						local v386

						if v384 then
							v386 = v385 + 4
						else
							v386 = v385 - 6
						end

						if v383 < -1.5 or v382 < -1.5 then
							v386 -= 20
						end

						if v365 < v386 then
							v365 = v386
							center = v.center
							corridorGapWidth = v378
						end
					end
				end

				if not center then
					if t3.corridorActive and p85 - t3.corridorStartedAt <= t2.corridorLockTime then
						local v387 = (p82 - t3.corridorCenter):Dot(t3.corridorAxis)

						if v387 > -8 and v387 < t2.corridorPassDistance + 10 then
							return t3.corridorGoal
						end
					end

					v351()

					return nil
				end

				if t3.corridorActive then
					local v388 = t3.corridorAxis:Dot(v353) > 0.98
					local v389 = math.abs((t3.corridorCenter - v355):Dot(v354) - (center - v357)) <= 5
					local v390 = (p82 - t3.corridorCenter):Dot(t3.corridorAxis)

					if v388 and v389 and v390 > -10 and v390 < t2.corridorPassDistance + 12 then
						return t3.corridorGoal
					end
				end

				local corridorCenter = v355 + v354 * (center - v357)
				local v392 = corridorCenter + v353 * t2.corridorPassDistance

				t3.corridorActive = true
				t3.corridorGoal = Vector3.new(v392.X, p82.Y, v392.Z)
				t3.corridorCenter = corridorCenter
				t3.corridorAxis = v353
				t3.corridorGapWidth = corridorGapWidth
				t3.corridorStartedAt = p85

				return t3.corridorGoal
			end
		end

		v351()

		return nil
	end
	local function v393(p88, p89, p90)
		local v394 = v39(p89 - p88)

		if v394.Magnitude < 0.05 then
			return Vector3.zero
		end

		local Unit = v394.Unit
		local t12 = {}

		if t3.sideGapDirection.Magnitude > 0.05 and os.clock() < t3.sideGapUntil then
			v338(t12, t3.sideGapDirection)
		end

		v338(t12, Unit)

		for _, v in ipairs({
			12,
			-12,
			24,
			-24,
			38,
			-38,
			52,
			-52,
			70,
			-70,
			90,
			-90
		}) do
			v338(t12, v311(Unit, v))
		end

		local v399 = Unit
		local v400 = -math.huge

		for _, v in ipairs(t12) do
			local v403 = v:Dot(Unit)

			if v403 >= -0.05 then
				local v404 = v315(p88, v, p90)
				local v405 = v403 * 8 + math.min(v404, 16) * 2.2

				if v404 < 0 then
					v405 -= math.abs(v404) * 16
				elseif v404 < 4 then
					v405 -= (4 - v404) * 7
				end

				if v400 < v405 then
					v400 = v405
					v399 = v
				end
			end
		end

		return v399.Unit
	end
	local function v406(p91, p92, p93)
		if not t2.sideGapEnabled or #p93 == 0 then
			return nil, nil, -math.huge
		end

		local v407 = v39(p92)

		if v407.Magnitude < 0.05 then
			return nil, nil, -math.huge
		end

		local Unit = v407.Unit
		local vector3 = Vector3.new(-Unit.Z, 0, Unit.X)
		local v410
		local huge = math.huge

		for _, v in ipairs(p93) do
			local v414 = v39(v.predicted - p91)

			if v414.Magnitude > 0.05 then
				local v415 = v414:Dot(Unit)
				local v416 = math.abs(v414:Dot(vector3))

				if v415 > 0 and v415 <= 34 and v416 <= 16 and v.distance < huge then
					v410 = v
					huge = v.distance
				end
			end
		end

		if not v410 then
			return nil, nil, -math.huge
		end

		local v417 = v39(v410.predicted - p91)
		local v418 = v417:Dot(Unit)
		local v419 = v417:Dot(vector3)

		if not (v418 > 0 and v418 < math.max(12, v410.danger * 2.2) and math.abs(v419) < 13) then
			return nil, nil, -math.huge
		end

		local t13 = {}

		for _, sideGapAngle in ipairs(t2.sideGapAngles) do
			local v423 = math.rad(sideGapAngle)
			local v424 = math.cos(v423)
			local v425 = math.sin(v423)

			t13[#t13 + 1] = {
				dir = (Unit * v424 + vector3 * v425).Unit,
				side = "left"
			}
			t13[#t13 + 1] = {
				dir = (Unit * v424 - vector3 * v425).Unit,
				side = "right"
			}
		end

		local v426
		local v427 = -math.huge
		local side

		for _, v in ipairs(t13) do
			local dir = v.dir
			local v432 = v315(p91, dir, p93)
			local v433 = v69(p91, dir, p91.Y)

			if v67(p91, dir, 16) == nil and v433 >= 3 and v432 >= -1 then
				local v434 = dir:Dot(Unit) * t2.sideGapForwardBias + math.abs(dir:Dot(vector3)) * 7 + math.min(v432, 14) * 3.2 + v433 * 1.4
				local v435 = v417:Dot(vector3)
				local v436 = v434 + math.clamp((v.side == "left" and -v435 or v435) / 10, -1, 1) * 4

				if t2.sideGapMinClearance <= v432 then
					v436 += 5
				end

				if v427 < v436 then
					v426 = dir
					v427 = v436
					side = v.side
				end
			end
		end

		if v426 then
			return v426, side, v427
		end

		return nil, nil, -math.huge
	end
	local function v437(p94, p95, p96)
		local v438 = v39(p95 - p94)

		if v438.Magnitude < 0.05 then
			return Vector3.zero
		end

		local Unit = v438.Unit
		local v440, v441 = v406(p94, Unit, p96)

		if v440 then
			t3.sideGapDirection = v440
			t3.sideGapUntil = os.clock() + t2.sideGapCommitTime
			t3.sideGapReason = "front-blocked:" .. tostring(v441)

			return v440
		end

		if not (t3.sideGapDirection.Magnitude > 0.05) or not (os.clock() < t3.sideGapUntil) then
			t3.sideGapDirection = Vector3.zero
			t3.sideGapReason = ""
		elseif v315(p94, t3.sideGapDirection, p96) >= 0 and not v67(p94, t3.sideGapDirection, 14) then
			return t3.sideGapDirection
		end

		if not t2.avoidCatchers or #p96 == 0 then
			t3.sideGapDirection = Vector3.zero
			t3.sideGapUntil = -math.huge
			t3.sideGapReason = ""

			return Unit
		end

		local t14 = {}

		v338(t14, Unit)

		local v443, v444, v445 = ipairs({
			10,
			-10,
			22,
			-22,
			34,
			-34,
			48,
			-48,
			62,
			-62,
			76,
			-76,
			88,
			-88
		})

		for _, v in v443, v444, v445 do
			v338(t14, v311(Unit, v))
		end

		local v448 = p96[1]
		local huge = math.huge
		local v450, v451, v452 = ipairs(p96)

		for _, v in v450, v451, v452 do
			local v455 = v39(v.position - p94)
			local v456 = v455:Dot(Unit)
			local Magnitude = v455.Magnitude

			if v456 > 0 and Magnitude < huge then
				huge = Magnitude
				v448 = v
			end
		end

		if v448 then
			local v458 = v39(v448.position - p94)

			if v458.Magnitude > 0.05 then
				local vector3 = Vector3.new(-Unit.Z, 0, Unit.X)
				local v460 = v458:Dot(vector3) >= 0 and -1 or 1

				v338(t14, (Unit + vector3 * v460 * 0.55).Unit)
				v338(t14, (Unit + vector3 * v460 * 0.95).Unit)
				v338(t14, (Unit - vector3 * v460 * 0.55).Unit)
				v338(t14, (Unit - vector3 * v460 * 0.95).Unit)
			end
		end

		if t3.stuck then
			local vector3 = Vector3.new(-Unit.Z, 0, Unit.X)

			v338(t14, vector3)
			v338(t14, -vector3)

			local v462 = v68()

			if v462 then
				v338(t14, v39(v462 - p94))
			end
		end

		local v463 = Unit
		local v464 = -math.huge
		local v465 = false
		local v466, v467, v468 = ipairs(p96)
		local v469 = geniter(v466, v467, v468)

		while true do
			local v470 = table.pack(v469())

			if v470[1] then
				local v471 = v470[3]

				if v471.collisionRisk or v471.tackle or v471.preTackle and v471.closing > 0 then
					v465 = true

					break
				end
			else
				break
			end
		end

		local v472, v473, v474 = ipairs(t14)

		for _, v in v472, v473, v474 do
			local v477 = v:Dot(Unit)
			local v478 = v315(p94, v, p96)

			if v67(p94, v, 18) == nil and (v465 or not (v477 < 0.04)) then
				local v479 = v477 * 10 + math.min(v478, 20) * 2.4 * t2.avoidStrength

				if v478 < 0 then
					v479 -= math.abs(v478) * 18 * t2.avoidStrength
				elseif v478 < 5 then
					v479 -= (5 - v478) * 5 * t2.avoidStrength
				end

				if v477 > 0.18 and math.abs(v:Dot(Unit)) < 0.96 then
					v479 += math.min(math.max(v478, 0), 8) * 1.15
				end

				for _, v2 in ipairs(p96) do
					local v482 = v39(p94 - v2.intercept)

					if v482.Magnitude > 0.05 then
						local v483 = math.clamp(1 - math.min(v2.interceptGap, v2.timeToDanger * math.max(v2.closing, 1)) / math.max(v2.danger * 3, 1), 0, 1)
						local v484 = (v2.collisionRisk and 14 or 4.5) * t2.avoidStrength

						if v2.tackle then
							v484 *= 1.45
						end

						v479 += v:Dot(v482.Unit) * v483 * v484
					end
				end

				if t3.edgeRisk then
					local edgeDirection = t3.edgeDirection

					if edgeDirection.Magnitude > 0.05 then
						v479 += v:Dot(edgeDirection.Unit) * 7
					end
				end

				if v464 < v479 then
					v464 = v479
					v463 = v
				end
			end
		end

		if v463.Magnitude < 0.05 then
			return Unit
		end

		return v463.Unit
	end
	local function v486(p97, p98, p99)
		local v487 = v39(p98)
		local v488 = v43()

		if v487.Magnitude < 0.05 and v488 then
			v487 = v39(v488.CFrame.LookVector)
		end

		if v487.Magnitude < 0.05 then
			return Vector3.zero
		end

		local Unit = v487.Unit
		local t15 = {}

		v338(t15, Unit)

		for _, v in ipairs({
			18,
			-18,
			32,
			-32,
			48,
			-48,
			64,
			-64,
			82,
			-82,
			90,
			-90
		}) do
			v338(t15, v311(Unit, v))
		end

		if t3.edgeRisk and t3.edgeDirection.Magnitude > 0.05 then
			v338(t15, t3.edgeDirection)
			v338(t15, v311(t3.edgeDirection, 28))
			v338(t15, v311(t3.edgeDirection, -28))
		end

		local vector3 = Vector3.zero

		for i = 1, math.min(6, #p99) do
			local v495 = p99[i]
			local v496 = v39(p97 - v495.predicted)

			if v496.Magnitude > 0.05 then
				local v497 = math.clamp(1 - v495.distance / 60, 0.2, 1)

				if v495.tackle then
					v497 *= 2.2
				elseif v495.preTackle then
					v497 *= 1.5
				end

				vector3 += v496.Unit * v497
			end
		end

		if vector3.Magnitude > 0.05 then
			v338(t15, vector3.Unit)
			v338(t15, v311(vector3.Unit, 28))
			v338(t15, v311(vector3.Unit, -28))
		end

		local v498 = Unit
		local v499 = -math.huge

		for _, v in ipairs(t15) do
			local v502 = v315(p97, v, p99)
			local v503 = v:Dot(Unit)
			local v504 = v503 * 4.5 + math.min(v502, 20) * 5

			if v503 < -0.05 then
				v504 -= 18
			end

			if v502 < 0 then
				v504 -= math.abs(v502) * 22
			elseif v502 < 5 then
				v504 -= (5 - v502) * 5
			end

			if vector3.Magnitude > 0.05 then
				v504 += v:Dot(vector3.Unit) * 7
			end

			if t3.edgeRisk then
				if t3.edgeDirection.Magnitude > 0.05 then
					v504 += v:Dot(t3.edgeDirection.Unit) * 10
				end
			end

			for _, v2 in ipairs(p99) do
				local predicted = v2.predicted

				if v39(p97 + v * math.min(v56() * 0.45, 11) - predicted).Magnitude <= v2.danger * (v2.tackle and 1.55 or 1.2) then
					v504 -= v2.tackle and 14 or 8
				end
			end

			if v499 < v504 then
				v499 = v504
				v498 = v
			end
		end

		return v498.Unit
	end
	local function v508()
		local armory = t3.armory

		if type(armory) == "table" then
			if armory.loaded == true then
				local t16 = {}

				local function v511(p100)
					if type(p100) == "string" then
						if p100 ~= "" then
							for i = 1, #t16 do
								if t16[i] == p100 then
									return
								end
							end

							t16[#t16 + 1] = p100

							return
						end
					end
				end

				local ok, result = pcall(GearCatalog.equippedForRole, armory, "Runner")

				if ok then
					v511(result)
				end

				local ok2, result2 = pcall(GearCatalog.equippedForRole, "Runner", armory)
				local v517 = result2

				if ok2 then
					v511(v517)
				end

				local ok3, result3 = pcall(GearCatalog.equippedForRole, "Runner")

				if ok3 then
					v511(result3)
				end

				v511(armory.equippedAbility)
				v511(armory.RunnerAbility)
				v511(armory.runnerAbility)

				local equipped = armory.equipped or armory.Equipped or armory.loadout or armory.Loadout

				if type(equipped) == "table" then
					v511(equipped.Runner)
					v511(equipped.runner)
					v511(equipped.Ability)
					v511(equipped.ability)
				end

				for i = 1, #t16 do
					local v522 = t16[i]
					local ok4, result4 = pcall(GearCatalog.get, v522)

					if not ok4 or not result4 or result4.Kind ~= "Ability" or result4.UseRole and result4.UseRole ~= "Runner" or type(armory.abilities) ~= "table" or armory.abilities[v522] ~= true then
						continue
					end

					return v522
				end

				return nil
			end
		end

		return nil
	end
	local function v525(p101, p102)
		if not t2.autoDash or not v47() then
			return false
		end

		local v526 = v40()
		local v527 = v43()

		if not v526 or not v527 then
			t3.dashStatus = "no-character"

			return false
		end

		local ok, result = pcall(BoostInput.available, LocalPlayer)

		if not ok then
			t3.dashStatus = "available-error: " .. tostring(result)

			return false
		end

		if result ~= true then
			local v530 = (tonumber(v526:GetAttribute("DashCooldownUntil")) or 0) > os.clock()

			t3.dashStatus = v530 and "cooldown" or "not-available"

			return false
		end

		local v531 = tonumber(v526:GetAttribute("DashCooldownUntil")) or 0

		if os.clock() < v531 then
			t3.dashStatus = "cooldown"

			return false
		end

		if p102 - t3.dashAt < t2.dashCooldown then
			t3.dashStatus = "local-cooldown"

			return false
		end

		local v532 = v41()
		local vector3 = v532 and v39(v532.MoveDirection) or Vector3.zero

		if vector3.Magnitude < 0.05 then
			vector3 = v39(p101)
		end

		if vector3.Magnitude < 0.05 then
			vector3 = v39(v527.CFrame.LookVector)
		end

		if vector3.Magnitude < 0.05 then
			t3.dashStatus = "no-direction"

			return false
		end

		local dashLastCount = tonumber(v526:GetAttribute("DashCount")) or 0
		local ok2, result2 = pcall(BoostInput.request, nil)

		t3.dashLastRequestAt = p102
		t3.dashLastCount = dashLastCount

		if not ok2 then
			t3.dashStatus = "request-error: " .. tostring(result2)

			return false
		end

		if result2 == false then
			t3.dashStatus = "request-rejected"

			return false
		end

		t3.dashAt = p102
		t3.dashStatus = "requested:waiting-game-client"

		return true
	end
	local function v537(p103, p104)
		if not t2.autoDash or not v47() then
			return false
		end

		if os.clock() - t3.dashAt < 0.28 then
			return false
		end

		if #p104 == 0 then
			return false
		end

		local huge = math.huge
		local v539
		local v540 = false
		local v541 = false
		local huge2 = math.huge

		for _, v in ipairs(p104) do
			if v.distance < huge then
				huge = v.distance
				v539 = v
			end

			local huge3 = tonumber(v.interceptGap) or math.huge
			local max = math.max
			local v547 = max(tonumber(v.danger) or 4, 4)

			huge2 = math.min(huge2, tonumber(v.timeToDanger) or math.huge)

			if v.tackle then
				if huge3 <= v547 * 1.12 then
					v540 = true

					continue
				end

				if (v.timeToDanger or math.huge) <= 0.38 or v.distance <= 10 then
					v540 = true

					continue
				end
			end

			if v.preTackle and huge3 <= v547 * 1.05 then
				if (v.timeToDanger or math.huge) <= 0.48 then
					v540 = true

					continue
				end
			end

			if v.collisionRisk and huge3 <= v547 * 1.02 then
				if (v.timeToDanger or math.huge) <= 0.42 then
					v540 = true
				end
			end
		end

		local path = t3.path

		if path.Magnitude > 0.05 and v315(p103, path, p104) < -2 and huge <= 18 then
			v541 = true
		end

		if t3.sideGapDirection.Magnitude > 0.05 then
			if os.clock() < t3.sideGapUntil and huge <= 14 and t2.sideGapMinClearance <= v315(p103, t3.sideGapDirection, p104) and huge2 <= 0.55 then
				return true
			end
		end

		if v540 then
			return true
		end

		if v541 and huge <= 15 and huge2 <= 0.55 then
			return true
		end

		if v539 and huge <= 9 and huge2 <= 0.45 then
			return true
		end

		return false
	end
	local function v549(p105)
		t3.goalMode = "SafeZone"

		local goal = select(1, v76(p105))

		if not goal and t2.emergencySafeZone then
			goal = v77(p105)
		end

		t3.goal = goal

		return goal
	end
	local function v551(p106, p107, p108)
		local v552 = v39(p106)
		local v553 = v39(p107)
		local v554 = v39(p108)
		local v555 = v553 - v552
		local v556 = v555:Dot(v555)

		if v556 < 0.01 then
			return (v554 - v552).Magnitude, 0
		end

		local v557 = math.clamp((v554 - v552):Dot(v555) / v556, 0, 1)

		return (v554 - (v552 + v555 * v557)).Magnitude, v557
	end
	local function v558(p109)
		if not p109 or not p109.Parent then
			return false
		end

		local Character = p109.Character

		if not (Character and Character:FindFirstChild("HumanoidRootPart")) then
			return false
		end

		if Character:GetAttribute("RescueAvailable") ~= true or Character:GetAttribute("Ragdolled") ~= true then
			return false
		end

		local attribute = Character:GetAttribute("RescueHelperId")

		return attribute == nil or attribute == LocalPlayer.UserId
	end
	local function v561(p110, p111, p112)
		if not p111 then
			t3.assistMode = nil
			t3.assistTarget = nil

			return nil, nil
		end

		local assistTarget = t3.assistTarget

		if t3.assistMode == "Revive" then
			if v558(assistTarget) then
				local v563 = v43(assistTarget)

				if v563 then
					local Magnitude = v39(v563.Position - p110).Magnitude
					local v565 = v551(p110, p111, v563.Position)

					if t3.reviveStarted or Magnitude <= t2.reviveMaxDistance and (v565 <= 24 or Magnitude <= v22 + 5) then
						return assistTarget, "Revive"
					end
				end
			end

			if t3.reviveStarted then
				return assistTarget, "Revive"
			end

			t3.assistMode = nil
			t3.assistTarget = nil
		elseif t3.assistMode == "Gem" then
			if assistTarget and assistTarget.Parent then
				local Magnitude = v39(assistTarget.Position - p110).Magnitude
				local v567 = v551(p110, p111, assistTarget.Position)

				if Magnitude <= t2.gemMaxDistance and v567 <= 18 then
					return assistTarget, "Gem"
				end
			end

			t3.assistMode = nil
			t3.assistTarget = nil
		end

		local v568

		if t2.autoRevive then
			local v569 = v239(p110)

			if v569 then
				local v570 = v43(v569)

				if v570 then
					local Magnitude = v39(v570.Position - p110).Magnitude
					local v572, v573 = v551(p110, p111, v570.Position)

					if Magnitude <= t2.reviveMaxDistance and v573 <= 1.05 and (v572 <= 24 or Magnitude <= v22 + 5) then
						v568 = v569
					end
				end
			end
		end

		local v574

		if t2.autoGems then
			v226(p112, p110)

			local gemTarget = t3.gemTarget

			if gemTarget and gemTarget.Parent then
				local Magnitude = v39(gemTarget.Position - p110).Magnitude
				local v577, v578 = v551(p110, p111, gemTarget.Position)

				if Magnitude <= t2.gemMaxDistance and v578 <= 1.05 and v577 <= 18 then
					v574 = gemTarget
				end
			end
		end

		if t2.reviveBeforeGems and v568 then
			t3.assistMode = "Revive"
			t3.assistTarget = v568
			t3.assistSince = p112

			return v568, "Revive"
		end

		if v574 then
			t3.assistMode = "Gem"
			t3.assistTarget = v574
			t3.assistSince = p112

			return v574, "Gem"
		end

		if not v568 then
			return nil, nil
		end

		t3.assistMode = "Revive"
		t3.assistTarget = v568
		t3.assistSince = p112

		return v568, "Revive"
	end
	local function v579(p113, p114)
		local gemTarget = t3.gemTarget

		if gemTarget then
			if gemTarget.Parent then
				if v39(gemTarget.Position - p113).Magnitude <= t2.gemCollectDistance then
					t3.gemIgnored[gemTarget] = p114 + 0.7
					t3.gemTarget = nil
				end

				return
			end
		end
	end
	local function v581(p115, p116)
		local lastMovePosition = t3.lastMovePosition

		if not lastMovePosition then
			t3.lastMovePosition = p116
			t3.lastMove = p115
			t3.stuck = false

			return
		end

		if v39(p116 - lastMovePosition).Magnitude >= 0.5 then
			t3.lastMovePosition = p116
			t3.lastMove = p115
			t3.stuck = false
		elseif p115 - t3.lastMove > 0.55 then
			t3.stuck = true
			t3.lastMove = p115
			t3.lastMovePosition = p116
		end
	end

	v222 = function(p117, p118)
		local v583 = v45()
		local v584 = v46()

		if v583 ~= "Runner" or v584 ~= "Active" then
			t3.path = Vector3.zero
			t3.runnerPlanAt = -math.huge
			t3.runnerPlanDirection = Vector3.zero
			t3.runnerPlanGoal = Vector3.zero
			t3.goal = nil
			t3.goalSide = nil
			t3.goalMode = "SafeZone"
			t3.routeActive = false
			t3.routeComplete = false
			t3.routeStartSide = nil
			t3.routeTargetSide = nil
			t3.routeCompletePosition = nil
			t3.routeCompleteAt = -math.huge
			v351()
			t3.edgeRisk = false
			t3.edgeDirection = Vector3.zero
			t3.sideGapDirection = Vector3.zero
			t3.sideGapUntil = -math.huge
			t3.sideGapReason = ""
			t3.assistMode = nil
			t3.assistTarget = nil

			if t3.reviveStarted then
				v220()
			end

			return
		end

		if not t2.runnerEnabled then
			return
		end

		local v585 = v43()
		local v586 = v41()

		if not v585 or not v586 then
			return
		end

		if not v49() then
			t3.path = Vector3.zero

			return
		end

		v64(p117)
		v73()
		v262(p117)

		local Position = v585.Position
		local v588 = v549(Position, p117)

		if t3.routeComplete then
			local a = t3.routeTargetSide == (t4.a and t4.a.name) and t4.a or t4.b
			local Magnitude = t3.routeCompletePosition and v39(Position - t3.routeCompletePosition).Magnitude or 0

			if a and v74(Position, a) and Magnitude >= 5 and p117 - t3.routeCompleteAt >= 0.25 then
				t3.routeActive = false
				t3.routeComplete = false
				t3.routeStartSide = nil
				t3.routeTargetSide = nil
				t3.routeCompletePosition = nil
				t3.routeCompleteAt = -math.huge
				t3.goal = nil
				t3.goalSide = nil
				v588 = v549(Position, p117)
			end

			if t3.routeComplete then
				v351()
				t3.path = Vector3.zero
				t3.goalMode = "SafeZone"
				t3.assistMode = nil
				t3.assistTarget = nil

				if t3.reviveStarted then
					v220()
				end

				v586:Move(Vector3.zero, false)

				return
			end
		end

		if not v588 then
			local v591 = v77(Position)

			if v591 then
				v588 = v591
				t3.goal = v591
				t3.goalMode = "SafeZone"
			else
				local v592 = v39(v585.CFrame.LookVector)

				if v592.Magnitude > 0.05 then
					v588 = Position + v592.Unit * 40
				end
			end
		end

		if not v588 then
			v586:Move(Vector3.zero, false)
			t3.path = Vector3.zero

			return
		end

		local v593, v594 = v561(Position, v588, p117)
		local Position2 = v588

		if v593 and v594 == "Revive" then
			t3.reviveTarget = v593

			local v596 = v43(v593)

			if v596 then
				local Position3 = v596.Position
				local Magnitude = v39(Position3 - Position).Magnitude

				if Magnitude <= v22 + 0.75 or t3.reviveStarted then
					v255(p117, Position)
				end

				if not t3.reviveStarted and v22 < Magnitude then
					Position2 = Position3
				elseif t3.reviveStarted then
					Position2 = Position3
				end
			end
		elseif v593 and v594 == "Gem" and v593.Parent then
			Position2 = v593.Position
			t3.goalMode = "Gem"
		else
			t3.goalMode = "SafeZone"
		end

		if t3.reviveStarted then
			local reviveTarget = t3.reviveTarget and v43(t3.reviveTarget)

			if reviveTarget then
				if not (v22 + 1.25 < v39(reviveTarget.Position - Position).Magnitude) then
					v586:Move(Vector3.zero, false)
					t3.path = Vector3.zero

					return
				end

				v220()
			else
				v220()
			end
		end

		v581(p117, Position)

		local v600 = v221(p117, Position)

		if v39(Position2 - Position).Magnitude <= (t3.goalMode == "Gem" and t2.gemCollectDistance or 2.5) then
			if t3.goalMode == "Gem" then
				v579(Position, p117)
				t3.assistMode = nil
				t3.assistTarget = nil
				t3.goalMode = "SafeZone"
				Position2 = v588
			elseif t3.goalMode == "SafeZone" then
				local value = select(1, v76(Position))

				if t3.routeComplete then
					v586:Move(Vector3.zero, false)
					t3.path = Vector3.zero

					return
				end

				Position2 = value or v588
				t3.goal = Position2
			end
		end

		if not Position2 then
			v586:Move(Vector3.zero, false)
			t3.path = Vector3.zero

			return
		end

		local v602 = v39(Position2 - Position)

		if v602.Magnitude < 0.05 then
			v586:Move(Vector3.zero, false)
			t3.path = Vector3.zero

			return
		end

		if t3.goalMode == "SafeZone" and t3.goal then
			Position2 = Vector3.new(t3.goal.X, Position.Y, t3.goal.Z)
			v602 = v39(Position2 - Position)

			if v602.Magnitude < 0.05 then
				Position2 = select(1, v76(Position)) or Position2
				t3.goal = Position2
				v602 = v39(Position2 - Position)

				if v602.Magnitude < 0.05 then
					v586:Move(Vector3.zero, false)
					t3.path = Vector3.zero

					return
				end
			end
		end

		local Unit = v602.Unit
		local v604

		if t3.goalMode == "SafeZone" and t2.avoidCatchers and #v600 >= 2 then
			v604 = v352(Position, Position2, v600, p117)

			if v604 then
				Position2 = v604
				Unit = v39(v604 - Position)

				if Unit.Magnitude > 0.05 then
					Unit = v393(Position, v604, v600)
				end
			end
		elseif t3.corridorActive then
			v351()
		end

		if not t2.avoidCatchers or not (#v600 > 0) or v604 and Unit.Magnitude > 0.05 then
			if t2.avoidCatchers and #v600 > 0 and v604 then
				Unit = v437(Position, Position2, v600)

				if t3.corridorActive then
					Unit = v393(Position, Position2, v600)
				end
			end
		else
			Unit = v437(Position, Position2, v600)
		end

		if t3.corridorActive then
			if t2.corridorPassDistance + 3 <= (Position - t3.corridorCenter):Dot(t3.corridorAxis) then
				v351()
			end
		end

		local v605 = v600[1]
		local ok3 = not t2.avoidCatchers or not v605 or not v605.collisionRisk and not v605.tackle and (not v605.preTackle or not (v605.closing > 0))
		local v607

		if not ok3 then
			v607 = v39(Position - v605.intercept)
			ok3 = not (v607.Magnitude > 0.05)
		end

		local v608, huge, v610, v611, v612, v613, v614, v615, v616, v617, clamp, turnRate, clamp2, v621, v622, v623, v624, v625, v626, Unit2, ok, t17, Unit3, v631, v632, v633, v634, v635, stuckRecoveryDirection, ok2, v638, edgeRecoveryDirection

		if ok3 then
			v608 = nil
			huge = math.huge
			v610, v611, v612 = ipairs(v600)

			for _, v in v610, v611, v612 do
				if v.distance < huge then
					huge = v.distance
					v608 = v
				end
			end

			if t2.emergencySafeZone and v608 and huge <= t2.panicDistance and t3.stuck then
				v613 = v77(Position)

				if v613 then
					v614 = v39(v613 - Position)

					if v614.Magnitude > 0.05 then
						Unit = v614.Unit
						Position2 = v613
						t3.goalMode = "SafeZone"
						t3.assistMode = nil
						t3.assistTarget = nil
					end
				end
			end

			v615 = p117
			v616, v617 = v72(Position, Unit, Position2, Position.Y)
			t3.edgeRisk = v617
			t3.edgeDirection = v616

			if v617 and v616.Magnitude > 0.05 then
				ok2 = not (not (t3.edgeRecoveryDirection.Magnitude < 0.05) and not (t3.edgeRecoveryUntil <= v615))

				if ok2 then
					t3.edgeRecoveryDirection = v616.Unit
					t3.edgeRecoveryAt = v615
					t3.edgeRecoveryUntil = v615 + 0.72
					Unit = t3.edgeRecoveryDirection

					if t3.stuck and Position2 then
						v638 = v68()
						v626 = v638 and v39(v638 - Position) or v39(Position2 - Position)

						if v626.Magnitude > 0.05 then
							Unit2 = v626.Unit
							ok = not (not (t3.stuckRecoveryDirection.Magnitude < 0.05) and not (t3.stuckRecoveryUntil <= v615))

							if ok then
								t17 = {
									Unit2,
									v71(Unit2, 35),
									v71(Unit2, -35),
									v71(Unit2, 70),
									v71(Unit2, -70)
								}
								Unit3 = Unit2
								v631 = -math.huge
								v632, v633, v634 = ipairs(t17)

								for _, v in v632, v633, v634 do
									v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

									if v631 < v635 then
										v631 = v635
										Unit3 = v.Unit
									end
								end

								t3.stuckRecoveryDirection = Unit3
								t3.stuckRecoveryUntil = v615 + 0.85
								Unit = t3.stuckRecoveryDirection
							else
								stuckRecoveryDirection = t3.stuckRecoveryDirection
								ok = not not (stuckRecoveryDirection:Dot(Unit2) < 0.75)

								if ok then
									t17 = {
										Unit2,
										v71(Unit2, 35),
										v71(Unit2, -35),
										v71(Unit2, 70),
										v71(Unit2, -70)
									}
									Unit3 = Unit2
									v631 = -math.huge
									v632, v633, v634 = ipairs(t17)

									for _, v in v632, v633, v634 do
										v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

										if v631 < v635 then
											v631 = v635
											Unit3 = v.Unit
										end
									end

									t3.stuckRecoveryDirection = Unit3
									t3.stuckRecoveryUntil = v615 + 0.85
								end

								Unit = t3.stuckRecoveryDirection
							end
						end
					elseif t3.stuckRecoveryUntil <= v615 then
						t3.stuckRecoveryDirection = Vector3.zero
					end
				else
					edgeRecoveryDirection = t3.edgeRecoveryDirection
					ok2 = not not (edgeRecoveryDirection:Dot(v616) < 0.92)

					if ok2 then
						t3.edgeRecoveryDirection = v616.Unit
						t3.edgeRecoveryAt = v615
						t3.edgeRecoveryUntil = v615 + 0.72
					end

					Unit = t3.edgeRecoveryDirection

					if t3.stuck and Position2 then
						v638 = v68()
						v626 = v638 and v39(v638 - Position) or v39(Position2 - Position)

						if v626.Magnitude > 0.05 then
							Unit2 = v626.Unit
							ok = not (not (t3.stuckRecoveryDirection.Magnitude < 0.05) and not (t3.stuckRecoveryUntil <= v615))

							if ok then
								t17 = {
									Unit2,
									v71(Unit2, 35),
									v71(Unit2, -35),
									v71(Unit2, 70),
									v71(Unit2, -70)
								}
								Unit3 = Unit2
								v631 = -math.huge
								v632, v633, v634 = ipairs(t17)

								for _, v in v632, v633, v634 do
									v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

									if v631 < v635 then
										v631 = v635
										Unit3 = v.Unit
									end
								end

								t3.stuckRecoveryDirection = Unit3
								t3.stuckRecoveryUntil = v615 + 0.85
								Unit = t3.stuckRecoveryDirection
							else
								stuckRecoveryDirection = t3.stuckRecoveryDirection
								ok = not not (stuckRecoveryDirection:Dot(Unit2) < 0.75)

								if ok then
									t17 = {
										Unit2,
										v71(Unit2, 35),
										v71(Unit2, -35),
										v71(Unit2, 70),
										v71(Unit2, -70)
									}
									Unit3 = Unit2
									v631 = -math.huge
									v632, v633, v634 = ipairs(t17)

									for _, v in v632, v633, v634 do
										v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

										if v631 < v635 then
											v631 = v635
											Unit3 = v.Unit
										end
									end

									t3.stuckRecoveryDirection = Unit3
									t3.stuckRecoveryUntil = v615 + 0.85
								end

								Unit = t3.stuckRecoveryDirection
							end
						end
					elseif t3.stuckRecoveryUntil <= v615 then
						t3.stuckRecoveryDirection = Vector3.zero
					end
				end
			else
				if t3.edgeRecoveryUntil <= v615 then
					t3.edgeRecoveryDirection = Vector3.zero
				end

				if t3.stuck and Position2 then
					v625 = v68()
					v626 = v625
					v626 = v626 and v39(v625 - Position) or v39(Position2 - Position)

					if v626.Magnitude > 0.05 then
						Unit2 = v626.Unit
						ok = not (not (t3.stuckRecoveryDirection.Magnitude < 0.05) and not (t3.stuckRecoveryUntil <= v615))

						if ok then
							t17 = {
								Unit2,
								v71(Unit2, 35),
								v71(Unit2, -35),
								v71(Unit2, 70),
								v71(Unit2, -70)
							}
							Unit3 = Unit2
							v631 = -math.huge
							v632, v633, v634 = ipairs(t17)

							for _, v in v632, v633, v634 do
								v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

								if v631 < v635 then
									v631 = v635
									Unit3 = v.Unit
								end
							end

							t3.stuckRecoveryDirection = Unit3
							t3.stuckRecoveryUntil = v615 + 0.85
							Unit = t3.stuckRecoveryDirection
						else
							stuckRecoveryDirection = t3.stuckRecoveryDirection
							ok = not not (stuckRecoveryDirection:Dot(Unit2) < 0.75)

							if ok then
								t17 = {
									Unit2,
									v71(Unit2, 35),
									v71(Unit2, -35),
									v71(Unit2, 70),
									v71(Unit2, -70)
								}
								Unit3 = Unit2
								v631 = -math.huge
								v632, v633, v634 = ipairs(t17)

								for _, v in v632, v633, v634 do
									v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

									if v631 < v635 then
										v631 = v635
										Unit3 = v.Unit
									end
								end

								t3.stuckRecoveryDirection = Unit3
								t3.stuckRecoveryUntil = v615 + 0.85
							end

							Unit = t3.stuckRecoveryDirection
						end
					elseif t2.smoothMovement and t3.path.Magnitude > 0.05 and not t3.stuck then
						clamp = math.clamp
						turnRate = t2.turnRate
						clamp2 = math.clamp
						v621 = p118 or 0.016666666666666666
						v622 = turnRate * clamp2(v621, 0.001, 0.1)
						v623 = clamp(v622, 0, 1)
						v624 = v39(t3.path:Lerp(Unit, v623))

						if v624.Magnitude > 0.05 then
							Unit = v624.Unit
						end
					end
				elseif t3.stuckRecoveryUntil <= v615 then
					t3.stuckRecoveryDirection = Vector3.zero

					if t2.smoothMovement and t3.path.Magnitude > 0.05 and not t3.stuck then
						clamp = math.clamp
						turnRate = t2.turnRate
						clamp2 = math.clamp
						v621 = p118 or 0.016666666666666666
						v622 = turnRate * clamp2(v621, 0.001, 0.1)
						v623 = clamp(v622, 0, 1)
						v624 = v39(t3.path:Lerp(Unit, v623))

						if v624.Magnitude > 0.05 then
							Unit = v624.Unit
						end
					end
				elseif t2.smoothMovement and t3.path.Magnitude > 0.05 and not t3.stuck then
					clamp = math.clamp
					turnRate = t2.turnRate
					clamp2 = math.clamp
					v621 = p118 or 0.016666666666666666
					v622 = turnRate * clamp2(v621, 0.001, 0.1)
					v623 = clamp(v622, 0, 1)
					v624 = v39(t3.path:Lerp(Unit, v623))

					if v624.Magnitude > 0.05 then
						Unit = v624.Unit
					end
				end
			end
		else
			local Unit4 = v607.Unit
			local t18 = {
				Unit4,
				v311(Unit4, 35),
				v311(Unit4, -35),
				v311(Unit4, 70),
				v311(Unit4, -70)
			}

			if t3.corridorActive then
				local v656 = v39(t3.corridorGoal - Position)

				if v656.Magnitude > 0.05 then
					local t19 = {}
					local v658, v659, v660 = ipairs(t18)

					for _, v in v658, v659, v660 do
						if v:Dot(v656.Unit) > 0.05 then
							t19[#t19 + 1] = v
						end
					end

					t18 = t19
				end
			end

			local v663 = Unit
			local v664 = v315(Position, Unit, v600)
			local v665 = v39(Position2 - Position)
			local Unit5 = v665.Magnitude > 0.05 and v665.Unit or Unit
			local v667 = v605.interceptGap <= v605.danger * 0.52
			local v668, v669, v670 = ipairs(t18)
			local v671 = geniter(v668, v669, v670)
			local exitTo
			local v673, v674

			while true do
				local v675 = table.pack(v671())

				if not v675[1] then
					break
				end

				v673 = v675[3]
				v674 = v673:Dot(Unit5)

				if v674 >= 0.08 then
					exitTo = 1

					break
				elseif v667 then
					local v676 = v315(Position, v673, v600)

					if v664 + v663:Dot(Unit5) * 2.5 < v676 + v674 * 2.5 then
						v663 = v673
						v664 = v676
					end
				end
			end

			local v677, huge2, v679, v680, v681, v682, v683, v684

			if exitTo == 1 then
				local exitTo3

				repeat
					exitTo3 = nil

					while true do
						local v686 = v315(Position, v673, v600)

						if v664 + v663:Dot(Unit5) * 2.5 < v686 + v674 * 2.5 then
							v663 = v673
							v664 = v686
						end

						local exitTo2

						while true do
							local v688 = table.pack(v671())

							if not v688[1] then
								break
							end

							v673 = v688[3]
							v674 = v673:Dot(Unit5)

							if v674 >= 0.08 then
								exitTo2 = 1

								break
							elseif v667 then
								exitTo2 = 2

								break
							end
						end

						if exitTo2 == 1 then
							exitTo3 = 1

							break
						elseif exitTo2 == 2 then
							continue
						end

						break
					end
				until exitTo3 ~= 1

				if v605.interceptGap <= v605.danger * (t3.corridorActive and 1.05 or 1.35) or v664 < 3 then
					Unit = v663
					v677 = nil
					huge2 = math.huge
					v679, v680, v681 = ipairs(v600)

					for _, v in v679, v680, v681 do
						if v.distance < huge2 then
							huge2 = v.distance
							v677 = v
						end
					end

					if t2.emergencySafeZone and v677 and huge2 <= t2.panicDistance and t3.stuck then
						v682 = v77(Position)

						if v682 then
							v683 = v39(v682 - Position)

							if v683.Magnitude > 0.05 then
								Unit = v683.Unit
								Position2 = v682
								t3.goalMode = "SafeZone"
								t3.assistMode = nil
								t3.assistTarget = nil
							end
						end
					end

					v615 = p117
					v616, v684 = v72(Position, Unit, Position2, Position.Y)
					t3.edgeRisk = v684
					t3.edgeDirection = v616

					if v684 and v616.Magnitude > 0.05 then
						ok2 = not (not (t3.edgeRecoveryDirection.Magnitude < 0.05) and not (t3.edgeRecoveryUntil <= v615))

						if ok2 then
							t3.edgeRecoveryDirection = v616.Unit
							t3.edgeRecoveryAt = v615
							t3.edgeRecoveryUntil = v615 + 0.72
							Unit = t3.edgeRecoveryDirection

							if t3.stuck and Position2 then
								v638 = v68()
								v626 = v638 and v39(v638 - Position) or v39(Position2 - Position)

								if v626.Magnitude > 0.05 then
									Unit2 = v626.Unit
									ok = not (not (t3.stuckRecoveryDirection.Magnitude < 0.05) and not (t3.stuckRecoveryUntil <= v615))

									if ok then
										t17 = {
											Unit2,
											v71(Unit2, 35),
											v71(Unit2, -35),
											v71(Unit2, 70),
											v71(Unit2, -70)
										}
										Unit3 = Unit2
										v631 = -math.huge
										v632, v633, v634 = ipairs(t17)

										for _, v in v632, v633, v634 do
											v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

											if v631 < v635 then
												v631 = v635
												Unit3 = v.Unit
											end
										end

										t3.stuckRecoveryDirection = Unit3
										t3.stuckRecoveryUntil = v615 + 0.85
										Unit = t3.stuckRecoveryDirection
									else
										stuckRecoveryDirection = t3.stuckRecoveryDirection
										ok = not not (stuckRecoveryDirection:Dot(Unit2) < 0.75)

										if ok then
											t17 = {
												Unit2,
												v71(Unit2, 35),
												v71(Unit2, -35),
												v71(Unit2, 70),
												v71(Unit2, -70)
											}
											Unit3 = Unit2
											v631 = -math.huge
											v632, v633, v634 = ipairs(t17)

											for _, v in v632, v633, v634 do
												v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

												if v631 < v635 then
													v631 = v635
													Unit3 = v.Unit
												end
											end

											t3.stuckRecoveryDirection = Unit3
											t3.stuckRecoveryUntil = v615 + 0.85
										end

										Unit = t3.stuckRecoveryDirection
									end
								end
							elseif t3.stuckRecoveryUntil <= v615 then
								t3.stuckRecoveryDirection = Vector3.zero
							end
						else
							edgeRecoveryDirection = t3.edgeRecoveryDirection
							ok2 = not not (edgeRecoveryDirection:Dot(v616) < 0.92)

							if ok2 then
								t3.edgeRecoveryDirection = v616.Unit
								t3.edgeRecoveryAt = v615
								t3.edgeRecoveryUntil = v615 + 0.72
							end

							Unit = t3.edgeRecoveryDirection

							if t3.stuck and Position2 then
								v638 = v68()
								v626 = v638 and v39(v638 - Position) or v39(Position2 - Position)

								if v626.Magnitude > 0.05 then
									Unit2 = v626.Unit
									ok = not (not (t3.stuckRecoveryDirection.Magnitude < 0.05) and not (t3.stuckRecoveryUntil <= v615))

									if ok then
										t17 = {
											Unit2,
											v71(Unit2, 35),
											v71(Unit2, -35),
											v71(Unit2, 70),
											v71(Unit2, -70)
										}
										Unit3 = Unit2
										v631 = -math.huge
										v632, v633, v634 = ipairs(t17)

										for _, v in v632, v633, v634 do
											v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

											if v631 < v635 then
												v631 = v635
												Unit3 = v.Unit
											end
										end

										t3.stuckRecoveryDirection = Unit3
										t3.stuckRecoveryUntil = v615 + 0.85
										Unit = t3.stuckRecoveryDirection
									else
										stuckRecoveryDirection = t3.stuckRecoveryDirection
										ok = not not (stuckRecoveryDirection:Dot(Unit2) < 0.75)

										if ok then
											t17 = {
												Unit2,
												v71(Unit2, 35),
												v71(Unit2, -35),
												v71(Unit2, 70),
												v71(Unit2, -70)
											}
											Unit3 = Unit2
											v631 = -math.huge
											v632, v633, v634 = ipairs(t17)

											for _, v in v632, v633, v634 do
												v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

												if v631 < v635 then
													v631 = v635
													Unit3 = v.Unit
												end
											end

											t3.stuckRecoveryDirection = Unit3
											t3.stuckRecoveryUntil = v615 + 0.85
										end

										Unit = t3.stuckRecoveryDirection
									end
								end
							elseif t3.stuckRecoveryUntil <= v615 then
								t3.stuckRecoveryDirection = Vector3.zero
							end
						end
					elseif t3.edgeRecoveryUntil <= v615 then
						t3.edgeRecoveryDirection = Vector3.zero

						if t3.stuck and Position2 then
							v638 = v68()
							v626 = v638 and v39(v638 - Position) or v39(Position2 - Position)

							if v626.Magnitude > 0.05 then
								Unit2 = v626.Unit
								ok = not (not (t3.stuckRecoveryDirection.Magnitude < 0.05) and not (t3.stuckRecoveryUntil <= v615))

								if ok then
									t17 = {
										Unit2,
										v71(Unit2, 35),
										v71(Unit2, -35),
										v71(Unit2, 70),
										v71(Unit2, -70)
									}
									Unit3 = Unit2
									v631 = -math.huge
									v632, v633, v634 = ipairs(t17)

									for _, v in v632, v633, v634 do
										v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

										if v631 < v635 then
											v631 = v635
											Unit3 = v.Unit
										end
									end

									t3.stuckRecoveryDirection = Unit3
									t3.stuckRecoveryUntil = v615 + 0.85
									Unit = t3.stuckRecoveryDirection
								else
									stuckRecoveryDirection = t3.stuckRecoveryDirection
									ok = not not (stuckRecoveryDirection:Dot(Unit2) < 0.75)

									if ok then
										t17 = {
											Unit2,
											v71(Unit2, 35),
											v71(Unit2, -35),
											v71(Unit2, 70),
											v71(Unit2, -70)
										}
										Unit3 = Unit2
										v631 = -math.huge
										v632, v633, v634 = ipairs(t17)

										for _, v in v632, v633, v634 do
											v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

											if v631 < v635 then
												v631 = v635
												Unit3 = v.Unit
											end
										end

										t3.stuckRecoveryDirection = Unit3
										t3.stuckRecoveryUntil = v615 + 0.85
									end

									Unit = t3.stuckRecoveryDirection
								end
							end
						elseif t3.stuckRecoveryUntil <= v615 then
							t3.stuckRecoveryDirection = Vector3.zero
						end
					elseif t3.stuck and Position2 then
						v638 = v68()
						v626 = v638 and v39(v638 - Position) or v39(Position2 - Position)

						if v626.Magnitude > 0.05 then
							Unit2 = v626.Unit
							ok = not (not (t3.stuckRecoveryDirection.Magnitude < 0.05) and not (t3.stuckRecoveryUntil <= v615))

							if ok then
								t17 = {
									Unit2,
									v71(Unit2, 35),
									v71(Unit2, -35),
									v71(Unit2, 70),
									v71(Unit2, -70)
								}
								Unit3 = Unit2
								v631 = -math.huge
								v632, v633, v634 = ipairs(t17)

								for _, v in v632, v633, v634 do
									v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

									if v631 < v635 then
										v631 = v635
										Unit3 = v.Unit
									end
								end

								t3.stuckRecoveryDirection = Unit3
								t3.stuckRecoveryUntil = v615 + 0.85
								Unit = t3.stuckRecoveryDirection
							else
								stuckRecoveryDirection = t3.stuckRecoveryDirection
								ok = not not (stuckRecoveryDirection:Dot(Unit2) < 0.75)

								if ok then
									t17 = {
										Unit2,
										v71(Unit2, 35),
										v71(Unit2, -35),
										v71(Unit2, 70),
										v71(Unit2, -70)
									}
									Unit3 = Unit2
									v631 = -math.huge
									v632, v633, v634 = ipairs(t17)

									for _, v in v632, v633, v634 do
										v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

										if v631 < v635 then
											v631 = v635
											Unit3 = v.Unit
										end
									end

									t3.stuckRecoveryDirection = Unit3
									t3.stuckRecoveryUntil = v615 + 0.85
								end

								Unit = t3.stuckRecoveryDirection
							end
						end
					elseif t3.stuckRecoveryUntil <= v615 then
						t3.stuckRecoveryDirection = Vector3.zero
					end
				else
					v608 = nil
					huge = math.huge
					v610, v611, v612 = ipairs(v600)

					for _, v in v610, v611, v612 do
						if v.distance < huge then
							huge = v.distance
							v608 = v
						end
					end

					if t2.emergencySafeZone and v608 and huge <= t2.panicDistance and t3.stuck then
						v613 = v77(Position)

						if v613 then
							v614 = v39(v613 - Position)

							if v614.Magnitude > 0.05 then
								Unit = v614.Unit
								Position2 = v613
								t3.goalMode = "SafeZone"
								t3.assistMode = nil
								t3.assistTarget = nil
							end
						end
					end

					v615 = p117
					v616, v617 = v72(Position, Unit, Position2, Position.Y)
					t3.edgeRisk = v617
					t3.edgeDirection = v616

					if v617 and v616.Magnitude > 0.05 then
						ok2 = not (not (t3.edgeRecoveryDirection.Magnitude < 0.05) and not (t3.edgeRecoveryUntil <= v615))

						if ok2 then
							t3.edgeRecoveryDirection = v616.Unit
							t3.edgeRecoveryAt = v615
							t3.edgeRecoveryUntil = v615 + 0.72
							Unit = t3.edgeRecoveryDirection

							if t3.stuck and Position2 then
								v638 = v68()
								v626 = v638 and v39(v638 - Position) or v39(Position2 - Position)

								if v626.Magnitude > 0.05 then
									Unit2 = v626.Unit
									ok = not (not (t3.stuckRecoveryDirection.Magnitude < 0.05) and not (t3.stuckRecoveryUntil <= v615))

									if ok then
										t17 = {
											Unit2,
											v71(Unit2, 35),
											v71(Unit2, -35),
											v71(Unit2, 70),
											v71(Unit2, -70)
										}
										Unit3 = Unit2
										v631 = -math.huge
										v632, v633, v634 = ipairs(t17)

										for _, v in v632, v633, v634 do
											v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

											if v631 < v635 then
												v631 = v635
												Unit3 = v.Unit
											end
										end

										t3.stuckRecoveryDirection = Unit3
										t3.stuckRecoveryUntil = v615 + 0.85
										Unit = t3.stuckRecoveryDirection
									else
										stuckRecoveryDirection = t3.stuckRecoveryDirection
										ok = not not (stuckRecoveryDirection:Dot(Unit2) < 0.75)

										if ok then
											t17 = {
												Unit2,
												v71(Unit2, 35),
												v71(Unit2, -35),
												v71(Unit2, 70),
												v71(Unit2, -70)
											}
											Unit3 = Unit2
											v631 = -math.huge
											v632, v633, v634 = ipairs(t17)

											for _, v in v632, v633, v634 do
												v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

												if v631 < v635 then
													v631 = v635
													Unit3 = v.Unit
												end
											end

											t3.stuckRecoveryDirection = Unit3
											t3.stuckRecoveryUntil = v615 + 0.85
										end

										Unit = t3.stuckRecoveryDirection
									end
								end
							elseif t3.stuckRecoveryUntil <= v615 then
								t3.stuckRecoveryDirection = Vector3.zero
							end
						else
							edgeRecoveryDirection = t3.edgeRecoveryDirection
							ok2 = not not (edgeRecoveryDirection:Dot(v616) < 0.92)

							if ok2 then
								t3.edgeRecoveryDirection = v616.Unit
								t3.edgeRecoveryAt = v615
								t3.edgeRecoveryUntil = v615 + 0.72
							end

							Unit = t3.edgeRecoveryDirection

							if t3.stuck and Position2 then
								v638 = v68()
								v626 = v638 and v39(v638 - Position) or v39(Position2 - Position)

								if v626.Magnitude > 0.05 then
									Unit2 = v626.Unit
									ok = not (not (t3.stuckRecoveryDirection.Magnitude < 0.05) and not (t3.stuckRecoveryUntil <= v615))

									if ok then
										t17 = {
											Unit2,
											v71(Unit2, 35),
											v71(Unit2, -35),
											v71(Unit2, 70),
											v71(Unit2, -70)
										}
										Unit3 = Unit2
										v631 = -math.huge
										v632, v633, v634 = ipairs(t17)

										for _, v in v632, v633, v634 do
											v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

											if v631 < v635 then
												v631 = v635
												Unit3 = v.Unit
											end
										end

										t3.stuckRecoveryDirection = Unit3
										t3.stuckRecoveryUntil = v615 + 0.85
										Unit = t3.stuckRecoveryDirection
									else
										stuckRecoveryDirection = t3.stuckRecoveryDirection
										ok = not not (stuckRecoveryDirection:Dot(Unit2) < 0.75)

										if ok then
											t17 = {
												Unit2,
												v71(Unit2, 35),
												v71(Unit2, -35),
												v71(Unit2, 70),
												v71(Unit2, -70)
											}
											Unit3 = Unit2
											v631 = -math.huge
											v632, v633, v634 = ipairs(t17)

											for _, v in v632, v633, v634 do
												v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

												if v631 < v635 then
													v631 = v635
													Unit3 = v.Unit
												end
											end

											t3.stuckRecoveryDirection = Unit3
											t3.stuckRecoveryUntil = v615 + 0.85
										end

										Unit = t3.stuckRecoveryDirection
									end
								end
							elseif t3.stuckRecoveryUntil <= v615 then
								t3.stuckRecoveryDirection = Vector3.zero
							end
						end
					else
						if t3.edgeRecoveryUntil <= v615 then
							t3.edgeRecoveryDirection = Vector3.zero
						end

						if t3.stuck and Position2 then
							v625 = v68()
							v626 = v625
							v626 = v626 and v39(v625 - Position) or v39(Position2 - Position)

							if v626.Magnitude > 0.05 then
								Unit2 = v626.Unit
								ok = not (not (t3.stuckRecoveryDirection.Magnitude < 0.05) and not (t3.stuckRecoveryUntil <= v615))

								if ok then
									t17 = {
										Unit2,
										v71(Unit2, 35),
										v71(Unit2, -35),
										v71(Unit2, 70),
										v71(Unit2, -70)
									}
									Unit3 = Unit2
									v631 = -math.huge
									v632, v633, v634 = ipairs(t17)

									for _, v in v632, v633, v634 do
										v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

										if v631 < v635 then
											v631 = v635
											Unit3 = v.Unit
										end
									end

									t3.stuckRecoveryDirection = Unit3
									t3.stuckRecoveryUntil = v615 + 0.85
									Unit = t3.stuckRecoveryDirection
								else
									stuckRecoveryDirection = t3.stuckRecoveryDirection
									ok = not not (stuckRecoveryDirection:Dot(Unit2) < 0.75)

									if ok then
										t17 = {
											Unit2,
											v71(Unit2, 35),
											v71(Unit2, -35),
											v71(Unit2, 70),
											v71(Unit2, -70)
										}
										Unit3 = Unit2
										v631 = -math.huge
										v632, v633, v634 = ipairs(t17)

										for _, v in v632, v633, v634 do
											v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

											if v631 < v635 then
												v631 = v635
												Unit3 = v.Unit
											end
										end

										t3.stuckRecoveryDirection = Unit3
										t3.stuckRecoveryUntil = v615 + 0.85
									end

									Unit = t3.stuckRecoveryDirection
								end
							elseif t2.smoothMovement and t3.path.Magnitude > 0.05 and not t3.stuck then
								clamp = math.clamp
								turnRate = t2.turnRate
								clamp2 = math.clamp
								v621 = p118 or 0.016666666666666666
								v622 = turnRate * clamp2(v621, 0.001, 0.1)
								v623 = clamp(v622, 0, 1)
								v624 = v39(t3.path:Lerp(Unit, v623))

								if v624.Magnitude > 0.05 then
									Unit = v624.Unit
								end
							end
						elseif t3.stuckRecoveryUntil <= v615 then
							t3.stuckRecoveryDirection = Vector3.zero

							if t2.smoothMovement and t3.path.Magnitude > 0.05 and not t3.stuck then
								clamp = math.clamp
								turnRate = t2.turnRate
								clamp2 = math.clamp
								v621 = p118 or 0.016666666666666666
								v622 = turnRate * clamp2(v621, 0.001, 0.1)
								v623 = clamp(v622, 0, 1)
								v624 = v39(t3.path:Lerp(Unit, v623))

								if v624.Magnitude > 0.05 then
									Unit = v624.Unit
								end
							end
						elseif t2.smoothMovement and t3.path.Magnitude > 0.05 and not t3.stuck then
							clamp = math.clamp
							turnRate = t2.turnRate
							clamp2 = math.clamp
							v621 = p118 or 0.016666666666666666
							v622 = turnRate * clamp2(v621, 0.001, 0.1)
							v623 = clamp(v622, 0, 1)
							v624 = v39(t3.path:Lerp(Unit, v623))

							if v624.Magnitude > 0.05 then
								Unit = v624.Unit
							end
						end
					end
				end
			elseif v605.interceptGap <= v605.danger * (t3.corridorActive and 1.05 or 1.35) or v664 < 3 then
				Unit = v663
				v677 = nil
				huge2 = math.huge
				v679, v680, v681 = ipairs(v600)

				for _, v in v679, v680, v681 do
					if v.distance < huge2 then
						huge2 = v.distance
						v677 = v
					end
				end

				if t2.emergencySafeZone and v677 and huge2 <= t2.panicDistance and t3.stuck then
					v682 = v77(Position)

					if v682 then
						v683 = v39(v682 - Position)

						if v683.Magnitude > 0.05 then
							Unit = v683.Unit
							Position2 = v682
							t3.goalMode = "SafeZone"
							t3.assistMode = nil
							t3.assistTarget = nil
						end
					end
				end

				v615 = p117
				v616, v684 = v72(Position, Unit, Position2, Position.Y)
				t3.edgeRisk = v684
				t3.edgeDirection = v616

				if not v684 or not (v616.Magnitude > 0.05) then
					if t3.edgeRecoveryUntil <= v615 then
						t3.edgeRecoveryDirection = Vector3.zero

						if t3.stuck and Position2 then
							v638 = v68()
							v626 = v638 and v39(v638 - Position) or v39(Position2 - Position)

							if v626.Magnitude > 0.05 then
								Unit2 = v626.Unit
								ok = not (not (t3.stuckRecoveryDirection.Magnitude < 0.05) and not (t3.stuckRecoveryUntil <= v615))

								if ok then
									t17 = {
										Unit2,
										v71(Unit2, 35),
										v71(Unit2, -35),
										v71(Unit2, 70),
										v71(Unit2, -70)
									}
									Unit3 = Unit2
									v631 = -math.huge
									v632, v633, v634 = ipairs(t17)

									for _, v in v632, v633, v634 do
										v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

										if v631 < v635 then
											v631 = v635
											Unit3 = v.Unit
										end
									end

									t3.stuckRecoveryDirection = Unit3
									t3.stuckRecoveryUntil = v615 + 0.85
									Unit = t3.stuckRecoveryDirection
								else
									stuckRecoveryDirection = t3.stuckRecoveryDirection
									ok = not not (stuckRecoveryDirection:Dot(Unit2) < 0.75)

									if ok then
										t17 = {
											Unit2,
											v71(Unit2, 35),
											v71(Unit2, -35),
											v71(Unit2, 70),
											v71(Unit2, -70)
										}
										Unit3 = Unit2
										v631 = -math.huge
										v632, v633, v634 = ipairs(t17)

										for _, v in v632, v633, v634 do
											v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

											if v631 < v635 then
												v631 = v635
												Unit3 = v.Unit
											end
										end

										t3.stuckRecoveryDirection = Unit3
										t3.stuckRecoveryUntil = v615 + 0.85
									end

									Unit = t3.stuckRecoveryDirection
								end
							end
						elseif t3.stuckRecoveryUntil <= v615 then
							t3.stuckRecoveryDirection = Vector3.zero
						end
					elseif t3.stuck and Position2 then
						v638 = v68()
						v626 = v638 and v39(v638 - Position) or v39(Position2 - Position)

						if v626.Magnitude > 0.05 then
							Unit2 = v626.Unit
							ok = not (not (t3.stuckRecoveryDirection.Magnitude < 0.05) and not (t3.stuckRecoveryUntil <= v615))

							if ok then
								t17 = {
									Unit2,
									v71(Unit2, 35),
									v71(Unit2, -35),
									v71(Unit2, 70),
									v71(Unit2, -70)
								}
								Unit3 = Unit2
								v631 = -math.huge
								v632, v633, v634 = ipairs(t17)

								for _, v in v632, v633, v634 do
									v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

									if v631 < v635 then
										v631 = v635
										Unit3 = v.Unit
									end
								end

								t3.stuckRecoveryDirection = Unit3
								t3.stuckRecoveryUntil = v615 + 0.85
								Unit = t3.stuckRecoveryDirection
							else
								stuckRecoveryDirection = t3.stuckRecoveryDirection
								ok = not not (stuckRecoveryDirection:Dot(Unit2) < 0.75)

								if ok then
									t17 = {
										Unit2,
										v71(Unit2, 35),
										v71(Unit2, -35),
										v71(Unit2, 70),
										v71(Unit2, -70)
									}
									Unit3 = Unit2
									v631 = -math.huge
									v632, v633, v634 = ipairs(t17)

									for _, v in v632, v633, v634 do
										v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

										if v631 < v635 then
											v631 = v635
											Unit3 = v.Unit
										end
									end

									t3.stuckRecoveryDirection = Unit3
									t3.stuckRecoveryUntil = v615 + 0.85
								end

								Unit = t3.stuckRecoveryDirection
							end
						end
					elseif t3.stuckRecoveryUntil <= v615 then
						t3.stuckRecoveryDirection = Vector3.zero
					end
				elseif t3.edgeRecoveryDirection.Magnitude < 0.05 or t3.edgeRecoveryUntil <= v615 then
					t3.edgeRecoveryDirection = v616.Unit
					t3.edgeRecoveryAt = v615
					t3.edgeRecoveryUntil = v615 + 0.72
					Unit = t3.edgeRecoveryDirection

					if t3.stuck and Position2 then
						v638 = v68()
						v626 = v638 and v39(v638 - Position) or v39(Position2 - Position)

						if v626.Magnitude > 0.05 then
							Unit2 = v626.Unit
							ok = not (not (t3.stuckRecoveryDirection.Magnitude < 0.05) and not (t3.stuckRecoveryUntil <= v615))

							if ok then
								t17 = {
									Unit2,
									v71(Unit2, 35),
									v71(Unit2, -35),
									v71(Unit2, 70),
									v71(Unit2, -70)
								}
								Unit3 = Unit2
								v631 = -math.huge
								v632, v633, v634 = ipairs(t17)

								for _, v in v632, v633, v634 do
									v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

									if v631 < v635 then
										v631 = v635
										Unit3 = v.Unit
									end
								end

								t3.stuckRecoveryDirection = Unit3
								t3.stuckRecoveryUntil = v615 + 0.85
								Unit = t3.stuckRecoveryDirection
							else
								stuckRecoveryDirection = t3.stuckRecoveryDirection
								ok = not not (stuckRecoveryDirection:Dot(Unit2) < 0.75)

								if ok then
									t17 = {
										Unit2,
										v71(Unit2, 35),
										v71(Unit2, -35),
										v71(Unit2, 70),
										v71(Unit2, -70)
									}
									Unit3 = Unit2
									v631 = -math.huge
									v632, v633, v634 = ipairs(t17)

									for _, v in v632, v633, v634 do
										v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

										if v631 < v635 then
											v631 = v635
											Unit3 = v.Unit
										end
									end

									t3.stuckRecoveryDirection = Unit3
									t3.stuckRecoveryUntil = v615 + 0.85
								end

								Unit = t3.stuckRecoveryDirection
							end
						end
					elseif t3.stuckRecoveryUntil <= v615 then
						t3.stuckRecoveryDirection = Vector3.zero
					end
				else
					if t3.edgeRecoveryDirection:Dot(v616) < 0.92 then
						t3.edgeRecoveryDirection = v616.Unit
						t3.edgeRecoveryAt = v615
						t3.edgeRecoveryUntil = v615 + 0.72
					end

					Unit = t3.edgeRecoveryDirection

					if t3.stuck and Position2 then
						v638 = v68()
						v626 = v638 and v39(v638 - Position) or v39(Position2 - Position)

						if v626.Magnitude > 0.05 then
							Unit2 = v626.Unit

							if t3.stuckRecoveryDirection.Magnitude < 0.05 or t3.stuckRecoveryUntil <= v615 then
								t17 = {
									Unit2,
									v71(Unit2, 35),
									v71(Unit2, -35),
									v71(Unit2, 70),
									v71(Unit2, -70)
								}
								Unit3 = Unit2
								v631 = -math.huge
								v632, v633, v634 = ipairs(t17)

								for _, v in v632, v633, v634 do
									v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

									if v631 < v635 then
										v631 = v635
										Unit3 = v.Unit
									end
								end

								t3.stuckRecoveryDirection = Unit3
								t3.stuckRecoveryUntil = v615 + 0.85
								Unit = t3.stuckRecoveryDirection
							else
								if t3.stuckRecoveryDirection:Dot(Unit2) < 0.75 then
									t17 = {
										Unit2,
										v71(Unit2, 35),
										v71(Unit2, -35),
										v71(Unit2, 70),
										v71(Unit2, -70)
									}
									Unit3 = Unit2
									v631 = -math.huge
									v632, v633, v634 = ipairs(t17)

									for _, v in v632, v633, v634 do
										v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

										if v631 < v635 then
											v631 = v635
											Unit3 = v.Unit
										end
									end

									t3.stuckRecoveryDirection = Unit3
									t3.stuckRecoveryUntil = v615 + 0.85
								end

								Unit = t3.stuckRecoveryDirection
							end
						end
					elseif t3.stuckRecoveryUntil <= v615 then
						t3.stuckRecoveryDirection = Vector3.zero
					end
				end
			else
				v608 = nil
				huge = math.huge
				v610, v611, v612 = ipairs(v600)

				for _, v in v610, v611, v612 do
					if v.distance < huge then
						huge = v.distance
						v608 = v
					end
				end

				if t2.emergencySafeZone and v608 and huge <= t2.panicDistance and t3.stuck then
					v613 = v77(Position)

					if v613 then
						v614 = v39(v613 - Position)

						if v614.Magnitude > 0.05 then
							Unit = v614.Unit
							Position2 = v613
							t3.goalMode = "SafeZone"
							t3.assistMode = nil
							t3.assistTarget = nil
						end
					end
				end

				v615 = p117
				v616, v617 = v72(Position, Unit, Position2, Position.Y)
				t3.edgeRisk = v617
				t3.edgeDirection = v616

				if v617 and v616.Magnitude > 0.05 then
					ok2 = not (not (t3.edgeRecoveryDirection.Magnitude < 0.05) and not (t3.edgeRecoveryUntil <= v615))

					if ok2 then
						t3.edgeRecoveryDirection = v616.Unit
						t3.edgeRecoveryAt = v615
						t3.edgeRecoveryUntil = v615 + 0.72
						Unit = t3.edgeRecoveryDirection

						if t3.stuck and Position2 then
							v638 = v68()
							v626 = v638 and v39(v638 - Position) or v39(Position2 - Position)

							if v626.Magnitude > 0.05 then
								Unit2 = v626.Unit
								ok = not (not (t3.stuckRecoveryDirection.Magnitude < 0.05) and not (t3.stuckRecoveryUntil <= v615))

								if ok then
									t17 = {
										Unit2,
										v71(Unit2, 35),
										v71(Unit2, -35),
										v71(Unit2, 70),
										v71(Unit2, -70)
									}
									Unit3 = Unit2
									v631 = -math.huge
									v632, v633, v634 = ipairs(t17)

									for _, v in v632, v633, v634 do
										v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

										if v631 < v635 then
											v631 = v635
											Unit3 = v.Unit
										end
									end

									t3.stuckRecoveryDirection = Unit3
									t3.stuckRecoveryUntil = v615 + 0.85
									Unit = t3.stuckRecoveryDirection
								else
									stuckRecoveryDirection = t3.stuckRecoveryDirection
									ok = not not (stuckRecoveryDirection:Dot(Unit2) < 0.75)

									if ok then
										t17 = {
											Unit2,
											v71(Unit2, 35),
											v71(Unit2, -35),
											v71(Unit2, 70),
											v71(Unit2, -70)
										}
										Unit3 = Unit2
										v631 = -math.huge
										v632, v633, v634 = ipairs(t17)

										for _, v in v632, v633, v634 do
											v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

											if v631 < v635 then
												v631 = v635
												Unit3 = v.Unit
											end
										end

										t3.stuckRecoveryDirection = Unit3
										t3.stuckRecoveryUntil = v615 + 0.85
									end

									Unit = t3.stuckRecoveryDirection
								end
							end
						elseif t3.stuckRecoveryUntil <= v615 then
							t3.stuckRecoveryDirection = Vector3.zero
						end
					else
						edgeRecoveryDirection = t3.edgeRecoveryDirection
						ok2 = not not (edgeRecoveryDirection:Dot(v616) < 0.92)

						if ok2 then
							t3.edgeRecoveryDirection = v616.Unit
							t3.edgeRecoveryAt = v615
							t3.edgeRecoveryUntil = v615 + 0.72
						end

						Unit = t3.edgeRecoveryDirection

						if t3.stuck and Position2 then
							v638 = v68()
							v626 = v638 and v39(v638 - Position) or v39(Position2 - Position)

							if v626.Magnitude > 0.05 then
								Unit2 = v626.Unit
								ok = not (not (t3.stuckRecoveryDirection.Magnitude < 0.05) and not (t3.stuckRecoveryUntil <= v615))

								if ok then
									t17 = {
										Unit2,
										v71(Unit2, 35),
										v71(Unit2, -35),
										v71(Unit2, 70),
										v71(Unit2, -70)
									}
									Unit3 = Unit2
									v631 = -math.huge
									v632, v633, v634 = ipairs(t17)

									for _, v in v632, v633, v634 do
										v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

										if v631 < v635 then
											v631 = v635
											Unit3 = v.Unit
										end
									end

									t3.stuckRecoveryDirection = Unit3
									t3.stuckRecoveryUntil = v615 + 0.85
									Unit = t3.stuckRecoveryDirection
								else
									stuckRecoveryDirection = t3.stuckRecoveryDirection
									ok = not not (stuckRecoveryDirection:Dot(Unit2) < 0.75)

									if ok then
										t17 = {
											Unit2,
											v71(Unit2, 35),
											v71(Unit2, -35),
											v71(Unit2, 70),
											v71(Unit2, -70)
										}
										Unit3 = Unit2
										v631 = -math.huge
										v632, v633, v634 = ipairs(t17)

										for _, v in v632, v633, v634 do
											v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

											if v631 < v635 then
												v631 = v635
												Unit3 = v.Unit
											end
										end

										t3.stuckRecoveryDirection = Unit3
										t3.stuckRecoveryUntil = v615 + 0.85
									end

									Unit = t3.stuckRecoveryDirection
								end
							end
						elseif t3.stuckRecoveryUntil <= v615 then
							t3.stuckRecoveryDirection = Vector3.zero
						end
					end
				else
					if t3.edgeRecoveryUntil <= v615 then
						t3.edgeRecoveryDirection = Vector3.zero
					end

					if t3.stuck and Position2 then
						v625 = v68()
						v626 = v625
						v626 = v626 and v39(v625 - Position) or v39(Position2 - Position)

						if v626.Magnitude > 0.05 then
							Unit2 = v626.Unit
							ok = not (not (t3.stuckRecoveryDirection.Magnitude < 0.05) and not (t3.stuckRecoveryUntil <= v615))

							if ok then
								t17 = {
									Unit2,
									v71(Unit2, 35),
									v71(Unit2, -35),
									v71(Unit2, 70),
									v71(Unit2, -70)
								}
								Unit3 = Unit2
								v631 = -math.huge
								v632, v633, v634 = ipairs(t17)

								for _, v in v632, v633, v634 do
									v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

									if v631 < v635 then
										v631 = v635
										Unit3 = v.Unit
									end
								end

								t3.stuckRecoveryDirection = Unit3
								t3.stuckRecoveryUntil = v615 + 0.85
								Unit = t3.stuckRecoveryDirection
							else
								stuckRecoveryDirection = t3.stuckRecoveryDirection
								ok = not not (stuckRecoveryDirection:Dot(Unit2) < 0.75)

								if ok then
									t17 = {
										Unit2,
										v71(Unit2, 35),
										v71(Unit2, -35),
										v71(Unit2, 70),
										v71(Unit2, -70)
									}
									Unit3 = Unit2
									v631 = -math.huge
									v632, v633, v634 = ipairs(t17)

									for _, v in v632, v633, v634 do
										v635 = v69(Position, v, Position.Y) * 5 + v:Dot(Unit2) * 4

										if v631 < v635 then
											v631 = v635
											Unit3 = v.Unit
										end
									end

									t3.stuckRecoveryDirection = Unit3
									t3.stuckRecoveryUntil = v615 + 0.85
								end

								Unit = t3.stuckRecoveryDirection
							end
						elseif t2.smoothMovement and t3.path.Magnitude > 0.05 and not t3.stuck then
							v623 = math.clamp(t2.turnRate * math.clamp(p118 or 0.016666666666666666, 0.001, 0.1), 0, 1)
							v624 = v39(t3.path:Lerp(Unit, v623))

							if v624.Magnitude > 0.05 then
								Unit = v624.Unit
							end
						end
					elseif t3.stuckRecoveryUntil <= v615 then
						t3.stuckRecoveryDirection = Vector3.zero

						if t2.smoothMovement and t3.path.Magnitude > 0.05 and not t3.stuck then
							clamp = math.clamp
							turnRate = t2.turnRate
							clamp2 = math.clamp
							v621 = p118 or 0.016666666666666666
							v622 = turnRate * clamp2(v621, 0.001, 0.1)
							v623 = clamp(v622, 0, 1)
							v624 = v39(t3.path:Lerp(Unit, v623))

							if v624.Magnitude > 0.05 then
								Unit = v624.Unit
							end
						end
					elseif t2.smoothMovement and t3.path.Magnitude > 0.05 and not t3.stuck then
						clamp = math.clamp
						turnRate = t2.turnRate
						clamp2 = math.clamp
						v621 = p118 or 0.016666666666666666
						v622 = turnRate * clamp2(v621, 0.001, 0.1)
						v623 = clamp(v622, 0, 1)
						v624 = v39(t3.path:Lerp(Unit, v623))

						if v624.Magnitude > 0.05 then
							Unit = v624.Unit
						end
					end
				end
			end
		end

		t3.path = Unit

		if v586.AutoRotate ~= true then
			v586.AutoRotate = true
		end

		v586:Move(Unit, false)

		local v753 = v40()
		local dashLastCount = v753 and tonumber(v753:GetAttribute("DashCount")) or nil

		if not dashLastCount or t3.dashLastCount == nil or dashLastCount == t3.dashLastCount then
			if t3.dashLastRequestAt > 0 and p117 - t3.dashLastRequestAt > 0.35 and p117 - t3.dashAt > 0.35 and t3.dashStatus == "requested:waiting-game-client" then
				t3.dashStatus = "no-dash-state-change"
			end
		else
			t3.dashStatus = "active:count " .. tostring(dashLastCount)
			t3.dashLastCount = dashLastCount
		end

		if v537(Position, v600, v39(Position2 - Position).Magnitude) then
			local sideGapDirection = v486(Position, Unit, v600)

			if t3.sideGapDirection.Magnitude > 0.05 and os.clock() < t3.sideGapUntil then
				sideGapDirection = t3.sideGapDirection
			elseif t3.edgeRisk and t3.edgeRecoveryDirection.Magnitude > 0.05 then
				sideGapDirection = t3.edgeRecoveryDirection
			elseif t3.stuck and t3.stuckRecoveryDirection.Magnitude > 0.05 then
				sideGapDirection = t3.stuckRecoveryDirection
			end

			v525(sideGapDirection, p117)
		end
	end
end

local function v756(p119)
	if p119 - t3.catcherTargetAt < 0.15 then
		return
	end

	t3.catcherTargetAt = p119
	table.clear(t3.catcherTargets)

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer and player.Parent then
			if player:GetAttribute("GameRole") == "Runner" and player:GetAttribute("RunState") == "Active" then
				local Character = player.Character
				local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
				local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

				if Humanoid and Humanoid.Health > 0 and HumanoidRootPart and Character:GetAttribute("Ragdolled") ~= true then
					t3.catcherTargets[#t3.catcherTargets + 1] = player
				end
			end
		end
	end
end
local function v762(p120, p121)
	local v763 = v43(p120)

	if not v763 then
		return Vector3.zero
	end

	local v764 = t3.catcherVelocity[p120]

	if not v764 then
		local t20 = {
			velocity = v39(v763.AssemblyLinearVelocity),
			time = p121
		}

		t3.catcherVelocity[p120] = t20

		return t20.velocity
	end

	local v766 = v39(v763.AssemblyLinearVelocity)
	local v767 = math.clamp(math.clamp(p121 - v764.time, 0.01, 0.25) * t2.catcherSmoothing, 0, 1)

	v764.velocity = v764.velocity:Lerp(v766, v767)
	v764.time = p121

	return v764.velocity
end
local function v768(p122)
	v73()

	local v769 = v43(p122)

	return v769 and v75(v769.Position) ~= nil and (v74(v769.Position, t4.a) or v74(v769.Position, t4.b))
end
local function v770(p123, p124)
	v756(p123)

	local v771
	local v772
	local v773
	local catcherTarget = t3.catcherTarget
	local v775 = math.max(v58(), 1)

	for _, catcherTarget2 in ipairs(t3.catcherTargets) do
		local v778 = v43(catcherTarget2)

		if v778 then
			local Position = v778.Position
			local v780 = v762(catcherTarget2, p123)
			local v781 = Position + v780 * t2.catcherPrediction
			local Magnitude = v39(Position - p124).Magnitude
			local Magnitude2 = v39(v781 - p124).Magnitude
			local v784 = v768(catcherTarget2)
			local v785 = Magnitude2 + math.min(Magnitude2 / v775 * 10, 30) + Magnitude * 0.05

			if t2.smartPriority and v780.Magnitude >= 4 then
				v785 -= 6
			end

			if v784 then
				v785 += 18
			end

			if catcherTarget2 == catcherTarget then
				v773 = v785
			end

			if not v772 or v785 < v772 then
				v771 = catcherTarget2
				v772 = v785
			end
		end
	end

	if catcherTarget and v773 and v772 and catcherTarget ~= v771 and v773 <= v772 + 8 then
		v771 = catcherTarget
	end

	t3.catcherTarget = v771

	return v771
end
local function v786(p125, p126, p127)
	local v787 = v39(p126 - p125.Position)

	if v787.Magnitude < 0.05 then
		return Vector3.zero
	end

	local Unit = v787.Unit

	if t2.smoothTurn and t3.catcherPath and t3.catcherPath.Magnitude > 0.05 then
		local v789 = math.clamp(1 - math.exp(-math.max(t2.turnRateCatcher, 1) * math.max(p127, 0.01)), 0, 1)
		local v790 = t3.catcherPath:Lerp(Unit, v789)

		if v790.Magnitude > 0.05 then
			Unit = v790.Unit
		end
	end

	t3.catcherPath = Unit

	return Unit
end
local function v791()
	local v792 = v40()

	return v792 and v792:GetAttribute("TackleActive") == true
end
local function v793(p128, p129, p130)
	if not p128 or not p130 or v791() then
		return
	end

	local v794 = v43(p128)

	if not v794 then
		return
	end

	local v795 = v762(p128, p129)
	local v796 = v794.Position + v795 * ((ContactCatchConfig.Windup or 0.15) + (ContactCatchConfig.ActiveDuration or 0.1) * 0.5 + t3.ping)
	local v797 = v794.Position + v795 * t3.ping
	local v798 = t2.autoMelee and p129 - t3.lastMelee >= t2.meleeCooldown and v39(v796 - p130.Position).Magnitude <= t2.meleeRange
	local v799 = t2.autoTackle and p129 - t3.lastTackle >= t2.tackleCooldown and v39(v797 - p130.Position).Magnitude <= t2.tackleRange

	if t2.catcherAttackPriority == "Tackle First" then
		if v799 then
			pcall(TacklePrediction.request)
			t3.lastTackle = p129

			return
		end

		if v798 then
			t3.meleeId += 1
			pcall(MeleeEvent.FireServer, MeleeEvent, t3.meleeId)
			t3.lastMelee = p129
		end
	elseif t2.catcherAttackPriority == "Melee First" then
		if v798 then
			t3.meleeId += 1
			pcall(MeleeEvent.FireServer, MeleeEvent, t3.meleeId)
			t3.lastMelee = p129

			return
		end

		if v799 then
			pcall(TacklePrediction.request)
			t3.lastTackle = p129
		end
	elseif v795.Magnitude >= 5 and v799 then
		pcall(TacklePrediction.request)
		t3.lastTackle = p129
	elseif v798 then
		t3.meleeId += 1
		pcall(MeleeEvent.FireServer, MeleeEvent, t3.meleeId)
		t3.lastMelee = p129
	elseif v799 then
		pcall(TacklePrediction.request)
		t3.lastTackle = p129
	end
end
local function v800(p131, p132)
	if not v48() then
		t3.catcherTarget = nil
		t3.catcherPath = Vector3.zero

		return
	end

	local v801 = v43()
	local v802 = v41()

	if not v801 or not v802 or v802.Health <= 0 or v802.PlatformStand or v802.Sit then
		return
	end

	v64(p131)

	if not (t2.catcherChase or t2.autoTackle or t2.autoMelee or t2.followTarget) then
		t3.catcherTarget = nil
		t3.catcherPath = Vector3.zero

		return
	end

	local v803 = v770(p131, v801.Position)

	if not v803 then
		t3.catcherTarget = nil

		return
	end

	local v804 = v43(v803)

	if not v804 then
		t3.catcherTarget = nil

		return
	end

	local v805 = v804.Position + v762(v803, p131) * t2.catcherPrediction
	local v806 = v786(v801, v805, p132)

	if t2.catcherChase then
		if v806.Magnitude > 0.05 then
			v802.AutoRotate = true
			v802:Move(v806, false)
		end
	end

	if t2.autoTackle or t2.autoMelee then
		v793(v803, p131, v801)
	end

	if t2.followTarget then
		local CurrentCamera = workspace.CurrentCamera

		if CurrentCamera then
			CurrentCamera.CFrame = CurrentCamera.CFrame:Lerp(CFrame.lookAt(CurrentCamera.CFrame.Position, v805 + Vector3.new(0, 1.5, 0)), math.clamp(t2.cameraResponse, 0.01, 1))
		end
	end
end

local v808, v809, v810, v811, v812, v813, v814, v815, v816, v817
local v818, v819, v820, v821

do
	local function createPart(p133, p134, p135, p136, p137)
		local v823 = p133[p134]

		if v823 and v823.Parent then
			return v823
		end

		local Part = Instance.new("Part")

		Part.Name = "NX_Utility"
		Part.Shape = Enum.PartType.Ball
		Part.Size = Vector3.new(p135, p135, p135)
		Part.Anchored = true
		Part.CanCollide = false
		Part.CanTouch = false
		Part.CanQuery = false
		Part.CastShadow = false
		Part.Material = Enum.Material.ForceField
		Part.Color = p136
		Part.Transparency = p137
		Part.Parent = workspace
		p133[p134] = Part

		return Part
	end

	v808 = function()
		if t5.goal and t5.goal.Parent then
			t5.goal:Destroy()
		end

		t5.goal = nil

		for k, threat in pairs(t5.threats) do
			if threat.Parent then
				threat:Destroy()
			end

			t5.threats[k] = nil
		end

		for k, hitboxe in pairs(t5.hitboxes) do
			if hitboxe.Parent then
				hitboxe:Destroy()
			end

			t5.hitboxes[k] = nil
		end
	end

	local function v829(p138)
		if not p138 then
			return ""
		end

		local ok, result = pcall(function()
			if not p138:IsA("TextButton") then
				if not p138:IsA("TextLabel") then
					return p138:GetAttribute("Text") or ""
				end
			end

			return p138.Text or ""
		end)

		if ok then
			ok = tostring(result or "")
		end

		ok = ok or ""

		return ok
	end
	local function v832(p139, p140)
		if not p139 or not p139:IsA("GuiButton") then
			return -math.huge
		end

		local Name = p139.Name
		local v834 = string.lower(Name or "") .. " " .. string.lower(v829(p139))
		local n9 = 0

		if p140 == "spin" then
			if v834:find("spin", 1, true) then
				n9 += 100
			end

			if v834:find("free", 1, true) then
				n9 += 20
			end

			if v834:find("roll", 1, true) then
				n9 += 12
			end

			if v834:find("claim", 1, true) then
				n9 -= 25
			end

			if v834:find("close", 1, true) then
				n9 -= 80
			end

			if v834:find("back", 1, true) then
				n9 -= 60
			end
		else
			if v834:find("spin", 1, true) then
				n9 += 90
			end

			if v834:find("wheel", 1, true) then
				n9 += 70
			end

			if v834:find("daily", 1, true) then
				n9 += 10
			end

			if v834:find("emote", 1, true) then
				n9 -= 100
			end

			if v834:find("close", 1, true) then
				n9 -= 50
			end
		end

		if not p139.Visible then
			n9 -= 100
		end

		if not p139.Active then
			n9 -= 20
		end

		return n9
	end
	local function v836(p141)
		local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

		if not PlayerGui then
			return nil
		end

		local v838
		local v839 = -math.huge
		local ok, result = pcall(function()
			return PlayerGui:GetDescendants()
		end)

		if not ok then
			return nil
		end

		for _, v in ipairs(result) do
			if v:IsA("GuiButton") and v.Visible and v.Active then
				local v844 = v832(v, p141)

				if v839 < v844 then
					v838 = v
					v839 = v844
				end
			end
		end

		if not ((p141 == "spin" and 90 or 70) <= v839) then
			return nil
		end

		return v838
	end
	local function v845(p142, p143)
		local t21 = {}
		local Parent = p142
		local v848 = p143 or 5

		for i = 1, v848 do
			if not Parent then
				break
			end

			local v850 = tostring(Parent.Name or "")
			local v851 = v829(Parent)

			if v850 ~= "" then
				table.insert(t21, v850)
			end

			if v851 ~= "" then
				table.insert(t21, v851)
			end

			Parent = Parent.Parent
		end

		return string.lower(table.concat(t21, " "))
	end
	local function v852(p144)
		local v853 = v829(p144)

		if v853 ~= "" then
			return v853
		end

		local ok, result = pcall(function()
			return p144:GetDescendants()
		end)

		if not ok then
			return ""
		end

		for i = 1, math.min(#result, 12) do
			local v857 = result[i]

			if not v857:IsA("TextLabel") and not v857:IsA("TextButton") then
				continue
			end

			local v858 = tostring(v857.Text or "")

			if v858 ~= "" then
				return v858
			end
		end

		return ""
	end

	v809 = function(p145)
		local now = os.clock()

		if not p145 and now - t3.journeyRequestAt < 1.5 then
			return false
		end

		t3.journeyRequestAt = now

		if not pcall(function()
			JourneyEvent:FireServer("Get")
		end) then
			t3.journeyStatus = "Journey state request failed"

			return false
		end

		return true
	end
	v810 = function()
		if not t3.journeyLoaded then
			return 0
		end

		local TrackId = JourneyConfig.TrackId
		local v861 = math.max(1, tonumber(t3.journeyTier) or 1)
		local v862 = t3.journeyPremium == true
		local journeyClaims = t3.journeyClaims or {}
		local n10 = 0

		for i = 1, v861 do
			local v866 = JourneyConfig.Rewards[i]

			if v866 then
				local Free = v866.Free

				if Free and journeyClaims[TrackId .. ":" .. tostring(Free.Key)] ~= true then
					n10 += 1
				end

				if v862 then
					local Premium = v866.Premium

					if Premium and journeyClaims[TrackId .. ":" .. tostring(Premium.Key)] ~= true then
						n10 += 1
					end
				end
			end
		end

		return n10
	end
	v811 = function(p146)
		if not t2.autoClaimJourneyRewards and not p146 then
			t3.journeyStatus = "disabled"

			return false
		end

		if LocalPlayer:GetAttribute("InMatch") == true then
			t3.journeyStatus = "waiting for lobby"

			return false
		end

		local now = os.clock()

		if now < (t3.journeyNextClaimAt or -math.huge) then
			return false
		end

		if t3.journeyClaimInFlight then
			t3.journeyStatus = "claim request pending"

			return false
		end

		if not t3.journeyLoaded then
			t3.journeyManualPending = p146 == true or t3.journeyManualPending
			t3.journeyStatus = "loading journey state"
			v809(true)

			return false
		end

		local journeySeasonId = t3.journeySeasonId or JourneyConfig.SeasonId

		if type(journeySeasonId) ~= "string" or journeySeasonId == "" then
			t3.journeyStatus = "season unavailable"

			return false
		end

		local v871 = v810()

		if v871 <= 0 and not p146 then
			t3.journeyStatus = "no claimable rewards"
			t3.journeyNextClaimAt = now + 2.5

			return false
		end

		t3.journeyClaimInFlight = true
		t3.journeyManualPending = false
		t3.journeyLastClaimAt = now
		t3.journeyNextClaimAt = now + 2.5

		local journeyStatus = v871 > 0

		if journeyStatus then
			journeyStatus = string.format("claiming %d reward%s", v871, v871 == 1 and "" or "s")
		end

		t3.journeyStatus = journeyStatus or "claiming available rewards"

		if pcall(function()
			JourneyEvent:FireServer("ClaimAll", nil, journeySeasonId)
		end) then
			task.delay(1.25, function()
				if t3.journeyClaimInFlight then
					t3.journeyClaimInFlight = false
					t3.journeyStatus = "waiting for confirmation"
					v809(true)
				end
			end)

			return true
		end

		t3.journeyClaimInFlight = false
		t3.journeyStatus = "claim request failed"
		t3.journeyNextClaimAt = now + 1

		return false
	end
	v812 = function()
		local v873 = (t2.mapVoteSelections or {})[1]

		if v873 and table.find(t6, v873) then
			return v873
		end

		return nil
	end
	v813 = function(p147)
		t3.debugLastError = tostring(p147 or "")
		t3.debugLastErrorAt = os.clock()
	end

	local function v874()
		if t3.debugGui and t3.debugGui.Parent and t3.debugLabel then
			if t3.debugLabel.Parent then
				return t3.debugGui, t3.debugLabel
			end
		end

		local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 5)

		if not PlayerGui then
			return nil, nil
		end

		local NX_FullDebug = PlayerGui:FindFirstChild("NX_FullDebug")

		if NX_FullDebug then
			NX_FullDebug:Destroy()
		end

		local ScreenGui = Instance.new("ScreenGui")

		ScreenGui.Name = "NX_FullDebug"
		ScreenGui.ResetOnSpawn = false
		ScreenGui.IgnoreGuiInset = true
		ScreenGui.DisplayOrder = 9999
		ScreenGui.Enabled = false
		ScreenGui.Parent = PlayerGui

		local Frame = Instance.new("Frame")

		Frame.Name = "Panel"
		Frame.Size = UDim2.fromOffset(470, 360)
		Frame.Position = UDim2.fromOffset(10, 70)
		Frame.BackgroundTransparency = 0.12
		Frame.BackgroundColor3 = Color3.fromRGB(10, 14, 22)
		Frame.BorderSizePixel = 0
		Frame.Parent = ScreenGui

		local UICorner = Instance.new("UICorner")

		UICorner.CornerRadius = UDim.new(0, 8)
		UICorner.Parent = Frame

		local TextLabel = Instance.new("TextLabel")

		TextLabel.Name = "Status"
		TextLabel.Size = UDim2.new(1, -20, 1, -20)
		TextLabel.Position = UDim2.fromOffset(10, 10)
		TextLabel.BackgroundTransparency = 1
		TextLabel.TextColor3 = Color3.fromRGB(235, 240, 250)
		TextLabel.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel.TextYAlignment = Enum.TextYAlignment.Top
		TextLabel.Font = Enum.Font.Code
		TextLabel.TextSize = 12
		TextLabel.TextWrapped = false
		TextLabel.Text = "NEOX HUB | FULL DEBUG"
		TextLabel.Parent = Frame
		t3.debugGui = ScreenGui
		t3.debugLabel = TextLabel

		return ScreenGui, TextLabel
	end

	v814 = function(p148)
		if not t3.debugEnabled then
			if t3.debugGui then
				t3.debugGui.Enabled = false
			end

			return
		end

		local v881, v882 = v874()

		if not v881 or not v882 then
			return
		end

		v881.Enabled = true

		local v883 = v40()
		local v884 = v41()
		local v885 = v43()
		local Position = v885 and v885.Position or Vector3.zero
		local Magnitude = t3.goal and v39(t3.goal - Position).Magnitude or -1
		local WalkSpeed = v884 and v884.WalkSpeed or -1
		local Health = v884 and v884.Health or -1
		local name = t4.a and t4.a.name or "nil"
		local name2 = t4.b and t4.b.name or "nil"
		local v892 = t3.threats[1]
		local debugLastError = t3.debugLastError ~= nil and t3.debugLastError ~= "" and t3.debugLastError or "none"
		local v894 = t3.debugLastErrorAt > 0 and math.max(0, p148 - t3.debugLastErrorAt) or -1
		local v895 = t3.wheelLastStateAt > 0 and math.max(0, p148 - t3.wheelLastStateAt) or -1
		local v896 = t3.journeyLastStateAt > 0 and math.max(0, p148 - t3.journeyLastStateAt) or -1
		local v897 = t3.mapVoteLastStateAt > 0 and math.max(0, p148 - t3.mapVoteLastStateAt) or -1
		local v898 = v812() or "none"
		local path = t3.path or Vector3.zero
		local t22 = {}
		local s1 = "NEOX HUB | FULL DEBUG"
		local v902 = string.format("Role=%s | RunState=%s | InMatch=%s | ClientReady=%s", tostring(v45()), tostring(v46()), tostring(LocalPlayer:GetAttribute("InMatch")), tostring(LocalPlayer:GetAttribute("ClientReady")))
		local v903 = string.format("MovementLocked=%s | Ragdolled=%s | GearMotion=%s | HP=%.1f | WalkSpeed=%.1f", tostring(v883 and v883:GetAttribute("MovementLocked")), tostring(v883 and v883:GetAttribute("Ragdolled")), tostring(v883 and v883:GetAttribute("GearMotion")), Health, WalkSpeed)
		local v904 = string.format("Position=%.1f, %.1f, %.1f | GoalMode=%s | GoalDistance=%.1f", Position.X, Position.Y, Position.Z, tostring(t3.goalMode), Magnitude)
		local v905 = string.format("SafeA=%s | SafeB=%s | Cached=%s", name, name2, tostring(t4.cached))
		local v906 = string.format("Route=%s -> %s | Complete=%s | Stuck=%s | EdgeRisk=%s", tostring(t3.routeStartSide or "none"), tostring(t3.routeTargetSide or "none"), tostring(t3.routeComplete), tostring(t3.stuck), tostring(t3.edgeRisk))
		local v907 = string.format("Assist=%s | Revive=%s | Gem=%s | SideGap=%s", tostring(t3.assistMode or "none"), t3.reviveStarted and "started" or "idle", t3.gemTarget and t3.gemTarget.Parent and t3.gemTarget.Name or "none", t3.sideGapReason ~= "" and t3.sideGapReason or "none")
		local s2 = "Threats=%d | Threat0=%s"
		local v909 = #t3.threats
		local v910 = v892

		if v910 then
			v910 = string.format("d=%.1f gap=%.1f t=%.2f risk=%s", v892.distance or -1, v892.interceptGap or -1, v892.interceptTime or -1, tostring(v892.collisionRisk))
		end

		local v911 = string.format(s2, v909, v910 or "none")
		local v912 = string.format("Dash=%s | DashCount=%s | Path=%.2f, %.2f", tostring(t3.dashStatus), tostring(t3.dashLastCount), path.X, path.Z)
		local v913 = string.format("CatcherTarget=%s | Chase=%s | Tackle=%s | Melee=%s", t3.catcherTarget and t3.catcherTarget.Name or "none", tostring(t2.catcherChase), tostring(t2.autoTackle), tostring(t2.autoMelee))
		local v914 = string.format("Wheel=%s | Credits=%d | Spins=%d | Spinning=%s | StateAge=%.2fs", tostring(t3.wheelStatus), math.floor(tonumber(t3.wheelCredits) or 0), tonumber(t3.wheelSpinCount) or 0, tostring(t3.wheelSpinning), v895)
		local v915 = string.format("Journey=%s | Loaded=%s | Tier=%d | Claims=%d | StateAge=%.2fs", tostring(t3.journeyStatus), tostring(t3.journeyLoaded), tonumber(t3.journeyTier) or 1, tonumber(t3.journeyClaimCount) or 0, v896)
		local v916 = string.format("MapVote=%s | Phase=%s | Selected=%s | StateAge=%.2fs", tostring(t3.mapVoteStatus), tostring(t3.mapVotePhase), v898, v897)
		local v917 = string.format("AutoRun=%s | AutoSpin=%s | AutoClaim=%s | AutoVote=%s", tostring(t2.runnerEnabled), tostring(t2.autoSpinWheel), tostring(t2.autoClaimJourneyRewards), tostring(t2.autoMapVote))
		local s3 = "Ping=%d ms | LastErrorAge=%.2fs | LastError=%s"
		local v919 = tonumber(t3.ping) or 0

		do
			local values = table.pack(s1, v902, v903, v904, v905, v906, v907, v911, v912, v913, v914, v915, v916, v917, string.format(s3, math.floor(v919 * 1000 + 0.5), v894, debugLastError))

			table.move(values, 1, values.n, 1, t22)
		end

		v882.Text = table.concat(t22, "\n")
	end
	v815 = function()
		if not (MapVoteState and MapVoteState:IsA("StringValue")) then
			t3.mapVoteOpen = false
			t3.mapVotePhase = "Unavailable"

			return nil
		end

		local ok, result = pcall(function()
			return HttpService:JSONDecode(MapVoteState.Value)
		end)

		if not ok or type(result) ~= "table" then
			t3.mapVoteOpen = false
			t3.mapVotePhase = "Waiting"

			return nil
		end

		local options = type(result.options) == "table" and result.options or {}
		local mapVoteOptionIds = {}

		for i = 1, math.min(#options, #t6) do
			local v926 = options[i]

			if type(v926) == "table" then
				mapVoteOptionIds[i] = v926.id or v926.Id or v926.key or v926.Key
			end
		end

		t3.mapVoteOptionIds = mapVoteOptionIds
		t3.mapVoteToken = result.token
		t3.mapVotePhase = tostring(result.phase or "Waiting")
		t3.mapVoteOpen = t3.mapVotePhase == "Voting"
		t3.mapVoteLastStateAt = os.clock()

		return result
	end
	v816 = function(p149)
		if not t2.autoMapVote and not p149 then
			t3.mapVoteStatus = "disabled"

			return false
		end

		if LocalPlayer:GetAttribute("InMatch") == true then
			t3.mapVoteStatus = "waiting for lobby"

			return false
		end

		if LocalPlayer:GetAttribute("ClientReady") ~= true then
			t3.mapVoteStatus = "waiting for client"

			return false
		end

		if LocalPlayer:GetAttribute("AFK") == true then
			t3.mapVoteStatus = "waiting - AFK"

			return false
		end

		if Session:GetAttribute("GlobalPaused") == true then
			t3.mapVoteStatus = "paused"

			return false
		end

		local v927 = v815()

		if not v927 or t3.mapVotePhase ~= "Voting" then
			t3.mapVoteStatus = "waiting for vote"

			return false
		end

		local v928 = v812()

		if not v928 then
			t3.mapVoteStatus = "choose Map 1, Map 2, or Map 3"

			return false
		end

		local v929 = table.find(t6, v928)
		local v930 = v929 and t3.mapVoteOptionIds[v929]

		if v930 == nil then
			t3.mapVoteStatus = v928 .. " is unavailable"

			return false
		end

		local mapVoteToken = t3.mapVoteToken

		if mapVoteToken == nil then
			t3.mapVoteStatus = "vote token unavailable"

			return false
		end

		local votes = type(v927.votes) == "table" and v927.votes or nil

		if (votes and (votes[tostring(LocalPlayer.UserId)] or votes[LocalPlayer.UserId]) or nil) == v930 then
			t3.mapVoteStatus = v928 .. " already selected"

			return true
		end

		local now = os.clock()

		if now - t3.mapVoteLastActionAt < 0.75 then
			return false
		end

		if not pcall(function()
			MapVoteEvent:FireServer("Vote", v930, mapVoteToken)
		end) then
			t3.mapVoteStatus = "vote request failed"

			return false
		end

		t3.mapVoteLastActionAt = now
		t3.mapVoteStatus = v928 .. " vote sent"

		if t2.mapVoteAnnounce then
			pcall(function()
				v33:Notify({
					Title = "Map Voting",
					Content = "Voted for " .. v928 .. ".",
					Duration = 2.5,
					Icon = "map"
				})
			end)
		end

		return true
	end

	local function v934()
		local ok, result = pcall(function()
			return workspace:GetServerTimeNow()
		end)

		if not ok or type(result) ~= "number" then
			return os.time()
		end

		return result
	end

	v817 = function()
		local v937 = tonumber(t3.wheelNextFreeAt)

		v937 = v937 or 0

		if v937 <= 0 then
			return 0
		end

		if v937 < 100000000 then
			return math.max(0, v937)
		end

		return math.max(0, v937 - v934())
	end

	local function v938(p150)
		local wheelStatus = p150 or t3.wheelStatus

		t3.wheelStatus = tostring(wheelStatus or "waiting")
		t3.wheelStatusAt = os.clock()
	end

	v818 = function(p151, p152)
		if not p152 then
			if p151 - t3.wheelStateRequestAt < 1.25 then
				return false
			end
		end

		t3.wheelStateRequestAt = p151

		local ok = pcall(function()
			SpinWheelEvent:FireServer("State")
		end)

		t3.wheelEventReady = ok

		if not ok then
			v938("state request failed")

			return false
		end

		return true
	end

	local function v941(p153)
		if type(p153) ~= "table" then
			return
		end

		local wheelCredits = tonumber(p153.credits)

		t3.wheelCredits = wheelCredits or 0
		t3.wheelNextFreeAt = tonumber(p153.nextFreeAt) or 0
		t3.wheelPurchasesAvailable = p153.purchasesAvailable == true
		t3.wheelDiscountAvailable = p153.discountAvailable == true
	end

	v819 = function(p154)
		if not t2.autoSpinWheel and not p154 then
			return false, "disabled"
		end

		if LocalPlayer:GetAttribute("InMatch") == true then
			return false, "cannot spin in match"
		end

		if t3.wheelSpinning then
			return false, "spinning"
		end

		local now = os.clock()
		local v944 = tonumber(t3.wheelNextAttemptAt) or -math.huge

		if now < v944 then
			return false, string.format("cooldown %.1fs", v944 - now)
		end

		local v945 = math.max(1, math.floor(tonumber(t2.wheelMinimumCredits) or 1))
		local v946 = math.floor(tonumber(t3.wheelCredits) or 0)

		if v946 < v945 then
			return false, string.format("not enough credits (%d/%d)", v946, v945)
		end

		return true, "ready"
	end

	local function v947(p155, p156, p157)
		if not t2.wheelAnnounce then
			return
		end

		pcall(function()
			v33:Notify({
				Title = p155,
				Content = p156,
				Duration = 2.5,
				Icon = p157 or "circle-dot"
			})
		end)
	end

	v820 = function(p158)
		local v948, v949 = v819(p158)

		if not v948 then
			v938(v949)

			return false
		end

		local now = os.clock()
		local v951 = math.clamp(tonumber(t2.wheelSpinInterval) or 6, 5.5, 30)

		t3.wheelSpinning = true
		t3.wheelSpinRequestAt = now
		t3.wheelNextAttemptAt = now + v951
		t3.wheelActionAt = now
		t3.wheelSpinCount += 1
		v938("spin requested")

		if not pcall(function()
			SpinWheelEvent:FireServer("Spin")
		end) then
			t3.wheelSpinning = false
			t3.wheelNextAttemptAt = now + 1
			v938("spin request failed")

			return false
		end

		if p158 then
			v947("Lucky Wheel", "Spinning now...", "zap")
		else
			v947("Lucky Wheel", string.format("Auto spin #%d.", t3.wheelSpinCount), "circle-dot")
		end

		task.delay(0.85, function()
			t3.wheelSpinning = false
			v818(os.clock(), true)
		end)

		return true
	end

	local function v952(p159)
		if not t2.autoSpinWheel then
			v938("disabled")

			return
		end

		v818(p159, false)

		local v953, v954 = v819(false)

		if v953 then
			v820(false)

			return
		end

		v938(v954)
	end

	v821 = function(p160)
		if p160 - t3.utilityTick < 0.25 then
			return
		end

		t3.utilityTick = p160

		if t2.autoSpinWheel then
			v952(p160)
		end

		if t2.showThreats or t2.showThreatUtility then
			if v47() then
				local v955 = v43()
				local v956 = v955 and v221(p160, v955.Position) or {}

				for i = 1, math.min(#v956, 8) do
					local v958 = v956[i]

					createPart(t5.threats, i, v958.danger * 2, Color3.fromRGB(255, 90, 90), 0.82).CFrame = CFrame.new(v958.position)
				end

				for i = #v956 + 1, #t5.threats do
					local v960 = t5.threats[i]

					if v960 and v960.Parent then
						v960:Destroy()
					end

					t5.threats[i] = nil
				end
			end
		else
			for k, threat in pairs(t5.threats) do
				if threat.Parent then
					threat:Destroy()
				end

				t5.threats[k] = nil
			end
		end

		if t2.showGoal and t2.showGoalUtility and t3.goal then
			local goal = t5.goal

			if not goal or not goal.Parent then
				goal = Instance.new("Part")
				goal.Name = "NX_Goal"
				goal.Shape = Enum.PartType.Ball
				goal.Size = Vector3.new(2.5, 2.5, 2.5)
				goal.Anchored = true
				goal.CanCollide = false
				goal.CanTouch = false
				goal.CanQuery = false
				goal.CastShadow = false
				goal.Material = Enum.Material.ForceField
				goal.Color = Color3.fromRGB(80, 200, 255)
				goal.Transparency = 0.45
				goal.Parent = workspace
				t5.goal = goal
			end

			goal.CFrame = CFrame.new(t3.goal)
		elseif t5.goal then
			if t5.goal.Parent then
				t5.goal:Destroy()
			end

			t5.goal = nil
		end

		if t2.showHitboxes then
			local v964 = v45()
			local t23 = {}

			for _, player in ipairs(Players:GetPlayers()) do
				if player ~= LocalPlayer and player.Parent then
					local attribute = player:GetAttribute("GameRole")
					local v969 = (v964 == "Runner" and attribute == "Catcher" or v964 == "Catcher" and attribute == "Runner") and v43(player) or nil

					if v969 then
						t23[player] = true

						local Part = t5.hitboxes[player]

						if not Part or not Part.Parent then
							Part = Instance.new("Part")
							Part.Name = "NX_Hitbox"
							Part.Shape = Enum.PartType.Ball
							Part.Anchored = true
							Part.CanCollide = false
							Part.CanTouch = false
							Part.CanQuery = false
							Part.CastShadow = false
							Part.Material = Enum.Material.ForceField
							Part.Color = Color3.fromRGB(255, 180, 80)
							Part.Transparency = 0.75
							Part.Parent = workspace
							t5.hitboxes[player] = Part
						end

						local v971 = ContactCatchConfig.RunnerRadius * 2

						Part.Size = Vector3.new(v971, v971, v971)
						Part.CFrame = CFrame.new(v969.Position)
					end
				end
			end

			for k, hitboxe in pairs(t5.hitboxes) do
				if not t23[k] then
					if hitboxe.Parent then
						hitboxe:Destroy()
					end

					t5.hitboxes[k] = nil
				end
			end
		else
			for k, hitboxe in pairs(t5.hitboxes) do
				if hitboxe.Parent then
					hitboxe:Destroy()
				end

				t5.hitboxes[k] = nil
			end
		end
	end
	ArmoryEvent.OnClientEvent:Connect(function(p161, p162)
		if p161 == "State" and type(p162) == "table" then
			t3.armory = p162
			t3.armory.abilities = t3.armory.abilities or {}
		end
	end)
	RescueEvent.OnClientEvent:Connect(function(p163, p164)
		if p163 == "Cancelled" then
			if t3.reviveTarget then
				if t3.reviveTarget.UserId == p164 then
					t3.reviveStarted = false
					t3.reviveStartAt = 0
				end
			end
		end
	end)
	LocalPlayer.CharacterAdded:Connect(function()
		t3.profile = nil
		t3.profileRole = nil
		t3.lastMovePosition = nil
		t3.moveCommandAt = -math.huge
		t3.goal = nil
		t3.goalMode = "SafeZone"
		t3.goalSide = nil
		t3.routeActive = false
		t3.routeComplete = false
		t3.routeStartSide = nil
		t3.routeTargetSide = nil
		t3.routeCompletePosition = nil
		t3.routeCompleteAt = -math.huge
		t3.gemTarget = nil
		t3.reviveTarget = nil
		t3.reviveStarted = false
		t3.reviveStartAt = 0
		t3.threatHistory = {}
		t3.threats = {}
		t3.catchers = {}
		t3.catcherTargets = {}
		t3.dashAt = -math.huge
		t3.dashStatus = "idle"
		t3.dashLastRequestAt = -math.huge
		t3.dashLastCount = nil
		t3.edgeRecoveryDirection = Vector3.zero
		t3.edgeRecoveryUntil = -math.huge
		t3.stuckRecoveryDirection = Vector3.zero
		t3.stuckRecoveryUntil = -math.huge
		t3.armoryAt = -math.huge
		t3.armory = {
			loaded = false,
			abilities = {}
		}
		t3.wheelScanAt = -math.huge
		t3.wheelActionAt = -math.huge
		t3.wheelStatus = t2.autoSpinWheel and "starting" or "disabled"
		t3.wheelLastButton = nil
		t3.wheelCredits = 0
		t3.wheelNextFreeAt = 0
		t3.wheelPurchasesAvailable = false
		t3.wheelDiscountAvailable = false
		t3.wheelStateRequestAt = -math.huge
		t3.wheelSpinRequestAt = -math.huge
		t3.wheelNextAttemptAt = -math.huge
		t3.wheelEventReady = false
		t3.wheelSpinning = false
		t3.wheelLastStateAt = -math.huge
		t3.wheelStatusAt = -math.huge
		t3.wheelMinimumCredits = 1
	end)

	local ActiveMap = Game:FindFirstChild("ActiveMap")

	if ActiveMap and ActiveMap:IsA("ObjectValue") then
		ActiveMap.Changed:Connect(function()
			t4.cached = false
			t4.map = nil
			t3.mapCache = nil
			t3.mapCacheAt = -math.huge
			t3.safeCheckAt = -math.huge
			t3.safeCheckPosition = nil
			t7.map = nil
			t7.params = nil
			t3.goal = nil
			t3.goalSide = nil
			t3.routeActive = false
			t3.routeComplete = false
			t3.routeStartSide = nil
			t3.routeTargetSide = nil
			t3.routeCompletePosition = nil
			t3.routeCompleteAt = -math.huge
		end)
	end

	pcall(function()
		ArmoryEvent:FireServer("Get")
	end)
	task.spawn(function()
		pcall(function()
			ChickenOrHero:WaitForChild("Collectibles"):WaitForChild("GemEvent"):FireServer("Sync")
		end)
	end)
	SpinWheelEvent.OnClientEvent:Connect(function(p165, p166)
		if p165 ~= "State" or type(p166) ~= "table" then
			if p165 == "PromptProduct" then
				t3.wheelPurchasesAvailable = true
				v938("free credits unavailable")

				return
			end

			if type(p165) == "table" and p166 == nil then
				v941(p165)

				if t2.autoSpinWheel then
					v938("state refreshed")
					task.defer(function()
						v952(os.clock())
					end)
				end
			end

			return
		end

		v941(p166)
		t3.wheelLastStateAt = os.clock()

		if p166.result or p166.message then
			t3.wheelSpinning = false
		end

		if t2.autoSpinWheel then
			local v977 = tonumber(t3.wheelCredits) or 0
			local max = math.max
			local n11 = 1
			local floor = math.floor
			local v981 = max(n11, floor(tonumber(t2.wheelMinimumCredits) or 1))

			if v981 <= v977 then
				v938("ready")
			else
				v938(string.format("waiting - credits %d/%d", math.floor(v977), v981))
			end

			task.defer(function()
				if t2.autoSpinWheel and LocalPlayer:GetAttribute("InMatch") ~= true then
					v952(os.clock())
				end
			end)
		end
	end)
end

local function v982()
	return t2.disableBuiltinAFK and LocalPlayer:GetAttribute("InMatch") ~= true
end
local function v983(p167)
	if not v982() then
		t3.afkOverrideInLobby = false

		if not t2.disableBuiltinAFK then
			t3.afkOverrideStatus = "disabled"
		end

		return false
	end

	t3.afkOverrideInLobby = true

	local now = os.clock()

	if p167 ~= "attribute" and now - t3.afkOverrideLastRequestAt < t3.afkOverrideRequestInterval then
		return false
	end

	local ok = pcall(function()
		PlayerPreferences:FireServer("SetAFK", false)
	end)

	t3.afkOverrideLastRequestAt = now

	if not ok then
		t3.afkOverrideStatus = "request failed"

		return false
	end

	t3.afkOverrideRequestCount = (t3.afkOverrideRequestCount or 0) + 1
	t3.afkOverrideStatus = "AFK OFF"

	return true
end

LocalPlayer:GetAttributeChangedSignal("AFK"):Connect(function()
	if not t2.disableBuiltinAFK then
		t3.afkOverrideStatus = "disabled"

		return
	end

	if LocalPlayer:GetAttribute("InMatch") == true then
		t3.afkOverrideInLobby = false
		t3.afkOverrideStatus = "in match"

		return
	end

	if LocalPlayer:GetAttribute("AFK") == true then
		v983("attribute")
	else
		t3.afkOverrideStatus = "AFK OFF confirmed"
	end
end)
LocalPlayer:GetAttributeChangedSignal("InMatch"):Connect(function()
	if not t2.disableBuiltinAFK then
		return
	end

	if LocalPlayer:GetAttribute("InMatch") == true then
		t3.afkOverrideInLobby = false
		t3.afkOverrideStatus = "in match"
	else
		t3.afkOverrideInLobby = true
		t3.afkOverrideLastRequestAt = -math.huge
		v983("lobby")
	end
end)

do
	task.spawn(function()
		while LocalPlayer.Parent do
			task.wait(0.5)

			if t2.disableBuiltinAFK then
				if LocalPlayer:GetAttribute("InMatch") == true then
					t3.afkOverrideInLobby = false
					t3.afkOverrideStatus = "in match"
				else
					t3.afkOverrideInLobby = true
					v983("poll")
				end
			end
		end
	end)
end

do
	local v987 = typeof(readfile) == "function" and typeof(writefile) == "function" and typeof(isfile) == "function" and typeof(isfolder) == "function" and typeof(makefolder) == "function"

	local function v988(p168)
		if not v987 then
			return
		end

		pcall(function()
			if not isfolder("NeoxHub") then
				makefolder("NeoxHub")
			end

			writefile("NeoxHub/WindUI.lua", p168)
		end)
	end
	local function v989(p169)
		if type(p169) ~= "string" or #p169 < 10000 then
			return nil
		end

		local chunk = loadstring(p169)

		if not chunk then
			return nil
		end

		local ok, result = pcall(chunk)

		return ok and type(result) == "table" and type(result.CreateWindow) == "function" and result or nil
	end

	local lua

	if v987 then
		pcall(function()
			if isfile("NeoxHub/WindUI.lua") then
				lua = readfile("NeoxHub/WindUI.lua")
			end
		end)
	end

	v33 = v989(lua)

	if v33 then
		task.spawn(function()
			task.wait(15)

			local ok, result = pcall(function()
				return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
			end)

			if ok then
				if type(result) == "string" then
					if #result > 10000 and result ~= lua then
						v988(result)
					end
				end
			end
		end)
	else
		local v996

		for i = 1, 4 do
			local ok, result = pcall(function()
				return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
			end)
			local v1000 = ok and v989(result) or nil

			if v1000 then
				v33 = v1000
				v988(result)

				break
			else
				v996 = ok and "bad source" or result

				if i < 4 then
					task.wait(2)
				end
			end
		end

		if not v33 then
			error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v996))
		end
	end
end

pcall(function()
	v33:AddTheme({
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

local v1001 = v33:CreateWindow({
	Title = "NEOX HUB - Huss Valley",
	Icon = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150",
	Folder = "NEOX HUB",
	Size = UDim2.fromOffset(600, 450),
	Theme = "NEOX",
	KeySystem = false
})

pcall(function()
	v1001:SetToggleKey(Enum.KeyCode.Q)
end)
pcall(function()
	v33:SetNotificationLower(true)
end)
t2.notifications = true
t1.rawNotify = v33.Notify

do
	v33.Notify = function(p170, p171)
		if t2.notifications == false then
			return
		end

		return t1.rawNotify(p170, p171)
	end
end

t1.values = {}

do
	t1.register = function(p172, p173, p174, p175)
		if p173 ~= nil then
			table.insert(t1.registry, {
				key = p172,
				element = p173,
				default = p174,
				kind = p175
			})
		end
	end
end

t1.trackTab = function(p176, p177)
	local t24 = {}

	for _, v in ipairs({
		"Toggle",
		"Slider",
		"Dropdown",
		"Input",
		"Keybind",
		"Colorpicker"
	}) do
		local v1005 = p176[v]

		if type(v1005) == "function" then
			p176[v] = function(p178, p179)
				local v1006
				local Value

				if type(p179) == "table" and type(p179.Title) == "string" then
					local v1008 = p177 .. "_" .. p179.Title
					local n12 = 1

					v1006 = v1008

					while t24[v1006] do
						n12 += 1
						v1006 = v1008 .. "_" .. n12
					end

					t24[v1006] = true
					Value = p179.Value

					if v == "Slider" then
						Value = type(Value) == "table" and Value.Default or nil
					elseif v == "Colorpicker" then
						Value = p179.Default
					end

					t1.values[v1006] = Value

					local Callback = p179.Callback

					p179.Callback = function(p180, ...)
						t1.values[v1006] = p180

						if Callback then
							return Callback(p180, ...)
						end
					end
				end

				local v1011 = v1005(p178, p179)

				if v1006 and v1011 ~= nil then
					t1.register(v1006, v1011, Value, v)
				end

				return v1011
			end
		end
	end

	return p176
end
t1.rawTab = v1001.Tab
v1001.Tab = function(p181, p182)
	task.wait()

	local v1012 = t1.rawTab(p181, p182)

	return t1.trackTab(v1012, type(p182) == "table" and p182.Title or "Tab")
end

do
	local v1013 = t1.rawTab(v1001, {
		Title = "Home",
		Icon = "house"
	})

	t1.HomeTab = v1013

	local home = {
		start = os.clock(),
		fps = 0,
		frames = 0,
		fpsAt = 0
	}

	home.spins0 = tonumber(t3.wheelSpinCount) or 0
	home.claims0 = tonumber(t3.journeyClaimCount) or 0
	home.PREMIUM_URL = "www.neoxsoftworks.eu/getneox"
	home.LOGO = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150"
	home.executor = "Unknown"
	t1.home = home
	home.genv = function(p183)
		local ok, result = pcall(function()
			return t1.genv[p183]
		end)
		local v1017 = ok and result or nil

		return v1017
	end
	home.dur = function(p184)
		local v1018 = math.max(0, math.floor(p184))

		if v1018 < 60 then
			return v1018 .. "s"
		end

		if v1018 < 3600 then
			return string.format("%dm %ds", v1018 // 60, v1018 % 60)
		end

		if v1018 < 86400 then
			return string.format("%dh %dm", v1018 // 3600, v1018 % 3600 // 60)
		end

		return string.format("%dd %dh", v1018 // 86400, v1018 % 86400 // 3600)
	end
	home.isPremium = function()
		local neoxKeyType = home.genv("NEOX_KEY_TYPE")

		return neoxKeyType == "lifetime" or neoxKeyType == "1month"
	end
	home.keyType = function()
		local neoxKeyType = home.genv("NEOX_KEY_TYPE")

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
	end
	home.timeLeft = function()
		if home.genv("NEOX_KEY_IS_LIFETIME") then
			return "Never"
		end

		local neoxKeyExpiry = home.genv("NEOX_KEY_EXPIRY")

		if type(neoxKeyExpiry) ~= "number" then
			return "Unknown"
		end

		local v1022 = math.floor(neoxKeyExpiry - os.time())

		if v1022 <= 0 then
			return "Expired"
		end

		return home.dur(v1022)
	end
	home.expiresOn = function()
		if home.genv("NEOX_KEY_IS_LIFETIME") then
			return "Never"
		end

		local neoxKeyExpiry = home.genv("NEOX_KEY_EXPIRY")

		if type(neoxKeyExpiry) == "number" then
			return os.date("%Y-%m-%d %H:%M", neoxKeyExpiry)
		end

		return "Unknown"
	end
	home.copy = function(p185)
		local setclipboard_ = setclipboard or toclipboard

		return typeof(setclipboard_) == "function" and pcall(setclipboard_, p185) or false
	end

	local function field(p186, p187, p188)
		return string.format("<font color=\"rgb(%d,%d,%d)\">%s:</font> %s", math.floor(p188.R * 255), math.floor(p188.G * 255), math.floor(p188.B * 255), p186, tostring(p187))
	end

	home.field = field
	pcall(function()
		if identifyexecutor then
			local v1026, v1027 = identifyexecutor()

			if type(v1026) == "string" and v1026 ~= "" then
				local v1028 = type(v1027) == "string"

				home.executor = v1028 and v1027 ~= "" and v1026 .. " " .. v1027 or v1026
			end
		end
	end)

	if home.isPremium() then
		v1013:Paragraph({
			Title = "NEOX HUB | PREMIUM ACTIVE",
			Desc = "Thank you for supporting NEOX HUB!\nNo ads, no key resets. Enjoy farming.",
			Image = home.LOGO,
			ImageSize = 60
		})
	else
		v1013:Paragraph({
			Title = "NEOX HUB | GO PREMIUM",
			Desc = "You are on the free 10 hour key.\n\n" .. "With Premium you get:\n" .. "  - No ads, no new key every 10 hours\n" .. "  - Farm all night without your key running out\n" .. "  - Monthly or Lifetime (never expires)\n" .. "  - You support new features and fixes\n\n" .. "Get it at: " .. home.PREMIUM_URL,
			Image = home.LOGO,
			ImageSize = 60
		})
		v1013:Button({
			Title = "Copy Premium Link",
			Callback = function()
				if home.copy("https://" .. home.PREMIUM_URL) then
					v33:Notify({
						Title = "Premium",
						Content = "Link copied! Paste it in your browser: " .. home.PREMIUM_URL,
						Duration = 5,
						Icon = "check"
					})
				else
					v33:Notify({
						Title = "Premium",
						Content = "Go to " .. home.PREMIUM_URL,
						Duration = 6,
						Icon = "link"
					})
				end
			end
		})
	end

	v1013:Divider()
	v1013:Section({
		Title = "Account"
	})
	t1.homeFpsConn = RunService.Heartbeat:Connect(function()
		home.frames += 1

		local now = os.clock()

		if now - home.fpsAt >= 1 then
			home.fps = home.frames
			home.frames = 0
			home.fpsAt = now
		end
	end)
	home.sessionDesc = function()
		local field2 = home.field
		local color3 = Color3.fromRGB(100, 230, 160)
		local color32 = Color3.fromRGB(120, 180, 255)
		local color33 = Color3.fromRGB(160, 165, 180)
		local color34 = Color3.fromRGB(255, 175, 90)
		local v1035 = tostring(game.JobId)

		if #v1035 > 18 then
			v1035 = v1035:sub(1, 18) .. "..."
		end

		local neoxKeyUsageCount = home.genv("NEOX_KEY_USAGE_COUNT")
		local neoxKeyDiscord = home.genv("NEOX_KEY_DISCORD")
		local neoxActiveHwid = home.genv("NEOX_ACTIVE_HWID")
		local s4 = "-"

		pcall(function()
			local value = game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()

			if type(value) == "number" then
				s4 = math.floor(value) .. "ms"
			end
		end)

		local s5 = "Unknown"

		pcall(function()
			s5 = tostring(LocalPlayer.AccountAge) .. " days"
		end)

		local User = field2("User", LocalPlayer.Name, color3)
		local Executor = field2("Executor", home.executor, color3)
		local Game2 = field2("Game", "Huss Valley [" .. tostring(game.PlaceId) .. "]", color32)
		local Server = field2("Server", v1035, color33)
		local sessionTime = field2("Session time", home.dur(os.clock() - home.start), color34)
		local keyType = field2("Key Type", home.keyType(), color32)
		local timeLeft = field2("Time Left", home.timeLeft(), color34)
		local expiresOn = field2("Expires On", home.expiresOn(), color33)
		local Usage = field2("Usage", type(neoxKeyUsageCount) == "number" and tostring(neoxKeyUsageCount) or "-", color33)
		local Discord = field2("Discord", type(neoxKeyDiscord) == "string" and neoxKeyDiscord ~= "" and neoxKeyDiscord or "Not Linked", color32)
		local v1052 = field2
		local s6 = "HWID"
		local v1054 = type(neoxActiveHwid) == "string" and #neoxActiveHwid >= 4 and "****" .. neoxActiveHwid:sub(-4) or "Unknown"

		return User .. "\n" .. Executor .. "\n" .. Game2 .. "\n" .. Server .. "\n" .. sessionTime .. "\n" .. keyType .. "\n" .. timeLeft .. "\n" .. expiresOn .. "\n" .. Usage .. "\n" .. Discord .. "\n" .. v1052(s6, v1054, color33) .. "\n" .. field2("Ping", s4, color3) .. "\n" .. field2("FPS", tostring(home.fps), color3) .. "\n" .. field2("Account Age", s5, color33)
	end
	home.session = v1013:Paragraph({
		Title = "Session",
		Desc = home.sessionDesc()
	})
	v1013:Divider()
	v1013:Section({
		Title = "Live Status"
	})
	home.status = v1013:Paragraph({
		Title = "Active Features",
		Desc = "Loading..."
	})
	v1013:Divider()
	v1013:Section({
		Title = "Session Stats"
	})
	home.stats = v1013:Paragraph({
		Title = "Stats",
		Desc = "Loading..."
	})
	v1013:Button({
		Title = "Reset Session Stats",
		Callback = function()
			home.start = os.clock()
			home.spins0 = tonumber(t3.wheelSpinCount) or 0
			home.claims0 = tonumber(t3.journeyClaimCount) or 0
			v33:Notify({
				Title = "Stats Reset",
				Content = "Session stats and timer have been reset.",
				Duration = 3,
				Icon = "check"
			})
		end
	})
	v1013:Divider()
	v1013:Section({
		Title = "Community"
	})
	v1013:Button({
		Title = "Copy Discord Invite",
		Callback = function()
			if home.copy("https://neoxsoftworks.eu/discord") then
				v33:Notify({
					Title = "Copied!",
					Content = "Discord invite has been copied to your clipboard.",
					Duration = 3,
					Icon = "check"
				})
			else
				v33:Notify({
					Title = "Discord",
					Content = "neoxsoftworks.eu/discord",
					Duration = 5,
					Icon = "link"
				})
			end
		end
	})
	task.spawn(function()
		local function v1055(p189)
			return p189 and "ON" or "OFF"
		end

		local t25 = {}

		local function v1057(p190, p191, p192)
			if p190 and t25[p191] ~= p192 then
				t25[p191] = p192
				pcall(function()
					p190:SetDesc(p192)
				end)
			end
		end

		while not t1.cleaned do
			task.wait(1)
			pcall(function()
				v1057(home.session, "session", home.sessionDesc())
			end)
			pcall(function()
				v1057(home.status, "status", "Auto Escape: " .. v1055(t2.runnerEnabled) .. "\nGrab Gems: " .. v1055(t2.autoGems) .. "\nRescue Teammates: " .. v1055(t2.autoRevive) .. "\nDodge Hunters: " .. v1055(t2.avoidCatchers) .. "\nAuto Hunt: " .. v1055(t2.catcherChase) .. "\nTackle Assist: " .. v1055(t2.autoTackle) .. "\nMelee Assist: " .. v1055(t2.autoMelee) .. "\nAuto Vote Map: " .. v1055(t2.autoMapVote) .. "\nAuto Claim Season Rewards: " .. v1055(t2.autoClaimJourneyRewards) .. "\nAuto Spin Wheel: " .. v1055(t2.autoSpinWheel))
			end)
			pcall(function()
				local v1058 = LocalPlayer:GetAttribute("InMatch") == true
				local v1059 = v1057
				local stats = home.stats
				local s7 = "stats"
				local v1062 = home.dur(os.clock() - home.start)
				local v1063 = tostring(v45())
				local v1064 = v1058 and "Yes" or "No"

				v1059(stats, s7, "Session: " .. v1062 .. "\nRole: " .. v1063 .. "\nIn Match: " .. v1064 .. "\nWheel Credits: " .. tostring(math.floor(tonumber(t3.wheelCredits) or 0)) .. "\nWheel Spins: " .. tostring((tonumber(t3.wheelSpinCount) or 0) - home.spins0) .. "\nSeason Rewards Claimed: " .. tostring((tonumber(t3.journeyClaimCount) or 0) - home.claims0))
			end)
		end
	end)
	task.spawn(function()
		if home.isPremium() then
			return
		end

		task.wait(20)

		local t26 = {}
		local now = os.clock()

		local function v1067(p193, p194, p195)
			if t26[p193] then
				return
			end

			t26[p193] = true
			pcall(function()
				v33:Notify({
					Title = p194,
					Content = p195 .. "\nCopy the link in Home > Copy Premium Link.",
					Duration = 8,
					Icon = "crown"
				})
			end)
		end

		while not t1.cleaned do
			local neoxKeyExpiry = home.genv("NEOX_KEY_EXPIRY")
			local v1069 = type(neoxKeyExpiry) == "number" and math.floor(neoxKeyExpiry - os.time()) or nil

			if v1069 and v1069 > 0 then
				if v1069 <= 900 then
					v1067("15m", "Key Expiring Soon", "Your free key ends in about " .. math.max(1, math.floor(v1069 / 60)) .. " minutes. Premium never stops your farm.")
				elseif v1069 <= 3600 then
					v1067("60m", "Key Ends In 1 Hour", "Your free key has about 1 hour left. With Premium you never need a new key.")
				end
			end

			if os.clock() - now >= 1800 then
				v1067("farm", "Nice Session!", "You've been playing for 30+ minutes. Premium keeps it going all night with no key resets.")
			end

			task.wait(30)
		end
	end)
end

local v1070 = v1001:Tab({
	Title = "Survivor",
	Icon = "shield"
})
local v1071 = v1070:Paragraph({
	Title = "Survivor | Lobby",
	Desc = "Phase: Idle\nObjective: None"
})

v1070:Section({
	Title = "Core"
})
v1070:Toggle({
	Title = "Auto Escape",
	Value = true,
	Callback = function(p196)
		t2.runnerEnabled = p196 == true

		if not t2.runnerEnabled then
			t3.path = Vector3.zero
			t3.goal = nil
			t3.assistMode = nil
			t3.assistTarget = nil
			t3.sideGapDirection = Vector3.zero
			t3.sideGapUntil = -math.huge
			v220()
		end
	end
})
v1070:Toggle({
	Title = "Grab Gems",
	Value = true,
	Callback = function(p197)
		t2.autoGems = p197 == true

		if not p197 then
			t3.gemTarget = nil
		end
	end
})
v1070:Toggle({
	Title = "Rescue Teammates",
	Value = true,
	Callback = function(p198)
		t2.autoRevive = p198 == true

		if not p198 then
			v220()
		end
	end
})
v1070:Toggle({
	Title = "Rescue Before Gems",
	Value = true,
	Callback = function(p199)
		t2.reviveBeforeGems = p199 == true
	end
})
v1070:Section({
	Title = "Evasion"
})
v1070:Toggle({
	Title = "Dodge Hunters",
	Value = true,
	Callback = function(p200)
		t2.avoidCatchers = p200 == true
	end
})
v1070:Toggle({
	Title = "Smart Dash",
	Value = true,
	Callback = function(p201)
		t2.autoDash = p201 == true
	end
})
v1070:Toggle({
	Title = "Retreat To Safe Zone",
	Value = true,
	Callback = function(p202)
		t2.emergencySafeZone = p202 == true
	end
})
v1070:Slider({
	Title = "Threat Look-Ahead",
	Step = 0.05,
	Value = {
		Min = 0.25,
		Max = 1.1,
		Default = 0.65
	},
	Callback = function(p203)
		t2.predictionTime = math.clamp(tonumber(p203) or 0.65, 0.25, 1.1)
	end
})
v1070:Slider({
	Title = "Panic Distance",
	Step = 1,
	Value = {
		Min = 8,
		Max = 25,
		Default = 15
	},
	Callback = function(p204)
		t2.panicDistance = math.clamp(tonumber(p204) or 15, 8, 25)
	end
})
v1070:Slider({
	Title = "Dodge Strength",
	Step = 0.1,
	Value = {
		Min = 0.5,
		Max = 2.5,
		Default = 1.8
	},
	Callback = function(p205)
		t2.avoidStrength = math.clamp(tonumber(p205) or 1.8, 0.5, 2.5)
	end
})
v1070:Section({
	Title = "Speed & Steering"
})
v1070:Toggle({
	Title = "Smooth Steering",
	Value = true,
	Callback = function(p206)
		t2.smoothMovement = p206 == true
	end
})
v1070:Toggle({
	Title = "Boost Survivor Speed",
	Value = false,
	Callback = function(p207)
		t2.customSpeed = p207 == true

		if not t2.customSpeed then
			v60()
		end
	end
})
v1070:Slider({
	Title = "Survivor Speed",
	Step = 0.05,
	Value = {
		Min = 1,
		Max = 2,
		Default = 1
	},
	Callback = function(p208)
		t2.speedMultiplier = math.clamp(tonumber(p208) or 1, 1, 2)
	end
})

do
	local v1072 = v1001:Tab({
		Title = "Hunter",
		Icon = "swords"
	})
	local v1073 = v1072:Paragraph({
		Title = "Hunter | Lobby",
		Desc = "Phase: Idle\nTarget: None"
	})

	v1072:Section({
		Title = "Pursuit"
	})
	v1072:Toggle({
		Title = "Auto Hunt",
		Value = true,
		Callback = function(p209)
			t2.catcherChase = p209 == true

			if not t2.catcherChase then
				t3.catcherTarget = nil
				t3.catcherPath = Vector3.zero
			end
		end
	})
	v1072:Toggle({
		Title = "Priority Targeting",
		Value = true,
		Callback = function(p210)
			t2.smartPriority = p210 == true
		end
	})
	v1072:Slider({
		Title = "Lead Target",
		Step = 0.05,
		Value = {
			Min = 0.1,
			Max = 1,
			Default = 0.45
		},
		Callback = function(p211)
			t2.catcherPrediction = math.clamp(tonumber(p211) or 0.45, 0.1, 1)
		end
	})
	v1072:Toggle({
		Title = "Smooth Aim Turning",
		Value = true,
		Callback = function(p212)
			t2.smoothTurn = p212 == true
		end
	})
	v1072:Slider({
		Title = "Turn Speed",
		Step = 1,
		Value = {
			Min = 5,
			Max = 30,
			Default = 14
		},
		Callback = function(p213)
			t2.turnRateCatcher = math.clamp(tonumber(p213) or 14, 5, 30)
		end
	})
	v1072:Section({
		Title = "Attacks"
	})
	v1072:Dropdown({
		Title = "Attack Style",
		Values = {
			"Balanced",
			"Tackle Focus",
			"Melee Focus"
		},
		Value = "Balanced",
		Multi = false,
		Callback = function(p214)
			if type(p214) == "table" then
				p214 = p214[1]
			end

			local t27 = {
				Balanced = "Smart",
				["Tackle Focus"] = "Tackle First",
				["Melee Focus"] = "Melee First"
			}

			if t27[p214] then
				t2.catcherAttackPriority = t27[p214]
			end
		end
	})
	v1072:Toggle({
		Title = "Tackle Assist",
		Value = true,
		Callback = function(p215)
			t2.autoTackle = p215 == true

			if not t2.autoTackle then
				t3.lastTackle = -math.huge
			end
		end
	})
	v1072:Slider({
		Title = "Tackle Reach",
		Step = 0.5,
		Value = {
			Min = 5,
			Max = 25,
			Default = 12
		},
		Callback = function(p216)
			t2.tackleRange = math.clamp(tonumber(p216) or 12, 5, 25)
		end
	})
	v1072:Toggle({
		Title = "Melee Assist",
		Value = true,
		Callback = function(p217)
			t2.autoMelee = p217 == true

			if not t2.autoMelee then
				t3.lastMelee = -math.huge
			end
		end
	})
	v1072:Slider({
		Title = "Melee Reach",
		Step = 0.5,
		Value = {
			Min = 3,
			Max = 15,
			Default = 9
		},
		Callback = function(p218)
			t2.meleeRange = math.clamp(tonumber(p218) or 9, 3, 15)
		end
	})
	v1072:Section({
		Title = "Speed"
	})
	v1072:Toggle({
		Title = "Boost Hunter Speed",
		Value = false,
		Callback = function(p219)
			t2.catcherCustomSpeed = p219 == true

			if not t2.catcherCustomSpeed then
				v60()
			end
		end
	})
	v1072:Slider({
		Title = "Hunter Speed",
		Step = 0.05,
		Value = {
			Min = 1,
			Max = 2,
			Default = 1
		},
		Callback = function(p220)
			t2.catcherSpeedMultiplier = math.clamp(tonumber(p220) or 1, 1, 2)
		end
	})

	local function v1075()
		local v1076 = v45()
		local v1077 = v46()
		local goalMode = t3.goalMode or "None"
		local assistMode = t3.assistMode or "None"
		local Name = t3.catcherTarget and t3.catcherTarget.Name or "None"

		pcall(function()
			v1071:SetTitle("Survivor | " .. tostring(v1076))
			v1071:SetDesc(string.format("Phase: %s\nObjective: %s | Helper: %s", tostring(v1077), tostring(goalMode), tostring(assistMode)))
			v1073:SetTitle("Hunter | " .. tostring(v1076))
			v1073:SetDesc(string.format("Phase: %s\nTarget: %s", tostring(v1077), tostring(Name)))
		end)
	end

	task.spawn(function()
		while not t1.cleaned do
			task.wait(0.35)
			v1075()
		end
	end)
end

do
	local v1081 = v1001:Tab({
		Title = "Lobby",
		Icon = "party-popper"
	})

	v1081:Section({
		Title = "Map Voting"
	})

	local v1082 = v1081:Paragraph({
		Title = "Voting | Waiting",
		Desc = "Pick: Map 1\nState: ready"
	})

	v1081:Dropdown({
		Title = "Map Slot",
		Values = t6,
		Value = t6[1],
		Multi = false,
		AllowNone = false,
		SearchBarEnabled = false,
		Callback = function(p221)
			local Title = p221

			if type(p221) == "table" then
				Title = p221[1] or p221.Title or p221.Name or p221.Value
			end

			local v1084 = tostring(Title or "")

			if table.find(t6, v1084) then
				t2.mapVoteSelections = { v1084 }
				t3.mapVoteStatus = v1084 .. " selected"

				if t2.autoMapVote then
					task.defer(function()
						v816(false)
					end)
				end
			end
		end
	})
	t2.mapVoteSelections = { t6[1] }

	local function v1085()
		local v1086 = v812() or "None"
		local mapVotePhase = t3.mapVotePhase or "Waiting"
		local mapVoteStatus = t3.mapVoteStatus or "ready"

		pcall(function()
			v1082:SetTitle("Voting | " .. mapVotePhase)
			v1082:SetDesc(string.format("Pick: %s\nState: %s", v1086, mapVoteStatus))
		end)
	end

	v1081:Toggle({
		Title = "Auto Vote Map",
		Value = false,
		Callback = function(p222)
			t2.autoMapVote = p222 == true
			t3.mapVoteLastActionAt = -math.huge

			if t2.autoMapVote then
				t3.mapVoteStatus = "starting"
				v815()
				task.defer(function()
					v816(false)
				end)
			else
				t3.mapVoteStatus = "disabled"
			end

			v1085()
		end
	})
	v1081:Toggle({
		Title = "Vote Alerts",
		Value = true,
		Callback = function(p223)
			t2.mapVoteAnnounce = p223 == true
		end
	})
	v1081:Button({
		Title = "Vote Now",
		Callback = function()
			v816(true)
			v1085()
		end
	})

	if MapVoteState and MapVoteState:IsA("StringValue") then
		MapVoteState.Changed:Connect(function()
			v815()

			if t2.autoMapVote then
				task.defer(function()
					v816(false)
				end)
			end

			v1085()
		end)
	end

	v815()
	v1085()
	task.spawn(function()
		while not t1.cleaned do
			task.wait(0.5)
			v815()

			if t2.autoMapVote then
				v816(false)
			end

			v1085()
		end
	end)
	task.wait()
	v1081:Section({
		Title = "Season Rewards"
	})

	local v1089 = v1081:Paragraph({
		Title = "Season Rewards",
		Desc = "State: loading\nReady to claim: 0"
	})

	v1081:Toggle({
		Title = "Auto Claim Season Rewards",
		Value = false,
		Callback = function(p224)
			t2.autoClaimJourneyRewards = p224 == true
			t3.journeyClaimInFlight = false
			t3.journeyNextClaimAt = -math.huge

			if t2.autoClaimJourneyRewards then
				t3.journeyStatus = "checking rewards"
				v809(true)
			else
				t3.journeyManualPending = false
				t3.journeyStatus = "disabled"
			end
		end
	})
	v1081:Toggle({
		Title = "Claim Alerts",
		Value = true,
		Callback = function(p225)
			t2.journeyClaimAnnounce = p225 == true
		end
	})
	v1081:Button({
		Title = "Claim Now",
		Callback = function()
			v811(true)
		end
	})
	JourneyEvent.OnClientEvent:Connect(function(p226, p227)
		if p226 ~= "State" or type(p227) ~= "table" then
			return
		end

		local seasonId = p227.seasonId or JourneyConfig.SeasonId

		if JourneyConfig.SeasonId and seasonId ~= JourneyConfig.SeasonId then
			return
		end

		local journeyClaimInFlight = t3.journeyClaimInFlight

		t3.journeyLoaded = p227.loaded == true
		t3.journeySeasonId = seasonId
		t3.journeyTier = tonumber(p227.tier) or 1
		t3.journeyPremium = p227.premium == true

		local claims = type(p227.claims) == "table" and p227.claims

		t3.journeyClaims = claims or {}
		t3.journeyLastStateAt = os.clock()

		if journeyClaimInFlight then
			t3.journeyClaimInFlight = false
			t3.journeyClaimCount += 1
			t3.journeyLastClaimResultAt = os.clock()

			if t2.journeyClaimAnnounce then
				pcall(function()
					v33:Notify({
						Title = "Season Rewards",
						Content = "Reward claimed!",
						Duration = 2.5,
						Icon = "gift"
					})
				end)
			end
		end

		if not p227.message or tostring(p227.message) == "" then
			if t3.journeyLoaded then
				local v1093 = v810()
				local journeyStatus = v1093 > 0

				if journeyStatus then
					journeyStatus = string.format("%d reward%s available", v1093, v1093 == 1 and "" or "s")
				end

				t3.journeyStatus = journeyStatus or "ready"
			else
				t3.journeyStatus = "loading journey state"
			end
		else
			t3.journeyStatus = tostring(p227.message)
		end

		if (t2.autoClaimJourneyRewards or t3.journeyManualPending) and t3.journeyLoaded and LocalPlayer:GetAttribute("InMatch") ~= true and not t3.journeyClaimInFlight and (v810() > 0 or t3.journeyManualPending) then
			local v1095 = t3.journeyManualPending == true

			task.delay(0.15, function()
				if t2.autoClaimJourneyRewards or v1095 then
					if LocalPlayer:GetAttribute("InMatch") ~= true then
						v811(v1095)
					end
				end
			end)
		end
	end)
	task.spawn(function()
		v809(true)

		while task.wait(1.5) do
			if LocalPlayer:GetAttribute("InMatch") ~= true then
				v809(false)

				if t2.autoClaimJourneyRewards and t3.journeyLoaded and not t3.journeyClaimInFlight then
					v811(false)
				end
			end
		end
	end)
	task.spawn(function()
		while v1089 and not t1.cleaned do
			task.wait(1)
			pcall(function()
				local journeyLoaded = t3.journeyLoaded and v810() or 0
				local v1097 = v1089
				local SetTitle = v1089.SetTitle

				SetTitle(v1097, "Season Rewards | Tier " .. tostring(tonumber(t3.journeyTier) or 1))
				v1089:SetDesc(string.format("State: %s\nReady to claim: %d | Claimed this session: %d", tostring(t3.journeyStatus or "loading"), journeyLoaded, tonumber(t3.journeyClaimCount) or 0))
			end)
		end
	end)
	task.wait()
	v1081:Section({
		Title = "Lucky Wheel"
	})

	local v1099 = v1081:Paragraph({
		Title = "Lucky Wheel",
		Desc = "Spins done: 0 | Free spin in: ready\nIn match: No | Spinning: No"
	})

	local function v1100()
		local v1101 = math.floor(tonumber(t3.wheelCredits) or 0)
		local n13 = 1
		local v1103 = math.max(n13, math.floor(tonumber(t2.wheelMinimumCredits) or 1))
		local v1104 = v817()
		local v1105 = v1104 > 0 and string.format("%d:%02d", math.floor(v1104 / 60), math.floor(v1104 % 60)) or "ready"
		local huge = t3.wheelLastStateAt > 0 and math.max(0, os.clock() - t3.wheelLastStateAt) or math.huge
		local v1107 = huge < math.huge and string.format("%.1fs ago", huge) or "not received"
		local v1108 = string.format("Wheel: %s | %d/%d credits", tostring(t3.wheelStatus or "waiting"), v1101, v1103)
		local v1109 = string.format("Spins done: %d | Free spin in: %s\nIn match: %s | Spinning: %s | Synced: %s", tonumber(t3.wheelSpinCount) or 0, v1105, LocalPlayer:GetAttribute("InMatch") == true and "Yes" or "No", t3.wheelSpinning and "Yes" or "No", v1107)

		pcall(function()
			v1099:SetTitle(v1108)
			v1099:SetDesc(v1109)
		end)
	end

	v1081:Toggle({
		Title = "Auto Spin Wheel",
		Value = false,
		Callback = function(p228)
			t2.autoSpinWheel = p228 == true
			t3.wheelSpinning = false
			t3.wheelSpinRequestAt = -math.huge
			t3.wheelNextAttemptAt = -math.huge

			if t2.autoSpinWheel then
				t3.wheelStatus = "refreshing state"
				v818(os.clock(), true)
				pcall(function()
					v33:Notify({
						Title = "Lucky Wheel",
						Content = "Auto spin on.",
						Duration = 2,
						Icon = "check"
					})
				end)
			else
				t3.wheelStatus = "disabled"
				pcall(function()
					v33:Notify({
						Title = "Lucky Wheel",
						Content = "Auto spin off.",
						Duration = 2,
						Icon = "pause"
					})
				end)
			end

			v1100()
		end
	})
	v1081:Slider({
		Title = "Spin Interval (s)",
		Step = 0.5,
		Value = {
			Min = 5.5,
			Max = 30,
			Default = 6
		},
		Callback = function(p229)
			t2.wheelSpinInterval = math.clamp(tonumber(p229) or 6, 5.5, 30)
			v1100()
		end
	})
	v1081:Slider({
		Title = "Credits Needed To Spin",
		Step = 1,
		Value = {
			Min = 1,
			Max = 50,
			Default = 1
		},
		Callback = function(p230)
			t2.wheelMinimumCredits = math.max(1, math.floor(tonumber(p230) or 1))
			t3.wheelMinimumCredits = t2.wheelMinimumCredits
			v1100()
		end
	})
	v1081:Toggle({
		Title = "Spin Alerts",
		Value = true,
		Callback = function(p231)
			t2.wheelAnnounce = p231 == true
		end
	})
	v1081:Button({
		Title = "Spin Now",
		Callback = function()
			task.spawn(function()
				v818(os.clock(), true)
				task.wait(0.1)
				v820(true)
				v1100()
			end)
		end
	})
	v1081:Button({
		Title = "Sync Wheel",
		Callback = function()
			v818(os.clock(), true)
			task.delay(0.2, v1100)
		end
	})
	task.spawn(function()
		while not t1.cleaned do
			task.wait(0.5)

			if t2.autoSpinWheel then
				local v1110, v1111 = v819(false)

				if t3.wheelSpinning then
					t3.wheelStatus = "spinning"
				elseif v1110 then
					t3.wheelStatus = "ready"
				else
					t3.wheelStatus = v1111
				end
			end

			v1100()
		end
	end)
end

do
	local v1112 = v1001:Tab({
		Title = "Misc",
		Icon = "sliders-horizontal"
	})

	v1112:Section({
		Title = "Visuals"
	})
	v1112:Toggle({
		Title = "Objective Marker",
		Value = true,
		Callback = function(p232)
			t2.showGoal = p232 == true
			t2.showGoalUtility = t2.showGoal

			if not t2.showGoal then
				if t5.goal and t5.goal.Parent then
					t5.goal:Destroy()
				end

				t5.goal = nil
			end
		end
	})
	v1112:Toggle({
		Title = "Threat Markers",
		Value = true,
		Callback = function(p233)
			t2.showThreats = p233 == true
			t2.showThreatUtility = t2.showThreats

			if not t2.showThreats then
				for k, threat in pairs(t5.threats) do
					if threat.Parent then
						threat:Destroy()
					end

					t5.threats[k] = nil
				end
			end
		end
	})
	v1112:Toggle({
		Title = "Player Hitboxes",
		Value = true,
		Callback = function(p234)
			t2.showHitboxes = p234 == true

			if not t2.showHitboxes then
				for k, hitboxe in pairs(t5.hitboxes) do
					if hitboxe.Parent then
						hitboxe:Destroy()
					end

					t5.hitboxes[k] = nil
				end
			end
		end
	})
	v1112:Section({
		Title = "Camera"
	})
	v1112:Toggle({
		Title = "Camera Tracking",
		Value = true,
		Callback = function(p235)
			t2.followTarget = p235 == true
			t2.cameraFollow = t2.followTarget
		end
	})
	v1112:Slider({
		Title = "Tracking Smoothness",
		Step = 0.05,
		Value = {
			Min = 0.05,
			Max = 1,
			Default = 0.25
		},
		Callback = function(p236)
			t2.cameraResponse = p236
		end
	})
	v1112:Section({
		Title = "AFK"
	})

	local v1117 = v1112:Paragraph({
		Title = "AFK Flag: OFF",
		Desc = "Blocker: disabled\nIn lobby: No\nRequests sent: 0"
	})

	v1112:Toggle({
		Title = "Block AFK Flag",
		Value = false,
		Callback = function(p237)
			t2.disableBuiltinAFK = p237
			t3.afkOverrideLastRequestAt = -math.huge

			if not p237 then
				t3.afkOverrideInLobby = false
				t3.afkOverrideStatus = "disabled"
			elseif LocalPlayer:GetAttribute("InMatch") == true then
				t3.afkOverrideStatus = "in match"
				t3.afkOverrideInLobby = false
			else
				t3.afkOverrideStatus = "starting"
				v983("toggle")
			end
		end
	})
	task.spawn(function()
		if not t1.cleaned then
			repeat
				task.wait(0.5)
				pcall(function()
					local v1118 = LocalPlayer:GetAttribute("AFK") == true and "ON" or "OFF"
					local afkOverrideStatus = t3.afkOverrideStatus or "disabled"

					v1117:SetTitle(string.format("AFK Flag: %s", v1118))
					v1117:SetDesc(string.format("Blocker: %s\nIn lobby: %s\nRequests sent: %d", afkOverrideStatus, t3.afkOverrideInLobby and "Yes" or "No", tonumber(t3.afkOverrideRequestCount) or 0))
				end)
			until t1.cleaned
		end
	end)
	v1112:Section({
		Title = "Diagnostics"
	})
	v1112:Toggle({
		Title = "Diagnostics Overlay",
		Value = false,
		Callback = function(p238)
			t3.debugEnabled = p238 == true
			t2.showDebugUI = t3.debugEnabled

			if t3.debugEnabled or not t3.debugGui then
				if t3.debugEnabled then
					v814(os.clock())
				end
			else
				t3.debugGui.Enabled = false
			end
		end
	})
end

task.wait()

do
	local v1120 = t1.rawTab(v1001, {
		Title = "Config",
		Icon = "save"
	})

	t1.ConfigTab = v1120

	local cfg = {
		DIR = "NEOX HUB/Huss Valley",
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

	t1.cfg = cfg
	cfg.PROFILES = cfg.DIR .. "/profiles"
	cfg.AUTOLOAD = cfg.DIR .. "/autoload.txt"
	cfg.canFiles = type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"

	local function v1122(p239, p240, p241)
		pcall(function()
			t1.rawNotify(v33, {
				Title = p239,
				Content = p240,
				Duration = 3,
				Icon = p241 or "info"
			})
		end)
	end

	cfg.ensureFolders = function()
		if type(makefolder) ~= "function" then
			return false
		end

		for _, v in ipairs({
			"NEOX HUB",
			cfg.DIR,
			cfg.PROFILES
		}) do
			pcall(function()
				if type(isfolder) ~= "function" or not isfolder(v) then
					makefolder(v)
				end
			end)
		end

		return true
	end
	cfg.clean = function(p242)
		return (tostring(p242 or ""):gsub("[^%w%-_ ]", ""):gsub("^%s+", ""):gsub("%s+$", ""))
	end
	cfg.path = function(p243)
		return cfg.PROFILES .. "/" .. p243 .. ".json"
	end
	cfg.list = function()
		local t28 = {}

		if type(listfiles) ~= "function" then
			return t28
		end

		local ok, result = pcall(listfiles, cfg.PROFILES)

		if not ok or type(result) ~= "table" then
			return t28
		end

		for _, v in ipairs(result) do
			local match = tostring(v):match("([^/\\]+)%.json$")

			if match then
				table.insert(t28, match)
			end
		end

		table.sort(t28)

		return t28
	end

	local function v1131(p244, p245)
		local kind = type(p244)

		if kind == "boolean" or kind == "number" or kind == "string" then
			return true
		end

		if kind == "table" then
			if (p245 or 0) < 2 then
				for k, v in pairs(p244) do
					if type(k) ~= "string" and type(k) ~= "number" then
						return false
					end

					if not v1131(v, (p245 or 0) + 1) then
						return false
					end
				end

				return true
			end
		end

		return false
	end

	cfg.payload = function()
		local t29 = {}

		for _, v in ipairs(t1.registry) do
			local default = t1.values[v.key]

			if default == nil then
				default = v.default
			end

			if default ~= nil and v1131(default) then
				t29[v.key] = {
					kind = v.kind,
					value = default
				}
			end
		end

		return t29
	end

	local t30 = {
		Input = 1,
		Dropdown = 2,
		Slider = 3,
		Toggle = 4
	}

	cfg.apply = function(p246)
		if type(p246) ~= "table" then
			return 0
		end

		local t31 = {}

		for _, v in ipairs(t1.registry) do
			t31[v.key] = v
		end

		local t32 = {}

		for k, v in pairs(p246) do
			local v1146 = t31[k]

			if v1146 and type(v) == "table" and v.value ~= nil then
				table.insert(t32, {
					entry = v1146,
					value = v.value
				})
			end
		end

		table.sort(t32, function(p247, p248)
			local v1147 = t30[p247.entry.kind] or 5
			local v1148 = t30[p248.entry.kind] or 5

			if v1147 == v1148 then
				return p247.entry.key < p248.entry.key
			end

			return v1147 < v1148
		end)

		local n14 = 0

		for _, v in ipairs(t32) do
			local entry = v.entry
			local value = v.value

			if pcall(function()
				if entry.kind == "Toggle" then
					entry.element:Set(value == true)
				elseif entry.kind == "Slider" then
					entry.element:Set(tonumber(value) or entry.default)
				elseif entry.kind == "Dropdown" then
					entry.element:Select(value)
				else
					entry.element:Set(tostring(value))
				end
			end) then
				t1.values[entry.key] = value
				n14 += 1
			end
		end

		return n14
	end
	cfg.encode = function(p249)
		local ok, result = pcall(function()
			return HttpService:JSONEncode(p249)
		end)
		local v1156 = ok and result or nil

		return v1156
	end
	cfg.decode = function(p250)
		local ok, result = pcall(function()
			return HttpService:JSONDecode(p250)
		end)
		local v1159 = ok and result or nil

		return v1159
	end
	cfg.ago = function(p251)
		if not p251 then
			return "never"
		end

		local v1160 = math.max(0, math.floor(os.clock() - p251))

		if v1160 < 60 then
			return v1160 .. "s ago"
		end

		if v1160 < 3600 then
			return math.floor(v1160 / 60) .. "m ago"
		end

		return math.floor(v1160 / 3600) .. "h ago"
	end
	cfg.autoName = function()
		if not cfg.canFiles then
			return nil
		end

		local ok, result = pcall(isfile, cfg.AUTOLOAD)

		if ok then
			if result then
				local ok2, result2 = pcall(readfile, cfg.AUTOLOAD)
				local v1165 = ok2 and cfg.clean(result2) or ""

				return v1165 ~= "" and v1165 or nil
			end
		end

		return nil
	end
	cfg.status = function()
		if not cfg.statusRef then
			return
		end

		local v1167 = "Current: " .. (cfg.current or "none loaded")
		local v1168 = "Last saved: " .. cfg.ago(cfg.savedAt)
		local autoLoad = cfg.autoName() or "off"
		local t33 = {
			v1167,
			v1168,
			"Auto load: " .. autoLoad
		}

		if not cfg.canFiles then
			t33 = {
				"Your executor cannot save files.",
				"Use Export / Import with the clipboard instead."
			}
		end

		pcall(function()
			cfg.statusRef:SetDesc(table.concat(t33, "\n"))
		end)
	end
	cfg.refresh = function(p252)
		if not cfg.drop then
			return
		end

		local v1170 = cfg.list()

		pcall(function()
			cfg.drop:Refresh(v1170)
		end)

		if p252 and table.find(v1170, p252) then
			cfg.selected = p252
			pcall(function()
				cfg.drop:Select(p252)
			end)
		end
	end
	cfg.save = function(p253, p254)
		local v1171 = cfg.clean(p253)

		if v1171 == "" then
			v1122("Config", "Type a config name first.", "triangle-alert")

			return false
		end

		local v1172 = cfg.encode(cfg.payload())

		if not cfg.canFiles or not v1172 or not cfg.ensureFolders() or not pcall(writefile, cfg.path(v1171), v1172) then
			v1122("Save Failed", cfg.canFiles and "Could not write the config file." or "Your executor does not support saving files.", "triangle-alert")

			return false
		end

		cfg.current = v1171
		cfg.savedAt = os.clock()
		cfg.savedText = v1172

		if not p254 then
			v1122("Config Saved", "Saved as \"" .. v1171 .. "\".", "check")
		end

		cfg.refresh(v1171)
		cfg.status()

		return true
	end
	cfg.load = function(p255, p256)
		local v1173 = cfg.clean(p255)
		local ok, result = pcall(readfile, cfg.path(v1173))
		local v1176 = ok and cfg.decode(result) or nil

		if type(v1176) ~= "table" then
			if not p256 then
				v1122("Load Failed", "Could not read \"" .. v1173 .. "\".", "triangle-alert")
			end

			return false
		end

		local v1177 = cfg.apply(v1176)

		cfg.current = v1173
		cfg.savedText = cfg.encode(cfg.payload())

		if not p256 then
			v1122("Config Loaded", "\"" .. v1173 .. "\": applied " .. v1177 .. " settings.", "check")
		end

		cfg.status()

		return true, v1177
	end
	v1120:Section({
		Title = "Status"
	})
	cfg.statusRef = v1120:Paragraph({
		Title = "Config",
		Desc = ""
	})
	v1120:Section({
		Title = "My Configs"
	})
	cfg.drop = v1120:Dropdown({
		Title = "Select Config",
		Values = cfg.list(),
		Value = nil,
		Callback = function(p257)
			local v1178 = type(p257) == "table" and p257[1] or p257

			cfg.selected = v1178 and cfg.clean(v1178) or nil
		end
	})
	v1120:Input({
		Title = "Config Name",
		Value = "",
		Placeholder = "e.g. AFK Farm",
		Callback = function(p258)
			cfg.typed = tostring(p258 or "")
		end
	})
	v1120:Button({
		Title = "Save As New / Update",
		Callback = function()
			local selected = cfg.clean(cfg.typed)

			if selected == "" then
				selected = cfg.selected or ""
			end

			cfg.save(selected)
		end
	})
	v1120:Button({
		Title = "Load Selected",
		Callback = function()
			if cfg.selected then
				cfg.load(cfg.selected)

				return
			end

			v1122("Config", "Pick a config in Select Config first.", "triangle-alert")
		end
	})
	v1120:Button({
		Title = "Overwrite Selected",
		Callback = function()
			if not cfg.selected then
				v1122("Config", "Pick a config in Select Config first.", "triangle-alert")

				return
			end

			cfg.save(cfg.selected)
		end
	})
	v1120:Button({
		Title = "Rename Selected",
		Callback = function()
			local selected = cfg.selected
			local v1181 = cfg.clean(cfg.typed)

			if not selected then
				v1122("Config", "Pick a config in Select Config first.", "triangle-alert")

				return
			end

			if v1181 == "" or v1181 == selected then
				v1122("Config", "Type the new name in Config Name first.", "triangle-alert")

				return
			end

			local ok, result = pcall(readfile, cfg.path(selected))

			if not ok or type(result) ~= "string" or not pcall(writefile, cfg.path(v1181), result) then
				v1122("Rename Failed", "Could not rename that config.", "triangle-alert")

				return
			end

			pcall(delfile, cfg.path(selected))

			if cfg.autoName() == selected then
				pcall(writefile, cfg.AUTOLOAD, v1181)
			end

			if cfg.current == selected then
				cfg.current = v1181
			end

			v1122("Config", "Renamed to \"" .. v1181 .. "\".", "check")
			cfg.refresh(v1181)
			cfg.status()
		end
	})
	v1120:Button({
		Title = "Delete Selected",
		Callback = function()
			local selected = cfg.selected

			if not selected then
				v1122("Config", "Pick a config in Select Config first.", "triangle-alert")

				return
			end

			local ok, result = pcall(isfile, cfg.path(selected))

			if not cfg.canFiles or type(delfile) ~= "function" or not ok or not result then
				v1122("Delete Failed", "Could not delete that config.", "triangle-alert")

				return
			end

			pcall(delfile, cfg.path(selected))

			if cfg.autoName() == selected then
				pcall(delfile, cfg.AUTOLOAD)
			end

			if cfg.current == selected then
				cfg.current = nil
			end

			v1122("Config", "Deleted \"" .. selected .. "\".", "check")
			cfg.selected = nil
			cfg.refresh()
			cfg.status()
		end
	})
	v1120:Section({
		Title = "Automatic"
	})
	v1120:Toggle({
		Title = "Auto Load Selected Config On Start",
		Value = cfg.autoName() ~= nil,
		Callback = function(p259)
			if cfg.building then
				return
			end

			if p259 and cfg.autoName() and not cfg.selected and not cfg.current then
				return
			end

			if p259 then
				local selected = cfg.selected or cfg.current

				if not selected then
					v1122("Config", "Pick or save a config first, then turn this on.", "triangle-alert")

					return
				end

				cfg.ensureFolders()
				pcall(writefile, cfg.AUTOLOAD, selected)
				v1122("Config", "\"" .. selected .. "\" will load when the script starts.", "check")
			elseif cfg.canFiles and type(delfile) == "function" then
				pcall(delfile, cfg.AUTOLOAD)
			end

			cfg.status()
		end
	})
	v1120:Toggle({
		Title = "Auto Save Current Config",
		Value = false,
		Callback = function(p260)
			if cfg.building then
				return
			end

			cfg.autoSave = p260 == true

			if cfg.autoSave and not cfg.current then
				v1122("Config", "Load or save a config first; auto save keeps that one up to date.", "info")
			end
		end
	})
	v1120:Section({
		Title = "Clipboard"
	})
	v1120:Button({
		Title = "Export Settings To Clipboard",
		Callback = function()
			local v1188 = cfg.encode(cfg.payload())
			local setclipboard_ = setclipboard or toclipboard

			if not v1188 or type(setclipboard_) ~= "function" or not pcall(setclipboard_, v1188) then
				v1122("Export Failed", "Your executor does not support the clipboard.", "triangle-alert")

				return
			end

			v1122("Exported", "Settings copied to clipboard.", "check")
		end
	})
	v1120:Input({
		Title = "Paste Settings",
		Value = "",
		Placeholder = "Paste exported settings here",
		Callback = function(p261)
			cfg.importText = tostring(p261 or "")
		end
	})
	v1120:Button({
		Title = "Import Pasted Settings",
		Callback = function()
			local importText = cfg.importText
			local match = tostring(importText or ""):match("^%s*(.-)%s*$")

			if match == "" then
				v1122("Import Failed", "Paste exported settings into the box first.", "triangle-alert")

				return
			end

			local v1192 = cfg.decode(match)

			if type(v1192) ~= "table" then
				v1122("Import Failed", "That is not valid exported settings.", "triangle-alert")

				return
			end

			local v1193 = cfg.apply(v1192)

			if v1193 == 0 then
				v1122("Import Failed", "Nothing in there matched this script.", "triangle-alert")

				return
			end

			v1122("Imported", "Applied " .. v1193 .. " settings. Save them as a config to keep them.", "check")
		end
	})
	v1120:Section({
		Title = "Reset"
	})
	v1120:Button({
		Title = "Reset All Settings To Default",
		Callback = function()
			if os.clock() - cfg.resetArmed > 4 then
				cfg.resetArmed = os.clock()
				v1122("Reset", "Tap again within 4 seconds to reset every setting to default.", "triangle-alert")

				return
			end

			cfg.resetArmed = 0

			local t34 = {}

			for _, v in ipairs(t1.registry) do
				if v.default ~= nil then
					t34[v.key] = {
						kind = v.kind,
						value = v.default
					}
				end
			end

			local v1197 = cfg.apply(t34)

			cfg.current = nil
			cfg.status()
			v1122("Reset", "Reset " .. v1197 .. " settings to default.", "check")
		end
	})
	cfg.building = false
	cfg.status()
	task.spawn(function()
		while not t1.cleaned do
			task.wait(60)

			if cfg.autoSave and cfg.current and cfg.canFiles then
				local exitTo

				repeat
					local v1199 = cfg.encode(cfg.payload())

					if v1199 and v1199 ~= cfg.savedText then
						cfg.save(cfg.current, true)
					end

					exitTo = nil

					while true do
						cfg.status()

						if t1.cleaned then
							break
						else
							task.wait(60)

							if cfg.autoSave and cfg.current and cfg.canFiles then
								exitTo = 1

								break
							end
						end
					end
				until exitTo ~= 1

				return
			else
				cfg.status()
			end
		end
	end)
	task.delay(1, function()
		if t1.cleaned then
			return
		end

		local v1200 = cfg.autoName()

		if not v1200 then
			return
		end

		local v1201, v1202 = cfg.load(v1200, true)

		if v1201 then
			cfg.refresh(v1200)
			v1122("Config Auto-Loaded", "\"" .. v1200 .. "\": applied " .. tostring(v1202) .. " settings.", "check")
		end
	end)
end

do
	local v1203 = t1.trackTab(t1.rawTab(v1001, {
		Title = "Settings",
		Icon = "settings"
	}), "Settings")

	t1.SettingsTab = v1203

	local function v1204(p262, p263, p264)
		pcall(function()
			t1.rawNotify(v33, {
				Title = p262,
				Content = p263,
				Duration = 3,
				Icon = p264 or "info"
			})
		end)
	end

	if type(writefile) == "function" and type(readfile) == "function" then
		local v1205 = type(isfile) == "function"
	end

	v1203:Section({
		Title = "Appearance"
	})

	local t35 = {}

	pcall(function()
		local t36 = {}

		for k, v in pairs(v33:GetThemes()) do
			local Name = type(k) == "string" and k or type(v) == "string" and v or type(v) == "table" and v.Name or nil

			if not (type(Name) ~= "string" or t36[Name]) then
				t36[Name] = true
				table.insert(t35, Name)
			end
		end
	end)
	table.sort(t35)

	if not table.find(t35, "NEOX") then
		table.insert(t35, 1, "NEOX")
	end

	v1203:Dropdown({
		Title = "Theme",
		Values = t35,
		Value = "NEOX",
		Callback = function(p265)
			pcall(function()
				v33:SetTheme(p265)
			end)
		end
	})
	v1203:Toggle({
		Title = "See-Through Window",
		Value = false,
		Callback = function(p266)
			pcall(function()
				v1001:ToggleTransparency(p266 == true)
			end)
		end
	})
	v1203:Slider({
		Title = "Menu Size",
		Step = 0.05,
		Value = {
			Min = 0.7,
			Max = 1.3,
			Default = 1
		},
		Callback = function(p267)
			pcall(function()
				v1001:SetUIScale(tonumber(p267) or 1)
			end)
		end
	})
	v1203:Dropdown({
		Title = "Menu Key",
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
		Value = "Q",
		Callback = function(p268)
			local v1211 = typeof(p268) == "EnumItem" and p268 or Enum.KeyCode[tostring(p268)]

			if v1211 then
				pcall(function()
					v1001:SetToggleKey(v1211)
				end)
			end
		end
	})
	v1203:Toggle({
		Title = "Pop-up Alerts",
		Value = true,
		Callback = function(p269)
			t2.notifications = p269 == true
		end
	})
	v1203:Section({
		Title = "Session"
	})

	local function v1212(p270)
		if t1.idleConn then
			t1.idleConn:Disconnect()
			t1.idleConn = nil
		end

		if p270 then
			t1.idleConn = LocalPlayer.Idled:Connect(function()
				pcall(function()
					local VirtualUser = game:GetService("VirtualUser")

					VirtualUser:CaptureController()
					VirtualUser:ClickButton2(Vector2.new())
				end)
			end)
		end
	end

	v1203:Toggle({
		Title = "Anti AFK Kick",
		Value = true,
		Callback = function(p271)
			v1212(p271 == true)
		end
	})
	v1212(true)
	v1203:Button({
		Title = "Rejoin",
		Callback = function()
			pcall(function()
				local TeleportService = game:GetService("TeleportService")

				if #Players:GetPlayers() <= 1 then
					TeleportService:Teleport(game.PlaceId, LocalPlayer)
				else
					TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
				end
			end)
		end
	})
	v1203:Section({
		Title = "About"
	})
	v1203:Paragraph({
		Title = "NEOX HUB - Huss Valley",
		Desc = "Toggle the window with the key selected above (default: Q).",
		Image = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150",
		ImageSize = 40
	})
	v1203:Button({
		Title = "Unload Script",
		Callback = function()
			if t1.cleanup then
				t1.cleanup()
			end
		end
	})
end

v33:Notify({
	Title = "NEOX HUB - Huss Valley",
	Content = "Loaded Successfully! Auto Escape is on by default.",
	Duration = 5,
	Icon = "square-check-big"
})
RunService:UnbindFromRenderStep("NX_SpeedOverride")
RunService:BindToRenderStep("NX_SpeedOverride", Enum.RenderPriority.Input.Value + 2, function()
	local v1215 = v45()
	local v1216 = v40()
	local v1217 = v41()

	if not v1216 or not v1217 or v1217.Health <= 0 then
		return
	end

	local attribute = v1216:GetAttribute("MovementState")

	if attribute == "Dashing" or attribute == "Boosting" then
		return
	end

	local v1219 = tonumber(v1216:GetAttribute("MovementSpeed"))

	if v1219 and v1219 > 0 then
		local walkSpeed = v1219

		if v1215 == "Runner" and t2.customSpeed and t2.speedMultiplier > 1.0001 then
			walkSpeed = v1219 * math.clamp(t2.speedMultiplier, 1, 2)
		elseif v1215 == "Catcher" and t2.catcherCustomSpeed and t2.catcherSpeedMultiplier > 1.0001 then
			walkSpeed = v1219 * math.clamp(t2.catcherSpeedMultiplier, 1, 2)
		end

		if math.abs(v1217.WalkSpeed - walkSpeed) > 0.05 then
			v1217.WalkSpeed = walkSpeed
		end
	end
end)
RunService:UnbindFromRenderStep("NX_StableController")
RunService:BindToRenderStep("NX_StableController", Enum.RenderPriority.Input.Value, function(p272)
	local now = os.clock()
	local ok, result = pcall(v222, now, p272)

	if not ok then
		v813("Runner: " .. tostring(result))
	end

	local ok2, result2 = pcall(v800, now, p272)

	if not ok2 then
		v813("Catcher: " .. tostring(result2))
	end

	if now - t3.utilityTick >= 0.25 then
		t3.utilityTick = now

		local ok3, result3 = pcall(v821, now)

		if not ok3 then
			v813("Utility: " .. tostring(result3))
		end
	end

	if t3.debugEnabled then
		if now - (t3.debugPanelAt or -math.huge) >= 0.1 then
			t3.debugPanelAt = now

			local ok3, result3 = pcall(v814, now)

			if not ok3 then
				v813("DebugPanel: " .. tostring(result3))
			end
		end
	end
end)
t1.cleanup = function()
	if t1.cleaned then
		return
	end

	t1.cleaned = true

	for k, v in pairs(t2) do
		if type(v) == "boolean" then
			t2[k] = false
		end
	end

	if t1.homeFpsConn then
		pcall(function()
			t1.homeFpsConn:Disconnect()
		end)
		t1.homeFpsConn = nil
	end

	pcall(v220)
	pcall(function()
		RunService:UnbindFromRenderStep("NX_StableController")
	end)
	pcall(function()
		RunService:UnbindFromRenderStep("NX_SpeedOverride")
	end)
	pcall(v60)
	pcall(v808)

	if t1.idleConn then
		pcall(function()
			t1.idleConn:Disconnect()
		end)
		t1.idleConn = nil
	end

	t3.mapCache = nil
	t3.mapCacheAt = -math.huge
	t3.runnerPlanAt = -math.huge
	t3.runnerPlanDirection = Vector3.zero
	t3.runnerPlanGoal = Vector3.zero
	t3.wheelLastButton = nil
	t3.wheelStatus = "disabled"
	t3.wheelSpinning = false
	t3.wheelNextAttemptAt = -math.huge
	t3.journeyStatus = "disabled"
	t3.journeyClaimedButtons = {}
	t3.journeyLoaded = false
	t3.journeySeasonId = nil
	t3.journeyClaimInFlight = false
	t3.journeyTier = 1
	t3.journeyPremium = false
	t3.journeyClaims = {}
	t3.mapVoteStatus = "disabled"
	t3.mapVoteOptions = {}
	t3.mapVoteOpen = false
	t3.safeCheckAt = -math.huge
	t3.safeCheckPosition = nil
	t7.map = nil
	t7.field = nil
	t7.params = nil
	t7.invisWall = nil
	t7.wallParams = nil
	pcall(function()
		if t3.debugGui then
			t3.debugGui:Destroy()
		end
	end)

	if t1.genv.NEOX_HV_Unload == t1.cleanup then
		t1.genv.NEOX_HV_Unload = nil
	end

	pcall(function()
		v1001:Destroy()
	end)
end
t1.genv.NEOX_HV_Unload = t1.cleanup
pcall(function()
	v1001:OnDestroy(function()
		t1.cleanup()
	end)
end)
t1.selectHomeTab = function()
	if t1.cleaned then
		return
	end

	pcall(function()
		t1.HomeTab:Select()
	end)
end
t1.selectHomeTab()
task.delay(0.5, t1.selectHomeTab)
task.delay(1.5, t1.selectRunnerTab)