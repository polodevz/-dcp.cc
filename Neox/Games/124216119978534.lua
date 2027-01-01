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

local genv = getgenv()
local NeoxRideAPetState = genv.NeoxRideAPetState

if NeoxRideAPetState and type(NeoxRideAPetState.Unload) == "function" then
	NeoxRideAPetState.Unload()
end

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")
local Stats = game:GetService("Stats")
local RunService = game:GetService("RunService")

game:GetService("TweenService")

local Workspace = game:GetService("Workspace")
local GuiService = game:GetService("GuiService")

game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local RenderedEggs = Workspace:FindFirstChild("RenderedEggs")
local ActiveEggs
local EggPickup

pcall(function()
	ActiveEggs = (ReplicatedStorage:FindFirstChild("ServerData") or ReplicatedStorage):WaitForChild("ActiveEggs", 10)
end)
pcall(function()
	EggPickup = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Game"):WaitForChild("EggPickup")
end)

local lib = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
local t1 = {}
local u22 = false

local function v23(p1, p2)
	lib:Notify({
		Title = "NEOX HUB | Ride A Pet",
		Content = p1,
		Duration = p2 or 4,
		Image = "square-check-big"
	})
end

lib:AddTheme({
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

local v24 = lib:CreateWindow({
	Title = "NEOX HUB | Ride A Pet",
	Icon = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150",
	Author = "by hassanxzayn",
	Folder = "NEOX HUB",
	Size = UDim2.fromOffset(620, 430),
	Theme = "NEOX",
	KeySystem = false
})

v24:SetToggleKey(Enum.KeyCode.RightControl)
lib:SetNotificationLower(true)
lib:Notify({
	Title = "NEOX HUB | Ride A Pet",
	Content = "Loaded Successfully!",
	Duration = 5,
	Image = "square-check-big"
})

if not RenderedEggs then
	v23("Workspace.RenderedEggs was not found. Menu will still load.", 5)
end

local t3 = {
	Home = v24:Tab({
		Title = "Home",
		Icon = "house"
	}),
	Farm = v24:Tab({
		Title = "Farm",
		Icon = "egg"
	}),
	Ranch = v24:Tab({
		Title = "Ranch",
		Icon = "warehouse"
	}),
	Sell = v24:Tab({
		Title = "Sell",
		Icon = "coins"
	}),
	Shop = v24:Tab({
		Title = "Shop",
		Icon = "shopping-cart"
	}),
	Esp = v24:Tab({
		Title = "ESP",
		Icon = "eye"
	}),
	Teleport = v24:Tab({
		Title = "Teleport",
		Icon = "map-pin"
	}),
	Misc = v24:Tab({
		Title = "Misc",
		Icon = "sliders-horizontal"
	}),
	Webhook = v24:Tab({
		Title = "Webhook",
		Icon = "webhook"
	}),
	Settings = v24:Tab({
		Title = "Settings",
		Icon = "settings"
	})
}

t3.Home:Select()

local s1 = "Unknown"

pcall(function()
	if identifyexecutor then
		local v27, v28 = identifyexecutor()

		if type(v27) == "string" and v27 ~= "" then
			s1 = type(v28) == "string" and v28 ~= "" and v27 .. " " .. v28 or v27
		end
	end
end)

local v29

do
	local function v30(p3, p4)
		return string.format("<font color=\"%s\">%s</font>", p4, p3)
	end

	v29 = function(p5, p6, p7)
		return string.format("<b>%s</b> %s %s", p5, v30("-", "#5a6070"), v30(p6, p7))
	end
end

local v31 = tostring(game.JobId)
local v32 = #v31 > 18 and string.sub(v31, 1, 18) .. "..." or v31
local t4 = {
	ESPFillTransparency = 0.5,
	ESPOutlineTransparency = 0,
	ESPNameSize = 13,
	ESPDistanceSize = 11,
	GlobalESPColor = Color3.fromRGB(255, 40, 40),
	CustomESPColor = Color3.fromRGB(255, 0, 0),
	TPHeight = 3,
	MovementSpeed = 400,
	AutoFarmHoldTime = 2,
	PlayerTPHeight = 4,
	EggReturnApproachStop = 3,
	EggReturnSmallStep = 4,
	EggReturnApproachSpeed = 60,
	ClimbThreshold = 6,
	MaxStepPerTick = 50,
	EggsPerTrip = 1,
	FarmMethod = "Tween",
	UseArriveSeconds = true,
	ArriveSeconds = 1,
	EggTweenMult = 2,
	PlotTweenMult = 1,
	UseCustomTween = false,
	CustomTweenSpeed = 100,
	BaseTweenSpeed = 200
}
local t5 = {
	["Dragon Egg"] = {
		Rarity = "Ethereal",
		Luck = 0,
		SellPrice = 0
	},
	["Giant Egg"] = {
		Rarity = "Ethereal",
		Luck = 0,
		SellPrice = 0
	},
	["White Egg"] = {
		Rarity = "Common",
		Luck = 1,
		SellPrice = 5
	},
	["Brown Egg"] = {
		Rarity = "Common",
		Luck = 5,
		SellPrice = 5
	},
	["Cracked Egg"] = {
		Rarity = "Rare",
		Luck = 30,
		SellPrice = 5
	},
	["Easter Egg"] = {
		Rarity = "Rare",
		Luck = 50,
		SellPrice = 51
	},
	["Stone Egg"] = {
		Rarity = "Rare",
		Luck = 100,
		SellPrice = 5
	},
	["Leaf Egg"] = {
		Rarity = "Rare",
		Luck = 200,
		SellPrice = 5
	},
	["Mushroom Egg"] = {
		Rarity = "Epic",
		Luck = 500,
		SellPrice = 5
	},
	["Flower Egg"] = {
		Rarity = "Epic",
		Luck = 750,
		SellPrice = 5
	},
	["Slime Egg"] = {
		Rarity = "Epic",
		Luck = 1000,
		SellPrice = 5
	},
	["Ice Egg"] = {
		Rarity = "Epic",
		Luck = 3000,
		SellPrice = 5
	},
	["Glass Egg"] = {
		Rarity = "Legendary",
		Luck = 10000,
		SellPrice = 5
	},
	["Golden Egg"] = {
		Rarity = "Legendary",
		Luck = 30000,
		SellPrice = 5
	},
	["Diamond Egg"] = {
		Rarity = "Mythic",
		Luck = 90000,
		SellPrice = 5
	},
	["Crystal Egg"] = {
		Rarity = "Mythic",
		Luck = 150000,
		SellPrice = 5
	},
	["Skull Egg"] = {
		Rarity = "Mythic",
		Luck = 250000,
		SellPrice = 5
	},
	["Asteroid Egg"] = {
		Rarity = "Mythic",
		Luck = 500000,
		SellPrice = 5
	},
	["Dominus Egg"] = {
		Rarity = "Mythic",
		Luck = 700000,
		SellPrice = 5
	},
	["Flaming Egg"] = {
		Rarity = "Mythic",
		Luck = 1000000,
		SellPrice = 5
	},
	["Sinister Egg"] = {
		Rarity = "Mythic",
		Luck = 3000000,
		SellPrice = 5
	},
	["Soul Egg"] = {
		Rarity = "Mythic",
		Luck = 7000000,
		SellPrice = 5
	},
	["Aurora Egg"] = {
		Rarity = "Divine",
		Luck = 300000000,
		SellPrice = 3
	},
	["Galaxy Egg"] = {
		Rarity = "Divine",
		Luck = 1.5e9,
		SellPrice = 5
	},
	["Blackhole Egg"] = {
		Rarity = "Ethereal",
		Luck = 1e11,
		SellPrice = 5
	},
	["Solaris Egg"] = {
		Rarity = "Ethereal",
		Luck = 3e11,
		SellPrice = 5
	},
	["Cherub Egg"] = {
		Rarity = "Ethereal",
		Luck = 1e12,
		SellPrice = 700000
	}
}

pcall(function()
	local Eggs = require(ReplicatedStorage:WaitForChild("GameData"):WaitForChild("Eggs", 10))

	if typeof(Eggs) == "table" and next(Eggs) then
		t5 = Eggs
	end
end)

local t6 = {
	Common = Color3.fromRGB(200, 200, 200),
	Rare = Color3.fromRGB(85, 170, 255),
	Epic = Color3.fromRGB(170, 85, 255),
	Legendary = Color3.fromRGB(255, 170, 0),
	Mythic = Color3.fromRGB(255, 60, 60),
	Divine = Color3.fromRGB(255, 220, 90),
	Ethereal = Color3.fromRGB(255, 120, 220)
}
local v37, t7, t8, t9, t10

do
	local t11 = {
		Snail = {
			Rarity = "Common",
			Income = 3
		},
		Turtle = {
			Rarity = "Common",
			Income = 5
		},
		Sloth = {
			Rarity = "Common",
			Income = 7
		},
		Axolotl = {
			Rarity = "Common",
			Income = 9
		},
		Koala = {
			Rarity = "Common",
			Income = 5
		},
		Capybara = {
			Rarity = "Rare",
			Income = 20
		},
		Chicken = {
			Rarity = "Rare",
			Income = 25
		},
		Pig = {
			Rarity = "Rare",
			Income = 30
		},
		Elephant = {
			Rarity = "Rare",
			Income = 35
		},
		Panda = {
			Rarity = "Rare",
			Income = 50
		},
		Kangaroo = {
			Rarity = "Epic",
			Income = 120
		},
		Deer = {
			Rarity = "Epic",
			Income = 150
		},
		Spider = {
			Rarity = "Epic",
			Income = 160
		},
		Crocodile = {
			Rarity = "Epic",
			Income = 170
		},
		Gorilla = {
			Rarity = "Epic",
			Income = 200
		},
		Snake = {
			Rarity = "Epic",
			Income = 240
		},
		Horse = {
			Rarity = "Legendary",
			Income = 350
		},
		Wolf = {
			Rarity = "Legendary",
			Income = 375
		},
		Shark = {
			Rarity = "Legendary",
			Income = 400
		},
		Lion = {
			Rarity = "Legendary",
			Income = 510
		},
		Ostrich = {
			Rarity = "Legendary",
			Income = 750
		},
		Fox = {
			Rarity = "Mythic",
			Income = 1200
		},
		Giraffe = {
			Rarity = "Mythic",
			Income = 2200
		},
		Cheetah = {
			Rarity = "Mythic",
			Income = 3500
		},
		Unicorn = {
			Rarity = "Divine",
			Income = 30000
		},
		TRex = {
			Rarity = "Divine",
			Income = 50000
		},
		Phoenix = {
			Rarity = "Divine",
			Income = 100000
		},
		Cerberus = {
			Rarity = "Ethereal",
			Income = 15000000
		},
		Kitsune = {
			Rarity = "Ethereal",
			Income = 90000000
		},
		Dragon = {
			Rarity = "Ethereal",
			Income = 150000000
		}
	}

	pcall(function()
		local Pets = require(ReplicatedStorage:WaitForChild("GameData"):WaitForChild("Pets", 10))

		if typeof(Pets) == "table" then
			if next(Pets) then
				t11 = Pets
			end
		end
	end)
	v37 = function(p8)
		return t11[p8]
	end
	t7 = {
		Grass = {
			Rarity = "Rare",
			Cost = 10,
			XP = 500
		},
		Bone = {
			Rarity = "Epic",
			Cost = 1500,
			XP = 10000
		},
		Meat = {
			Rarity = "Legendary",
			Cost = 30000,
			XP = 100000
		},
		["Magic Apple"] = {
			Rarity = "Mythic",
			Cost = 700000,
			XP = 300000,
			NoFeedAll = true
		},
		Dragonfruit = {
			Rarity = "Ethereal",
			Cost = 30000000,
			XP = 1000000,
			NoFeedAll = true
		}
	}
	pcall(function()
		local Foods = require(ReplicatedStorage:WaitForChild("GameData"):WaitForChild("Foods", 10))

		if typeof(Foods) == "table" and next(Foods) then
			t7 = Foods
		end
	end)
	t8 = {
		["Advanced Radar"] = {
			MinLuck = 30,
			MaxLuck = 200,
			RangeIfLimited = 100
		},
		["Jewel Radar"] = {
			MinLuck = 201,
			MaxLuck = 3000,
			RangeIfLimited = 150
		},
		["Royal Radar"] = {
			MinLuck = 3001,
			MaxLuck = 30000,
			RangeIfLimited = 200
		},
		["Magic Radar"] = {
			MinLuck = 30001,
			MaxLuck = 8000000,
			RangeIfLimited = 250
		},
		["Angelic Radar"] = {
			MinLuck = 8000001,
			MaxLuck = 9999999999,
			RangeIfLimited = 300
		},
		["Eternal Radar"] = {
			MinLuck = 1e10,
			MaxLuck = math.huge,
			RangeIfLimited = 350
		}
	}
	pcall(function()
		local Radars = require(ReplicatedStorage:WaitForChild("GameData"):WaitForChild("Radars", 10))

		if typeof(Radars) == "table" and next(Radars) then
			t8 = Radars
		end
	end)
	t9 = {}

	for k in pairs(t11) do
		table.insert(t9, k)
	end

	table.sort(t9, function(p9, p10)
		return p9:lower() < p10:lower()
	end)
	t10 = {}

	local t12 = {
		Common = 1,
		Rare = 2,
		Epic = 3,
		Legendary = 4,
		Mythic = 5,
		Divine = 6,
		Ethereal = 7
	}
	local t13 = {}

	for _, v in pairs(t5) do
		if v.Rarity and not t13[v.Rarity] then
			t13[v.Rarity] = true
			table.insert(t10, v.Rarity)
		end
	end

	for _, v in pairs(t11) do
		if v.Rarity and not t13[v.Rarity] then
			t13[v.Rarity] = true
			table.insert(t10, v.Rarity)
		end
	end

	table.sort(t10, function(p11, p12)
		local v53 = t12[p11] or 99
		local v54 = t12[p12] or 99

		if v53 == v54 then
			return p11 < p12
		end

		return v53 < v54
	end)
end

local t14 = {}

for i, v in ipairs(t10) do
	t14[v] = i
end

local t15 = {}

for k in pairs(t5) do
	table.insert(t15, k)
end

table.sort(t15, function(p13, p14)
	return p13:lower() < p14:lower()
end)

local function v60(p15)
	if t5[p15] then
		return t5[p15]
	end

	local v61 = p15:lower()

	for k, v in pairs(t5) do
		if v61:find(k:lower(), 1, true) then
			return v
		end
	end

	return nil
end

local neoxRideAPetState = {
	Alive = true,
	Flags = {
		GlobalESP = false,
		AutoBestEgg = false,
		MoveTeleport = false,
		WalkSpeedEnabled = false,
		BypassPause = true,
		BypassEggReturn = false,
		NoclipToggle = false
	},
	Status = {
		GlobalESP = "Off",
		AutoBestEgg = "Off",
		Movement = "AutoFarm",
		FpsCap = "default",
		WalkSpeed = "Off",
		BypassPause = "Active",
		BypassEggReturn = "Off",
		Noclip = "Off"
	},
	Connections = {},
	Threads = {},
	Ready = false,
	WalkSpeed = {
		Enabled = false,
		Value = 16,
		Original = nil
	},
	AutoFarmRetry = {},
	NoclipActive = false,
	NoclipConn = nil,
	NoclipCharConn = nil
}
local u65 = false
local u66
local u67 = false
local thread
local t16 = {}
local t17 = {}
local Name
local s2 = "System ready"
local v73

local function v74(p16)
	if p16 == s2 then
		return
	end

	s2 = p16

	if v73 then
		pcall(function()
			v73:SetDesc(p16)
		end)
	end
end

local T = Enum.KeyCode.T
local s3 = "AutoFarm"
local u77 = false
local u78
local u79
local t18 = {}

genv.NeoxRideAPetState = neoxRideAPetState

local function v81()
	return LocalPlayer.Character
end

do
	local function v82(p17)
		local Character = p17 or LocalPlayer.Character

		if not Character then
			return
		end

		local Humanoid = Character:FindFirstChildOfClass("Humanoid")

		if not Humanoid then
			return
		end

		pcall(function()
			Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
		end)
		pcall(function()
			Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
		end)
		pcall(function()
			Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics, false)
		end)
	end

	v82(LocalPlayer.Character)
	table.insert(neoxRideAPetState.Connections, LocalPlayer.CharacterAdded:Connect(function(character)
		task.wait(0.1)
		v82(character)
	end))
end

local function v85()
	local v86 = v81()

	return v86 and v86:FindFirstChild("HumanoidRootPart")
end
local function v87()
	local Character = LocalPlayer.Character
	local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
	local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

	if HumanoidRootPart and Humanoid and Humanoid.Health > 0 then
		return Character, HumanoidRootPart, Humanoid
	end

	return nil
end
local function v91(p18)
	if not p18 or not p18.Parent then
		return nil
	end

	if p18:IsA("Model") then
		return p18:GetPivot()
	end

	if p18:IsA("BasePart") then
		return p18.CFrame
	end

	return nil
end
local function v92(p19)
	local v93 = v91(p19)
	local Position = v93 and v93.Position

	return Position or nil
end

local t19 = {
	EspOnly = false,
	EspColorPriority = true,
	FarmOnly = false,
	AllNames = {},
	SelectedNames = {},
	Colors = {
		Shocked = Color3.fromRGB(255, 240, 90),
		Volted = Color3.fromRGB(120, 200, 255),
		Rage = Color3.fromRGB(255, 70, 70),
		Void = Color3.fromRGB(150, 60, 255),
		Eternal = Color3.fromRGB(255, 255, 255),
		Gold = Color3.fromRGB(255, 215, 0),
		Rainbow = Color3.fromRGB(255, 120, 220)
	}
}

pcall(function()
	local Mutations = require(ReplicatedStorage:WaitForChild("GameData"):WaitForChild("Mutations", 10))

	if typeof(Mutations) == "table" then
		for k, Mutation in pairs(Mutations) do
			if typeof(Mutation) == "table" then
				table.insert(t19.AllNames, k)

				if typeof(Mutation.Gradient) == "ColorSequence" then
					local ok, result = pcall(function()
						return Mutation.Gradient.Keypoints[1].Value
					end)

					if ok and typeof(result) == "Color3" then
						t19.Colors[k] = result
					end
				end
			end
		end
	end
end)

if #t19.AllNames == 0 then
	for k in pairs(t19.Colors) do
		table.insert(t19.AllNames, k)
	end
end

table.sort(t19.AllNames)

do
	t19.Get = function(p20)
		if ActiveEggs then
			if p20 then
				local v102 = v92(p20)

				if not v102 then
					return nil, nil, nil
				end

				local v103
				local n1 = 6

				for _, child in ipairs(ActiveEggs:GetChildren()) do
					local attribute = child:GetAttribute("Position")

					if typeof(attribute) == "Vector3" then
						local Magnitude = (attribute - v102).Magnitude

						if Magnitude < n1 then
							n1 = Magnitude
							v103 = child
						end
					end
				end

				if v103 then
					return v103:GetAttribute("Mutation"), v103:GetAttribute("SpawnMutation"), (v103:GetAttribute("Weight"))
				end

				return nil, nil, nil
			end
		end

		return nil, nil, nil
	end
end

t19.Label = function(p21, p22)
	local v109 = p21 and p21 ~= ""

	v109 = v109 and p21 or "None"

	if p22 then
		if p22 ~= "" and p22 ~= p21 then
			v109 = v109 == "None" and p22 or v109 .. " + " .. p22
		end
	end

	return v109
end
t19.Color = function(p23)
	return p23 and t19.Colors[p23]
end
t19.HasAny = function(p24, p25)
	return p24 and p24 ~= "" or p25 and p25 ~= ""
end
t19.PassesFilter = function(p26, p27)
	if next(t19.SelectedNames) == nil then
		return true
	end

	return p26 and t19.SelectedNames[p26] == true or p27 and t19.SelectedNames[p27] == true or false
end
t19.SetSelectedFromOption = function(p28)
	for k in pairs(t19.SelectedNames) do
		t19.SelectedNames[k] = nil
	end

	if typeof(p28) == "table" then
		for k, v in pairs(p28) do
			if v == true then
				t19.SelectedNames[k] = true
			elseif typeof(k) == "number" and typeof(v) == "string" then
				t19.SelectedNames[v] = true
			end
		end
	end
end

local t20

t20 = {
	URL = "",
	SpawnEnabled = false,
	SpawnRarities = {},
	SpawnMutatedOnly = false,
	InventoryEnabled = false,
	InventoryRarities = {},
	Sent = {},
	GetRequestFn = function()
		return typeof(request) == "function" and request or typeof(http_request) == "function" and http_request or syn and typeof(syn.request) == "function" and syn.request or typeof(fluxus) == "table" and typeof(fluxus.request) == "function" and fluxus.request or nil
	end,
	Send = function(p29, p30, p31)
		if not t20.URL or t20.URL == "" then
			return false
		end

		local v114 = t20.GetRequestFn()

		if v114 then
			return (pcall(function()
				local v115 = v114
				local t21 = {
					Url = t20.URL,
					Method = "POST",
					Headers = {
						["Content-Type"] = "application/json"
					}
				}

				t21.Body = game:GetService("HttpService"):JSONEncode({
					embeds = { {
						title = p29,
						description = p30,
						color = tonumber(p31) or 8323327
					} }
				})
				v115(t21)
			end))
		end

		return false
	end,
	NotifySpawn = function(p32, p33, p34, p35)
		if not t20.SpawnEnabled or t20.URL == "" then
			return
		end

		if t20.SpawnMutatedOnly and not t19.HasAny(p34, p35) then
			return
		end

		if not (t20.SpawnMutatedOnly or t20.SpawnRarities[p33]) then
			return
		end

		local v117 = "Egg: " .. p32 .. "\nRarity: " .. p33

		if t19.HasAny(p34, p35) then
			v117 ..= "\nMutation: " .. t19.Label(p34, p35)
		end

		t20.Send("Egg Spawned", v117, "16766720")
	end,
	NotifyInventory = function(p36, p37, p38)
		if not t20.InventoryEnabled or t20.URL == "" then
			return
		end

		if not t20.InventoryRarities[p37] then
			return
		end

		t20.Send(p38 .. " Obtained", "Name: " .. p36 .. "\nRarity: " .. p37, "5763719")
	end
}

local function v118(p39)
	local v119 = v85()
	local v120 = v92(p39)

	if v119 and v120 then
		return (v119.Position - v120).Magnitude
	end

	return math.huge
end
local function v121()
	if not RenderedEggs then
		return
	end

	for _, child in ipairs(RenderedEggs:GetChildren()) do
		for _, descendant in ipairs(child:GetDescendants()) do
			if descendant:IsA("BasePart") and descendant.CanCollide then
				pcall(function()
					descendant.CanCollide = false
				end)
			end
		end
	end
end
local function v126()
	local _, _, v129 = v87()

	if v129 then
		if neoxRideAPetState.WalkSpeed.Original ~= nil then
			pcall(function()
				v129.WalkSpeed = neoxRideAPetState.WalkSpeed.Original
			end)
		end
	end
end
local function v130()
	if not neoxRideAPetState.Alive or not neoxRideAPetState.WalkSpeed.Enabled then
		return
	end

	local _, _, v133 = v87()

	if not v133 then
		return
	end

	if neoxRideAPetState.WalkSpeed.Original == nil then
		neoxRideAPetState.WalkSpeed.Original = v133.WalkSpeed
	end

	if v133.WalkSpeed ~= neoxRideAPetState.WalkSpeed.Value then
		v133.WalkSpeed = neoxRideAPetState.WalkSpeed.Value
	end
end

do
	local function v134(character)
		local Humanoid = character:WaitForChild("Humanoid", 20)

		if not Humanoid or not neoxRideAPetState.Alive then
			return
		end

		if neoxRideAPetState.WalkSpeed.Enabled then
			if neoxRideAPetState.WalkSpeed.Original == nil then
				neoxRideAPetState.WalkSpeed.Original = Humanoid.WalkSpeed
			end

			Humanoid.WalkSpeed = neoxRideAPetState.WalkSpeed.Value
		end

		local connection = Humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
			if not neoxRideAPetState.Alive or not neoxRideAPetState.WalkSpeed.Enabled then
				return
			end

			if Humanoid.WalkSpeed ~= neoxRideAPetState.WalkSpeed.Value then
				Humanoid.WalkSpeed = neoxRideAPetState.WalkSpeed.Value
			end
		end)

		table.insert(neoxRideAPetState.Connections, connection)
	end

	table.insert(neoxRideAPetState.Connections, LocalPlayer.CharacterAdded:Connect(v134))

	if LocalPlayer.Character then
		v134(LocalPlayer.Character)
	end
