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

local function v4()
end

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

if not game:IsLoaded() then
	game.Loaded:Wait()
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")
local GuiService = game:GetService("GuiService")
local LocalPlayer = Players.LocalPlayer

local function v27()
	local ok, result = pcall(function()
		return getgenv()
	end)
	local _G_ = ok and type(result) == "table" and result or _G

	return _G_
end

local v31 = v27()

if type(v31.NEOX_FFSA_Unload) == "function" then
	pcall(v31.NEOX_FFSA_Unload)
end

local lib = loadstring(game:HttpGet("https://github.com/hassanxzayn-lua/Nucleus-UI/releases/latest/download/NucleusUI.lua"))()
local t2 = {
	alive = true,
	fxHidden = {},
	noclipParts = {},
	tried = {},
	startMoney = nil,
	stats = {
		catches = 0,
		misses = 0,
		sold = 0,
		upgrades = 0,
		claims = 0,
		bossCasts = 0
	}
}
local t3 = {
	autoFish = false,
	catchDelay = 2,
	autoLift = false,
	autoBoost = false,
	perfectCast = false,
	freeClicker = false,
	autoEquip = false,
	autoSell = false,
	keepRarity = nil,
	keepMutated = false,
	sellEvery = 20,
	autoIndex = false,
	autoRod = false,
	autoBarbell = false,
	autoPen = false,
	autoRebirth = false,
	autoPlaytime = false,
	autoGift = false,
	autoOffline = false,
	autoPotions = false,
	autoJoinBoss = false,
	autoBoss = false,
	autoDodge = false,
	playerPick = nil,
	walkSpeed = 16,
	jumpPower = 50,
	infJump = false,
	fly = false,
	flySpeed = 60,
	antiAfk = false,
	autoReconnect = false,
	fpsCapOn = false,
	fps = 240,
	cycle = false,
	fishMinutes = 5,
	liftMinutes = 3,
	alertRarity = nil,
	biomePick = nil,
	rodPick = nil,
	baitPick = nil,
	autoBait = false
}

local function v35(p1)
	return t3[p1] == true
end

local t4 = {}
local t5 = {}

local function v38(p2, p3)
	local connection = p2:Connect(function(...)
		pcall(p3, ...)
	end)

	table.insert(t4, connection)

	return connection
end
local function v40(p4, p5, p6)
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
local function v42(p7)
	t5[p7] = nil
end
local function v43(p8, p9, p10)
	pcall(function()
		lib:Notify(p8, p9, p10 or "Info", 4)
	end)
end
local function v44()
	return LocalPlayer.Character
end
local function v45()
	local v46 = v44()

	return v46 and v46:FindFirstChild("HumanoidRootPart")
end
local function v47()
	local v48 = v44()

	return v48 and v48:FindFirstChildOfClass("Humanoid")
end
local function v49(p11, p12)
	local v50 = t2.tried[p11]

	if v50 and os.clock() < v50 then
		return true
	end

	if p12 then
		t2.tried[p11] = os.clock() + p12
	end

	return false
end
local function v51(p13)
	return LocalPlayer:GetAttribute(p13)
end
local function v52(p14)
	local v53 = tonumber(p14) or 0
	local t7 = {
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
		"Dc"
	}
	local n1 = 1

	while math.abs(v53) >= 1000 and n1 < #t7 do
		v53 /= 1000
		n1 += 1
	end

	if n1 == 1 then
		return tostring(math.floor(v53 + 0.5))
	end

	return string.format("%.2f", v53):gsub("%.?0+$", "") .. t7[n1]
end

local t8

t8 = {
	cache = {},
	gc = {},
	scanned = 0,
	SIG = {
		Config = {
			tables = {
				"Biomes",
				"Rods",
				"Rarities"
			}
		},
		Animals = {
			tables = { "ById" },
			funcs = {
				"get",
				"inWorld"
			}
		},
		PowerMeter = {
			funcs = {
				"stop",
				"pull",
				"cancel",
				"start"
			}
		},
		Controller = {
			funcs = {
				"setBusyCheck",
				"leaveDock",
				"isAiming"
			}
		},
		Settings = {
			funcs = {
				"get",
				"set",
				"group",
				"onChanged"
			}
		},
		ThrowCap = {
			funcs = {
				"fullThrow",
				"topBiome",
				"set"
			}
		},
		BossRod = {
			funcs = {
				"press",
				"isHooked",
				"onServer"
			}
		},
		Backpack = {
			tables = { "items" },
			funcs = {
				"setBusyCheck",
				"setVisible"
			}
		}
	},
	match = function(p15, p16)
		local tables = p16.tables or {}

		for _, table_ in ipairs(tables) do
			if type(rawget(p15, table_)) ~= "table" then
				return false
			end
		end

		local funcs = p16.funcs or {}

		for _, func in ipairs(funcs) do
			if type(rawget(p15, func)) ~= "function" then
				return false
			end
		end

		return true
	end,
	scan = function()
		if type(getgc) ~= "function" or os.clock() - t8.scanned < 15 then
			return
		end

		t8.scanned = os.clock()

		local ok, result = pcall(getgc, true)

		if not ok or type(result) ~= "table" then
			return
		end

		local v65, v66, v67 = ipairs(result)
		local v68 = geniter(v65, v66, v67)
		local v69 = table.pack(v68())

		if v69[1] then
			local v70 = v69[3]

			while true do
				if type(v70) == "table" then
					for k, v in pairs(t8.SIG) do
						if not t8.gc[k] and t8.match(v70, v) then
							t8.gc[k] = v70
						end
					end
				end

				local v73 = table.pack(v68())

				if not v73[1] then
					break
				end

				v70 = v73[3]
			end
		end
	end,
	live = function(p17)
		if not t8.gc[p17] then
			t8.scan()
		end

		return t8.gc[p17]
	end,
	load = function(p18)
		if not p18 then
			return nil
		end

		local v74 = t8.cache[p18]

		if v74 ~= nil then
			local v75 = v74 or nil

			return v75
		end

		local u76 = false
		local u77

		task.spawn(function()
			local ok, result = pcall(require, p18)

			if ok then
				u77 = result
			end

			u76 = true
		end)

		local now = os.clock()

		while not u76 and os.clock() - now < 2 do
			task.wait()
		end

		t8.cache[p18] = type(u77) == "table" and u77 or false

		local v81 = t8.cache[p18] or nil

		return v81
	end
}
t8.shared = function(p19)
	if t8.SIG[p19] then
		local v82 = t8.live(p19)

		if v82 then
			return v82
		end
	end

	local Shared = ReplicatedStorage:FindFirstChild("Shared")
	local v84 = t8.load(Shared and Shared:FindFirstChild(p19))

	if v84 and t8.SIG[p19] and not t8.match(v84, t8.SIG[p19]) then
		return nil
	end

	return v84
end
t8.client = function(p20)
	local v85 = string.match(p20, "([%w_]+)$")

	if v85 and t8.SIG[v85] then
		local v86 = t8.live(v85)

		if v86 then
			return v86
		end
	end

	local PlayerScripts = LocalPlayer:FindFirstChildOfClass("PlayerScripts")
	local Client = PlayerScripts and PlayerScripts:FindFirstChild("Client")

	for match in string.gmatch(p20, "[^%.]+") do
		Client = Client and Client:FindFirstChild(match)
	end

	return t8.load(Client)
end

