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

if game.GameId ~= 10684750879 then
	game:GetService("Players").LocalPlayer:Kick("NEOX HUB: this script is for +1 Loot To Forge only")

	return
end

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local StarterGui = game:GetService("StarterGui")
local LocalPlayer = Players.LocalPlayer

local function v14()
	local Players2 = game:GetService("Players")
	local RunService2 = game:GetService("RunService")
	local UserInputService2 = game:GetService("UserInputService")
	local HttpService2 = game:GetService("HttpService")
	local LocalPlayer2 = Players2.LocalPlayer
	local ok, result = pcall(function()
		return getgenv()
	end)
	local _G_ = ok and type(result) == "table" and result or _G

	if type(_G_.NEOX_LTF_Unload) == "function" then
		pcall(_G_.NEOX_LTF_Unload)
	end

	local t1 = {
		TITLE = "NEOX HUB - +1 Loot To Forge",
		LOGO = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150",
		DIR = "NEOX HUB/+1 Loot To Forge",
		Registry = {},
		Toggles = {},
		pickers = {},
		connections = {},
		unloadHooks = {},
		alerts = true,
		alive = true
	}
	local v24 = typeof(readfile) == "function" and typeof(writefile) == "function" and typeof(isfile) == "function" and typeof(isfolder) == "function"

	v24 = v24 and typeof(makefolder) == "function"

	local function v25(p1)
		if v24 then
			pcall(function()
				if not isfolder("NeoxHub") then
					makefolder("NeoxHub")
				end

				writefile("NeoxHub/WindUI.lua", p1)
			end)

			return
		end
	end
	local function v26(p2)
		if type(p2) == "string" then
			if not (#p2 < 10000) then
				local chunk = loadstring(p2)

				if not chunk then
					return nil
				end

				local ok2, result2 = pcall(chunk)

				return ok2 and type(result2) == "table" and type(result2.CreateWindow) == "function" and result2 or nil
			end
		end

		return nil
	end

	local lua

	if v24 then
		pcall(function()
			if isfile("NeoxHub/WindUI.lua") then
				lua = readfile("NeoxHub/WindUI.lua")
			end
		end)
	end

	local v31 = v26(lua)

	if v31 then
		task.spawn(function()
			task.wait(15)

			local ok2, result2 = pcall(function()
				return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
			end)

			if ok2 and type(result2) == "string" and #result2 > 10000 and result2 ~= lua then
				v25(result2)
			end
		end)
	else
		local v34

		for i = 1, 4 do
			local ok2, result2 = pcall(function()
				return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
			end)
			local v38 = ok2 and v26(result2)

			v38 = v38 or nil

			if v38 then
				v31 = v38
				v25(result2)

				break
			else
				v34 = ok2 and "bad source" or result2

				if i < 4 then
					task.wait(2)
				end
			end
		end

		if not v31 then
			error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v34), 0)
		end
	end

	t1.WindUI = v31
	pcall(function()
		v31:AddTheme({
			Name = "NEOX",
			Background = Color3.fromHex("#0f0f1a"),
			Dialog = Color3.fromHex("#161624"),
			Accent = Color3.fromHex("#7c3aed"),
			Outline = Color3.fromHex("#7c3aed"),
			Button = Color3.fromHex("#3b2f6e"),
			Text = Color3.fromHex("#f0eeff"),
			Placeholder = Color3.fromHex("#9d8ec7"),
			Icon = Color3.fromHex("#c4b5fd"),
			Slider = Color3.fromHex("#7c3aed"),
			SectionBoxBackground = Color3.fromHex("#c4b5fd"),
			SectionBoxBackgroundTransparency = 0.96,
			SectionBoxBorder = Color3.fromHex("#7c3aed"),
			SectionExpandIcon = Color3.fromHex("#c4b5fd")
		})
	end)

	local t2 = {
		{
			"Home",
			"house"
		},
		{
			"Auto Farm",
			"bot",
			"Farming"
		},
		{
			"Battle",
			"swords",
			"Farming"
		},
		{
			"Forging",
			"hammer",
			"Farming"
		},
		{
			"Equipment",
			"shield",
			"Farming"
		},
		{
			"Pets",
			"paw-print",
			"Farming"
		},
		{
			"Upgrades",
			"trending-up",
			"Growth"
		},
		{
			"Tower & Season",
			"castle",
			"Growth"
		},
		{
			"Spawner",
			"sparkles",
			"Growth"
		},
		{
			"Character",
			"user",
			"Hub"
		},
		{
			"Misc",
			"wrench",
			"Hub"
		},
		{
			"Config",
			"save",
			"Hub"
		},
		{
			"Settings",
			"settings",
			"Hub"
		}
	}
	local t3 = {
		Status = {
			"Auto Farm",
			"Live Progress"
		},
		Kaitun = {
			"Auto Farm",
			"Full Auto"
		},
		Rewards = {
			"Auto Farm",
			"Rewards & Codes"
		},
		["Dual Form"] = {
			"Equipment",
			"Dual Form Gear"
		},
		["Max Gear"] = {
			"Equipment",
			"Gear Maxer"
		},
		Equip = {
			"Equipment",
			"Equip & Enhance"
		},
		["Auto Sell"] = {
			"Equipment",
			"Gear Selling"
		},
		Filters = {
			"Equipment",
			"Sell Filters"
		},
		Stage = {
			"Battle",
			"Stage Farm"
		},
		Combat = {
			"Battle",
			"Map Aura"
		},
		["World Boss"] = {
			"Battle",
			"World Boss Farm"
		},
		Index = {
			"Forging",
			"Index Hunter"
		},
		Forge = {
			"Forging",
			"Forge Station"
		},
		["Ore Usage"] = {
			"Forging",
			"Ore Settings"
		},
		Training = {
			"Upgrades",
			"Training & Rebirth"
		},
		Upgrades = {
			"Upgrades",
			"Upgrade Shop"
		},
		Tower = {
			"Tower & Season",
			"Tower Loot"
		},
		Season = {
			"Tower & Season",
			"Season Pass"
		},
		["Token Shop"] = {
			"Tower & Season",
			"Mystery Token Shop"
		},
		["Ore & Loot Spawner"] = {
			"Spawner",
			"Item Farmer"
		},
		["Season Coins & Tower"] = {
			"Spawner",
			"Coins & Stones"
		},
		Potions = {
			"Spawner",
			"Potion Buffs"
		},
		["Target Gear"] = {
			"Spawner",
			"Gear Forger"
		},
		["Egg Hatchery & Farm"] = {
			"Pets",
			"Egg Hatching"
		},
		["Pet Bag Cleanup"] = {
			"Pets",
			"Bag Cleaner"
		},
		["Pet Loadout & Feeding"] = {
			"Pets",
			"Equip & Feed"
		},
		["Pet Expedition"] = {
			"Pets",
			"Expeditions"
		},
		["Target Pet Hunt & Auto-Hatch"] = {
			"Pets",
			"Pet Hunter"
		},
		Race = {
			"Character",
			"Race Roller"
		},
		Movement = {
			"Character",
			"Movement Tools"
		},
		Survival = {
			"Character",
			"Protection"
		},
		Performance = {
			"Settings",
			"Task Engine"
		},
		Session = {
			"Misc",
			"Server Tools"
		},
		Position = {
			"Misc",
			"Saved Spot"
		}
	}
	local t4 = {
		["Kaitun (All-in-one)"] = "Full Auto Farm (Everything)",
		["Claim Now"] = "Claim All Rewards",
		["Claim Check-In Now"] = "Claim Check-In Rewards",
		["Redeem All Codes"] = "Redeem Every Code",
		["Enhance Target"] = "Target Enhance Level",
		["Runes To Use"] = "Allowed Runes (None = All)",
		["Equip Now"] = "Equip Strongest Gear",
		["Enhance Slot"] = "Slot To Enhance",
		["Enhance To Target"] = "Enhance Slot To Target",
		["Target Filter"] = "Aura Targets (None = All)",
		["Attack Burst (Hits/Tick)"] = "Hits Per Tick",
		["Attack Interval"] = "Hit Delay",
		["Exit Fight Now"] = "Leave Current Fight",
		["Get Selected"] = "Forge This Item",
		["Collect All Ores"] = "Collect Every Ore Type",
		["Claim Rewards"] = "Claim Index Rewards",
		["Target Gear"] = "Gear To Forge (None = Great Weapon)",
		["Forge Now"] = "Forge Once Now",
		["Forges Per Round"] = "Forges Per Cycle",
		["Sell All Now"] = "Sell Matching Gear Now",
		["Rebirth Now"] = "Rebirth Once",
		["Buy Upgrade Now"] = "Buy Selected Upgrades Now",
		["Exit Tower Now"] = "Leave Tower",
		["Season Now"] = "Run Season Tasks Now",
		["Shop Items To Buy"] = "Season Shop Items",
		["Spawn Selected Item (Turbo)"] = "Farm Selected Item",
		["INSANE Farm Tier 40-48 God Ores"] = "Mass Farm God Ores (Tier 40-48)",
		["INSANE Farm Pet Eggs & Fruits (Burst)"] = "Mass Farm Eggs & Fruits",
		["INSANE Farm Enhance Stones"] = "Mass Farm Enhance Stones",
		["INSANE Stream All Drops (Burst)"] = "Mass Farm Every Drop",
		["Farm 50,000 Season Coins"] = "Farm Season Coins To Goal",
		["Farm Rare Enhance Stones (Tier 2)"] = "Farm Tier 2 Enhance Stones",
		["Extend All Buff Times"] = "Extend Every Potion Buff",
		Type = "Gear Type",
		Gear = "Gear Piece",
		["Forge Target Gear"] = "Forge Chosen Gear",
		["Forge Set"] = "Forge Best Set",
		["1-Click Forge & Max Full God Set"] = "Forge & Max God Set (1 Click)",
		["Buy Exclusive Gear"] = "Buy Season Exclusive Gear",
		["Buy These Goods (Empty = All)"] = "Goods To Buy (None = All)",
		["Buy All Now"] = "Buy Token Goods Now",
		["Open Ready Eggs Now"] = "Open Hatched Eggs",
		["Farm & Fill Crown Eggs (Egg2)"] = "Farm & Incubate Crown Eggs",
		["Refill 20 Eggs & Fruits Burst"] = "Quick Refill Eggs & Fruits",
		["Delete Pet Rarities"] = "Pet Rarities To Delete",
		["Clean Pet & Egg Bag Now"] = "Clean Bag Now",
		["Equip Best Pets Now"] = "Equip Strongest Pets",
		["Feed Pet Once"] = "Feed Top Pet Once",
		["Feed All Pets to Max Level Now"] = "Feed All Pets To Max",
		["Deploy & Claim Now"] = "Send Expeditions & Claim",
		["Farm & Incubate Target Egg Now"] = "Farm Wanted Pet Egg Now",
		["Lock All High-Tier Pets"] = "Lock Rare Pets",
		["Target Races"] = "Wanted Races",
		["Or Any Race Of"] = "Or Minimum Rarity",
		["Target Stars"] = "Minimum Stars",
		["Roll Slot"] = "Slot To Roll (None = Equipped)",
		["Switch Now"] = "Equip Rarest Race",
		["Walk Speed"] = "Speed Value",
		["Retry Stopped Features"] = "Restart Stopped Features",
		["Rejoin Now"] = "Rejoin Server",
		["Hop To Emptiest Server"] = "Join Emptiest Server",
		["Save Position"] = "Save Current Spot",
		["Go Back"] = "Return To Saved Spot",
		["Auto Claim"] = "Auto Claim Rewards",
		["Auto 30-Day Check-In"] = "Auto Daily Check-In",
		["Max Gear"] = "Auto Max Gear",
		["Forge gear automatically"] = "Skip Forging New Gear",
		["Equip runes automatically"] = "Skip Rune Upgrades",
		["Enhance automatically"] = "Skip Enhancing",
		["Auto Equip"] = "Auto Equip Best Gear",
		Stage = "Farm Stage (None = Best)",
		["Auto Battle"] = "Auto Clear Stage",
		["Auto Collect Ore"] = "Auto Stage Ore Farm",
		["Ore Rarity Filter"] = "Ore Rarities To Keep (None = All)",
		["Kill Aura"] = "Kill Aura (Whole Map)",
		["Targets Per Sweep"] = "Enemies Per Sweep",
		["Critical Hits"] = "Normal Hits Only",
		["Auto Collect Drops"] = "Leave Drops On Ground",
		["Include Ore Bosses"] = "Ignore Ore Bosses",
		["Kill Ore Boss"] = "Auto Kill Ore Bosses",
		["Auto World Boss"] = "Auto Farm World Boss",
		["Auto Take Reward Card"] = "Skip Reward Cards",
		["Boss Server Hop"] = "World Boss Server Hop",
		["Wait If Boss Within"] = "Stay If Boss Spawns Within (min)",
		["Index Types"] = "Index Gear Types (None = All)",
		["Missing Item"] = "Missing Index Item",
		["Auto Complete Index"] = "Auto Finish Index",
		["Ore To Use"] = "Forge Ore (None = Owned Ores)",
		["Auto Forge"] = "Auto Forge Gear",
		["Sell worse gear right away"] = "Sell Weaker Results",
		["Spend High Tier Ore First"] = "Use Best Ore First",
		["Forge Ore Rarity"] = "Forge Ore Rarities (None = All)",
		["Keep Per Ore"] = "Ore Reserve (Each)",
		["Auto Sell"] = "Auto Sell Gear",
		["Sell Item Types"] = "Gear Types To Sell (None = All)",
		["Sell Rarity Filter"] = "Rarities To Sell (None = All)",
		["Keep Per Item"] = "Copies To Keep (Each)",
		["Auto Train"] = "Auto Train Best Area",
		["Auto Click"] = "Auto Train Clicks",
		["Auto Rebirth"] = "Auto Rebirth When Ready",
		["Upgrades To Buy"] = "Upgrade Picks (None = All)",
		["Auto Buy Upgrades"] = "Auto Buy Selected Upgrades",
		["Auto Farm Tower"] = "Auto Tower Loot",
		["Auto Season"] = "Auto Season Pass",
		["Auto Spin Tickets"] = "Save Season Tickets",
		["Spins Per Cycle"] = "Spins Per Round",
		["Continuous Insane Turbo Spawner"] = "Nonstop Item Farm",
		["Ore / Item / Pet"] = "Item To Farm",
		Amount = "Farm Amount",
		["Coins Target"] = "Season Coin Goal",
		["Potion Amount"] = "Potions To Use",
		Copies = "Gear Copies",
		["Auto Mystery Shop"] = "Auto Token Shop",
		["Auto Reveal Cards"] = "Don't Reveal Cards",
		["Skip Owned Goods"] = "Also Buy Goods I Own",
		["Auto Hatch When Ready"] = "Auto Hatch Eggs",
		["Hatch Rare Eggs First"] = "Hatch In Any Order",
		["Skip Egg Cutscene"] = "Show Hatch Animation",
		["Auto Clean Pet & Egg Bag"] = "Auto Clean Pet Bag",
		["Keep Top Pets"] = "Top Pets To Protect",
		["Trim Excess Unhatched Eggs"] = "Delete Extra Eggs",
		["Keep Per Egg Type"] = "Eggs To Keep (Each)",
		["Auto Equip Pets"] = "Auto Equip Best Pets",
		["Auto Feed Fruits"] = "Auto Feed Pets",
		["Auto Deploy & Claim Rewards"] = "Auto Expeditions",
		["Target Pet"] = "Wanted Pet",
		["Target Copies"] = "Wanted Copies",
		["Auto Chase Target Pet"] = "Auto Hunt Wanted Pet",
		["Auto Lock Target Pet"] = "Don't Lock Wanted Pet",
		["Auto Roll Race"] = "Auto Race Roll",
		["Buy Rolls When Empty"] = "Never Buy Rolls",
		["Lock Slot When Found"] = "Lock Slot On Match",
		["Never Replace Mythic+"] = "Protect Mythic+ Races",
		["Show Roll Animation"] = "Play Roll Animation",
		["Auto Equip Rare Race"] = "Auto Use Rarest Race",
		Speed = "Speed Boost",
		["Infinite Jump"] = "Air Jump",
		Invincible = "God Mode",
		["Keep Ore On Death"] = "No Ore Loss On Death",
		["Concurrent Tasks"] = "Parallel Tasks",
		["Workers Per Task"] = "Workers Per Job",
		["Task Timeout (seconds)"] = "Job Timeout (s)",
		["Auto Rejoin"] = "Auto Rejoin On Disconnect",
		["FPS Boost"] = "Disable 3D Rendering",
		Refresh = "Reload List"
	}
	local t5 = {
		Kaitun = true,
		KillAura = true,
		GodMode = true,
		AutoBattle = true
	}

	local function title(p3)
		local v44 = tostring(p3 or "")

		if t4[v44] then
			return t4[v44]
		end

		local v45 = string.match(v44, "^Switch (%w+) Form$")

		if v45 then
			return "Swap " .. v45 .. " Form (A/B)"
		end

		return v44
	end

	t1.title = title

	local t6 = {}

	for k, v in pairs({
		Home = {
			{
				"Membership",
				"crown",
				true
			},
			{
				"Account",
				"user",
				true
			},
			{
				"Live Status",
				"activity",
				true
			},
			{
				"Community",
				"users",
				true
			}
		},
		["Auto Farm"] = {
			{
				"Live Progress",
				"activity",
				true
			},
			{
				"Full Auto",
				"bot",
				true
			},
			{
				"Rewards & Codes",
				"gift",
				true
			}
		},
		Battle = {
			{
				"Map Aura",
				"swords",
				true
			},
			{
				"Stage Farm",
				"map"
			},
			{
				"World Boss Farm",
				"skull"
			}
		},
		Forging = {
			{
				"Forge Station",
				"hammer",
				true
			},
			{
				"Ore Settings",
				"gem"
			},
			{
				"Index Hunter",
				"book-open"
			}
		},
		Equipment = {
			{
				"Gear Maxer",
				"chevrons-up",
				true
			},
			{
				"Equip & Enhance",
				"shield"
			},
			{
				"Dual Form Gear",
				"repeat"
			},
			{
				"Gear Selling",
				"coins"
			},
			{
				"Sell Filters",
				"filter"
			}
		},
		Pets = {
			{
				"Egg Hatching",
				"egg",
				true
			},
			{
				"Equip & Feed",
				"heart"
			},
			{
				"Expeditions",
				"compass"
			},
			{
				"Pet Hunter",
				"target"
			},
			{
				"Bag Cleaner",
				"trash-2"
			}
		},
		Upgrades = {
			{
				"Training & Rebirth",
				"dumbbell",
				true
			},
			{
				"Upgrade Shop",
				"trending-up",
				true
			}
		},
		["Tower & Season"] = {
			{
				"Tower Loot",
				"castle",
				true
			},
			{
				"Season Pass",
				"ticket"
			},
			{
				"Mystery Token Shop",
				"store"
			}
		},
		Spawner = {
			{
				"Item Farmer",
				"sparkles",
				true
			},
			{
				"Coins & Stones",
				"coins"
			},
			{
				"Gear Forger",
				"hammer"
			},
			{
				"Potion Buffs",
				"flask-conical"
			}
		},
		Character = {
			{
				"Movement Tools",
				"footprints",
				true
			},
			{
				"Protection",
				"shield-check",
				true
			},
			{
				"Race Roller",
				"dices"
			}
		},
		Misc = {
			{
				"Server Tools",
				"server",
				true
			},
			{
				"Saved Spot",
				"map-pin",
				true
			}
		},
		Config = {
			{
				"Status",
				"info",
				true
			},
			{
				"My Configs",
				"save",
				true
			},
			{
				"Automatic",
				"clock",
				true
			},
			{
				"Clipboard",
				"clipboard",
				true
			},
			{
				"Reset",
				"rotate-ccw",
				true
			}
		},
		Settings = {
			{
				"Appearance",
				"palette",
				true
			},
			{
				"Menu",
				"settings",
				true
			},
			{
				"Task Engine",
				"cpu"
			},
			{
				"Keybinds",
				"keyboard"
			},
			{
				"About",
				"info",
				true
			}
		}
	}) do
		for i, v2 in ipairs(v) do
			t6[k .. "/" .. v2[1]] = {
				order = i * 10,
				icon = v2[2],
				opened = v2[3] == true
			}
		end
	end

	local t7 = {}

	t7.__index = t7
	t1.boxes = {}
	t1.extraOrder = 500

	local function v52(p4)
		if p4.obj then
			return p4.obj
		end

		local Misc = t1.tabs[p4.tabName] or t1.tabs.Misc
		local v54 = t6[p4.tabName .. "/" .. p4.header]

		if not v54 then
			t1.extraOrder += 10
			v54 = {
				order = t1.extraOrder,
				opened = false
			}
		end

		local function v55(p5)
			local ok2, result2 = pcall(function()
				return Misc:Section({
					Title = p4.header,
					Icon = p5,
					Box = true,
					BoxBorder = true,
					Opened = v54.opened,
					TextSize = 17
				})
			end)

			if ok2 then
				if type(result2) == "table" and type(result2.Toggle) == "function" then
					return result2
				end
			end

			return nil
		end

		local icon = v54.icon and v55(v54.icon) or v55(nil)

		if icon then
			pcall(function()
				icon.ElementFrame.LayoutOrder = v54.order
			end)
			p4.obj = icon
		else
			pcall(function()
				Misc:Section({
					Title = p4.header
				})
			end)
			p4.obj = Misc
		end

		return p4.obj
	end

	for _, v in ipairs({
		"Toggle",
		"Slider",
		"Dropdown",
		"Input",
		"Button",
		"Paragraph",
		"Colorpicker",
		"Keybind",
		"Divider",
		"Space",
		"Code"
	}) do
		t7[v] = function(p6, p7)
			return v52(p6)[v](v52(p6), p7)
		end
	end

	t1.section = function(p8, p9)
		if not t1.tabs[p8] then
			p8 = "Misc"
		end

		local v61 = p8 .. "/" .. p9
		local obj = t1.boxes[v61]

		if not obj then
			obj = setmetatable({
				tabName = p8,
				header = p9
			}, t7)
			t1.boxes[v61] = obj
		end

		return obj
	end

	local u63

	t1.tabs = {}
	t1.order = {}

	local t8 = {
		Options = {},
		Toggles = {},
		NX = t1
	}

	local function notify(p10, p11, p12, p13)
		if not t1.alive then
			return
		end

		local v66 = tostring(p11 or "")

		if v66 ~= "" and (t1.alerts or p13) then
			pcall(function()
				v31:Notify({
					Title = tostring(p10 or "NEOX HUB"),
					Content = v66,
					Duration = tonumber(p12) or 4,
					Icon = "bell"
				})
			end)

			return
		end
	end

	t1.notify = notify
	t8.Notify = function(p14, p15, p16, p17)
		notify("NEOX HUB", p16, p17)
	end
	t8.T = function(p18, p19)
		return p19
	end

	local function v67(p20)
		local t9 = {}

		if type(p20) == "table" then
			for k, v in pairs(p20) do
				if type(k) == "number" then
					t9[tostring(v)] = true
				elseif v == true then
					t9[tostring(k)] = true
				end
			end
		end

		return t9
	end
	local function v71(p21, p22)
		local t10 = {}
		local v73 = p22 or {}

		for _, v in ipairs(v73) do
			if p21[v] then
				t10[#t10 + 1] = v
			end
		end

		for k, v in pairs(p21) do
			if v and not table.find(t10, k) then
				t10[#t10 + 1] = k
			end
		end

		return t10
	end
	local function v78(p23, p24)
		p23.Value = p24

		if p23.building or not p23.Callback then
			return
		end

		local ok2, result2 = pcall(p23.Callback, p24)

		if not ok2 then
			warn("[NEOX HUB] " .. tostring(p23.Idx) .. ": " .. tostring(result2))
		end
	end
	local function v81(p25, p26)
		if p25.Blocked then
			if p26 == true then
				return false
			end
		end

		for _, guard in ipairs(p25.Guards) do
			local ok2, result2 = pcall(guard, p26)

			if ok2 and result2 == false then
				return false
			end
		end

		return true
	end

	local t11 = {}

	t11.__index = t11
	t11.SetValue = function(p27, p28)
		local Type = p27.Type

		if Type == "Toggle" then
			local v88 = p28 == true

			if not v81(p27, v88) then
				v88 = false
			end

			p27.building = true
			pcall(function()
				p27.element:Set(v88)
			end)
			p27.building = false

			if p27.Value ~= v88 or not p27.Initialized then
				p27.Initialized = true
				v78(p27, v88)
			end
		elseif Type == "Slider" then
			local v89 = math.clamp(tonumber(p28) or p27.Default, p27.Min, p27.Max)

			p27.building = true
			pcall(function()
				p27.element:Set(v89)
			end)
			p27.building = false
			v78(p27, v89)
		elseif Type == "Dropdown" then
			if p27.Multi then
				local v90 = v67(p28)

				p27.building = true
				pcall(function()
					p27.element:Select(v71(v90, p27.Values))
				end)
				p27.building = false
				v78(p27, v90)
			else
				if type(p28) == "number" then
					p28 = p27.Values[p28]
				end

				if p28 == nil then
					return
				end

				p27.building = true
				pcall(function()
					p27.element:Select(p28)
				end)
				p27.building = false
				v78(p27, p28)
			end
		else
			local v91 = tostring(p28 or "")

			p27.building = true
			pcall(function()
				p27.element:Set(v91)
			end)
			p27.building = false
			v78(p27, v91)
		end
	end
	t11.SetValues = function(p29, p30)
		local values = type(p30) == "table" and p30

		p29.Values = values or {}
		p29.building = true
		pcall(function()
			p29.element:Refresh(p29.Values)
		end)

		if p29.Multi then
			pcall(function()
				local element = p29.element

				element:Select(v71(p29.Value or {}, p29.Values))
			end)
		elseif p29.Value == nil or not table.find(p29.Values, p29.Value) then
			p29.Value = nil
		else
			pcall(function()
				p29.element:Select(p29.Value)
			end)
		end

		p29.building = false
	end
	t11.Refresh = t11.SetValues
	t11.AddGuard = function(p31, p32)
		table.insert(p31.Guards, p32)

		return p31
	end
	t11.OnChanged = function(p33, p34)
		local Callback = p33.Callback

		p33.Callback = function(p35)
			if Callback then
				Callback(p35)
			end

			p34(p35)
		end

		return p33
	end
	t11.AddKeyPicker = function(p36, p37, p38)
		if p36.Type ~= "Toggle" or p36.picker then
			return p36
		end

		local Default = type(p38) == "table" and p38.Default

		p36.picker = {
			text = p36.title .. " Key",
			default = Default or nil,
			toggle = p36,
			key = tostring(p37 or p36.Idx .. "Key")
		}
		t1.pickers[#t1.pickers + 1] = p36.picker

		return p36
	end
	t11.Hide = function(p39)
		p39.Blocked = true

		if p39.Value == true then
			p39.building = true
			pcall(function()
				p39.element:Set(false)
			end)
			p39.building = false
			v78(p39, false)
		end

		if not pcall(function()
			p39.element:Destroy()
		end) then
			pcall(function()
				p39.element:Lock()
			end)
		end

		local box = p39.box

		if box then
			box.count = (box.count or 1) - 1

			if box.count <= 0 and box.obj and box.obj ~= t1.tabs[box.tabName] then
				pcall(function()
					box.obj:Destroy()
				end)
			end
		end

		if t1.Registry[p39.Idx] then
			t1.Registry[p39.Idx] = nil

			local v97 = table.find(t1.order, p39.Idx)

			if v97 then
				table.remove(t1.order, v97)
			end
		end

		if p39.picker then
			local v98 = table.find(t1.pickers, p39.picker)

			if v98 then
				table.remove(t1.pickers, v98)
			end

			p39.picker = nil
		end
	end

	local function v99(p40, p41, p42, p43, p44)
		local idx = tostring(p42)

		p40.Idx = idx
		p40.Type = p41
		p40.Default = p43
		p40.Guards = {}

		if t1.Registry[idx] then
			local n1 = 2

			while t1.Registry[idx .. "#" .. n1] do
				n1 += 1
			end

			idx ..= "#" .. n1
		end

		t1.Registry[idx] = {
			key = idx,
			kind = p41,
			obj = p40,
			default = p43,
			nosave = p44 == true,
			order = #t1.order + 1
		}
		t1.order[#t1.order + 1] = idx
		t8.Options[p40.Idx] = p40

		if p41 == "Toggle" then
			t8.Toggles[p40.Idx] = p40
		end

		return p40
	end

	local t12 = {}

	t12.__index = t12
	t12.AddToggle = function(p45, p46, p47)
		local v103 = p47 or {}
		local obj = setmetatable({
			Value = false,
			Callback = v103.Callback,
			building = true,
			title = title(v103.Text),
			Initialized = true
		}, t11)

		v99(obj, "Toggle", p46, false, v103.NoSave)
		obj.element = p45.tab:Toggle({
			Title = obj.title,
			Value = false,
			Callback = function(p48)
				local value = p48 == true

				if obj.building then
					obj.Value = value

					return
				end

				if value then
					if not v81(obj, true) then
						obj.building = true
						pcall(function()
							obj.element:Set(false)
						end)
						obj.building = false
						obj.Value = false

						return
					end
				end

				v78(obj, value)
			end
		})
		obj.building = false
		obj.box = p45.tab
		p45.tab.count = (p45.tab.count or 0) + 1

		if t5[obj.Idx] then
			obj:AddKeyPicker(obj.Idx .. "Key")
		end

		return obj
	end
	t12.AddCheckbox = t12.AddToggle
	t12.AddSlider = function(p49, p50, p51)
		local v106 = p51 or {}
		local v107 = tonumber(v106.Min) or 0
		local v108 = tonumber(v106.Max) or 100
		local v109 = math.clamp(tonumber(v106.Default) or v107, v107, v108)
		local v110 = tonumber(v106.Rounding) or 0
		local v111 = v110 > 0 and 10 ^ (-v110) or 1
		local obj = setmetatable({
			Value = v109,
			Min = v107,
			Max = v108,
			Callback = v106.Callback,
			building = true,
			title = title(v106.Text)
		}, t11)

		v99(obj, "Slider", p50, v109, v106.NoSave)
		obj.element = p49.tab:Slider({
			Title = obj.title,
			Step = v111,
			Value = {
				Min = v107,
				Max = v108,
				Default = v109
			},
			Callback = function(p52)
				local v113 = tonumber(p52) or v109
				local v114

				if v110 > 0 then
					local v115 = 10 ^ v110

					v114 = math.floor(v113 * v115 + 0.5) / v115
				else
					v114 = math.floor(v113 + 0.5)
				end

				v78(obj, v114)
			end
		})
		obj.building = false
		obj.box = p49.tab
		p49.tab.count = (p49.tab.count or 0) + 1

		return obj
	end
	t12.AddDropdown = function(p53, p54, p55)
		local v116 = p55 or {}
		local Values = type(v116.Values) == "table" and v116.Values or {}
		local v118 = v116.Multi == true
		local v119 = v118 and {} or nil
		local obj = setmetatable({
			Value = v119,
			Values = Values,
			Multi = v118,
			Callback = v116.Callback,
			building = true,
			title = title(v116.Text)
		}, t11)

		v99(obj, "Dropdown", p54, v118 and v71(v119, Values) or v119, v116.NoSave)
		obj.element = p53.tab:Dropdown({
			Title = obj.title,
			Values = Values,
			Value = v118 and v71(v119, Values) or v119,
			Multi = v118,
			AllowNone = v118 or nil,
			SearchBarEnabled = v116.Searchable == true or #Values > 10 or nil,
			Callback = function(p56)
				if v118 then
					v78(obj, v67(p56))
				else
					if type(p56) == "table" then
						p56 = p56.Title or p56[1]
					end

					v78(obj, p56)
				end
			end
		})
		obj.building = false
		obj.box = p53.tab
		p53.tab.count = (p53.tab.count or 0) + 1

		return obj
	end
	t12.AddInput = function(p57, p58, p59)
		local v121 = p59 or {}
		local v122 = tostring(v121.Default or "")
		local obj = setmetatable({
			Value = v122,
			Callback = v121.Callback,
			building = true,
			title = title(v121.Text)
		}, t11)

		v99(obj, "Input", p58, v122, v121.NoSave)
		obj.element = p57.tab:Input({
			Title = obj.title,
			Value = v122,
			Placeholder = v121.Placeholder or v121.Numeric and "Number" or "",
			Callback = function(p60)
				local v124 = tostring(p60 or "")

				if v121.Numeric and v124 ~= "" and not tonumber(v124) then
					return
				end

				v78(obj, v124)
			end
		})
		obj.building = false
		obj.box = p57.tab
		p57.tab.count = (p57.tab.count or 0) + 1

		return obj
	end

	local function v125(p61, p62)
		local v126 = p62 or {}

		p61.tab.count = (p61.tab.count or 0) + 1

		local v127 = title(v126.Text)
		local Func = v126.Func or v126.Callback

		pcall(function()
			p61.tab:Button({
				Title = v127,
				Callback = function()
					if type(Func) ~= "function" then
						return
					end

					local ok2, result2 = pcall(Func)

					if not ok2 then
						warn("[NEOX HUB] " .. v127 .. ": " .. tostring(result2))
					end
				end
			})
		end)

		return setmetatable({}, {
			__index = {
				AddButton = function(p63, p64)
					return v125(p61, p64)
				end
			}
		})
	end

	t12.AddButton = function(p65, p66)
		return v125(p65, p66)
	end
	t12.AddParagraph = function(p67, p68)
		local v131 = p68 or {}
		local u132
		local Content = v131.Content or v131.Desc
		local u134 = tostring(Content or "")
		local tab = p67.tab

		tab.count = (p67.tab.count or 0) + 1
		pcall(function()
			u132 = p67.tab:Paragraph({
				Title = tostring(v131.Title or ""),
				Desc = u134
			})
		end)

		local function v136(p69)
			local v137 = tostring(p69)

			if not u132 or v137 == u134 then
				return
			end

			u134 = v137
			pcall(function()
				u132:SetDesc(v137)
			end)
		end

		return {
			SetText = function(p70, p71)
				v136(p71)
			end,
			SetDesc = function(p72, p73)
				v136(p73)
			end,
			SetTitle = function(p74, p75)
				if u132 then
					pcall(function()
						u132:SetTitle(tostring(p75))
					end)
				end
			end
		}
	end
	t12.AddLabel = function(p76, p77)
		return p76:AddParagraph({
			Title = tostring(p77 or "")
		})
	end

	local function addDivider()
	end

	t12.AddDivider = addDivider

	local function v139(p78)
		local v140 = t3[tostring(p78)]

		if v140 then
			return v140[1], v140[2]
		end

		return "Misc", title(p78)
	end

	t1.card = function(p79, p80)
		return setmetatable({
			tab = t1.section(p79, p80)
		}, t12)
	end

	local t13 = {}

	t13.__index = t13
	t13.AddLeftGroupbox = function(p81, p82)
		local v142, v143 = v139(p82)

		return t1.card(v142, v143)
	end
	t13.AddRightGroupbox = t13.AddLeftGroupbox

	local t14 = {}

	t14.__index = t14
	t14.AddTabSection = function()
	end
	t14.AddTab = function()
		return setmetatable({}, t13)
	end
	t14.AddSettingsTab = function()
		return setmetatable({}, t13)
	end

	local compat = {
		Restores = {},
		Api = {
			HookMetamethod = hookmetamethod,
			GetNamecallMethod = getnamecallmethod,
			GetConnections = getconnections or get_signal_cons,
			NewCClosure = newcclosure
		}
	}
	local t15 = {
		Namecall = function()
			local Api = compat.Api

			if Api.HookMetamethod then
				if Api.GetNamecallMethod then
					local proxy = newproxy(true)

					getmetatable(proxy).__index = function()
						return "plain"
					end

					local v149 = Api.HookMetamethod(proxy, "__index", function()
						return "hooked"
					end)
					local v150 = type(v149) == "function" and proxy.probe == "hooked" and v149(proxy, "probe") == "plain"

					return v150
				end
			end

			return false
		end,
		Connections = function()
			if not compat.Api.GetConnections then
				return false
			end

			local BindableEvent = Instance.new("BindableEvent")
			local n2 = 0

			local function v153()
				n2 += 1
			end

			local connection = BindableEvent.Event:Connect(v153)

			for _, v in ipairs(compat.Api.GetConnections(BindableEvent.Event)) do
				if v.Function == v153 then
					pcall(v.Fire, v)
				end
			end

			connection:Disconnect()
			BindableEvent:Destroy()

			return n2 == 1
		end
	}

	compat.Caps = setmetatable({}, {
		__index = function(p83, p84)
			local v157 = t15[p84]

			if not v157 then
				return nil
			end

			local thread = coroutine.create(v157)
			local v159, v160 = coroutine.resume(thread)
			local v161 = v159 and coroutine.status(thread) == "dead" and v160 == true

			if coroutine.status(thread) == "suspended" then
				pcall(coroutine.close, thread)
			end

			rawset(p83, p84, v161)

			return v161
		end
	})
	compat.Has = function(p85)
		local v162 = type(p85) == "table" and p85 or { p85 }

		for _, v in ipairs(v162) do
			if compat.Caps[v] then
				continue
			end

			return false, v
		end

		return true
	end
	compat.HookMeta = function(p86, p87, p88)
		if not compat.Caps.Namecall then
			return nil
		end

		local u165 = p88

		pcall(function()
			local v166 = compat.Api.NewCClosure(p88)

			if type(v166) == "function" then
				u165 = v166
			end
		end)

		local ok2, result2 = pcall(compat.Api.HookMetamethod, p86, p87, u165)

		if not ok2 or type(result2) ~= "function" then
			return nil
		end

		local function v169()
			compat.Api.HookMetamethod(p86, p87, result2)
		end

		table.insert(compat.Restores, v169)

		local function v170()
			local v171 = table.find(compat.Restores, v169)

			if not v171 then
				return
			end

			table.remove(compat.Restores, v171)
			pcall(v169)
		end

		return result2, v170
	end
	compat.RestoreAll = function()
		for i = #compat.Restores, 1, -1 do
			pcall(compat.Restores[i])
		end

		table.clear(compat.Restores)
	end

	local function v173(p89)
		if type(p89) == "string" then
			return t8.Options[p89]
		end

		return p89
	end

	compat.NeedCap = function(p90, p91)
		local v174 = v173(p90)

		if type(v174) == "table" and v174.Hide and not compat.Has(p91) then
			v174:Hide()
		end
	end
	compat.Block = function(p92)
		local v175 = v173(p92)

		if type(v175) == "table" and v175.Hide then
			v175:Hide()
		end
	end
	t8.Compat = compat
	table.insert(t1.unloadHooks, compat.RestoreAll)
	t8.Every = function(p93, p94, p95)
		task.spawn(function()
			while t1.alive do
				pcall(p95)
				task.wait(p94)
			end
		end)
	end
	t8.OnUnload = function(p96, p97)
		table.insert(t1.unloadHooks, 1, p97)
	end
	t8.Unload = function()
		t1.unload()
	end
	t8.LoadAutoloadConfig = function()
	end

	local function connect(p98, p99)
		local connection = p98:Connect(p99)

		t1.connections[#t1.connections + 1] = connection

		return connection
	end

	t1.connect = connect
	t8.CreateWindow = function(p100, p101)
		pcall(function()
			if type(getthreadidentity) == "function" and type(setthreadidentity) == "function" then
				if getthreadidentity() < 3 then
					setthreadidentity(8)
				end
			end
		end)
		u63 = v31:CreateWindow({
			Title = t1.TITLE,
			Icon = t1.LOGO,
			Folder = "NEOX HUB",
			Size = UDim2.fromOffset(620, 460),
			Theme = "NEOX",
			SideBarWidth = 190,
			HideSearchBar = false,
			KeySystem = false,
			OpenButton = {
				Title = "NEOX HUB",
				CornerRadius = UDim.new(1, 0),
				StrokeThickness = 2,
				Enabled = true,
				Draggable = true,
				OnlyMobile = true,
				Color = ColorSequence.new(Color3.fromHex("#7c3aed"), Color3.fromHex("#c4b5fd"))
			}
		})
		t1.Window = u63
		pcall(function()
			u63:SetToggleKey(Enum.KeyCode.Q)
		end)
		pcall(function()
			v31:SetNotificationLower(true)
		end)

		local t16 = {}

		for _, v in ipairs(t2) do
			local v181 = v[3]
			local v182 = u63

			if v181 then
				if t16[v181] == nil then
					local ok2, result2 = pcall(function()
						return u63:Section({
							Title = v181,
							Opened = true
						})
					end)

					t16[v181] = ok2 and type(result2) == "table" and type(result2.Tab) == "function" and result2 or false
				end

				v182 = t16[v181] or u63
			end

			local ok2, result2 = pcall(function()
				return v182:Tab({
					Title = v[1],
					Icon = v[2]
				})
			end)

			if not ok2 or type(result2) ~= "table" then
				ok2, result2 = pcall(function()
					return v182:Tab({
						Title = v[1]
					})
				end)
			end

			if not ok2 or type(result2) ~= "table" then
				result2 = u63:Tab({
					Title = v[1]
				})
			end

			t1.tabs[v[1]] = result2
		end

		pcall(function()
			u63:OnDestroy(function()
				t1.windowGone = true

				if t1.unload then
					t1.unload()
				end
			end)
		end)
		t8.Window = setmetatable({}, t14)

		if type(p101) == "table" and type(p101.OnUnlocked) == "function" then
			local ok2, result2 = pcall(p101.OnUnlocked)

			if not ok2 then
				warn("[NEOX HUB] " .. tostring(result2))
			end
		end

		t8:Finish()

		return t8.Window
	end

	local t17 = {
		"None",
		"E",
		"R",
		"T",
		"Y",
		"U",
		"F",
		"G",
		"H",
		"J",
		"K",
		"L",
		"Z",
		"X",
		"C",
		"V",
		"B",
		"N",
		"M",
		"P",
		"CapsLock",
		"LeftAlt",
		"RightAlt",
		"LeftControl",
		"RightControl",
		"F1",
		"F2",
		"F3",
		"F4",
		"F5",
		"F6",
		"F7",
		"F8",
		"F9",
		"F10"
	}

	t8.Finish = function()
		local function v190(p102, p103)
			notify(p102, p103, 3, true)
		end

		local t18

		t18 = {
			start = os.clock(),
			fps = 0,
			frames = 0,
			fpsAt = 0,
			cache = {},
			PREMIUM_URL = "www.neoxsoftworks.eu/getneox",
			DISCORD = "https://neoxsoftworks.eu/discord",
			genv = function(p104)
				local ok2, result2 = pcall(function()
					return _G_[p104]
				end)
				local v194 = ok2 and result2 or nil

				return v194
			end,
			dur = function(p105)
				local v195 = math.max(0, math.floor(p105))

				if v195 < 60 then
					return v195 .. "s"
				end

				if v195 < 3600 then
					return string.format("%dm %ds", v195 // 60, v195 % 60)
				end

				if v195 < 86400 then
					return string.format("%dh %dm", v195 // 3600, v195 % 3600 // 60)
				end

				return string.format("%dd %dh", v195 // 86400, v195 % 86400 // 3600)
			end,
			isPremium = function()
				local neoxKeyType = t18.genv("NEOX_KEY_TYPE")

				return neoxKeyType == "lifetime" or neoxKeyType == "1month"
			end,
			keyType = function()
				local neoxKeyType = t18.genv("NEOX_KEY_TYPE")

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
				if t18.genv("NEOX_KEY_IS_LIFETIME") then
					return "Never"
				end

				local neoxKeyExpiry = t18.genv("NEOX_KEY_EXPIRY")

				if type(neoxKeyExpiry) ~= "number" then
					return "Unknown"
				end

				local v199 = math.floor(neoxKeyExpiry - os.time())

				if v199 <= 0 then
					return "Expired"
				end

				return t18.dur(v199)
			end,
			expiresOn = function()
				if t18.genv("NEOX_KEY_IS_LIFETIME") then
					return "Never"
				end

				local neoxKeyExpiry = t18.genv("NEOX_KEY_EXPIRY")

				if type(neoxKeyExpiry) == "number" then
					return os.date("%Y-%m-%d %H:%M", neoxKeyExpiry)
				end

				return "Unknown"
			end,
			field = function(p106, p107, p108)
				return string.format("<font color=\"rgb(%d,%d,%d)\">%s:</font> %s", math.floor(p108.R * 255), math.floor(p108.G * 255), math.floor(p108.B * 255), p106, tostring(p107))
			end,
			copy = function(p109, p110, p111)
				local setclipboard_ = setclipboard or toclipboard

				if type(setclipboard_) == "function" and pcall(setclipboard_, p109) then
					v190("Copied", p110)
				else
					v190("NEOX HUB", p111 or p109)
				end
			end,
			put = function(p112, p113, p114)
				if p112 and t18.cache[p113] ~= p114 then
					t18.cache[p113] = p114
					pcall(function()
						p112:SetDesc(p114)
					end)
				end
			end,
			executor = "Unknown"
		}
		pcall(function()
			if type(identifyexecutor) == "function" then
				local v202, v203 = identifyexecutor()

				if type(v202) == "string" then
					if v202 ~= "" then
						t18.executor = type(v203) == "string" and v203 ~= "" and v202 .. " " .. v203 or v202
					end
				end
			end
		end)

		local Home = t1.section("Home", "Membership")

		if t18.isPremium() then
			Home:Paragraph({
				Title = "NEOX HUB | PREMIUM ACTIVE",
				Desc = "Thank you for supporting NEOX HUB!\nNo ads, no key resets. Enjoy the match.",
				Image = t1.LOGO,
				ImageSize = 60
			})
		else
			Home:Paragraph({
				Title = "NEOX HUB | GO PREMIUM",
				Desc = "You are on the free 10 hour key.\n\n" .. "With Premium you get:\n" .. "  - No ads, no new key every 10 hours\n" .. "  - Play all night without your key running out\n" .. "  - Monthly or Lifetime (never expires)\n" .. "  - You support new features and fixes\n\n" .. "Get it at: " .. t18.PREMIUM_URL,
				Image = t1.LOGO,
				ImageSize = 60
			})
			Home:Button({
				Title = "Copy Premium Link",
				Callback = function()
					t18.copy("https://" .. t18.PREMIUM_URL, "Premium link copied! Paste it in your browser.", "Go to " .. t18.PREMIUM_URL)
				end
			})
		end

		local Home2 = t1.section("Home", "Account")

		connect(RunService2.Heartbeat, function()
			t18.frames += 1

			local now = os.clock()

			if now - t18.fpsAt >= 1 then
				t18.fps = t18.frames
				t18.frames = 0
				t18.fpsAt = now
			end
		end)
		t18.sessionDesc = function()
			local field = t18.field
			local color3 = Color3.fromRGB(100, 230, 160)
			local color32 = Color3.fromRGB(120, 180, 255)
			local color33 = Color3.fromRGB(160, 165, 180)
			local color34 = Color3.fromRGB(255, 175, 90)
			local v212 = tostring(game.JobId)

			if #v212 > 18 then
				v212 = string.sub(v212, 1, 18) .. "..."
			end

			local neoxKeyUsageCount = t18.genv("NEOX_KEY_USAGE_COUNT")
			local neoxKeyDiscord = t18.genv("NEOX_KEY_DISCORD")
			local neoxActiveHwid = t18.genv("NEOX_ACTIVE_HWID")
			local s1 = "-"

			pcall(function()
				local value = game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()

				if type(value) == "number" then
					s1 = math.floor(value) .. "ms"
				end
			end)

			local s2 = "Unknown"

			pcall(function()
				s2 = tostring(LocalPlayer2.AccountAge) .. " days"
			end)

			local User = field("User", LocalPlayer2.Name, color3)
			local Executor = field("Executor", t18.executor, color3)
			local Game = field("Game", "+1 Loot To Forge [" .. tostring(game.PlaceId) .. "]", color32)
			local Server = field("Server", v212, color33)
			local Players3 = field("Players", #Players2:GetPlayers() .. "/" .. tostring(Players2.MaxPlayers), color33)
			local sessionTime = field("Session time", t18.dur(os.clock() - t18.start), color34)
			local keyType = field("Key Type", t18.keyType(), color32)
			local timeLeft = field("Time Left", t18.timeLeft(), color34)
			local expiresOn = field("Expires On", t18.expiresOn(), color33)
			local Usage = field("Usage", type(neoxKeyUsageCount) == "number" and tostring(neoxKeyUsageCount) or "-", color33)
			local Discord = field("Discord", type(neoxKeyDiscord) == "string" and neoxKeyDiscord ~= "" and neoxKeyDiscord or "Not Linked", color32)
			local v230 = field
			local s3 = "HWID"
			local v232 = type(neoxActiveHwid) == "string" and #neoxActiveHwid >= 4 and "****" .. string.sub(neoxActiveHwid, -4) or "Unknown"

			return User .. "\n" .. Executor .. "\n" .. Game .. "\n" .. Server .. "\n" .. Players3 .. "\n" .. sessionTime .. "\n" .. keyType .. "\n" .. timeLeft .. "\n" .. expiresOn .. "\n" .. Usage .. "\n" .. Discord .. "\n" .. v230(s3, v232, color33) .. "\n" .. field("Ping", s1, color3) .. "\n" .. field("FPS", tostring(t18.fps), color3) .. "\n" .. field("Account Age", s2, color33)
		end
		t18.session = Home2:Paragraph({
			Title = "Session",
			Desc = t18.sessionDesc()
		})

		local Home3 = t1.section("Home", "Live Status")

		t18.status = Home3:Paragraph({
			Title = "Active Features",
			Desc = "Loading..."
		})

		if t1.homeExtra then
			pcall(t1.homeExtra, Home3)
		end

		t1.section("Home", "Community"):Button({
			Title = "Copy Discord Invite",
			Callback = function()
				t18.copy(t18.DISCORD, "Discord invite has been copied to your clipboard.", "neoxsoftworks.eu/discord")
			end
		})
		task.spawn(function()
			while t1.alive do
				task.wait(1)

				if not t1.alive then
					break
				end

				pcall(function()
					t18.put(t18.session, "session", t18.sessionDesc())
				end)
				pcall(function()
					local t19 = {}

					for _, v in ipairs(t1.order) do
						local v237 = t1.Registry[v]

						if v237.kind == "Toggle" and v237.obj.Value == true and v237.default ~= true then
							t19[#t19 + 1] = v237.obj.title or v
						end
					end

					local v238 = "Features on: " .. #t19

					for i = 1, math.min(#t19, 14) do
						v238 ..= "\n  - " .. t19[i]
					end

					if #t19 > 14 then
						v238 ..= "\n  + " .. #t19 - 14 .. " more"
					end

					t18.put(t18.status, "status", v238)
				end)
			end
		end)
		task.spawn(function()
			if t18.isPremium() then
				return
			end

			task.wait(20)

			local t20 = {}
			local now = os.clock()

			local function v242(p115, p116, p117)
				if t20[p115] then
					return
				end

				t20[p115] = true
				v190(p116, p117 .. "\nCopy the link in Home > Copy Premium Link.")
			end

			while t1.alive do
				local neoxKeyExpiry = t18.genv("NEOX_KEY_EXPIRY")
				local v244 = type(neoxKeyExpiry) == "number" and math.floor(neoxKeyExpiry - os.time()) or nil

				if v244 then
					if v244 > 0 then
						if v244 <= 900 then
							v242("15m", "Key Expiring Soon", "Your free key ends in about " .. math.max(1, math.floor(v244 / 60)) .. " minutes. Premium never stops your session.")
						elseif v244 <= 3600 then
							v242("60m", "Key Ends In 1 Hour", "Your free key has about 1 hour left. With Premium you never need a new key.")
						end
					end
				end

				if os.clock() - now >= 1800 then
					v242("play", "Nice Session!", "You've been playing for 30+ minutes. Premium keeps it going all night with no key resets.")
				end

				task.wait(30)
			end
		end)

		local Settings = t1.card("Settings", "Appearance")
		local t21 = {}

		pcall(function()
			local t22 = {}

			for k, v in pairs(v31:GetThemes()) do
				local Name = type(k) == "string" and k or type(v) == "string" and v or type(v) == "table" and v.Name or nil

				if type(Name) == "string" and not t22[Name] then
					t22[Name] = true
					table.insert(t21, Name)
				end
			end
		end)
		table.sort(t21)

		local v251 = table.find(t21, "NEOX")

		if v251 then
			table.remove(t21, v251)
		end

		table.insert(t21, 1, "NEOX")
		Settings:AddDropdown("NX_Theme", {
			Text = "Theme",
			Values = t21,
			Default = 1,
			Callback = function(p118)
				pcall(function()
					v31:SetTheme(p118)
				end)
			end
		})
		Settings:AddToggle("NX_SeeThrough", {
			Text = "See-Through Window",
			Default = false,
			Callback = function(p119)
				pcall(function()
					u63:ToggleTransparency(p119)
				end)
			end
		})
		Settings:AddSlider("NX_MenuScale", {
			Text = "Window Scale",
			Min = 0.7,
			Max = 1.3,
			Default = 1,
			Rounding = 2,
			Callback = function(p120)
				pcall(function()
					u63:SetUIScale(p120)
				end)
			end
		})

		local Settings2 = t1.card("Settings", "Menu")

		Settings2:AddDropdown("NX_MenuKey", {
			Text = "Menu Key",
			Values = {
				"Q",
				"RightShift",
				"LeftAlt",
				"RightAlt",
				"RightControl",
				"Insert",
				"Home",
				"End",
				"Delete",
				"K",
				"F6",
				"F7",
				"F8"
			},
			Default = 1,
			Callback = function(p121)
				local v253 = Enum.KeyCode[tostring(p121)]

				if v253 then
					pcall(function()
						u63:SetToggleKey(v253)
					end)
				end
			end
		})
		Settings2:AddToggle("NX_HideAlerts", {
			Text = "Hide Pop-up Alerts",
			Default = false,
			Callback = function(p122)
				t1.alerts = not p122
			end
		})

		if #t1.pickers > 0 then
			local Settings3 = t1.card("Settings", "Keybinds")

			for _, picker in ipairs(t1.pickers) do
				local v257 = table.clone(t17)
				local default = type(picker.default) == "string" and picker.default ~= "" and picker.default or "None"

				if not table.find(v257, default) then
					table.insert(v257, 2, default)
				end

				picker.bound = default ~= "None" and default or nil
				Settings3:AddDropdown(picker.key, {
					Text = picker.text,
					Values = v257,
					Default = default,
					Callback = function(p123)
						local bound = p123 and p123 ~= "None" and p123

						picker.bound = bound or nil
					end
				})
			end

			connect(UserInputService2.InputBegan, function(p124, p125)
				if not p125 and t1.alive then
					if p124.UserInputType == Enum.UserInputType.Keyboard then
						local Name = p124.KeyCode.Name

						for _, picker in ipairs(t1.pickers) do
							if picker.bound == Name and picker.toggle and not picker.toggle.Blocked then
								picker.toggle:SetValue(not picker.toggle.Value)
							end
						end

						return
					end
				end
			end)
		end

		local Settings3 = t1.card("Settings", "About")

		Settings3.tab:Paragraph({
			Title = t1.TITLE,
			Desc = "Toggle the window with the key selected above (default: Q).",
			Image = t1.LOGO,
			ImageSize = 40
		})
		Settings3.tab:Button({
			Title = "Unload NEOX HUB",
			Callback = function()
				t1.unload()
			end
		})

		local t23 = {
			current = nil,
			savedAt = nil,
			savedText = nil,
			selected = nil,
			typed = "",
			importText = "",
			autoSave = false,
			resetArmed = 0,
			building = true,
			PROFILES = t1.DIR .. "/profiles",
			AUTOLOAD = t1.DIR .. "/autoload.txt"
		}

		t23.canFiles = type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
		t23.ensureFolders = function()
			if type(makefolder) ~= "function" then
				return false
			end

			for _, v in ipairs({
				"NEOX HUB",
				t1.DIR,
				t23.PROFILES
			}) do
				pcall(function()
					if not (type(isfolder) == "function" and isfolder(v)) then
						makefolder(v)
					end
				end)
			end

			return true
		end
		t23.clean = function(p126)
			return (string.gsub(string.gsub(string.gsub(tostring(p126 or ""), "[^%w%-_ ]", ""), "^%s+", ""), "%s+$", ""))
		end
		t23.path = function(p127)
			return t23.PROFILES .. "/" .. p127 .. ".json"
		end
		t23.list = function()
			local t24 = {}

			if type(listfiles) ~= "function" then
				return t24
			end

			local ok2, result2 = pcall(listfiles, t23.PROFILES)

			if not ok2 or type(result2) ~= "table" then
				return t24
			end

			for _, v in ipairs(result2) do
				local v272 = string.match(tostring(v), "([^/\\]+)%.json$")

				if v272 then
					table.insert(t24, v272)
				end
			end

			table.sort(t24)

			return t24
		end

		local function v273(p128)
			local Value = p128.obj.Value

			if p128.kind == "Color" then
				local ok2, result2 = pcall(function()
					return Value:ToHex()
				end)
				local v277 = ok2 and result2 or nil

				return v277
			end

			if not (p128.kind == "Dropdown" and p128.obj.Multi) then
				local kind = type(Value)

				if kind ~= "boolean" and kind ~= "number" and kind ~= "string" then
					return nil
				end

				return Value
			end

			local t25 = {}
			local v280 = type(Value) == "table" and Value or {}

			for k, v in pairs(v280) do
				if v then
					t25[#t25 + 1] = tostring(k)
				end
			end

			table.sort(t25)

			return t25
		end

		t23.payload = function()
			local t26 = {}
			local v284, v285, v286 = ipairs(t1.order)
			local v287 = geniter(v284, v285, v286)

			while true do
				local v288 = table.pack(v287())

				if not v288[1] then
					break
				end

				local v289 = v288[3]
				local v290 = t1.Registry[v289]

				if v290.nosave then
					local v291

					if v291 ~= nil then
						t26[v289] = {
							kind = v290.kind,
							value = v291
						}
					end
				else
					local exitTo

					repeat
						local v293 = v273(v290)

						exitTo = nil

						while true do
							v293 = v293 or nil

							if v293 ~= nil then
								t26[v289] = {
									kind = v290.kind,
									value = v293
								}
							end

							local v294 = table.pack(v287())

							if not v294[1] then
								break
							end

							v289 = v294[3]
							v290 = t1.Registry[v289]
							v293 = not v290.nosave

							if not v293 then
								continue
							end

							exitTo = 1

							break
						end
					until exitTo ~= 1

					return t26
				end
			end

			return t26
		end

		local t27 = {
			Input = 1,
			Dropdown = 2,
			Slider = 3,
			Color = 4,
			Toggle = 5
		}

		t23.apply = function(p129)
			if type(p129) ~= "table" then
				return 0
			end

			local t28 = {}

			for k, v in pairs(p129) do
				local v299 = t1.Registry[k]

				if v299 and not v299.nosave and type(v) == "table" and v.value ~= nil then
					table.insert(t28, {
						entry = v299,
						value = v.value
					})
				end
			end

			table.sort(t28, function(p130, p131)
				local v300 = t27[p130.entry.kind] or 6
				local v301 = t27[p131.entry.kind] or 6

				if v300 == v301 then
					return p130.entry.order < p131.entry.order
				end

				return v300 < v301
			end)

			local n3 = 0

			for _, v in ipairs(t28) do
				if v.entry.obj.Value ~= v.value or type(v.value) == "table" then
					if pcall(function()
						v.entry.obj:SetValue(v.value)
					end) then
						n3 += 1
					end
				else
					n3 += 1
				end
			end

			return n3
		end
		t23.encode = function(p132)
			local ok2, result2 = pcall(function()
				return HttpService2:JSONEncode(p132)
			end)
			local v307 = ok2 and result2 or nil

			return v307
		end
		t23.decode = function(p133)
			local ok2, result2 = pcall(function()
				return HttpService2:JSONDecode(p133)
			end)
			local v310 = ok2 and result2 or nil

			return v310
		end
		t23.ago = function(p134)
			if not p134 then
				return "never"
			end

			local v311 = math.max(0, math.floor(os.clock() - p134))

			if v311 < 60 then
				return v311 .. "s ago"
			end

			if v311 < 3600 then
				return math.floor(v311 / 60) .. "m ago"
			end

			return math.floor(v311 / 3600) .. "h ago"
		end
		t23.autoName = function()
			if not t23.canFiles then
				return nil
			end

			local ok2, result2 = pcall(isfile, t23.AUTOLOAD)

			if not ok2 or not result2 then
				return nil
			end

			local ok3, result3 = pcall(readfile, t23.AUTOLOAD)
			local v316 = ok3 and t23.clean(result3) or ""

			return v316 ~= "" and v316 or nil
		end
		t23.status = function()
			if not t23.statusRef then
				return
			end

			local v318 = "Current: " .. (t23.current or "none loaded")
			local v319 = "Last saved: " .. t23.ago(t23.savedAt)
			local autoLoad = t23.autoName() or "off"
			local t29 = {
				v318,
				v319,
				"Auto load: " .. autoLoad
			}

			if not t23.canFiles then
				t29 = {
					"Your executor cannot save files.",
					"Use Export / Import with the clipboard instead."
				}
			end

			pcall(function()
				t23.statusRef:SetDesc(table.concat(t29, "\n"))
			end)
		end
		t23.refresh = function(p135)
			if not t23.drop then
				return
			end

			local v321 = t23.list()

			pcall(function()
				t23.drop:Refresh(v321)
			end)

			if p135 and table.find(v321, p135) then
				t23.selected = p135
				pcall(function()
					t23.drop:Select(p135)
				end)
			end
		end
		t23.save = function(p136, p137)
			local v322 = t23.clean(p136)

			if v322 == "" then
				v190("Config", "Type a config name first.")

				return false
			end

			local v323 = t23.encode(t23.payload())

			if t23.canFiles and v323 and t23.ensureFolders() then
				if pcall(writefile, t23.path(v322), v323) then
					local now = os.clock()

					t23.current = v322
					t23.savedAt = now
					t23.savedText = v323

					if not p137 then
						v190("Config Saved", "Saved as \"" .. v322 .. "\".")
					end

					t23.refresh(v322)
					t23.status()

					return true
				end
			end

			v190("Save Failed", t23.canFiles and "Could not write the config file." or "Your executor does not support saving files.")

			return false
		end
		t23.load = function(p138, p139)
			local v325 = t23.clean(p138)
			local ok2, result2 = pcall(readfile, t23.path(v325))
			local v328 = ok2 and t23.decode(result2) or nil

			if type(v328) ~= "table" then
				if not p139 then
					v190("Load Failed", "Could not read \"" .. v325 .. "\".")
				end

				return false
			end

			local v329 = t23.apply(v328)

			t23.current = v325
			t23.savedText = t23.encode(t23.payload())

			if not p139 then
				v190("Config Loaded", "\"" .. v325 .. "\": applied " .. v329 .. " settings.")
			end

			t23.status()

			return true, v329
		end

		local function v330()
			if t23.selected then
				return true
			end

			v190("Config", "Pick a config in Select Config first.")

			return false
		end

		t23.statusRef = t1.section("Config", "Status"):Paragraph({
			Title = "Profile Status",
			Desc = ""
		})

		local Config = t1.section("Config", "My Configs")

		t23.drop = Config:Dropdown({
			Title = "Select Config",
			Values = t23.list(),
			Value = nil,
			Callback = function(p140)
				local v332 = type(p140) == "table" and p140[1]
				local v333 = v332 or p140

				t23.selected = v333 and t23.clean(v333) or nil
			end
		})
		Config:Input({
			Title = "Config Name",
			Value = "",
			Placeholder = "e.g. Main Farm",
			Callback = function(p141)
				t23.typed = tostring(p141 or "")
			end
		})
		Config:Button({
			Title = "Save As New / Update",
			Callback = function()
				local selected = t23.clean(t23.typed)

				if selected == "" then
					selected = t23.selected or ""
				end

				t23.save(selected)
			end
		})
		Config:Button({
			Title = "Load Selected",
			Callback = function()
				if v330() then
					t23.load(t23.selected)
				end
			end
		})
		Config:Button({
			Title = "Overwrite Selected",
			Callback = function()
				if v330() then
					t23.save(t23.selected)
				end
			end
		})
		Config:Button({
			Title = "Rename Selected",
			Callback = function()
				if not v330() then
					return
				end

				local selected = t23.selected
				local v336 = t23.clean(t23.typed)

				if v336 == "" or v336 == selected then
					v190("Config", "Type the new name in Config Name first.")

					return
				end

				local ok2, result2 = pcall(readfile, t23.path(selected))

				if ok2 and type(result2) == "string" then
					if pcall(writefile, t23.path(v336), result2) then
						if type(delfile) == "function" then
							pcall(delfile, t23.path(selected))
						end

						if t23.autoName() == selected then
							pcall(writefile, t23.AUTOLOAD, v336)
						end

						if t23.current == selected then
							t23.current = v336
						end

						v190("Config", "Renamed to \"" .. v336 .. "\".")
						t23.refresh(v336)
						t23.status()

						return
					end
				end

				v190("Rename Failed", "Could not rename that config.")
			end
		})
		Config:Button({
			Title = "Delete Selected",
			Callback = function()
				if not v330() then
					return
				end

				local selected = t23.selected
				local ok2, result2 = pcall(isfile, t23.path(selected))

				if not t23.canFiles or type(delfile) ~= "function" or not ok2 or not result2 then
					v190("Delete Failed", "Could not delete that config.")

					return
				end

				pcall(delfile, t23.path(selected))

				if t23.autoName() == selected then
					pcall(delfile, t23.AUTOLOAD)
				end

				if t23.current == selected then
					t23.current = nil
				end

				v190("Config", "Deleted \"" .. selected .. "\".")
				t23.selected = nil
				t23.refresh()
				t23.status()
			end
		})

		local Config2 = t1.section("Config", "Automatic")

		Config2:Toggle({
			Title = "Auto Load Selected Config On Start",
			Value = t23.autoName() ~= nil,
			Callback = function(p142)
				if t23.building then
					return
				end

				if p142 and t23.autoName() and not t23.selected and not t23.current then
					return
				end

				if p142 then
					local selected = t23.selected or t23.current

					if not selected then
						v190("Config", "Pick or save a config first, then turn this on.")

						return
					end

					t23.ensureFolders()
					pcall(writefile, t23.AUTOLOAD, selected)
					v190("Config", "\"" .. selected .. "\" will load when the script starts.")
				elseif t23.canFiles and type(delfile) == "function" then
					pcall(delfile, t23.AUTOLOAD)
				end

				t23.status()
			end
		})
		Config2:Toggle({
			Title = "Auto Save Current Config",
			Value = false,
			Callback = function(p143)
				if t23.building then
					return
				end

				t23.autoSave = p143 == true

				if t23.autoSave and not t23.current then
					v190("Config", "Load or save a config first; auto save keeps that one up to date.")
				end
			end
		})

		local Config3 = t1.section("Config", "Clipboard")

		Config3:Button({
			Title = "Export Settings To Clipboard",
			Callback = function()
				local v345 = t23.encode(t23.payload())
				local setclipboard_ = setclipboard or toclipboard

				if v345 then
					if type(setclipboard_) == "function" and pcall(setclipboard_, v345) then
						v190("Exported", "Settings copied to clipboard.")

						return
					end
				end

				v190("Export Failed", "Your executor does not support the clipboard.")
			end
		})
		Config3:Input({
			Title = "Paste Settings",
			Value = "",
			Placeholder = "Paste exported settings here",
			Callback = function(p144)
				t23.importText = tostring(p144 or "")
			end
		})
		Config3:Button({
			Title = "Import Pasted Settings",
			Callback = function()
				local v347 = string.match(tostring(t23.importText or ""), "^%s*(.-)%s*$")

				if v347 == "" then
					v190("Import Failed", "Paste exported settings into the box first.")

					return
				end

				local v348 = t23.decode(v347)

				if type(v348) ~= "table" then
					v190("Import Failed", "That is not valid exported settings.")

					return
				end

				local v349 = t23.apply(v348)

				if v349 == 0 then
					v190("Import Failed", "Nothing in there matched this script.")

					return
				end

				v190("Imported", "Applied " .. v349 .. " settings. Save them as a config to keep them.")
			end
		})
		t1.section("Config", "Reset"):Button({
			Title = "Reset All Settings To Default",
			Callback = function()
				if os.clock() - t23.resetArmed > 4 then
					t23.resetArmed = os.clock()
					v190("Reset", "Tap again within 4 seconds to reset every setting to default.")

					return
				end

				t23.resetArmed = 0

				local t30 = {}

				for _, v in ipairs(t1.order) do
					local v353 = t1.Registry[v]

					if not (v353.default == nil or v353.nosave) then
						local default = v353.default

						if v353.kind == "Color" then
							local ok2, result2 = pcall(function()
								return default:ToHex()
							end)

							default = ok2 and result2 or nil
						end

						if default ~= nil then
							t30[v] = {
								kind = v353.kind,
								value = default
							}
						end
					end
				end

				local v357 = t23.apply(t30)

				t23.current = nil
				t23.status()
				v190("Reset", "Reset " .. v357 .. " settings to default.")
			end
		})
		t23.building = false
		t23.status()
		task.spawn(function()
			while t1.alive do
				task.wait(60)

				if not t1.alive then
					break
				end

				if t23.autoSave then
					if t23.current and t23.canFiles then
						local v358 = t23.encode(t23.payload())

						if v358 and v358 ~= t23.savedText then
							t23.save(t23.current, true)
						end
					end
				end

				t23.status()
			end
		end)
		pcall(function()
			u63:SelectTab(1)
		end)
		v190(t1.TITLE, "Loaded Successfully! Press Q to hide or show the menu.")
		task.delay(1, function()
			if not t1.alive then
				return
			end

			local v359 = t23.autoName()

			if not v359 then
				return
			end

			local v360, v361 = t23.load(v359, true)

			if v360 then
				t23.refresh(v359)
				v190("Config Auto-Loaded", "\"" .. v359 .. "\": applied " .. tostring(v361) .. " settings.")
			end
		end)
	end
	t1.unload = function()
		if not t1.alive then
			return
		end

		for _, v in ipairs(t1.order) do
			local v364 = t1.Registry[v]

			if v364.kind == "Toggle" and v364.obj.Value == true and v364.default ~= true then
				pcall(function()
					v364.obj:SetValue(false)
				end)
			end
		end

		for _, unloadHook in ipairs(t1.unloadHooks) do
			pcall(unloadHook)
		end

		t1.alive = false

		for _, connection in ipairs(t1.connections) do
			pcall(function()
				connection:Disconnect()
			end)
		end

		table.clear(t1.connections)

		if not t1.windowGone then
			t1.windowGone = true
			pcall(function()
				u63:Destroy()
			end)
		end

		if _G_.NEOX_LTF_Unload == t1.unload then
			_G_.NEOX_LTF_Unload = nil
		end
	end
	_G_.NEOX_LTF_Unload = t1.unload

	return t8
end

local v369 = v14()
local t31 = {
	Config = {
		SaveFolder = "NEOX HUB/+1 Loot To Forge",
		LoadTimeout = 30,
		RemoteTimeout = 10,
		RequireTimeout = 3,
		MaxFailures = 5,
		FailWindow = 10,
		AlertTries = 20,
		AlertDelay = 0.5,
		TickDelay = 0.15,
		StatusInterval = 1.5,
		PumpInterval = 0.2,
		OwnedOresLabel = "Owned ores",
		AcquireRounds = 5,
		StoneWorkers = 16,
		StoneCallsPerWorker = 25,
		EggFarmWorkers = 16,
		EggFarmCalls = 25,
		TurboFarmWorkers = 24,
		TurboFarmCalls = 35,
		TurboBurstCount = 10000,
		PetInterval = 0.5,
		PetDeployInterval = 15,
		TowerWorkers = 16,
		CoinFarmTimeout = 600,
		TowerCallsPerWorker = 15,
		GearForgeTries = 15,
		GearEnhanceTries = 2,
		GearEnhanceWorkers = 8,
		SlotEnhanceRounds = 200,
		ClickInterval = 0.12,
		ForgeTargets = {
			{
				name = "Great Weapon",
				forgeType = "Weapon",
				ores = 13
			},
			{
				name = "Katana",
				forgeType = "Weapon",
				ores = 4
			},
			{
				name = "Armor",
				forgeType = "Armor",
				ores = 11
			},
			{
				name = "Hat",
				forgeType = "Armor",
				ores = 4
			}
		},
		GearSlots = {
			{
				slot = "Weapon",
				forgeType = "Weapon",
				ores = 13
			},
			{
				slot = "Armor",
				forgeType = "Armor",
				ores = 11
			},
			{
				slot = "Hat",
				forgeType = "Armor",
				ores = 4
			}
		},
		GearTypes = {
			"Weapon",
			"Armor",
			"Hat"
		},
		EnchantPriority = {
			"Poison_3",
			"Thunder_3",
			"Ice_3",
			"Fire_3",
			"Poison_2",
			"Thunder_2",
			"Ice_2",
			"Fire_2"
		},
		RuneMinTier = 2,
		EnchantRefill = 50,
		ForgeCountMax = 30,
		PlanSlice = 0.004,
		HuntBatch = 40,
		HuntWorkers = 4,
		HuntMaxForges = 4000,
		HuntTargetHits = 3,
		IndexInterval = 60,
		IndexLevelClaims = 50,
		ClaimIdScan = 20,
		LookKinds = {
			"Ore",
			"EnchStone",
			"Weapon",
			"Armor",
			"Material",
			"Class",
			"Pet",
			"Egg",
			"Food"
		},
		TokenShopInterval = 60,
		ClaimInterval = 30,
		SeasonInterval = 60,
		BossCards = 8,
		BossAttackIds = {
			Katana = "K_ATK_1",
			Great = "G_ATK_1"
		},
		BossHitsPerTick = 30,
		BossHitGap = 0.02,
		BossJoinSettle = 1,
		BossClaimDelay = 3.5,
		BossStandHeight = 3,
		BossStandBack = 8,
		BossReach = 25,
		UpgradeInterval = 5,
		EquipInterval = 3,
		SellInterval = 1,
		RebirthInterval = 2,
		BossInterval = 1,
		BossHopInterval = 5,
		BossHopAfter = 8,
		BossLootTimeout = 30,
		BossHopFlag = "bosshop.txt",
		BossHopResume = 180,
		BossHopServers = "bossservers.json",
		HopListTtl = 120,
		HopBackoffStart = 5,
		HopBackoffMax = 60,
		HopGiveUp = 8,
		HopStall = 30,
		HopGap = 15,
		TrainRejoinDelay = 0.3,
		TrainWatchdog = 3,
		TrainAcceptWait = 1.5,
		TrainExitTries = 3,
		TrainSettle = 0.5,
		WarnCooldown = 30,
		WarnMemory = 64,
		KillAuraInterval = 0.12,
		KillDamage = 1e30,
		RaceRollDelay = 0.15,
		RaceResultWait = 2,
		RaceProtectRarity = "Mythic",
		RaceSlots = {
			"Equipped",
			"Slot 1",
			"Slot 2",
			"Slot 3"
		},
		RejoinDelay = 5,
		CodeReplyWait = 1.5,
		Codes = {
			"100000CCU",
			"50000CCU",
			"30000CCU",
			"20000CCU"
		},
		Needs = {
			AutoBattle = {
				"Utils.CommunicationUtils",
				"CTRL.EnemyCTRL",
				"Config.Stage.Helper"
			},
			AutoCheckIn = {
				"LocalData.PlanKData",
				"Remote.PlanKing_Server.TryClaimRE",
				"Config.PlanK.Config"
			},
			AutoTokenShop = {
				"Config.TokenShop.Config",
				"Remote.TokenShop_Server.OpenGoodsRE",
				"Remote.TokenShop_Server.ExchangeGoodsRF"
			},
			KillAura = { "Utils.CommunicationUtils" },
			CollectOre = {
				"Remote.Stage_Server.StageFinishedRF",
				"Remote.Stage_Server.GetOreRF",
				"Remote.Stage_Server.ClaimedAllOreRE",
				"Config.Stage.Helper",
				"Config.Ore.Config"
			},
			SuperLootAura = {
				"Remote.SuperLoot_Server.KillSuperLootRE",
				"Remote.SuperLoot_Server.RefreshSuperLootRE",
				"Remote.Stage_Server.GetOreRF"
			},
			AutoWorldBoss = {
				"Remote.WorldBoss_Server.IntoWorldBossFightRE",
				"Remote.WorldBoss_Server.ExitWorldBossFightRE",
				"Remote.WorldBoss_Server.BossDeadRE",
				"Remote.Attack_Server.UseAnyATKRE",
				"Remote.Attack_Server.AttackEnemyServiceRE"
			},
			AutoIndex = {
				"Remote.Forge_Server.ForgeRF",
				"Remote.Index_Server.TryClaimIndexExpRF",
				"Utils.ForgeUtils",
				"Config.Weapon.Config",
				"Config.Armor.Config"
			},
			MaxGear = {
				"Utils.BalanceUtils",
				"Remote.Forge_Server.ForgeRF",
				"Remote.Backpack_Server.EnhantEquipmentRF",
				"Remote.Backpack_Server.EnchantRE",
				"Config.Enhant.Config",
				"Config.EnchStone.Show"
			},
			AutoEquip = {
				"Utils.BalanceUtils",
				"Remote.Backpack_Server.TryEquipItemRE",
				"Config.Weapon.Helper",
				"Config.Armor.Helper"
			},
			AutoForge = {
				"Remote.Forge_Server.ForgeRF",
				"Remote.Backpack_Server.TrySellItemRE",
				"Config.Ore.Config"
			},
			AutoSell = {
				"Remote.Backpack_Server.TrySellItemRE",
				"Config.Weapon.Config",
				"Config.Armor.Config"
			},
			AutoTrain = {
				"Remote.Train_Server.IntoAutoTrainRE",
				"Remote.Train_Server.ExitAutoTrainRE",
				"Config.TrainArea.Config"
			},
			AutoRebirth = {
				"Remote.Rebirth_Server.TryRebirthRE",
				"Config.Rebirth.Helper"
			},
			AutoUpgrade = {
				"Remote.Upgrade_Server.UpgradeOnceRE",
				"Config.Upgrade.Config"
			},
			AutoTower = {
				"Remote.Dungeon_Server.TryIntoDungeonRF",
				"Remote.Dungeon_Server.StartRoundRE",
				"Remote.Dungeon_Server.CompleteRoundRF",
				"Config.Dungeon.Config.LootTab"
			},
			RaceBuyRolls = {
				"Config.Season.GoodsConfig",
				"Remote.Season_Server.ExchangeGoodsRE",
				"LocalData.ClassData"
			},
			AutoSeason = {
				"Remote.Season_Server.TryClaimDailyTicRE",
				"Remote.Season_Server.ExchangeGoodsRE",
				"Remote.Season_Server.LuckRE",
				"Config.Season.GoodsConfig"
			},
			AutoClaim = {
				"Remote.Offline_Server.TryClaimOfflineRewardRE",
				"Remote.Online_Server.TryClaimRE"
			},
			AutoRace = {
				"Remote.Class_Server.LuckOnceRE",
				"Config.Class.Config"
			},
			AutoBestRace = {
				"Remote.Class_Server.ChangeEquipedIndexRE",
				"Config.Class.Config"
			},
			AutoHatchEgg = {
				"Remote.Pet_Server.TryHatchEggRE",
				"Remote.Pet_Server.TryOpenEggRE",
				"Config.Egg.Config"
			},
			AutoEquipPet = {
				"Remote.Pet_Server.IsEquipPetRE",
				"Utils.BalanceUtils",
				"Config.Pet.Config"
			},
			AutoFeedPet = {
				"Remote.Pet_Server.FeedPetRE",
				"Config.Pet.Helper",
				"Config.Food.Config"
			},
			AutoDeployPet = {
				"Remote.Pet_Server.IsDeployPetRE",
				"Remote.Pet_Server.ClaimAllDeployRewardRE",
				"Config.Pet.Config"
			},
			AutoSellPet = {
				"Remote.Pet_Server.DeleteRE",
				"Config.Pet.Config",
				"Config.Egg.Config"
			},
			KeepOre = { "Remote.Stage_Server.LostAllOreRF" }
		},
		KaitunToggles = {
			"MaxGear",
			"AutoEquip",
			"AutoForge",
			"AutoSell",
			"AutoTrain",
			"AutoRebirth",
			"AutoUpgrade",
			"AutoClaim",
			"AutoCheckIn",
			"AutoSeason",
			"KillAura",
			"SuperLootAura",
			"AutoWorldBoss",
			"AutoTower",
			"GodMode",
			"AutoBestRace",
			"AutoHatchEgg",
			"AutoEquipPet",
			"AutoFeedPet",
			"AutoDeployPet"
		}
	}
}
local Config = t31.Config
local Remote = ReplicatedStorage:WaitForChild("Remote", Config.LoadTimeout)
local Config2 = ReplicatedStorage:WaitForChild("Config", Config.LoadTimeout)

t31.State = {
	Alive = true,
	Busy = false,
	Rolling = false,
	SavedSpot = nil,
	Rejoining = false,
	Lock = nil,
	LockOwner = nil,
	LockTime = 0,
	Profile = nil,
	ProfileTime = 0,
	ProfileCacheTtl = 0.35,
	Failures = {},
	Halted = {},
	InTower = false,
	Entering = false,
	GearForged = false,
	TrainArea = nil,
	TrainPending = nil,
	TrainEntering = false,
	TrainGen = 0,
	TrainFiredAt = 0,
	TrainRebirth = nil,
	BossReturn = nil,
	TrainLevel = nil,
	TrainNilSince = nil,
	Warned = {},
	WarnedCount = 0,
	LastRun = {},
	RemoteCache = {},
	RemoteMiss = {},
	JobRunning = {},
	WorkerBatches = {},
	ChildThreads = {},
	JobGroups = {},
	JobStats = {},
	ScheduleCursor = 0,
	LootPending = {},
	LootQueue = {},
	LootSeen = {},
	GearNote = nil,
	IndexNote = nil,
	TowerLoot = 0,
	OreLabels = {},
	GearLabels = {},
	SpawnLabels = {},
	BossHopping = false,
	HopFails = 0,
	HopBackoff = nil,
	HopBlockedUntil = 0,
	HopQueued = false,
	BossDone = nil,
	MissingLabels = {},
	OreStage = {},
	Plans = {},
	Runes = nil,
	Conns = {},
	AuraCursor = 0,
	Opt = {
		MaxGear = false,
		AutoEquip = false,
		EnhanceTarget = 20,
		GearForge = true,
		GearEnchant = true,
		GearEnhance = true,
		EnchantPriority = {},
		EnhanceSlot = nil,
		ForgeSellJunk = false,
		ForgePerTick = 10,
		BossCards = true,
		SeasonSpin = true,
		SeasonSpinBatch = 10,
		SeasonGoods = {},
		AutoBestRace = false,
		GodMode = false,
		KeepOre = false,
		CollectOre = false,
		Stage = "Stage_27",
		CollectRarities = {},
		KillAura = false,
		AutoBattle = false,
		AutoCheckIn = false,
		TokenReveal = true,
		TokenTargets = {},
		TokenSkipOwned = true,
		AuraMapWide = true,
		AuraRange = 0,
		AuraBatch = 60,
		AuraBurst = 10,
		AuraInterval = 0.12,
		AuraDamage = 1e30,
		AuraCritical = true,
		AuraSuper = true,
		AuraTarget = "All",
		AutoCollectDrops = true,
		JobTimeout = 60,
		WorkerLimit = 16,
		ParallelJobs = 4,
		SuperLootAura = false,
		AutoWorldBoss = false,
		BossHop = false,
		BossWaitMinutes = 2.5,
		AutoForge = false,
		ForgeTarget = nil,
		ForgeOre = nil,
		ForgeRarities = {},
		KeepPerOre = 0,
		BestOreFirst = false,
		AutoSell = false,
		SellTypes = {
			Weapon = true,
			Armor = true,
			Hat = true
		},
		SellRarities = {},
		KeepPerItem = 1,
		AutoIndex = false,
		IndexTypes = {
			Weapon = true,
			Armor = true,
			Hat = true
		},
		MissingItem = nil,
		AutoTrain = false,
		AutoClick = false,
		AutoRebirth = false,
		AutoUpgrade = false,
		Upgrades = {},
		AutoClaim = false,
		AutoSeason = false,
		AutoTokenShop = false,
		AutoTower = false,
		AutoRace = false,
		RaceTargets = {},
		RaceMinLevel = nil,
		RaceStar = 0,
		RaceSlot = "Equipped",
		RaceLock = false,
		RaceProtect = false,
		RaceBuyRolls = true,
		RaceAnim = false,
		AutoHatchEgg = false,
		TargetPet = nil,
		TargetPetCopies = 1,
		AutoChaseTargetPet = false,
		AutoLockTargetPet = true,
		HatchBestFirst = true,
		SkipEggAnim = true,
		AutoEquipPet = false,
		AutoFeedPet = false,
		AutoDeployPet = false,
		AutoSellPet = false,
		DeletePetRarities = {
			Common = true,
			UnCommon = true,
			Rare = true
		},
		KeepBestPets = 6,
		AutoDeleteEggs = false,
		KeepPerEgg = 10,
		EggFarmRounds = 10,
		CoinTarget = 50000,
		SpawnItem = nil,
		SpawnAmount = 1000,
		TurboSpawn = false,
		TurboBurst = 10000,
		PotionAmount = 1000,
		SpawnGear = nil,
		GearCopies = 1,
		SpeedOn = false,
		WalkSpeed = 60,
		InfJump = false,
		AutoRejoin = false,
		LowGraphics = false
	}
}

local State = t31.State

t31.GameLib = {
	Loaded = {},
	Failed = {},
	Apis = {},
	Deferred = {}
}
t31.GameLib.RequireAsGame = function(p145)
	local u375 = false
	local u376 = false
	local u377
	local v378 = t31.Util.Child(function()
		pcall(setthreadidentity, 2)

		local ok, result = pcall(getthreadidentity)

		if ok and result == 2 then
			local ok2, result2 = pcall(require, p145)

			u376 = ok2
			u377 = result2
			u375 = true
		else
			u375 = true
		end
	end)
	local v383 = os.clock() + Config.RequireTimeout

	while not u375 and os.clock() < v383 do
		task.wait()
	end

	if u375 then
		return u376, u377
	end

	pcall(task.cancel, v378)

	return false, "module require timed out"
end
t31.GameLib.Require = function(p146)
	local v384 = t31.GameLib.Loaded[p146]

	if v384 == nil then
		if not t31.GameLib.Failed[p146] then
			local u385
			local v386 = t31.Util.Child(function()
				u385 = table.pack(pcall(require, p146))
			end)
			local v387 = os.clock() + Config.RequireTimeout

			while not u385 and os.clock() < v387 do
				task.wait()
			end

			if not u385 then
				pcall(task.cancel, v386)
				u385 = {
					false,
					"module require timed out"
				}
			end

			local v388 = u385[2]

			if not u385[1] then
				local v389 = v388
				local v390, v391 = t31.GameLib.RequireAsGame(p146)

				v388 = v391

				if not v390 then
					t31.GameLib.Failed[p146] = tostring(v389)
					warn("[NEOX HUB] require", p146:GetFullName(), v389)

					return nil
				end
			end

			t31.GameLib.Loaded[p146] = v388

			return v388
		end
	end

	return v384
end
t31.GameLib.CallAsGame = function(p147, ...)
	local v392 = table.pack(...)
	local u393
	local v394 = t31.Util.Child(function()
		pcall(setthreadidentity, 2)
		u393 = table.pack(pcall(p147, table.unpack(v392, 1, v392.n)))
	end)
	local v395 = os.clock() + Config.RequireTimeout

	while not u393 and os.clock() < v395 do
		task.wait()
	end

	if u393 then
		return table.unpack(u393, 1, u393.n)
	end

	pcall(task.cancel, v394)

	return false, "game call timed out"
end
t31.GameLib.Call = function(p148, ...)
	local v396

	if t31.GameLib.Deferred[p148] then
		v396 = table.pack(t31.GameLib.CallAsGame(p148, ...))

		if not v396[1] then
			error(v396[2], 0)
		end

		return table.unpack(v396, 2, v396.n)
	end

	local v397 = table.pack(pcall(p148, ...))

	if not v397[1] then
		if tostring(v397[2]):find("non-RobloxScript", 1, true) then
			t31.GameLib.Deferred[p148] = true
			v396 = table.pack(t31.GameLib.CallAsGame(p148, ...))

			if not v396[1] then
				error(v396[2], 0)
			end

			return table.unpack(v396, 2, v396.n)
		end
	end

	if not v397[1] then
		error(v397[2], 0)
	end

	return table.unpack(v397, 2, v397.n)
end
t31.GameLib.Api = function(p149)
	local v398 = t31.GameLib.Apis[p149]

	if v398 then
		return v398
	end

	local v399 = t31.GameLib.Need(p149)
	local obj = setmetatable({}, {
		__index = function(p150, p151)
			local v401 = v399[p151]

			if type(v401) ~= "function" then
				return v401
			end

			local function v402(...)
				return t31.GameLib.Call(v401, ...)
			end

			rawset(p150, p151, v402)

			return v402
		end
	})

	t31.GameLib.Apis[p149] = obj

	return obj
end

local function need(p152)
	local v404 = t31.GameLib.Require(p152)

	if v404 == nil then
		error(("game data %s.%s can't be read on this executor"):format(p152.Parent.Name, p152.Name), 0)
	end

	return v404
end

t31.GameLib.Need = need
t31.GameLib.Find = function(p153)
	local v405 = ReplicatedStorage

	for match in p153:gmatch("[^%.]+") do
		v405 = v405 and v405:FindFirstChild(match)
	end

	if v405 then
		return v405
	end

	local match, v408 = p153:match("^Remote%.([^%.]+)%.([^%.]+)$")

	return match and t31.Util.FindRemote(match, v408)
end
t31.GameLib.Missing = function()
	local t32 = {}

	for k, need2 in pairs(Config.Needs) do
		for _, v in ipairs(need2) do
			if not t31.GameLib.Find(v) then
				t32[k] = t32[k] or {}
				table.insert(t32[k], v)
			end
		end
	end

	return t32
end

for _, v in ipairs({
	"Util",
	"Data",
	"Stage",
	"Ore",
	"Spawn",
	"Potion",
	"Forge",
	"Sell",
	"Gear",
	"Index",
	"Level",
	"Upgrade",
	"Tower",
	"Boss",
	"Season",
	"Claim",
	"TokenShop",
	"Look",
	"SuperLoot",
	"Combat",
	"Guard",
	"Race",
	"Pet",
	"Movement",
	"Session",
	"Scheduler"
}) do
	t31[v] = {}
end

t31.Util.FindRemote = function(p154, p155)
	if not Remote then
		return nil
	end

	local v416 = p154 .. "." .. p155
	local v417 = State.RemoteCache[v416]

	if v417 and v417:IsDescendantOf(Remote) then
		return v417
	end

	State.RemoteCache[v416] = nil

	local v418 = State.RemoteMiss[v416]

	if v418 and os.clock() - v418 < 15 then
		return nil
	end

	local v419 = Remote:FindFirstChild(p154 .. "_Server") or Remote:FindFirstChild(p154)

	if v419 then
		local v420 = v419:FindFirstChild(p155)

		if v420 and (v420:IsA("RemoteEvent") or v420:IsA("RemoteFunction")) then
			State.RemoteCache[v416] = v420

			return v420
		end
	end

	for _, descendant in ipairs(Remote:GetDescendants()) do
		if descendant.Name ~= p155 or not (descendant:IsA("RemoteEvent") or descendant:IsA("RemoteFunction")) then
			continue
		end

		if not (descendant.Parent and descendant.Parent.Name or ""):find("^" .. p154) then
			continue
		end

		State.RemoteCache[v416] = descendant

		return descendant
	end

	for _, descendant in ipairs(Remote:GetDescendants()) do
		if descendant.Name ~= p155 or not (descendant:IsA("RemoteEvent") or descendant:IsA("RemoteFunction")) then
			continue
		end

		State.RemoteCache[v416] = descendant

		return descendant
	end

	State.RemoteMiss[v416] = os.clock()

	return nil
end
t31.Util.Remote = function(p156, p157)
	local v425 = t31.Util.FindRemote(p156, p157)

	if v425 then
		return v425
	end

	local v426 = Remote and (Remote:FindFirstChild(p156 .. "_Server") or Remote:WaitForChild(p156, Config.RemoteTimeout))
	local v427 = v426 and v426:WaitForChild(p157, Config.RemoteTimeout) or t31.Util.FindRemote(p156, p157)

	if not v427 then
		error(("remote %s.%s not found"):format(p156, p157), 0)
	end

	return v427
end
t31.Util.HttpGet = function(p158)
	local ok, result = pcall(function()
		return game:HttpGet(p158)
	end)

	if ok and type(result) == "string" then
		return result
	end

	local request_ = request or http_request or syn and syn.request or http and http.request

	if not request_ then
		return nil, tostring(result)
	end

	local ok2, result2 = pcall(request_, {
		Url = p158,
		Method = "GET"
	})

	if not ok2 then
		return nil, tostring(result2)
	end

	if type(result2) == "table" then
		if result2.StatusCode == 200 and type(result2.Body) == "string" then
			return result2.Body
		end
	end

	local v433
	local StatusCode = type(result2) == "table" and result2.StatusCode

	return v433, "HTTP " .. tostring(StatusCode)
end
t31.Util.Alert = function(p159, p160)
	warn("[NEOX HUB] menu:", p159, p160 or "")
	task.spawn(function()
		for i = 1, Config.AlertTries do
			if pcall(StarterGui.SetCore, StarterGui, "SendNotification", {
				Title = "NEOX HUB",
				Text = p159,
				Duration = 10
			}) then
				return
			end

			task.wait(Config.AlertDelay)
		end
	end)
end

do
	t31.Util.LoadLibrary = function()
		return v369
	end
end

t31.Util.WarnJob = function(p161, p162)
	local v436 = p161 .. tostring(p162):match("[^\n]*")
	local now = os.clock()
	local v438 = State.Warned[v436]

	if now - (v438 or -Config.WarnCooldown) < Config.WarnCooldown then
		return
	end

	if not State.Warned[v436] then
		State.WarnedCount += 1

		if Config.WarnMemory < State.WarnedCount then
			table.clear(State.Warned)
			State.WarnedCount = 1
		end
	end

	State.Warned[v436] = now
	warn("[NEOX HUB]", p161, p162)
end
t31.Util.Try = function(p163, ...)
	local ok, result = pcall(p163, ...)

	if not ok then
		warn("[NEOX HUB]", result)
	end

	return ok, result
end

do
	t31.Util.Tier = function(p164)
		return tonumber(tostring(p164):match("%d+")) or 0
	end
end

do
	t31.Util.Abbreviate = function(p165)
		local t33 = {
			"",
			"K",
			"M",
			"B",
			"T",
			"Qa",
			"Qi",
			"Sx",
			"Sp"
		}
		local n4 = 1

		while p165 >= 1000 and n4 < #t33 do
			p165 /= 1000
			n4 += 1
		end

		return (n4 == 1 and "%d%s" or "%.2f%s"):format(p165, t33[n4])
	end
end

t31.Util.HighestKey = function(p166)
	local v443
	local n5 = -1

	for k in pairs(p166) do
		local v446 = t31.Util.Tier(k)

		if n5 < v446 then
			v443 = k
			n5 = v446
		end
	end

	return v443
end

do
	local function child(p167)
		local v448 = coroutine.running()
		local v449 = State.ChildThreads[v448]

		if not v449 then
			v449 = {}
			State.ChildThreads[v448] = v449
		end

		local v450

		v450 = task.defer(function()
			p167()
			v449[v450] = nil

			if next(v449) == nil then
				State.ChildThreads[v448] = nil
			end
		end)
		v449[v450] = true

		return v450
	end

	t31.Util.Child = child
end

t31.Util.CancelTree = function(p168)
	if not p168 then
		return
	end

	local v451 = State.ChildThreads[p168] or {}

	for k in pairs(v451) do
		t31.Util.CancelTree(k)
	end

	State.ChildThreads[p168] = nil

	local v453 = State.WorkerBatches[p168] or {}

	for _, v in ipairs(v453) do
		t31.Util.CancelTree(v)
	end

	State.WorkerBatches[p168] = nil

	if State.LockOwner == p168 then
		State.Lock = nil
		State.LockOwner = nil
		State.LockTime = 0
	end

	for k, v in pairs(State.LootPending) do
		if v == p168 then
			State.LootPending[k] = nil
			State.LootSeen[k] = nil
		end
	end

	if coroutine.status(p168) ~= "dead" then
		pcall(task.cancel, p168)
	end
end

do
	t31.Util.WaitAll = function(p169, p170)
		local v458 = math.max(0, math.floor(p169))
		local n6 = 0
		local u460 = v458
		local u461
		local t34 = {}
		local v463 = coroutine.running()

		State.WorkerBatches[v463] = t34

		for i = 1, math.min(v458, math.clamp(State.Opt.WorkerLimit, 1, 32)) do
			table.insert(t34, task.defer(function()
				if State.Alive and n6 < v458 then
					repeat
						n6 += 1

						local ok, result = pcall(p170)

						if not ok then
							u461 = u461 or result
						end

						u460 -= 1
					until not State.Alive or not (n6 < v458)
				end
			end))
		end

		local v467 = os.clock() + Config.RemoteTimeout * 2

		while State.Alive and u460 > 0 and os.clock() < v467 do
			task.wait(0.05)
		end

		for _, v in ipairs(t34) do
			if coroutine.status(v) ~= "dead" then
				pcall(task.cancel, v)
			end
		end

		State.WorkerBatches[v463] = nil

		if State.Alive and u460 > 0 then
			error("worker batch timed out", 0)
		end

		if u461 then
			error(u461, 0)
		end

		return u460 == 0
	end
end

do
	t31.Util.RarityNames = function()
		local v470 = t31.GameLib.Api(Config2.Rarity.Helper)
		local t35 = {}
		local n7 = 1
		local n8 = 20
		local v474, v475, v476

		if not (n7 <= n8) then
			return t35
		end

		v474 = n7

		while true do
			v475 = v470.GetRarityByLevel(v474)

			if not v475 then
				break
			end

			table.insert(t35, v475)
			v476 += nil

			if nil <= 0 then
				if v476 >= nil then
					v474 = v476

					continue
				end
			elseif v476 <= nil then
				v474 = v476

				continue
			end

			break
		end

		return t35
	end
end

do
	local function allSet(p171)
		local t36 = {}

		for _, v in ipairs(p171) do
			t36[v] = true
		end

		return t36
	end

	t31.Util.AllSet = allSet
end

t31.Util.Exclusive = function(p172, p173, ...)
	local now = os.clock()

	if State.Lock and State.LockTime then
		if now - State.LockTime > 12 then
			State.Lock = nil
			State.LockOwner = nil
		end
	end

	if State.Lock then
		return false
	end

	local v482 = coroutine.running()

	for k, v in pairs(State.JobRunning) do
		if v == v482 or t31.Scheduler.Groups[k] then
			continue
		end

		return false
	end

	State.Lock = p172
	State.LockOwner = v482
	State.LockTime = now

	local v485 = table.pack(pcall(p173, ...))

	if State.LockOwner == v482 then
		State.Lock = nil
		State.LockOwner = nil
		State.LockTime = 0
	end

	if not v485[1] then
		error(v485[2], 0)
	end

	return true, table.unpack(v485, 2, v485.n)
end

do
	t31.Data.Get = function(p174)
		local now = os.clock()

		if not p174 and State.Profile and now - State.ProfileTime < State.ProfileCacheTtl then
			return State.Profile
		end

		local Profile = t31.Util.Remote("Profile", "GetTotalDataRF")
		local ok, profile = pcall(Profile.InvokeServer, Profile)

		if not ok or type(profile) ~= "table" then
			if State.Profile then
				return State.Profile
			end

			error("profile unavailable; retry after loading", 0)
		end

		State.Profile = profile
		State.ProfileTime = now

		return State.Profile
	end
end

t31.Data.Count = function(p175, p176)
	local n9 = 0

	for _, v in pairs(p175.Backpack.have) do
		if v.ID == p176 then
			n9 += v.Number or 1
		end
	end

	return n9
end
t31.Data.Uuid = function(p177, p178)
	for k, v in pairs(p177.Backpack.have) do
		if v.ID ~= p178 then
			continue
		end

		if (v.Number or 0) >= 1 then
			return k
		end
	end

	return nil
end
t31.Data.Snapshot = function()
	local t37 = {}

	for k in pairs(t31.Data.Get().Backpack.have) do
		t37[k] = true
	end

	return t37
end

do
	t31.Data.NewGear = function(p179)
		local t38 = {}

		for k, v in pairs(t31.Data.Get(true).Backpack.have) do
			if not (p179[k] or v.Type ~= "Weapon" and v.Type ~= "Armor" and v.Type ~= "Hat") then
				t38[k] = v
			end
		end

		return t38
	end
end

do
	t31.Ore.Rarity = function(p180)
		local v500 = t31.GameLib.Need(Config2.Ore.Config)[p180]

		return v500 and t31.GameLib.Api(Config2.Rarity.Helper).GetRarityByLevel(v500.Rarity)
	end
end

t31.Ore.Owned = function(p181)
	local t39 = {}

	for k, v in pairs(p181.Backpack.have) do
		if v.Type == "Ore" then
			if (v.Number or 0) >= 1 then
				table.insert(t39, {
					uuid = k,
					id = v.ID,
					tier = t31.Util.Tier(v.ID),
					number = math.floor(v.Number),
					rarity = t31.Ore.Rarity(v.ID)
				})
			end
		end
	end

	table.sort(t39, function(p182, p183)
		return p182.tier > p183.tier
	end)

	return t39
end

do
	t31.Ore.Ids = function()
		local t40 = {}

		for k in pairs(t31.GameLib.Need(Config2.Ore.Config)) do
			table.insert(t40, k)
		end

		table.sort(t40, function(p184, p185)
			return t31.Util.Tier(p184) > t31.Util.Tier(p185)
		end)

		return t40
	end
end

t31.Look.Item = function(p186)
	for _, lookKind in ipairs(Config.LookKinds) do
		local v508 = Config2:FindFirstChild(lookKind)
		local Show = v508 and v508:FindFirstChild("Show") and t31.GameLib.Require(v508.Show)
		local v510 = Show and Show[p186]

		if v510 then
			local Config3 = v508:FindFirstChild("Config") and t31.GameLib.Require(v508.Config)
			local v512 = Config3 and Config3[p186]

			return v510.Image, v512 and v512.Rarity
		end
	end

	return nil, nil
end

do
	t31.Look.Color = function(p187)
		if p187 == nil then
			return nil
		end

		State.RarityColors = State.RarityColors or {}

		local v513 = State.RarityColors[p187]

		if v513 ~= nil then
			return v513 or nil
		end

		local v514 = t31.GameLib.Api(Config2.Rarity.Helper)
		local v515 = p187

		if type(p187) == "number" then
			local ok, result = pcall(v514.GetRarityByLevel, p187)

			v515 = ok and result or p187
		end

		local TextLabel = Instance.new("TextLabel")

		pcall(v514.SetUIQiu, TextLabel, v515)

		local UIGradient = TextLabel:FindFirstChildWhichIsA("UIGradient")
		local Value = UIGradient and UIGradient.Color.Keypoints[1].Value

		TextLabel:Destroy()
		State.RarityColors[p187] = Value or false

		return Value
	end
end

do
	t31.Look.Maps = function(p188, p189)
		local t41 = {}
		local t42 = {}

		for _, v in ipairs(p188) do
			local v525 = p189(v)

			if v525 then
				local v526, v527 = t31.Look.Item(v525)

				t41[v] = v526
				t42[v] = t31.Look.Color(v527)
			end
		end

		return t41, t42
	end
end

do
	t31.Ore.Choices = function()
		local v528 = t31.GameLib.Need(Config2.Ore.Show)
		local t43 = {}
		local oreLabels = {}

		for _, v in ipairs(t31.Ore.Ids()) do
			local v533 = ("%s (%s)"):format(v528[v] and v528[v].DisplayName or v, t31.Ore.Rarity(v) or "?")

			if oreLabels[v533] then
				v533 = ("%s #%d"):format(v533, t31.Util.Tier(v))
			end

			oreLabels[v533] = v
			table.insert(t43, v533)
		end

		State.OreLabels = oreLabels

		return t43
	end
end

do
	t31.Ore.ForgeChoices = function()
		local v534 = t31.Ore.Choices()

		table.insert(v534, 1, Config.OwnedOresLabel)

		return v534
	end
end

t31.Spawn.Amount = function(p190)
	local v535 = tonumber(p190)

	if not v535 or v535 ~= v535 or v535 <= 0 or v535 == math.huge then
		error("Enter a finite positive amount", 0)
	end

	return math.clamp(math.floor(v535), 1, 1e9)
end
t31.Ore.Add = function(p191, p192)
	t31.Util.Remote("Backpack", "TrySellItemRE"):FireServer(p191, -t31.Spawn.Amount(p192))
end
t31.Spawn.Choices = function()
	local t44 = {}
	local spawnLabels = {}
	local v538 = t31.GameLib.Need(Config2.Ore.Show)

	for _, v in ipairs(t31.Ore.Ids()) do
		local v541 = "Ore • " .. (v538[v] and v538[v].DisplayName or v) .. " [" .. v .. "]"

		t44[#t44 + 1] = v541
		spawnLabels[v541] = {
			id = v,
			kind = "Ore"
		}
	end

	local Egg = Config2:FindFirstChild("Egg")
	local Show = Egg and Egg:FindFirstChild("Show") and t31.GameLib.Require(Egg.Show)
	local Config3 = Egg and Egg:FindFirstChild("Config") and t31.GameLib.Require(Egg.Config)

	if Show or Config3 then
		local t45 = {}
		local t46 = {}

		if Show then
			for k in pairs(Show) do
				t46[k] = true
			end
		end

		if Config3 then
			for k in pairs(Config3) do
				t46[k] = true
			end
		end

		for k in pairs(t46) do
			t45[#t45 + 1] = k
		end

		table.sort(t45, function(p193, p194)
			return t31.Util.Tier(p193) > t31.Util.Tier(p194)
		end)

		for _, v in ipairs(t45) do
			local v552 = "Egg • " .. (Show and Show[v] and (Show[v].DisplayName or Show[v].Name) or v) .. " [" .. v .. "]"

			t44[#t44 + 1] = v552
			spawnLabels[v552] = {
				id = v,
				kind = "Egg"
			}
		end
	end

	local Food = Config2:FindFirstChild("Food")
	local Show2 = Food and Food:FindFirstChild("Show") and t31.GameLib.Require(Food.Show)
	local Config4 = Food and Food:FindFirstChild("Config") and t31.GameLib.Require(Food.Config)

	if Show2 or Config4 then
		local t47 = {}
		local t48 = {}

		if Show2 then
			for k in pairs(Show2) do
				t48[k] = true
			end
		end

		if Config4 then
			for k in pairs(Config4) do
				t48[k] = true
			end
		end

		for k in pairs(t48) do
			t47[#t47 + 1] = k
		end

		table.sort(t47, function(p195, p196)
			return t31.Util.Tier(p195) > t31.Util.Tier(p196)
		end)

		for _, v in ipairs(t47) do
			local v563 = "Fruit • " .. (Show2 and Show2[v] and (Show2[v].DisplayName or Show2[v].Name) or v) .. " [" .. v .. "]"

			t44[#t44 + 1] = v563
			spawnLabels[v563] = {
				id = v,
				kind = "Food"
			}
		end
	end

	local t49 = {}
	local v565 = t31.GameLib.Need(Config2.EnchStone.Show)

	for _, v in pairs(t31.Data.Get().Backpack.have) do
		if v.Type == "EnchStone" and not t49[v.ID] then
			local ID = v.ID
			local v569 = "Rune • " .. (v565[ID] and v565[ID].DisplayName or ID) .. " [" .. ID .. "]"

			t44[#t44 + 1] = v569
			spawnLabels[v569] = {
				id = ID,
				kind = "EnchStone"
			}
			t49[ID] = true
		end
	end

	State.SpawnLabels = spawnLabels

	return t44
end

do
	t31.Spawn.Give = function(p197, p198, p199)
		local v570 = t31.Spawn.Amount(p199)

		if p198 ~= "Egg" then
			if p198 ~= "Food" then
				if p198 == "Ore" then
					local v571 = t31.Stage.FarmTurbo(p197, "Ore", v570)

					if v571 > 0 then
						return true, v571, "turbo farmed into inventory"
					end
				end

				if p198 == "Pet" then
					local v572, v573 = t31.Pet.FarmAndHatchTarget(p197, v570)

					return v572 > 0, v572, v573 or v572 > 0 and "hatched target pet x" .. v572 or "incubating target eggs"
				end

				local v574 = t31.Data.Get()
				local v575 = t31.Data.Uuid(v574, p197)

				if not (v575 or p198 ~= "Ore") then
					v575 = t31.Ore.Ensure(p197, 0)
					v574 = t31.Data.Get(true)
				end

				if not v575 then
					return false, 0, "need an owned copy first"
				end

				local v576 = t31.Data.Count(v574, p197)

				t31.Ore.Add(v575, v570)

				for i = 1, 4 do
					if not State.Alive then
						return false, 0, "cancelled"
					end

					task.wait(0.2)

					local v578 = t31.Data.Count(t31.Data.Get(true), p197) - v576

					if v578 > 0 then
						return true, v578
					end
				end

				return false, 0, "no increase confirmed"
			end
		end

		local v579 = t31.Stage.FarmTurbo(p197, p198, v570)

		return v579 > 0, v579, v579 > 0 and "turbo farmed into inventory" or "bag full or drop not rolled yet"
	end
end

t31.Spawn.TurboStep = function()
	local v580 = State.SpawnLabels[State.Opt.SpawnItem]

	if v580 then
		t31.Spawn.Give(v580.id, v580.kind, State.Opt.SpawnAmount or 1000)
	else
		t31.Stage.FarmEggsAndFood(15)
		t31.Stage.FarmMaxOres(15)
	end
end

local function owned(p200)
	local t50 = {}
	local v583 = t31.GameLib.Need(Config2.Potion.Config)
	local Potion = p200.Potion or {}

	for k, v in pairs(Potion) do
		if v583[k] and type(v) == "number" and v > 0 then
			t50[#t50 + 1] = k
		end
	end

	table.sort(t50)

	return t50
end

t31.Potion.Owned = owned
t31.Potion.Extend = function(p201)
	local v587 = math.min(1000000, t31.Spawn.Amount(p201))
	local v588 = t31.GameLib.Need(Config2.Potion.Config)
	local n10 = 0
	local v590 = t31.Data.Get()

	for _, v in ipairs(t31.Potion.Owned(v590)) do
		if not State.Alive then
			break
		end

		local v593 = t31.Data.Get()
		local BuffID = v588[v].BuffID
		local v595 = (v593.Buff or {})[BuffID] or 0
		local v596 = math.min(v587, math.floor(v593.Potion[v] or 0))

		if v596 > 0 then
			t31.Util.Remote("Potion", "TryUsePotionRE"):FireServer(v, v596)
			task.wait(0.3)

			if v595 < ((t31.Data.Get(true).Buff or {})[BuffID] or 0) then
				n10 += 1
			end
		end
	end

	return n10
end
t31.Ore.Ensure = function(p202, p203)
	local v597 = t31.Data.Get()
	local v598 = t31.Data.Uuid(v597, p202)

	if v598 and p203 <= t31.Data.Count(v597, p202) then
		return v598
	end

	t31.Stage.FarmOreTarget(p202, math.max(1, p203 - t31.Data.Count(v597, p202)))

	return t31.Data.Uuid(t31.Data.Get(true), p202)
end
t31.Ore.Top = function(p204)
	local v599 = t31.Ore.Owned(t31.Data.Get())[1]

	if not v599 or v599.number < p204 then
		t31.Stage.FarmMaxOres(3)
		v599 = t31.Ore.Owned(t31.Data.Get(true))[1]
	end

	return v599 and v599.number >= p204 and v599 or nil
end
t31.TokenShop.BuyAll = function()
	local v600 = t31.GameLib.Need(Config2.TokenShop.Config)
	local TokenShop = t31.Util.Remote("TokenShop", "ExchangeGoodsRF")
	local v602 = t31.Data.Get()

	if State.Opt.TokenReveal then
		local TokenShop2 = t31.Util.Remote("TokenShop", "OpenGoodsRE")
		local v604 = false
		local pairs_ = pairs
		local Goods = v602.TokenShop and v602.TokenShop.Goods or {}

		for k, Good in pairs_(Goods) do
			if not (not State.Alive or Good.Open or Good.Exchanged) then
				TokenShop2:FireServer(tostring(k))
				v604 = true
			end
		end

		if v604 then
			task.wait(0.2)
			v602 = t31.Data.Get(true)
		end
	end

	local n11 = 0
	local Goods = v602.TokenShop and v602.TokenShop.Goods or {}

	for k, Good in pairs(Goods) do
		if not State.Alive then
			break
		end

		local v613 = v600[tonumber(k)] or v600[tostring(k)]

		if not Good.Exchanged and v613 then
			if (not State.Opt.TokenSkipOwned or not Good.IsHave) and (not next(State.Opt.TokenTargets) or State.Opt.TokenTargets[tostring(k)]) then
				if not ((v602.Token and v602.Token.value or 0) < (v613.Token or 0)) and Good.Open then
					local response = TokenShop:InvokeServer(tostring(k))

					v602 = t31.Data.Get(true)

					local Goods2 = v602.TokenShop and v602.TokenShop.Goods and v602.TokenShop.Goods[k]

					if response == true or Goods2 and Goods2.Exchanged then
						n11 += 1
					end
				end
			end
		end
	end

	return n11
end
t31.TokenShop.Choices = function()
	local t51 = {}
	local t52 = {}

	for k, v in pairs(t31.GameLib.Need(Config2.TokenShop.Config)) do
		local v620 = ("%s (%d Token)"):format(v.DisplayName or v.MonID or tostring(k), v.Token or 0)

		table.insert(t51, v620)
		t52[v620] = tostring(k)
	end

	table.sort(t51)

	return t51, t52
end
t31.Claim.CheckIn = function()
	local v621 = t31.GameLib.Api(ReplicatedStorage.LocalData.PlanKData)
	local v622 = v621.GetData()
	local n12 = 0
	local sign = v622.sign or {}

	for k, v in pairs(sign) do
		if State.Alive then
			if type(v) == "table" and v.Sign and not v.Claim and v621.TryClaim(tostring(k)) == true then
				n12 += 1
			end
		else
			break
		end
	end

	return n12
end
t31.Stage.BattleStep = function()
	local attribute = LocalPlayer:GetAttribute("IntoFight")

	if attribute and attribute ~= "Stage" then
		return
	end

	if not LocalPlayer.Character or LocalPlayer:GetAttribute("Dead") then
		return
	end

	if not attribute then
		local Stage = State.Opt.Stage or t31.Stage.Best()

		if not Stage then
			return
		end

		local Manager = LocalPlayer.PlayerScripts:FindFirstChild("Manager")
		local StageManager = Manager and Manager:FindFirstChild("StageManager")
		local StageUtils = StageManager and StageManager:FindFirstChild("StageUtils")

		if not StageUtils then
			error("StageUtils unavailable while loading", 0)
		end

		t31.GameLib.Api(StageUtils).StartFight(Stage)
	end

	if State.Alive and State.Opt.AutoBattle then
		t31.Combat.KillAll()
	end
end

do
	local function switchForm(p205)
		local v633 = t31.Data.Get()
		local v634 = v633.Backpack.equiped[p205]
		local v635 = v634 and v633.Backpack.have[v634]

		if not v635 then
			return false
		end

		local v636 = t31.GameLib.Need(p205 == "Weapon" and Config2.Weapon.Show or Config2.Armor.Show)[v635.ID]

		if not v636 or not v636.Mutant then
			return false
		end

		local v637 = (v635.Mutant or v636.Mutant) == "A" and "B" or "A"

		t31.GameLib.Api(ReplicatedStorage.LocalData.BackpackData).ChangeEquipmentMutant(v634, v637)

		local v638 = os.clock() + 2

		while true do
			task.wait(0.1)

			local v639 = t31.GameLib.Api(ReplicatedStorage.LocalData.BackpackData).GetItemData(v634)

			if v639 and v639.Mutant == v637 then
				break
			elseif not State.Alive or v638 <= os.clock() then
				return false
			end
		end

		return true
	end

	t31.Gear.SwitchForm = switchForm
end

t31.Stage.List = function()
	local t53 = {}

	for k in pairs(t31.GameLib.Api(Config2.Stage.Helper).GetStageEnemyConfig()) do
		table.insert(t53, k)
	end

	table.sort(t53, function(p206, p207)
		return t31.Util.Tier(p206) > t31.Util.Tier(p207)
	end)

	return t53
end
t31.Stage.Best = function()
	return t31.Stage.List()[1] or "Stage_27"
end
t31.Stage.Collect = function(p208, p209)
	local response = t31.Util.Remote("Stage", "StageFinishedRF"):InvokeServer(p208)

	if type(response) ~= "table" then
		return
	end

	local Stage = t31.Util.Remote("Stage", "GetOreRF")
	local Stage2 = t31.Util.Remote("Stage", "GetEnhantStoneRE")

	for k, v in pairs(response) do
		if type(v) == "table" then
			if v.Type == "Material" then
				Stage2:FireServer(k)
			else
				Stage:InvokeServer(k, true)
			end
		elseif not p209 or p209[t31.Ore.Rarity(v)] then
			Stage:InvokeServer(k, true)
		end
	end

	t31.Util.Remote("Stage", "ClaimedAllOreRE"):FireServer()
	t31.Data.Get(true)
end
t31.Stage.FarmStones = function(p210)
	local v647 = p210 or t31.Stage.Best()
	local Stage = t31.Util.Remote("Stage", "StageFinishedRF")
	local Stage2 = t31.Util.Remote("Stage", "GetEnhantStoneRE")
	local Stage3 = t31.Util.Remote("Stage", "GetOreRF")

	t31.Util.WaitAll(Config.StoneWorkers, function()
		for i = 1, Config.StoneCallsPerWorker do
			local response = Stage:InvokeServer(v647)
			local pairs_ = pairs
			local v654 = type(response) == "table" and response or {}

			for k, v in pairs_(v654) do
				if type(v) == "table" then
					if v.Type == "Material" then
						Stage2:FireServer(k)
					else
						Stage3:InvokeServer(k, true)
					end
				end
			end
		end
	end)
	t31.Data.Get(true)
end
t31.Stage.FarmOreTarget = function(p211, p212)
	return t31.Stage.FarmTurbo(p211, "Ore", p212)
end
t31.Stage.FarmTurbo = function(p213, p214, p215)
	local v657 = math.clamp(math.floor(p215 or 1), 1, 1000000)
	local v658 = p213 and State.OreStage[p213]

	if not v658 then
		if p214 == "Egg" or p213 and p213:find("^Egg") then
			v658 = p213 == "Egg1" and "Stage_10" or "Stage_25"
		elseif p213 and (p213 == "Food_5" or p213 == "Food_6" or p213:find("^Food_10")) then
			v658 = "Stage_27"
		else
			v658 = t31.Stage.Best()
		end
	end

	local Stage = t31.Util.Remote("Stage", "StageFinishedRF")
	local Stage2 = t31.Util.Remote("Stage", "GetOreRF")
	local Stage3 = t31.Util.Remote("Stage", "GetEnhantStoneRE")
	local Stage4 = t31.Util.Remote("Stage", "ClaimedAllOreRE")
	local n13 = 0
	local v664 = math.clamp(Config.TurboFarmWorkers or 24, 8, 32)
	local v665 = math.clamp(math.ceil(v657 / (v664 * 2)), 1, 100)

	if p214 == "Egg" then
		t31.Pet.TrimEggs(p213)
	end

	t31.Util.WaitAll(v664, function()
		for i = 1, v665 do
			if not State.Alive or v657 <= n13 then
				break
			end

			local response = Stage:InvokeServer(v658)

			if type(response) == "table" then
				local t54 = {}

				for k, v in pairs(response) do
					if type(v) == "table" then
						if v.ID then
							State.OreStage[v.ID] = v658
						end

						if v.Type == "Material" then
							Stage3:FireServer(k)
						elseif not p213 or v.ID == p213 or p214 == "All" or v.Type == p214 then
							t54[#t54 + 1] = k
						end
					elseif type(v) == "string" then
						State.OreStage[v] = v658

						if not p213 or v == p213 or p214 == "Ore" or p214 == "All" then
							t54[#t54 + 1] = k
						end
					end
				end

				for _, v in ipairs(t54) do
					task.spawn(function()
						if Stage2:InvokeServer(v, true) then
							n13 += 1
						end
					end)
				end
			end
		end
	end)
	Stage4:FireServer()
	t31.Data.Get(true)

	return n13
end
t31.Stage.FarmDropTarget = function(p216, p217, p218)
	return t31.Stage.FarmTurbo(p216, p217, p218)
end
t31.Stage.FarmEggsAndFood = function(p219)
	local v673 = math.clamp(p219 or Config.EggFarmCalls, 1, 100)
	local Stage = t31.Util.Remote("Stage", "StageFinishedRF")
	local Stage2 = t31.Util.Remote("Stage", "GetOreRF")
	local Stage3 = t31.Util.Remote("Stage", "GetEnhantStoneRE")
	local Stage4 = t31.Util.Remote("Stage", "ClaimedAllOreRE")
	local n14 = 0
	local n15 = 0

	t31.Pet.TrimEggs("Egg2")
	t31.Util.WaitAll(Config.TurboFarmWorkers or 24, function()
		for i = 1, v673 do
			if not State.Alive then
				break
			end

			local response = Stage:InvokeServer("Stage_25")

			if type(response) == "table" then
				for k, v in pairs(response) do
					if type(v) == "table" then
						if v.Type == "Material" then
							Stage3:FireServer(k)
						elseif v.Type == "Egg" then
							task.spawn(function()
								if Stage2:InvokeServer(k, true) then
									n14 += 1
								end
							end)
						elseif v.Type == "Food" then
							task.spawn(function()
								if Stage2:InvokeServer(k, true) then
									n15 += 1
								end
							end)
						end
					end
				end
			end
		end
	end)
	Stage4:FireServer()
	t31.Data.Get(true)

	if State.Opt.AutoDeleteEggs then
		t31.Pet.TrimEggs()
	end

	return n14, n15
end
t31.Stage.FarmMaxOres = function(p220)
	local v684 = math.clamp(p220 or 20, 1, 100)
	local Stage = State.Opt.Stage or t31.Stage.Best() or "Stage_27"
	local Stage2 = t31.Util.Remote("Stage", "StageFinishedRF")
	local Stage3 = t31.Util.Remote("Stage", "GetOreRF")
	local Stage4 = t31.Util.Remote("Stage", "GetEnhantStoneRE")
	local Stage5 = t31.Util.Remote("Stage", "ClaimedAllOreRE")
	local n16 = 0

	t31.Util.WaitAll(Config.TurboFarmWorkers or 24, function()
		for i = 1, v684 do
			if not State.Alive then
				break
			end

			local response = Stage2:InvokeServer(Stage)

			if type(response) == "table" then
				for k, v in pairs(response) do
					if type(v) == "table" and v.Type == "Material" then
						Stage4:FireServer(k)
					else
						task.spawn(function()
							if Stage3:InvokeServer(k, true) then
								n16 += 1
							end
						end)
					end
				end
			end
		end
	end)
	Stage5:FireServer()
	t31.Data.Get(true)

	return n16
end
t31.Stage.ExitFight = function()
	pcall(function()
		t31.GameLib.Api(LocalPlayer.PlayerScripts.Manager.StageManager.StageUtils).ExitFight(true)
	end)
end
t31.Forge.Target = function()
	for _, forgeTarget in ipairs(Config.ForgeTargets) do
		if forgeTarget.name == State.Opt.ForgeTarget then
			return forgeTarget
		end
	end

	return Config.ForgeTargets[1]
end
t31.Forge.Run = function(p221, p222)
	local response = t31.Util.Remote("Forge", "ForgeRF"):InvokeServer({
		ConfigType = p221,
		UUIDList = p222
	})

	t31.Data.Get(true)

	return response
end
t31.Forge.PickOwned = function(p223, p224)
	local Opt = State.Opt
	local t55 = {}

	for _, v in ipairs(t31.Ore.Owned(p223)) do
		local spare = v.number - Opt.KeepPerOre

		if Opt.ForgeRarities[v.rarity] and spare > 0 then
			v.spare = spare
			table.insert(t55, v)
		end
	end

	if not Opt.BestOreFirst then
		table.sort(t55, function(p225, p226)
			return p225.tier < p226.tier
		end)
	end

	local t56 = {}
	local v704 = p224

	for _, v in ipairs(t55) do
		if v704 <= 0 then
			break
		else
			local v707 = math.min(v704, v.spare)

			t56[v.uuid] = v707
			v704 -= v707
		end
	end

	local v708 = v704 <= 0 and t56 or nil

	return v708
end
t31.Forge.Pick = function(p227)
	local v709 = State.OreLabels[State.Opt.ForgeOre]

	if not v709 then
		return t31.Forge.PickOwned(t31.Data.Get(), p227)
	end

	local v710 = t31.Ore.Ensure(v709, p227 * State.Opt.ForgePerTick)

	return v710 and {
		[v710] = p227
	}
end
t31.Forge.Once = function()
	local v711 = t31.Forge.Target()
	local v712 = t31.Forge.Pick(v711.ores)

	return v712 ~= nil and t31.Forge.Run(v711.forgeType, v712) ~= nil
end
t31.Forge.Burst = function()
	local v713 = t31.Forge.Target()
	local ForgePerTick = State.Opt.ForgePerTick
	local v715 = t31.Forge.Pick(v713.ores * ForgePerTick)

	if not v715 then
		return
	end

	local key = next(v715)

	if next(v715, key) == nil then
		for i = 1, ForgePerTick do
			t31.Forge.Run(v713.forgeType, {
				[key] = v713.ores
			})
		end

		return
	end

	for i = 1, ForgePerTick do
		if not t31.Forge.Once() then
			break
		end
	end
end
t31.Forge.Step = function()
	if not State.Opt.ForgeSellJunk then
		return t31.Forge.Burst()
	end

	local v719 = t31.Data.Snapshot()

	t31.Forge.Burst()

	local v720 = t31.Data.NewGear(v719)
	local Profile = State.Profile
	local t57 = {}

	for k, v in pairs(v720) do
		local v725 = Profile.Backpack.equiped[v.Type]
		local v726 = v725 and Profile.Backpack.have[v725]

		if v726 then
			local v727 = t31.Gear.Score(v, true)

			if not (t31.Gear.Score(v726, true) < v727) then
				continue
			end
		end

		t57[k] = true
	end

	t31.Sell.Fresh(v720, t57)
end
t31.Sell.Rarity = function(p228)
	local v728 = t31.GameLib.Need(Config2[p228.Type == "Weapon" and "Weapon" or "Armor"].Config)[p228.ID]

	return v728 and v728.Rarity
end

do
	t31.Sell.Anchors = function(p229)
		local t58 = {}
		local t59 = {}

		for k, v in pairs(p229.Backpack.have) do
			if v.Type == "Weapon" or v.Type == "Armor" or v.Type == "Hat" then
				local v733 = t31.GameLib.Api(v.Type == "Weapon" and Config2.Weapon.Helper or Config2.Armor.Helper)
				local ok, result = pcall(v733.CheckIsBestPercent, v.ID)

				if ok and not result then
					local ok2, result2 = pcall(v733.GetMainAffix, v.ID)

					if ok2 and type(result2) == "number" then
						if (t59[v.Type] or 0) < result2 then
							t59[v.Type] = result2
							t58[v.Type] = k
						end
					end
				end
			end
		end

		local t60 = {}

		for _, v in pairs(t58) do
			t60[v] = true
		end

		local v741 = t31.GameLib.Require(ReplicatedStorage.LocalData.BackpackData)

		if type(v741) == "table" and type(v741.IsLocked) == "function" then
			for k in pairs(p229.Backpack.have) do
				local ok, result = pcall(v741.IsLocked, k)

				if ok and result then
					t60[k] = true
				end
			end
		end

		return t60
	end
end

t31.Sell.Run = function(p230)
	local Opt = State.Opt
	local v746 = t31.Sell.Anchors(p230)

	for _, v in pairs(p230.Backpack.equiped) do
		v746[v] = true
	end

	local t61 = {}

	for k, v in pairs(p230.Backpack.have) do
		if Opt.SellTypes[v.Type] and not v746[k] then
			t61[v.ID] = t61[v.ID] or {}
			table.insert(t61[v.ID], {
				uuid = k,
				entry = v
			})
		end
	end

	local Backpack = t31.Util.Remote("Backpack", "TrySellItemRE")

	for _, v in pairs(t61) do
		table.sort(v, function(p231, p232)
			return (p231.entry.Level or 0) > (p232.entry.Level or 0)
		end)

		for i, v2 in ipairs(v) do
			if Opt.KeepPerItem < i and Opt.SellRarities[t31.Sell.Rarity(v2.entry)] then
				Backpack:FireServer(v2.uuid, 1)
			end
		end
	end

	t31.Data.Get(true)
end
t31.Sell.Fresh = function(p233, p234)
	local v757 = t31.Sell.Anchors(State.Profile)

	for _, v in pairs(State.Profile.Backpack.equiped) do
		v757[v] = true
	end

	local Backpack = t31.Util.Remote("Backpack", "TrySellItemRE")

	for k in pairs(p233) do
		if not v757[k] and (not p234 or not p234[k]) then
			Backpack:FireServer(k, 1)
		end
	end

	t31.Data.Get(true)
end
t31.Gear.Score = function(p235, p236)
	local v762 = t31.GameLib.Api(ReplicatedStorage.Utils.BalanceUtils)
	local Backpack = t31.Data.Get().Backpack
	local v764 = table.clone(p235)

	if p236 then
		v764.Level = math.max(p235.Level or 0, State.Opt.EnhanceTarget)
	end

	local ok, result = pcall(p235.Type == "Weapon" and v762.GetWeaponTrainValue or v762.GetArmorValue, LocalPlayer, v764, Backpack)

	if ok and type(result) == "number" then
		return result * (1 + (p235.Level or 0) * 1e-06 + #(p235.EnchanceList or {}) * 1e-09)
	end

	return 0
end
t31.Gear.BestOwned = function(p237, p238, p239)
	local v767
	local n17 = -1

	for k, v in pairs(p237.Backpack.have) do
		if v.Type == p238 then
			local v771 = t31.Gear.Score(v, p239)

			if n17 < v771 then
				v767 = k
				n17 = v771
			end
		end
	end

	return v767, n17
end

do
	t31.Gear.EquipBest = function()
		local v772 = t31.Data.Get()
		local Backpack = t31.Util.Remote("Backpack", "TryEquipItemRE")
		local n18 = 0
		local GearEnhance = State.Opt.MaxGear and State.Opt.GearEnhance

		for _, gearType in ipairs(Config.GearTypes) do
			local v778, v779 = t31.Gear.BestOwned(v772, gearType, GearEnhance)
			local v780 = v772.Backpack.equiped[gearType]
			local v781 = v780 and v772.Backpack.have[v780]

			if v778 and v778 ~= v780 then
				if (v781 and t31.Gear.Score(v781, GearEnhance) or -1) < v779 then
					Backpack:FireServer(v778, gearType)
					n18 += 1
				end
			end
		end

		if n18 > 0 then
			t31.Data.Get(true)
		end

		return n18
	end
end

t31.Gear.ForgeBest = function()
	local v782 = t31.Data.Snapshot()

	for _, gearSlot in ipairs(Config.GearSlots) do
		local v785 = t31.Ore.Top(gearSlot.ores * Config.GearForgeTries)

		if v785 then
			for i = 1, Config.GearForgeTries do
				t31.Forge.Run(gearSlot.forgeType, {
					[v785.uuid] = gearSlot.ores
				})
			end
		end

		local v787 = t31.Gear.BestOwned(t31.Data.Get(), gearSlot.slot, true)

		if v787 then
			t31.Util.Remote("Backpack", "TryEquipItemRE"):FireServer(v787, gearSlot.slot)
		end
	end

	task.wait(0.5)
	t31.Sell.Fresh(t31.Data.NewGear(v782))
end
t31.Gear.MissingForEnhance = function(p240, p241)
	local v788 = t31.GameLib.Need(Config2.Enhant.Config)[p241 + 1]

	if not v788 then
		return nil
	end

	if t31.Data.Count(p240, "EnhantStone_2") < (v788.EnhantStone_2 or 0) then
		return "EnhantStone_2"
	end

	if t31.Data.Count(p240, "EnhantStone_1") < (v788.EnhantStone_1 or 0) then
		return "EnhantStone_1"
	end

	if p240.Eco.coin < (v788.NeedCoin or 0) then
		return "Coin"
	end

	return nil
end
t31.Gear.Gather = function(p242)
	State.GearNote = p242

	if p242 == "Coin" then
		t31.Forge.Step()
		t31.Sell.Run(t31.Data.Get())
	elseif p242 == "EnhantStone_1" then
		t31.Stage.FarmStones(t31.Stage.Best())

		return
	elseif not t31.Tower.FarmStep() then
		State.GearNote = "NoTicket"
	end
end
t31.Gear.RuneOrder = function()
	if State.Runes then
		return State.Runes
	end

	local Show = t31.GameLib.Find("Config.EnchStone.Show")
	local v790 = Show and t31.GameLib.Require(Show)

	if not v790 then
		return Config.EnchantPriority
	end

	local t62 = {}

	for i, v in ipairs(Config.EnchantPriority) do
		t62[v] = i
	end

	local runes = {}

	for k in pairs(v790) do
		if Config.RuneMinTier <= t31.Util.Tier(k) then
			runes[#runes + 1] = k
		end
	end

	table.sort(runes, function(p243, p244)
		local v796 = t31.Util.Tier(p243)
		local v797 = t31.Util.Tier(p244)

		if v796 ~= v797 then
			return v796 > v797
		end

		local huge = t62[p243] or math.huge
		local huge2 = t62[p244] or math.huge

		if huge == huge2 then
			return p243 < p244
		end

		return huge < huge2
	end)
	State.Runes = runes

	return runes
end
t31.Gear.Priority = function()
	return #State.Opt.EnchantPriority > 0 and State.Opt.EnchantPriority or t31.Gear.RuneOrder()
end

do
	t31.Gear.Enchant = function(p245, p246)
		local v800 = p245.Backpack.have[p246]
		local t63 = {}
		local n19 = 1
		local EnchanceNum = v800.EnchanceNum or 0

		for i = n19, EnchanceNum do
			local EnchanceList = v800.EnchanceList and v800.EnchanceList[i]
			local ID = EnchanceList and EnchanceList.ID
			local v807

			for _, v in ipairs(t31.Gear.Priority()) do
				if not t63[v] and (v == ID or t31.Data.Count(p245, v) > 0) then
					v807 = v

					break
				end
			end

			if v807 then
				t63[v807] = true

				if v807 ~= ID then
					if ID then
						t31.Util.Remote("Backpack", "UnEnchantRE"):FireServer(p246, i)
						task.wait(0.04)
					end

					t31.Util.Remote("Backpack", "EnchantRE"):FireServer(p246, t31.Data.Uuid(p245, v807), i)
					task.wait(0.04)
				end
			end
		end
	end
end

t31.Gear.Enhance = function(p247)
	local v810 = math.min(State.Opt.EnhanceTarget, t31.Util.Tier(t31.Util.HighestKey(t31.GameLib.Need(Config2.Enhant.Config))))
	local Backpack = t31.Util.Remote("Backpack", "EnhantEquipmentRF")

	for _, gearSlot in ipairs(Config.GearSlots) do
		local v814 = p247.Backpack.equiped[gearSlot.slot]
		local v815 = v814 and p247.Backpack.have[v814]

		if not v815 then
			continue
		end

		if not ((v815.Level or 0) < v810) then
			continue
		end

		local v816 = t31.Gear.MissingForEnhance(p247, v815.Level or 0)

		if v816 then
			t31.Gear.Gather(v816)

			return false
		end

		State.GearNote = "Enhancing"

		local v817 = t31.Data.Count(p247, "EnhantProtect") > 0

		if v817 then
			v817 = (v815.Level or 0) >= t31.GameLib.Api(Config2.Enhant.Helper).GetFailLevel()
		end

		t31.Util.WaitAll(Config.GearEnhanceWorkers, function()
			for i = 1, Config.GearEnhanceTries do
				if Backpack:InvokeServer(v814, {
					UseProtect = v817
				}) then
					continue
				end

				return
			end
		end)
		t31.Data.Get(true)

		return false
	end

	return true
end
t31.Gear.MaxStep = function()
	local Opt = State.Opt

	if Opt.GearForge and not State.GearForged then
		t31.Gear.ForgeBest()
		State.GearForged = true
	end

	if Opt.GearEnchant then
		local v820 = t31.Data.Get()

		for _, gearSlot in ipairs(Config.GearSlots) do
			local v823 = v820.Backpack.equiped[gearSlot.slot]

			if v823 then
				t31.Gear.Enchant(v820, v823)
			end
		end
	end

	if not Opt.GearEnhance or t31.Gear.Enhance(t31.Data.Get()) then
		State.GearNote = "Done"
	end
end
t31.Gear.EnhanceSlot = function(p248, p249)
	local Backpack = t31.Util.Remote("Backpack", "EnhantEquipmentRF")
	local v825 = t31.GameLib.Api(Config2.Enhant.Helper).GetFailLevel()
	local n20 = 0

	for i = 1, Config.SlotEnhanceRounds do
		local v828 = t31.Data.Get()
		local v829 = v828.Backpack.equiped[p248]
		local v830 = v829 and v828.Backpack.have[v829]

		if not v830 then
			return nil
		end

		n20 = v830.Level or 0

		if p249 <= n20 then
			return n20
		end

		local v831 = t31.Gear.MissingForEnhance(v828, n20)

		if v831 == "EnhantStone_1" then
			t31.Stage.FarmStones(t31.Stage.Best())

			continue
		end

		if v831 then
			return n20
		end

		Backpack:InvokeServer(v829, {
			UseProtect = n20 >= v825 and t31.Data.Count(v828, "EnhantProtect") > 0
		})
	end

	t31.Data.Get(true)

	return n20
end
t31.Gear.EquippedNames = function(p250)
	local t64 = {}

	for _, gearSlot in ipairs(Config.GearSlots) do
		local v835 = p250.Backpack.equiped[gearSlot.slot]
		local v836 = v835 and p250.Backpack.have[v835]

		if v836 then
			local v837 = t31.GameLib.Require(Config2[v836.Type == "Weapon" and "Weapon" or "Armor"].Show)
			local v838 = v837 and v837[v836.ID]

			table.insert(t64, ("%s +%d"):format(v838 and v838.DisplayName or v836.ID, v836.Level or 0))
		end
	end

	return table.concat(t64, " · ")
end
t31.Index.GearCatalog = function()
	local t65 = {}
	local v840 = t31.GameLib.Api(Config2.Armor.Helper)

	for k, v in pairs(t31.GameLib.Need(Config2.Weapon.Config)) do
		table.insert(t65, {
			id = k,
			slot = "Weapon",
			forgeType = "Weapon",
			forgeable = v.TLevel ~= nil
		})
	end

	for k, v in pairs(t31.GameLib.Need(Config2.Armor.Config)) do
		table.insert(t65, {
			id = k,
			slot = v840.GetBigType(k) or "Armor",
			forgeType = "Armor",
			forgeable = v.TLevel ~= nil
		})
	end

	return t65
end

do
	t31.Index.Missing = function()
		local unlocked = t31.Data.Get().Index.unlocked
		local t66 = {}

		for _, v in ipairs(t31.Index.GearCatalog()) do
			if State.Opt.IndexTypes[v.slot] and not unlocked[v.slot .. "-" .. v.id] then
				table.insert(t66, v)
			end
		end

		table.sort(t66, function(p251, p252)
			if p251.forgeable == p252.forgeable then
				return p251.id < p252.id
			end

			return p251.forgeable
		end)

		return t66
	end
end

do
	t31.Index.Plan = function(p253)
		local v849 = State.Plans[p253.id]

		if v849 then
			return v849[1], v849[2], v849[3]
		end

		local v850 = t31.GameLib.Api(ReplicatedStorage.Utils.ForgeUtils)
		local v851 = t31.GameLib.Api(p253.forgeType == "Weapon" and Config2.Weapon.Helper or Config2.Armor.Helper)
		local n21 = 0
		local v853
		local v854
		local now = os.clock()

		for i = 1, Config.ForgeCountMax do
			local v857 = v851.GetForgePercentByNumber(i)

			if v857 then
				for _, v in ipairs(t31.Ore.Ids()) do
					if Config.PlanSlice < os.clock() - now then
						task.wait()
						now = os.clock()
					end

					local t67 = {
						[v] = i
					}
					local ok, result = pcall(function()
						local v863, v864 = v850.GetForgeOreResult(t67)
						local v865 = v850.GetOreAvgPower(t67)
						local n22 = 0

						for k, v2 in pairs(v857) do
							if v2 > 0 then
								n22 += v2 * (v850.GetEquPercent(p253.forgeType, i, v863, v864, v865, k)[p253.id] or 0)
							end
						end

						return n22
					end)

					if ok and n21 < result then
						n21 = result
						v853 = v
						v854 = i
					end
				end
			end
		end

		State.Plans[p253.id] = {
			n21,
			v853,
			v854
		}

		return n21, v853, v854
	end
end

do
	t31.Index.Label = function(p254)
		local v869 = t31.GameLib.Need(Config2[p254.forgeType].Show)[p254.id]
		local v870 = ("%s [%s]"):format(v869 and v869.DisplayName or p254.id, p254.slot)

		if not p254.forgeable then
			return v870 .. " - event"
		end

		local v871 = t31.Index.Plan(p254)

		return v871 > 0 and ("%s - %.2f%%"):format(v870, v871 * 100) or v870 .. " - no recipe"
	end
end

t31.Index.Choices = function()
	local t68 = {}
	local missingLabels = {}

	for _, v in ipairs(t31.Index.Missing()) do
		local v876 = t31.Index.Label(v)

		missingLabels[v876] = v
		table.insert(t68, v876)
	end

	State.MissingLabels = missingLabels

	return t68
end
t31.Index.Hunt = function(p255, p256)
	local v877, v878, v879 = t31.Index.Plan(p255)

	if v877 <= 0 then
		return false
	end

	local v880 = math.min(Config.HuntMaxForges * (p256 or 1), math.ceil(Config.HuntTargetHits * (p256 or 1) / v877))
	local v881 = p255.slot .. "-" .. p255.id
	local n23 = 0
	local n24 = 0

	while true do
		if not (n23 < v880) or not State.Alive then
			return false
		end

		local v884 = t31.Ore.Ensure(v878, v879 * Config.HuntBatch)

		if not v884 then
			break
		end

		local v885 = t31.Data.Snapshot()
		local v886 = math.ceil(Config.HuntBatch / Config.HuntWorkers)

		t31.Util.WaitAll(Config.HuntWorkers, function()
			for i = 1, v886 do
				t31.Forge.Run(p255.forgeType, {
					[v884] = v879
				})
			end
		end)
		n23 += v886 * Config.HuntWorkers
		State.IndexNote = ("%s %d/%d"):format(p255.id, n23, v880)

		local v888 = t31.Data.NewGear(v885)
		local t69 = {}

		for k, v in pairs(v888) do
			if v.ID == p255.id and (not p256 or n24 < p256) then
				t69[k] = true
				n24 += 1
			end
		end

		t31.Sell.Fresh(v888, t69)

		if not p256 then
			if not (State.Profile.Index.unlocked[v881] or next(t69)) then
				continue
			end

			return true
		end

		State.IndexNote = ("%s %d/%d"):format(p255.id, n24, p256)

		if not (p256 <= n24) then
			continue
		end

		return true
	end

	return false
end
t31.Spawn.GearChoices = function(p257)
	local t70 = {}
	local gearLabels = {}
	local t71 = {}

	for _, v in ipairs(t31.Index.GearCatalog()) do
		if v.forgeable and v.slot == p257 then
			local ok, result = pcall(t31.GameLib.Api(v.forgeType == "Weapon" and Config2.Weapon.Helper or Config2.Armor.Helper).GetMainAffix, v.id)

			table.insert(t71, {
				v,
				ok and tonumber(result) or 0
			})
		end
	end

	table.sort(t71, function(p258, p259)
		return p258[2] > p259[2]
	end)

	for _, v in ipairs(t71) do
		local v901 = t31.Index.Label(v[1])

		gearLabels[v901] = v[1]
		table.insert(t70, v901)
	end

	State.GearLabels = gearLabels

	return t70
end
t31.Spawn.BestSet = function()
	local n25 = 0

	for _, gearType in ipairs(Config.GearTypes) do
		local v905
		local n26 = -1

		for _, v in ipairs(t31.Index.GearCatalog()) do
			if v.forgeable and v.slot == gearType then
				local ok, result = pcall(t31.GameLib.Api(v.forgeType == "Weapon" and Config2.Weapon.Helper or Config2.Armor.Helper).GetMainAffix, v.id)
				local v911 = ok and tonumber(result) or 0

				if n26 < v911 then
					v905 = v
					n26 = v911
				end
			end
		end

		if v905 and t31.Index.Hunt(v905, 1) then
			n25 += 1
		end
	end

	task.wait(0.5)
	t31.Gear.EquipBest()

	return n25
end
t31.Spawn.FullGodSet = function()
	local v912 = t31.Spawn.BestSet()

	t31.Stage.FarmStones(t31.Stage.Best())
	t31.Data.Get(true)
	t31.Gear.EquipBest()

	local v913 = t31.Data.Get(true)

	for i = 1, 10 do
		if not State.Alive or t31.Gear.Enhance(v913) then
			break
		end

		v913 = t31.Data.Get(true)
		task.wait(0.2)
	end

	for _, gearSlot in ipairs(Config.GearSlots) do
		local v917 = v913.Backpack.equiped[gearSlot.slot]

		if v917 then
			t31.Gear.Enchant(v913, v917)
			t31.Util.Remote("Backpack", "SetLockRE"):FireServer(v917, true)
		end
	end

	return v912
end

do
	t31.Index.HuntAll = function()
		local n27 = 0
		local n28 = 0

		for _, v in ipairs(t31.Index.Missing()) do
			if not (State.Opt.AutoIndex or State.Lock == "Index") then
				break
			end

			if v.forgeable and t31.Index.Plan(v) > 0 then
				n28 += 1

				if t31.Index.Hunt(v) then
					n27 += 1
				end
			end
		end

		t31.Index.ClaimAll()

		if n28 > 0 then
			State.IndexNote = ("Found %d/%d"):format(n27, n28)
		end

		return n27, n28
	end
end

t31.Index.CollectOres = function()
	for _, v in ipairs(t31.Stage.List()) do
		t31.Stage.Collect(v, nil)
	end

	t31.Index.ClaimAll()
end

do
	t31.Index.ClaimAll = function()
		local Index = t31.Data.Get().Index
		local Index2 = t31.Util.Remote("Index", "TryClaimIndexExpRF")

		for k in pairs(Index.unlocked) do
			local match, v928 = k:match("^(.-)%-(.+)$")

			if match and not Index.claimed[k] then
				Index2:InvokeServer(match, v928)
			end
		end

		local Index3 = t31.Util.Remote("Index", "TryClaimLevelRewardRF")

		for i = 1, Config.IndexLevelClaims do
			if not Index3:InvokeServer() then
				break
			end
		end
	end
end

do
	t31.Index.Progress = function()
		local Index = t31.Data.Get().Index
		local n29 = 0

		for _ in pairs(Index.unlocked) do
			n29 += 1
		end

		return n29, Index.level
	end
end

do
	t31.Level.FindBestArea = function(p260)
		local v934 = t31.GameLib.Need(Config2.TrainArea.Config)
		local t72 = {}

		for k in pairs(v934) do
			table.insert(t72, tonumber(k))
		end

		table.sort(t72, function(p261, p262)
			return v934[p261].Basic > v934[p262].Basic
		end)

		local function v937()
			return State.Opt.AutoTrain and State.TrainGen == p260
		end

		local Train = t31.Util.Remote("Train", "IntoAutoTrainRE")

		for _, v in ipairs(t72) do
			if not v937() then
				return nil
			end

			State.TrainPending = v
			Train:FireServer(v)

			local v941 = os.clock() + Config.TrainAcceptWait

			while v937() and os.clock() < v941 and LocalPlayer:GetAttribute("AutoTrainAreaID") ~= v do
				task.wait(0.1)
			end

			if LocalPlayer:GetAttribute("AutoTrainAreaID") ~= v then
				continue
			end

			State.TrainPending = nil

			return v
		end

		State.TrainPending = nil

		return nil
	end
end

t31.Level.Enter = function()
	if State.Opt.AutoTrain then
		if not State.TrainEntering then
			if State.TrainArea then
				if os.clock() - State.TrainFiredAt < Config.TrainAcceptWait then
					return
				end

				State.TrainFiredAt = os.clock()
				t31.Util.Remote("Train", "IntoAutoTrainRE"):FireServer(State.TrainArea)

				return
			end

			local TrainGen = State.TrainGen

			State.TrainEntering = true

			local ok, trainArea = pcall(t31.Level.FindBestArea, TrainGen)

			State.TrainEntering = false

			if not ok then
				error(trainArea, 0)
			end

			if State.TrainGen == TrainGen and trainArea then
				State.TrainArea = trainArea
				State.TrainFiredAt = os.clock()
			end

			return
		end
	end
end
t31.Level.Leave = function()
	local Train = t31.Util.Remote("Train", "ExitAutoTrainRE")

	for i = 1, Config.TrainExitTries do
		local attribute = LocalPlayer:GetAttribute("AutoTrainAreaID") or State.TrainPending or State.TrainArea

		if not attribute then
			return
		end

		Train:FireServer(attribute)

		if not State.Alive then
			State.TrainPending = nil

			return
		end

		task.wait(Config.TrainSettle)

		if State.Opt.AutoTrain then
			return
		end

		if LocalPlayer:GetAttribute("AutoTrainAreaID") then
			continue
		end

		State.TrainPending = nil

		return
	end
end
t31.Level.SetTraining = function(p263)
	State.TrainGen += 1

	if p263 then
		t31.Level.Enter()
	else
		t31.Level.Leave()
	end
end
t31.Level.Bind = function()
	table.insert(State.Conns, LocalPlayer:GetAttributeChangedSignal("AutoTrainAreaID"):Connect(function()
		if not State.Opt.AutoTrain or LocalPlayer:GetAttribute("AutoTrainAreaID") then
			return
		end

		task.delay(Config.TrainRejoinDelay, function()
			if State.Opt.AutoTrain and not LocalPlayer:GetAttribute("AutoTrainAreaID") then
				t31.Util.Try(t31.Level.Enter)
			end
		end)
	end))
end

local function usePotions(p264)
	local v949 = t31.GameLib.Need(Config2.Potion.Config)
	local attribute = workspace:GetAttribute("ServerTime") or os.time()
	local Buff = p264.Buff or {}
	local Potion = p264.Potion or {}

	for k, v in pairs(Potion) do
		local BuffID = v949[k] and v949[k].BuffID
		local v956 = BuffID and type(Buff[BuffID]) == "number" and Buff[BuffID] > attribute

		if type(v) == "number" and v > 0 and not v956 then
			t31.Util.Remote("Potion", "TryUsePotionRE"):FireServer(k, 1)
		end
	end
end

t31.Level.UsePotions = usePotions
t31.Level.TrainStep = function()
	local v957 = t31.Data.Get()

	t31.Level.UsePotions(v957)

	if v957.Eco.rebirth ~= State.TrainRebirth or v957.Eco.level ~= State.TrainLevel then
		State.TrainRebirth = v957.Eco.rebirth
		State.TrainLevel = v957.Eco.level
		State.TrainArea = nil
	end

	if LocalPlayer:GetAttribute("AutoTrainAreaID") then
		State.TrainNilSince = nil

		return
	end

	State.TrainNilSince = State.TrainNilSince or os.clock()

	if os.clock() - State.TrainNilSince < Config.TrainWatchdog then
		return
	end

	t31.Level.Enter()
end
t31.Level.Rebirth = function()
	t31.Util.Remote("Rebirth", "TryRebirthRE"):FireServer()
	t31.Data.Get(true)
end
t31.Level.RebirthStep = function()
	local v958 = t31.Data.Get()
	local ok, result = pcall(t31.GameLib.Api(Config2.Rebirth.Helper).GetNeedLevel, v958.Eco.rebirth + 1)

	if ok and result and result <= v958.Eco.level then
		t31.Level.Rebirth()
	end
end
t31.Level.ClickOnce = function()
	t31.GameLib.Api(ReplicatedStorage.CTRL.TrainCTRL).TrainOnce()
end
t31.Level.StartClicking = function()
	if State.ClickLoop then
		return
	end

	State.ClickLoop = task.defer(function()
		while State.Alive and State.Opt.AutoClick do
			t31.Scheduler.Run("AutoClick", t31.Level.ClickOnce)
			task.wait(Config.ClickInterval)
		end

		State.ClickLoop = nil
	end)
end
t31.Upgrade.Names = function()
	local t73 = {}

	for k in pairs(t31.GameLib.Need(Config2.Upgrade.Config)) do
		table.insert(t73, k)
	end

	table.sort(t73)

	return t73
end
t31.Upgrade.BuySelected = function()
	local Upgrade = t31.Util.Remote("Upgrade", "UpgradeOnceRE")

	for k, upgrade in pairs(State.Opt.Upgrades) do
		if upgrade then
			Upgrade:FireServer(k)
		end
	end

	t31.Data.Get(true)
end
t31.Tower.LastRound = function()
	return #t31.GameLib.Need(Config2.Dungeon.Config.LootTab)
end
t31.Tower.Enter = function()
	local v966 = os.clock() + 5

	while State.Entering and os.clock() < v966 do
		task.wait(0.1)
	end

	if State.InTower then
		return true
	end

	State.Entering = true

	local ok, result = pcall(function()
		return t31.Util.Remote("Dungeon", "TryIntoDungeonRF"):InvokeServer(1)
	end)

	State.Entering = false
	State.InTower = ok and result and true or false

	return State.InTower
end

do
	t31.Tower.Exit = function()
		if not State.InTower then
			return
		end

		State.InTower = false
		t31.Util.Remote("Dungeon", "ExitDungeonRE"):FireServer()
	end
end

t31.Tower.FarmStep = function()
	if not t31.Tower.Enter() then
		return false
	end

	local v969 = t31.Tower.LastRound()
	local Dungeon = t31.Util.Remote("Dungeon", "StartRoundRE")
	local Dungeon2 = t31.Util.Remote("Dungeon", "CompleteRoundRF")

	Dungeon:FireServer(v969)
	t31.Util.WaitAll(Config.TowerWorkers, function()
		for i = 1, Config.TowerCallsPerWorker do
			if Dungeon2:InvokeServer(v969) then
				State.TowerLoot += 1
			end
		end
	end)
	t31.Data.Get(true)

	return true
end
t31.Tower.FarmCoins = function(p265)
	local v973 = math.clamp(p265 or 10000, 100, 1000000)
	local SeasonCoin = (t31.Season.Current() or {}).SeasonCoin or 0

	if not t31.Tower.Enter() then
		return 0
	end

	local v975 = t31.Tower.LastRound()
	local Dungeon = t31.Util.Remote("Dungeon", "StartRoundRE")
	local Dungeon2 = t31.Util.Remote("Dungeon", "CompleteRoundRF")
	local v978 = os.clock() + Config.CoinFarmTimeout
	local n30 = 0

	while State.Alive and n30 < v973 and os.clock() < v978 do
		Dungeon:FireServer(v975)

		for i = 1, 15 do
			if not State.Alive then
				break
			end

			if Dungeon2:InvokeServer(v975) then
				State.TowerLoot += 1
			end
		end

		t31.Data.Get(true)
		n30 = ((t31.Season.Current() or {}).SeasonCoin or 0) - SeasonCoin
		task.wait(0.05)
	end

	t31.Tower.Exit()

	return math.max(0, n30)
end
t31.Boss.AttackId = function()
	return Config.BossAttackIds[LocalPlayer:GetAttribute("WeaponType")] or "G_ATK_1"
end

do
	t31.Boss.Join = function()
		t31.Util.Remote("WorldBoss", "IntoWorldBossFightRE"):FireServer()

		local Character = LocalPlayer.Character

		if Character and not State.BossReturn then
			State.BossReturn = Character:GetPivot()
		end
	end
end

do
	t31.Boss.StandNear = function(p266)
		local Character = LocalPlayer.Character

		if not Character then
			return
		end

		local Position = p266:GetPivot().Position

		if Config.BossReach < (Character:GetPivot().Position - Position).Magnitude then
			Character:PivotTo(CFrame.new(Position + Vector3.new(0, Config.BossStandHeight, Config.BossStandBack), Position))
		end
	end
end

t31.Boss.Step = function()
	local attribute = workspace:GetAttribute("CurrentWorldBoss")

	if not attribute then
		return
	end

	local v985 = t31.Boss.AttackId()

	if not v985 then
		return
	end

	if LocalPlayer:GetAttribute("IntoFight") ~= "WorldBoss" then
		t31.Boss.Join()
		task.wait(Config.BossJoinSettle)
	end

	local EnemyFolder_Server = workspace:FindFirstChild("EnemyFolder_Server")
	local v987 = EnemyFolder_Server and EnemyFolder_Server:FindFirstChild(attribute)

	if not v987 or v987:GetAttribute("Dead") then
		return
	end

	t31.Boss.StandNear(v987)

	local Attack = t31.Util.Remote("Attack", "UseAnyATKRE")
	local Attack2 = t31.Util.Remote("Attack", "AttackEnemyServiceRE")
	local n31 = 1
	local BossHitsPerTick = Config.BossHitsPerTick
	local serverTimeNow, v993

	if n31 <= BossHitsPerTick then
		if State.Alive and State.Opt.AutoWorldBoss and v987.Parent and not v987:GetAttribute("Dead") then
			repeat
				serverTimeNow = workspace:GetServerTimeNow()
				Attack:FireServer(v985, serverTimeNow)
				Attack2:FireServer({ attribute }, {
					Phase = 1,
					SkillID = v985,
					Attacker = LocalPlayer
				}, serverTimeNow)
				task.wait(Config.BossHitGap)
				v993 += nil

				if nil <= 0 then
					if not (v993 >= nil) then
						return
					end
				elseif not (v993 <= nil) then
					return
				end
			until not State.Alive or not State.Opt.AutoWorldBoss or not v987.Parent or v987:GetAttribute("Dead")
		end

		return
	end
end
t31.Boss.ClaimCards = function()
	local WorldBoss = t31.Util.Remote("WorldBoss", "TryClaimBossRewardRE")

	for i = 1, Config.BossCards do
		task.spawn(WorldBoss.FireServer, WorldBoss, tostring(i))
	end
end
t31.Boss.Leave = function()
	t31.Util.Remote("WorldBoss", "ExitWorldBossFightRE"):FireServer()
	LocalPlayer:SetAttribute("IntoFight", nil)

	local Character = LocalPlayer.Character

	if State.BossReturn and Character then
		Character:PivotTo(State.BossReturn)
	end

	State.BossReturn = nil
end
t31.Boss.Bind = function()
	table.insert(State.Conns, t31.Util.Remote("WorldBoss", "BossDeadRE").OnClientEvent:Connect(function()
		if not State.Opt.AutoWorldBoss then
			return
		end

		State.BossLooting = os.clock()
		task.delay(Config.BossClaimDelay, function()
			if State.Opt.BossCards then
				t31.Util.Try(t31.Boss.ClaimCards)
			end

			task.wait(Config.BossHopAfter)
			t31.Util.Try(t31.Boss.Leave)
			State.BossDone = os.clock()
			State.BossLooting = nil
		end)
	end))
	table.insert(State.Conns, t31.Util.Remote("WorldBoss", "BossEscapeRE").OnClientEvent:Connect(function()
		if State.Opt.AutoWorldBoss then
			t31.Util.Try(t31.Boss.Leave)
		end
	end))
end
t31.Season.Current = function()
	local Season = t31.Data.Get().Season or {}

	if Season.Season1 then
		return Season.Season1
	end

	local v998 = t31.Util.HighestKey(Season)

	return v998 and Season[v998] or Season[next(Season)]
end
t31.Season.Goods = function()
	local v999 = t31.GameLib.Need(Config2.Season.GoodsConfig)
	local t74 = {}

	for k in pairs(v999) do
		table.insert(t74, k)
	end

	table.sort(t74, function(p267, p268)
		return tonumber(p267) < tonumber(p268)
	end)

	local t75 = {}
	local t76 = {}

	for _, v in ipairs(t74) do
		local v1006 = v999[v]
		local v1007 = ("%s x%d (%d coin)"):format(v1006.ID, v1006.Number, v1006.NeedSeasonCoin)

		t76[v1007] = v
		table.insert(t75, v1007)
	end

	return t75, t76
end
t31.Season.BuyExclusive = function()
	local v1008 = t31.GameLib.Need(Config2.Season.GoodsConfig)
	local Season = t31.Util.Remote("Season", "ExchangeGoodsRE")
	local n32 = 0

	for k, v in pairs(v1008) do
		if not State.Alive then
			break
		end

		if v.Type == "Weapon" or v.Type == "Armor" or v.Type == "Hat" then
			local v1013 = t31.Season.Current()
			local v1014 = v1013

			if v1014 then
				v1014 = (v1013.Goods or {})[k] or 0
			end

			v1014 = v1014 or 0

			if v1013 then
				if not ((v.Store or 1) <= v1014) then
					local v1015 = v.NeedSeasonCoin - (v1013.SeasonCoin or 0)

					if v1015 > 0 then
						t31.Tower.FarmCoins(v1015)
						v1013 = t31.Season.Current()
					end

					if v1013 then
						if not ((v1013.SeasonCoin or 0) < v.NeedSeasonCoin) then
							Season:FireServer(k)
							task.wait(0.3)

							local v1016 = t31.Season.Current()

							if v1016 then
								if v1014 < ((v1016.Goods or {})[k] or 0) then
									n32 += 1
								end
							end
						end
					end
				end
			end
		end
	end

	t31.Data.Get(true)

	return n32
end
t31.Season.BuyGoods = function()
	local v1017 = t31.GameLib.Need(Config2.Season.GoodsConfig)
	local Season = t31.Util.Remote("Season", "ExchangeGoodsRE")

	for k, seasonGood in pairs(State.Opt.SeasonGoods) do
		local v1021 = v1017[k]

		if not seasonGood or not v1021 then
			continue
		end

		local n33 = 1
		local Store = v1021.Store or 1

		for i = n33, Store do
			if not State.Alive then
				return
			end

			local v1025 = t31.Season.Current()
			local v1026 = v1025

			if v1026 then
				v1026 = (v1025.Goods or {})[k] or 0
			end

			v1026 = v1026 or 0

			if not v1025 then
				break
			end

			if (v1021.Store or 1) <= v1026 then
				break
			end

			if (v1025.SeasonCoin or 0) < v1021.NeedSeasonCoin then
				break
			end

			Season:FireServer(k)
			task.wait(0.2)

			local v1027 = t31.Season.Current()

			if not v1027 then
				break
			end

			if ((v1027.Goods or {})[k] or 0) <= v1026 then
				break
			end
		end
	end

	t31.Data.Get(true)
end

do
	local function step()
		t31.Util.Remote("Season", "TryClaimDailyTicRE"):FireServer()
		t31.Util.Remote("Season", "TryClaimAllRewardRE"):FireServer()
		task.wait(0.3)
		t31.Season.BuyGoods()

		local v1029 = t31.Season.Current()

		if not v1029 or not State.Opt.SeasonSpin then
			return
		end

		local Season = t31.Util.Remote("Season", "LuckRE")
		local n34 = 1
		local SeasonTicket = v1029.SeasonTicket or 0

		for i = n34, math.min(SeasonTicket, math.clamp(State.Opt.SeasonSpinBatch, 1, 50)) do
			if not State.Alive or not State.Opt.AutoSeason or not State.Opt.SeasonSpin then
				break
			end

			Season:FireServer(1)
			task.wait(0.3)
		end
	end

	t31.Season.Step = step
end

t31.Claim.All = function()
	t31.Util.Remote("Offline", "TryClaimOfflineRewardRE"):FireServer()
	t31.Util.Remote("Dungeon", "TryClaimDailyDunTicRE"):FireServer()
	t31.Util.Remote("Season", "TryClaimDailyTicRE"):FireServer()
	t31.Util.Remote("Season", "TryClaimAllRewardRE"):FireServer()
	t31.Util.Remote("Player", "TryJoinGroupRE"):FireServer()
	t31.Util.Try(t31.Claim.CheckIn)
	t31.Util.Try(t31.Index.ClaimAll)

	local EnhantEvent = t31.Util.Remote("EnhantEvent", "TryClaimQuestRE")
	local UpdateLog = t31.Util.Remote("UpdateLog", "TryClaimUPDRewardRE")

	for i = 1, Config.ClaimIdScan do
		EnhantEvent:FireServer(i)
		UpdateLog:FireServer(i)
	end

	local ok, result = pcall(t31.GameLib.Api(Config2.Online.Helper).GetOnlineRewardConfig)
	local v1039 = ok and type(result) == "table" and result or {}

	for k in pairs(v1039) do
		t31.Util.Remote("Online", "TryClaimRE"):FireServer(k)
	end

	t31.Data.Get(true)
end
t31.Claim.Code = function(p269)
	local u1041
	local ok, result = pcall(t31.Util.Remote, "Message", "MessageRE")
	local connection = ok and result.OnClientEvent:Connect(function(p270)
		u1041 = u1041 or tostring(p270)
	end)
	local ok2, result2 = pcall(function()
		return t31.Util.Remote("Code", "TryUseCodeRF"):InvokeServer(p269)
	end)
	local v1047 = os.clock() + Config.CodeReplyWait

	while connection and not u1041 and os.clock() < v1047 do
		task.wait(0.05)
	end

	if connection then
		connection:Disconnect()
	end

	if not ok2 then
		return "failed: " .. tostring(result2)
	end

	local v1048 = u1041 or "no reply"

	return v1048
end
t31.Claim.AllCodes = function()
	local t77 = {}

	for _, code in ipairs(Config.Codes) do
		table.insert(t77, ("%s: %s"):format(code, t31.Claim.Code(code)))
	end

	return table.concat(t77, "\n")
end

do
	t31.SuperLoot.Kill = function(p271)
		if type(p271) ~= "string" or State.LootPending[p271] then
			return false
		end

		local EnemyFolder = workspace:FindFirstChild("EnemyFolder") or workspace:FindFirstChild("EnemyFolder_Server")
		local v1053 = EnemyFolder and EnemyFolder:FindFirstChild(p271)
		local HPValue = v1053 and v1053:FindFirstChild("HPValue")

		if not HPValue or type(HPValue.Value) ~= "number" then
			return false
		end

		State.LootPending[p271] = coroutine.running()

		local ok, result = pcall(function()
			local Attack = t31.GameLib.Api(ReplicatedStorage.Utils.CommunicationUtils).TryGetBindableEvent("Attack", "EnemyHitBE")

			if not Attack or not Attack:IsA("BindableEvent") then
				error("EnemyHitBE unavailable", 0)
			end

			local t78 = {
				SkillID = t31.Boss.AttackId() or "G_ATK_1",
				IsCrit = State.Opt.AuraCritical,
				Damage = State.Opt.AuraDamage
			}

			for i = 1, math.min(50, math.max(1, math.ceil(HPValue.Value))) do
				if State.Alive then
					Attack:Fire(p271, State.Opt.AuraDamage, t78)

					continue
				end

				return false
			end

			task.wait(0.1)

			local SuperLoot = t31.Util.FindRemote("SuperLoot", "KillSuperLootRE")

			if SuperLoot then
				SuperLoot:FireServer(p271)
			end

			task.wait(0.15)

			local Stage = t31.Util.FindRemote("Stage", "GetOreRF")

			if Stage then
				Stage:InvokeServer(p271)
			end

			local Stage2 = t31.Util.FindRemote("Stage", "ClaimedAllOreRE")

			if Stage2 then
				Stage2:FireServer()
			end

			return true
		end)

		State.LootPending[p271] = nil

		if not ok then
			error(result, 0)
		end

		return result
	end
end

t31.SuperLoot.KillExisting = function()
	for _, v in ipairs({
		workspace:FindFirstChild("EnemyFolder"),
		workspace:FindFirstChild("EnemyFolder_Server")
	}) do
		if v then
			for _, child in ipairs(v:GetChildren()) do
				local attribute = child:GetAttribute("EnemyID")

				if type(attribute) == "string" and attribute:find("^Super") then
					t31.SuperLoot.Queue(child.Name)
				end
			end
		end
	end
end

do
	t31.SuperLoot.Queue = function(p272)
		if not State.Alive or type(p272) ~= "string" or State.LootSeen[p272] then
			return
		end

		if #State.LootQueue >= 256 then
			return
		end

		State.LootSeen[p272] = true
		table.insert(State.LootQueue, p272)
	end
end

do
	t31.SuperLoot.Step = function()
		local v1068 = table.remove(State.LootQueue, 1)

		if v1068 then
			t31.SuperLoot.Kill(v1068)

			return
		end
	end
end

do
	t31.SuperLoot.Bind = function()
		table.insert(State.Conns, t31.Util.Remote("SuperLoot", "RefreshSuperLootRE").OnClientEvent:Connect(function(p273, p274)
			if State.Opt.SuperLootAura then
				t31.SuperLoot.Queue(p274)
			end
		end))

		local EnemyFolder = workspace:FindFirstChild("EnemyFolder")

		if EnemyFolder then
			table.insert(State.Conns, EnemyFolder.ChildRemoved:Connect(function(child)
				State.LootSeen[child.Name] = nil
				State.LootPending[child.Name] = nil
			end))
		end
	end
end

do
	t31.Combat.KillAll = function()
		local Attack = t31.GameLib.Api(ReplicatedStorage.Utils.CommunicationUtils).TryGetBindableEvent("Attack", "EnemyHitBE")

		if not Attack or not Attack:IsA("BindableEvent") then
			error("EnemyHitBE unavailable", 0)
		end

		local AuraDamage = State.Opt.AuraDamage
		local v1072 = Config.BossAttackIds[LocalPlayer:GetAttribute("WeaponType")] or "K_ATK_1"
		local t79 = {
			SkillID = v1072,
			IsCrit = State.Opt.AuraCritical,
			Damage = AuraDamage
		}
		local Character = LocalPlayer.Character
		local Position = Character and Character:GetPivot().Position
		local AuraMapWide = State.Opt.AuraMapWide or State.Opt.AuraRange == 0
		local AuraRange = State.Opt.AuraRange
		local v1078 = math.clamp(State.Opt.AuraBurst or 10, 1, 50)
		local AuraTarget = State.Opt.AuraTarget or "All"
		local n35 = 0
		local Attack2 = t31.Util.FindRemote("Attack", "UseAnyATKRE")
		local Attack3 = t31.Util.FindRemote("Attack", "AttackEnemyServiceRE")
		local Attack4 = t31.Util.FindRemote("Attack", "KillEnemyRE")
		local SuperLoot = t31.Util.FindRemote("SuperLoot", "KillSuperLootRE")
		local Stage = t31.Util.FindRemote("Stage", "GetOreRF")

		t31.Util.FindRemote("Stage", "GetEnhantStoneRE")

		for _, v in ipairs({
			workspace:FindFirstChild("EnemyFolder"),
			workspace:FindFirstChild("EnemyFolder_Server")
		}) do
			if v then
				local children = v:GetChildren()

				for _, child in ipairs(children) do
					if not State.Alive or not (State.Opt.KillAura or State.Opt.AutoBattle) then
						return n35
					end

					local v1091 = tostring(child:GetAttribute("EnemyID") or ""):find("^Super") ~= nil
					local v1092 = v.Name == "EnemyFolder_Server"

					if AuraTarget == "Normal" and (v1091 or v1092) or AuraTarget == "Super" and not v1091 or AuraTarget == "Boss" and not v1092 then
						continue
					end

					local HPValue = child:FindFirstChild("HPValue")

					if (not HPValue or type(HPValue.Value) ~= "number" or not (HPValue.Value <= 0)) and child:GetAttribute("Dead") ~= true and (AuraMapWide or not Position or not child:IsA("Model") or not (AuraRange < (child:GetPivot().Position - Position).Magnitude)) then
						local Name = child.Name
						local v1095 = v1091

						if v1095 then
							v1095 = math.min(v1078, math.max(1, math.ceil(HPValue and HPValue.Value or 10)))
						end

						v1095 = v1095 or 1

						for i = 1, v1095 do
							Attack:Fire(Name, AuraDamage, t79)
						end

						if Attack2 and Attack3 then
							local serverTimeNow = workspace:GetServerTimeNow()

							pcall(Attack2.FireServer, Attack2, v1072, serverTimeNow)
							pcall(Attack3.FireServer, Attack3, { Name }, {
								Phase = 1,
								SkillID = v1072,
								Attacker = LocalPlayer
							}, serverTimeNow)
						end

						if v1091 then
							if SuperLoot then
								pcall(SuperLoot.FireServer, SuperLoot, Name)
							end

							if Stage then
								pcall(Stage.InvokeServer, Stage, Name)
							end
						elseif Attack4 then
							pcall(Attack4.FireServer, Attack4, Name)
						end

						n35 += 1

						if State.Opt.AuraBatch <= n35 then
							break
						end
					end
				end

				if State.Opt.AuraBatch <= n35 then
					break
				end
			end
		end

		if State.Opt.AutoCollectDrops then
			local Stage2 = t31.Util.FindRemote("Stage", "ClaimedAllOreRE")

			if Stage2 then
				pcall(Stage2.FireServer, Stage2)
			end
		end

		return n35
	end
end

t31.Combat.Start = function()
	if State.AuraLoop then
		return
	end

	State.AuraLoop = task.defer(function()
		while State.Alive and State.Opt.KillAura do
			t31.Scheduler.Run("KillAura", t31.Combat.KillAll)
			task.wait(State.Opt.AuraInterval)
		end

		State.AuraLoop = nil
	end)
end
t31.Guard.HookDamage = function()
	if State.RestoreDamage then
		return true
	end

	local v1099 = t31.GameLib.Require(ReplicatedStorage.CTRL.HPCTRL)
	local DamageOnce = v1099 and v1099.DamageOnce

	if type(DamageOnce) ~= "function" then
		return false
	end

	v1099.DamageOnce = function(p275, p276)
		if p275 == LocalPlayer and State.Opt.GodMode then
			return false
		end

		return DamageOnce(p275, p276)
	end
	State.RestoreDamage = function()
		v1099.DamageOnce = DamageOnce
		State.RestoreDamage = nil
	end

	return true
end
t31.Guard.HookOreLoss = function()
	if State.RestoreNamecall then
		return true
	end

	local Compat = t31.Compat

	if not Compat or not Compat.Caps.Namecall then
		return false
	end

	local ok, result = pcall(t31.Util.Remote, "Stage", "LostAllOreRF")

	if not ok then
		warn("[NEOX HUB] keep ore:", result)

		return false
	end

	local v1104
	local v1105

	v1104, v1105 = Compat.HookMeta(game, "__namecall", function(p277, ...)
		if p277 == result and State.Opt.KeepOre and getnamecallmethod() == "InvokeServer" then
			return {}
		end

		return v1104(p277, ...)
	end)

	if v1104 then
		State.RestoreNamecall = function()
			State.RestoreNamecall = nil
			v1105()
		end

		return true
	end

	return false
end
t31.Guard.UnhookOreLoss = function()
	if State.RestoreNamecall then
		State.RestoreNamecall()
	end
end
t31.Guard.Stop = function()
	if State.RestoreDamage then
		State.RestoreDamage()
	end

	t31.Guard.UnhookOreLoss()
end

do
	t31.Race.Choices = function()
		local v1106 = t31.GameLib.Need(Config2.Class.Config)
		local v1107 = t31.GameLib.Need(Config2.Class.Show)
		local t80 = {}

		for k in pairs(v1106) do
			table.insert(t80, k)
		end

		table.sort(t80, function(p278, p279)
			return v1106[p278].Weight < v1106[p279].Weight
		end)

		local t81 = {}
		local t82 = {}

		for _, v in ipairs(t80) do
			local s4 = "%s (%s)"
			local format = ("%s (%s)").format
			local DisplayName = v1107[v] and v1107[v].DisplayName
			local v1117 = format(s4, DisplayName or v, v1106[v].Rarity)

			t82[v1117] = v
			table.insert(t81, v1117)
		end

		return t81, t82
	end
end

t31.Race.EquipBest = function()
	local Class = t31.Data.Get().Class
	local v1119 = t31.GameLib.Need(Config2.Class.Config)
	local v1120
	local huge = math.huge

	for k, v in pairs(Class.have) do
		local Weight = v1119[v] and v1119[v].Weight or math.huge

		if Weight < huge then
			v1120 = k
			huge = Weight
		end
	end

	if not v1120 or tostring(v1120) == tostring(Class.equiped) then
		return false
	end

	t31.Util.Remote("Class", "ChangeEquipedIndexRE"):FireServer(tostring(v1120))
	t31.Data.Get(true)

	return true
end

do
	t31.Race.RarityLevel = function(p280)
		local ok, result = pcall(t31.GameLib.Api(Config2.Rarity.Helper).GetRarityLevel, p280)

		return ok and tonumber(result) or 0
	end
end

t31.Race.Level = function(p281)
	local v1127 = p281 and t31.GameLib.Need(Config2.Class.Config)[p281]

	return v1127 and t31.Race.RarityLevel(v1127.Rarity) or 0
end
t31.Race.RarityChoices = function()
	local t83 = {}
	local t84 = {}

	for _, v in pairs(t31.GameLib.Need(Config2.Class.Config)) do
		if not t83[v.Rarity] then
			t83[v.Rarity] = true
			table.insert(t84, {
				v.Rarity,
				t31.Race.RarityLevel(v.Rarity)
			})
		end
	end

	table.sort(t84, function(p282, p283)
		return p282[2] < p283[2]
	end)

	local t85 = { "Off" }
	local t86 = {}

	for _, v in ipairs(t84) do
		local v1136 = v[1] .. "+"

		table.insert(t85, v1136)
		t86[v1136] = v[2]
	end

	return t85, t86
end
t31.Race.Stars = function(p284)
	local recored = t31.GameLib.Need(ReplicatedStorage.LocalData.ClassData).GetData().recored
	local v1138 = recored and recored[p284]

	return v1138 and tonumber(v1138.Level) or 0
end
t31.Race.IsGoal = function(p285)
	if not p285 then
		return false
	end

	local v1139 = State.Opt.RaceTargets[p285] or State.Opt.RaceMinLevel ~= nil and t31.Race.Level(p285) >= State.Opt.RaceMinLevel

	if v1139 then
		v1139 = t31.Race.Stars(p285) >= (State.Opt.RaceStar or 0)
	end

	return v1139
end
t31.Race.PickSlot = function(p286)
	local RaceSlot = State.Opt.RaceSlot or "Equipped"
	local v1141 = RaceSlot == "Equipped" and tostring(p286.equiped)
	local ok = v1141

	if not ok then
		v1141 = RaceSlot:match("%d+")
		ok = v1141
	end

	if not (ok and p286.have[v1141]) then
		return nil, "that slot is not unlocked"
	end

	if p286.lock and p286.lock[v1141] then
		return nil, "that slot is locked"
	end

	return v1141
end

do
	t31.Race.MuteAnim = function(p287)
		if not t31.Compat.Caps.Connections then
			return
		end

		for _, v in ipairs(getconnections(t31.Util.Remote("Class", "ShowLuckResultRE").OnClientEvent)) do
			if p287 then
				v:Disable()
			else
				v:Enable()
			end
		end
	end
end

t31.Race.EnsureRolls = function(p288)
	if (p288.GetData().luckTimes or 0) > 0 then
		return true
	end

	if not State.Opt.RaceBuyRolls then
		return false
	end

	local v1145 = t31.GameLib.Need(Config2.Season.GoodsConfig)
	local v1146 = t31.Season.Current()

	for k, v in pairs(v1145) do
		if v.ID == "ClassRoll" and v1146 then
			if not (v.NeedSeasonCoin <= (v1146.SeasonCoin or 0)) then
				continue
			end

			if not (((v1146.Goods or {})[k] or 0) < (v.Store or 1)) then
				continue
			end

			t31.Util.Remote("Season", "ExchangeGoodsRE"):FireServer(k)

			local v1149 = os.clock() + Config.RaceResultWait * 2

			while true do
				task.wait(0.1)

				if not State.Alive then
					break
				end

				if not ((p288.GetData().luckTimes or 0) > 0) then
					if not (v1149 <= os.clock()) then
						continue
					end
				end

				break
			end

			return (p288.GetData().luckTimes or 0) > 0
		end
	end

	return false
end
t31.Race.RollUntil = function()
	local v1150 = t31.GameLib.Need(ReplicatedStorage.LocalData.ClassData)
	local Class = t31.Util.Remote("Class", "LuckOnceRE")
	local v1152 = t31.Race.RarityLevel(Config.RaceProtectRarity)

	State.RaceRolls = 0

	local v1153

	while true do
		if not State.Alive or not State.Opt.AutoRace then
			return "stopped"
		end

		local v1154 = v1150.GetData()
		local v1155

		v1155, v1153 = t31.Race.PickSlot(v1154)

		if not v1155 then
			break
		end

		local v1156 = v1154.have[v1155]

		if t31.Race.IsGoal(v1156) then
			if State.Opt.RaceLock then
				t31.Util.Remote("Class", "SetIndexLockRE"):FireServer(v1155)
			end

			return "got", v1156
		end

		if State.Opt.RaceProtect and v1152 <= t31.Race.Level(v1156) then
			return "blocked", "this slot holds a Mythic+ race"
		end

		if not t31.Race.EnsureRolls(v1150) then
			return "empty"
		end

		Class:FireServer(v1155)
		State.RaceRolls += 1

		local v1157 = os.clock() + Config.RaceResultWait

		while true do
			task.wait()

			if v1150.GetData().have[v1155] ~= v1156 then
				break
			elseif v1157 < os.clock() then
				break
			end
		end

		task.wait(Config.RaceRollDelay)
	end

	return "blocked", v1153
end
t31.Pet.Store = function(p289)
	local v1158 = t31.Data.Get(p289)

	return v1158 and v1158.Pet or {}
end
t31.Pet.Rarity = function(p290)
	local v1159 = t31.GameLib.Need(Config2.Pet.Config)[p290]

	return v1159 and v1159.Rarity
end
t31.Pet.Score = function(p291)
	if type(p291) ~= "table" or p291.Type ~= "Pet" then
		return -1
	end

	local v1160 = t31.GameLib.Need(Config2.Pet.Config)[p291.ID]

	if not v1160 then
		return 0
	end

	local v1161 = t31.Race.RarityLevel(v1160.Rarity)
	local n36 = 0
	local ok, result = pcall(t31.GameLib.Api(ReplicatedStorage.Utils.BalanceUtils).GetPetBoosts, p291)

	if ok and type(result) == "table" then
		for _, v in pairs(result) do
			if type(v) == "number" then
				n36 += v
			end
		end
	end

	return v1161 * 10000 + n36 * 1000 + (p291.Level or 1) * 10 + (type(p291.ExtraSkill) == "table" and #p291.ExtraSkill or 0) * 500 + t31.Util.Tier(p291.ID)
end
t31.Pet.ResetVFX = function()
	pcall(function()
		local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
		local OpenEggGui = PlayerGui and PlayerGui:FindFirstChild("OpenEggGui")

		if OpenEggGui and OpenEggGui.Enabled then
			local OpenEggVFX = ReplicatedStorage:FindFirstChild("GuiUtils") and ReplicatedStorage.GuiUtils:FindFirstChild("PetGUI") and ReplicatedStorage.GuiUtils.PetGUI:FindFirstChild("OpenEggVFX")

			if OpenEggVFX then
				t31.GameLib.Api(OpenEggVFX).Reset()
			end
		end
	end)
end
t31.Pet.MuteAnim = function(p292)
	if t31.Compat and t31.Compat.Caps.Connections then
		local Pet = t31.Util.FindRemote("Pet", "ShowLuckResult")

		if Pet and Pet:IsA("RemoteEvent") then
			for _, v in ipairs(getconnections(Pet.OnClientEvent)) do
				if p292 then
					v:Disable()
				else
					v:Enable()
				end
			end
		end
	end

	if p292 then
		t31.Pet.ResetVFX()
	end
end
t31.Pet.Bind = function()
	local Pet = t31.Util.FindRemote("Pet", "ShowLuckResult")

	if Pet and Pet:IsA("RemoteEvent") then
		table.insert(State.Conns, Pet.OnClientEvent:Connect(function()
			if State.Opt.SkipEggAnim then
				task.defer(t31.Pet.ResetVFX)
				task.delay(0.15, t31.Pet.ResetVFX)
			end
		end))
	end
end

do
	t31.Pet.Counts = function(p293)
		local v1174 = p293 or t31.Pet.Store()
		local n37 = 0
		local n38 = 0
		local have = v1174.have or {}

		for _, v in pairs(have) do
			if v.Type == "Pet" then
				n37 += 1
			elseif v.Type == "Egg" and not v.HatchReadyTick then
				n38 += 1
			end
		end

		return n37, n38
	end
end

t31.Pet.TrimEggs = function(p294)
	local v1180 = t31.Pet.Store()
	local t87 = {}
	local n39 = 0
	local have = v1180.have or {}

	for k, v in pairs(have) do
		if v.Type == "Egg" and not v.HatchReadyTick then
			t87[v.ID] = t87[v.ID] or {}
			table.insert(t87[v.ID], k)
			n39 += 1
		end
	end

	local Pet = t31.Util.Remote("Pet", "DeleteRE")
	local n40 = 0
	local v1188 = math.max(1, State.Opt.KeepPerEgg or 10)
	local maxEggNum = v1180.maxEggNum or 25

	for k, v in pairs(t87) do
		local v1192 = v1188

		if p294 and k ~= p294 and maxEggNum - 3 <= n39 then
			v1192 = math.min(v1192, math.max(2, math.floor(maxEggNum / 4)))
		end

		for i = v1192 + 1, #v do
			Pet:FireServer(v[i])
			n40 += 1
			n39 -= 1
		end
	end

	if n40 > 0 then
		t31.Data.Get(true)
	end

	return n40
end

local function cleanBag()
	local v1195 = t31.Pet.Store()
	local t88 = {}
	local equiped = v1195.equiped or {}

	for _, v in pairs(equiped) do
		t88[v] = true
	end

	local t89 = {}
	local have = v1195.have or {}

	for k, v in pairs(have) do
		if v.Type == "Pet" then
			if v.DeployStartTick then
				t88[k] = true
			end

			table.insert(t89, {
				uuid = k,
				entry = v,
				score = t31.Pet.Score(v)
			})
		end
	end

	table.sort(t89, function(p295, p296)
		return p295.score > p296.score
	end)

	local n41 = 1
	local v1205 = #t89
	local n42 = 1
	local KeepBestPets = State.Opt.KeepBestPets or 6

	for i = n41, math.min(v1205, math.max(n42, KeepBestPets)) do
		t88[t89[i].uuid] = true
	end

	local Pet = t31.Util.Remote("Pet", "DeleteRE")
	local n43 = 0

	for _, v in ipairs(t89) do
		local v1213 = t31.Pet.Rarity(v.entry.ID)

		if not t88[v.uuid] and State.Opt.DeletePetRarities[v1213] then
			Pet:FireServer(v.uuid)
			n43 += 1
		end
	end

	local AutoDeleteEggs = State.Opt.AutoDeleteEggs and t31.Pet.TrimEggs() or 0

	if n43 > 0 then
		t31.Data.Get(true)
	end

	return n43, AutoDeleteEggs
end

t31.Pet.CleanBag = cleanBag
t31.Pet.HatchStep = function()
	t31.Pet.MuteAnim(true)

	local v1215 = t31.Pet.Store()
	local serverTimeNow = workspace.GetServerTimeNow and workspace:GetServerTimeNow() or workspace:GetAttribute("ServerTime") or os.time()
	local v1217 = t31.Pet.Counts(v1215)
	local maxPetNum = v1215.maxPetNum or 25

	if maxPetNum - 2 <= v1217 or State.Opt.AutoSellPet then
		t31.Pet.CleanBag()
		v1215 = t31.Pet.Store(true)
		v1217 = t31.Pet.Counts(v1215)
	end

	local Pet = t31.Util.Remote("Pet", "TryOpenEggRE")
	local Pet2 = t31.Util.Remote("Pet", "TryHatchEggRE")
	local n44 = 0
	local hatched = v1215.hatched or {}

	for _, v in pairs(hatched) do
		local have = v1215.have and v1215.have[v]

		if have then
			if (have.HatchReadyTick or 0) <= serverTimeNow and v1217 + n44 < maxPetNum then
				Pet:FireServer(v)
				n44 += 1
			end
		end
	end

	if n44 > 0 then
		t31.Pet.ResetVFX()
		v1215 = t31.Pet.Store(true)
		t31.Pet.Counts(v1215)
	end

	local n45 = 0
	local hatched2 = v1215.hatched or {}

	for _ in pairs(hatched2) do
		n45 += 1
	end

	local v1229 = math.max(0, (v1215.maxHatchNum or 3) - n45)
	local n46 = 0

	if v1229 > 0 then
		local s5 = "Egg2"

		if State.Opt.TargetPet and State.PetTargetLabels and State.PetTargetLabels[State.Opt.TargetPet] then
			local v1232 = State.PetTargetLabels[State.Opt.TargetPet]
			local v1233 = t31.GameLib.Need(Config2.Egg.Config)
			local pairs_ = pairs
			local v1235 = v1233 or {}

			for k, v in pairs_(v1235) do
				if v.PetList then
					for _, v2 in ipairs(v.PetList) do
						if (type(v2) == "table" and (v2.ID or v2[1]) or v2) == v1232 then
							s5 = k

							break
						end
					end
				end
			end
		end

		local t90 = {}
		local pairs_ = pairs
		local have = v1215.have or {}

		for k, v in pairs_(have) do
			if v.Type == "Egg" and not v.HatchReadyTick then
				table.insert(t90, {
					uuid = k,
					id = v.ID,
					isTarget = v.ID == s5,
					tier = t31.Util.Tier(v.ID)
				})
			end
		end

		table.sort(t90, function(p297, p298)
			if p297.isTarget ~= p298.isTarget then
				return p297.isTarget
			end

			if State.Opt.HatchBestFirst then
				return p297.tier > p298.tier
			end

			return p297.tier < p298.tier
		end)

		for i = 1, math.min(v1229, #t90) do
			Pet2:FireServer(t90[i].uuid)
			n46 += 1
		end
	end

	if n46 > 0 or n44 > 0 then
		t31.Data.Get(true)
		t31.Pet.ResetVFX()
	end

	if State.Opt.AutoDeleteEggs then
		t31.Pet.TrimEggs()
	end

	return n44, n46
end
t31.Pet.InstantHatchAll = function()
	t31.Pet.MuteAnim(true)

	local v1246 = t31.Pet.Store(true)
	local Pet = t31.Util.Remote("Pet", "TryOpenEggRE")
	local Pet2 = t31.Util.Remote("Pet", "TryHatchEggRE")
	local serverTimeNow = workspace.GetServerTimeNow and workspace:GetServerTimeNow() or workspace:GetAttribute("ServerTime") or os.time()

	if not v1246.maxPetNum then
	end

	t31.Pet.CleanBag()

	local v1250 = t31.Pet.Store(true)
	local n47 = 0
	local n48 = 0
	local hatched = v1250.hatched or {}

	for _, v in pairs(hatched) do
		local have = v1250.have and v1250.have[v]

		if have then
			if (have.HatchReadyTick or 0) <= serverTimeNow then
				Pet:FireServer(v)
				n47 += 1
			end
		end
	end

	if n47 > 0 then
		t31.Pet.ResetVFX()
		v1250 = t31.Pet.Store(true)
	end

	local n49 = 0
	local hatched2 = v1250.hatched or {}

	for _ in pairs(hatched2) do
		n49 += 1
	end

	local v1260 = math.max(0, (v1250.maxHatchNum or 3) - n49)

	if v1260 > 0 then
		local t91 = {}
		local pairs_ = pairs
		local have = v1250.have or {}

		for k, v in pairs_(have) do
			if v.Type == "Egg" and not v.HatchReadyTick then
				table.insert(t91, {
					uuid = k,
					tier = t31.Util.Tier(v.ID)
				})
			end
		end

		table.sort(t91, function(p299, p300)
			return p299.tier > p300.tier
		end)

		for i = 1, math.min(v1260, #t91) do
			Pet2:FireServer(t91[i].uuid)
			n48 += 1
		end

		t31.Pet.ResetVFX()
		t31.Data.Get(true)

		if State.Opt.AutoEquipPet then
			t31.Pet.EquipBest()
		end
	else
		t31.Pet.ResetVFX()
		t31.Data.Get(true)

		if State.Opt.AutoEquipPet then
			t31.Pet.EquipBest()
		end
	end

	if State.Opt.AutoFeedPet then
		t31.Pet.FeedBest()
	end

	return n47, n48
end
t31.Pet.Choices = function()
	local t92 = {}
	local petTargetLabels = {}
	local Pet = Config2:FindFirstChild("Pet")
	local Show = Pet and Pet:FindFirstChild("Show") and t31.GameLib.Require(Pet.Show)
	local Config3 = Pet and Pet:FindFirstChild("Config") and t31.GameLib.Require(Pet.Config)

	if Show or Config3 then
		local t93 = {}
		local t94 = {}

		if Show then
			for k in pairs(Show) do
				t94[k] = true
			end
		end

		if Config3 then
			for k in pairs(Config3) do
				t94[k] = true
			end
		end

		for k in pairs(t94) do
			t93[#t93 + 1] = k
		end

		table.sort(t93, function(p301, p302)
			local Rarity = Config3 and Config3[p301] and Config3[p301].Rarity or ""
			local Rarity2 = Config3 and Config3[p302] and Config3[p302].Rarity or ""
			local v1279 = t31.Race.RarityLevel(Rarity)
			local v1280 = t31.Race.RarityLevel(Rarity2)

			if v1279 == v1280 then
				return t31.Util.Tier(p301) > t31.Util.Tier(p302)
			end

			return v1279 > v1280
		end)

		for _, v in ipairs(t93) do
			local v1283 = "[" .. (Config3 and Config3[v] and Config3[v].Rarity or "Pet") .. "] " .. (Show and Show[v] and (Show[v].DisplayName or Show[v].Name) or Config3 and Config3[v] and Config3[v].Name or v) .. " (" .. v .. ")"

			t92[#t92 + 1] = v1283
			petTargetLabels[v1283] = v
		end
	end

	State.PetTargetLabels = petTargetLabels

	return t92
end
t31.Pet.LockAllGodPets = function()
	local v1284 = t31.Pet.Store(true)
	local Backpack = t31.Util.Remote("Backpack", "SetLockRE")
	local n50 = 0
	local have = v1284.have or {}

	for k, v in pairs(have) do
		if v.Type == "Pet" and not v.Lock then
			local v1290 = t31.Pet.Rarity(v.ID)

			if not (t31.Race.RarityLevel(v1290) >= 4) then
				if not table.find(v1284.equiped or {}, k) then
					continue
				end
			end

			Backpack:FireServer(k, true)
			n50 += 1
		end
	end

	return n50
end

local function farmAndHatchTarget(p303, p304)
	math.max(1, math.floor(p304 or 1))

	local v1292 = t31.GameLib.Need(Config2.Egg.Config)
	local s6 = "Egg2"
	local v1294 = v1292 or {}

	for k, v in pairs(v1294) do
		if v.PetList then
			for _, v2 in ipairs(v.PetList) do
				if (type(v2) == "table" and (v2.ID or v2[1]) or v2) == p303 then
					s6 = k

					break
				end
			end
		end
	end

	local v1299 = t31.Pet.Store(true)
	local n51 = 0
	local have = v1299.have or {}

	for _, v in pairs(have) do
		if v.Type == "Egg" and not (v.ID ~= s6 or v.HatchReadyTick) then
			n51 += 1
		end
	end

	if n51 < 5 then
		t31.Pet.TrimEggs(s6)
		t31.Stage.FarmTurbo(s6, "Egg", 15)
		t31.Pet.Store(true)
	end

	local _ = t31.Pet.HatchStep()
	local v1306 = t31.Pet.Store(true)
	local serverTimeNow = workspace.GetServerTimeNow and workspace:GetServerTimeNow() or workspace:GetAttribute("ServerTime") or os.time()
	local huge = math.huge
	local hatched = v1306.hatched or {}

	for _, v in pairs(hatched) do
		local have2 = v1306.have and v1306.have[v]

		if have2 and have2.HatchReadyTick then
			local v1313 = math.max(0, have2.HatchReadyTick - serverTimeNow)

			if v1313 < huge then
				huge = v1313
			end
		end
	end

	local n52 = 0
	local have2 = v1306.have or {}

	for k, v in pairs(have2) do
		if v.Type == "Pet" and v.ID == p303 then
			n52 += 1

			if State.Opt.AutoLockTargetPet and not v.Lock then
				t31.Util.Remote("Backpack", "SetLockRE"):FireServer(k, true)
			end
		end
	end

	if n52 > 0 then
		t31.Pet.EquipBest()
		t31.Pet.FeedAllMax()

		return n52, ("Acquired %s!"):format(p303)
	end

	if huge < math.huge then
		return 0, ("Incubating %s (%ds left)"):format(s6, huge)
	end

	return 0, "No eggs incubating"
end

t31.Pet.FarmAndHatchTarget = farmAndHatchTarget
t31.Pet.ChaseStep = function()
	if not State.Opt.AutoChaseTargetPet then
		return
	end

	local PetTargetLabels = State.PetTargetLabels and State.PetTargetLabels[State.Opt.TargetPet]

	if not PetTargetLabels then
		return
	end

	local v1319 = t31.Pet.FarmAndHatchTarget(PetTargetLabels, State.Opt.TargetPetCopies or 1)

	if (State.Opt.TargetPetCopies or 1) <= v1319 then
		State.Opt.AutoChaseTargetPet = false

		if t31.Options and t31.Options.AutoChaseTargetPet then
			local AutoChaseTargetPet = t31.Options.AutoChaseTargetPet

			task.defer(function()
				AutoChaseTargetPet:SetValue(false)
			end)
		end
	end
end
t31.Pet.InfiniteLoopStep = function()
	local v1321 = t31.Pet.Store(true)
	local _, v1323 = t31.Pet.Counts(v1321)

	if v1323 < (v1321.maxEggNum or 25) - 5 then
		t31.Stage.FarmEggsAndFood(20)
	end

	t31.Pet.HatchStep()
	t31.Pet.EquipBest()
	t31.Pet.FeedBest()
	t31.Pet.DeployStep()
end
t31.Pet.EquipBest = function()
	local v1324 = t31.Pet.Store()
	local t95 = {}
	local have = v1324.have or {}

	for k, v in pairs(have) do
		if v.Type == "Pet" then
			table.insert(t95, {
				uuid = k,
				score = t31.Pet.Score(v)
			})
		end
	end

	if #t95 == 0 then
		return 0
	end

	table.sort(t95, function(p305, p306)
		return p305.score > p306.score
	end)

	local maxEquipNum = v1324.maxEquipNum or 1
	local t96 = {}
	local t97 = {}

	for i = 1, math.min(maxEquipNum, #t95) do
		t96[t95[i].uuid] = t95[i].score
		table.insert(t97, t95[i])
	end

	local t98 = {}
	local equiped = v1324.equiped or {}

	for _, v in pairs(equiped) do
		t98[v] = true
	end

	local Pet = t31.Util.Remote("Pet", "IsEquipPetRE")
	local n53 = 0

	for k in pairs(t98) do
		if not t96[k] then
			local have2 = v1324.have and v1324.have[k]
			local v1341 = have2 and t31.Pet.Score(have2) or -1
			local v1342 = t97[1]

			if v1342 and v1341 < v1342.score then
				Pet:FireServer(k, false)
				t98[k] = nil
			end
		end
	end

	for _, v in ipairs(t97) do
		if not t98[v.uuid] then
			Pet:FireServer(v.uuid, true)
			n53 += 1
		end
	end

	if n53 > 0 then
		t31.Data.Get(true)
	end

	return n53
end

do
	t31.Pet.FeedBest = function()
		local v1345 = t31.Data.Get()
		local Pet = v1345.Pet or {}
		local v1347 = t31.GameLib.Need(Config2.Food.Config)
		local v1348 = t31.GameLib.Api(Config2.Pet.Helper)
		local t99 = {}
		local have = v1345.Backpack.have or {}

		for k, v in pairs(have) do
			local v1353 = math.floor(v.Number or 0)
			local v1354 = v.Type == "Food" and v1347[v.ID]

			if v1354 and v1353 >= 1 then
				if (v1354.Exp or 0) > 0 then
					table.insert(t99, {
						uuid = k,
						count = v1353,
						exp = v1354.Exp
					})
				end
			end
		end

		if #t99 == 0 then
			return 0
		end

		table.sort(t99, function(p307, p308)
			return p307.exp > p308.exp
		end)

		local t100 = {}
		local equiped = Pet.equiped or {}

		for _, v in pairs(equiped) do
			t100[v] = true
		end

		local t101 = {}
		local have2 = Pet.have or {}

		for k, v in pairs(have2) do
			if v.Type == "Pet" then
				if not v1348.CheckLevelIsMax(v.Level or 1, v.ID) then
					table.insert(t101, {
						uuid = k,
						entry = v,
						priority = (t100[k] and 1e9 or 0) + (v.DeployStartTick and 100000000 or 0) + t31.Pet.Score(v)
					})
				end
			end
		end

		if #t101 == 0 then
			return 0
		end

		table.sort(t101, function(p309, p310)
			return p309.priority > p310.priority
		end)

		local v1363 = t101[1]
		local v1364 = v1348.GetMaxLevel(v1363.entry.ID) or 20
		local v1365 = -(v1363.entry.Exp or 0)
		local Level = v1363.entry.Level or 1

		for i = Level + 1, v1364 do
			v1365 += v1348.GetNeedExp(i) or 0
		end

		if v1365 <= 0 then
			return 0
		end

		local t102 = {}
		local v1369 = false

		for _, v in ipairs(t99) do
			if v1365 <= 0 then
				break
			end

			local v1372 = math.min(v.count, math.max(1, math.ceil(v1365 / v.exp)))

			if v1372 > 0 then
				t102[v.uuid] = v1372
				v1365 -= v1372 * v.exp
				v1369 = true
			end
		end

		if not v1369 then
			return 0
		end

		t31.Util.Remote("Pet", "FeedPetRE"):FireServer(v1363.uuid, t102)
		t31.Data.Get(true)

		return 1
	end
end

t31.Pet.FeedAllMax = function()
	local n54 = 0

	for i = 1, 15 do
		local v1375 = t31.Pet.FeedBest()

		if v1375 <= 0 then
			break
		end

		n54 += v1375
		task.wait(0.05)
	end

	return n54
end
t31.Pet.DeployStep = function()
	local v1376 = t31.Pet.Store()

	if type(v1376.deployRewardList) == "table" and next(v1376.deployRewardList) ~= nil then
		t31.Util.Remote("Pet", "ClaimAllDeployRewardRE"):FireServer()
	end

	local n55 = 0
	local t103 = {}
	local have = v1376.have or {}

	for k, v in pairs(have) do
		if v.Type == "Pet" then
			if v.DeployStartTick then
				n55 += 1
			else
				table.insert(t103, {
					uuid = k,
					score = t31.Pet.Score(v)
				})
			end
		end
	end

	local v1382 = (v1376.maxDeployNum or 2) - n55

	if v1382 <= 0 or #t103 == 0 then
		return 0
	end

	table.sort(t103, function(p311, p312)
		return p311.score > p312.score
	end)

	local Pet = t31.Util.Remote("Pet", "IsDeployPetRE")
	local n56 = 0

	for i = 1, math.min(v1382, #t103) do
		Pet:FireServer(t103[i].uuid, true)
		n56 += 1
	end

	if n56 > 0 then
		t31.Data.Get(true)
	end

	return n56
end

do
	t31.Pet.StatusText = function(p313)
		local Pet = (p313 or t31.Data.Get() or {}).Pet or {}
		local v1387, v1388 = t31.Pet.Counts(Pet)
		local n57 = 0
		local hatched = Pet.hatched or {}

		for _ in pairs(hatched) do
			n57 += 1
		end

		local n58 = 0
		local have = Pet.have or {}

		for _, v in pairs(have) do
			if v.Type == "Pet" and v.DeployStartTick then
				n58 += 1
			end
		end

		local t104 = {}
		local Show = Config2:FindFirstChild("Pet") and Config2.Pet:FindFirstChild("Show") and t31.GameLib.Require(Config2.Pet.Show)
		local equiped = Pet.equiped or {}

		for _, v in pairs(equiped) do
			local have2 = Pet.have and Pet.have[v]

			if have2 then
				table.insert(t104, ("%s Lv.%d"):format(tostring(Show and Show[have2.ID] and Show[have2.ID].DisplayName or have2.ID or "Pet"), tonumber(have2.Level) or 1))
			end
		end

		local v1402 = #t104 > 0 and table.concat(t104, ", ") or "None"
		local serverTimeNow = workspace.GetServerTimeNow and workspace:GetServerTimeNow() or workspace:GetAttribute("ServerTime") or os.time()
		local t105 = {}
		local hatched2 = Pet.hatched or {}

		for _, v in pairs(hatched2) do
			local have2 = Pet.have and Pet.have[v]

			if have2 and have2.HatchReadyTick then
				table.insert(t105, math.max(0, math.floor(have2.HatchReadyTick - serverTimeNow)) .. "s")
			end
		end

		local v1409 = #t105 > 0 and " (" .. table.concat(t105, ", ") .. ")" or ""

		return string.format("Pet: %s\nBags: %d/%d Pets · %d/%d Eggs | Hatch: %d/%d%s | Deploy: %d/%d", tostring(v1402), tonumber(v1387) or 0, tonumber(Pet.maxPetNum) or 25, tonumber(v1388) or 0, tonumber(Pet.maxEggNum) or 25, tonumber(n57) or 0, tonumber(Pet.maxHatchNum) or 3, tostring(v1409), tonumber(n58) or 0, tonumber(Pet.maxDeployNum) or 2)
	end
end

t31.Movement.Humanoid = function()
	return LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
end
t31.Movement.Apply = function()
	local v1410 = t31.Movement.Humanoid()

	if not v1410 then
		return
	end

	v1410.WalkSpeed = State.Opt.SpeedOn and State.Opt.WalkSpeed or LocalPlayer:GetAttribute("OriWalkSpeed") or 22
end
t31.Movement.Bind = function()
	table.insert(State.Conns, UserInputService.JumpRequest:Connect(function()
		local v1411 = t31.Movement.Humanoid()

		if State.Opt.InfJump and v1411 then
			v1411:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end))
	table.insert(State.Conns, LocalPlayer.CharacterAdded:Connect(function()
		task.wait(1)
		t31.Movement.Apply()
	end))
end

do
	t31.Session.SetLowGraphics = function(p314)
		RunService:Set3dRenderingEnabled(not p314)
	end
end

t31.Session.Rejoin = function()
	TeleportService:Teleport(game.PlaceId, LocalPlayer)
end

do
	t31.Session.HopSmallest = function()
		local ok, result = pcall(HttpService.JSONDecode, HttpService, t31.Util.HttpGet(("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)) or "")
		local v1414
		local data = ok and type(result) == "table" and type(result.data) == "table" and result.data or {}

		for _, v in ipairs(data) do
			if v.id ~= game.JobId and not (v.maxPlayers <= v.playing) and (not v1414 or v.playing < v1414.playing) then
				v1414 = v
			end
		end

		if v1414 then
			TeleportService:TeleportToPlaceInstance(game.PlaceId, v1414.id, LocalPlayer)

			return true
		end

		return false
	end
end

t31.Session.SavePosition = function()
	local HumanoidRootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

	State.SavedSpot = HumanoidRootPart and HumanoidRootPart.CFrame

	return State.SavedSpot ~= nil
end
t31.Session.ReturnPosition = function()
	local HumanoidRootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart or not State.SavedSpot then
		return false
	end

	HumanoidRootPart.CFrame = State.SavedSpot

	return true
end
t31.Boss.HopFlag = function(p315)
	local v1420 = Config.SaveFolder .. "/" .. Config.BossHopFlag

	pcall(function()
		if p315 then
			if not isfolder("NEOX HUB") then
				makefolder("NEOX HUB")
			end

			if not isfolder(Config.SaveFolder) then
				makefolder(Config.SaveFolder)
			end

			writefile(v1420, tostring(os.time()))
		elseif isfile(v1420) then
			delfile(v1420)
		end
	end)
end
t31.Boss.SinceLastHop = function()
	local ok, result = pcall(readfile, Config.SaveFolder .. "/" .. Config.BossHopFlag)

	if ok and tonumber(result) then
		return os.time() - tonumber(result)
	end

	return nil
end
t31.Boss.HopWanted = function()
	local v1423 = t31.Boss.SinceLastHop()

	return v1423 ~= nil and v1423 < Config.BossHopResume
end
t31.Boss.LoadServers = function()
	local ok, result = pcall(readfile, Config.SaveFolder .. "/" .. Config.BossHopServers)

	if not ok then
		return {}, 0
	end

	local ok2, result2 = pcall(HttpService.JSONDecode, HttpService, result)

	if not ok2 or type(result2) ~= "table" or type(result2.ids) ~= "table" then
		return {}, 0
	end

	local v1428 = tonumber(result2.at) or 0

	if Config.HopListTtl < os.time() - v1428 then
		return {}, 0
	end

	return result2.ids, v1428
end

do
	t31.Boss.SaveServers = function(p316, p317)
		pcall(function()
			if not isfolder("NEOX HUB") then
				makefolder("NEOX HUB")
			end

			if not isfolder(Config.SaveFolder) then
				makefolder(Config.SaveFolder)
			end

			writefile(Config.SaveFolder .. "/" .. Config.BossHopServers, HttpService:JSONEncode({
				at = p317,
				ids = p316
			}))
		end)
	end
end

t31.Boss.FetchServers = function()
	if os.clock() < State.HopBlockedUntil then
		return {}
	end

	local ok, result = pcall(HttpService.JSONDecode, HttpService, t31.Util.HttpGet(("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)) or "")
	local t106 = {}
	local data = ok and type(result) == "table" and type(result.data) == "table" and result.data or {}

	for _, v in ipairs(data) do
		if v.id ~= game.JobId and v.playing < v.maxPlayers then
			table.insert(t106, v.id)
		end
	end

	if #t106 > 0 then
		State.HopFails = 0
		State.HopBackoff = nil

		return t106
	end

	State.HopFails += 1
	State.HopBackoff = math.min((State.HopBackoff or Config.HopBackoffStart / 2) * 2, Config.HopBackoffMax)
	State.HopBlockedUntil = os.clock() + State.HopBackoff
	warn("[NEOX HUB] server list refused, retry in", State.HopBackoff, "s, fail", State.HopFails)

	return {}
end
t31.Boss.PickServer = function()
	local v1435, now = t31.Boss.LoadServers()

	if #v1435 == 0 then
		v1435 = t31.Boss.FetchServers()
		now = os.time()
	end

	while true do
		if #v1435 > 0 then
			local v1437 = table.remove(v1435, math.random(#v1435))

			if v1437 == game.JobId then
				continue
			end

			t31.Boss.SaveServers(v1435, now)

			return v1437
		end

		break
	end

	t31.Boss.SaveServers(v1435, now)

	return nil
end
t31.Boss.Hop = function()
	local v1438 = t31.Boss.PickServer()

	if not v1438 then
		return
	end

	State.BossHopping = os.clock()
	t31.Boss.HopFlag(true)
	TeleportService:TeleportToPlaceInstance(game.PlaceId, v1438, LocalPlayer)
end
t31.Boss.WorthStaying = function()
	if State.BossLooting and os.clock() - State.BossLooting < Config.BossLootTimeout then
		return true
	end

	if workspace:GetAttribute("CurrentWorldBoss") and not State.BossDone then
		return true
	end

	if State.BossDone then
		return os.clock() - State.BossDone < Config.BossHopAfter
	end

	local attribute = workspace:GetAttribute("NextWorldBossTick")
	local attribute2 = workspace:GetAttribute("ServerTime")

	if attribute and attribute2 then
		return attribute - attribute2 <= State.Opt.BossWaitMinutes * 60
	end

	return true
end

do
	t31.Boss.HopGiveUp = function()
		State.Opt.BossHop = false
		t31.Boss.HopFlag(false)
		table.insert(State.Halted, {
			"BossHop",
			"no server list from Roblox, try again later"
		})
	end
end

t31.Boss.HopStep = function()
	if State.BossHopping then
		if os.clock() - State.BossHopping < Config.HopStall then
			return
		end

		State.BossHopping = false
	end

	if t31.Boss.WorthStaying() then
		return
	end

	if (t31.Boss.SinceLastHop() or Config.HopGap) < Config.HopGap then
		return
	end

	if Config.HopGiveUp <= State.HopFails then
		t31.Boss.HopGiveUp()

		return
	end

	t31.Boss.Hop()
end
t31.Session.Bind = function()
	table.insert(State.Conns, TeleportService.TeleportInitFailed:Connect(function()
		if not State.BossHopping then
			return
		end

		State.BossHopping = false
		task.delay(1, t31.Util.Try, t31.Boss.HopStep)
	end))
	table.insert(State.Conns, LocalPlayer.Idled:Connect(function()
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
	end))
	table.insert(State.Conns, GuiService.ErrorMessageChanged:Connect(function(p318)
		if State.Opt.AutoRejoin and p318 ~= "" and not State.Rejoining then
			State.Rejoining = true
			task.delay(Config.RejoinDelay, t31.Session.Rejoin)
		end
	end))
end

do
	local t107 = {
		key = "AutoBattle",
		every = Config.KillAuraInterval,
		run = function()
			t31.Stage.BattleStep()
		end
	}
	local t108 = {
		key = "AutoCheckIn",
		every = Config.ClaimInterval,
		run = function()
			t31.Claim.CheckIn()
		end
	}
	local t109 = {
		key = "AutoEquip",
		every = Config.EquipInterval,
		run = function()
			t31.Gear.EquipBest()
		end
	}
	local t110 = {
		key = "AutoSell",
		every = Config.SellInterval,
		run = function()
			t31.Sell.Run(t31.Data.Get())
		end
	}
	local t111 = {
		key = "AutoRebirth",
		every = Config.RebirthInterval,
		run = function()
			t31.Level.RebirthStep()
		end
	}
	local t112 = {
		key = "AutoUpgrade",
		every = Config.UpgradeInterval,
		run = function()
			t31.Upgrade.BuySelected()
		end
	}
	local t113 = {
		key = "AutoWorldBoss",
		every = Config.BossInterval,
		run = function()
			t31.Boss.Step()
		end
	}
	local t114 = {
		key = "BossHop",
		every = Config.BossHopInterval,
		run = function()
			t31.Boss.HopStep()
		end
	}
	local t115 = {
		key = "AutoClaim",
		every = Config.ClaimInterval,
		run = function()
			t31.Claim.All()
		end
	}
	local t116 = {
		key = "AutoSeason",
		every = Config.SeasonInterval,
		run = function()
			t31.Season.Step()
		end
	}
	local t117 = {
		key = "AutoTokenShop",
		every = Config.TokenShopInterval,
		run = function()
			t31.TokenShop.BuyAll()
		end
	}
	local t118 = {
		key = "AutoEquipPet",
		every = Config.PetInterval,
		run = function()
			t31.Pet.EquipBest()
		end
	}
	local t119 = {
		key = "AutoFeedPet",
		every = Config.PetInterval,
		run = function()
			t31.Pet.FeedBest()
		end
	}
	local t120 = {
		key = "AutoDeployPet",
		every = Config.PetDeployInterval,
		run = function()
			t31.Pet.DeployStep()
		end
	}
	local t121 = {
		key = "AutoSellPet",
		every = Config.SellInterval,
		run = function()
			t31.Pet.CleanBag()
		end
	}
	local t122 = {
		key = "AutoIndex",
		every = Config.IndexInterval,
		run = function()
			t31.Util.Exclusive("Index", t31.Index.HuntAll)
		end
	}

	t31.Scheduler.Jobs = {
		{
			key = "SuperLootAura",
			every = Config.KillAuraInterval,
			run = function()
				t31.SuperLoot.Step()
			end
		},
		t107,
		t108,
		{
			key = "MaxGear",
			every = 0,
			run = function()
				t31.Gear.MaxStep()
			end
		},
		{
			key = "CollectOre",
			every = 0,
			run = function()
				local Collect = t31.Stage.Collect
				local Stage = State.Opt.Stage

				Collect(Stage or t31.Stage.Best(), State.Opt.CollectRarities)
			end
		},
		{
			key = "AutoForge",
			every = 0,
			run = function()
				t31.Forge.Step()
			end
		},
		t109,
		t110,
		{
			key = "AutoTrain",
			every = 1,
			run = function()
				t31.Level.TrainStep()
			end
		},
		t111,
		t112,
		{
			key = "AutoTower",
			every = 0,
			run = function()
				t31.Tower.FarmStep()
			end
		},
		t113,
		t114,
		t115,
		t116,
		t117,
		{
			key = "AutoBestRace",
			every = 10,
			run = function()
				t31.Race.EquipBest()
			end
		},
		{
			key = "TurboSpawn",
			every = 0,
			run = function()
				t31.Spawn.TurboStep()
			end
		},
		{
			key = "AutoChaseTargetPet",
			every = 1,
			run = function()
				t31.Pet.ChaseStep()
			end
		},
		{
			key = "AutoHatchEgg",
			every = 1,
			run = function()
				t31.Pet.HatchStep()
			end
		},
		t118,
		t119,
		t120,
		t121,
		t122
	}
end

t31.Scheduler.Run = function(p319, p320)
	if not State.Alive or State.JobRunning[p319] then
		return
	end

	local u1459
	local v1460 = task.defer(function()
		u1459 = table.pack(pcall(p320))
	end)

	State.JobRunning[p319] = v1460

	local v1461 = os.clock() + State.Opt.JobTimeout
	local v1462 = type(State.Opt[p319]) == "boolean"

	while State.Alive and (not v1462 or State.Opt[p319]) and not u1459 and os.clock() < v1461 do
		task.wait(0.05)
	end

	if not u1459 then
		t31.Util.CancelTree(v1460)
		u1459 = {
			false,
			"job timed out"
		}
	end

	State.JobRunning[p319] = nil

	if State.Alive then
		if not v1462 or State.Opt[p319] then
			local v1463 = u1459[1]
			local v1464 = u1459[2]

			State.JobStats[p319] = {
				ok = v1463,
				at = os.clock(),
				error = not v1463 and tostring(v1464) or nil
			}

			local Failures = State.Failures

			if v1463 then
				Failures[p319] = nil

				return
			end

			local v1466 = Failures[p319]

			if not v1466 then
				v1466 = {
					count = 0,
					since = os.clock()
				}
				Failures[p319] = v1466
				t31.Util.WarnJob(p319, v1464)
			end

			v1466.count += 1

			if v1466.count < Config.MaxFailures or os.clock() - v1466.since < Config.FailWindow then
				return
			end

			Failures[p319] = nil
			State.Opt[p319] = false

			local match = tostring(v1464):match("[^\n]*")

			warn("[NEOX HUB]", p319, "stopped:", match)
			table.insert(State.Halted, {
				p319,
				match
			})

			return
		end
	end
end
t31.Scheduler.Groups = {
	SuperLootAura = "combat",
	KillAura = "combat",
	AutoBattle = "combat",
	AutoWorldBoss = "combat",
	AutoTrain = "train",
	AutoClick = "train",
	AutoRebirth = "train",
	AutoHatchEgg = "pet",
	AutoEquipPet = "pet",
	AutoFeedPet = "pet",
	AutoDeployPet = "pet",
	AutoSellPet = "pet",
	BossHop = "travel"
}
t31.Scheduler.Step = function()
	if not State.Alive then
		return
	end

	local now = os.clock()

	if State.Lock and State.LockTime and now - State.LockTime > 12 then
		State.Lock = nil
		State.LockOwner = nil
		State.LockTime = 0
	end

	if State.Lock then
		return
	end

	local n59 = 0

	for _ in pairs(State.JobGroups) do
		n59 += 1
	end

	local Jobs = t31.Scheduler.Jobs
	local ScheduleCursor = State.ScheduleCursor or 0

	State.ScheduleCursor = ScheduleCursor % #Jobs + 1

	for i = 1, #Jobs do
		if math.clamp(State.Opt.ParallelJobs, 1, 8) <= n59 then
			break
		end

		local v1474 = Jobs[(ScheduleCursor + i - 1) % #Jobs + 1]
		local v1475 = t31.Scheduler.Groups[v1474.key] or "inventory"

		if not (not State.Opt[v1474.key] or State.JobRunning[v1474.key] or State.JobGroups[v1475]) then
			if not (now - (State.LastRun[v1474.key] or 0) < v1474.every) then
				State.LastRun[v1474.key] = now
				n59 += 1

				local v1476

				v1476 = task.defer(function()
					local ok, result = pcall(t31.Scheduler.Run, v1474.key, v1474.run)

					if State.JobGroups[v1475] == v1476 then
						State.JobGroups[v1475] = nil
					end

					if not ok and State.Alive then
						t31.Util.WarnJob(v1474.key, result)
					end
				end)
				State.JobGroups[v1475] = v1476
			end
		end
	end
end

do
	t31.Scheduler.Start = function()
		task.spawn(function()
			while State.Alive do
				if not State.Busy then
					State.Busy = true
					t31.Util.Try(t31.Scheduler.Step)
					State.Busy = false
				end

				task.wait(Config.TickDelay)
			end
		end)
	end
end

t31.Scheduler.Boot = function()
	for _, v in ipairs({
		t31.Movement.Bind,
		t31.Level.Bind,
		t31.SuperLoot.Bind,
		t31.Boss.Bind,
		t31.Pet.Bind,
		t31.Session.Bind
	}) do
		t31.Util.Try(v)
	end

	t31.Scheduler.Start()
end
t31.Scheduler.Stop = function()
	State.Alive = false

	for _, workerBatche in pairs(State.WorkerBatches) do
		for _, v in ipairs(workerBatche) do
			pcall(task.cancel, v)
		end
	end

	for _, v in pairs(State.JobRunning) do
		pcall(task.cancel, v)
	end

	for _, jobGroup in pairs(State.JobGroups) do
		t31.Util.CancelTree(jobGroup)
	end

	for k in pairs(State.ChildThreads) do
		t31.Util.CancelTree(k)
	end

	table.clear(State.JobGroups)
	table.clear(State.ChildThreads)
	State.Lock = nil
	State.LockOwner = nil
	State.LockTime = 0
	table.clear(State.WorkerBatches)
	table.clear(State.JobRunning)
	table.clear(State.LootQueue)
	table.clear(State.LootSeen)
	table.clear(State.LootPending)

	for _, conn in ipairs(State.Conns) do
		conn:Disconnect()
	end

	table.clear(State.Conns)

	if State.Opt.AutoTrain then
		State.Opt.AutoTrain = false
		task.spawn(t31.Util.Try, t31.Level.SetTraining, false)
	end

	if State.Opt.SpeedOn then
		State.Opt.SpeedOn = false
		t31.Movement.Apply()
	end

	if State.Opt.LowGraphics then
		t31.Session.SetLowGraphics(false)
	end

	t31.Util.Try(t31.Pet.MuteAnim, false)
	t31.Util.Try(t31.Tower.Exit)

	if LocalPlayer:GetAttribute("IntoFight") == "WorldBoss" then
		t31.Util.Try(t31.Boss.Leave)
	end

	t31.Guard.Stop()
end

do
	local function v1492()
		local v1493 = t31.Util.LoadLibrary()

		if not v1493 then
			return
		end

		t31.Compat = v1493.Compat or {
			Caps = {},
			Block = function()
			end,
			NeedCap = function()
			end
		}

		local Options = v1493.Options

		t31.Options = Options

		local Opt = State.Opt
		local t123 = {}
		local t124 = {}
		local u1498
		local u1499
		local u1500

		local function v1501(p321)
			local ok, result, result2 = pcall(p321)

			if ok then
				return result or {}, result2 or {}
			end

			warn("[NEOX HUB] menu data:", result)

			return {}, {}
		end

		local v1505 = v1501(t31.Util.RarityNames)

		local function v1506(p322, ...)
			local v1507 = table.pack(...)

			table.insert(t124, function()
				p322(table.unpack(v1507, 1, v1507.n))
			end)
		end
		local function v1508(p323, p324, p325)
			local v1509 = v1506
			local Notify = v1493.Notify
			local v1511 = v1493
			local s7 = "NEOX HUB"
			local v1513 = p323

			v1509(Notify, v1511, s7, v1513, p325 or 4, p324 or "Info")
		end
		local function v1514(p326)
			local v1515 = Options[p326]

			if v1515 and v1515.Value then
				v1515:SetValue(false)
			end
		end
		local function v1516(p327, p328)
			local v1517 = Options[p327]

			if not v1517 then
				return
			end

			v1517:SetValues(p328)

			if v1517.Value == nil then
				Opt[p327] = nil
			elseif v1517.Value ~= Opt[p327] then
				v1517:SetValue(v1517.Value)
			end
		end
		local function v1518(p329, p330)
			if t31.GameLib.Require(p330) then
				return
			end

			t31.Compat.Block(p329, "Not available on this executor")
		end
		local function v1519()
			for k, v in pairs(t31.GameLib.Missing()) do
				warn("[NEOX HUB]", k, "blocked, missing:", table.concat(v, ", "))

				if Options[k] then
					t31.Compat.Block(Options[k], "Not available after a game update")
				end
			end
		end
		local function v1522()
			for _, v in ipairs(State.Halted) do
				v1514(v[1])
				v1508(("%s stopped: %s"):format(t123[v[1]] or v[1], v[2]), "Warning")
			end

			table.clear(State.Halted)

			local v1525 = t124

			t124 = {}

			for _, v in ipairs(v1525) do
				t31.Util.Try(v)
			end
		end

		local action = 0

		local function v1529(p331)
			action += 1

			local v1530 = "Action:" .. action

			local function v1531()
				if State.Alive then
					if not State.JobRunning[v1530] then
						task.defer(t31.Scheduler.Run, v1530, p331)

						return
					end
				end
			end

			return v1531
		end
		local function v1532(p332, p333, p334)
			local function v1533()
				if State.Lock then
					return v1508("Busy: " .. State.Lock, "Warning")
				end

				v1508(p332 .. "...")

				local v1534, v1535 = t31.Util.Exclusive(p332, p333)

				if not v1534 then
					return v1508("An inventory task is still running; retry when it finishes", "Warning")
				end

				if p334 then
					v1508(p334(v1535), (v1535 == false or v1535 == nil or v1535 == 0) and "Warning" or "Success")
				end
			end

			return v1529(v1533)
		end
		local function v1536(p335, p336, p337, p338, p339)
			t123[p336] = v369.NX.title(p337)

			return p335:AddToggle(p336, {
				Text = p337,
				Description = p338,
				Default = Opt[p336],
				Callback = function(p340)
					Opt[p336] = p340

					if p339 then
						p339(p340)
					end
				end
			})
		end

		local v1537 = v1536

		local function v1538(p341, p342, p343, p344, p345)
			return v1536(p341, p342, p343, p344, p345):AddKeyPicker(p342 .. "Key", {
				Default = "None",
				Mode = "Toggle"
			})
		end
		local function v1539(p346, p347, p348)
			return p346:AddCheckbox(p347, {
				Text = p348,
				Default = Opt[p347],
				Callback = function(p349)
					Opt[p347] = p349
				end
			})
		end
		local function v1540(p350, p351, p352)
			local _

			return p350:AddCheckbox(p351 .. "Off", {
				Text = p352,
				Default = false,
				Callback = function(p353)
					Opt[p351] = not p353
				end
			})
		end
		local function v1544(p354, p355, p356, p357, p358)
			Opt[p355] = t31.Util.AllSet(p358)

			return p354:AddDropdown(p355, {
				Text = p356,
				Description = p357,
				Values = p358,
				Multi = true,
				Default = p358,
				Searchable = #p358 > 8,
				Callback = function(p359)
					Opt[p355] = next(p359) and p359 or t31.Util.AllSet(p358)
				end
			})
		end
		local function v1545(p360, p361, p362, p363, p364, p365)
			local v1546 = v1501(p364)

			Opt[p361] = nil

			local _

			return p360:AddDropdown(p361, {
				Text = p362,
				Description = p363,
				Values = v1546,
				Default = 1,
				Searchable = #v1546 > 8,
				NoSave = p365,
				Callback = function(p366)
					Opt[p361] = p366
				end
			})
		end
		local function v1549(p367, p368, p369, p370, p371)
			local _

			return p367:AddInput(p368, {
				Text = p369,
				Description = p370,
				Default = tostring(Opt[p368]),
				Numeric = true,
				Finished = true,
				Callback = function(p372)
					Opt[p368] = math.max(p371 or 0, math.floor(tonumber(p372) or Opt[p368]))
				end
			})
		end
		local function v1553(p373, p374)
			task.defer(function()
				local v1554 = Options[p373]

				if not v1554 or not v1554.SetImages then
					return
				end

				local ok, result, result2 = pcall(t31.Look.Maps, v1554.Values, p374)

				if not ok then
					return warn("[NEOX HUB] item images:", result)
				end

				v1506(function()
					if Options[p373] then
						Options[p373]:SetImages(result, result2)
					end
				end)
			end)
		end
		local function v1558(p375)
			return State.OreLabels and State.OreLabels[p375]
		end
		local function v1559(p376, p377)
			return {
				Text = "Refresh",
				Func = function()
					task.defer(function()
						local v1560 = v1506
						local v1561 = v1516
						local v1562 = p376
						local v1563 = v1501(p377)

						v1560(v1561, v1562, v1563)

						if State.Decorators and State.Decorators[p376] then
							v1506(v1553, p376, State.Decorators[p376])
						end
					end)
				end
			}
		end
		local function v1564(p378)
			local Status = p378:AddLeftGroupbox("Status")

			u1498 = Status:AddParagraph({
				Title = "Player Stats",
				Content = "Loading..."
			})
			u1499 = Status:AddParagraph({
				Title = "Loadout",
				Content = "-"
			})
			u1500 = Status:AddParagraph({
				Title = "Current Task",
				Content = "Idle"
			})
			p378:AddLeftGroupbox("Kaitun"):AddToggle("Kaitun", {
				Text = "Kaitun (All-in-one)",
				NoSave = true,
				Callback = function(p379)
					for _, kaitunToggle in ipairs(Config.KaitunToggles) do
						if Options[kaitunToggle] then
							Options[kaitunToggle]:SetValue(p379)
						end
					end
				end
			})

			local Rewards = p378:AddLeftGroupbox("Rewards")

			v1537(Rewards, "AutoClaim", "Auto Claim", nil)
			Rewards:AddButton({
				Text = "Claim Now",
				Style = "Success",
				Func = v1529(t31.Claim.All)
			})
			v1537(Rewards, "AutoCheckIn", "Auto 30-Day Check-In", nil)
			Rewards:AddButton({
				Text = "Claim Check-In Now",
				Func = v1532("Check-In", t31.Claim.CheckIn, function(p380)
					return ("Claimed %d check-in rewards"):format(p380 or 0)
				end)
			})
			Rewards:AddButton({
				Text = "Redeem All Codes",
				Style = "Primary",
				Func = v1529(function()
					v1508(t31.Claim.AllCodes(), "Success", 6)
				end)
			})
		end
		local function v1569(p381)
			local v1570 = p381:AddRightGroupbox("Dual Form")

			for _, gearType in ipairs(Config.GearTypes) do
				v1570:AddButton({
					Text = "Switch " .. gearType .. " Form",
					Func = v1529(function()
						local v1573 = t31.Gear.SwitchForm(gearType)
						local v1574 = v1508
						local v1575 = v1573 and "Form switched" or "Equip dual-form gear in this slot first"

						v1574(v1575, v1573 and "Success" or "Info")
					end)
				})
			end

			local v1576 = p381:AddLeftGroupbox("Max Gear")

			v1537(v1576, "MaxGear", "Max Gear", "Best gear and runes, enhanced to your target. Finds anything missing by itself", function()
				State.GearForged = false
			end)
			v1540(v1576, "GearForge", "Forge gear automatically")
			v1540(v1576, "GearEnchant", "Equip runes automatically")
			v1540(v1576, "GearEnhance", "Enhance automatically")
			v1576:AddSlider("EnhanceTarget", {
				Text = "Enhance Target",
				Min = 5,
				Max = 20,
				Default = Opt.EnhanceTarget,
				Rounding = 0,
				Prefix = "+",
				Callback = function(p382)
					Opt.EnhanceTarget = p382
				end
			})

			local v1577 = t31.Gear.RuneOrder()

			Opt.EnchantPriority = table.clone(v1577)
			v1576:AddDropdown("EnchantPriority", {
				Text = "Runes To Use",
				Values = v1577,
				Multi = true,
				Default = v1577,
				Searchable = #v1577 > 8,
				Callback = function(p383)
					local enchantPriority = {}

					for _, v in ipairs(v1577) do
						if p383[v] then
							enchantPriority[#enchantPriority + 1] = v
						end
					end

					if #enchantPriority == 0 then
						v1508("No rune selected, using all runes", "Warning")
					end

					Opt.EnchantPriority = enchantPriority
				end
			})

			local Equip = p381:AddRightGroupbox("Equip")

			v1537(Equip, "AutoEquip", "Auto Equip", nil)
			Equip:AddButton({
				Text = "Equip Now",
				Func = function()
					task.defer(function()
						local v1582 = t31.Gear.EquipBest()

						v1508(v1582 > 0 and ("Equipped %d better item(s)"):format(v1582) or "Already wearing your best gear")
					end)
				end
			})
			Equip:AddDivider()
			Equip:AddDropdown("EnhanceSlot", {
				Text = "Enhance Slot",
				Values = Config.GearTypes,
				Callback = function(p384)
					Opt.EnhanceSlot = p384
				end
			})

			local Enhance = v1532("Enhance", function()
				return t31.Gear.EnhanceSlot(Opt.EnhanceSlot, Opt.EnhanceTarget)
			end, function(p385)
				return p385 and ("%s is +%d"):format(tostring(Opt.EnhanceSlot), p385) or "Nothing equipped there"
			end)

			Equip:AddButton({
				Text = "Enhance To Target",
				Style = "Primary",
				Func = function()
					if not Opt.EnhanceSlot then
						return v1508("Pick a slot to enhance first", "Warning")
					end

					Enhance()
				end
			})
		end
		local function v1584(p386)
			local Stage = p386:AddLeftGroupbox("Stage")

			v1545(Stage, "Stage", "Stage", nil, t31.Stage.List)
			v1537(Stage, "AutoBattle", "Auto Battle", nil)
			v1537(Stage, "CollectOre", "Auto Collect Ore", nil)
			v1544(Stage, "CollectRarities", "Ore Rarity Filter", nil, v1505)

			local Combat = p386:AddLeftGroupbox("Combat", nil, "OP")

			v1518(v1537(Combat, "KillAura", "Kill Aura", nil, function(p387)
				if p387 then
					t31.Combat.Start()
				end
			end), ReplicatedStorage.Utils.CommunicationUtils)
			Combat:AddDropdown("AuraTarget", {
				Text = "Target Filter",
				Values = {
					"All",
					"Normal",
					"Super",
					"Boss"
				},
				Default = 1,
				Callback = function(p388)
					Opt.AuraTarget = p388 or "All"
				end
			})
			v1549(Combat, "AuraBatch", "Targets Per Sweep", nil, 1)
			Combat:AddSlider("AuraBurst", {
				Text = "Attack Burst (Hits/Tick)",
				Min = 1,
				Max = 50,
				Default = Opt.AuraBurst,
				Rounding = 0,
				Callback = function(p389)
					Opt.AuraBurst = tonumber(p389) or 10
				end
			})
			Combat:AddSlider("AuraInterval", {
				Text = "Attack Interval",
				Min = 0.05,
				Max = 1,
				Default = Opt.AuraInterval,
				Rounding = 2,
				Suffix = " s",
				Callback = function(p390)
					local v1587 = tonumber(p390)

					Opt.AuraInterval = math.clamp(v1587 or 0.12, 0.05, 1)
				end
			})
			v1540(Combat, "AuraCritical", "Critical Hits")
			v1540(Combat, "AutoCollectDrops", "Auto Collect Drops")
			v1540(Combat, "AuraSuper", "Include Ore Bosses")
			v1537(Combat, "SuperLootAura", "Kill Ore Boss", nil, function(p391)
				if p391 then
					t31.SuperLoot.KillExisting()
				else
					for _, v in ipairs(State.LootQueue) do
						State.LootSeen[v] = nil
					end

					table.clear(State.LootQueue)
				end
			end)
			Combat:AddButton({
				Text = "Exit Fight Now",
				Style = "Warning",
				Func = v1529(t31.Stage.ExitFight)
			})

			local v1590 = p386:AddRightGroupbox("World Boss")

			v1537(v1590, "AutoWorldBoss", "Auto World Boss", nil, function(p392)
				if not (p392 or LocalPlayer:GetAttribute("IntoFight") ~= "WorldBoss") then
					task.spawn(t31.Util.Try, t31.Boss.Leave)
				end
			end)
			v1540(v1590, "BossCards", "Auto Take Reward Card")
			v1537(v1590, "BossHop", "Boss Server Hop", nil, function(p393)
				t31.Boss.HopFlag(p393)

				if p393 and Options.AutoWorldBoss and not Options.AutoWorldBoss.Value then
					Options.AutoWorldBoss:SetValue(true)
				end
			end)
			v1590:AddSlider("BossWaitMinutes", {
				Text = "Wait If Boss Within",
				Min = 0.5,
				Max = 10,
				Default = Opt.BossWaitMinutes,
				Rounding = 1,
				Suffix = " min",
				Callback = function(p394)
					Opt.BossWaitMinutes = tonumber(p394) or Opt.BossWaitMinutes
				end
			})

			local Index = p386:AddRightGroupbox("Index")

			v1544(Index, "IndexTypes", "Index Types", nil, Config.GearTypes)
			v1545(Index, "MissingItem", "Missing Item", nil, function()
				return {}
			end, true)
			task.defer(function()
				local ok, result = pcall(t31.Index.Choices)

				if ok then
					v1506(v1516, "MissingItem", result)
				else
					warn("[NEOX HUB] index list:", result)
				end
			end)
			Index:AddButton({
				Text = "Get Selected",
				Style = "Primary",
				Func = v1532("Index", function()
					local v1594 = State.MissingLabels[Opt.MissingItem]

					return v1594 and t31.Index.Hunt(v1594)
				end, function(p395)
					local v1595 = v1506
					local v1596 = v1516
					local v1597 = v1501(t31.Index.Choices)

					v1595(v1596, "MissingItem", v1597)

					return p395 and "Got it!" or "Not found this time, press again"
				end)
			}):AddButton(v1559("MissingItem", t31.Index.Choices))
			v1537(Index, "AutoIndex", "Auto Complete Index", nil, nil, true)
			Index:AddButton({
				Text = "Collect All Ores",
				Func = v1532("Ores", t31.Index.CollectOres, function()
					local v1598, v1599 = t31.Index.Progress()

					return ("Index %d, level %d"):format(v1598, v1599)
				end)
			}):AddButton({
				Text = "Claim Rewards",
				Style = "Success",
				Func = v1529(t31.Index.ClaimAll)
			})
		end
		local function v1600(p396)
			local Forge = p396:AddLeftGroupbox("Forge")
			local t125 = {}

			for _, forgeTarget in ipairs(Config.ForgeTargets) do
				t125[#t125 + 1] = forgeTarget.name
			end

			Forge:AddDropdown("ForgeTarget", {
				Text = "Target Gear",
				Values = t125,
				Default = 1,
				Callback = function(p397)
					Opt.ForgeTarget = p397
				end
			})
			v1545(Forge, "ForgeOre", "Ore To Use", nil, t31.Ore.ForgeChoices, nil)
			v1553("ForgeOre", v1558)
			v1537(Forge, "AutoForge", "Auto Forge", nil)
			Forge:AddButton({
				Text = "Forge Now",
				Style = "Primary",
				Func = v1529(t31.Forge.Step)
			})
			Forge:AddSlider("ForgePerTick", {
				Text = "Forges Per Round",
				Min = 1,
				Max = 50,
				Default = Opt.ForgePerTick,
				Rounding = 0,
				Callback = function(p398)
					Opt.ForgePerTick = p398
				end
			})
			v1539(Forge, "ForgeSellJunk", "Sell worse gear right away")

			local v1605 = p396:AddRightGroupbox("Ore Usage")

			v1536(v1605, "BestOreFirst", "Spend High Tier Ore First", nil)
			v1544(v1605, "ForgeRarities", "Forge Ore Rarity", nil, v1505)
			v1549(v1605, "KeepPerOre", "Keep Per Ore", nil)
		end
		local function v1606(p399)
			local v1607 = p399:AddLeftGroupbox("Auto Sell")

			v1537(v1607, "AutoSell", "Auto Sell", nil)
			v1607:AddButton({
				Text = "Sell All Now",
				Style = "Primary",
				Func = v1529(function()
					t31.Sell.Run(t31.Data.Get())
					v1508("Sold", "Coin")
				end)
			})

			local Filters = p399:AddRightGroupbox("Filters")

			v1544(Filters, "SellTypes", "Sell Item Types", nil, Config.GearTypes)
			v1544(Filters, "SellRarities", "Sell Rarity Filter", nil, v1505)
			v1549(Filters, "KeepPerItem", "Keep Per Item", nil)
		end
		local function v1609(p400)
			local Training = p400:AddLeftGroupbox("Training")

			v1537(Training, "AutoTrain", "Auto Train", nil, function(p401)
				task.spawn(t31.Util.Try, t31.Level.SetTraining, p401)
			end)
			v1518(v1537(Training, "AutoClick", "Auto Click", nil, function(p402)
				if p402 then
					t31.Level.StartClicking()
				end
			end), ReplicatedStorage.CTRL.TrainCTRL)
			v1537(Training, "AutoRebirth", "Auto Rebirth", nil)
			Training:AddButton({
				Text = "Rebirth Now",
				Func = v1529(t31.Level.Rebirth)
			})

			local Upgrades = p400:AddRightGroupbox("Upgrades")
			local v1612 = v1544
			local v1613 = v1501(t31.Upgrade.Names)

			v1612(Upgrades, "Upgrades", "Upgrades To Buy", nil, v1613)
			v1537(Upgrades, "AutoUpgrade", "Auto Buy Upgrades", nil)
			Upgrades:AddButton({
				Text = "Buy Upgrade Now",
				Func = v1529(t31.Upgrade.BuySelected)
			})
		end
		local function v1614(p403)
			local Tower = p403:AddLeftGroupbox("Tower")

			v1537(Tower, "AutoTower", "Auto Farm Tower", nil, function(p404)
				task.defer(function()
					if not p404 then
						return t31.Util.Try(t31.Tower.Exit)
					end

					if not t31.Tower.Enter() then
						v1508("No tower ticket", "Warning")
					end
				end)
			end)
			Tower:AddButton({
				Text = "Exit Tower Now",
				Style = "Warning",
				Func = function()
					Options.AutoTower:SetValue(false)
					task.spawn(t31.Util.Try, t31.Tower.Exit)
				end
			})

			local Season = p403:AddRightGroupbox("Season")
			local v1617, v1618 = v1501(t31.Season.Goods)

			v1537(Season, "AutoSeason", "Auto Season", nil)
			Season:AddButton({
				Text = "Season Now",
				Func = v1529(t31.Season.Step)
			})
			v1540(Season, "SeasonSpin", "Auto Spin Tickets")
			v1549(Season, "SeasonSpinBatch", "Spins Per Cycle", nil, 1)
			Season:AddDropdown("SeasonGoods", {
				Text = "Shop Items To Buy",
				Values = v1617,
				Multi = true,
				Searchable = #v1617 > 8,
				Callback = function(p405)
					local seasonGoods = {}

					for k, v in pairs(p405) do
						if v and v1618[k] then
							seasonGoods[v1618[k]] = true
						end
					end

					Opt.SeasonGoods = seasonGoods
				end
			})
		end
		local function v1622(p406)
			local v1623 = p406:AddLeftGroupbox("Ore & Loot Spawner", nil, "OP")

			v1537(v1623, "TurboSpawn", "Continuous Insane Turbo Spawner", nil)
			v1545(v1623, "SpawnItem", "Ore / Item / Pet", nil, t31.Spawn.Choices, true)
			v1553("SpawnItem", function(p407)
				local v1624 = State.SpawnLabels[p407]

				return v1624 and v1624.id
			end)
			v1549(v1623, "SpawnAmount", "Amount", nil, 1)
			v1623:AddButton({
				Text = "Spawn Selected Item (Turbo)",
				Style = "Primary",
				Func = v1529(function()
					local v1625 = State.SpawnLabels[Opt.SpawnItem]

					if not v1625 then
						return v1508("Pick an item first", "Warning")
					end

					local v1626, v1627, v1628 = t31.Spawn.Give(v1625.id, v1625.kind, Opt.SpawnAmount)
					local v1629 = v1508
					local ok = not v1626
					local v1631

					if not ok then
						v1631 = ("Obtained %s"):format(t31.Util.Abbreviate(v1627))
						ok = not v1631
					end

					if ok then
						v1631 = v1628 or "Done"
					end

					v1629(v1631, v1626 and "Success" or "Warning")
				end)
			}):AddButton(v1559("SpawnItem", t31.Spawn.Choices))
			v1623:AddButton({
				Text = "INSANE Farm Tier 40-48 God Ores",
				Style = "Success",
				Func = v1532("Max Ores", function()
					return t31.Stage.FarmMaxOres(50)
				end, function(p408)
					return ("Acquired %d god tier ores directly!"):format(p408 or 0)
				end)
			})
			v1623:AddButton({
				Text = "INSANE Farm Pet Eggs & Fruits (Burst)",
				Style = "Success",
				Func = v1532("Eggs & Fruits", function()
					local v1632, v1633 = t31.Stage.FarmEggsAndFood(50)

					return {
						eggs = v1632,
						foods = v1633
					}
				end, function(p409)
					if type(p409) == "table" then
						return ("+%d eggs · +%d fruits"):format(p409.eggs or 0, p409.foods or 0)
					end

					return "No drops"
				end)
			})
			v1623:AddButton({
				Text = "INSANE Farm Enhance Stones",
				Style = "Primary",
				Func = v1532("Stones", function()
					local v1634 = t31.Data.Count(t31.Data.Get(), "EnhantStone_1")

					t31.Stage.FarmStones(t31.Stage.Best())
					task.wait(0.3)

					return t31.Data.Count(t31.Data.Get(true), "EnhantStone_1") - v1634
				end, function(p410)
					return ("+%d enhance stones"):format(p410 or 0)
				end)
			})
			v1623:AddButton({
				Text = "INSANE Stream All Drops (Burst)",
				Style = "Success",
				Func = v1532("Stream Drops", function()
					local v1635, v1636 = t31.Stage.FarmEggsAndFood(50)

					return {
						eggs = v1635,
						foods = v1636,
						ores = t31.Stage.FarmMaxOres(50)
					}
				end, function(p411)
					return ("+%d god ores · +%d eggs · +%d fruits"):format(p411.ores or 0, p411.eggs or 0, p411.foods or 0)
				end)
			})

			local v1637 = p406:AddRightGroupbox("Season Coins & Tower", nil, "OP")

			v1549(v1637, "CoinTarget", "Coins Target", nil, 100)
			v1637:AddButton({
				Text = "Farm 50,000 Season Coins",
				Style = "Primary",
				Func = v1532("Tower Coins", function()
					return t31.Tower.FarmCoins(Opt.CoinTarget or 50000)
				end, function(p412)
					return ("+%s season coins"):format(t31.Util.Abbreviate(p412 or 0))
				end)
			})
			v1637:AddButton({
				Text = "Farm Rare Enhance Stones (Tier 2)",
				Func = v1532("Tower Stones", function()
					local v1638 = t31.Data.Count(t31.Data.Get(), "EnhantStone_2")

					t31.Tower.FarmStep()
					task.wait(0.3)

					return t31.Data.Count(t31.Data.Get(true), "EnhantStone_2") - v1638
				end, function(p413)
					return ("+%d rare stones"):format(p413 or 0)
				end)
			})

			local Potions = p406:AddRightGroupbox("Potions", nil, "OP")

			v1549(Potions, "PotionAmount", "Potion Amount", nil, 1)
			Potions:AddButton({
				Text = "Extend All Buff Times",
				Style = "Primary",
				Func = v1532("Potion Time", function()
					return t31.Potion.Extend(Opt.PotionAmount)
				end, function(p414)
					return ("Extended %d potion buffs"):format(p414 or 0)
				end)
			})

			local v1640 = p406:AddLeftGroupbox("Target Gear", nil, "OP")

			local function v1641(p415)
				if not p415 then
					return
				end

				task.defer(function()
					local ok, result = pcall(t31.Spawn.GearChoices, p415)

					if ok then
						v1506(v1516, "SpawnGear", result)
						v1506(v1553, "SpawnGear", function(p416)
							local GearLabels = State.GearLabels and State.GearLabels[p416]

							return GearLabels and GearLabels.id
						end)
					else
						warn("[NEOX HUB] gear list:", result)
					end
				end)
			end

			Opt.GearSlot = nil
			v1640:AddDropdown("GearSlot", {
				Text = "Type",
				Values = Config.GearTypes,
				Default = 1,
				NoSave = true,
				Callback = function(p417)
					Opt.GearSlot = p417
					v1641(p417)
				end
			})
			Opt.SpawnGear = nil
			v1640:AddDropdown("SpawnGear", {
				Text = "Gear",
				Values = {},
				Default = 1,
				Searchable = true,
				NoSave = true,
				Callback = function(p418)
					Opt.SpawnGear = p418
				end
			})
			v1549(v1640, "GearCopies", "Copies", nil, 1)
			v1640:AddButton({
				Text = "Forge Target Gear",
				Style = "Primary",
				Func = v1532("Index", function()
					local v1645 = State.GearLabels[Opt.SpawnGear]

					return v1645 and t31.Index.Hunt(v1645, math.max(1, math.floor(Opt.GearCopies)))
				end, function(p419)
					return p419 and "Target forged!" or "Not all copies this time, press again"
				end)
			})
			v1640:AddButton({
				Text = "Forge Set",
				Func = v1532("Index", t31.Spawn.BestSet, function(p420)
					return ("Forged and equipped %d/3 pieces"):format(p420 or 0)
				end)
			})
			v1640:AddButton({
				Text = "1-Click Forge & Max Full God Set",
				Style = "Success",
				Func = v1532("God Set", t31.Spawn.FullGodSet, function(p421)
					return ("Forged, equipped, enhanced +20, and enchanted %d god pieces!"):format(p421 or 0)
				end)
			})
			v1640:AddButton({
				Text = "Buy Exclusive Gear",
				Func = v1532("Tower", t31.Season.BuyExclusive, function(p422)
					return (p422 or 0) > 0 and ("Bought %d exclusive pieces"):format(p422) or "Already bought this refresh"
				end)
			})

			local v1646 = p406:AddRightGroupbox("Token Shop", nil, "OP")

			v1537(v1646, "AutoTokenShop", "Auto Mystery Shop", nil)
			v1540(v1646, "TokenReveal", "Auto Reveal Cards")
			v1540(v1646, "TokenSkipOwned", "Skip Owned Goods")

			local v1647, v1648 = v1501(t31.TokenShop.Choices)

			v1646:AddDropdown("TokenTargets", {
				Text = "Buy These Goods (Empty = All)",
				Values = v1647,
				Multi = true,
				Default = {},
				Searchable = true,
				Callback = function(p423)
					local tokenTargets = {}

					for k, v in pairs(p423) do
						if v and v1648[k] then
							tokenTargets[v1648[k]] = true
						end
					end

					Opt.TokenTargets = tokenTargets
				end
			})
			v1646:AddButton({
				Text = "Buy All Now",
				Func = v1532("Token Shop", t31.TokenShop.BuyAll, function(p424)
					return (p424 or 0) > 0 and ("Bought %d items"):format(p424) or "No purchase: check tokens, ownership and selected goods"
				end)
			})
		end
		local function v1652(p425)
			local v1653 = p425:AddLeftGroupbox("Egg Hatchery & Farm", nil, "OP")

			v1537(v1653, "AutoHatchEgg", "Auto Hatch When Ready", nil)
			v1540(v1653, "HatchBestFirst", "Hatch Rare Eggs First")
			v1653:AddCheckbox("SkipEggAnimOff", {
				Text = "Skip Egg Cutscene",
				Default = false,
				Callback = function(p426)
					Opt.SkipEggAnim = not p426
					t31.Util.Try(t31.Pet.MuteAnim, not p426)
				end
			})
			v1653:AddButton({
				Text = "Open Ready Eggs Now",
				Style = "Primary",
				Func = v1529(function()
					local v1654 = t31.Pet.HatchStep()

					v1508(v1654 > 0 and ("Opened %d ready eggs!"):format(v1654) or "No eggs ready yet (timer still counting down)", v1654 > 0 and "Success" or "Info")
				end)
			})
			v1653:AddButton({
				Text = "Farm & Fill Crown Eggs (Egg2)",
				Style = "Success",
				Func = v1532("Egg2 Farm", function()
					t31.Pet.TrimEggs("Egg2")
					t31.Stage.FarmTurbo("Egg2", "Egg", 15)

					local _, v1657 = t31.Pet.HatchStep()

					return v1657
				end, function(p427)
					return ("Incubated %d new eggs!"):format(p427 or 0)
				end)
			})
			v1653:AddButton({
				Text = "Refill 20 Eggs & Fruits Burst",
				Style = "Primary",
				Func = v1532("Pet Farm", function()
					local v1658, v1659 = t31.Stage.FarmEggsAndFood(20)

					return {
						eggs = v1658,
						foods = v1659
					}
				end, function(p428)
					if type(p428) == "table" then
						return ("+%d eggs · +%d fruits"):format(p428.eggs or 0, p428.foods or 0)
					end

					return "No drops"
				end)
			})

			local v1660 = p425:AddLeftGroupbox("Pet Bag Cleanup")

			v1537(v1660, "AutoSellPet", "Auto Clean Pet & Egg Bag", nil)
			Opt.DeletePetRarities = {}
			v1660:AddDropdown("DeletePetRarities", {
				Text = "Delete Pet Rarities",
				Values = v1505,
				Multi = true,
				Callback = function(p429)
					Opt.DeletePetRarities = p429
				end
			})
			v1549(v1660, "KeepBestPets", "Keep Top Pets", nil, 1)
			v1539(v1660, "AutoDeleteEggs", "Trim Excess Unhatched Eggs")
			v1549(v1660, "KeepPerEgg", "Keep Per Egg Type", nil, 1)
			v1660:AddButton({
				Text = "Clean Pet & Egg Bag Now",
				Func = v1529(function()
					local v1661, v1662 = t31.Pet.CleanBag()
					local v1663 = v1508
					local s8 = "Removed %d pets · %d eggs"
					local format = ("Removed %d pets · %d eggs").format
					local v1666 = v1661

					v1663(format(s8, v1666 or 0, v1662 or 0), "Info")
				end)
			})

			local v1667 = p425:AddRightGroupbox("Pet Loadout & Feeding", nil, "OP")

			v1537(v1667, "AutoEquipPet", "Auto Equip Pets", nil)
			v1667:AddButton({
				Text = "Equip Best Pets Now",
				Style = "Primary",
				Func = v1529(function()
					local v1668 = t31.Pet.EquipBest()

					v1508(v1668 > 0 and ("Equipped %d pet(s)"):format(v1668) or "Already equipping top pet(s)", "Info")
				end)
			})
			v1667:AddDivider()
			v1537(v1667, "AutoFeedPet", "Auto Feed Fruits", nil)
			v1667:AddButton({
				Text = "Feed Pet Once",
				Func = v1529(function()
					local v1669 = t31.Pet.FeedBest()

					v1508(v1669 > 0 and "Fed highest-priority pet!" or "No pet needs EXP or no fruit owned", v1669 > 0 and "Success" or "Info")
				end)
			})
			v1667:AddButton({
				Text = "Feed All Pets to Max Level Now",
				Style = "Success",
				Func = v1529(function()
					local v1670 = t31.Pet.FeedAllMax()

					v1508(v1670 > 0 and ("Fed pets %d times to max level!"):format(v1670) or "Pets already max level or out of fruits", v1670 > 0 and "Success" or "Info")
				end)
			})

			local v1671 = p425:AddRightGroupbox("Pet Expedition")

			v1537(v1671, "AutoDeployPet", "Auto Deploy & Claim Rewards", nil)
			v1671:AddButton({
				Text = "Deploy & Claim Now",
				Style = "Success",
				Func = v1529(function()
					t31.Util.Remote("Pet", "ClaimAllDeployRewardRE"):FireServer()
					v1508(("Claimed rewards · Deployed %d pet(s)"):format(t31.Pet.DeployStep() or 0), "Success")
				end)
			})

			local v1672 = p425:AddRightGroupbox("Target Pet Hunt & Auto-Hatch", nil, "OP")

			v1545(v1672, "TargetPet", "Target Pet", nil, t31.Pet.Choices, true)
			v1553("TargetPet", function(p430)
				return State.PetTargetLabels and State.PetTargetLabels[p430]
			end)
			v1549(v1672, "TargetPetCopies", "Target Copies", nil, 1)
			v1537(v1672, "AutoChaseTargetPet", "Auto Chase Target Pet", nil)
			v1540(v1672, "AutoLockTargetPet", "Auto Lock Target Pet")
			v1672:AddButton({
				Text = "Farm & Incubate Target Egg Now",
				Style = "Primary",
				Func = v1532("Pet Hunt", function()
					local PetTargetLabels = State.PetTargetLabels and State.PetTargetLabels[Opt.TargetPet]

					if not PetTargetLabels then
						return nil
					end

					local v1674, v1675 = t31.Pet.FarmAndHatchTarget(PetTargetLabels, Opt.TargetPetCopies or 1)

					return v1675 or v1674 > 0 and ("Acquired %d!"):format(v1674) or "Incubating"
				end, function(p431)
					return tostring(p431 or "Done")
				end)
			}):AddButton(v1559("TargetPet", t31.Pet.Choices))
			v1672:AddButton({
				Text = "Lock All High-Tier Pets",
				Style = "Success",
				Func = v1529(function()
					local v1676 = t31.Pet.LockAllGodPets()

					v1508(("Locked %d high-tier pets"):format(v1676 or 0), "Success")
				end)
			})
		end
		local function v1677(p432)
			local Race = p432:AddLeftGroupbox("Race")
			local v1679, v1680 = v1501(t31.Race.Choices)

			Race:AddDropdown("RaceTargets", {
				Text = "Target Races",
				Values = v1679,
				Multi = true,
				Default = {},
				Searchable = #v1679 > 8,
				Callback = function(p433)
					local raceTargets = {}

					for k, v in pairs(p433) do
						if v and v1680[k] then
							raceTargets[v1680[k]] = true
						end
					end

					Opt.RaceTargets = raceTargets
				end
			})
			v1553("RaceTargets", function(p434)
				return v1680[p434]
			end)

			local v1684, v1685 = v1501(t31.Race.RarityChoices)

			Race:AddDropdown("RaceMinRarity", {
				Text = "Or Any Race Of",
				Values = v1684,
				Default = 1,
				Callback = function(p435)
					Opt.RaceMinLevel = v1685[p435]
				end
			})

			local t126 = {
				Any = 0,
				["2 Stars+"] = 2,
				["3 Stars"] = 3
			}

			Race:AddDropdown("RaceStar", {
				Text = "Target Stars",
				Values = {
					"Any",
					"2 Stars+",
					"3 Stars"
				},
				Default = 1,
				Callback = function(p436)
					Opt.RaceStar = t126[p436] or 0
				end
			})
			Race:AddDropdown("RaceSlot", {
				Text = "Roll Slot",
				Values = Config.RaceSlots,
				Default = 1,
				Callback = function(p437)
					Opt.RaceSlot = p437 or "Equipped"
				end
			})
			v1537(Race, "AutoRace", "Auto Roll Race", nil, function(p438)
				if not p438 or State.Rolling then
					return
				end

				if not (next(Opt.RaceTargets) or Opt.RaceMinLevel) then
					v1508("Pick a target race first", "Warning")

					return v1506(v1514, "AutoRace")
				end

				State.Rolling = true
				task.defer(function()
					if not Opt.RaceAnim then
						t31.Util.Try(t31.Race.MuteAnim, true)
					end

					local ok, result, result2 = pcall(t31.Race.RollUntil)

					t31.Util.Try(t31.Race.MuteAnim, false)
					State.Rolling = false

					local RaceRolls = State.RaceRolls or 0

					if not ok then
						warn("[NEOX HUB] race roll:", result)
					elseif result == "got" then
						v1508(("Got %s after %d rolls!"):format(tostring(result2), RaceRolls), "Success", 8)
					elseif result == "empty" then
						v1508("Out of race rolls. Enable Buy Rolls When Empty or collect season rewards", "Warning")
					elseif result == "blocked" then
						v1508("Can't roll: " .. tostring(result2), "Warning")
					end

					v1506(v1514, "AutoRace")
				end)
			end)
			v1540(Race, "RaceBuyRolls", "Buy Rolls When Empty")
			v1539(Race, "RaceLock", "Lock Slot When Found")
			v1539(Race, "RaceProtect", "Never Replace Mythic+")
			v1539(Race, "RaceAnim", "Show Roll Animation")
			v1537(Race, "AutoBestRace", "Auto Equip Rare Race", nil)
			Race:AddButton({
				Text = "Switch Now",
				Func = v1529(function()
					local v1691 = v1508
					local v1692 = t31.Race.EquipBest() and "Switched race slot"

					v1691(v1692 or "Already on your rarest race")
				end)
			})

			local Movement = p432:AddRightGroupbox("Movement")

			v1538(Movement, "SpeedOn", "Speed", nil, t31.Movement.Apply)
			Movement:AddSlider("WalkSpeed", {
				Text = "Walk Speed",
				Min = 16,
				Max = 250,
				Default = Opt.WalkSpeed,
				Rounding = 0,
				Callback = function(p439)
					Opt.WalkSpeed = p439
					t31.Movement.Apply()
				end
			})
			v1538(Movement, "InfJump", "Infinite Jump")

			local Survival = p432:AddRightGroupbox("Survival")

			v1518(v1537(Survival, "GodMode", "Invincible", nil, function(p440)
				if p440 then
					if not t31.Guard.HookDamage() then
						v1508("Invincible is not available on this executor", "Warning")
						task.defer(v1514, "GodMode")
					end
				elseif State.RestoreDamage then
					State.RestoreDamage()
				end
			end), ReplicatedStorage.CTRL.HPCTRL)
			t31.Compat.NeedCap(v1537(Survival, "KeepOre", "Keep Ore On Death", nil, function(p441)
				if p441 then
					if not t31.Guard.HookOreLoss() then
						v1508("Keep Ore On Death is not supported on this executor", "Warning")
						task.defer(v1514, "KeepOre")
					end
				else
					t31.Guard.UnhookOreLoss()
				end
			end), "Namecall")
		end
		local function v1695(p442)
			local v1696 = p442:AddSettingsTab()
			local Performance = v1696:AddLeftGroupbox("Performance")

			v1549(Performance, "ParallelJobs", "Concurrent Tasks", nil, 1)
			v1549(Performance, "WorkerLimit", "Workers Per Task", nil, 1)
			v1549(Performance, "JobTimeout", "Task Timeout (seconds)", nil, 5)
			Performance:AddButton({
				Text = "Retry Stopped Features",
				Func = function()
					table.clear(t31.GameLib.Failed)
					table.clear(State.RemoteCache)
					table.clear(State.RemoteMiss)

					for k, jobStat in pairs(State.JobStats) do
						if not jobStat.ok and Options[k] then
							State.Failures[k] = nil
							State.LastRun[k] = nil
							Options[k]:SetValue(true)
						end
					end

					v1508("Retry requested", "Info")
				end
			})

			local Session = v1696:AddRightGroupbox("Session")

			v1536(Session, "AutoRejoin", "Auto Rejoin", nil)
			v1536(Session, "LowGraphics", "FPS Boost", nil, t31.Session.SetLowGraphics)
			Session:AddButton({
				Text = "Rejoin Now",
				Func = v1529(t31.Session.Rejoin)
			})
			Session:AddButton({
				Text = "Hop To Emptiest Server",
				Func = v1529(function()
					if not t31.Session.HopSmallest() then
						v1508("Server list unavailable, try again", "Warning")
					end
				end)
			})
			v1696:AddRightGroupbox("Position"):AddButton({
				Text = "Save Position",
				Func = v1529(function()
					v1508(t31.Session.SavePosition() and "Position saved" or "No character", "Info")
				end)
			}):AddButton({
				Text = "Go Back",
				Func = v1529(function()
					if not t31.Session.ReturnPosition() then
						v1508("Save a position first", "Warning")
					end
				end)
			})
		end

		local t127 = {
			EnhantStone_1 = "farming enhance stones",
			EnhantStone_2 = "farming rare enhance stones",
			Coin = "farming coins",
			Enhancing = "enhancing",
			NoTicket = "need a tower ticket",
			Done = "all at target"
		}

		local function v1702()
			if State.Lock == "Index" then
				return "Index " .. (State.IndexNote or "planning")
			end

			if State.Lock then
				return State.Lock
			end

			if Opt.MaxGear then
				return "Max Gear, " .. (t127[State.GearNote] or "starting")
			end

			return "Idle"
		end
		local function v1703()
			local ok, result = pcall(t31.Data.Get)

			if not ok or not result or not u1498 then
				return
			end

			local Eco = result.Eco or {}
			local v1707 = ("Level %d · Rebirth %d · Coins %s"):format(tonumber(Eco.level) or 1, tonumber(Eco.rebirth) or 0, t31.Util.Abbreviate(Eco.coin or 0))

			if (State.TowerLoot or 0) > 0 then
				v1707 ..= ("\nTower loot x%d"):format(State.TowerLoot)
			end

			v1506(u1498.SetText, u1498, v1707)

			local v1708 = "Gear: " .. tostring(t31.Gear.EquippedNames(result) or "None")

			v1506(u1499.SetText, u1499, v1708 .. "\n" .. tostring(t31.Pet.StatusText(result) or ""))

			local v1709 = v1506
			local SetText = u1500.SetText
			local v1711 = u1500

			v1709(SetText, v1711, tostring(v1702() or "Idle"))
		end
		local function v1712()
			local Window = v1493.Window

			Window:AddTabSection("Farm")

			local Main = Window:AddTab("Main", "house", "Status, all-in-one mode and rewards")
			local Gear = Window:AddTab("Gear", "sword", "Best gear, equip and enhance")
			local v1716 = Window:AddTab("Pets & Eggs", "heart", "Hatch eggs, equip, feed, deploy and clean pet bag")
			local v1717 = Window:AddTab("Combat & Farm", "swords", "Stages, monsters, bosses and index")
			local Forge = Window:AddTab("Forge", "zap", "Forge gear from any ore")
			local Sell = Window:AddTab("Sell", "upload", "Sell gear by type and rarity")

			Window:AddTabSection("Progress")

			local v1720 = Window:AddTab("Upgrade & Rebirth", "sliders-horizontal", "Training, rebirth and upgrades")
			local Tower = Window:AddTab("Tower", "shield", "Tower loot and season pass")
			local v1722 = Window:AddTab("Spawn Items", "target", "Target forging, shops, potions and tower coins")

			Window:AddTabSection("Other")

			local Player = Window:AddTab("Player", "user", "Race, movement and survival")

			for _, v in ipairs({
				{
					v1564,
					Main
				},
				{
					v1569,
					Gear
				},
				{
					v1652,
					v1716
				},
				{
					v1584,
					v1717
				},
				{
					v1600,
					Forge
				},
				{
					v1606,
					Sell
				},
				{
					v1609,
					v1720
				},
				{
					v1614,
					Tower
				},
				{
					v1622,
					v1722
				},
				{
					v1677,
					Player
				},
				{
					v1695,
					Window
				}
			}) do
				t31.Util.Try(v[1], v[2])
			end

			t31.Util.Try(v1519)
			v1493:Every(Config.PumpInterval, v1522)
			task.spawn(function()
				while State.Alive do
					pcall(v1703)
					task.wait(Config.StatusInterval)
				end
			end)
		end
		local function neoxLtfMain()
			v1493:Unload()
		end

		v1493:OnUnload(t31.Scheduler.Stop)
		v1493:OnUnload(function()
			if getgenv().NEOX_LTF_Main == neoxLtfMain then
				getgenv().NEOX_LTF_Main = nil
			end
		end)
		getgenv().NEOX_LTF_Main = neoxLtfMain
		v1493:CreateWindow({
			OnUnlocked = function()
				v1712()
				t31.Util.Try(t31.Scheduler.Boot)
				t31.Util.Try(v1493.LoadAutoloadConfig, v1493)

				if t31.Boss.HopWanted() and Options.BossHop then
					Options.BossHop:SetValue(true)
				end
			end
		})
	end

	if getgenv().NEOX_LTF_Main then
		pcall(getgenv().NEOX_LTF_Main)
	end

	v1492()
end