end

local function v137(p40)
	if not p40 then
		return
	end

	for _, descendant in ipairs(p40:GetDescendants()) do
		if descendant:IsA("BasePart") then
			descendant.CanCollide = false
		end
	end
end
local function v140(p41)
	local v141 = v81()

	if not v141 then
		return
	end

	if p41 then
		if neoxRideAPetState.NoclipActive then
			return
		end

		neoxRideAPetState.NoclipActive = true
		neoxRideAPetState.Status.Noclip = "On"
		v137(v141)
		v121()

		if neoxRideAPetState.NoclipCharConn then
			pcall(function()
				neoxRideAPetState.NoclipCharConn:Disconnect()
			end)
		end

		neoxRideAPetState.NoclipCharConn = LocalPlayer.CharacterAdded:Connect(function(character)
			task.wait(0.2)

			if neoxRideAPetState.NoclipActive then
				v137(character)
			end
		end)
		table.insert(neoxRideAPetState.Connections, neoxRideAPetState.NoclipCharConn)

		if neoxRideAPetState.NoclipConn then
			pcall(function()
				neoxRideAPetState.NoclipConn:Disconnect()
			end)
		end

		neoxRideAPetState.NoclipConn = RunService.Stepped:Connect(function()
			if not neoxRideAPetState.NoclipActive then
				return
			end

			local v142 = v81()

			if v142 then
				for _, descendant in ipairs(v142:GetDescendants()) do
					if descendant:IsA("BasePart") and descendant.CanCollide then
						descendant.CanCollide = false
					end
				end
			end
		end)
		table.insert(neoxRideAPetState.Connections, neoxRideAPetState.NoclipConn)
	else
		neoxRideAPetState.NoclipActive = false
		neoxRideAPetState.Status.Noclip = "Off"

		if neoxRideAPetState.NoclipCharConn then
			pcall(function()
				neoxRideAPetState.NoclipCharConn:Disconnect()
			end)
			neoxRideAPetState.NoclipCharConn = nil
		end

		if neoxRideAPetState.NoclipConn then
			pcall(function()
				neoxRideAPetState.NoclipConn:Disconnect()
			end)
			neoxRideAPetState.NoclipConn = nil
		end

		local v145 = v81()

		if v145 then
			for _, descendant in ipairs(v145:GetDescendants()) do
				if descendant:IsA("BasePart") then
					descendant.CanCollide = true
				end
			end
		end
	end
end

local v148, v149, n2, v151, v152

do
	local function v153(p42, p43)
		local ok, result = pcall(function()
			return p42[p43]
		end)

		if not ok then
			if type(gethiddenproperty) == "function" then
				ok, result = pcall(gethiddenproperty, p42, p43)
			end
		end

		return ok, result
	end
	local function v156(p44, p45, p46)
		local ok = pcall(function()
			p44[p45] = p46
		end)

		if not (ok or type(sethiddenproperty) ~= "function") then
			ok = pcall(sethiddenproperty, p44, p45, p46)
		end

		return ok
	end

	local u158 = false
	local BodyVelocity
	local BodyGyro

	v148 = function()
		u158 = false

		if BodyVelocity then
			pcall(function()
				BodyVelocity:Destroy()
			end)
			BodyVelocity = nil
		end

		if BodyGyro then
			pcall(function()
				BodyGyro:Destroy()
			end)
			BodyGyro = nil
		end
	end
	v149 = function()
		local v161 = v85()

		if not v161 then
			return false
		end

		v148()
		BodyVelocity = Instance.new("BodyVelocity")
		BodyVelocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)
		BodyVelocity.Velocity = Vector3.zero
		BodyVelocity.Parent = v161
		BodyGyro = Instance.new("BodyGyro")
		BodyGyro.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
		BodyGyro.D = 200
		BodyGyro.P = 10000
		BodyGyro.CFrame = v161.CFrame
		BodyGyro.Parent = v161
		u158 = true

		return true
	end
	n2 = 60
	table.insert(neoxRideAPetState.Connections, RunService.RenderStepped:Connect(function()
		if u22 or not u158 then
			return
		end

		if not v85() or not BodyVelocity or not BodyGyro then
			v148()

			return
		end

		local CurrentCamera = Workspace.CurrentCamera

		if not CurrentCamera then
			return
		end

		local CFrame_ = CurrentCamera.CFrame
		local vector3 = Vector3.zero

		if UserInputService:IsKeyDown(Enum.KeyCode.W) then
			vector3 += CFrame_.LookVector
		end

		if UserInputService:IsKeyDown(Enum.KeyCode.S) then
			vector3 -= CFrame_.LookVector
		end

		if UserInputService:IsKeyDown(Enum.KeyCode.A) then
			vector3 -= CFrame_.RightVector
		end

		if UserInputService:IsKeyDown(Enum.KeyCode.D) then
			vector3 += CFrame_.RightVector
		end

		if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
			vector3 += Vector3.new(0, 1, 0)
		end

		if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
			vector3 -= Vector3.new(0, 1, 0)
		end

		BodyVelocity.Velocity = vector3.Magnitude > 0 and vector3.Unit * n2 or Vector3.zero
		BodyGyro.CFrame = CFrame_
	end))

	local Y
	local Position
	local now

	table.insert(neoxRideAPetState.Connections, RunService.Heartbeat:Connect(function()
		if u22 or u158 then
			now = nil

			return
		end

		local v168 = v85()
		local Character = LocalPlayer.Character
		local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

		if not v168 or not Humanoid then
			now = nil

			return
		end

		if Humanoid.FloorMaterial ~= Enum.Material.Air then
			Y = v168.Position.Y
			Position = v168.Position
			now = nil

			return
		end

		if not Y then
			return
		end

		if not (Y - v168.Position.Y > 40) then
			now = nil
		elseif now then
			if os.clock() - now > 1.5 then
				local Anchored = v168.Anchored

				v168.Anchored = true
				v168.CFrame = CFrame.new(Position + Vector3.new(0, 5, 0))
				v168.AssemblyLinearVelocity = Vector3.zero
				v168.AssemblyAngularVelocity = Vector3.zero
				task.wait(0.05)
				v168.Anchored = Anchored
				now = nil
			end
		else
			now = os.clock()
		end
	end))
	table.insert(neoxRideAPetState.Connections, RunService.Heartbeat:Connect(function()
		if u22 or u158 then
			return
		end

		local v172 = v85()

		if not v172 then
			return
		end

		if math.abs(v172.CFrame.UpVector.Y) < 0.999 then
			local LookVector = v172.CFrame.LookVector
			local vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)
			local Unit

			if vector3.Magnitude > 0.01 then
				Unit = vector3.Unit
			else
				Unit = Vector3.new(0, 0, -1)
			end

			v172.CFrame = CFrame.lookAt(v172.Position, v172.Position + Unit, Vector3.new(0, 1, 0))
		end
	end))
	v151 = function()
		if neoxRideAPetState.PauseSweepThread then
			pcall(task.cancel, neoxRideAPetState.PauseSweepThread)
			neoxRideAPetState.PauseSweepThread = nil
		end

		if neoxRideAPetState.PauseConnection then
			neoxRideAPetState.PauseConnection:Disconnect()
			neoxRideAPetState.PauseConnection = nil
		end

		if neoxRideAPetState.PauseModeChanged and neoxRideAPetState.OriginalPauseMode ~= nil then
			v156(Workspace, "StreamingIntegrityMode", neoxRideAPetState.OriginalPauseMode)
		end

		if neoxRideAPetState.OriginalPauseNotice ~= nil then
			pcall(function()
				GuiService:SetGameplayPausedNotificationEnabled(neoxRideAPetState.OriginalPauseNotice)
			end)
		end

		neoxRideAPetState.PauseModeChanged = nil
		neoxRideAPetState.OriginalPauseMode = nil
		neoxRideAPetState.OriginalPauseNotice = nil
	end

	local function v176()
		if not neoxRideAPetState.Alive or not neoxRideAPetState.Flags.BypassPause then
			return
		end

		if LocalPlayer.GameplayPaused then
			neoxRideAPetState.Status.BypassPause = v156(LocalPlayer, "GameplayPaused", false) and "Active" or "Overlay hidden; loading map"
		end
	end

	v152 = function(p47)
		v151()

		if not p47 then
			neoxRideAPetState.Status.BypassPause = "Off"

			return
		end

		local streamingIntegrityMode, v178 = v153(Workspace, "StreamingIntegrityMode")

		if streamingIntegrityMode then
			neoxRideAPetState.OriginalPauseMode = v178
			neoxRideAPetState.PauseModeChanged = v156(Workspace, "StreamingIntegrityMode", Enum.StreamingIntegrityMode.Disabled)
		end

		local ok, originalPauseNotice = pcall(function()
			return GuiService:GetGameplayPausedNotificationEnabled()
		end)

		if ok then
			neoxRideAPetState.OriginalPauseNotice = originalPauseNotice
			pcall(function()
				GuiService:SetGameplayPausedNotificationEnabled(false)
			end)
		end

		neoxRideAPetState.Status.BypassPause = "Active"
		v176()
		neoxRideAPetState.PauseConnection = LocalPlayer:GetPropertyChangedSignal("GameplayPaused"):Connect(v176)
		neoxRideAPetState.PauseSweepThread = task.spawn(function()
			while neoxRideAPetState.Alive and neoxRideAPetState.Flags.BypassPause do
				pcall(v176)
				pcall(function()
					local CoreGui = game:GetService("CoreGui")

					for _, child in ipairs(CoreGui:GetChildren()) do
						if child:IsA("ScreenGui") then
							local v184 = false

							for _, descendant in ipairs(child:GetDescendants()) do
								if descendant:IsA("TextLabel") and descendant.Text then
									local v187 = descendant.Text:lower()

									if v187:find("gameplay has been paused", 1, true) or v187:find("please wait while the game content loads", 1, true) then
										v184 = true

										break
									end
								end
							end

							if v184 then
								pcall(function()
									child.Enabled = false
								end)
							end
						end
					end
				end)
				task.wait(0.25)
			end
		end)
	end
end

local v188

do
	local t22 = {
		"returned",
		"return",
		"your egg",
		"was returned",
		"egg return",
		"eggreturn"
	}

	local function v190(p48)
		if not p48 then
			return false
		end

		local v191 = p48:lower():gsub("%s", "")

		for _, v in ipairs(t22) do
			if string.find(v191, v:gsub("%s", ""), 1, true) then
				return true
			end
		end

		return false
	end
	local function v194(p49)
		if not p49 or not p49.Parent then
			return false
		end

		for _, descendant in ipairs(p49:GetDescendants()) do
			if descendant:IsA("TextLabel") or descendant:IsA("TextButton") then
				local Text = descendant.Text

				if not Text or Text == "" then
					continue
				end

				local v198 = Text:lower()

				if v198:find("egg was returned", 1, true) or v198:find("your egg", 1, true) then
					return true
				end
			end
		end

		return false
	end

	v188 = function()
		local u199 = false
		local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

		if PlayerGui then
			for _, child in ipairs(PlayerGui:GetChildren()) do
				if child:IsA("ScreenGui") and (v190(child.Name) or v194(child)) then
					pcall(function()
						child.Enabled = false
					end)
					pcall(function()
						child:Destroy()
					end)
					u199 = true
				end
			end
		end

		pcall(function()
			local CoreGui = game:GetService("CoreGui")

			for _, child in ipairs(CoreGui:GetChildren()) do
				if child:IsA("ScreenGui") and (v190(child.Name) or v194(child)) then
					pcall(function()
						child.Enabled = false
					end)
					pcall(function()
						child:Destroy()
					end)
					u199 = true
				end
			end
		end)

		return u199
	end

	local PlayerGui = LocalPlayer:WaitForChild("PlayerGui", 5)

	if PlayerGui then
		local connection = PlayerGui.ChildAdded:Connect(function(child)
			if not neoxRideAPetState.Flags.BypassEggReturn then
				return
			end

			if not (child:IsA("ScreenGui") or child:IsA("GuiObject")) then
				return
			end

			if v190(child.Name) then
				task.defer(function()
					local function v208()
						child.Enabled = false
					end

					pcall(v208)
					pcall(function()
						child:Destroy()
					end)
				end)
			elseif child:IsA("ScreenGui") then
				task.defer(function()
					if child and child.Parent then
						if v194(child) then
							pcall(function()
								child.Enabled = false
							end)
							pcall(function()
								child:Destroy()
							end)
						end
					end
				end)
			end
		end)

		table.insert(neoxRideAPetState.Connections, connection)
	end
end

local v209, t23, v211