local t9 = {
	RARITIES = {
		"Common",
		"Uncommon",
		"Rare",
		"Epic",
		"Legendary",
		"Mythic",
		"Ancient",
		"Celestial",
		"Cosmic",
		"Prismatic",
		"Titan",
		"Abyssal",
		"Secret",
		"Radiant",
		"Tempest",
		"Glitched",
		"Dusk",
		"Nightfall",
		"Lumen",
		"Phantom",
		"Quicksilver",
		"Thermal",
		"Bonecrest",
		"Dreadnought",
		"Hadal",
		"Fathom"
	},
	BIOMES = {
		"Backyard Pond",
		"Misty Lake",
		"Mangrove Swamp",
		"Sunny Shallows",
		"Coral Reef",
		"Kelp Forest",
		"Open Ocean",
		"Frozen Sea",
		"Abyss Trench",
		"Volcanic Depths",
		"Sunken Atlantis",
		"Storm Sea",
		"The Rift",
		"Twilight Zone",
		"Midnight Zone",
		"Lantern Caves",
		"Glass Sponge Reef",
		"Brine Pools",
		"Hydrothermal Vents",
		"Whale Fall",
		"Sunken Fleet",
		"Hadal Trench",
		"The Maw"
	},
	RODS = {
		"Twig Rod",
		"Bamboo Rod",
		"Fiberglass Rod",
		"Carbon Rod",
		"Coral Rod",
		"Tidecaller Rod",
		"Golden Rod",
		"Frostbite Rod",
		"Abyssal Rod",
		"Magma Rod",
		"Starlight Rod",
		"Nebula Rod",
		"Kraken Rod",
		"Twilight Rod",
		"Midnight Rod",
		"Lantern Rod",
		"Glass Sponge Rod",
		"Brine Rod",
		"Vent Rod",
		"Bone Rod",
		"Salvage Rod",
		"Trench Rod",
		"Leviathan Rod"
	},
	BAITS = {
		"Cricket",
		"GoldenWorm",
		"GlowShrimp",
		"GalaxyLure",
		"StormLure",
		"DiamondLure",
		"RainbowBait"
	},
	ANIMALS = {
		Common = "Minnow,Tadpole,Goldfish,Perch",
		Uncommon = "PondSnail,Koi,Bass,RainbowTrout,Mudskipper",
		Rare = "Crayfish,PaintedTurtle,Catfish,Pike,Archerfish,Piranha,HermitCrab",
		Epic = "SnappingTurtle,Paddlefish,GiantSturgeon,ElectricEel,AlligatorGar,SeaTurtle,Stingray,Pufferfish",
		Legendary = "GhostPike,Arapaima,Caiman,BlueLobster,LemonShark,Lionfish,MantaRay,GiantOctopus",
		Mythic = "SwampHydra,DragonTurtle,KrakenHatchling,CoralWyrm,PearlClam,Kelpie,LeafySeaDragon,SeaSerpent",
		Ancient = "Archelon,Helicoprion,Ammonite,Plesiosaur,Cameroceras,Megalodon,Mosasaurus",
		Celestial = "StarlightManta,ConstellationSeahorse,MoonlightOtter,StarfallSwordfish,CometDolphin,AuroraSeal,StarlitPenguin",
		Cosmic = "NebulaOctopus,GalaxyWhaleShark,CosmicGreatWhite,CometBeluga,NebulaOrca,CosmicWalrus,GalaxyAnglerfish,NebulaJellyfish",
		Prismatic = "PrismHumpback,CrystalNarwhal,PrismJellyfish,DiamondWalrus,PrismVampireSquid,CrystalGulperEel,PrismIsopod,MagmaCrystalCrab,PrismLavaEel",
		Titan = "TitanOrca,GlacierTurtle,ColossalBlueWhale,MammothWalrus,ColossalSquid,TitanIsopod,TitanOarfish,VolcanoTurtle,MoltenWhale,ObsidianBehemoth,TitanTempleTurtle,PlazaManta",
		Abyssal = "VoidAngler,ShadowShark,AbyssalRay,AbyssWatcher,CinderSquid,SmokeShark,EmberManta,RuneEel,ShadeSeahorse,VoidPufferfish,SquallSquid,VoidBarracuda",
		Secret = "MagmaSerpent,GoldenKoi,EclipseWhale,TridentSwordfish,CrownCrab,MarbleHydra,StormKraken,WhirlpoolSerpent,LighthouseAngler,RiftWatcher,MirrorKoi,TreasureTurtle,CrystalLeviathan,AbyssDragon,Kraken,Mermaid,StarSeahorse,GalaxyOrca,CosmicShark,SeaMonster",
		Radiant = "RadiantDolphin,RadiantKoi,RadiantNarwhal,RadiantHumpback,RadiantStingray,RadiantSeal,RadiantOrca,RadiantJellyfish,RadiantSeaDragon,RadiantMosasaurus,Bristlemouth,Hatchetfish,Lanternfish",
		Tempest = "ThunderShark,StormMegalodon,LightningEel,CloudWhale,TempestPlesiosaur,TempestRay,TempestIsopod,Barreleye,CockeyedSquid,SpiderCrab,FireflySquid,Viperfish,Fangtooth",
		Glitched = "GlitchedGreatWhite,GlitchedOctopus,GlitchedSnapper,ErrorWhale,FrilledShark,GoblinShark,StoplightLoosejaw,Dragonfish,BlackSwallower,LampSnail,FireBreathingShrimp",
		Dusk = "Coelacanth,Sunfish,DumboOctopus,SixgillShark,YetiCrab,Pyrosome,CrownJellyfish,SpotPrawn,BasketStar,SeaLily",
		Nightfall = "ShroudRay,GiantSiphonophore,StalactiteBatRay,DecoratorCrab,YelloweyeRockfish,SailfinSculpin,SquatLobster,IceWorm,VeilCucumber",
		Lumen = "LumenNudibranch,LumenMantisShrimp,LumenMoray,LumenCaveDragon,WolfEel,SleeperShark,SeaToad,Hagfish,TripodFish,VentShrimp,ScalyFootSnail,Eelpout,LumenCookiecutterShark",
		Phantom = "PhantomLeafEel,PhantomOctopus,PhantomChimaera,PhantomHammerhead,Lizardfish,Brinewalker,Rattail,GiantTubeWorm,ChimneySalamander,SkeletonShrimp,BrittleStar,SeaSpider,PhantomOpah",
		Quicksilver = "QuicksilverNautilus,QuicksilverBlobfish,QuicksilverMarlin,QuicksilverSerpent,FurnaceSquid,Dunkleosteus,RibCrawler,WhaleboneWrasse,AntlerSquid,Cutlassfish,PeriscopeEel,CongerEel,QuicksilverTarpon",
		Thermal = "ThermalSeaScorpion,ThermalSawfish,ThermalTubeDragon,ThermalBeakedWhale,ElephantSeal,MegamouthShark,SeaMinePuffer,DivingBellJelly,WreckGrouper,SupergiantAmphipod,MarianaSnailfish,CuskEel,ThermalMegapiranha",
		Bonecrest = "BonecrestMako,BonecrestIchthyosaur,BonecrestBasilosaurus,BonecrestHumpback,WreckOctopus,TorpedoRay,ThresherShark,PancakeBatfish,TrenchCrawler,PressurePangolinFish,BonecrestLivyatan",
		Dreadnought = "DreadnoughtLobster,DreadnoughtTigerShark,DreadnoughtManta,DreadnoughtPliosaur,DreadnoughtWhaleShark,BigfinSquid,AnvilheadShark,EchoWhale,DreadnoughtBaskingShark",
		Hadal = "HadalStargazer,HadalHorseshoeCrab,HadalColossusCrab,HadalTrenchWyrm,HadalSpineWhale,AbyssMoth,TidecallerCuttlefish,HadalLionsMane,HadalLeedsichthys",
		Fathom = "GeodeWhale,SandglassSerpent,FathomDragon,MawWarden"
	},
	RANK = {},
	RARITY_OF = {}
}

for i, rarity in ipairs(t9.RARITIES) do
	t9.RANK[rarity] = i
end

for k, animal in pairs(t9.ANIMALS) do
	for match in string.gmatch(animal, "[%w_]+") do
		t9.RARITY_OF[match] = k
	end
end

local t10 = {
	remote = function(p21)
		local Remotes = ReplicatedStorage:FindFirstChild("Remotes")

		return Remotes and Remotes:FindFirstChild(p21)
	end
}

t10.fire = function(p22, ...)
	local v98 = t10.remote(p22)

	if not v98 then
		return false
	end

	local v99 = table.pack(...)

	pcall(function()
		v98:FireServer(table.unpack(v99, 1, v99.n))
	end)

	return true
end
t10.invoke = function(p23, ...)
	local v100 = t10.remote(p23)

	if not v100 then
		return false, "missing"
	end

	local v101 = table.pack(...)

	local function v102()
		return v100:InvokeServer(table.unpack(v101, 1, v101.n))
	end

	return pcall(v102)
end

local t11

t11 = {
	config = function()
		return t8.shared("Config")
	end,
	econ = function()
		return t8.shared("Economy")
	end,
	canyon = function()
		return t8.shared("Canyon")
	end,
	money = function()
		return tonumber(v51("Money")) or 0
	end,
	strength = function()
		return tonumber(v51("Strength")) or 0
	end,
	world = function()
		local v104 = t11.canyon()
		local v105 = v45()

		if v104 and v105 and type(v104.worldAt) == "function" then
			local ok, result = pcall(v104.worldAt, -v105.Position.Z)

			if ok and type(result) == "number" then
				return result
			end
		end

		return tonumber(v51("World")) or 1
	end,
	worldFolder = function()
		local Map = workspace:FindFirstChild("Map")

		return Map and (Map:FindFirstChild("World" .. t11.world()) or Map:FindFirstChild("World1"))
	end,
	plot = function()
		local Map = workspace:FindFirstChild("Map")
		local v110 = t11.world()
		local children = Map and Map:GetChildren()

		children = children or {}

		for _, child in ipairs(children) do
			local Plots = child:FindFirstChild("Plots")
			local ipairs_ = ipairs
			local children2 = Plots and Plots:GetChildren() or {}

			for _, v in ipairs_(children2) do
				if v:GetAttribute("OwnerUserId") == LocalPlayer.UserId then
					if (v:GetAttribute("World") or 1) == v110 then
						return v
					end
				end
			end
		end

		return nil
	end
}
t11.rarityRank = function(p24)
	return t9.RANK[p24 or ""] or 0
end
t11.rarities = function()
	return table.clone(t9.RARITIES)
end
t11.animalName = function(p25)
	return (tostring(p25 or "?"):gsub("(%l)(%u)", "%1 %2"))
end
t11.label = function(p26)
	local Rarity = p26.Rarity

	if not Rarity then
		Rarity = t9.RARITY_OF[p26.Id or ""]
	end

	if not Rarity then
		local Animals = t8.shared("Animals")
		local ok, result = pcall(function()
			return Animals and Animals.get(p26.Id)
		end)
		local Rarity2 = ok and result and result.Rarity

		Rarity = Rarity2 or nil
	end

	local v124 = t11.animalName(p26.Id)
	local Mutation = p26.Mutation

	if Mutation and Mutation ~= "" and Mutation ~= "None" then
		v124 = tostring(Mutation) .. " " .. v124
	end

	local v126 = Rarity or "?"

	return v124 .. " (" .. tostring(v126) .. ")", Rarity
end
t11.value = function(p27)
	local v127 = t11.econ()
	local Animals = v127 and v127.Animals

	if Animals then
		Animals = v127.Animals[p27.Id or ""]
	end

	local v129 = v127 and tonumber(v127.SellSeconds) or 0
	local v130 = Animals

	if v130 then
		v130 = (tonumber(Animals.Income) or 0) * v129
	end

	return v130 or 0
end

local t12

t12 = {
	note = nil,
	last = nil,
	mode = false,
	best = nil,
	bestRank = -1,
	active = function()
		return v35("autoFish") or v35("cycle") and t12.phase == "fish"
	end
}
t12.zone = function()
	local v132 = t11.worldFolder()
	local FishingDock = v132 and v132:FindFirstChild("FishingDock")

	return FishingDock and FishingDock:FindFirstChild("CastZone")
end
t12.inZone = function(p28)
	local v134 = t12.zone()

	if not v134 then
		return false
	end

	local v135 = v134.CFrame:PointToObjectSpace(p28)
	local v136 = v134.Size / 2

	return math.abs(v135.X) <= v136.X and math.abs(v135.Z) <= v136.Z and math.abs(v135.Y) <= v136.Y + 4
end
t12.spot = function()
	local v137 = t12.zone()

	if not v137 then
		return nil
	end

	local v138 = v137.Size / 2
	local v139 = math.clamp(math.random(-10, 10), -v138.X + 3, v138.X - 3)
	local v140 = v137.CFrame:PointToWorldSpace(Vector3.new(v139, v138.Y, -v138.Z + 2.5))
	local raycastParams = RaycastParams.new()

	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.FilterDescendantsInstances = {
		v44(),
		v137
	}

	local hit = workspace:Raycast(v140, Vector3.new(0, -v138.Y * 2 - 10, 0), raycastParams)
	local v143 = hit and hit.Position + Vector3.new(0, 3, 0) or v137.CFrame:PointToWorldSpace(Vector3.new(v139, 0, -v138.Z + 2.5))

	return CFrame.lookAt(v143, v143 + v137.CFrame.LookVector * -1)
end
t12.hookController = function(p29)
	local Controller = t8.client("Fishing.Controller")

	if not Controller or type(Controller.setBusyCheck) ~= "function" then
		return
	end

	if p29 then
		if not t12.origBusy then
			local getupvalues_ = getupvalues or debug and debug.getupvalues

			if type(getupvalues_) == "function" then
				local ok, result = pcall(getupvalues_, Controller.setBusyCheck)

				if ok and type(result) == "table" then
					for _, v in pairs(result) do
						if type(v) == "function" then
							t12.origBusy = v
						end
					end
				end
			end

			t12.origBusy = t12.origBusy or function()
				return false
			end
		end

		local origBusy = t12.origBusy

		pcall(Controller.setBusyCheck, function()
			if t2.alive then
				if t12.active() then
					return true
				end
			end

			return origBusy()
		end)
	elseif t12.origBusy then
		pcall(Controller.setBusyCheck, t12.origBusy)
	end
end
t12.keepFishing = function()
	if v49("keepfishing", 60) then
		return
	end

	local Settings = t8.client("UI.Settings")

	if Settings and type(Settings.set) == "function" then
		pcall(Settings.set, "KeepFishing", true)
	else
		t10.fire("SetSetting", "KeepFishing", true)
	end
end
t12.cycle = function()
	local v152 = v45()
	local v153 = v47()

	if not v152 or not v153 or v153.Health <= 0 then
		t12.note = "Waiting for your character"

		return
	end

	local v154 = v44()

	if v154 then
		if v154:GetAttribute("Lifting") then
			t10.fire("Lift", false)
			task.wait(0.3)
		end
	end

	t12.keepFishing()

	if not t12.inZone(v152.Position) then
		local v155 = t12.spot()

		if not v155 then
			t12.note = "Could not find the fishing dock"

			return
		end

		v152.AssemblyLinearVelocity = Vector3.zero
		v152.CFrame = v155
		t12.mode = false
		task.wait(0.4)
	end

	if not t12.mode or not v154 or not v154:GetAttribute("Fishing") then
		local FishMode, v157 = t10.invoke("FishMode", true)

		t12.mode = FishMode and v157 and true or false

		if not t12.mode then
			t12.note = "The dock is busy, retrying"
			task.wait(1)

			return
		end
	end

	local now = os.clock()

	t12.note = "Casting"

	local Cast, v160 = t10.invoke("Cast", 1)

	if Cast then
		if type(v160) == "table" and v160.ok then
			t12.note = "Hooked! Reeling in"
			task.wait(math.max(0.2, tonumber(t3.catchDelay) or 2))

			local Land, v162 = t10.invoke("Land", true)

			t10.fire("CastDone")

			local t13 = {
				Id = v160.Id,
				Rarity = v160.Rarity,
				Mutation = v160.Mutation
			}
			local itGotAway = t11.label(t13)

			if not Land or v162 == nil or v162 == false then
				local stats = t2.stats

				stats.misses += 1
				t12.note = "It got away: " .. itGotAway
			else
				local stats = t2.stats

				stats.catches += 1
				t12.last = itGotAway
				t12.note = "Caught " .. itGotAway

				local _, v168 = t11.label(t13)
				local v169 = t11.rarityRank(v168)

				if t12.bestRank < v169 then
					t12.bestRank = v169
					t12.best = itGotAway
				end

				if t3.alertRarity and t11.rarityRank(t3.alertRarity) <= v169 then
					v43("Rare Catch!", itGotAway, "Success")
				end
			end

			local v170 = 3.25 - (os.clock() - now)

			if v170 > 0 then
				task.wait(v170)
			end

			return
		end
	end

	local msg = type(v160) == "table" and v160.msg or nil
	local note = msg and "Game said: " .. tostring(msg)

	t12.note = note or "Cast failed, retrying"
	t10.fire("CastDone")

	local stats = t2.stats

	stats.misses += 1
	task.wait(1.5)
end
t12.stop = function()
	t12.mode = false
	pcall(function()
		t10.invoke("FishMode", false)
	end)
	t12.hookController(false)
end

local t14

t14 = {
	note = nil,
	zone = function()
		local v175 = t11.plot()

		return v175 and v175:FindFirstChild("LiftZone")
	end,
	step = function(p30)
		if not p30 and v35("autoFish") then
			t14.note = "Paused while Auto Fish is on"

			return
		end

		if (tonumber(v51("BarbellTier")) or 0) <= 0 then
			t14.note = "Buy a barbell first"

			return
		end

		local v176 = t14.zone()
		local Center = v176 and v176:FindFirstChild("Center")
		local v178 = v45()

		if not Center or not v178 then
			t14.note = "Could not find your barbell"

			return
		end

		local v179 = v44()
		local attribute = v179 and v179:GetAttribute("Lifting")
		local v181 = Center.CFrame:PointToObjectSpace(v178.Position)
		local v182 = (v176:GetAttribute("Size") or 9) / 2

		if not (math.abs(v181.X) <= v182 and math.abs(v181.Z) <= v182 and math.abs(v181.Y) < 7) then
			v178.AssemblyLinearVelocity = Vector3.zero
			v178.CFrame = CFrame.new(Center.Position + Vector3.new(0, 3, 0)) * Center.CFrame.Rotation
			task.wait(0.5)
		end

		if not (attribute or v49("liftfire", 3)) then
			t10.fire("Lift", true)
		end

		t14.note = attribute and "Lifting  |  Strength: " .. v52(t11.strength()) or "Getting on the barbell"

		if v35("autoBoost") and attribute and not v49("boost", 2) then
			t10.fire("Boost")
		end
	end
}

local t15