do
	local function v212(p50)
		local v213 = t18[p50]

		if not v213 then
			return
		end

		if v213.NameBillboard and v213.NameBillboard.Parent then
			return
		end

		local BillboardGui = Instance.new("BillboardGui")

		BillboardGui.Name = "EggESP_Info"
		BillboardGui.Size = UDim2.new(0, 220, 0, 72)
		BillboardGui.StudsOffset = Vector3.new(0, 3.5, 0)
		BillboardGui.AlwaysOnTop = true
		BillboardGui.MaxDistance = 2000
		BillboardGui.Enabled = false
		BillboardGui.Parent = p50

		local TextLabel = Instance.new("TextLabel")

		TextLabel.Name = "EggName"
		TextLabel.Size = UDim2.new(1, 0, 0, 24)
		TextLabel.BackgroundTransparency = 1
		TextLabel.Text = p50.Name
		TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel.Font = Enum.Font.SourceSansBold
		TextLabel.TextStrokeTransparency = 0
		TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel.TextSize = t4.ESPNameSize
		TextLabel.TextXAlignment = Enum.TextXAlignment.Center
		TextLabel.TextYAlignment = Enum.TextYAlignment.Center
		TextLabel.TextScaled = false
		TextLabel.Parent = BillboardGui

		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.Name = "Luck"
		TextLabel2.Size = UDim2.new(1, 0, 0, 12)
		TextLabel2.Position = UDim2.new(0, 0, 0, 24)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Text = ""
		TextLabel2.TextColor3 = Color3.fromRGB(255, 220, 90)
		TextLabel2.Font = Enum.Font.SourceSans
		TextLabel2.TextStrokeTransparency = 0
		TextLabel2.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel2.TextSize = 11
		TextLabel2.TextXAlignment = Enum.TextXAlignment.Center
		TextLabel2.Parent = BillboardGui

		local TextLabel3 = Instance.new("TextLabel")

		TextLabel3.Name = "Weight"
		TextLabel3.Size = UDim2.new(1, 0, 0, 12)
		TextLabel3.Position = UDim2.new(0, 0, 0, 36)
		TextLabel3.BackgroundTransparency = 1
		TextLabel3.Text = ""
		TextLabel3.TextColor3 = Color3.fromRGB(160, 220, 255)
		TextLabel3.Font = Enum.Font.SourceSans
		TextLabel3.TextStrokeTransparency = 0
		TextLabel3.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel3.TextSize = 11
		TextLabel3.TextXAlignment = Enum.TextXAlignment.Center
		TextLabel3.Parent = BillboardGui

		local TextLabel4 = Instance.new("TextLabel")

		TextLabel4.Name = "MutationLabel"
		TextLabel4.Size = UDim2.new(1, 0, 0, 12)
		TextLabel4.Position = UDim2.new(0, 0, 0, 48)
		TextLabel4.BackgroundTransparency = 1
		TextLabel4.Text = ""
		TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel4.Font = Enum.Font.SourceSansBold
		TextLabel4.TextStrokeTransparency = 0
		TextLabel4.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel4.TextSize = 11
		TextLabel4.TextXAlignment = Enum.TextXAlignment.Center
		TextLabel4.Parent = BillboardGui

		local TextLabel5 = Instance.new("TextLabel")

		TextLabel5.Name = "Distance"
		TextLabel5.Size = UDim2.new(1, 0, 0, 12)
		TextLabel5.Position = UDim2.new(0, 0, 0, 60)
		TextLabel5.BackgroundTransparency = 1
		TextLabel5.Text = "0 studs"
		TextLabel5.TextColor3 = Color3.fromRGB(200, 200, 200)
		TextLabel5.Font = Enum.Font.SourceSans
		TextLabel5.TextStrokeTransparency = 0
		TextLabel5.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel5.TextSize = t4.ESPDistanceSize
		TextLabel5.TextXAlignment = Enum.TextXAlignment.Center
		TextLabel5.Parent = BillboardGui
		v213.NameBillboard = BillboardGui
	end
	local function v220(p51)
		if not p51 or p51 <= 0 then
			return nil
		end

		local t24 = {
			"",
			"K",
			"M",
			"B",
			"T",
			"Qa",
			"Qi",
			"Sx"
		}
		local n3 = 1
		local v223 = p51

		while v223 >= 1000 do
			if not (n3 < #t24) then
				break
			end

			v223 /= 1000
			n3 += 1
		end

		if n3 == 1 then
			return string.format("%d", v223)
		end

		return string.format("%.2f%s", v223, t24[n3])
	end

	v209 = function(p52, p53)
		local v224 = t18[p52]

		if not v224 or not v224.NameBillboard then
			return
		end

		local NameBillboard = v224.NameBillboard

		if not NameBillboard.Parent then
			return
		end

		local EggName = NameBillboard:FindFirstChild("EggName")
		local Luck = NameBillboard:FindFirstChild("Luck")
		local Weight = NameBillboard:FindFirstChild("Weight")
		local MutationLabel = NameBillboard:FindFirstChild("MutationLabel")
		local Distance = NameBillboard:FindFirstChild("Distance")
		local v231 = v60(p52.Name)
		local v232, v233, v234 = t19.Get(p52)

		if EggName then
			if v231 then
				EggName.Text = string.format("%s [%s]", p52.Name, v231.Rarity)
			else
				EggName.Text = p52.Name
			end

			if p53 then
				EggName.TextColor3 = p53
			end
		end

		if Luck then
			local luck = v231 and v220(v231.Luck)

			Luck.Text = luck and "Luck: " .. luck or ""
		end

		if Weight then
			Weight.Text = v234 and string.format("Weight: %.1f", v234) or ""
		end

		if MutationLabel then
			if t19.HasAny(v232, v233) then
				MutationLabel.Text = t19.Label(v232, v233)
				MutationLabel.TextColor3 = t19.Color(v232) or Color3.fromRGB(255, 255, 255)
			else
				MutationLabel.Text = ""
			end
		end

		if Distance then
			local v236 = v118(p52)

			if v236 == math.huge then
				Distance.Text = "?"
			else
				Distance.Text = string.format("%d studs", math.floor(v236 + 0.5))
			end
		end
	end
	t23 = {}

	local function v237(p54)
		if next(t23) == nil then
			return true
		end

		return t23[p54] == true
	end

	v211 = function(p55)
		if not p55 then
			return
		end

		if not p55:IsA("Model") then
			if not p55:IsA("BasePart") then
				return
			end
		end

		if not t18[p55] then
			t18[p55] = {
				Highlight = nil,
				NameBillboard = nil,
				CustomColor = t4.CustomESPColor,
				CustomActive = false
			}
		end

		local v238 = t18[p55]
		local v239 = false
		local GlobalESPColor = t4.GlobalESPColor
		local Highlight

		if v238.CustomActive then
			v239 = true
			GlobalESPColor = v238.CustomColor or t4.CustomESPColor

			if v239 then
				if not v238.Highlight or not v238.Highlight.Parent then
					Highlight = Instance.new("Highlight")
					Highlight.Name = "EggESP_Highlight"
					Highlight.Adornee = p55
					Highlight.FillTransparency = t4.ESPFillTransparency
					Highlight.OutlineTransparency = t4.ESPOutlineTransparency
					Highlight.Parent = p55
					v238.Highlight = Highlight
				end

				v238.Highlight.FillColor = GlobalESPColor
				v238.Highlight.OutlineColor = GlobalESPColor
				v238.Highlight.Enabled = true
				v212(p55)

				if v238.NameBillboard then
					v238.NameBillboard.Enabled = true
				end

				v209(p55, GlobalESPColor)
			elseif v238.Highlight then
				v238.Highlight.Enabled = false

				if v238.NameBillboard then
					v238.NameBillboard.Enabled = false
				end
			elseif v238.NameBillboard then
				v238.NameBillboard.Enabled = false
			end
		elseif u65 and v237(p55.Name) then
			if (t14[(v60(p55.Name) or {}).Rarity] or 0) >= 0 then
				local v242
				local v243

				if t19.EspOnly or t19.EspColorPriority or next(t19.SelectedNames) ~= nil then
					local v244, v245 = t19.Get(p55)

					if (not t19.EspOnly or t19.HasAny(v244, v245)) and t19.PassesFilter(v244, v245) then
						v239 = true

						if t19.EspColorPriority and t19.HasAny(v244, v245) and t19.Color(v244) then
							GlobalESPColor = t19.Color(v244)
						else
							GlobalESPColor = t4.GlobalESPColor
						end
					end

					if v239 then
						if not v238.Highlight or not v238.Highlight.Parent then
							Highlight = Instance.new("Highlight")
							Highlight.Name = "EggESP_Highlight"
							Highlight.Adornee = p55
							Highlight.FillTransparency = t4.ESPFillTransparency
							Highlight.OutlineTransparency = t4.ESPOutlineTransparency
							Highlight.Parent = p55
							v238.Highlight = Highlight
						end

						v238.Highlight.FillColor = GlobalESPColor
						v238.Highlight.OutlineColor = GlobalESPColor
						v238.Highlight.Enabled = true
						v212(p55)

						if v238.NameBillboard then
							v238.NameBillboard.Enabled = true
						end

						v209(p55, GlobalESPColor)
					elseif v238.Highlight then
						v238.Highlight.Enabled = false

						if v238.NameBillboard then
							v238.NameBillboard.Enabled = false
						end
					elseif v238.NameBillboard then
						v238.NameBillboard.Enabled = false
					end
				elseif t19.EspOnly and not t19.HasAny(v242, v243) then
					if v239 then
						if not v238.Highlight or not v238.Highlight.Parent then
							Highlight = Instance.new("Highlight")
							Highlight.Name = "EggESP_Highlight"
							Highlight.Adornee = p55
							Highlight.FillTransparency = t4.ESPFillTransparency
							Highlight.OutlineTransparency = t4.ESPOutlineTransparency
							Highlight.Parent = p55
							v238.Highlight = Highlight
						end

						v238.Highlight.FillColor = GlobalESPColor
						v238.Highlight.OutlineColor = GlobalESPColor
						v238.Highlight.Enabled = true
						v212(p55)

						if v238.NameBillboard then
							v238.NameBillboard.Enabled = true
						end

						v209(p55, GlobalESPColor)
					elseif v238.Highlight then
						v238.Highlight.Enabled = false

						if v238.NameBillboard then
							v238.NameBillboard.Enabled = false
						end
					elseif v238.NameBillboard then
						v238.NameBillboard.Enabled = false
					end
				elseif t19.PassesFilter(v242, v243) then
					v239 = true

					if t19.EspColorPriority and t19.HasAny(v242, v243) and t19.Color(v242) then
						GlobalESPColor = t19.Color(v242)

						if v239 then
							if not v238.Highlight or not v238.Highlight.Parent then
								Highlight = Instance.new("Highlight")
								Highlight.Name = "EggESP_Highlight"
								Highlight.Adornee = p55
								Highlight.FillTransparency = t4.ESPFillTransparency
								Highlight.OutlineTransparency = t4.ESPOutlineTransparency
								Highlight.Parent = p55
								v238.Highlight = Highlight
							end

							v238.Highlight.FillColor = GlobalESPColor
							v238.Highlight.OutlineColor = GlobalESPColor
							v238.Highlight.Enabled = true
							v212(p55)

							if v238.NameBillboard then
								v238.NameBillboard.Enabled = true
							end

							v209(p55, GlobalESPColor)
						elseif v238.Highlight then
							v238.Highlight.Enabled = false

							if v238.NameBillboard then
								v238.NameBillboard.Enabled = false
							end
						elseif v238.NameBillboard then
							v238.NameBillboard.Enabled = false
						end
					else
						GlobalESPColor = t4.GlobalESPColor

						if v239 then
							if not v238.Highlight or not v238.Highlight.Parent then
								Highlight = Instance.new("Highlight")
								Highlight.Name = "EggESP_Highlight"
								Highlight.Adornee = p55
								Highlight.FillTransparency = t4.ESPFillTransparency
								Highlight.OutlineTransparency = t4.ESPOutlineTransparency
								Highlight.Parent = p55
								v238.Highlight = Highlight
							end

							v238.Highlight.FillColor = GlobalESPColor
							v238.Highlight.OutlineColor = GlobalESPColor
							v238.Highlight.Enabled = true
							v212(p55)

							if v238.NameBillboard then
								v238.NameBillboard.Enabled = true
							end

							v209(p55, GlobalESPColor)
						elseif v238.Highlight then
							v238.Highlight.Enabled = false

							if v238.NameBillboard then
								v238.NameBillboard.Enabled = false
							end
						elseif v238.NameBillboard then
							v238.NameBillboard.Enabled = false
						end
					end
				elseif v239 then
					if not v238.Highlight or not v238.Highlight.Parent then
						Highlight = Instance.new("Highlight")
						Highlight.Name = "EggESP_Highlight"
						Highlight.Adornee = p55
						Highlight.FillTransparency = t4.ESPFillTransparency
						Highlight.OutlineTransparency = t4.ESPOutlineTransparency
						Highlight.Parent = p55
						v238.Highlight = Highlight
					end

					v238.Highlight.FillColor = GlobalESPColor
					v238.Highlight.OutlineColor = GlobalESPColor
					v238.Highlight.Enabled = true
					v212(p55)

					if v238.NameBillboard then
						v238.NameBillboard.Enabled = true
					end

					v209(p55, GlobalESPColor)
				elseif v238.Highlight then
					v238.Highlight.Enabled = false

					if v238.NameBillboard then
						v238.NameBillboard.Enabled = false
					end
				elseif v238.NameBillboard then
					v238.NameBillboard.Enabled = false
				end
			elseif v239 then
				if not v238.Highlight or not v238.Highlight.Parent then
					Highlight = Instance.new("Highlight")
					Highlight.Name = "EggESP_Highlight"
					Highlight.Adornee = p55
					Highlight.FillTransparency = t4.ESPFillTransparency
					Highlight.OutlineTransparency = t4.ESPOutlineTransparency
					Highlight.Parent = p55
					v238.Highlight = Highlight
				end

				v238.Highlight.FillColor = GlobalESPColor
				v238.Highlight.OutlineColor = GlobalESPColor
				v238.Highlight.Enabled = true
				v212(p55)

				if v238.NameBillboard then
					v238.NameBillboard.Enabled = true
				end

				v209(p55, GlobalESPColor)
			elseif v238.Highlight then
				v238.Highlight.Enabled = false

				if v238.NameBillboard then
					v238.NameBillboard.Enabled = false
				end
			elseif v238.NameBillboard then
				v238.NameBillboard.Enabled = false
			end
		elseif v239 then
			if not v238.Highlight or not v238.Highlight.Parent then
				Highlight = Instance.new("Highlight")
				Highlight.Name = "EggESP_Highlight"
				Highlight.Adornee = p55
				Highlight.FillTransparency = t4.ESPFillTransparency
				Highlight.OutlineTransparency = t4.ESPOutlineTransparency
				Highlight.Parent = p55
				v238.Highlight = Highlight
			end

			v238.Highlight.FillColor = GlobalESPColor
			v238.Highlight.OutlineColor = GlobalESPColor
			v238.Highlight.Enabled = true
			v212(p55)

			if v238.NameBillboard then
				v238.NameBillboard.Enabled = true
			end

			v209(p55, GlobalESPColor)
		elseif v238.Highlight then
			v238.Highlight.Enabled = false

			if v238.NameBillboard then
				v238.NameBillboard.Enabled = false
			end
		elseif v238.NameBillboard then
			v238.NameBillboard.Enabled = false
		end
	end
end

local function v246()
	if not RenderedEggs then
		return
	end

	for _, child in ipairs(RenderedEggs:GetChildren()) do
		v211(child)
	end
end
local function v249(p56)
	u65 = p56
	v246()
end
local function v250(p57)
	local v251 = t18[p57]

	if not v251 then
		return
	end

	if v251.Highlight then
		v251.Highlight:Destroy()
	end

	if v251.NameBillboard then
		v251.NameBillboard:Destroy()
	end

	t18[p57] = nil
end

local v252

do
	local function v253(p58, p59, p60)
		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude

		local Character = LocalPlayer.Character

		if Character then
			raycastParams.FilterDescendantsInstances = { Character }
		end

		local vector3 = Vector3.new(p58, p60 + 12, p59)
		local ok, result = pcall(function()
			return Workspace:Raycast(vector3, Vector3.new(0, -30, 0), raycastParams)
		end)

		if not ok or not result or not (math.abs(result.Position.Y - p60) <= 15) then
			return p60
		end

		return result.Position.Y
	end
	local function v259(p61)
		local v260 = v85()

		if not v260 then
			return false
		end

		local v261 = v91(p61)

		if not v261 then
			return false
		end

		local v262 = CFrame.new(v261.Position.X, v253(v261.Position.X, v261.Position.Z, v261.Position.Y), v261.Position.Z) * (v261 - v261.Position)
		local Anchored = v260.Anchored

		v260.Anchored = true
		v260.CanCollide = false
		v260.CFrame = v262 * CFrame.new(0, t4.TPHeight, 0)
		v260.AssemblyLinearVelocity = Vector3.zero
		v260.AssemblyAngularVelocity = Vector3.zero
		task.wait(0.03)
		v260.Anchored = Anchored

		if not neoxRideAPetState.NoclipActive then
			task.defer(function()
				if v260 and v260.Parent then
					v260.CanCollide = true
				end
			end)
		end

		return true
	end
	local function v264(p62, p63)
		if not p62 or not p62.Parent then
			return false
		end

		local v265 = v85()

		if not v265 then
			return false
		end

		local v266 = v91(p62)

		if not v266 then
			return false
		end

		local EggReturnApproachStop = p63 or t4.EggReturnApproachStop
		local Position = v266.Position
		local Magnitude = (v265.Position - Position).Magnitude

		if Magnitude <= EggReturnApproachStop then
			return true
		end

		local _, _, v272 = v87()

		if not v272 then
			return false
		end

		local WalkSpeed = v272.WalkSpeed

		v272.WalkSpeed = math.max(WalkSpeed, t4.EggReturnApproachSpeed)

		local now = os.clock()
		local v275 = math.max(2, Magnitude / t4.EggReturnApproachSpeed + 3)

		while os.clock() - now < v275 do
			if p62.Parent then
				if v265.Parent then
					local v276 = Position - v265.Position
					local Magnitude2 = v276.Magnitude

					if not (Magnitude2 <= EggReturnApproachStop) then
						v265.CFrame += v276.Unit * math.min(Magnitude2, t4.EggReturnApproachSpeed * RunService.Heartbeat:Wait())

						continue
					end
				end
			else
				break
			end

			break
		end

		v272.WalkSpeed = WalkSpeed

		return true
	end

	v252 = function(p64)
		if s3 == "Teleport" then
			if neoxRideAPetState.Flags.BypassEggReturn then
				local v278 = v85()
				local v279 = v92(p64)

				if v278 and v279 then
					local v280 = v278.Position - v279

					if v280.Magnitude > 0.01 then
						local vector3 = Vector3.new(v280.X, 0, v280.Z)

						if vector3.Magnitude < 0.01 then
							vector3 = Vector3.new(1, 0, 0)
						end

						local Unit = vector3.Unit
						local vector32 = Vector3.new(v279.X + Unit.X * 12, v279.Y, v279.Z + Unit.Z * 12)
						local Anchored = v278.Anchored

						v278.Anchored = true
						v278.CanCollide = false
						v278.CFrame = CFrame.new(vector32 + Vector3.new(0, t4.TPHeight, 0))
						v278.AssemblyLinearVelocity = Vector3.zero
						v278.AssemblyAngularVelocity = Vector3.zero
						task.wait(0.03)
						v278.Anchored = Anchored
					end
				end

				v264(p64, t4.EggReturnApproachStop)

				return true
			end

			return v259(p64)
		end

		if u77 then
			return false
		end

		local v285 = v81()
		local v286 = v85()
		local Humanoid = v285 and v285:FindFirstChildOfClass("Humanoid")
		local v288 = v91(p64)

		if not v286 or not Humanoid or not v288 then
			return false
		end

		local v289 = CFrame.new(v288.Position.X, v253(v288.Position.X, v288.Position.Z, v288.Position.Y), v288.Position.Z) * (v288 - v288.Position)
		local v290 = v289.Position + Vector3.new(0, t4.TPHeight, 0)
		local Magnitude = (v286.Position - v290).Magnitude

		if Magnitude <= 2 then
			v286.CanCollide = false
			v286.CFrame = v289 * CFrame.new(0, t4.TPHeight, 0)

			if not neoxRideAPetState.NoclipActive then
				task.defer(function()
					if v286 and v286.Parent then
						v286.CanCollide = true
					end
				end)
			end

			return true
		end

		if t4.ClimbThreshold < v290.Y - v286.Position.Y then
			v286.CanCollide = false
			v286.CFrame = CFrame.new(Vector3.new(v286.Position.X, v290.Y + 2, v286.Position.Z))
			v286.AssemblyLinearVelocity = Vector3.zero
			RunService.Heartbeat:Wait()
			v286.AssemblyAngularVelocity = Vector3.zero
			RunService.Heartbeat:Wait()
			Magnitude = (v286.Position - v290).Magnitude

			if Magnitude <= 2 then
				v286.CFrame = v289 * CFrame.new(0, t4.TPHeight, 0)

				if not neoxRideAPetState.NoclipActive then
					task.defer(function()
						if v286 and v286.Parent then
							v286.CanCollide = true
						end
					end)
				end

				return true
			end
		end

		u77 = true
		u78 = Humanoid

		local AutoRotate = Humanoid.AutoRotate
		local v293 = false
		local now = os.clock()
		local MoveSpeed = neoxRideAPetState.MoveSpeed or t4.MovementSpeed
		local v296 = math.max(26, Magnitude / MoveSpeed + 5)

		v140(true)
		Humanoid.AutoRotate = false

		while u77 and os.clock() - now <= v296 and p64 and p64.Parent and v85() == v286 do
			local v297 = v290 - v286.Position
			local Magnitude2 = v297.Magnitude

			if Magnitude2 <= 2 then
				local Anchored = v286.Anchored

				v286.Anchored = true
				v286.CanCollide = false
				v286.CFrame = v289 * CFrame.new(0, t4.TPHeight, 0)
				v286.AssemblyLinearVelocity = Vector3.zero
				v286.AssemblyAngularVelocity = Vector3.zero
				task.wait(0.03)
				v286.Anchored = Anchored
				v293 = true

				break
			end

			local v300 = math.min(Magnitude2, MoveSpeed * RunService.Heartbeat:Wait())

			if neoxRideAPetState.Flags.BypassEggReturn and Magnitude2 < 12 then
				v300 = math.min(v300, t4.EggReturnSmallStep)
			end

			if t4.MaxStepPerTick < v300 then
				local v301 = math.ceil(v300 / t4.MaxStepPerTick)
				local v302 = v297.Unit * (v300 / v301)

				for i = 1, v301 do
					if not v286.Parent then
						break
					end

					v286.CFrame += v302
					RunService.Heartbeat:Wait()
				end
			else
				v286.CFrame += v297.Unit * v300
			end
		end

		u77 = false

		if Humanoid.Parent then
			Humanoid.AutoRotate = AutoRotate
		end

		u78 = nil

		if not neoxRideAPetState.Flags.NoclipToggle then
			v140(false)
		end

		return v293
	end
end

local function v304()
	u77 = false

	if u78 and u78.Parent then
		u78.AutoRotate = true
	end

	u78 = nil

	if not neoxRideAPetState.Flags.NoclipToggle then
		v140(false)
	end
end
local function v305(p65)
	if p65 ~= "AutoFarm" and p65 ~= "Teleport" then
		return
	end

	v304()
	s3 = p65
	neoxRideAPetState.Status.Movement = p65
	v74(p65 == "AutoFarm" and "AutoFarm mode: walk + noclip" or "Teleport mode: instant TP")
end
local function v306()
	local Plots = Workspace:FindFirstChild("Plots")

	if not Plots then
		return false
	end

	for _, child in ipairs(Plots:GetChildren()) do
		local Data = child:FindFirstChild("Data")
		local Owner = Data and Data:FindFirstChild("Owner")

		if Owner then
			local v312

			if Owner:IsA("StringValue") then
				v312 = Owner.Value == LocalPlayer.Name
			elseif Owner:IsA("ObjectValue") then
				v312 = Owner.Value == LocalPlayer
			else
				v312 = tostring(Owner.Value) == LocalPlayer.Name
			end

			if v312 then
				return v252(child:FindFirstChild("Baseplate") or child)
			end
		end
	end

	return false
end
local function v313()
	local v314 = s3

	s3 = "AutoFarm"

	local ok, result = pcall(v306)

	s3 = v314

	return ok and result
end

local Nests
local Upgrades
local Hatch
local EggPlaced
local ClaimIndexReward, BuyWithCash, v323, v324, v325, v326

do
	local Mounting
	local FeedPet
	local FavoritePet

	ClaimIndexReward = nil
	BuyWithCash = nil
	pcall(function()
		Nests = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Game"):WaitForChild("Plot"):WaitForChild("Nests")
	end)
	pcall(function()
		Upgrades = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Game"):WaitForChild("Plot"):WaitForChild("Upgrades")
	end)
	pcall(function()
		Hatch = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Game"):WaitForChild("Hatch")
	end)
	pcall(function()
		EggPlaced = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Game"):WaitForChild("EggPlaced")
	end)
	pcall(function()
		Mounting = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Game"):WaitForChild("Mounting")
	end)
	pcall(function()
		FeedPet = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Game"):WaitForChild("FeedPet")
	end)
	pcall(function()
		FavoritePet = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Game"):WaitForChild("FavoritePet")
	end)
	pcall(function()
		ClaimIndexReward = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Game"):WaitForChild("ClaimIndexReward")
	end)
	pcall(function()
		BuyWithCash = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Game"):WaitForChild("BuyWithCash")
	end)

	local function v330()
		local v331
		local n4 = -1
		local t25 = {
			LocalPlayer:FindFirstChildOfClass("Backpack"),
			LocalPlayer.Character
		}

		for _, v in ipairs(t25) do
			if v then
				for _, child in ipairs(v:GetChildren()) do
					if child:IsA("Tool") and child:HasTag("Pet") then
						local attribute = child:GetAttribute("PetName")
						local attribute2 = child:GetAttribute("Weight") or 10
						local v340 = ((v37(attribute) or {}).Income or 0) * attribute2 / 10

						if n4 < v340 then
							n4 = v340
							v331 = child
						end
					end
				end
			end
		end

		return v331
	end

	v323 = function()
		if not Mounting then
			return false
		end

		if LocalPlayer:GetAttribute("IsPassenger") == true then
			return false
		end

		if LocalPlayer:GetAttribute("IsRiding") == true then
			return true
		end

		local v341 = v330()

		if not v341 then
			return false
		end

		for i = 1, 3 do
			local Character = LocalPlayer.Character
			local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

			if not Humanoid or Humanoid.Health <= 0 then
				return false
			end

			if LocalPlayer:GetAttribute("IsRiding") == true then
				return true
			end

			if v341.Parent ~= Character then
				pcall(function()
					Humanoid:EquipTool(v341)
				end)
				task.wait(0.3)
			end

			if v341.Parent == Character then
				pcall(function()
					Mounting:FireServer()
				end)

				local v345 = os.clock() + 1.5
				local exitTo

				while true do
					if not (os.clock() < v345) then
						exitTo = 1

						break
					end

					if LocalPlayer:GetAttribute("IsRiding") ~= true then
						task.wait(0.1)

						continue
					end

					break
				end

				if exitTo ~= 1 then
					return true
				end
			end

			v341 = v330() or v341
		end

		return LocalPlayer:GetAttribute("IsRiding") == true
	end
	v324 = function(p66)
		local t26 = {}
		local Backpack = LocalPlayer:FindFirstChildOfClass("Backpack")

		if Backpack then
			for _, child in ipairs(Backpack:GetChildren()) do
				if child:IsA("Tool") then
					if child:HasTag(p66) then
						table.insert(t26, child)
					end
				end
			end
		end

		return t26
	end

	local function v351(p67)
		if not p67 or not p67.Parent then
			return 0
		end

		local Data = p67:FindFirstChild("Data")
		local Amount = Data and Data:FindFirstChild("Amount")

		if Amount and Amount:IsA("ValueBase") then
			return math.max(0, math.floor(tonumber(Amount.Value) or 0))
		end

		return 1
	end
	local function v354()
		local Character = LocalPlayer.Character
		local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
		local PetMountJoint = HumanoidRootPart and HumanoidRootPart:FindFirstChild("PetMountJoint")
		local Parent = PetMountJoint and PetMountJoint.Part1 and PetMountJoint.Part1.Parent

		return Parent and Parent:GetAttribute("PetKey") or nil
	end

	v325 = function()
		if not FeedPet then
			return false
		end

		local v359 = v354()

		if not v359 then
			return false
		end

		local Character = LocalPlayer.Character
		local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
		local v362 = v324("Food")[1]

		if Humanoid then
			if v362 then
				local Name2 = v362.Name

				if v351(v362) <= 0 then
					return false
				end

				pcall(function()
					Humanoid:EquipTool(v362)
				end)
				task.wait(0.2)

				local ok = pcall(function()
					FeedPet:FireServer(v359, Name2, true)
				end)

				if ok then
					task.wait(0.5)
				end

				return ok
			end
		end

		return false
	end
	v326 = function(p68)
		if not FavoritePet then
			return 0
		end

		local Backpack = LocalPlayer:FindFirstChildOfClass("Backpack")

		if not Backpack then
			return 0
		end

		local v366 = t14[p68] or 1
		local n5 = 0

		for _, child in ipairs(Backpack:GetChildren()) do
			if child:IsA("Tool") then
				if child:HasTag("Pet") and child:GetAttribute("Favorited") ~= true then
					local attribute = child:GetAttribute("PetName")
					local attribute2 = child:GetAttribute("PetKey")
					local Rarity = attribute

					if Rarity then
						Rarity = (v37(attribute) or {}).Rarity
					end

					if attribute2 and v366 <= (Rarity and t14[Rarity] or 0) and pcall(function()
						FavoritePet:FireServer(attribute2)
					end) then
						n5 += 1
						task.wait(0.3)
					end
				end
			end
		end

		return n5
	end
end

local function v373()
	if not ClaimIndexReward then
		return false
	end

	local function v374()
		ClaimIndexReward:FireServer()
	end

	return pcall(v374)
end

local u375, s4

do
	local DialogueSend
	local DialogueUpdate
	local DialogueSelect
	local DialogueTypingDone

	pcall(function()
		local Remotes = ReplicatedStorage:WaitForChild("Dialogue"):WaitForChild("Remotes")

		DialogueSend = Remotes:WaitForChild("DialogueSend")
		DialogueUpdate = Remotes:WaitForChild("DialogueUpdate")
		DialogueSelect = Remotes:WaitForChild("DialogueSelect")
		DialogueTypingDone = Remotes:WaitForChild("DialogueTypingDone")
	end)
	u375 = false
	s4 = "single"

	local t27 = {
		"confirm",
		"yes"
	}

	local function v383(p69)
		if not p69.Options or #p69.Options == 0 then
			return false
		end

		local v384 = s4 == "bulk" and "I would like to sell my pets" or "I would like to sell this"

		for _, option in ipairs(p69.Options) do
			if option.Text ~= v384 then
				continue
			end

			pcall(function()
				DialogueSelect:FireServer(p69.Model, option.Text)
			end)

			return true
		end

		for _, v in ipairs(t27) do
			for _, option in ipairs(p69.Options) do
				if option.Text then
					if not option.Text:lower():find(v, 1, true) then
						continue
					end

					pcall(function()
						DialogueSelect:FireServer(p69.Model, option.Text)
					end)

					return true
				end
			end
		end

		return false
	end
	local function v391(p70)
		if not u375 or not p70 then
			return
		end

		if p70.AwaitComplete and DialogueTypingDone then
			pcall(function()
				DialogueTypingDone:FireServer(p70.Model, p70.CompleteToken)
			end)
		end

		if p70.Options and #p70.Options > 0 then
			task.wait(0.3)
			v383(p70)
		end
	end

	pcall(function()
		if DialogueSend then
			DialogueSend.OnClientEvent:Connect(v391)
		end

		if DialogueUpdate then
			DialogueUpdate.OnClientEvent:Connect(v391)
		end
	end)
end

local function v392()
	local Stalls = Workspace:FindFirstChild("Stalls")
	local Sell = Stalls and Stalls:FindFirstChild("Sell")
	local Richie = Sell and Sell:FindFirstChild("Richie")

	if not Richie then
		return false, "Sell NPC (Stalls.Sell.Richie) not found"
	end

	local PrimaryPart = Richie.PrimaryPart or Richie:FindFirstChildWhichIsA("BasePart", true)

	if not PrimaryPart then
		return false, "Sell NPC has no PrimaryPart"
	end

	local ProximityPrompt = PrimaryPart:FindFirstChildOfClass("ProximityPrompt")

	if not ProximityPrompt then
		return false, "Sell NPC prompt not found"
	end

	local v398 = math.max(5, math.min(18, (ProximityPrompt.MaxActivationDistance or 10) - 3))
	local v399 = v85()

	if v399 and v398 < (v399.Position - PrimaryPart.Position).Magnitude then
		v399.CFrame = PrimaryPart.CFrame + Vector3.new(0, 4, 2)
		task.wait(0.15)
	end

	if typeof(fireproximityprompt) ~= "function" then
		return false, "fireproximityprompt not supported by your executor"
	end

	local v400 = os.clock() + 4

	while os.clock() < v400 do
		if not ProximityPrompt.Parent or not ProximityPrompt.Enabled then
			task.wait(0.1)

			continue
		end

		break
	end

	if not ProximityPrompt.Parent or not ProximityPrompt.Enabled then
		return false, "Sell prompt never became ready"
	end

	if pcall(function()
		fireproximityprompt(ProximityPrompt)
	end) then
		return true
	end

	return false, "fireproximityprompt call failed"
end

local v401

do
	local function v402()
		local t28 = {}
		local Backpack = LocalPlayer:FindFirstChildOfClass("Backpack")

		if Backpack then
			for _, child in ipairs(Backpack:GetChildren()) do
				if child:IsA("Tool") and child:GetAttribute("PetName") then
					table.insert(t28, child)
				end
			end
		end

		local Character = LocalPlayer.Character

		if Character then
			for _, child in ipairs(Character:GetChildren()) do
				if child:IsA("Tool") and child:GetAttribute("PetName") then
					table.insert(t28, child)
				end
			end
		end

		return t28
	end

	local u410 = false

	local function v411(p71)
		local v412 = u375
		local v413 = s4

		u375 = true
		s4 = "single"

		local v414 = false

		if v392() then
			local v415 = os.clock() + 5

			while os.clock() < v415 do
				if p71 and p71.Parent then
					task.wait(0.1)
				else
					v414 = true

					break
				end
			end
		end

		u375 = v412
		s4 = v413

		return v414
	end

	v401 = function(p72, p73)
		if u410 then
			return 0
		end

		u410 = true

		local n6 = 0
		local Character = LocalPlayer.Character
		local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

		if not Humanoid then
			u410 = false

			return 0
		end

		for _, v in ipairs(v402()) do
			if u22 or p73 and not p73() then
				break
			end

			local attribute = v:GetAttribute("PetName")

			if attribute and p72(attribute) and v.Parent and v:GetAttribute("Favorited") ~= true then
				v74("Selling: " .. attribute)
				pcall(function()
					Humanoid:EquipTool(v)
				end)
				task.wait(0.3)

				if v411(v) then
					n6 += 1
					v74("Sold: " .. attribute .. " (" .. n6 .. " total)")
				end

				task.wait(0.3)
			end
		end

		u410 = false

		return n6
	end
end

local function v422()
	local Plots = Workspace:FindFirstChild("Plots")

	if not Plots then
		return nil
	end

	for _, child in ipairs(Plots:GetChildren()) do
		local Data = child:FindFirstChild("Data")
		local Owner = Data

		Owner = Owner and Data:FindFirstChild("Owner")

		if Owner then
			local v428

			if Owner:IsA("StringValue") then
				v428 = Owner.Value == LocalPlayer.Name
			elseif Owner:IsA("ObjectValue") then
				v428 = Owner.Value == LocalPlayer
			else
				v428 = tostring(Owner.Value) == LocalPlayer.Name
			end

			if v428 then
				return child
			end
		end
	end

	return nil
end
local function v429()
	if not Nests then
		return 0
	end

	local v430 = v422()

	if not v430 then
		return 0
	end

	local Nests2 = v430:FindFirstChild("Nests")

	if not Nests2 then
		return 0
	end

	local n7 = 0

	for _, child in ipairs(Nests2:GetChildren()) do
		if child:GetAttribute("Unlocked") ~= true then
			local v435 = tonumber(child.Name)

			if v435 then
				pcall(function()
					Nests:FireServer(v435)
				end)
				n7 += 1
			end
		end
	end

	return n7
end
local function v436()
	if not Upgrades then
		return false
	end

	return (pcall(function()
		Upgrades:FireServer("Max")
	end))
end
local function v437()
	local v438 = v422()

	if v438 then
		if Hatch then
			local n8 = 0

			for _, descendant in ipairs(v438:GetDescendants()) do
				if descendant:IsA("ProximityPrompt") and descendant.Name == "Hatch" then
					if descendant.Enabled then
						local Parent = descendant.Parent and descendant.Parent.Parent

						if Parent and not Parent:HasTag("Hatching") then
							local attribute = Parent:GetAttribute("EggKey")

							if attribute then
								Parent:AddTag("Hatching")

								if pcall(function()
									Hatch:FireServer({
										EggKey = attribute
									})
								end) then
									n8 += 1
								end
							end
						end
					end
				end
			end

			return n8
		end
	end

	return 0
end

local v444

do
	local function v445(p74)
		if not p74 then
			return nil
		end

		local ok, result = pcall(function()
			return p74:GetPivot()
		end)

		if not ok or not result then
			return nil
		end

		local Character = LocalPlayer.Character
		local filterDescendantsInstances = {}

		if Character then
			table.insert(filterDescendantsInstances, Character)
		end

		local Eggs = p74:FindFirstChild("Eggs")

		if Eggs then
			table.insert(filterDescendantsInstances, Eggs)
		end

		local Pets = p74:FindFirstChild("Pets")

		if Pets then
			table.insert(filterDescendantsInstances, Pets)
		end

		local Nests2 = p74:FindFirstChild("Nests")

		if Nests2 then
			table.insert(filterDescendantsInstances, Nests2)
		end

		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		raycastParams.FilterDescendantsInstances = filterDescendantsInstances

		for _, v in ipairs({
			Vector3.new(0, 0, 0),
			Vector3.new(5, 0, 5),
			Vector3.new(-5, 0, 5),
			Vector3.new(5, 0, -5),
			Vector3.new(-5, 0, -5),
			Vector3.new(8, 0, 0),
			Vector3.new(-8, 0, 0)
		}) do
			local v456 = result.Position + v + Vector3.new(0, 50, 0)
			local ok2, result2 = pcall(function()
				return Workspace:Raycast(v456, Vector3.new(0, -200, 0), raycastParams)
			end)

			if ok2 and result2 then
				return result2.Position
			end
		end

		return nil
	end
	local function v459()
		local v460 = v422()

		if not v460 or not EggPlaced then
			return false
		end

		if LocalPlayer:GetAttribute("NoNest") == true then
			local v461 = v445(v460)

			if v461 then
				local function v462()
					EggPlaced:FireServer({
						PlantPosition = v461
					})
				end

				return pcall(v462)
			end

			return false
		end

		local Nests2 = v460:FindFirstChild("Nests")

		if not Nests2 then
			return false
		end

		for _, child in ipairs(Nests2:GetChildren()) do
			if child:GetAttribute("Unlocked") ~= true or child:GetAttribute("Occupied") or not pcall(function()
				EggPlaced:FireServer({
					NestId = child.Name
				})
			end) then
				continue
			end

			return true
		end

		return false
	end

	local u466 = false

	v444 = function(p75, p76)
		if u466 or neoxRideAPetState.FarmDelivering then
			return 0
		end

		u466 = true

		local n9 = 0
		local Character = LocalPlayer.Character
		local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

		if not Humanoid then
			u466 = false

			return 0
		end

		for _, v in ipairs(v324("Egg")) do
			if u22 or p76 and not p76() then
				break
			end

			if p75(v.Name) and v.Parent then
				pcall(function()
					Humanoid:EquipTool(v)
				end)
				task.wait(0.3)

				if v459() then
					n9 += 1
				end

				task.wait(0.5)
			end
		end

		u466 = false

		return n9
	end
end

local function v472()
	local t29 = {}
	local v474, v475, v476 = ipairs(Players:GetPlayers())
	local v477 = geniter(v474, v475, v476)

	while true do
		local v478 = table.pack(v477())

		if not v478[1] then
			break
		end

		local v479 = v478[3]

		if v479 ~= LocalPlayer then
			local exitTo

			repeat
				table.insert(t29, v479)
				exitTo = nil

				while true do
					local v481 = table.pack(v477())

					if v481[1] then
						v479 = v481[3]

						if v479 ~= LocalPlayer then
							exitTo = 1

							break
						end
					else
						break
					end
				end
			until exitTo ~= 1

			table.sort(t29, function(p77, p78)
				return p77.Name:lower() < p78.Name:lower()
			end)

			return t29
		end
	end

	table.sort(t29, function(p79, p80)
		return p79.Name:lower() < p80.Name:lower()
	end)

	return t29
end
local function v482(p81)
	if not p81 or p81 == "" then
		return nil
	end

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer and (player.Name == p81 or player.DisplayName == p81) then
			return player
		end
	end

	return nil
end
local function v485(p82)
	if not p82 or p82 == LocalPlayer then
		return false, "Pick a different player"
	end

	local Character = p82.Character
	local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return false, "Target has no character"
	end

	local v488 = v85()

	if not v488 then
		return false, "You have no character"
	end

	local v489 = HumanoidRootPart.Position + Vector3.new(0, t4.PlayerTPHeight, 0)
	local Anchored = v488.Anchored

	v488.Anchored = true
	v488.CanCollide = false
	v488.CFrame = CFrame.new(v489)
	v488.AssemblyLinearVelocity = Vector3.zero
	v488.AssemblyAngularVelocity = Vector3.zero
	task.wait(0.03)
	v488.Anchored = Anchored

	if not neoxRideAPetState.NoclipActive then
		task.defer(function()
			if v488 and v488.Parent then
				v488.CanCollide = true
			end
		end)
	end

	return true
end

local v491, v492, v493

do
	local function v494(p83)
		if not ActiveEggs or not p83 then
			return nil
		end

		local v495 = v92(p83)

		if not v495 then
			return nil
		end

		local v496
		local n10 = 6

		for _, child in ipairs(ActiveEggs:GetChildren()) do
			local attribute = child:GetAttribute("Position")

			if typeof(attribute) == "Vector3" then
				local Magnitude = (attribute - v495).Magnitude

				if Magnitude < n10 then
					n10 = Magnitude
					v496 = child
				end
			end
		end

		return v496 and v496.Name or nil
	end

	neoxRideAPetState.Basket = function()
		local Basket = LocalPlayer:FindFirstChild("Basket")
		local children = Basket and Basket:GetChildren()

		return children or {}
	end
	neoxRideAPetState.BasketCapacity = function()
		if not neoxRideAPetState.BasketData then
			local GameData = ReplicatedStorage:FindFirstChild("GameData")

			if GameData then
				local EggBaskets = GameData:FindFirstChild("EggBaskets")

				if EggBaskets then
					local ok, basketData = pcall(require, EggBaskets)

					if ok and typeof(basketData) == "table" then
						neoxRideAPetState.BasketData = basketData
					end
				end
			end
		end

		local SavedData = LocalPlayer:FindFirstChild("SavedData")
		local EquippedEggBasket = SavedData and SavedData:FindFirstChild("EquippedEggBasket")
		local BasketData = neoxRideAPetState.BasketData

		if BasketData then
			local BasketData2 = neoxRideAPetState.BasketData
			local Value = EquippedEggBasket and EquippedEggBasket.Value

			BasketData = BasketData2[Value or "Wooden"]
		end

		return BasketData and BasketData.Capacity or 1
	end
	pcall(function()
		if EggPickup then
			table.insert(neoxRideAPetState.Connections, EggPickup.OnClientEvent:Connect(function(p84, p85)
				neoxRideAPetState.LastPickupReply = {
					status = p84,
					info = p85
				}
			end))
		end
	end)

	local function v513(p86, p87)
		v121()

		local v514 = #neoxRideAPetState.Basket()
		local v515 = math.max(1.2, p87 or 2)

		for i = 1, 3 do
			if not p86 or not p86.Parent then
				break
			end

			neoxRideAPetState.LastPickupReply = nil

			if i <= 2 then
				local v517 = v494(p86)

				if v517 and EggPickup then
					pcall(function()
						EggPickup:FireServer(v517)
					end)
				end
			else
				local v518

				for _, descendant in ipairs(p86:GetDescendants()) do
					if descendant:IsA("ProximityPrompt") then
						v518 = descendant

						break
					end
				end

				if v518 and typeof(fireproximityprompt) == "function" then
					pcall(function()
						fireproximityprompt(v518)
					end)
				else
					VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
					task.wait(0.12)
					VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
				end
			end

			local v521 = os.clock() + v515

			while os.clock() < v521 do
				if v514 < #neoxRideAPetState.Basket() then
					return true
				end

				local LastPickupReply = neoxRideAPetState.LastPickupReply

				if LastPickupReply and LastPickupReply.status == "BasketFull" then
					return false, "basket full"
				end

				if LastPickupReply and LastPickupReply.status == "Refused" then
					break
				end

				if p86.Parent then
					task.wait(0.1)

					continue
				end

				task.wait(0.6)

				return v514 < #neoxRideAPetState.Basket(), "egg gone"
			end
		end

		local LastPickupReply = neoxRideAPetState.LastPickupReply

		if LastPickupReply and LastPickupReply.status == "Refused" then
			return false, "refused: " .. tostring(LastPickupReply.info)
		end

		return v514 < #neoxRideAPetState.Basket(), "pickup not confirmed"
	end
	local function v524()
		v304()

		if u66 then
			task.cancel(u66)
			u66 = nil
		end
	end
	local function v525(p88)
		return p88 and p88.Parent == RenderedEggs and (p88:IsA("Model") or p88:IsA("BasePart"))
	end
	local function v526()
		if not RenderedEggs then
			return nil
		end

		local v527 = v85()

		if not v527 then
			return nil
		end

		local Position = v527.Position
		local now = os.clock()
		local v530
		local huge = math.huge

		for _, child in ipairs(RenderedEggs:GetChildren()) do
			if v525(child) then
				if t16[child.Name] and not t17[child] then
					local v534 = neoxRideAPetState.AutoFarmRetry[child]

					if not v534 or v534 <= now then
						local v535 = true

						if t19.FarmOnly or next(t19.SelectedNames) ~= nil then
							local v536, v537 = t19.Get(child)

							if t19.FarmOnly and not t19.HasAny(v536, v537) then
								v535 = false
							elseif not t19.PassesFilter(v536, v537) then
								v535 = false
							end
						end

						if v535 then
							local v538 = v92(child)

							if v538 then
								local Magnitude = (Position - v538).Magnitude

								if Magnitude < huge then
									huge = Magnitude
									v530 = child
								end
							end
						end
					end
				end
			end
		end

		return v530
	end

	v491 = function()
		u67 = false
		neoxRideAPetState.FarmDelivering = false
		neoxRideAPetState.MoveSpeed = nil
		v304()
		Name = nil

		if thread then
			task.cancel(thread)
			thread = nil
		end
	end
	neoxRideAPetState.TweenBase = function()
		if t4.UseCustomTween then
			return math.max(10, t4.CustomTweenSpeed)
		end

		return t4.BaseTweenSpeed
	end
	neoxRideAPetState.DeliverBasket = function(p89)
		neoxRideAPetState.FarmDelivering = true

		local u540 = false

		pcall(function()
			if not (#neoxRideAPetState.Basket() ~= 0 or p89) then
				u540 = true

				return
			end

			for i = 1, 2 do
				local Character = LocalPlayer.Character
				local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

				if not Humanoid or Humanoid.Health <= 0 then
					return
				end

				local moveSpeed = neoxRideAPetState.TweenBase() * t4.PlotTweenMult

				if t4.UseArriveSeconds then
					local v545 = v422()
					local Baseplate = v545

					Baseplate = Baseplate and v545:FindFirstChild("Baseplate")

					local v547 = v85()

					if Baseplate and v547 then
						moveSpeed = math.clamp((v547.Position - Baseplate.Position).Magnitude / math.max(0.25, t4.ArriveSeconds), 30, 600)
					end
				end

				neoxRideAPetState.MoveSpeed = moveSpeed

				if t4.FarmMethod == "Teleport" then
					pcall(v306)
				else
					pcall(v313)
				end

				neoxRideAPetState.MoveSpeed = nil

				if p89 then
					if #neoxRideAPetState.Basket() == 0 then
						task.wait(2)
						u540 = true

						return
					end
				end

				local v548 = os.clock() + 4

				while os.clock() < v548 do
					if #neoxRideAPetState.Basket() ~= 0 then
						task.wait(0.1)

						continue
					end

					u540 = true

					return
				end
			end
		end)
		neoxRideAPetState.MoveSpeed = nil
		neoxRideAPetState.FarmDelivering = false

		return u540
	end
	v492 = function()
		v491()
		u67 = true
		v305(t4.FarmMethod == "Teleport" and "Teleport" or "AutoFarm")
		neoxRideAPetState.AutoFarmFails = {}
		neoxRideAPetState.AutoFarmLastProgress = os.clock()
		neoxRideAPetState.DeliverFails = 0
		neoxRideAPetState.DeliverRetryAt = 0
		neoxRideAPetState.ForceDeliver = false
		thread = task.spawn(function()
			while u67 do
				local Character = LocalPlayer.Character
				local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
				local v551 = #neoxRideAPetState.Basket()
				local v552 = neoxRideAPetState.BasketCapacity()
				local v553 = math.max(1, math.min(t4.EggsPerTrip, v552))
				local v554 = os.clock() < neoxRideAPetState.DeliverRetryAt

				if not (Character and Humanoid and not (Humanoid.Health <= 0 or not v85())) then
					v74("AutoFarm: waiting for character")
					neoxRideAPetState.AutoFarmLastProgress = os.clock()
					task.wait(1)
				elseif (neoxRideAPetState.ForceDeliver or v551 > 0 and v553 <= v551) and not v554 then
					v74(string.format("AutoFarm: delivering basket (%d/%d) to ranch", v551, v552))

					if neoxRideAPetState.DeliverBasket(neoxRideAPetState.ForceDeliver) then
						neoxRideAPetState.DeliverFails = 0
						neoxRideAPetState.ForceDeliver = false
						neoxRideAPetState.AutoFarmLastProgress = os.clock()
						task.wait(2.5)
					else
						neoxRideAPetState.DeliverFails += 1

						local v555 = math.min(60, 10 * 2 ^ (neoxRideAPetState.DeliverFails - 1))

						neoxRideAPetState.DeliverRetryAt = os.clock() + v555
						v74("AutoFarm: delivery not confirmed, retrying in " .. math.floor(v555) .. "s")
						task.wait(1)
					end
				elseif v553 <= v551 or neoxRideAPetState.ForceDeliver then
					v74(string.format("AutoFarm: basket full (%d/%d), waiting to retry delivery", v551, v552))
					neoxRideAPetState.AutoFarmLastProgress = os.clock()
					task.wait(1)
				else
					if t1.MountWhileFarming and t1.MountWhileFarming.Value and LocalPlayer:GetAttribute("IsRiding") ~= true then
						if (neoxRideAPetState.MountRetryAt or 0) <= os.clock() then
							v74("AutoFarm: mounting pet")

							local u556 = false

							pcall(function()
								u556 = v323()
							end)

							if not u556 then
								neoxRideAPetState.MountRetryAt = os.clock() + 10
							end
						end
					end

					local v557 = v526()

					if v557 then
						Name = v557.Name
						v74(string.format("AutoFarm: %s (basket %d/%d)", v557.Name, v551, v552))
						neoxRideAPetState.MoveSpeed = neoxRideAPetState.TweenBase() * t4.EggTweenMult

						local ok, result = pcall(function()
							return v252(v557)
						end)

						neoxRideAPetState.MoveSpeed = nil

						local v560 = false
						local s5 = "could not reach egg"

						if ok and result == true and u67 and v525(v557) then
							task.wait(0.3)

							if v525(v557) then
								if neoxRideAPetState.Flags.BypassEggReturn then
									v188()
								end

								local ok2, result2, result3 = pcall(v513, v557, t4.AutoFarmHoldTime)

								v560 = ok2 and result2 == true
								s5 = result3 or s5

								if neoxRideAPetState.Flags.BypassEggReturn then
									task.defer(v188)
								end
							end
						end

						if v560 then
							neoxRideAPetState.AutoFarmFails[v557] = nil
							t17[v557] = true
							neoxRideAPetState.AutoFarmLastProgress = os.clock()
						elseif s5 == "basket full" then
							neoxRideAPetState.ForceDeliver = true
							v74("AutoFarm: game says basket full, delivering first")
						else
							local v565 = (neoxRideAPetState.AutoFarmFails[v557] or 0) + 1

							neoxRideAPetState.AutoFarmFails[v557] = v565

							local v566 = v565 >= 3 and 30 or 1

							neoxRideAPetState.AutoFarmRetry[v557] = os.clock() + v566
							v74("AutoFarm: " .. v557.Name .. " failed (" .. tostring(s5) .. "), retry in " .. v566 .. "s")
						end
					else
						neoxRideAPetState.AutoFarmLastProgress = os.clock()

						if v551 > 0 and not v554 then
							neoxRideAPetState.ForceDeliver = true
						else
							v74("AutoFarm: waiting for selected eggs to appear")
							task.wait(0.5)
						end
					end
				end

				if os.clock() - neoxRideAPetState.AutoFarmLastProgress > 90 then
					for k in pairs(neoxRideAPetState.AutoFarmRetry) do
						neoxRideAPetState.AutoFarmRetry[k] = nil
					end

					for k in pairs(t17) do
						t17[k] = nil
					end

					neoxRideAPetState.AutoFarmFails = {}
					neoxRideAPetState.MountRetryAt = 0
					neoxRideAPetState.DeliverRetryAt = 0
					v304()
					neoxRideAPetState.AutoFarmLastProgress = os.clock()
				end

				task.wait(0.1)
			end

			VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
		end)
	end
	v493 = function()
		for k in pairs(neoxRideAPetState.Flags) do
			local v570 = t1[k]

			if v570 and v570.Ref then
				pcall(function()
					v570.Ref:Set(false)
				end)
				v570.Value = false
			end

			neoxRideAPetState.Flags[k] = false
		end

		v491()
		v524()
		v140(false)
		v304()
	end
	neoxRideAPetState.Unload = function()
		if not neoxRideAPetState.Alive then
			return
		end

		neoxRideAPetState.Alive = false
		u22 = true

		if genv.NeoxRideAPetState == neoxRideAPetState then
			genv.NeoxRideAPetState = nil
		end

		pcall(function()
			v24:Close()
		end)
		pcall(function()
			v24:Destroy()
		end)

		for k in pairs(neoxRideAPetState.Flags) do
			neoxRideAPetState.Flags[k] = false
		end

		if RenderedEggs then
			for _, child in ipairs(RenderedEggs:GetChildren()) do
				for _, child2 in ipairs(child:GetChildren()) do
					if child2.Name == "EggESP_Highlight" or child2.Name == "EggESP_Info" then
						pcall(function()
							child2:Destroy()
						end)
					end
				end
			end
		end

		for _, v in pairs(t18) do
			if v then
				if v.Highlight then
					pcall(function()
						v.Highlight:Destroy()
					end)
				end

				if v.NameBillboard then
					pcall(function()
						v.NameBillboard:Destroy()
					end)
				end
			end
		end

		table.clear(t18)

		for _, connection in ipairs(neoxRideAPetState.Connections) do
			pcall(function()
				connection:Disconnect()
			end)
		end

		table.clear(neoxRideAPetState.Connections)

		for _, thread2 in ipairs(neoxRideAPetState.Threads) do
			if thread2 ~= coroutine.running() then
				pcall(task.cancel, thread2)
			end
		end

		table.clear(neoxRideAPetState.Threads)
		pcall(v304)
		pcall(v126)
		pcall(v151)
		pcall(v491)
		pcall(v524)
		pcall(function()
			v140(false)
		end)
	end
end

t3.Home:Paragraph({
	Title = "NEOX HUB | PREMIUM",
	Desc = [[Want To Skips Ads ?
Get Neox Premium At:
www.neoxsoftworks.eu/getneox]],
	Image = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150",
	ImageSize = 60,
	Locked = false,
	BackgroundColor = Color3.fromRGB(0, 0, 0),
	TextTransparency = 0
})
t3.Home:Divider()
t3.Home:Section({
	Title = "Community"
})
t3.Home:Button({
	Title = "Copy Discord Invite",
	Callback = function()
		if setclipboard then
			setclipboard("https://neoxsoftworks.eu/discord")
		elseif toclipboard then
			toclipboard("https://neoxsoftworks.eu/discord")
		end

		v23("Copied Discord invite to clipboard")
	end
})
t3.Home:Divider()
t3.Home:Section({
	Title = "Account"
})

local n11 = 0

do
	local n12 = 0
	local now = os.clock()

	RunService.Heartbeat:Connect(function()
		n12 += 1

		local now2 = os.clock()

		if now2 - now >= 1 then
			n11 = n12
			n12 = 0
			now = now2
		end
	end)
end

do
	local function v586(p90)
		if p90 < 60 then
			return p90 .. "s"
		end

		if p90 < 3600 then
			return string.format("%dm %ds", p90 // 60, p90 % 60)
		end

		if p90 < 86400 then
			return string.format("%dh %dm", p90 // 3600, p90 % 3600 // 60)
		end

		return string.format("%dd %dh", p90 // 86400, p90 % 86400 // 3600)
	end
	local function v587()
		local NEOX_KEY_TYPE = getgenv().NEOX_KEY_TYPE

		if NEOX_KEY_TYPE == "lifetime" then
			return "Lifetime"
		end

		if NEOX_KEY_TYPE == "1month" then
			return "Monthly"
		end

		if NEOX_KEY_TYPE == "default" then
			return "Standard 10H"
		end

		return "Unknown"
	end
	local function v589()
		if getgenv().NEOX_KEY_IS_LIFETIME then
			return "Never"
		end

		local NEOX_KEY_EXPIRY = getgenv().NEOX_KEY_EXPIRY

		if type(NEOX_KEY_EXPIRY) ~= "number" then
			return "Unknown"
		end

		local v591 = math.floor(NEOX_KEY_EXPIRY - os.time())

		if v591 <= 0 then
			return "Expired"
		end

		return v586(v591)
	end
	local function v592()
		if getgenv().NEOX_KEY_IS_LIFETIME then
			return "Never"
		end

		local NEOX_KEY_EXPIRY = getgenv().NEOX_KEY_EXPIRY

		if type(NEOX_KEY_EXPIRY) == "number" then
			return os.date("%Y-%m-%d %H:%M", NEOX_KEY_EXPIRY)
		end

		return "Unknown"
	end
	local function v594()
		local NEOX_KEY_USAGE_COUNT = getgenv().NEOX_KEY_USAGE_COUNT

		if type(NEOX_KEY_USAGE_COUNT) == "number" then
			return tostring(NEOX_KEY_USAGE_COUNT)
		end

		return "-"
	end
	local function v596()
		local NEOX_KEY_DISCORD = getgenv().NEOX_KEY_DISCORD

		if type(NEOX_KEY_DISCORD) == "string" and NEOX_KEY_DISCORD ~= "" then
			return NEOX_KEY_DISCORD
		end

		return "Not Linked"
	end
	local function v598()
		local NEOX_ACTIVE_HWID = getgenv().NEOX_ACTIVE_HWID

		if type(NEOX_ACTIVE_HWID) ~= "string" or #NEOX_ACTIVE_HWID < 4 then
			return "Unknown"
		end

		return "****" .. NEOX_ACTIVE_HWID:sub(-4)
	end
	local function v600()
		local ok, result = pcall(function()
			return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
		end)

		if ok and type(result) == "number" then
			return math.floor(result) .. "ms"
		end

		return "-"
	end
	local function v603()
		return tostring(n11)
	end
	local function v604()
		local ok, result = pcall(function()
			return LocalPlayer.AccountAge
		end)

		if not ok or type(result) ~= "number" then
			return "Unknown"
		end

		return result .. " days"
	end
	local function v607(p91)
		return v29("User", LocalPlayer.Name, "#7fd47f") .. "\n" .. v29("Status", "Key Required", "#7fd47f") .. "\n" .. v29("Executor", s1, "#7fd47f") .. "\n" .. v29("Game", "Ride A Pet" .. " [" .. tostring(game.PlaceId) .. "]", "#6ec1ff") .. "\n" .. v29("Server", v32, "#8b93a3") .. "\n" .. v29("Session time", p91, "#e8a34d") .. "\n" .. v29("Key Type", v587(), "#6ec1ff") .. "\n" .. v29("Time Left", v589(), "#e8a34d") .. "\n" .. v29("Expires On", v592(), "#8b93a3") .. "\n" .. v29("Usage", v594(), "#8b93a3") .. "\n" .. v29("Discord", v596(), "#6ec1ff") .. "\n" .. v29("HWID", v598(), "#8b93a3") .. "\n" .. v29("Ping", v600(), "#7fd47f") .. "\n" .. v29("FPS", v603(), "#7fd47f") .. "\n" .. v29("Account Age", v604(), "#8b93a3")
	end

	local v608 = t3.Home:Paragraph({
		Title = "Session",
		Desc = v607("0s")
	})
	local now = os.clock()

	task.spawn(function()
		while true do
			task.wait(1)

			if u22 then
				break
			end

			local v610 = math.floor(os.clock() - now)
			local v611

			if v610 < 60 then
				v611 = v610 .. "s"
			elseif v610 < 3600 then
				v611 = string.format("%dm %ds", v610 // 60, v610 % 60)
			else
				v611 = string.format("%dh %dm", v610 // 3600, v610 % 3600 // 60)
			end

			pcall(function()
				v608:SetDesc(v607(v611))
			end)
		end
	end)
end

t3.Farm:Section({
	Title = "Farm Status"
})
v73 = t3.Farm:Paragraph({
	Title = "Status",
	Desc = s2
})
t3.Farm:Section({
	Title = "Farm Settings"
})

local t2 = {
	FarmMethod = {
		Value = "Tween",
		Type = "Dropdown",
		Multi = false
	}
}

t2.FarmMethod.Ref = t3.Farm:Dropdown({
	Title = "Farm Method",
	Values = {
		"Teleport",
		"Tween"
	},
	Value = "Tween",
	Multi = false,
	Callback = function(p92)
		t2.FarmMethod.Value = p92
		t4.FarmMethod = p92

		if u67 then
			v305(p92 == "Teleport" and "Teleport" or "AutoFarm")
		end
	end
})
t1.MountWhileFarming = {
	Value = true,
	Type = "Toggle"
}

do
	t1.MountWhileFarming.Ref = t3.Farm:Toggle({
		Title = "Ride Best Pet While Farming",
		Value = true,
		Callback = function(p93)
			t1.MountWhileFarming.Value = p93
		end
	})
end

t2.EggsPerTrip = {
	Value = 1,
	Type = "Slider"
}
t2.EggsPerTrip.Ref = t3.Farm:Slider({
	Title = "Eggs Per Trip",
	Step = 1,
	Value = {
		Min = 1,
		Max = 10,
		Default = 1
	},
	Callback = function(p94)
		t2.EggsPerTrip.Value = p94
		t4.EggsPerTrip = p94
	end
})
t1.UseArriveSeconds = {
	Value = true,
	Type = "Toggle"
}
t1.UseArriveSeconds.Ref = t3.Farm:Toggle({
	Title = "Use Seconds To Arrive At Plots",
	Value = true,
	Callback = function(p95)
		t1.UseArriveSeconds.Value = p95
		t4.UseArriveSeconds = p95
	end
})
t2.ArriveSeconds = {
	Value = 1,
	Type = "Slider"
}
t2.ArriveSeconds.Ref = t3.Farm:Slider({
	Title = "Arrive Plot At Seconds",
	Step = 0.5,
	Value = {
		Min = 0.5,
		Max = 10,
		Default = 1
	},
	Callback = function(p96)
		t2.ArriveSeconds.Value = p96
		t4.ArriveSeconds = p96
	end
})
t2.EggTweenMult = {
	Value = 2,
	Type = "Slider"
}

do
	t2.EggTweenMult.Ref = t3.Farm:Slider({
		Title = "Egg Tween Speed Multiplier",
		Step = 0.5,
		Value = {
			Min = 0.5,
			Max = 5,
			Default = 2
		},
		Callback = function(p97)
			t2.EggTweenMult.Value = p97
			t4.EggTweenMult = p97
		end
	})
end

t2.PlotTweenMult = {
	Value = 1,
	Type = "Slider"
}
t2.PlotTweenMult.Ref = t3.Farm:Slider({
	Title = "Plot Tween Speed Multiplier",
	Step = 0.5,
	Value = {
		Min = 0.5,
		Max = 5,
		Default = 1
	},
	Callback = function(p98)
		t2.PlotTweenMult.Value = p98
		t4.PlotTweenMult = p98
	end
})
t1.UseCustomTween = {
	Value = false,
	Type = "Toggle"
}
t1.UseCustomTween.Ref = t3.Farm:Toggle({
	Title = "Use Custom Tween Speed",
	Value = false,
	Callback = function(p99)
		t1.UseCustomTween.Value = p99
		t4.UseCustomTween = p99
	end
})
t2.CustomTweenSpeed = {
	Value = 100,
	Type = "Slider"
}
t2.CustomTweenSpeed.Ref = t3.Farm:Slider({
	Title = "Custom Tween Speed",
	Step = 10,
	Value = {
		Min = 20,
		Max = 1000,
		Default = 100
	},
	Callback = function(p100)
		t2.CustomTweenSpeed.Value = p100
		t4.CustomTweenSpeed = p100
	end
})
t1.FarmMutatedOnly = {
	Value = false,
	Type = "Toggle"
}

do
	t1.FarmMutatedOnly.Ref = t3.Farm:Toggle({
		Title = "Only Farm Mutated Eggs",
		Value = false,
		Callback = function(p101)
			t1.FarmMutatedOnly.Value = p101
			t19.FarmOnly = p101
		end
	})
end

t3.Farm:Section({
	Title = "AutoFarm By Egg"
})

do
	local t30 = {}

	t2.AutoFarmEggs = {
		Value = {},
		Type = "Dropdown",
		Multi = true
	}
	t2.AutoFarmEggs.Ref = t3.Farm:Dropdown({
		Title = "Egg",
		Values = t15,
		Value = {},
		Multi = true,
		AllowNone = true,
		Callback = function(p102)
			t2.AutoFarmEggs.Value = p102

			for k in pairs(t30) do
				t30[k] = nil
			end

			if typeof(p102) == "table" then
				for k, v in pairs(p102) do
					if v == true then
						t30[k] = true
					elseif typeof(k) == "number" and typeof(v) == "string" then
						t30[v] = true
					end
				end
			end
		end
	})
	t1.AutoFarmByEgg = {
		Value = false,
		Type = "Toggle"
	}
	t1.AutoFarmByEgg.Ref = t3.Farm:Toggle({
		Title = "Start AutoFarm By Egg",
		Value = false,
		Callback = function(p103)
			t1.AutoFarmByEgg.Value = p103

			if p103 then
				if t1.AutoFarmByRarity and t1.AutoFarmByRarity.Value then
					t1.AutoFarmByRarity.Value = false
					pcall(function()
						t1.AutoFarmByRarity.Ref:Set(false)
					end)
				end

				for k in pairs(t16) do
					t16[k] = nil
				end

				for k in pairs(t30) do
					t16[k] = true
				end

				neoxRideAPetState.Flags.BypassEggReturn = false
				neoxRideAPetState.Status.BypassEggReturn = "Off"
				v492()
			elseif not t1.AutoFarmByRarity or not t1.AutoFarmByRarity.Value then
				v491()
			end
		end
	})
end

t3.Farm:Section({
	Title = "AutoFarm By Rarity"
})

do
	local t31 = {}

	t2.FarmRarities = {
		Value = {},
		Type = "Dropdown",
		Multi = true
	}
	t2.FarmRarities.Ref = t3.Farm:Dropdown({
		Title = "Rarity",
		Values = t10,
		Value = {},
		Multi = true,
		AllowNone = true,
		Callback = function(p104)
			t2.FarmRarities.Value = p104

			local t32 = {}

			if typeof(p104) == "table" then
				for k, v in pairs(p104) do
					if v == true then
						t32[k] = true
					elseif typeof(k) == "number" and typeof(v) == "string" then
						t32[v] = true
					end
				end
			end

			for k in pairs(t31) do
				t31[k] = nil
			end

			for _, v in ipairs(t15) do
				local v625 = v60(v)

				if v625 and t32[v625.Rarity] then
					t31[v] = true
				end
			end
		end
	})
	t1.AutoFarmByRarity = {
		Value = false,
		Type = "Toggle"
	}
	t1.AutoFarmByRarity.Ref = t3.Farm:Toggle({
		Title = "Start AutoFarm By Rarity",
		Value = false,
		Callback = function(p105)
			t1.AutoFarmByRarity.Value = p105

			if p105 then
				if t1.AutoFarmByEgg and t1.AutoFarmByEgg.Value then
					t1.AutoFarmByEgg.Value = false
					pcall(function()
						t1.AutoFarmByEgg.Ref:Set(false)
					end)
				end

				for k in pairs(t16) do
					t16[k] = nil
				end

				for k in pairs(t31) do
					t16[k] = true
				end

				neoxRideAPetState.Flags.BypassEggReturn = false
				neoxRideAPetState.Status.BypassEggReturn = "Off"
				v492()
			elseif not t1.AutoFarmByEgg or not t1.AutoFarmByEgg.Value then
				v491()
			end
		end
	})
end

t3.Ranch:Section({
	Title = "Nests"
})
t1.AutoUnlockNests = {
	Value = false,
	Type = "Toggle"
}

do
	t1.AutoUnlockNests.Ref = t3.Ranch:Toggle({
		Title = "Auto Unlock Nests",
		Value = false,
		Callback = function(p106)
			t1.AutoUnlockNests.Value = p106
		end
	})
end

t3.Ranch:Section({
	Title = "Place All Eggs"
})
t1.AutoPlaceEgg = {
	Value = false,
	Type = "Toggle"
}
t1.AutoPlaceEgg.Ref = t3.Ranch:Toggle({
	Title = "Auto Place Any Egg",
	Value = false,
	Callback = function(p107)
		t1.AutoPlaceEgg.Value = p107
	end
})
t3.Ranch:Button({
	Title = "Place All Now",
	Callback = function()
		task.spawn(function()
			local function v628()
				return true
			end

			local v629 = v444(v628, function()
				return true
			end)

			v23(string.format("Placed %d egg(s)", v629), 4)
		end)
	end
})
t3.Ranch:Section({
	Title = "Place By Egg Name"
})
t2.PlaceEggNames = {
	Value = {},
	Type = "Dropdown",
	Multi = true
}
t2.PlaceEggNames.Ref = t3.Ranch:Dropdown({
	Title = "Egg",
	Values = t15,
	Value = {},
	Multi = true,
	AllowNone = true,
	Callback = function(p108)
		t2.PlaceEggNames.Value = p108
	end
})
t1.AutoPlaceByName = {
	Value = false,
	Type = "Toggle"
}
t1.AutoPlaceByName.Ref = t3.Ranch:Toggle({
	Title = "Auto Place By Egg Name",
	Value = false,
	Callback = function(p109)
		t1.AutoPlaceByName.Value = p109
	end
})

local function v630(p110)
	local t33 = {}
	local v632 = t2[p110]
	local Value = v632 and v632.Value

	if typeof(Value) == "table" then
		for k, v in pairs(Value) do
			if v == true then
				t33[k] = true
			elseif typeof(k) == "number" and typeof(v) == "string" then
				t33[v] = true
			end
		end
	end

	return t33
end

t3.Ranch:Button({
	Title = "Place By Egg Name Now",
	Callback = function()
		local PlaceEggNames = v630("PlaceEggNames")

		task.spawn(function()
			local v637 = v444(function(p111)
				return PlaceEggNames[p111] == true
			end, function()
				return true
			end)

			v23(string.format("Placed %d matching egg(s)", v637), 4)
		end)
	end
})
t3.Ranch:Section({
	Title = "Place By Rarity"
})
t2.PlaceRarities = {
	Value = {},
	Type = "Dropdown",
	Multi = true
}
t2.PlaceRarities.Ref = t3.Ranch:Dropdown({
	Title = "Rarity",
	Values = t10,
	Value = {},
	Multi = true,
	AllowNone = true,
	Callback = function(p112)
		t2.PlaceRarities.Value = p112
	end
})
t1.AutoPlaceByRarity = {
	Value = false,
	Type = "Toggle"
}
t1.AutoPlaceByRarity.Ref = t3.Ranch:Toggle({
	Title = "Auto Place By Rarity",
	Value = false,
	Callback = function(p113)
		t1.AutoPlaceByRarity.Value = p113
	end
})

do
	t3.Ranch:Button({
		Title = "Place By Rarity Now",
		Callback = function()
			local PlaceRarities = v630("PlaceRarities")

			task.spawn(function()
				local v639 = v444(function(p114)
					local v640 = v60(p114)

					return v640 ~= nil and PlaceRarities[v640.Rarity] == true
				end, function()
					return true
				end)

				v23(string.format("Placed %d matching egg(s)", v639), 4)
			end)
		end
	})
end

t3.Ranch:Section({
	Title = "Hatching"
})
t1.AutoHatch = {
	Value = false,
	Type = "Toggle"
}
t1.AutoHatch.Ref = t3.Ranch:Toggle({
	Title = "Auto Hatch Eggs",
	Value = false,
	Callback = function(p115)
		t1.AutoHatch.Value = p115
	end
})
t3.Ranch:Button({
	Title = "Buy Max Hatch Upgrade",
	Callback = function()
		v23(v436() and "Requested max hatch upgrade purchase" or "Upgrades remote not found", 3)
	end
})

do
	task.spawn(function()
		while true do
			task.wait(5)

			if u22 then
				break
			elseif t1.AutoUnlockNests and t1.AutoUnlockNests.Value then
				pcall(v429)
			end
		end
	end)
end

task.spawn(function()
	while true do
		task.wait(1.5)

		if u22 then
			break
		end

		if t1.AutoPlaceEgg then
			if t1.AutoPlaceEgg.Value then
				pcall(function()
					v444(function()
						return true
					end, function()
						return t1.AutoPlaceEgg.Value == true
					end)
				end)

				continue
			end
		end

		if t1.AutoPlaceByName and t1.AutoPlaceByName.Value then
			local PlaceEggNames = v630("PlaceEggNames")

			pcall(function()
				v444(function(p116)
					return PlaceEggNames[p116] == true
				end, function()
					return t1.AutoPlaceByName.Value == true
				end)
			end)
		elseif t1.AutoPlaceByRarity and t1.AutoPlaceByRarity.Value then
			local PlaceRarities = v630("PlaceRarities")

			pcall(function()
				v444(function(p117)
					local v643 = v60(p117)

					return v643 ~= nil and PlaceRarities[v643.Rarity] == true
				end, function()
					return t1.AutoPlaceByRarity.Value == true
				end)
			end)
		end
	end
end)
task.spawn(function()
	while true do
		task.wait(2)

		if u22 then
			break
		elseif t1.AutoHatch and t1.AutoHatch.Value then
			pcall(v437)
		end
	end
end)
t3.Ranch:Section({
	Title = "Pets"
})
t1.AutoFeed = {
	Value = false,
	Type = "Toggle"
}
t1.AutoFeed.Ref = t3.Ranch:Toggle({
	Title = "Auto Feed Mounted Pet",
	Value = false,
	Callback = function(p118)
		t1.AutoFeed.Value = p118
	end
})
t2.AutoFavoriteRarity = {
	Value = "Mythic",
	Type = "Dropdown",
	Multi = false
}
t2.AutoFavoriteRarity.Ref = t3.Ranch:Dropdown({
	Title = "Favorite Minimum Rarity",
	Values = t10,
	Value = "Mythic",
	Multi = false,
	Callback = function(p119)
		t2.AutoFavoriteRarity.Value = p119
	end
})
t1.AutoFavorites = {
	Value = false,
	Type = "Toggle"
}

do
	t1.AutoFavorites.Ref = t3.Ranch:Toggle({
		Title = "Auto Favorite Pets Above Rarity",
		Value = false,
		Callback = function(p120)
			t1.AutoFavorites.Value = p120
		end
	})
end

t1.AutoIndex = {
	Value = false,
	Type = "Toggle"
}
t1.AutoIndex.Ref = t3.Ranch:Toggle({
	Title = "Auto Claim Index Rewards",
	Value = false,
	Callback = function(p121)
		t1.AutoIndex.Value = p121
	end
})
task.spawn(function()
	while true do
		task.wait(3)

		if u22 then
			break
		elseif t1.AutoFeed and t1.AutoFeed.Value then
			pcall(v325)
		end
	end
end)
task.spawn(function()
	while true do
		task.wait(10)

		if u22 then
			break
		end

		if t1.AutoFavorites and t1.AutoFavorites.Value then
			pcall(v326, t2.AutoFavoriteRarity and t2.AutoFavoriteRarity.Value or "Mythic")
		end
	end
end)
task.spawn(function()
	while true do
		task.wait(15)

		if u22 then
			break
		elseif t1.AutoIndex and t1.AutoIndex.Value then
			pcall(v373)
		end
	end
end)
t3.Sell:Section({
	Title = "Sell All Pets (Bulk)"
})
t1.AutoSellPets = {
	Value = false,
	Type = "Toggle"
}
t1.AutoSellPets.Ref = t3.Sell:Toggle({
	Title = "Auto Sell All Pets",
	Value = false,
	Callback = function(p122)
		t1.AutoSellPets.Value = p122
		u375 = p122
		s4 = "bulk"
	end
})
t2.SellInterval = {
	Value = 30,
	Type = "Slider"
}
t2.SellInterval.Ref = t3.Sell:Slider({
	Title = "Auto Sell Interval (s)",
	Step = 5,
	Value = {
		Min = 10,
		Max = 300,
		Default = 30
	},
	Callback = function(p123)
		t2.SellInterval.Value = p123
	end
})
t3.Sell:Button({
	Title = "Sell All Now",
	Callback = function()
		local v644 = u375
		local v645 = s4

		u375 = true
		s4 = "bulk"

		local v646, v647 = v392()

		task.delay(6, function()
			u375 = v644
			s4 = v645
		end)
		v23(v646 and "Sell dialogue triggered" or v647 or "Failed to trigger sell", 3)
	end
})
task.spawn(function()
	while true do
		task.wait(math.max(10, tonumber(t2.SellInterval and t2.SellInterval.Value) or 30))

		if u22 then
			break
		end

		if t1.AutoSellPets and t1.AutoSellPets.Value then
			s4 = "bulk"
			pcall(v392)
		end
	end
end)
t3.Sell:Section({
	Title = "Sell By Rarity"
})
t2.SellRarity = {
	Value = {},
	Type = "Dropdown",
	Multi = true
}

do
	t2.SellRarity.Ref = t3.Sell:Dropdown({
		Title = "Rarity",
		Values = t10,
		Value = {},
		Multi = true,
		AllowNone = true,
		Callback = function(p124)
			t2.SellRarity.Value = p124
		end
	})
end

t1.AutoSellByRarity = {
	Value = false,
	Type = "Toggle"
}
t1.AutoSellByRarity.Ref = t3.Sell:Toggle({
	Title = "Auto Sell By Rarity",
	Value = false,
	Callback = function(p125)
		t1.AutoSellByRarity.Value = p125
	end
})
t3.Sell:Button({
	Title = "Sell By Rarity Now",
	Callback = function()
		local SellRarity = v630("SellRarity")

		task.spawn(function()
			local v649 = v401(function(p126)
				local Rarity = (v37(p126) or {}).Rarity

				return Rarity ~= nil and SellRarity[Rarity] == true
			end, function()
				return true
			end)

			v23(string.format("Sold %d matching pet(s)", v649), 4)
		end)
	end
})
task.spawn(function()
	while true do
		task.wait(20)

		if u22 then
			break
		elseif t1.AutoSellByRarity and t1.AutoSellByRarity.Value then
			local SellRarity = v630("SellRarity")

			pcall(function()
				v401(function(p127)
					local Rarity = (v37(p127) or {}).Rarity

					return Rarity ~= nil and SellRarity[Rarity] == true
				end, function()
					return t1.AutoSellByRarity.Value == true
				end)
			end)
		end
	end
end)
t3.Sell:Section({
	Title = "Sell By Pet Name"
})
t2.SellPetNames = {
	Value = {},
	Type = "Dropdown",
	Multi = true
}

do
	t2.SellPetNames.Ref = t3.Sell:Dropdown({
		Title = "Pet",
		Values = t9,
		Value = {},
		Multi = true,
		AllowNone = true,
		Callback = function(p128)
			t2.SellPetNames.Value = p128
		end
	})
end

t1.AutoSellByName = {
	Value = false,
	Type = "Toggle"
}
t1.AutoSellByName.Ref = t3.Sell:Toggle({
	Title = "Auto Sell By Pet Name",
	Value = false,
	Callback = function(p129)
		t1.AutoSellByName.Value = p129
	end
})
t3.Sell:Button({
	Title = "Sell By Pet Name Now",
	Callback = function()
		local SellPetNames = v630("SellPetNames")

		task.spawn(function()
			local v654 = v401(function(p130)
				return SellPetNames[p130] == true
			end, function()
				return true
			end)

			v23(string.format("Sold %d matching pet(s)", v654), 4)
		end)
	end
})
task.spawn(function()
	while true do
		task.wait(20)

		if u22 then
			break
		end

		if t1.AutoSellByName and t1.AutoSellByName.Value then
			local exitTo

			repeat
				local SellPetNames = v630("SellPetNames")

				pcall(function()
					v401(function(p131)
						return SellPetNames[p131] == true
					end, function()
						return t1.AutoSellByName.Value == true
					end)
				end)
				exitTo = nil

				while true do
					task.wait(20)

					if u22 then
						break
					elseif t1.AutoSellByName and t1.AutoSellByName.Value then
						exitTo = 1

						break
					end
				end
			until exitTo ~= 1

			return
		end
	end
end)
t3.Sell:Section({
	Title = "Sell Below Income Threshold"
})
t2.SellIncomeThreshold = {
	Value = 100,
	Type = "Slider"
}
t2.SellIncomeThreshold.Ref = t3.Sell:Slider({
	Title = "Sell Pets Below This Income",
	Step = 10,
	Value = {
		Min = 0,
		Max = 5000,
		Default = 100
	},
	Callback = function(p132)
		t2.SellIncomeThreshold.Value = p132
	end
})
t1.AutoSellByIncome = {
	Value = false,
	Type = "Toggle"
}

do
	t1.AutoSellByIncome.Ref = t3.Sell:Toggle({
		Title = "Auto Sell Below Threshold",
		Value = false,
		Callback = function(p133)
			t1.AutoSellByIncome.Value = p133
		end
	})
end

t3.Sell:Button({
	Title = "Sell Below Threshold Now",
	Callback = function()
		local Value = t2.SellIncomeThreshold and t2.SellIncomeThreshold.Value

		Value = Value or 100
		task.spawn(function()
			local v658 = v401(function(p134)
				local v659 = v37(p134)
				local v660 = v659 ~= nil

				if v660 then
					v660 = (v659.Income or 0) < Value
				end

				return v660
			end, function()
				return true
			end)

			v23(string.format("Sold %d low-income pet(s)", v658), 4)
		end)
	end
})

do
	task.spawn(function()
		while true do
			task.wait(20)

			if u22 then
				break
			end

			if t1.AutoSellByIncome and t1.AutoSellByIncome.Value then
				local Value = t2.SellIncomeThreshold and t2.SellIncomeThreshold.Value or 100

				pcall(function()
					v401(function(p135)
						local v662 = v37(p135)
						local v663 = v662 ~= nil

						if v663 then
							v663 = (v662.Income or 0) < Value
						end

						return v663
					end, function()
						return t1.AutoSellByIncome.Value == true
					end)
				end)
			end
		end
	end)
end

t3.Shop:Section({
	Title = "Food"
})
t2.ShopFoodName = {
	Value = {},
	Type = "Dropdown",
	Multi = true
}

do
	local function v664()
		local t34 = {}

		for k in pairs(t7) do
			table.insert(t34, k)
		end

		table.sort(t34, function(p136, p137)
			return (t7[p136].Cost or 0) < (t7[p137].Cost or 0)
		end)

		return t34
	end

	t2.ShopFoodName.Ref = t3.Shop:Dropdown({
		Title = "Food Items",
		Values = v664(),
		Value = {},
		Multi = true,
		AllowNone = true,
		Callback = function(p138)
			t2.ShopFoodName.Value = p138
		end
	})
end

t2.ShopFoodInfoParagraph = t3.Shop:Paragraph({
	Title = "Food Info",
	Desc = "Select food items above"
})
task.spawn(function()
	while true do
		task.wait(1)

		if u22 then
			break
		end

		local ShopFoodName = v630("ShopFoodName")

		pcall(function()
			if next(ShopFoodName) then
				local t35 = {}

				for k in pairs(ShopFoodName) do
					local v670 = t7[k]

					if v670 then
						table.insert(t35, k .. " - " .. tostring(v670.Rarity) .. " - Cost: " .. tostring(v670.Cost) .. " - XP: " .. tostring(v670.XP))
					end
				end

				t2.ShopFoodInfoParagraph:SetDesc(table.concat(t35, "\n"))
			else
				t2.ShopFoodInfoParagraph:SetDesc("Select food items above")
			end
		end)
	end
end)
t3.Shop:Button({
	Title = "Buy Selected Food Now",
	Callback = function()
		local ShopFoodName = v630("ShopFoodName")

		if not next(ShopFoodName) then
			v23("Select at least one food item first", 3)

			return
		end

		if not BuyWithCash then
			v23("BuyWithCash remote not found", 3)

			return
		end

		local n13 = 0

		for k in pairs(ShopFoodName) do
			if pcall(function()
				BuyWithCash:FireServer("Food", k)
			end) then
				n13 += 1
			end

			task.wait(0.2)
		end

		v23("Requested " .. n13 .. " food purchase(s)", 3)
	end
})
t1.AutoBuyFood = {
	Value = false,
	Type = "Toggle"
}
t1.AutoBuyFood.Ref = t3.Shop:Toggle({
	Title = "Auto Buy Selected Food",
	Value = false,
	Callback = function(p139)
		t1.AutoBuyFood.Value = p139
	end
})
t2.AutoBuyFoodInterval = {
	Value = 30,
	Type = "Slider"
}
t2.AutoBuyFoodInterval.Ref = t3.Shop:Slider({
	Title = "Auto Buy Interval (s)",
	Step = 5,
	Value = {
		Min = 10,
		Max = 300,
		Default = 30
	},
	Callback = function(p140)
		t2.AutoBuyFoodInterval.Value = p140
	end
})
task.spawn(function()
	while true do
		task.wait(t2.AutoBuyFoodInterval and t2.AutoBuyFoodInterval.Value or 30)

		if u22 then
			break
		end

		if t1.AutoBuyFood and t1.AutoBuyFood.Value and BuyWithCash then
			local ShopFoodName = v630("ShopFoodName")

			for k in pairs(ShopFoodName) do
				pcall(function()
					BuyWithCash:FireServer("Food", k)
				end)
				task.wait(0.2)
			end
		end
	end
end)
t3.Shop:Section({
	Title = "Gears (Radars)"
})
t2.ShopRadarName = {
	Value = {},
	Type = "Dropdown",
	Multi = true
}

do
	local function v676()
		local t36 = {}

		for k in pairs(t8) do
			table.insert(t36, k)
		end

		table.sort(t36, function(p141, p142)
			return (t8[p141].MinLuck or 0) < (t8[p142].MinLuck or 0)
		end)

		return t36
	end

	t2.ShopRadarName.Ref = t3.Shop:Dropdown({
		Title = "Radars",
		Values = v676(),
		Value = {},
		Multi = true,
		AllowNone = true,
		Callback = function(p143)
			t2.ShopRadarName.Value = p143
		end
	})
end

t2.ShopRadarInfoParagraph = t3.Shop:Paragraph({
	Title = "Radar Info",
	Desc = "Select radars above"
})
task.spawn(function()
	local wait = task.wait
	local n14 = 1

	while true do
		wait(n14)

		if u22 then
			break
		end

		local ShopRadarName = v630("ShopRadarName")

		pcall(function()
			if next(ShopRadarName) then
				local t37 = {}

				for k in pairs(ShopRadarName) do
					local v684 = t8[k]

					if v684 then
						local v685 = v684.MaxLuck == math.huge and "Unlimited" or tostring(v684.MaxLuck)

						table.insert(t37, k .. " - Min: " .. tostring(v684.MinLuck) .. " - Max: " .. v685)
					end
				end

				t2.ShopRadarInfoParagraph:SetDesc(table.concat(t37, "\n"))
			else
				t2.ShopRadarInfoParagraph:SetDesc("Select radars above")
			end
		end)
		wait = task.wait
	end
end)
t3.Shop:Button({
	Title = "Buy Selected Radars Now",
	Callback = function()
		local ShopRadarName = v630("ShopRadarName")

		if not next(ShopRadarName) then
			v23("Select at least one radar first", 3)

			return
		end

		if not BuyWithCash then
			v23("BuyWithCash remote not found", 3)

			return
		end

		local n15 = 0

		for k in pairs(ShopRadarName) do
			if pcall(function()
				BuyWithCash:FireServer("Gears", k)
			end) then
				n15 += 1
			end

			task.wait(0.2)
		end

		v23("Requested " .. n15 .. " radar purchase(s)", 3)
	end
})
t1.AutoBuyGear = {
	Value = false,
	Type = "Toggle"
}
t1.AutoBuyGear.Ref = t3.Shop:Toggle({
	Title = "Auto Buy Selected Radars",
	Value = false,
	Callback = function(p144)
		t1.AutoBuyGear.Value = p144
	end
})
t2.AutoBuyGearInterval = {
	Value = 60,
	Type = "Slider"
}
t2.AutoBuyGearInterval.Ref = t3.Shop:Slider({
	Title = "Auto Buy Interval (s)",
	Step = 5,
	Value = {
		Min = 10,
		Max = 600,
		Default = 60
	},
	Callback = function(p145)
		t2.AutoBuyGearInterval.Value = p145
	end
})
task.spawn(function()
	while true do
		local Value = t2.AutoBuyGearInterval and t2.AutoBuyGearInterval.Value

		task.wait(Value or 60)

		if u22 then
			break
		end

		if t1.AutoBuyGear and t1.AutoBuyGear.Value and BuyWithCash then
			local ShopRadarName = v630("ShopRadarName")

			for k in pairs(ShopRadarName) do
				pcall(function()
					BuyWithCash:FireServer("Gears", k)
				end)
				task.wait(0.2)
			end
		end
	end
end)
t3.Esp:Section({
	Title = "ESP"
})
t1.GlobalESP = {
	Value = false,
	Type = "Toggle"
}
t1.GlobalESP.Ref = t3.Esp:Toggle({
	Title = "Global ESP",
	Value = false,
	Callback = function(p146)
		t1.GlobalESP.Value = p146
		neoxRideAPetState.Flags.GlobalESP = p146
		v249(p146)
	end
})
t3.Esp:Section({
	Title = "Egg Selection"
})
t2.EspEggs = {
	Value = {},
	Type = "Dropdown",
	Multi = true
}
t2.EspEggs.Ref = t3.Esp:Dropdown({
	Title = "Only ESP These Egg Types (empty = show all)",
	Values = {},
	Value = {},
	Multi = true,
	AllowNone = true,
	Callback = function(p147)
		t2.EspEggs.Value = p147

		for k in pairs(t23) do
			t23[k] = nil
		end

		if typeof(p147) == "table" then
			for k, v in pairs(p147) do
				if v == true then
					t23[k] = true
				elseif typeof(k) == "number" and typeof(v) == "string" then
					t23[v] = true
				end
			end
		end

		v246()
	end
})
t3.Esp:Section({
	Title = "Mutations"
})
t1.EspMutatedOnly = {
	Value = false,
	Type = "Toggle"
}
t1.EspMutatedOnly.Ref = t3.Esp:Toggle({
	Title = "Only ESP Mutated Eggs",
	Value = false,
	Callback = function(p148)
		t1.EspMutatedOnly.Value = p148
		t19.EspOnly = p148
		v246()
	end
})
t1.EspMutationColor = {
	Value = true,
	Type = "Toggle"
}
t1.EspMutationColor.Ref = t3.Esp:Toggle({
	Title = "Color ESP By Mutation",
	Value = true,
	Callback = function(p149)
		t1.EspMutationColor.Value = p149
		t19.EspColorPriority = p149
		v246()
	end
})
t2.MutationFilter = {
	Value = {},
	Type = "Dropdown",
	Multi = true
}

do
	t2.MutationFilter.Ref = t3.Esp:Dropdown({
		Title = "Specific Mutations (empty = any)",
		Values = t19.AllNames,
		Value = {},
		Multi = true,
		AllowNone = true,
		Callback = function(p150)
			t2.MutationFilter.Value = p150
			t19.SetSelectedFromOption(p150)
			v246()
		end
	})
end

local function v695()
	if not RenderedEggs then
		return
	end

	local t38 = {}
	local t39 = {}

	for _, child in ipairs(RenderedEggs:GetChildren()) do
		if (child:IsA("Model") or child:IsA("BasePart")) and not t38[child.Name] then
			t38[child.Name] = true
			table.insert(t39, child.Name)
		end
	end

	table.sort(t39, function(p151, p152)
		return p151:lower() < p152:lower()
	end)
	pcall(function()
		t2.EspEggs.Ref:Refresh(t39)
	end)
end
local function v700()
	if not RenderedEggs then
		return
	end

	local t40 = {}
	local t41 = {}

	for _, child in ipairs(RenderedEggs:GetChildren()) do
		if (child:IsA("Model") or child:IsA("BasePart")) and not t40[child.Name] then
			t40[child.Name] = true
			table.insert(t41, child.Name)
		end
	end

	table.sort(t41, function(p153, p154)
		return p153:lower() < p154:lower()
	end)
	pcall(function()
		t2.EspEggs.Ref:Refresh(t41)
	end)
end

task.spawn(function()
	while true do
		task.wait(3)

		if u22 then
			break
		end

		pcall(v700)
	end
end)
t3.Esp:Button({
	Title = "Clear Selection (Show All)",
	Callback = function()
		for k in pairs(t23) do
			t23[k] = nil
		end

		t2.EspEggs.Value = {}
		pcall(function()
			t2.EspEggs.Ref:Select({})
		end)
		v246()
		v23("ESP selection cleared, showing all eggs", 3)
	end
})
t3.Teleport:Section({
	Title = "Egg Teleport"
})

do
	t3.Teleport:Button({
		Title = "TP Home",
		Callback = function()
			if v306() then
				v23(s3 == "AutoFarm" and "Moved to home" or "Teleported to home", 3)
			else
				v23("Your plot was not found", 3)
			end
		end
	})
end

t3.Teleport:Keybind({
	Title = "TP Home Keybind",
	Value = "T",
	Callback = function(p155)
		local v706 = Enum.KeyCode[p155]

		if v706 then
			T = v706
		end
	end
})
t3.Teleport:Section({
	Title = "Player Teleport"
})
t2.SelectedPlayer = {
	Value = "",
	Type = "Dropdown",
	Multi = false
}
t2.SelectedPlayer.Ref = t3.Teleport:Dropdown({
	Title = "Select Player",
	Values = {},
	Value = "",
	Multi = false,
	Callback = function(p156)
		t2.SelectedPlayer.Value = p156
		u79 = p156
	end
})

local function v707()
	local t42 = {}

	for _, v in ipairs(v472()) do
		table.insert(t42, v.Name)
	end

	pcall(function()
		t2.SelectedPlayer.Ref:Refresh(t42)
	end)

	if u79 and not table.find(t42, u79) then
		u79 = t42[1]

		if u79 then
			t2.SelectedPlayer.Value = u79
			pcall(function()
				t2.SelectedPlayer.Ref:Select(u79)
			end)
		end
	end
end

t3.Teleport:Button({
	Title = "Teleport to Player",
	Callback = function()
		local v711 = v482(u79)

		if not v711 then
			v23("No valid player selected", 3)

			return
		end

		local v712, v713 = v485(v711)

		if v712 then
			v23("Teleported to " .. v711.Name, 3)
		else
			v23(v713 or "Failed", 3)
		end
	end
})
t3.Teleport:Button({
	Title = "Refresh Player List",
	Callback = function()
		v707()
		v23("Player list refreshed", 3)
	end
})

do
	table.insert(neoxRideAPetState.Connections, Players.PlayerAdded:Connect(function()
		task.defer(v707)
	end))
end

table.insert(neoxRideAPetState.Connections, Players.PlayerRemoving:Connect(function()
	task.defer(v707)
end))
t3.Webhook:Section({
	Title = "Webhook Setup"
})
t2.WebhookURL = {
	Value = "",
	Type = "Input"
}
t2.WebhookURL.Ref = t3.Webhook:Input({
	Title = "Discord Webhook URL",
	Value = "",
	Placeholder = "https://discord.com/api/webhooks/...",
	Callback = function(p157)
		t2.WebhookURL.Value = p157
		t20.URL = p157
	end
})
t3.Webhook:Button({
	Title = "Send Test Webhook",
	Callback = function()
		v23(t20.Send("NEOX HUB Test", "Webhook is working correctly.", "8323327") and "Test webhook sent" or "Webhook failed - check URL or executor http support", 4)
	end
})
t3.Webhook:Section({
	Title = "Notify On Egg Spawn"
})
t1.WebhookSpawnEnabled = {
	Value = false,
	Type = "Toggle"
}

do
	t1.WebhookSpawnEnabled.Ref = t3.Webhook:Toggle({
		Title = "Enable Spawn Notifications",
		Value = false,
		Callback = function(p158)
			t1.WebhookSpawnEnabled.Value = p158
			t20.SpawnEnabled = p158
		end
	})
end

t1.WebhookSpawnMutatedOnly = {
	Value = false,
	Type = "Toggle"
}
t1.WebhookSpawnMutatedOnly.Ref = t3.Webhook:Toggle({
	Title = "Only Notify Mutated Eggs",
	Value = false,
	Callback = function(p159)
		t1.WebhookSpawnMutatedOnly.Value = p159
		t20.SpawnMutatedOnly = p159
	end
})
t2.WebhookSpawnRarities = {
	Value = {},
	Type = "Dropdown",
	Multi = true
}
t2.WebhookSpawnRarities.Ref = t3.Webhook:Dropdown({
	Title = "Notify Rarities (Spawn)",
	Values = t10,
	Value = {},
	Multi = true,
	AllowNone = true,
	Callback = function(p160)
		t2.WebhookSpawnRarities.Value = p160

		for k in pairs(t20.SpawnRarities) do
			t20.SpawnRarities[k] = nil
		end

		if typeof(p160) == "table" then
			for k, v in pairs(p160) do
				if v == true then
					t20.SpawnRarities[k] = true
				elseif typeof(k) == "number" and typeof(v) == "string" then
					t20.SpawnRarities[v] = true
				end
			end
		end
	end
})
t3.Webhook:Section({
	Title = "Notify On Inventory"
})
t1.WebhookInventoryEnabled = {
	Value = false,
	Type = "Toggle"
}
t1.WebhookInventoryEnabled.Ref = t3.Webhook:Toggle({
	Title = "Enable Inventory Notifications",
	Value = false,
	Callback = function(p161)
		t1.WebhookInventoryEnabled.Value = p161
		t20.InventoryEnabled = p161
	end
})
t2.WebhookInventoryRarities = {
	Value = {},
	Type = "Dropdown",
	Multi = true
}
t2.WebhookInventoryRarities.Ref = t3.Webhook:Dropdown({
	Title = "Notify Rarities (Inventory)",
	Values = t10,
	Value = {},
	Multi = true,
	AllowNone = true,
	Callback = function(p162)
		t2.WebhookInventoryRarities.Value = p162

		for k in pairs(t20.InventoryRarities) do
			t20.InventoryRarities[k] = nil
		end

		if typeof(p162) == "table" then
			for k, v in pairs(p162) do
				if v == true then
					t20.InventoryRarities[k] = true
				elseif typeof(k) == "number" and typeof(v) == "string" then
					t20.InventoryRarities[v] = true
				end
			end
		end
	end
})
t3.Settings:Section({
	Title = "Bypasses"
})
t1.BypassPause = {
	Value = true,
	Type = "Toggle"
}
t1.BypassPause.Ref = t3.Settings:Toggle({
	Title = "Bypass Gameplay Paused",
	Value = true,
	Callback = function(p163)
		t1.BypassPause.Value = p163
		neoxRideAPetState.Flags.BypassPause = p163
		v152(p163)
	end
})
t1.NoclipToggle = {
	Value = false,
	Type = "Toggle"
}

do
	t1.NoclipToggle.Ref = t3.Settings:Toggle({
		Title = "Noclip (sticky)",
		Value = false,
		Callback = function(p164)
			t1.NoclipToggle.Value = p164
			neoxRideAPetState.Flags.NoclipToggle = p164
			v140(p164)
		end
	})
end

t3.Settings:Section({
	Title = "Fly"
})
t1.FlyMode = {
	Value = false,
	Type = "Toggle"
}

do
	t1.FlyMode.Ref = t3.Settings:Toggle({
		Title = "Fly Mode (WASD + Space/Ctrl)",
		Value = false,
		Callback = function(p165)
			t1.FlyMode.Value = p165

			if p165 then
				v149()
			else
				v148()
			end
		end
	})
end

t2.FlySpeed = {
	Value = 60,
	Type = "Slider"
}
t2.FlySpeed.Ref = t3.Settings:Slider({
	Title = "Fly Speed",
	Step = 5,
	Value = {
		Min = 10,
		Max = 300,
		Default = 60
	},
	Callback = function(p166)
		t2.FlySpeed.Value = p166
		n2 = p166
	end
})
t3.Settings:Section({
	Title = "Travel Speed"
})
t1.FarmTravelEnabled = {
	Value = false,
	Type = "Toggle"
}

do
	t1.FarmTravelEnabled.Ref = t3.Settings:Toggle({
		Title = "Enable Travel Speed",
		Value = false,
		Callback = function(p167)
			t1.FarmTravelEnabled.Value = p167
			neoxRideAPetState.WalkSpeed.Enabled = p167
			neoxRideAPetState.Flags.WalkSpeedEnabled = p167
			neoxRideAPetState.Status.WalkSpeed = p167 and "On" or "Off"

			if p167 then
				v130()
			else
				v126()
			end

			if t1.WalkSpeedEnabled and t1.WalkSpeedEnabled.Value ~= p167 then
				t1.WalkSpeedEnabled.Value = p167
				pcall(function()
					t1.WalkSpeedEnabled.Ref:Set(p167)
				end)
			end
		end
	})
end

t2.FarmTravelSlider = {
	Value = 16,
	Type = "Slider"
}
t2.FarmTravelSlider.Ref = t3.Settings:Slider({
	Title = "Travel Speed (studs/s)",
	Step = 1,
	Value = {
		Min = 16,
		Max = 400,
		Default = 16
	},
	Callback = function(p168)
		t2.FarmTravelSlider.Value = p168
		neoxRideAPetState.WalkSpeed.Value = p168

		if neoxRideAPetState.WalkSpeed.Enabled then
			v130()
		end

		if t2.WalkSpeedValue and t2.WalkSpeedValue.Value ~= p168 then
			t2.WalkSpeedValue.Value = p168
			pcall(function()
				t2.WalkSpeedValue.Ref:Set(p168)
			end)
		end
	end
})
t2.MaxStepPerTick = {
	Value = 50,
	Type = "Slider"
}
t2.MaxStepPerTick.Ref = t3.Settings:Slider({
	Title = "Max Step Per Tick (Anti-Cheat)",
	Step = 1,
	Value = {
		Min = 1,
		Max = 100,
		Default = 50
	},
	Callback = function(p169)
		t2.MaxStepPerTick.Value = p169
		t4.MaxStepPerTick = p169
	end
})
t3.Settings:Section({
	Title = "Movement (WalkSpeed)"
})
t1.WalkSpeedEnabled = {
	Value = false,
	Type = "Toggle"
}

do
	t1.WalkSpeedEnabled.Ref = t3.Settings:Toggle({
		Title = "Enable WalkSpeed",
		Value = false,
		Callback = function(p170)
			t1.WalkSpeedEnabled.Value = p170
			neoxRideAPetState.WalkSpeed.Enabled = p170
			neoxRideAPetState.Flags.WalkSpeedEnabled = p170
			neoxRideAPetState.Status.WalkSpeed = p170 and "On" or "Off"

			if p170 then
				v130()
			else
				v126()
			end

			if t1.FarmTravelEnabled and t1.FarmTravelEnabled.Value ~= p170 then
				t1.FarmTravelEnabled.Value = p170
				pcall(function()
					t1.FarmTravelEnabled.Ref:Set(p170)
				end)
			end
		end
	})
end

t2.WalkSpeedValue = {
	Value = 16,
	Type = "Slider"
}
t2.WalkSpeedValue.Ref = t3.Settings:Slider({
	Title = "WalkSpeed",
	Step = 1,
	Value = {
		Min = 16,
		Max = 500,
		Default = 16
	},
	Callback = function(p171)
		t2.WalkSpeedValue.Value = p171
		neoxRideAPetState.WalkSpeed.Value = p171

		if neoxRideAPetState.WalkSpeed.Enabled then
			v130()
		end

		if t2.FarmTravelSlider and t2.FarmTravelSlider.Value ~= p171 then
			t2.FarmTravelSlider.Value = p171
			pcall(function()
				t2.FarmTravelSlider.Ref:Set(p171)
			end)
		end
	end
})
t3.Settings:Button({
	Title = "Reset WalkSpeed",
	Callback = function()
		if t1.WalkSpeedEnabled then
			t1.WalkSpeedEnabled.Value = false
			pcall(function()
				t1.WalkSpeedEnabled.Ref:Set(false)
			end)
		end

		if t1.FarmTravelEnabled then
			t1.FarmTravelEnabled.Value = false
			pcall(function()
				t1.FarmTravelEnabled.Ref:Set(false)
			end)
		end

		neoxRideAPetState.WalkSpeed.Enabled = false
		neoxRideAPetState.Flags.WalkSpeedEnabled = false
		neoxRideAPetState.WalkSpeed.Value = 16
		v126()
	end
})
t3.Settings:Section({
	Title = "Menu"
})
t1.AntiAFK = {
	Value = true,
	Type = "Toggle"
}

do
	t1.AntiAFK.Ref = t3.Settings:Toggle({
		Title = "Anti-AFK",
		Value = true,
		Callback = function(p172)
			t1.AntiAFK.Value = p172
		end
	})
end

t3.Settings:Button({
	Title = "Stop All",
	Callback = v493
})
t3.Settings:Button({
	Title = "Unload",
	Callback = function()
		task.defer(function()
			neoxRideAPetState.Unload()
		end)
	end
})
t3.Misc:Section({
	Title = "Performance"
})
t2.FpsCap = {
	Value = 240,
	Type = "Slider"
}
t2.FpsCap.Ref = t3.Misc:Slider({
	Title = "FPS Cap (0 = unlimited)",
	Step = 10,
	Value = {
		Min = 0,
		Max = 360,
		Default = 240
	},
	Callback = function(p173)
		t2.FpsCap.Value = p173

		local setfpscap_ = type(setfpscap) == "function" and setfpscap or type(setfps) == "function" and setfps or nil

		if setfpscap_ then
			pcall(setfpscap_, p173)
			neoxRideAPetState.Status.FpsCap = p173 == 0 and "Unlimited" or tostring(p173)
		else
			neoxRideAPetState.Status.FpsCap = "unsupported"
		end
	end
})
t3.Misc:Button({
	Title = "Unlock FPS (cap = 0)",
	Callback = function()
		local setfpscap_ = type(setfpscap) == "function" and setfpscap or type(setfps) == "function" and setfps or nil

		if setfpscap_ then
			pcall(setfpscap_, 0)
			neoxRideAPetState.Status.FpsCap = "Unlimited"

			if t2.FpsCap then
				t2.FpsCap.Value = 0
				pcall(function()
					t2.FpsCap.Ref:Set(0)
				end)
			end
		end
	end
})
table.insert(neoxRideAPetState.Connections, UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if u22 then
		return
	end

	if gameProcessed then
		return
	end

	if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == T then
		v306()
	end
end))
table.insert(neoxRideAPetState.Threads, task.spawn(function()
	while neoxRideAPetState.Alive do
		if u65 then
			for k, v in pairs(t18) do
				if k and k.Parent and v.NameBillboard and v.NameBillboard.Enabled then
					v209(k)
				end
			end
		end

		task.wait(0.3)
	end
end))

do
	local function v724()
		for _, child in ipairs(RenderedEggs:GetChildren()) do
			v211(child)
		end

		table.insert(neoxRideAPetState.Connections, RenderedEggs.ChildAdded:Connect(function(child)
			t17[child] = nil
			neoxRideAPetState.AutoFarmRetry[child] = nil
			task.wait(0.05)
			v211(child)

			if neoxRideAPetState.NoclipActive then
				for _, descendant in ipairs(child:GetDescendants()) do
					if descendant:IsA("BasePart") and descendant.CanCollide then
						pcall(function()
							descendant.CanCollide = false
						end)
					end
				end
			end

			if t20.SpawnEnabled then
				pcall(function()
					local v729 = v60(child.Name)
					local v730, v731 = t19.Get(child)

					t20.NotifySpawn(child.Name, v729 and v729.Rarity or "Unknown", v730, v731)
				end)
			end
		end))
		table.insert(neoxRideAPetState.Connections, RenderedEggs.ChildRemoved:Connect(function(child)
			t17[child] = nil
			neoxRideAPetState.AutoFarmRetry[child] = nil
			v250(child)
		end))
		v695()
	end

	pcall(function()
		local Backpack = LocalPlayer:WaitForChild("Backpack", 10)

		if Backpack then
			table.insert(neoxRideAPetState.Connections, Backpack.ChildAdded:Connect(function(child)
				if not t20.InventoryEnabled then
					return
				end

				task.wait(0.1)

				if child:HasTag("Egg") then
					local v733 = v60(child.Name)

					t20.NotifyInventory(child.Name, v733 and v733.Rarity or "Unknown", "Egg")
				elseif child:HasTag("Pet") then
					local attribute = child:GetAttribute("PetName")
					local Rarity = attribute

					if Rarity then
						Rarity = (v37(attribute) or {}).Rarity
					end

					t20.NotifyInventory(attribute or child.Name, Rarity or "Unknown", "Pet")
				end
			end))
		end
	end)

	if RenderedEggs then
		v724()
	else
		task.spawn(function()
			while neoxRideAPetState.Alive and not u22 do
				if RenderedEggs then
					break
				end

				RenderedEggs = Workspace:FindFirstChild("RenderedEggs")

				if RenderedEggs then
					v724()
					v23("RenderedEggs found, ESP and Farm lists are now live.", 4)

					break
				end

				task.wait(1)
			end
		end)
	end
end

do
	pcall(function()
		v24:OnDestroy(function()
			u22 = true
			neoxRideAPetState.Alive = false
		end)
	end)
end

do
	local function v736()
		pcall(function()
			local Character = LocalPlayer.Character
			local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

			if Humanoid then
				Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
				Humanoid.Jump = true
			end

			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end)
	end

	LocalPlayer.Idled:Connect(function()
		if u22 then
			return
		end

		if t1.AntiAFK and t1.AntiAFK.Value then
			v736()
		end
	end)
	task.spawn(function()
		while true do
			task.wait(240)

			if u22 then
				break
			elseif t1.AntiAFK and t1.AntiAFK.Value then
				v736()
			end
		end
	end)
end

v695()
v707()
pcall(v152, true)

if not ActiveEggs then
	v23("Warning: ActiveEggs not found, grab will use fallback method", 6)
end

if not EggPickup then
	v23("Warning: EggPickup remote not found, grab will use fallback method", 6)
end

v74("System ready")
neoxRideAPetState.Ready = true