t15 = {
	note = nil,
	step = function()
		local now = os.clock()

		if not t12.phase or not t15.until_ then
			t12.phase = "fish"
			t15.until_ = now + (tonumber(t3.fishMinutes) or 5) * 60
			t12.hookController(true)
		end

		if t15.until_ <= now then
			if t12.phase == "fish" then
				t12.phase = "lift"
				t15.until_ = now + (tonumber(t3.liftMinutes) or 3) * 60
				t12.mode = false
				pcall(function()
					t10.invoke("FishMode", false)
				end)
			else
				t12.phase = "fish"
				t15.until_ = now + (tonumber(t3.fishMinutes) or 5) * 60
				t10.fire("Lift", false)
			end
		end

		local v185 = math.max(0, math.floor(t15.until_ - now))
		local v186 = string.format("%d:%02d", v185 // 60, v185 % 60)

		if t12.phase == "fish" then
			t15.note = "Fishing  |  Switching to lifting in " .. v186
			t12.cycle()
		else
			t15.note = "Lifting  |  Switching to fishing in " .. v186
			t14.step(true)
			task.wait(0.5)
		end
	end,
	stop = function()
		t12.phase = nil
		t15.until_ = nil
	end
}

local t16

t16 = {
	perfect = function(p31)
		local PowerMeter = t8.client("Fishing.PowerMeter")

		if not PowerMeter then
			return false
		end

		if p31 then
			if not t16.pmStop then
				t16.pmStop = rawget(PowerMeter, "stop")
				PowerMeter.stop = function(...)
					local v189, v190, v191 = t16.pmStop(...)

					if t2.alive and v35("perfectCast") then
						return 1, true, true
					end

					return v189, v190, v191
				end
			end
		elseif t16.pmStop then
			PowerMeter.stop = t16.pmStop
			t16.pmStop = nil
		end

		return true
	end
}
t16.clicker = function(p32)
	if p32 then
		if v51("Pass_AutoClicker") ~= true then
			t16.clickerSet = true
			LocalPlayer:SetAttribute("Pass_AutoClicker", true)
		end
	elseif t16.clickerSet then
		t16.clickerSet = nil
		LocalPlayer:SetAttribute("Pass_AutoClicker", nil)
	end
end

local t17

t17 = {
	list = {},
	placed = {},
	listen = function()
		local Inventory = t10.remote("Inventory")

		if Inventory then
			v38(Inventory.OnClientEvent, function(p33, p34)
				if type(p33) == "table" then
					t17.list = p33
				end

				if type(p34) == "table" then
					t17.placed = p34
				end
			end)
			t10.fire("Inventory")
		end
	end,
	items = function()
		local Backpack = t8.client("UI.Backpack")

		if Backpack then
			if type(Backpack.items) == "table" and #Backpack.items > 0 then
				return Backpack.items
			end
		end

		local t18 = {}
		local Animals = t8.shared("Animals")
		local v197 = t11.world()

		for _, v in ipairs(t17.list) do
			local v200 = true
			local v201 = true

			if Animals then
				if Animals.inWorld then
					v200, v201 = pcall(Animals.inWorld, v, v197)
				end
			end

			if not v200 or v201 then
				table.insert(t18, v)
			end
		end

		return t18
	end,
	value = function(p35)
		local n2 = 0
		local v203 = p35 or t17.items()

		for _, v in ipairs(v203) do
			if type(v) == "table" then
				n2 += t11.value(v)
			end
		end

		return n2
	end
}

local function best(p36)
	local v207
	local v208
	local v209 = p36 or {}

	for _, v in ipairs(v209) do
		if type(v) == "table" then
			local v212, v213 = t11.label(v)
			local v214 = t11.rarityRank(v213)

			if not v207 or v208 < v214 then
				v207 = v212
				v208 = v214
			end
		end
	end

	return v207
end

t17.best = best
t17.mutated = function(p37)
	local Mutation = p37.Mutation

	return Mutation ~= nil and Mutation ~= "" and Mutation ~= "None"
end
t17.sellList = function()
	local keepRarity = t3.keepRarity and t11.rarityRank(t3.keepRarity) or nil
	local v217 = v44()
	local attribute = v217 and v217:GetAttribute("Holding")
	local t19 = {}

	for _, v in ipairs(t17.items()) do
		if type(v) == "table" then
			if v.Uid ~= nil and v.Uid ~= attribute and not (v.Favorite or v.Locked) then
				local _, v223 = t11.label(v)
				local v224 = true

				if keepRarity and (not v223 or keepRarity <= t11.rarityRank(v223)) then
					v224 = false
				end

				if v35("keepMutated") and t17.mutated(v) then
					v224 = false
				end

				if v224 then
					table.insert(t19, v.Uid)
				end
			end
		end
	end

	return t19
end
t17.sell = function()
	if not (t3.keepRarity or v35("keepMutated")) then
		local v225 = #t17.items()

		t10.fire("SellAll")

		local stats = t2.stats

		stats.sold += v225

		return v225
	end

	local v227 = t17.sellList()

	for i, v in ipairs(v227) do
		t10.fire("SellAnimal", v)

		if i % 10 == 0 then
			task.wait(0.1)
		end
	end

	local stats = t2.stats

	stats.sold += #v227

	return #v227
end

local t20 = {
	note = nil,
	econPrice = function(p38, p39)
		local v232 = t11.econ()
		local v233 = v232 and v232[p38]
		local v234 = v233 and v233[p39]

		return type(v234) == "table" and tonumber(v234.Price) or nil
	end,
	rods = function()
		local t21 = {}
		local n3 = 1
		local RodsOwned = v51("RodsOwned") or "1"

		for match in string.gmatch(tostring(RodsOwned), "%d+") do
			local v239 = tonumber(match)

			t21[v239] = true
			n3 = math.max(n3, v239)
		end

		return t21, n3
	end
}

t20.nextRod = function()
	local _, v241 = t20.rods()
	local v242 = v241 + 1

	if t9.RODS[v242] then
		return v242, t20.econPrice("Rods", v242), t9.RODS[v242]
	end

	return nil
end
t20.rod = function()
	local _, v244 = t20.rods()

	if (tonumber(v51("RodTier")) or 1) ~= v244 and not v49("equiprod", 5) then
		t10.fire("EquipRod", v244)
	end

	local v245, v246 = t20.nextRod()

	if v245 and v246 and v246 <= t11.money() and not v49("buyrod", 3) then
		t10.fire("BuyRod", v245)

		local stats = t2.stats

		stats.upgrades += 1
		task.delay(1, function()
			t10.fire("EquipRod", v245)
		end)
	end
end
t20.barbellPrice = function()
	return t20.econPrice("Barbells", (tonumber(v51("BarbellTier")) or 1) + 1) or math.huge
end
t20.barbell = function()
	local v248 = t20.barbellPrice()

	if v248 ~= math.huge then
		if v248 <= t11.money() and not v49("barbell", 3) then
			t10.fire("UpgradeBarbell")

			local stats = t2.stats

			stats.upgrades += 1
		end
	end
end
t20.penPrice = function()
	local PlotUpgrades = t20.econPrice("PlotUpgrades", (tonumber(v51("PenLevel")) or 1) + 1)

	if PlotUpgrades then
		return PlotUpgrades
	end

	local v251 = t11.econ()
	local TankBoost = v251

	TankBoost = TankBoost and v251.TankBoost

	if type(TankBoost) == "table" and TankBoost.Price then
		return TankBoost.Price * (TankBoost.PriceGrowth or 1) ^ math.max(tonumber(v51("TankBoost")) or 0, 0)
	end

	return math.huge
end
t20.pen = function()
	local v253 = t20.penPrice()

	if v253 ~= math.huge and v253 <= t11.money() then
		if not v49("pen", 3) then
			t10.fire("UpgradePen")

			local stats = t2.stats

			stats.upgrades += 1
		end
	end
end
t20.rebirthCost = function()
	return 45 ^ (tonumber(v51("Rebirths")) or 0) * 500000000
end
t20.rebirth = function()
	if t11.money() < t20.rebirthCost() then
		return
	end

	if not v49("rebirth", 10) then
		t10.fire("Rebirth")
	end
end
t20.rodList = function()
	local v255 = t20.rods()
	local t22 = {}
	local t23 = {}

	for i, rod in ipairs(t9.RODS) do
		local Rods = t20.econPrice("Rods", i)
		local v261 = v255[i] and "  [Owned]"

		if not v261 then
			v261 = Rods and "  $" .. v52(Rods)
			v261 = v261 or ""
		end

		local v262 = rod .. v261

		t23[v262] = i
		table.insert(t22, v262)
	end

	return t22, t23
end
t20.useRod = function(p40)
	local _, v264 = t20.rodList()
	local v265 = v264[p40 or ""]

	if not v265 then
		return false, "Pick a rod first."
	end

	if t20.rods()[v265] then
		t10.fire("EquipRod", v265)

		return true, "Equipped " .. t9.RODS[v265] .. "."
	end

	local Rods = t20.econPrice("Rods", v265)

	if Rods and t11.money() < Rods then
		return false, "You need $" .. v52(Rods) .. "."
	end

	t10.fire("BuyRod", v265)
	task.delay(1, function()
		t10.fire("EquipRod", v265)
	end)

	return true, "Bought " .. t9.RODS[v265] .. "."
end
t20.baits = function()
	local t24 = {}
	local BaitsOwned = v51("BaitsOwned") or ""

	for match in string.gmatch(tostring(BaitsOwned), "[%w_]+") do
		t24[match] = true
	end

	return t24
end
t20.baitList = function()
	local v270 = t20.baits()
	local t25 = {}
	local t26 = {}

	for i, bait in ipairs(t9.BAITS) do
		local Baits = t20.econPrice("Baits", i)
		local v276 = t11.animalName(bait)
		local v277 = v270[bait] and "  [Owned]"
		local v278 = v276 .. (v277 or Baits and "  $" .. v52(Baits) or "  (Robux)")

		t26[v278] = bait
		table.insert(t25, v278)
	end

	return t25, t26
end
t20.useBait = function(p41)
	local _, v280 = t20.baitList()
	local v281 = v280[p41 or ""]

	if not v281 then
		return false, "Pick a bait first."
	end

	if t20.baits()[v281] then
		t10.fire("EquipBait", v281)

		return true, "Equipped " .. t11.animalName(v281) .. "."
	end

	local v282 = table.find(t9.BAITS, v281)
	local Baits = v282 and t20.econPrice("Baits", v282)

	if not Baits then
		return false, "That bait is Robux only."
	end

	if t11.money() < Baits then
		return false, "You need $" .. v52(Baits) .. "."
	end

	t10.fire("BuyBait", v281)
	task.delay(1, function()
		t10.fire("EquipBait", v281)
	end)

	return true, "Bought " .. t11.animalName(v281) .. "."
end
t20.bait = function()
	local v284 = t20.baits()

	for i, bait in ipairs(t9.BAITS) do
		local Baits = t20.econPrice("Baits", i)

		if Baits and not v284[bait] and Baits <= t11.money() then
			if not v49("bait" .. bait, 5) then
				t10.fire("BuyBait", bait)

				local stats = t2.stats

				stats.upgrades += 1
				v284[bait] = true
			end
		end
	end

	local v289

	for _, bait in ipairs(t9.BAITS) do
		if v284[bait] then
			v289 = bait
		end
	end

	if v289 and v51("Bait") ~= v289 then
		if not v49("equipbait", 5) then
			t10.fire("EquipBait", v289)
		end
	end
end
t20.rodName = function()
	return t9.RODS[tonumber(v51("RodTier")) or 1] or "?"
end

local t27

t27 = {
	list = function()
		local v293 = t11.canyon()
		local v294 = t11.world()
		local t28 = {}
		local t29 = {}

		for i, biome in ipairs(t9.BIOMES) do
			local n4 = 1

			if v293 and type(v293.worldOfBiome) == "function" then
				local ok, result = pcall(v293.worldOfBiome, i)

				n4 = ok and tonumber(result) or 1
			end

			if n4 == v294 then
				t29[biome] = i
				table.insert(t28, biome)
			end
		end

		return t28, t29
	end,
	set = function(p42)
		local _, v303 = t27.list()
		local v304 = v303[p42 or ""]

		if not v304 then
			return false, "Pick a biome first."
		end

		local ThrowCap = t8.client("Fishing.ThrowCap")

		if ThrowCap and type(ThrowCap.set) == "function" then
			pcall(ThrowCap.set, v304)
		else
			t10.fire("SetSetting", "ThrowCap", v304)
		end

		return true, "Your throws now stop at " .. p42 .. ". If you are not strong enough to reach it yet, you throw as far as you can."
	end,
	reset = function()
		local ThrowCap = t8.client("Fishing.ThrowCap")

		if ThrowCap then
			if type(ThrowCap.set) == "function" then
				pcall(ThrowCap.set, 0)
			else
				t10.fire("SetSetting", "ThrowCap", 0)
			end
		else
			t10.fire("SetSetting", "ThrowCap", 0)

			return
		end
	end,
	current = function()
		local v307 = tonumber(v51("ThrowCap")) or 0

		if v307 > 0 and t9.BIOMES[v307] then
			return t9.BIOMES[v307]
		end

		return "Max Distance"
	end
}

local t30 = {
	playtime = function()
		local Playtime = t8.shared("Playtime")
		local Rewards = Playtime and Playtime.Rewards or {}
		local v311 = tonumber(v51("PlaySeconds")) or 0

		for i, Reward in ipairs(Rewards) do
			if type(Reward) == "table" then
				if (tonumber(Reward.At) or 0) * 60 <= v311 and not v49("play" .. i, 45) then
					t10.fire("ClaimPlaytime", i)
				end
			end
		end
	end,
	gift = function()
		if v51("FreeGiftReady") == true then
			if not v49("gift", 10) then
				t10.fire("ClaimFreeGift")

				local stats = t2.stats

				stats.claims += 1
			end
		end
	end,
	offline = function()
		if v49("offline", 300) then
			return
		end

		local OfflineEarnings, v316 = t10.invoke("OfflineEarnings", "claim")

		if OfflineEarnings and v316 then
			local stats = t2.stats

			stats.claims += 1
		end
	end,
	index = function()
		if not v49("index", 20) then
			t10.fire("ClaimIndex", "all")
		end
	end,
	potions = function()
		local ok, result = pcall(function()
			return HttpService:JSONDecode(v51("PotionStock") or "{}")
		end)
		local n5 = 0

		if ok and type(result) == "table" then
			for k, v in pairs(result) do
				if type(v) == "number" then
					if v > 0 and string.match(tostring(k), "^%a+:%d+$") then
						for i = 1, math.min(v, 25) do
							t10.fire("UsePotion", k)
							n5 += 1
							task.wait(0.15)
						end
					end
				end
			end
		end

		return n5
	end
}
local t31

t31 = {
	note = nil,
	state = function()
		return workspace:GetAttribute("BossState")
	end,
	monster = function()
		local BossArena = workspace:FindFirstChild("BossArena")

		return BossArena and BossArena:FindFirstChild("LochNessBoss")
	end,
	target = function()
		local v326 = t31.monster()

		if not v326 then
			return nil
		end

		local v327 = v45()
		local v328
		local v329

		for _, descendant in ipairs(v326:GetDescendants()) do
			if descendant:IsA("BasePart") then
				local Magnitude = v327 and (descendant.Position - v327.Position).Magnitude or 0

				if not v328 or Magnitude < v329 then
					v328 = descendant
					v329 = Magnitude
				end
			end
		end

		return v328
	end
}
t31.join = function()
	if t31.state() == "Join" and v51("BossJoined") ~= true and not v49("bossjoin", 5) then
		t10.fire("Boss", "Join")
	end
end
t31.fight = function()
	local v333 = t31.state()

	if v333 ~= "Fight" then
		t31.note = v333 and "Boss: " .. tostring(v333) or "No boss right now"

		return
	end

	if v51("BossJoined") ~= true then
		t31.note = "Boss fight running, you did not join"

		return
	end

	local v334 = t31.target()

	if not v334 then
		t31.note = "Looking for the boss"

		return
	end

	local BossRod = t8.client("Boss.BossRod")

	if BossRod and type(BossRod.press) == "function" and workspace.CurrentCamera then
		local v336, v337 = workspace.CurrentCamera:WorldToViewportPoint(v334.Position)

		if v337 then
			pcall(BossRod.press, Vector2.new(v336.X, v336.Y))
			t31.note = "Fighting the boss"

			return
		end
	end

	local BossArena = workspace:FindFirstChild("BossArena")
	local attribute = BossArena and BossArena:GetAttribute("WaterY") or v334.Position.Y

	if not v49("bosscast", 2) then
		t10.fire("Boss", "Cast", Vector3.new(v334.Position.X, attribute, v334.Position.Z))

		local stats = t2.stats

		stats.bossCasts += 1
	end

	t10.fire("Boss", "Reel")
	t31.note = "Fighting the boss"
end
t31.listen = function()
	local Boss = t10.remote("Boss")

	if not Boss then
		return
	end

	v38(Boss.OnClientEvent, function(p43)
		if p43 == "Warn" and v35("autoDodge") then
			local v342 = v45()

			if v342 then
				local LookVector = workspace.CurrentCamera.CFrame.LookVector
				local vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)

				v342.AssemblyLinearVelocity = (vector3.Magnitude > 0.1 and vector3.Unit or Vector3.new(0, 0, -1)) * 85 + Vector3.new(0, 18, 0)
			end

			t10.fire("Boss", "Dodge")
		end
	end)
end

local t32 = {
	plot = function()
		local v346 = t11.plot()
		local Spawn = v346 and v346:FindFirstChild("Spawn")

		return Spawn and Spawn.CFrame + Vector3.new(0, 4, 0)
	end,
	dock = function()
		return t12.spot()
	end,
	barbell = function()
		local v348 = t14.zone()
		local Center = v348 and v348:FindFirstChild("Center")

		return Center and CFrame.new(Center.Position + Vector3.new(0, 3, 0))
	end,
	sell = function()
		local v350 = t11.worldFolder()
		local SellStand = v350 and v350:FindFirstChild("SellStand")

		if not SellStand then
			return nil
		end

		local pivot = SellStand:IsA("Model") and SellStand:GetPivot()

		pivot = pivot or SellStand.CFrame

		return pivot + Vector3.new(0, 5, 0) + pivot.LookVector * 8
	end,
	go = function(p44)
		local v353 = p44()
		local v354 = v45()

		if not v353 or not v354 then
			return false
		end

		v354.AssemblyLinearVelocity = Vector3.zero
		v354.CFrame = v353

		return true
	end
}
local t33

t33 = {
	stop = function()
		if t33.bv then
			t33.bv:Destroy()
			t33.bv = nil
		end

		if t33.bg then
			t33.bg:Destroy()
			t33.bg = nil
		end

		local v356 = v47()

		if v356 then
			v356.PlatformStand = false
		end
	end,
	step = function()
		local v357 = v45()
		local v358 = v47()

		if not v357 then
			return
		end

		if not t33.bv or t33.bv.Parent ~= v357 then
			t33.stop()
			t33.bv = Instance.new("BodyVelocity")
			t33.bv.MaxForce = Vector3.new(1000000, 1000000, 1000000)
			t33.bv.Velocity = Vector3.zero
			t33.bv.Parent = v357
			t33.bg = Instance.new("BodyGyro")
			t33.bg.MaxTorque = Vector3.new(1000000, 1000000, 1000000)
			t33.bg.P = 9000
			t33.bg.Parent = v357
		end

		if v358 then
			v358.PlatformStand = true
		end

		local vector3 = Vector3.zero

		if not UserInputService:GetFocusedTextBox() then
			if UserInputService:IsKeyDown(Enum.KeyCode.W) then
				vector3 += workspace.CurrentCamera.CFrame.LookVector
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.S) then
				vector3 -= workspace.CurrentCamera.CFrame.LookVector
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.A) then
				vector3 -= workspace.CurrentCamera.CFrame.RightVector
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.D) then
				vector3 += workspace.CurrentCamera.CFrame.RightVector
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
				vector3 += Vector3.yAxis
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
				vector3 -= Vector3.yAxis
			end
		end

		if v358 and v358.MoveDirection.Magnitude > 0 and vector3.Magnitude == 0 then
			vector3 = v358.MoveDirection
		end

		local bv = t33.bv
		local velocity = vector3.Magnitude > 0

		if velocity then
			velocity = vector3.Unit * (tonumber(t3.flySpeed) or 60)
		end

		bv.Velocity = velocity or Vector3.zero
		t33.bg.CFrame = workspace.CurrentCamera.CFrame
	end
}

local function v362(p45)
	if p45 then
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
local function v371(p46)
	if p46 then
		for _, descendant in ipairs(workspace:GetDescendants()) do
			if not (descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Beam")) then
				if not (descendant:IsA("Smoke") or descendant:IsA("Fire") or not not descendant:IsA("Sparkles")) then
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
local function v375(p47)
	local v376 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p47)
	local ok, result = pcall(function()
		return game:HttpGet(v376)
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
local function v381(p48)
	pcall(function()
		TeleportService:TeleportToPlaceInstance(game.PlaceId, p48, LocalPlayer)
	end)
end
local function v382(p49)
	local t34 = {}
	local v384 = v375
	local v385 = p49 and "Asc" or "Desc"

	for _, v in ipairs(v384(v385)) do
		if v.id ~= game.JobId then
			if (v.playing or 0) < (v.maxPlayers or 0) then
				if p49 then
					if not ((v.playing or 0) > 0) then
						continue
					end
				end

				table.insert(t34, v)
			end
		end
	end

	if #t34 == 0 then
		return false
	end

	v381(p49 and t34[1].id or t34[math.random(1, #t34)].id)

	return true
end
local function v388()
	if #Players:GetPlayers() <= 1 then
		pcall(function()
			TeleportService:Teleport(game.PlaceId, LocalPlayer)
		end)
	else
		v381(game.JobId)
	end
end
local function v389(p50)
	if type(setfpscap) ~= "function" then
		return false
	end

	pcall(setfpscap, p50)

	return true
end
local function v390(p51, p52, p53)
	task.spawn(function()
		local v391

		while t2.alive do
			local ok, result = pcall(p52)

			if not ok then
				result = "Info unavailable right now"
			end

			if type(result) == "string" and result ~= v391 then
				v391 = result
				pcall(function()
					p51:Set(result)
				end)
			end

			task.wait(p53 or 0.5)
		end
	end)
end
local function v394(p54)
	local function v395(p55)
		t3[p54] = p55
	end

	return v395
end
local function v396(p56, p57, p58, p59)
	local _

	return p56:Toggle({
		Title = p57,
		Value = false,
		Flag = p58,
		Callback = function(p60)
			pcall(p59, p60)
		end
	})
end
local function v399(p61, p62, p63, p64, p65, p66)
	local function v400(p67)
		if p66 then
			pcall(p66, p67)
		end

		if p67 then
			v40(p63, p64, p65)
		else
			v42(p63)
		end
	end

	return v396(p61, p62, p63, v400)
end
local function v401(p68, p69, p70, p71, p72, p73, p74, p75)
	local v402 = p68
	local Slider = p68.Slider
	local t35 = {
		Title = p69,
		Step = p74 or 1,
		Value = {
			Min = p71,
			Max = p72,
			Default = p73
		},
		Flag = p70,
		Callback = function(p76)
			pcall(p75, p76)
		end
	}

	return Slider(v402, t35)
end
local function v405(p77, p78, p79)
	return p77:Button({
		Title = p78,
		Callback = function()
			task.spawn(pcall, p79)
		end
	})
end
local function v406(p80, p81, p82)
	return p80:Paragraph({
		Title = p81,
		Content = p82
	})
end
local function v407()
	if not t2.alive then
		return
	end

	t2.alive = false
	table.clear(t5)
	t12.hookController(false)
	t15.stop()
	t16.perfect(false)
	t16.clicker(false)
	t33.stop()
	v362(false)
	v371(false)

	for k in pairs(t2.noclipParts) do
		if k.Parent then
			k.CanCollide = true
		end
	end

	local v409 = v47()

	if v409 and t2.walkSet then
		v409.WalkSpeed = 16
	end

	if v409 and t2.jumpSet then
		v409.JumpPower = 50
	end

	if t2.fpsSet then
		v389(0)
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
	v31.NEOX_FFSA_Unload = nil
end

local v412 = lib:CreateWindow({
	Title = "NEOX HUB",
	Subtitle = "Fish For Sea Animals",
	Keybind = "RightControl",
	Size = UDim2.fromOffset(720, 480),
	ResetOnUnload = true,
	ErrorNotifications = false,
	Loading = {
		Title = "NEOX HUB",
		Text = "Loading Fish For Sea Animals"
	},
	ConfigurationSaving = {
		Enabled = true,
		FolderName = "NEOX HUB",
		FileName = "FishForSeaAnimals",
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

v31.NEOX_FFSA_Unload = function()
	v407()
	pcall(function()
		lib:Destroy()
	end)
end
pcall(function()
	lib:OnUnload(v407)
end)
pcall(function()
	v412:HeaderButton({
		Icon = "discord",
		Tooltip = "Copy Discord invite",
		Callback = function()
			lib:Copy("https://neoxsoftworks.eu/discord")
		end
	})
end)

local t36 = {}

local function v414(p83, p84)
	local ok, result = pcall(p84)

	if not ok then
		v43("NEOX HUB", p83 .. " failed to load: " .. tostring(result), "Error")
	end
end

local v417 = v412:TabSection({
	Title = "Farm"
})
local v418 = v417:Tab({
	Title = "Fishing",
	Icon = "fish"
})
local v419 = v417:Tab({
	Title = "Strength",
	Icon = "dumbbell"
})
local v420 = v417:Tab({
	Title = "Boss",
	Icon = "swords"
})
local v421 = v412:TabSection({
	Title = "Animals"
})
local v422 = v421:Tab({
	Title = "Base",
	Icon = "house"
})
local v423 = v421:Tab({
	Title = "Sell",
	Icon = "badge-dollar-sign"
})
local v424 = v412:TabSection({
	Title = "Shop & Rewards"
})
local v425 = v424:Tab({
	Title = "Shop",
	Icon = "shopping-cart"
})
local v426 = v424:Tab({
	Title = "Rebirth",
	Icon = "refresh-cw"
})
local v427 = v424:Tab({
	Title = "Rewards",
	Icon = "gift"
})
local v428 = v412:TabSection({
	Title = "Utility"
})
local v429 = v428:Tab({
	Title = "Teleport",
	Icon = "map-pin"
})
local v430 = v428:Tab({
	Title = "Player",
	Icon = "user"
})
local v431 = v428:Tab({
	Title = "Visuals",
	Icon = "eye"
})
local v432 = v428:Tab({
	Title = "Performance",
	Icon = "gauge"
})
local v433 = v428:Tab({
	Title = "Server",
	Icon = "server"
})

local function v434(p85)
	return p85 and p85 ~= math.huge and "$" .. v52(p85) or "Maxed"
end

v414("Fishing", function()
	v418:Section("Overview")
	v390(v406(v418, "Your Stats", "Updating..."), function()
		local v435 = t11.money()

		t2.startMoney = t2.startMoney or v435
		t2.startClock = t2.startClock or os.clock()

		local stats = t2.stats
		local v437 = math.max((os.clock() - t2.startClock) / 60, 0.016666666666666666)
		local v438 = v52(v435)
		local v439 = v52(v435 - t2.startMoney)
		local v440 = v52(v51("Income") or 0)
		local v441 = v52(t11.strength())
		local v442 = v52(v51("BestThrow") or 0)
		local v443 = tostring(v51("LuckMult") or 1)
		local v444 = t20.rodName()
		local animalName = t11.animalName

		return "Money: $" .. v438 .. "  |  Earned: $" .. v439 .. "  |  Income: $" .. v440 .. "/s" .. "\nStrength: " .. v441 .. "  |  Best Throw: " .. v442 .. "m  |  Luck: x" .. v443 .. "\nRod: " .. v444 .. "  |  Bait: " .. animalName(v51("Bait") or "None") .. "\nCatches: " .. v52(stats.catches) .. " (" .. string.format("%.1f", stats.catches / v437) .. "/min)  |  Got Away: " .. v52(stats.misses) .. (t12.best and "\nBest Catch: " .. t12.best or "")
	end, 1)
	v418:Section("Auto Fish")
	v390(v406(v418, "Auto Fish", "Updating..."), function()
		if v35("autoFish") then
			return (t12.note or "Starting...") .. (t12.last and "\nLast Catch: " .. t12.last or "")
		end

		return "Off"
	end, 0.3)

	local function v446(p86)
		t3.autoFish = p86

		if p86 then
			t12.hookController(true)
		elseif not v35("cycle") then
			task.spawn(t12.stop)
		end
	end

	t36.autoFish = v399(v418, "Auto Fish", "AutoFish", 0.1, t12.cycle, v446)
	v401(v418, "Catch Delay", "CatchDelay", 0.5, 8, 2, 0.5, v394("catchDelay"))
	v406(v418, "How It Works", "Takes you to the dock, casts a perfect throw every time and lands every catch without the reel minigame. It never stops after a catch. Raise Catch Delay if catches start getting away.")
	v418:Section("Where To Fish")
	v390(v406(v418, "Throwing To", "Updating..."), t27.current, 1)
	t36.biomePick = v418:Dropdown({
		Title = "Biome",
		Values = t27.list(),
		Flag = "BiomePick",
		Callback = v394("biomePick")
	})
	v405(v418, "Throw To This Biome", function()
		local v447, v448 = t27.set(t3.biomePick)

		v43("Biome", v448, v447 and "Success" or "Warning")
	end)
	v405(v418, "Throw Max Distance", function()
		t27.reset()
		v43("Biome", "Your throws go as far as you can again.", "Success")
	end)
	v406(v418, "How It Works", "Every biome has its own animals. Pick one to farm only that biome. Throw Max Distance goes as far as your Strength allows, where the rarest animals are.")
	v418:Section("Alerts")
	t36.alert = v418:Dropdown({
		Title = "Alert Rarity And Above",
		Values = t11.rarities(),
		Flag = "AlertRarity",
		Callback = v394("alertRarity")
	})
	v418:Section("Manual Fishing")
	v396(v418, "Always Perfect Cast", "PerfectCast", function(p87)
		t3.perfectCast = p87

		if not t16.perfect(p87) then
			if p87 then
				v43("Fishing", "Could not hook the cast meter.", "Warning")
			end
		end
	end)
	v396(v418, "Free Auto Clicker", "FreeClicker", function(p88)
		t3.freeClicker = p88
		t16.clicker(p88)
	end)
end)
v414("Strength", function()
	v419:Section("Auto Lift")
	v390(v406(v419, "Auto Lift", "Updating..."), function()
		if v35("autoLift") then
			return t14.note or "Starting..."
		end

		return "Off  |  Strength: " .. v52(t11.strength())
	end, 0.5)
	t36.autoLift = v399(v419, "Auto Lift", "AutoLift", 1, t14.step, v394("autoLift"))
	v396(v419, "Auto Speed Boost", "AutoBoost", v394("autoBoost"))
	v406(v419, "How It Works", "Puts you on your barbell and keeps lifting for Strength. More Strength means longer throws and rarer animals. Auto Speed Boost grabs every 2x boost the game offers while you lift. Auto Lift waits while Auto Fish is on.")
	v419:Section("Barbell")
	v390(v406(v419, "Barbell", "Updating..."), function()
		return "Tier: " .. tostring(v51("BarbellTier") or 1) .. "  |  Next: " .. v434(t20.barbellPrice())
	end, 1)
	v399(v419, "Auto Upgrade Barbell", "AutoBarbell", 2, t20.barbell, v394("autoBarbell"))
	v419:Section("Fish & Lift Cycle")
	v390(v406(v419, "Cycle", "Updating..."), function()
		if v35("cycle") then
			return t15.note or "Starting..."
		end

		return "Off"
	end, 0.5)
	t36.cycle = v399(v419, "Fish & Lift Cycle", "Cycle", 0.1, t15.step, function(p89)
		t3.cycle = p89

		if not p89 then
			t15.stop()

			if not v35("autoFish") then
				task.spawn(t12.stop)
			end
		end
	end)
	v401(v419, "Fish Minutes", "FishMinutes", 1, 30, 5, 1, v394("fishMinutes"))
	v401(v419, "Lift Minutes", "LiftMinutes", 1, 30, 3, 1, v394("liftMinutes"))
	v406(v419, "How It Works", "Fully AFK: fishes for the minutes you set, then lifts for the minutes you set, and repeats forever. Turn Auto Fish and Auto Lift off when you use this.")
end)
v414("Boss", function()
	v420:Section("Status")
	v390(v406(v420, "Boss", "Updating..."), function()
		local v449 = t31.state()
		local v450 = v51("BossJoined") == true

		return "State: " .. tostring(v449 or "None") .. "  |  Joined: " .. (v450 and "Yes" or "No") .. (v35("autoBoss") and t31.note and "\n" .. t31.note or "")
	end, 0.5)
	v420:Section("Auto Boss")
	v399(v420, "Auto Join Boss", "AutoJoinBoss", 1, t31.join, v394("autoJoinBoss"))
	t36.autoBoss = v399(v420, "Auto Fight Boss", "AutoFightBoss", 0.08, t31.fight, v394("autoBoss"))
	v396(v420, "Auto Dodge Attacks", "AutoDodge", v394("autoDodge"))
	v406(v420, "How It Works", "Joins every boss fight, casts at the boss and reels it in for you. Auto Dodge jumps out of the way every time the boss warns an attack.")
end)
v414("Base", function()
	v422:Section("Your Base")
	v390(v406(v422, "Base", "Updating..."), function()
		local placed = t17.placed or {}
		local v452 = #placed

		return "Animals In Base: " .. v452 .. " / " .. tostring(v51("PenCapacity") or "?") .. "  |  Income: $" .. v52(v51("Income") or 0) .. "/s" .. (t17.best(placed) and "\nBest In Base: " .. t17.best(placed) or "")
	end, 1)
	v405(v422, "Teleport To My Base", function()
		if not t32.go(t32.plot) then
			v43("Base", "Could not find your base.", "Warning")
		end
	end)
	v422:Section("Best Animals")
	v399(v422, "Auto Place Best Animals", "AutoEquipBest", 10, function()
		t10.fire("EquipBest")
	end, v394("autoEquip"))
	v405(v422, "Place Best Animals Now", function()
		t10.fire("EquipBest")
		v43("Base", "Your best animals are now in your base.", "Success")
	end)
	v406(v422, "How It Works", "Puts the animals that earn the most into your base and swaps out weaker ones, so your income is always as high as it can be.")
	v422:Section("Base Size")
	v390(v406(v422, "Base Size", "Updating..."), function()
		return "Level: " .. tostring(v51("PenLevel") or 1) .. "  |  Space: " .. tostring(v51("PenCapacity") or "?") .. "  |  Next: " .. v434(t20.penPrice())
	end, 1)
	v399(v422, "Auto Upgrade Base", "AutoPen", 2, t20.pen, v394("autoPen"))
end)
v414("Sell", function()
	v423:Section("Backpack")
	v390(v406(v423, "Backpack", "Updating..."), function()
		local v453 = t17.items()

		return "Animals: " .. #v453 .. "  |  Worth At Least: $" .. v52(t17.value(v453)) .. (t17.best(v453) and "\nBest: " .. t17.best(v453) or "") .. "\nSold This Session: " .. v52(t2.stats.sold)
	end, 1)
	v423:Section("What To Keep")
	t36.keep = v423:Dropdown({
		Title = "Keep Rarity And Above",
		Values = t11.rarities(),
		Flag = "KeepRarity",
		Callback = v394("keepRarity")
	})
	v396(v423, "Keep Mutated Animals", "KeepMutated", v394("keepMutated"))
	v423:Section("Selling")

	local function v454()
		if not v49("autosell", tonumber(t3.sellEvery) or 20) then
			t17.sell()
		end
	end

	v399(v423, "Auto Sell", "AutoSell", 1, v454, v394("autoSell"))
	v401(v423, "Sell Every", "SellEvery", 5, 120, 20, 5, v394("sellEvery"))
	v405(v423, "Sell Now", function()
		v43("Sell", "Sold " .. t17.sell() .. " animals.", "Success")
	end)
	v406(v423, "How It Works", "Sells animals from your backpack only, never from your base. Pick a rarity to keep it and everything rarer. With nothing picked and Keep Mutated off, it sells your whole backpack. Turn on Auto Place Best Animals in the Base tab first so your best ones are safe.")
end)
v414("Shop", function()
	v425:Section("Rods")
	v390(v406(v425, "Rods", "Updating..."), function()
		local v455, v456, v457 = t20.nextRod()

		return "Equipped: " .. t20.rodName() .. "\nNext: " .. (v455 and v457 .. "  " .. v434(v456) or "All owned")
	end, 1)
	t36.rodPick = v425:Dropdown({
		Title = "Rod",
		Values = t20.rodList(),
		Flag = "RodPick",
		Callback = v394("rodPick")
	})
	v405(v425, "Buy / Equip Rod", function()
		local v458, v459 = t20.useRod(t3.rodPick)

		v43("Rods", v459, v458 and "Success" or "Warning")

		local rodPick = t36.rodPick
		local v461 = rodPick
		local Refresh = rodPick.Refresh
		local v463 = t20.rodList()

		Refresh(v461, v463)
	end)
	v399(v425, "Auto Buy Best Rod", "AutoRod", 2, t20.rod, v394("autoRod"))
	v425:Section("Bait")
	v390(v406(v425, "Bait", "Updating..."), function()
		return "Equipped: " .. t11.animalName(v51("Bait") or "None")
	end, 1)
	t36.baitPick = v425:Dropdown({
		Title = "Bait",
		Values = t20.baitList(),
		Flag = "BaitPick",
		Callback = v394("baitPick")
	})
	v405(v425, "Buy / Equip Bait", function()
		local v464, v465 = t20.useBait(t3.baitPick)

		v43("Bait", v465, v464 and "Success" or "Warning")

		local baitPick = t36.baitPick
		local v467 = baitPick
		local Refresh = baitPick.Refresh
		local v469 = t20.baitList()

		Refresh(v467, v469)
	end)
	v399(v425, "Auto Buy & Equip Best Bait", "AutoBait", 3, t20.bait, v394("autoBait"))
	v406(v425, "How It Works", "Better rods pull in stronger animals. Better bait gives more luck. The auto options buy the next one the moment you can afford it and equip your best.")
end)
v414("Rebirth", function()
	v426:Section("Rebirth")
	v390(v406(v426, "Rebirth", "Updating..."), function()
		local v470 = t20.rebirthCost()
		local v471 = math.clamp(t11.money() / v470 * 100, 0, 100)

		return "Rebirths: " .. v52(v51("Rebirths") or 0) .. "\nCost: $" .. v52(v470) .. "  (" .. string.format("%.1f", v471) .. "%)"
	end, 1)
	v399(v426, "Auto Rebirth", "AutoRebirth", 3, t20.rebirth, v394("autoRebirth"))
	v405(v426, "Rebirth Now", function()
		t10.fire("Rebirth")
	end)
	v406(v426, "How It Works", "Rebirthing gives you a permanent money boost. Auto Rebirth does it the moment you have enough money and Strength.")
end)
v414("Rewards", function()
	v427:Section("Claims")
	v399(v427, "Auto Claim Playtime Rewards", "AutoPlaytime", 10, t30.playtime, v394("autoPlaytime"))
	v399(v427, "Auto Claim Free Gift", "AutoGift", 5, t30.gift, v394("autoGift"))
	v399(v427, "Auto Claim Offline Earnings", "AutoOffline", 30, t30.offline, v394("autoOffline"))
	v399(v427, "Auto Claim Index Rewards", "AutoClaimIndex", 5, t30.index, v394("autoIndex"))
	v405(v427, "Claim Everything Now", function()
		local tried = t2.tried
		local tried2 = t2.tried

		t2.tried.index = nil
		tried.gift = nil
		tried2.offline = nil
		t30.playtime()
		t30.gift()
		t30.index()
		t30.offline()
		v43("Rewards", "Claimed everything that was ready.", "Success")
	end)
	v427:Section("Potions")
	v399(v427, "Auto Use Potions", "AutoPotions", 30, t30.potions, v394("autoPotions"))
	v405(v427, "Use All Potions", function()
		local v474 = t30.potions()

		v43("Potions", v474 > 0 and "Used " .. v474 .. " potions." or "You have no potions.", v474 > 0 and "Success" or "Warning")
	end)
end)
v414("Teleport", function()
	v429:Section("Places")
	v405(v429, "My Base", function()
		if not t32.go(t32.plot) then
			v43("Teleport", "Could not find your base.", "Warning")
		end
	end)
	v405(v429, "Fishing Dock", function()
		if not t32.go(t32.dock) then
			v43("Teleport", "Could not find the dock.", "Warning")
		end
	end)
	v405(v429, "My Barbell", function()
		if not t32.go(t32.barbell) then
			v43("Teleport", "Could not find your barbell.", "Warning")
		end
	end)
	v405(v429, "Sell Stand", function()
		if not t32.go(t32.sell) then
			v43("Teleport", "Could not find the sell stand.", "Warning")
		end
	end)
	v429:Section("Players")
	v429:Dropdown({
		Title = "Player",
		Players = true,
		ExcludeSelf = true,
		Callback = v394("playerPick")
	})
	v405(v429, "Teleport To Player", function()
		if t3.playerPick then
			local v475 = lib.Utils.GetPlayer(tostring(t3.playerPick))
			local v476 = v475 and lib.Utils.GetRoot(v475)
			local v477 = v45()

			if v476 and v477 then
				v477.CFrame = v476.CFrame * CFrame.new(0, 0, 4)

				return
			end
		else
			v45()
		end

		v43("Teleport", "Pick a player first.", "Warning")
	end)
end)
v414("Player", function()
	v430:Section("Movement")
	v399(v430, "Walk Speed", "WalkOn", 0.1, function()
		local v478 = v47()

		if v478 then
			v478.WalkSpeed = tonumber(t3.walkSpeed) or 16
			t2.walkSet = true
		end
	end, function(p90)
		local v479 = v47()

		if not p90 then
			if v479 and t2.walkSet then
				v479.WalkSpeed = 16
				t2.walkSet = false
			end
		end
	end)
	v401(v430, "Walk Speed Value", "WalkSpeed", 16, 200, 16, 1, v394("walkSpeed"))
	v399(v430, "Jump Power", "JumpOn", 0.1, function()
		local v480 = v47()

		if v480 then
			v480.UseJumpPower = true
			v480.JumpPower = tonumber(t3.jumpPower) or 50
			t2.jumpSet = true
		end
	end, function(p91)
		local v481 = v47()

		if not p91 and v481 then
			if t2.jumpSet then
				v481.JumpPower = 50
				t2.jumpSet = false
			end
		end
	end)
	v401(v430, "Jump Power Value", "JumpPower", 50, 300, 50, 5, v394("jumpPower"))
	v396(v430, "Infinite Jump", "InfJump", v394("infJump"))
	v399(v430, "Noclip", "Noclip", 0, function()
		local v482 = v44()
		local descendants = v482 and v482:GetDescendants()

		descendants = descendants or {}

		for _, descendant in ipairs(descendants) do
			if descendant:IsA("BasePart") and descendant.CanCollide then
				t2.noclipParts[descendant] = true
				descendant.CanCollide = false
			end
		end
	end, function(p92)
		if not p92 then
			for k in pairs(t2.noclipParts) do
				if k.Parent then
					k.CanCollide = true
				end
			end

			table.clear(t2.noclipParts)
		end
	end)

	local function v487(p93)
		t3.fly = p93

		if not p93 then
			t33.stop()
		end
	end

	t36.fly = v396(v430, "Fly", "Fly", v487)
	v401(v430, "Fly Speed", "FlySpeed", 20, 300, 60, 5, v394("flySpeed"))
	v430:Section("Protection")
	v396(v430, "Anti AFK", "AntiAfk", v394("antiAfk"))
	v396(v430, "Auto Reconnect On Kick", "AutoReconnect", v394("autoReconnect"))
end)
v414("Visuals", function()
	v431:Section("World")
	v399(v431, "Full Bright", "FullBright", 1, function()
		v362(true)
	end, function(p94)
		if not p94 then
			v362(false)
		end
	end)
	v396(v431, "Remove Particles", "NoEffects", v371)
end)
v414("Performance", function()
	v432:Section("Performance")
	v396(v432, "FPS Cap", "FpsCapOn", function(p95)
		t3.fpsCapOn = p95

		local v488 = v389(p95 and (tonumber(t3.fps) or 240) or 0)

		t2.fpsSet = v488 and p95 or t2.fpsSet

		if p95 and not v488 then
			v43("Performance", "Your executor does not support FPS cap.", "Warning")
		end
	end)
	v401(v432, "Max FPS", "FpsValue", 15, 360, 240, 1, function(p96)
		t3.fps = p96

		if t3.fpsCapOn then
			v389(p96)
		end
	end)
	v396(v432, "No Rendering", "NoRender", function(p97)
		RunService:Set3dRenderingEnabled(not p97)
	end)
end)
v414("Server", function()
	v433:Section("Server")
	v405(v433, "Rejoin", v388)
	v405(v433, "Server Hop", function()
		if not v382(false) then
			v43("Server", "No other server found.", "Warning")
		end
	end)
	v405(v433, "Join Smallest Server", function()
		if not v382(true) then
			v43("Server", "No other server found.", "Warning")
		end
	end)
	v433:Section("Utility")
	v405(v433, "Copy Job Id", function()
		lib:Copy(game.JobId)
	end)
end)
v414("Settings", function()
	local v489 = v412:SettingsTab({
		Server = false
	})

	v489:Section("Keybinds")

	local function v490(p98, p99, p100)
		v489:Keybind({
			Title = p98,
			Flag = p99,
			Callback = function()
				if p100 then
					p100:Set(not p100.Value)
				end
			end
		})
	end

	v490("Auto Fish Key", "AutoFishKey", t36.autoFish)
	v490("Auto Lift Key", "AutoLiftKey", t36.autoLift)
	v490("Fish & Lift Cycle Key", "CycleKey", t36.cycle)
	v490("Auto Fight Boss Key", "AutoFightBossKey", t36.autoBoss)
	v490("Fly Key", "FlyKey", t36.fly)
end)
v38(RunService.Heartbeat, function()
	if t3.fly then
		t33.step()
	end
end)
v38(UserInputService.JumpRequest, function()
	if t3.infJump then
		local v491 = v47()

		if v491 then
			v491:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end
end)
v38(LocalPlayer.Idled, function()
	if t3.antiAfk then
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
	end
end)
v38(GuiService.ErrorMessageChanged, function()
	if t3.autoReconnect then
		task.delay(4, v388)
	end
end)
t17.listen()
t31.listen()
task.spawn(function()
	task.wait(3)

	for i = 1, 20 do
		if not t2.alive then
			return
		end

		local n6 = 0

		for _, v in ipairs({
			{
				t36.biomePick,
				t27.list
			},
			{
				t36.rodPick,
				t20.rodList
			},
			{
				t36.baitPick,
				t20.baitList
			}
		}) do
			local v496 = v[2]()

			if #v496 > 0 then
				pcall(function()
					v[1]:Refresh(v496)
				end)
				n6 += 1
			end
		end

		if n6 ~= 3 then
			task.wait(3)

			continue
		end

		break
	end
end)